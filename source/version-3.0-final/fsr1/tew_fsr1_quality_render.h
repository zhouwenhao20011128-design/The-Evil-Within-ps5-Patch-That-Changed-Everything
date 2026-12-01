/* Included by the derived r14 source before either pass changes a binding. */
#include "tew_fsr1_dimensions.h"

extern H int tew_fsr_easu_ready(void *, void *);
extern H void native_draw(void **, void **, u64, u32);

static int tew_fsr_quality_ready(void **program, void **geo) {
    struct RcasState *s = &tew_rcas_state;
    u8 *gt = tls(native_gpu_tls_offset);
    if (!program || !geo || !*program || !*geo ||
        s->x || s->y || s->w != TEW_FSR_OUTPUT_WIDTH || s->h != TEW_FSR_OUTPUT_HEIGHT ||
        s->owner != (u64)gt || !q(gt) ||
        d(gt+0x40) || d(gt+0x44) ||
        d(gt+0x48) != TEW_FSR_OUTPUT_WIDTH || d(gt+0x4c) != TEW_FSR_OUTPUT_HEIGHT ||
        !native_decl_table) return 0;
    const u8 *output = (const u8 *)q(gt+0x30);
    const u8 *context = (const u8 *)q(tls(native_render_tls_offset));
    const u8 *param = (const u8 *)q((const u8 *)native_decl_table+0x188);
    if (!output || d(output+4) != TEW_FSR_OUTPUT_WIDTH || d(output+8) != TEW_FSR_OUTPUT_HEIGHT ||
        !context || !param) return 0;
    u32 slot = d(param+0x70);
    if (slot >= 4096) return 0;
    const u8 *source = (const u8 *)q(context+0x60+(usize)slot*16);
    if (!source || source == s->image || q(output+0x10) == (u64)source || !d(source+0xf0) ||
        d(source+0x6c) != TEW_FSR_SCENE_WIDTH || d(source+0x70) != TEW_FSR_SCENE_HEIGHT) return 0;
    /* The EASU pixel shader reads the extent in texture descriptor word 2.
     * Match that value as well as the engine's image metadata. */
    u32 extent = d(source+0xf8);
    if ((extent & 0x0fffffff) != ((TEW_FSR_SCENE_WIDTH - 1u) | ((TEW_FSR_SCENE_HEIGHT - 1u) << 14))) return 0;
    return tew_fsr_easu_ready(*program, *geo);
}
