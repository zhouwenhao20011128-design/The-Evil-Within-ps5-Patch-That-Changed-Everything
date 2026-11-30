.intel_syntax noprefix
.text
.global soft_light_haze_scope
.global soft_light_haze_scatter
.extern parameter_registry
.equ LIGHT_SHAFT_CAP, 0x3f200000 /* 0.625 */
.equ SECONDARY_GLARE_CAP, 0x3f000000 /* 0.50 */
.equ SCATTER_CAP, 0x3f500000 /* 0.8125 */

/* Runs after the native environment expression has stored its value and
 * before its dirty bits are applied. Scope restoration remains native. */
soft_light_haze_scope:
    pushfq
    push rcx
    push r8
    movzx ecx, word ptr [rbx + 2]
    cmp ecx, 0x1ffe
    ja done
    mov rax, qword ptr [rip + parameter_registry]
    test rax, rax
    jz done
    mov rdx, qword ptr [rax + 0x1af0] /* glare2Scale */
    test rdx, rdx
    jz check_rays
    cmp ecx, dword ptr [rdx + 0x70]
    je cap_glare

check_rays:
    mov rdx, qword ptr [rax + 0x1b10] /* tngVolumeLightRate */
    test rdx, rdx
    jz done
    cmp ecx, dword ptr [rdx + 0x70]
    jne done
    shl rcx, 4
    mov edx, dword ptr [r15 + rcx + 0x60]
    cmp edx, 0x7f800000
    jae done
    cmp edx, LIGHT_SHAFT_CAP
    jbe done
    mov dword ptr [r15 + rcx + 0x60], LIGHT_SHAFT_CAP
    jmp done

cap_glare:
    shl rcx, 4
    lea r8, [r15 + rcx + 0x60]
    mov eax, dword ptr [r8]
    mov edx, dword ptr [r8 + 4]
    cmp eax, edx
    cmovb eax, edx
    mov edx, dword ptr [r8 + 8]
    cmp eax, edx
    cmovb eax, edx
    cmp eax, 0x7f800000
    jae done
    cmp eax, SECONDARY_GLARE_CAP
    jbe done

    /* Scale RGB together to the same peak. Save the caller's SSE state,
     * keep the upper vector lanes intact, and leave the fourth float alone. */
    sub rsp, 0x30
    movdqu [rsp], xmm0
    movdqu [rsp + 0x10], xmm1
    stmxcsr [rsp + 0x20]
    mov dword ptr [rsp + 0x24], 0x1f80
    ldmxcsr [rsp + 0x24]
    movd xmm1, eax
    mov edx, SECONDARY_GLARE_CAP
    movd xmm0, edx
    divss xmm0, xmm1
    shufps xmm0, xmm0, 0
    movups xmm1, [r8]
    mulps xmm1, xmm0
    movq [r8], xmm1
    shufps xmm1, xmm1, 0xaa
    movss [r8 + 8], xmm1
    ldmxcsr [rsp + 0x20]
    movdqu xmm1, [rsp + 0x10]
    movdqu xmm0, [rsp]
    add rsp, 0x30
done:
    pop r8
    pop rcx
    popfq
    mov edx, dword ptr [rbp - 0x34]
    movsx rax, word ptr [rbx + 4]
    ret

/* The direct VLS uniform upload is separate from environment scope records.
 * The native instruction and dirty-bit sequence still execute. */
soft_light_haze_scatter:
    vmovss dword ptr [rdi + rcx + 0x6c], xmm0
    pushfq
    cmp dword ptr [rdi + rcx + 0x6c], 0x7f800000
    jae scatter_done
    cmp dword ptr [rdi + rcx + 0x6c], SCATTER_CAP
    jbe scatter_done
    mov dword ptr [rdi + rcx + 0x6c], SCATTER_CAP
scatter_done:
    popfq
    ret
