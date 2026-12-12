# 1 "/src/src/battle/eft_d.c"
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
# 1 "/src/src/battle/eft_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_d.c" 2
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
# 3 "/src/src/battle/eft_d.c" 2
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
# 4 "/src/src/battle/eft_d.c" 2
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
# 5 "/src/src/battle/eft_d.c" 2
# 30 "/src/src/battle/eft_d.c"
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);



typedef f32 EftFVec[4] __attribute__((aligned(16)));
typedef s32 EftIVec[4] __attribute__((aligned(16)));


typedef struct EftVec16 {
    f32 v[4];
} __attribute__((aligned(16))) EftVec16;

extern s32 StgTint_IsOn(s32 idx);
extern s32 BtlScene_IsSingleView(void);
extern s32 BtlScene_IsSecondView(void);
extern s32 ClipPoly_ClipPlane(EftSurfVtxD *poly, Vec4 *plane, s32 count);
extern void ClipPoly_ProjectCur(EftIVec *scr, EftFVec *st, EftSurfVtxD *poly, s32 count);
extern void Vec4_ToInt(s32 *dst, Vec4 *src);


typedef struct EftXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftXyzf;


typedef struct EftTriVtx {
               u8 r;
               u8 g;
               u8 b;
               u8 a;
               f32 q;
               f32 s;
               f32 t;
               EftXyzf xyzf;
} EftTriVtx;


typedef struct EftTriPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 giftag[2];
               u64 prim;
               u64 tex0;
               EftTriVtx v[3];
               u64 nop;
} EftTriPkt;


typedef struct EftPrim {
    u64 prim : 3;
    u64 iip : 1;
    u64 tme : 1;
    u64 fge : 1;
    u64 abe : 1;
    u64 aa1 : 1;
    u64 fst : 1;
    u64 ctxt : 1;
    u64 fix : 1;
    u64 pad : 53;
} EftPrim;


typedef struct EftTriGs {
               u64 giftag[2];
               u64 prim;
               u64 tex0;
               EftTriVtx v[3];
               u64 nop;
} EftTriGs;
# 170 "/src/src/battle/eft_d.c"
static inline void EftSurf_QueueTri(EftScrPos *scr0, EftScrPos *scr1, EftScrPos *scr2, Vec4 *col0, Vec4 *col1, Vec4 *col2,
                                    Vec4 *st0, Vec4 *st1, Vec4 *st2, s32 unused, s32 z, u64 *tex, Vec4 *fog, s32 count) {
    Vec4 col[6];
    EftTriPkt * __ptr32 __uptr pkt;
    s32 layer;
    s32 l;
    s32 i;
    OtEntry * __ptr32 __uptr entry;
    u64 abe = 1;

    EftScrPos portDepth[3];
    {extern int Battle_GetStage(void),PortStages_GrandTournamentIsland(void);
     if(Battle_GetStage()==PortStages_GrandTournamentIsland()){
      int j;
      portDepth[0]=*scr0;portDepth[1]=*scr1;portDepth[2]=*scr2;
      for(j=0;j<3;j++){if(portDepth[j].z<0){portDepth[j].z=0;}else if(portDepth[j].z>0xffffff){portDepth[j].z=0xffffff;}}
      scr0=&portDepth[0];scr1=&portDepth[1];scr2=&portDepth[2];
     }
    }
    if (col0->w <= 0x0p0f && col1->w <= 0x0p0f && col2->w <= 0x0p0f) {
        return;
    }
    if (fog[0].w <= 0xa3d70ap-30f && fog[1].w <= 0xa3d70ap-30f && fog[2].w <= 0xa3d70ap-30f) {
        count = 1;
    }
    Vec4_Copy(&col[0], col0);
    Vec4_Copy(&col[1], col1);
    Vec4_Copy(&col[2], col2);
    Vec4_Copy(&col[3], col0);
    Vec4_Copy(&col[4], col1);
    Vec4_Copy(&col[5], col2);
    col[3].w *= fog[0].w;
    col[4].w *= fog[1].w;
    col[5].w *= fog[2].w;
    layer = 0;
    for (i = 0; i < count; i++) {
        Vec4 * __ptr32 __uptr c = &col[i * 3];
        u64 prim;

        if (count == 1 && StgTint_IsOn(0)) {
            continue;
        }
        pkt = (EftTriPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
        prim = 0x1B; ((EftPrim * __ptr32 __uptr )&prim)->abe = (abe); (pkt)->prim = prim; (pkt)->tag = 0x20000007; (pkt)->vif0 = 0x10000000; (pkt)->vif1 = 0x50000007; (pkt)->giftag[0] = 0xC400000000008001; (pkt)->giftag[1] = 0xF42142142160; (pkt)->next = 0; (pkt)->nop = 0; (pkt)->v[0].r = (c)[0].x; (pkt)->v[0].g = (c)[0].y; (pkt)->v[0].b = (c)[0].z; (pkt)->v[0].a = (c)[0].w; (pkt)->v[0].q = ((f32 * __ptr32 __uptr )st0)[2]; (pkt)->v[1].r = (c)[1].x; (pkt)->v[1].g = (c)[1].y; (pkt)->v[1].b = (c)[1].z; (pkt)->v[1].a = (c)[1].w; (pkt)->v[1].q = ((f32 * __ptr32 __uptr )st1)[2]; (pkt)->v[2].r = (c)[2].x; (pkt)->v[2].g = (c)[2].y; (pkt)->v[2].b = (c)[2].z; (pkt)->v[2].a = (c)[2].w;
        l = layer;
        pkt->v[2].q = st2->z;
        if (!(layer < 2)) {
            l = layer - 2;
        }
        pkt->tex0 = tex[i];
        (pkt)->v[0].s = ((f32 * __ptr32 __uptr )st0)[0]; (pkt)->v[0].t = ((f32 * __ptr32 __uptr )st0)[1]; (pkt)->v[1].s = ((f32 * __ptr32 __uptr )st1)[0]; (pkt)->v[1].t = ((f32 * __ptr32 __uptr )st1)[1]; (pkt)->v[2].s = ((f32 * __ptr32 __uptr )st2)[0]; (pkt)->v[2].t = ((f32 * __ptr32 __uptr )st2)[1]; (pkt)->v[0].xyzf.x = ((s32 * __ptr32 __uptr )scr0)[0]; (pkt)->v[0].xyzf.y = ((s32 * __ptr32 __uptr )scr0)[1]; (pkt)->v[0].xyzf.z = ((s32 * __ptr32 __uptr )scr0)[2]; (pkt)->v[0].xyzf.f = 0xFF; (pkt)->v[1].xyzf.x = ((s32 * __ptr32 __uptr )scr1)[0]; (pkt)->v[1].xyzf.y = ((s32 * __ptr32 __uptr )scr1)[1]; (pkt)->v[1].xyzf.z = ((s32 * __ptr32 __uptr )scr1)[2]; (pkt)->v[1].xyzf.f = 0xFF; (pkt)->v[2].xyzf.x = ((s32 * __ptr32 __uptr )scr2)[0]; (pkt)->v[2].xyzf.y = ((s32 * __ptr32 __uptr )scr2)[1]; (pkt)->v[2].xyzf.z = ((s32 * __ptr32 __uptr )scr2)[2]; (pkt)->v[2].xyzf.f = 0xFF;
        if ((z) < 0) { (entry) = &gOtZ[0].layer[l]; } else if ((z) >= 0x1000) { (entry) = &gOtZ[0xFFF].layer[l]; } else { (entry) = &gOtZ[z].layer[l]; } (entry)->tail->next = (OtPrim * __ptr32 __uptr )(pkt); (entry)->tail = (OtPrim * __ptr32 __uptr )(pkt);
        layer++;
    }
}



void EftSurf_DrawPolyOtClipped(EftSurfVtxD *poly, s32 unused, u64 *tex, Vec4 *fog, s32 zBias) {




    EftSurfVtxD portPoly[16];
    __builtin_memcpy(portPoly, poly, 3 * sizeof(EftSurfVtxD));
    poly = portPoly;

    EftIVec scr[9];
    EftFVec st[9];
    Vec4 * __ptr32 __uptr plane = gEftSurf->clipPlanes;
    s32 count = 3;
    s32 k;

    for (k = 4; k >= 0; k--) {
        count = ClipPoly_ClipPlane(poly, plane, count);
        plane++;
    }
    if (count != 0) {
        ClipPoly_ProjectCur(scr, st, poly, count);
        for (k = 2; k < count; k++) {
            EftSurf_QueueTri((EftScrPos * __ptr32 __uptr )scr[0], (EftScrPos * __ptr32 __uptr )scr[k - 1], (EftScrPos * __ptr32 __uptr )scr[k], &poly[0].col,
                             &poly[k - 1].col, &poly[k].col, (Vec4 * __ptr32 __uptr )st[0], (Vec4 * __ptr32 __uptr )st[k - 1], (Vec4 * __ptr32 __uptr )st[k], unused,
                             (scr[0][2] >> 8) - zBias, tex, fog, 2);
        }
    }
}


void EftSurf_SetColorA(EftVec16 v) {
    Vec4_Copy(&gEftSurf->colorA, (Vec4 * __ptr32 __uptr )&v);
}


void EftSurf_SetColorB(EftVec16 v) {
    Vec4_Copy(&gEftSurf->colorB, (Vec4 * __ptr32 __uptr )&v);
}


void EftSurf_SetLightDir(EftVec16 v) {
    Vec4_Copy(&gEftSurf->lightDir, (Vec4 * __ptr32 __uptr )&v);
}


void EftSurf_SetAnimFrames(f32 v) {
    gEftSurf->animFrames = v;
}


void EftSurf_SetParam30(f32 v) {
    gEftSurf->param30 = v;
}


Vec4 *EftSurf_GetParam(void) {
    if (gEftSurf == 0) {
        return 0;
    }
    return &gEftSurf->colorA;
}



static inline s32 EftSurf_IsOffScreen(s32 *xyz) {
    s32 xMin = 0x6F0;
    s32 xMax = 0x910;
    s32 yMax = 0x8F0;
    s32 yMin = 0x710;
    s32 ret;

    if (!BtlScene_IsSingleView()) {
        if (!BtlScene_IsSecondView()) {
            xMax = 0x810;
        } else {
            xMin = 0x7F0;
        }
    }
    ret = 1;
    if (xyz[2] > 0 && xyz[0] < xMax << 4 && xyz[0] > xMin << 4 && xyz[1] < yMax << 4 && xyz[1] > yMin << 4) {
        ret = 0;
    }
    return ret;
}



void EftSurf_DrawTriOt(EftSurfVtxD *tri, s32 unused, u64 *tex, Vec4 *fog, s32 zBias) {
    EftIVec scr[3];
    EftFVec st[3];

    ClipPoly_ProjectCur(scr, st, tri, 3);
    if (EftSurf_IsOffScreen(scr[0]) && EftSurf_IsOffScreen(scr[1]) && EftSurf_IsOffScreen(scr[2])) {
        return;
    }
    EftSurf_QueueTri((EftScrPos * __ptr32 __uptr )scr[0], (EftScrPos * __ptr32 __uptr )scr[1], (EftScrPos * __ptr32 __uptr )scr[2], &tri[0].col, &tri[1].col,
                     &tri[2].col, (Vec4 * __ptr32 __uptr )st[0], (Vec4 * __ptr32 __uptr )st[1], (Vec4 * __ptr32 __uptr )st[2], unused, (scr[0][2] >> 8) - zBias, tex,
                     fog, 2);
}



void EftSurf_DrawTriOtEx(EftScrPos *scr0, EftScrPos *scr1, EftScrPos *scr2, Vec4 *col0, Vec4 *col1, Vec4 *col2,
                         Vec4 *st0, Vec4 *st1, Vec4 *st2, s32 unused, s32 z, u64 *tex, Vec4 *fog, s32 count) {
    EftSurf_QueueTri(scr0, scr1, scr2, col0, col1, col2, st0, st1, st2, unused, z, tex, fog, count);
}
# 335 "/src/src/battle/eft_d.c"
void EftSurf_DrawTriDirect(EftScrPos *scr0, EftScrPos *scr1, EftScrPos *scr2, Vec4 *col0, Vec4 *col1, Vec4 *col2,
                           Vec4 *st0, Vec4 *st1, Vec4 *st2, s32 blend, u64 *tex, Vec4 *fog, s32 count) {
    u64 tex0[2];
    EftIVec col[6];
    EftTriGs * __ptr32 __uptr p;
    s32 i;
    s32 abe = 1;

    if (col0->w <= 0x0p0f && col1->w <= 0x0p0f && col2->w <= 0x0p0f) {
        return;
    }
    if (fog[0].w <= 0xa3d70ap-30f && fog[1].w <= 0xa3d70ap-30f && fog[2].w <= 0xa3d70ap-30f) {
        count = 1;
    }
    tex0[0] = tex[0];
    tex0[1] = tex[1];
    if (blend < 0) {
        abe = 0;
        blend = 0;
    }
    Vec4_ToInt(col[0], col0);
    Vec4_ToInt(col[1], col1);
    Vec4_ToInt(col[2], col2);
    Vec4_ToInt(col[3], col0);
    Vec4_ToInt(col[4], col1);
    Vec4_ToInt(col[5], col2);
    col[3][3] = (f32)col[3][3] * fog[0].w;
    col[4][3] = (f32)col[4][3] * fog[1].w;
    col[5][3] = (f32)col[5][3] * fog[2].w;
    for (i = 0; i < count; i++) {
        s32 * __ptr32 __uptr c = col[i * 3];
        s8 ctxt;

        p = (EftTriGs * __ptr32 __uptr )Dma_BeginDirect();
        ctxt = i;
        p->prim = 0x1B | ((u64)abe << 6) | ((u64)ctxt << 9);
        p->giftag[0] = 0xC400000000008001;
        p->giftag[1] = 0xF42142142160 + (ctxt << 4);
        p->nop = 0;
        p->v[0].r = c[0];
        p->v[0].g = c[1];
        p->v[0].b = c[2];
        p->v[0].a = c[3];
        p->v[0].q = st0->z;
        p->v[1].r = c[4];
        p->v[1].g = c[5];
        p->v[1].b = c[6];
        p->v[1].a = c[7];
        p->v[1].q = st1->z;
        p->v[2].r = c[8];
        p->v[2].g = c[9];
        p->v[2].b = c[10];
        p->v[2].a = c[11];
        p->v[2].q = st2->z;
        p->tex0 = tex0[i];
        p->v[0].s = st0->x;
        p->v[0].t = st0->y;
        p->v[1].s = st1->x;
        p->v[1].t = st1->y;
        p->v[2].s = st2->x;
        p->v[2].t = st2->y;
        p->v[0].xyzf.x = scr0->x;
        p->v[0].xyzf.y = scr0->y;
        p->v[0].xyzf.z = scr0->z;
        p->v[0].xyzf.f = 0xFF;
        p->v[1].xyzf.x = scr1->x;
        p->v[1].xyzf.y = scr1->y;
        p->v[1].xyzf.z = scr1->z;
        p->v[1].xyzf.f = 0xFF;
        p->v[2].xyzf.x = scr2->x;
        p->v[2].xyzf.y = scr2->y;
        p->v[2].xyzf.z = scr2->z;
        p->v[2].xyzf.f = 0xFF;
        Dma_EndDirect((u64 * __ptr32 __uptr )(p + 1));
    }
}
