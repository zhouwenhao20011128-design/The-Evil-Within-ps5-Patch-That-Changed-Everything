/* Offline prototype only: exact original PS in an independent allocation.
 * No upscaler, no install address, no replacement of the shader Read hook.
 * Published GPU code and the static CPU header live until process exit.
 */
typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef unsigned long usize;
#define H __attribute__((visibility("hidden")))
#define ALIGNED __attribute__((aligned(16)))

struct State {
    u32 phase, reason;                 /* 0 empty, 2 building, 1 ready, 3 disabled */
    u64 program, geometry, header;      /* r04 wrapper ABI, offsets 8/16/24 */
    u64 gpu, raw, old_ps, old_vs;        /* offsets 32/40/48/56 */
    u64 attempts;                      /* 64: one successful CAS at most */
    u8 reserved[56];
    u8 ps[72] ALIGNED;                  /* offset 128: persistent CPU header */
};
H struct State tew_sr_state ALIGNED;
extern H const u8 tew_sr_raw[];
extern H const u64 tew_sr_raw_fnv;
extern H void *native_decl_table;
extern H u8 native_renderer[];
extern H void *tew_try_gpu_alloc(u32 size, u32 alignment);
extern H void native_gpu_free(void *);
extern H void *native_copy(void *, const void *, usize);
extern H void native_draw(void **, void **, u64, u32);
extern H void tew_scene_compositor_r04(void **, void **, u64, u32);

static u64 ptr(const void *p) { return *(const u64 *)p; }
static u64 fnv(const u8 *p) {
    u64 h = 0xcbf29ce484222325ULL;
    for (u32 i = 0; i < 440; ++i) h = (h ^ p[i]) * 0x100000001b3ULL;
    return h;
}
static int selected(void *program, void *geo) {
    if (!program || !geo || !native_decl_table) return 0;
    return (u64)program == ptr((u8 *)native_decl_table + 0x7b8)
        && (u64)geo == ptr(native_renderer + 0x56e8);
}
static int profile(void *program) {
    u8 *p = program;
    u64 ps = ptr(p + 0x2b40), vs = ptr(p + 0x2b10), raw = ptr(p + 0x2b50);
    if (!ps || !vs || !raw) return 0;
    /* These pointers are trusted game objects after title/call-site checks;
       this is an identity guard, not a general memory-safety parser. */
    if (fnv((const u8 *)raw) != tew_sr_raw_fnv) return 0;
    for (u32 i = 0; i < 72; ++i)
        if ((i < 8 || i >= 16) && ((const u8 *)ps)[i] != tew_sr_raw[0x34 + i]) return 0;
    return 1;
}
static void disable(u32 reason) {
    tew_sr_state.reason = reason;
    __atomic_store_n(&tew_sr_state.phase, 3, __ATOMIC_RELEASE);
}
H int tew_scene_ready(void *program, void *geo) {
    u32 phase = __atomic_load_n(&tew_sr_state.phase, __ATOMIC_ACQUIRE);
    if (phase == 2 || phase == 3) return 0;
    if (phase == 1) {
        if (selected(program, geo) && (u64)program == tew_sr_state.program
            && (u64)geo == tew_sr_state.geometry
            && ptr((u8 *)program + 0x2b40) == tew_sr_state.old_ps
            && ptr((u8 *)program + 0x2b10) == tew_sr_state.old_vs
            && ptr((u8 *)program + 0x2b50) == tew_sr_state.raw && profile(program)) return 1;
        /* Do not reclaim published memory while queued draws may reference it. */
        disable(4);
        return 0;
    }
    if (!selected(program, geo) || !profile(program)) return 0;
    u32 empty = 0;
    if (!__atomic_compare_exchange_n(&tew_sr_state.phase, &empty, 2, 0,
                                     __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) return 0;
    tew_sr_state.attempts++;
    u64 old_ps = ptr((u8 *)program + 0x2b40), old_vs = ptr((u8 *)program + 0x2b10);
    u64 raw = ptr((u8 *)program + 0x2b50);
    void *gpu = tew_try_gpu_alloc(116, 256);
    if (!gpu) { disable(1); return 0; }
    if ((u64)gpu & 255) { native_gpu_free(gpu); disable(3); return 0; }
    native_copy(gpu, tew_sr_raw + 0x7c, 116);
    native_copy(tew_sr_state.ps, tew_sr_raw + 0x34, 72);
    *(u32 *)(tew_sr_state.ps + 8) = (u32)((u64)gpu >> 8);
    *(u32 *)(tew_sr_state.ps + 12) = (u32)((u64)gpu >> 40);
    if (!selected(program, geo) || !profile(program)
        || ptr((u8 *)program + 0x2b40) != old_ps || ptr((u8 *)program + 0x2b10) != old_vs
        || ptr((u8 *)program + 0x2b50) != raw) {
        native_gpu_free(gpu); disable(2); return 0;
    }
    tew_sr_state.program = (u64)program;
    tew_sr_state.geometry = (u64)geo;
    tew_sr_state.header = (u64)tew_sr_state.ps;
    tew_sr_state.gpu = (u64)gpu;
    tew_sr_state.old_ps = old_ps;
    tew_sr_state.old_vs = old_vs;
    tew_sr_state.raw = raw;
    __atomic_store_n(&tew_sr_state.phase, 1, __ATOMIC_RELEASE);
    return 1;
}
H void tew_scene_entry_r05(void **program, void **geo, u64 state, u32 flags) {
    if (program && geo && tew_scene_ready(*program, *geo))
        tew_scene_compositor_r04(program, geo, state, flags);
    else native_draw(program, geo, state, flags);
}
