.intel_syntax noprefix
.text

# Called at the existing Color & Lighting post-read hook. Tail-chain to its
# original LUT helper, which owns the native loop-counter update and return.
.global lantern_texture
lantern_texture:
    pushfq
    cmp eax,8
    jne .Lcolor
    cmp r14d,8
    jne .Lcolor
    cmp r12d,1
    jne .Lcolor
    cmp rbx,96
    jne .Lcolor
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    mov rsi,r13
    xor r8d,r8d
    mov r9d,16
    mov r11d,128
    movabs rdx,0xcbf29ce484222325
    movabs r10,0x100000001b3
.Lmip:
    cmp [rsi],r8
    jne .Ltexture_restore
    cmp [rsi+8],r9d
    jne .Ltexture_restore
    cmp [rsi+12],r9d
    jne .Ltexture_restore
    cmp [rsi+16],r11d
    jne .Ltexture_restore
    cmp [rsi+32],r11d
    jne .Ltexture_restore
    cmp [rsi+36],r11d
    jb .Ltexture_restore
    mov rdi,[rsi+24]
    test rdi,rdi
    jz .Ltexture_restore
    mov ecx,r11d
.Lhash_mip:
    movzx eax,byte ptr [rdi]
    xor rdx,rax
    imul rdx,r10
    inc rdi
    dec ecx
    jne .Lhash_mip
    add rsi,48
    shr r9d,1
    shr r11d,2
    inc r8d
    cmp r8d,3
    jb .Lmip
    movabs rax,0xc68072a01d7a4583
    cmp rdx,rax
    jne .Ltexture_restore

    # All 21 BC1 blocks in this exact texture use the same two RGB565
    # endpoints. Both endpoints retain their order at the 5/8 trial gain.
    # Selector bits, alpha mode, dimensions and mip headers are untouched.
    mov rsi,r13
    mov r8d,3
.Lscale_mip:
    mov rdi,[rsi+24]
    mov ecx,[rsi+16]
    shr ecx,3
.Lscale_block:
    mov dword ptr [rdi],0x99409b87
    add rdi,8
    dec ecx
    jne .Lscale_block
    add rsi,48
    dec r8d
    jne .Lscale_mip
.Ltexture_restore:
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax
.Lcolor:
    popfq
    jmp existing_color_loader

.global lantern_archive_decl
lantern_archive_decl:
    # The normal archive path has already copied the text into an owned
    # writable buffer. The stock declaration copy subsequently computes CRC.
    lea rsp,[rsp-8]
    call lantern_glow
    lea rsp,[rsp+8]
    jmp native_decl_copy

.global lantern_loose_decl
lantern_loose_decl:
    # Loose declarations reach the lexer using the copy owned by the decl.
    # Replay both native loads and keep the stack/register contract unchanged.
    mov rsi,[r13+0x50]
    push rdx
    mov edx,[r13+0x58]
    call lantern_glow
    pop rdx
    mov rax,[r13+0x68]
    ret

lantern_glow:
    pushfq
    cmp edx,5438
    jne .Lglow_return
    test rsi,rsi
    jz .Lglow_return
    push rax
    push rcx
    push r8
    push r9
    movabs rax,0xcbf29ce484222325
    movabs r9,0x100000001b3
    xor ecx,ecx
.Lhash_decl:
    movzx r8d,byte ptr [rsi+rcx]
    xor rax,r8
    imul rax,r9
    inc ecx
    cmp ecx,edx
    jb .Lhash_decl
    movabs r9,0x2c8be1044bed6123
    cmp rax,r9
    jne .Lglow_restore

    # Local_Glow only. RGB goes from .651/.969/1 to .39/.58/.60.
    # Keep alpha at .7, and do not alter the shared texture or other emitters.
    movabs rax,0x2039332e30093065
    mov [rsi+1485],rax
    movabs rax,0x362e302038352e30
    mov [rsi+1493],rax
    mov dword ptr [rsi+1501],0x2e302030
    mov byte ptr [rsi+1505],0x37
.Lglow_restore:
    pop r9
    pop r8
    pop rcx
    pop rax
.Lglow_return:
    popfq
    ret
