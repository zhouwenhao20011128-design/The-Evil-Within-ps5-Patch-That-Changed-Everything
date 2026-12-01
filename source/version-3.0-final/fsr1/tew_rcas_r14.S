/* Scoped header dispatch; native preparation, transforms and PS restoration. */
.intel_syntax noprefix
.text
.global tew_draw_header_r14
tew_draw_header_r14:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    mov r14d, ecx
    mov r15, [rsi]
    mov rax, [rdi]
    mov rax, [rax + 0x2b40]
    mov [rsp], rax
    mov [rsp + 8], r8
    test byte ptr [r15 + 0x40], 0x60
    jz prepare
    mov rax, qword ptr fs:[0]
    add rax, [rip + native_render_tls_offset]
    mov rdi, [rax]
    lea rsi, [r15 + 0x44]
    call native_transform
prepare:
    mov rdi, rbx
    mov rsi, r13
    call native_prepare_draw

    mov rax, qword ptr fs:[0]
    add rax, [rip + native_gpu_tls_offset]
    mov rax, [rax]
    lea rdi, [rax + 0xc0]
    mov [rsp + 16], rdi
    mov rsi, [rsp + 8]
    call native_bind_ps

    mov rdi, [r12]
    mov rax, [rbx]
    mov esi, [rax + 0x838]
    movzx edx, r14b
    xor ecx, ecx
    call native_draw_geometry

    /* Restore deferred PS state without mutating the shared program object. */
    mov rdi, [rsp + 16]
    mov rsi, [rsp]
    call native_bind_ps
    test byte ptr [r15 + 0x40], 0x60
    jz done
    mov rax, qword ptr fs:[0]
    add rax, [rip + native_render_tls_offset]
    mov rdi, [rax]
    lea rsi, [rip + native_default_transform]
    call native_transform
done:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

.global tew_rcas_alloc_entry
tew_rcas_alloc_entry:
    mov rcx, r15
    jmp tew_rcas_allocate

/* A second renderer resource initialization disables the private RT before
 * native teardown can invalidate it. Never dereference stale GPU resources. */
.global tew_rcas_resources
tew_rcas_resources:
    cmp dword ptr [rip + tew_rcas_state], 0
    je 1f
    mov dword ptr [rip + tew_rcas_state], 3
1:
    jmp tew_resources_r08
