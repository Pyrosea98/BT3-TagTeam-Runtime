/* Round 133f: the motions a roster fighter's file lacks, read from the file of another fighter that has the same
   technique (motion_donors.h, made by port/tools/make_motion_donors.py). Nothing is written to anybody's files. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include "motion_donors.h"
#include "motion_fire_donors.h"
#define FIRE_FX_MAX 0x48000
extern int Port_FilePath(int ptid, int flid, const char *fname, char *out, int size);
extern int Port_Beta8ResolveFile(int chara, int costume, int damaged, int kind, int stock_id);

/* Motion `motion` of animation file `file` (as Port_Beta8ResolveFile names them), still packed; NULL when it is not
   there or its size is not a motion's. Valid until the next call. */
const void *Port_MotionFromFile(uint32_t file, int motion) {
    static uint32_t buf[65536 / 4];
    char path[768];
    uint32_t h[2], n;
    FILE *f;
    int ok = 0;

    if (motion < 0 || motion >= 414 || !Port_FilePath((int)((file >> 24) & 63), (int)(file & 0xFFFFFF), NULL, path, sizeof(path))) return NULL;
    f = fopen(path, "rb");
    if (f == NULL) return NULL;
    if (fseek(f, (motion + 1) * 4, SEEK_SET) == 0 && fread(h, 4, 2, f) == 2) {
        h[0] &= ~3u; h[1] &= ~3u;
        n = h[1] - h[0];
        if (h[1] > h[0] && n >= 16 && n <= sizeof(buf) && fseek(f, (long)h[0], SEEK_SET) == 0 && fread(buf, 1, n, f) == n &&
            buf[0] >= 0x94 && buf[0] <= 0xC000 && buf[1] <= n) ok = 1;
    }
    fclose(f);
    return ok ? buf : NULL;
}

/* Round 212: the k-th fighter who throws technique `tech` of that type with motions that do fire it. 0 = no more. */
int Port_MotionFireDonor(int tech, int type, int motion, int k, uint32_t *file, int *there) {
    int i, hit = 0, slot = (motion - 0x105) / 0x22 + 2;

    for (i = 0; i < (int)(sizeof(kMotionFire) / sizeof(kMotionFire[0])); i++)
        if (kMotionFire[i].tech == tech && kMotionFire[i].type == type && kMotionFire[i].slot == slot && hit++ == k) {
            *file = kMotionFire[i].file;
            *there = 0x105 + (kMotionFire[i].theirs - 2) * 0x22 + (motion - 0x105) % 0x22;
            return 1;
        }
    return 0;
}

/* The effects of that fighter's technique (entry 2..4 of his effect file), read for `actor`. NULL: none. */
const void *Port_MotionFireFx(int actor, int tech, int type, int slot) {
    static uint32_t buf[8][3][FIRE_FX_MAX / 4] __attribute__((aligned(128)));
    char path[768];
    uint32_t h[2];
    FILE *f;
    int i, ok = 0;

    if (actor < 0 || actor >= 8 || slot < 2 || slot > 4) return NULL;
    for (i = 0; i < (int)(sizeof(kMotionFire) / sizeof(kMotionFire[0])); i++)
        if (kMotionFire[i].tech == tech && kMotionFire[i].type == type && kMotionFire[i].slot == slot) break;
    if (i == (int)(sizeof(kMotionFire) / sizeof(kMotionFire[0])) ||
        !Port_FilePath((int)((kMotionFire[i].fx >> 24) & 63), (int)(kMotionFire[i].fx & 0xFFFFFF), NULL, path, sizeof(path))) return NULL;
    f = fopen(path, "rb");
    if (f == NULL) return NULL;
    if (fseek(f, (kMotionFire[i].theirs + 1) * 4, SEEK_SET) == 0 && fread(h, 4, 2, f) == 2 && h[1] > h[0] && h[1] - h[0] >= 4096 &&
        h[1] - h[0] <= FIRE_FX_MAX && fseek(f, (long)h[0], SEEK_SET) == 0 && fread(buf[actor][slot - 2], 1, h[1] - h[0], f) == h[1] - h[0]) ok = 1;
    fclose(f);
    return ok ? buf[actor][slot - 2] : NULL;
}

/* mine: the animation file that lacks it. The k-th file to try for motion `motion` of technique `tech` (-1: a motion that belongs to no technique), and the
   motion's number there. 0 = no more. */
int Port_MotionDonor(uint32_t mine, int tech, int motion, int k, uint32_t *file, int *there) {
    int i, slot, n, hit = 0;

    if (motion >= 0x105 && motion < 0x16B) {
        slot = (motion - 0x105) / 0x22;
        n = (motion - 0x105) % 0x22;
        if (tech < 0) return 0;
        for (i = 0; i < (int)(sizeof(kMotionOwn) / sizeof(kMotionOwn[0])); i++)
            if (kMotionOwn[i].mine == mine && kMotionOwn[i].tech == tech && kMotionOwn[i].slot == slot + 2 && hit++ == k) {
                *file = kMotionOwn[i].file;
                *there = 0x105 + (kMotionOwn[i].theirs - 2) * 0x22 + n;
                return 1;
            }
        for (i = 0; i < (int)(sizeof(kMotionTech) / sizeof(kMotionTech[0])); i++)
            if (kMotionTech[i].tech == tech && (kMotionTech[i].has[n >> 5] >> (n & 31) & 1u) && hit++ == k) {
                *file = kMotionTech[i].file;
                *there = 0x105 + (kMotionTech[i].slot - 2) * 0x22 + n;
                return 1;
            }
        return 0;
    }
    for (i = 0; i < (int)(sizeof(kMotionPlain) / sizeof(kMotionPlain[0])); i++)
        if (kMotionPlain[i].motion == motion && hit++ == k) { *file = kMotionPlain[i].file; *there = motion; return 1; }
    return 0;
}

/* BT3_MOTION_SCAN=<file>: "chara costume model anim" of the whole roster, for make_motion_donors.py. */
void Port_MotionScan(void) {
    static int done;
    const char *p = done ? NULL : getenv("BT3_MOTION_SCAN");
    FILE *f;
    int c, k;

    if (done) return;
    done = 1;
    if (p == NULL || (f = fopen(p, "w")) == NULL) return;
    for (c = 0; c < 2048; c++) for (k = 0; k < 8; k++)
        fprintf(f, "%d %d %d %d %d\n", c, k, Port_Beta8ResolveFile(c, k, 0, 0, 0x590 + c * 10 + (k & 3)), Port_Beta8ResolveFile(c, k, 0, 1, 0x598 + c * 10), Port_Beta8ResolveFile(c, k, 0, 2, 0x599 + c * 10));
    fclose(f);
}

/* BT3_SHOT_BORROW=<frames> (testing, no window): how many frames gs_core.c draws after a borrowed motion starts. */
int Port_ShotBorrow(void) {
    static int n = -1;

    if (n < 0) n = getenv("BT3_SHOT_BORROW") != NULL ? atoi(getenv("BT3_SHOT_BORROW")) : 0;
    return n;
}
