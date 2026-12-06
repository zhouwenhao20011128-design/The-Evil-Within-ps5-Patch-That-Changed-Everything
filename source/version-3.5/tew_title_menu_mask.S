.intel_syntax noprefix
.text
.global title_menu_mask
.extern smooth_title_menu_mask, bimage_stack_cookie, bimage_load_resume

title_menu_mask:
    # The mip loop has finished. One entry advances RBX by exactly 0x30.
    # EAX is the native Read result even when Color & Lighting is enabled.
    pushfq
    cmp rbx, 0x30
    jne .restore_native
    cmp eax, r14d
    jne .restore_native
    cmp eax, 69296
    je .check
    cmp eax, 284672
    jne .restore_native
.check:
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    mov rdi, r13
    mov esi, eax
    call smooth_title_menu_mask
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax
.restore_native:
    popfq
    mov dl, 1
    mov rax, [rip + bimage_stack_cookie]
    jmp bimage_load_resume
