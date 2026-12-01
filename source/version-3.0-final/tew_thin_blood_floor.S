.intel_syntax noprefix
.text
.global tew_thin_blood_floor_hit
tew_thin_blood_floor_hit:
    /* This native branch has already accepted the contact ray and its depth. */
    mov r14, [rsp + 0x1c0]
    test r14d, r14d
    jnz .Lreturn
    lea rax, [rip + native_player_footstep_return]
    cmp [rbp + 8], rax
    jne .Lreturn
    cmp dword ptr [rsp + 0xb0], 3
    ja .Lreturn

    lea rdi, [rsp + 0x1d0]
    mov esi, [r15 + 0x10]
    sub rsp, 8
    call tew_thin_blood_dry_floor
    add rsp, 8

    mov rcx, [rsp + 0x98]
    test rcx, rcx
    jz .Lreturn
    cmp eax, 4
    je .Lwood
    cmp eax, 28
    jne .Lreturn
    cmp qword ptr [rcx + 0x338], 0
    jne .Lreplace
    ret
.Lwood:
    cmp qword ptr [rcx + 0xe0], 0
    je .Lreturn
.Lreplace:
    or r14, rax
.Lreturn:
    ret
