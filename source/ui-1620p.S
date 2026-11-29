.intel_syntax noprefix
.text
.global tew_hud_fx_r14
.global tew_hud_fx_bounds
.global tew_hud_code_end

# Scoped to the new resolution; existing resolution entries keep their payload.
tew_hud_fx_r14:
    push r8
    mov r8, r14
    jmp map_effect
tew_hud_fx_bounds:
    push r8
    mov r8, QWORD PTR [rbp - 0x78]
map_effect:
    push r9
    push rdi
    sub rsp, 32
    lea r9, [rip + effect_vtable]
    cmp QWORD PTR [r8], r9
    jne map_original
    cmp WORD PTR [r8 + 0x94], 29
    jb map_original
    cmp WORD PTR [r8 + 0x94], 61
    ja map_original
    cmp DWORD PTR [rdi], 0x45340000       # 2880.0
    jne map_original
    cmp DWORD PTR [rdi + 4], 0x44ca8000   # 1620.0
    je copy_mapper
    cmp DWORD PTR [rdi + 4], 0x44ca7fff   # -2.0f / (-2.0f / 1620.0f)
    jne map_original
copy_mapper:
    movss xmm0, DWORD PTR [rip + factor_1620]
    shufps xmm0, xmm0, 0
    movups xmm1, XMMWORD PTR [rdi]
    mulps xmm1, xmm0
    movups XMMWORD PTR [rsp], xmm1
    movq xmm1, QWORD PTR [rdi + 16]
    mulps xmm1, xmm0
    movq QWORD PTR [rsp + 16], xmm1
    movss xmm1, DWORD PTR [rdi + 24]
    mulss xmm1, xmm0
    movss DWORD PTR [rsp + 24], xmm1
    mov rdi, rsp
map_original:
    call original_mapper
    add rsp, 32
    pop rdi
    pop r9
    pop r8
    ret
tew_hud_code_end:
.p2align 2
factor_1620:
    .long 0x3f2aaaab                    # 1920 / 2880
