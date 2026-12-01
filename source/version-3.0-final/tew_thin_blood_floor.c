/* Recover a dry sound under a verified Chapter 3 floor stain. */
typedef unsigned int u32;
typedef signed long long i64;

#define H __attribute__((visibility("hidden")))

struct RayPoint { u32 x, y, z, padding; };
struct RayHit { u32 words[24]; };

extern H void *native_footstep_world;
extern H unsigned char native_floor_raycast(void *world, struct RayHit *hit,
    const struct RayPoint *start, const struct RayPoint *end, u32 mask, u32 owner,
    u32 filter, u32 classes, u32 excluded);

/* Quantized XY triangles from the placed floor decals, shared across readers. */
#include "tew_thin_blood_geometry.h"

static i64 side(const short *a, const short *b, int x, int y)
{
    return (i64)(b[0] - a[0]) * (y - a[1]) - (i64)(b[1] - a[1]) * (x - a[0]);
}

static int stain_contains(u32 x, u32 y)
{
    /* In the village, these coordinates have 1/256-unit significands.
       Drop two low bits to use the 1/64-unit contact table. */
    if (x >> 23 != 0x18e || y >> 23 != 0x8e)
        return 0;
    int px = -STAIN_ORIGIN_X * 64 - (int)(((x & 0x7fffff) | 0x800000) >> 2);
    int py = (int)(((y & 0x7fffff) | 0x800000) >> 2) - STAIN_ORIGIN_Y * 64;
    if (px < STAIN_MIN_X || px > STAIN_MAX_X || py < STAIN_MIN_Y || py > STAIN_MAX_Y)
        return 0;

    for (unsigned i = 0; i < sizeof(stain_triangles) / sizeof(stain_triangles[0]); ++i) {
        const unsigned char *t = stain_triangles[i];
        const short *a = stain_xy[t[0]], *b = stain_xy[t[1]], *c = stain_xy[t[2]];
        i64 ab = side(a, b, px, py), bc = side(b, c, px, py), ca = side(c, a, px, py);
        if ((ab >= 0 && bc >= 0 && ca >= 0) || (ab <= 0 && bc <= 0 && ca <= 0))
            return 1;
    }
    return 0;
}

H unsigned tew_thin_blood_dry_floor(const float *point, unsigned owner)
{
    if (!point)
        return 0;
    u32 x, y, z;
    __builtin_memcpy(&x, point, sizeof(x));
    __builtin_memcpy(&y, point + 1, sizeof(y));
    __builtin_memcpy(&z, point + 2, sizeof(z));
    if (z < 0x452a5800 || z > 0x452ac000 || !stain_contains(x, y)) /* 2725.5–2732 */
        return 0;

    void *world = native_footstep_world;
    if (!world)
        return 0;

    /* Start under the stain placements and recheck the nearby village floor. */
    const struct RayPoint start __attribute__((aligned(16))) = {x, y, 0x452a7ccd, 0}; /* 2727.8 */
    const struct RayPoint end __attribute__((aligned(16))) = {x, y, 0x4529f000, 0}; /* 2719 */
    struct RayHit hit __attribute__((aligned(16))) = {{0}};
    hit.words[0x1c / 4] = 0xffff;
    if (!native_floor_raycast(world, &hit, &start, &end, 0x1b, owner, 1, 0x3e, 0xffff))
        return 0;

    unsigned surface = hit.words[0x28 / 4];
    return surface == 4 || surface == 28 ? surface : 0;
}
