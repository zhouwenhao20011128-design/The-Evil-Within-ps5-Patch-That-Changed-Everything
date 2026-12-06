.intel_syntax noprefix
.text
.global title_grain_archive, title_grain_loose
.extern clear_title_grain, prior_archive, prior_loose, archive_caller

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
    lea rsp, [rsp+8]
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

title_grain_archive:
    save_callers
    # Match the archive's owned temporary text buffer before the original copy.
    lea rax, [rip+archive_caller]
    cmp qword ptr [rsp+88], rax
    jne .continue_archive
    mov rdi, rsi
    mov esi, edx
    call clear_title_grain
.continue_archive:
    restore_callers
    jmp prior_archive

title_grain_loose:
    save_callers
    mov rdi, [r13+0x50]
    mov esi, [r13+0x58]
    call clear_title_grain
    restore_callers
    jmp prior_loose
