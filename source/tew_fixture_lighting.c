/* Same-size changes to exact, audited lamp resources. Called after mip read
 * and on the declaration loader's writable text copies. */
typedef unsigned char Byte;
typedef unsigned short Word;
typedef unsigned int U32;
typedef unsigned long long U64;

struct Mip {
    U32 level, face, width, height, size, padding;
    Byte *data;
    U32 count, capacity;
    U64 reserved;
};
struct TextureRule { U64 hash; U32 width, height, count; };
struct ParticleRule { U64 hash; U32 size, first_edit, edit_count; };
struct TextEdit { U32 offset, size; char value[32]; };
_Static_assert(sizeof(struct Mip) == 48, "native mip stride");

/* The builder generates exact format- and content-checked targets. */
#include "fixture-lighting-targets.h"

static U64 fingerprint(U64 hash, const Byte *bytes, U32 size) {
    for (U32 at = 0; at < size; ++at) hash = (hash ^ bytes[at]) * 0x100000001b3ULL;
    return hash;
}

static U32 scaled_channel(U32 value) { return (value * 3 + 2) >> 2; }

static U32 scaled_rgb565(U32 value) {
    return (scaled_channel(value >> 11) << 11) |
           (scaled_channel((value >> 5) & 63) << 5) |
           scaled_channel(value & 31);
}

static void dim_block(Byte *data) {
    U32 first = data[0] | ((U32)data[1] << 8);
    U32 second = data[2] | ((U32)data[3] << 8);
    U32 a = scaled_rgb565(first), b = scaled_rgb565(second);
    U32 flip = 0;
    // BC1 orders its endpoints to choose the palette and transparency mode.
    // Remap selectors only when a swap is required to preserve that mode.
    if (first > second) {
        if (a == b) ++a; // Reduced channels cannot reach the RGB565 maximum.
        else if (a < b) flip = 1;
    } else if (a > b) flip = 2;
    if (flip) {
        U32 swap = a; a = b; b = swap;
        for (U32 index = 4; index < 8; ++index) {
            U32 bits = data[index];
            data[index] = (Byte)(bits ^ (flip == 1 ? 0x55 : ((~(bits >> 1)) & 0x55)));
        }
    }
    data[0] = (Byte)a; data[1] = (Byte)(a >> 8);
    data[2] = (Byte)b; data[3] = (Byte)(b >> 8);
}

void dim_fixture_texture(struct Mip *mips, U32 slot) {
    if (!mips) return;
    U32 count = slot == 192 ? 5 : 7;
    U32 width = mips[0].width, height = mips[0].height;
    U32 matches_shape = 0;
    for (U32 i = 0; i < TEXTURE_COUNT; ++i)
        if (light_textures[i].width == width && light_textures[i].height == height && light_textures[i].count == count)
            matches_shape = 1;
    if (!matches_shape) return;

    U64 hash = 0xcbf29ce484222325ULL;
    for (U32 level = 0; level < count; ++level) {
        const struct Mip *mip = &mips[level];
        U32 bytes = width * height / 2;
        if (mip->level != level || mip->face || mip->width != width || mip->height != height ||
            mip->size != bytes || mip->count != bytes || mip->capacity < bytes || !mip->data) return;
        hash = fingerprint(hash, mip->data, bytes);
        width >>= 1; height >>= 1;
    }
    for (U32 i = 0; i < TEXTURE_COUNT; ++i) {
        const struct TextureRule *rule = &light_textures[i];
        if (rule->hash != hash || rule->count != count || rule->width != mips->width || rule->height != mips->height) continue;
        for (U32 level = 0; level < count; ++level)
            for (U32 offset = 0; offset < mips[level].size; offset += 8)
                dim_block(mips[level].data + offset);
        return;
    }
}

void dim_fixture_particles(Byte *bytes, U32 size) {
    if (!bytes) return;
    U64 hash = 0;
    int hashed = 0;
    for (U32 i = 0; i < PARTICLE_COUNT; ++i) {
        const struct ParticleRule *rule = &light_particles[i];
        if (size != rule->size) continue;
        if (!hashed) { hash = fingerprint(0xcbf29ce484222325ULL, bytes, size); hashed = 1; }
        if (hash != rule->hash) continue;
        for (U32 edit = 0; edit < rule->edit_count; ++edit) {
            const struct TextEdit *row = &light_edits[rule->first_edit + edit];
            for (U32 offset = 0; offset < row->size; ++offset) bytes[row->offset + offset] = (Byte)row->value[offset];
        }
        return;
    }
}
