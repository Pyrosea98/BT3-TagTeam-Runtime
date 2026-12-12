# 1 "/src/src/battle/btl_act_e.c"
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
# 1 "/src/src/battle/btl_act_e.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_e.c" 2
# 1 "include/battle/btl_act_e.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_e.h" 2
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
# 6 "include/battle/btl_act_e.h" 2








typedef struct BtlActEPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x40 - 0x20];
               Vec4 unk40;
               u8 unk50[0x80 - 0x50];
               Vec4 vel;
               f32 speed;
               f32 facing;
               f32 unk98;
               f32 unk9C;
} BtlActEPose;


typedef struct BtlActEGauge {
               s32 hp;
               s32 hpMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               u8 unk14[0x28 - 0x14];
               s32 unk28;
} BtlActEGauge;


typedef struct BtlActEAttack {
               s32 flags;
               s16 motion[2];
               s8 parts;
               u8 unk9[7];
               f32 unk10;
               f32 unk14;
               f32 unk18;
               f32 unk1C;
               s32 unk20;
} BtlActEAttack;


typedef struct BtlActEObj {
                u8 unk0[0xBDC];
                f32 unkBDC;
} BtlActEObj;


typedef struct BtlActEChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];
                 u8 unk420[0x964 - 0x420];
                 s32 actionFrame;
                 u8 unk968[0xCF8 - 0x968];
                 BtlActEAttack attack;
                 BtlActEAttack nextAttack;
                 u8 unkD40[0xD48 - 0xD40];
                 s32 unkD48;
                 u8 unkD4C[0xE50 - 0xD4C];
                 s32 clashCountB;
                 s32 unkE54;
                 s32 unkE58;
                 u8 unkE5C[0xFF0 - 0xE5C];
                 s32 unkFF0;
                 u8 unkFF4[0x1278 - 0xFF4];
                 s32 injected;
                 u8 unk127C[0x1600 - 0x127C];
} BtlActEChr;


typedef struct BtlActEClashC {
               s32 level;
               s32 count;
               s32 path;
               s32 point;
               s32 hold;
               s32 pick;
               s32 prevPick;
} BtlActEClashC;


typedef struct BtlActERoster {
               s32 count;
               BtlActEChr * __ptr32 __uptr chars;
               u8 unk8[0x7C - 0x8];
               BtlActEClashC clashC;
} BtlActERoster;

s32 BtlAct_DragonDashHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_StepHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_StepInHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_VanishStepHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_VanishBehindHandler(BtlActEChr *chr, s32 phase);
void BtlAct_RecoverHandler(BtlActEChr *chr, s32 phase);
f32 BtlAct_PlayAttackPart(BtlActEChr *chr, BtlActEAttack *atk, s32 frame, f32 time);
void BtlAct_VanishAttackHandler(BtlActEChr *chr, s32 phase);
void BtlAct_VanishAttackQuickHandler(BtlActEChr *chr, s32 phase);
void BtlAct_WarpBehindAttackHandler(BtlActEChr *chr, s32 phase);
void BtlAct_WarpAheadAttackHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_SlideToAttackHandler(BtlActEChr *chr, s32 phase);
void BtlAct_RushToAttackHandler(BtlActEChr *chr, s32 phase);
void BtlAct_HopBackAttackHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_CircleDashHandler(BtlActEChr *chr, s32 phase);
void BtlAct_RushDashHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_VanishDashHandler(BtlActEChr *chr, s32 phase);
void BtlAct_ClashBlowsHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_ClashVanishHandler(BtlActEChr *chr, s32 phase);
s32 BtlAct_ClashExchangeHandler(BtlActEChr *chr, s32 phase);
# 3 "/src/src/battle/btl_act_e.c" 2
# 20 "/src/src/battle/btl_act_e.c"
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 Vec3_Length(Vec4 *v);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 Port_sqrtf(f32 x);
extern void Vec3_Normalize(Vec4 *out, Vec4 *in);
extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_SetZero(Vec4 *v);
extern void BtlEvent_Raise(s32 side, s32 event);
extern void BtlChar_AddStageTimer(f32 seconds);
extern void BtlChar_SetSmallVibration(BtlActEChr *chr, f32 seconds);
extern void BtlChar_SetFrameBits(BtlActEChr *chr, u64 bits);
extern void BtlOpp_GetTargetRot(BtlActEChr *chr, Vec4 *out);
extern void BtlOpp_GetDelta(BtlActEChr *chr, Vec4 *out);
extern void BtlOpp_GetVelocity(BtlActEChr *chr, Vec4 *out);
extern void BtlMove_WarpBehindOpponent(BtlActEChr *chr, f32 gap);
extern void BtlMove_SnapToOpponent(BtlActEChr *chr);
extern void BtlMove_WarpAheadOfOpponent(BtlActEChr *chr, f32 lead);
extern void BtlMove_CalcApproachPoint(BtlActEChr *chr, Vec4 *out, Vec4 *outTarget, f32 dist, f32 angle, f32 distScale, f32 lead);
extern void BtlMove_TurnToPoint(BtlActEChr *chr, Vec4 *target, f32 yawStep, f32 pitchStep);
extern void Vec4_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *in, f32 scale);
extern void Vec4_Copy(Vec4 *out, Vec4 *in);
extern f32 Port_floorf(f32 x);
extern void BtlAnim_PlaySub(BtlActEChr *chr, s32 anim);
extern s32 BtlAct_IsAirMotion(BtlActEChr *chr, s32 useSaved);
extern s32 BtlParam_GetRecoverKiCost(BtlActEChr *chr);
extern s32 BtlObjAnim_QueryEvent(BtlActEObj *obj, u64 a, s32 b, s32 c);

extern BtlActEPose *BtlChar_GetPos(BtlActEChr *chr);
extern BtlActEObj *BtlChar_GetObj(BtlActEChr *chr);
extern s32 BtlChar_TestFlag(BtlActEChr *chr, s32 n);
extern void BtlChar_SetFlag(BtlActEChr *chr, s32 n);
extern void BtlChar_SetHeldFlag(BtlActEChr *chr, s32 n);
extern void BtlChar_ClearFlag(BtlActEChr *chr, s32 n);
extern void BtlChar_PlayVoice(BtlActEChr *chr, s32 kind);
extern void BtlChar_Vibrate(BtlActEChr *chr, f32 power, f32 seconds);
extern void BtlChar_SetVibration(BtlActEChr *chr, f32 power, f32 seconds);
extern void BtlChar_SetFxBit(BtlActEChr *chr, s32 n);
extern void BtlCharSnd_PlayCommon(BtlActEChr *chr, s32 id);
extern void BtlCharSnd_PlayBank8(BtlActEChr *chr, s32 id);
extern s32 BtlInput_IsHeld(BtlActEChr *chr, u32 mask);
extern s32 BtlInput_TestAction(BtlActEChr *chr, s32 id, s32 want);
extern BtlActEGauge *BtlMember_GetActiveGauge(BtlActEChr *chr);
extern s32 BtlMember_SpendKi(BtlActEChr *chr, s32 amount, s32 force);
extern f32 BtlOpp_GetYaw(BtlActEChr *chr);
extern f32 BtlOpp_GetClosingTime(BtlActEChr *chr);
extern s32 BtlInput_IsPressed(BtlActEChr *chr, u32 mask);
extern void BtlCharSnd_PlayCommonFar(BtlActEChr *chr, s32 id);
extern void BtlChar_RequestPlaceOnPath(BtlActEChr *chr);
extern void BtlAnim_EnableHandle(BtlActEChr *chr);
extern s32 BtlAct_GetRequested(BtlActEChr *chr);

extern BtlActERoster * __ptr32 __uptr gBtlChars;
extern s32 BtlOpp_GetClashCountB(BtlActEChr *chr);
extern void BtlChar_ClearFlagRange(BtlActEChr *chr, u32 a, u32 b);
extern s32 BtlMember_HasAbility(BtlActEChr *chr, s32 n);
extern s32 BtlMember_AddKi(BtlActEChr *chr, s32 amount);
extern void BtlMember_AddMaxPower(BtlActEChr *chr, s32 amount);
extern s32 BtlMember_Damage(BtlActEChr *chr, s32 amount, s32 flags);
extern s32 BtlAnim_PassedRatio(BtlActEChr *chr, f32 ratio);
extern void BtlMove_SteerAtOpponent(BtlActEChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
extern s32 BtlAct_IsTechniqueId(s32 id);
extern s32 BtlAct_GetPrevClass(BtlActEChr *chr);
extern void BtlAct_CountAndMarkOpponent(BtlActEChr *chr);
extern s32 BtlSuper_GetKiCost(BtlActEChr *chr, s32 cls);
extern f32 BtlOpp_GetYawFromFacing(BtlActEChr *chr);
extern s32 BtlParam_GetFlags(BtlActEChr *chr);
extern f32 BtlOpp_GetYawFromItsFacing(BtlActEChr *chr);
extern s32 BtlOpp_GetSeenAction(BtlActEChr *chr);
extern void BtlAnim_SetDuration(BtlActEChr *chr, f32 seconds);
extern s32 BtlMove_CircleOpponent(BtlActEChr *chr, s32 side, s32 lead, f32 baseYaw, f32 speed);
extern void BtlMove_SetLeanX(BtlActEChr *chr, f32 v);
extern void ChrCam_RequestCut(BtlActEChr *chr, s32 arg1, s32 arg2);

extern void BtlAnim_Play(BtlActEChr *chr, s32 anim, f32 blend);
extern void BtlAnim_Request(BtlActEChr *chr, s32 anim, f32 blend);
extern s32 BtlAnim_GetId(BtlActEChr *chr);
extern f32 BtlAnim_GetProgress(BtlActEChr *chr);
extern f32 BtlAnim_GetLength(BtlActEChr *chr);
extern f32 BtlAnim_GetStep(BtlActEChr *chr);
extern s32 BtlAnim_Advance(BtlActEChr *chr, s32 flags);
extern s32 BtlAnim_AdvanceThen(BtlActEChr *chr, s32 next, f32 blend, s32 flags);
extern void BtlAnim_AdvanceLoop(BtlActEChr *chr, s32 flags);
extern s32 BtlAnim_IsNew(BtlActEChr *chr);

extern void BtlMove_TurnYaw(BtlActEChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnPitch(BtlActEChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnModelYaw(BtlActEChr *chr, f32 maxStep, f32 rate);
extern void BtlMove_SetDirection(BtlActEChr *chr, s32 mode);
extern void BtlMove_Advance(BtlActEChr *chr, f32 speed, f32 accel);
extern void BtlMove_Step(BtlActEChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_MoveVertical(BtlActEChr *chr, f32 speed, f32 accel);
extern void BtlMove_ApplyGravity(BtlActEChr *chr);
extern s32 BtlMove_IsBlockedByOpponent(BtlActEChr *chr);
extern void BtlMove_RequestOrbit(BtlActEChr *chr, f32 near, f32 far);

extern void BtlAct_Request(BtlActEChr *chr, s32 id);
extern s32 BtlAct_HasQueued(BtlActEChr *chr);
extern s32 BtlAct_GetCurrent(BtlActEChr *chr);
extern s32 BtlAct_GetPrev(BtlActEChr *chr);
extern s32 BtlAct_GetQueued(BtlActEChr *chr);
extern f32 BtlAct_GetHeight(BtlActEChr *chr);
extern f32 BtlAct_ScaleSpeedByDist(BtlActEChr *chr, f32 speed, f32 range, f32 frames);


extern void BtlDecide_Main(BtlActEChr *chr, s32 mask);
extern s32 BtlDecide_Attack(BtlActEChr *chr, s32 mask);
extern s32 BtlDecide_QueueAttack(BtlActEChr *chr, s32 attack);
extern s32 BtlParam_GetAmountA(BtlActEChr *chr);
extern s32 BtlParam_GetAmountB(BtlActEChr *chr);
extern f32 BtlParam_GetUnk68(BtlActEChr *chr);
extern f32 BtlParam_GetUnk6C(BtlActEChr *chr);
extern s32 BtlParam_GetDashSound(BtlActEChr *chr);
extern f32 BtlMoveParam_GetSpeed(BtlActEChr *chr, s32 n);
extern s32 BtlMoveParam_GetKiCost(BtlActEChr *chr, s32 n);
extern f32 BtlMoveParam_GetTurnRate(BtlActEChr *chr, s32 n);







s32 BtlAct_DragonDashHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr counter = &chr->work[2];
    s32 flag;
    f32 speed;
    f32 turn;
    f32 vspeed;

    if (phase == 0) {
        s32 anim;

        switch (BtlAct_GetPrev(chr)) {
            case 0x19:
            case 0x1A:
                anim = 0x19;
                break;
            default:
                anim = 0x2D;
                break;
        }
        if (chr->unkFF0 > 0) {
            anim = 0x18;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlMove_TurnYaw(chr, 0, 0xc90fdap-22f);
    }
    if (phase == 1) {
        flag = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0x18:
            case 0x2D:
                BtlAnim_AdvanceThen(chr, 0x19, 0xccccccp-26f, 0);
                flag = 0;
                break;
            case 0x19:
                BtlAnim_AdvanceLoop(chr, 0);
                if (BtlAnim_IsNew(chr)) {
                    ({ __auto_type __r2l1 = (BtlParam_GetDashSound(chr)); __auto_type __r2l2 = (chr); BtlCharSnd_PlayCommon(__r2l2, __r2l1); });
                    BtlChar_Vibrate(chr, 0xccccccp-24f, 0x999999p-25f);
                } else {
                    BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                }
                flag = 1;
                break;
            case 0x15:
            case 0x1A:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                flag = 0;
                break;
        }
        if (flag) {
            speed = BtlMoveParam_GetSpeed(chr, 7);
            turn = BtlMoveParam_GetTurnRate(chr, 2);
            vspeed = BtlMoveParam_GetSpeed(chr, 8);
            BtlMove_TurnYaw(chr, 0, turn);
            BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
            if (BtlInput_IsHeld(chr, 0x800)) {
                BtlMove_MoveVertical(chr, -vspeed, 0xed0979p-24f);
            } else if (BtlInput_IsHeld(chr, 0x1000)) {
                BtlMove_MoveVertical(chr, vspeed, 0xed0979p-24f);
            } else {
                BtlMove_ApplyGravity(chr);
            }
            BtlChar_SetFlag(chr, 9);
            BtlChar_SetFlag(chr, 0x50);
            BtlChar_SetFlag(chr, 0x51);
            BtlChar_SetFxBit(chr, 4);
        } else {
            BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlMove_RequestOrbit(chr, 0xc80000p-18f, 0xc80000p-17f);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x18:
            case 0x2D:
                break;
            case 0x19:
                flag = BtlMove_IsBlockedByOpponent(chr) != 0;
                if (Vec3_Length(&BtlChar_GetPos(chr)->unk40) < 0xed0979p-24f) {
                    if (++*counter >= 0x10) {
                        flag = 1;
                    }
                } else {
                    *counter = 0;
                }
                if (({ __auto_type __r2l3 = (BtlMoveParam_GetKiCost(chr, 1)); __auto_type __r2l4 = (chr); BtlMember_SpendKi(__r2l4, __r2l3, 0); })) {
                    flag = 1;
                }
                if (BtlInput_TestAction(chr, 0x16, 1)) {
                    BtlAnim_Request(chr, 0x15, 0x0p0f);
                }
                if (BtlInput_TestAction(chr, 0x14, 1)) {
                    BtlAnim_Request(chr, 0x15, 0x0p0f);
                    chr->work[0] |= 1;
                }
                if (BtlInput_TestAction(chr, 0x15, 1)) {
                    BtlAnim_Request(chr, 0x15, 0x0p0f);
                    chr->work[0] |= 2;
                }
                if (flag) {
                    BtlAnim_Request(chr, 0x1A, 0x0p0f);
                    BtlChar_GetPos(chr)->unk98 *= 0x800000p-24f;
                }
                break;
            case 0x1A:
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                break;
            case 0x15:
                if (BtlInput_TestAction(chr, 0x17, 1)) {
                    chr->work[0] |= 1;
                }
                if (BtlInput_TestAction(chr, 0x18, 1)) {
                    chr->work[0] |= 2;
                }
                if (BtlAnim_GetProgress(chr) > 0x800000p-24f) {
                    if (chr->work[0] & 1) {
                        if (BtlChar_TestFlag(chr, 5)) {
                            BtlAct_Request(chr, 0x19);
                        }
                    }
                    if (chr->work[0] & 2) {
                        BtlAct_Request(chr, 0x1A);
                    }
                }
                break;
        }
        BtlDecide_Main(chr, 0x1800);
        ({ __auto_type __r2l5 = (BtlAct_GetQueued(chr)); __auto_type __r2l6 = (chr); BtlAct_Request(__r2l6, __r2l5); });
    }
}





s32 BtlAct_StepHandler(BtlActEChr *chr, s32 phase) {
    s32 voice;
    s32 anim;
    f32 yaw;
    f32 speed;

    if (phase == 0) {
        anim = 0;
        voice = -1;
        if (BtlAct_GetHeight(chr) < 0xa00000p-21f) {
            BtlChar_ClearFlag(chr, 0xE);
        }
        yaw = BtlOpp_GetYaw(chr);
        switch (BtlAct_GetCurrent(chr)) {
            case 0x1B:
                anim = BtlChar_TestFlag(chr, 0xE) ? 0x28 : 0x1C;
                voice = 9;
                yaw = BtlUtil_WrapAngle(yaw + 0xc90fdap-22f);
                break;
            case 0x1C:
                anim = BtlChar_TestFlag(chr, 0xE) ? 0x29 : 0x1D;
                voice = 8;
                yaw = BtlUtil_WrapAngle(yaw - 0xc90fdap-23f);
                break;
            case 0x1D:
                anim = BtlChar_TestFlag(chr, 0xE) ? 0x2A : 0x1E;
                voice = 8;
                yaw = BtlUtil_WrapAngle(yaw + 0xc90fdap-23f);
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlChar_GetPos(chr)->vel.x = Mathf_Sin(yaw);
        BtlChar_GetPos(chr)->vel.y = 0x0p0f;
        BtlChar_GetPos(chr)->vel.z = Mathf_Cos(yaw);
        if (BtlChar_TestFlag(chr, 0xE)) {
            BtlCharSnd_PlayCommon(chr, 0x1F);
        } else if (BtlAct_GetCurrent(chr) == 0x1B) {
            BtlCharSnd_PlayCommon(chr, 0x1F);
        } else {
            BtlCharSnd_PlayBank8(chr, 1);
        }
        if (voice >= 0) {
            BtlChar_PlayVoice(chr, voice);
        }
    }
    if (phase == 1) {
        speed = 0x0p0f;
        yaw = BtlAnim_GetProgress(chr);

        if (BtlAnim_Advance(chr, 0)) {
            chr->work[1] = 1;
        }
        if (BtlAnim_GetProgress(chr) < 0xccccccp-26f) {
            BtlChar_SetFlag(chr, 0x42);
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x1C:
            case 0x28:
                if (0xccccccp-27f < yaw && yaw < 0x999999p-24f) {
                    speed = BtlMoveParam_GetSpeed(chr, 0xB);
                } else {
                    speed = 0x0p0f;
                }
                break;
            case 0x1D:
            case 0x1E:
            case 0x29:
            case 0x2A:
                if (0xccccccp-27f < yaw && yaw < 0x999999p-24f) {
                    yaw = BtlMoveParam_GetSpeed(chr, 0xC);
                    speed = BtlAnim_GetLength(chr);
                    speed /= BtlAnim_GetStep(chr);
                    speed = BtlAct_ScaleSpeedByDist(chr, yaw, 0xc90fdap-23f, speed * 0xffffffp-25f);
                } else {
                    speed = 0x0p0f;
                }
                break;
        }
        BtlMove_Step(chr, 2, 5, 6, speed, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x88);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlMember_GetActiveGauge(chr)->unk28) {
            BtlChar_SetFlag(chr, 0x96);
        }
        BtlMove_RequestOrbit(chr, 0xa00000p-21f, 0xa00000p-20f);
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x1C) {
            yaw = BtlParam_GetUnk6C(chr);
        } else {
            yaw = BtlParam_GetUnk68(chr);
        }
        if (chr->work[1]) {
            BtlAct_Request(chr, 0xB);
            anim = 1;
            if (BtlInput_IsHeld(chr, 0x20)) {
                anim = 0x11;
            }
            BtlDecide_Main(chr, anim);
            ({ __auto_type __r2l7 = (BtlAct_GetQueued(chr)); __auto_type __r2l8 = (chr); BtlAct_Request(__r2l8, __r2l7); });
        }
        if (!BtlAct_HasQueued(chr) && BtlAnim_GetProgress(chr) > 0xccccccp-25f) {
            BtlDecide_Main(chr, 0x14000);
            BtlDecide_Attack(chr, 0x83);
        }
        if (yaw < BtlAnim_GetProgress(chr)) {
            ({ __auto_type __r2l9 = (BtlAct_GetQueued(chr)); __auto_type __r2l10 = (chr); BtlAct_Request(__r2l10, __r2l9); });
        }
    }
}


s32 BtlAct_StepInHandler(BtlActEChr *chr, s32 phase) {
    f32 speed;
    f32 accel;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x1B, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x1F);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        if (BtlAnim_GetProgress(chr) < 0x999999p-25f) {
            BtlChar_SetFlag(chr, 0x42);
        }
        if (BtlAnim_GetProgress(chr) < 0xb33333p-24f) {
            speed = BtlMoveParam_GetSpeed(chr, 0xA);
            accel = 0x9c4000p-10f;
        } else {
            speed = 0x0p0f;
            accel = 0xed0979p-24f;
        }
        BtlMove_Step(chr, 2, 1, 3, speed, accel);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x88);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlMember_GetActiveGauge(chr)->unk28) {
            BtlChar_SetFlag(chr, 0x96);
        }
    }
    if (phase == 2) {
        switch (BtlAct_GetCurrent(chr)) {
            case 0x1E:
                BtlDecide_Attack(chr, 0x1C00803);
                if (BtlAnim_GetProgress(chr) > 0x800000p-24f) {
                    ({ __auto_type __r2l11 = (BtlAct_GetQueued(chr)); __auto_type __r2l12 = (chr); BtlAct_Request(__r2l12, __r2l11); });
                }
                if (BtlDecide_Attack(chr, 0x40)) {
                    ({ __auto_type __r2l13 = (BtlAct_GetQueued(chr)); __auto_type __r2l14 = (chr); BtlAct_Request(__r2l14, __r2l13); });
                }
                break;
            case 0x1F:
                BtlDecide_Attack(chr, 0x2000030);
                BtlDecide_QueueAttack(chr, 0x8F);
                BtlDecide_QueueAttack(chr, 0x8D);
                BtlDecide_QueueAttack(chr, 0x8E);
                if (BtlAnim_GetProgress(chr) > 0x999999p-25f) {
                    ({ __auto_type __r2l15 = (BtlAct_GetQueued(chr)); __auto_type __r2l16 = (chr); BtlAct_Request(__r2l16, __r2l15); });
                }
                break;
        }
    }
}





s32 BtlAct_VanishStepHandler(BtlActEChr *chr, s32 phase) {
    Vec4 dir;
    Vec4 delta;
    Vec4 oppVel;
    s32 * __ptr32 __uptr counter = &chr->work[2];
    BtlActEPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 yaw;
    f32 c;
    f32 sn;

    if (phase == 0) {
        BtlAnim_Play(chr, 0xF6, 0x999999p-26f);
        if (BtlAct_GetPrev(chr) == 0x44) {
            BtlChar_SetHeldFlag(chr, 0x83);
            ({ __auto_type __r2l17 = (BtlParam_GetAmountA(chr)); __auto_type __r2l18 = (chr); BtlMember_SpendKi(__r2l18, __r2l17, 0); });
        }
        if (BtlChar_TestFlag(chr, 0x74) || BtlChar_TestFlag(chr, 0x75) || BtlChar_TestFlag(chr, 0x76)) {
            chr->work[0] |= 1;
            BtlChar_SetFlag(chr, 0x12C);
            BtlEvent_Raise(chr->player, 0x41);
            BtlChar_SetFrameBits(chr, 0x8000);
            BtlChar_AddStageTimer(0x800000p-22f);
        }
        *counter = 7;
        BtlChar_SetFxBit(chr, 0xC);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        switch (BtlAct_GetCurrent(chr)) {
            case 0x21:
            case 0x22:
                if (BtlChar_TestFlag(chr, 0x13)) {
                    BtlOpp_GetTargetRot(chr, &dir);
                    if (__builtin_fabsf(BtlUtil_WrapAngle(pose->facing - dir.y)) > 0xc90fdap-23f) {
                        BtlChar_PlayVoice(chr, 0x1D);
                    }
                }
                break;
        }
        if (BtlChar_TestFlag(chr, 0x78)) {
            chr->work[0] |= 2;
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            chr->work[0] |= 1;
        }
        if (!(chr->work[0] & 1)) {
            BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            if (*counter == 7) {
                Vec4_SetZero(&dir);
                BtlOpp_GetDelta(chr, &delta);
                Vec3_Normalize(&delta, &delta);
                yaw = -BtlOpp_GetYaw(chr);
                switch (BtlAct_GetCurrent(chr)) {
                    case 0x21:
                        dir.x = (-0x800000p-23f);
                        break;
                    case 0x22:
                        dir.x = 0x800000p-23f;
                        break;
                    case 0x23:
                        dir.y = delta.y;
                        dir.z = Port_sqrtf(0x800000p-23f - delta.y * delta.y);
                        break;
                    case 0x20:
                        dir.z = (-0x800000p-23f);
                        break;
                }
                Vec3_Normalize(&dir, &dir);
                c = Mathf_Cos(yaw);
                sn = Mathf_Sin(yaw);
                pose->vel.x = dir.x * c - dir.z * sn;
                pose->vel.y = dir.y;
                pose->vel.z = dir.x * sn + dir.z * c;
            }
            --*counter;
            if (*counter >= 2) {
                c = ({ __auto_type __r2l19 = (0xc00000p-21f); __auto_type __r2l20 = (0xc90fdap-22f); __auto_type __r2l21 = (BtlMoveParam_GetSpeed(chr, 0x12)); __auto_type __r2l22 = (chr); BtlAct_ScaleSpeedByDist(__r2l22, __r2l21, __r2l20, __r2l19); });
            } else if (*counter == 1) {
                c = 0x0p0f;
                BtlChar_SetFxBit(chr, 0xD);
            } else {
                c = 0x0p0f;
            }
            BtlMove_Step(chr, 2, 5, 7, c, 0x9c4000p-10f);
            BtlMove_ApplyGravity(chr);
            if (!(chr->work[0] & 2)) {
                if (BtlChar_TestFlag(chr, 5)) {
                    BtlOpp_GetVelocity(chr, &oppVel);
                    Vec4_Add(&pose->pos, &pose->pos, &oppVel);
                }
            }
            BtlChar_SetFlag(chr, 0xB);
        }
        BtlMove_RequestOrbit(chr, 0xa00000p-21f, 0xa00000p-20f);
        BtlChar_SetFlag(chr, 0x88);
        BtlChar_SetFxBit(chr, 0x3A);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        if (BtlChar_TestFlag(chr, 0x83)) {
            BtlChar_SetFlag(chr, 0x85);
        }
    }
    if (phase == 2) {
        if (!BtlAct_HasQueued(chr)) {
            BtlDecide_Attack(chr, 3);
        }
        if (*counter <= 0) {
            BtlAct_Request(chr, 0xB);
            ({ __auto_type __r2l23 = (BtlAct_GetQueued(chr)); __auto_type __r2l24 = (chr); BtlAct_Request(__r2l24, __r2l23); });
        }
    }
}


s32 BtlAct_VanishBehindHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr counter = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, 0xF6, 0x999999p-26f);
        ({ __auto_type __r2l25 = (BtlParam_GetAmountB(chr)); __auto_type __r2l26 = (chr); BtlMember_SpendKi(__r2l26, __r2l25, 0); });
        BtlChar_SetFxBit(chr, 0xC);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_PlayVoice(chr, 0x1D);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        *counter = 7;
        BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
    }
    if (phase == 1) {
        if (!BtlAnim_Advance(chr, 0)) {
            BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            --*counter;
            if (*counter >= 2) {
                BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                BtlChar_GetPos(chr)->unk9C = 0x0p0f;
            } else if (*counter == 1) {
                BtlChar_SetFxBit(chr, 0xD);
                if (!BtlChar_TestFlag(chr, 0xBA)) {
                    BtlMove_WarpBehindOpponent(chr, 0x0p0f);
                    BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
                    BtlMove_TurnPitch(chr, 1, 0xc90fdap-22f);
                    BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
                    BtlMove_SetDirection(chr, 3);
                    BtlChar_SetFlag(chr, 0x3F);
                    BtlChar_SetFlag(chr, 0xB);
                    BtlChar_SetFlag(chr, 0xCC);
                    BtlChar_SetFlag(chr, 0x24);
                }
            }
            BtlChar_SetFlag(chr, 0xB);
        }
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
    }
    if (phase == 2) {
        if (!BtlAct_HasQueued(chr)) {
            BtlDecide_Attack(chr, 3);
        }
        if (*counter <= 0) {
            BtlAct_Request(chr, 0xB);
            ({ __auto_type __r2l27 = (BtlAct_GetQueued(chr)); __auto_type __r2l28 = (chr); BtlAct_Request(__r2l28, __r2l27); });
        }
    }
}





void BtlAct_RecoverHandler(BtlActEChr *chr, s32 phase) {
    if (phase == 0) {
        BtlActEPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
        s32 anim = 0xFE;

        if (BtlAct_IsAirMotion(chr, 0)) {
            pose->facing = BtlUtil_WrapAngle(pose->facing + 0xc90fdap-22f);
        }
        switch (BtlAct_GetCurrent(chr)) {
            case 0x25:
            case 0x26:
                anim = 0xFE;
                break;
            case 0x27:
                anim = 0xFF;
                break;
            case 0x29:
                anim = 0x100;
                pose->unk98 = 0x0p0f;
                pose->rot.y = pose->facing = BtlUtil_WrapAngle(pose->facing + 0xc90fdap-22f);
                break;
            case 0x28:
                anim = 0x101;
                break;
            case 0x2A:
                anim = 0x102;
                pose->unk98 = 0x0p0f;
                pose->rot.y = pose->facing = BtlUtil_WrapAngle(pose->facing + 0xc90fdap-22f);
                break;
        }
        BtlAnim_Play(chr, anim, 0x0p0f);
        BtlChar_SetHeldFlag(chr, 0xE);
        ({ __auto_type __r2l29 = (BtlParam_GetRecoverKiCost(chr)); __auto_type __r2l30 = (chr); BtlMember_SpendKi(__r2l30, __r2l29, 0); });
        BtlCharSnd_PlayCommon(chr, 0x21);
    }
    if (phase == 1) {
        switch (BtlAct_GetCurrent(chr)) {
            case 0x26:
                BtlAnim_Advance(chr, 0);
                if (BtlAnim_GetProgress(chr) > 0xccccccp-25f) {
                    BtlAct_Request(chr, 0xF);
                }
                break;
            case 0x25:
            case 0x27:
            case 0x29:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                break;
            case 0x28:
            case 0x2A:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0x19);
                }
                break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x33);
    }
}






f32 BtlAct_PlayAttackPart(BtlActEChr *chr, BtlActEAttack *atk, s32 frame, f32 time) {
    BtlActEObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (frame < atk->parts - 1) {
        BtlAnim_PlaySub(chr, atk->motion[frame]);
        time += obj->unkBDC * 0xf00000p-19f / 0xf00000p-18f / atk->unk10;
    } else if (frame == atk->parts - 1) {
        s32 n;

        BtlAnim_PlaySub(chr, atk->motion[frame]);
        n = BtlObjAnim_QueryEvent(obj, 1, 1, 0);
        n += BtlObjAnim_QueryEvent(obj, 2, 1, 0);
        time += (f32)n * 0x800000p-24f * 0xf00000p-19f / 0xf00000p-18f;
        time = Port_floorf(time + 0x800000p-24f);
    }
    return time;
}


void BtlAct_VanishAttackHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[3];
    s32 * __ptr32 __uptr step = &chr->work[2];

    if (phase == 0) {
        BtlChar_SetFxBit(chr, 0xC);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        BtlAnim_AdvanceThen(chr, 0x26, 0x999999p-26f, 0);
        chr->nextAttack.unk18 = BtlAct_PlayAttackPart(chr, &chr->nextAttack, chr->actionFrame, chr->nextAttack.unk18);
        switch (*step) {
            case 0:
                if (++*timer >= 4) {
                    BtlChar_SetFlag(chr, 0xB);
                }
                if (*timer >= 6) {
                    *timer = 0;
                    ++*step;
                }
                break;
            case 1:
                BtlMove_SnapToOpponent(chr);
                BtlChar_SetFlag(chr, 0xB);
                BtlChar_SetFlag(chr, 0xCC);
                if (BtlAct_HasQueued(chr)) {
                    ({ __auto_type __r2l31 = (BtlAct_GetQueued(chr)); __auto_type __r2l32 = (chr); BtlAct_Request(__r2l32, __r2l31); });
                } else {
                    BtlAct_Request(chr, 0xB);
                }
                break;
        }
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}


void BtlAct_VanishAttackQuickHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr step = &chr->work[2];

    if (phase == 0) {
        BtlChar_SetFxBit(chr, 0xC);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        BtlAnim_AdvanceThen(chr, 0x26, 0x999999p-26f, 0);
        chr->nextAttack.unk18 = BtlAct_PlayAttackPart(chr, &chr->nextAttack, chr->actionFrame, chr->nextAttack.unk18);
        switch (*step) {
            case 0:
                BtlChar_SetFlag(chr, 0xB);
                ++*step;
                break;
            case 1:
                BtlMove_SnapToOpponent(chr);
                BtlChar_SetFlag(chr, 0xB);
                BtlChar_SetFlag(chr, 0xCC);
                if (BtlAct_HasQueued(chr)) {
                    ({ __auto_type __r2l33 = (BtlAct_GetQueued(chr)); __auto_type __r2l34 = (chr); BtlAct_Request(__r2l34, __r2l33); });
                } else {
                    BtlAct_Request(chr, 0xB);
                }
                break;
        }
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}


void BtlAct_WarpBehindAttackHandler(BtlActEChr *chr, s32 phase) {
    if (phase == 1) {
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        if (!BtlChar_TestFlag(chr, 0xBA)) {
            BtlMove_WarpBehindOpponent(chr, 0x0p0f);
            BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
            BtlMove_TurnPitch(chr, 1, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
            BtlMove_SetDirection(chr, 3);
            BtlChar_SetFlag(chr, 0x3F);
            BtlChar_SetFlag(chr, 0xB);
            BtlChar_SetFlag(chr, 0xCC);
            BtlChar_SetFlag(chr, 0x24);
        }
        if (BtlAct_HasQueued(chr)) {
            ({ __auto_type __r2l35 = (BtlAct_GetQueued(chr)); __auto_type __r2l36 = (chr); BtlAct_Request(__r2l36, __r2l35); });
        } else {
            BtlAct_Request(chr, 0xB);
        }
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}


void BtlAct_WarpAheadAttackHandler(BtlActEChr *chr, s32 phase) {
    if (phase == 1) {
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        if (!BtlChar_TestFlag(chr, 0xBA)) {
            BtlMove_WarpAheadOfOpponent(chr, chr->nextAttack.unk18);
            BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
            BtlMove_TurnPitch(chr, 1, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
            BtlMove_SetDirection(chr, 3);
            BtlChar_SetFlag(chr, 0x3F);
            BtlChar_SetFlag(chr, 0xB);
            BtlChar_SetFlag(chr, 0xCC);
            BtlChar_SetFlag(chr, 0x24);
        }
        if (BtlAct_HasQueued(chr)) {
            ({ __auto_type __r2l37 = (BtlAct_GetQueued(chr)); __auto_type __r2l38 = (chr); BtlAct_Request(__r2l38, __r2l37); });
        } else {
            BtlAct_Request(chr, 0xB);
        }
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}





s32 BtlAct_SlideToAttackHandler(BtlActEChr *chr, s32 phase) {
    Vec4 point;
    Vec4 target;
    Vec4 * __ptr32 __uptr step = (Vec4 * __ptr32 __uptr )&chr->work[12];
    s32 * __ptr32 __uptr counter = &chr->work[2];
    Vec4 * __ptr32 __uptr face = (Vec4 * __ptr32 __uptr )&chr->work[16];
    BtlActEPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (phase == 0) {
        f32 dist = 0x0p0f;
        f32 angle = 0x0p0f;
        f32 extra = 0x0p0f;
        s32 frames = 4;

        switch (BtlAct_GetCurrent(chr)) {
            case 0x2F:
                angle = (-0x9c61a9p-24f);
                dist = 0xb00000p-20f;
                extra = 0x800000p-23f;
                frames = 4;
                break;
            case 0x30:
                angle = (-0x9c61a9p-23f);
                dist = 0x800000p-20f;
                break;
        }
        BtlMove_CalcApproachPoint(chr, &point, &target, chr->nextAttack.unk1C, angle, dist, dist + frames + extra);
        Vec4_Sub(step, &point, &pose->pos);
        Vec4_Scale(step, step, 0x800000p-25f);
        Vec4_Copy(face, &target);
    }
    if (phase == 1) {
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        Vec4_Add(&pose->pos, &pose->pos, step);
        if (++*counter == 4) {
            if (BtlAct_HasQueued(chr)) {
                ({ __auto_type __r2l39 = (BtlAct_GetQueued(chr)); __auto_type __r2l40 = (chr); BtlAct_Request(__r2l40, __r2l39); });
            } else {
                BtlAct_Request(chr, 0xB);
            }
        }
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0xB);
        BtlChar_SetFlag(chr, 0xCC);
        BtlChar_SetFlag(chr, 0x24);
    }
    if (phase == 3) {
        BtlMove_TurnToPoint(chr, face, 0xc90fdap-22f, 0xc90fdap-22f);
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}





void BtlAct_RushToAttackHandler(BtlActEChr *chr, s32 phase) {
    f32 * __ptr32 __uptr lead = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 * __ptr32 __uptr counter = &chr->work[2];
    s32 reach;
    s32 stuck;
    f32 speed;
    f32 accel;

    if (phase == 0) {
        BtlAnim_Play(chr, 0xD, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_SetFlag(chr, 0xD1);
        ({ __auto_type __r2l41 = (BtlParam_GetDashSound(chr)); __auto_type __r2l42 = (chr); BtlCharSnd_PlayCommon(__r2l42, __r2l41); });
        BtlChar_SetVibration(chr, 0xccccccp-24f, 0xccccccp-26f);
    }
    if (phase == 1) {
        speed = 0x0p0f;
        *lead = BtlAct_PlayAttackPart(chr, &chr->nextAttack, chr->actionFrame, *lead);
        accel = 0xed0979p-24f;
        switch (BtlAnim_GetId(chr)) {
            case 0xD:
                BtlAnim_AdvanceLoop(chr, 0);
                speed = chr->nextAttack.unk1C;
                accel = 0x9c4000p-10f;
                BtlChar_SetFxBit(chr, 4);
                if (BtlChar_TestFlag(chr, 0xF)) {
                    BtlChar_SetFxBit(chr, 0x30);
                }
                BtlChar_SetFlag(chr, 9);
                BtlChar_SetFlag(chr, 0x50);
                BtlChar_SetFlag(chr, 0x51);
                BtlChar_SetFxBit(chr, 9);
                break;
            case 0xE:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                break;
        }
        BtlMove_Step(chr, 2, 1, 3, speed, accel);
        BtlMove_ApplyGravity(chr);
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0xD) {
            reach = 0;
            stuck = 0;
            if (BtlOpp_GetClosingTime(chr) < *lead) {
                reach = 1;
            }
            if (BtlMove_IsBlockedByOpponent(chr)) {
                reach = 1;
            }
            if (Vec3_Length(&BtlChar_GetPos(chr)->unk40) < 0xed0979p-24f) {
                if (++*counter >= 8) {
                    stuck = 1;
                }
            } else {
                *counter = 0;
            }
            if (!BtlChar_TestFlag(chr, 5)) {
                reach = 1;
            }
            if (reach || stuck) {
                BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                if (BtlAct_HasQueued(chr) && !stuck) {
                    ({ __auto_type __r2l43 = (BtlAct_GetQueued(chr)); __auto_type __r2l44 = (chr); BtlAct_Request(__r2l44, __r2l43); });
                } else {
                    BtlAnim_Request(chr, 0xE, 0x0p0f);
                }
            }
        }
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}


void BtlAct_HopBackAttackHandler(BtlActEChr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0x28, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x1F);
    }
    if (phase == 1) {
        f32 speed = BtlMoveParam_GetSpeed(chr, 0xB);

        BtlAnim_Advance(chr, 0);
        if (BtlAnim_GetProgress(chr) > 0x800000p-24f) {
            if (BtlAct_HasQueued(chr)) {
                ({ __auto_type __r2l45 = (BtlAct_GetQueued(chr)); __auto_type __r2l46 = (chr); BtlAct_Request(__r2l46, __r2l45); });
            } else {
                BtlAct_Request(chr, 0xB);
            }
        }
        BtlMove_Step(chr, 2, 5, 4, speed, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
    }
    if (phase == 3) {
        BtlChar_SetHeldFlag(chr, 0xDD);
    }
}





s32 BtlAct_CircleDashHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr counter = &chr->work[2];
    f32 * __ptr32 __uptr baseYaw = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 flag;
    f32 lean;
    f32 speed;

    if (phase == 0) {
        BtlActEPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

        BtlAnim_Play(chr, 0x2D, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_PlayVoice(chr, 5);
        BtlChar_SetFxBit(chr, 6);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        if (0x0p0f < BtlOpp_GetYawFromItsFacing(chr)) {
            chr->work[0] |= 1;
        }
        *baseYaw = BtlUtil_WrapAngle(pose->rot.y + 0xc90fdap-22f);
    }
    if (phase == 1) {
        flag = 0;
        lean = 0x0p0f;
        switch (BtlAnim_GetId(chr)) {
            case 0x2D:
                BtlAnim_AdvanceThen(chr, 0x19, 0x999999p-26f, 0);
                lean = 0x800000p-23f;
                break;
            case 0x19:
                BtlAnim_AdvanceLoop(chr, 0);
                lean = 0x800000p-23f;
                flag = 1;
                if (BtlAnim_IsNew(chr)) {
                    ({ __auto_type __r2l47 = (BtlParam_GetDashSound(chr)); __auto_type __r2l48 = (chr); BtlCharSnd_PlayCommon(__r2l48, __r2l47); });
                    BtlChar_Vibrate(chr, lean, 0x999999p-25f);
                    ChrCam_RequestCut(chr, 1, 4);
                }
                break;
            case 0x1A:
                BtlAnim_SetDuration(chr, 0x999999p-25f);
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if (flag) {
            speed = BtlMoveParam_GetSpeed(chr, 0x13);
            if (({ __auto_type __r2l49 = (speed); __auto_type __r2l50 = (*baseYaw); __auto_type __r2l51 = (BtlOpp_GetSeenAction(chr) == 0xD5); __auto_type __r2l52 = (chr->work[0] & 1); __auto_type __r2l53 = (chr); BtlMove_CircleOpponent(__r2l53, __r2l52, __r2l51, __r2l50, __r2l49); })) {
                chr->work[0] |= 2;
            }
            BtlChar_SetFlag(chr, 9);
            BtlChar_SetFlag(chr, 0x50);
            BtlChar_SetFlag(chr, 0x51);
            BtlChar_SetFxBit(chr, 4);
            BtlChar_SetFlag(chr, 0x47);
        } else {
            BtlMove_Step(chr, (chr->work[0] & 2) ? 2 : 6, 6, 7, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        ({ __auto_type __r2l54 = (BtlChar_GetPos(chr)->speed * lean); __auto_type __r2l55 = (chr); BtlMove_SetLeanX(__r2l55, __r2l54); });
        BtlChar_SetFlag(chr, 0x89);
    }
    if (phase == 2) {
        flag = 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x2D:
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    flag = 1;
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                break;
            case 0x19:
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    flag = 1;
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                if (chr->work[0] & 2) {
                    flag = 1;
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                if (({ __auto_type __r2l56 = (BtlMoveParam_GetKiCost(chr, 3)); __auto_type __r2l57 = (chr); BtlMember_SpendKi(__r2l57, __r2l56, 0); })) {
                    flag = 1;
                    BtlChar_GetPos(chr)->unk98 *= 0xccccccp-26f;
                }
                if (!BtlChar_TestFlag(chr, 5)) {
                    flag = 1;
                }
                if (Vec3_Length(&BtlChar_GetPos(chr)->unk40) < 0x9425ecp-20f) {
                    if (++*counter >= 6) {
                        flag = 1;
                        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                    }
                } else {
                    *counter = 0;
                }
                break;
            case 0x1A:
                break;
        }
        if (flag) {
            BtlAnim_Request(chr, 0x1A, 0x999999p-26f);
        }
        if (BtlChar_TestFlag(chr, 0x13)) {
            speed = 0xc90fdap-24f;
            if (BtlAnim_GetId(chr) == 0x1A) {
                speed = 0xc90fdap-23f;
            }
            if (__builtin_fabsf(BtlUtil_WrapAngle(BtlOpp_GetYaw(chr) - *baseYaw)) < speed) {
                if (BtlDecide_QueueAttack(chr, 0x90)) {
                    ({ __auto_type __r2l58 = (BtlAct_GetQueued(chr)); __auto_type __r2l59 = (chr); BtlAct_Request(__r2l59, __r2l58); });
                }
                if (BtlDecide_Attack(chr, 0x4000000)) {
                    ({ __auto_type __r2l60 = (BtlAct_GetQueued(chr)); __auto_type __r2l61 = (chr); BtlAct_Request(__r2l61, __r2l60); });
                }
            }
        }
    }
}





void BtlAct_RushDashHandler(BtlActEChr *chr, s32 phase) {
    s32 fast = (BtlParam_GetFlags(chr) >> 20) & 1;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x23, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        if (fast) {
            BtlChar_SetFxBit(chr, 0xE);
            BtlCharSnd_PlayCommon(chr, 0x20);
        } else {
            BtlCharSnd_PlayCommon(chr, 0x31);
        }
        BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
    }
    if (phase == 1) {
        s32 yawMode = 2;
        f32 accel = 0x9c4000p-10f;
        s32 pitchMode = 1;
        f32 speed;

        if (fast) {
            speed = 0x0p0f;
            BtlChar_SetFlag(chr, 0xB);
            BtlChar_SetFlag(chr, 0x42);
            BtlChar_SetFlag(chr, 0x43);
            BtlChar_SetFlag(chr, 0x44);
            BtlChar_SetFlag(chr, 0x45);
            BtlChar_SetFlag(chr, 0x46);
            if (chr->actionFrame != 0) {
                speed = 0xa2f683p-19f;
            }
        } else {
            speed = 0x855554p-19f;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x23:
                BtlAnim_AdvanceThen(chr, 0x24, 0x999999p-26f, 0);
                break;
            case 0x24:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
            case 0x25:
                BtlAnim_SetDuration(chr, 0xccccccp-27f);
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                    BtlChar_GetPos(chr)->unk9C = 0x0p0f;
                }
                speed = 0x0p0f;
                yawMode = 6;
                accel = 0xed0979p-24f;
                pitchMode = 6;
                break;
        }
        BtlMove_Step(chr, yawMode, pitchMode, 3, speed, accel);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFxBit(chr, 9);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x24) {
            if (BtlMove_IsBlockedByOpponent(chr)) {
                BtlAnim_Request(chr, 0x25, 0x0p0f);
            }
        }
        if (BtlDecide_QueueAttack(chr, 0x9C)) {
            ({ __auto_type __r2l62 = (BtlAct_GetQueued(chr)); __auto_type __r2l63 = (chr); BtlAct_Request(__r2l63, __r2l62); });
        }
        if (BtlInput_TestAction(chr, 0x34, 1)) {
            BtlAct_Request(chr, 0x46);
        }
        if (BtlInput_TestAction(chr, 0x5D, 1)) {
            BtlAct_Request(chr, 0xB5);
        }
    }
    if (phase == 3) {
        if (fast) {
            BtlChar_SetFxBit(chr, 0xD);
        }
    }
}





s32 BtlAct_VanishDashHandler(BtlActEChr *chr, s32 phase) {
    s32 flag;

    if (phase == 0) {
        BtlAnim_Play(chr, 0xC, 0x999999p-26f);
        BtlChar_SetFxBit(chr, 0xE);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlMove_TurnYaw(chr, 0, 0xc90fdap-22f);
        BtlMove_TurnPitch(chr, 2, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
    }
    if (phase == 1) {
        flag = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0xC:
                BtlAnim_SetDuration(chr, 0xccccccp-28f);
                BtlAnim_AdvanceThen(chr, 0xD, 0x999999p-26f, 0);
                if (BtlAnim_IsNew(chr)) {
                    flag = 0;
                }
                break;
            case 0xD:
                BtlAnim_AdvanceLoop(chr, 0);
                BtlChar_SetFlag(chr, 0xB);
                break;
            case 0xE:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlAnim_IsNew(chr)) {
                    BtlChar_SetFxBit(chr, 0xD);
                    BtlChar_GetPos(chr)->unk98 = 0x9425ecp-20f;
                }
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
                }
                flag = 0;
                break;
        }
        if (flag) {
            BtlMove_Step(chr, 6, 6, 3, 0x9425ecp-19f, 0x9c4000p-10f);
            BtlChar_SetFlag(chr, 9);
            BtlChar_SetFlag(chr, 0x42);
            BtlChar_SetFlag(chr, 0x43);
            BtlChar_SetFlag(chr, 0x44);
            BtlChar_SetFlag(chr, 0x45);
            BtlChar_SetFlag(chr, 0x46);
            BtlChar_SetFlag(chr, 0x47);
        } else {
            BtlMove_Step(chr, 6, 6, 3, 0x0p0f, 0xed0979p-24f);
        }
        BtlMove_ApplyGravity(chr);
        BtlMove_RequestOrbit(chr, 0xc80000p-18f, 0xc80000p-17f);
        BtlChar_SetFlag(chr, 0xBC);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0xC:
            case 0xD:
                flag = 1; if (chr->actionFrame < 0xD) { flag = 0; }
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) < 0xc90fdap-24f) {
                        flag = 1;
                    }
                }
                if (flag) {
                    BtlAnim_Request(chr, 0xE, 0x999999p-26f);
                }
                break;
            case 0xE:
                BtlDecide_Attack(chr, 3);
                ({ __auto_type __r2l64 = (BtlAct_GetQueued(chr)); __auto_type __r2l65 = (chr); BtlAct_Request(__r2l65, __r2l64); });
                break;
        }
        if (chr->actionFrame >= 7) {
            BtlDecide_Main(chr, 0x20000000);
            ({ __auto_type __r2l66 = (BtlAct_GetQueued(chr)); __auto_type __r2l67 = (chr); BtlAct_Request(__r2l67, __r2l66); });
        }
    }
}




extern s32 gPortClash[2];







void Port_AssistRushVictim(int who,int winner,int damage){
 extern BtlActEChr*BtlChar_Get(s32);extern void BtlMove_SetHeading(BtlActEChr*,f32,f32);extern f32 Port_atan2f(f32,f32);extern s32 gPortTarget[];
 BtlActEChr* __ptr32 __uptr c=BtlChar_Get(who),* __ptr32 __uptr w=BtlChar_Get(winner);BtlActEPose* __ptr32 __uptr p,* __ptr32 __uptr q;s32 old;
 if(!c||!w)return;p=BtlChar_GetPos(c);q=BtlChar_GetPos(w);if(!p||!q)return;
 old=gPortTarget[who];gPortTarget[who]=winner;if(damage>0)BtlMember_Damage(c,damage,0x18B);gPortTarget[who]=old;

 if(BtlAct_IsAirMotion(c,1))({ __auto_type __r2l68 = (0x0p0f); __auto_type __r2l69 = (Port_atan2f(p->pos.x-q->pos.x,p->pos.z-q->pos.z)); __auto_type __r2l70 = (c); BtlMove_SetHeading(__r2l70, __r2l69, __r2l68); });
 else ({ __auto_type __r2l71 = (0x0p0f); __auto_type __r2l72 = (Port_atan2f(q->pos.x-p->pos.x,q->pos.z-p->pos.z)); __auto_type __r2l73 = (c); BtlMove_SetHeading(__r2l73, __r2l72, __r2l71); });
 BtlAct_Request(c,0xD5);
}
void Port_StoryBeamVictim(int who,int winner,int damage){
 extern BtlActEChr*BtlChar_Get(s32);BtlActEChr* __ptr32 __uptr c=BtlChar_Get(who);if(!c)return;
 extern s32 gPortTarget[];s32 old=gPortTarget[who];
 BtlChar_ClearFlag(c,0xFA);BtlChar_ClearFlag(c,0xFB);

 gPortTarget[who]=winner;if(damage>0)BtlMember_Damage(c,damage,0x1C3);gPortTarget[who]=old;
 Port_AssistRushVictim(who,winner,0);
}
# 1370 "/src/src/battle/btl_act_e.c"
void BtlAct_ClashBlowsHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr bonus = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, chr->player == gPortClash[0] ? 0x173 : 0x174, 0x999999p-26f);
        chr->clashCountB = 0;
        if (BtlAct_IsTechniqueId(BtlAct_GetPrev(chr))) {
            chr->work[0] |= 1;
            switch (BtlAct_GetPrevClass(chr)) {
                case 2:
                    *bonus = BtlSuper_GetKiCost(chr, 2) / 2;
                    break;
                case 3:
                    *bonus = BtlSuper_GetKiCost(chr, 3) / 2;
                    break;
                case 4:
                    *bonus = 100000;
                    break;
            }
        }
        BtlChar_ClearFlagRange(chr, 0xBF, 0xC3);
    }

    if(phase==0){extern void Port_ClashCpuReset(int,int,int);Port_ClashCpuReset(chr->player,chr->clashCountB,0);}


    extern int Port_ClashCpuPoint(int,int,int);

    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x173:
            case 0x174:
                BtlAnim_AdvanceLoop(chr, 0);
                BtlChar_SetFlag(chr, 0xE6);
                BtlChar_SetFlag(chr, 0xED);
                if (BtlInput_TestAction(chr, 0x33, 1)) {


                    if(Port_ClashCpuPoint(chr->player,chr->actionFrame,0)){

                    BtlAct_CountAndMarkOpponent(chr);

                    Port_ClashLog(chr->player, "blow clash", 1, chr->clashCountB, chr->actionFrame);
                    }

                } else if (BtlMember_HasAbility(chr, 0x6A)) {
                    if (chr->actionFrame % 28 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                } else if (BtlMember_HasAbility(chr, 0x69)) {
                    if (chr->actionFrame % 8 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                } else if (BtlMember_HasAbility(chr, 0x68)) {
                    if (chr->actionFrame % 5 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                } else {
                    if (chr->actionFrame % 4 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                }
                if (chr->work[0] & 1) {
                    if (chr->actionFrame % 15 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                }
                if (BtlMember_HasAbility(chr, 0x14)) {
                    if (chr->actionFrame % 5 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                } else if (BtlMember_HasAbility(chr, 0x13)) {
                    if (chr->actionFrame % 11 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                } else if (BtlMember_HasAbility(chr, 0x12)) {
                    if (chr->actionFrame % 17 == 0) {
                        BtlAct_CountAndMarkOpponent(chr);
                    }
                }
                chr->unkD48 = 30;
                if (BtlChar_TestFlag(chr, 0xBF)) {
                    BtlAnim_Request(chr, 0x175, 0x999999p-26f);
                    BtlAct_CountAndMarkOpponent(chr);
                    chr->unkD48 = 0;
                    if (*bonus > 0) {
                        BtlMember_AddKi(chr, *bonus);
                        if (BtlChar_TestFlag(chr, 6)) {
                            BtlMember_AddMaxPower(chr, 30000);
                        }
                    }
                }
                if (BtlChar_TestFlag(chr, 0xC0)) {
                    BtlAnim_Request(chr, 0x176, 0x999999p-26f);
                }
                break;
            case 0x175:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                break;
            case 0x176:
                if (BtlAnim_Advance(chr, 0)) {

                    {extern void Port_AssistRushLaunch(int);Port_AssistRushLaunch(chr->player);}

                    BtlAct_Request(chr, 0xD5);
                }
                if (BtlAnim_PassedRatio(chr, 0x800000p-24f)) {

                    {extern int Port_AssistRushLocal(void),Port_AssistRushFinish(int,int,int);
                     if(Port_AssistRushLocal())({ __auto_type __r2l82 = (({ __auto_type __r2l74 = (BtlOpp_GetClashCountB(chr)); __auto_type __r2l75 = (chr->player); Port_AssistRushFinish(__r2l75, __r2l74, 60); })); __auto_type __r2l83 = (chr); BtlMember_Damage(__r2l83, __r2l82, 0x18B); });
                     else ({ __auto_type __r2l76 = (BtlOpp_GetClashCountB(chr)*60); __auto_type __r2l77 = (chr); BtlMember_Damage(__r2l77, __r2l76, 8); });}



                    BtlChar_PlayVoice(chr, 0x1A);
                }
                BtlChar_SetFlag(chr, 0x95);
                BtlChar_SetFlag(chr, 0x96);
                break;
        }
        BtlMove_SteerAtOpponent(chr, 0xed0979p-24f, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f, 0xc90fdap-24f);
        BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
        BtlChar_GetPos(chr)->facing = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->facing + 0x800000p-24f);
        BtlMove_SetDirection(chr, 3);
        BtlMove_Advance(chr, 0xed0979p-24f, 0x9c4000p-10f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x128);
        BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-27f);
        BtlChar_SetFlag(chr, 0xD2);
        BtlChar_SetFlag(chr, 0x134);
        BtlChar_SetFlag(chr, 0xEE);
        BtlChar_SetFlag(chr, 0x13B);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
    }
    if (phase == 3) {
        chr->clashCountB = 0;
        BtlChar_ClearFlagRange(chr, 0xBF, 0xC3);
    }
}


s32 BtlAct_ClashVanishHandler(BtlActEChr *chr, s32 phase) {
    s32 * __ptr32 __uptr counter = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, 0xF6, 0xccccccp-27f);
        chr->clashCountB = 0;
        BtlChar_SetFxBit(chr, 0xC);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlChar_SetFlag(chr, 0xB);
            if (++*counter >= 7) {
                BtlAct_Request(chr, 0xFC);
            }
        }
        BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x128);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
    }
}







s32 BtlAct_ClashExchangeHandler(BtlActEChr *chr, s32 phase) {
    BtlActEClashC * __ptr32 __uptr c = &gBtlChars->clashC;
    s32 * __ptr32 __uptr counter = &chr->work[2];
    s32 wait;
    f32 duration;
    f32 speed;

    if (phase == 0) {
        s32 anim = 0;

        if (BtlAct_GetPrev(chr) != 0xFC) {
            chr->unkE54 = 0;
        } else {
            chr->unkE54++;
        }
        switch (chr->unkE54 % 4) {
            case 0:
                anim = 0x4C;
                break;
            case 1:
                anim = 0x3B;
                break;
            case 2:
                anim = 0x4F;
                break;
            case 3:
                anim = 0x40;
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlAnim_EnableHandle(chr);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_RequestPlaceOnPath(chr);
        chr->unkE58 = -1;
    }
    if (phase == 1) {
        duration = 0xccccccp-25f;
        speed = 0x0p0f;
        wait = 15;
        switch (c->level) {
            case 0:
                duration = 0x800000p-24f;
                wait = 18;
                break;
            case 1:
                break;
            case 2:
                wait = 12;
                duration = 0x999999p-25f;
                break;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x3B:
            case 0x40:
            case 0x4C:
            case 0x4F:
                if (*counter < wait) {
                    ++*counter;
                    BtlChar_SetFlag(chr, 0xB);
                } else {
                    BtlAnim_SetDuration(chr, duration);
                    BtlAnim_Advance(chr, 0);
                    if (BtlAnim_GetProgress(chr) < 0xccccccp-27f) {
                        BtlChar_SetFlag(chr, 0xB);
                    } else {
                        speed = 0x9425ecp-19f;
                    }
                    if (BtlAnim_PassedRatio(chr, 0xccccccp-27f)) {
                        BtlChar_SetFxBit(chr, 0xC);
                        BtlChar_Vibrate(chr, 0x800000p-23f, 0x999999p-25f);
                        if (chr->player == gPortClash[0]) {
                            BtlChar_SetFxBit(chr, 0x2D);
                            BtlCharSnd_PlayCommon(chr, 0x4F);
                            BtlCharSnd_PlayCommon(chr, 0x4B);
                        }
                    }
                    if (BtlAnim_GetProgress(chr) > 0xb33333p-24f) {
                        BtlChar_SetFlag(chr, 0xB);
                        BtlChar_SetFlag(chr, 0xC4);
                    }
                }
                if (chr->actionFrame > 0) {
                    BtlChar_SetFlag(chr, c->pick + 0xE9);
                    if (chr->unkE58 == -1) {
                        if (BtlInput_IsPressed(chr, 0x78000000)) {
                            if (BtlInput_IsPressed(chr, 0x8000000 << c->pick)) {
                                chr->unkE58 = chr->actionFrame;
                                if (!chr->injected) {
                                    BtlCharSnd_PlayCommonFar(chr, 0x14);
                                }
                            } else if (c->prevPick < 0 || !BtlInput_IsPressed(chr, 0x8000000 << c->prevPick)) {
                                chr->unkE58 = -2;
                            }
                        }
                    }
                }
                BtlChar_SetFlag(chr, 0x18);
                chr->unkD48 = 30;
                break;
            case 0x175:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                break;
            case 0x176:
                if (BtlAnim_Advance(chr, 0)) {

                    {extern void Port_AssistRushLaunch(int);Port_AssistRushLaunch(chr->player);}

                    BtlAct_Request(chr, 0xD5);
                }
                if (BtlAnim_PassedRatio(chr, 0x800000p-24f)) {

                    {extern int Port_AssistRushLocal(void),Port_AssistRushFinish(int,int,int);
                     if(Port_AssistRushLocal())({ __auto_type __r2l84 = (({ __auto_type __r2l78 = (BtlOpp_GetClashCountB(chr)); __auto_type __r2l79 = (chr->player); Port_AssistRushFinish(__r2l79, __r2l78, 600); })); __auto_type __r2l85 = (chr); BtlMember_Damage(__r2l85, __r2l84, 0x18B); });
                     else ({ __auto_type __r2l80 = (BtlOpp_GetClashCountB(chr)*600); __auto_type __r2l81 = (chr); BtlMember_Damage(__r2l81, __r2l80, 8); });}



                    BtlChar_PlayVoice(chr, 0x1A);
                }
                BtlChar_SetFlag(chr, 0x95);
                BtlChar_SetFlag(chr, 0x96);
                break;
        }
        BtlMove_Step(chr, 2, 5, 2, speed, 0x9c4000p-10f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x128);
        BtlChar_SetFlag(chr, 0x134);
        BtlChar_SetFlag(chr, 0xEE);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x91);
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0xC5)) {
            BtlAct_Request(chr, 0xFC);
        }
        if (BtlChar_TestFlag(chr, 0xC6)) {
            BtlAct_Request(chr, 0xB);
        }
        if (BtlChar_TestFlag(chr, 0xC7)) {
            BtlAnim_Request(chr, 0x175, 0x0p0f);
            chr->unkD48 = 0;
        }
        if (BtlChar_TestFlag(chr, 0xC8)) {
            BtlAnim_Request(chr, 0x176, 0x0p0f);
        }
    }
    if (phase == 3) {
        if (BtlAct_GetRequested(chr) != 0xFC) {
            chr->clashCountB = 0;
        }
    }
}
