# 1 "/tmp/mega-install13/src/sys/gfxm_d_b.c"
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
# 1 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2
# 16 "/tmp/mega-install13/src/sys/gfxm_d_b.c"
# 1 "include/sys/gfx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx.h" 2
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
# 6 "include/sys/gfx.h" 2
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
# 17 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2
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
# 18 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2
# 1 "include/battle/btl_obj.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_obj.h" 2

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
# 7 "include/battle/btl_obj.h" 2
# 66 "include/battle/btl_obj.h"
typedef struct BtlObjFlagBits {
    u32 bit0 : 1;
    u32 visible : 1;
    u32 bit2 : 1;
    u32 fade : 1;
    u32 bits4 : 12;
    u32 colorStage : 1;
    u32 colorA : 1;
    u32 colorB : 1;
    u32 black : 1;
    u32 pass1 : 1;
    u32 pass2 : 1;
    u32 colorC : 1;
    u32 bit23 : 1;
    u32 bit24 : 1;
    u32 checkNear : 1;
    u32 bits26 : 6;
} __attribute__((aligned(8))) BtlObjFlagBits;


typedef struct BtlObjBound {
               s32 next;
               u16 unk04;
               u16 last;
               u16 enabled;
               u16 node;
               s32 unk0C;
               Vec4 unk10;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 center;
               Vec4 extent;
} BtlObjBound;


typedef struct BtlObjModel {
               u8 unk00[0xC];
               u32 flags;
               f32 fadeNear;
               f32 fadeFar;
               u8 unk18[0x10];
               s32 alphaRow;
               u8 alpha[16];
} BtlObjModel;



typedef struct BtlObjVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) BtlObjVec;


typedef struct BtlObjBox {
               f32 min[3];
               f32 max[3];
} BtlObjBox;


typedef struct BtlObjBox8 {
               f32 min[3];
               f32 max[3];
} __attribute__((aligned(8))) BtlObjBox8;


typedef struct BtlObjView {
               u32 flags;
               u8 unk04[0x1C];
               Vec4 color;
               u8 unk30[0x10];
               f32 fade;
               f32 dist;
               u8 unk48[8];
} BtlObjView;


typedef struct BtlObjPart {
               u8 unk00[8];
               s32 unk08;
               u8 active;
               u8 unk0D[3];
               Mtx44 mtx;
} BtlObjPart;


typedef struct BtlObjMdl {
               u8 unk00[0x28];
               BtlObjModel * __ptr32 __uptr model;
               BtlObjBound * __ptr32 __uptr bounds;
               u8 unk30[0x68];
               void * __ptr32 __uptr * __ptr32 __uptr anims;
} BtlObjMdl;


typedef struct BtlObjState {
               u32 flags;
               u32 viewFlags;
               u8 unk08[8];
               BtlObjView views[2];
               BtlObjView * __ptr32 __uptr view;
               BtlObjBox box;
               u8 unkCC[0x10];
               f32 unkDC;
               u8 alpha[16];
               u8 alphaAdd;
               u8 unkF1[3];
} BtlObjState;


typedef struct BtlObjBody {
               u8 unk00[0x70];
               BtlObjBox8 box;
               u8 unk88[0x1C];
               f32 scale;
} BtlObjBody;


typedef struct BtlObj {
                 s32 type;
                 s32 unk04;
                 s32 active;
                 s32 chara;
                 s32 id;
                 s32 unk14;
                 BtlObjMdl mdl;
                 u8 unkB4[0x98C];
                 BtlObjState state;
                 u8 unkB34[0x13C];
                 s32 noAnim;
                 u8 unkC74[0x2DC];
                 BtlObjBody body;
                 u8 unkFF8[0x668];
                 u8 * __ptr32 __uptr charaWork;
                 u8 unk1664[0xC];
} BtlObj;


typedef struct BtlResFile {
               void * __ptr32 __uptr buf;
               s32 size;
               s32 id;
               void * __ptr32 __uptr orig;
} BtlResFile;


typedef struct BtlResSlot {
               BtlResFile file[3];
               u32 flags;
               s32 number;
} BtlResSlot;
# 236 "include/battle/btl_obj.h"
typedef struct BtlResWork {
                BtlResSlot slots[24];
                BtlResSlot fixed[2];
                BtlResFile spare[3];
                BtlResFile * __ptr32 __uptr next;
                s32 pending;
                s32 prealloc;
} BtlResWork;


typedef struct BtlObjNode {
               ListNode link;
               s32 id;
               s32 unk0C;
               BtlObj obj;
} BtlObjNode;


typedef struct BtlObjTable {
                  BtlObjNode objs[32];
                  List freeObjs;
                  List usedObjs;
                  u8 unk10E18[0x28];





                  u8 charaWork[3][0x1A0C0];



                  s32 unk44FC0;
                  f32 unk44FC4;
                  u8 unk44FC8[0x38];
} BtlObjTable;


typedef struct BtlObjPoolE0 {
               SListNode link;
               u8 unk04[0x8C];
               Vec4 unk90;
               Vec4 unkA0;
               u8 unkB0[0x30];
} BtlObjPoolE0;

typedef struct BtlObjPoolE0Work {
                  BtlObjPoolE0 nodes[512];
                  SList free;
                  s32 pad;
} BtlObjPoolE0Work;

typedef struct BtlObjPool70 {
               SListNode link;
               u8 unk04[0x6C];
} BtlObjPool70;

typedef struct BtlObjPool70Work {
                BtlObjPool70 nodes[4];
                SList free;
                s32 pad;
} BtlObjPool70Work;


typedef struct BtlObjPool3Work {
                 u8 nodes[0xA140];
                 SList free;
                 s32 pad;
} BtlObjPool3Work;


typedef struct BtlObjLight {
               Vec4 dir;
               Vec4 half;
               Vec4 color;
               void * __ptr32 __uptr res;
               u8 unk34[0xC];
} BtlObjLight;


typedef struct BtlObjDrawList {
               BtlObj * __ptr32 __uptr objs[32];
               s32 count;
} BtlObjDrawList;


typedef struct BtlObjVis {
               u32 flags;
               u32 allocBits;

               s32 viewCount;
               void * __ptr32 __uptr views[2];
               BtlObjDrawList lists[2];
} BtlObjVis;


typedef struct BtlObjWork {
                  BtlObjTable table;
                  BtlObjPoolE0Work poolE0;
                  BtlObjPool70Work pool70;
                  BtlObjPool3Work pool3;
                  BtlObjLight light;
                  BtlObjVis vis;
                  BtlResWork res;
                  u8 pad[8];
} BtlObjWork;

extern BtlObjWork * __ptr32 __uptr gBtlObjWork;
extern BtlObj * __ptr32 __uptr gBtlObjTbl[32];

void BtlObj_InitNop(void);
void BtlObj_TermNop(void);
void BtlObj_RebuildTable(void);

BtlObjVis *BtlObjVis_Get(void);
void BtlObjVis_Clear(void);
s32 BtlObjVis_AllocBit(s32 bit);
void BtlObjVis_FreeBit(s32 bit);
s32 BtlObjVis_AllocFreeBit(void);
s32 BtlObjVis_GetViewCount(void);
s32 BtlObjVis_TestFlags(u32 mask);
BtlObjDrawList *BtlObjVis_GetList(s32 view);
void *BtlObjVis_GetView(s32 view);

BtlObjLight *BtlObjLight_Get(void);
void BtlObjLight_Init(void);
void BtlObjLight_SetDir(Vec4 *dir);
void BtlObjLight_GetDir(Vec4 *out);
void BtlObjLight_GetHalf(Vec4 *out);
void BtlObjLight_SetColor(Vec4 *color);
void BtlObjLight_GetColor(Vec4 *out);
void BtlObjLight_FindRes0(void);
void BtlObjLight_FindRes1(s32 key);

BtlObjPoolE0Work *BtlObjPoolE0_Get(void);
void BtlObjPoolE0_Init(void);
BtlObjPoolE0 *BtlObjPoolE0_Alloc(void);
s32 BtlObjPoolE0_FreeList(SList *list);
s32 BtlObjPoolE0_GetFreeCount(void);

BtlObjPool70Work *BtlObjPool70_Get(void);
void BtlObjPool70_Init(void);
BtlObjPool70 *BtlObjPool70_Alloc(void);
s32 BtlObjPool70_Free(BtlObjPool70 *node);
s32 BtlObjPool70_GetFreeCount(void);

BtlObjPool3Work *BtlObjPool3_Get(void);
SListNode *BtlObjPool3_Alloc(void);
s32 BtlObjPool3_Free(SListNode *node);
s32 BtlObjPool3_GetFreeCount(void);

BtlObjTable *BtlObj_GetTable(void);
List *BtlObj_GetUsedList(void);
void BtlObj_InitTable(void);
f32 BtlObj_GetUnk44FC4(void);
void BtlObj_SetUnk44FC4(f32 value);
s32 BtlObj_GetCount(void);
s32 BtlObj_AllocId(void);
s32 BtlObj_FreeId(s32 id);
BtlObj *BtlObj_Get(s32 id);
u8 *BtlObj_GetCharaWork(u32 id);
void BtlObj_Setup(BtlObj *obj, s32 type, BtlResSlot *res, s32 id, s32 active);
s32 BtlObj_Create(s32 type, BtlResSlot *res, s32 active);
s32 BtlObj_Destroy(s32 id);
s32 BtlObj_CreateChara(s32 slot);
void BtlObj_Rebind(s32 id, s32 slot);
BtlResWork *BtlRes_GetWork(void);
s32 BtlObj_RequestCharaModel(s32 side, s32 chara, s32 costume, s32 variant);
BtlObjWork *BtlObj_GetWork(void);
s32 BtlObj_IsInit(void);
void BtlRes_CommitReloadEx(void);
void BtlObj_Init(s32 prealloc);
void BtlObj_Term(void);

void BtlObj_UpdateBounds(BtlObj *obj, BtlObjState *state);
void BtlObj_CalcViewDist(BtlObjState *state, BtlObjView *view);
void BtlObjView_SetFade(BtlObjView *view, f32 nearDist, f32 farDist);
void BtlObj_UpdateAlpha(BtlObj *obj);
void BtlObj_CalcViewColor(BtlObj *obj, BtlObjView *view);
s32 BtlObj_IsOffscreen(BtlObj *obj);
void BtlObj_UpdateView(BtlObj *obj);
void BtlObj_BuildDrawList(BtlObjDrawList *list, s32 view);
void BtlObj_UpdateAll(void);
void BtlObj_UpdateVisibility(s32 view);
void BtlObj_FinishVisibility(s32 split);
void BtlObj_FillAlphaRow(u8 *table, BtlObj *obj);
void BtlObj_InitDraw(void);
void BtlObj_TermDraw(void);
void BtlObj_BeginDraw(void);
void BtlObj_UploadAlphaTable(void);

BtlResSlot *BtlRes_AllocFixed(void);
BtlResSlot *BtlRes_AllocSlot(void);
BtlResSlot *BtlRes_FindSlot(s32 number);
void BtlRes_CopyFile(BtlResFile *dst, BtlResFile *src);
void BtlRes_SwapFile(BtlResFile *a, BtlResFile *b);
void BtlRes_SetFileId(BtlResFile *file, s32 id);
void BtlRes_SetIds(BtlResSlot *slot, s32 model, s32 anim0, s32 anim1);
s32 BtlRes_FreeFile(BtlResFile *file);
void BtlRes_LoadFile(BtlResFile *file, s32 fromHeap);
void BtlRes_CommitReload(void);
void BtlRes_Init(s32 prealloc);
void BtlRes_Term(void);
s32 BtlRes_Request(s32 fixed, s32 model, s32 anim0, s32 anim1);
void BtlRes_Free(s32 number);
BtlResSlot *BtlRes_GetSlot(s32 number);
void BtlRes_Reload(s32 number, s32 model, s32 anim0, s32 anim1);
void BtlRes_CommitReload2(void);
void BtlRes_LoadSingle(s32 fromHeap, BtlResSlot *slot, s32 model);
void BtlRes_FreeSingle(BtlResSlot *slot);
# 19 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2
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
# 20 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2


# 1 "/tmp/mega-install13/src/sys/mod_dummy.inc" 1



extern int Port_DummyActor(int);
extern int Port_ViewerMannequin(void *);
extern int Port_RagdollFighter(int,int*,int*,int*,int*);
extern void BtlObjDraw_SetEnv(void);
static int manActor(BtlObj *obj){
 int i,a,b,h,m;
 if(Port_ViewerMannequin(obj))return 1;
 for(i=0;i<16;i++)if(Port_DummyActor(i)&&Port_RagdollFighter(i,&a,&b,&h,&m))
  if((a>=0&&BtlObj_Get(a)==obj)||(b>=0&&BtlObj_Get(b)==obj))return 1;
 return 0;
}
typedef struct {float x,y,z;} ManPt;
static ManPt ma(ManPt a,ManPt b,float k){ManPt c={a.x+k*b.x,a.y+k*b.y,a.z+k*b.z};return c;}
static ManPt md(ManPt a,ManPt b){return ma(a,b,-1);}
static ManPt mc(ManPt a,ManPt b){
 ManPt c={a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x};return c;
}
extern float Port_sqrtf(float);
static float ml(ManPt a){return Port_sqrtf(a.x*a.x+a.y*a.y+a.z*a.z);}
static ManPt mu(ManPt a){float k=1/(ml(a)+0x8637bdp-43f);ManPt c={a.x*k,a.y*k,a.z*k};return c;}
static u64 manProject(View *v,ManPt a){
 float * __ptr32 __uptr p=(float* __ptr32 __uptr )&v->world2screen,d[4];int i;
 for(i=0;i<4;i++)d[i]=p[i]*a.x+p[i+4]*a.y+p[i+8]*a.z+p[i+12];
 if(!(d[3]>0x83126ep-33f))return 0;
 float x=d[0]*16/d[3],y=d[1]*16/d[3],z=d[2]/d[3];
 if(!(x>0&&x<65535&&y>0&&y<65535&&z>0&&z<16777216))return 0;
 return (u32)x|((u64)(u32)y<<16)|((u64)(u32)z<<32);
}
static u64 *manTri(u64 *p,u64 a,u64 b,u64 c,u32 color){
 if(a&&b&&c){
  *p++=0x3f80000080000000ULL|color;*p++=a;*p++=b;*p++=c;
 }
 return p;
}
static u64 *manWood(u64 *p,View *view,ManPt a,ManPt b,float r,float t,int material){
 static const float cs[]={1,0xb504f6p-24f,0,(-0xb504f6p-24f),-1,(-0xb504f6p-24f),0,0xb504f6p-24f};

 static const u32 tones[][4]={{0x285798,0x4789ca,0x68ade7,0x94d5ff},{0x162038,0x213359,0x374776,0x526394},{0x212580,0x282bc5,0x313bea,0x5166ff},{0x9dc5df,0xb9ddff,0xddefff,0xf6ffff}};
 ManPt n=mu(md(b,a)),axis={0,0,1};
 if(n.z>0xe8f5c2p-24f||n.z<(-0xe8f5c2p-24f)){axis.y=1;axis.z=0;}
 ManPt u=mu(mc(n,axis)),v=mc(n,u);
 u64 x[8],y[8],l=manProject(view,a),h=manProject(view,b);int i,shade[8];
 for(i=0;i<8;i++){
  ManPt zero={0,0,0},w=({ __auto_type __r2l1 = (cs[(i+6)%8]); __auto_type __r2l2 = (v); __auto_type __r2l3 = (ma(zero,u,cs[i])); ma(__r2l3, __r2l2, __r2l1); });
  float light=-w.y-0xe66666p-25f*w.x+0xccccccp-26f*w.z;
  shade[i]=light>0xa66666p-24f?3:light>0?2:light>(-0x999999p-24f)?1:0;
  x[i]=({ __auto_type __r2l4 = (ma(a,w,r)); __auto_type __r2l5 = (view); manProject(__r2l5, __r2l4); });y[i]=({ __auto_type __r2l6 = (ma(b,w,t)); __auto_type __r2l7 = (view); manProject(__r2l7, __r2l6); });
 }
 for(i=0;i<8;i++){
  int j=(i+1)%8;u32 col=tones[material][shade[i]];
  p=manTri(p,x[i],y[i],y[j],col);p=manTri(p,x[i],x[j],y[j],col);
  p=manTri(p,x[i],x[j],l,tones[material][0]);p=manTri(p,y[i],y[j],h,tones[material][2]);
 }
 return p;
}
static int manDraw(BtlObj *obj,View *v){
 static const int ids[]={9,10,11,13,14,15,17,19,20,21,33,34,35};
 ManPt q[36];int i;u64 * __ptr32 __uptr start,* __ptr32 __uptr p;
 for(i=0;i<13;i++){
  extern int BtlObj_HasNode(BtlObj*,int);
  extern u8 *BtlObj_GetNode(BtlObj*,int);
  int id=ids[i];u8 * __ptr32 __uptr node=BtlObj_HasNode(obj,id)?BtlObj_GetNode(obj,id):0;
  if(!node)return 0;
  q[id]=*(ManPt* __ptr32 __uptr )(node+0x40);
 }
 ManPt hip=({ __auto_type __r2l8 = (0x800000p-24f); __auto_type __r2l9 = (md(q[13],q[9])); __auto_type __r2l10 = (q[9]); ma(__r2l10, __r2l9, __r2l8); }),neck=({ __auto_type __r2l11 = (0x800000p-24f); __auto_type __r2l12 = (md(q[33],q[19])); __auto_type __r2l13 = (q[19]); ma(__r2l13, __r2l12, __r2l11); });
 float size=ml(md(neck,hip));
 if(!(size>0x83126ep-33f&&size<10000))return 0;
 ManPt up=mu(md(neck,hip)),side=mu(md(q[33],q[19])),front=mu(mc(side,up));
 ManPt mid=ma(hip,up,0x8f5c28p-25f*size),top=ma(neck,up,0xccccccp-27f*size);
 BtlObjDraw_SetEnv();
 start=Dma_BeginDirect();

 start[0]=0x1000000000000001ULL;start[1]=14;
 start[2]=3;start[3]=0;
 start+=4;p=start+2;

 p=({ __auto_type __r2l14 = (size*0x800000p-25f); __auto_type __r2l15 = (size*0xa3d70ap-25f); __auto_type __r2l16 = (mid); __auto_type __r2l17 = (ma(hip,up,-0x999999p-26f*size)); __auto_type __r2l18 = (v); __auto_type __r2l19 = (p); manWood(__r2l19, __r2l18, __r2l17, __r2l16, __r2l15, __r2l14, 0); });
 p=manWood(p,v,mid,top,size*0xf5c28fp-26f,size*0xc7ae14p-25f,0);
 p=({ __auto_type __r2l20 = (size*0x947ae1p-25f); __auto_type __r2l21 = (size*0x947ae1p-25f); __auto_type __r2l22 = (ma(mid,up,0xe147aep-28f*size)); __auto_type __r2l23 = (ma(mid,up,-0xccccccp-27f*size)); __auto_type __r2l24 = (v); __auto_type __r2l25 = (p); manWood(__r2l25, __r2l24, __r2l23, __r2l22, __r2l21, __r2l20, 2); });
 p=({ __auto_type __r2l26 = (size*0x8f5c28p-26f); __auto_type __r2l27 = (size*0x8f5c28p-26f); __auto_type __r2l28 = (ma(top,up,0xb851ebp-26f*size)); __auto_type __r2l29 = (top); __auto_type __r2l30 = (v); __auto_type __r2l31 = (p); manWood(__r2l31, __r2l30, __r2l29, __r2l28, __r2l27, __r2l26, 1); });
 ManPt jaw=ma(top,up,0xeb851ep-27f*size);
 p=({ __auto_type __r2l32 = (size*0xe76c8bp-26f); __auto_type __r2l33 = (size*0xb851ebp-26f); __auto_type __r2l34 = (ma(jaw,up,0xae147ap-25f*size)); __auto_type __r2l35 = (jaw); __auto_type __r2l36 = (v); __auto_type __r2l37 = (p); manWood(__r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, 0); });
 p=({ __auto_type __r2l38 = (size*0x8f5c28p-26f); __auto_type __r2l39 = (size*0xe76c8bp-26f); __auto_type __r2l40 = (ma(jaw,up,0xd58106p-25f*size)); __auto_type __r2l41 = (ma(jaw,up,0xae147ap-25f*size)); __auto_type __r2l42 = (v); __auto_type __r2l43 = (p); manWood(__r2l43, __r2l42, __r2l41, __r2l40, __r2l39, __r2l38, 0); });
 for(i=0;i<4;i++){
  int j=ids[i<2?3*i:7+3*(i-2)];
  ManPt a=q[j],b=q[j+1],c=q[j+2],d=mu(md(c,b));
  float f=i<2?0x9eb851p-23f:1;

  ManPt anchor=i<2?hip:neck;
  p=manWood(p,v,anchor,a,size*(0x947ae1p-26f*f),size*(0x978d4fp-26f*f),1);
  ManPt hinge=mu(md(b,a));
  p=({ __auto_type __r2l44 = (size*(0xa7ef9dp-26f*f)); __auto_type __r2l45 = (size*(0xf5c28fp-27f*f)); __auto_type __r2l46 = (ma(a,hinge,0xb851ebp-27f*size)); __auto_type __r2l47 = (ma(a,hinge,-0x851eb8p-27f*size)); __auto_type __r2l48 = (v); __auto_type __r2l49 = (p); manWood(__r2l49, __r2l48, __r2l47, __r2l46, __r2l45, __r2l44, 0); });
  p=({ __auto_type __r2l50 = (size*(0xe978d4p-27f*f)); __auto_type __r2l51 = (size*(0xa7ef9dp-26f*f)); __auto_type __r2l52 = (b); __auto_type __r2l53 = (ma(a,hinge,0xb851ebp-27f*size)); __auto_type __r2l54 = (v); __auto_type __r2l55 = (p); manWood(__r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, 0); });
  p=({ __auto_type __r2l56 = (size*(0x841893p-26f*f)); __auto_type __r2l57 = (size*(0x841893p-26f*f)); __auto_type __r2l58 = (ma(b,d,0xccccccp-27f*size)); __auto_type __r2l59 = (ma(b,d,-0xccccccp-27f*size)); __auto_type __r2l60 = (v); __auto_type __r2l61 = (p); manWood(__r2l61, __r2l60, __r2l59, __r2l58, __r2l57, __r2l56, 1); });
  p=({ __auto_type __r2l62 = (size*(0xb851ebp-27f*f)); __auto_type __r2l63 = (size*(0x872b02p-26f*f)); __auto_type __r2l64 = (c); __auto_type __r2l65 = (ma(b,d,0xccccccp-27f*size)); __auto_type __r2l66 = (v); __auto_type __r2l67 = (p); manWood(__r2l67, __r2l66, __r2l65, __r2l64, __r2l63, __r2l62, 0); });
  p=({ __auto_type __r2l68 = (size*(0xe353f7p-27f*f)); __auto_type __r2l69 = (size*(0xf3b645p-27f*f)); __auto_type __r2l70 = (c); __auto_type __r2l71 = (ma(c,d,-0xd4fdf3p-27f*size)); __auto_type __r2l72 = (v); __auto_type __r2l73 = (p); manWood(__r2l73, __r2l72, __r2l71, __r2l70, __r2l69, __r2l68, 2); });
  if(i<2){p=({ __auto_type __r2l74 = (size*0xd0e560p-27f); __auto_type __r2l75 = (size*0x8a3d70p-26f); __auto_type __r2l76 = (ma(c,front,0x9eb851p-25f*size)); __auto_type __r2l77 = (ma(c,front,-0xb851ebp-27f*size)); __auto_type __r2l78 = (v); __auto_type __r2l79 = (p); manWood(__r2l79, __r2l78, __r2l77, __r2l76, __r2l75, __r2l74, 1); });}
  else {
   p=({ __auto_type __r2l80 = (size*0x8a3d70p-26f); __auto_type __r2l81 = (size*0xd70a3dp-27f); __auto_type __r2l82 = (ma(c,d,0x9eb851p-26f*size)); __auto_type __r2l83 = (c); __auto_type __r2l84 = (v); __auto_type __r2l85 = (p); manWood(__r2l85, __r2l84, __r2l83, __r2l82, __r2l81, __r2l80, 0); });
   p=({ __auto_type __r2l86 = (size*0x9fbe76p-27f); __auto_type __r2l87 = (size*0x8a3d70p-26f); __auto_type __r2l88 = (ma(c,d,0xf5c28fp-26f*size)); __auto_type __r2l89 = (ma(c,d,0x9eb851p-26f*size)); __auto_type __r2l90 = (v); __auto_type __r2l91 = (p); manWood(__r2l91, __r2l90, __r2l89, __r2l88, __r2l87, __r2l86, 0); });
  }
 }

 for(i=-1;i<=1;i+=2){
  static const int mark[]={14,17,17,2,4,0,4};
  int row,col; static const float dy[]={0xe00000p-22f,0xa00000p-22f,0xc00000p-23f,0x800000p-24f,(-0x800000p-24f),(-0xc00000p-23f),(-0xa00000p-22f)};
  ManPt center=ma(hip,up,0xbae147p-24f*size);
  p=({ __auto_type __r2l92 = (size*0xc28f5cp-26f); __auto_type __r2l93 = (size*0xcac083p-26f); __auto_type __r2l94 = (ma(center,front,i*0xbd70a3p-25f*size)); __auto_type __r2l95 = (ma(center,front,i*0x8a3d70p-25f*size)); __auto_type __r2l96 = (v); __auto_type __r2l97 = (p); manWood(__r2l97, __r2l96, __r2l95, __r2l94, __r2l93, __r2l92, 2); });
  center=ma(center,front,i*0xbe76c8p-25f*size);
  for(row=0;row<7;row++)for(col=0;col<5;col++)if(mark[row]&(16>>col)){
   ManPt a=({ __auto_type __r2l98 = (i*dy[6-col]*0xb020c4p-28f*size); __auto_type __r2l99 = (side); __auto_type __r2l100 = (ma(center,up,dy[row]*0xb020c4p-28f*size)); ma(__r2l100, __r2l99, __r2l98); });
   ManPt b=ma(a,side,i*0xb851ebp-28f*size),c=ma(a,up,-0xb851ebp-28f*size),d=ma(b,up,-0xb851ebp-28f*size);
   u64 x=manProject(v,a),y=manProject(v,b),z=manProject(v,c),w=manProject(v,d);
   p=manTri(p,x,y,z,0xddffff);p=manTri(p,z,y,w,0xddffff);
  }
 }

 start[0]=0x4400000000008000ULL|((p-start-2)/4);
 start[1]=0x5551;
 Dma_EndDirect(p);

 return 1;
}
# 23 "/tmp/mega-install13/src/sys/gfxm_d_b.c" 2

void BtlObjDraw_DrawModel(BtlObj *obj);
void BtlObjDraw_DrawModelFade(BtlObj *obj);
void BtlObjDraw_SetEnv(void);
void BtlObjDraw_End(void);
extern void ObjGs_AddFlatShadowEnv(void);
extern void ObjShadow_BeginFlat(BtlObj *obj);
extern void ObjShadow_BeginRender(BtlObj *obj);
extern void ObjShadow_Draw(BtlObj *obj, void *view);
extern void ObjShadow_ResetEnv(void);




void BtlObjDraw_ApplyView(s32 view, s32 count) {
    if (count >= 2) {
        ({ __auto_type __r2l101 = (BtlObjVis_GetView(view)); View_Apply(__r2l101, 1); });
    }
}


void BtlObjDraw_DrawLists(s32 count) {
    s32 v;
    s32 i;
    BtlObjDrawList * __ptr32 __uptr list;

    for (v = 0; v < count; v++) {
        BtlObjDraw_ApplyView(v, count);
        list = BtlObjVis_GetList(v);
        for (i = 0; i < list->count; i++) {
            BtlObj * __ptr32 __uptr obj = list->objs[i];
            BtlObjState * __ptr32 __uptr state = &obj->state;

            state->view = &state->views[v];

            if(manActor(obj)&&({ __auto_type __r2l102 = (BtlObjVis_GetView(v)); __auto_type __r2l103 = (obj); manDraw(__r2l103, __r2l102); }))continue;

            BtlObjDraw_DrawModel(obj);
        }
    }
}


void BtlObjDraw_DrawFadeLists(s32 count) {
    s32 v;
    s32 i;
    BtlObjDrawList * __ptr32 __uptr list;

    for (v = 0; v < count; v++) {
        BtlObjDraw_ApplyView(v, count);
        list = BtlObjVis_GetList(v);
        for (i = 0; i < list->count; i++) {
            BtlObj * __ptr32 __uptr obj = list->objs[i];
            BtlObjState * __ptr32 __uptr state = &obj->state;

            state->view = &state->views[v];

            if(manActor(obj))continue;

            if (state->view->flags & 0x8) {
                BtlObjDraw_DrawModelFade(obj);
            }
        }
    }
}


s32 BtlObjDraw_IsInList(s32 view, BtlObj *obj) {
    BtlObjDrawList * __ptr32 __uptr list = BtlObjVis_GetList(view);
    s32 i;

    for (i = 0; i < list->count; i++) {
        if (list->objs[i] == obj) {
            return 1;
        }
    }
    return 0;
}



void BtlObjDraw_DrawShadows(s32 count) {
    ListNode * __ptr32 __uptr node;
    s32 i;
    s32 mask;

    BtlObjDraw_SetEnv();
    Gfx_ClearScreen(0xFFFFFF, 0);
    for (node = List_GetHead(BtlObj_GetUsedList()); node != 0; node = List_GetNext(node)) {
        BtlObj * __ptr32 __uptr obj;
        BtlObjState * __ptr32 __uptr state;

        mask = 0;
        obj = (BtlObj * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + 0x10);

        if(manActor(obj))continue;

        state = &obj->state;
        for (i = 0; i < count; i++) {
            if (BtlObjDraw_IsInList(i, obj)) {
                mask |= 1 << i;
            }
        }
        if (mask != 0 && ((BtlObjFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->visible && ((BtlObjFlagBits * __ptr32 __uptr )&(&obj->state)->flags)->bits4 & 1) {
            if (obj->state.flags & 0x20000000) {
                ObjGs_AddFlatShadowEnv();
                for (i = 0; i < count; i++) {
                    if ((mask >> i) & 1) {
                        state->view = &state->views[i];
                        ObjShadow_BeginFlat(obj);
                    }
                }
            } else if (obj->state.flags & 0x10000000) {
                ObjShadow_BeginRender(obj);
                for (i = 0; i < count; i++) {
                    if ((mask >> i) & 1) {
                        state->view = &state->views[i];
                        ({ __auto_type __r2l104 = (BtlObjVis_GetView(i)); __auto_type __r2l105 = (obj); ObjShadow_Draw(__r2l105, __r2l104); });
                    }
                }
            }
        }
    }
    ObjShadow_ResetEnv();
}



void BtlObjDraw_Draw(void) {
    s32 count = BtlObjVis_Get()->viewCount;

    if (BtlObjVis_TestFlags(0x2)) {
        Gfx_ClearScreen(0xFFFFFF, 0xFF000000);
        BtlObjLight_FindRes0();

        {
            extern void Port_RagdollFrame(void), Port_RagdollApply(void *obj);
            void * __ptr32 __uptr n_;
            Port_RagdollFrame();
            for (n_ = List_GetHead(BtlObj_GetUsedList()); n_ != 0; n_ = List_GetNext(n_)) {
                Port_RagdollApply((u8 * __ptr32 __uptr )n_ + 0x10);
            }
        }

        BtlObjDraw_DrawLists(count);
        BtlObj_BeginDraw();
        if (BtlObjVis_TestFlags(0x8)) {
            BtlObjDraw_DrawFadeLists(count);
        }
        BtlObjDraw_DrawShadows(count);
        BtlObjDraw_End();

        { extern void Port_RagdollRestore(void); Port_RagdollRestore(); }

    }
}
