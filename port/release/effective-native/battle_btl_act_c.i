# 1 "/src/src/battle/btl_act_c.c"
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
# 1 "/src/src/battle/btl_act_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_c.c" 2
# 1 "include/battle/btl_act_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_c.h" 2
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
# 6 "include/battle/btl_act_c.h" 2








typedef struct BtlActCPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x40 - 0x20];
               Vec4 move;
               u8 unk50[0x70 - 0x50];
               Vec4 unk70;
               Vec4 vel;
               f32 speed;
               f32 facing;
               f32 unk98;
               f32 unk9C;
               f32 unkA0;
               f32 unkA4;
               f32 unkA8;
               f32 unkAC;
               f32 unkB0;
               f32 groundY;
} BtlActCPose;


typedef struct BtlActCGauge {
               s32 hp;
               s32 hpMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 maxPower;
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
               s32 unk30;
} BtlActCGauge;


typedef struct BtlActCMember {
               u8 unk0[0xA0];
               s32 unkA0;
} BtlActCMember;


typedef struct BtlActCChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];
                 u8 unk420[0x4A8 - 0x420];
                 f32 camSide;
                 u8 unk4AC[0x964 - 0x4AC];
                 s32 actionFrame;
                 u8 unk968[0xD44 - 0x968];
                 s32 unkD44;
                 u8 unkD48[0xD58 - 0xD48];
                 f32 unkD58;
                 f32 unkD5C;
                 u8 unkD60[0xD8C - 0xD60];
                 s32 unkD8C;
                 u8 unkD90[0xDD0 - 0xD90];
                 Vec4 unkDD0;
                 s32 unkDE0;
                 s32 unkDE4;
                 s32 unkDE8;
                 f32 unkDEC;
                 s32 unkDF0;
                 u8 unkDF4[0xFE0 - 0xDF4];
                 s32 unkFE0;
                 u8 unkFE4[0x1000 - 0xFE4];
                 s32 unk1000;
                 u8 unk1004[0x1600 - 0x1004];
} BtlActCChr;

s32 BtlAct_DownHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_GetUpHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_ActionE6(BtlActCChr *chr, s32 phase);
s32 BtlAct_ActionE7(BtlActCChr *chr, s32 phase);
s32 BtlAct_ActionE8E9(BtlActCChr *chr, s32 phase);
s32 BtlAct_ActionEA(BtlActCChr *chr, s32 phase);
s32 BtlAct_ActionEB(BtlActCChr *chr, s32 phase);
s32 BtlAct_StunHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_AirStunHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_GrowSearchWindow(BtlActCChr *chr, f32 limit);
s32 BtlAct_IsOppInSearchWindow(BtlActCChr *chr);
s32 BtlAct_SearchHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_ChargeHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_GuardHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action39(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3A(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3B(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3C(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3D(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3E(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action3F(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action40(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action41(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action42(BtlActCChr *chr, s32 phase);
s32 BtlAct_Action43(BtlActCChr *chr, s32 phase);
s32 BtlAct_PlaySubAnim(BtlActCChr *chr, s32 anim);
s32 BtlAct_KiBlastHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_ChargedKiBlastHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_DashKiBlastHandler(BtlActCChr *chr, s32 phase);
s32 BtlAct_DashChargedKiBlastHandler(BtlActCChr *chr, s32 phase);
# 3 "/src/src/battle/btl_act_c.c" 2
# 29 "/src/src/battle/btl_act_c.c"
typedef BtlActCChr Chr;

extern void BtlAct_Request(Chr *chr, s32 id);
extern void BtlAct_SetQueue(Chr *chr, u32 slot, s32 id);
extern s32 BtlAct_HasQueued(Chr *chr);
extern s32 BtlAct_GetCurrent(Chr *chr);
extern s32 BtlAct_GetPrev(Chr *chr);
extern s32 BtlAct_GetQueued(Chr *chr);
extern f32 BtlAct_GetFacingRelCam(Chr *chr);
extern void BtlAct_SetPitchMotion(Chr *chr, s32 motionUp, s32 motionDown, s32 recalc);
extern s32 BtlAct_IsAirMotion(Chr *chr, s32 useSaved);
extern void BtlAct_PushDir(Chr *chr, Vec4 *dir, f32 speed, f32 arg);

extern s32 BtlAnim_Advance(Chr *chr, s32 flags);
extern void BtlAnim_AdvanceLoop(Chr *chr, s32 flags);
extern s32 BtlAnim_AdvanceThen(Chr *chr, s32 next, f32 blend, s32 flags);
extern u32 BtlAnim_GetFlags(u32 anim);
extern f32 BtlAnim_GetFrame(Chr *chr);
extern s32 BtlAnim_GetId(Chr *chr);
extern s32 BtlAnim_GetNextId(Chr *chr);
extern f32 BtlAnim_GetProgress(Chr *chr);
extern s32 BtlAnim_IsNew(Chr *chr);
extern s32 BtlAnim_PassedRatio(Chr *chr, f32 ratio);
extern void BtlAnim_Play(Chr *chr, s32 anim, f32 blend);
extern void BtlAnim_PlaySub(Chr *chr, s32 anim);
extern void BtlAnim_Request(Chr *chr, s32 anim, f32 blend);
extern void BtlAnim_SetDuration(Chr *chr, f32 seconds);

extern void BtlCharSnd_PlayBank8(Chr *chr, s32 id);
extern void BtlCharSnd_PlayCommon(Chr *chr, s32 id);
extern void BtlChar_ClearFlag(Chr *chr, s32 n);
extern s32 BtlChar_FrameMod(s32 n);
extern void *BtlChar_GetObj(Chr *chr);
extern BtlActCPose *BtlChar_GetPos(Chr *chr);
extern s32 BtlChar_IsFree(Chr *chr);
extern s32 BtlChar_IsStage4Or27(void);
extern void BtlChar_PlayVoice(Chr *chr, s32 kind);
extern void BtlChar_PlayVoiceSingle(Chr *chr, s32 kind);
extern void BtlChar_SetFlag(Chr *chr, s32 n);
extern void BtlChar_SetFxBit(Chr *chr, s32 n);
extern void BtlChar_SetHeldFlag(Chr *chr, s32 n);
extern void BtlChar_SetLookEnabled(Chr *chr, s32 enabled);
extern void BtlChar_SetVibration(Chr *chr, f32 power, f32 seconds);
extern s32 BtlChar_TestFlag(Chr *chr, s32 n);
extern s32 BtlChar_TestMemberUnk70(Chr *chr);
extern void BtlChar_Vibrate(Chr *chr, f32 power, f32 seconds);
extern s32 BtlInput_IsHeld(Chr *chr, u32 mask);
extern s32 BtlInput_IsPressed(Chr *chr, u32 mask);
extern s32 BtlInput_TestAction(Chr *chr, s32 id, s32 want);

extern s32 BtlMember_AddKi(Chr *chr, s32 amount);
extern void BtlMember_AddMaxPower(Chr *chr, s32 amount);
extern s32 BtlMember_Damage(Chr *chr, s32 amount, s32 flags);
extern BtlActCMember *BtlMember_GetActive(Chr *chr);
extern BtlActCGauge *BtlMember_GetActiveGauge(Chr *chr);
extern s32 BtlMember_HasAbility(Chr *chr, s32 n);
extern s32 BtlMember_HasBlast(Chr *chr, s32 amount);
extern s32 BtlMember_IsKiFull(Chr *chr);
extern s32 BtlMember_IsMaxPowerFull(Chr *chr);
extern s32 BtlMember_SpendKi(Chr *chr, s32 amount, s32 force);
extern void BtlMember_SubBlast(Chr *chr, s32 amount);

extern void BtlMove_Advance(Chr *chr, f32 speed, f32 accel);
extern void BtlMove_ApplyGravity(Chr *chr);
extern void BtlMove_BrakeVertical(Chr *chr);
extern void BtlMove_Fall(Chr *chr);
extern void BtlMove_MoveVertical(Chr *chr, f32 speed, f32 accel);
extern void BtlMove_RequestOrbit(Chr *chr, f32 near, f32 far);
extern void BtlMove_SetDirection(Chr *chr, s32 mode);
extern void BtlMove_SetLeanX(Chr *chr, f32 v);
extern void BtlMove_SteerAtOpponent(Chr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
extern void BtlMove_Step(Chr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_TurnModelYaw(Chr *chr, f32 maxStep, f32 rate);
extern void BtlMove_TurnPitch(Chr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnYaw(Chr *chr, s32 mode, f32 maxStep);

extern f32 BtlOpp_GetDistanceXZ(Chr *chr);
extern f32 BtlOpp_GetGapXZ(Chr *chr);
extern s32 BtlOpp_GetParamWord0(Chr *chr);
extern s32 BtlOpp_GetSeenAction(Chr *chr);
extern f32 BtlOpp_GetYawFromFacing(Chr *chr);
extern void BtlStat_ClearPenalty(Chr *chr);
extern s32 BtlUtil_AngleToSector(f32 a);
extern f32 BtlUtil_MinF(f32 a, f32 b);
extern f32 BtlUtil_WrapAngle(f32 a);
extern void ChrCam_AddShake(Chr *chr, f32 strength, f32 time);
extern void ChrCam_RequestCut(Chr *chr, s32 kind, s32 cut);
extern f32 Mathf_Cos(f32 a);
extern f32 Mathf_Sin(f32 a);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);

extern void BtlActB_SetReactionFlags(Chr *chr);
extern s32 BtlActB_TickMemberChange(Chr *chr, s32 *work);
extern s32 BtlObjAnim_MaskToNode(s32 bits);
extern s32 BtlObjAnim_QueryEvent(void *obj, u64 a, s32 b, s32 c);
extern f32 BtlMoveParam_GetSpeed(Chr *chr, s32 n);
extern f32 BtlMoveParam_GetTurnRate(Chr *chr, s32 n);
extern s32 BtlChar_ClearFlagRet(Chr *chr, s32 n) __asm__("BtlChar_ClearFlag");
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_CalcAimDir(s32 objId, s32 node, Vec4 *pos, Vec4 *out, f32 min, f32 max);
extern s32 BtlKiBlast_GetKiCost(Chr *chr);
extern s32 BtlKiBlast_GetHitsOf(Chr *chr, s32 n);
extern u32 BtlParam_GetFlags(Chr *chr);
extern s32 BtlParam_GetUnk0(Chr *chr);
extern f32 BtlParam_GetTypeValueA(Chr *chr);
extern s32 BtlParam_IsType2to4(Chr *chr);
extern s32 BtlParam_GetRateA(Chr *chr);
extern s32 BtlParam_GetRateB(Chr *chr);
extern s32 BtlParam_GetStepA(Chr *chr);
extern s32 BtlParam_GetChargeStartSound(Chr *chr);
extern s32 BtlParam_GetChargeLoopSound(Chr *chr);
extern s32 BtlParam_GetMaxPowerSound(Chr *chr);
extern s32 BtlParam_CanFly(Chr *chr);
extern f32 BtlParam_GetTypeValueB(Chr *chr);
extern s32 BtlDecide_Common(Chr *chr, s32 arg);
extern void BtlDecide_Main(Chr *chr, s32 mask);
extern s32 BtlDecide_Attack(Chr *chr, s32 arg);
extern void BtlDecide_QueueAttack(Chr *chr, s32 attack);
extern s32 BtlAct_CheckRecoveryInput(Chr *chr, s32 arg);
extern s32 BtlAct_GetDownAction(Chr *chr);
extern s32 BtlAct_GetEvasionAttack(Chr *chr);
extern s32 BtlAct_GetIdleFollowUp(Chr *chr);


extern s32 BtlChar_SetFlagRet(Chr *chr, s32 n) __asm__("BtlChar_SetFlag");
# 165 "/src/src/battle/btl_act_c.c"
s32 BtlAct_DownHandler(Chr *chr, s32 phase) {
    s32 air;
    s32 anim;
    s32 common;
    s32 bank8;
    s32 voice;
    s32 fx;
    s32 clear;

    if (phase == 0) {
        common = -1;
        air = BtlAct_IsAirMotion(chr, 0);
        anim = 0;
        bank8 = -1;
        voice = -1;
        fx = -1;
        clear = 1;
        switch (BtlAct_GetCurrent(chr)) {
            case 0xDA:
                anim = air ? 0xBA : 0xB9;
                clear = 0;
                break;
            case 0xDB:
                anim = air ? 0xCB : 0xCA;
                bank8 = 2;
                fx = 0x34;
                break;
            case 0xDC:
                anim = air ? 0xCD : 0xCC;
                bank8 = 3;
                voice = 0;
                fx = 0x34;
                break;
            case 0xDD:
                anim = air ? 0xCF : 0xCE;
                common = 0x25;
                voice = 1;
                fx = 0x35;
                break;
            case 0xDE:
                anim = air ? 0xCB : 0xCA;
                common = 0x25;
                voice = 1;
                fx = 0x35;
                break;
        }
        BtlAnim_Play(chr, anim, 0x0p0f);
        if (clear) {
            BtlChar_ClearFlag(chr, 0xE);
        }
        if (voice >= 0) {
            BtlChar_PlayVoice(chr, voice);
        }
        if (common >= 0) {
            BtlCharSnd_PlayCommon(chr, common);
        }
        if (bank8 >= 0) {
            BtlCharSnd_PlayBank8(chr, bank8);
        }
        if (fx >= 0) {
            BtlChar_SetFxBit(chr, fx);
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            switch (BtlAct_GetCurrent(chr)) {
                case 0xDA:
                case 0xDB:
                case 0xDE:
                    ({ __auto_type __r2l1 = (BtlAct_GetDownAction(chr)); __auto_type __r2l2 = (chr); BtlAct_Request(__r2l2, __r2l1); });
                    break;
                case 0xDC:
                case 0xDD:
                    BtlAct_Request(chr, 0xDB);
                    break;
            }
            if (BtlChar_IsStage4Or27() && BtlChar_IsFree(chr) && BtlChar_TestFlag(chr, 0x17)) {
                BtlAct_Request(chr, 0xE6);
            }
        }
        BtlMove_Step(chr, 6, 5, 6, 0x0p0f, 0x9e0650p-26f);
        BtlMove_ApplyGravity(chr);
        BtlActB_SetReactionFlags(chr);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0 && BtlChar_IsFree(chr)) {
            BtlChar_SetFlag(chr, 0xE7);
            if (BtlInput_IsPressed(chr, 0x100000)) {
                chr->unk1000--;
            }
        }
    }
    if (phase == 2) {
        if (BtlChar_IsFree(chr)) {
            if (BtlMember_GetActiveGauge(chr)->unk28 == 0 || chr->unk1000 <= 0) {
                if (chr->unkD44 >= 10) {
                    if (BtlAct_CheckRecoveryInput(chr, 0)) {
                        ({ __auto_type __r2l3 = (BtlAct_GetQueued(chr)); __auto_type __r2l4 = (chr); BtlAct_Request(__r2l4, __r2l3); });
                    }
                }
            }
        }
    }
}







s32 BtlAct_GetUpHandler(Chr *chr, s32 phase) {
    s32 anim;
    s32 air;
    BtlActCPose * __ptr32 __uptr pose;

    if (phase == 0) {
        anim = 0;
        air = BtlAct_IsAirMotion(chr, 1);
        switch (BtlAct_GetCurrent(chr)) {
            case 0xE1:
                anim = air ? 0xE3 : 0xE2;
                break;
            case 0xE2:
                anim = air ? 0xE5 : 0xE4;
                break;
            case 0xE3:
                anim = air ? 0xE7 : 0xE6;
                break;
            case 0xE4:
                anim = 0xFE;
                break;
            case 0xE5:
                anim = 0xFE;
                pose = BtlChar_GetPos(chr);
                pose->facing = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->facing + 0xc90fdap-22f);
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        if (BtlAct_GetCurrent(chr) != 0xE1) {
            BtlCharSnd_PlayCommon(chr, 0x1F);
        }
        if (BtlAct_GetCurrent(chr) == 0xE1) {
            if (BtlMember_GetActiveGauge(chr)->unk20 != 0 && BtlMember_GetActiveGauge(chr)->unk2C == 0) {
                ({ __auto_type __r2l5 = (BtlChar_FrameMod(2) ? 0x20 : 0x21); __auto_type __r2l6 = (chr); BtlChar_PlayVoice(__r2l6, __r2l5); });
                BtlMember_GetActiveGauge(chr)->unk2C = 1;
            }
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            ({ __auto_type __r2l7 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l8 = (chr); BtlAct_Request(__r2l8, __r2l7); });
        }
        BtlMove_Step(chr, 6, 5, 6, 0x0p0f, 0xed0979p-25f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x41);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
}





s32 BtlAct_ActionE6(Chr *chr, s32 phase) {
    f32 blend;
    s32 air;
    s32 anim;

    if (phase == 0) {
        blend = 0x999999p-26f;
        air = BtlAct_IsAirMotion(chr, 1);
        if (BtlAct_GetPrev(chr) == 0xD4) {
            blend = 0x0p0f;
        }
        anim = air ? 0xEB : 0xEA;
        BtlAnim_Play(chr, anim, blend);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x21);
        if (BtlChar_TestFlag(chr, 5)) {
            if (BtlAnim_GetFlags(anim) & 0x8000) {
                BtlMove_TurnYaw(chr, 3, 0xc90fdap-21f);
            } else {
                BtlMove_TurnYaw(chr, 2, 0xc90fdap-21f);
            }
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            ({ __auto_type __r2l9 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l10 = (chr); BtlAct_Request(__r2l10, __r2l9); });
        }
        BtlMove_Step(chr, 6, 5, 7, 0x0p0f, 0xed0979p-25f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x41);
        BtlChar_SetFlag(chr, 0x95);
    }
    if (phase == 2) {
        if (0xccccccp-25f < BtlAnim_GetProgress(chr)) {
            if (!BtlAct_HasQueued(chr)) {
                BtlDecide_Main(chr, 0x81C68);
                BtlDecide_Attack(chr, 0xF);
                BtlDecide_Common(chr, 6);
            }
            ({ __auto_type __r2l11 = (BtlAct_GetQueued(chr)); __auto_type __r2l12 = (chr); BtlAct_Request(__r2l12, __r2l11); });
        }
    }
    if (phase == 3) {
        return BtlChar_SetFlagRet(chr, 0x33);
    }
}


s32 BtlAct_ActionE7(Chr *chr, s32 phase) {
    f32 zero;

    if (phase == 0) {
        zero = 0x0p0f;
        ({ __auto_type __r2l13 = (zero); __auto_type __r2l14 = (BtlAct_IsAirMotion(chr, 0) ? 0xC9 : 0xC8); __auto_type __r2l15 = (chr); BtlAnim_Play(__r2l15, __r2l14, __r2l13); });
        BtlChar_ClearFlag(chr, 0xE);
        BtlChar_GetPos(chr)->unk98 = zero;
        BtlChar_PlayVoice(chr, 0);
        BtlCharSnd_PlayCommon(chr, 0x32);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            if (BtlChar_TestFlag(chr, 0xF)) {
                BtlAct_Request(chr, 0xDB);
            } else if (BtlChar_TestFlag(chr, 0x11)) {
                ({ __auto_type __r2l16 = (BtlAct_GetDownAction(chr)); __auto_type __r2l17 = (chr); BtlAct_Request(__r2l17, __r2l16); });
            } else {
                BtlAct_Request(chr, 0xD9);
            }
        }
        BtlMove_Step(chr, 6, 5, 6, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlActB_SetReactionFlags(chr);
    }
}


s32 BtlAct_ActionE8E9(Chr *chr, s32 phase) {
    s32 air;
    f32 zero;

    if (phase == 0) {
        air = BtlAct_IsAirMotion(chr, 0);
        zero = 0x0p0f;
        BtlAnim_Play(chr, air ? 0xD1 : 0xD0, zero);
        switch (BtlAct_GetCurrent(chr)) {
            case 0xE8:
                BtlMove_TurnYaw(chr, air ? 8 : 7, 0xc90fdap-22f);
                BtlMove_SetDirection(chr, 2);
                BtlChar_GetPos(chr)->unk98 = 0xcf684ap-21f;
                break;
            case 0xE9:
                BtlChar_GetPos(chr)->unk98 = zero;
                break;
        }
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_PlayVoice(chr, 0);
        BtlCharSnd_PlayBank8(chr, 9);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlActB_SetReactionFlags(chr);
    }
}






static int Port_GuardBreakRevert(Chr *chr) {
    extern int Port_CpuFormTier(int, int *, int *);
    extern s32 BtlAct_QueueTransform(Chr *, s32);
    extern s32 BtlParam_GetSlotId(Chr *, s32);
    s32 target = BtlParam_GetSlotId(chr, 3);
    s32 current = *(s32 * __ptr32 __uptr )BtlMember_GetActive(chr);
    s32 family, tier, df, dt;
    extern int UiGuardChoice17(int,int);
    int guardSlot=3, choice=UiGuardChoice17(chr->player,current);
    if(choice==-1)return 0;
    if(choice>=0){guardSlot=choice/1024;target=choice%1024;}

    if (target < 0 || target == 0xFF) {
        return 0;
    }
    Port_CpuFormTier(current, &family, &tier);
    Port_CpuFormTier(target, &df, &dt);
    if (family == 0 || df != family || tier < 0 || dt < 0 || dt >= tier) {
        return 0;
    }
    if (!BtlAct_QueueTransform(chr, guardSlot)) {
        return 0;
    }
    ({ __auto_type __r2l18 = (BtlAct_GetQueued(chr)); __auto_type __r2l19 = (chr); BtlAct_Request(__r2l19, __r2l18); });
    return 1;
}

/* A guard debit, EA entry and its recovery must belong to the same active member. */
typedef struct {void *member; int form,stage; unsigned frame;} Guard17;
static Guard17 broken17[12];
void GuardPaid17(void *actor,int before,int after,int held){
 Chr *c=actor;int i=c->player;
 if((unsigned)i>=12 || held)return;
 void *m=c?BtlMember_GetActive(c):0;
 Guard17 *r=broken17+i;
 r->stage=0;
 if(!m||before<0||after!=0||!BtlChar_TestFlag(c,0xBE))return;
 r->member=m;r->form=*(int*)m;r->stage=1;r->frame=BtlChar_FrameMod(0x7fffffff);
}
void GuardExpire17(int i){
 if((unsigned)i<12&&broken17[i].stage==1)broken17[i].stage=0;
}
static int GuardRecover17(Chr *c,int phase){
 if((unsigned)c->player>=12)return 0;
 Guard17 *r=broken17+c->player;
 if(!r->stage)return 0;
 void *m=BtlMember_GetActive(c);
 unsigned now=BtlChar_FrameMod(0x7fffffff);
 int held=BtlChar_TestFlag(c,0xBE);
 if(!m||r->member!=m||*(int*)m!=r->form||now<r->frame||phase==3){r->stage=0;return 0;}
 if(phase==0)r->stage=(r->stage==1&&held)?2:0;
 else if(phase==1&&r->stage==2)r->stage=3;
 else if(phase==2&&!held){int ok=r->stage==3;r->stage=0;return ok;}
 return 0;
}
s32 BtlAct_ActionEA(Chr *chr, s32 phase) {
    int recovered17=GuardRecover17(chr,phase);
    if (phase == 0) {
        BtlAnim_Play(chr, 0xD4, 0x999999p-26f);
    }
    if (phase == 1) {
        BtlAnim_AdvanceLoop(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlActB_SetReactionFlags(chr);
    }
    if (phase == 2) {
        if (!BtlChar_TestFlag(chr, 0xBE)) {

            if (recovered17 && Port_GuardBreakRevert(chr)) {
                return 0;
            }

            BtlAct_Request(chr, 0xB);
        }
    }
}


s32 BtlAct_ActionEB(Chr *chr, s32 phase) {
    s32 * __ptr32 __uptr work = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, 0, 0x0p0f);
    }
    if (phase == 1) {
        BtlAnim_AdvanceLoop(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlChar_SetFlag(chr, 0xB);
        if (BtlActB_TickMemberChange(chr, work)) {
            BtlAct_Request(chr, 0xF6);
        }
    }
}


s32 BtlAct_StunHandler(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xB7, 0x0p0f);
    }
    if (phase == 1) {
        BtlAnim_AdvanceLoop(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlActB_SetReactionFlags(chr);
    }
    if (phase == 2) {
        if (chr->unkFE0 <= 0) {
            ({ __auto_type __r2l20 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l21 = (chr); BtlAct_Request(__r2l21, __r2l20); });
        }
    }
}


s32 BtlAct_AirStunHandler(Chr *chr, s32 phase) {
    if (phase == 0) {
        ({ __auto_type __r2l22 = (0x0p0f); __auto_type __r2l23 = (BtlAct_IsAirMotion(chr, 0) ? 0xD3 : 0xD2); __auto_type __r2l24 = (chr); BtlAnim_Play(__r2l24, __r2l23, __r2l22); });
    }
    if (phase == 1) {
        f32 accel;

        BtlAnim_AdvanceLoop(chr, 0);
        accel = 0xed0979p-24f;
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, accel);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlMove_MoveVertical(chr, 0x8e38e2p-25f, accel);
        } else {
            BtlMove_Fall(chr);
        }
        BtlActB_SetReactionFlags(chr);
        BtlChar_SetFlag(chr, 0x2A);
    }
    if (phase == 2) {
        if (chr->unkFE0 <= 0) {
            ({ __auto_type __r2l25 = (BtlAct_GetDownAction(chr)); __auto_type __r2l26 = (chr); BtlAct_Request(__r2l26, __r2l25); });
        }
    }
}






s32 BtlAct_GrowSearchWindow(Chr *chr, f32 limit) {
    s32 slow;
    f32 dAngle;
    f32 dRange;
    f32 old;

    slow = (BtlOpp_GetParamWord0(chr) >> 7) & 1;
    dAngle = BtlParam_GetTypeValueA(chr);
    dRange = BtlParam_GetTypeValueB(chr);
    if (slow) {
        dAngle *= 0x999999p-24f;
        dRange *= 0x999999p-24f;
    }
    old = chr->unkD58;
    chr->unkD58 = old + dAngle;
    if (0xc90fdap-22f < chr->unkD58) {
        chr->unkD58 = 0xc90fdap-22f;
    }
    chr->unkD5C += dRange;
    if (0xf42400p-4f < chr->unkD5C) {
        chr->unkD5C = 0xf42400p-4f;
    }
    if (old < limit && limit <= chr->unkD58) {
        return 1;
    }
    return 0;
}






s32 BtlAct_IsOppInSearchWindow(Chr *chr) {
    s32 ret = 0;
    s32 flag;
    f32 dist;
    f32 yaw;

    if (BtlChar_TestFlag(chr, 0xB2)) {
        return 0;
    }
    BtlOpp_GetParamWord0(chr);
    flag = BtlChar_TestFlag(chr, 0xBA);
    dist = BtlOpp_GetDistanceXZ(chr);
    yaw = __builtin_fabsf(BtlOpp_GetYawFromFacing(chr));
    if (yaw <= chr->unkD58) {
        if (dist < chr->unkD5C * ((0x800000p-23f - yaw / 0xc90fdap-22f) * 0xd99999p-24f + 0x999999p-26f)) {
            ret = flag == 0;
            if (BtlMember_HasAbility(chr, 0x6C)) {
                if (BtlAnim_GetId(chr) == 0x17E) {
                    ret = 1;
                }
            }
        }
    }
    return ret;
}







s32 BtlAct_SearchHandler(Chr *chr, s32 phase) {
    s32 grow;

    if (phase == 0) {
        if (BtlParam_IsType2to4(chr)) {
            BtlAnim_Play(chr, 0x17F, 0x999999p-26f);
        } else {
            BtlAnim_Play(chr, 0x17E, 0x999999p-26f);
        }
    }
    if (phase == 1) {
        grow = 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x17F:
                BtlAnim_AdvanceThen(chr, 0x17E, 0x999999p-26f, 0);
                if (0x800000p-24f < BtlAnim_GetProgress(chr)) {
                    grow = 1;
                }
                break;
            case 0x17E:
                BtlAnim_AdvanceLoop(chr, 0);
                grow = 1;
                break;
        }
        if (grow) {
            if (BtlAct_GrowSearchWindow(chr, 0xc90fdap-23f)) {
                BtlChar_PlayVoice(chr, 0x26);
            }
        }
        if (BtlAct_IsOppInSearchWindow(chr)) {
            BtlChar_SetHeldFlag(chr, 5);
            BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
            BtlChar_PlayVoice(chr, 0x27);
            BtlCharSnd_PlayCommon(chr, 0x2C);
            if (!BtlChar_TestFlag(chr, 0xBA)) {
                BtlChar_SetFxBit(chr, 0x15);
            }
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0x1B);
        BtlChar_SetFlag(chr, 0x1C);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 5)) {
            BtlAct_Request(chr, 0xB);
        }
    }
    if (phase == 2) {
        BtlDecide_Main(chr, 0x481FEB);
        BtlDecide_Attack(chr, 3);
        BtlDecide_Common(chr, 6);
        ({ __auto_type __r2l27 = (BtlAct_GetQueued(chr)); __auto_type __r2l28 = (chr); BtlAct_Request(__r2l28, __r2l27); });
    }
    if (phase == 3) {
        chr->unkD58 = 0x800000p-24f;
        chr->unkD5C = 0xfa0000p-15f;
    }
}
# 692 "/src/src/battle/btl_act_c.c"
s32 BtlAct_ChargeHandler(Chr *chr, s32 phase) {
    Vec4 dir;
    f32 yaw;
    f32 accel;
    s32 amount;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x34, 0x999999p-26f);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x34:
                if (BtlAnim_AdvanceThen(chr, 0x35, 0x999999p-26f, 1)) {
                    ({ __auto_type __r2l29 = (BtlParam_GetChargeStartSound(chr)); __auto_type __r2l30 = (chr); BtlCharSnd_PlayCommon(__r2l30, __r2l29); });
                    BtlChar_PlayVoice(chr, 0xD);
                }
                break;
            case 0x35:
                BtlAnim_AdvanceLoop(chr, 0);
                ({ __auto_type __r2l31 = (BtlParam_GetChargeLoopSound(chr)); __auto_type __r2l32 = (chr); BtlCharSnd_PlayCommon(__r2l32, __r2l31); });
                BtlChar_SetFxBit(chr, 7);
                BtlChar_SetFlag(chr, 0xC);
                if (BtlParam_GetUnk0(chr) != 0x80) {
                    yaw = BtlChar_GetPos(chr)->rot.y;
                    dir.x = -Mathf_Sin(yaw);
                    dir.y = (-0x800000p-23f);
                    dir.z = -Mathf_Cos(yaw);
                    BtlAct_PushDir(chr, &dir, 0x999999p-25f, 0xc00000p-22f);
                }
                BtlChar_SetVibration(chr, 0xccccccp-24f, 0xccccccp-27f);
                if (BtlChar_TestFlag(chr, 0xF)) {
                    BtlChar_SetFxBit(chr, 0x36);
                }
                if (BtlChar_TestFlag(chr, 0x11)) {
                    amount = BtlParam_GetRateB(chr);
                } else {
                    amount = BtlParam_GetRateA(chr);
                }
                BtlMember_AddKi(chr, amount);
                if (BtlMember_IsKiFull(chr)) {
                    if (BtlMember_HasBlast(chr, 100000)) {
                        ({ __auto_type __r2l33 = (BtlParam_GetStepA(chr)); __auto_type __r2l34 = (chr); BtlMember_AddMaxPower(__r2l34, __r2l33); });
                        BtlChar_SetFlag(chr, 0xBB);
                    }
                    BtlStat_ClearPenalty(chr);
                }
                if (BtlMember_IsMaxPowerFull(chr)) {
                    BtlAnim_Request(chr, 0x36, 0x999999p-26f);
                    BtlChar_SetFxBit(chr, 8);
                    BtlChar_SetFlag(chr, 0xD);
                    BtlMember_SubBlast(chr, 100000);
                    ({ __auto_type __r2l35 = (BtlParam_GetMaxPowerSound(chr)); __auto_type __r2l36 = (chr); BtlCharSnd_PlayCommon(__r2l36, __r2l35); });
                    BtlChar_PlayVoice(chr, 0x13);
                    BtlChar_SetHeldFlag(chr, 6);
                    ChrCam_AddShake(chr, 0x800000p-21f, 0x999999p-25f);
                    BtlChar_Vibrate(chr, 0xccccccp-24f, 0xccccccp-25f);
                }
                break;
            case 0x36:
                if (BtlAnim_Advance(chr, 0)) {
                    ({ __auto_type __r2l37 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l38 = (chr); BtlAct_Request(__r2l38, __r2l37); });
                }
                if (!(BtlParam_GetFlags(chr) & 0x10)) {
                    if (BtlAnim_PassedRatio(chr, 0x800000p-25f)) {
                        BtlChar_SetFlag(chr, 0x4A);
                    }
                }
                BtlChar_SetFlag(chr, 0xBB);
                BtlChar_SetFlag(chr, 0x59);
                break;
        }
        accel = 0xed0979p-24f;
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, accel);
        if (!BtlParam_CanFly(chr) && BtlChar_TestFlag(chr, 0xE) && !BtlChar_TestFlag(chr, 0x11)) {
            BtlMove_MoveVertical(chr, accel, accel);
        } else {
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0x1C);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) != 0x36 && BtlAnim_GetNextId(chr) != 0x36) {
            if (BtlInput_TestAction(chr, 0x13, 0)) {
                BtlAct_Request(chr, 0xB);
            }
            BtlDecide_Main(chr, 0xD01C00);
            BtlDecide_Common(chr, 6);
            ({ __auto_type __r2l39 = (BtlAct_GetQueued(chr)); __auto_type __r2l40 = (chr); BtlAct_Request(__r2l40, __r2l39); });
        }
    }
    if (phase == 3) {
        BtlChar_PlayVoiceSingle(chr, 0xD);
    }
}
# 806 "/src/src/battle/btl_act_c.c"
s32 BtlAct_GuardHandler(Chr *chr, s32 phase) {
    s32 * __ptr32 __uptr work = &chr->work[2];
    f32 blend;
    f32 accel;
    s32 anim;
    s32 want;

    if (phase == 0) {
        blend = 0x0p0f;
        if (BtlChar_TestFlag(chr, 0x68)) {
            anim = 0xF2;
        } else if (BtlChar_TestFlag(chr, 0x69)) {
            anim = 0xF4;
        } else if (BtlChar_TestFlag(chr, 0x6A)) {
            anim = 0xF0;
        } else {
            blend = 0x999999p-26f;
            if (BtlInput_TestAction(chr, 0x24, 1)) {
                anim = 0xF1;
            } else {
                anim = BtlInput_TestAction(chr, 0x25, 1) ? 0xF3 : 0xEF;
            }
        }
        BtlAnim_Play(chr, anim, blend);
        BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0xEF:
            case 0xF1:
            case 0xF3:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
            case 0xF0:
            case 0xF2:
            case 0xF4:
                ({ __auto_type __r2l41 = (0x0p0f); __auto_type __r2l42 = (BtlAnim_GetId(chr) - 1); __auto_type __r2l43 = (chr); BtlAnim_AdvanceThen(__r2l43, __r2l42, __r2l41, 0); });
                BtlChar_SetFlag(chr, 0x95);
                if (phase) {
                    BtlChar_SetFlag(chr, 0x41);
                } else {
                    BtlChar_SetFlag(chr, 0x41);
                }
                break;
            case 0xF5:
                BtlAnim_AdvanceThen(chr, 0xEF, 0x0p0f, 0);
                BtlChar_SetFlag(chr, 0x95);
                BtlChar_SetFlag(chr, 0x41);
                if (BtlAnim_IsNew(chr)) {
                    BtlChar_PlayVoice(chr, 0x1B);
                }
                break;
        }
        accel = 0xed0979p-24f;
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, accel);
        if (!BtlParam_CanFly(chr) && BtlChar_TestFlag(chr, 0xE) && !BtlChar_TestFlag(chr, 0x11)) {
            BtlMove_MoveVertical(chr, accel, accel);
        } else {
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetLookEnabled(chr, 1);
        if (BtlChar_TestFlag(chr, 0xF)) {
            if (0xed0979p-23f < Vec3_Length(&BtlChar_GetPos(chr)->move)) {
                BtlChar_SetFxBit(chr, 0x32);
            }
        }
        if (BtlChar_TestFlag(chr, 0x11) && !BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0x66)) {
            switch (BtlAnim_GetId(chr)) {
                case 0xEF:
                case 0xF1:
                case 0xF3:
                    ({ __auto_type __r2l44 = (0x0p0f); __auto_type __r2l45 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l46 = (chr); BtlAnim_Request(__r2l46, __r2l45, __r2l44); });
                    break;
                case 0xF0:
                case 0xF2:
                case 0xF4:
                    ({ __auto_type __r2l47 = (0x0p0f); __auto_type __r2l48 = (BtlAnim_GetId(chr)); __auto_type __r2l49 = (chr); BtlAnim_Request(__r2l49, __r2l48, __r2l47); });
                    break;
                case 0xF5:
                    BtlAnim_Request(chr, 0xF0, 0x0p0f);
                    break;
            }
        } else if (BtlChar_TestFlag(chr, 0x67)) {
            BtlAnim_Request(chr, 0xF5, 0x0p0f);
        } else {
            switch (BtlAnim_GetId(chr)) {
                case 0xEF:
                case 0xF1:
                case 0xF3:
                    if (BtlInput_TestAction(chr, 0x22, 0)) {
                        BtlAct_Request(chr, 0xB);
                    }
                    want = 0xEF;
                    if (BtlInput_TestAction(chr, 0x24, 1)) {
                        want = 0xF1;
                    }
                    if (BtlInput_TestAction(chr, 0x25, 1)) {
                        want = 0xF3;
                    }
                    if (BtlAnim_GetId(chr) == want) {
                        *work = 0;
                    } else {
                        (*work)++;
                    }
                    if (*work >= 3) {
                        BtlAnim_Request(chr, want, 0x999999p-26f);
                        *work = 0;
                    }
                    break;
                case 0xF0:
                case 0xF2:
                case 0xF4:
                case 0xF5:
                    break;
            }

            {extern int Port_BigDeflectScan(int);
             if(BtlInput_TestAction(chr,95,1)){
                 int tier=Port_BigDeflectScan(chr->side);
                 if(tier){extern void Port_Dbg3(const char*,int,int,int,int);extern unsigned int gGsFrame;
                     Port_Dbg3("big beam input queued actor/tier/frame/action",chr->side,tier,gGsFrame,0x3C);
                     BtlAct_Request(chr,0x3C);return 0;
                 }
             }}

            BtlDecide_Main(chr, 0x1000000);
            BtlDecide_Attack(chr, 0x400);
            BtlDecide_Common(chr, 6);
            ({ __auto_type __r2l50 = (BtlAct_GetQueued(chr)); __auto_type __r2l51 = (chr); BtlAct_Request(__r2l51, __r2l50); });
        }
    }
}


s32 BtlAct_Action39(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xEC, 0x0p0f);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            ({ __auto_type __r2l52 = (BtlAct_GetEvasionAttack(chr)); __auto_type __r2l53 = (chr); BtlDecide_QueueAttack(__r2l53, __r2l52); });
            ({ __auto_type __r2l54 = (BtlAct_GetQueued(chr)); __auto_type __r2l55 = (chr); BtlAct_Request(__r2l55, __r2l54); });
        }
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0xF)) {
            if (0xed0979p-23f < Vec3_Length(&BtlChar_GetPos(chr)->move)) {
                BtlChar_SetFxBit(chr, 0x32);
            }
        }
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
}


s32 BtlAct_Action3A(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xEE, 0x999999p-26f);
        if (BtlChar_TestFlag(chr, 5) && BtlChar_TestFlag(chr, 0x13)) {
            BtlChar_PlayVoice(chr, 0x1E);
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
            ({ __auto_type __r2l56 = (BtlAct_GetQueued(chr)); __auto_type __r2l57 = (chr); BtlAct_Request(__r2l57, __r2l56); });
        }
        BtlMove_Step(chr, 3, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 3) {
        return BtlChar_SetFlagRet(chr, 0x33);
    }
}






s32 BtlAct_Action3B(Chr *chr, s32 phase) {
    s32 * __ptr32 __uptr work = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, 0xF9, 0x999999p-26f);
        *work = 4;
    }
    if (phase == 1) {
        BtlAnim_Advance(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetFlag(chr, 0x50);
        BtlChar_SetFlag(chr, 0x51);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 0x2B, 1)) {
            *work = 4;
        }
        if (BtlInput_TestAction(chr, 0x22, 0)) {
            *work = 0;
        }
        if (BtlChar_TestFlag(chr, 0x31)) {
            if (--*work <= 0) {
                BtlAct_Request(chr, 0xB);
            } else {
                ({ __auto_type __r2l58 = (0x0p0f); __auto_type __r2l59 = (BtlAnim_GetId(chr) == 0xF9 ? 0xFA : 0xF9); __auto_type __r2l60 = (chr); BtlAnim_Request(__r2l60, __r2l59, __r2l58); });
            }
        }
        BtlDecide_Common(chr, 6);
        ({ __auto_type __r2l61 = (BtlAct_GetQueued(chr)); __auto_type __r2l62 = (chr); BtlAct_Request(__r2l62, __r2l61); });
    }
}


s32 BtlAct_Action3C(Chr *chr, s32 phase) {

    if(phase==3){extern void Port_BigDeflectClear(int);Port_BigDeflectClear(chr->side);}

    if (phase == 0) {
        BtlAnim_Play(chr, 0xFD, 0x999999p-26f);
        BtlChar_PlayVoice(chr, 5);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetFlag(chr, 0x52);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        BtlDecide_Main(chr, 0x1C6A);
        ({ __auto_type __r2l63 = (BtlAct_GetQueued(chr)); __auto_type __r2l64 = (chr); BtlAct_Request(__r2l64, __r2l63); });
    }
}


s32 BtlAct_Action3D(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xF9, 0x999999p-26f);
        BtlCharSnd_PlayCommon(chr, 0x1F);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0xF9:
                BtlAnim_AdvanceThen(chr, 0xFA, 0x0p0f, 0);
                break;
            case 0xFA:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetFlag(chr, 0x54);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlChar_ClearFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 0x22, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlDecide_Common(chr, 6);
        ({ __auto_type __r2l65 = (BtlAct_GetQueued(chr)); __auto_type __r2l66 = (chr); BtlAct_Request(__r2l66, __r2l65); });
    }
}






s32 BtlAct_Action3E(Chr *chr, s32 phase) {
    f32 speed;
    f32 c;

    if (phase == 0) {
        BtlAnim_Play(chr, 0xFB, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_PlayVoice(chr, 5);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xF);
        }
        speed = ({ __auto_type __r2l67 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l68 = (chr); BtlMoveParam_GetSpeed(__r2l68, __r2l67); });
        ({ __auto_type __r2l69 = (BtlMoveParam_GetTurnRate(chr, 0)); __auto_type __r2l70 = (chr); BtlMove_TurnYaw(__r2l70, 0, __r2l69); });
        BtlMove_TurnPitch(chr, 2, 0xa0d97ap-26f);
        BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
        BtlMove_SetDirection(chr, 3);
        BtlMove_Advance(chr, speed, 0x9c4000p-10f);
        BtlMove_ApplyGravity(chr);
        if (BtlChar_TestFlag(chr, 5) && !BtlInput_IsHeld(chr, 0xF0)) {
            BtlChar_SetFlag(chr, 0x1A);
        }
        c = Mathf_Cos(BtlOpp_GetYawFromFacing(chr));
        if (0x0p0f < c) {
            ({ __auto_type __r2l71 = (BtlChar_GetPos(chr)->speed * c); __auto_type __r2l72 = (chr); BtlMove_SetLeanX(__r2l72, __r2l71); });
        }
        BtlChar_SetFlag(chr, 0xCA);
        BtlMove_RequestOrbit(chr, 0xc80000p-18f, 0xc80000p-17f);
        BtlChar_SetFlag(chr, 0x50);
        BtlChar_SetFlag(chr, 0x51);
        BtlChar_SetFxBit(chr, 0xB);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (0xccccccp-25f < BtlAnim_GetProgress(chr) && BtlInput_TestAction(chr, 0x2C, 1)) {
            BtlAct_SetQueue(chr, 0, 0x3E);
        }
        if (BtlAnim_PassedRatio(chr, 0xb33333p-24f)) {
            ({ __auto_type __r2l73 = (BtlAct_GetQueued(chr)); __auto_type __r2l74 = (chr); BtlAct_Request(__r2l74, __r2l73); });
        }
        if (BtlInput_TestAction(chr, 0x40, 1)) {
            BtlAct_Request(chr, 0x58);
        }
        if (BtlDecide_Attack(chr, 0xC000)) {
            ({ __auto_type __r2l75 = (BtlAct_GetQueued(chr)); __auto_type __r2l76 = (chr); BtlAct_Request(__r2l76, __r2l75); });
        }
        if (BtlDecide_Common(chr, 6)) {
            ({ __auto_type __r2l77 = (BtlAct_GetQueued(chr)); __auto_type __r2l78 = (chr); BtlAct_Request(__r2l78, __r2l77); });
        }
    }
}


s32 BtlAct_Action3F(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xFC, 0x999999p-26f);
        BtlChar_ClearFlag(chr, 0xE);
        BtlChar_PlayVoice(chr, 5);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0x11);
        }
        BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x50);
        BtlChar_SetFlag(chr, 0x51);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (0xccccccp-25f < BtlAnim_GetProgress(chr) && BtlInput_TestAction(chr, 0x2C, 1)) {
            BtlAct_SetQueue(chr, 0, 0x3F);
        }
        if (BtlAnim_PassedRatio(chr, 0xb33333p-24f)) {
            ({ __auto_type __r2l79 = (BtlAct_GetQueued(chr)); __auto_type __r2l80 = (chr); BtlAct_Request(__r2l80, __r2l79); });
        }
        if (BtlInput_TestAction(chr, 0x40, 1)) {
            BtlAct_Request(chr, 0x59);
        }
        if (BtlDecide_Attack(chr, 0x60000)) {
            ({ __auto_type __r2l81 = (BtlAct_GetQueued(chr)); __auto_type __r2l82 = (chr); BtlAct_Request(__r2l82, __r2l81); });
        }
        if (BtlChar_TestFlag(chr, 0xF)) {
            BtlAct_Request(chr, 0xB);
        }
    }
}


s32 BtlAct_Action40(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0xDE, 0x999999p-26f);
        BtlCharSnd_PlayCommon(chr, 0x1F);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x42);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (0x999999p-24f < BtlAnim_GetProgress(chr) && BtlAct_HasQueued(chr)) {
            ({ __auto_type __r2l83 = (BtlAct_GetQueued(chr)); __auto_type __r2l84 = (chr); BtlAct_Request(__r2l84, __r2l83); });
        }
    }
}






s32 BtlAct_Action41(Chr *chr, s32 phase) {
    s32 idle;

    if (phase == 0) {
        if (BtlAct_GetPrev(chr) != 0x41) {
            chr->unkD8C = 0;
        }
        BtlAnim_Play(chr, chr->unkD8C + 0x193, 0x999999p-26f);
        chr->unkD8C++;
        chr->unkD8C %= 3;
        BtlCharSnd_PlayCommon(chr, 0x1F);
        ChrCam_RequestCut(chr, 1, chr->camSide < 0x0p0f ? 0x11 : 0x12);
    }
    if (phase == 1) {
        idle = BtlChar_TestFlag(chr, 0xE) ? 0x26 : 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x193:
            case 0x194:
            case 0x195:
                BtlAnim_AdvanceThen(chr, idle, 0x999999p-26f, 0);
                break;
            case 0:
            case 0x26:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
        }
        BtlMove_Step(chr, 2, 5, 3, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x4E);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0:
            case 0x26:
                if (BtlChar_TestFlag(chr, 0xB5) || BtlOpp_GetSeenAction(chr) != 0x45) {
                    BtlAct_Request(chr, 0x6A);
                }
                break;
            case 0x193:
            case 0x194:
            case 0x195:
                break;
        }
    }
}


s32 BtlAct_Action42(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0x192, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        BtlMember_Damage(chr, 5000, 0x42B);
        BtlChar_SetHeldFlag(chr, 0x4B);
        BtlCharSnd_PlayCommon(chr, 0x24);
        BtlChar_PlayVoice(chr, 6);
        BtlChar_SetFxBit(chr, 0x2B);
        BtlChar_Vibrate(chr, 0xccccccp-24f, 0xccccccp-25f);
    }
    if (phase == 1) {
        BtlAnim_SetDuration(chr, 0xd55555p-24f);
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        if (BtlAnim_PassedRatio(chr, 0x800000p-24f)) {
            BtlChar_ClearFlag(chr, 0x4B);
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 3) {
        return BtlChar_ClearFlagRet(chr, 0x4B);
    }
}


s32 BtlAct_Action43(Chr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0x185, 0x999999p-26f);
        BtlChar_PlayVoice(chr, 0x23);
        BtlMember_GetActive(chr)->unkA0++;
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
}


s32 BtlAct_PlaySubAnim(Chr *chr, s32 anim) {
    void * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    BtlAnim_PlaySub(chr, anim);
    return BtlObjAnim_MaskToNode(BtlObjAnim_QueryEvent(obj, 4, 1, 6));
}







s32 BtlAct_KiBlastHandler(Chr *chr, s32 phase) {
    Vec4 pos;
    s32 idle;
    f32 zero;

    if (phase == 0) {
        if (BtlAct_GetPrev(chr) != 0xAE) {
            chr->unkDE8 = 0;
        }
        if (chr->unkDE8 == 0) {
            BtlAnim_Play(chr, 0x71, 0xccccccp-27f);
            chr->unkDE8 = 1;
        } else {
            BtlAnim_Play(chr, 0x72, 0xccccccp-27f);
            if (!BtlChar_TestMemberUnk70(chr) && !(BtlParam_GetFlags(chr) & 0x100)) {
                chr->unkDE8 = 0;
            }
        }
        ({ __auto_type __r2l85 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l86 = (chr); BtlMember_SpendKi(__r2l86, __r2l85, 0); });
        BtlChar_PlayVoice(chr, 0xC);
        chr->unkDE0 += BtlKiBlast_GetHitsOf(chr, 0);
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        idle = BtlChar_TestFlag(chr, 0xE) ? 0x26 : 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x71:
            case 0x72:
                BtlAnim_AdvanceThen(chr, idle, 0xccccccp-26f, 0);
                ({ __auto_type __r2l87 = (BtlAnim_GetId(chr) + 4); __auto_type __r2l88 = (BtlAnim_GetId(chr) + 2); __auto_type __r2l89 = (chr); BtlAct_SetPitchMotion(__r2l89, __r2l88, __r2l87, 1); });
                break;
            case 0:
            case 0x26:
                BtlAnim_Advance(chr, 1);
                if (!BtlChar_TestFlag(chr, 0x34)) {
                    BtlAct_Request(chr, 0xB);
                }
                BtlChar_SetFlag(chr, 0x87);
                break;
        }
        zero = 0x0p0f;
        BtlMove_Step(chr, 2, 5, 7, zero, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 5)) {
            BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
            BtlCharApi_CalcAimDir(chr->objId, 0x11, &pos, &chr->unkDD0, (-0xa0d97ap-24f), 0xa0d97ap-24f);
        } else {
            chr->unkDD0.x = Mathf_Sin(BtlChar_GetPos(chr)->facing);
            chr->unkDD0.y = zero;
            chr->unkDD0.z = Mathf_Cos(BtlChar_GetPos(chr)->facing);
            chr->unkDD0.w = zero;
        }
    }
    if (phase == 2) {
        BtlDecide_Attack(chr, 0xC);
        switch (BtlAnim_GetId(chr)) {
            case 0x71:
            case 0x72:
                if (BtlChar_TestFlag(chr, 0x31)) {
                    ({ __auto_type __r2l90 = (BtlAct_GetQueued(chr)); __auto_type __r2l91 = (chr); BtlAct_Request(__r2l91, __r2l90); });
                }
                break;
            case 0:
            case 0x26:
                BtlDecide_Main(chr, 0x81CEA);
                ({ __auto_type __r2l92 = (BtlAct_GetQueued(chr)); __auto_type __r2l93 = (chr); BtlAct_Request(__r2l93, __r2l92); });
                break;
        }
    }
}


s32 BtlAct_ChargedKiBlastHandler(Chr *chr, s32 phase) {
    Vec4 pos;
    f32 frame;
    f32 zero;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x7B, 0x999999p-26f);
        chr->unkDF0 = BtlAct_PlaySubAnim(chr, 0x7D);
        BtlChar_SetFxBit(chr, 0x17);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        chr->unkDE0++;
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x7B:
                BtlAnim_AdvanceThen(chr, 0x7C, 0x0p0f, 0);
                BtlChar_SetFlag(chr, 0x8E);
                break;
            case 0x7C:
                BtlAnim_AdvanceThen(chr, 0x7D, 0x0p0f, 0);
                BtlChar_SetFlag(chr, 0x8E);
                chr->unkDEC = BtlAnim_GetProgress(chr);
                break;
            case 0x7D:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                frame = BtlAnim_GetFrame(chr);
                if (frame < (f32)({ __auto_type __r2l94 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l94, 4, 0, 0); })) {
                    BtlChar_SetFlag(chr, 0x8E);
                }
                if (BtlAnim_IsNew(chr)) {
                    ({ __auto_type __r2l95 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l96 = (chr); BtlMember_SpendKi(__r2l96, __r2l95, 0); });
                    BtlChar_PlayVoice(chr, 0x25);
                }
                break;
        }
        zero = 0x0p0f;
        BtlMove_Step(chr, 2, 5, 7, zero, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        ({ __auto_type __r2l97 = (BtlAnim_GetId(chr) + 6); __auto_type __r2l98 = (BtlAnim_GetId(chr) + 3); __auto_type __r2l99 = (chr); BtlAct_SetPitchMotion(__r2l99, __r2l98, __r2l97, 1); });
        if (BtlChar_TestFlag(chr, 5)) {
            BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
            BtlCharApi_CalcAimDir(chr->objId, chr->unkDF0, &pos, &chr->unkDD0, (-0xa0d97ap-24f), 0xa0d97ap-24f);
        } else {
            chr->unkDD0.x = Mathf_Sin(BtlChar_GetPos(chr)->facing);
            chr->unkDD0.y = zero;
            chr->unkDD0.z = Mathf_Cos(BtlChar_GetPos(chr)->facing);
            chr->unkDD0.w = zero;
        }
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x7C) {
            if (BtlInput_TestAction(chr, 0x5B, 1)) {
                BtlAnim_Request(chr, 0x7D, 0x0p0f);
            }
        }
    }
}






s32 BtlAct_DashKiBlastHandler(Chr *chr, s32 phase) {
    s32 anim;
    Vec4 * __ptr32 __uptr dir;
    f32 speed;
    f32 yawAccel;
    f32 max;
    f32 tmp;
    f32 tmp2;

    if (phase == 0) {
        anim = 0;
        switch (BtlUtil_AngleToSector(BtlAct_GetFacingRelCam(chr))) {
            case 0:
                anim = 0x77;
                if (BtlChar_TestFlag(chr, 5)) {
                    chr->work[0] |= 1;
                    BtlChar_SetHeldFlag(chr, 0xE);
                }
                break;
            case 2:
                anim = 0x78;
                break;
            case 1:
                anim = 0x77;
                break;
            case 3:
                anim = 0x79;
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        ({ __auto_type __r2l100 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l101 = (chr); BtlMember_SpendKi(__r2l101, __r2l100, 0); });
        BtlChar_PlayVoice(chr, 0xC);
        chr->unkDE0 += ({ __auto_type __r2l102 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l102, 4, 0, 3); });
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xF);
        }
        dir = &chr->unkDD0;
        ({ __auto_type __r2l103 = (&BtlChar_GetPos(chr)->vel); __auto_type __r2l104 = (dir); Vec4_Copy(__r2l104, __r2l103); });
        switch (BtlAnim_GetId(chr)) {
            case 0x77:
                break;
            case 0x78:
                tmp = -dir->x;
                tmp2 = chr->unkDD0.z;
                chr->unkDD0.z = tmp;
                dir->x = tmp2;
                break;
            case 0x79:
                tmp = -chr->unkDD0.z;
                tmp2 = dir->x;
                dir->x = tmp;
                chr->unkDD0.z = tmp2;
                break;
        }
        if ((chr->work[0] & 1) && BtlChar_TestFlag(chr, 5)) {
            yawAccel = 0xa0d97ap-26f;
            speed = ({ __auto_type __r2l105 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l106 = (chr); BtlMoveParam_GetSpeed(__r2l106, __r2l105); });
            max = 0xf14637p-24f;
            if (chr->actionFrame == 0) {
                yawAccel = 0xc90fdap-22f;
            }
            ({ __auto_type __r2l141 = (max); __auto_type __r2l142 = (0x0p0f); __auto_type __r2l143 = (({ __auto_type __r2l107 = (0x800000p-23f); __auto_type __r2l108 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l108, __r2l107); }) * max); __auto_type __r2l144 = (0x0p0f); __auto_type __r2l145 = (yawAccel); __auto_type __r2l146 = (speed); __auto_type __r2l147 = (chr); BtlMove_SteerAtOpponent(__r2l147, __r2l146, __r2l145, __r2l144, __r2l143, __r2l142, __r2l141); });
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x800000p-24f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0xed0979p-23f);
        } else {
            speed = ({ __auto_type __r2l109 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l110 = (chr); BtlMoveParam_GetSpeed(__r2l110, __r2l109); });
            ({ __auto_type __r2l111 = (BtlMoveParam_GetTurnRate(chr, 0)); __auto_type __r2l112 = (chr); BtlMove_TurnYaw(__r2l112, 0, __r2l111); });
            BtlMove_TurnPitch(chr, 5, 0xa0d97ap-26f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
        }
        BtlMove_ApplyGravity(chr);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetFlag(chr, 0xCA);
        BtlChar_SetFxBit(chr, 0xB);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 5) && (chr->work[0] & 1)) {
            ({ __auto_type __r2l113 = (BtlChar_GetPos(chr)->speed); __auto_type __r2l114 = (chr); BtlMove_SetLeanX(__r2l114, __r2l113); });
        }
    }
    if (phase == 2) {
        if (0x800000p-24f < BtlAnim_GetProgress(chr)) {
            BtlDecide_Attack(chr, 0xC000);
            if (BtlInput_TestAction(chr, 0x2C, 1)) {
                BtlAct_SetQueue(chr, 0, 0x3E);
            }
            if (BtlChar_TestFlag(chr, 0x31)) {
                ({ __auto_type __r2l115 = (BtlAct_GetQueued(chr)); __auto_type __r2l116 = (chr); BtlAct_Request(__r2l116, __r2l115); });
            }
        }
    }
}


s32 BtlAct_DashChargedKiBlastHandler(Chr *chr, s32 phase) {
    s32 anim;
    Vec4 * __ptr32 __uptr dir;
    f32 speed;
    f32 yawAccel;
    f32 max;
    f32 tmp;
    f32 tmp2;
    f32 frame;

    if (phase == 0) {
        anim = 0;
        switch (BtlUtil_AngleToSector(BtlAct_GetFacingRelCam(chr))) {
            case 0:
                anim = 0x84;
                if (BtlChar_TestFlag(chr, 5)) {
                    chr->work[0] |= 1;
                    BtlChar_SetHeldFlag(chr, 0xE);
                }
                break;
            case 2:
                anim = 0x87;
                break;
            case 1:
                anim = 0x84;
                break;
            case 3:
                anim = 0x8A;
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        chr->unkDF0 = BtlAct_PlaySubAnim(chr, anim + 2);
        BtlChar_SetFxBit(chr, 0x17);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        chr->unkDE0++;
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x84:
            case 0x87:
            case 0x8A:
                ({ __auto_type __r2l117 = (0x0p0f); __auto_type __r2l118 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l119 = (chr); BtlAnim_AdvanceThen(__r2l119, __r2l118, __r2l117, 0); });
                BtlChar_SetFlag(chr, 0x8E);
                break;
            case 0x85:
            case 0x88:
            case 0x8B:
                ({ __auto_type __r2l120 = (0x0p0f); __auto_type __r2l121 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l122 = (chr); BtlAnim_AdvanceThen(__r2l122, __r2l121, __r2l120, 0); });
                BtlChar_SetFlag(chr, 0x8E);
                chr->unkDEC = BtlAnim_GetProgress(chr);
                break;
            case 0x86:
            case 0x89:
            case 0x8C:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xF);
                }
                if (BtlAnim_IsNew(chr)) {
                    BtlChar_PlayVoice(chr, 0x25);
                    ({ __auto_type __r2l123 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l124 = (chr); BtlMember_SpendKi(__r2l124, __r2l123, 0); });
                }
                frame = BtlAnim_GetFrame(chr);
                if (frame < (f32)({ __auto_type __r2l125 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l125, 4, 0, 0); })) {
                    BtlChar_SetFlag(chr, 0x8E);
                }
                break;
        }
        dir = &chr->unkDD0;
        ({ __auto_type __r2l126 = (&BtlChar_GetPos(chr)->vel); __auto_type __r2l127 = (dir); Vec4_Copy(__r2l127, __r2l126); });
        switch (BtlAnim_GetId(chr)) {
            case 0x89:
                tmp = -dir->x;
                tmp2 = chr->unkDD0.z;
                chr->unkDD0.z = tmp;
                dir->x = tmp2;
                break;
            case 0x8C:
                tmp = -chr->unkDD0.z;
                tmp2 = dir->x;
                dir->x = tmp;
                chr->unkDD0.z = tmp2;
                break;
        }
        if ((chr->work[0] & 1) && BtlChar_TestFlag(chr, 5)) {
            yawAccel = 0xa0d97ap-26f;
            speed = ({ __auto_type __r2l128 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l129 = (chr); BtlMoveParam_GetSpeed(__r2l129, __r2l128); });
            max = 0xf14637p-24f;
            if (chr->actionFrame == 0) {
                yawAccel = 0xc90fdap-22f;
            }
            ({ __auto_type __r2l148 = (max); __auto_type __r2l149 = (0x0p0f); __auto_type __r2l150 = (({ __auto_type __r2l130 = (0x800000p-23f); __auto_type __r2l131 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l131, __r2l130); }) * max); __auto_type __r2l151 = (0x0p0f); __auto_type __r2l152 = (yawAccel); __auto_type __r2l153 = (speed); __auto_type __r2l154 = (chr); BtlMove_SteerAtOpponent(__r2l154, __r2l153, __r2l152, __r2l151, __r2l150, __r2l149, __r2l148); });
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x800000p-24f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0xed0979p-23f);
        } else {
            speed = ({ __auto_type __r2l132 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l133 = (chr); BtlMoveParam_GetSpeed(__r2l133, __r2l132); });
            ({ __auto_type __r2l134 = (BtlMoveParam_GetTurnRate(chr, 0)); __auto_type __r2l135 = (chr); BtlMove_TurnYaw(__r2l135, 0, __r2l134); });
            BtlMove_TurnPitch(chr, 5, 0xa0d97ap-26f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
        }
        BtlMove_ApplyGravity(chr);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetFlag(chr, 0xCA);
        BtlChar_SetFxBit(chr, 0xB);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_TestFlag(chr, 5) && (chr->work[0] & 1)) {
            ({ __auto_type __r2l136 = (BtlChar_GetPos(chr)->speed); __auto_type __r2l137 = (chr); BtlMove_SetLeanX(__r2l137, __r2l136); });
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x84:
            case 0x87:
            case 0x8A:
                break;
            case 0x85:
            case 0x88:
            case 0x8B:
                if (BtlInput_TestAction(chr, 0x5B, 1)) {
                    ({ __auto_type __r2l138 = (0x0p0f); __auto_type __r2l139 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l140 = (chr); BtlAnim_Request(__r2l140, __r2l139, __r2l138); });
                }
                break;
            case 0x86:
            case 0x89:
            case 0x8C:
                break;
        }
    }
}
