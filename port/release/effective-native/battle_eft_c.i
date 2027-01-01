# 1 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c"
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
# 1 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
# 1 "include/battle/eft_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_c.h" 2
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
# 6 "include/battle/eft_c.h" 2
# 42 "include/battle/eft_c.h"
typedef struct EftVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(16))) EftVec;


typedef f32 EftFVec[4] __attribute__((aligned(16)));


typedef struct EftTask {
               u8 flags;
               u8 unk4[0x24];
               struct EftTaskClass * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTask;

typedef struct EftTaskClass {
               void (* __ptr32 __uptr update)(EftTask *task);
               void (* __ptr32 __uptr init)(EftTask *task, void *arg);
               void (* __ptr32 __uptr term)(EftTask *task);
               void (* __ptr32 __uptr postUpdate)(EftTask *task);
               void (* __ptr32 __uptr reset)(EftTask *task);
               void (* __ptr32 __uptr draw)(EftTask *task);
} EftTaskClass;



typedef struct EftGeyserView {
               u8 unk0[0x70];
               Vec4 pos;
               u8 unk80[0x30];
               f32 unkB0;
               f32 unkB4;
               u8 unkB8[0x34];
               s32 smoke;
               s32 steam;
} EftGeyserView;


typedef struct EftGeyserSmokeArg {
               EftVec pos;
               EftVec colorA;
               EftVec colorB;
               f32 unk30;
               f32 unk34;
               f32 unk38;
               f32 unk3C;
               s32 unk40;
               s32 unk44;
               s32 unk48;
               s32 unk4C;
} EftGeyserSmokeArg;


typedef struct EftGeyserSteamArg {
               EftVec pos;
               EftVec unk10;
               EftVec color;
               f32 unk30;
               f32 gravity;
               f32 unk38;
               s32 unk3C;
               f32 unk40;
               f32 unk44;
               f32 unk48;
               f32 unk4C;
               s32 unk50;
               s32 unk54[3];
} EftGeyserSteamArg;






typedef struct EftWeatherPtcl {
               Vec4 pos;
               Vec4 vel;
               Vec4 color;
               s32 wrap;
               s32 tex;
               s32 unk38[2];
} EftWeatherPtcl;


typedef struct EftTexEntry {
               u64 tex0;
               struct EftTexDef * __ptr32 __uptr def;
               s32 unkC;
} EftTexEntry;

typedef struct EftTexTbl {
                EftTexEntry tex[32];
                s32 count;
                s32 unk204;
} EftTexTbl;


typedef struct EftWeatherView {
               Vec4 camPos[2];
               s32 moveCnt[2];
} EftWeatherView;

typedef struct EftWeather {
                void * __ptr32 __uptr list;
                s32 unk4;
                EftTexTbl tex;
                s32 color[4];
                Vec4 wind;
                Vec4 windNow;
                EftWeatherView view;
                u8 unk268[0x38];
                s32 angle;
                s32 count;
                s32 flags;
                f32 size;
                s32 enabled;
                s32 unk2B4[3];
} EftWeather;


typedef struct StgWeatherRec {
               f32 wind[3];
               f32 size;
               s32 flags;
               u16 ptclFlags;
               u16 count;
} StgWeatherRec;






typedef struct EftStage {
               void * __ptr32 __uptr list;
               void * __ptr32 __uptr task;
               s32 flags;
               s32 unkC;
               EftTexEntry sprite;
               u8 unk20[0x38];
} EftStage;

typedef struct EftStageKind {
               EftTaskClass * __ptr32 __uptr cls;
               s32 kind;
} EftStageKind;




typedef struct EftSurfTex {
               s32 ofs0;
               s32 ofs4;
               u8 unk8[0x20];
               u64 tex0;
               u64 unk30;
               s32 ptr0;
               s32 ptr4;
} EftSurfTex;
# 217 "include/battle/eft_c.h"
typedef struct EftSurfMesh {
               s32 tex;
               s32 triCount;
               struct EftSurfTri * __ptr32 __uptr tris;
               f32 du;
               f32 dv;
               f32 u;
               f32 v;
               s32 zBias;
               s32 flags;
               s32 unk24[3];
               Vec4 boxMin;
               Vec4 boxMax;
               Vec4 center;
} EftSurfMesh;

typedef struct EftSurfVtx {
               EftFVec pos;
               EftFVec st;
               EftFVec color;
} EftSurfVtx;


typedef struct EftScreenPos {
               s32 x;
               s32 y;
               s32 z;
               s32 w;
} EftScreenPos;

typedef struct EftSurfTri {
               EftSurfVtx v[3];
} EftSurfTri;

typedef struct EftSurfFile {
               s32 unk0;
               s32 version;
               s32 unk8;
               s32 unkC;
               s32 texCount;
               EftSurfTex * __ptr32 __uptr texs;
               s32 meshCount;
               EftSurfMesh * __ptr32 __uptr meshes;
} EftSurfFile;



typedef struct EftSurfParam {
               f32 colorA[4];
               f32 colorB[4];
               Vec4 lightDir;
               f32 unk30;
               s32 animSpeed;
               f32 fadeDist;
               f32 unk3C;
} EftSurfParam;


typedef struct StgSurfRec {
               f32 lightDir[3];
               f32 unkC;
               f32 fadeDist;
               u16 animSpeed;
               u8 unk16;
               u8 colorA[4];
               u8 colorB[4];
} StgSurfRec;



typedef struct EftSurfClut {
               u32 color[0x100];
} EftSurfClut;


typedef struct EftSurfBuf {
                u8 unk0[0x490];
                EftSurfClut * __ptr32 __uptr clut;
                u8 unk494[0x2C];
} EftSurfBuf;

typedef struct EftTexData {
               u8 unk0[0x60];
               EftSurfClut clut;
} EftTexData;

typedef struct EftTexDef {
               u8 unk0[0x3C];
               EftTexData * __ptr32 __uptr data;
} EftTexDef;


typedef struct EftSurfTexTbl {
                EftTexEntry tex[34];
                s32 count;
                s32 unk224;
} EftSurfTexTbl;







typedef struct EftSurfRt {
                 EftSurfBuf buf[3];
                 Vec4 light;
                 EftSurfTexTbl tex;
                 EftTexEntry * __ptr32 __uptr texTbl;
                 s32 unk107C;
                 EftSurfParam param;
                 Mtx44 frame;
                 s32 animFrame;
                 s32 animCount;
                 s32 texA;
                 s32 texB;
                 s32 flip;
                 s32 flags;
                 f32 animAcc;
} EftSurfRt;

typedef struct EftSurfSlot {
               u64 unk0;
               EftSurfTex * __ptr32 __uptr def;
               s32 unkC;
} EftSurfSlot;

typedef struct EftSurf {
                 EftSurfParam * __ptr32 __uptr param;
                 EftSurfFile * __ptr32 __uptr file;
                 union {
        struct {
                         s32 size;
                         s32 unkC;
                         Vec4 * __ptr32 __uptr planes;
                         s32 unk14;
        } s;
                     EftSurfSlot slot[35];
    } u;
                 s32 unk238[2];
                 EftSurfRt rt;
                 u8 unk1360[0x20];
} EftSurf;

extern EftWeather * __ptr32 __uptr gEftWeather;
extern EftStage * __ptr32 __uptr gEftStage;
extern EftSurf * __ptr32 __uptr gEftSurf;

s32 EftGeyser_GetSmokePos(EftTask *task);
s32 EftGeyser_GetSteamWork(EftTask *task);
void EftGeyser_StartSmoke(EftTask *task);
void EftGeyser_StartSteam(EftTask *task);

s32 EftWeather_ClipCode(Vec4 *v);
void EftWeather_Init(EftTask *task);
void EftWeather_Term(void);
void EftWeather_Update(void);
void EftWeatherPtcl_Init(EftTask *task);
void EftWeatherPtcl_Term(void);
void EftWeather_Move(EftWeatherPtcl *p, EftWeatherView *view, s32 count);
void EftWeatherPtcl_Update(void);
void EftWeatherPtcl_PostUpdate(void);
void EftWeatherPtcl_Reset(EftTask *task);
void EftWeather_DrawPtcls(EftWeatherPtcl *p, s32 count);
void EftWeatherPtcl_Draw(EftTask *task);
void EftWeather_SetCount(s32 count);
s32 EftWeather_GetCount(void);
void EftWeather_SetFlags(s32 flags);
s32 EftWeather_GetFlags(void);
Vec4 *EftWeather_GetWindPtr(void);
void EftWeather_SetSize(f32 size);
f32 EftWeather_GetSize(void);
void EftWeather_SetColor(u8 r, u8 g, u8 b);
void EftWeather_GetColor(s32 *out);
void EftWeather_SetWind(f32 x, f32 y, f32 z);
void EftWeather_GetWind(Vec4 *out);
void EftWeather_SetCount2(s32 count);
s32 EftWeather_GetCount2(void);
void EftWeather_SetFlags2(s32 flags);
s32 EftWeather_GetFlags2(void);
void EftWeather_SetEnabled(s32 on);

void EftStage_Recreate(void);
void EftStage_ResetAll(void);
s32 EftStage_IsDrawOn(void);
void EftStage_SetDrawOn(s32 on);
void EftStage_Init(EftTask *task);
void EftStage_Term(void);
void EftStage_Update(void);
void EftStage_FreeKinds(void);
void EftStage_CreateKinds(void);
s32 EftStage_HasKind(s32 kind);
void EftStage_Nop(void);
f32 EftStage_GetTintScale(void);
s32 EftStage_LoadSprite(void);
void EftStage_UpdateSprite(void);
void EftStage_DrawSprite(Vec4 *pos);

void EftSurf_Init(void);
void EftSurf_Term(void);
void EftSurf_Update(void);
void EftSurf_Draw(void);
void EftSurf_PostUpdate(void);
void EftSurf_Reset(void);
void EftSurf_Relocate(EftSurfFile *file);
void EftSurf_Unrelocate(EftSurfFile *file);
void EftSurf_UpdateTextures(EftSurfFile *file);
void EftSurf_Animate(EftSurfFile *file);
s32 EftSurf_IsBoxVisible(Vec4 *min, Vec4 *max);
void EftSurf_DrawMeshes(void);
void EftSurf_PutTri(s32 *xyz0, s32 *xyz1, s32 *xyz2, Vec4 *st0, Vec4 *st1, Vec4 *st2, Vec4 *rgba0, Vec4 *rgba1,
                    Vec4 *rgba2, u64 tex0);
void EftSurf_BeginDraw(s32 blend, s32 noDepthWrite);
void EftSurf_EndDraw(s32 arg);
void EftSurf_DrawTri(EftSurfVtx *tri, u64 tex0);
void EftSurf_DrawTriClipped(EftSurfVtx *tri, u64 tex0);
void EftSurf_DrawReflectTri(EftSurfVtx *tri, u64 *tex, Vec4 *fog);
void EftSurf_DrawReflectTriClipped(EftSurfVtx *tri, u64 *tex, Vec4 *fog);
void EftSurf_DrawTriOtClipped(EftSurfVtx *tri, s32 layer, s32 unused, s32 flipZ, u64 tex0, s32 zBias);
void EftSurf_BuildPalettes(void);
void EftSurf_StepAnim(void);
void EftSurf_RenderPalettes(void);
# 3 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 4 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 5 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 6 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 7 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 8 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 9 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 10 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2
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
# 11 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2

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
# 13 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c" 2







extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Mathf_Sin(f32 angle);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern f32 Vec3_Dist(Vec4 *a, Vec4 *b);
extern f32 Vec3_DistSq(Vec4 *a, Vec4 *b);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_ProjectInt(s32 *out, Vec4 *pos);
extern void ClipVtx_Set(EftSurfVtx *out, f32 *pos, f32 *st, f32 *color);

extern void *BtlTask_CreateChildList(void *task, s32 capacity, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_DestroyChildList(void *task);
extern s32 BtlStage_IsReady(void);


extern u8 *BtlStage_GetFxResA2(void);
extern u8 *BtlStage_GetFxResB2(void);
extern u8 *BtlStage_GetFxResC2(void);
extern u32 *BtlStage_GetList90(void);
extern StgWeatherRec *BtlStage_GetList60(void);
extern StgSurfRec *BtlStage_GetList58(void);
extern u8 *BtlStage_GetList80(void);
extern void BtlStage_GetWaterLevel(f32 *out);
extern void StgTint_GetColor0(s32 *out);
extern s32 StgTint_IsOn(s32 arg);


extern void EftTexSet_Load32(EftTexTbl *tbl, s32 *data);
extern void EftTexSet_Load4(EftTexEntry *tex, s32 *data);
extern void EftTexSet_Load34(EftSurfTexTbl *tbl, s32 *data);
extern void EftTexSet_Keep32(EftTexTbl *tbl, s32 a, s32 b);
extern void EftTexSet_Keep4(EftTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddTex(EftSurfSlot *slot, s32 a, s32 b);
extern void GfxClut_InitPacket(EftSurfBuf *buf, s32 id);


extern void EftGfx_DrawSprite(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 a,
                          s32 b, u64 tex0);

extern void EftPrim_DrawQuadDepth(Vec4 *pos, Vec4 *color, s32 a, s32 b, u64 tex0, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot);







extern void EftGeyser_Update(EftTask *task);
extern s32 EftSmoke_Create(EftGeyserSmokeArg *arg);
extern s32 EftSmoke_GetPos(s32 handle);
extern s32 EftSteam_Create(EftGeyserSteamArg *arg);
extern void EftSteam_SetPaused(s32 handle, s32 on);
extern s32 EftSteam_GetWork(s32 handle);

extern void EftGndDust_InitTemplate(void);


extern void EftGfx_UpdateClipPlanes(void);
extern Vec4 *EftGfx_GetClipPlanes(void);
extern s32 ClipPoly_ClipPlane(EftSurfVtx *poly, Vec4 *plane, s32 count);
extern void ClipPoly_ProjectCur(s32 (* __ptr32 __uptr xyz)[4], Vec4 *st, EftSurfVtx *poly, s32 count);
extern void EftMath_CalcTangentFrame(Mtx44 *out, EftVec *a, EftVec *b);

extern void EftGfx_LightClutDiffuse(EftSurfClut *dst, EftSurfClut *src, Vec4 light, u8 r, u8 g, u8 b);





extern void EftGfx_LightClutSpecular(EftSurfClut *dst, EftSurfClut *src, Mtx44 view, Mtx44 frame, Vec4 light, f32 k);




extern u64 EftVram_AddImage(EftTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftTexEntry *tex);


extern void EftSurf_DrawPolyOtClipped(EftSurfVtx *poly, s32 unused, u64 *tex, Vec4 *fog, s32 zBias);
extern void EftSurf_DrawTriDirect(s32 *xyz0, s32 *xyz1, s32 *xyz2, Vec4 *rgba0, Vec4 *rgba1, Vec4 *rgba2, Vec4 *st0,
                                  Vec4 *st1, Vec4 *st2, s32 a, u64 *tex, Vec4 *fog, s32 b);


typedef struct EftStageMgrView {
               s32 unk0[2];
               s32 flags;
} EftStageMgrView;
extern EftStageMgrView * __ptr32 __uptr gBtlStage;


typedef struct EftCommonResView {
               u8 unk0[0x24];
               s32 * __ptr32 __uptr stage;
} EftCommonResView;


extern EftTaskClass gEftWeatherPtclClass;
extern EftStageKind gEftStageKinds[10];

static inline u8 EftTask_IsDead(EftTask *task) {
    return task->flags & 1;
}


s32 EftGeyser_GetSmokePos(EftTask *task) {
    s32 fx;

    if (task == 0) {
        return 0;
    }
    if (task->cls->update != EftGeyser_Update) {
        return 0;
    }
    if (EftTask_IsDead(task)) {
        return 0;
    }
    fx = ((EftGeyserView * __ptr32 __uptr )task->work)->smoke;
    if (fx == 0) {
        return 0;
    }
    return EftSmoke_GetPos(fx);
}


s32 EftGeyser_GetSteamWork(EftTask *task) {
    s32 fx;

    if (task == 0) {
        return 0;
    }
    if (task->cls->update != EftGeyser_Update) {
        return 0;
    }
    if (EftTask_IsDead(task)) {
        return 0;
    }
    fx = ((EftGeyserView * __ptr32 __uptr )task->work)->steam;
    if (fx == 0) {
        return 0;
    }
    return EftSteam_GetWork(fx);
}
# 195 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c"
void EftGeyser_StartSmoke(EftTask *task) {
    EftGeyserSmokeArg arg;
    EftGeyserSmokeArg init;
    EftGeyserView * __ptr32 __uptr w = task->work;
    u8 * __ptr32 __uptr rec;
    f32 r = 0x0p0f;
    Vec4 * __ptr32 __uptr pos = &w->pos;

    init.pos.x = pos->x;
    init.pos.y = pos->y;
    init.pos.z = pos->z;
    init.pos.w = 0x800000p-23f;
    init.colorA.x = 0x800000p-18f;
    init.colorA.y = 0x800000p-18f;
    init.colorA.z = 0x800000p-18f;
    init.colorA.w = r;
    init.colorB.x = 0xc00000p-16f;
    init.colorB.y = 0xc00000p-16f;
    init.colorB.z = 0xc00000p-16f;
    init.colorB.w = r;
    init.unk30 = 0x800000p-22f;
    init.unk34 = 0x800000p-17f;
    init.unk38 = 0x800000p-23f;
    init.unk3C = 0xfc28f5p-24f;
    init.unk40 = 90;
    init.unk44 = 30;
    init.unk48 = 3;
    arg = init;
    rec = BtlStage_GetFxResB2();
    if (rec != 0) {
        arg.colorA.x = rec[0x1C];
        arg.colorA.y = rec[0x1D];
        arg.colorA.z = rec[0x1E];
        arg.colorA.w = rec[0x1F];
        arg.colorB.x = rec[0x20];
        arg.colorB.y = rec[0x21];
        arg.colorB.z = rec[0x22];
        arg.colorB.w = rec[0x23];
        r = (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-21f - 0xa00000p-22f;
        arg.unk48 = Port_Rand() % 2 + 2;
        arg.unk38 = w->unkB4 / 0x960000p-16f + r;
        arg.unk30 = w->unkB0 / 0xa00000p-20f * 0x800000p-22f;
        arg.unk40 = w->unkB4 / 0x960000p-16f + 0xb40000p-17f;
        if (arg.unk38 < 0x0p0f) {
            arg.unk38 = -arg.unk38;
        }
        if (w->smoke == 0) {
            w->smoke = EftSmoke_Create(&arg);
        }
    }
}

                                                                  ;
# 259 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c"
void EftGeyser_StartSteam(EftTask *task) {
    EftGeyserSteamArg arg;
    EftGeyserSteamArg init;
    EftGeyserView * __ptr32 __uptr w = task->work;
    u8 * __ptr32 __uptr rec;
    Vec4 * __ptr32 __uptr pos = &w->pos;

    init.pos.x = pos->x;
    init.pos.y = pos->y;
    init.pos.z = pos->z;
    init.pos.w = 0x800000p-23f;
    memset(&init.unk10, 0, sizeof(init.unk10));
    init.unk10.w = 0x800000p-23f;
    init.color.x = 0x800000p-16f;
    init.color.y = 0x800000p-16f;
    init.color.z = 0x800000p-16f;
    init.color.w = 0x800000p-16f;
    init.unk30 = 0x800000p-20f;
    init.gravity = 0xa740d9p-25f;
    init.unk38 = 0x999999p-21f;
    init.unk3C = 25;
    init.unk40 = 0xf00000p-20f;
    init.unk44 = 0x800000p-24f;
    init.unk48 = 0x800000p-22f;
    init.unk4C = 0x800000p-24f;
    init.unk50 = 5;
    arg = init;
    rec = BtlStage_GetFxResC2();
    if (rec != 0) {
        arg.color.x = rec[0x1A];
        arg.color.y = rec[0x1B];
        arg.color.z = rec[0x1C];
        arg.color.w = rec[0x1D];
        arg.unk30 = w->unkB4 / 0x960000p-16f + 0x800000p-20f;
        arg.unk38 = w->unkB0 / 0xa00000p-20f * 0x999999p-21f;
        arg.unk3C = w->unkB4 / 0x960000p-16f + 0xc80000p-19f;
        if (w->steam == 0) {
            w->steam = EftSteam_Create(&arg);
            EftSteam_SetPaused(w->steam, 1);
        }
    }
}

                                                                  ;


s32 EftWeather_ClipCode(Vec4 *v) {
    s32 code = 0;

    if (v->x > v->w) {
        code = 1;
    }
    if (v->x < -v->w) {
        code |= 2;
    }
    if (v->y > v->w) {
        code |= 4;
    }
    if (v->y < -v->w) {
        code |= 8;
    }
    if (v->z > v->w) {
        code |= 0x10;
    }
    if (v->z < -v->w) {
        code |= 0x20;
    }
    return code;
}


void EftWeather_Init(EftTask *task) {
    s32 * __ptr32 __uptr pack = (s32 * __ptr32 __uptr )BtlScene_GetStageData();
    StgWeatherRec * __ptr32 __uptr rec = BtlStage_GetList60();

    if (rec != 0 && (rec->flags & 1)) {
        gEftWeather = ({ __auto_type __r2l1 = (sizeof(EftWeather)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
        memset(gEftWeather, 0, sizeof(EftWeather));
        gEftWeather->angle = 0;
        gEftWeather->color[0] = 0x80;
        gEftWeather->color[1] = 0x80;
        gEftWeather->color[2] = 0x80;
        gEftWeather->color[3] = 0x80;
        gEftWeather->size = rec->size;
        gEftWeather->count = rec->count;
        gEftWeather->wind.x = rec->wind[0];
        gEftWeather->wind.y = rec->wind[1];
        gEftWeather->wind.z = rec->wind[2];
        gEftWeather->flags = rec->ptclFlags;
        ({ __auto_type __r2l3 = (BtlScene_GetPackEntry(pack, 0xB)); __auto_type __r2l4 = (&gEftWeather->tex); EftTexSet_Load32(__r2l4, __r2l3); });
        gEftWeather->list = BtlTask_CreateChildList(task, 1, 30 * sizeof(EftWeatherPtcl));
        gEftWeather->enabled = 1;
        BtlTaskList_AddTail(gEftWeather->list, &gEftWeatherPtclClass, 0);
    }
}


void EftWeather_Term(void) {
    if (gEftWeather != 0) {
        ({ __auto_type __r2l5 = (gEftWeather); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l6, __r2l5); });
        gEftWeather = 0;
    }
}


void EftWeather_Update(void) {
    f32 angle;

    if (gEftWeather != 0) {
        angle = (f32)gEftWeather->angle * 0xc90fdap-22f / 0xb40000p-16f;
        Vec4_Copy(&gEftWeather->windNow, &gEftWeather->wind);
        gEftWeather->windNow.x += Port_sinf(angle) * 0x999999p-25f;
        gEftWeather->windNow.z += Port_sinf(angle) * 0x999999p-25f;
        gEftWeather->angle = (gEftWeather->angle + (Port_Rand() & 3)) % 360;
    }
}


void EftWeatherPtcl_Init(EftTask *task) {
    EftWeatherPtcl_Reset(task);
}


void EftWeatherPtcl_Term(void) {
}



static inline void EftWeather_TrackCam(Vec4 *cam, EftWeatherView *view, s32 second, s32 *moving) {
    f32 dist = Vec3_Dist(cam, &view->camPos[second]);

    if (dist > 0xf00000p-20f) {
        *moving = 2;
        view->moveCnt[second] = 0;
    } else if (dist > 0x800000p-21f) {
        *moving = 1;
        if (view->moveCnt[second] < 15) {
            view->moveCnt[second]++;
        }
    } else if (view->moveCnt[second] != 0) {
        view->moveCnt[second]--;
        *moving = 1;
    }
}





void EftWeather_Move(EftWeatherPtcl *p, EftWeatherView *view, s32 count) {
    Vec4 offs;
    Vec4 pos;
    Vec4 cam;
    Mtx44 m;
    Mtx44 inv;
    s32 tint[4];
    s32 second = BtlScene_IsSecondView();
    s32 moving = 0;
    s32 flags;
    f32 size;
    f32 a;
    f32 y;
    s32 code;
    s32 n;
    s32 i;

    flags = gEftWeather->flags;
    size = gEftWeather->size;
    Vec4_Set(&offs, 0x0p0f, 0x0p0f, 0xdc0000p-18f, 0x0p0f);
    Mtx_StoreIdentity(&inv);
    if (gBtlCamView != 0) {
        Mtx_Copy(&m, &gBtlCamView->world2view2);
        Mtx_InverseRT(&inv, &m);
    }
    Vec4_Copy(&cam, (Vec4 * __ptr32 __uptr )inv.m[3]);
    EftWeather_TrackCam(&cam, view, second, &moving);
    Vec4_Copy(&view->camPos[second], &cam);
    Vec3_Sub((Vec4 * __ptr32 __uptr )m.m[3], (Vec4 * __ptr32 __uptr )m.m[3], &offs);
    for (i = 0; i < count; i++) {
        Vec4 * __ptr32 __uptr q;

        p->vel.x += (f32)((Port_Rand() & 0x1FF) - 0xFF) * 0x808080p-31f * 0xa3d70ap-29f;
        p->vel.y += (f32)((Port_Rand() & 0x1FF) - 0xFF) * 0x808080p-31f * 0xa3d70ap-29f;
        p->vel.z += (f32)((Port_Rand() & 0x1FF) - 0xFF) * 0x808080p-31f * 0xa3d70ap-29f;
        if (p->vel.x < (-0xccccccp-25f)) {
            p->vel.x = (-0xccccccp-25f);
        }
        if (p->vel.y < (-0xccccccp-25f)) {
            p->vel.y = (-0xccccccp-25f);
        }
        if (p->vel.z < (-0xccccccp-25f)) {
            p->vel.z = (-0xccccccp-25f);
        }
        if (p->vel.x > 0xccccccp-25f) {
            p->vel.x = 0xccccccp-25f;
        }
        if (p->vel.y > 0xccccccp-25f) {
            p->vel.y = 0xccccccp-25f;
        }
        if (p->vel.z > 0xccccccp-25f) {
            p->vel.z = 0xccccccp-25f;
        }
        Vec4_Copy(&pos, &p->pos);
        Vec4_Add(&pos, &pos, &gEftWeather->windNow);
        n = 0;
        Vec4_Add(&pos, &pos, &p->vel);
        Mtx_MulVec4(&pos, &m, &pos);
        pos.w = 0xa00000p-18f;
        q = &pos;
        code = EftWeather_ClipCode(&pos);
        if (code != 0) {
            f32 wrap = (-0xa00000p-17f);

            do {
                p->wrap = 3;
                if (code & 1) {
                    pos.x += wrap;
                }
                if (code & 2) {
                    pos.x -= wrap;
                }
                if (code & 4) {
                    pos.y += wrap;
                }
                if (code & 8) {
                    pos.y -= wrap;
                }
                if (code & 0x10) {
                    pos.z += wrap;
                }
                if (code & 0x20) {
                    pos.z -= wrap;
                }
                code = EftWeather_ClipCode(q);
                if (n > 0x40) {
                    break;
                }
                n++;
            } while (code != 0);
        }
        if (moving == 2) {
            p->wrap = 0;
        }
        Vec3_Add(&pos, &pos, &offs);
        pos.w = 0x800000p-23f;
        Mtx_MulVec4(&pos, &inv, &pos);
        y = pos.y;
        if ((flags & 2) && y >= 0x0p0f) {
            y = (-0x95ffffp-16f);
        }
        if (y < (-0xfa0000p-15f)) {
            y = (-0xfa0000p-15f);
        }
        y = 0x800000p-23f - y / (-0xfa0000p-15f);
        a = Vec3_Dist(&cam, q) * 0x94f209p-30f;
        if (a > 0x800000p-23f) {
            a = 0x0p0f;
        } else if (a < 0x800000p-24f) {
            if (a <= 0xccccccp-27f) {
                a = 0x0p0f;
            } else {
                a = (a - 0xccccccp-27f) * 0xa00000p-22f;
            }
        } else {
            a = 0x800000p-23f - (a - 0x800000p-24f) * 0x800000p-22f;
        }
        if (p->wrap != 0) {
            a *= (f32)(3 - p->wrap) / 0xc00000p-22f;
            p->wrap--;
        }
        if (moving == 1 && view->moveCnt[second] != 0) {
            a *= (f32)(30 - view->moveCnt[second]) / 0xf00000p-19f;
        }
        a *= y;
        if (flags & 1) {
            if (pos.y + (size + 0x800000p-21f) > 0x0p0f) {
                if (pos.y + size < 0x0p0f) {
                    a *= -((pos.y + size) * 0x800000p-25f);
                } else {
                    a = 0x0p0f;
                }
            }
        }
        if (StgTint_IsOn(0)) {
            s32 r = gEftWeather->color[0];
            s32 g = gEftWeather->color[1];
            s32 b = gEftWeather->color[2];
            f32 max = 0xc80000p-17f;
            u8 * __ptr32 __uptr rec = BtlStage_GetList80();
            f32 k = 0x800000p-23f;

            if (rec != 0) {
                max = rec[7];
            }
            StgTint_GetColor0(tint);
            if (tint[3] != 0) {
                g -= tint[3];
                b -= tint[3];
                r -= tint[3];
                if (r < 0) {
                    r = 0;
                }
                if (g < 0) {
                    g = 0;
                }
                if (b < 0) {
                    b = 0;
                }
                k -= (f32)tint[3] / max;
            }
            Vec4_Set(&p->color, r, g, b, a * 0x800000p-16f * k);
        } else {
            Vec4_Set(&p->color, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, a * 0x800000p-16f);
        }
        Vec4_Copy(&p->pos, q);
        p++;
    }
}


void EftWeatherPtcl_Update(void) {
    EftTexSet_Keep32(&gEftWeather->tex, 1, 0);
}


void EftWeatherPtcl_PostUpdate(void) {
}


void EftWeatherPtcl_Reset(EftTask *task) {
    EftWeatherPtcl * __ptr32 __uptr p = task->work;
    s32 i;

    for (i = 30 - 1; i >= 0; i--) {
        p->pos.x = (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0xccccccp-27f;
        p->pos.y = (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0xccccccp-27f;
        p->pos.z = (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0xccccccp-27f;
        p->pos.w = 0x800000p-23f;
        p->vel.x = 0x0p0f;
        p->vel.y = 0x0p0f;
        p->vel.z = 0x0p0f;
        p->vel.w = 0x0p0f;
        Vec4_Set(&p->color, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x0p0f);
        p->wrap = 0;
        p->tex = Port_Rand() % gEftWeather->tex.count;
        p++;
    }
    gEftWeather->enabled = 1;
}


void EftWeather_DrawPtcls(EftWeatherPtcl *p, s32 count) {
    EftTexTbl * __ptr32 __uptr tex = &gEftWeather->tex;
    s32 i;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (i = 0; i < count; i++) {
        EftGfx_DrawSprite(&p->pos, &p->color, gEftWeather->size * 0x800000p-19f, gEftWeather->size * 0x800000p-19f, 0x0p0f, 0x0p0f, 0x800000p-23f,
                      0x800000p-23f, 0x0p0f, 0, 0, (p->tex + tex->tex)->tex0);
        p++;
    }
    Vu0Cur_Pop();
}



void EftWeatherPtcl_Draw(EftTask *task) {
    s32 second = BtlScene_IsSecondView();
    EftWeatherPtcl * __ptr32 __uptr p = task->work;
    s32 count = gEftWeather->count;

    if (gEftWeather->enabled) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            if (Battle_IsSplitScreen()) {
                count /= 2;
                if (!second) {
                    EftWeather_Move(p, &gEftWeather->view, count);
                } else {
                    p += 30 / 2;
                    EftWeather_Move(p, &gEftWeather->view, count);
                }
            } else {
                EftWeather_Move(task->work, &gEftWeather->view, count);
            }
        }
        if (!(gBtlStage->flags & 1)) {
            if (EftStage_IsDrawOn()) {
                EftWeather_DrawPtcls(p, count);
            }
        }
    }
}


void EftWeather_SetCount(s32 count) {
    if (gEftWeather != 0) {
        gEftWeather->count = count;
    }
}


s32 EftWeather_GetCount(void) {
    if (gEftWeather != 0) {
        return gEftWeather->count;
    }
    return 0;
}


void EftWeather_SetFlags(s32 flags) {
    if (gEftWeather != 0) {
        gEftWeather->flags = flags;
    }
}


s32 EftWeather_GetFlags(void) {
    if (gEftWeather != 0) {
        return gEftWeather->flags;
    }
    return 0;
}


Vec4 *EftWeather_GetWindPtr(void) {
    if (gEftWeather == 0) {
        return 0;
    }
    return &gEftWeather->wind;
}


void EftWeather_SetSize(f32 size) {
    if (gEftWeather != 0) {
        gEftWeather->size = size;
    }
}


f32 EftWeather_GetSize(void) {
    if (gEftWeather != 0) {
        return gEftWeather->size;
    }
    return 0x0p0f;
}


void EftWeather_SetColor(u8 r, u8 g, u8 b) {
    if (gEftWeather != 0) {
        gEftWeather->color[0] = r;
        gEftWeather->color[1] = g;
        gEftWeather->color[2] = b;
    }
}


void EftWeather_GetColor(s32 *out) {
    if (gEftWeather != 0) {
        out[0] = gEftWeather->color[0];
        out[1] = gEftWeather->color[1];
        out[2] = gEftWeather->color[2];
        out[3] = 0x80;
    }
}


void EftWeather_SetWind(f32 x, f32 y, f32 z) {
    if (gEftWeather != 0) {
        gEftWeather->wind.x = x;
        gEftWeather->wind.y = y;
        gEftWeather->wind.z = z;
    }
}


void EftWeather_GetWind(Vec4 *out) {
    if (gEftWeather != 0) {
        Vec4_Set(out, gEftWeather->wind.x, gEftWeather->wind.y, gEftWeather->wind.z, 0x800000p-23f);
    }
}


void EftWeather_SetCount2(s32 count) {
    if (gEftWeather != 0) {
        gEftWeather->count = count;
    }
}


s32 EftWeather_GetCount2(void) {
    if (gEftWeather != 0) {
        return gEftWeather->count;
    }
    return 0;
}


void EftWeather_SetFlags2(s32 flags) {
    if (gEftWeather != 0) {
        gEftWeather->flags = flags;
    }
}


s32 EftWeather_GetFlags2(void) {
    if (gEftWeather != 0) {
        return gEftWeather->flags;
    }
    return 0;
}


void EftWeather_SetEnabled(s32 on) {
    if (gEftWeather != 0) {
        gEftWeather->enabled = on;
    }
}


void EftStage_Recreate(void) {
    BtlScene_FreeLayer0();
    BtlScene_CreateLayer0();
    EftGndDust_InitTemplate();
}


void EftStage_ResetAll(void) {
    BtlScene_Reset(0);
    EftStage_FreeKinds();
}


s32 EftStage_IsDrawOn(void) {
    s32 ret = 0;

    if (gEftStage != 0) {
        ret = (gEftStage->flags >> 1) & 1;
    }
    return ret;
}


void EftStage_SetDrawOn(s32 on) {
    if (gEftStage != 0) {
        if (on) {
            gEftStage->flags |= 2;
        } else {
            gEftStage->flags &= ~2;
        }
    }
}


void EftStage_Init(EftTask *task) {
    BtlPool_SetCurrent(2);
    gEftStage = ({ __auto_type __r2l7 = (sizeof(EftStage)); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l8, __r2l7); });
    memset(gEftStage, 0, sizeof(EftStage));
    gEftStage->task = task;
    EftStage_CreateKinds();
    EftStage_SetDrawOn(1);
}


void EftStage_Term(void) {
    BtlPool_SetCurrent(2);
    ({ __auto_type __r2l9 = (gEftStage); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    gEftStage = 0;
    BtlPool_Reset(2);
}


void EftStage_Update(void) {
}


void EftStage_FreeKinds(void) {
    if (gEftStage->list != 0) {
        BtlPool_SetCurrent(2);
        BtlTask_DestroyChildList(gEftStage->task);
        gEftStage->list = 0;
    }
}


void EftStage_CreateKinds(void) {
    EftStageKind * __ptr32 __uptr kind;
    s32 i;

    if (gEftStage->list == 0) {
        gEftStage->list = BtlTask_CreateChildList(gEftStage->task, 10, 0);
        kind = gEftStageKinds;
        for (i = 9; i >= 0; i--) {
            if (kind->cls != 0) {
                if (EftStage_HasKind(kind->kind)) {
                    BtlTaskList_AddTail(gEftStage->list, kind->cls, 0);
                }
            }
            kind++;
        }
        EftStage_LoadSprite();
    }
}


s32 EftStage_HasKind(s32 kind) {
    s32 * __ptr32 __uptr pack = (((EftCommonResView * __ptr32 __uptr )gCommonRes)->stage);
    s32 ret = 0;

    if (kind == -1) {
        return 1;
    }
    switch (kind) {
    case 0:
        if (BtlScene_GetPackEntrySize(pack, 7) > 0) {
            ret = 1;
        }
        break;
    case 2:
        if (BtlScene_GetPackEntrySize(pack, 0xB) > 0) {
            ret = 1;
        }
        break;
    case 1:
        if (BtlScene_GetPackEntrySize(pack, 0xD) > 0) {
            ret = 1;
        }
        break;
    case 3:
        if (BtlScene_GetPackEntrySize(pack, 0xE) > 0) {
            ret = 1;
        }
        break;
    case 4:
        if (BtlStage_GetFxResB2() != 0) {
            ret = 1;
        }
        break;
    case 5:
        if (BtlStage_GetFxResC2() != 0) {
            ret = 1;
        }
        break;
    case 6:
        if (BtlStage_GetFxResA2() != 0) {
            ret = 1;
        }
        break;
    case 7:
        if (BtlStage_GetList90() != 0) {
            if (*BtlStage_GetList90() & 1) {
                if (BtlScene_GetPackEntrySize(pack, 0x12) > 0) {
                    ret = 1;
                }
            }
        }
        break;
    case 8:
        if (BtlScene_GetPackEntrySize(pack, 0x15) > 0) {
            if (BtlScene_GetPackEntrySize(pack, 0x16) > 0) {
                ret = BtlScene_GetPackEntrySize(pack, 0x17) > 0;
            }
        }
        break;
    }
    return ret;
}


void EftStage_Nop(void) {
}


f32 EftStage_GetTintScale(void) {
    s32 color[4];
    f32 scale = 0x800000p-23f;

    StgTint_GetColor0(color);
    scale -= (f32)color[3] / 0xc80000p-17f;
    if (scale > 0x800000p-23f) {
        scale = 0x800000p-23f;
    }
    if (scale < 0x800000p-24f) {
        scale = 0x800000p-24f;
    }
    return scale;
}



s32 EftStage_LoadSprite(void) {
    s32 * __ptr32 __uptr pack = (((EftCommonResView * __ptr32 __uptr )gCommonRes)->stage);

    if (BtlStage_IsReady()) {
        if (BtlScene_GetPackEntrySize(pack, 0x14) > 0) {
            gEftStage->flags |= 4;
        } else {
            gEftStage->flags &= ~4;
        }
        if (gEftStage->flags & 4) {
            ({ __auto_type __r2l11 = (BtlScene_GetPackEntry(pack, 0x14)); __auto_type __r2l12 = (&gEftStage->sprite); EftTexSet_Load4(__r2l12, __r2l11); });
        }
    }
}


void EftStage_UpdateSprite(void) {
    if (BtlStage_IsReady() && (gEftStage->flags & 4)) {
        EftTexSet_Keep4(&gEftStage->sprite, 1, 0);
    }
}


void EftStage_DrawSprite(Vec4 *pos) {
    if (BtlStage_IsReady() && (gEftStage->flags & 4)) {
        EftVec color = { 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f };
        f32 size = 0x800000p-19f;

        Vu0Cur_Push();
        Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
        EftPrim_DrawQuadDepth(pos, (Vec4 * __ptr32 __uptr )&color, 0, 0, gEftStage->sprite.tex0, size, size, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
        Vu0Cur_Pop();
    }
}



static void EftSurf_InitWork(EftSurf *work) {
    s32 * __ptr32 __uptr pack = (((EftCommonResView * __ptr32 __uptr )gCommonRes)->stage);
    EftSurfParam * __ptr32 __uptr param = (EftSurfParam * __ptr32 __uptr )((u8 * __ptr32 __uptr )pack + ((u32)pack[0xD] >> 2 << 2));
    s32 size = pack[0xE] - pack[0xD];
    EftSurfRt * __ptr32 __uptr rt;
    EftSurfFile * __ptr32 __uptr file;
    EftSurfMesh * __ptr32 __uptr mesh;
    StgSurfRec * __ptr32 __uptr rec;
    s32 count;
    s32 i;

    gEftSurf = work;
    memset(gEftSurf, 0, sizeof(EftSurf));
    gEftSurf->param = param;
    gEftSurf->file = (EftSurfFile * __ptr32 __uptr )(param + 1);
    gEftSurf->u.s.size = size;
    rt = &gEftSurf->rt;
    EftSurf_Relocate(gEftSurf->file);
    file = gEftSurf->file;
    count = file->meshCount;
    mesh = file->meshes;
    for (i = 0; i < count; i++, mesh++) {
        if (mesh->flags & 0x800) {
            if (!(rt->flags & 0x1)) {
                EftTexSet_Load34(&rt->tex, (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )pack + ((u32)pack[0xA] >> 2 << 2)));
                GfxClut_InitPacket(&rt->buf[0], 0x3E80);
                GfxClut_InitPacket(&rt->buf[1], 0x3E84);
                GfxClut_InitPacket(&rt->buf[2], 0x3E88);
                rt->animCount = rt->tex.count - 4;
                rt->texA = rt->tex.count - 4;
                rt->texB = rt->tex.count - 2;
                rt->param = *gEftSurf->param;
                rec = BtlStage_GetList58();
                if (rec != 0) {
                    rt->param.colorA[0] = rec->colorA[0];
                    rt->param.colorA[1] = rec->colorA[1];
                    rt->param.colorA[2] = rec->colorA[2];
                    rt->param.colorA[3] = rec->colorA[3];
                    rt->param.colorB[0] = rec->colorB[0];
                    rt->param.colorB[1] = rec->colorB[1];
                    rt->param.colorB[2] = rec->colorB[2];
                    rt->param.colorB[3] = rec->colorB[3];
                    rt->param.lightDir.x = rec->lightDir[0];
                    rt->param.lightDir.y = rec->lightDir[1];
                    rt->param.lightDir.z = rec->lightDir[2];
                    rt->param.lightDir.w = 0x800000p-23f;
                    rt->param.unk30 = rec->unkC;
                    rt->param.animSpeed = rec->animSpeed;
                    rt->param.fadeDist = rec->fadeDist;
                }
                if (rt->param.fadeDist == 0x0p0f) {
                    rt->param.fadeDist = 0xfa0000p-14f;
                }
                rt->texTbl = rt->tex.tex;
                rt->flags |= 0x1 | 0x8;
            }
        }
    }
}

void EftSurf_Init(void) {
    EftSurf_InitWork(({ __auto_type __r2l13 = (sizeof(EftSurf)); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l14, __r2l13); }));
}


extern void EftVram_Init(void);
extern void EftVram_Term(void);
extern void EftVram_UploadAll(void);
extern void EftVram_Reset(void);


void Port_StageSurfacePreviewInit(s32 packSize) {
    s32 * __ptr32 __uptr pack = (((EftCommonResView * __ptr32 __uptr )gCommonRes)->stage);
    s32 start, end;
    s32 fileSize, meshOffset, texOffset;
    EftSurfFile * __ptr32 __uptr file;

    if (pack == 0 || packSize < 15 * sizeof(*pack) || pack[0] < 14) {
        return;
    }
    start = (u32)pack[0xD] & ~3u;
    end = (u32)pack[0xE] & ~3u;
    if (start < 0 || end > packSize || end < start ||
        end - start < sizeof(EftSurfParam) + sizeof(EftSurfFile)) {
        return;
    }
    file = (EftSurfFile * __ptr32 __uptr )((u8 * __ptr32 __uptr )pack + start + sizeof(EftSurfParam));
    if (file->unk0 != 0x336c646d || file->version != 4 || file->meshCount <= 0 ||
        file->texCount < 0 || file->texCount >= 35) {
        return;
    }
    fileSize = end - start - sizeof(EftSurfParam);
    meshOffset = (s32)file->meshes;
    texOffset = (s32)file->texs;
    if (meshOffset < sizeof(*file) || meshOffset > fileSize ||
        file->meshCount > (fileSize - meshOffset) / sizeof(EftSurfMesh)) {
        return;
    }
    if (file->texCount != 0 &&
        (texOffset < sizeof(*file) || texOffset > fileSize ||
         file->texCount > (fileSize - texOffset) / sizeof(EftSurfTex))) {
        return;
    }
    EftVram_Init();
    EftSurf_InitWork(Heap_Alloc(sizeof(EftSurf), 0x20, 0, 2));
}

void Port_StageSurfacePreviewDraw(void) {
    if (gEftSurf == 0 || !BtlStage_IsReady()) {
        return;
    }

    EftSurf_Update();
    EftSurf_BuildPalettes();
    EftVram_UploadAll();
    EftVram_Reset();
    EftSurf_DrawMeshes();
}

void Port_StageSurfacePreviewTerm(void) {
    if (gEftSurf != 0) {
        EftSurf_Unrelocate(gEftSurf->file);
        Heap_Free(gEftSurf);
        gEftSurf = 0;
        EftVram_Term();
    }
}



void EftSurf_Term(void) {
    EftSurf_Unrelocate(gEftSurf->file);
    ({ __auto_type __r2l15 = (gEftSurf); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
    gEftSurf = 0;
}


void EftSurf_Update(void) {
    if (BtlStage_IsReady()) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            EftSurf_Animate(gEftSurf->file);
        }
        EftSurf_UpdateTextures(gEftSurf->file);
    }
}


void EftSurf_Draw(void) {
    if (!(gBtlStage->flags & 1) && BtlStage_IsReady() && EftStage_IsDrawOn()) {
        EftSurf_DrawMeshes();
    }
}


void EftSurf_PostUpdate(void) {
}


void EftSurf_Reset(void) {
}


void EftSurf_Relocate(EftSurfFile *file) {
    EftSurfTex * __ptr32 __uptr tex;
    EftSurfMesh * __ptr32 __uptr mesh;
    s32 i;

    file->unkC += (s32)file;
    file->texs = (EftSurfTex * __ptr32 __uptr )((s32)file->texs + (s32)file);
    file->meshes = (EftSurfMesh * __ptr32 __uptr )((s32)file->meshes + (s32)file);
    if (file->version != 4) {
        file->meshCount = 0;
        file->texCount = 0;
        return;
    }
    tex = file->texs;
    for (i = 0; i < file->texCount; i++) {
        tex->ptr0 = tex->ofs0 + (s32)file;
        tex->ptr4 = tex->ofs4 + (s32)file;
        tex++;
    }
    mesh = file->meshes;
    for (i = 0; i < file->meshCount; i++) {
        mesh->tris = (EftSurfTri * __ptr32 __uptr )((s32)mesh->tris + (s32)file);
        mesh++;
    }
}


void EftSurf_Unrelocate(EftSurfFile *file) {
    EftSurfTex * __ptr32 __uptr tex;
    EftSurfMesh * __ptr32 __uptr mesh;
    s32 i;

    tex = file->texs;
    for (i = 0; i < file->texCount; i++) {
        tex->ptr0 = (s32)file - tex->ofs0;
        tex->ptr4 = (s32)file - tex->ofs4;
        tex++;
    }
    mesh = file->meshes;
    for (i = 0; i < file->meshCount; i++) {
        mesh->tris = (EftSurfTri * __ptr32 __uptr )((s32)mesh->tris - (s32)file);
        mesh++;
    }
    file->unkC -= (s32)file;
    file->texs = (EftSurfTex * __ptr32 __uptr )((s32)file->texs - (s32)file);
    file->meshes = (EftSurfMesh * __ptr32 __uptr )((s32)file->meshes - (s32)file);
    if (file->version != 4) {
        file->meshCount = 0;
        file->texCount = 0;
    }
}



static void EftSurf_QueueReflection(EftSurfRt *rt, s32 flip);



void EftSurf_UpdateTextures(EftSurfFile *file) {
    EftSurfRt * __ptr32 __uptr rt = &gEftSurf->rt;
    EftSurfTex * __ptr32 __uptr tex;
    s32 i;


    u64 usedTextures = ~(u64)0;
    extern s32 BtlStage_GetId(void);

    if (BtlStage_GetId() == 12 && (rt->flags & 0x8) &&
        file->texCount <= 64) {
        const EftSurfMesh * __ptr32 __uptr mesh = file->meshes;



        usedTextures = 0;
        for (i = 0; i < file->meshCount; i++, mesh++) {
            if (!(mesh->flags & 0x800) && mesh->tex >= 0 &&
                mesh->tex < file->texCount) {
                usedTextures |= 1ULL << mesh->tex;
            }
        }
    }

    tex = file->texs;
    for (i = 0; i < file->texCount; i++) {

        if (i < 64 && !(usedTextures & (1ULL << i))) {
            tex++;
            continue;
        }

        gEftSurf->u.slot[i + 1].def = tex;
        gEftSurf->u.slot[i + 1].unk0 = tex->unk30;
        tex->tex0 = EftVram_AddTex(&gEftSurf->u.slot[i + 1], 1, 0);
        tex++;
    }
    if (rt->flags & 0x8) {
        rt->flags &= ~0x4;



        if (BtlStage_GetId() == 12) {
            EftSurf_QueueReflection(rt, (rt->flip + 1) & 1);
            rt->flags |= 0x10;
        }

    }
}


void EftSurf_Animate(EftSurfFile *file) {
    EftSurfRt * __ptr32 __uptr rt = &gEftSurf->rt;
    s32 count = file->meshCount;
    EftSurfMesh * __ptr32 __uptr mesh = file->meshes;
    s32 i;

    rt->flags &= ~0x2;
    for (i = 0; i < count; i++, mesh++) {
        if (mesh->flags & 0x100) {
            mesh->v += mesh->dv;
            if (mesh->dv == 0x0p0f) {
                mesh->dv = (-0x83126ep-33f);
                mesh->v = 0x800000p-23f;
            }
            if (mesh->v > 0x800000p-23f) {
                mesh->v = 0x800000p-23f;
                mesh->dv = -mesh->dv;
            }
            if (mesh->v < 0xf33333p-24f) {
                mesh->v = 0xf33333p-24f;
                mesh->dv = -mesh->dv;
            }
            mesh->u += mesh->du;
            if (mesh->u < 0x0p0f) {
                mesh->u = 0x0p0f;
            }
            if (mesh->u > 0xc90fdap-21f) {
                mesh->u = (-0xc90fdap-21f);
            }
        } else if (mesh->flags & 0x80) {
            mesh->v += mesh->dv;
            mesh->u += mesh->du;
            if (mesh->v > 0x800000p-23f) {
                mesh->v -= 0x800000p-23f;
            }
            if (mesh->u > 0xc90fdap-21f) {
                mesh->u = (-0xc90fdap-21f);
            }
        } else if (mesh->flags & 0x800) {
            if (!(rt->flags & 0x2)) {
                EftSurf_StepAnim();
                rt->flags |= 0x2;
            }
        } else {
            mesh->u += mesh->du;
            mesh->v += mesh->dv;
            if (mesh->u > 0x800000p-23f) {
                mesh->u -= 0x800000p-23f;
            }
            if (mesh->v > 0x800000p-23f) {
                mesh->v -= 0x800000p-23f;
            }
        }
    }
}



s32 EftSurf_IsBoxVisible(Vec4 *min, Vec4 *max) {
    Vec4 corner[8];
    s32 sc[4];
    s32 count[5];
    s32 all = 0;
    s32 i;
    s16 code;

    memset(count, 0, sizeof(count));
    Vec4_Set(&corner[0], min->x, min->y, min->z, 0x800000p-23f);
    Vec4_Set(&corner[1], max->x, min->y, min->z, 0x800000p-23f);
    Vec4_Set(&corner[2], min->x, max->y, min->z, 0x800000p-23f);
    Vec4_Set(&corner[3], max->x, max->y, min->z, 0x800000p-23f);
    Vec4_Set(&corner[4], min->x, min->y, max->z, 0x800000p-23f);
    Vec4_Set(&corner[5], max->x, min->y, max->z, 0x800000p-23f);
    Vec4_Set(&corner[6], min->x, max->y, max->z, 0x800000p-23f);
    Vec4_Set(&corner[7], max->x, max->y, max->z, 0x800000p-23f);
    for (i = 0; i < 8; i++) {
        Vu0Cur_ProjectInt(sc, &corner[i]);
        sc[0] -= 0x700;
        sc[1] -= 0x720;
        if (sc[2] < 0) {
            count[4]++;
            code = 0x10;
        } else {
            code = 0x20;
            if (sc[0] < gBtlCamView->scissorX0) {
                count[0]++;
                code = 0x21;
            }
            if (gBtlCamView->scissorX1 + 1 < sc[0]) {
                count[1]++;
                code |= 2;
            }
            if (sc[1] < gBtlCamView->scissorY0) {
                count[2]++;
                code |= 4;
            }
            if (gBtlCamView->scissorY1 + 1 < sc[1]) {
                count[3]++;
                code |= 8;
            }
        }
        all |= code;
        if ((code & ~0x20) == 0) {
            return 1;
        }
    }
    if ((all & 1) + ((all & 2) >> 1) + ((all & 4) >> 2) + ((all & 8) >> 3) >= 2) {
        return 1;
    }
    return (all & 0x30) == 0x30;
}


static inline EftTexEntry *EftSurfRt_GetTex(EftSurfRt *rt, s32 idx) {
    return &rt->texTbl[idx];
}



static int Namek_LiquidLevel(int stage,int has,float native,float radius,float*out){
 if(stage==3){
  *out=60.f;
  if(radius==1200.f)*out=30.f;
  if(radius==4800.f)*out=120.f;
  return 1;
 }
 if(!has)return 0;
 *out=native;return 1;
}
void EftSurf_DrawMeshes(void) {
    extern int BtlStage_GetId(void);
    extern float BtlStage_GetRadius(void);
    float lavaY=0.f;
    int dyingNamek=BtlStage_GetId()==3;
    if(dyingNamek)Namek_LiquidLevel(3,0,0.f,BtlStage_GetRadius(),&lavaY);

    EftSurfVtx out[9];
    EftFVec diff;
    EftFVec cam;
    u64 tex[2];
    f32 dist[3];
    EftFVec fog[3];
    EftFVec light;
    f32 height;
    EftSurf * __ptr32 __uptr w = gEftSurf;
    EftSurfRt * __ptr32 __uptr rt = &w->rt;
    f32 distSq = rt->param.fadeDist * rt->param.fadeDist;
    f32 invDist = 0x800000p-23f / distSq;
    EftSurfTex * __ptr32 __uptr texs = w->file->texs;
    EftSurfMesh * __ptr32 __uptr mesh = w->file->meshes;
    s32 meshCount = w->file->meshCount;
    f32 bright;
    s32 i;
    s32 j;
    u64 tex0;
    s32 zBias;
    s32 near;
    s32 layer;

    memset(tex, 0, sizeof(tex));
    EftGfx_UpdateClipPlanes();
    gEftSurf->u.s.planes = EftGfx_GetClipPlanes();
    Vec4_Copy((Vec4 * __ptr32 __uptr )cam, &gBtlCamView->pos);
    BtlStage_GetWaterLevel(&height);
    cam[1] = height;
    bright = EftStage_GetTintScale();
    EftSurf_BeginDraw(0, 0);
    Vec3_Scale((Vec4 * __ptr32 __uptr )light, (Vec4 * __ptr32 __uptr )w->rt.param.colorA, bright);
    light[3] = rt->param.colorA[3] * 0x800000p-30f;
    if (rt->texTbl != 0) {
        tex[0] = EftSurfRt_GetTex(rt, rt->texA + rt->flip)->tex0;
        tex[1] = EftSurfRt_GetTex(rt, rt->texB + rt->flip)->tex0;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (i = 0; i < meshCount; i++, mesh++) {
        s32 flags;
        f32 u;
        f32 fade;
        f32 v;
        EftSurfTri * __ptr32 __uptr tri;
        s32 triCount;

        flags = mesh->flags;


        tex0 = 0;
        if (!(flags & 0x800)) {
            if (mesh->tex < 0 || mesh->tex >= w->file->texCount) {
                continue;
            }
            tex0 = texs[mesh->tex].tex0;
        }



        u = mesh->u;
        fade = 0x800000p-23f;
        v = mesh->v;
        zBias = mesh->zBias;
        tri = mesh->tris;
        triCount = mesh->triCount;
        if (flags & 0x60) {
            continue;
        }
        if (!EftSurf_IsBoxVisible(&mesh->boxMin, &mesh->boxMax)) {
            continue;
        }
        if (flags & 0x200) {
            f32 d;

            Vec4_Sub((Vec4 * __ptr32 __uptr )diff, &mesh->center, (Vec4 * __ptr32 __uptr )cam);
            d = Vec3_Dot((Vec4 * __ptr32 __uptr )diff, (Vec4 * __ptr32 __uptr )diff);
            if (d > 0x9c4000p-6f) {
                continue;
            }
            if (d > 0x9c4000p-8f) {
                fade -= (d - 0x9c4000p-8f) / 0xea6000p-7f;
            }
        }
        layer = 1;
        if (!(flags & 0x8)) {
            layer = (flags & 0x10) ? 2 : 0;
        }
        for (j = 0; j < triCount; j++, tri++) {
            s32 k;

            dist[0] = Vec3_DistSq((Vec4 * __ptr32 __uptr )tri->v[0].pos, (Vec4 * __ptr32 __uptr )cam);
            dist[1] = Vec3_DistSq((Vec4 * __ptr32 __uptr )tri->v[1].pos, (Vec4 * __ptr32 __uptr )cam);
            dist[2] = Vec3_DistSq((Vec4 * __ptr32 __uptr )tri->v[2].pos, (Vec4 * __ptr32 __uptr )cam);
            near = 1;
            for (k = 0; k < 3; k++) {
                ClipVtx_Set(&out[k], tri->v[k].pos, tri->v[k].st, tri->v[k].color);
                out[k].pos[3] = 0x800000p-23f;
                /* Namek's animated lava material has a shallow sheet below
                   the solid crust. Keep the original cascades and deep pools.
                   Change the transient world position before clipping only. */
                if(dyingNamek && mesh->tex==1 && out[k].pos[1]>=0.f && out[k].pos[1]<lavaY)
                    out[k].pos[1]=lavaY;
                out[k].st[2] = 0x800000p-23f;
                out[k].st[3] = 0x800000p-23f;
                if (flags & 0x80) {
                    if (out[k].st[1] < 0x800000p-24f) {
                        out[k].st[0] += Mathf_Sin(u) * 0xccccccp-28f;
                    } else {
                        out[k].st[0] -= Mathf_Sin(u) * 0xccccccp-28f;
                    }
                    out[k].st[1] += v;
                } else if (flags & 0x800) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )out[k].color, (Vec4 * __ptr32 __uptr )light);
                    out[k].color[3] *= tri->v[k].color[3];
                    if (dist[k] > distSq) {
                        dist[k] = distSq;
                    }
                    if (dist[k] > 0xc5c100p-6f) {
                        near = 0;
                    }
                    fog[k][3] = 0x800000p-23f - dist[k] * invDist;
                    if (fog[k][3] > 0x800000p-23f) {
                        fog[k][3] = 0x800000p-23f;
                    } else if (fog[k][3] < 0x0p0f) {
                        fog[k][3] = 0x0p0f;
                    }
                } else {
                    out[k].st[0] += u;
                    out[k].st[1] += v;
                    out[k].color[3] *= fade;
                }
                Vec3_Scale((Vec4 * __ptr32 __uptr )out[k].color, (Vec4 * __ptr32 __uptr )out[k].color, bright);
            }
            if ((flags & (0x400 | 0x800)) == (0x400 | 0x800)) {
                if (near) {
                    EftSurf_DrawReflectTriClipped(out, tex, (Vec4 * __ptr32 __uptr )fog);
                } else {
                    EftSurf_DrawReflectTri(out, tex, (Vec4 * __ptr32 __uptr )fog);
                }
            } else if (flags & 0x400) {
                if (near) {
                    EftSurf_DrawTriClipped(out, tex0);
                } else {
                    EftSurf_DrawTri(out, tex0);
                }
            } else if (flags & 0x800) {
                EftSurf_DrawPolyOtClipped(out, 0, tex, (Vec4 * __ptr32 __uptr )fog, zBias);
            } else {
                EftSurf_DrawTriOtClipped(out, layer, 1, 0, tex0, zBias);
            }
        }
    }
    EftSurf_EndDraw(0);
    Vu0Cur_Pop();
}






void EftSurf_PutTri(s32 *xyz0, s32 *xyz1, s32 *xyz2, Vec4 *st0, Vec4 *st1, Vec4 *st2, Vec4 *rgba0, Vec4 *rgba1,
                    Vec4 *rgba2, u64 tex0) {
    u64 * __ptr32 __uptr p;

    p = Dma_BeginDirect();
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(12) << 60));
    p[1] = 0xF52152152160;
    p += 2;
    p[0] = 0x5B;
    p[1] = tex0;
    p += 2;
    ((u32 * __ptr32 __uptr )p)[0] = ((u64)(s32)(rgba0)->x | ((u64)(s32)(rgba0)->y << 8) | ((u64)(s32)(rgba0)->z << 16) | ((u64)(s32)(rgba0)->w << 24));
    ((u32 * __ptr32 __uptr )p)[1] = *(u32 * __ptr32 __uptr )&st0->z;
    ((u32 * __ptr32 __uptr )p)[2] = *(u32 * __ptr32 __uptr )&st0->x;
    ((u32 * __ptr32 __uptr )p)[3] = *(u32 * __ptr32 __uptr )&st0->y;
    p += 2;
    ((u32 * __ptr32 __uptr )p)[0] = xyz0[0] | (xyz0[1] << 16);
    ((u32 * __ptr32 __uptr )p)[1] = xyz0[2];
    ((u32 * __ptr32 __uptr )p)[2] = ((u64)(s32)(rgba1)->x | ((u64)(s32)(rgba1)->y << 8) | ((u64)(s32)(rgba1)->z << 16) | ((u64)(s32)(rgba1)->w << 24));
    ((u32 * __ptr32 __uptr )p)[3] = *(u32 * __ptr32 __uptr )&st1->z;
    p += 2;
    ((u32 * __ptr32 __uptr )p)[0] = *(u32 * __ptr32 __uptr )&st1->x;
    ((u32 * __ptr32 __uptr )p)[1] = *(u32 * __ptr32 __uptr )&st1->y;
    ((u32 * __ptr32 __uptr )p)[2] = xyz1[0] | (xyz1[1] << 16);
    ((u32 * __ptr32 __uptr )p)[3] = xyz1[2];
    p += 2;
    ((u32 * __ptr32 __uptr )p)[0] = ((u64)(s32)(rgba2)->x | ((u64)(s32)(rgba2)->y << 8) | ((u64)(s32)(rgba2)->z << 16) | ((u64)(s32)(rgba2)->w << 24));
    ((u32 * __ptr32 __uptr )p)[1] = *(u32 * __ptr32 __uptr )&st2->z;
    ((u32 * __ptr32 __uptr )p)[2] = *(u32 * __ptr32 __uptr )&st2->x;
    ((u32 * __ptr32 __uptr )p)[3] = *(u32 * __ptr32 __uptr )&st2->y;
    p += 2;
    ((u32 * __ptr32 __uptr )p)[0] = xyz2[0] | (xyz2[1] << 16);
    ((u32 * __ptr32 __uptr )p)[1] = xyz2[2];
    p[1] = 0;
    p += 2;
    Dma_EndDirect(p);
}



void EftSurf_BeginDraw(s32 blend, s32 noDepthTest) {
    u64 * __ptr32 __uptr p;
    s32 ztst = 3;

    if (noDepthTest) {
        ztst = 1;
    }
    p = Dma_BeginDirect();
    p[0] = ((u64)(14) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    if (blend == 0) {
        p[0] = 0x44;
        p[1] = 0x42;
        p += 2;
    } else if (blend == 1) {
        p[0] = 0x48;
        p[1] = 0x42;
        p += 2;
    } else if (blend == 2) {
        p[0] = 0x42;
        p[1] = 0x42;
        p += 2;
    }
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = ((u64)ztst << 17) | 0x10000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x08;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = 0x48;
    p[1] = 0x43;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x15;
    p += 2;
    p[0] = ((u64)ztst << 17) | 0x10000;
    p[1] = 0x48;
    p += 2;
    p[0] = 0;
    p[1] = 0x09;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4F;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4D;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x19;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x1FF) << 16) | ((u64)(0) << 32) | ((u64)(0x1BF) << 48));
    p[1] = 0x41;
    p += 2;
    Dma_EndDirect(p);
}



void EftSurf_EndDraw(s32 arg) {
    u64 * __ptr32 __uptr p;
    s32 clamp = arg == 0;

    p = Dma_BeginDirect();
    p[0] = ((u64)(11) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x50000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(clamp) | ((u64)(clamp) << 2) | ((u64)(0) << 4) | ((u64)(0) << 14) | ((u64)(0) << 24) | ((u64)(0) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x43;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x15;
    p += 2;
    p[0] = 0x50000;
    p[1] = 0x48;
    p += 2;
    p[0] = ((u64)(clamp) | ((u64)(clamp) << 2) | ((u64)(0) << 4) | ((u64)(0) << 14) | ((u64)(0) << 24) | ((u64)(0) << 34));
    p[1] = 0x09;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    p[1] = 0x4F;
    p += 2;
    Dma_EndDirect(p);
}



static inline s32 EftSurf_IsOffScreen(s32 *xyz) {
    s32 xMin = 0x6F0;
    s32 xMax = 0x910;
    s32 yMax = 0x8F0;
    s32 yMin = 0x710;

    if (!BtlScene_IsSingleView()) {
        if (!BtlScene_IsSecondView()) {
            xMax = 0x810;
        } else {
            xMin = 0x7F0;
        }
    }
    if (xyz[2] <= 0) {
        return 1;
    }
    if (xyz[0] >= xMax << 4) {
        return 1;
    }
    if (xyz[0] <= xMin << 4) {
        return 1;
    }
    if (xyz[1] >= yMax << 4) {
        return 1;
    }
    if (xyz[1] <= yMin << 4) {
        return 1;
    }
    return 0;
}


void EftSurf_DrawTri(EftSurfVtx *tri, u64 tex0) {
    s32 xyz[3][4];
    Vec4 st[3];

    ClipPoly_ProjectCur(xyz, st, tri, 3);
    if (EftSurf_IsOffScreen(xyz[0]) && EftSurf_IsOffScreen(xyz[1]) && EftSurf_IsOffScreen(xyz[2])) {
        return;
    }
    EftSurf_PutTri(xyz[0], xyz[1], xyz[2], &st[0], &st[1], &st[2], (Vec4 * __ptr32 __uptr )tri[0].color, (Vec4 * __ptr32 __uptr )tri[1].color, (Vec4 * __ptr32 __uptr )tri[2].color,
                   tex0);
}


void EftSurf_DrawTriClipped(EftSurfVtx *tri, u64 tex0) {




    EftSurfVtx portPoly[16];
    __builtin_memcpy(portPoly, tri, 3 * sizeof(EftSurfVtx));
    tri = portPoly;

    EftScreenPos xyz[9];
    Vec4 st[9];
    Vec4 * __ptr32 __uptr plane = gEftSurf->u.s.planes;
    s32 count = 3;
    s32 i;

    for (i = 4; i >= 0; i--) {
        count = ClipPoly_ClipPlane(tri, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((s32 (* __ptr32 __uptr )[4])xyz, st, tri, count);
        for (i = 2; i < count; i++) {
            if (xyz[0].z > 0xFFFFFF) {
                xyz[0].z = 0xFFFFFF;
            }
            if (xyz[i - 1].z > 0xFFFFFF) {
                xyz[i - 1].z = 0xFFFFFF;
            }
            if (xyz[i].z > 0xFFFFFF) {
                xyz[i].z = 0xFFFFFF;
            }
            EftSurf_PutTri(&xyz[0].x, &xyz[i - 1].x, &xyz[i].x, &st[0], &st[i - 1], &st[i], (Vec4 * __ptr32 __uptr )tri[0].color,
                           (Vec4 * __ptr32 __uptr )tri[i - 1].color, (Vec4 * __ptr32 __uptr )tri[i].color, tex0);
        }
    }
}


void EftSurf_DrawReflectTri(EftSurfVtx *tri, u64 *tex, Vec4 *fog) {
    s32 xyz[3][4];
    Vec4 st[3];

    ClipPoly_ProjectCur(xyz, st, tri, 3);
    if (EftSurf_IsOffScreen(xyz[0]) && EftSurf_IsOffScreen(xyz[1]) && EftSurf_IsOffScreen(xyz[2])) {
        return;
    }
    EftSurf_DrawTriDirect(xyz[0], xyz[1], xyz[2], (Vec4 * __ptr32 __uptr )tri[0].color, (Vec4 * __ptr32 __uptr )tri[1].color, (Vec4 * __ptr32 __uptr )tri[2].color, &st[0], &st[1],
                          &st[2], 0, tex, fog, 2);
}


void EftSurf_DrawReflectTriClipped(EftSurfVtx *tri, u64 *tex, Vec4 *fog) {




    EftSurfVtx portPoly[16];
    __builtin_memcpy(portPoly, tri, 3 * sizeof(EftSurfVtx));
    tri = portPoly;

    s32 xyz[9][4];
    Vec4 st[9];
    Vec4 * __ptr32 __uptr plane = gEftSurf->u.s.planes;
    s32 count = 3;
    s32 i;

    for (i = 4; i >= 0; i--) {
        count = ClipPoly_ClipPlane(tri, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur(xyz, st, tri, count);
        for (i = 2; i < count; i++) {
            EftSurf_DrawTriDirect(xyz[0], xyz[i - 1], xyz[i], (Vec4 * __ptr32 __uptr )tri[0].color, (Vec4 * __ptr32 __uptr )tri[i - 1].color,
                                  (Vec4 * __ptr32 __uptr )tri[i].color, &st[0], &st[i - 1], &st[i], 0, tex, fog, 2);
        }
    }
}


typedef struct EftSurfXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftSurfXyzf;

typedef struct EftSurfRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftSurfRgbaq;

typedef struct EftSurfSt {
    f32 s, t;
} EftSurfSt;


typedef struct EftSurfTriPkt {
               u32 dmaTag;
               struct EftSurfTriPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftSurfRgbaq rgbaq0;
               EftSurfSt st0;
               EftSurfXyzf xyz0;
               EftSurfRgbaq rgbaq1;
               EftSurfSt st1;
               EftSurfXyzf xyz1;
               EftSurfRgbaq rgbaq2;
               EftSurfSt st2;
               EftSurfXyzf xyz2;
               u64 nop;
} EftSurfTriPkt;



static inline void EftSurf_QueueTri(EftScreenPos *v0, EftScreenPos *v1, EftScreenPos *v2, f32 *c0, f32 *c1, f32 *c2,
                                    Vec4 *uv0, Vec4 *uv1, Vec4 *uv2, s32 layer, s32 z, u64 tex0) {
    s32 abe = 1;
    s32 l;
    EftSurfTriPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;

    if (c0[3] < 0xccccccp-27f && c1[3] < 0xccccccp-27f && c2[3] < 0xccccccp-27f) {
        return;
    }
    if (layer < 0) {
        layer = 0;
        abe = 0;
    }
    p = (EftSurfTriPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->prim = ((u64)abe << 6) | 0x1B;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42142142160;
    p->next = 0;
    p->nop = 0;
    p->rgbaq0.r = c0[0];
    p->rgbaq0.g = c0[1];
    p->rgbaq0.b = c0[2];
    p->rgbaq0.a = c0[3];
    p->rgbaq0.q = uv0->z;
    p->rgbaq1.r = c1[0];
    p->rgbaq1.g = c1[1];
    p->rgbaq1.b = c1[2];
    p->rgbaq1.a = c1[3];
    p->rgbaq1.q = uv1->z;
    p->rgbaq2.r = c2[0];
    p->rgbaq2.g = c2[1];
    p->rgbaq2.b = c2[2];
    p->rgbaq2.a = c2[3];
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->rgbaq2.q = uv2->z;
    p->tex0 = tex0;
    p->st0.s = uv0->x;
    p->st0.t = uv0->y;
    p->st1.s = uv1->x;
    p->st1.t = uv1->y;
    p->st2.s = uv2->x;
    p->st2.t = uv2->y;
    p->xyz0.x = v0->x;
    p->xyz0.y = v0->y;
    p->xyz0.z = v0->z;
    p->xyz0.f = 0xFF;
    p->xyz1.x = v1->x;
    p->xyz1.y = v1->y;
    p->xyz1.z = v1->z;
    p->xyz1.f = 0xFF;
    p->xyz2.x = v2->x;
    p->xyz2.y = v2->y;
    p->xyz2.z = v2->z;
    p->xyz2.f = 0xFF;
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



void EftSurf_DrawTriOtClipped(EftSurfVtx *tri, s32 layer, s32 unused, s32 flipZ, u64 tex0, s32 zBias) {




    EftSurfVtx portPoly[16];
    __builtin_memcpy(portPoly, tri, 3 * sizeof(EftSurfVtx));
    tri = portPoly;

    EftScreenPos xyz[9];
    Vec4 st[9];
    Vec4 * __ptr32 __uptr plane = gEftSurf->u.s.planes;
    s32 count = 3;
    s32 i;

    for (i = 4; i >= 0; i--) {
        count = ClipPoly_ClipPlane(tri, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur((s32 (* __ptr32 __uptr )[4])xyz, st, tri, count);
        for (i = 2; i < count; i++) {
            s32 z = xyz[0].z >> 8;

            if (flipZ) {
                z = 0x1000 - z;
            }
            if (xyz[0].z > 0xFFFFFF) {
                xyz[0].z = 0xFFFFFF;
            }
            if (xyz[i - 1].z > 0xFFFFFF) {
                xyz[i - 1].z = 0xFFFFFF;
            }
            if (xyz[i].z > 0xFFFFFF) {
                xyz[i].z = 0xFFFFFF;
            }
            EftSurf_QueueTri(&xyz[0], &xyz[i - 1], &xyz[i], tri[0].color, tri[i - 1].color, tri[i].color, &st[0],
                             &st[i - 1], &st[i], layer, z - zBias, tex0);
        }
    }
}



void EftSurf_BuildPalettes(void) {
    EftSurfRt * __ptr32 __uptr rt;

    if (gEftSurf != 0) {
        rt = &gEftSurf->rt;
        if (rt->flags & 0x8) {
            if (!(rt->flags & 0x4)) {
                rt->flip = (rt->flip + 1) & 1;
                EftSurf_RenderPalettes();
                rt->flags |= 0x4;
            }
        }
    }
}



void EftSurf_StepAnim(void) {
    EftSurf * __ptr32 __uptr w = gEftSurf;
    EftSurfRt * __ptr32 __uptr rt = &w->rt;
    Mtx44 * __ptr32 __uptr frame = &w->rt.frame;
    f32 step = (f32)rt->param.animSpeed / (f32)rt->animCount;
    EftFVec a[3] = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0xa00000p-20f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0x0p0f, 0x0p0f, 0xa00000p-20f, 0x800000p-23f } };
    EftFVec b[3] = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0xa00000p-20f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0x0p0f, 0xa00000p-20f, 0x0p0f, 0x800000p-23f } };
    EftFVec dir;
    EftFVec tmp;

    tmp[0] = rt->param.lightDir.x;
    tmp[1] = rt->param.lightDir.y;
    tmp[2] = rt->param.lightDir.z;
    tmp[3] = 0x800000p-23f;
    *(EftVec * __ptr32 __uptr )dir = *(EftVec * __ptr32 __uptr )tmp;
    EftMath_CalcTangentFrame(frame, (EftVec * __ptr32 __uptr )a, (EftVec * __ptr32 __uptr )b);
    rt->light.x = Vec3_Dot((Vec4 * __ptr32 __uptr )dir, (Vec4 * __ptr32 __uptr )frame->m[0]);
    rt->light.y = Vec3_Dot((Vec4 * __ptr32 __uptr )dir, (Vec4 * __ptr32 __uptr )w->rt.frame.m[1]);
    rt->light.z = Vec3_Dot((Vec4 * __ptr32 __uptr )dir, (Vec4 * __ptr32 __uptr )w->rt.frame.m[2]);
    rt->light.w = 0x800000p-23f;
    rt->animAcc += step;
    if (rt->animAcc >= 0x800000p-23f) {
        rt->animAcc = 0x0p0f;
        rt->animFrame++;
    }
    if (rt->animFrame > rt->animCount - 1) {
        rt->animFrame = 0;
    }
}


static void EftSurf_QueueReflection(EftSurfRt *rt, s32 flip) {
    EftTexEntry * __ptr32 __uptr src = EftSurfRt_GetTex(rt, rt->animFrame);
    EftTexEntry * __ptr32 __uptr diffuse = EftSurfRt_GetTex(rt, rt->texA + flip);
    EftTexEntry * __ptr32 __uptr specular = EftSurfRt_GetTex(rt, rt->texB + flip);
    u64 image;

    src->tex0 = EftVram_AddImage(src, 1, 0);
    image = src->tex0 & ~(0x3FFFULL << 37);
    diffuse->tex0 = image | ((u64)EftVram_AddClut(diffuse) << 37);
    specular->tex0 = image | ((u64)EftVram_AddClut(specular) << 37);
}




void EftSurf_RenderPalettes(void) {
    Mtx44 view;
    EftSurfRt * __ptr32 __uptr rt;
    EftTexEntry * __ptr32 __uptr src;
    EftTexEntry * __ptr32 __uptr dst;
    EftTexEntry * __ptr32 __uptr dst2;

    if (gEftSurf == 0) {
        return;
    }
    rt = &gEftSurf->rt;
    if (!(rt->flags & 0x8)) {
        return;
    }
    src = EftSurfRt_GetTex(rt, rt->animFrame);
    *rt->buf[0].clut = src->def->data->clut;
    memset(rt->buf[1].clut, 0, sizeof(EftSurfClut));
    EftGfx_LightClutDiffuse(rt->buf[1].clut, rt->buf[0].clut, *(Vec4 * __ptr32 __uptr )(&rt->light), (u32)rt->param.colorB[0], (u32)rt->param.colorB[1], (u32)rt->param.colorB[2]);

    memset(rt->buf[2].clut, 0, sizeof(EftSurfClut));
    Mtx_StoreIdentity(&view);
    if (!Battle_IsSplitScreen()) {
        Mtx_Copy(&view, &gBtlCamView->world2view2);
    } else {
        view.m[1][2] = 0x800000p-24f;
    }
    EftGfx_LightClutSpecular(rt->buf[2].clut, rt->buf[0].clut, *(Mtx44 * __ptr32 __uptr )(&view), *(Mtx44 * __ptr32 __uptr )(&rt->frame), *(Vec4 * __ptr32 __uptr )(&rt->light), rt->param.unk30);

    dst = EftSurfRt_GetTex(rt, rt->texA + rt->flip);
    dst2 = EftSurfRt_GetTex(rt, rt->texB + rt->flip);
    dst->def->data->clut = *rt->buf[1].clut;
    dst2->def->data->clut = *rt->buf[2].clut;
    if (!(rt->flags & 0x10)) {
        EftSurf_QueueReflection(rt, rt->flip);
    }
    rt->flags &= ~0x10;
# 2080 "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c"
}
