.intel_syntax noprefix
.text
.global tew_streak_start, tew_streak_table
.extern shader_read_continue
# Exact-content extension of M. Six records: <raw size, offset, FNV64>.
# Keep the entire helper inside M's existing 280-byte allocation.
tew_streak_start:
    mov rsi, r14
    call rax
    pushfq
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    test r14, r14
    je done
    cmp eax, dword ptr [rbx]
    jne done
    lea r11, [rip + tew_streak_table]
    mov edi, 6
find:
    cmp eax, dword ptr [r11]
    jne next
    mov r8, r14
    mov ecx, eax
    movabs r9, 0x100000001b3
    movabs r10, 0xcbf29ce484222325
hash:
    movzx edx, byte ptr [r8]
    xor r10, rdx
    imul r10, r9
    inc r8
    dec ecx
    jne hash
    cmp r10, qword ptr [r11 + 8]
    jne next
    mov edx, dword ptr [r11 + 4]
    mov dword ptr [r14 + rdx], 0x8a941414
    jmp done
next:
    add r11, 16
    dec edi
    jne find
done:
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax
    popfq
    jmp shader_read_continue
tew_streak_table:
