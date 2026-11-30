.intel_syntax noprefix
.text
.global screen_grain_scope
.extern parameter_registry

/* The native scope evaluator already applied this record and saved its prior
 * value. Only its RGB components can change. Native dirty tracking and scope
 * restoration follow the displaced movsx at 0x6d6d63. */
screen_grain_scope:
    movsx rax, word ptr [rbx + 2]
    pushfq
    push rcx
    push rdx
    cmp rax, 0x1ffe
    ja done
    mov rcx, qword ptr [rip + parameter_registry]
    test rcx, rcx
    jz done
    mov rdx, qword ptr [rcx + 0x1a90]
    test rdx, rdx
    jz check_lens
    cmp eax, dword ptr [rdx + 0x70]
    je clear_rgb
check_lens:
    mov rdx, qword ptr [rcx + 0x1a98]
    test rdx, rdx
    jz check_override
    cmp eax, dword ptr [rdx + 0x70]
    je clear_rgb
check_override:
    mov rdx, qword ptr [rcx + 0x750]
    test rdx, rdx
    jz done
    cmp eax, dword ptr [rdx + 0x70]
    jne done
clear_rgb:
    mov rcx, rax
    shl rcx, 4
    xor edx, edx
    mov qword ptr [r15 + rcx + 0x60], rdx
    mov dword ptr [r15 + rcx + 0x68], edx
done:
    pop rdx
    pop rcx
    popfq
    ret
