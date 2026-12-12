# 1 "/src/src/battle/eft_o_c.c"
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
# 1 "/src/src/battle/eft_o_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_o_c.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_o_c.c" 2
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
# 5 "/src/src/battle/eft_o_c.c" 2
# 44 "/src/src/battle/eft_o_c.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec4_Set(void *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Add(void *dst, void *a, void *b);
extern void Vec3_Sub(void *dst, void *a, void *b);
extern void Vec3_Scale(void *dst, void *src, f32 scale);
extern void Vec3_Normalize(void *dst, void *src);
extern f32 Vec3_Dot(void *a, void *b);
extern f32 EftMath_WrapAngle(f32 angle);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_StoreMtx(Mtx44 *m);
extern void Vu0Cur_Translate(void *pos);
extern void Vu0Cur_RotateZ(f32 angle);
extern void Vu0Cur_RotateX(f32 angle);
extern void Vu0Cur_RotateY(f32 angle);
extern void Vu0Cur_ScaleDiagUniform(f32 scale);

extern void *BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(void *pool, s32 size);
extern void BtlPool_Free(void *pool, void *p);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern f32 BtlScene_GetCharScale(s32 chr);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern void *BtlTask_CreateChildList(EftOTask *task, s32 count, s32 workSize);
extern EftOTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftOTask *task);
extern void BtlTask_SetOwnerTag(EftOTask *task, s32 flags);
extern void EftTexSet_Load32(void *set, s32 *pack);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, void *out);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern s32 BtlCharApi_IsChargingKiBlast(s32 objId);
extern s32 BtlCharApi_IsChanging(s32 objId);

extern void EftEmit_LoadSet(void *owner, EftOSet *set, void *head, s32 *base, s32 common, s32 idx);
extern void EftEmit_FreeSet(EftOSet *set);
extern void EftEmit_BeginFrame(EftOSet *set);
extern s32 EftEmit_GetEndFrames(EftOSet *set);
extern void EftEmit_InitState(EftOSet *set, void *state);
extern void EftEmit_TermState(EftOSet *set, void *state);
extern s32 EftEmit_GetFlagsFromMask(EftOSet *set, void *state, s32 objId, s32 type, s32 idx, s32 ending, s32 kill,
                                    s32 mask);
extern void EftEmit_Spawn(EftOSet *set, void *state, EftOEmitNodes *nodes, void *pos, void *dir, s32 objId,
                          s32 node, s32 arg7, s32 type, s32 idx, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftOSet *set, void *state);
extern s32 EftEmit_UpdateAlive(EftOSet *set, void *state);
extern void EftEmit_SetNode(EftOEmitNodes *nodes, s32 slot, s32 node, void *pos);
extern void EftEmit_RefreshFixedNodes(s32 objId, EftOEmitNodes *nodes);
extern void EftEmit_UpdateTrailWidth(EftOSet *set, void *state);

extern void EftMesh_Init(void *model, s32 *data);
extern void EftMesh_SetTex(void *model, void *tex);
extern void EftMesh_SetMtx(void *model, Mtx44 *m);
extern void EftMesh_Copy(void *model, void *proto);
extern void EftMesh_SetTexBase(void *model, s32 a1);
extern void EftMesh_SetOwner(void *model, s32 objId, s32 a2);

extern void EftDisc_SpawnParts(EftOTask *task, s32 mode);
extern void EftDisc_AddHit(EftOTask *task);
extern void EftDisc_SetTex(EftODisc *w, void *tex, s32 a, s32 b);

extern void EftDisc_Home(void *out, void *pos, void *dir, s32 objId, f32 speed, f32 maxTurn, f32 bank);




extern void EftDisc_StepTex(EftODisc *w);
extern s32 EftDiscMgr_PushHeld(EftOTask *task, s32 objId, s32 kind);

extern void * __ptr32 __uptr gEftBodyFxClass[6];




void EftBodyFx_UpdateParts(s32 objId, EftOTask *task, EftOSet *set) {
    EftBodyFx * __ptr32 __uptr w = task->work;
    s32 g;
    s32 p;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            EftOGroupDef * __ptr32 __uptr gd = set->grp[g].def;

            for (p = 0; p < gd->count; p++) {
                s32 f = EftEmit_GetFlagsFromMask(set, w->state, objId, g, p, w->flags & 2, 0, w->phase);

                if (f != 0) {
                    EftEmit_Spawn(set, w->state, &w->nodes, &w->pos, &w->dir, objId, 0, 4, g, p, f, w->scale);
                }
            }
        }
    }
}


void EftBodyFx_Init(EftOTask *task, EftBodyFxArg *arg) {
    Vec4 tip;
    EftBodyFx * __ptr32 __uptr w = task->work;
    EftOVec * __ptr32 __uptr dir = &w->dir;

    memset(w, 0, sizeof(EftBodyFx));
    w->arg = *arg;
    w->flags |= 1;
    w->scale = BtlScene_GetCharScale(arg->objId);
    if (w->scale < 0x800000p-24f) {
        w->scale = 0x800000p-24f;
    }
    BtlCharApi_GetNodePos(arg->objId, 3, &w->pos);
    BtlCharApi_GetNodePos(arg->objId, 3, dir);
    BtlCharApi_GetNodePos(arg->objId, 0x2E, &tip);
    Vec3_Sub(dir, &tip, dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(dir, dir);
    w->set = &gEftBodyFx->set[arg->unk4];
    EftEmit_InitState(w->set, w->state);
    w->phase |= 1;
    EftEmit_SetNode(&w->nodes, 0, 3, 0);
    w->flags |= 8;
    w->endLife = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftBodyFx_Term(EftOTask *task) {
    EftBodyFx * __ptr32 __uptr w = task->work;
    EftBodyFxArg * __ptr32 __uptr arg = &w->arg;

    EftEmit_TermState(w->set, w->state);
    w->flags = 0;
    gEftBodyFx->task[arg->objId] = 0;
}


void EftBodyFx_Update(EftOTask *task) {
    Vec4 tip;
    EftBodyFx * __ptr32 __uptr w = task->work;
    EftBodyFxArg * __ptr32 __uptr arg = &w->arg;
    EftOVec * __ptr32 __uptr dir = &w->dir;

    if (!BtlScene_IsEffectStopped(arg->objId, 4)) {
        BtlCharApi_GetNodePos(arg->objId, 3, &w->pos);
        BtlCharApi_GetNodePos(arg->objId, 3, dir);
        BtlCharApi_GetNodePos(arg->objId, 0x2E, &tip);
        Vec3_Sub(dir, &tip, dir);
        w->dir.w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        EftEmit_RefreshFixedNodes(arg->objId, &w->nodes);
        EftBodyFx_UpdateParts(arg->objId, task, w->set);
        if (w->flags & 2) {
            w->endTime += 0x800000p-23f;
            if (w->endLife <= w->endTime) {
                w->flags |= 4;
            }
        }
    }
    if (w->flags & 4) {
        BtlTask_SetDead(task);
    }
}


void EftBodyFx_Reset(EftOTask *task) {
    EftBodyFx * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x20)) {
        w->flags |= 0x20;
        EftEmit_KillAll(w->set, w->state);
    }
    BtlTask_SetDead(task);
}


void EftBodyFx_PostUpdate(EftOTask *task) {
    EftBodyFx * __ptr32 __uptr w = task->work;

    if (w->flags & 0x10) {
        if (!EftEmit_UpdateAlive(w->set, w->state)) {
            w->flags &= ~8;
        } else {
            w->flags |= 8;
        }
        w->phase = 0;
    }
    w->flags |= 0x10;
}


void EftBodyFx_Draw(EftOTask *task) {
}


void EftBodyFxMgr_Init(EftOTask *task) {
    s32 id[1];
    s32 i;

    gEftBodyFx = ({ __auto_type __r2l1 = (sizeof(EftBodyFxMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftBodyFx, 0, sizeof(EftBodyFxMgr));
    gEftBodyFxList = BtlTask_CreateChildList(task, 3, sizeof(EftBodyFx));
    id[0] = 0x23F;
    for (i = 0; i < 1; i++) {
        EftEmit_LoadSet(0, &gEftBodyFx->set[i], 0, 0, 1, id[i]);
    }
}


void EftBodyFxMgr_Term(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        EftEmit_FreeSet(&gEftBodyFx->set[i]);
    }
    ({ __auto_type __r2l3 = (gEftBodyFx); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    gEftBodyFx = 0;
}


void EftBodyFxMgr_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        EftEmit_BeginFrame(&gEftBodyFx->set[i]);
    }
}


s32 EftBodyFx_Start(EftBodyFxArg arg) {
    if (gEftBodyFx->task[arg.objId] != 0) {
        return 0;
    }
    gEftBodyFx->task[arg.objId] = BtlTaskList_AddTail(gEftBodyFxList, gEftBodyFxClass, &arg);
    return gEftBodyFx->task[arg.objId] != 0;
}


s32 EftBodyFx_Stop(s32 objId) {
    EftOTask * __ptr32 __uptr t = gEftBodyFx->task[objId];
    EftBodyFx * __ptr32 __uptr w;

    if (t == 0) {
        return 0;
    }
    w = t->work;
    if (!(w->flags & 1)) {
        return 0;
    }
    w->flags |= 2;
    return 1;
}
# 314 "/src/src/battle/eft_o_c.c"
void EftDiscMgr_Init(EftOTask *task) {
    gEftDisc = ({ __auto_type __r2l5 = (sizeof(EftODiscMgr)); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    gEftDisc->res = 0;
    gEftDisc->res = ({ __auto_type __r2l7 = ((0x660 + 2 * 10 * 4)); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l8, __r2l7); });
    gEftDisc->res->packTexA = BtlScene_GetCommonEntry(0x238);
    gEftDisc->res->packTexB = BtlScene_GetCommonEntry(0x23A);
    gEftDisc->res->packModelA = BtlScene_GetCommonEntry(0x239);
    gEftDisc->res->packModelB = BtlScene_GetCommonEntry(0x23B);
    EftTexSet_Load32(&gEftDisc->res->texA, gEftDisc->res->packTexA);
    EftTexSet_Load32(&gEftDisc->res->texB, gEftDisc->res->packTexB);
    EftMesh_Init(gEftDisc->res->modelA, gEftDisc->res->packModelA);
    EftMesh_Init(gEftDisc->res->modelB, gEftDisc->res->packModelB);
    EftMesh_SetTex(gEftDisc->res->modelA, &gEftDisc->res->texA);
    EftMesh_SetTex(gEftDisc->res->modelB, &gEftDisc->res->texB);
    EftMesh_SetTexBase(gEftDisc->res->modelA, 0);
    EftMesh_SetTexBase(gEftDisc->res->modelB, 0);
    gEftDisc->res->unk410 = 0;
    gEftDisc->res->list = BtlTask_CreateChildList(task, 20, sizeof(EftODisc));
}


void EftDiscMgr_Update(void) {
    gEftDisc->res->texA.unk204 = 0;
    gEftDisc->res->texB.unk204 = 0;
}


void EftDiscMgr_Reset(void) {
}


void EftDiscMgr_Term(void) {

 extern void Port_StoryNativeDiscReset(void);Port_StoryNativeDiscReset();

    ({ __auto_type __r2l9 = (gEftDisc->res); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    ({ __auto_type __r2l11 = (gEftDisc); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    gEftDisc = 0;
}


void EftDisc_Init(EftOTask *task, EftODiscArg *arg) {
    EftODisc * __ptr32 __uptr w = task->work;
    void * __ptr32 __uptr model;
    f32 life;
    f32 roll;

    memset(w, 0, sizeof(EftODisc));
    w->arg = *arg;
    BtlCharApi_GetNodePos(arg->objId, arg->hand ? 0x15 : 0x23, &arg->pos);
    BtlCharApi_GetNodePos(arg->objId, 0x11, &w->prev);
    Vec4_Copy(&w->prev2, &w->prev);
    Vec4_Copy(&w->dir, &arg->dir);
    Vec4_Set(w->color, 0xfe0000p-17f, 0xfe0000p-17f, 0xfe0000p-17f, 0x0p0f);
    w->rollAngle = EftMath_WrapAngle(arg->roll * 0xc90fdap-21f);
    w->rollLeft = w->rollTime = arg->rollTime * 0xf00000p-19f;
    if (arg->rollTime < 0x0p0f) {
        w->rollTime = 0x800000p-23f;
        w->rollLeft = (-0x800000p-23f);
    }
    w->size = BtlCharApi_GetHeight(arg->objId) / 0x9accccp-19f;
    life = arg->life * 0xf00000p-19f;
    w->age = 0x0p0f;
    w->life = life;
    w->growTime = arg->grow * 0xf00000p-19f;
    w->fadeLeft = w->fadeTime = life * (0x800000p-23f - arg->fade);
    switch (arg->kind) {
    case 0:
    case 1:
        roll = w->rollAngle;
        if (arg->hand == 0) {
            roll = -roll;
        }
        w->rollAngle = roll;
        w->spin = ((f32)Port_Rand() / 0xffffffp7f * 0xa3d70ap-30f + 0xccccccp-27f) * 0xc90fdap-22f;
        model = w->model;
        EftMesh_Copy(model, gEftDisc->res->modelA);
        if (!EftDiscMgr_PushHeld(task, arg->objId, arg->kind)) {
            w->flags |= 0x0004;
        }
        if (arg->kind == 1) {
            w->flags |= 0x1000;
        }
        w->flags |= 0x0008;
        w->size *= 0xc00000p-23f;
        break;
    case 2:
        roll = w->rollAngle;
        if (arg->hand == 0) {
            roll = -roll;
        }
        w->rollAngle = roll;
        w->spin = ((f32)Port_Rand() / 0xffffffp7f * 0xa3d70ap-30f + 0xccccccp-27f) * 0xc90fdap-22f;
        model = w->model;
        EftEmit_InitState(arg->set, w->state);
        EftMesh_Copy(model, gEftDisc->res->modelA);
        w->flags |= 0x0080 | 0x0008;
        break;
    case 3:
        w->rotY = 0xc90fdap-22f;
        model = w->model;
        w->grown = 0x800000p-23f;
        EftMesh_Copy(model, gEftDisc->res->modelB);
        w->flags |= 0x0020;
        break;
    case 4:
        w->rotY = 0xc90fdap-22f;
        w->grown = 0x800000p-23f;
        model = w->model;
        EftEmit_InitState(arg->set, w->state);
        EftMesh_Copy(model, gEftDisc->res->modelB);
        w->flags |= 0x0080 | 0x0020;
        break;
    default:
        model = w->model;
        break;
    }
    if (!(w->flags & 0x0080)) {
        EftMesh_SetOwner(model, arg->objId, 0);
    } else {
        EftMesh_SetOwner(model, arg->objId, 1);
    }
    EftDisc_SetTex(w, w->tex, arg->texA, arg->texB);
    w->flags |= 0x0001;
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}






void EftDisc_Update(EftOTask *task) {

    extern int Port_StoryNativeDiscUpdate(void*);if(Port_StoryNativeDiscUpdate(task))return;

    Vec4 v[2];
    Vec4 c;
    Mtx44 mtx;
    s32 hold = 0;
    f32 pitch = 0x0p0f;
    EftODisc * __ptr32 __uptr w = task->work;
    EftODiscArg * __ptr32 __uptr arg = &w->arg;
    s32 stopped;
    f32 yaw;
    f32 r;
    f32 t;

    if (!(w->flags & 0x0080)) {
        stopped = BtlScene_IsEffectStopped(arg->objId, 0);
        if (BtlCharApi_IsChanging(arg->objId)) {
            w->flags |= 0x0004;
        }
        if (arg->kind == 0 && (w->flags & 0x0008) && !BtlCharApi_IsChargingKiBlast(arg->objId)) {
            w->flags |= 0x0400 | 0x0004;
        }
    } else {
        stopped = BtlScene_IsEffectStopped(arg->objId, 1);
        hold = (arg->src->def->flags >> 1) & 1;
    }
    if (!stopped && !hold) {
        memset(v, 0, sizeof(v));
        memset(&c, 0, sizeof(c));
        if (w->flags & 0x0008) {
            if (arg->kind < 3) {
                if (w->timer < w->growTime) {
                    r = w->timer / w->growTime;
                    t = ((r) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (r) ? 0x800000p-23f : (r)));
                    w->grown = t;
                    w->alpha = t * 0xfe0000p-17f;
                } else {
                    w->alpha = 0xfe0000p-17f;
                    w->grown = 0x800000p-23f;
                    w->flags |= 0x0800;
                }
                if (arg->hand != 0) {
                    BtlCharApi_GetNodePos(arg->objId, 0x14, &v[0]);
                    BtlCharApi_GetNodePos(arg->objId, 0x15, &v[1]);
                } else {
                    BtlCharApi_GetNodePos(arg->objId, 0x22, &v[0]);
                    BtlCharApi_GetNodePos(arg->objId, 0x23, &v[1]);
                }
                Vec3_Sub(&c, &v[1], &v[0]);
                Vec3_Normalize(&c, &c);
                Vec3_Scale(&c, &c, w->size * 0xc00000p-22f);
                Vec3_Add(&arg->pos, &v[1], &c);
                arg->pos.y += Port_cosf(EftMath_WrapAngle(w->timer * 0xa3d70ap-28f * 0xc90fdap-22f));
            }
            if (w->flags & 0x1000) {
                if (w->flags & 0x0800) {
                    w->flags &= ~0x0008;
                    w->flags |= 0x0020;
                }
            }
        }
        memset(&v[0], 0, sizeof(Vec4));
        memset(&v[1], 0, sizeof(Vec4));
        memset(&c, 0, sizeof(c));
        if (w->flags & 0x0020) {
            EftDisc_Home(&arg->dir, &arg->pos, &arg->dir, arg->objId, arg->speed, arg->turn, arg->bank);
            Vec4_Copy(&w->dir, &arg->dir);
            Vec3_Scale(&c, &arg->dir, arg->speed);
            if (w->flags & 0x2000) {
                Vec4_Copy(&w->prev2, &w->prev);
                Vec4_Copy(&w->prev, &arg->pos);
            } else {
                BtlCharApi_GetNodePos(arg->objId, 0x11, &w->prev);
                Vec4_Copy(&w->prev2, &w->prev);
            }
            Vec3_Add(&arg->pos, &arg->pos, &c);
            pitch = EftMath_WrapAngle(Mathf_Asin(-arg->dir.y));
            if (!(arg->kind < 3)) {
                if (w->timer < w->growTime) {
                    r = w->timer / w->growTime;
                    t = ((r) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (r) ? 0x800000p-23f : (r)));
                    w->alpha = t * 0xfe0000p-17f;
                } else {
                    w->alpha = 0xfe0000p-17f;
                }
            }
            if (w->life - w->fadeTime <= w->age || (w->flags & 0x0002)) {
                r = w->fadeLeft / w->fadeTime;
                t = ((r) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (r) ? 0x800000p-23f : (r)));
                w->alpha = t * 0xfe0000p-17f;
                w->fadeLeft -= 0x800000p-23f;
            }
            if (arg->kind < 3) {
                {
                    f32 k = 0x0p0f;

                    if (k < w->rollLeft) {
                        r = w->rollLeft / w->rollTime;
                        if (!(r < k)) {
                            k = (0x800000p-23f < r) ? 0x800000p-23f : r;
                        }
                        w->rollAngle = w->rollAngle * k;
                        w->rollLeft -= 0x800000p-23f;
                    }
                }
                if (BtlCharApi_IsLockedOn(arg->objId)) {
                    f32 side;

                    ({ __auto_type __r2l13 = (&v[0]); __auto_type __r2l14 = (BtlCharApi_GetOpponentObjId(arg->objId)); BtlCharApi_GetNodePos(__r2l14, 3, __r2l13); });
                    Vec3_Sub(&v[1], &v[0], &arg->pos);
                    Vec3_Normalize(&v[1], &v[1]);
                    side = w->dir.z * v[1].x - w->dir.x * v[1].z;
                    if (0x0p0f <= Vec3_Dot(&w->dir, &v[1])) {
                        f32 bank = side * 0xc90fdap-22f * 0x999999p-23f;

                        if (bank < (-0xc90fdap-24f)) {
                            w->bankAngle = (-0xc90fdap-24f);
                        } else if (0xc90fdap-24f < bank) {
                            w->bankAngle = 0xc90fdap-24f;
                        } else {
                            w->bankAngle = bank;
                        }
                    }
                }
            }
            w->age += 0x800000p-23f;
            if (w->life <= w->age) {
                w->flags |= 0x0004;
            }
            w->flags |= 0x2000;
        }
        if (w->grown <= 0x0p0f || w->alpha <= 0x0p0f) {
            w->flags &= ~0x0040;
        } else {
            w->flags |= 0x0040;
        }
        if (arg->kind < 3) {
            w->rotY += w->spin;
            w->rotY = EftMath_WrapAngle(-w->rotY);
        }
        if (!(arg->kind < 3)) {
            w->rotX += w->spin;
            w->rotX = EftMath_WrapAngle(w->rotX);
        }
        yaw = EftMath_WrapAngle(Port_atan2f(arg->dir.x, arg->dir.z));
        Vu0Cur_Push();
        Vu0Cur_LoadIdentity();
        Vu0Cur_ScaleDiagUniform(arg->scale * w->size * w->grown);
        Vu0Cur_RotateY(w->rotY);
        Vu0Cur_RotateX(w->rotX);
        Vu0Cur_RotateZ(EftMath_WrapAngle(w->bankAngle + w->rollAngle));
        Vu0Cur_RotateX(pitch);
        Vu0Cur_RotateY(yaw);
        Vu0Cur_Translate(&arg->pos);
        Vu0Cur_StoreMtx(&mtx);
        EftMesh_SetMtx(w->model, &mtx);
        Vu0Cur_Pop();
        if (w->flags & 0x0002) {
            if (!(w->flags & 0x0040)) {
                w->flags |= 0x0004;
            }
        }
        if (w->flags & 0x0080) {
            EftDisc_SpawnParts(task, 0);
            EftEmit_UpdateTrailWidth(arg->set, w->state);
        }
        if (w->flags & 0x0020) {
            if (!(w->flags & (0x0002 | 0x0004))) {
                EftDisc_AddHit(task);
            }
        }
        if (w->flags & 0x0004) {
            w->flags &= ~0x0001;
            BtlTask_SetDead(task);
        }
        w->timer += 0x800000p-23f;
    }
    if (!(w->flags & 0x0004)) {
        EftDisc_StepTex(w);
    }
}
