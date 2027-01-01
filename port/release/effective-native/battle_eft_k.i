# 1 "/src/src/battle/eft_k.c"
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
# 1 "/src/src/battle/eft_k.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_k.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_k.c" 2
# 1 "include/battle/eft_k.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_k.h" 2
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
# 6 "include/battle/eft_k.h" 2
# 15 "include/battle/eft_k.h"
typedef struct EftKVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(16))) EftKVec;


typedef struct EftKTask {
               u8 dead;
               u8 state;
               u8 unk2[2];
               u32 flags;


               u16 hit;
               u8 unkA[6];
               Vec4 pos;
               struct EftKTask * __ptr32 __uptr * __ptr32 __uptr list;
               s32 * __ptr32 __uptr unk24;
               u8 unk28[0x10];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftKTask;


typedef struct EftKDef {
               s16 id;
               s16 unk2;
               s8 kind;

               s8 sub;
               u8 unk6[2];
               s8 shape;
               u8 unk9[0xD];
               s16 frames[6];
               u8 unk22[6];
               s32 life;
               s32 unk2C;
               f32 scale;
               f32 speed;
               f32 homing;
               s32 flags;

               u8 unk40[0xC];
               f32 shotSpeed;
} EftKDef;


typedef struct EftKSrc {
               s32 objId;
               s32 slot;
               u8 unk8[0x14];
               s32 * __ptr32 __uptr pack;
               s32 chr;
               EftKDef * __ptr32 __uptr def;
} EftKSrc;


typedef struct EftKPart {
               u8 unk0[9];
               u8 unk9;
               u8 unkA[0xE];
               f32 unk18;
               u8 unk1C[0x24];
} EftKPart;

typedef struct EftKGroup {
               u8 * __ptr32 __uptr info;
               s32 unk4;
               u8 base;
               u8 unk9[7];
} EftKGroup;

typedef struct EftKSet {
               u32 * __ptr32 __uptr mask;
               s32 unk4;
               EftKPart * __ptr32 __uptr parts;
               EftKGroup grp[19];
} EftKSet;


typedef struct EftKModel {
               s32 * __ptr32 __uptr pack;
               u8 arg[0x30];
               u8 flags;
               s8 objId;
               s8 unk36;
               u8 unk37;
} EftKModel;


typedef struct EftKShape {
               EftKVec unk0;
               EftKVec pos;
               EftKVec prev;
               EftKVec vel;
} EftKShape;


typedef struct EftKHitRec {
               u8 unk0[0x10];
               EftKShape shape;
               s32 flags;
               u8 unk54[0xC];
               EftKTask * __ptr32 __uptr task;
               EftKSrc * __ptr32 __uptr src;
} EftKHitRec;



typedef struct EftShotTechMgr {
                EftKSet set;
                u8 unk13C[0x1DC];
                s32 * __ptr32 __uptr unk318[2];
                s32 * __ptr32 __uptr packs[3];
                s32 * __ptr32 __uptr modelPack;
} EftShotTechMgr;

typedef struct EftShotTech {
                EftShotTechMgr * __ptr32 __uptr mgr;
                u8 emit[0x2CC];
                Vec4 nodes[37];
                Vec4 dir;
                Vec4 unk530[2];
                Vec4 start;
                Vec4 muzzleDir;
                Vec4 muzzlePos;
                s32 flags;
                s32 node;
                s32 phase;
                u8 unk58C[8];
                f32 speed;
                f32 scale;
                u8 unk59C[0x14];
                Vec4 pos;
                Vec4 prev;
                Vec4 vel;
                EftKSrc * __ptr32 __uptr src;
                u8 unk5E4[0xC];
                u8 shots[14][0x30];
                s32 shotCount;
                s32 * __ptr32 __uptr camPack;
                void * __ptr32 __uptr subs[8];
                s32 unk8B8;
                void * __ptr32 __uptr auraFx;
                EftKModel model;
                u8 unk8F8[8];
} EftShotTech;


typedef struct EftKCamArg {
               s32 * __ptr32 __uptr pack;
               s32 objId;
               s32 id;
} EftKCamArg;
# 191 "include/battle/eft_k.h"
typedef struct EftTechEvtEntry {
               s32 events;
               s32 requests;
               s32 unk8[2];
} EftTechEvtEntry;

typedef struct EftTechEvt {
               void * __ptr32 __uptr list;
               EftTechEvtEntry * __ptr32 __uptr entries;
               s32 count;
} EftTechEvt;


typedef struct EftTechEvtArg {
               EftKSrc * __ptr32 __uptr src;
               s32 fireTimer;
               s32 endTimer;
               s32 endTime;
} EftTechEvtArg;

typedef struct EftTechEvtTask {
               EftTechEvtArg arg;
               s32 flags;

               s32 frame;
               s32 useFrames;
} EftTechEvtTask;



typedef struct EftObjTechMgr {
                EftKSet set;
                u8 unk13C[0x1E4];
                s32 * __ptr32 __uptr modelPack;
                s32 * __ptr32 __uptr ringModel;
                s32 * __ptr32 __uptr ringTex;
                s32 unk32C;
                u8 ringProto[0x90];
                u8 ringTexSet[0x210];
} EftObjTechMgr;

typedef struct EftKRings {
                u8 ring[3][0x90];
                f32 roll[3];
                f32 offset[3];
                f32 scale[3];
                s32 count;
} EftKRings;

typedef struct EftObjTech {
                Vec4 dir;
                EftKShape body;
                EftKShape held;

                EftKSrc * __ptr32 __uptr src;
                u8 emit[0x2CC];
                Vec4 nodes[2];
                Vec4 unk380;
                Vec4 unk390[3];
                Vec4 unk3C0;
                u8 unk3D0[0x60];
                s32 node;
                u8 unk434[0x17C];
                EftObjTechMgr * __ptr32 __uptr mgr;
                s32 flags;
                s32 mode;
                f32 speed;
                f32 unk5C0;
                f32 scale;
                f32 hitScale;
                f32 unk5CC;
                f32 timer;
                f32 life;
                s32 unk5D8;
                EftKModel model;
                u8 unk614[0xC];
                EftKRings rings;
                u8 unk7F8[8];
} EftObjTech;



typedef struct EftRushShotMgr {
                u8 unk0[0x320];
                s32 * __ptr32 __uptr modelPack;
} EftRushShotMgr;


typedef struct EftRushShotObj {
               EftKModel model;
               f32 unk38;
               f32 unk3C;
               f32 delay;
               f32 scale;
               f32 bobAmp;
               f32 bobPhase;
               f32 bobSpeed;
               f32 sink;
               f32 unk58;
               f32 unk5C;
               Vec4 center;
               Vec4 offset;
               Vec4 drift;
               Vec4 rot;
               Vec4 rotSpeed;
} EftRushShotObj;

typedef struct EftRushShot {
                Vec4 dir;
                Vec4 unk10;
                EftKShape body;
                EftKSrc * __ptr32 __uptr src;
                u8 emit[0x2CC];
                Vec4 unk330[2];
                Vec4 unk350;
                Vec4 unk360[3];
                Vec4 unk390;
                u8 unk3A0[0x1E4];
                s32 flags;
                s32 mode;
                u8 unk58C[8];
                f32 scale;
                f32 hitScale;
                u8 unk59C[0x34];
                s32 count;
                u8 unk5D4[0xC];
                EftRushShotObj objs[7];
} EftRushShot;

extern EftTechEvt * __ptr32 __uptr gEftTechEvt;

void EftShotTech_UpdateAuraBall(EftKTask *task);
void EftShotTech_UpdateTargetBurst(EftKTask *task);
void EftShotTech_UpdateMuzzle(EftKTask *task);
void EftShotTech_StartCam(EftKTask *task);
void EftShotTech_MoveStraight(EftKTask *task, s32 toTarget);
void EftShotTech_MoveFromTarget(EftKTask *task, s32 wait);
void EftShotTech_MoveAimed(EftKTask *task);
void EftShotTech_UpdateConnected(EftKTask *task);
void EftShotTech_Init(EftKTask *task, EftKSrc *src);
void EftShotTech_Term(EftKTask *task);
void EftShotTech_Update(EftKTask *task);
void EftShotTech_PostUpdate(EftKTask *task);
void EftShotTech_Reset(EftKTask *task);
void EftShotTech_Draw(EftKTask *task);
void EftShotTechMgr_Init(EftKTask *task, EftKSrc *src);
void EftShotTechMgr_Term(EftKTask *task);
void EftShotTechMgr_Update(EftKTask *task);
void EftShotTechMgr_Reset(EftKTask *task);

s32 EftTechEvt_GetEvents(s32 objId);
void *EftTechEvt_Start(EftKSrc *src, s32 flagTime, s32 endTime);
void EftTechEvt_RequestStop(s32 objId);
void EftTechEvt_RequestRestart(s32 objId);
void EftTechEvt_RequestExpire(s32 objId);
void EftTechEvt_Init(EftKTask *task);
void EftTechEvt_Term(void);
void EftTechEvt_Update(void);
void EftTechEvtTask_Init(EftKTask *task, EftTechEvtArg *arg);
void EftTechEvtTask_Term(EftKTask *task);
s32 EftTechEvtTask_Update(EftKTask *task);
void EftTechEvtTask_Reset(EftKTask *task);
void EftTechEvtTask_Draw(EftKTask *task);
void EftTechEvtTask_UpdateNormal(EftKTask *task);
void EftTechEvtTask_UpdateRush(EftKTask *task);
s32 EftTechEvt_IsRushTech(EftKSrc *src);
u64 EftTechEvtTask_CollectEvents(EftTechEvtTask *w);
s32 EftTechEvt_IsInterrupted(s32 objId);
s32 EftTechEvt_IsInSkill(s32 objId);
s32 EftTechEvt_IsInTechnique(s32 objId);

void EftObjTech_AddHitRecord(EftKTask *task);
void EftObjTech_CreateModel(EftKTask *task);
void EftObjTech_SetModelPose(EftKTask *task, Vec4 *pos, Vec4 *angles);
void EftObjTech_DestroyModel(EftKTask *task);
void EftObjTech_InitRings(EftKTask *task, f32 roll, f32 step, f32 grow);
void EftObjTech_SetRingParams(EftKTask *task, f32 roll, f32 step, f32 grow);
void EftObjTech_PlaceRings(EftKTask *task, Vec4 *pos, Vec4 *angles, f32 width, f32 length);
void EftObjTech_DrawRings(EftKTask *task);
void EftObjTech_TermRings(EftKTask *task);
void EftObjTech_UpdateEmitters(s32 objId, EftKTask *task, EftKSet *set);
void EftObjTech_UpdateMotion(EftKTask *task);
void EftObjTech_UpdateModelVisible(EftKTask *task);
void EftObjTech_Init(EftKTask *task, EftKSrc *src);
void EftObjTech_Term(EftKTask *task);
void EftObjTech_Update(EftKTask *task);
void EftObjTech_PostUpdate(EftKTask *task);
void EftObjTech_Reset(EftKTask *task);
void EftObjTech_Draw(EftKTask *task);
void EftObjTechMgr_Init(EftKTask *task, EftKSrc *src);
void EftObjTechMgr_Term(EftKTask *task);
void EftObjTechMgr_Update(EftKTask *task);
void EftObjTechMgr_Reset(EftKTask *task);

void EftRushShot_AddHitRecord(EftKTask *task);
void EftRushShot_CreateModels(EftKTask *task);
void EftRushShot_UpdateModels(EftKTask *task);
# 5 "/src/src/battle/eft_k.c" 2
# 29 "/src/src/battle/eft_k.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_sinf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_AxisZToEuler(Vec4 *angles, Mtx44 *m);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, Vec4 *pos);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateZXY(Mtx44 *dst, Mtx44 *src, Vec4 *angles);
extern void Mtx_RotateXYZ(Mtx44 *dst, Mtx44 *src, Vec4 *angles);
extern void Mtx_ScaleDiagUniform(Mtx44 *dst, Mtx44 *src, f32 scale);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Clamp(Vec4 *dst, Vec4 *src, f32 a, f32 b);

extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *from, f32 len);





extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_GetCharCount(void);
extern s32 BtlScene_IsCharStopped(s32 objId);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
extern f32 BtlScene_GetCharScale(s32 chr);
extern void *BtlTask_CreateChildList(EftKTask *task, s32 count, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);

extern s32 BtlCharApi_GetAuraType(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsRushConnected(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern s32 BtlCharApi_IsInSkill(s32 objId);
extern s32 BtlCharApi_IsSkillApplied(s32 objId);
extern s32 BtlCharApi_TestAnimFlag10(s32 objId);
extern s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask);
extern void BtlCharApi_SetHeldFlagA7(s32 objId);

extern EftKTask *BtlTask_GetParent(EftKTask *task);
extern void BtlTask_SetDead(EftKTask *task);
extern void BtlTask_SetOwnerTag(EftKTask *task, s32 flags);
extern void EftTexSet_Keep32(void *tex, s32 a1, s32 a2);
extern void EftTexSet_Load32(void *tex, s32 *entry);
extern s32 EftShot_TestBits(s32 objId, s32 bits);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_Nop(s32 size);
extern void EftEmit_LoadSet(EftKSrc *src, void *set, s32 a2, s32 *pack, s32 t0, s32 t1);
extern void EftEmit_FreeSet(void *set);
extern void EftEmit_BeginFrame(void *set);
extern u8 EftEmit_GetHead21(void *set);
extern u8 EftEmit_GetHead26(void *set);
extern u8 EftEmit_GetHead22(void *set);
extern f32 EftEmit_GetHead28(void *set);
extern u8 EftEmit_GetEndFrames(void *set);
extern void EftEmit_InitState(void *set, void *emit);
extern void EftEmit_TermState(void *set, void *emit);
extern s32 EftEmit_GetFlagsFromReq(EftKSet *set, void *emit, s32 objId, s32 group, s32 part, s32 f1, s32 f8);
extern void EftEmit_SpawnOwn(EftKSet *set, void *emit, Vec4 *nodes, Vec4 *pos, void *work, s32 group, s32 part,
                          s32 res, f32 scale);
extern void EftEmit_MarkKind6(void *set, void *emit);
extern void EftEmit_KillAll(void *set, void *emit);
extern s32 EftEmit_UpdateAlive(void *set, void *emit);
extern void EftEmit_UpdateNodesReq(EftKSrc *src, Vec4 *nodes);
extern void EftEmit_UpdateTrailWidth(void *set, void *emit);
extern f32 EftEmit_GetTrailWidth(void *emit);
extern s32 EftEmit_HasWidth2(void *set);
extern void EftEmit_UpdateWidth2(void *set, void *emit);
extern f32 EftEmit_GetWidth2(void *emit);
extern void EftShotTech_InitModel(EftKTask *task);
extern void EftShotTech_SetModelPose(EftKTask *task, Vec4 *pos, Vec4 *angles);
extern void EftShotTech_FreeModel(EftKTask *task);
extern void EftShotTech_CalcDir(EftKTask *task, Vec4 *dir);
extern s32 EftShotTech_ReapShots(EftKTask *task);
extern s32 EftShotTech_UpdateShots(s32 objId, EftKTask *task);
extern void EftShotTech_UpdateParts(s32 objId, EftKTask *task, void *set);
extern void EftShotTech_Start(EftKTask *task, s32 evt);
extern void EftShotTech_UpdateFlash(EftKTask *task);
extern void EftShotTech_UpdateNodeFx(EftKTask *task);
extern void EftShotTech_UpdateBlur(EftKTask *task);
extern void EftShotTech_UpdateSubs(EftKTask *task);
extern EftKHitRec *EftHit_GetNew(void);
extern void EftHit_Add(EftKHitRec *rec);
extern void *EftHitArena_AllocSphere(void);
extern void *EftHitArena_AllocBox(void);
extern void EftHit_SetShapeSpheres(EftKHitRec *rec, void *a, void *b);
extern void EftHit_SetShapeBoxes(EftKHitRec *rec, void *a, void *b);
extern void EftCam_Start(EftKCamArg *arg);
extern void EftCam_Stop(void);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftAim_GetDir(Vec4 *dir, Vec4 *from, s32 objId);
extern void EftAim_GetDirKeep(EftKSrc *src, Vec4 *dir, Vec4 *from, s32 objId);
extern void EftAim_Home(Vec4 *out, Vec4 *from, Vec4 *dir, s32 objId, f32 speed, f32 homing);
extern void EftGlow_Request(s32 objId, s32 a1);
extern void EftStreak_Stop(void *sub);
extern void EftGndDust_SpawnLandingScaled(s32 objId, Vec4 *pos, Vec4 *dir, f32 a, f32 b);
extern void *EftOrbTail_Create(s32 objId, s32 auraType);
extern void EftOrbTail_Burst(void *fx);
extern void EftOrbTail_Kill(void *fx);

extern void EftOrbTail_SetPos(void *fx, Vec4 pos);




extern void EftMesh_Init(void *ring, s32 *model);
extern void EftMesh_SetTex(void *ring, void *tex);
extern void EftMesh_SetMtx(void *ring, Mtx44 *m);
extern void EftMesh_Copy(void *ring, void *proto);
extern void EftMesh_SetLayer(void *ring, s32 a1);
extern void EftMesh_SetTexBase(void *ring, s32 a1);
extern void EftMesh_SetOwner(void *ring, s32 objId, s32 a2);
extern void EftMesh_Draw(void *ring);
extern s32 EftObj_Create(void *arg, s32 *pack);
extern void EftObj_Destroy(s32 objId);
extern void EftObj_SetMtx(s32 objId, Mtx44 *m);
extern void EftObj_SetVisible(s32 objId, s32 on);
extern void EftObj_Nop(s32 objId, s32 a1);
extern void ColSphere_Set(void *sphere, Vec4 *pos, f32 radius);
extern void ColCapsule_Set(void *box, Vec4 *a, Vec4 *pos, f32 size);

extern const EftKVec D_002ECB60;
extern s32 gEftTechEvtTaskClass[6];




void EftShotTech_UpdateAuraBall(EftKTask *task) {
    Vec4 pos;
    Vec4 pos2;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    if (EftShot_TestBits(src->objId, 0x100) && w->auraFx == 0) {
        void * __ptr32 __uptr fx = ({ __auto_type __r2l1 = (BtlCharApi_GetAuraType(src->objId)); __auto_type __r2l2 = (src->objId); EftOrbTail_Create(__r2l2, __r2l1); });
        w->auraFx = fx;
        if (fx == 0) {
            goto end;
        }
        EftOrbTail_Burst(fx);
        EftGlow_Request(src->objId, 0);
    }
    if (w->auraFx != 0) {
        BtlCharApi_GetNodePos(src->objId, 10, &pos);
        BtlCharApi_GetNodePos(src->objId, 14, &pos2);
        Vec3_Add(&pos, &pos, &pos2);
        Vec3_Scale(&pos, &pos, 0x800000p-24f);
        EftOrbTail_SetPos(w->auraFx, *(Vec4 * __ptr32 __uptr )(&pos));
    }
end:
    if (EftShot_TestBits(src->objId, 0x200) && w->auraFx != 0) {
        EftOrbTail_Burst(w->auraFx);
        EftOrbTail_Kill(w->auraFx);
        w->auraFx = 0;
        EftGlow_Request(src->objId, 1);
    }
}


void EftShotTech_UpdateTargetBurst(EftKTask *task) {
    Vec4 pos;
    EftKVec dir;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    if ((src->def->flags & 0x400) && EftShot_TestBits(opp, 4)) {
        dir = D_002ECB60;
        BtlCharApi_GetNodePos(opp, 3, &pos);
        ({ __auto_type __r2l3 = (BtlCharApi_GetHeight(opp) * 0xf5c28fp-29f); __auto_type __r2l4 = (0x800000p-23f); __auto_type __r2l5 = ((Vec4 * __ptr32 __uptr )&dir); __auto_type __r2l6 = (&pos); __auto_type __r2l7 = (src->objId); EftGndDust_SpawnLandingScaled(__r2l7, __r2l6, __r2l5, __r2l4, __r2l3); });
    }
}


void EftShotTech_UpdateMuzzle(EftKTask *task) {
    Mtx44 m;
    Vec4 pos;
    Vec4 dir;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    if ((EftEmit_GetHead26(w->mgr) & 1) && EftShot_TestBits(src->objId, 0x20)) {
        BtlCharApi_GetNodeMtx(src->objId, 0x36, &m);
        Vec4_Set(&dir, -m.m[2][0], -m.m[2][1], -m.m[2][2], 0x800000p-23f);
        Vec3_Normalize(&dir, &dir);
        Vec4_Set(&pos, m.m[3][0], m.m[3][1], m.m[3][2], 0x800000p-23f);
        Vec4_Copy(&w->muzzleDir, &dir);
        Vec4_Copy(&w->muzzlePos, &pos);
    }
}




void EftShotTech_StartCam(EftKTask *task) {
    EftKCamArg copy;
    EftKCamArg arg;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    if (w->flags & 0x800) {
        arg.pack = w->camPack;
        arg.objId = src->objId;
        arg.id = src->def->id;
        copy = arg;
        EftCam_Start(&copy);
        w->flags |= 0x20;
    }
}



void EftShotTech_MoveStraight(EftKTask *task, s32 toTarget) {
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    Vec4 * __ptr32 __uptr pos = &w->pos;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    if (w->phase == 0) {
        BtlCharApi_GetNodePos(src->objId, w->node, &w->start);
        Vec4_Copy(&w->prev, pos);
        if (toTarget == 0) {
            Vec3_Add(pos, pos, &w->vel);
        } else {
            BtlCharApi_GetNodePos(opp, 3, pos);
        }
        if (EftShot_TestBits(opp, 0x40)) {
            w->phase = 1;
        }
    }
}



void EftShotTech_MoveFromTarget(EftKTask *task, s32 wait) {
    Vec4 d;
    Vec4 a;
    Vec4 b;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);
    f32 dist = EftEmit_GetHead28(w->mgr);

    switch (w->phase) {
    case 0: {
        Vec4 * __ptr32 __uptr pos;
        s32 go;

        BtlCharApi_GetNodePos(src->objId, w->node, &w->start);
        pos = &w->pos;
        go = 0;
        Vec4_Copy(&w->prev, pos);
        Vec3_Add(pos, pos, &w->vel);
        if (wait == 0 || EftShot_TestBits(src->objId, 0x10)) {
            go = 1;
        }
        if (go) {
            BtlCharApi_GetNodePos(opp, 0x11, &a);
            BtlCharApi_GetNodePos(src->objId, 0x11, &b);
            Vec3_Sub(&d, &b, &a);
            Vec3_Normalize(&d, &d);
            Vec3_Scale(&d, &d, dist);
            Vec3_Add(&a, &a, &d);
            Vec4_Copy(pos, &a);
            w->phase = 1;
        }
        break;
    }
    case 1:
        BtlCharApi_GetNodePos(opp, 0x11, &a);
        BtlCharApi_GetNodePos(src->objId, 0x11, &b);
        Vec3_Sub(&d, &b, &a);
        Vec3_Normalize(&d, &d);
        Vec3_Scale(&d, &d, dist);
        Vec3_Add(&a, &a, &d);
        Vec4_Copy(&w->pos, &a);
        if (EftShot_TestBits(src->objId, 0x20)) {
            w->flags |= 0x100;
        }
        if (w->flags & 0x100) {
            w->scale += 0xccccccp-28f;
            if (w->scale > 0x800000p-22f) {
                w->scale = 0x800000p-22f;
            }
        }
        if (EftShot_TestBits(opp, 0x40)) {
            w->phase = 2;
        }
        break;
    case 2:
        break;
    }
}



void EftShotTech_MoveAimed(EftKTask *task) {
    Vec4 d;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);
    f32 dist;

    if (w->phase == 0) {
        Vec4 * __ptr32 __uptr start;
        Vec4 * __ptr32 __uptr pos;

        if (EftShot_TestBits(src->objId, 0x10)) {
            w->flags |= 0x4000;
        }
        start = &w->start;
        pos = &w->pos;
        BtlCharApi_GetNodePos(src->objId, w->node, start);
        Vec4_Copy(&w->prev, pos);
        if (!(w->flags & 0x4000)) {
            BtlCharApi_GetNodePos(opp, 3, pos);
            Vec3_Sub(&d, pos, start);
            dist = Port_sqrtf(Vec3_Dot(&d, &d)) + 0xf00000p-19f;
            Vec3_Normalize(&d, &d);
            Vec3_ScaleAdd(pos, &d, start, dist);
        } else {
            dist = 0xf00000p-19f;
            BtlCharApi_GetNodePos(src->objId, 0x1F, pos);
            Vec3_Sub(&d, pos, start);
            if (src->def->id == 0x2B4) {
                dist = 0x8fffffp-19f;
            }
            Vec3_Normalize(&d, &d);
            Vec3_ScaleAdd(pos, &d, start, dist);
        }
        Vec4_Copy(&w->dir, &d);
    }
}



void EftShotTech_UpdateConnected(EftKTask *task) {
    Vec4 pos;
    Vec4 ang;
    Vec4 d;
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftShotTech * __ptr32 __uptr w = task->work;
    EftShotTechMgr * __ptr32 __uptr mgr = owner->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    EftShotTech_UpdateFlash(task);
    EftShotTech_UpdateNodeFx(task);
    EftShotTech_UpdateBlur(task);
    EftShotTech_UpdateSubs(task);
    EftShotTech_UpdateAuraBall(task);
    EftShotTech_UpdateTargetBurst(task);
    EftShotTech_UpdateMuzzle(task);
    if (mgr->modelPack != 0) {
        if (EftShot_TestBits(src->objId, 0x10)) {
            w->flags |= 0x100000;
        }
        if (EftShot_TestBits(src->objId, 0x20)) {
            w->flags &= ~0x100000;
        }
        if (w->flags & 0x100000) {
            BtlCharApi_GetNodePos(src->objId, 0x36, &pos);
            Vec3_Clamp(&d, &w->dir, (-0x800000p-23f), 0x800000p-23f);
            ang.x = Mathf_Asin(d.y);
            ang.y = Port_atan2f(d.x, d.z);
            ang.x = EftMath_WrapAngle(ang.x);
            ang.y = EftMath_WrapAngle(ang.y);
            ang.z = 0x0p0f;
            EftShotTech_SetModelPose(task, &pos, &ang);
        }
    }
}



void EftShotTech_Init(EftKTask *task, EftKSrc *src) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftShotTech * __ptr32 __uptr w = task->work;
    EftShotTechMgr * __ptr32 __uptr mgr = owner->work;
    EftKDef * __ptr32 __uptr def;
    s32 head;

    memset(w, 0, sizeof(EftShotTech));
    w->src = src;
    def = src->def;
    w->speed = def->shotSpeed;
    w->scale = def->scale;
    w->mgr = mgr;
    EftEmit_InitState(mgr, w->emit);
    head = EftEmit_GetHead26(w->mgr);
    if ((EftEmit_GetHead21(w->mgr) & 1) && EftEmit_GetHead22(w->mgr) == 2) {
        w->node = 0x15;
        w->flags |= 0x2000;
    }
    if (head & 0x20) {
        w->flags |= 0x20000;
    }
    if (src->slot >= 2) {
        s32 * __ptr32 __uptr pack = mgr->unk318[src->slot];
        if (pack != 0) {
            w->camPack = pack;
        }
    }
    if (mgr->modelPack != 0) {
        EftShotTech_InitModel(task);
    }
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));
}



void EftShotTech_Term(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    s32 i;

    if (((EftShotTechMgr * __ptr32 __uptr )owner->work)->modelPack != 0) {
        EftShotTech_FreeModel(task);
    }
    for (i = 0; i < 8; i++) {
        if (w->subs[i] != 0) {
            EftStreak_Stop(w->subs[i]);
        }
    }
    if (w->auraFx != 0) {
        EftOrbTail_Kill(w->auraFx);
        w->auraFx = 0;
        EftGlow_Request(src->objId, 2);
    }
    EftEmit_TermState(w->mgr, w->emit);
    EftShot_SetHeldFlagA8(src->objId);
}


void EftShotTech_Update(EftKTask *task) {
    Vec4 tmp;
    s32 advance = 0;
    s32 busy = 0;
    EftShotTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;
    s32 head;

    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    if (BtlCharApi_IsRushConnected(src->objId)) {
        w->flags |= 0x800;
    }
    if (!(w->flags & 0x20)) {
        EftShotTech_StartCam(task);
    }
    head = EftEmit_GetHead26(w->mgr);
    EftEmit_UpdateNodesReq(src, w->nodes);
    if (!(w->flags & 0x1000)) {
        if (EftShot_TestBits(src->objId, 2)) {
            EftShotTech_Start(task, 2);
            task->state = 0;
            w->flags |= 0x1000;
        } else if (EftShot_TestBits(src->objId, 4)) {
            EftShotTech_Start(task, 4);
            task->state = 2;
            w->flags |= 0x1000;
        } else if (head & 4) {
            if (EftShot_TestBits(src->objId, 0x10)) {
                EftShotTech_Start(task, 0x10);
                task->state = 2;
                w->flags |= 0x1000;
            }
        }
    }
    switch (task->state) {
    case 0:
        if (EftShot_TestBits(src->objId, 4)) {
            EftShotTech_Start(task, 4);
            task->state = 1;
        }
        break;
    case 1:
        advance = 1;
        break;
    case 2:
        if (src->def->flags & 0x10) {
            Vec4_Scale(&tmp, &w->dir, (-0x800000p-23f));
        }
        if (EftEmit_GetHead21(w->mgr) & 1) {
            s32 kind = EftEmit_GetHead22(w->mgr);
            u8 toTarget = (head & 2) > 0;
            u8 wait = (head & 8) > 0;

            switch (kind) {
            case 0:
                EftShotTech_MoveStraight(task, toTarget);
                break;
            case 1:
                EftShotTech_MoveFromTarget(task, wait);
                break;
            case 2:
                EftShotTech_MoveAimed(task);
                break;
            }
        }
        if (EftShot_TestBits(src->objId, 8)) {
            w->flags |= 9;
            task->state = 3;
        }
        break;
    case 3:
        advance = 1;
        break;
    }
    if (w->flags & 0x800) {
        if (head & 0x10) {
            BtlCharApi_GetNodePos(src->objId, 0x36, &w->pos);
        }
        if (head & 0x40) {
            EftShotTech_CalcDir(task, &w->dir);
        }
        if (w->flags & 0x800) {
            EftShotTech_UpdateConnected(task);
        }
    }
    {extern int Port_NativeTip(int,Vec4*,Vec4*,int);
     Port_NativeTip(src->objId,&w->pos,&w->start,EftShot_TestBits(src->objId,4));}
    if (w->flags & 0x20000) {
        busy = EftShotTech_UpdateShots(src->objId, task);
    }
    if (EftShot_TestBits(src->objId, 0x400)) {
        if (!(w->flags & 8)) {
            w->flags |= 4;
        }
        w->flags |= 1;
    }
    EftShotTech_UpdateParts(src->objId, task, w->mgr);
    if (advance) {
        task->state++;
    }
    if (!busy && (w->flags & 2)) {
        BtlTask_SetDead(task);
        return;
    }
    if (w->flags & 1) {
        if (w->flags & 0x20) {
            if (!(w->flags & 0x40)) {
                EftCam_Stop();
                w->flags |= 0x40;
            }
        }
        w->flags |= 2;
    }
}


void EftShotTech_PostUpdate(EftKTask *task) {
    EftShotTech * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsCharStopped(w->src->objId)) {
        EftEmit_UpdateAlive(w->mgr, w->emit);
        EftShotTech_ReapShots(task);
    }
}


void EftShotTech_Reset(EftKTask *task) {
    BtlTask_SetDead(task);
}


void EftShotTech_Draw(EftKTask *task) {
}



void EftShotTechMgr_Init(EftKTask *task, EftKSrc *src) {
    EftShotTechMgr * __ptr32 __uptr mgr = task->work;
    s32 i;

    EftShot_Nop(sizeof(EftShotTechMgr));
    memset(mgr, 0, sizeof(EftShotTechMgr));
    EftEmit_LoadSet(src, mgr, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, sizeof(EftShotTech));
    for (i = 0; i < 3; i++) {
        s32 * __ptr32 __uptr pack = BtlScene_GetCharPackEntry(src->chr, 8);
        if (pack[i + 2] != pack[i + 1]) {
            mgr->packs[i] = BtlScene_GetPackEntry(pack, i + 1);
        }
    }
    if (src->def->flags & 0x20000) {
        mgr->modelPack = BtlScene_GetPackEntry(src->pack, 1);
    }
}


void EftShotTechMgr_Term(EftKTask *task) {
    EftEmit_FreeSet(task->work);
}


void EftShotTechMgr_Update(EftKTask *task) {
    EftEmit_BeginFrame(task->work);
}


void EftShotTechMgr_Reset(EftKTask *task) {
}




s32 EftTechEvt_GetEvents(s32 objId) {
 extern int DF35age(int);int n35=DF35age(objId);
 if(n35>=0&&n35<155){
 if(n35==1)return 2;
 if(n35==6)return 4;
 if(n35==142)return 8;
 if(n35>=143)return 0x400;
 return 0;
 }
    EftTechEvt * __ptr32 __uptr evt = gEftTechEvt;
    EftTechEvtEntry * __ptr32 __uptr e;

    if (evt == 0) {
        return 0;
    }
    e = &evt->entries[objId];
    return e->events;
}


void *EftTechEvt_Start(EftKSrc *src, s32 flagTime, s32 endTime) {
    EftTechEvtArg arg;

    if (gEftTechEvt == 0) {
        return 0;
    }
    memset(&arg, 0, sizeof(arg));
    arg.src = src;
    arg.fireTimer = flagTime;
    arg.endTimer = endTime - 1;
    arg.endTime = endTime - 1;
    return BtlTaskList_AddTail(gEftTechEvt->list, gEftTechEvtTaskClass, &arg);
}


void EftTechEvt_RequestStop(s32 objId) {
    EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[objId];

    e->requests |= 2;
    if (e->events & 0x008) {
        e->events &= ~0x008;
    }
}


void EftTechEvt_RequestRestart(s32 objId) {
    EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[objId];

    if (!(e->events & 0x008)) {
        e->requests |= 4;
    }
}


void EftTechEvt_RequestExpire(s32 objId) {
    EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[objId];

    if (!(e->events & 0x008)) {
        e->requests |= 8;
    }
}


void EftTechEvt_Init(EftKTask *task) {
    s32 size;

    gEftTechEvt = ({ __auto_type __r2l8 = (sizeof(EftTechEvt)); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l9, __r2l8); });
    memset(gEftTechEvt, 0, sizeof(EftTechEvt));
    gEftTechEvt->count = BtlScene_GetCharCount();
    size = gEftTechEvt->count * sizeof(EftTechEvtEntry);
    gEftTechEvt->entries = ({ __auto_type __r2l10 = (size); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l11, __r2l10); });
    memset(gEftTechEvt->entries, 0, size);
    gEftTechEvt->list = BtlTask_CreateChildList(task, gEftTechEvt->count, sizeof(EftTechEvtTask));
}


void EftTechEvt_Term(void) {
    ({ __auto_type __r2l12 = (gEftTechEvt->entries); __auto_type __r2l13 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l13, __r2l12); });
    ({ __auto_type __r2l14 = (gEftTechEvt); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l15, __r2l14); });
    gEftTechEvt = 0;
}


void EftTechEvt_Update(void) {
    s32 i;

    for (i = 0; i < gEftTechEvt->count; i++) {
        EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[i];
        e->events = 0;
    }
}


void EftTechEvtTask_Init(EftKTask *task, EftTechEvtArg *arg) {
    EftTechEvtTask * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = arg->src;
    EftKDef * __ptr32 __uptr def = src->def;
    EftTechEvtEntry * __ptr32 __uptr e;
    s32 i;

    memset(w, 0, sizeof(EftTechEvtTask));
    w->arg = *arg;
    w->useFrames = 0;
    if (def->kind == 0) {
        for (i = 0; i < 6; i++) {
            if (def->frames[i] != -1) {
                w->useFrames = 1;
            }
        }
    }
    e = &gEftTechEvt->entries[src->objId];
    e->requests = 0;
}


void EftTechEvtTask_Term(EftKTask *task) {
}




s32 EftTechEvtTask_Update(EftKTask *task) {
    EftTechEvtTask * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->arg.src;

    w->flags &= ~0x10;
    if (!BtlScene_IsCharStopped(src->objId)) {
        if (EftTechEvt_IsRushTech(src)) {
            EftTechEvtTask_UpdateRush(task);
        } else {
            EftTechEvtTask_UpdateNormal(task);
        }
    }
}


void EftTechEvtTask_Reset(EftKTask *task) {
    BtlTask_SetDead(task);
}



void EftTechEvtTask_Draw(EftKTask *task) {
    EftTechEvtTask * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->arg.src;
    EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[src->objId];

    if (w->flags & 0x10) {
        return;
    }
    w->flags |= 0x10;
    if (EftTechEvt_IsRushTech(src)) {
        return;
    }
    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    if (e->requests & 2) {
        return;
    }
    if (e->requests & 4) {
        w->arg.endTimer = w->arg.endTime;
        e->requests &= ~4;
    }
    if (e->requests & 8) {
        w->arg.endTimer = 0;
        e->requests &= ~8;
    }
    if (w->flags & 2) {
        if (--w->arg.fireTimer <= 0) {
            BtlCharApi_SetHeldFlagA7(src->objId);
            w->flags &= ~2;
        }
    }
    if (w->flags & 4) {
        if (--w->arg.endTimer <= 0) {
            w->arg.endTimer = 0;
            w->flags &= ~4;
        }
    }
}



void EftTechEvtTask_UpdateNormal(EftKTask *task) {
    EftTechEvtTask * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->arg.src;
    EftTechEvtEntry * __ptr32 __uptr e = &gEftTechEvt->entries[src->objId];
    u64 ev = EftTechEvtTask_CollectEvents(w);

    w->frame++;
    if (ev & 0x200) {
        e->events |= 0x002;
        w->flags |= 2;
    }
    if (ev & 0x400) {
        e->events |= 0x004;
        if (src->def->kind != 0) {
            w->flags |= 4;
        } else {
            w->flags |= 0x20;
        }
    }
    if (ev & 0x800) {
        e->events |= 0x008;
        BtlTask_SetDead(task);
        return;
    }
    if (src->def->kind == 0) {
        if (EftTechEvt_IsInterrupted(src->objId)) {
            e->events |= 0x400;
            BtlTask_SetDead(task);
            return;
        }
        BtlCharApi_IsSkillApplied(src->objId);
        if (!EftTechEvt_IsInSkill(src->objId)) {
            if (w->flags & 0x20) {
                e->events |= 0x008;
            } else {
                e->events |= 0x400;
            }
            BtlTask_SetDead(task);
            return;
        }
    } else {
        if (!EftTechEvt_IsInTechnique(src->objId)) {
            e->events |= 0x400;
            BtlTask_SetDead(task);
            return;
        }
        if (EftTechEvt_IsInterrupted(src->objId)) {
            e->events |= 0x400;
            BtlTask_SetDead(task);
            return;
        }
    }
    if (ev & 0x1000) {
        e->events |= 0x010;
    }
    if (ev & 0x2000) {
        e->events |= 0x020;
    }
    if (ev & 0x4000) {
        e->events |= 0x040;
    }
    if (ev & 0x200000) {
        e->events |= 0x080;
    }
    if (ev & 0x400000) {
        e->events |= 0x100;
    }
    if (ev & 0x800000) {
        e->events |= 0x200;
    }
    if (w->arg.endTimer <= 0) {
        e->events |= 0x008;
    }
}



void EftTechEvtTask_UpdateRush(EftKTask *task) {
    EftTechEvtTask * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->arg.src;
    EftTechEvtEntry * __ptr32 __uptr e;
    s32 i;

    if (BtlCharApi_IsRushConnected(src->objId)) {
        w->flags |= 8;
    }
    if (w->flags & 8) {
        w->frame++;
    }
    if (!BtlCharApi_IsInTechnique(src->objId)) {
        e = &gEftTechEvt->entries[src->objId];
        e->events |= 0x400;
        BtlTask_SetDead(task);
        return;
    }
    if ((w->flags & 8) && !BtlCharApi_IsInRushSequence(src->objId)) {
        e = &gEftTechEvt->entries[src->objId];
        e->events |= 0x400;
        BtlTask_SetDead(task);
        return;
    }
    if (BtlCharApi_ObjTestAttr(src->objId, 0x800)) {
        e = &gEftTechEvt->entries[src->objId];
        e->events |= 0x008;
        BtlTask_SetDead(task);
        return;
    }
    for (i = 0; i < gEftTechEvt->count; i++) {
        e = &gEftTechEvt->entries[i];
        if (BtlCharApi_ObjTestAttr(i, 0x200)) {
            e->events |= 0x002;
            w->flags |= 2;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x400)) {
            e->events |= 0x004;
            w->flags |= 4;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x1000)) {
            e->events |= 0x010;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x2000)) {
            e->events |= 0x020;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x4000)) {
            e->events |= 0x040;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x200000)) {
            e->events |= 0x080;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x400000)) {
            e->events |= 0x100;
        }
        if (BtlCharApi_ObjTestAttr(i, 0x800000)) {
            e->events |= 0x200;
        }
    }
}


s32 EftTechEvt_IsRushTech(EftKSrc *src) {
    EftKDef * __ptr32 __uptr def = src->def;

    if (def != 0) {
        if (def->kind != 0) {
            if (def->sub == 5) {
                return 1;
            }
            if (BtlCharApi_IsInRushSequence(src->chr)) {
                return 1;
            }
        }
    }
    return 0;
}


u64 EftTechEvtTask_CollectEvents(EftTechEvtTask *w) {
    u64 ev = 0;
    EftKSrc * __ptr32 __uptr src = w->arg.src;
    EftKDef * __ptr32 __uptr def = src->def;
    s32 frame;

    if (w->useFrames == 0) {
        if (BtlCharApi_ObjTestAttr(src->objId, 0x200)) {
            ev |= 0x200;
        }
        if (BtlCharApi_ObjTestAttr(src->objId, 0x400)) {
            ev |= 0x400;
        }
        if (BtlCharApi_ObjTestAttr(src->objId, 0x800)) {
            ev |= 0x800;
        }
        if (BtlCharApi_ObjTestAttr(src->objId, 0x1000)) {
            ev |= 0x1000;
        }
        if (BtlCharApi_ObjTestAttr(src->objId, 0x2000)) {
            ev |= 0x2000;
        }
        if (BtlCharApi_ObjTestAttr(src->objId, 0x4000)) {
            ev |= 0x4000;
        }
    } else {
        frame = w->frame;
        if (frame == def->frames[0]) {
            ev |= 0x200;
        }
        if (frame == def->frames[1]) {
            ev |= 0x400;
        }
        if (frame == def->frames[2]) {
            ev |= 0x800;
        }
        if (frame == def->frames[3]) {
            ev |= 0x1000;
        }
        if (frame == def->frames[4]) {
            ev |= 0x2000;
        }
        if (frame == def->frames[5]) {
            ev |= 0x4000;
        }
    }
    if (BtlCharApi_ObjTestAttr(src->objId, 0x200000)) {
        ev |= 0x200000;
    }
    if (BtlCharApi_ObjTestAttr(src->objId, 0x400000)) {
        ev |= 0x400000;
    }
    if (BtlCharApi_ObjTestAttr(src->objId, 0x800000)) {
        ev |= 0x800000;
    }
    return ev;
}


s32 EftTechEvt_IsInterrupted(s32 objId) {
    return BtlCharApi_TestAnimFlag10(objId);
}


s32 EftTechEvt_IsInSkill(s32 objId) {
    return BtlCharApi_IsInSkill(objId);
}


s32 EftTechEvt_IsInTechnique(s32 objId) {
    return BtlCharApi_IsInTechnique(objId);
}





void EftObjTech_AddHitRecord(EftKTask *task) {
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 size = w->hitScale * EftEmit_GetTrailWidth(w->emit);
    EftKShape * __ptr32 __uptr shape = &w->body;

    if (!(w->flags & 0x800)) {
        if (w->mode == 0) {
            rec->flags |= 0x800;
        }
    } else {
        rec->flags |= 0x10;
        shape = &w->held;
    }
    rec->shape = *shape;
    rec->task = task;
    rec->src = w->src;
    switch (w->src->def->shape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->unk3C0, (Vec4 * __ptr32 __uptr )&shape->pos, size);
        ColCapsule_Set(b, &w->unk3C0, (Vec4 * __ptr32 __uptr )&shape->prev, size);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, (Vec4 * __ptr32 __uptr )&shape->pos, size);
        ColSphere_Set(b, (Vec4 * __ptr32 __uptr )&shape->prev, size);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftObjTech_CreateModel(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKModel * __ptr32 __uptr model = &w->model;

    model->pack = ((EftObjTechMgr * __ptr32 __uptr )owner->work)->modelPack;
    model->objId = EftObj_Create(model->arg, model->pack);
    model->unk36 = -1;
    EftObj_SetVisible(model->objId, 0);
    EftObj_Nop(model->objId, 0);
}


void EftObjTech_SetModelPose(EftKTask *task, Vec4 *pos, Vec4 *angles) {
    Mtx44 m;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKModel * __ptr32 __uptr model;

    Mtx_StoreIdentity(&m);
    Mtx_ScaleDiagUniform(&m, &m, w->scale);
    model = &w->model;
    Mtx_RotateZXY(&m, &m, angles);
    Mtx_Translate(&m, &m, pos);
    EftObj_SetMtx(model->objId, &m);
}


void EftObjTech_DestroyModel(EftKTask *task) {
    EftObj_Destroy(((EftObjTech * __ptr32 __uptr )task->work)->model.objId);
}



void EftObjTech_InitRings(EftKTask *task, f32 roll, f32 step, f32 grow) {
    s32 i;
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftObjTechMgr * __ptr32 __uptr mgr = owner->work;
    EftKRings * __ptr32 __uptr rings = &w->rings;
    EftKSrc * __ptr32 __uptr src = w->src;
    f32 offset = 0x0p0f;
    f32 scale = 0x800000p-23f;

    for (i = 0; i < rings->count; i++) {
        EftMesh_Copy(rings->ring[i], mgr->ringProto);
        EftMesh_SetTex(rings->ring[i], mgr->ringTexSet);
        EftMesh_SetLayer(rings->ring[i], 1);
        EftMesh_SetTexBase(rings->ring[i], 0);
        EftMesh_SetOwner(rings->ring[i], src->objId, 1);
        rings->roll[i] = roll;
        rings->offset[i] = offset;
        offset += step;
        rings->scale[i] = scale;
        scale += grow;
    }
}


void EftObjTech_SetRingParams(EftKTask *task, f32 roll, f32 step, f32 grow) {
    s32 i;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKRings * __ptr32 __uptr rings = &w->rings;
    f32 offset = 0x0p0f;
    f32 scale = 0x800000p-23f;

    for (i = 0; i < rings->count; i++) {
        rings->roll[i] = roll;
        rings->offset[i] = offset;
        offset += step;
        rings->scale[i] = scale;
        scale += grow;
    }
}



void EftObjTech_PlaceRings(EftKTask *task, Vec4 *pos, Vec4 *angles, f32 width, f32 length) {
    Mtx44 m;
    Vec4 p;
    s32 i;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKRings * __ptr32 __uptr rings = &w->rings;

    for (i = 0; i < rings->count; i++) {
        Mtx_StoreIdentity(&m);
        m.m[0][0] *= width * rings->scale[i];
        m.m[1][1] *= length;
        m.m[2][2] *= width * rings->scale[i];
        angles->x = rings->roll[i];
        angles->x = EftMath_WrapAngle(angles->x);
        Mtx_RotateZXY(&m, &m, angles);
        Vec3_Scale(&p, &w->dir, rings->offset[i]);
        Vec3_Add(&p, &p, pos);
        p.w = 0x800000p-23f;
        Mtx_Translate(&m, &m, &p);
        EftMesh_SetMtx(rings->ring[i], &m);
    }
}


void EftObjTech_DrawRings(EftKTask *task) {
    s32 i;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKRings * __ptr32 __uptr rings = &w->rings;

    for (i = 0; i < rings->count; i++) {
        EftMesh_Draw(rings->ring[i]);
    }
}


void EftObjTech_TermRings(EftKTask *task) {
}






void EftObjTech_UpdateEmitters(s32 objId, EftKTask *task, EftKSet *set) {
    EftObjTech * __ptr32 __uptr w = task->work;
    Vec4 pos;
    s32 endOnTarget = 0;
    s32 onTarget = 0;
    s32 end;
    s32 fast;
    s32 g;
    s32 i;

    Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&w->body.pos);
    fast = w->flags & 8;
    if (!(w->flags & 0x400)) {
        end = w->flags & 1;
    } else if (!(w->flags & 0x800)) {
        end = w->flags & 1;
        w->flags |= 0x800;
    } else {
        Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&w->held.pos);
        end = w->flags & 2;
        onTarget = 1;
        endOnTarget = end;
    }
    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = set->grp[g].info;

            for (i = 0; i < info[1]; i++) {
                s32 idx = set->grp[g].base + i;
                s32 res;

                if (onTarget) {
                    end = endOnTarget;
                    if (set->parts[idx].unk9 == 0 && set->parts[idx].unk18 > 0x0p0f) {
                        end = 0;
                        fast = 0;
                    }
                }
                res = EftEmit_GetFlagsFromReq(set, w->emit, objId, g, i, end, fast);
                if (res != 0) {
                    EftEmit_SpawnOwn(set, w->emit, w->nodes, &pos, w, g, i, res, w->scale);
                }
            }
        }
    }
}


void EftObjTech_UpdateMotion(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftObjTechMgr * __ptr32 __uptr mgr = owner->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    switch (w->mode) {
    case 0: {
        Vec4 * __ptr32 __uptr pos;
        s32 taskFlags;

        if (EftShot_TestBits(src->objId, 0x10)) {
            Vec4 * __ptr32 __uptr start = (Vec4 * __ptr32 __uptr )&w->held.unk0;

            BtlCharApi_GetNodePos(src->objId, w->node, start);
            pos = (Vec4 * __ptr32 __uptr )&w->held.pos;
            Vec4_Copy(pos, start);
            EftAim_GetDir(&w->dir, pos, src->objId);
            Vec3_Scale((Vec4 * __ptr32 __uptr )&w->held.vel, &w->dir, w->speed);
            w->flags |= 0x1000;
        } else {
            pos = (Vec4 * __ptr32 __uptr )&w->held.pos;
        }
        if (EftShot_TestBits(src->objId, 0x20)) {
            w->speed = src->def->speed;
            EftAim_GetDir(&w->dir, pos, src->objId);
            Vec3_Scale((Vec4 * __ptr32 __uptr )&w->held.vel, &w->dir, w->speed);
            w->flags |= 0x20;
            taskFlags = task->flags;
            taskFlags &= ~1;
            taskFlags &= ~4;
            taskFlags &= ~0x200;
            task->flags = taskFlags;
            w->flags |= 0x2000;
        }
        Vec4_Copy((Vec4 * __ptr32 __uptr )&w->held.prev, pos);
        if (w->flags & 0x2000) {
            Vec3_Add(pos, pos, (Vec4 * __ptr32 __uptr )&w->held.vel);
        } else if (w->flags & 0x1000) {
            BtlCharApi_GetNodePos(src->objId, w->node, pos);
        }
        if (mgr->modelPack != 0 && (w->flags & 0x1000)) {
            Vec4 ang;
            Vec4 d;

            Vec3_Clamp(&d, &w->dir, (-0x800000p-23f), 0x800000p-23f);
            ang.x = Mathf_Asin(d.y);
            ang.y = Port_atan2f(d.x, d.z) + 0xc90fdap-22f;
            ang.x = EftMath_WrapAngle(ang.x);
            ang.y = EftMath_WrapAngle(ang.y);
            ang.z = 0x0p0f;
            EftObjTech_SetModelPose(task, pos, &ang);
        }
        break;
    }
    case 1:
        if (w->flags & 0x400) {
            ({ __auto_type __r2l16 = ((Vec4 * __ptr32 __uptr )&w->held.pos); __auto_type __r2l17 = (BtlCharApi_GetOpponentObjId(src->objId)); BtlCharApi_GetNodePos(__r2l17, 3, __r2l16); });
        }
        break;
    case 2:
        if (EftShot_TestBits(src->objId, 4)) {
            w->flags |= 0x4000;
        }
        if (w->flags & 0x4000) {
            s32 id = src->objId;

            if (!(w->flags & 0x400)) {
                BtlCharApi_GetNodePos(id, 0x1F, (Vec4 * __ptr32 __uptr )&w->body.pos);
            } else {
                id = BtlCharApi_GetOpponentObjId(id);
                BtlCharApi_GetNodePos(id, 0x1F, (Vec4 * __ptr32 __uptr )&w->held.pos);
            }
            if (mgr->modelPack != 0) {
                Vec4 ang;
                Vec4 x;
                Mtx44 m;
                Vec4 a;
                Vec4 b;
                Vec4 y;
                Vec4 z;

                BtlCharApi_GetNodePos(id, 0x15, &a);
                BtlCharApi_GetNodePos(id, 0x19, &b);
                Vec3_Sub(&z, &b, &a);
                Vec3_Normalize(&z, &z);
                BtlCharApi_GetNodePos(id, 0x1F, &b);
                Vec3_Sub(&x, &b, &a);
                Vec3_Normalize(&x, &x);
                Vec3_Cross(&y, &z, &x);
                Vec3_Cross(&y, &z, &y);
                Vec3_Normalize(&y, &y);
                Vec3_Copy((Vec4 * __ptr32 __uptr )m.m[0], &x);
                Vec3_Copy((Vec4 * __ptr32 __uptr )m.m[1], &y);
                Vec3_Copy((Vec4 * __ptr32 __uptr )m.m[2], &z);
                Mtx_AxisZToEuler(&ang, &m);
                BtlCharApi_GetNodePos(id, 0x1F, &a);
                EftObjTech_SetModelPose(task, &a, &ang);
            }
        }
        break;
    case 3:
        if (w->flags & 0x400) {
            ({ __auto_type __r2l18 = ((Vec4 * __ptr32 __uptr )&w->held.pos); __auto_type __r2l19 = (BtlCharApi_GetOpponentObjId(src->objId)); BtlCharApi_GetNodePos(__r2l19, 0x11, __r2l18); });
            Vec4_Set(&w->dir, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
            if (!(w->flags & 0x800)) {
                if (src->def->flags & 0x40000) {
                    f32 step = 0x0p0f;

                    if (src->def->id == 0x168) {
                        step = BtlScene_GetCharScale(BtlCharApi_GetOpponentObjId(src->objId)) * (-0x800000p-21f);
                    }
                    EftObjTech_SetRingParams(task, 0x0p0f, step, 0x0p0f);
                }
            }
        }
        if (EftShot_TestBits(src->objId, 2)) {
            if (w->flags & 0x8000) {
                w->flags |= 0x4000;
            }
        }
        if (EftShot_TestBits(src->objId, 4)) {
            w->flags |= 0x14000;
        }
        if (EftShot_TestBits(src->objId, 0x10)) {
            w->flags |= 0x20000;
        }
        EftShot_TestBits(src->objId, 0x20);
        if ((src->def->flags & 0x40000) && (w->flags & 0x4000)) {
            Vec4 pos;
            Vec4 ang;
            Vec4 d;
            f32 width;
            f32 length;

            memset(&pos, 0, sizeof(pos));
            memset(&ang, 0, sizeof(ang));
            memset(&d, 0, sizeof(d));
            length = w->scale + w->scale;
            width = w->scale * 0xc00000p-23f;
            if (w->flags & 0x400) {
                s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

                if (!(w->flags & 0x20000)) {
                    width *= BtlScene_GetCharScale(opp) * 0xccccccp-24f;
                    length *= BtlScene_GetCharScale(opp) * 0xccccccp-24f;
                } else {
                    width *= BtlScene_GetCharScale(opp) * 0x800000p-24f;
                    length *= BtlScene_GetCharScale(opp) * 0x800000p-24f;
                }
                Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&w->held.pos);
            } else {
                Vec3_Clamp(&d, &w->dir, (-0x800000p-23f), 0x800000p-23f);
                ang.x = Mathf_Asin(-d.y);
                ang.y = Port_atan2f(d.x, d.z);
                ang.x = EftMath_WrapAngle(ang.x);
                ang.y = EftMath_WrapAngle(ang.y);
                ang.z = 0x0p0f;
                if (!(w->flags & 0x10000)) {
                    ang.x = 0x0p0f;
                    Vec4_Copy(&pos, &w->unk380);
                } else {
                    width += width;
                    length += length;
                    Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&w->body.pos);
                }
            }
            EftObjTech_PlaceRings(task, &pos, &ang, width, length);
        }
        break;
    }
}


void EftObjTech_UpdateModelVisible(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftObjTechMgr * __ptr32 __uptr mgr = owner->work;
    s32 show = 0;
    EftKModel * __ptr32 __uptr model = &w->model;
    EftKSrc * __ptr32 __uptr src = w->src;

    switch (w->mode) {
    case 0:
        if (mgr->modelPack != 0) {
            if (w->flags & 0x1000) {
                show = 1;
            }
        }
        break;
    case 1:
        break;
    case 2:
        if (w->flags & 0x4000) {
            show = mgr->modelPack != 0;
        }
        break;
    }
    if (show) {
        if (!BtlScene_IsEffectHidden(src->objId, 1)) {
            EftObj_SetVisible(model->objId, 1);
        } else {
            EftObj_SetVisible(model->objId, 0);
        }
    }
}



void EftObjTech_Init(EftKTask *task, EftKSrc *src) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftObjTechMgr * __ptr32 __uptr mgr = owner->work;
    void * __ptr32 __uptr emit;
    EftKDef * __ptr32 __uptr def;

    memset(w, 0, sizeof(EftObjTech));
    emit = w->emit;
    w->src = src;
    def = src->def;
    w->speed = def->speed;
    w->unk5C0 = def->scale;
    w->scale = def->scale;
    w->hitScale = w->unk5C0;
    w->mgr = mgr;
    EftEmit_InitState(mgr, emit);
    if (EftEmit_HasWidth2(w->mgr)) {
        w->speed = EftEmit_GetWidth2(emit) * def->scale;
        w->flags |= 0x200;
    }
    w->life = EftEmit_GetEndFrames(w->mgr);
    if (def->id == 0x282) {
        w->mode = 0;
    } else if (def->id == 0x2A8) {
        w->mode = 1;
    } else if (def->id == 0x162) {
        w->mode = 2;
    } else if (def->id == 0x1F3) {
        w->mode = 0;
    } else if (def->id == 0x167) {
        w->mode = 3;
        w->rings.count = 1;
        w->flags |= 0x8000;
    } else if (def->id == 0x168) {
        w->mode = 3;
        w->rings.count = 3;
    }
    if (mgr->modelPack != 0) {
        EftObjTech_CreateModel(task);
    }
    if (src->def->flags & 0x40000) {
        f32 roll = 0x0p0f;
        f32 step = 0x0p0f;
        f32 grow = 0x0p0f;

        if (def->id == 0x168) {
            roll = (-0xc90fdap-23f);
            step = (-0xa00000p-19f);
            grow = 0x999999p-25f;
        }
        EftObjTech_InitRings(task, roll, step, grow);
    }
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));
}


void EftObjTech_Term(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    if (((EftObjTechMgr * __ptr32 __uptr )owner->work)->modelPack != 0) {
        EftObjTech_DestroyModel(task);
    }
    if (src->def->flags & 0x40000) {
        EftObjTech_TermRings(task);
    }
    EftEmit_TermState(w->mgr, w->emit);
    if (src->def->kind != 0) {
        EftShot_SetHeldFlagA8(src->objId);
    }
}



void EftObjTech_Update(EftKTask *task) {
    s32 advance = 0;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    EftEmit_UpdateNodesReq(src, w->nodes);
    if (!(w->flags & 0x80)) {
        if (EftShot_TestBits(src->objId, 2)) {
            EftAim_GetDir(&w->dir, &w->unk380, src->objId);
            task->state = 0;
            w->flags |= 0x80;
        } else if (EftShot_TestBits(src->objId, 4)) {
            task->state = 0;
            w->flags |= 0x80;
        }
        if (!(w->flags & 0x80)) {
            goto skip;
        }
    }
    switch (task->state) {
    case 0:
        if (EftShot_TestBits(src->objId, 4)) {
            w->flags |= 0x20;
            Vec4_Copy((Vec4 * __ptr32 __uptr )&w->body.unk0, &w->unk3C0);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&w->body.pos, (Vec4 * __ptr32 __uptr )&w->body.unk0);
            BtlCharApi_GetNodePos(src->objId, 0x11, (Vec4 * __ptr32 __uptr )&w->body.prev);
            EftAim_GetDirKeep(src, &w->dir, (Vec4 * __ptr32 __uptr )&w->body.pos, src->objId);
            Vec3_Scale((Vec4 * __ptr32 __uptr )&w->body.vel, &w->dir, w->speed);
            task->state = 1;
        }
        break;
    case 1:
        advance = 1;
        break;
    case 2:
        if (!(w->flags & 0x400)) {
            if (!(w->flags & 0x40)) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&w->body.prev, (Vec4 * __ptr32 __uptr )&w->body.pos);
            }
            if (!(w->src->def->flags & 2)) {
                if (!(w->flags & 0x40)) {
                    if (0x0p0f < src->def->homing) {
                        EftAim_Home(&w->dir, (Vec4 * __ptr32 __uptr )&w->body.pos, &w->dir, src->objId, w->speed,
                                      src->def->homing);
                        Vec3_Scale((Vec4 * __ptr32 __uptr )&w->body.vel, &w->dir, w->speed);
                    }
                    Vec3_Add((Vec4 * __ptr32 __uptr )&w->body.pos, (Vec4 * __ptr32 __uptr )&w->body.pos, (Vec4 * __ptr32 __uptr )&w->body.vel);
                } else {
                    Vec3_Copy((Vec4 * __ptr32 __uptr )&w->body.pos, &task->pos);
                }
            }
        }
        if (EftShot_TestBits(src->objId, 8)) {
            w->flags |= 0x13;
            task->state = 3;
        }
        break;
    case 3:
        advance = 1;
        break;
    }
skip:
    EftObjTech_UpdateMotion(task);
    if (EftShot_TestBits(src->objId, 0x400)) {
        if (!(w->flags & 0x10)) {
            w->flags |= 8;
        }
        w->flags |= 2;
    }
    EftObjTech_UpdateEmitters(src->objId, task, &w->mgr->set);
    if (w->flags & 0x20) {
        if (w->flags & 0x200) {
            EftEmit_UpdateWidth2(w->mgr, w->emit);
            w->speed = EftEmit_GetWidth2(w->emit) * src->def->scale;
            Vec3_Scale((Vec4 * __ptr32 __uptr )&w->body.vel, &w->dir, w->speed);
        }
    }
    if (advance) {
        task->state++;
    }
    if (w->flags & 1) {
        w->timer += 0x800000p-23f;
    }
    if (w->flags & 4) {
        BtlTask_SetDead(task);
    } else if (w->flags & 2) {
        if (w->flags & 8) {
            w->flags |= 4;
        } else if (w->timer >= w->life) {
            w->flags |= 4;
        }
    } else if (src->def->flags & 1) {
        if (!(w->flags & 0x20)) {
            return;
        }
        EftEmit_UpdateTrailWidth(w->mgr, w->emit);
        EftObjTech_AddHitRecord(task);
    }
}



void EftObjTech_PostUpdate(EftKTask *task) {
    Vec4 d;
    EftObjTech * __ptr32 __uptr w = task->work;
    EftKSrc * __ptr32 __uptr src = w->src;

    EftObjTech_UpdateModelVisible(task);
    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->mgr, w->emit);
    if (task->hit & 1) {
        Vec3_Sub(&d, &task->pos, (Vec4 * __ptr32 __uptr )&w->body.pos);
        Vec3_Copy((Vec4 * __ptr32 __uptr )&w->body.pos, &task->pos);
        Vec3_Add((Vec4 * __ptr32 __uptr )&w->body.prev, (Vec4 * __ptr32 __uptr )&w->body.prev, &d);
        w->flags |= 0x40;
    }
    if (task->flags & 1) {
        if (!(task->flags & 2)) {
            EftTechEvt_RequestStop(src->objId);
            w->flags = (w->flags & ~0x20) | 0x400;
            EftEmit_MarkKind6(w->mgr, w->emit);
        } else {
            w->flags = (w->flags | 2) & ~0x20;
        }
    } else if (task->flags & 2) {
        w->flags = (w->flags | 2) & ~0x20;
    } else if (task->flags & 4) {
        w->flags = (w->flags | 2) & ~0x20;
    }
    if (task->hit & 4) {
        w->flags = (w->flags | 1) & ~0x20;
    }
}


void EftObjTech_Reset(EftKTask *task) {
    EftObjTech * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x100)) {
        w->flags |= 0x100;
        EftEmit_KillAll(w->mgr, w->emit);
    }
    BtlTask_SetDead(task);
}


void EftObjTech_Draw(EftKTask *task) {
    EftObjTech * __ptr32 __uptr w = task->work;

    if ((w->src->def->flags & 0x40000) && (w->flags & 0x4000)) {
        EftObjTech_DrawRings(task);
    }
}


void EftObjTechMgr_Init(EftKTask *task, EftKSrc *src) {
    EftObjTechMgr * __ptr32 __uptr mgr = task->work;

    EftShot_Nop(sizeof(EftObjTechMgr));
    memset(mgr, 0, sizeof(EftObjTechMgr));
    EftEmit_LoadSet(src, mgr, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, sizeof(EftObjTech));
    if (src->def->flags & 0x20000) {
        mgr->modelPack = BtlScene_GetPackEntry(src->pack, 1);
    }



    if (((volatile EftKSrc * __ptr32 __uptr )src)->def->flags & 0x40000) {
        s32 * __ptr32 __uptr pack = BtlScene_GetPackEntry(src->pack, 1);

        mgr->ringModel = BtlScene_GetPackEntry(pack, 1);
        mgr->ringTex = BtlScene_GetPackEntry(pack, 2);
        EftMesh_Init(mgr->ringProto, mgr->ringModel);
        EftTexSet_Load32(mgr->ringTexSet, mgr->ringTex);
    }
}


void EftObjTechMgr_Term(EftKTask *task) {
    EftEmit_FreeSet(task->work);
}


void EftObjTechMgr_Update(EftKTask *task) {
    EftObjTechMgr * __ptr32 __uptr mgr = task->work;

    EftEmit_BeginFrame(mgr);
    if (task->unk24[1] != 0 && mgr->ringTex != 0) {
        EftTexSet_Keep32(mgr->ringTexSet, 1, 0);
    }
}


void EftObjTechMgr_Reset(EftKTask *task) {
}




void EftRushShot_AddHitRecord(EftKTask *task) {
    EftRushShot * __ptr32 __uptr w = task->work;
    EftKHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 size = w->hitScale * EftEmit_GetTrailWidth(w->emit);
    EftKShape * __ptr32 __uptr shape = &w->body;

    rec->shape = *shape;
    rec->task = task;
    rec->src = w->src;
    switch (w->src->def->shape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->unk390, (Vec4 * __ptr32 __uptr )&w->body.pos, size);
        ColCapsule_Set(b, &w->unk390, (Vec4 * __ptr32 __uptr )&w->body.prev, size);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, (Vec4 * __ptr32 __uptr )&w->body.pos, size);
        ColSphere_Set(b, (Vec4 * __ptr32 __uptr )&w->body.prev, size);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftRushShot_CreateModels(EftKTask *task) {
    EftKTask * __ptr32 __uptr owner = BtlTask_GetParent(task);
    s32 i;
    EftRushShot * __ptr32 __uptr w = task->work;
    EftRushShotMgr * __ptr32 __uptr mgr = owner->work;

    for (i = 0; i < w->count; i++) {
        EftKModel * __ptr32 __uptr model = &w->objs[i].model;

        model->pack = mgr->modelPack;
        model->objId = EftObj_Create(model->arg, model->pack);
        model->unk36 = -1;
        EftObj_SetVisible(model->objId, 0);
        EftObj_Nop(model->objId, 0);
    }
}




void EftRushShot_UpdateModels(EftKTask *task) {
    Mtx44 base;
    Mtx44 m;
    Vec4 d;
    Vec4 p;
    Vec4 off;
    Mtx44 rot;
    s32 i;
    EftRushShot * __ptr32 __uptr w = task->work;

    Mtx_StoreIdentity(&base);
    for (i = 0; i < w->count; i++) {
        EftRushShotObj * __ptr32 __uptr o = &w->objs[i];

        if (w->mode == 1) {
            if (!(w->flags & 0x40000)) {
                if (!(o->model.flags & 1)) {
                    f32 ang = (f32)i / (f32)w->count * 0xc90fdap-21f;

                    if (ang > 0xc90fdap-22f) {
                        ang -= 0xc90fdap-21f;
                    }
                    Mtx_StoreIdentity(&rot);
                    Mtx_RotateY(&rot, &rot, ang);
                    Vec4_Copy(&o->center, &w->unk350);
                    ({ __auto_type __r2l20 = (0x800000p-23f); __auto_type __r2l21 = ((Port_Rand() / 0xffffffp7f * 0x800000p-21f + 0xc00000p-21f) * w->scale); __auto_type __r2l22 = ((Port_Rand() / 0xffffffp7f * 0x800000p-20f + 0xc00000p-22f) * w->scale); __auto_type __r2l23 = (0x0p0f); __auto_type __r2l24 = (&o->offset); Vec4_Set(__r2l24, __r2l23, __r2l22, __r2l21, __r2l20); });
                    Mtx_MulVec4(&o->offset, &rot, &o->offset);
                    Vec4_Set(&o->drift, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
                    o->rot.x = Port_Rand() / 0xffffffp7f * 0xc90fdap-22f;
                    o->rot.y = Port_Rand() / 0xffffffp7f * 0xc90fdap-22f;
                    o->rot.z = 0x0p0f;
                    o->rotSpeed.x = (Port_Rand() / 0xffffffp7f - Port_Rand() / 0xffffffp7f) * 0xa3d70ap-27f * 0xc90fdap-22f;
                    o->rotSpeed.y = (Port_Rand() / 0xffffffp7f - Port_Rand() / 0xffffffp7f) * 0xa3d70ap-27f * 0xc90fdap-22f;
                    o->rotSpeed.z = 0x0p0f;
                    if ((i & 3) == 0) {
                        o->unk3C = 0x0p0f;
                    } else {
                        o->unk3C = Port_Rand() / 0xffffffp7f * 0x800000p-21f;
                    }
                    if ((i & 3) == 0) {
                        o->delay = 0x0p0f;
                    } else {
                        o->delay = Port_Rand() / 0xffffffp7f * 0xc00000p-22f;
                    }
                    if (!(i & 1)) {
                        o->scale = Port_Rand() / 0xffffffp7f * 0xccccccp-25f + 0x800000p-24f;
                    } else {
                        o->scale = Port_Rand() / 0xffffffp7f * 0x800000p-25f + 0x800000p-25f;
                    }
                    o->bobAmp = Port_Rand() / 0xffffffp7f * 0xccccccp-26f + 0x999999p-25f;
                    o->bobPhase = Port_Rand() / 0xffffffp7f * 0xc90fdap-22f;
                    o->bobSpeed = (Port_Rand() / 0xffffffp7f * 0xccccccp-28f + 0xccccccp-28f) * 0xc90fdap-22f;
                    o->sink = (Port_Rand() / 0xffffffp7f * 0x800000p-24f + 0x800000p-23f) * 0xccccccp-26f;
                    o->unk58 = 0x800000p-23f;
                    o->model.flags |= 1;
                }
                o->offset.y -= o->sink;
            } else if (o->delay <= 0x0p0f) {
                if (!(o->model.flags & 2)) {
                    Vec3_Scale(&o->offset, &o->offset, 0xc00000p-22f);
                    o->rotSpeed.x *= Port_Rand() / 0xffffffp7f * 0xccccccp-27f + 0x8cccccp-23f;
                    o->rotSpeed.y *= Port_Rand() / 0xffffffp7f * 0xccccccp-27f + 0x8cccccp-23f;
                    o->rotSpeed.z = 0x0p0f;
                    o->bobAmp = Port_Rand() / 0xffffffp7f * 0xccccccp-25f + 0xccccccp-25f;
                    o->bobSpeed = (Port_Rand() / 0xffffffp7f * 0xccccccp-27f + 0xccccccp-28f) * 0xc90fdap-22f;
                    o->model.flags |= 2;
                }
                Vec3_Add(&o->center, &o->center, (Vec4 * __ptr32 __uptr )&w->body.vel);
            } else {
                o->delay -= 0x800000p-23f;
            }
            if (w->flags & 0x800) {
                EftObj_SetVisible(o->model.objId, 0);
            } else {
                Vec4_Copy(&off, &o->offset);
                off.y += Port_sinf(o->bobPhase) * o->bobAmp;
                o->bobPhase += o->bobSpeed;
                o->bobPhase = EftMath_WrapAngle(o->bobPhase);
                Vec3_Add(&o->offset, &o->offset, &o->drift);
                Vec3_Add(&o->rot, &o->rot, &o->rotSpeed);
                o->rot.x = EftMath_WrapAngle(o->rot.x);
                o->rot.y = EftMath_WrapAngle(o->rot.y);
                o->rot.z = EftMath_WrapAngle(o->rot.z);
                Mtx_ScaleDiagUniform(&m, &base, o->scale);
                Mtx_RotateXYZ(&m, &m, &o->rot);
                Vec3_Add(&p, &o->center, &off);
                p.w = 0x800000p-23f;
                Mtx_Translate(&m, &m, &p);
                EftObj_SetMtx(o->model.objId, &m);
                EftObj_SetVisible(o->model.objId, 1);
            }
        } else {
            f32 pitch;
            f32 yaw;

            Mtx_ScaleDiagUniform(&base, &base, w->scale);
            Vec3_Clamp(&d, &w->dir, (-0x800000p-23f), 0x800000p-23f);
            pitch = Mathf_Asin(-d.y);
            yaw = Port_atan2f(d.x, d.z);
            pitch = EftMath_WrapAngle(pitch);
            yaw = EftMath_WrapAngle(yaw);
            Mtx_RotateX(&m, &base, pitch);
            Mtx_RotateY(&m, &m, yaw);
            Mtx_Translate(&m, &m, (Vec4 * __ptr32 __uptr )&w->body.pos);
            EftObj_SetMtx(o->model.objId, &m);
        }
    }
}





# 1 "include/battle/eft_l.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_l.h" 2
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
# 1935 "/src/src/battle/eft_k.c" 2
# 1953 "/src/src/battle/eft_k.c"
extern void *memset(void *dst, s32 c, u32 n);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);

extern s32 BtlScene_IsCharStopped(s32 objId);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);


extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsRushConnected(s32 objId);


typedef struct EftRushShotMsg {
    s32 unk0;
    s32 objId;
    s32 id;
} EftRushShotMsg;


typedef struct EftFlashArg {
               EftVec color;
               f32 unk10;
               s32 unk14;
               f32 unk18;
               s32 objId;
               s32 unk20;
} EftFlashArg;


typedef struct EftSparkTbl {
    s32 v[10];
} EftSparkTbl;


extern void EftCam_Stop(void);
extern f32 EftMath_WrapAngle(f32 angle);


extern void EftAim_Home(Vec4 *dir, Vec4 *pos, Vec4 *dir2, s32 objId, f32 speed, f32 turn);
extern s32 EftShot_TestBits(s32 objId, s32 mask);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_Nop(s32 size);

extern void EftEmit_FreeSet(void *model);
extern void EftEmit_BeginFrame(void *model);
# 2017 "/src/src/battle/eft_k.c"
extern void EftTechEvt_RequestStop(s32 objId);



extern void EftFlash_Start(EftFlashArg *arg);
extern s32 EftStreak_Start(s32 objId, s32 kind, s32 arg2, f32 angle);

extern void EftDelaySe_Start(s32 objId, EftSparkTbl *tbl, s32 count);
extern void EftObj_Destroy(s32 handle);



extern void StgTint_Start(s32 a0, s32 a1, f32 time);
extern void StgBlur_SetCenter(s32 a0, Vec4 *pos, s32 a2);
extern void StgBlur_SetColor0Rgba(s32 a0, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor1Rgba(s32 a0, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor2Rgba(s32 a0, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor3Rgba(s32 a0, s32 r, s32 g, s32 b, s32 a);

extern const EftSparkTbl gEftRushShotSparkTbl;


void EftRushShot_FreeModels(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftRushShotModel * __ptr32 __uptr sub;
    s32 i;

    for (i = 0; i < w->subCount; i++) {
        sub = &w->sub[i];
        EftObj_Destroy(sub->handle);
    }
}


void EftRushShot_StartCam(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    EftRushShotMsg msg;

    if (w->flags & 0x10000) {
        msg = (EftRushShotMsg){ (s32)w->unkAB0, arg->objId, arg->def->id };
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftRushShotMsg *msg))EftCam_Start))) *)(((void (* __ptr32 __uptr )(EftRushShotMsg *msg))EftCam_Start)))(&msg);
        w->flags |= 0x80000;
    }
}



void EftRushShot_UpdateFade(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);
    Vec4 pos;
    Vec4 * __ptr32 __uptr center;
    f32 fade;
    s32 a1;
    s32 a2;

    if (arg->def->flags & 0x200) {
        if (EftShot_TestBits(opp, 0x10)) {
            w->flags |= 0x400;
            center = &w->fadePos;
            BtlCharApi_GetNodePos(arg->objId, 0x11, &pos);
            ((__typeof__(*(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir))) *)(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir)))(center, &pos, arg->objId);
        } else {
            center = &w->fadePos;
        }
        if (EftShot_TestBits(opp, 0x20)) {
            w->fade = 0x0p0f;
            w->flags &= ~0x400;
        }
        if (w->flags & 0x400) {
            w->fade += 0xccccccp-27f;
            if (w->fade > 0x800000p-23f) {
                w->fade = 0x800000p-23f;
            }
        }
        fade = w->fade;
        a1 = fade * 0x800000p-17f;
        a2 = fade * 0x800000p-16f;
        StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, (u8)(s32)(fade * 0x800000p-18f));
        StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, (u8)a1);
        StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, (u8)a2);
        StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, 0x40);
        StgBlur_SetCenter(0, center, 0);
    }
}


void EftRushShot_UpdateStageFx(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);

    if (EftShot_TestBits(opp, 0x80)) {
        s32 i = w->stage;
        f32 angle = arg->def->unk60[i] * 0xc90fdap-22f / 0xb40000p-16f;
        s32 kind = arg->def->unk58[i];
        s32 unk80 = arg->def->unk80;

        angle = EftMath_WrapAngle(angle);
        if (kind >= 0) {
            w->stageFx[i] = EftStreak_Start(arg->objId, kind, unk80, angle);
            w->flags |= 0x200000;
        }
        w->stage++;
    }
    if (EftShot_TestBits(opp, 0x100)) {
        s32 i = w->stage - 1;

        if (i < 0) {
            i = 0;
        }
        if (w->flags & 0x200000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(s32 handle))EftStreak_Stop))) *)(((void (* __ptr32 __uptr )(s32 handle))EftStreak_Stop)))(w->stageFx[i]);
            w->stageFx[i] = 0;
            w->flags &= ~0x200000;
        }
    }
}


void EftRushShot_UpdateFlash(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);
    EftFlashArg flash;

    if (!(arg->def->flags & 0x400000) && EftShot_TestBits(opp, 0x40)) {
        flash = (EftFlashArg){ { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f }, 0x800000p-24f, 0, 0x800000p-23f, arg->objId, 0 };
        EftFlash_Start(&flash);
    }
}


void EftRushShot_UpdateSparks(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;
    s32 opp = BtlCharApi_GetOpponentObjId(arg->objId);

    if (EftShot_TestBits(opp, 0x40)) {
        EftSparkTbl tbl = gEftRushShotSparkTbl;

        EftDelaySe_Start(arg->objId, &tbl, 5);
    }
}


void EftRushShot_Draw(s32 objId, EftTask *task, EftModel *model) {
    EftRushShotWork * __ptr32 __uptr w = task->work;
    Vec4 pos;
    s32 endAlt = 0;
    s32 alt = 0;
    s32 end;
    s32 fast;
    s32 part;
    s32 sub;

    Vec4_Copy(&pos, &w->pos);
    fast = w->flags & 0x8;
    end = w->flags & 0x2;
    if (w->type == 1) {
        if (!(w->flags & 0x800)) {
            end = w->flags & 0x1;
        } else if (!(w->flags & 0x1000)) {
            end = w->flags & 0x1;
            w->flags |= 0x1000;
        } else {
            Vec4_Copy(&pos, &w->pos);
            end = w->flags & 0x2;
            alt = 1;
            endAlt = end;
        }
    }
    for (part = 0; part < 0x13; part++) {
        if (*model->mask & (1 << part)) {
            EftModelPartDef * __ptr32 __uptr def = model->part[part].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 idx = model->part[part].first + sub;
                s32 spawn;

                if (alt) {
                    end = endAlt;
                    if (model->nodes[idx].unk9 == 0 && model->nodes[idx].unk18 > 0x0p0f) {
                        end = 0;
                        fast = 0;
                    }
                }
                spawn = ((__typeof__(*(((s32 (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst, s32 objId, s32 part, s32 sub, s32 end, s32 fast))EftEmit_GetFlagsFromReq))) *)(((s32 (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst, s32 objId, s32 part, s32 sub, s32 end, s32 fast))EftEmit_GetFlagsFromReq)))(model, &w->inst, objId, part, sub, end, fast);
                if (spawn != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst, void *nodes, Vec4 *pos, void *w, s32 part, s32 sub, s32 flags, f32 size))EftEmit_SpawnOwn))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst, void *nodes, Vec4 *pos, void *w, s32 part, s32 sub, s32 flags, f32 size))EftEmit_SpawnOwn)))(model, &w->inst, w->unk330, &pos, w, part, sub, spawn, w->drawSize);
                }
            }
        }
    }
}



void EftRushShot_UpdateAttached(EftTask *task) {
    EftRushShotMgrWork * __ptr32 __uptr mgr = ((__typeof__(*(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent))) *)(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent)))(task)->work;
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    if (w->type == 1) {
        if (mgr->sub[0] != 0) {
            if (w->flags & 0x20000) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_UpdateModels))) *)(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_UpdateModels)))(task);
            }
        }
        if (w->flags & 0x800) {
            ({ __auto_type __r2l25 = (&w->pos); __auto_type __r2l26 = (BtlCharApi_GetOpponentObjId(arg->objId)); BtlCharApi_GetNodePos(__r2l26, 3, __r2l25); });
            ((__typeof__(*(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir))) *)(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir)))(w, &w->unk390, arg->objId);
        }
    } else {
        if (w->flags & 0x800) {
            BtlCharApi_GetNodePos(arg->objId, 0x36, &w->pos);
            ((__typeof__(*(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir))) *)(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir)))(w, &w->unk390, arg->objId);
        }
    }
    if (w->flags & 0x10000) {
        if (arg->def->flags & 0x200) {
            EftRushShot_UpdateFade(task);
        }
        EftRushShot_UpdateStageFx(task);
        EftRushShot_UpdateFlash(task);
        EftRushShot_UpdateSparks(task);
    }
}



# 1 "port/include/mod_big_rush.inc" 1


typedef struct PortBigRush {
    u32 task,work,original,epoch;
    int redirected,tier,age,limit,ending;
    u8 source[0x50] __attribute__((aligned(16)));
} PortBigRush;
static PortBigRush sBigRush[64];
static u32 sBigRushEpoch=1;
void Port_BigRushReset(void){if(++sBigRushEpoch==0)sBigRushEpoch=1;}
static PortBigRush *big_rush_find(void *ptr){int i;for(i=0;i<64;i++)if(sBigRush[i].task==(u32)ptr)return &sBigRush[i];return 0;}
static void big_rush_register(EftTask *task){
    extern int Port_BloodReviewEnabled(int);int i;PortBigRush *b;EftRushShotWork *w=task->work;
    if(!Port_BloodReviewEnabled(1))return;
    b=big_rush_find(task);if(!b){for(i=0;i<64&&sBigRush[i].task;i++);if(i==64)return;b=&sBigRush[i];}
    memset(b,0,sizeof(*b));b->task=(u32)task;b->work=(u32)w;b->original=(u32)w->arg;b->epoch=sBigRushEpoch;
}
int Port_BigRushReady(void *ptr){
    PortBigRush *b=big_rush_find(ptr);EftTask *task=ptr;EftRushShotWork *w;
    if(!b||!task||b->redirected||b->epoch!=sBigRushEpoch||b->work!=(u32)task->work)return 0;
    w=task->work;
    return (w->flags&0x20)&&!(w->flags&(0x10000|0x800|0x80000|0x2|0x4))&&
        w->speed>0x83126ep-33f&&w->speed<0xfa0000p-14f&&w->arg&&(u32)w->arg==b->original&&w->arg->slot>=2&&w->arg->slot<=4;
}
int Port_BigRushSource(void *src){int i;for(i=0;i<64;i++)if(sBigRush[i].task&&sBigRush[i].epoch==sBigRushEpoch&&sBigRush[i].redirected&&src==sBigRush[i].source)return 1;return 0;}
int Port_BigRushTry(void *ptr,int defender,void *hit,const void *point){
    extern int Port_BigBeamAccept(int,void*,int);
    extern void BtlCharApi_GetDeflectDir(s32,Vec4*),Port_TargetHit(int,int),Port_Dbg3(const char*,int,int,int,int);
    EftTask *task=ptr;EftRushShotWork *w;PortBigRush *b;EftTechArg *src;Vec4 dir,target;float len;int owner,tier,j;
    const Vec4 *p=point;
    if(!Port_BigRushReady(ptr)||!p||defender<0||defender>=16)return 0;
    if(!(p->x>=-1000000&&p->x<=1000000&&p->y>=-1000000&&p->y<=1000000&&p->z>=-1000000&&p->z<=1000000))return 0;
    b=big_rush_find(task);w=task->work;src=w->arg;owner=src->objId;
    if(owner<0||owner>=16||owner==defender)return 0;
    tier=Port_BigBeamAccept(defender,hit,1)?1:Port_BigBeamAccept(defender,hit,2)?2:0;if(!tier)return 0;
    for(j=0;j<0x50/4;j++)((u32*)b->source)[j]=((u32*)src)[j];
    w->arg=(EftTechArg*)b->source;w->arg->objId=defender;
    BtlCharApi_GetDeflectDir(defender,&dir);
    if(tier==2){BtlCharApi_GetNodePos(owner,0x11,&target);dir.x=target.x-p->x;dir.y=target.y-p->y;dir.z=target.z-p->z;}
    len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);
    if(!(len>0x83126ep-33f)){dir.x=-w->dir.x;dir.y=-w->dir.y;dir.z=-w->dir.z;len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);}
    if(len>0x83126ep-33f){dir.x/=len;dir.y/=len;dir.z/=len;}else{dir.x=dir.y=0;dir.z=-1;}
    dir.w=0;w->dir=dir;w->start=w->pos=w->prev=w->unk390=*p;
    w->vel=(Vec4){dir.x*w->speed,dir.y*w->speed,dir.z*w->speed,0};
    w->flags&=~(0x40|0x10|0x8|0x1);
    w->timer=0;b->redirected=1;b->tier=tier;b->age=b->ending=0;
    b->limit=src->def->unk28>0?src->def->unk28:180;if(b->limit>600)b->limit=600;
    Port_TargetHit(defender,owner);Port_Dbg3("big rush redirected original/new/tier/effect",owner,defender,tier,src->def->id);return tier;
}
static int big_rush_step(EftTask *task){
    PortBigRush *b=big_rush_find(task);EftRushShotWork *w=task->work;EftTechArg *original;
    if(!b||!b->redirected)return 0;
    if(b->epoch!=sBigRushEpoch){((void (*)(EftTask *task))BtlTask_SetDead)(task);return 1;}
    if(BtlScene_IsCharStopped(w->arg->objId))return 1;
    original=(EftTechArg*)b->original;w->prev=w->pos;
    if(!b->ending){
        if(b->tier==2)EftAim_Home(&w->dir,&w->pos,&w->dir,w->arg->objId,w->speed,w->arg->def->unk38>0xccccccp-28f?w->arg->def->unk38:0xccccccp-28f);
        w->vel=(Vec4){w->dir.x*w->speed,w->dir.y*w->speed,w->dir.z*w->speed,0};
        Vec3_Add(&w->pos,&w->pos,&w->vel);if(++b->age>=b->limit)b->ending=1;
    }
    if(w->subCount>0)((void (*)(EftTask *task))EftRushShot_UpdateModels)(task);
    if(b->ending)w->flags|=0x2;
    EftRushShot_Draw(original->objId,task,w->model);
    if(b->ending){float fade=w->life>0&&w->life<=120?w->life:30;if(++w->timer>=fade)((void (*)(EftTask *task))BtlTask_SetDead)(task);}
    else {((void (*)(EftModel *model, EftModelInst *inst))EftEmit_UpdateTrailWidth)(w->model,&w->inst);((void (*)(EftTask *task))EftRushShot_AddHitRecord)(task);}
    return 1;
}
static int big_rush_post(EftTask *task){
    PortBigRush *b=big_rush_find(task);EftRushShotWork *w=task->work;
    if(!b||!b->redirected)return 0;
    if(!BtlScene_IsCharStopped(w->arg->objId)){
        ((s32 (*)(EftModel *model, EftModelInst *inst))EftEmit_UpdateAlive)(w->model,&w->inst);if((task->flags&7)||(task->hit&4))b->ending=1;
    }
    return 1;
}
static void big_rush_restore(EftTask *task){PortBigRush *b=big_rush_find(task);if(b){if(b->redirected)((EftRushShotWork*)task->work)->arg=(EftTechArg*)b->original;b->task=0;}}
# 2251 "/src/src/battle/eft_k.c" 2

void EftRushShot_Init(EftTask *task, EftTechArg *arg) {
    EftRushShotMgrWork * __ptr32 __uptr mgr = ((__typeof__(*(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent))) *)(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent)))(task)->work;
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechDef * __ptr32 __uptr def;

    memset(w, 0, sizeof(EftRushShotWork));
    w->arg = arg;
    def = arg->def;
    w->speed = def->speed;
    w->size = def->size;
    w->drawSize = def->size;
    w->size2 = w->size;
    w->model = &mgr->model;
    ((__typeof__(*(((void (* __ptr32 __uptr )(void *model, EftModelInst *inst))EftEmit_InitState))) *)(((void (* __ptr32 __uptr )(void *model, EftModelInst *inst))EftEmit_InitState)))(mgr, &w->inst);
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(EftModel *model))EftEmit_HasWidth2))) *)(((s32 (* __ptr32 __uptr )(EftModel *model))EftEmit_HasWidth2)))(w->model)) {
        w->speed = ((__typeof__(*(((f32 (* __ptr32 __uptr )(EftModelInst *inst))EftEmit_GetWidth2))) *)(((f32 (* __ptr32 __uptr )(EftModelInst *inst))EftEmit_GetWidth2)))(&w->inst) * def->size;
        w->flags |= 0x200;
    }
    w->life = ((__typeof__(*(((s32 (* __ptr32 __uptr )(EftModel *model))EftEmit_GetEndFrames))) *)(((s32 (* __ptr32 __uptr )(EftModel *model))EftEmit_GetEndFrames)))(w->model);
    if (def->id == 0x19D) {
        w->type = 1;
    } else {
        w->type = 0;
    }
    if (mgr->sub[0] != 0) {
        w->subCount = 7;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_CreateModels))) *)(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_CreateModels)))(task);
    }
    if (arg->slot >= 2) {
        s32 * __ptr32 __uptr v = mgr->sub[arg->slot - 1];

        if (v != 0) {
            w->unkAB0 = v;
        }
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task, s32 flag))BtlTask_SetOwnerTag))) *)(((void (* __ptr32 __uptr )(EftTask *task, s32 flag))BtlTask_SetOwnerTag)))(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));

    big_rush_register(task);

}


void EftRushShot_Term(EftTask *task) {

    big_rush_restore(task);

    EftRushShotMgrWork * __ptr32 __uptr mgr = ((__typeof__(*(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent))) *)(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent)))(task)->work;
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    if (w->flags & 0x800) {
        StgTint_Start(0, 1, 0xccccccp-26f);
    }
    if (mgr->sub[0] != 0) {
        EftRushShot_FreeModels(task);
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_TermState))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_TermState)))(w->model, &w->inst);
    if (arg->def->unk4 != 0) {
        EftShot_SetHeldFlagA8(arg->objId);
    }
}


void EftRushShot_Update(EftTask *task) {

    if(big_rush_step(task))return;

    s32 advance = 0;
    EftRushShotMgrWork * __ptr32 __uptr mgr = ((__typeof__(*(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent))) *)(((EftTask * __ptr32 __uptr (* __ptr32 __uptr )(EftTask *task))BtlTask_GetParent)))(task)->work;
    EftRushShotWork * __ptr32 __uptr w = task->work;
    EftTechArg * __ptr32 __uptr arg = w->arg;

    if (BtlScene_IsCharStopped(arg->objId)) {
        return;
    }
    if (BtlCharApi_IsRushConnected(arg->objId) && !(w->flags & 0x10000)) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_MarkKind6))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_MarkKind6)))(w->model, &w->inst);
        EftTechEvt_RequestStop(arg->objId);
        w->flags = (w->flags & ~0x20) | 0x800;
        StgTint_Start(0, 0, 0xccccccp-26f);
        w->flags |= 0x10000;
    }
    if (!(w->flags & 0x80000)) {
        EftRushShot_StartCam(task);
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTechArg *arg, void *nodes))EftEmit_UpdateNodesReq))) *)(((void (* __ptr32 __uptr )(EftTechArg *arg, void *nodes))EftEmit_UpdateNodesReq)))(arg, w->unk330);
    if (!(w->flags & 0x80)) {
        if (EftShot_TestBits(arg->objId, 2)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir))) *)(((void (* __ptr32 __uptr )(void *dst, void *src, s32 objId))EftAim_GetDir)))(w, w->unk350, arg->objId);
            task->step = 0;
            w->flags |= 0x80;
            if (mgr->sub[0] != 0) {
                w->flags |= 0x20000;
            }
        } else if (EftShot_TestBits(arg->objId, 4)) {
            task->step = 0;
            w->flags |= 0x80;
        }
    }
    if (w->flags & 0x80) {
        switch (task->step) {
            case 0:
                if (EftShot_TestBits(arg->objId, 4)) {
                    w->flags |= 0x20;
                    Vec4_Copy(&w->start, &w->unk390);
                    Vec4_Copy(&w->pos, &w->start);
                    BtlCharApi_GetNodePos(arg->objId, 0x11, &w->prev);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTechArg *arg, Vec4 *dir, Vec4 *pos, s32 objId))EftAim_GetDirKeep))) *)(((void (* __ptr32 __uptr )(EftTechArg *arg, Vec4 *dir, Vec4 *pos, s32 objId))EftAim_GetDirKeep)))(arg, &w->dir, &w->pos, arg->objId);
                    Vec3_Scale(&w->vel, &w->dir, w->speed);
                    task->step = 1;
                    w->flags |= 0x40000;
                }
                break;
            case 2:
                if (!(w->flags & 0x40)) {
                    Vec4_Copy(&w->prev, &w->pos);
                }
                if (!(w->arg->def->flags & 2)) {
                    if (!(w->flags & 0x40)) {


                        extern int Port_StorySpiritBallVelocity(int,float *,float *,float *);
                        if(!Port_StorySpiritBallVelocity(arg->objId,(float * __ptr32 __uptr )&w->pos,(float * __ptr32 __uptr )&w->vel,(float * __ptr32 __uptr )&w->dir))

                        if (arg->def->unk38 > 0x0p0f) {
                            EftAim_Home(&w->dir, &w->pos, &w->dir, arg->objId, w->speed, arg->def->unk38);
                            Vec3_Scale(&w->vel, &w->dir, w->speed);
                        }
                        Vec3_Add(&w->pos, &w->pos, &w->vel);
                    } else {
                        Vec3_Copy(&w->pos, &task->hitPos);
                    }
                }
                if (EftShot_TestBits(arg->objId, 8)) {
                    w->flags |= 0x10 | 0x2 | 0x1;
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
    EftRushShot_UpdateAttached(task);
    if (EftShot_TestBits(arg->objId, 0x400)) {
        if (!(w->flags & 0x10)) {
            w->flags |= 0x8;
        }
        w->flags |= 0x2;
    }
    EftRushShot_Draw(arg->objId, task, w->model);
    if (w->flags & 0x20) {
        if (w->flags & 0x200) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateWidth2))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateWidth2)))(w->model, &w->inst);
            w->speed = ((__typeof__(*(((f32 (* __ptr32 __uptr )(EftModelInst *inst))EftEmit_GetWidth2))) *)(((f32 (* __ptr32 __uptr )(EftModelInst *inst))EftEmit_GetWidth2)))(&w->inst) * arg->def->size;
            Vec3_Scale(&w->vel, &w->dir, w->speed);
        }
    }
    if (advance) {
        task->step++;
    }
    if (w->flags & 0x1) {
        w->timer += 0x800000p-23f;
    }
    if (w->flags & 0x4) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task))BtlTask_SetDead))) *)(((void (* __ptr32 __uptr )(EftTask *task))BtlTask_SetDead)))(task);
    } else if (w->flags & 0x2) {
        if ((w->flags & 0x8) || w->timer >= w->life) {
            w->flags |= 0x4;
        }
        if (w->flags & 0x80000) {
            if (!(w->flags & 0x100000)) {
                EftCam_Stop();
                w->flags |= 0x100000;
            }
        }
    } else if (arg->def->flags & 1) {
        if (w->flags & 0x20) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateTrailWidth))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateTrailWidth)))(w->model, &w->inst);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_AddHitRecord))) *)(((void (* __ptr32 __uptr )(EftTask *task))EftRushShot_AddHitRecord)))(task);
        }
    }
}


void EftRushShot_PostUpdate(EftTask *task) {

    if(big_rush_post(task))return;

    EftRushShotWork * __ptr32 __uptr w = task->work;
    Vec4 move;

    if (BtlScene_IsCharStopped(w->arg->objId)) {
        return;
    }
    ((__typeof__(*(((s32 (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateAlive))) *)(((s32 (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_UpdateAlive)))(w->model, &w->inst);
    if (task->hit & 1) {
        Vec3_Sub(&move, &task->hitPos, &w->pos);
        Vec3_Copy(&w->pos, &task->hitPos);
        Vec3_Add(&w->prev, &w->prev, &move);
        w->flags |= 0x40;
    }
    if (task->flags & 1) {
        if (task->flags & 2) {
            w->flags = (w->flags | 0x2) & ~0x20;
        } else {
            w->flags &= ~0x20;
        }
    } else if (task->flags & 2) {
        w->flags = (w->flags | 0x2) & ~0x20;
    } else if (task->flags & 4) {
        w->flags = (w->flags | 0x2) & ~0x20;
    }
    if (task->hit & 4) {
        w->flags = (w->flags | 0x1) & ~0x20;
    }
}


void EftRushShot_Reset(EftTask *task) {
    EftRushShotWork * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x100)) {
        w->flags |= 0x100;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_KillAll))) *)(((void (* __ptr32 __uptr )(EftModel *model, EftModelInst *inst))EftEmit_KillAll)))(w->model, &w->inst);
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task))BtlTask_SetDead))) *)(((void (* __ptr32 __uptr )(EftTask *task))BtlTask_SetDead)))(task);
}


void EftRushShot_Nop(void) {
}


void EftRushShotMgr_Init(EftTask *task, EftTechArg *arg) {
    EftRushShotMgrWork * __ptr32 __uptr mgr = task->work;
    EftRushShotMgrWork * __ptr32 __uptr next;
    s32 i;

    EftShot_Nop(sizeof(EftRushShotMgrWork));
    memset(mgr, 0, sizeof(EftRushShotMgrWork));
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTechArg *arg, void *model, s32 a2, s32 *pack, s32 a4, s32 a5))EftEmit_LoadSet))) *)(((void (* __ptr32 __uptr )(EftTechArg *arg, void *model, s32 a2, s32 *pack, s32 a4, s32 a5))EftEmit_LoadSet)))(arg, mgr, 0, arg->pack, 0, 4);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTask *task, s32 count, s32 workSize))BtlTask_CreateChildList))) *)(((void (* __ptr32 __uptr )(EftTask *task, s32 count, s32 workSize))BtlTask_CreateChildList)))(task, 2, sizeof(EftRushShotWork));
    if (arg->def->flags & 0x20000) {
        mgr->sub[0] = BtlScene_GetPackEntry(arg->pack, 1);
    }

    next = (EftRushShotMgrWork * __ptr32 __uptr )((u8 * __ptr32 __uptr )mgr + 4);
    for (i = 0; i < 3; i++) {
        s32 * __ptr32 __uptr pack = BtlScene_GetCharPackEntry(arg->side, 8);

        if (pack[i + 2] != pack[i + 1]) {
            next->sub[i] = BtlScene_GetPackEntry(pack, i + 1);
        }
    }
}


void EftRushShotMgr_Term(EftTask *task) {
    EftEmit_FreeSet(task->work);
}


void EftRushShotMgr_Update(EftTask *task) {
    EftEmit_BeginFrame(task->work);
}


void EftRushShotMgr_Reset(void) {
}
