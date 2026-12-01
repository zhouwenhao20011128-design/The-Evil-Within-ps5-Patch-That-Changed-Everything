.intel_syntax noprefix
.text

#ifndef TEW_FSR_SCENE_WIDTH
#define TEW_FSR_SCENE_WIDTH 2560
#endif

# Keep the native output-width getter for scanout and UI. The renderer's
# scene-width vtable slot and its one direct scene caller use the input width.
.global tew_fsr_scene_width
tew_fsr_scene_width:
    mov eax, TEW_FSR_SCENE_WIDTH
    ret

.global tew_fsr_ctor
tew_fsr_ctor:
    lea rax, [rip + tew_fsr_scene_width]
    mov [rip + native_scene_width_slot], rax
    lea rax, [rip + native_vtable_base]
    jmp native_ctor_continue

.global tew_resources_r08
tew_resources_r08:
    push rbp
    mov rbp, rsp
    push r15
    lea rax, [rip + tew_fsr_scene_width]
    mov [rip + native_scene_width_slot], rax
    jmp native_resources_continue
