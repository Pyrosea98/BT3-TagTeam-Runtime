# 1 "/src/src/sys/gfxm_e.c"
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
# 1 "/src/src/sys/gfxm_e.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_e.c" 2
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
# 3 "/src/src/sys/gfxm_e.c" 2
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
# 4 "/src/src/sys/gfxm_e.c" 2
# 1 "include/sys/gfxm_e.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_e.h" 2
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
# 6 "include/sys/gfxm_e.h" 2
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
# 7 "include/sys/gfxm_e.h" 2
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
# 8 "include/sys/gfxm_e.h" 2
# 30 "include/sys/gfxm_e.h"
typedef struct ObjMdlFile {
               u8 unk00[0xC];
               u32 flags : 31;
               u32 bound : 1;
               u8 unk10[0x18];
               s32 alphaRow;
               u8 alpha[16];
               u8 unk3C[0x12];
               u8 texFirst;
               u8 texCount;
               u8 unk50[4];
               u8 texNoAlpha;
               u8 unk55[3];
               s32 tbp;
               s32 cbp;
               s32 cbp2;
               s32 tbp2;
               s32 unk68;
               s32 meshOfs;
} ObjMdlFile;


typedef struct ObjMdlMesh {
               s32 next;
               u16 unk04;
               u16 last;
               u16 enabled;
               u16 node;
               u8 unk0C[0x54];
               u32 vif[1];
} ObjMdlMesh;


typedef struct ObjMdl {
               ObjMdlFile * __ptr32 __uptr file;
               TexFile * __ptr32 __uptr texFile;
               u8 unk08[0x20];
               ObjMdlFile * __ptr32 __uptr model;
               ObjMdlMesh * __ptr32 __uptr meshes;
               TexFile * __ptr32 __uptr tex;
               u8 unk34[0x10];
               u32 * __ptr32 __uptr extra[8];
} ObjMdl;


typedef struct ObjMdlPart {
               SListNode link;
               s32 unk04;
               s32 node;
               u8 active;
} ObjMdlPart;


typedef struct ColBoxE {
               f32 min[3];
               f32 max[3];
} ColBoxE;


typedef struct ObjShadowXf {
               u8 unk00[0x20];
               Vec4 pos;
               u8 unk30[0xA4];
               s32 zone;
               u8 unkD8[0x18];
} ObjShadowXf;


typedef struct ObjShadowView {
               u8 unk00[0x30];
               Vec4 color;
} ObjShadowView;

struct ObjShadow;


typedef struct ObjMdlObj {
                 s32 type;
                 s32 ready;
                 u8 unk08[0xC];
                 void * __ptr32 __uptr res;
                 ObjMdl mdl;
                 u8 unk7C[0x8D4];
                 ObjShadowXf xf;
                 u32 flags;
                 u8 unkA44[0xAC];
                 ObjShadowView * __ptr32 __uptr view;
                 ColBoxE box;
                 u8 unkB0C[0x254];
                 struct {
                    SList list;
                    ObjMdlPart * __ptr32 __uptr first[162];
    } parts;
                 f32 scale;
                 u8 unkFF8[0x670];
                 struct ObjShadow * __ptr32 __uptr shadow;
                 s32 unk166C;
} ObjMdlObj;


typedef struct ObjShadowWork {
               u32 * __ptr32 __uptr pkt[2];
               f32 size;
               s32 flip;
               Vec4 target;
               Vec4 eye;
               Vec4 scale;
               Mtx44 view;
               Mtx44 proj;
} ObjShadowWork;


typedef struct ObjShadowTri {
               Vec4 v[3];
               Vec4 normal;
} ObjShadowTri;






typedef struct ObjShadow {
                 SListNode link;
                 u8 unk04[0xC];
                 ObjShadowTri tris[0x80];
                 u32 count;
                 s32 unk2014;
                 f32 alpha;
                 s32 unk201C;
                 Vec4 light;
                 ObjShadowWork * __ptr32 __uptr work;
                 u8 unk2034[0xC];
} ObjShadow;

typedef struct ObjShadowPool {
                 ObjShadow nodes[5];
                 SList free;
                 s32 pad;
} ObjShadowPool;


typedef struct StgOctNode {
               s32 * __ptr32 __uptr unk00;
               struct StgOctNode * __ptr32 __uptr child[2][2][2];
               u8 unk24[0x14];
               s32 count;
               s32 * __ptr32 __uptr * __ptr32 __uptr list;
} StgOctNode;


typedef struct StgRelocTimer {
               s32 unk00;
               void * __ptr32 __uptr ptr;
               s32 unk08[2];
} StgRelocTimer;

typedef struct StgRelocA2 {
               s32 unk00[2];
               void * __ptr32 __uptr ptr8;
               void * __ptr32 __uptr ptrC;
} StgRelocA2;

typedef struct StgRelocA1 {
               u16 unk00;
               u16 count;
               StgRelocA2 * __ptr32 __uptr items;
               void * __ptr32 __uptr opt;
               s32 unk0C;
} StgRelocA1;

typedef struct StgRelocA {
               u16 unk00;
               u16 count;
               StgRelocA1 * __ptr32 __uptr items;
} StgRelocA;

typedef struct StgRelocB1 {
               u16 count;
               u16 unk02;
               void * __ptr32 __uptr * __ptr32 __uptr list;
               void * __ptr32 __uptr opt;
               u8 unk0C[0x14];
} StgRelocB1;

typedef struct StgRelocB {
               u32 count;
               StgRelocB1 * __ptr32 __uptr items;
} StgRelocB;

typedef struct StgRelocC {
               u8 unk00[0x44];
               void * __ptr32 __uptr ptr44;
               u8 unk48[8];
} StgRelocC;

typedef struct StgRelocD1 {
               s32 unk00[2];
               void * __ptr32 __uptr ptr8;
               s32 unk0C;
} StgRelocD1;

typedef struct StgRelocD {
               s32 unk00;
               void * __ptr32 __uptr ptr04;
               s32 unk08;
               void * __ptr32 __uptr ptr0C;
               void * __ptr32 __uptr ptr10;
               s32 count;
               StgRelocD1 * __ptr32 __uptr items;
               u8 unk1C[0x24];
} StgRelocD;

typedef struct StgRelocE {
               u8 unk00[0xC];
               void * __ptr32 __uptr ptr0C[2];
               void * __ptr32 __uptr ptr14[2];
               void * __ptr32 __uptr ptr1C[2];
               u32 count;
               void * __ptr32 __uptr * __ptr32 __uptr list;
               u8 unk2C[0x24];
} StgRelocE;


typedef struct StgRelocHdr {
               u8 unk00[0x10];
               u32 timerCount;
               StgRelocTimer * __ptr32 __uptr timers;
               u32 aCount;
               StgRelocA * __ptr32 __uptr a;
               u32 bCount;
               StgRelocB * __ptr32 __uptr b;
               s32 unk28;
               void * __ptr32 __uptr unk2C;
               u32 cCount;
               StgRelocC * __ptr32 __uptr c;
               u32 dCount;
               StgRelocD * __ptr32 __uptr d;
               void * __ptr32 __uptr unk40;
               u32 eCount;
               StgRelocE * __ptr32 __uptr e;
               s32 unk4C;
               StgOctNode * __ptr32 __uptr tree;
               s32 texOfs;
               TexFile * __ptr32 __uptr tex;
               s32 * __ptr32 __uptr base;
} StgRelocHdr;

void ObjGs_AddFrameMaskOpaque(u32 mask);
void ObjGs_AddFrameMaskBlend(u32 mask);
void ObjGs_AddFlatShadowEnv(void);
void ObjGs_AddShadowTexEnv(s32 tbp, s32 tbw);
void ObjGs_AddDefaultEnv(void);

s32 ObjShadow_CalcPacketWords(s32 count);
s32 ObjShadow_BuildPacket(u32 *pkt, s32 count, ObjShadowTri *tris, f32 *color);
void ObjShadow_MakePlaneMtx(Mtx44 *out, Vec4 *plane, Vec4 *light, f32 bias);
f32 ObjShadow_CalcScreenDist(Vec4 *a, Vec4 *b, f32 size, f32 half);
void ObjShadow_AddTargetEnv(void);
void ObjShadow_ResetEnv(void);
void ObjShadow_Alloc(ObjMdlObj *obj);
void ObjShadow_Free(ObjMdlObj *obj);
void ObjShadow_InitPool(void);
void ObjShadow_TermPool(void);

void MdlTex_RebaseChain(s32 single, void *chain, s32 tbp, s32 cbp, s32 tbp2, s32 cbp2, u32 minTbp, u32 minCbp);

void StgOctree_Relocate(StgOctNode *node, s32 *base);
void BtlStage_Relocate(s32 *base);
# 5 "/src/src/sys/gfxm_e.c" 2
# 22 "/src/src/sys/gfxm_e.c"
void ObjGs_AddFrameMaskOpaque(u32 mask) {
    u32 pkt[20] = {
        0x10000000 | 4, 0, 0x10000000, 0x50000000 | 4,
        0x8000 | 3, 0x10000000, 0xE, 0,
        ((u64)((gGfx.frame & 1) ? 0 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(mask | 0xFF000000) << 32)), ((u64)((gGfx.frame & 1) ? 0 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(mask | 0xFF000000) << 32)) >> 32, 0x4C, 0,
        0x44, 0, 0x42, 0,
        0x50000, 0, 0x47, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void ObjGs_AddFrameMaskBlend(u32 mask) {
    u32 pkt[20] = {
        0x10000000 | 4, 0, 0x10000000, 0x50000000 | 4,
        0x8000 | 3, 0x10000000, 0xE, 0,
        ((u64)((gGfx.frame & 1) ? 0 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(mask) << 32)), ((u64)((gGfx.frame & 1) ? 0 : 0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(mask) << 32)) >> 32, 0x4C, 0,
        0x64, 0x80, 0x42, 0,
        0x50000, 0, 0x47, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void ObjGs_AddFlatShadowEnv(void) {
    u32 pkt[32] = {
        0x10000000 | 7, 0, 0x10000000, 0x50000000 | 7,
        0x8000 | 6, 0x10000000, 0xE, 0,
        0x310000E0, 1, 0x4E, 0,
        0x54000, 0, 0x47, 0,
        1, 0, 0x4A, 0,
        0x64, 0x46, 0x42, 0,
        0, 0, 0x1A, 0,
        0x48, 0, 0x1B, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}






void ObjGs_AddShadowTexEnv(s32 tbp, s32 tbw) {
    u32 pkt[48] = {
        0x10000000 | 11, 0, 0x10000000, 0x50000000 | 11,
        0x8000 | 10, 0x10000000, 0xE, 0,
        !(gGfx.frame & 1) ? 0x80070 : 0x80000, 0, 0x4C, 0,
        0x310000E0, 1, 0x4E, 0,
        0x44, 0x80, 0x42, 0,
        0x5400F, 0, 0x47, 0,
        0, 0, 0x14, 0,
        1, 0, 0x4A, 0,
        5, 0, 0x08, 0,
        1, 0, 0x46, 0,
        0x8080, 0x80, 0x3B, 0,
        ((u64)(tbp) | ((u64)(tbw) << 14) | ((u64)0xC402 << 19)), ((u64)(tbp) | ((u64)(tbw) << 14) | ((u64)0xC402 << 19)) >> 32, 0x06, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void ObjGs_AddDefaultEnv(void) {
    u32 pkt[52] = {
        0x10000000 | 12, 0, 0x10000000, 0x50000000 | 12,
        0x8000 | 11, 0x10000000, 0xE, 0,
        !(gGfx.frame & 1) ? 0x80070 : 0x80000, 0, 0x4C, 0,
        0x310000E0, 0, 0x4E, 0,
        0x44, 0, 0x42, 0,
        0x50000, 0, 0x47, 0,
        0x60, 0, 0x14, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x08, 0,
        1, 0, 0x46, 0,
        0x80808080, 0x3F800000, 0x01, 0,
        1, 0, 0x1A, 0,
        0x7000, 0x7200, 0x18, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}
