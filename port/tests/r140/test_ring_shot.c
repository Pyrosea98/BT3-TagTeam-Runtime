/* Round 140: a thrown-object technique whose group was made for a technique without rings (a form or a body taken
   during the fight) has no rings to draw, whatever its definition says now or later. The functions are the game's own
   text, cut out of src/battle/eft_k.c by test_ring_shot.py. */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#define PORT 1
typedef int s32; typedef float f32; typedef short s16; typedef unsigned char u8;
typedef struct { s16 id; s32 flags; f32 speed, scale; } EftKDef;
typedef struct { s32 objId; EftKDef *def; } EftKSrc;
typedef struct { s32 *modelPack, *ringModel; u8 ringProto[0x90]; u8 ringTexSet[4]; } EftObjTechMgr;
typedef struct { u8 ring[3][0x90]; f32 roll[3], offset[3], scale[3]; s32 count; } EftKRings;
typedef struct { EftKSrc *src; u8 emit[8]; EftObjTechMgr *mgr; s32 flags, mode; f32 speed, unk5C0, scale, hitScale, life; EftKRings rings; } EftObjTech;
typedef struct EftKTask { struct EftKTask *parent; void *work; } EftKTask;
#define EFT_OWNER_TAG(x) (x)
static EftKTask *BtlTask_GetParent(EftKTask *t) { return t->parent; }
static void EftEmit_InitState(void *m, void *e) { (void)m; (void)e; }
static s32 EftEmit_HasWidth2(void *m) { (void)m; return 0; }
static f32 EftEmit_GetWidth2(void *e) { (void)e; return 0; }
static f32 EftEmit_GetEndFrames(void *m) { (void)m; return 1; }
static void EftObjTech_CreateModel(EftKTask *t) { (void)t; }
static void BtlTask_SetOwnerTag(EftKTask *t, s32 b) { (void)t; (void)b; }
static void EftMesh_Copy(void *d, void *s) { memcpy(d, s, 0x90); }
static void EftMesh_SetTex(void *m, void *t) { (void)m; (void)t; }
static void EftMesh_SetLayer(void *m, s32 a) { (void)m; (void)a; }
static void EftMesh_SetTexBase(void *m, s32 a) { (void)m; (void)a; }
static void EftMesh_SetOwner(void *m, s32 a, s32 b) { (void)m; (void)a; (void)b; }
static int sDrawn, sEmpty;
static void EftMesh_Draw(void *m) { sDrawn++; if (!*(u8 *)m) sEmpty++; }
#include "ring_shot_cut.h"
static int shot(int id, int before, int rings, int after) { /* flags of the definition at its start and at the draw */
    static EftObjTechMgr mgr; static EftObjTech w; static s32 model;
    EftKDef def = {0}; EftKSrc src = {2, &def}; EftKTask owner = {0, &mgr}, task = {&owner, &w};
    memset(&mgr, 0, sizeof mgr);
    if (rings) { mgr.ringModel = &model; mgr.ringProto[0] = 1; }
    def.id = (s16)id; def.flags = before; sDrawn = sEmpty = 0;
    EftObjTech_Init(&task, &src);
    w.flags |= 0x4000; def.flags = after;
    EftObjTech_Draw(&task);
    return sEmpty ? -1 : sDrawn;
}
int main(void) {
    int bad = 0;
#define IS(x, v) do { int g_ = (x); if (g_ != (v)) { printf("FAIL %s: %d\n", #x, g_); bad = 1; } } while (0)
    IS(shot(0x167, 0x40000, 1, 0x40000), 1);
    IS(shot(0x168, 0x40000, 1, 0x40000), 3);
    IS(shot(0x167, 0x40000, 0, 0x40000), 0);
    IS(shot(0x168, 0x40000, 0, 0x40000), 0);
    IS(shot(0x167, 0, 0, 0x40000), 0);
    IS(shot(0x168, 0, 1, 0x40000), 0);
    IS(shot(0x162, 0x20000, 0, 0x40000), 0);
    if (!bad) puts("PASS 140: a thrown object never draws rings it was not given");
    return bad;
}
