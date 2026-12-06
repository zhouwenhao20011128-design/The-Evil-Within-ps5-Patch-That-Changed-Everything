typedef unsigned char Byte;
typedef unsigned int U32;
typedef unsigned long long U64;

#ifndef TEW_EXTENDED_SCREEN_DIRT
static U32 load32(const Byte *data) {
    U32 word;
    __builtin_memcpy(&word, data, sizeof(word));
    return word;
}
#endif

static int is_horizontal_space(Byte ch) {
    return ch == ' ' || ch == '\t' || ch == '\r';
}

static Byte *skip_horizontal_space(Byte *pos, const Byte *end) {
    while (pos != end && is_horizontal_space(*pos))
        ++pos;
    return pos;
}

/* This code is relocated into short padding spans. Passing the two halves
 * independently keeps path recognition free of literal pools and movabs. */
static __attribute__((noinline)) int token_matches(const Byte *data, const Byte *end, U32 low, U32 high) {
    U64 hash = 0;
    for (; data != end; ++data)
        hash = hash * 131 + *data;
    return (U32)hash == low && (U32)(hash >> 32) == high;
}

static int lens_texture(const Byte *data, const Byte *end) {
    /* textures/particlesTNG/Lens_dirt/as_Lens_dirt001[_ng].tga */
    long size = end - data;
    return (size == 51 && token_matches(data, end, 0x53be7fffU, 0xcec94660U))
        || (size == 54 && token_matches(data, end, 0xab146185U, 0x16d495d4U));
}

static int paired_smudge_albedo(const Byte *data, const Byte *end) {
    /* textures/particlesTNG/Others/screenSmudge_Albedo.tga */
    return end - data == 52 && token_matches(data, end, 0x6762d455U, 0x826232abU);
}

static int paired_smudge_normal(const Byte *data, const Byte *end) {
    /* textures/particlesTNG/Nomal/screenSmudgeA_n_ng.tga */
    return end - data == 50 && token_matches(data, end, 0xfd4d9c37U, 0xc41ac268U);
}

#ifdef TEW_EXTENDED_SCREEN_DIRT
enum OverlayStage { OTHER, LIT_SMUDGE, CUTSCENE_SMUDGE, DIRT_HIT, DIRT_SMUDGE };

static enum OverlayStage overlay_stage(const Byte *data, const Byte *end) {
    long size = end - data;
    if ((size == 15 && token_matches(data, end, 0x52207a37U, 0x66debeceU))  /* Smudge_Lit_Left */
        || (size == 16 && token_matches(data, end, 0x707a43d0U, 0xa3fba394U))) /* Smudge_Lit_Right */
        return LIT_SMUDGE;
    if (size == 26 && token_matches(data, end, 0x68d5e89dU, 0x42c1bfc7U)) /* ScreenParticleStage0_Copy1 */
        return CUTSCENE_SMUDGE;
    if (size == 15 && token_matches(data, end, 0xc802d9e0U, 0x07788113U)) /* Screen_DirtHitA */
        return DIRT_HIT;
    if (size == 11 && token_matches(data, end, 0x9a96c1efU, 0xcbff7784U)) /* Dirt_Smudge */
        return DIRT_SMUDGE;
    return OTHER;
}

/* Return 1 for dedicated lens dirt and 2 for a layer that also needs its
 * matching normal or vector texture. A generic flare or dirt-splash texture
 * may be used by unrelated stages, so those paths require the stage name. */
static int overlay_texture(enum OverlayStage stage, const Byte *data, const Byte *end) {
    long size = end - data;
    if (lens_texture(data, end))
        return 1;
    if (stage == CUTSCENE_SMUDGE && size == 52 && token_matches(data, end, 0x8028ecaaU, 0x2fae1937U)) /* Flare/chaos_scrnSmudgeA_ng.tga */
        return 1;
    if (stage == DIRT_HIT && size == 43 && token_matches(data, end, 0xabc09227U, 0x9f5eb720U)) /* Flare/as_flare001.tga */
        return 1;
    if (stage == LIT_SMUDGE && paired_smudge_albedo(data, end))
        return 2;
    if (stage == DIRT_SMUDGE && size == 59 && token_matches(data, end, 0xbe0514aeU, 0xab002484U)) /* Screen/jo_Screen_DirtSplash_01_ng.tga */
        return 2;
    return -1;
}

static int overlay_normal(enum OverlayStage stage, const Byte *data, const Byte *end) {
    long size = end - data;
    if (stage == LIT_SMUDGE)
        return paired_smudge_normal(data, end)
            || (size == 52 && token_matches(data, end, 0x29ba6cb3U, 0x6922e6aaU)); /* Others/screenSmudge_Vector.tga */
    return stage == DIRT_SMUDGE && size == 58
        && token_matches(data, end, 0xfbee9946U, 0x7d8ccee5U); /* Nomal/jo_dust_scrnspacenormal_ng.tga */
}
#endif

static void erase_stage(Byte *start, Byte *end) {
    for (Byte *pos = start; pos != end; ++pos) {
        if (*pos != '\r' && *pos != '\n')
            *pos = ' ';
    }
}

void strip_authored_lens_dirt(Byte *data, U32 size) {
    if (!data || size < 96 || size > 65536 || data[0] != '{')
        return;

    /* Most particle declarations begin with a p1 header. Some wet-screen
     * effects begin directly with a quoted stage and use the default header. */
    Byte *end = data + size;
    Byte *cursor = data + 1;
    while (cursor != end && (is_horizontal_space(*cursor) || *cursor == '\n'))
        ++cursor;
    if (end - cursor < 3)
        return;
    int has_header = cursor[0] == 'p' && cursor[1] == '1' && is_horizontal_space(cursor[2]);
#ifdef TEW_EXTENDED_SCREEN_DIRT
    if (!has_header && cursor[0] != '"')
#else
    if (!has_header)
#endif
        return;

    Byte *stage = 0;
#ifndef TEW_EXTENDED_SCREEN_DIRT
    Byte *paired_stage = 0;
    Byte *paired_stage_end = 0;
    Byte *named_lens_stage = 0;
    Byte *named_lens_stage_end = 0;
#endif
    int stage_name = 0;
    int screen = 0;
    int texture = 0;
    int normal = 0;
    while (cursor != end) {
        Byte *line = cursor;
        while (cursor != end && *cursor != '\n')
            ++cursor;
        Byte *last = cursor;
        if (cursor != end)
            ++cursor;
        while (last != line && is_horizontal_space(last[-1]))
            --last;
        Byte *first = skip_horizontal_space(line, last);
        if (first == last)
            continue;
        if (last - first == 1 && *first == '}') {
            if (!stage) {
#ifndef TEW_EXTENDED_SCREEN_DIRT
                if (named_lens_stage) {
                    erase_stage(named_lens_stage, named_lens_stage_end);
                    if (paired_stage)
                        erase_stage(paired_stage, paired_stage_end);
                }
#endif
                return;
            }
#ifdef TEW_EXTENDED_SCREEN_DIRT
            if (screen == 1 && (texture == 1 || (texture == 2 && normal == 1)))
                erase_stage(stage, last);
#else
            if (screen == 1 && texture == 1) {
                if (stage_name == 1) {
                    named_lens_stage = stage;
                    named_lens_stage_end = last;
                } else {
                    erase_stage(stage, last);
                }
            } else if (screen == 1 && stage_name == 2 && texture == 2 && normal == 1) {
                paired_stage = stage;
                paired_stage_end = last;
            }
#endif
            stage = 0;
            continue;
        }
        if (!stage) {
            if (*first != '"' || last[-1] != '{')
                continue;
            Byte *name = first + 1;
            Byte *name_end = name;
            while (name_end != last && *name_end != '"')
                ++name_end;
            if (name_end == last || skip_horizontal_space(name_end + 1, last) != last - 1)
                continue;
            stage = line;
#ifdef TEW_EXTENDED_SCREEN_DIRT
            stage_name = overlay_stage(name, name_end);
#else
            stage_name = 0;
            if (name_end - name == 16) {
                if (load32(name) == 0x65726353U && token_matches(name, name_end, 0x2fe2aaa9U, 0xdc41976aU))
                    stage_name = 1; /* Screen_LensDirtA */
                else if (load32(name) == 0x64756d53U && token_matches(name, name_end, 0x707a43d0U, 0xa3fba394U))
                    stage_name = 2; /* Smudge_Lit_Right */
            }
#endif
            screen = texture = normal = 0;
            continue;
        }
        if (*first == '"' || last[-1] == '{')
            return; /* Unknown nested stage form. */
        if (last - first < 4 || !is_horizontal_space(first[2])) {
#ifdef TEW_EXTENDED_SCREEN_DIRT
            if ((stage_name == LIT_SMUDGE || stage_name == DIRT_SMUDGE) && last - first >= 5 && first[0] == 'l'
#else
            if (stage_name == 2 && last - first >= 5 && first[0] == 'l'
#endif
                && first[1] == '1' && first[2] == '0' && is_horizontal_space(first[3])) {
                const Byte *value = skip_horizontal_space(first + 3, last);
#ifdef TEW_EXTENDED_SCREEN_DIRT
                normal = !normal && overlay_normal(stage_name, value, last) ? 1 : -1;
#else
                normal = !normal && paired_smudge_normal(value, last) ? 1 : -1;
#endif
            }
            continue;
        }
        const Byte *value = skip_horizontal_space(first + 2, last);
        if (first[0] == 'z' && first[1] == '2')
            screen = !screen && last - value == 1 && *value == '4' ? 1 : -1;
        else if (first[0] == 'm' && first[1] == '0') {
            if (texture)
                texture = -1;
#ifdef TEW_EXTENDED_SCREEN_DIRT
            else
                texture = overlay_texture(stage_name, value, last);
#else
            else if (lens_texture(value, last))
                texture = 1;
            else
                texture = stage_name == 2 && paired_smudge_albedo(value, last) ? 2 : -1;
#endif
        }
    }
}
