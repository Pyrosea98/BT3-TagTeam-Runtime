# 1 "/src/src/battle/eft_ab.c"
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
# 1 "/src/src/battle/eft_ab.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_ab.c" 2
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
# 3 "/src/src/battle/eft_ab.c" 2
# 36 "/src/src/battle/eft_ab.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Copy(EftAbVec *dst, EftAbVec *src);
extern void Vec4_Set(EftAbVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Add(EftAbVec *dst, EftAbVec *a, EftAbVec *b);
extern void Vec3_Sub(EftAbVec *dst, EftAbVec *a, EftAbVec *b);
extern void Vec3_Scale(EftAbVec *dst, EftAbVec *src, f32 s);
extern void Vec3_Normalize(EftAbVec *dst, EftAbVec *src);
extern f32 Vec3_Length(EftAbVec *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(EftAbVec *dst, Mtx44 *m, EftAbVec *v);

extern void Vec3_ScaleAdd(EftAbVec *dst, EftAbVec *dir, EftAbVec *base, f32 s);




extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);

extern f32 Rand_FloatRange(f32 a, f32 b);
extern s32 Rand_IntRange(s32 a, s32 b);

extern s32 BtlPool_GetCurrent(void);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern EftAbTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftAbTask *task);
extern u64 EftVram_AddImage(EftAbTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftAbTexEntry *tex);

extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetDir(s32 objId, EftAbVec *out);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern f32 BtlCharApi_GetFallSpeed(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftAbVec *out);

extern f32 EftMath_WrapAngle(f32 angle);


extern void EftPrim_DrawQuadDepthScaled(EftAbVec *pos, EftAbVec *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1,
                                        f32 roll, s32 arg2, s32 arg3, u64 tex0, f32 depthScale);


typedef struct EftOrbBurstArg {
               EftAbVec pos;
               EftAbVec dir;
               s32 objId;
               s32 unk24;
               f32 rate;
               f32 size;
               EftAbTex * __ptr32 __uptr tex;
               s32 * __ptr32 __uptr image;
               s32 * __ptr32 __uptr palette;
               s32 unk3C;
} EftOrbBurstArg;

extern void *EftPtcl_Create(EftOrbBurstArg *arg);
extern s32 EftPtcl_Stop(void *h);
extern s32 EftPtcl_IsAlive(void *h);
extern s32 EftPtcl_SetPos(void *h, EftAbVec *pos);
extern s32 EftPtcl_SetDir(void *h, EftAbVec *dir);
extern s32 EftPtcl_SetTexture(void *h, EftAbTex *tex, s32 a2, s32 a3);

typedef struct EftAbView {
                u8 unk0[0x140];
                Mtx44 viewMtx;
} EftAbView;
extern EftAbView * __ptr32 __uptr gBtlCamView;
# 137 "/src/src/battle/eft_ab.c"
void EftOrbTailMgr_Update(void) {
    s32 i;

    gEftOrbTail->mgr->tex.ready = 0;
    for (i = 0; i < 3; i++) {
        gEftOrbTail->mgr->burstTex[i].ready = 0;
    }
}


void EftOrbTailMgr_Reset(void) {
}


void EftOrbTailMgr_Term(void) {
    ({ __auto_type __r2l1 = (gEftOrbTail->mgr); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l2, __r2l1); });
    ({ __auto_type __r2l3 = (gEftOrbTail); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    gEftOrbTail = 0;
}


void EftOrbTail_Init(EftAbTask *task, EftOrbTailArg *arg) {
    EftOrbTail * __ptr32 __uptr w = task->work;
    EftOrbTailParam * __ptr32 __uptr prm = arg->param;

    memset(w, 0, sizeof(EftOrbTail));
    w->arg = *arg;
    switch (arg->kind) {
    case 7:
        w->arg.kind = 1;
        break;
    case 8:
    case 9:
    case 10:
        w->arg.kind = 2;
        break;
    }
    EftOrbTail_SetTex(w, &gEftOrbTail->mgr->tex, 0, w->arg.kind);
    EftOrbTail_InitFrames(w);
    w->scale = BtlCharApi_GetHeight(arg->objId) / 0x9accccp-19f;
    w->nodeMax = Rand_IntRange(prm->nodesBase, prm->nodesBase + prm->nodesRange);
    w->nodeMax = w->nodeMax * w->scale;
    w->growLen = prm->nodeLen * w->nodeMax;
    w->growStep = (prm->speedBase[0] + prm->speedRange[0] + (prm->speedBase[1] + prm->speedRange[1]) +
                   (prm->speedBase[2] + prm->speedRange[2])) *
                  0x800000p-24f;
    BtlCharApi_GetDir(arg->objId, &w->dir);
    w->flags |= 0x001 | 0x010;
}


void EftOrbTail_Update(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w = task->work;
    EftOrbTailArg * __ptr32 __uptr arg = &w->arg;
    EftOrbTailParam * __ptr32 __uptr prm = arg->param;
    f32 speed = 0x0p0f;
    s32 i;

    if (!BtlScene_IsEffectStopped(arg->objId, 2)) {
        Vec3_Sub(&w->dir, &w->pos, &w->prevPos);
        if (w->grown <= w->growLen) {
            speed = ((w->grown / w->growLen) < 0x0p0f ? 0x0p0f : 0x800000p-23f < (w->grown / w->growLen) ? 0x800000p-23f : (w->grown / w->growLen));
            w->grow = speed;
            w->grown += w->growStep;
        }
        if (BtlCharApi_IsInRushSequence(arg->objId)) {
            speed = Vec3_Length(&w->dir);
        } else {
            speed = BtlCharApi_GetSpeed(arg->objId);
            speed += __builtin_fabsf(BtlCharApi_GetFallSpeed(arg->objId));
        }
        if (speed > 0x0p0f) {
            w->flags |= 0x040;
        } else {
            w->flags &= ~0x040;
        }
        Vec3_Normalize(&w->dir, &w->dir);
        if (!(w->flags & (0x002 | 0x004))) {
            if (w->flags & 0x040) {
                if (w->nodeCount < w->nodeMax) {
                    for (i = 0; i < w->nodeMax; i++) {
                        EftOrbTail_AddNode(w);
                    }
                }
                if (w->flags & 0x020) {
                    if ((s32)w->frame % prm->streakPeriod == 0) {
                        for (i = 0; i < prm->streakCount; i++) {
                            EftOrbTail_AddStreak(w);
                        }
                    }
                }
            }
            if (w->flags & 0x080) {
                EftOrbTail_StartBurst(w);
                w->flags &= ~0x080;
            }
        } else {
            EftOrbTail_StopBurst(w);
        }
        EftOrbTail_UpdateNodes(w);
        EftOrbTail_UpdateStreaks(w);
        EftOrbTail_PollBurst(w);
        w->frame += 0x800000p-23f;
    }
    if ((w->flags & 0x002) && w->streakHead == 0) {
        w->flags |= 0x008;
    }
    if (w->flags & (0x004 | 0x008)) {
        BtlTask_SetDead(task);
        if (w->flags & (0x004 | 0x008)) {
            return;
        }
    }
    EftOrbTail_UpdateTex(w);
}


void EftOrbTail_PostUpdate(void) {
}


void EftOrbTail_Draw(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w = task->work;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->viewMtx);
    EftOrbTail_DrawStreaks(w);
    Vu0Cur_Pop();
}


void EftOrbTail_Reset(EftAbTask *task) {
    BtlTask_SetDead(task);
}


void EftOrbTail_Term(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w = task->work;
    EftOrbTailNode * __ptr32 __uptr n;
    EftOrbTailStreak * __ptr32 __uptr p;

    for (n = w->nodeHead; n != 0; n = n->next) {
        if (w->nodeHead != 0) { if (n->prev == 0) { if (n->next == 0) { w->nodeHead = 0; w->nodeTail = 0; } else { w->nodeHead = n->next; w->nodeHead->prev = 0; } } else if (n->next == 0) { w->nodeTail = n->prev; w->nodeTail->next = 0; } else { n->next->prev = n->prev; n->prev->next = n->next; } };
        n->used = 0;
    }
    for (p = w->streakHead; p != 0; p = p->next) {
        if (w->streakHead != 0) { if (p->prev == 0) { if (p->next == 0) { w->streakHead = 0; w->streakTail = 0; } else { w->streakHead = p->next; w->streakHead->prev = 0; } } else if (p->next == 0) { w->streakTail = p->prev; w->streakTail->next = 0; } else { p->next->prev = p->prev; p->prev->next = p->next; } };
        p->flags = 0;
    }
    EftOrbTail_StopBurst(w);
    w->flags = 0;
}


void EftOrbTail_AddNode(EftOrbTail *w) {
    EftOrbTailParam * __ptr32 __uptr prm = w->arg.param;
    EftAbVec pos = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    EftOrbTailNode * __ptr32 __uptr n;

    if (w->nodeTail != 0) {
        Vec3_ScaleAdd(&pos, &w->dir, &w->nodeTail->pos, -(prm->nodeLen * w->scale));
    } else {
        Vec3_ScaleAdd(&pos, &w->dir, &w->pos, prm->headOffset * w->scale);
    }
    n = EftOrbTail_AllocNode();
    if (n != 0) {
        EftOrbTail_SetNodePos(n, w, pos);
        n->next = 0;
        n->prev = 0;
        n->used = 1;
        if (w->nodeHead == 0) {
            w->nodeHead = n;
            w->nodeTail = n;
        } else {
            n->prev = w->nodeTail;
            w->nodeTail->next = n;
            w->nodeTail = n;
        }
        w->nodeCount++;
    }
    if (w->nodeHead != 0 && w->nodeHead->next != 0) {
        w->flags |= 0x020;
    }
}


void EftOrbTail_SetNodePos(EftOrbTailNode *node, EftOrbTail *w, EftAbVec pos) {
    Vec4_Copy(&node->pos, &pos);
}



void EftOrbTail_UpdateNodes(EftOrbTail *w) {
    EftOrbTailParam * __ptr32 __uptr prm = w->arg.param;
    EftAbVec d = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    EftAbVec t = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    EftOrbTailNode * __ptr32 __uptr n;
    f32 len = 0x0p0f;

    if (w->nodeHead != 0) {
        Vec3_ScaleAdd(&w->nodeHead->pos, &w->dir, &w->pos, prm->headOffset * w->scale);
    }
    for (n = w->nodeHead; n != 0; n = n->next) {
        if (n->next != 0) {
            Vec3_Sub(&d, &n->next->pos, &n->pos);
            len = Vec3_Length(&d);
            if (len > 0x0p0f) {
                Vec3_Normalize(&d, &d);
                if (!(prm->nodeLen * w->scale < len)) {
                    Vec3_ScaleAdd(&t, &d, &n->pos, len);
                } else {
                    Vec3_ScaleAdd(&t, &d, &n->pos, prm->nodeLen * w->scale);
                }
            } else {
                Vec4_Copy(&t, &n->pos);
            }
            Vec3_Sub(&d, &t, &n->next->pos);
            Vec3_Scale(&d, &d, -(prm->stiffness * w->scale));
            Vec3_Add(&n->next->pos, &t, &d);
        }
    }
    w->chainLen = 0x0p0f;
    for (n = w->nodeHead; n != 0; n = n->next) {
        if (n->next != 0) {
            Vec3_Sub(&d, &n->next->pos, &n->pos);
        } else if (n->prev != 0) {
            Vec3_Sub(&d, &n->pos, &n->prev->pos);
        }
        n->len = Vec3_Length(&d);
        w->chainLen += n->len;
        if (n->len > 0x0p0f) {
            Vec3_Normalize(&d, &d);
            n->pitch = EftMath_WrapAngle(Mathf_Asin(-d.y));
            n->yaw = EftMath_WrapAngle(Port_atan2f(d.x, d.z));
        } else if (n->prev != 0) {
            n->pitch = n->prev->pitch;
            n->yaw = n->prev->yaw;
        }
        Mtx_StoreIdentity(&n->mtx);
        Mtx_RotateX(&n->mtx, &n->mtx, n->pitch);
        Mtx_RotateY(&n->mtx, &n->mtx, n->yaw);
        Vec4_Copy((EftAbVec * __ptr32 __uptr )n->mtx.m[3], &n->pos);
    }
}


EftOrbTailNode *EftOrbTail_AllocNode(void) {
    EftOrbTailMgr * __ptr32 __uptr mgr = gEftOrbTail->mgr;
    u32 next = mgr->nodeNext;
    u32 i;
    u32 start;

    if (next >= 128) {
        mgr->nodeNext = 0;
        next = 0;
    }
    i = next;
    start = i;
    do {
        EftOrbTailNode * __ptr32 __uptr n = &mgr->node[i];

        i++;
        if (i >= 128) {
            i = 0;
        }
        if (n->used == 0) {
            mgr->nodeNext = i;
            return n;
        }
    } while (i != start);
    return 0;
}


void EftOrbTail_AddStreak(EftOrbTail *w) {
    EftOrbTailStreak * __ptr32 __uptr p;

    if (w->nodeHead != 0) {
        p = EftOrbTail_AllocStreak();
        if (p != 0) {
            EftOrbTail_InitStreak(p, w);
            p->flags = 0x01;
            p->prev = 0;
            p->next = 0;
            if (w->streakHead == 0) {
                w->streakHead = p;
                w->streakTail = p;
            } else {
                p->prev = w->streakTail;
                w->streakTail->next = p;
                w->streakTail = p;
            }
        }
    }
}



void EftOrbTail_InitStreak(EftOrbTailStreak *p, EftOrbTail *w) {
    EftOrbTailParam * __ptr32 __uptr prm = w->arg.param;
    EftOrbTailColor * __ptr32 __uptr col = w->arg.color;
    f32 key[3] = { 0x0p0f, 0x0p0f, 0x0p0f };

    Vec4_Copy(&p->color, &col->color[w->arg.kind]);
    Vec4_Set(&p->pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->local, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->dir, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    p->life = Rand_FloatRange(prm->lifeBase, prm->lifeBase + prm->lifeRange) * 0xf00000p-19f * w->scale;
    p->age = 0x0p0f;

    key[0] = Rand_FloatRange(prm->speedBase[0], prm->speedBase[0] + prm->speedRange[0]) * w->scale;
    key[1] = Rand_FloatRange(prm->speedBase[1], prm->speedBase[1] + prm->speedRange[1]) * w->scale;
    key[2] = Rand_FloatRange(prm->speedBase[2], prm->speedBase[2] + prm->speedRange[2]) * w->scale;
    p->speedStepA = (key[1] - key[0]) / (p->life * prm->turn);
    p->speedStepB = (key[2] - key[1]) / (p->life * (0x800000p-23f - prm->turn));
    p->speed = key[0];

    key[0] = Rand_FloatRange(prm->sizeBase[0], prm->sizeBase[0] + prm->sizeRange[0]) * w->scale;
    key[1] = Rand_FloatRange(prm->sizeBase[1], prm->sizeBase[1] + prm->sizeRange[1]) * w->scale;
    key[2] = Rand_FloatRange(prm->sizeBase[2], prm->sizeBase[2] + prm->sizeRange[2]) * w->scale;
    p->sizeStepA = (key[1] - key[0]) / (p->life * prm->turn);
    p->sizeStepB = (key[2] - key[1]) / (p->life * (0x800000p-23f - prm->turn));
    p->size = key[0];

    key[0] = col->alphaA;
    key[1] = (col->alphaC + col->alphaA) * 0x800000p-24f;
    key[2] = col->alphaC;
    p->alphaStepA = (key[1] - key[0]) / (p->life * col->alphaTurn);
    p->alphaStepB = (key[2] - key[1]) / (p->life * (0x800000p-23f - col->alphaTurn));
    p->alpha = key[0];

    p->roll = Rand_FloatRange((-0xc90fdap-22f), 0xc90fdap-22f);
    p->fadeInLen = Rand_FloatRange(prm->fadeInBase, prm->fadeInBase + prm->fadeInRange) * 0xf00000p-19f * w->scale;
    p->fadeOutLen = Rand_FloatRange(prm->fadeOutBase, prm->fadeOutBase + prm->fadeOutRange) * 0xf00000p-19f * w->scale;
    p->fadeOut = p->fadeOutLen;
    p->fadeIn = 0x0p0f;
    p->frame = Rand_FloatRange(0x0p0f, w->texFrames - 0x800000p-23f);
    p->dist = 0x0p0f;
    p->node = w->nodeHead;
}


void EftOrbTail_UpdateStreaks(EftOrbTail *w) {
    EftOrbTailArg * __ptr32 __uptr arg = &w->arg;
    s32 gap = 0;
    EftOrbTailParam * __ptr32 __uptr prm = arg->param;
    EftOrbTailColor * __ptr32 __uptr col = arg->color;
    EftAbVec v = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftOrbTailStreak * __ptr32 __uptr p;

    f32 fadeIn = 0x0p0f;
    f32 fadeOut;
    f32 tailFade = 0x800000p-23f;

    for (p = w->streakHead; p != 0; p = p->next) {
        f32 t = p->age / p->life;

        p->age += 0x800000p-23f;
        if (t < prm->turn) {
            p->size += p->sizeStepA;
            p->speed += p->speedStepA;
        } else {
            p->size += p->sizeStepB;
            p->speed += p->speedStepB;
        }
        if (t < col->alphaTurn) {
            p->alpha += p->alphaStepA;
        } else {
            p->alpha += p->alphaStepB;
        }
        Vec3_Scale(&v, &p->dir, p->speed);
        Vec3_Add(&p->local, &p->local, &v);
        if (p->node->len <= p->local.z) {
            f32 rest = p->local.z - p->node->len;

            if (p->node->next != 0) {
                if (p->node->next->len <= rest) {
                    for (;;) {
                        p->node = p->node->next;
                        p->dist += p->node->len;
                        if (p->node->next != 0 && p->node->next->next == 0) {
                            p->flags |= 0x02;
                        }
                        if (p->node->len <= rest) {
                            rest -= p->node->len;
                        } else {
                            break;
                        }
                        if (p->node->next == 0) {
                            break;
                        }
                    }
                } else {
                    p->node = p->node->next;
                    p->dist += p->node->len;
                }
                p->dist += rest;
                Vec4_Set(&p->local, 0x0p0f, 0x0p0f, rest, 0x800000p-23f);
            }
        }
        Mtx_MulVec4(&p->pos, &p->node->mtx, &p->local);

        if (w->chainLen * prm->tailFade > 0x0p0f) {
            tailFade = 0x800000p-23f - ((p->dist / (w->chainLen * (prm->tailFade * w->grow))) < 0x0p0f ? 0x0p0f : 0x800000p-23f < (p->dist / (w->chainLen * (prm->tailFade * w->grow))) ? 0x800000p-23f : (p->dist / (w->chainLen * (prm->tailFade * w->grow))));
        } else {
            tailFade = 0x0p0f;
        }
        if (w->flags & 0x100) {
            p->frame += 0x800000p-23f;
            if (w->texFrames <= p->frame) {
                p->frame = 0x0p0f;
            }
        }
        if (!((w->flags & 0x040) && !(w->flags & 0x002))) {
            p->flags |= 0x02;
        }
        if (p->node->next == 0 || p->node->next->next == 0) {
            p->flags |= 0x02;
        }
        if (p->flags & 0x02) {
            if (p->fadeOutLen > 0x0p0f) {
                fadeOut = ((p->fadeOut / p->fadeOutLen) < 0x0p0f ? 0x0p0f : 0x800000p-23f < (p->fadeOut / p->fadeOutLen) ? 0x800000p-23f : (p->fadeOut / p->fadeOutLen));
            } else {
                fadeOut = 0x0p0f;
            }
        } else {
            fadeOut = 0x800000p-23f;
        }
        if (p->fadeInLen > 0x0p0f) {
            fadeIn = ((p->fadeIn / p->fadeInLen) < 0x0p0f ? 0x0p0f : 0x800000p-23f < (p->fadeIn / p->fadeInLen) ? 0x800000p-23f : (p->fadeIn / p->fadeInLen));
        } else {
            fadeIn = 0x800000p-23f;
        }
        if (p->flags & 0x02) {
            if (p->fadeOut > 0x0p0f) {
                p->fadeOut -= 0x800000p-23f;
            }
        } else if (p->fadeIn < p->fadeInLen) {
            p->fadeIn += 0x800000p-23f;
        }
        p->color.w = (col->color + arg->kind)->w * p->alpha * (0x800000p-23f - t) * fadeIn * fadeOut * tailFade;
        if (p->color.w <= 0x0p0f || p->size <= 0x0p0f) {
            p->flags &= ~0x10;
            if (fadeIn > 0x0p0f) {
                p->flags |= 0x02;
            }
        } else {
            p->flags |= 0x10;
        }
        if (!(!(p->flags & 0x02) || (p->flags & 0x10))) {
            p->flags |= 0x08;
        }
        if (p->age >= p->life || (p->flags & 0x08)) {
            if (w->streakHead != 0) { if (p->prev == 0) { if (p->next == 0) { w->streakHead = 0; w->streakTail = 0; } else { w->streakHead = p->next; w->streakHead->prev = 0; } } else if (p->next == 0) { w->streakTail = p->prev; w->streakTail->next = 0; } else { p->next->prev = p->prev; p->prev->next = p->next; } };
            p->flags = 0;
        }
    }
    for (p = w->streakTail; p != 0; p = p->prev) {
        if (!(p->flags & 0x02)) {
            if (p->prev != 0) {
                Vec3_Sub(&v, &p->pos, &p->prev->pos);
                if (Vec3_Length(&v) > p->size * 0xc00000p-23f) {
                    gap = 1;
                }
            }
            if (gap) {
                p->flags |= 0x02;
            }
        }
    }
}


void EftOrbTail_DrawStreaks(EftOrbTail *w) {
    EftAbTex * __ptr32 __uptr tex = w->tex;
    EftOrbTailParam * __ptr32 __uptr prm = w->arg.param;
    EftAbVec uv = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftOrbTailStreak * __ptr32 __uptr p;

    for (p = w->streakHead; p != 0; p = p->next) {
        if (p->flags & 0x10) {
            if (w->flags & 0x100) {
                s32 f;

                if (p->frame < 0x0p0f) {
                    f = 0;
                } else if (w->texFrames < p->frame) {
                    f = w->texFrames;
                } else {
                    f = p->frame;
                }
                uv.x = w->uv[f][0];
                uv.y = w->uv[f][1];
                uv.z = w->uv[f][2];
                uv.w = w->uv[f][3];
            } else {
                uv.x = 0x0p0f;
                uv.y = 0x0p0f;
                uv.z = 0x800000p-23f;
                uv.w = 0x800000p-23f;
            }
            EftPrim_DrawQuadDepthScaled(&p->pos, &p->color, p->size, p->size, uv.x, uv.y, uv.z, uv.w, p->roll, prm->otZ,
                                        0, tex->entry[w->texIdx].tex0, 0x800000p-22f);
        }
    }
}


EftOrbTailStreak *EftOrbTail_AllocStreak(void) {
    EftOrbTailMgr * __ptr32 __uptr mgr = gEftOrbTail->mgr;
    u32 next = mgr->streakNext;
    u32 i;
    u32 start;

    if (next >= 200) {
        mgr->streakNext = 0;
        next = 0;
    }
    i = next;
    start = i;
    do {
        EftOrbTailStreak * __ptr32 __uptr p = &mgr->streak[i];

        i++;
        if (i >= 200) {
            i = 0;
        }
        if (p->flags == 0) {
            mgr->streakNext = i;
            return p;
        }
    } while (i != start);
    return 0;
}


void EftOrbTail_StartBurst(EftOrbTail *w) {
    EftOrbBurstArg arg;
    EftOrbTailArg * __ptr32 __uptr src = &w->arg;
    EftOrbTailParam * __ptr32 __uptr prm = src->param;
    s32 i;

    {
        EftOrbBurstArg init = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, 0, 0, 0x0p0f, 0x800000p-23f };

        init.objId = src->objId;
        arg = init;
    }
    {
        EftAbVec pos = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };

        for (i = 0; i < 3; i++) {
            arg.image = gEftOrbTail->mgr->burstImage[i];
            arg.palette = gEftOrbTail->mgr->burstPalette[src->kind];
            arg.rate = prm->burstRate[i] * w->scale;
            arg.size = prm->burstSize[i] * w->scale;
            arg.tex = &gEftOrbTail->mgr->burstTex[i];
            w->burst[i] = EftPtcl_Create(&arg);
            Vec3_ScaleAdd(&pos, &w->dir, &w->pos, prm->headOffset * w->scale);
            EftPtcl_SetPos(w->burst[i], &pos);
            EftPtcl_SetDir(w->burst[i], &w->dir);
            EftPtcl_SetTexture(w->burst[i], &gEftOrbTail->mgr->burstTex[i], 0, 0);
        }
    }
}


void EftOrbTail_PollBurst(EftOrbTail *w) {
    s32 i;

    for (i = 0; i < 3; i++) {
        EftPtcl_IsAlive(w->burst[i]);
    }
}


void EftOrbTail_StopBurst(EftOrbTail *w) {
    s32 i;

    for (i = 0; i < 3; i++) {
        if (EftPtcl_IsAlive(w->burst[i])) {
            EftPtcl_Stop(w->burst[i]);
        } else {
            w->burst[i] = 0;
        }
    }
}


void EftOrbTail_InitFrames(EftOrbTail *w) {
    EftOrbTailParam * __ptr32 __uptr prm = w->arg.param;
    f32 step[2] = { 0x0p0f, 0x0p0f };
    u8 n = 0;
    s32 row = 0;
    s32 col;

    w->texFrames = prm->texCols * prm->texRows;
    if (w->texFrames > 0x800000p-23f && w->texFrames <= 0x800000p-19f) {
        step[0] = 0x800000p-23f / prm->texCols;
        step[1] = 0x800000p-23f / prm->texRows;
        for (; row < prm->texRows; row++) {
            for (col = 0; col < prm->texCols; col++) {
                w->uv[n][0] = step[0] * col;
                w->uv[n][1] = step[1] * row;
                w->uv[n][2] = step[0] * col + step[0];
                w->uv[n][3] = step[1] * row + step[1];
                n++;
            }
        }
        w->flags |= 0x100;
    }
}


void EftOrbTail_SetTex(EftOrbTail *w, EftAbTex *tex, s32 image, s32 palette) {
    w->tex = tex;
    if (image == palette) {
        w->texIdx = palette;
    } else {
        w->texIdx = image + palette;
    }
    w->image = *(tex->entry + image);
    w->palette = *(tex->entry + palette);
}


void EftOrbTail_UpdateTex(EftOrbTail *w) {
    EftAbTex * __ptr32 __uptr tex = w->tex;

    if (tex != 0) {
        if (!(tex->ready & (1 << w->texIdx))) {
            u64 tex0 = EftVram_AddImage(&w->image, 1, 0);

            tex0 |= (u64)EftVram_AddClut(&w->palette) << 37;
            tex->entry[w->texIdx].tex0 = tex0;
            tex->ready |= 1 << w->texIdx;
        }
    }
}
# 785 "/src/src/battle/eft_ab.c"
EftAbTask *EftOrbTail_Create(s32 objId, s32 kind) {
    EftOrbTailArg arg = { 0, 0, { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, kind, objId };
    EftOrbTailMgr * __ptr32 __uptr mgr;

    if (gEftOrbTail == 0) {
        return 0;
    }
    mgr = gEftOrbTail->mgr;
    do {
        if (mgr == 0) {
            return 0;
        }
        if (mgr->list == 0) {
            return 0;
        }
    } while (0);
    arg.color = gEftOrbTail->mgr->color;
    arg.param = gEftOrbTail->mgr->param;
    return BtlTaskList_AddTail(gEftOrbTail->mgr->list, gEftOrbTailClass, &arg);
}


s32 EftOrbTail_Burst(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w;

    if (gEftOrbTail == 0) {
        return 0;
    }
    if (gEftOrbTail->mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftOrbTail_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x001) {
        w->flags |= 0x080;
        return 1;
    }
    return 0;
}


s32 EftOrbTail_End(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w;

    if (gEftOrbTail == 0) {
        return 0;
    }
    if (gEftOrbTail->mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftOrbTail_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x001) {
        w->flags |= 0x002;
        return 1;
    }
    return 0;
}


s32 EftOrbTail_Kill(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w;

    if (gEftOrbTail == 0) {
        return 0;
    }
    if (gEftOrbTail->mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftOrbTail_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x001) {
        w->flags |= 0x004;
        return 1;
    }
    return 0;
}


void EftOrbTail_SetPos(EftAbTask *task, EftAbVec pos) {
    EftAbVec node[2] = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f } };
    EftAbVec d = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };

    if (gEftOrbTail != 0 && gEftOrbTail->mgr != 0) {
        if (task != 0 && task->cls[0] == EftOrbTail_Update) {
            EftOrbTail * __ptr32 __uptr w = task->work;

            if (w != 0) {
                if (w->flags & 0x001) {
                    if (w->flags & 0x200) {
                        Vec4_Copy(&w->prevPos, &w->pos);
                    } else {
                        BtlCharApi_GetNodePos(w->arg.objId, 0x2E, &node[0]);
                        BtlCharApi_GetNodePos(w->arg.objId, 3, &node[1]);
                        Vec3_Sub(&d, &node[1], &node[0]);
                        Vec3_Normalize(&d, &d);
                        Vec3_Add(&w->prevPos, &pos, &d);
                        w->flags |= 0x200;
                    }
                    Vec4_Copy(&w->pos, &pos);
                }
            }
        }
    }
}


s32 EftOrbTail_IsActive(EftAbTask *task) {
    EftOrbTail * __ptr32 __uptr w;

    if (gEftOrbTail == 0) {
        return 0;
    }
    if (gEftOrbTail->mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftOrbTail_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x001)) {
        return 0;
    }
    return 1;
}


s32 EftOrbTail_Stub0(void) {
    return 0;
}

s32 EftOrbTail_Stub1(void) {
    return 0;
}

s32 EftOrbTail_Stub2(void) {
    return 0;
}

void EftOrbTail_Stub3(void) {
}

void EftOrbTail_Stub4(void) {
}
