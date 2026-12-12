# 1 "/src/src/sys/gfxm_e_d.c"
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
# 1 "/src/src/sys/gfxm_e_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_e_d.c" 2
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
# 3 "/src/src/sys/gfxm_e_d.c" 2
# 12 "/src/src/sys/gfxm_e_d.c"
extern StgRelocHdr * __ptr32 __uptr gBtlStage;




void StgOctree_Relocate(StgOctNode *node, s32 *base) {
    s32 i;
    s32 j;
    s32 k;

    if (node->unk00 != 0) {
        ((node->unk00) = (s32 * __ptr32 __uptr )(base + (s32)(node->unk00)));
    }
    if (node->list != 0) {
        ((node->list) = (s32 * __ptr32 __uptr * __ptr32 __uptr )(base + (s32)(node->list)));
    }
    for (i = 0; i < node->count; i++) {
        if (node->list[i] != 0 && (s32)node->list[i] != -1) {
            ((node->list[i]) = (s32 * __ptr32 __uptr )(base + (s32)(node->list[i])));
        } else {
            node->list[i] = 0;
        }
    }
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 2; j++) {
            for (k = 0; k < 2; k++) {
                if (node->child[i][j][k] != 0) {
                    ((node->child[i][j][k]) = (StgOctNode * __ptr32 __uptr )(base + (s32)(node->child[i][j][k])));
                    StgOctree_Relocate(node->child[i][j][k], base);
                }
            }
        }
    }
}



void BtlStage_Relocate(s32 *base) {
    u32 i;
    s32 j;
    s32 k;

    gBtlStage->base = base;
    if (gBtlStage != 0) {
        ((gBtlStage->timers) = (StgRelocTimer * __ptr32 __uptr )(base + (s32)(gBtlStage->timers)));
        ((gBtlStage->a) = (StgRelocA * __ptr32 __uptr )(base + (s32)(gBtlStage->a)));
        ((gBtlStage->b) = (StgRelocB * __ptr32 __uptr )(base + (s32)(gBtlStage->b)));
        ((gBtlStage->unk2C) = (void * __ptr32 __uptr )(base + (s32)(gBtlStage->unk2C)));
        ((gBtlStage->c) = (StgRelocC * __ptr32 __uptr )(base + (s32)(gBtlStage->c)));
        ((gBtlStage->d) = (StgRelocD * __ptr32 __uptr )(base + (s32)(gBtlStage->d)));
        ((gBtlStage->unk40) = (void * __ptr32 __uptr )(base + (s32)(gBtlStage->unk40)));
        ((gBtlStage->e) = (StgRelocE * __ptr32 __uptr )(base + (s32)(gBtlStage->e)));
        ((gBtlStage->tree) = (StgOctNode * __ptr32 __uptr )(base + (s32)(gBtlStage->tree)));
        for (i = 0; i < gBtlStage->timerCount; i++) {
            StgRelocTimer * __ptr32 __uptr t = &gBtlStage->timers[i];

            ((t->ptr) = (void * __ptr32 __uptr )(base + (s32)(t->ptr)));
        }
        for (i = 0; i < gBtlStage->aCount; i++) {
            StgRelocA * __ptr32 __uptr a = &gBtlStage->a[i];

            ((a->items) = (StgRelocA1 * __ptr32 __uptr )(base + (s32)(a->items)));
            for (j = 0; j < a->count; j++) {
                StgRelocA1 * __ptr32 __uptr a1 = &a->items[j];

                if (a1->opt != 0) {
                    ((a1->opt) = (void * __ptr32 __uptr )(base + (s32)(a1->opt)));
                }
                ((a1->items) = (StgRelocA2 * __ptr32 __uptr )(base + (s32)(a1->items)));
                for (k = 0; k < a1->count; k++) {
                    StgRelocA2 * __ptr32 __uptr a2 = &a1->items[k];
                    s32 o8 = (s32)a2->ptr8;
                    s32 oC = (s32)a2->ptrC;

                    a2->ptr8 = base + o8;
                    a2->ptrC = base + oC;
                }
            }
        }
        for (i = 0; i < gBtlStage->bCount; i++) {
            StgRelocB * __ptr32 __uptr b = &gBtlStage->b[i];

            ((b->items) = (StgRelocB1 * __ptr32 __uptr )(base + (s32)(b->items)));
            for (j = 0; (u32)j < b->count; j++) {
                StgRelocB1 * __ptr32 __uptr b1 = &b->items[j];

                if (b1->opt != 0) {
                    ((b1->opt) = (void * __ptr32 __uptr )(base + (s32)(b1->opt)));
                }
                ((b1->list) = (void * __ptr32 __uptr * __ptr32 __uptr )(base + (s32)(b1->list)));
                for (k = 0; k < b1->count; k++) {
                    ((b1->list[k]) = (void * __ptr32 __uptr )(base + (s32)(b1->list[k])));
                }
            }
        }
        for (i = 0; i < gBtlStage->cCount; i++) {
            StgRelocC * __ptr32 __uptr c = &gBtlStage->c[i];

            ((c->ptr44) = (void * __ptr32 __uptr )(base + (s32)(c->ptr44)));
        }
        for (i = 0; i < gBtlStage->dCount; i++) {
            StgRelocD * __ptr32 __uptr d = &gBtlStage->d[i];

            {
                s32 o04 = (s32)d->ptr04;
                s32 o0C = (s32)d->ptr0C;
                s32 o10 = (s32)d->ptr10;
                s32 o18 = (s32)d->items;

                d->ptr04 = base + o04;
                d->ptr0C = base + o0C;
                d->ptr10 = base + o10;
                d->items = (StgRelocD1 * __ptr32 __uptr )(base + o18);
            }
            for (j = 0; j < d->count; j++) {
                StgRelocD1 * __ptr32 __uptr d1 = &d->items[j];

                ((d1->ptr8) = (void * __ptr32 __uptr )(base + (s32)(d1->ptr8)));
            }
        }
        for (i = 0; i < gBtlStage->eCount; i++) {
            StgRelocE * __ptr32 __uptr e = &gBtlStage->e[i];

            ((e->list) = (void * __ptr32 __uptr * __ptr32 __uptr )(base + (s32)(e->list)));
            for (j = 0; (u32)j < e->count; j++) {
                ((e->list[j]) = (void * __ptr32 __uptr )(base + (s32)(e->list[j])));
            }
            for (j = 0; j < 2; j++) {
                ((e->ptr0C[j]) = (void * __ptr32 __uptr )(base + (s32)(e->ptr0C[j])));
                ((e->ptr14[j]) = (void * __ptr32 __uptr )(base + (s32)(e->ptr14[j])));
                ((e->ptr1C[j]) = (void * __ptr32 __uptr )(base + (s32)(e->ptr1C[j])));
            }
        }
        StgOctree_Relocate(gBtlStage->tree, base);
        Res_RelocateOffsets(&gBtlStage->tex, (u8 * __ptr32 __uptr )base, (TexFile * __ptr32 __uptr )(gBtlStage->base + gBtlStage->texOfs));
    }
}
