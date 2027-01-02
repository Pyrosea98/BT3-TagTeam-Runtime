/* The modern camera with a made-up fight: off it touches nothing; on it follows, answers the blows, stays near the game's
   own camera whatever is asked of it, and holds still in the pause. */
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int on, lag, tilt, react, away, high;
int Port_Setting(const char *k, int d) {
    return !strcmp(k, "cam_modern") ? on : !strcmp(k, "cam_lag") ? lag : !strcmp(k, "cam_tilt") ? tilt : !strcmp(k, "cam_react") ? react
         : !strcmp(k, "cam_distance") ? away : !strcmp(k, "cam_height") ? high : d;
}
int Port_CamModern(int view, int obj, int foe, int hp, int foeHp, int cut, int paused, const float *target, float *pos, float *rot);
void Port_CamModernReset(void);
static float gap(const float *a, const float *b) { float x = a[0] - b[0], y = a[1] - b[1], z = a[2] - b[2]; return sqrtf(x * x + y * y + z * z); }
/* the game's camera: 30 behind a fighter who circles at a dash, now and then jumping elsewhere */
static void game(int t, float *target, float *pos, float *rot) {
    float a = t * 0.02f, far = (t / 400) * 500.0f;
    target[0] = far + 80.0f * cosf(a); target[1] = -20.0f + 10.0f * sinf(a * 3); target[2] = 80.0f * sinf(a);
    pos[0] = target[0] + 30.0f * cosf(a); pos[1] = target[1] - 6.0f; pos[2] = target[2] + 30.0f * sinf(a);
    rot[0] = 0.1f; rot[1] = atan2f(pos[0] - target[0], pos[2] - target[2]); rot[2] = 0.0f;
}
int main(void) {
    float target[3], p0[3], r0[3], p[3], r[3], last[3];
    int t, n, runs = 0, moved = 0;
    float worst = 0.0f;
    for (t = 0; t < 1000; t++) {
        game(t, target, p0, r0); memcpy(p, p0, 12); memcpy(r, r0, 12);
        assert(!Port_CamModern(0, 1, 2, 40000 - t * 10, 40000, 0, 0, target, p, r) && !memcmp(p, p0, 12) && !memcmp(r, r0, 12));
    }
    puts("PASS 169 camera: switched off, the game's own camera to the bit");
    on = 1; srand(169);
    for (n = 0; n < 200; n++, runs++) {
        int hp = 40000, foe = 40000;
        lag = rand() % 101; tilt = rand() % 101; react = rand() % 101; away = rand() % 101 - 50; high = rand() % 101 - 50;
        Port_CamModernReset();
        for (t = 0; t < 1200; t++) {
            int j; float g;
            if (rand() % 20 == 0) { hp -= rand() % 6000; }
            if (rand() % 20 == 0) { foe -= rand() % 6000; }
            if (hp < 0) { hp = 40000; }
            if (foe < 0) { foe = 40000; }
            game(t, target, p0, r0); memcpy(p, p0, 12); memcpy(r, r0, 12);
            Port_CamModern(0, 1, 2, hp, foe, rand() % 300 == 0, 0, target, p, r);
            for (j = 0; j < 3; j++) { assert(isfinite(p[j]) && isfinite(r[j])); }
            g = gap(p, p0); if (g > worst) { worst = g; } if (g > 0.05f) { moved++; }
            assert(gap(p, target) < 30.6f * 3.0f && gap(p, target) > 5.0f);
        }
    }
    printf("PASS 169 camera: %d fights with every setting at random: it moves (%d %% of the time), at most %.0f away from the game's own, never lost\n",
           runs, moved / (runs * 12), worst);
    lag = 35; tilt = 40; react = 50; away = high = 0;
    for (n = 0; n < 2; n++) { /* standing still: with and without a blow */
        float most = 0.0f;
        Port_CamModernReset();
        for (t = 0; t < 90; t++) {
            game(0, target, p0, r0); memcpy(p, p0, 12); memcpy(r, r0, 12);
            Port_CamModern(0, 1, 2, n && t >= 40 ? 34000 : 40000, 40000, 0, 0, target, p, r);
            if (t > 38 && gap(p, p0) > most) { most = gap(p, p0); }
        }
        assert(n ? most > 0.2f : most < 0.01f); assert(gap(p, p0) < 0.05f);
        if (n) { printf("PASS 169 camera: a blow moves it (%.1f) and it comes back; without one it stays\n", most); }
    }
    for (t = 0; t < 60; t++) { game(t, target, p, r); Port_CamModern(0, 1, 2, 40000, 40000, 0, 0, target, p, r); }
    for (t = 0; t < 30; t++) {
        game(60, target, p, r); Port_CamModern(0, 1, 2, 40000, 40000, 0, 1, target, p, r);
        if (t) { assert(gap(p, last) < 1e-5f); }
        memcpy(last, p, 12);
    }
    puts("PASS 169 camera: still in the pause");
    return 0;
}
