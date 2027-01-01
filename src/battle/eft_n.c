#include "common.h"
#ifdef PORT
#include "plat_beta8.h"
extern s32 BtlCharApi_GetChara(s32);
#endif
#include "battle/eft_n.h"
#include "sys/gfx_ot.h"
#include "sys/dma.h"
#include "sys/gfx.h"

/*
 * Effect tasks, 0x1637A0..0x167E68. See include/battle/eft_n.h.
 *
 * 45 of 47 functions are C. Two are INCLUDE_ASM with the attempt in `#if 0` above them: EftBolt_Shape and
 * EftBolt_Draw (EftAura_DrawFlames matches since cleanup W1). Their float constants are emitted in place with LIT4_WORD, so the file's .lit4
 * is the whole of 0x2FC97C..0x2FCAAC whichever way they are built.
 *
 * Nothing here is simulation: no hit record, fighter, battle object or battle event is written. The fighter is
 * only read through BtlCharApi_* getters. libc rand() is drawn by the lightning (EftBolt_Shape, EftBolt_Step,
 * EftBolt_UpdateAll, EftBolt_AddFlash, EftBolt_Spawn), at a rate that depends on the aura state.
 */

#define RAND_MAX_F 2147483647.0f
#define RANDF() ((f32)rand() / RAND_MAX_F)
#define EFT_DEG(x) ((x) / 180.0f * 3.14159265f)

typedef struct EftNBattleWork {
    /* 0x0000 */ u8 unk0[0x19F0];
    /* 0x19F0 */ u64 flags; /* 0x100 = paused */
} EftNBattleWork;

/* The view being drawn (include/battle/btl_cam.h). */
typedef struct EftNView {
    /* 0x000 */ Mtx44 world2view;
    /* 0x040 */ Mtx44 world2view2;
    /* 0x080 */ u8 unk80[0xC0];
    /* 0x140 */ Mtx44 world2screen;
    /* 0x180 */ u8 unk180[0xA0];
    /* 0x220 */ Vec4 pos;
} EftNView;

/* Effect task (include/battle/eft_g.h). */
typedef struct EftNTask {
    /* 0x00 */ u8 flags;
    /* 0x01 */ u8 unk1[0x37];
    /* 0x38 */ void *work;
} EftNTask;

/* A GS screen position as Vu0Cur_ProjectPoint writes it. */
typedef struct EftNScr {
    /* 0x0 */ u32 x;
    /* 0x4 */ u32 y;
    /* 0x8 */ s32 z;
    /* 0xC */ s32 w;
} EftNScr;

/* One vertex of the quad packets built here: colour, texture coordinates, position. */
typedef struct EftNVtx {
    /* 0x00 */ u8 r;
    /* 0x01 */ u8 g;
    /* 0x02 */ u8 b;
    /* 0x03 */ u8 a;
    /* 0x04 */ f32 q;
    /* 0x08 */ f32 s;
    /* 0x0C */ f32 t;
    /* 0x10 */ u64 x : 16;
    /* 0x12 */ u64 y : 16;
    /* 0x14 */ u64 z : 24;
    /* 0x17 */ u64 f : 8;
} EftNVtx; /* 0x18 */

/* A 4-vertex textured, gouraud-shaded triangle strip (0x90 bytes at gOtCur). */
typedef struct EftNQuadPkt {
    /* 0x00 */ u32 tag;
    /* 0x04 */ OtPrim *next;
    /* 0x08 */ u32 vif0;
    /* 0x0C */ u32 vif1;
    /* 0x10 */ u64 gif0;
    /* 0x18 */ u64 gif1;
    /* 0x20 */ u64 prim;
    /* 0x28 */ u64 tex0;
    /* 0x30 */ EftNVtx v[4];
} EftNQuadPkt; /* 0x90 */

extern EftNView *gBtlCamView;
extern u8 gBattleProf[];
extern void *gEftAuraTaskList;
extern void *gEftAuraTaskClass[];

#define V(p) ((Vec4 *)(p))
#define gPool ((EftAuraMgr *)gEftAuraPool)
#define gData ((EftAuraData *)gEftAuraCfg)

extern s32 rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 sqrtf(f32 x);
extern f32 asinf(f32 x);
extern f32 atan2f(f32 y, f32 x);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_LengthSq(Vec4 *v);                          /* squared length */
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle); /* rotate about Z */
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle); /* rotate about X */
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle); /* rotate about Y */
extern void Vu0Cur_Push(void);                            /* VU0 matrix stack push */
extern void Vu0Cur_LoadMtx(Mtx44 *m);                        /* load the matrix */
extern void Vu0Cur_Pop(void);                            /* pop */
extern s32 Vu0Cur_ProjectPoint(EftNScr *out, Vec4 *pos);          /* project to GS screen coordinates; returns a value */
extern void IVec4_Set(s32 *out, s32 x, s32 y, s32 z, s32 w);
extern void EftSpr_DrawRot(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot,
                          s32 t0, s32 t1, s32 w, s32 h, s32 s0, u32 size, s32 s2, s32 s3, void *tex);
extern void BtlTask_SetDead(EftNTask *task);                  /* kills the task */
extern u64 EftVram_AddTex(EftNTexEntry *tex, s32 a, s32 b);  /* TEX0 of an entry */
extern u64 EftVram_AddImage(EftNTexEntry *tex, s32 a, s32 b);  /* TEX0 without the palette */
extern u64 EftVram_AddClut(EftNTexEntry *tex);                /* palette base of an entry */
extern void EftTexSet_Load32(EftNTexSet *set, s32 *data);
extern void EftBolt_Enable(s32 objId);                       /* creates the fighter's lightning task (eft_o) */
extern void EftBolt_Disable(s32 objId);                       /* asks it to stop */
extern s32 EftGlow_IsActive(s32 objId);
extern void Dbg_ProfMark(void *prof);
extern void Dbg_ProfColor(void *prof, u32 color);
extern EftNBattleWork *Battle_GetWork(void);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_GetCharCount(void);
extern s32 BtlScene_IsStageFlagOn(void);
extern s32 BtlStage_IsReady(void);
extern void *BtlTask_CreateChildList(EftNTask *task, s32 count, s32 workSize);
extern EftNTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
extern s32 BtlCharApi_GetAuraType(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsModelNew(s32 objId);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsCamShown(s32 objId);
extern s32 BtlCharApi_ObjTestFlagBit21(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);

/* Alpha factor (0.5..1) of a flame corner: it falls off when the corner is close to the body, measured by the
   distance to the two nearest of seven model nodes. */
f32 EftAura_GetNodeFade(s32 objId, Vec4 *pos, Vec4 *nodes, f32 scale) {
    Vec4 d;
    f32 best[2] = { -1.0f, -1.0f };
    f32 dist;
    f32 ratio;
    f32 limit;
    s32 i;

    dist = 0.0f;
    ratio = 1.0f;
    for (i = 0; i < 7; i++) {
        Vec4_Sub(&d, pos, &nodes[i]);
        if (i == 0) {
            dist = Vec3_LengthSq(&d);
        } else {
            f32 t = Vec3_LengthSq(&d);
            if (t < dist) {
                dist = t;
            }
        }
        if (best[0] < 0.0f) {
            best[0] = dist;
        } else if (best[1] < 0.0f) {
            if (dist < best[0]) {
                best[1] = best[0];
                best[0] = dist;
            } else {
                best[1] = dist;
            }
        } else if (dist < best[0]) {
            best[1] = best[0];
            best[0] = dist;
        } else if (dist < best[1]) {
            best[1] = dist;
        }
    }
    best[0] = sqrtf(best[0]);
    best[1] = sqrtf(best[1]);
    dist = best[0] * gEftAuraPrm->unk18 + best[1] * (1.0f - gEftAuraPrm->unk18);
    limit = scale * 4.5f;
    if (dist < limit) {
        ratio = dist / limit;
        limit = ratio * ratio;
        limit *= ratio;
        ratio = limit * limit;
    }
    return ratio * 0.5f + 0.5f;
}

/* Draws the fighter's flames: each is a quad that stands along the flame's direction, leaning with the camera
   (EftAura_BuildFlameMtx), its two far corners stretched by the flame's end ratio. Corner alpha falls off near the
   body (EftAura_GetNodeFade), and the two near corners get a tenth of it. Flames with flag 0x800 are skipped.
   The quad goes into the order table slot of its average depth, in the layer given by the flame's `alt`.
   Matched in cleanup W1. What it took: Vu0Cur_ProjectPoint returns a value (declared `void`, the three off-screen
   tests came out with x / limit / reload register permuted); the order-table insert is the usual inline helper
   called with layer 1 or `f->alt` (it reads gOtZ in every arm); the loop is
   `for (link = &head; *link != NULL; link = &f->next) { f = *link; ...` (the test loads through `link`, the body
   assigns `f` from it again: gcse's PRE makes that a register copy, which gives `lw v0 / bnez v0 / move s1,v0`;
   with `f = f->next` or `(f = *link) != NULL` cse folds load and assignment into one `lw s1`); the depth is the plain sum of the
   four z; header stores in the order prim, tag, vif0, vif1, gif0, gif1, next; `sparkTex` is assigned after the
   camera vector; and the three flag tests inside the loop go through inline predicates written
   `if (flags & bit) return 1; return 0;`: their extra RTL instructions make the flame loop 449 instructions long
   in the second loop pass, one more than the 448 at which the 0.5f of the lean would be hoisted (it must stay in
   the loop: f4), and that form keeps the texture test's branch prediction. */
static inline s32 EftAura_FlameFlagInl(EftAuraFlame *f, u32 bit) {
    if (f->flags & bit) {
        return 1;
    }
    return 0;
}

static inline s32 EftAura_WorkFlagInl(EftAuraWork *aura, u32 bit) {
    if (aura->flags & bit) {
        return 1;
    }
    return 0;
}

/* Links a packet into the chain of a depth slot (clamped to 0..0xFFF); the same helper as EftOt_Add (eft_g.c). */
static inline void EftAura_OtAdd(OtPrim *p, s32 z, s32 layer) {
    OtEntry *e;

    if (layer >= 2) {
        layer -= 2;
    }
    if (z < 0) {
        e = &gOtZ[0].layer[layer];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[layer];
    } else {
        e = &gOtZ[z].layer[layer];
    }
    e->tail->next = p;
    e->tail = p;
}

void EftAura_DrawFlames(EftAuraWork *aura, s32 objId, f32 alpha) {
    Mtx44 mtx;
    Vec4 *corner[2];
    Vec4 *uv[4];
    Vec4 st[4];
    Vec4 dir;
    Vec4 ndir;
    Vec4 p;
    Vec4 c;
    Vec4 camFwd;
    Vec4 away;
    u8 rgb[3];
    EftNScr scr[4];
    f32 fade[4];
    u8 al[4];
    Vec4 node[7];
    EftNTexSet *sparkTex;
    s32 clipped;
    EftAuraFlame *f;
    EftAuraFlame **link;
    EftNQuadPkt *pkt;
    s32 i;
    s32 z;
    f32 a;
    f32 w;
    f32 h;
    f32 d;
#ifdef PORT
    extern f32 Bt2Story_AuraSize(s32 objId); /* bt2_story.c: how large a scene's aura is */
    f32 big = 1.0f;
#endif

    camFwd.x = gBtlCamView->world2view2.m[0][2];
    camFwd.y = gBtlCamView->world2view2.m[1][2];
    camFwd.z = gBtlCamView->world2view2.m[2][2];
    camFwd.w = 1.0f;
    sparkTex = &gPool->grp[1].set;
    if (aura->flags & 0x80) {
        corner[0] = gData->cornerB[0];
        corner[1] = gData->cornerB[1];
    } else {
        corner[0] = gData->corner[0];
        corner[1] = gData->corner[1];
    }
    uv[0] = gData->uv[0];
    uv[1] = gData->uv[1];
    uv[2] = gData->uv[2];
    uv[3] = gData->uv[3];
    for (i = 0; i < 7; i++) {
        BtlCharApi_GetNodePos(objId, gData->fadeNode[i], &node[i]);
    }
    a = aura->alpha * aura->unk50 * alpha;
    Dbg_ProfMark(gBattleProf);
    for (link = &gPool->flameUsed; *link != NULL; link = &f->next) {
        f = *link;
        if (f->objId != objId) {
            continue;
        }
        dir.x = f->dir.x;
        clipped = 0;
        dir.y = f->dir.y;
        dir.z = f->dir.z;
        dir.w = 1.0f;
        if (gData->part[f->part].nodeRef >= 0) {
            d = __builtin_fabsf(Vec3_Dot(&camFwd, &dir));
            Vec4_Sub(&away, &aura->partRef[f->part], &aura->pos);
            away.y = 0.0f;
            Vec3_Normalize(&away, &away);
            dir.x += away.x * d * 0.5f;
            dir.z += away.z * d * 0.5f;
        }
        Vec3_Normalize(&ndir, &dir);
        EftAura_BuildFlameMtx(&mtx, &ndir, &f->pos);
        w = f->stretch * f->scale * aura->unk58;
        h = f->size * f->scale * aura->unk58;
#ifdef PORT
        if (objId >= BtlScene_GetCharCount()) { big = Bt2Story_AuraSize(objId); w *= big; h *= big; }
#endif
        for (i = 0; i < 4; i++) {
            c.x = corner[f->unk4][i].x * w;
            c.y = corner[f->unk4][i].y * f->scale;
#ifdef PORT
            c.y *= big;
#endif
            c.z = corner[f->unk4][i].z * h;
            c.w = 1.0f;
            if (i >= 2) {
                c.z *= f->end;
            }
            Mtx_MulVec4(&p, &mtx, &c);
            Vu0Cur_ProjectPoint(&scr[i], &p);
            if (scr[i].x > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].y > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].z < 0) {
                clipped = 1;
                break;
            }
            Vec4_Scale(&st[i], &uv[f->unk4 * 2 + f->flip][i], 1.0f / (f32)scr[i].w);
            fade[i] = EftAura_GetNodeFade(f->objId, &p, node, aura->scale);
            if (i < 2) {
                fade[i] *= 0.1f;
            }
        }
        if (clipped) {
            continue;
        }
        z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
        rgb[0] = (u32)(f->color.x * 255.0f);
        rgb[1] = (u32)(f->color.y * 255.0f);
        rgb[2] = (u32)(f->color.z * 255.0f);
        for (i = 0; i < 4; i++) {
            al[i] = (u32)(fade[i] * (f->color.w * 255.0f * a));
        }
        if (EftAura_FlameFlagInl(f, 0x800)) {
            continue;
        }
        pkt = (EftNQuadPkt *)gOtCur;
        gOtCur = (u32 *)(pkt + 1);
        if (pkt == NULL) {
            return;
        }
        pkt->prim = 0x5C;
        pkt->tag = 0x20000008;
        pkt->vif0 = 0x10000000;
        pkt->vif1 = 0x50000008;
        pkt->gif0 = 0xE400000000008001;
        pkt->gif1 = 0x42142142142160;
        pkt->next = NULL;
        pkt->v[0].r = rgb[0];
        pkt->v[0].g = rgb[1];
        pkt->v[0].b = rgb[2];
        pkt->v[0].a = al[0];
        pkt->v[0].q = st[0].z;
        pkt->v[1].r = rgb[0];
        pkt->v[1].g = rgb[1];
        pkt->v[1].b = rgb[2];
        pkt->v[1].a = al[1];
        pkt->v[1].q = st[1].z;
        pkt->v[2].r = rgb[0];
        pkt->v[2].g = rgb[1];
        pkt->v[2].b = rgb[2];
        pkt->v[2].a = al[2];
        pkt->v[2].q = st[2].z;
        pkt->v[3].r = rgb[0];
        pkt->v[3].g = rgb[1];
        pkt->v[3].b = rgb[2];
        pkt->v[3].a = al[3];
        pkt->v[3].q = st[3].z;
        pkt->v[0].s = st[0].x;
        pkt->v[0].t = st[0].y;
        pkt->v[1].s = st[1].x;
        pkt->v[1].t = st[1].y;
        pkt->v[2].s = st[2].x;
        pkt->v[2].t = st[2].y;
        pkt->v[3].s = st[3].x;
        pkt->v[3].t = st[3].y;
        pkt->v[0].x = scr[0].x;
        pkt->v[0].y = scr[0].y;
        pkt->v[0].z = scr[0].z;
        pkt->v[0].f = 0xFF;
        pkt->v[1].x = scr[1].x;
        pkt->v[1].y = scr[1].y;
        pkt->v[1].z = scr[1].z;
        pkt->v[1].f = 0xFF;
        pkt->v[2].x = scr[2].x;
        pkt->v[2].y = scr[2].y;
        pkt->v[2].z = scr[2].z;
        pkt->v[2].f = 0xFF;
        pkt->v[3].x = scr[3].x;
        pkt->v[3].y = scr[3].y;
        pkt->v[3].z = scr[3].z;
        pkt->v[3].f = 0xFF;
        if (EftAura_FlameFlagInl(f, 0x800)) {
            pkt->tex0 = sparkTex->entry[0].tex0;
        } else if (EftAura_WorkFlagInl(aura, 0x80)) {
            pkt->tex0 = aura->tex[f->tex + 1];
        } else {
            pkt->tex0 = aura->tex[0];
        }
        if (BtlScene_IsStageFlagOn()) {
            EftAura_OtAdd((OtPrim *)pkt, z, 1);
        } else {
            EftAura_OtAdd((OtPrim *)pkt, z, f->alt);
        }
    }
    Dbg_ProfColor(gBattleProf, 0x8000FFFF);
}

/* GS TEX0 values for this frame: the aura's flame sheet(s), and once per frame every entry of the spark set. */
void EftAura_UpdateTextures(EftAuraWork *aura) {
    EftNTexSet *set = &gPool->grp[0].set;
    s32 *ready;
    u64 base;
    s32 i;

    if (aura->flags & 0x80) {
        base = EftVram_AddImage(&set->entry[8], 1, 0);
        for (i = aura->texFirst; i < aura->texFirst + aura->texCount; i++) {
            ((EftAuraWork *)((u8 *)aura + 8))->tex[i - aura->texFirst] = base | ((u64)EftVram_AddClut(&set->entry[i]) << 37);
        }
    } else {
        aura->tex[0] = EftVram_AddImage(&set->entry[0], 1, 0);
        aura->tex[0] |= (u64)EftVram_AddClut(&set->entry[aura->type]) << 37;
    }
    ready = &gPool->grp[1].ready;
    if (!*ready) {
        set = &gPool->grp[1].set;
        for (i = 0; i < set->count; i++) {
            set->entry[i].tex0 = EftVram_AddTex(&set->entry[i], 1, 0);
        }
        *ready = 1;
    }
}

/* Starts the fighter's body lightning when its character parameter flags have bit 4 or 8, else stops it. */
void EftAura_UpdateLightning(s32 objId) {
    s32 flags=BtlCharApi_ObjGetParamFlags0(objId);
#ifdef PORT
    {extern void Port_Beta8Ssj4TraceAura(int,int);Port_Beta8Ssj4TraceAura(objId,flags);}
#endif
    if (flags & 0xC) {
        EftBolt_Enable(objId);
    } else {
        EftBolt_Disable(objId);
    }
}

#ifdef PORT
static void Port_EftAuraRefreshLightning(s32 objId,s32 started,s32 modelNew){
    extern int Port_Beta8Ssj4Object(int);
    /* Native Enable is idempotent. If an old stopping task dies after model-new,
       the next SSJ4 tick can recreate it instead of losing lightning indefinitely. */
    if(!started||modelNew||Port_Beta8Ssj4Object(objId))EftAura_UpdateLightning(objId);
}
#endif

/* Selects the texture pair and the colours for an aura type. Types 8..10 use two textures and the second colour
   table.
   Notes for the match: `colorEnd.w = 0.0f` stands in both arms of the helper (the compiler merges the two
   tails, and with them the second Vec4_Scale call); the colour count is decided by testing the flag word
   itself and `multi` is taken from it again afterwards (the original tests the same register twice in a row);
   the three plain stores are in this order. */
/* Converts a 0..255 colour to 0..1. */
#define EftAura_ScaleColor(dst, src) Vec4_Scale(dst, src, 1.0f / 255.0f)

/* Copies the colours of the aura's type from the parameter file. */
static inline void EftAura_LoadColors(EftAuraWork *aura, s32 alt, s32 multi) {
    s32 i;
    s32 j;

    if (multi) {
        EftAura_ScaleColor(&aura->colorStart, &gData->colorB[alt][0]);
        Vec4_Scale(&aura->colorEnd, &gData->colorB[alt][0], 1.0f / 255.0f);
        aura->colorEnd.w = 0.0f;
    } else {
        EftAura_ScaleColor(&aura->colorStart, &gData->color[aura->type][0]);
        Vec4_Scale(&aura->colorEnd, &gData->color[aura->type][0], 1.0f / 255.0f);
        aura->colorEnd.w = 0.0f;
    }
    for (i = 0; i < 4; i++) {
        if (aura->flags & 0x80) {
            EftAura_ScaleColor(&aura->colorAlt[i], &gData->colorB[alt][1 + i]);
            EftAura_ScaleColor(&aura->sparkColor[i], &gData->colorB[alt][5 + i]);
            EftAura_ScaleColor(&aura->sparkColorAlt[i], &gData->colorB[alt][9 + i]);
        } else {
            if (aura->type < 8) {
                j = 0;
            } else {
                j = i;
            }
            EftAura_ScaleColor(&aura->colorAlt[i], &gData->color[aura->type][1 + j]);
            EftAura_ScaleColor(&aura->sparkColor[i], &gData->color[aura->type][5 + j]);
            EftAura_ScaleColor(&aura->sparkColorAlt[i], &gData->color[aura->type][9 + j]);
        }
    }
    alt = 0;
}

void EftAura_SetType(EftAuraWork *aura, s32 objId, s32 type, s32 paramFlags) {
    s32 alt = 0;
    s32 multi;

    aura->flags &= ~0x80;
    if ((u32)(type - 8) < 3) {
        aura->flags |= 0x80;
        aura->texFirst = 8;
        aura->texCount = 2;
    }
    switch (type) {
    case 8:
        aura->texFirst = 8;
        aura->texCount = 2;
        break;
    case 9:
        aura->texFirst = 10;
        aura->texCount = 2;
        alt = 2;
        break;
    case 10:
        aura->texFirst = 12;
        aura->texCount = 2;
        alt = 3;
        break;
    }
    aura->type = type;
    aura->unk14 = type;
    aura->colorCount = 1;
    if (aura->flags & 0x80) {
        aura->colorCount = 2;
    }
    multi = aura->flags & 0x80;
    EftAura_LoadColors(aura, alt, multi);
}

#ifdef PORT
#include "mod_power_fx.inc" /* round 198 */
static float FxAura(int obj,int c){
 static const float scale[6]={1.f,1.10f,1.20f,1.35f,1.45f,1.50f};
 float special=Port_Beta8AuraMultiplier(c),general=scale[FxActive(obj,c)];
 return special>general?special:general;
}
#endif
/* Reads the fighter's aura type and height: called at creation and again every frame. */
void EftAura_Setup(EftAuraWork *aura, s32 objId) {
    s32 flags = BtlCharApi_ObjGetParamFlags0(objId);

    EftAura_SetType(aura, objId, BtlCharApi_GetAuraType(objId), flags);
    aura->scale = BtlCharApi_GetHeight(objId) / 19.35f;
    if (aura->scale < 0.7f) {
        aura->scale = 0.7f;
    }
#ifdef PORT
    aura->scale *= FxAura(objId,BtlCharApi_GetChara(objId))*Port_Beta8ChargeScale(objId);
    {extern int Port_StoryExecutionAura(int);if(Port_StoryExecutionAura(objId))aura->scale*=.40f;}
    {extern int Port_StoryRescueAura(int);if(Port_StoryRescueAura(objId))aura->scale*=.55f;}
    /* Round 93/94: Hit and Dyspo burn purple. The type's own colours keep their strength, in purple. */
    {extern int Port_Setting(const char*,int);int ch=BtlCharApi_GetChara(objId);
     if((ch==428||ch==544)&&Port_Setting("hit_dyspo_purple_aura",1)){int q;Vec4 *v[14];v[0]=&aura->colorStart;v[1]=&aura->colorEnd;
      for(q=0;q<4;q++){v[2+q]=&aura->colorAlt[q];v[6+q]=&aura->sparkColor[q];v[10+q]=&aura->sparkColorAlt[q];}
      for(q=0;q<14;q++){float l=v[q]->x;if(v[q]->y>l)l=v[q]->y;if(v[q]->z>l)l=v[q]->z;
       if(q>=6){v[q]->x=l*.88f;v[q]->y=l*.62f;v[q]->z=l;}else{v[q]->x=l*.66f;v[q]->y=l*.24f;v[q]->z=l;}}}}
#endif
}

/* Task init: clears the work, keeps the argument block and starts the aura with a fade-in. */
void EftAuraTask_Init(EftNTask *task, EftAuraArg *arg) {
    EftAuraWork *aura = task->work;

    memset(aura, 0, sizeof(EftAuraWork));
    aura->arg = *arg;
    aura->level = 1.0f;
    aura->alpha = 0.0f;
    aura->flags |= 8;
    aura->partsStarted = 0;
    aura->flameCount = 0;
    EftAura_Setup(aura, arg->objId);
    EftAura_Start((EftAura *)aura, (s32 *)arg, 1);
}

/* Task term: returns the fighter's flames and sparks to the pools and clears its entry of the task table. */
void EftAuraTask_Term(EftNTask *task) {
    EftAuraWork *aura = task->work;
    s32 *objId;

    aura->flags = 0;
    objId = &aura->arg.objId;
    EftAura_FreeFlames(*objId);
    EftAura_FreeSparks(*objId);
    gPool->tasks[*objId] = NULL;
}

/* Task update: samples the fighter's model nodes, steps the state machines and particles (not while paused), and
   kills the task once the aura has finished. */
void EftAuraTask_Update(EftNTask *task) {
    EftAuraWork *aura = task->work;
    s32 *objId = &aura->arg.objId;
    s32 i;

    if (BtlCharApi_IsModelNew(*objId)) {
        aura->flags |= 0x40;
    }
    EftAura_Setup(aura, *objId);
    aura->flags &= ~0x40;
    if (!(Battle_GetWork()->flags & 0x100)) {
        for (i = 0; i < EFT_AURA_SPARKS; i++) {
            BtlCharApi_GetNodePos(*objId, gData->spark[i].node, &aura->sparkPos[i]);
        }
        BtlCharApi_GetNodePos(*objId, 3, &aura->pos);
        BtlCharApi_GetNodePos(*objId, 0x30, &aura->unk310);
        BtlCharApi_GetNodePos(*objId, 0x11, &aura->axis);
        for (i = 0; i < EFT_AURA_PARTS; i++) {
            BtlCharApi_GetNodePos(*objId, gData->part[i].node, &aura->part[i]);
        }
        for (i = 0; i < EFT_AURA_PARTS; i++) {
            BtlCharApi_GetNodePos(*objId, gData->part[i].nodeEnd, &aura->partEnd[i]);
        }
        for (i = 0; i < EFT_AURA_PARTS; i++) {
            BtlCharApi_GetNodePos(*objId, gData->part[i].nodeRef, &aura->partRef[i]);
        }
        if (aura->flags & 8) {
            Vec4_Copy(&aura->prevPos, &aura->pos);
            for (i = 0; i < EFT_AURA_PARTS; i++) {
                Vec4_Copy(&aura->partPrev[i], &aura->part[i]);
            }
            aura->flags &= ~8;
        }
        EftAura_UpdateState((EftAura *)aura, *objId);
        EftAura_UpdateSparks((EftAura *)aura, *objId, &aura->sparkState);
        Vec4_Copy(&aura->prevPos, &aura->pos);
        for (i = 0; i < EFT_AURA_PARTS; i++) {
            Vec4_Copy(&aura->partPrev[i], &aura->part[i]);
        }
        aura->frame++;
    }
    if (aura->flags & 2) {
        BtlTask_SetDead(task);
    } else {
        EftAura_UpdateTextures(aura);
    }
}

/* Task post-update: nothing (it only fetches the battle work). */
void EftAuraTask_PostUpdate(EftNTask *task) {
    if (Battle_GetWork()->flags & 0x100) {
    }
}

/* Task reset: kills the task. */
void EftAuraTask_Reset(EftNTask *task) {
    BtlTask_SetDead(task);
}

/* Task draw: the flames, unless the fighter is hidden, in a technique or rush sequence, or the aura is hidden or of
   the undrawn variant. At 30% alpha when the fighter is the transparent one in front of the camera. */
void EftAuraTask_Draw(EftNTask *task) {
    f32 alpha = 1.0f;
    EftAuraWork *aura = task->work;
    s32 *objId = &aura->arg.objId;

    if (BtlCharApi_IsHidden(*objId)) {
        return;
    }
    if (aura->flags & 4) {
        return;
    }
    if (BtlCharApi_IsCamShown(*objId) && BtlCharApi_ObjTestFlagBit21(*objId)) {
        alpha = 0.3f;
    }
#ifdef PORT
    if (*objId < BtlScene_GetCharCount()) /* (a character of a BT2 scene keeps his aura in his attack) */
#endif
    if (BtlCharApi_IsInTechnique(*objId)) {
        return;
    }
    if (BtlCharApi_IsInRushSequence(*objId)) {
        return;
    }
#ifdef PORT
    if (*objId >= BtlScene_GetCharCount()) { /* a character of a BT2 scene */
        extern s32 Bt2Cast_Shown(s32 id);
        if (!Bt2Cast_Shown(*objId)) { return; }
    } else
#endif
    if (EftGlow_IsActive(*objId)) {
        return;
    }
    if (aura->flags & 0x20) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    EftAura_DrawFlames(aura, *objId, alpha);
    Vu0Cur_Pop();
}

#ifdef PORT
/* The battle's effect memory has no room for more auras than the two fighters': those of a BT2 scene's characters. */
#define SCENE_OBJS 12 /* BTL_OBJ_MAX of btl_obj.h */
#define SCENE_AURAS 4
static EftAuraFlame sSceneFlames[SCENE_OBJS * 50];
static EftAuraSpark sSceneSparks[SCENE_OBJS * 18];
#endif

#ifdef PORT
/* A character of a BT2 scene stands somewhere else from one picture to the next (bt2_story.c). The flames lean against the
   way he moves: his aura is not to take the jump for a very fast flight. */
void EftAura_Jumped(s32 objId) {
    if (gPool != NULL && objId >= 0 && objId < gPool->count && gPool->tasks[objId] != NULL) {
        ((EftAuraWork *)gPool->tasks[objId]->work)->flags |= 8;
    }
}
#endif

/* Manager init: the pool header, 50 flames and 18 sparks per character, the task table, the two texture sets
   (common entries 3 and 2), the parameter file (common entry 1) and the list the aura tasks live in. */
void EftAuraMgr_Init(EftNTask *task) {
    s32 i;

    gEftAuraPool = BtlPool_Alloc(BtlPool_GetCurrent(), sizeof(EftAuraMgr));
    memset(gEftAuraPool, 0, sizeof(EftAuraMgr));
    gPool->count = BtlScene_GetCharCount();
#ifdef PORT
    {
        extern s32 Bt2Story_Active(void); /* bt2_story.c: the characters of a BT2 scene have auras too */
        if (Bt2Story_Active() && gPool->count < 12) { gPool->count = 12; } /* BTL_OBJ_MAX of btl_obj.h */
    }
#endif
    gPool->flameMax = gPool->count * 50;
    gPool->sparkMax = gPool->count * 18;
    gPool->flameFree = NULL;
    gPool->flameUsed = NULL;
    gPool->flameNext = 0;
#ifdef PORT
    if (gPool->count > BtlScene_GetCharCount()) { gPool->flames = sSceneFlames; } else
#endif
    gPool->flames = BtlPool_Alloc(BtlPool_GetCurrent(), gPool->flameMax * sizeof(EftAuraFlame));
    memset(gPool->flames, 0, gPool->flameMax * sizeof(EftAuraFlame));
    gPool->sparkFree = NULL;
    gPool->sparkUsed = NULL;
    gPool->sparkNext = 0;
#ifdef PORT
    if (gPool->count > BtlScene_GetCharCount()) { gPool->sparks = sSceneSparks; } else
#endif
    gPool->sparks = BtlPool_Alloc(BtlPool_GetCurrent(), gPool->sparkMax * sizeof(EftAuraSpark));
    memset(gPool->sparks, 0, gPool->sparkMax * sizeof(EftAuraSpark));
    gPool->tasks = BtlPool_Alloc(BtlPool_GetCurrent(), gPool->count * 4);
    memset(gPool->tasks, 0, gPool->count * 4);
    gPool->grp[0].data = BtlScene_GetCommonEntry(3);
    gPool->grp[1].data = BtlScene_GetCommonEntry(2);
    for (i = 0; i < 2; i++) {
        EftTexSet_Load32(&gPool->grp[i].set, gPool->grp[i].data);
    }
    gPool->data = BtlScene_GetCommonEntry(1);
    gEftAuraPrm = (EftAuraPrm *)(gEftAuraCfg = gPool->data); /* 0x2FEA08 is stored first */
    for (i = 0; i < gPool->count; i++) {
        gPool->tasks[i] = NULL;
    }
#ifdef PORT
    if (gPool->count > SCENE_AURAS) { /* (never more of them at once in a scene) */
        gEftAuraTaskList = BtlTask_CreateChildList(task, SCENE_AURAS, sizeof(EftAuraWork));
    } else
#endif
    gEftAuraTaskList = BtlTask_CreateChildList(task, gPool->count, sizeof(EftAuraWork));
}

/* Manager term: frees everything the init allocated. */
void EftAuraMgr_Term(void) {
    BtlPool_Free(BtlPool_GetCurrent(), gPool->tasks);
#ifdef PORT
    if (gPool->flames != sSceneFlames)
#endif
    {
        BtlPool_Free(BtlPool_GetCurrent(), gPool->flames);
        BtlPool_Free(BtlPool_GetCurrent(), gPool->sparks);
    }
    BtlPool_Free(BtlPool_GetCurrent(), gEftAuraPool);
    gEftAuraPool = NULL;
}

/* Manager update: marks the texture sets stale, and starts or stops each character's body lightning on the first
   frame, on the first frame after the stage became ready again, and whenever a character's model changed. */
void EftAuraMgr_Update(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gPool->grp[i].ready = 0;
    }
    if (!BtlStage_IsReady()) {
        gPool->waitStage = 1;
    }
    if (gPool->waitStage) {
        if (BtlStage_IsReady()) {
            gPool->started = 0;
            gPool->waitStage = 0;
        }
    }
    for (i = 0; i < gPool->count; i++) {
#ifdef PORT
        if (i >= BtlScene_GetCharCount()) { break; } /* (the fighters only) */
        Port_EftAuraRefreshLightning(i,gPool->started,BtlCharApi_IsModelNew(i));
#else
        if (!gPool->started || BtlCharApi_IsModelNew(i)) {
            EftAura_UpdateLightning(i);
        }
#endif
    }
    gPool->started = 1;
}

/* Empty task callback. */
void EftAuraMgr_Stub(void) {
}

/* Creates the fighter's aura task, or restarts the aura of the existing one with the new variant (without a new
   fade-in). Returns 0 only when no task could be created. */
s32 EftAura_Request(s32 objId, s32 variant) {
    EftAuraArg arg;
    EftNTask *task;
    EftAuraWork *aura;

    if (gPool->tasks[objId] == NULL) {
        arg.objId = objId;
        arg.variant = variant;
        task = BtlTaskList_AddTail(gEftAuraTaskList, gEftAuraTaskClass, &arg);
        if (task != NULL) {
            gPool->tasks[objId] = task;
        } else {
            return 0;
        }
    } else {
        aura = gPool->tasks[objId]->work;
        aura->arg.variant = variant;
        EftAura_Start((EftAura *)aura, (s32 *)&aura->arg, 0);
    }
    return 1;
}

/* Variant 0: starts the final fade-out (the task ends with it) unless the aura is of the other variant. Other
   variants only clear flag 0x20. */
s32 EftAura_Stop(s32 objId, s32 variant) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        if (variant == 0) {
            if (!(aura->flags & 0x20)) {
                aura->fade = 3;
                aura->burst = 0;
                aura->burstTime = 0.0f;
            }
        } else {
            if (aura->flags & 0x20) {
                aura->flags &= ~0x20;
            }
        }
    }
    return 1;
}

/* Ends the aura at once: its task dies on its next update. */
s32 EftAura_Kill(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->flags = 2;
    }
    return 1;
}

/* Sets the aura strength (the fighter's ki ratio). */
void EftAura_SetLevel(s32 objId, f32 level) {
    EftNTask *task;

    if (gEftAuraPool != NULL) {
        task = gPool->tasks[objId];
        if (task != NULL) {
            ((EftAuraWork *)task->work)->level = level;
        }
    }
}

/* 1 when the fighter has an active aura that is not fully faded out. */
s32 EftAura_IsVisible(s32 objId) {
    s32 ret = 0;
    EftNTask *task;
    EftAuraWork *aura;

    if (gEftAuraPool == NULL) {
        return 0;
    }
    task = gPool->tasks[objId];
    if (task != NULL) {
        aura = task->work;
        if (aura->flags & 1) {
            if (!(aura->alpha <= 0.0f)) {
                ret = 1;
            }
        }
    }
    return ret;
}

/* 1 when the fighter's visible aura is in the rising phase of a burst. */
s32 EftAura_IsBurstRising(s32 objId) {
    s32 ret = 0;
    EftNTask *task;
    EftAuraWork *aura;

    if (gEftAuraPool == NULL) {
        return 0;
    }
    task = gPool->tasks[objId];
    if (task != NULL) {
        aura = task->work;
        if (aura->flags & 1) {
            if (!(aura->alpha <= 0.0f)) {
                ret = aura->burst == 1;
            }
        }
    }
    return ret;
}

/* Starts a burst (burst state 1). */
s32 EftAura_StartBurst(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->burstTime = 0.0f;
        aura->burst = 1;
    }
    return 1;
}

#ifdef PORT
/* The normal burst state grows its own flames. Do not reset its time every tick. */
void Port_EftAuraHoldCharge(s32 objId){
    EftNTask *task;EftAuraWork *aura;
    if(gEftAuraPool==NULL||objId<0||objId>=gPool->count)return;
    task=gPool->tasks[objId];if(task==NULL)return;aura=task->work;
    if((aura->flags&1)&&aura->burst!=1)EftAura_StartBurst(objId);
}
#endif

/* Ends a burst (burst state 4). */
s32 EftAura_EndBurst(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->burstTime = 0.0f;
        aura->burst = 4;
    }
    return 1;
}

/* Jumps to the peak of a burst (state 2, full burst level, flame life x 1.2). */
s32 EftAura_PeakBurst(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->lifeScale = 1.2f;
        aura->burstLevel = 1.0f;
        aura->burstTime = 0.0f;
        aura->burst = 2;
    }
    return 1;
}

/* Starts a fade-in, unless the final fade-out is running. */
s32 EftAura_FadeIn(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        aura->fade = 1;
    }
    return 1;
}

/* Starts a fade-out that keeps the task, unless the final fade-out is running. */
s32 EftAura_FadeOut(s32 objId) {
    EftNTask *task = gPool->tasks[objId];
    EftAuraWork *aura;

    if (task != NULL) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        aura->fade = 2;
    }
    return 1;
}

/* What the fighter effect layer calls: 0 start, 1 stop, 2 burst start, 3 burst end, 4 burst peak, 5 fade in,
   6 fade out, 7 kill. */
s32 EftAura_Command(s32 objId, s32 cmd) {
    if (gEftAuraPool == NULL) {
        return 0;
    }
    switch (cmd) {
    case 0:
        EftAura_Request(objId, 0);
        break;
    case 1:
        EftAura_Stop(objId, 0);
        break;
    case 2:
        EftAura_StartBurst(objId);
        break;
    case 3:
        EftAura_EndBurst(objId);
        break;
    case 4:
        EftAura_PeakBurst(objId);
        break;
    case 5:
        EftAura_FadeIn(objId);
        break;
    case 6:
        EftAura_FadeOut(objId);
        break;
    case 7:
        EftAura_Kill(objId);
        break;
    }
    return 1;
}

/* Clears the hidden flag of the aura of fighter 0 or 1. */
void EftAura_Show(s32 objId) {
    EftNTask *task;
    EftAuraWork *aura;

    if (gEftAuraPool != NULL && objId < 2) {
        task = gPool->tasks[objId];
        if (task != NULL) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags &= ~4;
            }
        }
    }
}

/* Sets the hidden flag: the flames keep updating but are not drawn. */
void EftAura_Hide(s32 objId) {
    EftNTask *task;
    EftAuraWork *aura;

    if (gEftAuraPool != NULL && objId < 2) {
        task = gPool->tasks[objId];
        if (task != NULL) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags |= 4;
            }
        }
    }
}

/* Sets flag 0x40 (the update sets the same flag when the fighter's model changed, and clears it again). */
void EftAura_MarkModelNew(s32 objId) {
    EftNTask *task;
    EftAuraWork *aura;

    if (gEftAuraPool != NULL && objId < 2) {
        task = gPool->tasks[objId];
        if (task != NULL) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags |= 0x40;
            }
        }
    }
}

/* Changes the type of the aura of fighter 0 or 1. Not void in the original (the call is not a tail call).
   Matches only while EftAura_SetType is defined in C above it (with only a prototype, three branches come out
   as branch-likely): that is what the ASM_STUB_BEGIN / ASM_STUB_END around its attempt is for. */
s32 EftAura_ChangeType(s32 objId, s32 type, s32 paramFlags) {
    EftNTask *task;

    if (objId < 2) {
        if (gEftAuraPool != NULL && type >= 0) {
            task = gPool->tasks[objId];
            if (task != NULL) {
                EftAura_SetType(task->work, objId, type, paramFlags);
            }
        }
    }
}

/* Colour table entry of an aura type: the second table when the parameter flags have any of 0x5E. */
EftAuraColors *EftAura_GetColors(s32 type, s32 paramFlags) {
    if (gEftAuraPool == NULL) {
        return NULL;
    }
    if (type < 0) {
        return NULL;
    }
    if (!(paramFlags & 0x5E)) {
        if (type >= 9) {
            return NULL;
        }
        return (EftAuraColors *)gData->color[type];
    }
    if (type >= 5) {
        return NULL;
    }
    return (EftAuraColors *)gData->colorB[type];
}

/* Sets the finished flag: the task dies on its next update. */
s32 EftAura_Finish(s32 objId) {
    EftNTask *task = gPool->tasks[objId];

    if (task != NULL) {
        ((EftAuraWork *)task->work)->flags |= 2;
    }
    return 1;
}

/* A second dispatcher, for the variant-1 aura: 0 request, 1 stop, 2 finish. */
s32 EftAura_CommandAlt(s32 objId, s32 cmd) {
    switch (cmd) {
    case 0:
        EftAura_Request(objId, 1);
        break;
    case 1:
        EftAura_Stop(objId, cmd);
        break;
    case 2:
        EftAura_Finish(objId);
        break;
    }
    return 1;
}

/* Takes up to `count` free joints from the pool (searching once around the ring from the last position) and chains
   them into the bolt. */
s32 EftBolt_AllocSegs(EftBolt *bolt, s32 count) {
    EftBoltSeg *prev = NULL;
    s32 first = 1;
    s32 tries;
    s32 got = 0;
    s32 idx;
    EftBoltSeg *seg;

    idx = gEftBoltPool->segNext;
    for (tries = 0; tries < gEftBoltPool->segMax; tries++) {
        seg = (EftBoltSeg *)(idx * sizeof(EftBoltSeg) + (u32)gEftBoltPool->segs);
        if (seg->flags == 0) {
            seg->next = NULL;
            if (first) {
                bolt->head = seg;
                first = 0;
            } else {
                prev->next = seg;
            }
            prev = seg;
            gEftBoltPool->segNext = idx + 1;
            if (!(gEftBoltPool->segNext < gEftBoltPool->segMax)) {
                gEftBoltPool->segNext = 0;
            }
            got++;
            if (got >= count) {
                break;
            }
        }
        idx++;
        if (idx >= gEftBoltPool->segMax) {
            idx = 0;
        }
    }
    bolt->count = got;
    bolt->shown = 0;
    return 1;
}

/* Returns the bolt's joints to the pool. */
void EftBolt_FreeSegs(EftBolt *bolt) {
    EftBoltSeg *seg;
    EftBoltSeg *next;

    if (bolt->head != NULL) {
        seg = bolt->head;
        do {
            next = seg->next;
            seg->flags = 0;
            seg = next;
        } while (next != NULL);
    }
    bolt->head = NULL;
}

/* Lays the bolt's joints out between `start` and `end` (relative to the bolt's origin): a random zigzag across the
   bolt's normal that bulges along it, and the colour, width and alpha of every joint.
   Not matching (196 instructions out of place after alignment): the statements, the frame and the order of calls
   are right; the callee-saved float registers are assigned differently (the original keeps `amp` in $f22, the
   rand() divisor in $f24 and uses eleven of them, this attempt twelve) and the vector sums are scheduled in another
   order. The if / else with identical arms is deliberate: the original has a `c.lt.s amp, 0` whose branch is gone. */
#if 0
void EftBolt_Shape(EftBolt *bolt, EftVec start, EftVec end, f32 scale) {
    Vec4 p0;
    Vec4 p1;
    Vec4 off;
    Vec4 step;
    Vec4 side;
    Vec4 up;
    Vec4 dir;
    f32 amp = 1.0f;
    f32 bright;
    f32 r1;
    f32 r2;
    f32 t;
    s32 count;
    s32 thick = 1;
    s32 n = 0;
    EftBoltSeg *seg;
    EftBoltSeg **link;

    r1 = rand();
    r2 = rand();
    count = bolt->count;
    r1 /= RAND_MAX_F;
    Vec4_Sub(&dir, V(&end), V(&start));
    Vec3_Normalize(&dir, &dir);
    Vec3_Cross(&side, &dir, &bolt->normal);
    r2 /= RAND_MAX_F;
    Vec3_Cross(&up, &side, &dir);
    r1 += amp;
    Vec4_Copy(&p0, V(&start));
    r1 *= scale;
    r2 += amp;
    Vec4_Copy(&p1, V(&end));
    bright = 1.0f;
    amp = scale;
    r2 *= scale;
    p1.x += up.x * r1;
    p1.y += up.y * r1;
    p1.z += up.z * r1;
    off.x = up.x * r2;
    off.y = up.y * r2;
    off.z = up.z * r2;
    off.w = bright;
    link = &bolt->head;
    while (*link != NULL) {
        seg = *link;
        seg->flags |= 1;
        if (n == 0) {
            t = (RANDF() - RANDF()) * 0.2f * scale;
            off.x += side.x * t;
            off.y += side.y * t;
            off.z += side.z * t;
        } else {
            count--;
            t = (RANDF() * 0.5f + 0.3f) * amp;
            amp = -amp;
            if (count <= 0) {
                count = 1;
            }
            off.x += side.x * t;
            off.y += side.y * t;
            off.z += side.z * t;
            Vec4_Add(&step, &p0, &off);
            Vec4_Sub(&step, &p1, &step);
            step.x /= count;
            step.y /= count;
            step.z /= count;
            t = (1.0f - (f32)((count - 1) / bolt->count)) * 0.6f + 0.4f;
            t *= RANDF() * 0.2f + 0.85f;
            off.x += step.x * t;
            off.y += step.y * t;
            off.z += step.z * t;
        }
        seg->pos.x = off.x;
        seg->pos.y = off.y;
        seg->pos.z = off.z;
        seg->pos.w = 1.0f;
        t = (f32)(count / bolt->count);
        r1 = RANDF();
        if (amp < 0.0f) {
            r1 = (r1 * 0.5f + 0.3f) * t * amp;
            off.x += side.x * r1;
            off.y += side.y * r1;
            off.z += side.z * r1;
            r1 = (RANDF() * 0.4f + 0.1f) * t * amp;
            off.x += up.x * r1;
            off.y += up.y * r1;
            off.z += up.z * r1;
        } else {
            r1 = (r1 * 0.5f + 0.3f) * t * amp;
            off.x += side.x * r1;
            off.y += side.y * r1;
            off.z += side.z * r1;
            r1 = (RANDF() * 0.4f + 0.1f) * t * amp;
            off.x += up.x * r1;
            off.y += up.y * r1;
            off.z += up.z * r1;
        }
        r1 = (RANDF() * 0.4f + 0.6f) * scale;
        off.x += up.x * r1;
        off.y += up.y * r1;
        off.z += up.z * r1;
        seg->r = bright * 50.0f / 255.0f;
        seg->g = bright * 30.0f / 255.0f;
        seg->b = bright * 150.0f / 255.0f;
        seg->alphaMax = 150.0f / 255.0f;
        seg->alpha = 0.0f;
        if (n != 0 && seg->next != NULL) {
            thick++;
            seg->flags |= 0x20;
            if (thick == 1) {
                seg->widthA = RANDF() * 0.03f + 0.05f;
                seg->widthB = RANDF() * 0.03f + 0.05f;
            } else {
                seg->widthA = RANDF() * 0.05f + 0.11f;
                seg->widthB = RANDF() * 0.05f + 0.11f;
            }
            if (thick >= 3) {
                thick = 0;
            }
        } else {
            seg->widthA = seg->widthB = 0.02f;
        }
        n++;
        seg->widthA *= scale * 3.0f;
        seg->widthB *= scale * 3.0f;
        link = &seg->next;
    }
}
#else
LIT4_WORD(D_002FC9B8, 0x4EFFFFFF);
LIT4_WORD(D_002FC9BC, 0x3D4CCCCC);
LIT4_WORD(D_002FC9C0, 0x3ECCCCCC);
LIT4_WORD(D_002FC9C4, 0x3CF5C28F);
LIT4_WORD(D_002FC9C8, 0x3DE147AE);
LIT4_WORD(D_002FC9CC, 0x3E4CCCCC);
LIT4_WORD(D_002FC9D0, 0x3E999999);
LIT4_WORD(D_002FC9D4, 0x3F199999);
LIT4_WORD(D_002FC9D8, 0x3E4CCCCC);
LIT4_WORD(D_002FC9DC, 0x3F599999);
LIT4_WORD(D_002FC9E0, 0x4EFFFFFF);
LIT4_WORD(D_002FC9E4, 0x3E999999);
LIT4_WORD(D_002FC9E8, 0x3DCCCCCC);
LIT4_WORD(D_002FC9EC, 0x4EFFFFFF);
LIT4_WORD(D_002FC9F0, 0x3F199999);
LIT4_WORD(D_002FC9F4, 0x3F169696);
LIT4_WORD(D_002FC9F8, 0x3CA3D70A);
INCLUDE_ASM("asm/nonmatchings/battle/eft_n", EftBolt_Shape);
#endif

/* One frame of a bolt's joints: reveals them (from the start, or towards the end once the bolt is retracting),
   gives each a two-frame flash, then lets it drift and fade. Returns 1 when the last joint has faded. */
s32 EftBolt_Step(EftBolt *bolt, f32 scale) {
    Vec4 d;
    EftBoltSeg *seg;
    EftBoltSeg *next;
    EftBoltSeg **link;
    s32 n = 0;
    s32 done = 0;
    s32 flags;
    f32 t;
    f32 limit;

    memset(&d, 0, sizeof(Vec4));
    link = &bolt->head;
    while (*link != NULL) {
        seg = *link;
        next = seg->next;
        if (bolt->flags & 2) {
            seg->flags |= 2;
            if (!(seg->flags & 0x10)) {
                if (!(bolt->count - bolt->shown < n)) {
                    seg->flags |= 0x10;
                }
            }
        } else {
            if (!(bolt->shown < n)) {
                seg->flags |= 2;
            }
        }
        flags = seg->flags;
        if (!(flags & 8)) {
            if (flags & 2) {
                if (!(flags & 4)) {
                    seg->alpha = seg->alphaMax * 0.35f;
                    if (flags & 0x20) {
                        if (bolt->kind < 4) {
                            seg->widthA *= 5.5f;
                            seg->widthB *= 5.5f;
                        } else {
                            seg->widthA *= 2.75f;
                            seg->widthB *= 2.75f;
                        }
                    }
                    seg->flags = flags | 4;
                } else {
                    seg->alpha = seg->alphaMax;
                    if (flags & 0x20) {
                        if (bolt->kind < 4) {
                            seg->widthA *= 0.3f;
                            seg->widthB *= 0.3f;
                        } else {
                            seg->widthA *= 0.61f;
                            seg->widthB *= 0.61f;
                        }
                    }
                    seg->flags = flags | 8;
                }
            }
        } else if (flags & 0x10) {
            seg->widthA *= 0.8f;
            seg->widthB *= 0.8f;
            if (next != NULL) {
                Vec4_Sub(&d, &next->pos, &seg->pos);
            } else {
                t = RANDF() * 0.45f;
                d.x = bolt->dir.x * t;
                d.y = bolt->dir.y * t;
                d.z = bolt->dir.z * t;
                t = RANDF() * 0.35f - RANDF() * 0.35f - 0.3f;
                d.x += bolt->normal.x * t;
                d.y += bolt->normal.y * t;
                d.z += bolt->normal.z * t;
                Vec3_Normalize(&d, &d);
                Vec4_Scale(&d, &d, scale * 1.1f);
            }
            seg->pos.x += d.x;
            seg->pos.y += d.y;
            seg->pos.z += d.z;
            seg->alpha -= seg->alphaMax * 0.25f;
            limit = seg->alphaMax * 0.1f;
            if (seg->alpha <= limit) {
                seg->alpha = limit;
                if (!(n < bolt->count - 1)) {
                    done = 1;
                }
            }
        }
        link = &seg->next;
        n++;
    }
    return done;
}

/* Draws a bolt: for each shown joint that has a successor, a camera-facing quad from this joint's width to the
   next one's, coloured per joint, sharing its far edge with the next quad.
   Not matching: 479 instructions against 481, 42 out of place after a register-masked alignment (61 before cleanup
   W1). Now in the attempt, all taken from the matched EftAura_DrawFlames: Vu0Cur_ProjectPoint returns a value; the
   order-table insert is the inline helper with layer 1; the loop is `for (link = &head; *link != NULL; link =
   &seg->next) { seg = *link; ...` with `continue` (gives the `lw v0,0x30(s6) / bnez v0 / move s6,v0` step); the
   depth is the plain sum `scr[0].z + scr[1].z + scr[2].z + scr[2].w` (the last term is the original's typo for
   scr[3].z); the uv stores are in plain field order.
   What still differs: (1) the corner loop. The original walks TWO reduced pointers, s1 = &scr[i] (the call
   argument, .w at 12(s1), .x at 0(s1), advanced right behind the x test) and s2 = &scr[i].z (.y at -4(s2), .z at
   0(s2), advanced behind the z test), increments i at the TOP of the loop (`addiu s4,s4,1` first, with i * 16
   already in s0 for quad / st / uv) and computes `i < 4` in front of the three tests (`slti v1,s4,4` before the
   x read): the increment is in front of the tests in the source. This attempt indexes scr and increments at the
   bottom; `ps = scr; ... ps++` in the loop header is far worse (115). (2) &prev[0] (sp + 64) is recomputed at each
   use in the original and &prev[1] (s8 = sp + 80) is set in both arms of `if (first)`; here both are hoisted into
   saved registers, which also swaps s5 / s6 between `seg` and &side. (3) the `bnel` in front of `pkt = gOtCur`. */
#if 0
void EftBolt_Draw(EftBoltWork *work, EftBolt *bolt, f32 alpha) {
    Vec4 quad[4];
    Vec4 prev[2];
    Vec4 st[4];
    Vec4 uv[4];
    Vec4 org;
    Vec4 p;
    Vec4 cam;
    Vec4 side;
    Vec4 toCam;
    Vec4 tmp;
    EftNScr scr[4];
    s32 col0[4];
    s32 col1[4];
    s32 clipped;
    s32 first;
    s32 n;
    s32 n1;
    EftBoltSeg *seg;
    EftBoltSeg *next;
    EftBoltSeg **link;
    EftNQuadPkt *pkt;
    s32 i;
    s32 z;

    Vec4_Copy(&cam, &gBtlCamView->pos);
    Vec4_Add(&org, &bolt->pos, &bolt->start);
    first = 1;
    n = 0;
    for (link = &bolt->head; *link != NULL; link = &seg->next) {
        seg = *link;
        next = seg->next;
        if (next == NULL) {
            continue;
        }
        if (!(seg->flags & 2)) {
            continue;
        }
        Vec4_Sub(&side, &next->pos, &seg->pos);
        clipped = 0;
        Vec4_Add(&p, &org, &seg->pos);
        p.w = 1.0f;
        Vec4_Sub(&toCam, &p, &cam);
        Vec3_Cross(&side, &side, &toCam);
        Vec3_Normalize(&side, &side);
        if (first) {
            Vec3_Scale(&tmp, &side, seg->widthB);
            Vec4_Add(&quad[0], &p, &tmp);
            quad[0].w = 1.0f;
            Vec3_Scale(&tmp, &side, -seg->widthA);
            Vec4_Add(&quad[1], &p, &tmp);
            quad[1].w = 1.0f;
        } else {
            Vec4_Copy(&quad[0], &prev[0]);
            Vec4_Copy(&quad[1], &prev[1]);
        }
        n1 = n + 1;
        Vec3_Scale(&tmp, &side, next->widthB);
        Vec4_Add(&quad[2], &p, &tmp);
        quad[2].w = 1.0f;
        first = 0;
        Vec3_Scale(&tmp, &side, -next->widthA);
        Vec4_Add(&quad[3], &p, &tmp);
        quad[3].w = 1.0f;
        Vec4_Copy(&prev[0], &quad[2]);
        Vec4_Copy(&prev[1], &quad[3]);
        uv[0].x = n % 2;
        uv[0].y = n1 % 2;
        uv[0].z = 1.0f;
        uv[0].w = 0.0f;
        uv[1].x = n % 2;
        uv[1].y = n % 2;
        uv[1].z = 1.0f;
        uv[1].w = 0.0f;
        uv[2].x = n1 % 2;
        uv[2].y = n1 % 2;
        uv[2].z = 1.0f;
        uv[2].w = 0.0f;
        uv[3].x = n1 % 2;
        uv[3].y = n % 2;
        uv[3].z = 1.0f;
        uv[3].w = 0.0f;
        for (i = 0; i < 4; i++) {
            Vu0Cur_ProjectPoint(&scr[i], &quad[i]);
            Vec4_Scale(&st[i], &uv[i], 1.0f / (f32)scr[i].w);
            if (scr[i].x > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].y > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].z < 0) {
                clipped = 1;
                break;
            }
        }
        if (!clipped) {
            pkt = (EftNQuadPkt *)gOtCur;
            gOtCur = (u32 *)(pkt + 1);
            if (pkt == NULL) {
                return;
            }
            pkt->tag = 0x20000008;
            pkt->vif1 = 0x50000008;
            pkt->prim = 0x5C;
            pkt->vif0 = 0x10000000;
            pkt->gif0 = 0xE400000000008001;
            pkt->gif1 = 0x42142142142160;
            pkt->next = NULL;
            IVec4_Set(col0, seg->r * 255.0f, seg->g * 255.0f, seg->b * 255.0f, seg->alpha * 255.0f * alpha);
            IVec4_Set(col1, next->r * 255.0f, next->g * 255.0f, next->b * 255.0f,
                          next->alpha * 255.0f * alpha);
            pkt->v[0].r = col0[0];
            pkt->v[0].g = col0[1];
            pkt->v[0].b = col0[2];
            pkt->v[0].a = col0[3];
            pkt->v[0].q = st[0].z;
            pkt->v[1].r = col0[0];
            pkt->v[1].g = col0[1];
            pkt->v[1].b = col0[2];
            pkt->v[1].a = col0[3];
            pkt->v[1].q = st[1].z;
            pkt->v[2].r = col1[0];
            pkt->v[2].g = col1[1];
            pkt->v[2].b = col1[2];
            pkt->v[2].a = col1[3];
            pkt->v[2].q = st[2].z;
            pkt->v[3].r = col1[0];
            pkt->v[3].g = col1[1];
            pkt->v[3].b = col1[2];
            pkt->v[3].a = col1[3];
            pkt->v[3].q = st[3].z;
            pkt->v[0].s = st[0].x;
            pkt->v[0].t = st[0].y;
            pkt->v[1].s = st[1].x;
            pkt->v[1].t = st[1].y;
            pkt->v[2].s = st[2].x;
            pkt->v[2].t = st[2].y;
            pkt->v[3].s = st[3].x;
            pkt->v[3].t = st[3].y;
            pkt->v[0].x = scr[0].x;
            pkt->v[0].y = scr[0].y;
            pkt->v[0].z = scr[0].z;
            pkt->v[0].f = 0xFF;
            pkt->v[1].x = scr[1].x;
            pkt->v[1].y = scr[1].y;
            pkt->v[1].z = scr[1].z;
            pkt->v[1].f = 0xFF;
            pkt->v[2].x = scr[2].x;
            pkt->v[2].y = scr[2].y;
            pkt->v[2].z = scr[2].z;
            pkt->v[2].f = 0xFF;
            pkt->v[3].x = scr[3].x;
            pkt->v[3].y = scr[3].y;
            pkt->v[3].z = scr[3].z;
#ifdef PORT
            { extern f32 Bt2Story_BoltSize(s32 objId); /* the small ones in Cell's close-ups: over him, inside him they would not be seen */
              if (Bt2Story_BoltSize(work->objId) < 1.0f) { pkt->v[0].z = pkt->v[1].z = pkt->v[2].z = pkt->v[3].z = 0xFFFFFF; } }
#endif
            pkt->v[3].f = 0xFF;
            pkt->tex0 = work->tex0;
            /* the fourth term is scr[2].w, not scr[3].z: a typo in the original */
            z = (scr[0].z + scr[1].z + scr[2].z + scr[2].w) >> 10;
            EftAura_OtAdd((OtPrim *)pkt, z, 1);
        }
        n = n1;
    }
}
#else
INCLUDE_ASM("asm/nonmatchings/battle/eft_n", EftBolt_Draw);
#endif

/* Sets a bolt up between two model nodes: its origin, end points along the two given directions, axis and normal,
   and a chain of joints sized to its length (at most 10). Returns 0 when fewer than 3 joints were free. */
s32 EftBolt_Start(EftBoltWork *work, EftBolt *bolt, s32 objId, s32 kind, s32 nodeA, s32 nodeB, EftVec dirA,
                  EftVec dirB, f32 length, f32 follow) {
    Vec4 p0;
    Vec4 p1;
    Vec4 tmp;
    Vec4 d;
    f32 one = 1.0f;
    f32 t;
    f32 x;
    f32 y;
    f32 z;
    s32 n;

    bolt->kind = kind;
    bolt->nodeB = nodeB;
    bolt->flags |= 1;
    bolt->nodeA = nodeA;
    bolt->life = 30.0f;
    BtlCharApi_GetNodePos(objId, nodeA, &bolt->pos);
    bolt->start.x = dirA.x * length;
    bolt->start.y = dirA.y * length;
    bolt->start.z = one;
    bolt->end.x = dirB.x * length;
    bolt->end.y = dirB.y * length;
    bolt->end.z = one;
    bolt->follow = follow;
    BtlCharApi_GetNodePos(objId, bolt->nodeB, &tmp);
    Vec4_Sub(&tmp, &tmp, &bolt->pos);
    x = bolt->pos.x + tmp.x * bolt->follow;
    y = bolt->pos.y + tmp.y * bolt->follow;
    z = bolt->pos.z + tmp.z * bolt->follow;
    p0.x = x + bolt->start.x;
    p0.y = y + bolt->start.y;
    p0.z = z + bolt->start.z;
    p0.w = one;
    p1.x = x + bolt->end.x;
    p1.y = y + bolt->end.y;
    p1.z = z + bolt->end.z;
    p1.w = one;
    Vec4_Sub(&d, &p1, &p0);
    Vec3_Normalize(&bolt->dir, &d);
    bolt->normal.x = (dirA.x + dirB.x) * 0.5f;
    bolt->normal.y = (dirA.y + dirB.y) * 0.5f;
    bolt->normal.z = (dirA.z + dirB.z) * 0.5f;
    bolt->normal.w = one;
    Vec3_Normalize(&bolt->normal, &bolt->normal);
    t = work->scale * 0.6f;
    bolt->start.x -= bolt->normal.x * t;
    bolt->start.y -= bolt->normal.y * t;
    bolt->start.z -= bolt->normal.z * t;
    bolt->end.x -= bolt->normal.x * t;
    bolt->end.y -= bolt->normal.y * t;
    bolt->end.z -= bolt->normal.z * t;
    n = sqrtf(Vec3_Dot(&d, &d)) / work->scale + 3.0f;
    if (n > 10) {
        n = 10;
    }
    EftBolt_AllocSegs(bolt, n);
    if (bolt->count >= 3) {
        EftBolt_Shape(bolt, *(EftVec *)&p0, *(EftVec *)&p1, work->scale);
    } else {
        EftBolt_FreeSegs(bolt);
        return 0;
    }
    work->boltCount++;
    return 1;
}

/* Steps every live bolt of the fighter: follows its nodes, steps the joints, advances the reveal / retract counter
   and the 30-frame life, and frees the bolts that have finished. */
void EftBolt_UpdateAll(EftBoltWork *work, s32 objId) {
    Vec4 tmp;
    EftBolt *bolt;
    s32 i;

    for (i = 0; i < EFT_BOLT_COUNT; i++) {
        bolt = &work->bolt[i];
        if (bolt->flags & 1) {
            if (!(bolt->flags & 4)) {
                BtlCharApi_GetNodePos(objId, bolt->nodeA, &bolt->pos);
                BtlCharApi_GetNodePos(objId, bolt->nodeB, &tmp);
                Vec4_Sub(&tmp, &tmp, &bolt->pos);
                bolt->pos.x += tmp.x * bolt->follow;
                bolt->pos.y += tmp.y * bolt->follow;
                bolt->pos.z += tmp.z * bolt->follow;
                if (EftBolt_Step(bolt, work->scale)) {
                    bolt->flags |= 4;
                }
                if (!(bolt->flags & 2)) {
                    if (bolt->shown < bolt->count) {
                        bolt->shown += bolt->count;
                        if (!(bolt->shown < bolt->count)) {
                            bolt->shown = bolt->count;
                            bolt->flags |= 2;
                        }
                    }
                }
                if (bolt->flags & 2) {
                    if (bolt->shown > 0) {
#ifdef PORT
                        { extern f32 Bt2Story_BoltSize(s32 objId); /* the small ones in Cell's close-ups stay long enough to be seen */
                          if (Bt2Story_BoltSize(objId) < 1.0f) { bolt->shown -= 1; } else { bolt->shown = bolt->shown - rand() % 2 - 2; } }
#else
                        bolt->shown = bolt->shown - rand() % 2 - 2;
#endif
                        if (bolt->shown < 0) {
                            bolt->shown = 0;
                        }
                    }
                }
                bolt->life -= 1.0f;
                if (bolt->life <= 0.0f) {
                    bolt->flags |= 4;
                }
            } else {
                EftBolt_FreeSegs(bolt);
                bolt->flags = 0;
                work->boltCount--;
            }
        }
    }
}

/* Draws every live bolt of the fighter. */
void EftBolt_DrawAll(EftBoltWork *work, f32 alpha) {
    EftBolt *bolt;
    s32 i;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    bolt = work->bolt;
    for (i = 0; i < EFT_BOLT_COUNT; i++, bolt++) {
        if (bolt->flags & 1) {
            EftBolt_Draw(work, bolt, alpha);
        }
    }
    Vu0Cur_Pop();
}

/* Starts a flash sprite between two model nodes. Kind 0 is the violet flash at a bolt's root (6 frames); other
   kinds are grey and last 3 frames. Returns 0 when all 20 are in use. */
s32 EftBolt_AddFlash(EftBoltWork *work, s32 kind, s32 nodeA, s32 nodeB, EftVec vel, f32 size, f32 follow) {
    EftBoltFlash *f = NULL;
    s32 i;

    for (i = 0; i < EFT_BOLT_FLASHES; i++) {
        if (work->flash[i].flags == 0) {
            f = &work->flash[i];
            break;
        }
    }
    if (f == NULL) {
        return 0;
    }
    f->flags |= 1;
    f->kind = kind;
    if (kind == 0) {
        f->life = 6.0f;
        f->r = 50.0f / 255.0f;
        f->g = 30.0f / 255.0f;
        f->a = f->b = 150.0f / 255.0f;
    } else {
        f->life = 3.0f;
        f->b = f->g = f->r = 128.0f / 255.0f;
        f->a = 96.0f / 255.0f;
    }
    f->nodeA = nodeA;
    f->nodeB = nodeB;
    Vec4_Copy(&f->vel, V(&vel));
    f->follow = follow;
    f->size = size;
    f->sizeRate = -(size * 0.2f) / f->life;
    f->alphaRate = -(f->a / (f->life + 1.0f));
    f->frame = rand() % 4;
    f->rot = RANDF() * 6.2831853f;
    if (f->rot >= 3.14159265f) {
        f->rot -= 6.2831853f;
    }
    return 1;
}

/* Steps the fighter's flash sprites: they follow their nodes, drift, shrink, fade and cycle through the four
   cells of their sheet. */
void EftBolt_UpdateFlashes(EftBoltWork *work, s32 objId) {
    Vec4 tmp;
    EftBoltFlash *f;
    s32 i;

    for (i = 0; i < EFT_BOLT_FLASHES; i++) {
        f = &work->flash[i];
        if (f->flags & 1) {
            BtlCharApi_GetNodePos(objId, f->nodeA, &f->pos);
            BtlCharApi_GetNodePos(objId, f->nodeB, &tmp);
            Vec4_Sub(&tmp, &tmp, &f->pos);
            f->pos.x += tmp.x * f->follow;
            f->pos.y += tmp.y * f->follow;
            f->pos.z += tmp.z * f->follow;
            Vec4_Add(&f->pos, &f->pos, &f->vel);
            f->a += f->alphaRate;
            f->size += f->sizeRate;
            if (f->a < 0.0f) {
                f->a = 0.0f;
            }
            f->uv.x = (f32)(f->frame % 2) * 0.5f;
            f->uv.y = (f32)(f->frame / 2) * 0.5f;
            f->uv.z = f->uv.x + 0.5f;
            f->uv.w = f->uv.y + 0.5f;
            f->frame++;
            if (f->frame >= 4) {
                f->frame = 0;
            }
            f->life -= 1.0f;
            if (f->life < 0.0f) {
                f->flags = 0;
            }
        }
    }
}

/* Draws the fighter's flash sprites as camera-facing quads. */
void EftBolt_DrawFlashes(EftBoltWork *work, f32 alpha) {
    EftNTexSet *tex = &gEftBoltPool->flashTex;
    EftBoltFlash *f;
    s32 i;

    for (i = 0; i < EFT_BOLT_FLASHES; i++) {
        f = &work->flash[i];
        if (f->flags & 1) {
            EftSpr_DrawRot((u32)(f->r * 255.0f), (u32)(f->g * 255.0f), (u32)(f->b * 255.0f),
                          (u32)(f->a * 255.0f * alpha), f->pos.x, f->pos.y, f->pos.z, f->uv.x, f->uv.y, f->uv.z,
                          f->uv.w, f->rot, 0, 0, 0x40, 0x40, 0, (u32)(f->size * 4096.0f), 0, 1,
                          &tex->entry[f->kind]);
        }
    }
}

/* Decides whether new bolts appear this frame and starts up to three, alternating between the two sides of the
   body, each with a flash at its root. How often depends on the aura: every frame while the aura is in the rising
   part of a burst or no bolt is alive, otherwise 1 frame in 12 with a visible aura, 1 in 6 while the body glow of the powered-up look is active (EftGlow_IsActive) and
   1 in 18 without; parameter flag 8 adds another 1 in 20. */
/* The node pairs as an array inside a structure: the original adds a member's offset to the table pointer
   before the index (`(pairs + 0x10) + kind * 0x14`, visible as one address computation per member read), which
   this compiler does for an array member reached through a structure, not for pointer arithmetic. */
typedef struct EftBoltPairTbl {
    /* 0x00 */ EftBoltPair p[8];
} EftBoltPairTbl;
#define BOLTPAIRS (((EftBoltPairTbl *)gEftBoltPool->pairs)->p)

/* The work block's bolts as 16-byte aligned records (EftBolt holds vectors; the Vec4 of this file's header is
   not aligned). The free-slot search reads `flags` as 12(&work->bolt[0]) in the original, the form the compiler
   uses when the record's alignment is larger than the member's. */
typedef struct EftBoltA {
    /* 0x00 */ s32 unk0[3];
    /* 0x0C */ s32 flags;
    /* 0x10 */ u8 unk10[0x80];
} __attribute__((aligned(16))) EftBoltA;
typedef struct EftBoltWorkA {
    /* 0x000 */ u8 pad[0x10];
    /* 0x010 */ EftBoltA bolt[EFT_BOLT_COUNT];
} EftBoltWorkA;
#define BOLTS_A (((EftBoltWorkA *)work)->bolt)
void EftBolt_Spawn(EftBoltWork *work, s32 objId) {
    s32 kinds[3];
    s32 pick[4];
    Mtx44 m;
    Vec4 a;
    Vec4 b;
    Vec4 dirA;
    Vec4 dirB;
    Vec4 posA;
    Vec4 posB;
    Vec4 d;
    Vec4 rot;
    Vec4 vel;
    s32 n = 0;
    s32 count = 0;
    s32 side = 0;
    s32 spawned = 0;
    EftBolt *bolt;
    EftBoltPair *pair;
    s32 *node;
    f32 t;
    s32 kind;
    s32 nodeA;
    s32 nodeB;
    s32 i;
    s32 left;
    s32 *out;
    f32 ang;
    f32 dAng;
    f32 turn;
    f32 follow;
    f32 length;
    f32 size;

    if (EftAura_IsVisible(objId)) {
        if (EftAura_IsBurstRising(objId) || work->boltCount <= 0 || rand() % 12 == 0) {
            count = 3;
        }
    } else if (EftGlow_IsActive(objId)) {
        if (work->boltCount <= 0 || rand() % 6 == 0) {
            count = 3;
        }
    } else {
        if (work->boltCount <= 0 || rand() % 18 == 0) {
            count = 3;
        }
    }
    if (work->paramFlags & 8) {
        if (rand() % 20 == 0) {
            count = 3;
        }
    }
#ifdef PORT
    { /* in Cell against Gohan they come as the scene wants them, with pauses */
        extern s32 Bt2Story_BoltPace(s32 objId); /* bt2_story.c: how many at once * 256 + how rare; 0: as in a fight */
        extern void Port_Bt2Log(const char *what, int a, int b);
        s32 pace = Bt2Story_BoltPace(objId);
        if (pace) { count = work->boltCount <= 0 && rand() % (pace & 0xFF) == 0 ? pace >> 8 : 0; }
        if (pace && count) { Port_Bt2Log("lightning, on whom, how many", objId, count); }
    }
#endif
    if (count > 0) {
        spawned = 1;
        side = work->side;
        work->side = side ^ 1;
        if (work->orderPos == 0) {
            for (i = 0; i < 4; i++) {
                pick[i] = i;
            }
            for (left = 4, out = work->order; left != 0; left--) {
                n = rand() % left;
                *out = pick[n];
                for (i = n; i < left - 1; i++) {
                    pick[i] = pick[i + 1];
                }
                out++;
            }
        }
        kinds[0] = work->order[work->orderPos];
        if (side != 0) {
            kinds[1] = 5;
            kinds[2] = 6;
        } else {
            kinds[1] = 4;
            kinds[2] = 7;
        }
        n = 0;
    }
    while (count != 0) {
        bolt = NULL;
        for (i = 0; i < EFT_BOLT_COUNT; i++) {
            if (BOLTS_A[i].flags == 0) {
                bolt = &work->bolt[i];
                break;
            }
        }
        if (bolt == NULL) {
            break;
        }
        kind = kinds[n % 3];
        n++;
        if (side == 0) {
            ang = work->angle[0];
            dAng = -(RANDF() * 0.35f + 0.05f) * 3.14159265f;
            turn = -(RANDF() * EFT_DEG(36.0f) + EFT_DEG(90.0f));
        } else {
            ang = work->angle[1];
            dAng = (RANDF() * 0.35f + 0.05f) * 3.14159265f;
            turn = RANDF() * EFT_DEG(36.0f) + EFT_DEG(90.0f);
        }
        nodeA = BOLTPAIRS[kind].nodeA;
        nodeB = BOLTPAIRS[kind].nodeB;
        follow = BOLTPAIRS[kind].follow + BOLTPAIRS[kind].followRange * RANDF();
        if (EftGlow_IsActive(objId)) {
            length = BOLTPAIRS[kind].length * 1.4f * work->scale;
        } else {
            length = BOLTPAIRS[kind].length * work->scale;
        }
#ifdef PORT
        { extern f32 Bt2Story_BoltSize(s32 objId); length *= Bt2Story_BoltSize(objId); }
#endif
        a.x = 0.0f;
        a.y = 1.0f;
        if (kind < 4) {
            a.z = RANDF() * 0.3f + -0.9f;
        } else {
            a.z = RANDF() * 0.1f + -0.6f;
        }
        a.w = 1.0f;
        ang += dAng;
        Vec3_Normalize(&a, &a);
        Mtx_StoreIdentity(&m);
        if (ang >= 3.14159265f) {
            ang -= 6.2831853f;
        } else if (ang <= -3.14159265f) {
            ang += 6.2831853f;
        }
        Mtx_RotateZ(&m, &m, ang);
        Mtx_MulVec4(&dirA, &m, &a);
        b.x = 0.0f;
        b.y = 1.0f;
        if (kind < 4) {
            b.z = 0.4f - RANDF() * 0.25f;
        } else {
            b.z = 0.5f - RANDF() * 0.2f;
        }
        b.w = 1.0f;
        ang += turn;
        Vec3_Normalize(&b, &b);
        Mtx_StoreIdentity(&m);
        if (ang >= 3.14159265f) {
            ang -= 6.2831853f;
        } else if (ang <= -3.14159265f) {
            ang += 6.2831853f;
        }
        Mtx_RotateZ(&m, &m, ang);
        Mtx_MulVec4(&dirB, &m, &b);
        BtlCharApi_GetNodePos(objId, nodeA, &posA);
        BtlCharApi_GetNodePos(objId, nodeB, &posB);
        Vec4_Sub(&d, &posA, &posB);
        Vec3_Normalize(&d, &d);
        Mtx_StoreIdentity(&m);
        rot.x = asinf(d.y);
        Mtx_RotateX(&m, &m, rot.x);
        rot.y = atan2f(d.x, d.z) + 3.14159265f;
        if (rot.y >= 3.14159265f) {
            rot.y -= 6.2831853f;
        }
        Mtx_RotateY(&m, &m, rot.y);
        Mtx_MulVec4(&dirA, &m, &dirA);
        Vec3_Normalize(&dirA, &dirA);
        Mtx_MulVec4(&dirB, &m, &dirB);
        Vec3_Normalize(&dirB, &dirB);
        if (!EftBolt_Start(work, bolt, objId, kind, nodeA, nodeB, *(EftVec *)&dirA, *(EftVec *)&dirB, length,
                           follow)) {
            break;
        }
        Vec4_Scale(&vel, &dirA, length * 0.8f);
        if (EftGlow_IsActive(objId)) {
            size = (RANDF() * 0.25f + 0.7f) * 0.42f * work->scale * 1.4f;
        } else {
            size = (RANDF() * 0.25f + 0.7f) * 0.42f * work->scale;
        }
        EftBolt_AddFlash(work, 0, nodeA, nodeB, *(EftVec *)&vel, size, follow);
        if (side == 0) {
            work->angle[0] = ang;
        } else {
            work->angle[1] = ang;
        }
        count--;
        side ^= 1;
    }
    if (spawned) {
        work->orderPos++;
        if (work->orderPos >= 4) {
            work->orderPos = 0;
        }
    }
}

#ifdef PORT
/* The light where two beams of a BT2 event meet (Cell against Gohan): a white core with a blue glow, a pale disc that
   turns, and thin blue ribbons that circle it. This game's own clash light has neither ribbons nor disc. */
typedef struct ClashVert { Vec4 pos, uv, color; } ClashVert; /* what ClipVtx_Set fills */
extern void EftGfx_DrawPolyScaledZ(ClashVert *verts, s32 blend, s32 a2, s32 a3, s32 front, s32 flip, u64 tex0, f32 zScale);
extern f32 sinf(f32 x);
extern f32 cosf(f32 x);
/* Sine and cosine out of a table: the lights below ask for tens of thousands in a picture, and the game's own took a quarter of its time there. */
#define WAVES 4096
static f32 clash_sin(f32 a) {
    static f32 table[WAVES + 1];
    static s32 made;
    f32 at = a * (WAVES / 6.2831853f), low;
    s32 i = (s32)at;
    if (!made) {
        for (made = 0; made <= WAVES; made++) { table[made] = sinf(made * (6.2831853f / WAVES)); }
    }
    if (at < 0.0f) { i--; } /* down, not towards 0 */
    at -= (f32)i;
    i &= WAVES - 1;
    low = table[i];
    return low + (table[i + 1] - low) * at;
}
static f32 clash_cos(f32 a) { return clash_sin(a + 1.5707963f); }
static s32 sClashGold;
void Bt2Clash_Gold(s32 on) { sClashGold = on; } /* a yellow blast instead of a blue beam */
static f32 sClashGround = 1.0e9f, sClashFoot = 1.0f; /* light that fades out towards the ground, from so far above it */
static void clash_vert(ClashVert *v, Vec4 *pos, f32 r, f32 g, f32 b, f32 a) {
    if (sClashGround < 1.0e8f) {
        f32 t = (sClashGround - pos->y) / sClashFoot;
        a *= t <= 0.0f ? 0.0f : t >= 1.0f ? 1.0f : t * t * (3.0f - 2.0f * t);
    }
    if (sClashGold) { f32 t = r; r = b; g += (b - g) * 0.5f; b = t * 0.8f; }
    v->pos = *pos;
    v->pos.w = 1.0f;
    v->color.x = r; v->color.y = g; v->color.z = b; v->color.w = a;
    v->uv.x = v->uv.y = v->uv.w = 0.0f;
    v->uv.z = 1.0f;
}
extern f32 fabsf(f32 x);
static s32 sClashFront;
static f32 sClashSort = 1.0f; /* less: drawn before (under) other light; negative: one place for all of it */
extern f32 Vec3_Length(Vec4 *v);
static void clash_sort(Vec4 *pos, f32 k) { /* all of a light at once, as if it were at pos; k: 1 = there, more = nearer */
    Vec4 out;
    f32 d;
    Vec4_Sub(&out, pos, V(&gBtlCamView->pos));
    out.w = 0.0f;
    d = Vec3_Length(&out);
    sClashSort = -k * 12746.0f / (d > 3.2f ? d : 3.2f); /* the ordering table's place of that distance */
}
static f32 sClashLayer; /* the light around a beam, all of it in one layer: triangle by triangle, some would be before the dome and some behind it */
void Bt2Clash_Layer(Vec4 *pos, f32 k) { /* NULL: as usual */
    sClashLayer = 0.0f;
    if (pos != NULL) { clash_sort(pos, k); sClashLayer = sClashSort; sClashSort = 1.0f; }
}
/* What a Kamehameha is coloured like, from its white middle out: white, bright cyan, blue. */
static void clash_hue(f32 e, Vec4 *out) {
    static const Vec4 step[4] = { { 255.0f, 255.0f, 255.0f, 0.0f }, { 128.0f, 254.0f, 255.0f, 0.0f }, { 56.0f, 174.0f, 255.0f, 0.0f }, { 32.0f, 104.0f, 255.0f, 0.0f } };
    s32 i;
    e = (e < 0.0f ? 0.0f : e > 1.0f ? 1.0f : e) * 3.0f;
    i = e >= 2.0f ? 2 : (s32)e;
    e -= i;
    out->x = step[i].x + (step[i + 1].x - step[i].x) * e;
    out->y = step[i].y + (step[i + 1].y - step[i].y) * e;
    out->z = step[i].z + (step[i + 1].z - step[i].z) * e;
}
static void clash_tri(Vec4 *a, Vec4 *b, Vec4 *c, Vec4 *ca, Vec4 *cb, Vec4 *cc, s32 blend) {
    ClashVert v[3];
    clash_vert(&v[0], a, ca->x, ca->y, ca->z, ca->w);
    clash_vert(&v[1], b, cb->x, cb->y, cb->z, cb->w);
    clash_vert(&v[2], c, cc->x, cc->y, cc->z, cc->w);
    EftGfx_DrawPolyScaledZ(v, blend, 0, 0, sClashFront, 0, 0, sClashSort);
}
/* BT2's own pictures for this scene's light, out of its effect file (bt2_story.c, load_flare): 0 as long as there are none. */
enum { FL_TAPER, FL_SOFT, FL_STAR, FL_CROSS, FL_FAN, FL_NEEDLE, FL_COUNT };
static u64 sClashTex[FL_COUNT];
void Bt2Clash_Textures(const u64 *tex) { s32 i; for (i = 0; i < FL_COUNT; i++) { sClashTex[i] = tex != NULL ? tex[i] : 0; } }
s32 Bt2Clash_HasFlare(void) { return sClashTex[FL_TAPER] != 0; }
/* One of them in the plane of x and y: from `from` to `to` that way out of o, `half` to either side; top, end: which rows of it
   are there. A colour of 128 is the picture's own. */
static void clash_pic(s32 tex, Vec4 *o, Vec4 *x, Vec4 *y, f32 angle, f32 from, f32 to, f32 half, f32 top, f32 end, Vec4 *c0, Vec4 *c1, s32 blend) {
    ClashVert v[4], t[3];
    f32 c = clash_cos(angle), s = clash_sin(angle);
    s32 i;
    for (i = 0; i < 4; i++) {
        f32 on = i < 2 ? from : to, off = i & 1 ? half : -half, a = c * on - s * off, b = s * on + c * off;
        Vec4 p, *col = i < 2 ? c0 : c1;
        p.x = o->x + x->x * a + y->x * b; p.y = o->y + x->y * a + y->y * b; p.z = o->z + x->z * a + y->z * b; p.w = 1.0f;
        clash_vert(&v[i], &p, col->x, col->y, col->z, col->w);
        v[i].uv.x = i & 1 ? 0.97f : 0.03f;
        v[i].uv.y = i < 2 ? top : end;
    }
    t[0] = v[0]; t[1] = v[1]; t[2] = v[2];
    EftGfx_DrawPolyScaledZ(t, blend, 0, 0, sClashFront, 0, sClashTex[tex], sClashSort);
    t[0] = v[1]; t[1] = v[3]; t[2] = v[2];
    EftGfx_DrawPolyScaledZ(t, blend, 0, 0, sClashFront, 0, sClashTex[tex], sClashSort);
}
static void clash_ray(s32 tex, Vec4 *o, Vec4 *x, Vec4 *y, f32 angle, f32 from, f32 to, f32 half, f32 top, f32 end, Vec4 *c) { /* it begins softly: no edge across whoever it lies over */
    Vec4 none = *c;
    f32 q = 0.22f;
    none.w = 0.0f;
    clash_pic(tex, o, x, y, angle, from, from + (to - from) * q, half, top, top + (end - top) * q, &none, c, 1);
    clash_pic(tex, o, x, y, angle, from + (to - from) * q, to, half, top + (end - top) * q, end, c, c, 1);
}
/* two directions across `n` */
static void clash_plane(Vec4 *n, Vec4 *x, Vec4 *y) {
    Vec4 up = { 0.0f, 1.0f, 0.0f, 0.0f };
    if (n->y > 0.9f || n->y < -0.9f) { up.x = 1.0f; up.y = 0.0f; }
    Vec3_Cross(x, &up, n);
    Vec3_Normalize(x, x);
    Vec3_Cross(y, n, x);
}
static void clash_at(Vec4 *out, Vec4 *o, Vec4 *x, Vec4 *y, f32 angle, f32 r) {
    f32 c = clash_cos(angle) * r, s = clash_sin(angle) * r;
    out->x = o->x + x->x * c + y->x * s;
    out->y = o->y + x->y * c + y->y * s;
    out->z = o->z + x->z * c + y->z * s;
    out->w = 1.0f;
}
/* a round light, `edge` its colour at the rim; every other spoke of `rays` weaker */
static f32 sClashRound = 1.0f; /* how much lower discs are: these scenes have BT2's narrow view, which makes them eggs */
static void clash_disc(Vec4 *o, Vec4 *n, f32 r0, f32 r1, Vec4 *middle, Vec4 *edge, f32 rays, s32 blend) {
    Vec4 x, y, a, b, c, d, e2 = *edge, m2 = *middle;
    s32 i;
    clash_plane(n, &x, &y);
    y.x *= sClashRound; y.y *= sClashRound; y.z *= sClashRound;
    e2.w *= rays;
    m2.w *= rays;
    for (i = 0; i < 40; i++) {
        f32 t = i * 0.15707963f, u = (i + 1) * 0.15707963f;
        Vec4 *m0 = i & 1 ? &m2 : middle, *m1 = i & 1 ? middle : &m2, *e0 = i & 1 ? &e2 : edge, *e1 = i & 1 ? edge : &e2;
        clash_at(&a, o, &x, &y, t, r0);
        clash_at(&b, o, &x, &y, u, r0);
        clash_at(&c, o, &x, &y, t, r1);
        clash_at(&d, o, &x, &y, u, r1);
        clash_tri(&a, &c, &d, m0, e0, e1, blend);
        if (r0 > 0.0f) { clash_tri(&a, &d, &b, m0, e1, m1, blend); }
    }
}
s32 Bt2Clash_Ahead(Vec4 *pos) { /* it is before the camera, not behind it */
    extern void Mtx_MulVec4(Vec4 *out, Mtx44 *m, Vec4 *v);
    Vec4 at = *pos, out;
    at.w = 1.0f;
    Mtx_MulVec4(&out, &gBtlCamView->world2screen, &at);
    return out.w > 2.0f;
}
Vec4 *Bt2Clash_Eye(void) { return V(&gBtlCamView->pos); }
static f32 clash_some(s32 a, s32 b) { /* 0 to 1, always the same for the same two */
    u32 h = (u32)a * 374761393u + (u32)b * 668265263u;
    h = (h ^ (h >> 13)) * 1274126177u;
    return (f32)(s32)((h ^ (h >> 16)) & 0xFFFF) / 65535.0f;
}
static f32 clash_soft(f32 a, f32 t) { /* -1 to 1, smooth, and without a seam all around */
    return 0.5f * clash_sin(a * 5.0f + t * 1.1f) + 0.3f * clash_sin(a * 11.0f - t * 1.7f + 1.0f) + 0.2f * clash_sin(a * 23.0f + t * 2.9f + 2.0f);
}
static f32 clash_mix(f32 a, f32 b, f32 t) { return a + (b - a) * (t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t); }
/* A beam seen from inside it: white light behind `to`, blue streaks that shoot in at him from all around, and himself a
   blue shadow. The shadow is a blue light over everything, which the white one then covers except where he is before it.
   How strong: 0 to 1; pale: how far his shadow has gone over into the light, 1 = nothing of him is seen; open: how far around him the
   light before him begins. */
extern void Port_Bt2Beams(int key, float *v);
void Bt2Clash_Swallow(Vec4 *to, s32 age, f32 strong, f32 pale, f32 open, s32 close) { /* close: nothing of him is nearer than the light */
    enum { TURNS = 48, RINGS = 9 }; /* (more of them slow the game down) */
    static const f32 at[RINGS] = { 0.0f, 0.18f, 0.36f, 0.58f, 0.85f, 1.2f, 1.7f, 2.4f, 3.5f };
    static const f32 streak[7] = { 0.55f, 1.25f, 2.35f, 2.75f, 3.7f, 4.55f, 5.6f };
    const f32 *m = (const f32 *)&gBtlCamView->world2view2; /* (the first one is not filled) */
    Vec4 *eye = V(&gBtlCamView->pos), x, y, n, way, o;
    f32 d;
    s32 i, k, b, layer;
    x.x = m[0]; x.y = m[4]; x.z = m[8]; x.w = 0.0f;
    y.x = m[1]; y.y = m[5]; y.z = m[9]; y.w = 0.0f;
    n.x = m[2]; n.y = m[6]; n.z = m[10]; n.w = 0.0f;
    Vec3_Normalize(&x, &x);
    Vec3_Normalize(&y, &y);
    Vec3_Normalize(&n, &n);
    Vec4_Sub(&way, to, eye);
    d = way.x * n.x + way.y * n.y + way.z * n.z;
    { static f32 ahead = 0.0f; /* which way along n the camera looks */
      if (ahead == 0.0f) { ahead = d < 0.0f ? -1.0f : 1.0f; }
      d *= ahead;
      if (d < 14.0f && open <= 0.0f) { d = 14.0f; way.x = n.x * ahead * d; way.y = n.y * ahead * d; way.z = n.z * ahead * d; way.w = 0.0f; } } /* he is beside or behind it: nothing but light */
    if (d < 1.0f) { return; }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (layer = 0; layer < 3; layer++) { /* the shadow, the light behind him, the light before him */
        f32 far = layer == 1 ? 1.0f + 12.0f / d : open <= 0.0f ? 0.1f : 0.55f; /* (nothing of him before it either) */
        if (layer == 2 && close && far * d > 2.5f) { far = 2.5f / d; }
        Vec4 was[RINGS], now[RINGS], c0[RINGS], c1[RINGS];
        o.x = eye->x + way.x * far; o.y = eye->y + way.y * far; o.z = eye->z + way.z * far; o.w = 1.0f;
        clash_sort(to, layer == 0 ? 0.5f : layer == 1 ? 0.7f : 1.3f);
        if (layer == 0) { /* the same all over: two triangles */
            Vec4 dim = { 26.0f, 78.0f, 150.0f, 0.0f };
            dim.x = clash_mix(26.0f, 255.0f, pale); dim.y = clash_mix(78.0f, 255.0f, pale); dim.z = clash_mix(150.0f, 255.0f, pale);
            { float v[3] = { 84.0f, 0.0f, 0.0f }; /* how much of the light lies over him: his own colours show through */
              Port_Bt2Beams(1236, v);
              dim.w = clash_mix(v[0], 128.0f, pale * 1.6f) * strong; }
            for (k = 0; k < 4; k++) { clash_at(&now[k], &o, &x, &y, 0.78539816f + k * 1.5707963f, 3.5f * d * far * 0.62f); }
            clash_tri(&now[0], &now[1], &now[2], &dim, &dim, &dim, 0);
            clash_tri(&now[0], &now[2], &now[3], &dim, &dim, &dim, 0);
            continue;
        }
        for (i = 0; i <= TURNS; i++) {
            f32 a = (i % TURNS) * (6.2831853f / TURNS), t = age * 0.22f + layer * 9.0f, still = 2.0f * clash_soft(a, 0.0f), spoke = clash_soft(a, t) * 0.6f + 0.4f * clash_sin(a * 37.0f + t);
            for (k = 0; k < RINGS; k++) {
                f32 q = at[k], run = clash_sin(q * 5.5f + age * 0.75f + still), m1 = (q - 0.35f) * 0.42f + (q > 0.2f ? 0.16f * spoke + 0.08f * run : 0.0f), dark = 0.0f;
                clash_at(&now[k], &o, &x, &y, a, q * d * far * 0.62f);
                for (b = 0; b < 7; b++) { /* thin at him, broad at the screen's edge */
                    f32 off = a - streak[b] - 0.05f * clash_sin(age * 0.13f + b * 2.0f), wide = 0.09f + 0.035f * q, in = (q - 0.5f - 0.12f * clash_sin(age * 0.8f + b * 1.7f)) * 1.3f, e;
                    e = 1.0f - off * off / (wide * wide);
                    if (e > 0.0f && in > 0.0f) { e *= in > 1.0f ? 1.0f : in; if (e > dark) { dark = e; } }
                }
                c1[k].x = clash_mix(255.0f, 176.0f, m1); c1[k].y = clash_mix(255.0f, 226.0f, m1); c1[k].z = 255.0f;
                c1[k].x = clash_mix(c1[k].x, 62.0f, dark * 0.8f); c1[k].y = clash_mix(c1[k].y, 132.0f, dark * 0.8f); c1[k].z = clash_mix(255.0f, 214.0f, dark * 0.8f);
                c1[k].w = clash_mix(0.0f, 128.0f, layer == 2 ? (q - open) * 3.4f + 0.1f * spoke : 1.0f) * strong;
            }
            for (k = 0; i > 0 && k < RINGS - 1; k++) {
                clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
                if (k > 0) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0); }
            }
            for (k = 0; k < RINGS; k++) { was[k] = now[k]; c0[k] = c1[k]; }
        }
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void Port_Bt2Beams(int key, float *v);
extern f32 BtlCharApi_GetHeight(s32 objId);
/* A few faint wisps that the light draws out of him, soft and pale. */
void Bt2Clash_Wisps(s32 id, Vec4 *way, s32 age, f32 strong) {
    float v[3] = { 1.0f, 26.0f, 14.0f }; /* how large, how strong, how many */
    Vec4 *eye = V(&gBtlCamView->pos), mid, n, x, y;
    f32 u = BtlCharApi_GetHeight(id) / 23.0f, d;
    s32 i;
    if (!Bt2Clash_HasFlare() || strong <= 0.0f) { return; }
    Port_Bt2Beams(1217, v);
    BtlCharApi_GetNodePos(id, 17, &mid);
    Vec4_Sub(&n, eye, &mid);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    if (u > d * 0.02f) { u = d * 0.02f; } /* (up close) */
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_sort(&mid, 1.1f);
    for (i = 0; i < (s32)v[2]; i++) {
        s32 life = 40 + (i * 7) % 23, clock = age + i * 17, turn = clock / life;
        f32 t = (f32)(clock % life) / life, up = clash_sin(t * 3.1415927f), toX, toY, l, size, long_;
        Vec4 at, col = { 52.0f, 82.0f, 116.0f, 0.0f }; /* (128 is the picture's own) */
        BtlCharApi_GetNodePos(id, 9 + (s32)(clash_some(i, turn + 1) * 37.0f), &at);
        toX = (at.x - mid.x) * x.x + (at.y - mid.y) * x.y + (at.z - mid.z) * x.z;
        toY = (at.x - mid.x) * y.x + (at.y - mid.y) * y.y + (at.z - mid.z) * y.z;
        l = sqrtf(toX * toX + toY * toY) + 0.01f;
        toX = toX / l + (clash_some(i, turn + 2) - 0.5f) * 0.8f; toY = toY / l + (clash_some(i, turn + 3) - 0.5f) * 0.8f;
        l = 6.0f * u * t;
        at.x += (x.x * toX + y.x * toY) * l; at.y += (x.y * toX + y.y * toY) * l; at.z += (x.z * toX + y.z * toY) * l;
        at.x += n.x * d * 0.3f; at.y += n.y * d * 0.3f; at.z += n.z * d * 0.3f; at.w = 1.0f; /* before all of him, and looks the same size */
        size = u * v[0] * (1.4f + 1.4f * clash_some(i, turn + 4)) * (1.0f + 0.8f * t) * 0.7f;
        long_ = size * (1.6f + 2.6f * t);
        col.x += 50.0f * t; col.y += 32.0f * t; col.z += 10.0f * t;
        col.w = v[1] * up * up * strong;
        clash_pic(FL_SOFT, &at, &x, &y, atan2f(toY, toX), -long_, long_, size, 0.03f, 0.97f, &col, &col, 0);
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
/* A soft round light that faces the camera and ends above the ground. */
static void clash_soft_disc(Vec4 *o, Vec4 *n, f32 r, f32 ground, Vec4 *col, f32 strong) {
    static const f32 at[7] = { 0.0f, 0.16f, 0.34f, 0.52f, 0.7f, 0.86f, 1.0f }, lit[7] = { 1.0f, 0.9f, 0.65f, 0.38f, 0.17f, 0.05f, 0.0f };
    Vec4 x, y, was[7], now[7], c0[7], c1[7];
    s32 i, k;
    clash_plane(n, &x, &y);
    for (i = 0; i <= 40; i++) {
        for (k = 0; k < 7; k++) {
            f32 over;
            clash_at(&now[k], o, &x, &y, (i % 40) * 0.15707963f, r * at[k]);
            over = (ground - now[k].y) * 0.12f;
            c1[k] = *col;
            c1[k].w = col->w * lit[k] * strong * (over < 0.0f ? 0.0f : over > 1.0f ? 1.0f : over);
        }
        for (k = 0; i > 0 && k < 6; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 1);
            if (k > 0) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 1); }
        }
        for (k = 0; k < 7; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
}
/* A strip of light through `n` places: bright in the middle, `edge` outside. */
static void clash_strip(Vec4 *p, s32 n, f32 *wide, Vec4 *mid, Vec4 *edge, f32 *lit, s32 blend) {
    Vec4 was[3], now[3], side, out, m0, m1, e = *edge, *eye = V(&gBtlCamView->pos);
    s32 k;
    e.w = 0.0f;
    for (k = 0; k < n; k++) {
        Vec4_Sub(&side, &p[k < n - 1 ? k + 1 : k], &p[k < n - 1 ? k : k - 1]);
        Vec4_Sub(&out, &p[k], eye);
        side.w = out.w = 0.0f;
        Vec3_Cross(&side, &side, &out);
        Vec3_Normalize(&side, &side);
        now[1] = p[k];
        now[1].w = 1.0f;
        now[0] = now[2] = now[1];
        now[0].x -= side.x * wide[k]; now[0].y -= side.y * wide[k]; now[0].z -= side.z * wide[k];
        now[2].x += side.x * wide[k]; now[2].y += side.y * wide[k]; now[2].z += side.z * wide[k];
        m1 = *mid;
        m1.w *= lit[k];
        if (k > 0) {
            clash_tri(&was[0], &was[1], &now[1], &e, &m0, &m1, blend);
            clash_tri(&was[0], &now[1], &now[0], &e, &m1, &e, blend);
            clash_tri(&was[2], &was[1], &now[1], &e, &m0, &m1, blend);
            clash_tri(&was[2], &now[1], &now[2], &e, &m1, &e, blend);
        }
        was[0] = now[0]; was[1] = now[1]; was[2] = now[2]; m0 = m1;
    }
}
/* Somebody gathers all his strength: golden light behind him and a little over him. glow, veil: how strong. */
void Bt2Clash_Power(s32 id, s32 age, f32 ground, f32 glow, f32 veil, s32 pale_light) { /* pale: before the blue sky gold would turn green */
    Vec4 at, n, back, gold = { 255.0f, 176.0f, 52.0f, 74.0f }, hot = { 255.0f, 226.0f, 140.0f, 86.0f }, pale = { 255.0f, 240.0f, 200.0f, 80.0f };
    f32 tall = BtlCharApi_GetHeight(id), beat = 1.0f + 0.05f * clash_sin(age * 0.31f) + 0.03f * clash_sin(age * 0.83f);
    if (pale_light) { gold.x = 200.0f; gold.y = 205.0f; gold.z = 235.0f; gold.w = 56.0f; hot.x = 255.0f; hot.y = 238.0f; hot.z = 205.0f; }
    BtlCharApi_GetNodePos(id, 3, &at);
    at.w = 1.0f;
    Vec4_Sub(&n, V(&gBtlCamView->pos), &at);
    n.w = 0.0f;
    if (Vec3_Length(&n) > tall * 4.0f) { glow *= 0.6f; }
    Vec3_Normalize(&n, &n);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    if (glow > 0.0f) {
        back = at;
        back.x -= n.x * tall * 0.45f; back.y -= n.y * tall * 0.45f; back.z -= n.z * tall * 0.45f;
        clash_sort(&back, 0.9f);
        clash_soft_disc(&back, &n, tall * (pale_light ? 1.7f : 2.6f) * beat, ground, &gold, glow);
        clash_soft_disc(&back, &n, tall * 1.15f * beat, ground, &hot, glow);
    }
    if (veil > 0.0f) {
        back = at;
        back.x += n.x * tall * 0.3f; back.y += n.y * tall * 0.3f + tall * 0.2f; back.z += n.z * tall * 0.3f;
        clash_sort(&back, 1.3f);
        clash_soft_disc(&back, &n, tall * 0.8f * beat, ground, &pale, veil);
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
/* Lightning that runs over the dome and leaps off its rim, a new one every few frames. */
void Bt2Clash_Arcs(Vec4 *pos, s32 age, f32 r, f32 ground, f32 strong) {
    enum { BOLTS = 4, N = 12 };
    Vec4 n, x, y;
    s32 i, k;
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_sort(pos, 1.65f);
    for (i = 0; i < BOLTS; i++) {
        s32 span = 9 + i % 4, clock = age + i * 5, turn = clock / span, t = clock % span, n2 = 0;
        Vec4 p[N], white = { 235.0f, 246.0f, 255.0f, 120.0f }, glow = { 96.0f, 120.0f, 255.0f, 62.0f };
        f32 wide[N], far[N], lit[N], live = (t < 2 ? 0.5f + 0.5f * t : (span - t) / (f32)(span - 1)) * strong;
        f32 a = -3.1415927f * (0.04f + 0.92f * clash_some(i, turn)) * (y.y > 0.0f ? 1.0f : -1.0f), s = 0.55f + 0.5f * clash_some(i + 20, turn), go = (clash_some(i + 40, turn) - 0.5f) * 0.16f, out = (clash_some(i + 60, turn) - 0.35f) * 0.06f;
        if (clash_some(i + 80, turn) > 0.45f) { continue; } /* a pause */
        for (k = 0; k < N; k++) {
            f32 h = s < 1.0f ? sqrtf(1.0f - s * s) : 0.0f, big = r * 1.02f;
            p[k].x = pos->x + (n.x * h + (x.x * clash_cos(a) + y.x * clash_sin(a)) * s) * big;
            p[k].y = pos->y + (n.y * h + (x.y * clash_cos(a) + y.y * clash_sin(a)) * s) * big;
            p[k].z = pos->z + (n.z * h + (x.z * clash_cos(a) + y.z * clash_sin(a)) * s) * big;
            p[k].w = 1.0f;
            if (p[k].y > ground - 1.0f) { break; }
            wide[k] = r * 0.0075f * (1.0f - 0.6f * k / (N - 1.0f));
            far[k] = wide[k] * 3.4f;
            lit[k] = live * (k == 0 ? 0.5f : 1.0f);
            n2 = k + 1;
            a += go + (clash_some(i * 31 + k, turn + 1) - 0.5f) * 0.13f;
            s += out + (clash_some(i * 31 + k, turn + 2) - 0.5f) * 0.11f;
            s = s < 0.2f ? 0.2f : s > 1.28f ? 1.28f : s;
        }
        if (n2 < 4) { continue; }
        lit[n2 - 1] = 0.0f;
        clash_strip(p, n2, far, &glow, &glow, lit, 1);
        clash_strip(p, n2, wide, &white, &glow, lit, 1);
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
/* Blue light under a glow of this game's, with a rim that blazes. */
static void clash_under(Vec4 *pos, Vec4 *x, Vec4 *y, s32 age, f32 big, f32 strong, f32 dense) { /* dense: 0 to 1, how little shows through */
    static const f32 at[6] = { 0.0f, 0.45f, 0.8f, 0.97f, 1.09f, 1.3f }, blaze[6] = { 0.0f, 0.0f, 0.01f, 0.02f, 0.06f, 0.16f };
    static const Vec4 under[6] = { { 225.0f, 242.0f, 255.0f, 66.0f }, { 185.0f, 226.0f, 255.0f, 80.0f }, { 105.0f, 178.0f, 255.0f, 100.0f }, { 60.0f, 138.0f, 248.0f, 108.0f }, { 45.0f, 112.0f, 240.0f, 52.0f }, { 40.0f, 92.0f, 235.0f, 0.0f } };
    Vec4 was[6], now[6], c0[6], c1[6];
    s32 i, k;
    clash_sort(pos, 0.8f);
    for (i = 0; i <= 64; i++) {
        f32 a = (i % 64) * 0.09817477f, t = age * 0.45f;
        for (k = 0; k < 6; k++) {
            clash_at(&now[k], pos, x, y, a, big * at[k] * (1.0f + blaze[k] * clash_soft(a, t + k)));
            c1[k] = under[k];
            c1[k].w = (c1[k].w + (k < 4 ? 128.0f - c1[k].w : k == 4 ? 30.0f : 0.0f) * dense) * strong;
        }
        for (k = 0; i > 0 && k < 5; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
            if (k > 0) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0); }
        }
        for (k = 0; k < 6; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
}
void Bt2Clash_Glow(Vec4 *pos, s32 age, f32 r, f32 strong) {
    Vec4 n, x, y;
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    y.x *= sClashRound; y.y *= sClashRound; y.z *= sClashRound;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_under(pos, &x, &y, age, r, strong, 0.0f);
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
/* The dome where the beams meet, around this game's Spirit Bomb, painted as in the film: white light, blue only towards its
   rim, which fades far out into the sky; a broad soft blue band where the two push each other, from which paler ones run
   back over it to both sides. along: from one to the other; q: how far along the band is, -1 to 1. */
static f32 clash_wave(f32 a, f32 t) { return 0.6f * clash_sin(a * 3.0f + t) + 0.4f * clash_sin(a * 7.0f - t * 1.3f + 1.0f); } /* broad ones only */
static void clash_ring(Vec4 *was, Vec4 *now, Vec4 *c0, Vec4 *c1, s32 n, s32 first, s32 middle) { /* the strip between two rows of places */
    s32 k;
    for (k = 0; !first && k < n - 1; k++) {
        clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
        if (k > 0 || !middle) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0); }
    }
    for (k = 0; k < n; k++) { was[k] = now[k]; c0[k] = c1[k]; }
}
static f32 sClashAxis;
void Bt2Clash_Axis(f32 y) { sClashAxis = y; } /* how high the beams come into the dome */
void Bt2Clash_Dome(Vec4 *pos, Vec4 *along, s32 age, f32 r, f32 q, f32 strong, f32 glow, f32 shell, f32 ground) {
    enum { TURNS = 48, OUT = 9, IN = 12, BAND = 9 };
    static const f32 at[OUT] = { 0.0f, 0.6f, 0.86f, 0.96f, 1.03f, 1.12f, 1.25f, 1.45f, 1.8f }, thick[OUT] = { 0.9f, 0.9f, 0.88f, 0.8f, 0.62f, 0.4f, 0.2f, 0.07f, 0.0f };
    static const f32 over[BAND] = { -1.0f, -0.72f, -0.46f, -0.22f, 0.0f, 0.22f, 0.46f, 0.72f, 1.0f }, soft[BAND] = { 0.0f, 0.09f, 0.42f, 0.84f, 1.0f, 0.84f, 0.42f, 0.09f, 0.0f };
    Vec4 n, x, y, was[IN], now[IN], c0[IN], c1[IN], side, core = *pos, *eye = V(&gBtlCamView->pos);
    f32 d, big, last;
    s32 i, k, b;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    Vec4_Sub(&n, eye, pos);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    big = d > r * 1.2f ? r * (1.0f + 0.5f * (r / d) * (r / d)) : r; /* a ball seen from near shows wider than a disc through its middle */
    core.x += along->x * q * r * 0.8f; core.y += along->y * q * r * 0.8f; core.z += along->z * q * r * 0.8f;
    sClashGround = ground; sClashFoot = r * 0.2f; /* it goes over into the light on the ground */
    clash_sort(pos, 0.8f); /* its rim and what shines beyond it */
    for (i = 0; i <= TURNS; i++) {
        f32 a = (i % TURNS) * (6.2831853f / TURNS), wave = clash_wave(a, age * 0.09f), brush = clash_wave(a * 3.0f, -age * 0.13f);
        for (k = 0; k < OUT; k++) {
            f32 t = at[k] < 0.86f ? 0.0f : (at[k] - 0.86f) / 0.17f;
            clash_at(&now[k], pos, &x, &y, a, big * at[k] * (1.0f + (k > 3 ? (k - 3) * (0.012f * wave + 0.008f * brush) : 0.0f)));
            clash_hue(0.45f + 0.55f * t, &c1[k]);
            c1[k].w = 128.0f * thick[k] * (k > 3 ? glow : 1.0f) * strong;
        }
        clash_ring(was, now, c0, c1, OUT, i == 0, 1);
    }
    /* the ball's side towards the camera, down to the ground before it */
    last = d > r * 1.05f ? r / d : 0.95f; /* the cosine of where the ball turns away */
    clash_sort(pos, 1.35f);
    for (i = 0; i <= TURNS; i++) {
        f32 a = (i % TURNS) * (6.2831853f / TURNS);
        for (k = 0; k < IN; k++) {
            f32 t = k / (IN - 1.0f), h, w, e, hue, off;
            Vec4 o = *pos, l;
            t = 1.0f - (1.0f - t) * (1.0f - t * 0.35f); /* closer together at the rim */
            h = 1.0f - (1.0f - last) * t * t;
            w = sqrtf(1.0f - h * h) * r;
            o.x += n.x * h * r; o.y += n.y * h * r; o.z += n.z * h * r;
            clash_at(&now[k], &o, &x, &y, a, w);
            Vec4_Sub(&l, &now[k], &core);
            off = Vec3_Length(&l) / r;
            e = (t - 0.4f - 0.06f * clash_wave(a, age * 0.09f)) / 0.6f; /* white, then ever bluer */
            e = e < 0.0f ? 0.0f : e > 1.0f ? 1.0f : e * e * (3.0f - 2.0f * e);
            hue = 0.1f * (1.0f + clash_wave(a + t * 2.0f, age * 0.12f)) * t * off; /* faint strokes in the white */
            { f32 in = l.x * along->x + l.z * along->z, up = l.y, rim = w / (r * sqrtf(1.0f - last * last)); /* where a beam comes in it is white already */
              Vec4_Sub(&l, &now[k], pos);
              in = (l.x * along->x + l.z * along->z) / r;
              in = in < 0.0f ? -in : in;
              up = (now[k].y - sClashAxis) / (r * 0.42f);
              in = (in - 0.35f) * 2.2f; in = in < 0.0f ? 0.0f : in > 1.0f ? 1.0f : in;
              up = 1.0f - up * up;
              if (up > 0.0f) { e *= 1.0f - in * up; }
              clash_hue(0.72f * e + 0.5f * hue, &c1[k]);
              rim = (rim - 0.52f) / 0.48f; rim = rim < 0.0f ? 0.0f : rim > 1.0f ? 1.0f : rim;
              c1[k].w = 128.0f * shell * strong * (1.0f - rim * rim * (3.0f - 2.0f * rim)); }
        }
        clash_ring(was, now, c0, c1, IN, i == 0, 1);
    }
    /* the bands: over the top, down on the camera's side */
    { Vec4 up = { 0.0f, -1.0f, 0.0f, 0.0f };
      Vec3_Cross(&side, &up, along);
      Vec3_Normalize(&side, &side);
      if (side.x * n.x + side.y * n.y + side.z * n.z < 0.0f) { side.x = -side.x; side.y = -side.y; side.z = -side.z; } }
    clash_sort(pos, 1.5f);
    for (b = 0; b < 5; b++) { /* the one between them; two on either side that run away from it */
        f32 go = b == 0 ? 0.0f : (((age * 2 + (b & 2 ? 75 : 0)) % 150) / 150.0f), mid = b == 0 ? q : q + (b & 1 ? 1.0f : -1.0f) * (0.2f + 0.95f * go);
        f32 dark = b == 0 ? 0.74f : 0.3f * clash_sin(go * 3.1415927f), wide = b == 0 ? 0.25f : 0.13f + 0.1f * go;
        for (i = 0; i <= 26; i++) {
            f32 f = -0.75f + i * 0.09f, fade = i < 7 ? i / 7.0f : 1.0f, m = mid + 0.045f * clash_wave(f * 0.8f + b, age * 0.1f), w = wide * (1.0f + 0.22f * clash_wave(f * 1.3f + b * 2.0f, -age * 0.12f));
            for (k = 0; k < BAND; k++) {
                f32 e = m + over[k] * w, h = clash_cos(e) * r, u = clash_cos(f) * h, v = clash_sin(f) * h, edge;
                Vec4 l;
                now[k].x = pos->x + along->x * clash_sin(e) * r + side.x * v;
                now[k].y = pos->y + along->y * clash_sin(e) * r + side.y * v - u;
                now[k].z = pos->z + along->z * clash_sin(e) * r + side.z * v;
                now[k].w = 1.0f;
                Vec4_Sub(&l, &now[k], pos);
                edge = ((l.x * n.x + l.y * n.y + l.z * n.z) / r - last) * 3.5f; /* it goes over into the rim */
                c1[k].x = 62.0f; c1[k].y = 182.0f; c1[k].z = 255.0f;
                c1[k].w = 128.0f * soft[k] * dark * fade * strong * (edge < 0.0f ? 0.0f : edge > 1.0f ? 1.0f : edge);
            }
            clash_ring(was, now, c0, c1, BAND, i == 0, 0);
        }
    }
    /* where they collide: white, through all of it */
    if (d > r * 1.3f) {
        Vec4 white = { 255.0f, 255.0f, 255.0f, 0.0f }, near;
        f32 close = 1.0f - r * 1.02f / d;
        near.x = eye->x + (core.x - eye->x) * close; near.y = eye->y + (core.y - eye->y) * close; near.z = eye->z + (core.z - eye->z) * close; near.w = 1.0f;
        white.w = 112.0f * (1.0f + 0.05f * clash_sin(age * 0.21f));
        clash_sort(pos, 1.6f);
        sClashGround = near.y + (ground + r * 0.3f - core.y) * close; sClashFoot = r * 0.75f * close; /* (the same places, seen from the eye) */
        clash_soft_disc(&near, &n, r * 0.7f * close, 1.0e9f, &white, strong);
    }
    sClashSort = 1.0f;
    sClashGround = 1.0e9f;
    Vu0Cur_Pop();
}
/* Blue light around a beam, under this game's own: on an orange stage that alone turns purple at its edges. */
extern void Port_Bt2Beams(int key, float *v);
static f32 sClashRun; /* how much weaker the light is between the waves that run through it */
static void clash_ribbon(Vec4 *from, Vec4 *to, s32 age, f32 w, const Vec4 *light, const f32 *thick, f32 place) { /* place: all of it is drawn at once */
    static const f32 at[7] = { -1.0f, -0.62f, -0.3f, 0.0f, 0.3f, 0.62f, 1.0f };
    Vec4 was[7], now[7], c0[7], c1[7], way, *eye = V(&gBtlCamView->pos);
    f32 len;
    s32 i, k;
    Vec4_Sub(&way, to, from);
    way.w = 0.0f;
    len = Vec3_Length(&way);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    if (sClashLayer < 0.0f) { sClashSort = sClashLayer; } else if (place > 0.0f) { clash_sort(from, place); } else { sClashSort = 0.75f; }
    for (i = 0; i <= 28; i++) {
        f32 q = i / 28.0f, near, half, fade = i > 26 ? (28 - i) * 0.5f : 1.0f, open;
        Vec4 p, out, side;
        q *= q * q; /* finer at the hand */
        p.x = from->x + way.x * q; p.y = from->y + way.y * q; p.z = from->z + way.z * q; p.w = 1.0f;
        Vec4_Sub(&out, &p, eye);
        out.w = 0.0f;
        near = Vec3_Length(&out);
        half = w > near * 0.5f ? near * 0.5f : w;
        open = q * len / (w * 1.3f);
        if (open < 1.0f) { open *= open * (3.0f - 2.0f * open); half *= 0.4f + 0.6f * open; fade *= open; }
        if (near < 4.5f) { fade *= near < 1.5f ? 0.0f : (near - 1.5f) * 0.3333f; }
        Vec3_Cross(&side, &way, &out);
        Vec3_Normalize(&side, &side);
        for (k = 0; k < 7; k++) {
            f32 z = at[k] * half * (1.0f + 0.08f * clash_sin(q * 40.0f - age * 0.55f + k * 1.9f));
            now[k].x = p.x + side.x * z; now[k].y = p.y + side.y * z; now[k].z = p.z + side.z * z; now[k].w = 1.0f;
            c1[k].x = light->x; c1[k].y = light->y; c1[k].z = light->z; c1[k].w = thick[k] * fade * (sClashRun > 0.0f ? 1.0f - sClashRun * (0.5f + 0.5f * clash_sin(i * 0.8f - age * 0.32f)) : 1.0f);
        }
        for (k = 0; i > 0 && k < 6; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
            clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0);
        }
        for (k = 0; k < 7; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
/* Under that beam: its white goes over into soft blue and into the ground, from below the palm out to the picture's side. w as above. */
/* A beam's outline as the film paints it: torn, in tips that are swept back from the hand and run away from it. x: how far along, as
   it is seen, in 0.35 of the distance; key: the white and the blue around it, above and below, are torn differently */
static f32 sSwell[4]; /* how rough, how fast, the time, after how far it is open */
void Bt2Clash_Swell(f32 much, f32 fast, s32 age, f32 front) { sSwell[0] = much; sSwell[1] = fast; sSwell[2] = age; sSwell[3] = front; }
static f32 clash_tip(f32 q, f32 len, s32 key) { /* it grows slowly and ends at once: a tip that points away from the hand */
    f32 f = q / len + 4000.0f, h;
    s32 i = (s32)f;
    f -= i;
    h = 0.25f + 0.75f * clash_some(i, key);
    f = f < 0.74f ? f / 0.74f : (1.0f - f) / 0.26f;
    return h * f * f * (3.0f - 2.0f * f); /* (no corner) */
}
static f32 clash_torn(f32 x, s32 key) { /* around 1 */
    f32 q = x - sSwell[1] * sSwell[2] * (1.0f + 0.1f * (key & 1)), near = x < 0.0f ? 0.0f : x < 0.9f ? x / 0.9f : 1.0f;
    q += 0.3f * clash_sin(q * 1.1f + key * 2.0f) + 0.12f * clash_sin(q * 2.7f + key); /* no two are as long */
    return 1.0f + sSwell[0] * near * (0.9f * clash_tip(q, 1.13f, key) + 0.65f * clash_tip(q + 0.31f, 0.71f, key + 50) + 0.35f * clash_tip(q + 0.17f, 0.43f, key + 90) - 0.7f + 0.25f * clash_sin(q * 1.7f + key));
}
void Bt2Clash_Skirt(Vec4 *from, Vec4 *way, f32 d, f32 w, f32 up) { /* up: 0: the lower half; else the upper one, so much of it */
    enum { ROWS = 110, LAYERS = 3, COLS = 5 };
    /* from the outside in: deep blue, light blue, the white body; each is torn on its own and ends in nothing */
    static const Vec4 paint[LAYERS] = { { 25.0f, 95.0f, 245.0f, 84.0f }, { 95.0f, 185.0f, 255.0f, 108.0f }, { 255.0f, 255.0f, 255.0f, 127.0f } };
    static const f32 size[LAYERS] = { 1.0f, 0.88f, 0.76f }, part[COLS] = { 0.0f, 0.6f, 0.8f, 0.92f, 1.0f }, seen[COLS] = { 1.0f, 1.0f, 0.82f, 0.4f, 0.0f };
    float v[3] = { 0.22f, 0.15f, 1.0f }; /* as it is seen: how far down at the hand, how much more where it is open; how strong */
    float sweep[3] = { 2.2f, 0.75f, 0.0f }; /* how far its tips are drawn out along it; from where on */
    float rim[3] = { 1.0f, 1.0f, 0.14f }; /* how large the white is; how large the blue is; how long its corner at the palm is */
    Vec4 was[COLS], now[COLS], c0[COLS], c1[COLS], out, back, *eye = V(&gBtlCamView->pos);
    f32 along, across, most;
    s32 i, k, j;
    Port_Bt2Beams(1056, v);
    Port_Bt2Beams(1252, rim);
    Port_Bt2Beams(1253, sweep);
    if (up > 0.0f) { v[0] = 0.15f; v[1] = 0.2f; Port_Bt2Beams(1058, v); v[0] *= up; v[1] *= up; } /* (a face is above the hand) */
    Vec4_Sub(&out, from, eye);
    out.w = 0.0f;
    along = Vec3_Dot(&out, way) / d;
    across = 1.0f - along * along;
    across = across > 0.01f ? sqrtf(across) : 0.1f;
    back.x = (way->x - out.x / d * along) / across; back.y = (way->y - out.y / d * along) / across; back.z = (way->z - out.z / d * along) / across; /* along it, in the plane of the picture */
    most = 1.0f + 0.96f * along; /* up to there it is seen, and up to 1.4 there is a picture */
    most = most > 0.05f ? 0.96f * across / most : 9.0f;
    if (most > 1.4f) { most = 1.4f; }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_sort(from, 1.1f);
    sClashFront = 1;
    for (j = 0; j < LAYERS; j++)
    for (i = 0; i <= ROWS; i++) {
        f32 at = most * i / ROWS, s = at * d / (across - at * along), deep = d + s * along, reach, edge, fade = i > ROWS - 6 ? (ROWS - i) / 6.0f : 1.0f, open = s / (d * 0.09f);
        s32 key = (up > 0.0f ? 11 : 12) + 20 * j;
        Vec4 p, side;
        if (open > 1.0f) { open = 1.0f; }
        fade *= v[2] * (0.55f + 0.45f * open * open * (3.0f - 2.0f * open));
        if (i == 0) { fade = 0.0f; }
        p.x = from->x + way->x * s; p.y = from->y + way->y * s; p.z = from->z + way->z * s; p.w = 1.0f;
        Vec4_Sub(&out, &p, eye);
        out.w = 0.0f;
        Vec3_Cross(&side, way, &out);
        Vec3_Normalize(&side, &side);
        if ((side.y < 0.0f) != (up > 0.0f)) { side.x = -side.x; side.y = -side.y; side.z = -side.z; }
        { f32 q = at / sSwell[3], o = q < 1.0f ? 1.0f - q : 0.0f; /* it opens little by little, and less and less */
          reach = deep * (w / d + v[0] + v[1] * (1.0f - o * sqrtf(o) + (q > 1.0f ? 0.15f * (q - 1.0f) : 0.0f)));
          if (at < rim[2]) { o = 1.0f - at / rim[2]; reach *= sqrtf(1.0f - o * o * 0.9f); } } /* thick from the palm on, only its corner is round */
        edge = reach * size[j] * (j == 2 ? rim[0] : rim[1]) * clash_torn(at / 0.35f, key);
        if (j < 2 && at < 0.3f) { fade *= 0.2f + 2.67f * at; } /* (it comes out of the light at the palm) */
        for (k = 0; k < COLS; k++) {
            f32 z = edge * part[k], b = z - reach * size[j] * sweep[1]; /* (one measure for all of a layer, or it folds over itself) */
            b = b > 0.0f ? b * sweep[0] : 0.0f;
            now[k].x = p.x + side.x * z + back.x * b; now[k].y = p.y + side.y * z + back.y * b; now[k].z = p.z + side.z * z + back.z * b; now[k].w = 1.0f;
            c1[k] = paint[j];
            c1[k].w *= fade * seen[k];
        }
        for (k = 0; i > 0 && k < COLS - 1; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
            clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0);
        }
        for (k = 0; k < COLS; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
    sClashFront = 0;
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
void Bt2Clash_Halo(Vec4 *from, Vec4 *to, s32 age, f32 w, s32 near) { /* near: it comes past the camera; none of it may be before the white */
    static const Vec4 blue = { 70.0f, 152.0f, 255.0f, 0.0f };
    static const f32 thick[7] = { 0.0f, 44.0f, 92.0f, 105.0f, 92.0f, 44.0f, 0.0f };
    sClashRun = near ? 0.4f : 0.0f;
    clash_ribbon(from, to, age, w, &blue, thick, near ? 0.75f : 0.0f);
    sClashRun = 0.0f;
}
void Bt2Clash_Cover(Vec4 *from, Vec4 *to, s32 age, f32 w) { /* white, and nothing of who stands in the beam shows through */
    static const Vec4 white = { 248.0f, 252.0f, 255.0f, 0.0f };
    static const f32 thick[7] = { 0.0f, 78.0f, 128.0f, 128.0f, 128.0f, 78.0f, 0.0f };
    sClashFront = 1; /* the arm that reaches through the beam as well */
    clash_ribbon(from, to, age, w, &white, thick, 1.2f);
    sClashFront = 0;
}
/* The hands that hold a beam against another: a few thin rays that turn slowly. */
void Bt2Clash_Body(Vec4 *from, Vec4 *to, s32 age, f32 w) { /* a beam's white from afar, in one layer up into the dome (Bt2Clash_Layer) */
    static const Vec4 white = { 255.0f, 255.0f, 255.0f, 0.0f };
    static const f32 thick[7] = { 0.0f, 70.0f, 128.0f, 128.0f, 128.0f, 70.0f, 0.0f };
    f32 was = sClashLayer;
    sClashLayer *= 1.022f;
    clash_ribbon(from, to, age, w, &white, thick, 1.0f);
    sClashLayer = was;
}
void Bt2Clash_Rays(Vec4 *pos, s32 age, f32 len, f32 strong) {
    static const f32 at[5] = { 0.35f, 1.5f, 2.7f, 4.0f, 5.25f };
    Vec4 n, x, y, a, b, c, m, hot = { 215.0f, 238.0f, 255.0f, 0.0f }, cool = { 110.0f, 180.0f, 255.0f, 0.0f }, none = { 60.0f, 140.0f, 255.0f, 0.0f };
    s32 i;
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    m = *pos;
    m.x -= n.x * 7.0f; m.y -= n.y * 7.0f; m.z -= n.z * 7.0f; m.w = 1.0f; /* behind them */
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (i = 0; i < 5; i++) {
        f32 t = at[i] + 0.14f * clash_sin(age * 0.05f + i * 2.0f), glow = strong * (0.8f + 0.2f * clash_sin(age * 0.22f + i * 1.7f)), w = 0.02f + 0.005f * clash_sin(age * 0.15f + i);
        hot.w = 95.0f * glow;
        cool.w = 26.0f * glow;
        clash_at(&a, &m, &x, &y, t - w, len);
        clash_at(&b, &m, &x, &y, t, len);
        clash_at(&c, &m, &x, &y, t + w, len);
        clash_tri(&m, &a, &b, &hot, &none, &cool, 1);
        clash_tri(&m, &b, &c, &hot, &cool, &none, 1);
    }
    Vu0Cur_Pop();
}
/* The waves of a beam that breaks through: broad fronts of light that run from the hand along `way`, bright before and
   blue behind. */
void Bt2Clash_Across(Vec4 *pos, Vec4 *n, Vec4 *x, Vec4 *y) { /* n: from that place to the camera; x, y: across the picture (y is down) */
    Vec4_Sub(n, V(&gBtlCamView->pos), pos);
    n->w = 0.0f;
    Vec3_Normalize(n, n);
    clash_plane(n, x, y);
}
void Bt2Clash_OnScreen(Vec4 *pos, s32 *out) { /* where a place is in the picture, 1/16 pixels */
    EftNScr scr;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    Vu0Cur_ProjectPoint(&scr, pos);
    Vu0Cur_Pop();
    out[0] = scr.x; out[1] = scr.y;
}
/* Light on the ground under pos. */
void Bt2Clash_Ground(Vec4 *pos, f32 ground, f32 r) {
    Vec4 up = { 0.0f, -1.0f, 0.0f, 0.0f }, o = *pos, middle = { 215.0f, 238.0f, 255.0f, 112.0f }, blue = { 62.0f, 150.0f, 255.0f, 92.0f }, pale = { 32.0f, 104.0f, 255.0f, 40.0f }, none = { 32.0f, 104.0f, 255.0f, 0.0f };
    o.y = ground - 0.4f;
    o.w = 1.0f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_sort(pos, 0.62f); /* below all other light, and all of it at once */
    clash_disc(&o, &up, 0.0f, r * 0.85f, &middle, &middle, 1.0f, 0);
    clash_disc(&o, &up, r * 0.85f, r * 1.08f, &middle, &blue, 1.0f, 0);
    clash_disc(&o, &up, r * 1.08f, r * 1.5f, &blue, &pale, 1.0f, 0);
    clash_disc(&o, &up, r * 1.5f, r * 2.4f, &pale, &none, 1.0f, 0);
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
static f32 clash_jolt(s32 age) { /* every now and then one of them pushes, 0 to 1 and back */
    s32 k = age % 37;
    return k < 16 ? 0.5f - 0.5f * clash_cos(k * 0.3927f) : 0.0f; /* (it swells and sinks: a jump would flicker) */
}
void Bt2Clash_GroundGlow(Vec4 *pos, f32 ground, f32 r, f32 strong) { /* a beam lights the ground below it, softly */
    Vec4 up = { 0.0f, -1.0f, 0.0f, 0.0f }, o = *pos, middle = { 70.0f, 140.0f, 255.0f, 62.0f * strong }, pale = { 45.0f, 105.0f, 235.0f, 26.0f * strong }, none = { 25.0f, 70.0f, 200.0f, 0.0f };
    o.y = ground - 2.4f; /* (above the unevenness of the ground, which would cut pieces out of it) */
    o.w = 1.0f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_sort(&o, 0.58f);
    clash_disc(&o, &up, 0.0f, r * 0.45f, &middle, &pale, 1.0f, 1);
    clash_disc(&o, &up, r * 0.45f, r, &pale, &none, 1.0f, 1);
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
f32 Bt2Clash_Push(s32 age) { /* who is winning, -1 to 1 */
    return 0.62f * clash_sin(age * 0.05f) + 0.2f * clash_sin(age * 0.17f + 1.0f) + ((age / 37) & 1 ? 0.18f : -0.18f) * clash_jolt(age);
}
f32 Bt2Clash_Jolt(s32 age) { return clash_jolt(age); }
/* The light an orb throws on the hands, the body and the air around it: wide, weak, without an edge, and in front of all of them,
   so that nothing cuts it. */
void Bt2Clash_Spill(Vec4 *pos, s32 age, f32 r, f32 strong) {
    static const f32 at[9] = { 0.0f, 0.1f, 0.2f, 0.32f, 0.45f, 0.58f, 0.72f, 0.86f, 1.0f };
    Vec4 n, m = *pos, a = { 70.0f, 145.0f, 255.0f, 0.0f }, b = a;
    f32 d;
    s32 i;
    strong *= 1.0f + 0.07f * clash_sin(age * 0.35f);
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    m.x += n.x * d * 0.55f; m.y += n.y * d * 0.55f; m.z += n.z * d * 0.55f; m.w = 1.0f;
    r *= 0.45f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (i = 0; i < 8; i++) {
        f32 s = 1.0f - at[i], t = 1.0f - at[i + 1];
        a.w = 128.0f * strong * s * s * s;
        b.w = 128.0f * strong * t * t * t;
        clash_disc(&m, &n, r * at[i], r * at[i + 1], &a, &b, 1.0f, 1);
    }
    Vu0Cur_Pop();
}
void Bt2Clash_Round(Vec4 *pos) { /* what is drawn at pos next is round on the screen; NULL: as the view has it */
    extern f32 Port_WideFactor(void);
    extern void Bt2Clash_OnScreen(Vec4 *pos, s32 *out);
    Vec4 n, x, y, a, b;
    s32 o[4], p[4], q[4];
    f32 across, down;
    sClashRound = 1.0f;
    if (pos == NULL) { return; }
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    a = b = *pos;
    a.x += x.x; a.y += x.y; a.z += x.z;
    b.x += y.x; b.y += y.y; b.z += y.z;
    Bt2Clash_OnScreen(pos, o); Bt2Clash_OnScreen(&a, p); Bt2Clash_OnScreen(&b, q);
    across = (f32)(p[0] - o[0]); down = (f32)(q[1] - o[1]);
    across = across < 0.0f ? -across : across; down = down < 0.0f ? -down : down;
    if (across > 8.0f && down > 8.0f) { sClashRound = across * 1.1666667f * Port_WideFactor() / down; }
    if (sClashRound < 0.6f || sClashRound > 1.6f) { sClashRound = 1.0f; }
}
void Bt2Clash_Ball(Vec4 *pos, s32 age, f32 r) { /* a Kamehameha being charged */
    Vec4 white = { 235.0f, 245.0f, 255.0f, 128.0f }, blue = { 40.0f, 120.0f, 255.0f, 120.0f }, deep = { 10.0f, 60.0f, 255.0f, 80.0f }, none = { 0.0f, 30.0f, 255.0f, 0.0f }, n;
    f32 beat = 1.0f + 0.06f * clash_sin(age * 0.35f);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    r *= beat;
    clash_disc(pos, &n, 0.0f, r * 0.22f, &white, &white, 1.0f, 1);
    clash_disc(pos, &n, r * 0.22f, r * 0.42f, &white, &blue, 1.0f, 1);
    clash_disc(pos, &n, r * 0.42f, r * 0.6f, &blue, &none, 1.0f, 1);
    { Vec4 back = *pos; /* its wide glow shines from behind him: over him it bleached all of him */
      back.x -= n.x * r * 0.9f; back.y -= n.y * r * 0.9f; back.z -= n.z * r * 0.9f;
      clash_disc(&back, &n, 0.0f, r * 0.5f, &blue, &blue, 1.0f, 1);
      clash_disc(&back, &n, r * 0.5f, r * 0.8f, &blue, &deep, 1.0f, 1);
      clash_disc(&back, &n, r * 0.8f, r * 1.3f, &deep, &none, 1.0f, 1); }
    Vu0Cur_Pop();
}
/* The wave that streams out of a palm: soft light from `from` along `way`, len long, r0 to r1 half as wide. */
/* Where a Kamehameha leaves the palm, as BT2 shows it: a white burst with a ragged rim, soft streaks to all sides, the longest
   ones the way it is fired. `behind` the fighters all of it; before them only the glow. */
void Bt2Clash_Burst(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, s32 behind) {
    static const f32 at[5] = { 0.0f, 0.24f, 0.55f, 1.05f, 1.8f }, rag[5] = { 0.0f, 0.05f, 0.12f, 0.2f, 0.28f };
    static const Vec4 light[5] = { { 255.0f, 255.0f, 255.0f, 128.0f }, { 238.0f, 248.0f, 255.0f, 100.0f }, { 150.0f, 200.0f, 255.0f, 52.0f }, { 70.0f, 140.0f, 255.0f, 22.0f }, { 50.0f, 105.0f, 255.0f, 0.0f } };
    Vec4 n, x, y, o, was[5], now[5], c0[5], c1[5], a, b, m, e, hot, cool, none = { 70.0f, 130.0f, 255.0f, 0.0f };
    f32 lean, toX, toY, d, t = age * 0.22f;
    s32 i, k;
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    toX = way->x * x.x + way->y * x.y + way->z * x.z;
    toY = way->x * y.x + way->y * y.y + way->z * y.z;
    lean = sqrtf(toX * toX + toY * toY);
    if (lean > 0.01f) { toX /= lean; toY /= lean; }
    k = 0;
    { f32 on = behind ? -9.0f : d * 0.3f > 9.0f ? 9.0f : d * 0.3f; /* where it looks the same size */
      o.x = pos->x + n.x * on; o.y = pos->y + n.y * on; o.z = pos->z + n.z * on; o.w = 1.0f;
      r *= (d - on) / d; }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    if (behind) { clash_under(&o, &x, &y, age, r * 1.15f, strong * 0.3f, 0.0f); } /* so that it is blue over the brown ground as well */
    sClashSort = 1.0f;
    for (i = 0; i <= 72; i++) {
        f32 g = (i % 72) * 0.08726646f, along = 1.0f + 0.35f * lean * (clash_cos(g) * toX + clash_sin(g) * toY);
        for (k = 0; k < 5; k++) {
            clash_at(&now[k], &o, &x, &y, g, r * at[k] * along * (1.0f + rag[k] * clash_soft(g, t + k * 0.4f)));
            c1[k] = light[k];
            c1[k].w *= strong;
        }
        for (k = 0; i > 0 && k < 4; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 1);
            if (k > 0) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 1); }
        }
        for (k = 0; k < 5; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
    for (i = behind == 1 ? 0 : 36; i < 36; i++) { /* (2: Bt2Clash_Flare has them) */ /* the streaks: each comes up, grows and is gone, and then comes at another place */
        static const f32 on[4] = { 0.12f, 0.4f, 0.7f, 1.0f }, bright[4] = { 1.0f, 0.62f, 0.24f, 0.0f };
        s32 span = 26 + (i * 7) % 15, turn = (age + i * 11) / span;
        f32 u = (f32)((age + i * 11) % span) / span, up = clash_sin(u * 3.1415927f), g = (i + clash_some(turn, i)) * 0.17453293f, w, len;
        f32 to = clash_cos(g) * toX + clash_sin(g) * toY, low = clash_sin(g) * y.y;
        Vec4 m0, a0, b0, m1, a1, b1, h0, h1;
        low = low < -0.2f ? 1.0f : low > 0.6f ? 0.0f : (0.6f - low) * 1.25f; /* the ground would cut them off */
        up *= up;
        len = r * (1.3f + 1.2f * clash_some(turn, i + 50)) * (0.8f + 0.35f * u) * (1.0f + 0.7f * lean * (to > 0.0f ? to : 0.0f)) * (0.6f + 0.4f * low);
        w = 0.07f + 0.11f * clash_some(turn, i + 100);
        for (k = 0; k < 4; k++) {
            clash_at(&m1, &o, &x, &y, g, len * on[k]);
            clash_at(&a1, &o, &x, &y, g - w, len * on[k]);
            clash_at(&b1, &o, &x, &y, g + w, len * on[k]);
            h1.x = 170.0f - 80.0f * on[k]; h1.y = 212.0f - 60.0f * on[k]; h1.z = 255.0f;
            h1.w = strong * up * bright[k] * (34.0f + 38.0f * clash_some(turn, i + 150)) * (0.25f + 0.75f * low);
            cool = h1; cool.w = 0.0f;
            if (k > 0) {
                none = h0; none.w = 0.0f;
                clash_tri(&m0, &a0, &a1, &h0, &none, &cool, 1);
                clash_tri(&m0, &a1, &m1, &h0, &cool, &h1, 1);
                clash_tri(&m0, &b0, &b1, &h0, &none, &cool, 1);
                clash_tri(&m0, &b1, &m1, &h0, &cool, &h1, 1);
            }
            m0 = m1; a0 = a1; b0 = b1; h0 = h1;
        }
    }
    Vu0Cur_Pop();
}
/* The flare of BT2's own Kamehameha in this scene, made of its own pictures: a cross-shaped star and a fine one in the middle,
   and ragged fans, long shafts and loose needles that shoot out of it at uneven angles, each for a while. They come and go
   softly and one by one: all of it is messy, but nothing blinks. `behind` the fighters all of it; before them only shafts and
   needles, and little of the stars. long_: how far they reach; heart: how much of the stars. */
void Bt2Clash_Flare(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, f32 long_, f32 heart, s32 behind) { /* behind: 1 behind who fires, 0 a part of it before him, -1 all of it before him */
    enum { FANS = 7, SHAFTS = 11, NEEDLES = 12 };
    float how[3] = { 0.3f, 1.15f, 1.0f }, core[3] = { 0.8f, 0.7f, 0.8f }; /* fans, shafts, needles; cross, star: how strong, how large */
    Vec4 n, x, y, o, a;
    f32 d, on, toX, toY, lean;
    s32 i, all = behind < 0;
    if (all) { behind = 0; }
    if (!Bt2Clash_HasFlare() || strong <= 0.0f) { return; }
    Port_Bt2Beams(1215, how);
    Port_Bt2Beams(1216, core);
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    toX = way->x * x.x + way->y * x.y + way->z * x.z;
    toY = way->x * y.x + way->y * y.y + way->z * y.z;
    lean = sqrtf(toX * toX + toY * toY);
    if (lean > 0.01f) { toX /= lean; toY /= lean; }
    on = behind ? -9.0f : d * 0.3f > 9.0f ? 9.0f : d * 0.3f; /* where it looks the same size */
    o.x = pos->x + n.x * on; o.y = pos->y + n.y * on; o.z = pos->z + n.z * on; o.w = 1.0f;
    r *= (d - on) / d;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    sClashSort = 1.0f;
    {
        f32 part = behind || all ? heart : 0.5f * heart;
        for (i = heart > 0.0f ? 0 : 2; i < 2; i++) { /* the cross: two stars across each other, which sway */
            f32 g = 0.62f + i * 0.86f + 0.09f * clash_sin(age * 0.037f + i * 2.3f), big = r * (i ? 1.9f : 2.7f) * core[2] * (1.0f + 0.07f * clash_sin(age * 0.13f + i * 1.9f));
            a.x = i ? 112.0f : 78.0f; a.y = i ? 118.0f : 84.0f; a.z = 128.0f; a.w = (i ? 58.0f : 72.0f) * strong * core[0] * part;
            clash_pic(FL_CROSS, &o, &x, &y, g, -big * 1.35f, big * 1.35f, big, 0.03f, 0.97f, &a, &a, 1);
        }
        a.x = 104.0f; a.y = 112.0f; a.z = 128.0f; a.w = 92.0f * strong * core[1] * part;
        if (heart > 0.0f) clash_pic(FL_STAR, &o, &x, &y, age * 0.006f, -r * 3.1f * core[2], r * 3.1f * core[2], r * 3.1f * core[2], 0.03f, 0.97f, &a, &a, 1);
    }
    for (i = 0; i < FANS + SHAFTS + NEEDLES; i++) {
        s32 kind = i < FANS ? 0 : i < FANS + SHAFTS ? 1 : 2, k = kind == 0 ? i : kind == 1 ? i - FANS : i - FANS - SHAFTS, many = kind == 0 ? FANS : kind == 1 ? SHAFTS : NEEDLES;
        s32 span = kind == 0 ? 40 + (k * 13) % 23 : kind == 1 ? 34 + (k * 11) % 27 : 20 + (k * 7) % 13, turn = (age + i * 19) / span;
        f32 u = (f32)((age + i * 19) % span) / span, up = clash_sin(u * 3.1415927f), some = clash_some(turn, i + 50), thin = clash_some(turn, i + 100), warm = clash_some(turn, i + 150);
        f32 g = (k + 1.25f * clash_some(turn, i)) * 6.2831853f / many, low = clash_sin(g) * y.y, along = clash_cos(g) * toX + clash_sin(g) * toY, len, half, from = 0.0f;
        if (!behind && !all && kind == 0) { continue; }
        if (how[kind] <= 0.0f) { continue; }
        low = low < -0.2f ? 1.0f : low > 0.75f ? 0.25f : 1.0f - (low + 0.2f) * 0.79f; /* the ground would cut them off */
        up *= up;
        along = 1.0f + 0.35f * lean * (along > 0.0f ? along : 0.0f);
        a.x = 84.0f + 44.0f * warm; a.y = 80.0f + 46.0f * warm; a.z = 128.0f; /* violet to white, as BT2's */
        if (kind == 0) { /* its bright root lies in the middle */
            len = r * (1.7f + 1.9f * some) * along * long_ * (0.55f + 0.45f * low);
            half = len * (0.3f + 0.3f * thin);
            a.w = 88.0f * up * strong * how[0] * (all ? 0.25f : 1.0f) * (0.4f + 0.6f * low); /* (all: more of it would hide a face) */
            clash_ray(FL_FAN, &o, &x, &y, g, -len * 0.1f, len, half, 0.02f, 0.97f, &a);
        } else if (kind == 1) {
            len = r * (2.2f + 4.2f * some * some) * along * long_ * (0.85f + 0.3f * u) * (0.55f + 0.45f * low);
            half = r * (0.1f + 0.24f * thin * thin);
            a.w = (64.0f + 52.0f * warm) * up * strong * how[1] * (0.4f + 0.6f * low) * (all ? 0.35f : 1.0f); /* (all: the beam leads there, not its rays) */
            clash_ray(FL_TAPER, &o, &x, &y, g, 0.0f, len, half, 0.97f, 0.03f, &a);
        } else { /* these fly */
            from = r * (1.0f + 0.7f * some + (1.5f + 1.3f * thin) * u) * long_ * (0.55f + 0.45f * low);
            len = r * (0.45f + 0.95f * some) * (0.6f + 0.8f * u);
            half = r * (0.05f + 0.06f * thin);
            a.x = 118.0f; a.y = 118.0f; a.w = 120.0f * up * strong * how[2] * (0.3f + 0.7f * low);
            clash_pic(FL_NEEDLE, &o, &x, &y, g, from, from + len, half, 0.03f, 0.97f, &a, &a, 1);
        }
    }
    Vu0Cur_Pop();
}
/* The light of a beam on whoever throws it, and on nothing else: strong at `at` and gone at r, white inside and violet further out.
   Called as soon as the fighters are drawn and before their outlines (btl_obj.c): until then every one of them has its number in
   the picture's alpha, and the stage and the sky have 255 there, which the GS can test. The lines stay dark that way, too. */
void Bt2Clash_BodyLight(Vec4 *at, f32 r, f32 strong) {
    enum { N = 10 };
    static u64 place[N + 1][N + 1], light[N + 1][N + 1];
    Vec4 n, x, y;
    u64 *p, *tag;
    s32 i, k, m;
    Vec4_Sub(&n, V(&gBtlCamView->pos), at);
    n.w = 0.0f;
    if (strong <= 0.0f || Vec3_Length(&n) < 1.0f) { return; }
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (i = 0; i <= N; i++) {
        for (k = 0; k <= N; k++) {
            f32 a = i * 2.0f / N - 1.0f, b = k * 2.0f / N - 1.0f, q = sqrtf(a * a + b * b), w = q < 1.0f ? (1.0f - q) * (1.0f - q) : 0.0f;
            EftNScr scr;
            Vec4 c;
            s32 sx, sy, alpha = (s32)(128.0f * strong * w);
            c.x = at->x + (x.x * a + y.x * b) * r; c.y = at->y + (x.y * a + y.y * b) * r; c.z = at->z + (x.z * a + y.z * b) * r; c.w = 1.0f;
            Vu0Cur_ProjectPoint(&scr, &c);
            sx = (s32)scr.x; sy = (s32)scr.y;
            sx = sx < 0 ? 0 : sx > 0xFFFF ? 0xFFFF : sx; sy = sy < 0 ? 0 : sy > 0xFFFF ? 0xFFFF : sy;
            place[i][k] = (u64)sx | ((u64)sy << 16) | ((u64)0xFFFFFF << 32);
            q = q > 0.7f ? 1.0f : q / 0.7f;
            light[i][k] = (u64)(s32)(248.0f - 92.0f * q) | ((u64)(s32)(252.0f - 104.0f * q) << 8) | ((u64)0xFF << 16) | ((u64)(alpha > 255 ? 255 : alpha) << 24) | 0x3F80000000000000ULL;
        }
    }
    Vu0Cur_Pop();
    Gfx_AddDefaultEnv();
    Dma_AddZbuf(GFX_ZBP, 1);
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFF000000); /* the numbers stay for the outlines */
    Dma_AddColClamp(1);
    p = Dma_BeginDirect();
    p[0] = GIF_TAG(4, 0, 1); p[1] = 0xE;
    p[2] = 0x48; p[3] = 0x42;    /* ALPHA_1: light */
    p[4] = 0x34000; p[5] = 0x47; /* TEST_1: at any depth, where the alpha that is there is below 128 */
    p[6] = 0; p[7] = 0x4A;       /* FBA_1 */
    p[8] = 0x4B; p[9] = 0x00;    /* PRIM: triangles, shaded, blended */
    tag = p + 10;
    p += 12;
    for (i = 0; i < N; i++) {
        for (k = 0; k < N; k++) {
            for (m = 0; m < 6; m++) {
                static const u8 kI[6] = { 0, 1, 1, 0, 1, 0 }, kK[6] = { 0, 0, 1, 0, 1, 1 };
                *p++ = light[i + kI[m]][k + kK[m]];
                *p++ = place[i + kI[m]][k + kK[m]];
            }
        }
    }
    tag[0] = GIF_TAG_EX(N * N * 6, 1, GIF_FLG_REGLIST, 2);
    tag[1] = 0x51; /* RGBAQ, XYZ2 */
    Dma_EndDirect(p);
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0);
    Dma_AddZbuf(GFX_ZBP, 0);
    Gfx_AddDefaultEnv();
}
/* The white-hot middle of a ball that is being charged, as BT2 has it: a soft white light with a violet edge, and a fine star. */
void Bt2Clash_Core(Vec4 *pos, s32 age, f32 r, f32 strong) {
    Vec4 n, x, y, a = { 128.0f, 128.0f, 128.0f, 0.0f }, b = { 92.0f, 80.0f, 128.0f, 0.0f };
    f32 beat = 1.0f + 0.05f * clash_sin(age * 0.35f);
    if (!Bt2Clash_HasFlare() || strong <= 0.0f) { return; }
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    r *= beat;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    sClashSort = 1.0f;
    b.w = 84.0f * strong;
    clash_pic(FL_SOFT, pos, &x, &y, 0.0f, -r * 2.1f, r * 2.1f, r * 2.1f, 0.03f, 0.97f, &b, &b, 1);
    a.w = 128.0f * strong;
    clash_pic(FL_SOFT, pos, &x, &y, 0.0f, -r, r, r, 0.03f, 0.97f, &a, &a, 0); /* covers, so that it is white over anything */
    clash_pic(FL_SOFT, pos, &x, &y, 0.0f, -r * 0.8f, r * 0.8f, r * 0.8f, 0.03f, 0.97f, &a, &a, 1);
    a.w = 90.0f * strong;
    clash_pic(FL_STAR, pos, &x, &y, age * 0.011f, -r * 1.9f, r * 1.9f, r * 1.9f, 0.03f, 0.97f, &a, &a, 1);
    Vu0Cur_Pop();
}
/* A low, wide haze of that light behind him. */
void Bt2Clash_Haze(Vec4 *at, f32 wide, f32 high, Vec4 *color, f32 strong) {
    Vec4 n, x, y, a = *color;
    if (!Bt2Clash_HasFlare() || strong <= 0.0f) { return; }
    Vec4_Sub(&n, V(&gBtlCamView->pos), at);
    n.w = 0.0f;
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    a.w = 128.0f * strong;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    clash_pic(FL_SOFT, at, &x, &y, 0.0f, -wide, wide, high, 0.03f, 0.97f, &a, &a, 1);
    Vu0Cur_Pop();
}
/* The bright heart of that burst, before the fighters: what they hold into the beam is lost in the light. It fades out without a
   rim, slowly along the beam and quickly towards their faces. It lies `along` the beam and `low` below the palm, in radii. */
void Bt2Clash_Veil(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, f32 along, f32 low, f32 high) { /* high: how far up, for as far down */
    static const f32 at[10] = { 0.0f, 0.3f, 0.5f, 0.68f, 0.86f, 1.04f, 1.24f, 1.46f, 1.7f, 2.0f }, thick[10] = { 128.0f, 128.0f, 121.0f, 104.0f, 80.0f, 56.0f, 34.0f, 17.0f, 6.0f, 0.0f };
    Vec4 n, x, y, o, was[10], now[10], c0[10], c1[10];
    f32 toX, toY, d, on;
    s32 i, k;
    Vec4_Sub(&n, V(&gBtlCamView->pos), pos);
    n.w = 0.0f;
    d = Vec3_Length(&n);
    Vec3_Normalize(&n, &n);
    clash_plane(&n, &x, &y);
    toX = (way->x * x.x + way->y * x.y + way->z * x.z) * r * along;
    toY = (way->x * y.x + way->y * y.y + way->z * y.z) * r * along + y.y * r * low;
    on = d * 0.35f > 9.0f ? 9.0f : d * 0.35f;
    o.x = pos->x + x.x * toX + y.x * toY; o.y = pos->y + x.y * toX + y.y * toY; o.z = pos->z + x.z * toX + y.z * toY; o.w = 1.0f;
    Vec4_Sub(&n, V(&gBtlCamView->pos), &o);
    o.x += n.x * on / d; o.y += n.y * on / d; o.z += n.z * on / d;
    r *= (d - on) / d;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    sClashFront = 1;
    for (i = 0; i <= 48; i++) {
        f32 g = (i % 48) * 0.13089969f, side = clash_cos(g), down = clash_sin(g), wave = clash_soft(g, age * 0.16f);
        if (along > 0.0f) {
            side *= side * toX > 0.0f ? 1.5f : 0.58f;
            down *= down * y.y > 0.0f ? 1.1f : high;
        }
        for (k = 0; k < 10; k++) {
            f32 far = r * at[k] * (1.0f + 0.05f * at[k] * wave), pale = at[k] < 0.5f ? 0.0f : (at[k] - 0.5f) / 1.5f;
            now[k].x = o.x + (x.x * side + y.x * down) * far; now[k].y = o.y + (x.y * side + y.y * down) * far; now[k].z = o.z + (x.z * side + y.z * down) * far; now[k].w = 1.0f;
            c1[k].x = 255.0f - 130.0f * pale; c1[k].y = 255.0f - 65.0f * pale; c1[k].z = 255.0f; c1[k].w = thick[k] * strong;
        }
        for (k = 0; i > 0 && k < 9; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 0);
            if (k > 0) { clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 0); }
        }
        for (k = 0; k < 10; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
    sClashFront = 0;
    Vu0Cur_Pop();
}
void Bt2Clash_Stream(Vec4 *from, Vec4 *way, s32 age, f32 len, f32 r0, f32 r1) {
    static const f32 at[7] = { -1.7f, -0.85f, -0.4f, 0.0f, 0.4f, 0.85f, 1.7f };
    Vec4 col[7] = { { 20.0f, 50.0f, 255.0f, 0.0f }, { 50.0f, 120.0f, 255.0f, 60.0f }, { 170.0f, 215.0f, 255.0f, 105.0f }, { 255.0f, 255.0f, 255.0f, 128.0f }, { 170.0f, 215.0f, 255.0f, 105.0f }, { 50.0f, 120.0f, 255.0f, 60.0f }, { 20.0f, 50.0f, 255.0f, 0.0f } };
    Vec4 was[7], now[7], c0[7], c1[7];
    s32 i, k;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    if (sClashLayer < 0.0f) { sClashSort = sClashLayer * 1.045f; }
    for (i = 0; i <= 20; i++) {
        f32 q = i / 20.0f, w = r0 + (r1 - r0) * q, fade = q < 0.1f ? q * 10.0f : q < 0.6f ? 1.0f : (1.0f - q) * 2.5f;
        Vec4 p, out, side;
        if (q < 0.15f) { w *= 0.45f + q * 3.67f; } /* it opens at the palm */
        p.x = from->x + way->x * len * q; p.y = from->y + way->y * len * q; p.z = from->z + way->z * len * q; p.w = 1.0f;
        Vec4_Sub(&out, &p, V(&gBtlCamView->pos));
        out.w = 0.0f;
        Vec3_Cross(&side, way, &out);
        Vec3_Normalize(&side, &side);
        for (k = 0; k < 7; k++) {
            f32 z = at[k] * w * (1.0f + 0.1f * clash_sin(q * 14.0f - age * 0.55f + k * 2.1f) + 0.06f * clash_sin(q * 31.0f - age * 0.8f + k));
            now[k].x = p.x + side.x * z; now[k].y = p.y + side.y * z; now[k].z = p.z + side.z * z; now[k].w = 1.0f;
            c1[k] = col[k];
            c1[k].w *= fade;
        }
        for (k = 0; i > 0 && k < 6; k++) {
            clash_tri(&was[k], &was[k + 1], &now[k + 1], &c0[k], &c0[k + 1], &c1[k + 1], 1);
            clash_tri(&was[k], &now[k + 1], &now[k], &c0[k], &c1[k + 1], &c1[k], 1);
        }
        for (k = 0; k < 7; k++) { was[k] = now[k]; c0[k] = c1[k]; }
    }
    sClashSort = 1.0f;
    Vu0Cur_Pop();
}
void Bt2Clash_Draw(Vec4 *pos, s32 age, f32 core, f32 disc, f32 ribbons, f32 radius) { /* core, disc, ribbons: how strong */
    Vec4 white = { 255.0f, 255.0f, 255.0f, 128.0f }, cool = { 200.0f, 230.0f, 255.0f, 110.0f }, blue = { 60.0f, 130.0f, 255.0f, 0.0f };
    Vec4 pale = { 215.0f, 215.0f, 215.0f, 44.0f }, rim = { 240.0f, 240.0f, 240.0f, 60.0f }, n, cam, x, y;
    s32 i, k;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    cam = *V(&gBtlCamView->pos);
    if (disc > 0.0f) {
        n.x = clash_sin(age * 0.21f);
        n.y = 0.45f * clash_cos(age * 0.13f);
        n.z = clash_cos(age * 0.21f);
        n.w = 0.0f;
        Vec3_Normalize(&n, &n);
        pale.w *= disc;
        rim.w *= disc;
        clash_disc(pos, &n, 0.0f, radius, &pale, &rim, 0.6f, 0);
    }
    if (ribbons > 0.0f) {
        for (i = 0; i < 11; i++) {
            f32 r = radius * (0.5f + 0.07f * ((i * 7) % 11)), a0 = i * 2.4f + age * (i & 1 ? 0.085f : -0.07f), dir = i & 1 ? -1.0f : 1.0f;
            Vec4 was[5];
            n.x = clash_sin(i * 2.1f) * 0.75f;
            n.y = 0.9f;
            n.z = clash_cos(i * 3.7f) * 0.75f;
            n.w = 0.0f;
            Vec3_Normalize(&n, &n);
            clash_plane(&n, &x, &y);
            for (k = 0; k <= 20; k++) { /* head to tail */
                Vec4 p, q, side, out, now[5], edge = { 20.0f, 70.0f, 255.0f, 0.0f }, mid = { 70.0f, 140.0f, 255.0f, 0.0f }, wasEdge, wasMid;
                f32 t = k / 20.0f, fade = (t < 0.1f ? t * 10.0f : (1.0f - t) / 0.9f) * ribbons, w = radius * 0.016f * (1.0f - 0.7f * t);
                f32 t1 = (k - 1) / 20.0f, fade1 = (t1 < 0.1f ? t1 * 10.0f : (1.0f - t1) / 0.9f) * ribbons;
                clash_at(&p, pos, &x, &y, a0 + dir * t * 2.6f, r);
                clash_at(&q, pos, &x, &y, a0 + dir * (t * 2.6f + 0.02f), r);
                Vec4_Sub(&side, &q, &p);
                Vec4_Sub(&out, &p, &cam);
                Vec3_Cross(&side, &side, &out);
                Vec3_Normalize(&side, &side);
                now[0].x = p.x - side.x * w * 1.6f; now[0].y = p.y - side.y * w * 1.6f; now[0].z = p.z - side.z * w * 1.6f; now[0].w = 1.0f;
                now[1] = p;
                now[2].x = p.x + side.x * w * 1.6f; now[2].y = p.y + side.y * w * 1.6f; now[2].z = p.z + side.z * w * 1.6f; now[2].w = 1.0f;
                wasEdge = edge;
                wasMid = mid;
                mid.w = 100.0f * fade;
                wasMid.w = 100.0f * fade1;
                if (k > 0) {
                    clash_tri(&was[0], &was[1], &now[1], &wasEdge, &wasMid, &mid, 1);
                    clash_tri(&was[0], &now[1], &now[0], &wasEdge, &mid, &edge, 1);
                    clash_tri(&was[2], &was[1], &now[1], &wasEdge, &wasMid, &mid, 1);
                    clash_tri(&was[2], &now[1], &now[2], &wasEdge, &mid, &edge, 1);
                }
                was[0] = now[0]; was[1] = now[1]; was[2] = now[2];
            }
        }
    }
    if (core > 0.0f) {
        f32 beat = 1.0f + 0.03f * clash_sin(age * 0.21f);
        Vec4_Sub(&n, &cam, pos);
        Vec3_Normalize(&n, &n);
        clash_disc(pos, &n, 0.0f, radius * 0.24f * core * beat, &white, &white, 1.0f, 1);
        clash_disc(pos, &n, radius * 0.24f * core * beat, radius * 0.40f * core * beat, &white, &cool, 0.8f, 1);
        clash_disc(pos, &n, radius * 0.40f * core * beat, radius * 0.72f * core * beat, &cool, &blue, 0.8f, 1);
    }
    Vu0Cur_Pop();
}
#endif
