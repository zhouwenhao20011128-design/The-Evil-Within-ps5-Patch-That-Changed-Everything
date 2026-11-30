.intel_syntax noprefix
.text
.macro save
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
    sub rsp,8
.endm
.macro restore
    lea rsp,[rsp+8]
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

.global fixture_texture
fixture_texture:
    pushfq
    cmp r12d,1
    jne .Ltexture_done
    cmp eax,r14d
    jne .Ltexture_done
    cmp rbx,192
    je .Lprocess
    cmp rbx,288
    jne .Ltexture_done
.Lprocess:
    popfq
    save
    mov rdi,r13
    mov esi,ebx
    call dim_fixture_texture
    restore
    jmp prior_texture
.Ltexture_done:
    popfq
    jmp prior_texture

.global fixture_archive
fixture_archive:
    save
    mov rdi,rsi
    mov esi,edx
    call dim_fixture_particles
    restore
    jmp prior_archive

.global fixture_loose
fixture_loose:
    save
    mov rdi,[r13+0x50]
    mov esi,[r13+0x58]
    call dim_fixture_particles
    restore
    jmp prior_loose
