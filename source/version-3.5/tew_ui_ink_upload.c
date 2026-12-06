#include "tew_title_menu_mask.c"

struct AsyncImage {
    Byte before_pixels[0x58];
    Byte *pixels;
    Byte completed;
    Byte before_width[0x0b];
    U32 width;
    U32 height;
    U32 depth;
    U32 levels;
    Byte before_flags[0x50];
    unsigned short flags;
};

_Static_assert(__builtin_offsetof(struct AsyncImage, pixels) == 0x58, "native staging field");
_Static_assert(__builtin_offsetof(struct AsyncImage, width) == 0x6c, "native width field");
_Static_assert(__builtin_offsetof(struct AsyncImage, levels) == 0x78, "native level count");
_Static_assert(__builtin_offsetof(struct AsyncImage, flags) == 0xcc, "native texture flags");

static int same_hash(U64 actual, U64 expected) {
    /* Keep the immediate operands at 32 bits for the relocatable padding spans. */
    U32 high = (U32)(actual >> 32);
    __asm__("" : "+r"(high));
    return (U32)actual == (U32)expected && high == (U32)(expected >> 32);
}

void smooth_ui_ink_upload(const struct AsyncImage *image) {
    /* Unpadded 2D, one mip, format 11 (8 bits/texel). Both dimensions must be
       BC3 block aligned so the native byte count is exactly width * height. */
    if (!image->pixels || !image->completed || image->depth || image->levels != 1 ||
        (image->flags & 0xf803U) != 0x5800U)
        return;

    if (image->width == 512 && image->height == 556) {
        U64 hash = fingerprint(image->pixels, 512 * 556);
        if (same_hash(hash, 0x5306f0be555ddc28ULL) || same_hash(hash, 0x128d4f80f62ae51eULL) ||
            same_hash(hash, 0xc50bbfca7c45aadeULL)) {
            smooth_mask(image->pixels, 128, 128, 28, 70, 144, 256);
        } else if (same_hash(hash, 0xb95075a6f3900636ULL) || same_hash(hash, 0x0b067fc318b31764ULL) ||
                   same_hash(hash, 0x1099f466d08885aeULL) || same_hash(hash, 0xe96e4decc69e34f8ULL)) {
            smooth_mask(image->pixels, 128, 128, 0, 42, 32, 144);
        }
    } else if (image->width == 640 && image->height == 652) {
        U64 hash = fingerprint(image->pixels, 640 * 652);
        if (same_hash(hash, 0x03397ec5671dac16ULL) || same_hash(hash, 0x22fd1adfcfeec9beULL))
            smooth_mask(image->pixels + 35 * 160 * 16, 160, 128, 0, 42, 32, 144);
    }
}
