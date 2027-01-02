/* Smooth motion: how a model's block is placed in an in-between picture (gs_draw.c interp_build_view; also
   port/tests/r175). Every layer drawn over the same triangles MUST be placed the same way: the depth test is "greater
   or equal", so a layer that lands a hair behind the one under it is lost, in the in-between pictures only, and
   flickers. Layer 5 did (the shine of a model), and round 169's rim light, layer 6, did too (round 175; the user saw the
   fighters' brightness flicker with the modern look). A new layer over a model goes in both lists. */
#ifndef GS_INTERP_MODEL_H
#define GS_INTERP_MODEL_H
#include <math.h>
/* drawn with a model's two bones: 0 texture, 1 shading, 5 shine, 6 rim light */
static int interp_model_layer(float layer) {
    return layer <= 1.0f || layer == 5.0f || layer == 6.0f;
}
/* of those, the ones whose `light` is the fighter's light direction, which turns with it */
static int interp_lit_layer(float layer) {
    return layer <= 1.0f || layer == 6.0f;
}
/* A bone half way: the average of the two matrices, with each axis given back its length (the average of two
   directions is shorter than either), and, for a bone that holds the place as seen from the camera, the place
   moved around the camera and not through the chord. */
static void interp_bone(const float *p, const float *c, float t, int around, float *o) {
    int col, k;

    for (k = 0; k < 16; k++) {
        o[k] = p[k] + (c[k] - p[k]) * t;
    }
    for (col = 0; col < (around ? 4 : 3); col++) {
        const float *a = &p[col * 4], *b = &c[col * 4];
        float *m = &o[col * 4];
        float la = sqrtf(a[0] * a[0] + a[1] * a[1] + a[2] * a[2]), lb = sqrtf(b[0] * b[0] + b[1] * b[1] + b[2] * b[2]);
        float lm = sqrtf(m[0] * m[0] + m[1] * m[1] + m[2] * m[2]), want = la + (lb - la) * t;
        if (lm > 1e-12f && la > 1e-12f && lb > 1e-12f && lm > 0.3f * want) {
            float f = want / lm;
            m[0] *= f;
            m[1] *= f;
            m[2] *= f;
        }
    }
}
#endif
