.intel_syntax noprefix
.text
.global bloom_start
.extern parameter_registry
# Only glareScale is modified. Native contrast and all other parameters are untouched.
# Cap only the positive finite glareScale.x. The renderer's glarescale
# program multiplies all RGB channels by this scalar before clamping glare.
# A ceiling is idempotent even for copied/nested parameter records.
bloom_start:
    push rax
    push rcx
    push rdx
    movzx ecx,word ptr [rbx+2]
    cmp ecx,0x1ffe
    ja bloom_done
    mov rax,[rip+parameter_registry]
    test rax,rax
    jz bloom_done
check_bloom:
    mov rdx,[rax+0x17c0]
    test rdx,rdx
    jz bloom_done
    cmp ecx,[rdx+0x70]
    jne bloom_done
    shl rcx,4
    mov eax,[r15+rcx+0x60]
    # Unsigned float-bit comparisons reject negatives, NaNs and infinities.
    cmp eax,0x7f800000
    jae bloom_done
    cmp eax,0x3f100000
    jbe bloom_done
    mov dword ptr [r15+rcx+0x60],0x3f100000
    jmp bloom_done
bloom_done:
    pop rdx
    pop rcx
    pop rax
    # Exact displaced instruction and resulting flags at 0x6d6d3b.
    cmp rax,0x1ffe
    ret
