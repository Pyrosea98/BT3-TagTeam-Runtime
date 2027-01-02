# 1 "/src/port/build/gen/src/src/sys/gfxm_e_b.c"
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
# 1 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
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
# 3 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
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
# 4 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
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
# 5 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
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
# 6 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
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
# 7 "/src/port/build/gen/src/src/sys/gfxm_e_b.c" 2
# 24 "/src/port/build/gen/src/src/sys/gfxm_e_b.c"
extern void *memset(void *dst, s32 c, u32 n);
extern float Port_sqrtf(float x);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_MakeCamera(Mtx44 *m, Vec4 *pos, Vec4 *zdir, Vec4 *ydir);
extern void Mtx_MakeViewScreen(Mtx44 *m, f32 scrz, f32 ax, f32 ay, f32 cx, f32 cy, f32 zmin, f32 zmax, f32 nearz,
                               f32 farz);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_RotateZXY(void *angles);
extern void Vu0Cur_StoreMtx(Mtx44 *m);
extern void Vu0Screen_StoreMtx(Mtx44 *m);
extern void Vu0Clip_StoreMtx(Mtx44 *m);

extern void ColBox_SetCenterHalf(ColBoxE *box, Vec4 *center, Vec4 *half);
extern void ColBox_GetCenter(ColBoxE *box, Vec4 *out);
extern void ColBox_GetHalf(ColBoxE *box, Vec4 *out);


extern s32 BtlObjVis_AllocBit(s32 bit);
extern void BtlObjVis_FreeBit(s32 bit);
extern s32 BtlObjVis_AllocFreeBit(void);
extern void BtlObjLight_GetHalf(Vec4 *out);
extern void BtlObjLight_GetColor(Vec4 *out);
extern ObjMdlPart *BtlObjPoolE0_Alloc(void);
extern s32 BtlObjPoolE0_FreeList(SList *list);
extern ObjShadowPool *BtlObjPool3_Get(void);
extern ObjShadow *BtlObjPool3_Alloc(void);
extern s32 BtlObjPool3_Free(ObjShadow *node);
extern void BtlObj_BindTables(ObjMdlObj *obj);
extern void BtlObj_InitFlags(ObjMdlObj *obj);
extern void BtlObjXf_Reset(ObjMdlObj *obj);
extern void BtlObjBody_Init(ObjMdlObj *obj);
extern void BtlObj_CreateFace(ObjMdlObj *obj);
extern void BtlObj_FreeFace(ObjMdlObj *obj);
extern void BtlObjAnim_Init(ObjMdlObj *obj);

typedef struct ObjMdlNode {
               u8 unk00[0x10];
               Mtx44 mtx;
} ObjMdlNode;
extern ObjMdlNode *BtlObj_GetNode(ObjMdlObj *obj, s32 node);


typedef struct ObjShadowOut {
              f32 alpha;
              s32 count;
} ObjShadowOut;
extern s32 StgShadow_Collect(s32 zone, ColBoxE *box, s32 max, ObjShadowTri *buf);
extern ObjShadowOut *StgShadow_GetOut(void);


typedef struct ObjVu1Prog2 {
                u8 unk000[0xC0];
                Mtx44 screen;
                Mtx44 clip;
} ObjVu1Prog2;
extern ObjVu1Prog2 *Vu1Pkt_LoadProg2(s32 alt);
extern void Vu1Pkt_CallProg6(u32 *chain);
extern void Vu1Pkt_LoadProg6(void *view, Mtx44 *mtx, Vec4 *vec);


extern void ObjDraw_DrawPartsFlat(ObjMdlObj *obj);

void MdlTex_RebaseChain(s32 single, void *chain, s32 tbp, s32 cbp, s32 tbp2, s32 cbp2, u32 minTbp, u32 minCbp);


typedef struct ObjShadowCam {
                u8 unk000[0x200];
                s32 x0;
                s32 x1;
                s32 y0;
                s32 y1;
} ObjShadowCam;


typedef struct ObjVec8 {
    f32 x, y, z, w;
} __attribute__((aligned(8))) ObjVec8;




typedef struct ObjPlane8 {
    f32 a, b, c, d;
} __attribute__((aligned(8))) ObjPlane8;






void BtlObjMdl_InitAlphaSlots(void *res, ObjMdl *mdl, s32 row) {
    ObjMdlFile * __ptr32 __uptr model = mdl->model;
    TexFile * __ptr32 __uptr tex = mdl->tex;
    s32 first;
    s32 count;
    s32 skip;
    s32 i;
    s32 j;

    row *= 15;
    skip = model->texNoAlpha;
    first = model->texFirst;
    count = model->texCount;
    if (skip == 0) {
        skip = -1;
    }
    memset(model->alpha, 0, 16);
    for (i = 0; (u32)i < tex->count; i++) {
        if (i >= first && i < first + count) {
            TexEntry * __ptr32 __uptr e = &tex->ent[i];
            s32 alpha = e->unk28[5];
            s32 slot = e->unk28[4];

            if (i != skip && !e->clut) continue;
            if (alpha > 0x80) {
                alpha = 0x7F;
            }
            if (skip == i) {
                alpha = 0;
            } else {
                u8 * __ptr32 __uptr p = (u8 * __ptr32 __uptr )e->clut;

                for (j = 15; j >= 0; j--) {
                    p[0x60 + j * 4 + 3] = slot + row;
                }
            }
            mdl->model->alpha[slot] = alpha;
        }
    }
}



void BtlObjMdl_BindFiles(ObjMdlObj *obj) {
    ObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    void * __ptr32 __uptr res = obj->res;
    s32 i;

    mdl->model = mdl->file;
    mdl->meshes = (ObjMdlMesh * __ptr32 __uptr )((u8 * __ptr32 __uptr )mdl->file + mdl->file->meshOfs);
    if (!mdl->file->bound) {
        mdl->file->tbp = 0x3480;
        mdl->model->cbp = 0x3C00;
        mdl->model->cbp2 = 0x3D00;
        mdl->model->tbp2 = 0x3D40;
        mdl->model->unk68 = 0x3E40;
        mdl->model->alphaRow = BtlObjVis_AllocFreeBit();
        MdlTex_RebaseChain(0, mdl->meshes, mdl->model->tbp, mdl->model->cbp, 0x3D40, mdl->model->cbp2, 0x7FFFFFFF,
                           0x7FFFFFFF);
        for (i = 0; i < 8; i++) {
            if (obj->mdl.extra[i] != 0) {
                MdlTex_RebaseChain(1, obj->mdl.extra[i], mdl->model->tbp, mdl->model->cbp, 0x3D40, mdl->model->cbp2,
                                   0, 0);
            }
        }
        Res_RelocateOffsets(&mdl->tex, (u8 * __ptr32 __uptr )mdl->texFile, mdl->texFile);
        BtlObjMdl_InitAlphaSlots(res, mdl, mdl->model->alphaRow);
        mdl->model->bound = 1;
    } else {
        Res_RelocateOffsets(&obj->mdl.tex, (u8 * __ptr32 __uptr )mdl->texFile, mdl->texFile);
        BtlObjVis_AllocBit(mdl->model->alphaRow);
    }
}



typedef struct PortModelNode {void * __ptr32 __uptr obj;int id;void * __ptr32 __uptr part;}PortModelNode;
static PortModelNode sPortModelNodes[512];
void *Port_ModelNodeGet(void *obj,int id){int i;for(i=0;i<512;i++)if(sPortModelNodes[i].obj==obj&&sPortModelNodes[i].id==id)return sPortModelNodes[i].part;return 0;}
void Port_ModelNodeClear(void *obj){int i;for(i=0;i<512;i++)if(sPortModelNodes[i].obj==obj)memset(&sPortModelNodes[i],0,sizeof(sPortModelNodes[i]));}
static void Port_ModelNodeSet(void *obj,int id,void *part){int i;for(i=0;i<512;i++)if(sPortModelNodes[i].obj==obj&&sPortModelNodes[i].id==id)return;for(i=0;i<512;i++)if(!sPortModelNodes[i].obj){sPortModelNodes[i].obj=obj;sPortModelNodes[i].id=id;sPortModelNodes[i].part=part;return;}}



void BtlObjMdl_AllocParts(ObjMdlObj *obj) {
    SList * __ptr32 __uptr list = &obj->parts.list;
    ObjMdlMesh * __ptr32 __uptr mesh = obj->mdl.meshes;
    ObjMdlPart * __ptr32 __uptr part;
    ObjMdlPart * __ptr32 __uptr * __ptr32 __uptr slot;

    for (;;) {
        part = BtlObjPoolE0_Alloc();
        part->node = mesh->node;
        part->unk04 = 0;
        part->active = 0;
        SList_PushBack(list, &part->link);

        if(part->node>=162){Port_ModelNodeSet(obj,part->node,part);}else

        {
            slot = obj->parts.first;
            slot += part->node;
            if (*slot == 0) *slot = part;
        }
        if (mesh->last != 0) {
            break;
        }
        mesh = (ObjMdlMesh * __ptr32 __uptr )((u8 * __ptr32 __uptr )mesh + mesh->next);
    }
}



void *Port_ModelNodeEnsure(void *owner,int id){
 ObjMdlObj * __ptr32 __uptr obj=(ObjMdlObj* __ptr32 __uptr )owner;ObjMdlMesh * __ptr32 __uptr mesh=obj->mdl.meshes;ObjMdlPart * __ptr32 __uptr part;int n=0;
 if(id<0)return 0;
 if(id<162&&obj->parts.first[id])return obj->parts.first[id];
 if(id>=162&&(part=(ObjMdlPart* __ptr32 __uptr )Port_ModelNodeGet(obj,id)))return part;
 while(mesh&&n++<4096){
  if(mesh->node==id){part=BtlObjPoolE0_Alloc();if(!part)return 0;memset(part,0,0xE0);part->node=id;SList_PushBack(&obj->parts.list,&part->link);if(id<162)obj->parts.first[id]=part;else Port_ModelNodeSet(obj,id,part);return part;}
  if(mesh->last||mesh->next<=0)break;mesh=(ObjMdlMesh* __ptr32 __uptr )((u8* __ptr32 __uptr )mesh+mesh->next);
 }return 0;
}



s32 BtlObjMdl_FreeParts(ObjMdlObj *obj) {

    Port_ModelNodeClear(obj);

    return BtlObjPoolE0_FreeList(&obj->parts.list);
}


void BtlObjMdl_Init(ObjMdlObj *obj) {
    BtlObj_BindTables(obj);
    BtlObjMdl_BindFiles(obj);
    BtlObjMdl_AllocParts(obj);
    BtlObj_InitFlags(obj);
    BtlObjXf_Reset(obj);
    BtlObjBody_Init(obj);
    BtlObj_CreateFace(obj);
    ObjShadow_Alloc(obj);
    BtlObjAnim_Init(obj);
    obj->ready = 1;
}


void BtlObjMdl_Create(s32 type, ObjMdlObj *obj, void *res) {
    memset(obj, 0, sizeof(ObjMdlObj));
    obj->type = type;
    obj->res = res;
    BtlObjMdl_Init(obj);
}


void BtlObjMdl_Destroy(ObjMdlObj *obj) {
    if (obj->ready != 0) {
        BtlObjVis_FreeBit(obj->mdl.model->alphaRow);
        BtlObjMdl_FreeParts(obj);
        BtlObj_FreeFace(obj);
        ObjShadow_Free(obj);
        memset(obj, 0, sizeof(ObjMdlObj));
    }
}


s32 ObjShadow_CalcPacketWords(s32 count) {
    s32 i = 0;
    s32 words = 8;
    s32 j;
    s32 pad;
    s32 k;

    do {
        words += 14;
        j = 0;
        do {
            words += 0x30;
            i++;
            j++;
        } while (i < count && j < 18);
        words += 1;
    } while (i < count);
    pad = words % 4;
    if (pad != 0) {
        for (k = 0; k < 4 - pad; k++) {
            words++;
        }
    }
    return words + 4;
}
# 345 "/src/port/build/gen/src/src/sys/gfxm_e_b.c"
s32 ObjShadow_BuildPacket(u32 *pkt, s32 count, ObjShadowTri *tris, f32 *color) {
    u32 * __ptr32 __uptr p;
    f32 * __ptr32 __uptr f;
    u32 * __ptr32 __uptr tag;
    s32 i;
    s32 j;
    s32 k;
    s32 pad;
    s32 n;
    s32 ret;

    pkt[0] = 0x60000000;
    pkt[2] = 0x6C018000;
    pkt[4] = 0x302EC000;
    pkt[3] = 0x8000;
    pkt[5] = 0x412;
    pkt[7] = 0x17000000;
    pkt[1] = 0;
    pkt[6] = 0;
    p = pkt + 8;
    i = 0;
    do {
        *p++ = 0x6C038000;
        *p++ = 0x8001;
        *p++ = 0x10000000;
        *p++ = 6;
        *p++ = 0;
        *p++ = 0;
        *p++ = 0;
        *p++ = 0;
        *p++ = 0;
        tag = p;
        *p++ = 0;
        *p++ = 0x302E4000;
        *p++ = 0x412;
        *p++ = 0;
        *p++ = 0;
        f = (f32 * __ptr32 __uptr )p;
        j = 0;
        do {
            for (k = 0; k < 3; k++) {
                *f++ = tris[i].v[k].x + tris[i].normal.x * 0xa3d70ap-29f;
                *f++ = tris[i].v[k].y + tris[i].normal.y * 0xa3d70ap-29f;
                *f++ = tris[i].v[k].z + tris[i].normal.z * 0xa3d70ap-29f;
                p = (u32 * __ptr32 __uptr )f;
                if (k < 2) {
                    if (j == 0) {
                        *p++ = 0;
                        f = (f32 * __ptr32 __uptr )p;
                        f[0] = tris[i].normal.x;
                        f[1] = tris[i].normal.y;
                    } else {
                        *p++ = 1;
                        f = (f32 * __ptr32 __uptr )p;
                        f[0] = tris[i].normal.x;
                        f[1] = tris[i].normal.y;
                    }
                } else {
                    *p++ = 0;
                    f = (f32 * __ptr32 __uptr )p;
                    f[0] = tris[i].normal.x;
                    f[1] = tris[i].normal.y;
                }
                f[2] = tris[i].normal.z;
                f[3] = 0x800000p-23f;
                f[4] = color[0];
                f[5] = color[1];
                f[6] = color[2];
                f[7] = color[3];
                f[8] = 0x0p0f;
                f[9] = 0x0p0f;
                f[10] = 0x800000p-23f;
                f[11] = 0x0p0f;
                f += 12;
            }
            i++;
            j++;
        } while (i < count && j < 18);
        p = (u32 * __ptr32 __uptr )f;
        n = j * 3;
        tag[0] = n | 0x8000;
        tag[4] = (n << 18) | 0x6C008003;
        *p++ = 0x17000000;
    } while (i < count);
    n = p - pkt;
    pad = n % 4;
    if (pad != 0) {
        pad = 4 - pad;
        for (k = 0; k < pad; k++) {
            *p++ = 0;
        }
    }
    ret = 1;
    *p++ = 0x70000000;
    *p++ = 0;
    *p++ = 0;
    *p++ = 0;
    pkt[0] = (p - pkt) / 4 + 0x5FFFFFFE;
    return ret;
}


                                                                   ;



void ObjShadow_MakePlaneMtx(Mtx44 *out, Vec4 *plane, Vec4 *light, f32 bias) {
    Vec4 l;
    f32 lx, ly, lz;
    f32 a, b, c, d;

    Vec4_Copy(&l, light);
    lx = -l.x;
    ly = -l.y;
    lz = -l.z;
    a = plane->x;
    b = plane->y;
    c = plane->z;
    d = -(plane->w + bias);
    out->m[0][0] = b * ly + c * lz;
    out->m[0][1] = -a * ly;
    out->m[0][2] = -a * lz;
    out->m[0][3] = 0x0p0f;
    out->m[1][0] = -b * lx;
    out->m[1][1] = a * lx + c * lz;
    out->m[1][2] = -b * lz;
    out->m[1][3] = 0x0p0f;
    out->m[2][0] = -c * lx;
    out->m[2][1] = -c * ly;
    out->m[2][2] = a * lx + b * ly;
    out->m[2][3] = 0x0p0f;
    out->m[3][0] = d * lx;
    out->m[3][1] = d * ly;
    out->m[3][2] = d * lz;
    out->m[3][3] = a * lx + b * ly + c * lz;
}


f32 ObjShadow_CalcScreenDist(Vec4 *a, Vec4 *b, f32 size, f32 half) {
    Vec4 d;
    f32 dist;
    f32 s;

    Vec4_Sub(&d, a, b);
    dist = Port_sqrtf(Vec3_Dot(&d, &d));
    s = size / dist;
    return dist * Port_sqrtf(0x800000p-23f - s * s) * half / (size + size);
}


s32 ObjShadow_IsEnabled(ObjMdlObj *obj) {

    {extern int Port_StoryCh4RevertedObject(void*);if(Port_StoryCh4RevertedObject(obj))return 0;}

    if (Battle_GetWork()->flags & 0x2000) {
        return 0;
    }
    if (obj->flags & 0x10000000) {
        return 1;
    }
    return 0;
}


s32 ObjShadow_IsFlat(ObjMdlObj *obj) {
    if (obj->flags & 0x20000000) {
        return 1;
    }
    return 0;
}



void ObjShadow_AddTargetEnv(void) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    u64 * __ptr32 __uptr tag;
    s32 i;
    s32 x;

    p[0] = ((u64)(12) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(0) | ((u64)(0xFF) << 16) | ((u64)(0) << 32) | ((u64)(0xFF) << 48));
    p[1] = 0x40;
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
    p[0] = 5;
    p[1] = 0x08;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)0x80 << 32) | 0x64;
    p[1] = 0x42;
    p += 2;
    p[0] = 6;
    p[1] = 0x00;
    p += 2;
    p[0] = (u64)0x3F800000 << 32;
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    x = 0;
    for (i = 0; i < 8; i++) {
        p[0] = ((x + 0x780) << 4) | (0x7800 << 16);
        p[1] = (s64)((x + 0x7A0) << 4) | ((u64)0x8800 << 16);
        p += 2;
        x += 32;
    }
    tag[0] = ((u64)(8) | ((u64)(0) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x55;
    p[0] = ((u64)(4) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = ((u64)(1) | ((u64)(0xFE) << 16) | ((u64)(1) << 32) | ((u64)(0xFE) << 48));
    p[1] = 0x40;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 0;
    p[1] = 0x1A;
    p += 2;
    p[0] = 0x48;
    p[1] = 0x1B;
    p += 2;
    Dma_EndDirect(p);
}



s32 ObjShadow_GetBox(ColBoxE *out, ObjMdlObj *obj) {
    Vec4 center;
    Vec4 half;
    s32 down = 0;

    *out = obj->box;
    ColBox_GetCenter(out, &center);
    ColBox_GetHalf(out, &half);
    if (Battle_IsSplitScreen()) {
        half.x *= 0x8cccccp-23f;
        half.z *= 0x8cccccp-23f;
        down = 1;
    } else if (obj->scale > 0xc80000p-18f) {
        half.x *= 0x8cccccp-23f;
        half.z *= 0x8cccccp-23f;
        down = 1;
    } else {
        half.x *= 0x933333p-22f;
        half.z *= 0x933333p-22f;
    }
    ColBox_SetCenterHalf(out, &center, &half);
    return down;
}


void ObjShadow_SetTarget(ObjMdlObj *obj, ObjShadowWork *work) {
    f32 scale = obj->scale;
    ObjShadowXf * __ptr32 __uptr xf = &obj->xf;

    if (scale <= 0xb80000p-19f) {
        work->size = 0x900000p-19f;
        work->scale.x = 0xe147aep-28f;
    } else if (scale <= 0xc80000p-18f) {
        work->size = 0xc332ffp-19f;
        work->scale.x = 0xac0831p-28f;
    } else if (scale <= 0x8c0000p-17f) {
        work->size = 0xc80000p-18f;
        work->scale.x = 0xac0831p-29f;
    } else {
        work->size = 0xaa0000p-17f;
        work->scale.x = 0xc49ba5p-30f;
    }
    Vec4_Copy(&work->target, &xf->pos);
}


void ObjShadow_MakeLightMtx(ObjMdlObj *obj, ObjShadowWork *work) {
    Mtx44 m;
    ObjVec8 angles = { 0xc90fdap-23f, (-0xc90fdap-23f), 0x0p0f, 0x800000p-23f };

    work->eye.x = work->target.x;
    work->eye.y = work->target.y + 0xfa0000p-14f;
    work->eye.z = work->target.z;
    work->eye.w = 0x800000p-23f;
    Mtx_StoreIdentity(&m);
    m.m[1][1] = (-0x800000p-23f);
    Vu0Cur_LoadIdentity();
    Vu0Cur_RotateZXY(&angles);
    Vu0Cur_StoreMtx(&m);
    m.m[3][0] = work->eye.x;
    m.m[3][1] = work->eye.y;
    m.m[3][2] = work->eye.z;
    Mtx_InverseRT(&work->view, &m);
}



void ObjShadow_MakeProjMtx(ObjMdlObj *obj, ObjShadowWork *work) {
    Vec4 side;
    Vec4 dir;
    Mtx44 proj;
    Mtx44 cam;
    Vec4 up;

    memset(&up, 0, sizeof(up));
    up.z = 0x800000p-23f;
    Vec3_Sub(&dir, &work->target, &work->eye);
    Vec3_Normalize(&dir, &dir);
    Vec3_Cross(&side, &dir, &up);
    Vec3_Normalize(&side, &side);
    ({ __auto_type __r2l1 = (0xa5f848p0f); __auto_type __r2l2 = (0x800000p-23f); __auto_type __r2l3 = (0xa5f848p0f); __auto_type __r2l4 = (0x800000p-23f); __auto_type __r2l5 = (0x800000p-12f); __auto_type __r2l6 = (0x800000p-12f); __auto_type __r2l7 = (0x800000p-23f); __auto_type __r2l8 = (0x800000p-23f); __auto_type __r2l9 = (ObjShadow_CalcScreenDist(&work->target, &work->eye, work->size, 0xfe0000p-16f)); __auto_type __r2l10 = (&proj); Mtx_MakeViewScreen(__r2l10, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
    Mtx_MakeCamera(&cam, &work->eye, &dir, &side);
    Mtx_Mul(&work->proj, &proj, &cam);
}



void ObjShadow_LoadProg(ObjMdlObj *obj, ObjShadowWork *work) {
    Mtx44 flat;
    ObjPlane8 plane = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    Mtx44 inv;
    Mtx44 * __ptr32 __uptr proj = &work->proj;
    ObjShadow * __ptr32 __uptr sh = obj->shadow;
    ObjVu1Prog2 * __ptr32 __uptr prog = Vu1Pkt_LoadProg2(1);
    Mtx44 * __ptr32 __uptr screen;
    ObjShadowView * __ptr32 __uptr view;

    ({ __auto_type __r2l11 = (&BtlObj_GetNode(obj, 0)->mtx); __auto_type __r2l12 = (&inv); Mtx_InverseRT(__r2l12, __r2l11); });
    screen = &prog->screen;
    Mtx_Mul(screen, &inv, proj);
    plane.d = work->target.y;
    ObjShadow_MakePlaneMtx(&flat, (Vec4 * __ptr32 __uptr )&plane, &sh->light, (-0xa3d70ap-30f));
    Mtx_Copy(screen, proj);
    Mtx_Mul(screen, screen, &flat);
    Mtx_Copy(&prog->clip, screen);
    view = obj->view;
    view->color.x = 0x800000p-16f;
    view->color.y = 0x800000p-16f;
    view->color.z = 0x800000p-16f;
    view->color.w = 0x800000p-16f;
    ObjDraw_DrawPartsFlat(obj);
}


void ObjShadow_Alloc(ObjMdlObj *obj) {
    if (obj->flags & 0x10000000) {
        obj->shadow = BtlObjPool3_Alloc();

        if (obj->shadow == 0) {



            extern void *Port_ObjExtraAlloc(s32 size);
            s32 size = ObjShadow_CalcPacketWords(0x90) * 4;
            ObjShadow * __ptr32 __uptr sh = Port_ObjExtraAlloc(sizeof(ObjShadow));
            ObjShadowWork * __ptr32 __uptr work = Port_ObjExtraAlloc(sizeof(ObjShadowWork) + 0x40 + 2 * (size + 0x40));

            if (sh != 0 && work != 0) {
                sh->work = work;
                work->pkt[0] = (void * __ptr32 __uptr )(((u32)work + sizeof(ObjShadowWork) + 0x3F) & ~0x3F);
                work->pkt[1] = (void * __ptr32 __uptr )(((u32)work->pkt[0] + size + 0x3F) & ~0x3F);
                obj->shadow = sh;
            }
        }

    }
}


void ObjShadow_Free(ObjMdlObj *obj) {
    if (obj->shadow != 0) {
        BtlObjPool3_Free(obj->shadow);
    }
}


void ObjShadow_ResetEnv(void) {
    Dma_AddScissor(0, 0x1FF, 0, 0x1BF);
    ObjGs_AddDefaultEnv();
}



void ObjShadow_Update(ObjMdlObj *obj) {
    ColBoxE box;

    if (ObjShadow_IsEnabled(obj)) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            ObjShadow * __ptr32 __uptr sh = obj->shadow;
            ObjShadowXf * __ptr32 __uptr xf = &obj->xf;
            ObjShadowWork * __ptr32 __uptr work;

            sh->count = 0;
            sh->unk2014 = 0;
            sh->alpha = 0;
            work = sh->work;
            if (ObjShadow_GetBox(&box, obj)) {
                ObjVec8 down = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };

                Vec4_Copy(&sh->light, (Vec4 * __ptr32 __uptr )&down);
            } else {
                BtlObjLight_GetHalf(&sh->light);
            }
            work->flip ^= 1;
            sh->count = StgShadow_Collect(xf->zone, &box, 0x80, sh->tris);
            sh->alpha = StgShadow_GetOut()->alpha;
        }
    }
}


void ObjShadow_BeginRender(ObjMdlObj *obj) {
    if (ObjShadow_IsEnabled(obj)) {
        ObjShadowWork * __ptr32 __uptr work = obj->shadow->work;

        ObjGs_AddDefaultEnv();
        ObjShadow_SetTarget(obj, work);
        ObjShadow_MakeLightMtx(obj, work);
        ObjShadow_MakeProjMtx(obj, work);
        ObjShadow_AddTargetEnv();
        ObjShadow_LoadProg(obj, work);
    }
}


void ObjShadow_Draw(ObjMdlObj *obj, ObjShadowCam *view) {
    Vec4 color;

    if (ObjShadow_IsEnabled(obj)) {
        ObjShadow * __ptr32 __uptr sh = obj->shadow;
        ObjShadowWork * __ptr32 __uptr work = sh->work;

        if (sh->count != 0) {
            if (sh->count >= 0x90) {
                sh->count = 0x90 - 1;
            }
            Dma_AddScissor(view->x0, view->x1, view->y0, view->y1);
            ObjGs_AddDefaultEnv();
            BtlObjLight_GetColor(&color);
            color.w *= sh->alpha;
            ObjShadow_BuildPacket(work->pkt[work->flip], sh->count, sh->tris, (f32 * __ptr32 __uptr )&color);
            Dma_AddTexFlush();
            ObjGs_AddShadowTexEnv(0x2A00, 4);
            Vu1Pkt_LoadProg6(view, &work->view, &work->scale);
            Vu1Pkt_CallProg6(work->pkt[work->flip]);
            Dma_AddTexFlush();
        }
    }
}


void ObjShadow_BeginFlat(ObjMdlObj *obj) {
    Mtx44 flat;
    Vec4 half;
    Vec4 plane;
    ObjVu1Prog2 * __ptr32 __uptr prog;

    memset(&plane, 0, sizeof(plane));
    plane.y = (-0x800000p-23f);
    if (ObjShadow_IsFlat(obj)) {
        BtlObjLight_GetColor(&obj->view->color);
        Vu1Pkt_LoadProg2(0);
        BtlObjLight_GetHalf(&half);
        ObjShadow_MakePlaneMtx(&flat, &plane, &half, (-0xa3d70ap-30f));
        prog = Vu1Pkt_LoadProg2(0);
        Vu0Screen_StoreMtx(&prog->screen);
        Vu0Clip_StoreMtx(&prog->clip);
        Mtx_Mul(&prog->screen, &prog->screen, &flat);
        Mtx_Mul(&prog->clip, &prog->clip, &flat);
        ObjDraw_DrawPartsFlat(obj);
    }
}


void ObjShadow_InitPool(void) {
    ObjShadowPool * __ptr32 __uptr pool = BtlObjPool3_Get();
    s32 size;
    s32 i;

    memset(pool, 0, sizeof(ObjShadowPool));
    size = ObjShadow_CalcPacketWords(0x90) * 4;
    for (i = 0; i < 5; i++) {
        ObjShadowWork * __ptr32 __uptr work;

        pool->nodes[i].work = Heap_Alloc(sizeof(ObjShadowWork), 0x20, 0, 2);
        memset(pool->nodes[i].work, 0, sizeof(ObjShadowWork));
        work = pool->nodes[i].work;
        work->pkt[0] = Heap_Alloc(size, 0x40, 0, 2);
        work->pkt[1] = Heap_Alloc(size, 0x40, 0, 2);
        memset(work->pkt[0], 0, size);
        memset(work->pkt[1], 0, size);
        SList_PushFront(&pool->free, &pool->nodes[i].link);
    }
}


void ObjShadow_TermPool(void) {
    ObjShadowPool * __ptr32 __uptr pool = BtlObjPool3_Get();
    s32 i;

    for (i = 0; i < 5; i++) {
        ObjShadowWork * __ptr32 __uptr work = pool->nodes[i].work;

        Heap_Free(work->pkt[0]);
        Heap_Free(work->pkt[1]);
        Heap_Free(pool->nodes[i].work);
    }
}
