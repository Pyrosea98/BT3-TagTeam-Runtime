# 1 "/src/src/battle/eft_l_b.c"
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
# 1 "/src/src/battle/eft_l_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_l_b.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_l_b.c" 2
# 1 "include/battle/eft_l.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_l.h" 2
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
# 6 "include/battle/eft_l.h" 2
# 26 "include/battle/eft_l.h"
typedef struct EftVec {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftVec;


typedef struct EftTask {
               u8 unk0;
               u8 step;
               u16 unk2;
               u32 flags;

               u16 hit;

               u16 unkA;
               s32 unkC;
               Vec4 hitPos;
               u8 unk20[0x38 - 0x20];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTask;


typedef struct EftTechDef {
               s16 id;
               s16 unk2;
               s8 unk4;

               u8 unk5[3];
               s8 hitShape;

               s8 unk9;
               u8 unkA[0x28 - 0xA];
               s32 unk28;
               s32 unk2C;
               f32 size;
               f32 speed;
               f32 unk38;
               u32 flags;

               s32 unk40;
               s16 count;
               u8 unk46[0x58 - 0x46];
               s8 unk58[8];
               f32 unk60[8];
               s16 unk80;
} EftTechDef;


typedef struct EftTechArg {
               s32 objId;
               s32 slot;
               u8 unk8[0x1C - 0x8];
               s32 * __ptr32 __uptr pack;
               s32 side;
               EftTechDef * __ptr32 __uptr def;
} EftTechArg;


typedef struct EftModelInst {
    u8 unk0[0x2CC];
} EftModelInst;


typedef struct EftModelPartDef {
              u8 unk0;
              u8 count;
} EftModelPartDef;

typedef struct EftModelNode {
               u8 unk0[9];
               u8 unk9;
               u8 unkA[0x18 - 0xA];
               f32 unk18;
               u8 unk1C[0x40 - 0x1C];
} EftModelNode;

typedef struct EftModelPart {
              EftModelPartDef * __ptr32 __uptr def;
              s32 unk4;
              u8 first;
              u8 unk9[7];
} EftModelPart;

typedef struct EftModel {
                u32 * __ptr32 __uptr mask;
                s32 unk4;
                EftModelNode * __ptr32 __uptr nodes;
                EftModelPart part[0x13];
                u8 unk13C[0x31C - 0x13C];
} EftModel;




typedef struct EftRushShotMgrWork {
                EftModel model;
                s32 unk31C;
                s32 * __ptr32 __uptr sub[4];


} EftRushShotMgrWork;


typedef struct EftRushShotModel {
               u8 unk0[0x35];
               s8 handle;
               u8 unk36[0xB0 - 0x36];
} EftRushShotModel;
# 157 "include/battle/eft_l.h"
typedef struct EftRushShotWork {
                Vec4 dir;
                Vec4 fadePos;
                Vec4 start;
                Vec4 pos;
                Vec4 prev;
                Vec4 vel;
                EftTechArg * __ptr32 __uptr arg;
                EftModelInst inst;
                u8 unk330[0x20];
                u8 unk350[0x40];
                Vec4 unk390;
                u8 unk3A0[0x580 - 0x3A0];
                EftModel * __ptr32 __uptr model;
                u32 flags;
                s32 type;
                f32 speed;
                f32 size;
                f32 drawSize;
                f32 size2;
                f32 unk59C;
                f32 timer;
                f32 life;
                f32 fade;
                s32 stageFx[8];
                s32 stage;
                s32 subCount;
                u8 unk5D4[0x5E0 - 0x5D4];
                EftRushShotModel sub[7];
                s32 * __ptr32 __uptr unkAB0;
                u8 unkAB4[0xAC0 - 0xAB4];
} EftRushShotWork;




typedef struct EftRingShotMgr {
                s32 unk0;
                EftModel model;
                s32 unk320;
} EftRingShotMgr;


typedef struct EftRingShotOne {
               Vec4 pos;
               Vec4 dir;
               Vec4 unk20;
               Vec4 home;
               Vec4 from;
               u32 flags;
               s32 index;
               f32 phase;
               f32 time;
               f32 slideTime;
               void * __ptr32 __uptr shot;
               u8 unk68[8];
} EftRingShotOne;


typedef struct EftRingShot {
                EftModelInst inst;
                s32 unk2CC;
                u8 unk2D0[0x20];
                u8 unk2F0[0x30];
                s32 node;
                u8 unk324[0xC];
                Vec4 unk330;
                u8 unk340[0x520 - 0x340];
                EftModel * __ptr32 __uptr model;
                EftTechArg * __ptr32 __uptr arg;
                u8 unk528[8];
                Vec4 start;
                Vec4 pos;
                Vec4 prev;
                Vec4 vel;
                Vec4 dir;
                Vec4 path0;
                Vec4 path1;
                Vec4 path2;
                Vec4 path3;
                u32 flags;
                s32 type;
                f32 speed;
                f32 unk5CC;
                f32 size;
                f32 drawSize;
                f32 hitSize;
                f32 unk5DC;
                f32 timer;
                f32 life;
                f32 pathTime;
                f32 unk5EC;
                EftRingShotOne shot[20];
                s32 fired;
                s32 total;
                u8 unkEB8[8];
} EftRingShot;
# 270 "include/battle/eft_l.h"
typedef struct EftShotArg {
               EftTechArg * __ptr32 __uptr arg;
               EftModel * __ptr32 __uptr model;
               void * __ptr32 __uptr unk8;
               Vec4 * __ptr32 __uptr pos;
               Vec4 * __ptr32 __uptr dir;
               s32 index;
               s32 total;
               s32 unk1C;
               s32 unk20;
               f32 delay;
               f32 size;
               f32 speed;
} EftShotArg;




typedef struct EftAbsorbOwner {
              s32 objId;
              f32 scale;
} EftAbsorbOwner;


typedef struct EftAbsorbArg {
              EftAbsorbOwner owner;
              s32 hands;
} EftAbsorbArg;


typedef struct EftAbsorbMgr {
              EftModel * __ptr32 __uptr model;
} EftAbsorbMgr;

typedef struct EftAbsorbModel {
                EftModel model;
                s32 unk31C;
                s32 * __ptr32 __uptr pack;
} EftAbsorbModel;
# 319 "include/battle/eft_l.h"
typedef struct EftAbsorb {
                Vec4 pos[2];
                Vec4 dir[2];
                EftAbsorbOwner owner;
                EftModel * __ptr32 __uptr model;
                EftModelInst inst[2];
                u8 unk5E4[0x5F0 - 0x5E4];
                u8 unk5F0[0x840 - 0x5F0];
                s32 hands;
                u32 flags;
                u32 unk848;

                f32 scale;
                f32 timer;
                f32 life;
                u8 unk858[8];
} EftAbsorb;


void EftRushShot_FreeModels(EftTask *task);
void EftRushShot_StartCam(EftTask *task);
void EftRushShot_UpdateFade(EftTask *task);
void EftRushShot_UpdateStageFx(EftTask *task);
void EftRushShot_UpdateFlash(EftTask *task);
void EftRushShot_UpdateSparks(EftTask *task);
void EftRushShot_Draw(s32 objId, EftTask *task, EftModel *model);
void EftRushShot_UpdateAttached(EftTask *task);
void EftRushShot_Init(EftTask *task, EftTechArg *arg);
void EftRushShot_Term(EftTask *task);
void EftRushShot_Update(EftTask *task);
void EftRushShot_PostUpdate(EftTask *task);
void EftRushShot_Reset(EftTask *task);
void EftRushShot_Nop(void);
void EftRushShotMgr_Init(EftTask *task, EftTechArg *arg);
void EftRushShotMgr_Term(EftTask *task);
void EftRushShotMgr_Update(EftTask *task);
void EftRushShotMgr_Reset(void);


EftRingShotOne *EftRingShot_AllocShot(EftRingShot *w);
void EftRingShot_Fire(s32 objId, EftTask *task, s32 node, s32 arg3, s32 volley);
void EftRingShot_BobShot(EftRingShotOne *shot);
void EftRingShot_UpdateRing(s32 objId, EftTask *task);
void EftRingShot_UpdatePath(s32 objId, EftTask *task);
void EftRingShot_UpdateFixed(s32 objId, EftTask *task);
s32 EftRingShot_ReapShots(EftTask *task);
s32 EftRingShot_UpdateShots(s32 objId, EftTask *task);
void EftRingShot_AddHit(EftTask *task, s32 last);
void EftRingShot_Draw(s32 objId, EftTask *task, EftModel *model, s32 mode);
void EftRingShot_Init(EftTask *task, EftTechArg *arg);
void EftRingShot_Term(EftTask *task);
void EftRingShot_Update(EftTask *task);
void EftRingShot_PostUpdate(EftTask *task);
void EftRingShot_Reset(EftTask *task);
void EftRingShot_Nop(void);
void EftRingShotMgr_Init(EftTask *task, EftTechArg *arg);
void EftRingShotMgr_Term(EftTask *task);
void EftRingShotMgr_Update(EftTask *task);
void EftRingShotMgr_Reset(void);


void EftAbsorb_DrawOne(s32 objId, EftTask *task, EftModel *model, EftModelInst *inst, Vec4 *pos, Vec4 *dir);
void EftAbsorb_Init(EftTask *task, EftAbsorbArg *arg);
void EftAbsorb_Term(EftTask *task);
void EftAbsorb_Update(EftTask *task);
void EftAbsorb_Reset(EftTask *task);
void EftAbsorb_PostUpdate(EftTask *task);
void EftAbsorb_Nop(void);
void EftAbsorbMgr_Init(EftTask *task, s32 *arg);
void EftAbsorbMgr_Term(EftTask *task);
void EftAbsorbMgr_Update(EftTask *task);
s32 EftAbsorb_Start(EftAbsorbOwner *arg);
s32 EftAbsorb_Stop(s32 objId);
void EftAbsorb_StartHands(EftAbsorbOwner *arg);


s32 EftSpdLine_SpawnBodyTrails(s32 objId);
s32 EftSpdLine_SpawnPartStreaks(s32 objId, Vec4 *dir, s32 part);
# 5 "/src/src/battle/eft_l_b.c" 2
# 24 "/src/src/battle/eft_l_b.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sinf(f32 x);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);

extern s32 BtlScene_IsCharStopped(s32 objId);
extern f32 BtlScene_GetCharScale(s32 objId);
extern f32 BtlScene_RandF(void);
extern void BtlTask_CreateChildList(EftTask *task, s32 count, s32 workSize);

extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);

extern void *EftHit_GetNew(void);
extern void EftHit_Add(void *rec);
extern void *EftHitArena_AllocSphere(void);
extern void *EftHitArena_AllocBox(void);
extern void EftHit_SetShapeSpheres(void *rec, void *a, void *b);
extern void EftHit_SetShapeBoxes(void *rec, void *a, void *b);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftMath_Spline3(Vec4 *dst, Vec4 *path, f32 t);
extern void EftAim_GetDir(void *dst, void *src, s32 objId);
extern void EftAim_GetDirKeep(EftTechArg *arg, Vec4 *dir, Vec4 *pos, s32 objId);
extern s32 EftShot_TestBits(s32 objId, s32 mask);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_SetHeldFlagA9(s32 objId);
extern void EftShot_Nop(s32 size);
extern void EftEmit_LoadSet(EftTechArg *arg, void *model, s32 a2, s32 *pack, s32 a4, s32 a5);
extern void EftEmit_FreeSet(void *model);
extern void EftEmit_BeginFrame(void *model);
extern s32 EftEmit_GetEndFrames(EftModel *model);
extern s32 EftEmit_GetPhaseMask(EftModel *model);
extern s32 EftEmit_IsPartDeferred(EftModel *model, s32 kind, s32 sub);
extern void EftEmit_InitState(void *model, EftModelInst *inst);
extern void EftEmit_TermState(EftModel *model, EftModelInst *inst);
extern s32 EftEmit_GetFlagsFromReq(EftModel *model, EftModelInst *inst, s32 objId, s32 part, s32 sub, s32 end, s32 fast);
extern s32 EftEmit_GetResetFlags(EftModel *model, EftModelInst *inst, s32 part, s32 sub);
extern void EftEmit_SpawnOwn(EftModel *model, EftModelInst *inst, void *nodes, Vec4 *pos, Vec4 *dir, s32 part, s32 sub,
                             s32 flags, f32 size);
extern void EftEmit_KillAll(EftModel *model, EftModelInst *inst);
extern s32 EftEmit_UpdateAlive(EftModel *model, EftModelInst *inst);
extern void EftEmit_UpdateNodesReq(EftTechArg *arg, void *nodes);
extern void EftEmit_UpdateTrailWidth(EftModel *model, EftModelInst *inst);
extern f32 EftEmit_GetTrailWidth(EftModelInst *inst);
extern void EftTechEvt_RequestRestart(s32 objId);
extern void *EftBlastObj_Create(EftShotArg *arg);
extern s32 EftBlastObj_IsAlive(void *shot);
extern void EftBlastObj_SetTarget(void *shot, s32 mode, Vec4 *pos);
extern void EftBlastObj_SetPrevPos(void *shot, Vec4 *pos);
extern void EftBlastObj_SetDir(void *shot, Vec4 *dir);
extern void EftBlastObj_SetHeld(void *shot, s32 hold);
extern void EftBlastObj_MarkLast(void *shot);
extern void EftBlastObj_SetDelay(void *shot, f32 delay);
extern void BtlTask_SetDead(EftTask *task);
extern void BtlTask_SetOwnerTag(EftTask *task, s32 flag);
extern EftTask *BtlTask_GetParent(EftTask *task);
extern void ColCapsule_Set(void *shape, Vec4 *from, Vec4 *to, f32 radius);
extern void ColSphere_Set(void *shape, Vec4 *pos, f32 radius);


typedef struct EftRingShotPath {
    EftVec start;
    EftVec pos;
    EftVec target;
    EftVec vel;
} EftRingShotPath;

typedef struct EftHitRec {
               u8 unk0[0x10];
               u64 path[8];
               u32 flags;
               u8 unk54[0xC];
               EftTask * __ptr32 __uptr task;
               EftTechArg * __ptr32 __uptr arg;
} EftHitRec;


EftRingShotOne *EftRingShot_AllocShot(EftRingShot *w) {
    EftRingShotOne * __ptr32 __uptr shot = w->shot;
    EftRingShotOne * __ptr32 __uptr found = 0;
    s32 i = 0;

    while (i < 20) {
        i++;
        if (shot->shot == 0) {
            found = shot;
            memset(found, 0, sizeof(EftRingShotOne));
            break;
        }
        shot++;
    }
    return found;
}



void EftRingShot_Fire(s32 objId, EftTask *task, s32 node, s32 arg3, s32 volley) {
    EftShotArg sarg;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    EftTechDef * __ptr32 __uptr def = arg->def;
    s32 count = 1;
    s32 i;
    f32 t;
    f32 h;
    f32 scale;
    f32 r;
    f32 r0;

    if (volley) {
        count = def->count;
        if (count <= 0) {
            count = 1;
        }
    }
    for (i = 0; i < count; i++) {
        EftRingShotOne * __ptr32 __uptr shot = EftRingShot_AllocShot(w);

        if (shot != 0) {
            t = (f32)arg->def->unk28 / 0xf00000p-19f;
            sarg = (EftShotArg){
                arg, w->model, w->unk2D0, &shot->pos, &shot->dir, w->fired, w->total, node, arg3, 0, w->drawSize, w->speed
            };
            shot->index = w->fired;
            Vec4_Copy(&shot->dir, &w->dir);
            switch (w->type) {
                case 0:
                case 1:
                    BtlCharApi_GetNodePos(objId, w->node, &shot->pos);
                    if (w->fired == 0) {
                        shot->flags |= 4;
                    }
                    break;
                case 2:
                    sarg.delay = t;
                    Vec4_Copy(&shot->pos, &w->pos);
                    if (!(i + 1 < count)) {
                        shot->flags |= 4;
                    }
                    break;
            }
            switch (w->type) {
                case 0: {
                    Vec4 center;
                    Vec4 v;
                    Vec4 d;
                    Mtx44 m;
                    s32 opp;
                    s32 half;
                    s32 inner;
                    s32 outer;
                    Vec4 * __ptr32 __uptr home;
                    Vec4 * __ptr32 __uptr from;

                    t = 0xb33333p-24f;
                    h = 0x800000p-23f;
                    opp = BtlCharApi_GetOpponentObjId(arg->objId);
                    half = w->total / 2;
                    r0 = h;
                    inner = (f32)half * 0xccccccp-25f;

                    if (inner <= 0) {
                        inner = 1;
                    }
                    BtlCharApi_GetNodePos(opp, 0x11, &center);
                    scale = BtlScene_GetCharScale(opp);
                    outer = half - inner;
                    if (scale < t) {
                        scale = t;
                    }
                    Vec4_Set(&v, 0x0p0f, 0x0p0f, (-0x800000p-23f), h);
                    Mtx_StoreIdentity(&m);
                    if (w->fired < half) {
                        if (w->fired < inner) {
                            h = 0x800000p-22f;
                            r0 = 0x800000p-24f;
                            t = (f32)w->fired / (f32)inner * 0xc90fdap-21f;
                        } else {
                            h = t;
                            t = (f32)(w->fired - inner) / (f32)outer * 0xc90fdap-21f;
                        }
                    } else {
                        if (w->fired - half < inner) {
                            h = (-0x800000p-22f);
                            r0 = 0x800000p-24f;
                            t = (f32)(w->fired - half + 1) / (f32)inner * 0xc90fdap-21f;
                        } else {
                            h = (-0xb33333p-24f);
                            t = (f32)(w->fired - (half + inner) + 1) / (f32)outer * 0xc90fdap-21f;
                        }
                    }
                    home = &shot->home;
                    ({ __auto_type __r2l1 = (EftMath_WrapAngle(t)); __auto_type __r2l2 = (&m); __auto_type __r2l3 = (&m); Mtx_RotateY(__r2l3, __r2l2, __r2l1); });
                    Mtx_MulVec4(&v, &m, &v);
                    r = 0xa00000p-20f;
                    from = &shot->from;
                    Vec3_Sub(&d, &center, &w->start);
                    t = Port_atan2f(d.x, d.z);
                    Mtx_StoreIdentity(&m);
                    Mtx_RotateY(&m, &m, t);
                    Mtx_MulVec4(&v, &m, &v);
                    v.x *= scale * 0x8c0000p-17f * r0;
                    v.y -= scale * 0x8c0000p-18f * h;
                    v.z *= scale * 0x8c0000p-17f * r0;
                    Vec3_Add(home, &center, &v);
                    Vec4_Copy(&v, home);
                    shot->phase = BtlScene_RandF() * 0xc90fdap-22f;
                    v.y += Port_sinf(shot->phase) * r;
                    Vec3_Sub(from, &v, &w->start);
                    shot->slideTime = Port_sqrtf(Vec3_Dot(from, from)) / def->speed;
                    if (shot->slideTime < r) {
                        shot->slideTime = r;
                    }
                    shot->time = 0x0p0f;
                    break;
                }
                case 1: {
                    Mtx44 m;
                    Vec4 center;
                    Vec4 v;
                    Vec4 d;
                    s32 half = w->total / 2;
                    s32 inner;
                    s32 outer;

                    h = 0x800000p-23f;
                    r = h;
                    inner = (f32)half * 0xccccccp-25f;

                    if (inner <= 0) {
                        inner = 1;
                    }
                    BtlCharApi_GetNodePos(arg->objId, 0x11, &center);
                    outer = half - inner;
                    scale = BtlScene_GetCharScale(arg->objId);
                    if (scale < 0xb33333p-24f) {
                        scale = 0xb33333p-24f;
                    }
                    Vec4_Set(&v, 0x0p0f, 0x0p0f, (-0x800000p-23f), h);
                    Mtx_StoreIdentity(&m);
                    if (w->fired < half) {
                        if (w->fired < inner) {
                            h = 0x800000p-22f;
                            r = 0x0p0f;
                            t = (f32)w->fired / (f32)inner * 0xc90fdap-21f;
                            if (inner >= 2) {
                                r = 0x800000p-24f;
                            }
                        } else {
                            t = (f32)(w->fired - inner) / (f32)outer * 0xc90fdap-21f;
                        }
                    } else {
                        if (w->fired - half < inner) {
                            h = (-0x800000p-22f);
                            r = 0x0p0f;
                            t = (f32)(w->fired - half + 1) / (f32)inner * 0xc90fdap-21f;
                            if (inner >= 2) {
                                r = 0x800000p-24f;
                            }
                        } else {
                            h = (-0x800000p-23f);
                            t = (f32)(w->fired - (half + inner) + 1) / (f32)outer * 0xc90fdap-21f;
                        }
                    }
                    ({ __auto_type __r2l4 = (EftMath_WrapAngle(t)); __auto_type __r2l5 = (&m); __auto_type __r2l6 = (&m); Mtx_RotateY(__r2l6, __r2l5, __r2l4); });
                    Mtx_MulVec4(&v, &m, &v);
                    Vec3_Sub(&d, &center, &w->start);
                    t = Port_atan2f(d.x, d.z);
                    Mtx_StoreIdentity(&m);
                    Mtx_RotateY(&m, &m, t);
                    Mtx_MulVec4(&v, &m, &v);
                    v.x *= scale * 0xf00000p-19f * r;
                    v.y -= scale * 0xf00000p-20f * h;
                    v.z *= scale * 0xf00000p-19f * r;
                    Vec3_Add(&shot->home, &center, &v);
                    Vec4_Copy(&v, &shot->home);
                    shot->phase = BtlScene_RandF() * 0xc90fdap-22f;
                    v.y += Port_sinf(shot->phase) * 0xa00000p-20f;
                    Vec3_Sub(&shot->from, &v, &w->start);
                    shot->slideTime = Port_sqrtf(Vec3_Dot(&shot->from, &shot->from)) / def->speed;
                    if (shot->slideTime < 0x800000p-23f) {
                        shot->slideTime = 0x800000p-23f;
                    }
                    shot->time = 0x0p0f;
                    break;
                }
                case 2: {
                    Mtx44 m;
                    Vec4 v;
                    s32 three;

                    h = BtlScene_RandF() * 0xb33333p-25f + 0x999999p-26f;
                    ({ __auto_type __r2l7 = (&shot->dir); __auto_type __r2l8 = (BtlCharApi_GetOpponentObjId(arg->objId)); BtlCharApi_GetNodePos(__r2l8, 0x11, __r2l7); });
                    Vec3_Sub(&shot->dir, &shot->dir, &shot->pos);
                    Vec3_Normalize(&shot->dir, &shot->dir);
                    if (i + 1 < count) {
                        three = 3;
                        if (i % three != 0) {
                            t = EftMath_WrapAngle((f32)i / (f32)count * 0xc90fdap-21f);
                            Vec4_Set(&v, 0x0p0f, h, 0x800000p-23f - h, 0x800000p-23f);
                            Mtx_StoreIdentity(&m);
                            Mtx_RotateZ(&m, &m, t);
                            Mtx_MulVec4(&v, &m, &v);
                            Vec3_Clamp(&shot->dir, &shot->dir, (-0x800000p-23f), 0x800000p-23f);
                            t = Port_asinf(-shot->dir.y);
                            h = Port_atan2f(shot->dir.x, shot->dir.z);
                            Mtx_StoreIdentity(&m);
                            Mtx_RotateX(&m, &m, t);
                            Mtx_RotateY(&m, &m, h);
                            Mtx_MulVec4(&shot->dir, &m, &v);
                            Vec3_Normalize(&shot->dir, &shot->dir);
                        }
                    }
                    break;
                }
            }
            shot->shot = EftBlastObj_Create(&sarg);
            shot->flags |= 1;
            switch (w->type) {
                case 0:
                case 1:
                    EftBlastObj_SetHeld(shot->shot, 1);
                    break;
                case 2:
                    EftBlastObj_SetDelay(shot->shot, (f32)i * 0xc00000p-22f);
                    EftBlastObj_SetPrevPos(shot->shot, &shot->pos);
                    break;
            }
            if (shot->flags & 4) {
                EftBlastObj_MarkLast(shot->shot);
            }
            w->flags |= 0x100;
            w->fired++;
        }
    }
}


void EftRingShot_BobShot(EftRingShotOne *shot) {
    Vec4 pos;

    Vec4_Copy(&pos, &shot->home);
    pos.y += Port_sinf(shot->phase) * 0xa00000p-20f;
    shot->phase += 0xc104f9p-26f;
    if (shot->phase >= 0xc90fdap-22f) {
        shot->phase -= 0xc90fdap-21f;
    }
    EftBlastObj_SetTarget(shot->shot, 1, &pos);
}



void EftRingShot_UpdateRing(s32 objId, EftTask *task) {
    s32 node = -1;
    s32 arg3 = 0;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg;
    s32 allArrived;
    s32 volley;
    EftRingShotOne * __ptr32 __uptr shot;
    s32 i;
    s32 tmp;
    Vec4 pos;
    Vec4 target;
    Vec4 dir;

    arg = w->arg;
    tmp = w->flags;
    if (!(tmp & 0x400)) {
        allArrived = 1;
        volley = 0;
        if (EftShot_TestBits(objId, 4)) {
            node = 1;
            arg3 = 1;
            volley = 1;
        }
        if (node >= 0) {
            if ((EftEmit_GetPhaseMask(w->model) >> node) & 1) {
                EftRingShot_Fire(objId, task, node, arg3, volley);
                EftTechEvt_RequestRestart(arg->objId);
            }
        }
        for (i = 0; i < 20; i++) {
            shot = &w->shot[i];
            if (EftBlastObj_IsAlive(shot->shot)) {
                if (shot->time > shot->slideTime) {
                    shot->flags |= 2;
                }
                if (!(shot->flags & 2)) {
                    f32 t = shot->time / shot->slideTime;

                    if (t > 0x800000p-23f) {
                        t = 0x800000p-23f;
                    }
                    Vec3_ScaleAdd(&pos, &shot->from, &w->start, t);
                    EftBlastObj_SetTarget(shot->shot, 1, &pos);
                } else {
                    EftRingShot_BobShot(shot);
                }
                shot->time += 0x800000p-23f;
            } else if (shot->flags & 1) {
                shot->flags |= 2;
            }
        }
        if (w->fired >= w->total) {
            i = 0;
            shot = &w->shot[0];
            while (shot->shot == 0 || (shot->flags & 2)) {
                i++;
                if (i >= 20) {
                    goto checked;
                }
                shot = &w->shot[i];
            }
            allArrived = 0;
checked:
            if (allArrived) {
                for (i = 0; i < 20; i++) {
                    shot = &w->shot[i];
                    if (shot->shot != 0) {
                        EftBlastObj_SetHeld(shot->shot, 0);
                    }
                }
                EftShot_SetHeldFlagA8(arg->objId);
                w->flags |= 0x400;
            }
        }
    } else {
        if (!(tmp & 0x200)) {
            for (i = 0; i < 20; i++) {
                shot = &w->shot[i];
                if (shot->shot != 0) {
                    EftRingShot_BobShot(shot);
                }
            }
        }
        if (EftShot_TestBits(arg->objId, 0x40)) {
            ({ __auto_type __r2l9 = (&target); __auto_type __r2l10 = (BtlCharApi_GetOpponentObjId(arg->objId)); BtlCharApi_GetNodePos(__r2l10, 0x11, __r2l9); });
            for (i = 0; i < 20; i++) {
                shot = &w->shot[i];
                if (shot->shot != 0) {
                    EftBlastObj_SetTarget(shot->shot, 0, 0);
                    Vec3_Sub(&dir, &target, &shot->home);
                    Vec3_Normalize(&dir, &dir);
                    EftBlastObj_SetDir(shot->shot, &dir);
                    tmp = shot->index;
                    tmp = 20 - tmp;
                    EftBlastObj_SetDelay(shot->shot, tmp * 0xc00000p-24f);
                }
            }
            w->flags |= 0x200;
        }
    }
}



void EftRingShot_UpdatePath(s32 objId, EftTask *task) {
    s32 node = -1;
    s32 arg3 = 0;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    if (!(w->flags & 0x400)) {
        if (EftShot_TestBits(objId, 4)) {
            s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);
            f32 scale = BtlScene_GetCharScale(opp);

            if (scale < 0x999999p-24f) {
                scale = 0x999999p-24f;
            }
            Vec4_Copy(&w->path0, &w->start);
            BtlCharApi_GetNodePos(opp, 0x11, &w->path2);
            Vec3_Sub(&w->path1, &w->path2, &w->path0);
            Vec3_Scale(&w->path1, &w->path1, 0x800000p-24f);
            Vec3_Add(&w->path1, &w->path1, &w->path0);
            w->path1.y -= scale * 0xa00000p-20f + 0xa00000p-18f;
            w->path2.y -= scale * 0xc80000p-19f + 0x910000p-16f;
            w->path1.w = 0x800000p-23f;
            Vec4_Copy(&w->path3, &w->path2);
            w->flags |= 0x800;
        }
        if (w->flags & 0x800) {
            f32 t = w->pathTime;
            f32 u;

            if (t > 0x900000p-19f) {
                t = 0x900000p-19f;
            }
            if (t < 0x900000p-20f) {
                EftMath_Spline3(&w->pos, &w->path0, t / 0x900000p-20f);
            } else {
                u = (t - 0x900000p-20f) / 0x900000p-20f;
                if (u > 0x800000p-23f) {
                    u = 0x800000p-23f;
                }
                EftMath_Spline3(&w->pos, &w->path1, u);
            }
            w->pathTime += 0x800000p-23f;
            if (w->pathTime >= 0xa00000p-19f) {
                EftShot_SetHeldFlagA8(arg->objId);
                w->flags |= 0x400;
            }
        }
    } else if (!(w->flags & 0x100)) {
        s32 volley = 0;

        if (EftShot_TestBits(objId, 0x10)) {
            node = 3;
            arg3 = 3;
            volley = 1;
        }
        if (node >= 0) {
            EftRingShot_Fire(objId, task, node, arg3, volley);
            EftTechEvt_RequestRestart(arg->objId);
        }
    }
}


void EftRingShot_UpdateFixed(s32 objId, EftTask *task) {
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    if (!(w->flags & 0x400)) {
        if (EftShot_TestBits(objId, 0x10)) {
            s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);

            BtlCharApi_GetNodePos(opp, 3, &w->pos);
            BtlCharApi_GetNodePos(opp, 3, &w->prev);
            EftShot_SetHeldFlagA8(arg->objId);
            w->flags |= 0x400;
        }
    } else {
        EftShot_TestBits(arg->objId, 4);
    }
}


s32 EftRingShot_ReapShots(EftTask *task) {
    s32 alive = 0;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftRingShotOne * __ptr32 __uptr shot;
    s32 i;

    for (i = 19, shot = w->shot; i >= 0; i--, shot++) {
        if (EftBlastObj_IsAlive(shot->shot)) {
            alive = 1;
        } else {
            shot->shot = 0;
        }
    }
    return alive;
}


s32 EftRingShot_UpdateShots(s32 objId, EftTask *task) {
    EftRingShot * __ptr32 __uptr w = task->work;

    switch (w->type) {
        case 0:
            EftRingShot_UpdateRing(objId, task);
            break;
        case 1:
            EftRingShot_UpdateRing(objId, task);
            break;
        case 2:
            EftRingShot_UpdatePath(objId, task);
            break;
        case 3:
            EftRingShot_UpdateFixed(objId, task);
            break;
    }
    return EftRingShot_ReapShots(task);
}



void EftRingShot_AddHit(EftTask *task, s32 last) {
    EftHitRec * __ptr32 __uptr rec;
    EftRingShot * __ptr32 __uptr w = task->work;
    f32 radius;

    rec = EftHit_GetNew();
    radius = w->hitSize * EftEmit_GetTrailWidth(&w->inst);
    *(EftRingShotPath * __ptr32 __uptr )rec->path = *(EftRingShotPath * __ptr32 __uptr )&w->start;
    rec->task = task;
    rec->arg = w->arg;
    if (last) {
        rec->flags |= 0x80;
    }
    switch (w->arg->def->hitShape) {
        case 1: {
            void * __ptr32 __uptr a = EftHitArena_AllocBox();
            void * __ptr32 __uptr b = EftHitArena_AllocBox();

            ColCapsule_Set(a, &w->unk330, &w->pos, radius);
            ColCapsule_Set(b, &w->unk330, &w->prev, radius);
            EftHit_SetShapeBoxes(rec, a, b);
            break;
        }
        case 0: {
            void * __ptr32 __uptr a = EftHitArena_AllocSphere();
            void * __ptr32 __uptr b = EftHitArena_AllocSphere();

            ColSphere_Set(a, &w->pos, radius);
            ColSphere_Set(b, &w->prev, radius);
            EftHit_SetShapeSpheres(rec, a, b);
            break;
        }
        default:
            return;
    }
    EftHit_Add(rec);
}


void EftRingShot_Draw(s32 objId, EftTask *task, EftModel *model, s32 mode) {
    EftRingShot * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*model->mask & (1 << part)) {
            EftModelPartDef * __ptr32 __uptr def = model->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 spawn;

                if (EftEmit_IsPartDeferred(model, def->unk0, sub)) {
                    continue;
                }
                if (mode == 0) {
                    spawn = EftEmit_GetFlagsFromReq(model, &w->inst, objId, part, sub, w->flags & 0x1,
                                          w->flags & 0x4);
                } else {
                    spawn = EftEmit_GetResetFlags(model, &w->inst, part, sub);
                }
                if (w->flags & 0x80) {
                    spawn = 2;
                }
                if (spawn != 0) {
                    EftEmit_SpawnOwn(model, &w->inst, w->unk2D0, &w->pos, &w->dir, part, sub, spawn, w->drawSize);
                }
            }
        }
    }
}


void EftRingShot_Init(EftTask *task, EftTechArg *arg) {
    EftRingShotMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftModel * __ptr32 __uptr model;
    EftTechDef * __ptr32 __uptr def;
    s32 id;

    memset(w, 0, sizeof(EftRingShot));
    w->arg = arg;
    model = &mgr->model;
    def = arg->def;
    w->speed = def->speed;
    w->unk5CC = def->unk38;
    w->size = def->size;
    w->drawSize = def->size;
    w->total = def->unk9 * def->count;
    w->hitSize = w->size;
    w->model = model;
    EftEmit_InitState(model, &w->inst);
    w->life = EftEmit_GetEndFrames(w->model);
    id = def->id;
    if (id == 0x26D) {
        w->type = 0;
    } else if (id == 0x18D) {
        w->type = 1;
    } else if (id == 0x156) {
        w->type = 2;
    } else if (id == 0x1DC) {
        w->type = 2;
    } else if (id == 0x2EC) {
        w->type = 2;
    } else if (id == 0x197) {
        w->type = 3;
    } else if (id == 0x198) {
        w->type = 3;
    } else if (id == 0x200) {
        w->type = 3;
    } else if (id == 0x2A4) {
        w->type = 3;
    }
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftRingShot_Term(EftTask *task) {
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    EftEmit_TermState(w->model, &w->inst);
    if (!(w->flags & 0x400)) {
        EftShot_SetHeldFlagA8(arg->objId);
    }
    if (arg->def->unk4 != 0) {
        EftShot_SetHeldFlagA9(arg->objId);
    }
}


void EftRingShot_Update(EftTask *task) {
    s32 advance = 0;
    EftRingShot * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    s32 alive;

    if (BtlScene_IsCharStopped(arg->objId)) {
        return;
    }
    EftEmit_UpdateNodesReq(arg, w->unk2D0);
    if (!(w->flags & 0x40)) {
        if (EftShot_TestBits(arg->objId, 2)) {
            EftAim_GetDir(&w->dir, w->unk2F0, arg->objId);
            task->step = 0;
            w->flags |= 0x40;
        } else if (EftShot_TestBits(arg->objId, 4)) {
            task->step = 0;
            w->flags |= 0x40;
        }
    }
    if (w->flags & 0x40) {
        switch (task->step) {
            case 0:
                if (EftShot_TestBits(arg->objId, 4)) {
                    w->flags |= 0x10;
                    switch (w->type) {
                        case 0:
                        case 1:
                            BtlCharApi_GetNodePos(arg->objId, 0x11, &w->start);
                            Vec4_Copy(&w->pos, &w->start);
                            BtlCharApi_GetNodePos(arg->objId, 0x11, &w->prev);
                            EftAim_GetDirKeep(arg, &w->dir, &w->pos, arg->objId);
                            Vec3_Scale(&w->vel, &w->dir, w->speed);
                            break;
                        case 2:
                            Vec4_Copy(&w->start, &w->unk330);
                            Vec4_Copy(&w->pos, &w->start);
                            BtlCharApi_GetNodePos(arg->objId, 0x11, &w->prev);
                            EftAim_GetDirKeep(arg, &w->dir, &w->pos, arg->objId);
                            Vec3_Scale(&w->vel, &w->dir, w->speed);
                            break;
                        case 3:
                            break;
                    }
                    task->step = 1;
                }
                break;
            case 2:
                if (!(w->flags & 0x20)) {
                    Vec4_Copy(&w->prev, &w->pos);
                }
                if (EftShot_TestBits(arg->objId, 8)) {
                    w->flags |= 0x8 | 0x1;
                    task->step = 3;
                }
                break;
            case 1:
                advance = 1;
                break;
            case 3:
                advance = 1;
                break;
        }
    }
    alive = EftRingShot_UpdateShots(arg->objId, task);
    if (!alive) {
        if (w->flags & 0x100) {
            w->flags |= 0x1;
        }
    }
    if (EftShot_TestBits(arg->objId, 0x400)) {
        if (!(w->flags & 0x8)) {
            w->flags |= 0x4;
        }
        w->flags |= 0x1;
    }
    EftRingShot_Draw(arg->objId, task, w->model, 0);
    if (advance) {
        task->step++;
    }
    if (w->flags & 0x1) {
        w->timer += 0x800000p-23f;
    }
    if (!alive && (w->flags & 0x2)) {
        BtlTask_SetDead(task);
    } else if (w->flags & 0x1) {
        if ((w->flags & 0x4) || w->timer >= w->life) {
            w->flags |= 0x2;
        }
    } else if (arg->def->flags & 1) {
        if (w->flags & 0x10) {
            EftEmit_UpdateTrailWidth(w->model, &w->inst);
            switch (w->type) {
                case 0:
                case 1:
                    break;
                case 2:
                    if (!(w->flags & 0x400)) {
                        EftRingShot_AddHit(task, 1);
                    }
                    break;
                case 3:
                    EftRingShot_AddHit(task, 0);
                    break;
            }
        }
    }
}


void EftRingShot_PostUpdate(EftTask *task) {
    EftRingShot * __ptr32 __uptr w = task->work;
    Vec4 move;

    if (BtlScene_IsCharStopped(w->arg->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->model, &w->inst);
    EftRingShot_ReapShots(task);
    if (task->hit & 1) {
        Vec3_Sub(&move, &task->hitPos, &w->pos);
        Vec3_Copy(&w->pos, &task->hitPos);
        Vec3_Add(&w->prev, &w->prev, &move);
        if (!(w->flags & 0x20)) {
            w->flags |= 0x20;
        }
    } else {
        w->flags &= ~0x20;
    }
    if (task->hit & 4) {
        w->flags |= 0x1;
    }
}


void EftRingShot_Reset(EftTask *task) {
    EftRingShot * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->model, &w->inst);
    }
    BtlTask_SetDead(task);
}


void EftRingShot_Nop(void) {
}


void EftRingShotMgr_Init(EftTask *task, EftTechArg *arg) {
    EftRingShotMgr * __ptr32 __uptr mgr = task->work;

    EftShot_Nop(sizeof(EftRingShotMgr));
    memset(mgr, 0, sizeof(EftRingShotMgr));
    EftEmit_LoadSet(arg, &mgr->model, 0, arg->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, sizeof(EftRingShot));
}


void EftRingShotMgr_Term(EftTask *task) {
    EftRingShotMgr * __ptr32 __uptr mgr = task->work;

    EftEmit_FreeSet(&mgr->model);
}


void EftRingShotMgr_Update(EftTask *task) {
    EftRingShotMgr * __ptr32 __uptr mgr = task->work;

    EftEmit_BeginFrame(&mgr->model);
}


void EftRingShotMgr_Reset(void) {
}
