# 1 "/src/src/battle/eft_l_c.c"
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
# 1 "/src/src/battle/eft_l_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_l_c.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_l_c.c" 2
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
# 5 "/src/src/battle/eft_l_c.c" 2
# 17 "/src/src/battle/eft_l_c.c"
extern void *memset(void *dst, s32 c, u32 n);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
extern void *BtlTask_CreateChildList(EftTask *task, s32 count, s32 workSize);
extern EftTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask);

extern void EftEmit_LoadSet(void *arg, void *model, s32 a2, s32 *pack, s32 a4, s32 a5);
extern void EftEmit_FreeSet(void *model);
extern void EftEmit_BeginFrame(void *model);
extern s32 EftEmit_GetEndFrames(EftModel *model);
extern void EftEmit_InitState(EftModel *model, EftModelInst *inst);
extern void EftEmit_TermState(EftModel *model, EftModelInst *inst);
extern s32 EftEmit_GetFlagsFromMask(EftModel *model, EftModelInst *inst, s32 objId, s32 part, s32 sub, s32 end, s32 fast, s32 mask);
extern void EftEmit_Spawn(EftModel *model, EftModelInst *inst, void *nodes, Vec4 *pos, Vec4 *dir, s32 objId, s32 node,
                          s32 arg7, s32 part, s32 sub, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftModel *model, EftModelInst *inst);
extern s32 EftEmit_UpdateAlive(EftModel *model, EftModelInst *inst);
extern void EftEmit_SetNode(void *nodes, s32 slot, s32 node, Vec4 *pos);
extern void EftEmit_RefreshFixedNodes(s32 objId, void *nodes);
extern void EftChar_SetList(s32 side, s32 arg1, void *list);
extern void *EftChar_GetList(s32 objId, s32 kind);
extern void EftCharSlot_SetAbsorb(s32 objId, EftTask *task);
extern void EftCharSlot_ClearAbsorb(s32 objId);
extern EftTask *EftCharSlot_GetAbsorb(s32 objId);
extern void BtlTask_SetDead(EftTask *task);
extern void BtlTask_SetOwnerTag(EftTask *task, s32 flag);
extern EftTask *BtlTask_GetParent(EftTask *task);

extern u8 gEftAbsorbClass[0x18];


void EftAbsorb_DrawOne(s32 objId, EftTask *task, EftModel *model, EftModelInst *inst, Vec4 *pos, Vec4 *dir) {
    EftAbsorb * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*model->mask & (1 << part)) {
            EftModelPartDef * __ptr32 __uptr def = model->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 spawn = EftEmit_GetFlagsFromMask(model, inst, objId, part, sub, w->flags & 0x2, 0, w->unk848);

                if (spawn != 0) {
                    EftEmit_Spawn(model, inst, w->unk5F0, pos, dir, objId, 0, 3, part, sub, spawn, w->scale);
                }
            }
        }
    }
}


void EftAbsorb_Init(EftTask *task, EftAbsorbArg *arg) {
    EftAbsorbMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftAbsorb * __ptr32 __uptr w = task->work;
    EftAbsorbOwner * __ptr32 __uptr owner = &w->owner;
    EftModel * __ptr32 __uptr model = mgr->model;
    Vec4 a;
    Vec4 b;

    memset(w, 0, sizeof(EftAbsorb));
    *owner = arg->owner;
    w->hands = arg->hands;
    w->scale = w->owner.scale;
    w->flags |= 0x1;
    w->model = model;
    EftEmit_InitState(model, &w->inst[0]);
    EftEmit_InitState(w->model, &w->inst[1]);
    w->flags |= 0x8;
    w->life = EftEmit_GetEndFrames(w->model);
    BtlTask_SetOwnerTag(task, ((owner->objId)==0 ? 0x800u : ((unsigned)(owner->objId)-2<14) ? ((unsigned)((owner->objId)-1)<<20) : 0x1000u));
    if (w->hands == 0) {
        BtlCharApi_GetNodePos(owner->objId, 0x36, &w->pos[0]);
        Vec4_Set(&w->dir[0], 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        w->unk848 |= 1;
        EftEmit_SetNode(w->unk5F0, 0, 0x36, 0);
    } else {
        BtlCharApi_GetNodePos(owner->objId, 0x15, &w->pos[0]);
        BtlCharApi_GetNodePos(owner->objId, 0x23, &w->pos[1]);
        w->unk848 |= 2;
        EftEmit_SetNode(w->unk5F0, 1, 0x36, 0);
        BtlCharApi_GetNodePos(owner->objId, 0x14, &a);
        BtlCharApi_GetNodePos(owner->objId, 0x22, &b);
        Vec3_Sub(&w->dir[0], &w->pos[0], &a);

        Vec3_Sub(&w->dir[1], &w->pos[0], &b);
        Vec3_Normalize(&w->dir[0], &w->dir[0]);
        Vec3_Normalize(&w->dir[1], &w->dir[1]);
        w->dir[0].w = 0x800000p-23f;
        w->dir[1].w = 0x800000p-23f;
    }
}


void EftAbsorb_Term(EftTask *task) {
    EftAbsorb * __ptr32 __uptr w = task->work;
    EftAbsorbOwner * __ptr32 __uptr owner = &w->owner;

    EftEmit_TermState(w->model, &w->inst[0]);
    EftEmit_TermState(w->model, &w->inst[1]);
    w->flags = 0;
    if (w->hands == 0) {
        EftCharSlot_ClearAbsorb(owner->objId);
    }
}


void EftAbsorb_Update(EftTask *task) {
    EftAbsorb * __ptr32 __uptr w = task->work;
    EftAbsorbOwner * __ptr32 __uptr owner = &w->owner;
    void * __ptr32 __uptr nodes;
    Vec4 a;
    Vec4 b;
    s32 i;

    if (!BtlScene_IsEffectStopped(owner->objId, 3)) {
        if (w->hands == 0) {
            BtlCharApi_GetNodePos(owner->objId, 0x36, &w->pos[0]);
            if (BtlCharApi_ObjTestAttr(owner->objId, 0x400)) {
                w->unk848 |= 1;
                nodes = w->unk5F0;
                EftEmit_SetNode(nodes, 0, 0x36, 0);
            } else {
                nodes = w->unk5F0;
                BtlCharApi_ObjTestAttr(owner->objId, 0x1000);
            }
        } else {
            BtlCharApi_GetNodePos(owner->objId, 0x15, &w->pos[0]);
            BtlCharApi_GetNodePos(owner->objId, 0x23, &w->pos[1]);
            w->unk848 |= 2;
            nodes = w->unk5F0;
            EftEmit_SetNode(nodes, 1, 0x36, 0);
            BtlCharApi_GetNodePos(owner->objId, 0x14, &a);
            BtlCharApi_GetNodePos(owner->objId, 0x22, &b);
            Vec3_Sub(&w->dir[0], &w->pos[0], &a);
            Vec3_Sub(&w->dir[1], &w->pos[1], &b);
            Vec3_Normalize(&w->dir[0], &w->dir[0]);
            Vec3_Normalize(&w->dir[1], &w->dir[1]);
            w->dir[0].w = 0x800000p-23f;
            w->dir[1].w = 0x800000p-23f;
        }
        EftEmit_RefreshFixedNodes(owner->objId, nodes);
        if (w->hands == 0) {
            EftAbsorb_DrawOne(owner->objId, task, w->model, &w->inst[0], &w->pos[0], &w->dir[0]);
        } else {
            for (i = 0; i < 2; i++) {
                EftAbsorb_DrawOne(owner->objId, task, w->model, &w->inst[i], &w->pos[i], &w->dir[i]);
            }
        }
        if (w->flags & 0x2) {
            w->timer += 0x800000p-23f;
            if (w->timer >= w->life) {
                w->flags |= 0x4;
            }
        }
    }
    if (w->flags & 0x4) {
        BtlTask_SetDead(task);
    }
}


void EftAbsorb_Reset(EftTask *task) {
    EftAbsorb * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x20)) {
        w->flags |= 0x20;
        EftEmit_KillAll(w->model, &w->inst[0]);
        EftEmit_KillAll(w->model, &w->inst[1]);
    }
    BtlTask_SetDead(task);
}



void EftAbsorb_PostUpdate(EftTask *task) {
    EftAbsorb * __ptr32 __uptr w = task->work;

    if (w->flags & 0x10) {
        if (!EftEmit_UpdateAlive(w->model, &w->inst[0])) {
            if (w->hands == 0) {
                w->flags &= ~0x8;
            } else {
                w->flags |= 0x2;
            }
        } else {
            w->flags |= 0x8;
        }
        w->unk848 = 0;
    }
    w->flags |= 0x10;
}


void EftAbsorb_Nop(void) {
}



void EftAbsorbMgr_Init(EftTask *task, s32 *arg) {
    EftAbsorbMgr * __ptr32 __uptr mgr = task->work;
    EftAbsorbModel * __ptr32 __uptr model;
    s32 * __ptr32 __uptr pack;
    void * __ptr32 __uptr list;

    mgr->model = ({ __auto_type __r2l1 = (sizeof(EftAbsorbModel)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(mgr->model, 0, sizeof(EftAbsorbModel));
    model = (EftAbsorbModel * __ptr32 __uptr )mgr->model;
    pack = BtlScene_GetCharPackEntry(arg[0], 0xB);
    model->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, model, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, 6, sizeof(EftAbsorb));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftAbsorbMgr_Term(EftTask *task) {
    EftAbsorbMgr * __ptr32 __uptr mgr = task->work;

    if (((EftAbsorbModel * __ptr32 __uptr )mgr->model)->pack != 0) {
        EftEmit_FreeSet(mgr->model);
    }
    if (mgr->model != 0) {
        ({ __auto_type __r2l3 = (mgr->model); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    }
}


void EftAbsorbMgr_Update(EftTask *task) {
    EftAbsorbMgr * __ptr32 __uptr mgr = task->work;

    if (((EftAbsorbModel * __ptr32 __uptr )mgr->model)->pack != 0) {
        EftEmit_BeginFrame(mgr->model);
    }
}



s32 EftAbsorb_Start(EftAbsorbOwner *arg) {
    EftAbsorbArg init;
    void * __ptr32 __uptr list;
    EftTask * __ptr32 __uptr task;

    init.owner = *arg;
    init.hands = 0;
    if (EftCharSlot_GetAbsorb(init.owner.objId) != 0) {
        return 0;
    }
    list = EftChar_GetList(init.owner.objId, 9);
    if (list == 0) {
        return 0;
    }
    task = BtlTaskList_AddTail(list, gEftAbsorbClass, &init);
    if (task == 0) {
        return 0;
    }
    EftCharSlot_SetAbsorb(init.owner.objId, task);
    return 1;
}


s32 EftAbsorb_Stop(s32 objId) {
    EftTask * __ptr32 __uptr task = EftCharSlot_GetAbsorb(objId);

    EftAbsorb * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->flags |= 0x2;
    return 1;
}


void EftAbsorb_StartHands(EftAbsorbOwner *arg) {
    EftAbsorbArg init;
    void * __ptr32 __uptr list;

    init.owner = *arg;
    init.hands = 1;
    list = EftChar_GetList(init.owner.objId, 9);
    if (list != 0) {
        BtlTaskList_AddTail(list, gEftAbsorbClass, &init);
    }
}
