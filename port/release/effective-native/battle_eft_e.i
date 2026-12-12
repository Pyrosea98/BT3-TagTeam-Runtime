# 1 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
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
# 1 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c" 2
# 1 "include/battle/eft_e.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_e.h" 2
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
# 6 "include/battle/eft_e.h" 2
# 1 "include/battle/btl_scene.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_scene.h" 2
# 83 "include/battle/btl_scene.h"
typedef struct BtlTaskClass {
               void (* __ptr32 __uptr update)(void *task);
               void (* __ptr32 __uptr init)(void *task, void *arg);
               void (* __ptr32 __uptr term)(void *task);
               void (* __ptr32 __uptr postUpdate)(void *task);
               void (* __ptr32 __uptr reset)(void *task);
               void (* __ptr32 __uptr draw)(void *task);
} BtlTaskClass;


typedef struct BtlSceneRate {
               f32 rate[6];
               f32 scale;
} BtlSceneRate;


typedef struct BtlScene {
               void * __ptr32 __uptr root;
               void * __ptr32 __uptr group;
               void * __ptr32 __uptr layer[5];
               s32 layerMask;
               s32 notFirstView;
               s32 singleView;
               s32 flags;
               BtlSceneRate * __ptr32 __uptr rates;
               u32 randState;
} BtlScene;


typedef struct BtlBlastRec {
               s32 objId;
               s32 unk4[2];
               s32 active;
               u8 unk10[0x40];
               s32 flags;
               u8 unk54[0x13C];
} BtlBlastRec;

typedef struct BtlBlastList {
                 BtlBlastRec rec[64];
                 s32 count;
} BtlBlastList;

extern BtlScene * __ptr32 __uptr gBtlScene;
extern s32 gBtlSceneCharCount;

void BtlScene_Init(s32 layerMask);
void BtlScene_Term(void);
void BtlScene_Update(void);
void BtlScene_PostUpdate(void);
void BtlScene_Reset(s32 mode);
void BtlScene_Draw(s32 first);

s32 *BtlScene_GetCommonEntry(s32 idx);
s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
s32 BtlScene_GetPackEntrySize(s32 *base, s32 idx);
s32 BtlScene_TestCharPackBit(s32 side, s32 bit);
s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
s32 BtlScene_GetStageData(void);

s32 BtlScene_IsTimeStopped(void);
s32 BtlScene_IsCharStopped(s32 objId);
s32 BtlScene_IsAnyCharStopped(void);
void BtlScene_SetCharCount(s32 count);
s32 BtlScene_GetCharCount(void);
s32 BtlScene_IsSecondView(void);
s32 BtlScene_IsCharInView(s32 objId);
s32 BtlScene_IsStageFlagOn(void);
s32 BtlScene_GetStageFlag(void);
void BtlScene_SetSingleView(s32 singleView);
s32 BtlScene_IsSingleView(void);

void BtlScene_FreeLayer0(void);
void BtlScene_CreateLayer0(void);
void *BtlScene_GetGroup(void);
void BtlScene_FreeCharLayer2(s32 chr);
void BtlScene_CreateCharLayer2(s32 chr);
void BtlScene_FreeChar(s32 chr);
void BtlScene_CreateChar(s32 chr);

s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);

void BtlScene_RequestStageChange(void);
s32 BtlScene_IsStageChangeRequested(void);
void BtlScene_ClearStageChangeRequest(void);
void BtlScene_CheckStageChange(void);

void BtlScene_InitRates(void);
void BtlScene_TermRates(void);
void BtlScene_SetCharRate(s32 chr, s32 slot, f32 value);
f32 BtlScene_GetCharRate(s32 chr, s32 slot);
void BtlScene_UpdateAllCharScales(void);
void BtlScene_UpdateCharScales(void);
f32 BtlScene_GetCharScale(s32 chr);

void BtlSceneRoot_Init(void *task);
void BtlSceneRoot_Term(void);
void BtlSceneRoot_Update(void);
void BtlScene_CreateLayers(void *group);
void BtlScene_FreeLayers(void);

s32 BtlScene_Rand(void);
f32 BtlScene_RandF(void);
f32 BtlScene_RandRangeF(f32 a, f32 b);
s32 BtlScene_RandRange(s32 a, s32 b);
void BtlScene_UpdateRecords(void);
# 7 "include/battle/eft_e.h" 2
# 43 "include/battle/eft_e.h"
typedef struct EftEVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) EftEVec;




typedef struct EftTransPart {
               u8 unk0[0x50];
               s32 flags;
               s32 (* __ptr32 __uptr update)(struct EftTransPart *part);
               void (* __ptr32 __uptr draw)(struct EftTransPart *part);
               s32 unk5C;
               s32 alpha;
               s32 visible;
               f32 size;
               s32 unk6C;
} EftTransPart;




typedef struct EftTransWork {
                 s32 spawnWait;
                 s32 frame;
                 f32 fadeDist;
                 f32 unkC;
                 f32 sway;
                 s32 phase;
                 s32 camArg[3];
                 u8 unk24[0x21C];
                 EftTransPart part[350];
                 s32 seWait;
                 u8 unk9B64[0xC];
} EftTransWork;


typedef struct EftTransRes {
               void * __ptr32 __uptr list;
               void * __ptr32 __uptr file3;
               void * __ptr32 __uptr file1;
               void * __ptr32 __uptr file2;
               s32 startReq;
               s32 endReq;
} EftTransRes;




typedef struct EftSteamTask {
               u8 flags;
               u8 unk1[0x27];
               BtlTaskClass * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftSteamTask;




typedef struct EftSteamPart {
               EftEVec pos;
               EftEVec dir;
               EftEVec color;
               EftEVec vel;
               f32 speed;
               f32 accel;
               f32 size;
               f32 angle;
               s32 life;
               u8 unk54[0xC];
} EftSteamPart;




typedef struct EftSteamTex {
               u8 unk0[0x30];
               u64 tex0;
} EftSteamTex;


typedef struct EftSteamShared {
               void * __ptr32 __uptr list;
               s32 unk4;
               EftSteamTex tex;
               u8 unk40[0x50];
} EftSteamShared;


typedef struct EftSteamArg {
               EftEVec pos;
               EftEVec dir;
               EftEVec color;
               f32 speed;
               f32 accel;
               f32 size;
               s32 life;
               f32 posRange;
               f32 dirRange;
               f32 speedRange;
               f32 sizeRange;
               s32 lifeRange;
               u8 unk54[0xC];
} EftSteamArg;


typedef struct EftSteamWork {
                EftSteamArg arg;
                EftSteamTex * __ptr32 __uptr tex;
                u8 unk64[0xC];
                EftSteamPart part[32];
                s32 flags;
                s32 count;
                u8 unkC78[8];
} EftSteamWork;






typedef struct EftStageMarker {
               f32 pos[3];
               f32 speed;
               f32 accel;
               f32 size;
               u16 life;
               u8 color[4];
               u8 unk1E[0x12];
} EftStageMarker;




typedef struct EftWaterWake {
               s32 objId;
               u32 frame;
               s32 on;
} EftWaterWake;


typedef struct EftWaterSplash {
               EftEVec pos;
               s32 state;
               void * __ptr32 __uptr dropList[2];
               void * __ptr32 __uptr sprayList[2];
               void * __ptr32 __uptr ringList[2];
               struct EftWaterSplash * __ptr32 __uptr prev;
               struct EftWaterSplash * __ptr32 __uptr next;
               u8 unk34[0xC];
} EftWaterSplash;





typedef struct EftWater {
               EftWaterWake * __ptr32 __uptr wake;
               EftWaterSplash * __ptr32 __uptr splash;
               void * __ptr32 __uptr trailPool;
               void * __ptr32 __uptr dropPool;
               void * __ptr32 __uptr ringPool;
               void * __ptr32 __uptr sprayPool;
               void * __ptr32 __uptr mistPool;
               s32 splashCount;
               u8 unk20[0x1C];
               EftWaterSplash * __ptr32 __uptr splashList[2];
               void * __ptr32 __uptr trailList[2];
               void * __ptr32 __uptr ringList[2];
               void * __ptr32 __uptr dropList[2];
               void * __ptr32 __uptr sprayList[2];
               void * __ptr32 __uptr mistList[2];
               u8 blastWait[2];
               u8 unk6E[2];
               Mtx44 camMtx;
               u8 tex[0x210];
} EftWater;


typedef struct EftWaterBlastTask {
               s32 unk0;
               s32 flags;
               s32 unk8[2];
               EftEVec pos;
} EftWaterBlastTask;





typedef struct EftWaterBlastSrc {
               u8 unk0[0x24];
               u8 * __ptr32 __uptr def;
} EftWaterBlastSrc;


typedef struct EftWaterBlast {
               s32 objId;
               s32 unk4[2];
               s32 type;
               u8 unk10[0x10];
               EftEVec pos;
               EftEVec prevPos;
               u8 unk40[0x10];
               s32 flags;
               u8 unk54[0xC];
               EftWaterBlastTask * __ptr32 __uptr task;
               EftWaterBlastSrc * __ptr32 __uptr src;
               u8 unk68[0x10];
               f32 radius;
} EftWaterBlast;






extern EftTransRes gEftBurstRes;
extern EftTransWork * __ptr32 __uptr gEftBurst;
extern EftSteamShared * __ptr32 __uptr gEftSteam;
extern EftWater * __ptr32 __uptr gEftDust;
extern BtlTaskClass gEftBurstClass;
extern BtlTaskClass gEftSteamClass;


void EftBurstLayer_Init(void *task);
void EftBurstLayer_Term(void);
void EftBurstLayer_Update(void);
void EftBurst_Init(void);
void EftBurst_Term(void);
void EftBurst_Update(void *task);
void EftBurst_Draw(void);
void EftBurst_PostUpdate(void);
void EftBurst_Reset(void *task);
void EftBurst_Start(void);
s32 EftBurst_IsBusy(void);
void EftBurst_End(void);

s32 Eft_IsScreenPosVisible(s32 *pos);
s32 Eft_IsScreenPosInFront(s32 *pos);


void *EftSteam_Create(EftSteamArg *arg);
void EftSteam_Stop(EftSteamTask *task);
void EftSteam_SetPaused(EftSteamTask *task, s32 paused);
EftSteamWork *EftSteam_GetWork(EftSteamTask *task);
void EftSteam_SetPos(EftSteamTask *task, Vec4 *pos);
void EftSteamMgr_Init(void *task);
void EftSteamMgr_Term(void);
void EftSteamMgr_Update(void);
void EftSteam_Init(EftSteamTask *task, EftSteamArg *arg);
void EftSteam_Term(void);
void EftSteam_Reset(void);
void EftSteam_Update(EftSteamTask *task);
void EftSteam_Draw(EftSteamTask *task);
EftSteamPart *EftSteam_FindFreePart(EftSteamPart *part);
void EftSteam_Emit(EftSteamWork *work);
void EftSteam_MoveParts(EftSteamWork *work);
void EftSteam_DrawParts(EftSteamWork *work, u64 tex0);
void EftSteam_DrawQuad(EftEVec *color, EftEVec *pos, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, s32 prio, u64 tex0,
                       f32 size, f32 angle);


s32 EftWater_GetSurfaceY(f32 *y);
s32 EftWater_SetWake(s32 objId, u8 off);
s32 EftWater_AddBlastTrail(s32 objId, EftWaterBlast *rec);
s32 EftWater_AddSplashFor(s32 objId, EftEVec pos, u8 kind, f32 speed);
s32 EftWater_AddSplashAt(EftEVec pos, f32 scale);
s32 EftWater_AddBurst(s32 objId, s32 count, f32 delay);
void EftWater_UpdateBlast(EftWaterBlast *rec);
void EftWater_Init(void *task);
void EftWater_Term(void);
void EftWater_Update(void);
void EftWater_PostUpdate(void);
void EftWater_Reset(void);
void EftWater_Draw(void);
void EftWater_UpdateWakes(void);
EftWaterSplash *EftWater_AllocSplash(void);
s32 EftWaterSplash_IsEmpty(EftWaterSplash *splash);
void EftWater_AddSplash(EftWaterSplash * __ptr32 __uptr *head, EftWaterSplash * __ptr32 __uptr *tail, EftEVec pos, s32 sprayA, s32 sprayB, s32 dropA,
                        s32 dropB, f32 scale);
# 3 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c" 2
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
# 4 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c" 2
# 24 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
extern void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
extern void Heap_Free(void *ptr);
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(void *task, s32 capacity, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, BtlTaskClass *cls, void *arg);
extern void BtlTask_SetDead(void *task);
extern void EftCam_Start(s32 *arg);
extern void EftCam_SetHold(s32 arg);
extern void EftCam_Stop(void);
extern void Gfx_AddDefaultEnv(void);
extern void EftBurst_DrawModel(void *model, s32 arg);
extern void EftBurst_SetTexture(void *tex, s32 x, s32 y);
extern void EftBurst_RelocateModel(void *model);
extern void Res_RelocateOffsets(void *dst, void *base, void *table);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);

extern s32 BtlStage_GetFxResC(void);
extern s32 BtlStage_GetFxResA(void);
extern EftStageMarker *BtlStage_GetFxResC2(void);
extern void EftTexSet_Load8(EftSteamTex *tex, s32 *data);
extern u64 EftVram_AddTex(u64 *tex0, s32 a1, s32 a2);
extern s32 EftStage_IsDrawOn(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *mtx);
extern void Vu0Cur_Pop(void);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Rand_FloatRange(f32 a, f32 b);


typedef struct EftStageState {
    s32 unk0[2];
    s32 flags;
} EftStageState;
extern EftStageState * __ptr32 __uptr gBtlStage;


typedef struct EftView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftView;
extern EftView * __ptr32 __uptr gBtlCamView;

extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern s32 BtlStage_GetWaterLevel(f32 *y);
extern s32 BtlStage_GetId(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BtlStage_IsReady(void);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetGroundY(s32 objId);
extern void BtlCharApi_GetPos(s32 objId, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern void BtlCharApi_PlaySoundAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
extern f32 EftHit_GetRadiusA(EftWaterBlast *rec);
extern void EftUtil_ClipSegToWater(EftEVec *out, Vec4 *a, Vec4 *b);
extern s32 EftRec_GetDefClass(EftWaterBlast *rec);
extern void EftTexSet_Load32(u8 *tex, s32 *data);
extern void EftWater_UpdateTextures(s32 a0, s32 a1);


extern void EftWaterSplash_UpdateList_e(EftWaterSplash * __ptr32 __uptr *head, EftWaterSplash * __ptr32 __uptr *tail) __asm__("EftWaterSplash_UpdateList");

extern void EftWaterSplash_DrawList_e(void *head) __asm__("EftWaterSplash_DrawList");

extern void EftWaterTrail_Spawn_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, s32 objId, EftWaterBlast *rec) __asm__("EftWaterTrail_Spawn");

extern void EftWaterTrail_UpdateList_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail) __asm__("EftWaterTrail_UpdateList");

extern void EftWaterTrail_DrawList_e(void *head) __asm__("EftWaterTrail_DrawList");

extern void EftWaterDrop_UpdateList_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail) __asm__("EftWaterDrop_UpdateList");

extern void EftWaterDrop_DrawList_e(void *head, EftEVec origin) __asm__("EftWaterDrop_DrawList");

extern void EftWaterRing_UpdateList_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail) __asm__("EftWaterRing_UpdateList");

extern void EftWaterRing_DrawList_e(void *head) __asm__("EftWaterRing_DrawList");

extern void EftWaterSpray_UpdateList_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail) __asm__("EftWaterSpray_UpdateList");

extern void EftWaterSpray_DrawList_e(void *head, EftEVec origin) __asm__("EftWaterSpray_DrawList");

extern void EftWaterMist_UpdateList_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail) __asm__("EftWaterMist_UpdateList");

extern void EftWaterMist_DrawList_e(void *head) __asm__("EftWaterMist_DrawList");



extern void EftWaterDrop_Spawn_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 yaw, f32 pitch, f32 speed, f32 rot, f32 rotVel,
                          f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity, f32 life, f32 delay, u8 r, u8 g, u8 b,
                          u8 tex, u8 layer, s32 flags) __asm__("EftWaterDrop_Spawn");


extern void EftWaterRing_Spawn_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 rot, f32 size, f32 sizeVel, f32 sizeDamp,
                          f32 alphaMax, f32 time, f32 delay, u8 r, u8 g, u8 b, u8 tex, u8 layer, s32 flags) __asm__("EftWaterRing_Spawn");


extern void EftWaterSpray_Spawn_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 dist, f32 height, f32 yaw, f32 pitch, f32 roll,
                          f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity,
                          f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex, u8 layer,
                          s32 flags) __asm__("EftWaterSpray_Spawn");


extern void EftWaterMist_Spawn_e(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 radius, f32 height, f32 yaw, f32 yawVel,
                          f32 yawDamp, f32 pitch, f32 roll, f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel,
                          f32 sizeDamp, f32 gravity, f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g,
                          u8 b, u8 tex, u8 layer) __asm__("EftWaterMist_Spawn");
# 158 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
typedef struct EftBattleWork {
    u8 unk0[0x19F0];
    u64 flags;
} EftBattleWork;
extern EftBattleWork *Battle_GetWork(void);

extern EftEVec D_002C3630;

extern EftTransPart *EftBurst_AllocPtcl(void);
extern void EftBurst_InitSpark(EftTransPart *part, s32 idx);
extern void EftBurst_InitStreak(EftTransPart *part);
extern void EftBurst_InitFlash(EftTransPart *part);
extern void EftBurst_InitRing(EftTransPart *part);
extern void EftBurst_InitGlow(EftTransPart *part);
extern void EftBurst_InitDebris(EftTransPart *part);
extern s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);

extern f32 EftStage_GetTintScale(void);
extern void EftMath_MtxFromDir(Mtx44 *out, Vec4 *dir, f32 angle);
extern void Mtx_MulVec4(Vec4 *out, Mtx44 *mtx, Vec4 *v);


typedef struct EftSteamScr {
               s32 x;
               s32 y;
               s32 z;
               s32 unkC;
} EftSteamScr;
extern void Vu0Cur_ProjectPoints(EftSteamScr *out, Vec4 *in, s32 count);


typedef struct EftSteamXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftSteamXyzf;


typedef struct EftSteamPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               u8 rgba[4];
               f32 q;
               struct {
                   f32 s;
                   f32 t;
                   EftSteamXyzf xyz;
    } v[4];
               u64 pad;
} EftSteamPkt;


typedef struct EftCommonRes {
    u8 unk0[0x34];
    s32 * __ptr32 __uptr transition;
} EftCommonRes;
extern EftCommonRes * __ptr32 __uptr gCommonRes;


void *EftSteam_Create(EftSteamArg *arg) {
    if (gEftSteam == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftSteam->list, &gEftSteamClass, arg);
}


void EftSteam_Stop(EftSteamTask *task) {
    if (task != 0 && task->cls->update == (void (* __ptr32 __uptr )(void *))EftSteam_Update && !((u8)((task)->flags & 1))) {
        ((EftSteamWork * __ptr32 __uptr )task->work)->flags |= 2;
    }
}


void EftSteam_SetPaused(EftSteamTask *task, s32 paused) {
    if (task != 0 && task->cls->update == (void (* __ptr32 __uptr )(void *))EftSteam_Update && !((u8)((task)->flags & 1))) {
        EftSteamWork * __ptr32 __uptr work = task->work;

        if (paused) {
            work->flags |= 1;
        } else {
            work->flags &= ~1;
        }
    }
}


EftSteamWork *EftSteam_GetWork(EftSteamTask *task) {
    if (task == 0) {
        return 0;
    }
    if (!(task->cls->update == (void (* __ptr32 __uptr )(void *))EftSteam_Update)) {
        return 0;
    }
    if (((u8)((task)->flags & 1))) {
        return 0;
    }
    return task->work;
}


void EftSteam_SetPos(EftSteamTask *task, Vec4 *pos) {
    if (task != 0 && task->cls->update == (void (* __ptr32 __uptr )(void *))EftSteam_Update && !((u8)((task)->flags & 1))) {
        Vec4_Copy(task->work, pos);
    }
}


void EftSteamMgr_Init(void *task) {
    EftSteamArg arg;
    s32 * __ptr32 __uptr stage;
    s32 count;
    EftStageMarker * __ptr32 __uptr base;
    EftStageMarker * __ptr32 __uptr marker;
    s32 i;

    stage = (s32 * __ptr32 __uptr )BtlScene_GetStageData();
    count = BtlStage_GetFxResC();
    gEftSteam = ({ __auto_type __r2l1 = (sizeof(EftSteamShared)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftSteam, 0, sizeof(EftSteamShared));
    gEftSteam->list = ({ __auto_type __r2l3 = (sizeof(EftSteamWork)); __auto_type __r2l4 = (count + BtlStage_GetFxResA()); __auto_type __r2l5 = (task); BtlTask_CreateChildList(__r2l5, __r2l4, __r2l3); });
    ({ __auto_type __r2l6 = (BtlScene_GetPackEntry(stage, 0x12)); __auto_type __r2l7 = (&gEftSteam->tex); EftTexSet_Load8(__r2l7, __r2l6); });
    base = BtlStage_GetFxResC2();
    if (base != 0) {
        for (i = 0; i < count; i++) {
            marker = &base[i];
            memset(&arg, 0, sizeof(EftSteamArg));
            arg.pos.x = marker->pos[0];
            arg.pos.y = marker->pos[1];
            arg.pos.z = marker->pos[2];
            arg.pos.w = 0x800000p-23f;
            arg.dir.x = 0x0p0f;
            arg.dir.y = (-0x800000p-23f);
            arg.dir.z = 0x0p0f;
            arg.dir.w = 0x800000p-23f;
            arg.color.x = marker->color[0];
            arg.color.y = marker->color[1];
            arg.color.z = marker->color[2];
            arg.color.w = marker->color[3];
            arg.speed = marker->speed;
            arg.accel = marker->accel;
            arg.size = marker->size;
            arg.life = marker->life;
            arg.posRange = 0x800000p-23f;
            arg.dirRange = 0x999999p-25f;
            arg.speedRange = 0x800000p-23f;
            arg.sizeRange = 0x800000p-24f;
            arg.lifeRange = 5;
            EftSteam_Create(&arg);
        }
    }
}


void EftSteamMgr_Term(void) {
    ({ __auto_type __r2l8 = (gEftSteam); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l9, __r2l8); });
    gEftSteam = 0;
}


void EftSteamMgr_Update(void) {
    if (((void * __ptr32 __uptr * __ptr32 __uptr )gEftSteam->list)[1] != 0) {
        gEftSteam->tex.tex0 = EftVram_AddTex(&gEftSteam->tex.tex0, 1, 0);
    }
}


void EftSteam_Init(EftSteamTask *task, EftSteamArg *arg) {
    EftSteamWork * __ptr32 __uptr work = task->work;

    memset(work, 0, sizeof(EftSteamWork));
    work->arg = *arg;
    work->tex = &gEftSteam->tex;
}


void EftSteam_Term(void) {
}


void EftSteam_Reset(void) {
}


void EftSteam_Update(EftSteamTask *task) {
    EftSteamWork * __ptr32 __uptr work = task->work;

    if (!(work->flags & (1 | 2))) {
        if (work->flags & 4) {
            EftSteam_Emit(work);
        }
    }
    if ((work->flags & 2) && work->count <= 0) {
        BtlTask_SetDead(task);
        return;
    }
    EftSteam_MoveParts(work);
    work->flags |= 4;
}


void EftSteam_Draw(EftSteamTask *task) {
    EftSteamWork * __ptr32 __uptr work = task->work;

    if (!(gBtlStage->flags & 1)) {
        if (EftStage_IsDrawOn()) {
            Vu0Cur_Push();
            Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
            EftSteam_DrawParts(work, work->tex->tex0);
            Vu0Cur_Pop();
        }
    }
}


EftSteamPart *EftSteam_FindFreePart(EftSteamPart *part) {
    s32 i;

    for (i = 0; i < 32; i++, part++) {
        if (part->life == 0) {
            return part;
        }
    }
    return 0;
}


void EftSteam_Emit(EftSteamWork *work) {
    Mtx44 cam;
    Vec4 toCam;
    Vec4 side;
    EftSteamPart * __ptr32 __uptr part = EftSteam_FindFreePart(work->part);
    EftEVec up = {0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f};

    if (part != 0) {
        Mtx_InverseRT(&cam, &gBtlCamView->world2view2);
        Vec4_Sub(&toCam, (Vec4 * __ptr32 __uptr )cam.m[3], (Vec4 * __ptr32 __uptr )&work->arg.pos);
        Vec3_Normalize(&toCam, &toCam);
        Vec3_Cross(&side, (Vec4 * __ptr32 __uptr )&up, &toCam);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&part->pos, (Vec4 * __ptr32 __uptr )&work->arg.pos);
        part->pos.x += side.x * Rand_FloatRange(-work->arg.posRange, work->arg.posRange);
        part->pos.z += side.z * Rand_FloatRange(-work->arg.posRange, work->arg.posRange);
        part->pos.w = 0x800000p-23f;
        toCam.x *= Rand_FloatRange(-work->arg.dirRange, work->arg.dirRange);
        toCam.z *= Rand_FloatRange(-work->arg.dirRange, work->arg.dirRange);
        Vec4_Set((Vec4 * __ptr32 __uptr )&part->dir, toCam.x, (-0x800000p-23f), toCam.z, 0x800000p-23f);
        Vec3_Normalize((Vec4 * __ptr32 __uptr )&part->dir, (Vec4 * __ptr32 __uptr )&part->dir);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&part->color, (Vec4 * __ptr32 __uptr )&work->arg.color);
        part->accel = work->arg.accel;
        part->speed = work->arg.speed + Rand_FloatRange(-work->arg.speedRange, work->arg.speedRange);
        part->size = work->arg.size + Rand_FloatRange(-work->arg.sizeRange, work->arg.sizeRange);
        part->life = work->arg.life + (s32)Rand_FloatRange(-work->arg.lifeRange, work->arg.lifeRange);
        part->angle = Rand_FloatRange(0x0p0f, 0xc90fdap-21f);
        Vec3_Scale((Vec4 * __ptr32 __uptr )&part->vel, (Vec4 * __ptr32 __uptr )&part->dir, part->speed);
        work->count++;
    }
}


void EftSteam_MoveParts(EftSteamWork *work) {
    s32 i;
    EftSteamPart * __ptr32 __uptr part = work->part;

    if (!BtlScene_IsTimeStopped()) {
        for (i = 0; i < 32; i++, part++) {
            if (part->life != 0) {
                Vec3_Add((Vec4 * __ptr32 __uptr )&part->pos, (Vec4 * __ptr32 __uptr )&part->pos, (Vec4 * __ptr32 __uptr )&part->vel);
                part->vel.y += part->accel;
                part->life--;
                if (part->life < 0) {
                    part->life = 0;
                    work->count--;
                }
            }
        }
    }
}


void EftSteam_DrawParts(EftSteamWork *work, u64 tex0) {
    s32 i;
    EftSteamPart * __ptr32 __uptr part = work->part;

    for (i = 0; i < 32; i++, part++) {
        if (part->life != 0) {
            EftSteam_DrawQuad(&part->color, &part->pos, 0x800000p-18f, 0x800000p-18f, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 1, tex0, part->size,
                             part->angle);
        }
    }
}


static inline void EftSteam_OtAdd(OtPrim *p, s32 z, s32 layer) {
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


static inline s32 EftSteam_IsClipped(s32 x, s32 y, s32 z) {
    s32 r = 1;

    if (z > 0 && x <= 0xFFEF && x > 0) {
        if (y <= 0xFFEF) {
            r = y < 1;
        }
    }
    return r;
}



void EftSteam_DrawQuad(EftEVec *color, EftEVec *pos, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, s32 prio, u64 tex0,
                      f32 size, f32 angle) {
    EftSteamScr scr[4];
    Vec4 corner[4];
    Vec4 toCam;
    Mtx44 mtx;
    f32 tint;
    f32 hh;
    f32 hw;
    s32 i;
    EftSteamPkt * __ptr32 __uptr p;
    u64 prim;

    tint = EftStage_GetTintScale();
    if (angle > 0xc90fdap-22f) {
        angle -= 0xc90fdap-21f;
    } else if (angle < (-0xc90fdap-22f)) {
        angle += 0xc90fdap-21f;
    }
    hw = w * size;
    hh = h * size;
    hh *= 0x800000p-27f;
    hw *= 0x800000p-27f;
    Vec4_Sub(&toCam, &gBtlCamView->pos, (Vec4 * __ptr32 __uptr )pos);
    Vec3_Normalize(&toCam, &toCam);
    EftMath_MtxFromDir(&mtx, &toCam, angle);
    Vec4_Set(&corner[0], -hw, -hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[1], hw, -hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[2], -hw, hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], hw, hh, 0x0p0f, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&corner[i], &mtx, &corner[i]);
        Vec3_Add(&corner[i], &corner[i], (Vec4 * __ptr32 __uptr )pos);
        corner[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPoints(scr, corner, 4);
    if (EftSteam_IsClipped(scr[0].x, scr[0].y, scr[0].z)) {
        return;
    }
    if (EftSteam_IsClipped(scr[1].x, scr[1].y, scr[1].z)) {
        return;
    }
    if (EftSteam_IsClipped(scr[2].x, scr[2].y, scr[2].z)) {
        return;
    }
    if (EftSteam_IsClipped(scr[3].x, scr[3].y, scr[3].z)) {
        return;
    }
    prim = 0x54;
    p = (EftSteamPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->tag = 0x20000007;
    p->vif1 = 0x50000007;
    p->tex0 = tex0;
    p->prim = prim;
    p->vif0 = 0x10000000;
    p->gif0 = 0xC400000000008001;
    p->gif1 = 0xF42424242160;
    p->next = 0;
    p->rgba[0] = (u32)(color->x * tint);
    p->rgba[1] = (u32)(color->y * tint);
    p->rgba[2] = (u32)(color->z * tint);
    p->rgba[3] = (u32)color->w;
    p->q = 0x800000p-23f;
    p->v[0].s = u0;
    p->v[0].t = v0;
    p->v[1].s = u1;
    p->v[1].t = v0;
    p->v[2].s = u0;
    p->v[2].t = v1;
    p->v[3].s = u1;
    p->v[3].t = v1;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    EftSteam_OtAdd((OtPrim * __ptr32 __uptr )p, scr[0].z >> 8, prio);
}


s32 EftWater_GetSurfaceY(f32 *y) {
    BtlStage_GetWaterLevel(y);
    return 1;
}


s32 EftWater_SetWake(s32 objId, u8 off) {
    EftWaterWake * __ptr32 __uptr wake;

    if (gEftDust == 0) {
        return 0;
    }
    if (Battle_IsSplitScreen()) {
        return 0;
    }
    wake = &gEftDust->wake[objId];
    switch (off) {
    case 0:
        if (wake->on != 0) {
            break;
        }
        wake->objId = objId;
        wake->on = 1;
        goto reset;
    case 1:
        if (wake->on == 0) {
            break;
        }
        wake->on = 0;
    reset:
        wake->frame = 0;
        break;
    }
    return 1;
}


s32 EftWater_AddBlastTrail(s32 objId, EftWaterBlast *rec) {
    if (gEftDust == 0) {
        return 0;
    }
    if (Battle_IsSplitScreen()) {
        return 0;
    }
    EftWaterTrail_Spawn_e(&gEftDust->trailList[0], &gEftDust->trailList[1], objId, rec);
    return 1;
}






extern int PortStages_GrandTournamentIsland(void);
extern int Battle_GetStage(void);
static int IslandWaterStage(void) {
    int id = PortStages_GrandTournamentIsland();
    return id >= 0 && Battle_GetStage() == id;
}
s32 EftWater_AddSplashFor(s32 objId, EftEVec pos, u8 kind, f32 speed) {
    Vec4 at;
    f32 level;
    f32 raw = speed;
    f32 scale;

    if (gEftDust == 0) {
        return 0;
    }
    if (Battle_IsSplitScreen() && !IslandWaterStage()) {
        return 0;
    }
    Vec4_Copy(&at, (Vec4 * __ptr32 __uptr )&pos);
    if (EftWater_GetSurfaceY(&level)) {
        at.y = level + (-0x800000p-23f);
    }
    if (IslandWaterStage()) {
        raw = Port_fabsf(raw);
        if (raw < 0x800000p-22f) raw = 0x800000p-22f;
    }
    speed = Port_sqrtf(raw);
    scale = speed * 0xa8f5c2p-25f;
    switch (kind) {
    case 0:
        ({ __auto_type __r2l10 = (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * scale); __auto_type __r2l11 = (*(EftEVec * __ptr32 __uptr )&at); __auto_type __r2l12 = (&gEftDust->splashList[1]); __auto_type __r2l13 = (&gEftDust->splashList[0]); EftWater_AddSplash(__r2l13, __r2l12, __r2l11, 7, 4, 3, 2, __r2l10); });
        break;
    case 1:
        EftWater_AddSplash(&gEftDust->splashList[0], &gEftDust->splashList[1], *(EftEVec * __ptr32 __uptr )&at, 4, 3, 2, 2, scale * 0xccccccp-24f);
        break;
    case 2:
        ({ __auto_type __r2l14 = (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * scale * 0x999999p-23f); __auto_type __r2l15 = (*(EftEVec * __ptr32 __uptr )&at); __auto_type __r2l16 = (&gEftDust->splashList[1]); __auto_type __r2l17 = (&gEftDust->splashList[0]); EftWater_AddSplash(__r2l17, __r2l16, __r2l15, 7, 4, 3, 2, __r2l14); });
        break;
    }
    return 1;
}



void IslandWaterRingSplash(int actor, float x, float y, float z, float speed) {
    EftEVec at = {x, y, z, 0x800000p-23f};
    EftWater_AddSplashFor(actor, at, 0, speed);
}

s32 EftWater_AddSplashAt(EftEVec pos, f32 scale) {
    Vec4 at;
    f32 level;

    if (gEftDust == 0) {
        return 0;
    }
    if (Battle_IsSplitScreen()) {
        return 0;
    }
    Vec4_Copy(&at, (Vec4 * __ptr32 __uptr )&pos);
    if (EftWater_GetSurfaceY(&level)) {
        at.y = level + (-0x800000p-23f);
    }
    EftWater_AddSplash(&gEftDust->splashList[0], &gEftDust->splashList[1], *(EftEVec * __ptr32 __uptr )&at, 7, 4, 3, 2, scale);
    return 1;
}




s32 EftWater_AddBurst(s32 objId, s32 count, f32 delay) {
    EftEVec pos;
    f32 level = 0x0p0f;
    f32 y;
    f32 height;
    f32 yaw;
    f32 step;
    f32 radius;
    f32 speed;
    f32 gravity;
    f32 size;
    f32 sizeVel;
    f32 life;
    f32 pitch;
    f32 yawVel;
    f32 dist;
    s32 i;

    if (gEftDust == 0) {
        return 0;
    }
    if (Battle_IsSplitScreen()) {
        return 0;
    }
    EftWater_GetSurfaceY(&level);
    if (BtlCharApi_GetGroundY(objId) < level) {
        return 0;
    }
    BtlCharApi_GetPos(objId, (Vec4 * __ptr32 __uptr )&pos);
    if (EftWater_GetSurfaceY(&y)) {
        pos.y = y + (-0x800000p-23f);
    }
    height = 0xe00000p-21f * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
    step = 0xb40000p-15f / count;
    yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
    for (i = 0; i < count; i++) {
        radius = 0xa00000p-20f;
        speed = 0xc80000p-19f;
        gravity = 0x999999p-22f;
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-23f + 0x800000p-23f;
        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-23f + 0xb33333p-22f;
        life = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-25f + 0xccccccp-25f;
        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xc80000p-18f;
        yawVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-21f + 0xe00000p-20f;
        radius *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        ({ __auto_type __r2l18 = (delay); __auto_type __r2l19 = (life); __auto_type __r2l20 = (0xc00000p-23f); __auto_type __r2l21 = (0x800000p-23f); __auto_type __r2l22 = (gravity); __auto_type __r2l23 = ((-0xa00000p-21f)); __auto_type __r2l24 = (sizeVel); __auto_type __r2l25 = (size); __auto_type __r2l26 = (speed); __auto_type __r2l27 = (0xc00000p-24f); __auto_type __r2l28 = (0xe66666p-24f); __auto_type __r2l29 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l30 = (pitch); __auto_type __r2l31 = ((-0xe00000p-21f)); __auto_type __r2l32 = (yawVel); __auto_type __r2l33 = (yaw + step * i); __auto_type __r2l34 = (height); __auto_type __r2l35 = (radius); __auto_type __r2l36 = (pos); __auto_type __r2l37 = (&gEftDust->mistList[1]); __auto_type __r2l38 = (&gEftDust->mistList[0]); EftWaterMist_Spawn_e(__r2l38, __r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24, __r2l23, __r2l22, __r2l21, __r2l20, __r2l19, __r2l18, 0x8C, 0x8C, 0x8C, 3, 0); });
    }
    step = 0xb40000p-16f;
    dist = 0x0p0f;
    size = (BtlCharApi_GetHeight(objId) * 0xccccccp-28f) * dist;
    ({ __auto_type __r2l39 = (delay); __auto_type __r2l40 = (0x999999p-23f); __auto_type __r2l41 = (0xe00000p-17f); __auto_type __r2l42 = ((-0xc00000p-19f)); __auto_type __r2l43 = ((BtlCharApi_GetHeight(objId) * 0xccccccp-28f) * 0x800000p-20f); __auto_type __r2l44 = (size); __auto_type __r2l45 = (dist); __auto_type __r2l46 = (pos); __auto_type __r2l47 = (&gEftDust->ringList[1]); __auto_type __r2l48 = (&gEftDust->ringList[0]); EftWaterRing_Spawn_e(__r2l48, __r2l47, __r2l46, __r2l45, __r2l44, __r2l43, __r2l42, __r2l41, __r2l40, __r2l39, 0xFF, 0xFF, 0xFF, 2, 0, 0xD); });
    yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
    for (i = 0; i < 2; i++) {
        dist = 0x0p0f;
        gravity = 0x999999p-21f;
        speed = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0x8c0000p-18f;
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0x800000p-23f;
        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-22f + 0x900000p-21f;
        life = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0x999999p-24f;
        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xf00000p-19f;
        dist *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        ({ __auto_type __r2l49 = (delay); __auto_type __r2l50 = (life); __auto_type __r2l51 = (gravity); __auto_type __r2l52 = ((-0xa00000p-21f)); __auto_type __r2l53 = (sizeVel); __auto_type __r2l54 = (size); __auto_type __r2l55 = (0x0p0f); __auto_type __r2l56 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l57 = (speed); __auto_type __r2l58 = (pitch); __auto_type __r2l59 = (yaw + step * i); __auto_type __r2l60 = (pos); __auto_type __r2l61 = (&gEftDust->dropList[1]); __auto_type __r2l62 = (&gEftDust->dropList[0]); EftWaterDrop_Spawn_e(__r2l62, __r2l61, __r2l60, __r2l59, __r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, 0x80, 0x80, 0x80, 1, 0, 9); });
    }
    step = 0xb40000p-16f;
    yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
    for (i = 0; i < 2; i++) {
        dist = 0x0p0f;
        gravity = 0x999999p-21f;
        speed = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xf00000p-19f;
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0x800000p-22f;
        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0xa00000p-21f;
        life = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0xb33333p-24f;
        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xa00000p-18f;
        dist *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        ({ __auto_type __r2l63 = (delay); __auto_type __r2l64 = (life); __auto_type __r2l65 = (gravity); __auto_type __r2l66 = ((-0xa00000p-21f)); __auto_type __r2l67 = (sizeVel); __auto_type __r2l68 = (size); __auto_type __r2l69 = (0x0p0f); __auto_type __r2l70 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l71 = (speed); __auto_type __r2l72 = (pitch); __auto_type __r2l73 = (yaw + step * i); __auto_type __r2l74 = (pos); __auto_type __r2l75 = (&gEftDust->dropList[1]); __auto_type __r2l76 = (&gEftDust->dropList[0]); EftWaterDrop_Spawn_e(__r2l76, __r2l75, __r2l74, __r2l73, __r2l72, __r2l71, __r2l70, __r2l69, __r2l68, __r2l67, __r2l66, __r2l65, __r2l64, __r2l63, 0x8C, 0x8C, 0x8C, 4, 0, 0x105); });
    }
    return 1;
}



void EftWater_UpdateBlast(EftWaterBlast *rec) {
    Vec4 pos;
    Vec4 prev;
    Vec4 dir;
    EftEVec hit;
    f32 level = 0x0p0f;
    f32 dy = 0x800000p-23f;
    f32 scale;
    f32 size;
    u8 * __ptr32 __uptr wait;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (gEftDust == 0) {
        return;
    }
    if (rec->flags & 8) {
        return;
    }
    if (rec->task->flags & 0x004) {
        return;
    }
    if (rec->task->flags & 0x400) {
        return;
    }
    EftWater_GetSurfaceY(&level);
    if (BtlStage_GetId() == 12) {
        level += 0xa00000p-21f;
    }
    Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&rec->pos);
    Vec4_Copy(&prev, (Vec4 * __ptr32 __uptr )&rec->prevPos);
    if (rec->task->flags & 0x001) {
        Vec4_Sub(&dir, &prev, &pos);
        Vec3_Normalize(&dir, &dir);
        dir.x *= rec->radius;
        dir.y *= rec->radius;
        dir.z *= rec->radius;
        dir.w = dy;
        Vec4_Add(&prev, (Vec4 * __ptr32 __uptr )&rec->task->pos, &dir);
        Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )&rec->task->pos);
        rec->task->flags |= 0x400;
    }
    dy = __builtin_fabsf(pos.y - prev.y);
    if (dy > 0xa00000p-19f) {
        dy = 0xa00000p-19f;
    }
    scale = EftHit_GetRadiusA(rec) / 0xa00000p-21f;
    size = (dy * 0xccccccp-24f + (Port_Rand() / 0xffffffp7f * 0xc00000p-22f - 0xc00000p-23f)) * scale;
    if (pos.y >= level && prev.y <= level) {
        EftUtil_ClipSegToWater(&hit, &pos, &prev);
        if (rec->type == 0) {
            EftWater_AddSplashFor(rec->objId, hit, 1, size);
            BtlCharApi_PlaySoundAt((Vec4 * __ptr32 __uptr )&hit, 0, 0x3C, 0xc80000p-16f, 0xbb8000p-13f);
        } else if (rec->src != 0) {
            if ((u32)(rec->src->def[5] - 3) < 2) {
                if (rec->objId == 0) {
                    wait = &gEftDust->blastWait[0];
                } else {
                    wait = &gEftDust->blastWait[1];
                }
                if (*wait != 0) {
                    (*wait)--;
                } else {
                    EftWater_AddSplashFor(rec->objId, hit, 2, dy);
                    *wait = EftRec_GetDefClass(rec);
                }
            } else {
                EftWater_AddSplashFor(rec->objId, hit, 2, dy);
            }
        }
    } else if (pos.y <= level && level <= prev.y) {
        EftUtil_ClipSegToWater(&hit, &pos, &prev);
        if (rec->type == 0) {
            EftWater_AddSplashFor(rec->objId, hit, 1, size);
            BtlCharApi_PlaySoundAt((Vec4 * __ptr32 __uptr )&hit, 0, 0x3D, 0xc80000p-16f, 0xbb8000p-13f);
        } else if (rec->src != 0) {
            if ((u32)(rec->src->def[5] - 3) < 2) {
                if (rec->objId == 0) {
                    wait = &gEftDust->blastWait[0];
                } else {
                    wait = &gEftDust->blastWait[1];
                }
                if (*wait != 0) {
                    (*wait)--;
                } else {
                    EftWater_AddSplashFor(rec->objId, hit, 2, dy);
                    *wait = EftRec_GetDefClass(rec);
                }
            } else {
                EftWater_AddSplashFor(rec->objId, hit, 2, dy);
            }
        }
    } else if (rec->type != 0) {
        if (BtlStage_GetId() == 10) {
            if (pos.y > level && pos.y < level + 0xc00000p-20f) {
                EftWater_AddBlastTrail(rec->objId, rec);
            }
        } else {
            if (level - 0xc00000p-21f < pos.y && pos.y < level + 0xc00000p-20f) {
                EftWater_AddBlastTrail(rec->objId, rec);
            }
        }
    }
}
# 919 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
void EftWater_Init(void *task) {
    s32 * __ptr32 __uptr stage;

    if (gEftDust == 0) {
        gEftDust = ({ __auto_type __r2l77 = (sizeof(EftWater)); __auto_type __r2l78 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l78, __r2l77); });
        memset(gEftDust, 0, sizeof(EftWater));
    }
    if (gEftDust->wake == 0) {
        gEftDust->wake = ({ __auto_type __r2l79 = ((12 * sizeof(EftWaterWake))); __auto_type __r2l80 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l80, __r2l79); });
        memset(gEftDust->wake, 0, (12 * sizeof(EftWaterWake)));
    }
    if (gEftDust->splash == 0) {
        gEftDust->splash = ({ __auto_type __r2l81 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l81, 0x280); });
        memset(gEftDust->splash, 0, 0x280);
    }
    if (gEftDust->trailPool == 0) {
        gEftDust->trailPool = ({ __auto_type __r2l82 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l82, 0x21C); });
        memset(gEftDust->trailPool, 0, 0x21C);
    }
    if (gEftDust->dropPool == 0) {
        gEftDust->dropPool = ({ __auto_type __r2l83 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l83, 0x1A40); });
        memset(gEftDust->dropPool, 0, 0x1A40);
    }
    if (gEftDust->ringPool == 0) {
        gEftDust->ringPool = ({ __auto_type __r2l84 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l84, 0x960); });
        memset(gEftDust->ringPool, 0, 0x960);
    }
    if (gEftDust->sprayPool == 0) {
        gEftDust->sprayPool = ({ __auto_type __r2l85 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l85, 0x10E0); });
        memset(gEftDust->sprayPool, 0, 0x10E0);
    }
    if (gEftDust->mistPool == 0) {
        gEftDust->mistPool = ({ __auto_type __r2l86 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l86, 0x14A0); });
        memset(gEftDust->mistPool, 0, 0x14A0);
    }
    stage = (s32 * __ptr32 __uptr )BtlScene_GetStageData();
    if (BtlScene_GetPackEntrySize(stage, 0x12) > 0) {
        ({ __auto_type __r2l87 = (BtlScene_GetPackEntry(stage, 0x12)); __auto_type __r2l88 = (gEftDust->tex); EftTexSet_Load32(__r2l88, __r2l87); });
    } else {
        BtlTask_SetDead(task);
    }
}


void EftWater_Term(void) {
    if (gEftDust->mistPool != 0) {
        ({ __auto_type __r2l89 = (gEftDust->mistPool); __auto_type __r2l90 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l90, __r2l89); });
        gEftDust->mistPool = 0;
    }
    if (gEftDust->sprayPool != 0) {
        ({ __auto_type __r2l91 = (gEftDust->sprayPool); __auto_type __r2l92 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l92, __r2l91); });
        gEftDust->sprayPool = 0;
    }
    if (gEftDust->ringPool != 0) {
        ({ __auto_type __r2l93 = (gEftDust->ringPool); __auto_type __r2l94 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l94, __r2l93); });
        gEftDust->ringPool = 0;
    }
    if (gEftDust->dropPool != 0) {
        ({ __auto_type __r2l95 = (gEftDust->dropPool); __auto_type __r2l96 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l96, __r2l95); });
        gEftDust->dropPool = 0;
    }
    if (gEftDust->splash != 0) {
        ({ __auto_type __r2l97 = (gEftDust->splash); __auto_type __r2l98 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l98, __r2l97); });
        gEftDust->splash = 0;
    }
    if (gEftDust->trailPool != 0) {
        ({ __auto_type __r2l99 = (gEftDust->trailPool); __auto_type __r2l100 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l100, __r2l99); });
        gEftDust->trailPool = 0;
    }
    if (gEftDust->wake != 0) {
        ({ __auto_type __r2l101 = (gEftDust->wake); __auto_type __r2l102 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l102, __r2l101); });
        gEftDust->wake = 0;
    }
    if (gEftDust != 0) {
        ({ __auto_type __r2l103 = (gEftDust); __auto_type __r2l104 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l104, __r2l103); });
        gEftDust = 0;
    }
}


void EftWater_Update(void) {
    if (!BtlCharApi_IsInTechnique(0)) {
        gEftDust->blastWait[0] = 0;
    }
    if (!BtlCharApi_IsInTechnique(1)) {
        gEftDust->blastWait[1] = 0;
    }
    EftWater_UpdateWakes();
    EftWaterSplash_UpdateList_e(&gEftDust->splashList[0], &gEftDust->splashList[1]);
    EftWaterTrail_UpdateList_e(&gEftDust->trailList[0], &gEftDust->trailList[1]);
    EftWaterDrop_UpdateList_e(&gEftDust->dropList[0], &gEftDust->dropList[1]);
    EftWaterRing_UpdateList_e(&gEftDust->ringList[0], &gEftDust->ringList[1]);
    EftWaterSpray_UpdateList_e(&gEftDust->sprayList[0], &gEftDust->sprayList[1]);
    EftWaterMist_UpdateList_e(&gEftDust->mistList[0], &gEftDust->mistList[1]);
}


void EftWater_PostUpdate(void) {
    EftWater_UpdateTextures(1, 0);
}


void EftWater_Reset(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        EftWater_SetWake(i, 1);
    }
}


void EftWater_Draw(void) {
    if (!(gBtlStage->flags & 1)) {
        if (EftStage_IsDrawOn()) {
            if (BtlStage_IsReady()) {
                Vu0Cur_Push();
                Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
                Mtx_InverseRT(&gEftDust->camMtx, &gBtlCamView->world2view2);
                gEftDust->camMtx.m[3][0] = gEftDust->camMtx.m[3][1] = gEftDust->camMtx.m[3][2] = 0x0p0f;
                EftWaterSplash_DrawList_e(gEftDust->splashList[0]);
                EftWaterTrail_DrawList_e(gEftDust->trailList[0]);
                EftWaterRing_DrawList_e(gEftDust->ringList[0]);
                EftWaterSpray_DrawList_e(gEftDust->sprayList[0], D_002C3630);
                EftWaterDrop_DrawList_e(gEftDust->dropList[0], D_002C3630);
                EftWaterMist_DrawList_e(gEftDust->mistList[0]);
                Vu0Cur_Pop();
            }
        }
    }
}



void EftWater_UpdateWakes(void) {
    EftEVec pos;
    Vec4 dir;
    Vec4 delta;
    f32 y;
    f32 yaw;
    f32 height;
    f32 scale;
    f32 size;
    f32 sizeVel;
    f32 life;
    f32 pitch;
    f32 speed;
    f32 gravity;
    f32 puffYaw;
    f32 dist;
    EftWaterWake * __ptr32 __uptr wake;
    s32 n;
    s32 i;

    if (!(Battle_GetWork()->flags & 0x100)) {
        wake = gEftDust->wake;
        for (n = 0; n < 12; n++, wake++) {
            if (wake->on != 0) {
                BtlCharApi_GetPos(wake->objId, (Vec4 * __ptr32 __uptr )&pos);
                if (EftWater_GetSurfaceY(&y)) {
                    pos.y = y + (-0x800000p-23f);
                }
                BtlCharApi_GetDir(wake->objId, &dir);
                ({ __auto_type __r2l105 = (BtlCharApi_GetSpeed(wake->objId)); __auto_type __r2l106 = (&dir); __auto_type __r2l107 = (&delta); Vec3_Scale(__r2l107, __r2l106, __r2l105); });
                delta.y = 0x0p0f;
                scale = Port_sqrtf(Vec3_Length(&delta)) * 0x851eb8p-25f;
                if (scale < 0xe66666p-24f) {
                    scale *= 0xa66666p-24f;
                }
                yaw = Port_atan2f(dir.x, dir.z) * 0xb40000p-16f / 0xc90fdap-22f;
                height = 0xe00000p-21f * (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                if (!(wake->frame & 1)) {
                    for (i = 0; i < 2; i++) {
                        dist = 0x0p0f;
                        speed = 0xa00000p-18f;
                        gravity = 0xccccccp-21f;
                        size = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0x800000p-23f;
                        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0xa00000p-21f;
                        life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0x999999p-25f;
                        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xc80000p-18f;
                        speed *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                        sizeVel *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                        gravity *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                        ({ __auto_type __r2l108 = (0x0p0f); __auto_type __r2l109 = (life); __auto_type __r2l110 = (0xc00000p-23f); __auto_type __r2l111 = (0x800000p-23f); __auto_type __r2l112 = (gravity); __auto_type __r2l113 = ((-0xa00000p-21f)); __auto_type __r2l114 = (sizeVel); __auto_type __r2l115 = (size); __auto_type __r2l116 = (speed); __auto_type __r2l117 = (0x999999p-24f); __auto_type __r2l118 = (0xccccccp-24f); __auto_type __r2l119 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l120 = (pitch); __auto_type __r2l121 = (yaw - 0xf00000p-18f + i * 0xf00000p-17f); __auto_type __r2l122 = (height); __auto_type __r2l123 = (dist); __auto_type __r2l124 = (pos); __auto_type __r2l125 = (&gEftDust->sprayList[1]); __auto_type __r2l126 = (&gEftDust->sprayList[0]); EftWaterSpray_Spawn_e(__r2l126, __r2l125, __r2l124, __r2l123, __r2l122, __r2l121, __r2l120, __r2l119, __r2l118, __r2l117, __r2l116, __r2l115, __r2l114, __r2l113, __r2l112, __r2l111, __r2l110, __r2l109, __r2l108, 0x8C, 0x8C, 0x8C, 3, 0, 0x102); });
                    }
                } else {
                    dist = 0x0p0f;
                    speed = 0xa00000p-18f;
                    gravity = 0xccccccp-21f;
                    size = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0x800000p-23f;
                    sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0xa00000p-21f;
                    life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0x999999p-25f;
                    pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xc80000p-18f;
                    speed *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    sizeVel *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    gravity *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    ({ __auto_type __r2l127 = (0x0p0f); __auto_type __r2l128 = (life); __auto_type __r2l129 = (0xc00000p-23f); __auto_type __r2l130 = (0x800000p-23f); __auto_type __r2l131 = (gravity); __auto_type __r2l132 = ((-0xa00000p-21f)); __auto_type __r2l133 = (sizeVel); __auto_type __r2l134 = (size); __auto_type __r2l135 = (speed); __auto_type __r2l136 = (0x800000p-24f); __auto_type __r2l137 = (0xccccccp-24f); __auto_type __r2l138 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l139 = (pitch); __auto_type __r2l140 = (yaw - 0xf00000p-18f + (Port_Rand() % 2) * 0xf00000p-17f); __auto_type __r2l141 = (height); __auto_type __r2l142 = (dist); __auto_type __r2l143 = (pos); __auto_type __r2l144 = (&gEftDust->sprayList[1]); __auto_type __r2l145 = (&gEftDust->sprayList[0]); EftWaterSpray_Spawn_e(__r2l145, __r2l144, __r2l143, __r2l142, __r2l141, __r2l140, __r2l139, __r2l138, __r2l137, __r2l136, __r2l135, __r2l134, __r2l133, __r2l132, __r2l131, __r2l130, __r2l129, __r2l128, __r2l127, 0x8C, 0x8C, 0x8C, 3, 0, 0x102); });
                }
                if (!(wake->frame & 1)) {
                    speed = 0xb40000p-17f;
                    size = 0x800000p-22f;
                    gravity = 0x900000p-20f;
                    sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xe00000p-22f + 0xd00000p-21f;
                    life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0xccccccp-25f;
                    pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xf00000p-18f;
                    speed *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    size *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    sizeVel *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    gravity *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    puffYaw = yaw - 0xf00000p-19f + (Port_Rand() % 2) * 0xf00000p-18f;
                    ({ __auto_type __r2l146 = (0x0p0f); __auto_type __r2l147 = (life); __auto_type __r2l148 = (gravity); __auto_type __r2l149 = ((-0xa00000p-21f)); __auto_type __r2l150 = (sizeVel); __auto_type __r2l151 = (size); __auto_type __r2l152 = (0x0p0f); __auto_type __r2l153 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l154 = (speed); __auto_type __r2l155 = (pitch); __auto_type __r2l156 = (puffYaw); __auto_type __r2l157 = (pos); __auto_type __r2l158 = (&gEftDust->dropList[1]); __auto_type __r2l159 = (&gEftDust->dropList[0]); EftWaterDrop_Spawn_e(__r2l159, __r2l158, __r2l157, __r2l156, __r2l155, __r2l154, __r2l153, __r2l152, __r2l151, __r2l150, __r2l149, __r2l148, __r2l147, __r2l146, 0x80, 0x80, 0x80, 4, 0, 0x106); });
                    speed = 0xdc0000p-18f;
                    size = 0x800000p-22f;
                    gravity = 0xe00000p-22f;
                    sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xe00000p-22f + 0xd00000p-21f;
                    life = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0x999999p-24f;
                    pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0x8c0000p-17f;
                    speed *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    size *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    sizeVel *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    gravity *= (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale));
                    ({ __auto_type __r2l160 = (0x0p0f); __auto_type __r2l161 = (life); __auto_type __r2l162 = (gravity); __auto_type __r2l163 = ((-0xa00000p-21f)); __auto_type __r2l164 = (sizeVel); __auto_type __r2l165 = (size); __auto_type __r2l166 = (0x0p0f); __auto_type __r2l167 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l168 = (speed); __auto_type __r2l169 = (pitch); __auto_type __r2l170 = (yaw); __auto_type __r2l171 = (pos); __auto_type __r2l172 = (&gEftDust->dropList[1]); __auto_type __r2l173 = (&gEftDust->dropList[0]); EftWaterDrop_Spawn_e(__r2l173, __r2l172, __r2l171, __r2l170, __r2l169, __r2l168, __r2l167, __r2l166, __r2l165, __r2l164, __r2l163, __r2l162, __r2l161, __r2l160, 0x80, 0x80, 0x80, 1, 0, 0xA); });
                }
                if (wake->frame % 3 == 0) {
                    size = (BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale)) * 0x0p0f;
                    ({ __auto_type __r2l174 = (0xccccccp-27f); __auto_type __r2l175 = (0x999999p-24f); __auto_type __r2l176 = (0xe00000p-17f); __auto_type __r2l177 = ((-0xc00000p-19f)); __auto_type __r2l178 = ((BtlCharApi_GetHeight(wake->objId) * 0xccccccp-28f * (scale)) * 0xa00000p-20f); __auto_type __r2l179 = (size); __auto_type __r2l180 = (0x0p0f); __auto_type __r2l181 = (pos); __auto_type __r2l182 = (&gEftDust->ringList[1]); __auto_type __r2l183 = (&gEftDust->ringList[0]); EftWaterRing_Spawn_e(__r2l183, __r2l182, __r2l181, __r2l180, __r2l179, __r2l178, __r2l177, __r2l176, __r2l175, __r2l174, 0xFF, 0xFF, 0xFF, 2, 0, 0xD); });
                }
                wake->frame++;
            }
        }
    }
}


EftWaterSplash *EftWater_AllocSplash(void) {
    s32 i;
    EftWaterSplash * __ptr32 __uptr splash = gEftDust->splash;

    for (i = 0; i < 10; i++, splash++) {
        if (splash->state == 0) {
            memset(splash, 0, sizeof(EftWaterSplash));
            return splash;
        }
    }
    return 0;
}


s32 EftWaterSplash_IsEmpty(EftWaterSplash *splash) {
    if (splash->dropList[0] != 0) {
        return 0;
    }
    if (splash->sprayList[0] != 0) {
        return 0;
    }
    return splash->ringList[0] == 0;
}



void EftWater_AddSplash(EftWaterSplash * __ptr32 __uptr *head, EftWaterSplash * __ptr32 __uptr *tail, EftEVec pos, s32 sprayA, s32 sprayB, s32 dropA,
                        s32 dropB, f32 scale) {
    EftWaterSplash * __ptr32 __uptr splash;
    f32 height;
    f32 yaw;
    f32 step;
    f32 spread;
    f32 dist;
    f32 speed;
    f32 gravity;
    f32 size;
    f32 sizeVel;
    f32 life;
    f32 pitch;
    s32 i;

    splash = EftWater_AllocSplash();
    if (splash != 0) {
        if (*head == 0) {
            *head = splash;
            splash->prev = 0;
            splash->next = 0;
        } else {
            splash->prev = *tail;
            splash->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = splash;
        }
        *tail = splash;
        Vec4_Copy((Vec4 * __ptr32 __uptr )&splash->pos, (Vec4 * __ptr32 __uptr )&pos);
        splash->state = 2;
        gEftDust->splashCount++;
        height = 0xe00000p-21f * scale;
        yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
        step = 0xb40000p-15f / sprayA;
        spread = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f;
        for (i = 0; i < sprayA; i++) {
            dist = 0x0p0f;
            speed = 0xa00000p-18f;
            gravity = 0xccccccp-21f;
            sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-22f + 0xb33333p-21f;
            life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0x800000p-24f;
            pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xc80000p-20f + 0xfa0000p-18f;
            speed *= scale;
            sizeVel *= scale;
            gravity *= scale;
            EftWaterSpray_Spawn_e(&splash->sprayList[0], &splash->sprayList[1], D_002C3630, dist, height, yaw + step * i, pitch,
                          0x0p0f, 0xccccccp-24f, 0xa66666p-24f, speed, 0x0p0f, sizeVel, (-0xa00000p-21f), gravity, spread + 0x800000p-23f, 0x999999p-23f, life, 0x0p0f, 0x8C,
                          0x8C, 0x8C, 3, 0, 0x102);
        }
        yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
        step = 0xb40000p-15f / sprayB;
        for (i = 0; i < sprayB; i++) {
            dist = 0x800000p-22f;
            speed = 0xa00000p-18f;
            gravity = 0xccccccp-21f;
            sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-21f + 0xc00000p-21f;
            life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0xccccccp-24f;
            pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xc80000p-20f + 0x910000p-17f;
            speed *= scale;
            sizeVel *= scale;
            gravity *= scale;
            EftWaterSpray_Spawn_e(&splash->sprayList[0], &splash->sprayList[1], D_002C3630, dist, height, yaw + step * i, pitch,
                          0x0p0f, 0xe66666p-24f, 0xc00000p-24f, speed, 0x0p0f, sizeVel, (-0xa00000p-21f), gravity, spread + 0x999999p-23f, 0xb33333p-24f, life, 0xccccccp-27f, 0x8C,
                          0x8C, 0x8C, 3, 0, 0x101);
        }
        yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
        step = 0xb40000p-15f / dropA;
        for (i = 0; i < dropA; i++) {
            size = 0x800000p-22f;
            gravity = 0xb00000p-20f;
            speed = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-18f + 0xdc0000p-17f;
            sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-21f + 0x800000p-20f;
            life = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-24f + 0xe66666p-24f;
            pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0x900000p-17f;
            speed *= scale;
            size *= scale;
            sizeVel *= scale;
            gravity *= scale;
            ({ __auto_type __r2l184 = (0x0p0f); __auto_type __r2l185 = (life); __auto_type __r2l186 = (gravity); __auto_type __r2l187 = ((-0xa00000p-21f)); __auto_type __r2l188 = (sizeVel); __auto_type __r2l189 = (size); __auto_type __r2l190 = (0x0p0f); __auto_type __r2l191 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l192 = (speed); __auto_type __r2l193 = (pitch); __auto_type __r2l194 = (yaw + step * i); __auto_type __r2l195 = (D_002C3630); __auto_type __r2l196 = (&splash->dropList[1]); __auto_type __r2l197 = (&splash->dropList[0]); EftWaterDrop_Spawn_e(__r2l197, __r2l196, __r2l195, __r2l194, __r2l193, __r2l192, __r2l191, __r2l190, __r2l189, __r2l188, __r2l187, __r2l186, __r2l185, __r2l184, 0x80, 0x80, 0x80, 4, 0, 0x106); });
        }
        yaw = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
        step = 0xb40000p-15f / dropB;
        for (i = 0; i < dropB; i++) {
            speed = 0xdc0000p-18f;
            size = 0x800000p-22f;
            gravity = 0xe00000p-22f;
            sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-21f + 0x800000p-20f;
            life = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-24f + 0xb33333p-23f;
            pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0x960000p-17f;
            speed *= scale;
            size *= scale;
            sizeVel *= scale;
            gravity *= scale;
            ({ __auto_type __r2l198 = (0x0p0f); __auto_type __r2l199 = (life); __auto_type __r2l200 = (gravity); __auto_type __r2l201 = ((-0xa00000p-21f)); __auto_type __r2l202 = (sizeVel); __auto_type __r2l203 = (size); __auto_type __r2l204 = (0x0p0f); __auto_type __r2l205 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l206 = (speed); __auto_type __r2l207 = (pitch); __auto_type __r2l208 = (yaw + step * i); __auto_type __r2l209 = (D_002C3630); __auto_type __r2l210 = (&splash->dropList[1]); __auto_type __r2l211 = (&splash->dropList[0]); EftWaterDrop_Spawn_e(__r2l211, __r2l210, __r2l209, __r2l208, __r2l207, __r2l206, __r2l205, __r2l204, __r2l203, __r2l202, __r2l201, __r2l200, __r2l199, __r2l198, 0x80, 0x80, 0x80, 1, 0, 0xA); });
        }
        EftWaterRing_Spawn_e(&splash->ringList[0], &splash->ringList[1], pos, 0x0p0f, scale * 0xa00000p-21f, scale * 0xc00000p-20f, (-0x800000p-21f), 0xc00000p-17f, 0xb33333p-23f, 0x0p0f,
                      0x80, 0x80, 0x80, 0, 0, 0xE);
        EftWaterRing_Spawn_e(&splash->ringList[0], &splash->ringList[1], pos, 0x0p0f, scale * 0x800000p-20f, scale * 0xc00000p-21f, (-0xc00000p-19f), 0xe00000p-17f, 0xc00000p-23f, 0x0p0f,
                      0xFF, 0xFF, 0xFF, 2, 0, 0xE);
        size = scale * 0xa00000p-20f;
        sizeVel = scale * 0x800000p-21f;
        EftWaterRing_Spawn_e(&splash->ringList[0], &splash->ringList[1], pos, 0x0p0f, size, sizeVel, (-0xc00000p-19f), 0xc00000p-17f, 0x999999p-23f, 0xe66666p-24f,
                      0xFF, 0xFF, 0xFF, 2, 0, 0xD);
        EftWaterRing_Spawn_e(&splash->ringList[0], &splash->ringList[1], pos, 0x0p0f, size, sizeVel, (-0xc00000p-19f), 0xb00000p-17f, 0x999999p-23f, 0x800000p-24f,
                      0xFF, 0xFF, 0xFF, 2, 0, 0xD);
    }
}
# 1326 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
# 1 "include/battle/eft_f.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_f.h" 2
# 16 "include/battle/eft_f.h"
typedef struct EftWaterVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) EftWaterVec;



typedef struct EftWaterVec2 {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) EftWaterVec2;


typedef struct EftWaterIVec {
               s32 x;
               s32 y;
               s32 z;
               s32 w;
} __attribute__((aligned(8))) EftWaterIVec;


typedef struct EftWaterClipVtx {
               EftWaterVec pos;
               EftWaterVec uv;
               EftWaterVec color;
} EftWaterClipVtx;

typedef struct EftWaterMtx {
               f32 m[4][4];
} __attribute__((aligned(16))) EftWaterMtx;
# 61 "include/battle/eft_f.h"
typedef struct EftWaterDrop {
               EftWaterVec pos;
               EftWaterVec base;
               EftWaterVec vel;
               f32 size;
               f32 sizeVel;
               f32 sizeDamp;
               f32 rot;
               f32 rotVel;
               f32 alpha;
               f32 alphaStep;
               f32 gravity;
               f32 t;
               f32 dt;
               f32 delay;
               u8 r;
               u8 g;
               u8 b;
               u8 tex;
               u8 layer;
               u8 unk61[3];
               s32 flags;
               struct EftWaterDrop * __ptr32 __uptr prev;
               struct EftWaterDrop * __ptr32 __uptr next;
} EftWaterDrop;


typedef struct EftWaterRing {
               EftWaterVec pos;
               f32 size;
               f32 sizeVel;
               f32 sizeDamp;
               f32 alpha;
               f32 alphaStep;
               f32 alphaMax;
               f32 rot;
               f32 fadeTime;
               f32 delay;
               u8 r;
               u8 g;
               u8 b;
               u8 tex;
               u8 layer;
               u8 unk39[3];
               s32 flags;
               struct EftWaterRing * __ptr32 __uptr prev;
               struct EftWaterRing * __ptr32 __uptr next;
               u8 unk48[8];
} EftWaterRing;


typedef struct EftWaterSpray {
               EftWaterVec pos;
               EftWaterVec base;
               EftWaterVec vel;
               EftWaterVec dir;
               f32 tilt;
               f32 tiltVel;
               f32 size;
               f32 sizeVel;
               f32 sizeDamp;
               f32 progress;
               f32 progressStep;
               f32 progressMax;
               f32 roll;
               f32 gravity;
               f32 nearScale;
               f32 widthScale;
               f32 t;
               f32 dt;
               f32 delay;
               u8 r;
               u8 g;
               u8 b;
               u8 tex;
               u8 layer;
               u8 unk81[3];
               s32 flags;
               struct EftWaterSpray * __ptr32 __uptr prev;
               struct EftWaterSpray * __ptr32 __uptr next;
} EftWaterSpray;


typedef struct EftWaterMist {
               EftWaterVec pos;
               EftWaterVec base;
               EftWaterVec dir;
               EftWaterVec vel;
               f32 radius;
               f32 tilt;
               f32 tiltVel;
               f32 size;
               f32 sizeVel;
               f32 sizeDamp;
               f32 progress;
               f32 progressStep;
               f32 progressMax;
               f32 yaw;
               f32 yawVel;
               f32 yawDamp;
               f32 roll;
               f32 gravity;
               f32 nearScale;
               f32 widthScale;
               f32 t;
               f32 dt;
               f32 delay;
               u8 r;
               u8 g;
               u8 b;
               u8 state;
               u8 fading;
               u8 tex;
               u8 layer;
               u8 unk93;
               s32 used;
               s32 live;
               struct EftWaterMist * __ptr32 __uptr prev;
               struct EftWaterMist * __ptr32 __uptr next;
               u8 unkA4[0xC];
} EftWaterMist;


typedef struct EftWaterTrail {
               s32 flags;
               EftWaterDrop * __ptr32 __uptr dropHead;
               EftWaterDrop * __ptr32 __uptr dropTail;
               EftWaterSpray * __ptr32 __uptr sprayHead;
               EftWaterSpray * __ptr32 __uptr sprayTail;
               EftWaterRing * __ptr32 __uptr ringHead;
               EftWaterRing * __ptr32 __uptr ringTail;
               struct EftWaterTrail * __ptr32 __uptr prev;
               struct EftWaterTrail * __ptr32 __uptr next;
} EftWaterTrail;


typedef struct EftWaterSplashView {
               EftWaterVec pos;
               s32 flags;
               EftWaterDrop * __ptr32 __uptr dropHead;
               EftWaterDrop * __ptr32 __uptr dropTail;
               EftWaterSpray * __ptr32 __uptr sprayHead;
               EftWaterSpray * __ptr32 __uptr sprayTail;
               EftWaterRing * __ptr32 __uptr ringHead;
               EftWaterRing * __ptr32 __uptr ringTail;
               struct EftWaterSplashView * __ptr32 __uptr prev;
               struct EftWaterSplashView * __ptr32 __uptr next;
} EftWaterSplashView;



typedef struct EftWaterView {
               u8 unk0[8];
               EftWaterTrail * __ptr32 __uptr trailPool;
               EftWaterDrop * __ptr32 __uptr dropPool;
               EftWaterRing * __ptr32 __uptr ringPool;
               EftWaterSpray * __ptr32 __uptr sprayPool;
               EftWaterMist * __ptr32 __uptr mistPool;
               s32 srcCount;
               s32 trailCount;
               s32 unk24;
               s32 trailFading;
               s32 dropCount;
               s32 ringCount;
               s32 sprayCount;
               s32 mistCount;
               u8 unk3C[0x34];
               EftWaterMtx billboard;
               struct {
                   u64 tex0;
                   u64 unk8;
    } tex[5];
} EftWaterView;


typedef struct EftWaterHitRec {
               u8 unk0[0x20];
               EftWaterVec pos;
               EftWaterVec prevPos;
} EftWaterHitRec;

extern EftWaterView * __ptr32 __uptr gEftDust_fDecl;

void EftWaterSplash_UpdateList(EftWaterSplashView * __ptr32 __uptr *head, EftWaterSplashView * __ptr32 __uptr *tail);
s32 EftWaterSplash_Update(EftWaterSplashView *src);
void EftWaterSplash_DrawList(EftWaterSplashView *src);
void EftWaterSplash_FadeOut(EftWaterSplashView *src);
EftWaterTrail *EftWaterTrail_Alloc(void);
s32 EftWaterTrail_IsEmpty(EftWaterTrail *trail);
void EftWaterTrail_Spawn(EftWaterTrail * __ptr32 __uptr *head, EftWaterTrail * __ptr32 __uptr *tail, s32 objId, EftWaterHitRec *hit);
void EftWaterTrail_UpdateList(EftWaterTrail * __ptr32 __uptr *head, EftWaterTrail * __ptr32 __uptr *tail);
s32 EftWaterTrail_Update(EftWaterTrail *trail);
void EftWaterTrail_DrawList(EftWaterTrail *trail);
void EftWaterTrail_FadeOut(EftWaterTrail *trail);

EftWaterDrop *EftWaterDrop_Alloc(void);
void EftWaterDrop_Spawn(EftWaterDrop * __ptr32 __uptr *head, EftWaterDrop * __ptr32 __uptr *tail, EftWaterVec pos, f32 yaw, f32 pitch, f32 speed, f32 rot, f32 rotVel, f32 size, f32 sizeVel, f32 sizeDamp,
                       f32 gravity, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                       u8 layer, s32 flags);
void EftWaterDrop_UpdateList(EftWaterDrop * __ptr32 __uptr *head, EftWaterDrop * __ptr32 __uptr *tail);
s32 EftWaterDrop_Update(EftWaterDrop *drop);
void EftWaterDrop_DrawList(EftWaterDrop *drop, EftWaterVec origin);
void EftWaterDrop_FadeOutList(EftWaterDrop *drop);

EftWaterRing *EftWaterRing_Alloc(void);
void EftWaterRing_Spawn(EftWaterRing * __ptr32 __uptr *head, EftWaterRing * __ptr32 __uptr *tail, EftWaterVec pos, f32 rot, f32 size, f32 sizeVel, f32 sizeDamp, f32 alphaMax, f32 time, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                       u8 layer, s32 flags);
void EftWaterRing_UpdateList(EftWaterRing * __ptr32 __uptr *head, EftWaterRing * __ptr32 __uptr *tail);
s32 EftWaterRing_Update(EftWaterRing *ring);
void EftWaterRing_DrawList(EftWaterRing *ring);
void EftWaterRing_FadeOutList(EftWaterRing *ring);

EftWaterSpray *EftWaterSpray_Alloc(void);
void EftWaterSpray_Spawn(EftWaterSpray * __ptr32 __uptr *head, EftWaterSpray * __ptr32 __uptr *tail, EftWaterVec pos, f32 dist, f32 height, f32 yaw, f32 pitch, f32 roll, f32 tilt, f32 tiltEnd,
                         f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity, f32 nearScale,
                         f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                         u8 layer, s32 flags);
void EftWaterSpray_UpdateList(EftWaterSpray * __ptr32 __uptr *head, EftWaterSpray * __ptr32 __uptr *tail);
s32 EftWaterSpray_Update(EftWaterSpray *spray);
void EftWaterSpray_DrawList(EftWaterSpray *spray, EftWaterVec origin);
void EftWaterSpray_FadeOutList(EftWaterSpray *spray);

EftWaterMist *EftWaterMist_Alloc(void);
void EftWaterMist_Spawn(EftWaterMist * __ptr32 __uptr *head, EftWaterMist * __ptr32 __uptr *tail, EftWaterVec pos, f32 radius, f32 height, f32 yaw, f32 yawVel, f32 yawDamp, f32 pitch, f32 roll,
                        f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity,
                        f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b,
                        u8 tex, u8 layer);
void EftWaterMist_UpdateList(EftWaterMist * __ptr32 __uptr *head, EftWaterMist * __ptr32 __uptr *tail);
s32 EftWaterMist_Update(EftWaterMist *mist);
void EftWaterMist_DrawList(EftWaterMist *mist);

s32 EftWater_IsOnScreen(EftWaterIVec v, s32 margin);
void EftWater_DrawBillboard(EftWaterVec *pos, EftWaterMtx *world2screen, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a,
                           u8 alphaRef, u64 *tex, u8 layer);
void EftWater_DrawGroundQuad(EftWaterVec *pos, EftWaterMtx *world2screen, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a,
                            u64 *tex, u8 layer);
void EftWater_DrawSprayQuad(EftWaterVec *pos, EftWaterMtx *orient, EftWaterMtx *world2screen, f32 roll, f32 size,
                            f32 near, f32 far, f32 width, u8 r, u8 g, u8 b, u8 a, u8 alphaRef, u64 *tex,
                            u8 layer);
void EftWater_UpdateTextures(s32 a0, s32 a1);
void EftWater_DrawClippedFan(EftWaterClipVtx *poly, s32 layer, u64 tex0);
# 1327 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c" 2
# 1336 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
typedef struct EftWaterBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftWaterBattleWork;

typedef struct EftWaterCamView {
                u8 unk0[0x140];
                EftWaterMtx world2screen;
} EftWaterCamView;





extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_sqrtf(f32 x);





extern void Vec4_Scale(EftWaterVec *dst, EftWaterVec *src, f32 scale);


extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);
extern f32 BtlCharApi_GetHeight(s32 objId);

extern s32 EftWater_GetSurfaceY(f32 *outY);

extern f32 EftMath_WrapAngle(f32 angle);
extern void Mtx_Copy(EftWaterMtx *dst, EftWaterMtx *src);

extern void Vec3_Lerp(EftWaterVec *out, EftWaterVec *up, EftWaterVec *dir, f32 angle);
extern void EftUtil_MakeFacingMtx(EftWaterMtx *out, EftWaterVec *rot, EftWaterVec *pos);





extern void Mtx_StoreIdentity(EftWaterMtx *m);

extern void Mtx_Mul(EftWaterMtx *dst, EftWaterMtx *a, EftWaterMtx *b);
extern void Mtx_RotateZ(EftWaterMtx *dst, EftWaterMtx *src, f32 angle);
extern void Mtx_RotateY(EftWaterMtx *dst, EftWaterMtx *src, f32 angle);
extern s32 Mtx_ProjectPoint(EftWaterIVec *out, EftWaterMtx *m, EftWaterVec *v);
extern void Mtx_ProjectPointsStq(EftWaterIVec *xyz, EftWaterVec *stq, EftWaterMtx *m, EftWaterVec *pos, EftWaterVec *uv,
                          s32 n);
extern void ClipVtx_SetArray(EftWaterClipVtx *out, EftWaterVec *pos, EftWaterVec *uv, EftWaterVec *color, s32 n);
extern s32 ClipPoly_ClipPlane(EftWaterClipVtx *poly, EftWaterVec *plane, s32 n);
extern void ClipPoly_ProjectCur(EftWaterIVec *xyz, EftWaterVec *stq, EftWaterClipVtx *poly, s32 n);
extern EftWaterVec *EftGfx_GetClipPlanes(void);
extern s32 EftUtil_IsCamUnderWater(void);



typedef struct EftWaterXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftWaterXyzf;

typedef struct EftWaterGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftWaterXyzf xyz;
} EftWaterGsVtx;

typedef struct EftWaterPktHead {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
} EftWaterPktHead;


typedef struct EftWaterRegPkt {
               EftWaterPktHead h;
               u64 data;
               u64 reg;
} EftWaterRegPkt;


typedef struct EftWaterSpritePkt {
               EftWaterPktHead h;
               u64 prim;
               u64 tex0;
               u8 rgba[4];
               f32 q;
               struct {
                   f32 s;
                   f32 t;
                   EftWaterXyzf xyz;
    } v[4];
               u64 pad;
} EftWaterSpritePkt;


typedef struct EftWaterQuadPkt {
               EftWaterPktHead h;
               u64 prim;
               u64 tex0;
               EftWaterGsVtx v[4];
} EftWaterQuadPkt;


typedef struct EftWaterTriPkt {
               EftWaterPktHead h;
               u64 prim;
               u64 tex0;
               EftWaterGsVtx v[3];
               u64 pad;
} EftWaterTriPkt;


static inline void EftWaterOt_Add(OtPrim *p, s32 z, s32 layer) {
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
# 1500 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
void EftWaterSplash_UpdateList(EftWaterSplashView * __ptr32 __uptr *head, EftWaterSplashView * __ptr32 __uptr *tail) {
    EftWaterSplashView * __ptr32 __uptr next;
    EftWaterSplashView * __ptr32 __uptr src;

    if (((EftWaterView * __ptr32 __uptr )gEftDust)->srcCount != 0) {
        if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
            next = *head;
            ((EftWaterView * __ptr32 __uptr )gEftDust)->unk24 = 0;
            while (next != 0) {
                s32 done;

                src = next;
                done = EftWaterSplash_Update(next);
                next = next->next;
                if (done) {
                    src->flags = 0;
                    if (src->prev == 0) {
                        *head = src->next;
                    } else {
                        src->prev->next = src->next;
                    }
                    if (src->next == 0) {
                        *tail = src->prev;
                    } else {
                        src->next->prev = src->prev;
                    }
                    src->prev = 0;
                    src->next = 0;
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->srcCount--;
                }
            }
        }
    }
}


s32 EftWaterSplash_Update(EftWaterSplashView *src) {
    EftWaterDrop_UpdateList(&src->dropHead, &src->dropTail);
    EftWaterSpray_UpdateList(&src->sprayHead, &src->sprayTail);
    EftWaterRing_UpdateList(&src->ringHead, &src->ringTail);
    return ((__typeof__(*(((s32 (* __ptr32 __uptr )(EftWaterSplashView *src))EftWaterSplash_IsEmpty))) *)(((s32 (* __ptr32 __uptr )(EftWaterSplashView *src))EftWaterSplash_IsEmpty)))(src) != 0;
}


void EftWaterSplash_DrawList(EftWaterSplashView *src) {
    EftWaterVec pos;
    f32 y;

    for (; src != 0; src = src->next) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&pos, &src->pos);
        if (EftWater_GetSurfaceY(&y)) {
            pos.y = y + (-0x800000p-23f);
        }
        EftWaterDrop_DrawList(src->dropHead, src->pos);
        EftWaterSpray_DrawList(src->sprayHead, src->pos);
        EftWaterRing_DrawList(src->ringHead);
    }
}


void EftWaterSplash_FadeOut(EftWaterSplashView *src) {
    if (!(src->flags & 0x040)) {
        EftWaterDrop_FadeOutList(src->dropHead);
        EftWaterRing_FadeOutList(src->ringHead);
        EftWaterSpray_FadeOutList(src->sprayHead);
        src->flags |= 0x040;
    }
}


EftWaterTrail *EftWaterTrail_Alloc(void) {
    EftWaterTrail * __ptr32 __uptr trail;
    s32 i;

    trail = ((EftWaterView * __ptr32 __uptr )gEftDust)->trailPool;
    for (i = 0; i < 15; i++, trail++) {
        if (trail->flags == 0) {
            memset(trail, 0, sizeof(EftWaterTrail));
            return trail;
        }
    }
    return 0;
}


s32 EftWaterTrail_IsEmpty(EftWaterTrail *trail) {
    if (trail->dropHead != 0) {
        return 0;
    }
    if (trail->sprayHead != 0) {
        return 0;
    }
    return trail->ringHead == 0;
}



void EftWaterTrail_Spawn(EftWaterTrail * __ptr32 __uptr *head, EftWaterTrail * __ptr32 __uptr *tail, s32 objId, EftWaterHitRec *hit) {
    EftWaterTrail * __ptr32 __uptr trail;
    EftWaterVec pos;
    EftWaterVec dir;
    EftWaterVec delta;
    f32 y;
    f32 yaw;
    f32 height;
    f32 scale;
    f32 size;
    f32 sizeVel;
    f32 life;
    f32 pitch;
    f32 speed;
    f32 gravity;
    f32 dropYaw;
    f32 dist;
    s32 i;

    trail = EftWaterTrail_Alloc();
    if (trail != 0) {
        if (*head == 0) {
            *head = trail;
            trail->prev = 0;
            trail->next = 0;
        } else {
            trail->prev = *tail;
            trail->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = trail;
        }
        *tail = trail;
        trail->flags = 0x002;
        ((EftWaterView * __ptr32 __uptr )gEftDust)->trailCount++;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&pos, &hit->pos);
        if (EftWater_GetSurfaceY(&y)) {
            pos.y = y + (-0x800000p-23f);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Sub)))(&delta, &hit->pos, &hit->prevPos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize)))(&dir, &delta);
        delta.y = 0x0p0f;
        scale = Port_sqrtf(((__typeof__(*(((f32 (* __ptr32 __uptr )(EftWaterVec *v))Vec3_Length))) *)(((f32 (* __ptr32 __uptr )(EftWaterVec *v))Vec3_Length)))(&delta)) * 0x851eb8p-25f;
        if (scale < 0xe66666p-24f) {
            scale *= 0xa66666p-24f;
        }
        yaw = Port_atan2f(dir.x, dir.z) * 0xb40000p-16f / 0xc90fdap-22f;
        height = 0xe00000p-21f * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        for (i = 0; i < 2; i++) {
            dist = 0x0p0f;
            speed = 0xa00000p-18f;
            gravity = 0xccccccp-21f;
            size = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0x800000p-23f;
            sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0xa00000p-21f;
            life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0x999999p-25f;
            pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xc80000p-18f;
            speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
            sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
            gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
            ({ __auto_type __r2l212 = (0x100 | 0x002); __auto_type __r2l213 = (0x0p0f); __auto_type __r2l214 = (life); __auto_type __r2l215 = (0xc00000p-23f); __auto_type __r2l216 = (0x800000p-23f); __auto_type __r2l217 = (gravity); __auto_type __r2l218 = ((-0xa00000p-21f)); __auto_type __r2l219 = (sizeVel); __auto_type __r2l220 = (size); __auto_type __r2l221 = (speed); __auto_type __r2l222 = (0x999999p-24f); __auto_type __r2l223 = (0xccccccp-24f); __auto_type __r2l224 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l225 = (pitch); __auto_type __r2l226 = (yaw - 0xf00000p-18f + i * 0xf00000p-17f); __auto_type __r2l227 = (height); __auto_type __r2l228 = (dist); __auto_type __r2l229 = (pos); __auto_type __r2l230 = (&trail->sprayTail); __auto_type __r2l231 = (&trail->sprayHead); EftWaterSpray_Spawn(__r2l231, __r2l230, __r2l229, __r2l228, __r2l227, __r2l226, __r2l225, __r2l224, __r2l223, __r2l222, __r2l221, __r2l220, __r2l219, __r2l218, __r2l217, __r2l216, __r2l215, __r2l214, __r2l213, 0x8C, 0x8C, 0x8C, 3, 0, __r2l212); });
        }
        speed = 0xb40000p-17f;
        size = 0x800000p-22f;
        gravity = 0x900000p-20f;
        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xe00000p-22f + 0xd00000p-21f;
        life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0xccccccp-25f;
        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0xf00000p-18f;
        speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        size *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        dropYaw = yaw - 0xf00000p-19f + (Port_Rand() % 2) * 0xf00000p-18f;
        ({ __auto_type __r2l232 = (0x100 | 0x004 | 0x002); __auto_type __r2l233 = (0x0p0f); __auto_type __r2l234 = (life); __auto_type __r2l235 = (gravity); __auto_type __r2l236 = ((-0xa00000p-21f)); __auto_type __r2l237 = (sizeVel); __auto_type __r2l238 = (size); __auto_type __r2l239 = (0x0p0f); __auto_type __r2l240 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l241 = (speed); __auto_type __r2l242 = (pitch); __auto_type __r2l243 = (dropYaw); __auto_type __r2l244 = (pos); __auto_type __r2l245 = (&trail->dropTail); __auto_type __r2l246 = (&trail->dropHead); EftWaterDrop_Spawn(__r2l246, __r2l245, __r2l244, __r2l243, __r2l242, __r2l241, __r2l240, __r2l239, __r2l238, __r2l237, __r2l236, __r2l235, __r2l234, __r2l233, 0x80, 0x80, 0x80, 4, 0, __r2l232); });
        speed = 0xdc0000p-18f;
        size = 0x800000p-22f;
        gravity = 0xe00000p-22f;
        sizeVel = ((f32)Port_Rand() / 0xffffffp7f) * 0xe00000p-22f + 0xd00000p-21f;
        life = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0x999999p-24f;
        pitch = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f + 0x8c0000p-17f;
        speed *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        size *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        gravity *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        ({ __auto_type __r2l247 = (0x008 | 0x002); __auto_type __r2l248 = (0x0p0f); __auto_type __r2l249 = (life); __auto_type __r2l250 = (gravity); __auto_type __r2l251 = ((-0xa00000p-21f)); __auto_type __r2l252 = (sizeVel); __auto_type __r2l253 = (size); __auto_type __r2l254 = (0x0p0f); __auto_type __r2l255 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l256 = (speed); __auto_type __r2l257 = (pitch); __auto_type __r2l258 = (yaw); __auto_type __r2l259 = (pos); __auto_type __r2l260 = (&trail->dropTail); __auto_type __r2l261 = (&trail->dropHead); EftWaterDrop_Spawn(__r2l261, __r2l260, __r2l259, __r2l258, __r2l257, __r2l256, __r2l255, __r2l254, __r2l253, __r2l252, __r2l251, __r2l250, __r2l249, __r2l248, 0x80, 0x80, 0x80, 1, 0, __r2l247); });
        size = 0x0p0f;
        sizeVel = 0xa00000p-20f;
        size *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        sizeVel *= (BtlCharApi_GetHeight(objId) * 0xccccccp-28f * (scale));
        EftWaterRing_Spawn(&trail->ringHead, &trail->ringTail, pos, 0x0p0f, size, sizeVel, (-0xc00000p-19f), 0xe00000p-17f, 0x999999p-24f, 0xccccccp-27f,
                          0xFF, 0xFF, 0xFF, 2, 0, 0x008 | 0x004 | 0x001);
    }
}


void EftWaterTrail_UpdateList(EftWaterTrail * __ptr32 __uptr *head, EftWaterTrail * __ptr32 __uptr *tail) {
    EftWaterTrail * __ptr32 __uptr next;
    EftWaterTrail * __ptr32 __uptr trail;

    if (((EftWaterView * __ptr32 __uptr )gEftDust)->trailCount != 0) {
        if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
            next = *head;
            ((EftWaterView * __ptr32 __uptr )gEftDust)->trailFading = 0;
            while (next != 0) {
                s32 done;

                trail = next;
                done = EftWaterTrail_Update(next);
                next = next->next;
                if (done) {
                    trail->flags = 0;
                    if (trail->prev == 0) {
                        *head = trail->next;
                    } else {
                        trail->prev->next = trail->next;
                    }
                    if (trail->next == 0) {
                        *tail = trail->prev;
                    } else {
                        trail->next->prev = trail->prev;
                    }
                    trail->prev = 0;
                    trail->next = 0;
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->trailCount--;
                }
                if ((u32)(((EftWaterView * __ptr32 __uptr )gEftDust)->trailCount - ((EftWaterView * __ptr32 __uptr )gEftDust)->trailFading) >= 6) {
                    EftWaterTrail_FadeOut(trail);
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->trailFading++;
                }
            }
        }
    }
}


s32 EftWaterTrail_Update(EftWaterTrail *trail) {
    EftWaterDrop_UpdateList(&trail->dropHead, &trail->dropTail);
    EftWaterSpray_UpdateList(&trail->sprayHead, &trail->sprayTail);
    EftWaterRing_UpdateList(&trail->ringHead, &trail->ringTail);
    return EftWaterTrail_IsEmpty(trail) != 0;
}


void EftWaterTrail_DrawList(EftWaterTrail *trail) {
    for (; trail != 0; trail = trail->next) {
        EftWaterDrop_DrawList(trail->dropHead, (*(EftWaterVec * __ptr32 __uptr )&D_002C3630));
        EftWaterSpray_DrawList(trail->sprayHead, (*(EftWaterVec * __ptr32 __uptr )&D_002C3630));
        EftWaterRing_DrawList(trail->ringHead);
    }
}


void EftWaterTrail_FadeOut(EftWaterTrail *trail) {
    if (!(trail->flags & 0x040)) {
        EftWaterDrop_FadeOutList(trail->dropHead);
        EftWaterRing_FadeOutList(trail->ringHead);
        EftWaterSpray_FadeOutList(trail->sprayHead);
        trail->flags |= 0x040;
    }
}


EftWaterDrop *EftWaterDrop_Alloc(void) {
    EftWaterDrop * __ptr32 __uptr drop;
    s32 i;

    drop = ((EftWaterView * __ptr32 __uptr )gEftDust)->dropPool;
    for (i = 0; i < 60; i++, drop++) {
        if (drop->flags == 0) {
            memset(drop, 0, sizeof(EftWaterDrop));
            return drop;
        }
    }
    return 0;
}


void EftWaterDrop_Spawn(EftWaterDrop * __ptr32 __uptr *head, EftWaterDrop * __ptr32 __uptr *tail, EftWaterVec pos, f32 yaw, f32 pitch, f32 speed, f32 rot, f32 rotVel, f32 size, f32 sizeVel, f32 sizeDamp,
                       f32 gravity, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                       u8 layer, s32 flags) {
    EftWaterDrop * __ptr32 __uptr drop;
    f32 angle;

    drop = EftWaterDrop_Alloc();
    if (drop != 0) {
        if (*head == 0) {
            *head = drop;
            drop->prev = 0;
            drop->next = 0;
        } else {
            drop->prev = *tail;
            drop->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = drop;
        }
        *tail = drop;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&drop->pos, &(*(EftWaterVec * __ptr32 __uptr )&D_002C3630));
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&drop->base, &pos);
        drop->rot = rot;
        drop->rotVel = rotVel;
        drop->size = size;
        drop->sizeVel = sizeVel;
        drop->sizeDamp = (sizeDamp == 0x0p0f) ? 0x0p0f : 0x800000p-23f / sizeDamp;
        drop->gravity = gravity * 0x9ce809p-20f;
        drop->dt = 0x888888p-28f;
        drop->delay = delay * 0xf00000p-19f;
        drop->r = r;
        drop->g = g;
        drop->b = b;
        drop->tex = tex;
        drop->layer = layer;
        drop->flags = flags;
        drop->t = 0x0p0f;
        angle = EftMath_WrapAngle(yaw * 0xc90fdap-22f / 0xb40000p-16f);
        drop->vel.x = Mathf_SinFast(angle);
        drop->vel.y = 0x0p0f;
        drop->vel.z = Mathf_CosFast(angle);
        angle = pitch * 0xc90fdap-22f / 0xb40000p-16f;
        drop->vel.w = 0x800000p-23f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize)))(&drop->vel, &drop->vel);
        drop->vel.x = drop->vel.x * speed * Mathf_CosFast(angle);
        drop->vel.y = -speed * Mathf_SinFast(angle);
        drop->vel.z = drop->vel.z * speed * Mathf_CosFast(angle);
        if (flags & 0x100) {
            drop->alpha = 0x0p0f;
            drop->alphaStep = 0x800000p-16f / (life * 0xf00000p-19f);
        } else {
            drop->alpha = 0x800000p-16f;
            drop->alphaStep = 0x800000p-16f / (life * 0xf00000p-19f);
        }
        ((EftWaterView * __ptr32 __uptr )gEftDust)->dropCount++;
    }
}


void EftWaterDrop_UpdateList(EftWaterDrop * __ptr32 __uptr *head, EftWaterDrop * __ptr32 __uptr *tail) {
    EftWaterDrop * __ptr32 __uptr next;
    EftWaterDrop * __ptr32 __uptr drop;

    if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
        next = *head;
        while (next != 0) {
            s32 done;

            drop = next;
            done = EftWaterDrop_Update(next);
            next = next->next;
            if (done) {
                drop->flags = 0;
                if (drop->prev == 0) {
                    *head = drop->next;
                } else {
                    drop->prev->next = drop->next;
                }
                if (drop->next == 0) {
                    *tail = drop->prev;
                } else {
                    drop->next->prev = drop->prev;
                }
                drop->prev = 0;
                drop->next = 0;
                ((EftWaterView * __ptr32 __uptr )gEftDust)->dropCount--;
            }
        }
    }
}


s32 EftWaterDrop_Update(EftWaterDrop *drop) {
    if (drop->flags & 0x001) {
        drop->delay -= 0x800000p-23f;
        if (drop->delay <= 0x0p0f) {
            drop->delay = 0x0p0f;
            drop->flags = (drop->flags & ~0x001) | 0x002;
        }
    }
    if (drop->flags & 0x002) {
        drop->pos.x = drop->base.x + drop->vel.x * drop->t;
        drop->pos.y = drop->base.y + drop->vel.y * drop->t + drop->gravity * drop->t * drop->t;
        drop->pos.z = drop->base.z + drop->vel.z * drop->t;
        drop->size += drop->sizeVel;
        drop->sizeVel += drop->sizeVel * drop->sizeDamp;
        drop->t += drop->dt;
        if (!(drop->flags & 0x040)) {
            if (drop->flags & 0x004) {
                drop->alpha += drop->alphaStep;
                if (drop->alpha >= 0x800000p-16f) {
                    drop->alpha = 0x800000p-16f;
                    if (drop->flags & 0x100) {
                        drop->flags |= 0x040;
                    }
                }
            } else if (drop->flags & 0x008) {
                drop->alpha -= drop->alphaStep;
                if (drop->alpha <= 0x0p0f) {
                    drop->alpha = 0x0p0f;
                    drop->flags |= 0x040;
                }
            }
        }
    }
    if (drop->flags & 0x040) {
        if (drop->flags & 0x100) {
            drop->alpha += drop->alphaStep;
            if (drop->alpha >= 0x800000p-16f) {
                drop->alpha = 0x800000p-16f;
                drop->flags |= 0x080;
            }
        } else if (drop->flags & 0x008) {
            drop->alpha -= drop->alphaStep;
            if (drop->alpha <= 0x0p0f) {
                drop->alpha = 0x0p0f;
                drop->flags |= 0x080;
            }
        }
    }
    if (drop->flags & 0x080) {
        return 1;
    }
    return 0;
}


void EftWaterDrop_DrawList(EftWaterDrop *drop, EftWaterVec origin) {
    EftWaterMtx world2screen;
    EftWaterVec pos;

    Mtx_Copy(&world2screen, &((EftWaterCamView * __ptr32 __uptr )gBtlCamView)->world2screen);
    for (; drop != 0; drop = drop->next) {
        if (drop->flags & 0x002) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&pos, &drop->pos, &origin);
            pos.w = 0x800000p-23f;
            if (drop->flags & 0x100) {
                EftWater_DrawBillboard(&pos, &world2screen, drop->size, drop->rot, drop->r, drop->g, drop->b, 0x60,
                                      (u32)drop->alpha, &((EftWaterView * __ptr32 __uptr )gEftDust)->tex[drop->tex].tex0, drop->layer);
            } else {
                EftWater_DrawBillboard(&pos, &world2screen, drop->size, drop->rot, drop->r, drop->g, drop->b,
                                      (u32)drop->alpha, 0, &((EftWaterView * __ptr32 __uptr )gEftDust)->tex[drop->tex].tex0, drop->layer);
            }
        }
    }
}


void EftWaterDrop_FadeOutList(EftWaterDrop *drop) {
    for (; drop != 0; drop = drop->next) {
        if (!(drop->flags & 0x040)) {
            if (drop->flags & 0x100) {
                drop->alphaStep = (0x800000p-16f - drop->alpha) / 0xbfffffp-22f;
            } else {
                drop->alphaStep = drop->alpha / 0xbfffffp-22f;
            }
            drop->flags |= 0x040;
        }
    }
}


EftWaterRing *EftWaterRing_Alloc(void) {
    EftWaterRing * __ptr32 __uptr ring;
    s32 i;

    ring = ((EftWaterView * __ptr32 __uptr )gEftDust)->ringPool;
    for (i = 0; i < 30; i++, ring++) {
        if (ring->flags == 0) {
            memset(ring, 0, sizeof(EftWaterRing));
            return ring;
        }
    }
    return 0;
}


void EftWaterRing_Spawn(EftWaterRing * __ptr32 __uptr *head, EftWaterRing * __ptr32 __uptr *tail, EftWaterVec pos, f32 rot, f32 size, f32 sizeVel, f32 sizeDamp, f32 alphaMax, f32 time, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                       u8 layer, s32 flags) {
    EftWaterRing * __ptr32 __uptr ring;

    ring = EftWaterRing_Alloc();
    if (ring != 0) {
        if (*head == 0) {
            *head = ring;
            ring->prev = 0;
            ring->next = 0;
        } else {
            ring->prev = *tail;
            ring->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = ring;
        }
        *tail = ring;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&ring->pos, &pos);
        ring->size = size;
        ring->sizeVel = sizeVel;
        ring->sizeDamp = (sizeDamp == 0x0p0f) ? 0x0p0f : 0x800000p-23f / sizeDamp;
        ring->rot = rot;
        ring->delay = delay * 0xf00000p-19f;
        ring->r = r;
        ring->g = g;
        ring->b = b;
        ring->tex = tex;
        ring->layer = layer;
        ring->flags = flags;
        if (flags & 0x004) {
            ring->alphaMax = alphaMax;
            ring->alpha = 0x0p0f;
            ring->fadeTime = time * 0xb33333p-24f;
            ring->alphaStep = alphaMax / (time * 0x999999p-25f * 0xf00000p-19f);
        } else if (flags & 0x008) {
            ring->fadeTime = time;
            ring->alpha = alphaMax;
            ring->alphaMax = 0x0p0f;
            ring->alphaStep = alphaMax / (time * 0xf00000p-19f);
        }
        ((EftWaterView * __ptr32 __uptr )gEftDust)->ringCount++;
    }
}


void EftWaterRing_UpdateList(EftWaterRing * __ptr32 __uptr *head, EftWaterRing * __ptr32 __uptr *tail) {
    EftWaterRing * __ptr32 __uptr next;
    EftWaterRing * __ptr32 __uptr ring;

    if (((EftWaterView * __ptr32 __uptr )gEftDust)->ringCount != 0) {
        if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
            next = *head;
            while (next != 0) {
                s32 done;

                ring = next;
                done = EftWaterRing_Update(next);
                next = next->next;
                if (done) {
                    ring->flags = 0;
                    if (ring->prev == 0) {
                        *head = ring->next;
                    } else {
                        ring->prev->next = ring->next;
                    }
                    if (ring->next == 0) {
                        *tail = ring->prev;
                    } else {
                        ring->next->prev = ring->prev;
                    }
                    ring->prev = 0;
                    ring->next = 0;
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->ringCount--;
                }
            }
        }
    }
}


s32 EftWaterRing_Update(EftWaterRing *ring) {
    f32 y;

    if (ring->flags & 0x001) {
        ring->delay -= 0x800000p-23f;
        if (ring->delay <= 0x0p0f) {
            ring->delay = 0x0p0f;
            ring->flags = (ring->flags | 0x002) & ~0x001;
        }
    }
    if (ring->flags & 0x002) {
        if (EftWater_GetSurfaceY(&y)) {
            ring->pos.y = y - 0x800000p-21f;
        }
        ring->size += ring->sizeVel;
        ring->sizeVel += ring->sizeVel * ring->sizeDamp;
        if (!(ring->flags & 0x040)) {
            if (ring->flags & 0x004) {
                ring->alpha += ring->alphaStep;
                if (ring->alpha >= ring->alphaMax) {
                    ring->alpha = ring->alphaMax;
                    ring->flags &= ~0x004;
                    if (ring->flags & 0x008) {
                        ring->alphaMax = 0x0p0f;
                        ring->alphaStep = ring->alpha / (ring->fadeTime * 0xf00000p-19f);
                    }
                }
            } else if (ring->flags & 0x008) {
                ring->alpha -= ring->alphaStep;
                if (ring->alpha <= ring->alphaMax) {
                    ring->alpha = ring->alphaMax;
                    ring->flags = (ring->flags & ~0x008) | 0x040;
                }
            }
        }
    }
    if (ring->flags & 0x040) {
        ring->alpha -= ring->alphaStep;
        if (ring->alpha <= 0x0p0f) {
            ring->alpha = 0x0p0f;
            ring->flags |= 0x080;
        }
    }
    if (ring->flags & 0x080) {
        return 1;
    }
    return 0;
}


void EftWaterRing_DrawList(EftWaterRing *ring) {
    EftWaterMtx world2screen;

    Mtx_Copy(&world2screen, &((EftWaterCamView * __ptr32 __uptr )gBtlCamView)->world2screen);
    for (; ring != 0; ring = ring->next) {
        if (ring->flags & 0x002) {
            EftWater_DrawGroundQuad(&ring->pos, &world2screen, ring->size, ring->rot, ring->r, ring->g, ring->b,
                                   (u32)ring->alpha, &((EftWaterView * __ptr32 __uptr )gEftDust)->tex[ring->tex].tex0, ring->layer);
        }
    }
}


void EftWaterRing_FadeOutList(EftWaterRing *ring) {
    for (; ring != 0; ring = ring->next) {
        if (!(ring->flags & 0x040)) {
            ring->flags |= 0x040;
            ring->alphaStep = ring->alpha / 0xbfffffp-22f;
        }
    }
}


EftWaterSpray *EftWaterSpray_Alloc(void) {
    EftWaterSpray * __ptr32 __uptr spray;
    s32 i;

    spray = ((EftWaterView * __ptr32 __uptr )gEftDust)->sprayPool;
    for (i = 0; i < 30; i++, spray++) {
        if (spray->flags == 0) {
            memset(spray, 0, sizeof(EftWaterSpray));
            return spray;
        }
    }
    return 0;
}


void EftWaterSpray_Spawn(EftWaterSpray * __ptr32 __uptr *head, EftWaterSpray * __ptr32 __uptr *tail, EftWaterVec pos, f32 dist, f32 height, f32 yaw, f32 pitch, f32 roll, f32 tilt, f32 tiltEnd,
                         f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity, f32 nearScale,
                         f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex,
                         u8 layer, s32 flags) {
    EftWaterSpray * __ptr32 __uptr spray;
    EftWaterVec offset;
    f32 angle;

    spray = EftWaterSpray_Alloc();
    if (spray != 0) {
        if (*head == 0) {
            *head = spray;
            spray->prev = 0;
            spray->next = 0;
        } else {
            spray->prev = *tail;
            spray->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = spray;
        }
        *tail = spray;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&spray->pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&spray->base, &pos);
        spray->base.y += height;
        spray->size = size;
        spray->sizeVel = sizeVel;
        spray->tilt = tilt;
        spray->tiltVel = (tiltEnd - tilt) / (life * 0xf00000p-19f);
        if (sizeDamp != 0x0p0f) {
            spray->sizeDamp = 0x800000p-23f / sizeDamp;
        } else {
            spray->sizeDamp = 0x0p0f;
        }
        spray->gravity = gravity * 0x9ce809p-20f;
        spray->nearScale = nearScale;
        spray->widthScale = widthScale;
        spray->dt = 0x888888p-28f;
        spray->delay = delay * 0xf00000p-19f;
        spray->roll = roll;
        spray->r = r;
        spray->g = g;
        spray->b = b;
        spray->tex = tex;
        spray->layer = layer;
        spray->flags = flags;
        spray->t = 0x0p0f;
        angle = EftMath_WrapAngle(yaw * 0xc90fdap-22f / 0xb40000p-16f);
        spray->dir.x = Mathf_SinFast(angle);
        spray->dir.y = 0x0p0f;
        spray->dir.z = Mathf_CosFast(angle);
        spray->dir.w = 0x800000p-23f;
        angle = pitch * 0xc90fdap-22f / 0xb40000p-16f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize)))(&spray->dir, &spray->dir);
        spray->vel.x = spray->dir.x * speed * Mathf_CosFast(angle);
        spray->vel.y = -speed * Mathf_SinFast(angle);
        spray->vel.z = spray->dir.z * speed * Mathf_CosFast(angle);
        Vec4_Scale(&offset, &spray->dir, dist);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&spray->base, &spray->base, &offset);
        spray->base.w = 0x800000p-23f;
        if (flags & 0x100) {
            spray->progress = 0x0p0f;
            spray->progressMax = 0xc00000p-17f;
            spray->progressStep = 0xc00000p-17f / (life * 0xccccccp-23f * 0xf00000p-19f);
        }
        ((EftWaterView * __ptr32 __uptr )gEftDust)->sprayCount++;
    }
}


void EftWaterSpray_UpdateList(EftWaterSpray * __ptr32 __uptr *head, EftWaterSpray * __ptr32 __uptr *tail) {
    EftWaterSpray * __ptr32 __uptr next;
    EftWaterSpray * __ptr32 __uptr spray;

    if (((EftWaterView * __ptr32 __uptr )gEftDust)->sprayCount != 0) {
        if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
            next = *head;
            while (next != 0) {
                s32 done;

                spray = next;
                done = EftWaterSpray_Update(next);
                next = next->next;
                if (done) {
                    spray->flags = 0;
                    if (spray->prev == 0) {
                        *head = spray->next;
                    } else {
                        spray->prev->next = spray->next;
                    }
                    if (spray->next == 0) {
                        *tail = spray->prev;
                    } else {
                        spray->next->prev = spray->prev;
                    }
                    spray->prev = 0;
                    spray->next = 0;
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->sprayCount--;
                }
            }
        }
    }
}


s32 EftWaterSpray_Update(EftWaterSpray *spray) {
    if (spray->flags & 0x001) {
        spray->delay -= 0x800000p-23f;
        if (spray->delay <= 0x0p0f) {
            spray->delay = 0x0p0f;
            spray->flags = (spray->flags | 0x002) & ~0x001;
        }
    }
    if (spray->flags & 0x002) {
        spray->pos.x = spray->base.x + spray->vel.x * spray->t;
        spray->pos.y = spray->base.y + spray->vel.y * spray->t + spray->gravity * spray->t * spray->t;
        spray->pos.z = spray->base.z + spray->vel.z * spray->t;
        spray->size += spray->sizeVel;
        spray->sizeVel += spray->sizeVel * spray->sizeDamp;
        spray->tilt += spray->tiltVel;
        spray->t += spray->dt;
        if (!(spray->flags & 0x040)) {
            if (spray->flags & 0x100) {
                spray->progress += spray->progressStep;
                if (spray->progress >= spray->progressMax) {
                    spray->progress = spray->progressMax;
                    spray->flags |= 0x040;
                }
            }
        }
    }
    if (spray->flags & 0x040) {
        if (spray->flags & 0x100) {
            spray->progress += spray->progressStep;
            if (spray->progress >= spray->progressMax) {
                spray->progress = spray->progressMax;
                spray->flags |= 0x080;
            }
        }
    }
    if (spray->flags & 0x080) {
        return 1;
    }
    return 0;
}


void EftWaterSpray_DrawList(EftWaterSpray *spray, EftWaterVec origin) {
    EftWaterMtx orient;
    EftWaterMtx world2screen;
    EftWaterVec up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftWaterVec pos;
    EftWaterVec rot;

    Mtx_Copy(&world2screen, &((EftWaterCamView * __ptr32 __uptr )gBtlCamView)->world2screen);
    for (; spray != 0; spray = spray->next) {
        if (spray->flags & 0x002) {
            Vec3_Lerp(&rot, &up, &spray->dir, spray->tilt);
            EftUtil_MakeFacingMtx(&orient, &rot, &(*(EftWaterVec * __ptr32 __uptr )&D_002C3630));
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&pos, &spray->pos, &origin);
            pos.w = 0x800000p-23f;
            EftWater_DrawSprayQuad(&pos, &orient, &world2screen, spray->roll, spray->size, spray->nearScale, 0x0p0f,
                                   spray->widthScale, spray->r, spray->g, spray->b, 0x40,
                                   (u32)spray->progress, &((EftWaterView * __ptr32 __uptr )gEftDust)->tex[spray->tex].tex0, spray->layer);
        }
    }
}


void EftWaterSpray_FadeOutList(EftWaterSpray *spray) {
    for (; spray != 0; spray = spray->next) {
        if (!(spray->flags & 0x040)) {
            spray->flags |= 0x040;
            spray->progressStep = (spray->progressMax - spray->progress) / 0xbfffffp-22f;
        }
    }
}


EftWaterMist *EftWaterMist_Alloc(void) {
    EftWaterMist * __ptr32 __uptr mist;
    s32 i;

    mist = ((EftWaterView * __ptr32 __uptr )gEftDust)->mistPool;
    for (i = 0; i < 30; i++, mist++) {
        if (mist->used == 0) {
            memset(mist, 0, sizeof(EftWaterMist));
            return mist;
        }
    }
    return 0;
}


void EftWaterMist_Spawn(EftWaterMist * __ptr32 __uptr *head, EftWaterMist * __ptr32 __uptr *tail, EftWaterVec pos, f32 radius, f32 height, f32 yaw, f32 yawVel, f32 yawDamp, f32 pitch, f32 roll,
                        f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity,
                        f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b,
                        u8 tex, u8 layer) {
    EftWaterMist * __ptr32 __uptr mist;
    f32 angle;
    f32 time;

    mist = EftWaterMist_Alloc();
    if (mist != 0) {
        if (*head == 0) {
            *head = mist;
            mist->prev = 0;
            mist->next = 0;
        } else {
            mist->prev = *tail;
            mist->next = 0;
        }
        if (*tail != 0) {
            (*tail)->next = mist;
        }
        *tail = mist;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&mist->pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))(&mist->base, &pos);
        mist->base.y += height;
        mist->radius = radius;
        mist->yawVel = yawVel;
        mist->yaw = yaw;
        if (yawDamp != 0x0p0f) {
            mist->yawDamp = 0x800000p-23f / yawDamp;
        } else {
            mist->yawDamp = 0x0p0f;
        }
        mist->size = size;
        mist->tilt = tilt;
        mist->sizeVel = sizeVel;
        mist->tiltVel = (tiltEnd - tilt) / (life * 0xf00000p-19f);
        if (sizeDamp != 0x0p0f) {
            mist->sizeDamp = 0x800000p-23f / sizeDamp;
        } else {
            mist->sizeDamp = 0x0p0f;
        }
        mist->gravity = gravity * 0x9ce809p-20f;
        mist->nearScale = nearScale;
        mist->widthScale = widthScale;
        mist->dt = 0x888888p-28f;
        mist->used = 1;
        mist->delay = delay * 0xf00000p-19f;
        mist->roll = roll;
        mist->r = r;
        mist->g = g;
        mist->b = b;
        mist->tex = tex;
        mist->layer = layer;
        mist->t = 0x0p0f;
        mist->state = 0;
        mist->fading = 0;
        mist->live = 0;
        angle = EftMath_WrapAngle(yaw * 0xc90fdap-22f / 0xb40000p-16f);
        mist->dir.x = Mathf_SinFast(angle);
        mist->dir.y = 0x0p0f;
        mist->dir.z = Mathf_CosFast(angle);
        angle = pitch * 0xc90fdap-22f / 0xb40000p-16f;
        mist->dir.w = 0x800000p-23f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec3_Normalize)))(&mist->dir, &mist->dir);
        mist->vel.x = speed * Mathf_CosFast(angle);
        mist->vel.y = -speed * Mathf_SinFast(angle);
        mist->vel.z = speed * Mathf_CosFast(angle);
        mist->progress = 0x0p0f;
        time = life * 0xccccccp-23f;
        mist->progressStep = 0xc00000p-17f;
        if (time != mist->progress) {
            mist->progressStep = 0xc00000p-17f / (time * 0xf00000p-19f);
        }
        mist->progressMax = 0xc00000p-17f;
        mist->fading |= 1;
        ((EftWaterView * __ptr32 __uptr )gEftDust)->mistCount++;
    }
}


void EftWaterMist_UpdateList(EftWaterMist * __ptr32 __uptr *head, EftWaterMist * __ptr32 __uptr *tail) {
    EftWaterMist * __ptr32 __uptr next;
    EftWaterMist * __ptr32 __uptr mist;

    if (((EftWaterView * __ptr32 __uptr )gEftDust)->mistCount != 0) {
        if (!(((__typeof__(*(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork))) *)(((EftWaterBattleWork * __ptr32 __uptr (* __ptr32 __uptr )(void))Battle_GetWork)))()->flags & 0x100)) {
            next = *head;
            while (next != 0) {
                s32 done;

                mist = next;
                done = EftWaterMist_Update(next);
                next = next->next;
                if (done) {
                    mist->used = 0;
                    mist->live = 0;
                    if (mist->prev == 0) {
                        *head = mist->next;
                    } else {
                        mist->prev->next = mist->next;
                    }
                    if (mist->next == 0) {
                        *tail = mist->prev;
                    } else {
                        mist->next->prev = mist->prev;
                    }
                    mist->prev = 0;
                    mist->next = 0;
                    ((EftWaterView * __ptr32 __uptr )gEftDust)->mistCount--;
                }
            }
        }
    }
}


s32 EftWaterMist_Update(EftWaterMist *mist) {
    EftWaterVec offset;
    EftWaterVec centre;
    f32 angle;

    switch (mist->state) {
    case 0:
        mist->delay -= 0x800000p-23f;
        if (mist->delay <= 0x0p0f) {
            mist->delay = 0x0p0f;
            mist->live = 1;
            mist->state = 1;
        } else {
            break;
        }
    case 1:
        mist->state++;
        break;
    }
    if (mist->live) {
        angle = EftMath_WrapAngle(mist->yaw * 0xc90fdap-22f / 0xb40000p-16f);
        mist->dir.x = Mathf_SinFast(angle);
        mist->dir.y = 0x0p0f;
        mist->dir.z = Mathf_CosFast(angle);
        mist->dir.w = 0x800000p-23f;
        mist->yaw += mist->yawVel;
        mist->yawVel += mist->yawVel * mist->yawDamp;
        Vec4_Scale(&offset, &mist->dir, mist->radius);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&centre, &mist->base, &offset);
        mist->pos.x = centre.x + mist->dir.x * mist->vel.x * mist->t;
        mist->pos.y = centre.y + mist->vel.y * mist->t + mist->gravity * mist->t * mist->t;
        mist->pos.z = centre.z + mist->dir.z * mist->vel.z * mist->t;
        centre.w = 0x800000p-23f;
        mist->size += mist->sizeVel;
        mist->sizeVel += mist->sizeVel * mist->sizeDamp;
        mist->tilt += mist->tiltVel;
        mist->t += mist->dt;
        if ((u8)(mist->fading & 1)) {
            mist->progress += mist->progressStep;
            if (mist->progressStep > 0x0p0f) {
                if (mist->progress > mist->progressMax) {
                    mist->progress = mist->progressMax;
                    mist->fading &= ~1;
                }
            } else {
                if (mist->progress < mist->progressMax) {
                    mist->progress = mist->progressMax;
                    mist->fading &= ~1;
                }
            }
        }
        if (!(u8)(mist->fading & 1)) {
            return 1;
        }
    }
    return 0;
}


void EftWaterMist_DrawList(EftWaterMist *mist) {
    EftWaterMtx orient;
    EftWaterMtx world2screen;
    EftWaterVec2 up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftWaterVec rot;

    Mtx_Copy(&world2screen, &((EftWaterCamView * __ptr32 __uptr )gBtlCamView)->world2screen);
    for (; mist != 0; mist = mist->next) {
        if (mist->live) {
            Vec3_Lerp(&rot, (EftWaterVec * __ptr32 __uptr )&up, &mist->dir, mist->tilt);
            EftUtil_MakeFacingMtx(&orient, &rot, &(*(EftWaterVec * __ptr32 __uptr )&D_002C3630));
            EftWater_DrawSprayQuad(&mist->pos, &orient, &world2screen, mist->roll, mist->size, mist->nearScale,
                                   0x0p0f, mist->widthScale, mist->r, mist->g, mist->b, 0x40,
                                   (u32)mist->progress, &((EftWaterView * __ptr32 __uptr )gEftDust)->tex[mist->tex].tex0, mist->layer);
        }
    }
}



s32 EftWater_IsOnScreen(EftWaterIVec v, s32 margin) {
    switch (margin) {
    case 0:
        if (v.z <= 0) {
            return 0;
        }
        if (v.x > 0x8FFF) {
            return 0;
        }
        if (v.x <= 0x7000) {
            return 0;
        }
        if (v.y > 0x8DFF) {
            return 0;
        }
        if (v.y <= 0x7200) {
            return 0;
        }
        break;
    case 1:
        if (v.z <= 0) {
            return 0;
        }
        if (v.x > 0x93FF) {
            return 0;
        }
        if (v.x <= 0x6C00) {
            return 0;
        }
        if (v.y > 0x917F) {
            return 0;
        }
        if (v.y <= 0x6E80) {
            return 0;
        }
        break;
    case 2:
        if (v.z <= 0) {
            return 0;
        }
        if (v.x > 0x97FF) {
            return 0;
        }
        if (v.x <= 0x6800) {
            return 0;
        }
        if (v.y > 0x94FF) {
            return 0;
        }
        if (v.y <= 0x6B00) {
            return 0;
        }
        break;
    case 3:
        if (v.z <= 0) {
            return 0;
        }
        if (v.x > 0x9FFF) {
            return 0;
        }
        if (v.x <= 0x6000) {
            return 0;
        }
        if (v.y > 0x9BFF) {
            return 0;
        }
        if (v.y <= 0x6400) {
            return 0;
        }
        break;
    default:
        if (v.z <= 0) {
            return 0;
        }
        if (v.x > 0xFFEF) {
            return 0;
        }
        if (v.x <= 0x0) {
            return 0;
        }
        if (v.y > 0xFFEF) {
            return 0;
        }
        if (v.y <= 0x0) {
            return 0;
        }
        break;
    }
    return 1;
}



void EftWater_DrawBillboard(EftWaterVec *pos, EftWaterMtx *world2screen, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a,
                           u8 alphaRef, u64 *tex, u8 layer) {
    EftWaterMtx m;
    EftWaterVec corner[4];
    EftWaterIVec scr[4];
    EftWaterMtx rotM;
    EftWaterSpritePkt * __ptr32 __uptr p;
    f32 half;
    s32 z;
    s32 i;

    Mtx_Copy(&m, &((EftWaterView * __ptr32 __uptr )gEftDust)->billboard);
    if (rot != 0x0p0f) {
        Mtx_StoreIdentity(&rotM);
        ({ __auto_type __r2l262 = (EftMath_WrapAngle(rot * 0xc90fdap-22f / 0xb40000p-16f)); __auto_type __r2l263 = (&rotM); __auto_type __r2l264 = (&rotM); Mtx_RotateZ(__r2l264, __r2l263, __r2l262); });
        Mtx_Mul(&m, &m, &rotM);
    }
    half = size * 0x800000p-24f;
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *src))Vec4_Copy)))((EftWaterVec * __ptr32 __uptr )m.m[3], pos);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[0], -half, -half, 0x0p0f, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[1], half, -half, 0x0p0f, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[2], -half, half, 0x0p0f, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[3], half, half, 0x0p0f, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4)))(&corner[i], &m, &corner[i]);
        Mtx_ProjectPoint(&scr[i], world2screen, &corner[i]);
        if (!EftWater_IsOnScreen(scr[i], 2)) {
            return;
        }
    }
    p = (EftWaterSpritePkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    p->h.tag = 0x20000007;
    p->prim = 0x54;
    p->h.vif1 = 0x50000007;
    p->h.gif0 = 0xC400000000008001;
    p->h.gif1 = 0xF42424242160;
    p->h.next = 0;
    p->h.vif0 = 0x10000000;
    p->rgba[0] = r;
    p->rgba[1] = g;
    p->rgba[2] = b;
    p->rgba[3] = a;
    p->q = 0x800000p-23f;
    p->v[0].s = 0x0p0f;
    p->v[0].t = 0x0p0f;
    p->v[1].s = 0x800000p-23f;
    p->v[1].t = 0x0p0f;
    p->v[2].s = 0x0p0f;
    p->v[2].t = 0x800000p-23f;
    p->v[3].s = 0x800000p-23f;
    p->v[3].t = 0x800000p-23f;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    if (EftUtil_IsCamUnderWater()) {
        z -= 500;
    } else {
        z += 500;
    }
    p->tex0 = *tex;
    if (alphaRef != 0) {
        { EftWaterRegPkt * __ptr32 __uptr q = (EftWaterRegPkt * __ptr32 __uptr )gOtCur; u64 * __ptr32 __uptr d; gOtCur = (u32 * __ptr32 __uptr )(q + 1); d = &q->h.gif0; if (q == 0) { return; } q->h.tag = 0x20000002; q->h.vif0 = 0x10000000; q->h.vif1 = 0x50000002; q->h.next = 0; *d = 0x1000000000008001; q->h.gif1 = 0xE; q->data = (((u64)alphaRef << 4) | 0x5000D); q->reg = 0x47; EftWaterOt_Add((OtPrim * __ptr32 __uptr )q, z, layer); };
    }
    EftWaterOt_Add((OtPrim * __ptr32 __uptr )p, z, layer);
    if (alphaRef != 0) {
        { EftWaterRegPkt * __ptr32 __uptr q = (EftWaterRegPkt * __ptr32 __uptr )gOtCur; u64 * __ptr32 __uptr d; gOtCur = (u32 * __ptr32 __uptr )(q + 1); d = &q->h.gif0; if (q == 0) { return; } q->h.tag = 0x20000002; q->h.vif0 = 0x10000000; q->h.vif1 = 0x50000002; q->h.next = 0; *d = 0x1000000000008001; q->h.gif1 = 0xE; q->data = (0x50000); q->reg = 0x47; EftWaterOt_Add((OtPrim * __ptr32 __uptr )q, z, layer); };
    }
}



void EftWater_DrawGroundQuad(EftWaterVec *pos, EftWaterMtx *world2screen, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a,
                            u64 *tex, u8 layer) {
    EftWaterClipVtx poly[9];
    EftWaterVec corner[4];
    EftWaterVec uv[4];
    EftWaterVec color[4];
    EftWaterMtx m;
    f32 half;
    s32 i;
# 2736 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
    if (!(size < 0xc35000p-7f)) {
        return;
    }

    Mtx_StoreIdentity(&m);
    if (rot != 0x0p0f) {
        ({ __auto_type __r2l265 = (EftMath_WrapAngle(rot * 0xc90fdap-22f / 0xb40000p-16f)); __auto_type __r2l266 = (&m); __auto_type __r2l267 = (&m); Mtx_RotateY(__r2l267, __r2l266, __r2l265); });
    }
    half = size * 0x800000p-24f;
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[0], -half, 0x0p0f, -half, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[1], half, 0x0p0f, -half, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[2], -half, 0x0p0f, half, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[3], half, 0x0p0f, half, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4)))(&corner[i], &m, &corner[i]);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&corner[i], &corner[i], pos);
        corner[i].w = 0x800000p-23f;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[0], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color[0], r, g, b, a);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color[1], r, g, b, a);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color[2], r, g, b, a);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color[3], r, g, b, a);
    ClipVtx_SetArray(poly, &corner[0], &uv[0], &color[0], 3);
    EftWater_DrawClippedFan(poly, layer, *tex);
    ClipVtx_SetArray(poly, &corner[1], &uv[1], &color[1], 3);
    EftWater_DrawClippedFan(poly, layer, *tex);
}



void EftWater_DrawSprayQuad(EftWaterVec *pos, EftWaterMtx *orient, EftWaterMtx *world2screen, f32 roll, f32 size,
                            f32 near, f32 far, f32 width, u8 r, u8 g, u8 b, u8 a, u8 alphaRef, u64 *tex,
                            u8 layer) {
    EftWaterVec corner[4];
    EftWaterVec stq[4];
    EftWaterVec uv[4];
    EftWaterIVec scr[4];
    EftWaterMtx rollM;
    EftWaterQuadPkt * __ptr32 __uptr p;
    EftWaterVec * __ptr32 __uptr c;
    f32 * __ptr32 __uptr zp;
    f32 zNear;
    f32 half;
    f32 mid;
    s32 z;
    s32 i;

    half = size * 0x800000p-24f;
    zNear = size * near;
    size = size * far;
    half *= width;
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[0], -half, 0x0p0f, zNear, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[1], half, 0x0p0f, zNear, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[2], -half, 0x0p0f, size, 0x800000p-23f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&corner[3], half, 0x0p0f, size, 0x800000p-23f);
    if (roll != 0x0p0f) {
        mid = (corner[0].z - corner[2].z) * 0x800000p-24f;
        Mtx_StoreIdentity(&rollM);
        ({ __auto_type __r2l268 = (EftMath_WrapAngle(roll * 0xc90fdap-22f / 0xb40000p-16f)); __auto_type __r2l269 = (&rollM); __auto_type __r2l270 = (&rollM); Mtx_RotateY(__r2l270, __r2l269, __r2l268); });


        zp = &corner[0].z;
        c = corner;
        i = 0;
    roll_next:
        *zp -= mid;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4)))(c, &rollM, c);
        *zp += mid;
        c++;
        zp += 4;
        i++;
        if (i < 4) {
            goto roll_next;
        }
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[0], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    for (i = 0; i < 4; i++) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterMtx *m, EftWaterVec *src))Mtx_MulVec4)))(&corner[i], orient, &corner[i]);
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add))) *)(((void (* __ptr32 __uptr )(EftWaterVec *dst, EftWaterVec *a, EftWaterVec *b))Vec4_Add)))(&corner[i], &corner[i], pos);
        corner[i].w = 0x800000p-23f;
    }
    Mtx_ProjectPointsStq(scr, stq, world2screen, corner, uv, 4);
    for (i = 0; i < 4; i++) {
        if (!EftWater_IsOnScreen(scr[i], 4)) {
            return;
        }
    }
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    if (EftUtil_IsCamUnderWater()) {
        z -= 500;
    } else {
        z += 500;
    }
    { EftWaterRegPkt * __ptr32 __uptr q = (EftWaterRegPkt * __ptr32 __uptr )gOtCur; u64 * __ptr32 __uptr d; gOtCur = (u32 * __ptr32 __uptr )(q + 1); d = &q->h.gif0; if (q == 0) { return; } q->h.tag = 0x20000002; q->h.vif0 = 0x10000000; q->h.vif1 = 0x50000002; q->h.next = 0; *d = 0x1000000000008001; q->h.gif1 = 0xE; q->data = (((u64)alphaRef << 4) | 0x5000D); q->reg = 0x47; EftWaterOt_Add((OtPrim * __ptr32 __uptr )q, z, layer); };
    p = (EftWaterQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    p->prim = 0x5C;
    p->h.tag = 0x20000008;
    p->h.vif0 = 0x10000000;
    p->h.gif0 = 0xE400000000008001;
    p->h.gif1 = 0x42142142142160;
    p->h.next = 0;
    p->h.vif1 = 0x50000008;
    p->v[0].rgba[0] = r;
    p->v[0].rgba[1] = g;
    p->v[0].rgba[2] = b;
    p->v[0].rgba[3] = a;
    p->v[0].q = stq[0].z;
    p->v[1].rgba[0] = r;
    p->v[1].rgba[1] = g;
    p->v[1].rgba[2] = b;
    p->v[1].rgba[3] = a;
    p->v[1].q = stq[1].z;
    p->v[2].rgba[0] = r;
    p->v[2].rgba[1] = g;
    p->v[2].rgba[2] = b;
    p->v[2].rgba[3] = a;
    p->v[2].q = stq[2].z;
    p->v[3].rgba[0] = r;
    p->v[3].rgba[1] = g;
    p->v[3].rgba[2] = b;
    p->v[3].rgba[3] = a;
    p->v[3].q = stq[3].z;
    p->v[0].s = stq[0].x;
    p->v[0].t = stq[0].y;
    p->v[1].s = stq[1].x;
    p->v[1].t = stq[1].y;
    p->v[2].s = stq[2].x;
    p->v[2].t = stq[2].y;
    p->v[3].s = stq[3].x;
    p->v[3].t = stq[3].y;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    p->tex0 = *tex;
    EftWaterOt_Add((OtPrim * __ptr32 __uptr )p, z, layer);
    { EftWaterRegPkt * __ptr32 __uptr q = (EftWaterRegPkt * __ptr32 __uptr )gOtCur; u64 * __ptr32 __uptr d; gOtCur = (u32 * __ptr32 __uptr )(q + 1); d = &q->h.gif0; if (q == 0) { return; } q->h.tag = 0x20000002; q->h.vif0 = 0x10000000; q->h.vif1 = 0x50000002; q->h.next = 0; *d = 0x1000000000008001; q->h.gif1 = 0xE; q->data = (0x50000); q->reg = 0x47; EftWaterOt_Add((OtPrim * __ptr32 __uptr )q, z, layer); };
}


void EftWater_UpdateTextures(s32 a0, s32 a1) {
    s32 i;

    if (((EftWaterView * __ptr32 __uptr )gEftDust) != 0 && ((EftWaterView * __ptr32 __uptr )gEftDust)->dropCount + ((EftWaterView * __ptr32 __uptr )gEftDust)->ringCount + ((EftWaterView * __ptr32 __uptr )gEftDust)->sprayCount != 0) {
        for (i = 0; i < 5; i++) {
            ((EftWaterView * __ptr32 __uptr )gEftDust)->tex[i].tex0 = ((__typeof__(*(((u64 (* __ptr32 __uptr )(void *entry, s32 a1, s32 a2))EftVram_AddTex))) *)(((u64 (* __ptr32 __uptr )(void *entry, s32 a1, s32 a2))EftVram_AddTex)))(&((EftWaterView * __ptr32 __uptr )gEftDust)->tex[i], a0, a1);
        }
    }
}
# 2936 "/tmp/bt3-isla-agua-rebase-20261209/port/build/gen/src/src/battle/eft_e.c"
typedef struct EftWaterScr4 {
    s32 x, y, z, w;
} EftWaterScr4;


static inline s32 EftWater_IsClipped(EftWaterScr4 *v) {
    s32 clipped = 1;

    if (v->z > 0 && v->x <= 0xFFEF && v->x > 0) {
        if (v->y <= 0xFFEF) {
            clipped = v->y <= 0;
        }
    }
    return clipped;
}

static inline void EftWater_QueueTri(EftWaterScr4 *p0, EftWaterScr4 *p1, EftWaterScr4 *p2, EftWaterVec *c0,
                                     EftWaterVec *c1, EftWaterVec *c2, EftWaterVec *t0, EftWaterVec *t1,
                                     EftWaterVec *t2, s32 layer, s32 z, u64 tex0) {
    EftWaterTriPkt * __ptr32 __uptr p = (EftWaterTriPkt * __ptr32 __uptr )gOtCur;

    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->prim = 0x5B;
    p->h.tag = 0x20000007;
    p->h.vif0 = 0x10000000;
    p->h.vif1 = 0x50000007;
    p->h.gif0 = 0xC400000000008001;
    p->h.gif1 = 0xF42142142160;
    p->h.next = 0;
    p->pad = 0;
    p->v[0].rgba[0] = (u32)c0->x;
    p->v[0].rgba[1] = (u32)c0->y;
    p->v[0].rgba[2] = (u32)c0->z;
    p->v[0].rgba[3] = (u32)c0->w;
    p->v[0].q = t0->z;
    p->v[1].rgba[0] = (u32)c1->x;
    p->v[1].rgba[1] = (u32)c1->y;
    p->v[1].rgba[2] = (u32)c1->z;
    p->v[1].rgba[3] = (u32)c1->w;
    p->v[1].q = t1->z;
    p->v[2].rgba[0] = (u32)c2->x;
    p->v[2].rgba[1] = (u32)c2->y;
    p->v[2].rgba[2] = (u32)c2->z;
    p->v[2].rgba[3] = (u32)c2->w;
    p->v[2].q = t2->z;
    p->tex0 = tex0;
    p->v[0].s = t0->x;
    p->v[0].t = t0->y;
    p->v[1].s = t1->x;
    p->v[1].t = t1->y;
    p->v[2].s = t2->x;
    p->v[2].t = t2->y;
    p->v[0].xyz.x = p0->x;
    p->v[0].xyz.y = p0->y;
    p->v[0].xyz.z = p0->z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = p1->x;
    p->v[1].xyz.y = p1->y;
    p->v[1].xyz.z = p1->z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = p2->x;
    p->v[2].xyz.y = p2->y;
    p->v[2].xyz.z = p2->z;
    p->v[2].xyz.f = 0xFF;
    EftWaterOt_Add((OtPrim * __ptr32 __uptr )p, z, layer);
}

void EftWater_DrawClippedFan(EftWaterClipVtx *poly, s32 layer, u64 tex0) {




    EftWaterClipVtx portPoly[16];
    __builtin_memcpy(portPoly, poly, 3 * sizeof(EftWaterClipVtx));
    poly = portPoly;

    EftWaterScr4 scr[9];
    EftWaterVec stq[9];
    EftWaterVec * __ptr32 __uptr plane;
    s32 n;
    s32 i;
    s32 z;

    plane = EftGfx_GetClipPlanes();
    n = 3;
    for (i = 0; i < 5; i++) {
        n = ClipPoly_ClipPlane(poly, plane, n);
        plane++;
    }
    if (n == 0) {
        return;
    }
    ClipPoly_ProjectCur((EftWaterIVec * __ptr32 __uptr )scr, stq, poly, n);
    for (i = 2; i < n; i++) {
        z = ((scr[0].z + scr[i - 1].z + scr[i].z) / 3) >> 8;
        if (EftUtil_IsCamUnderWater()) {
            z -= 500;
        } else {
            z += 500;
        }
        if (scr[0].z > 0xFFFFFF) {
            scr[0].z = 0xFFFFFF;
        }
        if (scr[i - 1].z > 0xFFFFFF) {
            scr[i - 1].z = 0xFFFFFF;
        }
        if (scr[i].z > 0xFFFFFF) {
            scr[i].z = 0xFFFFFF;
        }
        if (EftWater_IsClipped(&scr[0]) && EftWater_IsClipped(&scr[i - 1]) && EftWater_IsClipped(&scr[i])) {
            continue;
        }
        EftWater_QueueTri(&scr[0], &scr[i - 1], &scr[i], &poly[0].color, &poly[i - 1].color, &poly[i].color,
                          &stq[0], &stq[i - 1], &stq[i], layer, z, tex0);
    }
}

                                                                     ;
