.intel_syntax noprefix
.text
.global pack_without_lens_dirt
.extern native_pack_vec4

/* Wrap only the lensColor upload. Preserve its W lane and the native cursor
 * advance. The surrounding compute pass still binds the original resources. */
pack_without_lens_dirt:
    push rbx
    mov rbx, rdi
    call native_pack_vec4
    mov rcx, qword ptr [rbx]
    mov qword ptr [rcx - 0x10], 0
    mov dword ptr [rcx - 0x08], 0
    pop rbx
    ret
