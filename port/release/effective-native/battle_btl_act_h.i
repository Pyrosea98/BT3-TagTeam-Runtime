# 1 "/src/src/battle/btl_act_h.c"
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
# 1 "/src/src/battle/btl_act_h.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_h.c" 2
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
# 3 "/src/src/battle/btl_act_h.c" 2
# 32 "/src/src/battle/btl_act_h.c"
void BtlActThrow_SetReleaseHeading(BtlActHChr *chr) {
    BtlActHPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    f32 yaw;
    f32 pitch;

    if (chr->react.back != 0) {
        yaw = BtlUtil_WrapAngle(BtlUtil_WrapAngle(pose->facing + chr->react.launchA) + 0xc90fdap-22f);
        pitch = chr->react.launchB;
    } else {
        yaw = BtlUtil_WrapAngle(pose->facing + chr->react.launchA);
        pitch = -chr->react.launchB;
    }
    ({ __auto_type __r2l1 = (pitch * Mathf_Cos(pose->rootRot.y)); __auto_type __r2l2 = (yaw); __auto_type __r2l3 = (chr); BtlMove_SetHeading(__r2l3, __r2l2, __r2l1); });
}
# 54 "/src/src/battle/btl_act_h.c"
s32 BtlAct_GrabDash(BtlActHChr *chr, s32 phase) {
    s32 yawMode;

    if (phase == 0) {
        ({ __auto_type __r2l4 = (0x999999p-26f); __auto_type __r2l5 = (BtlAct_GetCurrent(chr) == 0xB6 ? 0x186 : 0x94); __auto_type __r2l6 = (chr); BtlAnim_Play(__r2l6, __r2l5, __r2l4); });
        BtlMove_BeginRiseToOpponent(chr);
    }
    if (phase == 1) {
        yawMode = 6;
        switch (BtlAct_GetCurrent(chr)) {
        case 0xB5:
            yawMode = 2;
            break;
        default:
            break;
        case 0xB4:
            yawMode = 6;
            break;
        case 0xB6:
            yawMode = 6;
            break;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x94:
            BtlAnim_AdvanceThen(chr, 0x95, 0x0p0f, 0);
            break;
        case 0x186:
            BtlAnim_AdvanceThen(chr, 0x187, 0x0p0f, 0);
            break;
        case 0x95:
        case 0x9D:
        case 0x187:
            if (BtlAnim_Advance(chr, 0)) {
                BtlAct_Request(chr, 0xB);
            }
            break;
        }
        BtlMove_Step(chr, yawMode, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x92);
        if (BtlAct_GetCurrent(chr) == 0xB6) {
            BtlAnim_SetObjRate(chr, 0x800000p-22f);
        }
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0x7A)) {
            BtlAnim_Request(chr, 0x9D, 0x0p0f);
        }
        if (BtlChar_TestFlag(chr, 0x5B)) {
            switch (BtlAct_GetCurrent(chr)) {
            case 0xB4:
            case 0xB5:
                if (BtlParam_GetFlags(chr) & 0x200) {
                    BtlAct_Request(chr, 0xBB);
                } else {
                    BtlAct_Request(chr, 0xB7);
                }
                break;
            case 0xB6:
                BtlAct_Request(chr, 0xB9);
                break;
            }
        }
    }
}
