typedef unsigned char Byte;
typedef unsigned int U32;
typedef unsigned long long U64;

struct Mip {
    U32 level;
    U32 face;
    U32 width;
    U32 height;
    U32 size;
    U32 alignment_padding;
    Byte *pixels;
    U32 bytes_in_buffer;
};

_Static_assert(__builtin_offsetof(struct Mip, pixels) == 0x18, "native mip pixel field");
_Static_assert(__builtin_offsetof(struct Mip, bytes_in_buffer) == 0x20, "native mip byte count field");

static U64 fingerprint(const Byte *pixels, U32 size) {
    U64 hash = 0xcbf29ce484222325ULL;
    for (U32 i = 0; i < size; ++i)
        hash = (hash ^ pixels[i]) * 0x100000001b3ULL;
    return hash;
}

static U32 opacity565(U32 x, U32 start, U32 end) {
    U32 distance = x > start ? x - start : 0;
    U32 span = end - start;
    if (distance > span)
        distance = span;
    /* This UI format stores opacity in green and neutral Co/Cg in red/blue. */
    return 0x8010U | (((63 * distance + span / 2) / span) << 5);
}

static void smooth_mask(Byte *pixels, U32 stride, U32 rows, U32 left, U32 right,
                        U32 fade_start, U32 fade_end) {
    for (U32 col = left; col < right; ++col) {
        U32 x = col * 4;
        U32 c0 = opacity565(x + 3, fade_start, fade_end);
        U32 c1 = opacity565(x, fade_start, fade_end);
        /* BC3 alpha encodes black luma. The RGB565 selectors interpolate
           left to right in each four-pixel row: 1, 3, 2, 0. */
        U64 color = 0x2d2d2d2d00000000ULL | ((U64)c1 << 16) | c0;
        for (U32 row = 0; row < rows; ++row) {
            Byte *block = pixels + 16 * (row * stride + col);
            for (U32 byte = 0; byte < 8; ++byte) {
                block[byte] = 0;
                block[8 + byte] = (Byte)(color >> (8 * byte));
            }
        }
    }
}

void smooth_title_menu_mask(const struct Mip *mip, U32 size) {
    if (!mip || mip->level || mip->face || !mip->pixels ||
        mip->size != size || mip->bytes_in_buffer != size)
        return;
    if (size == 284672 && mip->width == 512 && mip->height == 556) {
        if (fingerprint(mip->pixels, size) == 0x5306f0be555ddc28ULL)
            smooth_mask(mip->pixels, 128, 128, 28, 70, 144, 256);
    } else if (size == 69296 && mip->width == 241 && mip->height == 283) {
        if (fingerprint(mip->pixels, size) == 0x9e7ec4d0224bada7ULL)
            smooth_mask(mip->pixels, 61, 71, 0, 61, 0, 60);
    }
}
