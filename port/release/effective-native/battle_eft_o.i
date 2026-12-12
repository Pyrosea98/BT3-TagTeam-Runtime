# 1 "/src/src/battle/eft_o.c"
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
# 1 "/src/src/battle/eft_o.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_o.c" 2
# 1 "include/battle/eft_o.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_o.h" 2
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
# 6 "include/battle/eft_o.h" 2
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
# 7 "include/battle/eft_o.h" 2
# 28 "include/battle/eft_o.h"
typedef struct EftOVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftOVec;


typedef struct EftOTask {
               u8 state;
               u8 unk1[3];
               s32 flags;
               u16 result;

               u8 unkA[6];
               Vec4 pos;
               u8 unk20[8];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftOTask;


typedef struct EftOTexEntry {
               u64 tex0;
               u64 unk8;
} EftOTexEntry;

typedef struct EftOTexSet {
                EftOTexEntry entry[32];
                s32 count;
                s32 unk204;
} EftOTexSet;




typedef struct EftOBoltTex {
                s32 ready;
                s32 unk4;
                s32 flags;
                s32 unkC;
                u64 tex0;
                u64 frame;
                s32 * __ptr32 __uptr pack;
                s32 unk24;
                EftOTexSet set;
} EftOBoltTex;


typedef struct EftOBoltPool {
                s32 count;
                s32 max;
                void * __ptr32 __uptr pool;
                s32 unkC;
                EftOBoltTex tex[2];
                EftOTask * __ptr32 __uptr * __ptr32 __uptr tasks;
                s32 * __ptr32 __uptr pack4;
} EftOBoltPool;

typedef struct EftOBolt {
               u8 unk0[0xC];
               s32 active;
               u8 unk10[0x80];
} EftOBolt;

typedef struct EftOBoltFlash {
               s32 active;
               u8 unk4[0x6C];
} EftOBoltFlash;


typedef struct EftOBoltWork {
                s32 flags;
                s32 objId;
                s32 unk8[2];
                EftOBolt a[10];
                EftOBoltFlash b[20];
                s32 paramFlags;
                u8 unkE74[0x24];
                u64 tex0;
                f32 scale;
                u8 unkEA4[0xC];
} EftOBoltWork;




typedef struct EftRaysArg {
               u8 chr;
               u8 type;
               u8 tex;
               u8 unk3;
               struct EftRaysDef * __ptr32 __uptr def;
               struct EftRaysTex * __ptr32 __uptr res;
               f32 life;
} EftRaysArg;


typedef struct EftRaysTex {
               EftOTexEntry entry[4];
               s32 count;
               u32 stepped;
} EftRaysTex;

typedef struct EftOColor {
    u8 r, g, b, a;
} EftOColor;

typedef struct EftRaysKey {
              f32 height;
              f32 width;
              f32 unk8;
              EftOColor color;
} EftRaysKey;

typedef struct EftRaysRange {
              f32 base;
              f32 range;
} EftRaysRange;


typedef struct EftRaysRayDef {
               EftRaysKey key[3];
               Vec4 len;
               f32 flickTime;
               f32 colA[3];
               Vec4 colB;
               f32 angle;
               f32 spin;
               f32 keyTime;
               f32 keySplit;
               u16 delay;
               s8 blend;
               u8 unk73[5];
} EftRaysRayDef;

typedef struct EftRaysDef {
                EftRaysRayDef ray[10];
                s32 count;
                s32 flags;
} EftRaysDef;

typedef struct EftRaysRect {
              EftOColor color;
              f32 width;
              f32 height;
              f32 ref;
} EftRaysRect;

typedef struct EftRaysKeyAnim {
              f32 time;
              f32 total;
              f32 split;
} EftRaysKeyAnim;


typedef struct EftRay {
               ListNode node;
               EftRaysRect rect;
               EftRaysKeyAnim anim;
               s32 unk24;
               f32 rot;
               f32 len;
               f32 flickT;
               f32 flickTime;
               f32 lenA;
               f32 lenB;
               s32 flickDir;
               s32 unk44[3];
               f32 col[4];
               f32 pulseT;
               f32 pulseTime;
               s32 pulseDir;
               s16 idx;
               s16 delay;
               s32 flags;
               s32 unk74[3];
} EftRay;







typedef struct EftRays {
               s32 unk0;
               List list;
               EftRaysArg arg;
               Vec4 pos;
               u64 tex0;
               f32 delay;
               f32 hold;
               f32 fadeTime;
               f32 fade;
               f32 life;
               f32 alpha;
               f32 size;
               s32 flags;
               s32 unk58[2];
} EftRays;


typedef struct EftRaysMgr {
                EftRay ray[20];
                List free;
                void * __ptr32 __uptr list;
} EftRaysMgr;




typedef struct EftODef {
               s16 id;
               s16 unk2;
               u8 unk4[4];
               s8 shape;
               u8 unk9[0x2F];
               f32 homing;
               s32 flags;
} EftODef;


typedef struct EftOSrc {
               s32 objId;
               u8 unk4[0x20];
               EftODef * __ptr32 __uptr def;
} EftOSrc;

typedef struct EftOEmitNode {
               s32 id;
               s32 pad[3];
               Vec4 pos;
} EftOEmitNode;


typedef struct EftOEmitNodes {
                u32 flags;
                u32 flagsC;
                u32 fixed;
                s32 unkC;
                EftOEmitNode n[6][2];
                EftOEmitNode c[6];
} __attribute__((aligned(8))) EftOEmitNodes;


typedef struct EftOPart {
               u8 unk0[8];
               u8 kind;
               u8 unk9;
               u8 node;
               u8 unkB[0x35];
} EftOPart;

typedef struct EftOGroupDef {
               u8 unk0;
               u8 count;
} EftOGroupDef;

typedef struct EftOGroup {
               EftOGroupDef * __ptr32 __uptr def;
               s32 unk4;
               u8 first;
               u8 unk9[7];
} EftOGroup;


typedef struct EftOSet {
                u32 * __ptr32 __uptr mask;
                s32 unk4;
                EftOPart * __ptr32 __uptr parts;
                EftOGroup grp[19];
                u8 unk13C[0x1E4];
} EftOSet;


typedef struct EftBlastObjSel {
              s32 kind;
              s32 node;
} EftBlastObjSel;


typedef struct EftBlastObjArg {
               EftOSrc * __ptr32 __uptr src;
               EftOSet * __ptr32 __uptr set;
               EftOEmitNodes * __ptr32 __uptr nodes;
               Vec4 * __ptr32 __uptr pos;
               Vec4 * __ptr32 __uptr dir;
               s32 index;
               s32 count;
               s32 kind;
               s32 evtIdx;
               f32 life;
               f32 scale;
               f32 speed;
               s32 * __ptr32 __uptr model;
} EftBlastObjArg;


typedef struct EftOHitPose {
               Vec4 start;
               Vec4 pos;
               Vec4 prev;
               Vec4 vel;
} __attribute__((aligned(8))) EftOHitPose;


typedef struct EftOHitRec {
               u8 unk0[0x10];
               EftOHitPose pose;
               s32 flags;
               u8 unk54[0xC];
               EftOTask * __ptr32 __uptr task;
               EftOSrc * __ptr32 __uptr src;
} EftOHitRec;


typedef struct EftBlastObjModel {
               s32 * __ptr32 __uptr pack;
               u8 arg[0x31];
               s8 obj;
               s8 step;
               u8 unk37;
               f32 time;
               s32 unk3C;
} EftBlastObjModel;
# 374 "include/battle/eft_o.h"
typedef struct EftBlastObj {
                EftOSrc * __ptr32 __uptr src;
                Vec4 * __ptr32 __uptr posArg;
                Vec4 * __ptr32 __uptr dirArg;
                s32 index;
                s32 count;
                f32 life;
                f32 scaleArg;
                f32 speed;
                EftBlastObjSel sel[2];
                EftOSet * __ptr32 __uptr set;
                s32 unk34[3];
                EftOEmitNodes nodes;
                u8 state[0x2CC];
                s32 unk55C;
                EftOVec dir;
                EftOVec target;
                s32 flags;
                s32 selCount;
                f32 lifeLeft;
                f32 scale;
                f32 delay;
                s32 unk594[3];
                EftOHitPose pose;
                EftBlastObjModel model;
} EftBlastObj;




typedef struct EftBodyFxArg {
              s32 objId;
              s32 unk4;
              f32 scale;
} EftBodyFxArg;




typedef struct EftBodyFxMgr {
                EftOSet set[1];

                EftOTask * __ptr32 __uptr task[12];



} EftBodyFxMgr;


typedef struct EftBodyFx {
                EftOVec pos;
                EftOVec dir;
                EftBodyFxArg arg;
                EftOSet * __ptr32 __uptr set;
                u8 state[0x2CC];
                s32 unk2FC;
                EftOEmitNodes nodes;
                s32 flags;
                f32 scale;
                s32 phase;
                f32 endTime;
                f32 endLife;
                s32 unk564[3];
} EftBodyFx;




typedef struct EftODiscRes {
                EftOTexSet texA;
                EftOTexSet texB;
                s32 unk410;
                u8 unk414[0xC];
                u8 modelA[0x90];
                u8 modelB[0x90];
                s32 * __ptr32 __uptr packTexA;
                s32 * __ptr32 __uptr packTexB;
                s32 * __ptr32 __uptr packModelA;
                s32 * __ptr32 __uptr packModelB;
                void * __ptr32 __uptr list;
} EftODiscRes;

typedef struct EftODiscMgr {
              EftODiscRes * __ptr32 __uptr res;
} EftODiscMgr;


typedef struct EftODiscArg {
               EftOSrc * __ptr32 __uptr src;
               EftOSet * __ptr32 __uptr set;
               s32 unk8[2];
               EftOVec dir;
               EftOVec pos;
               f32 scale;
               f32 speed;
               f32 life;
               f32 grow;
               f32 fade;
               f32 turn;
               f32 bank;
               f32 roll;
               f32 rollTime;
               u8 texA;
               u8 texB;
               u8 objId;
               u8 kind;

               s32 lastHit;
               s32 hand;
} EftODiscArg;
# 499 "include/battle/eft_o.h"
typedef struct EftODisc {
                u8 unk0[0x30];
                EftODiscArg arg;
                u8 atk[0x50];
                u8 state[0x2CC];
                s32 unk3AC;
                u8 model[0x48];
                void * __ptr32 __uptr tex;
                u8 unk3FC[0x44];
                f32 color[3];
                f32 alpha;
                EftOVec dir;
                EftOVec prev;
                EftOVec prev2;
                f32 spin;
                f32 rotX;
                f32 rotY;
                f32 bankAngle;
                f32 rollAngle;
                f32 rollLeft;
                f32 rollTime;
                f32 grown;
                f32 growTime;
                f32 fadeTime;
                f32 fadeLeft;
                f32 life;
                f32 age;
                f32 size;
                f32 timer;
                s32 flags;
} EftODisc;

extern EftOBoltPool * __ptr32 __uptr gEftBoltPool;
extern void * __ptr32 __uptr gEftBoltList;
extern EftRaysMgr * __ptr32 __uptr gEftRays;
extern s32 * __ptr32 __uptr gEftBlastObjMgr;
extern void * __ptr32 __uptr gEftBlastObjList;
extern EftBodyFxMgr * __ptr32 __uptr gEftBodyFx;
extern void * __ptr32 __uptr gEftBodyFxList;
extern EftODiscMgr * __ptr32 __uptr gEftDisc;

void EftBolt_UpdateTex(EftOBoltWork *w);
void EftBolt_ReadChar(EftOBoltWork *w, s32 objId);
void EftBoltTask_Init(EftOTask *task, s32 *arg);
void EftBoltTask_Term(EftOTask *task);
void EftBoltTask_Update(EftOTask *task);
void EftBoltTask_PostUpdate(EftOTask *task);
void EftBoltTask_Reset(EftOTask *task);
void EftBoltTask_Draw(EftOTask *task);
void EftBoltMgr_Init(EftOTask *task);
void EftBoltMgr_Term(void);
void EftBoltMgr_Update(void);
void EftBoltMgr_Reset(void);
s32 EftBolt_Enable(s32 objId);
s32 EftBolt_Disable(s32 objId);

void *EftRays_Create(EftRaysArg *arg);
void EftRays_Stop(EftOTask *task);
void EftRays_Kill(EftOTask *task);
void EftRays_SetPos(EftOTask *task, Vec4 *pos);
void EftRays_SetDelay(EftOTask *task, f32 frames);
void EftRays_SetHold(EftOTask *task, f32 frames);
void EftRays_SetFade(EftOTask *task, f32 frames);
s32 EftRays_IsAlive(EftOTask *task);
void EftRays_SetSize(EftOTask *task, f32 size);
void EftRaysMgr_Init(EftOTask *task);
void EftRaysMgr_Term(void);
void EftRaysMgr_Update(void);
void EftRays_Init(EftOTask *task, EftRaysArg *arg);
void EftRays_Term(EftOTask *task);
void EftRays_Update(EftOTask *task);
void EftRays_Reset(EftOTask *task);
void EftRays_Draw(EftOTask *task);
void EftRays_DrawRay(EftRays *w, EftRay *ray);
void EftRays_Step(EftRays *w);
EftRay *EftRays_AllocRay(List *list);
EftRay *EftRays_FreeRay(List *list, EftRay *ray);
u64 EftRays_GetTex(EftRaysTex *res, s32 n);
void EftRays_SetKey(EftRay *ray, EftRaysDef *def, s32 key);
void EftRays_LerpKey(EftRay *ray, EftRaysDef *def);
s32 EftRays_IsTask(EftOTask *task);

void EftBlastObj_AddHit(EftOTask *task);
void EftBlastObj_InitModel(EftOTask *task);
void EftBlastObj_UpdateModel(EftOTask *task);
void EftBlastObj_TermModel(EftOTask *task);
void EftBlastObj_UpdateParts(s32 objId, EftOTask *task, EftOSet *set, s32 reset);
void EftBlastObj_Init(EftOTask *task, EftBlastObjArg *arg);
void EftBlastObj_Term(EftOTask *task);
void EftBlastObj_Update(EftOTask *task);
void EftBlastObj_PostUpdate(EftOTask *task);
void EftBlastObj_Reset(EftOTask *task);
void EftBlastObj_Draw(EftOTask *task);
void EftBlastObjMgr_Init(EftOTask *task);
void EftBlastObjMgr_Term(void);
void EftBlastObjMgr_Update(void);
void EftBlastObjMgr_Reset(void);
void *EftBlastObj_Create(EftBlastObjArg *arg);
void *EftBlastObj_CreateWithModel(EftBlastObjArg *arg, s32 *model);
s32 EftBlastObj_Stop(EftOTask *task);
s32 EftBlastObj_Kill(EftOTask *task);
s32 EftBlastObj_IsAlive(EftOTask *task);
s32 EftBlastObj_IsDying(EftOTask *task);
s32 EftBlastObj_SetSel(EftOTask *task, s32 n, s32 kind, s32 node);
EftOHitPose *EftBlastObj_GetPose(EftOTask *task);
s32 EftBlastObj_SetTarget(EftOTask *task, s32 on, Vec4 *pos);
s32 EftBlastObj_SetPrevPos(EftOTask *task, Vec4 *pos);
s32 EftBlastObj_SetDir(EftOTask *task, Vec4 *dir);
s32 EftBlastObj_SetFrozen(EftOTask *task, s32 on);
s32 EftBlastObj_SetNoHit(EftOTask *task, s32 on);
s32 EftBlastObj_SetHeld(EftOTask *task, s32 on);
s32 EftBlastObj_SetModelAnim(EftOTask *task, s32 on);
s32 EftBlastObj_MarkLast(EftOTask *task);
s32 EftBlastObj_SetDelay(EftOTask *task, f32 frames);

void EftBodyFx_UpdateParts(s32 objId, EftOTask *task, EftOSet *set);
void EftBodyFx_Init(EftOTask *task, EftBodyFxArg *arg);
void EftBodyFx_Term(EftOTask *task);
void EftBodyFx_Update(EftOTask *task);
void EftBodyFx_Reset(EftOTask *task);
void EftBodyFx_PostUpdate(EftOTask *task);
void EftBodyFx_Draw(EftOTask *task);
void EftBodyFxMgr_Init(EftOTask *task);
void EftBodyFxMgr_Term(void);
void EftBodyFxMgr_Update(void);
s32 EftBodyFx_Start(EftBodyFxArg arg);
s32 EftBodyFx_Stop(s32 objId);

void EftDiscMgr_Init(EftOTask *task);
void EftDiscMgr_Update(void);
void EftDiscMgr_Reset(void);
void EftDiscMgr_Term(void);
void EftDisc_Init(EftOTask *task, EftODiscArg *arg);
void EftDisc_Update(EftOTask *task);
# 3 "/src/src/battle/eft_o.c" 2
# 20 "/src/src/battle/eft_o.c"
typedef struct EftOBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftOBattleWork;


typedef struct EftOView {
                u8 unk0[0x40];
                Mtx44 camMtx;
                u8 unk80[0xC0];
                Mtx44 screenMtx;
} EftOView;

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec4_Set(void *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Add(void *dst, void *a, void *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(void *dst, Mtx44 *m, void *src);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_ScaleDiag(Mtx44 *dst, Mtx44 *src, void *scale);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern s32 Vu0Cur_ProjectPoints(void *out, void *pos, s32 count);
extern void ClipVtx_Set(void *vtx, void *pos, void *uv, void *col);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftGfx_DrawPolyAvgZFront(void *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                                     s32 zOfs);

extern void *BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(void *pool, s32 size);
extern void BtlPool_Free(void *pool, void *p);
extern EftOBattleWork *Battle_GetWork(void);
extern s32 BtlScene_GetCharCount(void);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern void *BtlTask_CreateChildList(EftOTask *task, s32 count, s32 workSize);
extern EftOTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftOTask *task);
extern u64 EftVram_AddTex(void *entry, s32 a, s32 b);
extern u64 EftVram_AddImage(void *set, s32 a, s32 b);
extern u64 EftVram_AddClut(void *entry);
extern void EftTexSet_Load32(void *set, s32 *pack);

extern s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsModelNew(s32 objId);
extern s32 BtlCharApi_ObjTestFlagBit21(s32 objId);

extern void EftBolt_FreeSegs(EftOBolt *bolt);
extern void EftBolt_UpdateAll(EftOBoltWork *work, s32 objId);
extern void EftBolt_DrawAll(EftOBoltWork *work, f32 alpha);
extern void EftBolt_UpdateFlashes(EftOBoltWork *work, s32 objId);
extern void EftBolt_DrawFlashes(EftOBoltWork *work, f32 alpha);
extern void EftBolt_Spawn(EftOBoltWork *work, s32 objId);

extern EftOView * __ptr32 __uptr gBtlCamView;
extern void * __ptr32 __uptr gEftBoltTaskClass[6];
extern void * __ptr32 __uptr gEftRaysClass[6];





void EftBolt_UpdateTex(EftOBoltWork *w) {
    EftOTexSet * __ptr32 __uptr set = &gEftBoltPool->tex[0].set;
    EftOBoltTex * __ptr32 __uptr t = &gEftBoltPool->tex[0];
    u64 frame;

    if (!t->ready) {
        u64 base;
        s32 i;
        s32 one;

        t->tex0 = EftVram_AddImage(set, 1, 0);
        frame = EftVram_AddClut(set);
        one = 1;
        w->tex0 = t->tex0 | (frame << 37);
        t->flags = one;
        t->ready = one;
        t->frame = frame;
        set = &gEftBoltPool->tex[1].set;
        base = EftVram_AddImage(set, 1, 0);
        for (i = 0; i < set->count; i++) {
            set->entry[i].tex0 = base | ((u64)EftVram_AddClut(&set->entry[i]) << 37);
        }
    } else {
        if (!(t->flags & 1)) {
            frame = EftVram_AddClut(set);
        } else {
            frame = t->frame;
        }
        w->tex0 = t->tex0 | (frame << 37);
    }
}


void EftBolt_ReadChar(EftOBoltWork *w, s32 objId) {
    w->paramFlags = BtlCharApi_ObjGetParamFlags0(objId);
    w->scale = BtlCharApi_GetHeight(objId) / 0x9accccp-19f;
}


void EftBoltTask_Init(EftOTask *task, s32 *arg) {
    EftOBoltWork * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftOBoltWork));
    w->objId = *arg;
    w->flags |= 1;
    EftBolt_ReadChar(w, *arg);
}


void EftBoltTask_Term(EftOTask *task) {
    EftOBoltWork * __ptr32 __uptr w = task->work;
    EftOBolt * __ptr32 __uptr bolt = w->a;
    s32 * __ptr32 __uptr objId = &w->objId;

    EftBolt_FreeSegs(bolt);
    bolt->active = 0;
    gEftBoltPool->tasks[*objId] = 0;
}


void EftBoltTask_Update(EftOTask *task) {
    s32 busy = 0;
    EftOBoltWork * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr objId = &w->objId;
    s32 i;

    if (BtlCharApi_IsModelNew(*objId)) {
        w->flags |= 8;
    }
    if (w->flags & 8) {
        EftBolt_ReadChar(w, *objId);
        w->flags &= ~8;
    }
    if (!(Battle_GetWork()->flags & 0x100)) {
        if (!(w->flags & 2)) {
            EftBolt_Spawn(w, *objId);
        }
        EftBolt_UpdateAll(w, *objId);
        EftBolt_UpdateFlashes(w, *objId);
        if (w->flags & 2) {
            for (i = 0; i < 10; i++) {
                if (w->a[i].active) {
                    busy = 1;
                    break;
                }
            }
            for (i = 0; i < 20; i++) {
                if (w->b[i].active) {
                    busy = 1;
                    break;
                }
            }
            if (!busy) {
                w->flags |= 4;
            }
        }
    }
    if (w->flags & 4) {
        BtlTask_SetDead(task);
    } else {
        EftBolt_UpdateTex(w);
    }
}


void EftBoltTask_PostUpdate(EftOTask *task) {
}


void EftBoltTask_Reset(EftOTask *task) {
    EftOBoltWork * __ptr32 __uptr w = task->work;

    gEftBoltPool->tasks[w->objId] = 0;
    BtlTask_SetDead(task);
}


void EftBoltTask_Draw(EftOTask *task) {
    f32 alpha = 0x800000p-23f;
    EftOBoltWork * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr objId = &w->objId;

    if (!BtlCharApi_IsHidden(*objId)) {
        if (BtlScene_IsCharInView(*objId) && BtlCharApi_ObjTestFlagBit21(*objId)) {
            alpha = 0x999999p-25f;
        }
        EftBolt_DrawAll(w, alpha);
        EftBolt_DrawFlashes(w, alpha);
    }
}


void EftBoltMgr_Init(EftOTask *task) {
    EftOBoltTex * __ptr32 __uptr t;
    s32 i;

    gEftBoltPool = ({ __auto_type __r2l1 = (sizeof(EftOBoltPool)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftBoltPool, 0, sizeof(EftOBoltPool));
    gEftBoltPool->count = BtlScene_GetCharCount();
    gEftBoltPool->max = gEftBoltPool->count * 100;
    gEftBoltPool->pool = ({ __auto_type __r2l3 = (gEftBoltPool->max << 6); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l4, __r2l3); });
    memset(gEftBoltPool->pool, 0, gEftBoltPool->max << 6);
    gEftBoltPool->tasks = ({ __auto_type __r2l5 = (gEftBoltPool->count * 4); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset(gEftBoltPool->tasks, 0, gEftBoltPool->count * 4);
    t = &gEftBoltPool->tex[0];
    t->pack = BtlScene_GetCommonEntry(5);
    t = &gEftBoltPool->tex[1];
    t->pack = BtlScene_GetCommonEntry(6);
    for (i = 0; i < 2; i++) {
        EftTexSet_Load32(&gEftBoltPool->tex[i].set, gEftBoltPool->tex[i].pack);
    }
    gEftBoltPool->pack4 = BtlScene_GetCommonEntry(4);
    for (i = 0; i < gEftBoltPool->count; i++) {
        gEftBoltPool->tasks[i] = 0;
    }
    gEftBoltList = BtlTask_CreateChildList(task, gEftBoltPool->count, sizeof(EftOBoltWork));
}


void EftBoltMgr_Term(void) {
    ({ __auto_type __r2l7 = (gEftBoltPool->tasks); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
    ({ __auto_type __r2l9 = (gEftBoltPool->pool); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    ({ __auto_type __r2l11 = (gEftBoltPool); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    gEftBoltPool = 0;
}


void EftBoltMgr_Update(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gEftBoltPool->tex[i].ready = 0;
    }
}


void EftBoltMgr_Reset(void) {
}


s32 EftBolt_Enable(s32 objId) {
    s32 arg[4];
    EftOTask * __ptr32 __uptr t;

    if (gEftBoltPool->tasks[objId] == 0) {
        arg[0] = objId;
        t = BtlTaskList_AddTail(gEftBoltList, gEftBoltTaskClass, arg);
        if (t == 0) {
            return 0;
        }
        gEftBoltPool->tasks[objId] = t;
    }
    return 1;
}


s32 EftBolt_Disable(s32 objId) {
    EftOTask * __ptr32 __uptr t = gEftBoltPool->tasks[objId];

    if (t != 0) {
        EftOBoltWork * __ptr32 __uptr w = t->work;

        if (!(w->flags & 1)) {
            return 0;
        }
        w->flags |= 2;
    }
    return 1;
}




void *EftRays_Create(EftRaysArg *arg) {
    return BtlTaskList_AddTail(gEftRays->list, gEftRaysClass, arg);
}


void EftRays_Stop(EftOTask *task) {
    if (EftRays_IsTask(task)) {
        ((EftRays * __ptr32 __uptr )task->work)->flags |= 0x08;
    }
}


void EftRays_Kill(EftOTask *task) {
    if (EftRays_IsTask(task)) {
        ((EftRays * __ptr32 __uptr )task->work)->flags |= 0x10;
    }
}


void EftRays_SetPos(EftOTask *task, Vec4 *pos) {
    if (EftRays_IsTask(task)) {
        Vec4_Copy(&((EftRays * __ptr32 __uptr )task->work)->pos, pos);
    }
}


void EftRays_SetDelay(EftOTask *task, f32 frames) {
    if (EftRays_IsTask(task)) {
        ((EftRays * __ptr32 __uptr )task->work)->delay = frames;
    }
}


void EftRays_SetHold(EftOTask *task, f32 frames) {
    if (EftRays_IsTask(task)) {
        ((EftRays * __ptr32 __uptr )task->work)->hold = frames;
    }
}


void EftRays_SetFade(EftOTask *task, f32 frames) {
    if (EftRays_IsTask(task)) {
        EftRays * __ptr32 __uptr w = task->work;

        w->fade = frames;
        w->fadeTime = frames;
    }
}


s32 EftRays_IsAlive(EftOTask *task) {
    s32 ret = EftRays_IsTask(task);

    if (ret) {
        if (((EftRays * __ptr32 __uptr )task->work)->flags & 0x01) {
            return 1;
        }
        return 0;
    }
    return ret;
}


void EftRays_SetSize(EftOTask *task, f32 size) {
    if (EftRays_IsTask(task)) {
        ((EftRays * __ptr32 __uptr )task->work)->size = size;
    }
}


void EftRaysMgr_Init(EftOTask *task) {
    s32 i;

    gEftRays = ({ __auto_type __r2l13 = (sizeof(EftRaysMgr)); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l14, __r2l13); });
    memset(gEftRays, 0, sizeof(EftRaysMgr));
    List_Init(&gEftRays->free);
    for (i = 0; i < 20; i++) {
        List_PushBack(&gEftRays->free, &gEftRays->ray[i].node);
    }
    gEftRays->list = BtlTask_CreateChildList(task, 3, sizeof(EftRays));
}


void EftRaysMgr_Term(void) {
    if (gEftRays != 0) {
        ({ __auto_type __r2l15 = (gEftRays); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
        gEftRays = 0;
    }
}


void EftRaysMgr_Update(void) {
}


void EftRays_Init(EftOTask *task, EftRaysArg *arg) {
    f32 one = 0x800000p-23f;
    EftRays * __ptr32 __uptr w = task->work;
    EftRaysDef * __ptr32 __uptr def;
    List * __ptr32 __uptr list;
    s32 i;

    memset(w, 0, sizeof(EftRays));
    w->arg = *arg;
    w->alpha = one;
    w->size = one;
    w->flags |= 0x01;
    if (arg->life > 0x0p0f) {
        w->life = arg->life * 0xf00000p-19f;
        w->flags |= 0x04;
    }
    def = w->arg.def;
    list = &w->list;
    i = 0;
    List_Init(list);
    for (; i < def->count; i++) {
        EftRay * __ptr32 __uptr ray = EftRays_AllocRay(list);

        if (ray == 0) {
            return;
        }
        memset(ray, 0, sizeof(EftRay));
        ray->idx = i;
        ray->rot = def->ray[ray->idx].angle * 0xc90fdap-22f / 0xb40000p-16f;
        ray->delay = def->ray[ray->idx].delay;
        ray->flickT = 0x0p0f;
        ray->flickTime = def->ray[ray->idx].flickTime * 0xf00000p-19f;
        ray->lenA = def->ray[ray->idx].len.x + def->ray[ray->idx].len.y * ((f32)Port_Rand() / 0xffffffp7f);
        ray->lenB = def->ray[ray->idx].len.z + def->ray[ray->idx].len.w * ((f32)Port_Rand() / 0xffffffp7f);
        ray->flickDir = 0;
        ray->len = one;
        ray->pulseT = 0x0p0f;
        ray->pulseTime = def->ray[ray->idx].colB.w * 0xf00000p-19f;
        ray->pulseDir = 0;
        ray->col[0] = one;
        ray->col[1] = one;
        ray->col[2] = one;
        ray->col[3] = one;
        if (def->flags & 1) {
            EftRays_SetKey(ray, def, 0);
        } else {
            EftRays_SetKey(ray, def, 2);
        }
    }
}


void EftRays_Term(EftOTask *task) {
    List * __ptr32 __uptr list = &((EftRays * __ptr32 __uptr )task->work)->list;
    EftRay * __ptr32 __uptr ray = (EftRay * __ptr32 __uptr )List_GetHead(list);

    while (ray != 0) {
        ray = EftRays_FreeRay(list, ray);
    }
}


void EftRays_Update(EftOTask *task) {
    f32 alpha = 0x0p0f;
    EftRays * __ptr32 __uptr w = task->work;
    EftRaysArg * __ptr32 __uptr arg = &w->arg;

    if (!BtlScene_IsEffectStopped(arg->chr, arg->type)) {
        if (w->delay <= 0x0p0f) {
            EftRays_Step(w);
            if (w->flags & 0x04) {
                w->life -= 0x800000p-23f;
                if (w->life <= 0x0p0f) {
                    w->flags |= 0x08;
                }
            }
        } else {
            w->delay -= 0x800000p-23f;
        }
        if (w->flags & 0x08) {
            if (0x0p0f < w->hold) {
                w->hold -= 0x800000p-23f;
            } else {
                if (0x0p0f < w->fadeTime) {
                    alpha = w->fade / w->fadeTime;
                    w->fade -= 0x800000p-23f;
                }
                if (w->fade <= 0x0p0f) {
                    w->flags |= 0x10;
                    w->flags &= ~0x01;
                    alpha = 0x0p0f;
                }
                w->alpha = alpha;
            }
        }
    }
    if (w->flags & 0x10) {
        BtlTask_SetDead(task);
    } else {
        w->tex0 = EftRays_GetTex(arg->res, arg->tex);
    }
}


void EftRays_Reset(EftOTask *task) {
    BtlTask_SetDead(task);
}


void EftRays_Draw(EftOTask *task) {
    EftRays * __ptr32 __uptr w = task->work;
    EftRaysArg * __ptr32 __uptr arg = &w->arg;
    EftRay * __ptr32 __uptr ray;

    if (!BtlScene_IsEffectHidden(arg->chr, arg->type)) {
        ray = (EftRay * __ptr32 __uptr )List_GetHead(&w->list);
        Vu0Cur_Push();
        Vu0Cur_LoadMtx(&gBtlCamView->screenMtx);
        for (; ray != 0; ray = (EftRay * __ptr32 __uptr )List_GetNext(&ray->node)) {
            if (ray->flags & 1) {
                EftRays_DrawRay(w, ray);
            }
        }
        Vu0Cur_Pop();
    }
}







void EftRays_DrawRay(EftRays *w, EftRay *ray) {
    Mtx44 m;
    Mtx44 cam;
    Vec4 out[4];
    Vec4 corner[4];
    Vec4 uv[4];
    u8 verts[9][0x30];
    Vec4 p;
    Vec4 q;
    Vec4 scale;
    Vec4 color;
    Vec4 scr[4];
    EftRaysDef * __ptr32 __uptr def;
    Vec4 * __ptr32 __uptr pos;
    s32 i = 0;
    EftRaysRect * __ptr32 __uptr rect = &ray->rect;
    f32 grow;
    f32 ratio;

    def = w->arg.def;
    Vec4_Set(&corner[0], (-0x800000p-23f), (-0x800000p-23f), 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&corner[1], 0x800000p-23f, (-0x800000p-23f), 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&corner[2], (-0x800000p-23f), 0xa3d70ap-30f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], 0x800000p-23f, 0xa3d70ap-30f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&uv[0], 0x0p0f, 0xccccccp-28f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], 0x800000p-23f, 0xccccccp-28f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_StoreIdentity(&cam);
    pos = &w->pos;
    Mtx_InverseRT(&m, &gBtlCamView->camMtx);
    m.m[3][0] = 0x0p0f;
    m.m[3][1] = 0x0p0f;
    m.m[3][2] = 0x0p0f;
    Mtx_Mul(&cam, &cam, &m);
    ratio = rect->height / rect->ref;
    cam.m[3][2] = 0x0p0f;
    cam.m[3][1] = 0x0p0f;
    cam.m[3][0] = 0x0p0f;
    grow = 0x0p0f;
    for (; i < 4; i++) {
        Vec4_Copy(&p, &corner[i]);
        Mtx_StoreIdentity(&m);
        scale.x = (rect->width * ray->len + grow) * w->size;
        scale.y = (rect->height + grow) * w->size;
        scale.z = ratio * -0xa00000p-20f * w->size;
        scale.w = 0x800000p-23f;
        Mtx_ScaleDiag(&m, &m, &scale);
        Mtx_RotateZ(&m, &m, ray->rot);
        Mtx_MulVec4(&q, &m, &p);
        Mtx_MulVec4(&out[i], &cam, &q);
        Vec4_Add(&out[i], &out[i], pos);
        out[i].w = 0x800000p-23f;
    }
    color.x = rect->color.r * ray->col[0];
    color.y = rect->color.g * ray->col[1];
    color.z = rect->color.b * ray->col[2];
    color.w = rect->color.a * w->alpha;
    color.x = ((color.x) < 0x0p0f ? 0x0p0f : (0xff0000p-16f < (color.x) ? 0xff0000p-16f : (color.x)));
    color.y = ((color.y) < 0x0p0f ? 0x0p0f : (0xff0000p-16f < (color.y) ? 0xff0000p-16f : (color.y)));
    color.z = ((color.z) < 0x0p0f ? 0x0p0f : (0xff0000p-16f < (color.z) ? 0xff0000p-16f : (color.z)));
    color.w = ((color.w) < 0x0p0f ? 0x0p0f : (0xff0000p-16f < (color.w) ? 0xff0000p-16f : (color.w)));
    Vu0Cur_ProjectPoints(scr, out, 4);
    for (i = 0; i < 2; i++) {
        ClipVtx_Set(verts[0], &out[i], &uv[i], &color);
        ClipVtx_Set(verts[1], &out[i + 1], &uv[i + 1], &color);
        ClipVtx_Set(verts[2], &out[i + 2], &uv[i + 2], &color);
        EftGfx_DrawPolyAvgZFront(verts, def->ray[ray->idx].blend, 0, 0, 0, 0, w->tex0, 0);
    }
}




void EftRays_Step(EftRays *w) {
    f32 t = 0x0p0f;
    f32 d[4];
    EftRaysDef * __ptr32 __uptr def = w->arg.def;
    EftRay * __ptr32 __uptr ray = (EftRay * __ptr32 __uptr )List_GetHead(&w->list);

    while (ray != 0) {
        EftRaysRayDef * __ptr32 __uptr rd = &def->ray[ray->idx];

        ray->delay--;
        if (ray->delay <= 0) {
            ray->delay = 0;
            ray->flags |= 1;
        }
        if (!(ray->flags & 1)) {
            ray = (EftRay * __ptr32 __uptr )List_GetNext(&ray->node);
            continue;
        }
        if (def->flags & 1) {
            EftRays_LerpKey(ray, def);
        }
        if (def->flags & 2) {
            if (ray->flickDir) {
                ray->flickT -= 0x800000p-23f;
            } else {
                ray->flickT += 0x800000p-23f;
            }
            if (ray->flickT >= ray->flickTime) {
                ray->flickT = ray->flickTime;
                ray->lenA = rd->len.x + rd->len.y * ((f32)Port_Rand() / 0xffffffp7f);
                ray->lenB = rd->len.z + rd->len.w * ((f32)Port_Rand() / 0xffffffp7f);
                ray->flickDir ^= 1;
            } else if (ray->flickT <= 0x0p0f) {
                ray->flickT = 0x0p0f;
                ray->lenA = rd->len.x + rd->len.y * ((f32)Port_Rand() / 0xffffffp7f);
                ray->lenB = rd->len.z + rd->len.w * ((f32)Port_Rand() / 0xffffffp7f);
                ray->flickDir ^= 1;
            }
            t = ray->flickT / ray->flickTime;
            ray->len = ray->lenA + (ray->lenB - ray->lenA) * t;
        }
        if (def->flags & 4) {
            if (ray->pulseDir) {
                ray->pulseT -= 0x800000p-23f;
            } else {
                ray->pulseT += 0x800000p-23f;
            }
            if (ray->pulseT >= ray->pulseTime) {
                ray->pulseT = ray->pulseTime;
                ray->pulseDir ^= 1;
            } else if (ray->pulseT <= 0x0p0f) {
                ray->pulseT = 0x0p0f;
                ray->pulseDir ^= 1;
            }
            d[0] = rd->colB.x - rd->colA[0];
            d[1] = rd->colB.y - rd->colA[1];
            d[2] = rd->colB.z - rd->colA[2];
            t = ray->pulseT / ray->pulseTime;
            ray->col[0] = rd->colA[0] + d[0] * t;
            ray->col[1] = rd->colA[1] + d[1] * t;
            ray->col[2] = rd->colA[2] + d[2] * t;
        }
        ray->rot += rd->spin;
        ray->rot = EftMath_WrapAngle(ray->rot);
        ray = (EftRay * __ptr32 __uptr )List_GetNext(&ray->node);
    }
}


EftRay *EftRays_AllocRay(List *list) {
    EftRay * __ptr32 __uptr ray = (EftRay * __ptr32 __uptr )List_PopFront(&gEftRays->free);

    if (ray == 0) {
        return 0;
    }
    List_PushBack(list, &ray->node);
    return ray;
}


EftRay *EftRays_FreeRay(List *list, EftRay *ray) {
    EftRay * __ptr32 __uptr next = 0;

    if (ray != 0) {
        next = (EftRay * __ptr32 __uptr )List_GetNext(&ray->node);
        List_Remove(list, &ray->node);
        List_PushBack(&gEftRays->free, &ray->node);
    }
    return next;
}


u64 EftRays_GetTex(EftRaysTex *res, s32 n) {
    if (!(res->stepped & (1U << n))) {
        res->entry[n].tex0 = EftVram_AddTex(&res->entry[n], 1, 0);
        res->stepped |= 1U << n;
    }
    return res->entry[n].tex0;
}


void EftRays_SetKey(EftRay *ray, EftRaysDef *def, s32 key) {
    EftRaysKeyAnim * __ptr32 __uptr anim = &ray->anim;
    EftRaysRect * __ptr32 __uptr rect = &ray->rect;
    EftRaysKey * __ptr32 __uptr k;
    EftRaysRayDef * __ptr32 __uptr rd;

    anim->time = 0x0p0f;
    anim->total = def->ray[ray->idx].keyTime * 0xf00000p-19f;
    anim->split = anim->total * def->ray[ray->idx].keySplit;
    k = &def->ray[ray->idx].key[key];
    rect->color = k->color;
    rect->width = k->width;
    rect->height = k->height;
    rd = &def->ray[ray->idx];
    rect->ref = rd->key[2].height;
}




void EftRays_LerpKey(EftRay *ray, EftRaysDef *def) {
    EftRaysKeyAnim * __ptr32 __uptr anim = &ray->anim;
    EftRaysRayDef * __ptr32 __uptr rays = def->ray;
    EftRaysRect * __ptr32 __uptr rect = &ray->rect;
    f32 d;
    s32 di;
    EftRaysKey * __ptr32 __uptr a;
    EftRaysKey * __ptr32 __uptr b;
    s32 ka;
    s32 kb;
    f32 t;

    anim->time += 0x800000p-23f;
    if (anim->total < anim->time) {
        anim->time = anim->total;
    }
    if (anim->time < anim->split) {
        t = anim->time / anim->split;
        ka = 0;
        kb = 1;
    } else {
        ka = 1;
        t = anim->time - anim->split;
        kb = 2;
        t /= anim->total - anim->split;
    }
    a = &rays[ray->idx].key[ka];
    b = &rays[ray->idx].key[kb];
    di = b->color.r - a->color.r;
    rect->color.r = a->color.r + (u32)((f32)di * t);
    di = b->color.g - a->color.g;
    rect->color.g = a->color.g + (u32)((f32)di * t);
    di = b->color.b - a->color.b;
    rect->color.b = a->color.b + (u32)((f32)di * t);
    d = b->width - a->width;
    rect->width = a->width + d * t;
    d = b->height - a->height;
    rect->height = a->height + d * t;
}


s32 EftRays_IsTask(EftOTask *task) {
    if (task == 0) {
        return 0;
    }
    if ((u8)(task->state & 1)) {
        return 0;
    }
    return task->cls[0] == (void * __ptr32 __uptr )EftRays_Update;
}
