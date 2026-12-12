# 1 "/src/src/battle/eft_l_d.c"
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
# 1 "/src/src/battle/eft_l_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_l_d.c" 2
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
# 3 "/src/src/battle/eft_l_d.c" 2
# 13 "/src/src/battle/eft_l_d.c"
extern s32 Port_Rand(void);

extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Mathf_Cos(f32 angle);
extern f32 Mathf_Sin(f32 angle);

extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlCharApi_GetPartUnk5C(s32 objId, s32 part);


extern void EftSpdLine_AddTrail(s32 objId, Vec4 pos, Vec4 dir);





extern void EftSpdLine_AddStreak(s32 objId, Vec4 from, Vec4 to, Vec4 dir, f32 width, f32 life, f32 fade);





extern void * __ptr32 __uptr gEftSpdLine;



typedef struct EftSpdLineNode {
    s32 node;
    s32 node2;
} EftSpdLineNode;






s32 EftSpdLine_SpawnBodyTrails(s32 objId) {
    f32 extra = 0x0p0f;
    Vec4 pos;
    Vec4 p0;
    Vec4 back;
    Vec4 dir;
    static const EftSpdLineNode sNodes[11] = {
        { 0x0A, 0x08 }, { 0x08, -1 }, { 0x0E, 0x0C }, { 0x0C, -1 }, { 0x13, 0x14 }, { 0x14, 0x15 },
        { 0x21, 0x22 }, { 0x22, 0x23 }, { 0x10, 0x11 }, { 0x11, 0x30 }, { 0x30, -1 },
    };
    static const EftVec sUp = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftVec up = sUp;
    Vec4 up2;
    Vec4 side;
    Vec4 p1;
    u32 i;
    s32 j;
    f32 angle;
    f32 radius;
    f32 len;

    if (gEftSpdLine == 0) {
        return 0;
    }
    BtlCharApi_GetDir(objId, &dir);
    Vec4_Scale(&back, &dir, (-0x800000p-23f));
    Vec3_Normalize(&back, &back);
    Vec3_Cross(&side, &back, (Vec4 * __ptr32 __uptr )&up);
    Vec3_Normalize(&side, &side);
    Vec3_Cross(&up2, &back, &side);
    Vec3_Normalize(&up2, &up2);
    for (i = 0; i < 11; i++) {
        BtlCharApi_GetNodePos(objId, sNodes[i].node, &p0);
        if (sNodes[i].node2 >= 0) {
            BtlCharApi_GetNodePos(objId, sNodes[i].node2, &p1);
            Vec4_Sub(&p1, &p1, &p0);
            len = Vec3_Length(&p1);
            if (len > 0xc00000p-21f) {
                extra = len / 0xc00000p-21f;
            }
        }
        angle = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
        radius = ((f32)Port_Rand() / 0xffffffp7f) + 0x0p0f;
        ({ __auto_type __r2l1 = (Mathf_Cos(angle) * radius * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l2 = (&side); __auto_type __r2l3 = (&dir); Vec4_Scale(__r2l3, __r2l2, __r2l1); });
        Vec4_Add(&pos, &p0, &dir);
        ({ __auto_type __r2l4 = (Mathf_Sin(angle) * radius * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l5 = (&up2); __auto_type __r2l6 = (&dir); Vec4_Scale(__r2l6, __r2l5, __r2l4); });
        Vec4_Add(&pos, &pos, &dir);
        ({ __auto_type __r2l7 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-21f + 0xc00000p-23f) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l8 = (&back); __auto_type __r2l9 = (&dir); Vec4_Scale(__r2l9, __r2l8, __r2l7); });
        Vec4_Add(&pos, &pos, &dir);
        EftSpdLine_AddTrail(objId, *(Vec4 * __ptr32 __uptr )(&pos), *(Vec4 * __ptr32 __uptr )(&back));
        if (extra > 0x0p0f) {
            for (j = 0; j < (s32)extra; j++) {
                angle = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
                radius = ((f32)Port_Rand() / 0xffffffp7f) + 0x0p0f;
                ({ __auto_type __r2l10 = (Mathf_Cos(angle) * radius * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l11 = (&side); __auto_type __r2l12 = (&dir); Vec4_Scale(__r2l12, __r2l11, __r2l10); });
                Vec4_Add(&pos, &p0, &dir);
                ({ __auto_type __r2l13 = (Mathf_Sin(angle) * radius * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l14 = (&up2); __auto_type __r2l15 = (&dir); Vec4_Scale(__r2l15, __r2l14, __r2l13); });
                Vec4_Add(&pos, &pos, &dir);
                ({ __auto_type __r2l16 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-21f + 0xc00000p-23f) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f)); __auto_type __r2l17 = (&back); __auto_type __r2l18 = (&dir); Vec4_Scale(__r2l18, __r2l17, __r2l16); });
                Vec4_Add(&pos, &pos, &dir);
                EftSpdLine_AddTrail(objId, *(Vec4 * __ptr32 __uptr )(&pos), *(Vec4 * __ptr32 __uptr )(&back));
            }
        }
    }
    return 1;
}


s32 EftSpdLine_SpawnPartStreaks(s32 objId, Vec4 *dir, s32 part) {
    Vec4 pos;
    Vec4 end;
    Vec4 back;
    Vec4 tmp;
    static const EftVec sUp = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftVec up = sUp;
    Vec4 up2;
    Vec4 side;
    f32 size;
    f32 angle;
    f32 radius;
    f32 lead;
    f32 width;
    s32 i;

    if (gEftSpdLine == 0) {
        return 0;
    }
    size = BtlCharApi_GetPartUnk5C(objId, part) * 0xccccccp-25f;
    if (size < 0xccccccp-24f) {
        size = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xccccccp-24f;
    }
    Vec4_Scale(&back, dir, (-0x800000p-23f));
    Vec3_Normalize(&back, &back);
    Vec3_Cross(&side, &back, (Vec4 * __ptr32 __uptr )&up);
    Vec3_Normalize(&side, &side);
    Vec3_Cross(&up2, &back, &side);
    Vec3_Normalize(&up2, &up2);
    for (i = 0; i < 15; i++) {
        BtlCharApi_GetNodePos(objId, part, &pos);
        angle = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
        radius = ((f32)Port_Rand() / 0xffffffp7f) * 0xe66666p-23f + 0xccccccp-27f;
        lead = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0xc00000p-23f;
        radius *= size;
        lead *= size;
        ({ __auto_type __r2l19 = (Mathf_Cos(angle) * radius); __auto_type __r2l20 = (&side); __auto_type __r2l21 = (&tmp); Vec4_Scale(__r2l21, __r2l20, __r2l19); });
        Vec4_Add(&pos, &pos, &tmp);
        ({ __auto_type __r2l22 = (Mathf_Sin(angle) * radius); __auto_type __r2l23 = (&up2); __auto_type __r2l24 = (&tmp); Vec4_Scale(__r2l24, __r2l23, __r2l22); });
        Vec4_Add(&pos, &pos, &tmp);
        Vec4_Scale(&tmp, &back, lead);
        Vec4_Sub(&pos, &pos, &tmp);
        ({ __auto_type __r2l25 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0xc00000p-22f) * size); __auto_type __r2l26 = (&back); __auto_type __r2l27 = (&tmp); Vec4_Scale(__r2l27, __r2l26, __r2l25); });
        Vec4_Add(&end, &pos, &tmp);
        width = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0x800000p-23f) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        ({ __auto_type __r2l28 = (0xccccccp-26f); __auto_type __r2l29 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb851ebp-27f + 0xf5c28fp-28f); __auto_type __r2l30 = (width); __auto_type __r2l31 = (*(Vec4 * __ptr32 __uptr )(&back)); __auto_type __r2l32 = (*(Vec4 * __ptr32 __uptr )(&end)); __auto_type __r2l33 = (*(Vec4 * __ptr32 __uptr )(&pos)); __auto_type __r2l34 = (objId); EftSpdLine_AddStreak(__r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, __r2l28); });
    }
    return 1;
}
