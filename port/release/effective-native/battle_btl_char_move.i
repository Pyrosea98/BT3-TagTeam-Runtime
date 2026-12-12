# 1 "/src/src/battle/btl_char_move.c"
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
# 1 "/src/src/battle/btl_char_move.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_move.c" 2
# 1 "include/battle/btl_char_move.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_move.h" 2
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
# 6 "include/battle/btl_char_move.h" 2
# 35 "include/battle/btl_char_move.h"
typedef struct BtlMovePose {
                       Vec4 pos;
                       Vec4 rot;
                       Vec4 unk20;
                       Vec4 unk30;

                       Vec4 unk40;
                       Vec4 unk50;
                       Vec4 unk60;
                       Vec4 unk70;
                       Vec4 dir;
                       f32 pitch;
                       f32 yaw;
                       f32 speed;
                       f32 fallSpeed;
                       f32 unkA0;
                       f32 unkA4;
                       f32 unkA8;
                       f32 unkAC;
                       Vec4 unkB0;
                       Vec4 unkC0;
                       f32 unkD0;
                       f32 unkD4;
                       f32 unkD8;
                       f32 orbitNear;
                       f32 orbitFar;
                       u8 unkE4[0xF0 - 0xE4];
} BtlMovePose;


typedef struct BtlMoveChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 BtlMovePose pose;
                 BtlMovePose prev;
                 u8 unk1F0[0x4A0 - 0x1F0];
                 f32 camYaw;
                 u8 unk4A4[0xFB0 - 0x4A4];
                 s32 unkFB0;
                 u8 unkFB4[0xFE8 - 0xFB4];
                 s32 unkFE8;
                 u8 unkFEC[0x1068 - 0xFEC];
                 s32 unk1068;
                 s32 unk106C;
                 s32 unk1070;
                 s32 unk1074;
                 s32 unk1078;
                 s32 unk107C;
                 s32 unk1080;
                 u8 unk1084[0x1600 - 0x1084];
} BtlMoveChr;


typedef struct BtlMoveObjBody {
               Vec4 pos;
               f32 radius;
} BtlMoveObjBody;


typedef struct BtlMoveObj {
                 u8 unk0[0xFA0];
                 BtlMoveObjBody * __ptr32 __uptr unkFA0;
                 u8 unkFA4[0x1660 - 0xFA4];
                 u8 * __ptr32 __uptr work;
} BtlMoveObj;


typedef struct BtlMoveContact {
               Vec4 unk0;
               Vec4 normal;
} BtlMoveContact;


typedef struct BtlMoveSeg {
               Vec4 a;
               Vec4 b;
} BtlMoveSeg;


typedef struct BtlMoveBlastDef {
               u8 unk0[0x10];
               s16 ownerId;
               u8 unk12[0x18 - 0x12];
               s16 kind;
} BtlMoveBlastDef;

typedef struct BtlMoveBlastSrc {
              s32 ownerId;
              s32 unk4;
} BtlMoveBlastSrc;

typedef struct BtlMoveBlastRec {
               u8 unk0[0xC];
               s32 type;
               u8 unk10[0x10];
               Vec4 pos;
               Vec4 prevPos;
               u8 unk40[0x14];
               s32 unk54;
               u8 unk58[8];
               void * __ptr32 __uptr task;
               BtlMoveBlastSrc * __ptr32 __uptr src;
               BtlMoveBlastDef * __ptr32 __uptr def;
               u8 unk6C[0x190 - 0x6C];
} BtlMoveBlastRec;

typedef struct BtlMoveBlastList {
                 BtlMoveBlastRec rec[64];
                 s32 count;
} BtlMoveBlastList;
# 169 "include/battle/btl_char_move.h"
void BtlMove_UpdateAnimVoice(BtlMoveChr *chr);
void BtlMove_ResetAnimStep(BtlMoveChr *chr);
void BtlMove_UpdateAction(BtlMoveChr *chr);
s32 BtlMove_TestContact(BtlMoveChr *chr, s32 floor, f32 angle);
s32 BtlMove_IsHeadingIntoFloor(BtlMoveChr *chr, f32 angle);
s32 BtlMove_IsHeadingIntoWall(BtlMoveChr *chr, f32 angle);
s32 BtlMove_CanFireBlast(BtlMoveChr *chr, s32 mode, s32 *outCount);
s32 BtlMove_IsBlastIncoming(BtlMoveChr *chr, s32 a, s32 b, s32 c, f32 limit);
s32 BtlMove_CountOwnBeams(BtlMoveChr *chr);
s32 BtlMove_ClipToRadius(Vec4 *out, Vec4 *from, Vec4 *to, f32 radius);
void BtlMove_TurnYaw(BtlMoveChr *chr, s32 mode, f32 maxStep);
void BtlMove_TurnPitch(BtlMoveChr *chr, s32 mode, f32 maxStep);
void BtlMove_SteerAtOpponent(BtlMoveChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
void BtlMove_TurnModelYaw(BtlMoveChr *chr, f32 maxStep, f32 rate);
void BtlMove_SetHeading(BtlMoveChr *chr, f32 yaw, f32 pitch);
void BtlMove_TurnToPoint(BtlMoveChr *chr, Vec4 *target, f32 yawStep, f32 pitchStep);
void BtlMove_SetDirection(BtlMoveChr *chr, s32 mode);
void BtlMove_Advance(BtlMoveChr *chr, f32 speed, f32 accel);
void BtlMove_Step(BtlMoveChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
void BtlMove_WarpAheadOfOpponent(BtlMoveChr *chr, f32 lead);
void BtlMove_WarpBehindOpponent(BtlMoveChr *chr, f32 gap);
void BtlMove_WarpInFrontOfOpponent(BtlMoveChr *chr, f32 gap);
void BtlMove_SnapToOpponent(BtlMoveChr *chr);
s32 BtlMove_CircleOpponent(BtlMoveChr *chr, s32 side, s32 lead, f32 baseYaw, f32 speed);
void BtlMove_CalcApproachPoint(BtlMoveChr *chr, Vec4 *out, Vec4 *outTarget, f32 dist, f32 angle, f32 distScale, f32 lead);
void BtlMove_Fall(BtlMoveChr *chr);
void BtlMove_MoveVertical(BtlMoveChr *chr, f32 speed, f32 accel);
void BtlMove_BrakeVertical(BtlMoveChr *chr);
void BtlMove_ApplyGravity(BtlMoveChr *chr);
void BtlMove_SetLeanX(BtlMoveChr *chr, f32 v);
void BtlMove_SetLeanZ(BtlMoveChr *chr, f32 v);
s32 BtlMove_IsBlockedByOpponent(BtlMoveChr *chr);
void BtlMove_ClampToStage(BtlMoveChr *chr);
void BtlMove_RequestOrbit(BtlMoveChr *chr, f32 near, f32 far);
void BtlMove_ApplyOrbit(BtlMoveChr *chr);
s32 BtlMove_PushOut(BtlMoveChr *chr);
f32 BtlMove_CalcVerticalSpeed(f32 height, f32 extra);
void BtlMove_AimVerticalAtOpponent(BtlMoveChr *chr, s32 lead);
void BtlMove_BeginRiseToOpponent(BtlMoveChr *chr);
f32 BtlMove_CalcJumpSpeed(f32 height);
void BtlMove_SetImpulse(BtlMoveChr *chr, Vec4 *vel);
void BtlMove_SetImpulseDir(BtlMoveChr *chr, Vec4 *dir, f32 speed);
void BtlMove_SetImpulseYaw(BtlMoveChr *chr, f32 yaw, f32 speed);
void BtlMove_DeflectAtStageLimit(BtlMoveChr *chr, s32 back);
s32 BtlMove_ApplyImpulse(BtlMoveChr *chr);
void BtlMove_UpdateHoverOffset(BtlMoveChr *chr);
void BtlMove_UpdateDefenseTimers(BtlMoveChr *chr);
# 3 "/src/src/battle/btl_char_move.c" 2

# 1 "port/include/mod_big_deflect.h" 1




int Port_BigDeflectScan(int actor);
int Port_BigDeflectMatch(int actor, int owner);
void Port_BigDeflectReset(void);
void Port_BigDeflectClear(int actor);
# 5 "/src/src/battle/btl_char_move.c" 2
static int port_big_owner[16];
static unsigned int port_big_valid;
void Port_BigDeflectReset(void) { port_big_valid=0; }
void Port_BigDeflectClear(int actor) { if(actor>=0&&actor<16)port_big_valid&=~(1u<<actor); }
int Port_BigDeflectMatch(int actor,int owner) {
    if(actor<0||actor>=16||!(port_big_valid&(1u<<actor)))return 0;
    return port_big_owner[actor]==owner;
}
# 30 "/src/src/battle/btl_char_move.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_SetZero(Vec4 *dst);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern void Vec4_RotateEuler(Vec4 *dst, Vec4 *angles, Vec4 *src);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 Mathf_Asin(f32 a);
extern f32 Mathf_Acos(f32 a);

extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern f32 BtlUtil_ApproachF(f32 cur, f32 goal, f32 step);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_MinF(f32 a, f32 b);
extern f32 BtlUtil_MaxF(f32 a, f32 b);

extern s32 BtlChar_TestFlag(BtlMoveChr *chr, s32 flag);
extern void BtlChar_SetFlag(BtlMoveChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlMoveChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlMoveChr *chr, s32 flag);
extern BtlMovePose *BtlChar_GetPos(BtlMoveChr *chr);
extern BtlMoveObj *BtlChar_GetObj(BtlMoveChr *chr);
extern void BtlChar_PlayVoice(BtlMoveChr *chr, s32 kind);
extern s32 BtlInput_IsHeld(BtlMoveChr *chr, u32 mask);

extern s32 BtlAnim_TestAttr(BtlMoveChr *chr, u64 mask);
extern void BtlCharSnd_PlayStream(BtlMoveChr *chr, s32 id);
extern void BtlAnim_SetUnkC8C(BtlMoveChr *chr, f32 v);
extern void BtlAnim_SetStep(BtlMoveChr *chr, f32 v);
extern void BtlAnim_ApplyBlend(BtlMoveChr *chr);
extern void BtlAct_Update(BtlMoveChr *chr);
extern BtlMoveBlastList *EftHit_GetList(void);
extern s32 BtlParam_GetCount80(BtlMoveChr *chr);
extern s32 BtlParam_GetUnk82(BtlMoveChr *chr);
extern f32 BtlInput_GetStickX(BtlMoveChr *chr);
extern f32 BtlInput_GetStickY(BtlMoveChr *chr);
extern f32 BtlOpp_GetYaw(BtlMoveChr *chr);
extern void BtlOpp_GetTargetRot(BtlMoveChr *chr, Vec4 *out);
extern void BtlOpp_GetDelta(BtlMoveChr *chr, Vec4 *out);
extern void BtlOpp_GetPoseVec30(BtlMoveChr *chr, Vec4 *out);
extern f32 BtlOpp_GetHalfHeightDiff(BtlMoveChr *chr);
extern f32 BtlOpp_GetRadius(BtlMoveChr *chr);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern void BtlOpp_GetTargetPos(BtlMoveChr *chr, Vec4 *out);
extern void BtlOpp_GetVelocity(BtlMoveChr *chr, Vec4 *out);
extern void BtlOpp_GetObjVecFA0(BtlMoveChr *chr, Vec4 *out);
extern void BtlCharApi_GetBodyPos(s32 objId, Vec4 *out);
extern void BtlChar_SetUnk1310(BtlMoveChr *chr, Vec4 *v);
extern f32 BtlStage_GetInnerRadius(void);
extern f32 BtlStage_GetTop(void);
extern f32 BtlStage_GetBottom(void);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlOpp_GetHeight(BtlMoveChr *chr);
extern void BtlChar_GetSnapPos(BtlMoveChr *chr, Vec4 *out, s32 slot);
extern void BtlOpp_GetSnapPos(BtlMoveChr *chr, Vec4 *out, s32 slot);
extern void BtlChar_GetSnapDelta(BtlMoveChr *chr, Vec4 *out, s32 a, s32 b);
extern s32 BtlChars_IsTimeStopped(void);
extern s32 BtlInput_TestAction(BtlMoveChr *chr, s32 id, s32 arg);
extern f32 BtlMember_GetHealthRatio(BtlMoveChr *chr);
extern s32 BtlMember_HasAbility(BtlMoveChr *chr, s32 ability);
extern s32 BtlParam_GetFlags2(BtlMoveChr *chr);
extern s32 BtlChar_IsDead(BtlMoveChr *chr);
extern s32 BtlChar_IsFree(BtlMoveChr *chr);
extern s32 BtlChar_IsStage4Or27(void);
extern void ColSeg_Set(BtlMoveSeg *seg, Vec4 *a, Vec4 *b);
extern s32 StgCol_TraceSegment(BtlMoveSeg *seg);
extern void StgCol_GetHitPos(Vec4 *out);



void BtlMove_UpdateAnimVoice(BtlMoveChr *chr) {
    s32 kind = -1;

    if (BtlChar_TestFlag(chr, 0x12F)) {
        if (BtlAnim_TestAttr(chr, 0x8000)) {
            kind = 0xE;
        }
    }
    if (BtlChar_TestFlag(chr, 0x130)) {
        if (BtlAnim_TestAttr(chr, 0x8000)) {
            kind = 0x34;
        }
        if (BtlAnim_TestAttr(chr, 0x8000000000)) {
            kind = 0x35;
        }
        if (BtlAnim_TestAttr(chr, 0x20000)) {
            kind = 0x36;
        }
        if (BtlAnim_TestAttr(chr, 0x40000)) {
            BtlCharSnd_PlayStream(chr, 0x8D35);
        }
    }
    if (BtlChar_TestFlag(chr, 0x131)) {
        if (BtlAnim_TestAttr(chr, 0x8000008000)) {
            kind = 0x37;
        }
        if (BtlAnim_TestAttr(chr, 0x40000)) {
            BtlCharSnd_PlayStream(chr, 0x8D37);
        }
    }
    if (BtlChar_TestFlag(chr, 0x132)) {
        if (BtlAnim_TestAttr(chr, 0x10000)) {
            BtlCharSnd_PlayStream(chr, 0x8D42);
        }
    }
    if (BtlChar_TestFlag(chr, 0x133)) {
        if (BtlAnim_TestAttr(chr, 0x10000)) {
            BtlCharSnd_PlayStream(chr, 0x8D41);
        }
    }
    if (kind >= 0) {
        BtlChar_PlayVoice(chr, kind);
    }
}


void BtlMove_ResetAnimStep(BtlMoveChr *chr) {
    BtlAnim_SetUnkC8C(chr, 0x0p0f);
    BtlAnim_SetStep(chr, 0x800000p-22f);
}



void BtlMove_UpdateAction(BtlMoveChr *chr) {
    BtlMove_ResetAnimStep(chr);
    BtlAct_Update(chr);
    BtlAnim_ApplyBlend(chr);
}





s32 BtlMove_TestContact(BtlMoveChr *chr, s32 floor, f32 angle) {
    Vec4 n;
    BtlMoveObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlMoveContact * __ptr32 __uptr hit = (BtlMoveContact * __ptr32 __uptr )(obj->work + 0x18060);
    s32 i;

    for (i = 0; i < 2; i++) {
        s32 found = 0;
        f32 d;

        switch (i) {
        case 0:
            if (BtlChar_TestFlag(chr, 0xF)) {
                found = 1;
                ({ __auto_type __r2l1 = (&BtlChar_GetPos(chr)->unkC0); __auto_type __r2l2 = (&n); Vec4_Copy(__r2l2, __r2l1); });
            }
            break;
        case 1:
            if (BtlChar_TestFlag(chr, 0x1F) && !BtlChar_TestFlag(chr, 0x20)) {
                found = 1;
                Vec4_Copy(&n, &hit->normal);
            }
            break;
        }
        if (found) {
            if (n.y > (-0xb4fdf3p-24f)) {
                if (floor == 1) {
                    continue;
                }
            } else {
                if (floor == 0) {
                    continue;
                }
            }
            if (angle == (-0xc90fdap-21f)) {
                return 1;
            }
            d = -Vec3_Dot(&n, &pose->dir);
            if (Mathf_Cos(angle) < d) {
                return 1;
            }
        }
    }
    return 0;
}


s32 BtlMove_IsHeadingIntoFloor(BtlMoveChr *chr, f32 angle) {
    return BtlMove_TestContact(chr, 1, angle);
}


s32 BtlMove_IsHeadingIntoWall(BtlMoveChr *chr, f32 angle) {
    return BtlMove_TestContact(chr, 0, angle);
}



s32 BtlMove_CanFireBlast(BtlMoveChr *chr, s32 mode, s32 *outCount) {
    s32 n = 0;
    BtlMoveBlastList * __ptr32 __uptr list = EftHit_GetList();
    s32 i;

    for (i = 0; i < list->count; i++) {
        BtlMoveBlastRec * __ptr32 __uptr rec = &list->rec[i];
        BtlMoveBlastDef * __ptr32 __uptr def;

        if (rec->type != 0) {
            continue;
        }
        def = rec->def;
        if (def == 0) {
            continue;
        }
        if (def->ownerId != chr->objId) {
            continue;
        }
        if (rec->unk54 == 1) {
            continue;
        }
        switch (def->kind) {
        case 0:
        case 4:
        case 8:
            if (mode == 0) {
                n++;
            }
            break;
        default:
            if (mode == 1) {
                n++;
            }
            break;
        }
    }
    if (outCount != 0) {
        *outCount = n;
    }
    switch (mode) {
    case 0:
        if (n < BtlParam_GetCount80(chr)) {
            return 1;
        }
        break;
    case 1:
        if (n < BtlParam_GetUnk82(chr)) {
            return 1;
        }
        break;
    }
    return 0;
}



s32 BtlMove_IsBlastIncoming(BtlMoveChr *chr, s32 a, s32 b, s32 c, f32 limit) {
    Vec4 step;
    Vec4 d;
    BtlMoveBlastList * __ptr32 __uptr list = EftHit_GetList();
    s32 i;

    for (i = 0; i < list->count; i++) {
        BtlMoveBlastRec * __ptr32 __uptr rec = &list->rec[i];
        f32 dist;
        f32 speed;

        if (rec->unk54 == 1) {
            continue;
        }
        if (rec->type == 0) {
            if (rec->def == 0) {
                continue;
            }
            switch (rec->def->kind) {
            case 0:
            case 4:
            case 8:
                if (!a) {
                    continue;
                }
                break;
            default:
                if (!b) {
                    continue;
                }
                break;
            }
        } else {
            if (rec->src == 0) {
                continue;
            }
            switch (rec->src->unk4) {
            case 0:
            case 1:
                continue;
            default:
                if (!c) {
                    continue;
                }
                break;
            }
        }
        Vec4_Sub(&step, &rec->pos, &rec->prevPos);
        ({ __auto_type __r2l3 = (&rec->pos); __auto_type __r2l4 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l5 = (&d); Vec4_Sub(__r2l5, __r2l4, __r2l3); });
        if (Vec3_Dot(&d, &step) < 0x0p0f) {
            continue;
        }
        dist = Vec3_Length(&d);
        speed = Vec3_Length(&step);
        if (speed < 0x83126ep-33f) {
            continue;
        }
        if (limit < dist / speed) {
            continue;
        }
        return 1;
    }
    return 0;
}


int Port_BigDeflectScan(int actor) {
    extern int Port_BloodReviewEnabled(int);
    extern BtlMoveChr *BtlChar_Get(s32);
    extern int Port_PowerArmorTier(int,int);
    extern int BtlMember_HasBlast(BtlMoveChr*,int);
    BtlMoveChr * __ptr32 __uptr chr;BtlMoveBlastList * __ptr32 __uptr list;int i;
    if(actor<0||actor>=16||!Port_BloodReviewEnabled(1))return 0;
    port_big_valid&=~(1u<<actor);
    chr=BtlChar_Get(actor);if(!chr||!BtlMember_HasBlast(chr,300000))return 0;
    list=EftHit_GetList();if(!list)return 0;
    for(i=0;i<list->count&&i<64;i++) {
        BtlMoveBlastRec * __ptr32 __uptr rec=&list->rec[i];Vec4 step,d;float speed,dist;int owner,tier;
        extern int Port_BigBeamReady(void*),Port_IsEnemy(int,int);


        if(rec->type!=1||!rec->src||rec->src->unk4<2||rec->src->unk4>4||!Port_BigBeamReady(rec->task))continue;
        owner=rec->src->ownerId;if(owner<0||owner>=16||owner==actor||!Port_IsEnemy(owner,actor))continue;
        tier=Port_PowerArmorTier(owner,actor);if(tier<1)continue;
        Vec4_Sub(&step,&rec->pos,&rec->prevPos);
        ({ __auto_type __r2l6 = (&rec->pos); __auto_type __r2l7 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l8 = (&d); Vec4_Sub(__r2l8, __r2l7, __r2l6); });
        speed=Vec3_Length(&step);dist=Vec3_Length(&d);
        if(speed<0x83126ep-33f||Vec3_Dot(&d,&step)<=0||dist/speed>0xf00000p-19f)continue;
        port_big_owner[actor]=owner;port_big_valid|=1u<<actor;return tier;
    }
    return 0;
}



s32 BtlMove_CountOwnBeams(BtlMoveChr *chr) {
    BtlMoveBlastList * __ptr32 __uptr list = EftHit_GetList();
    s32 n = 0;
    s32 i;

    for (i = 0; i < list->count; i++) {
        BtlMoveBlastRec * __ptr32 __uptr rec = &list->rec[i];

        if (rec->type == 1 && rec->src != 0 && rec->src->ownerId == chr->objId) {
            n++;
        }
    }
    return n;
}



s32 BtlMove_ClipToRadius(Vec4 *out, Vec4 *from, Vec4 *to, f32 radius) {
    Vec4 p;
    Vec4 q;
    Vec4 d;
    f32 a;
    f32 b;
    f32 c;
    f32 disc;
    f32 t;

    Vec4_Copy(&p, from);
    Vec4_Copy(&q, to);
    q.y = 0x0p0f;
    p.y = 0x0p0f;
    Vec4_Sub(&d, &q, &p);
    a = Vec3_Dot(&d, &d);
    b = 0x800000p-22f * Vec3_Dot(&p, &d);
    c = Vec3_Dot(&p, &p) - radius * radius;
    disc = b * b - a * 0x800000p-21f * c;
    if (disc < 0x0p0f) {
        return 0;
    }
    if (a < 0x83126ep-33f) {
        return 0;
    }
    t = (Port_sqrtf(disc) - b) / (a + a);
    if (t < 0x0p0f || t > 0x800000p-23f) {
        return 0;
    }
    Vec4_Lerp(out, to, from, t);
    return 1;
}




void BtlMove_TurnYaw(BtlMoveChr *chr, s32 mode, f32 maxStep) {
    Vec4 rot;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 target = pose->yaw;
    f32 d;

    switch (mode) {
    case 0:
        if (BtlInput_IsHeld(chr, 0xF0)) {
            f32 x = BtlInput_GetStickX(chr);
            f32 y = BtlInput_GetStickY(chr);
            f32 cam = chr->camYaw;

            target = BtlUtil_WrapAngle(Port_atan2f(x, -y) + cam);
        }
        break;
    case 1:
        target = BtlUtil_WrapAngle(pose->yaw + maxStep * BtlInput_GetStickX(chr));
        break;
    case 2:
    case 4:
        if (BtlChar_TestFlag(chr, 5)) {
            target = BtlOpp_GetYaw(chr);
        }
        break;
    case 3:
        if (BtlChar_TestFlag(chr, 5)) {
            target = BtlUtil_WrapAngle(BtlOpp_GetYaw(chr) + 0xc90fdap-22f);
        }
        break;
    case 9:
        BtlOpp_GetTargetRot(chr, &rot);
        target = rot.y;
        break;
    case 7:
        target = Port_atan2f(-pose->pos.x, -pose->pos.z);
        break;
    case 8:
        target = Port_atan2f(pose->pos.x, pose->pos.z);
        break;
    }
    d = BtlUtil_WrapAngle(target - pose->yaw);
    if (d < -maxStep) {
        d = -maxStep;
    }
    if (d > maxStep) {
        d = maxStep;
    }
    pose->yaw = BtlUtil_WrapAngle(pose->yaw + d);
    pose->unkD4 = 0x0p0f;
}




void BtlMove_TurnPitch(BtlMoveChr *chr, s32 mode, f32 maxStep) {
    Vec4 to;
    Vec4 vel;
    Vec4 oppVel;
    Vec4 n;
    Vec4 nOpp;
    Vec4 nTo;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 target = pose->pitch;
    f32 d;

    switch (mode) {
    case 0:
        target = ({ __auto_type __r2l9 = (0xc7c82bp-23f); __auto_type __r2l10 = ((-0xc7c82bp-23f)); __auto_type __r2l11 = (pose->pitch - maxStep * BtlInput_GetStickY(chr)); BtlUtil_ClampF(__r2l11, __r2l10, __r2l9); });
        break;
    case 5:
        target = 0x0p0f;
        break;
    case 1:
    case 2:
    case 3:
    case 4:
        if (BtlChar_TestFlag(chr, 5)) {
            f32 eps;
            f32 speed;
            f32 oppSpeed;

            BtlOpp_GetDelta(chr, &to);
            to.y += BtlOpp_GetHalfHeightDiff(chr);
            if (mode == 4) {
                f32 len = Vec3_Length(&to);

                if (len < 0xc80000p-18f) {
                    to.y *= len / 0xc80000p-18f;
                }
            }
            if (mode == 3) {
                to.y += to.y;
            }
            eps = 0xa3d70ap-30f;
            ({ __auto_type __r2l12 = (&BtlChar_GetPos(chr)->unk30); __auto_type __r2l13 = (&vel); Vec4_Copy(__r2l13, __r2l12); });
            BtlOpp_GetPoseVec30(chr, &oppVel);
            speed = Vec3_Length(&vel);
            oppSpeed = Vec3_Length(&oppVel);
            if (eps < speed && eps < oppSpeed) {
                f32 dist;
                f32 closing;

                Vec3_Normalize(&n, &vel);
                Vec3_Normalize(&nOpp, &oppVel);
                Vec3_Normalize(&nTo, &to);
                dist = Vec3_Length(&to);
                dist -= (0x800000p-23f - __builtin_fabsf(nTo.y)) * BtlCharApi_GetRadius(chr->objId);
                dist -= (0x800000p-23f - __builtin_fabsf(nTo.y)) * BtlOpp_GetRadius(chr);
                if (dist < 0x0p0f) {
                    dist = 0x0p0f;
                }
                closing = speed - oppSpeed * Vec3_Dot(&n, &nOpp);
                if (eps < closing) {
                    f32 t = dist / closing;

                    if (t < 0x800000p-23f) {
                        to.y *= t;
                    }
                }
            }
            Vec3_Normalize(&n, &to);
            if (n.y < (-0x800000p-23f)) {
                n.y = (-0x800000p-23f);
            }
            if (n.y > 0x800000p-23f) {
                n.y = 0x800000p-23f;
            }
            target = -Mathf_Asin(n.y);
            if (mode == 2) {
                f32 k = -BtlInput_GetStickY(chr);

                if (k < 0x0p0f) {
                    k = 0x0p0f;
                }
                target *= k;
            }
        }
        break;
    case 6:
        break;
    }
    d = BtlUtil_WrapAngle(target - pose->pitch);
    if (d < -maxStep) {
        d = -maxStep;
    }
    if (d > maxStep) {
        d = maxStep;
    }
    pose->pitch = BtlUtil_WrapAngle(pose->pitch + d);
    pose->unkD8 = 0x0p0f;
}




void BtlMove_SteerAtOpponent(BtlMoveChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep) {
    Vec4 to;
    Vec4 vel;
    Vec4 oppVel;
    Vec4 n;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 dist;
    f32 speed;
    f32 oppSpeed;
    f32 t;
    f32 k;
    f32 k2;
    f32 goal2;
    f32 cur;
    f32 diff;
    f32 goal;
    f32 base;
    f32 step;

    if (!BtlChar_TestFlag(chr, 5)) {
        BtlMove_TurnYaw(chr, 6, maxStep);
        BtlMove_TurnPitch(chr, 6, maxStep);
        return;
    }
    BtlOpp_GetDelta(chr, &to);
    to.y += BtlOpp_GetHalfHeightDiff(chr);
    dist = Vec3_Length(&to);
    dist -= BtlCharApi_GetRadius(chr->objId) * 0x800000p-24f;
    dist -= BtlOpp_GetRadius(chr) * 0x800000p-24f;
    if (dist < 0x0p0f) {
        dist = 0x0p0f;
    }
    Vec4_Copy(&vel, &pose->unk30);
    BtlOpp_GetPoseVec30(chr, &oppVel);
    speed = Vec3_Length(&vel);
    oppSpeed = Vec3_Length(&oppVel);
    if (0x83126ep-33f < speed && 0x83126ep-33f < oppSpeed) {
        closeSpeed -= oppSpeed * (Vec3_Dot(&vel, &oppVel) / (speed * oppSpeed));
    }
    t = 0xf42400p-4f;
    if (0x83126ep-33f < closeSpeed) {
        t = dist / closeSpeed;
    }
    if (0x800000p-22f < t) {
        k = 0x800000p-23f;
    } else {
        k = t * 0x800000p-24f;
    }
    goal = ({ __auto_type __r2l14 = (yawMax); __auto_type __r2l15 = (-yawMax); __auto_type __r2l16 = (k * 0xc90fdap-23f * BtlInput_GetStickX(chr)); BtlUtil_ClampF(__r2l16, __r2l15, __r2l14); });
    diff = goal - pose->unkD4;
    pose->unkD4 = ({ __auto_type __r2l69 = (({ __auto_type __r2l17 = (yawAccel); __auto_type __r2l18 = (__builtin_fabsf(diff)); BtlUtil_MinF(__r2l18, __r2l17); })); __auto_type __r2l70 = (goal); __auto_type __r2l71 = (pose->unkD4); BtlUtil_ApproachF(__r2l71, __r2l70, __r2l69); });
    goal = BtlUtil_WrapAngle(Port_atan2f(to.x, to.z) + pose->unkD4);
    pose->yaw = BtlUtil_WrapAngle(pose->yaw + ({ __auto_type __r2l19 = (maxStep); __auto_type __r2l20 = (-maxStep); __auto_type __r2l21 = (BtlUtil_WrapAngle(goal - pose->yaw)); BtlUtil_ClampF(__r2l21, __r2l20, __r2l19); }));
    if (0x800000p-22f < t) {
        k2 = 0x800000p-23f;
    } else {
        k2 = t * 0x800000p-24f;
    }
    Vec4_Copy(&n, &to);
    Vec3_Normalize(&n, &n);
    n.y = BtlUtil_ClampF(n.y, (-0x800000p-23f), 0x800000p-23f);
    base = -Mathf_Asin(n.y);
    goal2 = ({ __auto_type __r2l22 = (pitchMax); __auto_type __r2l23 = (-pitchMax); __auto_type __r2l24 = (-k2 * 0xc90fdap-23f * BtlInput_GetStickY(chr)); BtlUtil_ClampF(__r2l24, __r2l23, __r2l22); });
    cur = pose->unkD8;
    diff = goal2 - cur;
    step = __builtin_fabsf(diff);
    if (pitchAccel < step) {
        step = pitchAccel;
    }
    pose->unkD8 = BtlUtil_ApproachF(cur, goal2, step);
    goal2 = BtlUtil_WrapAngle(base + pose->unkD8);
    pose->pitch = BtlUtil_WrapAngle(pose->pitch + ({ __auto_type __r2l25 = (maxStep); __auto_type __r2l26 = (-maxStep); __auto_type __r2l27 = (BtlUtil_WrapAngle(goal2 - pose->pitch)); BtlUtil_ClampF(__r2l27, __r2l26, __r2l25); }));
    if (t < 0x800000p-23f) {
        pose->pitch = pose->pitch * t;
    }
}


void BtlMove_TurnModelYaw(BtlMoveChr *chr, f32 maxStep, f32 rate) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 d = BtlUtil_WrapAngle(pose->yaw - pose->rot.y);
    f32 step = __builtin_fabsf(d) * rate;

    if (step < 0x80adfbp-28f) {
        step = 0x80adfbp-28f;
    }
    if (maxStep < step) {
        step = maxStep;
    }
    if (d < -step) {
        pose->rot.y = BtlUtil_WrapAngle(pose->rot.y - step);
    } else if (step < d) {
        pose->rot.y = BtlUtil_WrapAngle(pose->rot.y + step);
    } else {
        pose->rot.y = pose->yaw;
    }
}


void BtlMove_SetHeading(BtlMoveChr *chr, f32 yaw, f32 pitch) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    pose->yaw = yaw;
    pose->rot.y = yaw;
    pose->pitch = pitch;
}


void BtlMove_TurnToPoint(BtlMoveChr *chr, Vec4 *target, f32 yawStep, f32 pitchStep) {
    Vec4 d;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 eps;
    f32 ang;
    f32 pitch;

    Vec4_Sub(&d, target, &pose->pos);
    eps = 0x83126ep-33f;
    if (eps < Vec3_Length(&d)) {
        Vec3_Normalize(&d, &d);
    }
    ang = 0x0p0f;
    if (eps < __builtin_fabsf(d.x) || eps < __builtin_fabsf(d.z)) {
        ang = Port_atan2f(d.x, d.z);
    }
    pose->yaw = BtlUtil_WrapAngle(pose->yaw + ({ __auto_type __r2l28 = (yawStep); __auto_type __r2l29 = (-yawStep); __auto_type __r2l30 = (BtlUtil_WrapAngle(ang - pose->yaw)); BtlUtil_ClampF(__r2l30, __r2l29, __r2l28); }));
    if (d.y < (-0x800000p-23f)) {
        d.y = (-0x800000p-23f);
    }
    if (d.y > 0x800000p-23f) {
        d.y = 0x800000p-23f;
    }
    pitch = -Mathf_Asin(d.y);
    pose->pitch = BtlUtil_WrapAngle(pose->pitch + ({ __auto_type __r2l31 = (pitchStep); __auto_type __r2l32 = (-pitchStep); __auto_type __r2l33 = (BtlUtil_WrapAngle(pitch - pose->pitch)); BtlUtil_ClampF(__r2l33, __r2l32, __r2l31); }));
    pose->unkD4 = 0x0p0f;
    pose->unkD8 = 0x0p0f;
}




void BtlMove_SetDirection(BtlMoveChr *chr, s32 mode) {
    Vec4 v;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    Vec4 * __ptr32 __uptr dir = &pose->dir;
    f32 c;
    f32 s;
    f32 cp;
    f32 sp;

    if (Vec3_Length(dir) < 0x83126ep-33f) {
        dir->x = Mathf_Sin(pose->yaw);
        pose->dir.y = 0x0p0f;
        pose->dir.z = Mathf_Cos(pose->yaw);
    }
    switch (mode) {
    case 0:
    case 1:
        if (BtlInput_IsHeld(chr, 0xF0)) {
            f32 x = BtlInput_GetStickX(chr);
            f32 y = -BtlInput_GetStickY(chr);
            f32 a = -chr->camYaw;

            c = Mathf_Cos(a);
            s = Mathf_Sin(a);
            if (mode == 1) {
                cp = Mathf_Cos(pose->pitch);
                sp = Mathf_Sin(pose->pitch);
            } else {
                cp = 0x800000p-23f;
                sp = 0x0p0f;
            }
            v.x = cp * (x * c - y * s);
            v.y = -sp;
            v.z = cp * (x * s + y * c);
        } else {
            Vec4_Copy(&v, dir);
        }
        break;
    case 2:
        c = Mathf_Cos(pose->yaw);
        s = Mathf_Sin(pose->yaw);
        v.x = s;
        v.z = c;
        v.y = 0x0p0f;
        break;
    case 3:
        cp = Mathf_Cos(pose->pitch);
        sp = Mathf_Sin(pose->pitch);
        c = Mathf_Cos(pose->yaw);
        s = Mathf_Sin(pose->yaw);
        v.x = cp * s;
        v.y = -sp;
        v.z = cp * c;
        break;
    case 4:
        c = Mathf_Cos(pose->yaw);
        s = Mathf_Sin(pose->yaw);
        v.x = -s;
        v.y = 0x0p0f;
        v.z = -c;
        break;
    case 5:
        cp = Mathf_Cos(pose->pitch);
        sp = Mathf_Sin(pose->pitch);
        c = Mathf_Cos(pose->yaw);
        s = Mathf_Sin(pose->yaw);
        v.x = -cp * s;
        v.y = sp;
        v.z = -cp * c;
        break;
    case 6:
        v.x = pose->dir.x;
        v.y = 0x0p0f;
        v.z = pose->dir.z;
        break;
    case 7:
        v.x = pose->dir.x;
        v.y = pose->dir.y;
        v.z = pose->dir.z;
        break;
    }
    Vec3_Normalize(dir, &v);
    pose->dir.w = 0x0p0f;
}


void BtlMove_Advance(BtlMoveChr *chr, f32 speed, f32 accel) {
    Vec4 step;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    pose->speed = BtlUtil_ApproachF(pose->speed, speed, accel);
    Vec4_Scale(&step, &pose->dir, pose->speed);
    Vec4_Add(&pose->pos, &pose->pos, &step);
    pose->pos.w = 0x800000p-23f;
}



void BtlMove_Step(BtlMoveChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel) {
    BtlMove_TurnYaw(chr, yawMode, 0xc90fdap-22f);
    BtlMove_TurnPitch(chr, pitchMode, 0xc90fdap-22f);
    BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
    BtlMove_SetDirection(chr, dirMode);
    BtlMove_Advance(chr, speed, accel);
}


void BtlMove_WarpAheadOfOpponent(BtlMoveChr *chr, f32 lead) {
    Vec4 opp;
    Vec4 oppVel;
    Vec4 old;
    Vec4 ofs;
    Vec4 rot;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (BtlChar_TestFlag(chr, 5)) {
        f32 min;
        f32 rad;
        f32 len;
        f32 lim;

        Vec4_Copy(&old, &pose->pos);
        min = 0x9425ecp-21f;
        BtlOpp_GetTargetPos(chr, &opp);
        opp.y += BtlOpp_GetHalfHeightDiff(chr);
        BtlOpp_GetPoseVec30(chr, &oppVel);
        if (Vec3_Length(&oppVel) < min) {
            BtlOpp_GetTargetRot(chr, &rot);
            oppVel.x = -Mathf_Sin(rot.y) * min;
            oppVel.y = 0x0p0f;
            oppVel.z = -Mathf_Cos(rot.y) * min;
            oppVel.w = 0x0p0f;
        }
        Vec4_Scale(&ofs, &oppVel, lead);
        Vec4_Add(&opp, &opp, &ofs);
        Vec4_Copy(&ofs, &oppVel);
        rad = BtlCharApi_GetRadius(chr->objId) + BtlOpp_GetRadius(chr);
        len = BtlUtil_LengthXZ(&ofs);
        if (0xd1b717p-37f < len) {
            len = rad / len;
            ofs.x *= len;
            ofs.z *= len;
        }
        Vec4_Add(&pose->pos, &opp, &ofs);
        rad = BtlChar_GetObj(chr)->unkFA0->radius;
        rad = BtlStage_GetInnerRadius() - rad;
        lim = BtlUtil_LengthXZ(&pose->pos);
        if (rad < lim) {
            Vec4_Scale(&pose->pos, &pose->pos, rad / lim);
        }
    }
}


void BtlMove_WarpBehindOpponent(BtlMoveChr *chr, f32 gap) {
    Vec4 opp;
    Vec4 rot;
    Vec4 vel;
    Vec4 ofs;

    if (BtlChar_TestFlag(chr, 5)) {
        f32 d;

        BtlOpp_GetTargetPos(chr, &opp);
        BtlOpp_GetTargetRot(chr, &rot);
        BtlOpp_GetPoseVec30(chr, &vel);
        Vec4_Add(&opp, &opp, &vel);
        d = BtlCharApi_GetRadius(chr->objId) + BtlOpp_GetRadius(chr);
        d += gap;
        ofs.x = -Mathf_Sin(rot.y) * d;
        ofs.y = 0x0p0f;
        ofs.z = -Mathf_Cos(rot.y) * d;
        ofs.w = 0x0p0f;
        ({ __auto_type __r2l34 = (&ofs); __auto_type __r2l35 = (&opp); __auto_type __r2l36 = (&BtlChar_GetPos(chr)->pos); Vec4_Add(__r2l36, __r2l35, __r2l34); });
    }
}


void BtlMove_WarpInFrontOfOpponent(BtlMoveChr *chr, f32 gap) {
    Vec4 opp;
    Vec4 rot;
    Vec4 vel;
    Vec4 ofs;

    if (BtlChar_TestFlag(chr, 5)) {
        f32 d;

        BtlOpp_GetTargetPos(chr, &opp);
        BtlOpp_GetTargetRot(chr, &rot);
        BtlOpp_GetPoseVec30(chr, &vel);
        Vec4_Add(&opp, &opp, &vel);
        d = BtlCharApi_GetRadius(chr->objId) + BtlOpp_GetRadius(chr);
        d += gap;
        ofs.x = Mathf_Sin(rot.y) * d;
        ofs.y = 0x0p0f;
        ofs.z = Mathf_Cos(rot.y) * d;
        ofs.w = 0x0p0f;
        ({ __auto_type __r2l37 = (&ofs); __auto_type __r2l38 = (&opp); __auto_type __r2l39 = (&BtlChar_GetPos(chr)->pos); Vec4_Add(__r2l39, __r2l38, __r2l37); });
    }
}



void BtlMove_SnapToOpponent(BtlMoveChr *chr) {
    Vec4 own;
    Vec4 opp;
    Vec4 d;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    BtlCharApi_GetBodyPos(chr->objId, &own);
    BtlOpp_GetObjVecFA0(chr, &opp);
    Vec4_Sub(&d, &opp, &own);
    Vec4_Add(&pose->pos, &pose->pos, &d);
    pose->speed = 0x0p0f;
    pose->fallSpeed = 0x0p0f;
    Vec4_SetZero(&pose->unk70);
    BtlChar_SetUnk1310(chr, &opp);
    BtlChar_SetFlag(chr, 0x3F);
    BtlChar_SetFlag(chr, 0x24);
}



s32 BtlMove_CircleOpponent(BtlMoveChr *chr, s32 side, s32 lead, f32 baseYaw, f32 speed) {
    Vec4 tgt;
    Vec4 opp;
    Vec4 d;
    Vec4 oppVel;
    Vec4 hit;
    Vec4 step;
    s32 ret = 0;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 radius;
    f32 diff;
    f32 scale;
    f32 t;
    f32 a;

    BtlOpp_GetTargetPos(chr, &opp);
    opp.y += BtlOpp_GetHalfHeightDiff(chr);
    radius = 0xc80000p-16f;
    diff = 0x0p0f;
    Vec4_Sub(&d, &opp, &pose->pos);
    if (0xa3d70ap-30f < __builtin_fabsf(d.x) || 0xa3d70ap-30f < __builtin_fabsf(d.z)) {
        diff = BtlUtil_WrapAngle(baseYaw - Port_atan2f(d.x, d.z));
    }
    diff = __builtin_fabsf(diff);
    scale = 0x800000p-23f;
    if (diff < 0xc90fdap-23f) {
        scale = 0x0p0f;
        if (0xa0d97ap-25f < diff) {
            scale = Mathf_Sin(diff - 0xa0d97ap-25f);
        }
    }
    t = radius * diff / speed;
    if (lead) {
        BtlOpp_GetVelocity(chr, &oppVel);
        if (0xbda12ep-27f < BtlUtil_LengthXZ(&oppVel)) {
            f32 k = (__builtin_fabsf(BtlUtil_WrapAngle(baseYaw - Port_atan2f(oppVel.x, oppVel.z))) - 0xc90fdap-23f) / 0xc90fdap-23f;

            if (0x0p0f < k) {
                Vec4_Scale(&oppVel, &oppVel, t * k);
                Vec4_Add(&opp, &opp, &oppVel);
            }
        }
    }
    if (side == 0) {
        diff = -diff;
    }
    a = BtlUtil_WrapAngle(diff * 0x800000p-24f + BtlUtil_WrapAngle(baseYaw + 0xc90fdap-22f));
    tgt.x = Mathf_Sin(a) * radius * scale;
    tgt.y = 0x0p0f;
    tgt.z = Mathf_Cos(a) * radius * scale;
    Vec4_Add(&tgt, &tgt, &opp);
    if (({ __auto_type __r2l40 = (BtlStage_GetInnerRadius()); __auto_type __r2l41 = (&tgt); __auto_type __r2l42 = (&opp); __auto_type __r2l43 = (&hit); BtlMove_ClipToRadius(__r2l43, __r2l42, __r2l41, __r2l40); })) {
        Vec4_Copy(&tgt, &hit);
    }
    BtlMove_TurnToPoint(chr, &tgt, 0xc90fdap-22f, 0xc90fdap-22f);
    BtlMove_TurnModelYaw(chr, 0xc90fdap-23f, 0x800000p-24f);
    BtlMove_SetDirection(chr, 3);
    pose->speed = speed;
    Vec4_Sub(&hit, &tgt, &pose->pos);
    a = ({ __auto_type __r2l44 = (0x0p0f); __auto_type __r2l45 = (Vec3_Dot(&hit, &pose->dir)); BtlUtil_MaxF(__r2l45, __r2l44); });
    if (a < pose->speed) {
        pose->speed = a;
        ret = 1;
    }
    Vec4_Scale(&step, &pose->dir, pose->speed);
    Vec4_Add(&pose->pos, &pose->pos, &step);
    pose->pos.w = 0x800000p-23f;
    return ret;
}




void BtlMove_CalcApproachPoint(BtlMoveChr *chr, Vec4 *out, Vec4 *outTarget, f32 dist, f32 angle, f32 distScale, f32 lead) {
    Vec4 opp;
    Vec4 tgt;
    Vec4 vel;
    Vec4 d;
    BtlMoveSeg seg;
    Vec4 hit;
    Vec4 e;
    f32 scale;
    f32 oppScale;
    f32 top;
    f32 bottom;
    f32 len;

    BtlOpp_GetTargetPos(chr, &opp);
    BtlOpp_GetVelocity(chr, &vel);
    Vec4_Scale(&vel, &vel, lead);
    Vec4_Add(&tgt, &opp, &vel);
    scale = BtlCharApi_GetHeight(chr->objId);
    oppScale = BtlOpp_GetHeight(chr);
    tgt.y += BtlOpp_GetHalfHeightDiff(chr);
    ColSeg_Set(&seg, &opp, &tgt);
    if (StgCol_TraceSegment(&seg)) {
        f32 len3;
        f32 lenXZ;

        StgCol_GetHitPos(&hit);
        Vec4_Sub(&e, &tgt, &hit);
        len3 = Vec3_Length(&e);
        lenXZ = BtlUtil_LengthXZ(&e);
        if (0x83126ep-33f < lenXZ) {
            lenXZ = len3 / lenXZ;
            tgt.x = hit.x + e.x * lenXZ;
            tgt.z = hit.z + e.z * lenXZ;
        }
        tgt.y = hit.y;
    }
    top = BtlStage_GetTop() + oppScale * 0x800000p-24f;
    if (tgt.y < top) {
        tgt.y = top;
    }
    bottom = BtlStage_GetBottom() + oppScale * 0x800000p-24f;
    if (bottom < tgt.y) {
        f32 len3;
        f32 lenXZ;

        Vec4_Sub(&hit, &tgt, &opp);
        len3 = Vec3_Length(&hit);
        lenXZ = BtlUtil_LengthXZ(&hit);
        if (0x83126ep-33f < lenXZ) {
            f32 k = hit.y;

            if (0x83126ep-33f < __builtin_fabsf(k)) {
                k = (tgt.y - bottom) / k;
                if (0x0p0f < k) {
                    f32 m = (lenXZ * (0x800000p-23f - k) + len3 * k) / lenXZ;

                    hit.x *= m;
                    hit.z *= m;
                    tgt.x = opp.x + hit.x;
                    tgt.z = opp.z + hit.z;
                }
            }
        }
        tgt.y = bottom;
    }
    if (outTarget != 0) {
        Vec4_Copy(outTarget, &tgt);
    }
    ({ __auto_type __r2l46 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l47 = (&tgt); __auto_type __r2l48 = (&d); Vec4_Sub(__r2l48, __r2l47, __r2l46); });
    d.y = 0x0p0f;
    len = Vec3_Length(&d);
    if (0xa3d70ap-30f < len) {
        len = Mathf_Cos(angle) / len;
        ({ __auto_type __r2l49 = (0x0p0f); __auto_type __r2l50 = (d.z * len); __auto_type __r2l51 = (-Mathf_Sin(angle)); __auto_type __r2l52 = (d.x * len); __auto_type __r2l53 = (&d); Vec4_Set(__r2l53, __r2l52, __r2l51, __r2l50, __r2l49); });
    } else {
        ({ __auto_type __r2l54 = (0x0p0f); __auto_type __r2l55 = (Mathf_Cos(angle)); __auto_type __r2l56 = (-Mathf_Sin(angle)); __auto_type __r2l57 = (0x0p0f); __auto_type __r2l58 = (&d); Vec4_Set(__r2l58, __r2l57, __r2l56, __r2l55, __r2l54); });
    }
    if (out != 0) {
        len = distScale * dist;
        len += BtlCharApi_GetRadius(chr->objId);
        ({ __auto_type __r2l59 = (len + BtlOpp_GetRadius(chr)); __auto_type __r2l60 = (&d); __auto_type __r2l61 = (&d); Vec4_Scale(__r2l61, __r2l60, __r2l59); });
        Vec4_Sub(out, &tgt, &d);
        top = BtlStage_GetTop() + scale * 0x800000p-24f;
        if (out->y < top) {
            f32 r;

            angle = BtlUtil_LengthXZ(&d);
            len = tgt.y;
            r = Vec3_Length(&d);
            len = top - len;
            len *= len;
            r = Port_sqrtf(r * r - len);
            if (0xa3d70ap-30f < angle) {
                len = r / angle;
                out->x = tgt.x - d.x * len;
                out->y = top;
                out->z = tgt.z - d.z * len;
            } else {
                out->x = tgt.x;
                out->y = top;
                out->z = tgt.z - r;
            }
        }
    }
}


void BtlMove_Fall(BtlMoveChr *chr) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    pose->fallSpeed += 0xed0979p-25f;
    if (0xde38e2p-19f < pose->fallSpeed) {
        pose->fallSpeed = 0xde38e2p-19f;
    }
    pose->pos.y += pose->fallSpeed;
}


void BtlMove_MoveVertical(BtlMoveChr *chr, f32 speed, f32 accel) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    pose->fallSpeed = BtlUtil_ApproachF(pose->fallSpeed, speed, accel);
    pose->pos.y += pose->fallSpeed;
}


void BtlMove_BrakeVertical(BtlMoveChr *chr) {
    BtlMove_MoveVertical(chr, 0x0p0f, 0xed0979p-24f);
}


void BtlMove_ApplyGravity(BtlMoveChr *chr) {
    if (BtlChar_TestFlag(chr, 0xE)) {
        BtlMove_BrakeVertical(chr);
    } else {
        BtlMove_Fall(chr);
    }
}


void BtlMove_SetLeanX(BtlMoveChr *chr, f32 v) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (v < (-0xc7c82bp-23f)) {
        v = (-0xc7c82bp-23f);
    }
    if (0xc7c82bp-23f < v) {
        v = 0xc7c82bp-23f;
    }
    pose->unkA0 = v;
}


void BtlMove_SetLeanZ(BtlMoveChr *chr, f32 v) {
    BtlChar_GetPos(chr)->unkA4 = v;
}


s32 BtlMove_IsBlockedByOpponent(BtlMoveChr *chr) {
    Vec4 to;




    {extern int Port_StoryAuthoredVictim(int,int,int),Port_StoryHeld(int);
     extern int BtlOpp_GetPlayer(BtlMoveChr*),BtlAct_GetCurrentClass(BtlMoveChr*);
     int at=BtlOpp_GetPlayer(chr),slot=BtlAct_GetCurrentClass(chr);
     if(BtlChar_TestFlag(chr,0x49)&&Port_StoryHeld(at)&&Port_StoryAuthoredVictim(chr->player,at,slot)){
      Vec4 own,other,d;float radius=BtlCharApi_GetRadius(chr->objId)+BtlOpp_GetRadius(chr);
      BtlCharApi_GetBodyPos(chr->objId,&own);BtlOpp_GetObjVecFA0(chr,&other);Vec4_Sub(&d,&other,&own);
      if(radius>0&&Vec3_Dot(&d,&d)<=radius*radius)return 1;
     }}



    if (BtlChar_TestFlag(chr, 0x5E)) {
        if (BtlChar_TestFlag(chr, 0x5F)) {
            return 1;
        }
        BtlOpp_GetDelta(chr, &to);
        if (0x0p0f < to.y) {
            if (to.y < BtlOpp_GetHeight(chr) * 0x800000p-24f) {
                return 1;
            }
        } else {
            if (-to.y < BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f) {
                return 1;
            }
        }
    }
    return 0;
}



extern f32 BtlChar_RingOutFallLimit(f32,s32),BtlChar_RingOutIntroHalfWidth(void);
void BtlMove_ClampToStage(BtlMoveChr *chr) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 r = BtlUtil_LengthXZ(&pose->pos);
    f32 rad = BtlChar_GetObj(chr)->unkFA0->radius;
    f32 lim = BtlStage_GetInnerRadius() - rad;

    if (lim < r) {
        f32 k = lim / r;

        pose->pos.x *= k;
        pose->pos.z *= k;
        BtlChar_SetHeldFlag(chr, 0x14);
    } else {
        BtlChar_ClearFlag(chr, 0x14);
    }
    if (!BtlChar_TestFlag(chr, 0x18)) {
        f32 top = BtlStage_GetTop();

        top += BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f;
        if (pose->pos.y < top) {
            pose->pos.y = top;
            BtlChar_SetHeldFlag(chr, 0x15);
        } else {
            BtlChar_ClearFlag(chr, 0x15);
        }
    }
    if (!BtlChar_IsDead(chr)) {
        f32 bottom = BtlStage_GetBottom();

        bottom += BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f;
        if (bottom < pose->pos.y) {
            pose->pos.y = bottom;
            BtlChar_SetHeldFlag(chr, 0x16);
        } else {
            BtlChar_ClearFlag(chr, 0x16);
        }
    }
    BtlChar_ClearFlag(chr, 0x17);
    if (BtlChar_IsStage4Or27()) {
        f32 ringHeight = BtlChar_RingOutFallLimit(pose->unkB0.y - pose->unk20.y, *(s32*)&pose->unkD0);
        if (BtlChar_IsFree(chr) && !BtlChar_TestFlag(chr, 0x2A) && !BtlChar_TestFlag(chr, 7) && ringHeight < pose->pos.y) {
            pose->pos.y = ringHeight;
            BtlChar_SetHeldFlag(chr, 0x17);
        }
        if (BtlChar_TestFlag(chr, 2)) {
            f32 half = BtlChar_RingOutIntroHalfWidth();

            pose->pos.x = BtlUtil_ClampF(pose->pos.x, -half, half);
            pose->pos.z = BtlUtil_ClampF(pose->pos.z, -half, half);
        }
    }
}


void BtlMove_RequestOrbit(BtlMoveChr *chr, f32 near, f32 far) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (BtlChar_TestFlag(chr, 5)) {
        BtlChar_SetFlag(chr, 0x19);
        pose->orbitNear = near;
        pose->orbitFar = far;
    }
}



void BtlMove_ApplyOrbit(BtlMoveChr *chr) {
    Vec4 cur;
    Vec4 base;
    Vec4 opp;
    Vec4 dBase;
    Vec4 dCur;
    Vec4 e;
    Vec4 s;
    Vec4 g;
    Vec4 ang;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 near = pose->orbitNear;
    f32 far = pose->orbitFar;

    if (BtlChar_TestFlag(chr, 5) && BtlChar_TestFlag(chr, 0x19)) {
        f32 w;
        f32 lenBase;
        f32 len;
        f32 lenE;
        f32 c;
        f32 a;

        BtlChar_GetSnapPos(chr, &base, 0);
        w = 0x800000p-23f;
        Vec4_Copy(&cur, &pose->pos);
        BtlOpp_GetTargetPos(chr, &opp);
        Vec4_Sub(&dBase, &opp, &base);
        dBase.y = 0x0p0f;
        Vec4_Sub(&dCur, &opp, &cur);
        dCur.y = 0x0p0f;
        lenBase = Vec3_Length(&dBase);
        len = Vec3_Length(&dCur);
        if (!(far < len)) {
            if (!(near < len)) {
                return;
            }
            w = (len - near) / (far - near);
        }
        if (lenBase < near) {
            return;
        }
        ({ __auto_type __r2l62 = (0x800000p-23f - Vec3_Dot(&dBase, &dCur) / (lenBase * lenBase)); __auto_type __r2l63 = (&dBase); __auto_type __r2l64 = (&s); Vec4_Scale(__r2l64, __r2l63, __r2l62); });
        Vec4_Add(&e, &dCur, &s);
        lenE = Vec3_Length(&e);
        if (lenE < 0x83126ep-33f) {
            return;
        }
        Vec4_Scale(&g, &e, (lenE - lenBase) / lenE * w);
        Vec4_Add(&pose->pos, &pose->pos, &g);
        c = Vec3_Dot(&dBase, &e) / (lenBase * lenE);
        if (0x800000p-23f < c) {
            c = 0x800000p-23f;
        }
        a = Mathf_Acos(c);
        if (w < 0x800000p-23f) {
            a = a * w;
            Mathf_Cos(a);
        }
        if (dBase.z * e.x - dBase.x * e.z < 0x0p0f) {
            a = -a;
        }
        Vec4_Set(&ang, 0x0p0f, a, 0x0p0f, 0x0p0f);
        Vec4_RotateEuler(&pose->dir, &ang, &pose->dir);
        pose->rot.y = BtlUtil_WrapAngle(pose->rot.y + a);
        pose->yaw = BtlUtil_WrapAngle(pose->yaw + a);
    }
}




static s32 Port_StockPushOut(BtlMoveChr *chr) {



    Vec4 base;
    Vec4 d;
    Vec4 n;
    Vec4 plane;
    Vec4 own0;
    Vec4 opp0;
    f32 h[2];
    Vec4 oppMove;
    Vec4 oppA;
    Vec4 oppB;
    Vec4 move;
    Vec4 rel;
    Vec4 oppC;
    Vec4 push;
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    s32 checkHeight;
    f32 len;
    f32 inv;
    f32 sum;
    f32 ratio;
    f32 depth;

    if (BtlChar_TestFlag(chr, 0x3F)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xAE)) {
        return 0;
    }
    checkHeight = !BtlChar_TestFlag(chr, 5);
    if (BtlChar_TestFlag(chr, 0x1A)) {
        checkHeight = 1;
    }
    if (BtlChar_TestFlag(chr, 0xAD)) {
        checkHeight = 1;
    }
    BtlChar_GetSnapPos(chr, &own0, 0);
    BtlOpp_GetSnapPos(chr, &opp0, 0);
    Vec4_Sub(&d, &opp0, &own0);
    if (checkHeight) {
        h[0] = BtlCharApi_GetHeight(chr->objId);
        h[1] = BtlOpp_GetHeight(chr);
        if (d.y < -h[0] || h[1] < d.y) {
            return 0;
        }
    }
    Vec4_Copy(&n, &d);
    n.y = 0x0p0f;
    len = Vec3_Length(&n);
    if (len < 0x83126ep-33f) {
        return 0;
    }
    inv = 0x800000p-23f / len;
    n.x *= inv;
    n.z *= inv;
    BtlOpp_GetSnapPos(chr, &oppA, 0);
    BtlOpp_GetSnapPos(chr, &oppB, 1);
    Vec4_Sub(&oppMove, &oppB, &oppA);
    oppMove.y = 0x0p0f;
    if (Vec3_Dot(&oppMove, &n) < 0x0p0f) {
        Vec4_Copy(&base, &oppA);
    } else {
        Vec4_Copy(&base, &oppB);
    }
    plane.x = -n.x;
    plane.y = 0x0p0f;
    plane.z = -n.z;
    plane.w = -Vec3_Dot(&plane, &base);
    plane.w -= BtlCharApi_GetRadius(chr->objId);
    plane.w -= BtlOpp_GetRadius(chr);
    BtlChar_GetSnapDelta(chr, &move, 0, 1);
    BtlOpp_GetSnapPos(chr, &oppC, 1);
    Vec4_Sub(&rel, &oppC, &base);
    move.y = 0x0p0f;
    rel.y = 0x0p0f;
    h[0] = Vec3_Dot(&n, &move);
    h[1] = -Vec3_Dot(&n, &rel);
    if (h[0] < 0x0p0f) {
        h[0] = 0x0p0f;
    }
    if (h[1] < 0x0p0f) {
        h[1] = 0x0p0f;
    }
    sum = h[0] + h[1];
    if (sum < 0x83126ep-33f) {
        ratio = 0x800000p-24f;
    } else {
        ratio = h[0] / sum;
    }
    depth = (Vec3_Dot(&pose->pos, &plane) + plane.w + h[0]) * ratio - h[0];
    if (depth < 0x0p0f) {
        Vec4_Scale(&push, &n, depth);
        Vec4_Add(&pose->pos, &pose->pos, &push);
        BtlChar_SetFlag(chr, 0x5E);
        if (checkHeight) {
            BtlChar_SetFlag(chr, 0x5F);
        }
        return 1;
    }
    return 0;
}


# 1 "port/include/mod_giant_separation.h" 1



# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 5 "port/include/mod_giant_separation.h" 2
static int GS_Separate(float ax,float az,float bx,float bz,float r,float*outx,float*outz){
 float r2=r*r,a2=ax*ax+az*az,b2=bx*bx+bz*bz,dx=bx-ax,dz=bz-az,dd=dx*dx+dz*dz;
 if(!(r>0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), double), __fpclassify(r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), float), __fpclassifyf(r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (r), long double), __fpclassifyl(r), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (a2), double), __fpclassify(a2), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (a2), float), __fpclassifyf(a2), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (a2), long double), __fpclassifyl(a2), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (b2), double), __fpclassify(b2), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (b2), float), __fpclassifyf(b2), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (b2), long double), __fpclassifyl(b2), (__builtin_trap(),0)))) & 0x0100) == 0))return 0;
 if(a2>=r2&&dd>0xabcc77p-50f){
  float dot=ax*dx+az*dz,disc=dot*dot-dd*(a2-r2);
  if(dot<0&&disc>=0){float t=(-dot-Port_sqrtf(disc))/dd;
   if(t>=0&&t<=1){float x=ax+dx*t,z=az+dz*t,nx=x/r,nz=z/r;
    float rx=dx*(1-t),rz=dz*(1-t),into=rx*nx+rz*nz;
    if(into<0){rx-=into*nx;rz-=into*nz;}
    *outx=x+rx;*outz=z+rz;return 1;
   }
  }
 }
 if(b2>=r2)return 0;
 if(b2>0xabcc77p-50f){float f=r/Port_sqrtf(b2);*outx=bx*f;*outz=bz*f;}
 else if(a2>0xabcc77p-50f){float f=r/Port_sqrtf(a2);*outx=ax*f;*outz=az*f;}
 else {*outx=r;*outz=0;}
 return 1;
}
# 1468 "/src/src/battle/btl_char_move.c" 2


s32 BtlMove_PushOut(BtlMoveChr *chr){
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_StoryHeld(int),Port_SequencePartner(int);
 extern s32 BtlChar_GetCount(void),BtlParam_GetUnk2(BtlMoveChr*),BtlChar_IsFrozen(BtlMoveChr*);
 extern BtlMoveChr*BtlChar_Get(s32);int result=Port_StockPushOut(chr),i,count=BtlChar_GetCount();
 if(Port_NetActive()||BattleReplay_IsActive()||BtlChar_IsDead(chr)||BtlChar_IsFrozen(chr)||Port_StoryHeld(chr->player)||
    Port_SequencePartner(chr->player)>=0||BtlChar_TestFlag(chr,0x3F)||BtlChar_TestFlag(chr,0xAE))return result;
 for(i=0;i<count&&i<16;i++){
  BtlMoveChr* __ptr32 __uptr other;BtlMovePose* __ptr32 __uptr p,* __ptr32 __uptr q;Vec4 a,b;float x,z,h0,h1,r;
  if(i==chr->player)continue;other=BtlChar_Get(i);
  if(!other||BtlParam_GetUnk2(other)!=4||BtlChar_IsDead(other)||BtlChar_IsFrozen(other)||
     Port_StoryHeld(i)||Port_SequencePartner(i)>=0||BtlChar_TestFlag(other,0x3F)||BtlChar_TestFlag(other,0xAE))continue;
  p=BtlChar_GetPos(chr);q=BtlChar_GetPos(other);h0=BtlCharApi_GetHeight(chr->objId);h1=BtlCharApi_GetHeight(other->objId);
  if(q->pos.y-p->pos.y < -h0||q->pos.y-p->pos.y>h1)continue;
  BtlChar_GetSnapPos(chr,&a,0);BtlChar_GetSnapPos(other,&b,0);
  r=BtlCharApi_GetRadius(chr->objId)+BtlCharApi_GetRadius(other->objId);
  if(GS_Separate(a.x-b.x,a.z-b.z,p->pos.x-q->pos.x,p->pos.z-q->pos.z,r,&x,&z)){
   p->pos.x=q->pos.x+x;p->pos.z=q->pos.z+z;BtlChar_SetFlag(chr,0x5E);BtlChar_SetFlag(chr,0x5F);result=1;
  }
 }
 return result;
}




f32 BtlMove_CalcVerticalSpeed(f32 height, f32 extra) {
    f32 v = 0x0p0f;

    for (;;) {
        if (0x0p0f < height) {
            height -= v;
            v += 0xed0979p-24f;
            if (height < 0x0p0f) {
                v += (0x800000p-23f - -height / v) * 0xed0979p-24f - 0xed0979p-24f;
                break;
            }
        } else {
            height -= v;
            v -= 0xed0979p-24f;
            if (0x0p0f < height) {
                v -= (0x800000p-23f - -height / v) * 0xed0979p-24f - 0xed0979p-24f;
                break;
            }
        }
    }
    v += extra;
    if (0xed0979p-21f < v) {
        v = 0xed0979p-21f;
    }
    if (v < (-0xed0979p-21f)) {
        v = (-0xed0979p-21f);
    }
    return v;
}


void BtlMove_AimVerticalAtOpponent(BtlMoveChr *chr, s32 lead) {
    Vec4 to;
    Vec4 vel;
    f32 v;

    BtlOpp_GetDelta(chr, &to);
    if (lead) {
        BtlOpp_GetVelocity(chr, &vel);
        v = ({ __auto_type __r2l65 = (vel.y * 0x800000p-24f); __auto_type __r2l66 = (to.y + BtlOpp_GetHalfHeightDiff(chr)); BtlMove_CalcVerticalSpeed(__r2l66, __r2l65); });
    } else {
        v = ({ __auto_type __r2l67 = (0x0p0f); __auto_type __r2l68 = (to.y + BtlOpp_GetHalfHeightDiff(chr)); BtlMove_CalcVerticalSpeed(__r2l68, __r2l67); });
    }
    BtlChar_GetPos(chr)->fallSpeed = v;
}


void BtlMove_BeginRiseToOpponent(BtlMoveChr *chr) {
    if (!BtlChar_TestFlag(chr, 0x8A)) {
        if (BtlChar_TestFlag(chr, 5)) {
            BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
            BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
            BtlMove_SetDirection(chr, 2);
            BtlChar_SetHeldFlag(chr, 0xE);
            BtlMove_AimVerticalAtOpponent(chr, 1);
            BtlChar_SetHeldFlag(chr, 0x81);
        }
    }
    BtlChar_SetHeldFlag(chr, 0x82);
    BtlChar_SetHeldFlag(chr, 0x8A);
}


f32 BtlMove_CalcJumpSpeed(f32 height) {
    f32 v = 0x0p0f;

    for (;;) {
        height -= v;
        v += 0xed0979p-25f;
        if (height < 0x0p0f) {
            v += (0x800000p-23f - -height / v) * 0xed0979p-25f - 0xed0979p-25f;
            break;
        }
    }
    return -v;
}


void BtlMove_SetImpulse(BtlMoveChr *chr, Vec4 *vel) {
    Vec4 * __ptr32 __uptr cur = &BtlChar_GetPos(chr)->unk70;

    if (Vec3_Length(cur) < Vec3_Length(vel)) {
        Vec4_Copy(cur, vel);
    }
}


void BtlMove_SetImpulseDir(BtlMoveChr *chr, Vec4 *dir, f32 speed) {
    Vec4 vel;

    Vec4_Scale(&vel, dir, speed);
    BtlMove_SetImpulse(chr, &vel);
}


void BtlMove_SetImpulseYaw(BtlMoveChr *chr, f32 yaw, f32 speed) {
    Vec4 dir;

    dir.x = Mathf_Sin(yaw);
    dir.y = 0x0p0f;
    dir.z = Mathf_Cos(yaw);
    dir.w = 0x0p0f;
    BtlMove_SetImpulseDir(chr, &dir, speed);
}


void BtlMove_DeflectAtStageLimit(BtlMoveChr *chr, s32 back) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (BtlChar_TestFlag(chr, 0x14) && 0x0p0f < BtlUtil_LengthXZ(&pose->pos)) {
        f32 a;

        if (0x0p0f < pose->pos.x * pose->unk30.z - pose->pos.z * pose->unk30.x) {
            a = Port_atan2f(pose->pos.z, -pose->pos.x);
        } else {
            a = Port_atan2f(-pose->pos.z, pose->pos.x);
        }
        if (back) {
            a = BtlUtil_WrapAngle(a + 0xc90fdap-22f);
        }
        pose->yaw = a;
    }
    if (BtlChar_TestFlag(chr, 0x15)) {
        if (back) {
            if (0x0p0f < pose->pitch) {
                pose->pitch = 0x0p0f;
            }
        } else {
            if (pose->pitch < 0x0p0f) {
                pose->pitch = 0x0p0f;
            }
        }
    }
    if (BtlChar_TestFlag(chr, 0x16)) {
        if (back) {
            if (pose->pitch < 0x0p0f) {
                pose->pitch = 0x0p0f;
            }
        } else {
            if (0x0p0f < pose->pitch) {
                pose->pitch = 0x0p0f;
            }
        }
    }
}



s32 BtlMove_ApplyImpulse(BtlMoveChr *chr) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (!BtlChars_IsTimeStopped()) {
        Vec4 * __ptr32 __uptr vel = &pose->unk70;
        f32 len;

        Vec4_Add(&pose->pos, &pose->pos, vel);
        pose->pos.w = 0x800000p-23f;
        len = Vec3_Length(vel);
        if (len < 0x9e0650p-24f) {
            Vec4_SetZero(vel);
        } else {
            Vec4_Scale(vel, vel, (len - 0x9e0650p-24f) / len);
        }
    }
}


void BtlMove_UpdateHoverOffset(BtlMoveChr *chr) {
    BtlMovePose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 a;

    Vec4_SetZero(&pose->unk20);
    if (BtlChar_TestFlag(chr, 0x29)) {
        pose->unkA8 = 0x0p0f;
    }
    if (BtlChars_IsTimeStopped()) {
        return;
    }
    if (BtlChar_TestFlag(chr, 0xE) && BtlChar_TestFlag(chr, 0x1C)) {
        pose->unkA8 = BtlUtil_WrapAngle(pose->unkA8 + 0xd6774ep-27f);
    } else {
        if (0xc90fdap-23f < pose->unkA8) {
            pose->unkA8 = 0xc90fdap-22f - pose->unkA8;
        }
        if (pose->unkA8 < (-0xc90fdap-23f)) {
            pose->unkA8 = (-0xc90fdap-22f) - pose->unkA8;
        }
        if (0x0p0f < pose->unkA8) {
            pose->unkA8 -= 0xd6774ep-27f;
            if (pose->unkA8 < 0x0p0f) {
                pose->unkA8 = 0x0p0f;
            }
        }
        if (pose->unkA8 < 0x0p0f) {
            pose->unkA8 += 0xd6774ep-27f;
            if (0x0p0f < pose->unkA8) {
                pose->unkA8 = 0x0p0f;
            }
        }
    }
    pose->unk20.y = Mathf_Sin(pose->unkA8) * 0x800000p-22f;
    if (chr->unkFE8 > 0) {
        f32 k = ((f32)(chr->unkFE8 & 1) - 0x800000p-24f) * 0x800000p-24f;

        pose->unk20.x = -Mathf_Cos(pose->yaw) * k;
        pose->unk20.z = Mathf_Sin(pose->yaw) * k;
    }
}


void BtlMove_UpdateDefenseTimers(BtlMoveChr *chr) {
    s32 on = BtlInput_TestAction(chr, 0x27, 1);
    f32 hp = BtlMember_GetHealthRatio(chr);

    if (!BtlChar_TestFlag(chr, 5)) {
        on = 0;
    }
    if (BtlChar_TestFlag(chr, 0x12C)) {
        chr->unk1068 = -30;
        chr->unk106C = -30;
        chr->unk107C = -30;
    }
    chr->unk1068--;
    if (chr->unk1068 < -30) {
        chr->unk1068 = -30;
        if (on) {
            if (hp < 0x999999p-25f) {
                chr->unk1068 = 2;
            } else if (hp < 0xb33333p-24f) {
                chr->unk1068 = 3;
            } else {
                chr->unk1068 = 4;
            }
        }
    } else {
        if (on) {
            chr->unk1068 = -1;
        }
        if (chr->unkFB0 != 1) {
            chr->unk1068 = -30;
        }
    }
    chr->unk106C--;
    if (chr->unk106C < -30) {
        chr->unk106C = -30;
        if (on) {
            if (BtlChar_TestFlag(chr, 0x138)) {
                chr->unk106C = 4;
            } else {
                chr->unk106C = 2;
            }
        }
    } else {
        if (on) {
            chr->unk106C = -1;
        }
    }
    chr->unk1070--;
    if (chr->unk1070 < -30) {
        chr->unk1070 = -30;
        if (BtlInput_TestAction(chr, 0x26, 1)) {
            chr->unk1070 = 1;
        }
    } else {
        if (BtlInput_TestAction(chr, 0x26, 1)) {
            chr->unk1070 = -1;
        }
    }
    chr->unk1074--;
    if (chr->unk1074 < -15) {
        chr->unk1074 = -15;
        if (BtlInput_TestAction(chr, 0x2B, 1) && (BtlParam_GetFlags2(chr) & 0x20)) {
            chr->unk1074 = 5;
        }
    }
    chr->unk1078--;
    if (chr->unk1078 < -30) {
        chr->unk1078 = -30;
        if (on) {
            chr->unk1078 = 5;
        }
    }
    chr->unk107C--;
    if (chr->unk107C < -30) {
        chr->unk107C = -30;
        if (on) {
            if (BtlChar_TestFlag(chr, 0x138)) {
                chr->unk107C = 4;
            } else {
                chr->unk107C = 2;
            }
        }
    } else {
        if (on) {
            chr->unk107C = -1;
        }
    }
    if (BtlParam_GetFlags2(chr) & 8) {
        chr->unk1080++;
        if (chr->unk1080 >= 2) {
            chr->unk1080 = 1;
        }
        if (on) {
            chr->unk1080 = -15;
        }
    } else {
        chr->unk1080 = -1;
    }
    if (BtlChar_TestFlag(chr, 0x80) && BtlMember_HasAbility(chr, 0x38)) {
        chr->unk106C = 1;
    }
}
