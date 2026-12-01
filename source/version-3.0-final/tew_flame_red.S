/* One late, scoped pass over the writable declaration copy, then the original
 * Color & Lighting chain. Keep registers and flags identical at handoff. */
.intel_syntax noprefix
.text
.macro save_callers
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
    sub rsp, 8
.endm
.macro restore_callers
    lea rsp, [rsp + 8]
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
.endm

.global flame_archive
flame_archive:
    save_callers
    mov rdi, rsi
    mov esi, edx
    call tune_flame_red
    restore_callers
    jmp prior_archive

.global flame_loose
flame_loose:
    save_callers
    mov rdi, [r13 + 0x50]
    mov esi, [r13 + 0x58]
    call tune_flame_red
    restore_callers
    jmp prior_loose
