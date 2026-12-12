# 1 "/src/port/build/gen/src/src/sys/gfxm_a.c"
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
# 1 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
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
# 3 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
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
# 4 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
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
# 5 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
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
# 6 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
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
# 7 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2

# 1 "include/sys/gfxm_a.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_a.h" 2


# 1 "include/battle/stg_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_c.h" 2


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
# 8 "include/sys/gfxm_a.h" 2
# 26 "include/sys/gfxm_a.h"
typedef struct GfxPostClut {
                u8 packet[0x490];
                u8 * __ptr32 __uptr clut;
                u8 upload[0x20];
                u16 cbp;
                u8 pad4B6[0xA];
} GfxPostClut;





typedef struct GfxPostQuad {
               s32 r, g, b, a;
               s32 x0, y0;
               s32 x1, y1;
               s32 u0, v0;
               s32 u1, v1;
               s32 w, h;
               s32 dx, dy;
} GfxPostQuad;


typedef struct StgPanBlurLayer {
               Vec4 ofs;
               Vec4 color;
               f32 size;
               u8 pad24[0xC];
} StgPanBlurLayer;


typedef struct StgPanBlurView {
               Mtx44 cur;
               Mtx44 prev;
               f32 maxAlpha;
               f32 strength;
               f32 side;
               s32 unk8C;
               s32 index;
               s32 x;
               s32 y;
               s32 w;
               s32 h;
               u8 padA4[0xC];
               StgPanBlurLayer layer[2];
} StgPanBlurView;

typedef struct StgPanBlur {
                GfxPostClut tex;
                StgPanBlurView view[2];
                s32 split;
                u8 pad6E4[0x1C];
} StgPanBlur;

typedef struct ObjOutline {
                u8 unk0[0x40];
                GfxPostClut tex;
} ObjOutline;


typedef struct StgGlare {
                GfxPostClut tex;
                s32 unk4C0;
                s32 enabled;
                s32 track;
                s32 unk4CC;
                s32 reset;
                s32 level;
                s32 unk4D8;
                s32 unk4DC;
                s32 state;
                s32 max;
                s32 hold;
                s32 min;
                s32 step;
                s32 alpha;
                u8 pad4F8[8];
} StgGlare;


typedef struct StgGlareParam {
              s32 flags;
              s32 step;
              u8 max;
              u8 hold;
              u8 min;
              u8 alpha;
} StgGlareParam;


typedef struct StgDepthTint {
                GfxPostClut tex;
                f32 r;
                f32 g;
                f32 b;
                f32 a;
                StgCurve curve;
                s32 enabled;
                s32 clearLast;
                s32 additive;
                u8 pad5AC[0x14];
} StgDepthTint;


typedef struct StgDepthTintParam {
              s32 flags;
              u8 r, g, b, a;
              u8 key[3][2];
} StgDepthTintParam;


typedef struct ObjGlowTable {
    u8 alpha[0x100];
} ObjGlowTable;

typedef struct ObjGlow {
                u8 unk0[0x40];
                GfxPostClut tex[2];
                GfxPostClut * __ptr32 __uptr cur;
                s32 index;
                ObjGlowTable table;
                u8 padAC8[0x38];
} ObjGlow;

extern StgPanBlur * __ptr32 __uptr gStgPanBlur;
extern ObjOutline * __ptr32 __uptr gObjOutline;
extern ObjGlow * __ptr32 __uptr gObjGlow;
extern StgGlare gStgGlare;
extern StgDepthTint gStgDepthTint[2];

void StgPanBlur_Init(s32 cbp);
void StgPanBlur_Draw(void);
void StgPanBlur_Term(void);
void StgPanBlur_BuildClut(u8 *clut);
s32 StgPanBlur_UpdateView(StgPanBlurView *view);
void StgPanBlur_CopyScreen(void);
void StgPanBlur_DrawView(StgPanBlurView *view, s32 split);
void StgPanBlur_RestoreEnv(void);
void GfxPost_DrawGlow(s32 passes, u32 color, u32 glow);
void GfxPost_DrawTex16(s32 tbp, u64 alpha);
void GfxPost_AddFrame16(s32 fbp, s32 fbmsk);
void GfxPost_AddScreenFrame(void);
void ObjOutline_BuildClut(u8 *clut);
void GfxPost_DrawDepthClutAt(s32 half, s32 tbp, s32 cbp, u64 alpha, s32 dx, s32 dy);
void GfxPost_DrawTex16Texa(s32 tbp, u64 alpha, u8 ta0);
void GfxPost_FillBlend(u64 alpha, u64 rgbaq);
void GfxPost_ClearWork(s32 fbp, s32 fbmsk);
void GfxPost_AddXyOffset(s32 x, s32 y);
void ObjOutline_Init(void);
void ObjOutline_Term(void);
void ObjOutline_Draw(void);
void StgGlare_BuildClut(u8 *clut);
void StgGlare_Nop(void);
void StgGlare_Update(void);
void StgGlare_Reset(void);
void StgGlare_Init(u16 cbp);
void StgGlare_Term(void);
void StgGlare_Draw(void);
void StgGlare_LoadParams(void);
void StgDepthTint_BuildClut(u8 *clut, StgDepthTint *tint);
void StgDepthTint_Rebuild(void);
void StgDepthTint_Init(u16 cbp);
void StgDepthTint_Term(void);
void StgDepthTint_Draw(void);
void StgDepthTint_LoadParams(void);
void ObjGlow_BuildClut(void);
void ObjGlow_Init(void);
void ObjGlow_Term(void);
void ObjGlow_SetAlphaTable(ObjGlowTable *table);
void ObjGlow_Draw(void);
void GfxPost_InitNop(void);
void GfxPost_TermNop(void);
void GfxPost_Nop106C70(void);
s32 GfxPost_Stub106C78(void);
void GfxPostQuad_SetColor(GfxPostQuad *q, s32 r, s32 g, s32 b, s32 a);
void GfxPostQuad_Set(GfxPostQuad *q, s32 baseX, s32 baseY, s16 u0, s16 v0, s16 u1, s16 v1, s32 dx, s32 dy, s32 w, s32 h,
                     s16 half);
# 9 "/src/port/build/gen/src/src/sys/gfxm_a.c" 2
# 19 "/src/port/build/gen/src/src/sys/gfxm_a.c"
extern void *memset(void *dst, s32 c, u32 n);
extern void *memcpy(void *dst, const void *src, u32 n);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Vu0Screen_StoreMtx(Mtx44 *dst);
extern void Mtx_ProjectInt(s32 *dst, Mtx44 *m, Vec4 *v);

extern void GfxClut_InitPacket(GfxPostClut *blk, u16 cbp);
extern s32 Tex_Log2Size(s32 size);
extern void GfxPost_DrawDepthClut(s32 mode, s32 tbp, s32 cbp, u64 alpha);


extern void BtlStage_GetLightVecA(Vec4 *out);
extern s32 BtlStage_GetWaterLevel(f32 *level);
extern StgDepthTintParam *BtlStage_GetList40(s32 index);
extern StgGlareParam *BtlStage_GetList48(void);






typedef struct GfxPostSpritePkt {
               union {
        u32 w;
        struct {
            u16 qwc;
            u16 id;
        } h;
    } tag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               struct {
        u8 r, g, b, a;
        f32 q;
    } rgbaq;
               struct {
        u16 u, v;
        u32 pad;
    } uv0;
               struct {
        u64 x : 16;
        u64 y : 16;
        u64 z : 24;
        u64 f : 8;
    } xyz0;
               struct {
        u16 u, v;
        u32 pad;
    } uv1;
               struct {
        u64 x : 16;
        u64 y : 16;
        u64 z : 24;
        u64 f : 8;
    } xyz1;
               u64 nop;
} GfxPostSpritePkt;




void StgPanBlur_Init(s32 cbp) {
    gStgPanBlur = Heap_Alloc(sizeof(StgPanBlur), 0x20, 0, 2);
    memset(gStgPanBlur, 0, sizeof(StgPanBlur));
    GfxClut_InitPacket(&gStgPanBlur->tex, cbp);
    StgPanBlur_BuildClut(gStgPanBlur->tex.clut);
    gStgPanBlur->view[0].maxAlpha = 0xca0000p-17f;
    gStgPanBlur->view[1].maxAlpha = 0xca0000p-17f;
    gStgPanBlur->view[0].index = 0;
    gStgPanBlur->view[1].index = 1;
    if (Battle_IsSplitScreen()) {
        gStgPanBlur->split = 1;
        gStgPanBlur->view[0].x = 0;
        gStgPanBlur->view[0].y = 0;
        gStgPanBlur->view[0].w = 0x100;
        gStgPanBlur->view[0].h = 0x1C0;
        gStgPanBlur->view[1].x = 0x100;
        gStgPanBlur->view[1].y = 0;
        gStgPanBlur->view[1].w = 0x100;
        gStgPanBlur->view[1].h = 0x1C0;
    } else {
        gStgPanBlur->split = 0;
        gStgPanBlur->view[0].x = 0;
        gStgPanBlur->view[0].y = 0;
        gStgPanBlur->view[0].w = 0x200;
        gStgPanBlur->view[0].h = 0x1C0;
        gStgPanBlur->view[1].x = 0;
        gStgPanBlur->view[1].y = 0;
        gStgPanBlur->view[1].w = 0x200;
        gStgPanBlur->view[1].h = 0x1C0;
    }
}


extern int Port_FxOff(int bit);




static int sStoryFocusBlurDraw;

void StgPanBlur_Draw(void) {
    s32 on0 = 1;
    s32 on1 = 1;

    {extern int Port_StoryFocusBlur(void);
     if(gStgPanBlur&&Port_StoryFocusBlur()&&!Port_FxOff(32)&&!Battle_IsSplitScreen()){
      StgPanBlurView saved=gStgPanBlur->view[0];int k;
      gStgPanBlur->view[0].strength=0xd99999p-24f;
      for(k=0;k<2;k++){gStgPanBlur->view[0].layer[k].ofs.x=k?(-0xa00000p-21f):0xc00000p-22f;gStgPanBlur->view[0].layer[k].ofs.y=0;
       gStgPanBlur->view[0].layer[k].color.w=k?0xc00000p-18f:0x900000p-17f;}
      Gfx_AddDefaultEnv();Dma_AddZbuf(0xE0,1);Dma_AddData(gStgPanBlur->tex.upload,0x10);Dma_AddTexFlush();
      Dma_AddFrame((gGfx.frame&1)?0:0x70,8,0xFFFFFF);
      GfxPost_DrawDepthClut(0,0x1C00,gStgPanBlur->tex.cbp,0x44);StgPanBlur_CopyScreen();
      sStoryFocusBlurDraw=1;StgPanBlur_DrawView(&gStgPanBlur->view[0],0);sStoryFocusBlurDraw=0;
      StgPanBlur_RestoreEnv();gStgPanBlur->view[0]=saved;return;
     }}

    Gfx_AddDefaultEnv();
    Dma_AddZbuf(0xE0, 1);
    if (Battle_IsSplitScreen()) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            on0 = StgPanBlur_UpdateView(&gStgPanBlur->view[0]);
            on1 = StgPanBlur_UpdateView(&gStgPanBlur->view[1]);
        }

        if (Port_FxOff(32)) {
            on0 = on1 = 0;
        }

        if (on0 != 0 || on1 != 0) {
            Dma_AddData(gStgPanBlur->tex.upload, 0x10);
            Dma_AddTexFlush();
            Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
            GfxPost_DrawDepthClut(0, 0x1C00, gStgPanBlur->tex.cbp, 0x44);
            StgPanBlur_CopyScreen();
            if (on0 != 0) {
                StgPanBlur_DrawView(&gStgPanBlur->view[0], gStgPanBlur->split);
            }
            if (on1 != 0) {
                StgPanBlur_DrawView(&gStgPanBlur->view[1], gStgPanBlur->split);
            }
            StgPanBlur_RestoreEnv();
        }
    } else {
        if (!(Battle_GetWork()->flags & 0x100)) {
            on0 = StgPanBlur_UpdateView(&gStgPanBlur->view[0]);
        }

        if (Port_FxOff(32)) {
            on0 = 0;
        }

        if (on0 != 0) {
            Dma_AddData(gStgPanBlur->tex.upload, 0x10);
            Dma_AddTexFlush();
            Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
            GfxPost_DrawDepthClut(0, 0x1C00, gStgPanBlur->tex.cbp, 0x44);
            StgPanBlur_CopyScreen();
            StgPanBlur_DrawView(&gStgPanBlur->view[0], gStgPanBlur->split);
            StgPanBlur_RestoreEnv();
        }
    }
}


void StgPanBlur_Term(void) {
    Heap_Free(gStgPanBlur);
}


void StgPanBlur_BuildClut(u8 *clut) {
    s32 i;

    for (i = 0; i < 0x100; i++) {
        u8 * __ptr32 __uptr e = clut + (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1)) * 4;
        s32 a;

        e[0] = 0x80;
        e[1] = 0x80;
        e[2] = 0x80;
        a = 0x80 - (i >> 1);
        if (a < 0) {
            e[3] = 0;
        } else {
            e[3] = a;
        }
    }
}
# 251 "/src/port/build/gen/src/src/sys/gfxm_a.c"
typedef struct StgPanBlurViewF {
    u8 pad[0xB0];
    f32 layer[24];
} StgPanBlurViewF;

s32 StgPanBlur_UpdateView(StgPanBlurView *view) {
    Vec4 side = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    Vec4 * __ptr32 __uptr sp = &side;
    Vec4 move = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    Vec4 dirCur = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    Vec4 dirPrev = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    BtlCamView * __ptr32 __uptr cam;
    f32 dist;
    s32 i;

    cam = &gBtlCam->views[view->index];
    dist = 0x0p0f;
    Mtx_Copy(&view->prev, &view->cur);
    Mtx_InverseRT(&view->cur, &cam->view.world2view2);
    view->cur.m[3][1] = dist;
    view->prev.m[3][1] = dist;
    Vec3_Normalize(&dirCur, (Vec4 * __ptr32 __uptr )view->cur.m[3]);
    Vec3_Normalize(&dirPrev, (Vec4 * __ptr32 __uptr )view->prev.m[3]);
    Vec3_Cross(&side, &dirPrev, &dirCur);
    Vec4_Sub(&move, (Vec4 * __ptr32 __uptr )view->prev.m[3], (Vec4 * __ptr32 __uptr )view->cur.m[3]);
    do {
        dist = Vec3_Length(&move);
    } while (0);
    if (dist >= 0x800000p-23f) {
        if (dist < 0xa00000p-22f) {
            view->strength += 0xccccccp-27f;
        }
        if (dist >= 0xa00000p-22f && dist < 0x800000p-21f) {
            view->strength -= 0x999999p-26f;
        }
        if (dist > 0x800000p-21f) {
            view->strength += 0xccccccp-27f;
        }
    } else {
        view->strength -= 0x999999p-26f;
    }
    if (view->strength > 0x800000p-23f) {
        view->strength = 0x800000p-23f;
    }
    if (view->strength < 0x0p0f) {
        view->strength = 0x0p0f;
        return 0;
    }
    view->side = sp->y * 0xc80000p-17f;
    if (view->side > 0x800000p-23f) {
        view->side = 0x800000p-23f;
    }
    if (view->side < (-0x800000p-23f)) {
        view->side = (-0x800000p-23f);
    }
    for (i = 0; i < 2; i++) {
        s32 a = view->maxAlpha * view->strength - (i * 32);

        if (a < 0) {
            a = 0;
        }
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (0)] = (i + 1) * view->side;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (1)] = 0x0p0f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (2)] = 0x0p0f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (3)] = 0x800000p-23f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (4)] = 0x800000p-16f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (5)] = 0x800000p-16f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (6)] = 0x800000p-16f;
        ((StgPanBlurViewF * __ptr32 __uptr )view)->layer[(i) * 12 + (7)] = a;
    }
    return 1;
}



void StgPanBlur_CopyScreen(void) {
    u64 * __ptr32 __uptr p;
    s32 i;
    s32 x0;

    p = Dma_BeginDirect();
    p[0] = ((u64)(9) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x40150;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7800) | ((u64)(0x7800) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0xFF) << 16) | ((u64)(0) << 32) | ((u64)(0xFF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x1FF) << 14) | ((u64)(0) << 24) | ((u64)(0x1BF) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(6) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x2000000664020E00 : 0x2000000664020000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x116;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(16) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    x0 = 0;
    for (i = 0; i < 16; i++) {
        p[0] = (i * 32) << 4;
        p[1] = ((x0 + 0x780) << 4) | (0x7800 << 16);
        p += 2;
        p[0] = (((i + 1) * 32) << 4) | (0x1C00 << 16);
        p[1] = (s64)((x0 + 0x790) << 4) | ((u64)0x8800 << 16);
        p += 2;
        x0 += 16;
    }
    Dma_EndDirect(p);
}
# 408 "/src/port/build/gen/src/src/sys/gfxm_a.c"
void StgPanBlur_DrawView(StgPanBlurView *view, s32 split) {
    GfxPostSpritePkt pkt;
    u64 * __ptr32 __uptr p;
    s32 shift = 0;
    s32 srcX = 0;

    if (split != 0) {
        srcX = 0x80;
        shift = 1;
        if (view->index == 0) {
            srcX = 0;
        }
    }
    p = Dma_BeginDirect();
    p[0] = ((u64)(9) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x20170;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7C00) | ((u64)(0x7C00) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x7F) << 16) | ((u64)(0) << 32) | ((u64)(0x7F) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0xFF) << 14) | ((u64)(0) << 24) | ((u64)(0xFF) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x100) << 26) | ((u64)Tex_Log2Size(0x100) << 30) | 0x400012A00;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x116;
    p[1] = 0x00;
    p += 2;




    p[0] = ((u64)(u32)(view->maxAlpha * view->strength) << 24) | 0x3F80000000808080;



    p[1] = 0x01;
    p += 2;
    {
        s32 n = (0x100 >> shift) / 32;
        s32 step = 0x80 / n;
        s32 i;

        p[0] = ((u64)(n) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
        p[1] = 0x5353;
        p += 2;
        for (i = 0; i < n; i++) {
            p[0] = (srcX + i * 32) << 4;
            p[1] = (0x7C00 + ((i * step) << 4)) | (0x7C00 << 16);
            p += 2;
            p[0] = ((srcX + (i + 1) * 32) << 4) | (0x1000 << 16);
            p[1] = (s64)(0x7C00 + (((i + 1) * step) << 4)) | ((u64)0x8400 << 16);
            p += 2;
        }
    }
    {
    s32 size = 0x100 >> shift;
    s32 n;
    s32 step;
    StgPanBlurLayer * __ptr32 __uptr layer;
    s32 k;

    p[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0xFF00000000020170;
    p[1] = 0x4C;
    p += 2;
    layer = view->layer;
    n = size / size;
    step = 0x80 / n;
    for (k = 0; k < 2; k++, layer++) {
        s32 x;
        s32 y;
        s32 r;
        s32 i;

        p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
        p[1] = 0x10;
        p += 2;
        p[0] = 0x156;

        p[1] = ((u64)(u32)layer->color.w << 24) | 0x3F80000000808080;



        p += 2;
        p[0] = ((u64)(n) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
        p[1] = 0x5353;
        p += 2;
        x = layer->ofs.x;
        y = layer->ofs.y;
        r = layer->size;
        for (i = 0; i < n; i++) {
            p[0] = (((srcX + i * size) << 4) + 8) | (8 << 16);
            p[1] = (((i * step + x - r) << 4) + 0x7C00) | ((s64)(((y - r) << 4) + 0x7C00) << 16);
            p += 2;
            p[0] = (((srcX + (i + 1) * size) << 4) + 8) | (0x1008 << 16);
            p[1] = ((((i + 1) * step + r + x) << 4) + 0x7C00) | ((s64)((y + r + 0x840) << 4) << 16);
            p += 2;
        }
    }
    }
    p[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0xFF00000000080070 : 0xFF00000000080000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x5DC00AE00;
    p[1] = 0x06;
    p += 2;
    p[0] = (s64)view->x | ((s64)(view->x + view->w - 1) << 16) | ((s64)view->y << 32) |
           ((s64)(view->y + view->h - 1) << 48);
    p[1] = 0x40;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    {
    s32 n = view->w / 32;
    s32 x = view->x;
    s32 step = 0x80 / n;
    s32 u = 0;
    s32 u1;
    s32 i;

    pkt.prim = 0x156;
    pkt.tag.w = 0x20000005;
    pkt.next = 0;
    pkt.vif0 = 0x10000000;
    pkt.vif1 = 0x50000005;
    pkt.gifTag = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(8) << 60));
    pkt.regs = 0xF4343160;
    pkt.tex0 = 0x5DC00AE00;
    pkt.rgbaq.r = 0x80;
    pkt.rgbaq.g = 0x80;
    pkt.rgbaq.b = 0x80;
    pkt.rgbaq.a = 0x80;
    pkt.rgbaq.q = 0x800000p-23f;
    for (i = 0; i < n; i++) {



        if(sStoryFocusBlurDraw){int edge=i<n/2?i:n-1-i;pkt.rgbaq.a=edge<4?(4-edge)*28:0;}

        u1 = u + step;
        pkt.uv0.u = (u << 4) + 8;
        pkt.uv0.v = 8;
        pkt.uv1.u = (u1 << 4) + 8;
        pkt.uv1.v = 0x7F8;
        pkt.xyz0.x = (x << 4) + 0x7000;
        pkt.xyz0.y = 0x7200;
        pkt.xyz0.z = 0;
        pkt.xyz0.f = 0xFF;
        pkt.xyz1.x = ((x + 32) << 4) + 0x7000;
        pkt.xyz1.y = 0x8E00;
        pkt.xyz1.z = 0;
        pkt.xyz1.f = 0xFF;
        u = u1;
        x += 32;
        memcpy(p, &pkt.gifTag, pkt.tag.h.qwc << 4);
        p = (u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )p + (pkt.tag.h.qwc << 4));
    }
    }
    Dma_EndDirect(p);
}



void StgPanBlur_RestoreEnv(void) {
    u64 * __ptr32 __uptr p;

    p = Dma_BeginDirect();
    p[0] = ((u64)(6) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x1FF) << 16) | ((u64)(0) << 32) | ((u64)(0x1BF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0x70000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0;
    p[1] = 0x08;
    p += 2;
    Dma_EndDirect(p);
}
# 645 "/src/port/build/gen/src/src/sys/gfxm_a.c"
void GfxPost_DrawGlow(s32 passes, u32 color, u32 glow) {
    u64 * __ptr32 __uptr p;
    s32 i;
    s32 x;

    passes += passes & 1;
    Gfx_AddDefaultEnv();
    p = Dma_BeginDirect();
    p[0] = ((u64)(13) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0;
    p[1] = 0x4B;
    p += 2;
    p[0] = 0x40150;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7800) | ((u64)(0x7800) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0xFF) << 16) | ((u64)(0) << 32) | ((u64)(0xFF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x1FF) << 14) | ((u64)(0) << 24) | ((u64)(0x1BF) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080000000;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    p[1] = 0x55;
    p += 2;
    p[0] = 0x78007800;
    p[1] = 0x88008800;
    p += 2;
    p[0] = ((u64)(6) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x2000000664020E00 : 0x2000000664020000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = (u64)color | 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(16) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    x = 0;
    for (i = 0; i < 16; i++) {
        p[0] = (i * 32) << 4;
        p[1] = ((x + 0x780) << 4) | (0x7800 << 16);
        p += 2;
        p[0] = (((i + 1) * 32) << 4) | (0x1C00 << 16);
        p[1] = (s64)((x + 0x790) << 4) | ((u64)0x8800 << 16);
        p += 2;
        x += 16;
    }
    p[0] = ((u64)(9) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x20170;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7C00) | ((u64)(0x7C00) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x7F) << 16) | ((u64)(0) << 32) | ((u64)(0x7F) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0xFF) << 14) | ((u64)(0) << 24) | ((u64)(0xFF) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x100) << 26) | ((u64)Tex_Log2Size(0x100) << 30) | 0x12A00;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    x = 0;
    for (i = 0; i < 8; i++) {
        p[0] = (i * 32) << 4;
        p[1] = ((x + 0x7C0) << 4) | (0x7C00 << 16);
        p += 2;
        p[0] = (((i + 1) * 32) << 4) | (0x1000 << 16);
        p[1] = (s64)((x + 0x7D0) << 4) | ((u64)0x8400 << 16);
        p += 2;
        x += 16;
    }
    p[0] = ((u64)(10) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x101F6;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7E00) | ((u64)(0x7E00) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x3F) << 16) | ((u64)(0) << 32) | ((u64)(0x3F) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x7F) << 14) | ((u64)(0) << 24) | ((u64)(0x7F) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x80) << 26) | ((u64)Tex_Log2Size(0x80) << 30) | 0xAE00;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    p[0] = 0;
    p[1] = 0x7E007E00;
    p += 2;
    p[0] = 0x08000800;
    p[1] = 0x82008200;
    p += 2;
    p[0] = 0x00100010;
    p[1] = 0x7E007E00;
    p += 2;
    p[0] = 0x08100810;
    p[1] = 0x82008200;
    p += 2;
    p[0] = ((u64)(15) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x101F8;
    p[1] = 0x4D;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4F;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x3F) << 16) | ((u64)(0) << 32) | ((u64)(0x3F) << 48));
    p[1] = 0x41;
    p += 2;
    p[0] = ((u64)(0x7E00) | ((u64)(0x7E00) << 32));
    p[1] = 0x19;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x43;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x40) << 26) | ((u64)Tex_Log2Size(0x40) << 30) | 0x7F00;
    p[1] = 0x06;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x40) << 26) | ((u64)Tex_Log2Size(0x40) << 30) | 0x7EC0;
    p[1] = 0x07;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x3F) << 14) | ((u64)(0) << 24) | ((u64)(0x3F) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x3F) << 14) | ((u64)(0) << 24) | ((u64)(0x3F) << 34));
    p[1] = 0x09;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x15;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x43;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x48;
    p += 2;
    p[0] = ((u64)(passes) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(6) << 60));
    p[1] = 0x535310;
    p += 2;
    for (i = 0; i < passes; i++) {
        s32 u;
        s32 v;

        if (i & 1) {
            u = 0;
            v = 0;
        } else {
            u = 0x10;
            v = 0x10;
        }
        p[0] = !(i & 1) ? 0x356 : 0x156;
        p[1] = 0x3F80000080808080;
        p += 2;
        p[0] = u | ((s64)v << 16);
        p[1] = 0x7E007E00;
        p += 2;
        p[0] = (u + 0x400) | ((s64)(v + 0x400) << 16);
        p[1] = 0x82008200;
        p += 2;
    }
    p[0] = ((u64)(10) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x20170;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7C00) | ((u64)(0x7C00) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x7F) << 16) | ((u64)(0) << 32) | ((u64)(0x7F) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x3F) << 14) | ((u64)(0) << 24) | ((u64)(0x3F) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = (u64)glow | 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    p[0] = 0x00040004;
    p[1] = 0x7C007C00;
    p += 2;
    p[0] = 0x04040404;
    p[1] = 0x84008400;
    p += 2;
    p[0] = ((u64)(12) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x40150;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7800) | ((u64)(0x7800) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0xFF) << 16) | ((u64)(0) << 32) | ((u64)(0xFF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0x7F) << 14) | ((u64)(0) << 24) | ((u64)(0x7F) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x80) << 26) | ((u64)Tex_Log2Size(0x80) << 30) | 0xAE00;
    p[1] = 0x06;
    p += 2;
    p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    x = 0;
    for (i = 0; i < 4; i++) {
        s64 u0 = (x << 4) + 8;
        s64 u1 = ((x + 32) << 4) + 8;

        p[0] = u0 | ((u64)8 << 16);
        p[1] = ((i * 64 + 0x780) << 4) | (0x7800 << 16);
        p += 2;
        p[0] = u1 | ((u64)0x808 << 16);
        p[1] = (s64)((x * 2 + 0x7C0) << 4) | ((u64)0x8800 << 16);
        p += 2;
        x += 32;
    }
    p[0] = ((u64)(10) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x1FF) << 16) | ((u64)(0) << 32) | ((u64)(0x1BF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(2) << 2) | ((u64)(0) << 4) | ((u64)(0xFF) << 14) | ((u64)(0) << 24) | ((u64)(0xFF) << 34));
    p[1] = 0x08;
    p += 2;
    p[0] = ((u64)Tex_Log2Size(0x100) << 26) | ((u64)Tex_Log2Size(0x100) << 30) | 0x12A00;
    p[1] = 0x06;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x8000000068;
    p[1] = 0x42;
    p += 2;
    p[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    x = 0;
    for (i = 0; i < 8; i++) {
        s64 u0 = (x << 4) + 8;
        s64 u1 = ((x + 32) << 4) + 8;

        p[0] = u0 | ((u64)8 << 16);
        p[1] = ((i * 64 + 0x700) << 4) | (0x7200 << 16);
        p += 2;
        p[0] = u1 | ((u64)0x1008 << 16);
        p[1] = (s64)((x * 2 + 0x740) << 4) | ((u64)0x8E00 << 16);
        p += 2;
        x += 32;
    }
    p[0] = ((u64)(6) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x1FF) << 16) | ((u64)(0) << 32) | ((u64)(0x1BF) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0x70000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0;
    p[1] = 0x08;
    p += 2;
    Dma_EndDirect(p);
}


void GfxPost_DrawTex16(s32 tbp, u64 alpha) {
    GfxPostQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 u1;
    s32 step = 32;
    s32 u = 0;
    s32 x = 0;
    s32 half = 1;
    s32 w = 32;
    s32 h = 448;
    s32 n = 512 / step;

    p = Dma_BeginDirect();
    p[0] = ((u64)(8) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = alpha;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x8000000080;
    p[1] = 0x3B;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = (u32)(tbp | 0x24220000) | 0xE40000000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    for (i = 0; i < n; i++) {

        u1 = u + step;
        GfxPostQuad_Set(&q, 0x700, 0x720, u, 0, u1, h, x, 0, w, h, half);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)(q.y0 - 0x10) << 16);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)(q.y1 - 0x10) << 16);
        p += 2;
        u = u1;
        x += step;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    tag[1] = 0x5353;
    Dma_EndDirect(p);
}


void GfxPost_AddFrame16(s32 fbp, s32 fbmsk) {
    s32 lo = fbp | 0x2080000;
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        lo, (s64)(lo | ((s64)fbmsk << 32)) >> 32, 0x4C, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}

typedef struct GfxPostPkt40 {
    u32 w[16];
} GfxPostPkt40;


void GfxPost_AddScreenFrame(void) {
    GfxPostPkt40 pkt = {{
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        !(gGfx.frame & 1) ? 0x80070 : 0x80000, 0, 0x4C, 0,
        0x7000, 0x7200, 0x18, 0,
    }};

    Dma_AddData(&pkt, sizeof(pkt));
}


void ObjOutline_BuildClut(u8 *clut) {
    s32 i;

    for (i = 0; i < 0x100; i++) {
        s32 k = (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1));

        k *= 4;
        if (i == 0xFF) {
            clut[k + 0] = 0;
            clut[k + 1] = 0;
            clut[k + 2] = 0;
            clut[k + 3] = 0;
        } else {
            u8 c = i << 3;

            if (c == 0) {
                c = 0x80;
            }
            clut[k + 0] = c;
            clut[k + 1] = c;
            clut[k + 2] = 0;
            clut[k + 3] = 0x80;
        }
    }
}


void GfxPost_DrawDepthClutAt(s32 half, s32 tbp, s32 cbp, u64 alpha, s32 dx, s32 dy) {
    GfxPostQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 u1;
    s32 step = 32;
    s32 u = 0;
    s32 x = 0;
    s32 w = 32;
    s32 h = 448;
    s32 n = 512 / step;

    p = Dma_BeginDirect();
    p[0] = ((u64)(10) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x46;
    p += 2;
    p[0] = alpha;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x8000;
    p[1] = 0x3B;
    p += 2;
    p[0] = ((u64)(dx + 0x7000) | ((u64)(dy + 0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    if (half != 0) {
        p[0] = 0x60;
        p[1] = 0x14;
        p += 2;
    } else {
        p[0] = 0;
        p[1] = 0x14;
        p += 2;
    }
    p[0] = (u32)(tbp | 0x25B20000) | ((u64)cbp << 37) | 0x2000000E40000000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    for (i = 0; i < n; i++) {

        u1 = u + step;
        GfxPostQuad_Set(&q, 0x700, 0x720, u, 0, u1, h, x, 0, w, h, half);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)q.y0 << 16);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)q.y1 << 16);
        p += 2;
        u = u1;
        x += step;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    tag[1] = 0x5353;
    Dma_EndDirect(p);
}



void GfxPost_DrawTex16Texa(s32 tbp, u64 alpha, u8 ta0) {
    GfxPostQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 u1;
    s32 step = 32;
    s32 u = 0;
    s32 x = 0;
    s32 half = 1;
    s32 w = 32;
    s32 h = 448;
    s32 n = 512 / step;

    p = Dma_BeginDirect();
    p[0] = ((u64)(8) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x3000F;
    p[1] = 0x47;
    p += 2;
    p[0] = alpha;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = ((u64)(ta0) | ((u64)(1) << 15) | ((u64)(0) << 32));
    p[1] = 0x3B;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = (u32)(tbp | 0x24220000) | 0xE40000000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    for (i = 0; i < n; i++) {

        u1 = u + step;
        GfxPostQuad_Set(&q, 0x700, 0x720, u, 0, u1, h, x, 0, w, h, half);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)(q.y0 - 0x10) << 16);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)(q.y1 - 0x10) << 16);
        p += 2;
        u = u1;
        x += step;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    tag[1] = 0x5353;
    Dma_EndDirect(p);
}


void GfxPost_FillBlend(u64 alpha, u64 rgbaq) {
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 x0;

    p = Dma_BeginDirect();
    p[0] = ((u64)(6) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = alpha;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = rgbaq;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    x0 = 0;
    for (i = 0; i < 16; i++) {
        p[0] = ((x0 + 0x700) << 4) | (0x7200 << 16);
        p[1] = (s64)((x0 + 0x720) << 4) | ((u64)0x8E00 << 16);
        p += 2;
        x0 += 32;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x55;
    Dma_EndDirect(p);
}


void GfxPost_ClearWork(s32 fbp, s32 fbmsk) {
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 x0;

    p = Dma_BeginDirect();
    p[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = fbp | 0x2080000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    x0 = 0;
    for (i = 0; i < 16; i++) {
        p[0] = ((x0 + 0x700) << 4) | (0x7200 << 16);
        p[1] = (s64)((x0 + 0x720) << 4) | ((u64)0x8E00 << 16);
        p += 2;
        x0 += 32;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x55;
    p[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = (fbp | 0x2080000) | ((s64)fbmsk << 32);
    p[1] = 0x4C;
    p += 2;
    Dma_EndDirect(p);
}


void GfxPost_AddXyOffset(s32 x, s32 y) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        x, (s64)(x | ((s64)y << 32)) >> 32, 0x18, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjOutline_Init(void) {
    gObjOutline = Heap_Alloc(sizeof(ObjOutline), 0x20, 0, 2);
    memset(gObjOutline, 0, sizeof(ObjOutline));
    GfxClut_InitPacket(&gObjOutline->tex, 0x3E8C);
    ObjOutline_BuildClut(gObjOutline->tex.clut);
}


void ObjOutline_Term(void) {
    Heap_Free(gObjOutline);
    gObjOutline = 0;
}




extern void Port_GsMarker(s32 effect);



void ObjOutline_Draw(void) {

    Port_GsMarker(1);

    Dma_AddData(gObjOutline->tex.upload, 0x10);
    Dma_AddTexFlush();
    GfxPost_ClearWork(0x150, 0xFF000000);
    GfxPost_DrawDepthClutAt(0, 0x1C00, gObjOutline->tex.cbp, 0x8000000044, 0, 0);
    GfxPost_AddFrame16(0x150, 0xFFFFFF00);
    GfxPost_DrawDepthClutAt(0, 0x1C00, gObjOutline->tex.cbp, 0x8000000062, 0, 8);
    GfxPost_AddFrame16(0x150, 0xFFFF00FF);
    GfxPost_DrawDepthClutAt(0, 0x1C00, gObjOutline->tex.cbp, 0x8000000062, 0x10, 0);
    GfxPost_AddScreenFrame();
    Gfx_ClearScreen(0xFFFFFF, 0);
    Dma_AddZbuf(0xE0, 1);
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
    Dma_AddColClamp(1);
    GfxPost_AddXyOffset(0x7000, 0x7210);
    GfxPost_DrawTex16Texa(0x2A00, 0x8000000064, 0x30);
    GfxPost_AddXyOffset(0x7000, 0x71F0);
    GfxPost_DrawTex16Texa(0x2A00, 0x8000000064, 0x30);
    GfxPost_AddXyOffset(0x7000, 0x7200);
    GfxPost_DrawTex16Texa(0x2A00, 0x44, 0x80);
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0);
    GfxPost_FillBlend(0x52, 0x3F80000080646464);
}


void StgGlare_BuildClut(u8 *clut) {
    s32 i;

    for (i = 0; i < 0x100; i++) {
        s32 k = (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1)) * 4;

        if (i == 0xFF) {
            clut[k + 0] = 0xFF;
            clut[k + 1] = 0xFF;
            clut[k + 2] = 0xFF;
            clut[k + 3] = 0x80;
        } else {
            clut[k + 0] = 0xFF;
            clut[k + 1] = 0xFF;
            clut[k + 2] = 0xFF;
            clut[k + 3] = gStgGlare.alpha;
        }
    }
}


void StgGlare_Nop(void) {
}


void StgGlare_Update(void) {
    Mtx44 m;
    Vec4 light;
    s32 scr[4];
    s32 pt[3];
    View * __ptr32 __uptr view = gBtlCamView;

    if (gStgGlare.enabled != 0) {
        if (gStgGlare.track != 0) {
            BtlStage_GetLightVecA(&light);
            Vu0Screen_StoreMtx(&m);
            Mtx_ProjectInt(scr, &m, &light);
            pt[0] = scr[0] - 0xe00000p-13f;
            pt[1] = scr[1] - 0xe40000p-13f;
            pt[2] = scr[2];
            if (pt[2] > 0 && pt[0] >= view->scissorX0 && pt[0] <= view->scissorX1 + 1 && pt[1] >= view->scissorY0 &&
                pt[1] <= view->scissorY1 + 1) {
                if ((u32)gStgGlare.state < 2) {
                    gStgGlare.state = 1;
                    gStgGlare.level += gStgGlare.step;
                    if (gStgGlare.level > gStgGlare.max) {
                        gStgGlare.level = gStgGlare.max;
                        gStgGlare.state = 2;
                    }
                } else {
                    gStgGlare.level -= gStgGlare.step;
                    if (gStgGlare.level < gStgGlare.hold) {
                        gStgGlare.level = gStgGlare.hold;
                    }
                }
            } else {
                gStgGlare.level--;
                gStgGlare.state = 0;
                if (gStgGlare.level < gStgGlare.min) {
                    gStgGlare.level = gStgGlare.min;
                }
                gStgGlare.unk4DC = gStgGlare.step;
            }
        } else {
            gStgGlare.level = gStgGlare.max;
            gStgGlare.unk4DC = gStgGlare.step;
        }
        if (gStgGlare.reset != 0) {
            gStgGlare.level = gStgGlare.max;
            gStgGlare.unk4DC = gStgGlare.step;
            gStgGlare.reset = 0;
        } else {
            gStgGlare.reset = 0;
        }
    }
}


void StgGlare_Reset(void) {
    if (gStgGlare.enabled == 0) {
        gStgGlare.reset = 0;
        gStgGlare.state = 0;
        gStgGlare.level = gStgGlare.step;
    }
}


void StgGlare_Init(u16 cbp) {
    memset(&gStgGlare, 0, sizeof(StgGlare));
    GfxClut_InitPacket(&gStgGlare.tex, cbp);
    StgGlare_Reset();
}


void StgGlare_Term(void) {
}


void StgGlare_Draw(void) {
    if (gStgGlare.enabled != 0) {
        Gfx_AddDefaultEnv();
        Dma_AddData(gStgGlare.tex.upload, 0x10);
        Dma_AddTexFlush();
        Dma_AddZbuf(0xE0, 1);
        Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
        Dma_AddFillRect(0x700, 0x720, 0x200, 0x1C0, 0);
        Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
        GfxPost_DrawDepthClut(0, 0x1C00, gStgGlare.tex.cbp, 0x44);
        Dma_AddTexFlush();
        GfxPost_DrawGlow(10, 0x80808080, (gStgGlare.level << 16) | (gStgGlare.level << 8) | gStgGlare.level);
    }
}


void StgGlare_LoadParams(void) {
    StgGlareParam * __ptr32 __uptr param = BtlStage_GetList48();

    if (param == 0) {
        gStgGlare.alpha = 0x40;
        gStgGlare.step = 0x20;
        gStgGlare.max = 0x80;
        gStgGlare.hold = 0x50;
        gStgGlare.min = 4;
        gStgGlare.track = 0;
        gStgGlare.enabled = 0;
    } else {
        gStgGlare.enabled = param->flags & 1;
        gStgGlare.track = (param->flags >> 1) & 1;
        gStgGlare.step = param->step;
        gStgGlare.max = param->max;
        gStgGlare.hold = param->hold;
        gStgGlare.min = param->min;
        gStgGlare.alpha = param->alpha;
    }
    StgGlare_BuildClut(gStgGlare.tex.clut);
}


void StgDepthTint_BuildClut(u8 *clut, StgDepthTint *tint) {
    f32 table[0x100];
    s32 c[3];
    s32 i;

    memset(table, 0, sizeof(table));
    StgCurve_Build(&tint->curve, table);
    if (tint->additive != 0) {
        for (i = 0; i < 0x100; i++) {
            s32 k = (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1));

            k *= 4;
            if (tint->clearLast != 0 && i == 0xFF) {
                clut[k + 0] = 0;
                clut[k + 1] = 0;
                clut[k + 2] = 0;
                clut[k + 3] = 0;
            } else {
                f32 r = tint->r;
                f32 g = tint->g;
                f32 b = tint->b;
                f32 a = tint->a;

                c[0] = table[i] * r * 0x800000p-16f * a;
                clut[k + 0] = c[0];
                c[1] = table[i] * g * 0x800000p-16f * a;
                clut[k + 1] = c[1];
                c[2] = table[i] * b * 0x800000p-16f * a;
                clut[k + 2] = c[2];
                clut[k + 3] = 0x80;
            }
        }
    } else {
        for (i = 0; i < 0x100; i++) {
            s32 k = (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1));

            k *= 4;
            if (tint->clearLast != 0 && i == 0xFF) {
                clut[k + 0] = 0;
                clut[k + 1] = 0;
                clut[k + 2] = 0;
                clut[k + 3] = 0;
            } else {
                c[0] = tint->r * 0xff0000p-16f;
                c[1] = tint->g * 0xff0000p-16f;
                c[2] = tint->b * 0xff0000p-16f;
                clut[k + 0] = c[0];
                clut[k + 1] = c[1];
                clut[k + 2] = c[2];
                clut[k + 3] = (u32)(table[i] * 0x800000p-16f * tint->a);
            }
        }
    }
}


void StgDepthTint_Rebuild(void) {
    StgDepthTint * __ptr32 __uptr tint = gStgDepthTint;
    s32 i;

    for (i = 0; i < 2; i++, tint++) {
        StgDepthTint_BuildClut(tint->tex.clut, tint);
    }
}


void StgDepthTint_Init(u16 cbp) {
    s32 i;

    for (i = 0; i < 2; i++) {
        memset(&gStgDepthTint[i], 0, sizeof(StgDepthTint));
        GfxClut_InitPacket(&gStgDepthTint[i].tex, cbp + 4);
    }
}


void StgDepthTint_Term(void) {
}
# 1717 "/src/port/build/gen/src/src/sys/gfxm_a.c"
void StgDepthTint_Draw(void) {
    Mtx44 m;
    f32 level;
    View * __ptr32 __uptr view = gBtlCamView;
    StgDepthTint * __ptr32 __uptr tint;
    s32 medium = 0;
    s32 idx;

    if (!Battle_IsSplitScreen()) {
        if (BtlStage_GetWaterLevel(&level)) {
            Mtx_InverseRT(&m, &view->world2view2);
            medium = 0;
            if (level < m.m[3][1]) {
                medium = 1;
            }
        } else {
            medium = 0;
        }
    }
    tint = &gStgDepthTint[medium];
    if (tint->enabled != 0) {
        Gfx_AddDefaultEnv();
        Dma_AddData(tint->tex.upload, 0x10);
        Dma_AddTexFlush();
        Dma_AddZbuf(0xE0, 1);
        if (tint->additive != 0) {
            GfxPost_DrawDepthClut(0, 0x1C00, tint->tex.cbp, 0x48);
        } else {
            GfxPost_DrawDepthClut(0, 0x1C00, tint->tex.cbp, 0x44);
        }
    }
}

                                                             ;


void StgDepthTint_LoadParams(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        StgDepthTint * __ptr32 __uptr tint = &gStgDepthTint[i];
        StgDepthTintParam * __ptr32 __uptr param = BtlStage_GetList40(i);

        if (param == 0) {
            tint->additive = 1;
            tint->enabled = 0;
            tint->clearLast = 0;
            tint->r = 0x800000p-24f;
            tint->g = 0x800000p-24f;
            tint->b = 0x800000p-24f;
            tint->a = 0x800000p-23f;
            tint->curve.key[0].pos.x = 0x0p0f;
            tint->curve.key[0].pos.y = 0x0p0f;
            tint->curve.key[0].pos.z = 0x0p0f;
            tint->curve.key[0].pos.w = 0x800000p-23f;
            tint->curve.key[1].pos.x = 0x800000p-16f;
            tint->curve.key[1].pos.y = 0x0p0f;
            tint->curve.key[1].pos.z = 0x800000p-16f;
            tint->curve.key[1].pos.w = 0x800000p-23f;
            tint->curve.key[2].pos.x = 0xff0000p-16f;
            tint->curve.key[2].pos.y = 0x0p0f;
            tint->curve.key[2].pos.z = 0xff0000p-16f;
            tint->curve.key[2].pos.w = 0x800000p-23f;
        } else {
            tint->enabled = param->flags & 1;
            tint->additive = (param->flags >> 1) & 1;
            tint->clearLast = (param->flags >> 2) & 1;
            tint->r = param->r / 0xff0000p-16f;
            tint->g = param->g / 0xff0000p-16f;
            tint->b = param->b / 0xff0000p-16f;
            tint->a = param->a / 0xff0000p-16f;
            tint->curve.key[0].pos.x = param->key[0][0];
            tint->curve.key[0].pos.y = 0x0p0f;
            tint->curve.key[0].pos.z = param->key[0][1];
            tint->curve.key[0].pos.w = 0x800000p-23f;
            tint->curve.key[1].pos.x = param->key[1][0];
            tint->curve.key[1].pos.y = 0x0p0f;
            tint->curve.key[1].pos.z = param->key[1][1];
            tint->curve.key[1].pos.w = 0x800000p-23f;
            tint->curve.key[2].pos.x = param->key[2][0];
            tint->curve.key[2].pos.y = 0x0p0f;
            tint->curve.key[2].pos.z = param->key[2][1];
            tint->curve.key[2].pos.w = 0x800000p-23f;
        }
        StgDepthTint_BuildClut(tint->tex.clut, tint);
    }
}


void ObjGlow_BuildClut(void) {
    u8 * __ptr32 __uptr clut = gObjGlow->cur->clut;
    u8 * __ptr32 __uptr alpha = gObjGlow->table.alpha;
    s32 i;

    for (i = 0; i < 0x100; i++) {
        u8 * __ptr32 __uptr e = clut + (((i) & 0xE7) | (((i) & 8) << 1) | (((i) & 0x10) >> 1)) * 4;

        e[0] = 0xFF;
        e[1] = 0xFF;
        e[2] = 0xFF;
        e[3] = alpha[i];
    }
}


void ObjGlow_Init(void) {
    gObjGlow = Heap_Alloc(sizeof(ObjGlow), 0x20, 0, 2);
    memset(gObjGlow, 0, sizeof(ObjGlow));
    GfxClut_InitPacket(&gObjGlow->tex[0], 0x3E90);
    GfxClut_InitPacket(&gObjGlow->tex[1], 0x3E90);
    gObjGlow->cur = &gObjGlow->tex[gObjGlow->index];
    gObjGlow->index ^= 1;
    gObjGlow->cur = &gObjGlow->tex[gObjGlow->index];
    ObjGlow_BuildClut();
}


void ObjGlow_Term(void) {
    Heap_Free(gObjGlow);
    gObjGlow = 0;
}


void ObjGlow_SetAlphaTable(ObjGlowTable *table) {
    gObjGlow->table = *table;
}


void ObjGlow_Draw(void) {
    ObjGlow_BuildClut();
    Dma_AddData(gObjGlow->cur->upload, 0x10);
    Dma_AddTexFlush();
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0xFFFFFF);
    GfxPost_DrawDepthClut(0, 0x1C00, gObjGlow->cur->cbp, 0x44);
    Dma_AddFrame((gGfx.frame & 1) ? 0 : 0x70, 8, 0);
    GfxPost_DrawGlow(10, 0x80808080, 0x80808080);
}


void GfxPost_InitNop(void) {
}


void GfxPost_TermNop(void) {
}


void GfxPost_Nop106C70(void) {
}


s32 GfxPost_Stub106C78(void) {
    return 0;
}


void GfxPostQuad_SetColor(GfxPostQuad *q, s32 r, s32 g, s32 b, s32 a) {
    q->r = r;
    q->g = g;
    q->b = b;
    q->a = a;
}



void GfxPostQuad_Set(GfxPostQuad *q, s32 baseX, s32 baseY, s16 u0, s16 v0, s16 u1, s16 v1, s32 dx, s32 dy, s32 w, s32 h,
                     s16 half) {
    q->u0 = u0 << 4;
    q->v0 = v0 << 4;
    q->u1 = u1 << 4;
    q->v1 = v1 << 4;
    if (half != 0) {
        q->u0 = (u0 << 4) + 8;
        q->u1 = (u1 << 4) + 8;
        q->v0 = (v0 << 4) + 8;
        q->v1 = (v1 << 4) + 8;
    }
    q->dx = dx << 4;
    q->dy = dy << 4;
    q->w = w << 4;
    q->h = h << 4;
    q->x0 = (baseX << 4) + (dx << 4);
    q->y0 = (baseY << 4) + (dy << 4);
    q->x1 = (baseX << 4) + (dx << 4) + (w << 4);
    q->y1 = (baseY << 4) + (dy << 4) + (h << 4);
    q->r = 0x80;
    q->g = 0x80;
    q->b = 0x80;
    q->a = 0x80;
}
