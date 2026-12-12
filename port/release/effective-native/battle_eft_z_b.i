# 1 "/src/src/battle/eft_z_b.c"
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
# 1 "/src/src/battle/eft_z_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_z_b.c" 2

# 1 "include/battle/eft_z.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_z.h" 2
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
# 6 "include/battle/eft_z.h" 2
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
# 7 "include/battle/eft_z.h" 2
# 25 "include/battle/eft_z.h"
typedef union EftZVec {
    f32 v[4];
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
} __attribute__((aligned(16))) EftZVec;


typedef struct EftZTask {
               u8 unk0[0x28];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftZTask;




typedef struct EftBillDef {
               s32 flags;

               u8 blend;
               u8 shape;
               u8 cols;
               u8 rows;
               f32 frameTime;
               f32 fadeIn;
               f32 fadeOut;
               f32 keyTime;
               f32 unk18;
               u8 unk1C[0x6C];
               f32 spinRange;
               f32 angleRange;
} EftBillDef;


typedef struct EftBillArg {
               EftZVec pos;
               EftZVec dir;
               s32 chr;
               s32 unk24;
               f32 life;
               f32 size;
               void * __ptr32 __uptr res;
               EftBillDef * __ptr32 __uptr def;
               void * __ptr32 __uptr unk38;
} EftBillArg;


typedef struct EftBillKey {
               Vec4 color;
               f32 pulseCol[3];
               f32 pulseColAmp[3];
               f32 pulseColTime;
               f32 spin;
               f32 w;
               f32 h;
               f32 pulseW;
               f32 pulseWAmp;
               f32 pulseWTime;
               f32 pulseH;
               f32 pulseHAmp;
               f32 pulseHTime;
} EftBillKey;
# 106 "include/battle/eft_z.h"
typedef struct EftBill {
                EftBillArg arg;
                EftBillKey key;
                Vec4 color;
                f32 u0;
                f32 u1;
                f32 v0;
                f32 v1;
                s32 flags;
                u8 type;
                u8 unkB5[2];
                u8 frame;
                s32 frameCount;
                f32 du;
                f32 dv;
                f32 frameTimer;
                f32 frameTime;
                f32 life;
                f32 delay;
                f32 endDelay;
                f32 unkD8;
                f32 keyTimer;
                f32 keyTime;
                f32 unkE4;
                f32 angle;
                f32 spin;
                f32 w;
                f32 h;
                f32 pulseWTimer;
                f32 pulseHTimer;
                f32 pulseColTimer;
                f32 fadeIn;
                f32 fadeOut;
                f32 fadeInLen;
                f32 fadeOutLen;
                u8 unk114[0x24];
                u64 tex;
} EftBill;




typedef struct EftZCol {
    u8 c[4];
} EftZCol;


typedef struct EftGndDustArg {
               EftZVec pos;
               EftZVec dir;
               EftZVec accel;
               u8 colA[4];
               u8 colB[4];
               s8 chr;
               s8 pool;
               s8 blend;
               s8 tex;
               s16 size;
               s16 life;
               s16 fade;
               s16 spin;
               s16 rMin;
               s16 rMax;
               f32 grow;
               f32 bright;
               f32 speed;
               f32 unk54;
               f32 drag;
               f32 unk5C;
               f32 scale;
} EftGndDustArg;
# 185 "include/battle/eft_z.h"
typedef struct EftGndDustPart {
               ListNode link;
               u8 unk8[8];
               Vec4 pos;
               Vec4 base;
               Vec4 dir;
               Vec4 color;
               Vec4 vel;
               Vec4 size;
               Vec4 grow;
               Vec4 accel;
               u8 colA[4];
               u8 colB[4];
               s16 life;
               s16 lifeMax;
               s16 fadeLen;
               s16 fade;
               s16 scale;
               s16 unkA2;
               f32 angle;
               f32 spin;
               f32 speed;
               f32 drag;
               f32 alpha;
               f32 growDamp;
               s32 flags;
} EftGndDustPart;






typedef struct EftGndDustEmit {
               EftGndDustArg arg;
               s32 tick;
               u8 unk74[0xC];
               Vec4 move;
               Vec4 pos;
               Vec4 dir;
               s32 partFlags;
               s32 flags;
               u64 tex;
               u64 texFar;
               List * __ptr32 __uptr free;
               List parts;
               u8 unkD8[8];
} EftGndDustEmit;


typedef struct EftGndDustTex {
               u8 unk0[0x84];
               s32 unk84;
} EftGndDustTex;


typedef struct EftGndDustWork {
                 EftGndDustPart partsA[64];
                 EftGndDustPart partsB[64];
                 List free[2];
                 EftGndDustPart * __ptr32 __uptr pool[2];
                 u8 unk6020[0x208];
                 EftGndDustTex tex;
                 EftGndDustTex * __ptr32 __uptr texPtr;
                 s32 count;
                 u8 unk62B8[8];
                 EftGndDustArg tmpl;


                 EftZTask * __ptr32 __uptr slide[12];
                 EftZTask * __ptr32 __uptr dash[12];




} EftGndDustWork;


typedef struct EftGndDustStage {
               s32 enabled;
               u8 colA[4];
               u8 colB[4];
               f32 speed;
               f32 unk54;
               u16 size;
               u8 rMin;
               u8 rMax;
} EftGndDustStage;

extern s32 * __ptr32 __uptr gEftBillUnused;
extern void * __ptr32 __uptr gEftBillList;
extern void * __ptr32 __uptr gEftGndDustList;
extern EftGndDustWork * __ptr32 __uptr gEftGndDust;


void EftBill_Init(EftZTask *task, EftBillArg *arg);
void EftBill_Term(EftZTask *task);
void EftBill_Update(EftZTask *task);
void EftBill_PostUpdate(EftZTask *task);
void EftBill_Reset(EftZTask *task);
void EftBill_Draw(EftZTask *task);
void EftBillMgr_Init(EftZTask *task);
void EftBillMgr_Term(EftZTask *task);
void EftBillMgr_Update(EftZTask *task);
void EftBillMgr_Reset(EftZTask *task);
EftZTask *EftBill_Create(EftBillArg *arg);
s32 EftBill_Stop(EftZTask *task);
s32 EftBill_Kill(EftZTask *task);
s32 EftBill_IsAlive(EftZTask *task);
s32 EftBill_SetPos(EftZTask *task, Vec4 *pos);
s32 EftBill_SetDir(EftZTask *task, Vec4 *dir);
s32 EftBill_SetSize(EftZTask *task, f32 size);
s32 EftBill_SetDelay(EftZTask *task, f32 frames);
s32 EftBill_SetEndDelay(EftZTask *task, f32 frames);
s32 EftBill_SetUnkD8(EftZTask *task, f32 v);
s32 EftBill_SetTexture(EftZTask *task, s32 a1, s32 a2, s32 a3);
s32 EftBill_SetFront(EftZTask *task);
s32 EftBill_SetType(EftZTask *task, s32 type);


EftZTask *EftGndDust_Create(EftGndDustArg *arg, s32 kind);
void EftGndDust_SpawnDebris(Vec4 *pos, f32 scale, f32 unused, f32 bright);
void EftGndDust_SetSlide(s32 objId, s32 stop, f32 bright);
void EftGndDust_SetDash(s32 objId, s32 stop, f32 bright);
void EftGndDust_SpawnBurst(s32 objId, f32 scale, f32 bright);
void EftGndDust_SpawnLanding(s32 objId, Vec4 *pos, Vec4 *normal, f32 bright);
void EftGndDust_SpawnLandingScaled(s32 objId, Vec4 *pos, Vec4 *dir, f32 bright, f32 scale);
void EftGndDust_Stub(s32 objId, f32 scale);
void EftGndDust_SpawnImpact(s32 objId, Vec4 *pos, f32 bright);
EftGndDustArg *EftGndDust_GetTemplate(void);
void EftGndDust_InitTemplate(void);
void EftGndDust_UpdateParts(EftGndDustEmit *w);
void EftGndDust_LerpColor(Vec4 *out, u8 *a, u8 *b, f32 t);
List *EftGndDust_GetFreeList(s32 pool);
EftGndDustPart *EftGndDust_AllocPart(List *list, List *free);
# 330 "include/battle/eft_z.h"
typedef struct EftZView {
                u8 unk0[0x140];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 eye;
} EftZView;

extern EftZView * __ptr32 __uptr gBtlCamView;

extern void * __ptr32 __uptr D_002C40F0[];
extern void * __ptr32 __uptr D_002C4120[];
extern void * __ptr32 __uptr D_002C4138[];
extern void * __ptr32 __uptr D_002C4150[];
extern void * __ptr32 __uptr D_002C4168[];
extern void * __ptr32 __uptr D_002C4180[];
extern void * __ptr32 __uptr D_002C4198[];

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Rand_Float01(void);
extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Lerp(Vec4 *out, Vec4 *up, Vec4 *dir, f32 angle);
extern f32 Vec3_LengthSq(Vec4 *v);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern f32 EftMath_WrapAngle(f32 angle);


extern void EftGfx_DrawSprite(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 blend, s32 front, u64 tex0);

extern void EftPrim_DrawQuadDepth(Vec4 *pos, Vec4 *color, s32 blend, s32 front, u64 tex0, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot);




extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(EftZTask *task, s32 count, s32 workSize);
extern EftZTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftZTask *task);
extern void EftTexSet_Load8(EftGndDustTex *tex, s32 *data);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsTimeStopped(void);
extern f32 BtlScene_GetCharScale(s32 chr);
extern void BtlCharApi_GetPos(s32 objId, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern void BtlCharApi_GetFrameMove(s32 objId, Vec4 *out);
extern EftGndDustStage *BtlStage_GetList68(void);


extern void EftLine_SetTex(EftBill *w, void *res, s32 a2, s32 a3);
extern void EftLine_LoadTex(EftBill *w, EftBill *w2);
extern void EftLine_SetKey(EftBillKey *key, EftBill *w, s32 mode);
extern void EftLine_Animate(EftBill *w);
extern void EftLine_DrawSprite(EftZTask *task);
extern void EftLine_DrawClipped(EftZTask *task);


extern EftGndDustPart *EftGndDust_MoveNode(List *list, List *free, EftGndDustPart *part);
extern u64 EftGndDust_GetTex(EftGndDustTex *tex, s32 idx);
extern void EftGndDust_GetLightColors(u8 *colA, u8 *colB);
extern EftGndDustPart *EftGndDust_SpawnPiece(EftGndDustEmit *w, EftGndDustArg *arg, s32 flags, f32 a, f32 angle);

extern EftGndDustPart *EftGndDust_SpawnPieceEx(EftGndDustEmit *w, Vec4 *pos, Vec4 *dir, u8 *colA, u8 *colB, f32 f12, f32 f13, f32 f14,
                          f32 f15, f32 f16, f32 f17, f32 spin, f32 f19, s16 life, s16 fade, s32 size, f32 s0, f32 grow,
                          s32 flags);
extern void EftGndDust_SpawnBodyDust(EftGndDustEmit *w, EftGndDustArg *arg, f32 a, f32 b);
extern void EftGndDust_SpawnChip(EftGndDustEmit *w, EftGndDustArg *arg, Vec4 *dir, u8 *colA, u8 *colB, s32 a5, s32 a6);

extern void EftGndDust_DrawPiece(Vec4 *pos, Vec4 *color, Vec4 *dir, s32 blend, u64 tex0, s32 far, f32 w, f32 h, f32 rot);






static inline void EftGndDust_FreeParts(EftGndDustEmit *w) {
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);

    while (p != 0) {
        p->flags &= ~0x2;
        p = EftGndDust_MoveNode(&w->parts, w->free, p);
        gEftGndDust->count--;
    }
}
# 4 "/src/src/battle/eft_z_b.c" 2
# 14 "/src/src/battle/eft_z_b.c"
extern EftGndDustPart *EftGndDust_SpawnPieceX(EftGndDustEmit *w, Vec4 *pos, Vec4 *dir, u8 *colA, u8 *colB, f32 sizeX,
                                             f32 sizeY, f32 growX, f32 growY, f32 speed, f32 drag, f32 rot, f32 spin,
                                             s16 life, s16 fade, s16 tex, f32 unkB8, f32 gravity, s32 flags)
    __asm__("EftGndDust_SpawnPieceEx");
# 26 "/src/src/battle/eft_z_b.c"
void EftGndDustLand_Init(EftZTask *task, void *param) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustArg * __ptr32 __uptr arg = param;
    Vec4 pos;
    Vec4 dir;
    Vec4 v;
    Vec4 off;
    EftZCol colA __attribute__((aligned(16)));
    EftZCol colB __attribute__((aligned(16)));
    s32 i;
    s32 life;
    s32 fade;
    f32 start;
    f32 step = 0x860a91p-22f;
    f32 ang;

    memset(w, 0, sizeof(EftGndDustEmit));
    List_Init(&w->parts);
    w->free = EftGndDust_GetFreeList(arg->pool);
    EftGndDust_GetLightColors(arg->colA, arg->colB);
    Vec4_Set(((Vec4 * __ptr32 __uptr )(&arg->accel)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
    arg->pool = 1;
    arg->tex = 2;
    arg->size = 10;
    arg->life = 30;
    arg->fade = 10;
    arg->grow = 0xccccccp-27f;
    arg->blend = 0;
    arg->rMin = 0;
    arg->rMax = 0;
    arg->spin = 0;
    arg->speed = 0x0p0f;
    arg->unk54 = 0x0p0f;
    arg->drag = 0x800000p-23f;
    arg->unk5C = 0x0p0f;
    start = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
    colA = *(EftZCol * __ptr32 __uptr )arg->colA;
    colB = *(EftZCol * __ptr32 __uptr )arg->colB;
    for (i = 0; i < 3; i++) {
        f32 s;

        ang = EftMath_WrapAngle(start + step * i);
        s = Mathf_SinFast(ang);
        ({ __auto_type __r2l1 = (0x800000p-23f); __auto_type __r2l2 = (Mathf_CosFast(ang)); __auto_type __r2l3 = (0x0p0f); __auto_type __r2l4 = (s); __auto_type __r2l5 = (&dir); Vec4_Set(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
        Vec3_Normalize(&dir, &dir);
        Vec4_Scale(&off, &dir, 0x800000p-22f);
        Vec4_Add(&pos, ((Vec4 * __ptr32 __uptr )(&arg->pos)), &off);
        ({ __auto_type __r2l6 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0x999999p-24f); __auto_type __r2l7 = (&dir); __auto_type __r2l8 = (((Vec4 * __ptr32 __uptr )(&arg->dir))); __auto_type __r2l9 = (&v); Vec3_Lerp(__r2l9, __r2l8, __r2l7, __r2l6); });
        EftGndDust_SpawnPieceX(w, &pos, &v, colA.c, colB.c, 0xa00000p-21f, 0xc00000p-21f, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x0p0f,
                               (f32)arg->life, (f32)arg->fade, 10, 0xb33333p-24f, 0x0p0f, 0x40);
    }
    start = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
    step = 0xc90fdap-24f;
    for (i = 0; i < 8; i++) {
        f32 s;

        ang = EftMath_WrapAngle(start + step * i);
        s = Mathf_SinFast(ang);
        ({ __auto_type __r2l10 = (0x800000p-23f); __auto_type __r2l11 = (Mathf_CosFast(ang)); __auto_type __r2l12 = (0x0p0f); __auto_type __r2l13 = (s); __auto_type __r2l14 = (&dir); Vec4_Set(__r2l14, __r2l13, __r2l12, __r2l11, __r2l10); });
        Vec3_Normalize(&dir, &dir);
        Vec4_Scale(&off, &dir, 0x800000p-22f);
        Vec4_Add(&pos, ((Vec4 * __ptr32 __uptr )(&arg->pos)), &off);
        pos.y -= 0xc00000p-22f;
        life = arg->life + Port_Rand() % 10;
        fade = arg->fade + Port_Rand() % 5;
        ({ __auto_type __r2l15 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xa3d70ap-30f + 0x8f5c28p-27f) * arg->scale); __auto_type __r2l16 = (arg->scale * 0xb33333p-24f); __auto_type __r2l17 = ((f32)fade); __auto_type __r2l18 = ((f32)life); __auto_type __r2l19 = (0x999999p-25f); __auto_type __r2l20 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f); __auto_type __r2l21 = (0xccccccp-24f); __auto_type __r2l22 = (arg->scale * 0xf99999p-21f); __auto_type __r2l23 = (0x0p0f); __auto_type __r2l24 = (0x0p0f); __auto_type __r2l25 = (0x800000p-23f); __auto_type __r2l26 = (0x800000p-23f); __auto_type __r2l27 = (arg->colB); __auto_type __r2l28 = (arg->colA); __auto_type __r2l29 = (&dir); __auto_type __r2l30 = (&pos); __auto_type __r2l31 = (w); EftGndDust_SpawnPieceX(__r2l31, __r2l30, __r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24, __r2l23, __r2l22, __r2l21, __r2l20, __r2l19, __r2l18, __r2l17, 350, __r2l16, __r2l15, 0); });
    }
    ({ __auto_type __r2l32 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xa3d70ap-30f + 0xf5c28fp-29f) * arg->scale); __auto_type __r2l33 = (arg->scale * 0xb33333p-24f); __auto_type __r2l34 = ((f32)fade); __auto_type __r2l35 = ((f32)life); __auto_type __r2l36 = (0x999999p-25f); __auto_type __r2l37 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f); __auto_type __r2l38 = (0xccccccp-24f); __auto_type __r2l39 = (arg->scale * 0xccccccp-24f); __auto_type __r2l40 = (0x0p0f); __auto_type __r2l41 = (0x0p0f); __auto_type __r2l42 = (0x800000p-23f); __auto_type __r2l43 = (0x800000p-23f); __auto_type __r2l44 = (arg->colB); __auto_type __r2l45 = (arg->colA); __auto_type __r2l46 = (((Vec4 * __ptr32 __uptr )(&arg->dir))); __auto_type __r2l47 = (((Vec4 * __ptr32 __uptr )(&arg->pos))); __auto_type __r2l48 = (w); EftGndDust_SpawnPieceX(__r2l48, __r2l47, __r2l46, __r2l45, __r2l44, __r2l43, __r2l42, __r2l41, __r2l40, __r2l39, __r2l38, __r2l37, __r2l36, __r2l35, __r2l34, 350, __r2l33, __r2l32, 0); });
    w->arg = *arg;
}


void EftGndDustLand_Term(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    EftGndDust_FreeParts(w);
}


void EftGndDustLand_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}


void EftGndDustLand_Update(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsTimeStopped()) {
        BtlCharApi_GetPos(w->arg.chr, &w->pos);
        BtlCharApi_GetDir(w->arg.chr, &w->dir);
        Vec3_Scale(&w->dir, &w->dir, (-0x800000p-23f));
        Vec3_Normalize(&w->dir, &w->dir);
        EftGndDust_UpdateParts(w);
    }
    if (List_GetHead(&w->parts) != 0) {
        w->tex = EftGndDust_GetTex(gEftGndDust->texPtr, 0);
        w->texFar = EftGndDust_GetTex(gEftGndDust->texPtr, 2);
    } else {
        BtlTask_SetDead(task);
    }
}


void EftGndDustLand_Draw(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);
    Vec4 color;
    Vec4 pos;
    Vec4 d;
    s32 far;
    f32 fade;
    f32 dist;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    while (p != 0) {
        far = 0;
        if (p->flags & 0x40) {
            far = 1;
        }
        fade = 0x800000p-23f;
        Vec3_Add(&pos, &p->pos, &p->base);
        if (far) {
            Vec3_Sub(&d, &pos, &gBtlCamView->eye);
            dist = Vec3_LengthSq(&d);
            fade = (dist - 0xc80000p-11f) / 0xfb9000p-10f;
            if (0xafc800p-9f < dist) {
                fade = 0x800000p-23f;
            }
            if (dist < 0xc80000p-11f) {
                fade = 0x0p0f;
            }
        }
        Vec4_Set(&color, p->color.x * w->arg.bright, p->color.y * w->arg.bright, p->color.z * w->arg.bright,
                 p->color.w * p->alpha * fade);
        EftGndDust_DrawPiece(&pos, &color, &p->dir, w->arg.blend, far ? w->texFar : w->tex, far, (f32)p->scale * w->arg.scale * p->size.x, (f32)p->scale * w->arg.scale * p->size.y, p->angle);

        p = (EftGndDustPart * __ptr32 __uptr )List_GetNext(&p->link);
    }
    Vu0Cur_Pop();
}
