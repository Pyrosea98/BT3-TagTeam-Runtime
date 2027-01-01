# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c" 2

extern int Port_EggTransformPay(void*,int);

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c" 2

# 1 "port/include/mod_grab_interrupt.h" 1




int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);
# 7 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c" 2

# 1 "include/battle/btl_act_h.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_h.h" 2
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
# 6 "include/battle/btl_act_h.h" 2
# 20 "include/battle/btl_act_h.h"
typedef struct BtlActHPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x60 - 0x20];
               Vec4 rootRot;
               u8 unk70[0x90 - 0x70];
               f32 pitch;
               f32 facing;
               f32 unk98;
               f32 unk9C;
} BtlActHPose;


typedef struct BtlActHReact {
                       s32 reaction;
                       s32 unk4;
                       s32 unk8;
                       s32 back;
                       s32 unk10;
                       s32 silent;
                       u8 unk18[0x28 - 0x18];
                       f32 launchA;
                       f32 launchB;
} BtlActHReact;


typedef struct BtlActHForm {
                        s32 index;
                        s32 chara;
                        s32 costume;
                        s32 cost;
                        s32 kind;
                        s32 variant;
                        s32 animChara;
                        s32 unk1C;
                        s32 voiceChara;
                        s32 objId;
                        s32 objCostume;
                        s32 partner;
                        s32 objVariant;
} BtlActHForm;


typedef struct BtlActHChr {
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
                 u8 unk968[0x970 - 0x968];
                 s32 holdAction;
                 u8 unk974[0xCDC - 0x974];
                 s32 switchChara;
                 s32 switchCostume;
                 s32 switchVariant;
                 s32 switchAnimChara;
                 s32 switchUnk18;
                 s32 switchVoiceChara;
                 u8 unkCF4[0xDC0 - 0xCF4];
                 s32 drainFrom;
                 s32 drainTo;
                 u8 unkDC8[0xE60 - 0xDC8];
                 s32 unkE60;
                 u8 unkE64[0xFB0 - 0xE64];
                 BtlActHReact react;
                 u8 unkFE0[0x12CC - 0xFE0];
                 BtlActHForm form;
                 u8 unk1300[0x1600 - 0x1300];
} BtlActHChr;


typedef struct BtlActHTrack {
               u16 flags;
               u16 count;
               u32 key[6];
} BtlActHTrack;

typedef struct BtlActHAnim {
               u8 unk0[6];
               u16 rootTrack;
} BtlActHAnim;


typedef struct BtlActHObj {
                u8 unk0[0xB40];
                BtlActHAnim * __ptr32 __uptr anim;
} BtlActHObj;


typedef struct BtlActHMember {
               s32 chara;
               s32 costume;
} BtlActHMember;




extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern f32 Mathf_Tan(f32 angle);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);

extern Vec4 D_002EC2A0;

extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);

extern BtlActHChr *BtlChar_Get(s32 player);
extern BtlActHPose *BtlChar_GetPos(BtlActHChr *chr);
extern BtlActHObj *BtlChar_GetObj(BtlActHChr *chr);
extern s32 BtlChar_TestFlag(BtlActHChr *chr, s32 n);
extern s32 BtlChar_TestPrevFlag(BtlActHChr *chr, s32 n);
extern void BtlChar_SetFlag(BtlActHChr *chr, s32 n);
extern void BtlChar_SetHeldFlag(BtlActHChr *chr, s32 n);
extern void BtlChar_SetFxBit(BtlActHChr *chr, s32 n);
extern void BtlChar_PlayVoice(BtlActHChr *chr, s32 kind);
extern void BtlChar_Vibrate(BtlActHChr *chr, f32 power, f32 seconds);
extern void BtlChar_SetVibration(BtlActHChr *chr, f32 power, f32 seconds);
extern void BtlChar_AddStageTimer(f32 seconds);
extern s32 BtlChar_IsDead(BtlActHChr *chr);
extern s32 BtlChar_IsStage4Or27(void);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_SavePlacement(BtlActHChr *chr);
extern void BtlChar_SetSavedPlacement(BtlActHChr *chr, Vec4 *pos, Vec4 *rot, Vec4 *unk1310, s32 flagF, s32 flagE);
extern void BtlChar_ResetLook(BtlActHChr *chr);
extern void BtlCharSnd_PlayCommon(BtlActHChr *chr, s32 id);
extern void BtlCharSnd_PlayStream(BtlActHChr *chr, s32 id);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern void BtlEvent_Raise(s32 side, s32 ev);

extern void ChrCam_RequestCut(BtlActHChr *chr, s32 arg1, s32 arg2);
extern void ChrCam_EndCut(BtlActHChr *chr);
extern s32 ChrCam_IsCutActive(BtlActHChr *chr);
extern void ChrCam_AddShake(BtlActHChr *chr, f32 strength, f32 time);
extern void ChrCam_SetCut(BtlActHChr *chr, Vec4 *vecA, Vec4 *vecADelta, Vec4 *vecB, Vec4 *vecBDelta, Vec4 *vecC,
                          Vec4 *vecCDelta, s32 unk88, f32 valA, f32 valADelta, f32 valB, f32 valBDelta, f32 valC,
                          f32 valCDelta, s32 unk8C, s32 unk90, s32 unk94, s32 time, s32 flags);

extern void BtlAnim_Play(BtlActHChr *chr, s32 anim, f32 blend);
extern void BtlAnim_PlaySub(BtlActHChr *chr, s32 anim);
extern void BtlAnim_Request(BtlActHChr *chr, s32 anim, f32 blend);
extern void BtlAnim_RequestSubToMain(BtlActHChr *chr);
extern void BtlAnim_SetBlend(BtlActHChr *chr, f32 blend);
extern void BtlAnim_SetObjRate(BtlActHChr *chr, f32 rate);
extern s32 BtlAnim_GetId(BtlActHChr *chr);
extern f32 BtlAnim_GetFrame(BtlActHChr *chr);
extern f32 BtlAnim_GetProgress(BtlActHChr *chr);
extern s32 BtlAnim_Advance(BtlActHChr *chr, s32 flags);
extern s32 BtlAnim_AdvanceThen(BtlActHChr *chr, s32 next, f32 blend, s32 flags);
extern void BtlAnim_AdvanceLoop(BtlActHChr *chr, s32 flags);
extern s32 BtlAnim_PassedRatio(BtlActHChr *chr, f32 ratio);
extern s32 BtlAnim_PassedFrame(BtlActHChr *chr, f32 frame);
extern s32 BtlAnim_InFrameRange(BtlActHChr *chr, f32 lo, f32 hi);
extern s32 BtlAnim_IsNew(BtlActHChr *chr);
extern s32 BtlAnim_WasNew(BtlActHChr *chr);

extern void BtlMove_Step(BtlActHChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_TurnYaw(BtlActHChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_SetHeading(BtlActHChr *chr, f32 yaw, f32 pitch);
extern void BtlMove_Fall(BtlActHChr *chr);
extern void BtlMove_MoveVertical(BtlActHChr *chr, f32 speed, f32 accel);
extern void BtlMove_BrakeVertical(BtlActHChr *chr);
extern void BtlMove_ApplyGravity(BtlActHChr *chr);
extern void BtlMove_SetLeanX(BtlActHChr *chr, f32 v);
extern void BtlMove_BeginRiseToOpponent(BtlActHChr *chr);

extern void BtlAct_Request(BtlActHChr *chr, s32 id);
extern s32 BtlAct_GetCurrent(BtlActHChr *chr);
extern s32 BtlAct_GetPrev(BtlActHChr *chr);
extern s32 BtlAct_GetQueued(BtlActHChr *chr);
extern f32 BtlAct_GetHeight(BtlActHChr *chr);
extern s32 BtlAct_IsAirMotion(BtlActHChr *chr, s32 useSaved);
extern void BtlAct_PushAngle(BtlActHChr *chr, f32 angle, f32 speed, f32 arg);

extern BtlActHMember *BtlMember_GetActive(BtlActHChr *chr);
extern s32 BtlMember_Damage(BtlActHChr *chr, s32 amount, s32 flags);
extern void BtlMember_SubBlast(BtlActHChr *chr, s32 amount);
extern s32 BtlMember_HasAbilityOf(BtlActHChr *chr, s32 member, s32 n);

extern s32 BtlOpp_GetPlayer(BtlActHChr *chr);
extern s32 BtlOpp_GetSeenAction(BtlActHChr *chr);
extern s32 BtlOpp_GetParamWord0(BtlActHChr *chr);
extern f32 BtlOpp_GetHeight(BtlActHChr *chr);
extern void BtlOpp_GetTargetPos(BtlActHChr *chr, Vec4 *out);
extern void BtlOpp_GetPoseVec30(BtlActHChr *chr, Vec4 *out);

extern void BtlPartner_PlayAnim(BtlActHChr *chr, s32 anim);
extern s32 BtlPartner_StepAnim(BtlActHChr *chr);
extern void BtlPartner_Release(BtlActHChr *chr);
extern void BtlPartner_SetFlag80(BtlActHChr *chr, s32 on);

extern void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara);
extern void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot);
extern s32 BtlChange_IsLoadedFor(s32 player);
extern void BtlChange_SetReady(s32 player);
extern void BtlChange_SetDone(s32 player);


extern void BtlActThrow_SetupDamage(BtlActHChr *chr, s32 arg1);
extern void BtlActThrow_TurnByRootYaw(BtlActHChr *chr);
extern void BtlAct_QueueReaction(BtlActHChr *chr, s32 arg1);
extern s32 BtlAct_CheckStoryForced(BtlActHChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern u32 BtlAtk_GetFlags(BtlActHChr *chr);
extern f32 BtlAtk_GetLaunchAngleA(BtlActHChr *chr);
extern u32 BtlParam_GetFlags(BtlActHChr *chr);
extern s32 BtlParam_GetDashSound(BtlActHChr *chr);
extern f32 BtlMoveParam_GetSpeed(BtlActHChr *chr, s32 action);
extern f32 BtlStage_GetInnerRadius(void);
extern f32 BtlStage_GetTop(void);
extern f32 BtlStage_GetBottom(void);
extern s32 BtlStage_GetWaterLevel(f32 *out);
extern void BtlStage_GetStartPlace(s32 player, Vec4 *pos, Vec4 *rot, s32 arg3);
extern void BtlStage_GetPlace(Vec4 *pos, Vec4 *rot);

void BtlActThrow_SetReleaseHeading(BtlActHChr *chr);
s32 BtlAct_GrabDash(BtlActHChr *chr, s32 phase);
s32 BtlAct_Throw(BtlActHChr *chr, s32 phase);
s32 BtlAct_Thrown(BtlActHChr *chr, s32 phase);
void BtlAct_SlamThrow(BtlActHChr *chr, s32 phase);
s32 BtlAct_SlamThrown(BtlActHChr *chr, s32 phase);
s32 BtlAct_DragDown(BtlActHChr *chr, s32 phase);
s32 BtlAct_DraggedDown(BtlActHChr *chr, s32 phase);
void BtlActChange_SetFlags(BtlActHChr *chr);
void BtlActChange_PushBack(BtlActHChr *chr);
void BtlActSwitch_SaveEntryPlacement(BtlActHChr *chr);
s32 BtlActSwitch_SetLeaveCut(BtlActHChr *chr);
void BtlActSwitch_SetEnterCut(BtlActHChr *chr);
void BtlActChange_Finish(BtlActHChr *chr);
s32 BtlAct_TransformA(BtlActHChr *chr, s32 phase);
s32 BtlAct_TransformB(BtlActHChr *chr, s32 phase);
s32 BtlAct_TransformC(BtlActHChr *chr, s32 phase);
s32 BtlAct_TransformD(BtlActHChr *chr, s32 phase);
s32 BtlAct_TransformE(BtlActHChr *chr, s32 phase);
s32 BtlAct_Fusion(BtlActHChr *chr, s32 phase);
s32 BtlAct_SwitchLeave(BtlActHChr *chr, s32 phase);
# 9 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c" 2
# 23 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
s32 BtlAct_Throw(BtlActHChr *chr, s32 phase) {
    s32 alt;
    f32 radius;
    f32 dist;

    if (phase == 0) {
        alt = BtlAct_GetCurrent(chr) == 0xB9;
        BtlAnim_Play(chr, alt ? 0x188 : 0x96, chr->react.unk10 != 0 ? 0x0p0f : 0x999999p-25f);
        BtlChar_PlayVoice(chr, 7);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlActThrow_SetupDamage(chr, 0);
        if (!alt && !(BtlAtk_GetFlags(chr) & 0x8000)) {
            ({ __auto_type __r2l1 = (BtlChar_FrameMod(2) ? 7 : 8); __auto_type __r2l2 = (chr); ChrCam_RequestCut(__r2l2, 0, __r2l1); });
        }
        if (__builtin_fabsf(BtlAtk_GetLaunchAngleA(chr)) < 0xc90fdap-23f) {
            radius = BtlStage_GetInnerRadius();
            dist = BtlUtil_LengthXZ(&BtlChar_GetPos(chr)->pos);
            if (radius - 0xc80000p-16f < dist) {
                BtlMove_TurnYaw(chr, alt ? 8 : 7, 0xc90fdap-22f);
            }
        }
        if (BtlMember_GetActive(chr)->chara == 0x6E && !(BtlOpp_GetParamWord0(chr) & 0x80)) {
            chr->unkE60 = BtlUtil_Clamp(chr->unkE60 + 1, 0, 10);
        }
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
        case 0x96:
            BtlAnim_AdvanceThen(chr, 0x98, 0x0p0f, 1);
            BtlChar_SetFlag(chr, 0x8B);
            break;
        case 0x188:
            BtlAnim_AdvanceThen(chr, 0x18A, 0x0p0f, 1);
            BtlChar_SetFlag(chr, 0x8B);
            break;
        case 0x98:
        case 0x18A:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAct_Request(chr, 0xB);
            }
            break;
        }
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        if (BtlAtk_GetFlags(chr) & 0x400) {
            BtlChar_SetFlag(chr, 0x13B);
        }
        if (chr->drainFrom >= 0 && chr->drainTo >= 0) {
            if (BtlAnim_InFrameRange(chr, chr->drainFrom, chr->drainTo)) {
                BtlCharSnd_PlayCommon(chr, 0x51);
                BtlChar_SetFxBit(chr, 0x38);
            }
            if (BtlAnim_PassedFrame(chr, chr->drainTo)) {
                BtlCharSnd_PlayCommon(chr, 0x52);
            }
            if (BtlAtk_GetFlags(chr) & 0x20000000) {
                BtlChar_SetFlag(chr, 0x13C);
            }
        }
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x8C);
        BtlChar_SetFlag(chr, 0x33);
        return;
    }
}






s32 BtlAct_Thrown(BtlActHChr *chr, s32 phase) {
    if (phase == 0) {
        ({ __auto_type __r2l3 = (chr->react.unk10 != 0 ? 0x0p0f : 0x999999p-25f); __auto_type __r2l4 = (BtlAct_GetCurrent(chr) == 0xBA ? 0x189 : 0x97); __auto_type __r2l5 = (chr); BtlAnim_Play(__r2l5, __r2l4, __r2l3); });
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlActThrow_TurnByRootYaw(chr);
    }
    if (phase == 1) {
        if (BtlAnim_Advance(chr, 1)) {
            if (chr->react.silent == 0) {
                BtlChar_PlayVoice(chr, 2);
            }
            if (chr->react.back != 0) {
                BtlChar_SetFlag(chr, 0x35);
            }
            BtlAct_QueueReaction(chr, chr->react.unk4);
            ({ __auto_type __r2l6 = (BtlAct_GetQueued(chr)); __auto_type __r2l7 = (chr); BtlAct_Request(__r2l7, __r2l6); });
        }
        BtlMove_Step(chr, 9, 6, 3, 0x9425ecp-20f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x97);
        BtlChar_SetFlag(chr, 0x95);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0xA);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        if (chr->react.silent == 0) {
            BtlChar_SetFlag(chr, 0x96);
        }
        BtlChar_SetFlag(chr, 0x1B);
        BtlChar_SetFxBit(chr, 0x3B);
        if (!BtlChar_TestFlag(chr, 0x23) && BtlChar_TestPrevFlag(chr, 0x23)) {
            BtlActThrow_SetReleaseHeading(chr);
            chr->work[0] |= 1;
        }
        if (chr->work[0] & 1) {
            ({ __auto_type __r2l8 = (-BtlChar_GetPos(chr)->pitch); __auto_type __r2l9 = (chr); BtlMove_SetLeanX(__r2l9, __r2l8); });
        }
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x33);

        if (Port_GrabInterrupted(chr->player))
            return;

        if (!(chr->work[0] & 1)) {
            BtlActThrow_SetReleaseHeading(chr);
            return;
        }
    }
}
# 162 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
void BtlAct_SlamThrow(BtlActHChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 rise;
    s32 end;
    f32 top;
    f32 room;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x96, chr->react.unk10 != 0 ? 0x0p0f : 0x999999p-25f);
        BtlActThrow_SetupDamage(chr, 1);
        BtlChar_PlayVoice(chr, 7);
        BtlChar_SetHeldFlag(chr, 0xE);
        ChrCam_RequestCut(chr, 0, 7);
    }
    if (phase == 1) {
        rise = 0;
        switch (BtlAnim_GetId(chr)) {
        case 0x96:
            BtlAnim_AdvanceThen(chr, 0x99, 0x0p0f, 1);
            if (BtlAnim_GetProgress(chr) > 0xe66666p-24f) {
                rise = 1;
            }
            BtlChar_SetFlag(chr, 0x8B);
            break;
        case 0x99:
            BtlAnim_AdvanceLoop(chr, 0);
            if (BtlAnim_IsNew(chr)) {
                ({ __auto_type __r2l10 = (BtlParam_GetDashSound(chr)); __auto_type __r2l11 = (chr); BtlCharSnd_PlayCommon(__r2l11, __r2l10); });
                BtlChar_PlayVoice(chr, 7);
                ChrCam_RequestCut(chr, 0, 8);
                BtlChar_Vibrate(chr, 0xccccccp-24f, 0x999999p-25f);
            } else {
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
            }
            BtlChar_SetFlag(chr, 0x8B);
            BtlChar_SetFxBit(chr, 4);
            rise = 1;
            break;
        case 0x98:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAct_Request(chr, 0xB);
            }
            break;
        }
        BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        if (rise) {
            BtlMove_MoveVertical(chr, 0xde38e2p-20f, 0xed0979p-24f);
        } else {
            BtlMove_BrakeVertical(chr);
        }
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
        case 0x96:
        case 0x98:
            break;
        case 0x99:
            end = BtlChar_TestFlag(chr, 0xF) != 0;
            if (BtlChar_TestFlag(chr, 0x16)) {
                end = 1;
            }
            if (BtlOpp_GetSeenAction(chr) != 0xBC) {
                end = 1;
            }
            if (BtlChar_IsStage4Or27() && BtlChar_TestFlag(chr, 0x17)) {
                end = 1;
            }
            if (++*timer > 10) {
                if (*timer > 90) {
                    end = 1;
                }
                if (BtlParam_GetFlags(chr) & 0x400) {
                    if (BtlStage_GetWaterLevel(&top)) {
                        room = top - BtlChar_GetPos(chr)->pos.y;
                        if (room < BtlCharApi_GetHeight(chr->objId) * 0xc00000p-22f) {
                            end = 1;
                        }
                    }
                }
            }
            if (end) {
                BtlAnim_Request(chr, 0x98, 0x0p0f);
                BtlChar_GetPos(chr)->unk9C = 0x0p0f;
            }
            break;
        }
    }
}







s32 BtlAct_SlamThrown(BtlActHChr *chr, s32 phase) {
    BtlActHAnim * __ptr32 __uptr anim;
    BtlActHTrack * __ptr32 __uptr track;
    Quat q;
    Vec4 euler;
    s32 rise;
    f32 yaw;
    s32 count;
    u64 packed;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x97, chr->react.unk10 != 0 ? 0x0p0f : 0x999999p-25f);
        BtlChar_SetHeldFlag(chr, 0xE);
        anim = BtlChar_GetObj(chr)->anim;
        if (anim != 0 && anim->rootTrack != 0) {
            yaw = 0x0p0f;
            track = (BtlActHTrack * __ptr32 __uptr )((u32 * __ptr32 __uptr )anim + anim->rootTrack);
            count = track->count;
            if (count > 0) {
                if ((u16)(track->flags & 1)) {
                    u32 * __ptr32 __uptr key = track->key;

                    packed = (u64)key[0] + ((u64)key[1] << 32);
                } else {
                    u32 * __ptr32 __uptr key = track->key;

                    packed = (u64)key[4] + ((u64)key[5] << 32);
                }
                Quat_Unpack(&q, packed);
                Quat_ToEuler(&euler, &q);
                yaw = euler.y;
            }
            ({ __auto_type __r2l12 = (0x0p0f); __auto_type __r2l13 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->facing - yaw)); __auto_type __r2l14 = (chr); BtlMove_SetHeading(__r2l14, __r2l13, __r2l12); });
        }
    }
    if (phase == 1) {
        rise = 0;
        switch (BtlAnim_GetId(chr)) {
        case 0x97:
            BtlAnim_AdvanceThen(chr, 0x9A, 0x0p0f, 1);
            BtlChar_SetFlag(chr, 0x97);
            break;
        case 0x9A:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlChar_SetFlag(chr, 0x97);
            BtlChar_SetFlag(chr, 0xA);
            rise = 1;
            break;
        case 0x9B:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        BtlMove_Step(chr, 9, 6, 3, 0x0p0f, 0xed0979p-24f);
        if (rise) {
            BtlMove_MoveVertical(chr, 0xde38e2p-20f, 0x9c4000p-10f);
        } else {
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0x95);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x96);
        BtlChar_SetFlag(chr, 0x1B);
        BtlChar_SetFxBit(chr, 0x3B);
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x9A) {
            if (BtlChar_TestFlag(chr, 0x16)) {
                BtlAct_Request(chr, 0xE6);
            }
            if (BtlChar_IsStage4Or27() && BtlChar_TestFlag(chr, 0x17)) {
                BtlAct_Request(chr, 0xE6);
            }
            if (BtlOpp_GetSeenAction(chr) != 0xBB) {
                BtlAct_Request(chr, 0xE6);
            }
            if (!BtlChar_TestFlag(chr, 0x23) && BtlChar_TestFlag(chr, 0xF)) {
                BtlAnim_Request(chr, 0x9B, 0x0p0f);
                ({ __auto_type __r2l15 = (BtlChar_Get(BtlOpp_GetPlayer(chr))); BtlChar_SetFlag(__r2l15, 0x8C); });
            }
        }
        if (chr->work[1] != 0) {
            if (chr->react.back != 0) {
                BtlChar_SetFlag(chr, 0x35);
            }
            ({ __auto_type __r2l16 = (0xccccccp-25f); __auto_type __r2l17 = (0xc00000p-22f); __auto_type __r2l18 = (0xfa0000p-14f); __auto_type __r2l19 = (0xc80000p-17f); __auto_type __r2l20 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l20, __r2l19, __r2l18, __r2l17, __r2l16); });
            ({ __auto_type __r2l21 = (0xccccccp-26f); __auto_type __r2l22 = (0xccccccp-24f); __auto_type __r2l23 = (0xfa0000p-14f); __auto_type __r2l24 = (0xc80000p-17f); __auto_type __r2l25 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l25, __r2l24, __r2l23, __r2l22, __r2l21); });
            BtlAct_Request(chr, 0xDE);
        }
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x33);
    }
}






s32 BtlAct_DragDown(BtlActHChr *chr, s32 phase) {
    f32 lean;
    f32 speed;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x197, 0x0p0f);
        ChrCam_RequestCut(chr, 1, chr->camSide < 0x0p0f ? 0x18 : 0x19);
    }
    if (phase == 1) {
        lean = 0x0p0f;
        speed = 0x0p0f;
        switch (BtlAnim_GetId(chr)) {
        case 0x197:
            BtlAnim_AdvanceLoop(chr, 0);
            speed = 0x0p0f;
            lean = 0x800000p-23f;
            BtlMove_MoveVertical(chr, 0x9425ecp-19f, 0x9c4000p-10f);
            break;
        case 0x198:
            BtlAnim_AdvanceThen(chr, 0x28, 0x999999p-26f, 0);
            speed = 0x0p0f;
            lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
            BtlMove_MoveVertical(chr, 0x0p0f, 0x9c4000p-10f);
            break;
        case 0x28:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAct_Request(chr, 0xB);
            }
            speed = 0x0p0f;
            if (BtlAnim_GetProgress(chr) < 0x999999p-24f) {
                speed = BtlMoveParam_GetSpeed(chr, 0xB);
            }
            BtlMove_MoveVertical(chr, 0x0p0f, 0x9c4000p-10f);
            break;
        }
        BtlMove_Step(chr, 6, 5, 4, speed, 0xed0979p-24f);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlMove_SetLeanX(chr, lean * (-0xc90fdap-23f));
        if (ChrCam_IsCutActive(chr)) {
            BtlChar_SetFlag(chr, 0xD3);
        }
    }
    if (phase == 2) {
        if (BtlAnim_GetId(chr) == 0x197 && chr->actionFrame > 0) {
            s32 dropped = BtlOpp_GetSeenAction(chr) != 0xBF;

            if (dropped) {
                BtlAnim_Request(chr, 0x198, 0x0p0f);
                ChrCam_EndCut(chr);
            }
        }
    }
}







s32 BtlAct_DraggedDown(BtlActHChr *chr, s32 phase) {
    BtlActHPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    Vec4 pos;
    Vec4 node0;
    Vec4 node16;
    Vec4 offset;
    Vec4 target;
    Vec4 move;
    s32 air;
    s32 startAir;

    if (phase == 0) {
        startAir = BtlAct_IsAirMotion(chr, 0);
        if (BtlAct_GetPrev(chr) == 0xD5) {
            startAir = 1;
            if (!(BtlChar_GetPos(chr)->pitch < 0xb2b8c1p-26f)) {
                startAir = 0;
            }
        }
        BtlAnim_Play(chr, startAir ? 0xC4 : 0xC3, 0x0p0f);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
    }
    if (phase == 1) {
        air = BtlAct_IsAirMotion(chr, 0);
        BtlAnim_AdvanceLoop(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_MoveVertical(chr, 0x9425ecp-19f, 0x9c4000p-10f);
        if (BtlOpp_GetSeenAction(chr) == 0xBE || chr->actionFrame == 0) {
            BtlOpp_GetTargetPos(chr, &target);
            BtlOpp_GetPoseVec30(chr, &move);
            Vec4_Add(&pos, &target, &move);
            pos.y += BtlOpp_GetHeight(chr) * 0x999999p-25f;
            BtlCharApi_GetNodePos(chr->objId, 0, &node0);
            BtlCharApi_GetNodePos(chr->objId, 0x10, &node16);
            Vec4_Sub(&offset, &node0, &node16);
            Vec4_Add(&pos, &pos, &offset);
            Vec4_Copy(&pose->pos, &pos);
        }
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0xA);
        BtlChar_SetFlag(chr, 0x1A);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x95);
        BtlChar_SetFlag(chr, 0x96);
        BtlChar_SetFlag(chr, 0x1B);
        BtlChar_SetFxBit(chr, 0x3B);
        BtlMove_SetLeanX(chr, air ? (-0xc90fdap-23f) : 0xc90fdap-23f);
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0x1F) || BtlChar_TestFlag(chr, 0xF)) {
            BtlAct_Request(chr, 0xDE);
            BtlMember_Damage(chr, 500, 0);
            ({ __auto_type __r2l26 = (0x800000p-24f); __auto_type __r2l27 = (0xa00000p-21f); __auto_type __r2l28 = (0xfa0000p-14f); __auto_type __r2l29 = (0xc80000p-17f); __auto_type __r2l30 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l30, __r2l29, __r2l28, __r2l27, __r2l26); });
            ({ __auto_type __r2l31 = (0xccccccp-26f); __auto_type __r2l32 = (0xccccccp-24f); __auto_type __r2l33 = (0xfa0000p-14f); __auto_type __r2l34 = (0xc80000p-17f); __auto_type __r2l35 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l35, __r2l34, __r2l33, __r2l32, __r2l31); });
        }
        if (BtlChar_TestFlag(chr, 0x16)) {
            BtlAct_Request(chr, 0xE6);
        }
        if (BtlChar_TestFlag(chr, 0xB6)) {
            if (BtlChar_IsDead(chr)) {
                BtlAct_Request(chr, 0xD9);
            } else {
                BtlAct_Request(chr, 0xE6);
            }
        }
        if (BtlChar_IsStage4Or27()) {
            if (BtlChar_TestFlag(chr, 0x17)) {
                BtlAct_Request(chr, 0xE6);
            }
            if (BtlChar_TestFlag(chr, 0xB7)) {
                if (BtlChar_IsDead(chr)) {
                    BtlAct_Request(chr, 0xD9);
                } else {
                    BtlAct_Request(chr, 0xE6);
                }
            }
        }
    }
}





void BtlActChange_SetFlags(BtlActHChr *chr) {
    BtlChar_SetFlag(chr, 0x125);
    BtlChar_SetFlag(chr, 0x12A);
    BtlChar_SetFlag(chr, 0x42);
    BtlChar_SetFlag(chr, 0x43);
    BtlChar_SetFlag(chr, 0x44);
    BtlChar_SetFlag(chr, 0x45);
    BtlChar_SetFlag(chr, 0x46);
    BtlChar_SetFlag(chr, 0xBB);
    BtlChar_SetFlag(chr, 0x3F);
    BtlChar_SetFlag(chr, 0x128);
    BtlChar_SetFlag(chr, 0x1B);
    BtlChar_SetFlag(chr, 0x1A);
    BtlChar_SetFlag(chr, 0x136);
    chr->holdAction = 1;
}
static void UiDropFlags17(BtlActHChr *chr) {
    BtlChar_SetFlag(chr, 0x125);

    BtlChar_SetFlag(chr, 0x42);
    BtlChar_SetFlag(chr, 0x43);
    BtlChar_SetFlag(chr, 0x44);
    BtlChar_SetFlag(chr, 0x45);
    BtlChar_SetFlag(chr, 0x46);
    BtlChar_SetFlag(chr, 0xBB);
    BtlChar_SetFlag(chr, 0x3F);
    BtlChar_SetFlag(chr, 0x128);
    BtlChar_SetFlag(chr, 0x1B);
    BtlChar_SetFlag(chr, 0x1A);
    BtlChar_SetFlag(chr, 0x136);
    chr->holdAction = 1;
}



void BtlActChange_PushBack(BtlActHChr *chr) {
    ({ __auto_type __r2l36 = (0xc00000p-22f); __auto_type __r2l37 = (0xccccccp-25f); __auto_type __r2l38 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l39 = (chr); BtlAct_PushAngle(__r2l39, __r2l38, __r2l37, __r2l36); });
}






void BtlActSwitch_SaveEntryPlacement(BtlActHChr *chr) {
    Vec4 own;
    Vec4 opp;
    Vec4 pos;
    Vec4 rot;
    Vec4 dir;
    f32 limit;
    f32 t;
    f32 len;

    BtlStage_GetStartPlace(chr->player, &own, &dir, 0);
    ({ __auto_type __r2l40 = (&dir); __auto_type __r2l41 = (&opp); __auto_type __r2l42 = (BtlOpp_GetPlayer(chr)); BtlStage_GetStartPlace(__r2l42, __r2l41, __r2l40, 0); });
    limit = BtlStage_GetTop();
    dir.x = own.x - opp.x;
    dir.z = own.z - opp.z;
    t = -Mathf_Tan(0xb2b8c1p-24f);
    dir.y = t * Port_sqrtf(dir.x * dir.x + dir.z * dir.z);
    if (Vec3_Length(&dir) < 0x83126ep-33f) {
        dir.x = 0x0p0f;
        dir.y = -Mathf_Sin(0xb2b8c1p-25f);
        dir.z = Mathf_Cos(0xb2b8c1p-25f);
    } else {
        Vec3_Normalize(&dir, &dir);
    }
    t = (limit - own.y) / dir.y;
    if (t > 0x960000p-15f) {
        t = 0x960000p-15f;
    }
    pos.x = own.x + dir.x * t;
    pos.y = own.y + dir.y * t;
    pos.z = own.z + dir.z * t;
    rot.x = 0x0p0f;
    rot.y = Port_atan2f(dir.x, dir.z);
    rot.z = 0x0p0f;
    t = BtlStage_GetInnerRadius() - BtlCharApi_GetRadius(chr->objId);
    len = Port_sqrtf(pos.x * pos.x + pos.z * pos.z);
    if (t < len) {
        t /= len;
        pos.x *= t;
        pos.z *= t;
    }
    BtlChar_SetSavedPlacement(chr, &pos, &rot, &pos, 0, 0);
}





s32 BtlActSwitch_SetLeaveCut(BtlActHChr *chr) {
    Vec4 pos;
    Vec4 rot;
    s32 hidden = 0;
    BtlActHPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    s32 onFighter;

    onFighter = 1;
    if (BtlStage_GetBottom() < pose->pos.y) {
        onFighter = 0;
        hidden = 1;
    }
    if (BtlAct_GetPrev(chr) == 0xEB) {
        onFighter = 0;
        hidden = 1;
    }
    if (onFighter) {
        ({ __auto_type __r2l43 = (BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f); __auto_type __r2l44 = (BtlCharApi_GetHeight(chr->objId) * 0xc00000p-23f); __auto_type __r2l45 = ((-0xccccccp-25f)); __auto_type __r2l46 = ((-0xe66666p-24f)); __auto_type __r2l47 = (0xc90fdap-23f); __auto_type __r2l48 = (0x0p0f); __auto_type __r2l49 = (&D_002EC2A0); __auto_type __r2l50 = (&D_002EC2A0); __auto_type __r2l51 = (&D_002EC2A0); __auto_type __r2l52 = (&D_002EC2A0); __auto_type __r2l53 = (&D_002EC2A0); __auto_type __r2l54 = (&D_002EC2A0); __auto_type __r2l55 = (chr); ChrCam_SetCut(__r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, 3, __r2l48, __r2l47, __r2l46, __r2l45, __r2l44, __r2l43, 3, 3, 3, 0x3C, 0xC5); });
    } else {
        BtlStage_GetPlace(&pos, &rot);
        pos.y -= 0xa00000p-21f;
        ChrCam_SetCut(chr, &pos, &D_002EC2A0, &pos, &D_002EC2A0, &pos, &D_002EC2A0, -1, 0x0p0f, (-0xc90fdap-24f), (-0xccccccp-26f),
                      0x0p0f, 0xc80000p-17f, 0x0p0f, -1, -1, -1, 0x3C, 0xC5);
    }
    return hidden;
}


void BtlActSwitch_SetEnterCut(BtlActHChr *chr) {
    Vec4 pos;
    Vec4 rot;
    Vec4 a;
    Vec4 b;

    BtlStage_GetStartPlace(chr->player, &pos, &rot, 0);
    a.x = pos.x;
    a.y = pos.y - BtlCharApi_GetHeight(chr->objId) * 0x999999p-25f;
    a.z = pos.z;
    b.x = a.x;
    b.y = a.y - BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f;
    b.z = a.z;
    ({ __auto_type __r2l56 = (0x0p0f); __auto_type __r2l57 = (BtlCharApi_GetHeight(chr->objId) + 0xa00000p-21f); __auto_type __r2l58 = (0x0p0f); __auto_type __r2l59 = (0x0p0f); __auto_type __r2l60 = (0x0p0f); __auto_type __r2l61 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->facing + 0xc90fdap-22f)); __auto_type __r2l62 = (&D_002EC2A0); __auto_type __r2l63 = (&b); __auto_type __r2l64 = (&D_002EC2A0); __auto_type __r2l65 = (&a); __auto_type __r2l66 = (&D_002EC2A0); __auto_type __r2l67 = (&a); __auto_type __r2l68 = (chr); ChrCam_SetCut(__r2l68, __r2l67, __r2l66, __r2l65, __r2l64, __r2l63, __r2l62, -1, __r2l61, __r2l60, __r2l59, __r2l58, __r2l57, __r2l56, -1, -1, 0x11, 0xF, 0xC5); });
}


void BtlActChange_Finish(BtlActHChr *chr) {
    BtlAct_Request(chr, 0xB);
    if (BtlAct_CheckStoryForced(chr)) {
        ({ __auto_type __r2l69 = (BtlAct_GetQueued(chr)); __auto_type __r2l70 = (chr); BtlAct_Request(__r2l70, __r2l69); });
    }
}
# 665 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
extern s32 Port_DefuseReady(BtlActHChr *chr);
extern void Port_DefuseHoldCamera(BtlActHChr *chr);
static s32 BtlAct_DefusePresent(BtlActHChr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0x1F, 0x0p0f);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        ({ __auto_type __r2l71 = (0x0p0f); __auto_type __r2l72 = (BtlChar_GetPos(chr)->rot.y); __auto_type __r2l73 = (chr); BtlMove_SetHeading(__r2l73, __r2l72, __r2l71); });
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_SetFlag(chr, 0x29);
        ChrCam_RequestCut(chr, 1, 1);
        BtlChar_SetFlag(chr, 0xD9);
        BtlChar_SavePlacement(chr);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlCharSnd_PlayCommon(chr, 0x31);
            BtlChar_SetFxBit(chr, 0);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x1F:
            BtlAnim_AdvanceThen(chr, 0x20, 0x0p0f, 0);
            break;
        case 0x20:
            if (BtlAnim_Advance(chr, 0) && BtlChange_IsLoadedFor(chr->player) && Port_DefuseReady(chr)) {
                Port_DefuseHoldCamera(chr);
                ({ __auto_type __r2l74 = (0x0p0f); __auto_type __r2l75 = (BtlAct_IsAirMotion(chr, 1) ? 0xB1 : 0xB4); __auto_type __r2l76 = (chr); BtlAnim_Request(__r2l76, __r2l75, __r2l74); });
                ({ __auto_type __r2l77 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l78 = (chr); BtlMember_SubBlast(__r2l78, __r2l77); });
                BtlChange_SetReady(chr->player);
            }
            break;
        case 0xB1:
        case 0xB4:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFlag(chr, 0xF5);
                BtlChar_SetFlag(chr, 0x55);
                BtlChar_SetFxBit(chr, 1);
                BtlChar_PlayVoice(chr, 1);



                chr->work[1] = 1;
            }
            if (BtlAnim_WasNew(chr)) {
                ChrCam_AddShake(chr, 0xa00000p-21f, 0xccccccp-25f);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x800000p-24f);
            }
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
                BtlChar_SetFxBit(chr, 2);
            }
            break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFxBit(chr, 0x10);
    }
    return 0;
}






s32 BtlAct_TransformA(BtlActHChr *chr, s32 phase) {
    BtlActHPose * __ptr32 __uptr pose;
    s32 waiting;


    {
        extern s32 Port_DefuseStyle(BtlActHChr *chr, s32 phase);
        if (Port_DefuseStyle(chr, phase)) {
            BtlAct_DefusePresent(chr, phase);
            goto decide;
        }
    }

    if (phase == 0) {
        pose = BtlChar_GetPos(chr);
        BtlAnim_Play(chr, 0x177, 0x0p0f);
        BtlAnim_PlaySub(chr, 0x178);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        BtlMove_SetHeading(chr, pose->rot.y, 0x0p0f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_SetFlag(chr, 0x29);
        ChrCam_RequestCut(chr, 0, 4);
        BtlChar_SavePlacement(chr);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        waiting = 0;
        if (chr->actionFrame == 1) {
            BtlCharSnd_PlayCommon(chr, 0x54);
            BtlChar_PlayVoice(chr, 0xE);
            BtlChar_SetFxBit(chr, 0);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x177:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAnim_RequestSubToMain(chr);
            }
            BtlActChange_PushBack(chr);
            waiting = 1;
            break;
        case 0x178:
            BtlAnim_AdvanceLoop(chr, 0);
            waiting = 1;
            BtlActChange_PushBack(chr);
            if (BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x179, 0x0p0f);
                ({ __auto_type __r2l79 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l80 = (chr); BtlMember_SubBlast(__r2l80, __r2l79); });
                BtlChange_SetReady(chr->player);
            }
            break;
        case 0x179:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFlag(chr, 0xF5);
                BtlChar_SetFlag(chr, 0x55);
                BtlChar_SetFxBit(chr, 1);
                BtlChar_PlayVoice(chr, 0x22);
                ChrCam_RequestCut(chr, 0, 6);
                if (BtlParam_GetFlags(chr) & 0x40000) {
                    BtlCharSnd_PlayCommon(chr, 0x4C);
                } else {
                    BtlCharSnd_PlayCommon(chr, 0x53);
                }
            }
            if (BtlAnim_WasNew(chr)) {
                ChrCam_AddShake(chr, 0xa00000p-21f, 0xccccccp-25f);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x800000p-24f);
            }
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
                BtlChar_SetFxBit(chr, 2);
            }
            break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFxBit(chr, 0x10);
        BtlChar_SetFxBit(chr, 0x14);
        if (waiting && !ChrCam_IsCutActive(chr)) {
            ChrCam_RequestCut(chr, 0, 5);
        }
    }

decide:

    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        BtlEvent_Raise(chr->player, 0x4D);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}





s32 BtlAct_TransformB(BtlActHChr *chr, s32 phase) {
    BtlActHPose * __ptr32 __uptr pose;

    if (phase == 0) {
        pose = BtlChar_GetPos(chr);
        BtlAnim_Play(chr, 0x18F, 0x0p0f);
        BtlAnim_PlaySub(chr, 0x190);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        BtlMove_SetHeading(chr, pose->rot.y, 0x0p0f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_SetFlag(chr, 0x29);
        ChrCam_RequestCut(chr, 1, 0);
        BtlChar_SavePlacement(chr);
        BtlCharSnd_PlayCommon(chr, 0x54);
        BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant, chr->form.animChara,
                               chr->form.unk1C, chr->form.voiceChara);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
        case 0x18F:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAnim_RequestSubToMain(chr);
            }
            break;
        case 0x190:
            BtlAnim_AdvanceLoop(chr, 0);
            if (BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x191, 0x0p0f);
                ({ __auto_type __r2l81 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l82 = (chr); BtlMember_SubBlast(__r2l82, __r2l81); });
                BtlChange_SetReady(chr->player);
            }
            break;
        case 0x191:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlCharSnd_PlayStream(chr, 0x8D34);
                BtlChar_PlayVoice(chr, 0x22);
                BtlChar_SetFlag(chr, 0xF5);
                BtlChar_SetFlag(chr, 0x55);
            }
            if (BtlAnim_GetFrame(chr) < 0xc00000p-22f) {
                BtlChar_SetFxBit(chr, 3);
            }
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
            }
            break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFxBit(chr, 0x14);
    }
    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        BtlEvent_Raise(chr->player, 0x4D);
        return;
    }
}






s32 BtlAct_TransformC(BtlActHChr *chr, s32 phase) {
    extern void UiDropFocus17(int,int,int);
    /* Keep normal and manual transformations on their original presentation. */
    extern int UiConsumeDrop17(int,void*);
    if(phase==0)chr->work[19]=UiConsumeDrop17(chr->player,chr);
    if(chr->work[19]){
        if(phase==0){
            chr->work[3]=chr->work[1]=chr->work[2]=0;
            BtlAnim_Play(chr,0xD4,.15f);
            BtlChar_GetPos(chr)->unk98=BtlChar_GetPos(chr)->unk9C=0;
            BtlMove_SetHeading(chr,BtlChar_GetPos(chr)->rot.y,0);
        }else if(phase==1){
            UiDropFocus17(chr->player,++chr->work[3],chr->work[2]);
            if(chr->actionFrame==1)
                BtlChange_RequestChara(chr->player,chr->form.chara,chr->form.costume,chr->form.variant,
                    chr->form.animChara,chr->form.unk1C,chr->form.voiceChara);
            BtlAnim_AdvanceLoop(chr,0);
            if(!chr->work[2]&&BtlChange_IsLoadedFor(chr->player)){
                BtlAnim_Request(chr,0xD4,0);
                BtlChange_SetReady(chr->player);
                chr->work[2]=1;
            }else if(chr->work[2]){
                if(chr->work[2]==1){
                    BtlChange_SetDone(chr->player);
                }
                if(++chr->work[2]==10){
                    chr->work[1]=1;
                    BtlEvent_Raise(chr->player,0x5A);
                }
            }
            BtlMove_Step(chr,6,5,7,0,0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
            UiDropFlags17(chr);
            BtlChar_SetFlag(chr,0x12D);
        }else if(phase==2&&chr->work[1]){
            BtlActChange_Finish(chr);
        }else if(phase==3){
            BtlEvent_Raise(chr->player,0x4D);
            UiDropFocus17(chr->player,0,0);
            chr->work[19]=0;
        }
        return 0;
    }


    if (phase == 0) {
        BtlAnim_Play(chr, 0x177, 0x0p0f);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        ({ __auto_type __r2l83 = (0x0p0f); __auto_type __r2l84 = (BtlChar_GetPos(chr)->rot.y); __auto_type __r2l85 = (chr); BtlMove_SetHeading(__r2l85, __r2l84, __r2l83); });
        BtlChar_SavePlacement(chr);
        BtlChar_SetFlag(chr, 0xF4);
        BtlChar_SetFlag(chr, 0xD7);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlCharSnd_PlayCommon(chr, 0x54);
            BtlChar_SetFxBit(chr, 0);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x177:
            if (BtlAnim_Advance(chr, 0)) {
                if (BtlChange_IsLoadedFor(chr->player)) {
                    BtlAnim_Request(chr, 0x179, 0x0p0f);
                    ({ __auto_type __r2l86 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l87 = (chr); BtlMember_SubBlast(__r2l87, __r2l86); });
                    BtlChange_SetReady(chr->player);
                }
            }
            BtlChar_SetFxBit(chr, 0x11);
            BtlChar_SetFlag(chr, 0x12F);
            break;
        case 0x179:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFxBit(chr, 1);
                BtlChar_PlayVoice(chr, 0x22);
                BtlChar_SetFlag(chr, 0xD9);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x800000p-24f);
                BtlCharSnd_PlayStream(chr, 0x8D36);
            }
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
                BtlChar_SetFxBit(chr, 2);
            }
            break;
        }
        BtlMove_Step(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFlag(chr, 0x12D);
        BtlChar_SetFxBit(chr, 0x14);
        if (chr->form.kind == 4) {
            BtlChar_SetFlag(chr, 0x132);
        }
        if (chr->form.kind == 3) {
            BtlChar_SetFlag(chr, 0x133);
        }
    }
    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        if (!BtlChar_TestFlag(chr, 0xFC) && !BtlChar_TestFlag(chr, 0xFD)) {
            BtlChar_SetFlag(chr, 0xF5);
            BtlChar_SetFlag(chr, 0x55);
        }
        BtlChar_SetFlag(chr, 0xDA);
        BtlEvent_Raise(chr->player, 0x4D);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}






s32 BtlAct_TransformD(BtlActHChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    BtlActHPose * __ptr32 __uptr pose;

    if (phase == 0) {
        pose = BtlChar_GetPos(chr);
        BtlAnim_Play(chr, 0x2B, 0x0p0f);
        BtlAnim_PlaySub(chr, 0x17E);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        BtlMove_SetHeading(chr, pose->rot.y, 0x0p0f);
        ChrCam_RequestCut(chr, 0, 4);
        BtlChar_SavePlacement(chr);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlCharSnd_PlayCommon(chr, 0x18);
            BtlChange_RequestObject(chr->player, chr->form.objId, chr->form.objCostume, 0, 2);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x2B:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAnim_RequestSubToMain(chr);
            }
            BtlMove_MoveVertical(chr, (-0xed0979p-21f), 0xed0979p-24f);
            BtlChar_SetFlag(chr, 0x18);
            break;
        case 0x17E:
            if (BtlAnim_IsNew(chr)) {
                ChrCam_RequestCut(chr, 0, 5);
                BtlChar_PlayVoice(chr, 0x26);
                BtlChar_SetFlag(chr, 0xF7);
            }
            BtlAnim_AdvanceLoop(chr, 0);
            BtlMove_MoveVertical(chr, 0x0p0f, 0x9c4000p-10f);
            if (++*timer > 60 && BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x177, 0x0p0f);
                BtlChange_SetReady(chr->player);
            }
            BtlChar_SetFxBit(chr, 0x14);
            break;
        case 0x177:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlPartner_PlayAnim(chr, 0x1A2);
                BtlChar_SetFlag(chr, 0xF4);
                BtlChar_SetFlag(chr, 0xD7);
                BtlChar_SetFxBit(chr, 0);
            }
            if (BtlAnim_Advance(chr, 0) && BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x179, 0x0p0f);
                ({ __auto_type __r2l88 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l89 = (chr); BtlMember_SubBlast(__r2l89, __r2l88); });
                BtlChange_SetReady(chr->player);
            }
            BtlPartner_StepAnim(chr);
            BtlMove_BrakeVertical(chr);
            BtlChar_SetFxBit(chr, 0x14);
            BtlChar_SetFlag(chr, 0x12F);
            break;
        case 0x179:
            if (BtlAnim_IsNew(chr)) {
                BtlChar_SetFlag(chr, 0xF4);
                BtlPartner_Release(chr);
                BtlChar_SetFlag(chr, 0xD9);
                BtlCharSnd_PlayStream(chr, 0x8D36);
                BtlChar_SetFxBit(chr, 1);
            }
            if (BtlAnim_PassedRatio(chr, 0x999999p-25f)) {
                BtlChar_PlayVoice(chr, 0x22);
            }
            if (BtlAnim_Advance(chr, 0)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFxBit(chr, 2);
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
            }
            BtlMove_BrakeVertical(chr);
            break;
        }
        BtlMove_Step(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFlag(chr, 0x12D);
    }
    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        if (!BtlChar_TestFlag(chr, 0xFC) && !BtlChar_TestFlag(chr, 0xFD)) {
            BtlChar_SetFlag(chr, 0xF5);
            BtlChar_SetFlag(chr, 0x55);
        }
        BtlChar_SetFlag(chr, 0xDA);
        ChrCam_EndCut(chr);
        BtlChar_SetFlag(chr, 0xCD);
        BtlEvent_Raise(chr->player, 0x4D);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}





s32 BtlAct_TransformE(BtlActHChr *chr, s32 phase) {
    BtlActHPose * __ptr32 __uptr pose;
    s32 waiting;

    if (phase == 0) {
        pose = BtlChar_GetPos(chr);
        BtlAnim_Play(chr, 0x177, 0x0p0f);
        BtlAnim_PlaySub(chr, 0x178);
        pose->unk98 = 0x0p0f;
        pose->unk9C = 0x0p0f;
        BtlMove_SetHeading(chr, pose->rot.y, 0x0p0f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlChar_SetFlag(chr, 0x29);
        ChrCam_RequestCut(chr, 0, 4);
        BtlChar_SavePlacement(chr);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        waiting = 0;
        if (chr->actionFrame == 1) {
            BtlChar_PlayVoice(chr, 0xE);
            BtlChar_SetFxBit(chr, 0);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x177:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAnim_RequestSubToMain(chr);
            }
            waiting = 1;
            if (BtlAnim_PassedRatio(chr, 0xccccccp-25f)) {
                BtlCharSnd_PlayCommon(chr, 0x44);
            }
            if (BtlAnim_PassedRatio(chr, 0x800000p-24f)) {
                BtlCharSnd_PlayCommon(chr, 0x22);
            }
            if (BtlAnim_PassedRatio(chr, 0xccccccp-24f)) {
                BtlCharSnd_PlayCommon(chr, 0x18);
            }
            break;
        case 0x178:
            BtlAnim_AdvanceLoop(chr, 0);
            waiting = 1;
            if (BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x179, 0x0p0f);
                ({ __auto_type __r2l90 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l91 = (chr); BtlMember_SubBlast(__r2l91, __r2l90); });
                BtlChange_SetReady(chr->player);
            }
            break;
        case 0x179:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFlag(chr, 0xF5);
                BtlChar_SetFlag(chr, 0x55);
                BtlChar_SetFxBit(chr, 1);
                BtlChar_PlayVoice(chr, 0x22);
                ChrCam_RequestCut(chr, 0, 6);
            }
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
                BtlChar_SetFxBit(chr, 2);
            }
            if (BtlAnim_PassedRatio(chr, 0xf5c28fp-27f)) {
                if (BtlAct_GetHeight(chr) < 0xa00000p-21f) {
                    BtlCharSnd_PlayCommon(chr, 0x25);
                    ChrCam_AddShake(chr, 0xa00000p-21f, 0xccccccp-26f);
                    BtlChar_Vibrate(chr, 0x800000p-23f, 0x999999p-26f);
                }
            }
            if (BtlAnim_PassedRatio(chr, 0xb33333p-25f)) {
                BtlCharSnd_PlayCommon(chr, 0x14);
                ChrCam_AddShake(chr, 0xa00000p-21f, 0xccccccp-26f);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x999999p-26f);
            }
            if (BtlAnim_PassedRatio(chr, 0xa147aep-24f)) {
                BtlCharSnd_PlayCommon(chr, 0x45);
                ChrCam_AddShake(chr, 0xa00000p-21f, 0xccccccp-27f);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-27f);
            }
            if (BtlAnim_PassedRatio(chr, 0xc00000p-24f)) {
                BtlCharSnd_PlayCommon(chr, 0x2C);
                BtlChar_SetFxBit(chr, 0x18);
            }
            break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFxBit(chr, 0x14);
        BtlChar_SetFxBit(chr, 0x3A);
        if (waiting && !ChrCam_IsCutActive(chr)) {
            ChrCam_RequestCut(chr, 0, 5);
        }
    }
    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        BtlEvent_Raise(chr->player, 0x4D);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}







s32 BtlAct_Fusion(BtlActHChr *chr, s32 phase) {

    {extern void Port_FusionStageLog(const char*,int,int,int,int,int,int,int,int);
     static int tick[12],anim[12],loaded[12];int p=chr->player,now=BtlChar_FrameMod(0x7fffffff),a=BtlAnim_GetId(chr),l=BtlChange_IsLoadedFor(p);
     if(p>=0&&p<12&&(phase==0||a!=anim[p]||l!=loaded[p]||now-tick[p]>=60||now<tick[p])){
      ({ __auto_type __r2l92 = (chr->form.partner); __auto_type __r2l93 = (chr->form.chara); __auto_type __r2l94 = (chr->form.objId); __auto_type __r2l95 = (l); __auto_type __r2l96 = (a); __auto_type __r2l97 = (chr->actionFrame); __auto_type __r2l98 = (BtlAct_GetCurrent(chr)); __auto_type __r2l99 = (p); __auto_type __r2l100 = (phase==0?"enter":"progress"); Port_FusionStageLog(__r2l100, __r2l99, __r2l98, __r2l97, __r2l96, __r2l95, __r2l94, __r2l93, __r2l92); });tick[p]=now;anim[p]=a;loaded[p]=l;
     }}

    if (phase == 0) {
        BtlAnim_Play(chr, 0x1F, 0x0p0f);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        ({ __auto_type __r2l101 = (0x0p0f); __auto_type __r2l102 = (BtlChar_GetPos(chr)->rot.y); __auto_type __r2l103 = (chr); BtlMove_SetHeading(__r2l103, __r2l102, __r2l101); });
        BtlChar_SavePlacement(chr);
        ChrCam_RequestCut(chr, 1, 1);
        BtlChar_ResetLook(chr);
        BtlEvent_Raise(chr->player, 0x20);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlCharSnd_PlayCommon(chr, 0x31);
            BtlChange_RequestObject(chr->player, chr->form.objId, chr->form.objCostume, chr->form.objVariant, 2);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.variant,
                                   chr->form.animChara, chr->form.unk1C, chr->form.voiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x1F:
            BtlAnim_AdvanceThen(chr, 0x20, 0x0p0f, 0);
            if (BtlAnim_GetProgress(chr) < 0x800000p-24f) {
                BtlMove_MoveVertical(chr, 0x0p0f, 0x9c4000p-10f);
            } else {
                BtlMove_MoveVertical(chr, (-0x9425ecp-20f), 0x9c4000p-10f);
            }
            break;
        case 0x20:
            if (BtlAnim_Advance(chr, 0)) {
                BtlMove_MoveVertical(chr, 0x0p0f, 0x9c4000p-10f);
                if (BtlChange_IsLoadedFor(chr->player)) {
                    if (BtlAct_GetCurrent(chr) == 0xF1) {
                        BtlAnim_Request(chr, 0x1A2, 0x0p0f);
                    } else {
                        BtlAnim_Request(chr, 0x1A3, 0x0p0f);
                    }
                    BtlChar_SetFlag(chr, 0xB);
                    BtlChange_SetReady(chr->player);
                }
            } else {
                BtlMove_MoveVertical(chr, (-0x9425ecp-20f), 0x9c4000p-10f);
            }
            BtlChar_SetFlag(chr, 0x18);
            break;
        case 0x1A2:
        case 0x1A3:
            if (BtlAnim_IsNew(chr)) {
                BtlChange_SetDone(chr->player);
                ({ __auto_type __r2l104 = (BtlAnim_GetId(chr)); __auto_type __r2l105 = (chr); BtlPartner_PlayAnim(__r2l105, __r2l104); });
                if (BtlMember_HasAbilityOf(chr, chr->form.partner, 0x79)) {
                    BtlPartner_SetFlag80(chr, 1);
                }
                BtlChar_SetFxBit(chr, 0);
                BtlChar_SetFlag(chr, 0xF4);
                if (BtlAct_GetCurrent(chr) == 0xF1) {
                    BtlChar_SetFlag(chr, 0xD7);
                } else {
                    BtlChar_SetFlag(chr, 0xD8);
                }
            }
            if (BtlAct_GetCurrent(chr) == 0xF1) {
                BtlChar_SetFlag(chr, 0x130);
            } else {
                BtlChar_SetFlag(chr, 0x131);
            }
            { /* The temporary partner can still be loaded. Wait for the result request on every fusion. */
                extern void BtlChange_GetArgs(int*,int*,int*,int*,int*,int*,int*);
                int pending=-1;
                BtlChange_GetArgs(&pending,0,0,0,0,0,0);
                if(pending!=chr->form.chara){BtlAnim_Advance(chr,0);break;}
            }
            if (BtlAnim_Advance(chr, 0) && BtlChange_IsLoadedFor(chr->player)) {
                BtlAnim_Request(chr, 0x1A4, 0x0p0f);
                ({ __auto_type __r2l106 = (Port_EggTransformPay(chr,chr->form.cost)); __auto_type __r2l107 = (chr); BtlMember_SubBlast(__r2l107, __r2l106); });
                BtlChange_SetReady(chr->player);
            }
            BtlPartner_StepAnim(chr);
            BtlMove_BrakeVertical(chr);
            BtlChar_SetFxBit(chr, 0x14);
            break;
        case 0x1A4:



            if (BtlMember_GetActive(chr)->chara != chr->form.chara) break;

            if (BtlAnim_IsNew(chr)) {
                BtlChar_SetFlag(chr, 0xF4);
                BtlPartner_Release(chr);
                BtlChar_SetFlag(chr, 0xD9);
                BtlChar_SetFxBit(chr, 1);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x800000p-24f);
                if (BtlAct_GetCurrent(chr) == 0xF1) {
                    BtlCharSnd_PlayStream(chr, 0x8D36);
                } else {
                    BtlCharSnd_PlayStream(chr, 0x8D38);
                }
            }
            if (BtlAnim_PassedRatio(chr, 0x999999p-25f)) {
                BtlChar_PlayVoice(chr, 0x22);
            }
            if (BtlAnim_Advance(chr, 0)) {
                BtlChange_SetDone(chr->player);
                BtlChar_SetFxBit(chr, 2);
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5A);
            }
            BtlMove_BrakeVertical(chr);
            break;
        }
        BtlMove_Step(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFlag(chr, 0x12D);
    }
    if (phase == 2 && chr->work[1] != 0) {
        BtlActChange_Finish(chr);
    }
    if (phase == 3) {
        BtlChar_SetFlag(chr, 0x37);
        if (!BtlChar_TestFlag(chr, 0xFC) && !BtlChar_TestFlag(chr, 0xFD)) {
            BtlChar_SetFlag(chr, 0xF5);
            BtlChar_SetFlag(chr, 0x55);
        }
        BtlChar_SetFlag(chr, 0xDA);
        ChrCam_EndCut(chr);
        BtlChar_SetFlag(chr, 0xCD);
        BtlEvent_Raise(chr->player, 0x4D);
        BtlChar_AddStageTimer(0x800000p-21f);
        return;
    }
}






s32 BtlAct_SwitchLeave(BtlActHChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];

    if (phase == 0) {
        BtlAnim_Play(chr, 0xEE, 0x0p0f);
        BtlAnim_PlaySub(chr, 0x2F);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        ({ __auto_type __r2l108 = (0x0p0f); __auto_type __r2l109 = (BtlChar_GetPos(chr)->rot.y); __auto_type __r2l110 = (chr); BtlMove_SetHeading(__r2l110, __r2l109, __r2l108); });
        BtlChar_SavePlacement(chr);
        BtlChar_SetFlag(chr, 0xF4);
        BtlChar_ResetLook(chr);
        ChrCam_RequestCut(chr, 1, 2);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlChar_PlayVoice(chr, 0x10);
            BtlChange_RequestChara(chr->player, chr->switchChara, chr->switchCostume, chr->switchVariant,
                                   chr->switchAnimChara, chr->switchUnk18, chr->switchVoiceChara);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0xEE:
            if (BtlAnim_Advance(chr, 0)) {
                BtlChar_SetFlag(chr, 0x33);
                BtlAnim_RequestSubToMain(chr);
                BtlAnim_SetBlend(chr, 0x999999p-26f);
                ({ __auto_type __r2l111 = (BtlParam_GetDashSound(chr)); __auto_type __r2l112 = (chr); BtlCharSnd_PlayCommon(__r2l112, __r2l111); });
            }
            BtlMove_Fall(chr);
            break;
        case 0x2F:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlChar_SetFlag(chr, 0x18);
            BtlChar_SetFxBit(chr, 4);
            BtlChar_SetFxBit(chr, 0x3A);
            if (++*timer < 15) {
                BtlMove_MoveVertical(chr, (-0x9425ecp-20f), 0x9c4000p-10f);
            } else {
                BtlMove_BrakeVertical(chr);
            }
            if (*timer == 15) {
                BtlChar_SetFxBit(chr, 0xC);
                BtlCharSnd_PlayCommon(chr, 0x20);
            }
            if (*timer >= 16) {
                BtlChar_SetFlag(chr, 0xB);
            }
            if (*timer >= 46 && BtlChange_IsLoadedFor(chr->player)) {
                BtlAct_Request(chr, 0xF4);
                BtlChange_SetReady(chr->player);
                BtlChar_SetFxBit(chr, 5);
                *timer = 0;
            }
            break;
        }
        BtlMove_Step(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        BtlActChange_SetFlags(chr);
        BtlChar_SetFlag(chr, 0x12D);
        BtlChar_SetFlag(chr, 0x134);
    }
}





# 1 "include/battle/btl_act_i.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_i.h" 2
# 174 "include/battle/btl_act_i.h"
typedef struct BtlActIChr {
                 s32 player;
                 u8 unk4[0x3D0 - 0x4];
                 s32 work[0x14];
                 u8 unk420[0x964 - 0x420];
                 s32 actionFrame;
                 u8 unk968[0xCDC - 0x968];
                 s32 switchChara;
                 s32 switchCostume;
                 s32 switchVariant;
                 s32 switchAnimChara;
                 s32 switchUnk18;
                 s32 switchVoiceChara;
                 u8 unkCF4[0xD60 - 0xCF4];
                 s32 unkD60;
                 s32 unkD64;
                 s32 unkD68;
                 s32 unkD6C;
                 s32 unkD70;
                 s32 unkD74;
                 u8 unkD78[0xDE0 - 0xD78];
                 s32 unkDE0;
                 u8 unkDE4[0xE00 - 0xDE4];
                 s32 skillStackA;
                 s32 skillStackB;
                 s32 skillTimer;
                 s32 skillSlot;
                 s32 skillKiRate;
                 s32 skillTimerC;
                 s32 skillTimerD;
                 s32 skillTimerE;
                 s32 skillValE;
                 s32 skillTimerF;
                 s32 skillValF;
                 s32 unkE2C;
                 s32 kind2On;
                 s32 kind3On;
                 s32 slotOn[2];
                 u8 unkE40[0xE5C - 0xE40];
                 s32 skillCount3;
                 u8 unkE60[0xFE0 - 0xE60];
                 s32 stunTimer;
                 u8 unkFE4[0x1080 - 0xFE4];
                 s32 unk1080;
                 u8 unk1084[0x1600 - 0x1084];
} BtlActIChr;


typedef struct BtlActIPose {
               Vec4 pos;
               u8 unk10[0x98 - 0x10];
               f32 unk98;
               f32 unk9C;
} BtlActIPose;


typedef struct BtlActIObj {
                u8 unk0[0xA40];
                u32 flags;
} BtlActIObj;


typedef struct BtlActIAttackRec {
               u8 unk0;
               s8 leadIn;
               s8 inputKind;
               u8 unk3;
               s8 parts;
               s8 kind;
               u8 unk6[0x18 - 0x6];
} BtlActIAttackRec;


typedef struct BtlActIRoster {
               u8 unk0[0x2C];
               BtlActIAttackRec * __ptr32 __uptr attackTbl;
} BtlActIRoster;


typedef struct BtlActIGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               u8 unk14[0x38 - 0x14];
               s32 skillUses[2];
} BtlActIGauge;

s32 BtlAct_SwitchArriveWait(BtlActIChr *chr, s32 phase);
s32 BtlAct_SwitchArriveLand(BtlActIChr *chr, s32 phase);
s32 BtlAct_KoSwitchLoad(BtlActIChr *chr, s32 phase);
s32 BtlAct_KoSwitchEnterWait(BtlActIChr *chr, s32 phase);
s32 BtlAct_KoSwitchFlyIn(BtlActIChr *chr, s32 phase);
s32 BtlAct_RoundReset(BtlActIChr *chr, s32 phase);
void BtlSkill_PlayAnim(BtlActIChr *chr, s32 cls);
void BtlSkill_SetFxBit(BtlActIChr *chr, s32 cls);
void BtlSkill_SetFlag(BtlActIChr *chr, s32 cls);
void BtlSkill_Apply(BtlActIChr *chr, s32 slot);
void BtlSkill_UpdateTimers(BtlActIChr *chr);
s32 BtlAct_SkillBasic(BtlActIChr *chr, s32 phase);
s32 BtlAct_SkillTeleport(BtlActIChr *chr, s32 phase);
s32 BtlAct_SkillInstant(BtlActIChr *chr, s32 phase);
s32 BtlDecide_Common(BtlActIChr *chr, s32 mask);
s32 BtlDecide_Main(BtlActIChr *chr, s32 mask);
s32 BtlDecide_Attack(BtlActIChr *chr, s32 mask);
s32 BtlDecide_QueueAttack(BtlActIChr *chr, s32 id);
# 1465 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c" 2
# 1490 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
extern void *memset(void *dst, s32 c, s32 n);

extern BtlActIRoster * __ptr32 __uptr gBtlChars;




extern s32 BtlChar_IsFree(BtlActIChr *chr);

extern s32 BtlChar_TestMemberUnk70(BtlActIChr *chr);
extern s32 BtlChar_FrameMod(s32 n);


extern s32 BtlChar_IsFlagRaised(BtlActIChr *chr, s32 n);


extern void BtlChar_ClearFlag(BtlActIChr *chr, s32 n);



extern void BtlChar_SetSmallVibration(BtlActIChr *chr, f32 seconds);
extern void BtlChar_AddStageTimer(f32 seconds);

extern void BtlEvent_Raise(s32 side, s32 ev);


extern void BtlColl_AddActionBit(BtlActIChr *chr, s32 action);

extern f32 BtlOpp_GetYawFromFacing(BtlActIChr *chr);
extern s32 BtlInput_TestAction(BtlActIChr *chr, s32 id, s32 want);
extern s32 BtlUtil_Min(s32 a, s32 b);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
# 1537 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
extern void BtlMove_TurnToPoint(BtlActIChr *chr, Vec4 *target, f32 yawStep, f32 pitchStep);
extern void BtlMove_TurnModelYaw(BtlActIChr *chr, f32 maxStep, f32 rate);

extern void BtlMove_TurnPitch(BtlActIChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_SnapToOpponent(BtlActIChr *chr);
extern void BtlMove_WarpBehindOpponent(BtlActIChr *chr, f32 gap);
extern void BtlMove_SetDirection(BtlActIChr *chr, s32 mode);
extern s32 BtlMove_IsBlastIncoming(BtlActIChr *chr, s32 a, s32 b, s32 c, f32 limit);
extern s32 BtlMove_CanFireBlast(BtlActIChr *chr, s32 mode, s32 *outCount);



extern void BtlAct_SetQueue(BtlActIChr *chr, u32 slot, s32 id);


extern s32 BtlAct_GetCurrentClass(BtlActIChr *chr);
extern void BtlAct_PrepareSwitch(BtlActIChr *chr);
extern s32 BtlAct_IsAttackId(s32 id);
extern s32 BtlAct_TestAttackSkill(BtlActIChr *chr, s32 attack);
extern void BtlAct_PrepareAttack(BtlActIChr *chr, s32 id);
extern s32 BtlAct_TestPoweredSkill(BtlActIChr *chr, u32 mask);







extern void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara);
extern s32 BtlChange_IsLoadedFor(s32 player);
extern void BtlChange_SetReady(s32 player);
extern void BtlChange_SetDone(s32 player);
extern s32 BtlChars_IsTimeStopped(void);
extern void BtlStage_GetStartPlace(s32 player, Vec4 *pos, Vec4 *rot, s32 arg3);
extern void BtlObj_SetColorMode(BtlActIObj *obj, s32 arg1, s32 arg2);


extern BtlActIGauge *BtlMember_GetActiveGauge(BtlActIChr *chr);
extern s32 BtlMember_HasHealth(BtlActIChr *chr, s32 amount);
extern s32 BtlMember_HasKi(BtlActIChr *chr, s32 amount);
extern s32 BtlMember_HasBlast(BtlActIChr *chr, s32 amount);
extern s32 BtlMember_IsKiFull(BtlActIChr *chr);
extern void BtlMember_AddMaxPower(BtlActIChr *chr, s32 amount);
extern void BtlMember_AddHealth(BtlActIChr *chr, s32 amount);

extern s32 BtlMember_AddKi(BtlActIChr *chr, s32 amount);
extern s32 BtlMember_SpendKi(BtlActIChr *chr, s32 amount, s32 force);

extern void BtlStat_SetBase(BtlActIChr *chr, s32 stat, s32 slot, s32 val, s32 add);
extern void BtlStat_SetTimed(BtlActIChr *chr, s32 stat, s32 slot, s32 val, s32 add, s32 time);
extern void BtlStat_SetKind2(BtlActIChr *chr, s32 stat, s32 slot, s32 val, s32 add);
extern void BtlStat_SetKind3(BtlActIChr *chr, s32 stat, s32 slot, s32 val, s32 add);
extern void BtlStat_SetKind4(BtlActIChr *chr, s32 stat, s32 slot, s32 val, s32 add);
extern void BtlStat_SetPenalty(BtlActIChr *chr, s32 stat, s32 slot, s32 val);


extern s32 BtlParam_GetUnk0(BtlActIChr *chr);

extern s32 BtlParam_GetFlags2(BtlActIChr *chr);
extern s32 BtlParam_GetFlags3(BtlActIChr *chr);
extern s32 BtlParam_GetAmountA(BtlActIChr *chr);
extern s32 BtlParam_GetAmountB(BtlActIChr *chr);
extern s32 BtlParam_GetCount80(BtlActIChr *chr);
extern s32 BtlParam_GetUnk84(BtlActIChr *chr, s32 n);
extern s32 BtlParam_GetUnk88(BtlActIChr *chr, s32 n);
extern s32 BtlParam_GetUnk8A(BtlActIChr *chr, s32 n);

extern s32 BtlParam_CanFly(BtlActIChr *chr);
extern s32 BtlKiBlast_GetKiCostOf(BtlActIChr *chr, s32 kind);


extern s32 BtlSkill_GetFlags(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetId(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetStatKind(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetBlastCost(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetStatLevel0(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetStatLevel1(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetStatLevel2(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetStatLevel3(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetFrames(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetHealthChange(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetKiChange(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetValF(BtlActIChr *chr, s32 slot);
extern s32 BtlSkill_GetValE(BtlActIChr *chr, s32 slot);


extern s32 BtlAct_QueueComboFinish(BtlActIChr *chr);
extern s32 BtlAct_CheckTransformInput(BtlActIChr *chr);
extern s32 BtlAct_CheckFusionInput(BtlActIChr *chr);
extern s32 BtlAct_CheckSwitchInput(BtlActIChr *chr);
extern s32 BtlAct_CheckTechniqueInput(BtlActIChr *chr);
extern s32 BtlAct_CheckSkillInput(BtlActIChr *chr);
extern s32 BtlAct_GetAction14or16(BtlActIChr *chr);


s32 BtlAct_SwitchArriveWait(BtlActIChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0, 0x0p0f);
        BtlChange_SetDone(chr->player);
    }
    if (phase == 1) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12D);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x134);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCC);
    }
    if (phase == 2) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xF5);
    }
}







s32 BtlAct_SwitchArriveLand(BtlActIChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x2D, 0x0p0f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xF4);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut)))(chr, 1, 3);
    }
    if (phase == 1) {
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId)))(chr)) {
        case 0x2D:
            if (++*timer >= 8) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, 0, 0x999999p-26f, 0)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0xD);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x20);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 kind))BtlChar_PlayVoice))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 kind))BtlChar_PlayVoice)))(chr, 0xF);
                }
            }
            if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetProgress)))(chr) < 0x800000p-24f) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xB);
            }
            break;
        case 0x26:
        case 0:
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
            if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetProgress)))(chr) > 0xccccccp-26f) {
                chr->work[1] = 1;
                BtlEvent_Raise(chr->player, 0x5B);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCD);
            }
            break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12D);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x134);
    }
    if (phase == 2 && chr->work[1] != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_Finish))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_Finish)))(chr);
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x37);
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xFC) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xFD)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xF5);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x55);
        }
        BtlEvent_Raise(chr->player, 0x4E);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}


s32 BtlAct_KoSwitchLoad(BtlActIChr *chr, s32 phase) {
    if (phase == 0) {
        ({ __auto_type __r2l113 = (0x0p0f); __auto_type __r2l114 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x11) ? 0xD8 : 0xD6); __auto_type __r2l115 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(__r2l115, __r2l114, __r2l113); });
        ((__typeof__(*(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos))) *)(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos)))(chr)->unk98 = 0x0p0f;
        ((__typeof__(*(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos))) *)(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos)))(chr)->unk9C = 0x0p0f;
        BtlAct_PrepareSwitch(chr);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SetLeaveCut))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SetLeaveCut)))(chr)) {
            chr->work[0] |= 1;
        }
        BtlChar_ClearFlag(chr, 0x10E);
    }
    if (phase == 1) {
        if (chr->actionFrame == 1) {
            BtlChange_RequestChara(chr->player, chr->switchChara, chr->switchCostume, chr->switchVariant,
                                   chr->switchAnimChara, chr->switchUnk18, chr->switchVoiceChara);
        } else if (chr->actionFrame >= 2 && BtlChange_IsLoadedFor(chr->player)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xF7);
            BtlChange_SetReady(chr->player);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12D);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x134);
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xB);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x37);
        return;
    }
}


s32 BtlAct_KoSwitchEnterWait(BtlActIChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0, 0x0p0f);
        BtlChange_SetDone(chr->player);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SaveEntryPlacement))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SaveEntryPlacement)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xF5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x55);
    }
    if (phase == 1) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12D);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x134);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCC);
    }
    if (phase == 2) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xF8);
    }
}
# 1777 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
s32 BtlAct_KoSwitchFlyIn(BtlActIChr *chr, s32 phase) {
    Vec4 pos;
    Vec4 rot;
    s32 * __ptr32 __uptr timer = &chr->work[2];

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x19, 0x0p0f);
        BtlStage_GetStartPlace(chr->player, &pos, &rot, 0);
        BtlMove_TurnToPoint(chr, &pos, 0xc90fdap-22f, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        ({ __auto_type __r2l116 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlParam_GetDashSound))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlParam_GetDashSound)))(chr)); __auto_type __r2l117 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon)))(__r2l117, __r2l116); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SetEnterCut))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActSwitch_SetEnterCut)))(chr);
    }
    if (phase == 1) {
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId)))(chr)) {
        case 0x19:
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 3, 0x1725ecf2555554p-48, 0xed0979p-24f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_BrakeVertical)))(chr);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 9);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 4);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0xA);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0x3A);
            break;
        case 0x2D:
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, 0, 0x999999p-26f, 1);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 3, 0x0p0f, 0x9c4000p-10f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity)))(chr);
            break;
        case 0:
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 3, 0x0p0f, 0xed0979p-24f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity)))(chr);
            break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_SetFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12D);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x134);
    }
    if (phase == 2) {
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAnim_GetId)))(chr)) {
        case 0x19: {
            s32 landed = ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF) != 0;

            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x1F) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x20)) {
                landed = 1;
            }
            if (landed) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0x2D, 0x999999p-26f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0x35);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x25);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 kind))BtlChar_PlayVoice))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 kind))BtlChar_PlayVoice)))(chr, 0xF);
                ((__typeof__(*(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos))) *)(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos)))(chr)->unk98 = 0x0p0f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, f32 strength, f32 time))ChrCam_AddShake))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, f32 strength, f32 time))ChrCam_AddShake)))(chr, 0xc00000p-22f, 0xb33333p-24f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, f32 power, f32 seconds))BtlChar_Vibrate))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, f32 power, f32 seconds))BtlChar_Vibrate)))(chr, 0x800000p-23f, 0x800000p-24f);
            }
            break;
        }
        case 0x2D:
            break;
        case 0:
            if (++*timer == 0x1E) {
                BtlEvent_Raise(chr->player, 0x5B);
            }
            if (*timer > 0x1E) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xF9);
                BtlEvent_Raise(chr->player, 0x4E);
            }
            break;
        }
    }
}


s32 BtlAct_RoundReset(BtlActIChr *chr, s32 phase) {
    if (phase == 2) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_Finish))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlActChange_Finish)))(chr);
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xD5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCD);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x37);
        BtlChar_AddStageTimer(0x800000p-22f);
        return;
    }
}


void BtlSkill_PlayAnim(BtlActIChr *chr, s32 cls) {
    s32 anim = 0;

    switch (cls) {
    case 0:
        anim = 0x103;
        break;
    case 1:
        anim = 0x104;
        break;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x999999p-26f);
}


void BtlSkill_SetFxBit(BtlActIChr *chr, s32 cls) {
    s32 bit = 0;

    switch (cls) {
    case 0:
        bit = 0x3C;
        break;
    case 1:
        bit = 0x3D;
        break;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, bit);
}


void BtlSkill_SetFlag(BtlActIChr *chr, s32 cls) {
    s32 flag = 0;

    switch (cls) {
    case 0:
        flag = 0xDE;
        break;
    case 1:
        flag = 0xDF;
        break;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, flag);
}





void BtlSkill_Apply(BtlActIChr *chr, s32 slot) {
    s32 idx = slot != 0;
    s32 id = BtlSkill_GetId(chr, slot);
    s32 attr = BtlSkill_GetFlags(chr, slot);
    s32 health;
    s32 ki;
    s32 time;
    s32 kind;
    s32 lv0;
    s32 lv1;
    s32 lv2;
    s32 lv3;
    s32 valE;
    s32 valF;
    s32 add;

    BtlSkill_GetBlastCost(chr, slot);
    health = BtlSkill_GetHealthChange(chr, slot);
    ki = BtlSkill_GetKiChange(chr, slot);
    time = BtlSkill_GetFrames(chr, slot);
    kind = BtlSkill_GetStatKind(chr, slot);
    lv0 = BtlSkill_GetStatLevel0(chr, slot);
    lv1 = BtlSkill_GetStatLevel1(chr, slot);
    lv2 = BtlSkill_GetStatLevel2(chr, slot);
    lv3 = BtlSkill_GetStatLevel3(chr, slot);
    valE = BtlSkill_GetValE(chr, slot);
    valF = BtlSkill_GetValF(chr, slot);
    add = (attr >> 8) & 1;

    switch (id) {
    case 0xC:
    case 0x32:
        if (add) {
            chr->skillStackA = BtlUtil_Min(chr->skillStackA + 1, 3);
        } else {
            chr->skillStackA = 1;
        }
        chr->skillSlot = slot;
        break;
    case 0x33:
        chr->skillTimer = time;
        chr->skillSlot = slot;
        break;
    case 0x37:
        if (add) {
            chr->skillStackB = BtlUtil_Min(chr->skillStackB + 1, 3);
        } else {
            chr->skillStackB = 1;
        }
        chr->skillSlot = slot;
        break;
    case 0x17:
        health = -3000;
        break;
    case 0x18:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag)))(chr, 0x98);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x99);
        ki = BtlMember_GetActiveGauge(chr)->kiMax;
        if (time > 0) {
            chr->skillKiRate = ki / time;
        }
        break;
    case 0x41:
        chr->skillCount3 = BtlUtil_Clamp(chr->skillCount3 + 1, 0, 3);
        break;
    }

    if (attr & 0x200) {
        ki = BtlMember_GetActiveGauge(chr)->kiMax;
        BtlMember_AddMaxPower(chr, 30000);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag)))(chr, 6);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xBB);
    }
    if (attr & 0x800000) {
        BtlStat_SetPenalty(chr, 2, idx, -10);
    }
    if (attr & 0x800) {
        switch (kind) {
        case 0:
            break;
        case 1:
            chr->skillTimerC = time;
            break;
        case 2:
            chr->kind2On = 1;
            break;
        case 3:
            chr->kind3On = 1;
            break;
        case 4:
            break;
        }
    }
    if (attr & 0x400) {
        chr->skillTimerD = time;
    }
    if (health > 0) {
        BtlMember_AddHealth(chr, health);
    }
    if (health < 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 damage, s32 flags))BtlMember_Damage))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 damage, s32 flags))BtlMember_Damage)))(chr, -health, 0x41B);
    }
    if (ki > 0) {
        BtlMember_AddKi(chr, ki);
    }
    if (ki < 0) {
        BtlMember_SpendKi(chr, -ki, 1);
    }

    switch (kind) {
    case 0:
        BtlStat_SetBase(chr, 0, idx, lv0, add);
        BtlStat_SetBase(chr, 1, idx, lv1, add);
        BtlStat_SetBase(chr, 2, idx, lv2, add);
        BtlStat_SetBase(chr, 3, idx, lv3, add);
        break;
    case 1:
        BtlStat_SetTimed(chr, 0, idx, lv0, add, time);
        BtlStat_SetTimed(chr, 1, idx, lv1, add, time);
        BtlStat_SetTimed(chr, 2, idx, lv2, add, time);
        BtlStat_SetTimed(chr, 3, idx, lv3, add, time);
        break;
    case 2:
        BtlStat_SetKind2(chr, 0, idx, lv0, add);
        BtlStat_SetKind2(chr, 1, idx, lv1, add);
        BtlStat_SetKind2(chr, 2, idx, lv2, add);
        BtlStat_SetKind2(chr, 3, idx, lv3, add);
        break;
    case 3:
        BtlStat_SetKind3(chr, 0, idx, lv0, add);
        BtlStat_SetKind3(chr, 1, idx, lv1, add);
        BtlStat_SetKind3(chr, 2, idx, lv2, add);
        BtlStat_SetKind3(chr, 3, idx, lv3, add);
        break;
    case 4:
        BtlStat_SetKind4(chr, 0, idx, lv0, add);
        BtlStat_SetKind4(chr, 1, idx, lv1, add);
        BtlStat_SetKind4(chr, 2, idx, lv2, add);
        BtlStat_SetKind4(chr, 3, idx, lv3, add);
        break;
    }

    if (valE > 0) {
        chr->skillValE = valE;
        chr->skillTimerE = time;
    }
    if (valF > 0) {
        chr->skillValF = valF;
        chr->skillTimerF = time;
    }
    BtlMember_GetActiveGauge(chr)->skillUses[slot]++;
    if (kind != 0) {
        chr->slotOn[idx] = 1;
    }
    ({ __auto_type __r2l118 = (BtlSkill_GetBlastCost(chr, slot)); __auto_type __r2l119 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 amount))BtlMember_SubBlast))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 amount))BtlMember_SubBlast)))(__r2l119, __r2l118); });
}


void BtlSkill_UpdateTimers(BtlActIChr *chr) {
    if (BtlChars_IsTimeStopped()) {
        return;
    }
    if (--chr->skillTimerE < 0) {
        chr->skillTimerE = 0;
        chr->skillValE = 0;
    }
    if (--chr->skillTimerF < 0) {
        chr->skillTimerF = 0;
        chr->skillValF = 0;
    }
    chr->skillTimerC--;
    if (chr->skillTimerC < 0) {
        chr->skillTimerC = 0;
    }
    if (chr->kind2On != 0) {
        chr->skillTimerC = 1;
    }
    if (chr->kind3On != 0) {
        chr->skillTimerC = 1;
    }
    chr->skillTimerD--;
    if (chr->skillTimerD < 0) {
        chr->skillTimerD = 0;
    }
    if (chr->skillTimer > 0) {
        chr->skillTimer--;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x56);
    }
}





s32 BtlAct_SkillBasic(BtlActIChr *chr, s32 phase) {
    s32 cls = BtlAct_GetCurrentClass(chr);
    s32 attr = BtlSkill_GetFlags(chr, cls);

    if (phase == 0) {
        BtlSkill_PlayAnim(chr, cls);
        BtlSkill_SetFxBit(chr, cls);
        BtlSkill_SetFlag(chr, cls);
        if (!(attr & 0x80)) {
            BtlSkill_Apply(chr, cls);
        }
        if (attr & 2) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
            BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        }
        if (attr & 4) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
            BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        }
        if (attr & 0x40000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut)))(chr, 1, 5);
        }
    }
    if (phase == 1) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xE) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
            if (attr & 0x80) {
                BtlSkill_Apply(chr, cls);
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x9A);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity)))(chr);
        if (BtlSkill_GetFlags(chr, cls) & 0x1000000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x42);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x43);
        }
        if (BtlSkill_GetFlags(chr, cls) & 0x2000000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x44);
        }
        if (BtlSkill_GetFlags(chr, cls) & 0x4000000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x46);
        }
        if (BtlSkill_GetFlags(chr, cls) & 0x8000000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x45);
        }
        BtlSkill_GetFlags(chr, cls);
        if (attr & 0x40000) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x125);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x12A);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x42);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x43);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x44);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x45);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x46);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x128);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xBB);
        }
        if (BtlSkill_GetId(chr, cls) == 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x137);
        }
    }
    if (phase == 3) {
        switch (BtlSkill_GetId(chr, cls)) {
        case 0x18:
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x98)) {
                BtlActIObj * __ptr32 __uptr obj = ((__typeof__(*(((BtlActIObj * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetObj))) *)(((BtlActIObj * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetObj)))(chr);

                if (obj->flags & 0x40000) {
                    BtlObj_SetColorMode(obj, 2, 0);
                    return;
                }
            }
            break;
        case 1:
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag)))(chr, cls + 0x4C);
            return;
        }
    }
}





s32 BtlAct_SkillTeleport(BtlActIChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlSkill_PlayAnim(chr, cls);
        BtlSkill_SetFlag(chr, cls);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetHeldFlag)))(chr, 0xE);
        BtlSkill_Apply(chr, cls);
    }
    if (phase == 1) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x31)) {
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, f32 ratio))BtlAnim_PassedRatio))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, f32 ratio))BtlAnim_PassedRatio)))(chr, 0xccccccp-24f)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0xC);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x20);
                BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity)))(chr);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x42);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x43);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x44);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x45);
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x46);
            ((__typeof__(*(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos))) *)(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos)))(chr)->unk98 = 0x0p0f;
            ((__typeof__(*(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos))) *)(((BtlActIPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_GetPos)))(chr)->unk9C = 0x0p0f;
            switch ((*timer)++) {
            case 5:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
                    BtlMove_SnapToOpponent(chr);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCC);
                }
                break;
            case 6:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
                    BtlMove_WarpBehindOpponent(chr, 0x0p0f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
                    BtlMove_TurnPitch(chr, 1, 0xc90fdap-22f);
                    BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
                    BtlMove_SetDirection(chr, 3);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x3F);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCC);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x24);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFxBit)))(chr, 0xD);
                }
                break;
            case 7:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xCD);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xD5);
                }
                break;
            case 9:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
                break;
            }
            if (*timer >= 4) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0x26);
            }
            if (*timer < 9) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_SetFlag)))(chr, 0xB);
            }
        }
    }
}


s32 BtlAct_SkillInstant(BtlActIChr *chr, s32 phase) {
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlSkill_Apply(chr, cls);
    }
    if (phase == 1) {
        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr))BtlMove_ApplyGravity)))(chr);
    }
    if (phase == 2) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        if (BtlDecide_Main(chr, 0x80000)) {
            ({ __auto_type __r2l120 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l121 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActIChr *chr, s32 id))BtlAct_Request)))(__r2l121, __r2l120); });
        }
    }
}






s32 BtlDecide_Common(BtlActIChr *chr, s32 mask) {
    if ((mask & 8) && chr->stunTimer > 0) {
        BtlAct_SetQueue(chr, 0, 0xD3);
        return 1;
    }
    if ((mask & 4) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xBE)) {
        BtlAct_SetQueue(chr, 0, 0xEA);
        return 1;
    }
    if ((mask & 1) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xE) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestPrevFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestPrevFlag)))(chr, 0xF)) {
        BtlAct_SetQueue(chr, 0, 0x11);
        return 1;
    }
    if ((mask & 2) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_IsDead))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlChar_IsDead)))(chr)) {
        BtlAct_SetQueue(chr, 0, 0xD2);
        return 1;
    }
    return 0;
}
# 2317 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
s32 BtlDecide_Main(BtlActIChr *chr, s32 mask) {
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if ((mask & 0x10000000) && BtlMember_HasHealth(chr, 5000)) {
        BtlColl_AddActionBit(chr, 0x42);
        if (BtlInput_TestAction(chr, 0x2E, 1)) {
            BtlAct_SetQueue(chr, 0, 0x42);
            return 1;
        }
    }
    if ((mask & 0x400) && BtlMember_HasKi(chr, 1000)) {
        if (BtlInput_TestAction(chr, 0x15, 1)) {
            BtlAct_SetQueue(chr, 0, 0x1A);
            return 1;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5) && BtlInput_TestAction(chr, 0x14, 1)) {
            BtlAct_SetQueue(chr, 0, 0x19);
            return 1;
        }
    }
    if ((mask & 0x8000000) && BtlMember_HasKi(chr, 10000) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
        s32 ok = 0;

        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13)) {
            ok = 1;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlOpp_GetSeenAction))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlOpp_GetSeenAction)))(chr) == 0xD5) {
            ok = 1;
        }
        if (ok && BtlInput_TestAction(chr, 0x14, 1)) {
            BtlAct_SetQueue(chr, 0, 0x33);
            return 1;
        }
    }




    { extern s32 Port_CpuCheckFusionInput(BtlActIChr *),Port_CpuCheckTransformInput(BtlActIChr *);
      if ((mask & 0x200) && Port_CpuCheckFusionInput(chr)) return 1;
      if ((mask & 0x100) && Port_CpuCheckTransformInput(chr)) return 1; }

    if ((mask & 0x800) && BtlInput_TestAction(chr, 0xF, 1)) {
        BtlAct_SetQueue(chr, 0, 0x17);
        return 1;
    }
    if ((mask & 0x1000) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF) && BtlInput_TestAction(chr, 0x11, 1)) {
        BtlAct_SetQueue(chr, 0, 0x18);
        return 1;
    }
    if ((mask & 6) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x11) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xE)
        && BtlInput_TestAction(chr, 8, 1)) {
        if (mask & 2) {
            BtlAct_SetQueue(chr, 0, 0x10);
        } else {
            BtlAct_SetQueue(chr, 0, 0x12);
        }
        return 1;
    }
    if ((mask & 0x18) && (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13) || (mask & 0x10)) && BtlInput_TestAction(chr, 3, 1)) {
        BtlAct_SetQueue(chr, 0, 0xF);
        return 1;
    }
    if ((mask & 0x6000) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13) || (mask & 0x4000))) {
        if (BtlInput_TestAction(chr, 0x19, 1)) {
            BtlAct_SetQueue(chr, 0, 0x1B);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x1A, 1)) {
            BtlAct_SetQueue(chr, 0, 0x1C);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x1B, 1)) {
            BtlAct_SetQueue(chr, 0, 0x1D);
            return 1;
        }
    }
    if ((mask & 0x18000) && (BtlParam_GetFlags2(chr) & 1) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)
        && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13) || (mask & 0x10000)) && BtlInput_TestAction(chr, 0x1C, 1)) {
        BtlAct_SetQueue(chr, 0, 0x1E);
        return 1;
    }
    if ((mask & 0x20000) && (BtlParam_GetFlags2(chr) & 8) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)
        && ({ __auto_type __r2l122 = (BtlParam_GetAmountA(chr)); __auto_type __r2l123 = (chr); BtlMember_HasKi(__r2l123, __r2l122); })) {
        if (BtlInput_TestAction(chr, 0x20, 1)) {
            BtlAct_SetQueue(chr, 0, 0x23);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x1D, 1)) {
            BtlAct_SetQueue(chr, 0, 0x20);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x1E, 1)) {
            BtlAct_SetQueue(chr, 0, 0x21);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x1F, 1)) {
            BtlAct_SetQueue(chr, 0, 0x22);
            return 1;
        }
    }
    if ((mask & 0x40000) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13)
        && ({ __auto_type __r2l124 = (BtlParam_GetAmountB(chr)); __auto_type __r2l125 = (chr); BtlMember_HasKi(__r2l125, __r2l124); }) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xB3) && chr->unk1080 > 0) {
        BtlColl_AddActionBit(chr, 0x24);
        if (BtlInput_TestAction(chr, 0x21, 1)) {
            BtlAct_SetQueue(chr, 0, 0x24);
            return 1;
        }
    }
    if ((mask & 0x20000000) && BtlAct_TestPoweredSkill(chr, 8) && BtlInput_TestAction(chr, 0x31, 1)) {
        BtlAct_SetQueue(chr, 0, 0x35);
        return 1;
    }
    if ((mask & 0x100000) && BtlAct_CheckTechniqueInput(chr)) {
        return 1;
    }
    if ((mask & 0x800000) && BtlAct_CheckSkillInput(chr)) {
        return 1;
    }
    if ((mask & 0x80) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 6) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x98)) {
        if (BtlParam_GetUnk0(chr) & 0x80) {
            if (BtlMember_IsKiFull(chr) && BtlMember_HasBlast(chr, 100000) && BtlInput_TestAction(chr, 0x13, 1)) {
                BtlAct_SetQueue(chr, 0, 0x37);
                return 1;
            }
        } else if (BtlInput_TestAction(chr, 0x13, 1)) {
            BtlAct_SetQueue(chr, 0, 0x37);
            return 1;
        }
    }
    if ((mask & 0x1000000) && (BtlParam_GetFlags2(chr) & 0x20)) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlParam_GetFlags))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlParam_GetFlags)))(chr) & 2) {
            if (BtlMove_IsBlastIncoming(chr, 1, 1, 1, 0xb40000p-17f) && BtlInput_TestAction(chr, 0x2B, 1)) {
                BtlAct_SetQueue(chr, 0, 0x3D);
                return 1;
            }
        } else if (BtlMove_IsBlastIncoming(chr, 1, 1, 0, 0xb40000p-17f) && BtlInput_TestAction(chr, 0x2B, 1)) {
            BtlAct_SetQueue(chr, 0, 0x3B);
            return 1;
        }
    }
    if ((mask & 0x2000000) && (BtlParam_GetFlags2(chr) & 0x20) && BtlMove_IsBlastIncoming(chr, 0, 1, 0, 0xa00000p-21f)
        && BtlInput_TestAction(chr, 0x27, 1)) {
        BtlAct_SetQueue(chr, 0, 0x3C);
        return 1;
    }
    if ((mask & 0x80000) && BtlInput_TestAction(chr, 0x22, 1)) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
            if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) > 0xd99999p-23f) {
                BtlAct_SetQueue(chr, 0, 0x3A);
                BtlAct_SetQueue(chr, 1, 0x38);
                return 2;
            }
            BtlAct_SetQueue(chr, 0, 0x38);
            return 1;
        }
        BtlAct_SetQueue(chr, 0, 0x38);
        return 1;
    }
    if ((mask & 0x20) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xE) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x11)) && BtlInput_TestAction(chr, 0xA, 1)) {
        ({ __auto_type __r2l126 = (BtlAct_GetAction14or16(chr)); __auto_type __r2l127 = (chr); BtlAct_SetQueue(__r2l127, 0, __r2l126); });
        return 1;
    }
    if ((mask & 0x40) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xE) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x11)) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0xF)) {
        if (!BtlParam_CanFly(chr) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x11)) {
            if (BtlInput_TestAction(chr, 0xE, 1)) {
                BtlAct_SetQueue(chr, 0, 0x11);
                return 1;
            }
        } else if (BtlInput_TestAction(chr, 0xC, 1)) {
            BtlAct_SetQueue(chr, 0, 0x15);
            return 1;
        }
    }
    if ((mask & 0x400000) && BtlAct_CheckSwitchInput(chr)) {
        return 1;
    }
    if ((mask & 0x100) && BtlAct_CheckTransformInput(chr)) {
        return 1;
    }
    if ((mask & 0x200) && BtlAct_CheckFusionInput(chr)) {
        return 1;
    }
    if ((mask & 1) && BtlInput_TestAction(chr, 1, 1)) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetCurrent)))(chr) != 0xE) {
                BtlAct_SetQueue(chr, 0, 0xE);
                return 1;
            }
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlAct_GetCurrent)))(chr) != 0xD) {
            BtlAct_SetQueue(chr, 0, 0xD);
            return 1;
        }
    }
    if (mask & 0x200000) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
            return 0;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x93)) {
            return 0;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 3)) {
            BtlAct_SetQueue(chr, 0, 0x36);
            return 1;
        }
    }
    return 0;
}





s32 BtlDecide_Attack(BtlActIChr *chr, s32 mask) {
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (mask & 1) {
        BtlColl_AddActionBit(chr, 0x44);
        if (BtlInput_TestAction(chr, 0x34, 1)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
                if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) > 0xd99999p-23f) {
                    BtlAct_SetQueue(chr, 0, 0x3A);
                    BtlAct_SetQueue(chr, 1, 0x44);
                    return 2;
                }
                BtlAct_SetQueue(chr, 0, 0x44);
                return 1;
            }
            BtlAct_SetQueue(chr, 0, 0x44);
            return 1;
        }
    }
    if (mask & 2) {
        BtlColl_AddActionBit(chr, 0x47);
        if (BtlInput_TestAction(chr, 0x35, 1)) {
            BtlAct_SetQueue(chr, 0, 0x47);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x36, 1)) {
            BtlAct_SetQueue(chr, 0, 0x48);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x37, 1)) {
            BtlAct_SetQueue(chr, 0, 0x49);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x38, 1)) {
            BtlAct_SetQueue(chr, 0, 0x4A);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x39, 1)) {
            if (chr->unkD60 < 5) {
                BtlAct_SetQueue(chr, 0, 0x4B);
            } else {
                BtlAct_SetQueue(chr, 0, 0x4C);
            }
            return 1;
        }
    }
    if (mask & 0x2000) {
        BtlColl_AddActionBit(chr, 0x55);
        if (BtlInput_TestAction(chr, 0x3A, 1)) {
            BtlAct_SetQueue(chr, 0, 0x55);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x3B, 1)) {
            BtlAct_SetQueue(chr, 0, 0x56);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x3C, 1)) {
            BtlAct_SetQueue(chr, 0, 0x53);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x3D, 1)) {
            BtlAct_SetQueue(chr, 0, 0x54);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x3E, 1)) {
            BtlAct_SetQueue(chr, 0, 0x57);
            return 1;
        }
    }
    if ((mask & 0x4000000) && (BtlParam_GetFlags2(chr) & 0x10000)) {
        BtlColl_AddActionBit(chr, 0x6D);
        if (BtlInput_TestAction(chr, 0x4A, 1)) {
            BtlAct_SetQueue(chr, 0, 0x6D);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x4B, 1)) {
            BtlAct_SetQueue(chr, 0, 0x6E);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x48, 1)) {
            BtlAct_SetQueue(chr, 0, 0x6B);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x49, 1)) {
            BtlAct_SetQueue(chr, 0, 0x6C);
            return 1;
        }
        if (BtlInput_TestAction(chr, 0x4C, 1)) {
            BtlAct_SetQueue(chr, 0, 0x6E);
            return 1;
        }
    }
    if ((mask & 4) && ({ __auto_type __r2l128 = (BtlKiBlast_GetKiCostOf(chr, 0)); __auto_type __r2l129 = (chr); BtlMember_HasKi(__r2l129, __r2l128); }) && chr->unkDE0 < BtlParam_GetCount80(chr)
        && BtlMove_CanFireBlast(chr, 0, 0)) {
        BtlColl_AddActionBit(chr, 0xAE);
        if (BtlInput_TestAction(chr, 0x59, 1)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 5)) {
                if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) > 0xd99999p-23f) {
                    BtlAct_SetQueue(chr, 0, 0x3A);
                    BtlAct_SetQueue(chr, 1, 0xAE);
                    return 2;
                }
                BtlAct_SetQueue(chr, 0, 0xAE);
                return 1;
            }
            BtlAct_SetQueue(chr, 0, 0xAE);
            return 1;
        }
    }
    if ((mask & 8) && ({ __auto_type __r2l130 = (BtlKiBlast_GetKiCostOf(chr, 3)); __auto_type __r2l131 = (chr); BtlMember_HasKi(__r2l131, __r2l130); }) && chr->unkDE0 < BtlParam_GetCount80(chr)
        && BtlMove_CanFireBlast(chr, 1, 0)) {
        BtlColl_AddActionBit(chr, 0xAF);
        if (BtlInput_TestAction(chr, 0x5A, 1)) {
            BtlAct_SetQueue(chr, 0, 0xAF);
            return 1;
        }
    }
    if ((mask & 0x4000) && (BtlParam_GetFlags2(chr) & 0x10) && ({ __auto_type __r2l132 = (BtlKiBlast_GetKiCostOf(chr, 4)); __auto_type __r2l133 = (chr); BtlMember_HasKi(__r2l133, __r2l132); })
        && chr->unkDE0 < BtlParam_GetCount80(chr) && BtlMove_CanFireBlast(chr, 0, 0)) {
        BtlColl_AddActionBit(chr, 0xB0);
        if (BtlInput_TestAction(chr, 0x59, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB0);
            return 1;
        }
    }
    if ((mask & 0x8000) && (BtlParam_GetFlags2(chr) & 0x10) && ({ __auto_type __r2l134 = (BtlKiBlast_GetKiCostOf(chr, 7)); __auto_type __r2l135 = (chr); BtlMember_HasKi(__r2l135, __r2l134); })
        && chr->unkDE0 < BtlParam_GetCount80(chr) && BtlMove_CanFireBlast(chr, 1, 0)) {
        BtlColl_AddActionBit(chr, 0xB1);
        if (BtlInput_TestAction(chr, 0x5A, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB1);
            return 1;
        }
    }
    if ((mask & 0x10000) && BtlInput_TestAction(chr, 0x40, 1)) {
        BtlAct_SetQueue(chr, 0, 0x59);
        return 1;
    }
    if ((mask & 0x20000) && (BtlParam_GetFlags2(chr) & 0x10) && ({ __auto_type __r2l136 = (BtlKiBlast_GetKiCostOf(chr, 8)); __auto_type __r2l137 = (chr); BtlMember_HasKi(__r2l137, __r2l136); })
        && chr->unkDE0 < BtlParam_GetCount80(chr) && BtlMove_CanFireBlast(chr, 0, 0)) {
        BtlColl_AddActionBit(chr, 0xB2);
        if (BtlInput_TestAction(chr, 0x59, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB2);
            return 1;
        }
    }
    if ((mask & 0x40000) && (BtlParam_GetFlags2(chr) & 0x10) && ({ __auto_type __r2l138 = (BtlKiBlast_GetKiCostOf(chr, 0xB)); __auto_type __r2l139 = (chr); BtlMember_HasKi(__r2l139, __r2l138); })
        && chr->unkDE0 < BtlParam_GetCount80(chr) && BtlMove_CanFireBlast(chr, 1, 0)) {
        BtlColl_AddActionBit(chr, 0xB3);
        if (BtlInput_TestAction(chr, 0x5A, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB3);
            return 1;
        }
    }
    if ((mask & 0x10) && (BtlParam_GetFlags2(chr) & 0x800)) {
        BtlColl_AddActionBit(chr, 0x5E);
        if (BtlInput_TestAction(chr, 0x4D, 1)) {
            BtlAct_SetQueue(chr, 0, 0x5E);
            return 1;
        }
    }
    if ((mask & 0x800000) && (BtlParam_GetFlags2(chr) & 0x800)) {
        BtlColl_AddActionBit(chr, 0x5E);
        if (BtlInput_TestAction(chr, 0x4D, 1)) {
            s32 list[2];
            s32 n;
            s32 i;

            memset(list, 0, sizeof(list));
            n = 0;
            switch (BtlParam_GetUnk8A(chr, 1)) {
            case 0:
                list[0] = 0x5E;
                n = 1;
                break;
            case 1:
                list[0] = 0x40;
                list[1] = 0x5E;
                n = 2;
                break;
            }
            if (n > 0) {
                for (i = 0; i < n; i++) {
                    BtlAct_SetQueue(chr, i, list[i]);
                }
                return n;
            }
        }
    }
    if ((mask & 0x20) && (BtlParam_GetFlags2(chr) & 0x1000)) {
        BtlColl_AddActionBit(chr, 0x5F);
        if (BtlInput_TestAction(chr, 0x4E, 1)) {
            BtlAct_SetQueue(chr, 0, 0x5F);
            return 1;
        }
    }
    if ((mask & 0x1000000) && (BtlParam_GetFlags2(chr) & 0x1000)) {
        BtlColl_AddActionBit(chr, 0x5F);
        if (BtlInput_TestAction(chr, 0x4E, 1)) {
            s32 list[2];
            s32 n;
            s32 i;

            memset(list, 0, sizeof(list));
            n = 0;
            switch (BtlParam_GetUnk8A(chr, 2)) {
            case 0:
                list[0] = 0x5F;
                n = 1;
                break;
            case 1:
                list[0] = 0x40;
                list[1] = 0x5F;
                n = 2;
                break;
            }
            if (n > 0) {
                for (i = 0; i < n; i++) {
                    BtlAct_SetQueue(chr, i, list[i]);
                }
                return n;
            }
        }
    }
    if (mask & 0x200000) {
        s32 act = 0;

        switch (BtlParam_GetUnk84(chr, (chr->unkD60 + 4) % 5)) {
        case 0:
            act = 0x60;
            break;
        case 1:
            act = 0x61;
            break;
        case 2:
            act = 0x62;
            break;
        case 3:
            act = 0x63;
            break;
        case 4:
            act = 0x66;
            break;
        case 5:
            act = ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x8F) ? 0x64 : 0x65;
            break;
        }
        BtlColl_AddActionBit(chr, act);
        if (BtlInput_TestAction(chr, 0x42, 1)) {
            BtlAct_SetQueue(chr, 0, act);
            return 1;
        }
    }
    if (mask & 0xA400000) {
        s32 list[2];
        s32 n;
        s32 kind;
        s32 input;
        s32 i;

        memset(list, 0, sizeof(list));
        n = 0;
        kind = -1;
        input = -1;
        if (mask & 0x400000) {
            kind = 0;
            input = 0x42;
        } else if (mask & 0x2000000) {
            kind = 3;
            input = 0x42;
        } else if (BtlParam_GetCount80(chr) <= 0) {
            kind = 4;
            input = 0x58;
        }
        if (kind >= 0) {
            switch (BtlParam_GetUnk8A(chr, kind)) {
            case 1:
                list[0] = 0x40;
                n = 1;
            case 0:
                list[n++] = 0x60;
                break;
            case 3:
                list[0] = 0x40;
                n = 1;
            case 2:
                list[n++] = 0x61;
                break;
            case 5:
                list[0] = 0x40;
                n = 1;
            case 4:
                list[n++] = 0x62;
                break;
            case 7:
                list[0] = 0x40;
                n = 1;
            case 6:
                list[n++] = 0x63;
                break;
            case 9:
                list[0] = 0x40;
                n = 1;
            case 8:
                list[n++] = 0x66;
                break;
            case 11:
                list[0] = 0x40;
                n = 1;
            case 10:
                list[n++] = ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x8F) ? 0x64 : 0x65;
                break;
            }
            if (n > 0) {
                BtlColl_AddActionBit(chr, list[n - 1]);
                if (BtlInput_TestAction(chr, input, 1)) {
                    for (i = 0; i < n; i++) {
                        BtlAct_SetQueue(chr, i, list[i]);
                    }
                    return n;
                }
            }
        }
    }
    if ((mask & 0xC0) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13) || (mask & 0x80))) {
        BtlColl_AddActionBit(chr, 0xB4);
        if (BtlInput_TestAction(chr, 0x5C, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB4);
            return 1;
        }
    }
    if ((mask & 0x300) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr, s32 n))BtlChar_TestFlag)))(chr, 0x13) || (mask & 0x200)) && (BtlParam_GetFlags2(chr) & 0x80000)) {
        BtlColl_AddActionBit(chr, 0xB6);
        if (BtlInput_TestAction(chr, 0x5E, 1)) {
            BtlAct_SetQueue(chr, 0, 0xB6);
            return 1;
        }
    }
    if ((mask & 0x80000) && chr->unkD68 < chr->unkD6C && BtlMember_HasKi(chr, 5000)) {
        BtlColl_AddActionBit(chr, 0x19);
        if (BtlInput_TestAction(chr, 0x2A, 1)) {
            BtlAct_SetQueue(chr, 0, 0x19);
            return 1;
        }
    }
    if (mask & 0x100000) {
        s32 ret = BtlDecide_QueueAttack(chr, 0x9B);

        if (ret > 0) {
            return ret;
        }
        if (chr->unkD70 < chr->unkD74) {
            if (BtlParam_GetFlags2(chr) & 0x2000) {
                BtlColl_AddActionBit(chr, 0x5C);
                if (BtlInput_TestAction(chr, 0x44, 1)) {
                    BtlAct_SetQueue(chr, 0, 0x5C);
                    return 1;
                }
                if (BtlInput_TestAction(chr, 0x45, 1)) {
                    BtlAct_SetQueue(chr, 0, 0x5D);
                    return 1;
                }
                if (BtlInput_TestAction(chr, 0x46, 1)) {
                    BtlAct_SetQueue(chr, 0, 0x5A);
                    return 1;
                }
                if (BtlInput_TestAction(chr, 0x47, 1)) {
                    BtlAct_SetQueue(chr, 0, 0x5B);
                    return 1;
                }
            }
        } else if ((BtlParam_GetFlags3(chr) & 0x1000) && !BtlChar_TestMemberUnk70(chr)) {
            ret = BtlAct_QueueComboFinish(chr);
            if (ret > 0) {
                return ret;
            }
        }
    }
    if ((mask & 0x400) && BtlInput_TestAction(chr, 0x5F, 1)) {
        BtlAct_SetQueue(chr, 0, 0x67);
        return 1;
    }
    if ((mask & 0x1000) && BtlInput_TestAction(chr, 0x60, 1)) {
        BtlAct_SetQueue(chr, 0, 0x68);
        return 1;
    }
    if ((mask & 0x800) && BtlInput_TestAction(chr, 0x60, 1)) {
        if (BtlParam_GetUnk88(chr, 1) == 5) {
            BtlAct_SetQueue(chr, 0, 0x40);
            return 1;
        }
        BtlAct_SetQueue(chr, 0, 0x69);
        return 1;
    }
    return 0;
}






s32 BtlDecide_QueueAttack(BtlActIChr *chr, s32 id) {
    s32 list[8];
    s32 queued = 0;
    BtlActIAttackRec * __ptr32 __uptr rec;
    s32 idx;
    s32 n;
    s32 ok;
    s32 i;
    s32 input;

    if (!BtlAct_IsAttackId(id)) {
        return 0;
    }
    idx = id - 0x70;
    rec = &gBtlChars->attackTbl[idx];
    if (!BtlAct_TestAttackSkill(chr, idx)) {
        return 0;
    }
    n = 0;
    ok = 0;
    switch (rec->kind) {
    case 0:
        ok = 1;
        break;
    case 1:
        list[0] = 0xD4;
        n = 1;
        break;
    case 2:
        list[0] = 0xD5;
        n = 1;
        break;
    case 3:
        list[0] = 0xD0;
        n = 1;
        break;
    case 4:
        list[0] = 0xCD;
        n = 1;
        break;
    case 5:
        list[0] = 0xCB;
        n = 1;
        break;
    case 6:
        list[0] = 0xC6;
        n = 1;
        break;
    case 7:
        list[0] = 0xC7;
        list[1] = 0xC8;
        n = 2;
        break;
    case 8:
        list[0] = 0xCE;
        n = 1;
        break;
    }
    if (n > 0 && BtlChar_IsFlagRaised(chr, 0x5B)) {
        return 0;
    }
    for (i = 0; i < n; i++) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlOpp_GetSeenAction))) *)(((s32 (* __ptr32 __uptr )(BtlActIChr *chr))BtlOpp_GetSeenAction)))(chr) == list[i]) {
            ok = 1;
            break;
        }
    }
    if (!ok) {
        return 0;
    }
    BtlColl_AddActionBit(chr, id);
    input = -1;
    switch (rec->inputKind) {
    case 1:
        input = 0x4F;
        break;
    case 2:
        input = 0x50;
        break;
    case 3:
        input = 0x51;
        break;
    case 4:
        input = 0x52;
        break;
    case 5:
        input = 0x53;
        break;
    case 6:
        input = 0x54;
        break;
    case 7:
        input = 0x55;
        break;
    case 8:
        input = 0x56;
        break;
    case 9:
        input = 0x57;
        break;
    }
    if (input >= 0 && !BtlInput_TestAction(chr, input, 1)) {
        return 0;
    }
    switch (rec->leadIn) {
    case 0:
        break;
    case 1:
        ({ __auto_type __r2l140 = (queued++); __auto_type __r2l141 = (chr); BtlAct_SetQueue(__r2l141, __r2l140, 0x2B); });
        break;
    case 2:
        ({ __auto_type __r2l142 = (queued++); __auto_type __r2l143 = (chr); BtlAct_SetQueue(__r2l143, __r2l142, 0x2B); });
        ({ __auto_type __r2l144 = (queued++); __auto_type __r2l145 = (chr); BtlAct_SetQueue(__r2l145, __r2l144, 0x2D); });
        break;
    case 3:
        ({ __auto_type __r2l146 = (queued++); __auto_type __r2l147 = (chr); BtlAct_SetQueue(__r2l147, __r2l146, 0x2B); });
        ({ __auto_type __r2l148 = (queued++); __auto_type __r2l149 = (chr); BtlAct_SetQueue(__r2l149, __r2l148, 0x2E); });
        break;
    case 4:
        ({ __auto_type __r2l150 = (BtlChar_FrameMod(2) ? 0x21 : 0x22); __auto_type __r2l151 = (queued++); __auto_type __r2l152 = (chr); BtlAct_SetQueue(__r2l152, __r2l151, __r2l150); });
        break;
    case 5:
        ({ __auto_type __r2l153 = (queued++); __auto_type __r2l154 = (chr); BtlAct_SetQueue(__r2l154, __r2l153, 0x2B); });
        ({ __auto_type __r2l155 = (queued++); __auto_type __r2l156 = (chr); BtlAct_SetQueue(__r2l156, __r2l155, 0x2F); });
        break;
    case 6:
        ({ __auto_type __r2l157 = (queued++); __auto_type __r2l158 = (chr); BtlAct_SetQueue(__r2l158, __r2l157, 0x31); });
        break;
    case 7:
        ({ __auto_type __r2l159 = (queued++); __auto_type __r2l160 = (chr); BtlAct_SetQueue(__r2l160, __r2l159, 0x32); });
        break;
    case 8:
        ({ __auto_type __r2l161 = (queued++); __auto_type __r2l162 = (chr); BtlAct_SetQueue(__r2l162, __r2l161, 0x2B); });
        ({ __auto_type __r2l163 = (queued++); __auto_type __r2l164 = (chr); BtlAct_SetQueue(__r2l164, __r2l163, 0x30); });
        break;
    case 9:
        ({ __auto_type __r2l165 = (queued++); __auto_type __r2l166 = (chr); BtlAct_SetQueue(__r2l166, __r2l165, 0x2C); });
        ({ __auto_type __r2l167 = (queued++); __auto_type __r2l168 = (chr); BtlAct_SetQueue(__r2l168, __r2l167, 0x2D); });
        break;
    }
    ({ __auto_type __r2l169 = (id); __auto_type __r2l170 = (queued++); __auto_type __r2l171 = (chr); BtlAct_SetQueue(__r2l171, __r2l170, __r2l169); });
    BtlAct_PrepareAttack(chr, id);
    return queued;
}
