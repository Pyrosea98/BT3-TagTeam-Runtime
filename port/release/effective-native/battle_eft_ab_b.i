# 1 "/src/src/battle/eft_ab_b.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/src/src/battle/eft_ab_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_ab_b.c" 2
# 1 "include/battle/eft_ab.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_ab.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/eft_ab.h" 2
# 22 "include/battle/eft_ab.h"
typedef struct EftAbVec {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftAbVec;


typedef struct EftAbTask {
               u8 flags;
               u8 step;
               u8 unk2[0x26];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftAbTask;


typedef struct EftAbTexEntry {
               u64 tex0;
               u64 unk8;
} EftAbTexEntry;


typedef struct EftAbTex {
                EftAbTexEntry entry[16];
                s32 count;
                u32 ready;
} EftAbTex;





typedef struct EftOrbTailParam {
               f32 speedBase[3];
               f32 speedRange[3];
               f32 sizeBase[3];
               f32 sizeRange[3];
               f32 turn;
               f32 lifeBase;
               f32 lifeRange;
               f32 headOffset;
               f32 fadeInBase;
               f32 fadeInRange;
               f32 fadeOutBase;
               f32 fadeOutRange;
               f32 tailFade;
               f32 nodeLen;
               f32 stiffness;
               f32 burstSize[3];
               f32 burstRate[3];
               u8 nodesBase;
               u8 nodesRange;
               u8 streakPeriod;
               u8 streakCount;
               u8 texCols;
               u8 texRows;
               u8 unk7A;
               u8 otZ;
} EftOrbTailParam;


typedef struct EftOrbTailColor {
               EftAbVec color[7];
               f32 alphaA;
               f32 alphaC;
               f32 alphaTurn;
} EftOrbTailColor;


typedef struct EftOrbTailArg {
               EftOrbTailParam * __ptr32 __uptr param;
               EftOrbTailColor * __ptr32 __uptr color;
               EftAbVec unk10;
               u8 kind;
               u8 objId;
} EftOrbTailArg;


typedef struct EftOrbTailNode {
               Mtx44 mtx;
               EftAbVec pos;
               f32 len;
               f32 pitch;
               f32 yaw;
               s32 used;
               struct EftOrbTailNode * __ptr32 __uptr next;
               struct EftOrbTailNode * __ptr32 __uptr prev;
               s32 unk68[2];
} EftOrbTailNode;
# 118 "include/battle/eft_ab.h"
typedef struct EftOrbTailStreak {
               EftAbVec color;
               EftAbVec pos;
               EftAbVec local;
               EftAbVec dir;
               f32 speed;
               f32 speedStepA;
               f32 speedStepB;
               f32 roll;
               f32 size;
               f32 sizeStepA;
               f32 sizeStepB;
               f32 alpha;
               f32 alphaStepA;
               f32 alphaStepB;
               f32 age;
               f32 life;
               f32 dist;
               f32 fadeIn;
               f32 fadeOut;
               f32 fadeInLen;
               f32 fadeOutLen;
               f32 frame;
               s32 flags;
               struct EftOrbTailStreak * __ptr32 __uptr next;
               struct EftOrbTailStreak * __ptr32 __uptr prev;
               EftOrbTailNode * __ptr32 __uptr node;
               s32 unk98[2];
} EftOrbTailStreak;
# 161 "include/battle/eft_ab.h"
typedef struct EftOrbTail {
                EftAbTex * __ptr32 __uptr tex;
                s32 unk4;
                EftAbTexEntry image;
                EftAbTexEntry palette;
                s32 unk28[2];
                EftOrbTailArg arg;
                EftAbVec pos;
                EftAbVec prevPos;
                EftAbVec dir;
                f32 growLen;
                f32 grown;
                f32 growStep;
                f32 grow;
                f32 scale;
                f32 chainLen;
                f32 frame;
                f32 texFrames;
                f32 uv[16][4];

                u8 nodeCount;
                u8 nodeMax;
                u8 texIdx;
                u8 unk1B3;
                s32 flags;
                EftOrbTailNode * __ptr32 __uptr nodeHead;
                EftOrbTailNode * __ptr32 __uptr nodeTail;
                EftOrbTailStreak * __ptr32 __uptr streakHead;
                EftOrbTailStreak * __ptr32 __uptr streakTail;
                void * __ptr32 __uptr burst[3];
                s32 unk1D4[3];
} EftOrbTail;





typedef struct EftOrbTailMgr {
                 EftOrbTailParam * __ptr32 __uptr param;
                 EftOrbTailColor * __ptr32 __uptr color;
                 EftAbTex tex;
                 EftAbTex burstTex[3];
                 s32 * __ptr32 __uptr burstImage[3];
                 s32 * __ptr32 __uptr burstPalette[7];
                 EftOrbTailNode node[128];
                 EftOrbTailStreak streak[200];
                 u32 nodeNext;
                 u32 streakNext;
                 void * __ptr32 __uptr list;
                 s32 unkB95C;
} EftOrbTailMgr;

typedef struct EftOrbTailRef {
    EftOrbTailMgr * __ptr32 __uptr mgr;
} EftOrbTailRef;

extern EftOrbTailRef * __ptr32 __uptr gEftOrbTail;
extern void * __ptr32 __uptr gEftOrbTailClass[6];

void EftOrbTailMgr_Update(void);
void EftOrbTailMgr_Reset(void);
void EftOrbTailMgr_Term(void);
void EftOrbTail_Init(EftAbTask *task, EftOrbTailArg *arg);
void EftOrbTail_Update(EftAbTask *task);
void EftOrbTail_PostUpdate(void);
void EftOrbTail_Draw(EftAbTask *task);
void EftOrbTail_Reset(EftAbTask *task);
void EftOrbTail_Term(EftAbTask *task);
void EftOrbTail_AddNode(EftOrbTail *w);
void EftOrbTail_SetNodePos(EftOrbTailNode *node, EftOrbTail *w, EftAbVec pos);
void EftOrbTail_UpdateNodes(EftOrbTail *w);
EftOrbTailNode *EftOrbTail_AllocNode(void);
void EftOrbTail_AddStreak(EftOrbTail *w);
void EftOrbTail_InitStreak(EftOrbTailStreak *p, EftOrbTail *w);
void EftOrbTail_UpdateStreaks(EftOrbTail *w);
void EftOrbTail_DrawStreaks(EftOrbTail *w);
EftOrbTailStreak *EftOrbTail_AllocStreak(void);
void EftOrbTail_StartBurst(EftOrbTail *w);
void EftOrbTail_PollBurst(EftOrbTail *w);
void EftOrbTail_StopBurst(EftOrbTail *w);
void EftOrbTail_InitFrames(EftOrbTail *w);
void EftOrbTail_SetTex(EftOrbTail *w, EftAbTex *tex, s32 image, s32 palette);
void EftOrbTail_UpdateTex(EftOrbTail *w);
EftAbTask *EftOrbTail_Create(s32 objId, s32 kind);
s32 EftOrbTail_Burst(EftAbTask *task);
s32 EftOrbTail_End(EftAbTask *task);
s32 EftOrbTail_Kill(EftAbTask *task);
void EftOrbTail_SetPos(EftAbTask *task, EftAbVec pos);
s32 EftOrbTail_IsActive(EftAbTask *task);
s32 EftOrbTail_Stub0(void);
s32 EftOrbTail_Stub1(void);
s32 EftOrbTail_Stub2(void);
void EftOrbTail_Stub3(void);
void EftOrbTail_Stub4(void);




typedef struct EftAbPartDef {
              u8 unk0;
              u8 count;
} EftAbPartDef;

typedef struct EftAbPart {
              EftAbPartDef * __ptr32 __uptr def;
              s32 unk4[3];
} EftAbPart;

typedef struct EftAbSet {
                u32 * __ptr32 __uptr mask;
                s32 unk4[2];
                EftAbPart part[0x13];
                u8 unk13C[0x320 - 0x13C];
} EftAbSet;


typedef struct EftTransformArg {
              s32 objId;
              s32 kind;
} EftTransformArg;
# 297 "include/battle/eft_ab.h"
typedef struct EftTransform {
                EftAbVec pos;
                EftAbVec dir;
                EftTransformArg arg;
                EftAbSet * __ptr32 __uptr set;
                u8 state[0x2D4];
                u8 nodes[0x250];
                s32 flags;
                f32 scale;
                s32 groups;
                f32 endTimer;
                f32 endFrames;
                f32 timer;
                f32 delay;
                s32 unk56C;
} EftTransform;




typedef struct EftTransformMgr {
                 EftAbSet set[8];
                 EftAbTask * __ptr32 __uptr task;
                 s32 busy;
} EftTransformMgr;

extern EftTransformMgr * __ptr32 __uptr gEftTransform;
extern void * __ptr32 __uptr gEftTransformList;
extern void * __ptr32 __uptr gEftTransformClass[6];

void EftTransform_SpawnParts(s32 objId, EftAbTask *task, EftAbSet *set);
EftAbSet *EftTransform_GetSet(s32 kind);
s32 EftTransform_HasStartGroup(s32 kind);
void EftTransform_UpdateNodes(EftAbTask *task, s32 kind);
void EftTransform_OnFlash(EftAbTask *task, s32 kind);
void EftTransform_Init(EftAbTask *task, EftTransformArg *req);
void EftTransform_Term(EftAbTask *task);
void EftTransform_Update(EftAbTask *task);
void EftTransform_Reset(EftAbTask *task);
void EftTransform_PostUpdate(EftAbTask *task);
void EftTransform_Draw(EftAbTask *task);
void EftTransformMgr_Init(EftAbTask *task);
void EftTransformMgr_Term(void);
void EftTransformMgr_Update(void);
s32 EftTransform_Start(EftTransformArg *req);
s32 EftTransform_Flash(void);
s32 EftTransform_End(void);




typedef union EftRbnVec {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftRbnVec;


typedef struct EftRbnPrm {
               s32 flags;
               u8 blend;
               u8 kind;
               u8 unk6[2];
               f32 fadeIn;
               f32 fadeOut;
               f32 animTime;
               f32 unk14;
               f32 width[3];
               f32 widthLo[3];
               f32 widthHi[3];
               f32 widthTime[3];
               f32 alpha[3];
               f32 scroll[3];
} EftRbnPrm;


typedef struct EftRbnAnim {
               EftRbnVec color[3];
               EftRbnVec unk30[3];
               f32 pulseR[3][2];
               f32 pulseG[3][2];
               f32 pulseB[3][2];
               f32 pulseTime[3];
} EftRbnAnim;


typedef struct EftRbnArg {
               EftRbnVec pos;
               EftRbnVec dir;
               s32 type;
               s32 chr;
               s32 texBase;
               f32 life;
               f32 size;
               EftAbTex * __ptr32 __uptr tex;
               EftRbnPrm * __ptr32 __uptr prm;
               EftRbnAnim * __ptr32 __uptr anim;
} EftRbnArg;


typedef struct EftRbnCur {
               EftRbnVec color;
               f32 pulse[3];
               f32 pulseAmp[3];
               f32 pulseTime;
               f32 width;
               f32 widthBase;
               f32 widthAmp;
               f32 widthTime;
               f32 alpha;
               f32 scroll;
               s32 unk44[3];
} EftRbnCur;


typedef struct EftRbnNode {
               s32 flags;
               u8 tex;
               u8 unk5[0xB];
               EftRbnVec pos;
               EftRbnVec color;
               EftRbnVec color2;
               struct EftRbnNode * __ptr32 __uptr next;
               struct EftRbnNode * __ptr32 __uptr prev;
               s32 unk48[2];
} EftRbnNode;




typedef struct EftRbn {
                EftRbnNode * __ptr32 __uptr head;
                EftRbnNode * __ptr32 __uptr tail;
                s32 unk8[2];
                EftRbnArg arg;
                EftRbnCur cur;
                EftRbnVec end;
                EftRbnVec color;
                EftRbnVec color2;
                s32 flags;
                s32 unkD4[2];
                s32 maxNodes;
                s32 unkE0;
                s32 numNodes;
                f32 unkE8[4];
                f32 animFrame;
                f32 animTime;
                f32 animSplit;
                f32 width;
                f32 unk108[3];
                f32 fadeOutFrame;
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 alpha;
                f32 scroll;
                f32 scrollPos;
                s32 numTex;
                EftAbTexEntry frame[4][2];
                u64 tex0[6];
} EftRbn;


typedef struct EftRbnMgr {
              EftRbnNode * __ptr32 __uptr nodes;
              s32 next;
} EftRbnMgr;

extern EftRbnMgr * __ptr32 __uptr gEftRibbonMgr;

EftRbnNode *EftRibbon_AllocNode(EftRbn *w);
void EftRibbon_FreeNodes(EftRbn *w);
void EftRibbon_SetTexPair(EftRbn *w, s32 slot, EftAbTexEntry *tex, s32 image, s32 palette);
void EftRibbon_UpdateTex(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_LoadKey(EftRbnCur *cur, EftRbnArg *arg, s32 key);
void EftRibbon_UpdateKeys(EftRbn *w);
s32 EftRibbon_AddNode(EftRbn *w, EftRbnVec *pos);
void EftRibbon_InitNodes(EftRbn *w, EftRbnArg *arg);
void EftRibbon_PlaceStrip(EftRbnPrm *prm, EftRbn *w, EftRbnVec *start);
void EftRibbon_PlaceTrail1(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_PlaceTrail2(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_DrawStrip(EftRbn *w, EftRbnArg *arg, EftRbnPrm *prm);
# 3 "/src/src/battle/eft_ab_b.c" 2
# 24 "/src/src/battle/eft_ab_b.c"
extern void *memset(void *dst, s32 c, u32 n);

extern void Vec4_Set(EftAbVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Normalize(EftAbVec *dst, EftAbVec *src);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern void *BtlTask_CreateChildList(EftAbTask *task, s32 count, s32 workSize);
extern EftAbTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftAbTask *task);

extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_GetPartnerObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftAbVec *out);
extern void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
extern s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask);
extern s32 BtlCharApi_ObjGetAttrKind(s32 objId, u64 mask);
extern void BtlCharApi_ObjSetMaskBit3(s32 objId);
extern void BtlCharApi_ObjClearMaskBit3(s32 objId);

extern void EftEmit_LoadSet(void *arg, EftAbSet *set, s32 a2, s32 *pack, s32 a4, s32 id);
extern void EftEmit_FreeSet(EftAbSet *set);
extern void EftEmit_BeginFrame(EftAbSet *set);
extern s32 EftEmit_GetEndFrames(EftAbSet *set);
extern void EftEmit_InitState(EftAbSet *set, void *state);
extern void EftEmit_TermState(EftAbSet *set, void *state);
extern s32 EftEmit_GetFlagsFromMask(EftAbSet *set, void *state, s32 objId, s32 part, s32 sub, s32 end, s32 fast,
                                    s32 mask);
extern void EftEmit_Spawn(EftAbSet *set, void *state, void *nodes, EftAbVec *pos, EftAbVec *dir, s32 objId, s32 node,
                          s32 arg7, s32 part, s32 sub, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftAbSet *set, void *state);
extern s32 EftEmit_UpdateAlive(EftAbSet *set, void *state);
extern void EftEmit_SetNode(void *nodes, s32 slot, s32 node, EftAbVec *pos);
extern void EftEmit_RefreshFixedNodes(s32 objId, void *nodes);

extern void EftStage_SetDrawOn(s32 on);
extern void EftStage_UpdateSprite(void);
extern void EftStage_DrawSprite(EftAbVec *pos);
extern void StgTint_Start(u32 slot, s32 dir, f32 seconds);
extern s32 ScrWarp_Spawn(s32 view, EftAbVec *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);


void EftTransform_SpawnParts(s32 objId, EftAbTask *task, EftAbSet *set) {
    EftTransform * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*set->mask & (1 << part)) {
            EftAbPartDef * __ptr32 __uptr def = set->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 spawn = EftEmit_GetFlagsFromMask(set, w->state, objId, part, sub, w->flags & 0x001, 0, w->groups);

                if (spawn != 0) {
                    EftEmit_Spawn(set, w->state, w->nodes, &w->pos, &w->dir, objId, 0, 5, part, sub, spawn, w->scale);
                }
            }
        }
    }
}


EftAbSet *EftTransform_GetSet(s32 kind) {
    EftAbSet * __ptr32 __uptr set = 0;

    switch (kind) {
    case 0:
        set = &gEftTransform->set[0];
        break;
    case 1:
    case 2:
    case 3:
    case 4:
        set = &gEftTransform->set[1];
        break;
    case 5:
        set = &gEftTransform->set[2];
        break;
    case 6:
        set = &gEftTransform->set[3];
        break;
    case 7:
        set = &gEftTransform->set[4];
        break;
    case 8:
        set = &gEftTransform->set[5];
        break;
    case 9:
        set = &gEftTransform->set[6];
        break;
    case 10:
        set = &gEftTransform->set[7];
        break;
    }
    return set;
}


s32 EftTransform_HasStartGroup(s32 kind) {
    if (kind < 7) {
        return kind < 2;
    }
    return 1;
}


void EftTransform_UpdateNodes(EftAbTask *task, s32 kind) {
    Mtx44 m;
    EftTransform * __ptr32 __uptr w = task->work;
    EftTransformArg * __ptr32 __uptr arg = &w->arg;

    switch (kind) {
    case 5:
        if (BtlCharApi_ObjTestAttr(arg->objId, 0x4000)) {
            if (!(w->flags & 0x200)) {
                w->flags |= 0x200;
            } else {
                w->flags &= ~0x200;
            }
        }
        BtlCharApi_GetNodePos(arg->objId, 0x36, &w->pos);
        break;
    case 6:
        if (BtlCharApi_ObjTestAttr(arg->objId, 0x200)) {
            ({ __auto_type __r2l1 = (BtlCharApi_ObjGetAttrKind(arg->objId, 0x200)); __auto_type __r2l2 = (w->nodes); EftEmit_SetNode(__r2l2, 0, __r2l1, 0); });
            w->groups |= 1;
        }
        if (BtlCharApi_ObjTestAttr(arg->objId, 0x400)) {
            s32 node = BtlCharApi_ObjGetAttrKind(arg->objId, 0x400);

            EftEmit_SetNode(w->nodes, 1, node, 0);
            w->groups |= 2;
            w->flags |= 0x080;
            BtlCharApi_GetNodePos(arg->objId, node, &w->pos);
            BtlCharApi_GetNodeMtx(arg->objId, node, &m);
            Vec4_Set(&w->dir, -m.m[2][0], -m.m[2][1], -m.m[2][2], 0x800000p-23f);
            Vec3_Normalize(&w->dir, &w->dir);
        }
        if (BtlCharApi_ObjTestAttr(arg->objId, 0x1000)) {
            EftEmit_SetNode(w->nodes, 3, 0x2E, 0);
            w->groups |= 8;
        }
        if (BtlCharApi_ObjTestAttr(arg->objId, 0x2000)) {
            ({ __auto_type __r2l3 = (BtlCharApi_ObjGetAttrKind(arg->objId, 0x2000)); __auto_type __r2l4 = (w->nodes); EftEmit_SetNode(__r2l4, 4, __r2l3, 0); });
            w->groups |= 0x10;
        }
        if (w->flags & 0x080) {
            BtlCharApi_GetNodePos(arg->objId, 0x36, &w->pos);
        }
        break;
    case 2:
        if (!(w->flags & 0x800)) {
            s32 objId = arg->objId;
            s32 partner = BtlCharApi_GetPartnerObjId(objId);

            if (BtlCharApi_ObjTestAttr(arg->objId, 0x1000)) {
                w->flags |= 0x800;
            } else if (partner >= 0 && BtlCharApi_ObjTestAttr(partner, 0x1000)) {
                objId = partner;
                w->flags |= 0x800;
            }
            if (w->flags & 0x800) {
                BtlCharApi_GetNodePos(objId, 0x36, &w->pos);
                EftEmit_SetNode(w->nodes, 3, -1, &w->pos);
                w->groups |= 8;
            }
        }
        break;
    case 3:
        if (!(w->flags & 0x800)) {
            s32 objId = arg->objId;
            s32 partner = BtlCharApi_GetPartnerObjId(objId);

            if (BtlCharApi_ObjTestAttr(arg->objId, 0x1000)) {
                w->flags |= 0x800;
            } else if (partner >= 0 && BtlCharApi_ObjTestAttr(partner, 0x1000)) {
                objId = partner;
                w->flags |= 0x800;
            }
            if (w->flags & 0x800) {
                BtlCharApi_GetNodePos(objId, 0x36, &w->pos);
                EftEmit_SetNode(w->nodes, 4, -1, &w->pos);
                w->groups |= 0x10;
            }
        }
        break;
    default:
        BtlCharApi_GetNodePos(arg->objId, 3, &w->pos);
        break;
    }
}


void EftTransform_OnFlash(EftAbTask *task, s32 kind) {
    EftTransform * __ptr32 __uptr w = task->work;

    switch (kind) {
    case 6:
        EftEmit_KillAll(w->set, w->state);
        break;
    case 4:
        EftEmit_SetNode(w->nodes, 3, 3, 0);
        w->groups |= 8;
        break;
    }
}


void EftTransform_Init(EftAbTask *task, EftTransformArg *req) {
    EftTransform * __ptr32 __uptr w = task->work;
    EftTransformArg * __ptr32 __uptr arg;

    memset(w, 0, sizeof(EftTransform));
    arg = &w->arg;
    *arg = *req;
    w->scale = BtlCharApi_GetHeight(arg->objId) / 0x9accccp-19f;
    if (w->scale < 0x800000p-24f) {
        w->scale = 0x800000p-24f;
    }
    BtlCharApi_GetNodePos(arg->objId, 3, &w->pos);
    Vec4_Set(&w->dir, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
    w->set = EftTransform_GetSet(req->kind);
    EftEmit_InitState(w->set, w->state);
    w->delay = 0xa00000p-20f;
    if (EftTransform_HasStartGroup(req->kind)) {
        w->groups |= 1;
        EftEmit_SetNode(w->nodes, 0, 3, 0);
    }
    BtlCharApi_GetNodePos(arg->objId, 3, &w->pos);
    w->flags |= 0x008;
    w->endFrames = EftEmit_GetEndFrames(w->set);
    gEftTransform->busy = 1;
}


void EftTransform_Term(EftAbTask *task) {
    EftAbVec pos;
    EftTransform * __ptr32 __uptr w = task->work;
    EftTransformArg * __ptr32 __uptr arg = &w->arg;

    if (w->flags & 0x100) {
        StgTint_Start(1, 1, 0x0p0f);
        BtlCharApi_ObjClearMaskBit3(arg->objId);
        BtlCharApi_GetNodePos(arg->objId, 3, &pos);
        ScrWarp_Spawn(arg->objId, &pos, 0x999999p-24f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, 0xccccccp-25f);
        ScrWarp_Spawn(arg->objId, &pos, 0x999999p-24f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, 0xccccccp-25f);
    }
    EftStage_SetDrawOn(1);
    EftEmit_TermState(w->set, w->state);
    if (!(w->flags & 0x002)) {
        gEftTransform->task = 0;
        gEftTransform->busy = 0;
    }
}


void EftTransform_Update(EftAbTask *task) {
    EftAbVec pos;
    EftTransform * __ptr32 __uptr w = task->work;
    EftTransformArg * __ptr32 __uptr arg = &w->arg;

    if (!BtlScene_IsEffectStopped(arg->objId, 5)) {
        EftTransform_UpdateNodes(task, arg->kind);
        switch (task->step) {
        case 0:
            task->step = 1;
            break;
        case 1:
            if (w->flags & 0x010) {
                EftTransform_OnFlash(task, arg->kind);
                EftStage_SetDrawOn(0);
                StgTint_Start(1, 0, 0x0p0f);
                w->flags |= 0x100;
                BtlCharApi_ObjSetMaskBit3(arg->objId);
                task->step++;
            }
            break;
        case 2:
            w->timer += 0x800000p-23f;
            if (w->delay < w->timer) {
                if (w->flags & 0x100) {
                    StgTint_Start(1, 1, 0x0p0f);
                    BtlCharApi_ObjClearMaskBit3(arg->objId);
                    BtlCharApi_GetNodePos(arg->objId, 3, &pos);
                    ScrWarp_Spawn(arg->objId, &pos, 0x999999p-24f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, 0xccccccp-25f);
                    ScrWarp_Spawn(arg->objId, &pos, 0x999999p-24f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, 0xccccccp-25f);
                    w->flags &= ~0x100;
                }
                w->flags |= 0x020;
                task->step++;
            }
            break;
        }
        if (w->flags & 0x020) {
            if (!(w->flags & 0x040)) {
                w->groups |= 2;
                EftEmit_SetNode(w->nodes, 1, 3, 0);
                w->flags |= 0x040;
            }
        }
        EftEmit_RefreshFixedNodes(arg->objId, w->nodes);
        EftTransform_SpawnParts(arg->objId, task, w->set);
        if (w->flags & 0x001) {
            w->endTimer += 0x800000p-23f;
            if (w->endFrames <= w->endTimer) {
                w->flags |= 0x004;
            }
        }
    }
    if (arg->kind == 5) {
        EftStage_UpdateSprite();
    }
    if (w->flags & 0x004) {
        BtlTask_SetDead(task);
    }
}


void EftTransform_Reset(EftAbTask *task) {
    EftTransform * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x400)) {
        w->flags |= 0x400;
        EftEmit_KillAll(w->set, w->state);
    }
    BtlTask_SetDead(task);
}


void EftTransform_PostUpdate(EftAbTask *task) {
    EftTransform * __ptr32 __uptr w = task->work;

    if (!EftEmit_UpdateAlive(w->set, w->state)) {
        w->flags &= ~0x008;
    } else {
        w->flags |= 0x008;
    }
    w->groups = 0;
}


void EftTransform_Draw(EftAbTask *task) {
    EftTransform * __ptr32 __uptr w = task->work;

    if (w->arg.kind == 5 && (w->flags & 0x200)) {
        EftStage_DrawSprite(&w->pos);
    }
}


void EftTransformMgr_Init(EftAbTask *task) {
    s32 i;

    gEftTransform = ({ __auto_type __r2l5 = (sizeof(EftTransformMgr)); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset(gEftTransform, 0, sizeof(EftTransformMgr));
    gEftTransformList = BtlTask_CreateChildList(task, 2, sizeof(EftTransform));
    {
        s32 ids[8] = { 0x192, 0x1AA, 0x1C0, 0x1C1, 0x1CB, 0x1E6, 0x1FC, 0x217 };

        for (i = 0; i < 8; i++) {
            EftEmit_LoadSet(0, &gEftTransform->set[i], 0, 0, 1, ids[i]);
        }
    }
}


void EftTransformMgr_Term(void) {
    s32 i;

    for (i = 0; i < 8; i++) {
        EftEmit_FreeSet(&gEftTransform->set[i]);
    }
    ({ __auto_type __r2l7 = (gEftTransform); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
    gEftTransform = 0;
}


void EftTransformMgr_Update(void) {
    s32 i;

    for (i = 0; i < 8; i++) {
        EftEmit_BeginFrame(&gEftTransform->set[i]);
    }
}


s32 EftTransform_Start(EftTransformArg *req) {
    EftTransformArg arg = *req;
    EftAbTask * __ptr32 __uptr task;


    {extern int Port_StoryCh9QuietRevert(int);if(Port_StoryCh9QuietRevert(arg.objId))return 0;}


    if (gEftTransform->busy != 0) {
        return 0;
    }
    task = BtlTaskList_AddTail(gEftTransformList, gEftTransformClass, &arg);
    if (task == 0) {
        return 0;
    }
    gEftTransform->task = task;
    return 1;
}


s32 EftTransform_Flash(void) {
    EftAbTask * __ptr32 __uptr task = gEftTransform->task;
    EftTransform * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (gEftTransform->busy == 0) {
        return 0;
    }
    w->flags |= 0x010;
    return 1;
}


s32 EftTransform_End(void) {
    EftAbTask * __ptr32 __uptr task = gEftTransform->task;
    EftTransform * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (gEftTransform->busy == 0) {
        return 0;
    }
    w->flags |= 0x001 | 0x002;
    gEftTransform->task = 0;
    gEftTransform->busy = 0;
    return 1;
}
