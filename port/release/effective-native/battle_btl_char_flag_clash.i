# 1 "/src/src/battle/btl_char_flag_clash.c"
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
# 1 "/src/src/battle/btl_char_flag_clash.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 2 "/src/src/battle/btl_char_flag_clash.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 3 "/src/src/battle/btl_char_flag_clash.c" 2
# 1 "include/battle/btl_char_flag.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_flag.h" 2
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
# 6 "include/battle/btl_char_flag.h" 2
# 45 "include/battle/btl_char_flag.h"
typedef struct BtlFlagSound {
              s32 handle;
              s32 id;
              u8 kind;
} BtlFlagSound;

typedef struct BtlFlagSoundSet {
               BtlFlagSound slot[4];
               s32 next;
} BtlFlagSoundSet;


typedef struct BtlFlagSndParam {
                      f32 near;
                      f32 far;
                      s32 id;
                      s8 owner;
                      u8 kind;
} BtlFlagSndParam;


typedef struct BtlFlagSndReq {
               Vec4 pos;
               BtlFlagSndParam p;
} BtlFlagSndReq;

typedef struct BtlFlagSndReqList {
               BtlFlagSndReq req[4];
               s32 count;
} BtlFlagSndReqList;


typedef struct BtlClashA {
               s32 timer;
               s32 winner;
               s32 lead;
               f32 bias;
               Vec4 mid;
} BtlClashA;


typedef struct BtlClashB {
              s32 timer;
              s32 winner;
} BtlClashB;


typedef struct BtlClashC {
                      s32 level;
                      s32 count;
                      s32 path;
                      s32 point;
                      s32 hold;
                      s32 pick;
                      s32 prevPick;
} BtlClashC;


typedef struct BtlClashPath {
              s32 end;
              f32 * __ptr32 __uptr points;
              s32 first;
} BtlClashPath;


typedef struct BtlFlagBits {
                       u64 frame;
                       u8 once[8];
} BtlFlagBits;


typedef struct BtlFlagPose {
                      Vec4 pos;
                      Vec4 rot;
                      Vec4 unk20;
                      Vec4 unk30;
                      Vec4 vel;
                      u8 unk50[0x64 - 0x50];
                      f32 unk64;
                      u8 unk68[0x94 - 0x68];
                      f32 yaw;
} BtlFlagPose;


typedef struct BtlFlagChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x950 - 0x10];
                 s32 prevAction;
                 u8 unk954[0x964 - 0x954];
                 s32 unk964;
                 s32 unk968;
                 u8 unk96C[0xD88 - 0x96C];
                 s32 unkD88;
                 u8 unkD8C[0xE4C - 0xD8C];
                 s32 clashCountA;
                 s32 clashCountB;
                 u8 unkE54[0xE58 - 0xE54];
                 s32 unkE58;
                 u8 unkE5C[0xFB0 - 0xE5C];
                 s32 unkFB0;
                 u8 unkFB4[0x1084 - 0xFB4];
                 u8 stage;
                 u8 held[0x28];
                 u8 pulse[0x28];
                 u8 prevHeld[0x28];
                 u8 prevPulse[0x28];
                 u8 stamp[0x13D];
                 u8 unk1262[0x1538 - 0x1262];
                 BtlFlagBits bits;
                 u8 unk1548[0x15A0 - 0x1548];
                 Vec4 unk15A0;
                 u8 unk15B0[0x1600 - 0x15B0];
} BtlFlagChr;


typedef struct BtlFlagRoster {
               s32 count;
               BtlFlagChr * __ptr32 __uptr chars;
               BtlFlagSoundSet * __ptr32 __uptr sounds;
               BtlFlagSoundSet * __ptr32 __uptr loopSounds;
               u8 unk10[0x40 - 0x10];
               s32 clashState;
               u8 unk44[0x50 - 0x44];
               BtlClashA clashA;
               BtlClashB clashB;
               u8 unk78[0x7C - 0x78];
               BtlClashC clashC;
               u8 unk98[0xA0 - 0x98];
               BtlFlagSndReqList snd;
} BtlFlagRoster;


s32 BtlClash_BothInClashA(void);
void BtlClash_HoldClashA(s32 player);
s32 BtlClash_BothInActionFA(void);
void BtlClash_EndActionFA(s32 player);
s32 BtlClash_BothInActionFB(void);
s32 BtlClash_BothInActionFC(void);
void BtlClash_EndActionFC(s32 player);
void BtlClash_SetOrbitCut(s32 player, s32 type);
void BtlClash_SetMidCut(Vec4 *mid, f32 bias);
void BtlClash_SetPathCut(s32 n);
f32 BtlClash_CalcBias(s32 lead);
s32 BtlClash_UpdateA(s32 state);
s32 BtlClash_UpdateB(s32 state);
s32 BtlClash_UpdateC(s32 state);
void BtlClash_Update(void);


BtlFlagSoundSet *BtlCharSnd_GetSet(BtlFlagChr *chr);
BtlFlagSoundSet *BtlCharSnd_GetLoopSet(BtlFlagChr *chr);
s32 BtlCharSnd_IsLoopPlaying(s32 player, s32 kind, s32 id);
s32 BtlCharSnd_IsRequested(s32 owner, s32 kind, s32 id);
void BtlCharSnd_Request(Vec4 *pos, s32 owner, s32 kind, f32 near, f32 far, s32 id);
void BtlCharSnd_StoreHandle(BtlFlagSoundSet *set, s32 handle, s32 player, s32 kind, s32 id, s32 force);
void BtlCharSnd_StopUnrequestedLoops(BtlFlagChr *chr);
void BtlCharSnd_CalcVolPan(Vec4 *pos, s32 *vol, s32 *pan, f32 near, f32 far);
void BtlCharSnd_Init(void);
void BtlCharSnd_ClearRequests(void);
void BtlCharSnd_PlayRequests(void);
void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
void BtlCharSnd_PlayCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayCommonFar(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayBank8(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayOwn(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayStream(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayVoice(BtlFlagChr *chr, s32 line);
void BtlCharSnd_PlayTechSounds(BtlFlagChr *chr);
void BtlCharSnd_Stop(BtlFlagChr *chr, s32 kind, s32 id);
void BtlCharSnd_StopCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_StopOwn(BtlFlagChr *chr, s32 id);
s32 BtlCharSnd_GetBankMask(s32 kind);


void BtlChar_PromoteFlags(BtlFlagChr *chr, u8 stage);
void BtlChar_SetStage(BtlFlagChr *chr, u8 stage);
u32 BtlChar_GetStage(BtlFlagChr *chr);
void BtlChar_SetHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlagRange(BtlFlagChr *chr, u32 a, u32 b);
void BtlChar_ToggleHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_SetFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestPrevFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagRaised(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagDropped(BtlFlagChr *chr, u32 n);
void BtlChar_UpdateLockOn(BtlFlagChr *chr);
void BtlChars_UpdateSightFlag(void);
void BtlChar_SetOnceBit(BtlFlagChr *chr, s32 n);
s32 BtlChar_TestOnceBit(BtlFlagChr *chr, s32 n);
void BtlChar_SetFrameBits(BtlFlagChr *chr, u64 bits);
void BtlChar_RaiseFirstClash(BtlFlagChr *chr);


void BtlOpp_GetTargetPos(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapPos(BtlFlagChr *chr, Vec4 *out, s32 slot);
void BtlOpp_GetTargetRot(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapRot(BtlFlagChr *chr, Vec4 *out, s32 slot);
f32 BtlOpp_GetTargetYaw(BtlFlagChr *chr);
void BtlOpp_GetDelta(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetPoseVec30(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetVelocity(BtlFlagChr *chr, Vec4 *out);
f32 BtlOpp_GetDistance(BtlFlagChr *chr);
f32 BtlOpp_GetDistanceXZ(BtlFlagChr *chr);
f32 BtlOpp_GetGapXZ(BtlFlagChr *chr);
f32 BtlOpp_GetYaw(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromFacing(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromItsFacing(BtlFlagChr *chr);
f32 BtlOpp_GetPitch(BtlFlagChr *chr);
f32 BtlOpp_GetPitchAdjusted(BtlFlagChr *chr);
f32 BtlOpp_GetHalfHeightDiff(BtlFlagChr *chr);
f32 BtlOpp_GetRadius(BtlFlagChr *chr);
s32 BtlOpp_GetParamByte2(BtlFlagChr *chr);
f32 BtlOpp_GetHeight(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFFC(BtlFlagChr *chr);
s32 BtlOpp_GetParamWord0(BtlFlagChr *chr);
s32 BtlOpp_GetPlayer(BtlFlagChr *chr);
s32 BtlOpp_GetObjId(BtlFlagChr *chr);
void *BtlOpp_GetObj(BtlFlagChr *chr);
s32 BtlOpp_GetSeenAction(BtlFlagChr *chr);
s32 BtlOpp_GetSeenUnk964(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFF8(BtlFlagChr *chr);
void BtlOpp_GetUnk15A0(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetNodePos(BtlFlagChr *chr, s32 node, Vec4 *out);
void BtlOpp_GetObjVecFA0(BtlFlagChr *chr, Vec4 *out);
s32 BtlOpp_GetUnkD88(BtlFlagChr *chr);
f32 BtlOpp_GetClosingTime(BtlFlagChr *chr);
s32 BtlOpp_HasAbility(BtlFlagChr *chr, s32 arg);
f32 BtlOpp_GetUnk20F318(BtlFlagChr *chr);
s32 BtlOpp_GetClashCountB(BtlFlagChr *chr);
void BtlOpp_MirrorFlags(BtlFlagChr *chr);
# 4 "/src/src/battle/btl_char_flag_clash.c" 2
# 16 "/src/src/battle/btl_char_flag_clash.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Mathf_Asin(f32 x);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern BtlFlagChr *BtlChar_Get(s32 i);
extern BtlFlagPose *BtlChar_GetPos(BtlFlagChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern u32 BtlChar_Rand(void);
extern void BtlChar_PlayVoice(BtlFlagChr *chr, s32 kind);
extern s32 Battle_GetMode(void);
extern void ChrCam_SetCut(BtlFlagChr *chr, Vec4 *vecA, Vec4 *vecADelta, Vec4 *vecB, Vec4 *vecBDelta, Vec4 *vecC,
                          Vec4 *vecCDelta, s32 unk88, f32 valA, f32 valADelta, f32 valB, f32 valBDelta, f32 valC,
                          f32 valCDelta, s32 unk8C, s32 unk90, s32 unk94, s32 time, s32 flags);
extern void ChrCam_RequestCut(BtlFlagChr *chr, s32 arg1, s32 arg2);
extern void ChrCam_EndCut(BtlFlagChr *chr);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern s32 BtlAct_GetCurrent(BtlFlagChr *chr);
extern s32 BtlAct_GetCurrentClass(BtlFlagChr *chr);
extern void BtlAct_CountAndMarkOpponent(BtlFlagChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 EftStruggle_GetCamDist(s32 side, s32 type);
extern f32 EftStruggle_GetMidDist(void);
extern void EftStruggle_End(s32 objId);
extern s32 BtlStage_GetPathCount(void);
extern BtlClashPath *BtlStage_GetPath(s32 n);
extern s32 BtlSuper_IsThrow(BtlFlagChr *chr, s32 cls);
extern s32 BtlSuper_GetFlags(BtlFlagChr *chr, s32 cls);
extern s32 BtlSuper_GetDamage(BtlFlagChr *chr, s32 cls, s32 arg2, s32 arg3);
extern void BtlColl_StartThrow(BtlFlagChr *chr, BtlFlagChr *target, s32 cls, s32 attr);
extern void BtlMember_Damage(BtlFlagChr *chr, s32 damage, s32 flags);

extern BtlFlagRoster * __ptr32 __uptr gBtlChars;
extern Vec4 D_002EC2A0;

typedef struct BtlClashProgress {
               u8 unk0[0x3C];
               s32 unk3C;
} BtlClashProgress;
extern BtlClashProgress * __ptr32 __uptr gProgress;
# 75 "/src/src/battle/btl_char_flag_clash.c"
extern s32 BtlChar_GetCount(void);
extern s32 Port_IsEnemy(s32 a, s32 b);
extern void Port_TargetHit(s32 attacker, s32 victim);
extern void Port_ClashPairLog(const char *what, int a, int b, int countA, int countB, int winner);
extern int Port_ForceClash(int *a, int *b);
extern void Port_ForceClashDone(void);
extern s32 BtlAct_IsTechniqueId(s32 action);
s32 gPortClash[2] = { 0, 1 };
static s32 sPortClashPending;






s32 Port_ClashPair(s32 a, s32 b);
s32 Port_StoryForceClash(s32 a, s32 b) {
    Vec4 * __ptr32 __uptr pa, * __ptr32 __uptr pb;
    f32 dx, dy, dz;
    if ((u32)a >= (u32)BtlChar_GetCount() || (u32)b >= (u32)BtlChar_GetCount() || gBtlChars->clashState != 0 || sPortClashPending > 0) {
        return 0;
    }
    pa = &BtlChar_GetPos(BtlChar_Get(a))->pos;
    pb = &BtlChar_GetPos(BtlChar_Get(b))->pos;
    dx = pa->x - pb->x; dy = pa->y - pb->y; dz = pa->z - pb->z;
    if (dx * dx + dy * dy + dz * dz >= 0xe10000p-14f || !Port_ClashPair(a, b)) {
        return 0;
    }
    ({ __auto_type __r2l1 = (BtlChar_Get(a)); BtlChar_SetFlag(__r2l1, 0x61); });
    ({ __auto_type __r2l2 = (BtlChar_Get(b)); BtlChar_SetFlag(__r2l2, 0x61); });
    return 1;
}


s32 Port_ClashBusy(void) {
    return gBtlChars->clashState != 0 || sPortClashPending > 0;
}


s32 Port_ClashPair(s32 a, s32 b) {
    if (a == b || (u32)a >= (u32)BtlChar_GetCount() || (u32)b >= (u32)BtlChar_GetCount() || !Port_IsEnemy(a, b)) {
        return 0;
    }
    if (Port_ClashBusy() && !((a == gPortClash[0] && b == gPortClash[1]) || (a == gPortClash[1] && b == gPortClash[0]))) {
        return 0;
    }
    gPortClash[0] = a < b ? a : b;
    gPortClash[1] = a < b ? b : a;
    sPortClashPending = 10;
    Port_TargetHit(a, b);
    return 1;
}


s32 Port_ClashPartner(s32 i) {
    if (BtlChar_GetCount() > 2 && Port_ClashBusy()) {
        if (i == gPortClash[0]) {
            return gPortClash[1];
        }
        if (i == gPortClash[1]) {
            return gPortClash[0];
        }
    }
    return -1;
}



static s32 Port_ClashKindOf(s32 i) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(i));

    if (BtlCharApi_IsInClashA(i)) {
        return 1;
    }
    return action == 0xFA ? 6 : action == 0xFB ? 9 : 0;
}


static void Port_ClashFind(void) {
    s32 count = BtlChar_GetCount();
    s32 i, k;

    if (sPortClashPending > 0) {
        sPortClashPending--;
    }
    if (count < 3) {
        gPortClash[0] = 0;
        gPortClash[1] = 1;
        sPortClashPending = 0;
        return;
    }
    if (sPortClashPending > 0 && Port_ClashKindOf(gPortClash[0]) != 0 && Port_ClashKindOf(gPortClash[0]) == Port_ClashKindOf(gPortClash[1])) {
        return;
    }
    for (i = 0; i < count; i++) {
        for (k = i + 1; k < count; k++) {
            if (Port_ClashKindOf(i) != 0 && Port_ClashKindOf(i) == Port_ClashKindOf(k) && Port_IsEnemy(i, k)) {
                gPortClash[0] = i;
                gPortClash[1] = k;
                Port_TargetHit(i, k);
                return;
            }
        }
    }
}







s32 BtlClash_BothInClashA(void) {
    if (BtlCharApi_IsInClashA(gPortClash[0]) && BtlCharApi_IsInClashA(gPortClash[1])) {
        return 1;
    }
    return 0;
}


void BtlClash_HoldClashA(s32 player) {
    if (BtlCharApi_IsInClashA(player)) {
        ({ __auto_type __r2l3 = (BtlChar_Get(player)); BtlChar_SetHeldFlag(__r2l3, 0xC3); });
    }
}


s32 BtlClash_BothInActionFA(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFA) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


void BtlClash_EndActionFA(s32 player) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (BtlAct_GetCurrent(chr) == 0xFA) {
        BtlChar_SetFlag(chr, 0xBF);
    }
}


s32 BtlClash_BothInActionFB(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFB) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


s32 BtlClash_BothInActionFC(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFC) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


void BtlClash_EndActionFC(s32 player) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (BtlAct_GetCurrent(chr) == 0xFC) {
        BtlChar_SetFlag(chr, 0xC6);
    }
}


void BtlClash_SetOrbitCut(s32 player, s32 type) {
    Vec4 d;
    BtlFlagChr * __ptr32 __uptr chr;
    s32 nodeA = 3;
    s32 nodeB = 0x11;
    f32 pitch;
    f32 yaw;
    f32 dist;

    chr = BtlChar_Get(player);
    pitch = 0x0p0f;
    BtlOpp_GetDelta(chr, &d);
    yaw = 0x0p0f;
    dist = 0x0p0f;
    Vec3_Normalize(&d, &d);
    switch (type) {
    case 0:
        if (player == gPortClash[0]) {
            dist = 0x999999p-22f;
        } else {
            dist = (-0x999999p-22f);
        }
        pitch = 0x0p0f;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        dist = BtlCharApi_GetHeight(chr->objId);
        dist += EftStruggle_GetCamDist(player, type);
        break;
    case 1:
        if (player == gPortClash[0]) {
            dist = 0x800000p-24f;
        } else {
            dist = (-0x800000p-24f);
        }
        pitch = 0x0p0f;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        dist = BtlCharApi_GetHeight(chr->objId);
        dist += EftStruggle_GetCamDist(player, type);
        break;
    case 2:
        dist = 0xc90fdap-22f;
        nodeA = 0x30;
        nodeB = 0x30;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        pitch = Mathf_Asin(d.y) - 0xccccccp-26f;
        dist = BtlCharApi_GetHeight(chr->objId) * 0xccccccp-25f;
        dist += EftStruggle_GetCamDist(player, type);
        break;
    }
    ChrCam_SetCut(chr, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, nodeA, yaw, 0x0p0f,
                  pitch, 0x0p0f, dist, 0x0p0f, nodeA, nodeB, nodeB, 1, 0x45);
}


void BtlClash_SetMidCut(Vec4 *mid, f32 bias) {
    Vec4 d;
    Vec4 look;
    Vec4 a;
    Vec4 b;
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(gPortClash[0]);
    f32 ang = 0xc90fdap-23f;
    f32 half;
    f32 base;
    f32 yaw;
    f32 pitch;

    BtlOpp_GetDelta(chr, &d);
    half = 0x800000p-24f;
    ang = bias * ang;
    base = 0xc80000p-18f;
    Vec3_Normalize(&d, &d);
    BtlCharApi_GetNodePos(gPortClash[0], 0x11, &a);
    ang = ang * half;
    BtlCharApi_GetNodePos(gPortClash[1], 0x11, &b);
    Vec4_Lerp(&look, &b, &a, bias * 0x999999p-24f + half);
    ang = ang + (-0xc90fdap-23f);
    yaw = BtlUtil_WrapAngle(Port_atan2f(d.x, d.z) + ang);
    pitch = -Mathf_Asin(d.y);
    pitch *= bias;
    ({ __auto_type __r2l4 = (0x0p0f); __auto_type __r2l5 = (EftStruggle_GetMidDist() + base); __auto_type __r2l6 = (0x0p0f); __auto_type __r2l7 = (pitch); __auto_type __r2l8 = (0x0p0f); __auto_type __r2l9 = (yaw); __auto_type __r2l10 = (&D_002EC2A0); __auto_type __r2l11 = (&look); __auto_type __r2l12 = (&D_002EC2A0); __auto_type __r2l13 = (mid); __auto_type __r2l14 = (&D_002EC2A0); __auto_type __r2l15 = (mid); __auto_type __r2l16 = (chr); ChrCam_SetCut(__r2l16, __r2l15, __r2l14, __r2l13, __r2l12, __r2l11, __r2l10, -1, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, -1, -1, -1, 1, 0x45); });
}




s32 Port_VanishPathsReady(void){s32 i,n=BtlStage_GetPathCount();
 if(n<3)return 0;
 for(i=1;i<n;i++){BtlClashPath* __ptr32 __uptr p=BtlStage_GetPath(i);if(!p||!p->points||p->first<0||p->end-p->first<2)return 0;}
 return 1;
}



void BtlClash_SetPathCut(s32 n) {
    Vec4 pos;
    Vec4 look;
    BtlClashPath * __ptr32 __uptr path = BtlStage_GetPath(n);

    if (path != 0) {
        f32 * __ptr32 __uptr p = path->points;

        pos.x = p[0];
        pos.y = p[1];
        pos.z = p[2];
        pos.w = 0x800000p-23f;
        look.x = pos.x + Port_sinf(p[5]);
        look.y = pos.y - Port_sinf(p[4]);
        look.z = pos.z + Port_cosf(p[5]);
        look.w = 0x800000p-23f;
        ({ __auto_type __r2l17 = (0x0p0f); __auto_type __r2l18 = (0x0p0f); __auto_type __r2l19 = (0x0p0f); __auto_type __r2l20 = (0x0p0f); __auto_type __r2l21 = (0x0p0f); __auto_type __r2l22 = (0x0p0f); __auto_type __r2l23 = (&D_002EC2A0); __auto_type __r2l24 = (&look); __auto_type __r2l25 = (&D_002EC2A0); __auto_type __r2l26 = (&pos); __auto_type __r2l27 = (&D_002EC2A0); __auto_type __r2l28 = (&pos); __auto_type __r2l29 = (BtlChar_Get(gPortClash[0])); ChrCam_SetCut(__r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24, __r2l23, -1, __r2l22, __r2l21, __r2l20, __r2l19, __r2l18, __r2l17, -1, -1, -1, 1, 0x45); });
    }
}


f32 BtlClash_CalcBias(s32 lead) {
    f32 x = lead * 0xccccccp-28f;

    return ({ __auto_type __r2l30 = (0xccccccp-24f); __auto_type __r2l31 = ((-0xccccccp-24f)); __auto_type __r2l32 = (x / (__builtin_fabsf(x) + 0x800000p-23f)); BtlUtil_ClampF(__r2l32, __r2l31, __r2l30); });
}


static s32 sPortBeamAudioSlot=-1;
static void port_beam_audio_end(void){extern void Port_StreamBeamLoop(s32,s32);if(sPortBeamAudioSlot>=0)Port_StreamBeamLoop(sPortBeamAudioSlot,0);sPortBeamAudioSlot=-1;}
static void port_beam_audio_begin(s32 owner){
 extern s32 Port_NetActive(void),BattleReplay_IsActive(void);
 extern void Port_StreamBeamLoop(s32,s32);
 port_beam_audio_end();if(Port_NetActive()||BattleReplay_IsActive())return;
 sPortBeamAudioSlot=(u32)owner<2?owner:0;Port_StreamBeamLoop(sPortBeamAudioSlot,1);
}




extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),BtlCharApi_IsInputInjected(int);
# 1 "port/include/mod_clash_pace.h" 1




typedef struct { long long next; } ModClashPace;
static int MCP_Rate(int level){return level<=6?4:level<=13?6:8;}
static void MCP_Begin(ModClashPace*s,int base){(void)base;s->next=0;}
static int MCP_Point(ModClashPace*s,int frame,int beam,int level){
 long long elapsed=(long long)frame-(beam?16:0),now;
 if(elapsed<0)return 0;now=elapsed*MCP_Rate(level);
 if(now<s->next)return 0;s->next+=30;if(s->next<=now)s->next=now+30;
 return 1;
}
# 386 "/src/src/battle/btl_char_flag_clash.c" 2
static ModClashPace sCpuClashPace[16][2];
void Port_ClashCpuReset(int actor,int score,int beam){if(actor>=0&&actor<16)MCP_Begin(&sCpuClashPace[actor][!!beam],score);}
int Port_ClashCpuPoint(int actor,int frame,int beam){
 BtlFlagChr* __ptr32 __uptr c;extern int BtlCharApi_GetCpuLevel(int);
 if(Port_NetActive()||BattleReplay_IsActive()||actor<0||actor>=16||(c=BtlChar_Get(actor))==0||!BtlCharApi_IsInputInjected(c->objId))return 1;
 return ({ __auto_type __r2l33 = (BtlCharApi_GetCpuLevel(c->objId)); __auto_type __r2l34 = (beam); __auto_type __r2l35 = (frame); __auto_type __r2l36 = (&sCpuClashPace[actor][!!beam]); MCP_Point(__r2l36, __r2l35, __r2l34, __r2l33); });
}
static int port_clash_scale(int beam){int x;if(Port_NetActive()||BattleReplay_IsActive())return 1;x=Port_Setting(beam?"beam_struggle_length":"dash_struggle_length",0);return x==1?2:x==2?4:1;}
extern int Port_AssistScore(int,int,int);
static int port_clash_count(BtlFlagChr*c,int n,int beam){int x;if(Port_NetActive()||BattleReplay_IsActive())return n;
 if(BtlCharApi_IsInputInjected(c->objId)){x=Port_Setting(beam?"beam_struggle_cpu_power_percent":"dash_struggle_cpu_power_percent",100);if(x<25)x=25;if(x>200)x=200;n=(int)((long long)n*x/100);}
 return Port_AssistScore(c->player,n,beam);
}




s32 BtlClash_UpdateA(s32 state) {
    Vec4 a;
    Vec4 b;
    BtlFlagRoster * __ptr32 __uptr roster = gBtlChars;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);
    s32 count0 = port_clash_count(chr0,chr0->clashCountA,1);
    BtlClashA * __ptr32 __uptr c = &roster->clashA;
    s32 count1 = port_clash_count(chr1,chr1->clashCountA,1);

    switch (state) {
    case 1:
        c->timer = 0;
        c->lead = 0;
        state++;

        port_beam_audio_begin(chr0->player);
        if(chr0->player>=2){extern void StreamSe_PlayDefault(s32,s32);StreamSe_PlayDefault(0,0x8D30);}
        else

        BtlCharSnd_PlayStream(chr0, 0x8D30);
        break;
    case 2:
        if (c->timer == 0) {
            BtlChar_PlayVoice(chr0, 0x14);
        }
        if (c->timer == 0x1E) {
            BtlChar_PlayVoice(chr1, 0x14);
        }
        if (c->timer < 0x1E) {
            BtlClash_SetOrbitCut(gPortClash[0], 0);
        } else if (c->timer < 0x3C) {
            BtlClash_SetOrbitCut(gPortClash[1], 0);
        } else {
            if (count1 < count0) {
                c->lead++;
            }
            if (count0 < count1) {
                c->lead--;
            }
            if (c->bias < (-0xa3d70ap-24f)) {
                BtlClash_SetOrbitCut(gPortClash[0], 1);
            } else if (0xa3d70ap-24f < c->bias) {
                BtlClash_SetOrbitCut(gPortClash[1], 1);
            } else {
                BtlClash_SetMidCut(&c->mid, c->bias);
            }
        }
        c->timer++;
        if (c->timer >= 0x6A*port_clash_scale(1)) {
            c->timer = 0;
            state++;
        }
        break;
    case 3:
        if (c->timer == 0) {
            if (c->lead == 0) {
                c->lead = BtlChar_FrameMod(2) ? 1 : -1;
            }
            if (c->lead > 0) {
                BtlChar_PlayVoice(chr0, 0x15);
            } else {
                BtlChar_PlayVoice(chr1, 0x15);
            }
        }
        if (c->lead > 0) {
            BtlClash_SetOrbitCut(gPortClash[0], 2);
        } else {
            BtlClash_SetOrbitCut(gPortClash[1], 2);
        }
        c->timer++;
        if (c->timer >= 0x10) {
            c->timer = 0;
            state++;
        }
        break;
    case 4:
        if (c->lead > 0) {
            c->lead += 4;
        } else {
            c->lead -= 4;
        }
        BtlClash_SetMidCut(&c->mid, c->bias);
        if (__builtin_abs(c->lead) >= 0x47) {
            c->timer = 0;
            state++;
        }
        break;
    case 5:
        if (c->timer == 0) {
            BtlFlagChr * __ptr32 __uptr winner;
            BtlFlagChr * __ptr32 __uptr loser;
            s32 flags = 0;
            s32 cls;
            s32 loserCls;
            s32 damage;

            winner = chr0;
            loser = chr1;
            if (!(c->lead > 0)) {
                if (c->lead < 0) {
                    winner = chr1;
                    loser = chr0;
                } else if (BtlChar_FrameMod(2) == 0) {
                    winner = chr1;
                    loser = chr0;
                }
            }
            cls = BtlAct_GetCurrentClass(winner);
            loserCls = BtlAct_GetCurrentClass(loser);
            BtlChar_SetHeldFlag(winner, 0xC1);
            BtlChar_SetHeldFlag(winner, 0xC3);
            extern int Port_PowerArmorProtectsFinish(int,int);
            BtlChar_SetHeldFlag(loser,Port_PowerArmorProtectsFinish(winner->player,loser->player)?0xC3:0xC2);
            if (BtlSuper_IsThrow(winner, cls)) {
                ({ __auto_type __r2l37 = (BtlSuper_GetFlags(winner, cls)); __auto_type __r2l38 = (cls); __auto_type __r2l39 = (loser); __auto_type __r2l40 = (winner); BtlColl_StartThrow(__r2l40, __r2l39, __r2l38, __r2l37); });

                {extern void Port_AssistClashThrow(int,int);Port_AssistClashThrow(winner->player,loser->player);}

                BtlChar_SetHeldFlag(winner, 0xA0);
                EftStruggle_End(winner->objId);
            } else {
                damage = BtlSuper_GetDamage(winner, cls, 0, 1);
                damage = ({ __auto_type __r2l41 = (BtlSuper_GetDamage(loser, loserCls, 0, 1)/2); __auto_type __r2l42 = (damage); MD_Add(__r2l42, __r2l41); });
                switch (cls) {
                case 2:
                    flags = 0x800000;
                    break;
                case 3:
                    flags = 0x1000000;
                    break;
                case 4:
                    flags = 0x2000000;
                    break;
                }

                {extern int Port_AssistBeamClashDamage(int,int);damage=Port_AssistBeamClashDamage(winner->player,damage);}

                BtlMember_Damage(loser, damage, flags);



                {extern void Port_StoryAttackContact(int,int,int);
                 Port_StoryAttackContact(winner->player,loser->player,0x100+cls);}

                BtlChar_PlayVoice(loser, 0x16);
                BtlCharSnd_PlayStream(loser, 0x8D31);

                {extern void Port_TerrainBeamStruggle(void);Port_TerrainBeamStruggle();}

                EftStruggle_End(-1);
            }
            BtlChar_RaiseFirstClash(winner);
            c->winner = winner->player;

            Port_ClashPairLog("struggle decided", gPortClash[0], gPortClash[1], count0, count1, winner->player);

        }
        if (c->winner == gPortClash[0]) {
            BtlClash_SetOrbitCut(gPortClash[1], 0);
        } else {
            BtlClash_SetOrbitCut(gPortClash[0], 0);
        }
        c->lead = 0;
        state = 0;
        break;
    }
    c->bias = BtlClash_CalcBias(c->lead);
    BtlCharApi_GetNodePos(gPortClash[0], 0x11, &a);
    BtlCharApi_GetNodePos(gPortClash[1], 0x11, &b);
    Vec4_Lerp(&c->mid, &b, &a, c->bias * 0x800000p-24f + 0x800000p-24f);
    return state;
}


s32 BtlClash_UpdateB(s32 state) {
    BtlClashB * __ptr32 __uptr c = &gBtlChars->clashB;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);

    switch (state) {
    case 6:
        c->timer = 0;
        state = 7;
        ChrCam_RequestCut(chr0, 1, 6);
        break;
    case 7:
        if (c->timer == 0) {
            BtlChar_PlayVoice(chr0, 0x18);
        }
        if (c->timer == 0xF) {
            BtlChar_PlayVoice(chr1, 0x18);
        }
        c->timer++;
        if (c->timer >= 0x4C*port_clash_scale(0)) {
            c->timer = 0;
            state = 8;
        }
        if (!BtlClash_BothInActionFA()) {
            state = 0;
            BtlClash_EndActionFA(gPortClash[0]);
            BtlClash_EndActionFA(gPortClash[1]);
        }
        break;
    case 8:
        if (c->timer == 0) {
            s32 win;
            s32 lose;
            BtlFlagChr * __ptr32 __uptr winner;
            BtlFlagChr * __ptr32 __uptr loser;

            if (port_clash_count(chr1,chr1->clashCountB,0) < port_clash_count(chr0,chr0->clashCountB,0)) {
                win = 0;
            } else if (port_clash_count(chr0,chr0->clashCountB,0) < port_clash_count(chr1,chr1->clashCountB,0)) {
                win = 1;
            } else {
                win = BtlChar_FrameMod(2) == 0;
            }
            lose = !win;
            winner = BtlChar_Get(gPortClash[win]);
            loser = BtlChar_Get(gPortClash[lose]);
            BtlChar_SetFlag(winner, 0xBF);
            BtlChar_SetFlag(loser, 0xC0);

            {extern void Port_AssistRushOutcome(int,int);Port_AssistRushOutcome(winner->player,loser->player);}

            BtlChar_PlayVoice(winner, 0x19);
            BtlChar_RaiseFirstClash(winner);
            ChrCam_EndCut(chr0);
            c->winner = win;

            Port_ClashPairLog("blows decided", gPortClash[0], gPortClash[1], chr0->clashCountB, chr1->clashCountB, winner->player);

        }
        c->timer++;
        if (!BtlClash_BothInActionFA()) {
            state = 0;
        }
        break;
    }
    return state;
}


s32 BtlClash_UpdateC(s32 state) {
    BtlClashC * __ptr32 __uptr c = &gBtlChars->clashC;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);
    BtlClashPath * __ptr32 __uptr path;
    BtlFlagChr * __ptr32 __uptr winner;
    BtlFlagChr * __ptr32 __uptr loser;

    switch (state) {
    case 9:
        c->count = 0;
        c->path = (BtlChar_Rand() >> 2) % (u32)(BtlStage_GetPathCount() - 1) + 1;
        c->hold = (BtlChar_Rand() >> 2) % 10 < 7 ? 2 : 1;
        path = BtlStage_GetPath(c->path);
        if (path != 0) {
            c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first) + path->first;
        } else {
            c->point = 0;
        }
        c->prevPick = -1;
        c->pick = (BtlChar_Rand() >> 2) & 3;
        if (Battle_GetMode() == 1) {
            c->level = gProgress->unk3C;
        } else {
            c->level = 1;
        }
        state++;
        break;
    case 10:
        if (BtlClash_BothInActionFC()) {
            BtlClash_SetPathCut(c->path);
        }
        if (BtlChar_TestFlag(chr0, 0xC4) && BtlChar_TestFlag(chr1, 0xC4)) {
            if (chr0->unkE58 >= 0) {
                BtlAct_CountAndMarkOpponent(chr0);
            } else {
                BtlAct_CountAndMarkOpponent(chr1);
            }
            c->count++;
            if (c->count >= 7*port_clash_scale(0) && chr0->clashCountB != chr1->clashCountB) {
                if (port_clash_count(chr1,chr1->clashCountB,0) < port_clash_count(chr0,chr0->clashCountB,0)) {
                    winner = chr0;
                    loser = chr1;
                } else {
                    winner = chr1;
                    loser = chr0;
                }
                BtlChar_SetFlag(winner, 0xC7);
                state++;
                BtlChar_SetFlag(loser, 0xC8);

                {extern void Port_AssistRushOutcome(int,int);Port_AssistRushOutcome(winner->player,loser->player);}


                Port_ClashPairLog("vanish decided", gPortClash[0], gPortClash[1], chr0->clashCountB, chr1->clashCountB, winner->player);

            } else {
                c->hold--;
                if (c->hold <= 0) {
                    s32 prev = c->path;
                    s32 n = (BtlChar_Rand() >> 2) % (u32)(BtlStage_GetPathCount() - 2);
                    c->path = n + 1;
                    if (c->path >= prev) {
                        c->path = n + 2;
                    }
                    c->hold = (BtlChar_Rand() >> 2) % 10 < 7 ? 2 : 1;
                    c->point = 0;
                    path = BtlStage_GetPath(c->path);
                    if (path != 0) {
                        c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first) + path->first;
                    }
                } else {
                    path = BtlStage_GetPath(c->path);
                    if (path != 0) {
                        s32 prev = c->point;
                        c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first - 1) + path->first;
                        if (c->point >= prev) {
                            c->point++;
                        }
                    } else {
                        c->point = 0;
                    }
                }
                c->prevPick = c->pick;
                c->pick = (BtlChar_Rand() >> 2) & 3;
                BtlChar_SetFlag(chr0, 0xC5);
                BtlChar_SetFlag(chr1, 0xC5);
            }
        }
        if (!BtlClash_BothInActionFB() && !BtlClash_BothInActionFC()) {
            state = 0;
            BtlClash_EndActionFC(gPortClash[0]);
            BtlClash_EndActionFC(gPortClash[1]);
        }
        break;
    case 11:
        if (!BtlClash_BothInActionFC()) {
            state = 0;
        }
        break;
    }
    return state;
}


void BtlClash_Update(void) {
    s32 * __ptr32 __uptr state = &gBtlChars->clashState;

    s32 was = *state;

    if (*state == 0) {
        s32 a, b;
        s32 kind = Port_ForceClash(&a, &b);




        if (kind == 3) {
            if ((u32)a < (u32)BtlChar_GetCount() && (u32)b < (u32)BtlChar_GetCount() &&
                BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(a))) &&
                BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(b))) &&
                (u32)(BtlAct_GetCurrentClass(BtlChar_Get(a)) - 2) < 3 &&
                (u32)(BtlAct_GetCurrentClass(BtlChar_Get(b)) - 2) < 3 && !BtlCharApi_IsInClashA(a) &&
                !BtlCharApi_IsInClashA(b) && !Port_ClashBusy() && Port_ClashPair(a, b)) {
                ({ __auto_type __r2l43 = (BtlChar_Get(a)); BtlChar_SetHeldFlag(__r2l43, 0xAA); });
                ({ __auto_type __r2l44 = (BtlChar_Get(b)); BtlChar_SetHeldFlag(__r2l44, 0xAA); });
            }
        } else if (kind != 0 && (u32)a < (u32)BtlChar_GetCount() && (u32)b < (u32)BtlChar_GetCount()) {

            Vec4 * __ptr32 __uptr pa = &BtlChar_GetPos(BtlChar_Get(a))->pos;
            Vec4 * __ptr32 __uptr pb = &BtlChar_GetPos(BtlChar_Get(b))->pos;
            f32 dx = pa->x - pb->x, dy = pa->y - pb->y, dz = pa->z - pb->z;

            if (dx * dx + dy * dy + dz * dz < 0xe10000p-14f && !Port_ClashBusy() && Port_ClashPair(a, b)) {
                ({ __auto_type __r2l45 = (kind == 2 ? 0x62 : 0x61); __auto_type __r2l46 = (BtlChar_Get(a)); BtlChar_SetFlag(__r2l46, __r2l45); });
                ({ __auto_type __r2l47 = (kind == 2 ? 0x62 : 0x61); __auto_type __r2l48 = (BtlChar_Get(b)); BtlChar_SetFlag(__r2l48, __r2l47); });
                Port_ForceClashDone();
            }
        }
        Port_ClashFind();
    }


    if (*state == 0) {
        if (BtlClash_BothInClashA()) {
            *state = 1;
        }
        if (BtlClash_BothInActionFA()) {
            *state = 6;
        }
        if (BtlClash_BothInActionFB()) {
            *state = 9;
        }
    }
    switch (*state) {
    case 0:




        {
            s32 i;

            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlClash_HoldClashA(i);
            }
            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlClash_EndActionFA(i);
                if (BtlChar_GetCount() > 2) {
                    BtlClash_EndActionFC(i);
                }
            }
        }






        break;
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
        *state = BtlClash_UpdateA(*state);
        if (!BtlClash_BothInClashA()) {
            BtlClash_HoldClashA(gPortClash[0]);
            BtlClash_HoldClashA(gPortClash[1]);
            *state = 0;
        }
        break;
    case 6:
    case 7:
    case 8:
        *state = BtlClash_UpdateB(*state);
        break;
    case 9:
    case 10:
    case 11:
        *state = BtlClash_UpdateC(*state);
        break;
    }

    if(sPortBeamAudioSlot>=0&&(*state<1||*state>4))port_beam_audio_end();
    if (BtlChar_GetCount() > 2 && *state != 0) {

        s32 i;

        for (i = 0; i < BtlChar_GetCount(); i++) {
            if (i != gPortClash[0] && i != gPortClash[1]) {
                BtlClash_HoldClashA(i);
                BtlClash_EndActionFA(i);
                BtlClash_EndActionFC(i);
            }
        }
    }
    if (was == 0 && *state != 0) {
        Port_ClashPairLog(*state < 6 ? "struggle starts" : *state < 9 ? "blows start" : "vanish starts", gPortClash[0], gPortClash[1],
                          0, 0, -1);
    }
    if (was != 0 && *state == 0) {
        Port_ClashPairLog(was < 6 ? "struggle over" : was < 9 ? "blows over" : "vanish over", gPortClash[0], gPortClash[1], 0, 0, -1);
    }

}
