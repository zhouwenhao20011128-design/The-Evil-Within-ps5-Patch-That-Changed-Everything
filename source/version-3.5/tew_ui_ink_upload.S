.intel_syntax noprefix
.text
.global ui_ink_upload
.extern smooth_ui_ink_upload, async_image_resume

ui_ink_upload:
    # The native async reader has published completion and the image lock is held.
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
    mov rdi, rbx
    call smooth_ui_ink_upload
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
    mov eax, [rbx+0x70]
    mov rcx, [rbx+0x58]
    jmp async_image_resume
