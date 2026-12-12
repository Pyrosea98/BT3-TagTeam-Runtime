# 1 "/src/port/build/gen/src/src/battle/eft_i.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_i.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_i.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/port/build/gen/src/src/battle/eft_i.c" 2
# 1 "include/battle/eft_i.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_i.h" 2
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
# 6 "include/battle/eft_i.h" 2
# 53 "include/battle/eft_i.h"
typedef struct EftEmitDef {
               u8 flags;

               u8 tex;
               u8 unk2;
               u8 unk3;
               u8 unk4;
               u8 unk5;
               u8 unk6;
               u8 unk7;
               u8 kind;
               u8 unk9;
               u8 node;
               u8 dirMode;
               f32 spread;
               f32 offset;
               f32 offset2;
               f32 rate;
               f32 scale0;
               f32 scale1;
               f32 scale2;
               f32 scaleTime;
               f32 scaleSplit;
               f32 scaleStep;
               u8 flags2;

               u8 cond;
               u8 altNode;
               u8 scaleMode;
               u8 unk38[8];
} EftEmitDef;

typedef struct EftEmitGroupDef {
               u8 unk0;
               u8 count;
} EftEmitGroupDef;

typedef struct EftEmitGroup {
               EftEmitGroupDef * __ptr32 __uptr def;
               s32 unk4;
               u8 first;
               u8 resFirst;
               u8 unkA[2];
               u8 texBase;
               u8 unkD[3];
} EftEmitGroup;


typedef struct EftOwnerParam {
               u8 unk0[4];
               s8 unk4;
               u8 unk5;
               s8 node;
               u8 unk7;
               s8 hitShape;
               u8 unk9[5];
               s8 nodes[6];
               u8 unk14[0x1C];
               f32 scale;
               f32 speed;
               u8 unk38[4];
               s32 flags;

               u8 unk40[2];
               s16 markEffect;
               u8 unk44[4];
               s16 lightOnBit;
               s16 lightOffBit;
               u8 unk4C[8];
               f32 markSize;
} EftOwnerParam;


typedef struct EftOwner {
               s32 objId;
               u8 unk4[0x18];
               s32 * __ptr32 __uptr pack;
               s32 unk20;
               EftOwnerParam * __ptr32 __uptr param;
} EftOwner;


typedef struct EftEmitHdr {
               u32 mask;
               s32 unk4;
               f32 width0;
               f32 width1;
               f32 width2;
               f32 widthTime;
               f32 widthSplit;
               f32 widthStep;
               u8 unk20;
               u8 flags;
               u8 unk22[10];
               f32 b0;
               f32 b1;
               f32 b2;
               f32 bTime;
               f32 bSplit;
} EftEmitHdr;

typedef struct EftEmitRes {
               s32 unk0;
               s32 unk4;
} EftEmitRes;

typedef struct EftEmitSet {
                EftEmitHdr * __ptr32 __uptr hdr;
                s32 unk4;
                EftEmitDef * __ptr32 __uptr defs;
    union {
                    EftEmitGroup grp[19];
                    EftEmitRes pair[94];


    };
                s32 unk2FC;
                u8 * __ptr32 __uptr tex33;
                u8 * __ptr32 __uptr tex17;
                u8 unk308[0x14];
                EftOwner * __ptr32 __uptr owner;
} EftEmitSet;




typedef struct EftEmitHandles {
               void * __ptr32 __uptr h[40];
} EftEmitHandles;


typedef struct EftEmitState {
                EftEmitHandles handle[2];
                u8 flags[40];
                f32 scale[40];
                f32 time[40];
                f32 trailWidth;
                u8 unk2AC[8];
                f32 trailTime;
                f32 width2;
                u8 unk2BC[8];
                f32 time2;
                u8 unk2C8[4];
} EftEmitState;

typedef struct EftEmitNode {
               s32 id;
               s32 pad[3];
               Vec4 pos;
} EftEmitNode;


typedef struct EftEmitNodes {
                u32 flags;
                u32 flagsC;
                u32 fixed;
                s32 unkC;
                EftEmitNode n[6][2];
                EftEmitNode c[6];
} EftEmitNodes;


typedef struct EftTask {
               u8 unk0;
               u8 step;
               u8 unk2[2];
               s32 flags;
               u8 unk8[0x30];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTask;


typedef struct EftHitPose {
               Vec4 start;
               Vec4 cur;
               Vec4 prev;
               Vec4 vel;
} __attribute__((aligned(8))) EftHitPose;


typedef struct EftIHitRec {
               u8 unk0[0x10];
               EftHitPose pose;
               s32 flags;
               u8 unk54[0xC];
               struct EftTask * __ptr32 __uptr task;
               EftOwner * __ptr32 __uptr owner;
} EftIHitRec;


typedef struct EftSetWork {
                s32 unk0;
                EftEmitSet set;
} EftSetWork;


typedef struct EftIVec4A {
    f32 x, y, z, w;
} __attribute__((aligned(8))) EftIVec4A;

typedef struct EftSweepMark {
               EftIVec4A pos;
               s32 active;
               f32 timer;
               s32 pad[2];
} EftSweepMark;
# 273 "include/battle/eft_i.h"
typedef struct EftSweepWork {
                Vec4 pos;
                Vec4 dir;
                EftHitPose pose;

                EftOwner * __ptr32 __uptr owner;
                EftEmitState state;
                EftEmitNodes nodes;
                EftEmitSet * __ptr32 __uptr set;
                s32 unk584[3];
                EftSweepMark mark[15];
                f32 radius;
                f32 angle;
                f32 angleStep;
                s32 flags;
                f32 speed;
                f32 unk784;
                f32 scale;
                f32 width;
                f32 unk790;
                f32 time;
                f32 life;
                s32 unk79C;
} EftSweepWork;
# 310 "include/battle/eft_i.h"
typedef struct EftFollowWork {
                s32 flags;
                f32 unk4;
                f32 unk8;
                f32 scale;
                f32 width;
                f32 unk14;
                f32 time;
                f32 life;
                f32 light;
                s32 unk24[3];
                Vec4 dir;
                EftHitPose pose;
                EftOwner * __ptr32 __uptr owner;
                EftEmitState state;
                EftEmitNodes nodes;
                EftEmitSet * __ptr32 __uptr set;
                s32 unk5A4[3];
} EftFollowWork;

void EftEmit_SpawnType9(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                        f32 scale, f32 rate, Vec4 *pos, Vec4 *dir);
void EftEmit_SpawnType10(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *unused, Vec4 *dir);
void EftEmit_SpawnType15(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *pos2, Vec4 *dir);
void EftEmit_SpawnType12(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *dir);
void EftEmit_SpawnOwn(EftEmitSet *set, EftEmitState *state, EftEmitNodes *nodes, Vec4 *pos, Vec4 *dir, s32 type,
                      s32 idx, s32 flags, f32 scale);
void EftEmit_Spawn(EftEmitSet *set, EftEmitState *state, EftEmitNodes *nodes, Vec4 *pos, Vec4 *dir, s32 objId,
                   s32 node, s32 arg7, s32 type, s32 idx, s32 flags, f32 scale);
void EftEmit_MarkCond(s32 objId, s32 extra, EftEmitSet *set, EftEmitState *state);
void EftEmit_MarkKind6(EftEmitSet *set, EftEmitState *state);
void EftEmit_KillAll(EftEmitSet *set, EftEmitState *state);
s32 EftEmit_UpdateAlive(EftEmitSet *set, EftEmitState *state);
void EftEmit_UpdateNodesReq(EftOwner *owner, EftEmitNodes *nodes);
void EftEmit_UpdateNodes(EftOwner *owner, EftEmitNodes *nodes, s32 req);
void EftEmit_SetNode(EftEmitNodes *nodes, s32 slot, s32 node, Vec4 *pos);
void EftEmit_SetNodePos(EftEmitNodes *nodes, s32 slot, Vec4 *pos);
void EftEmit_RefreshFixedNodes(s32 objId, EftEmitNodes *nodes);
void EftEmit_UpdateTrailWidth(EftEmitSet *set, EftEmitState *state);
f32 EftEmit_GetTrailWidth(EftEmitState *state);
s32 EftEmit_HasWidth2(EftEmitSet *set);
void EftEmit_UpdateWidth2(EftEmitSet *set, EftEmitState *state);
f32 EftEmit_GetWidth2(EftEmitState *state);

void EftSweep_AddMark(EftTask *task);
s32 EftSweep_UpdateMarks(EftTask *task);
void EftSweep_InitPath(EftTask *task);
void EftSweep_Move(EftTask *task);
void EftSweep_AddHit(EftTask *task);
void EftSweep_Emit(s32 objId, EftTask *task, EftEmitSet *set, s32 reqOnly);
void EftSweep_Init(EftTask *task, EftOwner *owner);
void EftSweep_Term(EftTask *task);
void EftSweep_Update(EftTask *task);
void EftSweep_PostUpdate(EftTask *task);
void EftSweep_Reset(EftTask *task);
void EftSweep_Draw(EftTask *task);
void EftSweepGroup_Init(EftTask *task, EftOwner *owner);
void EftSweepGroup_Term(EftTask *task);
void EftSweepGroup_Update(EftTask *task);
void EftSweepGroup_Reset(EftTask *task);

void EftFollow_AddHit(EftTask *task);
void EftFollow_UpdateLight(EftTask *task);
void EftFollow_Emit(s32 objId, EftTask *task, EftEmitSet *set, s32 reqOnly);
void EftFollow_Init(EftTask *task, EftOwner *owner);
void EftFollow_Term(EftTask *task);
void EftFollow_Update(EftTask *task);
void EftFollow_PostUpdate(EftTask *task);
# 5 "/src/port/build/gen/src/src/battle/eft_i.c" 2
# 18 "/src/port/build/gen/src/src/battle/eft_i.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_asinf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *base, f32 s);
extern void Vec3_Set(Vec4 *dst, f32 x, f32 y, f32 z);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);

extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlScene_GetCharScale(s32 objId);
extern s32 BtlScene_IsCharStopped(s32 objId);
extern void BtlTask_CreateChildList(EftTask *task, s32 count, s32 workSize);


extern s32 EftShot_TestBits(s32 objId, s32 bit);
extern s32 EftShot_GetAttrKind(s32 objId, u64 bit);

extern s32 EftShot_HasTwoAttrs(s32 objId, u64 bit);



extern void EftShot_GetAttrPair(s32 objId, u64 bit, s32 *a, s32 *b);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_Nop(s32 size);
extern void EftEmit_LoadSet(EftOwner *owner, EftEmitSet *set, s32 a2, s32 *pack, s32 a4, s32 a5);
extern void EftEmit_FreeSet(EftEmitSet *set);
extern void EftEmit_BeginFrame(EftEmitSet *set);
extern s32 EftEmit_GetEndFrames(EftEmitSet *set);
extern void EftEmit_InitState(EftEmitSet *set, EftEmitState *state);
extern void EftEmit_TermState(EftEmitSet *set, EftEmitState *state);
extern s32 EftEmit_GetFlagsFromReq(EftEmitSet *set, EftEmitState *state, s32 objId, s32 type, s32 idx, s32 ending, s32 now);
extern s32 EftEmit_GetResetFlags(EftEmitSet *set, EftEmitState *state, s32 type, s32 idx);
extern void EftEmit_TagTask(void *handle, s32 objId, s32 arg);


extern EftIHitRec *EftHit_GetNew(void);
extern void EftHit_Add(EftIHitRec *rec);
extern void *EftHitArena_AllocSphere(void);
extern void *EftHitArena_AllocBox(void);
extern void EftHit_SetShapeSpheres(EftIHitRec *rec, void *a, void *b);
extern void EftHit_SetShapeBoxes(EftIHitRec *rec, void *a, void *b);
extern void ColSphere_Set(void *sphere, Vec4 *center, f32 radius);
extern void ColCapsule_Set(void *box, Vec4 *from, Vec4 *to, f32 radius);
extern void EftAim_GetDir(Vec4 *dir, Vec4 *from, s32 objId);
extern void EftAim_GetDirKeep(EftOwner *owner, Vec4 *dir, Vec4 *from, s32 objId);
extern EftTask *BtlTask_GetParent(EftTask *task);
extern void BtlTask_SetOwnerTag(EftTask *task, s32 flags);
extern void BtlTask_SetDead(EftTask *task);


typedef struct EftISegment {
    Vec4 a;
    Vec4 b;
} EftISegment;
typedef struct EftIStageHit {
               u8 unk0[0x10];
               Vec4 pos;
               u8 unk20[0x20];
               s32 obj;
} EftIStageHit;
extern void ColSeg_Set(EftISegment *seg, Vec4 *a, Vec4 *b);
extern s32 StgCol_TraceSegment(EftISegment *seg);
extern EftIStageHit *StgCol_GetHit(void);
extern void BtlStage_DestroyObj(s32 objId, s32 obj, Vec4 *dir);
extern void StgBlur_SetCenter(s32 idx, Vec4 *dir, s32 arg);
extern void StgBlur_SetColor0Rgba(s32 idx, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor1Rgba(s32 idx, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor2Rgba(s32 idx, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor3Rgba(s32 idx, s32 r, s32 g, s32 b, s32 a);



typedef union EftIVecU {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftIVecU;


typedef struct EftIMarkArg {
               EftIVecU pos;
               EftIVecU dir;
               s32 effect;
               s32 objId;
               s32 unk28;
} EftIMarkArg;

extern s32 EftImpact_SpawnBlast(EftIMarkArg *arg, f32 size, f32 unk);






extern void EftEmit_SpawnType0(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, Vec4 *, f32, f32, f32, Vec4 *);
extern void EftEmit_SpawnType2(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, Vec4 *, Vec4 *, f32, f32, f32);
extern void EftEmit_SpawnType16(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, Vec4 *, Vec4 *, f32, f32, f32);
extern void EftEmit_SpawnType17(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, s32, Vec4 *, Vec4 *, Vec4 *, f32, f32, f32);
extern void EftEmit_SpawnType18(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, s32, Vec4 *, Vec4 *, f32, f32, f32);
extern void EftEmit_SpawnType14(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, Vec4 *, Vec4 *, f32, f32, f32);
extern void EftEmit_SpawnType5(EftEmitSet *, EftEmitHandles *, s32, s32, s32, s32, Vec4 *, Vec4 *, f32, f32, f32);



typedef struct EftArg9 {
               EftEmitRes res;
               void * __ptr32 __uptr tex;
               Vec4 pos __attribute__((aligned(16)));
               Vec4 dir __attribute__((aligned(16)));
               f32 size;
               f32 rate;
               s32 objId;
} EftArg9;
extern void *EftQuad_Create(EftArg9 *arg);
extern void EftQuad_Stop(void *h);
extern void EftQuad_SetFade(void *h, s32 v);
extern void EftQuad_Kill(void *h);

extern void EftQuad_SetPos(void *h, Vec4 pos);





extern void EftQuad_Warp(void *h, Vec4 pos);





extern void EftQuad_SetDir(void *h, Vec4 dir);




extern void EftQuad_SetSize(void *h, f32 size);
extern void EftQuad_SetTexPair(void *h, void *tex, s32 a, s32 b);
extern void EftQuad_SetDelay(void *h, s32 v);
extern void EftQuad_SetStopDelay(void *h, s32 v);
extern void EftQuad_SetViewOnly(void *h);
extern s32 EftQuad_IsAlive(void *h);
extern void EftQuad_SetOwnOrigin(void *h, s32 v);
extern void EftQuad_SetCut(void *h, s32 v);

typedef struct EftArg10 {
               EftEmitRes res;
               void * __ptr32 __uptr tex;
               Vec4 pos __attribute__((aligned(16)));
               Vec4 dir __attribute__((aligned(16)));
               f32 size;
               f32 rate;
               s32 unk38;
               s32 unk3C;
               s32 objId;
} EftArg10;
extern void *EftPart10_Create(EftArg10 *arg);
extern void EftPart10_Stop(void *h);
extern void EftPart10_SetFade(void *h, s32 v);
extern void EftPart10_Kill(void *h);

extern void EftPart10_SetPos(void *h, Vec4 pos);





extern void EftPart10_Warp(void *h, Vec4 pos);





extern void EftPart10_SetDir(void *h, Vec4 dir);




extern void EftPart10_SetSize(void *h, f32 size);
extern void EftPart10_SetDelay(void *h, s32 v);
extern void EftPart10_SetHold(void *h, s32 v);
extern void EftPart10_SetNoDepth(void *h);
extern void EftPart10_SetKind(void *h, s32 v);
extern s32 EftPart10_IsAlive(void *h);

typedef struct EftArg15 {
               EftEmitRes res;
               void * __ptr32 __uptr tex;
               Vec4 pos __attribute__((aligned(16)));
               Vec4 pos2 __attribute__((aligned(16)));
               f32 size;
               f32 rate;
               s32 unk38;
               s32 unk3C;
               s32 objId;
} EftArg15;
extern void *EftLink_Create(EftArg15 *arg);
extern void EftLink_Stop(void *h);
extern void EftLink_Kill(void *h);
extern void EftLink_SetFade(void *h, s32 v);

extern void EftLink_SetPos(void *h, Vec4 pos);





extern void EftLink_SetPos2(void *h, Vec4 pos2);





extern void EftLink_Warp(void *h, Vec4 pos);





extern void EftLink_SetDir(void *h, Vec4 dir);




extern void EftLink_SetSize(void *h, f32 size);
extern void EftLink_SetDelay(void *h, s32 v);
extern void EftLink_SetStopDelay(void *h, s32 v);
extern void EftLink_SetType(void *h, s32 v);
extern s32 EftLink_IsAlive(void *h);

typedef struct EftArg12 {
               EftEmitRes res;
               void * __ptr32 __uptr tex;
               Vec4 dir __attribute__((aligned(16)));
               Vec4 pos __attribute__((aligned(16)));
               f32 size;
               f32 rate;
               s32 unk38;
               s32 objId;
               u8 unk40[1];
} EftArg12;
extern void *EftZap_Create(EftArg12 *arg);
extern void EftZap_Kill(void *h);
extern void EftZap_Stop(void *h);

extern void EftZap_SetPos(void *h, Vec4 pos);





extern void EftZap_WarpPos(void *h, Vec4 pos);





extern void EftZap_SetDir(void *h, Vec4 dir);




extern void EftZap_SetSize(void *h, f32 size);
extern void EftZap_SetDelay(void *h, s32 v);
extern void EftZap_SetFadeDelay(void *h, s32 v);
extern void EftZap_SetFadeTime(void *h, s32 v);
extern void EftZap_SetFlag20000(void *h);
extern s32 EftZap_IsAlive(void *h);


extern void EftRay_Kill(void *h);
extern void EftRays_Kill(void *h);
extern void EftBill_Kill(void *h);
extern void EftRibbon_Kill(void *h);
extern void EftChain_Kill(void *h);
extern void EftAnimPart_Kill(void *h);
extern void EftPtcl_Kill(void *h);
extern s32 EftRay_IsAlive(void *h);
extern s32 EftRays_IsAlive(void *h);
extern s32 EftBill_IsAlive(void *h);
extern s32 EftRibbon_IsAlive(void *h);
extern s32 EftChain_IsAlive(void *h);
extern s32 EftAnimPart_IsAlive(void *h);
extern s32 EftPtcl_IsAlive(void *h);

extern s32 gEftEmitNodeSlot[8];
# 331 "/src/port/build/gen/src/src/battle/eft_i.c"
void EftEmit_SpawnType9(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                        f32 scale, f32 rate, Vec4 *pos, Vec4 *dir) {
    Vec4 p;
    EftEmitGroup * __ptr32 __uptr grp = &set->grp[9];
    s32 n = grp->first + idx;
    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

    Vec3_ScaleAdd(&p, dir, pos, def->offset * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            void * __ptr32 __uptr tex = set->tex17 + (grp->texBase + def->tex) * 0x88;
            s32 res0 = ((set)->pair[(grp->resFirst + idx) + 54]).unk0;
            s32 res1 = ((set)->pair[(grp->resFirst + idx) + 54]).unk4;
            EftArg9 arg = { { res0, res1 }, tex, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, size, rate, objId };

            Vec4_Copy(&arg.dir, dir);
            if (def->flags & 0x40) {
                Vec4_Copy(&arg.pos, pos);
            } else {
                Vec4_Copy(&arg.pos, &p);
            }
            (handles->h[n]) = EftQuad_Create(&arg);
            EftQuad_SetDelay((handles->h[n]), def->unk5);
            EftQuad_SetStopDelay((handles->h[n]), def->unk6);
            EftQuad_SetFade((handles->h[n]), def->unk7);
            EftQuad_SetTexPair((handles->h[n]), tex, def->unk2, def->unk2);
            if (def->flags & 0x20) {
                EftQuad_SetViewOnly((handles->h[n]));
            }
            if (def->flags2 & 8) {
                EftQuad_SetOwnOrigin((handles->h[n]), 1);
            }
            EftQuad_SetCut((handles->h[n]), arg3);
            EftEmit_TagTask((handles->h[n]), objId, arg3);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftQuad_Warp((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            } else {
                EftQuad_SetPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            }
        }
        if (flags & 0x040) {
            EftQuad_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftQuad_SetDir((handles->h[n]), *(Vec4 * __ptr32 __uptr )(dir));
        }
        if (flags & 0x008) {
            EftQuad_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftQuad_SetStopDelay((handles->h[n]), 0);
            }
            EftQuad_Stop((handles->h[n]));
        }
    }
}


void EftEmit_SpawnType10(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *unused, Vec4 *dir) {
    Vec4 p;
    EftEmitGroup * __ptr32 __uptr grp = &set->grp[10];
    s32 n = grp->first + idx;
    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

    Vec3_ScaleAdd(&p, dir, pos, def->offset * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            void * __ptr32 __uptr tex = set->tex33 + (grp->texBase + def->tex) * 0x108;
            s32 res0 = ((set)->pair[(grp->resFirst + idx) + 54]).unk0;
            s32 res1 = ((set)->pair[(grp->resFirst + idx) + 54]).unk4;
            EftArg10 arg = { { res0, res1 }, tex, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, size, rate, def->unk2, def->unk2, objId };

            Vec4_Copy(&arg.dir, dir);
            if (def->flags & 0x40) {
                Vec4_Copy(&arg.pos, pos);
            } else {
                Vec4_Copy(&arg.pos, &p);
            }
            (handles->h[n]) = EftPart10_Create(&arg);
            EftPart10_SetDelay((handles->h[n]), def->unk5);
            EftPart10_SetHold((handles->h[n]), def->unk6);
            EftPart10_SetFade((handles->h[n]), def->unk7);
            if (def->flags & 0x20) {
                EftPart10_SetNoDepth((handles->h[n]));
            }
            EftPart10_SetKind((handles->h[n]), arg3);
            EftEmit_TagTask((handles->h[n]), objId, arg3);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftPart10_Warp((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            } else {
                EftPart10_SetPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            }
        }
        if (flags & 0x040) {
            EftPart10_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftPart10_SetDir((handles->h[n]), *(Vec4 * __ptr32 __uptr )(dir));
        }
        if (flags & 0x008) {
            EftPart10_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftPart10_SetHold((handles->h[n]), 0);
            }
            EftPart10_Stop((handles->h[n]));
        }
    }
}



void EftEmit_SpawnType15(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *pos2, Vec4 *dir) {
    Vec4 p;
    Vec4 p2;
    EftEmitGroup * __ptr32 __uptr grp = &set->grp[15];
    s32 n = grp->first + idx;
    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

    Vec3_ScaleAdd(&p, dir, pos, def->offset * scale);
    p.w = 0x800000p-23f;
    Vec3_ScaleAdd(&p2, dir, pos2, def->offset2 * scale);
    p2.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            void * __ptr32 __uptr tex = set->tex33 + (grp->texBase + def->tex) * 0x108;
            s32 res0 = ((set)->pair[(grp->resFirst + idx) + 54]).unk0;
            s32 res1 = ((set)->pair[(grp->resFirst + idx) + 54]).unk4;
            EftArg15 arg = { { res0, res1 }, tex, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, size, rate, def->unk2, 0, objId };

            if (def->flags & 0x40) {
                Vec4_Copy(&arg.pos, pos);
                Vec4_Copy(&arg.pos2, pos2);
            } else {
                Vec4_Copy(&arg.pos, &p);
                Vec4_Copy(&arg.pos2, &p2);
            }
            (handles->h[n]) = EftLink_Create(&arg);
            EftLink_SetDelay((handles->h[n]), def->unk5);
            EftLink_SetStopDelay((handles->h[n]), def->unk6);
            EftLink_SetFade((handles->h[n]), def->unk7);
            EftLink_SetType((handles->h[n]), arg3);
            EftEmit_TagTask((handles->h[n]), objId, arg3);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftLink_Warp((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            } else {
                EftLink_SetPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
                EftLink_SetPos2((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p2));
            }
        } else if (flags & 0x200) {
            EftLink_SetPos2((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p2));
        }
        if (flags & 0x040) {
            EftLink_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftLink_SetDir((handles->h[n]), *(Vec4 * __ptr32 __uptr )(dir));
        }
        if (flags & 0x008) {
            EftLink_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftLink_SetStopDelay((handles->h[n]), 0);
            }
            EftLink_Stop((handles->h[n]));
        }
    }
}


void EftEmit_SpawnType12(EftEmitSet *set, EftEmitHandles *handles, s32 flags, s32 arg3, s32 objId, s32 idx, f32 size,
                         f32 scale, f32 rate, Vec4 *pos, Vec4 *dir) {
    Vec4 p;
    EftEmitGroup * __ptr32 __uptr grp = &set->grp[12];
    s32 n = grp->first + idx;
    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

    Vec3_ScaleAdd(&p, dir, pos, def->offset * scale);
    p.w = 0x800000p-23f;
    if (flags & 0x001) {
        if ((handles->h[n]) == 0) {
            void * __ptr32 __uptr tex = set->tex33 + (grp->texBase + def->tex) * 0x108;
            s32 res0 = ((set)->pair[(grp->resFirst + idx) + 54]).unk0;
            s32 res1 = ((set)->pair[(grp->resFirst + idx) + 54]).unk4;
            EftArg12 arg = { { res0, res1 }, tex, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, size, rate, def->unk2, objId, { arg3 } };

            if (def->flags & 0x40) {
                Vec4_Copy(&arg.pos, pos);
            } else {
                Vec4_Copy(&arg.pos, &p);
            }
            Vec4_Copy(&arg.dir, dir);
            (handles->h[n]) = EftZap_Create(&arg);
            EftZap_SetDelay((handles->h[n]), def->unk5);
            EftZap_SetFadeDelay((handles->h[n]), def->unk6);
            EftZap_SetFadeTime((handles->h[n]), def->unk7);
            if (def->flags & 0x20) {
                EftZap_SetFlag20000((handles->h[n]));
            }
            EftEmit_TagTask((handles->h[n]), objId, arg3);
        }
    }
    if ((handles->h[n]) != 0) {
        if (flags & 0x010) {
            if (flags & 0x020) {
                EftZap_WarpPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            } else {
                EftZap_SetPos((handles->h[n]), *(Vec4 * __ptr32 __uptr )(&p));
            }
        }
        if (flags & 0x040) {
            EftZap_SetSize((handles->h[n]), size);
        }
        if (flags & 0x080) {
            EftZap_SetDir((handles->h[n]), *(Vec4 * __ptr32 __uptr )(dir));
        }
        if (flags & 0x008) {
            EftZap_Kill((handles->h[n]));
            (handles->h[n]) = 0;
        } else if (flags & 0x002) {
            if (flags & 0x004) {
                EftZap_SetFadeDelay((handles->h[n]), 0);
            }
            EftZap_Stop((handles->h[n]));
        }
    }
}


void EftEmit_SpawnOwn(EftEmitSet *set, EftEmitState *state, EftEmitNodes *nodes, Vec4 *pos, Vec4 *dir, s32 type,
                      s32 idx, s32 flags, f32 scale) {
    EftEmit_Spawn(set, state, nodes, pos, dir, set->owner->objId, set->owner->param->node, 1, type, idx, flags,
                  scale);
}
# 598 "/src/port/build/gen/src/src/battle/eft_i.c"
void EftEmit_Spawn(EftEmitSet *set, EftEmitState *state, EftEmitNodes *nodes, Vec4 *pos, Vec4 *dir, s32 objId,
                   s32 node, s32 arg7, s32 type, s32 idx, s32 flags, f32 scale) {
    Vec4 p;
    Vec4 off;
    Vec4 d;
    Vec4 up;
    Mtx44 m;
    s32 half;
    s32 count = 1;
    s32 slot;
    s32 sel;
    s32 n = set->grp[type].first + idx;
    EftEmitDef * __ptr32 __uptr def = &set->defs[n];
    f32 rate;
    f32 size;

    if (def->flags2 & 1) {
        if (def->flags2 & 0x10) {
            if (!(BtlCharApi_ObjGetParamFlags0(BtlCharApi_GetOpponentObjId(objId)) & 0x80)) {
                return;
            }
        } else {
            if (BtlCharApi_ObjGetParamFlags0(BtlCharApi_GetOpponentObjId(objId)) & 0x80) {
                return;
            }
        }
    }
    sel = def->node;
    if (state->flags[n] & 0x20) {
        sel = def->altNode;
    }
    slot = gEftEmitNodeSlot[sel];
    if (flags & 0x001) {
        if (!(state->flags[n] & 0x02)) {
            if (def->kind == 2 || def->kind == 6) {
                if (def->unk9 != 0) {
                    return;
                }
                if (def->rate <= 0x0p0f) {
                    return;
                }
                state->flags[n] |= 0x01;
            }
            if (def->unk9 == 0) {
                rate = def->rate;
                if (rate <= 0x0p0f) {
                    return;
                }
                goto have_rate;
            }
        }
    }
    rate = def->rate;
have_rate:
    if (flags & 0x002) {
        if (def->kind == 2) {
            flags &= ~0x002;
        }
    }
    switch (def->scaleMode) {
    case 0:
        size = ((state)->scale[n]) * scale;
        break;
    case 1:
        size = ((state)->scale[n]) * BtlScene_GetCharScale(objId);
        break;
    case 2:
        size = ((state)->scale[n]) * BtlScene_GetCharScale(BtlCharApi_GetOpponentObjId(objId));
        break;
    default:
        size = ((state)->scale[n]) * scale;
        break;
    }
    switch (def->dirMode) {
    case 0:
        Vec4_Copy(&d, dir);
        break;
    case 1:
        Vec4_Copy(&d, dir);
        Vec3_Scale(&d, &d, (-0x800000p-23f));
        break;
    case 2:
        Vec4_Set(&up, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
        if (dir->y == (-0x800000p-23f)) {
            Vec4_Set(&up, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
        }
        Vec3_Cross(&d, dir, &up);
        Vec3_Cross(&d, dir, &d);
        break;
    case 3:
        Vec4_Set(&up, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
        if (dir->y == (-0x800000p-23f)) {
            Vec4_Set(&up, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
        }
        Vec3_Cross(&d, dir, &up);
        Vec3_Cross(&d, dir, &d);
        Vec3_Scale(&d, &d, (-0x800000p-23f));
        break;
    case 4:
        Vec4_Set(&d, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        break;
    case 5:
        Vec4_Set(&d, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
        break;
    }
    if (nodes->flags & (1 << (slot * 2 + 1))) {
        count = 2;
    }
    for (half = 0; half < count; half++) {
        EftEmitHandles * __ptr32 __uptr handles = &state->handle[half];

        if (slot >= 0) {
            if (def->flags & 8) {
                Vec4_Copy(&p, &nodes->c[slot].pos);
            } else {
                Vec4_Copy(&p, &nodes->n[slot][half].pos);
            }
        } else if (sel == 6) {
            ({ __auto_type __r2l1 = (&p); __auto_type __r2l2 = (BtlCharApi_GetOpponentObjId(objId)); BtlCharApi_GetNodePos(__r2l2, 3, __r2l1); });
        } else {
            Vec4_Copy(&p, pos);
        }
        if (flags & 0x001) {
            f32 spread;

            Vec4_Set(&off, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            spread = def->spread;
            if (0x0p0f < spread) {
                f32 angle = Port_Rand() / 0xffffffp7f * 0xc90fdap-21f;
                f32 pitch;
                f32 yaw;

                if (0xc90fdap-22f <= angle) {
                    angle -= 0xc90fdap-21f;
                }
                ({ __auto_type __r2l3 = (0x0p0f); __auto_type __r2l4 = (spread * (Port_Rand() / 0xffffffp7f)); __auto_type __r2l5 = (0x0p0f); __auto_type __r2l6 = (&off); Vec3_Set(__r2l6, __r2l5, __r2l4, __r2l3); });
                Mtx_StoreIdentity(&m);
                Mtx_RotateZ(&m, &m, angle);
                Mtx_MulVec4(&off, &m, &off);
                pitch = Port_asinf(-dir->y);
                yaw = Port_atan2f(dir->x, dir->z);
                Mtx_StoreIdentity(&m);
                Mtx_RotateX(&m, &m, pitch);
                Mtx_RotateY(&m, &m, yaw);
                Mtx_MulVec4(&off, &m, &off);
                Vec3_Add(&p, &p, &off);
            }
        }
        switch (type) {
        case 0:
            EftEmit_SpawnType0(set, handles, flags, arg7, objId, idx, &p, size, scale, rate, &d);
            break;
        case 2:
            EftEmit_SpawnType2(set, handles, flags, arg7, objId, idx, &p, &d, size, scale, rate);
            break;
        case 16:
            EftEmit_SpawnType16(set, handles, flags, arg7, objId, idx, &p, &d, size, scale, rate);
            break;
        case 17:
            EftEmit_SpawnType17(set, handles, flags, arg7, objId, node, idx, &p, pos, &d, size, scale, rate);
            break;
        case 18:
            EftEmit_SpawnType18(set, handles, flags, arg7, objId, node, idx, &p, &d, size, scale, rate);
            break;
        case 14:
            EftEmit_SpawnType14(set, handles, flags, arg7, objId, idx, &p, &d, size, scale, rate);
            break;
        case 5:
            EftEmit_SpawnType5(set, handles, flags, arg7, objId, idx, &p, &d, size, scale, rate);
            break;
        case 9:
            EftEmit_SpawnType9(set, handles, flags, arg7, objId, idx, size, scale, rate, &p, &d);
            break;
        case 10:
            EftEmit_SpawnType10(set, handles, flags, arg7, objId, idx, size, scale, rate, &p, pos, &d);
            break;
        case 15:
            EftEmit_SpawnType15(set, handles, flags, arg7, objId, idx, size, scale, rate, &p, pos, &d);
            break;
        case 12:
            EftEmit_SpawnType12(set, handles, flags, arg7, objId, idx, size, scale, rate, &p, &d);
            break;
        }
    }
    if (flags & 0x001) {
        state->flags[n] = (state->flags[n] | 0x02) & ~0x04;
    }
    if (flags & 0x002) {
        state->flags[n] |= 0x04;
    }
    if (state->flags[n] & 0x02) {
        def = &set->defs[n];
        if (flags & 0x040) {
            if (0x0p0f < def->scaleTime) {
                f32 total = def->scaleTime * 0xf00000p-19f;
                f32 first;
                f32 t;
                f32 dd;
                f32 r;

                first = total * def->scaleSplit;
                t = state->time[n] + 0x800000p-23f;
                state->time[n] = t;
                if (t < first) {
                    r = t / first;
                    dd = def->scale1 - def->scale0;
                    state->scale[n] = def->scale0 + dd * r;
                    if (state->scale[n] < 0x0p0f) {
                        state->scale[n] = 0x0p0f;
                    }
                } else if (t < total) {
                    r = (t - first) / (total - first);
                    dd = def->scale2 - def->scale1;
                    state->scale[n] = def->scale1 + dd * r;
                    if (state->scale[n] < 0x0p0f) {
                        state->scale[n] = 0x0p0f;
                    }
                } else {
                    state->scale[n] = def->scale2;
                }
            } else {
                state->scale[n] += def->scaleStep;
                if (def->scale2 != 0x0p0f) {
                    if (0x0p0f < def->scaleStep) {
                        if (def->scale2 < state->scale[n]) {
                            state->scale[n] = def->scale2;
                        }
                    } else if (def->scaleStep < 0x0p0f) {
                        if (state->scale[n] < def->scale2) {
                            state->scale[n] = def->scale2;
                        }
                        if (state->scale[n] < 0x0p0f) {
                            state->scale[n] = 0x0p0f;
                        }
                    }
                }
            }
        }
    }
}

                                                           ;


void EftEmit_MarkCond(s32 objId, s32 extra, EftEmitSet *set, EftEmitState *state) {
    u32 mask;
    s32 half;
    s32 type;
    s32 i;
    EftEmitHdr * __ptr32 __uptr hdr;

    mask = EftShot_TestBits(objId, 2) != 0;
    if (EftShot_TestBits(objId, 4)) {
        mask |= 2;
    }
    if (EftShot_TestBits(objId, 0x10)) {
        mask |= 4;
    }
    if (EftShot_TestBits(objId, 0x20)) {
        mask |= 8;
    }
    if (EftShot_TestBits(objId, 0x40)) {
        mask |= 0x10;
    }
    if (extra) {
        mask |= 0x20;
    }
    hdr = set->hdr;
    for (half = 0; half < 2; half++) {
        for (type = 0; type < 19; type++) {
            if (hdr->mask & (1 << type)) {
                EftEmitGroup * __ptr32 __uptr grp = &set->grp[type];
                EftEmitGroupDef * __ptr32 __uptr gd = grp->def;


                if (gd == 0) { continue; }


                for (i = 0; i < gd->count; i++) {
                    s32 n = grp->first + i;
                    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

                    if ((def->flags2 & 4) && (mask & (1 << def->cond))) {
                        state->flags[n] |= 0x20;
                    }
                }
            }
        }
    }
}


void EftEmit_MarkKind6(EftEmitSet *set, EftEmitState *state) {
    s32 type;
    s32 i;
    EftEmitHdr * __ptr32 __uptr hdr = set->hdr;

    for (type = 0; type < 19; type++) {
        if (hdr->mask & (1 << type)) {
            EftEmitGroup * __ptr32 __uptr grp = &set->grp[type];
            EftEmitGroupDef * __ptr32 __uptr gd = grp->def;


                if (gd == 0) { continue; }


            for (i = 0; i < gd->count; i++) {
                s32 n = grp->first + i;
                EftEmitDef * __ptr32 __uptr def = &set->defs[n];

                if (!(state->flags[n] & 0x02)) {
                    s32 stopped = state->flags[n] & 0x04;

                    if (!stopped && def->kind == 6) {
                        state->flags[n] |= 0x40;
                    }
                }
            }
        }
    }
}


void EftEmit_KillAll(EftEmitSet *set, EftEmitState *state) {
    s32 half;
    s32 type;
    s32 i;
    EftEmitHdr * __ptr32 __uptr hdr = set->hdr;

    for (half = 0; half < 2; half++) {
        EftEmitHandles * __ptr32 __uptr handles = &state->handle[half];

        for (type = 0; type < 19; type++) {
            if (hdr->mask & (1 << type)) {
                EftEmitGroup * __ptr32 __uptr grp = &set->grp[type];
                EftEmitGroupDef * __ptr32 __uptr gd = grp->def;


                if (gd == 0) { continue; }


                for (i = 0; i < gd->count; i++) {
                    s32 n = grp->first + i;

                    switch (type) {
                    case 0:
                        if (handles->h[n] != 0) {
                            EftRay_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 2:
                        if (handles->h[n] != 0) {
                            EftRays_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 16:
                        if (handles->h[n] != 0) {
                            EftBill_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 17:
                        if (handles->h[n] != 0) {
                            EftRibbon_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 18:
                        if (handles->h[n] != 0) {
                            EftChain_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 14:
                        if (handles->h[n] != 0) {
                            EftAnimPart_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 5:
                        if (handles->h[n] != 0) {
                            EftPtcl_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 9:
                        if (handles->h[n] != 0) {
                            EftQuad_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 10:
                        if (handles->h[n] != 0) {
                            EftPart10_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 15:
                        if (handles->h[n] != 0) {
                            EftLink_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    case 12:
                        if (handles->h[n] != 0) {
                            EftZap_Kill(handles->h[n]);
                            handles->h[n] = 0;
                        }
                        break;
                    }
                }
            }
        }
    }
}



s32 EftEmit_UpdateAlive(EftEmitSet *set, EftEmitState *state) {
    s32 result = 0;
    EftEmitHdr * __ptr32 __uptr hdr = set->hdr;
    s32 half;
    s32 type;
    s32 i;

    for (half = 0; half < 2; half++) {
        EftEmitHandles * __ptr32 __uptr handles = &state->handle[half];

        for (type = 0; type < 19; type++) {
            if (hdr->mask & (1 << type)) {
                EftEmitGroup * __ptr32 __uptr grp = &set->grp[type];
                EftEmitGroupDef * __ptr32 __uptr gd = grp->def;


                if (gd == 0) { continue; }


                for (i = 0; i < gd->count; i++) {
                    s32 n = grp->first + i;
                    EftEmitDef * __ptr32 __uptr def = &set->defs[n];

                    switch (type) {
                    case 0:
                        if (EftRay_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 2:
                        if (EftRays_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 16:
                        if (EftBill_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 17:
                        if (EftRibbon_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 18:
                        if (EftChain_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 14:
                        if (EftAnimPart_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 5:
                        if (EftPtcl_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 9:
                        if (EftQuad_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 10:
                        if (EftPart10_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 15:
                        if (EftLink_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    case 12:
                        if (EftZap_IsAlive(handles->h[n])) {
                            if (def->kind != 2) {
                                result |= 1 << type;
                            }
                        } else {
                            handles->h[n] = 0;
                        }
                        break;
                    }
                }
            }
        }
    }
    return result;
}


void EftEmit_UpdateNodesReq(EftOwner *owner, EftEmitNodes *nodes) {
    s32 objId = owner->objId;
    s32 req;

    req = EftShot_TestBits(objId, 2) ? 2 : 0;
    if (EftShot_TestBits(objId, 4)) {
        req |= 4;
    }
    if (EftShot_TestBits(objId, 8)) {
        req |= 8;
    }
    if (EftShot_TestBits(objId, 0x10)) {
        req |= 0x10;
    }
    if (EftShot_TestBits(objId, 0x20)) {
        req |= 0x20;
    }
    if (EftShot_TestBits(objId, 0x40)) {
        req |= 0x40;
    }
    if (EftShot_TestBits(objId, 0x400)) {
        req |= 0x400;
    }
    EftEmit_UpdateNodes(owner, nodes, req);
}



void EftEmit_UpdateNodes(EftOwner *owner, EftEmitNodes *nodes, s32 req) {
    s32 bits[6] = { 2, 4, 8, 0x10, 0x20, 0x40 };
    s32 objId = owner->objId;
    s32 i;

    if (req & 0x400) {
        nodes->flags |= 0x1000;
    }
    if (nodes->flags & 0x1000) {
        return;
    }
    if (owner->param->flags & 4) {
        for (i = 0; i < 6; i++) {
            if (!(nodes->flags & (1 << (i * 2)))) {
                if (req & bits[i]) {
                    nodes->flags |= 1 << (i * 2);
                    nodes->n[i][0].id = owner->param->nodes[i];
                }
            }
            if (nodes->flags & (1 << (i * 2))) {
                BtlCharApi_GetNodePos(objId, nodes->n[i][0].id, &nodes->n[i][0].pos);
            } else if (nodes->flags & 1) {
                BtlCharApi_GetNodePos(objId, nodes->n[0][0].id, &nodes->n[i][0].pos);
            }
            if (nodes->flags & (1 << (i * 2 + 1))) {
                BtlCharApi_GetNodePos(objId, nodes->n[i][1].id, &nodes->n[i][1].pos);
            } else if (nodes->flags & 1) {
                BtlCharApi_GetNodePos(objId, nodes->n[0][0].id, &nodes->n[i][1].pos);
            }
        }
    } else {
        for (i = 0; i < 6; i++) {
            if (!(nodes->flags & (1 << (i * 2)))) {
                if (req & bits[i]) {
                    nodes->flags |= 1 << (i * 2);
                    if (EftShot_HasTwoAttrs(objId, bits[i])) {
                        nodes->flags |= 1 << (i * 2 + 1);
                        EftShot_GetAttrPair(objId, bits[i], &nodes->n[i][0].id, &nodes->n[i][1].id);
                    } else {
                        nodes->n[i][0].id = EftShot_GetAttrKind(objId, bits[i]);
                    }
                }
            }
            if (nodes->flags & (1 << (i * 2))) {
                BtlCharApi_GetNodePos(objId, nodes->n[i][0].id, &nodes->n[i][0].pos);
            } else if (nodes->flags & 1) {
                BtlCharApi_GetNodePos(objId, nodes->n[0][0].id, &nodes->n[i][0].pos);
            }
            if (nodes->flags & (1 << (i * 2 + 1))) {
                BtlCharApi_GetNodePos(objId, nodes->n[i][1].id, &nodes->n[i][1].pos);
            } else if (nodes->flags & 1) {
                BtlCharApi_GetNodePos(objId, nodes->n[0][0].id, &nodes->n[i][1].pos);
            }
            if (owner->param->flags & 8) {
                if (!(nodes->flagsC & (1 << i))) {
                    if (req & bits[i]) {
                        nodes->flagsC |= 1 << i;
                        nodes->flags |= 1 << (i * 2);
                        nodes->c[i].id = owner->param->nodes[i];
                    }
                }
                if (nodes->flagsC & (1 << i)) {
                    BtlCharApi_GetNodePos(objId, nodes->c[i].id, &nodes->c[i].pos);
                } else if (nodes->flagsC & 1) {
                    BtlCharApi_GetNodePos(objId, nodes->c[0].id, &nodes->c[i].pos);
                }
            }
        }
    }
}


void EftEmit_SetNode(EftEmitNodes *nodes, s32 slot, s32 node, Vec4 *pos) {
    nodes->flags |= 1 << (slot * 2);
    if (node >= 0) {
        nodes->fixed |= 1 << (slot * 2);
        nodes->n[slot][0].id = node;
    } else {
        Vec4_Copy(&nodes->n[slot][0].pos, pos);
    }
}


void EftEmit_SetNodePos(EftEmitNodes *nodes, s32 slot, Vec4 *pos) {
    Vec4_Copy(&nodes->n[slot][0].pos, pos);
}


void EftEmit_RefreshFixedNodes(s32 objId, EftEmitNodes *nodes) {
    s32 i;

    for (i = 0; i < 6; i++) {
        s32 bit = 1 << (i * 2);

        if ((nodes->flags & bit) && (nodes->fixed & bit)) {
            BtlCharApi_GetNodePos(objId, nodes->n[i][0].id, &nodes->n[i][0].pos);
        }
    }
}


void EftEmit_UpdateTrailWidth(EftEmitSet *set, EftEmitState *state) {
    EftEmitHdr * __ptr32 __uptr hdr = set->hdr;

    if (0x0p0f < hdr->widthTime) {
        f32 total = hdr->widthTime * 0xf00000p-19f;
        f32 first;
        f32 t;
        f32 d;
        f32 r;

        first = total * hdr->widthSplit;
        t = state->trailTime + 0x800000p-23f;
        state->trailTime = t;
        if (t < first) {
            r = t / first;
            d = hdr->width1 - hdr->width0;
            state->trailWidth = hdr->width0 + d * r;
            if (state->trailWidth < 0x0p0f) {
                state->trailWidth = 0x0p0f;
            }
        } else if (t < total) {
            r = (t - first) / (total - first);
            d = hdr->width2 - hdr->width1;
            state->trailWidth = hdr->width1 + d * r;
            if (state->trailWidth < 0x0p0f) {
                state->trailWidth = 0x0p0f;
            }
        } else {
            state->trailWidth = hdr->width2;
        }
    } else {
        state->trailWidth += hdr->widthStep;
        if (0x0p0f < hdr->width2 && hdr->width2 < state->trailWidth) {
            state->trailWidth = hdr->width2;
        }
    }
}


f32 EftEmit_GetTrailWidth(EftEmitState *state) {
    return state->trailWidth;
}


s32 EftEmit_HasWidth2(EftEmitSet *set) {
    if (set->hdr->flags & 4) {
        return 1;
    }
    return 0;
}


void EftEmit_UpdateWidth2(EftEmitSet *set, EftEmitState *state) {
    EftEmitHdr * __ptr32 __uptr hdr = set->hdr;

    if (0x0p0f < hdr->bTime) {
        f32 total = hdr->bTime * 0xf00000p-19f;
        f32 first;
        f32 t;
        f32 d;
        f32 r;

        t = state->time2 + 0x800000p-23f;
        first = total * hdr->bSplit;
        state->time2 = t;
        if (t < first) {
            r = t / first;
            d = hdr->b1 - hdr->b0;
            state->width2 = hdr->b0 + d * r;
            if (state->width2 < 0x0p0f) {
                state->width2 = 0x0p0f;
            }
        } else if (t < total) {
            r = (t - first) / (total - first);
            d = hdr->b2 - hdr->b1;
            state->width2 = hdr->b1 + d * r;
            if (state->width2 < 0x0p0f) {
                state->width2 = 0x0p0f;
            }
        } else {
            state->width2 = hdr->b2;
        }
    }
}


f32 EftEmit_GetWidth2(EftEmitState *state) {
    return state->width2;
}





void EftSweep_AddMark(EftTask *task) {
    Vec4 dir;
    Vec4 v;
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftIStageHit * __ptr32 __uptr hit = StgCol_GetHit();
    s32 i;

    for (i = 0; i < 15; i++) {
        s32 active = w->mark[i].active;

        if (active == 0) {
            f32 width;

            w->mark[i].timer = 0xa00000p-20f;
            active = 1;
            w->mark[i].active = active;
            Vec4_Copy((Vec4 * __ptr32 __uptr )&w->mark[i].pos, &hit->pos);
            width = w->width * EftEmit_GetTrailWidth(&w->state) * 0x800000p-24f;
            Vec3_Sub(&v, &w->pos, (Vec4 * __ptr32 __uptr )&w->mark[i].pos);
            Vec3_Normalize(&v, &v);
            Vec3_Scale(&v, &v, width);
            Vec3_Add((Vec4 * __ptr32 __uptr )&w->mark[i].pos, (Vec4 * __ptr32 __uptr )&w->mark[i].pos, &v);
            w->mark[i].pos.w = 0x800000p-23f;
            Vec4_Copy(&w->pose.cur, (Vec4 * __ptr32 __uptr )&w->mark[i].pos);
            if (hit->obj >= 0) {
                Vec3_Sub(&dir, &w->pose.cur, &w->pos);
                Vec3_Normalize(&dir, &dir);
                dir.w = 0x800000p-23f;
                BtlStage_DestroyObj(-1, hit->obj, &dir);
            }
            return;
        }
    }
}




s32 EftSweep_UpdateMarks(EftTask *task) {
    EftIMarkArg arg;
    s32 any = 0;
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;
    s32 i;

    for (i = 0; i < 15; i++) {
        EftIVecU * __ptr32 __uptr pos = (EftIVecU * __ptr32 __uptr )&w->mark[i].pos;

        if (w->mark[i].active) {
            if (w->mark[i].timer <= 0x0p0f) {
                s32 effect = w->owner->param->markEffect;

                if (effect >= 0) {
                    f32 size;

                    arg = (EftIMarkArg){ *pos, { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f }, effect, owner->objId, 0 };
                    size = owner->param->markSize;
                    Vec4_Sub((Vec4 * __ptr32 __uptr )&arg.dir, &w->pose.cur, &w->pos);
                    Vec3_Normalize((Vec4 * __ptr32 __uptr )&arg.dir, (Vec4 * __ptr32 __uptr )&arg.dir);
                    EftImpact_SpawnBlast(&(arg), size, 0x800000p-23f);
                }
                w->mark[i].active = 0;
            } else {
                any = 1;
                w->mark[i].timer -= 0x800000p-23f;
            }
        }
    }
    return any;
}


void EftSweep_InitPath(EftTask *task) {
    Vec4 b;
    Vec4 a;
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;
    s32 opp = BtlCharApi_GetOpponentObjId(owner->objId);

    BtlCharApi_GetNodePos(owner->objId, 3, &a);
    BtlCharApi_GetNodePos(opp, 3, &b);
    Vec4_Sub(&a, &b, &a);
    w->radius = Port_sqrtf(Vec3_Dot(&a, &a)) + 0xc80000p-18f;
    if (0xc80000p-14f < w->radius) {
        w->radius = 0xc80000p-14f;
    }
    w->angleStep = 0x9a6a61p-29f;
    w->angle = (-0xd45245p-26f);
}


void EftSweep_Move(EftTask *task) {
    Mtx44 m;
    Mtx44 m2;
    Vec4 a;
    Vec4 b;
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;
    Vec4 * __ptr32 __uptr cur = &w->pose.cur;
    s32 opp = BtlCharApi_GetOpponentObjId(owner->objId);
    f32 pitch;
    f32 yaw;

    BtlCharApi_GetNodePos(owner->objId, 3, &a);
    BtlCharApi_GetNodePos(opp, 3, &b);
    Vec4_Sub(&a, &b, &a);
    w->radius = Port_sqrtf(Vec3_Dot(&a, &a)) + 0xc80000p-18f;
    if (0xc80000p-14f < w->radius) {
        w->radius = 0xc80000p-14f;
    }
    Vec4_Set(cur, 0x0p0f, 0x0p0f, w->radius, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_RotateY(&m, &m, w->angle);
    Mtx_MulVec4(cur, &m, cur);
    pitch = Port_asinf(-w->dir.y);
    yaw = Port_atan2f(w->dir.x, w->dir.z);
    Mtx_RotateX(&m2, &m, pitch);
    Mtx_RotateY(&m2, &m2, yaw);
    Mtx_MulVec4(cur, &m2, cur);
    if (!(w->flags & 0x040)) {
        Vec3_Add(&w->pose.prev, cur, &w->pos);
        w->flags |= 0x040;
    }
    Vec3_Add(cur, cur, &w->pos);
    w->angle += w->angleStep;
    if (0xc90fdap-22f < w->angle) {
        w->angle -= 0xc90fdap-21f;
    }
}



void EftSweep_AddHit(EftTask *task) {
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftIHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 width = w->width * EftEmit_GetTrailWidth(&w->state);

    rec->pose = w->pose;
    rec->task = task;
    rec->owner = w->owner;
    rec->flags |= 0x40;
    switch (w->owner->param->hitShape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->nodes.n[1][0].pos, &w->pose.cur, width);
        ColCapsule_Set(b, &w->nodes.n[1][0].pos, &w->pose.prev, width);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, &w->pose.cur, width);
        ColSphere_Set(b, &w->pose.prev, width);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftSweep_Emit(s32 objId, EftTask *task, EftEmitSet *set, s32 reset) {
    EftSweepWork * __ptr32 __uptr w = task->work;
    s32 type;
    s32 i;

    for (type = 0; type < 19; type++) {
        if (set->hdr->mask & (1 << type)) {
            EftEmitGroupDef * __ptr32 __uptr gd = set->grp[type].def;


                if (gd == 0) { continue; }


            for (i = 0; i < gd->count; i++) {
                s32 flags;

                if (reset == 0) {
                    flags = EftEmit_GetFlagsFromReq(set, &w->state, objId, type, i, w->flags & 0x001,
                                          w->flags & 0x004);
                } else {
                    flags = EftEmit_GetResetFlags(set, &w->state, type, i);
                }
                if (w->flags & 0x080) {
                    flags = 0x002;
                }
                if (flags) {
                    EftEmit_SpawnOwn(set, &w->state, &w->nodes, &w->pose.cur, &w->dir, type, i, flags, w->scale);
                }
            }
        }
    }
}


void EftSweep_Init(EftTask *task, EftOwner *owner) {
    EftTask * __ptr32 __uptr group = BtlTask_GetParent(task);
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftEmitSet * __ptr32 __uptr set = &((EftSetWork * __ptr32 __uptr )group->work)->set;
    EftOwnerParam * __ptr32 __uptr p;

    memset(w, 0, sizeof(EftSweepWork));
    w->owner = owner;
    p = owner->param;
    w->speed = p->speed;
    w->unk784 = p->scale;
    w->scale = p->scale;
    w->width = w->unk784;
    w->set = set;
    EftEmit_InitState(set, &w->state);
    if (EftEmit_HasWidth2(w->set)) {
        w->speed = EftEmit_GetWidth2(&w->state);
        w->flags |= 0x100;
    }
    w->life = EftEmit_GetEndFrames(w->set);
    EftSweep_InitPath(task);
    BtlTask_SetOwnerTag(task, ((owner->objId)==0 ? 0x800u : ((unsigned)(owner->objId)-2<14) ? ((unsigned)((owner->objId)-1)<<20) : 0x1000u));
}


void EftSweep_Term(EftTask *task) {
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;

    EftEmit_TermState(w->set, &w->state);
    if (owner->param->unk4 != 0) {
        EftShot_SetHeldFlagA8(owner->objId);
    }
}



void EftSweep_Update(EftTask *task) {
    EftISegment seg;
    EftSweepWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;
    s32 next = 0;
    s32 any;

    if (BtlScene_IsCharStopped(owner->objId)) {
        return;
    }
    EftEmit_UpdateNodesReq(owner, &w->nodes);
    if (!(w->flags & 0x020)) {
        if (EftShot_TestBits(owner->objId, 2)) {
            EftAim_GetDir(&w->dir, &w->nodes.n[0][0].pos, owner->objId);
            task->step = 0;
            w->flags |= 0x020;
        } else if (EftShot_TestBits(owner->objId, 4)) {
            task->step = 0;
            w->flags |= 0x020;
        }
    }
    if (w->flags & 0x020) {
        switch (task->step) {
        case 0:
            if (EftShot_TestBits(owner->objId, 4)) {
                w->flags |= 0x010;
                Vec4_Copy(&w->pos, &w->nodes.n[1][0].pos);
                Vec4_Copy(&w->pose.start, &w->nodes.n[1][0].pos);
                Vec4_Copy(&w->pose.cur, &w->pose.start);
                BtlCharApi_GetNodePos(owner->objId, 0x11, &w->pose.prev);
                EftAim_GetDirKeep(owner, &w->dir, &w->pose.cur, owner->objId);
                Vec3_Scale(&w->pose.vel, &w->dir, w->speed);
                task->step = 1;
            }
            break;
        case 2:
            Vec4_Copy(&w->pose.prev, &w->pose.cur);
            Vec4_Copy(&w->pos, &w->nodes.n[1][0].pos);
            EftSweep_Move(task);
            ColSeg_Set(&seg, &w->pos, &w->pose.cur);
            if (StgCol_TraceSegment(&seg)) {
                EftSweep_AddMark(task);
            }
            if (EftShot_TestBits(owner->objId, 8)) {
                w->flags |= 0x008 | 0x001;
                task->step = 3;
            }
            break;
        case 1:
        case 3:
            next = 1;
            break;
        }
    }
    if (EftShot_TestBits(owner->objId, 0x400)) {
        if (!(w->flags & 0x008)) {
            w->flags |= 0x004;
        }
        w->flags |= 0x001;
    }
    EftSweep_Emit(owner->objId, task, w->set, 0);
    if (next) {
        task->step++;
    }
    any = EftSweep_UpdateMarks(task);
    if (w->flags & 0x001) {
        w->time += 0x800000p-23f;
    }
    if (!any && (w->flags & 0x002)) {
        BtlTask_SetDead(task);
        return;
    }
    if (w->flags & 0x001) {
        if (!(w->flags & 0x004)) {
            if (!(w->time >= w->life)) {
                return;
            }
        }
        w->flags |= 0x002;
    } else if (owner->param->flags & 1) {
        if (w->flags & 0x010) {
            EftEmit_UpdateTrailWidth(w->set, &w->state);
            EftSweep_AddHit(task);
        }
    }
}


void EftSweep_PostUpdate(EftTask *task) {
    EftSweepWork * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsCharStopped(w->owner->objId)) {
        EftEmit_UpdateAlive(w->set, &w->state);
        if (task->flags & 1) {
            w->flags &= ~0x010;
        } else if (task->flags & 2) {
            w->flags &= ~0x010;
        }
    }
}


void EftSweep_Reset(EftTask *task) {
    EftSweepWork * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x080)) {
        w->flags |= 0x080;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftSweep_Draw(EftTask *task) {
}


void EftSweepGroup_Init(EftTask *task, EftOwner *owner) {
    EftSetWork * __ptr32 __uptr gw = task->work;

    EftShot_Nop(sizeof(EftSetWork));
    memset(gw, 0, sizeof(EftSetWork));
    EftEmit_LoadSet(owner, &gw->set, 0, owner->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, sizeof(EftSweepWork));
}


void EftSweepGroup_Term(EftTask *task) {
    EftEmit_FreeSet(&((EftSetWork * __ptr32 __uptr )task->work)->set);
}


void EftSweepGroup_Update(EftTask *task) {
    EftEmit_BeginFrame(&((EftSetWork * __ptr32 __uptr )task->work)->set);
}


void EftSweepGroup_Reset(EftTask *task) {
}


void EftFollow_AddHit(EftTask *task) {
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftIHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 width = w->width * EftEmit_GetTrailWidth(&w->state);
    void * __ptr32 __uptr a;
    void * __ptr32 __uptr b;

    rec->pose = w->pose;
    rec->task = task;
    rec->owner = w->owner;
    rec->flags |= 0x40;
    a = EftHitArena_AllocSphere();
    b = EftHitArena_AllocSphere();
    ColSphere_Set(a, &w->pose.cur, width);
    ColSphere_Set(b, &w->pose.prev, width);
    EftHit_SetShapeSpheres(rec, a, b);
    EftHit_Add(rec);
}


void EftFollow_UpdateLight(EftTask *task) {
    Vec4 pos;
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;

    if (owner->param->lightOnBit != 2) {
        s32 bits[6] = { 2, 4, 8, 0x10, 0x20, 0x40 };
        s32 off = bits[owner->param->lightOffBit];
        s32 a0;
        s32 a1;
        s32 a2;

        if (EftShot_TestBits(owner->objId, bits[owner->param->lightOnBit])) {
            w->flags |= 0x400;
            BtlCharApi_GetNodePos(owner->objId, 0x11, &pos);
            EftAim_GetDir(&w->dir, &pos, owner->objId);
        }
        if (EftShot_TestBits(owner->objId, off)) {
            w->light = 0x0p0f;
            w->flags &= ~0x400;
        }
        if (w->flags & 0x400) {
            w->light += 0xccccccp-27f;
            if (0x800000p-23f < w->light) {
                w->light = 0x800000p-23f;
            }
        }
        a0 = w->light * 0x800000p-18f;
        a1 = w->light * 0x800000p-17f;
        a2 = w->light * 0x800000p-16f;
        StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, a0 & 0xFF);
        StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, a1 & 0xFF);
        StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, a2 & 0xFF);
        StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, 0x40);
        StgBlur_SetCenter(0, &w->dir, 0);
    }
}


void EftFollow_Emit(s32 objId, EftTask *task, EftEmitSet *set, s32 reset) {
    EftFollowWork * __ptr32 __uptr w = task->work;
    s32 type;
    s32 i;

    for (type = 0; type < 19; type++) {
        if (set->hdr->mask & (1 << type)) {
            EftEmitGroupDef * __ptr32 __uptr gd = set->grp[type].def;


                if (gd == 0) { continue; }


            for (i = 0; i < gd->count; i++) {
                s32 flags;

                if (reset == 0) {
                    flags = EftEmit_GetFlagsFromReq(set, &w->state, objId, type, i, w->flags & 0x001,
                                          w->flags & 0x004);
                } else {
                    flags = EftEmit_GetResetFlags(set, &w->state, type, i);
                }
                if (w->flags & 0x080) {
                    flags = 0x002;
                }
                if (flags) {
                    EftEmit_SpawnOwn(set, &w->state, &w->nodes, &w->pose.cur, &w->dir, type, i, flags, w->scale);
                }
            }
        }
    }
}


void EftFollow_Init(EftTask *task, EftOwner *owner) {
    EftTask * __ptr32 __uptr group = BtlTask_GetParent(task);
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftEmitSet * __ptr32 __uptr set = &((EftSetWork * __ptr32 __uptr )group->work)->set;
    EftOwnerParam * __ptr32 __uptr p;

    memset(w, 0, sizeof(EftFollowWork));
    w->owner = owner;
    p = owner->param;
    w->unk4 = 0x0p0f;
    w->unk8 = p->scale;
    w->scale = p->scale;
    w->width = w->unk8;
    w->set = set;
    EftEmit_InitState(set, &w->state);
    if (EftEmit_HasWidth2(w->set)) {
        w->unk4 = EftEmit_GetWidth2(&w->state);
        w->flags |= 0x200;
    }
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((owner->objId)==0 ? 0x800u : ((unsigned)(owner->objId)-2<14) ? ((unsigned)((owner->objId)-1)<<20) : 0x1000u));
}


void EftFollow_Term(EftTask *task) {
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;

    EftEmit_TermState(w->set, &w->state);
    EftShot_SetHeldFlagA8(owner->objId);
}



void EftFollow_Update(EftTask *task) {
    Vec4 pos;
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftOwner * __ptr32 __uptr owner = w->owner;
    s32 next = 0;
    s32 flags;

    if (BtlScene_IsCharStopped(owner->objId)) {
        return;
    }
    EftEmit_UpdateNodesReq(owner, &w->nodes);
    if (!(w->flags & 0x040)) {
        if (EftShot_TestBits(owner->objId, 2) || EftShot_TestBits(owner->objId, 4)) {
            task->step = 0;
            w->flags |= 0x040;
        }
    }
    if (w->flags & 0x040) {
        switch (task->step) {
        case 0:
            if (EftShot_TestBits(owner->objId, 4)) {
                w->flags |= 0x010;
                BtlCharApi_GetNodePos(owner->objId, 3, &w->pose.start);
                Vec4_Copy(&w->pose.cur, &w->pose.start);
                BtlCharApi_GetNodePos(owner->objId, 0x11, &w->pose.prev);
                task->step = 1;
            }
            break;
        case 1:
        case 3:
            next = 1;
            break;
        case 2:
            if (EftShot_TestBits(owner->objId, 8)) {
                w->flags |= 0x008 | 0x001;
                task->step = 3;
            }
            break;
        }
    }
    if (EftShot_TestBits(owner->objId, 0x400)) {
        if (!(w->flags & 0x008)) {
            w->flags |= 0x004;
        }
        w->flags |= 0x001;
    }
    BtlCharApi_GetNodePos(owner->objId, 0x2E, &w->dir);
    BtlCharApi_GetNodePos(owner->objId, 3, &pos);
    Vec3_Sub(&w->dir, &pos, &w->dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(&w->dir, &w->dir);
    Vec4_Copy(&w->pose.prev, &w->pose.cur);
    BtlCharApi_GetNodePos(owner->objId, 3, &w->pose.cur);
    EftFollow_Emit(owner->objId, task, w->set, 0);
    if (owner->param->flags & 0x200) {
        EftFollow_UpdateLight(task);
    }
    if (next) {
        task->step++;
    }
    flags = w->flags;
    if (flags & 0x001) {
        w->time += 0x800000p-23f;
    }
    if (flags & 0x002) {
        BtlTask_SetDead(task);
        return;
    }
    if (flags & 0x001) {
        if (!(flags & 0x004)) {
            if (!(w->time >= w->life)) {
                return;
            }
        }
        w->flags = flags | 0x002;
    } else if (flags & 0x010) {
        EftEmit_UpdateTrailWidth(w->set, &w->state);
        EftFollow_AddHit(task);
    }
}



void EftFollow_PostUpdate(EftTask *task) {
    EftFollowWork * __ptr32 __uptr w = task->work;
    EftEmitState * __ptr32 __uptr state = &w->state;

    if (!BtlScene_IsCharStopped(w->owner->objId)) {
        EftEmit_UpdateAlive(w->set, state);
        if (task->flags & 1) {
            EftEmit_MarkKind6(w->set, state);
            w->flags &= ~0x010;
        } else if (task->flags & 2) {
            w->flags &= ~0x010;
        }
    }
}
