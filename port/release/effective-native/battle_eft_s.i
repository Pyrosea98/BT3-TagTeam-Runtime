# 1 "/src/port/build/gen/src/src/battle/eft_s.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_s.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_s.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/port/build/gen/src/src/battle/eft_s.c" 2
# 1 "include/battle/eft_s.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_s.h" 2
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
# 6 "include/battle/eft_s.h" 2
# 23 "include/battle/eft_s.h"
typedef union EftVec {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftVec;


typedef struct EftTask {
               u8 flags;
               u8 unk1[3];
               u32 result;

               u32 unk8[2];
               EftVec hitPos;
               u8 unk20[8];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTask;


typedef struct EftSTexEntry {
               u64 tex0;
               u64 unk8;
} __attribute__((aligned(16))) EftSTexEntry;




typedef struct EftKiPropArg {
               EftVec pos;
               s16 objId;
               s16 owner;
               u16 code;
               u16 unk16;
               s16 level;
               u8 type;
               u8 unk1B;
               s16 frames;
               s16 unk1E;
               f32 speed;
               f32 unk24;
               f32 scale;
               f32 unk2C;
               s32 unk30[8];
} __attribute__((aligned(16))) EftKiPropArg;


typedef struct EftKiPropBlock {
               u64 d[8];
} EftKiPropBlock;

typedef struct EftKiPropFrag {
               EftVec pos;
               EftVec vel;
} EftKiPropFrag;
# 95 "include/battle/eft_s.h"
typedef struct EftKiProp {
                EftKiPropArg arg;
                EftVec nodePos;
                EftVec pos;
                EftVec prevPos;
                EftVec vel;
                EftKiPropBlock block;
                s32 flags;
                s32 life;
                s32 unkD8;
                f32 speed;
                f32 scale;
                f32 unkE4;
                f32 spin;
                f32 spinRate;
                f32 gravity;
                s16 frame;
                s16 unkF6;
                s16 unkF8;
                s16 unkFA;
                u8 modelInfo[0x30];
                s32 modelObj;
                EftKiPropFrag frag[5];
                void * __ptr32 __uptr tex;
                s16 fragTimer;
                u8 unk1D6[0xA];
} EftKiProp;


typedef struct EftKiPropRes {
               u32 unk0[2];
               u8 tex[0x44];
               s32 texReady;
               s32 * __ptr32 __uptr model;
               s32 * __ptr32 __uptr pack;
} EftKiPropRes;

typedef struct EftKiPropMgr {
               EftKiPropRes * __ptr32 __uptr res;
} EftKiPropMgr;




typedef struct EftArcTexSet {
                EftSTexEntry entry[16];
                s32 unk100;
                s32 built;
} EftArcTexSet;




typedef struct EftArcParam {
               u32 flags;

               u8 kind;
               u8 offsetMode;
               u8 layer;
               u8 unk7;
               u8 countBase;
               u8 countRange;
               u8 unkA[2];
               f32 keyTime;
               f32 keyMid;
                f32 r0[3];
                f32 r1[3];
                f32 r2[3];
                f32 r3[3];
                f32 r4[3];
                f32 r5[3];
                f32 r6[3];
                f32 r7[3];
                f32 r8[3];
                f32 r9[3];
                f32 r10[3];
                f32 r11[3];
                f32 r12[3];
                f32 r13[3];
                f32 r14[3];
                f32 r15[3];
                f32 r16[3];
                f32 r17[3];
                f32 r18[3];
                f32 r19[3];
                f32 r20[3];
                f32 r21[3];
                f32 r22[3];
                f32 r23[3];
                f32 r24[3];
                f32 r25[3];
                f32 r26[3];
                f32 r27[3];
                f32 r28[3];
                f32 r29[3];
                f32 r30[3];
                f32 r31[3];
                f32 r32[3];
                f32 r33[3];
                f32 r34[3];
                f32 r35[3];
                f32 r36[3];
                f32 r37[3];
                f32 r38[3];
} __attribute__((aligned(16))) EftArcParam;


typedef struct EftArcKeys {
                EftVec colBase[3];
                EftVec colRange[3];
                EftVec col2Base[3];
                EftVec col2Range[3];
                f32 mulR[3][2];
                f32 mulG[3][2];
                f32 mulB[3][2];
                f32 mulTime[3];
} EftArcKeys;


typedef struct EftArcKey {
               EftVec colBase;
               EftVec colRange;
               EftVec col2Base;
               EftVec col2Range;
               f32 mulBase[3];
               f32 mulRange[3];
               f32 mulTime;
               f32 spawnWait;
               f32 f60;
               f32 f64;
               f32 f68;
               f32 f6C;
               f32 f70;
               f32 f74;
               f32 nodeCount;
               f32 growRate;
               f32 shrinkRate;
               f32 lifeBase;
               f32 lifeRange;
               f32 f8C;
               f32 widthBase;
               f32 widthRange;
               f32 pulseBase;
               f32 pulseRange;
               f32 pulseTime;
               f32 fA4;
               f32 endWidth;
               f32 endAlpha;
               f32 radBase;
               f32 radRange;
               f32 rad2Base;
               f32 rad2Range;
               f32 jitter;
               f32 fC4;
               f32 turnBase;
               f32 turnRange;
               f32 stepXBase;
               f32 stepXRange;
               f32 stepYBase;
               f32 stepYRange;
               f32 crawlXBase;
               f32 crawlXRange;
               f32 crawlYBase;
               f32 crawlYRange;
               f32 fadeIn;
               f32 fadeOut;
} EftArcKey;


typedef struct EftArcArg {
               EftVec pos;
               EftVec dir;
               s32 objId;
               s32 texIdx;
               f32 life;
               f32 scale;
               EftArcTexSet * __ptr32 __uptr texSet;
               EftArcParam * __ptr32 __uptr param;
               EftArcKeys * __ptr32 __uptr keys;
               s32 unk3C;
} EftArcArg;

typedef struct EftArcNode {
               EftVec pos;
               EftVec jit;
               EftVec world;
               EftVec color;
               s32 flags;
               f32 widthA;
               f32 widthB;
               f32 radius;
               f32 amp;
               struct EftArcNode * __ptr32 __uptr next;
               u32 unk58[2];
} EftArcNode;




typedef struct EftArcPool {
               EftArcNode * __ptr32 __uptr node;
               s32 cursor;
} EftArcPool;
# 313 "include/battle/eft_s.h"
typedef struct EftArcChain {
               EftVec pos;
               EftVec drift;
               EftVec unk20;
               EftVec color;
               EftVec colA;
               EftVec colB;
               EftArcNode * __ptr32 __uptr head;
               s32 count;
               s32 flags;
               f32 shown;
               f32 time;
               f32 life;
               f32 shrinkAt;
               f32 f7C;
               f32 endAt;
               f32 fadeAt;
               f32 rotX;
               f32 rotY;
               f32 rotZ;
               f32 stepX;
               f32 stepY;
               f32 crawlX;
               f32 crawlY;
               f32 width;
               f32 alpha;
               f32 radStep;
               f32 fadeInT;
               f32 fadeOutT;
               f32 fadeIn;
               f32 fadeOut;
               f32 pulseT;
               f32 mulT;
               u32 unkC8[2];
} EftArcChain;
# 360 "include/battle/eft_s.h"
typedef struct EftArc {
                EftArcArg arg;
                EftArcKey cur;
                EftArcChain chain[16];
                Mtx44 mtx;
                s32 flags;
                u8 stopKind;
                u8 unkE85[3];
                s32 live;
                s32 slot;
                s32 nodeCount;
                f32 time;
                f32 life;
                f32 spawnWait;
                f32 delay;
                f32 endWait;
                f32 keyT;
                f32 keyEnd;
                f32 keyMid;
                f32 pitch;
                f32 yaw;
                f32 rotX[4];
                f32 rotY[4];
                f32 rotZ;
                EftSTexEntry texA;
                EftSTexEntry texB;
                u64 tex0;
                u64 unkF08;
} EftArc;

void EftKiObj_Reset(EftTask *task);
void EftKiObj_PostUpdateCb(EftTask *task);
void EftKiObj_DrawCb(EftTask *task);
void EftKiObjMgr_Init(EftTask *task, s32 *arg);
void EftKiObjMgr_Term(EftTask *task);
void EftKiObjMgr_Update(EftTask *task);
void EftKiObj_Create(EftKiPropArg arg);
void EftKiObj_SetBlock(EftTask *task, EftKiPropBlock *src);
s32 EftKiObj_Step(EftTask *task);
void EftKiObj_PostUpdate(EftTask *task);
void EftKiObj_Draw(EftTask *task);
void EftKiObj_Break(EftTask *task, EftVec *pos);
void EftKiObj_StepFrags(EftTask *task);
void EftKiObj_DrawFrags(EftTask *task);

void EftChain_SetTex(EftArc *w, EftArcTexSet *set, s32 a, s32 b);
void EftChain_BuildTex(EftArc *dst, EftArc *src);
void EftChain_SetKey(EftArcKey *out, EftArc *w, s32 key);
void EftChain_BlendKeys(EftArc *w);
s32 EftChain_AllocNodes(EftArcChain *ch, s32 count);
void EftChain_FreeNodes(EftArcChain *ch);
void EftChain_InitStrand(EftTask *task, EftArcChain *ch);
void EftChain_UpdateStrand(EftTask *task, EftArcChain *ch);
void EftChain_DrawStrand(EftArc *w, EftArc *w2, EftArcChain *ch);
void EftChain_DrawStrandClipped(EftArc *w, EftArc *w2, EftArcChain *ch);
s32 EftChain_StartStrand(EftTask *task, EftArcChain *ch);
void EftChain_UpdateStrands(EftTask *task);
void EftChain_DrawStrands(EftTask *task);
void EftChain_Spawn(EftTask *task);
void EftChain_Init(EftTask *task, EftArcArg *arg);
void EftChain_Term(EftTask *task);
void EftChain_Update(EftTask *task);
# 5 "/src/port/build/gen/src/src/battle/eft_s.c" 2
# 1 "include/sys/gfx_ot.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx_ot.h" 2
# 19 "include/sys/gfx_ot.h"
typedef struct OtPrim {
               u16 qwc;
               u16 tagId;
               struct OtPrim * __ptr32 __uptr next;
               u32 vif[2];
} OtPrim;


typedef struct OtEntry {
               OtPrim * __ptr32 __uptr head;
               OtPrim * __ptr32 __uptr tail;
} OtEntry;


typedef struct OtSlot {
               OtEntry layer[2];
} OtSlot;


typedef struct Ot {
               OtSlot * __ptr32 __uptr slots[3];
               s32 unkC;
               u64 alpha1[2];
               u64 alpha2[2];
               void * __ptr32 __uptr headBuf[2];
               void * __ptr32 __uptr buf;
               s32 cur;
               s32 bufSize;
               s32 unk44;
} Ot;

extern Ot * __ptr32 __uptr gOt;
extern OtPrim * __ptr32 __uptr gOtHead;
extern OtPrim * __ptr32 __uptr gOtTail;
extern u32 * __ptr32 __uptr gOtCur;
extern OtSlot * __ptr32 __uptr gOtFirst;
extern OtSlot * __ptr32 __uptr gOtZ;
extern OtSlot * __ptr32 __uptr gOtLast;

void Ot_Init(void);
void Ot_Term(void);
void Ot_SetDefaultAlpha(void);
void Ot_ResetCursor(void);
s32 Ot_Reset(void);
s32 Ot_ResetEntries(OtEntry *entry, s32 count);
void Ot_SetLayerAlpha(s32 layer, u64 *alpha);
void Ot_Add(OtPrim *prim, OtEntry *entry);
void Ot_AddChain(OtPrim *first, OtPrim *last, OtEntry *entry);
void Ot_Link(OtEntry *entry, s32 count);
s32 Ot_Draw(void);
s32 Ot_Send(void);
void Ot_AddEnv(s32 test);
void Ot_AddRestoreEnv(void);
s32 Ot_Stub102C60(void);
s32 Ot_Stub102C68(void);
s32 Ot_GetCapacity(void);
void Ot_SetBuffer(void *buf, s32 size);
void Ot_InitLayers(void);
void Ot_FreeLayers(void);
OtPrim *Ot_NewHead(s32 layer);
void Ot_BuildHeads(s32 layer);
s32 Ot_Align64(s32 size);
# 6 "/src/port/build/gen/src/src/battle/eft_s.c" 2
# 19 "/src/port/build/gen/src/src/battle/eft_s.c"
typedef struct EftSView {
                u8 unk0[0x220];
                EftVec pos;
} EftSView;

extern EftSView * __ptr32 __uptr gBtlCamView;



extern u32 * __ptr32 __uptr volatile gOtCurRead __asm__("gOtCur");
extern EftArcPool * __ptr32 __uptr gEftChain;
extern void * __ptr32 __uptr D_002C3E18[6];

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);
extern f32 EftMath_WrapAngle(f32 angle);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_ToInt(s32 *dst, Vec4 *src);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec3_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec3_Add4(Vec4 *dst, Vec4 *a, Vec4 *b, Vec4 *c, Vec4 *d);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_SetTrans(Mtx44 *m, Vec4 *pos);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern s32 Vu0Cur_ProjectPoints(void *out, Vec4 *pos, s32 count);
extern void ClipVtx_Set(void *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col);
extern void EftGfx_DrawPolyScaledZ(void *verts, s32 layer, s32 a2, s32 a3, s32 front, s32 flip, u64 tex0,
                                   f32 zScale);



extern void EftSpr_DrawRot(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 t0, s32 t1, s32 w, s32 h, s32 s0, u32 size, s32 s2, s32 s3, void *tex);





extern u64 EftVram_AddImage(void *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(void *tex);
extern void EftTexSet_Load4(void *tex, s32 *entry);
extern void BtlTask_SetDead(EftTask *task);
extern void EftObj_SetMtx(s32 obj, Mtx44 *m);
extern void EftObj_SetVisible(s32 obj, s32 show);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern void *BtlTask_CreateChildList(EftTask *task, s32 count, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void EftChar_SetList(s32 side, s32 slot, void *list);
extern void *EftChar_GetList(s32 side, s32 slot);
extern void EftKiObj_Turn(EftTask *task, EftKiProp *w);
extern void EftKiObj_Update(EftTask *task);




void EftKiObj_Reset(EftTask *task) {
    BtlTask_SetDead(task);
}


void EftKiObj_PostUpdateCb(EftTask *task) {
    EftKiObj_PostUpdate(task);
}


void EftKiObj_DrawCb(EftTask *task) {
    EftKiObj_Draw(task);
}



void EftKiObjMgr_Init(EftTask *task, s32 *arg) {
    EftKiPropMgr * __ptr32 __uptr mgr = task->work;
    EftKiPropRes * __ptr32 __uptr res;
    void * __ptr32 __uptr list;

    mgr->res = 0;
    mgr->res = ({ __auto_type __r2l1 = (sizeof(EftKiPropRes)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(mgr->res, 0, sizeof(EftKiPropRes));
    res = mgr->res;
    res->pack = BtlScene_GetCharPackEntry(arg[0], 3);
    res->model = BtlScene_GetPackEntry(res->pack, 1);
    ({ __auto_type __r2l3 = (BtlScene_GetPackEntry(res->pack, 2)); __auto_type __r2l4 = (res->tex); EftTexSet_Load4(__r2l4, __r2l3); });
    list = BtlTask_CreateChildList(task, 10, sizeof(EftKiProp));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftKiObjMgr_Term(EftTask *task) {
    EftKiPropMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->res != 0) {
        ({ __auto_type __r2l5 = (mgr->res); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l6, __r2l5); });
        mgr->res = 0;
    }
}


void EftKiObjMgr_Update(EftTask *task) {
    EftKiPropMgr * __ptr32 __uptr mgr = task->work;

    mgr->res->texReady = 0;
}


void EftKiObj_Create(EftKiPropArg arg) {
    void * __ptr32 __uptr list = EftChar_GetList(arg.owner, 1);

    if (list != 0) {
        BtlTaskList_AddTail(list, D_002C3E18, &arg);
    }
}


void EftKiObj_SetBlock(EftTask *task, EftKiPropBlock *src) {
    if (task != 0 && !(task->flags & 1) && task->cls[0] == EftKiObj_Update) {
        ((EftKiProp * __ptr32 __uptr )task->work)->block = *src;
    }
}


s32 EftKiObj_Step(EftTask *task) {
    EftKiProp * __ptr32 __uptr w = task->work;
    s32 period;

    w->frame++;
    if (w->modelObj == -1) {
        w->flags |= 0x8;
    }
    if (!(w->flags & 0x10)) {
        if (w->flags & 0x2) {
            Vec4_Copy(((Vec4 * __ptr32 __uptr )(&w->prevPos)), ((Vec4 * __ptr32 __uptr )(&w->pos)));
        }
        w->flags |= 0x2;
        Vec3_Add(((Vec4 * __ptr32 __uptr )(&w->pos)), ((Vec4 * __ptr32 __uptr )(&w->pos)), ((Vec4 * __ptr32 __uptr )(&w->vel)));
        w->vel.y += w->gravity;
    }
    period = 360;
    w->spin = EftMath_WrapAngle((f32)(w->frame * (s32)w->spinRate % period) * 0xc90fdap-22f / 0xb40000p-16f);
    if (w->fragTimer <= 0) {
        w->flags |= 0x8;
    }
    EftKiObj_StepFrags(task);
    return 0;
}



void EftKiObj_PostUpdate(EftTask *task) {
    EftKiProp * __ptr32 __uptr w = task->work;

    if (w->flags & 0x40) {
        if (!BtlScene_IsEffectHidden(w->arg.owner, 0)) {
            EftObj_SetVisible(w->modelObj, 1);
        } else {
            EftObj_SetVisible(w->modelObj, 0);
        }
    } else {
        EftObj_SetVisible(w->modelObj, 0);
    }
    if (w->modelObj != -1) {
        if (task->result & 0x3F) {
            w->life = 0;
            if (!(w->flags & 0x10)) {
                Vec3_Copy(((Vec4 * __ptr32 __uptr )(&w->pos)), ((Vec4 * __ptr32 __uptr )(&task->hitPos)));
                EftKiObj_Break(task, &w->pos);
                w->flags |= 0x10;
                w->flags &= ~0x40;
                w->flags &= ~0x80;
            }
        } else if (task->result & 0xC0) {
            if (!(w->flags & 0x4)) {
                EftKiObj_Turn(task, w);
                w->pos.x = task->hitPos.x;
                w->pos.y = task->hitPos.y;
                w->pos.z = task->hitPos.z;
                w->flags |= 0x20;
                task->result &= ~0xC0;
            }
        }
    }
}


void EftKiObj_Draw(EftTask *task) {
    Mtx44 m;
    Mtx44 s;
    EftVec pos;
    EftKiProp * __ptr32 __uptr w = task->work;

    if (w->modelObj != -1) {
        Mtx_StoreIdentity(&m);
        Mtx_StoreIdentity(&s);
        s.m[0][0] = w->scale;
        s.m[1][1] = w->scale;
        s.m[2][2] = w->scale;
        Mtx_Mul(&m, &m, &s);
        ({ __auto_type __r2l7 = (EftMath_WrapAngle(-w->spin)); __auto_type __r2l8 = (&m); __auto_type __r2l9 = (&m); Mtx_RotateX(__r2l9, __r2l8, __r2l7); });
        Vec4_Set(((Vec4 * __ptr32 __uptr )(&pos)), w->pos.x, w->pos.y, w->pos.z, 0x800000p-23f);
        Mtx_SetTrans(&m, ((Vec4 * __ptr32 __uptr )(&pos)));
        EftObj_SetMtx(w->modelObj, &m);
        if (!BtlScene_IsEffectHidden(w->arg.objId, 0)) {
            EftKiObj_DrawFrags(task);
        }
    }
}



void EftKiObj_Break(EftTask *task, EftVec *pos) {
    EftKiProp * __ptr32 __uptr w = task->work;
    EftKiPropFrag * __ptr32 __uptr f;
    s32 i;

    f = w->frag;
    for (i = 0; i < 5; i++) {
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&f->pos)), ((Vec4 * __ptr32 __uptr )(pos)));
        f->vel.x = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f - 0x800000p-23f;
        f->vel.y = -((f32)Port_Rand() / 0xffffffp7f);
        f->vel.z = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f - 0x800000p-23f;
        f->vel.w = 0x800000p-23f;
        Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&f->vel)), ((Vec4 * __ptr32 __uptr )(&f->vel)));
        Vec3_Scale(((Vec4 * __ptr32 __uptr )(&f->vel)), ((Vec4 * __ptr32 __uptr )(&f->vel)), 0x800000p-21f);
        f->vel.y *= 0xa66666p-23f;
        f->vel.w = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-24f + 0x800000p-24f;
        f++;
    }
    w->flags |= 0x100;
}


void EftKiObj_StepFrags(EftTask *task) {
    EftKiProp * __ptr32 __uptr w = task->work;
    EftKiPropFrag * __ptr32 __uptr f;
    s32 i;

    if (w->flags & 0x100) {
        f = w->frag;
        w->fragTimer--;
        if (w->fragTimer <= 0) {
            w->fragTimer = 0;
            w->flags &= ~0x100;
        } else {
            for (i = 0; i < 5; i++) {
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&f->pos)), ((Vec4 * __ptr32 __uptr )(&f->pos)), ((Vec4 * __ptr32 __uptr )(&f->vel)));
                f->vel.y += w->gravity;
                f++;
            }
        }
    }
}


void EftKiObj_DrawFrags(EftTask *task) {
    EftKiProp * __ptr32 __uptr w = task->work;
    EftKiPropFrag * __ptr32 __uptr f;
    s32 i;

    f = w->frag;
    if (w->flags & 0x100) {
        for (i = 0; i < 5; i++, f++) {
            EftSpr_DrawRot(0x80, 0x80, 0x80, 0x80, f->pos.x, f->pos.y, f->pos.z, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, w->spin, 0, 0, 0x40, 0x40, 0, (u32)(w->scale * 0xccccccp-25f * 0x800000p-11f * f->vel.w), 0, 0, w->tex);

        }
    }
}




void EftChain_SetTex(EftArc *w, EftArcTexSet *set, s32 a, s32 b) {
    w->texA = ((EftSTexEntry * __ptr32 __uptr )set)[a];
    w->texB = ((EftSTexEntry * __ptr32 __uptr )set)[b];
    w->arg.texIdx = b;
}


void EftChain_BuildTex(EftArc *dst, EftArc *src) {
    s32 one = 1;

    if (!(src->arg.texSet->built & (one << src->arg.texIdx))) {
        dst->tex0 = EftVram_AddImage(&dst->texA, 1, 0);
        dst->tex0 |= (u64)EftVram_AddClut(&dst->texB) << 37;
        src->arg.texSet->entry[src->arg.texIdx].tex0 = dst->tex0;
        src->arg.texSet->built |= one << src->arg.texIdx;
    } else {
        dst->tex0 = src->arg.texSet->entry[src->arg.texIdx].tex0;
    }
}


void EftChain_SetKey(EftArcKey *out, EftArc *w, s32 key) {
    EftVec a;
    EftVec b;
    EftVec c;
    EftArcKeys * __ptr32 __uptr keys = w->arg.keys;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    s32 j;

    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&out->colBase)), ((Vec4 * __ptr32 __uptr )(&keys->colBase[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&out->colRange)), ((Vec4 * __ptr32 __uptr )(&keys->colRange[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&out->col2Base)), ((Vec4 * __ptr32 __uptr )(&keys->col2Base[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&out->col2Range)), ((Vec4 * __ptr32 __uptr )(&keys->col2Range[key])));
    for (j = 0; j < 2; j++) {
        a.v[j] = keys->mulR[key][j];
        b.v[j] = keys->mulG[key][j];
        c.v[j] = keys->mulB[key][j];
    }
    out->mulBase[0] = a.v[0];
    out->mulBase[1] = b.v[0];
    out->mulBase[2] = c.v[0];
    out->mulRange[0] = a.v[1] - a.v[0];
    out->mulRange[1] = b.v[1] - b.v[0];
    out->mulRange[2] = c.v[1] - c.v[0];
    out->mulTime = keys->mulTime[key] * 0xf00000p-19f;
    out->spawnWait = p->r0[key] * 0xf00000p-19f;
    out->f60 = p->r1[key] * 0xc90fdap-22f;
    out->f64 = p->r2[key] * 0xc90fdap-22f;
    out->f68 = p->r3[key] * 0xc90fdap-22f;
    out->f6C = p->r4[key] * 0xc90fdap-22f;
    out->f70 = p->r5[key] * 0xc90fdap-22f;
    out->f74 = p->r6[key] * 0xc90fdap-22f;
    out->nodeCount = p->r7[key];
    out->growRate = p->r8[key];
    out->shrinkRate = p->r9[key];
    out->lifeBase = p->r10[key] * 0xf00000p-19f;
    out->lifeRange = p->r11[key] * 0xf00000p-19f;
    out->f8C = p->r12[key];
    out->widthBase = p->r13[key];
    out->widthRange = p->r14[key];
    a.v[0] = p->r15[key];
    a.v[1] = p->r16[key];
    out->pulseBase = a.v[0];
    out->pulseRange = a.v[1] - a.v[0];
    out->pulseTime = p->r17[key] * 0xf00000p-19f;
    out->fA4 = p->r18[key];
    out->endWidth = p->r19[key];
    out->endAlpha = p->r20[key];
    out->radBase = p->r21[key];
    out->radRange = p->r22[key];
    out->rad2Base = p->r23[key];
    out->rad2Range = p->r24[key];
    out->jitter = p->r25[key];
    out->fC4 = p->r26[key];
    out->turnBase = p->r27[key];
    out->turnRange = p->r28[key];
    out->stepXBase = p->r29[key] * 0xc90fdap-22f;
    out->stepXRange = p->r30[key] * 0xc90fdap-22f;
    out->stepYBase = p->r31[key] * 0xc90fdap-22f;
    out->stepYRange = p->r32[key] * 0xc90fdap-22f;
    out->crawlXBase = p->r33[key] * 0xc90fdap-22f;
    out->crawlXRange = p->r34[key] * 0xc90fdap-22f;
    out->crawlYBase = p->r35[key] * 0xc90fdap-22f;
    out->crawlYRange = p->r36[key] * 0xc90fdap-22f;
    out->fadeIn = p->r37[key] * 0xf00000p-19f;
    out->fadeOut = p->r38[key] * 0xf00000p-19f;
}
# 417 "/src/port/build/gen/src/src/battle/eft_s.c"
void EftChain_BlendKeys(EftArc *w) {
    EftVec d;
    EftVec a;
    EftVec b;
    EftVec c;
    EftArcKey * __ptr32 __uptr out = &w->cur;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcKeys * __ptr32 __uptr keys = w->arg.keys;
    f32 t;
    f32 mid;
    s32 k0;
    s32 k1;
    s32 j;

    t = w->keyT;
    mid = w->keyMid;
    if (t < mid) {
        t = t / mid;
        k0 = 0;
        k1 = 1;
    } else {
        t = (t - mid) / (w->keyEnd - mid);
        k0 = 1;
        k1 = 2;
    }
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&keys->colBase[k1])), ((Vec4 * __ptr32 __uptr )(&keys->colBase[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&out->colBase)), ((Vec4 * __ptr32 __uptr )(&keys->colBase[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&keys->colRange[k1])), ((Vec4 * __ptr32 __uptr )(&keys->colRange[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&out->colRange)), ((Vec4 * __ptr32 __uptr )(&keys->colRange[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&keys->col2Base[k1])), ((Vec4 * __ptr32 __uptr )(&keys->col2Base[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&out->col2Base)), ((Vec4 * __ptr32 __uptr )(&keys->col2Base[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&keys->col2Range[k1])), ((Vec4 * __ptr32 __uptr )(&keys->col2Range[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&out->col2Range)), ((Vec4 * __ptr32 __uptr )(&keys->col2Range[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    for (j = 0; j < 2; j++) {
        d.v[0] = keys->mulR[k1][j] - keys->mulR[k0][j];
        d.v[1] = keys->mulG[k1][j] - keys->mulG[k0][j];
        d.v[2] = keys->mulB[k1][j] - keys->mulB[k0][j];
        a.v[j] = keys->mulR[k0][j] + d.v[0] * t;
        b.v[j] = keys->mulG[k0][j] + d.v[1] * t;
        c.v[j] = keys->mulB[k0][j] + d.v[2] * t;
    }
    out->mulBase[0] = a.v[0];
    out->mulBase[1] = b.v[0];
    out->mulBase[2] = c.v[0];
    out->mulRange[0] = a.v[1] - a.v[0];
    out->mulRange[1] = b.v[1] - b.v[0];
    out->mulRange[2] = c.v[1] - c.v[0];
    d.v[0] = keys->mulTime[k1] - keys->mulTime[k0];
    out->mulTime = (keys->mulTime[k0] + d.v[0] * t) * 0xf00000p-19f;
    d.v[0] = (p->r0[k1]) - (p->r0[k0]);
    out->spawnWait = ((p->r0[k0]) + d.v[0] * t) * 0xf00000p-19f;
    d.v[0] = (p->r1[k1]) - (p->r1[k0]);
    d.v[1] = (p->r2[k1]) - (p->r2[k0]);
    out->f60 = ((p->r1[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    out->f64 = ((p->r2[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    d.v[0] = (p->r3[k1]) - (p->r3[k0]);
    d.v[1] = (p->r4[k1]) - (p->r4[k0]);
    out->f68 = ((p->r3[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    out->f6C = ((p->r4[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    d.v[0] = (p->r5[k1]) - (p->r5[k0]);
    d.v[1] = (p->r6[k1]) - (p->r6[k0]);
    out->f70 = ((p->r5[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    out->f74 = ((p->r6[k0]) + d.v[0] * t) * 0xc90fdap-22f;
    d.v[0] = (p->r7[k1]) - (p->r7[k0]);
    d.v[1] = (p->r8[k1]) - (p->r8[k0]);
    d.v[2] = (p->r9[k1]) - (p->r9[k0]);
    out->nodeCount = (p->r7[k0]) + d.v[0] * t;
    out->growRate = (p->r8[k0]) + d.v[1] * t;
    out->shrinkRate = (p->r9[k0]) + d.v[2] * t;
    d.v[0] = (p->r10[k1]) - (p->r10[k0]);
    d.v[1] = (p->r11[k1]) - (p->r11[k0]);
    d.v[2] = (p->r12[k1]) - (p->r12[k0]);
    out->lifeBase = ((p->r10[k0]) + d.v[0] * t) * 0xf00000p-19f;
    out->lifeRange = ((p->r11[k0]) + d.v[1] * t) * 0xf00000p-19f;
    out->f8C = (p->r12[k0]) + d.v[2] * t;
    d.v[0] = (p->r13[k1]) - (p->r13[k0]);
    d.v[1] = (p->r14[k1]) - (p->r14[k0]);
    out->widthBase = (p->r13[k0]) + d.v[0] * t;
    out->widthRange = (p->r14[k0]) + d.v[1] * t;
    d.v[0] = (p->r15[k1]) - (p->r15[k0]);
    d.v[1] = (p->r16[k1]) - (p->r16[k0]);
    d.v[2] = (p->r17[k1]) - (p->r17[k0]);
    a.v[0] = (p->r15[k0]) + d.v[0] * t;
    a.v[1] = (p->r16[k0]) + d.v[1] * t;
    out->pulseBase = a.v[0];
    out->pulseRange = a.v[1] - a.v[0];
    out->pulseTime = ((p->r17[k0]) + d.v[2] * t) * 0xf00000p-19f;
    d.v[0] = (p->r18[k1]) - (p->r18[k0]);
    d.v[1] = (p->r19[k1]) - (p->r19[k0]);
    d.v[2] = (p->r9[k1]) - (p->r9[k0]);
    out->fA4 = (p->r18[k0]) + d.v[0] * t;
    out->endWidth = (p->r19[k0]) + d.v[1] * t;
    out->endAlpha = (p->r20[k0]) + d.v[2] * t;
    d.v[0] = (p->r21[k1]) - (p->r21[k0]);
    d.v[1] = (p->r22[k1]) - (p->r22[k0]);
    d.v[2] = (p->r23[k1]) - (p->r23[k0]);
    d.v[3] = (p->r24[k1]) - (p->r24[k0]);
    out->radBase = (p->r21[k0]) + d.v[0] * t;
    out->radRange = (p->r22[k0]) + d.v[1] * t;
    out->rad2Base = (p->r23[k0]) + d.v[2] * t;
    out->rad2Range = (p->r24[k0]) + d.v[3] * t;
    d.v[0] = (p->r25[k1]) - (p->r25[k0]);
    d.v[1] = (p->r26[k1]) - (p->r26[k0]);
    out->jitter = (p->r25[k0]) + d.v[0] * t;
    out->fC4 = (p->r26[k0]) + d.v[1] * t;
    d.v[0] = (p->r27[k1]) - (p->r27[k0]);
    d.v[1] = (p->r28[k1]) - (p->r28[k0]);
    out->turnBase = (p->r27[k0]) + d.v[0] * t;
    out->turnRange = (p->r28[k0]) + d.v[1] * t;
    d.v[0] = (p->r29[k1]) - (p->r29[k0]);
    d.v[1] = (p->r30[k1]) - (p->r30[k0]);
    d.v[2] = (p->r31[k1]) - (p->r31[k0]);
    d.v[3] = (p->r32[k1]) - (p->r32[k0]);
    out->stepXBase = (p->r29[k0]) + d.v[0] * t;
    out->stepXRange = (p->r30[k0]) + d.v[1] * t;
    out->stepYBase = (p->r31[k0]) + d.v[2] * t;
    out->stepYRange = (p->r32[k0]) + d.v[3] * t;
    d.v[0] = (p->r33[k1]) - (p->r33[k0]);
    d.v[1] = (p->r34[k1]) - (p->r34[k0]);
    d.v[2] = (p->r35[k1]) - (p->r35[k0]);
    d.v[3] = (p->r36[k1]) - (p->r36[k0]);
    out->crawlXBase = (p->r33[k0]) + d.v[0] * t;
    out->crawlXRange = (p->r34[k0]) + d.v[1] * t;
    out->crawlYBase = (p->r35[k0]) + d.v[2] * t;
    out->crawlYRange = (p->r36[k0]) + d.v[3] * t;
    d.v[0] = (p->r37[k1]) - (p->r37[k0]);
    d.v[1] = (p->r38[k1]) - (p->r38[k0]);
    out->fadeIn = ((p->r37[k0]) + d.v[0] * t) * 0xf00000p-19f;
    out->fadeOut = ((p->r38[k0]) + d.v[1] * t) * 0xf00000p-19f;
}







s32 EftChain_AllocNodes(EftArcChain *ch, s32 count) {
    s32 n = 0;
    EftArcNode * __ptr32 __uptr prev = 0;
    s32 tries = 0;
    s32 idx = gEftChain->cursor;
    EftArcNode * __ptr32 __uptr node;

    for (; tries < 500; tries++) {
        node = (EftArcNode * __ptr32 __uptr )(idx * sizeof(EftArcNode) + (u32)gEftChain->node);
        if (node->flags == 0) {
            memset(node, 0, sizeof(EftArcNode));
            if (prev == 0) {
                ch->head = node;
            } else {
                prev->next = node;
            }
            gEftChain->cursor = idx + 1;
            prev = node;
            if (gEftChain->cursor >= 500) {
                gEftChain->cursor = 0;
            }
            n++;
            if (n >= count) {
                break;
            }
        }
        idx++;
        if (idx >= 500) {
            idx = 0;
        }
    }
    ch->count = n;
    return 1;
}


void EftChain_FreeNodes(EftArcChain *ch) {
    EftArcNode * __ptr32 __uptr * __ptr32 __uptr link = &ch->head;
    EftArcNode * __ptr32 __uptr node;

    while (*link != 0) {
        node = *link;
        link = &node->next;
        node->flags = 0;
    }
    ch->head = 0;
}




void EftChain_InitStrand(EftTask *task, EftArcChain *ch) {
    Mtx44 m;
    Mtx44 base;
    EftVec dir;
    EftVec d;
    EftVec prev;
    EftArc * __ptr32 __uptr w = task->work;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    EftArcNode * __ptr32 __uptr n;
    EftArcNode * __ptr32 __uptr * __ptr32 __uptr link;
    s32 i = 0;
    f32 r;
    f32 step;

    r = key->radBase + key->radRange * ((f32)Port_Rand() / 0xffffffp7f);
    step = key->rad2Base + key->rad2Range * ((f32)Port_Rand() / 0xffffffp7f);
    step = (step - r) / (f32)ch->count;
    ch->radStep = step;
    r *= w->arg.scale;
    step *= w->arg.scale;
    Mtx_StoreIdentity(&base);
    link = &ch->head;
    while (*link != 0) {
        n = *link;
        n->flags |= 1;
        Vec4_Set(((Vec4 * __ptr32 __uptr )(&dir)), 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
        Mtx_RotateX(&m, &base, ch->rotX);
        Mtx_RotateY(&m, &m, ch->rotY);
        Mtx_RotateZ(&m, &m, ch->rotZ);
        Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&dir)), &m, ((Vec4 * __ptr32 __uptr )(&dir)));
        if (w->flags & 0x20) {
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&dir)), &w->mtx, ((Vec4 * __ptr32 __uptr )(&dir)));
        }
        n->radius = r;
        Vec3_Scale(((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&dir)), r);
        n->pos.w = 0x800000p-23f;
        if (i == 0) {
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&n->jit)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            n->amp = 0x0p0f;
        } else {
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&prev)));
            d.w = 0x800000p-23f;
            n->amp = Port_sqrtf(Vec3_Dot(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)))) * key->jitter;
            n->jit.x = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
            n->jit.y = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
            n->jit.z = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
            n->jit.w = 0x800000p-23f;
        }
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&prev)), ((Vec4 * __ptr32 __uptr )(&n->pos)));
        n->widthA = key->widthBase + key->widthRange * ((f32)Port_Rand() / 0xffffffp7f);
        n->widthB = key->widthBase + key->widthRange * ((f32)Port_Rand() / 0xffffffp7f);
        if (i == 0 || n->next == 0) {
            n->widthA *= 0xccccccp-26f;
            n->widthB *= 0xccccccp-26f;
        }
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&n->color)), ((Vec4 * __ptr32 __uptr )(&ch->color)));
        r += step;
        i++;
        ch->rotX += ch->stepX;
        ch->rotX = EftMath_WrapAngle(ch->rotX);
        ch->rotY += ch->stepY;
        ch->rotY = EftMath_WrapAngle(ch->rotY);
        link = &n->next;
    }
    Vec3_Copy(((Vec4 * __ptr32 __uptr )(&ch->drift)), ((Vec4 * __ptr32 __uptr )(&d)));
}





void EftChain_UpdateStrand(EftTask *task, EftArcChain *ch) {
    Mtx44 m;
    EftVec old;
    EftVec d;
    EftVec dir;
    EftArc * __ptr32 __uptr w = task->work;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    EftArcNode * __ptr32 __uptr n;
    EftArcNode * __ptr32 __uptr next;
    EftArcNode * __ptr32 __uptr * __ptr32 __uptr link;
    s32 i = 0;
    f32 fi;

    link = &ch->head;
    while (*link != 0) {
        n = *link;
        fi = (f32)i;
        next = n->next;
        if (fi < ch->shown) {
            n->flags |= 2;
        } else {
            n->flags &= ~2;
        }
        if (ch->flags & 0x2) {
            if (p->kind == 1) {
                if (next != 0) {
                    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&next->pos)));
                    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&n->jit)), ((Vec4 * __ptr32 __uptr )(&next->jit)));
                } else {
                    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&old)), ((Vec4 * __ptr32 __uptr )(&n->pos)));
                    Vec4_Set(((Vec4 * __ptr32 __uptr )(&dir)), 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
                    Mtx_StoreIdentity(&m);
                    Mtx_RotateX(&m, &m, ch->rotX);
                    Mtx_RotateY(&m, &m, ch->rotY);
                    Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&dir)), &m, ((Vec4 * __ptr32 __uptr )(&dir)));
                    Vec3_Scale(((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&dir)), n->radius);
                    n->pos.w = 0x800000p-23f;
                    Vec3_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&old)), ((Vec4 * __ptr32 __uptr )(&n->pos)));
                    d.w = 0x800000p-23f;
                    n->amp = Port_sqrtf(Vec3_Dot(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)))) * key->jitter;
                    n->jit.x = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                    n->jit.y = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                    n->jit.z = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                    n->jit.w = 0x800000p-23f;
                    ch->rotX += ch->crawlX;
                    ch->rotY = EftMath_WrapAngle(ch->rotX) + ch->crawlY;
                    ch->rotY = EftMath_WrapAngle(ch->rotY);
                }
            } else {
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&ch->drift)));
                n->jit.x = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                n->jit.y = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                n->jit.z = n->amp * (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f));
                n->jit.w = 0x800000p-23f;
            }
        }
        Vec3_Add4(((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&w->arg.pos)), ((Vec4 * __ptr32 __uptr )(&ch->pos)), ((Vec4 * __ptr32 __uptr )(&n->pos)), ((Vec4 * __ptr32 __uptr )(&n->jit)));
        n->world.w = 0x800000p-23f;
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&n->color)), ((Vec4 * __ptr32 __uptr )(&ch->color)));
        n->color.w *= ch->alpha;
        if (n->color.w > 0xff0000p-16f) {
            n->color.w = 0xff0000p-16f;
        }
        if (p->kind == 0 || p->kind == 2) {
            if (ch->shown - 0x800000p-23f <= fi) {
                n->color.w *= 0x0p0f;
            } else if (ch->shown - 0x800000p-22f <= fi) {
                n->color.w *= 0x800000p-24f;
            }
        }
        i++;
        link = &n->next;
    }
}


typedef struct EftSScr {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftSScr;


typedef struct EftSXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftSXyzf;

typedef struct EftSGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftSXyzf xyz;
} EftSGsVtx;


typedef struct EftArcPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftSGsVtx v[4];
} EftArcPkt;


typedef struct EftSClipVtx {
               f32 pos[4];
               f32 st[4];
               f32 col[4];
} EftSClipVtx;


static inline void EftChain_OtAdd(OtPrim *p, s32 z, s32 layer) {
    OtEntry * __ptr32 __uptr e;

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



void EftChain_DrawStrand(EftArc *w, EftArc *w2, EftArcChain *ch) {
    EftVec uv[4] = { { { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } }, { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } } };
    EftVec quad[4];
    EftVec prevEnd[2];
    EftVec st[4];
    EftVec cam;
    EftVec side;
    EftVec toCam;
    EftVec offA;
    EftVec offB;
    EftSScr scr[4];
    s32 colA[4];
    s32 colB[4];
    EftArcParam * __ptr32 __uptr p;
    s32 first;
    EftArcNode * __ptr32 __uptr * __ptr32 __uptr link;
    EftArcNode * __ptr32 __uptr n;
    EftArcNode * __ptr32 __uptr next;
    EftArcPkt * __ptr32 __uptr pkt;
    s32 z;
    s32 j;

    first = 1;
    p = w->arg.param;
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cam)), ((Vec4 * __ptr32 __uptr )(&gBtlCamView->pos)));
    for (link = &ch->head; *link != 0; link = &n->next) {
        n = *link;
        next = n->next;
        if (next != 0 && (n->flags & 2)) {
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&n->world)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&toCam)), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&cam)));
            Vec3_Cross(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&toCam)));
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
            if (first) {
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offA)), ((Vec4 * __ptr32 __uptr )(&side)), n->widthA * ch->width);
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offB)), ((Vec4 * __ptr32 __uptr )(&side)), n->widthB * ch->width);
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&quad[0])), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&offA)));
                Vec3_Sub(((Vec4 * __ptr32 __uptr )(&quad[1])), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&offB)));
            } else {
                Vec3_Copy(((Vec4 * __ptr32 __uptr )(&quad[0])), ((Vec4 * __ptr32 __uptr )(&prevEnd[0])));
                Vec3_Copy(((Vec4 * __ptr32 __uptr )(&quad[1])), ((Vec4 * __ptr32 __uptr )(&prevEnd[1])));
            }
            first = 0;
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offA)), ((Vec4 * __ptr32 __uptr )(&side)), next->widthA * ch->width);
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offB)), ((Vec4 * __ptr32 __uptr )(&side)), next->widthB * ch->width);
            Vec3_Add(((Vec4 * __ptr32 __uptr )(&quad[2])), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&offA)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&quad[3])), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&offB)));
            Vec3_Copy(((Vec4 * __ptr32 __uptr )(&prevEnd[0])), ((Vec4 * __ptr32 __uptr )(&quad[2])));
            Vec3_Copy(((Vec4 * __ptr32 __uptr )(&prevEnd[1])), ((Vec4 * __ptr32 __uptr )(&quad[3])));
            if (Vu0Cur_ProjectPoints(scr, ((Vec4 * __ptr32 __uptr )(quad)), 4) != 0) {
                pkt = (EftArcPkt * __ptr32 __uptr )gOtCurRead;
                gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
                if (pkt == 0) {
                    return;
                }
                if (p->layer < 2) {
                    pkt->prim = 0x5C;
                    pkt->tag = 0x20000008;
                    pkt->vif0 = 0x10000000;
                    pkt->vif1 = 0x50000008;
                    pkt->gif0 = 0xE400000000008001;
                    pkt->gif1 = 0x42142142142160;
                    pkt->next = 0;
                } else {
                    pkt->prim = 0x25C;
                    pkt->tag = 0x20000008;
                    pkt->vif0 = 0x10000000;
                    pkt->vif1 = 0x50000008;
                    pkt->gif0 = 0xE400000000008001;
                    pkt->gif1 = 0x42142142142170;
                    pkt->next = 0;
                }
                for (j = 0; j < 4; j++) {
                    f32 q = 0x800000p-23f / (f32)scr[j].w;

                    Vec3_Scale(((Vec4 * __ptr32 __uptr )(&st[j])), ((Vec4 * __ptr32 __uptr )(&uv[j])), q);
                }
                Vec4_ToInt(colA, ((Vec4 * __ptr32 __uptr )(&n->color)));
                Vec4_ToInt(colB, ((Vec4 * __ptr32 __uptr )(&next->color)));
                z = (scr[0].z + scr[2].z + (scr[3].z + scr[1].z)) >> 10;
                if (w2->flags & 0x10) {
                    for (j = 3; j >= 0; j--) {
                        scr[j].z = 0xFFFFFF;
                    }
                }
                pkt->v[0].rgba[0] = colA[0];
                pkt->v[0].rgba[1] = colA[1];
                pkt->v[0].rgba[2] = colA[2];
                pkt->v[0].rgba[3] = colA[3];
                pkt->v[0].q = st[0].z;
                pkt->v[1].rgba[0] = colA[0];
                pkt->v[1].rgba[1] = colA[1];
                pkt->v[1].rgba[2] = colA[2];
                pkt->v[1].rgba[3] = colA[3];
                pkt->v[1].q = st[1].z;
                pkt->v[2].rgba[0] = colB[0];
                pkt->v[2].rgba[1] = colB[1];
                pkt->v[2].rgba[2] = colB[2];
                pkt->v[2].rgba[3] = colB[3];
                pkt->v[2].q = st[2].z;
                pkt->v[3].rgba[0] = colB[0];
                pkt->v[3].rgba[1] = colB[1];
                pkt->v[3].rgba[2] = colB[2];
                pkt->v[3].rgba[3] = colB[3];
                pkt->v[3].q = st[3].z;
                pkt->v[0].s = st[0].x;
                pkt->v[0].t = st[0].y;
                pkt->v[1].s = st[1].x;
                pkt->v[1].t = st[1].y;
                pkt->v[2].s = st[2].x;
                pkt->v[2].t = st[2].y;
                pkt->v[3].s = st[3].x;
                pkt->v[3].t = st[3].y;
                pkt->v[0].xyz.x = scr[0].x;
                pkt->v[0].xyz.y = scr[0].y;
                pkt->v[0].xyz.z = scr[0].z;
                pkt->v[0].xyz.f = 0xFF;
                pkt->v[1].xyz.x = scr[1].x;
                pkt->v[1].xyz.y = scr[1].y;
                pkt->v[1].xyz.z = scr[1].z;
                pkt->v[1].xyz.f = 0xFF;
                pkt->v[2].xyz.x = scr[2].x;
                pkt->v[2].xyz.y = scr[2].y;
                pkt->v[2].xyz.z = scr[2].z;
                pkt->v[2].xyz.f = 0xFF;
                pkt->v[3].xyz.x = scr[3].x;
                pkt->v[3].xyz.y = scr[3].y;
                pkt->v[3].xyz.z = scr[3].z;
                pkt->v[3].xyz.f = 0xFF;
                pkt->tex0 = w2->tex0;
                EftChain_OtAdd((OtPrim * __ptr32 __uptr )pkt, z, p->layer);
            }
        }
    }
}


void EftChain_DrawStrandClipped(EftArc *w, EftArc *w2, EftArcChain *ch) {
    EftVec uv[4] = { { { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } }, { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } } };
    EftVec quad[4];
    EftVec prevEnd[2];
    EftVec cam;
    EftVec side;
    EftVec toCam;
    EftVec offA;
    EftVec offB;
    EftVec col[4];
    EftSClipVtx poly[9];
    EftArcParam * __ptr32 __uptr p;
    s32 first;
    EftArcNode * __ptr32 __uptr * __ptr32 __uptr link;
    EftArcNode * __ptr32 __uptr n;
    EftArcNode * __ptr32 __uptr next;
    s32 j;

    first = 1;
    p = w->arg.param;
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cam)), ((Vec4 * __ptr32 __uptr )(&gBtlCamView->pos)));
    for (link = &ch->head; *link != 0; link = &n->next) {
        n = *link;
        next = n->next;
        if (next != 0 && (n->flags & 2)) {
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&n->world)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&toCam)), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&cam)));
            Vec3_Cross(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&toCam)));
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
            if (first) {
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offA)), ((Vec4 * __ptr32 __uptr )(&side)), n->widthA * ch->width);
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offB)), ((Vec4 * __ptr32 __uptr )(&side)), n->widthB * ch->width);
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&quad[0])), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&offA)));
                Vec3_Sub(((Vec4 * __ptr32 __uptr )(&quad[1])), ((Vec4 * __ptr32 __uptr )(&n->world)), ((Vec4 * __ptr32 __uptr )(&offB)));
            } else {
                Vec3_Copy(((Vec4 * __ptr32 __uptr )(&quad[0])), ((Vec4 * __ptr32 __uptr )(&prevEnd[0])));
                Vec3_Copy(((Vec4 * __ptr32 __uptr )(&quad[1])), ((Vec4 * __ptr32 __uptr )(&prevEnd[1])));
            }
            first = 0;
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offA)), ((Vec4 * __ptr32 __uptr )(&side)), next->widthA * ch->width);
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&offB)), ((Vec4 * __ptr32 __uptr )(&side)), next->widthB * ch->width);
            Vec3_Add(((Vec4 * __ptr32 __uptr )(&quad[2])), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&offA)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&quad[3])), ((Vec4 * __ptr32 __uptr )(&next->world)), ((Vec4 * __ptr32 __uptr )(&offB)));
            Vec3_Copy(((Vec4 * __ptr32 __uptr )(&prevEnd[0])), ((Vec4 * __ptr32 __uptr )(&quad[2])));
            Vec3_Copy(((Vec4 * __ptr32 __uptr )(&prevEnd[1])), ((Vec4 * __ptr32 __uptr )(&quad[3])));
            Vec4_Copy(((Vec4 * __ptr32 __uptr )(&col[0])), ((Vec4 * __ptr32 __uptr )(&n->color)));
            Vec4_Copy(((Vec4 * __ptr32 __uptr )(&col[1])), ((Vec4 * __ptr32 __uptr )(&n->color)));
            Vec4_Copy(((Vec4 * __ptr32 __uptr )(&col[2])), ((Vec4 * __ptr32 __uptr )(&next->color)));
            Vec4_Copy(((Vec4 * __ptr32 __uptr )(&col[3])), ((Vec4 * __ptr32 __uptr )(&next->color)));
            for (j = 0; j < 2; j++) {
                ClipVtx_Set(&poly[0], ((Vec4 * __ptr32 __uptr )(&quad[j])), ((Vec4 * __ptr32 __uptr )(&uv[j])), ((Vec4 * __ptr32 __uptr )(&col[j])));
                ClipVtx_Set(&poly[1], ((Vec4 * __ptr32 __uptr )(&quad[j + 1])), ((Vec4 * __ptr32 __uptr )(&uv[j + 1])), ((Vec4 * __ptr32 __uptr )(&col[j + 1])));
                ClipVtx_Set(&poly[2], ((Vec4 * __ptr32 __uptr )(&quad[j + 2])), ((Vec4 * __ptr32 __uptr )(&uv[j + 2])), ((Vec4 * __ptr32 __uptr )(&col[j + 2])));
                EftGfx_DrawPolyScaledZ(poly, p->layer, 0, 0, (w2->flags >> 4) & 1, 0, w2->tex0, 0x800000p-23f);
            }
        }
    }
}




s32 EftChain_StartStrand(EftTask *task, EftArcChain *ch) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    f32 r;
    f32 life;
    f32 cx;
    f32 cy;

    ch->head = 0;
    EftChain_AllocNodes(ch, w->nodeCount);
    if (ch->count < 3) {
        EftChain_FreeNodes(ch);
        return 0;
    }
    ch->flags |= 0x1;
    life = key->lifeBase + key->lifeRange * ((f32)Port_Rand() / 0xffffffp7f);
    ch->time = 0x0p0f;
    ch->life = life;
    ch->f7C = life * key->f8C;
    ch->endAt = life * key->fA4;
    ch->fadeAt = life - key->fadeOut;
    if (key->shrinkRate <= ch->time) {
        ch->flags |= 0x4;
    } else {
        r = (f32)ch->count / key->shrinkRate;
        ch->shrinkAt = life - r;
    }
    ch->shown = 0x0p0f;
    ch->width = 0x800000p-23f;
    r = ((f32)Port_Rand() / 0xffffffp7f);
    ch->colA.x = key->colBase.x + key->colRange.x * r;
    ch->colA.y = key->colBase.y + key->colRange.y * r;
    ch->colA.z = key->colBase.z + key->colRange.z * r;
    ch->colA.w = key->colBase.w + key->colRange.w * r;
    r = ((f32)Port_Rand() / 0xffffffp7f);
    ch->colB.x = key->col2Base.x + key->col2Range.x * r;
    ch->colB.y = key->col2Base.y + key->col2Range.y * r;
    ch->colB.z = key->col2Base.z + key->col2Range.z * r;
    ch->colB.w = key->col2Base.w + key->col2Range.w * r;
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&ch->colB)), ((Vec4 * __ptr32 __uptr )(&ch->colB)), ((Vec4 * __ptr32 __uptr )(&ch->colA)));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->colA)));
    if (p->kind == 2) {
        f32 a;
        f32 b;

        a = key->f60 + key->f64 * ((f32)Port_Rand() / 0xffffffp7f);
        b = key->f70 + key->f74 * ((f32)Port_Rand() / 0xffffffp7f);
        ch->rotX = a;
        ch->rotX = EftMath_WrapAngle(ch->rotX);
        ch->rotY = 0x0p0f;
        ch->rotZ = w->rotZ;
        w->rotZ += b;
        w->rotZ = EftMath_WrapAngle(w->rotZ);
    } else {
        ch->rotX = w->rotX[w->slot];
        ch->rotY = w->rotY[w->slot];
        ch->rotZ = w->rotZ;
    }
    if (!(w->slot & 1)) {
        ch->stepX = key->stepXBase + key->stepXRange * ((f32)Port_Rand() / 0xffffffp7f);
        ch->stepY = key->stepYBase + key->stepYRange * ((f32)Port_Rand() / 0xffffffp7f);
    } else {
        ch->stepX = -(key->stepXBase + key->stepXRange * ((f32)Port_Rand() / 0xffffffp7f));
        ch->stepY = -(key->stepYBase + key->stepYRange * ((f32)Port_Rand() / 0xffffffp7f));
    }
    EftChain_InitStrand(task, ch);
    cx = key->crawlXBase + key->crawlXRange * ((f32)Port_Rand() / 0xffffffp7f);
    cy = key->crawlYBase + key->crawlYRange * ((f32)Port_Rand() / 0xffffffp7f);
    if (!(w->slot & 1)) {
        ch->crawlX = cx;
        ch->crawlY = cy;
    } else {
        ch->crawlX = -cx;
        ch->crawlY = -cy;
    }
    r = key->turnBase + key->turnRange * ((f32)Port_Rand() / 0xffffffp7f);
    ch->crawlX *= r;
    ch->crawlY *= r;
    Vec3_Scale(((Vec4 * __ptr32 __uptr )(&ch->drift)), ((Vec4 * __ptr32 __uptr )(&ch->drift)), r);
    switch (p->offsetMode) {
    case 0:
        ch->flags |= 0x100;
        break;
    case 1:
        if (!(Port_Rand() & 1)) {
            ch->flags |= 0x100;
        }
        break;
    case 2:
        break;
    }
    ch->fadeIn = key->fadeIn;
    if (ch->fadeIn <= 0x0p0f) {
        ch->flags |= 0x10;
    }
    ch->fadeOut = key->fadeOut;
    if (ch->fadeOut <= 0x0p0f) {
        ch->flags |= 0x20;
    } else {
        ch->fadeOutT = ch->fadeOut;
    }
    Vec3_Scale(((Vec4 * __ptr32 __uptr )(&ch->drift)), ((Vec4 * __ptr32 __uptr )(&ch->drift)), 0x800000p-23f);
    w->live++;
    return 1;
}



void EftChain_UpdateStrands(EftTask *task) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    EftArcChain * __ptr32 __uptr ch;
    s32 i;
    f32 t;
    f32 u;
    f32 m;

    for (i = 0; i < 16; i++) {
        ch = &w->chain[i];
        if (ch->flags & 0x1) {
            if (!(ch->flags & 0x8)) {
                t = ch->time / ch->life;
                if (t > 0x800000p-23f) {
                    t = 0x800000p-23f;
                }
                if (!(ch->flags & 0x40) && ch->f7C <= ch->time) {
                    ch->flags |= 0x40;
                }
                if (!(ch->flags & 0x2)) {
                    ch->shown += key->growRate;
                    if ((f32)ch->count <= ch->shown) {
                        ch->shown = (f32)ch->count;
                        ch->flags |= 0x2;
                    }
                }
                if (!(ch->flags & 0x4) && ch->shrinkAt <= ch->time) {
                    ch->shown -= key->shrinkRate;
                    if (ch->shown <= 0x0p0f) {
                        ch->shown = 0x0p0f;
                        ch->flags |= 0x4;
                    }
                }
                if (!(ch->flags & 0x80)) {
                    if (ch->endAt <= ch->time) {
                        ch->width = key->endWidth;
                        ch->alpha = key->endAlpha;
                        ch->flags |= 0x80;
                    }
                } else {
                    ch->width = 0x800000p-23f;
                    ch->alpha = 0x800000p-23f;
                }
                if ((p->flags & 4) && key->pulseTime > 0x0p0f) {
                    u = ch->pulseT / key->pulseTime;
                    m = key->pulseBase + key->pulseRange * u;
                    ch->width *= m;
                    if (!(ch->flags & 0x400)) {
                        ch->pulseT += 0x800000p-23f;
                        if (key->pulseTime <= ch->pulseT) {
                            ch->pulseT = key->pulseTime;
                            ch->flags |= 0x400;
                        }
                    } else {
                        ch->pulseT -= 0x800000p-23f;
                        if (ch->pulseT <= 0x0p0f) {
                            ch->pulseT = 0x0p0f;
                            ch->flags &= ~0x400;
                        }
                    }
                }
                if (ch->flags & 0x100) {
                    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->colB)), t);
                    Vec4_Add(((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->colA)));
                } else {
                    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->colA)));
                }
                Vec4_Clamp(((Vec4 * __ptr32 __uptr )(&ch->color)), ((Vec4 * __ptr32 __uptr )(&ch->color)), 0x0p0f, 0xff0000p-16f);
                if (!(ch->flags & 0x10)) {
                    u = ch->fadeInT / ch->fadeIn;
                    ch->fadeInT += 0x800000p-23f;
                    if (ch->fadeIn <= ch->fadeInT) {
                        ch->flags |= 0x10;
                    } else {
                        ch->color.w *= u;
                    }
                }
                if (ch->time >= ch->fadeAt) {
                    if (!(ch->flags & 0x20)) {
                        u = ch->fadeOutT / ch->fadeOut;
                        ch->fadeOutT -= 0x800000p-23f;
                        if (!(ch->fadeOutT <= 0x0p0f)) {
                            ch->color.w *= u;
                        } else {
                            ch->color.w = 0x0p0f;
                            ch->flags |= 0x20;
                        }
                    } else {
                        ch->color.w = 0x0p0f;
                    }
                }
                if ((p->flags & 8) && key->mulTime > 0x0p0f) {
                    u = ch->mulT / key->mulTime;
                    m = key->mulBase[0] + key->mulRange[0] * u;
                    ch->color.x *= m;
                    m = key->mulBase[1] + key->mulRange[1] * u;
                    ch->color.y *= m;
                    m = key->mulBase[2] + key->mulRange[2] * u;
                    ch->color.z *= m;
                    if (!(ch->flags & 0x200)) {
                        ch->mulT += 0x800000p-23f;
                        if (key->mulTime <= ch->mulT) {
                            ch->mulT = key->mulTime;
                            ch->flags |= 0x200;
                        }
                    } else {
                        ch->mulT -= 0x800000p-23f;
                        if (ch->mulT <= 0x0p0f) {
                            ch->mulT = 0x0p0f;
                            ch->flags &= ~0x200;
                        }
                    }
                }
                if (ch->color.w <= 0x0p0f || ch->width <= 0x0p0f || ch->alpha <= 0x0p0f) {
                    ch->flags &= ~0x800;
                } else {
                    ch->flags |= 0x800;
                }
                EftChain_UpdateStrand(task, ch);
                ch->time += 0x800000p-23f;
                if (ch->life <= ch->time) {
                    if (ch->color.w <= 0x0p0f) {
                        ch->flags |= 0x8;
                    }
                }
            } else {
                EftChain_FreeNodes(ch);
                ch->flags = 0;
                w->live--;
            }
        }
    }
}


void EftChain_DrawStrands(EftTask *task) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcChain * __ptr32 __uptr ch;
    s32 i;

    ch = w->chain;
    for (i = 0; i < 16; i++, ch++) {
        if (ch->flags & (0x800 | 0x1)) {
            if (p->flags & 2) {
                EftChain_DrawStrandClipped(w, w, ch);
            } else {
                EftChain_DrawStrand(w, w, ch);
            }
        }
    }
}



void EftChain_Spawn(EftTask *task) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    s32 full = 0;
    EftArcChain * __ptr32 __uptr ch;
    s32 n;
    s32 i;
    f32 a;
    f32 b;

    if (w->spawnWait <= 0x0p0f) {
        do {
            n = p->countBase;
            if (p->countRange >= 2) {
                n += Port_Rand() % p->countRange;
            }
            for (; n > 0; n--) {
                full = 1;
                ch = 0;
                for (i = 0; i < 16; i++) {
                    if (w->chain[i].flags == 0) {
                        ch = &w->chain[i];
                        memset(ch, 0, sizeof(EftArcChain));
                        full = 0;
                        break;
                    }
                }
                if (full) {
                    break;
                }
                if (!EftChain_StartStrand(task, ch)) {
                    break;
                }
                a = key->f60 + key->f64 * ((f32)Port_Rand() / 0xffffffp7f);
                b = key->f68 + key->f6C * ((f32)Port_Rand() / 0xffffffp7f);
                if (!(w->slot & 1)) {
                    w->rotX[w->slot] += a;
                    w->rotY[w->slot] += b;
                } else {
                    w->rotX[w->slot] -= a;
                    w->rotY[w->slot] -= b;
                }
                w->rotX[w->slot] = EftMath_WrapAngle(w->rotX[w->slot]);
                w->rotY[w->slot] = EftMath_WrapAngle(w->rotY[w->slot]);
                w->slot++;
                if (w->slot >= 4) {
                    w->slot = 0;
                }
            }
            w->spawnWait += key->spawnWait;
        } while (!full && w->spawnWait <= 0x0p0f);
    }
}



void EftChain_Init(EftTask *task, EftArcArg *arg) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcParam * __ptr32 __uptr p = arg->param;
    EftArcKey * __ptr32 __uptr key = &w->cur;
    f32 life;

    memset(w, 0, sizeof(EftArc));
    w->arg = *arg;
    w->flags |= 0x1;
    if (p->kind == 2 || (p->flags & 0x10)) {
        w->flags |= 0x20;
    }
    life = arg->life;
    if (life <= 0x0p0f) {
        w->flags |= 0x8;
    } else {
        w->time = 0x0p0f;
        w->life = life * 0xf00000p-19f;
    }
    Vec3_Clamp(((Vec4 * __ptr32 __uptr )(&arg->dir)), ((Vec4 * __ptr32 __uptr )(&arg->dir)), (-0x800000p-23f), 0x800000p-23f);
    w->pitch = Mathf_Asin(-arg->dir.y);
    w->yaw = Port_atan2f(arg->dir.x, arg->dir.z);
    Mtx_StoreIdentity(&w->mtx);
    Mtx_RotateX(&w->mtx, &w->mtx, w->pitch);
    Mtx_RotateY(&w->mtx, &w->mtx, w->yaw);
    w->rotX[0] = 0x0p0f;
    w->rotY[0] = 0x0p0f;
    w->rotX[1] = 0xc90fdap-22f;
    w->rotY[1] = 0x0p0f;
    w->rotX[2] = 0x0p0f;
    w->rotY[2] = 0xc90fdap-22f;
    w->rotX[3] = 0xc90fdap-22f;
    w->rotY[3] = 0xc90fdap-22f;
    if (p->flags & 1) {
        w->keyEnd = p->keyTime * 0xf00000p-19f;
        w->keyMid = w->keyEnd * p->keyMid;
        EftChain_SetKey(key, w, 0);
    } else {
        EftChain_SetKey(key, w, 2);
    }
    w->nodeCount = (s32)key->nodeCount;
    EftChain_SetTex(w, arg->texSet, arg->texIdx, arg->texIdx);
}


void EftChain_Term(EftTask *task) {
    EftArc * __ptr32 __uptr w = task->work;
    EftArcChain * __ptr32 __uptr ch;
    s32 i;

    w->flags = 0;
    ch = w->chain;
    for (i = 0; i < 16; i++) {
        EftChain_FreeNodes(ch);
        ch->flags = 0;
        ch++;
    }
}



void EftChain_Update(EftTask *task) {
    EftArc * __ptr32 __uptr w = task->work;
    s32 busy = 0;
    EftArcParam * __ptr32 __uptr p = w->arg.param;
    EftArcKey * __ptr32 __uptr key;
    s32 i;

    if (!BtlScene_IsEffectStopped(w->arg.objId, w->stopKind)) {
        if (w->delay <= 0x0p0f) {
            key = &w->cur;
            if (!(w->flags & 0x2) || w->endWait > 0x0p0f) {
                if (w->spawnWait <= 0x0p0f) {
                    EftChain_Spawn(task);
                } else {
                    w->spawnWait -= 0x800000p-23f;
                }
            }
            EftChain_UpdateStrands(task);
            if ((p->flags & 1) && w->keyT <= w->keyEnd) {
                EftChain_BlendKeys(w);
                w->keyT += 0x800000p-23f;
                if (w->keyEnd <= w->keyT) {
                    EftChain_SetKey(key, w, 2);
                }
            }
            if (!(w->flags & 0x8)) {
                w->time += 0x800000p-23f;
                if (w->life <= w->time) {
                    w->flags |= 0x2;
                }
            }
        } else {
            w->delay -= 0x800000p-23f;
        }
        if (w->flags & 0x2) {
            if (w->endWait > 0x0p0f) {
                w->endWait -= 0x800000p-23f;
            }
            if (w->endWait <= 0x0p0f) {
                for (i = 0; i < 16; i++) {
                    if (w->chain[i].flags != 0) {
                        busy = 1;
                        break;
                    }
                }
                if (!busy) {
                    w->flags |= 0x4;
                }
            }
        }
    }
    if (w->flags & 0x4) {
        BtlTask_SetDead(task);
    } else {
        EftChain_BuildTex(w, w);
    }
}





# 1 "include/battle/eft_t.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_t.h" 2
# 25 "include/battle/eft_t.h"
typedef struct EftTVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftTVec;

struct EftTTaskList;


typedef struct EftTTask {
               u8 flags;
               u8 unk1[7];
               u8 unk8[0x10];
               u8 unk18[0xC];
               struct EftTTaskList * __ptr32 __uptr children;
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTTask;


typedef struct EftTTaskList {
               s32 unk0;
               s32 count;
} EftTTaskList;


typedef struct EftTIVec {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftTIVec;


typedef struct EftTCamView {
                u8 unk0[0x40];
                Mtx44 view;
                u8 unk80[0xC0];
                Mtx44 screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftTCamView;


typedef struct EftTTex {
              u64 tex0;
              u64 unk8;
} EftTTex;




typedef struct EftChainArg {
               EftTVec pos;
               EftTVec dir;
               s32 objId;
               s32 unk24;
               f32 rate;
               f32 size;
               u8 * __ptr32 __uptr res;
               s32 * __ptr32 __uptr texA;
               s32 * __ptr32 __uptr texB;
} EftChainArg;


typedef struct EftChainLink {
               Vec4 unk0;
               Vec4 unk10;
               Vec4 pos;
               u8 unk30[0x24];
               struct EftChainLink * __ptr32 __uptr next;
} EftChainLink;


typedef struct EftChainStrand {
               Mtx44 mtx;
               u8 unk40[0x20];
               EftChainLink * __ptr32 __uptr head;
               s32 unk64;
               s32 flags;
               u8 unk6C[0x64];
} EftChainStrand;
# 118 "include/battle/eft_t.h"
typedef struct EftChainWork {
                EftChainArg arg;
                u8 unk40[0x100];
                EftChainStrand strand[16];
                Mtx44 rot;
                s32 flags;
                u8 type;
                u8 unkE85[0xB];
                s32 unkE90;
                u8 unkE94[0xC];
                f32 unkEA0;
                f32 unkEA4;
                u8 unkEA8[0xC];
                f32 pitch;
                f32 yaw;
                u8 unkEBC[0x54];
} EftChainWork;


typedef struct EftChainMgr {
              u8 * __ptr32 __uptr buf;
              s32 unk4;
} EftChainMgr;




typedef struct EftRayArg {
               EftTVec pos;
               s32 color[4];
               f32 life;
               f32 length;
               f32 width;
               f32 inner;
               f32 jitter;
               s32 mode;
               u32 count;
               s32 objId;
               s32 blend;
               s32 space;
               s32 delay;
               s32 fadeFrames;
               s32 autoKill;
               s32 unk54[3];
} EftRayArg;

typedef struct EftRay {
               u8 r, g, b, a;
               f32 angle;
               f32 length;
               f32 unkC;
               f32 width;
               f32 offset;
} EftRay;
# 188 "include/battle/eft_t.h"
typedef struct EftRayWork {
                EftRay ray[48];
                EftTVec pos;
                EftTVec scale;
                Mtx44 mtx;
                f32 shrink;
                f32 life;
                f32 alpha;
                f32 alphaStep;
                f32 inner;
                f32 jitter;
                s32 alphaRange;
                s32 count;
                s32 blend;
                s32 space;
                u32 mode;
                s32 objId;
                s32 delay;
                s32 flags;
                u8 type;
                u8 unk519[7];
} EftRayWork;


typedef struct EftRayMgr {
                EftTTex tex[32];
                s32 texCount;
                s32 unk204;
                EftTTaskList * __ptr32 __uptr list;
                s32 unk20C;
} EftRayMgr;


typedef struct EftTClipVtx {
               EftTVec pos;
               EftTVec st;
               EftTVec col;
} EftTClipVtx;


typedef struct EftTXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftTXyzf;

typedef struct EftTGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftTXyzf xyz;
} EftTGsVtx;


typedef struct EftTQuadPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftTGsVtx v[4];
} EftTQuadPkt;




typedef struct EftStreakDef {
               f32 widthMin;
               f32 widthRange;
               f32 lengthMin;
               f32 lengthRange;
               f32 lifeMin;
               f32 lifeRange;
               f32 delayMax;
               u8 unk1C[4];
               f32 startDelay;
               f32 fadeFrames;
               f32 posMin;
               f32 posRange;
               f32 speedMin;
               f32 speedRange;
               f32 spread;
               f32 hole;
               s32 endMode;
               s32 space;

               u8 blend;
               u8 count;
} EftStreakDef;

typedef struct EftStreak {
               EftTVec color;
               f32 width;
               f32 length;
               f32 pos;
               f32 speed;
               f32 offset;
               f32 time;
               f32 life;
               f32 delay;
               s32 flags;
               struct EftStreak * __ptr32 __uptr next;
               s32 unk38[2];
} EftStreak;
# 315 "include/battle/eft_t.h"
typedef struct EftStreakArg {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               f32 angle;
               s32 kind;
               s32 color;
               s32 objId;
               f32 seconds;
} EftStreakArg;


typedef struct EftStreakWork {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               EftTTex tex;
               EftTTex tex2;
               u8 unk28[8];
               EftTVec pos;
               EftTVec axis;
               f32 angle;
               f32 cover;
               f32 timer;
               f32 startDelay;
               f32 fade;
               f32 alpha;
               u8 spawned;
               u8 type;
               u8 color;
               u8 objId;
               s32 flags;
               EftStreak * __ptr32 __uptr head;
               EftStreak * __ptr32 __uptr tail;
               s32 unk78[2];
} EftStreakWork;


typedef struct EftStreakMgr {
                 EftTTex tex[8];

                 s32 texCount;
                 s32 flags;
                 void * __ptr32 __uptr list;
                 EftStreakDef * __ptr32 __uptr def[10];
                 EftTVec * __ptr32 __uptr colors;
                 s32 unkB8[2];
                 EftStreak pool[360];
                 u32 next;
                 s32 unk5AC4[3];
} EftStreakMgr;


typedef struct EftStreakRoot {
              EftStreakMgr * __ptr32 __uptr mgr;
} EftStreakRoot;



typedef struct EftTShotFxReq {
              s32 objId;
              s32 frameA;
              s32 frameB;
              s32 flags;
} EftTShotFxReq;


typedef struct EftTShotFxMgr {
               EftTShotFxReq * __ptr32 __uptr req;
               u8 * __ptr32 __uptr lines;
               u8 unk8[0x48];
               EftTTex * __ptr32 __uptr tex;
               u8 unk54[0xC];
} EftTShotFxMgr;
# 1466 "/src/port/build/gen/src/src/battle/eft_s.c" 2
# 1491 "/src/port/build/gen/src/src/battle/eft_s.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void ClipVtx_SetArray(EftTClipVtx *out, Vec4 *pos, Vec4 *st, Vec4 *col, s32 n);
extern s32 ClipPoly_ClipPlane(EftTClipVtx *poly, EftTVec *plane, s32 count);
extern void ClipPoly_ProjectCur(EftTIVec *scr, EftTVec *st, EftTClipVtx *poly, s32 count);
extern void Vec3_Div(Vec4 *dst, Vec4 *src, f32 div);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);

extern s32 Mtx_ProjectPoint(EftTIVec *out, Mtx44 *m, Vec4 *pos);


extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 type);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 type);



extern void BtlTask_SetOwnerTag(EftTTask *task, s32 flags);
extern void EftTexSet_Keep32(void *tex, s32 a1, s32 a2);
extern void EftTexSet_Load32(void *tex, s32 *entry);

extern s32 EftCam_IsActive(void);
extern f32 EftMath_WrapAngle(f32 angle);
extern EftTVec *EftGfx_GetClipPlanes(void);
extern void EftPrim_DrawTriangle(EftTIVec *p0, EftTIVec *p1, EftTIVec *p2, EftTVec *c0, EftTVec *c1, EftTVec *c2,
                                 EftTVec *st0, EftTVec *st1, EftTVec *st2, s32 a9, s32 a10, s32 blend, s32 z,
                                 u64 tex0);

extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsInClashA(s32 objId);





extern void * __ptr32 __uptr D_002C3E48[6];
extern void * __ptr32 __uptr gEftRayClass[6];






extern void * __ptr32 __uptr gEftChainList;
extern EftRayMgr * __ptr32 __uptr gEftRay;

void EftRay_Update(EftTTask *task);
EftTTask *EftRay_StartHit(s32 objId, EftTVec pos, s32 delay, s32 fade, s32 unused, f32 life);
EftTTask *EftRay_CreateByValue(EftRayArg arg);
void EftRay_StepTexture(void);
void EftRay_Setup(EftRayWork *w, EftRayArg *arg);
void EftRay_DrawRays(EftRayWork *w);
void EftRay_DrawQuad3D(Vec4 *corner, u8 r0, u8 g0, u8 b0, u8 a0, u8 r1, u8 g1, u8 b1, u8 a1, s32 blend, EftTTex *tex,
                       f32 segs);
void EftRay_DrawQuad2D(Vec4 *corner, s32 z, u8 r0, u8 g0, u8 b0, u8 a0, u8 r1, u8 g1, u8 b1, u8 a1, s32 blend,
                       EftTTex *tex, f32 segs);
void EftRay_DrawClipped(EftTClipVtx *poly, s32 blend, u64 tex0);




void EftChain_PostUpdate(EftTTask *task) {
}


void EftChain_Reset(EftTTask *task) {
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead))) *)(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead)))(task);
}


void EftChain_Draw(EftTTask *task) {
    EftChainWork * __ptr32 __uptr w = task->work;

    if (BtlScene_IsEffectHidden(w->arg.objId, w->type)) {
        return;
    }
    if (w->flags & 0x10) {
        if (!BtlScene_IsCharInView(w->arg.objId)) {
            return;
        }
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftTCamView * __ptr32 __uptr )gBtlCamView)->screen);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTTask *task))EftChain_DrawStrands))) *)(((void (* __ptr32 __uptr )(EftTTask *task))EftChain_DrawStrands)))(task);
    Vu0Cur_Pop();
}


void EftChainMgr_Init(EftTTask *task) {
    (*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain) = ({ __auto_type __r2l10 = (sizeof(EftChainMgr)); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l11, __r2l10); });
    memset((*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain), 0, sizeof(EftChainMgr));
    (*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain)->buf = ({ __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l12, 0xBB80); });
    memset((*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain)->buf, 0, 0xBB80);
    gEftChainList = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(EftTTask *task, s32 count, s32 workSize))BtlTask_CreateChildList))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(EftTTask *task, s32 count, s32 workSize))BtlTask_CreateChildList)))(task, 10, sizeof(EftChainWork));
}


void EftChainMgr_Term(EftTTask *task) {
    ({ __auto_type __r2l13 = ((*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain)->buf); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l14, __r2l13); });
    ({ __auto_type __r2l15 = ((*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain)); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
    (*(EftChainMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftChain) = 0;
}


void EftChainMgr_Update(EftTTask *task) {
}


void EftChainMgr_Reset(EftTTask *task) {
}


EftTTask *EftChain_Create(EftChainArg arg) {
    return ((__typeof__(*(((EftTTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftTTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftChainList, D_002C3E48, &arg);
}






s32 EftChain_Stop(EftTTask *task) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x02;
    return 1;
}


s32 EftChain_Kill(EftTTask *task) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x04;
    return 1;
}


s32 EftChain_IsAlive(EftTTask *task) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x01) {
        return 1;
    }
    return 0;
}


s32 EftChain_SetPos(EftTTask *task, Vec4 *pos) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    Vec3_Copy((Vec4 * __ptr32 __uptr )&w->arg.pos, pos);
    return 1;
}


s32 EftChain_Warp(EftTTask *task, Vec4 *pos) {
    EftChainWork * __ptr32 __uptr w;
    EftChainStrand * __ptr32 __uptr st;
    s32 i;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    Vec3_Copy((Vec4 * __ptr32 __uptr )&w->arg.pos, pos);
    st = (EftChainStrand * __ptr32 __uptr )w;
    for (i = 0; i < 16; i++, st++) {
        Mtx44 * __ptr32 __uptr m = &((EftChainStrand * __ptr32 __uptr )((u8 * __ptr32 __uptr )(st) + 0x140))->mtx;
        EftChainLink * __ptr32 __uptr link;

        if (((EftChainStrand * __ptr32 __uptr )((u8 * __ptr32 __uptr )(st) + 0x140))->flags & 1) {
            EftChainLink * __ptr32 __uptr * __ptr32 __uptr pp = &((EftChainStrand * __ptr32 __uptr )((u8 * __ptr32 __uptr )(st) + 0x140))->head;

            while (*pp != 0) {
                link = *pp;
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Mtx44 *m, Vec4 *b, Vec4 *c))Vec3_Add4))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Mtx44 *m, Vec4 *b, Vec4 *c))Vec3_Add4)))(&link->pos, (Vec4 * __ptr32 __uptr )&w->arg.pos, m, &link->unk0, &link->unk10);
                link->pos.w = 0x800000p-23f;
                pp = &link->next;
            }
        }
    }
    return 1;
}


s32 EftChain_SetDir(EftTTask *task, Vec4 *dir) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    Vec3_Copy((Vec4 * __ptr32 __uptr )&w->arg.dir, dir);
    w->pitch = Mathf_Asin(-w->arg.dir.y);
    w->yaw = Port_atan2f(w->arg.dir.x, w->arg.dir.z);
    Mtx_StoreIdentity(&w->rot);
    Mtx_RotateX(&w->rot, &w->rot, w->pitch);
    Mtx_RotateY(&w->rot, &w->rot, w->yaw);
    return 1;
}


s32 EftChain_SetSize(EftTTask *task, f32 size) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->arg.size = size;
    return 1;
}


s32 EftChain_SetParam3(EftTTask *task, s32 v) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->unkE90 = v;
    if (v < 3) {
        w->unkE90 = 3;
    } else if (v >= 8) {
        w->unkE90 = 7;
    }
    return 1;
}


s32 EftChain_SetParam5(EftTTask *task, f32 v) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->unkEA0 = v;
    return 1;
}


s32 EftChain_SetParam6(EftTTask *task, f32 v) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->unkEA4 = v;
    return 1;
}






s32 EftChain_SetRes(EftTTask *task, s32 a1, s32 a2, s32 a3) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftChainWork *w, s32 a1, s32 a2, s32 a3))EftChain_SetTex))) *)(((void (* __ptr32 __uptr )(EftChainWork *w, s32 a1, s32 a2, s32 a3))EftChain_SetTex)))(w, a1, a2, a3);
    return 1;
}


s32 EftChain_SetViewOnly(EftTTask *task) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x10;
    return 1;
}


s32 EftChain_SetType(EftTTask *task, s32 type) {
    EftChainWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == ((void (* __ptr32 __uptr )(EftTTask *task))EftChain_Update))) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->type = type;
    return 1;
}






EftTTask *EftRay_Create(EftRayArg *arg) {
    EftRayArg a;

    if (gEftRay == 0) {
        return 0;
    }
    a = *arg;
    return ((__typeof__(*(((EftTTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftTTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftRay->list, gEftRayClass, &a);
}


s32 EftRay_SetPos(EftTTask *task, EftTVec pos) {
    EftRayWork * __ptr32 __uptr w;

    if (gEftRay == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->flags & 1) {
        return 0;
    }
    if (!((task)->cls[0] == EftRay_Update)) {
        return 0;
    }
    w = task->work;
    if ((w->flags & 0x04) || (w->flags & 0x08)) {
        return 0;
    }
    Vec4_Copy((Vec4 * __ptr32 __uptr )&w->pos, (Vec4 * __ptr32 __uptr )&pos);
    return 1;
}


s32 EftRay_Kill(EftTTask *task) {
    EftRayWork * __ptr32 __uptr w;

    if (gEftRay == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->flags & 1) {
        return 0;
    }
    if (!((task)->cls[0] == EftRay_Update)) {
        return 0;
    }
    w = task->work;
    w->flags |= 0x02 | 0x10;
    return 1;
}


s32 EftRay_SetType(EftTTask *task, s32 type) {
    EftRayWork * __ptr32 __uptr w;

    if (gEftRay == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->flags & 1) {
        return 0;
    }
    if (!((task)->cls[0] == EftRay_Update)) {
        return 0;
    }
    w = task->work;
    w->type = type;
    return 1;
}


s32 EftRay_IsAlive(EftTTask *task) {
    EftRayWork * __ptr32 __uptr w;

    if (gEftRay == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->flags & 1) {
        return 0;
    }
    if (!((task)->cls[0] == EftRay_Update)) {
        return 0;
    }
    w = task->work;
    if (w->flags & 0x04) {
        w->flags |= 0x08;
        return 0;
    }
    return 1;
}


EftTTask *EftRay_StartHitDefault(s32 objId, EftTVec pos) {
    return EftRay_StartHit(objId, pos, 0, 10, 0, 0x800000p-24f);
}


EftTTask *EftRay_StartHit(s32 objId, EftTVec pos, s32 delay, s32 fade, s32 unused, f32 life) {
    EftRayArg arg;

    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, (Vec4 * __ptr32 __uptr )&pos);
    arg.color[0] = 0xC0;
    arg.delay = (f32)delay;
    arg.fadeFrames = (f32)fade;
    arg.color[1] = 0xC0;
    arg.color[2] = 0xC0;
    arg.color[3] = 0x70;
    arg.length = 0xf00000p-18f;
    arg.width = 0x999999p-25f;
    arg.inner = (-0x999999p-23f);
    arg.life = life;
    arg.objId = objId;
    arg.jitter = 0x999999p-25f;
    arg.mode = 1;
    arg.count = 36;
    arg.blend = 1;
    arg.space = 0;
    arg.autoKill = 1;
    arg.pos.x = pos.x;
    arg.pos.y = pos.y;
    arg.pos.z = pos.z;
    arg.pos.w = pos.w;
    return EftRay_Create(&arg);
}


EftTTask *EftRay_StartScreen(s32 objId, s32 delay, s32 fade, f32 life) {
    EftRayArg arg;

    Vec4_Set((Vec4 * __ptr32 __uptr )&arg.pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    arg.color[0] = 0xC0;
    arg.color[1] = 0xC0;
    arg.color[2] = 0xC0;
    arg.color[3] = 0x80;
    arg.life = life;
    arg.length = 0xc80000p-14f;
    arg.width = 0xc00000p-23f;
    arg.inner = 0x0p0f;
    arg.jitter = 0x0p0f;
    arg.mode = 3;
    arg.count = 36;
    arg.objId = objId;
    arg.blend = 1;
    arg.space = 1;
    arg.delay = (f32)delay;
    arg.fadeFrames = (f32)fade;
    arg.autoKill = 1;
    return EftRay_CreateByValue(arg);
}


EftTTask *EftRay_CreateByValue(EftRayArg arg) {
    return EftRay_Create(&arg);
}


void EftRayMgr_Init(EftTTask *task) {
    gEftRay = ({ __auto_type __r2l17 = (sizeof(EftRayMgr)); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l18, __r2l17); });
    memset(gEftRay, 0, sizeof(EftRayMgr));
    ({ __auto_type __r2l19 = (BtlScene_GetCommonEntry(10)); __auto_type __r2l20 = (gEftRay); EftTexSet_Load32(__r2l20, __r2l19); });
    gEftRay->list = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(EftTTask *task, s32 count, s32 workSize))BtlTask_CreateChildList))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(EftTTask *task, s32 count, s32 workSize))BtlTask_CreateChildList)))(task, 4, sizeof(EftRayWork));
}


void EftRayMgr_Term(EftTTask *task) {
    ({ __auto_type __r2l21 = (gEftRay); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l22, __r2l21); });
    gEftRay = 0;
}


void EftRayMgr_Update(EftTTask *task) {
    if (task->children->count != 0) {
        EftRay_StepTexture();
    }
}


void EftRay_Init(EftTTask *task, EftRayArg *arg) {
    EftRayWork * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftRayWork));
    w->type = 2;
    EftRay_Setup(w, arg);
    if ((u32)arg->objId < 2) {
        BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
    }
}


void EftRay_Term(EftTTask *task) {
    memset(task->work, 0, sizeof(EftRayWork));
}
# 2133 "/src/port/build/gen/src/src/battle/eft_s.c"
void EftRay_Update(EftTTask *task) {
    EftRayWork * __ptr32 __uptr w = task->work;
    EftRay * __ptr32 __uptr ray;
    f32 turn;
    s32 i;

    if (BtlScene_IsEffectStopped(w->objId, w->type)) {
        return;
    }
    if (w->delay > 0) {
        w->delay--;
        return;
    }
    if (w->flags & 0x01) {
        w->life -= 0x888888p-28f;
        if (w->life < 0x0p0f) {
            w->life = 0x0p0f;
            w->flags |= 0x02;
        }
    }
    if (w->flags & 0x02) {
        w->alpha -= w->alphaStep;
        if (w->alpha < 0x0p0f) {
            w->alpha = 0x0p0f;
            w->flags |= 0x04;
            if (w->flags & 0x10) {
                w->flags |= 0x08;
            }
        }
    }
    if (w->flags & 0x08) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead))) *)(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead)))(task);
        return;
    }
    switch (w->mode) {
        case 0:
            w->scale.x -= w->shrink;
            if (w->scale.x < 0x0p0f) {
                w->scale.x = 0x0p0f;
            }
            break;
        case 1:
            turn = EftMath_WrapAngle((f32)(Port_Rand() % 360) * 0xc90fdap-22f / 0xb40000p-16f); ray = (w)->ray; for (i = 0; i < (w)->count; i++, ray++) { ray->a = Port_Rand() % (w)->alphaRange; ray->angle = EftMath_WrapAngle(ray->angle + turn); };
            break;
        case 2: {
            s32 n = BtlCharApi_IsInTechnique(w->objId);

            if (BtlCharApi_GetOpponentObjId(w->objId) >= 0) {
                n += BtlCharApi_IsInTechnique(BtlCharApi_GetOpponentObjId(w->objId));
            }
            if (n != 0) {
                w->life = (-0x800000p-23f);
                w->alpha = (-0x800000p-23f);
            }
            turn = EftMath_WrapAngle((f32)(Port_Rand() % 360) * 0xc90fdap-22f / 0xb40000p-16f); ray = (w)->ray; for (i = 0; i < (w)->count; i++, ray++) { ray->a = Port_Rand() % (w)->alphaRange; ray->angle = EftMath_WrapAngle(ray->angle + turn); };
            break;
        }
        case 3:
            if (EftCam_IsActive()) {
                w->life = (-0x800000p-23f);
                w->alpha = (-0x800000p-23f);
            }
            turn = EftMath_WrapAngle((f32)(Port_Rand() % 360) * 0xc90fdap-22f / 0xb40000p-16f); ray = (w)->ray; for (i = 0; i < (w)->count; i++, ray++) { ray->a = Port_Rand() % (w)->alphaRange; ray->angle = EftMath_WrapAngle(ray->angle + turn); };
            break;
    }
}


void EftRay_Reset(EftTTask *task) {
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead))) *)(((void (* __ptr32 __uptr )(EftTTask *task))BtlTask_SetDead)))(task);
}


void EftRay_Draw(EftTTask *task) {
    EftRayWork * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsEffectHidden(w->objId, w->type)) {
        EftRay_DrawRays(w);
    }
}


void EftRay_StepTexture(void) {
    EftTexSet_Keep32(gEftRay, 1, 0);
}



void EftRay_Setup(EftRayWork *w, EftRayArg *arg) {
    EftRay * __ptr32 __uptr ray;
    f32 step;
    s32 i;

    Vec4_Copy((Vec4 * __ptr32 __uptr )&w->pos, (Vec4 * __ptr32 __uptr )&arg->pos);
    w->pos.w = 0x800000p-23f;
    Mtx_StoreIdentity(&w->mtx);
    Vec4_Set((Vec4 * __ptr32 __uptr )&w->scale, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    w->life = arg->life;
    w->shrink = 0x800000p-23f / (arg->life * 0xe66666p-24f * 0xf00000p-19f);
    w->alphaRange = arg->color[3];
    w->alpha = 0x800000p-23f;
    w->alphaStep = 0x800000p-23f / (f32)arg->fadeFrames;
    w->mode = arg->mode;
    w->inner = arg->inner;
    w->jitter = arg->jitter;
    w->count = arg->count;
    w->blend = arg->blend;
    w->space = arg->space;
    w->objId = arg->objId;
    w->delay = arg->delay;
    if (0x0p0f < w->life) {
        w->flags |= 0x01;
    }
    if (arg->autoKill != 0) {
        w->flags |= 0x10;
    }
    ray = w->ray;
    step = 0xb40000p-15f / (f32)arg->count;
    for (i = 0; i < arg->count; i++, ray++) {
        f32 angle = EftMath_WrapAngle(step * (f32)i * 0xc90fdap-22f / 0xb40000p-16f + (f32)(Port_Rand() % 5) * 0xc90fdap-22f / 0xb40000p-16f);

        ray->r = arg->color[0];
        ray->g = arg->color[1];
        ray->b = arg->color[2];
        ray->a = arg->color[3] - Port_Rand() % 16;
        ray->angle = angle;
        ray->length = arg->length + (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-19f;
        ray->width = arg->width * ((f32)Port_Rand() / 0xffffffp7f * 0xa00000p-21f);
        if (ray->width < 0xccccccp-25f) {
            ray->width = 0xccccccp-25f;
        }
        if (w->space == 1) {
            ray->width = arg->width + (f32)Port_Rand() / 0xffffffp7f * 0x800000p-21f;
        }
        ray->offset = (f32)Port_Rand() / 0xffffffp7f * w->jitter;
    }
}




void EftRay_DrawRays(EftRayWork *w) {
    Vec4 off;
    Vec4 corner[4];
    Mtx44 m;
    EftTVec base[4] = { { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x800000p-23f }, { 0x800000p-23f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f }, { (-0x800000p-23f), 0x0p0f, 0x0p0f, 0x800000p-23f },
                     { 0x800000p-23f, 0x0p0f, 0x0p0f, 0x800000p-23f } };
    Vec4 node;
    EftTIVec scr;
    Vec4 v;
    Vec4 v2;
    EftRay * __ptr32 __uptr ray;
    Vec4 * __ptr32 __uptr c;
    EftTVec * __ptr32 __uptr bp;
    s32 i;
    s32 j;

    if (w->objId >= 0) {
        if (!EftCam_IsActive()) {
            if (!BtlScene_IsCharInView(w->objId)) {
                return;
            }
        }
        if (BtlCharApi_IsInClashA(w->objId)) {
            return;
        }
    }
    switch (w->space) {
        case 0:
            Mtx_StoreIdentity(&m);
            Mtx_StoreIdentity(&w->mtx);
            Mtx_InverseRT(&m, &((EftTCamView * __ptr32 __uptr )gBtlCamView)->view);
            m.m[3][0] = 0x0p0f;
            m.m[3][1] = 0x0p0f;
            m.m[3][2] = 0x0p0f;
            m.m[3][3] = 0x800000p-23f;
            Mtx_Mul(&w->mtx, &w->mtx, &m);
            Vec4_Copy((Vec4 * __ptr32 __uptr )w->mtx.m[3], (Vec4 * __ptr32 __uptr )&w->pos);
            break;
        case 1:
            if (w->mode == 2 || w->mode == 3) {
                ({ __auto_type __r2l23 = (&node); __auto_type __r2l24 = (BtlCharApi_GetOpponentObjId(w->objId)); BtlCharApi_GetNodePos(__r2l24, 3, __r2l23); });
                Mtx_ProjectPoint(&scr, &((EftTCamView * __ptr32 __uptr )gBtlCamView)->screen, &node);
                if (scr.z < 0) {
                    return;
                }
                w->pos.x = (scr.x - 0x7000) >> 4;
                w->pos.y = (scr.y - 0x7200) >> 4;
                w->pos.z = 0x0p0f;
                w->pos.w = 0x800000p-23f;
            }
            Mtx_StoreIdentity(&w->mtx);
            Vec4_Copy((Vec4 * __ptr32 __uptr )w->mtx.m[3], (Vec4 * __ptr32 __uptr )&w->pos);
            break;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftTCamView * __ptr32 __uptr )gBtlCamView)->screen);
    ray = w->ray;
    for (i = 0; i < w->count; i++, ray++) {
        for (j = 0, bp = base, c = corner; j < 4; ) {
            v.x = bp->x * ray->width * w->scale.x;
            v.y = bp->y * ray->length * w->scale.y;
            v.z = bp->z;
            v.w = bp->w;
            Vec4_Set(&off, 0x0p0f, -(w->inner + ray->offset), 0x0p0f, 0x0p0f);
            Vec4_Add(&v, &v, &off);
            Mtx_StoreIdentity(&m);
            Mtx_RotateZ(&m, &m, ray->angle);
            Mtx_MulVec4(&v2, &m, &v);
            Mtx_MulVec4(c, &w->mtx, &v2);
            j++;
            bp++;
            c++;
            if (j >= 4) {
                break;
            }
        }
        if (w->space == 0) {
            EftRay_DrawQuad3D(corner, ray->r, ray->g, ray->b, (u32)(ray->a * w->alpha), ray->r, ray->g, ray->b,
                              (u32)(ray->a * w->alpha), w->blend, gEftRay->tex, 0x800000p-21f);
        } else {
            EftRay_DrawQuad2D(corner, 0, ray->r, ray->g, ray->b, (u32)(ray->a * w->alpha), ray->r, ray->g, ray->b,
                              (u32)(ray->a * w->alpha), w->blend, gEftRay->tex, 0x800000p-21f);
        }
    }
    Vu0Cur_Pop();
}


void EftRay_DrawQuad3D(Vec4 *corner, u8 r0, u8 g0, u8 b0, u8 a0, u8 r1, u8 g1, u8 b1, u8 a1, s32 blend, EftTTex *tex,
                       f32 segs) {
    EftTClipVtx poly[9];
    Vec4 st[4];
    Vec4 col[4];

    Vec4_Set(&st[0], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[1], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[2], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[3], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&col[0], r0, g0, b0, a0);
    Vec4_Set(&col[1], r0, g0, b0, a0);
    Vec4_Set(&col[2], r1, g1, b1, a1);
    Vec4_Set(&col[3], r1, g1, b1, a1);
    ClipVtx_SetArray(poly, &corner[0], &st[0], &col[0], 3);
    EftRay_DrawClipped(poly, blend, tex->tex0);
    ClipVtx_SetArray(poly, &corner[1], &st[1], &col[1], 3);
    EftRay_DrawClipped(poly, blend, tex->tex0);
}


static inline void EftTOt_Add(OtPrim *p, s32 z, s32 layer) {
    OtEntry * __ptr32 __uptr e;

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



void EftRay_DrawQuad2D(Vec4 *corner, s32 z, u8 r0, u8 g0, u8 b0, u8 a0, u8 r1, u8 g1, u8 b1, u8 a1, s32 blend,
                       EftTTex *tex, f32 segs) {
    Vec4 tv[4];
    Vec4 p[4];
    Vec4 d[2];
    EftTIVec scr[4];
    EftTVec uv[4] = { { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f }, { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
                   { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f } };
    s32 aStep;
    f32 t = 0x800000p-23f / segs;
    f32 inv = t;
    f32 vStep0;
    f32 vStep1;
    s32 aNext;
    s32 aCur;
    EftTQuadPkt * __ptr32 __uptr q;

    Vec4_Sub(&d[0], &corner[2], &corner[0]);
    Vec4_Sub(&d[1], &corner[3], &corner[1]);
    Vec3_Div(&d[0], &d[0], segs);
    Vec3_Div(&d[1], &d[1], segs);
    Vec4_Copy(&p[0], &corner[0]);
    Vec4_Copy(&p[1], &corner[1]);
    tv[0].y = uv[0].y;
    tv[1].y = uv[1].y;
    vStep0 = (uv[2].y - uv[0].y) / segs;
    vStep1 = (uv[3].y - uv[1].y) / segs;
    aStep = (f32)(a1 - a0) / segs;
    p[3].w = 0x800000p-23f;
    p[2].w = 0x800000p-23f;
    p[1].w = 0x800000p-23f;
    p[0].w = 0x800000p-23f;
    for (aNext = a0, aCur = aNext; !(0x800000p-23f < t); t += inv) {
        Vec3_Add(&p[2], &p[0], &d[0]);
        Vec3_Add(&p[3], &p[1], &d[1]);
        aNext += aStep;
        tv[2].y = tv[0].y + vStep0;
        tv[3].y = tv[1].y + vStep1;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt))) *)(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt)))(&scr[0], &p[0]);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt))) *)(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt)))(&scr[1], &p[1]);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt))) *)(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt)))(&scr[2], &p[2]);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt))) *)(((void (* __ptr32 __uptr )(EftTIVec *dst, Vec4 *src))Vec4_ToInt)))(&scr[3], &p[3]);
        q = (EftTQuadPkt * __ptr32 __uptr )gOtCurRead;
        gOtCur = (u32 * __ptr32 __uptr )(q + 1);
        q->prim = 0x5C;
        q->tag = 0x20000008;
        q->vif0 = 0x10000000;
        q->vif1 = 0x50000008;
        q->gif0 = 0xE400000000008001;
        q->gif1 = 0x42142142142160;
        q->next = 0;
        q->v[0].rgba[0] = r0;
        q->v[0].rgba[1] = g0;
        q->v[0].rgba[2] = b0;
        q->v[0].rgba[3] = aCur;
        q->v[0].q = 0x800000p-23f;
        q->v[1].rgba[0] = r0;
        q->v[1].rgba[1] = g0;
        q->v[1].rgba[2] = b0;
        q->v[1].rgba[3] = aCur;
        q->v[1].q = 0x800000p-23f;
        q->v[2].rgba[0] = r1;
        q->v[2].rgba[1] = g1;
        q->v[2].rgba[2] = b1;
        q->v[2].rgba[3] = aNext;
        q->v[2].q = 0x800000p-23f;
        q->v[3].rgba[0] = r1;
        q->v[3].rgba[1] = g1;
        q->v[3].rgba[2] = b1;
        q->v[3].rgba[3] = aNext;
        q->v[3].q = 0x800000p-23f;
        q->v[0].s = uv[0].x;
        q->v[0].t = tv[0].y;
        q->v[1].s = uv[1].x;
        q->v[1].t = tv[1].y;
        q->v[2].s = uv[2].x;
        q->v[2].t = tv[2].y;
        q->v[3].s = uv[3].x;
        q->v[3].t = tv[3].y;
        q->v[0].xyz.x = (u16)scr[0].x * 16 + 0x7000;
        q->v[0].xyz.y = (u16)scr[0].y * 16 + 0x7200;
        q->v[0].xyz.z = 0xFFFFFF;
        q->v[0].xyz.f = 0xFF;
        q->v[1].xyz.x = (u16)scr[1].x * 16 + 0x7000;
        q->v[1].xyz.y = (u16)scr[1].y * 16 + 0x7200;
        q->v[1].xyz.z = 0xFFFFFF;
        q->v[1].xyz.f = 0xFF;
        q->v[2].xyz.x = (u16)scr[2].x * 16 + 0x7000;
        q->v[2].xyz.y = (u16)scr[2].y * 16 + 0x7200;
        q->v[2].xyz.z = 0xFFFFFF;
        q->v[2].xyz.f = 0xFF;
        q->v[3].xyz.x = (u16)scr[3].x * 16 + 0x7000;
        q->v[3].xyz.y = (u16)scr[3].y * 16 + 0x7200;
        q->v[3].xyz.z = 0xFFFFFF;
        q->v[3].xyz.f = 0xFF;
        q->tex0 = tex->tex0;
        EftTOt_Add((OtPrim * __ptr32 __uptr )q, z, blend);
        Vec4_Copy(&p[0], &p[2]);
        aCur = aNext;
        Vec4_Copy(&p[1], &p[3]);
        tv[0].y = tv[2].y;
        tv[1].y = tv[3].y;
    }
}



void EftRay_DrawClipped(EftTClipVtx *poly, s32 blend, u64 tex0) {




    EftTClipVtx portPoly[16];
    __builtin_memcpy(portPoly, poly, 3 * sizeof(EftTClipVtx));
    poly = portPoly;

    EftTIVec scr[9];
    EftTVec st[9];
    EftTVec * __ptr32 __uptr plane;
    s32 n = 3;
    s32 i;
    s32 z;

    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        n = ClipPoly_ClipPlane(poly, plane, n);
        plane++;
    }
    if (n != 0) {
        ClipPoly_ProjectCur(scr, st, poly, n);
        for (i = 2; i < n; i++) {
            z = (scr[0].z + scr[i - 1].z + scr[i].z) / 3;
            scr[0].z = 0xFFFFFF;
            scr[i - 1].z = 0xFFFFFF;
            scr[i].z = 0xFFFFFF;
            EftPrim_DrawTriangle(&scr[0], &scr[i - 1], &scr[i], &poly[0].col, &poly[i - 1].col, &poly[i].col, &st[0],
                                 &st[i - 1], &st[i], 0, 0, blend, z >> 8, tex0);
        }
    }
}
