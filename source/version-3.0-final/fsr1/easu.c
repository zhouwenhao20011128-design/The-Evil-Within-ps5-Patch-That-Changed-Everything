/* Experimental EASU integration. Original r05 identity/lifetime guards retained.
 * The 116B identity-copy request is intercepted here: allocation and GPU upload
 * both use the larger generated shader. Existing program data is never changed.
 */
#define native_copy tew_ordered_copy
#define tew_try_gpu_alloc tew_checked_gpu_alloc
#define tew_scene_entry_r05 tew_scene_entry_unused_r05
#include "tew_scene_init_r05.c"
#undef native_copy
#undef tew_try_gpu_alloc
#undef tew_scene_entry_r05
#include "easu-runtime-constants.h"

extern H void *native_copy(void *, const void *, usize);
extern H void *tew_try_gpu_alloc(u32, u32);
extern H void tew_easu_write(void *);
extern H u64 native_gpu_tls_offset;
extern H void native_cache_invalidate(void *, u32, u32, u32);
extern H int native_open(const char *, int, int);
extern H long native_write(int, const void *, usize);
extern H int native_close(int);
H u32 tew_sync_phase, tew_reported;

H void *tew_ordered_copy(void *dst, const void *src, usize size) {
    if (size == 116 && src == tew_sr_raw + 0x7c) {
        tew_easu_write(dst);
        __asm__ volatile("sfence" ::: "memory");
        return dst;
    }
    void *result = native_copy(dst, src, size);
    if (size == 72 && dst == tew_sr_state.ps && src == tew_sr_raw + 0x34) {
        *(u32 *)(tew_sr_state.ps) = TEW_EASU_HEADER_WORD;
        *(u32 *)(tew_sr_state.ps + 16) = TEW_EASU_RSRC1;
    }
    return result;
}
H void *tew_checked_gpu_alloc(u32 size, u32 align) {
    if (size != 116 || align != 256) return (void *)0;
    void *p = tew_try_gpu_alloc(TEW_EASU_GPU_BYTES, align);
    if ((u64)p >> 40) { native_gpu_free(p); return (void *)0; }
    return p;
}
static int synchronize_shader(void) {
    u32 phase = __atomic_load_n(&tew_sync_phase, __ATOMIC_ACQUIRE);
    if (phase) return phase == 1;
    u32 empty = 0;
    if (!__atomic_compare_exchange_n(&tew_sync_phase, &empty, 2, 0,
                                     __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) return 0;
    u8 *tls;
    __asm__ volatile("movq %%fs:0, %0" : "=r"(tls));
    u64 root = ptr(tls + native_gpu_tls_offset);
    u64 writer = root ? ptr((u8 *)root + 0xc0 + 0x10) : 0;
    if (!writer || !ptr((u8 *)writer + 0x10)) goto failure;
    u64 before = ptr((u8 *)writer + 0x10);
    native_cache_invalidate((void *)writer, 0, 0x20000000, 1);
    u64 after = ptr((u8 *)writer + 0x10);
    if (after == before || after < 28) goto failure;
    const u32 *tail = (const u32 *)(after - 28);
    if (tail[0] != 0xc0055800 || tail[1] != 0xa0000000 || tail[2] != 1 ||
        tail[3] || tail[4] || tail[5] || tail[6] != 10) goto failure;
    __atomic_store_n(&tew_sync_phase, 1, __ATOMIC_RELEASE);
    return 1;
failure:
    __atomic_store_n(&tew_sync_phase, 3, __ATOMIC_RELEASE);
    disable(6);
    return 0;
}

H int tew_fsr_easu_ready(void *program, void *geo) {
    return tew_scene_ready(program, geo) && synchronize_shader();
}
