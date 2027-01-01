# 1 "/src/src/battle/stg_c.c"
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
# 1 "/src/src/battle/stg_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/stg_c.c" 2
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
# 3 "/src/src/battle/stg_c.c" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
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
# 6 "include/battle/btl_cam.h" 2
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
# 4 "/src/src/battle/stg_c.c" 2
# 1 "include/battle/btl_demo_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_demo_cam.h" 2
# 25 "include/battle/btl_demo_cam.h"
typedef struct DemoCamKey {
               u32 flags;
               f32 time;
               f32 value;
               u8 unkC[0x14];
} DemoCamKey;


typedef struct DemoCamChannel {
               s32 index;
               DemoCamKey * __ptr32 __uptr keys;
               s32 keyCount;
               s32 unkC;
} DemoCamChannel;


typedef union DemoCamPose {
    f32 v[8];
    struct {
                   f32 pos[3];
                   f32 rot[3];
                   s32 frame;
                   f32 unk1C;
    } f;
} DemoCamPose;


typedef struct DemoCamAnim {
               s32 unk0;
               s32 needsFixup;
               DemoCamChannel * __ptr32 __uptr channels;
               s32 channelCount;
               s32 unk10;
               f32 length;
               DemoCamPose * __ptr32 __uptr defaults;
               u8 * __ptr32 __uptr unk1C;
               s32 version;
} DemoCamAnim;
# 71 "include/battle/btl_demo_cam.h"
typedef struct DemoCam {
                View view;
                Mtx44 base;
                DemoCamPose pose;
                DemoCamAnim * __ptr32 __uptr anim;
                u8 unk2C4[0xC];
                Vec4 fixedPos;
                Vec4 fixedRot;
                f32 time;
                f32 prevTime;
                s32 unk2F8;
                s32 unk2FC;
                void * __ptr32 __uptr obj;
                void * __ptr32 __uptr chr;
                s32 flags;
                CamShake shake;
                s32 fixed;
                s32 scaleHeight;
                u8 unk334[0xC];
} DemoCam;

extern DemoCam * __ptr32 __uptr gDemoCam;

void DemoCam_FixupAnim(DemoCamAnim *anim);
void DemoCam_EvalAnim(DemoCamPose *out, f32 time);
DemoCam *DemoCam_Get(void);
void DemoCam_Reset(void);
void DemoCam_Init(void);
void DemoCam_Term(void);
void DemoCam_SetAnim(DemoCamAnim *anim);
s32 DemoCam_Update(void);
void DemoCam_SetBase(Mtx44 *base);
f32 DemoCam_GetLength(void);
f32 DemoCam_GetTime(void);
void DemoCam_SetTime(f32 time);
s32 DemoCam_IsActive(void);
s32 DemoCam_IsInUse(void);
void DemoCam_Start(void);
void DemoCam_StartAuto(void);
void DemoCam_StartAutoOnce(void);
void DemoCam_Stop(void);
void DemoCam_SetObj(void *obj);
void DemoCam_SetChr(void *chr);
void DemoCam_AddShake(f32 time);
f32 DemoCam_GetShakeTime(void);
void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_GetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_SetScaleHeight(s32 on);
void DemoCam_ClearFixed(void);
s32 DemoCam_IsFixed(void);
void DemoCam_PlayObjAnim(s32 objId, s32 idx);
void DemoCam_PlayCharAnim0(s32 objId);
void DemoCam_PlayCharAnim1(s32 objId);
void DemoCam_PlayCharAnim2(s32 objId);
s32 DemoCam_PlayStageAnim(s32 idx);
# 5 "/src/src/battle/stg_c.c" 2
# 1 "include/battle/stg_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_c.h" 2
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
# 6 "include/battle/stg_c.h" 2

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
# 8 "include/battle/stg_c.h" 2
# 39 "include/battle/stg_c.h"
typedef struct StgCurveKey {
               Vec4 pos;
               Vec4 tanOut;
               Vec4 tanIn;
               Vec4 unk30;
} StgCurveKey;


typedef struct StgCurve {
               StgCurveKey key[3];
               s32 count;
               s32 padC4[3];
} StgCurve;





typedef struct StgHaze {
                 u8 packet[0x490];
                 u8 * __ptr32 __uptr clut;
                 u8 upload[0x20];
                 u16 clutBase;
                 u8 pad4B6[0xA];
                 s8 targetX[50][20];
                 s8 targetY[50][20];
                 s8 curX[50][20];
                 s8 curY[50][20];
                 s32 cols;
                 s32 rows;
                 s32 ampX;
                 s32 ampY;
                 u32 color;
                 s32 period;
                 s32 frame;
                 f32 follow;
                 StgCurve curve;
                 u8 pad1550[0x30];
} StgHaze;


typedef struct StgHazeParam {
               s32 unk0;
               u8 color[4];
               u8 key[6];
               u8 cols;
               u8 rows;
               u8 ampX;
               u8 ampY;
               u8 period;
               u8 pad13;
               f32 follow;
} StgHazeParam;




typedef struct StgHazeDraw {
               GsQword * __ptr32 __uptr p;
} StgHazeDraw;
# 107 "include/battle/stg_c.h"
typedef struct StgTint {
               Vec4 color;
               Vec4 from;
               Vec4 to;
               Vec4 delta;
               Ramp ramp;
               u8 flags;
               u8 pad59[7];
} StgTint;



typedef struct StgTintWork {
                StgTint slot[4];
                s32 unk180;
                s32 pad184[3];
} StgTintWork;



typedef struct StgTintColor {
    f32 x, y, z, w;
} __attribute__((aligned(16))) StgTintColor;


typedef struct StgBlur {
               s32 unk0;
               s32 pad4[3];
               Vec4 center;
               f32 scale;
               s32 passes;
               f32 shiftX;
               f32 shiftY;
               u64 color01;
               u32 color2;
               u32 color3;
               s32 screenSpace;
               s32 pad44[3];
} StgBlur;




typedef struct StgBlurDraw {
               GsQword * __ptr32 __uptr p;
} StgBlurDraw;

void StgFog_SetColor(s32 r, s32 g, s32 b, s32 a);
StgCurve *StgFog_GetCurve(void);
void StgFog_RebuildClut(void);

f32 StgCurve_AddSegment(StgCurve *curve, f32 *table, StgCurveKey *k0, StgCurveKey *k1, s32 steps);
void StgCurve_Build(StgCurve *curve, f32 *table);

void StgHaze_BeginDraw(StgHazeDraw *d, StgHaze *haze, s32 x0, s32 x1, s32 width, s32 w, s32 srcW, s32 h);
void StgHaze_EndDraw(StgHazeDraw *d);
void StgHaze_PutStripTag(StgHazeDraw *d, StgHaze *haze, s32 nVerts);
void StgHaze_EndStrip(StgHazeDraw *d);
void StgHaze_PutVertex(StgHazeDraw *d, s32 u, s32 v, s32 x, s32 y);
void StgHaze_Create(StgHaze *haze, u16 clutBase);
void StgHaze_BuildClut(StgHaze *haze, StgCurve *curve, f32 scale);
void StgHaze_Init(u16 clutBase);
void StgHaze_Term(void);
void StgHaze_Reset(void);
void StgHaze_UpdateClut(StgHaze *haze, s32 split, s32 view);
void StgHaze_Step(StgHaze *haze, s32 split, s32 view);
void StgHaze_Draw(StgHaze *haze, s32 split, s32 view);
void StgHaze_DrawView(s32 split, s32 view);
void StgHaze_DrawAll(void);
void StgHaze_SetParams(StgHazeParam *param);
void StgHaze_SetGrid(s32 view, s32 cols, s32 rows);
void StgHaze_SetAmplitude(s32 view, s32 ampX, s32 ampY);
void StgHaze_SetColor(s32 view, s32 r, s32 g, s32 b, s32 a);
void StgHaze_SetSpeed(s32 view, s32 period, f32 follow);
StgCurve *StgHaze_GetCurve(s32 view);
void StgHaze_RebuildClut(s32 view);

void StgFx_SetDisabled(s32 disabled);
void StgFx_Reset(void);
void StgFx_Init(void);
void StgFx_Term(void);
void StgFx_DrawPre(void);
void StgFx_DrawNop(void);
void StgFx_DrawPost(void);
void StgFx_DrawOverlay(void);
void StgFx_DrawPreNoCheck(void);

void StgTint_CalcColor(StgTint *tint);
void StgTint_Reset(void);
void StgTint_Init(void);
void StgTint_Update(void);
void StgTint_Release(void);
void StgTint_DrawBack(void);
void StgTint_Nop(void);
void StgTint_DrawFront(void);
void StgTint_Start(u32 slot, s32 dir, f32 seconds);
void StgTint_GetColor0(s32 *out);
StgTintWork *StgTint_GetWork(void);
s32 StgTint_IsOn(u32 slot);

void StgBlur_BeginDraw(StgBlurDraw *d, s32 x0, s32 x1, s32 width, s32 h, s32 srcW, s32 srcH);
void StgBlur_EndDraw(StgBlurDraw *d);
void StgBlur_PutStripTag(StgBlurDraw *d, s32 nVerts, s32 unused);
void StgBlur_Nop(StgBlurDraw *d);
void StgBlur_Init(void);
void StgBlur_Term(void);
void StgBlur_Reset(void);
void StgBlur_Draw(s32 split, s32 view, Mtx44 *viewMtx);
void StgBlur_DrawAll(void);
void StgBlur_SetPasses(s32 view, s32 passes);
void StgBlur_SetScale(s32 view, f32 scale, f32 shiftX, f32 shiftY);
void StgBlur_SetCenter(s32 view, Vec4 *center, s32 screenSpace);
void StgBlur_SetColor0Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
void StgBlur_SetColor0(s32 view, u32 rgba);
void StgBlur_SetColor1Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
void StgBlur_SetColor1(s32 view, u32 rgba);
void StgBlur_SetColor2Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
void StgBlur_SetColor2(s32 view, u32 rgba);
void StgBlur_SetColor3Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
void StgBlur_SetColor3(s32 view, u32 rgba);
# 6 "/src/src/battle/stg_c.c" 2

# 1 "include/sys/fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/fade.h" 2
# 47 "include/sys/fade.h"
typedef Ramp FadeRamp;


typedef struct Fade {
               f32 color[4];
               f32 from[4];
               f32 to[4];
               f32 delta[4];
               FadeRamp ramp;
               s32 flags;
               s32 unk5C;
} Fade;


typedef struct FadeColors {
               f32 clear[4];
               f32 opaque[4];
} FadeColors;

extern Fade gFade[3];
extern FadeColors gFadeColors[3];

void Fade_DrawRect(Fade *fade);
void FadeSlot_Reset(Fade *fade);
void FadeSlot_SetPause(Fade *fade, s32 pause);
void FadeSlot_CalcColor(Fade *fade);
s32 FadeSlot_IsPaused(Fade *fade);
s32 FadeSlot_IsActive(Fade *fade);
s32 FadeSlot_IsDone(Fade *fade);
void FadeSlot_Update(Fade *fade);
void FadeSlot_Draw(Fade *fade);
void Fade_Init(void);
void Fade_Term(void);
void Fade_ResetAll(void);
void Fade_Reset(s32 idx);
void Fade_PauseAll(s32 pause);
void Fade_Pause(s32 idx, s32 pause);
s32 Fade_IsPaused(s32 idx);
s32 Fade_IsActive(s32 idx);
s32 Fade_IsDone(s32 idx);
void Fade_Start(s32 idx, s32 dir, f32 seconds);
void Fade_UpdateAll(void);
void Fade_DrawScreen(void);
void Fade_DrawSlot2(void);
# 8 "/src/src/battle/stg_c.c" 2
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
# 9 "/src/src/battle/stg_c.c" 2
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
# 10 "/src/src/battle/stg_c.c" 2


# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 13 "/src/src/battle/stg_c.c" 2







extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);


typedef struct StgFogView {
                u8 unk0[0x500];
                StgCurve curve;
                u32 color;
                s32 clearLast;
} StgFogView;

extern StgFogView * __ptr32 __uptr gStgFog;
extern void StgFog_BuildClut(StgFogView *fog, StgCurve *curve, s32 clearLast, f32 scale);



extern void *BtlStage_GetList50(void);
extern StgHazeParam *BtlStage_GetListA0(void);
extern u8 *BtlStage_GetList80(void);
extern s32 BtlStage_HasFeature(s32 feature);
extern f32 BtlStage_GetTop(void);


extern void StgPanBlur_Init(s32 base);
extern void StgPanBlur_Draw(void);
extern void StgPanBlur_Term(void);
extern void StgGlare_Update(void);
extern void StgGlare_Reset(void);
extern void StgGlare_Init(u16 base);
extern void StgGlare_Term(void);
extern void StgGlare_Draw(void);
extern void StgGlare_LoadParams(void);
extern void StgDepthTint_Rebuild(void);
extern void StgDepthTint_Init(u16 base);
extern void StgDepthTint_Term(void);
extern void StgDepthTint_Draw(void);
extern void StgDepthTint_LoadParams(void);
extern void GfxPost_InitNop(void);
extern void GfxPost_TermNop(void);
extern void GfxPost_DrawDepthClut(s32 mode, s32 base, s32 clutBase, u64 alpha);
extern void GfxPost_DrawTintRect(u64 alpha, Vec4 *color);
extern void GfxLens_Init(void);
extern void GfxLens_Stub107758(void);
extern void GfxLens_Clear(void);
extern void GfxLens_DrawFull(void);
extern void GfxWater_Init(void);
extern void GfxWater_Term(void);
extern void GfxWater_LoadStageColor(void);
extern void GfxWater_Draw(void);
extern void GfxDepthFog_Init(u16 base);
extern void GfxDepthFog_Draw(void);
extern void GfxClut_InitPacket(StgHaze *haze, u16 clutBase);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_ClearTrans(Mtx44 *m);
extern void ScrXfade_Init(void);
extern void ScrXfade_Term(void);
extern void ScrXfade_Reset(void);
extern void ScrXfade_Update(void);
extern void ScrXfade_PostDraw(void);
extern void ScrWarp_Init(void);
extern void ScrWarp_Term(void);
extern void ScrWarp_Reset(void);
extern void ScrWarp_Update(void);
extern void StgFog_Init(s32 base);
extern void StgFog_Term(void);
extern void StgFog_ResetColor(void);
extern void StgFog_Draw(void);
extern void StgFog_SetParams(void *param);


extern StgHaze * __ptr32 __uptr gStgHaze;

extern StgBlur * __ptr32 __uptr gStgBlur;

extern s32 * __ptr32 __uptr gStgFx;

extern StgTintWork gStgTint;

extern s32 gStgTintColor0[4];


void StgFog_SetColor(s32 r, s32 g, s32 b, s32 a) {
    gStgFog->color = r | (g << 8) | (b << 16) | (a << 24);
}


StgCurve *StgFog_GetCurve(void) {
    return &gStgFog->curve;
}


void StgFog_RebuildClut(void) {
    StgFogView * __ptr32 __uptr fog = gStgFog;

    StgFog_BuildClut(fog, &fog->curve, fog->clearLast, 0x800000p-23f);
}


f32 StgCurve_AddSegment(StgCurve *curve, f32 *table, StgCurveKey *k0, StgCurveKey *k1, s32 steps) {
    Vec4 p0;
    Vec4 p1;
    Vec4 t0;
    Vec4 t1;
    Vec4 out;
    s32 i;

    Vec4_Copy(&p0, &k0->pos);
    Vec4_Copy(&p1, &k1->pos);
    Vec4_Copy(&t0, &k0->tanOut);
    Vec4_Copy(&t1, &k1->tanIn);
    t0.x = -t0.x;
    t0.y = -t0.y;
    t0.z = -t0.z;
    for (i = 0; i <= steps; i++) {
        Vec3_Hermite(&out, &p0, &p1, &t0, &t1, (f32)i / (f32)steps);
        if (out.x < 0x0p0f) {
            out.x = 0x0p0f;
        }
        if (out.x > 0xff0000p-16f) {
            out.x = 0xff0000p-16f;
        }
        if (out.z < 0x0p0f) {
            out.z = 0x0p0f;
        }
        if (out.z > 0xff0000p-16f) {
            out.z = 0xff0000p-16f;
        }
        table[curve->count] = out.z / 0xff0000p-16f;
        if (curve->count < 0xFF) {
            curve->count++;
        }
    }
    return out.z;
}


void StgCurve_Build(StgCurve *curve, f32 *table) {
    Vec4 d;
    Vec4 t;
    s32 i;
    f32 last;
    StgCurveKey * __ptr32 __uptr key;

    key = curve->key;
    for (i = 0; i < 3; i++) {
        if (i != 0) {
            if (i != 2) {
            StgCurveKey * __ptr32 __uptr next = &curve->key[i + 1];
            StgCurveKey * __ptr32 __uptr prev = &curve->key[i - 1];
            Vec4_Sub(&d, &next->pos, &curve->key[i].pos);
            Vec4_Sub(&t, &next->pos, &prev->pos);
            Vec3_Normalize(&t, &t);
            ({ __auto_type __r2l1 = (Vec3_Length(&d)); __auto_type __r2l2 = (&t); __auto_type __r2l3 = (&t); Vec3_Scale(__r2l3, __r2l2, __r2l1); });
            Vec4_Copy(&curve->key[i].tanIn, &t);
            Vec4_Sub(&d, &prev->pos, &curve->key[i].pos);
            Vec4_Sub(&t, &prev->pos, &next->pos);
            Vec3_Normalize(&t, &t);
            ({ __auto_type __r2l4 = (Vec3_Length(&d)); __auto_type __r2l5 = (&t); __auto_type __r2l6 = (&t); Vec3_Scale(__r2l6, __r2l5, __r2l4); });
            Vec4_Copy(&curve->key[i].tanOut, &t);
            }
        }
    }
    curve->count = 0;
    for (i = 0; i < (s32)curve->key[0].pos.x; i++) {
        table[i] = 0x0p0f;
        curve->count++;
    }
    for (i = 0; i < 2; i++) {
        s32 steps;

        if (i == 0) {
            steps = (s32)curve->key[1].pos.x - (s32)curve->key[0].pos.x;
        } else {
            steps = (s32)curve->key[2].pos.x - (s32)curve->key[1].pos.x;
        }
        last = StgCurve_AddSegment(curve, table, &curve->key[i], &curve->key[i + 1], steps);
    }
    for (i = curve->count; i < 0x100; i++) {
        table[i] = last / 0xff0000p-16f;
    }
}


void StgHaze_BeginDraw(StgHazeDraw *d, StgHaze *haze, s32 x0, s32 x1, s32 width, s32 h, s32 tmpW, s32 tmpH) {
    Dma_AddData(haze->upload, 0x10);
    Dma_AddTexFlush();
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
    Dma_AddZbuf(0xE0, 1);
    GfxPost_DrawDepthClut(0, 0x1C00, haze->clutBase, 0x44);
    Dma_AddZbuf(0xE0, 0);
    d->p = (GsQword * __ptr32 __uptr )Dma_BeginDirect();
    Gfx_PutDefaultEnv(&d->p);
    d->p->d[0] = ((u64)(6) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    d->p->d[1] = 0xE;
    d->p++;
    d->p->d[0] = 0x30000;
    d->p->d[1] = 0x47;
    d->p++;
    d->p->d[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    d->p->d[1] = 0x4E;
    d->p++;
    d->p->d[0] = !(gGfx.frame & 1) ? 0x264020E00 : 0x264020000;
    d->p->d[1] = 0x06;
    d->p++;
    d->p->d[0] = 0x80150;
    d->p->d[1] = 0x4C;
    d->p++;
    d->p->d[0] = ((u64)(0) | ((u64)(tmpW - 1) << 16) | ((u64)(0) << 32) | ((u64)(tmpH - 1) << 48));
    d->p->d[1] = 0x40;
    d->p++;
    d->p->d[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(x0) << 4) | ((u64)(x1 - 1) << 14) | ((u64)(0) << 24) | ((u64)(h - 1) << 34));
    d->p->d[1] = 0x08;
    d->p++;
    Dma_PutTexStrips(&d->p, 0, 0, tmpW, tmpH, 0, 0, x0, 0, width + x0, h, 0, 0, 0x80808080, 0);
    d->p->d[0] = ((u64)(5) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    d->p->d[1] = 0xE;
    d->p++;
    d->p->d[0] = 0x264022A00;
    d->p->d[1] = 0x06;
    d->p++;
    d->p->d[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    d->p->d[1] = 0x4C;
    d->p++;
    d->p->d[0] = ((u64)(x0) | ((u64)(x1 - 1) << 16) | ((u64)(0) << 32) | ((u64)(h - 1) << 48));
    d->p->d[1] = 0x40;
    d->p++;
    d->p->d[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(tmpW - 1) << 14) | ((u64)(0) << 24) | ((u64)(tmpH - 1) << 34));
    d->p->d[1] = 0x08;
    d->p++;
    d->p->d[0] = 0x54;
    d->p->d[1] = 0x42;
    d->p++;
}


void StgHaze_EndDraw(StgHazeDraw *d) {
    Dma_EndDirect((u64 * __ptr32 __uptr )d->p);
}


void StgHaze_PutStripTag(StgHazeDraw *d, StgHaze *haze, s32 nVerts) {
    d->p->d[0] = 0x2400000000000001;
    d->p->d[1] = 0x10;
    d->p++;
    d->p->d[0] = 0x154;
    d->p->d[1] = (u64)haze->color | ((u64)0xFE00 << 46);
    d->p++;
    d->p->d[0] = (u64)nVerts | ((u64)0x9000 << 46);
    d->p->d[1] = 0x53;
    d->p++;
}


void StgHaze_EndStrip(StgHazeDraw *d) {
}


void StgHaze_PutVertex(StgHazeDraw *d, s32 u, s32 v, s32 x, s32 y) {
    d->p->d[0] = (u64)(x + 8) | ((u64)(y + 8) << 16);
    d->p->d[1] = (u64)((u << 4) + 0x7000) | ((u64)((v << 4) + 0x7200) << 16);
    d->p++;
}


void StgHaze_Create(StgHaze *haze, u16 clutBase) {
    GfxClut_InitPacket(haze, clutBase);
}


void StgHaze_BuildClut(StgHaze *haze, StgCurve *curve, f32 scale) {
    f32 table[0x100];
    u8 * __ptr32 __uptr clut;
    s32 i;

    clut = haze->clut;
    memset(table, 0, sizeof(table));
    StgCurve_Build(curve, table);
    for (i = 0; i < 0x100; i++) {
        s32 k = (i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1);

        k *= 4;
        clut[k + 0] = 0;
        clut[k + 1] = 0;
        clut[k + 2] = 0;
        clut[k + 3] = (u32)(table[i] * 0x800000p-16f * scale);
    }
}


void StgHaze_Init(u16 clutBase) {
    s32 i;

    gStgHaze = Heap_Alloc(sizeof(StgHaze) * 2, 0x40, 0, 2);
    memset(gStgHaze, 0, sizeof(StgHaze) * 2);
    for (i = 0; i < 2; i++) {
        StgHaze_Create(&gStgHaze[i], clutBase);
    }
    StgHaze_Reset();
}


void StgHaze_Term(void) {
    if (gStgHaze != 0) {
        Heap_Free(gStgHaze);
        gStgHaze = 0;
    }
}


void StgHaze_Reset(void) {
    StgHaze * __ptr32 __uptr haze = gStgHaze;
    s32 i;

    for (i = 0; i < 2; i++, haze++) {
        haze->cols = 20;
        haze->rows = 50;
        haze->ampX = 0x80;
        haze->ampY = 0x80;
        haze->color = 0x80808080;
        haze->period = 1;
        haze->frame = 0;
        haze->follow = 0xccccccp-27f;
    }
}



void StgHaze_UpdateClut(StgHaze *haze, s32 split, s32 view) {
    f32 y;
    f32 top;

    if (gBtlCam == 0) {
        y = gBtlCamView->pos.y;
    } else {
        y = gBtlCam->views[view].pos.y;
    }
    top = -BtlStage_GetTop();
    StgHaze_BuildClut(haze, &haze->curve, 0x800000p-23f - -y / top * 0x800000p-24f);
}


void StgHaze_Step(StgHaze *haze, s32 split, s32 view) {
    s32 cols;
    s32 rows;
    s32 i;
    s32 j;
    s8 * __ptr32 __uptr tx;
    s8 * __ptr32 __uptr ty;
    s8 * __ptr32 __uptr cx;
    s8 * __ptr32 __uptr cy;

    cols = haze->cols;
    rows = haze->rows;
    if (split) {
        cols /= 2;
    }
    if (haze->frame % haze->period == 0) {
        for (i = 0; i < rows; i++) {
            tx = haze->targetX[i];
            ty = haze->targetY[i];
            for (j = 0; j < cols; j++) {
                *tx++ = Rand_IntRange(-haze->ampX, haze->ampX);
                *ty++ = Rand_IntRange(-haze->ampY, haze->ampY);
            }
        }
    }
    for (i = 0; i < rows; i++) {
        tx = haze->targetX[i];
        ty = haze->targetY[i];
        cx = haze->curX[i];
        cy = haze->curY[i];
        for (j = 0; j < cols; j++) {
            *cx += (s32)((f32)(*tx - *cx) * haze->follow);
            tx++;
            cx++;
            *cy += (s32)((f32)(*ty - *cy) * haze->follow);
            ty++;
            cy++;
        }
    }
    haze->frame++;
}
# 426 "/src/src/battle/stg_c.c"
void StgHaze_Draw(StgHaze *haze, s32 split, s32 view) {
    StgHazeDraw d;
    s32 width;
    s32 widthPx;
    s32 xOffset;
    s32 cols;
    s32 y0;
    s32 y1;
    s32 v0;
    s32 v1;
    u16 x1;
    s32 rows;
    s32 row;
    s32 col;
    s32 px;
    s32 u;
    s32 x;
    s32 y;
    s32 h = 0xE0;
    s32 srcH = 0x1C0;
    s8 * __ptr32 __uptr cx;
    s8 * __ptr32 __uptr cy;

    width = 0x200;
    widthPx = 0x200;
    xOffset = 0;
    cols = haze->cols;
    rows = haze->rows;
    x1 = 0x200;
    if (split) {
        width = 0x100;
        xOffset = (view == 1) ? 0x100 : 0;
        x1 = xOffset + 0x100;
        cols /= 2;
        widthPx = 0x100;
    }
    StgHaze_BeginDraw(&d, haze, xOffset, x1, width, srcH, widthPx, h);
    for (row = 0; row < rows - 1; row++) {
        StgHaze_PutStripTag(&d, haze, cols * 2);
        cx = haze->curX[row];
        cy = haze->curY[row];
        y0 = (h * row / (rows - 1)) << 4;
        v0 = srcH * row / (rows - 1);
        y1 = (h * (row + 1) / (rows - 1)) << 4;
        v1 = srcH * (row + 1) / (rows - 1);
        for (col = 0; col < cols; col++) {
            u = col * width / (cols - 1) + xOffset;
            px = (col * widthPx / (cols - 1)) << 4;
            x = px + cx[0];
            y = y0 + cy[0];
            x = (x < 0) ? 0 : ((x > widthPx << 4) ? widthPx << 4 : x);
            y = (y < 0) ? 0 : ((y > h << 4) ? h << 4 : y);
            StgHaze_PutVertex(&d, u, v0, x, y);
            x = px + cx[1];
            y = y1 + cy[1];
            x = (x < 0) ? 0 : ((x > widthPx << 4) ? widthPx << 4 : x);
            y = (y < 0) ? 0 : ((y > h << 4) ? h << 4 : y);
            StgHaze_PutVertex(&d, u, v1, x, y);
            cx++;
            cy++;
        }
        StgHaze_EndStrip(&d);
    }
    StgHaze_EndDraw(&d);
}


void StgHaze_DrawView(s32 split, s32 view) {
    StgHaze * __ptr32 __uptr haze = &gStgHaze[view];

    StgHaze_UpdateClut(haze, split, view);
    if (!(Battle_GetWork()->flags & 0x100)) {
        StgHaze_Step(haze, split, view);
    }
    StgHaze_Draw(haze, split, view);
}


void StgHaze_DrawAll(void) {
    if (gBtlCam == 0) {
        StgHaze_DrawView(0, 0);
        return;
    }
    if (Battle_IsSplitScreen()) {
        if (DemoCam_IsActive()) {
            StgHaze_DrawView(0, 0);
        } else if (gBtlCam->cur->split == 0) {
            StgHaze_DrawView(0, gBtlCam->cur->index);
        } else {
            StgHaze_DrawView(1, 0);
            StgHaze_DrawView(1, 1);
        }
    } else {
        StgHaze_DrawView(0, gBtlCam->cur->index);
    }
}


void StgHaze_SetParams(StgHazeParam *param) {
    StgHaze * __ptr32 __uptr haze;
    s32 i;
    u8 * __ptr32 __uptr key;

    haze = gStgHaze;
    if (param == 0) {
        for (i = 0; i < 2; i++, haze++) {
            Vec4_Set(&haze->curve.key[0].pos, 0x0p0f, 0x0p0f, 0x800000p-16f, 0x800000p-23f);
            Vec4_Set(&haze->curve.key[1].pos, 0xc80000p-16f, 0x0p0f, 0x800000p-16f, 0x800000p-23f);
            Vec4_Set(&haze->curve.key[2].pos, 0xff0000p-16f, 0x0p0f, 0xff0000p-16f, 0x800000p-23f);
        }
    } else {
        key = param->key;
        for (i = 0; i < 2; i++) {
            StgHaze_SetGrid(i, param->cols, param->rows);
            StgHaze_SetAmplitude(i, param->ampX, param->ampY);
            StgHaze_SetColor(i, param->color[0], param->color[1], param->color[2], param->color[3]);
            StgHaze_SetSpeed(i, param->period, param->follow);
            Vec4_Set(&gStgHaze->curve.key[0].pos, key[0], 0x0p0f, key[1], 0x800000p-23f);
            Vec4_Set(&gStgHaze->curve.key[1].pos, key[2], 0x0p0f, key[3], 0x800000p-23f);
            Vec4_Set(&gStgHaze->curve.key[2].pos, key[4], 0x0p0f, key[5], 0x800000p-23f);
        }
    }
}


void StgHaze_SetGrid(s32 view, s32 cols, s32 rows) {
    gStgHaze[view].cols = cols;
    gStgHaze[view].rows = rows;
}


void StgHaze_SetAmplitude(s32 view, s32 ampX, s32 ampY) {
    gStgHaze[view].ampX = ampX;
    gStgHaze[view].ampY = ampY;
}


void StgHaze_SetColor(s32 view, s32 r, s32 g, s32 b, s32 a) {
    gStgHaze[view].color = r | (g << 8) | (b << 16) | (a << 24);
}


void StgHaze_SetSpeed(s32 view, s32 period, f32 follow) {
    gStgHaze[view].period = period;
    gStgHaze[view].follow = follow;
}


StgCurve *StgHaze_GetCurve(s32 view) {
    return &gStgHaze[view].curve;
}


void StgHaze_RebuildClut(s32 view) {
    StgHaze_UpdateClut(&gStgHaze[view], 0, 0);
}


void StgFx_SetDisabled(s32 disabled) {
    *gStgFx = disabled;
}


void StgFx_Reset(void) {
    *gStgFx = 0;
    StgHaze_Reset();
    StgBlur_Reset();
    ScrXfade_Reset();
    StgFog_ResetColor();
    ScrWarp_Reset();
    StgDepthTint_Rebuild();
    StgGlare_Reset();
    GfxLens_Clear();
    StgTint_Reset();
    StgHaze_SetParams(BtlStage_GetListA0());
    StgFog_SetParams(BtlStage_GetList50());
    StgDepthTint_LoadParams();
    GfxWater_LoadStageColor();
    StgGlare_LoadParams();
}


void StgFx_Init(void) {
    gStgFx = Heap_Alloc(4, 0x20, 0, 2);
    *gStgFx = 0;
    GfxPost_InitNop();
    StgHaze_Init(0x3E9C);
    StgBlur_Init();
    ScrXfade_Init();
    StgFog_Init(0x3E84);
    ScrWarp_Init();
    GfxWater_Init();
    GfxDepthFog_Init(0x3E80);
    StgDepthTint_Init(0x3E60);
    StgGlare_Init(0x3E88);
    GfxLens_Init();
    StgPanBlur_Init(0x3E98);
    StgTint_Init();
    StgFx_Reset();
}


void StgFx_Term(void) {
    StgHaze_Term();
    StgBlur_Term();
    ScrXfade_Term();
    StgFog_Term();
    ScrWarp_Term();
    GfxWater_Term();
    StgDepthTint_Term();
    StgGlare_Term();
    GfxLens_Stub107758();
    StgPanBlur_Term();
    GfxPost_TermNop();
    Heap_Free(gStgFx);
    gStgFx = 0;
}


void StgFx_DrawPre(void) {
    if (*gStgFx == 0) {
        StgTint_Update();
        GfxDepthFog_Draw();
        StgDepthTint_Draw();
        if (!(Battle_GetWork()->flags & 0x400000000000000)) {
            StgGlare_Update();
            StgGlare_Draw();
        }
        if (BtlStage_HasFeature(3) && !(Battle_GetWork()->flags & 0x400000000000000)) {
            StgFog_Draw();
        }
        if (BtlStage_HasFeature(0xD)) {
            StgPanBlur_Draw();
        }
        if (BtlStage_HasFeature(9)) {
            StgHaze_DrawAll();
        }
        StgTint_DrawBack();
    }
}


void StgFx_DrawNop(void) {
    if (*gStgFx == 0) {
        StgTint_Nop();
    }
}


void StgFx_DrawPost(void) {
    Fade_DrawSlot2();
    if (*gStgFx == 0) {
        GfxWater_Draw();
        extern int DF38CleanView(void);if(!DF38CleanView())StgBlur_DrawAll();
        GfxLens_DrawFull();
        ScrWarp_Update();
    }
}


void StgFx_DrawOverlay(void) {
    if (*gStgFx == 0) {
        ScrXfade_PostDraw();
        ScrXfade_Update();
        StgTint_DrawFront();
        StgTint_Release();
    }
}


void StgFx_DrawPreNoCheck(void) {
    if (*gStgFx == 0) {
        StgTint_Update();
        GfxDepthFog_Draw();
        StgDepthTint_Draw();
        StgGlare_Update();
        StgGlare_Draw();
        StgFog_Draw();
    }
}


void StgTint_CalcColor(StgTint *tint) {
    f32 t = tint->ramp.value;

    tint->color.x = tint->from.x + t * tint->delta.x;
    tint->color.y = tint->from.y + t * tint->delta.y;
    tint->color.z = tint->from.z + t * tint->delta.z;
    tint->color.w = tint->from.w + t * tint->delta.w;
}


void StgTint_Reset(void) {
    StgTintWork * __ptr32 __uptr work = &gStgTint;
    s32 i;

    work->unk180 = 0;
    for (i = 0; i < 4; i++) {
        StgTint * __ptr32 __uptr tint = &work->slot[i];

        tint->flags = 0;
        Ramp_Stop(&tint->ramp);
    }
}


void StgTint_Init(void) {
    memset(&gStgTint, 0, sizeof(gStgTint));
    StgTint_Reset();
}


void StgTint_Update(void) {
    StgTint * __ptr32 __uptr tint = gStgTint.slot;
    s32 i;

    for (i = 0; i < 4; i++, tint++) {
        if (i != 3 && (Battle_GetWork()->flags & 0x100)) {
            continue;
        }
        if (tint->flags & 1) {
            if (Ramp_Step(&tint->ramp) == 1) {
                if (tint->flags & 4) {
                    tint->flags |= 8;
                    Ramp_Stop(&tint->ramp);
                }
            }
        }
    }
}


void StgTint_Release(void) {
    StgTint * __ptr32 __uptr tint = gStgTint.slot;
    s32 i;

    for (i = 0; i < 4; i++, tint++) {
        if ((tint->flags & 1) && (tint->flags & 8)) {
            tint->flags = 0;
            Ramp_Stop(&tint->ramp);
        }
    }
}


void StgTint_DrawBack(void) {
    StgTint * __ptr32 __uptr tint = &gStgTint.slot[0];



    {extern int Port_GroundChargeSkyLevel(void);Vec4 color={0,0,0,0};int level=Port_GroundChargeSkyLevel();
     if(tint->flags&1){StgTint_CalcColor(tint);color=tint->color;}
     float alpha=(float)level*0xb851ebp-27f;
     if(alpha>color.w)color=(Vec4){0,0,0,alpha};
     if(color.w>0)GfxPost_DrawTintRect(0x44,&color);
     {extern int Port_GroundChargeStormLevel(void),BtlChar_FrameMod(int);int storm=Port_GroundChargeStormLevel(),tick=BtlChar_FrameMod(240);if(storm>0&&(tick==0||tick==1||tick==5)){Vec4 flash={255,255,255,tick==5?18:38};GfxPost_DrawTintRect(0x44,&flash);}}

     gStgTintColor0[0]=color.x;gStgTintColor0[1]=color.y;gStgTintColor0[2]=color.z;gStgTintColor0[3]=color.w;
    }
# 800 "/src/src/battle/stg_c.c"
    tint = &gStgTint.slot[1];
    if (tint->flags & 1) {
        StgTint_CalcColor(tint);
        GfxPost_DrawTintRect(0x44, &tint->color);
    }
}


void StgTint_Nop(void) {
}


void StgTint_DrawFront(void) {
    StgTint * __ptr32 __uptr tint = &gStgTint.slot[3];

    StgTint_CalcColor(tint);
    if (tint->color.w > 0x83126ep-33f) {
        GfxPost_DrawTintRect(0x44, &tint->color);
    }
    tint--;
    StgTint_CalcColor(tint);
    if (tint->color.w > 0x83126ep-33f) {
        GfxPost_DrawTintRect(0x44, &tint->color);
    }
}





void StgTint_Start(u32 slot, s32 dir, f32 seconds) {
    StgTintColor colors[4][2] = {
        { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0xc80000p-17f } },
        { { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x0p0f }, { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x800000p-16f } },
        { { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x0p0f }, { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x800000p-16f } },
        { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-16f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f } },
    };
    u8 * __ptr32 __uptr stage;
    StgTint * __ptr32 __uptr tint;

    stage = BtlStage_GetList80();
    if (stage != 0) {
        colors[0][0].x = stage[0];
        colors[0][0].y = stage[1];
        colors[0][0].z = stage[2];
        colors[0][0].w = stage[3];
        colors[0][1].x = stage[4];
        colors[0][1].y = stage[5];
        colors[0][1].z = stage[6];
        colors[0][1].w = stage[7];
    }
    if (slot >= 4) {
        slot = 0;
    }
    tint = &gStgTint.slot[slot];
    if (!(tint->flags & 1)) {
        if (dir == 1) {
            return;
        }
        tint->flags = 1 | 2;
        Vec4_Copy(&tint->from, (Vec4 * __ptr32 __uptr )&colors[slot][dir]);
        Vec4_Copy(&tint->to, (Vec4 * __ptr32 __uptr )&colors[slot][dir ^ 1]);
        Vec4_Sub(&tint->delta, &tint->to, &tint->from);
    } else {
        if (dir == 0) {
            if (tint->flags & 2) {
                return;
            }
            tint->flags = 1 | 2;
        } else {
            if (tint->flags & 4) {
                return;
            }
            tint->flags = 1 | 4;
        }
        Vec4_Copy(&tint->from, &tint->color);
        Vec4_Copy(&tint->to, (Vec4 * __ptr32 __uptr )&colors[slot][dir ^ 1]);
        Vec4_Sub(&tint->delta, &tint->to, &tint->from);
    }
    Ramp_Start(&tint->ramp, seconds, 0x0p0f, 0x800000p-23f);
}


void StgTint_GetColor0(s32 *out) {
    out[0] = gStgTintColor0[0];
    out[1] = gStgTintColor0[1];
    out[2] = gStgTintColor0[2];
    out[3] = gStgTintColor0[3];
}


StgTintWork *StgTint_GetWork(void) {
    return &gStgTint;
}


s32 StgTint_IsOn(u32 slot) {
    if (slot >= 4) {
        slot = 0;
    }
    return gStgTint.slot[slot].flags & 1;
}


void StgBlur_BeginDraw(StgBlurDraw *d, s32 x0, s32 srcW, s32 width, s32 srcH, s32 dstW, s32 dstH) {
    d->p = (GsQword * __ptr32 __uptr )Dma_BeginDirect();
    Gfx_PutDefaultEnv(&d->p);
    d->p->d[0] = ((u64)(6) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    d->p->d[1] = 0xE;
    d->p++;
    d->p->d[0] = 0x30000;
    d->p->d[1] = 0x47;
    d->p++;
    d->p->d[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    d->p->d[1] = 0x4E;
    d->p++;
    d->p->d[0] = !(gGfx.frame & 1) ? 0x264020E00 : 0x264020000;
    d->p->d[1] = 0x06;
    d->p++;
    d->p->d[0] = 0x40150;
    d->p->d[1] = 0x4C;
    d->p++;
    d->p->d[0] = ((u64)(0) | ((u64)(dstW - 1) << 16) | ((u64)(0) << 32) | ((u64)(dstH - 1) << 48));
    d->p->d[1] = 0x40;
    d->p++;
    d->p->d[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(srcW - 1) << 14) | ((u64)(0) << 24) | ((u64)(srcH - 1) << 34));
    d->p->d[1] = 0x08;
    d->p++;
}


void StgBlur_EndDraw(StgBlurDraw *d) {
    Dma_EndDirect((u64 * __ptr32 __uptr )d->p);
}



void StgBlur_PutStripTag(StgBlurDraw *d, s32 nVerts, s32 unused) {
    d->p->d[0] = 0x1000000000000001;
    d->p->d[1] = 0xE;
    d->p++;
    d->p->d[0] = 0x15C;
    d->p->d[1] = 0;
    d->p++;
    d->p->d[0] = (u64)(nVerts | 0x8000) | ((u64)0x8800 << 47);
    d->p->d[1] = 0x531F;
    d->p++;
}


void StgBlur_Nop(StgBlurDraw *d) {
}


void StgBlur_Init(void) {
    StgBlur * __ptr32 __uptr blur = Heap_Alloc(sizeof(StgBlur) * 2, 0x20, 0, 2);

    gStgBlur = blur;
    memset(blur, 0, sizeof(StgBlur) * 2);
    StgBlur_Reset();
}


void StgBlur_Term(void) {
    if (gStgBlur != 0) {
        Heap_Free(gStgBlur);
        gStgBlur = 0;
    }
}


void StgBlur_Reset(void) {
    StgBlur * __ptr32 __uptr blur = gStgBlur;
    s32 i;

    for (i = 0; i < 2; i++) {
        blur->unk0 = 0;
        Vec4_Set(&blur->center, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
        blur->passes = 3;
        blur->scale = 0x800000p-22f;
        blur->shiftX = 0x800000p-22f;
        blur->shiftY = 0x800000p-22f;
        blur->screenSpace = 1;
        blur++;
        StgBlur_SetColor0Rgba(i, 0x80, 0x80, 0x80, 0);
        StgBlur_SetColor1Rgba(i, 0x80, 0x80, 0x80, 0);
        StgBlur_SetColor2Rgba(i, 0x80, 0x80, 0x80, 0);
        StgBlur_SetColor3Rgba(i, 0x80, 0x80, 0x80, 0);
    }
}


static inline void StgBlur_PutVertex(StgBlurDraw *d, u32 rgba, s32 x, s32 y, s32 u, s32 v) {
    d->p->d[0] = 0;
    d->p->d[1] = (u64)rgba | ((u64)0xFE00 << 46);
    d->p++;
    d->p->d[0] = (u64)((u << 4) + 8) | ((u64)((v << 4) + 8) << 16);
    d->p->d[1] = (u64)((x << 4) + 0x7000) | ((u64)((y << 4) + 0x7200) << 16);
    d->p++;
}
# 1026 "/src/src/battle/stg_c.c"
void StgBlur_Draw(s32 split, s32 view, Mtx44 *viewMtx) {
    Vec4 c;
    Mtx44 m;
    StgBlurDraw d;
    StgBlur * __ptr32 __uptr blur;
    s32 width;
    s32 half;
    s32 xOffset;
    s32 srcH;
    s32 h;
    s32 lastTbp;
    s32 x1;
    s32 u1;
    s32 i;
    f32 f;

    blur = &gStgBlur[view];
    width = 0x200;
    half = 0x100;
    srcH = 0x1C0;
    h = 0xE0;
    lastTbp = 0;
    xOffset = 0;
    x1 = 0x200;
    if ((blur->color01 & 0xFF000000FF000000) == 0 && (blur->color2 & 0xFF000000) == 0) {
        return;
    }
    if (split) {
        width = 0x100;
        half = 0x80;
        xOffset = (view == 1) ? 0x100 : 0;
        x1 = xOffset + width;
        u1 = x1;
    } else {
        u1 = 0x200;
    }
    if (blur->screenSpace) {
        Vec4_Copy(&c, &blur->center);
    } else {
        Mtx_Copy(&m, viewMtx);
        Mtx_ClearTrans(&m);
        Mtx_MulVec4(&c, &m, &blur->center);
    }
    StgBlur_BeginDraw(&d, xOffset, x1, width, srcH, half, h);
    {
        u32 tbp[2] = { 0x2A00, 0x2D80 };
        u32 fbp[2] = { 0x150, 0x16C };

        Dma_PutTexStrips(&d.p, 0, 0, half, h, 0, 0, xOffset, 0, u1, srcH, 0, 0, 0x80808080, 0);
        f = 0x800000p-23f;
        for (i = 0; i < blur->passes; i++, f += f) {
            s32 grow;
            s32 dx;
            s32 dy;
            s32 nx;
            s32 ny;
            s32 ua;
            s32 ub;
            s32 vb;
            s32 va;

            grow = f * blur->scale;
            dx = (f32)(s32)f * blur->shiftX * c.x;
            dy = f * blur->shiftY * c.y;
            nx = 0;
            ny = 0;
            if (dx < 0) {
                nx = -dx;
                dx = 0;
            }
            if (dy < 0) {
                ny = -dy;
                dy = 0;
            }
            ua = grow + dx;
            ub = grow + nx;
            va = grow + dy;
            vb = grow + ny;
            d.p->d[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
            d.p->d[1] = 0xE;
            d.p++;
            d.p->d[0] = (u64)(tbp[i & 1] | 0x20010000) | ((u64)8 << 30);
            d.p->d[1] = 0x06;
            d.p++;
            d.p->d[0] = (u64)(fbp[(i & 1) ? 0 : 1] | 0x40000);
            d.p->d[1] = 0x4C;
            d.p++;
            lastTbp = tbp[(i & 1) ? 0 : 1];
            Dma_PutTexStrips(&d.p, 0, 0, half, h, 0, 0, 0, 0, half, h, 8, 8, 0x80808080, 0);
            d.p->d[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
            d.p->d[1] = 0xE;
            d.p++;
            d.p->d[0] = 0x156;
            d.p->d[1] = 0x00;
            d.p++;
            d.p->d[0] = (u64)blur->color3 | ((u64)0xFE00 << 46);
            d.p->d[1] = 0x01;
            d.p++;
            d.p->d[0] = 0x4400000000008001;
            d.p->d[1] = 0x5353;
            d.p++;
            d.p->d[0] = (u64)((ua << 4) + 8) | ((u64)((va << 4) + 8) << 16);
            d.p->d[1] = 0x72007000;
            d.p++;
            d.p->d[0] = (u64)(((half - ub) << 4) + 8) | ((u64)(((h - vb) << 4) + 8) << 16);
            d.p->d[1] = (u64)((half + 0x700) << 4) | ((u64)0x8000 << 16);
            d.p++;
        }
        d.p->d[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        d.p->d[1] = 0xE;
        d.p++;
        d.p->d[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
        d.p->d[1] = 0x4C;
        d.p++;
        d.p->d[0] = ((u64)(xOffset) | ((u64)(x1 - 1) << 16) | ((u64)(0) << 32) | ((u64)(srcH - 1) << 48));
        d.p->d[1] = 0x40;
        d.p++;
        d.p->d[0] = (u64)(lastTbp | 0x20010000) | ((u64)8 << 30);
        d.p->d[1] = 0x06;
        d.p++;
        d.p->d[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(half - 1) << 14) | ((u64)(0) << 24) | ((u64)(h - 1) << 34));
        d.p->d[1] = 0x08;
        d.p++;
        {
            s32 in[4][4];
            s32 out[4][4];
            s32 cx;
            s32 cy;
            s32 hx;
            s32 hy;
            s32 rx;
            s32 ry;
            s32 ru;
            s32 rv;

            cx = (c.x * 0x800000p-24f + 0x800000p-24f) * (f32)width;
            cy = (c.y * 0x800000p-24f + 0x800000p-24f) * (f32)srcH;
            hx = cx / 2;
            hy = cy / 2;
            rx = width - cx;
            ry = srcH - cy;
            ru = half - hx;
            rv = h - hy;
            out[0][0] = 0;
            out[0][1] = 0;
            out[0][2] = 0;
            out[0][3] = 0;
            out[1][0] = width;
            out[1][1] = 0;
            out[1][2] = half;
            out[1][3] = 0;
            out[2][0] = width;
            out[2][1] = srcH;
            out[2][2] = half;
            out[2][3] = h;
            out[3][0] = 0;
            out[3][1] = srcH;
            out[3][2] = 0;
            out[3][3] = h;
            in[0][0] = hx;
            in[0][1] = hy;
            in[0][2] = hx / 2;
            in[0][3] = hy / 2;
            in[1][0] = cx + rx / 2;
            in[1][1] = hy;
            in[1][2] = hx + ru / 2;
            in[1][3] = hy / 2;
            in[2][0] = cx + rx / 2;
            in[2][1] = cy + ry / 2;
            in[2][2] = hx + ru / 2;
            in[2][3] = hy + rv / 2;
            in[3][0] = hx;
            in[3][1] = cy + ry / 2;
            in[3][2] = hx / 2;
            in[3][3] = hy + rv / 2;
            StgBlur_PutStripTag(&d, 10, 1);
            for (i = 0; i < 5; i++) {
                StgBlur_PutVertex(&d, (u32)blur->color01, cx + xOffset, cy, hx, hy);
                StgBlur_PutVertex(&d, ((u32 * __ptr32 __uptr )&blur->color01)[1], in[i % 4][0] + xOffset, in[i % 4][1], in[i % 4][2],
                                  in[i % 4][3]);
            }
            StgBlur_Nop(&d);
            StgBlur_PutStripTag(&d, 10, 1);
            for (i = 0; i < 5; i++) {
                StgBlur_PutVertex(&d, ((u32 * __ptr32 __uptr )&blur->color01)[1], in[i % 4][0] + xOffset, in[i % 4][1], in[i % 4][2],
                                  in[i % 4][3]);
                StgBlur_PutVertex(&d, blur->color2, out[i % 4][0] + xOffset, out[i % 4][1], out[i % 4][2],
                                  out[i % 4][3]);
            }
            StgBlur_Nop(&d);
        }
    }
    StgBlur_EndDraw(&d);
}


void StgBlur_DrawAll(void) {
    if (gBtlCam == 0) {
        StgBlur_Draw(0, 0, &gBtlCamView->world2view2);
        return;
    }
    if (Battle_IsSplitScreen()) {
        if (DemoCam_IsActive()) {
            StgBlur_Draw(0, 0, &gBtlCam->views[0].view.world2view2);
            return;
        }
        if (gBtlCam->cur->split == 0) {
            StgBlur_Draw(0, gBtlCam->cur->index, &gBtlCam->views[gBtlCam->cur->index].view.world2view2);
            return;
        }
        StgBlur_Draw(1, 0, &gBtlCam->views[0].view.world2view2);
        StgBlur_Draw(1, 1, &gBtlCam->views[1].view.world2view2);
        return;
    }
    if (DemoCam_IsActive()) {
        StgBlur_Draw(0, 0, &gBtlCam->views[0].view.world2view2);
        return;
    }
    StgBlur_Draw(0, gBtlCam->cur->index, &gBtlCam->views[gBtlCam->cur->index].view.world2view2);
}


void StgBlur_SetPasses(s32 view, s32 passes) {
    gStgBlur[view].passes = passes;
}


void StgBlur_SetScale(s32 view, f32 scale, f32 shiftX, f32 shiftY) {
    gStgBlur[view].scale = scale;
    gStgBlur[view].shiftX = shiftX;
    gStgBlur[view].shiftY = shiftY;
}


void StgBlur_SetCenter(s32 view, Vec4 *center, s32 screenSpace) {
    Vec3_Normalize(&gStgBlur[view].center, center);
    gStgBlur[view].screenSpace = screenSpace;
}


void StgBlur_SetColor0Rgba(s32 view, u8 r, u8 g, u8 b, u8 a) {
    StgBlur_SetColor0(view, r | (g << 8) | (b << 16) | (a << 24));
}


void StgBlur_SetColor0(s32 view, u32 rgba) {
    *(u32 * __ptr32 __uptr )&gStgBlur[view].color01 = rgba;
}


void StgBlur_SetColor1Rgba(s32 view, u8 r, u8 g, u8 b, u8 a) {
    StgBlur_SetColor1(view, r | (g << 8) | (b << 16) | (a << 24));
}


void StgBlur_SetColor1(s32 view, u32 rgba) {
    ((u32 * __ptr32 __uptr )&gStgBlur[view].color01)[1] = rgba;
}


void StgBlur_SetColor2Rgba(s32 view, u8 r, u8 g, u8 b, u8 a) {
    StgBlur_SetColor2(view, r | (g << 8) | (b << 16) | (a << 24));
}


void StgBlur_SetColor2(s32 view, u32 rgba) {
    gStgBlur[view].color2 = rgba;
}


void StgBlur_SetColor3Rgba(s32 view, u8 r, u8 g, u8 b, u8 a) {
    StgBlur_SetColor3(view, r | (g << 8) | (b << 16) | (a << 24));
}


void StgBlur_SetColor3(s32 view, u32 rgba) {
    gStgBlur[view].color3 = rgba;
}
