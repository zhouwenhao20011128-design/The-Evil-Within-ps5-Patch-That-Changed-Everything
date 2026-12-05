.intel_syntax noprefix
.text

/* The matcher uses integer registers only. Preserve the native inputs and
 * flags so the neighboring color and audio hooks can run independently. */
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

.global haystack_archive
haystack_archive:
    /* Apply the change before the native archive copy records its CRC. */
    save_callers
    mov rdi, r13
    mov esi, r12d
    call tune_haystack
    restore_callers
    mov rdi, r15
    mov rsi, r13
    mov edx, r12d
    ret

.global haystack_loose
haystack_loose:
    /* Here RSI and EDX already describe the writable declaration text. */
    save_callers
    mov rdi, rsi
    mov esi, edx
    call tune_haystack
    restore_callers
    lea rdi, [rbp - 0x508]
    ret
