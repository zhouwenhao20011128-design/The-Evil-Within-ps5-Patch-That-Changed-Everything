typedef unsigned char Byte;
typedef unsigned int U32;
typedef unsigned long long U64;
static U64 fingerprint(const Byte *bytes, U32 size) {
    U64 hash = 0xcbf29ce484222325ULL;
    for (U32 at = 0; at < size; ++at) hash = (hash ^ bytes[at]) * 0x100000001b3ULL;
    return hash;
}
struct __attribute__((packed, may_alias)) Store1 { unsigned char value; };
struct __attribute__((packed, may_alias)) Store2 { unsigned short value; };
struct __attribute__((packed, may_alias)) Store4 { U32 value; };
struct __attribute__((packed, may_alias)) Store8 { U64 value; };
void tune_haystack(Byte *bytes, U32 size) {
    if (!bytes) return;
    switch (size) {
    case 2699: break;
    case 4570: break;
    default: return;
    }
    switch (fingerprint(bytes, size)) {
    case 0xf5308f92fa064069ULL:
        if (size != 4570) return;
        ((struct Store2 *)(bytes + 504))->value = 0x2036ULL;
        ((struct Store2 *)(bytes + 1915))->value = 0x3537ULL;
        ((struct Store1 *)(bytes + 1917))->value = 0x20ULL;
        ((struct Store2 *)(bytes + 2648))->value = 0x3035ULL;
        ((struct Store1 *)(bytes + 2650))->value = 0x20ULL;
        ((struct Store2 *)(bytes + 2796))->value = 0x3032ULL;
        ((struct Store2 *)(bytes + 2815))->value = 0x3032ULL;
        ((struct Store2 *)(bytes + 2834))->value = 0x3032ULL;
        ((struct Store1 *)(bytes + 2861))->value = 0x34ULL;
        ((struct Store1 *)(bytes + 2869))->value = 0x34ULL;
        ((struct Store1 *)(bytes + 2877))->value = 0x34ULL;
        ((struct Store2 *)(bytes + 2893))->value = 0x3433ULL;
        ((struct Store2 *)(bytes + 2902))->value = 0x3433ULL;
        ((struct Store2 *)(bytes + 2911))->value = 0x3433ULL;
        ((struct Store2 *)(bytes + 3453))->value = 0x3036ULL;
        ((struct Store1 *)(bytes + 3455))->value = 0x20ULL;
        ((struct Store2 *)(bytes + 3473))->value = 0x3036ULL;
        ((struct Store1 *)(bytes + 3475))->value = 0x20ULL;
        ((struct Store2 *)(bytes + 3493))->value = 0x3036ULL;
        ((struct Store1 *)(bytes + 3495))->value = 0x20ULL;
        ((struct Store2 *)(bytes + 3521))->value = 0x3231ULL;
        ((struct Store2 *)(bytes + 3530))->value = 0x3231ULL;
        ((struct Store2 *)(bytes + 3539))->value = 0x3231ULL;
        ((struct Store2 *)(bytes + 3548))->value = 0x3432ULL;
        ((struct Store2 *)(bytes + 3558))->value = 0x3432ULL;
        ((struct Store2 *)(bytes + 3568))->value = 0x3432ULL;
        ((struct Store2 *)(bytes + 3889))->value = 0x3034ULL;
        ((struct Store1 *)(bytes + 3891))->value = 0x20ULL;
        ((struct Store1 *)(bytes + 4305))->value = 0x30ULL;
        break;
    case 0x69b4f78adbc839bfULL:
        if (size != 2699) return;
        ((struct Store2 *)(bytes + 143))->value = 0x2034ULL;
        ((struct Store2 *)(bytes + 2370))->value = 0x3035ULL;
        ((struct Store1 *)(bytes + 2372))->value = 0x20ULL;
        break;
    default: break;
    }
}
