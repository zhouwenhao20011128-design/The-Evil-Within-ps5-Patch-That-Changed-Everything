.intel_syntax noprefix
# Exact full-chain LUT fingerprints. No per-frame shader changes, new draw,
# floating point environment changes, persistent state or source-file writes.
.section .head,"ax",@progbits
.global color_start,color_restore,color_match,color_head_end
color_start:
    cmp eax,4
    jne color_passthrough
    cmp r14d,4
    jne color_passthrough
    cmp r12d,1
    jne color_passthrough
    cmp rbx,0x180
    jne color_passthrough
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    push r12
    push rbx
    jmp color_scan
color_match:
    lea rdi,[rip+color_hashes]
    mov ecx,[rip+color_hash_count]
1:
    cmp r10,[rdi]
    je color_begin
    add rdi,8
    dec ecx
    jnz 1b
color_restore:
    pop rbx
    pop r12
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax
color_passthrough:
    add rbx,0x30
    dec r12d
    ret
# Apply the established shoulder to the result of version-2.0 grading.
# r9d is the adjusted maximum, or the unchanged neutral maximum.
.global color_highlight
color_highlight:
    cmp r9d,192
    jbe color_next_pixel
    mov eax,r9d
    sub eax,192
    imul eax,eax
    shr eax,8
    mov r10d,r9d
    sub r10d,eax
    mov ecx,r9d
    shr ecx,1
    mov ebx,2
    jmp color_highlight_channel
color_head_end:

.section .core,"ax",@progbits
.global color_scan,color_begin,color_pixel,color_next_mip,color_core_end
color_scan:
    mov rsi,r13
    xor ebx,ebx
    mov r8d,256
    mov r9d,16
    movabs r10,0xcbf29ce484222325
    movabs r11,0x100000001b3
.Lscan_mip:
    cmp [rsi],rbx # level and zero face together
    jne color_restore
    cmp [rsi+8],r8d
    jne color_restore
    cmp [rsi+12],r9d
    jne color_restore
    mov ecx,r8d
    imul ecx,r9d
    shl ecx,2
    cmp [rsi+16],ecx
    jne color_restore
    cmp [rsi+32],ecx
    jne color_restore
    cmp [rsi+36],ecx
    jb color_restore
    mov rdi,[rsi+24]
    test rdi,rdi
    jz color_restore
.Lhash:
    movzx eax,byte ptr [rdi]
    xor r10,rax
    imul r10,r11
    inc rdi
    dec ecx
    jnz .Lhash
    add rsi,48
    shr r8d,1
    cmp r9d,1
    jbe .Lheight
    shr r9d,1
.Lheight:
    inc ebx
    cmp ebx,9
    jne .Lscan_mip
    jmp color_match
color_begin:
    mov rsi,r13
.Lprocess_mip:
    mov rdi,[rsi+24]
    mov r12d,[rsi+16]
    shr r12d,2
color_pixel:
    movzx r8d,byte ptr [rdi]
    mov r9d,r8d
    .irp off,1,2
        movzx eax,byte ptr [rdi+\off]
        cmp r8d,eax
        cmovb r8d,eax
        cmp r9d,eax
        cmova r9d,eax
    .endr
    cmp r8d,r9d
    je color_highlight # Neutral nodes retain v2.0 except the bright shoulder.
    # Chroma gain = 1 + (205/256)*(1-S). Already vivid colors gain less.
    imul eax,r9d,205
    xor edx,edx
    div r8d
    lea r10d,[rax+256]
    # Small colored-shadow lift, zero on gray, black and maximum-channel white.
    # lift = floor(chroma*(255-max)^2 * 90 / (255^2*256)).
    mov ecx,r8d
    sub ecx,r9d
    mov eax,255
    sub eax,r8d
    imul eax,eax
    imul eax,ecx
    imul eax,eax,90
    xor edx,edx
    mov ecx,16646400
    div ecx
    lea r9d,[r8+rax]
    mov r11d,r8d
    shl r11d,8
    mov ebx,2
    jmp color_channel
color_next_mip:
    add rsi,48
    lea rax,[r13+432]
    cmp rsi,rax
    jb .Lprocess_mip
    jmp color_restore
color_core_end:

.section .extra,"ax",@progbits
.global color_channel,color_next_pixel,color_extra_end
color_channel:
    movzx eax,byte ptr [rdi+rbx]
    sub eax,r8d
    imul eax,r10d
    add eax,r11d
    imul eax,r9d
    mov ecx,r11d
    shr ecx,1
    add eax,ecx
    xor edx,edx
    div r11d
    mov [rdi+rbx],al
    dec ebx
    jns color_channel
    jmp color_highlight
color_next_pixel:
    add rdi,4
    dec r12d
    jnz color_pixel
    jmp color_next_mip
.global color_highlight_channel
color_highlight_channel:
    movzx eax,byte ptr [rdi+rbx]
    imul eax,r10d
    add eax,ecx
    xor edx,edx
    div r9d
    mov [rdi+rbx],al
    dec ebx
    jns color_highlight_channel
    jmp color_next_pixel
color_extra_end:
