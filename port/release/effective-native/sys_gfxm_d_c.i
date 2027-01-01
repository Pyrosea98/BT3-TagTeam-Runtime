# 1 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c"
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
# 1 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
# 25 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c"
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
# 26 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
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
# 27 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
# 1 "include/sys/gfxm_d_c.h" 1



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
# 5 "include/sys/gfxm_d_c.h" 2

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
# 7 "include/sys/gfxm_d_c.h" 2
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
# 8 "include/sys/gfxm_d_c.h" 2







typedef struct ObjDrawVec {
    f32 x, y, z, w;
} __attribute__((aligned(8))) ObjDrawVec;


typedef struct ObjSeamVtx {
               Vec4 pos;
               f32 normal[3];
               s32 node;
               Vec4 uv;
               union {
        u128 q;
        s32 w[4];
    } xyz;
               u8 unk40[0x10];
               u128 stBase;
               u128 stShade;
} ObjSeamVtx;


typedef struct ObjSeamTri {
               s32 idx[3];
               s32 pad;
               u64 tex0Base;
               u64 tex0Shade;
} ObjSeamTri;


typedef struct ObjSeamSec {
               s32 vtxCount;
               s32 triCount;
               s32 vtxOfs;
               s32 triOfs;
} ObjSeamSec;


typedef struct ObjDrawModel {
               u8 unk00[0xC];
               u32 flags;
               u8 unk10[0x3C];
               u8 faceTex;
               u8 fadeTex;
               u8 texFirst;
               u8 texCount;
               u8 clutFirst;
               u8 clutCount;
               u8 fadeFirst;
               u8 fadeCount;
               u8 unk54[4];
               s32 tbp;
               s32 cbp;
               s32 clutTbp;
               s32 fadeTbp;
               s32 fadeCbp;
               u8 unk6C[4];
               s32 seamOfs;
} ObjDrawModel;


typedef struct ObjDrawPart {
               s32 next;
               u16 unk04;
               u16 last;
               u16 enabled;
               u16 node;
               u16 flags;
               u16 unk0E;
               Vec4 ofsA;
               Vec4 ofsB;
               u8 unk30[0x30];
               u8 chain[1];
} ObjDrawPart;


typedef struct ObjDrawNode {
               u8 unk00[0xC];
               u8 active;
               u8 unk0D[3];
               Mtx44 mtxA;
               Mtx44 mtxB;
} ObjDrawNode;


typedef struct ObjDrawMdl {
                u8 unk00[0x28];
                ObjDrawModel * __ptr32 __uptr model;
                ObjDrawPart * __ptr32 __uptr parts;
                TexFile * __ptr32 __uptr tex;
                u8 unk34[0x10];
                u8 * __ptr32 __uptr chains[0x230];
                u8 * __ptr32 __uptr param;
                u8 unk908[0x120];
} ObjDrawMdl;


typedef struct ObjDrawView {
               s32 flags;
               u8 unk04[0xC];
               Vec4 lightDir;
               Vec4 color;
               Vec4 unk30;
               f32 fade;
               u8 unk44[0xC];
} ObjDrawView;


typedef struct ObjDrawFlagBits {
    u32 bit0 : 1;
    u32 visible : 1;
    u32 bit2 : 1;
    u32 bit3 : 1;
    u32 bit4 : 1;
    u32 bits5 : 11;
    u32 colorStage : 1;
    u32 colorA : 1;
    u32 rest : 14;
} __attribute__((aligned(8))) ObjDrawFlagBits;


typedef struct ObjDrawState {
               u32 flags;
               u8 unk04[0xC];
               ObjDrawView views[2];
               ObjDrawView * __ptr32 __uptr view;
               u8 unkB4[0x18];
               Vec4 tint;
} ObjDrawState;

typedef struct ObjDrawObj {
                u8 unk00[0x18];
                ObjDrawMdl mdl;
                ObjDrawState state;
} ObjDrawObj;


typedef struct ObjDrawPkt {
                u8 unk00[0x10];
                Mtx44 mtxA;
                Mtx44 mtxB;
                Vec4 ofsA;
                Vec4 ofsB;
                Mtx44 light;
                Mtx44 screen;
                Mtx44 clip;
                Vec4 color;
                Vec4 k;
                u8 unk190[0x20];
                s32 tex0[2];
                s32 texReg;
                s32 unk1BC;
} ObjDrawPkt;


typedef struct ObjSeamWork {
               Mtx44 lightA;
               Mtx44 lightB;
               Mtx44 light;
               Vec4 k;
} ObjSeamWork;

typedef union ObjSeamColor {
    s32 v[4];
    u128 q;
} ObjSeamColor;

void ObjSeam_Transform(ObjDrawObj *obj, ObjDrawView *view);
void ObjSeam_Draw(ObjDrawObj *obj, ObjDrawState *state, ObjDrawView *view);
void ObjDraw_MakeFacingMtx(Mtx44 *m, Vec4 *dir);
void ObjDraw_UploadTextures(ObjDrawObj *obj);
void ObjDraw_AddClutPass(ObjDrawObj *obj, ObjDrawState *state, ObjDrawView *view, s32 dim);
void ObjDraw_DrawParts(ObjDrawObj *obj, ObjDrawView *view, s32 mode, u64 tex0, u32 fbmsk, s32 noMask);
u32 ObjDraw_SetLight(ObjDrawObj *obj, ObjDrawView *view);
void BtlObjDraw_DrawModel(ObjDrawObj *obj);
void BtlObjDraw_DrawModelFade(ObjDrawObj *obj);
void ObjDraw_DrawPartsFlat(ObjDrawObj *obj);
void BtlObjDraw_End(void);
void BtlObjDraw_SetEnv(void);
void ObjGs_AddTexEnv(void);
void ObjGs_AddFrame1(u32 fbmsk, s32 unused);
void ObjGs_AddFrame2Alpha(u32 fbmsk, u64 alpha);
void ObjGs_AddFadeEnv(void);
void ObjGs_AddFadeTex(u64 tex0, s32 aref);
void ObjGs_AddZbufBoth(s32 zbp, s32 zmsk);
# 28 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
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
# 29 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2

static void blood_part_marker(ObjDrawObj *obj,int node) {
    extern void Port_GsBloodPart(int,int,int);
    extern int Port_BloodSurfaceActor(int,int);
    int actor=Port_BloodSurfaceActor(((s32* __ptr32 __uptr )obj)[0],((s32* __ptr32 __uptr )obj)[4]);
    Port_GsBloodPart(0,actor,node);
}


extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_MakeNormalLight(Mtx44 *dst, Vec4 *l0, Vec4 *l1, Vec4 *l2);
extern void Vu0_InitAxisRegs(void);
extern void Vu0Screen_StoreMtx(Mtx44 *dst);
extern void Vu0Clip_StoreMtx(Mtx44 *dst);
extern ObjDrawPkt *Vu1Pkt_CallProg0(u8 *chain);
extern ObjDrawPkt *Vu1Pkt_LoadProg0(void);
extern ObjDrawPkt *Vu1Pkt_CallProg1(ObjDrawPart *part);
extern ObjDrawPkt *Vu1Pkt_LoadProg1(void);
extern ObjDrawPkt *Vu1Pkt_CallProg2(ObjDrawPart *part);
extern ObjDrawNode *BtlObj_GetNode(ObjDrawObj *obj, s32 node);
extern ObjDrawPart *BtlObj_FindBound(ObjDrawObj *obj, s32 node);
extern s32 BtlObj_GetSubState(ObjDrawObj *obj);
extern TexEntry *BtlObj_GetFaceTexture(ObjDrawObj *obj);
extern void BtlObjLight_GetDir(Vec4 *out);
extern void BtlObjLight_FindRes1(s32 key);
extern s32 BtlObjFade_Get(ObjDrawObj *obj, f32 *out);
extern s32 BtlObjFlash_GetColor(ObjDrawObj *obj, Vec4 *color, f32 *alpha);
extern void ObjGs_AddFrameMaskOpaque(u32 fbmsk);
extern void ObjGs_AddFrameMaskBlend(u32 fbmsk);
extern void Dma_AddTexFlush(void);
extern void Dma_AddZbuf(s32 zbp, s32 zmsk);

extern void ObjSeam_TransformVtx(ObjSeamVtx *vtx, ObjSeamWork *work, Mtx44 *mtx, Vec4 *ofs);

extern Vec4 D_002EC2C0;
extern Vec4 D_002C3440;







void ObjSeam_Transform(ObjDrawObj *obj, ObjDrawView *view) {
    ObjSeamWork work;
    ObjSeamSec * __ptr32 __uptr sec;
    ObjSeamVtx * __ptr32 __uptr vtx;
    s32 i;

    if (obj->mdl.model->seamOfs != 0) {
        sec = (ObjSeamSec * __ptr32 __uptr )((u8 * __ptr32 __uptr )obj->mdl.model + obj->mdl.model->seamOfs);
        vtx = (ObjSeamVtx * __ptr32 __uptr )((u8 * __ptr32 __uptr )obj->mdl.model + sec->vtxOfs);
        Mtx_MakeNormalLight(&work.light, &view->lightDir, &D_002EC2C0, &D_002EC2C0);
        work.k.w = 0x800000p-24f;
        for (i = 0; i < sec->vtxCount; i++) {
            ObjDrawPart * __ptr32 __uptr part = BtlObj_FindBound(obj, vtx[i].node);
            ObjDrawNode * __ptr32 __uptr node = BtlObj_GetNode(obj, vtx[i].node);

            ObjSeam_TransformVtx(&vtx[i], &work, &node->mtxA, &part->ofsA);
        }
        Vu0_InitAxisRegs();
    }
}


void ObjSeam_Draw(ObjDrawObj *obj, ObjDrawState *state, ObjDrawView *view) {
    ObjSeamColor color = { { 0x80, 0x80, 0x80, 0x80 } };
    ObjDrawMdl * __ptr32 __uptr mdl;
    ObjDrawModel * __ptr32 __uptr model;
    ObjSeamSec * __ptr32 __uptr sec;
    ObjSeamTri * __ptr32 __uptr tri;
    ObjSeamVtx * __ptr32 __uptr vtx;
    u64 rawBase;
    u64 rawShade;
    u64 tex0Base;
    u64 tex0Shade;
    u64 regBase;
    u64 regShade;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 pass;
    s32 i;
    s32 n;
    s32 tbpBase;
    s32 cbpBase;
    s32 tbpShade;
    s32 cbpShade;
    s32 tbp;
    s32 clutTbp;

    if (obj->mdl.model->seamOfs != 0) {
        sec = (ObjSeamSec * __ptr32 __uptr )((u8 * __ptr32 __uptr )obj->mdl.model + obj->mdl.model->seamOfs);
        mdl = &obj->mdl;
        model = mdl->model;
        tri = (ObjSeamTri * __ptr32 __uptr )((u8 * __ptr32 __uptr )model + sec->triOfs);
        tbp = model->tbp;
        clutTbp = model->clutTbp;
        rawBase = tri->tex0Base;
        rawShade = tri->tex0Shade;
        tbpBase = (s32)(rawBase & 0x3FFF) + tbp;
        cbpBase = (s32)((rawBase >> 37) & 0x3FFF) + model->cbp;
        tbpShade = (s32)(rawShade & 0x3FFF) + 0x3D40;
        cbpShade = (s32)((rawShade >> 37) & 0x3FFF) + clutTbp;
        tex0Base = (rawBase & ~0x3FFF) | tbpBase;
        tex0Shade = (rawShade & ~0x3FFF) | tbpShade;
        tex0Base = (tex0Base & 0xFFF8001FFFFFFFFF) | ((u64)cbpBase << 37);
        tex0Shade = (tex0Shade & 0xFFF8001FFFFFFFFF) | ((u64)cbpShade << 37);
        vtx = (ObjSeamVtx * __ptr32 __uptr )((u8 * __ptr32 __uptr )model + sec->vtxOfs);
        p = Dma_BeginDirect();
        regBase = tex0Base | 0x400000000;
        regShade = tex0Shade | 0x400000000;
        for (pass = 0; pass < 2; pass++) {
            if (pass == 0) {
                color.v[0] = view->color.x;
                color.v[1] = view->color.y;
                color.v[2] = view->color.z;
                p[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
                p[1] = 0xE;
                p += 2;
                p[0] = 0;
                p[1] = 0x3F;
                p += 2;
                p[0] = regBase;
                p[1] = 0x06;
                p += 2;
                tag = p;
                p += 2;
                for (i = 0, n = 0; i < sec->triCount; i++) {
                    if (vtx[tri[i].idx[0]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    if (vtx[tri[i].idx[1]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    if (vtx[tri[i].idx[2]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[0]].stBase;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[0]].xyz.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[1]].stBase;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[1]].xyz.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[2]].stBase;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[2]].xyz.q;
                    p += 2;
                    n++;
                }
                tag[0] = (n * 3) | 0x8000 | ((u64)0xC0B7 << 46);
                tag[1] = 0x412;
            } else if (pass == 1) {
                p[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
                p[1] = 0xE;
                p += 2;
                p[0] = 0;
                p[1] = 0x3F;
                p += 2;
                p[0] = regShade;
                p[1] = 7;
                p += 2;
                tag = p;
                p += 2;
                for (i = 0, n = 0; i < sec->triCount; i++) {
                    if (vtx[tri[i].idx[0]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    if (vtx[tri[i].idx[1]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    if (vtx[tri[i].idx[2]].xyz.w[3] & 0x8000) {
                        continue;
                    }
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[0]].stShade;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[0]].xyz.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[1]].stShade;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[1]].xyz.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[2]].stShade;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = color.q;
                    p += 2;
                    *(u128 * __ptr32 __uptr )p = vtx[tri[i].idx[2]].xyz.q;
                    p += 2;
                    n++;
                }
                tag[0] = (n * 3) | 0x8000 | ((u64)0xC4B7 << 46);
                tag[1] = 0x412;
            }
        }
        Dma_EndDirect(p);
    }
}


void ObjDraw_MakeFacingMtx(Mtx44 *m, Vec4 *dir) {
    ObjDrawVec up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    Vec4 side;

    Vec3_Cross(&side, dir, (Vec4 * __ptr32 __uptr )&up);
    Vec3_Normalize(&side, &side);
    Vec3_Cross((Vec4 * __ptr32 __uptr )&up, &side, dir);
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&up, (Vec4 * __ptr32 __uptr )&up);
    Mtx_StoreIdentity(m);
    m->m[0][0] = side.x;
    m->m[1][0] = up.x;
    m->m[2][0] = dir->x;
    m->m[0][1] = side.y;
    m->m[1][1] = up.y;
    m->m[2][1] = dir->y;
    m->m[0][2] = side.z;
    m->m[1][2] = up.z;
    m->m[2][2] = dir->z;
}



void ObjDraw_UploadTextures(ObjDrawObj *obj) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        0, 0, 0x50, 0,
    };
    ObjDrawMdl * __ptr32 __uptr mdl = &obj->mdl;
    TexFile * __ptr32 __uptr file;
    TexEntry * __ptr32 __uptr e;
    TexEntry * __ptr32 __uptr face;
    s32 i;
    s32 j;
    s32 tbp;
    s32 cbp;
    u8 count;
    u8 first;

    i = 0;
    file = obj->mdl.tex;
    first = obj->mdl.model->texFirst;
    count = obj->mdl.model->texCount;
    for (; i < file->count; i++) {
        e = &file->ent[i];
        if (i >= first && i < first + count && i != obj->mdl.model->faceTex) {
            tbp = e->tbpOfs + mdl->model->tbp;
            cbp = e->cbpOfs + mdl->model->cbp;
            pkt[8] = 0;
            pkt[9] = (((u64)tbp << 32) | ((u64)e->pixBlt << 48)) >> 32;
            Dma_AddData(pkt, 0x30);
            Dma_AddRef(e->pix, e->pixSize);
            pkt[8] = 0;
            pkt[9] = (((u64)cbp << 32) | ((u64)e->clutBlt << 48)) >> 32;
            Dma_AddData(pkt, 0x30);
            Dma_AddRef(e->clut, e->clutSize);
        } else if (i >= first && i < first + count && i == obj->mdl.model->faceTex) {
            face = BtlObj_GetFaceTexture(obj);
            tbp = e->tbpOfs + mdl->model->tbp;
            cbp = e->cbpOfs + mdl->model->cbp;
            if (face != 0) {
                e = face;
                pkt[8] = 0;
                pkt[9] = (((u64)tbp << 32) | ((u64)e->pixBlt << 48)) >> 32;
                Dma_AddData(pkt, 0x30);
                Dma_AddRef(e->pix, e->pixSize);
                pkt[8] = 0;
                pkt[9] = (((u64)cbp << 32) | ((u64)e->clutBlt << 48)) >> 32;
                Dma_AddData(pkt, 0x30);
                Dma_AddRef(e->clut, e->clutSize);
            } else {
                pkt[8] = 0;
                pkt[9] = (((u64)tbp << 32) | ((u64)e->pixBlt << 48)) >> 32;
                Dma_AddData(pkt, 0x30);
                Dma_AddRef(e->pix, e->pixSize);
                pkt[8] = 0;
                pkt[9] = (((u64)cbp << 32) | ((u64)e->clutBlt << 48)) >> 32;
                Dma_AddData(pkt, 0x30);
                Dma_AddRef(e->clut, e->clutSize);
            }
        }
    }
    if (((ObjDrawFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->colorStage || ((ObjDrawFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->colorA) {
        for (j = 0; j < obj->mdl.model->clutCount; j++) {
            TexFile_UploadRange(obj->mdl.tex, mdl->model->clutFirst, mdl->model->clutCount, mdl->model->clutTbp, -1);
        }
    } else if (obj->state.flags & 0x80000) {
        for (j = 0; j < obj->mdl.model->clutCount; j++) {
            BtlObjLight_FindRes1(mdl->model->clutTbp + j * 4);
        }
    } else if (obj->state.flags & 0x40000) {
        for (j = 0; j < obj->mdl.model->clutCount; j++) {
            TexFile_UploadRange(obj->mdl.tex, mdl->model->clutFirst, mdl->model->clutCount, mdl->model->clutTbp, -1);
        }
    } else if (obj->state.flags & 0x400000) {
        for (j = 0; j < obj->mdl.model->clutCount; j++) {
            TexFile_UploadRange(obj->mdl.tex, mdl->model->clutFirst, mdl->model->clutCount, mdl->model->clutTbp, -1);
        }
    }
}


static inline s32 ObjDraw_GetDimAlpha(ObjDrawMdl *mdl) {
    if (mdl->param == 0) {
        return 0xF4;
    }
    return (u8)(mdl->param[3] + 0xF4);
}



void ObjDraw_AddClutPass(ObjDrawObj *obj, ObjDrawState *state, ObjDrawView *view, s32 dim) {
    Vec4 color;
    u8 c[4];
    f32 f;
    u64 * __ptr32 __uptr p;
    ObjDrawMdl * __ptr32 __uptr mdl;

    p = Dma_BeginDirect();
    p[0] = ((u64)(11) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    mdl = &obj->mdl;
    p[0] = ((u32)mdl->model->cbp >> 5) | 0x10000;
    p[1] = 0x4C;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = ((u64)(0x7E00) | ((u64)(0x7E00) << 32));
    p[1] = 0x18;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0x3F) << 16) | ((u64)(0) << 32) | ((u64)(0x3F) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0xFC000FC00A;
    p[1] = 0x08;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x8000000064;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x14;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x156;
    p[1] = 0x00;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    if (dim) {
        s32 a = ObjDraw_GetDimAlpha(mdl);

        p[0] = ((u64)(3) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = 0x46;
        p[1] = 0x00;
        p += 2;
        p[0] = ((u64)a << 24) | 0x3F800000000000FF;
        p[1] = 0x01;
        p += 2;
        p[0] = 0x44;
        p[1] = 0x42;
        p += 2;
        p[0] = 0x2400000000000001;
        p[1] = 0x55;
        p += 2;
        p[0] = 0x7E007E00;
        p[1] = 0x82008200;
        p += 2;
    }
    if (BtlObjFade_Get(obj, &f)) {
        s32 a = f * 0x8c0000p-17f;

        p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = (((u32)mdl->model->cbp >> 5) | 0x10000) | 0xFF00000000000000;
        p[1] = 0x4C;
        p += 2;
        p[0] = 0x46;
        p[1] = 0x00;
        p += 2;
        p[0] = 0x3F800000006644FF;
        p[1] = 0x01;
        p += 2;
        p[0] = ((u64)a << 32) | 0x64;
        p[1] = 0x42;
        p += 2;
        p[0] = 0x2400000000000001;
        p[1] = 0x55;
        p += 2;
        p[0] = 0x7E007E00;
        p[1] = 0x82008200;
        p += 2;
    }
    if (obj->state.flags & 0x400000) {
        c[0] = (u32)state->tint.x;
        c[1] = (u32)state->tint.y;
        c[2] = (u32)state->tint.z;
        c[3] = (u32)state->tint.w;
        p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = (((u32)mdl->model->cbp >> 5) | 0x10000) | 0xFF00000000000000;
        p[1] = 0x4C;
        p += 2;
        p[0] = 0x46;
        p[1] = 0x00;
        p += 2;
        p[0] = c[0] | ((u64)c[1] << 8) | ((u64)c[2] << 16) | 0x3F80000000000000;
        p[1] = 0x01;
        p += 2;
        p[0] = ((u64)c[3] << 32) | 0x68;
        p[1] = 0x42;
        p += 2;
        p[0] = 0x2400000000000001;
        p[1] = 0x55;
        p += 2;
        p[0] = 0x7E007E00;
        p[1] = 0x82008200;
        p += 2;
    }
    if (BtlObjFlash_GetColor(obj, &color, &f)) {
        s32 a = f * 0x800000p-16f;

        if (a > 0x80) {
            a = 0x80;
        }
        p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = (((u32)mdl->model->cbp >> 5) | 0x10000) | 0xFF00000000000000;
        p[1] = 0x4C;
        p += 2;
        p[0] = 0x46;
        p[1] = 0x00;
        p += 2;
        p[0] = (u8)(u32)color.x | (((u64)(u8)(u32)color.z << 16) | ((u64)(u8)(u32)color.y << 8)) | 0x3F80000000000000;
        p[1] = 0x01;
        p += 2;
        p[0] = ((u64)a << 32) | 0x68;
        p[1] = 0x42;
        p += 2;
        p[0] = 0x2400000000000001;
        p[1] = 0x55;
        p += 2;
        p[0] = 0x7E007E00;
        p[1] = 0x82008200;
        p += 2;
    }
    Dma_EndDirect(p);
}




void ObjDraw_DrawParts(ObjDrawObj *obj, ObjDrawView *view, s32 mode, u64 tex0, u32 fbmsk, s32 noMask) {
    Mtx44 facing;
    Mtx44 rot;
    Mtx44 light;
    Vec4 dir;
    Vec4 flat;
    ObjDrawMdl * __ptr32 __uptr mdl;
    ObjDrawNode * __ptr32 __uptr headNode;
    ObjDrawPart * __ptr32 __uptr headPart;
    ObjDrawPart * __ptr32 __uptr part;
    ObjDrawNode * __ptr32 __uptr node;
    f32 k;

    headNode = 0;
    headPart = 0;
    if (mode == 1) {
        dir.x = gBtlCamView->world2view2.m[0][2];
        dir.y = gBtlCamView->world2view2.m[1][2];
        dir.z = gBtlCamView->world2view2.m[2][2];
        dir.w = 0x800000p-23f;
        ObjDraw_MakeFacingMtx(&facing, &dir);
        Mtx_InverseRT(&facing, &facing);
    }
    if (mode == 2) {
        Vec4_Copy(&flat, &view->unk30);
    }
    extern int UiActor17(void*); extern int UiEcho17(int); int uiActor=UiActor17(obj); int stamp17=65536+2048*(12+UiEcho17(uiActor));
    part = obj->mdl.parts;
    mdl = &obj->mdl;
    k = 0x800000p-16f;
    while (1) {
        if (part->enabled) {
            node = BtlObj_GetNode(obj, part->node);
            if (node->active) {
                if (mode == 0) {
                    if (part->node == 0x33) {
                        headNode = node;
                        headPart = part;
                    } else {

                        blood_part_marker(obj,part->node);

                        ObjDrawPkt * __ptr32 __uptr pkt = Vu1Pkt_CallProg0((part->node == 0x30 && BtlObj_GetSubState(obj) != -1)
                                                               ? mdl->chains[BtlObj_GetSubState(obj)]
                                                               : part->chain);

                        Mtx_Copy(&pkt->mtxB, &node->mtxB);
                        Mtx_Copy(&pkt->mtxA, &node->mtxA);
                        Vec4_Copy(&pkt->ofsA, &part->ofsA);
                        Vec4_Copy(&pkt->ofsB, &part->ofsB); if(uiActor>=0 && (unsigned)part->node<96)pkt->ofsA.w=stamp17+uiActor*128+part->node;
                        Mtx_MakeNormalLight(&pkt->light, &view->lightDir, &D_002EC2C0, &D_002EC2C0);
                        Vec4_Copy(&pkt->color, &view->color);
                        Vec4_Copy(&pkt->k, &D_002C3440);
                        Vu0Screen_StoreMtx(&pkt->screen);
                        Vu0Clip_StoreMtx(&pkt->clip);
                    }
                } else if (mode == 1) {
                    if (part->flags & 1) {
                        ObjDrawPkt * __ptr32 __uptr pkt = Vu1Pkt_CallProg1(part);

                        pkt->tex0[0] = tex0;
                        pkt->tex0[1] = tex0 >> 32;
                        pkt->texReg = 7;
                        pkt->unk1BC = 0;
                        Mtx_Copy(&pkt->mtxB, &node->mtxB);
                        Mtx_Copy(&pkt->mtxA, &node->mtxA);
                        Vec4_Copy(&pkt->ofsA, &part->ofsA);
                        Vec4_Copy(&pkt->ofsB, &part->ofsB);
                        pkt->color.x = k;
                        pkt->color.y = k;
                        pkt->color.z = k;
                        pkt->color.w = view->fade;
                        pkt->k.x = k;
                        pkt->k.y = k;
                        pkt->k.z = k;
                        pkt->k.w = k;
                        Mtx_Copy(&rot, &node->mtxA);
                        rot.m[3][0] = 0x0p0f;
                        rot.m[3][1] = 0x0p0f;
                        rot.m[3][2] = 0x0p0f;
                        Mtx_Mul(&light, &facing, &rot);
                        Mtx_Copy(&pkt->light, &light);
                        pkt->light.m[3][0] = 0x0p0f;
                        pkt->light.m[3][1] = 0x0p0f;
                        pkt->light.m[3][2] = 0x0p0f;
                        Vu0Screen_StoreMtx(&pkt->screen);
                        Vu0Clip_StoreMtx(&pkt->clip);
                    }
                } else if (mode == 2) {
                    ObjDrawPkt * __ptr32 __uptr pkt = Vu1Pkt_CallProg2(part);

                    Mtx_Copy(&pkt->mtxB, &node->mtxB);
                    Mtx_Copy(&pkt->mtxA, &node->mtxA);
                    Vec4_Copy(&pkt->ofsA, &part->ofsA);
                    Vec4_Copy(&pkt->ofsB, &part->ofsB);
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&pkt->light, &flat);
                    pkt->light.m[0][3] = k;
                }
            }
        }
        if (part->last) {
            break;
        }
        part = (ObjDrawPart * __ptr32 __uptr )((u8 * __ptr32 __uptr )part + part->next);
    }
    if (headNode != 0) {
        ObjDrawPkt * __ptr32 __uptr pkt;

        if (!noMask) {
            ObjGs_AddFrameMaskOpaque(fbmsk);
        }

        blood_part_marker(obj,headPart->node);

        pkt = Vu1Pkt_CallProg0(headPart->chain);
        Mtx_Copy(&pkt->mtxB, &headNode->mtxB);
        Mtx_Copy(&pkt->mtxA, &headNode->mtxA);
        Vec4_Copy(&pkt->ofsA, &headPart->ofsA);
        Vec4_Copy(&pkt->ofsB, &headPart->ofsB); if(uiActor>=0 && (unsigned)headPart->node<96)pkt->ofsA.w=stamp17+uiActor*128+headPart->node;
        Mtx_MakeNormalLight(&pkt->light, &view->lightDir, &D_002EC2C0, &D_002EC2C0);
        Vec4_Copy(&pkt->color, &view->color);
        Vec4_Copy(&pkt->k, &D_002C3440);
        Vu0Screen_StoreMtx(&pkt->screen);
        Vu0Clip_StoreMtx(&pkt->clip);
        if (!noMask) {
            ObjGs_AddFrameMaskBlend(fbmsk);
        }
    }

    blood_part_marker(obj,-1);

}



u32 ObjDraw_SetLight(ObjDrawObj *obj, ObjDrawView *view) {
    Vec4 d;
    Vec4 l;
    Mtx44 inv;
    f32 f;
    u32 mask;
    s32 flags;

    mask = 0xFF000000;
    if (((ObjDrawFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->visible && ((ObjDrawFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->bit2) {
        mask = 0;
    }
    flags = view->flags;
    if (flags & 0x10000) {
        BtlObjLight_GetDir(&view->lightDir);
        ObjGs_AddFrame1(mask, 0);
        ObjGs_AddFrame2Alpha(0xFF000000, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else if (flags & 0x20000) {
        view->lightDir.x = gBtlCamView->world2view2.m[0][2];
        view->lightDir.y = gBtlCamView->world2view2.m[1][2];
        view->lightDir.z = gBtlCamView->world2view2.m[2][2];
        view->lightDir.w = 0x800000p-23f;
        ObjGs_AddFrame1(mask, 0);
        ObjGs_AddFrame2Alpha(0xFF000000, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else if (flags & 0x400000) {
        if (obj->mdl.model->flags & 0x1000000) {
            view->lightDir.x = gBtlCamView->world2view2.m[0][2];
            view->lightDir.y = gBtlCamView->world2view2.m[1][2];
            view->lightDir.z = gBtlCamView->world2view2.m[2][2];
            view->lightDir.w = 0x800000p-23f;
            ObjGs_AddFrame1(mask, 0);
        } else {
            f32 k = 0x800000p-23f;
            ObjDrawNode * __ptr32 __uptr node = BtlObj_GetNode(obj, 3);
            Vec4 * __ptr32 __uptr dst;

            Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
            dst = &view->lightDir;
            Vec4_Sub(&d, (Vec4 * __ptr32 __uptr )inv.m[3], (Vec4 * __ptr32 __uptr )node->mtxA.m[3]);
            Vec3_Normalize(&d, &d);
            d.x += gBtlCamView->world2view2.m[0][0] * 0xb33333p-24f;
            d.y = gBtlCamView->world2view2.m[1][0];
            d.z += gBtlCamView->world2view2.m[2][0] * 0xb33333p-24f;
            d.w = k;
            Vec3_Normalize(&d, &d);
            Vec3_Scale(&d, &d, k);
            BtlObjLight_GetDir(&l);
            l.x *= 0x800000p-23f - k;
            l.y *= 0x800000p-23f - k;
            l.z *= 0x800000p-23f - k;
            l.w = k;
            Vec4_Add(dst, &d, &l);
            Vec3_Normalize(dst, dst);
            ObjGs_AddFrame1(mask, 0);
        }
        ObjGs_AddFrame2Alpha(0xFF000000, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else if (flags & 0x80000) {
        view->lightDir.x = -gBtlCamView->world2view2.m[0][0] - gBtlCamView->world2view2.m[0][2] * (-0xb33333p-24f);
        view->lightDir.y = -gBtlCamView->world2view2.m[1][0] - gBtlCamView->world2view2.m[1][2] * (-0xb33333p-24f);
        view->lightDir.z = -gBtlCamView->world2view2.m[2][0] - gBtlCamView->world2view2.m[2][2] * (-0xb33333p-24f);
        view->lightDir.w = 0x800000p-23f;
        Vec3_Normalize(&view->lightDir, &view->lightDir);
        ObjGs_AddFrame1(mask, 0);
        ObjGs_AddFrame2Alpha(0xFF000000, 0x8000000048);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else if (flags & 0x40000) {
        ObjDrawNode * __ptr32 __uptr node;
        Vec4 * __ptr32 __uptr dst;
        f32 k;

        if (!BtlObjFade_Get(obj, &f)) {
            f = 0x0p0f;
        }
        node = BtlObj_GetNode(obj, 3);
        k = 0x800000p-23f;
        Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
        Vec4_Sub(&d, (Vec4 * __ptr32 __uptr )inv.m[3], (Vec4 * __ptr32 __uptr )node->mtxA.m[3]);
        dst = &view->lightDir;
        Vec3_Normalize(&d, &d);
        d.x += gBtlCamView->world2view2.m[0][0] * 0xb33333p-24f;
        d.y = gBtlCamView->world2view2.m[1][0];
        d.z += gBtlCamView->world2view2.m[2][0] * 0xb33333p-24f;
        d.w = k;
        Vec3_Normalize(&d, &d);
        Vec3_Scale(&d, &d, f);
        BtlObjLight_GetDir(&l);
        l.x *= k - f;
        l.y *= k - f;
        l.z *= k - f;
        l.w = k;
        Vec4_Add(dst, &d, &l);
        Vec3_Normalize(dst, dst);
        ObjGs_AddFrame1(mask, 0);
        ObjGs_AddFrame2Alpha(0xFF000000, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else if (flags & 0x100000) {
        BtlObjLight_GetDir(&view->lightDir);
        mask |= 0xFFFFFF;
        ObjGs_AddFrame1(mask | 0xFFFFFF, 0);
        ObjGs_AddFrame2Alpha(0xFFFFFFFF, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 0);
    } else {
        BtlObjLight_GetDir(&view->lightDir);
        ObjGs_AddFrame1(0xFFFFFF, 1);
        ObjGs_AddFrame2Alpha(0xFFFFFFFF, 0x8000000062);
        ObjGs_AddZbufBoth(0xE0, 1);
    }
    return mask;
}


# 1 "/tmp/bt3-wish-pomulos/src/sys/vidrio.inc" 1



static void SpaceWish_AmberBlend(ObjDrawObj *obj) {
    const u32 * __ptr32 __uptr header=(const u32 * __ptr32 __uptr )obj->mdl.model;
    if(header[27]==160 && header[36]==0x52424d41 && header[37]==1)
        Dma_AddAlpha(((u64)104<<32)|0x64);
}
# 761 "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c" 2
void BtlObjDraw_DrawModel(ObjDrawObj *obj) {
 extern int wrapOnly701(void*);if(wrapOnly701(obj))return;
    ObjDrawState * __ptr32 __uptr state = &obj->state;
    ObjDrawView * __ptr32 __uptr view = obj->state.view;
    u32 mask;

    ObjDraw_UploadTextures(obj);
    BtlObjDraw_SetEnv();
    ObjGs_AddTexEnv();
    ObjDraw_AddClutPass(obj, state, view, (view->flags >> 21) & 1);
    BtlObjDraw_SetEnv();
    ObjGs_AddTexEnv();
    mask = ObjDraw_SetLight(obj, view);

    SpaceWish_AmberBlend(obj);

    Vu1Pkt_LoadProg0();
    ObjSeam_Transform(obj, view);
    ObjDraw_DrawParts(obj, view, 0, 0, mask, (view->flags >> 21) & 1);
    ObjSeam_Draw(obj, state, view);
}


void BtlObjDraw_DrawModelFade(ObjDrawObj *obj) {
 extern int wrapOnly701(void*);if(wrapOnly701(obj))return;
    ObjDrawMdl * __ptr32 __uptr mdl = &obj->mdl;
    ObjDrawView * __ptr32 __uptr view = obj->state.view;
    ObjDrawPkt * __ptr32 __uptr pkt;
    u64 tex0;

    TexFile_UploadOne(mdl->tex, obj->mdl.model->fadeTex, mdl->model->fadeTbp, mdl->model->fadeCbp);
    Dma_AddTexFlush();
    TexFile_UploadRange(mdl->tex, mdl->model->fadeFirst, mdl->model->fadeCount, mdl->model->tbp, mdl->model->cbp);
    Dma_AddTexFlush();
    {
        TexEntry * __ptr32 __uptr e = &mdl->tex->ent[mdl->model->fadeTex];

        tex0 = e->tex0;
        tex0 |= (u64)(u32)mdl->model->fadeCbp << 37;
        tex0 |= (u32)mdl->model->fadeTbp;
        tex0 |= 0xC00000000;
    }
    ObjGs_AddTexEnv();
    ObjGs_AddFadeEnv();
    Dma_AddZbuf(0xE0, 1);
    pkt = Vu1Pkt_LoadProg1();
    Vu0Screen_StoreMtx(&pkt->screen);
    Vu0Clip_StoreMtx(&pkt->clip);
    ObjGs_AddFadeTex(tex0, view->fade);
    ObjDraw_DrawParts(obj, view, 1, tex0, 0, (view->flags >> 21) & 1);
    Dma_AddZbuf(0xE0, 0);
}


void ObjDraw_DrawPartsFlat(ObjDrawObj *obj) {
 extern int wrapOnly701(void*);if(wrapOnly701(obj))return;
    ObjDraw_DrawParts(obj, obj->state.view, 2, 0, 0, 0);
}


void BtlObjDraw_End(void) {
    BtlObjDraw_SetEnv();
}



void BtlObjDraw_SetEnv(void) {
    u32 pkt[88] = {
        0x10000000 | 21, 0, 0x10000000, 0x50000000 | 21,
        0x8000 | 20, 0x10000000, 0xE, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4C, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4E, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4F, 0,
        0x7000, 0x7200, 0x18, 0,
        0x7000, 0x7200, 0x19, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32,
        0x40, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32,
        0x41, 0,
        0x44, 0, 0x42, 0,
        0x44, 0, 0x43, 0,
        0x50000, 0, 0x47, 0,
        0x50000, 0, 0x48, 0,
        0x60, 0, 0x14, 0,
        0x60, 0, 0x15, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x4B, 0,
        0, 0, 0x08, 0,
        0, 0, 0x09, 0,
        1, 0, 0x46, 0,
        1, 0, 0x1A, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddTexEnv(void) {
    u32 pkt[48] = {
        0x10000000 | 11, 0, 0x10000000, 0x50000000 | 11,
        0x8000 | 10, 0x10000000, 0xE, 0,
        0x64, 0x80, 0x42, 0,
        0x50000, 0, 0x47, 0,
        0, 0, 0x4A, 0,
        0x60, 0, 0x14, 0,
        0, 0, 0x08, 0,
        0x50000, 0, 0x48, 0,
        0x60, 0, 0x15, 0,
        5, 0, 0x09, 0,
        1, 0, 0x46, 0,
        0, 0, 0x4B, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddFrame1(u32 fbmsk, s32 unused) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        ((u64)((gGfx.frame & 1) ? 0x00 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(fbmsk) << 32)), ((u64)((gGfx.frame & 1) ? 0x00 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(fbmsk) << 32)) >> 32, 0x4C, 0,
        0x64, 0x80, 0x42, 0,
        0x50000, 0, 0x47, 0,
        0, 0, 0x4A, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddFrame2Alpha(u32 fbmsk, u64 alpha) {
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        0, 0, 0x43, 0,
        ((u64)((gGfx.frame & 1) ? 0x00 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(fbmsk) << 32)), ((u64)((gGfx.frame & 1) ? 0x00 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(fbmsk) << 32)) >> 32, 0x4D, 0,
    };

    pkt[8] = alpha;
    pkt[9] = alpha >> 32;
    Dma_AddData(pkt, sizeof(pkt));
}



void ObjGs_AddFadeEnv(void) {
    u32 pkt[84] = {
        0x10000000 | 20, 0, 0x10000000, 0x50000000 | 20,
        0x8000 | 19, 0x10000000, 0xE, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4C, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4E, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4F, 0,
        0x7000, 0x7200, 0x18, 0,
        0x7000, 0x7200, 0x19, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32,
        0x40, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32,
        0x41, 0,
        0x44, 0, 0x42, 0,
        0x58, 0, 0x43, 0,
        0x50000, 0, 0x47, 0,
        0x50000, 0, 0x48, 0,
        0x60, 0, 0x14, 0,
        0x60, 0, 0x15, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x4B, 0,
        0, 0, 0x08, 0,
        5, 0, 0x09, 0,
        1, 0, 0x46, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddFadeTex(u64 tex0, s32 aref) {
    u32 pkt[20] = {
        0x10000000 | 4, 0, 0x10000000, 0x50000000 | 4,
        0x8000 | 3, 0x10000000, 0xE, 0,
        ((u64)aref << 4) | 0x50004, (((u64)aref << 4) | 0x50004) >> 32, 0x47, 0,
        tex0, tex0 >> 32, 7, 0,
        0, 0, 0x3F, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddZbufBoth(s32 zbp, s32 zmsk) {
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)), ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)) >> 32, 0x4E, 0,
        ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)), ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)) >> 32, 0x4F, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}
