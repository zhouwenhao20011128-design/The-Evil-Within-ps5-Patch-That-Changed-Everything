.intel_syntax noprefix
.text
.global fxaa_step_begin
.global fxaa_step_end
.extern native_aspect
.extern native_pop

.macro require_smaa_job skip
    mov rax, qword ptr [r15]
    test byte ptr [rax + 0x1a], 1
    jnz \skip
#ifdef TEW_FXAA_1800P_ONLY
    # Packed 16-bit width and height of the FXAA job's scene rectangle.
    mov rax, qword ptr [r15 + 8]
    cmp dword ptr [rax + 0x7b0], (1280 << 16) | 3200
    jne \skip
#endif
.endm

# Called only by native FXAA at 0x6f0f3c. The original helper establishes
# invAspectRatio and dirties its native parameter generation. R14 is the
# caller's TLS indirection, R15 its postprocessing job (both native callee-saved).
fxaa_step_begin:
    lea rsp, [rsp - 8]
    call native_aspect
    lea rsp, [rsp + 8]
    pushfq
    push rax
    push rcx
    push rdx
    require_smaa_job begin_done
    mov rax, qword ptr [r14]
    mov rcx, qword ptr [rax + 0x30270]
    movsx rdx, word ptr [rcx + 0x12840]
    shl rdx, 4
    mov qword ptr [rax + rdx + 0x68], 0
begin_done:
    pop rdx
    pop rcx
    pop rax
    popfq
    ret

# Called only by native FXAA at 0x6f0fc9, after its draw. Keep the original
# parameter-scope pop, then use the original setter to restore full reciprocal
# dimensions and mark the restored value dirty for any following rendering.
# No static state: each invocation reads its own native view/job.
fxaa_step_end:
    lea rsp, [rsp - 8]
    call native_pop
    lea rsp, [rsp + 8]
    pushfq
    push rax
    require_smaa_job end_unchanged
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    sub rsp, 536
    .irp n,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
        vmovdqu ymmword ptr [rsp + 32*\n], ymm\n
    .endr
    stmxcsr dword ptr [rsp + 512]
    mov rdi, qword ptr [r14]
    mov rax, qword ptr [r15 + 8]
    movsx r8d, word ptr [rax + 0x7b2]
    movsx ecx, word ptr [rax + 0x7b0]
    movsx edx, word ptr [rax + 0x7ae]
    movsx esi, word ptr [rax + 0x7ac]
    call native_aspect
    ldmxcsr dword ptr [rsp + 512]
    .irp n,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
        vmovdqu ymm\n, ymmword ptr [rsp + 32*\n]
    .endr
    add rsp, 536
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
end_unchanged:
    pop rax
    popfq
    ret
