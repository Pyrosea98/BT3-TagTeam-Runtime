# 1 "/src/src/battle/eft_o_b.c"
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
# 1 "/src/src/battle/eft_o_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_o_b.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_o_b.c" 2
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
# 5 "/src/src/battle/eft_o_b.c" 2
# 81 "/src/src/battle/eft_o_b.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec3_Add(void *dst, void *a, void *b);
extern void Vec3_Scale(void *dst, void *src, f32 scale);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(void *dst, Mtx44 *m, void *src);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, void *pos);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_ScaleDiagUniform(Mtx44 *dst, Mtx44 *src, f32 scale);
extern void Vec3_Copy(void *dst, void *src);
extern void Vec3_Clamp(void *dst, void *src, f32 lo, f32 hi);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftAim_Home(void *out, void *pos, void *dir, s32 objId, f32 speed, f32 maxTurn);

extern void *BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(void *pool, s32 size);
extern void BtlPool_Free(void *pool, void *p);
extern s32 BtlScene_IsCharStopped(s32 objId);
extern void *BtlTask_CreateChildList(EftOTask *task, s32 count, s32 workSize);
extern EftOTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftOTask *task);
extern void BtlTask_SetOwnerTag(EftOTask *task, s32 flags);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, void *out);

extern EftOHitRec *EftHit_GetNew(void);
extern void EftHit_Add(EftOHitRec *rec);
extern void *EftHitArena_AllocSphere(void);
extern void *EftHitArena_AllocBox(void);
extern void EftHit_SetShapeSpheres(EftOHitRec *rec, void *a, void *b);
extern void EftHit_SetShapeBoxes(EftOHitRec *rec, void *a, void *b);
extern void ColCapsule_Set(void *box, void *from, void *to, f32 radius);
extern void ColSphere_Set(void *sphere, void *center, f32 radius);

extern s32 EftShot_TestBits(s32 objId, s32 mask);
extern s32 EftShot_GetAttrKind(s32 objId, u64 bits);
extern void EftEmit_InitState(EftOSet *set, void *state);
extern void EftEmit_TermState(EftOSet *set, void *state);
extern s32 EftEmit_GetFlagsFromReq(EftOSet *set, void *state, s32 objId, s32 type, s32 idx, s32 ending, s32 kill);
extern s32 EftEmit_GetResetFlags(EftOSet *set, void *state, s32 type, s32 idx);
extern void EftEmit_SpawnOwn(EftOSet *set, void *state, EftOEmitNodes *nodes, void *pos, void *dir, s32 type,
                             s32 idx, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftOSet *set, void *state);
extern s32 EftEmit_UpdateAlive(EftOSet *set, void *state);
extern void EftEmit_UpdateNodesReq(EftOSrc *src, EftOEmitNodes *nodes);
extern void EftEmit_UpdateTrailWidth(EftOSet *set, void *state);
extern f32 EftEmit_GetTrailWidth(void *state);

extern s32 EftObj_Create(void *arg, s32 *pack);
extern void EftObj_Destroy(s32 obj);
extern void EftObj_PlayAnim(s32 obj, s32 anim, s32 mode);
extern s32 EftObj_IsAnimPlaying(s32 obj);
extern void EftObj_SetMtx(s32 obj, Mtx44 *m);
extern void EftObj_SetVisible(s32 obj, s32 show);
extern void EftObj_Nop(s32 obj, s32 a1);

extern void * __ptr32 __uptr gEftBlastObjClass[6];

extern f32 Port_sqrtf(f32);
# 1 "port/include/mod_big_shot.inc" 1


typedef struct PortBigShot {
    u32 task,work,original,epoch;
    int redirected,tier,age,limit,ending;
    Vec4 dir;
    u8 source[0x50] __attribute__((aligned(16)));
} PortBigShot;
static PortBigShot sBigShot[60];
static u32 sBigShotEpoch=1;
int Port_BigShotSource(void *src){int i;for(i=0;i<60;i++)if(sBigShot[i].task&&sBigShot[i].epoch==sBigShotEpoch&&sBigShot[i].redirected&&src==sBigShot[i].source)return 1;return 0;}
void Port_BigShotReset(void){if(++sBigShotEpoch==0)sBigShotEpoch=1;}
static PortBigShot *big_shot_find(void *ptr){int i;for(i=0;i<60;i++)if(sBigShot[i].task==(u32)ptr)return &sBigShot[i];return 0;}
static void big_shot_register(EftOTask *task){
    extern int Port_BloodReviewEnabled(int);int i;PortBigShot *b;EftBlastObj *w=task->work;
    if(!Port_BloodReviewEnabled(2))return;
    b=big_shot_find(task);if(!b){for(i=0;i<60&&sBigShot[i].task;i++);if(i==60)return;b=&sBigShot[i];}
    memset(b,0,sizeof(*b));b->task=(u32)task;b->work=(u32)w;b->original=(u32)w->src;b->epoch=sBigShotEpoch;
}
int Port_BigShotReady(void *ptr){
    PortBigShot *b=big_shot_find(ptr);EftOTask *task=ptr;EftBlastObj *w;int slot;
    if(!b||!task||b->redirected||b->epoch!=sBigShotEpoch||b->work!=(u32)task->work)return 0;
    w=task->work;if(!w->src||(u32)w->src!=b->original)return 0;
    slot=((s32*)w->src)[1];
    return (w->flags&0x0001)&&!(w->flags&(0x0002|0x0004|0x0010|0x0080|0x0100))&&
        w->delay<=0&&w->speed>0x83126ep-33f&&w->speed<0xfa0000p-14f&&slot>=2&&slot<=4;
}
int Port_BigShotTry(void *ptr,int defender,void *hit,const void *point){
    extern int Port_BigBeamAccept(int,void*,int);
    extern void BtlCharApi_GetDeflectDir(s32,void*),Port_TargetHit(int,int),Port_Dbg3(const char*,int,int,int,int);
    EftOTask *task=ptr;PortBigShot *b;EftBlastObj *w;EftOSrc *src;Vec4 dir,target;float len;int owner,tier,j;
    const Vec4 *p=point;
    if(!Port_BigShotReady(ptr)||!p||defender<0||defender>=16)return 0;
    if(!(p->x>=-1000000&&p->x<=1000000&&p->y>=-1000000&&p->y<=1000000&&p->z>=-1000000&&p->z<=1000000))return 0;
    b=big_shot_find(task);w=task->work;src=w->src;owner=src->objId;
    if(owner<0||owner>=16||owner==defender)return 0;
    tier=Port_BigBeamAccept(defender,hit,1)?1:Port_BigBeamAccept(defender,hit,2)?2:0;
    if(!tier)return 0;
    for(j=0;j<0x50/4;j++)((u32*)b->source)[j]=((u32*)src)[j];
    w->src=(EftOSrc*)b->source;w->src->objId=defender;
    BtlCharApi_GetDeflectDir(defender,&dir);
    if(tier==2){BtlCharApi_GetNodePos(owner,0x11,&target);dir.x=target.x-p->x;dir.y=target.y-p->y;dir.z=target.z-p->z;}
    len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);
    if(!(len>0x83126ep-33f)){dir.x=-w->dir.x;dir.y=-w->dir.y;dir.z=-w->dir.z;len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);}
    if(len>0x83126ep-33f){dir.x/=len;dir.y/=len;dir.z/=len;}else{dir.x=dir.y=0;dir.z=-1;}
    dir.w=0;b->dir=dir;Vec4_Copy(&w->dir,&dir);
    w->pose.start=*p;w->pose.pos=*p;w->pose.prev=*p;w->delay=0;
    w->pose.vel.x=dir.x*w->speed;w->pose.vel.y=dir.y*w->speed;w->pose.vel.z=dir.z*w->speed;w->pose.vel.w=0;
    b->redirected=1;b->tier=tier;b->age=b->ending=0;
    b->limit=w->life>0?w->life*30:180;if(b->limit>600)b->limit=600;
    Port_TargetHit(defender,owner);
    Port_Dbg3("big shot redirected original/new/tier/effect",owner,defender,tier,src->def->id);
    return tier;
}
static int big_shot_step(EftOTask *task){
    PortBigShot *b=big_shot_find(task);EftBlastObj *w=task->work;EftOSrc *original;int i,j;
    if(!b||!b->redirected)return 0;
    if(b->epoch!=sBigShotEpoch){BtlTask_SetDead(task);return 1;}
    if(BtlScene_IsCharStopped(w->src->objId))return 1;
    original=(EftOSrc*)b->original;


    w->flags&=~(0x0002|0x0004|0x0020|0x0040|0x0080|0x0100|0x0200);
    Vec4_Copy(&w->dir,&b->dir);w->pose.prev=w->pose.pos;
    if(!b->ending){
        if(b->tier==2)EftAim_Home(&w->dir,&w->pose.pos,&w->dir,w->src->objId,w->speed,w->src->def->homing>0xccccccp-28f?w->src->def->homing:0xccccccp-28f);
        Vec4_Copy(&b->dir,&w->dir);
        w->pose.vel.x=b->dir.x*w->speed;w->pose.vel.y=b->dir.y*w->speed;w->pose.vel.z=b->dir.z*w->speed;
        Vec3_Add(&w->pose.pos,&w->pose.pos,&w->pose.vel);
        if(++b->age>=b->limit)b->ending=1;
    }
    for(i=0;i<6;i++){for(j=0;j<2;j++)w->nodes.n[i][j].pos=w->pose.pos;w->nodes.c[i].pos=w->pose.pos;}
    if(w->flags&0x1000)EftBlastObj_UpdateModel(task);
    if(b->ending)w->flags|=0x0002;
    EftBlastObj_UpdateParts(original->objId,task,w->set,0);
    if(b->ending){BtlTask_SetDead(task);return 1;}
    EftEmit_UpdateTrailWidth(w->set,w->state);EftBlastObj_AddHit(task);return 1;
}
static int big_shot_post(EftOTask *task){
    PortBigShot *b=big_shot_find(task);EftBlastObj *w=task->work;
    if(!b||!b->redirected)return 0;
    if(!BtlScene_IsCharStopped(w->src->objId)){
        EftEmit_UpdateAlive(w->set,w->state);
        if((task->result&4)||(task->flags&1))b->ending=1;
    }
    return 1;
}
static void big_shot_forget(void *task){PortBigShot *b=big_shot_find(task);if(b)b->task=0;}
# 145 "/src/src/battle/eft_o_b.c" 2



void EftBlastObj_AddHit(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w = task->work;
    EftOHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    EftOSrc * __ptr32 __uptr src = w->src;
    f32 r;

    r = w->scale * EftEmit_GetTrailWidth(w->state);
    rec->pose = w->pose;
    rec->task = task;
    rec->src = src;
    if (w->flags & 0x0100) {
        rec->flags |= 0x80;
    }
    if (w->flags & 0x0800) {
        rec->flags |= 0x10;
    }
    switch (src->def->shape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->pose.start, &w->pose.pos, r);
        ColCapsule_Set(b, &w->pose.start, &w->pose.prev, r);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, &w->pose.pos, r);
        ColSphere_Set(b, &w->pose.prev, r);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftBlastObj_InitModel(EftOTask *task) {
    EftBlastObjModel * __ptr32 __uptr m = &((EftBlastObj * __ptr32 __uptr )task->work)->model;

    m->obj = EftObj_Create(m->arg, m->pack);
    m->step = -1;
    EftObj_SetVisible(m->obj, 0);
    EftObj_Nop(m->obj, 0);
}





void EftBlastObj_UpdateModel(EftOTask *task) {
    Mtx44 mtx;
    Vec4 dir;
    Vec4 pos;
    s32 change = 0;
    s32 mode = 1;
    EftBlastObj * __ptr32 __uptr w = task->work;
    EftBlastObjModel * __ptr32 __uptr m;
    f32 pitch;
    f32 yaw;

    Mtx_StoreIdentity(&mtx);
    Mtx_ScaleDiagUniform(&mtx, &mtx, w->scale);
    m = &w->model;
    if (w->flags & 0x2000) {
        if (m->step < 0) {
            if (m->time >= 0x0p0f) {
                change = 1;
                m->step++;
            }
        } else if (m->step < 1) {
            if (!EftObj_IsAnimPlaying(m->obj)) {
                change = 1;
                m->time = 0x0p0f;
                mode = 2;
                m->step++;
            }
        } else if (m->step < 2) {
            if (w->flags & 0x4000) {
                m->time = 0x0p0f;
                m->step++;
                change = 1;
                w->flags &= ~0x0080;
            }
        } else if (m->step < 3) {
            if (!EftObj_IsAnimPlaying(m->obj)) {
                m->step++;
                m->time = 0x0p0f;
                change = 1;
                w->flags &= ~0x0040;
            }
        } else if (m->step < 4) {
            if (!EftObj_IsAnimPlaying(m->obj)) {
                change = 1;
                m->time = 0x0p0f;
                mode = 2;
                m->step++;
            }
        }
        if (change) {
            EftObj_PlayAnim(m->obj, m->step, mode);
        }
        Vec3_Clamp(&dir, &w->dir, (-0x800000p-23f), 0x800000p-23f);
        if (!(w->flags & 0x0040)) {
            ({ __auto_type __r2l1 = (EftMath_WrapAngle(Mathf_Asin(dir.y))); __auto_type __r2l2 = (&mtx); __auto_type __r2l3 = (&mtx); Mtx_RotateX(__r2l3, __r2l2, __r2l1); });
        }
        ({ __auto_type __r2l4 = (EftMath_WrapAngle(Port_atan2f(dir.x, dir.z) + 0xc90fdap-22f)); __auto_type __r2l5 = (&mtx); __auto_type __r2l6 = (&mtx); Mtx_RotateY(__r2l6, __r2l5, __r2l4); });
        Vec4_Copy(&pos, &w->pose.pos);
        if (!(w->flags & 0x0040)) {
            EftOVec ofs = { 0x0p0f, 0xb00000p-21f, 0x0p0f, 0x800000p-23f };

            if (w->src->def->id == 0x26E) {
                ofs.y = w->scale * 0xb00000p-21f;
            } else if (w->src->def->id == 0x26F) {
                ofs.y = w->scale * 0xe00000p-21f;
            }
            Mtx_MulVec4(&ofs, &mtx, &ofs);
            Vec3_Add(&pos, &pos, &ofs);
        }
        Mtx_Translate(&mtx, &mtx, &pos);
    } else {
        Vec3_Clamp(&dir, &w->dir, (-0x800000p-23f), 0x800000p-23f);
        pitch = Mathf_Asin(dir.y);
        yaw = Port_atan2f(dir.x, dir.z) + 0xc90fdap-22f;
        pitch = EftMath_WrapAngle(pitch);
        ({ __auto_type __r2l7 = (EftMath_WrapAngle(yaw)); __auto_type __r2l8 = (&mtx); __auto_type __r2l9 = (&mtx); Mtx_RotateY(__r2l9, __r2l8, __r2l7); });
        Mtx_RotateX(&mtx, &mtx, pitch);
        Mtx_Translate(&mtx, &mtx, &w->pose.pos);
    }
    EftObj_SetMtx(m->obj, &mtx);
    EftObj_SetVisible(m->obj, 1);
    m->time += 0x800000p-23f;
}


void EftBlastObj_TermModel(EftOTask *task) {
    EftObj_Destroy(((EftBlastObj * __ptr32 __uptr )task->work)->model.obj);
}






void EftBlastObj_UpdateParts(s32 objId, EftOTask *task, EftOSet *set, s32 reset) {
    EftBlastObj * __ptr32 __uptr w = task->work;
    s32 g;
    s32 p;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            EftOGroupDef * __ptr32 __uptr gd = set->grp[g].def;
            if (!gd) continue;

            for (p = 0; p < gd->count; p++) {
                s32 idx = set->grp[g].first + p;
                s32 skip = 1;
                s32 i;
                s32 f;

                for (i = 0; i < w->selCount; i++) {
                    if (set->parts[idx].kind != w->sel[i].kind) {
                        continue;
                    }
                    if (set->parts[idx].node == w->sel[i].node) {
                        skip = 0;
                        break;
                    }
                    if (set->parts[idx].node == 5) {
                        skip = 0;
                        break;
                    }
                }
                if (skip) {
                    continue;
                }
                if (reset == 0) {
                    f = EftEmit_GetFlagsFromReq(set, w->state, objId, g, p, w->flags & 0x0002,
                                                w->flags & 8);
                } else {
                    f = EftEmit_GetResetFlags(set, w->state, g, p);
                }
                if (f != 0) {
                    EftEmit_SpawnOwn(set, w->state, &w->nodes, &w->pose.pos, &w->dir, g, p, f, w->scale);
                }
            }
        }
    }
}
# 357 "/src/src/battle/eft_o_b.c"
void EftBlastObj_Init(EftOTask *task, EftBlastObjArg * __ptr32 __uptr arg) {
    EftBlastObj * __ptr32 __uptr w = task->work;
    EftOSrc * __ptr32 __uptr src;
    s32 slot;

    (void)&arg;
    memset(w, 0, sizeof(EftBlastObj));
    w->set = arg->set;
    w->src = src = arg->src;
    w->posArg = arg->pos;
    w->dirArg = arg->dir;
    w->index = arg->index;
    w->count = arg->count;
    w->life = arg->life;
    w->scaleArg = arg->scale;
    w->speed = arg->speed;
    w->sel[0].kind = arg->kind;
    w->sel[0].node = arg->evtIdx;
    w->selCount = 1;
    {
        s32 slots[7] = { 0, 1, 3, 4, 5, -1, -1 };
        s32 bits[6] = { 2, 4, 8, 0x10, 0x20, 0x40 };

        slot = slots[w->sel[0].node];
        w->nodes = *arg->nodes;
        if (slot >= 0) {
            s32 node = EftShot_GetAttrKind(src->objId, bits[slot]);

            w->nodes.n[slot][0].id = node;
            BtlCharApi_GetNodePos(src->objId, node, &w->nodes.n[slot][0].pos);
        }
    }
    w->flags |= 0x0001;
    if (w->life > 0x0p0f) {
        w->flags |= 0x0400;
        w->lifeLeft = w->life * 0xf00000p-19f;
    }
    w->scale = w->scaleArg;
    Vec4_Copy(&w->pose.start, w->posArg);
    Vec4_Copy(&w->pose.pos, &w->pose.start);
    Vec4_Copy(&w->dir, w->dirArg);
    BtlCharApi_GetNodePos(src->objId, 0x11, &w->pose.prev);
    Vec3_Scale(&w->pose.vel, &w->dir, w->speed);
    w->delay = 0x800000p-23f;
    EftEmit_InitState(w->set, w->state);
    if (arg->model != 0) {
        w->flags |= 0x1000;
        w->model.pack = arg->model;
        EftBlastObj_InitModel(task);
    }
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));

    big_shot_register(task);

}


void EftBlastObj_Term(EftOTask *task) {

    big_shot_forget(task);

    EftBlastObj * __ptr32 __uptr w = task->work;

    if (w->flags & 0x1000) {
        EftBlastObj_TermModel(task);
    }
    EftEmit_TermState(w->set, w->state);
    w->flags = 0;
}


void EftBlastObj_Update(EftOTask *task) {

    if(big_shot_step(task))return;

    EftBlastObj * __ptr32 __uptr w = task->work;
    EftOSrc * __ptr32 __uptr src = w->src;

    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    if ((w->flags & 0x2000) && EftShot_TestBits(src->objId, 4)) {
        w->flags |= 0x4000;
    }
    EftEmit_UpdateNodesReq(src, &w->nodes);
    if (w->delay <= 0x0p0f && !(src->def->flags & 2)) {
        if (!(w->flags & 0x0020)) {
            if (!(w->flags & 0x0040)) {
                Vec4_Copy(&w->pose.prev, &w->pose.pos);
                if (w->flags & 0x0200) {
                    Vec4_Copy(&w->pose.pos, &w->target);
                } else {
                    if (0x0p0f < src->def->homing) {
                        EftAim_Home(&w->dir, &w->pose.pos, &w->dir, src->objId, w->speed, src->def->homing);
                        Vec3_Scale(&w->pose.vel, &w->dir, w->speed);
                    }
                    Vec3_Add(&w->pose.pos, &w->pose.pos, &w->pose.vel);
                }
            }
        }
    }
    if (0x0p0f < w->delay) {
        w->delay -= 0x800000p-23f;
    }
    if (w->flags & 0x0400) {
        w->lifeLeft -= 0x800000p-23f;
        if (w->lifeLeft <= 0x0p0f) {
            w->flags |= 0x0002;
        }
    }
    if (EftShot_TestBits(src->objId, 0x400)) {
        w->flags |= 0x0002;
    }
    if (w->flags & 0x1000) {
        EftBlastObj_UpdateModel(task);
    }
    EftBlastObj_UpdateParts(src->objId, task, w->set, 0);
    if (w->flags & 0x0004) {
        BtlTask_SetDead(task);
    } else if (w->flags & 0x0002) {
        w->flags |= 0x0004;
    } else if (!(w->flags & 0x0080)) {
        EftEmit_UpdateTrailWidth(w->set, w->state);
        EftBlastObj_AddHit(task);
    }
}


void EftBlastObj_PostUpdate(EftOTask *task) {

    if(big_shot_post(task))return;

    EftBlastObj * __ptr32 __uptr w = task->work;

    if (BtlScene_IsCharStopped(w->src->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->set, w->state);
    if ((u16)(task->result & 1)) {
        Vec3_Copy(&w->pose.pos, &task->pos);
        if (!(w->flags & 0x0020)) {
            w->flags |= 0x0020;
        }
    }
    if (task->result & 4) {
        w->flags |= 0x0002;
    }
}


void EftBlastObj_Reset(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x0010)) {
        w->flags |= 0x0010;
        EftEmit_KillAll(w->set, w->state);
    }
    BtlTask_SetDead(task);
}


void EftBlastObj_Draw(EftOTask *task) {
}


void EftBlastObjMgr_Init(EftOTask *task) {
    s32 * __ptr32 __uptr mgr = ({ __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l10, 4); });

    gEftBlastObjMgr = mgr;
    *mgr = 0;
    gEftBlastObjList = BtlTask_CreateChildList(task, 60, sizeof(EftBlastObj));
}


void EftBlastObjMgr_Term(void) {
    ({ __auto_type __r2l11 = (gEftBlastObjMgr); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    gEftBlastObjMgr = 0;
}


void EftBlastObjMgr_Update(void) {
}


void EftBlastObjMgr_Reset(void) {
}


void *EftBlastObj_Create(EftBlastObjArg *arg) {
    EftBlastObjArg a = *arg;

    a.model = 0;
    return BtlTaskList_AddTail(gEftBlastObjList, gEftBlastObjClass, &a);
}


void *EftBlastObj_CreateWithModel(EftBlastObjArg *arg, s32 *model) {
    EftBlastObjArg a = *arg;

    a.model = model;
    return BtlTaskList_AddTail(gEftBlastObjList, gEftBlastObjClass, &a);
}


s32 EftBlastObj_Stop(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0002;
    return 1;
}


s32 EftBlastObj_Kill(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0004;
    if (!(w->flags & 0x0010)) {
        w->flags |= 0x0010;
        EftEmit_KillAll(w->set, w->state);
    }
    return 1;
}


s32 EftBlastObj_IsAlive(EftOTask *task) {
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    if (((EftBlastObj * __ptr32 __uptr )task->work)->flags & 0x0001) {
        return 1;
    }
    return 0;
}


s32 EftBlastObj_IsDying(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (w->flags & 0x0004) {
        return 1;
    }
    return 0;
}


s32 EftBlastObj_SetSel(EftOTask *task, s32 n, s32 kind, s32 node) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->sel[n].kind = kind;
    w->sel[n].node = node;
    if (!(n < w->selCount)) {
        w->selCount++;
    }
    return 1;
}


EftOHitPose *EftBlastObj_GetPose(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    return &w->pose;
}



s32 EftBlastObj_SetTarget(EftOTask *task, s32 on, Vec4 *pos) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x0200;
        Vec4_Copy(&w->target, pos);
    } else {
        w->flags &= ~0x0200;
    }
    return 1;
}


s32 EftBlastObj_SetPrevPos(EftOTask *task, Vec4 *pos) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    Vec4_Copy(&w->pose.prev, pos);
    return 1;
}


s32 EftBlastObj_SetDir(EftOTask *task, Vec4 *dir) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    Vec4_Copy(&w->dir, dir);
    return 1;
}


s32 EftBlastObj_SetFrozen(EftOTask *task, s32 on) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x0040;
    } else {
        w->flags &= ~0x0040;
    }
    return 1;
}


s32 EftBlastObj_SetNoHit(EftOTask *task, s32 on) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x0080;
    } else {
        w->flags &= ~0x0080;
    }
    return 1;
}


s32 EftBlastObj_SetHeld(EftOTask *task, s32 on) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x0100;
    } else {
        w->flags &= ~0x0100;
    }
    return 1;
}


s32 EftBlastObj_SetModelAnim(EftOTask *task, s32 on) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x2000;
    } else {
        w->flags &= ~0x2000;
    }
    return 1;
}


s32 EftBlastObj_MarkLast(EftOTask *task) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0800;
    return 1;
}


s32 EftBlastObj_SetDelay(EftOTask *task, f32 frames) {
    EftBlastObj * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftBlastObj_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->delay = frames;
    return 1;
}
