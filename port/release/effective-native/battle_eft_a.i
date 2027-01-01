extern int PortStages_ImportedArena(int), Port_GroundStageMaterial(int);
extern int PortStages_GrandTournamentIsland(void);
# 1 "/src/src/battle/eft_a.c"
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
# 1 "/src/src/battle/eft_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_a.c" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 3 "/src/src/battle/eft_a.c" 2
# 1 "include/battle/btl_pool.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_pool.h" 2
# 24 "include/battle/btl_pool.h"
typedef struct BtlPoolSlot {
               u8 * __ptr32 __uptr base;
               u8 * __ptr32 __uptr cur;
               s32 size;
               s32 used;
} BtlPoolSlot;


typedef struct BtlPool {
               BtlPoolSlot slots[37];
               u8 * __ptr32 __uptr arenaMem;
               s32 current;

    u64 arenaMask;



} BtlPool;

void BtlPool_Init(s32 arg);
void BtlPool_Term(void);
void *BtlPool_Alloc(s32 slot, s32 size);
void BtlPool_Free(s32 slot, void *ptr);
void BtlPool_Reset(s32 slot);
void BtlPool_SetCurrent(s32 slot);
s32 BtlPool_GetCurrent(void);
void BtlPool_SetInitArg(s32 arg);
s32 BtlPool_AlignUp32(s32 size);
# 4 "/src/src/battle/eft_a.c" 2
# 1 "include/battle/eft_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_a.h" 2
# 38 "include/battle/eft_a.h"
typedef union EftVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftVec;
# 81 "include/battle/eft_a.h"
typedef struct EftHitTask {
               s32 unk0;
               s32 flags;
               s16 result;
               s8 countA;
               s8 hitCount;
               s32 unkC;
               EftVec pos;
               u8 unk20[0x38 - 0x20];
               void * __ptr32 __uptr work;
} EftHitTask;


typedef struct EftHitDef {
               s16 unk0;
               s16 level;
               s8 cls;
               s8 kind;
               s8 unk6;
               s8 unk7;
               s8 shape;
               s8 unk9;
               s8 maxHits;
               s8 unkB;
               s8 aimMode;
               u8 unkD[0x34 - 0xD];
               f32 unk34;
               s32 unk38;
               s32 flags;
               s16 impactFx;
               s16 groundFx;
               u8 unk44[0x50 - 0x44];
               f32 impactScale;
               f32 groundScale;
               u8 unk58[0x84 - 0x58];
               f32 scale;
} EftHitDef;


typedef struct EftHitSrc {
               s32 objId;
               s32 slot;
               s32 unk8;
               u8 unkC[0x24 - 0xC];
               EftHitDef * __ptr32 __uptr def;
               u8 unk28[0x30 - 0x28];
               EftVec aimDir;
               s32 aimFlags;
} EftHitSrc;


typedef struct EftHitAtk {
               u8 unk0[0x12];
               s16 objId;
               s16 unk14;
               s16 unk16;
               s16 kind;
               u8 unk1A;
               u8 unk1B;
               s32 unk1C;
               f32 unk20;
               u8 unk24[0x30 - 0x24];
               s32 level;
} EftHitAtk;




typedef struct EftHitShape {
               s32 type;
               f32 scale;
               f32 unk8;
               void * __ptr32 __uptr a;
               void * __ptr32 __uptr b;
} EftHitShape;


typedef struct EftHitSphere {
               EftVec pos;
               f32 radius;
} EftHitSphere;


typedef struct EftHitBox {
               EftVec unk0;
               EftVec pos;
               f32 radius;
} EftHitBox;


typedef struct EftHitRec {
                s32 objId;
                s32 unk4;
                s32 level;
                s32 type;
                EftVec unk10;
                EftVec pos;
                EftVec prevPos;
                EftVec vel;
                s32 flags;
                s32 unk54;
                s32 unk58[2];
                EftHitTask * __ptr32 __uptr task;
                EftHitSrc * __ptr32 __uptr src;
                EftHitAtk * __ptr32 __uptr atk;
                s32 unk6C;
                EftHitShape shape;
                u8 unk84[0xF0 - 0x84];
                s32 unkF0;
                u8 unkF4[0x180 - 0xF4];
                s32 seenByAi;
                u8 unk184[0x190 - 0x184];
} EftHitRec;



typedef struct EftHitList {
                 EftHitRec rec[64];
                 s32 count;
} EftHitList;


typedef struct EftHitArena {
              u8 * __ptr32 __uptr cur;
              u8 * __ptr32 __uptr base;
              s32 size;
} EftHitArena;


typedef struct EftCamArg {
              void * __ptr32 __uptr anim;
              s32 objId;
              s32 unk8;
} EftCamArg;


typedef struct EftCam {
               EftCamArg arg;
               s32 active;
               s32 paused;
               s32 hold;
               s32 objId;
} EftCam;


typedef struct EftMtx {
               EftVec row[4];
} EftMtx;


typedef struct EftGfxVert {
               EftVec pos;
               EftVec color;
               EftVec uv;
} EftGfxVert;

extern EftHitList * __ptr32 __uptr gEftHitList;
extern EftHitArena * __ptr32 __uptr gEftHitArena;
extern EftCam * __ptr32 __uptr gEftCam;

void EftHit_Init(void);
void EftHit_Term(void);
EftHitRec *EftHit_GetNew(void);
void EftHit_Add(EftHitRec *rec);
void EftHit_BeginFrame(void);
void EftHit_Clear(void);
EftHitList *EftHit_GetList(void);
s32 EftHit_GetTaskFlags(u32 idx);
void EftHit_SetTaskFlag(u32 idx, s32 bits, EftVec pos);
void EftHit_SpawnImpacts(void);
s32 EftHit_CanHit(EftHitRec *rec, s32 mode);
s32 EftHit_IsStoppedByHit(EftHitRec *rec);
s32 EftHit_RearmImpact(EftHitRec *rec);
s32 EftHit_ClashTech(EftHitRec *a, EftHitRec *b);
s32 EftHit_Clash(EftHitRec *a, EftHitRec *b);
s32 EftHit_IsMultiHit(EftHitRec *rec);
void EftHit_IncHitCount(EftHitRec *rec);
s32 EftHit_GetHitCount(EftHitRec *rec);
s32 EftHit_GetMaxHits(EftHitRec *rec);
s32 EftHit_GetDefUnkB(EftHitRec *rec);
void EftHit_IncCountA(EftHitRec *rec);
void EftHit_SetCountA(EftHitRec *rec, s32 value);
s32 EftHit_GetCountA(EftHitRec *rec);
s32 EftHit_HasDefFlag20(EftHitRec *rec);
void EftHit_MarkLastHit(EftHitRec *rec);
s32 EftHit_HasDefFlag200000(EftHitRec *rec);
s32 EftHit_NotifyBlastTask(u32 idx, void *mtx);
s32 EftHit_IsRushHit(EftHitRec *rec);
f32 EftHit_GetRadiusA(EftHitRec *rec);
f32 EftHit_GetRadiusB(EftHitRec *rec);
void EftHit_SetRadiusA(EftHitRec *rec, f32 radius);
void EftHit_SetRadiusB(EftHitRec *rec, f32 radius);
void EftHit_ClampToStage(void);
void EftHit_UpdateResults(void);
s32 EftHit_CalcResult(EftHitRec *rec);

void EftHitArena_Init(void);
void EftHitArena_Term(void);
void EftHitArena_Reset(void);
void *EftHitArena_Alloc20A(void);
void *EftHitArena_Alloc20B(void);
void *EftHitArena_Alloc40(void);
EftHitSphere *EftHitArena_AllocSphere(void);
void *EftHitArena_Alloc20C(void);
EftHitRec *EftHitArena_AllocRec(void);
EftHitBox *EftHitArena_AllocBox(void);

void EftHit_SetShape3(EftHitRec *rec, void *a, void *b);
void EftHit_SetShape4(EftHitRec *rec, void *a, void *b);
void EftHit_SetShape5(EftHitRec *rec, void *a, void *b);
void EftHit_SetShapeSpheres(EftHitRec *rec, EftHitSphere *a, EftHitSphere *b);
void EftHit_SetShape6(EftHitRec *rec, void *a, void *b);
void EftHit_SetShape2(EftHitRec *rec, void *a, void *b);
void EftHit_SetShapeBoxes(EftHitRec *rec, EftHitBox *a, EftHitBox *b);
s32 EftHit_IsTechClass(EftHitRec *rec, s32 cls);
f32 EftHit_GetScale(EftHitRec *rec);
void EftHit_InitMultiHit(EftHitRec *rec);
void EftHit_SpawnBlastImpact(EftHitRec *rec);
void EftHit_SpawnTechImpact(EftHitRec *rec);

void EftCam_Init(void);
void EftCam_Term(void);
void EftCam_Clear(void);
void EftCam_Start(EftCamArg *arg);
void EftCam_SetHold(s32 hold);
void EftCam_SetPaused(s32 paused);
s32 EftCam_IsPaused(void);
s32 EftCam_IsActive(void);
void EftCam_Stop(void);
void EftCam_Update(void);

void EftGfx_LightClutDiffuse(u8 *dst, u8 *nrm, EftVec light, u8 r, u8 g, u8 b);
void EftGfx_LightClutSpecular(u8 *dst, u8 *nrm, EftMtx view, EftMtx light, EftVec eye, f32 power);
void EftGfx_LerpClut(u8 *dst, u8 *a, u8 *b, f32 t);
void EftMath_CalcTangentFrame(EftMtx *out, EftVec *pos, EftVec *uv);
s32 EftMath_MtxFromDir(EftMtx *out, EftVec *dir, f32 roll);
f32 EftMath_WrapAngle(f32 angle);
void EftMath_CatmullRom(EftVec out, EftVec *p, f32 t);
void EftMath_Spline3(EftVec *out, EftVec *p, f32 t);
void EftMath_Spline3B(EftVec out, EftVec *p, f32 t);
void EftMath_Bezier(EftVec out, EftVec *p, f32 t);
void EftMath_Lerp(EftVec out, EftVec *p, f32 t);
void EftMath_TcbSpline(EftVec out, EftVec *p, f32 t, f32 tension, f32 bias, f32 continuity);
EftVec *EftGfx_GetClipPlanes(void);
void EftGfx_UpdateClipPlanes(void);
s32 EftAim_GetDir(EftVec *out, s32 arg, s32 objId);
s32 EftAim_GetDirKeep(EftHitSrc *src, EftVec *out, s32 arg, s32 objId);
void EftMath_RotateAboutAxis(EftVec *out, EftVec *v, EftVec *axis, f32 angle);
void EftAim_Home(EftVec *out, EftVec *pos, EftVec *dir, s32 objId, f32 speed, f32 maxTurn);
void EftGfx_DrawPolyAvgZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 flip, u64 tex, s32 zOfs);
void EftGfx_DrawPolyFixedZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, s32 z);
void EftGfx_DrawPolyAvgZFront(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                              s32 zOfs);
void EftGfx_DrawPolyScaledZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                            f32 zScale);
void EftGfx_DrawSprite(EftVec *pos, EftVec *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 layer,
                       s32 front, u64 tex0);
# 5 "/src/src/battle/eft_a.c" 2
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
# 6 "/src/src/battle/eft_a.c" 2


extern f32 Port_WideFactor(void);
# 17 "/src/src/battle/eft_a.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);

extern s32 BtlScene_IsTimeStopped(void);

extern void Vec4_Copy(EftVec *dst, EftVec *src);
extern void Vec4_Sub(EftVec *dst, EftVec *a, EftVec *b);
extern f32 Vec3_Dot(EftVec *a, EftVec *b);
extern void Vec3_Normalize(EftVec *dst, EftVec *src);
extern void Vec4_Set(EftVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Add(EftVec *dst, EftVec *a, EftVec *b);
extern void Vec4_Scale(EftVec *dst, EftVec *src, f32 scale);
extern void Vec3_Add(EftVec *dst, EftVec *a, EftVec *b);
extern void Vec3_Scale(EftVec *dst, EftVec *src, f32 scale);
extern void Vec3_Cross(EftVec *dst, EftVec *a, EftVec *b);
extern void Mtx_MulVec4(EftVec *dst, EftMtx *m, EftVec *src);
extern void Mtx_StoreIdentity(EftMtx *m);
extern void Mtx_InverseRT(EftMtx *dst, EftMtx *src);
extern void Mtx_RotateZ(EftMtx *dst, EftMtx *src, f32 angle);
extern void Mtx_Mul(EftMtx *dst, EftMtx *a, EftMtx *b);
extern void Vec4_Div(EftVec *dst, EftVec *src, f32 div);
extern void Vec4_Lerp(EftVec *dst, EftVec *a, EftVec *b, f32 t);
extern s32 ClipPoly_ClipPlane(EftGfxVert *verts, EftVec *plane, s32 count);
extern void ClipPoly_ProjectCur(s32 (* __ptr32 __uptr scr)[4], EftVec *col, EftGfxVert *verts, s32 count);
extern void EftPrim_DrawTriangle(s32 *p0, s32 *p1, s32 *p2, EftVec *uv0, EftVec *uv1, EftVec *uv2,
                          EftVec *col0, EftVec *col1, EftVec *col2, s32 arg9, s32 arg10, s32 arg11, s32 z, u64 tex);
extern s32 abs(s32 x);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_atanf(f32 x);
extern f32 Port_acosf(f32 x);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern void BtlCharApi_CalcAimDir45(s32 objId, s32 arg, EftVec *out);
extern void BtlCharApi_GetRot(s32 objId, EftVec *out);
extern void BtlCharApi_GetFrameMove(s32 objId, EftVec *out);
extern u8 * __ptr32 __uptr gBtlCamView;
extern EftVec gEftClipPlanes[5];


typedef struct EftImpactArg {
               EftVec pos;
               EftVec dir;
               s32 id;
               s32 objId;
               s32 unk28;
} EftImpactArg;

extern void BtlTask_SetTagBits(EftHitTask *task, s32 bits);
extern void BtlTask_SetPos(EftHitTask *task, EftVec pos);
extern void EftTechEvt_RequestStop(s32 side);
extern void EftKiBomb_SetContact(EftHitTask *task, void *mtx);
extern f32 BtlStage_GetInnerRadius(void);

extern s32 EftImpact_SpawnBlast(EftImpactArg *arg, f32 scale, f32 unk);




extern void EftGndDust_SpawnImpact(s32 objId, EftVec *pos, f32 scale);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftVec *out);
extern s32 BtlCharApi_TestFlagA4(s32 objId);
extern s32 BtlStage_HasFeature(s32 kind);
extern void *BtlObj_Get(s32 objId);
extern f32 BtlCharApi_GetChargedUnkC78(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern void DemoCam_SetAnim(void *anim);
extern void DemoCam_SetChr(void *chr);
extern void DemoCam_SetTime(f32 time);
extern f32 DemoCam_GetTime(void);
extern f32 DemoCam_GetLength(void);
extern void DemoCam_Start(void);
extern void DemoCam_Stop(void);


void EftHit_Init(void) {
    gEftHitList = ({ __auto_type __r2l1 = (sizeof(EftHitList)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftHitList, 0, sizeof(EftHitList));
    EftHitArena_Init();
}


void EftHit_Term(void) {
    EftHitArena_Term();
    if (gEftHitList != 0) {
        ({ __auto_type __r2l3 = (gEftHitList); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
        gEftHitList = 0;
    }
}


EftHitRec *EftHit_GetNew(void) {
    if (gEftHitList->count >= 64) {
        gEftHitList->count = 0;
    }
    BtlScene_IsTimeStopped();
    memset(&gEftHitList->rec[gEftHitList->count], 0, sizeof(EftHitRec));
    gEftHitList->rec[gEftHitList->count].shape.scale = 0x800000p-23f;
    return &gEftHitList->rec[gEftHitList->count];
}


void EftHit_Add(EftHitRec *rec) {
    if (BtlScene_IsTimeStopped()) {
        return;
    }
    if (gEftHitList->count >= 64) {
        gEftHitList->count = 0;
    }
    if (rec->src != 0) {
        rec->objId = rec->src->objId;
        rec->unkF0 = rec->src->unk8;
        rec->shape.unk8 = rec->src->def->unk34;
        rec->unk4 = rec->src->def->unk6;
        rec->level = rec->src->def->level;
        rec->type = 1;
        rec->unk54 = (rec->src->def->flags >> 1) & 1;
        rec->seenByAi = 0;
        rec->shape.scale = EftHit_GetScale(rec);
        if (rec->src->def->kind == 9) {
            rec->flags |= 0x008;
        }
        EftHit_InitMultiHit(rec);
    }
    if (rec->atk != 0) {
        rec->objId = rec->atk->objId;
        rec->unkF0 = rec->atk->unk16;
        rec->shape.unk8 = rec->atk->unk20;
        rec->unk4 = rec->atk->unk1B;
        rec->level = rec->atk->level;
        rec->type = 0;
        rec->unk54 = 0;
        rec->seenByAi = 0;
        rec->shape.scale = EftHit_GetScale(rec);
    }

    {extern s32 Port_StorySkyShot(s32);if(Port_StorySkyShot(rec->objId))return;}
    {extern int Port_BloodReviewEnabled(int);
     if(Port_BloodReviewEnabled(1)) {
         static u32 keys[64];static int used;
         u32 key=rec->src?(u32)rec->src->def:(u32)rec->atk;int j;
         key^=(u32)(rec->objId+1)*0x9E3779B9u;
         for(j=0;j<used&&keys[j]!=key;j++);
         if(j==used&&used<64){extern void Port_Dbg3(const char*,int,int,int,int);keys[used++]=key;
             {extern unsigned int gGsFrame;Port_Dbg3("big attack first renderFrame/owner/type/effect",gGsFrame,rec->objId,rec->type,rec->src?rec->src->def->unk0:0);}
             Port_Dbg3("big attack record owner/type/unk54/flags",rec->objId,rec->type,rec->unk54,rec->flags);
             if(rec->src&&rec->src->def){
                 Port_Dbg3("big attack effectId/slot/kind/shape",rec->src->def->unk0,rec->src->slot,rec->src->def->kind,rec->src->def->shape);
                 Port_Dbg3("big attack definition flags/task/level/scaleQ8",rec->src->def->flags,(u32)rec->task,rec->level,(int)(rec->src->def->scale*256));
                   {extern int Port_BigBeamReady(void*);({ __auto_type __r2l5 = ((int)((rec->pos.x-rec->prevPos.x)*256)); __auto_type __r2l6 = ((int)(Port_sqrtf(Vec3_Dot(&rec->vel,&rec->vel))*256)); __auto_type __r2l7 = ((u32)rec->task); __auto_type __r2l8 = (Port_BigBeamReady(rec->task)); __auto_type __r2l9 = ("big attack transferable/task/speedQ8/stepQ8"); Port_Dbg3(__r2l9, __r2l8, __r2l7, __r2l6, __r2l5); });}
                   Port_Dbg3("big attack actual module/owner/slot/effect",((s8* __ptr32 __uptr )rec->src->def)[0x0D],rec->objId,rec->src->slot,rec->src->def->unk0);
             }
         }
     }}

    *(gEftHitList->rec + gEftHitList->count) = *rec;
    gEftHitList->count++;
}


void EftHit_BeginFrame(void) {
    if (!BtlScene_IsTimeStopped()) {
        EftHitArena_Reset();
        gEftHitList->count = 0;
    }
}


void EftHit_Clear(void) {
    EftHitArena_Reset();
    gEftHitList->count = 0;
}


EftHitList *EftHit_GetList(void) {
    return gEftHitList;
}


s32 EftHit_GetTaskFlags(u32 idx) {
    EftHitList * __ptr32 __uptr list = gEftHitList;
    EftHitRec * __ptr32 __uptr rec;

    if (idx >= (u32)list->count) {
        return 0;
    }
    rec = &list->rec[idx];
    if (rec->task == 0) {
        return 0;
    }
    return rec->task->flags;
}




void EftHit_SetTaskFlag(u32 idx, s32 bits, EftVec pos) {
    EftHitRec * __ptr32 __uptr rec;

    if (idx < (u32)gEftHitList->count) {
        rec = &gEftHitList->rec[idx];
        if (rec->task != 0) {
            BtlTask_SetTagBits(rec->task, bits);
            BtlTask_SetPos(rec->task, pos);
        }
    }
}


void EftHit_SpawnImpacts(void) {
    EftHitRec * __ptr32 __uptr rec;
    s32 i;
    s32 flags;

    if (BtlScene_IsTimeStopped()) {
        return;
    }
    for (i = 0; i < gEftHitList->count; i++) {
        rec = &gEftHitList->rec[i];
        if (rec->task != 0) {
            flags = rec->task->flags;
            if (!(flags & 0x0200) && !(rec->flags & 0x002) && !(flags & 0x0020) &&
                (flags & 0x3F)) {
                if (rec->atk != 0) {
                    EftHit_SpawnBlastImpact(rec);
                }
                if (rec->src != 0) {
                    EftHit_SpawnTechImpact(rec);
                }
                rec->task->flags |= 0x0200;
            }
        }
    }
}


s32 EftHit_CanHit(EftHitRec *rec, s32 mode) {
    s32 ok = 1;
    s32 flags;
    EftHitDef * __ptr32 __uptr def;

    if (rec->task == 0) {
        return 0;
    }
    flags = rec->task->flags;
    if (rec->type == 0) {
        if (mode == 0) {
            if (rec->flags & 0x020) {
            } else if (rec->flags & 0x040) {
                ok = 0;
            } else if (flags & 0x10000) {
                ok = 0;
            } else if (flags & 0x0004) {
                ok = 0;
            }
        } else {
            ok = (flags & 9) == 0;
        }
        if (flags & 0x0040) {
            ok = 0;
        }
    } else {
        def = rec->src->def;
        switch (mode) {
        case 0:
            if (rec->flags & 0x020) {
            } else if (rec->flags & 0x040) {
                ok = 0;
            } else if (flags & 0x10000) {
                ok = 0;
            } else if (def->cls != 0) {
                if (flags & 0x104) {
                    ok = 0;
                }
            } else if (def->kind != 4) {
                ok = 0;
            }
            break;
        case 1:
            if (rec->flags & 0x080) {
                ok = 0;
            } else if (flags & 0x20000) {
                ok = 0;
            } else if (flags & 0x4000) {
            } else if (flags & 0x109) {
                ok = 0;
            }
            break;
        case 2:
            if (flags & 0x40000) {
                ok = 0;
            } else {
                ok = (flags & 0x10D) == 0;
            }
            break;
        }
    }
    return ok;
}




s32 EftHit_IsStoppedByHit(EftHitRec *rec) {
    s32 result = 1;
    EftHitDef * __ptr32 __uptr def;

    if (rec->type == 1) {
        def = rec->src->def;
        if (def->cls == 0) {
            if (def->kind == 4) {
                result = 0;
            }
        } else if (def->kind == 9 || def->kind == 7) {
            result = 0;
        }
    }
    return result;
}


s32 EftHit_RearmImpact(EftHitRec *rec) {
    if (rec->type == 1) {
        if (rec->task->flags & 0x4000) {
            rec->task->flags &= ~0x0200;
        }
    }
    return 1;
}






s32 EftHit_ClashTech(EftHitRec *a, EftHitRec *b) {
    EftHitDef * __ptr32 __uptr defA = a->src->def;
    EftHitDef * __ptr32 __uptr defB = b->src->def;
    EftVec moveA;
    EftVec moveB;
    EftVec d;
    f32 t;
    s32 result;

    if (defA->cls == 0 || defB->cls == 0) {
        return 3;
    }
    if (!((defA->kind >= 0 && defA->kind <= 2) || defA->kind == 8)) {
        return 3;
    }
    if ((defA->flags & 0x100) || (defB->flags & 0x100) || defA->unk9 >= 2 || defB->unk9 >= 2) {
        return 3;
    }
    Vec4_Sub(&moveA, &a->pos, &a->prevPos);
    Vec4_Sub(&moveB, &b->pos, &b->prevPos);
    Vec4_Sub(&d, &b->prevPos, &a->prevPos);
    if (Vec3_Dot(&moveA, &d) > 0x0p0f && Vec3_Dot(&moveA, &moveB) < 0x0p0f) {
        result = 4;

        {


            extern s32 BtlChar_GetCount(void);
            if (BtlChar_GetCount() > 2) {
                if ((u32)a->objId < (u32)BtlChar_GetCount()) {
                    EftTechEvt_RequestStop(a->objId);
                }
                if ((u32)b->objId < (u32)BtlChar_GetCount()) {
                    EftTechEvt_RequestStop(b->objId);
                }
            } else {
                EftTechEvt_RequestStop(0);
                EftTechEvt_RequestStop(1);
            }
        }




    } else {
        Vec4_Sub(&d, &a->pos, &b->pos);
        result = 2;
        Vec3_Normalize(&moveA, &moveA);
        Vec3_Normalize(&d, &d);
        t = Vec3_Dot(&d, &moveA);
        Vec4_Sub(&d, &b->pos, &a->pos);
        Vec3_Normalize(&moveB, &moveB);
        Vec3_Normalize(&d, &d);
        if (!(t < Vec3_Dot(&d, &moveB))) {
            result = 1;
        }
    }
    return result;
}


static inline s32 EftHit_CompareLevel(EftHitRec *a, EftHitRec *b) {
    if (a->level > b->level) {
        return 2;
    }
    if (a->level < b->level) {
        return 1;
    }
    return 3;
}


s32 EftHit_Clash(EftHitRec *a, EftHitRec *b) {
    s32 result = a->atk != 0;

    if (a->atk != 0 && b->atk != 0) {
        result = EftHit_CompareLevel(a, b);
    } else {
        if (b->atk != 0) {
            result = 2;
        }
        if (a->src != 0 && b->src != 0) {
            result = EftHit_ClashTech(a, b);
            if (result == 3) {
                result = EftHit_CompareLevel(a, b);
            }
        }
    }
    return result;
}


s32 EftHit_IsMultiHit(EftHitRec *rec) {
    if (rec->task == 0) {
        return 0;
    }
    if (rec->task->flags & 0x4000) {
        return 1;
    }
    return 0;
}


void EftHit_IncHitCount(EftHitRec *rec) {
    rec->task->hitCount++;
}


s32 EftHit_GetHitCount(EftHitRec *rec) {
    if (rec->task != 0) {
        return rec->task->hitCount;
    }
    return 0;
}


s32 EftHit_GetMaxHits(EftHitRec *rec) {
    if (rec->atk != 0) {
        return 0;
    }
    if (rec->src != 0) {
        return rec->src->def->maxHits;
    }
    return 0;
}


s32 EftHit_GetDefUnkB(EftHitRec *rec) {
    if (rec->atk != 0) {
        return 0;
    }
    if (rec->src != 0) {
        return rec->src->def->unkB;
    }
    return 0;
}


void EftHit_IncCountA(EftHitRec *rec) {
    if (rec->task != 0) {
        rec->task->countA++;
    }
}


void EftHit_SetCountA(EftHitRec *rec, s32 value) {
    if (rec->task != 0) {
        rec->task->countA = value;
    }
}


s32 EftHit_GetCountA(EftHitRec *rec) {
    if (rec->task != 0) {
        return rec->task->countA;
    }
    return 0;
}


s32 EftHit_HasDefFlag20(EftHitRec *rec) {
    if (rec->atk != 0) {
        return 0;
    }
    if (rec->src != 0) {
        if (rec->src->def->flags & 0x20) {
            return 1;
        }
    }
    return 0;
}


void EftHit_MarkLastHit(EftHitRec *rec) {
    s32 count;

    if (rec->src == 0) {
        return;
    }
    if (rec->flags & 0x800) {
        return;
    }
    if (EftHit_IsMultiHit(rec)) {
        if (EftHit_GetHitCount(rec) > 0) {
            if (EftHit_HasDefFlag20(rec)) {
                rec->flags |= 0x010;
            } else {
                count = EftHit_GetHitCount(rec);
                if (!(count < EftHit_GetMaxHits(rec))) {
                    rec->flags |= 0x010;
                }
            }
        }
    } else if (rec->src->def->kind != 4) {
        rec->flags |= 0x010;
    }
}


s32 EftHit_HasDefFlag200000(EftHitRec *rec) {
    if (rec->atk != 0) {
        return 0;
    }
    if (rec->src != 0) {
        if (rec->src->def->flags & 0x200000) {
            return 1;
        }
    }
    return 0;
}


s32 EftHit_NotifyBlastTask(u32 idx, void *mtx) {
    EftHitRec * __ptr32 __uptr rec;

    if (gEftHitList != 0) {
        if (idx < (u32)gEftHitList->count) {
            rec = &gEftHitList->rec[idx];
            if (rec->task != 0) {
                if (rec->type == 0) {
                    EftKiBomb_SetContact(rec->task, mtx);
                }
            }
        }
    }
}


s32 EftHit_IsRushHit(EftHitRec *rec) {
    s32 result = 0;
    EftHitDef * __ptr32 __uptr def;

    if (rec->atk != 0) {
        return 0;
    }
    if (rec->src != 0) {
        def = rec->src->def;
        if (def->cls == 0) {
            if (def->kind == 4) {
                result = 1;
            }
        } else {
            result = def->kind == 9;
        }
    }
    return result;
}


f32 EftHit_GetRadiusA(EftHitRec *rec) {
    switch (rec->shape.type) {
    case 0:
        return ((EftHitSphere * __ptr32 __uptr )rec->shape.a)->radius;
    case 1:
        return ((EftHitBox * __ptr32 __uptr )rec->shape.a)->radius;
    }
    return 0x0p0f;
}


f32 EftHit_GetRadiusB(EftHitRec *rec) {
    switch (rec->shape.type) {
    case 0:
        return ((EftHitSphere * __ptr32 __uptr )rec->shape.b)->radius;
    case 1:
        return ((EftHitBox * __ptr32 __uptr )rec->shape.b)->radius;
    }
    return 0x0p0f;
}


void EftHit_SetRadiusA(EftHitRec *rec, f32 radius) {
    switch (rec->shape.type) {
    case 0:
        ((EftHitSphere * __ptr32 __uptr )rec->shape.a)->radius = radius;
        break;
    case 1:
        ((EftHitBox * __ptr32 __uptr )rec->shape.a)->radius = radius;
        break;
    }
}


void EftHit_SetRadiusB(EftHitRec *rec, f32 radius) {
    switch (rec->shape.type) {
    case 0:
        ((EftHitSphere * __ptr32 __uptr )rec->shape.b)->radius = radius;
        break;
    case 1:
        ((EftHitBox * __ptr32 __uptr )rec->shape.b)->radius = radius;
        break;
    }
}


void EftHit_ClampToStage(void) {
    EftHitList * __ptr32 __uptr list = EftHit_GetList();
    EftHitRec * __ptr32 __uptr rec;
    EftHitShape * __ptr32 __uptr shape;
    s32 i;
    f32 radius;
    f32 len;

    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];
        if (rec->task != 0) {
            radius = BtlStage_GetInnerRadius() + 0x0p0f;
            if (radius < Port_sqrtf(rec->pos.x * rec->pos.x + rec->pos.z * rec->pos.z)) {
                if (!(rec->task->flags & 0x0010)) {
                    Vec4_Copy(&rec->task->pos, &rec->pos);
                    radius = Port_sqrtf(rec->task->pos.x * rec->task->pos.x + rec->task->pos.z * rec->task->pos.z);
                    rec->task->pos.x *= BtlStage_GetInnerRadius() / radius;
                    rec->task->pos.z *= BtlStage_GetInnerRadius() / radius;
                    shape = &rec->shape;
                    switch (shape->type) {
                    case 0:
                        Vec4_Copy(&((EftHitSphere * __ptr32 __uptr )shape->a)->pos, &rec->task->pos);
                        break;
                    case 1:
                        Vec4_Copy(&((EftHitBox * __ptr32 __uptr )shape->a)->pos, &rec->task->pos);
                        break;
                    }
                    rec->task->flags |= 0x0010;
                }
            }
        }
    }
}


void EftHit_UpdateResults(void) {
    EftHitList * __ptr32 __uptr list = EftHit_GetList();
    EftHitRec * __ptr32 __uptr rec;
    s32 i;

    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];
        if (rec->task != 0) {
            rec->task->result = EftHit_CalcResult(rec);
        }
    }
}


s32 EftHit_CalcResult(EftHitRec *rec) {
    s32 result = 0;
    s32 flags;
    s32 count;

    if (rec->task->flags & 0x0004) {
        result = 5;
    }
    if (rec->task->flags & 0x8000) {
        result = 1;
        rec->task->flags &= ~0x8000;
    }
    if (rec->task->flags & 0x0001) {
        if (rec->task->flags & 0x4000) {
            count = EftHit_GetHitCount(rec);
            if (EftHit_GetMaxHits(rec) < count) {
                if (!EftHit_HasDefFlag20(rec)) {
                    result = 5;
                }
            }
        } else if (EftHit_HasDefFlag20(rec)) {
            rec->task->flags |= 0x10000;
        } else {
            result = 4;
        }
    }
    flags = rec->task->flags;
    if (flags & 0x0008) {
        result = 4;
    }
    if (flags & 0x0002) {
        if (!(flags & 0x4000)) {
            result = 5;
        }
    }
    if (flags & 0x0020) {
        result = 5;
    }
    if (flags & 0x0010) {
        result = 5;
    }
    if (flags & 0x0100) {
        result = 3;
    }
    if (EftHit_IsTechClass(rec, 0)) {
        if (!(rec->task->flags & 0x0008)) {
            result &= ~5;
        }
    }
    return result;
}


void EftHitArena_Init(void) {
    gEftHitArena = ({ __auto_type __r2l10 = (sizeof(EftHitArena)); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l11, __r2l10); });
    memset(gEftHitArena, 0, sizeof(EftHitArena));
    gEftHitArena->size = 0x1800;
    gEftHitArena->base = ({ __auto_type __r2l12 = (gEftHitArena->size); __auto_type __r2l13 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l13, __r2l12); });
    memset(gEftHitArena->base, 0, gEftHitArena->size);
    gEftHitArena->cur = gEftHitArena->base;
}


void EftHitArena_Term(void) {
    if (gEftHitArena->base != 0) {
        ({ __auto_type __r2l14 = (gEftHitArena->base); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l15, __r2l14); });
        gEftHitArena->base = 0;
    }
    if (gEftHitArena != 0) {
        ({ __auto_type __r2l16 = (gEftHitArena); __auto_type __r2l17 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l17, __r2l16); });
        gEftHitArena = 0;
    }
}


void EftHitArena_Reset(void) {
    gEftHitArena->cur = gEftHitArena->base;
}





void *EftHitArena_Alloc20A(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x20])&gEftHitArena->cur)++);
}


void *EftHitArena_Alloc20B(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x20])&gEftHitArena->cur)++);
}


void *EftHitArena_Alloc40(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x40])&gEftHitArena->cur)++);
}


EftHitSphere *EftHitArena_AllocSphere(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x20])&gEftHitArena->cur)++);
}


void *EftHitArena_Alloc20C(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x20])&gEftHitArena->cur)++);
}


EftHitRec *EftHitArena_AllocRec(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x190])&gEftHitArena->cur)++);
}


EftHitBox *EftHitArena_AllocBox(void) {
    return ((void * __ptr32 __uptr )(*(u8 (* __ptr32 __uptr * __ptr32 __uptr )[0x30])&gEftHitArena->cur)++);
}


void EftHit_SetShape3(EftHitRec *rec, void *a, void *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 3;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShape4(EftHitRec *rec, void *a, void *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 4;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShape5(EftHitRec *rec, void *a, void *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 5;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShapeSpheres(EftHitRec *rec, EftHitSphere *a, EftHitSphere *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 0;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShape6(EftHitRec *rec, void *a, void *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 6;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShape2(EftHitRec *rec, void *a, void *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 2;
    shape->a = a;
    shape->b = b;
}


void EftHit_SetShapeBoxes(EftHitRec *rec, EftHitBox *a, EftHitBox *b) {
    EftHitShape * __ptr32 __uptr shape = &rec->shape;

    shape->type = 1;
    shape->a = a;
    shape->b = b;
}


s32 EftHit_IsTechClass(EftHitRec *rec, s32 cls) {
    s32 result = 0;

    if (rec->type == 1) {
        result = rec->src->def->cls == cls;
    }
    return result;
}


f32 EftHit_GetScale(EftHitRec *rec) {
    f32 scale = 0x800000p-23f;

    if (rec->src != 0) {
        scale = rec->src->def->scale;
    }
    if (rec->atk != 0) {
        scale = 0xccccccp-27f;
    }
    return scale;
}
# 915 "/src/src/battle/eft_a.c"
void EftHit_InitMultiHit(EftHitRec *rec) {
    s32 n;

    if (rec->src != 0) {
        n = rec->src->def->maxHits;
        if (n > 0) {
            rec->src->def->maxHits = rec->src->def->maxHits;
            rec->task->flags |= 0x4000;
            if (rec->task->flags & 0x0001) {
                rec->task->flags &= ~0x0001;
            }
        }
    }
}


void EftHit_SpawnBlastImpact(EftHitRec *rec) {
    EftImpactArg arg;
    EftHitAtk * __ptr32 __uptr atk;
    f32 scale;

    rec->task->pos.w = 0x800000p-23f;
    scale = 0x800000p-23f;
    atk = rec->atk;
    arg = (EftImpactArg){ rec->task->pos, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, 0, rec->objId, 0 };
    Vec4_Sub(&arg.dir, &rec->pos, &rec->prevPos);
    Vec3_Normalize(&arg.dir, &arg.dir);
    if (atk->unk1A == 1) {
        arg.id = 1;
        scale = 0x999999p-24f;
    }
    if (rec->task->flags & 0x0001) {
        if (rec->flags & 0x400) {
            EftGndDust_SpawnImpact(rec->objId, &rec->task->pos, 0x800000p-23f);
        } else {
            EftImpact_SpawnBlast(&(arg), scale, 0xccccccp-26f);
        }
    } else if (rec->task->flags & 0x0004) {
        if (!(rec->flags & 0x400)) {
            EftImpact_SpawnBlast(&(arg), scale, 0x800000p-23f);
        } else {
            EftGndDust_SpawnImpact(rec->objId, &rec->task->pos, 0x800000p-23f);
        }
    } else {
        EftImpact_SpawnBlast(&(arg), 0x800000p-23f, 0x800000p-24f);
    }
}



extern void Port_TerrainTechniqueContact(void*,void*,int);

void EftHit_SpawnTechImpact(EftHitRec *rec) {
    EftVec dir;
    EftHitSrc * __ptr32 __uptr src;
    s32 spawn = 0;

    rec->task->pos.w = 0x800000p-23f;
    src = rec->src;
    Vec4_Sub(&dir, &rec->prevPos, &rec->pos);
    Vec3_Normalize(&dir, &dir);
    if (rec->task->flags & 3) {
        EftVec pos;
        EftImpactArg arg;

        if (src->def->impactFx >= 0) {
            Vec4_Copy(&pos, &rec->task->pos);
            if (rec->task->flags & 0x4000) {
                if (EftHit_IsRushHit(rec)) {
                    spawn = 1;
                    ({ __auto_type __r2l18 = (&pos); __auto_type __r2l19 = (BtlCharApi_GetOpponentObjId(rec->objId)); BtlCharApi_GetNodePos(__r2l19, 0x11, __r2l18); });
                } else if (EftHit_GetHitCount(rec) == 1) {
                    spawn = 1;
                }
            } else {
                spawn = 1;
            }
            if (spawn) {
                arg = (EftImpactArg){ pos, dir, src->def->impactFx, rec->objId, 0 };
                EftImpact_SpawnBlast(&(arg), rec->src->def->impactScale, 0x800000p-24f);

                Port_TerrainTechniqueContact(rec,&rec->task->pos,0);

            }
        }
    } else if (rec->task->flags & 0x0004) {
        EftImpactArg arg;

        if (src->def->groundFx >= 0 && !BtlCharApi_TestFlagA4(rec->objId)) {
            BtlStage_HasFeature(7);
            spawn = 1;
        }
        if (spawn) {
            arg = (EftImpactArg){ rec->task->pos, dir, src->def->groundFx, rec->objId, 0 };
            EftImpact_SpawnBlast(&(arg), rec->src->def->groundScale, 0x800000p-23f);
        }
    }
}


void EftCam_Init(void) {
    gEftCam = ({ __auto_type __r2l20 = (sizeof(EftCam)); __auto_type __r2l21 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l21, __r2l20); });
    memset(gEftCam, 0, sizeof(EftCam));
}


void EftCam_Term(void) {
    ({ __auto_type __r2l22 = (gEftCam); __auto_type __r2l23 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l23, __r2l22); });
    gEftCam = 0;
}


void EftCam_Clear(void) {
    if (gEftCam != 0) {
        memset(gEftCam, 0, sizeof(EftCam));
    }
}



s32 Port_EftCamOwner(void) {
    return gEftCam != 0 && gEftCam->active ? gEftCam->objId : -1;
}



void EftCam_Start(EftCamArg *arg) {

    {extern s32 Port_StoryOwnAttackCamera(s32);if(arg&&Port_StoryOwnAttackCamera(arg->objId))return;}



    if (arg == 0 || arg->anim == 0) return;


    {





        extern s32 Port_CutShownObj(s32 objId);
        extern int Port_StoryNativeImpactCamera(int);
        if (!Port_CutShownObj(arg->objId)&&!Port_StoryNativeImpactCamera(arg->objId)) {
            return;
        }
    }

    gEftCam->arg = *arg;
    DemoCam_SetAnim(arg->anim);
    if (arg->objId != -1) {
        DemoCam_SetChr(BtlObj_Get(arg->objId));
        DemoCam_SetTime(BtlCharApi_GetChargedUnkC78(arg->objId));
    } else {
        DemoCam_SetTime(0x0p0f);
    }
    DemoCam_Start();
    gEftCam->objId = arg->objId;
    gEftCam->active = 1;
    gEftCam->hold = 0;
}


void EftCam_SetHold(s32 hold) {
    gEftCam->hold = hold;
}


void EftCam_SetPaused(s32 paused) {
    if (gEftCam->active) {
        gEftCam->paused = paused;
    }
}


s32 EftCam_IsPaused(void) {
    return gEftCam->paused;
}


s32 EftCam_IsActive(void) {
    return gEftCam->active;
}


void EftCam_Stop(void) {
    if (gEftCam->active) {
        DemoCam_Stop();
        gEftCam->active = 0;
    }
}


void EftCam_Update(void) {
    f32 time;

    if (!gEftCam->active) {
        return;
    }
    if (gEftCam->paused) {
        return;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (gEftCam->objId != -1) {
        if (!BtlCharApi_IsInTechnique(gEftCam->objId)) {
            return;
        }
        time = BtlCharApi_GetChargedUnkC78(gEftCam->objId);
    } else {
        time = DemoCam_GetTime() + 0x800000p-22f;
    }
    if (DemoCam_GetLength() < time) {
        DemoCam_SetTime(DemoCam_GetLength());
        if (!gEftCam->hold) {
            DemoCam_Stop();
            gEftCam->active = 0;
        }
    } else {
        DemoCam_SetTime(time);
    }
}





void EftGfx_LightClutDiffuse(u8 *dst, u8 *nrm, EftVec light, u8 r, u8 g, u8 b) {
    EftVec n;
    s32 i;
    s32 v;

    for (i = 0; i < 256; i++) {
        n.x = nrm[i * 4] - 0x800000p-16f;
        n.y = nrm[i * 4 + 1] - 0x800000p-16f;
        n.z = nrm[i * 4 + 2] - 0x800000p-16f;
        n.w = 0x800000p-23f;
        Vec3_Normalize(&n, &n);
        v = Vec3_Dot(&light, &n) * 0x800000p-16f;
        dst[i * 4] += r;
        dst[i * 4 + 1] += g;
        dst[i * 4 + 2] += b;
        if (v < 0) {
            v = 0;
        }
        v = v / 2 + 0x20;
        if (v > 0x80) {
            v = 0x80;
        }
        dst[i * 4 + 3] += v;
    }
}


void EftGfx_LightClutSpecular(u8 *dst, u8 *nrm, EftMtx view, EftMtx light, EftVec eye, f32 power) {
    EftVec h;
    EftVec r;
    EftVec n;
    EftVec c;
    EftVec z = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftMtx inv;
    s32 i;
    s32 v;
    f32 d = 0x0p0f;

    z.w = 0x800000p-23f;
    Mtx_InverseRT(&inv, &view);
    z.x = -inv.row[2].x;
    z.y = -inv.row[2].y;
    z.z = -inv.row[2].z;
    inv.row[3].x = inv.row[3].y = inv.row[3].z = d;
    c.x = Vec3_Dot(&z, &light.row[0]);
    c.y = Vec3_Dot(&z, &light.row[1]);
    c.z = Vec3_Dot(&z, &light.row[2]);
    c.w = 0x800000p-23f;
    for (i = 0; i < 256; i++) {
        n.x = nrm[i * 4] - 0x800000p-16f;
        n.y = nrm[i * 4 + 1] - 0x800000p-16f;
        n.z = nrm[i * 4 + 2] - 0x800000p-16f;
        n.w = 0x800000p-23f;
        Vec3_Normalize(&n, &n);
        d = Vec3_Dot(&eye, &n);
        d = d + d;
        r.x = n.x * d - eye.x;
        r.y = n.y * d - eye.y;
        r.z = n.z * d - eye.z;
        r.w = 0x800000p-23f;
        Mtx_MulVec4(&h, &inv, &r);
        v = Vec3_Dot(&c, &h) * (power * 0xff0000p-16f);
        if (v < 0) {
            v = 0;
        }
        if (v > 255) {
            v = 255;
        }
        dst[i * 4] += v;
        dst[i * 4 + 1] += v;
        dst[i * 4 + 2] += v;
        dst[i * 4 + 3] += 0x80;
    }
}


void EftGfx_LerpClut(u8 *dst, u8 *a, u8 *b, f32 t) {
    EftVec va;
    EftVec vb;
    EftVec out;
    s32 i;

    if (t < 0x0p0f) {
        t = 0x0p0f;
    }
    if (t > 0x800000p-23f) {
        t = 0x800000p-23f;
    }
    for (i = 0; i < 256; i++) {
        Vec4_Set(&va, a[i * 4], a[i * 4 + 1], a[i * 4 + 2], a[i * 4 + 3]);
        Vec4_Set(&vb, b[i * 4], b[i * 4 + 1], b[i * 4 + 2], b[i * 4 + 3]);
        Vec4_Lerp(&out, &va, &vb, t);
        dst[i * 4] = (u32)out.x;
        dst[i * 4 + 1] = (u32)out.y;
        dst[i * 4 + 2] = (u32)out.z;
        dst[i * 4 + 3] = (u32)out.w;
    }
}


void EftMath_CalcTangentFrame(EftMtx *out, EftVec *pos, EftVec *uv) {
    EftVec n;
    EftVec c;
    EftVec e1;
    EftVec e2;

    Vec4_Set(&e1, pos[1].x - pos[0].x, uv[1].x - uv[0].x, uv[1].y - uv[0].y, 0x800000p-23f);
    Vec4_Set(&e2, pos[2].x - pos[0].x, uv[2].x - uv[0].x, uv[2].y - uv[0].y, 0x800000p-23f);
    Vec3_Cross(&c, &e1, &e2);
    out->row[0].x = -c.y / c.x;
    out->row[1].x = -c.z / c.x;
    Vec4_Set(&e1, pos[1].y - pos[0].y, uv[1].x - uv[0].x, uv[1].y - uv[0].y, 0x800000p-23f);
    Vec4_Set(&e2, pos[2].y - pos[0].y, uv[2].x - uv[0].x, uv[2].y - uv[0].y, 0x800000p-23f);
    Vec3_Cross(&c, &e1, &e2);
    out->row[0].y = -c.y / c.x;
    out->row[1].y = -c.z / c.x;
    Vec4_Set(&e1, pos[1].z - pos[0].z, uv[1].x - uv[0].x, uv[1].y - uv[0].y, 0x800000p-23f);
    Vec4_Set(&e2, pos[2].z - pos[0].z, uv[2].x - uv[0].x, uv[2].y - uv[0].y, 0x800000p-23f);
    Vec3_Cross(&c, &e1, &e2);
    out->row[0].z = -c.y / c.x;
    out->row[1].z = -c.z / c.x;
    Vec3_Cross(&n, &out->row[0], &out->row[1]);
    Vec3_Cross(&out->row[1], &n, &out->row[0]);
    Vec3_Normalize(&out->row[0], &out->row[0]);
    Vec3_Normalize(&out->row[1], &out->row[1]);
    Vec3_Normalize(&out->row[2], &n);
    out->row[0].w = 0x800000p-23f;
    out->row[1].w = 0x800000p-23f;
    out->row[2].w = 0x800000p-23f;
    out->row[3].w = 0x800000p-23f;
    out->row[3].x = 0x0p0f;
    out->row[3].y = 0x0p0f;
    out->row[3].z = 0x0p0f;
}


s32 EftMath_MtxFromDir(EftMtx *out, EftVec *dir, f32 roll) {
    EftVec up = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftVec right;
    EftVec fwd;
    EftMtx rot;

    up.y = (-0x800000p-23f);
    Vec3_Normalize(&fwd, dir);
    if (fwd.x == 0x0p0f && fwd.y == 0x0p0f && fwd.z == 0x0p0f) {
        return 0;
    }
    Vec3_Cross(&right, &up, &fwd);
    Vec3_Normalize(&right, &right);
    Vec3_Cross(&up, &right, &fwd);
    Vec3_Normalize(&up, &up);
    Mtx_StoreIdentity(out);
    out->row[0].x = right.x;
    out->row[0].y = right.y;
    out->row[0].z = right.z;
    out->row[1].x = up.x;
    out->row[1].y = up.y;
    out->row[1].z = up.z;
    out->row[2].x = fwd.x;
    out->row[2].y = fwd.y;
    out->row[2].z = fwd.z;
    if (roll != 0x0p0f) {
        Mtx_StoreIdentity(&rot);
        Mtx_RotateZ(&rot, &rot, roll);
        Mtx_Mul(out, out, &rot);
    }
    return 1;
}


f32 EftMath_WrapAngle(f32 angle) {
    s32 n;

    if (angle >= 0xc90fdap-22f) {
        n = (angle - 0xc90fdap-22f) / 0xc90fdap-21f;
        n = abs(n);
        angle -= n * 0xc90fdap-21f + 0xc90fdap-21f;
    } else if (angle <= (-0xc90fdap-22f)) {
        n = (angle + 0xc90fdap-22f) / 0xc90fdap-21f;
        n = abs(n);
        angle += n * 0xc90fdap-21f + 0xc90fdap-21f;
    }
    return angle;
}


void EftMath_CatmullRom(EftVec out, EftVec *p, f32 t) {
    EftMtx basis = { { { (-0x800000p-23f), 0xc00000p-22f, (-0xc00000p-22f), 0x800000p-23f }, { 0x800000p-22f, (-0xa00000p-21f), 0x800000p-21f, (-0x800000p-23f) }, { (-0x800000p-23f), 0x0p0f, 0x800000p-23f, 0x0p0f },
                       { 0x0p0f, 0x800000p-22f, 0x0p0f, 0x0p0f } } };
    EftVec tv;
    EftMtx pts;

    Vec4_Set(&pts.row[0], p[0].x, p[0].y, p[0].z, p[0].w);
    Vec4_Set(&pts.row[1], p[1].x, p[1].y, p[1].z, p[1].w);
    Vec4_Set(&pts.row[2], p[2].x, p[2].y, p[2].z, p[2].w);
    Vec4_Set(&pts.row[3], p[3].x, p[3].y, p[3].z, p[3].w);
    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Mtx_MulVec4(&tv, &basis, &tv);
    Mtx_MulVec4(&tv, &pts, &tv);
    Vec4_Div(&out, &tv, 0x800000p-22f);
}


void EftMath_Spline3(EftVec *out, EftVec *p, f32 t) {
    EftMtx basis = { { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x800000p-23f, (-0x800000p-22f), 0x800000p-23f }, { 0x0p0f, (-0xc00000p-22f), 0x800000p-21f, (-0x800000p-23f) },
                       { 0x0p0f, 0x800000p-22f, 0x0p0f, 0x0p0f } } };
    EftMtx pts;
    EftVec tv;

    Vec4_Set(&pts.row[0], 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    Vec4_Set(&pts.row[1], p[0].x, p[0].y, p[0].z, p[0].w);
    Vec4_Set(&pts.row[2], p[1].x, p[1].y, p[1].z, p[1].w);
    Vec4_Set(&pts.row[3], p[2].x, p[2].y, p[2].z, p[2].w);
    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Mtx_MulVec4(&tv, &basis, &tv);
    Mtx_MulVec4(&tv, &pts, &tv);
    Vec4_Div(out, &tv, 0x800000p-22f);
    out->w = 0x800000p-23f;
}


void EftMath_Spline3B(EftVec out, EftVec *p, f32 t) {
    EftMtx basis = { { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x800000p-23f, (-0x800000p-22f), 0x800000p-23f, 0x0p0f }, { (-0x800000p-23f), 0x0p0f, 0x800000p-23f, 0x0p0f },
                       { 0x0p0f, 0x800000p-22f, 0x0p0f, 0x0p0f } } };
    EftMtx pts;
    EftVec tv;

    Vec4_Set(&pts.row[0], p[0].x, p[0].y, p[0].z, p[0].w);
    Vec4_Set(&pts.row[1], p[1].x, p[1].y, p[1].z, p[1].w);
    Vec4_Set(&pts.row[2], p[2].x, p[2].y, p[2].z, p[2].w);
    Vec4_Set(&pts.row[3], 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Mtx_MulVec4(&tv, &basis, &tv);
    Mtx_MulVec4(&tv, &pts, &tv);
    Vec4_Div(&out, &tv, 0x800000p-22f);
}


void EftMath_Bezier(EftVec out, EftVec *p, f32 t) {
    EftMtx basis = { { { (-0x800000p-23f), 0xc00000p-22f, (-0xc00000p-22f), 0x800000p-23f }, { 0xc00000p-22f, (-0xc00000p-21f), 0xc00000p-22f, 0x0p0f }, { (-0xc00000p-22f), 0xc00000p-22f, 0x0p0f, 0x0p0f },
                       { 0x800000p-23f, 0x0p0f, 0x0p0f, 0x0p0f } } };
    EftMtx pts;
    EftVec tv;

    Vec4_Set(&pts.row[0], p[0].x, p[0].y, p[0].z, p[0].w);
    Vec4_Set(&pts.row[1], p[1].x, p[1].y, p[1].z, p[1].w);
    Vec4_Set(&pts.row[2], p[2].x, p[2].y, p[2].z, p[2].w);
    Vec4_Set(&pts.row[3], p[3].x, p[3].y, p[3].z, p[3].w);
    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Mtx_MulVec4(&tv, &basis, &tv);
    Mtx_MulVec4(&tv, &pts, &tv);
    Vec4_Copy(&out, &tv);
}


void EftMath_Lerp(EftVec out, EftVec *p, f32 t) {
    s32 i;

    for (i = 0; i < 3; i++) {
        out.v[i] = p[0].v[i] + (p[1].v[i] - p[0].v[i]) * t;
    }
    out.w = 0x0p0f;
}


void EftMath_TcbSpline(EftVec out, EftVec *p, f32 t, f32 tension, f32 bias, f32 continuity) {
    EftMtx basis = { { { 0x800000p-22f, (-0x800000p-22f), 0x800000p-23f, 0x800000p-23f }, { (-0xc00000p-22f), 0xc00000p-22f, (-0x800000p-22f), (-0x800000p-23f) }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f },
                       { 0x800000p-23f, 0x0p0f, 0x0p0f, 0x0p0f } } };
    EftVec tv;
    EftVec k;
    EftMtx m;
    EftVec h;
    EftVec tmp;

    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Vec4_Set(&k, (0x800000p-23f - tension) * (bias + 0x800000p-23f) * (continuity + 0x800000p-23f) * 0x800000p-24f,
             (0x800000p-23f - tension) * (0x800000p-23f - bias) * (0x800000p-23f - continuity) * 0x800000p-24f,
             (0x800000p-23f - tension) * (0x800000p-23f - bias) * (continuity + 0x800000p-23f) * 0x800000p-24f,
             (0x800000p-23f - tension) * (bias + 0x800000p-23f) * (0x800000p-23f - continuity) * 0x800000p-24f);
    Mtx_MulVec4(&h, &basis, &tv);
    Vec4_Sub(&m.row[0], &p[1], &p[0]);
    Vec4_Sub(&m.row[1], &p[2], &p[1]);
    Vec4_Sub(&m.row[2], &p[2], &p[1]);
    Vec4_Sub(&m.row[3], &p[3], &p[2]);
    Vec4_Scale(&tmp, &m.row[0], k.x);
    Vec4_Scale(&m.row[2], &m.row[1], k.y);
    Vec4_Add(&m.row[2], &m.row[2], &tmp);
    Vec4_Scale(&tmp, &m.row[1], k.z);
    Vec4_Scale(&m.row[3], &m.row[3], k.w);
    Vec4_Add(&m.row[3], &m.row[3], &tmp);
    Vec4_Copy(&m.row[0], &p[1]);
    Vec4_Copy(&m.row[1], &p[2]);
    Mtx_MulVec4(&out, &m, &h);
}


EftVec *EftGfx_GetClipPlanes(void) {
    return gEftClipPlanes;
}


void EftGfx_UpdateClipPlanes(void) {
    EftVec * __ptr32 __uptr plane = gEftClipPlanes;
    EftMtx m;
    EftVec eye;
    f32 angle = 0x860a91p-24f;

    f32 aspect = 0xc00000p-24f / Port_WideFactor();



    f32 one = 0x800000p-23f;
    f32 angle2;
    f32 s;
    f32 c;
    s32 i;

    s = Port_sinf(angle);
    c = Port_cosf(angle);
    plane[0].x = 0x0p0f;
    plane[0].y = c;
    plane[0].z = s;
    plane[0].w = one;
    plane[1].x = 0x0p0f;
    plane[1].y = -c;
    plane[1].z = s;
    plane[1].w = one;
    angle2 = Port_atanf(s / (c * aspect));
    s = Port_sinf(angle2);
    c = Port_cosf(angle2);
    plane[2].x = -c;
    plane[2].y = 0x0p0f;
    plane[2].z = s;
    plane[2].w = one;
    plane[3].x = c;
    plane[3].y = 0x0p0f;
    plane[3].z = s;
    plane[3].w = one;
    plane[4].x = 0x0p0f;
    plane[4].y = 0x0p0f;
    plane[4].z = one;
    plane[4].w = -one;
    Mtx_InverseRT(&m, (EftMtx * __ptr32 __uptr )(gBtlCamView + 0x40));
    Vec4_Copy(&eye, &m.row[3]);
    m.row[3].x = m.row[3].y = m.row[3].z = 0x0p0f;
    for (i = 0; i < 5; i++) {
        Mtx_MulVec4(&plane[i], &m, &plane[i]);
        plane[i].w = -Vec3_Dot(&plane[i], &eye);
    }
    plane[4].w -= 0x999999p-25f;
}


s32 EftAim_GetDir(EftVec *out, s32 arg, s32 objId) {

    {extern s32 Port_StorySkyAim(s32,float*);if(Port_StorySkyAim(objId,(float* __ptr32 __uptr )out))return 1;}

    EftVec rot;

    if (BtlCharApi_IsLockedOn(objId)) {
        BtlCharApi_CalcAimDir45(objId, arg, out);
    } else {
        BtlCharApi_GetRot(objId, &rot);
        out->x = Port_sinf(rot.y);
        out->y = 0x0p0f;
        out->z = Port_cosf(rot.y);
        out->w = 0x800000p-23f;
    }
    Vec3_Normalize(out, out);
    return 1;
}





s32 EftAim_GetDirKeep(EftHitSrc *src, EftVec *out, s32 arg, s32 objId) {

    {extern s32 Port_StorySkyAim(s32,float*);if(Port_StorySkyAim(objId,(float* __ptr32 __uptr )out))return 1;}

    EftVec rot;
    EftVec fwd;
    EftVec flat;

    BtlCharApi_GetRot(objId, &rot);
    fwd.x = Port_sinf(rot.y);
    fwd.y = 0x0p0f;
    fwd.z = Port_cosf(rot.y);
    fwd.w = 0x800000p-23f;
    if (BtlCharApi_IsLockedOn(objId)) {
        if (src != 0) {
            if (src->def->aimMode == 0) {
                BtlCharApi_CalcAimDir45(objId, arg, out);
            } else if (!(src->aimFlags & 2)) {
                BtlCharApi_CalcAimDir45(objId, arg, out);
                Vec4_Copy(&src->aimDir, out);
                src->aimFlags |= 2;
            } else {
                Vec4_Copy(out, &src->aimDir);
            }
            Vec3_Normalize(out, out);
            Vec4_Copy(&flat, out);
            flat.y = 0x0p0f;
            if (Vec3_Dot(&flat, &fwd) < 0x800000p-24f) {
                Vec4_Copy(out, &fwd);
            }
        }
    } else {
        Vec4_Copy(out, &fwd);
    }
    return 1;
}


void EftMath_RotateAboutAxis(EftVec *out, EftVec *v, EftVec *axis, f32 angle) {
    EftVec a;
    EftVec b;
    EftVec c;
    f32 cs = Port_cosf(angle);
    f32 sn = Port_sinf(angle);

    Vec3_Scale(&a, v, cs);
    Vec3_Cross(&b, axis, v);
    Vec3_Scale(&b, &b, sn);
    ({ __auto_type __r2l24 = (Vec3_Dot(axis, v) * (0x800000p-23f - cs)); __auto_type __r2l25 = (axis); __auto_type __r2l26 = (&c); Vec3_Scale(__r2l26, __r2l25, __r2l24); });
    Vec3_Add(out, &a, &b);
    Vec3_Add(out, out, &c);
    out->w = v->w;
}






void EftAim_Home(EftVec *out, EftVec *pos, EftVec *dir, s32 objId, f32 speed, f32 maxTurn) {
    EftVec target;
    EftVec move;
    EftVec lead;
    EftVec newDir;
    EftVec cur;
    EftVec to;
    EftVec axis;
    s32 opp = BtlCharApi_GetOpponentObjId(objId);
    f32 frames;
    f32 t;
    f32 d;
    f32 angle;


    {extern void Port_StoryShotSteer(int, float *, float *);Port_StoryShotSteer(objId, (float * __ptr32 __uptr )pos, (float * __ptr32 __uptr )dir);}

    Vec3_Normalize(dir, dir);
    if (!BtlCharApi_IsLockedOn(objId)) {
        Vec4_Copy(out, dir);
        return;
    }
    BtlCharApi_GetNodePos(opp, 0x11, &target);
    Vec4_Sub(&to, &target, pos);
    frames = Port_sqrtf(Vec3_Dot(&to, &to)) / speed;
    speed = frames;
    if (speed > 0xf00000p-20f) {
        speed = 0xf00000p-20f;
    }
    BtlCharApi_GetFrameMove(opp, &move);
    Vec4_Scale(&lead, &move, speed * 0x800000p-24f);
    Vec4_Add(&target, &target, &lead);
    Vec4_Sub(&to, &target, pos);
    Vec3_Normalize(&to, &to);
    Vec3_Normalize(&cur, dir);
    d = Vec3_Dot(&to, &cur);
    if (d > 0x0p0f) {
        if (d > 0x800000p-23f) {
            d = 0x800000p-23f;
        }
        angle = Port_acosf(d);
        if (frames > 0x800000p-22f) {
            angle /= frames * 0x800000p-24f;
        }
        t = maxTurn;
        if (!(t < angle)) {
            t = angle;
        }
        Vec3_Cross(&axis, &cur, &to);
        Vec3_Normalize(&axis, &axis);
        EftMath_RotateAboutAxis(&newDir, &cur, &axis, t);
        Vec3_Normalize(&newDir, &newDir);
    } else {
        Vec4_Copy(&newDir, &cur);
    }
    Vec4_Copy(out, &newDir);
    Vec3_Normalize(out, out);
}


typedef struct EftGfxScr {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftGfxScr;






void EftGfx_DrawPolyAvgZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 flip, u64 tex, s32 zOfs) {




    EftGfxVert portPoly[16];
    __builtin_memcpy(portPoly, verts, 3 * sizeof(EftGfxVert));
    verts = portPoly;

    EftGfxScr scr[9];
    EftVec col[9];
    EftVec * __ptr32 __uptr plane;
    s32 count = 3;
    s32 i;
    s32 z;

    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        count = ClipPoly_ClipPlane(verts, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((void * __ptr32 __uptr )scr, col, verts, count);
        for (i = 2; i < count; i++) {
            z = ((scr[0].z + scr[i - 1].z + scr[i].z) / 3) >> 8;
            if (flip) { z = 0x1000 - z; }
            if (scr[0].z > 0xFFFFFF) { scr[0].z = 0xFFFFFF; }
            if (scr[i - 1].z > 0xFFFFFF) { scr[i - 1].z = 0xFFFFFF; }
            if (scr[i].z > 0xFFFFFF) { scr[i].z = 0xFFFFFF; }
            EftPrim_DrawTriangle((void * __ptr32 __uptr )&scr[0], (void * __ptr32 __uptr )&scr[i - 1], (void * __ptr32 __uptr )&scr[i], &verts[0].uv, &verts[i - 1].uv, &verts[i].uv, &col[0],
                          &col[i - 1], &col[i], arg2, arg3, arg1, z + zOfs, tex);
        }
    }
}


void EftGfx_DrawPolyFixedZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, s32 z) {




    EftGfxVert portPoly[16];
    __builtin_memcpy(portPoly, verts, 3 * sizeof(EftGfxVert));
    verts = portPoly;

    EftGfxScr scr[9];
    EftVec col[9];
    EftVec * __ptr32 __uptr plane;
    s32 count = 3;
    s32 i;

    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        count = ClipPoly_ClipPlane(verts, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((void * __ptr32 __uptr )scr, col, verts, count);
        for (i = 2; i < count; i++) {
            if (flip) { z = 0x1000 - z; }
            if (scr[0].z > 0xFFFFFF) { scr[0].z = 0xFFFFFF; }
            if (scr[i - 1].z > 0xFFFFFF) { scr[i - 1].z = 0xFFFFFF; }
            if (scr[i].z > 0xFFFFFF) { scr[i].z = 0xFFFFFF; }
            if (front) { scr[0].z = 0xFFFFFF; scr[i - 1].z = 0xFFFFFF; scr[i].z = 0xFFFFFF; }
            EftPrim_DrawTriangle((void * __ptr32 __uptr )&scr[0], (void * __ptr32 __uptr )&scr[i - 1], (void * __ptr32 __uptr )&scr[i], &verts[0].uv, &verts[i - 1].uv, &verts[i].uv, &col[0],
                          &col[i - 1], &col[i], arg2, arg3, arg1, z, tex);
        }
    }
}


void EftGfx_DrawPolyAvgZFront(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                              s32 zOfs) {




    EftGfxVert portPoly[16];
    __builtin_memcpy(portPoly, verts, 3 * sizeof(EftGfxVert));
    verts = portPoly;

    EftGfxScr scr[9];
    EftVec col[9];
    EftVec * __ptr32 __uptr plane;
    s32 count = 3;
    s32 i;
    s32 z;

    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        count = ClipPoly_ClipPlane(verts, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((void * __ptr32 __uptr )scr, col, verts, count);
        for (i = 2; i < count; i++) {
            z = ((scr[0].z + scr[i - 1].z + scr[i].z) / 3) >> 8;
            if (flip) { z = 0x1000 - z; }
            if (scr[0].z > 0xFFFFFF) { scr[0].z = 0xFFFFFF; }
            if (scr[i - 1].z > 0xFFFFFF) { scr[i - 1].z = 0xFFFFFF; }
            if (scr[i].z > 0xFFFFFF) { scr[i].z = 0xFFFFFF; }
            if (front) { scr[0].z = 0xFFFFFF; scr[i - 1].z = 0xFFFFFF; scr[i].z = 0xFFFFFF; }
            EftPrim_DrawTriangle((void * __ptr32 __uptr )&scr[0], (void * __ptr32 __uptr )&scr[i - 1], (void * __ptr32 __uptr )&scr[i], &verts[0].uv, &verts[i - 1].uv, &verts[i].uv, &col[0],
                          &col[i - 1], &col[i], arg2, arg3, arg1, z + zOfs, tex);
        }
    }
}


void EftGfx_DrawPolyScaledZ(EftGfxVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                              f32 zScale) {




    EftGfxVert portPoly[16];
    __builtin_memcpy(portPoly, verts, 3 * sizeof(EftGfxVert));
    verts = portPoly;

    EftGfxScr scr[9];
    EftVec col[9];
    EftVec * __ptr32 __uptr plane;
    s32 count = 3;
    s32 i;
    s32 z;

    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        count = ClipPoly_ClipPlane(verts, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((void * __ptr32 __uptr )scr, col, verts, count);
        for (i = 2; i < count; i++) {
            z = ((scr[0].z + scr[i - 1].z + scr[i].z) / 3) >> 8;
            if (flip) { z = 0x1000 - z; }
            if (scr[0].z > 0xFFFFFF) { scr[0].z = 0xFFFFFF; }
            if (scr[i - 1].z > 0xFFFFFF) { scr[i - 1].z = 0xFFFFFF; }
            if (scr[i].z > 0xFFFFFF) { scr[i].z = 0xFFFFFF; }
            if (front) { scr[0].z = 0xFFFFFF; scr[i - 1].z = 0xFFFFFF; scr[i].z = 0xFFFFFF; }
            EftPrim_DrawTriangle((void * __ptr32 __uptr )&scr[0], (void * __ptr32 __uptr )&scr[i - 1], (void * __ptr32 __uptr )&scr[i], &verts[0].uv, &verts[i - 1].uv, &verts[i].uv, &col[0],
                          &col[i - 1], &col[i], arg2, arg3, arg1, (s32)(z * zScale), tex);
        }
    }
}


typedef struct EftGfxXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftGfxXyzf;

typedef struct EftGfxRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftGfxRgbaq;

typedef struct EftGfxSt {
    f32 s, t;
} EftGfxSt;



typedef struct EftGfxStripPkt {
               u32 dmaTag;
               struct EftGfxStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftGfxRgbaq rgbaq0;
               EftGfxSt st0;
               EftGfxXyzf xyz0;
               EftGfxRgbaq rgbaq1;
               EftGfxSt st1;
               EftGfxXyzf xyz1;
               EftGfxRgbaq rgbaq2;
               EftGfxSt st2;
               EftGfxXyzf xyz2;
               EftGfxRgbaq rgbaq3;
               EftGfxSt st3;
               EftGfxXyzf xyz3;
} EftGfxStripPkt;

extern s32 Vu0Cur_ProjectPoint(EftGfxScr *out, EftVec *pos);
extern void Vec4_Mul(EftVec *dst, EftVec *a, EftVec *b);
extern void Vec4_ToInt(EftGfxScr *dst, EftVec *src);
extern s32 EftPrim_IsOffScreen(s32 x, s32 y, s32 z);
# 1861 "/src/src/battle/eft_a.c"
void EftGfx_DrawSprite(EftVec *pos, EftVec *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 layer,
                       s32 front, u64 tex0) {
    EftMtx m;
    EftVec aspect;
    EftVec a;
    EftVec b;
    EftGfxScr scr __attribute__((aligned(16)));
    EftGfxScr ia __attribute__((aligned(16)));
    EftGfxScr ib __attribute__((aligned(16)));
    f32 scale = *(f32 * __ptr32 __uptr )(gBtlCamView + 0x234);
    s32 sw;
    s32 sh;
    s32 z;
    s32 x0, y0, x1, y1, x2, y2, x3, y3;
    s32 zz;
    s32 abe = 1;
    s32 ctx;
    s32 l;
    EftGfxStripPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;


    ({ __auto_type __r2l27 = (0x800000p-23f); __auto_type __r2l28 = (0x800000p-23f); __auto_type __r2l29 = (0x955555p-23f * Port_WideFactor()); __auto_type __r2l30 = (0x800000p-23f); __auto_type __r2l31 = (&aspect); Vec4_Set(__r2l31, __r2l30, __r2l29, __r2l28, __r2l27); });



    pos->w = 0x800000p-23f;
    Vu0Cur_ProjectPoint(&scr, pos);
    sw = w;
    sh = h;
    scale *= 0x800000p-11f;
    z = scr.z >> 8;
    scale /= scr.w;
    sw = (sw * (s32)scale) >> 12;
    sh = (sh * (s32)scale) >> 12;
    if (sw < 2 || sh < 2) {
        return;
    }
    w = sw;
    h = sh;
    Vec4_Set(&a, w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&b, -w, h, 0x0p0f, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_MulVec4(&a, &m, &a);
    Mtx_MulVec4(&b, &m, &b);
    Vec4_Mul(&a, &a, &aspect);
    Vec4_Mul(&b, &b, &aspect);
    Vec4_ToInt(&ia, &a);
    Vec4_ToInt(&ib, &b);
    if (EftPrim_IsOffScreen(scr.x - ia.x, scr.y - ia.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x + ib.x, scr.y + ib.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x - ib.x, scr.y - ib.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x + ia.x, scr.y + ia.y, scr.z)) {
        return;
    }
    if (front) {
        scr.z = 0xFFFFFF;
    }
    p = (EftGfxStripPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    x0 = scr.x - ia.x;
    y0 = scr.y - ia.y;
    x1 = scr.x + ib.x;
    y1 = scr.y + ib.y;
    x2 = scr.x - ib.x;
    y2 = scr.y - ib.y;
    x3 = scr.x + ia.x;
    y3 = scr.y + ia.y;
    zz = scr.z;
    if (p == 0) {
        return;
    }
    ctx = layer >= 2;
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1C;
    p->dmaTag = 0x20000008;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000008;
    p->gifTag = 0xE400000000008001;
    p->regs = 0x42142142142160 + (ctx << 4);
    p->next = 0;
    p->rgbaq0.r = color->x;
    p->rgbaq0.g = color->y;
    p->rgbaq0.b = color->z;
    p->rgbaq0.a = color->w;
    p->rgbaq0.q = 0x800000p-23f;
    p->rgbaq1.r = color->x;
    p->rgbaq1.g = color->y;
    p->rgbaq1.b = color->z;
    p->rgbaq1.a = color->w;
    p->rgbaq1.q = 0x800000p-23f;
    p->rgbaq2.r = color->x;
    p->rgbaq2.g = color->y;
    p->rgbaq2.b = color->z;
    p->rgbaq2.a = color->w;
    p->rgbaq2.q = 0x800000p-23f;
    p->rgbaq3.r = color->x;
    p->rgbaq3.g = color->y;
    p->rgbaq3.b = color->z;
    p->rgbaq3.a = color->w;
    p->rgbaq3.q = 0x800000p-23f;
    p->st0.s = u0;
    p->st0.t = v0;
    p->st1.s = u0;
    p->st1.t = v1;
    p->st2.s = u1;
    p->st2.t = v0;
    p->st3.s = u1;
    p->st3.t = v1;
    p->xyz0.x = x0;
    p->xyz0.y = y0;
    p->xyz0.z = zz;
    p->xyz0.f = 0xFF;
    p->xyz1.x = x1;
    p->xyz1.y = y1;
    p->xyz1.z = zz;
    p->xyz1.f = 0xFF;
    p->xyz2.x = x2;
    p->xyz2.y = y2;
    p->xyz2.z = zz;
    p->xyz2.f = 0xFF;
    p->xyz3.x = x3;
    p->xyz3.y = y3;
    p->xyz3.z = zz;
    p->xyz3.f = 0xFF;
    p->tex0 = tex0;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}


# 1 "port/include/mod_ground_charge.inc" 1

# 1 "port/include/mod_ground_charge.h" 1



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
# 5 "port/include/mod_ground_charge.h" 2



typedef struct {float x,y,z;} GcVec;
typedef struct {GcVec p,n;int age,owner,live;float height;int surface,tier;} GcMark;
typedef struct {GcVec p;float size,shade,alpha;int seed,surface;} GcRock;
typedef struct {GcVec p,n;int held,age,fall,live;float height;int surface,tier;} GcActor;
typedef struct {GcActor actors[16];GcMark marks[32];GcRock rocks[64];int next,quality,count;} GcState;
static void GC_Reset(GcState*s){unsigned i;unsigned char*p=(unsigned char*)s;for(i=0;i<sizeof(*s);i++)p[i]=0;}

static float GC_Float(int x){volatile int v=x;return (float)v;}

static int GC_PowerTier(long long p){return p<=0?0:p<1000LL?0:p<1000000LL?1:p<10000000000LL?2:p<100000000000000LL?3:p<1000000000000000LL?4:5;}

static float GC_EffectHeight(float h,int tier){if(!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (h), double), __fpclassify(h), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (h), float), __fpclassifyf(h), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (h), long double), __fpclassifyl(h), (__builtin_trap(),0)))) & 0x0100) == 0)||h<0xccccccp-26f)h=0xa00000p-20f;if(h>0xa00000p-17f)h=0xa00000p-17f;if(tier==5&&h<0xa33333p-19f)h=0xa33333p-19f;return h;}
static float GC_TierScale(int tier){static const float scales[6]={0xb33333p-25f,0xa66666p-24f,0x800000p-23f,0xacccccp-23f,0xd99999p-23f,0x900000p-22f};return scales[tier>=0&&tier<6?tier:0];}
static int GC_Finite(GcVec p){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.x), double), __fpclassify(p.x), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.x), float), __fpclassifyf(p.x), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.x), long double), __fpclassifyl(p.x), (__builtin_trap(),0)))) & 0x0100) == 0)&&((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.y), double), __fpclassify(p.y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.y), float), __fpclassifyf(p.y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.y), long double), __fpclassifyl(p.y), (__builtin_trap(),0)))) & 0x0100) == 0)&&((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.z), double), __fpclassify(p.z), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.z), float), __fpclassifyf(p.z), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (p.z), long double), __fpclassifyl(p.z), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(p.x)<0x989680p0f&&Port_fabsf(p.y)<0x989680p0f&&Port_fabsf(p.z)<0x989680p0f;}
static void GC_Touch(GcState*s,int actor,GcVec p,GcVec n,int eligible){
 GcActor*a;float dx,dz;if(!s->quality||actor<0||actor>=16||!eligible||!GC_Finite(p)||!GC_Finite(n)||n.y>(-0xb33333p-24f))return;
 a=s->actors+actor;dx=p.x-a->p.x;dz=p.z-a->p.z;
 if(!a->live||a->fall||dx*dx+dz*dz>0xc80000p-11f){GcMark*m=s->marks+s->next;s->next=(s->next+1)%32;*m=(GcMark){p,n,0,actor,1};*a=(GcActor){p,n,1,0,0,1};}
 a->held=1;
}
static void GC_Step(GcState*s,int quality,int paused){
 int i,j,pass;
 if(quality<1||quality>2){if(s->quality)GC_Reset(s);return;}s->quality=quality;
 if(paused)return;s->count=0;
 for(i=0;i<32;i++)if(s->marks[i].live&&++s->marks[i].age>900)s->marks[i].live=0;
 for(i=0;i<16;i++){GcActor*a=s->actors+i;if(!a->live)continue;
 if(a->held){a->age=(a->age+1)%10800;a->fall=0;}else if(++a->fall>24){a->live=0;continue;}a->held=0;}

 for(pass=0;pass<8&&s->count<64;pass++)for(i=0;i<16&&s->count<64;i++){
 GcActor*a=s->actors+i;float h,scale,phase,fade,t,rad;int per,period=108;GcRock*r;
 if(!a->live)continue;per=(quality==1?2:3)+a->tier;if(quality==1)per=(per+1)/2;if(pass>=per)continue;j=pass;
 h=a->height>0xccccccp-27f?a->height:0xa00000p-20f;scale=GC_TierScale(a->tier);
 phase=GC_Float((a->age+j*23+i*7)%period)/GC_Float(period);

 fade=phase<0x851eb8p-26f?phase/0x851eb8p-26f:phase>0xb851ebp-24f?(0x800000p-23f-phase)/0x8f5c28p-25f:0x800000p-23f;
 if(a->age<24)fade*=GC_Float(a->age)/0xc00000p-19f;fade*=0x800000p-23f-GC_Float(a->fall)/0xc00000p-19f;
 t=GC_Float(i)*0xe28f5cp-23f+GC_Float(j)*0x9998fep-22f;
 rad=h*scale*(0xc28f5cp-25f+0xc08312p-28f*GC_Float(j));r=s->rocks+s->count++;
 r->p=(GcVec){a->p.x+Port_cosf(t)*rad,a->p.y-h*(0xa3d70ap-29f+scale*phase*(0xf33333p-24f+0xb851ebp-27f*GC_Float(j))),a->p.z+Port_sinf(t)*rad};
 r->size=h*scale*(0xdd2f1ap-29f+0x83126ep-31f*GC_Float(j));r->shade=0xa66666p-24f+0x8f5c28p-28f*GC_Float(j);r->alpha=fade;r->seed=i*37+j*19;r->surface=a->surface;
 }

}
# 3 "port/include/mod_ground_charge.inc" 2
# 1 "port/include/mod_charge_atmosphere.h" 1






static int GCA_StageAllowed(int stage){if(stage>=0 && stage==PortStages_GrandTournamentIsland())return 1;if((stage==39 || PortStages_ImportedArena(stage)==3) && Port_GroundStageMaterial(stage)==1)return 1;switch(stage){case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 9:case 10:case 11:case 12:case 13:case 14:case 15:case 17:case 19:case 20:case 21:case 22:case 23:case 24:case 25:case 26:case 27:case 28:case 29:case 30:case 31:case 32:case 34:case 40:case 42:case 43:return 1;default:return 0;}}


extern long long Port_CharaPowerValue(int,int);
static float GcaLogPower(long long power){
 int decades=0;volatile int mantissa;
 while(power>10000000LL){power/=10;decades++;}
 mantissa=(int)power;
 return (float)decades+Port_logf((float)mantissa)*.4342944819f;
}
static int GCA_Power(long long power){
 long long threshold=Port_CharaPowerValue(6,0);
 int level;
 if(threshold<=0||power<threshold)return 0;
 if(power<5000000000000LL){
  float floor=GcaLogPower(threshold),span=12.698970f-floor;
  level=span>0.f?(int)(175.f+50.f*(GcaLogPower(power)-floor)/span):175;
  return level<175?175:level>224?224:level;
 }
 if(power<10000000000000LL)return 225+(int)((power-5000000000000LL)/200000000000LL);
 level=(int)(250.f+125.f*(GcaLogPower(power)-13.f));
 return level<250?250:level>1000?1000:level;
}
typedef struct {int tier,age,ttl,charging,max,strength;} GcaActor;
typedef struct {GcaActor actors[16];int level;} GcaState;
static void GCA_Reset(GcaState*s){unsigned i;unsigned char*p=(unsigned char*)s;for(i=0;i<sizeof(*s);i++)p[i]=0;}
static void GCA_Touch(GcaState*s,int actor,long long power,int charging,int max,int eligible){
 GcaActor*a;if(actor<0||actor>=16)return;a=s->actors+actor;
 if(!eligible||(!charging&&!max)){*a=(GcaActor){0};return;}
 if(!a->ttl)a->age=0;a->tier=GC_PowerTier(power);a->strength=GCA_Power(power);a->ttl=2;a->charging=charging;a->max=max;
 if(max&&a->age<19)a->age=19;
}
static void GCA_Step(GcaState*s,int quality,int paused){int i,target=0;if(quality<1||quality>2){GCA_Reset(s);return;}if(paused)return;
 for(i=0;i<16;i++){GcaActor*a=s->actors+i;if(a->ttl>0){a->ttl--;if(a->age<10800)a->age++;}else *a=(GcaActor){0};
 if(a->ttl>0&&a->age>18&&(a->charging||a->max)&&a->strength>target)target=a->strength;}

 if(target>s->level){s->level+=167;if(s->level>target)s->level=target;}
 else if(target<s->level){s->level-=167;if(s->level<target)s->level=target;}
}
static int GCA_Active(const GcaState*s){return s->level>0;}
static int GCA_Storm(const GcaState*s){int i,n=0;for(i=0;i<16;i++)if(s->actors[i].ttl>0&&s->actors[i].max&&s->actors[i].strength>n)n=s->actors[i].strength;return n<s->level?n:s->level;}
# 4 "port/include/mod_ground_charge.inc" 2
static GcaState sChargeAtmosphere;
# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 26 "port/include/mod_terrain_dynamic.h"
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
# 6 "port/include/mod_ground_charge.inc" 2
# 1 "port/include/mod_terrain_power.h" 1




static int TP_Milli(long long power){volatile int mantissa;int decades=0;float f;if(power<=0)return 1000;while(power>10000000LL){power/=10;decades++;}mantissa=(int)power;f=0xccccccp-26f*((float)decades+Port_logf((float)mantissa)*0xde5bd8p-25f);if(f<0xccccccp-25f)f=0xccccccp-25f;if(f>0x800000p-21f)f=0x800000p-21f;return (int)(f*0xfa0000p-14f+0x800000p-24f);}


static float TP_ChargeRadius(long long power,long long ssj3){
 long long ratio;int decades=0;volatile int mantissa;float levels,r;
 if(ssj3<=0||power<ssj3)return 0;
 ratio=power/ssj3;while(ratio>10000000LL){ratio/=10;decades++;}
 mantissa=(int)ratio;levels=(float)decades+Port_logf((float)mantissa)*0xde5bd8p-25f;
 r=0xa00000p-19f+0xc80000p-19f*levels;if(r>0xf00000p-16f)r=0xf00000p-16f;return r;
}
# 7 "port/include/mod_ground_charge.inc" 2
# 1 "port/include/mod_terrain_charge.h" 1






static int TQ_Fit(const TdState*t,TdEvent*e){int i;float room=e->r,original=e->r;
 for(i=0;i<t->count;i++){const TdScar*s=t->scars+i;float d;if(Port_fabsf(s->ay-e->ay)>=140)continue;d=Port_sqrtf(td_dist2(s,e->ax,e->az))-s->r;if(d<=0)return 2;if(d-2<room)room=d-2;}
 if(room<3)return 0;e->r=room;e->depth*=room/original;return 1;
}
# 8 "port/include/mod_ground_charge.inc" 2
static TdEvent sTerrainChargePlan[16];
static int sTerrainCharged[16];static long long sTerrainChargePower[16];
static GcState sGroundCharge;

typedef struct {u64 tex0;void*image;int reserved;} GcTex;
static GcTex sGcCapTex[2];static u64 sGcCapTex0[2];static int sGcCapKind;static GcVec sGcCapCenter,sGcCapU,sGcCapV;static float sGcCapRadius;
static GcVec sGcKiCenter;static float sGcKiRadius;
static u64 sGcNimbusTex0;static GcVec sGcNimbusCenter;static float sGcNimbusRadius;
static GcTex sGcTex[3];static u64 sGcTex0[3];static int sGcMaterialKind=1;static GcVec sGcOrigin;static float sGcRadius=0x800000p-23f;
static GcVec sGcLight={0x999999p-25f,0x800000p-23f,0xccccccp-25f},sGcLightRgb={1,1,1};static float sGcTint=0x800000p-23f;
extern void*Port_GroundStageTexture(int,int);extern void Port_GroundMaterialReset(void);extern int Port_GroundStageMaterial(int);
extern u64 EftVram_AddTex(void*,int,int);
extern void EftVram_GetCursor(int*,int*);
extern void BtlStage_GetLightVecB(void*);
extern float EftStage_GetTintScale(void);extern u8*BtlStage_GetLightColors(void);
extern int Battle_GetStage(void);
extern void Port_EftGroundTriangle(s32*,s32*,s32*,EftVec*,EftVec*,EftVec*,EftVec*,EftVec*,EftVec*,s32,u64,int);

extern void Port_GroundTrace(const char*,int,int,int,int);
void Port_GroundChargePrepare(void){int k,j,before,after,c,live=0;EftVec light;float len;static int trace;
 {extern void*Port_StoryStumpTexture(int);for(k=0;k<2;k++){void*entry=Port_StoryStumpTexture(k);sGcCapTex0[k]=0;if(entry){sGcCapTex[k].image=entry;sGcCapTex[k].tex0=*(u64*)((u8*)entry+0x30);sGcCapTex0[k]=EftVram_AddTex(sGcCapTex+k,1,0);}}}
 sGcTex0[0]=sGcTex0[1]=sGcTex0[2]=0;if(!sGroundCharge.quality)return;for(k=0;k<32;k++)live|=sGroundCharge.marks[k].live;if(!sGroundCharge.count&&!live)return;
 BtlStage_GetLightVecB(&light);len=Port_sqrtf(light.x*light.x+light.y*light.y+light.z*light.z);
 if(((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (len), double), __fpclassify(len), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (len), float), __fpclassifyf(len), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (len), long double), __fpclassifyl(len), (__builtin_trap(),0)))) & 0x0100) == 0)&&len>0x83126ep-33f)sGcLight=(GcVec){light.x/len,light.y/len,light.z/len};
 {u8*colors=BtlStage_GetLightColors();sGcLightRgb=(GcVec){1,1,1};if(colors){sGcLightRgb=(GcVec){0xa66666p-24f+GC_Float(colors[8])/0xc00000p-15f,0xa66666p-24f+GC_Float(colors[9])/0xc00000p-15f,0xa66666p-24f+GC_Float(colors[10])/0xc00000p-15f};}}
 sGcTint=EftStage_GetTintScale();if(!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (sGcTint), double), __fpclassify(sGcTint), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (sGcTint), float), __fpclassifyf(sGcTint), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (sGcTint), long double), __fpclassifyl(sGcTint), (__builtin_trap(),0)))) & 0x0100) == 0)||sGcTint<0xccccccp-27f||sGcTint>0x800000p-23f)sGcTint=0x800000p-23f;
 for(k=0;k<3;k++){void*entry=Port_GroundStageTexture(Battle_GetStage(),k);if(!entry)continue;
 sGcTex[k].image=entry;for(j=0;j<k;j++)if(sGcTex[j].image==entry&&sGcTex0[j])break;if(j<k){sGcTex0[k]=sGcTex0[j];continue;}
 sGcTex[k].tex0=*(u64*)((u8*)entry+0x30);
 EftVram_GetCursor(&before,&c);sGcTex0[k]=EftVram_AddTex(&sGcTex[k],1,0);EftVram_GetCursor(&after,&c);
 if(after<=before)sGcTex0[k]=0;
 if(trace<4){Port_GroundTrace("texture(kind,cursorBefore,after,TEX0low)",k,before,after,(int)sGcTex0[k]);trace++;}
 }
}

extern int Port_Setting(const char*,int),Port_NetActive(void);
extern int BattleReplay_IsActive(void);
extern void Port_GroundTrace(const char*,int,int,int,int);
static int sGcTickTrace,sGcDrawTrace,sGcTriangles,sGcClipped;
extern void Vu0Cur_Push(void),Vu0Cur_Pop(void),Vu0Cur_LoadMtx(void*);
extern void Port_EftSolidTriangle(s32*,s32*,s32*,EftVec*,EftVec*,EftVec*,EftVec*,EftVec*,EftVec*,s32);
void Port_GroundChargeReset(void){GCA_Reset(&sChargeAtmosphere);Port_TerrainReset();memset(sTerrainCharged,0,sizeof(sTerrainCharged));memset(sTerrainChargePlan,0,sizeof(sTerrainChargePlan));memset(sTerrainChargePower,0,sizeof(sTerrainChargePower));GC_Reset(&sGroundCharge);Port_GroundMaterialReset();sGcTex0[0]=sGcTex0[1]=sGcTex0[2]=0;}
void Port_GroundChargeTick(void){int q=Port_Setting("ground_charge_fx",0),stopped=BtlScene_IsTimeStopped();if(Port_NetActive()||BattleReplay_IsActive())q=0;GC_Step(&sGroundCharge,q,stopped);GCA_Step(&sChargeAtmosphere,q,stopped);
 Port_TerrainConfigure(Battle_GetStage(),q>0&&Port_GroundStageMaterial(Battle_GetStage())>=0);
 Port_TerrainSetMaterial(Battle_GetStage(),Port_GroundStageMaterial(Battle_GetStage()));
 if(!stopped){int i;for(i=0;i<16;i++){GcActor*a=sGroundCharge.actors+i;if(!a->live||a->fall){sTerrainCharged[i]=0;continue;}

 {extern long long Port_CharaPowerValue(int,int);float chargeRadius=TP_ChargeRadius(sTerrainChargePower[i],Port_CharaPowerValue(6,0));
 if(chargeRadius>0){int target=a->age<8?0:1+(a->age-8)/16;if(target>12)target=12;
 if(sTerrainCharged[i]<target){TdEvent e;int result;
 if(!sTerrainCharged[i]){memset(&e,0,sizeof(e));e.owner=i;e.fx=a->tier>=5?12:a->tier>=4?6:1;e.ax=e.bx=a->p.x;e.ay=a->p.y;e.az=e.bz=a->p.z;e.r=chargeRadius;e.depth=e.r*0xf5c28fp-27f;e.sx=-a->n.x/a->n.y;e.sz=-a->n.z/a->n.y;sTerrainChargePlan[i]=e;}
 e=sTerrainChargePlan[i];result=Port_TerrainCharge(&e,target);
 sTerrainCharged[i]=result?target:12;}}}}}



 if(q>0&&sGcTickTrace++<3)Port_GroundTrace("tick(quality,paused,count,marks)",q,stopped,sGroundCharge.count,sGroundCharge.next);
}

static int gc_surface(int stage){return Port_GroundStageMaterial(stage);}

void Port_GroundChargeTouch(int actor,void*ground,void*normal,int eligible,float height,int stage,long long power){
 extern int BulmaGuest(int);if(BulmaGuest(actor))return;
EftVec*p=ground,*n=normal;int before=sGroundCharge.next,surface=gc_surface(stage),tier=GC_PowerTier(power);if(!p||!n)return;
 height=GC_EffectHeight(height,tier);
 GC_Touch(&sGroundCharge,actor,(GcVec){p->x,p->y,p->z},(GcVec){n->x,n->y,n->z},eligible&&surface>=0);
 if(actor>=0&&actor<16&&eligible&&surface>=0){sTerrainChargePower[actor]=power;sGroundCharge.actors[actor].height=height;sGroundCharge.actors[actor].surface=surface;sGroundCharge.actors[actor].tier=tier;}
 if(before!=sGroundCharge.next){if(actor>=0&&actor<16)sTerrainCharged[actor]=0;int at=(sGroundCharge.next+32 -1)%32;sGroundCharge.marks[at].height=height;sGroundCharge.marks[at].surface=surface;sGroundCharge.marks[at].tier=tier;{extern long long Port_CharaPowerValue(int,int);if(TP_ChargeRadius(power,Port_CharaPowerValue(6,0))<=0)sGroundCharge.marks[at].live=0;}Port_GroundTrace("stamp(actor,material,heightx100,mark)",actor,surface,(int)(height*100),sGroundCharge.next);}
}


typedef struct {EftVec pos,uv,col;} GcClipVert;
static void gc_color_triangle(GcVec a,GcVec b,GcVec c,GcVec rgb,float light,float alpha){
 GcClipVert v[16];EftGfxScr scr[9];EftVec stq[9],*plane;int count=3,i;
 GcVec points[3]={a,b,c};u64 tex=0;float nx,ny,nz,len,shade;int crust;
 nx=(b.y-a.y)*(c.z-a.z)-(b.z-a.z)*(c.y-a.y);ny=(b.z-a.z)*(c.x-a.x)-(b.x-a.x)*(c.z-a.z);nz=(b.x-a.x)*(c.y-a.y)-(b.y-a.y)*(c.x-a.x);
 len=Port_sqrtf(nx*nx+ny*ny+nz*nz);shade=len>0xa7c5acp-40f?-(nx*sGcLight.x+ny*sGcLight.y+nz*sGcLight.z)/len:0;if(shade<0)shade=0;
 if(sGcMaterialKind!=-3&&sGcMaterialKind!=-4&&sGcMaterialKind!=-5&&sGcMaterialKind!=-6)light*=sGcTint*(0xf5c28fp-25f+0x851eb8p-24f*shade);
 crust=!(rgb.x==94&&rgb.y==67&&rgb.z==42)&&!(rgb.x==129&&rgb.y==99&&rgb.z==62);
 tex=sGcMaterialKind==-4?sGcNimbusTex0:sGcMaterialKind==-2?sGcCapTex0[sGcCapKind]:sGcMaterialKind>=0&&sGcMaterialKind<3?sGcTex0[sGcMaterialKind]:0;if(tex&&sGcMaterialKind!=-4){rgb=(GcVec){128,128,128};light=sGcTint*(0xd1eb85p-24f+0xb851ebp-26f*shade);}else if(!tex&&sGcMaterialKind!=-3&&sGcMaterialKind!=-4&&sGcMaterialKind!=-5&&sGcMaterialKind!=-6){rgb.x*=sGcLightRgb.x;rgb.y*=sGcLightRgb.y;rgb.z*=sGcLightRgb.z;}
 memset(v,0,sizeof(v));
 for(i=0;i<3;i++){v[i].pos=(EftVec){points[i].x,points[i].y,points[i].z,1};v[i].col=(EftVec){rgb.x*light,rgb.y*light,rgb.z*light,128*alpha};if(sGcMaterialKind==-6){float dx=points[i].x-sGcKiCenter.x,dy=points[i].y-sGcKiCenter.y,dz=points[i].z-sGcKiCenter.z,fade=1-Port_sqrtf(dx*dx+dy*dy+dz*dz)/sGcKiRadius;if(fade<0)fade=0;v[i].col.w*=0xb851ebp-26f*fade;}
 if(sGcMaterialKind==-4||sGcMaterialKind==-5){float dx=(points[i].x-sGcNimbusCenter.x)/sGcNimbusRadius,dy=(points[i].y-sGcNimbusCenter.y)/(sGcNimbusRadius*0xc28f5cp-25f),dz=(points[i].z-sGcNimbusCenter.z)/sGcNimbusRadius,shade=dy<(-0x800000p-25f)?0x800000p-23f:dy<0xe66666p-25f?0xd1eb85p-24f:0x9eb851p-24f;
 v[i].col.x*=shade;v[i].col.y*=shade;v[i].col.z*=shade;
 v[i].uv=(EftVec){0x800000p-24f+dx*0x800000p-24f,0x800000p-24f+dz*0x800000p-24f,1,0};
 if(sGcMaterialKind==-4){v[i].pos.x=sGcNimbusCenter.x+(points[i].x-sGcNimbusCenter.x)*0x808312p-23f;v[i].pos.y=sGcNimbusCenter.y+(points[i].y-sGcNimbusCenter.y)*0x808312p-23f;v[i].pos.z=sGcNimbusCenter.z+(points[i].z-sGcNimbusCenter.z)*0x808312p-23f;}
 }
 else if(sGcMaterialKind==-2){GcVec delta={points[i].x-sGcCapCenter.x,points[i].y-sGcCapCenter.y,points[i].z-sGcCapCenter.z};v[i].uv=(EftVec){0x800000p-24f+(delta.x*sGcCapU.x+delta.y*sGcCapU.y+delta.z*sGcCapU.z)/(2*sGcCapRadius),0x800000p-24f+(delta.x*sGcCapV.x+delta.y*sGcCapV.y+delta.z*sGcCapV.z)/(2*sGcCapRadius),1,0};}
 else if(sGcMaterialKind==2)v[i].uv=(EftVec){0x800000p-24f+(points[i].x-sGcOrigin.x)*0x800000p-25f/sGcRadius,0x800000p-24f+(points[i].z-sGcOrigin.z)*0x800000p-25f/sGcRadius,1,0};
 else if(Port_fabsf(ny)>=Port_fabsf(nx)&&Port_fabsf(ny)>=Port_fabsf(nz))v[i].uv=(EftVec){points[i].x*0xb851ebp-26f,points[i].z*0xb851ebp-26f,1,0};
 else if(Port_fabsf(nx)>Port_fabsf(nz))v[i].uv=(EftVec){points[i].z*0xb851ebp-26f,points[i].y*0xb851ebp-26f,1,0};
 else v[i].uv=(EftVec){points[i].x*0xb851ebp-26f,points[i].y*0xb851ebp-26f,1,0};}
 plane=EftGfx_GetClipPlanes();for(i=0;i<5&&count;i++)count=ClipPoly_ClipPlane((EftGfxVert*)v,plane++,count);
 if(count<3){sGcClipped++;return;}ClipPoly_ProjectCur((void*)scr,stq,(EftGfxVert*)v,count);
 for(i=2;i<count;i++){int z=(int)(((long long)scr[0].z+scr[i-1].z+scr[i].z)/3)>>8;


 if(sGcMaterialKind==-5){long long area=((long long)scr[i-1].x-scr[0].x)*(scr[i].y-scr[0].y)-((long long)scr[i-1].y-scr[0].y)*(scr[i].x-scr[0].x);if(area<=0)continue;}
 sGcTriangles++;Port_EftGroundTriangle((void*)scr,(void*)(scr+i-1),(void*)(scr+i),&v[0].col,&v[i-1].col,&v[i].col,stq,stq+i-1,stq+i,z,tex,sGcMaterialKind==-5&&alpha>=0xffbe76p-24f);}
}
static void gc_triangle(GcVec a,GcVec b,GcVec c,float light,float alpha){gc_color_triangle(a,b,c,(GcVec){95,77,56},light,alpha);}



# 1 "port/include/mod_ground_mesh.h" 1
# 10 "port/include/mod_ground_mesh.h"
static float GC_Noise(int seed,int k){unsigned x=(unsigned)seed*747796405u+(unsigned)k*2891336453u+277803737u;x^=x>>16;x*=2246822519u;x^=x>>13;return GC_Float((int)(x&1023u))/0xffc000p-14f;}
static void GC_Colors(int material,GcVec*top,GcVec*dirt){*dirt=(GcVec){94,67,42};switch(material){case 1:*top=(GcVec){64,96,38};break;case 2:*top=(GcVec){120,116,106};break;case 3:*top=(GcVec){162,132,81};*dirt=(GcVec){129,99,62};break;case 4:*top=(GcVec){210,221,232};*dirt=(GcVec){160,184,209};break;case 8:*top=(GcVec){181,112,105};*dirt=(GcVec){119,64,73};break;case 6:*top=(GcVec){104,62,56};*dirt=(GcVec){83,51,45};break;case 7:*top=(GcVec){69,117,135};*dirt=(GcVec){126,108,84};break;default:*top=(GcVec){111,84,54};}}
static void GC_RockMesh(const GcRock*r,int quality){int i,n=quality==1?4:5;GcVec top,dirt,upper[5],lower[5],ct=r->p,cb=r->p;float size=r->size,phase=GC_Noise(r->seed,1)*0xc90fdap-21f;
 GC_Colors(r->surface,&top,&dirt);ct.x+=size*0xf5c28fp-27f;ct.y-=size*0xccccccp-25f;cb.x-=size*0xa3d70ap-26f;cb.y+=size*0xa3d70ap-24f;cb.z+=size*0xccccccp-27f;
 for(i=0;i<n;i++){float a=phase+GC_Float(i)*0xc90fdap-21f/GC_Float(n),rad=size*(0xbae147p-24f+0xdc28f5p-25f*GC_Noise(r->seed,3+i));
  upper[i]=(GcVec){r->p.x+Port_cosf(a)*rad,r->p.y-size*(0x8f5c28p-26f+0xa3d70ap-26f*GC_Noise(r->seed,13+i)),r->p.z+Port_sinf(a)*rad};
  lower[i]=(GcVec){r->p.x+Port_cosf(a+0xae147ap-26f)*rad*0xb33333p-24f,r->p.y+size*(0xa3d70ap-25f+0x800000p-25f*GC_Noise(r->seed,23+i)),r->p.z+Port_sinf(a+0xae147ap-26f)*rad*0xb33333p-24f};
 }
 for(i=0;i<n;i++){int j=(i+1)%n;float shade=0xae147ap-24f+0x8f5c28p-25f*GC_Noise(r->seed,33+i);
  (sGcMaterialKind=(1));gc_color_triangle(ct,upper[i],upper[j],top,0xe147aep-24f+0xa3d70ap-27f*GC_Noise(r->seed,43+i),r->alpha);
  (sGcMaterialKind=(0));gc_color_triangle(upper[i],lower[i],upper[j],dirt,shade,r->alpha);
  gc_color_triangle(upper[j],lower[i],lower[j],dirt,shade*0xe66666p-24f,r->alpha);
  gc_color_triangle(cb,lower[j],lower[i],dirt,0x851eb8p-24f,r->alpha);
 }
}
static GcVec GC_FloorPoint(const GcMark*m,float x,float z,float lift){GcVec p={m->p.x+x,m->p.y-lift,m->p.z+z};p.y-=(m->n.x*x+m->n.z*z)/m->n.y;return p;}

static void GC_Fracture(const GcMark*m,float ax,float az,float bx,float bz,float width,float alpha){
 float dx=bx-ax,dz=bz-az,len=Port_sqrtf(dx*dx+dz*dz),h=m->height>0xccccccp-27f?m->height:0xa00000p-20f;GcVec top,dirt,dark;
 GcVec a,b,c,d,al,bl,cl,dl;if(len<0x83126ep-33f)return;GC_Colors(m->surface,&top,&dirt);
 dark=m->surface==4?(GcVec){104,139,173}:m->surface==8?(GcVec){66,28,43}:(GcVec){51,43,32};dx=dx/len*width;dz=dz/len*width;
 a=GC_FloorPoint(m,ax-dz,az+dx,h*0xa3d70ap-29f);b=GC_FloorPoint(m,ax+dz,az-dx,h*0xa3d70ap-29f);
 c=GC_FloorPoint(m,bx-dz*0x8cccccp-24f,bz+dx*0x8cccccp-24f,h*0xa3d70ap-29f);d=GC_FloorPoint(m,bx+dz*0x8cccccp-24f,bz-dx*0x8cccccp-24f,h*0xa3d70ap-29f);
 al=GC_FloorPoint(m,ax-dz*0x999999p-22f,az+dx*0x999999p-22f,h*0xb020c4p-28f);bl=GC_FloorPoint(m,ax+dz*0x999999p-22f,az-dx*0x999999p-22f,h*0x9fbe76p-28f);
 cl=GC_FloorPoint(m,bx-dz*0xc00000p-23f,bz+dx*0xc00000p-23f,h*0x8f5c28p-28f);dl=GC_FloorPoint(m,bx+dz*0xc00000p-23f,bz-dx*0xc00000p-23f,h*0x83126ep-28f);
 (sGcMaterialKind=(3));gc_color_triangle(a,b,c,dark,0x800000p-23f,alpha*0xb851ebp-24f);gc_color_triangle(c,b,d,dark,0x800000p-23f,alpha*0xb851ebp-24f);
 (sGcMaterialKind=(2));gc_color_triangle(al,a,cl,dirt,0x800000p-23f,alpha);gc_color_triangle(cl,a,c,dirt,0x800000p-23f,alpha);
 gc_color_triangle(b,bl,d,dirt,0x800000p-23f,alpha);gc_color_triangle(d,bl,dl,dirt,0x800000p-23f,alpha);
}
static float GC_RimRadius(int seed,int i,int n,float radius){int a=(i+n-1)%n,b=i%n,c=(i+1)%n;return radius*(0xdc28f5p-24f+0xf5c28fp-26f*(GC_Noise(seed,a)+0x800000p-22f*GC_Noise(seed,b)+GC_Noise(seed,c))*0x800000p-25f);}
static void GC_MarkMesh(const GcMark*m,int quality){
 int i,n=quality==1?12:20,branches=quality==1?3:5;float h=m->height>0xccccccp-27f?m->height:0xa00000p-20f,scale=GC_TierScale(m->tier),radius=h*0x91eb85p-24f*scale;
 float fade=m->age<600?0x800000p-23f:GC_Float(900-m->age)/0x960000p-15f,forming=m->age<32?GC_Float(m->age)/0x800000p-18f:0x800000p-23f;
 GcVec surface,dirt,center;int seed=m->owner*17;if(!m->tier)return;GC_Colors(m->surface,&surface,&dirt);(sGcOrigin=(m->p),sGcRadius=(radius));
 center=GC_FloorPoint(m,0,0,h*0x9374bcp-29f);
 for(i=0;i<n;i++){
 int j=(i+1)%n;float a=GC_Float(i)*0xc90fdap-21f/GC_Float(n),b=GC_Float(j)*0xc90fdap-21f/GC_Float(n);
 float ra=GC_RimRadius(seed,i,n,radius),rb=GC_RimRadius(seed,j,n,radius);
 float la=h*scale*(0xb43958p-28f+0x9ba5e3p-28f*GC_Noise(seed,i+20))*forming,lb=h*scale*(0xb43958p-28f+0x9ba5e3p-28f*GC_Noise(seed,j+20))*forming;
 GcVec ia=GC_FloorPoint(m,Port_cosf(a)*ra*0xb0a3d7p-24f,Port_sinf(a)*ra*0xb0a3d7p-24f,h*0x9374bcp-29f),ib=GC_FloorPoint(m,Port_cosf(b)*rb*0xb0a3d7p-24f,Port_sinf(b)*rb*0xb0a3d7p-24f,h*0x9374bcp-29f);
 GcVec oa=GC_FloorPoint(m,Port_cosf(a)*ra,Port_sinf(a)*ra,la+h*0x9374bcp-29f),ob=GC_FloorPoint(m,Port_cosf(b)*rb,Port_sinf(b)*rb,lb+h*0x9374bcp-29f);
 GcVec fa=GC_FloorPoint(m,Port_cosf(a)*ra*0x947ae1p-23f,Port_sinf(a)*ra*0x947ae1p-23f,h*0x83126ep-30f),fb=GC_FloorPoint(m,Port_cosf(b)*rb*0x947ae1p-23f,Port_sinf(b)*rb*0x947ae1p-23f,h*0x83126ep-30f);

 (sGcMaterialKind=(2));gc_color_triangle(center,ia,ib,dirt,0x800000p-23f,fade*forming);
 (sGcMaterialKind=(0));gc_color_triangle(ia,oa,ib,dirt,0x800000p-23f,fade);gc_color_triangle(ib,oa,ob,dirt,0x800000p-23f,fade);
 (sGcMaterialKind=(1));gc_color_triangle(oa,fa,ob,surface,0x800000p-23f,fade);gc_color_triangle(ob,fa,fb,surface,0x800000p-23f,fade);
 }
 for(i=0;i<branches;i++){
 float a=GC_Float(i)*0xc90fdap-21f/GC_Float(branches)+GC_Noise(seed,i+50)*0x8cccccp-24f;
 float root=0x8f5c28p-27f+0xa3d70ap-27f*GC_Noise(seed,i+70);float px=Port_cosf(a)*radius*root,pz=Port_sinf(a)*radius*root;int k,steps=quality==1?2:3;
 for(k=1;k<=steps;k++){float bend=a+(GC_Noise(seed,i*9+k+80)-0x800000p-24f)*0xccccccp-25f,r=radius*(0xf5c28fp-27f+0xc28f5cp-26f*GC_Float(k));
 float x=Port_cosf(bend)*r,z=Port_sinf(bend)*r;GC_Fracture(m,px,pz,x,z,h*scale*0x9374bcp-30f,fade*forming);
 if(k==steps-1&&i%2==0){float fork=bend+0xb33333p-25f+0x999999p-25f*GC_Noise(seed,i+100);GC_Fracture(m,px,pz,Port_cosf(fork)*r,Port_sinf(fork)*r,h*scale*0xa3d70ap-31f,fade*forming);}
 px=x;pz=z;}
 }
}
# 111 "port/include/mod_ground_charge.inc" 2
void Port_GroundChargeAtmosphereTouch(int actor,long long power,int charging,int max,int eligible){
 extern int BulmaGuest(int);if(BulmaGuest(actor))return;

 static int seen[16];GCA_Touch(&sChargeAtmosphere,actor,power,charging,max,eligible&&GCA_StageAllowed(Battle_GetStage()));
 if(actor>=0&&actor<16&&(charging||max)&&seen[actor]++<3)Port_GroundTrace("atmosphere(actor,strength,eligible,chargingMax)",actor,GCA_Power(power),eligible,charging+2*max);
}
int Port_GroundChargeSkyActive(void){if(!sGroundCharge.quality||!GCA_StageAllowed(Battle_GetStage())||Port_NetActive()||BattleReplay_IsActive())return 0;return GCA_Active(&sChargeAtmosphere);}

static void gc_story_tail_cap(void){extern int Port_StoryStumpInfo(int,float*);float q[7],len;GcVec c,u,v,n;int i,kind,old=sGcMaterialKind;
 for(kind=0;kind<2;kind++){
 if(!Port_StoryStumpInfo(kind,q))continue;c=(GcVec){q[0],q[1],q[2]};n=(GcVec){q[4],q[5],q[6]};
 u=(GcVec){n.z,0,-n.x};len=Port_sqrtf(u.x*u.x+u.z*u.z);if(len<0xa3d70ap-30f){u=(GcVec){1,0,0};len=1;}u.x/=len;u.z/=len;
 v=(GcVec){n.y*u.z-n.z*u.y,n.z*u.x-n.x*u.z,n.x*u.y-n.y*u.x};sGcMaterialKind=-2;sGcCapKind=kind;sGcCapCenter=c;sGcCapU=u;sGcCapV=v;sGcCapRadius=q[3];
 if(kind==0){extern int Port_StoryTailCapPoint(int,float*);float center[3];

 sGcMaterialKind=-1;
 for(i=0;i<12;i++){float aa[3],bb[3],cc[3],dd[3];GcVec a,b,c,d,color={39,18,13};int j=(i+1)%12;
 if(!Port_StoryTailCapPoint(i,aa)||!Port_StoryTailCapPoint(j,bb)||!Port_StoryTailCapPoint(13+j,cc)||!Port_StoryTailCapPoint(13+i,dd))break;
 a=(GcVec){aa[0],aa[1],aa[2]};b=(GcVec){bb[0],bb[1],bb[2]};c=(GcVec){cc[0],cc[1],cc[2]};d=(GcVec){dd[0],dd[1],dd[2]};
 gc_color_triangle(a,b,c,color,1,1);gc_color_triangle(a,c,d,color,1,1);gc_color_triangle(a,c,b,color,1,1);gc_color_triangle(a,d,c,color,1,1);}
 sGcMaterialKind=-2;if(!Port_StoryTailCapPoint(12,center))continue;c=(GcVec){center[0],center[1],center[2]};sGcCapCenter=c;for(i=0;i<12;i++){float a[3],b[3];GcVec p,r,color={83,18,19};if(!Port_StoryTailCapPoint(i,a)||!Port_StoryTailCapPoint((i+1)%12,b))break;p=(GcVec){a[0],a[1],a[2]};r=(GcVec){b[0],b[1],b[2]};gc_color_triangle(c,p,r,color,1,1);gc_color_triangle(c,r,p,color,1,1);}continue;}
 if(kind==1){extern int Port_StoryArmCapPoint(int,float*);for(i=0;i<10;i++){float a[3],b[3];GcVec p,r,color={29,48,12};if(!Port_StoryArmCapPoint(i,a)||!Port_StoryArmCapPoint((i+1)%10,b))break;p=(GcVec){a[0],a[1],a[2]};r=(GcVec){b[0],b[1],b[2]};gc_color_triangle(c,p,r,color,1,1);gc_color_triangle(c,r,p,color,1,1);}continue;}
 for(i=0;i<16;i++){float a=i*0xc90fdap-25f,b=(i+1)*0xc90fdap-25f;GcVec p={c.x+q[3]*(u.x*Port_cosf(a)+v.x*Port_sinf(a)),c.y+q[3]*(u.y*Port_cosf(a)+v.y*Port_sinf(a)),c.z+q[3]*(u.z*Port_cosf(a)+v.z*Port_sinf(a))};
 GcVec r={c.x+q[3]*(u.x*Port_cosf(b)+v.x*Port_sinf(b)),c.y+q[3]*(u.y*Port_cosf(b)+v.y*Port_sinf(b)),c.z+q[3]*(u.z*Port_cosf(b)+v.z*Port_sinf(b))};GcVec color=kind?(GcVec){29,48,12}:(GcVec){83,18,19};
 gc_color_triangle(c,p,r,color,1,1);gc_color_triangle(c,r,p,color,1,1);}
 }sGcMaterialKind=old;
}

static void gc_cloud_lobe(GcVec center,float radius,float yaw,float alpha,int lat,int lon){
 int row,j,k;float cy=Port_cosf(yaw),sy=Port_sinf(yaw);sGcNimbusCenter=center;sGcNimbusRadius=radius;
 for(row=0;row<lat;row++)for(j=0;j<lon;j++){GcVec v[4],color={252,205,50};
  for(k=0;k<4;k++){float a=(row+(k>=2))*0xc90fdap-22f/lat,b=(j+(k==1||k==2))*0xc90fdap-21f/lon,x=radius*Port_sinf(a)*Port_cosf(b),y=-radius*0xc28f5cp-25f*Port_cosf(a),z=radius*Port_sinf(a)*Port_sinf(b);v[k]=(GcVec){center.x+cy*x+sy*z,center.y+y,center.z-sy*x+cy*z};}
  gc_color_triangle(v[0],v[1],v[2],color,1,alpha);gc_color_triangle(v[0],v[2],v[3],color,1,alpha);
 }
}
static GcVec gc_cloud_swirl_point(GcVec c,float radius,float yaw,float t,float edge){
 float angle=t*0x880000p-20f,r=0x8f5c28p-28f+0x9c28f5p-24f*t,x,z,y,b;
 angle+=edge*0xccccccp-29f/(r+0xccccccp-27f);x=r*Port_cosf(angle);z=r*Port_sinf(angle);b=Port_sqrtf(1-r*r);

 y=-b*0xd1eb85p-24f+z*0x926e97p-24f;z=b*0x926e97p-24f+z*0xd1eb85p-24f;
 return (GcVec){c.x+radius*0x810624p-23f*(Port_cosf(yaw)*x+Port_sinf(yaw)*z),c.y+radius*0xc28f5cp-25f*0x810624p-23f*y,c.z+radius*0x810624p-23f*(-Port_sinf(yaw)*x+Port_cosf(yaw)*z)};
}
static void gc_story_nimbus(void){
 extern int Port_StoryNimbusInfo(float*),Port_StoryRescueFxAge(void);float q[5];int l,j,old=sGcMaterialKind;GcVec center;
 static const float lobes[7][4]={{0,0,0,1},{(-0xa66666p-24f),0,0,0xa66666p-24f},{0xa66666p-24f,0,0,0xa66666p-24f},{0,(-0x999999p-26f),0x800000p-24f,0xa66666p-24f},{0,(-0xccccccp-27f),(-0x800000p-24f),0xb33333p-24f},{(-0x800000p-24f),(-0xccccccp-27f),(-0xe66666p-25f),0x800000p-24f},{0x800000p-24f,(-0xccccccp-27f),(-0xe66666p-25f),0x800000p-24f}};
 if(!Port_StoryNimbusInfo(q))return;sGcMaterialKind=-5;
 for(l=0;l<7;l++){
  center=(GcVec){q[0]+q[3]*(Port_cosf(q[4])*lobes[l][0]+Port_sinf(q[4])*lobes[l][2]),q[1]+q[3]*lobes[l][1],q[2]+q[3]*(-Port_sinf(q[4])*lobes[l][0]+Port_cosf(q[4])*lobes[l][2])};
  gc_cloud_lobe(center,q[3]*lobes[l][3],q[4],1,8,16);
  if(l<5){sGcMaterialKind=-3;for(j=0;j<28;j++){GcVec a=gc_cloud_swirl_point(center,q[3]*lobes[l][3],0xfb985ep-24f,j/0xe00000p-19f,-1),b=gc_cloud_swirl_point(center,q[3]*lobes[l][3],0xfb985ep-24f,j/0xe00000p-19f,1),c=gc_cloud_swirl_point(center,q[3]*lobes[l][3],0xfb985ep-24f,(j+1)/0xe00000p-19f,1),d=gc_cloud_swirl_point(center,q[3]*lobes[l][3],0xfb985ep-24f,(j+1)/0xe00000p-19f,-1),gold={181,119,19};gc_color_triangle(a,b,c,gold,1,1);gc_color_triangle(a,c,d,gold,1,1);}sGcMaterialKind=-5;}
 }
 for(l=0;l<5;l++){float age=((Port_StoryRescueFxAge()%18)+l*18)/0xb40000p-17f,back=q[3]*(0x8cccccp-23f+age*0xecccccp-22f),size=q[3]*(0xe147aep-26f+0xb33333p-25f*age),alpha=(1-age)*(1-age);center=(GcVec){q[0]-Port_sinf(q[4])*back,q[1]+q[3]*0xf5c28fp-28f*Port_sinf(age*9),q[2]-Port_cosf(q[4])*back};gc_cloud_lobe(center,size*Port_sqrtf(alpha),q[4],1,5,10);}
 sGcMaterialKind=old;
}
static void gc_story_hand_ki(void){
 extern int Port_StoryHandKiInfo(float*);float q[5];int old=sGcMaterialKind,row,j,k;if(!Port_StoryHandKiInfo(q))return;q[3]*=0xa147aep-24f*Port_sqrtf(q[4]);sGcMaterialKind=-3;

 for(row=0;row<8;row++)for(j=0;j<16;j++){GcVec v[4],yellow={255,242,144};for(k=0;k<4;k++){float a=(row+(k>=2))*0xc90fdap-22f/8,b=(j+(k==1||k==2))*0xc90fdap-21f/16;v[k]=(GcVec){q[0]+q[3]*Port_sinf(a)*Port_cosf(b),q[1]-q[3]*Port_cosf(a),q[2]+q[3]*Port_sinf(a)*Port_sinf(b)};}gc_color_triangle(v[0],v[1],v[2],yellow,1,1);gc_color_triangle(v[0],v[2],v[3],yellow,1,1);}
 sGcMaterialKind=old;
}
static void gc_story_kienzan(void){extern int Port_StoryKienzanInfo(float*);float q[4];int i,old=sGcMaterialKind;GcVec center;if(!Port_StoryKienzanInfo(q))return;sGcMaterialKind=-3;center=(GcVec){q[0],q[1],q[2]};
 for(i=0;i<32;i++){float a=i*0xc90fdap-26f,b=(i+1)*0xc90fdap-26f;GcVec p={q[0]+q[3]*Port_cosf(a),q[1],q[2]+q[3]*Port_sinf(a)},r={q[0]+q[3]*Port_cosf(b),q[1],q[2]+q[3]*Port_sinf(b)},color={255,250,165};GcVec u={q[0]+q[3]*0x90a3d7p-23f*Port_cosf(a),q[1],q[2]+q[3]*0x90a3d7p-23f*Port_sinf(a)},v={q[0]+q[3]*0x90a3d7p-23f*Port_cosf(b),q[1],q[2]+q[3]*0x90a3d7p-23f*Port_sinf(b)},gold={255,205,20};
 gc_color_triangle(center,p,r,color,1,1);gc_color_triangle(center,r,p,color,1,1);gc_color_triangle(p,u,v,gold,1,0xccccccp-24f);gc_color_triangle(p,v,r,gold,1,0xccccccp-24f);gc_color_triangle(p,v,u,gold,1,0xccccccp-24f);gc_color_triangle(p,r,v,gold,1,0xccccccp-24f);
 }sGcMaterialKind=old;}
void Port_GroundChargeDraw(void){int i,j,shown=0,maxMarks=sGroundCharge.quality==1?2:4;
 if(!gBtlCamView)return;
 sGcTriangles=sGcClipped=0;Vu0Cur_Push();Vu0Cur_LoadMtx(gBtlCamView+0x140);
 gc_story_kienzan();gc_story_nimbus();gc_story_hand_ki();gc_story_tail_cap();if(!sGroundCharge.quality){Vu0Cur_Pop();return;}
 for(i=0;i<sGroundCharge.count;i++)if(sGroundCharge.rocks[i].alpha>0xa3d70ap-31f)GC_RockMesh(sGroundCharge.rocks+i,sGroundCharge.quality);
 for(j=0;j<32&&shown<maxMarks;j++){i=(sGroundCharge.next+32 -1-j)%32;if(sGroundCharge.marks[i].live&&!Port_TerrainEnabled()&&!Port_TerrainHasScar(&sGroundCharge.marks[i].p)){GC_MarkMesh(sGroundCharge.marks+i,sGroundCharge.quality);shown++;}}
 Vu0Cur_Pop();if(sGroundCharge.count>0&&sGcDrawTrace++<3)Port_GroundTrace("draw(rocks,triangles,clipped,marks)",sGroundCharge.count,sGcTriangles,sGcClipped,shown);
}

int Port_GroundChargeSkyLevel(void){if(!sGroundCharge.quality||!GCA_StageAllowed(Battle_GetStage())||Port_NetActive()||BattleReplay_IsActive())return 0;return sChargeAtmosphere.level;}

int Port_GroundChargeStormLevel(void){if(!sGroundCharge.quality||!GCA_StageAllowed(Battle_GetStage())||Port_NetActive()||BattleReplay_IsActive())return 0;return GCA_Storm(&sChargeAtmosphere);}
# 2010 "/src/src/battle/eft_a.c" 2





void Port_StoryExplosion(int objId,float scale){
 EftImpactArg arg;memset(&arg,0,sizeof(arg));
 BtlCharApi_GetNodePos(objId,3,&arg.pos);arg.pos.w=1;arg.dir.y=-1;arg.objId=objId;
 EftImpact_SpawnBlast(&(arg), scale, 0xa66666p-24f);EftGndDust_SpawnImpact(objId,&arg.pos,scale);
}
