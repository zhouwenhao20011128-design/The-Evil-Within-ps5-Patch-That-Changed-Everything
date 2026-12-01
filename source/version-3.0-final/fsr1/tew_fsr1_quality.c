/* Keep the selected resolution's scanout shim. The 4K output also needs the
 * r12 alignment fix for requests that already meet its size floor. */
#include "tew_fsr1_dimensions.h"
typedef unsigned int u32;
#define H __attribute__((visibility("hidden")))
extern H void *native_output_allocate(u32, u32, u32);
extern H void *native_existing_alloc_shim(u32, u32, u32);

H void *tew_output_allocate_r12(u32 size, u32 alignment, u32 type, const u32 *image) {
#if TEW_FSR_OUTPUT_WIDTH == 3840 && TEW_FSR_OUTPUT_HEIGHT == 2160
    if (!image || image[0x6c/4] != 3840 || image[0x70/4] != 2160 || size < 0x1fa4000)
        return native_existing_alloc_shim(size, alignment, type);
    if (size < 0x1fe0000) size = 0x1fe0000;
    if (alignment < 0x10000) alignment = 0x10000;
    return native_output_allocate(size, alignment, type);
#else
    (void)image;
    return native_existing_alloc_shim(size, alignment, type);
#endif
}
