.intel_syntax noprefix
.text
.global authored_lens_archive
.global authored_lens_loose
.extern strip_authored_lens_dirt
.extern authored_lens_archive_return
.extern authored_lens_archive_continue
.extern authored_lens_loose_empty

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

/* Follow only the archive parser's call, whose temporary buffer is writable.
 * The native continuation copies the edited text and computes its checksum. */
authored_lens_archive:
    save_callers
    lea rax, [rip + authored_lens_archive_return]
    cmp qword ptr [rsp + 88], rax
    jne .Larchive_continue
    mov rdi, rsi
    mov esi, edx
    call strip_authored_lens_dirt
.Larchive_continue:
    restore_callers
    push rbp
    mov rbp, rsp
    push r15
    jmp authored_lens_archive_continue

/* Refresh RSI/RDX from the owned declaration, then replay the displaced
 * test and conditional. The taken branch discards only this hook's return. */
authored_lens_loose:
    save_callers
    mov rdi, [r13 + 0x50]
    mov esi, [r13 + 0x58]
    call strip_authored_lens_dirt
    restore_callers
    test rax, rax
    je .Lloose_empty
    ret
.Lloose_empty:
    lea rsp, [rsp + 8]
    jmp authored_lens_loose_empty

#ifdef TEW_EXTENDED_SCREEN_DIRT
.global authored_lens_lexer
.extern original_decl_lexer

/* The reload and default paths enter the lexer after copying the text into
 * the declaration's owned buffer. Edit that buffer with the same selector. */
authored_lens_lexer:
    save_callers
    mov rdi, rsi
    mov esi, edx
    call strip_authored_lens_dirt
    restore_callers
    jmp original_decl_lexer
#endif
