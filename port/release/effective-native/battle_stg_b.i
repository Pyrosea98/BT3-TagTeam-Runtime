# 1 "/src/src/battle/stg_b.c"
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
# 1 "/src/src/battle/stg_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/stg_b.c" 2
# 16 "/src/src/battle/stg_b.c"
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
# 17 "/src/src/battle/stg_b.c" 2
# 1 "include/battle/battle_work.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_work.h" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 6 "include/battle/battle_work.h" 2
# 96 "include/battle/battle_work.h"
typedef struct BattleRes {
               s32 unk0;
               void * __ptr32 __uptr stage;
               void * __ptr32 __uptr unk8;
               void * __ptr32 __uptr bank;
               void * __ptr32 __uptr script;
               void * __ptr32 __uptr transition;
               void * __ptr32 __uptr sndCommon;
               void * __ptr32 __uptr sndStage;
               void * __ptr32 __uptr sndChara[2];
               s32 unk28;
               s32 stageSize;
               s32 unk30;
               s32 bankSize;
               u8 unk38[0x18];
} BattleRes;
# 139 "include/battle/battle_work.h"
typedef struct BtlJob {
               SListNode node;
               s32 (* __ptr32 __uptr step)(struct BtlJob *job);
               s32 state;
               s32 kind;
               s32 side;
               s32 chara;
               s32 animChara;
               s32 unk1C;
               s32 voiceChara;
               s32 costume;
               s32 variant;
               s32 modelOnly;
               s32 initial;
               u8 unk34[0xC];
} BtlJob;


typedef struct BtlJobPool {
                BtlJob jobs[8];
                SList free;
} BtlJobPool;
# 171 "include/battle/battle_work.h"
void Battle_ClearWork(void);
void Battle_ResetWork(void);
void Battle_UpdateWork(void);
s32 Battle_Load(void);
s32 Battle_Unload(void);

BtlJobPool *BtlJob_GetPool(void);
void BtlJob_InitPool(void);
BtlJob *BtlJob_Alloc(void);
s32 BtlJob_Free(BtlJob *job);
s32 BtlJob_GetFreeCount(void);

void BtlLoad_BeginStageSwap(void);
void BtlLoad_EndStageSwap(void);
s32 BtlLoad_StepStageReload(BtlJob *job);
s32 BtlLoad_StepStageChange(BtlJob *job);
s32 BtlLoad_StepObject(BtlJob *job);
s32 BtlLoad_StepChara(BtlJob *job);
s32 BtlLoad_StepInitial(BtlJob *job);
s32 BtlLoad_RequestStageReload(s32 stage);
s32 BtlLoad_RequestStageChange(s32 stage);
void BtlLoad_PollObjectRequest(void);
void BtlLoad_PollCharaRequest(void);
void BtlLoad_Reload(void);
void BtlLoad_PushInitialJob(void);
void BtlLoad_FreeAll(void);

void BattleResult_Clear(void);
void BattleResult_Set(s32 flags, s32 reason);
s32 BattleResult_IsAborted(void);
s32 Battle_IsRematchRequested(void);
s32 BattleResult_HasWinner(void);
s32 BattleResult_IsPlayerWin(void);
s32 BattleResult_IsReasonBit20(void);
s32 BattleResult_GetWinnerSide(void);
s32 BattleResult_IsKo(void);
s32 BattleResult_IsTimeUp(void);
s32 BattleResult_IsReasonBit2(void);
s32 BattleResult_IsReasonBit18(void);
s32 BattleResult_IsReasonBit5or6(void);
s32 BattleResult_IsWinnerEvent59Clear(void);
s32 BattleResult_IsEvent3CSet(s32 side);
void BattleResult_CollectEvents(BattleResult *result);
# 18 "/src/src/battle/stg_b.c" 2
# 1 "include/battle/stg_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_b.h" 2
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
# 6 "include/battle/stg_b.h" 2
# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 7 "include/battle/stg_b.h" 2


typedef struct StgInfo {
               s32 id;
               s32 flags;
               f32 waterY;
               s32 changeKind;
} StgInfo;


typedef struct StgSec58 {
               u8 unk0[0x16];
               u8 unk16;
} StgSec58;


typedef struct StgData {
               u8 unk0[0x10];
               s32 infoCount;
               StgInfo * __ptr32 __uptr info;
               u8 unk18[0xC];
               Vec4 * __ptr32 __uptr lightDir;
               s32 unk28;
               f32 * __ptr32 __uptr place;
               u8 unk30[0x10];
               s32 n40;
               s32 * __ptr32 __uptr sec44;
               s32 n48;
               s32 * __ptr32 __uptr sec4C;
               s32 n50;
               s32 * __ptr32 __uptr sec54;
               s32 n58;
               StgSec58 * __ptr32 __uptr sec5C;
               s32 n60;
               s32 * __ptr32 __uptr sec64;
               u8 unk68[8];
               s32 n70;
               s32 * __ptr32 __uptr flags;
               u8 unk78[0x14];
               u8 * __ptr32 __uptr ambient;
               s32 n90;
               s32 * __ptr32 __uptr sec94;
               s32 n98;
               s32 * __ptr32 __uptr sec9C;
               s32 nA0;
               s32 * __ptr32 __uptr secA4;
} StgData;
# 62 "include/battle/stg_b.h"
typedef struct StgTimer {
               u16 flags;
               u16 unk2;
               s32 unk4;
               f32 time;
               f32 period;
} StgTimer;


typedef struct BtlStageMgr {
               s32 unk0;
               StgData * __ptr32 __uptr data;
               s32 flags;
               s32 unkC;
               u32 timerCount;
               StgTimer * __ptr32 __uptr timers;
} BtlStageMgr;


typedef struct StgFxRes {
               s32 unk0;
               s32 unk4;
               void * __ptr32 __uptr a;
               void * __ptr32 __uptr a2;
               void * __ptr32 __uptr b;
               void * __ptr32 __uptr b2;
               void * __ptr32 __uptr c;
               void * __ptr32 __uptr c2;
} StgFxRes;


typedef struct StgAmb {
               f32 bgmScale;
               s32 unk4;
               f32 seScale;
               s32 timer;
               s32 unk10[2];
               void (* __ptr32 __uptr update)(void);
} StgAmb;


typedef struct ScrXfadeChain {
               u32 ref[4];
               u32 end[4];
} ScrXfadeChain;



typedef struct ScrXfade {
               u64 * __ptr32 __uptr buf[2];
               s32 unk8[2];
               ScrXfadeChain chain[2];
               s32 alpha;
               s32 request;
               Ramp ramp;
} ScrXfade;


typedef struct ScrWarpObj {
                s32 flags;
                s32 view;
                f32 life;
                f32 radius;
                f32 speed;
                f32 speedAcc;
                f32 width;
                f32 widthVel;
                f32 alpha;
                f32 alphaVel;
                s32 unk28[2];
                Vec4 pos;
                Vec4 screen;
                f32 cx;
                f32 cy;
                s32 unk58[2];
                f32 jitter[20];
                f32 xy[20][3][2];
                f32 uv[20][3][2];
} ScrWarpObj;





typedef struct ScrWarp {
               ScrWarpObj * __ptr32 __uptr objs;
               f32 dir[20][2];
               s32 count[2];
} ScrWarp;


typedef struct StgFogPoint {
               Vec4 v;
               u8 unk10[0x30];
} StgFogPoint;


typedef struct StgFogParams {
               s32 flags;
               u8 pt[6];
} StgFogParams;



typedef struct StgFog {
                u8 tex[0x490];
                u8 * __ptr32 __uptr clutSrc;
                u8 load[0x20];
                u16 cbp;
                u8 unk4B6[0xA];
                u8 * __ptr32 __uptr clut;
                u8 unk4C4[0x3C];
                StgFogPoint pt[3];
                u8 unk5C0[0x10];
                u32 color;
                s32 clearLast;
                u8 unk5D8[0x28];
} StgFog;

extern BtlStageMgr * __ptr32 __uptr gBtlStage;
extern ScrWarp * __ptr32 __uptr gScrWarp;
extern StgFog * __ptr32 __uptr gStgFog;
extern ScrXfade * __ptr32 __uptr gScrXfade;
extern StgFxRes * __ptr32 __uptr gBtlStageFxRes;

s32 BtlStage_HasFeature(u32 kind);
void *BtlStage_GetFileMember(s32 index);
void *BtlStage_GetFxResA(void);
void *BtlStage_GetFxResB(void);
void *BtlStage_GetFxResC(void);
void *BtlStage_GetFxResA2(void);
void *BtlStage_GetFxResB2(void);
void *BtlStage_GetFxResC2(void);
s32 BtlStage_HasFlag8(void);
s32 BtlStage_HasMoon(void);
s32 BtlStage_GetAmbient(s32 *rgba);
s32 BtlStage_SetAmbient(s32 *rgba);
s32 BtlStage_GetId(void);
s32 BtlStage_GetLightDir(Vec4 *out);
s32 BtlStage_GetPlace2C(Vec4 *pos, Vec4 *rot);
s32 BtlStage_GetChangeTarget(void);
void BtlStage_UpdateTimers(void);
void BtlStage_Update(void);


void StgAmb_SetBgmVolume(s32 volume);
s32 StgAmb_PlaySe(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);
f32 StgAmb_Falloff(f32 x, f32 near, f32 far);
void StgAmb_Start(void);
void StgAmb_Update(void);
void StgAmb_Stop(void);
void StgAmb_Term(void);
void StgAmb_Init(void);
void StgAmb_SetBgmScale(f32 scale);
void StgAmb_SetSeScale(f32 scale);


void ScrXfade_AllocBuffers(void);
void ScrXfade_FreeBuffers(void);
void ScrXfade_Capture(void);
void ScrXfade_StoreHalf(s16 sbp, u16 w, u16 h, s32 index);
void ScrXfade_Draw(s32 unused, s32 tbp, u8 alpha);
void ScrXfade_Init(void);
void ScrXfade_Term(void);
void ScrXfade_Reset(void);
void ScrXfade_Update(void);
void ScrXfade_PostDraw(void);
void ScrXfade_Start(s32 request, f32 seconds);
void ScrXfade_RequestCapture(void);
s32 ScrXfade_IsActive(void);


void ScrWarp_BeginPacket(u64 * __ptr32 __uptr *pp, s32 x0, s32 x1, s32 w, s32 h, s32 tw, s32 th);
void ScrWarp_EndPacket(u64 * __ptr32 __uptr *pp);
void ScrWarp_BeginStrip(u64 * __ptr32 __uptr *pp, s32 count);
void ScrWarp_EndStrip(u64 * __ptr32 __uptr *pp);
void ScrWarp_PutVertex(u64 * __ptr32 __uptr *pp, s32 x, s32 y, s32 u, s32 v, s32 rgba);
ScrWarpObj *ScrWarp_Alloc(s32 view);
void ScrWarp_Free(ScrWarpObj *o);
s32 ScrWarp_IsOnScreen(Vec4 *screen);
void ScrWarp_Step(ScrWarpObj *o);
void ScrWarp_Draw(s32 split, s32 view);
void ScrWarp_Init(void);
void ScrWarp_Term(void);
void ScrWarp_Reset(void);
void ScrWarp_UpdateAll(void);
void ScrWarp_DrawAll(void);
void ScrWarp_Update(void);
s32 ScrWarp_Spawn(s32 view, Vec4 *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);

void StgFog_SetupTex(StgFog *tone, u16 arg);
void StgFog_BuildClut(StgFog *tone, StgFogPoint *pts, s32 clearLast, f32 scale);
void StgFog_Init(u16 arg);
void StgFog_Term(void);
void StgFog_ResetColor(void);
void StgFog_Draw(void);
void StgFog_SetParams(StgFogParams *prm);
# 19 "/src/src/battle/stg_b.c" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
# 65 "include/battle/btl_cam.h"
typedef struct View {
                Mtx44 world2view;
                Mtx44 world2view2;
                Mtx44 view2screen;
                Mtx44 view2clip;
                Mtx44 unk100;
                Mtx44 world2screen;
                Mtx44 world2clip;
                Mtx44 unk1C0;
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
                Vec4 screenSize;
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                f32 aspectX;
                f32 aspectY;
                f32 centerX;
                f32 centerY;
                f32 zMin;
                f32 zMax;
                f32 nearZ;
                f32 farZ;
                f32 unk258;
                f32 unk25C;
} __attribute__((aligned(16))) View;







typedef struct BtlCamView {
                View view;
                Vec4 pos;
                Vec4 rot;
                s32 split;
                s32 index;
                s32 priority;
                s32 unk28C;
} BtlCamView;


typedef struct BtlCam {
                View layouts[3];
                BtlCamView views[2];
                BtlCamView * __ptr32 __uptr cur;
                u8 unkC44[0xC];
} BtlCam;


typedef struct CamShake {
               f32 time[4];
               f32 strength[4];
} CamShake;

extern BtlCam * __ptr32 __uptr gBtlCam;
extern View * __ptr32 __uptr gBtlCamView;

void View_BuildProjection(View *view);
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258);
void View_UpdateMatrices(View *view, Vec4 *pos);
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot);
void View_Apply(View *view, s32 scissor);
f32 View_GetDistXZ(Vec4 *pos);
void View_InitLayout(View *view, s32 layout);

void BtlCam_SetViewLayout(BtlCamView *view, s32 layout);
void BtlCam_InitViews(void);
void BtlCam_BuildView(BtlCamView *view, s32 apply);
void BtlCam_Reset(void);
void BtlCam_Init(void);
void BtlCam_Term(void);
void BtlCam_UpdateView(s32 side);
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj);
s32 BtlCam_GetDefaultView(void);
void BtlCam_SetLayout(s32 split, s32 apply);
s32 BtlCam_GetPriorityView(void);
void BtlCam_SelectView(s32 idx);
void BtlCam_ApplyView(s32 scissor);
s32 BtlCam_UpdateOverride(void);

void DbgCam_Init(void);
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed);
void DbgCam_SetLocked(s32 locked);

void CamShake_Add(CamShake *shake, f32 strength, f32 time);
void CamShake_Tick(CamShake *shake);
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs);
f32 CamShake_GetTime(CamShake *shake);
# 20 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
# 23 "include/sys/file.h"
typedef void * __ptr32 __uptr ADXF;
typedef void * __ptr32 __uptr ADXT_HN;


typedef struct AfsPartition {
               char * __ptr32 __uptr name;
               s32 infoSize;
               void * __ptr32 __uptr info;
} AfsPartition;


typedef struct AdxPlayer {
               char * __ptr32 __uptr label;
               s32 workSize;
               s32 reloadSct;
               void * __ptr32 __uptr work;
               ADXT_HN adxt;
} AdxPlayer;


typedef struct AdxDvdFsParam {
               char * __ptr32 __uptr rootDir;
               s32 unk4[4];
} AdxDvdFsParam;


typedef struct AdxFcacheParam {
               char * __ptr32 __uptr dirFile;
               s32 maxFiles;
               void * __ptr32 __uptr buf;
               s32 bufSize;
} AdxFcacheParam;





typedef struct FileReq {
               ListNode node;
               s32 flags;
               s32 id;
               s32 sectors;
               void * __ptr32 __uptr buf;
} FileReq;

enum {
    FILE_QUEUE_IDLE,
    FILE_QUEUE_OPEN,
    FILE_QUEUE_READ,
    FILE_QUEUE_WAIT,
    FILE_QUEUE_NEXT
};


typedef struct FileReqQueue {
               s32 state;
               ADXF adxf;
               List free;
               List pending;
               FileReq entries[32];
} FileReqQueue;

s32 Vsync_Handler(s32 cause);
void Vsync_InstallHandler(void);
void Vsync_Wait(u32 count);

void File_Init(void);
void File_InitAdx(void);
void File_LoadPartition1(void);
s32 File_LoadPartitionNw(s32 pt);
s32 File_IsPartitionLoaded(s32 pt);
s32 File_WaitPartition(s32 pt);
void File_WaitPartitionTimeout(s32 pt);

s32 Disc_Identify(void);
s32 Disc_GetDriveState(void);

void File_InitRequests(void);
s32 File_IsBusy(void);
s32 File_GetPendingCount(void);
void File_CancelRequests(void);

void Port_FileKeepRequestBuffer(void *buffer);

void *File_Request(s32 id, void *buf);
s32 File_UpdateRequests(void);
FileReqQueue *File_GetRequestQueue(void);

void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused);
void *File_LoadSyncByName(char *name, void *buf, s32 unused);
void *File_LoadSync(s32 id, void *buf, s32 unused);
s32 File_GetSize(s32 id);
ADXF File_OpenById(s32 id);
void File_StartAdxById(ADXT_HN adxt, s32 id);
# 6 "include/sys/adx.h" 2


enum {
    ADX_CH_BGM,
    ADX_CH_MAP,
    ADX_CH_SE0,
    ADX_CH_SE1,
    ADX_CH_VOICE0,
    ADX_CH_VOICE1
};
# 39 "include/sys/adx.h"
typedef struct AdxSaveView {
                 u8 unk0[0x1608];
                 s32 flags;
                 u8 unk160C[0x16A4 - 0x160C];
                 s32 volume[3];
} AdxSaveView;

s32 Adx_CalcOutVol(s32 ch, s32 vol);
s32 Adx_ConvPan(s32 pan);
s32 Adx_CalcVolume(s32 ch, s32 vol);
s32 Adx_Stub265720(void);
void Adx_StopAll(void);
void Adx_PauseSeVoice(void);
void Adx_ResumeSeVoice(void);
void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_Stop(s32 ch);
void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan);
void Adx_Resume(s32 ch);
void Adx_SetVolume(s32 ch, s32 vol);
s32 Adx_GetStat(s32 ch);
s32 Adx_IsStopped(s32 ch);
void Adx_SetPan(s32 ch, s32 pan0, s32 pan1);
void Adx_FadeOutStep(s32 ch);
void Adx_SetMono(s32 mono);

void Bgm_PlayEx(s32 id, s32 vol, s32 pan);
void Bgm_Play(s32 id);
void Bgm_Stop(void);
void Bgm_SetVolume(s32 vol);
s32 Bgm_GetStat(void);
s32 Bgm_IsStopped(void);
void Bgm_FadeOutStep(void);

void MapBgm_PlayEx(s32 id, s32 vol, s32 pan);
void MapBgm_Play(s32 id);
void MapBgm_Stop(void);
void MapBgm_SetVolume(s32 vol);
s32 MapBgm_GetStat(void);
s32 MapBgm_IsStopped(void);
void MapBgm_FadeOutStep(void);

void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan);
void Voice_PlayChara(s32 voice, s32 chara, s32 line);
void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayDefault(s32 voice, s32 id);
void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayPausedDefault(s32 voice, s32 id);
void Voice_Resume(s32 voice);
void Voice_Stop(s32 voice);
s32 Voice_GetStat(s32 voice);
s32 Voice_IsStopped(s32 voice);
void Voice_FadeOutStep(s32 voice);

void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayDefault(s32 se, s32 id);
void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayPausedDefault(s32 se, s32 id);
void StreamSe_Resume(s32 se);
void StreamSe_Stop(s32 se);
s32 StreamSe_GetStat(s32 se);
s32 StreamSe_IsStopped(s32 se);
void StreamSe_FadeOutStep(s32 se);
# 21 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 22 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/debug.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/debug.h" 2


void Dbg_Init(void);
void Dbg_EndFrame(void);
void Dbg_Stub2630A8(void);
void Dbg_BeginFrame(void);
void Dbg_Stub2630B8(void);
void Dbg_Stub2630C0(void);
s32 Dbg_Stub2630C8(void);
s32 Dbg_Stub2630D0(void);
void Dbg_AfterStoreImage(void);
void Dbg_Stub2630E0(void);
# 23 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/dma.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/dma.h" 2



typedef struct { u64 lo, hi; } __attribute__((aligned(16))) s128;
typedef struct { u64 lo, hi; } __attribute__((aligned(16))) u128;
# 74 "include/sys/dma.h"
extern volatile u32 *Port_DmaChcr(s32 channel);
# 105 "include/sys/dma.h"
typedef union GsQword {
    u128 q;
    u64 d[2];
    u32 w[4];
} GsQword;


typedef struct SifDmaData {
               void * __ptr32 __uptr data;
               void * __ptr32 __uptr addr;
               s32 size;
               s32 mode;
} SifDmaData;

void Dma_InitBuffers(void);
void Dma_AddData(void *src, s32 size);
void Dma_AddRef(void *addr, s32 size);
void Dma_AddNext(void *addr, u32 *retTag);
void Dma_Flush(void);
void *Dma_Alloc(s32 size);
u64 *Dma_BeginDirect(void);
void Dma_EndDirect(u64 *end);
void Dma_ResetBuffers(void);
s32 Dma_GetBufSize(void);
s32 Dma_GetUsedSize(void);
s32 Dma_GetFreeSize(void);
void Dma_LendBufferTails(u32 *tail0, u32 *tail1, s32 *size);
void Dma_ReclaimBufferTails(void);
void Dma_InitController(void);
void Dma_WaitCond(void);
void Dma_WaitVu1(void);
void Dma_SendVif1(u32 chain);
void Dma_SendVif1Sync(u32 chain);
void Dma_SendVif1Spr(u32 chain);
void Dma_SendVif1SprSync(u32 chain);
void Dma_SendGifChain(u32 chain);
void Dma_SendGifChainSync(u32 chain);
void Dma_SendGifNoWait(u32 addr, u32 qwc);
void Dma_SendGif(u32 addr, u32 qwc);
void Dma_WaitGif(void);
void Dma_SendToIop(void *iopAddr, void *data, s32 size);
void Dma_AddTexFlush(void);
void Dma_AddFrame(s32 fbp, s32 fbw, s32 fbmsk);
void Dma_AddClamp(s32 wms, s32 wmt, s32 minu, s32 maxu, s32 minv, s32 maxv);
void Dma_AddScissor(s32 x0, s32 x1, s32 y0, s32 y1);
void Dma_AddTex0(u64 tex0);
void Dma_AddTex1(u64 tex1);
void Dma_AddColClamp(u64 clamp);
void Dma_AddAlpha(u64 alpha);
void Dma_AddXyOffset(s32 x, s32 y);
void Dma_AddZbuf(s32 zbp, s32 zmsk);
void Dma_AddFba(s32 fba);
s32 Dma_Stub101870(void);
void Dma_AddFillRect(s32 x, s32 y, s32 w, s32 h, u32 rgba);
void Dma_PutTexStrips(GsQword * __ptr32 __uptr *pp, s32 x0, s32 y0, s32 x1, s32 y1, s32 xFrac, s32 yFrac, s32 u0, s32 v0, s32 u1, s32 v1,
                      s32 uFrac, s32 vFrac, u32 rgba, s32 blend);
# 24 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/gfx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx.h" 2
# 33 "include/sys/gfx.h"
typedef struct sceGsDispEnv {
               u64 pmode;
               u64 smode2;
               u64 dispfb;
               u64 display;
               u64 bgcolor;
} sceGsDispEnv;

typedef struct sceGsDrawEnv1 {
               u64 frame1;
               u64 frame1addr;
               u64 zbuf1;
               u64 zbuf1addr;
               u64 xyoffset1;
               u64 xyoffset1addr;
               u64 scissor1;
               u64 scissor1addr;
               u64 prmodecont;
               u64 prmodecontaddr;
               u64 colclamp;
               u64 colclampaddr;
               u64 dthe;
               u64 dtheaddr;
               u64 test1;
               u64 test1addr;
} sceGsDrawEnv1;


typedef struct sceGsClear {
               u64 testa;
               u64 testaaddr;
               u64 prim;
               u64 primaddr;
               u64 rgbaq;
               u64 rgbaqaddr;
               u64 xyz2a;
               u64 xyz2aaddr;
               u64 xyz2b;
               u64 xyz2baddr;
               u64 testb;
               u64 testbaddr;
} sceGsClear;


typedef struct sceGsDBuff {
                sceGsDispEnv disp[2];
                u64 giftag0[2];
                sceGsDrawEnv1 draw0;
                sceGsClear clear0;
                u64 giftag1[2];
                sceGsDrawEnv1 draw1;
                sceGsClear clear1;
} sceGsDBuff;


typedef struct Gfx {
                sceGsDBuff db;
                s32 field;

                s32 frame;
                u8 unk238[0x18];
} Gfx;

extern Gfx gGfx;
# 105 "include/sys/gfx.h"
void sceGsResetGraph(s16 mode, s16 inter, s16 omode, s16 ffmode);
void sceGsResetPath(void);
s32 sceGsSetDefDBuff(sceGsDBuff *db, s16 psm, s16 w, s16 h, s16 ztest, s16 zpsm, s16 clear);
void sceGsSwapDBuff(sceGsDBuff *db, s32 id);
s32 sceGsSyncV(s32 mode);
s32 sceGsSyncPath(s32 mode, u16 timeout);
s32 sceGsPutDrawEnv(u64 *giftag);

void Gfx_InitDrawEnv(void);
void Gfx_SyncField(void);
void Gfx_SetDisplayRegs(s32 field, s32 blend);
void Gfx_Init(void);
void Gfx_BeginFrame(void);
void Gfx_EndFrame(s32 vsyncs);
s32 Gfx_Stub102118(void);
void Gfx_ClearScreen(s32 fbmsk, u32 rgba);
void Gfx_AddDefaultEnv(void);
void Gfx_PutDefaultEnv(GsQword * __ptr32 __uptr *pp);
void Gfx_Stub102438(void);
void Gfx_Stub102440(void);
void Gfx_MarkPass(s32 pass);
void Gfx_Stub102450(void);
# 25 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 26 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/mathf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mathf.h" 2







f32 Mathf_WrapAngle(f32 angle, f32 half);
f32 Mathf_Sin(f32 angle);
f32 Mathf_SinFast(f32 angle);
f32 Mathf_Cos(f32 angle);
f32 Mathf_CosFast(f32 angle);
f32 Mathf_Tan(f32 angle);
f32 Mathf_Sqrt(f32 x);
void Mathf_SinCos(f32 *out, f32 angle);
f32 Mathf_Asin(f32 x);
f32 Mathf_Acos(f32 x);
f32 Mathf_Atan(f32 x);
# 27 "/src/src/battle/stg_b.c" 2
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
# 28 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 29 "/src/src/battle/stg_b.c" 2
# 1 "include/sys/snd.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/snd.h" 2
# 26 "include/sys/snd.h"
enum {
    SND_RPC_INIT = 0x0,
    SND_RPC_TERM = 0x1,
    SND_RPC_RESET = 0x2,
    SND_RPC_SET_BANK = 0x3,
    SND_RPC_FREE_BANK = 0x4,
    SND_RPC_SET_MONO = 0x5,
    SND_RPC_SET_PAUSE = 0x6,
    SND_RPC_SET_VOLUME = 0x7,
    SND_RPC_CMD_8 = 0x8,
    SND_RPC_TICK = 0x9,
    SND_RPC_STOP_BANK = 0xA,
    SND_RPC_CMD_B = 0xB,
    SND_RPC_CMD_C = 0xC,
    SND_RPC_QUEUE = 0xD,
    SND_RPC_CMD_E = 0xE,
    SND_RPC_FIGHTERS = 0xF
};


enum {
    SND_CMD_PLAY = 0,
    SND_CMD_STOP_ID = 1,
    SND_CMD_STOP_HANDLE = 2
};


typedef struct SndCmd {
               u8 type;
               u8 loop;
               u16 handle;
               u8 bank;
               u8 id;
               u8 volume;
               u8 pan;
               s32 pitch;
} SndCmd;


typedef struct SndQueue {
                u32 count;
                SndCmd cmd[32];
} SndQueue;


typedef struct SndSifClient {
               void * __ptr32 __uptr pktAddr;
               u32 rpcId;
               s32 semaId;
               u32 mode;
               u32 command;
               void * __ptr32 __uptr buff;
               void * __ptr32 __uptr cbuff;
               void * __ptr32 __uptr endFunc;
               void * __ptr32 __uptr endParam;
               void * __ptr32 __uptr serve;
} SndSifClient;


typedef struct SndRpc {
               s32 reply[16];
               SndSifClient client;
               SndQueue queue;
} SndRpc;


typedef union SndRpcBuf {
    s32 w[0x62];
    s16 h[0xC4];
    SndQueue queue;
} SndRpcBuf;


typedef struct SndBankFile {
               u32 unk00;
               u32 bodyOfs;
               u32 hdOfs;
               u32 seqOfs;
               u32 endOfs;
} SndBankFile;


typedef struct SndBank {
               s32 spuAddr;
               void * __ptr32 __uptr seqIop;
               void * __ptr32 __uptr hdIop;
               void * __ptr32 __uptr body;
               void * __ptr32 __uptr hd;
               void * __ptr32 __uptr seq;
               s32 bodySize;
               s32 hdSize;
               s32 seqSize;
               s32 spuSize;
               s32 hdIopSize;
               s32 seqIopSize;
               s32 pending;
               s32 uploading;
               u8 vagMax;
               u8 loopBits[0x13];
} SndBank;


typedef struct SndMgr {
                SndBank bank[8];
                void * __ptr32 __uptr iopBuf;
                s32 spuMarkCount;
                s32 spuMark[16];
} SndMgr;


typedef struct SndVagParam {
               u32 vagOffset;
               u16 sampleRate;
               u8 loop;
               u8 pad;
} SndVagParam;

typedef struct SndVagInfoChunk {
               u32 creator;
               u32 type;
               u32 size;
               u32 maxNumber;
               u32 offset[1];
} SndVagInfoChunk;

extern SndRpc * __ptr32 __uptr gSndRpc;
extern SndMgr * __ptr32 __uptr gSndMgr;
extern SndRpcBuf gSndRpcBuf;
extern u16 gSndSerial;
extern s32 gSndBankVolume[8];

s32 Snd_RpcCall(s32 cmd, void *data, s32 size);
s32 Snd_RpcIsBusy(void);
void Snd_RpcInit(void);
void Snd_RpcTerm(void);
void Snd_RpcReset(void);
void Snd_RpcSetBank(s32 mask, s32 spuAddr, void *hdIop, void *seqIop);
void Snd_RpcFreeBank(s32 mask);
s32 Snd_QueuePlay(s32 mask, u32 id, u32 volume, u32 pan, s32 pitch, s32 loop);
void Snd_QueueStopId(s32 mask, u32 id);
void Snd_QueueStopHandle(s32 handle);
void Snd_RpcCmdB(s32 a, s32 b);
void Snd_RpcCmdC(s32 a);
void Snd_RpcFlush(void);
void Snd_RpcSetMono(s32 mono);
void Snd_RpcSetPause(s32 mask, s32 on);
void Snd_RpcStopBank(s32 mask);
void Snd_RpcSetVolume(s32 mask, s32 volume);
void Snd_RpcCmd8(s32 a);
void Snd_SpuTransfer(void *iopAddr, s32 spuAddr, s32 size);
s32 Snd_SpuTransferWait(void);
s32 Snd_SpuTransferCheck(void);
void Snd_RpcCmdE(void);
void Snd_RpcSetFighters(s32 count, s32 *ids);
s32 Snd_BankIndex(u32 mask);
s32 Snd_ScaleVolume(s32 bank, s32 volume);
s32 Snd_ScalePan(s32 pan);
s32 Snd_ScalePitch(s32 pitch);
void Snd_SetupBank(SndBank *bank, u32 mask, SndBankFile *file, s32 alloc);
void Snd_SendBank(SndBank *bank, s32 sync);
void Snd_Init(void);
void Snd_Term(void);
void Snd_Reset(void);
void Snd_Update(void);
void Snd_LoadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_ReloadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_LoadBankFile(u32 mask, s32 fileId);
void Snd_UnloadBank(u32 mask);
s32 Snd_IsUploadDone(void);
void Snd_PushSpuMark(void);
s32 Snd_PopSpuMark(void);
void Snd_SetStereo(s32 stereo);
void Snd_SetMasterVolume(s32 volume);
s32 Snd_PlaySe(u32 mask, s32 id);
s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);
void Snd_StopSe(u32 mask, s32 id);
void Snd_StopHandle(s32 handle);
void Snd_CmdB(s32 a, s32 b);
void Snd_CmdC(s32 a);
void Snd_SetPause(s32 mask, s32 on);
void Snd_StopBank(s32 mask);
void Snd_StopBankAndResume(s32 mask);
void Snd_Cmd8(s32 a);
s32 Snd_IsLoopSe(u32 mask, s32 id);
s32 Snd_GetVagMax(u32 mask);
s32 Snd_IsBankLoaded(u32 mask);
void Snd_CmdE(void);
void Snd_SendFighters(void);
SndVagInfoChunk *SndHd_GetVagInfo(u32 *head);
s32 SndHd_GetVagMax(SndBankFile *file);
void SndHd_GetLoopFlags(SndBankFile *file, u8 *flags);
void SndHd_GetLoopBits(SndBankFile *file, u8 *bits);
# 30 "/src/src/battle/stg_b.c" 2

s32 BtlStage_IsReady(void);
f32 Stg_CalcYaw(f32, f32, f32, f32);
void BtlStage_UpdateObjs(void);
void StgModel_UpdateAnims(void);
void StgRigid_Update(void);
void Vec4_Copy(Vec4 *dst, Vec4 *src);
void Mtx_InverseRT(Mtx44 *out, Mtx44 *in);
s32 BtlStage_GetWaterLevel(f32 *out);
f32 Vec3_Dist(Vec4 *a, Vec4 *b);
void *memset(void *, s32, u32);

extern StgAmb gStgAmb;



s32 sceGsSetDefStoreImage(void *sp, s16 sbp, s16 sbw, s16 spsm, s16 x, s16 y, s16 w, s16 h);
s32 sceGsExecStoreImage(void *sp, void *dst);
void FlushCache(s32 mode);
void GfxClut_InitPacket(void *tex, u16 arg);
void StgCurve_Build(StgFogPoint *pts, f32 *curve);
void Vec4_Set(Vec4 *v, f32 x, f32 y, f32 z, f32 w);
void GfxPost_DrawDepthClut(s32 a, s32 tbp, s32 cbp, u64 alpha);
s32 Tex_Log2Size(s32 size);
void Mtx_Copy(Mtx44 *out, Mtx44 *in);
void Vu0Screen_StoreMtx(Mtx44 *out);
void Mtx_ProjectInt(Vec4 *out, Mtx44 *m, Vec4 *in);
void IVec4_ToFloat(Vec4 *out, Vec4 *in);


typedef struct StgAmbPath {
    Vec4 p[8];
} __attribute__((aligned(16))) StgAmbPath;

extern Vec4 D_002C6C10;


s32 BtlStage_HasFeature(u32 kind) {
    StgData * __ptr32 __uptr d;

    if (gBtlStage == 0 || (d = gBtlStage->data) == 0) {
        return 0;
    }
    switch (kind) {
    case 0:
        if (d->n40 != 0) {
            if (d->sec44[0] & 1) {
                return 1;
            }
        }
        break;
    case 1:
        if (d->n40 > 1) {
            if (d->sec44[4] & 1) {
                return 1;
            }
        }
        break;
    case 2:
        if (d->n48 != 0) {
            if (d->sec4C[0] & 1) {
                return 1;
            }
        }
        break;
    case 3:
        if (d->n50 != 0) {
            if (d->sec54[0] & 1) {
                return 1;
            }
        }
        break;
    case 4:
        if (d->n98 != 0) {
            if (d->sec9C[0] & 1) {
                return 1;
            }
        }
        break;
    case 6:
        if (d->n60 != 0) {
            if (d->sec64[4] & 1) {
                return 1;
            }
        }
        break;
    case 7:
        if (d->n90 != 0) {
            if (d->sec94[0] & 1) {
                return 1;
            }
        }
        break;
    case 8:
        if (d->n58 != 0) {
            if (d->sec5C->unk16 != 0) {
                return 1;
            }
        }
        break;
    case 9:
        if (d->nA0 != 0) {
            if (d->secA4[0] & 1) {
                return 1;
            }
        }
        break;
    case 10:
        if (d->n70 != 0) {
            if (d->flags[0] & 1) {
                return 1;
            }
        }
        break;
    case 11:
        if (d->n70 != 0) {
            if (d->flags[0] & 2) {
                return 1;
            }
        }
        break;
    case 12:
        if (d->n70 != 0) {
            if (d->flags[0] & 4) {
                return 1;
            }
        }
        break;
    case 13:
        return BtlStage_HasFlag8();
    }
    return 0;
}


void *BtlStage_GetFileMember(s32 index) {
    u32 * __ptr32 __uptr file = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20)->stage;
    u32 * __ptr32 __uptr ret = 0;

    if ((index + file)[4] != (index + file)[3]) {
        ret = file + ((index + file)[3] >> 2);
    }
    return ret;
}


void *BtlStage_GetFxResA(void) {
    StgData * __ptr32 __uptr d;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 1)) {
                goto fail;
            }
            if (gBtlStageFxRes == 0) {
                goto fail;
            }
            ret = gBtlStageFxRes->a;
        }
    }
    return ret;
fail:
    return 0;
}


void *BtlStage_GetFxResB(void) {
    StgData * __ptr32 __uptr d;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 2)) {
                goto fail;
            }
            if (gBtlStageFxRes == 0) {
                goto fail;
            }
            ret = gBtlStageFxRes->b;
        }
    }
    return ret;
fail:
    return 0;
}


void *BtlStage_GetFxResC(void) {
    StgData * __ptr32 __uptr d;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 4)) {
                goto fail;
            }
            if (gBtlStageFxRes == 0) {
                goto fail;
            }
            ret = gBtlStageFxRes->c;
        }
    }
    return ret;
fail:
    return 0;
}


void *BtlStage_GetFxResA2(void) {
    StgData * __ptr32 __uptr d;
    StgFxRes * __ptr32 __uptr res;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 1)) {
                goto fail;
            }
            res = gBtlStageFxRes;
            if (res == 0) {
                goto fail;
            }
            if (res->a == 0) {
                goto fail;
            }
            ret = res->a2;
        }
    }
    return ret;
fail:
    return 0;
}


void *BtlStage_GetFxResB2(void) {
    StgData * __ptr32 __uptr d;
    StgFxRes * __ptr32 __uptr res;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 2)) {
                goto fail;
            }
            res = gBtlStageFxRes;
            if (res == 0) {
                goto fail;
            }
            if (res->b == 0) {
                goto fail;
            }
            ret = res->b2;
        }
    }
    return ret;
fail:
    return 0;
}


void *BtlStage_GetFxResC2(void) {
    StgData * __ptr32 __uptr d;
    StgFxRes * __ptr32 __uptr res;
    void * __ptr32 __uptr ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            if (!(d->flags[0] & 4)) {
                goto fail;
            }
            res = gBtlStageFxRes;
            if (res == 0) {
                goto fail;
            }
            if (res->c == 0) {
                goto fail;
            }
            ret = res->c2;
        }
    }
    return ret;
fail:
    return 0;
}


s32 BtlStage_HasFlag8(void) {
    StgData * __ptr32 __uptr d;
    s32 ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            s32 bits = d->flags[0] & 8;
            ret = bits != 0;
        }
    }
    return ret;
}


s32 BtlStage_HasMoon(void) {
    StgData * __ptr32 __uptr d;
    s32 ret = 0;

    if (gBtlStage != 0) {
        d = gBtlStage->data;
        if (d != 0) {
            s32 bits = d->flags[0] & 0x10;
            ret = bits != 0;
        }
    }
    return ret;
}


s32 BtlStage_GetAmbient(s32 *rgba) {
    StgData * __ptr32 __uptr d;
    u8 * __ptr32 __uptr c;

    if (gBtlStage == 0) {
        rgba[0] = 0x80;
        rgba[1] = 0x80;
        rgba[2] = 0x80;
        rgba[3] = 0x80;
        return 0;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        rgba[0] = 0x80;
        rgba[1] = 0x80;
        rgba[2] = 0x80;
        rgba[3] = 0x80;
        return 0;
    }
    d = gBtlStage->data;
    if (d == 0) {
        rgba[0] = 0x80;
        rgba[1] = 0x80;
        rgba[2] = 0x80;
        rgba[3] = 0x80;
        return 0;
    }
    c = d->ambient;
    rgba[0] = c[0];
    rgba[1] = c[1];
    rgba[2] = c[2];
    return 1;
}


s32 BtlStage_SetAmbient(s32 *rgba) {
    s32 col[4];
    StgData * __ptr32 __uptr d;
    u8 * __ptr32 __uptr c;

    *(u64 * __ptr32 __uptr )&col[0] = *(u64 * __ptr32 __uptr )&rgba[0];
    *(u64 * __ptr32 __uptr )&col[2] = *(u64 * __ptr32 __uptr )&rgba[2];
    if (gBtlStage == 0) {
        return 0;
    }
    d = gBtlStage->data;
    if (Battle_GetWork()->flags & 0x2000) {
        return 0;
    }
    if (d == 0) {
        return 0;
    }
    c = d->ambient;
    c[0] = col[0];
    c[1] = col[1];
    c[2] = col[2];
    return 1;
}


s32 BtlStage_GetId(void) {
    StgData * __ptr32 __uptr d;

    if (gBtlStage == 0) {
        return -1;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return -1;
    }
    d = gBtlStage->data;
    if (d == 0) {
        return -1;
    }
    return d->info->id;
}


s32 BtlStage_GetLightDir(Vec4 *out) {
    StgData * __ptr32 __uptr d;
    Vec4 * __ptr32 __uptr dir;

    if (gBtlStage == 0) {
        Vec4_Copy(out, &D_002C6C10);
        return -1;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        Vec4_Copy(out, &D_002C6C10);
        return -1;
    }
    d = gBtlStage->data;
    if (d == 0) {
        Vec4_Copy(out, &D_002C6C10);
        return -1;
    }
    dir = d->lightDir;
    Vec4_Copy(out, dir);
    Vec4_Copy(&D_002C6C10, dir);
    return 1;
}


s32 BtlStage_GetPlace2C(Vec4 *pos, Vec4 *rot) {
    StgData * __ptr32 __uptr d;
    f32 * __ptr32 __uptr b;
    f32 yaw;

    if (gBtlStage == 0) {
        return 0;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return 0;
    }
    d = gBtlStage->data;
    if (d == 0) {
        return 0;
    }
    b = d->place;
    yaw = Stg_CalcYaw(b[0], b[2], b[4], b[6]);
    pos->x = b[0];
    pos->y = 0x0p0f;
    pos->z = b[2];
    pos->w = 0x800000p-23f;
    rot->w = 0x800000p-23f;
    rot->y = yaw;
    rot->z = 0x0p0f;
    rot->x = 0x0p0f;
    return 1;
}


s32 BtlStage_GetChangeTarget(void) {
    s32 kind;

    if (!BtlStage_IsReady()) {
        return -1;
    }
    kind = gBtlStage->data->info->changeKind;
    if (kind == 1) {
        return 0xF;
    }
    if (kind == 2) {
        return 3;
    }
    return -1;
}


void BtlStage_UpdateTimers(void) {
    u32 i;
    StgTimer * __ptr32 __uptr base;
    StgTimer * __ptr32 __uptr t;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (gBtlStage->timerCount == 0) {
        return;
    }
    base = gBtlStage->timers;
    for (i = 0; i < gBtlStage->timerCount; i++) {
        t = &base[i];
        t->time += 0x888888p-26f;
        t->flags &= ~4;
        if (t->period < t->time) {
            t->flags |= 4;
            t->time = 0x0p0f;
        }
    }
}


void BtlStage_Update(void) {
    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    BtlStage_UpdateTimers();
    BtlStage_UpdateObjs();
    StgAmb_Update();
    StgModel_UpdateAnims();
    StgRigid_Update();
}


void StgAmb_SetBgmVolume(s32 volume) {
    MapBgm_SetVolume((s32)((f32)volume * gStgAmb.bgmScale * 0xccccccp-27f));
}


s32 StgAmb_PlaySe(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch) {
    return Snd_PlaySeEx(mask, id, (s32)((f32)volume * gStgAmb.seScale), pan, pitch);
}


f32 StgAmb_Falloff(f32 x, f32 near, f32 far) {
    f32 ret;

    if (far < x) {
        ret = 0x0p0f;
    } else if (near < x) {
        ret = 0x800000p-23f - (x - near) / (far - near);
    } else {
        ret = 0x800000p-23f;
    }
    return ret;
}


void StgAmb_Update00(void) {
    StgAmb_SetBgmVolume(0x50);
}


void StgAmb_Update01(void) {
    StgAmb_SetBgmVolume(0x50);
}


void StgAmb_Update02(void) {
    Mtx44 m;
    f32 h[4];
    View * __ptr32 __uptr view = gBtlCamView;

    if (view != 0) {
        f32 vol;

        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            vol = StgAmb_Falloff(h[0] - m.m[3][1], 0xa00000p-19f, 0xb40000p-16f) * 0x800000p-16f;
        } else {
            vol = StgAmb_Falloff(m.m[3][1] - h[0], 0xa00000p-19f, 0xfa0000p-16f) * 0xc00000p-17f;
        }
        StgAmb_SetBgmVolume((s32)vol);
    }
}


void StgAmb_Update03(void) {
    Mtx44 m;
    f32 h[4];
    StgAmb * __ptr32 __uptr amb = &gStgAmb;
    View * __ptr32 __uptr view = gBtlCamView;

    if (amb->timer == 0) {
        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
    }
    amb->timer--;
    if (amb->timer <= 0) {
        s32 vol;
        s32 pan;

        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
        vol = Rand_IntRange(0x3F, 0x7F);
        pan = Rand_IntRange(-15, 15);
        StgAmb_PlaySe(8, 10, vol, pan, 0);
    }
    if (view != 0) {
        f32 x;

        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            x = h[0] - m.m[3][1];
        } else {
            x = m.m[3][1] - h[0];
        }
        StgAmb_SetBgmVolume((s32)(StgAmb_Falloff(x, 0x0p0f, 0xaf0000p-14f) * 0x800000p-16f));
    }
}


void StgAmb_Update04(void) {
    StgAmb * __ptr32 __uptr amb = &gStgAmb;

    if (amb->timer == 0) {
        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
    }
    amb->timer--;
    if (amb->timer <= 0) {
        s32 vol;
        s32 pan;

        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
        vol = Rand_IntRange(0x3F, 0x7F);
        pan = Rand_IntRange(-15, 15);
        StgAmb_PlaySe(8, 10, vol >> 2, pan, 0);
    }
    StgAmb_SetBgmVolume(0x3F);
}


void StgAmb_Update05(void) {
    StgAmb_SetBgmVolume(0x50);
}


void StgAmb_Update06(void) {
    StgAmb_SetBgmVolume(0x50);
}


void StgAmb_Update07(void) {
    StgAmb_SetBgmVolume(0x40);
}


void StgAmb_Update08(void) {
    StgAmb_SetBgmVolume(0x50);
}


void StgAmb_Update09(void) {
    StgAmb_SetBgmVolume(0x80);
}


void StgAmb_Update10(void) {
    static const StgAmbPath sPath = { {
        { (-0xf6b333p-14f), 0x0p0f, (-0xc78000p-16f), 0x800000p-23f }, { (-0xa32000p-14f), 0x0p0f, (-0xc93333p-17f), 0x800000p-23f },
        { (-0xce6666p-15f), 0x0p0f, 0xae6666p-16f, 0x800000p-23f }, { (-0xa89eb8p-17f), 0x0p0f, 0x9a0cccp-15f, 0x800000p-23f },
        { 0x8e747ap-15f, 0x0p0f, 0x989999p-15f, 0x800000p-23f }, { 0x895d70p-14f, 0x0p0f, 0xc59999p-17f, 0x800000p-23f },
        { 0xc66ae1p-14f, 0x0p0f, (-0x8b8000p-16f), 0x800000p-23f }, { 0xfe6000p-14f, 0x0p0f, (-0xa5b333p-15f), 0x800000p-23f },
    } };
    Mtx44 m;
    StgAmbPath pts;
    Vec4 pos;
    f32 h[4];
    StgAmb * __ptr32 __uptr amb = &gStgAmb;
    View * __ptr32 __uptr view = gBtlCamView;
    f32 k;
    f32 best;
    f32 d;
    s32 i;

    if (amb->timer == 0) {
        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
    }
    amb->timer--;
    if (amb->timer <= 0) {
        s32 vol;
        s32 pan;

        amb->timer = Rand_IntRange(0, 0xFFFF) % 90 + 90;
        vol = Rand_IntRange(0x3F, 0x7F);
        pan = Rand_IntRange(-15, 15);
        StgAmb_PlaySe(8, 10, vol >> 2, pan, 0);
    }
    if (view != 0) {
        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            k = StgAmb_Falloff(h[0] - m.m[3][1], 0xa00000p-19f, 0xb40000p-16f);
        } else {
            k = StgAmb_Falloff(m.m[3][1] - h[0], 0xa00000p-19f, 0xfa0000p-16f);
        }
        pts = sPath;
        best = 0x0p0f;
        Vec4_Copy(&pos, (Vec4 * __ptr32 __uptr )m.m[3]);
        pos.y = 0x0p0f;
        for (i = 0; i < 8; i++) {
            d = Vec3_Dist(&pts.p[i], &pos);
            if (i == 0) {
                best = d;
            } else if (d < best) {
                best = d;
            }
        }
        k *= StgAmb_Falloff(best, 0x8c0000p-15f, 0x898000p-14f);
        StgAmb_SetBgmVolume((s32)(k * 0xa00000p-17f));
    }
}


void StgAmb_Update11(void) {
    Mtx44 m;
    f32 h[4];
    View * __ptr32 __uptr view = gBtlCamView;

    if (view != 0) {
        f32 x;

        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            x = h[0] - m.m[3][1];
        } else {
            x = m.m[3][1] - h[0];
        }
        StgAmb_SetBgmVolume((s32)(StgAmb_Falloff(x, 0xa00000p-19f, 0x960000p-16f) * 0x800000p-16f));
    }
}


void StgAmb_Update12(void) {
    Mtx44 m;
    f32 h[4];
    View * __ptr32 __uptr view = gBtlCamView;

    if (view != 0) {
        f32 x;

        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            x = h[0] - m.m[3][1];
        } else {
            x = m.m[3][1] - h[0];
        }
        StgAmb_SetBgmVolume((s32)(StgAmb_Falloff(x, 0xa00000p-19f, 0x960000p-15f) * 0xc00000p-17f));
    }
}


void StgAmb_Update13(void) {
    StgAmb_SetBgmVolume(0);
}


void StgAmb_Update14(void) {
    Mtx44 m;
    f32 h[4];
    View * __ptr32 __uptr view = gBtlCamView;

    if (view != 0) {
        f32 x;

        Mtx_InverseRT(&m, &view->world2view2);
        BtlStage_GetWaterLevel(h);
        if (m.m[3][1] < h[0]) {
            x = h[0] - m.m[3][1];
        } else {
            x = m.m[3][1] - h[0];
        }
        StgAmb_SetBgmVolume((s32)(StgAmb_Falloff(x, 0xa00000p-19f, 0x960000p-13f) * 0xc00000p-17f));
    }
}


void StgAmb_Update15(void) {
    StgAmb * __ptr32 __uptr amb = &gStgAmb;

    if (amb->timer == 0) {
        amb->timer = Rand_IntRange(0, 0x10000) % 90 + 90;
    }
    amb->timer--;
    if (amb->timer <= 0) {
        s32 vol;
        s32 pan;

        amb->timer = Rand_IntRange(0, 0x10000) % 90 + 90;
        vol = Rand_IntRange(0x5F, 0x7F);
        pan = Rand_IntRange(-15, 15);
        StgAmb_PlaySe(8, 10, vol, pan, 0);
    }
    StgAmb_SetBgmVolume(0x60);
}


void StgAmb_Update16(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update17(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update18(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update19(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update20(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update21(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Update22(void) {
    StgAmb_SetBgmVolume(0x7F);
}


void StgAmb_Start(void) {
    s32 id;

    memset(&gStgAmb, 0, sizeof(StgAmb));
    gStgAmb.bgmScale = 0x800000p-23f;
    gStgAmb.seScale = 0x800000p-23f;
    id = BtlStage_GetId();
    switch (id) {
    case 0:
    case 23:
    case 24:
        gStgAmb.update = StgAmb_Update00;
        break;
    case 1:
    case 25:
    case 26:
        gStgAmb.update = StgAmb_Update01;
        break;
    case 2:
        gStgAmb.update = StgAmb_Update02;
        break;
    case 3:
        gStgAmb.update = StgAmb_Update03;
        break;
    case 4:
    case 27:
        gStgAmb.update = StgAmb_Update04;
        break;
    case 5:
        gStgAmb.update = StgAmb_Update05;
        break;
    case 6:
    case 28:
        gStgAmb.update = StgAmb_Update06;
        break;
    case 7:
        gStgAmb.update = StgAmb_Update07;
        break;
    case 8:
        gStgAmb.update = StgAmb_Update08;
        break;
    case 9:
    case 29:
    case 30:
        gStgAmb.update = StgAmb_Update09;
        break;
    case 10:
        gStgAmb.update = StgAmb_Update10;
        break;
    case 11:
        gStgAmb.update = StgAmb_Update11;
        break;
    case 12:
        gStgAmb.update = StgAmb_Update12;
        break;
    case 13:
        gStgAmb.update = StgAmb_Update13;
        break;
    case 14:
        gStgAmb.update = StgAmb_Update14;
        break;
    case 15:
        gStgAmb.update = StgAmb_Update15;
        break;
    case 16:
        gStgAmb.update = StgAmb_Update16;
        break;
    case 17:
        gStgAmb.update = StgAmb_Update17;
        break;
    case 18:
        gStgAmb.update = StgAmb_Update18;
        break;
    case 19:
        gStgAmb.update = StgAmb_Update19;
        break;
    case 20:
        gStgAmb.update = StgAmb_Update20;
        break;
    case 21:
        gStgAmb.update = StgAmb_Update21;
        break;
    case 22:
        gStgAmb.update = StgAmb_Update22;
        break;
    }
    MapBgm_Play(id + 0x10BA4);
    StgAmb_SetBgmVolume(0);
}


void StgAmb_Update(void) {
    if (gStgAmb.update != 0) {
        ((__typeof__(*(gStgAmb.update)) *)(gStgAmb.update))();
    }
}


void StgAmb_Stop(void) {
    StgAmb_SetBgmVolume(0);
    MapBgm_Stop();
}


void StgAmb_Term(void) {
    gStgAmb.update = 0;
    StgAmb_SetBgmVolume(0);
    MapBgm_Stop();
}


void StgAmb_Init(void) {
    StgAmb_Start();
}


void StgAmb_SetBgmScale(f32 scale) {
    gStgAmb.bgmScale = scale;
}


void StgAmb_SetSeScale(f32 scale) {
    gStgAmb.seScale = scale;
}


void ScrXfade_AllocBuffers(void) {
    if (gScrXfade->buf[0] == 0) {
        gScrXfade->buf[0] = Heap_Alloc(0x60090, 0x20, 0, 2);
        gScrXfade->buf[1] = Heap_Alloc(0x60090, 0x20, 0, 2);
    }
}


void ScrXfade_FreeBuffers(void) {
    if (gScrXfade->buf[0] != 0) {
        Heap_Free(gScrXfade->buf[0]);
        Heap_Free(gScrXfade->buf[1]);
        gScrXfade->buf[0] = 0;
        gScrXfade->buf[1] = 0;
    }
}


void ScrXfade_Capture(void) {
    s32 fbp = 0xE00;

    if (!(gGfx.frame & 1)) {
        fbp = 0;
    }
    sceGsSyncPath(0, 0);
    ScrXfade_StoreHalf(fbp, 0x200, 0xE0, 0);
    ScrXfade_StoreHalf(fbp + 0x700, 0x200, 0xE0, 1);
}


void ScrXfade_StoreHalf(s16 sbp, u16 w, u16 h, s32 index) {
    u8 si[0x70];
    ScrXfade * __ptr32 __uptr xf = gScrXfade;
    u64 * __ptr32 __uptr p = xf->buf[index];
    u8 * __ptr32 __uptr e = (u8 * __ptr32 __uptr )xf + index * sizeof(ScrXfadeChain);
    u32 * __ptr32 __uptr tag = (u32 * __ptr32 __uptr )(e + 0x10);
    s32 qwc;

    sceGsSetDefStoreImage(si, sbp, w >> 6, 1, 0, 0, w, h);
    FlushCache(0);
    sceGsExecStoreImage(si, (u8 * __ptr32 __uptr )p + 0x70);
    sceGsSyncPath(0, 0);
    Dbg_AfterStoreImage();
    qwc = w * h * 3 / 16;
    tag[0] = (qwc + 9) | 0x30000000;
    tag[1] = (u32)p;
    tag[2] = 0;
    tag[3] = 0;
    tag = (u32 * __ptr32 __uptr )(e + 0x20);
    tag[0] = 0x70000000;
    tag[1] = 0;
    tag[2] = 0;
    tag[3] = 0;
    ((u32 * __ptr32 __uptr )p)[3] = (qwc + 8) | 0x50000000;
    ((u32 * __ptr32 __uptr )p)[0] = 0;
    ((u32 * __ptr32 __uptr )p)[1] = 0;
    ((u32 * __ptr32 __uptr )p)[2] = 0;
    p += 2;
    p[0] = ((u64)(4) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[1] = 0x50;
    p[0] = 0;
    p += 2;
    p[1] = 0x51;
    p[0] = 0;
    p += 2;
    p[0] = (u64)w | ((u64)h << 32);
    p[1] = 0x52;
    p += 2;
    p[1] = 0x53;
    p[0] = 0;
    p += 2;
    p[0] = (u64)(u32)(qwc | 0x8000) | (2ULL << 58);
    p[1] = 0;
    p += 2;
    p += qwc * 2;
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[1] = 0x3F;
    p[0] = 0;
}


void ScrXfade_Draw(s32 unused, s32 tbp, u8 alpha) {
    u64 * __ptr32 __uptr p;
    s32 i;
    s32 dbp;
    s32 bw;
    s32 w, h;


    w = 0x200;
    h = 0xE0;
    dbp = 0;
    bw = w >> 6;
    for (i = 0; i < 2; i++) {
        switch (i) {
        case 0:
            dbp = tbp;
            break;
        case 1:
            dbp = tbp + w * h / 64;
            break;
        }
        gScrXfade->buf[i][4] = ((u64)dbp << 32) | ((u64)bw << 48) | 0x0100000001000000ULL;
        Dma_AddData(&gScrXfade->chain[i], 0x10);
    }
    p = Dma_BeginDirect();
    Gfx_PutDefaultEnv((GsQword * __ptr32 __uptr * __ptr32 __uptr )&p);
    p[0] = ((u64)(5) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = (u64)(u32)tbp | ((u64)bw << 14) | (0xA641ULL << 20);
    p[1] = 0x06;
    p += 2;
    Dma_PutTexStrips((GsQword * __ptr32 __uptr * __ptr32 __uptr )&p, 0, 0, 0x200, 0x1C0, 0, 0, 0, 0, 0x200, 0x1C0, 8, 8, (alpha << 24) | 0x808080, 1);
    Dma_EndDirect(p);
}


void ScrXfade_Init(void) {
    gScrXfade = Heap_Alloc(sizeof(ScrXfade), 0x20, 0, 2);
    memset(gScrXfade, 0, sizeof(ScrXfade));
    ScrXfade_Reset();
}


void ScrXfade_Term(void) {
    if (gScrXfade != 0) {
        ScrXfade_FreeBuffers();
        Heap_Free(gScrXfade);
        gScrXfade = 0;
    }
}


void ScrXfade_Reset(void) {
    gScrXfade->alpha = 0;
    gScrXfade->request = 0;
    Ramp_Stop(&gScrXfade->ramp);
    ScrXfade_FreeBuffers();
}


void ScrXfade_Update(void) {
    if (!(Battle_GetWork()->flags & 0x100)) {
        if (Ramp_Step(&gScrXfade->ramp)) {
            gScrXfade->alpha = 0;
            gScrXfade->request = 0;
            ScrXfade_FreeBuffers();
        } else {
            gScrXfade->alpha = 0x800000p-16f - gScrXfade->ramp.value * 0x800000p-16f;
        }
    }
    if (gScrXfade->alpha != 0) {
        ScrXfade_Draw(0, 0x1C00, gScrXfade->alpha);
    }
}


void ScrXfade_PostDraw(void) {
    if (gScrXfade->request == 1) {
        ScrXfade_AllocBuffers();
        ScrXfade_Capture();
        gScrXfade->request = 0;
    }
}


void ScrXfade_Start(s32 request, f32 seconds) {
    Ramp_Start(&gScrXfade->ramp, seconds, 0x0p0f, 0x800000p-23f);
    gScrXfade->request = request;
}


void ScrXfade_RequestCapture(void) {
    gScrXfade->request = 1;
}


s32 ScrXfade_IsActive(void) {
    return gScrXfade->alpha != 0;
}



void ScrWarp_BeginPacket(u64 * __ptr32 __uptr *pp, s32 x0, s32 x1, s32 w, s32 h, s32 tw, s32 th) {
    *pp = Dma_BeginDirect();
    Gfx_PutDefaultEnv((GsQword * __ptr32 __uptr * __ptr32 __uptr )pp);
    (*pp)[0] = ((u64)(7) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    (*pp)[1] = 0xE;
    *pp += 2;
    (*pp)[0] = 0x30000;
    (*pp)[1] = 0x47;
    *pp += 2;
    (*pp)[0] = ((u64)(0) | ((u64)(tw - 1) << 16) | ((u64)(0) << 32) | ((u64)(th - 1) << 48));
    (*pp)[1] = 0x40;
    *pp += 2;
    (*pp)[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    (*pp)[1] = 0x4E;
    *pp += 2;
    (*pp)[0] = ((u64)(0x150) | ((u64)(4) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32));
    (*pp)[1] = 0x4C;
    *pp += 2;
    (*pp)[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(x0) << 4) | ((u64)(x1 - 1) << 14) | ((u64)(0) << 24) | ((u64)(h - 1) << 34));
    (*pp)[1] = 0x08;
    *pp += 2;
    (*pp)[0] = 0x60;
    (*pp)[1] = 0x14;
    *pp += 2;
    (*pp)[0] = !(gGfx.frame & 1) ? 0x264020E00ULL : 0x264020000ULL;
    (*pp)[1] = 0x06;
    *pp += 2;
    Dma_PutTexStrips((GsQword * __ptr32 __uptr * __ptr32 __uptr )pp, 0, 0, tw, th, 0, 0, x0, 0, w + x0, h, 8, 8, 0x80808080, 0);
    (*pp)[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    (*pp)[1] = 0xE;
    *pp += 2;
    (*pp)[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    (*pp)[1] = 0x4C;
    *pp += 2;
    (*pp)[0] = ((u64)(x0) | ((u64)(x1 - 1) << 16) | ((u64)(0) << 32) | ((u64)(h - 1) << 48));
    (*pp)[1] = 0x40;
    *pp += 2;
    (*pp)[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(tw - 1) << 14) | ((u64)(0) << 24) | ((u64)(th - 1) << 34));
    (*pp)[1] = 0x08;
    *pp += 2;
    (*pp)[0] = 0x220012A00ULL;
    (*pp)[1] = 0x06;
    *pp += 2;
}


void ScrWarp_EndPacket(u64 * __ptr32 __uptr *pp) {
    Dma_EndDirect((*pp));
}


void ScrWarp_BeginStrip(u64 * __ptr32 __uptr *pp, s32 count) {
    (*pp)[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    (*pp)[1] = 0xE;
    (*pp) += 2;
    (*pp)[0] = 0x15C;
    (*pp)[1] = 0x00;
    (*pp) += 2;
    (*pp)[0] = ((u64)(count) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    (*pp)[1] = 0x531F;
    (*pp) += 2;
}


void ScrWarp_EndStrip(u64 * __ptr32 __uptr *pp) {
}


void ScrWarp_PutVertex(u64 * __ptr32 __uptr *pp, s32 x, s32 y, s32 u, s32 v, s32 rgba) {
    (*pp)[0] = 0;
    (*pp)[1] = (u64)rgba | (0x3F800000ULL << 32);
    (*pp) += 2;
    (*pp)[0] = ((u64)(u << 4) | ((u64)(v << 4) << 16));
    (*pp)[1] = ((u64)((x << 4) + 0x7000) | ((u64)((y << 4) + 0x7200) << 16));
    (*pp) += 2;
}


ScrWarpObj *ScrWarp_Alloc(s32 view) {
    ScrWarp * __ptr32 __uptr mgr = gScrWarp;
    ScrWarpObj * __ptr32 __uptr found = 0;
    ScrWarpObj * __ptr32 __uptr o;
    s32 i;

    o = mgr->objs;
    for (i = 0; i < 10; i++, o++) {
        if (o->flags == 0) {
            found = o;
            break;
        }
    }
    if (found != 0) {
        if (view == 0) {
            mgr->count[0]++;
        } else {
            mgr->count[1]++;
        }
    }
    return found;
}


void ScrWarp_Free(ScrWarpObj *o) {
    o->flags = 0;
    if (o->view == 0) {
        gScrWarp->count[0]--;
    } else {
        gScrWarp->count[1]--;
    }
}


s32 ScrWarp_IsOnScreen(Vec4 *screen) {
    if (screen->z <= 0x0p0f) {
        return 0;
    }
    if (0x900000p-12f <= screen->x) {
        return 0;
    }
    if (screen->x <= 0xe00000p-13f) {
        return 0;
    }
    if (0x8e0000p-12f <= screen->y) {
        return 0;
    }
    if (screen->y <= 0xe40000p-13f) {
        return 0;
    }
    return 1;
}


void ScrWarp_Step(ScrWarpObj *o) {
    f32 r0;
    f32 r1;
    f32 r2;
    f32 rj;
    f32 * __ptr32 __uptr dir;
    s32 i;

    o->life -= 0x800000p-23f;
    if (o->life <= 0x0p0f) {
        ScrWarp_Free(o);
        return;
    }
    if (0x960000p-14f < o->radius) {
        ScrWarp_Free(o);
        return;
    }
    r0 = o->radius + o->speed;
    o->radius = r0;
    r2 = r0 + o->width;
    r1 = r0 + o->width * 0x800000p-24f;
    dir = gScrWarp->dir[0];
    for (i = 0; i < 20; i++, dir += 2) {
        o->uv[i][0][0] = (o->screen.x + dir[0] * r0) * 0x800000p-24f;
        o->uv[i][0][1] = (o->screen.y + dir[1] * r0) * 0x800000p-24f;
        o->uv[i][1][0] = (o->screen.x + dir[0] * r1) * 0x800000p-24f;
        o->uv[i][1][1] = (o->screen.y + dir[1] * r1) * 0x800000p-24f;
        o->uv[i][2][0] = (o->screen.x + dir[0] * r2) * 0x800000p-24f;
        o->uv[i][2][1] = (o->screen.y + dir[1] * r2) * 0x800000p-24f;
        rj = r0 + o->width * o->jitter[i];
        o->xy[i][0][0] = o->cx + dir[0] * r0;
        o->xy[i][0][1] = o->cy + dir[1] * r0;
        o->xy[i][1][0] = o->cx + dir[0] * rj;
        o->xy[i][1][1] = o->cy + dir[1] * rj;
        o->xy[i][2][0] = o->cx + dir[0] * r2;
        o->xy[i][2][1] = o->cy + dir[1] * r2;
        if (o->uv[i][0][0] < 0x800000p-22f) {
            o->uv[i][0][0] = 0x800000p-22f;
        }
        if (o->uv[i][0][1] < 0x0p0f) {
            o->uv[i][0][1] = 0x0p0f;
        }
        if (o->uv[i][1][0] < 0x800000p-22f) {
            o->uv[i][1][0] = 0x800000p-22f;
        }
        if (o->uv[i][1][1] < 0x0p0f) {
            o->uv[i][1][1] = 0x0p0f;
        }
        if (o->uv[i][2][0] < 0x800000p-22f) {
            o->uv[i][2][0] = 0x800000p-22f;
        }
        if (o->uv[i][2][1] < 0x0p0f) {
            o->uv[i][2][1] = 0x0p0f;
        }
    }
    o->speed += o->speedAcc;
    o->width += o->widthVel;
    if (o->life <= 0xc00000p-21f) {
        o->alpha += o->alphaVel;
        if (o->alpha < 0x0p0f) {
            o->alpha = 0x0p0f;
        }
    }
}


void ScrWarp_Draw(s32 split, s32 view) {
    s32 alpha[3];
    u64 * __ptr32 __uptr p;
    ScrWarpObj * __ptr32 __uptr o;
    s32 x0;
    s32 x1;
    s32 w;
    s32 tw;
    s32 left;
    s32 rgb;
    s32 j;
    s32 jn;
    s32 k;
    s32 m;
    s32 j1 = 0;
    s32 n;

    x0 = 0;
    w = 0x200;
    tw = 0x100;
    x1 = 0x200;
    if (split) {
        w /= 2;
        x0 = w;
        tw /= 2;
        if (view != 1) {
            x0 -= w;
        }
        x1 = x0 + w;
    }
    ScrWarp_BeginPacket(&p, x0, x1, w, 0x1C0, tw, 0xE0);
    o = gScrWarp->objs;
    for (left = 10 - 1; left >= 0; left--, o++) {
        if (o->flags == 0) {
            continue;
        }
        if (split != 0 && o->view != view) {
            continue;
        }
        j = 0;
        n = 20;
        rgb = 0x808080;
        alpha[1] = o->alpha * 0xff0000p-16f;
        alpha[0] = alpha[1] / 8;
        alpha[2] = alpha[1] / 8;
        for (; j < 2; j++) {
            jn = j + 1;
            ScrWarp_BeginStrip(&p, (20 + 1) * 2);
            for (k = 0; k < 20 + 1; k++) {
                s32 * __ptr32 __uptr a0 = &alpha[j];
                s32 * __ptr32 __uptr a1 = &alpha[jn];
                j1 = jn;

                m = k % n;
                ScrWarp_PutVertex(&p, o->xy[m][j][0], o->xy[m][j][1], o->uv[m][j][0], o->uv[m][j][1],
                                  (*a0 << 24) | rgb);
                ScrWarp_PutVertex(&p, o->xy[m][j1][0], o->xy[m][j1][1], o->uv[m][j1][0], o->uv[m][j1][1],
                                  (*a1 << 24) | rgb);
            }
            ScrWarp_EndStrip(&p);
        }
    }
    ScrWarp_EndPacket(&p);
}


void ScrWarp_Init(void) {
    s32 i;
    f32 a;

    gScrWarp = Heap_Alloc(sizeof(ScrWarp), 0x20, 0, 2);
    memset(gScrWarp, 0, sizeof(ScrWarp));
    a = (-0xc90fdap-22f);
    gScrWarp->objs = Heap_Alloc(10 * sizeof(ScrWarpObj), 0x20, 0, 2);
    memset(gScrWarp->objs, 0, 10 * sizeof(ScrWarpObj));
    for (i = 0; i < 20; i++) {
        gScrWarp->dir[i][0] = Mathf_Sin(a);
        gScrWarp->dir[i][1] = Mathf_Cos(a);
        a += 0xa0d97bp-25f;
        if (0xc90fdap-22f <= a) {
            a -= 0xc90fdap-21f;
        }
    }
}


void ScrWarp_Term(void) {
    if (gScrWarp != 0) {
        Heap_Free(gScrWarp->objs);
        Heap_Free(gScrWarp);
        gScrWarp = 0;
    }
}


void ScrWarp_Reset(void) {
    ScrWarpObj * __ptr32 __uptr o = gScrWarp->objs;
    s32 i;

    for (i = 0; i < 10; i++, o++) {
        o->flags = 0;
    }
    gScrWarp->count[0] = 0;
    gScrWarp->count[1] = 0;
}


void ScrWarp_UpdateAll(void) {
    Mtx44 m;
    Vec4 v;
    ScrWarpObj * __ptr32 __uptr o = gScrWarp->objs;
    s32 i;
    f32 x;
    f32 y;

    for (i = 0; i < 10; i++, o++) {
        if (o->flags == 0) {
            continue;
        }
        if (!(o->flags & 2)) {
            if (Battle_IsSplitScreen() && !BtlScene_IsSingleView()) {
                Mtx_Copy(&m, &gBtlCam->views[o->view].view.world2screen);
            } else {
                Vu0Screen_StoreMtx(&m);
            }
            Mtx_ProjectInt(&v, &m, &o->pos);
            IVec4_ToFloat(&o->screen, &v);
            if (!ScrWarp_IsOnScreen(&o->screen)) {
                ScrWarp_Free(o);
                continue;
            }
            o->screen.x -= 0xe00000p-13f;
            y = o->screen.y - 0xe40000p-13f;
            o->screen.y = y;
            x = o->screen.x;
            o->cy = y;
            o->cx = x;
            if (Battle_IsSplitScreen() && !BtlScene_IsSingleView() && o->view == 1) {
                o->screen.x -= 0x800000p-15f;
            }
            o->flags |= 2;
        }
        ScrWarp_Step(o);
    }
}


void ScrWarp_DrawAll(void) {
    if (!Battle_IsSplitScreen() || BtlScene_IsSingleView()) {
        ScrWarp_Draw(0, 0);
    } else {
        if (gScrWarp->count[0] > 0) {
            ScrWarp_Draw(1, 0);
        }
        if (gScrWarp->count[1] > 0) {
            ScrWarp_Draw(1, 1);
        }
    }
}


void ScrWarp_Update(void) {
    if (gScrWarp->count[0] > 0 || gScrWarp->count[1] > 0) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            ScrWarp_UpdateAll();
        }
        ScrWarp_DrawAll();
    }
}




s32 ScrWarp_Spawn(s32 view, Vec4 *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter) {
    ScrWarpObj * __ptr32 __uptr o = ScrWarp_Alloc(view);
    s32 i;
    f32 base;

    if (o == 0) {
        return 0;
    }
    o->view = view;
    o->flags |= 1;
    o->life = seconds * 0xf00000p-19f;
    Vec4_Copy(&o->pos, pos);
    o->radius = radius;
    o->alpha = 0x808080p-24f;
    o->alphaVel = (-0xab5600p-27f);
    o->width = width;
    o->speed = speed;
    o->speedAcc = -(speed * 0x999999p-25f / o->life);
    o->widthVel = width * 0xccccccp-22f / o->life;
    base = 0x800000p-24f - jitter * 0x800000p-24f;
    for (i = 0; i < 20; i++) {
        o->jitter[i] = base + Rand_Float01() * jitter;
    }
    return 1;
}


void StgFog_SetupTex(StgFog *tone, u16 arg) {
    GfxClut_InitPacket(tone, arg);
    tone->clut = tone->clutSrc;
}


void StgFog_BuildClut(StgFog *tone, StgFogPoint *pts, s32 clearLast, f32 scale) {
    f32 curve[256];
    u8 * __ptr32 __uptr clut = tone->clut;
    s32 i;

    memset(curve, 0, sizeof(curve));
    StgCurve_Build(pts, curve);
    for (i = 0; i < 256; i++) {
        s32 idx = (i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1);

        clut[(idx << 2) + 0] = 0;
        clut[(idx << 2) + 1] = 0;
        clut[(idx << 2) + 2] = 0;
        clut[(idx << 2) + 3] = (u32)(curve[i] * 0x800000p-16f * scale);
    }
    if (clearLast) {
        clut[0x3FC] = 0;
        clut[0x3FD] = 0;
        clut[0x3FE] = 0;
        clut[0x3FF] = 0;
    }
}


void StgFog_Init(u16 arg) {
    gStgFog = Heap_Alloc(sizeof(StgFog), 0x20, 0, 2);
    memset(gStgFog, 0, sizeof(StgFog));
    StgFog_SetupTex(gStgFog, arg);
    StgFog_ResetColor();
}


void StgFog_Term(void) {
    if (gStgFog != 0) {
        Heap_Free(gStgFog);
        gStgFog = 0;
    }
}


void StgFog_ResetColor(void) {
    gStgFog->color = 0x80808080;
}
# 1629 "/src/src/battle/stg_b.c"
void StgFog_Draw(void) {
    StgFog * __ptr32 __uptr tone = gStgFog;
    u64 * __ptr32 __uptr p;
    s32 width = 0x200;
    s32 half = 0x100;
    s32 srcH = 0x1C0;
    s32 h = 0xE0;

    Dma_AddData(tone->load, 0x10);
    Dma_AddTexFlush();
    Dma_AddFrame(!(gGfx.frame & 1) ? 0x70 : 0, 8, 0xFFFFFF);
    Dma_AddZbuf(0xE0, 1);
    GfxPost_DrawDepthClut(0, 0x1C00, tone->cbp, (0x80ULL << 32) | 0x48);
    Dma_AddZbuf(0xE0, 0);
    {
        u32 tbp[2] = { 0x2A00, 0x2D80 };
        u32 fbp[2] = { 0x150, 0x16C };
        s32 tw;
        s32 th;
        u64 fbw = 4;

        tw = Tex_Log2Size(0x100);
        th = Tex_Log2Size(0xE0);

        p = Dma_BeginDirect();
        Gfx_PutDefaultEnv((GsQword * __ptr32 __uptr * __ptr32 __uptr )&p);
        p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = (u64)fbp[0] | (fbw << 16);
        p[1] = 0x4C;
        p += 2;
        p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
        p[1] = 0x4E;
        p += 2;
        p[0] = 0x30000;
        p[1] = 0x47;
        p += 2;
        p[0] = !(gGfx.frame & 1) ? 0xA64020E00ULL : 0xA64020000ULL;
        p[1] = 0x06;
        p += 2;
        Dma_PutTexStrips((GsQword * __ptr32 __uptr * __ptr32 __uptr )&p, 0, 0, half, h, 0, 0, 0, 0, width, srcH, 0, 0, 0x80808080, 1);
        p[0] = ((u64)(3) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = !(gGfx.frame & 1) ? 0xFF00000000080070ULL : 0xFF00000000080000ULL;
        p[1] = 0x4C;
        p += 2;
        p[0] = (0x80ULL << 32) | 0x54;
        p[1] = 0x42;
        p += 2;
        p[0] = (u64)tbp[0] | (fbw << 14) | ((u64)tw << 26) | ((u64)th << 30);
        p[1] = 0x06;
        p += 2;
        Dma_PutTexStrips((GsQword * __ptr32 __uptr * __ptr32 __uptr )&p, 0, 0, width, srcH, 0, 0, 0, 0, half, h, 8, 8, 0x80808080, 1);
        Dma_EndDirect(p);
    }
}


void StgFog_SetParams(StgFogParams *prm) {
    u8 * __ptr32 __uptr pt = prm->pt;

    if (prm == 0) {
        gStgFog->clearLast = 1;
        Vec4_Set(&gStgFog->pt[0].v, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        Vec4_Set(&gStgFog->pt[1].v, 0xde0000p-16f, 0x0p0f, 0xb80000p-19f, 0x800000p-23f);
        Vec4_Set(&gStgFog->pt[2].v, 0xff0000p-16f, 0x0p0f, 0xff0000p-16f, 0x800000p-23f);
    } else {
        gStgFog->clearLast = (prm->flags >> 1) & 1;
        Vec4_Set(&gStgFog->pt[0].v, pt[0], 0x0p0f, pt[1], 0x800000p-23f);
        Vec4_Set(&gStgFog->pt[1].v, pt[2], 0x0p0f, pt[3], 0x800000p-23f);
        Vec4_Set(&gStgFog->pt[2].v, pt[4], 0x0p0f, pt[5], 0x800000p-23f);
    }
    StgFog_BuildClut(gStgFog, gStgFog->pt, gStgFog->clearLast, 0x800000p-23f);
}
