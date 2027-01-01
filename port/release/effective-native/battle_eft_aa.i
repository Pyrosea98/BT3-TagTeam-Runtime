# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c" 2
# 1 "include/battle/eft_aa.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_aa.h" 2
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
# 6 "include/battle/eft_aa.h" 2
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
# 7 "include/battle/eft_aa.h" 2
# 21 "include/battle/eft_aa.h"
typedef struct EftAaVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftAaVec;


typedef struct EftAaVec8 {
    f32 x, y, z, w;
} __attribute__((aligned(8))) EftAaVec8;


typedef struct EftAaScr {
              s32 x;
              s32 y;
              s32 z;
              s32 unkC;
} EftAaScr;


typedef struct EftAaTask {
               u8 flags;
               u8 unk1;
               u16 id;
               u8 unk4[0x24];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftAaTask;


typedef struct EftAaXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftAaXyzf;

typedef struct EftAaRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftAaRgbaq;

typedef struct EftAaSt {
    f32 s, t;
} EftAaSt;



typedef struct EftGroundRgba {
    u8 c[4];
} EftGroundRgba;


typedef struct EftGroundPiece {
               ListNode node;
               u8 unk8[8];
               Vec4 pos;
               Vec4 unk20;
               Vec4 dir;
               Vec4 color;
               Vec4 vel;
               Vec4 size;
               Vec4 grow;
               Vec4 accel;
               EftGroundRgba colA;
               EftGroundRgba colB;
               s16 life;
               s16 lifeMax;
               s16 fade;
               s16 fadeMax;
               u16 tex;
               u8 unkA2[2];
               f32 rot;
               f32 spin;
               f32 speed;
               f32 drag;
               f32 unkB4;
               f32 unkB8;
               s32 flags;
} EftGroundPiece;


typedef struct EftGroundDef {
               Vec4 pos;
               Vec4 dir;
               Vec4 grav;
               EftGroundRgba colA;
               EftGroundRgba colB;
               s8 objId;
               u8 unk39[3];
               u16 tex;
               s16 life;
               s16 fade;
               s16 spin;
               u8 unk44[4];
               f32 grow;
               u8 unk4C[4];
               f32 speed;
               f32 speedRand;
               f32 drag;
               f32 gravity;
               f32 scale;
} EftGroundDef;

typedef struct EftGroundTexEntry {
              u64 tex0;
              u64 unk8;
} EftGroundTexEntry;


typedef struct EftGroundTex {
               EftGroundTexEntry entry[8];
               s32 unk80;
               s32 loaded;
} EftGroundTex;


typedef struct EftGroundWork {
                 u8 unk0[0xC8];
                 List * __ptr32 __uptr free;
                 List active;
                 u8 unkD8[0x62B4 - 0xD8];
                 s32 count;
} EftGroundWork;


typedef struct EftGroundSeg {
              s32 node;
              s32 end;
              s32 skipShort;
} EftGroundSeg;

typedef struct EftGroundQuadPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               struct {
        EftAaRgbaq rgbaq;
        EftAaSt st;
        EftAaXyzf xyz;
    } v[4];
} EftGroundQuadPkt;



typedef struct EftDelaySeDef {
              s32 seId;
              s32 delay;
} EftDelaySeDef;


typedef struct EftDelaySe {
              s32 objId;
              s32 seId;
              s32 delay;
} EftDelaySe;

typedef struct EftDelaySeMgr {
              void * __ptr32 __uptr list;
} EftDelaySeMgr;



typedef struct EftCharSlot {
              void * __ptr32 __uptr task;
              s32 on;
} EftCharSlot;


typedef struct EftCharSlots {





    EftCharSlot kind0[12];
    EftCharSlot kind1[12];
    EftCharSlot kind2[12];
    EftCharSlot kind3[12];
    EftCharSlot absorb[12];







} EftCharSlots;




typedef struct EftBladeDef {
               Vec4 base;
               Vec4 tip;
               Vec4 color;
               s32 layer;
               s32 chara;
               u8 unk38[8];
} EftBladeDef;


typedef struct EftBladeTrail {
                 EftAaVec edgeA[128];
                 EftAaVec edgeB[128];
                 EftAaVec lastA[4];
                 EftAaVec lastB[4];
                 s32 alpha[128];
                 s32 objId;
                 s32 unk1284;
                 s32 unk1288;
                 s32 tail;
                 s32 head;
                 s32 wasOut;
                 u8 unk1298[8];
} EftBladeTrail;


typedef struct EftBlade {
                 EftBladeTrail t;
                 Vec4 unk12A0;
} EftBlade;


typedef struct EftBladeMgr {
              void * __ptr32 __uptr list;
              s32 chara[2];
              u8 * __ptr32 __uptr color;
} EftBladeMgr;

typedef struct EftAaIVec {
    s32 x, y, z, w;
} EftAaIVec;

typedef struct EftBladeTriPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               struct {
        EftAaRgbaq rgbaq;
        EftAaXyzf xyz;
    } v[3];
               u64 nop;
} EftBladeTriPkt;
# 284 "include/battle/eft_aa.h"
typedef struct EftBlind {
              f32 alpha[2];
              s32 flags;
} EftBlind;

typedef struct EftBlindPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               EftAaRgbaq rgbaq;
               EftAaXyzf xyz0;
               EftAaXyzf xyz1;
} EftBlindPkt;
# 311 "include/battle/eft_aa.h"
typedef struct EftAnimPartArg {
               s32 chr;
               s32 mode;
               f32 life;
               u8 unkC[4];
               EftAaVec pos;
               EftAaVec dir;
               f32 size;
               void * __ptr32 __uptr tex;
               void * __ptr32 __uptr res;
               u8 unk3C[4];
} EftAnimPartArg;


typedef struct EftAnimPart {
               u8 obj[0x50];
               EftAnimPartArg arg;
               s32 type;
               s32 taskId;
               s32 flags;
               f32 delay;
               f32 hold;
               f32 fadeTime;
               f32 fade;
               f32 life;

    f32 localFloorOffset;
    s32 localFloorTechnique;
    s32 localFloorAge;

} EftAnimPart;



typedef struct EftAaOrbTailWork {
                 s32 * __ptr32 __uptr unk0;
                 s32 * __ptr32 __uptr unk4;
                 u8 res0[0x108];
                 u8 res[3][0x108];
                 s32 * __ptr32 __uptr unk428[3];
                 s32 * __ptr32 __uptr unk434[7];
                 u8 unk450[0xB958 - 0x450];
                 void * __ptr32 __uptr list;
                 u8 unkB95C[4];
} EftAaOrbTailWork;

typedef struct EftAaOrbTailMgr {
              EftAaOrbTailWork * __ptr32 __uptr w;
} EftAaOrbTailMgr;

ListNode *EftGndDust_MoveNode(List *from, List *to, ListNode *node);
u64 EftGndDust_GetTex(EftGroundTex *tex, s32 idx);
void EftGndDust_GetLightColors(u8 *colA, u8 *colB);
EftGroundPiece *EftGndDust_SpawnPiece(EftGroundWork *w, EftGroundDef *def, s32 flags, f32 size, f32 rot);
EftGroundPiece *EftGndDust_SpawnPieceEx(EftGroundWork *w, Vec4 *pos, Vec4 *dir, EftGroundRgba *colA, EftGroundRgba *colB,
                                       f32 sizeX, f32 sizeY, f32 growX, f32 growY, f32 speed, f32 drag, f32 rot,
                                       f32 spin, s16 life, s16 fade, s16 tex, f32 unkB8, f32 gravity, s32 flags);
void EftGndDust_SpawnBodyDust(EftGroundWork *w, EftGroundDef *def, f32 scale);
void EftGndDust_SpawnChip(EftGroundWork *w, Vec4 *pos, Vec4 *dir, EftGroundRgba *colA, EftGroundRgba *colB, s32 life,
                         s32 fade);
void EftGndDust_MakeFacingMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos);
s32 EftGndDust_IsOnScreen(EftAaScr *p);
void EftGndDust_DrawQuad(Vec4 *pos, Vec4 *color, Mtx44 *mtx, u64 tex0, f32 scale, f32 z0, f32 z1, f32 width, f32 u0,
                        f32 v0, f32 u1, f32 v1, u8 layer);
void EftGndDust_DrawPiece(Vec4 *pos, Vec4 *color, Vec4 *dir, s32 layer, u64 tex0, s32 along, f32 w, f32 h, f32 rot);

void EftDelaySe_Start(s32 objId, EftDelaySeDef *def, s32 count);
void EftDelaySeMgr_Init(EftAaTask *task);
void EftDelaySeMgr_Term(void);
void EftDelaySeMgr_Update(void);
void EftDelaySe_Init(EftAaTask *task, EftDelaySe *arg);
void EftDelaySe_Term(void);
void EftDelaySe_Update(EftAaTask *task);
void EftDelaySe_Reset(EftAaTask *task);

void EftCharSlotMgr_Init(void);
void EftCharSlotMgr_Term(void);
void EftCharSlotMgr_Update(void);
void EftCharSlotMgr_Reset(void);
void EftCharSlot_Set0(s32 objId, void *task);
void EftCharSlot_Clear0(s32 objId);
void *EftCharSlot_Get0(s32 objId);
void EftCharSlot_Set1(s32 objId, void *task);
void EftCharSlot_Clear1(s32 objId);
void *EftCharSlot_Get1(s32 objId);
void EftCharSlot_Set2(s32 objId, void *task);
void EftCharSlot_Clear2(s32 objId);
void *EftCharSlot_Get2(s32 objId);
void EftCharSlot_Set3(s32 objId, void *task);
void EftCharSlot_Clear3(s32 objId);
void *EftCharSlot_Get3(s32 objId);
void EftCharSlot_SetAbsorb(s32 objId, void *task);
void EftCharSlot_ClearAbsorb(s32 objId);
void *EftCharSlot_GetAbsorb(s32 objId);

void EftBlade_Create(s32 objId);
void EftBladeMgr_Init(EftAaTask *task);
void EftBladeMgr_Term(void);
void EftBladeMgr_Update(void);
void EftBlade_Init(EftAaTask *task, EftBladeTrail *arg);
void EftBlade_Term(void);
void EftBlade_Reset(void);
void EftBlade_AddPoint(EftBladeTrail *t, EftAaVec a, EftAaVec b, s32 objId);
void EftBlade_Update(EftAaTask *task);
void EftBlade_Draw(EftAaTask *task);
void EftBlade_Spline(EftAaVec *out, EftAaVec *p, f32 t);
u8 *EftBlade_GetColorPtr(void);
f32 EftBlade_GetColor(EftAaIVec *out);
EftBladeDef *EftBlade_FindDef(s32 objId);
s32 EftBlade_IsClipped(EftAaScr *p);

void EftBlind_Init(void);
void EftBlind_Update(void);
void EftBlind_Draw(void);
void EftBlind_Term(void);
void EftBlind_DrawOverlay(s32 view, s32 full, f32 alpha);

EftAaTask *EftAnimPart_Create(EftAnimPartArg *arg);
s32 EftAnimPart_Stop(EftAaTask *task);
s32 EftAnimPart_Kill(EftAaTask *task);
s32 EftAnimPart_SetType(EftAaTask *task, s32 type);
s32 EftAnimPart_SetPos(EftAaTask *task, Vec4 *pos);
s32 EftAnimPart_SetSize(EftAaTask *task, f32 size);
s32 EftAnimPart_SetDir(EftAaTask *task, Vec4 *dir);
s32 EftAnimPart_SetDelay(EftAaTask *task, f32 frames);
s32 EftAnimPart_SetHold(EftAaTask *task, f32 frames);
s32 EftAnimPart_SetFade(EftAaTask *task, f32 frames);
s32 EftAnimPart_IsAlive(EftAaTask *task);
void EftAnimPartMgr_Init(EftAaTask *task);
void EftAnimPartMgr_Term(void);
void EftAnimPartMgr_Update(void);
void EftAnimPart_Init(EftAaTask *task, EftAnimPartArg *arg);
void EftAnimPart_Term(EftAaTask *task);
void EftAnimPart_Reset(EftAaTask *task);
void EftAnimPart_Update(EftAaTask *task);
void EftAnimPart_Draw(EftAaTask *task);
s32 EftAnimPart_IsValid(EftAaTask *task);

void EftOrbTailMgr_Init(EftAaTask *task);
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c" 2







typedef struct EftAaBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftAaBattleWork;


typedef struct EftAaView {
                u8 unk0[0x40];
                f32 m[4][4];
                u8 unk80[0xC0];
                Mtx44 world2screen;
} EftAaView;

typedef struct EftAaOtEntry {
    struct EftAaOtPrim * __ptr32 __uptr head;
    struct EftAaOtPrim * __ptr32 __uptr tail;
} EftAaOtEntry;

typedef struct EftAaOtPrim {
    u32 tag;
    void * __ptr32 __uptr next;
} EftAaOtPrim;

typedef struct EftAaOtSlot {
    EftAaOtEntry layer[2];
} EftAaOtSlot;

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern f32 Rand_Float01(void);
extern void Vu0Cur_ProjectPointsStq(EftAaScr *xyz, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern void Mtx_ProjectPointsStq(EftAaScr *xyz, Vec4 *stq, Mtx44 *m, Vec4 *pos, Vec4 *uv, s32 n);
extern void Vec3_Lerp(Vec4 *out, Vec4 *up, Vec4 *dir, f32 angle);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(EftAaTask *task, s32 count, s32 workSize);
extern EftAaTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern s32 BtlScene_IsTimeStopped(void);
extern s32 BtlScene_IsCharStopped(s32 objId);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsSingleView(void);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern EftAaBattleWork *Battle_GetWork(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BattleReplay_IsActive(void);
extern u8 *BtlStage_GetLightColors(void);
extern s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);

extern s32 BtlCharApi_GetChara(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern f32 BtlCharApi_GetBlindRatio(s32 objId);
extern s32 BtlCharApi_HasWeaponOut(s32 objId);

extern s32 EftCam_IsActive(void);
extern s32 EftBurst_IsBusy(void);
extern void EftGfx_DrawSprite(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 layer,
                              s32 front, u64 tex0);
extern EftGroundPiece *EftGndDust_AllocPart(List *active, List *free);
extern void EftSprAnim_Create(void *obj, void *tex, void *res);
extern void EftSprAnim_Destroy(void *obj);
extern void EftSprAnim_Step(void *obj);
extern void EftSprAnim_Draw(void *obj);
extern s32 EftSprAnim_IsPlaying(void *obj);
extern void EftSprAnim_SetPos(void *obj, Vec4 *pos);
extern void EftSprAnim_SetDir(void *obj, Vec4 *dir);
extern void EftSprAnim_SetScale(void *obj, Vec4 *scale);
extern void EftSprAnim_SetColor(void *obj, Vec4 *color);
extern void EftSprAnim_SetDrawFlags(void *obj, s32 layer);
extern void EftSprAnim_KeepTextures(void *obj);
extern void BtlTask_SetDead(EftAaTask *task);
extern u64 EftVram_AddTex(void *entry, s32 a1, s32 a2);
extern void EftTexSet_Load16(u8 *res, s32 *entry);

extern EftAaView * __ptr32 __uptr gBtlCamView;
extern u8 * __ptr32 __uptr gOtCur;
extern EftAaOtSlot * __ptr32 __uptr gOtZ;
extern EftAaOtSlot * __ptr32 __uptr gOtLast;

extern EftGroundWork * __ptr32 __uptr gEftGndDust;
extern EftDelaySeMgr * __ptr32 __uptr gEftDelaySe;
extern EftCharSlots * __ptr32 __uptr gEftCharSlot;
extern EftBladeMgr * __ptr32 __uptr gEftBlade;
extern EftBlind * __ptr32 __uptr gEftBlind;
extern void * __ptr32 __uptr gEftAnimPartList;
extern EftAaOrbTailMgr * __ptr32 __uptr gEftOrbTail;

extern EftBladeDef gEftBladeDef[8];
extern u8 gEftBladeColor[0x20];
extern u8 gEftDelaySeClass[0x18];
extern u8 gEftBladeClass[0x18];
extern u8 gEftAnimPartClass[0x18];
extern Vec4 D_002EC2C0;




ListNode *EftGndDust_MoveNode(List *from, List *to, ListNode *node) {
    ListNode * __ptr32 __uptr next = 0;

    if (node != 0) {
        next = List_GetNext(node);
        List_Remove(from, node);
        List_PushBack(to, node);
    }
    return next;
}


u64 EftGndDust_GetTex(EftGroundTex *tex, s32 idx) {
    s32 bit = 1 << idx;

    if (!(tex->loaded & bit)) {
        tex->entry[idx].tex0 = EftVram_AddTex(&tex->entry[idx], 1, 0);
        tex->loaded |= bit;
    }
    return tex->entry[idx].tex0;
}


void EftGndDust_GetLightColors(u8 *colA, u8 *colB) {
    u8 * __ptr32 __uptr src;

    if (gEftGndDust != 0) {
        src = BtlStage_GetLightColors();
        if (src != 0) {
            colA[0] = src[0];
            colA[1] = src[1];
            colA[2] = src[2];
            colA[3] = src[3];
            colB[0] = src[4];
            colB[1] = src[5];
            colB[2] = src[6];
            colB[3] = src[7];
        } else {
            colA[0] = 0x80;
            colA[1] = 0x80;
            colA[2] = 0x80;
            colA[3] = 0x80;
            colB[0] = 0x80;
            colB[1] = 0x80;
            colB[2] = 0x80;
            colB[3] = 0;
        }
        colA[3] += 8;
        colB[3] += 8;
    }
}


EftGroundPiece *EftGndDust_SpawnPiece(EftGroundWork *w, EftGroundDef *def, s32 flags, f32 size, f32 rot) {
    EftGroundPiece * __ptr32 __uptr p = EftGndDust_AllocPart(&w->active, w->free);
    f32 spin;

    if (p != 0) {
        Vec4_Copy(&p->pos, &def->pos);
        Vec4_Copy(&p->dir, &def->dir);
        Vec4_Set(&p->color, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f);
        Vec3_Scale(&p->accel, &def->grav, def->gravity * def->scale + def->speedRand);
        Vec3_Normalize(&p->dir, &p->dir);
        Vec4_Set(&p->size, size, size, 0x800000p-23f, 0x800000p-23f);
        Vec4_Set(&p->grow, def->grow, def->grow, 0x800000p-23f, 0x800000p-23f);
        p->colA = def->colA;
        p->colB = def->colB;
        p->speed = (def->speed + def->speedRand * Rand_Float01()) * def->scale;
        p->drag = def->drag;
        p->lifeMax = p->life = (f32)def->life;
        p->fade = p->fadeMax = (f32)def->fade;
        p->unkB4 = 0x800000p-23f;
        p->unkB8 = 0x800000p-23f;
        p->rot = rot;
        p->tex = def->tex;
        spin = (f32)def->spin * 0xccccccp-27f;
        p->spin = spin;
        p->spin = Rand_Float01() > 0x800000p-24f ? -spin : spin;
        Vec3_Scale(&p->vel, &p->dir, p->speed);
        p->flags = 2;
        if (flags != 0) {
            p->flags = flags | 2;
        }
        gEftGndDust->count++;
        return p;
    }
    return p;
}



EftGroundPiece *EftGndDust_SpawnPieceEx(EftGroundWork *w, Vec4 *pos, Vec4 *dir, EftGroundRgba *colA, EftGroundRgba *colB,
                                       f32 sizeX, f32 sizeY, f32 growX, f32 growY, f32 speed, f32 drag, f32 rot,
                                       f32 spin, s16 life, s16 fade, s16 tex, f32 unkB8, f32 gravity, s32 flags) {
    EftGroundPiece * __ptr32 __uptr p = EftGndDust_AllocPart(&w->active, w->free);

    if (p != 0) {
        Vec4_Copy(&p->pos, pos);
        Vec4_Copy(&p->dir, dir);
        Vec4_Set(&p->color, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f);
        Vec4_Set(&p->accel, 0x0p0f, -gravity, 0x0p0f, 0x800000p-23f);
        Vec3_Normalize(&p->dir, &p->dir);
        Vec4_Set(&p->size, sizeX, sizeY, 0x800000p-23f, 0x800000p-23f);
        Vec4_Set(&p->grow, growX, growY, 0x800000p-23f, 0x800000p-23f);
        p->colA = *colA;
        p->colB = *colB;
        p->speed = speed;
        p->drag = drag;
        p->life = life;
        p->fadeMax = fade;
        p->lifeMax = life;
        p->fade = fade;
        p->unkB4 = 0x800000p-23f;
        p->unkB8 = unkB8;
        p->rot = rot;
        p->tex = tex;
        p->spin = spin;
        p->spin = Rand_Float01() > 0x800000p-24f ? -spin : spin;
        Vec3_Scale(&p->vel, &p->dir, p->speed);
        p->flags = 2;
        if (flags != 0) {
            p->flags = flags | 2;
        }
        gEftGndDust->count++;
        return p;
    }
    return p;
}






void EftGndDust_SpawnBodyDust(EftGroundWork *w, EftGroundDef *def, f32 scale) {
    EftGroundSeg seg[10] = {
        { 3, -1, 0 }, { 0xB, 8, 0 }, { 0xF, 0xC, 0 }, { 0x15, -1, 0 }, { 0x23, -1, 0 },
        { 0x12, 0x15, 1 }, { 0x20, 0x23, 1 }, { 8, 0x12, 1 }, { 0xC, 0x20, 1 }, { 0x30, -1, 0 },
    };
    EftAaVec pos;
    EftAaVec start;
    EftAaVec step;
    EftAaVec center;
    EftAaVec dir = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftAaVec delta;
    EftAaVec unkE0;
    EftAaVec unkF0;
    f32 h;
    s32 i;
    s32 j;
    s32 n;

    h = BtlCharApi_GetHeight(def->objId) * 0x800000p-25f;
    if (h < 0xc00000p-21f) {
        h = 0xc00000p-21f;
    }
    BtlCharApi_GetNodePos(def->objId, 3, (Vec4 * __ptr32 __uptr )&center);
    for (i = 0; i < 10; i++) {
        BtlCharApi_GetNodePos(def->objId, seg[i].node, (Vec4 * __ptr32 __uptr )&pos);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&start, (Vec4 * __ptr32 __uptr )&pos);
        if (seg[i].end >= 0) {
            f32 len;

            BtlCharApi_GetNodePos(def->objId, seg[i].end, (Vec4 * __ptr32 __uptr )&delta);
            Vec4_Sub((Vec4 * __ptr32 __uptr )&delta, (Vec4 * __ptr32 __uptr )&delta, (Vec4 * __ptr32 __uptr )&pos);
            len = Vec3_Length((Vec4 * __ptr32 __uptr )&delta);
            if (h < len) {
                n = len / h + 0x800000p-23f;
                Vec3_Scale((Vec4 * __ptr32 __uptr )&step, (Vec4 * __ptr32 __uptr )&delta, 0x800000p-23f / (f32)n);
            } else {
                Vec4_Set((Vec4 * __ptr32 __uptr )&step, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
                n = 1;
                if (seg[i].skipShort != 0) {
                    n = 0;
                }
            }
        } else {
            Vec4_Set((Vec4 * __ptr32 __uptr )&step, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            n = 1;
        }
        for (j = 0; j < n; j++) {
            f32 extra;
            f32 life;

            Port_Rand();
            extra = ((f32)Port_Rand() / 0xffffffp7f * 0xc00000p-23f + h) * scale;
            Port_Rand();
            life = (f32)Port_Rand() / 0xffffffp7f * 0x800000p-24f + 0xb33333p-24f;
            pos.x = start.x + (f32)j * step.x;
            pos.y = start.y + (f32)j * step.y;
            pos.z = start.z + (f32)j * step.z;
            Vec3_Sub((Vec4 * __ptr32 __uptr )&dir, (Vec4 * __ptr32 __uptr )&pos, (Vec4 * __ptr32 __uptr )&center);
            Vec3_Normalize((Vec4 * __ptr32 __uptr )&dir, (Vec4 * __ptr32 __uptr )&dir);
            Vec4_Set((Vec4 * __ptr32 __uptr )&unkE0, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x0p0f);
            ({ __auto_type __r2l1 = (0x80 - Port_Rand() % 32); __auto_type __r2l2 = (0x800000p-16f); __auto_type __r2l3 = (0x800000p-16f); __auto_type __r2l4 = (0x800000p-16f); __auto_type __r2l5 = ((Vec4 * __ptr32 __uptr )&unkF0); Vec4_Set(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
            dir.w = 0x800000p-23f;
            pos.w = 0x800000p-23f;
            Vec4_Copy(&def->pos, (Vec4 * __ptr32 __uptr )&pos);
            Vec4_Copy(&def->dir, (Vec4 * __ptr32 __uptr )&dir);
            Vec4_Set(&def->grav, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
            def->life = life * 0xf00000p-19f;
            def->fade = 5;
            def->grow = 0xccccccp-27f;
            def->drag = 0xccccccp-24f;
            def->gravity = 0xa3d70ap-30f;
            def->spin = 0;
            def->speed = 0xc00000p-23f;
            def->speedRand = 0x0p0f;
            ({ __auto_type __r2l6 = ((f32)Port_Rand() / 0xffffffp7f * 0xc90fdap-21f); __auto_type __r2l7 = (extra); __auto_type __r2l8 = (def); __auto_type __r2l9 = (w); EftGndDust_SpawnPiece(__r2l9, __r2l8, 0, __r2l7, __r2l6); });
        }
    }
}
# 352 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
void EftGndDust_SpawnChip(EftGroundWork *w, Vec4 *pos, Vec4 *dir, EftGroundRgba *colA, EftGroundRgba *colB, s32 life,
                         s32 fade) {
    EftAaVec off;
    EftAaVec p;
    EftAaVec d;
    EftAaVec q = { 0 };
    EftAaVec8 up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };

    q.w = 0x800000p-23f;
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&d, dir);
    d.w = 0x800000p-23f;
    d.y = 0x0p0f;
    ({ __auto_type __r2l10 = ((f32)Port_Rand() / 0xffffffp7f * 0xa00000p-21f + 0x800000p-21f); __auto_type __r2l11 = ((Vec4 * __ptr32 __uptr )&d); __auto_type __r2l12 = ((Vec4 * __ptr32 __uptr )&off); Vec4_Scale(__r2l12, __r2l11, __r2l10); });
    Vec4_Add((Vec4 * __ptr32 __uptr )&p, pos, (Vec4 * __ptr32 __uptr )&off);
    p.y += 0xe00000p-21f;
    Vec3_Lerp((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&up, (Vec4 * __ptr32 __uptr )&d, 0x800000p-24f);
    EftGndDust_SpawnPieceEx(w, (Vec4 * __ptr32 __uptr )&p, (Vec4 * __ptr32 __uptr )&q, colA, colB, 0xccccccp-24f, 0x800000p-23f, 0x0p0f, 0xccccccp-26f, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x0p0f,
                           (f32)life, (f32)fade, 10, 0x800000p-23f, 0x0p0f, 0x50);
}


void EftGndDust_MakeFacingMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos) {
    EftAaVec v;
    EftAaVec x;
    EftAaVec y;
    EftAaVec z;
    EftAaVec cam;
    f32 d;
    f32 half = 0x0p0f;

    cam.x = gBtlCamView->m[0][2];
    cam.y = gBtlCamView->m[1][2];
    cam.z = gBtlCamView->m[2][2];
    cam.w = 0x800000p-23f;
    d = Vec3_Dot((Vec4 * __ptr32 __uptr )&cam, dir);
    if (d < 0x0p0f) {
        d = -d;
        v.x = -cam.x;
        v.y = -cam.y;
        v.z = -cam.z;
        v.w = 0x800000p-23f;
        half = d * 0x800000p-24f;
    } else {
        half = d * 0x800000p-24f;
        v.x = cam.x;
        v.y = cam.y;
        v.z = cam.z;
        v.w = 0x800000p-23f;
    }
    Vec4_Sub((Vec4 * __ptr32 __uptr )&v, dir, (Vec4 * __ptr32 __uptr )&v);
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&v, (Vec4 * __ptr32 __uptr )&v);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&v, (Vec4 * __ptr32 __uptr )&v, half);
    z.x = dir->x + v.x;
    z.y = dir->y + v.y;
    z.z = dir->z + v.z;
    z.w = 0x800000p-23f;
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&z, (Vec4 * __ptr32 __uptr )&z);
    Vec3_Cross((Vec4 * __ptr32 __uptr )&x, (Vec4 * __ptr32 __uptr )&cam, (Vec4 * __ptr32 __uptr )&z);
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&x, (Vec4 * __ptr32 __uptr )&x);
    Vec3_Cross((Vec4 * __ptr32 __uptr )&y, (Vec4 * __ptr32 __uptr )&x, (Vec4 * __ptr32 __uptr )&z);
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&y, (Vec4 * __ptr32 __uptr )&y);
    Mtx_StoreIdentity(out);
    out->m[0][0] = x.x;
    out->m[1][0] = y.x;
    out->m[2][0] = z.x;
    out->m[0][1] = x.y;
    out->m[1][1] = y.y;
    out->m[2][1] = z.y;
    out->m[0][2] = x.z;
    out->m[1][2] = y.z;
    out->m[2][2] = z.z;
    out->m[3][0] = pos->x;
    out->m[3][1] = pos->y;
    out->m[3][2] = pos->z;
}


s32 EftGndDust_IsOnScreen(EftAaScr *p) {
    s32 r;

    if (p->z <= 0) {
        return 0;
    }
    if (p->x > 0xFFEF) {
        return 0;
    }
    if (p->x <= 0) {
        return 0;
    }
    r = p->y > 0;
    if (p->y > 0xFFEF) {
        r = 0;
    }
    return r;
}



void EftGndDust_DrawQuad(Vec4 *pos, Vec4 *color, Mtx44 *mtx, u64 tex0, f32 scale, f32 z0, f32 z1, f32 width, f32 u0,
                        f32 v0, f32 u1, f32 v1, u8 layer) {
    EftAaVec c[4];
    EftAaVec stq[4];
    EftAaVec uv[4];
    EftAaScr scr[4];
    EftGroundQuadPkt * __ptr32 __uptr p;
    EftAaOtEntry * __ptr32 __uptr e;
    f32 hw;
    f32 n;
    f32 f;
    s32 i;
    s32 l;
    s32 z;

    if (EftBurst_IsBusy()) {
        return;
    }
    if (color->w <= 0x0p0f) {
        return;
    }
    hw = scale * width * 0x800000p-24f;
    n = scale * z0;
    f = scale * z1;
    Vec4_Set((Vec4 * __ptr32 __uptr )&c[0], -hw, 0x0p0f, n, 0x800000p-23f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&c[1], hw, 0x0p0f, n, 0x800000p-23f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&c[2], -hw, 0x0p0f, f, 0x800000p-23f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&c[3], hw, 0x0p0f, f, 0x800000p-23f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&uv[0], u0, v0, 0x800000p-23f, 0x0p0f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&uv[1], u1, v0, 0x800000p-23f, 0x0p0f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&uv[2], u0, v1, 0x800000p-23f, 0x0p0f);
    Vec4_Set((Vec4 * __ptr32 __uptr )&uv[3], u1, v1, 0x800000p-23f, 0x0p0f);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4((Vec4 * __ptr32 __uptr )&c[i], mtx, (Vec4 * __ptr32 __uptr )&c[i]);
        Vec4_Add((Vec4 * __ptr32 __uptr )&c[i], (Vec4 * __ptr32 __uptr )&c[i], pos);
        c[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPointsStq(scr, (Vec4 * __ptr32 __uptr )stq, (Vec4 * __ptr32 __uptr )c, (Vec4 * __ptr32 __uptr )uv, 4);
    for (i = 0; i < 4; i++) {
        if (!EftGndDust_IsOnScreen(&scr[i])) {
            return;
        }
    }
    p = (EftGroundQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u8 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    p->dmaTag = 0x20000008;
    p->vif1 = 0x50000008;
    p->prim = 0x5C;
    p->vif0 = 0x10000000;
    p->gifTag = 0xE400000000008001;
    p->regs = 0x42142142142160;
    p->next = 0;
    p->v[0].rgbaq.r = color->x;
    p->v[0].rgbaq.g = color->y;
    p->v[0].rgbaq.b = color->z;
    p->v[0].rgbaq.a = color->w;
    p->v[0].rgbaq.q = stq[0].z;
    p->v[1].rgbaq.r = color->x;
    p->v[1].rgbaq.g = color->y;
    p->v[1].rgbaq.b = color->z;
    p->v[1].rgbaq.a = color->w;
    p->v[1].rgbaq.q = stq[1].z;
    p->v[2].rgbaq.r = color->x;
    p->v[2].rgbaq.g = color->y;
    p->v[2].rgbaq.b = color->z;
    p->v[2].rgbaq.a = color->w;
    p->v[2].rgbaq.q = stq[2].z;
    p->v[3].rgbaq.r = color->x;
    p->v[3].rgbaq.g = color->y;
    p->v[3].rgbaq.b = color->z;
    p->v[3].rgbaq.a = color->w;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->v[3].rgbaq.q = stq[3].z;
    p->v[0].st.s = stq[0].x;
    p->v[0].st.t = stq[0].y;
    p->v[1].st.s = stq[1].x;
    p->v[1].st.t = stq[1].y;
    p->v[2].st.s = stq[2].x;
    p->v[2].st.t = stq[2].y;
    p->v[3].st.s = stq[3].x;
    p->v[3].st.t = stq[3].y;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    p->tex0 = tex0;
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = p;
    e->tail = (EftAaOtPrim * __ptr32 __uptr )p;
}







void EftGndDust_DrawPiece(Vec4 *pos, Vec4 *color, Vec4 *dir, s32 layer, u64 tex0, s32 along, f32 w, f32 h, f32 rot) {
    Mtx44 m;

    if (along != 0) {
        EftGndDust_MakeFacingMtx(&m, dir, &D_002EC2C0);
        EftGndDust_DrawQuad(pos, color, &m, tex0, 0x800000p-23f, h, 0x0p0f, w, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, layer);
    } else {
        EftGfx_DrawSprite(pos, color, w, h, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, rot, layer, 0, tex0);
    }
}






typedef struct EftDelaySeArg {
              s32 objId;
              struct {
        EftDelaySeDef def;
        s32 unk8;
    } s;
} EftDelaySeArg;


void EftDelaySe_Start(s32 objId, EftDelaySeDef *def, s32 count) {
    EftDelaySeArg arg;
    s32 i;

    for (i = 0; i < count; i++) {
        memset(&arg.s, 0, sizeof(arg.s));
        arg.objId = objId;
        arg.s.def = def[i];
        BtlTaskList_AddTail(gEftDelaySe->list, gEftDelaySeClass, &arg);
    }
}


void EftDelaySeMgr_Init(EftAaTask *task) {
    gEftDelaySe = ({ __auto_type __r2l13 = (sizeof(EftDelaySeMgr)); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l14, __r2l13); });
    gEftDelaySe->list = 0;
    gEftDelaySe->list = BtlTask_CreateChildList(task, 5, sizeof(EftDelaySe));
}


void EftDelaySeMgr_Term(void) {
    if (gEftDelaySe != 0) {
        ({ __auto_type __r2l15 = (gEftDelaySe); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
        gEftDelaySe = 0;
    }
}


void EftDelaySeMgr_Update(void) {
}


void EftDelaySe_Init(EftAaTask *task, EftDelaySe *arg) {
    EftDelaySe * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftDelaySe));
    *w = *arg;
}


void EftDelaySe_Term(void) {
}


void EftDelaySe_Update(EftAaTask *task) {
    EftDelaySe * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsCharStopped(w->objId)) {
        if (--w->delay <= 0) {
            Snd_PlaySeEx(4, w->seId, 0x7F, 0x40, 0);
            BtlTask_SetDead(task);
        }
    }
}


void EftDelaySe_Reset(EftAaTask *task) {
    BtlTask_SetDead(task);
}




void EftCharSlotMgr_Init(void) {
    gEftCharSlot = ({ __auto_type __r2l17 = (sizeof(EftCharSlots)); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l18, __r2l17); });
    memset(gEftCharSlot, 0, sizeof(EftCharSlots));
}


void EftCharSlotMgr_Term(void) {
    ({ __auto_type __r2l19 = (gEftCharSlot); __auto_type __r2l20 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l20, __r2l19); });
    gEftCharSlot = 0;
}


void EftCharSlotMgr_Update(void) {
}


void EftCharSlotMgr_Reset(void) {
}


void EftCharSlot_Set0(s32 objId, void *task) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind0[objId];

    if (task != 0) {
        s->task = task;
        s->on = 1;
    }
}


void EftCharSlot_Clear0(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind0[objId];

    s->task = 0;
    s->on = 0;
}


void *EftCharSlot_Get0(s32 objId) {
    return gEftCharSlot->kind0[objId].task;
}


void EftCharSlot_Set1(s32 objId, void *task) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind1[objId];

    if (task != 0) {
        s->task = task;
        s->on = 1;
    }
}


void EftCharSlot_Clear1(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind1[objId];

    s->task = 0;
    s->on = 0;
}


void *EftCharSlot_Get1(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind1[objId];

    return s->task;
}


void EftCharSlot_Set2(s32 objId, void *task) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind2[objId];

    if (task != 0) {
        s->task = task;
        s->on = 1;
    }
}


void EftCharSlot_Clear2(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind2[objId];

    s->task = 0;
    s->on = 0;
}


void *EftCharSlot_Get2(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind2[objId];

    return s->task;
}


void EftCharSlot_Set3(s32 objId, void *task) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind3[objId];

    if (task != 0) {
        s->task = task;
        s->on = 1;
    }
}


void EftCharSlot_Clear3(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind3[objId];

    s->task = 0;
    s->on = 0;
}


void *EftCharSlot_Get3(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->kind3[objId];

    return s->task;
}


void EftCharSlot_SetAbsorb(s32 objId, void *task) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->absorb[objId];

    if (task != 0) {
        s->task = task;
        s->on = 1;
    }
}


void EftCharSlot_ClearAbsorb(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->absorb[objId];

    s->task = 0;
    s->on = 0;
}


void *EftCharSlot_GetAbsorb(s32 objId) {
    EftCharSlot * __ptr32 __uptr s = &gEftCharSlot->absorb[objId];

    return s->task;
}




void EftBlade_Create(s32 objId) {
    EftBladeTrail arg;

    memset(&arg, 0, sizeof(arg));
    arg.objId = objId;
    arg.unk1284 = Port_Rand() % 30 + 60;
    BtlTaskList_AddTail(gEftBlade->list, gEftBladeClass, &arg);
}


void EftBladeMgr_Init(EftAaTask *task) {
    EftBladeDef * __ptr32 __uptr d = gEftBladeDef;

    Vec4_Set(&d[0].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[0].tip, 0x0p0f, 0x0p0f, (-0xa80000p-20f), 0x800000p-23f);
    Vec4_Set(&d[0].color, 0xd40000p-18f, 0x930000p-16f, 0xf20000p-16f, 0xdb0000p-16f);
    d[0].chara = 0x3E;
    d[0].layer = 1;
    Vec4_Set(&d[1].base, (-0xc00000p-23f), 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[1].tip, (-0xc00000p-23f), 0x0p0f, (-0xe80000p-20f), 0x800000p-23f);
    Vec4_Set(&d[1].color, 0xdc0000p-16f, 0x0p0f, 0x960000p-16f, 0xd70000p-16f);
    d[1].layer = 0;
    d[1].chara = 0x8A;
    Vec4_Set(&d[2].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[2].tip, 0x0p0f, 0x0p0f, (-0x819999p-20f), 0x800000p-23f);
    Vec4_Set(&d[2].color, 0xd40000p-18f, 0x930000p-16f, 0xf20000p-16f, 0xdb0000p-16f);
    d[2].layer = 1;
    d[2].chara = 0x27;
    Vec4_Set(&d[3].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[3].tip, 0x0p0f, 0x0p0f, (-0x819999p-20f), 0x800000p-23f);
    Vec4_Set(&d[3].color, 0xd40000p-18f, 0x930000p-16f, 0xf20000p-16f, 0xdb0000p-16f);
    d[3].layer = 1;
    d[3].chara = 0x28;
    Vec4_Set(&d[4].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[4].tip, 0x0p0f, 0x0p0f, (-0x880000p-20f), 0x800000p-23f);
    Vec4_Set(&d[4].color, 0xdc0000p-16f, 0xdc0000p-16f, 0xf00000p-16f, 0xff0000p-16f);
    d[4].layer = 0;
    d[4].chara = 0x3C;
    Vec4_Set(&d[5].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[5].tip, 0x0p0f, 0x0p0f, (-0xa80000p-20f), 0x800000p-23f);
    Vec4_Set(&d[5].color, 0xdc0000p-16f, 0xdc0000p-16f, 0xf00000p-16f, 0xff0000p-16f);
    d[5].layer = 0;
    d[5].chara = 0x94;
    Vec4_Set(&d[6].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[6].tip, 0x0p0f, 0x0p0f, (-0x800000p-19f), 0x800000p-23f);
    Vec4_Set(&d[6].color, 0x0p0f, 0x0p0f, 0x0p0f, 0xe60000p-16f);
    d[6].layer = 0;
    d[6].chara = 0x6F;
    Vec4_Set(&d[7].base, 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f);
    Vec4_Set(&d[7].tip, 0x0p0f, 0x0p0f, (-0x800000p-19f), 0x800000p-23f);
    Vec4_Set(&d[7].color, 0x0p0f, 0x0p0f, 0x0p0f, 0xe60000p-16f);
    d[7].layer = 0;
    d[7].chara = 0x61;
    gEftBlade = ({ __auto_type __r2l21 = (sizeof(EftBladeMgr)); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l22, __r2l21); });
    memset(gEftBlade, 0, sizeof(EftBladeMgr));
    gEftBlade->color = gEftBladeColor;
    gEftBlade->list = BtlTask_CreateChildList(task, 2, sizeof(EftBlade));
    gEftBlade->chara[0] = BtlCharApi_GetChara(0);
    gEftBlade->chara[1] = BtlCharApi_GetChara(1);
    EftBlade_Create(0);
    EftBlade_Create(1);
}


void EftBladeMgr_Term(void) {
    if (gEftBlade != 0) {
        ({ __auto_type __r2l23 = (gEftBlade); __auto_type __r2l24 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l24, __r2l23); });
        gEftBlade = 0;
    }
}


void EftBladeMgr_Update(void) {
}


void EftBlade_Init(EftAaTask *task, EftBladeTrail *arg) {
    EftBlade * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftBlade));
    w->t = *arg;
    w->unk12A0.x = (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-19f;
    w->unk12A0.y = (-0xa00000p-20f);
    w->unk12A0.z = (f32)Port_Rand() / 0xffffffp7f * 0xa00000p-19f;
    w->unk12A0.w = 0x800000p-23f;
}


void EftBlade_Term(void) {
}


void EftBlade_Reset(void) {
}
# 916 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
void EftBlade_AddPoint(EftBladeTrail *t, EftAaVec a, EftAaVec b, s32 objId) {
    s32 head = t->head;
    s32 p4 = (head + 0x7C) & 0x7F;
    s32 p3 = (head + 0x7D) & 0x7F;
    s32 p1 = (head + 0x7F) & 0x7F;
    s32 p2 = (head + 0x7E) & 0x7F;
    s32 tail = t->tail;
    s32 i;

    if (t->wasOut != BtlCharApi_HasWeaponOut(objId) && t->wasOut == 0) {
        for (i = 0; i < 4; i++) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastA[i], (Vec4 * __ptr32 __uptr )&a);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastB[i], (Vec4 * __ptr32 __uptr )&b);
        }
    }
    t->wasOut = BtlCharApi_HasWeaponOut(objId);
    if (BtlCharApi_HasWeaponOut(objId)) {
        for (i = 0; i < 3; i++) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastA[i], (Vec4 * __ptr32 __uptr )&t->lastA[i + 1]);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastB[i], (Vec4 * __ptr32 __uptr )&t->lastB[i + 1]);
        }
        Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastA[3], (Vec4 * __ptr32 __uptr )&a);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&t->lastB[3], (Vec4 * __ptr32 __uptr )&b);
    }
    if (head == tail || p1 == tail || p2 == tail || p3 == tail || p4 == tail) {
        if (BtlCharApi_HasWeaponOut(objId)) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeA[head], (Vec4 * __ptr32 __uptr )&a);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeB[head], (Vec4 * __ptr32 __uptr )&b);
            t->alpha[head] = 0x51;
            head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
        }
    } else {
        if (BtlCharApi_HasWeaponOut(objId)) {
            EftAaVec sa;
            EftAaVec sb;
            EftAaVec d;

            Vec4_Sub((Vec4 * __ptr32 __uptr )&d, (Vec4 * __ptr32 __uptr )&t->lastA[3], (Vec4 * __ptr32 __uptr )&t->lastA[2]);
            if (!(Vec3_Length((Vec4 * __ptr32 __uptr )&d) <= 0x800000p-23f)) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&sa, (Vec4 * __ptr32 __uptr )&t->edgeA[p1]);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&sb, (Vec4 * __ptr32 __uptr )&t->edgeB[p1]);
                EftBlade_Spline(&t->edgeA[p1], t->lastA, 0xccccccp-27f);
                EftBlade_Spline(&t->edgeB[p1], t->lastB, 0xccccccp-27f);
                t->alpha[p1] = 0x4C;
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0xccccccp-26f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0xccccccp-26f); t->alpha[head] = 0x4E; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0x999999p-25f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0x999999p-25f); t->alpha[head] = 0x50; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0xccccccp-25f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0xccccccp-25f); t->alpha[head] = 0x52; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0x800000p-24f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0x800000p-24f); t->alpha[head] = 0x54; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0x999999p-24f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0x999999p-24f); t->alpha[head] = 0x56; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0xb33333p-24f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0xb33333p-24f); t->alpha[head] = 0x58; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0xccccccp-24f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0xccccccp-24f); t->alpha[head] = 0x5A; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                EftBlade_Spline(&t->edgeA[head], t->lastA, 0xe66666p-24f); EftBlade_Spline(&t->edgeB[head], t->lastB, 0xe66666p-24f); t->alpha[head] = 0x5C; head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
                Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeA[head], (Vec4 * __ptr32 __uptr )&sa);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeB[head], (Vec4 * __ptr32 __uptr )&sb);
                t->alpha[head] = 0x5E;
                head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
            }
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeA[head], (Vec4 * __ptr32 __uptr )&a);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&t->edgeB[head], (Vec4 * __ptr32 __uptr )&b);
            t->alpha[head] = 0x60;
            head = (head + 1) & 0x7F; if (head == tail) { tail = (tail + 1) & 0x7F; }
        }
    }
    t->tail = tail;
    t->head = head;
}
# 995 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
void EftBlade_Update(EftAaTask *task) {
    EftBladeTrail * __ptr32 __uptr t = task->work;
    Mtx44 m;
    EftAaVec a;
    EftAaVec b;
    EftAaVec blade[2] = { { 0x0p0f, 0x0p0f, (-0xc00000p-23f), 0x800000p-23f }, { 0x0p0f, 0x0p0f, (-0xa80000p-20f), 0x800000p-23f } };
    s32 head = t->head;
    s32 tail = t->tail;
    s32 i;
    s32 j;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    for (i = tail; i != head; i = (i + 1) & 0x7F) {
        if (t->alpha[i] > 0) {
            t->alpha[i] -= 0x14;
            if (t->alpha[i] <= 0) {
                t->alpha[i] = 0;
                t->tail = i;
            }
        }
    }
    if (BtlCharApi_HasWeaponOut(t->objId)) {
        for (j = 0; j < 8; j++) {
            if (gEftBladeDef[j].chara == BtlCharApi_GetChara(t->objId)) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&blade[0], &gEftBladeDef[j].base);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&blade[1], &gEftBladeDef[j].tip);
            }
        }
        BtlCharApi_GetNodeMtx(t->objId, 0x40, &m);
        Mtx_MulVec4((Vec4 * __ptr32 __uptr )&a, &m, (Vec4 * __ptr32 __uptr )&blade[0]);
        Mtx_MulVec4((Vec4 * __ptr32 __uptr )&b, &m, (Vec4 * __ptr32 __uptr )&blade[1]);
        EftBlade_AddPoint(t, a, b, t->objId);
    } else {
        t->wasOut = 0;
    }
}


static inline u64 EftBlade_MakePrim(s32 type, s32 abe, s32 ctx) {
    return ((u64)ctx << 9) | ((u64)abe << 6) | type;
}


void EftBlade_Draw(EftAaTask *task) {
    EftBladeTrail * __ptr32 __uptr t = task->work;
    EftAaVec uv[3] = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0x800000p-23f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f } };
    EftAaVec pos[3];
    EftAaScr scr[3];
    EftAaVec stq[3];
    EftAaIVec col;
    s32 alpha[3];
    s32 head = t->head;
    s32 p3 = (head + 0x7D) & 0x7F;
    s32 p2 = (head + 0x7E) & 0x7F;
    s32 p1 = (head + 0x7F) & 0x7F;
    s32 p4 = (head + 0x7C) & 0x7F;
    s32 i = t->tail;
    EftBladeDef * __ptr32 __uptr def;
    f32 aScale;
    s32 k;

    if (BtlCharApi_IsHidden(t->objId)) {
        return;
    }
    if (head == i || p1 == i || p2 == i || p3 == i || p4 == i) {
        return;
    }
    EftBlade_GetColor(&col);
    def = EftBlade_FindDef(t->objId);
    if (def == 0) {
        return;
    }
    col.x = def->color.x;
    col.y = def->color.y;
    col.z = def->color.z;
    col.w = def->color.w;
    aScale = (f32)col.w / 0xff0000p-16f;
    while (i != head) {
        i = (i + 1) & 0x7F;
        if (i == p1) {
            break;
        }
        if (t->alpha[i] == 0) {
            continue;
        }
        for (k = 0; k < 2; k++) {
            EftBladeTriPkt * __ptr32 __uptr p;
            EftAaOtEntry * __ptr32 __uptr e;
            s32 abe = 1;
            s32 layer;
            s32 l;
            s32 z;

            if (k & 1) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[0], (Vec4 * __ptr32 __uptr )&t->edgeA[i]);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[1], (Vec4 * __ptr32 __uptr )&t->edgeB[i]);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[2], (Vec4 * __ptr32 __uptr )&t->edgeA[(i + 1) & 0x7F]);
                uv[0].x = 0x800000p-23f;
                uv[0].y = 0x0p0f;
                uv[1].x = 0x0p0f;
                uv[1].y = 0x0p0f;
                uv[2].x = 0x800000p-23f;
                uv[2].y = 0x0p0f;
                alpha[1] = t->alpha[i];
                alpha[0] = 0;
                alpha[2] = 0;
            } else {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[0], (Vec4 * __ptr32 __uptr )&t->edgeB[i]);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[1], (Vec4 * __ptr32 __uptr )&t->edgeA[(i + 1) & 0x7F]);
                Vec4_Copy((Vec4 * __ptr32 __uptr )&pos[2], (Vec4 * __ptr32 __uptr )&t->edgeB[(i + 1) & 0x7F]);
                uv[0].x = 0x0p0f;
                uv[0].y = 0x0p0f;
                uv[1].x = 0x800000p-23f;
                uv[1].y = 0x0p0f;
                uv[2].x = 0x0p0f;
                uv[2].y = 0x0p0f;
                alpha[0] = t->alpha[i];
                alpha[2] = t->alpha[(i + 1) & 0x7F];
                alpha[1] = 0;
            }
            pos[0].w = 0x800000p-23f;
            pos[1].w = 0x800000p-23f;
            pos[2].w = 0x800000p-23f;
            Mtx_ProjectPointsStq(scr, (Vec4 * __ptr32 __uptr )stq, &gBtlCamView->world2screen, (Vec4 * __ptr32 __uptr )pos, (Vec4 * __ptr32 __uptr )uv, 3);
            if (EftBlade_IsClipped(&scr[0])) {
                continue;
            }
            if (EftBlade_IsClipped(&scr[1])) {
                continue;
            }
            if (EftBlade_IsClipped(&scr[2])) {
                continue;
            }
            p = (EftBladeTriPkt * __ptr32 __uptr )gOtCur;
            gOtCur = (u8 * __ptr32 __uptr )(p + 1);
            layer = def->layer;
            p->prim = EftBlade_MakePrim(0xB, abe, layer >= 2);
            p->dmaTag = 0x20000005;
            p->vif1 = 0x50000005;
            p->vif0 = 0x10000000;
            p->gifTag = 0x8400000000008001;
            p->regs = 0xF4141410;
            p->next = 0;
            p->v[0].rgbaq.r = col.x;
            p->v[0].rgbaq.g = col.y;
            p->v[0].rgbaq.b = col.z;
            p->v[0].rgbaq.a = (f32)alpha[0] * aScale;
            p->v[0].rgbaq.q = 0x800000p-23f;
            p->v[1].rgbaq.r = col.x;
            p->v[1].rgbaq.g = col.y;
            p->v[1].rgbaq.b = col.z;
            p->v[1].rgbaq.a = (f32)alpha[1] * aScale;
            p->v[1].rgbaq.q = 0x800000p-23f;
            p->v[2].rgbaq.r = col.x;
            p->v[2].rgbaq.g = col.y;
            p->v[2].rgbaq.b = col.z;
            p->v[2].rgbaq.a = (f32)alpha[2] * aScale;
            l = layer;
            p->v[2].rgbaq.q = 0x800000p-23f;
            if (l >= 2) {
                l -= 2;
            }
            p->v[0].xyz.x = scr[0].x;
            p->v[0].xyz.y = scr[0].y;
            p->v[0].xyz.z = scr[0].z;
            p->v[0].xyz.f = 0xFF;
            p->v[1].xyz.x = scr[1].x;
            p->v[1].xyz.y = scr[1].y;
            p->v[1].xyz.z = scr[1].z;
            p->v[1].xyz.f = 0xFF;
            p->v[2].xyz.x = scr[2].x;
            p->v[2].xyz.y = scr[2].y;
            p->v[2].xyz.z = scr[2].z;
            p->v[2].xyz.f = 0xFF;
            z = scr[0].z >> 8;
            if (z < 0) {
                e = &gOtZ[0].layer[l];
            } else if (z >= 0x1000) {
                e = &gOtZ[0xFFF].layer[l];
            } else {
                e = &gOtZ[z].layer[l];
            }
            e->tail->next = p;
            e->tail = (EftAaOtPrim * __ptr32 __uptr )p;
        }
    }
}


void EftBlade_Spline(EftAaVec *out, EftAaVec *p, f32 t) {
    EftAaVec m0;
    EftAaVec m1;
    EftAaVec a;
    EftAaVec b;
    f32 t2 = t * t;
    f32 t3;

    Vec4_Sub((Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&p[1], (Vec4 * __ptr32 __uptr )&p[0]);
    Vec4_Sub((Vec4 * __ptr32 __uptr )&b, (Vec4 * __ptr32 __uptr )&p[2], (Vec4 * __ptr32 __uptr )&p[1]);
    Vec4_Add((Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&b);
    Vec4_Sub((Vec4 * __ptr32 __uptr )&m1, (Vec4 * __ptr32 __uptr )&p[3], (Vec4 * __ptr32 __uptr )&p[2]);
    Vec4_Add((Vec4 * __ptr32 __uptr )&m1, (Vec4 * __ptr32 __uptr )&b, (Vec4 * __ptr32 __uptr )&m1);
    t3 = t2 * t;
    Vec4_Scale((Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&m0, 0x800000p-24f);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&m1, (Vec4 * __ptr32 __uptr )&m1, 0x800000p-24f);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&p[1], 0x800000p-22f * t3 - 0xc00000p-22f * t2 + 0x800000p-23f);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&m0, t3 - 0x800000p-22f * t2 + t);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&m1, (Vec4 * __ptr32 __uptr )&m1, t3 - t2);
    Vec4_Add((Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&m0);
    Vec4_Add((Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&m0, (Vec4 * __ptr32 __uptr )&m1);
    Vec4_Scale((Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&p[2], -0x800000p-22f * t3 + 0xc00000p-22f * t2);
    Vec4_Add((Vec4 * __ptr32 __uptr )out, (Vec4 * __ptr32 __uptr )&a, (Vec4 * __ptr32 __uptr )&m0);
}


u8 *EftBlade_GetColorPtr(void) {
    u8 * __ptr32 __uptr r = 0;

    if (gEftBlade != 0) {
        r = gEftBlade->color;
    }
    return r;
}







f32 EftBlade_GetColor(EftAaIVec *out) {
    u8 * __ptr32 __uptr c = 0;

    if (gEftBlade == 0 || gEftBlade->color == 0) {
        out->x = 0xF0;
        out->y = 0xF0;
        out->z = 0xF0;
        out->w = 0x80;
        return 0x800000p-23f;
    }
    c = gEftBlade->color;
    out->x = c[0];
    out->y = c[1];
    out->z = c[2];
    out->w = c[3];
    return (f32)out->w / 0xff0000p-16f;
}


EftBladeDef *EftBlade_FindDef(s32 objId) {
    s32 i;

    for (i = 0; i < 8; i++) {
        if (gEftBladeDef[i].chara == BtlCharApi_GetChara(objId)) {
            return &gEftBladeDef[i];
        }
    }
    return 0;
}


s32 EftBlade_IsClipped(EftAaScr *p) {
    s32 r;

    if (p->z <= 0) {
        return 1;
    }
    if (p->x > 0xFFEF) {
        return 1;
    }
    if (p->x <= 0) {
        return 1;
    }
    r = p->y < 1;
    if (p->y > 0xFFEF) {
        r = 1;
    }
    return r;
}






void EftBlind_Init(void) {
    gEftBlind = ({ __auto_type __r2l25 = (sizeof(EftBlind)); __auto_type __r2l26 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l26, __r2l25); });
    memset(gEftBlind, 0, sizeof(EftBlind));
    gEftBlind->flags |= 1;
}



void EftBlind_Update(void) {
    if (BtlScene_IsTimeStopped()) {
        return;
    }
    gEftBlind->alpha[0] = ((BtlCharApi_GetBlindRatio(0) * 0xff0000p-16f) < 0x0p0f ? 0x0p0f : ((BtlCharApi_GetBlindRatio(0) * 0xff0000p-16f) > 0xff0000p-16f ? 0xff0000p-16f : (BtlCharApi_GetBlindRatio(0) * 0xff0000p-16f)));
    if (gEftBlind->alpha[0] <= 0x0p0f) {
        gEftBlind->flags &= ~8;
    } else {
        gEftBlind->flags |= 8;
    }
    if (Battle_IsSplitScreen()) {
        gEftBlind->alpha[1] = ((BtlCharApi_GetBlindRatio(1) * 0xff0000p-16f) < 0x0p0f ? 0x0p0f : ((BtlCharApi_GetBlindRatio(1) * 0xff0000p-16f) > 0xff0000p-16f ? 0xff0000p-16f : (BtlCharApi_GetBlindRatio(1) * 0xff0000p-16f)));
        if (gEftBlind->alpha[1] <= 0x0p0f) {
            gEftBlind->flags &= ~0x10;
        } else {
            gEftBlind->flags |= 0x10;
        }
    }
}


void EftBlind_Draw(void) {
    if (BattleReplay_IsActive()) {
        return;
    }
    if (Battle_IsSplitScreen()) {
        if (BtlScene_IsSingleView()) {
            return;
        }
        if (gEftBlind->flags & 8) {
            EftBlind_DrawOverlay(0, 0, gEftBlind->alpha[0]);
        }
        if (gEftBlind->flags & 0x10) {
            EftBlind_DrawOverlay(1, 0, gEftBlind->alpha[1]);
        }
    } else {
        if (gEftBlind->flags & 8) {
            EftBlind_DrawOverlay(0, 1, gEftBlind->alpha[0]);
        }
    }
}


void EftBlind_Term(void) {
    ({ __auto_type __r2l27 = (gEftBlind); __auto_type __r2l28 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l28, __r2l27); });
    gEftBlind = 0;
}


static inline void EftBlind_SetRect(EftBlindPkt *p, s32 x0, s32 y0, s32 x1, s32 y1) {
    p->xyz0.x = x0;
    p->xyz0.y = y0;
    p->xyz1.x = x1;
    p->xyz1.y = y1;
    p->xyz0.z = 0xFFFFFF;
    p->xyz1.z = 0xFFFFFF;
    p->xyz0.f = 0xFF;
    p->xyz1.f = 0xFF;
}



void EftBlind_DrawOverlay(s32 view, s32 full, f32 alpha) {
    EftAaVec c;
    EftBlindPkt * __ptr32 __uptr p;
    EftAaOtEntry * __ptr32 __uptr e;

    Vec4_Set((Vec4 * __ptr32 __uptr )&c, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, alpha);
    if(full==2)c.x=c.y=c.z=255;p = (EftBlindPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u8 * __ptr32 __uptr )(p + 1);
    p->prim = 0x46;
    p->dmaTag = 0x20000003;
    p->vif1 = 0x50000003;
    p->vif0 = 0x10000000;
    p->gifTag = 0x4400000000008001;
    p->regs = 0x4410;
    p->next = 0;
    p->rgbaq.r = c.x;
    p->rgbaq.g = c.y;
    p->rgbaq.b = c.z;
    p->rgbaq.a = c.w;
    p->rgbaq.q = 0x800000p-23f;
    if (full == 0) {
        if (view == 0) {
            EftBlind_SetRect(p, 0x7000, 0x7200, -0x8000, -0x7200);
        } else {
            EftBlind_SetRect(p, -0x8000, 0x7200, -0x7000, -0x7200);
        }
    } else {
        EftBlind_SetRect(p, 0x7000, 0x7200, -0x7000, -0x7200);
    }
    e = &gOtLast[0].layer[1];
    e->tail->next = p;
    e->tail = (EftAaOtPrim * __ptr32 __uptr )p;
}




EftAaTask *EftAnimPart_Create(EftAnimPartArg *arg) {
    return BtlTaskList_AddTail(gEftAnimPartList, gEftAnimPartClass, arg);
}


s32 EftAnimPart_Stop(EftAaTask *task) {
    if (EftAnimPart_IsValid(task)) {
        ((EftAnimPart * __ptr32 __uptr )task->work)->flags |= 4;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_Kill(EftAaTask *task) {
    if (EftAnimPart_IsValid(task)) {
        ((EftAnimPart * __ptr32 __uptr )task->work)->flags |= 8;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetType(EftAaTask *task, s32 type) {
    if (EftAnimPart_IsValid(task)) {
        ((EftAnimPart * __ptr32 __uptr )task->work)->type = type;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetPos(EftAaTask *task, Vec4 *pos) {
    if (EftAnimPart_IsValid(task)) {
        EftSprAnim_SetPos(task->work, pos);
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetSize(EftAaTask *task, f32 size) {
    EftAaVec v;

    if (EftAnimPart_IsValid(task)) {
        EftAnimPart * __ptr32 __uptr w = task->work;

        Vec4_Set((Vec4 * __ptr32 __uptr )&v, size, size, size, 0x800000p-23f);
        EftSprAnim_SetScale(w, (Vec4 * __ptr32 __uptr )&v);
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetDir(EftAaTask *task, Vec4 *dir) {
    if (EftAnimPart_IsValid(task)) {
        EftSprAnim_SetDir(task->work, dir);
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetDelay(EftAaTask *task, f32 frames) {
    if (EftAnimPart_IsValid(task)) {
        ((EftAnimPart * __ptr32 __uptr )task->work)->delay = frames;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetHold(EftAaTask *task, f32 frames) {
    if (EftAnimPart_IsValid(task)) {
        ((EftAnimPart * __ptr32 __uptr )task->work)->hold = frames;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_SetFade(EftAaTask *task, f32 frames) {
    if (EftAnimPart_IsValid(task)) {
        EftAnimPart * __ptr32 __uptr w = task->work;

        w->fade = frames;
        w->fadeTime = frames;
        return 1;
    }
    return 0;
}


s32 EftAnimPart_IsAlive(EftAaTask *task) {
    return EftAnimPart_IsValid(task) != 0;
}


void EftAnimPartMgr_Init(EftAaTask *task) {
    gEftAnimPartList = BtlTask_CreateChildList(task, 0x20, sizeof(EftAnimPart));
}


void EftAnimPartMgr_Term(void) {
}


void EftAnimPartMgr_Update(void) {
}


void EftAnimPart_Init(EftAaTask *task, EftAnimPartArg *arg) {
    EftAnimPart * __ptr32 __uptr w = task->work;
    EftAaVec v;

    memset(w, 0, sizeof(EftAnimPart));
    w->arg = *arg;
    EftSprAnim_Create(w, w->arg.tex, w->arg.res);
    w->taskId = task->id;
    w->flags |= 1;
    if (arg->life > 0x0p0f) {
        w->life = arg->life * 0xf00000p-19f;
        w->flags |= 0x10;
    }
    Vec4_Set((Vec4 * __ptr32 __uptr )&v, w->arg.size, w->arg.size, w->arg.size, 0x800000p-23f);
    EftSprAnim_SetPos(w, (Vec4 * __ptr32 __uptr )&w->arg.pos);
    EftSprAnim_SetDir(w, (Vec4 * __ptr32 __uptr )&w->arg.dir);
    EftSprAnim_SetScale(w, (Vec4 * __ptr32 __uptr )&v);
}


void EftAnimPart_Term(EftAaTask *task) {
    EftSprAnim_Destroy(task->work);
}


void EftAnimPart_Reset(EftAaTask *task) {
    BtlTask_SetDead(task);
}




void Port_EftAnimPartSetTerrainSphere(void *raw, int technique) {
    EftAaTask * __ptr32 __uptr task = raw;
    if (task) {
        EftAnimPart * __ptr32 __uptr part = task->work;
        part->flags |= 0x20;
        part->localFloorTechnique = technique;
    }
}



void EftAnimPart_Update(EftAaTask *task) {
    EftAnimPart * __ptr32 __uptr w = task->work;
    f32 a = 0x0p0f;
    EftAaVec c;

    if (!BtlScene_IsEffectStopped(w->arg.chr, w->type)) {
        if (w->delay <= 0x0p0f) {
            EftSprAnim_Step(w);
            w->flags |= 2;

            if ((w->flags & (0x20 | 4)) ==
                0x20) {
                extern int Port_EftSprAnimTerrainContact(void *, int, int, float *, int *);
                if (Port_EftSprAnimTerrainContact(w, w->arg.chr, w->localFloorTechnique, &w->localFloorOffset, &w->localFloorAge))
                    w->flags &= ~0x20;
            }

            if (w->flags & 0x10) {
                w->life -= 0x800000p-23f;
                if (w->life <= 0x0p0f) {
                    w->flags |= 4;
                }
            }
            if (!EftSprAnim_IsPlaying(w)) {
                w->flags &= ~2;
                w->flags |= 4;
            }
        } else {
            w->delay -= 0x800000p-23f;
        }
        if (w->flags & 4) {
            if (w->hold > 0x0p0f) {
                w->hold -= 0x800000p-23f;
            } else {
                if (w->fadeTime > 0x0p0f) {
                    a = w->fade / w->fadeTime;
                    w->fade -= 0x800000p-23f;
                }
                if (w->fade <= 0x0p0f) {
                    w->flags |= 8;
                    w->flags &= ~1;
                    a = 0x0p0f;
                }
                Vec4_Set((Vec4 * __ptr32 __uptr )&c, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, a);
                EftSprAnim_SetColor(w, (Vec4 * __ptr32 __uptr )&c);
            }
        }
    }
    if (w->flags & 8) {
        BtlTask_SetDead(task);
    } else {
        EftSprAnim_KeepTextures(w);
    }
}
# 1610 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
void EftAnimPart_Draw(EftAaTask *task) {
    s32 layer = 0;
    EftAnimPart * __ptr32 __uptr w = task->work;
    s32 chr = w->arg.chr;
    s32 other = 0;

    if (BtlScene_IsEffectHidden(chr, w->type)) {
        return;
    }
    if (!EftCam_IsActive()) {
        other = BtlScene_IsCharInView(chr) == 0;
    }
    other++;
    other--;
    switch (w->arg.mode) {
    case 1:
    case 3:
        if (other) {
            return;
        }
        layer = 5;
        break;
    case 4:
        layer = 10;
        break;
    case 5:
        layer = 6;
        break;
    case 6:
        if (!other) {
            layer = 5;
            break;
        }
    case 0:
    case 2:
        layer = 9;
        break;
    case 7:
        layer = 0;
        break;
    case 8:
        if (other) {
            return;
        }
        layer = 0x11;
        break;
    case 9:
        layer = 0x12;
        break;
    }
    if (w->flags & 2) {
        EftSprAnim_SetDrawFlags(w, layer);

        {

            Vec4 * __ptr32 __uptr position = (Vec4 * __ptr32 __uptr )(w->obj + 0x10);
            f32 y = position->y;
            position->y += w->localFloorOffset;
            EftSprAnim_Draw(w);
            position->y = y;
        }



    }
}



s32 EftAnimPart_IsValid(EftAaTask *task) {
    EftAnimPart * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if ((u8)(task->flags & 1)) {
        return 0;
    }
    if (task->cls[0] != EftAnimPart_Update) {
        return 0;
    }
    w = task->work;
    if (w->taskId != task->id) {
        return 0;
    }
    if (w->flags & 1) {
        return 1;
    }
    return 0;
}




void EftOrbTailMgr_Init(EftAaTask *task) {
    s32 i;

    gEftOrbTail = ({ __auto_type __r2l29 = (sizeof(EftAaOrbTailMgr)); __auto_type __r2l30 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l30, __r2l29); });
    gEftOrbTail->w = 0;
    gEftOrbTail->w = ({ __auto_type __r2l31 = (sizeof(EftAaOrbTailWork)); __auto_type __r2l32 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l32, __r2l31); });
    memset(gEftOrbTail->w, 0, sizeof(EftAaOrbTailWork));
    ({ __auto_type __r2l33 = (BtlScene_GetCommonEntry(0x259)); __auto_type __r2l34 = (gEftOrbTail->w->res0); EftTexSet_Load16(__r2l34, __r2l33); });
    gEftOrbTail->w->unk0 = BtlScene_GetCommonEntry(0x25B);
    gEftOrbTail->w->unk4 = BtlScene_GetCommonEntry(0x25A);
    {
        s32 idsC[7] = { 0x261, 0x262, 0x263, 0x264, 0x265, 0x266, 0x267 };
        s32 idsB[3] = { 0x25D, 0x25F, 0x260 };
        s32 idsA[3] = { 0x25C, 0x25E, 0x25E };

        for (i = 0; i < 3; i++) {
            ({ __auto_type __r2l35 = (BtlScene_GetCommonEntry(idsA[i])); __auto_type __r2l36 = (gEftOrbTail->w->res[i]); EftTexSet_Load16(__r2l36, __r2l35); });
        }
        for (i = 0; i < 3; i++) {
            gEftOrbTail->w->unk428[i] = BtlScene_GetCommonEntry(idsB[i]);
        }
        for (i = 0; i < 7; i++) {
            gEftOrbTail->w->unk434[i] = BtlScene_GetCommonEntry(idsC[i]);
        }
    }
    gEftOrbTail->w->list = BtlTask_CreateChildList(task, 2, 0x1E0);
}
