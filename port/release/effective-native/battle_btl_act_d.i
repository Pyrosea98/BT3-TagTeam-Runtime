# 1 "/src/src/battle/btl_act_d.c"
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
# 1 "/src/src/battle/btl_act_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_d.c" 2
# 1 "include/battle/btl_act_d.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_d.h" 2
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
# 6 "include/battle/btl_act_d.h" 2







typedef struct BtlActDPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x40 - 0x20];
               Vec4 unk40;
               u8 unk50[0x80 - 0x50];
               Vec4 dir;
               f32 pitch;
               f32 yaw;
               f32 speed;
               f32 fallSpeed;
               f32 leanX;
               f32 unkA4;
               f32 unkA8;
               f32 unkAC;
               f32 unkB0;
               f32 groundY;
               u8 unkB8[0xD0 - 0xB8];
               s32 unkD0;

} BtlActDPose;


typedef struct BtlActDAttack {
               s32 flags;
               s16 motion;
               s16 motion2;
               s8 parts;
               s8 unk9;
               s8 cut;
               s8 follow[2];
               u8 padD[3];
               f32 unk10;
               f32 unk14;
               f32 unk18;
               f32 unk1C;
               s32 unk20;
} BtlActDAttack;


typedef struct BtlActDGauge {
               s32 hp;
               s32 hpMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               u8 unk14[0x28 - 0x14];
               s32 unk28;
               s32 unk2C;
               s32 unk30;
} BtlActDGauge;


typedef struct BtlActDMember {
               u8 unk0[0xA0];
               s32 unkA0;
} BtlActDMember;


typedef struct BtlActDChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];
                 u8 unk420[0x948 - 0x420];
                 s32 action;
                 s32 request;
                 s32 prev;
                 s32 queue[4];
                 s32 actionFrame;
                 u8 unk968[0xCF8 - 0x968];
                 BtlActDAttack attack;
                 u8 unkD1C[0xD68 - 0xD1C];
                 s32 unkD68;
                 u8 unkD6C[0xDD0 - 0xD6C];
                 Vec4 aimDir;
                 s32 unkDE0;
                 s32 unkDE4;
                 s32 unkDE8;
                 f32 unkDEC;
                 s32 unkDF0;
                 u8 unkDF4[0xFF0 - 0xDF4];
                 s32 unkFF0;
                 u8 unkFF4[0x1600 - 0xFF4];
} BtlActDChr;

s32 BtlAct_KiBlastB2(BtlActDChr *chr, s32 phase);
s32 BtlAct_KiBlastChargeB3(BtlActDChr *chr, s32 phase);
s32 BtlAct_KiVolley95(BtlActDChr *chr, s32 phase);
void BtlAct_PlayLandFx(BtlActDChr *chr, s32 hard);
s32 BtlAct_GetIdleMotion(BtlActDChr *chr);
s32 BtlAct_NeutralHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_IdleOnceHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_MoveHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_CloseMoveHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_DashMoveHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_JumpStartHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_JumpAirHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_AscendHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_DescendHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_HopHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_FastAscendHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_FastDescendHandler(BtlActDChr *chr, s32 phase);
s32 BtlAct_HomingDashHandler(BtlActDChr *chr, s32 phase);
# 3 "/src/src/battle/btl_act_d.c" 2
# 35 "/src/src/battle/btl_act_d.c"
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 Vec3_Length(Vec4 *v);
extern s32 Battle_GetMode(void);

extern void *BtlChar_GetObj(BtlActDChr *chr);
extern BtlActDPose *BtlChar_GetPos(BtlActDChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlActDChr *chr);
extern s32 BtlChar_IsStage4Or27(void);
extern void BtlChar_PlayVoice(BtlActDChr *chr, s32 kind);
extern void BtlChar_SetVibration(BtlActDChr *chr, f32 power, f32 seconds);
extern void BtlChar_Vibrate(BtlActDChr *chr, f32 power, f32 seconds);
extern s32 BtlChar_TestFlag(BtlActDChr *chr, s32 n);
extern s32 BtlChar_IsFlagRaised(BtlActDChr *chr, s32 n);
extern void BtlChar_SetFlag(BtlActDChr *chr, s32 n);
extern void BtlChar_SetHeldFlag(BtlActDChr *chr, s32 n);
extern void BtlChar_ClearFlag(BtlActDChr *chr, s32 n);
extern void BtlChar_SetFxBit(BtlActDChr *chr, s32 n);
extern void BtlChar_SetLookEnabled(BtlActDChr *chr, s32 enabled);
extern void BtlCharSnd_PlayCommon(BtlActDChr *chr, s32 id);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4);
extern void ChrCam_RequestCut(BtlActDChr *chr, s32 table, s32 index);
extern void ChrCam_EndCut(BtlActDChr *chr);

extern s32 BtlInput_TestAction(BtlActDChr *chr, s32 id, s32 want);
extern s32 BtlInput_IsHeld(BtlActDChr *chr, u32 mask);
extern f32 BtlInput_GetStickY(BtlActDChr *chr);
extern f32 BtlInput_GetStickLength(BtlActDChr *chr);

extern BtlActDGauge *BtlMember_GetActiveGauge(BtlActDChr *chr);
extern void *BtlMember_GetActive(BtlActDChr *chr);
extern s32 BtlMember_SpendKi(BtlActDChr *chr, s32 amount, s32 force);

extern void BtlAct_Request(BtlActDChr *chr, s32 id);
extern s32 BtlAct_HasQueued(BtlActDChr *chr);
extern s32 BtlAct_GetCurrent(BtlActDChr *chr);
extern s32 BtlAct_GetRequested(BtlActDChr *chr);
extern s32 BtlAct_GetPrev(BtlActDChr *chr);
extern s32 BtlAct_GetQueued(BtlActDChr *chr);
extern s32 BtlAct_IsAttackId(s32 id);
extern void BtlAct_LatchAttack(BtlActDChr *chr);
extern f32 BtlAct_GetGroundY(BtlActDChr *chr);
extern f32 BtlAct_GetHeight(BtlActDChr *chr);
extern f32 BtlAct_GetFramesToGround(BtlActDChr *chr);
extern f32 BtlAct_GetRotYRelCam(BtlActDChr *chr);
extern f32 BtlAct_GetVelDirRelCam(BtlActDChr *chr);
extern f32 BtlAct_ScaleSpeedByApproach(BtlActDChr *chr, f32 speed, f32 range);
extern void BtlAct_SetPitchMotion(BtlActDChr *chr, s32 motionUp, s32 motionDown, s32 recalc);

extern void BtlAnim_Play(BtlActDChr *chr, s32 anim, f32 blend);
extern void BtlAnim_Request(BtlActDChr *chr, s32 anim, f32 blend);
extern void BtlAnim_RequestKeep(BtlActDChr *chr, s32 anim, f32 blend);
extern void BtlAnim_PlaySub(BtlActDChr *chr, s32 anim);
extern void BtlAnim_SetUnkC8C(BtlActDChr *chr, f32 v);
extern void BtlAnim_SetDuration(BtlActDChr *chr, f32 seconds);
extern s32 BtlAnim_GetId(BtlActDChr *chr);
extern f32 BtlAnim_GetFrame(BtlActDChr *chr);
extern f32 BtlAnim_GetProgress(BtlActDChr *chr);
extern s32 BtlAnim_Advance(BtlActDChr *chr, s32 flags);
extern s32 BtlAnim_AdvanceThen(BtlActDChr *chr, s32 next, f32 blend, s32 flags);
extern void BtlAnim_AdvanceLoop(BtlActDChr *chr, s32 flags);
extern s32 BtlAnim_PassedRatio(BtlActDChr *chr, f32 ratio);
extern s32 BtlAnim_IsNew(BtlActDChr *chr);

extern void BtlMove_TurnYaw(BtlActDChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnPitch(BtlActDChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_SteerAtOpponent(BtlActDChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
extern void BtlMove_TurnModelYaw(BtlActDChr *chr, f32 maxStep, f32 rate);
extern void BtlMove_SetDirection(BtlActDChr *chr, s32 mode);
extern void BtlMove_Advance(BtlActDChr *chr, f32 speed, f32 accel);
extern void BtlMove_Step(BtlActDChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_MoveVertical(BtlActDChr *chr, f32 speed, f32 accel);
extern void BtlMove_BrakeVertical(BtlActDChr *chr);
extern void BtlMove_ApplyGravity(BtlActDChr *chr);
extern void BtlMove_SetLeanX(BtlActDChr *chr, f32 v);
extern s32 BtlMove_IsBlockedByOpponent(BtlActDChr *chr);
extern void BtlMove_RequestOrbit(BtlActDChr *chr, f32 near, f32 far);
extern f32 BtlMove_CalcJumpSpeed(f32 height);

extern f32 BtlOpp_GetGapXZ(BtlActDChr *chr);
extern f32 BtlOpp_GetYawFromFacing(BtlActDChr *chr);
extern s32 BtlOpp_GetSeenAction(BtlActDChr *chr);
extern f32 BtlUtil_ApproachF(f32 cur, f32 target, f32 step);
extern f32 BtlUtil_MinF(f32 a, f32 b);

extern s32 BtlAct_PlaySubAnim(BtlActDChr *chr, s32 anim);
extern s32 BtlParam_GetFlags(BtlActDChr *chr);
extern s32 BtlParam_GetUnk2(BtlActDChr *chr);
extern s32 BtlParam_CanFly(BtlActDChr *chr);
extern s32 BtlKiBlast_GetKiCost(BtlActDChr *chr);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_CalcAimDir(s32 objId, s32 node, Vec4 *pos, Vec4 *out, f32 a, f32 b);
extern s32 BtlObjAnim_QueryEvent(void *obj, u64 mask, s32 layer, s32 what);





s32 BtlAct_KiBlastB2(BtlActDChr *chr, s32 phase) {
    Vec4 pos;
    f32 r;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x7A, 0x999999p-26f);
        ({ __auto_type __r2l1 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l2 = (chr); BtlMember_SpendKi(__r2l2, __r2l1, 0); });
        BtlChar_PlayVoice(chr, 0xC);
        BtlChar_GetPos(chr)->speed = 0x0p0f;
        BtlChar_GetPos(chr)->fallSpeed = 0x0p0f;
        chr->unkDE0 += ({ __auto_type __r2l3 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l3, 4, 0, 3); });
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 0)) {
            if (BtlChar_TestFlag(chr, 0xE)) {
                BtlAct_Request(chr, 0xB);
            } else {
                BtlAct_Request(chr, 0x11);
            }
        }
        BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 5)) {
            BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
            BtlCharApi_CalcAimDir(chr->objId, 0x11, &pos, &chr->aimDir, 0xa0d97ap-25f, 0xc90fdap-24f);
        } else {
            r = 0xb50481p-24f;
            chr->aimDir.x = Mathf_Sin(BtlChar_GetPos(chr)->yaw) * r;
            chr->aimDir.y = r;
            chr->aimDir.z = Mathf_Cos(BtlChar_GetPos(chr)->yaw) * r;
            chr->aimDir.w = 0x0p0f;
        }
    }
}






s32 BtlAct_KiBlastChargeB3(BtlActDChr *chr, s32 phase) {
    Vec4 pos;
    f32 r;
    f32 frame;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x8D, 0x999999p-26f);
        chr->unkDF0 = BtlAct_PlaySubAnim(chr, 0x8F);
        BtlChar_SetFxBit(chr, 0x17);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        chr->unkDE0++;
        chr->unkDE4 = 0x1E;
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x8D:
                ({ __auto_type __r2l4 = (0x0p0f); __auto_type __r2l5 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l6 = (chr); BtlAnim_AdvanceThen(__r2l6, __r2l5, __r2l4, 0); });
                BtlChar_SetFlag(chr, 0x8E);
                break;
            case 0x8E:
                ({ __auto_type __r2l7 = (0x0p0f); __auto_type __r2l8 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l9 = (chr); BtlAnim_AdvanceThen(__r2l9, __r2l8, __r2l7, 0); });
                BtlChar_SetFlag(chr, 0x8E);
                chr->unkDEC = BtlAnim_GetProgress(chr);
                break;
            case 0x8F:
                if (BtlAnim_Advance(chr, 0)) {
                    if (BtlChar_TestFlag(chr, 0xE)) {
                        BtlAct_Request(chr, 0xB);
                    } else {
                        BtlAct_Request(chr, 0x11);
                    }
                }
                if (BtlAnim_IsNew(chr)) {
                    BtlChar_PlayVoice(chr, 0x25);
                    ({ __auto_type __r2l10 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l11 = (chr); BtlMember_SpendKi(__r2l11, __r2l10, 0); });
                }
                frame = BtlAnim_GetFrame(chr);
                if (frame < ({ __auto_type __r2l12 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l12, 4, 0, 0); })) {
                    BtlChar_SetFlag(chr, 0x8E);
                }
                break;
        }
        BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 5)) {
            BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
            BtlCharApi_CalcAimDir(chr->objId, 0x11, &pos, &chr->aimDir, 0xa0d97ap-25f, 0xc90fdap-24f);
        } else {
            r = 0xb50481p-24f;
            chr->aimDir.x = Mathf_Sin(BtlChar_GetPos(chr)->yaw) * r;
            chr->aimDir.y = r;
            chr->aimDir.z = Mathf_Cos(BtlChar_GetPos(chr)->yaw) * r;
            chr->aimDir.w = 0x0p0f;
        }
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x8E) {
            if (BtlInput_TestAction(chr, 0x5B, 1)) {
                ({ __auto_type __r2l13 = (0x0p0f); __auto_type __r2l14 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l15 = (chr); BtlAnim_Request(__r2l15, __r2l14, __r2l13); });
            }
        }
    }
}





s32 BtlAct_KiVolley95(BtlActDChr *chr, s32 phase) {
    Vec4 pos;
    s32 * __ptr32 __uptr count = &chr->work[2];
    BtlActDAttack * __ptr32 __uptr atk = &chr->attack;
    s32 next;

    if (phase == 0) {
        BtlAct_LatchAttack(chr);
        BtlAnim_Play(chr, 0x71, 0xccccccp-27f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_PlayVoice(chr, 0x14);
        if (atk->flags & 0x80) {
            BtlChar_SetFlag(chr, 0xCD);
        }
        if (atk->cut >= 0) {
            ChrCam_RequestCut(chr, 1, atk->cut);
        }
        if (atk->unk9 < 4) {
            if (atk->unk9 > 0) {
                BtlChar_SetFxBit(chr, 0xD);
            }
        }
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x71:
            case 0x72:
                if (BtlAnim_IsNew(chr)) {
                    (*count)++;
                    ({ __auto_type __r2l16 = (BtlKiBlast_GetKiCost(chr)); __auto_type __r2l17 = (chr); BtlMember_SpendKi(__r2l17, __r2l16, 0); });
                }
                BtlAnim_SetDuration(chr, 0xccccccp-27f);
                if (BtlAnim_Advance(chr, 0)) {
                    if (*count >= 10) {
                        BtlAct_Request(chr, 0xB);
                    } else {
                        if (BtlParam_GetFlags(chr) & 0x100) {
                            next = 0x72;
                        } else if (BtlChar_TestMemberUnk70(chr)) {
                            next = 0x72;
                        } else if (BtlAnim_GetId(chr) == 0x71) {
                            next = 0x72;
                        } else {
                            next = 0x71;
                        }
                        BtlAnim_Request(chr, next, 0x0p0f);
                    }
                }
                ({ __auto_type __r2l18 = (BtlAnim_GetId(chr) + 4); __auto_type __r2l19 = (BtlAnim_GetId(chr) + 2); __auto_type __r2l20 = (chr); BtlAct_SetPitchMotion(__r2l20, __r2l19, __r2l18, 1); });
                break;
        }
        BtlMove_Step(chr, 2, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        if (BtlChar_TestFlag(chr, 5)) {
            BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
            BtlCharApi_CalcAimDir(chr->objId, 0x11, &pos, &chr->aimDir, (-0xa0d97ap-24f), 0xa0d97ap-24f);
        } else {
            chr->aimDir.x = Mathf_Sin(BtlChar_GetPos(chr)->yaw);
            chr->aimDir.y = 0x0p0f;
            chr->aimDir.z = Mathf_Cos(BtlChar_GetPos(chr)->yaw);
            chr->aimDir.w = 0x0p0f;
        }
        if (atk->flags & 0x40) {
            if (BtlChar_IsFlagRaised(chr, 0x5B)) {
                if (atk->cut >= 0) {
                    ChrCam_EndCut(chr);
                }
            }
        }
    }
}





void BtlAct_PlayLandFx(BtlActDChr *chr, s32 hard) {
    s32 snd;

    if (BtlParam_GetUnk2(chr) == 4) {
        ({ __auto_type __r2l21 = (0xccccccp-27f); __auto_type __r2l22 = (0xccccccp-24f); __auto_type __r2l23 = (0xfa0000p-14f); __auto_type __r2l24 = (0xc80000p-17f); __auto_type __r2l25 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l25, __r2l24, __r2l23, __r2l22, __r2l21); });
        ({ __auto_type __r2l26 = (0x999999p-25f); __auto_type __r2l27 = (0xc00000p-22f); __auto_type __r2l28 = (0xfa0000p-14f); __auto_type __r2l29 = (0xc80000p-17f); __auto_type __r2l30 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l30, __r2l29, __r2l28, __r2l27, __r2l26); });
        BtlCharSnd_PlayCommon(chr, 0x25);
        BtlChar_SetFxBit(chr, 0x35);
        return;
    }
    if (BtlParam_GetFlags(chr) & 0x8000) {
        snd = 0xB;
    } else {
        snd = (hard != 0) ? 0x30 : 0x33;
    }
    BtlCharSnd_PlayCommon(chr, snd);
    BtlChar_SetFxBit(chr, 0x32);
}





s32 BtlAct_GetIdleMotion(BtlActDChr *chr) {
    s32 motion;

    if (BtlChar_TestFlag(chr, 0xE)) {
        if (!BtlParam_CanFly(chr)) {
            if (!BtlChar_TestFlag(chr, 0x11)) {
                motion = 0x18B;
            } else {
                motion = (BtlMember_GetActiveGauge(chr)->unk28 != 0) ? 0x27 : 0x26;
            }
        } else {
            motion = (BtlMember_GetActiveGauge(chr)->unk28 != 0) ? 0x27 : 0x26;
        }
    } else {
        motion = BtlMember_GetActiveGauge(chr)->unk28 != 0;
    }
    return motion;
}


extern s32 BtlDecide_Common(BtlActDChr *chr, s32 mask);
extern s32 BtlDecide_Main(BtlActDChr *chr, u32 mask);
extern s32 BtlDecide_Attack(BtlActDChr *chr, u32 mask);
# 377 "/src/src/battle/btl_act_d.c"
s32 BtlAct_NeutralHandler(BtlActDChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 look;
    s32 motion;
    f32 speed;

    if (phase == 0) {
        if (BtlAct_GetHeight(chr) < 0xed0979p-25f) {
            BtlChar_ClearFlag(chr, 0xE);
        }
        ({ __auto_type __r2l31 = (0x999999p-26f); __auto_type __r2l32 = (BtlAct_GetIdleMotion(chr)); __auto_type __r2l33 = (chr); BtlAnim_Play(__r2l33, __r2l32, __r2l31); });
    }
    if (phase == 1) {
        look = 1;
        if (BtlChar_TestFlag(chr, 0xE)) {
            if (BtlChar_TestFlag(chr, 0xF)) {
                BtlChar_ClearFlag(chr, 0xE);
            }
        } else if (!BtlChar_TestFlag(chr, 0xF)) {
            if (BtlChar_TestFlag(chr, 0x11)) {
                BtlChar_SetHeldFlag(chr, 0xE);
            }
        }
        BtlAnim_AdvanceLoop(chr, 0);
        if (BtlMove_IsBlockedByOpponent(chr)) {
            BtlChar_GetPos(chr)->speed = 0x0p0f;
        }
        speed = 0xed0979p-24f;
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, speed);
        if (BtlAnim_GetId(chr) == 0x18B) {
            BtlMove_MoveVertical(chr, speed, speed);
        } else {
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetFlag(chr, 0x25);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
            if (BtlParam_GetFlags(chr) & 0x10000) {
                BtlChar_SetFlag(chr, 0x137);
                look = 0;
            }
        }
        motion = BtlAct_GetIdleMotion(chr);
        if (BtlAnim_GetId(chr) != motion) {
            BtlAnim_Request(chr, motion, 0x999999p-26f);
        }
        if (look) {
            BtlChar_SetLookEnabled(chr, 1);
        }
    }
    if (phase == 2) {
        if (Battle_GetMode() != 1) {
            if (BtlChar_TestFlag(chr, 3)) {
                if (((BtlActDMember * __ptr32 __uptr )BtlMember_GetActive(chr))->unkA0 <= 0) {
                    if (!BtlChar_TestFlag(chr, 0xB1)) {
                        if (++(*timer) > 90) {
                            BtlAct_Request(chr, 0x43);
                        }
                    }
                }
            }
        }
        BtlDecide_Main(chr, 0x22FCBFEB);
        BtlDecide_Attack(chr, 0x0800054F);
        BtlDecide_Common(chr, 0xF);
        ({ __auto_type __r2l34 = (BtlAct_GetQueued(chr)); __auto_type __r2l35 = (chr); BtlAct_Request(__r2l35, __r2l34); });
    }
}


s32 BtlAct_IdleOnceHandler(BtlActDChr *chr, s32 phase) {
    if (phase == 0) {
        ({ __auto_type __r2l36 = (0x999999p-26f); __auto_type __r2l37 = (BtlAct_GetIdleMotion(chr)); __auto_type __r2l38 = (chr); BtlAnim_Play(__r2l38, __r2l37, __r2l36); });
    }
    if (phase == 1) {
        BtlAnim_SetDuration(chr, 0x800000p-23f);
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x1C);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
            if (BtlParam_GetFlags(chr) & 0x10000) {
                BtlChar_SetFlag(chr, 0x137);
            }
        }
    }
}

extern f32 BtlMoveParam_GetSpeed(BtlActDChr *chr, s32 kind);
extern s32 BtlMove_TurnYawRet(BtlActDChr *chr, s32 mode, f32 maxStep) __asm__("BtlMove_TurnYaw");






s32 BtlAct_MoveHandler(BtlActDChr *chr, s32 phase) {
    s32 motion;
    s32 subNeg;
    s32 subPos;
    s32 pitchMode;
    f32 speed;
    f32 side;

    if (phase == 0) {
        motion = 2;
        if (!BtlParam_CanFly(chr)) {
            if (BtlChar_TestFlag(chr, 0xE)) {
                if (!BtlChar_TestFlag(chr, 0x11)) {
                    motion = 0x18B;
                }
            }
        }
        BtlAnim_Play(chr, motion, 0x999999p-26f);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlCharSnd_PlayCommon(chr, 0x38);
        }
    }
    if (phase == 1) {
        speed = ({ __auto_type __r2l39 = (BtlChar_TestFlag(chr, 0x11)); __auto_type __r2l40 = (chr); BtlMoveParam_GetSpeed(__r2l40, __r2l39); });
        subNeg = 0;
        subPos = 0;
        switch (BtlAnim_GetId(chr)) {
            case 2:
                BtlAnim_AdvanceThen(chr, 3, 0x0p0f, 0);
                subNeg = 4;
                subPos = 6;
                break;
            case 3:
                BtlAnim_AdvanceLoop(chr, 0);
                subNeg = 5;
                subPos = 7;
                break;
            case 0x18B:
                BtlAnim_AdvanceLoop(chr, 0);
                subNeg = -1;
                subPos = -1;
                break;
        }
        if (subNeg >= 0 && subPos >= 0) {
            side = Mathf_Sin(BtlAct_GetRotYRelCam(chr));
            if (0x0p0f < side) {
                BtlAnim_SetUnkC8C(chr, side);
                BtlAnim_PlaySub(chr, subPos);
            } else {
                BtlAnim_SetUnkC8C(chr, -side);
                BtlAnim_PlaySub(chr, subNeg);
            }
        }
        pitchMode = 5;
        if (BtlChar_TestFlag(chr, 0xE)) {
            if (BtlChar_TestFlag(chr, 5)) {
                pitchMode = 2;
            }
        }
        BtlMove_Step(chr, 0, pitchMode, 3, speed, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xC9);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetFlag(chr, 0x25);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetLookEnabled(chr, 1);
        if (BtlChar_TestFlag(chr, 0xE)) {
            if (BtlChar_TestFlag(chr, 0xF)) {
                BtlChar_ClearFlag(chr, 0xE);
            }
        }
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        if (BtlAnim_GetId(chr) == 0x18B) {
            if (BtlChar_TestFlag(chr, 0x11)) {
                BtlAnim_Request(chr, 3, 0x999999p-26f);
            }
        } else if (!BtlParam_CanFly(chr)) {
            if (!BtlChar_TestFlag(chr, 0x11)) {
                if (!BtlChar_TestFlag(chr, 0xF)) {
                    BtlAnim_Request(chr, 0x18B, 0x999999p-26f);
                }
            }
        }
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 1, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlDecide_Main(chr, 0x22981FEB);
        BtlDecide_Attack(chr, 0x0800040F);
        BtlDecide_Common(chr, 0xF);
        ({ __auto_type __r2l41 = (BtlAct_GetQueued(chr)); __auto_type __r2l42 = (chr); BtlAct_Request(__r2l42, __r2l41); });
    }
}






s32 BtlAct_CloseMoveHandler(BtlActDChr *chr, s32 phase) {
    f32 * __ptr32 __uptr lean = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 motion;
    f32 dir;
    f32 speed;

    if (phase == 0) {
        motion = 8;
        if (!(BtlInput_GetStickY(chr) < 0x0p0f)) {
            motion = 9;
        }
        if (!BtlParam_CanFly(chr)) {
            if (BtlChar_TestFlag(chr, 0xE)) {
                if (!BtlChar_TestFlag(chr, 0x11)) {
                    motion = 0x18B;
                }
            }
        }
        BtlAnim_Play(chr, motion, 0x999999p-26f);
        BtlMove_SetDirection(chr, 0);
        *lean = Mathf_Sin(BtlAct_GetVelDirRelCam(chr));
    }
    if (phase == 1) {
        if (BtlChar_TestFlag(chr, 0xE)) {
            if (BtlChar_TestFlag(chr, 0xF)) {
                BtlChar_ClearFlag(chr, 0xE);
            }
        }
        if (BtlAnim_GetId(chr) != 0x18B) {
            dir = BtlAct_GetVelDirRelCam(chr);
            if ((-0xc90fdap-23f) < dir && dir < 0xc90fdap-23f) {
                if (BtlAnim_GetId(chr) == 9) {
                    BtlAnim_RequestKeep(chr, 8, 0x999999p-26f);
                }
            } else {
                if (BtlAnim_GetId(chr) == 8) {
                    BtlAnim_RequestKeep(chr, 9, 0x999999p-26f);
                }
            }
            *lean = ({ __auto_type __r2l43 = (0x888888p-25f); __auto_type __r2l44 = (Mathf_Sin(dir)); __auto_type __r2l45 = (*lean); BtlUtil_ApproachF(__r2l45, __r2l44, __r2l43); });
            if (0x0p0f < *lean) {
                BtlAnim_SetUnkC8C(chr, *lean);
                BtlAnim_PlaySub(chr, 0xB);
            } else {
                BtlAnim_SetUnkC8C(chr, -*lean);
                BtlAnim_PlaySub(chr, 0xA);
            }
        }
        BtlAnim_AdvanceLoop(chr, 0);
        speed = ({ __auto_type __r2l134 = (0xf00000p-19f); __auto_type __r2l135 = (({ __auto_type __r2l46 = (BtlChar_TestFlag(chr, 0x11) + 2); __auto_type __r2l47 = (chr); BtlMoveParam_GetSpeed(__r2l47, __r2l46); })); __auto_type __r2l136 = (chr); BtlAct_ScaleSpeedByApproach(__r2l136, __r2l135, __r2l134); });
        ({ __auto_type __r2l48 = (0xed0979p-24f); __auto_type __r2l49 = (speed); __auto_type __r2l50 = (BtlChar_TestFlag(chr, 0xE) != 0); __auto_type __r2l51 = (chr); BtlMove_Step(__r2l51, 2, 2, __r2l50, __r2l49, __r2l48); });
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x1C);
        BtlChar_SetLookEnabled(chr, 1);
        BtlMove_RequestOrbit(chr, 0xa00000p-20f, 0xa00000p-19f);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        if (BtlAnim_GetId(chr) == 0x18B) {
            if (BtlChar_TestFlag(chr, 0x11)) {
                ({ __auto_type __r2l52 = (0x999999p-26f); __auto_type __r2l53 = ((BtlInput_GetStickY(chr) < 0x0p0f) ? 8 : 9); __auto_type __r2l54 = (chr); BtlAnim_Request(__r2l54, __r2l53, __r2l52); });
            }
        } else if (!BtlParam_CanFly(chr)) {
            if (!BtlChar_TestFlag(chr, 0x11)) {
                if (!BtlChar_TestFlag(chr, 0xF)) {
                    BtlAnim_Request(chr, 0x18B, 0x999999p-26f);
                }
            }
        }
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 2, 1)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlDecide_Main(chr, 0x229CBFE3);
        BtlDecide_Attack(chr, 0x0800054F);
        BtlDecide_Common(chr, 0xF);
        ({ __auto_type __r2l55 = (BtlAct_GetQueued(chr)); __auto_type __r2l56 = (chr); BtlAct_Request(__r2l56, __r2l55); });
    }
    if (phase == 3) {
        if (BtlAct_GetRequested(chr) == 0x11) {
            return BtlMove_TurnYawRet(chr, 0, 0xc90fdap-22f);
        }
    }
}

extern f32 BtlMoveParam_GetTurnRate(BtlActDChr *chr, s32 kind);






s32 BtlAct_DashMoveHandler(BtlActDChr *chr, s32 phase) {
    s32 subNeg;
    s32 subPos;
    s32 moving;
    s32 pitchMode;
    s32 resume;
    s32 queued;
    f32 ratio;
    f32 speed;
    f32 side;
    f32 toward;

    if (phase == 0) {
        resume = 0;
        switch (BtlAct_GetPrev(chr)) {
            case 0x3E:
            case 0xB0:
            case 0xB1:
                resume = 1;
                break;
        }
        if (resume) {
            BtlAnim_Play(chr, 0xD, 0x800000p-25f);
        } else {
            BtlAnim_Play(chr, 0xC, 0x999999p-26f);
            BtlChar_SetFlag(chr, 0xD0);
            BtlMove_TurnYaw(chr, 0, 0xc90fdap-22f);
            if (BtlChar_TestFlag(chr, 0x12)) {
                BtlCharSnd_PlayCommon(chr, 0x23);
            } else if (BtlChar_TestFlag(chr, 0x11)) {
                BtlCharSnd_PlayCommon(chr, 0x39);
            } else {
                BtlCharSnd_PlayCommon(chr, 0x1E);
            }
        }
    }
    if (phase == 1) {
        subNeg = 0;
        subPos = 0;
        ratio = 0x0p0f;
        moving = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0xC:
                BtlAnim_AdvanceThen(chr, 0xD, 0x999999p-26f, 0);
                subNeg = 0xF;
                ratio = BtlAnim_GetProgress(chr);
                subPos = 0x12;
                break;
            case 0xD:
                BtlAnim_AdvanceLoop(chr, 0);
                subNeg = 0x10;
                ratio = 0x800000p-23f;
                subPos = 0x13;
                break;
            case 0xE:
                if (BtlAnim_Advance(chr, 0)) {
                    chr->work[1] = 1;
                }
                subNeg = 0x11;
                ratio = 0x800000p-23f - BtlAnim_GetProgress(chr);
                subPos = 0x14;
                moving = 0;
                break;
            case 0x15:
                if (BtlAnim_IsNew(chr)) {
                    if (BtlChar_TestFlag(chr, 0xF)) {
                        BtlChar_SetFxBit(chr, 0x31);
                    }
                }
                if (BtlAnim_Advance(chr, 0)) {
                    chr->work[1] = 1;
                }
                subNeg = 0x16;
                ratio = 0x800000p-23f - BtlAnim_GetProgress(chr);
                subPos = 0x17;
                moving = 0;
                chr->work[0] &= ~1;
                break;
        }
        if (!(BtlParam_GetFlags(chr) & 0x20000)) {
            side = Mathf_Sin(BtlAct_GetRotYRelCam(chr));
            if (0x0p0f < side) {
                BtlAnim_SetUnkC8C(chr, side);
                BtlAnim_PlaySub(chr, subPos);
            } else {
                BtlAnim_SetUnkC8C(chr, -side);
                BtlAnim_PlaySub(chr, subNeg);
            }
        }
        if (BtlChar_TestFlag(chr, 5)) {
            if (moving) {
                if (!BtlChar_TestFlag(chr, 0xE) || !BtlInput_IsHeld(chr, 0xF0)) {
                    BtlChar_SetFlag(chr, 0x1A);
                }
            }
        }
        pitchMode = 5;
        if (BtlChar_TestFlag(chr, 0xE)) {
            if (BtlChar_TestFlag(chr, 5)) {
                pitchMode = 2;
            }
        }
        if (moving) {
            speed = ({ __auto_type __r2l57 = (BtlChar_TestFlag(chr, 0x11) + 4); __auto_type __r2l58 = (chr); BtlMoveParam_GetSpeed(__r2l58, __r2l57); });
            ({ __auto_type __r2l59 = (BtlMoveParam_GetTurnRate(chr, 0)); __auto_type __r2l60 = (chr); BtlMove_TurnYaw(__r2l60, 0, __r2l59); });
            BtlMove_TurnPitch(chr, pitchMode, 0xa0d97ap-26f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
            BtlMove_ApplyGravity(chr);
            BtlChar_SetFxBit(chr, 0xB);
            if (BtlChar_TestFlag(chr, 0xF)) {
                BtlChar_SetFxBit(chr, 0x30);
            }
        } else {
            BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        toward = Mathf_Cos(BtlOpp_GetYawFromFacing(chr));
        if (0x0p0f < toward) {
            ({ __auto_type __r2l61 = (BtlChar_GetPos(chr)->pitch * toward * ratio); __auto_type __r2l62 = (chr); BtlMove_SetLeanX(__r2l62, __r2l61); });
        }
        BtlChar_SetFlag(chr, 0xCA);
        BtlChar_SetFlag(chr, 0x25);
        BtlMove_RequestOrbit(chr, 0xc80000p-18f, 0xc80000p-17f);
        BtlChar_SetFxBit(chr, 0x3A);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlChar_IsStage4Or27()) {
            if (BtlChar_TestFlag(chr, 0x17)) {
                BtlChar_SetHeldFlag(chr, 0xE);
            }
        }
    }
    if (phase == 2) {
        if (chr->work[1] != 0) {
            BtlAct_Request(chr, 0xB);
            if (!BtlAct_HasQueued(chr)) {
                BtlDecide_Main(chr, 1);
                BtlDecide_Common(chr, 1);
            }
            ({ __auto_type __r2l63 = (BtlAct_GetQueued(chr)); __auto_type __r2l64 = (chr); BtlAct_Request(__r2l64, __r2l63); });
        }
        switch (BtlAnim_GetId(chr)) {
            case 0xC:
                if (BtlInput_TestAction(chr, 4, 1)) {
                    chr->work[0] |= 1;
                }
                break;
            case 0xD:
                if (BtlInput_TestAction(chr, 6, 1)) {
                    BtlAnim_Request(chr, 0xE, 0x999999p-26f);
                }
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    BtlAnim_Request(chr, 0xE, 0x999999p-26f);
                    BtlChar_GetPos(chr)->speed = 0x0p0f;
                }
                if (BtlInput_TestAction(chr, 4, 1) || (chr->work[0] & 1)) {
                    BtlAnim_Request(chr, 0x15, 0x999999p-26f);
                }
                break;
            case 0xE:
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    BtlChar_GetPos(chr)->speed = 0x0p0f;
                }
                BtlDecide_Main(chr, 0x300);
                break;
            case 0x15:
                if (BtlAnim_PassedRatio(chr, 0x800000p-24f)) {
                    if (BtlInput_TestAction(chr, 5, 1)) {
                        BtlAct_Request(chr, 0xF);
                        BtlChar_GetPos(chr)->unkAC = ({ __auto_type __r2l65 = (0xc00000p-23f); __auto_type __r2l66 = (BtlChar_GetPos(chr)->unkAC + 0xccccccp-27f); BtlUtil_MinF(__r2l66, __r2l65); });
                    }
                }
                break;
        }
        queued = BtlDecide_Main(chr, 0x20001C64);
        if (BtlAnim_GetId(chr) != 0xE) {
            if (BtlInput_TestAction(chr, 0x40, 1)) {
                BtlAct_Request(chr, 0x58);
            }
            queued |= BtlDecide_Attack(chr, 0xC000);
            if (BtlInput_TestAction(chr, 0x2C, 1)) {
                BtlAct_Request(chr, 0x3E);
            }
        }
        queued |= BtlDecide_Common(chr, 0xE);
        if (queued) {
            ({ __auto_type __r2l67 = (BtlAct_GetQueued(chr)); __auto_type __r2l68 = (chr); BtlAct_Request(__r2l68, __r2l67); });
        }
    }
}

extern f32 BtlMoveParam_GetHeight(BtlActDChr *chr, s32 kind);
extern s32 BtlAct_GetAction14or16(BtlActDChr *chr);
extern s32 BtlAct_GetAction11or15(BtlActDChr *chr);


s32 BtlAct_JumpStartHandler(BtlActDChr *chr, s32 phase) {
    f32 height;
    f32 speed;
    BtlActDPose * __ptr32 __uptr pose;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x1F, 0xccccccp-27f);
        BtlChar_ClearFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x31);
        chr->unkFF0 = 0;
        if (BtlAct_GetCurrent(chr) == 0x12) {
            chr->work[0] |= 1;
        }
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 1)) {
            BtlAct_Request(chr, (chr->work[0] & 1) ? 0x13 : 0x11);
        }
        if (BtlAnim_PassedRatio(chr, 0x999999p-25f)) {
            height = BtlMoveParam_GetHeight(chr, chr->work[0] & 1);
            pose = BtlChar_GetPos(chr);
            pose->fallSpeed = BtlMove_CalcJumpSpeed(height);
        }
        speed = BtlMoveParam_GetSpeed(chr, (chr->work[0] & 1) ? 4 : 0xD);
        ({ __auto_type __r2l69 = (0xed0979p-24f); __auto_type __r2l70 = (speed * BtlInput_GetStickLength(chr)); __auto_type __r2l71 = (chr); BtlMove_Step(__r2l71, 0, 5, 3, __r2l70, __r2l69); });
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xC9);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFxBit(chr, 0x3A);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 9, 1)) {
            ({ __auto_type __r2l72 = (BtlAct_GetAction14or16(chr)); __auto_type __r2l73 = (chr); BtlAct_Request(__r2l73, __r2l72); });
        }
        if (BtlParam_CanFly(chr)) {
            if (BtlInput_TestAction(chr, 0xC, 1)) {
                ({ __auto_type __r2l74 = (BtlAct_GetAction11or15(chr)); __auto_type __r2l75 = (chr); BtlAct_Request(__r2l75, __r2l74); });
            }
        }
        if (BtlInput_TestAction(chr, 7, 1)) {
            BtlAct_Request(chr, 0xF);
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        BtlDecide_Main(chr, 0x1C00);
        ({ __auto_type __r2l76 = (BtlAct_GetQueued(chr)); __auto_type __r2l77 = (chr); BtlAct_Request(__r2l77, __r2l76); });
        if (BtlInput_TestAction(chr, 0x2C, 1)) {
            BtlAct_Request(chr, 0x3F);
        }
        if (BtlDecide_Attack(chr, 0x70000)) {
            ({ __auto_type __r2l78 = (BtlAct_GetQueued(chr)); __auto_type __r2l79 = (chr); BtlAct_Request(__r2l79, __r2l78); });
        }
    }
}


s32 BtlAct_JumpAirHandler(BtlActDChr *chr, s32 phase) {
    f32 turn;
    f32 speed;
    f32 accel;

    if (phase == 0) {
        if (0x0p0f <= BtlChar_GetPos(chr)->fallSpeed) {
            BtlAnim_Play(chr, 0x21, 0x999999p-26f);
        } else {
            BtlAnim_Play(chr, 0x20, 0x999999p-26f);
        }
        BtlChar_ClearFlag(chr, 0xE);
    }
    if (phase == 1) {
        speed = 0x0p0f;
        accel = 0xed0979p-25f;
        turn = BtlMoveParam_GetTurnRate(chr, 1);
        switch (BtlAct_GetCurrent(chr)) {
            case 0x11:
                speed = BtlMoveParam_GetSpeed(chr, 0xD);
                break;
            case 0x13:
                speed = BtlMoveParam_GetSpeed(chr, 4);
                break;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x20:
                BtlAnim_AdvanceLoop(chr, 0);
                if (0x0p0f <= BtlChar_GetPos(chr)->fallSpeed) {
                    BtlAnim_Request(chr, 0x21, 0x999999p-26f);
                }
                break;
            case 0x21:
                BtlAnim_AdvanceLoop(chr, 0);
                if (BtlAct_GetFramesToGround(chr) < 0xc00000p-22f) {
                    if (!BtlChar_IsStage4Or27() || BtlChar_TestFlag(chr, 7) || BtlAct_GetGroundY(chr) < (-0xa00000p-20f)) {
                        BtlAnim_Request(chr, 0x22, 0xccccccp-27f);
                    }
                }
                break;
            case 0x22:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                speed = 0x0p0f;
                accel = 0xed0979p-24f;
                if (BtlAnim_PassedRatio(chr, 0xccccccp-27f)) {
                    BtlAct_PlayLandFx(chr, 0);
                }
                break;
        }
        speed *= BtlInput_GetStickLength(chr);
        BtlMove_TurnYaw(chr, 0, turn);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
        BtlMove_SetDirection(chr, 3);
        BtlMove_Advance(chr, speed, accel);
        BtlMove_ApplyGravity(chr);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFxBit(chr, 0x3A);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0x16)) {
            BtlChar_SetHeldFlag(chr, 0xE);
            BtlAct_Request(chr, 0xB);
        }
        if (BtlChar_IsStage4Or27()) {
            if (BtlChar_TestFlag(chr, 0x17)) {
                BtlChar_SetHeldFlag(chr, 0xE);
                BtlAct_Request(chr, 0xB);
            }
        }
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
            BtlAct_Request(chr, 0xB);
        }
        if (BtlInput_TestAction(chr, 0xA, 1)) {
            ({ __auto_type __r2l80 = (BtlAct_GetAction14or16(chr)); __auto_type __r2l81 = (chr); BtlAct_Request(__r2l81, __r2l80); });
        }
        if (BtlParam_CanFly(chr)) {
            if (BtlInput_TestAction(chr, 0xC, 1)) {
                ({ __auto_type __r2l82 = (BtlAct_GetAction11or15(chr)); __auto_type __r2l83 = (chr); BtlAct_Request(__r2l83, __r2l82); });
            }
        }
        ({ __auto_type __r2l84 = ((BtlAnim_GetId(chr) != 0x22) ? 0x1C00 : 0x1C02); __auto_type __r2l85 = (chr); BtlDecide_Main(__r2l85, __r2l84); });
        ({ __auto_type __r2l86 = (BtlAct_GetQueued(chr)); __auto_type __r2l87 = (chr); BtlAct_Request(__r2l87, __r2l86); });
        if (BtlInput_TestAction(chr, 7, 1)) {
            BtlAct_Request(chr, 0xF);
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        if (BtlAnim_GetId(chr) != 0x22) {
            if (BtlInput_TestAction(chr, 0x2C, 1)) {
                BtlAct_Request(chr, 0x3F);
            }
            if (BtlDecide_Attack(chr, 0x70000)) {
                ({ __auto_type __r2l88 = (BtlAct_GetQueued(chr)); __auto_type __r2l89 = (chr); BtlAct_Request(__r2l89, __r2l88); });
            }
        }
    }
}

extern f32 BtlMoveParam_GetAccel(BtlActDChr *chr, s32 kind);


s32 BtlAct_AscendHandler(BtlActDChr *chr, s32 phase) {
    s32 motion;
    f32 speed;
    f32 vspeed;
    f32 vaccel;

    if (phase == 0) {
        motion = 0x2B;
        if (chr->unkFF0 > 0) {
            motion = 0x2E;
            BtlCharSnd_PlayCommon(chr, 0x1F);
        }
        BtlAnim_Play(chr, motion, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x2E:
                BtlAnim_SetDuration(chr, 0xb33333p-25f);
                BtlAnim_AdvanceThen(chr, 0x2B, 0x999999p-26f, 0);
                BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-25f);
                BtlMove_ApplyGravity(chr);
                break;
            case 0x2B:
                if (BtlAnim_IsNew(chr)) {
                    BtlCharSnd_PlayCommon(chr, 0x18);
                }
                BtlAnim_AdvanceLoop(chr, 0);
                speed = ({ __auto_type __r2l90 = (BtlChar_TestFlag(chr, 0x11)); __auto_type __r2l91 = (chr); BtlMoveParam_GetSpeed(__r2l91, __r2l90); }) * BtlInput_GetStickLength(chr);
                vspeed = -BtlMoveParam_GetSpeed(chr, 0x10);
                vaccel = BtlMoveParam_GetAccel(chr, 0);
                BtlMove_Step(chr, 0, 5, 3, speed, 0xed0979p-25f);
                BtlMove_MoveVertical(chr, vspeed, vaccel);
                break;
        }
        BtlChar_SetFlag(chr, 0xC9);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        if (BtlInput_TestAction(chr, 0xB, 1)) {
            BtlAct_Request(chr, 0xB);
            BtlDecide_Main(chr, 0x41);
        }
        BtlDecide_Main(chr, 0x1800);
        BtlDecide_Attack(chr, 0x70000);
        ({ __auto_type __r2l92 = (BtlAct_GetQueued(chr)); __auto_type __r2l93 = (chr); BtlAct_Request(__r2l93, __r2l92); });
    }
}


s32 BtlAct_DescendHandler(BtlActDChr *chr, s32 phase) {
    s32 motion;
    f32 speed;
    f32 vspeed;
    f32 vaccel;

    if (phase == 0) {
        motion = 0x2C;
        if (chr->unkFF0 > 0) {
            motion = 0x1F;
            BtlCharSnd_PlayCommon(chr, 0x1F);
        }
        BtlAnim_Play(chr, motion, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        speed = ({ __auto_type __r2l94 = (BtlChar_TestFlag(chr, 0x11)); __auto_type __r2l95 = (chr); BtlMoveParam_GetSpeed(__r2l95, __r2l94); }) * BtlInput_GetStickLength(chr);
        vspeed = BtlMoveParam_GetSpeed(chr, 0x11);
        vaccel = BtlMoveParam_GetAccel(chr, 1);
        switch (BtlAnim_GetId(chr)) {
            case 0x1F:
                BtlAnim_SetDuration(chr, 0xb33333p-25f);
                BtlAnim_AdvanceThen(chr, 0x2C, 0x999999p-26f, 0);
                break;
            case 0x2C:
                if (BtlAnim_IsNew(chr)) {
                    BtlCharSnd_PlayCommon(chr, 0x1A);
                }
                BtlAnim_AdvanceLoop(chr, 0);
                if (BtlAct_GetFramesToGround(chr) < 0x800000p-23f) {
                    if (!BtlChar_IsStage4Or27() || BtlChar_TestFlag(chr, 7) || BtlAct_GetGroundY(chr) < (-0xa00000p-20f)) {
                        if (!(BtlChar_GetPos(chr)->unkD0 & 0x40)) {
                            BtlAnim_Request(chr, 0x2D, 0x0p0f);
                            BtlAct_PlayLandFx(chr, 1);
                        }
                    }
                }
                BtlMove_Step(chr, 0, 5, 3, speed, 0xed0979p-25f);
                BtlMove_MoveVertical(chr, vspeed, vaccel);
                BtlChar_SetFlag(chr, 0xC9);
                break;
            case 0x2D:
                BtlChar_ClearFlag(chr, 0xE);
                if (BtlAnim_Advance(chr, 0)) {
                    chr->work[1] = 1;
                }
                BtlMove_Step(chr, 0, 5, 3, 0x0p0f, 0xed0979p-24f);
                BtlMove_ApplyGravity(chr);
                break;
        }
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        if (BtlMember_GetActiveGauge(chr)->unk28 != 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x1F:
            case 0x2C:
                if (BtlInput_TestAction(chr, 0xD, 1)) {
                    BtlAct_Request(chr, 0xB);
                    BtlDecide_Main(chr, 0x21);
                    ({ __auto_type __r2l96 = (BtlAct_GetQueued(chr)); __auto_type __r2l97 = (chr); BtlAct_Request(__r2l97, __r2l96); });
                }
                break;
            case 0x2D:
                if (chr->work[1] != 0) {
                    if (BtlInput_TestAction(chr, 1, 1)) {
                        BtlAct_Request(chr, 0xD);
                    } else {
                        BtlAct_Request(chr, 0xB);
                    }
                }
                break;
        }
        BtlDecide_Main(chr, 0x1800);
        ({ __auto_type __r2l98 = (BtlAct_GetQueued(chr)); __auto_type __r2l99 = (chr); BtlAct_Request(__r2l99, __r2l98); });
    }
}

extern s32 BtlParam_GetDashSound(BtlActDChr *chr);
extern s32 BtlMoveParam_GetKiCost(BtlActDChr *chr, s32 kind);


s32 BtlAct_HopHandler(BtlActDChr *chr, s32 phase) {
    f32 fade;
    f32 speed;
    f32 vspeed;
    f32 vaccel;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x18C, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x1F);
        BtlChar_GetPos(chr)->fallSpeed = 0x0p0f;
    }
    if (phase == 1) {
        fade = 0x800000p-23f;
        speed = ({ __auto_type __r2l100 = (BtlChar_TestFlag(chr, 0x11)); __auto_type __r2l101 = (chr); BtlMoveParam_GetSpeed(__r2l101, __r2l100); });
        vspeed = BtlMoveParam_GetSpeed(chr, 0x10);
        vaccel = BtlMoveParam_GetAccel(chr, 0);
        fade -= BtlAnim_GetProgress(chr);
        speed *= BtlInput_GetStickLength(chr) * fade;
        vspeed *= fade;
        vaccel *= 0x800000p-24f;
        if (BtlAnim_Advance(chr, 0)) {
            BtlAct_Request(chr, 0xB);
        }
        BtlMove_Step(chr, 0, 5, 2, speed, 0xed0979p-25f);
        BtlMove_MoveVertical(chr, -vspeed, vaccel);
        BtlChar_SetFlag(chr, 0xC9);
        BtlMove_RequestOrbit(chr, 0xa00000p-19f, 0xc80000p-18f);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        BtlDecide_Main(chr, 0x1800);
        BtlDecide_Attack(chr, 0x70000);
        ({ __auto_type __r2l102 = (BtlAct_GetQueued(chr)); __auto_type __r2l103 = (chr); BtlAct_Request(__r2l103, __r2l102); });
    }
}


s32 BtlAct_FastAscendHandler(BtlActDChr *chr, s32 phase) {
    f32 vspeed;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x2E, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        if (chr->unkFF0 > 0) {
            chr->work[0] |= 1;
        }
    }
    if (phase == 1) {
        vspeed = -BtlMoveParam_GetSpeed(chr, 9);
        switch (BtlAnim_GetId(chr)) {
            case 0x2E:
                if (chr->work[0] & 1) {
                    BtlAnim_SetDuration(chr, 0x800000p-24f);
                }
                if (BtlAnim_AdvanceThen(chr, 0x2F, 0x999999p-26f, 0)) {
                    ({ __auto_type __r2l104 = (BtlParam_GetDashSound(chr)); __auto_type __r2l105 = (chr); BtlCharSnd_PlayCommon(__r2l105, __r2l104); });
                    BtlChar_Vibrate(chr, 0xccccccp-24f, 0x999999p-25f);
                }
                BtlMove_MoveVertical(chr, 0x0p0f, 0xed0979p-24f);
                break;
            case 0x2F:
                BtlAnim_AdvanceLoop(chr, 0);
                BtlMove_MoveVertical(chr, vspeed, 0x9c4000p-10f);
                BtlChar_SetFxBit(chr, 4);
                BtlChar_SetFlag(chr, 9);
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                break;
            case 0x30:
                if (BtlAnim_Advance(chr, 0)) {
                    chr->work[1] = 1;
                }
                BtlMove_MoveVertical(chr, 0x0p0f, 0xed0979p-24f);
                break;
        }
        BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x2E:
                break;
            case 0x2F: {
                s32 stop = 0;

                if (BtlInput_TestAction(chr, 0x10, 1)) {
                    stop = 1;
                }
                if (({ __auto_type __r2l106 = (BtlMoveParam_GetKiCost(chr, 2)); __auto_type __r2l107 = (chr); BtlMember_SpendKi(__r2l107, __r2l106, 0); })) {
                    stop = 1;
                }
                if (BtlChar_TestFlag(chr, 0x15)) {
                    stop = 1;
                }
                if (stop) {
                    BtlAnim_Request(chr, 0x30, 0x999999p-26f);
                }
                break;
            }
            case 0x30:
                if (chr->work[1] != 0) {
                    BtlAct_Request(chr, 0xB);
                    BtlDecide_Main(chr, 1);
                    ({ __auto_type __r2l108 = (BtlAct_GetQueued(chr)); __auto_type __r2l109 = (chr); BtlAct_Request(__r2l109, __r2l108); });
                }
                break;
        }
        BtlDecide_Main(chr, 0x1400);
        ({ __auto_type __r2l110 = (BtlAct_GetQueued(chr)); __auto_type __r2l111 = (chr); BtlAct_Request(__r2l111, __r2l110); });
    }
}


s32 BtlAct_FastDescendHandler(BtlActDChr *chr, s32 phase) {
    f32 vspeed;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x31, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        if (chr->unkFF0 > 0) {
            chr->work[0] |= 1;
        }
    }
    if (phase == 1) {
        vspeed = BtlMoveParam_GetSpeed(chr, 9);
        switch (BtlAnim_GetId(chr)) {
            case 0x31:
                if (chr->work[0] & 1) {
                    BtlAnim_SetDuration(chr, 0x800000p-24f);
                }
                if (BtlAnim_AdvanceThen(chr, 0x32, 0x999999p-26f, 0)) {
                    ({ __auto_type __r2l112 = (BtlParam_GetDashSound(chr)); __auto_type __r2l113 = (chr); BtlCharSnd_PlayCommon(__r2l113, __r2l112); });
                    BtlChar_Vibrate(chr, 0xccccccp-24f, 0x999999p-25f);
                }
                BtlMove_MoveVertical(chr, 0x0p0f, 0xed0979p-24f);
                break;
            case 0x32:
                BtlAnim_AdvanceLoop(chr, 0);
                BtlMove_MoveVertical(chr, vspeed, 0x9c4000p-10f);
                BtlChar_SetFxBit(chr, 4);
                BtlChar_SetFlag(chr, 9);
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                break;
            case 0x33:
                if (BtlAnim_Advance(chr, 0)) {
                    chr->work[1] = 1;
                }
                BtlMove_MoveVertical(chr, 0x0p0f, 0xed0979p-24f);
                break;
        }
        BtlMove_Step(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x31:
                break;
            case 0x32: {
                s32 stop = 0;

                if (BtlInput_TestAction(chr, 0x12, 1)) {
                    stop = 1;
                }
                if (!(BtlChar_GetPos(chr)->unkD0 & 0x40000000) || (BtlChar_GetPos(chr)->unkD0 & 0x01000000)) {
                    if (BtlAct_GetFramesToGround(chr) < 0x8fffffp-20f) {
                        stop = 1;
                    }
                }
                if (BtlChar_TestFlag(chr, 0x16)) {
                    stop = 1;
                }
                if (({ __auto_type __r2l114 = (BtlMoveParam_GetKiCost(chr, 2)); __auto_type __r2l115 = (chr); BtlMember_SpendKi(__r2l115, __r2l114, 0); })) {
                    stop = 1;
                }
                if (stop) {
                    BtlAnim_Request(chr, 0x33, 0x999999p-26f);
                }
                break;
            }
            case 0x33:
                if (chr->work[1] != 0) {
                    BtlAct_Request(chr, 0xB);
                    BtlDecide_Main(chr, 1);
                    ({ __auto_type __r2l116 = (BtlAct_GetQueued(chr)); __auto_type __r2l117 = (chr); BtlAct_Request(__r2l117, __r2l116); });
                }
                break;
        }
        BtlDecide_Main(chr, 0xC00);
        ({ __auto_type __r2l118 = (BtlAct_GetQueued(chr)); __auto_type __r2l119 = (chr); BtlAct_Request(__r2l119, __r2l118); });
    }
}

extern f32 BtlMoveParam_GetTurnAccel(BtlActDChr *chr, s32 axis);
extern f32 BtlMoveParam_GetTurnMax(BtlActDChr *chr, s32 axis);


s32 BtlAct_HomingDashHandler(BtlActDChr *chr, s32 phase) {
    s32 * __ptr32 __uptr slowFrames = &chr->work[2];
    s32 prev;
    s32 motion;
    s32 voice;
    s32 moving;
    s32 faceOpp;
    s32 first;
    s32 yawMode;
    f32 lean;
    f32 speed;
    f32 yawAccel;
    f32 pitchAccel;
    f32 yawMax;
    f32 pitchMax;
    f32 modelTurn;
    f32 near;
    BtlActDPose * __ptr32 __uptr pose;

    if (phase == 0) {
        voice = -1;
        prev = BtlAct_GetPrev(chr);
        if (BtlAct_IsAttackId(prev)) {
            motion = 0x19;
            chr->unkD68++;
        } else {
            switch (prev) {
                case 0x47 ... 0x52:
                    voice = 0x1C;
                case 0x53 ... 0x57:
                case 0x5A ... 0x5D:
                case 0x6B ... 0x6F:
                    chr->unkD68++;
                case 0x1A:
                case 0x28:
                    motion = 0x19;
                    break;
                case 0x2A:
                case 0xD7:
                    motion = 0x19;
                    break;
                case 0x17:
                case 0x18:
                    motion = 0x2D;
                    break;
                default:
                    motion = 0x18;
                    voice = 0x24;
                    break;
            }
        }
        BtlAnim_Play(chr, motion, 0x999999p-26f);
        if (voice >= 0) {
            BtlChar_PlayVoice(chr, voice);
        }
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        lean = 0x0p0f;
        moving = 1;
        faceOpp = 1;
        first = 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x18:
            case 0x2D:
                BtlAnim_AdvanceThen(chr, 0x19, 0xccccccp-26f, 0);
                lean = BtlAnim_GetProgress(chr);
                moving = 0;
                if (0x800000p-24f < BtlAnim_GetProgress(chr)) {
                    BtlChar_SetFlag(chr, 0x47);
                }
                break;
            case 0x19:
                BtlAnim_AdvanceLoop(chr, 0);
                if (BtlAnim_IsNew(chr)) {
                    first = 1;
                    ({ __auto_type __r2l120 = (BtlParam_GetDashSound(chr)); __auto_type __r2l121 = (chr); BtlCharSnd_PlayCommon(__r2l121, __r2l120); });
                    BtlChar_SetFlag(chr, 0xD1);
                    BtlChar_Vibrate(chr, 0xccccccp-24f, 0x999999p-25f);
                    if (BtlAct_GetHeight(chr) < 0xa00000p-19f) {
                        BtlChar_SetFxBit(chr, 0x35);
                    }
                }
                BtlChar_SetFlag(chr, 0x47);
                lean = 0x800000p-23f;
                moving = 1;
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                break;
            case 0x15:
            case 0x1A:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                    BtlChar_GetPos(chr)->speed = 0x0p0f;
                }
                moving = 0;
                faceOpp = 0;
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if (moving) {
            speed = BtlMoveParam_GetSpeed(chr, 6);
            yawAccel = BtlMoveParam_GetTurnAccel(chr, 0);
            pitchAccel = BtlMoveParam_GetTurnAccel(chr, 1);
            yawMax = BtlMoveParam_GetTurnMax(chr, 0);
            pitchMax = BtlMoveParam_GetTurnMax(chr, 1);
            modelTurn = 0xa0d97ap-24f;
            if (first) {
                pitchAccel = 0xc90fdap-22f;
                yawAccel = pitchAccel;
                modelTurn = pitchAccel;
            }
            near = ({ __auto_type __r2l122 = (0x800000p-23f); __auto_type __r2l123 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l123, __r2l122); });
            BtlMove_SteerAtOpponent(chr, speed, yawAccel, pitchAccel, yawMax * near, pitchMax * near, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, modelTurn, 0x800000p-24f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
            BtlMove_ApplyGravity(chr);
            BtlChar_SetFlag(chr, 9);
            BtlChar_SetFlag(chr, 0x50);
            BtlChar_SetFlag(chr, 0x51);
            BtlChar_SetFxBit(chr, 4);
            BtlChar_SetFxBit(chr, 9);
        } else {
            yawMode = faceOpp ? 2 : 6;
            if (BtlMove_IsBlockedByOpponent(chr)) {
                BtlChar_GetPos(chr)->speed = 0x0p0f;
            }
            BtlMove_Step(chr, yawMode, 6, 7, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0x89);
        ({ __auto_type __r2l124 = (BtlChar_GetPos(chr)->pitch * lean); __auto_type __r2l125 = (chr); BtlMove_SetLeanX(__r2l125, __r2l124); });
        BtlMove_RequestOrbit(chr, 0xc80000p-18f, 0xc80000p-17f);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x18:
            case 0x2D:
                break;
            case 0x19: {
                s32 stop = 0;

                if (BtlMove_IsBlockedByOpponent(chr)) {
                    if (BtlOpp_GetSeenAction(chr) != 0xD5) {
                        stop = 1;
                    }
                }
                if (Vec3_Length(&BtlChar_GetPos(chr)->unk40) < 0xed0979p-24f) {
                    if (++(*slowFrames) >= 16) {
                        stop = 1;
                    }
                } else {
                    *slowFrames = 0;
                }
                if (!BtlChar_TestFlag(chr, 5)) {
                    stop = 1;
                }
                if (({ __auto_type __r2l126 = (BtlMoveParam_GetKiCost(chr, 0)); __auto_type __r2l127 = (chr); BtlMember_SpendKi(__r2l127, __r2l126, 0); })) {
                    stop = 1;
                }
                if (BtlInput_TestAction(chr, 0x16, 1)) {
                    BtlAnim_Request(chr, 0x15, 0x0p0f);
                }
                if (BtlInput_TestAction(chr, 0x15, 1)) {
                    BtlAnim_Request(chr, 0x15, 0x0p0f);
                    chr->work[0] |= 1;
                }
                if (BtlDecide_Main(chr, 0x08000000)) {
                    ({ __auto_type __r2l128 = (BtlAct_GetQueued(chr)); __auto_type __r2l129 = (chr); BtlAct_Request(__r2l129, __r2l128); });
                }
                if (stop) {
                    BtlAnim_Request(chr, 0x1A, 0x0p0f);
                    pose = BtlChar_GetPos(chr);
                    pose->speed *= 0x800000p-24f;
                }
                break;
            }
            case 0x1A:
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    BtlChar_GetPos(chr)->speed = 0x0p0f;
                }
                break;
            case 0x15:
                if (BtlInput_TestAction(chr, 0x18, 1)) {
                    chr->work[0] |= 1;
                }
                if (0x800000p-24f < BtlAnim_GetProgress(chr)) {
                    if (chr->work[0] & 1) {
                        BtlAct_Request(chr, 0x1A);
                    }
                }
                if (BtlDecide_Main(chr, 0x08000000)) {
                    ({ __auto_type __r2l130 = (BtlAct_GetQueued(chr)); __auto_type __r2l131 = (chr); BtlAct_Request(__r2l131, __r2l130); });
                }
                break;
        }
        BtlDecide_Main(chr, 0x1800);
        switch (BtlAnim_GetId(chr)) {
            case 0x19:
                BtlDecide_Attack(chr, 0x2000);
                break;
            case 0x1A:
                BtlDecide_Attack(chr, 3);
                break;
        }
        ({ __auto_type __r2l132 = (BtlAct_GetQueued(chr)); __auto_type __r2l133 = (chr); BtlAct_Request(__r2l133, __r2l132); });
    }
}
