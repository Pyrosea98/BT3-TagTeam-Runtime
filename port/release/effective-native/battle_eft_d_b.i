# 1 "/src/port/build/gen/src/src/battle/eft_d_b.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
# 1 "include/battle/eft_d.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_d.h" 2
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
# 6 "include/battle/eft_d.h" 2
# 28 "include/battle/eft_d.h"
typedef struct EftScrPos {
               s32 x;
               s32 y;
               s32 z;
               s32 unkC;
} EftScrPos;



typedef struct EftSurfVtxD {
               Vec4 pos;
               Vec4 st;
               Vec4 col;
} EftSurfVtxD;


typedef struct EftSurfD {
                 u8 unk0[0x10];
                 Vec4 * __ptr32 __uptr clipPlanes;
                 u8 unk14[0x12AC];
                 Vec4 colorA;
                 Vec4 colorB;
                 Vec4 lightDir;
                 f32 param30;
                 s32 animFrames;
} EftSurfD;





typedef struct EftBurstTex {
               s32 ofs0;
               s32 ofs4;
               u8 unk8[8];
               s32 w;
               s32 h;
               u8 unk18[8];
               s32 vramX;
               s32 vramY;
               u8 unk28[8];
               u64 tex0;
               s32 ptr0;
               s32 ptr4;
} EftBurstTex;

struct EftBurstPtcl;
typedef s32 (* __ptr32 __uptr EftBurstUpdateFn)(struct EftBurstPtcl *);
typedef void (* __ptr32 __uptr EftBurstDrawFn)(struct EftBurstPtcl *);
# 88 "include/battle/eft_d.h"
typedef struct EftBurstPtcl {
               Vec4 pos;
               Vec4 vel;
               Vec4 rot;
               Vec4 rotVel;
               s32 life;
               s32 lifeMax;
               EftBurstTex * __ptr32 __uptr tex;
               f32 scale;
               s32 flags;
               EftBurstUpdateFn update;
               EftBurstDrawFn draw;
               u32 color;
               s32 alpha;
               s32 visible;
               f32 size;
               s32 unk6C;
} EftBurstPtcl;



typedef struct EftBurstWork {
                s32 spawnWait;
                s32 frame;
                f32 fadeDist;
                f32 unkC;
                f32 sway;
                u8 unk14[0x21C];
                EftBurstTex * __ptr32 __uptr curTex;
                u8 unk234[0xC];
                EftBurstPtcl ptcl[350];
} EftBurstWork;

typedef struct EftBurstTexPack {
               u8 unk0[0x10];
               EftBurstTex * __ptr32 __uptr tex;
} EftBurstTexPack;


typedef struct EftBurstGroup {
               s32 flags;
               s32 texIdx;
               s16 * __ptr32 __uptr verts;
               s16 * __ptr32 __uptr tris;
               f32 scale;
               s16 triCount;
               s16 unk16;
} EftBurstGroup;

typedef struct EftBurstModel {
               s32 unk0;
               s32 groupCount;
               EftBurstGroup * __ptr32 __uptr groups;
               s32 texCount;
               EftBurstTex * __ptr32 __uptr tex;
               s32 relocated;
} EftBurstModel;


typedef struct EftBurstRes {
               void * __ptr32 __uptr list;
               EftBurstTexPack * __ptr32 __uptr texPack;
               void * __ptr32 __uptr camAnim;
               EftBurstModel * __ptr32 __uptr model;
               s32 startReq;
               s32 endReq;
} EftBurstRes;

extern EftSurfD * __ptr32 __uptr gEftSurf;
extern EftBurstWork * __ptr32 __uptr gEftBurst;
extern f32 gEftBurstStreakAngle;
extern EftBurstRes gEftBurstRes;

void EftSurf_DrawPolyOtClipped(EftSurfVtxD *poly, s32 unused, u64 *tex, Vec4 *fog, s32 zBias);
void EftSurf_SetAnimFrames(f32 v);
void EftSurf_SetParam30(f32 v);
Vec4 *EftSurf_GetParam(void);
void EftSurf_DrawTriOt(EftSurfVtxD *tri, s32 unused, u64 *tex, Vec4 *fog, s32 zBias);
void EftSurf_DrawTriOtEx(EftScrPos *scr0, EftScrPos *scr1, EftScrPos *scr2, Vec4 *col0, Vec4 *col1, Vec4 *col2,
                         Vec4 *st0, Vec4 *st1, Vec4 *st2, s32 unused, s32 z, u64 *tex, Vec4 *fog, s32 count);
void EftSurf_DrawTriDirect(EftScrPos *scr0, EftScrPos *scr1, EftScrPos *scr2, Vec4 *col0, Vec4 *col1, Vec4 *col2,
                           Vec4 *st0, Vec4 *st1, Vec4 *st2, s32 blend, u64 *tex, Vec4 *fog, s32 count);

void EftBurst_DrawQuad(EftBurstPtcl *p);
void EftBurst_DrawQuadRot(EftBurstPtcl *p);
void EftBurst_DrawSprite(EftBurstPtcl *p);
void EftBurst_RelocateModel(EftBurstModel *model);
u64 *EftBurst_PutModelEnv(u64 *pkt);
u64 *EftBurst_PutModelEnvEnd(u64 *pkt);
void EftBurst_ClearAlphaPlane(void);
void EftBurst_DrawModel(EftBurstModel *model, s32 unused);
void EftBurst_SetTexture(EftBurstTex *tex, s32 x, s32 y);
EftBurstPtcl *EftBurst_AllocPtcl(void);
void EftBurst_InitSpark(EftBurstPtcl *p, s32 idx);
void EftBurst_InitStreak(EftBurstPtcl *p);
void EftBurst_InitFlash(EftBurstPtcl *p);
void EftBurst_InitRing(EftBurstPtcl *p);
void EftBurst_InitGlow(EftBurstPtcl *p);
void EftBurst_InitDebris(EftBurstPtcl *p);
s32 EftBurst_UpdateFlash(EftBurstPtcl *p);
s32 EftBurst_UpdateStreak(EftBurstPtcl *p);
s32 EftBurst_UpdateSpark(EftBurstPtcl *p);
s32 EftBurst_UpdateMove(EftBurstPtcl *p);
s32 EftBurst_UpdateRing(EftBurstPtcl *p);
s32 EftBurst_UpdateGlow(EftBurstPtcl *p);
s32 EftBurst_UpdateDebris(EftBurstPtcl *p);
# 3 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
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
# 4 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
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
# 5 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
# 26 "/src/port/build/gen/src/src/battle/eft_d_b.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_sqrtf(f32 x);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Tex_Upload(EftBurstTex *tex, s32 x, s32 y);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_Transpose(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void IVec4_Set(f32 *out, s32 a, s32 b, s32 c, s32 d);
extern void IVec4_ToFloat12(f32 *out, f32 *in);
extern void IVec4_ToFloat(f32 *out, s32 *in);
extern void Vec4_ToInt(s32 *dst, Vec4 *src);
extern void Vec4_Clamp(f32 *out, f32 *in, f32 min, f32 max);
extern s32 Mtx_ProjectPoint(EftScrPos *out, Mtx44 *m, Vec4 *v);
extern void Mtx_ProjectPointStq(s32 *scr, f32 *st, Mtx44 *m, f32 *pos, f32 *nrm);



typedef f32 EftFVec[4] __attribute__((aligned(16)));
typedef s32 EftIVec[4] __attribute__((aligned(16)));


typedef struct EftVec16 {
    f32 v[4];
} __attribute__((aligned(16))) EftVec16;


typedef struct EftView {
                u8 unk0[0x40];
                Mtx44 unk40;
                u8 unk80[0xC0];
                Mtx44 proj;
} EftView;

extern EftView * __ptr32 __uptr gBtlCamView;


void EftBurst_DrawQuad(EftBurstPtcl *p) {
    EftFVec v;
    EftFVec corner[4] = {
        { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x0p0f },
        { 0x800000p-23f, (-0x800000p-23f), 0x0p0f, 0x0p0f },
        { (-0x800000p-23f), 0x800000p-23f, 0x0p0f, 0x0p0f },
        { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
    };
    EftFVec st[4];
    EftIVec scr[4];
    u64 * __ptr32 __uptr pkt;
    s32 vis;
    s32 i;
    f32 scale;
    s32 life;
    s32 lifeMax;
    EftFVec * __ptr32 __uptr pc;
    EftIVec * __ptr32 __uptr ps;

    vis = 0;
    memset(st, 0, sizeof(st));
    st[1][0] = 0x800000p-23f;
    st[2][1] = 0x800000p-23f;
    st[3][0] = 0x800000p-23f;
    st[3][1] = 0x800000p-23f;
    pc = corner;
    scale = p->scale;
    ps = scr;
    life = p->life;
    lifeMax = p->lifeMax;
    for (i = 0; i < 4; i++) {
        Vec4_Scale((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )pc[i], scale);
        Vec4_Add((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )v, &p->pos);
        v[3] = 0x800000p-23f;
        Mtx_ProjectPoint((EftScrPos * __ptr32 __uptr )ps[i], &gBtlCamView->proj, (Vec4 * __ptr32 __uptr )v);
        vis += scr[i][2] > 0;
    }
    if (vis != 0) {
        EftBurst_SetTexture(p->tex, 0x2D00, 0x2A00);
        pkt = Dma_BeginDirect();
        pkt[0] = 0x1000000000008004;
        pkt[1] = 0xE;
        pkt += 2;
        pkt[0] = 0x1310000E0;
        pkt[1] = 0x4E;
        pkt += 2;
        pkt[0] = 0x48;
        pkt[1] = 0x42;
        pkt += 2;
        pkt[0] = p->tex->tex0 | 0x5400400002D00;
        pkt[1] = 6;
        pkt += 2;
        pkt[0] = 0x73003;
        pkt[1] = 0x47;
        pkt += 2;
        pkt[0] = 0x2400000000008001;
        pkt[1] = 0x10;
        pkt += 2;
        pkt[0] = 0x54;
        if (lifeMax < life * 2) {
            pkt[1] = ((s64)((lifeMax - life) * 16 / lifeMax) << 24) | 0x3F80000000808080;
        } else {
            pkt[1] = ((s64)(life * 16 / lifeMax) << 24) | 0x3F80000000808080;
        }
        pkt += 2;
        pkt[0] = 0x8400000000008001;
        pkt[1] = 0x52525252;
        pkt += 2;
        for (i = 0; i < 4; i++) {
            pkt[0] = (u64)((u32 * __ptr32 __uptr )st[i])[0] | ((u64)((u32 * __ptr32 __uptr )st[i])[1] << 32);
            pkt[1] = (s64)ps[i][0] | ((s64)ps[i][1] << 16) | ((s64)ps[i][2] << 32);
            pkt += 2;
        }
        Dma_EndDirect(pkt);
    }
}




void EftBurst_DrawQuadRot(EftBurstPtcl *p) {
    EftFVec v;
    EftFVec corner[4] = {
        { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x0p0f },
        { 0x800000p-23f, (-0x800000p-23f), 0x0p0f, 0x0p0f },
        { (-0x800000p-23f), 0x800000p-23f, 0x0p0f, 0x0p0f },
        { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
    };
    EftFVec st[4] = {
        { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
        { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
        { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f },
        { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f },
    };
    EftIVec scr[4];
    Mtx44 m;
    Mtx44 m2;
    u64 * __ptr32 __uptr pkt;
    s32 i;
    s32 flags;
    f32 scale;
    s32 life;
    s32 vis;
    s32 lifeMax;
    s32 alpha;
    s32 scaleY;
    s32 rotate;
    s32 scaleX;
    EftIVec * __ptr32 __uptr ps;

    vis = 0;
    ps = scr;
    flags = p->flags;
    scaleX = flags & 0x10;
    scaleY = flags & 0x20;
    rotate = flags & 0x80;
    scale = p->scale;
    life = p->life;
    lifeMax = p->lifeMax;
    alpha = p->alpha;
    for (i = 0; i < 4; i++) {
        Vec4_Copy((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )corner[i]);
        if (scaleX) {
            v[0] *= scale;
        }
        if (scaleY) {
            v[1] *= scale;
        }
        if (rotate) {
            Mtx_StoreIdentity(&m);
            Mtx_RotateY(&m, &m, p->rot.y);
            Mtx_StoreIdentity(&m2);
            Mtx_RotateZ(&m2, &m2, p->rot.z);
            Mtx_Mul(&m, &m2, &m);
            Mtx_StoreIdentity(&m2);
            Mtx_RotateY(&m2, &m2, p->rot.x);
            Mtx_Mul(&m, &m, &m2);
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )v, &m, (Vec4 * __ptr32 __uptr )v);
        }
        Vec4_Add((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )v, &p->pos);
        v[3] = 0x800000p-23f;
        Mtx_ProjectPoint((EftScrPos * __ptr32 __uptr )ps[i], &gBtlCamView->proj, (Vec4 * __ptr32 __uptr )v);
        vis += scr[i][2] > 0;
    }
    if (vis != 0) {
        EftBurst_SetTexture(p->tex, 0x2D00, 0x2A00);
        pkt = Dma_BeginDirect();
        pkt[0] = 0x1000000000008004;
        pkt[1] = 0xE;
        pkt += 2;
        pkt[0] = 0x1310000E0;
        pkt[1] = 0x4E;
        pkt += 2;
        if (p->flags & 0x08) {
            pkt[0] = 0x44;
            pkt[1] = 0x42;
            pkt += 2;
        } else {
            pkt[0] = 0x48;
            pkt[1] = 0x42;
            pkt += 2;
        }
        pkt[0] = p->tex->tex0 | 0x5400400002D00;
        pkt[1] = 6;
        pkt += 2;
        pkt[0] = 0x73003;
        pkt[1] = 0x47;
        pkt += 2;
        pkt[0] = 0x2400000000008001;
        pkt[1] = 0x10;
        pkt += 2;
        pkt[0] = 0x54;
        if (flags & 0x40) {
            pkt[1] = (u64)p->color | ((s64)(alpha * life / lifeMax) << 24) | 0x3F80000000000000;
        } else {
            pkt[1] = ((s64)(alpha * life / lifeMax) << 24) | 0x3F80000000805050;
        }
        pkt += 2;
        pkt[0] = 0x2400000000008004;
        pkt[1] = 0x52;
        pkt += 2;
        for (i = 0; i < 4; i++) {
            pkt[0] = (u64)((u32 * __ptr32 __uptr )st[i])[0] | ((u64)((u32 * __ptr32 __uptr )st[i])[1] << 32);
            pkt[1] = (s64)scr[i][0] | ((s64)scr[i][1] << 16) | ((s64)scr[i][2] << 32);
            pkt += 2;
        }
        Dma_EndDirect(pkt);
    }
}


void EftBurst_DrawSprite(EftBurstPtcl *p) {
    EftFVec v;
    EftFVec corner[2] = {
        { (-0x800000p-23f), (-0x800000p-23f), 0x0p0f, 0x0p0f },
        { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
    };
    EftFVec st[2] = {
        { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f },
        { 0x800000p-23f, 0x800000p-23f, 0x0p0f, 0x0p0f },
    };
    EftIVec scr[2];
    Mtx44 m;
    u64 * __ptr32 __uptr pkt;
    s32 i;
    s32 vis;
    f32 scale;
    s32 life;
    s32 alpha;
    s32 lifeMax;
    s32 flags;

    vis = 0;
    scale = p->scale;
    life = p->life;
    lifeMax = p->lifeMax;
    alpha = p->alpha;
    flags = p->flags;
    Mtx_Transpose(&m, &gBtlCamView->unk40);
    for (i = 0; i < 2; i++) {
        Mtx_MulVec4((Vec4 * __ptr32 __uptr )v, &m, (Vec4 * __ptr32 __uptr )corner[i]);
        Vec4_Scale((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )v, scale);
        Vec4_Add((Vec4 * __ptr32 __uptr )v, (Vec4 * __ptr32 __uptr )v, &p->pos);
        v[3] = 0x800000p-23f;
        Mtx_ProjectPoint((EftScrPos * __ptr32 __uptr )scr[i], &gBtlCamView->proj, (Vec4 * __ptr32 __uptr )v);
        vis += scr[i][2] > 0;
    }
    if (vis != 0) {
        EftBurst_SetTexture(p->tex, 0x2D00, 0x2A00);
        pkt = Dma_BeginDirect();
        pkt[0] = 0x1000000000008004;
        pkt[1] = 0xE;
        pkt += 2;
        pkt[0] = 0x1310000E0;
        pkt[1] = 0x4E;
        pkt += 2;
        if (flags & 0x08) {
            pkt[0] = 0x44;
            pkt[1] = 0x42;
            pkt += 2;
        } else if (flags & 0x100) {
            pkt[0] = 0x42;
            pkt[1] = 0x42;
            pkt += 2;
        } else {
            pkt[0] = 0x48;
            pkt[1] = 0x42;
            pkt += 2;
        }
        pkt[0] = p->tex->tex0 | 0x5400400002D00;
        pkt[1] = 6;
        pkt += 2;
        pkt[0] = 0x33003;
        pkt[1] = 0x47;
        pkt += 2;
        pkt[0] = 0x6400000000008001;
        pkt[1] = 0x52525210;
        pkt += 2;
        pkt[0] = 0x56;
        if (flags & 0x40) {
            pkt[1] = (u64)p->color | ((s64)alpha << 24) | 0x3F80000000000000;
        } else {
            pkt[1] = ((s64)(life * 80 / lifeMax) << 24) | 0x3F80000000505050;
        }
        pkt += 2;
        pkt[0] = (u64)((u32 * __ptr32 __uptr )st[0])[0] | ((u64)((u32 * __ptr32 __uptr )st[0])[1] << 32);
        pkt[1] = (s64)scr[0][0] | ((s64)scr[0][1] << 16) | ((s64)scr[0][2] << 32);
        pkt += 2;
        pkt[0] = (u64)((u32 * __ptr32 __uptr )st[1])[0] | ((u64)((u32 * __ptr32 __uptr )st[1])[1] << 32);
        pkt[1] = (s64)scr[1][0] | ((s64)scr[1][1] << 16) | ((s64)scr[1][2] << 32);
        pkt += 2;
        Dma_EndDirect(pkt);
    }
}


void EftBurst_RelocateModel(EftBurstModel *model) {
    EftBurstGroup * __ptr32 __uptr grp;
    EftBurstTex * __ptr32 __uptr tex;
    s32 i;
    s32 n = model->groupCount;

    if (model->relocated != 1) {
        model->relocated = 1;
        model->groups = (EftBurstGroup * __ptr32 __uptr )((u8 * __ptr32 __uptr )model->groups + (s32)model);
        grp = model->groups;
        if (n > 0) {
            i = n;
            do {
                grp->verts = (s16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )grp->verts + (s32)model);
                grp->tris = (s16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )grp->tris + (s32)model);
                grp++;
            } while (--i != 0);
        }
        model->tex = (EftBurstTex * __ptr32 __uptr )((u8 * __ptr32 __uptr )model->tex + (s32)model);
        tex = model->tex;
        for (i = 0; i < model->texCount; i++) {
            tex->ptr0 = tex->ofs0 + (s32)model;
            tex->ptr4 = tex->ofs4 + (s32)model;
            tex++;
        }
    }
}


u64 *EftBurst_PutModelEnv(u64 *p) {
    p[0] = 0x1000000000008006;
    p[1] = 0xE;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x5000D;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x310000E0;
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0xFF00000000080070 : 0xFF00000000080000;
    p[1] = 0x4C;
    p += 2;
    p[0] = 0x1000000000008006;
    p[1] = 0xE;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x15;
    p += 2;
    p[0] = 0x5000D;
    p[1] = 0x48;
    p += 2;
    p[0] = 0x310000E0;
    p[1] = 0x4F;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x43;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4D;
    p += 2;
    return p;
}


u64 *EftBurst_PutModelEnvEnd(u64 *p) {
    p[0] = 0x1000000000008005;
    p[1] = 0xE;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x310000E0;
    p[1] = 0x4E;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0x80070 : 0x80000;
    p[1] = 0x4C;
    p += 2;
    return p;
}


void EftBurst_ClearAlphaPlane(void) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();

    p[0] = 0x1000000000008009;
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x43;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x15;
    p += 2;
    p[0] = 0;
    p[1] = 0x4B;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x48;
    p += 2;
    p[0] = 5;
    p[1] = 9;
    p += 2;
    p[0] = 0x1310000E0;
    p[1] = 0x4F;
    p += 2;
    p[0] = !(gGfx.frame & 1) ? 0xFFFFFF00080070 : 0xFFFFFF00080000;
    p[1] = 0x4D;
    p += 2;
    p[0] = 0x720000007000;
    p[1] = 0x19;
    p += 2;
    p[0] = 0x1BF000001FF0000;
    p[1] = 0x41;
    p += 2;
    p[0] = 0x4400000000008001;
    p[1] = 0x5510;
    p += 2;
    p[0] = 0x206;
    p[1] = 0x3F80000000000000;
    p += 2;
    p[0] = 0x72007000;
    p[1] = 0x8E009000;
    p += 2;
    Dma_EndDirect(p);
}
# 530 "/src/port/build/gen/src/src/battle/eft_d_b.c"
typedef struct EftBurstTri {
               s16 vtx[3];
               s16 nrm[3][2];
               u16 col[3][2];
} EftBurstTri;


static inline s32 EftBurst_IsVisible(s32 *pos) {
    s32 * __ptr32 __uptr p = pos;

    if (p[2] <= 0) {
        return 0;
    }
    if (p[0] > 0x97FF) {
        return 0;
    }
    if (p[0] < 0x6801) {
        return 0;
    }
    if (p[1] > 0x94FF) {
        return 0;
    }
    if (p[1] < 0x6B01) {
        return 0;
    }
    return 1;
}





void EftBurst_DrawModel(EftBurstModel *model, s32 unused) {
    EftFVec origin;
    EftFVec d;
    EftFVec ang;
    EftFVec pos;
    EftIVec scr[3];
    EftFVec nrm[3];
    EftFVec st[3];
    EftFVec st2[3];
    u64 rgbaq[3][2];
    EftIVec rgba;
    EftBurstGroup * __ptr32 __uptr grp;
    EftBurstTex * __ptr32 __uptr texs;
    EftBurstTex * __ptr32 __uptr envTex;
    s32 i;
    s16 * __ptr32 __uptr verts;
    EftBurstTri * __ptr32 __uptr tri;
    EftBurstTex * __ptr32 __uptr tex;
    s32 t;
    s32 vis;
    s32 env;
    u64 * __ptr32 __uptr pkt;
    s32 flags;
    s32 k;
    s32 n;
    s32 x;
    s32 y;
    f32 fade;
    f32 dist;
    f32 scale;

    grp = model->groups;
    envTex = &gEftBurstRes.texPack->tex[6];
    texs = model->tex;
    memset(origin, 0, sizeof(origin));
    origin[2] = (-0xc80000p-18f);
    n = model->groupCount;
    fade = (f32)gEftBurst->frame * 0x888888p-29f;
    dist = gEftBurst->fadeDist;
    if (fade > 0x800000p-23f) {
        fade = 0x800000p-23f;
    }
    EftBurst_SetTexture(0, 0, 0);
    EftBurst_ClearAlphaPlane();
    Dma_EndDirect(EftBurst_PutModelEnv(Dma_BeginDirect()));
    for (i = 0; i < n; i++, grp++) {
        verts = grp->verts;
        tri = (EftBurstTri * __ptr32 __uptr )grp->tris;
        tex = &texs[grp->texIdx];
        flags = grp->flags;
        scale = grp->scale;
        x = 0x2D00;
        y = 0x2A00;
        EftBurst_SetTexture(tex, 0x2D00, 0x2A00);
        tex->vramX = x;
        tex->vramY = y;
        x += tex->w;
        y += tex->h;
        EftBurst_SetTexture(envTex, x, y);
        envTex->vramX = x;
        envTex->vramY = y;
        pkt = Dma_BeginDirect();
        pkt[0] = 0x1000000000008004;
        pkt[1] = 0xE;
        pkt += 2;
        pkt[0] = 0;
        pkt[1] = 8;
        pkt += 2;
        pkt[0] = 0;
        pkt[1] = 9;
        pkt += 2;
        pkt[0] = 0x44;
        pkt[1] = 0x42;
        pkt += 2;
        pkt[0] = 0x44;
        pkt[1] = 0x43;
        pkt += 2;
        for (t = 0; t < grp->triCount; t++, tri++) {
            vis = 0;
            env = flags & 0x800;
            for (k = 0; k < 3; k++) {
                s16 * __ptr32 __uptr v = &verts[tri->vtx[k] * 3];

                IVec4_Set(ang, v[0], v[1], v[2], 0);
                IVec4_ToFloat12(pos, ang);
                IVec4_Set(ang, tri->nrm[k][0], tri->nrm[k][1], 0, 0);
                IVec4_ToFloat12(nrm[k], ang);
                Vec4_Scale((Vec4 * __ptr32 __uptr )pos, (Vec4 * __ptr32 __uptr )pos, scale);
                Vec4_Sub((Vec4 * __ptr32 __uptr )d, (Vec4 * __ptr32 __uptr )origin, (Vec4 * __ptr32 __uptr )pos);
                pos[3] = 0x800000p-23f;
                Mtx_ProjectPointStq(scr[k], st[k], &gBtlCamView->proj, pos, nrm[k]);
                rgba[0] = tri->col[k][0] & 0xFF;
                rgba[1] = (tri->col[k][0] >> 8) & 0xFF;
                rgba[2] = tri->col[k][1] & 0xFF;
                rgba[3] = (tri->col[k][1] >> 8) & 0xFF;
                rgbaq[k][0] = (u64)rgba[0] | ((u64)rgba[1] << 8) | ((u64)rgba[2] << 16) | ((u64)rgba[3] << 24) |
                              ((u64)((u32 * __ptr32 __uptr )st[k])[2] << 32);
                if (env) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )st2[k], (Vec4 * __ptr32 __uptr )st[k]);
                    st2[k][0] *= 0x800000p-20f;
                    st2[k][1] *= 0x800000p-20f;
                    if (gEftBurst->frame >= 11) {
                        EftFVec light = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
                        EftFVec lightDir = { 0x800000p-23f, (-0xccccccp-26f), (-0xccccccp-24f), 0x0p0f };
                        EftFVec ambient = { 0xfe0000p-17f, 0xfe0000p-17f, 0xfe0000p-17f, 0x0p0f };
                        EftFVec colF;
                        f32 len;
                        f32 lit;

                        len = Port_sqrtf(Vec3_Dot((Vec4 * __ptr32 __uptr )d, (Vec4 * __ptr32 __uptr )d));
                        lit = 0xff0000p-16f - len / dist * 0xff0000p-16f;
                        if (lit > 0xff0000p-16f) {
                            lit = 0xff0000p-16f;
                        }
                        IVec4_ToFloat(colF, rgba);
                        Vec4_Scale((Vec4 * __ptr32 __uptr )light, (Vec4 * __ptr32 __uptr )light, fade * 0x999999p-24f * lit);
                        Vec4_Add((Vec4 * __ptr32 __uptr )ambient, (Vec4 * __ptr32 __uptr )light, (Vec4 * __ptr32 __uptr )ambient);
                        Vec4_Clamp(ambient, ambient, 0x0p0f, 0xff0000p-16f);
                        Vec4_ToInt(rgba, (Vec4 * __ptr32 __uptr )ambient);
                        rgbaq[k][1] = (u64)rgba[0] | ((u64)rgba[1] << 8) | ((u64)rgba[2] << 16) |
                                      ((u64)rgba[3] << 24) | ((u64)((u32 * __ptr32 __uptr )st[k])[2] << 32);
                        if (len < dist) {
                            Vec4_Scale((Vec4 * __ptr32 __uptr )lightDir, (Vec4 * __ptr32 __uptr )lightDir, lit);
                            Vec4_Add((Vec4 * __ptr32 __uptr )ambient, (Vec4 * __ptr32 __uptr )lightDir, (Vec4 * __ptr32 __uptr )colF);
                            Vec4_Clamp(ambient, ambient, 0x0p0f, 0xff0000p-16f);
                            Vec4_ToInt(rgba, (Vec4 * __ptr32 __uptr )ambient);
                            rgbaq[k][0] = (u64)rgba[0] | ((u64)rgba[1] << 8) | ((u64)rgba[2] << 16) |
                                          ((u64)rgba[3] << 24) | ((u64)((u32 * __ptr32 __uptr )st[k])[2] << 32);
                        }
                    } else {
                        rgbaq[k][1] = (u64)((u32 * __ptr32 __uptr )st[k])[2] << 32;
                    }
                }
                vis += EftBurst_IsVisible(scr[k]);
            }
            if (vis != 0) {
                pkt[0] = 0x1000000000008002;
                pkt[1] = 0xE;
                pkt += 2;
                pkt[0] = tex->tex0 | 0x5400400002D00;
                pkt[1] = 6;
                pkt += 2;
                pkt[0] = 0x5B;
                pkt[1] = 0;
                pkt += 2;
                pkt[0] = 0x3400000000008003;
                pkt[1] = 0x521;
                pkt += 2;
                pkt[0] = rgbaq[0][0];
                pkt[1] = (u64)((u32 * __ptr32 __uptr )st[0])[0] | ((u64)((u32 * __ptr32 __uptr )st[0])[1] << 32);
                pkt += 2;
                pkt[0] = (s64)scr[0][0] | ((s64)scr[0][1] << 16) | ((s64)scr[0][2] << 32);
                pkt[1] = rgbaq[1][0];
                pkt += 2;
                pkt[0] = (u64)((u32 * __ptr32 __uptr )st[1])[0] | ((u64)((u32 * __ptr32 __uptr )st[1])[1] << 32);
                pkt[1] = (s64)scr[1][0] | ((s64)scr[1][1] << 16) | ((s64)scr[1][2] << 32);
                pkt += 2;
                pkt[0] = rgbaq[2][0];
                pkt[1] = (u64)((u32 * __ptr32 __uptr )st[2])[0] | ((u64)((u32 * __ptr32 __uptr )st[2])[1] << 32);
                pkt += 2;
                pkt[0] = (s64)scr[2][0] | ((s64)scr[2][1] << 16) | ((s64)scr[2][2] << 32);
                pkt[1] = 0;
                pkt += 2;
                if (env) {
                    pkt[0] = 0x1000000000008002;
                    pkt[1] = 0xE;
                    pkt += 2;
                    pkt[0] = envTex->tex0 | (((u64)(u32)envTex->vramY << 37) | (u64)(u32)envTex->vramX | 0x400000000);
                    pkt[1] = 7;
                    pkt += 2;
                    pkt[0] = 0x25B;
                    pkt[1] = 0;
                    pkt += 2;
                    pkt[0] = 0x3400000000008003;
                    pkt[1] = 0x521;
                    pkt += 2;
                    pkt[0] = rgbaq[0][1];
                    pkt[1] = (u64)((u32 * __ptr32 __uptr )st2[0])[0] | ((u64)((u32 * __ptr32 __uptr )st2[0])[1] << 32);
                    pkt += 2;
                    pkt[0] = (s64)scr[0][0] | ((s64)scr[0][1] << 16) | ((s64)scr[0][2] << 32);
                    pkt[1] = rgbaq[1][1];
                    pkt += 2;
                    pkt[0] = (u64)((u32 * __ptr32 __uptr )st2[1])[0] | ((u64)((u32 * __ptr32 __uptr )st2[1])[1] << 32);
                    pkt[1] = (s64)scr[1][0] | ((s64)scr[1][1] << 16) | ((s64)scr[1][2] << 32);
                    pkt += 2;
                    pkt[0] = rgbaq[2][1];
                    pkt[1] = (u64)((u32 * __ptr32 __uptr )st2[2])[0] | ((u64)((u32 * __ptr32 __uptr )st2[2])[1] << 32);
                    pkt += 2;
                    pkt[0] = (s64)scr[2][0] | ((s64)scr[2][1] << 16) | ((s64)scr[2][2] << 32);
                    pkt[1] = 0;
                    pkt += 2;
                }
            }
        }
        Dma_EndDirect(pkt);
    }
    Dma_EndDirect(EftBurst_PutModelEnvEnd(Dma_BeginDirect()));
}

                                                             ;
                                                             ;
                                 ;
                                 ;
                                                                  ;


void EftBurst_SetTexture(EftBurstTex *tex, s32 x, s32 y) {
    EftBurstWork * __ptr32 __uptr w = gEftBurst;

    if (w->curTex != tex) {
        w->curTex = tex;
        if (tex != 0) {
            Tex_Upload(tex, x, y);
        }
    }
}


EftBurstPtcl *EftBurst_AllocPtcl(void) {
    EftBurstPtcl * __ptr32 __uptr p = gEftBurst->ptcl;
    s32 i;

    i = 350;
    do {
        if (p->life == 0) {
            return p;
        }
        p++;
    } while (--i != 0);
    return 0;
}


void EftBurst_InitSpark(EftBurstPtcl *p, s32 idx) {
    f32 fi = idx;

    Vec4_Set(&p->pos, 0x0p0f, 0x0p0f, (-0xa00000p-18f) - fi, 0x0p0f);
    p->vel.x = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0xccccccp-27f * 0x800000p-30f;
    p->vel.y = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0xccccccp-27f * 0x800000p-30f;
    p->vel.z = -(f32)(Port_Rand() & 0x7F) * 0x800000p-30f - 0x800000p-23f;
    p->vel.w = 0x0p0f;
    Vec3_Normalize(&p->vel, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0x800000p-23f);
    p->vel.z -= 0x800000p-23f;
    p->tex = &gEftBurstRes.texPack->tex[5];
    p->scale = 0x880000p-19f - fi * 0xccccccp-25f + gEftBurst->sway;
    p->flags = 0x40 | 0x02;
    p->life = p->lifeMax = 0x19 - idx;
    p->color = 0x808080;
    p->alpha = 0x10;
    if (p->life <= 0) {
        p->life = 1;
    }
    p->update = EftBurst_UpdateSpark;
    p->draw = EftBurst_DrawSprite;
}


void EftBurst_InitStreak(EftBurstPtcl *p) {
    f32 t;
    f32 ang;
    f32 r;

    EftBurst_InitDebris(p);
    p->flags = 0xF2;
    p->tex = &gEftBurstRes.texPack->tex[3];
    p->lifeMax = p->life = (Port_Rand() & 0xF) + 7;
    p->scale = (f32)(Port_Rand() & 0x1F) * 0x800000p-28f * 0xc00000p-23f + 0xa00000p-22f;
    Vec4_Set(&p->rotVel, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    Vec4_Set(&p->rot, 0x0p0f, 0xc8f5c2p-23f, 0x0p0f, 0x0p0f);
    t = (f32)gEftBurst->frame * 0xda740dp-33f;
    ang = gEftBurstStreakAngle * 0xc8f5c2p-22f / 0xb40000p-16f;
    if (t > 0x800000p-23f) {
        t = 0x800000p-23f;
    }
    r = (f32)(Port_Rand() & 0x1F) * 0x800000p-28f * (t + 0x800000p-22f) + 0xa00000p-20f;
    {
        EftVec16 v = { { Port_cosf(ang) * r, Port_sinf(ang) * r, (-0xc80000p-18f), 0x0p0f } };

        Vec4_Copy(&p->pos, (Vec4 * __ptr32 __uptr )&v);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&v, (Vec4 * __ptr32 __uptr )&v, 0xa3d70ap-28f);
    v.v[2] = (f32)(Port_Rand() & 0x1F) / 0xf00000p-20f * (-0x999999p-24f) + t * 0xccccccp-26f;
        Vec4_Copy(&p->vel, (Vec4 * __ptr32 __uptr )&v);
    }
    Vec4_Set(&p->rot, (-0xb2a18fp-27f), 0xc8f5c2p-23f, gEftBurstStreakAngle * 0xc8f5c2p-22f / 0xb40000p-16f, 0x0p0f);
    if (Port_Rand() & 1) {
        p->color = 0x30;
        p->alpha = 0x50;
        p->flags |= 0x08;
    } else {
        p->color = 0x40;
        p->alpha = 0x50;
    }
    gEftBurstStreakAngle += (f32)(Port_Rand() & 0x3F);
    if (gEftBurstStreakAngle > 0xb40000p-16f) {
        gEftBurstStreakAngle -= 0xb40000p-15f;
    }
    p->update = EftBurst_UpdateStreak;
    p->draw = EftBurst_DrawQuadRot;
}


void EftBurst_InitFlash(EftBurstPtcl *p) {
    p->flags = 0x7A;
    p->tex = &gEftBurstRes.texPack->tex[0];
    p->life = 10;
    p->lifeMax = 10;
    p->scale = 0xa00000p-20f;
    Vec4_Set(&p->pos, 0x0p0f, 0x0p0f, (-0xdc0000p-18f), 0x0p0f);
    Vec4_Set(&p->vel, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    p->alpha = 0x80;
    p->color = 0x808080;
    p->update = EftBurst_UpdateFlash;
    p->draw = EftBurst_DrawQuadRot;
}


void EftBurst_InitRing(EftBurstPtcl *p) {
    p->flags = 0x4A;
    p->tex = &gEftBurstRes.texPack->tex[1];
    p->life = 8;
    p->lifeMax = 8;
    p->scale = 0xccccccp-27f;
    p->color = 0x708080;
    p->alpha = 0x40;
    p->size = 0x8c0000p-17f;
    Vec4_Set(&p->pos, (-0xa00000p-21f), 0x0p0f, (-0xcc0000p-18f), 0x0p0f);
    Vec4_Set(&p->vel, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    p->update = EftBurst_UpdateRing;
    p->draw = EftBurst_DrawQuadRot;
}


void EftBurst_InitGlow(EftBurstPtcl *p) {
    Vec4_Set(&p->pos, 0x0p0f, 0x0p0f, (-0xcc0000p-18f), 0x0p0f);
    Vec4_Set(&p->vel, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    p->tex = &gEftBurstRes.texPack->tex[4];
    p->scale = 0xa00000p-18f;
    p->flags = 0x01 | 0x02;
    p->life = (Port_Rand() & 0xF) + 0x2F;
    p->lifeMax = p->life;
    p->scale = 0xa00000p-20f;
    p->draw = EftBurst_DrawQuad;
    p->update = EftBurst_UpdateGlow;
}


void EftBurst_InitDebris(EftBurstPtcl *p) {
    Vec4 c;

    p->flags = 0x4B;
    p->scale = (f32)(Port_Rand() & 0x7F) * 0x800000p-22f * 0x800000p-30f + 0x800000p-21f;
    p->pos.x = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-20f * 0x800000p-30f;
    p->pos.y = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-20f * 0x800000p-30f;
    p->pos.z = -(f32)(Port_Rand() & 0x7F) * 0x800000p-22f * 0x800000p-30f - 0xcc0000p-18f;
    p->pos.w = 0x0p0f;
    p->vel.x = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0xccccccp-27f * 0x800000p-30f;
    p->vel.y = (f32)((Port_Rand() & 0xFF) - 0x7F) * 0xccccccp-27f * 0x800000p-30f;
    p->vel.z = -(f32)(Port_Rand() & 0x7F) * 0xccccccp-26f * 0x800000p-30f;
    p->vel.w = 0x0p0f;
    memset(&c, 0, sizeof(c));
    c.z = 0xb40000p-18f;
    Vec4_Sub(&c, &c, &p->pos);
    c.z = 0x0p0f;
    Vec3_Normalize(&c, &c);
    Vec4_Scale(&c, &c, (-0xccccccp-27f));
    Vec4_Add(&p->vel, &p->vel, &c);
    p->life = p->lifeMax = (Port_Rand() & 3) + 0x1F;
    p->tex = &gEftBurstRes.texPack->tex[3];
    p->update = EftBurst_UpdateDebris;
    p->draw = EftBurst_DrawSprite;
    p->color = 0x606060;
    p->alpha = 0;
}


s32 EftBurst_UpdateFlash(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xf7bdefp-24f);
    p->scale = (p->scale + 0xccccccp-27f) * 0x999999p-23f;
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateStreak(EftBurstPtcl *p) {
    Vec4 center;
    Vec4 d;
    s32 i;
    Vec4 * __ptr32 __uptr pos = &p->pos;
    Vec4 * __ptr32 __uptr vel = &p->vel;
    Vec4 * __ptr32 __uptr rot = &p->rot;
    Vec4 * __ptr32 __uptr rotVel = &p->rotVel;

    memset(&center, 0, sizeof(center));
    Vec4_Add(pos, pos, vel);
    Vec4_Scale(vel, vel, 0xf7bdefp-24f);
    Vec4_Sub(&d, &center, pos);
    Vec3_Normalize(&d, &d);
    Vec4_Scale(&d, &d, 0x85cd7bp-27f);
    Vec4_Add(&p->vel, &p->vel, &d);
    p->vel.w = 0x0p0f;
    Vec4_Add(rot, rot, rotVel);
    rotVel->x += (-0x8ee7a6p-30f);
    for (i = 0; i < 3; i++) {
        if ((&rot->x)[i] > 0xc8f5c2p-22f) {
            (&rot->x)[i] = (-0xc8f5c2p-22f);
        }
        if ((&rot->x)[i] < (-0xc8f5c2p-22f)) {
            (&rot->x)[i] = 0xc8f5c2p-22f;
        }
    }
    if (p->flags & 0x02) {
        if (p->life != 0) {
            if (--p->life == 0) {
                EftBurst_InitStreak(p);
            }
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateSpark(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xfae147p-24f);
    p->scale -= 0x999999p-25f;
    if (p->life < 10) {
        p->alpha = p->life;
    }
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateMove(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xf7bdefp-24f);
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateRing(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xf7bdefp-24f);
    p->scale = (f32)(p->lifeMax - p->life) / (f32)p->lifeMax;
    if (p->scale > 0x800000p-24f) {
        p->scale = 0x800000p-23f - p->scale;
    }
    p->scale = p->scale * p->size + 0xa00000p-20f;
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateGlow(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xf7bdefp-24f);
    p->scale += 0xb33333p-25f;
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}


s32 EftBurst_UpdateDebris(EftBurstPtcl *p) {
    Vec4_Add(&p->pos, &p->pos, &p->vel);
    Vec4_Scale(&p->vel, &p->vel, 0xfae147p-24f);
    p->alpha = p->life * 48 / p->lifeMax;
    if (p->alpha >= 25) {
        p->alpha = 48 - p->alpha;
    }
    if (p->flags & 0x02) {
        if (p->life != 0) {
            p->life--;
        } else {
            return 0;
        }
    }
    return 1;
}
# 1085 "/src/port/build/gen/src/src/battle/eft_d_b.c"
# 1 "include/battle/eft_e.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_e.h" 2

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






extern EftTransRes gEftBurstRes_eDecl;
extern EftTransWork * __ptr32 __uptr gEftBurst_eDecl;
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
# 1086 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2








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
# 1095 "/src/port/build/gen/src/src/battle/eft_d_b.c" 2
# 1111 "/src/port/build/gen/src/src/battle/eft_d_b.c"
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


typedef struct EftViewE {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftViewE;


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
extern void EftWaterSplash_UpdateList(EftWaterSplash * __ptr32 __uptr *head, EftWaterSplash * __ptr32 __uptr *tail);
extern void EftWaterSplash_DrawList(void *head);
extern void EftWaterTrail_Spawn(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, s32 objId, EftWaterBlast *rec);
extern void EftWaterTrail_UpdateList(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail);
extern void EftWaterTrail_DrawList(void *head);
extern void EftWaterDrop_UpdateList(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail);
extern void EftWaterDrop_DrawList(void *head, EftEVec origin);
extern void EftWaterRing_UpdateList(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail);
extern void EftWaterRing_DrawList(void *head);
extern void EftWaterSpray_UpdateList(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail);
extern void EftWaterSpray_DrawList(void *head, EftEVec origin);
extern void EftWaterMist_UpdateList(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail);
extern void EftWaterMist_DrawList(void *head);


extern void EftWaterDrop_Spawn(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 yaw, f32 pitch, f32 speed, f32 rot, f32 rotVel,
                          f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity, f32 life, f32 delay, u8 r, u8 g, u8 b,
                          u8 tex, u8 layer, s32 flags);

extern void EftWaterRing_Spawn(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 rot, f32 size, f32 sizeVel, f32 sizeDamp,
                          f32 alphaMax, f32 time, f32 delay, u8 r, u8 g, u8 b, u8 tex, u8 layer, s32 flags);

extern void EftWaterSpray_Spawn(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 dist, f32 height, f32 yaw, f32 pitch, f32 roll,
                          f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel, f32 sizeDamp, f32 gravity,
                          f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g, u8 b, u8 tex, u8 layer,
                          s32 flags);

extern void EftWaterMist_Spawn(void * __ptr32 __uptr *head, void * __ptr32 __uptr *tail, EftEVec pos, f32 radius, f32 height, f32 yaw, f32 yawVel,
                          f32 yawDamp, f32 pitch, f32 roll, f32 tilt, f32 tiltEnd, f32 speed, f32 size, f32 sizeVel,
                          f32 sizeDamp, f32 gravity, f32 nearScale, f32 widthScale, f32 life, f32 delay, u8 r, u8 g,
                          u8 b, u8 tex, u8 layer);







typedef struct EftBattleWork {
    u8 unk0[0x19F0];
    u64 flags;
} EftBattleWork;
extern EftBattleWork *Battle_GetWork(void);

extern EftEVec D_002C3630;
# 1241 "/src/port/build/gen/src/src/battle/eft_d_b.c"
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


void EftBurstLayer_Init(void *task) {
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).list = BtlTask_CreateChildList(task, 1, 4);
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).startReq = 0;
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq = 0;
}


void EftBurstLayer_Term(void) {
}


void EftBurstLayer_Update(void) {
    s32 arg;

    if ((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).startReq != 0) {
        arg = 0;
        BtlTaskList_AddTail((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).list, &gEftBurstClass, &arg);
        (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).startReq = 0;
    }
}


void EftBurst_Init(void) {
    s32 i;
    s32 off;

    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst) = Heap_Alloc(sizeof(EftTransWork), 0x20, 0, 2);
    memset((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst), 0, sizeof(EftTransWork));
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq = 0;
    for (i = 0, off = 0; i < 350; i++, off += sizeof(EftTransPart)) {
        memset((u8 * __ptr32 __uptr )(*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst) + off + 0x240, 0, sizeof(EftTransPart));
    }
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->fadeDist = 0x800000p-20f;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->unkC = 0xa00000p-19f;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame = 0;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->seWait = 60;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->camArg[0] = (s32)(*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file1;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->camArg[1] = -1;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->camArg[2] = -1;
    EftCam_Start((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->camArg);
    EftCam_SetHold(1);
}


void EftBurst_Term(void) {
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst) != 0) {
        Heap_Free((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst));
        (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst) = 0;
    }
}
# 1354 "/src/port/build/gen/src/src/battle/eft_d_b.c"
void EftBurst_Update(void *task) {
    s32 i;
    s32 j;

    if ((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq != 0) {
        BtlTask_SetDead(task);
        EftCam_Stop();
        return;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 0) {
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitRing))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitRing)))(part);
                part->flags |= 0x10;
                part->size = 0x8c0000p-17f;
                part->alpha = 0x20;
            }
        }
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitRing))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitRing)))(part);
                part->flags |= 0x10;
                part->size = 0xc80000p-18f;
                part->alpha = 0x40;
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 7) {
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitFlash))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitFlash)))(part);
                part->alpha = 0x45;
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 10) {
        for (i = 0; i < 240; i++) {
            {
                EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

                if (part != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitStreak))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitStreak)))(part);
                }
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 30) {
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitFlash))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitFlash)))(part);
                part->alpha = 0x20;
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame >= 9) {
        if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->spawnWait != 0) {
            (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->spawnWait--;
        } else {
            {
                EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

                if (part != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitGlow))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitGlow)))(part);
                }
            }
            (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->spawnWait = (Port_Rand() & 3) + 5;
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 10) {
        for (i = 0; i < 32; i++) {
            {
                EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

                if (part != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part, s32 idx))EftBurst_InitSpark))) *)(((void (* __ptr32 __uptr )(EftTransPart *part, s32 idx))EftBurst_InitSpark)))(part, i);
                }
            }
        }
        for (i = 0; i < 16; i++) {
            {
                EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

                if (part != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitDebris))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitDebris)))(part);
                }
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame >= 11) {
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part, s32 idx))EftBurst_InitSpark))) *)(((void (* __ptr32 __uptr )(EftTransPart *part, s32 idx))EftBurst_InitSpark)))(part, 0);
            }
        }
        {
            EftTransPart * __ptr32 __uptr part = ((__typeof__(*(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl))) *)(((EftTransPart * __ptr32 __uptr (* __ptr32 __uptr )(void))EftBurst_AllocPtcl)))();

            if (part != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitDebris))) *)(((void (* __ptr32 __uptr )(EftTransPart *part))EftBurst_InitDebris)))(part);
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame < 151) {
        (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame++;
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->fadeDist < 0xc80000p-18f) {
        (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->fadeDist += 0xccccccp-25f;
    }
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->unkC *= 0xfeb851p-24f;
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase += (Port_Rand() & 7) + 3;
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase > 360) {
        (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase -= 360;
    }
    (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->sway = (Port_sinf((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 0xc90fdap-22f / 0xb40000p-16f) +
                       Port_sinf(((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 2 % 360) * 0xc90fdap-22f / 0xb40000p-16f) +
                       Port_sinf(((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 3 % 360) * 0xc90fdap-22f / 0xb40000p-16f) +
                       Port_sinf(((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 4 % 360) * 0xc90fdap-22f / 0xb40000p-16f) +
                       Port_sinf(((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 5 % 360) * 0xc90fdap-22f / 0xb40000p-16f) +
                       Port_sinf(((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->phase * 6 % 360) * 0xc90fdap-22f / 0xb40000p-16f)) /
                      0xc00000p-21f;
    {
        EftTransPart * __ptr32 __uptr part = (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->part;

        for (j = 0; j < 350; j++, part++) {
            part->visible = 0;
            if (part->update != 0) {
                if (((__typeof__(*(part->update)) *)(part->update))(part)) {
                    part->visible = 1;
                }
            }
        }
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 7) {
        Snd_PlaySeEx(4, 0x4A, 0x7F, 0x40, -0x352);
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame == 30) {
        Snd_PlaySeEx(4, 0x4A, 0x7F, 0x40, -0x352);
    }
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame >= 31) {
        if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame % 60 == 0) {
            if (Port_Rand() % 100 < 20) {
                Snd_PlaySeEx(4, 0x47, 0x7F, 0x40, -500);
            }
        }
        (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->seWait--;
        if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->seWait <= 0) {
            Snd_PlaySeEx(4, 0x4A, 0x7F, 0x40, -0x352);
            (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->seWait = Port_Rand() % 80 + 60;
        }
    }
}


void EftBurst_Draw(void) {
    s32 i;
    EftTransPart * __ptr32 __uptr part;

    if ((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq == 0) {
        Gfx_AddDefaultEnv();
        ((__typeof__(*(((void (* __ptr32 __uptr )(void *model, s32 arg))EftBurst_DrawModel))) *)(((void (* __ptr32 __uptr )(void *model, s32 arg))EftBurst_DrawModel)))((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file2, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(void *tex, s32 x, s32 y))EftBurst_SetTexture))) *)(((void (* __ptr32 __uptr )(void *tex, s32 x, s32 y))EftBurst_SetTexture)))(0, 0, 0);
        part = (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->part;
        for (i = 0; i < 350; i++, part++) {
            if (part->visible != 0) {
                ((__typeof__(*(part->draw)) *)(part->draw))(part);
            }
        }
    }
}


void EftBurst_PostUpdate(void) {
}


void EftBurst_Reset(void *task) {
    EftCam_Stop();
    BtlTask_SetDead(task);
}


void EftBurst_Start(void) {
    s32 * __ptr32 __uptr pack = gCommonRes->transition;

    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file2 = BtlScene_GetPackEntry(pack, 2);
    ((__typeof__(*(((void (* __ptr32 __uptr )(void *model))EftBurst_RelocateModel))) *)(((void (* __ptr32 __uptr )(void *model))EftBurst_RelocateModel)))((*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file2);
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file3 = BtlScene_GetPackEntry(pack, 3);
    Res_RelocateOffsets(&(*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file3, (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file3, (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file3);
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).file1 = BtlScene_GetPackEntry(pack, 1);
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).startReq = 1;
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq = 0;
}


s32 EftBurst_IsBusy(void) {
    if ((*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst) != 0 && (*(EftTransWork * __ptr32 __uptr * __ptr32 __uptr )&gEftBurst)->frame < 150) {
        return 1;
    }
    return 0;
}


void EftBurst_End(void) {
    (*(EftTransRes * __ptr32 __uptr )&gEftBurstRes).endReq = 1;
}


s32 Eft_IsScreenPosVisible(s32 *pos) {
    s32 * __ptr32 __uptr p = pos;

    if (p[2] <= 0) {
        return 0;
    }
    if (p[0] > 0x97FF) {
        return 0;
    }
    if (p[0] < 0x6801) {
        return 0;
    }
    if (p[1] > 0x94FF) {
        return 0;
    }
    if (p[1] < 0x6B01) {
        return 0;
    }
    return 1;
}


s32 Eft_IsScreenPosInFront(s32 *pos) {
    return pos[2] > 0;
}
