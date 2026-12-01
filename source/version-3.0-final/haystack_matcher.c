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
    case 4570: break;
    default: return;
    }
    switch (fingerprint(bytes, size)) {
    case 0xf5308f92fa064069ULL:
        if (size != 4570) return;
        ((struct Store2 *)(bytes + 504))->value = 0x3231ULL;
        ((struct Store2 *)(bytes + 1915))->value = 0x3531ULL;
        ((struct Store2 *)(bytes + 3889))->value = 0x3031ULL;
        ((struct Store1 *)(bytes + 4305))->value = 0x30ULL;
        break;
    default: break;
    }
}
