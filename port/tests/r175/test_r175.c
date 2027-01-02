/* Round 175: in an in-between picture every layer of a model stands on the very same points as the one under it. */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../../src/gs/gs_interp_model.h"
typedef struct { float A[16], B[16], light[4]; } M;
static int fails;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); fails += !ok; }
static void turn(float a, float e, float x, float y, float z, float *m) {
    float r[16] = {cosf(a), 0, -sinf(a), 0, sinf(a) * sinf(e), cosf(e), cosf(a) * sinf(e), 0, sinf(a) * cosf(e), -sinf(e), cosf(a) * cosf(e), 0, x, y, z, 1};
    memcpy(m, r, sizeof(r));
}
/* as gs_draw.c does it for a paired block; `known`: the layer is in the lists */
static void place(const M *p, const M *c, float t, int model, int lit, M *o) {
    int k;
    for (k = 0; k < 16; k++) { o->A[k] = p->A[k] + (c->A[k] - p->A[k]) * t; o->B[k] = p->B[k] + (c->B[k] - p->B[k]) * t; }
    for (k = 0; k < 4; k++) o->light[k] = lit ? p->light[k] + (c->light[k] - p->light[k]) * t : c->light[k];
    if (model) { interp_bone(p->A, c->A, t, 1, o->A); interp_bone(p->B, c->B, t, 1, o->B); }
}
static float depth(const M *m, const float *v, float w) { /* 1 / distance: the game's grows toward the camera */
    float a = m->A[2] * v[0] + m->A[6] * v[1] + m->A[10] * v[2] + m->A[14], b = m->B[2] * v[0] + m->B[6] * v[1] + m->B[10] * v[2] + m->B[14];
    return floorf(16777215.0f * 10.0f / (b + (a - b) * w));
}
int main(void) {
    static const float layers[] = {1.0f, 5.0f, 6.0f};
    int n, k, l, lost[3] = {0, 0, 0}, old = 0, light = 0, all = 0;
    srand(7);
    for (n = 0; n < 4000; n++) {
        M p, c, base, o, was;
        float a = (rand() % 628) / 100.0f, d = (rand() % 60 - 30) / 100.0f, t = (1 + n % 7) / 8.0f;
        turn(a, d, 3, 1, 60, p.A); turn(a + d, d * 0.5f, 3.5f, 1.2f, 61, c.A); turn(a * 0.9f, d, 3, 2, 60, p.B); turn(a * 0.9f + d, d, 3.4f, 2.1f, 61, c.B);
        for (k = 0; k < 4; k++) { p.light[k] = k * 0.3f; c.light[k] = k * 0.3f + d; }
        place(&p, &c, t, interp_model_layer(0.0f), interp_lit_layer(0.0f), &base);
        place(&p, &c, t, 0, 0, &was); /* the rim light before round 175 */
        for (k = 0; k < 8; k++) {
            float v[3] = {(float)(rand() % 9 - 4), (float)(rand() % 9 - 4), (float)(rand() % 9 - 4)}, w = (rand() % 5) / 4.0f;
            all++;
            old += depth(&was, v, w) < depth(&base, v, w);
            for (l = 0; l < 3; l++) {
                place(&p, &c, t, interp_model_layer(layers[l]), interp_lit_layer(layers[l]), &o);
                lost[l] += depth(&o, v, w) != depth(&base, v, w);
                if (l == 2) light += memcmp(o.light, base.light, sizeof(o.light)) != 0;
            }
        }
    }
    printf("before: the rim light lost at %d of %d points\n", old, all);
    check("175 the old way does lose the rim light (the test sees the bug)", old > all / 10);
    check("175 shading, shine and rim light: at the depth of the model under them, at every step", !lost[0] && !lost[1] && !lost[2]);
    check("175 the rim light is lit from where the fighter's shading is", !light);
    check("175 the other programs' layers stay out (shadow 2, colours 3, debris 4)", !interp_model_layer(2) && !interp_model_layer(3) && !interp_model_layer(4) && !interp_lit_layer(5));
    return fails != 0;
}
