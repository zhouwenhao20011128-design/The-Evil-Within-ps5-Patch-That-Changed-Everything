/* Same allocator/lock protocol as 0x597760. Return NULL on exhausted
 * space or descriptor table instead of calling the original fatal paths.
 * The descriptor guard is conservative: even exact-fit reuse is declined when
 * no spare descriptor exists. Check under the same lock as the allocation.
 * Prototype only; locks/pool contents in offline tests are synthetic.
 */
#ifndef TEW_GPU_ALLOC_FUNCTION
#define TEW_GPU_ALLOC_FUNCTION tew_try_gpu_alloc
#define TEW_GPU_FREE_HEAD 0xffff2
#define TEW_GPU_USED_HEAD 0xffff4
#endif
.intel_syntax noprefix
.text
.global TEW_GPU_ALLOC_FUNCTION
.hidden TEW_GPU_ALLOC_FUNCTION
TEW_GPU_ALLOC_FUNCTION:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    mov ebx, edi
    mov r12d, esi
    lea r13, [rip + native_gpu_pool]
    lea r14, [rip + native_gpu_pool_lock]
    mov rax, [r14]
    mov rdi, r14
    mov esi, 1
    call qword ptr [rax]
    cmp word ptr [r13 + 0xffff0], -1
    je no_slot
    test ebx, ebx
    cmovz ebx, r12d
    mov rdi, r13
    lea rsi, [r13 + TEW_GPU_FREE_HEAD]
    lea rdx, [r13 + TEW_GPU_USED_HEAD]
    mov ecx, ebx
    mov r8d, r12d
    call native_gpu_alloc_index
    movzx ecx, ax
    xor ebx, ebx
    cmp ecx, 0xffff
    je unlock
    shl rcx, 4
    mov rbx, [r13 + rcx]
    jmp unlock
no_slot:
    xor ebx, ebx
unlock:
    mov rax, [r14]
    mov rdi, r14
    call qword ptr [rax + 8]
    mov rax, rbx
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret
