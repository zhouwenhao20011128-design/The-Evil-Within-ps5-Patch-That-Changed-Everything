#include "tew_fsr1_dimensions.h"
/* Scoped second pass after EASU. No changes to shared shader objects.
 * Native resource construction owns the image / RT; allocations occur once.
 * Only the verified full 3840x2160 viewport is sharpened. Others retain EASU.
 */
typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef unsigned long usize;
#define H __attribute__((visibility("hidden")))
#include "rcas-runtime-constants.h"

struct RcasState {
    u32 phase, reason; /* 0 empty, 2 building, 1 ready, 3 disabled */
    void *image, *target, *allocation, *code;
    u64 owner, draw_count;
    u32 x, y, w, h, sync, spare;
    u8 ps[72] __attribute__((aligned(16)));
};
H struct RcasState tew_rcas_state;
extern H u8 tew_sr_state[];
extern H u64 native_gpu_tls_offset, native_render_tls_offset;
extern H void *native_decl_table;
extern H void *native_create_image(void *, const char *, const void *, u32);
extern H void native_init_image(void *, const void *, u32);
extern H void *native_heap(void);
extern H void *native_heap_alloc(void *, const char *, u32, u32, u32, u32, int);
extern H void native_rt_ctor(void *, const char *);
extern H void native_rt_attach(void *, void *, void *, void *, void *);
extern H void native_bind_rt(void **, u32, u32);
extern H void native_rt_barrier(u32, void **);
extern H void native_viewport(u32, u32, u32, u32);
extern H void native_cache_invalidate(void *, u32, u32, u32);
extern H void native_gpu_free(void *);
extern H void *tew_try_gpu_alloc(u32, u32);
extern H void *tew_output_allocate_r12(u32, u32, u32, void *);
extern H void tew_rcas_write(void *);
extern H void tew_rcas_header(void *);
extern H void tew_scene_compositor_r04(void **, void **, u64, u32);
extern H int tew_scene_ready(void *, void *);
extern H void tew_draw_header_r14(void **, void **, u64, u32, void *);

static u64 q(const void *p) { return *(const u64 *)p; }
static u32 d(const void *p) { return *(const u32 *)p; }
static u8 *tls(u64 offset) {
    u8 *p; __asm__ volatile("movq %%fs:0, %0" : "=r"(p));
    return p + offset;
}
static void disabled(u32 reason) {
    tew_rcas_state.reason = reason;
    __atomic_store_n(&tew_rcas_state.phase, 3, __ATOMIC_RELEASE);
}

/* Only our deferred image uses the nonfatal pool allocator. The r12 startup
 * allocation fix is kept for EVERY original image, including scanout buffers. */
H void *tew_rcas_allocate(u32 size, u32 align, u32 type, void *image) {
    struct RcasState *s = &tew_rcas_state;
    if (s->phase != 2 || image != s->image)
        return tew_output_allocate_r12(size, align, type, image);
    if (s->allocation || type != 0 || size < TEW_FSR_OUTPUT_WIDTH*TEW_FSR_OUTPUT_HEIGHT*4u ||
        size > 40u*1024u*1024u || !align || (align & (align-1))) return (void *)0;
    /* Preserve the successful r12 full-4K tile padding / alignment floor. */
    if (size < TEW_FSR_PRIVATE_FLOOR) size = TEW_FSR_PRIVATE_FLOOR;
    if (align < 0x10000) align = 0x10000;
    void *p = tew_try_gpu_alloc(size, align);
    if (p && (((u64)p & (align-1)) || ((u64)p >> 40))) {
        native_gpu_free(p); p = (void *)0;
    }
    s->allocation = p;
    return p;
}

H void *tew_rcas_image(void *manager, const char *name, const u8 *desc, u32 extra) {
    void *original = native_create_image(manager, name, desc, extra);
    struct RcasState *s = &tew_rcas_state;
    u32 empty = 0;
    if (!original || !__atomic_compare_exchange_n(&s->phase, &empty, 2, 0,
            __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) return original;
    /* Native view enum 3 / type 1 -> 0x00f2e00a (BGRA8 UNORM).
     * Native texture / ColorTarget builders preserve its channel mapping.
     * No multisample metadata allocation is permitted here. */
    if (d(desc) != 2954 || d(desc+4) != 1662 || d(desc+0x1c) ||
        d(desc+0x20) != 2 || d(desc+0x24) != 1 ||
        ((d(desc+0x60) >> 11) & 31) != 3 || extra) {
        disabled(1); return original;
    }
    u8 copy[112];
    for (u32 i=0; i<112; ++i) copy[i] = desc[i];
    *(u32 *)copy = TEW_FSR_OUTPUT_WIDTH; *(u32 *)(copy+4) = TEW_FSR_OUTPUT_HEIGHT;
    copy[0x16] = 1; /* Native deferred image creation: no fatal GPU allocation. */
    s->image = native_create_image(manager, "_tew_rcas14", copy, 0);
    if (!s->image) { disabled(2); return original; }
    copy[0x16] = 0;
    native_init_image(s->image, copy, 0);
    /* A failed allocation leaves a zero native texture base, never drawn. */
    if (!s->allocation || d((u8 *)s->image+0xf0) != (u32)((u64)s->allocation>>8)) {
        disabled(3); return original;
    }
    s->code = tew_try_gpu_alloc(TEW_RCAS_GPU_BYTES, 256);
    if (!s->code || ((u64)s->code & 255) || ((u64)s->code >> 40)) {
        if (s->code) native_gpu_free(s->code);
        *(volatile u32 *)&s->code = 0;
        *((volatile u32 *)&s->code+1) = 0;
        disabled(4); return original;
    }
    tew_rcas_write(s->code);
    tew_rcas_header(s->ps);
    *(u32 *)(s->ps+8) = (u32)((u64)s->code>>8);
    *(u32 *)(s->ps+12) = (u32)((u64)s->code>>40);
    __asm__ volatile("sfence" ::: "memory");
    void *heap = native_heap();
    if (!heap) { disabled(5); return original; }
    s->target = native_heap_alloc(heap, "tew_rcas14", 0x228, 0x34, 0, 16, -1);
    if (!s->target) { disabled(5); return original; }
    native_rt_ctor(s->target, "tew_rcas14");
    native_rt_attach(s->target, s->image, (void *)0, (void *)0, (void *)0);
    if (d((u8 *)s->target+4) != TEW_FSR_OUTPUT_WIDTH || d((u8 *)s->target+8) != TEW_FSR_OUTPUT_HEIGHT ||
        q((u8 *)s->target+0x10) != (u64)s->image) {
        disabled(6); return original;
    }
    __atomic_store_n(&s->phase, 1, __ATOMIC_RELEASE);
    return original;
}

H void tew_rcas_viewport(u32 x, u32 y, u32 w, u32 h) {
    struct RcasState *s = &tew_rcas_state;
    s->owner = (u64)tls(native_gpu_tls_offset);
    s->x=x; s->y=y; s->w=w; s->h=h;
    native_viewport(x,y,w,h);
}

/* Match the native 0x62b4ea..0x62b564 slot update WITHOUT popping parameter
 * scopes (native 0x6d74b0 may unwind the caller's active shader scope). */
static void bind_image(u8 *context, u32 slot, void *image) {
    *(void **)(context + 0x60 + (usize)slot*16) = image;
    u32 flags = *((const u8 *)q(context+0x30270) + 0x10000 + slot);
    ++*(u64 *)(context+8);
    *(u64 *)(context+0x10) += flags & 1;
    *(u64 *)(context+0x18) += flags & 32;
    *(u64 *)(context+0x20) += flags & 64;
    *(u64 *)(context+0x28) += flags & 128;
    *(u64 *)(context+0x30) += flags & 2;
    *(u64 *)(context+0x38) += flags & 4;
}

#include "tew_fsr1_quality_render.h"

H void tew_rcas_scene(void **program, void **geo, u64 state, u32 flags) {
    if (!tew_fsr_quality_ready(program, geo)) {
        native_draw(program, geo, state, flags);
        return;
    }
    struct RcasState *s=&tew_rcas_state;
    if (__atomic_load_n(&s->phase, __ATOMIC_ACQUIRE) != 1 ||
        s->x || s->y || s->w != TEW_FSR_OUTPUT_WIDTH || s->h != TEW_FSR_OUTPUT_HEIGHT ||
        s->owner != (u64)tls(native_gpu_tls_offset)) goto fallback;
    u8 *gt=tls(native_gpu_tls_offset);
    u8 *context=(u8 *)q(tls(native_render_tls_offset));
    u8 *root=(u8 *)q(gt);
    void *output=(void *)q(gt+0x30);
    if (!context || !root || !output || output==s->target ||
        d(gt+0x40) || d(gt+0x44) || d(gt+0x48)!=TEW_FSR_OUTPUT_WIDTH || d(gt+0x4c)!=TEW_FSR_OUTPUT_HEIGHT ||
        !native_decl_table) goto fallback;
    u8 *param=(u8 *)q((u8 *)native_decl_table+0x188);
    if (!param) goto fallback;
    u32 slot=d(param+0x70);
    if (slot>=4096 || !q(context+0x30270)) goto fallback;
    void *source=(void *)q(context+0x60+(usize)slot*16);
    if (!source || source==s->image || !s->target || !s->image ||
        d((u8 *)s->image+0xf0)!=(u32)((u64)s->allocation>>8) ||
        q((u8 *)s->target+0x10)!=(u64)s->image ||
        q((u8 *)output+0x10)==(u64)s->image) goto fallback;
    if (!s->sync) {
        u8 *writer=(u8 *)q(root+0xd0);
        if (!writer || !q(writer+0x10)) goto fallback;
        u64 before=q(writer+0x10);
        native_cache_invalidate(writer,0,0x20000000,1);
        u64 after=q(writer+0x10);
        if (after==before || after<28) { disabled(7); goto fallback; }
        const u32 *tail=(const u32 *)(after-28);
        if (tail[0]!=0xc0055800 || tail[1]!=0xa0000000 || tail[2]!=1 ||
            tail[3] || tail[4] || tail[5] || tail[6]!=10) { disabled(7); goto fallback; }
        s->sync=1;
    }
    /* Complete previous RCAS reads before reusing the private target.
     * Native barrier includes a GPU completion label; no CPU busy wait. */
    native_rt_barrier(0,&s->target);
    native_bind_rt(&s->target,0,0);
    tew_scene_compositor_r04(program,geo,state,flags);
    native_rt_barrier(1,&s->target);
    native_bind_rt(&output,0,0);
    bind_image(context,slot,s->image);
    tew_draw_header_r14(program,geo,state,flags,s->ps);
    bind_image(context,slot,source);
    ++s->draw_count;
    return;
fallback:
    tew_scene_compositor_r04(program,geo,state,flags);
}
