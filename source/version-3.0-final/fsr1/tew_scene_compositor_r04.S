/* Offline prototype. No selected game code cave or installable XML.
 * Entry ABI matches 0x5ac580. Only a validated persistent PS header is supplied
 * by external state; shader initialization is intentionally NOT implemented.
 * State: ready:u32@0, padding, expected program:ptr@8,
 *        expected geometry:ptr@16, persistent pixel header:ptr@24.
 */
.intel_syntax noprefix
.text
.global tew_scene_compositor_r04
tew_scene_compositor_r04:
    cmp dword ptr [rip + tew_sr_state], 1
    jne fallback
    test rdi, rdi
    jz fallback
    test rsi, rsi
    jz fallback
    mov rax, [rdi]
    test rax, rax
    jz fallback
    cmp rax, [rip + tew_sr_state + 8]
    jne fallback
    cmp qword ptr [rax + 0x2b10], 0
    je fallback
    cmp qword ptr [rax + 0x2b40], 0
    je fallback
    mov rax, [rsi]
    test rax, rax
    jz fallback
    cmp rax, [rip + tew_sr_state + 16]
    jne fallback
    cmp qword ptr [rip + tew_sr_state + 24], 0
    je fallback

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
    mov rax, [rip + tew_sr_state + 24]
    mov [rsp + 8], rax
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
fallback:
    jmp native_draw
