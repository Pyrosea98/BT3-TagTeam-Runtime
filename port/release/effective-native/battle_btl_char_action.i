extern int UiPause17(int);
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c" 2

# 1 "port/include/mod_grab_interrupt.h" 1




int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c" 2

# 1 "include/battle/btl_char_action.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_action.h" 2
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
# 6 "include/battle/btl_char_action.h" 2
# 28 "include/battle/btl_char_action.h"
struct BtlActChr;
typedef s32 (* __ptr32 __uptr BtlActHandler)(struct BtlActChr *chr, s32 phase);


typedef struct BtlActPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x44 - 0x20];
               f32 unk44;
               u8 unk48[0x70 - 0x48];
               Vec4 unk70;
               Vec4 vel;
               f32 speed;
               f32 facing;
               f32 unk98;
               f32 unk9C;
               u8 unkA0[0xAC - 0xA0];
               f32 unkAC;
               f32 unkB0;
               f32 groundY;
} BtlActPose;


typedef struct BtlActAttack {
               s32 flags;
               s16 motion;
               s16 motion2;
               s8 parts;
               u8 unk9;
               s8 cut;
               s8 follow[2];
               u8 padD[3];
               f32 unk10;
               f32 unk14;
               f32 unk18;
               f32 unk1C;
               s32 unk20;
} BtlActAttack;


typedef struct BtlActAttackRec {
               u8 unk0;
               u8 unk1;
               u8 unk2[2];
               s8 parts;
               s8 kind;
               u16 motion;
               f32 unk8;
               s8 unkC;
               s8 follow[2];
               s8 followAlt[2];
               s8 cut;
               s8 cutAlt;
               s8 needSkill;
               u16 flags;
               u8 unk16[2];
} BtlActAttackRec;


typedef struct BtlActVitals {
               s32 hp;
               s32 hpMax;
               s32 unk8;
               s32 gaugeB;
               s32 gaugeBMax;
               u8 unk14[0x20 - 0x14];
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
               s32 unk30;
} BtlActVitals;

typedef struct BtlActMember {
               s32 chara;
               s32 costume;
               s32 present;
               u8 unkC[0x40 - 0xC];
               BtlActVitals vitals;
} BtlActMember;


typedef struct BtlActForm {
               s32 unk0;
               s32 chara;
               s32 costume;
               s32 unkC;
               s32 unk10;
               s32 unk14;
               s32 unk18;
               s32 unk1C;
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
} BtlActForm;


typedef struct BtlActState {
               s32 current;
               s32 request;
               s32 prev;
               s32 queue[4];
} BtlActState;


typedef struct BtlActChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];
                 u8 unk420[0x4A0 - 0x420];
                 f32 camYaw;
                 f32 unk4A4;
                 f32 camSide;
                 u8 unk4AC[0x948 - 0x4AC];
                 BtlActState act;
                 s32 actionFrame;
                 s32 unk968;
                 f32 pitch;
                 s32 holdAction;
                 s32 motion;
                 u8 unk978[0x994 - 0x978];
                 s32 active;
                 s32 memberCount;
                 s32 unk99C;
                 s32 unk9A0;
                 u8 members[0xCD8 - 0x9A4];
                 s32 switchMember;
                 s32 switchChara;
                 s32 switchCostume;
                 s32 switchUnk20;
                 s32 unkCE8;
                 s32 unkCEC;
                 s32 unkCF0;
                 s32 unkCF4;
                 BtlActAttack attack;
                 BtlActAttack nextAttack;
                 s32 unkD40;
                 s32 unkD44;
                 s32 unkD48;
                 s32 unkD4C;
                 u8 unkD50[0xD60 - 0xD50];
                 s32 unkD60;
                 s32 unkD64;
                 s32 unkD68;
                 s32 unkD6C;
                 s32 unkD70;
                 s32 unkD74;
                 s32 unkD78;
                 s32 unkD7C;
                 s32 unkD80;
                 s32 unkD84;
                 s32 unkD88;
                 s32 unkD8C;
                 s32 attackId;
                 u8 unkD94[0xDE0 - 0xD94];
                 s32 unkDE0;
                 s32 unkDE4;
                 s32 unkDE8;
                 s32 unkDEC;
                 u8 unkDF0[0xE10 - 0xDF0];
                 s32 unkE10;
                 u8 unkE14[0xE20 - 0xE14];
                 s32 unkE20;
                 u8 unkE24[0xE40 - 0xE24];
                 s32 unkE40;
                 u8 unkE44[0xE50 - 0xE44];
                 s32 unkE50;
                 u8 unkE54[0xF30 - 0xE54];
                 Vec4 unkF30;
                 u8 unkF40[0xF48 - 0xF40];
                 s32 unkF48;
                 u8 unkF4C[0xFB0 - 0xF4C];
                 s32 unkFB0;
                 u8 unkFB4[0xFBC - 0xFB4];
                 s32 unkFBC;
                 u8 unkFC0[0xFD0 - 0xFC0];
                 f32 unkFD0;
                 f32 unkFD4;
                 u8 unkFD8[0xFE0 - 0xFD8];
                 s32 unkFE0;
                 s32 unkFE4;
                 s32 unkFE8;
                 s32 unkFEC;
                 s32 unkFF0;
                 s32 unkFF4;
                 s32 unkFF8;
                 s32 unkFFC;
                 s32 unk1000;
                 u8 unk1004[0x32];
                 s8 unk1036[0x32];
                 u8 unk1068[0x12CC - 0x1068];
                 BtlActForm form;
                 u8 unk12FC[0x132C - 0x12FC];
                 s32 secTimer;
                 u8 unk1330[0x1550 - 0x1330];
                 s32 unk1550;
                 f32 unk1554;
                 s32 unk1558;
                 u8 unk155C[0x1580 - 0x155C];
                 s32 unk1580;
                 u8 unk1584[0x1590 - 0x1584];
                 s32 unk1590;
                 u8 unk1594[0x1600 - 0x1594];
} BtlActChr;


typedef struct BtlActRoster {
               s32 count;
               BtlActChr * __ptr32 __uptr chars;
               u8 unk8[0x20 - 0x8];
               u32 * __ptr32 __uptr motionFlags;
               void * __ptr32 __uptr cutTbl;
               void * __ptr32 __uptr voiceTbl;
               BtlActAttackRec * __ptr32 __uptr attackTbl;
} BtlActRoster;

void BtlAct_Request(BtlActChr *chr, s32 id);
void BtlAct_SetQueue(BtlActChr *chr, u32 slot, s32 id);
void BtlAct_ClearQueue(BtlActChr *chr);
s32 BtlAct_HasQueued(BtlActChr *chr);
s32 BtlAct_GetCurrent(BtlActChr *chr);
s32 BtlAct_GetRequested(BtlActChr *chr);
s32 BtlAct_GetPrev(BtlActChr *chr);
s32 BtlAct_GetQueued(BtlActChr *chr);
void BtlAct_PopQueue(BtlActChr *chr);
s32 BtlAct_IsTechniqueId(s32 id);
s32 BtlAct_GetIdClass(BtlActChr *chr, s32 id);
s32 BtlAct_GetCurrentClass(BtlActChr *chr);
s32 BtlAct_GetPrevClass(BtlActChr *chr);
s32 BtlAct_GetMotionLevel(BtlActChr *chr, s32 motion);
f32 BtlAct_GetGroundY(BtlActChr *chr);
f32 BtlAct_GetHeight(BtlActChr *chr);
f32 BtlAct_GetHeightRatio(BtlActChr *chr);
f32 BtlAct_GetFramesToGround(BtlActChr *chr);
f32 BtlAct_GetRotYRelCam(BtlActChr *chr);
f32 BtlAct_GetFacingRelCam(BtlActChr *chr);
f32 BtlAct_GetVelDirRelCam(BtlActChr *chr);
f32 BtlAct_ScaleSpeedByApproach(BtlActChr *chr, f32 speed, f32 range);
f32 BtlAct_ScaleSpeedByDist(BtlActChr *chr, f32 speed, f32 range, f32 frames);
void BtlAct_SetPitchMotion(BtlActChr *chr, s32 motionUp, s32 motionDown, s32 recalc);
s32 BtlAct_IsAirMotion(BtlActChr *chr, s32 useSaved);
void BtlAct_PrepareSwitch(BtlActChr *chr);
void BtlAct_PushAngle(BtlActChr *chr, f32 angle, f32 speed, f32 arg);
void BtlAct_PushDir(BtlActChr *chr, Vec4 *dir, f32 speed, f32 arg);
void BtlAct_SetObjUnk(BtlActChr *chr, f32 a, f32 b);
s32 BtlAct_IsAttackId(s32 id);
s32 BtlAct_TestAttackSkill(BtlActChr *chr, s32 attack);
void BtlAct_PrepareAttack(BtlActChr *chr, s32 id);
void BtlAct_ResetAttack(BtlActChr *chr);
void BtlAct_LatchAttack(BtlActChr *chr);
s32 BtlAct_TestPoweredSkill(BtlActChr *chr, u32 mask);
void BtlAct_SetFormCurrent(BtlActChr *chr);
void BtlAct_SetFormRandom(BtlActChr *chr);
void BtlAct_CountAndMarkOpponent(BtlActChr *chr);
void BtlAct_EndFlag98(BtlActChr *chr);
void BtlAct_ApplyFlag94(BtlActChr *chr);
void BtlAct_CheckForced(BtlActChr *chr);
void BtlAct_UpdateGauges(BtlActChr *chr);
void BtlAct_UpdateTimers(BtlActChr *chr);
void BtlAct_Update(BtlActChr *chr);
s32 BtlAct_Action01(BtlActChr *chr, s32 phase);
s32 BtlAct_Action02(BtlActChr *chr, s32 phase);
s32 BtlAct_Action03(BtlActChr *chr, s32 phase);
s32 BtlAct_Action04(BtlActChr *chr, s32 phase);
s32 BtlAct_Action05(BtlActChr *chr, s32 phase);
# 6 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c" 2
# 18 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 Mathf_Asin(f32 x);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *out, Vec4 *in);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *in, f32 scale);
extern void Vec4_SetZero(Vec4 *v);

extern s32 Battle_GetMode(void);
extern s32 BattleSide_GetUnk200(s32 side);

extern f32 BtlUtil_WrapAngle(f32 a);
extern s32 BtlUtil_Approach(s32 cur, s32 target, s32 step);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_MaxF(f32 a, f32 b);
extern s32 BtlUtil_Min(s32 a, s32 b);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern BtlActChr *BtlChar_Get(s32 i);
extern void *BtlChar_GetObj(BtlActChr *chr);
extern BtlActPose *BtlChar_GetPos(BtlActChr *chr);
extern s32 BtlChar_IsFree(BtlActChr *chr);
extern s32 BtlChar_IsDead(BtlActChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlActChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern s32 BtlChar_IsStage4Or27(void);
extern void BtlChar_SetSmallVibration(BtlActChr *chr, f32 seconds);
extern void BtlChar_PlayVoice(BtlActChr *chr, s32 kind);
extern s32 BtlChar_TestFlag(BtlActChr *chr, s32 bit);
extern void BtlChar_SetFlag(BtlActChr *chr, s32 bit);
extern void BtlChar_SetHeldFlag(BtlActChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlActChr *chr, s32 bit);
extern s32 BtlInput_IsHeld(BtlActChr *chr, u32 mask);
extern s32 BtlInput_IsPressed(BtlActChr *chr, u32 mask);
extern void ChrCam_EndCut(BtlActChr *chr);


extern void BtlStat_EndKind3(BtlActChr *chr);
extern void BtlStat_EndKind4(BtlActChr *chr);
extern void BtlStat_Update(BtlActChr *chr);
extern void BtlAnim_Play(BtlActChr *chr, s32 motion, f32 blend);
extern void BtlAnim_FlushRequest(BtlActChr *chr);
extern void BtlAnim_FlushRequestKeep(BtlActChr *chr);
extern void BtlAnim_FlushSubToMain(BtlActChr *chr);
extern void BtlAnim_PlaySub(BtlActChr *chr, s32 motion);
extern void BtlAnim_SetUnkC8C(BtlActChr *chr, f32 weight);
extern void BtlAnim_SetObjRate(BtlActChr *chr, f32 v);
extern s32 BtlAnim_GetId(BtlActChr *chr);
extern s32 BtlAnim_GetPrevId(BtlActChr *chr);
extern u32 BtlAnim_GetFlags(s32 motion);
extern f32 BtlAnim_GetFrame(BtlActChr *chr);
extern f32 BtlAnim_GetProgress(BtlActChr *chr);
extern f32 BtlAnim_GetObjRate(BtlActChr *chr);
extern s32 BtlAnim_Advance(BtlActChr *chr, s32 arg);
extern s32 BtlAnim_AdvanceThen(BtlActChr *chr, s32 motion, f32 blend, s32 arg);
extern void BtlAnim_AdvanceLoop(BtlActChr *chr, s32 arg);
extern s32 BtlAnim_PassedFrame(BtlActChr *chr, f32 frame);
extern s32 BtlAnim_IsNew(BtlActChr *chr);


extern BtlActMember *BtlMember_Get(BtlActChr *chr, s32 member);
extern BtlActMember *BtlMember_GetActive(BtlActChr *chr);
extern BtlActVitals *BtlMember_GetGauge(BtlActChr *chr, s32 member);
extern BtlActVitals *BtlMember_GetActiveGauge(BtlActChr *chr);
extern s32 BtlMember_CountAlive(BtlActChr *chr);
extern s32 BtlMember_GetSwitchTarget(BtlActChr *chr);
extern void BtlMember_NextSwitchTarget(BtlActChr *chr);
extern void BtlMember_PrevSwitchTarget(BtlActChr *chr);
extern void BtlMember_AddHealth(BtlActChr *chr, s32 amount);
extern void BtlMember_AddKi(BtlActChr *chr, s32 amount);
extern s32 BtlMember_HasKi(BtlActChr *chr, s32 amount);
extern void BtlMember_SpendKi(BtlActChr *chr, s32 amount, s32 arg);
extern void BtlMember_AddBlast(BtlActChr *chr, s32 amount);
extern void BtlMember_SubMaxPower(BtlActChr *chr, s32 amount);
extern s32 BtlMember_IsKiEmpty(BtlActChr *chr);
extern s32 BtlMember_IsMaxPowerEmpty(BtlActChr *chr);
extern s32 BtlMember_HasAbility(BtlActChr *chr, s32 ability);
extern s32 BtlMember_HasAbilityOf(BtlActChr *chr, s32 member, s32 ability);
extern void BtlChar_SetFxBit(BtlActChr *chr, s32 bit);

extern s32 BtlChars_IsTimeStopped(void);
extern void BtlChar_ApplyRootYaw(BtlActChr *chr);
extern void BtlCharSnd_PlayCommon(BtlActChr *chr, s32 sound);
extern void BtlChar_SetStage(BtlActChr *chr, s32 stage);
extern void BtlChar_ClearFlagRange(BtlActChr *chr, s32 first, s32 last);
extern s32 BtlChar_TestPrevFlag(BtlActChr *chr, s32 bit);
extern void BtlOpp_GetDelta(BtlActChr *chr, Vec4 *out);
extern f32 BtlOpp_GetDistanceXZ(BtlActChr *chr);
extern s32 BtlOpp_GetParamByte2(BtlActChr *chr);
extern s32 BtlOpp_GetPlayer(BtlActChr *chr);
extern void BtlOpp_GetNodePos(BtlActChr *chr, s32 node, Vec4 *out);
extern void BtlMove_SetHeading(BtlActChr *chr, f32 a, f32 b);
extern void BtlMove_Step(BtlActChr *chr, s32 a, s32 b, s32 c, f32 x, f32 y);
extern void BtlMove_ApplyGravity(BtlActChr *chr);
extern void BtlMove_SetLeanX(BtlActChr *chr, f32 speed);
extern void BtlMove_ApplyImpulse(BtlActChr *chr);
extern void BtlMove_UpdateHoverOffset(BtlActChr *chr);
extern void BtlMove_UpdateDefenseTimers(BtlActChr *chr);

extern void BtlSkill_UpdateTimers(BtlActChr *chr);
extern void BtlDecide_QueueAttack(BtlActChr *chr, s32 attack);
extern s32 BtlAct_QueueReaction(BtlActChr *chr, s32 arg);
extern s32 BtlAct_CheckStoryForced(BtlActChr *chr);
extern s32 BtlAct_GetEvasionAttack(BtlActChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetGroundY(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern u32 BtlParam_GetFlags(BtlActChr *chr);
extern u32 BtlParam_GetFlags2(BtlActChr *chr);
extern u32 BtlParam_GetFlags3(BtlActChr *chr);
extern s32 BtlParam_GetUnk2(BtlActChr *chr);
extern s32 BtlParam_GetKiRegenLimit(BtlActChr *chr);
extern s32 BtlParam_GetGaugeB(BtlActChr *chr);
extern s32 BtlParam_GetKiRegenRate(BtlActChr *chr);
extern s32 BtlParam_GetKiRecoverRate(BtlActChr *chr);
extern s32 BtlParam_GetBlastGainRate(BtlActChr *chr);
extern s32 BtlParam_GetMaxPowerDrain(BtlActChr *chr);
extern f32 BtlParam_GetGauge99CTime(BtlActChr *chr);
extern s32 BtlParam_GetDashSound(BtlActChr *chr);
extern s32 BtlParam_GetChargeLoopSound(BtlActChr *chr);
extern s32 BtlParam_GetMaxPowerSound(BtlActChr *chr);
extern f32 BtlMoveParam_GetSpeed(BtlActChr *chr, s32 arg);
extern f32 BtlStage_GetTop(void);
extern f32 BtlStage_GetBottom(void);
extern s32 BtlObjAnim_QueryEvent(void *obj, u64 a, s32 b, s32 c);
extern void BtlObj_SetColorMode(void *obj, s32 a, s32 b);
extern void BtlObj_AddPush(void *obj, Vec4 *v, f32 arg);
extern void BtlObj_AddSway(void *obj, f32 a, f32 b);

extern BtlActRoster * __ptr32 __uptr gBtlChars;
extern BtlActHandler gBtlActHandlers[0x13C];


void BtlAct_Request(BtlActChr *chr, s32 id) {
    if (id != -1) {
        chr->act.request = id;
    }
}


void BtlAct_SetQueue(BtlActChr *chr, u32 slot, s32 id) {
    s32 i;

    if (slot < 4 && id != -1) {
        chr->act.queue[slot] = id;
        for (i = slot + 1; i < 4; i++) {
            chr->act.queue[i] = -1;
        }
    }
}


void BtlAct_ClearQueue(BtlActChr *chr) {
    s32 i;

    for (i = 0; i < 4; i++) {
        chr->act.queue[i] = -1;
    }
}


s32 BtlAct_HasQueued(BtlActChr *chr) {
    return chr->act.queue[0] != -1;
}


s32 BtlAct_GetCurrent(BtlActChr *chr) {
    return chr->act.current;
}


s32 BtlAct_GetRequested(BtlActChr *chr) {
    return chr->act.request;
}


s32 BtlAct_GetPrev(BtlActChr *chr) {
    return chr->act.prev;
}


s32 BtlAct_GetQueued(BtlActChr *chr) {
    return chr->act.queue[0];
}


void BtlAct_PopQueue(BtlActChr *chr) {
    s32 i;

    for (i = 0; i < 3; i++) {
        chr->act.queue[i] = chr->act.queue[i + 1];
    }
    chr->act.queue[3] = -1;
}


s32 BtlAct_IsTechniqueId(s32 id) {
    if ((u32)(id - 0x106) < 0x2D) {
        return 1;
    }
    return id == 0x105;
}


s32 BtlAct_GetIdClass(BtlActChr *chr, s32 id) {
    if (id == 0x105) {
        return 4;
    }
    if ((u32)(id - 0xFD) < 6) {
        return (id - 0xFD) % 2;
    }
    if ((u32)(id - 0x106) < 0x36) {
        return (id - 0x106) % 3 + 2;
    }
    return -1;
}


s32 BtlAct_GetCurrentClass(BtlActChr *chr) {
    return ({ __auto_type __r2l1 = (BtlAct_GetCurrent(chr)); __auto_type __r2l2 = (chr); BtlAct_GetIdClass(__r2l2, __r2l1); });
}


s32 BtlAct_GetPrevClass(BtlActChr *chr) {
    return ({ __auto_type __r2l3 = (BtlAct_GetPrev(chr)); __auto_type __r2l4 = (chr); BtlAct_GetIdClass(__r2l4, __r2l3); });
}


s32 BtlAct_GetMotionLevel(BtlActChr *chr, s32 motion) {
    if ((u32)(motion - 0x11C) < 5) {
        return motion - 0x11C;
    }
    if ((u32)(motion - 0x13E) < 5) {
        return motion - 0x13E;
    }
    if ((u32)(motion - 0x160) < 5) {
        return motion - 0x160;
    }
    if ((u32)(motion - 0x121) < 5) {
        return motion - 0x121;
    }
    if ((u32)(motion - 0x143) < 5) {
        return motion - 0x143;
    }
    if ((u32)(motion - 0x165) < 5) {
        return motion - 0x165;
    }
    return 0;
}


f32 BtlAct_GetGroundY(BtlActChr *chr) {
    return BtlChar_GetPos(chr)->groundY;
}


f32 BtlAct_GetHeight(BtlActChr *chr) {
    f32 ground = BtlAct_GetGroundY(chr);

    return ground - BtlChar_GetPos(chr)->pos.y;
}


f32 BtlAct_GetHeightRatio(BtlActChr *chr) {
    f32 half;
    f32 top;
    f32 bottom;
    f32 ground;

    BtlActPose * __ptr32 __uptr pose;
    f32 y;

    half = BtlCharApi_GetHeight(chr->objId);
    top = BtlStage_GetTop() + half * 0x800000p-24f;
    bottom = BtlStage_GetBottom() + half * 0x800000p-24f;
    ground = BtlAct_GetGroundY(chr);
    pose = BtlChar_GetPos(chr);
    y = pose->pos.y;
    if (bottom < ground) {
        ground = bottom;
    }
    return (ground - y) / (ground - top);
}


f32 BtlAct_GetFramesToGround(BtlActChr *chr) {
    f32 fall;
    f32 height;

    if (BtlChar_TestFlag(chr, 0xF)) {
        return 0x0p0f;
    }
    fall = BtlChar_GetPos(chr)->unk44;
    if (fall < 0x83126ep-33f) {
        return 0xf42400p-4f;
    }
    height = BtlAct_GetHeight(chr);
    if (height < 0x0p0f) {
        return 0x0p0f;
    }
    return height / fall;
}


f32 BtlAct_GetRotYRelCam(BtlActChr *chr) {
    return BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y - chr->camYaw);
}


f32 BtlAct_GetFacingRelCam(BtlActChr *chr) {
    return BtlUtil_WrapAngle(BtlChar_GetPos(chr)->facing - chr->camYaw);
}


f32 BtlAct_GetVelDirRelCam(BtlActChr *chr) {
    BtlActPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    return BtlUtil_WrapAngle(Port_atan2f(pose->vel.x, pose->vel.z) - chr->camYaw);
}


f32 BtlAct_ScaleSpeedByApproach(BtlActChr *chr, f32 speed, f32 range) {
    Vec4 to;
    Vec4 dir;
    f32 dist;
    f32 along;

    if (!BtlChar_TestFlag(chr, 5)) {
        return speed;
    }
    BtlOpp_GetDelta(chr, &to);
    to.y = 0x0p0f;
    dist = Vec3_Length(&to);
    if (dist < 0xa3d70ap-30f) {
        dist = 0xa3d70ap-30f;
    }
    if (dist < range) {
        ({ __auto_type __r2l5 = (&BtlChar_GetPos(chr)->vel); __auto_type __r2l6 = (&dir); Vec3_Normalize(__r2l6, __r2l5); });
        dir.y = 0x0p0f;
        along = __builtin_fabsf(Vec3_Dot(&dir, &to) / dist);
        speed = speed * along + speed * (0x800000p-23f - along) * (dist / range);
    }
    return speed;
}


f32 BtlAct_ScaleSpeedByDist(BtlActChr *chr, f32 speed, f32 range, f32 frames) {
    f32 limit;
    f32 travel;
    f32 scale;

    if (!BtlChar_TestFlag(chr, 5)) {
        return speed;
    }
    travel = speed * frames;
    limit = range * BtlOpp_GetDistanceXZ(chr);
    scale = 0x800000p-23f;
    if (limit < travel && 0xa3d70ap-30f < travel) {
        scale = limit / travel;
    }
    return speed * scale;
}


void BtlAct_SetPitchMotion(BtlActChr *chr, s32 motionUp, s32 motionDown, s32 recalc) {
    Vec4 own;
    Vec4 other;
    Vec4 dir;
    f32 len;
    f32 t;

    if (!BtlChar_TestFlag(chr, 5)) {
        chr->pitch = 0x0p0f;
        return;
    }
    if (recalc) {
        BtlCharApi_GetNodePos(chr->objId, 0x11, &own);
        BtlOpp_GetNodePos(chr, 0x11, &other);
        Vec4_Sub(&dir, &other, &own);
        len = Vec3_Length(&dir);
        if (0xd1b717p-37f < len) {
            Vec4_Scale(&dir, &dir, 0x800000p-23f / len);
        }
        dir.y = BtlUtil_ClampF(dir.y, (-0x800000p-23f), 0x800000p-23f);
        chr->pitch = -Mathf_Asin(dir.y);
    }
    t = chr->pitch / 0xc90fdap-24f;
    if (t < (-0x800000p-23f)) {
        t = (-0x800000p-23f);
    }
    if (0x800000p-23f < t) {
        t = 0x800000p-23f;
    }
    if (t < 0x0p0f) {
        BtlAnim_SetUnkC8C(chr, -t);
        BtlAnim_PlaySub(chr, motionDown);
    } else {
        BtlAnim_SetUnkC8C(chr, t);
        BtlAnim_PlaySub(chr, motionUp);
    }
}


s32 BtlAct_IsAirMotion(BtlActChr *chr, s32 useSaved) {
    if (BtlChar_TestFlag(chr, 0x35)) {
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x36)) {
        return 0;
    }
    if (useSaved && chr->unkFB0 != 1) {
        return chr->unkFBC;
    }
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x8000) {
        return 1;
    }
    return 0;
}


void BtlAct_PrepareSwitch(BtlActChr *chr) {
    chr->switchMember = BtlMember_GetSwitchTarget(chr);
    chr->switchChara = BtlMember_Get(chr, chr->switchMember)->chara;
    chr->switchCostume = BtlMember_Get(chr, chr->switchMember)->costume;
    chr->switchUnk20 = BtlMember_GetGauge(chr, chr->switchMember)->unk20;
    if (BtlMember_GetGauge(chr, chr->switchMember)->unk30 != 0) {
        chr->unkCE8 = 0x56;
        chr->unkCEC = 0x56;
        chr->unkCF0 = 0x56;
    } else {
        chr->unkCE8 = chr->switchChara;
        chr->unkCEC = chr->switchChara;
        chr->unkCF0 = chr->switchChara;
    }
}


void BtlAct_PushAngle(BtlActChr *chr, f32 angle, f32 speed, f32 arg) {
    Vec4 v;

    v.x = Mathf_Sin(angle) * speed;
    v.y = 0x0p0f;
    v.z = Mathf_Cos(angle) * speed;
    v.w = 0x0p0f;
    ({ __auto_type __r2l7 = (arg); __auto_type __r2l8 = (&v); __auto_type __r2l9 = (BtlChar_GetObj(chr)); BtlObj_AddPush(__r2l9, __r2l8, __r2l7); });
}


void BtlAct_PushDir(BtlActChr *chr, Vec4 *dir, f32 speed, f32 arg) {
    Vec4 v;
    f32 len;

    len = Vec3_Length(dir);
    if (!(len < 0xd1b717p-37f)) {
        Vec4_Scale(&v, dir, 0x800000p-23f / len);
        Vec4_Scale(&v, &v, speed);
        ({ __auto_type __r2l10 = (arg); __auto_type __r2l11 = (&v); __auto_type __r2l12 = (BtlChar_GetObj(chr)); BtlObj_AddPush(__r2l12, __r2l11, __r2l10); });
    }
}


void BtlAct_SetObjUnk(BtlActChr *chr, f32 a, f32 b) {
    ({ __auto_type __r2l13 = (b); __auto_type __r2l14 = (a); __auto_type __r2l15 = (BtlChar_GetObj(chr)); BtlObj_AddSway(__r2l15, __r2l14, __r2l13); });
}


s32 BtlAct_IsAttackId(s32 id) {
    return (u32)(id - 0x70) < 0x3E;
}


static inline BtlActAttackRec *BtlAct_GetAttackRec(s32 attack) {
    return &gBtlChars->attackTbl[attack];
}

static inline s32 BtlAct_TestSkillLo(BtlActChr *chr, s32 bit) {
    return BtlParam_GetFlags2(chr) & (1 << bit);
}

static inline s32 BtlAct_TestSkillHi(BtlActChr *chr, s32 bit) {
    return BtlParam_GetFlags3(chr) & (1 << bit);
}

s32 BtlAct_TestAttackSkill(BtlActChr *chr, s32 attack) {
    s32 bit = BtlAct_GetAttackRec(attack)->needSkill;

    if (bit >= 0) {
        if ((u32)bit >= 0x20) {
            if (BtlAct_TestSkillHi(chr, bit - 0x20)) {
                return 1;
            }
        } else if (BtlAct_TestSkillLo(chr, bit)) {
            return 1;
        }
        return 0;
    }
    return 1;
}


void BtlAct_PrepareAttack(BtlActChr *chr, s32 id) {
    BtlActAttackRec * __ptr32 __uptr rec;
    s32 i;
    f32 v;

    if (BtlAct_IsAttackId(id)) {
        rec = BtlAct_GetAttackRec(id - 0x70);
        if (rec->parts >= 2) {
            chr->nextAttack.motion = rec->motion;
            chr->nextAttack.motion2 = rec->motion + 2;
        } else {
            chr->nextAttack.motion = rec->motion;
            chr->nextAttack.motion2 = -1;
        }
        chr->nextAttack.parts = BtlUtil_Max(rec->parts, 1);
        chr->nextAttack.flags = rec->flags;
        chr->nextAttack.unk1C = rec->unk0 * 0xa00000p-20f * 0x97b425p-30f;
        chr->nextAttack.unk9 = rec->unk1;
        if (rec->unkC > 0) {
            v = rec->unkC * 0xccccccp-27f;
        } else {
            v = 0x800000p-23f;
        }
        chr->nextAttack.unk10 = v;
        chr->nextAttack.unk14 = rec->unk8;
        chr->nextAttack.unk18 = 0x0p0f;
        chr->nextAttack.unk20 = 0;



        if (rec->cutAlt < 0) {
            chr->nextAttack.cut = rec->cut;
        } else {
            if (rec->flags & 0x20) {
                if (chr->camSide < chr->nextAttack.unk18) {
                    chr->nextAttack.cut = rec->cut;
                } else {
                    chr->nextAttack.cut = rec->cutAlt;
                }
            } else {
                chr->nextAttack.cut = BtlChar_FrameMod(2) ? rec->cut : rec->cutAlt;
            }
        }
        if (BtlChar_TestFlag(chr, 6) && !BtlChar_TestMemberUnk70(chr)) {
            for (i = 0; i < 2; i++) {
                if (BtlAct_TestAttackSkill(chr, rec->followAlt[i])) {
                    chr->nextAttack.follow[i] = rec->followAlt[i];
                } else {
                    chr->nextAttack.follow[i] = rec->follow[i];
                }
            }
            chr->attackId = id;
        } else {
            for (i = 0; i < 2; i++) {
                chr->nextAttack.follow[i] = rec->follow[i];
            }
            chr->attackId = id;
        }
    }
}


void BtlAct_ResetAttack(BtlActChr *chr) {
    s32 i;
    chr->nextAttack.motion = -1;
    chr->nextAttack.motion2 = -1;
    chr->nextAttack.parts = 0;
    chr->nextAttack.flags = 0;
    chr->nextAttack.unk1C = 0x0p0f;
    chr->nextAttack.unk9 = 0;
    chr->nextAttack.unk10 = 0x800000p-23f;
    chr->nextAttack.unk14 = 0x800000p-23f;
    chr->nextAttack.unk18 = 0xf00000p-20f;
    chr->nextAttack.unk20 = 0;
    chr->nextAttack.cut = -1;
    for (i = 0; i < 2; i++) {
        chr->nextAttack.follow[i] = -1;
    }
}


void BtlAct_LatchAttack(BtlActChr *chr) {
    chr->attack = chr->nextAttack;
}


s32 BtlAct_TestPoweredSkill(BtlActChr *chr, u32 mask) {
    if (BtlChar_TestFlag(chr, 6)) {
        return (BtlParam_GetFlags3(chr) & mask) != 0;
    }
    return 0;
}


void BtlAct_SetFormCurrent(BtlActChr *chr) {
    chr->form.unk0 = -1;
    chr->form.chara = BtlMember_GetActive(chr)->chara;
    chr->form.costume = BtlMember_GetActive(chr)->costume;
    chr->form.unk14 = 1;
    chr->form.unkC = 0;
    chr->form.unk10 = 0;
    chr->form.unk24 = -1;
    chr->form.unk2C = -1;
    chr->form.unk28 = 0;
    chr->form.unk18 = -1;
    chr->form.unk1C = -1;
    chr->form.unk20 = -1;
}


void BtlAct_SetFormRandom(BtlActChr *chr) {

    {extern int Port_BodyChangeForm(void*);if(Port_BodyChangeForm(chr))return;}

    s32 forms[6][2] = { { 1, 0 }, { 0xD, 2 }, { 0x19, 1 }, { 0x1D, 1 }, { 0x18, 0 }, { 0x59, 0 } };
    s32 i = BtlChar_FrameMod(6);

    chr->form.chara = forms[i][0];
    chr->form.costume = forms[i][1];
    chr->form.unk0 = -1;
    chr->form.unkC = 0;
    chr->form.unk10 = 0;
    chr->form.unk24 = -1;
    chr->form.unk2C = -1;
    chr->form.unk28 = 0;
    chr->form.unk14 = 0;
    chr->form.unk18 = -1;
    chr->form.unk1C = -1;
    chr->form.unk20 = -1;
}


void BtlAct_CountAndMarkOpponent(BtlActChr *chr) {
    chr->unkE50++;
    BtlChar_Get(BtlOpp_GetPlayer(chr))->unkD4C = 1;
}


void BtlAct_EndFlag98(BtlActChr *chr) {
    void * __ptr32 __uptr obj;

    if (BtlChar_TestFlag(chr, 0x98)) {
        obj = BtlChar_GetObj(chr);
        BtlChar_ClearFlag(chr, 0x98);
        BtlObj_SetColorMode(obj, 2, 0);
        BtlStat_EndKind4(chr);
    }
}


void BtlAct_ApplyFlag94(BtlActChr *chr) {
    if (BtlChar_TestFlag(chr, 0x94)) {
        BtlMove_SetHeading(chr, chr->unkFD0, chr->unkFD4);
    }
}







extern s32 BtlAct_GetCurrent_(BtlActChr *chr) __asm__("BtlAct_GetCurrent");
extern s32 BtlAct_GetRequested_(BtlActChr *chr) __asm__("BtlAct_GetRequested");
extern s32 BtlAct_GetPrev_(BtlActChr *chr) __asm__("BtlAct_GetPrev");
extern s32 BtlAct_GetQueued_(BtlActChr *chr) __asm__("BtlAct_GetQueued");
extern void BtlAct_PopQueue_(BtlActChr *chr) __asm__("BtlAct_PopQueue");
extern s32 BtlAct_IsTechniqueId_(s32 id) __asm__("BtlAct_IsTechniqueId");
extern s32 BtlAct_GetCurrentClass_(BtlActChr *chr) __asm__("BtlAct_GetCurrentClass");
extern f32 BtlAct_GetHeight_(BtlActChr *chr) __asm__("BtlAct_GetHeight");

extern s32 BtlChar_SetFlagRet(BtlActChr *chr, s32 bit) __asm__("BtlChar_SetFlag");







void BtlAct_CheckForced(BtlActChr *chr) {
    BtlActState * __ptr32 __uptr act = &chr->act;




    {extern s32 Port_StorySceneActorShown(s32 actor);
     if(act->current!=4 && Port_StorySceneActorShown(chr->player) && BtlChar_TestFlag(chr,0xFA)){
         BtlAct_Request(chr,4);return;
     }}

    if (chr->holdAction != 0) {
        return;
    }
    if (act->current == 0) {
        BtlAct_Request(chr, 0xB);
    }
    if (BtlChar_IsFree(chr)) {
        if (BtlChar_TestFlag(chr, 0x74)) {
            BtlAct_Request(chr, 0x21);
        }
        if (BtlChar_TestFlag(chr, 0x75)) {
            BtlAct_Request(chr, 0x22);
        }
        if (BtlChar_TestFlag(chr, 0x76)) {
            BtlAct_Request(chr, 0x20);
        }
        if (BtlChar_TestFlag(chr, 0x77)) {
            ({ __auto_type __r2l16 = (BtlChar_IsStage4Or27() ? 0x7A : 0x79); __auto_type __r2l17 = (chr); BtlDecide_QueueAttack(__r2l17, __r2l16); });
            ({ __auto_type __r2l18 = (BtlAct_GetQueued_(chr)); __auto_type __r2l19 = (chr); BtlAct_Request(__r2l19, __r2l18); });
        }
    }
    if (BtlChar_TestFlag(chr, 0x7C)) {
        ({ __auto_type __r2l20 = (BtlAct_GetEvasionAttack(chr)); __auto_type __r2l21 = (chr); BtlDecide_QueueAttack(__r2l21, __r2l20); });
        ({ __auto_type __r2l22 = (BtlAct_GetQueued_(chr)); __auto_type __r2l23 = (chr); BtlAct_Request(__r2l23, __r2l22); });
    }
    if (BtlChar_TestFlag(chr, 0x6D)) {
        BtlAct_Request(chr, 0xC9);
    }
    if (BtlChar_TestFlag(chr, 0x6F)) {
        BtlAct_Request(chr, 0xCA);
    }
    if (BtlChar_TestFlag(chr, 0x68) || BtlChar_TestFlag(chr, 0x69) || BtlChar_TestFlag(chr, 0x6A)) {
        BtlAct_Request(chr, 0x38);
    }
    if (BtlChar_TestFlag(chr, 0x7B)) {
        BtlAct_Request(chr, 0x39);
    }
    if (BtlChar_TestFlag(chr, 0x6B)) {
        if (BtlParam_GetFlags(chr) & 2) {
            BtlAct_Request(chr, 0x3D);
        } else {
            BtlAct_Request(chr, 0x3B);
        }
    }
    if (BtlChar_TestFlag(chr, 0x79)) {
        BtlAct_Request(chr, 0xBD);
    }
    if (BtlAct_QueueReaction(chr, chr->unkFB0)) {
        ({ __auto_type __r2l24 = (BtlAct_GetQueued_(chr)); __auto_type __r2l25 = (chr); BtlAct_Request(__r2l25, __r2l24); });
    }
    if (BtlChar_TestFlag(chr, 0x7F)) {
        BtlAct_Request(chr, 0xBE);
    }
    if (BtlChar_TestFlag(chr, 0x61)) {
        BtlAct_Request(chr, 0xFA);
    }
    if (BtlChar_TestFlag(chr, 0x62)) {
        BtlAct_Request(chr, 0xFB);
    }
    if (BtlChar_TestFlag(chr, 0xAA)) {
        ({ __auto_type __r2l26 = (BtlAct_GetCurrentClass_(chr) + 0x12E); __auto_type __r2l27 = (chr); BtlAct_Request(__r2l27, __r2l26); });
    }
    if (BtlChar_TestFlag(chr, 0xAB)) {
        BtlChar_ClearFlag(chr, 0xAB);
        BtlAct_Request(chr, 0x104);
    }
    if (BtlChar_TestFlag(chr, 0x7D)) {
        BtlAct_Request(chr, 0x41);
    }
    if (BtlChar_TestFlag(chr, 0x7E)) {
        BtlAct_Request(chr, 0x45);
    }
    if (BtlChar_TestFlag(chr, 0x139)) {
        BtlChar_ClearFlag(chr, 0x139);
        BtlAct_Request(chr, 0xB);
    }
    if (BtlChar_TestFlag(chr, 0x13A)) {
        BtlChar_ClearFlag(chr, 0x13A);
        BtlAct_Request(chr, 0xD8);
    }
    if (BtlChar_TestFlag(chr, 0xEF)) {
        BtlAct_Request(chr, 1);
    }
    if (BtlChar_TestFlag(chr, 0xF1)) {
        BtlAct_Request(chr, 2);
    }
    if (BtlChar_TestFlag(chr, 0xF2)) {
        BtlAct_Request(chr, 3);
    }
    if (BtlAct_CheckStoryForced(chr)) {
        ({ __auto_type __r2l28 = (BtlAct_GetQueued_(chr)); __auto_type __r2l29 = (chr); BtlAct_Request(__r2l29, __r2l28); });
    }
}


typedef struct BtlActObj {
                u8 unk0[0xA40];
                u32 flags;
} BtlActObj;






void BtlAct_UpdateGauges(BtlActChr *chr) {
    s32 tick = 0;
    u32 mflags = BtlAnim_GetFlags(BtlAnim_GetId(chr));
    s32 amount;
    s32 floor;
    s32 i;
    BtlActMember * __ptr32 __uptr member;
    BtlActVitals * __ptr32 __uptr v;
    s32 cap;

    if (BtlChars_IsTimeStopped()) {
        return;
    }
    if (!BtlChar_TestFlag(chr, 3)) {
        return;
    }
    if (BtlChar_TestFlag(chr, 0x125)) {
        return;
    }
    if (BtlChar_TestFlag(chr, 0x126)) {
        return;
    }
    if (BtlChar_TestFlag(chr, 0x128)) {
        return;
    }
    if (!BtlChar_TestFlag(chr, 0xBB)) {
        amount = BtlParam_GetMaxPowerDrain(chr);
        if (BtlChar_TestFlag(chr, 0xBC)) {
            amount *= 3;
        } else if (BtlChar_TestFlag(chr, 0xBD)) {
            amount *= 2;
        } else if (BtlMember_HasAbility(chr, 0x42)) {
            amount *= 2;
        } else if (BtlMember_HasAbility(chr, 0x41)) {
            amount = amount * 2 / 3;
        }
        BtlMember_SubMaxPower(chr, amount);
        if (BtlMember_IsMaxPowerEmpty(chr)) {
            BtlChar_ClearFlag(chr, 6);
            BtlStat_EndKind3(chr);
        }
    }
    if (BtlChar_TestFlag(chr, 0x98) && !BtlChar_TestFlag(chr, 0x99) && !BtlCharApi_IsInTechnique(chr->objId)) {
        BtlMember_SpendKi(chr, chr->unkE10, 0);
        if (BtlMember_IsKiEmpty(chr)) {
            BtlAct_EndFlag98(chr);
        }
    }
    if (BtlChar_IsDead(chr)) {
        return;
    }
    if (++chr->secTimer >= 30) {
        chr->secTimer = 0;
        tick = 1;
    }
    if (mflags & 0x10000) {
        if (BtlChar_TestFlag(chr, 0xBE)) {
            amount = BtlParam_GetKiRecoverRate(chr);
            BtlChar_SetFlag(chr, 0xE7);
            if (BtlInput_IsPressed(chr, 0x100000)) {
                amount *= 4;
            }
            BtlMember_AddKi(chr, amount);
            if (({ __auto_type __r2l30 = (BtlParam_GetGaugeB(chr)); __auto_type __r2l31 = (chr); BtlMember_HasKi(__r2l31, __r2l30); })) {
                BtlChar_ClearFlag(chr, 0xBE);
            }
        } else if (!BtlChar_TestFlag(chr, 0x98)) {
            if (!UiPause17(chr->player) && !({ __auto_type __r2l32 = (BtlParam_GetKiRegenLimit(chr)); __auto_type __r2l33 = (chr); BtlMember_HasKi(__r2l33, __r2l32); })) {
                ({ __auto_type __r2l34 = (BtlParam_GetKiRegenRate(chr)); __auto_type __r2l35 = (chr); BtlMember_AddKi(__r2l35, __r2l34); });
            }
            if (Battle_GetMode() == 5 || Battle_GetMode() == 6) {
                BtlMember_AddKi(chr, 1000);
            }
            if (tick) {
                if (BtlMember_HasAbility(chr, 0x78)) {
                    BtlMember_AddKi(chr, 20000);
                } else if (BtlMember_HasAbility(chr, 0x1F)) {
                    BtlMember_AddKi(chr, 900);
                } else if (BtlMember_HasAbility(chr, 0x1E)) {
                    BtlMember_AddKi(chr, 600);
                }
                if (BtlMember_HasAbility(chr, 0x57)) {
                    BtlMember_AddKi(chr, 300);
                }
                if (BtlChar_TestFlag(chr, 0x11) && BtlMember_HasAbility(chr, 0x5C)) {
                    BtlMember_AddKi(chr, 900);
                }
            }
        }
    }
    if (mflags & 0x20000) {
        ({ __auto_type __r2l36 = (BtlParam_GetBlastGainRate(chr)); __auto_type __r2l37 = (chr); BtlMember_AddBlast(__r2l37, __r2l36); });
        if (Battle_GetMode() == 5 || Battle_GetMode() == 6) {
            BtlMember_AddBlast(chr, 0xD05);
        }
    }
    BtlStat_Update(chr);
    BtlSkill_UpdateTimers(chr);
    chr->unkD80 -= 400;
    floor = BtlAct_TestPoweredSkill(chr, 1) ? 50000 : 0;
    if (chr->unkE20 > 0) {
        if (floor < chr->unkE20) {
            floor = chr->unkE20;
        }
    }
    if (chr->unkD80 < floor) {
        chr->unkD80 = floor;
    }
    if (BattleSide_GetUnk200(chr->player)) {
        chr->unk99C += (s32)(0xc35000p-7f / (BtlParam_GetGauge99CTime(chr) * 0xf00000p-19f));
        if (Battle_GetMode() == 5 || Battle_GetMode() == 6) {
            chr->unk99C += 0x457;
        }
        if (chr->unk99C > 100000) {
            chr->unk99C = 100000;
        }
    }
    if (Battle_GetMode() == 5 || Battle_GetMode() == 6) {
        if (!BtlChar_TestFlag(chr, 0x95)) {
            BtlMember_AddHealth(chr, 200);
        }
    }
    if (tick) {
        if (BtlMember_HasAbility(chr, 0x1D)) {
            BtlMember_AddHealth(chr, 100);
        } else if (BtlMember_HasAbility(chr, 0x1C)) {
            BtlMember_AddHealth(chr, 50);
        }
        if (BtlChar_TestFlag(chr, 0x11) && BtlMember_HasAbility(chr, 0x5C)) {
            BtlMember_AddHealth(chr, 100);
        }

        for (i = 0; i < chr->memberCount; i++) {
            if (i != chr->active) {
                member = BtlMember_Get(chr, i);
                v = &member->vitals;
                if (member->present) {
                    if (v->hp > 0) {
                        cap = (v->hp + 9999) / 10000 * 10000;
                        v->hp = BtlUtil_Min(v->hp + 100, cap);
                        if (BtlMember_HasAbilityOf(chr, i, 0x5F)) {
                            v->hp = BtlUtil_Min(v->hp + 200, cap);
                        }
                        v->gaugeB = BtlUtil_Min(v->gaugeB + 1000, v->gaugeBMax);
                        if (BtlMember_HasAbilityOf(chr, i, 0x60)) {
                            v->gaugeB = BtlUtil_Min(v->gaugeB + 2000, v->gaugeBMax);
                        }
                    }
                }
            }
        }
    }
}






void BtlAct_UpdateTimers(BtlActChr *chr) {
    BtlActObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    u32 mflags = BtlAnim_GetFlags(BtlAnim_GetId(chr));
    BtlActPose * __ptr32 __uptr pose;
    s32 i;
    s32 dir;
    s32 kind;

    BtlMove_ApplyImpulse(chr);
    BtlMove_UpdateHoverOffset(chr);
    BtlMove_UpdateDefenseTimers(chr);
    if (BtlChar_TestFlag(chr, 0x8B)) {
        ({ __auto_type __r2l38 = (&chr->unkF30); __auto_type __r2l39 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l40 = (&BtlChar_GetPos(chr)->pos); Vec4_Add(__r2l40, __r2l39, __r2l38); });
    }
    if (BtlChars_IsTimeStopped()) {
        return;
    }
    if (!BtlChar_TestFlag(chr, 0x82)) {
        BtlChar_ClearFlag(chr, 0x8A);
    }
    if (!BtlChar_TestFlag(chr, 0x88)) {
        chr->unkD60 = 0;
        if (!(mflags & 2)) {
            BtlChar_ClearFlag(chr, 0x86);
        }
    }
    if (!BtlChar_TestFlag(chr, 0x89)) {
        chr->unkD68 = 0;
        chr->unkD70 = 0;
    }
    if (!BtlChar_TestFlag(chr, 0x95)) {
        chr->unkD40 = 0;
        chr->unkD44 = 0;
        if (chr->unkD48 > 0) {
            chr->unkD48--;
        }
        if (BtlChar_TestPrevFlag(chr, 0x95)) {
            s32 j;

            for (j = 0; j < 0x32; j++) {
                chr->unk1004[j] = 0;
            }
        }
    }
    for (i = 0; i < 0x32; i++) {
        if (chr->unk1036[i] < 100) {
            chr->unk1036[i]++;
        }
    }

    if (chr->unkFE0 > 0) {
        BtlChar_SetFxBit(chr, 0x1A);
        if (mflags & 0x10000) {
            chr->unkFE0--;
            BtlChar_SetSmallVibration(chr, 0xccccccp-27f);
            BtlChar_SetFlag(chr, 0xE7);
            if (BtlInput_IsPressed(chr, 0x100000)) {
                chr->unkFE0 -= 3;
                if (chr->unkFE0 < 0) {
                    chr->unkFE0 = 0;
                }
            }
        }
        if (BtlChar_IsDead(chr)) {
            chr->unkFE0 = 0;
        }
    }
    if (chr->unkFF8 > 0) {
        chr->unkFF8--;
        BtlChar_SetFlag(chr, 0x93);
        BtlChar_SetFlag(chr, 0x137);
        BtlChar_SetFlag(chr, 0x96);
    }
    chr->unkFFC = BtlUtil_Approach(chr->unkFFC, chr->unkFF8 * 2, 15);
    if (chr->unkFE8 > 0) {
        chr->unkFE8--;
        if (BtlChar_IsDead(chr)) {
            chr->unkFE8 = 0;
        }
    }
    if (chr->unkFE4 > 0) {
        chr->unkFE4--;
        BtlChar_SetFlag(chr, 0x96);
    }
    if (chr->unkDE4 > 0) {
        if (!(mflags & 4)) {
            chr->unkDE4--;
        }
    } else {
        chr->unkDE0 = 0;
    }
    if (!BtlCharApi_IsInTechnique(chr->objId)) {
        if (chr->unkE40 > 0) {
            chr->unkE40--;
        }
    }
    if (chr->unkFF0 > 0) {
        chr->unkFF0--;
        if (!BtlChar_TestFlag(chr, 0x13)) {
            chr->unkFF0 = 0;
        }
    }
    pose = BtlChar_GetPos(chr);
    switch (BtlAct_GetCurrent_(chr)) {
        case 0xF:
        case 0x3E:
        case 0x58:
        case 0xB0:
        case 0xB1:
            pose->unkAC = BtlUtil_MaxF(pose->unkAC, 0x800000p-23f);
            break;
        default:
            pose->unkAC = 0x800000p-23f;
            break;
    }
    if (!(mflags & 0x810)) {
        BtlChar_ClearFlag(chr, 0x1D);
        BtlChar_ClearFlag(chr, 0x1E);
    }

    if (BattleSide_GetUnk200(chr->player) && Battle_GetMode() != 1 && !BtlChar_TestFlag(chr, 0x134) &&
        BtlMember_CountAlive(chr) >= 3) {
        if (BtlInput_IsPressed(chr, 0x2000000)) {
            BtlMember_PrevSwitchTarget(chr);
            BtlChar_SetFlag(chr, 0xE4);
        }
        if (BtlInput_IsPressed(chr, 0x4000000)) {
            BtlMember_NextSwitchTarget(chr);
            BtlChar_SetFlag(chr, 0xE5);
        }
    }
    switch (BtlAct_GetCurrent_(chr)) {
        case 0x89:
        case 0x8A:
        case 0x8B:
        case 0x8C:
            if (BtlChar_TestFlag(chr, 8)) {
                chr->unkD88++;
            }
            break;
        case 0x2B:
        case 0x2D:
        case 0x2E:
            break;
        default:
            chr->unkD88 = 0;
            break;
    }
    kind = BtlOpp_GetParamByte2(chr);
    if (kind == 4) {
        if (BtlParam_GetUnk2(chr) == kind) {
            ({ __auto_type __r2l41 = (BtlAnim_GetObjRate(chr) * 0x800000p-22f); __auto_type __r2l42 = (chr); BtlAnim_SetObjRate(__r2l42, __r2l41); });
        } else {
            ({ __auto_type __r2l43 = (BtlAnim_GetObjRate(chr) * 0xc00000p-22f); __auto_type __r2l44 = (chr); BtlAnim_SetObjRate(__r2l44, __r2l43); });
        }
    }
    if (!BtlAct_IsTechniqueId_(BtlAct_GetCurrent_(chr))) {
        dir = -1;
        if (!BtlInput_IsHeld(chr, 0x10000)) {
            if (BtlInput_IsHeld(chr, 0x40000)) {
                dir = 2;
            } else if (BtlInput_IsHeld(chr, 0x80000)) {
                dir = 3;
            } else if (BtlInput_IsHeld(chr, 0x20000)) {
                dir = 4;
            }
        }
        chr->unk1590 = dir;
    }
    if (BtlChar_TestFlag(chr, 6) && BtlMember_HasAbility(chr, 0x42)) {
        BtlChar_SetFlag(chr, 0x57);
    }
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
        if (BtlMember_HasAbility(chr, 0x39)) {
            BtlChar_SetFlag(chr, 0x57);
        }
        if (BtlMember_GetActiveGauge(chr)->unk28 == 0) {
            chr->unk1000 = 0;
        } else if (!(BtlAnim_GetFlags(BtlAnim_GetPrevId(chr)) & 0x800)) {
            chr->unk1000 = 4;
        }
    } else {
        chr->unk1000 = 0;
    }
    if (BtlChar_IsDead(chr) && (obj->flags & 0x40000)) {
        BtlObj_SetColorMode(obj, 2, 0);
    }
    if (Battle_GetMode() == 1 && chr->unk1580 > 0) {
        chr->unk1580--;
        BtlChar_SetFlag(chr, 0x11E);
    }
    chr->actionFrame++;
}
# 1178 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c"
void BtlAct_Update(BtlActChr *chr) {
    BtlActState * __ptr32 __uptr act = &chr->act;
    BtlActHandler * __ptr32 __uptr tbl = gBtlActHandlers;

    BtlChar_SetStage(chr, 4);

    extern int Port_Case07ConsumeRelease(int, int);
    extern int Port_FighterObjId(int);
    if (({ __auto_type __r2l45 = (Port_FighterObjId(chr->player)); __auto_type __r2l46 = (chr->player); Port_Case07ConsumeRelease(__r2l46, __r2l45); }) ||
        Port_GrabInterrupted(chr->player)) {
        BtlAct_ClearQueue(chr);
        BtlAct_Request(chr, 0xB);
    } else

    if (tbl[act->current] != 0) {
        ((__typeof__(*(tbl[act->current])) *)(tbl[act->current]))(chr, 2);
    }
    {extern int DFRequest(int,int,int);act->request=DFRequest(chr->player,act->current,act->request);}
    BtlAct_CheckForced(chr);
    if (act->request != -1) {
        if (tbl[act->current] != 0) {
            ((__typeof__(*(tbl[act->current])) *)(tbl[act->current]))(chr, 3);
        }

        Port_GrabClearInterruption(chr->player);

        BtlChar_ApplyRootYaw(chr);
        act->current = act->request;
        act->request = -1;
        memset(chr->work, 0, sizeof(chr->work));
        chr->actionFrame = 0;
        chr->unkD78 = 0;
        chr->unkD7C = 0;
        chr->unkD84 = 0;
        chr->unkDEC = 0;
        if (!BtlChar_TestFlag(chr, 0xDD)) {
            ChrCam_EndCut(chr);
        }
        BtlAct_PopQueue_(chr);
        BtlChar_ClearFlagRange(chr, 0x81, 0x84);
        BtlChar_ClearFlagRange(chr, 0x5B, 0x5D);
        BtlChar_ClearFlagRange(chr, 0xDD, 0xDD);
        chr->unkF48 = 0;
        BtlChar_SetFlag(chr, 8);
        BtlAct_ApplyFlag94(chr);
        if (tbl[act->current] != 0) {
            ((__typeof__(*(tbl[act->current])) *)(tbl[act->current]))(chr, 0);
        }
    } else {
        BtlAnim_FlushRequest(chr);
        BtlAnim_FlushRequestKeep(chr);
        BtlAnim_FlushSubToMain(chr);
        BtlChar_ApplyRootYaw(chr);
    }
    BtlChar_SetStage(chr, 5);
    chr->holdAction = 0;
    if (gBtlActHandlers[act->current] != 0) {
        ((__typeof__(*(gBtlActHandlers[act->current])) *)(gBtlActHandlers[act->current]))(chr, 1);
    }
    BtlAct_UpdateGauges(chr);
    BtlAct_UpdateTimers(chr);
}


s32 BtlAct_Action01(BtlActChr *chr, s32 phase) {
    void * __ptr32 __uptr obj;
    f32 frameA;
    f32 frameB;
    f32 frame;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x180, 0x0p0f);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x180:
                BtlAnim_AdvanceThen(chr, 0x181, 0x0p0f, 0);
                break;
            case 0x181:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        obj = BtlChar_GetObj(chr);
        frameA = BtlObjAnim_QueryEvent(obj, 0x200, 0, 0);
        frameB = BtlObjAnim_QueryEvent(obj, 0x400, 0, 0);
        frame = BtlAnim_GetFrame(chr);
        if (0x0p0f <= frameA && frameA < frame && (frameB < 0x0p0f || frame < frameB)) {
            BtlChar_SetFxBit(chr, 7);
            ({ __auto_type __r2l47 = (BtlParam_GetChargeLoopSound(chr)); __auto_type __r2l48 = (chr); BtlCharSnd_PlayCommon(__r2l48, __r2l47); });
        }
        if (0x0p0f <= frameB && BtlAnim_PassedFrame(chr, frameB)) {
            BtlChar_SetFxBit(chr, 7);
            BtlChar_SetFxBit(chr, 0x41);
            ({ __auto_type __r2l49 = (BtlParam_GetMaxPowerSound(chr)); __auto_type __r2l50 = (chr); BtlCharSnd_PlayCommon(__r2l50, __r2l49); });
        }
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0xF0)) {
            BtlAct_Request(chr, 0xB);
        }
    }
}


s32 BtlAct_Action02(BtlActChr *chr, s32 phase) {
    BtlActObj * __ptr32 __uptr obj;

    if (phase == 0) {
        obj = BtlChar_GetObj(chr);
        BtlAnim_Play(chr, 0x182, 0x999999p-26f);
        BtlChar_SetFlag(chr, 0xF3);
        BtlChar_SetFlag(chr, 0x24);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        chr->unkFE0 = 0;
        if (obj->flags & 0x40000) {
            BtlObj_SetColorMode(obj, 2, 0);
        }
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x182:
                BtlAnim_AdvanceThen(chr, 0x183, 0x0p0f, 0);
                break;
            case 0x183:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
        }
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x125);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x12A);
        BtlChar_SetFxBit(chr, 0x3B);
    }
}


s32 BtlAct_Action03(BtlActChr *chr, s32 phase) {
    if (phase == 0) {
        BtlAnim_Play(chr, 0x184, 0x999999p-26f);
        BtlChar_SetFlag(chr, 0xF3);
        BtlChar_SetFlag(chr, 0x24);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        chr->unkFF8 = 0;
        chr->unkFFC = 0;
    }
    if (phase == 1) {
        BtlAnim_Advance(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x125);
        BtlChar_SetFlag(chr, 0xBB);
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x12A);
        BtlChar_SetFxBit(chr, 0x14);
        BtlChar_SetFxBit(chr, 0x3B);
    }
}





s32 BtlAct_Action04(BtlActChr *chr, s32 phase) {
    s32 motion;
    f32 blend;
    BtlActPose * __ptr32 __uptr pose;

    if (phase == 0) {
        motion = chr->unk1550;
        blend = chr->unk1554;
        if (BtlAct_GetPrev_(chr) != 4) {
            blend = 0x0p0f;
        }
        BtlAnim_Play(chr, motion, blend);
        BtlChar_GetPos(chr)->unk98 = 0x0p0f;
        BtlChar_GetPos(chr)->unk9C = 0x0p0f;
        BtlChar_SetFlag(chr, 0x29);
        BtlAct_EndFlag98(chr);
        BtlChar_ClearFlag(chr, 0xBE);
        chr->unkFE0 = 0;
        BtlChar_ClearFlag(chr, 0xFA);
    }
    if (phase == 1) {
        switch (chr->unk1558) {
            case 0:
                BtlAnim_Advance(chr, 0);
                break;
            case 1:
                BtlAnim_AdvanceLoop(chr, 0);
                break;
        }
        Vec4_SetZero(&BtlChar_GetPos(chr)->unk70);
        chr->holdAction = 1;
        BtlChar_SetFlag(chr, 0x3F);
        BtlChar_SetFlag(chr, 0x128);
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        if (BtlChar_TestFlag(chr, 0xFE)) {
            BtlChar_SetFxBit(chr, 0x13);
        }
        if (BtlChar_TestFlag(chr, 0xFF)) {
            BtlChar_SetFxBit(chr, 0x14);
        }
        if (BtlChar_TestFlag(chr, 0x100)) {
            BtlChar_SetFlag(chr, 0x30);
        }
        if (BtlChar_TestFlag(chr, 0x101)) {
            BtlChar_SetFxBit(chr, 7);
            ({ __auto_type __r2l51 = (BtlParam_GetChargeLoopSound(chr)); __auto_type __r2l52 = (chr); BtlCharSnd_PlayCommon(__r2l52, __r2l51); });
        }
        if (BtlChar_TestFlag(chr, 0x102)) {
            BtlChar_ClearFlag(chr, 0x102);
            BtlChar_ClearFlag(chr, 0x101);
            BtlChar_SetFxBit(chr, 7);
            BtlChar_SetFxBit(chr, 8);
            ({ __auto_type __r2l53 = (BtlParam_GetMaxPowerSound(chr)); __auto_type __r2l54 = (chr); BtlCharSnd_PlayCommon(__r2l54, __r2l53); });
        }
        if (0xa00000p-21f < BtlAct_GetHeight_(chr)) {
            BtlChar_SetFxBit(chr, 0x3A);
        } else {
            BtlChar_SetFxBit(chr, 0x3B);
        }
        chr->unk1580 = 3;
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0xFA)) {
            BtlAct_Request(chr, 4);
        }
        if (BtlChar_TestFlag(chr, 0xFB)) {
            if (BtlAnim_GetFlags(chr->unk1550) & 0x800) {
                BtlAct_Request(chr, 0xD8);
            } else {
                BtlAct_Request(chr, 0xB);
            }
            if (BtlAct_CheckStoryForced(chr)) {
                ({ __auto_type __r2l55 = (BtlAct_GetQueued_(chr)); __auto_type __r2l56 = (chr); BtlAct_Request(__r2l56, __r2l55); });
            }
        }
    }
    if (phase == 3) {
        if (BtlAct_GetRequested_(chr) != 4) {
            if (BtlAct_GetHeight_(chr) < 0xa00000p-21f) {
                BtlChar_SetHeldFlag(chr, 0xF);
                pose = BtlChar_GetPos(chr);
                pose->pos.y = BtlCharApi_GetGroundY(chr->objId);
                BtlChar_ClearFlag(chr, 0xE);
            } else {
                BtlChar_SetHeldFlag(chr, 0xE);
            }
            BtlChar_ClearFlag(chr, 0xFE);
            BtlChar_ClearFlag(chr, 0xFF);
            BtlChar_ClearFlag(chr, 0x101);
            BtlChar_ClearFlag(chr, 0x102);
            BtlChar_ClearFlag(chr, 0x100);
            return BtlChar_SetFlagRet(chr, 0x37);
        }
    }
}


s32 BtlAct_Action05(BtlActChr *chr, s32 phase) {
    f32 rate;
    s32 moving;
    s32 flag;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x18, 0x999999p-26f);
        BtlChar_PlayVoice(chr, 0x24);
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if (phase == 1) {
        rate = 0x0p0f;
        moving = 1;
        flag = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0x18:
                BtlAnim_AdvanceThen(chr, 0x19, 0xccccccp-26f, 0);
                rate = BtlAnim_GetProgress(chr);
                moving = 0;
                break;
            case 0x19:
                BtlAnim_AdvanceLoop(chr, 0);
                if (BtlAnim_IsNew(chr)) {
                    ({ __auto_type __r2l57 = (BtlParam_GetDashSound(chr)); __auto_type __r2l58 = (chr); BtlCharSnd_PlayCommon(__r2l58, __r2l57); });
                    BtlChar_SetFlag(chr, 0xD1);
                    if (BtlAct_GetHeight_(chr) < 0xa00000p-19f) {
                        BtlChar_SetFxBit(chr, 0x35);
                    }
                }
                rate = 0x800000p-23f;
                moving = 1;
                break;
            case 0x1A:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                    BtlChar_GetPos(chr)->unk98 = rate;
                }
                moving = 0;
                rate = 0x800000p-23f - BtlAnim_GetProgress(chr);
                flag = 0;
                break;
        }
        if (moving) {
            ({ __auto_type __r2l59 = (0x9c4000p-10f); __auto_type __r2l60 = (BtlMoveParam_GetSpeed(chr, 6)); __auto_type __r2l61 = (chr); BtlMove_Step(__r2l61, 2, 1, 3, __r2l60, __r2l59); });
            BtlMove_ApplyGravity(chr);
            BtlChar_SetFlag(chr, 9);
            BtlChar_SetFlag(chr, 0x50);
            BtlChar_SetFlag(chr, 0x51);
            BtlChar_SetFxBit(chr, 4);
            BtlChar_SetFxBit(chr, 9);
            BtlChar_SetFxBit(chr, 0x3A);
        } else {
            BtlMove_Step(chr, flag ? 2 : 6, 6, 7, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        ({ __auto_type __r2l62 = (BtlChar_GetPos(chr)->speed * rate); __auto_type __r2l63 = (chr); BtlMove_SetLeanX(__r2l63, __r2l62); });
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        switch (BtlAct_GetCurrent_(chr)) {
            case 5:
                BtlChar_SetFlag(chr, 0x47);
                break;
            case 6:
                BtlChar_SetFlag(chr, 0x48);
                break;
        }
    }
}
