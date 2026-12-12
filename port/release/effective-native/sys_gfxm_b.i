# 1 "/src/port/build/gen/src/src/sys/gfxm_b.c"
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
# 1 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2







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
# 10 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2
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
# 11 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2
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
# 12 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2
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
# 13 "/src/port/build/gen/src/src/sys/gfxm_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void GfxPostQuad_Set(GfxQuad *out, s32 baseX, s32 baseY, s16 u0, s16 v0, s16 u1, s16 v1, s32 dx, s32 dy, s32 w, s32 h,
                          s16 half);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 k);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Div(Vec4 *dst, Vec4 *src, f32 d);
extern void Vec4_ToFixed4(IVec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_Transpose(Mtx44 *dst, Mtx44 *src);
extern void Vu0Screen_StoreMtx(Mtx44 *dst);

void TexFile_UploadPacked(GfxTexFile *file, s32 tbp, s32 cbp);
s32 Tex_Log2Size(s32 n);
void GfxClut_InitPacket(GfxClutWork *work, u16 cbp);
extern GfxWaterStage *BtlStage_GetList90(void);
void GfxWater_SetColor(s32 view, u8 r, u8 g, u8 b, s32 a);
extern s32 BtlStage_GetWaterLevel(f32 *level);
extern s32 Battle_IsSplitScreen(void);
extern s32 DemoCam_IsActive(void);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_cosf(f32 x);


typedef struct GfxBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} GfxBattleWork;
extern GfxBattleWork *Battle_GetWork(void);


typedef f32 GfxFVec[4] __attribute__((aligned(16)));
typedef s32 GfxIVec[4] __attribute__((aligned(16)));
typedef f32 GfxFMtx[4][4] __attribute__((aligned(16)));

void GfxLens_Draw(s32 split, s32 side);
void GfxLens_DrawAll(GfxLensView *view, s32 split, s32 side);
u64 *GfxLens_PutCapture(u64 *p, s32 split, s32 side);
void GfxWater_DrawView(s32 split, s32 view);
void GfxPost_ShiftHighWord(s32 fbp, s32 tbp, s32 h);




void GfxPost_DrawDepthClut(s32 mode, s32 tbp, s32 cbp, u64 alpha) {
    GfxQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    u32 z;
    s32 i;
    s32 u1;
    s32 w = 32;
    s32 tw = 32;
    s32 u = 0;
    s32 x = 0;
    s32 h = 448;
    s32 n = 512 / w;

    p = Dma_BeginDirect();
    p[0] = ((u64)(8) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    z = 0xFFA8;
    if (mode != 0) {
        p[0] = 0x70000;
    } else {
        p[0] = 0x30000;
        z = 0;
    }
    p[1] = 0x47;
    p += 2;
    p[0] = alpha;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x8000000000;
    p[1] = 0x3B;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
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
        u1 = u + 32;
        GfxPostQuad_Set(&q, 0x700, 0x720, u, 0, u1, h, x, 0, tw, h, 1);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)q.y0 << 16) | ((u64)z << 32);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)q.y1 << 16) | ((u64)z << 32);
        p += 2;
        u = u1;
        x += 32;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    tag[1] = 0x5353;
    Dma_EndDirect(p);
}


void GfxPost_CopyAlphaToDepth(void) {
    GfxQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 u1;
    s32 w = 32;
    s32 tw = 32;
    s32 u = 0;
    s32 x = 0;
    s32 h = 448;
    s32 n = 512 / w;

    p = Dma_BeginDirect();
    p[0] = ((u64)(9) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0xFFFFFF) << 32));
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x8000000044;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0xE64020E00 : 0xE64020000;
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
        u1 = u + 32;
        GfxPostQuad_Set(&q, 0x700, 0x720, u, 0, u1, h, x, 0, tw, h, 1);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)q.y0 << 16);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)q.y1 << 16);
        p += 2;
        u = u1;
        x += 32;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    tag[1] = 0x5353;
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    Dma_EndDirect(p);
}


void GfxPost_DrawTexRect(u64 tex0, s32 x, s32 y, s32 w, s32 h, s32 fullHeight) {
    GfxQuad q;
    u64 * __ptr32 __uptr p;
    s32 tw;
    s32 th;
    GfxLens * __ptr32 __uptr f;

    p = Dma_BeginDirect();
    p[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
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
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = tex0;
    p[1] = 0x06;
    p += 2;
    tw = 1 << ((s32)(tex0 >> 26) & 0xF);
    if (fullHeight != 0) {
        th = 448;
    } else {
        th = 1 << ((s32)(tex0 >> 30) & 0xF);
    }
    GfxPostQuad_Set(&q, 0x700, 0x720, 0, 0, tw, th, x, y, w, h, 0);
    p[0] = ((u64)(2) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    p[1] = 0x53;
    p += 2;
    p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
    p[1] = (s64)q.x0 | ((s64)q.y0 << 16);
    p += 2;
    p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
    p[1] = (s64)q.x1 | ((s64)q.y1 << 16);
    p += 2;
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x50000;
    p[1] = 0x47;
    p += 2;
    Dma_EndDirect(p);
}




void GfxPost_DrawTintRect(u64 alpha, Vec4 *color) {
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 x = 0;

    Gfx_AddDefaultEnv();
    Dma_AddZbuf(0xE0, 1);
    p = Dma_BeginDirect();
    p[0] = ((u64)(5) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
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
    p[0] = (u64)(u8)(u32)color->x | ((u64)(u8)(u32)color->y << 8) | ((u64)(u8)(u32)color->z << 16) |
           ((u64)(u8)(u32)color->w << 24) | 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    for (i = 0; i < 16; i++) {
        p[0] = (s64)((x << 4) + 0x7000) | 0x72000000;
        p[1] = (s64)(((x + 32) << 4) + 0x7000) | 0x8E000000;
        p += 2;
        x += 32;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x55;
    Dma_EndDirect(p);
    Dma_AddZbuf(0xE0, 0);
}


void GfxLens_Init(void) {
    memset(&gGfxLens, 0, sizeof(GfxLensWork));
}


void GfxLens_Stub107758(void) {
}


void GfxLens_Clear(void) {
    memset(&gGfxLens, 0, sizeof(gGfxLens.slot));
}


s32 GfxLens_Start(Vec4 *pos, s32 life, u32 rgba, s32 blend, f32 size) {
    s32 i;
    GfxLens * __ptr32 __uptr f;

    for (i = 0, f = gGfxLens.slot; i < 8; i++, f++) {
        if (f->life == 0) {
            f->lifeMax = life;
            f->life = life;
            f->rgba = rgba;
            f->blend = blend;
            f->size = size;
            Vec4_Copy(&f->pos, pos);
            return i;
        }
    }
    return -1;
}


void GfxLens_Stop(u32 slot) {
    if (slot < 8) {
        gGfxLens.slot[slot].life = 0;
    }
}


void GfxLens_SetHold(u32 slot, s32 hold) {
    if (slot < 8) {
        gGfxLens.slot[slot].hold = hold;
    }
}


void GfxLens_SetPos(u32 slot, Vec4 *pos) {
    if (slot < 8) {
        Vec4_Copy(&gGfxLens.slot[slot].pos, pos);
    }
}



void GfxLens_DrawOne(IVec4 *pt, s32 split, s32 side, u32 rgba, s32 blend) {
    u64 * __ptr32 __uptr p;
    s32 i;
    f32 s;
    f32 t;

    Gfx_AddDefaultEnv();
    p = Dma_BeginDirect();
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    switch (blend) {
        case 0:
        default:
            p[0] = 0x54;
            p[1] = 0x42;
            p += 2;
            break;
        case 1:
            p[0] = 0x58;
            p[1] = 0x42;
            p += 2;
            break;
        case 2:
            p[0] = 0x52;
            p[1] = 0x42;
            p += 2;
            break;
    }
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5510;
    p += 2;
    p[0] = 0x246;
    p[1] = 0x3F80000000000000;
    p += 2;
    p[0] = 0x72007000;
    p[1] = 0x8E009000;
    p += 2;
    p[0] = ((u64)(4) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(6) << 60));
    p[1] = 0x535310;
    p += 2;
    for (i = 0; i < 4; i++) {
        p[0] = 0x356;
        p[1] = 0x3F80000020808080;
        p += 2;
        p[0] = 0;
        p[1] = (s64)pt[i].x | ((s64)pt[i].y << 16);
        p += 2;
        p[0] = 0x0FF00FF0;
        p[1] = (s64)pt[4].x | ((s64)pt[4].y << 16);
        p += 2;
    }
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(6) << 60));
    p[1] = 0x525210;
    p += 2;
    p[0] = 0x56;
    p[1] = (u64)rgba | 0x3F80000000000000;
    p += 2;
    s = (f32)(pt[5].x - 0x7000) * 0x800000p-32f * 0x800000p-27f;
    t = (f32)(pt[5].y - 0x7200) * 0x924924p-32f * 0x800000p-27f;
    if (split != 0) {
        s += s;
        if (side != 0) {
            s -= 0x800000p-23f;
        }
    }
    p[0] = (u64) * (u32 * __ptr32 __uptr )&s | ((u64) * (u32 * __ptr32 __uptr )&t << 32);
    p[1] = (s64)pt[0].x | ((s64)pt[0].y << 16);
    p += 2;
    s = (f32)(pt[6].x - 0x7000) * 0x800000p-32f * 0x800000p-27f;
    t = (f32)(pt[6].y - 0x7200) * 0x924924p-32f * 0x800000p-27f;
    if (split != 0) {
        s += s;
        if (side != 0) {
            s -= 0x800000p-23f;
        }
    }
    p[0] = (u64) * (u32 * __ptr32 __uptr )&s | ((u64) * (u32 * __ptr32 __uptr )&t << 32);
    p[1] = (s64)pt[3].x | ((s64)pt[3].y << 16);
    p += 2;
    Dma_EndDirect(p);
}


static inline s32 GfxLens_IsOnScreen(GfxIVec *scr) {
    s32 flags;

    if (scr[4][2] <= 0) {
        return 0;
    }
    flags = (scr[0][0] >= 0x7000 && scr[0][0] <= 0x9000) | (scr[3][0] >= 0x7000 && scr[3][0] <= 0x9000);
    if (scr[0][0] <= 0x7000 && scr[3][0] >= 0x9000) {
        flags |= 1;
    }
    if (scr[3][0] <= 0x7000) {
        flags |= scr[0][0] >= 0x9000;
    }
    if (scr[0][1] >= 0x7200 && scr[0][1] <= 0x8E00) {
        flags |= 2;
    }
    if (scr[3][1] >= 0x7200 && scr[3][1] <= 0x8E00) {
        flags |= 2;
    }
    if (scr[0][1] <= 0x7200 && scr[3][1] >= 0x8E00) {
        flags |= 2;
    }
    if (scr[3][1] <= 0x7200 && scr[0][1] >= 0x8E00) {
        flags |= 2;
    }
    return flags == 3;
}
# 479 "/src/port/build/gen/src/src/sys/gfxm_b.c"
void GfxLens_DrawAll(GfxLensView *view, s32 split, s32 side) {
    GfxFMtx rot;
    GfxFVec offs[7] = {
        { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x0p0f }, { 0x800000p-23f, (-0x800000p-23f), 0x0p0f, 0x0p0f }, { (-0x800000p-23f), 0x800000p-23f, 0x0p0f, 0x0p0f }, { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
        { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x0p0f }, { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
    };
    GfxFVec pos[7];
    GfxIVec scr[7];
    GfxFVec tmp;
    GfxFMtx w2s;
    s32 i;
    s32 j;
    GfxLens * __ptr32 __uptr f;
    f32 t;
    f32 half;
    GfxFVec * __ptr32 __uptr v;
    s32 o;
    f32 * __ptr32 __uptr w;

    Vu0Screen_StoreMtx((Mtx44 * __ptr32 __uptr )w2s);
    Mtx_Transpose((Mtx44 * __ptr32 __uptr )rot, &view->mtx40);
    for (j = 0; j < 8; j++) {
        f = &gGfxLens.slot[j];
        if (f->life == 0) {
            continue;
        }
        if (f->hold == 0) {
            f->life--;
        }
        t = (f32)f->life / (f32)f->lifeMax * f->size;
        half = f->size * 0x800000p-24f;
        for (i = 0, w = &pos[0][3], v = pos, o = 0; i < 7; i++, o += 0x10) {
            if (i < 5) {
                Vec4_Scale((Vec4 * __ptr32 __uptr )*v, (Vec4 * __ptr32 __uptr )((u8 * __ptr32 __uptr )offs + o), t);
            } else {
                Vec4_Scale((Vec4 * __ptr32 __uptr )*v, (Vec4 * __ptr32 __uptr )((u8 * __ptr32 __uptr )offs + o), half + t * 0x800000p-24f);
            }
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )*v, (Mtx44 * __ptr32 __uptr )rot, (Vec4 * __ptr32 __uptr )*v);
            Vec4_Add((Vec4 * __ptr32 __uptr )*v, &f->pos, (Vec4 * __ptr32 __uptr )*v);
            *(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )w + o) = 0x800000p-23f;
            v++;
        }
        for (i = 0; i < 7; i++) {
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )tmp, (Mtx44 * __ptr32 __uptr )w2s, (Vec4 * __ptr32 __uptr )pos[i]);
            Vec4_Div((Vec4 * __ptr32 __uptr )tmp, (Vec4 * __ptr32 __uptr )tmp, tmp[3]);
            Vec4_ToFixed4((IVec4 * __ptr32 __uptr )scr[i], (Vec4 * __ptr32 __uptr )tmp);
        }
        if (GfxLens_IsOnScreen(scr)) {
            GfxLens_DrawOne((IVec4 * __ptr32 __uptr )scr, split, side, f->rgba, f->blend);
        }
    }
}
# 542 "/src/port/build/gen/src/src/sys/gfxm_b.c"
u64 *GfxLens_PutCapture(u64 *p, s32 split, s32 side) {
    s32 i;
    s32 u;
    s32 sh;
    s32 x;
    s32 col;

    p[0] = ((u64)(13) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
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
    p[0] = ((u64)(0x150) | ((u64)(4) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32));
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7800) | ((u64)(0x7800) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(255) << 16) | ((u64)(0) << 32) | ((u64)(255) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0x6FC007FC00A;
    p[1] = 0x08;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x20000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080000000;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(6) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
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
    p[0] = 0;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x116;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    col = 0;
    sh = 4;
    if (split != 0) {
        col = side == 1 ? 16 : 0;
        sh = 3;
    }
    x = col << 5;
    p[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    for (i = 0; i < 16; i++) {
        if (i == 0) {
            if (side == 1) {
                p[0] = (x + 3) << sh;
                p[1] = ((0x78 + i) << 8) | 0x78000000;
                p += 2;
            } else {
                p[0] = x << sh;
                p[1] = ((0x78 + i) << 8) | 0x78000000;
                p += 2;
            }
            p[0] = ((x + i * 32 + 32) << sh) | 0x1C000000;
            p[1] = (u64)((0x79 + i) << 8) | 0x88000000;
            p += 2;
        } else {
            u = x + i * 32;
            if (i == 15) {
                p[0] = u << sh;
                p[1] = ((0x78 + i) << 8) | 0x78000000;
                p += 2;
                p[0] = ((u + 31) << sh) | 0x1C000000;
                p[1] = (u64)((0x79 + i) << 8) | 0x88000000;
            } else {
                p[0] = u << sh;
                p[1] = ((0x78 + i) << 8) | 0x78000000;
                p += 2;
                p[0] = ((u + 32) << sh) | 0x1C000000;
                p[1] = (u64)((0x79 + i) << 8) | 0x88000000;
            }
            p += 2;
        }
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
    if (split != 0) {
        if (side == 0) {
            p[0] = ((u64)(0) | ((u64)(256) << 16) | ((u64)(0) << 32) | ((u64)(447) << 48));
            p[1] = 0x40;
            p += 2;
        } else {
            p[0] = ((u64)(256) | ((u64)(511) << 16) | ((u64)(0) << 32) | ((u64)(447) << 48));
            p[1] = 0x40;
            p += 2;
        }
    } else {
        p[0] = ((u64)(0) | ((u64)(511) << 16) | ((u64)(0) << 32) | ((u64)(447) << 48));
        p[1] = 0x40;
        p += 2;
    }
    p[0] = 0x70000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0;
    p[1] = 0x08;
    p += 2;
    return p;
}



void GfxLens_Draw(s32 split, s32 side) {
    u64 * __ptr32 __uptr p;
    s32 i;
    GfxTexEntry * __ptr32 __uptr ent;
    s32 tw;
    s32 th;
    GfxLens * __ptr32 __uptr f;

    f = gGfxLens.slot;
    for (i = 0; i < 8; i++) {
        if (f[i].life != 0) {
            break;
        }
    }
    if (i == 8) {
        return;
    }
    TexFile_UploadPacked(gGfxLens.tex, 0x2F00, 0x2E00);
    Dma_AddTexFlush();
    ent = gGfxLens.tex->entries;
    Gfx_AddDefaultEnv();
    p = Dma_BeginDirect();
    p = GfxLens_PutCapture(p, split, side);
    p[0] = ((u64)(10) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x54;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x4A;
    p[1] = 0x43;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0;
    p[1] = 0x4B;
    p += 2;
    p[0] = 0x2000C;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x2000C;
    p[1] = 0x48;
    p += 2;
    p[0] = 5;
    p[1] = 0x08;
    p += 2;
    p[0] = 5;
    p[1] = 0x09;
    p += 2;
    tw = Tex_Log2Size(0x100);
    th = Tex_Log2Size(0x100);
    p[0] = ((s64)tw << 26) | ((s64)th << 30) | 0x12A00;
    p[1] = 0x06;
    p += 2;
    p[0] = ent->tex0 | 0x5C00400002F00;
    p[1] = 0x06 + 1;
    p += 2;
    Dma_EndDirect(p);
    GfxLens_DrawAll(gBtlCam->view, split, side);
}


void GfxLens_DrawFull(void) {
    GfxLens_Draw(0, 0);
}



void GfxAlphaKey_BuildClut(u8 *clut) {
    u8 rgb[33] = {
        0x3F, 0x3F, 0xFF,
        0x80, 0x00, 0xFF,
        0xFF, 0xFF, 0x20,
        0xFF, 0x00, 0x00,
        0x00, 0xFF, 0x00,
        0x54, 0xFD, 0xFF,
        0xFF, 0x00, 0xFF,
        0x40, 0x00, 0xFF,
        0xFF, 0xFF, 0x20,
        0xFF, 0xFF, 0x2A,
        0xFF, 0xFF, 0x34,
    };
    s32 i;
    s32 n;

    clut[0] = 0;
    clut[1] = 0;
    clut[2] = 0;
    clut[3] = 0;
    for (i = 0; i < 256; i++) {
        n = ((i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1)) * 4;
        if (i >= 0xF4 && i != 0xFF) {
            clut[n + 0] = rgb[(i - 0xF4) * 3 + 0];
            clut[n + 1] = rgb[(i - 0xF4) * 3 + 1];
            clut[n + 2] = rgb[(i - 0xF4) * 3 + 2];
            clut[n + 3] = 0x30;
        } else {
            clut[n + 0] = 0;
            clut[n + 1] = 0;
            clut[n + 2] = 0;
            clut[n + 3] = 0;
        }
    }
}


void GfxAlphaKey_Init(void) {
    gGfxAlphaKey = Heap_Alloc(sizeof(GfxClutWork), 0x20, 0, 2);
    memset(gGfxAlphaKey, 0, sizeof(GfxClutWork));
    GfxClut_InitPacket(gGfxAlphaKey, 0x3E94);
    GfxAlphaKey_BuildClut(gGfxAlphaKey->clut);
}


void GfxAlphaKey_Term(void) {
    Heap_Free(gGfxAlphaKey);
    gGfxAlphaKey = 0;
}




extern void Port_GsMarker(s32 effect);



void GfxAlphaKey_Draw(void) {

    Port_GsMarker(2);

    Dma_AddData(gGfxAlphaKey->ref, 0x10);
    Dma_AddTexFlush();
    Dma_AddZbuf(0xE0, 1);
    GfxPost_DrawDepthClut(0, 0xE0 * 32, gGfxAlphaKey->cbp, 0x44);
    Dma_AddZbuf(0xE0, 0);
}


void GfxWater_Reset(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gGfxWater[i].speedU = 0xf5c28fp-28f;
        gGfxWater[i].speedV = 0xa3d70ap-28f;
        GfxWater_SetColor(i, 0x5C, 0x5C, 0x80, 0x80);
    }
}


void GfxWater_Init(void) {
    gGfxWater = Heap_Alloc(sizeof(GfxWaterLayer) * 2, 0x20, 0, 2);
    memset(gGfxWater, 0, sizeof(GfxWaterLayer) * 2);
    GfxWater_Reset();
}


void GfxWater_Term(void) {
    if (gGfxWater != 0) {
        Heap_Free(gGfxWater);
        gGfxWater = 0;
    }
}


void GfxWater_LoadStageColor(void) {
    GfxWaterStage * __ptr32 __uptr st = BtlStage_GetList90();

    if (st != 0) {
        if (st->flags & 1) {
            GfxWater_SetColor(0, st->r, st->g, st->b, st->a);
            GfxWater_SetColor(1, st->r, st->g, st->b, st->a);
        }
    }
}

extern int asm_stub_begin_;
# 899 "/src/port/build/gen/src/src/sys/gfxm_b.c"
void GfxWater_DrawView(s32 split, s32 view) {
    s32 gu[6][10];
    s32 gv[6][10];
    s32 srcW;
    s32 w;
    s32 x0;
    s32 x1;
    s32 cols;
    s32 row;
    s32 col;
    s32 cx;
    s32 cy;
    s32 i;
    s32 n;
    s32 step;
    s32 sx;
    u32 rgba;
    u64 * __ptr32 __uptr p;
    f32 fw;
    f32 fx;
    f32 fy;
    f32 fh;
    f32 dx;
    f32 dy;
    f32 d;
    f32 ph;
    s32 h = 0xE0;
    s32 srcH = 0x1C0;

    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    if (!(BtlStage_GetList90()->flags & 1)) {
        return;
    }
    if (!(Battle_GetWork()->flags & 0x100)) {
        gGfxWater[view].phaseU += gGfxWater[view].speedU;
        if (gGfxWater[view].phaseU > 0xc90fdap-22f) {
            gGfxWater[view].phaseU -= 0xc90fdap-21f;
        }
        gGfxWater[view].phaseV += gGfxWater[view].speedV;
        if (gGfxWater[view].phaseV > 0xc90fdap-22f) {
            gGfxWater[view].phaseV -= 0xc90fdap-21f;
        }
    }
    if (split != 0) {
        srcW = 0x100;
        w = 0x100;
        cols = 5;
        if (view == 0) {
            x0 = 0;
            x1 = 0x100;
        } else {
            x0 = 0x100;
            x1 = 0x200;
        }
    } else {
        srcW = 0x200;
        w = 0x200;
        x0 = 0;
        x1 = 0x200;
        cols = 10;
    }
    for (row = 0; row < 6; row++) {
        for (col = 0; col < cols; col++) {
            cx = col * w / (cols - 1);
            cy = h * row / 5;
            gu[row][col] = cx << 4;
            gv[row][col] = cy << 4;
            if (row != 0 && row != 9) {
                fw = w;
                fx = cx;
                fy = cy;
                fh = h;
                dx = fx - fw * 0xccccccp-26f;
                dy = fy - 0xb33332p-18f;
                d = Port_sqrtf(dx * dx + dy * dy);
                ph = d * 0xccccccp-26f;
                gu[row][col] += (s32)(Port_cosf(gGfxWater[view].phaseU + ph) * (dx / d) * 0xc00000p-22f * 0x800000p-19f);
                gv[row][col] += (s32)(Port_cosf(gGfxWater[view].phaseU + ph) * (dy / d) * 0xc00000p-22f * 0x800000p-19f);
                dx = fx - fw * 0xccccccp-24f;
                dy = fy - 0xccccccp-24f * fh;
                d = Port_sqrtf(dx * dx + dy * dy);
                ph = d * 0xccccccp-26f;
                gu[row][col] += (s32)(Port_cosf(gGfxWater[view].phaseV + ph) * (dx / d) * 0xc00000p-22f * 0x800000p-19f);
                gv[row][col] += (s32)(Port_cosf(gGfxWater[view].phaseV + ph) * (dy / d) * 0xc00000p-22f * 0x800000p-19f);
            }
            if (gu[row][col] < 0) {
                gu[row][col] = 0;
            }
            if (gu[row][col] > w << 4) {
                gu[row][col] = w << 4;
            }
            if (gv[row][col] < 0) {
                gv[row][col] = 0;
            }
            if (gv[row][col] > h << 4) {
                gv[row][col] = h << 4;
            }
        }
    }
    Gfx_AddDefaultEnv();
    p = Dma_BeginDirect();
    p[0] = ((u64)(9) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x264020E00 : 0x264020000;
    p[1] = 0x06;
    p += 2;
    p[0] = ((u64)(0x150) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32));
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((s64)(w - 1) << 16) | ((u64)0xDF << 48);
    p[1] = 0x40;
    p += 2;
    p[0] = ((s64)x0 << 4) | ((u64)0x1C0 << 34) | ((s64)x1 << 14) | 0xA;
    p[1] = 0x08;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x116;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    n = (u32)srcW >> 5;
    step = w / n;
    p[0] = ((u64)(n) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5353;
    p += 2;
    for (row = 0; row < n; row++) {
        p[0] = (x0 + row * 32) << 4;
        p[1] = (0x7000 + ((row * step) << 4)) | (0x7200 << 16);
        p += 2;
        p[0] = ((x0 + (row + 1) * 32) << 4) | (0x1C00 << 16);
        p[1] = (s64)(0x7000 + (((row + 1) * step) << 4)) | ((u64)0x8000 << 16);
        p += 2;
    }
    p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x264022A00;
    p[1] = 0x06;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    p[0] = (s64)x0 | ((s64)(x1 - 1) << 16) | ((u64)0x1BF << 48);
    p[1] = 0x40;
    p += 2;
    p[0] = ((s64)w << 14) | ((s64)h << 34) | 0xA;
    p[1] = 0x08;
    p += 2;
    for (row = 0; row < 5; row++) {
        p[0] = ((u64)(1) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
        p[1] = 0x10;
        p += 2;
        p[0] = 0x114;
        rgba = gGfxWater[view].rgba;
        p[1] = (u64)(rgba & 0xFF) | ((u64)((rgba >> 8) & 0xFF) << 8) | ((u64)((rgba >> 16) & 0xFF) << 16) |
               ((u64)((rgba >> 24) & 0xFF) << 24);
        p += 2;
        p[0] = ((u64)(cols) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
        p[1] = 0x5353;
        p += 2;
        for (col = 0; col < cols; col++) {
            sx = ((x0 + col * srcW / (cols - 1)) << 4) + 0x7000;
            p[0] = (s64)gu[row][col] | ((s64)gv[row][col] << 16);
            p[1] = (s64)sx | ((s64)(((srcH * row / 5) << 4) + 0x7200) << 16);
            p += 2;
            p[0] = (s64)gu[row + 1][col] | ((s64)gv[row + 1][col] << 16);
            p[1] = (s64)sx | ((s64)(((srcH * (row + 1) / 5) << 4) + 0x7200) << 16);
            p += 2;
        }
    }
    p[0] = ((u64)(2) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(511) << 16) | ((u64)(0) << 32) | ((u64)(447) << 48));
    p[1] = 0x40;
    p += 2;
    Dma_EndDirect(p);
}

extern int asm_stub_end_;
                                                             ;


void GfxWater_Draw(void) {
    Mtx44 cam;
    f32 level;
    s32 views = 1;
    s32 split = 0;
    s32 i;
    GfxLensView * __ptr32 __uptr v;

    if (gBtlCam == 0) {
        return;
    }
    if (Battle_IsSplitScreen() && !DemoCam_IsActive() && gBtlCam->view->unk280 != 0) {
        split = 1;
        views = 2;
    }
    if (views >= 2) {
        for (i = 0; i < views; i++) {
            GfxLensCam * __ptr32 __uptr c = gBtlCam;

            if (BtlStage_GetWaterLevel(&level)) {
                Mtx_InverseRT(&cam, &c->views[i].mtx40);
                if (level < cam.m[3][1]) {
                    GfxWater_DrawView(split, i);
                }
            }
        }
    } else {
        v = gBtlCamView;
        if (BtlStage_GetWaterLevel(&level)) {
            Mtx_InverseRT(&cam, &v->mtx40);
            if (level < cam.m[3][1]) {
                GfxWater_DrawView(split, 0);
            }
        }
    }
}


void GfxWater_SetColor(s32 view, u8 r, u8 g, u8 b, s32 a) {
    gGfxWater[view].rgba = r | (a << 24) | ((b << 16) | (g << 8));
}


void GfxDepthFog_BuildClut(u8 *clut) {
    s32 i;
    s32 n;

    for (i = 0; i < 256; i++) {
        n = ((i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1)) * 4;
        clut[n + 0] = 0;
        clut[n + 1] = 0;
        clut[n + 2] = 0;
        clut[n + 3] = 255 - i;
    }
}





void GfxPost_ShiftHighWord(s32 fbp, s32 tbp, s32 h) {
    GfxQuad q;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 w = 8;
    s32 tw = 8;
    s32 n;

    p = Dma_BeginDirect();
    p[0] = ((u64)(11) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = (s64)(fbp | 0x02080000) | 0x3FFF00000000;
    p[1] = 0x4C;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(h - 1) << 48) | 0x1FF0000;
    p[1] = 0x40;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x8000000000;
    p[1] = 0x3B;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = (s64)(tbp | 0x2B220000) | 0xE80000000;
    p[1] = 0x06;
    p += 2;
    p[0] = 0x116;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200 + 8) << 32));
    p[1] = 0x18;
    p += 2;
    tag = p;
    n = 512 / w;
    p += 2;
    for (i = 0; i < n; i += 2) {
        s32 u = (i + 1) * tw;

        GfxPostQuad_Set(&q, 0x700, 0x720, i * w, 0, i * w + 8, h, u, 0, tw, h, 0);
        p[0] = (s64)q.u0 | ((s64)q.v0 << 16);
        p[1] = (s64)q.x0 | ((s64)q.y0 << 16);
        p += 2;
        p[0] = (s64)q.u1 | ((s64)q.v1 << 16);
        p[1] = (s64)q.x1 | ((s64)q.y1 << 16);
        p += 2;
    }
    tag[0] = ((u64)(64) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x53;
    p[0] = ((u64)(2) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(511) << 16) | ((u64)(0) << 32) | ((u64)(447) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    p[1] = 0x18;
    p += 2;
    Dma_EndDirect(p);
}


void GfxDepthFog_Init(u16 cbp) {
    memset(&gGfxDepthFog, 0, sizeof(GfxClutWork));
    GfxClut_InitPacket(&gGfxDepthFog, cbp);
    GfxDepthFog_BuildClut(gGfxDepthFog.clut);
}



void GfxDepthFog_Draw(void) {
    Dma_AddData(gGfxDepthFog.ref, 0x10);
    Dma_AddTexFlush();
    Dma_AddZbuf(0xE0, 1);
    GfxPost_ShiftHighWord((gGfx.frame & 1) ? 0x00 : 0x70, 0xE0 * 32, 0x380);
    Dma_AddFrame(0xE0, 8, 0xFFFFFF);
    Dma_AddFillRect(0x700, 0x720, 0x200, 0x1C0, 0);
    GfxPost_DrawDepthClut(1, (gGfx.frame & 1) ? 0x00 * 32 : 0x70 * 32, gGfxDepthFog.cbp, 0x44);
    Dma_AddFrame((gGfx.frame & 1) ? 0x00 : 0x70, 8, 0);
}


void GfxDepthFog_Stub109928(void) {
}


void GfxDepthFog_Stub109930(void) {
}
