# 1 "/src/src/battle/bobj_b_b.c"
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
# 1 "/src/src/battle/bobj_b_b.c" 2
# 16 "/src/src/battle/bobj_b_b.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 17 "/src/src/battle/bobj_b_b.c" 2
# 1 "include/battle/bobj_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/bobj_b.h" 2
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
# 6 "include/battle/bobj_b.h" 2
# 21 "include/battle/bobj_b.h"
typedef struct BObjFile {
               u32 * __ptr32 __uptr buf;
               s32 size;
               s32 id;
               void * __ptr32 __uptr orig;
} BObjFile;


typedef struct BObjSlot {
               BObjFile file[3];
} BObjSlot;


typedef struct BObjModel {
               u8 unk00[0xC];
               u32 flags;

} BObjModel;


typedef struct BObjModelBytes {
               u8 unk00[0xF];
               char flagsTop;
} BObjModelBytes;
# 54 "include/battle/bobj_b.h"
typedef struct BObjBound {
               s32 next;
               u16 pop;
               u16 last;
               u16 enabled;
               u16 node;
               s32 unk0C;
               Vec4 unk10;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 center;
               Vec4 extent;
} BObjBound;


typedef struct BObjTexEntry {
               u8 unk00[0x40];
} BObjTexEntry;

typedef struct BObjTexTable {
               u32 count;
               u8 unk04[0xC];
               BObjTexEntry * __ptr32 __uptr entries;
} BObjTexTable;


typedef struct BObjLipKey {
               u16 frame;
               u16 code;
} BObjLipKey;

typedef struct BObjLipData {
               u8 unk00[8];
               u16 count;
               u8 unk0A[6];
               BObjLipKey keys[1];
} BObjLipData;
# 99 "include/battle/bobj_b.h"
enum {
    BOBJ_MOUTH_REST = 0,
    BOBJ_MOUTH_CLOSED = 1,
    BOBJ_MOUTH_LIP = 2,
    BOBJ_MOUTH_TALK = 3,
    BOBJ_MOUTH_TALK_ONCE = 4,
    BOBJ_MOUTH_SHAPE_1 = 5,
    BOBJ_MOUTH_SHAPE_2 = 6,
    BOBJ_MOUTH_SHAPE_3 = 7,
    BOBJ_MOUTH_SHAPE_4 = 8,
    BOBJ_MOUTH_HOLD_5 = 9,
    BOBJ_MOUTH_HOLD_OPEN = 10,
    BOBJ_MOUTH_HOLD_7 = 11,
    BOBJ_MOUTH_HOLD_8 = 12,
    BOBJ_MOUTH_TALK_3 = 13,
    BOBJ_MOUTH_LIP_PTR = 14
};


typedef struct BObjFace {
               void * __ptr32 __uptr link;
               s32 flags;
               s32 blinkWait;
               s32 blinkFrames;
               s32 eye;
               u32 eyeForced;
               s32 mode;
               s32 shape;
               void * __ptr32 __uptr jawTable;
               s16 * __ptr32 __uptr talkTable;
               BObjLipKey * __ptr32 __uptr lip;
               f32 step;
               f32 talkEnd;
               f32 talkTime;
               s32 talkCount;
               s32 lipArg;
               u16 lipIndex;
               u16 lipCount;
               f32 lipTime;
               f32 lipEnd;
               s32 unk4C;
               Vec4 jaw;
               s32 talkLoops;
               u8 unk64[0xC];
} BObjFace;
# 152 "include/battle/bobj_b.h"
typedef struct BObjNode {
               void * __ptr32 __uptr link;
               u32 flags;
               s32 id;
               u8 active;
               u8 unk0D[3];
               Mtx44 world;
               Mtx44 parent;

               Vec4 unk90;
               Quat rot;
               u8 unkB0[0x20];
               Vec4 prevPos;
} BObjNode;
# 176 "include/battle/bobj_b.h"
typedef struct BObjChainParam {
                u8 nodeA[0x10];
                f32 axisX[0x10];
                f32 axisY[0x10];
                f32 axisZ[0x10];
                u8 hinge[0x10];
                s16 hingeOfs[0x10];
                u8 hingeLimit[0x10];
                f32 inertia[0x10];
                f32 damping[0x10];
                s8 speed[0x10];
                s16 phase[0x10];
                u8 swingMax[0x10];
                f32 swing[0x10];
                f32 follow[0x10];
                u8 limit[0x10];
                f32 rest[0x10];
                f32 gravity[0x10];
                u8 stiff[0x10];
                u8 nodeB[8];
                s8 yaw[8];
                f32 gravityB[8];
                f32 swingB[8];
                s8 yawMax[8];
                s8 yawMin[8];
} BObjChainParam;





typedef struct BObjLink {
               Quat rot;
               Vec4 offset;
               s8 slot;
               s8 node;
               s8 depthA;
               s8 depthB;
               struct BObjLink * __ptr32 __uptr parent;
               f32 idle[3];
               f32 swing[3];
} BObjLink;



typedef struct BObjChainA {
                BObjLink links[16];
                s32 count;
                u8 pad[0xC];
} BObjChainA;

typedef struct BObjChainB {
                BObjLink links[8];
                s32 count;
                u8 pad[0xC];
} BObjChainB;




typedef struct BObjMdl {
                void * __ptr32 __uptr unk00;
                void * __ptr32 __uptr unk04;
                u8 unk08[0x20];
                BObjModel * __ptr32 __uptr model;
                BObjBound * __ptr32 __uptr bounds;
                BObjTexTable * __ptr32 __uptr tex;
                BObjTexTable * __ptr32 __uptr eyes;
                void * __ptr32 __uptr unk38;
                void * __ptr32 __uptr unk3C;
                void * __ptr32 __uptr unk40;
                void * __ptr32 __uptr mouthA[8];
                void * __ptr32 __uptr mouthB[8];
                void * __ptr32 __uptr unk84[5];
                void * __ptr32 __uptr unk98[1];
                void * __ptr32 __uptr common9C;
                void * __ptr32 __uptr unkA0;
                void * __ptr32 __uptr unkA4;
                void * __ptr32 __uptr anims[0x19E];
                void * __ptr32 __uptr unk720[8];
                BObjLipData * __ptr32 __uptr lip[100];
                void * __ptr32 __uptr unk8D0[8];
                void * __ptr32 __uptr unk8F0[4];
                void * __ptr32 __uptr common900;
                s8 * __ptr32 __uptr unk904;
                void * __ptr32 __uptr unk908;
                void * __ptr32 __uptr unk90C;
                void * __ptr32 __uptr unk910;
                void * __ptr32 __uptr unk914;
                void * __ptr32 __uptr unk918;
                void * __ptr32 __uptr unk91C;
                void * __ptr32 __uptr unk920;
                void * __ptr32 __uptr unk924;
                BObjChainParam * __ptr32 __uptr chain;
} BObjMdl;
# 285 "include/battle/bobj_b.h"
typedef struct BObjFlagBits {
    u32 bit0 : 1;
    u32 visible : 1;
    u32 bit2 : 1;
    u32 bit3 : 1;
    u32 part1 : 1;
    u32 part2 : 1;
    u32 part3 : 1;
    u32 part4 : 1;
    u32 hideA : 1;
    u32 bits9 : 21;
    u32 node76 : 1;
    u32 bit31 : 1;
} __attribute__((aligned(8))) BObjFlagBits;


typedef struct BObjState {
               u32 flags;
               u8 unk04[0xC8];
               f32 preset[5];
               u8 unkE0[0x14];
               u32 modeBits;
} BObjState;


typedef struct BObjPose {
               u8 unk00[0x50];
               Mtx44 world;


               Mtx44 worldInv;
               u8 unkD0[0x20];
} BObjPose;


typedef struct BObj {
                 s32 type;
                 u8 unk04[0x10];
                 BObjSlot * __ptr32 __uptr slot;
                 BObjMdl mdl;
                 u8 unk944[0xC];
                 BObjPose pose;
                 BObjState state;
                 u8 unkB38[0x228];
                 u8 nodeList[0xC];
                 BObjNode * __ptr32 __uptr nodes[0xA9];
                 BObjChainA chainA;
                 BObjChainB chainB;
                 Vec4 move;
                 Vec4 push;
                 f32 sway;
                 f32 chaos;
                 s32 pushed;
                 s32 unk165C;
                 u8 * __ptr32 __uptr charaWork;
                 BObjFace * __ptr32 __uptr face;
                 u8 unk1668[8];
} BObj;


void BObjFace_InitMouth(BObj *obj, BObjFace *face);
void BObjFace_StepLipData(BObj *obj, BObjFace *face);
void BObjFace_UpdateMouth(BObj *obj, BObjFace *face);
s32 BtlObj_UpdateFace(BObj *obj);
void BtlObj_CreateFace(BObj *obj);
void BtlObj_FreeFace(BObj *obj);
void BtlObj_SetEyeFrame(BObj *obj, u32 frame);
void BtlObj_SetSubState(BObj *obj, s32 mode, s32 arg);
s32 BtlObj_GetSubState(BObj *obj);
BObjTexEntry *BtlObj_GetFaceTexture(BObj *obj);
s32 BtlObj_HasEyes(BObj *obj);
s32 BtlObj_HasMouth(BObj *obj);
s32 BtlObj_IsJawActive(BObj *obj);
s32 BtlObj_GetJawRot(BObj *obj, Quat *out);
s32 BtlObj_GetMouthMode(BObj *obj);
s32 BtlObj_GetEyeFrame(BObj *obj);


void *BObjFile_GetEntry(BObjFile *file, s32 n);
void BtlObj_BindTables(BObj *obj);
void BtlObj_InitFlags(BObj *obj);
void BtlObj_SetColorPreset(BObj *obj, s32 row, s32 set);
void BtlObj_BindCommonTables(BObj *obj);
void BtlObj_CopyLipTables(BObj *obj, BObj *src);
void BtlObj_SetColorMode(BObj *obj, s32 bit, s32 on);
s32 BtlObj_GetColorMode(BObj *obj);
void BtlObj_SetPartVisible(BObj *obj, u32 part, s32 on);
s32 BtlObj_IsPartVisible(BObj *obj, u32 part);


BObjBound *BtlObj_FindBound(BObj *obj, s32 node);
BObjNode *BtlObj_GetNode(BObj *obj, s32 node);
s32 BtlObj_HasNode(BObj *obj, s32 node);
s32 BtlObj_IsNodeShown(BObj *obj, s32 node);
s32 BtlObj_GetNodeSide(s32 node);
void BtlObj_SaveNodePositions(BObj *obj, s32 relative);
void BtlObj_GetNodeVelocity(BObj *obj, s32 node, Vec4 *out);
BObjNode *BtlObj_GetNodeByCode(BObj *obj, u32 code);


void BtlObj_DecayPush(BObj *obj);
void BtlObj_AddPush(BObj *obj, Vec4 *v, f32 max);
void BtlObj_AddSway(BObj *obj, f32 add, f32 max);
void BtlObj_SetMoveVec(BObj *obj, Vec4 *v);
void BtlObj_InitChains(BObj *obj);
void BtlObj_UpdateChains(BObj *obj);
f32 BtlObj_ChaosRand(BObj *obj);
f32 BObjChainB_WrapAngle(f32 a);
void BObjChainB_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out);
void BObjChainB_Build(BObj *obj);
void BObjChainB_StepAll(BObj *obj);
f32 BObjChainA_WrapAngle(f32 a);
void BObjChainA_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out);
void BObjChainA_Build(BObj *obj);
void BObjChainA_StepAll(BObj *obj);
# 18 "/src/src/battle/bobj_b_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);


extern void Vec4_SetZero(Vec4 *dst);

extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);

extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);

extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);

extern void Vec3_RotateAxis(Vec4 *dst, Vec4 *src, Vec4 *axis, f32 angle);
extern void Vec3_RotateX(Vec4 *dst, Vec4 *src, f32 angle);
extern void Vec3_RotateY(Vec4 *dst, Vec4 *src, f32 angle);

extern s32 BtlStage_GetLightDir(Vec4 *out);


extern Vec4 D_003337D0;




void BtlObj_DecayPush(BObj *obj) {
    f32 rate;

    if (obj->pushed != 0) {
        obj->pushed = 0;
    } else {
        rate = 0xd99999p-24f;
        Vec4_Scale(&obj->push, &obj->push, rate);
        obj->sway *= rate;
    }
}


void BtlObj_AddPush(BObj *obj, Vec4 *v, f32 max) {
    Vec4 * __ptr32 __uptr push;
    f32 len;

    push = &obj->push;
    if (max <= 0x0p0f) {
        return;
    }
    if (Vec3_Length(push) < max) {
        Vec4_Add(push, push, v);
        len = Vec3_Length(push);
        if (max < len) {
            Vec4_Scale(push, push, max / len);
        }
    }
    obj->pushed = 1;
}


void BtlObj_AddSway(BObj *obj, f32 add, f32 max) {
    if (max <= 0x0p0f) {
        return;
    }
    Vec3_Length(&obj->push);
    if (obj->sway < max) {
        obj->sway += add;
        if (max < obj->sway) {
            obj->sway = max;
        }
    }
    obj->pushed = 1;
}


void BtlObj_SetMoveVec(BObj *obj, Vec4 *v) {
    Vec4_Copy(&obj->move, v);
}


void BtlObj_InitChains(BObj *obj) {
    memset(&obj->chainA, 0, 0x650);
    obj->chaos = 0x800000p-24f;
    Vec4_Set(&D_003337D0, 0xccccccp-27f, 0x0p0f, 0x0p0f, 0x0p0f);
    BObjChainA_Build(obj);
    BObjChainB_Build(obj);
}


void BtlObj_UpdateChains(BObj *obj) {
    BObjChainA_StepAll(obj);
    BObjChainB_StepAll(obj);
    BtlObj_DecayPush(obj);
}


f32 BtlObj_ChaosRand(BObj *obj) {
    if (obj->chaos == 0x0p0f) {
        obj->chaos = 0x800000p-24f;
    }
    obj->chaos = obj->chaos * 0xfffe5cp-22f * (0x800000p-23f - obj->chaos);
    return obj->chaos;
}


f32 BObjChainB_WrapAngle(f32 a) {
    if (a < (-0xc90fdap-22f)) {
        a += 0xc90fdap-21f;
    }
    if (a > 0xc90fdap-22f) {
        a -= 0xc90fdap-21f;
    }
    return a;
}



void BObjChainB_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out) {
    Mtx44 inv;
    Vec4 pull;
    Vec4 dir;
    Vec4 vel;
    Vec4 force;
    Vec4 tmp;
    Quat prev;
    Quat rot;
    Vec4 axis;
    Vec4 wind;
    Vec4 side;
    Quat q0;
    Quat q1;
    Quat q2;
    Quat q3;
    f32 angle[2];
    Mtx44 mtx;
    BObjChainParam * __ptr32 __uptr param;
    BObjNode * __ptr32 __uptr node;
    BObjNode * __ptr32 __uptr chest;
    BObjLink * __ptr32 __uptr up;
    f32 scale;
    f32 mult;
    f32 fps;
    f32 yawMax;
    f32 yawMin;
    f32 gravity;
    f32 swing;
    f32 amount;
    f32 len;
    f32 sum;
    f32 k;
    f32 t;
    f32 ang;
    f32 lo;
    f32 hi;
    s32 slot;
    s32 id;
    f32 limA;
    f32 limB;
    f32 rate;
    f32 half;

    scale = 0x800000p-23f;
    mult = 0x800000p-23f;
    fps = 0xf00000p-19f;
    id = link->node;
    if (obj->state.flags & 0x1000000) {
        fps = 0xf00000p-18f;
        mult = 0x800000p-22f;
        scale = 0x800000p-24f;
    }
    param = obj->mdl.chain;

    limA = 0x860a91p-24f;
    limB = 0xb2b8c1p-27f;
    rate = 0x999999p-25f;
    half = 0x800000p-24f;
    slot = link->slot;
    axis.x = 0x0p0f;
    axis.y = Mathf_Cos(param->yaw[slot] * 0xc90fdap-22f / 0xb40000p-16f);
    axis.z = Mathf_Sin(param->yaw[slot] * 0xc90fdap-22f / 0xb40000p-16f);
    axis.w = 0x0p0f;
    gravity = param->gravityB[slot];
    swing = param->swingB[slot];
    yawMax = param->yawMax[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    yawMin = param->yawMin[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    Vec4_Copy((Vec4 * __ptr32 __uptr )&prev, (Vec4 * __ptr32 __uptr )&link->rot);
    node = BtlObj_GetNode(obj, id);
    if (node == 0) {
        return;
    }
    Mtx_InverseRT(&inv, parent);
    Vec4_SetZero(&pull);
    Vec4_SetZero(&vel);
    Vec4_SetZero(&force);
    if (link->parent == 0) {
        BtlObj_GetNodeVelocity(obj, id, &tmp);
        tmp.w = 0x0p0f;
        Mtx_MulVec4(&tmp, &obj->pose.world, &tmp);
        Vec4_Scale(&tmp, &tmp, mult * rate);
        Vec4_Add(&vel, &vel, &tmp);
    }
    Vec4_Scale(&tmp, &obj->move, mult * rate);
    Vec4_Add(&vel, &vel, &tmp);
    len = Vec3_Length(&vel);
    if (0xad9c71p-13f / fps < len) {
        Vec4_SetZero(&vel);
    }
    Vec4_Sub(&pull, &pull, &vel);
    BtlStage_GetLightDir(&wind);
    len = Vec3_Length(&wind);
    if (0x83126ep-33f < len) {
        force.x = wind.x / len * wind.w * 0xccccccp-26f;
        force.y = wind.y / len * wind.w * 0xccccccp-26f;
        force.z = wind.z / len * wind.w * 0xccccccp-26f;
        force.w = 0x0p0f;
    }
    up = link->parent;
    if (up == 0) {
        link->idle[0] = BObjChainB_WrapAngle(link->idle[0] + scale * 0xccccccp-27f);
        link->idle[1] = BObjChainB_WrapAngle(link->idle[1] + scale * 0xeb851ep-26f);
        link->idle[2] = BObjChainB_WrapAngle(link->idle[2] + scale * 0x8a3d70p-25f);
    } else {
        link->idle[0] = BObjChainB_WrapAngle(up->idle[0] - 0xe66666p-24f);
        link->idle[1] = BObjChainB_WrapAngle(up->idle[1] - 0xe66666p-24f);
        link->idle[2] = BObjChainB_WrapAngle(up->idle[2] - 0xe66666p-24f);
    }
    sum = 0x0p0f;
    sum += Mathf_Sin(link->idle[0]) * 0x800000p-25f + 0x800000p-25f;
    sum += Mathf_Sin(link->idle[1]) * 0x800000p-26f + 0x800000p-26f;
    sum += Mathf_Sin(link->idle[2]) * 0x800000p-26f + 0x800000p-26f;
    Vec4_Scale(&force, &force, sum);
    Vec4_Scale(&tmp, &vel, half * mult);
    Vec4_Sub(&force, &force, &tmp);
    Vec4_Add(&force, &force, &obj->push);
    Vec4_Scale(&tmp, &axis, obj->sway);
    tmp.w = 0x0p0f;
    Mtx_MulVec4(&tmp, &inv, &tmp);
    Vec4_Add(&force, &force, &tmp);
    Vec4_Set(&side, 0x800000p-23f, 0x0p0f, 0x0p0f, 0x0p0f);
    chest = BtlObj_GetNode(obj, 3);
    if (chest != 0) {
        Vec4_Copy(&side, (Vec4 * __ptr32 __uptr )chest->world.m[0]);
    }
    amount = Vec3_Length(&obj->move) * 0x800000p-22f * mult;
    amount += Vec3_Length(&obj->push) * 0x800000p-21f;
    amount += obj->sway * 0x800000p-21f;
    if (link->depthB & 1) {
        link->swing[0] = BObjChainB_WrapAngle(link->swing[0] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xe66666p-24f) * scale);
        link->swing[1] = BObjChainB_WrapAngle(link->swing[1] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xb33333p-24f) * scale);
        link->swing[2] = BObjChainB_WrapAngle(link->swing[2] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xa66666p-23f) * scale);
    } else {
        link->swing[0] = BObjChainB_WrapAngle(link->swing[0] - amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xe66666p-24f));
        link->swing[1] = BObjChainB_WrapAngle(link->swing[1] - amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xb33333p-24f));
        link->swing[2] = BObjChainB_WrapAngle(link->swing[2] - amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xa66666p-23f));
    }
    scale = 0x800000p-24f;
    sum = 0x0p0f;
    sum += Mathf_Sin(link->swing[0]) * scale;
    sum += Mathf_Sin(link->swing[1]) * scale;
    k = amount * swing * scale;
    ang = sum * k;
    if (ang < -limA) {
        ang = -limA;
    }
    if (limA < ang) {
        ang = limA;
    }
    Vec3_RotateAxis(&force, &force, &side, ang);
    sum = 0x0p0f;
    sum += Mathf_Sin(link->swing[2]);
    ang = sum * k;
    if (ang < -limB) {
        ang = -limB;
    }
    if (limB < ang) {
        ang = limB;
    }
    Vec3_RotateY(&force, &force, ang);
    Vec4_Add(&pull, &pull, &force);
    pull.w = 0x0p0f;
    pull.y += gravity;
    Mtx_MulVec4(&pull, &inv, &pull);
    t = Vec3_Length(&pull) * 0xccccccp-26f;
    if (t < 0xccccccp-27f) {
        t = 0xccccccp-27f;
    }
    if (scale < t) {
        t = scale;
    }
    Quat_ConjugateBy((Quat * __ptr32 __uptr )&side, (Quat * __ptr32 __uptr )&axis, &prev);
    len = Vec3_Length(&pull);
    if (0xd1b717p-37f < len) {
        Vec4_Scale(&dir, &pull, 0x800000p-23f / len);
    } else {
        Vec4_Copy(&dir, &axis);
    }
    Quat_FromVectors(&q0, &side, &dir, t);
    Quat_ConjugateBy((Quat * __ptr32 __uptr )&dir, (Quat * __ptr32 __uptr )&side, &q0);
    Quat_FromMtx(&q1, parent);
    Quat_Inverse(&q2, &q1);
    Quat_Mul(&q3, &q2, (Quat * __ptr32 __uptr )&link->offset);
    Quat_ConjugateBy((Quat * __ptr32 __uptr )&dir, (Quat * __ptr32 __uptr )&dir, &q3);
    Vec4_Copy(&link->offset, (Vec4 * __ptr32 __uptr )&q1);
    angle[0] = Port_atan2f(axis.z, axis.y);
    angle[1] = Port_atan2f(dir.z, dir.y);
    t = BObjChainB_WrapAngle(angle[1] - angle[0]);
    if (t < yawMax) {
        Vec3_RotateX(&dir, &dir, yawMax - t);
    }
    if (yawMin < t) {
        Vec3_RotateX(&dir, &dir, yawMin - t);
    }
    lo = Mathf_Sin((-0xccccccp-27f));
    hi = Mathf_Sin(0xccccccp-27f);
    if (dir.x < lo) {
        dir.x = lo;
    }
    if (hi < dir.x) {
        dir.x = hi;
    }
    Vec3_Normalize(&dir, &dir);
    Vec3_Normalize(&tmp, &dir);
    Quat_FromVectors(&rot, &axis, &tmp, 0x800000p-23f);
    Vec4_Copy((Vec4 * __ptr32 __uptr )&node->rot, (Vec4 * __ptr32 __uptr )&rot);
    Vec4_Copy((Vec4 * __ptr32 __uptr )&link->rot, (Vec4 * __ptr32 __uptr )&rot);
    node->flags &= ~1;
    Quat_ToMtx(&mtx, &rot);
    Mtx_Mul(out, parent, &mtx);
}




void BObjChainB_Build(BObj *obj) {
    BObjLink * __ptr32 __uptr stack[8];
    s32 ids[32];
    s32 * __ptr32 __uptr p;
    BObjChainB * __ptr32 __uptr work;
    BObjLink * __ptr32 __uptr link;
    BObjBound * __ptr32 __uptr bound;
    BObjChainParam * __ptr32 __uptr param;
    s32 depth;
    s32 level;
    s32 slot;
    s32 i;

    depth = 0;
    level = 0;
    work = &obj->chainB;
    bound = obj->mdl.bounds;
    work->count = 0;
    {

        Vec4 * __ptr32 __uptr q = &obj->chainB.links[0].offset;

        for (i = 0; i < 8; i++, q += 4) {
            *((s8 * __ptr32 __uptr )q + 0x10) = -1;
            ((&q[-1])->x = 0x0p0f, (&q[-1])->y = 0x0p0f, (&q[-1])->z = 0x0p0f, (&q[-1])->w = 0x800000p-23f);
            ((&q[0])->x = 0x0p0f, (&q[0])->y = 0x0p0f, (&q[0])->z = 0x0p0f, (&q[0])->w = 0x800000p-23f);
        }
    }
    if (obj->mdl.chain != 0) {
        p = ids;
        p[0] = -1;
        while (1) {
            BtlObj_GetNode(obj, bound->node);
            level++;
            ids[level] = bound->node;
            slot = -1;
            if (ids[level] >= 0x47) {
                param = obj->mdl.chain;
                for (i = 0; i < 8; i++) {
                    if (param->nodeB[i] == ids[level]) {
                        slot = i;
                        break;
                    }
                }
            }
            if (slot >= 0) {
                link = &work->links[work->count];
                link->slot = slot;
                link->node = ids[level];
                link->depthA = ids[level - 1];
                stack[depth] = link;
                link->depthB = depth;
                if (depth > 0) {
                    link->parent = stack[depth - 1];
                } else {
                    link->parent = 0;
                }
                work->count++;
                depth++;
                if (bound->pop != 0) {
                    depth -= bound->pop;
                    if (depth < 0) {
                        depth = 0;
                    }
                }
            }
            if (bound->pop != 0) {
                level -= bound->pop;
            }
            if (bound->last != 0) {
                break;
            }
            bound = (BObjBound * __ptr32 __uptr )((u8 * __ptr32 __uptr )bound + bound->next);
        }
    }
}


void BObjChainB_StepAll(BObj *obj) {
    Mtx44 frames[8];
    BObjNode * __ptr32 __uptr node;
    s32 i;
    s8 slot;
    s8 depth;
    s8 id;

    for (i = 0; i < obj->chainB.count; i++) {
        slot = obj->chainB.links[i].slot;
        depth = obj->chainB.links[i].depthB;
        id = obj->chainB.links[i].node;
        if (slot >= 0) {
            if (depth <= 0) {
                node = BtlObj_GetNode(obj, id);
                if (node != 0) {
                    BObjChainB_Step(obj, &obj->chainB.links[i], &node->parent, &frames[0]);
                }
            } else {
                BObjChainB_Step(obj, &obj->chainB.links[i], &frames[depth - 1], &frames[depth]);
            }
        }
    }
}






f32 BObjChainA_WrapAngle(f32 a) __attribute__((const));
f32 BObjChainA_WrapAngle(f32 a) {
    if (a < (-0xc90fdap-22f)) {
        a += 0xc90fdap-21f;
    }
    if (a > 0xc90fdap-22f) {
        a -= 0xc90fdap-21f;
    }
    return a;
}







void BObjChainA_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out) {
    Mtx44 inv;
    Vec4 pull;
    Vec4 vel;
    Vec4 force;
    Vec4 tmp;
    Quat prev;
    Quat target;
    Quat rot;
    Vec4 axis;
    Vec4 wind;
    Vec4 side;
    Quat twist;
    Quat fix;
    Mtx44 mtx;
    BObjChainParam * __ptr32 __uptr param;
    BObjNode * __ptr32 __uptr node;
    BObjNode * __ptr32 __uptr chest;
    BObjLink * __ptr32 __uptr up;
    s32 hinge;
    f32 follow;
    f32 rest;
    f32 gravity;
    f32 limit;
    f32 hingeOfs;
    f32 inertia;
    f32 damping;
    f32 stiff;
    f32 scale;
    f32 mult;
    f32 fps;
    f32 hingeLimit;
    f32 speed;
    f32 phase;
    f32 swingMax;
    f32 swing;
    f32 amount;
    f32 angle;
    f32 len;
    f32 sum;
    f32 idle;
    f32 k;
    f32 t;
    f32 ang;
    f32 eps;
    f32 rate;
    f32 half;
    s32 slot;
    s32 id;

    scale = 0x800000p-23f;
    mult = 0x800000p-23f;
    fps = 0xf00000p-19f;
    slot = link->slot;
    id = link->node;
    if (obj->state.flags & 0x1000000) {
        fps = 0xf00000p-18f;
        mult = 0x800000p-22f;
        scale = 0x800000p-24f;
    }
    param = obj->mdl.chain;

    eps = 0x83126ep-33f;
    rate = 0xccccccp-26f;
    half = 0x800000p-24f;
    axis.x = param->axisX[slot];
    axis.y = -param->axisY[slot];
    axis.z = -param->axisZ[slot];
    axis.w = 0x0p0f;
    limit = param->limit[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    hingeOfs = param->hingeOfs[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    hingeLimit = param->hingeLimit[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    hinge = param->hinge[slot];
    speed = param->speed[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    phase = param->phase[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    swingMax = param->swingMax[slot] * 0xc90fdap-22f / 0xb40000p-16f;
    stiff = param->stiff[slot] * 0xa3d70ap-30f;
    follow = param->follow[slot];
    rest = param->rest[slot];
    gravity = param->gravity[slot];
    inertia = param->inertia[slot];
    damping = param->damping[slot];
    swing = param->swing[slot];
    len = Vec3_Length(&axis);
    if (eps < len) {
        Vec4_Scale(&axis, &axis, 0x800000p-23f / len);
    }
    Vec4_Copy((Vec4 * __ptr32 __uptr )&prev, (Vec4 * __ptr32 __uptr )&link->rot);
    node = BtlObj_GetNode(obj, id);
    if (node == 0) {
        return;
    }
    Mtx_InverseRT(&inv, parent);
    Vec4_SetZero(&pull);
    Vec4_SetZero(&vel);
    Vec4_SetZero(&force);
    if (link->parent == 0) {
        BtlObj_GetNodeVelocity(obj, id, &tmp);
        tmp.w = 0x0p0f;
        Mtx_MulVec4(&tmp, &obj->pose.world, &tmp);
        Vec4_Scale(&tmp, &tmp, mult * rate);
        Vec4_Add(&vel, &vel, &tmp);
    }
    Vec4_Scale(&tmp, &obj->move, mult * rate);
    Vec4_Add(&vel, &vel, &tmp);
    len = Vec3_Length(&vel);
    if (0xad9c71p-13f / fps < len) {
        Vec4_SetZero(&vel);
    }
    Vec4_Sub(&pull, &pull, &vel);
    BtlStage_GetLightDir(&wind);
    len = Vec3_Length(&wind);
    if (eps < len) {
        force.x = wind.x / len * wind.w * rate;
        force.y = wind.y / len * wind.w * rate;
        force.z = wind.z / len * wind.w * rate;
        force.w = 0x0p0f;
    }
    up = link->parent;
    if (up == 0) {
        link->idle[0] = BObjChainA_WrapAngle(link->idle[0] + (speed + 0xccccccp-27f) * scale);
        link->idle[1] = BObjChainA_WrapAngle(link->idle[1] + (speed + 0xeb851ep-26f) * scale);
        link->idle[2] = BObjChainA_WrapAngle(link->idle[2] + (speed + 0x8a3d70p-25f) * scale);
    } else {
        link->idle[0] = BObjChainA_WrapAngle(up->idle[0] - 0xe66666p-24f);
        link->idle[1] = BObjChainA_WrapAngle(up->idle[1] - 0xe66666p-24f);
        link->idle[2] = BObjChainA_WrapAngle(up->idle[2] - 0xe66666p-24f);
    }
    idle = 0x0p0f;
    idle += Mathf_Sin(link->idle[0] + phase) * 0x800000p-25f + 0x800000p-25f;
    idle += Mathf_Sin(link->idle[1] + phase) * 0x800000p-26f + 0x800000p-26f;
    idle += Mathf_Sin(link->idle[2] + phase) * 0x800000p-26f + 0x800000p-26f;
    Vec4_Scale(&force, &force, idle);
    Vec4_Scale(&tmp, &vel, half * mult);
    Vec4_Sub(&force, &force, &tmp);
    Vec4_Add(&force, &force, &obj->push);
    Vec4_Scale(&tmp, &axis, obj->sway);
    tmp.w = 0x0p0f;
    Mtx_MulVec4(&tmp, &inv, &tmp);
    Vec4_Add(&force, &force, &tmp);
    Vec4_Set(&side, 0x800000p-23f, 0x0p0f, 0x0p0f, 0x0p0f);
    chest = BtlObj_GetNode(obj, 3);
    if (chest != 0) {
        Vec4_Copy(&side, (Vec4 * __ptr32 __uptr )chest->world.m[0]);
    }
    amount = Vec3_Length(&obj->move) * mult;
    amount += Vec3_Length(&obj->push) * 0xc00000p-22f;
    amount += obj->sway * 0xc00000p-22f;
    up = link->parent;
    if (up == 0) {
        link->swing[0] = BObjChainA_WrapAngle(link->swing[0] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xe66666p-24f) * scale);
        link->swing[1] = BObjChainA_WrapAngle(link->swing[1] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xb33333p-24f) * scale);
        link->swing[2] = BObjChainA_WrapAngle(link->swing[2] + amount * 0xccccccp-27f * (BtlObj_ChaosRand(obj) * 0x999999p-25f + 0xa66666p-23f) * scale);
    } else {
        link->swing[0] = BObjChainA_WrapAngle(up->swing[0] - 0xc90fdap-23f);
        link->swing[1] = BObjChainA_WrapAngle(up->swing[1] - 0xc90fdap-23f);
        link->swing[2] = BObjChainA_WrapAngle(up->swing[2] - 0xc90fdap-23f);
    }
    sum = 0x0p0f;
    sum += Mathf_Sin(link->swing[0]) * 0x800000p-24f;
    sum += Mathf_Sin(link->swing[1]) * 0x800000p-24f;
    k = amount * swing * 0xccccccp-27f;
    ang = sum * k;
    if (ang < -swingMax) {
        ang = -swingMax;
    }
    if (swingMax < ang) {
        ang = swingMax;
    }
    Vec3_RotateAxis(&force, &force, &side, ang);
    sum = 0x0p0f;
    sum += Mathf_Sin(link->swing[2]);
    ang = sum * k;
    if (ang < -swingMax) {
        ang = -swingMax;
    }
    if (swingMax < ang) {
        ang = swingMax;
    }
    Vec3_RotateY(&force, &force, ang);
    Vec4_Add(&pull, &pull, &force);
    Vec4_Lerp(&link->offset, &vel, &link->offset, damping);
    Vec4_Scale(&tmp, &link->offset, inertia);
    Vec4_Add(&pull, &pull, &tmp);
    pull.w = 0x0p0f;
    pull.y += gravity;
    Mtx_MulVec4(&pull, &inv, &pull);
    Vec4_Scale(&tmp, &axis, rest);
    Vec4_Add(&pull, &pull, &tmp);
    len = Vec3_Length(&pull);
    if (0xd1b717p-37f < len) {
        Vec4_Scale(&tmp, &pull, 0x800000p-23f / len);
        Quat_FromVectors(&target, &axis, &tmp, follow);
    } else {
        Quat_SetIdentity(&target);
    }
    if (0x0p0f < stiff) {
        k = 0x800000p-24f;
        t = Vec3_Length(&pull) * 0xccccccp-28f * stiff;
        ang = (0x800000p-23f - stiff) * k + t;
        if (ang < 0xccccccp-28f) {
            ang = 0xccccccp-28f;
        }
        if (k < ang) {
            ang = k;
        }
        Quat_Slerp(&rot, &prev, &target, ang);
    } else {
        Quat_Slerp(&rot, &prev, &target, 0x800000p-24f);
    }
    Quat_LimitAngle(&rot, &rot, limit);
    if (0x0p0f < hingeLimit) {
        switch (hinge) {
        case 0:
            side.x = 0x0p0f;
            side.y = axis.z;
            side.z = -axis.y;
            side.w = 0x0p0f;
            break;
        case 1:
            side.x = -axis.z;
            side.y = 0x0p0f;
            side.z = axis.x;
            side.w = 0x0p0f;
            break;
        case 2:
            side.x = axis.y;
            side.y = -axis.x;
            side.z = 0x0p0f;
            side.w = 0x0p0f;
            break;
        }
        sum = 0x0p0f;
        Quat_FromVectors(&twist, &side, (Vec4 * __ptr32 __uptr )&rot, 0x800000p-23f);
        angle = Quat_GetAngle(&twist);
        if (Vec3_Dot(&axis, (Vec4 * __ptr32 __uptr )&twist) < sum) {
            angle = -angle;
        }
        angle = BObjChainA_WrapAngle(angle + hingeOfs);
        t = 0xc90fdap-22f - hingeLimit;
        if (t < __builtin_fabsf(angle)) {
            if (!(sum < angle)) {
                t = -t;
            }
            angle = t - angle;
            sum = Mathf_Cos(angle);
            if (0x0p0f < sum) {
                Quat_FromAxisAngle(&fix, axis.x, axis.y, axis.z, angle);
                Quat_ConjugateBy(&rot, &rot, &fix);
                Quat_SlerpIdentity(&rot, &rot, sum);
            } else {
                Quat_SetIdentity(&rot);
            }
        }
    }
    Vec4_Copy((Vec4 * __ptr32 __uptr )&node->rot, (Vec4 * __ptr32 __uptr )&rot);
    Vec4_Copy((Vec4 * __ptr32 __uptr )&link->rot, (Vec4 * __ptr32 __uptr )&rot);
    node->flags &= ~1;
    Quat_ToMtx(&mtx, &rot);
    Mtx_Mul(out, parent, &mtx);
}



void BObjChainA_Build(BObj *obj) {
    BObjLink * __ptr32 __uptr stack[16];
    BObjChainA * __ptr32 __uptr work;
    BObjLink * __ptr32 __uptr link;
    BObjBound * __ptr32 __uptr bound;
    BObjChainParam * __ptr32 __uptr param;
    s32 depth;
    s32 slot;
    u8 id;
    s32 i;

    depth = 0;
    work = &obj->chainA;
    bound = obj->mdl.bounds;
    work->count = 0;
    {
        Vec4 * __ptr32 __uptr q = (Vec4 * __ptr32 __uptr )&work->links[0].rot;

        for (i = 0; i < 16; i++, q += 4) {
            *((s8 * __ptr32 __uptr )q + 0x20) = -1;
            ((q)->x = 0x0p0f, (q)->y = 0x0p0f, (q)->z = 0x0p0f, (q)->w = 0x800000p-23f);
        }
    }
    if (obj->mdl.chain != 0) {
        while (1) {
            BtlObj_GetNode(obj, bound->node);
            slot = -1;
            if (bound->node >= 0x47) {
                param = obj->mdl.chain;
                for (i = 0; i < 0x10; i++) {
                    if (param->nodeA[i] == bound->node) {
                        slot = i;
                        break;
                    }
                }
            }
            if (slot >= 0) {
                link = &work->links[work->count];
                link->slot = slot;
                id = bound->node;
                stack[depth] = link;
                link->node = id;
                link->depthA = depth;
                if (depth > 0) {
                    link->parent = stack[depth - 1];
                } else {
                    link->parent = 0;
                }
                work->count++;
                depth++;
                if (bound->pop != 0) {
                    depth -= bound->pop;
                    if (depth < 0) {
                        depth = 0;
                    }
                }
            }
            if (bound->last != 0) {
                break;
            }
            bound = (BObjBound * __ptr32 __uptr )((u8 * __ptr32 __uptr )bound + bound->next);
        }
    }
}


void BObjChainA_StepAll(BObj *obj) {
    Mtx44 frames[16];
    BObjNode * __ptr32 __uptr node;
    s32 i;
    s8 slot;
    s8 depth;
    s8 id;

    for (i = 0; i < obj->chainA.count; i++) {
        slot = obj->chainA.links[i].slot;
        depth = obj->chainA.links[i].depthA;
        id = obj->chainA.links[i].node;
        if (slot >= 0) {
            if (depth <= 0) {
                node = BtlObj_GetNode(obj, id);
                if (node != 0) {
                    BObjChainA_Step(obj, &obj->chainA.links[i], &node->parent, &frames[0]);
                }
            } else {
                BObjChainA_Step(obj, &obj->chainA.links[i], &frames[depth - 1], &frames[depth]);
            }
        }
    }
}
