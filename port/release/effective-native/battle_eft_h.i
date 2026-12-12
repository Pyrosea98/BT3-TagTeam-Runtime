# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c" 2
# 1 "include/battle/eft_h.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_h.h" 2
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
# 6 "include/battle/eft_h.h" 2
# 39 "include/battle/eft_h.h"
typedef struct EftHTaskClass {
               void * __ptr32 __uptr update;
               void * __ptr32 __uptr init;
               void * __ptr32 __uptr term;
               void * __ptr32 __uptr postUpdate;
               void * __ptr32 __uptr reset;
               void * __ptr32 __uptr draw;
} EftHTaskClass;


typedef struct EftHTask {
               u8 kill;
               u8 state;
               u8 unk2[2];
               s32 flags;
               u16 unk8;
               u8 unkA[0x16];
               void * __ptr32 __uptr list;
               void * __ptr32 __uptr children;
               void * __ptr32 __uptr unk28[4];
               void * __ptr32 __uptr data;
               s32 unk3C;
} EftHTask;



typedef struct EftShotParam {
               s16 id;
               s16 unk2;
               s8 kind;
               s8 unk5;
               s8 unk6;
               s8 unk7;
               s8 unk8;
               s8 shots;
               s8 unkA;
               s8 unkB;
               s8 unkC;
               s8 type;
               s8 unkE[6];
               s8 unk14;
               s8 unk15;
               s16 unk16[6];
               s16 unk22;
               s16 unk24;
               s16 unk26;
               s32 life;
               f32 unk2C;
               f32 unk30;
               f32 unk34;
               f32 unk38;
               s32 flags;
               s16 unk40;
               s16 unk42;
               s16 volley;
               s16 unk46;
               s16 unk48;
               s16 unk4A;
               f32 unk4C;
               f32 unk50;
               f32 unk54;
               s8 unk58[8];
               f32 unk60[8];
               s16 unk80;
               s16 unk82;
               f32 unk84;
               f32 unk88;
} EftShotParam;


typedef struct EftHStartArg {
               s32 chr;
               s32 slot;
               s32 unk8;
               s32 unkC;
               f32 time;
               f32 unk14;
               f32 unk18;
} EftHStartArg;


typedef struct EftHSlot {
               EftHStartArg arg;
               s32 * __ptr32 __uptr pack;
               s32 chr;
               EftShotParam * __ptr32 __uptr param;
               EftHTask * __ptr32 __uptr task;
               u8 unk2C[0x14];
               s32 unk40;
               u8 unk44[0xC];
} EftHSlot;


typedef struct EftHChar {
                EftHSlot slot[6];
                EftShotParam param[6];
                void * __ptr32 __uptr list;
                EftHTask * __ptr32 __uptr task;
                s32 unk530;
                u8 unk534[0xC];
} EftHChar;


typedef struct EftHMgr {
               void * __ptr32 __uptr list;
               EftHChar * __ptr32 __uptr chars;
} EftHMgr;


typedef struct EftShotClassRow {
               EftHTaskClass * __ptr32 __uptr group;
               EftHTaskClass * __ptr32 __uptr inst;
               s32 unk8;
} EftShotClassRow;


typedef struct EftSkillSrc {
               s32 flags[2];
               s32 unk8[2];
               u16 id[2];
               u16 unk14[2];
               f32 time[2];
               f32 unk20[2];
               f32 unk28[2];
               f32 unk30[2];
               u8 unk38[2];
               u8 unk3A[2];
               u8 unk3C[2];
               u8 unk3E[2];
               u8 unk40[2];
               u8 unk42[2];
               u8 unk44[2];
               u8 unk46[2];
               u8 unk48[6][2];
               u8 unk54[6][2];
               u8 type[2];
               u8 unk62[2];
               u8 unk64[0xA];
               u8 unk6E[2];
               u8 unk70[2];
} EftSkillSrc;

typedef struct EftSuperSrc {
                s32 flags[3];
                s32 unkC[3];
                u16 id[3];
                u16 unk1E[3];
                f32 time[3];
                f32 unk30[3];
                f32 unk3C[3];
                f32 unk48[3];
                f32 unk54[3];
                f32 unk60[3];
                f32 unk6C[3];
                f32 unk78[3];
                f32 unk84[3];
                u8 unk90[3];
                u8 unk93[3];
                u8 unk96[3];
                u8 unk99[3];
                u8 unk9C[3];
                u8 unk9F[3];
                u8 unkA2[3];
                u8 unkA5[3];
                u8 unkA8[6][3];
                u8 unkBA[8][3];
                u8 unkD2[2];
                f32 unkD4[8][3];
                u8 unk134[3];
                u8 unk137;
                u8 type[3];
                u8 unk13B[3];
                u8 unk13E[0x1E];
                u8 unk15C[3];
                u8 unk15F[3];
                u8 unk162[3];
                u8 unk165[0xAF];
                f32 unk214[3];
} EftSuperSrc;







typedef struct EftSetHead {
               u32 mask;
               u8 nGroups;
               u8 nParts;
               u8 unk6;
               u8 unk7;
               f32 unk8;
               f32 unkC[2];
               f32 unk14;
               f32 unk18;
               f32 unk1C;
               u8 unk20;
               u8 unk21;
               u8 unk22;
               u8 unk23[2];
               u8 unk25;
               u8 unk26;
               u8 phaseMask;
               f32 unk28;
               f32 unk2C;
               f32 unk30[2];
               f32 unk38;
               f32 unk3C;
} EftSetHead;


typedef struct EftSetGroupDef {
               u8 kind;
               u8 nParts;
               u8 nRes;
               u8 unk3[0x1D];
} EftSetGroupDef;


typedef struct EftSetDef {
               u8 flags;
               u8 res;
               u8 unk2;
               u8 unk3;
               u8 unk4;
               u8 unk5;
               u8 unk6;
               u8 unk7;
               u8 phase;
               u8 endPhase;
               u8 unkA;
               u8 unkB[5];
               f32 unk10;
               f32 unk14;
               f32 unk18;
               f32 unk1C;
               u8 unk20[0x14];
               u8 unk34;
               u8 unk35;
               u8 unk36;
               u8 unk37[9];
} EftSetDef;

typedef struct EftSetGroup {
               EftSetGroupDef * __ptr32 __uptr entry;
               EftSetDef * __ptr32 __uptr parts;
               u8 firstPart;
               u8 firstPair;
               u8 firstRes;
               u8 cat;
               u8 catFirst;
               u8 unkD[3];
} EftSetGroup;

typedef struct EftSetPair {
               s32 * __ptr32 __uptr a;
               s32 * __ptr32 __uptr b;
} EftSetPair;
# 306 "include/battle/eft_h.h"
typedef struct EftSet {
                EftSetHead * __ptr32 __uptr head;
                EftSetGroupDef * __ptr32 __uptr entries;
                EftSetDef * __ptr32 __uptr parts;
    union {
        struct {
                        EftSetGroup group[19];
                        s32 * __ptr32 __uptr res[32];
                        EftSetPair pair[40];
                        u8 * __ptr32 __uptr array[4];
                        s32 count[4];
        };
                    s32 * __ptr32 __uptr resAt[76 + 32];
                    EftSetPair pairAt[54 + 40];
                    s32 countAt[192 + 4];
    };
                void * __ptr32 __uptr owner;
                s32 * __ptr32 __uptr extra;
} EftSet;


typedef struct EftSetState {
                void * __ptr32 __uptr handle[2][40];
                u8 flag[40];
                f32 unk168[40];
                u8 unk208[0xA0];
                f32 unk2A8;
                f32 unk2AC;
                f32 unk2B0;
                f32 unk2B4;
                f32 unk2B8;
                f32 unk2BC;
                f32 unk2C0;
                f32 unk2C4;
                void * __ptr32 __uptr owner;
} EftSetState;



typedef struct EftSetHandles {
               void * __ptr32 __uptr h[40];
} EftSetHandles;
# 366 "include/battle/eft_h.h"
typedef struct Vec4Q {
    f32 x, y, z, w;
} __attribute__((aligned(16))) Vec4Q;


typedef struct EftEmitLightArg {
               Vec4Q pos;
               s32 color[4];
               f32 unk20;
               f32 unk24;
               f32 unk28;
               f32 unk2C;
               f32 unk30;
               s32 unk34;
               s32 unk38;
               s32 chr;
               s32 unk40;
               s32 unk44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
} EftEmitLightArg;


typedef struct EftEmitArg2 {
               u8 chr;
               u8 type;
               u8 unk2;
               u8 unk3;
               s32 * __ptr32 __uptr tex;
               u8 * __ptr32 __uptr res;
               f32 rate;
} EftEmitArg2;


typedef struct EftEmitArgA {
               Vec4Q pos;
               Vec4Q dir;
               s32 chr;
               s32 unk24;
               f32 rate;
               f32 size;
               u8 * __ptr32 __uptr res;
               s32 * __ptr32 __uptr texA;
               s32 * __ptr32 __uptr texB;
} EftEmitArgA;


typedef struct EftEmitArg17 {
               Vec4Q pos;
               Vec4Q dir;
               s32 type;
               s32 chr;
               s32 unk28;
               f32 rate;
               f32 size;
               u8 * __ptr32 __uptr res;
               s32 * __ptr32 __uptr texA;
               s32 * __ptr32 __uptr texB;
} EftEmitArg17;


typedef struct EftEmitArg14 {
               s32 chr;
               s32 unk4;
               f32 rate;
               Vec4Q pos;
               Vec4Q dir;
               f32 size;
               s32 * __ptr32 __uptr tex;
               u8 * __ptr32 __uptr res;
} EftEmitArg14;


typedef struct Vec4A {
    f32 x, y, z, w;
} __attribute__((aligned(8))) Vec4A;




typedef struct EftVolleyPose {
                u8 unk0[0x20];
                Vec4 target;
                u8 unk30[0x20];
                s32 node;
                u8 unk54[0xC];
                Vec4 nodePos;
                u8 unk70[0x1E0];
} __attribute__((aligned(8))) EftVolleyPose;

typedef struct EftVolleyShot {
               Vec4 pos;
               Vec4 dir;
               Vec4 unk20;
               Vec4 unk30;
               s32 flags;
               f32 time;
               void * __ptr32 __uptr handle;
               s32 unk4C;
} EftVolleyShot;


typedef struct EftVolleyShotArg {
               EftHSlot * __ptr32 __uptr slot;
               EftSet * __ptr32 __uptr pack;
               EftVolleyPose * __ptr32 __uptr pose;
               EftVolleyShot * __ptr32 __uptr shot;
               Vec4 * __ptr32 __uptr dir;
               s32 index;
               s32 count;
               s32 phase;
               s32 sub;
               f32 time;
               f32 unk28;
               f32 unk2C;
} EftVolleyShotArg;
# 499 "include/battle/eft_h.h"
typedef struct EftVolleyWork {
                 s32 flags;
                 f32 unk4;
                 f32 unk8;
                 f32 unkC;
                 f32 unk10;
                 f32 unk14;
                 f32 unk18;
                 f32 endTime;
                 f32 endLimit;
                 u8 unk24[0xC];
                 Vec4 aim;
                 Vec4 dir;
                 Vec4 unk50;
                 Vec4 unk60;
                 u8 unk70[0x20];
                 EftHSlot * __ptr32 __uptr slot;
                 EftSetState state;
                 EftVolleyPose pose;
                 EftSet * __ptr32 __uptr pack;
                 u8 unk5B4[0xC];
                 EftVolleyShot shot[30];
                 EftVolleyPose shotPose[2];
                 s32 fired;
                 s32 volleys;
                 s32 unk13C8;
                 s32 unk13CC;
} EftVolleyWork;


typedef struct EftShotNullWork {
               s32 unk0;
               EftHSlot * __ptr32 __uptr slot;
} EftShotNullWork;
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c" 2
# 14 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vec3_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *pos, f32 scale);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftAim_GetDir(Vec4 *out, Vec4 *target, s32 objId);
extern void EftAim_GetDirKeep(EftHSlot *slot, Vec4 *out, Vec4 *target, s32 objId);

extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlPool_GetCurrent(void);

extern void BtlScene_Reset(s32 mode);
extern s32 BtlScene_IsCharStopped(s32 objId);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);

extern void *BtlTask_CreateChildList(EftHTask *task, s32 count, s32 dataSize);
extern EftHTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_Kill(EftHTask *task);
extern void BtlTask_SetDead(EftHTask *task);
extern void BtlTask_SetOwnerTag(void *task, s32 flags);
extern EftHTask *BtlTask_GetParent(EftHTask *task);

extern s32 BtlCharApi_GetPlayerObjUnk9C(s32 player, u32 n);
extern void *BtlCharApi_GetPlayerSuperData(s32 player);
extern void *BtlCharApi_GetPlayerSkillData(s32 player);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_ObjQuery24D610(s32 objId, s32 arg1, s32 arg2);


extern s32 EftShot_TestBits(s32 objId, s32 mask);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_Nop(s32 size);
extern void EftShot_SetCurSlot(s32 chr, s32 slot);
extern void EftShot_SetCharPool(s32 chr);


extern void EftEmit_SpawnOwn(EftSet *set, EftSetState *st, EftVolleyPose *pose, Vec4 *a, Vec4 *dir, s32 type, s32 idx,
                             s32 flags, f32 scale);
extern void EftEmit_KillAll(EftSet *set, EftSetState *st);
extern s32 EftEmit_UpdateAlive(EftSet *set, EftSetState *st);
extern void EftEmit_UpdateNodesReq(EftHSlot *slot, EftVolleyPose *pose);
extern void EftEmit_UpdateTrailWidth(EftSet *set, EftSetState *st);


extern void EftTechEvt_Start(EftHSlot *slot, s32 lead, s32 life);
extern void EftTechEvt_RequestRestart(s32 objId);


extern void *EftBlastObj_Create(EftVolleyShotArg *arg);
extern void *EftBlastObj_CreateWithModel(EftVolleyShotArg *arg, s32 *extra);
extern void EftBlastObj_Stop(void *shot);
extern s32 EftBlastObj_IsAlive(void *shot);
extern void EftBlastObj_SetSel(void *shot, s32 a, s32 b, s32 c);
extern void EftBlastObj_SetTarget(void *shot, s32 a, EftVolleyShot *pos);
extern void EftBlastObj_SetFrozen(void *shot, s32 a);
extern void EftBlastObj_SetNoHit(void *shot, s32 a);
extern void EftBlastObj_SetModelAnim(void *shot, s32 a);
extern void EftBlastObj_MarkLast(void *shot);

extern void EftTexSet_Load32(u8 *res, s32 *entry);
extern void EftTexSet_Load4(u8 *res, s32 *entry);
extern void EftTexSet_Load8(u8 *res, s32 *entry);
extern void EftTexSet_Load16(u8 *res, s32 *entry);
extern s32 EftVolleyAim_GetNodeSide(s32 node);
extern void EftVolleyAim_InitShot(s32 objId, EftVolleyShot *shot, s32 aimKind, s32 arg3, s32 index, s32 count, f32 a, f32 b);
extern void EftVolleyAim_Spread(s32 objId, Vec4 *dir, s32 a, s32 b, s32 c, s32 index, s32 count);
extern void EftVolleyAim_Update(s32 objId, EftVolleyShot *shot, Vec4 *out, s32 flag, f32 time, f32 a, f32 b);

extern EftHMgr * __ptr32 __uptr gEftShot;
extern EftHTaskClass gEftShotCharClass;
extern EftShotClassRow gEftShotClass[11];

EftHSlot *EftShot_GetSlot(s32 chr, s32 slot);
f32 EftShot_GetLeadTime(EftHSlot *slot);
EftVolleyShot *EftVolley_AllocShot(EftVolleyWork *w);
void EftVolley_Fire(s32 objId, EftHTask *task, s32 phase, s32 sub);
s32 EftVolley_PruneShots(EftHTask *task);
s32 EftVolley_UpdateShots(s32 objId, EftHTask *task);
void EftVolley_Aim(s32 objId, EftHTask *task, Vec4 *target, s32 bySlot);
void EftVolley_UpdateParts(s32 objId, EftHTask *task, EftSet *set, s32 reset);
s32 EftEmit_TypeToResKind(s32 type);
void EftEmit_LoadSet(void *owner, EftSet *set, EftSetHead *head, s32 *base, s32 common, s32 idx);
void EftEmit_FreeSet(EftSet *set);
void EftEmit_BeginFrame(EftSet *set);
s32 EftEmit_GetAimKind(EftSet *set);
s32 EftEmit_GetEndFrames(EftSet *set);
s32 EftEmit_GetPhaseMask(EftSet *set);
s32 EftEmit_IsPartDeferred(EftSet *set, s32 type, s32 idx);
void EftEmit_InitState(EftSet *set, EftSetState *st);
void EftEmit_TermState(EftSet *set, EftSetState *st);
s32 EftEmit_GetFlagsFromReq(EftSet *set, EftSetState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill);
s32 EftEmit_GetFlags(EftSet *set, EftSetState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill, s32 req);
s32 EftEmit_GetResetFlags(EftSet *set, EftSetState *st, s32 type, s32 idx);
void EftEmit_TagTask(void *task, s32 chr, s32 type);


static inline s32 EftShot_TypeRow(s32 type) {
    s32 row = type + 1;

    if (type == -1) {
        row = 0;
    }
    return row;
}





void EftShot_BuildParam(s32 chr, s32 slot, EftShotParam *p, s32 blank) {
    s32 i;

    memset(p, 0, sizeof(EftShotParam));
    if (blank) {
        p->id = 0;
        p->unk2 = 100;
        p->kind = 1;
        p->unk5 = 0;
        p->unk6 = 0;
        p->unk7 = 0;
        p->unk8 = 0;
        p->shots = 1;
        p->unkA = 0;
        p->unkB = 0;
        p->unkC = 0;
        p->type = 0;
        p->unkE[0] = 3;
        p->unkE[1] = 3;
        p->unkE[2] = 3;
        p->unkE[3] = 3;
        p->unkE[4] = 3;
        p->unkE[5] = 3;
        p->unk16[0] = 0;
        p->unk16[1] = 10;
        p->unk16[2] = 20;
        p->unk16[3] = -1;
        p->unk16[4] = -1;
        p->unk16[5] = -1;
        p->unk22 = 0;
        p->unk24 = 0;
        p->life = 120;
        p->unk2C = 0x0p0f;
        p->unk30 = 0x800000p-23f;
        p->unk34 = 0xa00000p-18f;
        p->unk38 = 0x0p0f;
        p->flags = 0;
        p->unk40 = 0;
        p->unk42 = 0;
        p->volley = 1;
        p->unk50 = 0x800000p-23f;
        p->unk14 = -1;
        p->unk48 = 0;
        p->unk4A = 0;
        p->unk4C = 0x0p0f;
        p->unk54 = 0x800000p-23f;
        for (i = 0; i < 8; i++) {
            p->unk58[i] = -1;
            p->unk60[i] = 0x0p0f;
        }
        p->unk84 = 0xccccccp-27f;
        p->unk88 = 0x800000p-23f;
        p->unk80 = 0;
    } else if (slot < 2) {
        EftSkillSrc * __ptr32 __uptr d = BtlCharApi_GetPlayerSkillData(chr);
        s32 n = slot;

        p->id = d->id[n];
        p->unk2 = d->unk14[n];
        p->kind = 0;
        p->unk5 = d->unk62[n];
        p->unk6 = d->unk38[n];
        p->unk7 = 0;
        p->unk8 = d->unk3E[n];
        p->shots = d->unk3A[n];
        p->unkA = d->unk40[n];
        p->unkB = d->unk42[n];
        p->unkC = 0;
        p->type = d->type[n];
        p->unkE[0] = d->unk48[0][n];
        p->unkE[1] = d->unk48[1][n];
        p->unkE[2] = d->unk48[2][n];
        p->unkE[3] = d->unk48[3][n];
        p->unkE[4] = d->unk48[4][n];
        p->unkE[5] = d->unk48[5][n];
        p->unk16[0] = (s8)d->unk54[0][n];
        p->unk16[1] = (s8)d->unk54[1][n];
        p->unk16[2] = (s8)d->unk54[2][n];
        p->unk16[3] = (s8)d->unk54[3][n];
        p->unk16[4] = (s8)d->unk54[4][n];
        p->unk16[5] = (s8)d->unk54[5][n];
        p->unk22 = 0;
        p->unk24 = 0;
        p->life = d->time[n] * 0xf00000p-19f;
        p->unk2C = 0x0p0f;
        p->unk30 = d->unk30[n];
        p->unk34 = d->unk20[n];
        p->unk38 = d->unk28[n];
        p->flags = d->flags[n];
        p->unk40 = (s8)d->unk46[n];
        p->unk42 = (s8)d->unk44[n];
        p->volley = (s8)d->unk3C[n];
        p->unk4C = 0x0p0f;
        p->unk48 = (s8)d->unk6E[n];
        p->unk4A = (s8)d->unk70[n];
        p->unk50 = 0x800000p-23f;
        p->unk14 = -1;
        p->unk54 = 0x800000p-23f;
        for (i = 0; i < 8; i++) {
            p->unk58[i] = -1;
            p->unk60[i] = 0x0p0f;
        }
        p->unk84 = 0xccccccp-27f;
        p->unk88 = 0x800000p-23f;
        p->unk80 = 0;
    } else {
        EftSuperSrc * __ptr32 __uptr d = BtlCharApi_GetPlayerSuperData(chr);
        s32 n = slot - 2;

        p->id = d->id[n];
        p->unk2 = d->unk1E[n];
        p->kind = slot == 4 ? 2 : 1;
        p->unk5 = d->unk13B[n];
        p->unk6 = d->unk90[n];
        p->unk7 = 0;
        p->unk8 = d->unk99[n];
        p->shots = d->unk93[n];
        p->unkA = d->unk9C[n];
        p->unkB = d->unk9F[n];
        p->unkC = 0;
        p->type = d->type[n];
        p->unkE[0] = d->unkA8[0][n];
        p->unkE[1] = d->unkA8[1][n];
        p->unkE[2] = d->unkA8[2][n];
        p->unkE[3] = d->unkA8[3][n];
        p->unkE[4] = d->unkA8[4][n];
        p->unkE[5] = d->unkA8[5][n];
        p->unk16[0] = -1;
        p->unk16[5] = -1;
        p->unk16[1] = -1;
        p->unk16[2] = -1;
        p->unk16[3] = -1;
        p->unk16[4] = -1;
        p->unk22 = 0;
        p->unk24 = 0;
        p->life = d->time[n] * 0xf00000p-19f;
        p->unk2C = d->unk30[n];
        p->unk30 = d->unk6C[n];
        p->unk34 = d->unk54[n];
        p->unk38 = d->unk60[n];
        p->flags = d->flags[n];
        p->unk40 = (s8)d->unkA5[n];
        p->unk42 = (s8)d->unkA2[n];
        p->volley = (s8)d->unk96[n];
        p->unk4C = d->unk214[n];
        p->unk48 = (s8)d->unk15C[n];
        p->unk4A = (s8)d->unk15F[n];
        p->unk54 = d->unk78[n];
        p->unk50 = d->unk84[n];
        p->unk14 = d->unk162[n];
        for (i = 0; i < 8; i++) {
            p->unk58[i] = d->unkBA[i][n];
            p->unk60[i] = d->unkD4[i][n];
        }
        p->unk80 = (s8)d->unk134[n];
        p->unk84 = d->unk48[n];
        p->unk88 = d->unk3C[n];
    }
}

                                                                ;


EftHSlot *EftShot_GetSlot(s32 chr, s32 slot) {



    {extern int Port_StoryTechniqueDonor(int);int donor=Port_StoryTechniqueDonor(chr);
     if(donor>=0&&slot==4)chr=donor;}

    EftHChar * __ptr32 __uptr c = &gEftShot->chars[chr];

    return &c->slot[slot];
}


void EftShot_CreateSlotTask(s32 chr, s32 slot) {
    EftHChar * __ptr32 __uptr c = &gEftShot->chars[chr];
    EftHSlot * __ptr32 __uptr s = &c->slot[slot];
    EftHTaskClass * __ptr32 __uptr cls = gEftShotClass[EftShot_TypeRow(s->param->type)].group;

    if (cls != 0) {
        s->chr = chr;
        s->task = BtlTaskList_AddTail(c->list, cls, s);
    }
}



void EftShot_Start(EftHStartArg *arg) {
    EftHSlot * __ptr32 __uptr s = EftShot_GetSlot(arg->chr, arg->slot);
    EftHTaskClass * __ptr32 __uptr cls;
    EftHTask * __ptr32 __uptr group;

    if (s == 0) {
        return;
    }
    if (s->pack == 0) {
        return;
    }
    cls = gEftShotClass[EftShot_TypeRow(s->param->type)].inst;

    {extern int Port_StoryTechniqueDonor(int);extern void Port_Dbg3(const char *,int,int,int,int);
     if(Port_StoryTechniqueDonor(arg->chr)>=0)Port_Dbg3("story borrowed projectile type",arg->chr,arg->slot,s->param->type,s->param->id);}

    if (cls == 0) {
        return;
    }
    group = s->task;
    s->arg = *arg;
    s->unk40 = 0;
    s->param->life = arg->time * 0xf00000p-19f;

    {extern int Port_StoryTechniqueDonor(int);
     if(Port_StoryTechniqueDonor(arg->chr)>=0&&s->param->life<0x960000p-13f)s->param->life=0x960000p-13f;}

    s->param->unk34 = arg->unk14;
    s->param->unk38 = arg->unk18;
    if (s->param->kind == 0) {
        s->param->life = 60;
    }
    EftShot_SetCurSlot(arg->chr, arg->slot);
    ({ __auto_type __r2l1 = (s->param->life); __auto_type __r2l2 = (EftShot_GetLeadTime(s)); __auto_type __r2l3 = (s); EftTechEvt_Start(__r2l3, __r2l2, __r2l1); });
    BtlTaskList_AddTail(group->children, cls, s);
}


void EftShot_DestroyChar(s32 chr) {
    EftHChar * __ptr32 __uptr c = &gEftShot->chars[chr];

    if (c->task != 0) {
        BtlScene_Reset(((chr)==0 ? 2 : ((unsigned)(chr)-2<14) ? (chr)+3 : 3));
        EftShot_SetCharPool(chr);
        BtlTask_Kill(c->task);
        c->task = 0;
    }
}


void EftShot_CreateChar(s32 chr) {
    EftHChar * __ptr32 __uptr c = &gEftShot->chars[chr];
    s32 arg;

    if (c->task == 0) {
        arg = chr;
        c->task = BtlTaskList_AddTail(gEftShot->list, &gEftShotCharClass, &arg);
    }
}





f32 EftShot_GetLeadTime(EftHSlot *slot) {
    f32 t = 0xcbffffp-19f;
    EftShotParam * __ptr32 __uptr p = slot->param;

    if (p == 0) {
        return t;
    }
        switch (p->kind) {
        case 0:
            break;
        case 1:
            if (p->unk5 == 5) {
                t = 0xbfffffp-19f;
            }
            break;
        case 2:
            t = 0xbfffffp-19f;
            if (p->unk5 != 5) {
                t = 0x9bffffp-18f;
            }
            if (p->id == 0x268) {
                t = 0xa7ffffp-19f;
            }
            if (p->id == 0x290) {
                t = 0x0p0f;
            }
            break;
        }
    return t;
}


s32 EftShot_GetCharPack(s32 chr, s32 slot) {
    return BtlCharApi_GetPlayerObjUnk9C(chr, slot);
}




void EftShotNullGroup_Init(EftHTask *task) {
    BtlTask_CreateChildList(task, 2, sizeof(EftShotNullWork));
}


void EftShotNullGroup_Term(EftHTask *task) {
}


void EftShotNullGroup_Update(EftHTask *task) {
}


void EftShotNull_Init(EftHTask *task, EftHSlot *slot) {
    EftShotNullWork * __ptr32 __uptr w = task->data;

    memset(w, 0, sizeof(EftShotNullWork));
    w->slot = slot;
}


void EftShotNull_Term(EftHTask *task) {
}


void EftShotNull_Reset(EftHTask *task) {
    BtlTask_SetDead(task);
}


void EftShotNull_Update(EftHTask *task) {
    EftHSlot * __ptr32 __uptr slot = ((EftShotNullWork * __ptr32 __uptr )task->data)->slot;

    if (slot == 0) {
        BtlTask_SetDead(task);
        return;
    }
    if (slot->param == 0) {
        BtlTask_SetDead(task);
        return;
    }
    BtlTask_SetDead(task);
}


void EftShotNull_PostUpdate(EftHTask *task) {
}


void EftShotNull_Draw(EftHTask *task) {
}




EftVolleyShot *EftVolley_AllocShot(EftVolleyWork *w) {
    EftVolleyShot * __ptr32 __uptr shot = w->shot;
    EftVolleyShot * __ptr32 __uptr found = 0;
    s32 i;

    for (i = 0; i < 30; i++, shot++) {
        if (shot->handle == 0) {
            found = shot;
            memset(found, 0, sizeof(EftVolleyShot));
        }
    }
    return found;
}


void EftVolley_Fire(s32 objId, EftHTask *task, s32 phase, s32 sub) {
    EftVolleyWork * __ptr32 __uptr w = task->data;
    EftHSlot * __ptr32 __uptr slot = w->slot;
    s32 n = 1;
    s32 i;

    if (phase == 1) {
        n = slot->param->volley;
        if (n <= 0) {
            n = 1;
        }
    }
    for (i = 0; i < n; i++) {
        EftVolleyShot * __ptr32 __uptr shot = EftVolley_AllocShot(w);

        if (shot != 0) {
            s32 count = slot->param->shots;
            EftVolleyShotArg arg = { slot, w->pack, &w->pose, shot, &shot->dir, w->fired,
                                     count, phase, sub, 0x0p0f, w->unk10, w->unk4 };
            s32 node;
            EftVolleyPose * __ptr32 __uptr sp;

            if (w->flags & 0x0200) {
                shot->flags |= 2;
                node = i == 0 ? 0x1F : 0x2D;
                sp = &w->shotPose[i];
                *sp = w->pose;
                w->shotPose[i].node = node;
                BtlCharApi_GetNodePos(objId, node, &w->shotPose[i].nodePos);
                arg.pose = &w->shotPose[i];
            } else {
                if (BtlCharApi_ObjQuery24D610(objId, 0x400, 4) <= 0) {
                    shot->flags |= 2;
                }
                node = w->pose.node;
            }
            if (w->flags & 0x1000) {
                BtlCharApi_GetNodePos(objId, 0x36, &shot->pos);
                Vec4_Copy(&shot->dir, &w->aim);
                EftVolleyAim_Spread(objId, &shot->dir, 0xB, 1, 0, w->fired, count);
            } else {
                BtlCharApi_GetNodePos(objId, node, &shot->pos);
                Vec4_Copy(&shot->dir, &w->aim);
            }
            if (phase == 1) {
                arg.time = (f32)slot->param->life / 0xf00000p-19f;
                if (!(w->flags & 0x0200)) {
                    if (!(shot->flags & 4)) {
                        w->unk13C8 = EftVolleyAim_GetNodeSide(w->pose.node);
                    }
                    shot->flags |= 4;
                    ({ __auto_type __r2l4 = (w->unk8); __auto_type __r2l5 = (w->unk4); __auto_type __r2l6 = (count); __auto_type __r2l7 = (w->fired); __auto_type __r2l8 = (w->unk13C8); __auto_type __r2l9 = (EftEmit_GetAimKind(w->pack)); __auto_type __r2l10 = (shot); __auto_type __r2l11 = (objId); EftVolleyAim_InitShot(__r2l11, __r2l10, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4); });
                }
            }
            if (w->flags & 0x0400) {
                shot->handle = ({ __auto_type __r2l12 = (((EftSet * __ptr32 __uptr )BtlTask_GetParent(task)->data)->extra); __auto_type __r2l13 = (&arg); EftBlastObj_CreateWithModel(__r2l13, __r2l12); });
            } else {
                shot->handle = EftBlastObj_Create(&arg);
            }
            shot->flags |= 1;
            if (w->flags & 0x0800) {
                EftBlastObj_SetSel(shot->handle, 1, 5, 4);
            }
            if (w->flags & 0x1000) {
                EftBlastObj_SetModelAnim(shot->handle, 1);
                if (!(w->fired < count - 1)) {
                    EftBlastObj_MarkLast(shot->handle);
                }
            }
            if (phase == 1) {
                if (shot->flags & 2) {
                    EftBlastObj_MarkLast(shot->handle);
                }
            } else {
                EftBlastObj_SetNoHit(shot->handle, 1);
                EftBlastObj_SetFrozen(shot->handle, 1);
            }
            w->flags |= 0x0100;
            w->fired++;
            if (phase == 1) {
                w->volleys++;
            }
        }
    }
}


s32 EftVolley_PruneShots(EftHTask *task) {
    s32 alive = 0;
    EftVolleyShot * __ptr32 __uptr shot = ((EftVolleyWork * __ptr32 __uptr )task->data)->shot;
    s32 i;

    for (i = 0; i < 30; i++, shot++) {
        if (EftBlastObj_IsAlive(shot->handle)) {
            alive = 1;
        } else {
            shot->handle = 0;
        }
    }
    return alive;
}


s32 EftVolley_UpdateShots(s32 objId, EftHTask *task) {
    s32 phase = -1;
    s32 i = 0;
    EftVolleyWork * __ptr32 __uptr w = task->data;


    if (EftShot_TestBits(objId, 2)) {
        phase = 0;
    } else if (EftShot_TestBits(objId, 4)) {
        phase = 1;
        i = 1;
        EftTechEvt_RequestRestart(objId);
    } else if (EftShot_TestBits(objId, 0x10)) {
        phase = 3;
        i = 2;
    } else if (EftShot_TestBits(objId, 0x20)) {
        phase = 4;
        i = 3;
    } else if (EftShot_TestBits(objId, 0x40)) {
        phase = 5;
        i = 4;
    }
    if (phase >= 0 && ((EftEmit_GetPhaseMask(w->pack) >> phase) & 1)) {
        EftVolley_Fire(objId, task, phase, i);
    }
    for (i = 0; i < 30; i++) {
        EftVolleyShot * __ptr32 __uptr shot = &w->shot[i];

        if (EftBlastObj_IsAlive(shot->handle)) {
            s32 flag2 = 0;

            if (shot->flags & 2) {
                flag2 = 1;
            }
            if (shot->flags & 4) {
                EftVolleyAim_Update(objId, shot, &shot->unk30, flag2, shot->time, w->unk4, w->unk8);
                EftBlastObj_SetTarget(shot->handle, 1, shot);
            }
            if (w->flags & 0x0001) {
                EftBlastObj_Stop(shot->handle);
            }
            shot->time += 0x800000p-23f;
        }
    }
    return EftVolley_PruneShots(task);

}

static const Vec4A sAimForward = { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f };



void EftVolley_Aim(s32 objId, EftHTask *task, Vec4 *target, s32 bySlot) {
    EftVolleyWork * __ptr32 __uptr w = task->data;
    EftHSlot * __ptr32 __uptr slot = w->slot;
    s32 kind = EftEmit_GetAimKind(w->pack);

    if (bySlot) {
        EftAim_GetDirKeep(slot, &w->aim, target, objId);
    } else {
        EftAim_GetDir(&w->aim, target, objId);
    }
    Vec4_Copy(&w->dir, &w->aim);
    switch (kind) {
    case 7:
        Vec4_Set(&w->dir, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        break;
    case 8: {
        Mtx44 m;
        Vec4A fwd = sAimForward;
        f32 pitch;
        f32 yaw;

        Vec3_Clamp(&w->dir, &w->dir, (-0x800000p-23f), 0x800000p-23f);
        pitch = Mathf_Asin(-w->dir.y);
        yaw = Port_atan2f(w->dir.x, w->dir.z);
        pitch = EftMath_WrapAngle(pitch + 0xc90fdap-24f);
        yaw = EftMath_WrapAngle(yaw);
        Mtx_StoreIdentity(&m);
        Mtx_RotateX(&m, &m, pitch);
        Mtx_RotateY(&m, &m, yaw);
        Mtx_MulVec4(&w->dir, &m, (Vec4 * __ptr32 __uptr )&fwd);
        w->dir.w = 0x800000p-23f;
        Vec3_Normalize(&w->dir, &w->dir);
        break;
    }
    }
}



void EftVolley_UpdateParts(s32 objId, EftHTask *task, EftSet *set, s32 reset) {
    EftVolleyWork * __ptr32 __uptr w = task->data;
    s32 type;
    s32 i;

    for (type = 0; type < 19; type++) {
        if (set->head->mask & (1U << type)) {
            EftSetGroupDef * __ptr32 __uptr def = set->group[type].entry;


            if (def == 0) continue;


            for (i = 0; i < def->nParts; i++) {
                s32 flags;
                s32 wf;

                if (EftEmit_IsPartDeferred(set, def->kind, i)) {
                    continue;
                }
                wf = w->flags;
                if ((wf & 0x0800) && set->parts[set->group[def->kind].firstPart + i].phase == 5) {
                    continue;
                }
                if (reset == 0) {
                    flags = EftEmit_GetFlagsFromReq(set, &w->state, objId, type, i, wf & 0x0001,
                                                    wf & 0x0004);
                } else {
                    flags = EftEmit_GetResetFlags(set, &w->state, type, i);
                }
                if (w->flags & 0x0080) {
                    flags = 2;
                }
                if (flags != 0) {
                    EftEmit_SpawnOwn(set, &w->state, &w->pose, &w->unk60, &w->dir, type, i, flags, w->unk10);
                }
            }
        }
    }
}
# 739 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
void EftVolley_Init(EftHTask *task, EftHSlot *arg) {
    EftSet * __ptr32 __uptr set = BtlTask_GetParent(task)->data;
    EftVolleyWork * __ptr32 __uptr w = task->data;
    EftHSlot * __ptr32 __uptr slot = arg;
    EftShotParam * __ptr32 __uptr p;
    s32 id;

    memset(w, 0, sizeof(EftVolleyWork));
    w->slot = slot;
    p = slot->param;
    w->unk4 = p->unk34;
    w->unk8 = p->unk38;
    w->unkC = p->unk30;
    w->unk10 = p->unk30;
    w->unk14 = w->unkC;
    w->pack = set;
    EftEmit_InitState(set, &w->state);
    w->endLimit = EftEmit_GetEndFrames(w->pack);
    id = slot->param->id;
    if (id == 0x1C6) {
        w->flags |= 0x0200;
    }
    if (slot->param->flags & 0x20000) {
        w->flags |= 0x0400;
    }
    if ((u16)slot->param->id - 0x26E < 2U) {
        w->flags |= 0x0800 | 0x1000;
    }
    BtlTask_SetOwnerTag(task, ((slot->arg.chr)==0 ? 0x800u : ((unsigned)(slot->arg.chr)-2<14) ? ((unsigned)((slot->arg.chr)-1)<<20) : 0x1000u));
}


void EftVolley_Term(EftHTask *task) {
    EftVolleyWork * __ptr32 __uptr w = task->data;
    EftHSlot * __ptr32 __uptr slot = w->slot;

    EftEmit_TermState(w->pack, &w->state);
    if (slot->param->kind != 0) {
        EftShot_SetHeldFlagA8(slot->arg.chr);
    }
}


void EftVolley_Update(EftHTask *task) {
    EftVolleyWork * __ptr32 __uptr w = task->data;
    EftHSlot * __ptr32 __uptr slot = w->slot;
    s32 next = 0;
    s32 alive;

    if (BtlScene_IsCharStopped(slot->arg.chr)) {
        return;
    }
    EftEmit_UpdateNodesReq(slot, &w->pose);
    if (!(w->flags & 0x0040)) {
        if (EftShot_TestBits(slot->arg.chr, 2)) {
            EftVolley_Aim(slot->arg.chr, task, &w->pose.target, 0);
            task->state = 0;
            w->flags |= 0x0040;
        } else if (EftShot_TestBits(slot->arg.chr, 4)) {
            task->state = 0;
            w->flags |= 0x0040;
        }
    }
    if (w->flags & 0x0040) {
        switch (task->state) {
        case 0:
            if (EftShot_TestBits(slot->arg.chr, 4)) {
                w->flags |= 0x0010;
                Vec4_Copy(&w->unk50, &w->pose.nodePos);
                Vec4_Copy(&w->unk60, &w->unk50);
                EftVolley_Aim(slot->arg.chr, task, &w->unk60, 1);
                task->state = 1;
            }
            break;
        case 1:
            next = 1;
            break;
        case 2:
            if (EftShot_TestBits(slot->arg.chr, 4) && (slot->param->flags & 0x800)) {
                Vec4_Copy(&w->unk50, &w->pose.nodePos);
                Vec4_Copy(&w->unk60, &w->unk50);
                EftVolley_Aim(slot->arg.chr, task, &w->unk60, 1);
            }
            if (EftShot_TestBits(slot->arg.chr, 8)) {
                w->flags |= 0x0001 | 0x0008;
                task->state = 3;
            }
            break;
        case 3:
            next = 1;
            break;
        }
    }
    alive = EftVolley_UpdateShots(slot->arg.chr, task);
    if (alive == 0 && (w->flags & 0x0100) && !(w->volleys < slot->param->shots)) {
        w->flags |= 0x0001;
    }
    if (EftShot_TestBits(slot->arg.chr, 0x400)) {
        if (!(w->flags & 0x0008)) {
            w->flags |= 0x0004;
        }
        w->flags |= 0x0001;
    }
    EftVolley_UpdateParts(slot->arg.chr, task, w->pack, 0);
    if (next) {
        task->state++;
    }
    if (w->flags & 0x0001) {
        w->endTime += 0x800000p-23f;
    }
    if (alive == 0 && (w->flags & 0x0002)) {
        BtlTask_SetDead(task);
    } else if (w->flags & 0x0001) {
        if ((w->flags & 0x0004) || w->endTime >= w->endLimit) {
            w->flags |= 0x0002;
        }
    } else if (slot->param->flags & 1) {
        if (w->flags & 0x0010) {
            EftEmit_UpdateTrailWidth(w->pack, &w->state);
        }
    }
}


void EftVolley_PostUpdate(EftHTask *task) {
    EftVolleyWork * __ptr32 __uptr w = task->data;

    if (BtlScene_IsCharStopped(w->slot->arg.chr)) {
        return;
    }
    EftEmit_UpdateAlive(w->pack, &w->state);
    EftVolley_PruneShots(task);
    if (task->unk8 & 4) {
        w->flags |= 0x0001;
    }
}


void EftVolley_Reset(EftHTask *task) {
    EftVolleyWork * __ptr32 __uptr w = task->data;

    if (!(w->flags & 0x0080)) {
        w->flags |= 0x0080;
        EftEmit_KillAll(w->pack, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftVolley_Draw(EftHTask *task) {
}



void EftVolleyGroup_Init(EftHTask *task, EftHSlot *slot) {
    EftSet * __ptr32 __uptr set = task->data;

    EftShot_Nop(sizeof(EftSet));
    memset(set, 0, sizeof(EftSet));
    EftEmit_LoadSet(slot, set, 0, slot->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, sizeof(EftVolleyWork));
    if (slot->param->flags & 0x20000) {
        set->extra = BtlScene_GetPackEntry(slot->pack, 1);
    }
}


void EftVolleyGroup_Term(EftHTask *task) {
    EftEmit_FreeSet(task->data);
}


void EftVolleyGroup_Update(EftHTask *task) {
    EftEmit_BeginFrame(task->data);
}


void EftVolleyGroup_Reset(EftHTask *task) {
}




s32 EftEmit_TypeToResKind(s32 type) {
    s32 kind = 0;

    switch (type) {
    case 2:
        kind = 3;
        break;
    case 5:
    case 10:
    case 12:
    case 15:
    case 16:
    case 17:
    case 18:
        kind = 1;
        break;
    case 9:
        kind = 2;
        break;
    }
    return kind;
}




void EftEmit_LoadSet(void *owner, EftSet *set, EftSetHead *given, s32 *base, s32 common, s32 idx) {
    s32 nPart = 0;
    s32 nPair = 0;
    s32 nRes = 0;
    s32 i;
    EftSetHead * __ptr32 __uptr head;
    EftSetGroupDef * __ptr32 __uptr defs;
    s32 off;
    EftSetDef * __ptr32 __uptr parts;
    EftSetGroup * __ptr32 __uptr g;
    s32 next;
    s32 * __ptr32 __uptr tbl;
    s32 j;

    set->owner = owner;
    if (given != 0) {
        head = given;
    } else if (common == 1) {
        head = (EftSetHead * __ptr32 __uptr )BtlScene_GetCommonEntry(idx);
    } else {
        head = (EftSetHead * __ptr32 __uptr )BtlScene_GetPackEntry(base, idx);
    }
    off = sizeof(EftSetHead);
    set->head = head;
    defs = (EftSetGroupDef * __ptr32 __uptr )((u8 * __ptr32 __uptr )head + off);
    set->entries = defs;
    off = head->nGroups * sizeof(EftSetGroupDef) + off;
    parts = (EftSetDef * __ptr32 __uptr )((u8 * __ptr32 __uptr )head + off);
    set->parts = parts;
    tbl = set->countAt;
    for (i = 3; i >= 0; i--) {
        set->count[i] = 0;
    }
    for (i = 0; i < head->nGroups; i++) {
        EftSetGroupDef * __ptr32 __uptr def = &defs[i];
        s32 * __ptr32 __uptr count;
        s32 cOff;
        s32 n;

        g = &set->group[def->kind];
        g->parts = &parts[nPart];
        g->entry = def;
        g->firstPart = nPart;
        g->firstPair = nPair;
        g->firstRes = nRes;
        g->cat = EftEmit_TypeToResKind(def->kind);
        cOff = g->cat * sizeof(s32) + 192 * sizeof(s32);
        count = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tbl + cOff);
        g->catFirst = *count;
        n = g->entry->nParts;
        nPart += n;
        if (def->kind != 0) {
            nPair += n;
            nRes += g->entry->nRes;
            *count += g->entry->nRes;
        }
    }
    if (given != 0) {
        return;
    }
    next = idx + 1;
    if (set->count[0] > 0) {
        set->array[0] = ({ __auto_type __r2l14 = (set->count[0] * 0x208); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l15, __r2l14); });
    }
    if (set->count[1] > 0) {
        set->array[1] = ({ __auto_type __r2l16 = (set->count[1] * 0x108); __auto_type __r2l17 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l17, __r2l16); });
    }
    if (set->count[2] > 0) {
        set->array[2] = ({ __auto_type __r2l18 = (set->count[2] * 0x88); __auto_type __r2l19 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l19, __r2l18); });
    }
    if (set->count[3] > 0) {
        set->array[3] = ({ __auto_type __r2l20 = (set->count[3] * 0x48); __auto_type __r2l21 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l21, __r2l20); });
    }
    for (i = 0; i < head->nGroups; i++) {
        EftSetGroupDef * __ptr32 __uptr def = &defs[i];
        s32 two;

        if (def->kind == 0) {
            continue;
        }
        two = 1;
        g = &set->group[def->kind];
        if (def->kind == 2 || def->kind == 0xE) {
            two = 0;
        }
        for (j = 0; j < def->nRes; j++) {
            s32 n = g->firstRes + j;
            s32 m;

            if (common == 1) {
                set->resAt[76 + n] = BtlScene_GetCommonEntry(next++);
            } else {
                set->resAt[76 + n] = ({ __auto_type __r2l22 = (next++); __auto_type __r2l23 = (base); BtlScene_GetPackEntry(__r2l23, __r2l22); });
            }
            m = g->catFirst + j;
            switch (g->cat) {
            case 0:
                EftTexSet_Load32(set->array[0] + m * 0x208, set->resAt[76 + n]);
                break;
            case 1:
                EftTexSet_Load16(set->array[1] + m * 0x108, set->resAt[76 + n]);
                break;
            case 2:
                EftTexSet_Load8(set->array[2] + m * 0x88, set->resAt[76 + n]);
                break;
            case 3:
                EftTexSet_Load4(set->array[3] + m * 0x48, set->resAt[76 + n]);
                break;
            }
        }
        for (j = 0; j < def->nParts; j++) {
            s32 n = g->firstPair + j;

            if (common == 1) {
                set->pairAt[54 + n].a = BtlScene_GetCommonEntry(next++);
            } else {
                set->pairAt[54 + n].a = ({ __auto_type __r2l24 = (next++); __auto_type __r2l25 = (base); BtlScene_GetPackEntry(__r2l25, __r2l24); });
            }
            if (two) {
                if (common == 1) {
                    set->pairAt[54 + n].b = BtlScene_GetCommonEntry(next++);
                } else {
                    set->pairAt[54 + n].b = ({ __auto_type __r2l26 = (next++); __auto_type __r2l27 = (base); BtlScene_GetPackEntry(__r2l27, __r2l26); });
                }
            }
        }
    }
}


void EftEmit_FreeSet(EftSet *set) {
    set->head = 0;
    set->entries = 0;
    set->parts = 0;
    if (set->count[0] > 0) {
        ({ __auto_type __r2l28 = (set->array[0]); __auto_type __r2l29 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l29, __r2l28); });
    }
    if (set->count[1] > 0) {
        ({ __auto_type __r2l30 = (set->array[1]); __auto_type __r2l31 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l31, __r2l30); });
    }
    if (set->count[2] > 0) {
        ({ __auto_type __r2l32 = (set->array[2]); __auto_type __r2l33 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l33, __r2l32); });
    }
    if (set->count[3] > 0) {
        ({ __auto_type __r2l34 = (set->array[3]); __auto_type __r2l35 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l35, __r2l34); });
    }
}


void EftEmit_BeginFrame(EftSet *set) {
    s32 kind;
    s32 i;

    for (kind = 0; kind < 4; kind++) {
        for (i = 0; i < set->count[kind]; i++) {
            switch (kind) {
            case 0:
                if (set->array[0] != 0) {
                    *(s32 * __ptr32 __uptr )(set->array[0] + i * 0x208 + 0x204) = 0;
                }
                break;
            case 1:
                if (set->array[1] != 0) {
                    *(s32 * __ptr32 __uptr )(set->array[1] + i * 0x108 + 0x104) = 0;
                }
                break;
            case 2:
                if (set->array[2] != 0) {
                    *(s32 * __ptr32 __uptr )(set->array[2] + i * 0x88 + 0x84) = 0;
                }
                break;
            case 3:
                if (set->array[3] != 0) {
                    *(s32 * __ptr32 __uptr )(set->array[3] + i * 0x48 + 0x44) = 0;
                }
                break;
            }
        }
    }
}


s32 EftEmit_GetHead21(EftSet *set) {
    return set->head->unk21;
}


s32 EftEmit_GetHead26(EftSet *set) {
    return set->head->unk26;
}


s32 EftEmit_GetAimKind(EftSet *set) {
    return set->head->unk6;
}


s32 EftEmit_GetHead22(EftSet *set) {
    return set->head->unk22;
}


s32 EftEmit_GetHead25(EftSet *set) {
    return set->head->unk25;
}


f32 EftEmit_GetHead28(EftSet *set) {
    return set->head->unk28;
}


s32 EftEmit_GetEndFrames(EftSet *set) {
    return set->head->unk20;
}


s32 EftEmit_GetPhaseMask(EftSet *set) {
    return set->head->phaseMask;
}


s32 EftEmit_GetPartFlags(EftSet *set, s32 type, s32 idx) {
    return set->parts[set->group[type].firstPart + idx].flags;
}



s32 EftEmit_IsPartDeferred(EftSet *set, s32 type, s32 idx) {
    s32 n = set->group[type].firstPart + idx;
    s32 ret = 0;
    s32 phase = set->parts[n].phase;
    s32 a = set->parts[n].unkA;

    if ((set->head->phaseMask >> phase) & 1) {
        if (a == 5) {
            ret = 1;
        } else {
            switch (phase) {
            case 0:
                if (a == 0) {
                    ret = 1;
                }
                break;
            case 1:
                if (a == 1) {
                    ret = 1;
                }
                break;
            case 3:
                if (a == 2) {
                    ret = 1;
                }
                break;
            case 4:
                if (a == 3) {
                    ret = 1;
                }
                break;
            case 5:
                ret = a == 4;
                break;
            }
        }
    }
    return ret;
}


void EftEmit_InitState(EftSet *set, EftSetState *st) {
    s32 i;
    EftSetHead * __ptr32 __uptr head;
    EftSetDef * __ptr32 __uptr parts;
    void * __ptr32 __uptr * __ptr32 __uptr h;
    s32 j;

    st->owner = set->owner;
    head = set->head;
    parts = set->parts;
    for (i = 0; i < head->nParts; i++) {
        st->flag[i] = 0;
        st->unk168[i] = parts[i].unk1C;
    }
    st->unk2A8 = head->unk8;
    st->unk2B0 = head->unk14 * 0xf00000p-19f;
    st->unk2AC = st->unk2B0 * head->unk18;
    st->unk2B4 = 0x0p0f;
    st->unk2B8 = head->unk2C;
    st->unk2C0 = head->unk38 * 0xf00000p-19f;
    st->unk2BC = st->unk2C0 * head->unk3C;
    st->unk2C4 = 0x0p0f;
    h = st->handle[0];
    for (j = 0; j < 2; j++, h += 40) {
        for (i = 39; i >= 0; i--) {
            h[i] = 0;
        }
    }
}


void EftEmit_TermState(EftSet *set, EftSetState *st) {
}


s32 EftEmit_GetFlagsFromReq(EftSet *set, EftSetState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill) {
    s32 req = 2;

    if (!EftShot_TestBits(objId, 2)) {
        req = 0;
    }
    if (EftShot_TestBits(objId, 4)) {
        req |= 4;
    }
    if (EftShot_TestBits(objId, 8)) {
        req |= 8;
    }
    if (EftShot_TestBits(objId, 0x10)) {
        req |= 0x10;
    }
    if (EftShot_TestBits(objId, 0x20)) {
        req |= 0x20;
    }
    if (EftShot_TestBits(objId, 0x40)) {
        req |= 0x40;
    }
    return EftEmit_GetFlags(set, st, objId, type, idx, ending, kill, req);
}


s32 EftEmit_GetFlagsFromMask(EftSet *set, EftSetState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill,
                             s32 mask) {
    s32 req = (mask & 1) << 1;

    if (mask & 2) {
        req |= 4;
    }
    if (mask & 4) {
        req |= 8;
    }
    if (mask & 8) {
        req |= 0x10;
    }
    if (mask & 0x10) {
        req |= 0x20;
    }
    if (mask & 0x20) {
        req |= 0x40;
    }
    return EftEmit_GetFlags(set, st, objId, type, idx, ending, kill, req);
}




s32 EftEmit_GetFlags(EftSet *set, EftSetState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill, s32 req) {
    EftSetGroup * __ptr32 __uptr g = &set->group[type];
    s32 flags = 0;
    EftSetGroupDef * __ptr32 __uptr def;
    EftSetDef * __ptr32 __uptr part;
    s32 n;
    s32 f;
    s32 started;
    s32 pf;
    s32 f2;

    n = g->firstPart + idx;
    def = g->entry;
    part = &set->parts[n];
    if (kill == 0) {
        if (req & 2) {
            flags = part->phase == 0;
            if (part->endPhase == 1) {
                flags |= 0x002;
            }
        }
        if (req & 4) {
            if (part->phase == 1) {
                flags |= 0x001;
            }
            if (part->endPhase == 2) {
                flags |= 0x002;
            }
        }
        if (req & 0x10) {
            if (part->phase == 3) {
                flags |= 0x001;
            }
            if (part->endPhase == 4) {
                flags |= 0x002;
            }
        }
        if (req & 0x20) {
            if (part->phase == 4) {
                flags |= 0x001;
            }
            if (part->endPhase == 5) {
                flags |= 0x002;
            }
        }
        if (req & 0x40) {
            if (part->phase == 5) {
                flags |= 0x001;
            }
            if (part->endPhase == 6) {
                flags |= 0x002;
            }
        }
        if (st->flag[n] & 0x40) {
            flags |= 0x001;
        }
        if ((st->flag[n] & 0x80) && def->kind == 0x11) {
            flags |= 0x100;
            st->flag[n] &= 0x7F;
        }
    } else {
        flags = 0x004;
    }
    if (kill != 0) {
        flags |= 0x002;
    } else if (ending != 0) {
        if (part->phase == 2) {
            flags |= 0x001;
        } else if (part->phase != 6) {
            flags |= 0x002;
        }
    }
    f = st->flag[n];
    started = f & 2;
    if (started) {
        flags &= ~0x001;
    }
    if (f & 4) {
        flags &= ~0x002;
    }
    pf = part->flags;
    if (pf & 2) {
        if (def->kind == 0x11 || def->kind == 0xF) {
            flags &= ~0x010;
            flags |= 0x200;
        } else {
            flags &= ~0x010;
        }
    } else {
        if (!started) {
            goto end;
        }
        if (part->phase != 2) {
            flags |= 0x010;
        }
    }
    f2 = st->flag[n];
    if (f2 & 2) {
        if (!(f2 & 4)) {
            flags |= 0x040;
        }
        if (!(f2 & 4)) {
            s32 a = part->unkA;

            if (f2 & 0x20) {
                a = part->unk36;
            }
            if (a == 5) {
                flags |= 0x080;
            } else if (pf & 0x80) {
                flags |= 0x080;
            }
        }
    }
end:
    return flags;
}



s32 EftEmit_GetResetFlags(EftSet *set, EftSetState *st, s32 type, s32 idx) {
    s32 n = set->group[type].firstPart + idx;
    s32 flags = 0;
    s32 f = st->flag[n];
    EftSetDef * __ptr32 __uptr part = &set->parts[n];

    if (f & 2) {
        if (!(f & 4)) {
            s32 a = part->unkA;

            if (f & 0x20) {
                a = part->unk36;
            }
            flags = 0x30;
            if (type != 0x11 && a != 5) {
                flags = 0;
            }
        }
    }
    return flags;
}



void EftEmit_TagTask(void *task, s32 chr, s32 type) {
    s32 flags;

    if (task != 0 && type != 2 && type != 5) {
        flags = ((chr)==0 ? 0x800u : ((unsigned)(chr)-2<14) ? ((unsigned)((chr)-1)<<20) : 0x1000u);
        BtlTask_SetOwnerTag(task, flags);
        flags = 0;
    }
}
# 1466 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
extern void *EftRay_Create(EftEmitLightArg *arg);

extern void *EftRay_CreateByValue(EftEmitLightArg arg);





extern void EftRay_SetPos(void *obj, Vec4 pos);




extern void EftRay_Kill(void *obj);
extern void EftRay_SetType(void *obj, s32 type);
# 1501 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
void EftEmit_SpawnType0(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 idx, Vec4 *pos,
                        f32 size, f32 scale, f32 rate) {
    s32 n = set->group[0].firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    s32 kind = part->unk4;
    void * __ptr32 __uptr * __ptr32 __uptr h;

    switch (kind) {
    case 0:
        if (flags & 0x001) {
            EftEmitLightArg arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f },
                                    { 0xC0, 0xC0, 0xC0, 0x70 },
                                    rate,
                                    scale * 0xc80000p-17f,
                                    size,
                                    part->unk10 * scale,
                                    part->unk14 * scale,
                                    1,
                                    part->unk3,
                                    chr,
                                    1,
                                    0,
                                    (f32)part->unk5,
                                    (f32)part->unk6,
                                    0 };

            if (part->phase == 2) {
                arg.unk50 = 1;
            }
            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
            h = &(handles->h[n]);
            *h = EftRay_Create(&arg);
            EftRay_SetType(*h, type);
            goto tag;
        }
        break;
    case 1:
        if (flags & 0x001) {
            EftEmitLightArg arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f },
                                    { 0x80, 0x80, 0x80, 0x80 },
                                    rate,
                                    scale * 0xc80000p-14f,
                                    0x800000p-22f,
                                    part->unk10 * scale,
                                    part->unk14 * scale,
                                    3,
                                    part->unk3,
                                    chr,
                                    1,
                                    1,
                                    (f32)part->unk5,
                                    (f32)part->unk6,
                                    1 };

            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
            h = &(handles->h[n]);
            *h = EftRay_CreateByValue(*(EftEmitLightArg * __ptr32 __uptr )(&arg));
            EftRay_SetType(*h, type);
        tag:
            EftEmit_TagTask(*h, chr, type);
        }
        break;
    default:
        return;
    }
    if (flags & (0x010 | 0x002)) {
        EftRay_SetPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(pos));
    }
    if (flags & 0x002) {
        EftRay_Kill((handles->h[n]));
        (handles->h[n]) = 0;
    }
}

                                                                ;

extern void *EftRays_Create(EftEmitArg2 *arg);
extern void EftRays_Stop(void *obj);
extern void EftRays_Kill(void *obj);
extern void EftRays_SetPos(void *obj, Vec4 *pos);
extern void EftRays_SetDelay(void *obj, f32 v);
extern void EftRays_SetHold(void *obj, f32 v);
extern void EftRays_SetFade(void *obj, f32 v);
extern void EftRays_SetSize(void *obj, f32 size);


void EftEmit_SpawnType2(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 idx, Vec4 *pos,
                        Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[2];
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            u8 * __ptr32 __uptr res = set->array[3] + (g->catFirst + part->res) * 0x48;
            s32 * __ptr32 __uptr tex = set->pair[g->firstPair + idx].a;
            EftEmitArg2 arg = { chr, type, part->unk2, 0, tex, res, rate };

            (handles->h[n]) = EftRays_Create(&arg);
            EftRays_SetSize((handles->h[n]), size);
            if (part->flags & 0x40) {
                EftRays_SetPos((handles->h[n]), pos);
            } else {
                EftRays_SetPos((handles->h[n]), &p);
            }
            EftRays_SetDelay((handles->h[n]), part->unk5);
            EftRays_SetHold((handles->h[n]), part->unk6);
            EftRays_SetFade((handles->h[n]), part->unk7);
            EftEmit_TagTask((handles->h[n]), chr, type);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & (0x010 | 0x002)) {
            EftRays_SetPos((handles->h[n]), &p);
        }
        if (flags & 0x040) {
            EftRays_SetSize((handles->h[n]), size);
        }
        if (flags & 0x008) {
            EftRays_Kill((handles->h[n]));
        } else if (flags & 0x002) {
            EftRays_Stop((handles->h[n]));
        }
    }
}

extern void *EftBill_Create(EftEmitArgA *arg);
extern s32 EftBill_Stop(void *obj);
extern s32 EftBill_Kill(void *obj);
extern s32 EftBill_SetPos(void *obj, Vec4 *pos);
extern s32 EftBill_SetDir(void *obj, Vec4 *dir);
extern s32 EftBill_SetSize(void *obj, f32 size);
extern s32 EftBill_SetDelay(void *obj, f32 v);
extern s32 EftBill_SetEndDelay(void *obj, f32 v);
extern s32 EftBill_SetFront(void *obj);
extern s32 EftBill_SetType(void *obj, s32 type);
# 1649 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_h.c"
void EftEmit_SpawnType16(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 idx, Vec4 *pos,
                         Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[16];
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            u8 * __ptr32 __uptr res = set->array[1];
            s32 ri = g->catFirst + part->res;
            s32 * __ptr32 __uptr texA = set->pairAt[54 + g->firstPair + idx].a;
            s32 * __ptr32 __uptr texB;

            res += ri * 0x108;
            texB = set->pairAt[54 + g->firstPair + idx].b;
            {
                EftEmitArgA arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, chr, part->unk2, rate, size, res, texA, texB };

                if (part->flags & 0x40) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
                } else {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &p);
                }
                Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.dir, dir);
                (handles->h[n]) = EftBill_Create(&arg);
                EftBill_SetDelay((handles->h[n]), part->unk5);
                EftBill_SetEndDelay((handles->h[n]), part->unk6);
                if (part->flags & 0x20) {
                    EftBill_SetFront((handles->h[n]));
                }
                EftBill_SetType((handles->h[n]), type);
                EftEmit_TagTask((handles->h[n]), chr, type);
            }
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            EftBill_SetPos((handles->h[n]), &p);
        }
        if (flags & 0x040) {
            EftBill_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftBill_SetDir((handles->h[n]), dir);
        }
        if (flags & 0x008) {
            EftBill_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftBill_SetEndDelay((handles->h[n]), 0x0p0f);
            }
            EftBill_Stop((handles->h[n]));
        }
    }
}

extern void *EftRibbon_Create(EftEmitArg17 *arg);
extern s32 EftRibbon_Stop(void *obj);
extern s32 EftRibbon_Kill(void *obj);
extern s32 EftRibbon_SetPos(void *obj, Vec4 *pos);
extern s32 EftRibbon_SetEnd(void *obj, Vec4 *pos2, s32 warp);
extern s32 EftRibbon_SetSize(void *obj, f32 size);
extern s32 EftRibbon_SetMaxNodes(void *obj, s32 v);
extern s32 EftRibbon_SetDelay(void *obj, f32 v);
extern s32 EftRibbon_SetFadeDelay(void *obj, f32 v);
extern s32 EftRibbon_SetFadeTime(void *obj, f32 v);
extern s32 EftRibbon_SetUnkD8(void *obj, s32 v);



void EftEmit_SpawnType17(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 arg5, s32 idx,
                         Vec4 *pos, Vec4 *pos2, Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[17];
    s32 create = 0;
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;
    Vec4 p2;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    Vec3_ScaleAdd(&p2, dir, pos2, part->unk14 * scale);
    p2.w = 0x800000p-23f;
    if ((flags & 0x001) && (handles->h[n]) == 0) {
        create = 1;
    } else if (flags & 0x100) {
        if ((handles->h[n]) != 0) {
            EftRibbon_Kill((handles->h[n]));
            create = 1;
            (handles->h[n]) = 0;
        }
    }
    if (create) {
        u8 * __ptr32 __uptr res = set->array[1] + (g->catFirst + part->res) * 0x108;
        s32 * __ptr32 __uptr texA = set->pairAt[54 + g->firstPair + idx].a;
        s32 * __ptr32 __uptr texB = set->pairAt[54 + g->firstPair + idx].b;
        EftEmitArg17 arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, type, chr, part->unk2, rate, size, res, texA, texB };

        Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.dir, dir);
        if (part->flags & 0x40) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
        } else {
            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &p);
        }
        (handles->h[n]) = EftRibbon_Create(&arg);
        EftRibbon_SetUnkD8((handles->h[n]), arg5);
        EftRibbon_SetDelay((handles->h[n]), part->unk5);
        EftRibbon_SetFadeDelay((handles->h[n]), part->unk6);
        EftRibbon_SetFadeTime((handles->h[n]), part->unk7);
        if (part->unk34 & 2) {
            EftRibbon_SetMaxNodes((handles->h[n]), part->unk3);
        }
        EftEmit_TagTask((handles->h[n]), chr, type);
    }
    if ((handles->h[n]) != 0) {
        s32 warp = 0;

        if (flags & 0x010) {
            if (!(flags & 0x020)) {
                EftRibbon_SetPos((handles->h[n]), &p);
            } else {
                warp = 1;
            }
            EftRibbon_SetEnd((handles->h[n]), &p2, warp);
        } else if (flags & 0x200) {
            EftRibbon_SetEnd((handles->h[n]), &p2, 0);
        }
        if (flags & 0x040) {
            EftRibbon_SetSize((handles->h[n]), size);
        }
        if (flags & 0x008) {
            EftRibbon_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            EftRibbon_Stop((handles->h[n]));
        }
    }
}


extern void *EftChain_Create(EftEmitArgA arg);




extern s32 EftChain_Stop(void *obj);
extern s32 EftChain_Kill(void *obj);
extern s32 EftChain_SetPos(void *obj, Vec4 *pos);
extern s32 EftChain_Warp(void *obj, Vec4 *pos);
extern s32 EftChain_SetDir(void *obj, Vec4 *dir);
extern s32 EftChain_SetSize(void *obj, f32 size);
extern s32 EftChain_SetParam3(void *obj, s32 v);
extern s32 EftChain_SetParam5(void *obj, f32 v);
extern s32 EftChain_SetParam6(void *obj, f32 v);
extern s32 EftChain_SetViewOnly(void *obj);
extern s32 EftChain_SetType(void *obj, s32 type);


void EftEmit_SpawnType18(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 arg5, s32 idx,
                         Vec4 *pos, Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[18];
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            u8 * __ptr32 __uptr res = set->array[1] + (g->catFirst + part->res) * 0x108;
            s32 * __ptr32 __uptr texA = set->pairAt[54 + g->firstPair + idx].a;
            s32 * __ptr32 __uptr texB = set->pairAt[54 + g->firstPair + idx].b;
            EftEmitArgA arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, chr, part->unk2, rate, size, res, texA, texB };

            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.dir, dir);
            if (part->flags & 0x40) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
            } else {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &p);
            }
            (handles->h[n]) = EftChain_Create(*(EftEmitArgA * __ptr32 __uptr )(&arg));
            EftChain_SetParam3((handles->h[n]), part->unk3);
            EftChain_SetParam5((handles->h[n]), part->unk5);
            EftChain_SetParam6((handles->h[n]), part->unk6);
            if (part->flags & 0x20) {
                EftChain_SetViewOnly((handles->h[n]));
            }
            EftChain_SetType((handles->h[n]), type);
            EftEmit_TagTask((handles->h[n]), chr, type);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftChain_Warp((handles->h[n]), &p);
            } else {
                EftChain_SetPos((handles->h[n]), &p);
            }
        }
        if (flags & 0x040) {
            EftChain_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftChain_SetDir((handles->h[n]), dir);
        }
        if (flags & 0x008) {
            EftChain_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftChain_SetParam6((handles->h[n]), 0x0p0f);
            }
            EftChain_Stop((handles->h[n]));
        }
    }
}

extern void *EftAnimPart_Create(EftEmitArg14 *arg);
extern s32 EftAnimPart_Stop(void *obj);
extern s32 EftAnimPart_Kill(void *obj);
extern s32 EftAnimPart_SetType(void *obj, s32 type);
extern s32 EftAnimPart_SetPos(void *obj, Vec4 *pos);
extern s32 EftAnimPart_SetSize(void *obj, f32 size);
extern s32 EftAnimPart_SetDir(void *obj, Vec4 *dir);
extern s32 EftAnimPart_SetDelay(void *obj, f32 v);
extern s32 EftAnimPart_SetHold(void *obj, f32 v);
extern s32 EftAnimPart_SetFade(void *obj, f32 v);




static int terrain_sphere_emitter(EftSet *set, s32 actor, s32 emitter) {
    static const struct {
        s16 technique;
        u8 slot;
        u8 effectType;
        u8 emitter;
    } profiles[] = {
        {614, 4, 2, 0},
        {698, 4, 2, 3},
    };
    const EftHSlot * __ptr32 __uptr owner = set->owner;
    unsigned i;

    if (!owner)
        return 0;
    for (i = 0; i < sizeof(profiles) / sizeof(profiles[0]); ++i) {
        if (emitter == profiles[i].emitter && owner == EftShot_GetSlot(actor, profiles[i].slot) &&
            owner->param && owner->param->id == profiles[i].technique &&
            owner->param->type == profiles[i].effectType)
            return profiles[i].technique;
    }
    return 0;
}





void EftEmit_SpawnType14(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 idx, Vec4 *pos,
                         Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[14];
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            u8 * __ptr32 __uptr res = set->array[0];
            s32 * __ptr32 __uptr tex;

            res += (g->catFirst + part->res) * 0x208;
            tex = set->pair[g->firstPair + idx].a;
            {
                EftEmitArg14 arg = { chr, part->unk4, rate, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, size, tex, res };

                if (part->flags & 0x40) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
                } else {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &p);
                }
                Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.dir, dir);
                (handles->h[n]) = EftAnimPart_Create(&arg);

                {
                    const int technique = terrain_sphere_emitter(set, chr, idx);
                    extern void Port_EftAnimPartSetTerrainSphere(void *, int);
                    if (technique)
                        Port_EftAnimPartSetTerrainSphere((handles->h[n]), technique);
                }

                EftAnimPart_SetDelay((handles->h[n]), part->unk5);
                EftAnimPart_SetHold((handles->h[n]), part->unk6);
                EftAnimPart_SetFade((handles->h[n]), part->unk7);
                EftAnimPart_SetType((handles->h[n]), type);
                EftEmit_TagTask((handles->h[n]), chr, type);
            }
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            EftAnimPart_SetPos((handles->h[n]), &p);
        }
        if (flags & 0x040) {
            EftAnimPart_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftAnimPart_SetDir((handles->h[n]), dir);
        }
        if (flags & 0x008) {
            EftAnimPart_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftAnimPart_SetHold((handles->h[n]), 0x0p0f);
            }
            EftAnimPart_Stop((handles->h[n]));
        }
    }
}

extern void *EftPtcl_Create(EftEmitArgA *arg);
extern s32 EftPtcl_Stop(void *obj);
extern s32 EftPtcl_Kill(void *obj);
extern s32 EftPtcl_SetPos(void *obj, Vec4 *pos);
extern s32 EftPtcl_Warp(void *obj, Vec4 *pos);
extern s32 EftPtcl_SetDir(void *obj, Vec4 *dir);
extern s32 EftPtcl_SetSize(void *obj, f32 size);
extern s32 EftPtcl_SetStartDelay(void *obj, f32 v);
extern s32 EftPtcl_SetStopDelay(void *obj, f32 v);
extern s32 EftPtcl_SetLinger(void *obj, f32 v);
extern s32 EftPtcl_SetFront(void *obj);
extern s32 EftPtcl_SetFlag40(void *obj, s32 v);
extern s32 EftPtcl_SetType(void *obj, s32 type);



void EftEmit_SpawnType5(EftSet *set, EftSetHandles *handles, s32 flags, s32 type, s32 chr, s32 idx, Vec4 *pos,
                        Vec4 *dir, f32 size, f32 scale, f32 rate) {
    EftSetGroup * __ptr32 __uptr g = &set->group[5];
    s32 n = g->firstPart + idx;
    EftSetDef * __ptr32 __uptr part = &set->parts[n];
    Vec4 p;

    Vec3_ScaleAdd(&p, dir, pos, part->unk10 * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            u8 * __ptr32 __uptr res = set->array[1];
            s32 ri = g->catFirst + part->res;
            s32 * __ptr32 __uptr texA = set->pairAt[54 + g->firstPair + idx].a;
            s32 * __ptr32 __uptr texB;

            res += ri * 0x108;
            texB = set->pairAt[54 + g->firstPair + idx].b;
            {
                EftEmitArgA arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, chr, part->unk2, rate, size, res, texA, texB };

                if (part->flags & 0x40) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, pos);
                } else {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &p);
                }
                Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.dir, dir);
                (handles->h[n]) = EftPtcl_Create(&arg);
                EftPtcl_SetStartDelay((handles->h[n]), part->unk5);
                EftPtcl_SetStopDelay((handles->h[n]), part->unk6);
                EftPtcl_SetLinger((handles->h[n]), part->unk7);
                if (part->flags & 0x20) {
                    EftPtcl_SetFront((handles->h[n]));
                }
                if (part->unk34 & 8) {
                    EftPtcl_SetFlag40((handles->h[n]), 1);
                }
                EftPtcl_SetType((handles->h[n]), type);
                EftEmit_TagTask((handles->h[n]), chr, type);
            }
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftPtcl_Warp((handles->h[n]), &p);
            } else {
                EftPtcl_SetPos((handles->h[n]), &p);
            }
        }
        if (flags & 0x040) {
            EftPtcl_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftPtcl_SetDir((handles->h[n]), dir);
        }
        if (flags & 0x008) {
            EftPtcl_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftPtcl_SetStopDelay((handles->h[n]), 0x0p0f);
            }
            EftPtcl_Stop((handles->h[n]));
        }
    }
}
