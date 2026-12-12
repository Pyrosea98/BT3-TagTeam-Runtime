# 1 "/src/src/sys/gfxm_b_b.c"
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
# 1 "/src/src/sys/gfxm_b_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_b_b.c" 2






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
# 9 "/src/src/sys/gfxm_b_b.c" 2
# 1 "include/sys/gfxm_b.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_b.h" 2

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
# 7 "include/sys/gfxm_b.h" 2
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
# 8 "include/sys/gfxm_b.h" 2



typedef GfxPostQuad GfxQuad;


typedef struct IVec4 {
    s32 x, y, z, w;
} IVec4;


typedef struct GfxTexEntry {
               u8 unk00[0x30];
               u64 tex0;
               u8 unk38[8];
} GfxTexEntry;


typedef struct GfxTexFile {
               u8 unk00[0x10];
               GfxTexEntry * __ptr32 __uptr entries;
} GfxTexFile;


typedef struct GfxLensView {
               u8 unk00[0x40];
               Mtx44 mtx40;
               u8 unk80[0x200];
                s32 unk280;
                u8 unk284[0xC];
} GfxLensView;

typedef struct GfxLensCam {
                u8 unk000[0x720];
                GfxLensView views[2];
                GfxLensView * __ptr32 __uptr view;
} GfxLensCam;


typedef struct GfxClutWork {
                u8 packet[0x490];
                u8 * __ptr32 __uptr clut;
                u32 ref[4];
                u32 end[4];
                u16 cbp;
                u8 unk4B6[0xA];
} GfxClutWork;


typedef struct GfxLens {
               Vec4 pos;
               s32 life;
               s32 lifeMax;
               u32 rgba;
               f32 size;
               s32 blend;
               s32 hold;
               s32 unk28[2];
} GfxLens;

typedef struct GfxLensWork {
                GfxLens slot[8];
                GfxTexFile * __ptr32 __uptr tex;
                s32 unk184[3];
} GfxLensWork;


typedef struct GfxWaterLayer {
               f32 phaseU;
               f32 phaseV;
               f32 speedU;
               f32 speedV;
               u32 rgba;
} GfxWaterLayer;


typedef struct GfxWaterStage {
               u32 flags;
               u8 r, g, b, a;
} GfxWaterStage;

extern GfxWaterLayer * __ptr32 __uptr gGfxWater;
extern GfxClutWork gGfxDepthFog;
extern GfxLensView * __ptr32 __uptr gBtlCamView;
extern s32 D_002FE8D0[];
extern GfxLensWork gGfxLens;
extern GfxClutWork * __ptr32 __uptr gGfxAlphaKey;
extern GfxLensCam * __ptr32 __uptr gBtlCam;

void GfxPost_DrawDepthClut(s32 mode, s32 tbp, s32 cbp, u64 alpha);
void GfxPost_CopyAlphaToDepth(void);
void GfxPost_DrawTexRect(u64 tex0, s32 x, s32 y, s32 w, s32 h, s32 fullHeight);
void GfxPost_DrawTintRect(u64 alpha, Vec4 *color);
void GfxLens_Init(void);
void GfxLens_Clear(void);
s32 GfxLens_Start(Vec4 *pos, s32 life, u32 rgba, s32 blend, f32 size);
void GfxLens_Stop(u32 slot);
void GfxLens_SetHold(u32 slot, s32 hold);
void GfxLens_SetPos(u32 slot, Vec4 *pos);
void GfxLens_DrawFull(void);
void GfxAlphaKey_Init(void);
void GfxAlphaKey_Term(void);
void GfxAlphaKey_Draw(void);
void GfxWater_Init(void);
void GfxWater_Term(void);
void GfxWater_LoadStageColor(void);
void GfxWater_Draw(void);
void GfxDepthFog_Init(u16 cbp);
void GfxDepthFog_Draw(void);
# 10 "/src/src/sys/gfxm_b_b.c" 2
# 1 "include/sys/gfxm_b_b.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_b_b.h" 2


typedef struct TexChunkHdr {
               u64 tag;
               s32 next;
               s32 size;
} TexChunkHdr;


typedef struct TexChainEnt {
               s32 size;
               u32 * __ptr32 __uptr data;
               u64 tag;
} TexChainEnt;


typedef struct TexChain {
               TexChainEnt * __ptr32 __uptr list;
               u32 * __ptr32 __uptr tags;
               u32 count;
               void * __ptr32 __uptr file;
} TexChain;


typedef struct TexEntry {
               u32 pixOfs;
               u32 clutOfs;
               s32 pixSize;
               s32 clutSize;
               s32 tbpStep;
               s32 cbpStep;
               u32 pixBlt;
               u32 clutBlt;
               s32 tbpOfs;
               s32 cbpOfs;
               u8 unk28[8];
               u64 tex0;
               void * __ptr32 __uptr pix;
               void * __ptr32 __uptr clut;
} TexEntry;


typedef struct TexFile {
               u32 count;
               u32 entOfs;
               u8 unk08[8];
               TexEntry * __ptr32 __uptr ent;
} TexFile;


typedef struct TexBltPacket {
               u32 dmaTag[4];
               u64 gifTag[2];
               u64 bitbltbuf;
               u64 reg;
} TexBltPacket;

extern TexBltPacket gTexBltPacket;

s32 Tex_Log2Size(s32 size);
void Res_RelocateOffsets(TexFile * __ptr32 __uptr *out, u8 *base, TexFile *hdr);
void Tex_UploadPixels(TexEntry *e, s32 tbp);
void Tex_UploadClut(TexEntry *e, s32 cbp);
void TexFile_UploadPacked(TexFile *file, s32 tbp, s32 cbp);
void TexFile_UploadOne(TexFile *file, s32 index, s32 tbp, s32 cbp);
void Tex_Upload(TexEntry *e, s32 tbp, s32 cbp);
void TexFile_UploadRangePacked(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp);
void TexFile_UploadRange(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp);
void TexFile_UploadAll(TexFile *file, s32 tbp, s32 cbp);
void TexFile_UploadAt(TexFile *file, s32 index, s32 tbp, s32 cbp);
# 11 "/src/src/sys/gfxm_b_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);

TexChain TexChain_Build(u8 *file);
TexChain TexChain_BuildPair(u8 *file, s32 index);
void TexChain_AddCbp(TexChain chain, s32 add);
void Tex_UploadPixels(TexEntry *e, s32 tbp);
void Tex_UploadClut(TexEntry *e, s32 cbp);


void TexChain_WriteTags(TexChain chain) {
    u32 i;
    s32 n = 0;

    for (i = 0; i < chain.count; i++) {
        chain.tags[n++] = 0x30000000 + chain.list[i].size / 16;
        chain.tags[n++] = (u32)chain.list[i].data;
        chain.tags[n++] = 0;
        chain.tags[n++] = 0;
    }
    chain.tags[n++] = 0x70000000;
    chain.tags[n++] = 0;
    chain.tags[n++] = 0;
    chain.tags[n++] = 0;
}
# 44 "/src/src/sys/gfxm_b_b.c"
TexChain TexChain_Build(u8 *file) {
    TexChain chain;
    TexChunkHdr * __ptr32 __uptr hdr;
    s32 ofs = 0x10;
    s32 n = 1;
    s32 size;

    hdr = (TexChunkHdr * __ptr32 __uptr )file;
    while (1) {
        s32 next = hdr->next;

        if (next == 0) {
            ofs = hdr->size + ofs;
            if (ofs % 64 != 0) {
                ofs = ofs / 64 * 64 + 64;
            }
            break;
        }
        ofs += next;
        n++;
        hdr = (TexChunkHdr * __ptr32 __uptr )(file + ofs);
        ofs += 0x10;
    }
    memset(&chain, 0, sizeof(chain));
    chain.list = (TexChainEnt * __ptr32 __uptr )(file + ofs);
    chain.file = file;
    size = n * 16;
    if (size % 64 != 0) {
        size = size / 64 * 64 + 64;
    }
    ofs += size;
    chain.tags = (u32 * __ptr32 __uptr )(file + ofs);
    n = 0;
    ofs = 0;
    do {
        hdr = (TexChunkHdr * __ptr32 __uptr )(file + ofs);
        ofs += 0x10;
        chain.list[n].tag = hdr->tag;
        if (hdr->next == 0) {
            chain.list[n].size = hdr->size;
        } else {
            chain.list[n].size = hdr->next;
        }
        chain.list[n].data = (u32 * __ptr32 __uptr )(file + ofs);
        n++;
        ofs += hdr->next;
    } while (hdr->next != 0);
    chain.count = n;
    TexChain_WriteTags(chain);
    return chain;
}


TexChain TexChain_BuildAt(u8 *file, s32 unused, s32 cbp) {
    TexChain chain;

    chain = TexChain_Build(file);
    TexChain_AddCbp(chain, cbp);
    return chain;
}






TexChain TexChain_BuildPair(u8 *file, s32 index) {
    TexChain chain;
    TexChunkHdr * __ptr32 __uptr hdr;
    s32 ofs = 0x10;
    s32 n = 1;
    s32 size;
    s32 i;
    s32 count = 2;

    hdr = (TexChunkHdr * __ptr32 __uptr )file;
    while (1) {
        s32 next = hdr->next;

        if (next == 0) {
            ofs = hdr->size + ofs;
            if (ofs % 64 != 0) {
                ofs = ofs / 64 * 64 + 64;
            }
            break;
        }
        ofs += next;
        n++;
        hdr = (TexChunkHdr * __ptr32 __uptr )(file + ofs);
        ofs += 0x10;
    }
    memset(&chain, 0, sizeof(chain));
    chain.list = (TexChainEnt * __ptr32 __uptr )(file + ofs + index * 0x20);
    chain.file = file;
    size = n * 16;
    if (size % 64 != 0) {
        size = size / 64 * 64 + 64;
    }
    ofs += size;
    chain.tags = (u32 * __ptr32 __uptr )(file + ofs + index * 0x40);
    ofs = 0;
    for (i = 0; i < index * 2; i++) {
        hdr = (TexChunkHdr * __ptr32 __uptr )(file + ofs);
        ofs += 0x10;
        if (hdr->next == 0) {
            break;
        }
        ofs += hdr->next;
    }
    for (i = 0; i < count; i++) {
        hdr = (TexChunkHdr * __ptr32 __uptr )(file + ofs);
        ofs += 0x10;
        chain.list[i].tag = hdr->tag;
        if (hdr->next == 0) {
            chain.list[i].size = hdr->size;
        } else {
            chain.list[i].size = hdr->next;
        }
        chain.list[i].data = (u32 * __ptr32 __uptr )(file + ofs);
        if (hdr->next == 0) {
            break;
        }
        ofs += hdr->next;
    }
    chain.count = count;
    TexChain_WriteTags(chain);
    return chain;
}


void TexChain_BuildPairs(TexChain *out, u8 *file, s32 cbp, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        out[i] = TexChain_BuildPair(file, i);
        TexChain_AddCbp(out[i], cbp);
    }
}


void TexChain_AddCbp(TexChain chain, s32 add) {
    u32 i;

    for (i = 0; i < chain.count; i++) {
        chain.list[i].data[9] = add + chain.list[i].data[9];
    }
}


s32 Tex_Log2Size(s32 size) {
    s32 n;

    switch (size) {
        case 2:
            n = 1;
            break;
        case 4:
            n = 2;
            break;
        case 8:
            n = 3;
            break;
        case 16:
            n = 4;
            break;
        case 32:
            n = 5;
            break;
        case 64:
            n = 6;
            break;
        case 112:
            n = 7;
            break;
        case 128:
            n = 7;
            break;
        case 224:
            n = 8;
            break;
        case 256:
            n = 8;
            break;
        case 448:
            n = 9;
            break;
        case 512:
            n = 9;
            break;
        case 640:
            n = 10;
            break;
        default:
            n = 1;
            break;
    }
    return n;
}


void Res_RelocateOffsets(TexFile * __ptr32 __uptr *out, u8 *base, TexFile *hdr) {
    u32 i;
    TexEntry * __ptr32 __uptr e;

    *out = hdr;
    hdr->ent = (TexEntry * __ptr32 __uptr )(base + hdr->entOfs * 4);
    for (i = 0; i < (*out)->count; i++) {
        e = &(*out)->ent[i];
        if (e->pixOfs != 0) {
            e->pix = base + e->pixOfs * 4;
        }
        if (e->clutOfs != 0) {
            e->clut = base + e->clutOfs * 4;
        }
    }
}


void Tex_UploadPixels(TexEntry *e, s32 tbp) {
    if (e->pixOfs != 0) {
        gTexBltPacket.bitbltbuf = ((s64)tbp << 32) | ((u64)e->pixBlt << 48);
        Dma_AddData(&gTexBltPacket, sizeof(TexBltPacket));
        Dma_AddRef(e->pix, e->pixSize);
    }
}


void Tex_UploadClut(TexEntry *e, s32 cbp) {
    if (e->clutOfs != 0) {
        gTexBltPacket.bitbltbuf = ((s64)cbp << 32) | ((u64)e->clutBlt << 48);
        Dma_AddData(&gTexBltPacket, sizeof(TexBltPacket));
        Dma_AddRef(e->clut, e->clutSize);
    }
}


void TexFile_UploadPacked(TexFile *file, s32 tbp, s32 cbp) {
    u32 i;
    TexEntry * __ptr32 __uptr e;

    for (i = 0; i < file->count; i++) {
        e = &file->ent[i];
        Tex_UploadPixels(e, tbp);
        Tex_UploadClut(e, cbp);
        tbp += e->tbpStep;
        cbp += e->cbpStep;
    }
}


void TexFile_UploadOne(TexFile *file, s32 index, s32 tbp, s32 cbp) {
    TexEntry * __ptr32 __uptr e = &file->ent[index];

    if (tbp >= 0) {
        Tex_UploadPixels(e, tbp);
    }
    if (cbp >= 0) {
        Tex_UploadClut(e, cbp);
    }
}


void Tex_Upload(TexEntry *e, s32 tbp, s32 cbp) {
    if (tbp >= 0) {
        Tex_UploadPixels(e, tbp);
    }
    if (cbp >= 0) {
        Tex_UploadClut(e, cbp);
    }
}


void TexFile_UploadRangePacked(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp) {
    s32 i;
    TexEntry * __ptr32 __uptr e;

    for (i = 0; (u32)i < file->count; i++) {
        e = &file->ent[i];
        if (i >= first && i < first + count) {
            Tex_UploadPixels(e, tbp);
            Tex_UploadClut(e, cbp);
        }
        tbp += e->tbpStep;
        cbp += e->cbpStep;
    }
}


void TexFile_UploadRange(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp) {
    s32 i;
    TexEntry * __ptr32 __uptr e;

    for (i = 0; (u32)i < file->count; i++) {
        if (i >= first && i < first + count) {
            e = &file->ent[i];
            if (tbp >= 0) {
                Tex_UploadPixels(e, e->tbpOfs + tbp);
            }
            if (cbp >= 0) {
                Tex_UploadClut(e, e->cbpOfs + cbp);
            }
        }
    }
}


void TexFile_UploadAll(TexFile *file, s32 tbp, s32 cbp) {
    u32 i;
    TexEntry * __ptr32 __uptr e;

    for (i = 0; i < file->count; i++) {
        e = &file->ent[i];
        if (e->pixSize != 0) {
            Tex_UploadPixels(e, e->tbpOfs + tbp);
        }
        if (e->clutSize != 0) {
            Tex_UploadClut(e, e->cbpOfs + cbp);
        }
    }
}


void TexFile_UploadAt(TexFile *file, s32 index, s32 tbp, s32 cbp) {
    TexEntry * __ptr32 __uptr e = &file->ent[index];

    if (e->pixSize != 0) {
        Tex_UploadPixels(e, e->tbpOfs + tbp);
    }
    if (e->clutSize != 0) {
        Tex_UploadClut(e, e->cbpOfs + cbp);
    }
}



void GfxClut_InitPacket(GfxClutWork *work, u16 cbp) {
    u32 * __ptr32 __uptr w = (u32 * __ptr32 __uptr )work;
    u64 blt = (u64)cbp << 32;
    u32 endTag = 0x70000000;


    work->cbp = cbp;
    w[0] = 0;
    w[1] = 0;
    w[2] = 0;
    w[3] = 0x50000000 | 0x48;
    w[4] = 0x8000 | 4;
    w[5] = 0x10000000;
    w[6] = 0xE;
    w[7] = 0;
    w[8] = blt;
    w[9] = blt >> 32;
    w[10] = 0x50;
    w[11] = 0;
    w[12] = 0;
    w[13] = 0;
    w[14] = 0x51;
    w[15] = 0;
    w[16] = 16;
    w[17] = 16;
    w[18] = 0x52;
    w[19] = 0;
    w[20] = 0;
    w[21] = 0;
    w[22] = 0x53;
    w[23] = 0;
    w[24] = 0x8000 | 0x40;
    w[25] = 0x08000000;
    w[26] = 0;
    w[27] = 0;
    w[0x470 / 4] = 0x8000 | 1;
    w[0x474 / 4] = 0x10000000;
    w[0x478 / 4] = 0xE;
    w[0x47C / 4] = 0;
    w[0x480 / 4] = 0;
    w[0x484 / 4] = 0;
    work->clut = (u8 * __ptr32 __uptr )&w[28];
    w[0x488 / 4] = 0x3F;
    w[0x48C / 4] = 0;
    work->ref[1] = (u32)work;
    work->ref[2] = 0;
    work->ref[3] = 0;
    work->end[0] = endTag;
    work->end[1] = 0;
    work->end[2] = 0;
    work->end[3] = 0;
    work->ref[0] = 0x30000000 | 0x49;
}
