/* Round 196: Captain Ginyu's ultimate, the Body Change, for the other bodies with his soul (Tagoma 524 Trajes 3..7, Cold
   799..802 and 806), instead of their own. Nothing of the game is kept here: the row of the technique and its effects
   are read from Ginyu's own files of the player's installation the first time one of them is loaded, and the motions are
   borrowed when they are played (plat_motion_donor.c, technique 0x280). Without the files everything stays as it was. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
extern int Port_FilePath(int ptid, int flid, const char *fname, char *out, int size);
extern int Port_Beta8ResolveFile(int chara, int costume, int damaged, int kind, int stock_id);
extern void *Port_LowAlloc(size_t size);
extern int Port_Setting(const char *name, int def);
#define GINYU 86
static unsigned sShot; /* his camera, once read */

/* Entry `entry` of Ginyu's file of a kind (0 body, 2 effects) into low memory; NULL when it is not there. */
static void *part(int kind, int entry, int least, int most) {
    int id = Port_Beta8ResolveFile(GINYU, 0, 0, kind, 0x590 + GINYU * 10 + (kind ? 7 + kind : 0));
    char path[768];
    uint32_t h[2];
    void *p = NULL;
    FILE *f;

    if (id < 0 || !Port_FilePath(((id >> 24) & 63) ? (id >> 24) & 63 : 3, id & 0xFFFFFF, NULL, path, sizeof(path)) || (f = fopen(path, "rb")) == NULL) return NULL;
    if (fseek(f, entry * 4, SEEK_SET) == 0 && fread(h, 4, 2, f) == 2) {
        h[0] &= ~3u; h[1] &= ~3u;
        if (h[1] > h[0] && h[1] - h[0] >= (uint32_t)least && h[1] - h[0] <= (uint32_t)most && (p = Port_LowAlloc(h[1] - h[0])) != NULL &&
            (fseek(f, (long)h[0], SEEK_SET) != 0 || fread(p, 1, h[1] - h[0], f) != h[1] - h[0])) p = NULL;
    }
    fclose(f);
    return p;
}

/* 1 when they are there: the 3-slot table of his techniques and the effects of his ultimate. */
int Port_GinyuParts(unsigned *table, unsigned *effects) {
    static int state; /* 0 not read, 1 ready, 2 missing */
    static void *t, *e;

    if (state == 0) {
        t = part(0, 0x18, 0x244, 4096);
        e = part(2, 5, 16, 1 << 21);
        state = t != NULL && e != NULL && ((int16_t *)((char *)t + 0x18))[2] == 0x280 ? 1 : 2;
        fprintf(stderr, "bt3: body change ultimate: Ginyu's technique and effects %s\n", state == 1 ? "ready" : "not found: the other bodies keep theirs");
    }
    *table = (unsigned)(uintptr_t)t;
    *effects = (unsigned)(uintptr_t)e;
    return state == 1;
}

/* Round 202: the camera of a technique is not in its effects but in the body's own pack (entry 6 of the effects file, 8 in
   it, one shot per super), so the borrowed ultimate played the shot of the body's old one (Cold's looked at the sky).
   `effects`: what the body plays as its ultimate. Returns Ginyu's shot when it is his, or 0. */
unsigned Port_GinyuCamera(unsigned effects) {
    static int state;
    unsigned table, his;

    if (effects == 0 || !Port_GinyuParts(&table, &his) || effects != his) return 0;
    if (state == 0) {
        char *p = part(2, 6, 64, 1 << 21);
        unsigned *head = (unsigned *)p, *cams = p != NULL ? (unsigned *)(p + head[8]) : NULL;
        if (cams != NULL && head[8] != 0 && head[8] < (1u << 21) && cams[4] > cams[3] && cams[4] < (1u << 21)) sShot = (unsigned)(uintptr_t)cams + cams[3];
        state = 1;
        fprintf(stderr, "bt3: body change ultimate: Ginyu's camera %s\n", sShot ? "ready" : "not found");
    }
    return sShot;
}

/* The shot was made for his size: in the same motion Tagoma's chest rises as much as his (76), Cold's 94 (the
   cape), 114 or 102 by his body and, as the giant he is at last, 810. `height` is the one of the model, which tells them
   apart (16..20; 25.49, 25.89, 27.39; 224). `pos` is the camera in the body's space: 1 when it was changed.
   The giant rises past the sky of the stage: no shot for him (Port_ObjUltimateCamera), the fight's own view stays. */
int Port_GinyuShotFix(unsigned anim, float *pos, const float *base, const float *root, const float *chest, float height, float tall) {
    static int n;
    int his = anim != 0 && anim == sShot, s = Port_Setting("bc_cam_scale", height > 26.5f ? 135 : height > 25.7f ? 150 : height > 24.0f ? 124 : 100);

    if (Port_Setting("bc_trace", 0) && n++ % 24 == 0)
        fprintf(stderr, "bt3: shot trace: borrowed %d cam %.2f %.2f %.2f base %.2f %.2f %.2f root %.2f %.2f %.2f chest %.2f %.2f %.2f height %.2f tall %.2f\n", his,
                pos[0], pos[1], pos[2], base[0], base[1], base[2], root[0], root[1], root[2], chest[0], chest[1], chest[2], height, tall);
    if (!his) return 0;
    pos[0] *= s * 0.01f; pos[1] *= s * 0.01f; pos[2] *= s * 0.01f;
    return 1;
}

/* mod_finish.inc (round 200): the battle sources cannot include stdio.h. */
void Port_FinishLog(int who, int lost, int kind, int shot, int held) {
    fprintf(stderr, "bt3: dramatic finish: actor%d over actor%d (%s, shot %d%s)\n", who, lost,
            kind == 2 ? "rush" : "beam", shot, held ? ", pose held" : "");
}
