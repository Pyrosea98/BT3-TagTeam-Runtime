# 1 "/tmp/bt3/src/battle/stgm_a.c"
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
# 1 "/tmp/bt3/src/battle/stgm_a.c" 2
# 14 "/tmp/bt3/src/battle/stgm_a.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 15 "/tmp/bt3/src/battle/stgm_a.c" 2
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
# 16 "/tmp/bt3/src/battle/stgm_a.c" 2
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
# 17 "/tmp/bt3/src/battle/stgm_a.c" 2
# 1 "include/sys/vu1_packet.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/vu1_packet.h" 2
# 34 "include/sys/vu1_packet.h"
typedef struct Vu1Node {
               s32 size;
               s32 popCount;
               s32 last;
               s32 hasMesh;
               f32 pos[4];
               f32 rot[4];
               f32 unk30[4];
               f32 unk40[4];
               f32 parent[16];
               f32 world[16];
               f32 unkD0[4];
               f32 unkE0[4];
               u32 vif[1];
} Vu1Node;


typedef struct Vu1Key {
               f32 pos[3];
               u32 frame;
               f32 rot[4];
} Vu1Key;


typedef struct Vu1Track {
               u8 unk00[0xA];
               u16 keyCount;
               u32 unk0C;
               Vu1Key key[1];
} Vu1Track;


extern u8 D_002BF6B0[], D_002BFAB0[], D_002BFEA0[], D_002C01C0[], D_002C04F0[], D_002C1180[], D_002C1F00[], D_002C2D30[],
    D_002C3080[], D_002C3380[];

u32 *Vu1Pkt_CallProg7(u32 chain, f32 w);
u32 *Vu1Pkt_LoadProg7(void);
u32 *Vu1Pkt_CallProg0(u32 chain);
u32 *Vu1Pkt_LoadProg0(void);
u32 *Vu1Pkt_CallProg1(u32 obj);
u32 *Vu1Pkt_LoadProg1(void);
u32 *Vu1Pkt_CallProg2(u32 obj);
u32 *Vu1Pkt_LoadProg2(s32 alt);
void Vu1Pkt_CallProg4(u32 chain);
void Vu1Pkt_LoadProg4(void *mtx);

void Vu1Pkt_LoadProg4Prop(void *mtx, void *prop);

void Vu1Pkt_CallProg5(u32 chain, void *mtx);
void Vu1Pkt_LoadProg5(void *mtx);
void Vu1Node_OrFlags(Vu1Node *node, u32 bits0, u32 bits1);
void Vu1Node_Animate(Vu1Node *node, Vu1Track *track, void *mtx, f32 frame);
void Vu1Node_Draw(Vu1Node *node);
u32 *Vu1Pkt_CallProg8(Vu1Node *node);
u32 *Vu1Pkt_LoadProg8(void);
void Vu1Pkt_CallProg6(u32 chain);
void Vu1Pkt_LoadProg6(u8 *obj, void *mtx, f32 *vec);
# 18 "/tmp/bt3/src/battle/stgm_a.c" 2
# 1 "include/battle/stgm_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stgm_a.h" 2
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
# 6 "include/battle/stgm_a.h" 2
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
# 7 "include/battle/stgm_a.h" 2
# 18 "include/battle/stgm_a.h"
typedef struct StgMMesh {
               u16 visIdx;
               u8 unk2;
               u8 prog;
               u8 alpha;
               u8 unk5[3];
               u32 chain;
               void * __ptr32 __uptr mtx;
} StgMMesh;


typedef struct StgMTexAnim {
               u16 flags;
               u16 count;
               s32 * __ptr32 __uptr frames;
} StgMTexAnim;


typedef struct StgMMat {
               u16 tex;
               u16 count;
               StgMMesh * __ptr32 __uptr meshes;
               StgMTexAnim * __ptr32 __uptr anim;
               u16 cur;
               u16 unkE;
} StgMMat;


typedef struct StgMGroup {
               u16 unk0;
               u16 count;
               StgMMat * __ptr32 __uptr mats;
} StgMGroup;
# 62 "include/battle/stgm_a.h"
typedef struct StgMModel {
               StgMGroup grp[7];
} StgMModel;


typedef struct StgMPart {
               u16 count;
               u16 flags;
               StgMMesh * __ptr32 __uptr * __ptr32 __uptr meshes;
               struct StgMNode * __ptr32 __uptr node;
               f32 radius;
               f32 x, y, z;
               s32 unk1C;
} StgMPart;


typedef struct StgMNode {
               f32 mtx[12];
               Vec4 pos;
               s32 keyCount;
               void * __ptr32 __uptr keys;
               s32 endFrame;
               s32 body;
} StgMNode;


typedef struct StgMPartList {
               u32 count;
               StgMPart * __ptr32 __uptr parts;
} StgMPartList;


typedef struct StgMCell {
               s32 unk0;
               struct StgMCell * __ptr32 __uptr child[2][2][2];
               s32 vis;
               f32 x, y, z;
               s32 depth;
               s32 partCount;
               StgMPart * __ptr32 __uptr * __ptr32 __uptr parts;
} StgMCell;


typedef struct StgMObj {
               s32 state;
               u8 unk4[8];
               StgMPart * __ptr32 __uptr parts[6];
               u32 pieceCount;
               StgMPart * __ptr32 __uptr * __ptr32 __uptr pieces;
               s32 animEnd;
               s32 frame;
               u8 unk34[0x1C];
} StgMObj;


typedef struct StgMObjDef {
               s32 hp;
               s32 type;
               s32 anim;
               s32 parent;
               u8 unk10[0xC];
               f32 frame;
               Vec4 pos;
               Vec4 rot;
} StgMObjDef;

typedef struct StgMData {
               s32 unk0;
               s32 unk4;
               s32 objCount;
               StgMObjDef * __ptr32 __uptr objDefs;
} StgMData;


typedef struct BtlStageM {
               s32 unk0;
               StgMData * __ptr32 __uptr data;
               s32 flags;
               u8 unkC[0x10];
               StgMModel * __ptr32 __uptr mdl;
               s32 unk20;
               StgMPartList * __ptr32 __uptr always;
               s32 visSize;
               u8 * __ptr32 __uptr vis;
               u8 unk30[0x14];
               u32 objCount;
               StgMObj * __ptr32 __uptr objs;
               f32 size;
               StgMCell * __ptr32 __uptr root;
               s32 unk54;
               TexFile * __ptr32 __uptr tex;
} BtlStageM;

struct StgFrustum;

void StgModel_DrawAnims(void);
void StgModel_CullCell(StgMCell *cell, f32 size, s32 vis, struct StgFrustum *fr);
void StgModel_Cull(void *view);
void StgModel_FadeDebris(void);
void StgModel_SetTexture(s32 index);
s32 StgModel_DrawDebris(s32 drawn, u8 *vis);
void StgModel_Draw(void *view);
void StgModel_SetDrawEnv(void);
void StgModel_SetBlendEnv(void);
void StgModel_SetTestOpaque(void);
void StgModel_SetTestDebris(void);
void StgModel_SetTestDefault(void);
void StgModel_SetAnimDrawEnv(void);
# 19 "/tmp/bt3/src/battle/stgm_a.c" 2


typedef struct StgMOfsTable StgMOfsTable;


typedef struct StgMWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} StgMWork;


typedef struct StgMView {
                u8 unk0[0x100];
                f32 mtx100[16];
                u8 pad140[0xE0];
                f32 camera[4];
} StgMView;

typedef struct StgMFrustum {
    u8 unk0[0xD0];
} StgMFrustum;

extern BtlStageM * __ptr32 __uptr gBtlStage;
extern StgMOfsTable * __ptr32 __uptr gStgAnimTable;

extern StgMWork *Battle_GetWork(void);
extern s32 BtlStage_IsObjBroken(s32 idx);
extern s32 BtlStage_GetId(void);
extern void *StgOfsTable_Get(StgMOfsTable *t, s32 i);
extern s32 StgOfsTable_GetCount(StgMOfsTable *t);
extern void StgFrustum_Build(void *view, StgMFrustum *fr);
extern s32 StgFrustum_TestBox(StgMFrustum *fr, f32 x, f32 y, f32 z, f32 r);
extern s32 StgFrustum_TestPart(StgMPart *part, StgMFrustum *fr);
extern f32 Stg_FadeRatio(f32 a, f32 b);
extern f32 Stg_FadeByCamDist(Vec4 *pos, f32 value);
extern void EftStageScroll_Draw(void);
extern void Vu0Screen_StoreMtx(void *m);
extern void Vu0Clip_StoreMtx(void *m);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_RotateZXY(Vec4 *angles);
extern void Vu0Cur_Translate(Vec4 *v);
extern void Vu0Cur_StoreMtx(void *m);
extern void Vu0Cur_LoadMtx(void *m);
extern void *memset(void *, s32, u32);


void StgModel_DrawAnims(void) {
    f32 mtx[16];
    Vec4 pos;
    Vec4 rot;
    s32 count;
    s32 i;
    s32 j;
    s32 anim;
    s32 uploaded;
    u8 * __ptr32 __uptr pkt;
    StgMData * __ptr32 __uptr data;
    StgMObjDef * __ptr32 __uptr def;
    TexFile * __ptr32 __uptr tex;
    u32 * __ptr32 __uptr node;
    Vu1Node * __ptr32 __uptr mdl;
    Vu1Track * __ptr32 __uptr track;

    if (gStgAnimTable == 0) {
        return;
    }
    if (gBtlStage->flags & 1) {
        return;
    }
    pkt = (u8 * __ptr32 __uptr )Vu1Pkt_LoadProg8();
    Vu0Screen_StoreMtx(pkt + 0xB0);
    Vu0Clip_StoreMtx(pkt + 0xF0);
    StgModel_SetAnimDrawEnv();
    count = StgOfsTable_GetCount(gStgAnimTable);
    data = gBtlStage->data;
    anim = 1;
    for (i = 0; i < count; i += 3, anim++) {
        uploaded = 0;
        tex = StgOfsTable_Get(gStgAnimTable, i);
        node = StgOfsTable_Get(gStgAnimTable, i + 1);
        mdl = (Vu1Node * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + node[0] / 4 * 4);
        track = StgOfsTable_Get(gStgAnimTable, i + 2);
        def = data->objDefs;
        for (j = 0; j < data->objCount; j++) {
            if (def->anim != anim) {
                def++;
                continue;
            }
            if (!(def->type & 0x40000000) && BtlStage_IsObjBroken(j)) {
                def++;
                continue;
            }
            rot.x = def->rot.x * 0xc90fdap-22f / 0xb40000p-16f;
            rot.y = def->rot.y * 0xc90fdap-22f / 0xb40000p-16f;
            rot.z = def->rot.z * 0xc90fdap-22f / 0xb40000p-16f;
            rot.w = 0x800000p-23f;
            pos.x = def->pos.x;
            pos.y = def->pos.y;
            pos.z = def->pos.z;
            pos.w = 0x800000p-23f;
            def->pos.w = 0x800000p-23f;
            Vu0Cur_LoadIdentity();
            Vu0Cur_RotateZXY(&rot);
            Vu0Cur_Translate(&pos);
            Vu0Cur_StoreMtx(mtx);
            Vu1Node_Animate(mdl, track, mtx, def->frame);
            def++;
            if (!uploaded) {
                TexFile_UploadPacked(tex, 0x3480, 0x3700);
                uploaded = 1;
            }
            Vu1Node_Draw(mdl);
        }
    }
}


void StgModel_CullCell(StgMCell *cell, f32 size, s32 vis, struct StgFrustum *fr) {
    u8 * __ptr32 __uptr tbl = gBtlStage->vis;
    f32 half = (size + size) / (f32)(1 << cell->depth);
    s32 i;
    s32 j;
    s32 k;

    if (vis == 1) {
        vis = StgFrustum_TestBox((StgMFrustum * __ptr32 __uptr )fr, cell->x, cell->y, cell->z, half);
    }
    cell->vis = vis;
    if (vis == 2) {
        return;
    }
    if (vis == 0) {
        StgMPart * __ptr32 __uptr part;

        for (i = 0; i < cell->partCount; i++) {
            part = cell->parts[i];
            if (part == 0) {
                continue;
            }
            if (!(u16)(part->flags & 1)) {
                continue;
            }
            for (j = 0; j < part->count; j++) {
                tbl[part->meshes[j]->visIdx] = 1;
            }
        }
    } else {
        StgMPart * __ptr32 __uptr part;

        for (i = 0; i < cell->partCount; i++) {
            part = cell->parts[i];
            if (part == 0) {
                continue;
            }
            if (!(u16)(part->flags & 1)) {
                continue;
            }
            if (StgFrustum_TestPart(part, (StgMFrustum * __ptr32 __uptr )fr) == 2) {
                continue;
            }
            for (j = 0; j < part->count; j++) {
                tbl[part->meshes[j]->visIdx] = 1;
            }
        }
    }
    for (k = 0; k < 2; k++) {
        for (j = 0; j < 2; j++) {
            for (i = 0; i < 2; i++) {
                if (cell->child[k][j][i] != 0) {
                    StgModel_CullCell(cell->child[k][j][i], size, vis, fr);
                }
            }
        }
    }
}




static void StgModel_CullRedRibbonShell(const StgMView *view, u8 *vis) {
    extern int Battle_GetStage(void), PortStages_ImportedArena(int);
    extern float BtlStage_GetRadius(void);
    static const u16 shellTextures[] = {17,18,19,20,21,22,23};
    const StgMGroup * __ptr32 __uptr group;
    const float * __ptr32 __uptr eye = view->camera;
    float scale;
    int i, j, k;
    if (PortStages_ImportedArena(Battle_GetStage()) != 2) {
        return;
    }
    group = &gBtlStage->mdl->grp[2];
    scale = BtlStage_GetRadius() / 0xd70000p-14f;
    for (i = 0; i < group->count; ++i) {
        const StgMMat * __ptr32 __uptr mat = &group->mats[i];
        for (k = 0; k < 7 && mat->tex != shellTextures[k]; ++k) {}
        if (((k == 0 || k == 5) && eye[0] < -0xb40000p-14f * scale)
            || ((k == 1 || k == 6) && eye[0] > 0xb40000p-14f * scale)
            || (k == 2 && eye[2] < -0x988000p-13f * scale)
            || (k == 3 && eye[2] > 0x988000p-13f * scale)
            || (k == 4 && eye[1] < -0x848000p-13f * scale)) {
            for (j = 0; j < mat->count; ++j) {
                vis[mat->meshes[j].visIdx] = 0;
            }
        }
    }
}



void StgModel_Cull(void *view) {
    StgMFrustum fr;
    u8 * __ptr32 __uptr tbl;
    StgMPartList * __ptr32 __uptr list;
    StgMCell * __ptr32 __uptr root;
    StgMPart * __ptr32 __uptr part;
    u32 i;
    s32 j;

    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    tbl = gBtlStage->vis;
    list = gBtlStage->always;
    root = gBtlStage->root;
    memset(tbl, 0, gBtlStage->visSize);
    if (gBtlStage->flags & 1) {
        return;
    }
    StgFrustum_Build(view, &fr);
    StgModel_CullCell(root, gBtlStage->size, 1, (struct StgFrustum * __ptr32 __uptr )&fr);
    if (list->count != 0) {
        StgMPart * __ptr32 __uptr parts = list->parts;

        for (i = 0; i < list->count; i++) {
            part = &parts[i];
            for (j = 0; j < part->count; j++) {
                tbl[part->meshes[j]->visIdx] = 1;
            }
        }
    }

    StgModel_CullRedRibbonShell((const StgMView * __ptr32 __uptr )view, tbl);

    StgModel_FadeDebris();
}


void StgModel_FadeDebris(void) {
    StgMObj * __ptr32 __uptr objs = gBtlStage->objs;
    u8 * __ptr32 __uptr tbl = gBtlStage->vis;
    StgMMesh * __ptr32 __uptr mesh;
    StgMPart * __ptr32 __uptr piece;
    StgMNode * __ptr32 __uptr node;
    u32 i;
    u32 j;
    s32 k;
    f32 ratio;
    f32 a;
    u8 alpha;

    for (i = 0; i < gBtlStage->objCount; i++) {
        if (!(objs[i].state & 2)) {
            continue;
        }
        ratio = Stg_FadeRatio((f32)objs[i].frame, (f32)objs[i].animEnd);
        for (j = 0; j < objs[i].pieceCount; j++) {
            piece = objs[i].pieces[j];
            node = piece->node;
            if (node == 0) {
                continue;
            }
            if (node->body < 0) {
                continue;
            }
            a = Stg_FadeByCamDist(&node->pos, ratio);
            if (a < 0x800000p-23f) {
                alpha = (u32)(a * 0x800000p-16f);
            } else {
                alpha = 0x80;
            }
            if (alpha == 0) {
                continue;
            }
            for (k = 0; k < piece->count; k++) {
                mesh = piece->meshes[k];
                mesh->alpha = alpha;
                tbl[mesh->visIdx] = 1;
            }
        }
    }
}


# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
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
# 18 "port/include/mod_terrain_dynamic.h" 2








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
# 313 "/tmp/bt3/src/battle/stgm_a.c" 2
# 1 "port/include/mod_environment_rules.h" 1



static int ENV_Buu(int id){return (id>=112&&id<=117)||(id>=291&&id<=294);}


static int ENV_Liquid(int stage,int has,float native,float radius,float*out){
 if(stage==3){
  *out=0xf00000p-18f;
  if(radius==0x960000p-13f)*out=0xf00000p-19f;
  if(radius==0x960000p-11f)*out=0xf00000p-17f;
  return 1;
 }
 if(!has)return 0;
 *out=native;return 1;
}

static int ENV_Amount(int maxHp,int lava,int inside,int buu){
 int amount;if(maxHp<=0)return 0;
 if(lava){amount=maxHp/20;return amount>0?amount:1;}
 if(!inside)return 0;
 amount=maxHp/1000;if(amount<1)amount=1;if(amount>250)amount=250;return buu?-amount:amount;
}
# 314 "/tmp/bt3/src/battle/stgm_a.c" 2
static int sLiquidActive;
static int sLiquidLavaTexture;

static int td_lava_material(int group, unsigned texture) {
    return group == 2 && texture == (unsigned)sLiquidLavaTexture;
}

static unsigned char sTdVisible[8192],sTdEligible[8192];static TdState sTdVisibility;


static int td_object_part(StgMPart*p){int i,j;for(i=0;i<gBtlStage->objCount;i++){StgMObj* __ptr32 __uptr o=gBtlStage->objs+i;for(j=0;j<6;j++)if(o->parts[j]==p)return !(o->state&1)||!(j&1)||p->node!=0;if(o->state&2)for(j=0;j<o->pieceCount;j++)if(o->pieces[j]==p)return 1;}return 0;}


static int td_main_mesh(StgMMesh*m){int i,k;for(k=1;k<=5;k++){StgMGroup* __ptr32 __uptr g=&gBtlStage->mdl->grp[k];for(i=0;i<g->count;i++){unsigned long long a=(unsigned long long)m,b=(unsigned long long)g->mats[i].meshes,n=(unsigned long long)g->mats[i].count*sizeof(StgMMesh);if(a>=b&&a-b<n&&(a-b)%sizeof(StgMMesh)==0)return 1;}}return 0;}
static void td_static_part(StgMPart*p){int j,k,hit=0;if(!p||!(p->flags&1)||td_object_part(p))return;
 for(k=0;k<sTdVisibility.count;k++){TdScar* __ptr32 __uptr t=sTdVisibility.scars+k;float bb[4];td_bounds(t,bb);if(p->x+p->radius>=bb[0]&&p->x-p->radius<=bb[2]&&p->z+p->radius>=bb[1]&&p->z-p->radius<=bb[3]&&Port_fabsf(p->y-t->ay)<p->radius+t->r*0x999999p-23f+t->depth+8){hit=1;break;}}
 for(j=0;j<p->count;j++){StgMMesh* __ptr32 __uptr m=p->meshes[j];if(m&&td_main_mesh(m)&&m->prog==0&&m->visIdx<8192){sTdEligible[m->visIdx]=1;if(hit)sTdVisible[m->visIdx]=1;}}
}
static void td_static_cell(StgMCell*c,int depth){int i,a,b,d;if(!c||depth>20)return;for(i=0;i<c->partCount;i++)td_static_part(c->parts[i]);for(a=0;a<2;a++)for(b=0;b<2;b++)for(d=0;d<2;d++)td_static_cell(c->child[a][b][d],depth+1);}
static void td_visibility_prepare(void){int i;memset(sTdVisible,0,sizeof(sTdVisible));memset(sTdEligible,0,sizeof(sTdEligible));if(!Port_TerrainSnapshot(&sTdVisibility))return;
 td_static_cell(gBtlStage->root,0);if(gBtlStage->always)for(i=0;i<gBtlStage->always->count;i++)td_static_part(gBtlStage->always->parts+i);
}
static void td_stage_call4(u32 chain){extern void Port_GsMarker(int);Port_GsMarker(0x7D00);Vu1Pkt_CallProg4(chain);Port_GsMarker(0x7D01);}





static void td_group_call4(u32 chain, unsigned index, int group, unsigned texture) {
    extern void Port_GsMarker(int);
    int liquid = sLiquidActive && (sLiquidLavaTexture < 0 || td_lava_material(group, texture));
    if (liquid) Port_GsMarker(0x7D02);
    if (index < 8192 && sTdEligible[index]) td_stage_call4(chain);
    else Vu1Pkt_CallProg4(chain);
    if (liquid) Port_GsMarker(0x7D03);
}





void StgModel_SetTexture(s32 index) {



    if (BtlStage_GetId() == 3) {
        if (gBtlStage->tex->count == 25 && index == 10) index = 19;
        else if (gBtlStage->tex->count == 22 && index == 8) index = 18;
    }

    Dma_AddTexFlush();
    TexFile_UploadOne(gBtlStage->tex, index, 0x2A00, 0x32C0);
    Dma_AddTex0(gBtlStage->tex->ent[index].tex0 | 0x0006580400002A00);
}


s32 StgModel_DrawDebris(s32 drawn, u8 *vis) {
    StgMModel * __ptr32 __uptr mdl = gBtlStage->mdl;
    StgMMat * __ptr32 __uptr mats;
    StgMMat * __ptr32 __uptr mat;
    StgMMesh * __ptr32 __uptr mesh;
    s32 i;
    s32 j;
    u32 chain;

    if (mdl->grp[6].count != 0) {
        Vu1Pkt_LoadProg7();
        StgModel_SetDrawEnv();
        StgModel_SetTestDebris();
        mats = mdl->grp[6].mats;
        drawn = 0;
        for (i = 0; i < mdl->grp[6].count; i++) {
            chain = 0;
            mesh = mats[i].meshes;
            for (j = 0; j < mats[i].count; j++) {
                if (vis[mesh[j].visIdx] != 0) {
                    if (chain == 0) {
                        StgModel_SetTexture(mats[i].tex);
                    }
                    chain = mesh[j].chain;
                    Vu0Cur_LoadMtx(mesh[j].mtx);
                    Vu1Pkt_CallProg7(chain, (f32)mesh[j].alpha);
                }
            }
        }
        StgModel_SetTestDefault();
    }
    return drawn;
}
# 426 "/tmp/bt3/src/battle/stgm_a.c"
void StgModel_Draw(void *view) {
    u8 * __ptr32 __uptr vis;
    s32 prog = -1;
    s32 blend = 0;
    void * __ptr32 __uptr mtx;
    StgMModel * __ptr32 __uptr mdl;
    StgMMat * __ptr32 __uptr mats;
    StgMMesh * __ptr32 __uptr mesh;
    StgMTexAnim * __ptr32 __uptr anim;
    s32 * __ptr32 __uptr frames;
    s32 i;
    s32 j;
    s32 k;
    u32 chain;

    Mtx44 pod,door;
    int podStart=-1;
    extern int Port_StoryCh9PodMatrix(Mtx44 *,Mtx44 *);


    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    if (gBtlStage->flags & 1) {
        return;
    }
    mdl = gBtlStage->mdl;
    vis = gBtlStage->vis;

    td_visibility_prepare();
    {extern int BtlStage_GetWaterLevel(float*);extern void Port_GsMarker(int);float level;
     {extern float BtlStage_GetRadius(void);float native=0;int has=BtlStage_GetWaterLevel(&native);sLiquidActive=({ __auto_type __r2l1 = (&level); __auto_type __r2l2 = (BtlStage_GetRadius()); __auto_type __r2l3 = (native); __auto_type __r2l4 = (has); __auto_type __r2l5 = (BtlStage_GetId()); ENV_Liquid(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); })&&((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (level), double), __fpclassify(level), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (level), float), __fpclassifyf(level), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (level), long double), __fpclassifyl(level), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(level)<0xf42400p-4f;}
     sLiquidLavaTexture = BtlStage_GetId() == 3 ? (Battle_IsSplitScreen() ? 8 : 10) : -1;
     if(sLiquidActive){int g,m,j;Port_GsMarker(0x60000000|((int)(level*0xc80000p-17f)&0x0fffffff));

      for (g=2;g<=5;g++) {
          for (m=0;m<mdl->grp[g].count;m++) {
              StgMMat * __ptr32 __uptr material = &mdl->grp[g].mats[m];
              if (material->anim || (sTdVisibility.count && td_lava_material(g, material->tex))) {
                  for (j=0;j<material->count;j++) vis[material->meshes[j].visIdx]=1;
              }
          }
      }
     }else Port_GsMarker(0x7D04);}

    StgModel_SetDrawEnv();

    if (mdl->grp[0].count != 0) {
        prog = 0;
        Vu1Pkt_LoadProg4(((StgMView * __ptr32 __uptr )view)->mtx100);
        mats = mdl->grp[0].mats;
        Dma_AddZbuf(0xE0, 1);
        for (i = 0; i < mdl->grp[0].count; i++) { chain = 0; mesh = mats[i].meshes; for (j = 0; j < mats[i].count; j++) { if (vis[mesh[j].visIdx] != 0) { if (chain == 0) { StgModel_SetTexture(mats[i].tex); } chain = mesh[j].chain; td_group_call4(chain, mesh[j].visIdx, 0, mats[i].tex); } } }
        Dma_AddZbuf(0xE0, 0);
    }

    if (!(Battle_GetWork()->flags & 0x0080000000000000)) {
        Dma_AddZbuf(0xE0, 1);
        EftStageScroll_Draw();
        Dma_AddZbuf(0xE0, 0);
    }

    if (mdl->grp[1].count != 0) {
        if (prog != 0) {
            prog = 0;
            Vu1Pkt_LoadProg4(((StgMView * __ptr32 __uptr )view)->mtx100);
        }
        mats = mdl->grp[1].mats;
        Dma_AddZbuf(0xE0, 0);
        for (i = 0; i < mdl->grp[1].count; i++) { chain = 0; mesh = mats[i].meshes; for (j = 0; j < mats[i].count; j++) { if (vis[mesh[j].visIdx] != 0) { if (chain == 0) { StgModel_SetTexture(mats[i].tex); } chain = mesh[j].chain; td_group_call4(chain, mesh[j].visIdx, 1, mats[i].tex); } } }
    }

    StgModel_SetTestOpaque();

    if(Port_StoryCh9PodMatrix(&pod,&door))podStart=BtlStage_GetId()==26?449:448;


    if (mdl->grp[2].count != 0) {
        mtx = ((StgMView * __ptr32 __uptr )view)->mtx100;
        Vu1Pkt_LoadProg4(mtx);
        mats = mdl->grp[2].mats;
        for (i = 0; i < mdl->grp[2].count; i++) {
            chain = 0;
            mesh = mats[i].meshes;
            for (j = 0; j < mats[i].count; j++) {


                if(podStart>=0&&mesh[j].visIdx>=podStart&&mesh[j].visIdx<podStart+8)continue;

                if (vis[mesh[j].visIdx] == 0) {


                    extern int Port_TerrainActive(void);
                    if(!(mesh[j].visIdx<8192&&sTdVisible[mesh[j].visIdx]))

                    continue;
                }
                if (chain == 0) {
                    anim = mats[i].anim;
                    if (anim != 0) {
                        if ((anim->flags & 4) && !(Battle_GetWork()->flags & 0x100)) {

                            frames = anim->frames;
                            for (k = 0; k < anim->count; k++) {
                                if (frames[k] == (mats[i].cur & 0xFFFF7FFF)) {
                                    if ((u16)(anim->flags & 1)) {
                                        if (k == anim->count - 1) {
                                            mats[i].cur = frames[0];
                                        } else {
                                            mats[i].cur = frames[k + 1];
                                        }
                                    } else if (mats[i].cur & 0x8000) {
                                        if (k == 0) {
                                            mats[i].cur = frames[1];
                                        } else {
                                            mats[i].cur = (u16)frames[k - 1] | 0x8000;
                                        }
                                    } else {
                                        if (k == anim->count - 1) {
                                            mats[i].cur = (u16)frames[anim->count - 2] | 0x8000;
                                        } else {
                                            mats[i].cur = frames[k + 1];
                                        }
                                    }
                                    break;
                                }
                            }
                        }
                        StgModel_SetTexture(*(u8 * __ptr32 __uptr )&mats[i].cur);
                    } else {
                        StgModel_SetTexture(mats[i].tex);
                    }
                }
                chain = mesh[j].chain;
                if (mesh[j].prog != prog) {
                    switch (mesh[j].prog) {
                    case 0:
                        Vu1Pkt_LoadProg4(mtx);
                        break;
                    case 1:
                        break;
                    }
                    prog = mesh[j].prog;
                }
                if (mesh[j].prog == 0) {

                    td_group_call4(chain, mesh[j].visIdx, 2, mats[i].tex);



                }
            }
        }
    }



    if(podStart>=0){
        Mtx44 * __ptr32 __uptr current=0;
        mats=mdl->grp[2].mats;
        for(i=0;i<mdl->grp[2].count;i++){
            int set=0;
            mesh=mats[i].meshes;
            for(j=0;j<mats[i].count;j++){
                int offset=mesh[j].visIdx-podStart;
                Mtx44 * __ptr32 __uptr part;
                if(mesh[j].prog!=0||offset<0||offset>=8)continue;

                part=(offset<=1||offset>=6)?&door:&pod;
                if(part!=current){
                    Vu1Pkt_LoadProg4Prop(((StgMView* __ptr32 __uptr )view)->mtx100,part);
                    current=part;
                }
                if(!set){StgModel_SetTexture(mats[i].tex);set=1;}
                Vu1Pkt_CallProg4(mesh[j].chain);
            }
        }
        Vu1Pkt_LoadProg4(((StgMView* __ptr32 __uptr )view)->mtx100);
        prog=0;
    }

    StgModel_DrawAnims();

    if (BtlStage_GetId() == 8) {
        blend = StgModel_DrawDebris(0, vis);
    }

    if (BtlStage_GetId() != 5 && mdl->grp[3].count != 0) {
        blend = 1;
        Vu1Pkt_LoadProg4(((StgMView * __ptr32 __uptr )view)->mtx100);
        Dma_AddZbuf(0xE0, 1);
        Dma_AddFillRect(0x700, 0x720, 0x200, 0x1C0, 0);
        mats = mdl->grp[3].mats;
        StgModel_SetBlendEnv();
        Dma_AddZbuf(0xE0, 0);
        for (i = 0; i < mdl->grp[3].count; i++) { chain = 0; mesh = mats[i].meshes; for (j = 0; j < mats[i].count; j++) { if (vis[mesh[j].visIdx] != 0) { if (chain == 0) { StgModel_SetTexture(mats[i].tex); } chain = mesh[j].chain; td_group_call4(chain, mesh[j].visIdx, 3, mats[i].tex); } } }
        Dma_AddZbuf(0xE0, 0);
    }

    if (mdl->grp[4].count != 0) {
        blend = 1;
        Vu1Pkt_LoadProg4(((StgMView * __ptr32 __uptr )view)->mtx100);
        Dma_AddZbuf(0xE0, 1);
        Dma_AddFillRect(0x700, 0x720, 0x200, 0x1C0, 0);
        mats = mdl->grp[4].mats;
        Dma_AddZbuf(0xE0, 1);
        StgModel_SetBlendEnv();
        for (i = 0; i < mdl->grp[4].count; i++) { chain = 0; mesh = mats[i].meshes; for (j = 0; j < mats[i].count; j++) { if (vis[mesh[j].visIdx] != 0) { if (chain == 0) { StgModel_SetTexture(mats[i].tex); } chain = mesh[j].chain; td_group_call4(chain, mesh[j].visIdx, 4, mats[i].tex); } } }
        Dma_AddZbuf(0xE0, 0);
    }

    if (mdl->grp[5].count != 0) {
        blend = 1;
        Vu1Pkt_LoadProg4(((StgMView * __ptr32 __uptr )view)->mtx100);
        Dma_AddZbuf(0xE0, 1);
        Dma_AddFillRect(0x700, 0x720, 0x200, 0x1C0, 0);
        mats = mdl->grp[5].mats;
        StgModel_SetBlendEnv();
        for (i = 0; i < mdl->grp[5].count; i++) { chain = 0; mesh = mats[i].meshes; for (j = 0; j < mats[i].count; j++) { if (vis[mesh[j].visIdx] != 0) { if (chain == 0) { StgModel_SetTexture(mats[i].tex); } chain = mesh[j].chain; td_group_call4(chain, mesh[j].visIdx, 5, mats[i].tex); } } }
        Dma_AddZbuf(0xE0, 0);
    }

    if (BtlStage_GetId() != 8) {
        blend = StgModel_DrawDebris(blend, vis);
    }
    Dma_AddZbuf(0xE0, 0);
    if (blend != 0) {
        StgModel_SetDrawEnv();
    }
}


void StgModel_SetDrawEnv(void) {
    u32 pkt[40] = {
        0x10000009, 0, 0x10000000, 0x50000009,
        0x8008, 0x10000000, 0xE, 0,
        !(gGfx.frame & 1) ? 0x80070 : 0x80000, 0, 0x4C, 0,
        0x310000E0, 0, 0x4E, 0,
        0x44, 0, 0x42, 0,
        0x5001B, 0, 0x47, 0,
        0x60, 0, 0x14, 0,
        0, 0, 0x4A, 0,
        0, 0, 8, 0,
        1, 0, 0x46, 0,
    };

    Dma_AddData(pkt, 0xA0);
}


void StgModel_SetBlendEnv(void) {
    u32 pkt[20] = {
        0x10000004, 0, 0x10000000, 0x50000004,
        0x8003, 0x10000000, 0xE, 0,
        0x310000E0, 1, 0x4E, 0,
        0x54000, 0, 0x47, 0,
        1, 0, 0x4A, 0,
    };

    Dma_AddData(pkt, 0x50);
}


void StgModel_SetTestOpaque(void) {
    u32 pkt[12] = {
        0x10000002, 0, 0x10000000, 0x50000002,
        0x8001, 0x10000000, 0xE, 0,
        0x507FB, 0, 0x47, 0,
    };

    Dma_AddData(pkt, 0x30);
}


void StgModel_SetTestDebris(void) {
    u32 pkt[12] = {
        0x10000002, 0, 0x10000000, 0x50000002,
        0x8001, 0x10000000, 0xE, 0,
        0x51809, 0, 0x47, 0,
    };

    Dma_AddData(pkt, 0x30);
}


void StgModel_SetTestDefault(void) {
    u32 pkt[12] = {
        0x10000002, 0, 0x10000000, 0x50000002,
        0x8001, 0x10000000, 0xE, 0,
        0x5001B, 0, 0x47, 0,
    };

    Dma_AddData(pkt, 0x30);
}


void StgModel_SetAnimDrawEnv(void) {
    u32 pkt[40] = {
        0x10000009, 0, 0x10000000, 0x50000009,
        0x8008, 0x10000000, 0xE, 0,
        !(gGfx.frame & 1) ? 0x80070 : 0x80000, 0, 0x4C, 0,
        0x310000E0, 0, 0x4E, 0,
        0x44, 0, 0x42, 0,
        0x507FB, 0, 0x47, 0,
        0x60, 0, 0x14, 0,
        0, 0, 0x4A, 0,
        0, 0, 8, 0,
        1, 0, 0x46, 0,
    };

    Dma_AddData(pkt, 0xA0);
}


# 1 "port/include/mod_ground_materials.h" 1



typedef struct {int stage,count,material;unsigned signature;int tex[3];} GcGroundProfile;
static const GcGroundProfile sGcGroundProfiles[]={
{0,25,1,0xcfedc76bu,{8,7,13}},
{0,25,1,0x46eb7fa0u,{8,7,13}},
{1,28,3,0xb5a455d8u,{4,3,3}},
{1,28,3,0x301fb3e1u,{4,3,3}},
{2,41,7,0x312ecfb2u,{18,10,14}},
{2,39,7,0x2be9ab8bu,{18,10,14}},
{3,25,6,0xf246ac6du,{11,2,1}},
{3,22,6,0x2b3e216bu,{9,10,3}},
{4,106,2,0xa5e9b11du,{37,37,37}},
{4,103,2,0x4c6877f1u,{33,33,33}},
{5,70,2,0xf64dced8u,{10,10,10}},
{5,70,2,0x182c32aeu,{10,10,10}},
{6,53,1,0xac7a108au,{17,12,16}},
{6,53,1,0xa7c3e34cu,{17,12,16}},
{7,34,1,0x7ffa3a14u,{14,8,17}},
{7,32,1,0x3717761au,{14,8,17}},
{8,110,2,0x6d1a8d63u,{1,4,4}},
{8,110,2,0x11a96067u,{1,4,4}},
{9,61,2,0x3efc1230u,{0,33,32}},
{9,61,2,0x12bd2a0bu,{0,33,32}},
{10,54,1,0x3fc9ec89u,{21,18,4}},
{10,52,1,0x5072a47cu,{21,18,4}},
{11,33,1,0x282a9f66u,{2,1,5}},
{11,33,1,0xa043941cu,{5,2,32}},
{12,78,1,0x333abf19u,{2,38,30}},
{12,77,1,0x955c73c6u,{15,16,7}},
{13,32,7,0x6d9fe6a5u,{19,15,10}},
{13,32,7,0x2f128984u,{11,10,2}},
{14,25,4,0xac7019e2u,{10,2,2}},
{14,21,4,0xbc02b204u,{2,1,1}},
{15,18,2,0x8026306fu,{11,13,3}},
{15,18,2,0xb66fcdf8u,{11,13,3}},
{16,44,2,0xac1b38f1u,{25,25,25}},
{17,82,1,0x9a8d611au,{58,56,61}},
{17,82,1,0x9fd8f715u,{58,56,61}},
{18,28,2,0x2a3332bdu,{1,5,6}},
{18,28,2,0xffffecb4u,{1,5,6}},
{19,55,3,0x4065f7a8u,{3,1,1}},
{19,55,3,0xd2b75567u,{3,1,1}},
{20,51,1,0x1ebad928u,{17,18,17}},
{20,51,1,0x1c2b00dau,{8,23,8}},
{21,61,4,0xf9aa20f1u,{8,1,1}},
{21,61,4,0xa8c6321du,{8,1,1}},
{22,45,1,0x1669df9fu,{20,18,23}},
{22,44,1,0xc67e899bu,{20,18,23}},
{23,25,1,0x64674b3au,{16,1,18}},
{23,25,1,0x56761f82u,{16,1,18}},
{24,29,1,0xe9949f8eu,{15,7,16}},
{24,29,1,0xd8ec870cu,{15,7,16}},
{25,27,3,0x94baa3f0u,{4,3,3}},
{25,27,3,0x1bfd5443u,{4,3,3}},
{26,28,3,0x919be9f9u,{5,4,4}},
{26,28,3,0xadd3b2d3u,{5,4,4}},
{27,104,2,0xf53fa335u,{29,29,29}},
{27,102,2,0x9a8a7f92u,{33,33,33}},
{28,52,1,0xe1b33f5au,{16,8,4}},
{28,52,1,0x25ba51dfu,{16,8,4}},
{29,61,3,0x31ff93d2u,{12,13,12}},
{29,61,1,0xe790034au,{3,13,3}},
{30,61,1,0x1e12a9b0u,{3,13,3}},
{30,61,1,0x65c55040u,{3,13,3}},
{31,54,3,0x1ec178bau,{16,18,18}},
{31,54,3,0x4f0fd6c3u,{16,18,18}},
{32,61,3,0x5cdf65b9u,{10,12,12}},
{32,59,3,0xe1c65084u,{7,9,9}},
{33,106,3,0x7b6a84a1u,{6,2,2}},
{33,54,1,0x19d18674u,{21,18,4}},
{34,31,7,0x483749afu,{18,14,18}},
{34,31,7,0x3f8badd1u,{18,14,18}},
{39,16,6,0x29bdf925u,{12,12,12}},
{40,36,2,0xe59c6c4fu,{1,1,1}},

{-3,22,1,0x9735a2deu,{18,18,18}},
{-5,120,2,0x72ce29a1u,{119,119,119}},
{-4,19,6,0xb05a6c81u,{16,16,16}},
{42,26,1,0xa6cacb65u,{2,1,2}},
{42,27,1,0x26993820u,{2,1,2}},
{43,45,2,0x91a7ebf6u,{11,9,9}},

{44,240,8,0x62973829u,{0,0,0}},

{44,239,8,0x67d28536u,{0,0,0}},
{-2,24,2,0x0970a322u,{0,0,2}},
{-1,46,2,0x6fb04f1du,{2,2,7}},
{-1,46,2,0xd12a2a26u,{2,2,7}},
};
# 741 "/tmp/bt3/src/battle/stgm_a.c" 2
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_ImportedArena(int stage);
int PortStages_Count(void);
const char *PortStages_File(int stage);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);
int PortStages_IsOtherWorldTournament(int id);
int PortStages_GrandTournamentIsland(void);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 742 "/tmp/bt3/src/battle/stgm_a.c" 2
static TexFile* __ptr32 __uptr sGcProfileTex;static int sGcProfileStage=-1,sGcProfileCount;static const GcGroundProfile* __ptr32 __uptr sGcProfile;
void Port_GroundMaterialReset(void){sGcProfileTex=0;sGcProfileStage=-1;sGcProfileCount=0;sGcProfile=0;}
static u32 gc_material_mix(u32 h,u32 v){return (h^v)*16777619u;}
static u32 gc_material_signature(TexFile*t){u32 h=gc_material_mix(2166136261u,t->count);int i,j;
 for(i=0;i<t->count;i++){TexEntry* __ptr32 __uptr e=&t->ent[i];u8* __ptr32 __uptr p;
 h=gc_material_mix(h,e->pixSize);h=gc_material_mix(h,e->clutSize);h=gc_material_mix(h,e->tbpStep);h=gc_material_mix(h,e->cbpStep);h=gc_material_mix(h,e->pixBlt);h=gc_material_mix(h,e->clutBlt);h=gc_material_mix(h,(u32)e->tex0);h=gc_material_mix(h,(u32)(e->tex0>>32));
 if(e->clutOfs&&e->clut&&e->clutSize>=0x70){p=(u8* __ptr32 __uptr )e->clut+0x60;for(j=0;j<4;j++)h=gc_material_mix(h,(u32)p[j*4]|((u32)p[j*4+1]<<8)|((u32)p[j*4+2]<<16)|((u32)p[j*4+3]<<24));}
 if(e->pixOfs&&e->pix&&e->pixSize>=0x70){p=(u8* __ptr32 __uptr )e->pix+0x60;for(j=0;j<4;j++)h=gc_material_mix(h,(u32)p[j*4]|((u32)p[j*4+1]<<8)|((u32)p[j*4+2]<<16)|((u32)p[j*4+3]<<24));}
 }return h;
}
static const GcGroundProfile*gc_material_profile(int stage){TexFile* __ptr32 __uptr t;u32 sig;int i,arena;extern void Port_GroundTrace(const char*,int,int,int,int);
 if(!gBtlStage||(gBtlStage->flags&1)||!gBtlStage->tex||!gBtlStage->tex->ent)return 0;
 t=gBtlStage->tex;if(t->count<1||t->count>255)return 0;
 if(sGcProfileTex==t&&sGcProfileStage==stage&&sGcProfileCount==t->count)return sGcProfile;
 sGcProfileTex=t;sGcProfileStage=stage;sGcProfileCount=t->count;sGcProfile=0;sig=gc_material_signature(t);arena=PortStages_ImportedArena(stage);
 for(i=0;i<sizeof(sGcGroundProfiles)/sizeof(sGcGroundProfiles[0]);i++){const GcGroundProfile* __ptr32 __uptr p=&sGcGroundProfiles[i];if((p->stage==stage||(arena&&p->stage==-arena))&&p->count==t->count&&p->signature==sig){sGcProfile=p;break;}}
 Port_GroundTrace("profile(stage,count,signature,materialMinus1Unsupported)",stage,t->count,(int)sig,sGcProfile?sGcProfile->material:-1);return sGcProfile;
}
int Port_GroundStageMaterial(int stage){const GcGroundProfile* __ptr32 __uptr p=gc_material_profile(stage);return p?p->material:-1;}
void *Port_GroundStageTexture(s32 stage,s32 kind){const GcGroundProfile* __ptr32 __uptr p=gc_material_profile(stage);TexEntry* __ptr32 __uptr e;int index;
 if(!p||kind<0||kind>2)return 0;index=p->tex[kind];if(index<0||index>=p->count)return 0;
 e=&gBtlStage->tex->ent[index];if(!e->pix||!e->pixOfs||e->pixSize<=0||e->tbpStep<=0||e->tbpStep>1024||e->cbpStep<0||e->cbpStep>16)return 0;return e;
}
