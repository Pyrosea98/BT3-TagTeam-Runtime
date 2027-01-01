# 1 "/src/src/battle/eft_r.c"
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
# 1 "/src/src/battle/eft_r.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_r.c" 2

extern int Port_StoryChargeHandActive(int);extern float chargeReadability(int);extern int purple6127(int);


# 1 "include/battle/eft_owner.h" 1
# 7 "/src/src/battle/eft_r.c" 2
# 1 "include/battle/eft_r.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_r.h" 2
# 28 "include/battle/eft_r.h"
typedef union EftRVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftRVec;

typedef struct EftRMtx {
               EftRVec row[4];
} EftRMtx;

struct EftRTask;


typedef struct EftRClass {
               void (* __ptr32 __uptr update)(struct EftRTask *task);
               void * __ptr32 __uptr init;
               void * __ptr32 __uptr term;
               void * __ptr32 __uptr postUpdate;
               void * __ptr32 __uptr reset;
               void * __ptr32 __uptr draw;
} EftRClass;
# 67 "include/battle/eft_r.h"
typedef struct EftRTask {
               u8 flags;
               u8 unk1[3];
               s32 hit;
               s32 unk8[2];
               EftRVec pos;
               s32 unk20[2];
               EftRClass * __ptr32 __uptr cls;
               s32 unk2C[3];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftRTask;

typedef struct EftRList {
              s32 unk0;
              EftRTask * __ptr32 __uptr first;
} EftRList;



typedef struct EftRPartDef {
              u8 unk0;
              u8 count;
} EftRPartDef;

typedef struct EftRPart {
              EftRPartDef * __ptr32 __uptr def;
              s32 unk4;
              u8 first;
              u8 unk9[7];
} EftRPart;

typedef struct EftRSet {
                u32 * __ptr32 __uptr mask;
                s32 unk4;
                s32 unk8;
                EftRPart part[0x13];
                u8 unk13C[0x320 - 0x13C];
} EftRSet;


typedef struct EftRSetPack {
                EftRSet set;
                s32 * __ptr32 __uptr pack;
} EftRSetPack;

typedef struct EftRState {
                u8 unk0[0x140];
                u8 flags[0x28];
                u8 unk168[0x2CC - 0x168];
} EftRState;

typedef struct EftRNodes {
                u8 unk0[0x250];
} EftRNodes;


typedef struct EftRMgr {
              EftRSetPack * __ptr32 __uptr set;
} EftRMgr;



typedef struct EftRDef {
               u8 unk0[0x30];
               f32 unk30;
               u8 unk34[0x54];
               f32 power;
} EftRDef;

typedef struct EftRSrc {
               u8 unk0[0x24];
               EftRDef * __ptr32 __uptr def;
} EftRSrc;

typedef struct EftRSphere {
               EftRVec pos;
               f32 radius;
} EftRSphere;

typedef struct EftRBox {
               EftRVec unk0;
               EftRVec pos;
               f32 radius;
} EftRBox;


typedef struct EftRPose {
               EftRVec start;
               EftRVec pos;
               EftRVec prev;
               EftRVec dir;
} EftRPose;

typedef struct EftRRec {
                s32 objId;
                s32 unk4[3];
                EftRPose pose;
                s32 flags;
                s32 unk54;
                s32 unk58;
                u8 unk5C;
                u8 unk5D[3];
                EftRTask * __ptr32 __uptr task;
                EftRSrc * __ptr32 __uptr src;
                void * __ptr32 __uptr atk;
                s32 unk6C;
                s32 shapeType;
                f32 unk74[2];
                void * __ptr32 __uptr shapeA;
                void * __ptr32 __uptr shapeB;
                u8 unk84[0x190 - 0x84];
} EftRRec;



typedef struct EftStruggleSide {
              s32 objId;
              f32 power;
} EftStruggleSide;


typedef struct EftStruggleMgr {
               EftRList * __ptr32 __uptr list;
               EftStruggleSide side[2];
               f32 camDist;
               f32 midDist;
               f32 maxPower;
} EftStruggleMgr;


typedef struct EftStruggleArg {
                EftRVec pos;
                f32 ratio;
                s32 unk14[3];
                EftRRec rec[2];
} EftStruggleArg;



typedef struct EftStruggle {
                EftRVec pos;
                EftRVec unk10;
                f32 bias;
                s32 frames;
                s32 flags;
                s32 unk2C;
                EftStruggleArg arg;
                EftRTask * __ptr32 __uptr spark;
                s32 unk374[3];
} EftStruggle;



typedef struct EftClashSparkArg {
               EftRVec pos;
               EftRVec dir;
               s32 kind;
               f32 scale;
               s32 objId;
               s32 unk2C;
} EftClashSparkArg;
# 237 "include/battle/eft_r.h"
typedef struct EftClashSpark {
                EftRVec dir;
                EftRVec pos;
                EftRSet * __ptr32 __uptr set;
                EftRState state;
                EftRNodes nodes;
                u32 flags;
                u8 mask;
                u8 kind;
                u8 objId;
                u8 unk547;
                f32 scale;
                f32 unk54C;
                f32 timer;
                f32 life;
                s32 unk558[2];
} EftClashSpark;
# 266 "include/battle/eft_r.h"
typedef struct EftCharge {
                EftRVec pos;
                s32 objId;
                EftRSet * __ptr32 __uptr set;
                EftRState state;
                s32 unk2E4[3];
                EftRNodes nodes;
                u32 flags;
                f32 scale;
                u32 mask;
                f32 timer;
                f32 life;
                s32 unk554[3];
} EftCharge;





typedef struct EftRArg {
               EftRVec dir;
               s16 srcId;
               s16 objId;

               s16 node;
               s16 unk16;
               s16 kind;
               u8 type;
               u8 unk1B;
               s16 life;
               s16 unk1E;
               f32 speed;
               f32 turn;
               f32 radius;
               f32 unk2C;
               s32 level;
               s32 unk34;
               s32 canHit;
               s32 unk3C;
               u8 unk40[0x10];
} EftRArg;
# 321 "include/battle/eft_r.h"
typedef struct EftKiBlast {
                EftRPose pose;
                EftRArg arg;
                EftRSet * __ptr32 __uptr set;
                EftRState state;
                EftRNodes nodes;
                s32 flags;
                s32 life;
                s32 unk5B8;
                f32 radius;
                f32 unk5C0;
                u32 mask;
                f32 endTimer;
                f32 endFrames;
                s32 endCount;
                s32 unk5D4[3];
} EftKiBlast;




typedef struct EftBlastChargeArg {
               EftRVec pos;
               s32 objId;
               s32 node;
               s32 unk18;
               s32 unk1C;
} EftBlastChargeArg;






typedef struct EftBlastCharge {
                EftRVec pos;
                EftRVec dir;
                EftBlastChargeArg arg;
                EftRSet * __ptr32 __uptr set;
                EftRState state;
                EftRNodes nodes;
                u32 flags;
                s32 unk564;
                f32 scale;
                u32 mask;
                f32 unk570;
                f32 life;
                s32 unk578[2];
} EftBlastCharge;
# 384 "include/battle/eft_r.h"
typedef struct EftKiBombRes {
               u8 unk0[0x50];
               void * __ptr32 __uptr model;
               s32 * __ptr32 __uptr pack;
} EftKiBombRes;

typedef struct EftKiBombMgr {
              EftKiBombRes * __ptr32 __uptr res;
} EftKiBombMgr;

typedef struct EftKiBomb {
                EftRArg arg;
                EftRPose pose;
                EftRMtx contact;
                s32 flags;
                s32 life;
                s32 unkD8;
                f32 speed;
                f32 size;
                f32 radius;
                f32 angle;
                f32 spin;
                f32 gravity;
                s16 frame;
                s16 maxLife;
                s16 bounces;
                s16 blast;
                u8 handleBuf[0x30];
                s32 handle;
} EftKiBomb;


typedef struct EftKiObj {
                EftKiBomb b;
                u8 unk130[0xA0];
                void * __ptr32 __uptr tex;
                s16 unk1D4;
                s16 unk1D6;
                s32 unk1D8[2];
} EftKiObj;


typedef struct EftRBlastFx {
               EftRVec pos;
               EftRVec dir;
               s32 kind;
               s32 objId;
               s32 unk28;
} EftRBlastFx;


typedef struct EftRTexAnim {
               u64 tex0;
               u8 unk8[0x3C];
               s32 flags;
} EftRTexAnim;

extern EftStruggleMgr * __ptr32 __uptr gEftStruggle;
extern EftRSet * __ptr32 __uptr gEftClashSparkSet;
extern void * __ptr32 __uptr gEftClashSparkList;

s32 EftCharaFx_Stop(s32 objId);

f32 EftStruggle_Start(EftRVec *pos, EftRRec *a, EftRRec *b);
s32 EftStruggle_IsActive(void);
void EftStruggle_End(s32 winner);
void EftStruggle_SetBias(f32 bias);
f32 EftStruggle_GetBias(void);
void EftStruggle_GetPos(EftRVec *out);
void EftStruggle_SetPos(EftRVec *pos);
f32 EftStruggle_GetCamDist(s32 objId, s32 mode);
f32 EftStruggle_GetMidDist(void);
void EftStruggle_SetPower(s32 side, f32 power);
f32 EftStruggle_GetPower(s32 side);
void EftStruggleMgr_Init(EftRTask *task);
void EftStruggleMgr_Term(void);
void EftStruggleMgr_Update(void);
void EftStruggle_Init(EftRTask *task, EftStruggleArg *arg);
void EftStruggle_Term(EftRTask *task);
void EftStruggle_Update(EftRTask *task);
void EftStruggle_Reset(EftRTask *task);
void EftStruggle_Draw(void);
f32 EftStruggle_GetRecRadius(EftRRec *rec);
void EftStruggle_Step(EftRTask *task);

void EftClashSpark_SpawnParts(s32 objId, EftRTask *task, EftRSet *set);
EftRSet *EftClashSpark_GetSet(s32 kind);
s32 EftClashSpark_GetNodeMask(s32 kind);
void EftClashSpark_Init(EftRTask *task, EftClashSparkArg *arg);
void EftClashSpark_Term(EftRTask *task);
void EftClashSpark_Update(EftRTask *task);
void EftClashSpark_PostUpdate(EftRTask *task);
void EftClashSpark_Reset(EftRTask *task);
void EftClashSpark_Draw(void);
void EftClashSparkMgr_Init(EftRTask *task);
void EftClashSparkMgr_Term(void);
void EftClashSparkMgr_Update(void);
void EftClashSparkMgr_Reset(void);
EftRTask *EftClashSpark_Create(EftClashSparkArg arg);
s32 EftClashSpark_Stop(EftRTask *task);
s32 EftClashSpark_SetPos(EftRTask *task, EftRVec *pos);
s32 EftClashSpark_SetScale(EftRTask *task, f32 scale);

void EftCharge_SpawnParts(s32 objId, EftRTask *task, EftRSet *set);
void EftCharge_Init(EftRTask *task, s32 *arg);
void EftCharge_Term(EftRTask *task);
void EftCharge_Update(EftRTask *task);
void EftCharge_Reset(EftRTask *task);
void EftCharge_PostUpdate(EftRTask *task);
void EftCharge_Draw(void);
void EftChargeMgr_Init(EftRTask *task, s32 *arg);
void EftChargeMgr_Term(EftRTask *task);
void EftChargeMgr_Update(EftRTask *task);
s32 EftCharge_Start(s32 *arg);
s32 EftCharge_Burst(s32 objId);
s32 EftCharge_Stop(s32 objId);
s32 EftCharge_IsActive(s32 objId);

void EftKiBlast_AddHitRecord(EftRTask *task);
void EftKiBlast_Turn(EftRTask *task, EftKiBlast *w);
void EftKiBlast_SpawnParts(s32 objId, EftRTask *task, EftRSet *set, s32 reset);
void EftKiBlast_EndTrail(s32 objId, EftRTask *task, EftRSet *set);
void EftKiBlast_Init(EftRTask *task, EftRArg *arg);
void EftKiBlast_Term(EftRTask *task);
void EftKiBlast_Update(EftRTask *task);
void EftKiBlast_Reset(EftRTask *task);
void EftKiBlast_PostUpdate(EftRTask *task);
void EftKiBlast_Draw(EftRTask *task);
void EftKiBlastMgr_Init(EftRTask *task, s32 *arg);
void EftKiBlastMgr_Term(EftRTask *task);
void EftKiBlastMgr_Update(EftRTask *task);
void EftKiBlast_Fire(EftRArg arg);
s32 EftKiBlast_Ret1A(void);
s32 EftKiBlast_Ret1B(void);

void EftBlastCharge_SpawnParts(s32 objId, EftRTask *task, EftRSet *set);
void EftBlastCharge_Init(EftRTask *task, EftBlastChargeArg *arg);
void EftBlastCharge_Term(EftRTask *task);
void EftBlastCharge_Update(EftRTask *task);
void EftBlastCharge_Reset(EftRTask *task);
void EftBlastCharge_PostUpdate(EftRTask *task);
void EftBlastCharge_Draw(void);
void EftBlastChargeMgr_Init(EftRTask *task, s32 *arg);
void EftBlastChargeMgr_Term(EftRTask *task);
void EftBlastChargeMgr_Update(EftRTask *task);
s32 EftBlastCharge_Start(EftBlastChargeArg *arg);
s32 EftBlastCharge_Stop(s32 objId);

void EftKiBomb_AddHitRecord(EftRTask *task);
void EftKiBomb_Launch(EftRTask *task);
void EftKiBomb_Init(EftRTask *task, EftRArg *arg);
void EftKiBomb_Term(EftRTask *task);
void EftKiBomb_Update(EftRTask *task);
void EftKiBomb_Reset(EftRTask *task);
void EftKiBomb_PostUpdate(EftRTask *task);
void EftKiBomb_Draw(EftRTask *task);
void EftKiBombMgr_Init(EftRTask *task, s32 *arg);
void EftKiBombMgr_Term(EftRTask *task);
void EftKiBombMgr_Update(void);
void EftKiBomb_Fire(EftRArg arg);
void EftKiBomb_SetContact(EftRTask *task, EftRMtx *mtx);
void EftKiBomb_Reflect(EftRVec *out, EftRVec *v, EftRVec *normal);
s32 EftKiBomb_Move(EftRTask *task);
void EftKiBomb_HandleHits(EftRTask *task);
void EftKiBomb_UpdateModel(EftRTask *task);

void EftKiObj_AddHitRecord(EftRTask *task);
void EftKiObj_Turn(EftRTask *task, EftKiObj *w);
void EftKiObj_Launch(EftRTask *task);
void EftKiObj_StepTex(EftRTexAnim *tex);
void EftKiObj_Init(EftRTask *task, EftRArg *arg);
void EftKiObj_Term(EftRTask *task);
void EftKiObj_Update(EftRTask *task);
# 8 "/src/src/battle/eft_r.c" 2


static float sTdStruggleRadius;
# 36 "/src/src/battle/eft_r.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Set(EftRVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(EftRVec *dst, EftRVec *src);
extern void Vec4_Sub(EftRVec *dst, EftRVec *a, EftRVec *b);
extern void Vec3_Add(EftRVec *dst, EftRVec *a, EftRVec *b);
extern void Vec3_Scale(EftRVec *dst, EftRVec *src, f32 scale);
extern void Vec3_Normalize(EftRVec *dst, EftRVec *src);
extern void Mtx_StoreIdentity(EftRMtx *m);
extern void Mtx_SetTrans(EftRMtx *m, EftRVec *pos);
extern void Mtx_Mul(EftRMtx *out, EftRMtx *a, EftRMtx *b);
extern void Mtx_RotateX(EftRMtx *out, EftRMtx *in, f32 angle);
extern void Vec3_Copy(EftRVec *dst, EftRVec *src);
extern void Vec3_Lerp(EftRVec *out, EftRVec *a, EftRVec *b, f32 t);
extern f32 Vec3_Dist(EftRVec *a, EftRVec *b);
extern f32 Rand_FloatRange(f32 a, f32 b);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(EftRTask *task, s32 count, s32 workSize);
extern EftRTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftRTask *task);
extern void BtlTask_SetOwnerTag(EftRTask *task, s32 bits);
extern EftRTask *BtlTask_GetParent(EftRTask *task);
extern s64 EftVram_AddImage(EftRTexAnim *tex, s32 a, s32 b);
extern s64 EftVram_AddClut(EftRTexAnim *tex);

extern u64 *Battle_GetWork(void);
extern void BtlScene_Reset(s32 mode);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsAnyCharStopped(void);
extern f32 BtlScene_GetCharScale(s32 chr);
extern s32 *BtlScene_GetCharPackEntry(s32 chr, s32 idx);
extern void *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern f32 BtlStage_GetBottom(void);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftRVec *out);
extern void BtlCharApi_GetPos(s32 objId, EftRVec *out);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern s32 BtlCharApi_IsChargingKiBlast(s32 objId);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern f32 BtlCharApi_GetClashBias(void);
extern void BtlCharApi_GetDeflectDir(s32 objId, EftRVec *out);
extern void BtlCharApi_PlaySoundAt(EftRVec *pos, s32 kind, s32 id, f32 near, f32 far);

extern void EftTechEvt_RequestExpire(s32 objId);
extern s32 ScrWarp_Spawn(s32 view, EftRVec *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);
extern f32 EftMath_WrapAngle(f32 angle);

extern void EftAim_Home(EftRVec *out, EftRVec *pos, EftRVec *dir, s32 objId, f32 speed, f32 maxTurn);




extern EftRRec *EftHit_GetNew(void);
extern void EftHit_Add(EftRRec *rec);
extern EftRSphere *EftHitArena_AllocSphere(void);
extern void EftHit_SetShapeSpheres(EftRRec *rec, EftRSphere *a, EftRSphere *b);
extern void ColSphere_Set(EftRSphere *sphere, EftRVec *pos, f32 radius);

extern void EftEmit_LoadSet(void *arg, void *set, s32 a2, s32 *pack, s32 a4, s32 a5);
extern void EftEmit_FreeSet(void *set);
extern void EftEmit_BeginFrame(void *set);
extern s32 EftEmit_GetEndFrames(EftRSet *set);
extern void EftEmit_InitState(EftRSet *set, EftRState *state);
extern void EftEmit_TermState(EftRSet *set, EftRState *state);
extern s32 EftEmit_GetFlagsFromMask(EftRSet *set, EftRState *state, s32 objId, s32 part, s32 sub, s32 end, s32 fast,
                                    s32 mask);
extern s32 EftEmit_GetResetFlags(EftRSet *set, EftRState *state, s32 part, s32 sub);
extern void EftEmit_Spawn(EftRSet *set, EftRState *state, EftRNodes *nodes, EftRVec *pos, EftRVec *dir, s32 objId,
                          s32 node, s32 arg7, s32 part, s32 sub, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftRSet *set, EftRState *state);
extern s32 EftEmit_UpdateAlive(EftRSet *set, EftRState *state);
extern void EftEmit_SetNode(EftRNodes *nodes, s32 slot, s32 node, EftRVec *pos);
extern void EftEmit_RefreshFixedNodes(s32 objId, EftRNodes *nodes);
extern f32 EftEmit_GetTrailWidth(EftRState *state);
extern s32 EftEmit_HasWidth2(EftRSet *set);
extern f32 EftEmit_GetWidth2(EftRState *state);

extern void EftChar_SetList(s32 chr, s32 kind, void *list);
extern void *EftChar_GetList(s32 objId, s32 kind);

extern s32 EftImpact_SpawnBlast(EftRBlastFx *arg, f32 scaleA, f32 scaleB);




extern void EftGndDust_SpawnImpact(s32 objId, EftRVec *pos, f32 scale);
extern void EftCharSlot_Set0(s32 objId, EftRTask *task);
extern void EftCharSlot_Clear0(s32 objId);
extern EftRTask *EftCharSlot_Get0(s32 objId);
extern void EftCharSlot_Set1(s32 objId, EftRTask *task);
extern void EftCharSlot_Clear1(s32 objId);
extern EftRTask *EftCharSlot_Get1(s32 objId);
extern EftRTask *EftCharSlot_Get3(s32 objId);
extern s32 EftObj_Create(void *buf, void *model);
extern void EftObj_Destroy(s32 handle);
extern void EftObj_SetMtx(s32 handle, EftRMtx *mtx);
extern void EftObj_SetVisible(s32 handle, s32 shown);
extern s32 EftKiObj_Step(EftRTask *task);

extern EftRClass gEftStruggleClass;
extern EftRClass gEftClashSparkClass;
extern EftRClass gEftChargeClass;
extern EftRClass gEftKiBlastClass;
extern EftRClass gEftBlastChargeClass;
extern EftRClass gEftKiBombClass;





typedef struct EftCharaFxWork {
                u8 unk0[0x830];
                u32 flags;
} EftCharaFxWork;


s32 EftCharaFx_Stop(s32 objId) {
    EftRTask * __ptr32 __uptr task = EftCharSlot_Get3(objId);
    EftCharaFxWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 1)) {
        return 0;
    }
    w->flags |= 2;
    return 1;
}







extern s32 gPortClash[2];
# 192 "/src/src/battle/eft_r.c"
f32 EftStruggle_Start(EftRVec *pos, EftRRec *a, EftRRec *b) {
    EftStruggleArg arg;
    f32 d;

    memset(&arg, 0, sizeof(EftStruggleArg));
    Vec4_Copy(&arg.pos, pos);
    if (a->objId == gPortClash[0]) {
        arg.rec[0] = *a;
        arg.rec[1] = *b;
    } else {
        arg.rec[0] = *b;
        arg.rec[1] = *a;
    }
    arg.rec[1].pose.start.w = 0x800000p-23f;
    arg.rec[0].pose.start.w = 0x800000p-23f;
    d = Vec3_Dist(&arg.rec[1].pose.start, &arg.rec[0].pose.start);
    arg.ratio = Vec3_Dist(&arg.rec[0].pose.start, &arg.rec[0].pose.pos) / d;
    BtlTaskList_AddTail(gEftStruggle->list, &gEftStruggleClass, &arg);
    return arg.ratio;
}


s32 EftStruggle_IsActive(void) {
    if (gEftStruggle == 0) {
        return 0;
    }
    return gEftStruggle->list->first != 0;
}



void EftStruggle_End(s32 winner) {
    EftRTask * __ptr32 __uptr task;
    EftStruggle * __ptr32 __uptr w;
    s32 layer;
    s32 loser;

    if (gEftStruggle == 0) {
        return;
    }
    task = gEftStruggle->list->first;
    if (task == 0) {
        return;
    }
    if (((u8)((task)->flags & 1))) {
        return;
    }
    if (task->cls->update != EftStruggle_Update) {
        return;
    }
    w = task->work;
    if (w->flags & 0x1) {
        return;
    }
    w->flags |= 0x1;
    if (winner == -1) {
        EftTechEvt_RequestExpire(gPortClash[0]);
        EftTechEvt_RequestExpire(gPortClash[1]);

        BtlScene_Reset(((gPortClash[0])==0 ? 2 : ((unsigned)(gPortClash[0])-2<14) ? (gPortClash[0])+3 : 3));
        BtlScene_Reset(((gPortClash[1])==0 ? 2 : ((unsigned)(gPortClash[1])-2<14) ? (gPortClash[1])+3 : 3));




    } else {
        if (winner == gPortClash[0]) {
            loser = gPortClash[1];
            layer = 3;
        } else {
            loser = gPortClash[0];
            layer = 2;
        }

        layer = ((loser)==0 ? 2 : ((unsigned)(loser)-2<14) ? (loser)+3 : 3);

        EftTechEvt_RequestExpire(loser);
        BtlScene_Reset(layer);
    }
}



void EftStruggle_SetBias(f32 bias) {
    EftRTask * __ptr32 __uptr task;
    EftStruggle * __ptr32 __uptr w;

    if (gEftStruggle == 0) {
        return;
    }
    task = gEftStruggle->list->first;
    if (task == 0) {
        return;
    }
    if (((u8)((task)->flags & 1))) {
        return;
    }
    if (task->cls->update != EftStruggle_Update) {
        return;
    }
    w = task->work;
    w->bias = bias;
    if (bias > 0x800000p-23f) {
        w->bias = 0x800000p-23f;
    }
    if (w->bias < 0x0p0f) {
        w->bias = 0x0p0f;
    }
}


f32 EftStruggle_GetBias(void) {
    EftRTask * __ptr32 __uptr task;

    if (gEftStruggle == 0) {
        return 0x0p0f;
    }
    task = gEftStruggle->list->first;
    if (task == 0) {
        return 0x0p0f;
    }
    if (((u8)((task)->flags & 1))) {
        return 0x0p0f;
    }
    if (task->cls->update != EftStruggle_Update) {
        return 0x0p0f;
    }
    return ((EftStruggle * __ptr32 __uptr )task->work)->bias;
}


void EftStruggle_GetPos(EftRVec *out) {
    EftRTask * __ptr32 __uptr task;

    if (gEftStruggle == 0) {
        return;
    }
    task = gEftStruggle->list->first;
    if (task == 0) {
        return;
    }
    if (((u8)((task)->flags & 1))) {
        return;
    }
    if (task->cls->update != EftStruggle_Update) {
        return;
    }
    Vec4_Copy(out, &((EftStruggle * __ptr32 __uptr )task->work)->pos);
}


void EftStruggle_SetPos(EftRVec *pos) {
    EftRTask * __ptr32 __uptr task;

    if (gEftStruggle == 0) {
        return;
    }
    task = gEftStruggle->list->first;
    if (task == 0) {
        return;
    }
    if (((u8)((task)->flags & 1))) {
        return;
    }
    if (task->cls->update != EftStruggle_Update) {
        return;
    }
    Vec4_Copy(&((EftStruggle * __ptr32 __uptr )task->work)->pos, pos);
}



f32 EftStruggle_GetCamDist(s32 objId, s32 mode) {
    f32 ret = 0x0p0f;
    f32 power = 0x800000p-23f;
    f32 scale;

    if (gEftStruggle == 0) {
        return ret;
    }
    if (gEftStruggle->side[0].objId == objId) {
        power = gEftStruggle->side[0].power;
    }
    if (gEftStruggle->side[1].objId == objId) {
        power = gEftStruggle->side[1].power;
    }
    if (power <= 0x800000p-24f) {
        power = 0x800000p-24f;
    }
    scale = BtlScene_GetCharScale(objId);
    switch (mode) {
    case 0:
        ret = (gEftStruggle->camDist + power * 0xa00000p-21f) * scale;
        break;
    case 1:
        break;
    case 2:
        return ret;
    default:
        ret = 0x0p0f;
        break;
    }
    return ret;
}


f32 EftStruggle_GetMidDist(void) {
    if (gEftStruggle == 0) {
        return 0x0p0f;
    }
    return gEftStruggle->midDist + gEftStruggle->maxPower * 0xa00000p-19f;
}


void EftStruggle_SetPower(s32 side, f32 power) {
    if (gEftStruggle != 0) {
        gEftStruggle->side[side].power = power;
        gEftStruggle->side[side].objId = side;
        gEftStruggle->maxPower = gEftStruggle->side[0].power > gEftStruggle->side[1].power
                                     ? gEftStruggle->side[0].power
                                     : gEftStruggle->side[1].power;
    }
}


f32 EftStruggle_GetPower(s32 side) {
    if (gEftStruggle == 0) {
        return 0x0p0f;
    }
    return gEftStruggle->side[side].power;
}


void EftStruggleMgr_Init(EftRTask *task) {
    gEftStruggle = ({ __auto_type __r2l1 = (sizeof(EftStruggleMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftStruggle, 0, sizeof(EftStruggleMgr));
    gEftStruggle->camDist = 0xa00000p-19f;
    gEftStruggle->midDist = 0xa00000p-18f;
    gEftStruggle->maxPower = 0x800000p-23f;
    gEftStruggle->side[0].power = 0x800000p-23f;
    gEftStruggle->side[0].objId = 0;
    gEftStruggle->side[1].power = 0x800000p-23f;
    gEftStruggle->side[1].objId = 1;
    gEftStruggle->list = BtlTask_CreateChildList(task, 1, sizeof(EftStruggle));
}


void EftStruggleMgr_Term(void) {
    if (gEftStruggle != 0) {
        ({ __auto_type __r2l3 = (gEftStruggle); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
        gEftStruggle = 0;
    }
}


void EftStruggleMgr_Update(void) {
}







void EftStruggle_Init(EftRTask *task, EftStruggleArg *arg) {
    EftClashSparkArg spark;
    EftStruggle * __ptr32 __uptr w = task->work;
    EftRRec * __ptr32 __uptr r0;
    EftRRec * __ptr32 __uptr r1;
    f32 p0;
    f32 p1;
    f32 one;

    memset(w, 0, sizeof(EftStruggle));
    w->arg = *arg;
    w->bias = w->arg.ratio;
    r0 = &w->arg.rec[0];
    r1 = &w->arg.rec[1];
    p0 = EftStruggle_GetRecRadius(r0);
    p1 = EftStruggle_GetRecRadius(r1);

    sTdStruggleRadius=p0+p1;

    if (p1 < p0) {
        EftRSrc * __ptr32 __uptr s0 = r0->src;
        EftRSrc * __ptr32 __uptr s1 = r1->src;
        EftRDef * __ptr32 __uptr d0 = s0->def;
        EftRDef * __ptr32 __uptr d1 = s1->def;

        gEftStruggle->side[0].power = d0->power;
        gEftStruggle->side[0].objId = r0->objId;
        gEftStruggle->side[1].power = d1->power;
        gEftStruggle->side[1].objId = r1->objId;
        gEftStruggle->maxPower = gEftStruggle->side[0].power > gEftStruggle->side[1].power
                                     ? gEftStruggle->side[0].power
                                     : gEftStruggle->side[1].power;
    } else {
        EftRSrc * __ptr32 __uptr s0 = r0->src;
        EftRSrc * __ptr32 __uptr s1 = r1->src;
        EftRDef * __ptr32 __uptr d0 = s0->def;
        EftRDef * __ptr32 __uptr d1 = s1->def;

        gEftStruggle->side[0].power = d0->power;
        gEftStruggle->side[0].objId = r0->objId;
        gEftStruggle->side[1].power = d1->power;
        gEftStruggle->side[1].objId = r1->objId;
        gEftStruggle->maxPower = gEftStruggle->side[0].power > gEftStruggle->side[1].power
                                     ? gEftStruggle->side[0].power
                                     : gEftStruggle->side[1].power;
    }
    one = 0x800000p-23f;
    w->bias = (BtlCharApi_GetClashBias() + one) * 0x800000p-24f;
    if (w->bias < 0x0p0f) {
        w->bias = 0x0p0f;
    }
    if (w->bias > one) {
        w->bias = one;
    }
    Vec3_Lerp(&w->pos, &w->arg.rec[1].pose.start, &w->arg.rec[0].pose.start, w->bias);
    memset(&spark, 0, sizeof(EftClashSparkArg));
    Vec4_Copy(&spark.pos, &w->pos);
    Vec3_Normalize(&spark.dir, &w->arg.rec[0].pose.dir);
    spark.scale = one;
    spark.kind = 0;
    spark.objId = 0;
    w->spark = EftClashSpark_Create(spark);
}


void EftStruggle_Term(EftRTask *task) {
    EftStruggle * __ptr32 __uptr w = task->work;

    EftClashSpark_Stop(w->spark);
}


void EftStruggle_Update(EftRTask *task) {
    if (!(Battle_GetWork()[0x19F0 / 8] & 0x100)) {
        EftStruggle_Step(task);
    }
}


void EftStruggle_Reset(EftRTask *task) {
    BtlTask_SetDead(task);
}


void EftStruggle_Draw(void) {
}


f32 EftStruggle_GetRecRadius(EftRRec *rec) {
    switch (rec->shapeType) {
    case 0:
        return ((EftRSphere * __ptr32 __uptr )rec->shapeA)->radius;
    case 1:
        return ((EftRBox * __ptr32 __uptr )rec->shapeA)->radius;
    }
    return 0x0p0f;
}




void EftStruggle_Step(EftRTask *task) {
    EftRVec v;
    EftStruggle * __ptr32 __uptr w = task->work;
    EftRRec * __ptr32 __uptr r0;
    EftRRec * __ptr32 __uptr r1;
    f32 one;
    f32 t;
    f32 p0;
    f32 p1;
    f32 k;
    f32 tmp;

    w->frames++;
    if (!BtlCharApi_IsInClashA(gPortClash[0]) || !BtlCharApi_IsInClashA(gPortClash[1])) {
        w->flags |= 0x1;
    }
    if (w->flags & 0x1) {
        BtlTask_SetDead(task);
        return;
    }
    one = 0x800000p-23f;
    EftClashSpark_SetPos(w->spark, &w->pos);
    r0 = &w->arg.rec[0];
    EftClashSpark_SetScale(w->spark, one);
    r1 = &w->arg.rec[1];
    t = one;
    p0 = gEftStruggle->side[0].power;
    k = 0xd00000p-20f;
    p1 = gEftStruggle->side[1].power;
    tmp = p0;
    if (gEftStruggle->side[0].objId != r0->objId) {
        p0 = p1;
        p1 = tmp;
    }
    w->bias = (BtlCharApi_GetClashBias() + t) * 0x800000p-24f;
    if (w->bias < 0x0p0f) {
        w->bias = 0x0p0f;
    }
    if (w->bias > t) {
        w->bias = t;
    }
    Vec3_Lerp(&w->pos, &r1->pose.start, &r0->pose.start, w->bias);
    w->pos.w = one;
    {
    extern int beam706(void),burst706(void);extern float travel706(int);
    int who=beam706();
    if(who>=0&&(r0->objId==who||r1->objId==who)){
      EftRRec *g=r0->objId==who?r0:r1,*ve=g==r0?r1:r0;
      int h=burst706();
      float u=(h-145)/45.f;if(u<0)u=0;if(u>1)u=1;
      float d=h>=190?travel706(h-190):0;
      extern int counter706(void);
      if(counter706()){
       float c=(h-160)/124.f;if(c<0)c=0;if(c>1)c=1;
       float r=h<160?u:.33333f;
       float f=(.30f+.70f*r*r)*(1.f-c*c*(3.f-2.f*c));
       Vec3_Lerp(&w->pos,&ve->pose.start,&g->pose.start,f);
       g->task->pos=ve->task->pos=w->pos;
       EftClashSpark_SetPos(w->spark,&w->pos);
       EftClashSpark_SetScale(w->spark,1.f-.55f*c);
       return;
      }
      float f=.30f+.70f*u*u;
      Vec3_Lerp(&w->pos,&ve->pose.start,&g->pose.start,f);
      float shift=d-(15.f-.008f*d-4.f*(h>190?(h-190)/99.f:0))*u*u+(h>=190?.015f*(h-190):0);w->pos.y-=shift*.443f+3.f*u;w->pos.z-=shift;
      g->task->pos=w->pos;
      if(h<190)ve->task->pos=w->pos;
      else if(h==190){EftTechEvt_RequestExpire(ve->objId);int l=ve->objId;BtlScene_Reset(l==0?2:l==1?3:l+3);}
      if(h%10==0){extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("real beam",h,g->objId,(int)w->pos.y,(int)w->pos.z);}
      EftClashSpark_SetPos(w->spark,&w->pos);
      EftClashSpark_SetScale(w->spark,h<185?1.f:.08f);
      return;
    }}
    t = r0->src->def->unk30;
    t = p0 * t * k;
    Vec4_Sub(&v, &r0->pose.start, &w->pos);
    Vec3_Normalize(&v, &v);
    Vec3_Scale(&v, &v, t);
    Vec3_Add(&r0->task->pos, &w->pos, &v);
    t = r1->src->def->unk30;
    t = p1 * t * k;
    Vec4_Sub(&v, &r1->pose.start, &w->pos);
    Vec3_Normalize(&v, &v);
    Vec3_Scale(&v, &v, t);
    Vec3_Add(&r1->task->pos, &w->pos, &v);
















}




void EftClashSpark_SpawnParts(s32 objId, EftRTask *task, EftRSet *set) {
    EftClashSpark * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*set->mask & (1 << part)) {
            EftRPartDef * __ptr32 __uptr def = set->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 f = EftEmit_GetFlagsFromMask(set, &w->state, objId, part, sub, w->flags & 0x02,
                                                 w->flags & 0x08, w->mask);

                if (w->flags & 0x10) {
                    f = 2;
                }
                if (f != 0) {
                    EftEmit_Spawn(set, &w->state, &w->nodes, &w->pos, &w->dir, objId, 0, 2, part, sub, f, w->scale);
                }
            }
        }
    }
}


EftRSet *EftClashSpark_GetSet(s32 kind) {
    return gEftClashSparkSet;
}


s32 EftClashSpark_GetNodeMask(s32 kind) {
    u8 mask[1];

    mask[0] = 1;
    return mask[kind];
}


void EftClashSpark_Init(EftRTask *task, EftClashSparkArg *arg) {
    EftClashSpark * __ptr32 __uptr w = task->work;
    s32 i;

    memset(w, 0, sizeof(EftClashSpark));
    w->flags |= 0x01;
    w->kind = arg->kind;
    w->objId = arg->objId;
    Vec4_Copy(&w->pos, &arg->pos);
    Vec4_Copy(&w->dir, &arg->dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(&w->dir, &w->dir);
    w->scale = arg->scale;
    w->set = EftClashSpark_GetSet(w->kind);
    EftEmit_InitState(w->set, &w->state);
    w->life = EftEmit_GetEndFrames(w->set);
    w->mask = EftClashSpark_GetNodeMask(w->kind);
    for (i = 0; i < 6; i++) {
        if ((w->mask >> i) & 1) {
            EftEmit_SetNode(&w->nodes, i, -1, &w->pos);
        }
    }
}


void EftClashSpark_Term(EftRTask *task) {
    EftClashSpark * __ptr32 __uptr w = task->work;

    EftEmit_TermState(w->set, &w->state);
}


void EftClashSpark_Update(EftRTask *task) {
    EftClashSpark * __ptr32 __uptr w = task->work;
    s32 dead;

    if (!BtlScene_IsEffectStopped(w->objId, 2)) {
        EftEmit_RefreshFixedNodes(w->objId, &w->nodes);
        EftClashSpark_SpawnParts(w->objId, task, w->set);
        if (w->flags & 0x02) {
            w->timer += 0x800000p-23f;
        }
        if (w->flags & 0x04) {
            BtlTask_SetDead(task);
            dead = 1;
            return;
        }
        if (w->flags & 0x02) {
            if (w->flags & 0x08) {
                w->flags |= 0x04;
            } else if (w->timer >= w->life) {
                w->flags |= 0x04;
            }
        }
    }
}


void EftClashSpark_PostUpdate(EftRTask *task) {
    EftClashSpark * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsEffectStopped(w->objId, 2)) {
        if (w->flags & 0x20) {
            EftEmit_UpdateAlive(w->set, &w->state);
            w->mask = 0;
        }
        w->flags |= 0x20;
    }
}


void EftClashSpark_Reset(EftRTask *task) {
    EftClashSpark * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x10)) {
        w->flags |= 0x10;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftClashSpark_Draw(void) {
}


void EftClashSparkMgr_Init(EftRTask *task) {
    s32 i;

    gEftClashSparkSet = ({ __auto_type __r2l5 = (sizeof(EftRSet)); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset(gEftClashSparkSet, 0, sizeof(EftRSet));
    gEftClashSparkList = BtlTask_CreateChildList(task, 3, sizeof(EftClashSpark));
    {
        s32 file[1] = { 0x268 };

        for (i = 0; i < 1; i++) {
            EftEmit_LoadSet(0, &gEftClashSparkSet[i], 0, 0, 1, file[i]);
        }
    }
}


void EftClashSparkMgr_Term(void) {
    EftEmit_FreeSet(gEftClashSparkSet);
    ({ __auto_type __r2l7 = (gEftClashSparkSet); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
    gEftClashSparkSet = 0;
}


void EftClashSparkMgr_Update(void) {
    EftRSet * __ptr32 __uptr set = gEftClashSparkSet;
    s32 i;

    for (i = 0; i < 1; i++) {
        EftEmit_BeginFrame(&set[i]);
    }
}


void EftClashSparkMgr_Reset(void) {
}


EftRTask *EftClashSpark_Create(EftClashSparkArg arg) {
    return BtlTaskList_AddTail(gEftClashSparkList, &gEftClashSparkClass, &arg);
}


s32 EftClashSpark_Stop(EftRTask *task) {
    EftClashSpark * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls->update != (void (* __ptr32 __uptr )(EftRTask *))EftClashSpark_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x02;
    return 1;
}


s32 EftClashSpark_SetPos(EftRTask *task, EftRVec *pos) {
    EftClashSpark * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls->update != (void (* __ptr32 __uptr )(EftRTask *))EftClashSpark_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    Vec4_Copy(&w->pos, pos);
    return 1;
}


s32 EftClashSpark_SetScale(EftRTask *task, f32 scale) {
    EftClashSpark * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls->update != (void (* __ptr32 __uptr )(EftRTask *))EftClashSpark_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->scale = scale;
    return 1;
}




void EftCharge_SpawnParts(s32 objId, EftRTask *task, EftRSet *set) {
    EftRVec dir;
    EftCharge * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    Vec4_Set(&dir, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
    for (part = 0; part < 0x13; part++) {
        if (*set->mask & (1 << part)) {
            EftRPartDef * __ptr32 __uptr def = set->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 f = EftEmit_GetFlagsFromMask(set, &w->state, objId, part, sub, w->flags & 0x02, 0,
                                                 w->mask);

                if (f != 0) {
                    EftEmit_Spawn(set, &w->state, &w->nodes, &w->pos, &dir, objId, 0, 3, part, sub, f, w->scale*(purple6127(objId)?.035f:.50f+.50f*chargeReadability(objId)));
                }
            }
        }
    }
}


void EftCharge_Init(EftRTask *task, s32 *arg) {
    EftRMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftCharge * __ptr32 __uptr w = task->work;
    EftRSet * __ptr32 __uptr set = &mgr->set->set;
    s32 objId;

    memset(w, 0, sizeof(EftCharge));
    objId = arg[0];
    w->flags |= 0x01;
    w->objId = objId;
    w->scale = BtlCharApi_GetHeight(objId) / 0x9accccp-19f;
    if (w->scale < 0x800000p-24f) {
        w->scale = 0x800000p-24f;
    }
    BtlCharApi_GetNodePos(w->objId, 3, &w->pos);
    w->set = set;
    EftEmit_InitState(set, &w->state);
    w->mask |= 1;
    EftEmit_SetNode(&w->nodes, 0, 3, 0);
    w->flags |= 0x20;
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((arg[0])==0 ? 0x800u : ((unsigned)(arg[0])-2<14) ? ((unsigned)((arg[0])-1)<<20) : 0x1000u));
}


void EftCharge_Term(EftRTask *task) {
    EftCharge * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr owner = &w->objId;

    EftEmit_TermState(w->set, &w->state);
    w->flags = 0;
    EftCharSlot_Clear0(*owner);
}



void EftCharge_Update(EftRTask *task) {
    EftCharge * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr owner = &w->objId;
    EftRNodes * __ptr32 __uptr nodes;

    if (!BtlScene_IsEffectStopped(*owner, 3)) {
        BtlCharApi_GetNodePos(*owner, 3, &w->pos);
        if (w->flags & 0x08) {
            if (!(w->flags & 0x10)) {
            w->mask |= 2;
            nodes = &w->nodes;
            EftEmit_SetNode(nodes, 1, 3, 0);
            ScrWarp_Spawn(*owner, &w->pos, 0xccccccp-24f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, 0x800000p-24f);
            w->flags |= 0x10;
            } else {
 nodes = &w->nodes;
            }
        } else {
 nodes = &w->nodes;
        }
        EftEmit_RefreshFixedNodes(w->objId, nodes);
        EftCharge_SpawnParts(w->objId, task, w->set);
        if (w->flags & 0x02) {
            w->timer += 0x800000p-23f;
            if (w->timer >= w->life) {
                w->flags |= 0x04;
            }
        }
    }
    if (w->flags & 0x04) {
        BtlTask_SetDead(task);
    }
}


void EftCharge_Reset(EftRTask *task) {
    EftCharge * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftCharge_PostUpdate(EftRTask *task) {
    EftCharge * __ptr32 __uptr w = task->work;

    if (w->flags & 0x40) {
        if (!EftEmit_UpdateAlive(w->set, &w->state)) {
            w->flags &= ~0x20;
        } else {
            w->flags |= 0x20;
        }
        w->mask = 0;
    }
    w->flags |= 0x40;
}


void EftCharge_Draw(void) {
}


void EftChargeMgr_Init(EftRTask *task, s32 *arg) {
    EftRMgr * __ptr32 __uptr mgr = task->work;
    EftRSetPack * __ptr32 __uptr set;
    s32 * __ptr32 __uptr pack;
    void * __ptr32 __uptr list;

    mgr->set = ({ __auto_type __r2l9 = (sizeof(EftRSetPack)); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l10, __r2l9); });
    memset(mgr->set, 0, sizeof(EftRSetPack));
    set = mgr->set;
    pack = BtlScene_GetCharPackEntry(arg[0], 2);
    set->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, set, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, 4, sizeof(EftCharge));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftChargeMgr_Term(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_FreeSet(mgr->set);
    }
    if (mgr->set != 0) {
        ({ __auto_type __r2l11 = (mgr->set); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    }
}


void EftChargeMgr_Update(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_BeginFrame(mgr->set);
    }
}


s32 EftCharge_Start(s32 *arg) {
    s32 objId = arg[0];
    void * __ptr32 __uptr list;
    EftRTask * __ptr32 __uptr task;

    if (EftCharSlot_Get0(objId) != 0) {
        return 0;
    }
    list = EftChar_GetList(objId, 0);
    if (list == 0) {
        return 0;
    }
    task = BtlTaskList_AddTail(list, &gEftChargeClass, &objId);
    if (task == 0) {
        return 0;
    }
    EftCharSlot_Set0(objId, task);
    return 1;
}


s32 EftCharge_Burst(s32 objId) {
    EftRTask * __ptr32 __uptr task = EftCharSlot_Get0(objId);
    EftCharge * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x08;
    return 1;
}


s32 EftCharge_Stop(s32 objId) {
    EftRTask * __ptr32 __uptr task = EftCharSlot_Get0(objId);
    EftCharge * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x02;
    return 1;
}


s32 EftCharge_IsActive(s32 objId) {
    EftRTask * __ptr32 __uptr task = EftCharSlot_Get0(objId);
    EftCharge * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (w->flags & 0x01) {
        return 1;
    }
    return 0;
}







void EftKiBlast_AddHitRecord(EftRTask *task) {
    EftKiBlast * __ptr32 __uptr w = task->work;
    EftRRec * __ptr32 __uptr rec = EftHit_GetNew();
    EftRSphere * __ptr32 __uptr a;
    EftRSphere * __ptr32 __uptr b;
    f32 radius;

    rec->task = task;
    rec->pose = w->pose;
    rec->unk54 = 0;
    rec->unk5C = (w->flags >> 9) & 1;
    rec->atk = &w->arg;
    radius = w->radius * EftEmit_GetTrailWidth(&w->state);
    a = EftHitArena_AllocSphere();
    b = EftHitArena_AllocSphere();
    ColSphere_Set(a, &w->pose.pos, radius);
    ColSphere_Set(b, &w->pose.prev, radius);
    EftHit_SetShapeSpheres(rec, a, b);
    EftHit_Add(rec);
}





void EftKiBlast_Turn(EftRTask *task, EftKiBlast *w) {
    EftRVec dir;
    u16 id;
    s32 life;

    Vec3_Lerp(&w->pose.pos, &task->pos, &w->pose.prev, 0xb33333p-24f);
    if (task->hit & 0x40) {
        BtlCharApi_GetDeflectDir((s16)(w->arg.objId ^ 1), &dir);
        Vec4_Copy(&w->pose.dir, &dir);
        w->arg.objId ^= 1;
        w->flags = (w->flags & ~0x0004) | 0x0008;
    } else if (task->hit & 0x80) {
        BtlCharApi_GetDeflectDir((s16)(w->arg.objId ^ 1), &dir);
        Vec4_Copy(&w->pose.dir, &dir);
        w->arg.objId ^= 1;
        w->life = w->arg.life;
    }
}


void EftKiBlast_SpawnParts(s32 objId, EftRTask *task, EftRSet *set, s32 reset) {
    EftKiBlast * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*set->mask & (1 << part)) {
            EftRPartDef * __ptr32 __uptr def = set->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 f;

                if (reset == 0) {
                    f = EftEmit_GetFlagsFromMask(set, &w->state, objId, part, sub, w->flags & 0x0010, 0,
                                                 w->mask);
                } else {
                    f = EftEmit_GetResetFlags(set, &w->state, part, sub);
                }
                if (f != 0) {
                    EftEmit_Spawn(set, &w->state, &w->nodes, &w->pose.pos, &w->pose.dir, objId, 0, 0, part, sub, f,
                                  w->radius);
                }
            }
        }
    }
}


void EftKiBlast_EndTrail(s32 objId, EftRTask *task, EftRSet *set) {
    EftKiBlast * __ptr32 __uptr w = task->work;
    s32 i;

    if (*set->mask & 0x20000) {
        EftRPart * __ptr32 __uptr part = &set->part[17];
        EftRPartDef * __ptr32 __uptr def = part->def;

        for (i = 0; i < def->count; i++) {
            w->state.flags[part->first + i] |= 0x80;
        }
    }
}






void EftKiBlast_Init(EftRTask *task, EftRArg *arg) {
    EftRMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftKiBlast * __ptr32 __uptr w = task->work;
    EftRSet * __ptr32 __uptr set = &mgr->set->set;

    memset(w, 0, sizeof(EftKiBlast));
    w->arg = *arg;
    w->arg.srcId = arg->objId;
    if (arg->type != 0) {
        w->flags |= 0x0080;
    }
    BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pose.start);
    BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pose.pos);
    BtlCharApi_GetNodePos(arg->objId, 0x11, &w->pose.prev);
    Vec4_Copy(&w->pose.dir, &arg->dir);
    w->radius = arg->radius;
    w->unk5C0 = arg->unk2C;
    w->life = arg->life;
    w->unk5B8 = arg->unk1B;
    w->set = set;
    if (EftEmit_HasWidth2(set)) {
        w->arg.speed = EftEmit_GetWidth2(&w->state);
        w->flags |= 0x0800;
    }
    EftEmit_InitState(w->set, &w->state);
    w->mask |= 2;
    EftEmit_SetNode(&w->nodes, 1, arg->node, 0);
    EftEmit_RefreshFixedNodes(arg->objId, &w->nodes);
    w->endFrames = EftEmit_GetEndFrames(w->set);
    if (arg->canHit && BtlCharApi_IsLockedOn(arg->objId)) {
        w->flags |= 0x0004;
    }
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftKiBlast_Term(EftRTask *task) {
    EftKiBlast * __ptr32 __uptr w = task->work;

    EftEmit_TermState(w->set, &w->state);
}






void EftKiBlast_Update(EftRTask *task) {
    EftRVec dir;
    EftRVec step;
    EftKiBlast * __ptr32 __uptr w = task->work;
    EftRArg * __ptr32 __uptr arg = &w->arg;

    if (!arg->canHit || !BtlScene_IsEffectStopped(arg->objId, 0)) {
        if (!(w->flags & 0x0100)) {
            if (w->flags & 0x0004) {
                EftAim_Home(&dir, &w->pose.pos, &w->pose.dir, arg->objId, arg->speed, arg->turn);
                Vec4_Copy(&w->pose.dir, &dir);
            }
            if (w->flags & 0x0001) {
                if (w->flags & 0x0002) {
                    Vec4_Copy(&w->pose.prev, &w->pose.pos);
                }
                if (!(w->flags & 0x0010)) {
                    Vec3_Scale(&step, &w->pose.dir, arg->speed);
                    Vec3_Add(&w->pose.pos, &w->pose.pos, &step);
                }
                w->flags |= 0x0002;
            }
            w->flags |= 0x0001;
        }
        w->life--;
        if (w->life <= 0) {
            w->flags |= 0x0010;
        }
        EftKiBlast_SpawnParts(w->arg.srcId, task, w->set, 0);
        if (w->flags & 0x0020) {
            w->flags |= 0x0040;
        } else if (w->flags & 0x0010) {
            if (w->endTimer >= w->endFrames) {
                w->flags |= 0x0020;
            }
            w->endTimer += 0x800000p-23f;
        } else if (arg->canHit != 0) {
            EftKiBlast_AddHitRecord(task);
        }
    }
    if (w->flags & 0x0040) {
        BtlTask_SetDead(task);
    }
    if (w->flags & 0x0010) {
        w->endCount++;
    }
}


void EftKiBlast_Reset(EftRTask *task) {
    EftKiBlast * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x1000)) {
        w->flags |= 0x1000;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}




void EftKiBlast_PostUpdate(EftRTask *task) {
    EftKiBlast * __ptr32 __uptr w = task->work;
    EftRArg * __ptr32 __uptr arg = &w->arg;

    EftEmit_UpdateAlive(w->set, &w->state);
    w->mask = 0;
    if (task->hit & 0x3F) {
        w->life = 0;
        w->flags |= 0x0010;
        if (!(w->flags & 0x0100)) {
            Vec3_Copy(&w->pose.pos, &task->pos);
        }
        EftKiBlast_SpawnParts(arg->srcId, task, w->set, 1);
        if (!(w->flags & 0x0100)) {
            EftKiBlast_EndTrail(arg->srcId, task, w->set);
        }
        w->flags |= 0x0100;
    } else if (task->hit & 0xC0) {
        if (!(w->flags & 0x0008)) {
            EftKiBlast_Turn(task, w);
            w->pose.pos.x = task->pos.x;
            w->pose.pos.y = task->pos.y;
            w->pose.pos.z = task->pos.z;
            EftKiBlast_SpawnParts(arg->srcId, task, w->set, 1);
            EftKiBlast_EndTrail(arg->srcId, task, w->set);
            w->flags |= 0x0200;
            task->hit &= ~0xC0;
        }
    }
}


void EftKiBlast_Draw(EftRTask *task) {
    EftKiBlast * __ptr32 __uptr w = task->work;

    if (BtlScene_IsEffectHidden(w->arg.objId, 0)) {
        return;
    }
}



void EftKiBlastMgr_Init(EftRTask *task, s32 *arg) {
    EftRMgr * __ptr32 __uptr mgr = task->work;
    EftRSetPack * __ptr32 __uptr set;
    s32 * __ptr32 __uptr pack;
    s32 idx;
    s32 count;
    void * __ptr32 __uptr list;

    mgr->set = ({ __auto_type __r2l13 = (sizeof(EftRSetPack)); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l14, __r2l13); });
    memset(mgr->set, 0, sizeof(EftRSetPack));
    idx = 4;
    set = mgr->set;
    if (arg[1] == 1) {
        idx = 3;
        count = 20;
    } else {
        count = 10;
    }
    pack = BtlScene_GetCharPackEntry(arg[0], idx);
    set->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, set, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, count, sizeof(EftKiBlast));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftKiBlastMgr_Term(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_FreeSet(mgr->set);
    }
    if (mgr->set != 0) {
        ({ __auto_type __r2l15 = (mgr->set); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
    }
}


void EftKiBlastMgr_Update(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_BeginFrame(mgr->set);
    }
}



void EftKiBlast_Fire(EftRArg arg) {
    void * __ptr32 __uptr list = EftChar_GetList(arg.objId, arg.type == 0 ? 1 : 2);

    if (list != 0) {
        BtlTaskList_AddTail(list, &gEftKiBlastClass, &arg);
    }
}


s32 EftKiBlast_Ret1A(void) {
    return 1;
}


s32 EftKiBlast_Ret1B(void) {
    return 1;
}




void EftBlastCharge_SpawnParts(s32 objId, EftRTask *task, EftRSet *set) {
    EftBlastCharge * __ptr32 __uptr w = task->work;
    s32 part;
    s32 sub;

    for (part = 0; part < 0x13; part++) {
        if (*set->mask & (1 << part)) {
            EftRPartDef * __ptr32 __uptr def = set->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 f = EftEmit_GetFlagsFromMask(set, &w->state, objId, part, sub, w->flags & 0x2, 0,
                                                 w->mask);

                if (f != 0) {
                    EftEmit_Spawn(set, &w->state, &w->nodes, &w->pos, &w->dir, objId, 0, 0, part, sub, f, w->scale);
                }
            }
        }
    }
}


void EftBlastCharge_Init(EftRTask *task, EftBlastChargeArg *arg) {
    EftRMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftBlastCharge * __ptr32 __uptr w = task->work;
    EftRSet * __ptr32 __uptr set = &mgr->set->set;

    memset(w, 0, sizeof(EftBlastCharge));
    w->arg = *arg;
    BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pos);
    Vec4_Copy(&w->dir, &w->arg.pos);
    w->flags |= 0x1;
    w->scale = BtlCharApi_GetHeight(arg->objId) / 0x9accccp-19f;
    if (w->scale < 0x800000p-24f) {
        w->scale = 0x800000p-24f;
    }
    w->unk564 = w->arg.unk18;
    w->set = set;
    if (set == 0) {
        BtlTask_SetDead(task);
        return;
    }
    EftEmit_InitState(set, &w->state);
    w->mask |= 1;
    EftEmit_SetNode(&w->nodes, 0, arg->node, 0);
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftBlastCharge_Term(EftRTask *task) {
    EftBlastCharge * __ptr32 __uptr w = task->work;
    EftBlastChargeArg * __ptr32 __uptr arg = &w->arg;

    if (w->set != 0) {
        EftEmit_TermState(w->set, &w->state);
    }
    EftCharSlot_Clear1(arg->objId);
}



void EftBlastCharge_Update(EftRTask *task) {
    EftBlastCharge * __ptr32 __uptr w = task->work;
    EftBlastChargeArg * __ptr32 __uptr arg = &w->arg;
    s32 dead;

    if (w->set == 0) {
        BtlTask_SetDead(task);
        return;
    }
    if (!BtlScene_IsEffectStopped(arg->objId, 0)

        || Port_StoryChargeHandActive(arg->objId)

    ) {
        BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pos);
        EftEmit_RefreshFixedNodes(w->arg.objId, &w->nodes);
        EftBlastCharge_SpawnParts(w->arg.objId, task, w->set);
        if (!BtlCharApi_IsChargingKiBlast(arg->objId)

            && !Port_StoryChargeHandActive(arg->objId)

        ) {
            w->flags |= 0x2;
        }
    }
    if (w->flags & 0x4) {
        BtlTask_SetDead(task);
        dead = 1;
    } else if (w->flags & 0x2) {
        EftBlastCharge_SpawnParts(w->arg.objId, task, w->set);
        w->flags |= 0x4;
    }
}


void EftBlastCharge_Reset(EftRTask *task) {
    BtlTask_SetDead(task);
}


void EftBlastCharge_PostUpdate(EftRTask *task) {
    EftBlastCharge * __ptr32 __uptr w = task->work;

    if (w->flags & 0x8) {
        EftEmit_UpdateAlive(w->set, &w->state);
        w->mask = 0;
    }
    w->flags |= 0x8;
}


void EftBlastCharge_Draw(void) {
}


void EftBlastChargeMgr_Init(EftRTask *task, s32 *arg) {
    EftRMgr * __ptr32 __uptr mgr = task->work;
    EftRSetPack * __ptr32 __uptr set;
    s32 * __ptr32 __uptr pack;
    void * __ptr32 __uptr list;

    mgr->set = ({ __auto_type __r2l17 = (sizeof(EftRSetPack)); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l18, __r2l17); });
    memset(mgr->set, 0, sizeof(EftRSetPack));
    set = mgr->set;
    pack = BtlScene_GetCharPackEntry(arg[0], 4);
    set->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, set, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, 10, sizeof(EftBlastCharge));
    EftChar_SetList(arg[0], 3, list);
}


void EftBlastChargeMgr_Term(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_FreeSet(mgr->set);
    }
    if (mgr->set != 0) {
        ({ __auto_type __r2l19 = (mgr->set); __auto_type __r2l20 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l20, __r2l19); });
    }
}


void EftBlastChargeMgr_Update(EftRTask *task) {
    EftRMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_BeginFrame(mgr->set);
    }
}


s32 EftBlastCharge_Start(EftBlastChargeArg *arg) {
    EftBlastChargeArg a;
    void * __ptr32 __uptr list;
    EftRTask * __ptr32 __uptr task;

    if (arg == 0) {
        return 0;
    }
    a = *arg;
    list = EftChar_GetList(a.objId, 3);
    if (list == 0) {
        return 0;
    }
    task = BtlTaskList_AddTail(list, &gEftBlastChargeClass, &a);
    if (task == 0) {
        return 0;
    }
    EftCharSlot_Set1(a.objId, task);
    return 1;
}


s32 EftBlastCharge_Stop(s32 objId) {
    EftRTask * __ptr32 __uptr task = EftCharSlot_Get1(objId);
    EftBlastCharge * __ptr32 __uptr w;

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




void EftKiBomb_AddHitRecord(EftRTask *task) {
    EftKiBomb * __ptr32 __uptr w = task->work;
    EftRRec * __ptr32 __uptr rec = EftHit_GetNew();
    EftRSphere * __ptr32 __uptr a;
    EftRSphere * __ptr32 __uptr b;
    f32 radius;

    rec->task = task;
    rec->pose = w->pose;
    rec->unk54 = 0;
    rec->unk5C = (w->flags >> 5) & 1;
    rec->flags |= 0x202;
    rec->unk54 = (w->flags >> 9) & 1;
    rec->atk = w;
    radius = w->radius;
    a = EftHitArena_AllocSphere();
    b = EftHitArena_AllocSphere();
    ColSphere_Set(a, &w->pose.pos, radius);
    ColSphere_Set(b, &w->pose.prev, radius);
    EftHit_SetShapeSpheres(rec, a, b);
    EftHit_Add(rec);
}




void EftKiBomb_Launch(EftRTask *task) {
    EftRMtx m;
    EftKiBomb * __ptr32 __uptr w = task->work;
    EftKiBombRes * __ptr32 __uptr res;
    f32 spin;

    BtlCharApi_GetNodePos(w->arg.objId, w->arg.node, &w->pose.start);
    BtlCharApi_GetNodePos(w->arg.objId, w->arg.node, &w->pose.pos);
    BtlCharApi_GetNodePos(w->arg.objId, 0x11, &w->pose.prev);
    Vec4_Copy(&w->pose.dir, &w->arg.dir);
    w->pose.dir.x += Rand_FloatRange((-0xccccccp-26f), 0xccccccp-26f);
    w->pose.dir.y -= Rand_FloatRange(0x0p0f, 0x999999p-25f);
    w->pose.dir.z += Rand_FloatRange((-0xccccccp-26f), 0xccccccp-26f);
    Vec3_Normalize(&w->pose.dir, &w->pose.dir);
    w->size = w->arg.radius;
    w->life = w->arg.life;
    w->speed = w->arg.speed;
    w->blast = 15;
    w->maxLife = 300;
    w->unkD8 = 3;
    w->gravity = 0x800000p-24f;
    w->radius = 0xa00000p-21f;
    spin = (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-20f - 0xa00000p-21f + 0x800000p-18f;
    w->spin = spin;
    w->spin = ((f32)Port_Rand() / 0xffffffp7f < 0x800000p-24f) ? spin : -spin;
    Vec3_Scale(&w->pose.dir, &w->pose.dir, w->speed);
    res = ((EftKiBombMgr * __ptr32 __uptr )BtlTask_GetParent(task)->work)->res;
    Mtx_StoreIdentity(&m);
    w->handle = EftObj_Create(w->handleBuf, res->model);
    if (w->handle != -1) {
        Mtx_SetTrans(&m, &w->pose.pos);
        EftObj_SetMtx(w->handle, &m);
    }
}


void EftKiBomb_Init(EftRTask *task, EftRArg *arg) {
    EftKiBomb * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftKiBomb));
    w->arg = *arg;
    w->arg.srcId = arg->objId;
    EftKiBomb_Launch(task);
    w->flags |= 0x040 | 0x080;
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftKiBomb_Term(EftRTask *task) {
    EftKiBomb * __ptr32 __uptr w = task->work;

    if (w->handle != -1) {
        EftObj_Destroy(w->handle);
    }
}


void EftKiBomb_Update(EftRTask *task) {
    EftKiBomb * __ptr32 __uptr w = task->work;
    s32 dead;

    if (!BtlScene_IsAnyCharStopped()) {
        EftKiBomb_Move(task);
        if (w->flags & 0x080) {
            EftKiBomb_AddHitRecord(task);
        }
        if (w->flags & 0x008) {
            BtlTask_SetDead(task);
            dead = 1;
        }
    }
}


void EftKiBomb_Reset(EftRTask *task) {
    BtlTask_SetDead(task);
}


void EftKiBomb_PostUpdate(EftRTask *task) {
    EftKiBomb_HandleHits(task);
}


void EftKiBomb_Draw(EftRTask *task) {
    EftKiBomb_UpdateModel(task);
}



void EftKiBombMgr_Init(EftRTask *task, s32 *arg) {
    EftKiBombMgr * __ptr32 __uptr mgr = task->work;
    EftKiBombRes * __ptr32 __uptr res;
    void * __ptr32 __uptr list;

    mgr->res = 0;
    mgr->res = ({ __auto_type __r2l21 = (sizeof(EftKiBombRes)); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l22, __r2l21); });
    memset(mgr->res, 0, sizeof(EftKiBombRes));
    res = mgr->res;
    res->pack = BtlScene_GetCharPackEntry(arg[0], 4);
    res->model = BtlScene_GetPackEntry(res->pack, 1);
    list = BtlTask_CreateChildList(task, 10, sizeof(EftKiBomb));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftKiBombMgr_Term(EftRTask *task) {
    EftKiBombMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->res != 0) {
        ({ __auto_type __r2l23 = (mgr->res); __auto_type __r2l24 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l24, __r2l23); });
        mgr->res = 0;
    }
}


void EftKiBombMgr_Update(void) {
}


void EftKiBomb_Fire(EftRArg arg) {
    void * __ptr32 __uptr list = EftChar_GetList(arg.objId, 2);

    if (list != 0) {
        BtlTaskList_AddTail(list, &gEftKiBombClass, &arg);
        BtlTaskList_AddTail(list, &gEftKiBombClass, &arg);
    }
}



void EftKiBomb_SetContact(EftRTask *task, EftRMtx *mtx) {
    if (task != 0 && !((u8)((task)->flags & 1)) && task->cls->update == EftKiBomb_Update) {
        ((EftKiBomb * __ptr32 __uptr )task->work)->contact = *mtx;
    }
}


void EftKiBomb_Reflect(EftRVec *out, EftRVec *v, EftRVec *normal) {
    EftRVec n;
    f32 d;

    n.x = -normal->x;
    n.y = -normal->y;
    n.z = -normal->z;
    d = (v->x * n.x + v->y * n.y + v->z * n.z) * (-0x800000p-22f);
    out->x = v->x + d * n.x;
    out->y = v->y + d * n.y;
    out->z = v->z + d * n.z;
    out->w = 0x800000p-23f;
    Vec3_Normalize(out, out);
}




s32 EftKiBomb_Move(EftRTask *task) {
    EftRVec d;
    EftRVec opp;
    EftRBlastFx arg;
    EftKiBomb * __ptr32 __uptr w = task->work;
    EftRVec * __ptr32 __uptr pos;
    f32 dist;
    f32 r;
    s32 snd;

    w->frame++;
    if (w->handle == -1) {
        w->flags |= 0x008;
    }
    pos = &w->pose.pos;
    if (w->flags & 0x002) {
        Vec4_Copy(&w->pose.prev, pos);
    }
    w->flags |= 0x002;
    Vec3_Add(pos, pos, &w->pose.dir);
    w->pose.dir.y += w->gravity;
    w->maxLife--;
    if (w->maxLife <= 0) {
        w->flags |= 0x100;
    }
    if (BtlStage_GetBottom() < w->pose.pos.y) {
        w->flags |= 0x100;
    }
    ({ __auto_type __r2l25 = (&opp); __auto_type __r2l26 = (BtlCharApi_GetOpponentObjId(w->arg.objId)); BtlCharApi_GetPos(__r2l26, __r2l25); });
    d.x = opp.x - pos->x;
    d.y = opp.y - w->pose.pos.y;
    d.z = opp.z - w->pose.pos.z;
    dist = Port_sqrtf(d.x * d.x + d.y * d.y + d.z * d.z);
    if (dist < 0xe00000p-19f) {
        w->flags |= 0x100;
    }
    if (!(w->flags & 0x200)) {
        w->angle = EftMath_WrapAngle((f32)((w->frame * (s32)w->spin) % 360) * 0xc90fdap-22f / 0xb40000p-16f);
    }
    if (w->flags & 0x200) {
        w->life = (f32)w->life - 0x800000p-23f;
    }
    if (!(w->flags & 0x400)) {
        if ((f32)w->life <= 0x0p0f || (w->flags & 0x100)) {
            w->life = 0;
            arg = (EftRBlastFx){ w->pose.pos, { { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f } }, 1, w->arg.objId, 0 };
            EftImpact_SpawnBlast(&(arg), 0x800000p-23f, 0x800000p-23f);
            r = 0xe00000p-19f;
            ({ __auto_type __r2l27 = (0xbb8000p-13f); __auto_type __r2l28 = (0xc80000p-16f); __auto_type __r2l29 = ((Port_Rand() & 2) ? 0x1B : 0x11); __auto_type __r2l30 = (pos); BtlCharApi_PlaySoundAt(__r2l30, 0, __r2l29, __r2l28, __r2l27); });
            w->radius = r;
            w->flags = (w->flags & ~0x040) | 0x400;
        }
    }
    if (w->flags & 0x400) {
        w->blast = (f32)w->blast - 0x800000p-23f;
        if ((f32)w->blast <= 0x0p0f) {
            w->blast = 0;
            w->flags |= 0x008;
            return 1;
        }
    }
    return 0;
}





void EftKiBomb_HandleHits(EftRTask *task) {
    EftRVec n = { { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f } };
    f32 angles[3] = { 0x0p0f, 0xb40000p-17f, 0x870000p-15f };
    EftRVec refl;
    EftKiBomb * __ptr32 __uptr w = task->work;
    EftRVec * __ptr32 __uptr vel;
    f32 r;
    f32 speed;
    f32 spin;

    if (w->handle == -1) {
        return;
    }
    if (w->flags & 0x040) {
        if (!BtlScene_IsEffectHidden(w->arg.objId, 0)) {
            EftObj_SetVisible(w->handle, 1);
        } else {
            EftObj_SetVisible(w->handle, 0);
        }
    } else {
        EftObj_SetVisible(w->handle, 0);
    }
    if (task->hit & 0x02) {
        Vec4_Copy(&w->pose.pos, &task->pos);
        w->flags = (w->flags | 0x100) & ~0x080;
    } else if (task->hit & 0x01) {
        Vec4_Copy(&w->pose.pos, &task->pos);
        w->flags |= 0x100;
    } else if (task->hit & (0x04 | 0x10)) {
        vel = &w->pose.dir;
        Vec3_Normalize(vel, vel);
        w->pose.pos.x = task->pos.x + -vel->x * w->radius;
        w->pose.pos.y = task->pos.y + -w->pose.dir.y * w->radius;
        w->pose.pos.z = task->pos.z + -w->pose.dir.z * w->radius;
        if (task->hit & 0x04) {
            EftGndDust_SpawnImpact(w->arg.objId, &w->pose.pos, 0x800000p-23f);
        }
        if (w->bounces < 3) {
            if (task->hit & 0x10) {
                Vec3_Scale(&n, &w->pose.pos, (-0x800000p-23f));
                Vec3_Normalize(&n, &n);
            } else {
                Vec4_Copy(&n, &w->contact.row[3]);
            }
            EftKiBomb_Reflect(&refl, vel, &n);
            speed = w->speed * 0x800000p-24f;
            w->spin *= 0x800000p-24f;
            r = w->radius + 0x800000p-23f;
            w->speed = speed;
            w->pose.pos.x = task->pos.x + n.x * r;
            w->pose.pos.y = task->pos.y + n.y * r;
            w->pose.pos.z = task->pos.z + n.z * r;
            vel->x = refl.x * w->speed;
            w->pose.dir.y = refl.y * w->speed;
            w->pose.dir.z = refl.z * w->speed;
            w->bounces++;
            if (task->hit & 0x04) {
                task->hit &= ~0x04;
            }
            if (task->hit & 0x10) {
                task->hit &= ~0x10;
            }
        } else {
            vel->x = 0x0p0f;
            w->pose.dir.y = 0x0p0f;
            w->pose.dir.z = 0x0p0f;
            w->gravity = 0x0p0f;
            w->spin = 0x0p0f;
            w->pose.pos.x = task->pos.x;
            w->pose.pos.y = task->pos.y - w->radius;
            w->pose.pos.z = task->pos.z;
            Vec4_Copy(&n, &w->contact.row[3]);
            w->pose.pos.x = task->pos.x + n.x * w->radius;
            w->pose.pos.y = task->pos.y + n.y * w->radius;
            w->pose.pos.z = task->pos.z + n.z * w->radius;
            if (!(w->flags & 0x200)) {
                w->angle = EftMath_WrapAngle(angles[Port_Rand() % 3] * 0xc90fdap-22f / 0xb40000p-16f);
                task->hit &= ~0x04;
            }
            w->flags |= 0x200;
        }
    }
}


void EftKiBomb_UpdateModel(EftRTask *task) {
    EftRMtx m;
    EftRMtx s;
    EftRVec pos;
    EftKiBomb * __ptr32 __uptr w = task->work;

    if (w->handle != -1) {
        Mtx_StoreIdentity(&m);
        Mtx_StoreIdentity(&s);
        s.row[0].x = w->size * 0xe00000p-22f;
        s.row[1].y = w->size * 0xe00000p-22f;
        s.row[2].z = w->size * 0xe00000p-22f;
        Mtx_Mul(&m, &m, &s);
        ({ __auto_type __r2l31 = (EftMath_WrapAngle(-w->angle)); __auto_type __r2l32 = (&m); __auto_type __r2l33 = (&m); Mtx_RotateX(__r2l33, __r2l32, __r2l31); });
        Vec4_Set(&pos, w->pose.pos.x, w->pose.pos.y + 0xc00000p-23f, w->pose.pos.z, 0x800000p-23f);
        Mtx_SetTrans(&m, &pos);
        EftObj_SetMtx(w->handle, &m);
    }
}




void EftKiObj_AddHitRecord(EftRTask *task) {
    EftKiObj * __ptr32 __uptr w = task->work;
    EftRRec * __ptr32 __uptr rec = EftHit_GetNew();
    EftRSphere * __ptr32 __uptr a;
    EftRSphere * __ptr32 __uptr b;
    f32 radius;

    rec->task = task;
    rec->pose = w->b.pose;
    rec->unk54 = 0;
    rec->unk5C = (w->b.flags >> 5) & 1;
    rec->flags |= 0x400;
    rec->atk = w;
    radius = w->b.radius;
    a = EftHitArena_AllocSphere();
    b = EftHitArena_AllocSphere();
    ColSphere_Set(a, &w->b.pose.pos, radius);
    ColSphere_Set(b, &w->b.pose.prev, radius);
    EftHit_SetShapeSpheres(rec, a, b);
    EftHit_Add(rec);
}



void EftKiObj_Turn(EftRTask *task, EftKiObj *w) {
    EftRVec dir;

    Vec3_Lerp(&w->b.pose.pos, &task->pos, &w->b.pose.prev, 0xb33333p-24f);
    if (task->hit & 0x40) {
        BtlCharApi_GetDeflectDir((s16)(w->b.arg.objId ^ 1), &dir);
        Vec4_Copy(&w->b.pose.dir, &dir);
        w->b.arg.objId ^= 1;
        w->b.flags |= 0x004;
    } else if (task->hit & 0x80) {
        BtlCharApi_GetDeflectDir((s16)(w->b.arg.objId ^ 1), &dir);
        Vec4_Copy(&w->b.pose.dir, &dir);
        w->b.arg.objId ^= 1;
        w->b.life = w->b.arg.life;
    }
}



void EftKiObj_Launch(EftRTask *task) {
    EftRMtx m;
    EftKiObj * __ptr32 __uptr w = task->work;
    EftKiBombRes * __ptr32 __uptr res;
    f32 spin;

    BtlCharApi_GetNodePos(w->b.arg.objId, w->b.arg.node, &w->b.pose.start);
    BtlCharApi_GetNodePos(w->b.arg.objId, w->b.arg.node, &w->b.pose.pos);
    BtlCharApi_GetNodePos(w->b.arg.objId, 0x11, &w->b.pose.prev);
    Vec4_Copy(&w->b.pose.dir, &w->b.arg.dir);
    w->b.size = w->b.arg.radius;
    w->b.speed = w->b.arg.speed;
    w->b.life = w->b.arg.life;
    w->b.radius = w->b.arg.radius * 0xa00000p-21f;
    w->b.gravity = 0x800000p-24f;
    w->b.blast = 0;
    w->b.maxLife = 0;
    spin = (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-20f - 0xa00000p-21f + 0x800000p-18f;
    w->b.spin = spin;
    w->b.spin = ((f32)Port_Rand() / 0xffffffp7f < 0x800000p-24f) ? spin : -spin;
    Vec3_Scale(&w->b.pose.dir, &w->b.pose.dir, w->b.speed);
    w->b.unkD8 = 0;
    w->unk1D4 = 15;
    res = ((EftKiBombMgr * __ptr32 __uptr )BtlTask_GetParent(task)->work)->res;
    Mtx_StoreIdentity(&m);
    w->b.handle = EftObj_Create(w->b.handleBuf, res->model);
    if (w->b.handle != -1) {
        Mtx_SetTrans(&m, &w->b.pose.pos);
        EftObj_SetMtx(w->b.handle, &m);
    }
    w->tex = (u8 * __ptr32 __uptr )res + 8;
}


void EftKiObj_StepTex(EftRTexAnim *tex) {
    if (tex != 0 && !(tex->flags & 1)) {
        u64 a = EftVram_AddImage(tex, 1, 0);
        u64 b = EftVram_AddClut(tex);

        tex->tex0 = a | (b << 37);
        tex->flags |= 1;
    }
}


void EftKiObj_Init(EftRTask *task, EftRArg *arg) {
    EftKiObj * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftKiObj));
    w->b.arg = *arg;
    w->b.arg.srcId = arg->objId;
    EftKiObj_Launch(task);
    w->b.flags |= 0x040 | 0x080;
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftKiObj_Term(EftRTask *task) {
    EftKiObj * __ptr32 __uptr w = task->work;

    if (w->b.handle != -1) {
        EftObj_Destroy(w->b.handle);
    }
}



void EftKiObj_Update(EftRTask *task) {
    EftKiObj * __ptr32 __uptr w = task->work;
    s32 dead;

    if (!BtlScene_IsAnyCharStopped()) {
        EftKiObj_Step(task);
        if (w->b.flags & 0x080) {
            EftKiObj_AddHitRecord(task);
        }
        if (w->b.flags & 0x008) {
            BtlTask_SetDead(task);
            dead = 1;
        } else {
            EftKiObj_StepTex(w->tex);
            dead = 0;
        }
    }
}


# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 18 "port/include/mod_terrain_dynamic.h" 2








typedef struct {float ax,ay,az,bx,bz,r,depth,sx,sz;int kind,level,fx;} TdScar;
typedef struct {int enabled,count,serial,stage;TdScar scars[64];} TdState;
typedef struct {int kind,owner,fx,pad;float ax,ay,az,bx,bz,r,depth,sx,sz;} TdEvent;
typedef void (*TdEmit)(const float*,void*);

typedef struct {TdEmit cb;void*user;float rgb[3];} TdSoil;

static void td_copy(void*d,const void*s,int n){unsigned char*a=d;const unsigned char*b=s;while(n-->0)*a++=*b++;}
static float td_min(float a,float b){return a<b?a:b;}
static float td_max(float a,float b){return a>b?a:b;}
static float td_clamp(float a,float l,float h){return a<l?l:a>h?h:a;}
static int td_finite(float v){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), double), __fpclassify(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), float), __fpclassifyf(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), long double), __fpclassifyl(v), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(v)<0xf42400p-4f;}

static float td_dist2(const TdScar*s,float x,float z){
 float dx=s->bx-s->ax,dz=s->bz-s->az,l=dx*dx+dz*dz,t=l>0x83126ep-33f?td_clamp(((x-s->ax)*dx+(z-s->az)*dz)/l,0,1):0;
 x-=s->ax+t*dx;z-=s->az+t*dz;return x*x+z*z;
}
static void td_bounds(const TdScar*s,float*b){
 b[0]=td_min(s->ax,s->bx)-s->r;b[1]=td_min(s->az,s->bz)-s->r;b[2]=td_max(s->ax,s->bx)+s->r;b[3]=td_max(s->az,s->bz)+s->r;
}

static float td_spine_dist(const TdScar*p,const TdScar*q){
 float d=td_dist2(p,q->ax,q->az),e;
 e=td_dist2(p,q->bx,q->bz);if(e<d)d=e;e=td_dist2(q,p->ax,p->az);if(e<d)d=e;e=td_dist2(q,p->bx,p->bz);if(e<d)d=e;
 {float rx=p->bx-p->ax,rz=p->bz-p->az,sx=q->bx-q->ax,sz=q->bz-q->az,den=rx*sz-rz*sx;
  if(Port_fabsf(den)>0xd1b717p-37f){float t=((q->ax-p->ax)*sz-(q->az-p->az)*sx)/den,u=((q->ax-p->ax)*rz-(q->az-p->az)*rx)/den;if(t>=0&&t<=1&&u>=0&&u<=1)d=0;}}
 return Port_sqrtf(d);
}


static int TD_Add(TdState*t,const TdEvent*e){
 TdScar s;int i,small=0,large=0;
 if(!t->enabled||!e||!td_finite(e->ax)||!td_finite(e->ay)||!td_finite(e->az)||!td_finite(e->bx)||!td_finite(e->bz)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), double), __fpclassify(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), float), __fpclassifyf(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), long double), __fpclassifyl(e->r), (__builtin_trap(),0)))) & 0x0100) == 0)
    ||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), double), __fpclassify(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), float), __fpclassifyf(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), long double), __fpclassifyl(e->depth), (__builtin_trap(),0)))) & 0x0100) == 0)||e->r<3||e->r>600||e->depth<=0||e->depth>240||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), double), __fpclassify(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), float), __fpclassifyf(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), long double), __fpclassifyl(e->sx), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), double), __fpclassify(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), float), __fpclassifyf(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), long double), __fpclassifyl(e->sz), (__builtin_trap(),0)))) & 0x0100) == 0)||Port_fabsf(e->sx)>0xb33333p-24f||Port_fabsf(e->sz)>0xb33333p-24f)return 0;
 s=(TdScar){e->ax,e->ay,e->az,e->bx,e->bz,e->r,e->depth,e->sx,e->sz,e->kind,1,e->fx};
 if(e->kind==0){s.bx=s.ax;s.bz=s.az;}
 for(i=0;i<t->count;i++){
  TdScar*p=&t->scars[i];
  if(p->kind||p->r>60)large++;else small++;
  if(td_spine_dist(p,&s)<p->r+s.r+2&&Port_fabsf(p->ay-s.ay)<140){
   if(!s.kind&&!p->kind&&td_dist2(p,s.ax,s.az)<p->r*p->r*0x999999p-26f&&s.r<=p->r*0x866666p-23f&&p->level<3){
    p->depth=td_min(240,p->depth+s.depth*0xb33333p-25f);p->level++;t->serial++;return 2;
   }
   return 0;
  }
 }
 if(t->count>=64||((s.kind||s.r>60)?large>=32:small>=48))return 0;

 if(s.r>250){int big=0;for(i=0;i<t->count;i++)if(t->scars[i].r>250)big++;if(big>=2)return 0;}
 t->scars[t->count++]=s;t->serial++;return 1;
}

static float td_profile(const TdScar*s,float x,float z,float*shade,float*cover){
 float q=Port_sqrtf(td_dist2(s,x,z))/s->r,k=0xa99999p-21f/s->r,ph=s->ax*0xbd70a3p-25f+s->az*0x9c28f5p-24f,n,f,lip,scorch=0,p;
 if(shade)*shade=1;
 if(cover)*cover=0;
 if(q>=1)return 0;
 n=0x800000p-24f*Port_sinf(x*k+ph)+0x800000p-24f*Port_sinf(z*k*0xa7ae14p-23f+0xd99999p-23f*ph);
 q*=0x8f5c28p-23f+0xccccccp-27f*n;
 if(q>=1)return 0;
 if(cover)*cover=td_clamp((1-q)/0xccccccp-27f,0,1);
 if(q>0x999999p-24f)scorch=0xccccccp-26f*Port_sinf(0xc90fdap-22f*(q-0x999999p-24f)/0xccccccp-25f);
 if(q>=0xccccccp-24f){
  lip=(s->fx==6||s->fx==12)?0xa3d70ap-27f:0x8f5c28p-26f;f=-lip*Port_sinf(0xc90fdap-22f*(q-0xccccccp-24f)/0xccccccp-26f);
  if(shade)*shade=1-scorch;
  return s->depth*f;
 }
 q/=0xccccccp-24f;
 if(s->kind){float u=td_clamp((q-0x999999p-25f)/0xb33333p-24f,0,1);p=1-u*u*(3-2*u);}
 else if(s->fx==6||s->fx==12)p=Port_powf(1-q*q,0x999999p-24f);
 else p=1-q*q;
 if(shade)*shade=1-scorch-0x8cccccp-24f*p;
 return s->depth*p;
}
static float TD_Depth(const TdScar*s,float x,float z){return td_profile(s,x,z,0,0);}


static float td_weight(const TdScar*s,float x,float y,float z){
 float dy=y-(s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)),up=0xb33333p-25f*s->r+3,down=0x999999p-24f*s->r+3;
 if(dy<-up)return td_clamp(1-(-dy-up)/up,0,1);
 if(dy>down)return td_clamp(1-(dy-down)/down,0,1);
 return 1;
}
static void td_lerp(float*d,const float*a,const float*b,float t){int i;for(i=0;i<12;i++)d[i]=a[i]+(b[i]-a[i])*t;}

static int td_clip(float out[20][12],float in[20][12],int n,float ux,float uz,float cut,int keep){
 int i,m=0;
 for(i=0;i<n;i++){
  float*a=in[i],*b=in[(i+1)%n],da=(a[0]*ux+a[2]*uz-cut)*keep,db=(b[0]*ux+b[2]*uz-cut)*keep;int ia=da>=(-0xa7c5acp-40f),ib=db>=(-0xa7c5acp-40f);
  if(ia&&m<20)td_copy(out[m++],a,12*4);
  if(ia!=ib&&m<20)td_lerp(out[m++],a,b,td_clamp(da/(da-db),0,1));
 }
 return m;
}
static int td_poly_in_box(float p[20][12],int n,const float*box){
 int i;float x0=p[0][0],x1=x0,z0=p[0][2],z1=z0;
 if(!box)return 1;
 for(i=1;i<n;i++){x0=td_min(x0,p[i][0]);x1=td_max(x1,p[i][0]);z0=td_min(z0,p[i][2]);z1=td_max(z1,p[i][2]);}
 return x0<=box[2]&&x1>=box[0]&&z0<=box[3]&&z1>=box[1];
}


static void td_soil_uv(const TdScar*s,float x,float z,float*u,float*v){


 (void)s;*u=x/0xa00000p-18f;*v=z/0xa00000p-18f;
}


static void td_fan(float p[20][12],int n,const TdScar*s,const float*h,const float*shade,const float*cover,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float tri[3*12];int i,j;
 if(n<3||!td_poly_in_box(p,n,box))return;
 if(s)for(i=0;i<n;i++){
  float w=td_weight(s,p[i][0],p[i][1],p[i][2]),k=1-(1-shade[i])*w;
  p[i][1]+=h[i]*w;
  if(soil){float l=0x9eb851p-24f+0xc28f5cp-25f*k;p[i][4]=soil->rgb[0]*l;p[i][5]=soil->rgb[1]*l;p[i][6]=soil->rgb[2]*l;p[i][7]=128*cover[i]*w;td_soil_uv(s,p[i][0],p[i][2],&p[i][8],&p[i][9]);}
  else{p[i][4]*=k;p[i][5]*=k;p[i][6]*=k;}
 }
 if(s&&soil){for(i=0;i<n;i++)if(p[i][7]>0x800000p-24f)break;if(i==n)return;}
 for(i=1;i+1<n;i++){
  int ids[3]={0,i,i+1};
  float cx=(p[i][1]-p[0][1])*(p[i+1][2]-p[0][2])-(p[i][2]-p[0][2])*(p[i+1][1]-p[0][1]),cy=(p[i][2]-p[0][2])*(p[i+1][0]-p[0][0])-(p[i][0]-p[0][0])*(p[i+1][2]-p[0][2]),
        cz=(p[i][0]-p[0][0])*(p[i+1][1]-p[0][1])-(p[i][1]-p[0][1])*(p[i+1][0]-p[0][0]);
  if(cx*cx+cy*cy+cz*cz<0x8cbcccp-63f)continue;
  for(j=0;j<3;j++)td_copy(tri+j*12,p[ids[j]],12*4);
  if(s&&soil)soil->cb(tri,soil->user);else cb(tri,user);
 }
}



static void td_half(float p[20][12],int n,const TdScar*s,const float*f,const float*c,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float h[20],sh[20],cv[20];int i;

 for(i=0;i<n;i++){
  float a=td_clamp((p[i][0]*f[0]+p[i][2]*f[1]-f[4])*f[6],0,1)-c[0],b=td_clamp((p[i][0]*f[2]+p[i][2]*f[3]-f[5])*f[7],0,1)-c[1];
  h[i]=c[2]+a*c[3]+b*c[4];sh[i]=c[5]+a*c[6]+b*c[7];cv[i]=c[8]+a*c[9]+b*c[10];
 }
 td_fan(p,n,s,h,sh,cv,box,soil,cb,user);
}

static int td_remesh_one(const TdScar*s,const float*tri,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float rem[20][12],p[20][12],q[20][12],bb[4],x0,x1,z0,z1,wsum=0;
 float ux=s->bx-s->ax,uz=s->bz-s->az,len=Port_sqrtf(ux*ux+uz*uz),vx,vz,a0,c0,cuts[4],step_s,step_t,smin,smax,tmin,tmax;
 int i,j,k,n=3,ns,nt,i0,i1,j0,j1;
 x0=td_min(tri[0],td_min(tri[12],tri[24]));x1=td_max(tri[0],td_max(tri[12],tri[24]));z0=td_min(tri[2],td_min(tri[14],tri[26]));z1=td_max(tri[2],td_max(tri[14],tri[26]));
 td_bounds(s,bb);if(x0>=bb[2]||x1<=bb[0]||z0>=bb[3]||z1<=bb[1])return 0;
 for(i=0;i<3;i++){const float*v=tri+i*12;if(!td_finite(v[0])||!td_finite(v[1])||!td_finite(v[2]))return 0;wsum+=td_weight(s,v[0],v[1],v[2]);}
 if(wsum<=0){
  float d0=tri[1]-(s->ay+s->sx*(tri[0]-s->ax)+s->sz*(tri[2]-s->az)),d1=tri[13]-(s->ay+s->sx*(tri[12]-s->ax)+s->sz*(tri[14]-s->az)),d2=tri[25]-(s->ay+s->sx*(tri[24]-s->ax)+s->sz*(tri[26]-s->az));
  if((d0<0&&d1<0&&d2<0)||(d0>0&&d1>0&&d2>0))return 0;
 }
 if(len>0xf5c28fp-29f){ux/=len;uz/=len;}else{ux=1;uz=0;len=0;}
 vx=-uz;vz=ux;a0=s->ax*ux+s->az*uz;c0=s->ax*vx+s->az*vz;
 cuts[0]=a0-s->r;cuts[1]=a0+len+s->r;cuts[2]=c0-s->r;cuts[3]=c0+s->r;
 td_copy(rem,tri,3*12*4);
 for(k=0;k<4&&n>=3;k++){
  float lx=k<2?ux:vx,lz=k<2?uz:vz;int keep=(k&1)?-1:1,m=td_clip(p,rem,n,lx,lz,cuts[k],-keep);
  if(m>=3)td_fan(p,m,0,0,0,0,box,soil,cb,user);
  m=td_clip(q,rem,n,lx,lz,cuts[k],keep);td_copy(rem,q,m*12*4);n=m;
 }
 if(n<3)return 1;
 nt=(int)Port_ceilf(s->r/0x900000p-21f);if(nt<8)nt=8;if(nt>16)nt=16;
 ns=(int)Port_ceilf((len+2*s->r)/(s->r*2/nt));if(ns<nt)ns=nt;if(ns>48)ns=48;
 step_s=(len+2*s->r)/ns;step_t=2*s->r/nt;
 smin=smax=rem[0][0]*ux+rem[0][2]*uz;tmin=tmax=rem[0][0]*vx+rem[0][2]*vz;
 for(i=1;i<n;i++){float a=rem[i][0]*ux+rem[i][2]*uz,c=rem[i][0]*vx+rem[i][2]*vz;smin=td_min(smin,a);smax=td_max(smax,a);tmin=td_min(tmin,c);tmax=td_max(tmax,c);}
 i0=(int)Port_floorf((smin-cuts[0])/step_s);i1=(int)Port_floorf((smax-cuts[0])/step_s);j0=(int)Port_floorf((tmin-cuts[2])/step_t);j1=(int)Port_floorf((tmax-cuts[2])/step_t);
 if(i0<0)i0=0;
 if(j0<0)j0=0;
 if(i1>ns-1)i1=ns-1;
 if(j1>nt-1)j1=nt-1;
 if(box){
  float bs0=0xc9f2c9p76f,bs1=(-0xc9f2c9p76f),bt0=0xc9f2c9p76f,bt1=(-0xc9f2c9p76f);int e;
  for(e=0;e<4;e++){float x=box[(e&1)?2:0],z=box[(e&2)?3:1],a=x*ux+z*uz,c=x*vx+z*vz;bs0=td_min(bs0,a);bs1=td_max(bs1,a);bt0=td_min(bt0,c);bt1=td_max(bt1,c);}
  if(bs1<cuts[0]-step_s||bs0>cuts[1]+step_s||bt1<cuts[2]-step_t||bt0>cuts[3]+step_t)return 1;
  e=(int)Port_floorf((bs0-cuts[0])/step_s)-1;if(e>i0)i0=e;e=(int)Port_floorf((bs1-cuts[0])/step_s)+1;if(e<i1)i1=e;
  e=(int)Port_floorf((bt0-cuts[2])/step_t)-1;if(e>j0)j0=e;e=(int)Port_floorf((bt1-cuts[2])/step_t)+1;if(e<j1)j1=e;
  if(i0>i1||j0>j1)return 1;
 }
 for(i=i0;i<=i1;i++){
  int mi;float row[20][12],g[2][3][16 +1];
  float s0=cuts[0]+step_s*i,s1=i==ns-1?cuts[1]:cuts[0]+step_s*(i+1);
  mi=td_clip(q,rem,n,ux,uz,s0,1);mi=td_clip(row,q,mi,ux,uz,s1,-1);
  if(mi<3)continue;
  for(j=j0;j<=j1+1;j++){
   float tt=j==nt?cuts[3]:cuts[2]+step_t*j;
   g[0][0][j]=td_profile(s,ux*s0+vx*tt,uz*s0+vz*tt,&g[0][1][j],&g[0][2][j]);g[1][0][j]=td_profile(s,ux*s1+vx*tt,uz*s1+vz*tt,&g[1][1][j],&g[1][2][j]);
  }
  for(j=j0;j<=j1;j++){
   float t0=cuts[2]+step_t*j,t1=j==nt-1?cuts[3]:cuts[2]+step_t*(j+1),f[8]={ux,uz,vx,vz,s0,t0,1/(s1-s0),1/(t1-t0)},c[11];
   int m=td_clip(q,row,mi,vx,vz,t0,1),k2,e;m=td_clip(p,q,m,vx,vz,t1,-1);
   if(m<3)continue;
   if(g[0][0][j]==0&&g[1][0][j]==0&&g[0][0][j+1]==0&&g[1][0][j+1]==0&&g[0][1][j]==1&&g[1][1][j]==1&&g[0][1][j+1]==1&&g[1][1][j+1]==1){td_fan(p,m,0,0,0,0,box,soil,cb,user);continue;}

   if(Port_fabsf(g[0][0][j]-g[1][0][j+1])<=Port_fabsf(g[1][0][j]-g[0][0][j+1])){
    float nx=ux*f[6]-vx*f[7],nz=uz*f[6]-vz*f[7],cut=s0*f[6]-t0*f[7];
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    for(e=0;e<3;e++){c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }else{
    float nx=ux*f[6]+vx*f[7],nz=uz*f[6]+vz*f[7],cut=s0*f[6]+t0*f[7]+1;
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=1;c[1]=1;for(e=0;e<3;e++){c[2+e*3]=g[1][e][j+1];c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }
  }
 }
 return 1;
}


typedef struct {const TdState*t;TdEmit cb;void*user;const float*box;int start;const TdSoil*soil;} TdNext;
static void td_next_emit(const float*,void*);
static void td_remesh_from(const TdState*t,const float*v,int start,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;
 for(i=start;i<t->count;i++){TdNext next={t,cb,user,box,i+1,soil};if(td_remesh_one(&t->scars[i],v,box,soil,td_next_emit,&next))return;}
 if(!soil)cb(v,user);
}
static void td_next_emit(const float*v,void*u){TdNext*n=u;td_remesh_from(n->t,v,n->start,n->box,n->soil,n->cb,n->user);}
static int td_remesh_top(const TdState*t,const float*v,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;float b[4],x0,x1,z0,z1;
 if(!t||!t->enabled||!t->count)return 0;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(Port_fabsf(s->sx)+Port_fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+0x999999p-23f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack){

    int j;for(j=0;j<t->count;j++){TdNext next={t,cb,user,box,j+1,soil};if(td_remesh_one(&t->scars[j],v,box,soil,td_next_emit,&next))return 1;}
    return 0;
   }
  }
 }
 return 0;
}



static int TD_RemeshBox(const TdState*t,const float*v,const float*box,TdEmit cb,void*user){return td_remesh_top(t,v,box,0,cb,user);}
static int TD_Remesh(const TdState*t,const float*v,TdEmit cb,void*user){return td_remesh_top(t,v,0,0,cb,user);}




static int TD_Soil(const TdState*t,const float*v,const float*rgb,TdEmit cb,void*user){
 TdSoil soil={cb,user,{rgb[0],rgb[1],rgb[2]}};return td_remesh_top(t,v,0,&soil,0,0);
}
# 4 "port/include/mod_terrain_bridge.h" 2
void Port_TerrainReset(void);
void Port_TerrainConfigure(int,int);
int Port_TerrainSnapshot(void*);
int Port_TerrainActive(void);
int Port_TerrainEnabled(void);
void Port_TerrainSetMaterial(int,int);
int Port_TerrainGetMaterial(int);
int Port_TerrainAdd(void*);
int Port_TerrainImpact(void*);
int Port_TerrainCharge(void*,int);
int Port_TerrainHasScar(void*);
int Port_TerrainRemeshBox(void*,const void*,const void*,void (*)(const float*,void*),void*);
int Port_TerrainRemesh(void*,const void*,void (*)(const float*,void*),void*);
void Port_TerrainCollectTriangle(void*,void*,const void*);
int Port_TerrainWalls(void*,const void*,void (*)(const float*,void*),void*);
# 2077 "/src/src/battle/eft_r.c" 2

void Port_TerrainBeamStruggle(void){EftRTask* __ptr32 __uptr t;EftStruggle* __ptr32 __uptr w;float r,p;TdEvent e;extern void Port_TerrainStruggleContact(void*,void*);if(!gEftStruggle||!gEftStruggle->list||(t=gEftStruggle->list->first)==0||((u8)((t)->flags & 1))||t->cls->update!=EftStruggle_Update)return;w=t->work;r=sTdStruggleRadius;p=(gEftStruggle->side[0].power+gEftStruggle->side[1].power)*0x800000p-24f;if(!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), double), __fpclassify(r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), float), __fpclassifyf(r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), long double), __fpclassifyl(r), (__builtin_trap(),0)))) & 0x0100) == 0)||r<=0)return;memset(&e,0,sizeof(e));e.owner=-1;e.fx=8;e.r=({ __auto_type __r2l35 = (0xc00000p-23f*r*({ __auto_type __r2l34 = (Port_sqrtf(td_max(p,1))); td_clamp(__r2l34, 1, 2); })); td_clamp(__r2l35, 10, 250); });e.depth=td_min(120,e.r*0xccccccp-25f);Port_TerrainStruggleContact(&e,&w->pos);}




int Port_StoryVisualKiBlast(int obj,const EftRVec*target,int speedQ8){
 EftRArg arg;EftRVec from;float x,y,z,len;if(!target||!EftChar_GetList(obj,1))return 0;
 memset(&arg,0,sizeof(arg));BtlCharApi_GetNodePos(obj,21,&from);x=target->x-from.x;y=target->y-from.y;z=target->z-from.z;len=Port_sqrtf(x*x+y*y+z*z);if(len<0x83126ep-33f)return 0;
 arg.dir=(EftRVec){x/len,y/len,z/len,0};arg.srcId=arg.objId=obj;arg.node=21;arg.kind=0;arg.type=0;arg.life=36;arg.speed=speedQ8/0x800000p-15f;arg.radius=0x800000p-23f;arg.unk2C=0x800000p-23f;arg.canHit=0;EftKiBlast_Fire(arg);return 1;
}
