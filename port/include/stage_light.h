/* Round 186: the light of the place on the fighters (F1 > Effects, "look_stage_light"). Pure: no game types, whole
   numbers. The colours are what the stage shows, measured in its own picture: its sky (the top of the shot) and its
   ground (the bottom), the median of eight shots of its opening. A stage that is not here lights nobody. */
#ifndef STAGE_LIGHT_H
#define STAGE_LIGHT_H
typedef struct StageLightRow { int id; const char *file; unsigned char sky[3], ground[3]; } StageLightRow;
typedef struct StageLight { int shade[3], lit[3], rim[3]; } StageLight; /* multipliers, 256 = as it is; the rim's colour, 0..255 */
static const StageLightRow kStageLight[] = {
#include "stage_light_table.inc"
};
#define STAGE_LIGHTS ((int)(sizeof(kStageLight) / sizeof(kStageLight[0])))
static int stl_same(const char *a, const char *b) { while (*a && *a == *b) { a++; b++; } return *a == *b; }
static int stl_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }
static const StageLightRow *stage_light_row(int id, const char *file) {
    int i;
    for (i = 0; i < STAGE_LIGHTS; i++) {
        const StageLightRow *r = &kStageLight[i];
        if (file && *file ? r->file && stl_same(r->file, file) : !r->file && r->id == id) { return r; }
    }
    return 0;
}
/* A colour as a cast: each channel against the mean of the three, 256 = neutral, held to a quarter either way. */
static void stl_cast(const int *c, int *out) {
    int k, mean = (c[0] + c[1] + c[2]) / 3;
    for (k = 0; k < 3; k++) { out[k] = stl_clamp(mean < 8 ? 256 : c[k] * 256 / mean, 192, 320); }
    /* A green place (Namek): skin in green light looks ill, so what is green beyond the other two is mostly let go. */
    k = out[0] > out[2] ? out[0] : out[2];
    if (out[1] > k && out[1] > 256) { out[1] = 256 + (out[1] - 256) / 3; out[0] = out[0] < 256 ? 256 - (256 - out[0]) / 2 : out[0]; out[2] = out[2] < 256 ? 256 - (256 - out[2]) / 2 : out[2]; }
}
/* What the place does to a fighter at `strength` (0..100). 0 = nothing at all. The shadow takes the sky's colour, what is
   lit a little of the sky's and the ground's together and never gets brighter (it is a layer that takes away), and a
   dark place darkens both. Skin has to stay skin: at full strength no channel of the lit side loses over an eighth. */
static int stage_light_make(const StageLightRow *r, int strength, const int *rim, StageLight *o) {
    int hi = 256, k, sky[3], mix[3], cs[3], cm[3], lum, dark, top = 1, high = 1, any = 0;
    strength = r ? stl_clamp(strength, 0, 100) : 0;
    for (k = 0; k < 3; k++) { o->shade[k] = o->lit[k] = 256; o->rim[k] = rim[k]; }
    if (strength == 0) { return 0; }
    for (k = 0; k < 3; k++) { sky[k] = r->sky[k]; mix[k] = (r->sky[k] * 3 + r->ground[k] * 2) / 5; }
    stl_cast(sky, cs);
    stl_cast(mix, cm);
    lum = (mix[0] * 77 + mix[1] * 150 + mix[2] * 29) >> 8;
    dark = stl_clamp(96 - lum, 0, 64); /* 0 by day, 64 in a pitch-black place */
    for (k = 0; k < 3; k++) {
        cs[k] = 256 + (cs[k] - 256) * 70 / 100;
        cm[k] = 256 + (cm[k] - 256) * 28 / 100;
        if (cm[k] > top) { top = cm[k]; }
        if (sky[k] > high) { high = sky[k]; }
    }
    /* the shadow's strongest channel stays as it was: a warm shadow must not become as light as what is lit */
    for (k = 0; k < 3; k++) { if (cs[k] > hi) { hi = cs[k]; } }
    for (k = 0; k < 3; k++) { cs[k] = cs[k] * 256 / hi; }
    for (k = 0; k < 3; k++) {
        int lit = stl_clamp(cm[k] * 256 / top * (512 - dark) / 512, 226, 256);
        int shade = stl_clamp(cs[k] * (384 - dark) / 384, 150, 256);
        int glow = high < 24 ? rim[k] : 70 + sky[k] * 185 / high;
        o->lit[k] = 256 + (lit - 256) * strength / 100;
        o->shade[k] = 256 + (shade - 256) * strength / 100;
        o->rim[k] = rim[k] + (glow - rim[k]) * strength * 65 / 10000;
        any |= o->lit[k] != 256 || o->shade[k] != 256;
    }
    return any;
}
#endif
