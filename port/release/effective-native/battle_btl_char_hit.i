extern int Ui17(int,int,int,int);
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2

# 1 "port/include/port_body_contacts.h" 1




extern unsigned int gPortBodyTouch[32];
static inline int Port_BodyObjectValid(int id){return (unsigned)id<32;}
static inline unsigned int Port_BodyObjectBit(int id){return Port_BodyObjectValid(id)?1u<<(unsigned)id:0u;}
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
# 1 "port/include/mod_power_armor.h" 1



static int PA_Physical(int kind,int action,int reaction){
 if(kind<0||action<0||action>=0xEC)return 0;

 if(kind==0x55||kind==0x56||kind==0x57||kind==0x66)return 0;
 if(reaction==1||reaction==9||reaction==0xE||reaction==0x1D||reaction==0x1E||reaction==0x22||reaction==0x29)return 0;
 return kind<=0x54||(kind>=0x59&&kind<=0x5E)||(kind>=0x67&&kind<=0x6B)||(kind>=0x7E&&kind<=0x86);
}
static int PA_Outclassed(long long attacker,long long defender){

 return attacker>0&&defender>0&&attacker<=defender/5;
}
static int PA_Tier(long long attacker,long long defender){
 if(attacker<=0||defender<=0)return 0;
 return attacker<=defender/50?2:PA_Outclassed(attacker,defender)?1:0;
}

enum { PA_ZERO_DEFAULT = 70, PA_PHYSICAL_DEFAULT = 80 };
static inline int PA_ValidThresholds(int zero, int physical) {
    return zero >= 1 && zero < physical && physical <= 100;
}
static inline int PA_BelowPercent(long long attacker, long long defender, int percent) {

    long long limit = (defender / 100) * percent + ((defender % 100) * percent + 99) / 100;
    return attacker < limit;
}
static inline int PA_PercentTier(long long attacker, long long defender, int zero, int physical) {
    if (attacker <= 0 || defender <= 0)
        return 0;
    if (PA_BelowPercent(attacker, defender, zero))
        return 2;
    return PA_BelowPercent(attacker, defender, physical);
}
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
# 1 "port/include/mod_combat_damage.h" 1




int Port_CombatDamageFrom(void *victim, int amount, int flags, int attacker);
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
# 1 "port/include/mod_blood.h" 1
# 29 "port/include/mod_blood.h"
# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 84 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_header_macro.h" 1 3
# 85 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 3
typedef long long int ptrdiff_t;
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 3
typedef long long unsigned int size_t;
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_null.h" 1 3
# 109 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 30 "port/include/mod_blood.h" 2

extern const char *Port_CharaName(int chara);

static int blood_lower(int c) {
    return c >= 'A' && c <= 'Z' ? c + 32 : c;
}


static int blood_has(const char *name, const char *key) {
    size_t i, n = 0;
    while(key[n])n++;
    if (name == ((void*)0) || *name == '\0' || n == 0) {
        return 0;
    }
    for (i = 0; name[i] != '\0'; i++) {
        size_t k = 0;
        while (k < n && name[i + k] != '\0' && blood_lower((unsigned char)name[i + k]) == blood_lower((unsigned char)key[k])) {
            k++;
        }
        if (k == n) {
            return 1;
        }
    }
    return 0;
}


static int Blood_None(int chara) {
    const char *n = Port_CharaName(chara);
    if (n == ((void*)0) || *n == '\0') {
        return 0;
    }

    if (blood_has(n, "Baby Goku") || blood_has(n, "Baby Vegeta") || blood_has(n, "Baby-Baby")) {
        return 0;
    }
    if (blood_has(n, "Buu") || blood_has(n, "Boo") || blood_has(n, "Majin Kuu") || blood_has(n, "Majin Duu")) {
        return 1;
    }
    if (blood_has(n, "Baby")) {
        return 1;
    }


    if (blood_has(n, "Super 17") || blood_has(n, "Super #17") || blood_has(n, "Super Android")) {
        return 1;
    }


    if (blood_has(n, "Android") && (blood_has(n, "17") || blood_has(n, "18"))) {
        return 0;
    }
    if (blood_has(n, "Android") || blood_has(n, "Cell Jr")) {
        return 1;
    }

    if (blood_has(n, "Bio-Broly") || blood_has(n, "Bio Broly")) {
        return 1;
    }

    if (blood_has(n, "Gero") || blood_has(n, "Wheelo") || blood_has(n, "Willow") || blood_has(n, "Hatchiyack") ||
        blood_has(n, "Hatchiyak")) {
        return 1;
    }
    if (blood_has(n, "Metal") || blood_has(n, "robot") || blood_has(n, "Lychee") || blood_has(n, "Rilld") ||
        blood_has(n, "Rildo")) {
        return 1;
    }
    if (blood_has(n, "Tamagami") || blood_has(n, "Luud")) {
        return 1;
    }
    return 0;
}


static void Blood_Color(int chara, int *r, int *g, int *b) {
    const char *n = Port_CharaName(chara);
    int R = 172, G = 22, B = 28;
    if (n != ((void*)0)) {
        if (blood_has(n, "Zarbon") || blood_has(n, "Dabura") || blood_has(n, "Ginyu") || blood_has(n, "Guldo") ||
            blood_has(n, "Cooler")) {
            R = 198; G = 126; B = 226;
        } else if (blood_has(n, "Jeice")) {
            R = 255; G = 92; B = 176;
        } else if (blood_has(n, "Burter")) {
            R = 62; G = 96; B = 204;
        } else if (blood_has(n, "Janemba")) {
            R = 124; G = 44; B = 158;
        } else if (blood_has(n, "Piccolo") || blood_has(n, "Piccoro") || blood_has(n, "Cell") || blood_has(n, "Saibam") ||
                   blood_has(n, "Tambourine") || blood_has(n, "Drum") || blood_has(n, "Cymbal") ||
                   blood_has(n, "Slug") || blood_has(n, "Garlic") ||
                   blood_has(n, "Nouva") || blood_has(n, "Nuova") || blood_has(n, "Eis") || blood_has(n, "Syn") || blood_has(n, "Omega")) {
            R = 176; G = 64; B = 202;
        }
    }
    if (r) { *r = R; }
    if (g) { *g = G; }
    if (b) { *b = B; }
}
# 6 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
int Port_PowerArmorTier(int,int);

# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 9 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 10 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2

# 1 "port/include/mod_grab_interrupt.h" 1




int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);
# 12 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2

# 1 "include/battle/btl_char_hit.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_hit.h" 2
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
# 6 "include/battle/btl_char_hit.h" 2
# 45 "include/battle/btl_char_hit.h"
typedef struct HitPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x64 - 0x20];
               f32 unk64;
               u8 unk68[0x90 - 0x68];
               f32 unk90;
               f32 yaw;
} HitPose;


typedef struct HitObjWork {
                  u8 unk0[0x18020];
                  u32 unk18020;
} HitObjWork;


typedef struct HitObj {
                 u8 unk0[0xCAC];
                 s8 unkCAC;
                 s8 hitNo;
                 u8 unkCAE[0x1660 - 0xCAE];
                 HitObjWork * __ptr32 __uptr work;
} HitObj;


typedef struct HitMember {
               s32 chara;
               s32 costume;
} HitMember;


typedef struct HitGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 unk1C;
               s32 variant;
} HitGauge;


typedef struct HitStatus {
               Vec4 unk0;
               s32 target;
               s32 lastHitNo;
               s32 contact;
} HitStatus;


typedef struct HitReact {
               s32 reaction;
               s32 unk4;
               s32 unk8;
               s32 back;
               s32 unk10;
               s32 silent;
               f32 scale;
               f32 yaw;
               f32 turnYaw;
               f32 turnPitch;
               f32 launchA;
               f32 launchB;
               u8 unk30[0x38 - 0x30];
               s32 unk38;
               s32 damage;
               u8 unk40[0x48 - 0x40];
               s32 unk48;
} HitReact;


typedef struct HitChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 HitPose pose;
                 u8 unkA8[0xD78 - 0xA8];
                 f32 unkD78;
                 s32 unkD7C;
                 s32 unkD80;
                 s32 unkD84;
                 s32 unkD88;
                 u8 unkD8C[0xE00 - 0xD8C];
                 s32 dodges;
                 s32 dodgesB;
                 s32 unkE08;
                 s32 unkE0C;

                 s32 unkE10;
                 s32 unkE14;
                 s32 unkE18;
                 u8 unkE1C[0xF30 - 0xE1C];
                 HitStatus status;
                 u8 unkF4C[0xFB0 - 0xF4C];
                 HitReact react;
                 u8 unkFFC[0x1068 - 0xFFC];
                 s32 unk1068;
                 s32 unk106C;
                 s32 unk1070;
                 s32 unk1074;
                 s32 unk1078;
                 s32 unk107C;
                 u8 unk1080[0x1324 - 0x1080];
                 s32 stopLen;
                 s32 stopDelay;
                 u8 unk132C[0x1600 - 0x132C];
} HitChr;

s32 BtlHit_IsFromBehind(HitChr *atk, HitChr *def);
s32 BtlHit_GetVoiceKind(s32 reaction);
s32 BtlHit_GetHitNo(HitChr *chr);
void BtlHit_ApplyGuard(HitChr *atk, HitChr *def, u32 result);
s32 BtlHit_CheckNear(HitChr *a, HitChr *b);
s32 BtlHit_CheckGrab(HitChr *a, HitChr *b);
s32 BtlHit_Stub(void);
s32 BtlHit_CheckTouch(HitChr *a, HitChr *b);
s32 BtlHit_IsVoid(HitChr *atk, HitChr *def);
s32 BtlHit_CheckDodge(HitChr *atk, HitChr *def);
s32 BtlHit_CheckArmor(HitChr *atk, HitChr *def);
s32 BtlHit_CheckRepel(HitChr *atk, HitChr *def);
s32 BtlHit_CheckGuard(HitChr *atk, HitChr *def, s32 *full);
s32 BtlHit_CheckThrowBreak(HitChr *atk, HitChr *def);
void BtlHit_BeginFrame(HitChr *chr);
s32 BtlHit_CheckClash(void);
s32 BtlHit_CheckRush(void);
void BtlHit_CheckProximityAll(void);
void BtlHit_TestHit(HitChr *chr);
void BtlHit_ResolveTrades(void);
void BtlHit_ApplyHit(HitChr *atk);


void BtlColl_Update(void);
void BtlColl_UpdateFrozen(HitChr *chr);
s32 BtlColl_GetGuardKind(HitChr *chr);
s32 BtlColl_IsGuarding(HitChr *chr);
# 14 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c" 2
# 52 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c"
extern s32 BtlChar_GetCount(void);
extern HitChr *BtlChar_Get(s32 i);
extern HitPose *BtlChar_GetPos(HitChr *chr);
extern HitObj *BtlChar_GetObj(HitChr *chr);
extern s32 BtlChar_IsFree(HitChr *chr);
extern s32 BtlChar_TestMemberUnk70(HitChr *chr);
extern s32 BtlChar_TestFlag(HitChr *chr, s32 flag);
extern void BtlChar_SetFlag(HitChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(HitChr *chr, s32 flag);
extern void BtlChar_ClearFlag(HitChr *chr, s32 flag);
extern void BtlChar_SetFxBit(HitChr *chr, s32 bit);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_PlayVoice(HitChr *chr, s32 kind);
extern void BtlChar_Vibrate(HitChr *chr, f32 power, f32 seconds);
extern void BtlChar_AddStageTimer(f32 seconds);
extern void BtlChar_RaiseFirstClash(HitChr *chr);
extern void BtlCharSnd_PlayCommon(HitChr *chr, s32 id);
extern void ChrCam_AddShake(HitChr *chr, f32 power, f32 seconds);
extern s32 BtlInput_IsHeld(HitChr *chr, u32 mask);
extern s32 BtlInput_IsCmdHeld(HitChr *chr, u32 mask);
extern s32 BtlOpp_GetPlayer(HitChr *chr);
extern f32 BtlOpp_GetYaw(HitChr *chr);
extern f32 BtlOpp_GetYawFromFacing(HitChr *chr);
extern s32 BtlMove_IsBlockedByOpponent(HitChr *chr);
extern void BtlMove_SetImpulseYaw(HitChr *chr, f32 yaw, f32 speed);
extern void BtlMove_AimVerticalAtOpponent(HitChr *chr, s32 arg);


extern s32 BtlAnim_GetId(HitChr *chr);
extern u32 BtlAnim_GetFlags(s32 id);
extern s32 BtlAct_GetCurrent(HitChr *chr);
extern s32 BtlAct_GetCurrentClass(HitChr *chr);
extern s32 BtlAct_TestPoweredSkill(HitChr *chr, s32 mask);
extern s32 BtlColl_GetGuardKind(HitChr *chr);
extern s32 BtlColl_IsGuarding(HitChr *chr);
extern s32 BtlColl_StartThrow(HitChr *a, HitChr *b, s32 tech, u32 flags);
extern HitMember *BtlMember_GetActive(HitChr *chr);
extern HitGauge *BtlMember_GetActiveGauge(HitChr *chr);
extern void BtlMember_Damage(HitChr *chr, s32 amount, s32 flags);
extern void BtlMember_AddKi(HitChr *chr, s32 amount);
extern s32 BtlMember_HasKi(HitChr *chr, s32 amount);
extern s32 BtlMember_SpendKi(HitChr *chr, s32 amount, s32 force);
extern s32 BtlMember_IsKiEmpty(HitChr *chr);
extern void BtlMember_AddBlast(HitChr *chr, s32 amount);
extern s32 BtlMember_HasAbility(HitChr *chr, s32 ability);


extern s32 BtlAtk_GetId(HitChr *chr);
extern s32 BtlAtk_GetFlags(HitChr *chr);
extern s32 BtlAtk_GetPriority(HitChr *chr);
extern s32 BtlAtk_GetDamage(HitChr *chr);
extern s32 BtlAtk_GetGuardDamage(HitChr *chr);
extern s32 BtlAtk_GetKiGain(HitChr *chr);
extern s32 BtlAtk_GetGuardKiCost(HitChr *chr);
extern s32 BtlAtk_GetUnk10(HitChr *chr);
extern s32 BtlAtk_GetReaction(HitChr *chr);
extern s32 BtlAtk_GetReactionB(HitChr *chr);
extern s32 BtlAtk_GetReactionC(HitChr *chr);
extern s32 BtlAtk_GetReactionD(HitChr *chr);
extern s32 BtlAtk_GetReactionE(HitChr *chr);
extern s32 BtlAtk_GetReactionSub(HitChr *chr);
extern s32 BtlAtk_GetReactionF(HitChr *chr);
extern s32 BtlAtk_GetReactionG(HitChr *chr);
extern f32 BtlAtk_GetPushOnHit(HitChr *chr);
extern f32 BtlAtk_GetPushOnGuard(HitChr *chr);
extern f32 BtlAtk_GetLaunchAngleA(HitChr *chr);
extern f32 BtlAtk_GetLaunchAngleB(HitChr *chr);
extern f32 BtlAtk_GetShakePower(HitChr *chr);
extern f32 BtlAtk_GetShakeTime(HitChr *chr);
extern f32 BtlAtk_GetShakePowerB(HitChr *chr);
extern f32 BtlAtk_GetShakeTimeB(HitChr *chr);
extern s32 BtlAtk_GetHitFxKind(HitChr *chr);
extern s32 BtlAtk_GetGuardKindA(HitChr *chr);
extern s32 BtlAtk_GetGuardKindB(HitChr *chr);
extern s32 BtlAtk_GetGuardKindC(HitChr *chr);
extern s32 BtlAtk_GetBestGuardKind(HitChr *chr);
extern s32 BtlAtk_GetGuardKindE(HitChr *chr);
extern s32 BtlAtk_GetGuardFlagSel(HitChr *chr);
extern s32 BtlAtk_GetUnk2C(HitChr *chr);


extern s32 BtlParam_GetFlags(HitChr *chr);
extern u32 BtlParam_GetFlags2(HitChr *chr);
extern s32 BtlParam_GetUnk2(HitChr *chr);
extern f32 BtlParam_GetHitReactScale(HitChr *chr);
extern u32 BtlSuper_GetFlags(HitChr *chr, s32 tech);
extern s32 BtlSkill_GetFrames(HitChr *chr, s32 dir);


extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlObjAnim_QueryEvent(HitObj *obj, u64 a, s32 b, s32 c);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);



s32 BtlHit_IsFromBehind(HitChr *atk, HitChr *def) {
    HitPose * __ptr32 __uptr pd = BtlChar_GetPos(def);
    f32 ang = BtlUtil_WrapAngle(pd->rot.y + BtlChar_GetPos(def)->unk64);

    ang = BtlUtil_WrapAngle(ang - BtlChar_GetPos(atk)->yaw);
    if (__builtin_fabsf(ang) < 0xc90fdap-23f) {
        return 1;
    }
    return 0;
}


s32 BtlHit_GetVoiceKind(s32 reaction) {
    switch (reaction) {
    case 1: case 2: case 3: case 4: case 11: case 14: case 20: case 21: case 22:
    case 31: case 32: case 33: case 34: case 37: case 43: case 44: case 45: case 46: case 49:
        return 0;
    case 5: case 6: case 7: case 8: case 9: case 10: case 29: case 30: case 35: case 36:
    case 42: case 47: case 48:
        return 1;
    case 15: case 16: case 17: case 19:
        return 2;
    case 18: case 40: case 41:
        return 3;
    case 12: case 13: case 23: case 24: case 25: case 26: case 27: case 28: case 38: case 39:
        return 4;
    }
    return 0;
}




s32 BtlHit_GetHitNo(HitChr *chr) {
    HitObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (obj->work->unk18020 & 0xF000000) {
        return obj->hitNo;
    }
    if (BtlChar_TestFlag(chr, 0x65)) {
        return chr->status.contact;
    }
    return -1;
}




void BtlHit_ApplyGuard(HitChr *atk, HitChr *def, u32 result) {
    f32 scale;
    f32 power;
    f32 time;
    HitPose * __ptr32 __uptr pose;

    if (BtlAtk_GetFlags(atk) & 0x10000) {
        BtlChar_SetFxBit(atk, 0x25);
    }
    if (BtlAtk_GetFlags(atk) & 0x20000) {
        BtlChar_SetFxBit(atk, 0x26);
    }
    if (BtlAtk_GetFlags(atk) & 0x40000) {
        BtlChar_SetFxBit(atk, 0x27);
    }
    BtlChar_ClearFlag(atk, 0x8A);
    BtlChar_SetHeldFlag(atk, 0x5D);
    switch (result) {
    case 1:
        BtlChar_SetFxBit(atk, 0x22);
        break;
    case 0:
    case 2:
    case 3:
    case 4:
        BtlChar_SetFxBit(atk, 0x1C);
        break;
    case 5:
        BtlChar_SetFlag(atk, 0x6C);
        BtlChar_SetHeldFlag(atk, 0x86);
        atk->unkD80 += 50000;
        if (atk->unkD80 > 100000) {
            atk->unkD80 = 100000;
        }
        break;
    case 6:
        BtlChar_SetFxBit(atk, 0x21);
        BtlChar_SetFlag(atk, 0x6F);
        break;
    case 7:
        BtlChar_SetFxBit(atk, 0x24);
        BtlChar_SetFlag(atk, 0x6F);
        atk->stopLen = 2;
        atk->stopDelay = 1;
        break;
    case 8:
        BtlChar_SetFxBit(atk, 0x21);
        BtlChar_SetFlag(atk, 0x6F);
        atk->stopLen = 2;
        atk->stopDelay = 1;
        break;
    }

    if(Port_PowerArmorTier(atk->player,def->player)>=2){def->react.reaction=2;def->react.unk38=3;return;}

    scale = 0x800000p-23f;
    switch (result) {
    case 0:
    case 1:
        break;
    case 2:
        BtlChar_SetFlag(def, 0x68);
        break;
    case 3:
        BtlChar_SetFlag(def, 0x69);
        break;
    case 4:
        BtlChar_SetFlag(def, 0x6A);
        break;
    case 5:
        BtlChar_SetFxBit(def, 0x20);
        BtlChar_SetFlag(def, 0x6D);
        ({ __auto_type __r2l1 = (BtlAtk_GetGuardKiCost(atk)); __auto_type __r2l2 = (def); BtlMember_SpendKi(__r2l2, __r2l1, 0); });
        if (BtlMember_IsKiEmpty(def)) {
            BtlChar_SetHeldFlag(def, 0xBE);
        }
        scale = 0x800000p-24f;
        break;
    case 6:
        BtlChar_SetFlag(def, 0x6E);
        BtlMember_AddBlast(def, 50000);
        scale = 0x800000p-24f;
        break;
    case 7:
        BtlChar_SetFlag(def, 0x70);
        BtlChar_PlayVoice(def, 0x12);
        def->stopLen = 3;
        def->stopDelay = 0;
        break;
    case 8:
        BtlChar_SetFlag(def, 0x7B);
        def->stopLen = 3;
        def->stopDelay = 0;
        break;
    }
    pose = BtlChar_GetPos(atk);
    ({ __auto_type __r2l3 = (BtlAtk_GetPushOnGuard(atk) * scale); __auto_type __r2l4 = (pose->yaw); __auto_type __r2l5 = (def); BtlMove_SetImpulseYaw(__r2l5, __r2l4, __r2l3); });
    switch (BtlAtk_GetGuardFlagSel(atk)) {
    case 0:
        BtlChar_SetFlag(def, 0x66);
        break;
    case 1:
        BtlChar_SetFlag(def, 0x67);
        break;
    }
    power = BtlAtk_GetShakePowerB(atk);
    time = BtlAtk_GetShakeTimeB(atk);
    if (BtlAtk_GetFlags(atk) & 0x800) {
        ChrCam_AddShake(atk, power, time);
    }
    ChrCam_AddShake(def, power, time);
    BtlChar_Vibrate(atk, power * 0x800000p-24f, time * 0x800000p-24f);
    BtlChar_Vibrate(def, power * 0x800000p-24f, time * 0x800000p-24f);
}



s32 BtlHit_CheckNear(HitChr *a, HitChr *b) {
    Vec4 pa;
    Vec4 pb;
    Vec4 d;
    f32 range;

    if (BtlChar_TestFlag(b, 0x42)) {
        return 0;
    }
    if (BtlChar_TestFlag(a, 0x4A)) {
        range = BtlCharApi_GetHeight(a->objId) * 0xa00000p-21f;
    } else if (BtlChar_TestFlag(a, 0x4B)) {
        range = BtlCharApi_GetHeight(a->objId) * 0x800000p-22f;
    } else {
        return 0;
    }
    if (range < 0xa00000p-19f) {
        range = 0xa00000p-19f;
    }
    if (0x960000p-16f < range) {
        range = 0x960000p-16f;
    }
    BtlCharApi_GetNodePos(a->objId, 3, &pa);
    BtlCharApi_GetNodePos(b->objId, 3, &pb);
    Vec4_Sub(&d, &pa, &pb);
    if (Vec3_Length(&d) < range) {
        BtlChar_SetFlag(a, 0x65);
        if (BtlChar_TestFlag(a, 0x4B)) {
            BtlChar_ClearFlag(a, 0x4B);
        }
    }
    return 0;
}


static inline s32 BtlHit_FormIndex(s32 n, HitGauge *g) {
    return n * 2 + (g->variant != 0);
}


extern int Port_PercentArmorActive(void), Port_PercentArmorTier(long long, long long);

extern int Port_WorldFinalRank(int);
extern long long Port_WorldFinalPower(int,long long),Port_CharaPowerValue(int,int);
static long long tournament_actor_power(int actor,int character,int costume){
 return Port_WorldFinalPower(Port_WorldFinalRank(actor),Port_CharaPowerValue(character,costume));
}
static int percent_armor_tier(int by, int at) {
    extern long long Port_CharaPowerValue(int, int);
    HitChr * __ptr32 __uptr attacker, * __ptr32 __uptr defender;
    HitMember * __ptr32 __uptr a, * __ptr32 __uptr d;
    if (by < 0 || at < 0 || by == at || by >= BtlChar_GetCount() || at >= BtlChar_GetCount())
        return 0;
    attacker = BtlChar_Get(by);
    defender = BtlChar_Get(at);
    a = attacker ? BtlMember_GetActive(attacker) : 0;
    d = defender ? BtlMember_GetActive(defender) : 0;
    if (!a || !d)
        return 0;
    return ({ __auto_type __r2l6 = (tournament_actor_power(at,d->chara, d->costume)); __auto_type __r2l7 = (tournament_actor_power(by,a->chara, a->costume)); Port_PercentArmorTier(__r2l7, __r2l6); });
}


/* Wide positive combat amounts. Round at the original formula boundaries.
   Split multiply/divide so a representable quotient never wraps. */
typedef long long D64;
static D64 DReal(double x){
    return !(x>0)?0:x>=0x1p63?9223372036854775807LL:(D64)x;
}
static int DNative(D64 v){return v>2147483647LL?2147483647:v<0?0:(int)v;}
static D64 DAdd(D64 a,D64 b){
    return b>0 && a>9223372036854775807LL-b?9223372036854775807LL:a+b;
}
static D64 DRatio(D64 v,int m,int n){
    if(v<=0 || m<=0 || n<=0)return 0;
    D64 q=v/n;
    if(q>9223372036854775807LL/m)return 9223372036854775807LL;
    return DAdd(q*m,(v%n)*m/n);
}
static D64 DScale(D64 v,float k){
    float old=(float)v*k;
    if(v<=2147483647 && old<0x1p31f)return DReal(old);
    return DReal((double)v*(double)k);
}
static D64 DRound(D64 v){return v<10 || !(v%10)?v:DAdd(v,10-v%10);}
D64 Port_PercentImpact64(int by, int at, int profile, int costume, D64 amount) {
    extern long long Port_CharaPowerValue(int, int);
    if(amount <= 0 || !Port_PercentArmorActive() || by<0 || at<0 || by==at ||
       by>=BtlChar_GetCount() || at>=BtlChar_GetCount()) return amount;
    __typeof__(BtlChar_Get(0)) src=BtlChar_Get(by), dst=BtlChar_Get(at);
    if(!src || !dst) return amount;
    __typeof__(BtlMember_GetActive(src)) a=BtlMember_GetActive(src), b=BtlMember_GetActive(dst);
    if(!a || !b) return amount;
    long long attack=tournament_actor_power(by,profile>=0?profile:a->chara,profile>=0?costume:a->costume);
    long long defense=tournament_actor_power(at,b->chara,b->costume);
    if(attack<=0 || defense<=attack || Port_PercentArmorTier(attack,defense)!=2) return amount;
    unsigned long long x=attack, y=defense, value=0;
    if(x <= (~0ULL)/(unsigned long long)amount) value=x*(unsigned long long)amount/y;
    else {
        /* Long division of amount*x by y; signed input powers leave one carry bit. */
        unsigned long long rem=0;
        for(unsigned long long bit=1ULL<<62;bit;bit>>=1) {
            value*=2; rem*=2;
            if(rem>=y){rem-=y; ++value;}
            if((unsigned long long)amount&bit){rem+=x; if(rem>=y){rem-=y; ++value;}}
        }
    }
    return value?(D64)value:1;
}

extern int Port_DragonPowerTier(int,int);
int Port_PowerArmorStopsDamage(int by, int at) {
    {int tier=Port_DragonPowerTier(by,at);if(tier>=0)return tier>=2;}
    return Port_PercentArmorActive() && percent_armor_tier(by, at) == 2;
}


int Port_PowerArmorTier(int by,int at){
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_StoryHeld(int),Port_SequencePartner(int);
 extern long long Port_CharaPowerValue(int,int);extern int Port_StoryActorPower(int,int);
 HitChr * __ptr32 __uptr atk,* __ptr32 __uptr def;HitMember * __ptr32 __uptr a,* __ptr32 __uptr d;long long ap,dp;int eraA,eraD;
 if(by<0||at<0||by==at||by>=BtlChar_GetCount()||at>=BtlChar_GetCount()||Port_NetActive()||BattleReplay_IsActive())return 0;
 if(Port_StoryHeld(by)||Port_StoryHeld(at)||Port_SequencePartner(by)>=0||Port_SequencePartner(at)>=0)return 0;
 {int tier=Port_DragonPowerTier(by,at);if(tier>=0)return tier;}
 if (Port_PercentArmorActive()) return percent_armor_tier(by, at);
 atk=BtlChar_Get(by);def=BtlChar_Get(at);if(!atk||!def)return 0;
 a=BtlMember_GetActive(atk);d=BtlMember_GetActive(def);if(!a||!d)return 0;
 ap=Port_CharaPowerValue(a->chara,a->costume);dp=Port_CharaPowerValue(d->chara,d->costume);
 extern long long Port_WorldFinalPower(int,long long);extern int Port_WorldFinalRank(int);ap=Port_WorldFinalPower(Port_WorldFinalRank(by),ap);dp=Port_WorldFinalPower(Port_WorldFinalRank(at),dp);eraA=Port_StoryActorPower(by,a->chara);eraD=Port_StoryActorPower(at,d->chara);if(eraA>0)ap=eraA;if(eraD>0)dp=eraD;
 {extern int Port_BattleScaleMode(void);int mode=Port_BattleScaleMode();if(mode<2)return 0;}
 return PA_Tier(ap,dp);
}
int Port_Case07PowerTier(int source, int target) {
    {int tier=Port_DragonPowerTier(source,target);if(tier>=0)return tier;}
    if (Port_PercentArmorActive())
        return percent_armor_tier(source, target);
    extern int Port_BattleScaleMode(void);
    extern long long Port_CharaPowerValue(int, int);
    HitMember * __ptr32 __uptr a = BtlMember_GetActive(BtlChar_Get(source));
    HitMember * __ptr32 __uptr d = BtlMember_GetActive(BtlChar_Get(target));
    if (Port_BattleScaleMode() < 2 || !a || !d)
        return 0;
    return ({ __auto_type __r2l8 = (tournament_actor_power(target,d->chara, d->costume)); __auto_type __r2l9 = (tournament_actor_power(source,a->chara, a->costume)); PA_Tier(__r2l9, __r2l8); });
}


long long Port_CombatPowerGapForProfile(int by, int at, int profile, int costume) {
    extern int Port_BattleScaleMode(void), Port_NetActive(void), BattleReplay_IsActive(void);
    extern int Port_StoryActive(void), Port_ScenarioActive(void);
    extern long long Port_CharaPowerValue(int, int);
    HitChr * __ptr32 __uptr attacker, * __ptr32 __uptr defender;
    HitMember * __ptr32 __uptr a, * __ptr32 __uptr d;
    long long attackPower, defensePower;

    if (by < 0 || at < 0 || by == at || by >= BtlChar_GetCount() || at >= BtlChar_GetCount())
        return 0;
    if (Port_StoryActive() || Port_ScenarioActive() || Port_NetActive() || BattleReplay_IsActive() ||
        Port_BattleScaleMode() < 2 || Port_PercentArmorActive())
        return 0;
    attacker = BtlChar_Get(by);
    defender = BtlChar_Get(at);
    a = attacker ? BtlMember_GetActive(attacker) : 0;
    d = defender ? BtlMember_GetActive(defender) : 0;
    if (!a || !d)
        return 0;
    attackPower = tournament_actor_power(by,profile>=0?profile:a->chara,profile>=0?costume:a->costume);
    defensePower = tournament_actor_power(at,d->chara, d->costume);
    return PA_Tier(attackPower, defensePower) == 2 ? defensePower / attackPower : 0;
}
long long Port_CombatPowerGap(int by,int at){
    return Port_CombatPowerGapForProfile(by,at,-1,0);
}



int Port_PowerArmorProtectsFinish(int by, int at) {
    return Port_PowerArmorStopsDamage(by, at) || Port_CombatPowerGap(by, at) != 0;
}





s32 BtlHit_CheckGrab(HitChr *a, HitChr *b) {
    Vec4 pa;
    Vec4 pb;
    Vec4 d;
    s32 dir;
    s32 n;
    f32 range;
    u32 flags;
    s32 t;
    HitGauge * __ptr32 __uptr g;
    s32 is800;

    if (BtlChar_TestFlag(b, 0x42)) {
        return 0;
    }
    dir = -1;
    if (BtlChar_TestFlag(a, 0x4C)) {
        dir = 0;
    }
    if (BtlChar_TestFlag(a, 0x4D)) {
        dir = 1;
    }
    if (dir < 0) {
        return 0;
    }
    BtlChar_ClearFlag(a, 0x4C);
    BtlChar_ClearFlag(a, 0x4D);

    if(Port_PowerArmorTier(a->player,b->player)>=2)return 0;

    n = BtlMember_GetActive(b)->costume;
    n = ({ __auto_type __r2l10 = (BtlMember_GetActiveGauge(b)); __auto_type __r2l11 = (n); BtlHit_FormIndex(__r2l11, __r2l10); });
    if (BtlParam_GetFlags(b) & (0x1000000 << n)) {
        return 0;
    }
    if (BtlChar_TestFlag(b, 0x137)) {
        return 0;
    }
    range = 0xc80000p-17f;
    BtlCharApi_GetNodePos(a->objId, 3, &pa);
    BtlCharApi_GetNodePos(b->objId, 3, &pb);
    Vec4_Sub(&d, &pa, &pb);
    if (range < Vec3_Length(&d)) {
        return 0;
    }
    flags = BtlAnim_GetFlags(BtlAnim_GetId(b));
    is800 = flags & 0x800;
    t = flags & 0x8000;
    if (!is800) {
        t = BtlHit_IsFromBehind(a, b);
    }
    if (t) {
        t = 0;
        goto end;
    }
    t = BtlSkill_GetFrames(a, dir);
    b->react.back = 0;
    b->react.unk48 = t;
    b->react.yaw = BtlChar_GetPos(a)->yaw;
    BtlChar_PlayVoice(b, 0);
    if (is800) {
        b->react.reaction = 0xE;
    } else {
        b->react.reaction = 9;
    }
    BtlChar_ClearFlag(b, 5);
    t = 1;
end:
    return t;
}


s32 BtlHit_Stub(void) {
    return 1;
}



s32 BtlHit_CheckTouch(HitChr *a, HitChr *b) {
    Vec4 d;
    f32 h[2];
    f32 k;
    s32 hit;
    f32 dist;
    HitPose * __ptr32 __uptr pb;

    if (BtlChar_TestFlag(b, 0x42)) {
        return 0;
    }
    if (!BtlChar_TestFlag(a, 0x4F)) {
        return 0;
    }
    k = 0x999999p-23f;
    hit = BtlMove_IsBlockedByOpponent(a) != 0;
    pb = BtlChar_GetPos(b);
    ({ __auto_type __r2l12 = (&BtlChar_GetPos(a)->pos); __auto_type __r2l13 = (&pb->pos); __auto_type __r2l14 = (&d); Vec4_Sub(__r2l14, __r2l13, __r2l12); });
    dist = BtlUtil_LengthXZ(&d);
    dist -= BtlCharApi_GetRadius(a->objId) * k;
    dist -= BtlCharApi_GetRadius(b->objId) * k;
    if (dist < 0x0p0f) {
        h[0] = BtlCharApi_GetHeight(a->objId) * k;
        h[1] = BtlCharApi_GetHeight(b->objId) * k;
        if (-h[0] < d.y && d.y < h[1]) {
            hit = 1;
        }
    }
    if (hit) {
        BtlChar_SetFlag(a, 0x65);
        BtlChar_ClearFlag(a, 0x4F);
    }
    return hit;
}



s32 BtlHit_IsVoid(HitChr *atk, HitChr *def) {
    s32 k = BtlAtk_GetId(atk);
    s32 behind;
    u32 flags;

    if (BtlChar_TestFlag(atk, 0xBA)) {
        return 1;
    }
    if (k == 0x55) {
        if (BtlChar_TestFlag(def, 0x43)) {
            return 1;
        }
    } else {
        if (BtlChar_TestFlag(def, 0x42)) {
            return 1;
        }
    }
    behind = BtlHit_IsFromBehind(atk, def);
    flags = BtlAnim_GetFlags(BtlAnim_GetId(def));
    if (BtlAtk_GetId(atk) == 0x56) {
        if (flags & 0x800) {
            if (flags & 0x8000) {
                return 1;
            }
        }
        if (behind) {
            return 1;
        }
    }
    return 0;
}






s32 BtlHit_CheckDodge(HitChr *atk, HitChr *def) {
    u32 flags;
    u32 st;
    s32 lvl;
    s32 half;
    s32 on;
    s32 done;
    s32 strike;
    s32 free;
    s32 counted;
    s32 paid;
    s32 dir;

    if (!BtlChar_IsFree(def)) {
        return 0;
    }
    if (BtlChar_TestFlag(def, 0x5A)) {
        return 0;
    }
    st = BtlAnim_GetFlags(BtlAnim_GetId(def));
    on = 0;
    if (st & 0xB1) {
        on = 1;
    }
    if (st & 0x200000) {
        s32 d = BtlChar_GetObj(def)->hitNo;
        d ^= ~BtlChar_GetObj(def)->unkCAC;
        if (d == 0) {
            on = 1;
        }
        if (BtlChar_TestFlag(def, 0x60)) {
            on = 1;
        }
    }
    if (on) {
        flags = BtlAtk_GetFlags(atk);
        done = 0;
        strike = 0;
        free = 0;
        counted = 0;
        paid = 0;
        lvl = def->unk1068;
        half = 0;
        if (flags & 0x4000000) {
            half = 1;
        }
        lvl -= half;
        if (lvl > 0 && (flags & 1) && BtlHit_GetHitNo(atk) == 0) {
            BtlChar_SetFlag(def, 0x12C);
            done = 1;
            free = 1;
            if (flags & 0x100000) {
                paid = BtlMember_HasKi(def, 20000) != 0;
            }
        }
        if (!done) {
            if (def->dodges > 0) {
                def->dodges--;
                done = 1;
                counted = 1;
            }
            if (def->dodgesB > 0) {
                def->dodgesB--;
                done = 1;
                strike = 1;
                counted = 1;
            }
            if (BtlChar_TestFlag(def, 0x56)) {
                done = 1;
                counted = 1;
            }
            if (BtlChar_TestFlag(def, 0x57)) {
                done = 1;
            }
        }
        if (done) {
            if (paid) {
                BtlChar_SetFlag(def, 0x7C);
                BtlMember_SpendKi(def, 20000, 0);
            } else if (strike) {
                BtlChar_SetFlag(def, 0x77);
            } else {
                if (flags & 0x800000) {
                    dir = BtlChar_FrameMod(2);
                    if (BtlInput_IsHeld(def, 0x40)) {
                        dir = 0;
                    }
                    if (BtlInput_IsHeld(def, 0x80)) {
                        dir = 1;
                    }
                } else {
                    dir = BtlChar_FrameMod(3);
                    if (BtlInput_IsHeld(def, 0x40)) {
                        dir = 0;
                    }
                    if (BtlInput_IsHeld(def, 0x80)) {
                        dir = 1;
                    }
                    if (BtlInput_IsHeld(def, 0x20)) {
                        dir = 2;
                    }
                }
                switch (dir) {
                case 0:
                    BtlChar_SetFlag(def, 0x74);
                    break;
                case 1:
                    BtlChar_SetFlag(def, 0x75);
                    break;
                case 2:
                    BtlChar_SetFlag(def, 0x76);
                    break;
                }
                if (flags & 0x1000000) {
                    BtlChar_SetFlag(def, 0x78);
                }
            }
            if (free && BtlMember_HasAbility(def, 0x21)) {
                BtlMember_AddBlast(def, 100000);
            }
            if (counted) {
                switch (def->unkE0C) {
                case 0:
                    BtlChar_SetFlag(def, 0xDE);
                    break;
                case 1:
                    BtlChar_SetFlag(def, 0xDF);
                    break;
                }
            }
            return 1;
        }
    }
    if (BtlChar_TestFlag(def, 0x4E) && (BtlParam_GetFlags2(def) & 0x80) && BtlParam_GetUnk2(atk) != 4 &&
        !BtlHit_IsFromBehind(atk, def) && (u32)BtlAtk_GetId(atk) < 0xB) {
        BtlChar_SetFlag(def, 0x7D);
        BtlChar_SetFlag(atk, 0x7E);
        if (BtlChar_GetObj(atk)->hitNo == 0) {
            BtlMember_SpendKi(atk, 2000, 0);
        }
        return 1;
    }
    return 0;
}


s32 BtlHit_CheckArmor(HitChr *atk, HitChr *def) {
    s32 ret;

    if (!(BtlAnim_GetFlags(BtlAnim_GetId(def)) & 0x200)) {
        return 0;
    }
    ret = 0;
    if (BtlAtk_GetFlags(atk) & 2) {
        ret = 1;
    }
    return ret;
}


s32 BtlHit_CheckRepel(HitChr *atk, HitChr *def) {
    if (BtlChar_TestFlag(def, 0x59) || BtlChar_TestFlag(def, 0x53)) {
        BtlChar_SetFlag(atk, 0x6F);
        return 1;
    }
    return 0;
}



s32 BtlHit_CheckGuard(HitChr *atk, HitChr *def, s32 *full) {
    s32 guard;
    s32 res;

    *full = 1;
    if (!BtlChar_IsFree(def)) {
        return 0;
    }
    guard = BtlColl_GetGuardKind(def);
    if (BtlChar_GetObj(atk)->hitNo == 0 && (BtlAnim_GetFlags(BtlAnim_GetId(def)) & 0x31) && def->unk1070 > 0) {
        BtlHit_ApplyGuard(atk, def, 8);
        *full = 0;
        return 1;
    }
    if (guard != 6) {
        if (BtlHit_IsFromBehind(atk, def)) {
            return 0;
        }
    }
    if (BtlChar_TestFlag(def, 0x40) && (u32)BtlAtk_GetId(atk) < 0xB) {
        BtlHit_ApplyGuard(atk, def, 1);
        return 1;
    }
    if (BtlChar_TestFlag(def, 0x41) && (BtlAtk_GetFlags(atk) & 0x10) && BtlInput_IsCmdHeld(def, 0x10)) {
        if (BtlInput_IsHeld(def, 0x10)) {
            switch (BtlAtk_GetGuardKindB(atk)) {
            case 0:
            case 2:
                BtlHit_ApplyGuard(atk, def, 2);
                return 1;
            }
        } else if (BtlInput_IsHeld(def, 0x20)) {
            switch (BtlAtk_GetGuardKindC(atk)) {
            case 0:
            case 2:
                BtlHit_ApplyGuard(atk, def, 3);
                return 1;
            }
        } else {
            switch (BtlAtk_GetGuardKindA(atk)) {
            case 0:
            case 2:
                BtlHit_ApplyGuard(atk, def, 4);
                return 1;
            }
        }
    }
    if (guard == 0) {
        return 0;
    }
    res = 0;
    switch (guard) {
    case 1:
        res = BtlAtk_GetGuardKindA(atk);
        break;
    case 2:
        res = BtlAtk_GetGuardKindB(atk);
        break;
    case 3:
        res = BtlAtk_GetGuardKindC(atk);
        break;
    case 5:
        res = BtlAtk_GetGuardKindE(atk);
        break;
    case 4:
        res = BtlAtk_GetBestGuardKind(atk);
        break;
    case 6:
        res = 0;
        break;
    }
    if (res == 3) {
        return 0;
    }
    switch (res) {
    case 0:
        BtlHit_ApplyGuard(atk, def, 0);
        break;
    case 1:
        BtlHit_ApplyGuard(atk, def, 5);
        break;
    case 2:
        BtlHit_ApplyGuard(atk, def, 6);
        break;
    case 4:
        BtlHit_ApplyGuard(atk, def, 7);
        break;
    }
    return 1;
}




s32 BtlHit_CheckThrowBreak(HitChr *atk, HitChr *def) {
    u32 st;

    if (BtlAtk_GetId(atk) != 0x55) {
        return 0;
    }
    if (BtlParam_GetUnk2(def) == 4) {
        BtlChar_SetFlag(atk, 0x7A);
        BtlCharSnd_PlayCommon(def, 0x44);
        BtlChar_PlayVoice(atk, 0);
        return 1;
    }
    if ((BtlParam_GetFlags(def) & 0x4000) && (BtlAtk_GetFlags(atk) & 0x4000)) {
        BtlChar_SetFlag(atk, 0x7A);
        BtlCharSnd_PlayCommon(def, 0x44);
        BtlChar_PlayVoice(atk, 0);
        return 1;
    }
    if (!BtlChar_IsFree(def)) {
        return 0;
    }
    st = BtlAnim_GetFlags(BtlAnim_GetId(def));
    if ((st & 0x31) && !(st & 0x800) && !BtlHit_IsFromBehind(atk, def) && def->unk1078 > 0) {
        BtlChar_SetFlag(atk, 0x7A);
        BtlChar_SetFlag(def, 0x79);
        BtlCharSnd_PlayCommon(def, 0x44);
        BtlChar_PlayVoice(atk, 0);
        BtlChar_PlayVoice(def, 0x11);
        return 1;
    }
    return 0;
}



void BtlHit_BeginFrame(HitChr *chr) {
    HitStatus * __ptr32 __uptr st = &chr->status;
    HitReact * __ptr32 __uptr react = &chr->react;
    HitObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    react->reaction = 1;
    if (BtlChar_TestFlag(chr, 0x2B)) {
        BtlChar_ClearFlag(chr, 0x60);
    }
    if (obj->hitNo >= 0) {
        if (st->lastHitNo != obj->hitNo) {
            BtlChar_ClearFlag(chr, 0x60);
        }
    } else {
        if (st->lastHitNo >= 0) {
            if (!BtlChar_TestFlag(chr, 0x60) && !BtlChar_TestFlag(chr, 0x2B) && obj->hitNo == ~obj->unkCAC) {
                BtlChar_SetHeldFlag(chr, 0x5C);
            }
        }
        BtlChar_ClearFlag(chr, 0x60);
    }
    st->lastHitNo = obj->hitNo;
}



s32 BtlHit_CheckClash(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        HitChr * __ptr32 __uptr a = BtlChar_Get(i);
        HitChr * __ptr32 __uptr b = BtlChar_Get(BtlOpp_GetPlayer(a));






        if (BtlChar_GetCount() > 2) {
            extern s32 Port_IsEnemy(s32 a, s32 b);
            extern s32 Port_ClashBusy(void);

            if (!Port_IsEnemy(i, b->player) || Port_ClashBusy() ||
                (!BtlMove_IsBlockedByOpponent(a) && BtlOpp_GetPlayer(b) != i)) {
                continue;
            }
        }

        if (BtlChar_TestFlag(a, 3)) {
            s32 same = 0;
            s32 mixed;

            if (BtlChar_TestFlag(a, 0x47) && BtlChar_TestFlag(b, 0x47)) {
                same = 1;
            }
            mixed = 0;
            if (BtlChar_TestFlag(a, 0x48) && BtlChar_TestFlag(b, 0x48)) {
                mixed = 1;
            }
            if (BtlChar_TestFlag(a, 0x47) && BtlChar_TestFlag(b, 0x48)) {
                mixed = 1;
            }
            if (BtlChar_TestFlag(a, 0x48) && BtlChar_TestFlag(b, 0x47)) {
                mixed = 1;
            }
            if ((same || mixed) && (BtlMove_IsBlockedByOpponent(a) || BtlMove_IsBlockedByOpponent(b))) {
                if (same) {
                    BtlChar_SetFlag(a, 0x61);
                    BtlChar_SetFlag(b, 0x61);
                    a->stopLen = 6;
                    b->stopLen = 6;
                    a->stopDelay = 0;
                    b->stopDelay = 0;
                    BtlCharSnd_PlayCommon(a, 0x4F);
                    BtlCharSnd_PlayCommon(b, 0x4B);
                } else {
                    BtlChar_SetFlag(a, 0x62);
                    BtlChar_SetFlag(b, 0x62);
                    a->stopLen = 2;
                    b->stopLen = 2;
                    a->stopDelay = 0;
                    b->stopDelay = 0;
                    BtlCharSnd_PlayCommon(a, 0x4F);
                    BtlCharSnd_PlayCommon(b, 0x4B);
                    BtlChar_SetFxBit(a, 0x2C);
                }

                if (BtlChar_GetCount() > 2) {
                    extern s32 Port_ClashPair(s32 a, s32 b);
                    Port_ClashPair(i, b->player);
                }

                BtlChar_SetFlag(a, 0x44);
                BtlChar_SetFlag(a, 0x45);
                BtlChar_SetFlag(a, 0x46);
                BtlChar_SetFlag(b, 0x44);
                BtlChar_SetFlag(b, 0x45);
                BtlChar_SetFlag(b, 0x46);
                return 1;
            }
        }
    }
    return 0;
}




extern int Port_NetActive(void), BattleReplay_IsActive(void), Port_StoryActive(void);
extern int Port_IsEnemy(int,int), BtlSuper_GetId(HitChr *,int);
int Port_ChangeLocal(void) {
    return !Port_NetActive() && !BattleReplay_IsActive() && !Port_StoryActive();
}
static int immune(int id) {
    switch(id) {
    case 100: case 103: case 128: case 129: case 130:
    case 156: case 252: case 253: case 263: return 1;
    default: return 0;
    }
}
typedef struct { int live,target,age,hit; Vec4 p,q,tip; float dist,travel; } Flight;
Flight flight[16];

extern float BtlSuper_GetShotSpeed(HitChr*,int);
extern int Port_Team(int),Port_FusionConsumedActor(int);
extern void Port_StoryFaceFrame(int,int);
extern void Port_Dbg2(const char*,int,int);
int Port_FlightHit(int i){return i>=0&&i<16&&flight[i].hit;}
int Port_FlightStep(int i){return i>=0&&i<16?flight[i].hit:0;}
int Port_FlightAge(int i){return i>=0&&i<16?flight[i].age:0;}
void Port_FlightReset(int i){
 if(i>=0&&i<16){Flight *f=&flight[i];
 
 if(f->hit){Port_StoryFaceFrame(i,0);Port_StoryFaceFrame(f->target,0);}
 f->live=f->age=f->hit=0;}
}
static Vec4 centerAt(HitChr * __ptr32 __uptr c,float height){
 Vec4 p=BtlChar_GetPos(c)->pos;p.y-=height*BtlCharApi_GetHeight(c->objId);p.w=1;return p;
}
static int beamResult[16];
int Port_OndaOwner(int obj){
 int i;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++){
  HitChr * __ptr32 __uptr a;
  if(!flight[i].live)continue;
  a=BtlChar_Get(i);
  if(a&&a->objId==obj)return i;
 }
 return -1;
}
int Port_OndaLaunch(int obj,Vec4 *at,Vec4 *dir){
 int i=Port_OndaOwner(obj);Flight *f;HitChr * __ptr32 __uptr a,* __ptr32 __uptr b;
 if(i<0)return 0;
 f=&flight[i];if(f->live!=2||f->hit||f->target>=BtlChar_GetCount())return -1;
 a=BtlChar_Get(i);b=BtlChar_Get(f->target);if(!b)return -1;
 BtlCharApi_GetNodePos(obj,3,at);at->w=1;
 f->p=f->tip=*at;f->q=centerAt(b,.56f);
 dir->x=f->q.x-at->x;dir->y=f->q.y-at->y;dir->z=f->q.z-at->z;dir->w=0;
 f->dist=Port_sqrtf(dir->x*dir->x+dir->y*dir->y+dir->z*dir->z);
 if(!(f->dist>.01f))return -1;
 dir->x/=f->dist;dir->y/=f->dist;dir->z/=f->dist;
 beamResult[i]=-2;f->live=1;f->age=0;f->travel=0;
 Port_Dbg2("onda launch / distance",i,(int)f->dist);
 return 1;
}
int Port_OndaAdvance(int obj,Vec4 *pos,float r){
 int i=Port_OndaOwner(obj),j,first=-1;Flight *f;float best=1.e8f,x,y,z,delta;
 if(i<0)return 1;
 f=&flight[i];if(f->hit||f->live!=1||beamResult[i]!=-2)return 1;
 x=pos->x-f->tip.x;y=pos->y-f->tip.y;z=pos->z-f->tip.z;delta=Port_sqrtf(x*x+y*y+z*z);
 if(delta<.01f)return 0;
 if(!f->age)Port_Dbg2("onda step / radius x100",(int)(delta*100),(int)(r*100));
 ++f->age;
 for(j=0;j<BtlChar_GetCount();j++){
  extern float Port_OndaContact(int,Vec4*,Vec4*,float);
  HitChr * __ptr32 __uptr c=BtlChar_Get(j);float hit;
  if(!c||i==j||Port_Team(j)==15||Port_FusionConsumedActor(j)||!BtlMember_GetActive(c)||BtlMember_GetActiveGauge(c)->health<=0)continue;
  hit=Port_OndaContact(c->objId,&f->tip,pos,r);
  /* A fast entrant can be at its new world position before the pose updates. */
  if(j!=f->target&&hit<0){
   Vec4 m=centerAt(c,.56f);
   float u=m.x-f->tip.x,v=m.y-f->tip.y,w=m.z-f->tip.z;
   float t=(u*x+v*y+w*z)/(delta*delta);
   if(t<0)t=0;if(t>1)t=1;
   u-=t*x;v-=t*y;w-=t*z;
   if(u*u+v*v+w*w<=r*r)hit=t*delta;
  }
  if(hit>=0&&hit<best){best=hit;first=j;}
 }
 f->tip=*pos;f->travel+=delta;
 if(first<0&&f->travel<f->dist+delta)return 0;
 Port_Dbg2("onda first / tick",first,f->age);
 beamResult[i]=first;return 1;
}
static int changeRay(HitChr * __ptr32 __uptr a,HitChr * __ptr32 __uptr target){
 int i=a->player,first;
 if(!target||i<0||i>=16||flight[i].live!=1)return -1;
 first=beamResult[i];if(first==-2)return -2;
 if(first!=target->player||first!=flight[i].target||!Port_IsEnemy(i,first)||immune(BtlMember_GetActive(target)->chara))return -1;
 return first;
}
int Port_OndaLink(int obj,Vec4 *a,Vec4 *b){
 extern int Port_StoryMouthPose(int,Vec4*,Vec4*);
 int i=Port_OndaOwner(obj);Vec4 f,g;
 if(i<0||flight[i].hit>56||beamResult[i]!=flight[i].target)return 0;
 if(!Port_StoryMouthPose(i,a,&f)||!Port_StoryMouthPose(flight[i].target,b,&g))return 0;

 {int victim=flight[i].hit<19; Vec4 d=victim?g:f;
 Vec4 *nearEnd=victim?b:a,*farEnd=victim?a:b;
 float side=victim?-1.f:1.f;
 float push=victim?1.03f:2.20f;
 nearEnd->x+=d.x*push;nearEnd->z+=d.z*push;nearEnd->y+=d.y*push-(victim?.52f:1.72f);
 if(!victim){nearEnd->x-=.36f*d.z;nearEnd->z+=.36f*d.x;}*farEnd=*nearEnd;
 farEnd->x+=d.x*12+side*d.z*19;farEnd->z+=d.z*12-side*d.x*19;
 farEnd->y+=d.y*12+10;
 }
 return 1;
}
int Port_FlightCam(Vec4 *eye,Vec4 *rot){
 int i;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++){
  Flight *f=&flight[i];HitChr * __ptr32 __uptr a,* __ptr32 __uptr b;Vec4 at;
  float dx,dz;
  if(!f->live||f->target<0||f->target>=BtlChar_GetCount())continue;
  a=BtlChar_Get(i);b=BtlChar_Get(f->target);if(!a||!b)continue;
  if(f->hit){
   if(BtlAct_GetCurrent(a)!=303&&BtlAct_GetCurrent(a)!=285){Port_FlightReset(i);continue;}
   if(f->hit>70)continue;
   
   {extern int Port_StoryMouthPose(int,Vec4*,Vec4*);
    int side=f->hit<19?f->target:i;
    Vec4 front;HitChr * __ptr32 __uptr c=side==i?a:b;
    float h=BtlCharApi_GetHeight(c->objId);
    if(!Port_StoryMouthPose(side,&at,&front))return 0;
    at.y-=.065f*h;at.w=1;*eye=at;
    eye->x+=h*(front.x*.31f+front.z*.05f);
    eye->z+=h*(front.z*.31f-front.x*.05f);
    eye->y+=h*(front.y*.31f-.075f);
   }
  }else continue;
  dx=at.x-eye->x;dz=at.z-eye->z;rot->x=Port_atan2f(eye->y-at.y,Port_sqrtf(dx*dx+dz*dz));rot->y=Port_atan2f(dx,dz);rot->z=rot->w=0;return 1;
 }
 return 0;
}
void Port_FlightFace(int i){
 if(i>=0&&i<16&&flight[i].hit)++flight[i].hit;
}

void Port_PrimeBeam(int i){
 if(i>=0&&i<16){int j=BtlOpp_GetPlayer(BtlChar_Get(i));if(j>=0&&j<BtlChar_GetCount()){flight[i].target=j;flight[i].live=2;}}
}
int Port_FlightEyes(int j){if(j>=0&&j<16&&flight[j].live)return 31;
 int i;for(i=0;i<16;i++)if(flight[i].hit&&(i==j||flight[i].target==j))return i==j?31:30;
 return -1;
}

int Port_NativeTip(int obj,Vec4 *tip,Vec4 *start,int fire){return 0;}
 int Port_BeamReleased(int i){return i>=0&&i<16&&flight[i].live==1;}
 int Port_OndaRole(void *obj){
 int i,j;
 for(i=0;i<16;i++)if(flight[i].live){
  if(i>=BtlChar_GetCount())continue;
  if(BtlChar_Get(i)&&BtlChar_GetObj(BtlChar_Get(i))==obj)return i+1;
  j=flight[i].target;
  if(flight[i].hit&&j>=0&&j<BtlChar_GetCount()&&BtlChar_Get(j)&&BtlChar_GetObj(BtlChar_Get(j))==obj)return -(j+1);
 }
 return 0;
 }
 int Port_OndaDim(void){int i;for(i=0;i<16;i++)if(flight[i].live)return flight[i].hit>50?0:95;return 0;}
 s32 BtlHit_CheckRush(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        HitChr * __ptr32 __uptr a = BtlChar_Get(i);
        HitChr * __ptr32 __uptr b = BtlChar_Get(BtlOpp_GetPlayer(a));
        u32 st;
        s32 tech;
        u32 tf;
        s32 flag;
        s32 authored = 0;

        if (!BtlChar_TestFlag(a, 0x49)) {
            continue;
        }
        if (BtlAct_GetCurrentClass(a)==4 && BtlSuper_GetId(a,4)==640 && Port_ChangeLocal()) {
            int result=changeRay(a,b);if(result==-2)continue;if(result<0)goto miss;
        } else if (!BtlMove_IsBlockedByOpponent(a)) {
            continue;
        }
        BtlAnim_GetFlags(BtlAnim_GetId(a));
        st = BtlAnim_GetFlags(BtlAnim_GetId(b));
        tech = BtlAct_GetCurrentClass(a);
        tf = BtlSuper_GetFlags(a, tech);

        {extern int Port_StoryAuthoredVictim(int,int,int);authored=Port_StoryAuthoredVictim(a->player,b->player,tech);}




        if (BtlChar_TestFlag(b, 0x42) || (st & 0x800)) {
            goto miss;
        }
        if (BtlChar_TestFlag(b, 0x49) && BtlChar_TestFlag(b, 0xA5) && !BtlChar_TestFlag(a, 0xA5)) {
            goto miss;
        }
        if ((BtlParam_GetUnk2(b) == 4 && !(tf & 0x8000000)) || BtlChar_TestFlag(b, 0x59)) {
            BtlChar_SetFlag(a, 0x64);
            BtlChar_SetFlag(a, 0x129);
            continue;
        }
        if (!authored && Ui17(b->player,a->player,1,tech))goto miss;
        if (!authored && BtlChar_IsFree(b) && b->unk107C > 0) {
            if (BtlChar_TestFlag(a, 0xA5)) {
                if ((st & 0x31) && !BtlHit_IsFromBehind(a, b)) {
                    BtlChar_SetFlag(a, 0x7A);
                    BtlChar_SetFlag(b, 0x79);
                    BtlCharSnd_PlayCommon(b, 0x44);
                    BtlChar_PlayVoice(a, 0);
                    BtlChar_PlayVoice(b, 0x11);
                    continue;
                }
            } else {
                if ((st & 0xB1) && !BtlChar_TestFlag(b, 0x5A)) {
                    BtlChar_SetFlag(a, 0x63);
                    if (BtlChar_FrameMod(2)) {
                        flag = 0x74;
                    } else {
                        flag = 0x75;
                    }
                    BtlChar_SetFlag(b, flag);
                    if (BtlMember_HasAbility(b, 0x22)) {
                        BtlMember_AddBlast(b, 100000);
                    }
                    continue;
                }
            }
        }
        if (!authored && BtlChar_IsFree(b) && !BtlChar_TestFlag(b, 0x5A)) {
            s32 n0 = 0;
            s32 n1 = 0;

            if (b->dodges > 0) {
                n0 = 1;
            }
            if (b->dodgesB > 0) {
                n1 = 1;
            }

            if ((n0 || n1) && (st & 0xB1)) {
                if (n0) {
                    b->dodges--;
                }
                if (n1) {
                    b->dodgesB--;
                }
                BtlChar_SetFlag(a, 0x63);
                if (n0) {
                    if (BtlChar_FrameMod(2)) {
                        flag = 0x74;
                    } else {
                        flag = 0x75;
                    }
                    BtlChar_SetFlag(b, flag);
                }
                if (n1) {
                    BtlChar_SetFlag(b, 0x77);
                }
                switch (b->unkE0C) {
                case 0:
                    BtlChar_SetFlag(b, 0xDE);
                    break;
                case 1:
                    BtlChar_SetFlag(b, 0xDF);
                    break;
                }
                continue;
            }
        }
        if (!authored && BtlColl_IsGuarding(b) && !BtlHit_IsFromBehind(a, b) && !(tf & 1) && !BtlChar_TestFlag(a, 0xA5)) {
            BtlChar_SetFlag(a, 0x6F);
            BtlChar_SetFlag(a, 0x129);
            BtlChar_SetFxBit(b, 0x20);
            BtlChar_SetFlag(b, 0x6D);
            BtlCharSnd_PlayCommon(a, 0x42);
            BtlChar_SetFlag(b, 0x94);
            b->react.turnYaw = BtlUtil_WrapAngle(BtlChar_GetPos(a)->yaw + 0xc90fdap-22f);
            b->react.turnPitch = 0;
            BtlMember_SpendKi(b, 20000, 0);
            if (BtlMember_IsKiEmpty(b)) {
                BtlChar_SetHeldFlag(b, 0xBE);
            }
            continue;
        }
        if (!BtlChar_TestFlag(a, 3)) {
        miss:
            BtlChar_SetFlag(a, 0x63);
            continue;
        }
        if (BtlColl_StartThrow(a, b, tech, tf)) { if(tech==4&&a->player<16&&flight[a->player].live)flight[a->player].hit=1;
            return 1;
        }
    }
    return 0;
}


void BtlHit_CheckProximityAll(void) {
    s32 i;
    s32 j;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        for (j = 0; j < BtlChar_GetCount(); j++) {
            if (i != j) {
                HitChr * __ptr32 __uptr a = BtlChar_Get(i);
                HitChr * __ptr32 __uptr b = BtlChar_Get(j);

                BtlHit_CheckNear(a, b);
                BtlHit_CheckGrab(a, b);
                BtlHit_CheckTouch(a, b);
            }
        }
    }
}




void BtlHit_TestHit(HitChr *chr) {
    HitStatus * __ptr32 __uptr st = &chr->status;
    HitObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 full;

    if (BtlChar_TestFlag(chr, 0x60)) {
        return;
    }
    if (BtlAtk_GetId(chr) == -1) {
        return;
    }
    if ((obj->work->unk18020 & 0xF000000) || BtlChar_TestFlag(chr, 0x65)) {
        s32 ok = 0;
        s32 oppIdx = BtlOpp_GetPlayer(chr);
        HitChr * __ptr32 __uptr opp = BtlChar_Get(oppIdx);




        s32 other = 0;
        if (BtlChar_GetCount() >= 3) {
            extern void Port_TargetHit(s32 attacker, s32 victim);
            extern s32 Port_IsEnemy(s32 a, s32 b);

            s32 k;
            unsigned int touched = Port_BodyObjectValid(chr->objId) ? gPortBodyTouch[chr->objId] : 0;
            s32 hit = (touched & Port_BodyObjectBit(opp->objId)) != 0;
            if (!hit) {
                for (k = 0; k < BtlChar_GetCount(); k++) {
                    HitChr * __ptr32 __uptr c = BtlChar_Get(k);
                    if (k != oppIdx && Port_IsEnemy(chr->player, k) && (touched & Port_BodyObjectBit(c->objId))) {
                        oppIdx = k;
                        opp = c;
                        other = 1;
                        hit = 1;
                        break;
                    }
                }
            }
            if (!hit && !BtlChar_TestFlag(chr, 0x65)) {
                other = -1;
            } else {
                Port_TargetHit(chr->player, oppIdx);
            }
        }


        if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) < 0xc90fdap-23f) {
            ok = 1;
        }
        if (BtlAtk_GetFlags(chr) & 8) {
            ok = 1;
        }

        if (other) {
            ok = other > 0;
        }

        if (ok) {
            BtlChar_SetHeldFlag(chr, 0x60);



            if (BtlHit_IsVoid(chr, opp) || BtlHit_CheckDodge(chr, opp) || BtlHit_CheckArmor(chr, opp) ||
                BtlHit_CheckRepel(chr, opp)) {
                BtlChar_SetHeldFlag(chr, 0x5C);
            } else if (BtlHit_CheckGuard(chr, opp, &full)) {
                if (full) {
                    ({ __auto_type __r2l15 = (chr->player); __auto_type __r2l16 = (BtlAtk_GetGuardDamage(chr)); __auto_type __r2l17 = (opp); Port_CombatDamageFrom(__r2l17, __r2l16, 0xC, __r2l15); });
                }
            } else if (!BtlHit_CheckThrowBreak(chr, opp)) {
                st->target = oppIdx;
            }
        }
    }
    if (BtlChar_TestFlag(chr, 0x65)) {
        chr->status.contact++;
    }
}




static s32 Port_ChargedQteTrade(HitChr*a,HitChr*b){
 extern s32 Port_NetActive(void),BattleReplay_IsActive(void),Battle_GetMode(void),BtlSeq_GetState(void),Port_IsEnemy(s32,s32),Port_ClashBusy(void),Port_ClashPair(s32,s32),Port_VanishPathsReady(void);
 s32 aa=BtlAct_GetCurrent(a),bb=BtlAct_GetCurrent(b);
 if(Port_NetActive()||BattleReplay_IsActive()||Battle_GetMode()==1||BtlSeq_GetState()!=3||Port_ClashBusy()||!Port_IsEnemy(a->player,b->player))return 0;
 if(aa<0x47||aa>0x4C||bb<0x47||bb>0x4C||!(a->unkD78>0x0p0f)||!(b->unkD78>0x0p0f))return 0;
 if(BtlMember_GetActiveGauge(a)->health<=0||BtlMember_GetActiveGauge(b)->health<=0||!Port_VanishPathsReady()||!Port_ClashPair(a->player,b->player))return 0;
 BtlChar_SetFlag(a,0x62);BtlChar_SetFlag(b,0x62);
 a->stopLen=b->stopLen=2;a->stopDelay=b->stopDelay=0;
 BtlChar_SetFxBit(a,0x2C);BtlChar_SetFxBit(b,0x2C);
 return 1;
}




void BtlHit_ResolveTrades(void) {
    s32 i;
    s32 j;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        for (j = i + 1; j < BtlChar_GetCount(); j++) {
            HitChr * __ptr32 __uptr a = BtlChar_Get(i);
            HitChr * __ptr32 __uptr b = BtlChar_Get(j);
            HitStatus * __ptr32 __uptr sa = &a->status;
            HitStatus * __ptr32 __uptr sb = &b->status;

            if (sa->target == b->player && sb->target == a->player) {

                if(Port_ChargedQteTrade(a,b)){
                    s32 k;sa->target=sb->target=-1;
                    for(k=0;k<BtlChar_GetCount();k++){HitStatus* __ptr32 __uptr s=&BtlChar_Get(k)->status;if(s->target==a->player||s->target==b->player)s->target=-1;}
                    return;
                }

                s32 pa = BtlAtk_GetPriority(a);
                s32 pb = BtlAtk_GetPriority(b);

                if (pa > pb) {
                    sb->target = -1;
                } else if (pa < pb) {
                    sa->target = -1;
                } else {
                    sa->target = -1;
                    sb->target = -1;
                    BtlChar_SetFxBit(a, 0x22);
                    BtlChar_SetFxBit(b, 0x22);
                    ChrCam_AddShake(a, 0x800000p-22f, 0x999999p-25f);
                    ChrCam_AddShake(b, 0x800000p-22f, 0x999999p-25f);
                    BtlChar_Vibrate(a, 0x800000p-23f, 0xccccccp-27f);
                    BtlChar_Vibrate(b, 0x800000p-23f, 0xccccccp-27f);
                    BtlChar_SetHeldFlag(a, 0x5D);
                    BtlChar_SetHeldFlag(b, 0x5D);
                }
            }
        }
    }
}
# 1316 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c"
extern void Port_Fx_Arm(int objId, int kind, int scaleQ8, int spit);







static int port_blood_powerful(s32 id, s32 react) {
    if (id >= 0x13 && id <= 0x21) {
        return 1;
    }
    if (id >= 0x67 && id <= 0x6B) {
        return 1;
    }
    if (id >= 0x4E && id <= 0x52) {
        return 1;
    }
    if (id >= 0x7E && id <= 0x86) {
        return 1;
    }
    if (react >= 23 && react <= 28) {
        return 1;
    }
    return 0;
}

static void port_blood_arm(HitChr *atk, s32 react, s32 kind) {
    s32 fx, dmg, id;
    float scale;
    int spit;
    HitMember * __ptr32 __uptr dm;

    if (react <= 2 || kind == 0x55 || kind == 0x56) {
        return;
    }
    fx = BtlAtk_GetHitFxKind(atk);
    if (fx < 1 || fx > 5) {
        return;
    }
    id = BtlAtk_GetId(atk);
    if (!port_blood_powerful(id, react)) {
        return;
    }


    if (Port_PowerArmorTier(atk->player, atk->status.target) != 0) {
        return;
    }

    dm = BtlMember_GetActive(BtlChar_Get(atk->status.target));
    if (dm == 0 || Blood_None(dm->chara)) {
        return;
    }
    dmg = BtlAtk_GetDamage(atk);
    if (dmg <= 0) {
        return;
    }
    scale = 0x8cccccp-24f + (float)dmg / 0xe10000p-14f;
    if (scale > 0xb33333p-23f) {
        scale = 0xb33333p-23f;
    }
    spit = 0;


    {HitChr* __ptr32 __uptr def=BtlChar_Get(atk->status.target);Vec4 p,from,d;
     extern void BtlCharApi_GetNodePos(s32,s32,Vec4*),BtlCharApi_GetPos(s32,Vec4*);
     extern f32 BtlCharApi_GetHeight(s32),BtlCharApi_GetGroundY(s32);
     extern void Port_Fx_WorldSpit(const Vec4*,const Vec4*,int);
     float len,h;if(!def)return;h=BtlCharApi_GetHeight(def->objId);
     BtlCharApi_GetNodePos(def->objId,0x10,&p);BtlCharApi_GetPos(atk->objId,&from);
     d.x=p.x-from.x;d.y=(-0xf5c28fp-27f);d.z=p.z-from.z;len=Port_sqrtf(d.x*d.x+d.z*d.z);
     if(len>0xa3d70ap-30f){d.x/=len;d.z/=len;}else{d.x=0;d.z=1;}
     p.x-=d.x*h*0xb851ebp-26f;p.z-=d.z*h*0xb851ebp-26f;d.w=BtlCharApi_GetGroundY(def->objId);
     {

      int br,bg,bb;extern void Port_Fx_SetTint(int,int,int),Port_Fx_ResetTint(void);
      Blood_Color(dm->chara,&br,&bg,&bb);Port_Fx_SetTint(br,bg,bb);
      extern int Port_CombatSpray(int,int,int),Port_ScenarioActive(void);
      if(Port_StoryActive()||Port_ScenarioActive()||!Port_CombatSpray(atk->status.target,(int)(scale*80),0))
          Port_Fx_WorldSpit(&p,&d,(int)(h*scale*0x800000p-15f));
      Port_Fx_ResetTint();}
    }
}


void BtlHit_ApplyHit(HitChr *atk) {
    s32 drain = 0;
    s32 launch = 0;
    HitChr * __ptr32 __uptr def;
    HitObj * __ptr32 __uptr dobj;
    s32 kind;
    s32 af;
    s32 state;
    u32 st;
    f32 yaw;
    s32 back;
    s32 react;
    f32 power;
    f32 time;
    f32 a;
    f32 b;

    if (atk->status.target < 0) {
        return;
    }
    def = BtlChar_Get(atk->status.target);
    dobj = BtlChar_GetObj(def);
    kind = BtlAtk_GetId(atk);
    if(def){
     if(Ui17(def->player,atk->player,0,kind))return;
    }
    af = BtlAtk_GetFlags(atk);
    state = BtlAnim_GetId(def);
    st = BtlAnim_GetFlags(state);
    if (af & 0x10000000) {
        yaw = BtlOpp_GetYaw(atk);
    } else {
        yaw = BtlChar_GetPos(atk)->yaw;
    }
    back = BtlHit_IsFromBehind(atk, def);
    if (st & 0x1000) {
        react = BtlAtk_GetReactionD(atk);
    } else if (st & 0x2000) {
        react = BtlAtk_GetReactionE(atk);
    } else if ((st & 0x4000) || BtlAct_GetCurrent(def) == 0xDF) {
        react = BtlAtk_GetReactionC(atk);
    } else if ((u32)(state - 0xAE) < 2 || (st & 0x200)) {
        react = BtlAtk_GetReactionG(atk);
    } else {
        s32 lvl = 0;

        if (BtlParam_GetFlags(def) & 4) {
            lvl = 1;
        }
        if (BtlParam_GetFlags(def) & 8) {
            lvl--;
        }
        if (BtlParam_GetFlags(atk) & 4) {
            lvl--;
        }
        if (BtlParam_GetFlags(atk) & 8) {
            lvl++;
        }
        if (BtlAct_TestPoweredSkill(def, 0x40)) {
            lvl++;
        }
        if (def->unkE14 > 0) {
            lvl++;
        }
        if (BtlMember_HasAbility(def, 0x46)) {
            lvl++;
        }
        if (BtlAct_TestPoweredSkill(atk, 0x100)) {
            lvl--;
        }
        if (BtlMember_HasAbility(atk, 0x47)) {
            lvl--;
        } else if (BtlMember_HasAbility(atk, 0x70)) {
            if (BtlChar_TestFlag(atk, 6)) {
                lvl--;
            }
        }
        lvl -= BtlAtk_GetUnk2C(atk);
        if (lvl > 0 && (af & 4)) {
            react = 2;
            if (BtlParam_GetFlags(def) & 4) {
                drain = 1;
            }
        } else if (st & 0x800) {
            react = BtlAtk_GetReactionB(atk);
        } else if (st & 0x100) {
            if (back || (BtlObjAnim_QueryEvent(dobj, 1, 0, 3) && dobj->hitNo == ~dobj->unkCAC)) {
                react = BtlAtk_GetReaction(atk);
            } else {
                react = BtlAtk_GetReactionF(atk);
            }
        } else {
            react = BtlAtk_GetReaction(atk);
        }
    }
    if (react == 1) {
        BtlChar_SetHeldFlag(atk, 0x5C);
        return;
    }
    if (react == 0x14) {
        if (BtlParam_GetFlags(atk) & 0x200) {
            react = 0x25;
        }
    }
    switch (react) {
    case 0x14:
    case 0x15:
    case 0x16:
    case 0x25:
    case 0x31:
        launch = 1;
        break;
    default:
        if (def->unkE18 > 0) {
            react = 2;
        }
        break;
    }



    if (react != 2 && kind != 0x55 && kind != 0x56) {
        extern int Port_StoryPunchArmor(int by, int at, int kind, int react, int byChara);
        HitMember * __ptr32 __uptr m = BtlMember_GetActive(atk);

        if (Port_StoryPunchArmor(atk->player, def->player, kind, react, m ? m->chara : -1)) {
            react = 2;
            launch = 0;
        }
    }


    {int tier=Port_PowerArmorTier(atk->player,def->player);
     if(tier>=2||(tier==1&&({ __auto_type __r2l18 = (react); __auto_type __r2l19 = (BtlAct_GetCurrent(atk)); __auto_type __r2l20 = (kind); PA_Physical(__r2l20, __r2l19, __r2l18); }))){react=2;launch=0;drain=0;def->react.back=back;}
    }

    def->react.reaction = react;

    ({ __auto_type __r2l21 = (BtlAtk_GetPushOnHit(atk)); __auto_type __r2l22 = (react); __auto_type __r2l23 = (def->player); __auto_type __r2l24 = (atk->player); Port_GrabRecoil(__r2l24, __r2l23, __r2l22, __r2l21); });

    if (react != 2) {
        def->react.unk4 = BtlAtk_GetReactionSub(atk);
        if (BtlChar_TestMemberUnk70(atk)) {
            def->react.unk4 = 0x13;
        }
        def->react.silent = (af >> 10) & 1;
        if (react == 0x14) {
            def->react.scale = 0x800000p-23f;
        } else if (af & 0x2000000) {
            def->react.scale = atk->unkD78;
        } else {
            def->react.scale = atk->unkD78 * BtlParam_GetHitReactScale(def);
        }
        if (af & 0x40) {
            BtlChar_SetHeldFlag(def, 0xE);
        }
        if (af & 0x400000) {
            BtlChar_SetHeldFlag(def, 0x1E);
        }
        if (def->react.silent == 0) {
            ({ __auto_type __r2l25 = (BtlHit_GetVoiceKind(def->react.reaction)); __auto_type __r2l26 = (def); BtlChar_PlayVoice(__r2l26, __r2l25); });
        }
    } else {
        def->react.unk38 = 3;
        if (drain) {
            BtlMember_SpendKi(def, 2000, 0);
        }
    }
    if (BtlAtk_GetHitFxKind(atk)) {
        BtlChar_SetFxBit(def, 0x1D);
    }
    power = BtlAtk_GetShakePower(atk);
    time = BtlAtk_GetShakeTime(atk);
    if (af & 0x800) {
        ChrCam_AddShake(atk, power, time);
    }
    ChrCam_AddShake(def, power, time);
    BtlChar_Vibrate(atk, power * 0x800000p-24f, time * 0x800000p-24f);
    BtlChar_Vibrate(def, power * 0x800000p-24f, time * 0x800000p-24f);
    if (!(af & 0x80000)) {
        BtlChar_SetFxBit(atk, 0x1B);
    }

    port_blood_arm(atk, react, kind);

    if (af & 0x10000) {
        BtlChar_SetFxBit(atk, 0x25);
    }
    if (af & 0x20000) {
        BtlChar_SetFxBit(atk, 0x26);
    }
    if (af & 0x40000) {
        BtlChar_SetFxBit(atk, 0x27);
    }
    BtlChar_ClearFlag(atk, 0x8A);
    BtlChar_SetHeldFlag(atk, 0x5B);
    if (st & 2) {
        BtlChar_SetFlag(atk, 0x71);
    }
    if (af & 0x200) {
        BtlChar_SetHeldFlag(atk, 0x86);
    }
    if (af & 0x20) {
        BtlMove_AimVerticalAtOpponent(atk, 0);
    }
    if (react == 0x31) {
        BtlChar_SetFlag(atk, 0x7F);
    }
    if (react != 2) {
        if (launch) {
            f32 la = BtlAtk_GetLaunchAngleA(atk);
            f32 lb = BtlAtk_GetLaunchAngleB(atk);

            def->react.back = (af >> 12) & 1;
            if (BtlChar_TestMemberUnk70(atk) && kind == 0x55) {
                def->react.back = 0;
                la = 0x0p0f;
                lb = (-0xc90fd9p-24f);
            }
            def->react.yaw = yaw;
            def->react.launchA = la;
            def->react.launchB = lb;
            def->react.turnYaw = 0x0p0f;
            def->react.turnPitch = 0x0p0f;
            BtlChar_SetFlag(atk, 0x44);
            BtlChar_SetFlag(def, 0x44);
            BtlChar_SetFlag(atk, 0x45);
            BtlChar_SetFlag(def, 0x45);
            BtlChar_SetFlag(atk, 0x46);
            BtlChar_SetFlag(def, 0x46);
        } else {
            def->react.back = back;
            def->react.yaw = yaw;
            ({ __auto_type __r2l27 = (BtlAtk_GetPushOnHit(atk)); __auto_type __r2l28 = (def->react.yaw); __auto_type __r2l29 = (def); BtlMove_SetImpulseYaw(__r2l29, __r2l28, __r2l27); });
            if (af & 0x100) {
                BtlChar_SetFlag(def, 0x94);
                a = BtlAtk_GetLaunchAngleA(atk);
                b = BtlAtk_GetLaunchAngleB(atk);
                if (af & 0x200000) {
                    a = 0x0p0f;
                    b = BtlChar_GetPos(atk)->unk90;
                }
                if (def->react.back) {
                    def->react.turnYaw = BtlUtil_WrapAngle(def->react.yaw + a);
                    def->react.turnPitch = b;
                } else {
                    def->react.turnYaw = BtlUtil_WrapAngle(BtlUtil_WrapAngle(def->react.yaw + a) + 0xc90fdap-22f);
                    def->react.turnPitch = -b;
                }
            }
            def->react.launchA = 0x0p0f;
            def->react.launchB = 0x0p0f;
        }
    }
    if (kind == 0x55) {
        s32 v = (BtlParam_GetFlags(atk) >> 19) & 1;

        atk->react.unk10 = v;
        def->react.unk10 = v;
    } else {
        atk->react.unk10 = 0;
        def->react.unk10 = 0;
    }
    switch (react) {
    case 0x14:
    case 0x16:
    case 0x25:
        def->react.damage = BtlAtk_GetDamage(atk);
        break;
    default: {
        s32 type = 0;
        extern D64 MeleeDamage64(void*); extern int CombatDamage64(void*,D64,int,int); D64 dmg=MeleeDamage64(atk);

        switch (kind) {
        case 0x75:
        case 0x76:
        case 0x77:
        case 0x78:
            dmg = ({ __auto_type __r2l34 = (({ __auto_type __r2l30 = (BtlUtil_Clamp(atk->unkD88 + def->unkD88 - 1, 0, 5)); __auto_type __r2l31 = (dmg); DRatio(__r2l31, __r2l30, 5); })); __auto_type __r2l35 = (dmg); DAdd(__r2l35, __r2l34); });
            break;
        default:
            if (def->react.back) {
                if (!(af & 0x8000000) && !(st & 0x800)) {
                    dmg = DAdd(dmg,dmg/5);
                }
            }
            break;
        }
        switch (kind) {
        case 0x43: case 0x44: case 0x45: case 0x46: case 0x47:
            type = 0x8000000;
            break;
        case 0x3E: case 0x3F: case 0x40: case 0x41: case 0x42:
            type = 0x4000000;
            break;
        case 0x61: case 0x62:
            type = 0x200000 + atk->unkE0C;
            break;
        }
        CombatDamage64(def, dmg, type, atk->player);
        break;
    }
    }

    {extern void Port_StoryAttackContact(int,int,int);Port_StoryAttackContact(atk->side,def->side,kind);}

    if (!BtlChar_TestFlag(atk, 0x98)) {
        ({ __auto_type __r2l32 = (BtlAtk_GetKiGain(atk)); __auto_type __r2l33 = (atk); BtlMember_AddKi(__r2l33, __r2l32); });
    }
    atk->unkD80 += BtlAtk_GetUnk10(atk);
    if (atk->unkD80 > 100000) {
        atk->unkD80 = 100000;
    }
    BtlChar_RaiseFirstClash(atk);
    BtlChar_AddStageTimer(BtlAtk_GetShakeTime(atk) * 0x800000p-22f);
}
# 1725 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c"
void BtlColl_Update(void) {
    s32 i;
    HitChr * __ptr32 __uptr chr;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        {extern void UiTick17(int); if(i<12) UiTick17(i);} BtlHit_BeginFrame(BtlChar_Get(i));
    }
    if (BtlHit_CheckClash()) {
        return;
    }
    if (!BtlHit_CheckRush()) {
        BtlHit_CheckProximityAll();
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            BtlColl_UpdateFrozen(chr);
            BtlHit_TestHit(chr);
        }
        BtlHit_ResolveTrades();
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlHit_ApplyHit(BtlChar_Get(i));
        }
    }
}


void BtlColl_UpdateFrozen(HitChr *chr) {
    chr->status.target = -1;
}


s32 BtlColl_GetGuardKind(HitChr *chr) {
    switch (BtlAnim_GetId(chr)) {
    case 0xEF:
    case 0xF0:
        return 1;
    case 0xF1:
    case 0xF2:
        return 2;
    case 0xF3:
    case 0xF4:
        return 3;
    case 0xEC:
    case 0xF5:
        return 4;
    case 0xF7:
        return 5;
    case 0xED:
    case 0xEE:
    case 0xF6:
        return 0;
    }
    return 0;
}


s32 BtlColl_IsGuarding(HitChr *chr) {
    s32 kind = BtlColl_GetGuardKind(chr);

    switch (kind) {
    case 1 ... 4:
        return 1;
    }
    return 0;
}
