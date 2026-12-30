/*
 * Round 169: the modern camera (F1 > Effects): the fight camera as it is shown, dressed as a camera operator would
 * film it: a little inertia, a tilt into fast turns, a short shake and push in when a hit lands, and the player's own
 * distance and height. From the BT4decomp port's "Camera" setting and PRODIGYBT3's Tenkaichi3-PAL-Online (AGPL-3.0;
 * there a script for two fighters): here one state a view, so it follows any number of fighters and a split screen.
 *
 * Only a view's copy of the pose changes (src/battle/btl_cam.c): the fight never reads it back. Technique and
 * transformation cuts, fixed and frozen cameras stay the game's, and a jump of the game's camera takes this one along.
 * This file is the renderer's side (hardware floats); btl_cam.c hands the pose over.
 */
#include <math.h>
#include <string.h>

extern int Port_Setting(const char *name, int def);

#define PI 3.14159265f
typedef struct {
    int have, obj, hp, foe, foeHp;
    unsigned clock;
    float pos[3], rot[3], gamePos[3], gameYaw, roll, shake, shakeAmp, push, pushAmp;
} View;
static View sView[8];

static float wrap(float a) { return a - 2.0f * PI * floorf((a + PI) / (2.0f * PI)); }
static float clampf(float v, float a, float b) { return v < a ? a : v > b ? b : v; }
static float wobble(float t, float seed) { return sinf(t * 47.0f + seed) * 0.6f + sinf(t * 83.0f + seed * 2.3f) * 0.4f; }

/* R = Ry Rz Rx, as src/sys/vu0_b_c.c Vu0View_SetRotTrans builds it; column 2 is where the camera looks */
static void rotation(const float r[3], float R[3][3]) {
    float sx = sinf(r[0]), cx = cosf(r[0]), sz = sinf(r[2]), cz = cosf(r[2]), sy = sinf(r[1]), cy = cosf(r[1]);
    float X[3][3] = {{1, 0, 0}, {0, cx, -sx}, {0, sx, cx}}, Z[3][3] = {{cz, -sz, 0}, {sz, cz, 0}, {0, 0, 1}};
    float Y[3][3] = {{cy, 0, sy}, {0, 1, 0}, {-sy, 0, cy}}, T[3][3];
    int i, j;
    for (i = 0; i < 3; i++) { for (j = 0; j < 3; j++) { T[i][j] = Z[i][0] * X[0][j] + Z[i][1] * X[1][j] + Z[i][2] * X[2][j]; } }
    for (i = 0; i < 3; i++) { for (j = 0; j < 3; j++) { R[i][j] = Y[i][0] * T[0][j] + Y[i][1] * T[1][j] + Y[i][2] * T[2][j]; } }
}

/* how high a point is seen from the camera (view space y of its direction) */
static float seen_at(const float pos[3], const float rot[3], const float p[3]) {
    float R[3][3], d[3], o[3], l;
    int j;
    rotation(rot, R);
    for (j = 0; j < 3; j++) { d[j] = p[j] - pos[j]; }
    for (j = 0; j < 3; j++) { o[j] = d[0] * R[0][j] + d[1] * R[1][j] + d[2] * R[2][j]; }
    l = sqrtf(o[0] * o[0] + o[1] * o[1] + o[2] * o[2]);
    return l > 0.0f ? o[1] / l : 0.0f;
}

void Port_CamModernReset(void) { memset(sView, 0, sizeof(sView)); }

/* view: 0..7; obj: whose camera; foe: who it fights; cut: the game's own framing. Changes pos and rot; 1 if it did. */
int Port_CamModern(int view, int obj, int foe, int hp, int foeHp, int cut, int paused, const float *target, float *pos, float *rot) {
    View *c;
    float d[3], want[3], wrot[3], dist, lag, tilt, react, away, high, push = 0.0f, s = 0.0f, orot[3], roll, yawRate;
    int i, ok = 1;

    if (view < 0 || view >= 8) { return 0; }
    c = &sView[view];
    if (!Port_Setting("cam_modern", 0) || cut) { c->have = 0; return 0; }
    lag = clampf((float)Port_Setting("cam_lag", 35), 0.0f, 100.0f);
    tilt = clampf((float)Port_Setting("cam_tilt", 40), 0.0f, 100.0f);
    react = clampf((float)Port_Setting("cam_react", 50), 0.0f, 100.0f);
    away = clampf((float)Port_Setting("cam_distance", 0), -50.0f, 50.0f);
    high = clampf((float)Port_Setting("cam_height", 0), -50.0f, 50.0f);
    for (i = 0; i < 3; i++) {
        ok &= isfinite(pos[i]) && isfinite(rot[i]) && isfinite(target[i]);
        d[i] = pos[i] - target[i];
    }
    if (!ok) { c->have = 0; return 0; }
    if (c->obj != obj) { c->have = 0; c->obj = obj; }
    if (c->foe != foe) { c->foe = foe; c->foeHp = foeHp; } /* (another target's health is not a hit) */
    dist = sqrtf(d[0] * d[0] + d[1] * d[1] + d[2] * d[2]);
    if (paused && c->have) {
        for (i = 0; i < 3; i++) { pos[i] = c->pos[i]; rot[i] = c->rot[i]; }
        rot[2] = wrap(rot[2] + c->roll);
        return 1;
    }
    c->clock++;

    if (c->have && hp >= 0 && c->hp >= 0 && hp < c->hp) {
        float dmg = (float)(c->hp - hp);
        c->shake = c->push = 1.0f;
        c->shakeAmp = fminf(1.0f, 0.35f + dmg / 4000.0f);
        c->pushAmp = fminf(1.0f, 0.4f + dmg / 5000.0f);
    } else if (c->have && foeHp >= 0 && c->foeHp >= 0 && foeHp < c->foeHp) {
        float dmg = (float)(c->foeHp - foeHp);
        if (c->shake < 0.5f) { c->shake = 1.0f; c->shakeAmp = fminf(0.5f, 0.15f + dmg / 8000.0f); }
        c->push = 1.0f;
        c->pushAmp = fminf(0.6f, 0.25f + dmg / 8000.0f);
    }
    c->hp = hp;
    c->foeHp = foeHp;

    /* the player's framing: along the line from the target, higher or lower (+Y is down), aimed again */
    for (i = 0; i < 3; i++) { want[i] = target[i] + d[i] * (1.0f + away / 100.0f); wrot[i] = rot[i]; }
    want[1] -= dist * (high / 100.0f) * 0.6f;
    if (away != 0.0f || high != 0.0f) {
        float before = seen_at(pos, rot, target);
        for (i = 0; i < 4; i++) {
            float r1[3] = {wrot[0] + 0.002f, wrot[1], wrot[2]}, h0 = seen_at(want, wrot, target), slope = (seen_at(want, r1, target) - h0) / 0.002f;
            if (fabsf(slope) < 1e-4f) { break; }
            wrot[0] -= clampf((h0 - before) / slope, -0.5f, 0.5f);
        }
    }
    if (c->have) { /* a jump of the game's camera: the shown one goes with it */
        float j0 = want[0] - c->gamePos[0], j1 = want[1] - c->gamePos[1], j2 = want[2] - c->gamePos[2];
        if (sqrtf(j0 * j0 + j1 * j1 + j2 * j2) > dist * 0.9f + 1.0f || fabsf(wrap(rot[1] - c->gameYaw)) > 0.9f) { c->have = 0; }
    }
    yawRate = c->have ? wrap(rot[1] - c->gameYaw) : 0.0f;
    memcpy(c->gamePos, want, sizeof(want));
    c->gameYaw = rot[1];
    roll = clampf(-yawRate * 1.6f, -0.07f, 0.07f) * (tilt / 50.0f);
    c->roll = c->have ? c->roll + (roll - c->roll) * 0.12f : 0.0f;
    if (!c->have) {
        memcpy(c->pos, want, sizeof(want));
        memcpy(c->rot, wrot, sizeof(wrot));
        c->have = 1;
    } else {
        float k = 1.0f - lag / 100.0f * 0.82f, kr = fminf(1.0f, k * 1.25f);
        for (i = 0; i < 3; i++) {
            c->pos[i] += (want[i] - c->pos[i]) * k;
            c->rot[i] = wrap(c->rot[i] + wrap(wrot[i] - c->rot[i]) * kr);
        }
    }
    if (c->push > 0.0f) { push = c->pushAmp * c->push * c->push * 0.08f * (react / 60.0f); c->push = fmaxf(0.0f, c->push - 1.0f / 8.0f); }
    if (c->shake > 0.0f) { s = c->shakeAmp * c->shake * (react / 60.0f); c->shake = fmaxf(0.0f, c->shake - 1.0f / 9.0f); }
    memcpy(orot, c->rot, sizeof(orot));
    for (i = 0; i < 3; i++) { pos[i] = c->pos[i] + (target[i] - c->pos[i]) * push; }
    orot[2] = wrap(orot[2] + c->roll);
    if (s > 0.0f) { /* along the camera's own right and up, a little turn too */
        float R[3][3], t = (float)(c->clock % 9000u) / 30.0f, a = wobble(t, 1.0f) * s * dist * 0.012f, b = wobble(t, 4.0f) * s * dist * 0.012f;
        rotation(orot, R);
        for (i = 0; i < 3; i++) { pos[i] += R[i][0] * a + R[i][1] * b; }
        orot[2] = wrap(orot[2] + wobble(t, 7.0f) * s * 0.012f);
    }
    memcpy(rot, orot, sizeof(orot));
    return 1;
}
