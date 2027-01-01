# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
# 1 "include/battle/btl_char_member.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_member.h" 2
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
# 6 "include/battle/btl_char_member.h" 2
# 40 "include/battle/btl_char_member.h"
typedef struct BtlMemberGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 maxPower;
               s32 variant;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
               s32 unk30;
               s32 fused;
} BtlMemberGauge;


typedef struct BtlMember {
               s32 chara;
               s32 costume;
               s32 present;
               s32 bonus[7];
               s32 ability[4];
               s32 cpuLevel;
               s32 aiType;
               BtlMemberGauge gauge;
               u8 unk78[0xA4 - 0x78];
} BtlMember;


typedef struct BtlMemberCombo {
               s32 damage;
               s32 hits;
               s32 timer;
               s32 newHit;
               s32 changed;
               s32 drain;
} BtlMemberCombo;


typedef struct BtlMemberQueue {
               s32 unk0;
               s32 total;
               s32 perHit;
               s32 hits;
               s32 flags;
               s32 unk14;
               s32 drainHealth;
               s32 drainHealthStep;
               s32 unk20;
               s32 drainKi;
               s32 drainKiStep;
               s32 drainFrom;
} BtlMemberQueue;


typedef struct BtlMemberChr {
                 s32 side;
                 s32 pad;
                 s32 index;
                 s32 objId;
                 u8 unk10[0x994 - 0x10];
                 s32 active;
                 s32 memberCount;
                 s32 unk99C;
                 s32 switchTarget;
                 BtlMember members[5];
                 u8 unkCD8[0xD40 - 0xCD8];
                 BtlMemberCombo combo;
                 u8 unkD58[0xD94 - 0xD58];
                 BtlMemberQueue queue;
                 u8 unkDC4[0xFE0 - 0xDC4];
                 s32 unkFE0;
                 s32 unkFE4;
                 u8 unkFE8[0x1262 - 0xFE8];
                 u8 fxBits[9];
                 u8 prevFxBits[9];
                 u8 unk1274[0x12DC - 0x1274];
                 s32 unk12DC;
                 u8 unk12E0[0x1600 - 0x12E0];
} BtlMemberChr;


typedef struct BtlMemberParam {
              s32 healthMax;
              s32 kiStart;
              s32 unk8;
              s32 blastStocks;
} BtlMemberParam;


typedef struct BtlMemberRoster {
               u8 unk0[0x30];
               BtlMemberParam * __ptr32 __uptr paramTbl;
} BtlMemberRoster;


typedef struct BtlMemberSetup {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               u8 unk14[0x24 - 0x14];
               s32 bonus[8];
               s32 aiType;
               s32 ability[4];
} BtlMemberSetup;


typedef struct BtlMemberObj {
                u8 unk0[0xA24];
                s32 unkA24;
                u8 unkA28[0xC9C - 0xA28];
                u32 unkC9C;
} BtlMemberObj;


typedef struct BtlMemberPose {
               Vec4 pos;
               f32 unk10;
               f32 unk14;
               u8 unk18[0x94 - 0x18];
               f32 yaw;
} BtlMemberPose;


typedef struct BtlMemberAuraReq {
               s32 objId;
               s32 kind;
               s32 unk8;
               f32 unkC;
               f32 unk10;
               f32 unk14;
               f32 unk18;
} BtlMemberAuraReq;


typedef struct BtlMemberFx0Req {
               s32 objId;
               s32 kind;
} BtlMemberFx0Req;


typedef struct BtlMemberHitFxReq {
               Vec4 pos;
               Vec4 dir;
               s32 kind;
               s32 objId;
               s32 unk28;
} BtlMemberHitFxReq;


void BtlMember_LoadParams(BtlMemberChr *chr, s32 member, s32 init, f32 healthPct, s32 variant);
BtlMember *BtlMember_Get(BtlMemberChr *chr, s32 n);
BtlMember *BtlMember_GetActive(BtlMemberChr *chr);
BtlMember *BtlMember_FindPresent(BtlMemberChr *chr, s32 chara);
s32 BtlMember_FindPresentIndex(BtlMemberChr *chr, s32 chara);
BtlMemberGauge *BtlMember_GetGauge(BtlMemberChr *chr, s32 n);
BtlMemberGauge *BtlMember_GetActiveGauge(BtlMemberChr *chr);
s32 BtlMember_Replace(BtlMemberChr *chr, BtlMemberSetup *src);
s32 BtlMember_FindIndex(BtlMemberChr *chr, s32 chara);
void BtlMember_SetActiveIndex(BtlMemberChr *chr, s32 n);
s32 BtlMember_CountAlive(BtlMemberChr *chr);
s32 BtlMember_GetActiveIndex(BtlMemberChr *chr);
s32 BtlMember_GetSwitchTarget(BtlMemberChr *chr);
s32 BtlMember_SetSwitchTarget(BtlMemberChr *chr, s32 n);
void BtlMember_NextSwitchTarget(BtlMemberChr *chr);
void BtlMember_PrevSwitchTarget(BtlMemberChr *chr);
s32 BtlMember_Damage(BtlMemberChr *chr, s32 amount, s32 flags);
void BtlMember_AddHealth(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasHealth(BtlMemberChr *chr, s32 amount);
s32 BtlMember_AddKi(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasKi(BtlMemberChr *chr, s32 amount);
s32 BtlMember_SpendKi(BtlMemberChr *chr, s32 amount, s32 force);
s32 BtlMember_DrainKi(BtlMemberChr *chr, s32 amount);
void BtlMember_AddBlast(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasBlast(BtlMemberChr *chr, s32 amount);
void BtlMember_SubBlast(BtlMemberChr *chr, s32 amount);
void BtlMember_AddMaxPower(BtlMemberChr *chr, s32 amount);
void BtlMember_SubMaxPower(BtlMemberChr *chr, s32 amount);
void BtlMember_SetMaxPower(BtlMemberChr *chr, s32 value);
f32 BtlMember_GetHealthRatio(BtlMemberChr *chr);
f32 BtlMember_GetTeamHealthRatio(BtlMemberChr *chr);
f32 BtlMember_GetKiRatio(BtlMemberChr *chr);
s32 BtlMember_IsHealthFull(BtlMemberChr *chr);
s32 BtlMember_IsKiFull(BtlMemberChr *chr);
s32 BtlMember_IsMaxPowerFull(BtlMemberChr *chr);
s32 BtlMember_IsHealthEmpty(BtlMemberChr *chr);
s32 BtlMember_IsKiEmpty(BtlMemberChr *chr);
s32 BtlMember_IsMaxPowerEmpty(BtlMemberChr *chr);
s32 BtlMember_HasAbility(BtlMemberChr *chr, s32 n);
s32 BtlMember_HasAbilityOf(BtlMemberChr *chr, s32 member, s32 n);
s32 BtlMember_HasAnyListedAbility(BtlMemberChr *chr);
void BtlMembers_UpdateQueuedDamage(void);
void BtlChar_SetFxBit(BtlMemberChr *chr, s32 n);
void BtlChar_ClearFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_TestFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_TestPrevFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_IsFxBitNew(BtlMemberChr *chr, s32 n);
s32 BtlChar_IsFxBitEnded(BtlMemberChr *chr, s32 n);
s32 BtlChar_GetHitSoundLine(s32 kind);
void BtlChar_SpawnFxBits3C(BtlMemberChr *chr);
void BtlChar_SpawnFxBits0(BtlMemberChr *chr);
void BtlChar_SpawnHitFx(BtlMemberChr *chr);
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
# 1 "port/include/mod_combat_damage.h" 1




int Port_CombatDamageFrom(void *victim, int amount, int flags, int attacker);
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
# 34 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern s32 BtlUtil_Min(s32 a, s32 b);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern f32 BtlUtil_WrapAngle(f32 a);
extern s32 BtlChar_GetCount(void);
extern BtlMemberChr *BtlChar_Get(s32 i);
extern BtlMemberObj *BtlChar_GetObj(BtlMemberChr *chr);
extern BtlMemberPose *BtlChar_GetPos(BtlMemberChr *chr);
extern s32 BtlChar_IsFrozen(BtlMemberChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_Vibrate(BtlMemberChr *chr, f32 power, f32 seconds);
extern s32 BtlChar_TestFlag(BtlMemberChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlMemberChr *chr, s32 bit);
extern void BtlEvent_Raise(s32 side, s32 ev);
extern s32 Battle_GetMode(void);
extern f32 BtlCharApi_GetChargedUnkC78(s32 objId);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern s32 BtlAnim_GetId(BtlMemberChr *chr);
extern s32 BtlAnim_GetFlags(s32 state);
extern f32 BtlAnim_GetFrame(BtlMemberChr *chr);
extern s32 BtlAnim_TestAttr(BtlMemberChr *chr, u64 mask);
extern f32 BtlStat_GetScale7(BtlMemberChr *chr);
extern s32 BtlOpp_GetPlayer(BtlMemberChr *chr);
extern s32 BtlOpp_HasAbility(BtlMemberChr *chr, s32 n);
extern f32 BtlParam_GetDamageTakenScale(BtlMemberChr *chr);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);

extern f32 BtlSkill_GetShotUnk30(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotTime(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotSpeed(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotTurnRate(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotUnk6C(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotTime(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotSpeed(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotTurnRate(BtlMemberChr *chr, s32 kind);
extern void EftShot_Request(BtlMemberAuraReq *req);
extern void EftTransform_Start(BtlMemberFx0Req *req);
extern void EftTransform_Flash(void);
extern void EftTransform_End(void);
extern s32 BtlAtk_GetHitFxKind(BtlMemberChr *chr);
extern s32 BtlAtk_GetHitSoundLevel(BtlMemberChr *chr);
extern s32 BtlCharApi_HasWeaponOut(s32 objId);
extern s32 BtlAtk_GetFlags(BtlMemberChr *chr);
extern f32 BtlAtk_GetLaunchAngleA(BtlMemberChr *chr);
extern f32 BtlAtk_GetLaunchAngleB(BtlMemberChr *chr);
extern void BtlOpp_GetTargetPos(BtlMemberChr *chr, Vec4 *out);
extern f32 BtlOpp_GetRadius(BtlMemberChr *chr);
extern void EftImpact_SpawnHit(BtlMemberHitFxReq *req);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern u32 BtlObjAnim_QueryEvent(BtlMemberObj *obj, u64 a, s32 b, s32 c);
extern s32 BtlObjAnim_MaskToNode(u32 mask);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharSnd_PlayCommon(BtlMemberChr *chr, s32 line);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);

extern BtlMemberRoster * __ptr32 __uptr gBtlChars;


typedef struct BtlMemberPool {
               s32 cur;
               s32 count;
               u8 members[50][0x64];
} BtlMemberPool;

extern BtlMemberPool *Battle_GetWork5A8(void);




void BtlColl_NextPoolMember(BtlMemberChr *chr) {
    BtlMemberPool * __ptr32 __uptr pool;
    s32 next;

    if (chr->side != 1) {
        return;
    }
    pool = Battle_GetWork5A8();
    if (pool == 0) {
        return;
    }
    next = pool->cur + 1;
    if (next < pool->count) {
        if (BtlMember_Replace(chr, (BtlMemberSetup * __ptr32 __uptr )pool->members[next]) >= 0) {
            pool->cur = next;
        }
    }
}


void BtlMember_LoadParams(BtlMemberChr *chr, s32 member, s32 init, f32 healthPct, s32 variant) {
    BtlMember * __ptr32 __uptr m = BtlMember_Get(chr, member);
    BtlMemberGauge * __ptr32 __uptr g = &m->gauge;

    if (init) {
        g->unk30 = 0;
        g->fused = 0;
    }



    extern int Port_Beta8UsesMemberStats(int),Port_BattleScaleMode(void);
    if (g->fused == 0 || Port_Beta8UsesMemberStats(m->chara) || Port_BattleScaleMode()!=3) {



        g->healthMax = gBtlChars->paramTbl[m->chara].healthMax;

        {extern int Port_BattleScaleHealth(int,int,int);g->healthMax=Port_BattleScaleHealth(m->chara,m->costume,g->healthMax);}


        if (BtlMember_HasAbilityOf(chr, member, 100)) {
            g->healthMax += 30000;
        } else if (BtlMember_HasAbilityOf(chr, member, 99)) {
            g->healthMax += 20000;
        } else if (BtlMember_HasAbilityOf(chr, member, 98)) {
            g->healthMax += 10000;
        }
        if (BtlMember_HasAbilityOf(chr, member, 103)) {
            g->healthMax -= 30000;
        } else if (BtlMember_HasAbilityOf(chr, member, 102)) {
            g->healthMax -= 20000;
        } else if (BtlMember_HasAbilityOf(chr, member, 101)) {
            g->healthMax -= 10000;
        }
        g->healthMax = BtlUtil_Max(g->healthMax, 10000);

        {extern int Port_ScenarioHealthMax(int,int);g->healthMax=Port_ScenarioHealthMax(chr->side,g->healthMax);}
        {extern int Port_PotaraHealthBars(int);int bars=Port_PotaraHealthBars(m->chara);if(bars>0&&g->healthMax>bars*10000)g->healthMax=bars*10000;}

    }
    g->kiMax = 100000;
    g->blastMax = gBtlChars->paramTbl[m->chara].blastStocks * 100000;
    if (init) {
        g->health = g->healthMax * healthPct / 0xc80000p-17f;
        g->health = BtlUtil_Max(g->health, 1);
        g->healthMax = BtlUtil_Max(g->healthMax, g->health);
        g->ki = gBtlChars->paramTbl[m->chara].kiStart;
        if (BtlMember_HasAbilityOf(chr, member, 0x18)) {
            g->ki = 0;
        } else if (BtlMember_HasAbilityOf(chr, member, 0x19)) {
            g->ki = g->kiMax;
        } else if (BtlMember_HasAbilityOf(chr, member, 0x17)) {
            g->ki += 40000;
        } else if (BtlMember_HasAbilityOf(chr, member, 0x16)) {
            g->ki += 20000;
        }
        g->ki = BtlUtil_Min(g->ki, g->kiMax);
        g->blast = 0;
        if (BtlMember_HasAbilityOf(chr, member, 0x1A)) {
            g->blast = g->blastMax;
        }
        g->variant = variant;
        g->maxPower = 0;
    }
}


BtlMember *BtlMember_Get(BtlMemberChr *chr, s32 n) {
    return &chr->members[n];
}


BtlMember *BtlMember_GetActive(BtlMemberChr *chr) {
    return BtlMember_Get(chr, chr->active);
}


BtlMember *BtlMember_FindPresent(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->present != 0 && BtlMember_Get(chr, i)->chara == chara) {
            return BtlMember_Get(chr, i);
        }
    }
    return 0;
}


s32 BtlMember_FindPresentIndex(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->present != 0 && BtlMember_Get(chr, i)->chara == chara) {
            return i;
        }
    }
    return -1;
}


BtlMemberGauge *BtlMember_GetGauge(BtlMemberChr *chr, s32 n) {
    return &BtlMember_Get(chr, n)->gauge;
}


BtlMemberGauge *BtlMember_GetActiveGauge(BtlMemberChr *chr) {
    return &BtlMember_GetActive(chr)->gauge;
}


s32 BtlMember_Replace(BtlMemberChr *chr, BtlMemberSetup *src) {
    s32 slot = -1;
    s32 i;
    BtlMember * __ptr32 __uptr m;
    f32 health;

    for (i = 0; i < 5; i++) {
        if (chr->active != i && BtlMember_GetGauge(chr, i)->health <= 0) {
            slot = i;
            break;
        }
    }
    if (slot < 0) {
        return -1;
    }
    chr->memberCount = BtlUtil_Max(slot + 1, chr->memberCount);
    m = &chr->members[slot];
    memset(m, 0, sizeof(BtlMember));
    m->present = 1;
    m->chara = src->chara;
    m->costume = src->costume;
    m->cpuLevel = src->cpuLevel;
    m->aiType = src->aiType;
    for (i = 0; i < 4; i++) {
        m->ability[i] = src->ability[i];
    }
    BtlMember_LoadParams(chr, slot, 1, src->health, src->variant);
    m->bonus[0] = src->bonus[1];
    m->bonus[1] = src->bonus[2];
    m->bonus[2] = src->bonus[3];
    m->bonus[3] = src->bonus[4];
    m->bonus[4] = src->bonus[5];
    m->bonus[5] = src->bonus[6];
    m->bonus[6] = src->bonus[7];
    return slot;
}


s32 BtlMember_FindIndex(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->chara == chara) {
            return i;
        }
    }
    return -1;
}


void BtlMember_SetActiveIndex(BtlMemberChr *chr, s32 n) {
    chr->active = n;
}


s32 BtlMember_CountAlive(BtlMemberChr *chr) {
    s32 n = 0;
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->present != 0) {
            if (BtlMember_GetGauge(chr, i)->health > 0) {
                n++;
            }
        }
    }
    return n;
}


s32 BtlMember_GetActiveIndex(BtlMemberChr *chr) {
    return chr->active;
}


s32 BtlMember_GetSwitchTarget(BtlMemberChr *chr) {
    if (BtlMember_GetGauge(chr, chr->switchTarget)->health <= 0) {
        BtlMember_NextSwitchTarget(chr);
    }


    { extern int Port_IsFusionMirror(const void *,int);
      if (Port_IsFusionMirror(chr, chr->switchTarget)) {
          BtlMember_NextSwitchTarget(chr);
      } }

    if (chr->switchTarget == chr->active) {
        BtlMember_NextSwitchTarget(chr);
    }
    return chr->switchTarget;
}


s32 BtlMember_SetSwitchTarget(BtlMemberChr *chr, s32 n) {
    chr->switchTarget = n;
    return n == BtlMember_GetSwitchTarget(chr);
}


void BtlMember_NextSwitchTarget(BtlMemberChr *chr) {
    s32 i;
    s32 n;

    extern int Port_IsFusionMirror(const void *,int);


    for (i = 0; i < chr->memberCount; i++) {
        n = (chr->switchTarget + i + 1) % chr->memberCount;

        if (Port_IsFusionMirror(chr, n)) {
            continue;
        }

        if (n != chr->active && BtlMember_GetGauge(chr, n)->health > 0) {
            chr->switchTarget = n;
            return;
        }
    }
}


void BtlMember_PrevSwitchTarget(BtlMemberChr *chr) {
    s32 i;
    s32 n;

    extern int Port_IsFusionMirror(const void *,int);


    for (i = chr->memberCount - 1; i >= 0; i--) {
        n = (chr->switchTarget + i) % chr->memberCount;

        if (Port_IsFusionMirror(chr, n)) {
            continue;
        }

        if (n != chr->active && BtlMember_GetGauge(chr, n)->health > 0) {
            chr->switchTarget = n;
            return;
        }
    }
}
# 393 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c"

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

static D64 totals[16];
D64 ReadCombo64(int actor,int legacy){
 return (unsigned)actor<16 && legacy==2147483647 && totals[actor]>=legacy?totals[actor]:legacy;
}
static void StoreCombo64(int actor,BtlMemberCombo *c,D64 amount,int reset){
 D64 sum=DAdd(reset?0:ReadCombo64(actor,c->damage),amount);
 if((unsigned)actor<16)totals[actor]=sum;
 c->damage=DNative(sum);
}
static s32 damage_from(BtlMemberChr *chr, D64 amount, s32 flags,int owner,int profile,int costume) {
 {extern int Port_DragonPowerTier(int,int);if(amount>0&&owner>=0&&Port_DragonPowerTier(owner,chr->side)>=2)return 0;}

    {extern int Port_ReviveProtected(int);if(Port_ReviveProtected(chr->side))return 0;}


    {extern int Port_StoryProtectedDamage(int,int);if(Port_StoryProtectedDamage(chr->side,flags))return 0;}


    BtlMemberCombo * __ptr32 __uptr combo = &chr->combo;
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);
    s32 before = g->health;

    s32 health;

    if (!(flags & 0x80)) {
        if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
            amount /= 2;
        }
    }
    if (!(flags & 0x100)) {
        s32 n = combo->hits - 4;

        if (n > 0) {
            s32 pct = n>=17?50:100-n*3;

            if (BtlOpp_HasAbility(chr, 0x5D)) {
                pct = n>=15?70:100-n*2;
            }
            amount = DRatio(amount,pct,100);
        }
    }
    if (!(flags & 0x1)) {
        s32 second = 1;
        D64 v = ({ __auto_type __r2l1 = (BtlParam_GetDamageTakenScale(chr)); __auto_type __r2l2 = (amount); DScale(__r2l2, __r2l1); });

        if (v <= 0 && amount > 0) {
            amount = 1;
        } else {
            amount = v;
        }
        if (flags & 0x3800000) {
            second = BtlOpp_HasAbility(chr, 0x4C) == 0;
        }
        if (second) {
            v = ({ __auto_type __r2l3 = (BtlStat_GetScale7(chr)); __auto_type __r2l4 = (amount); DScale(__r2l4, __r2l3); });
            if (v <= 0 && amount > 0) {
                amount = 1;
            } else {
                amount = v;
            }
        }
    }

    {extern int Port_BattleScaleDamageCap(int,int);extern int Port_BattleScaleMode(void);if(!(flags&0x200)&&Port_BattleScaleMode()!=3)amount=Port_BattleScaleDamageCap(DNative(amount),g->healthMax);}

    if (flags & 0x4) {
        if (BtlMember_HasAbility(chr, 0x3F)) {
            amount = 0;
        } else if (BtlMember_HasAbility(chr, 0x3E)) {
            amount /= 2;
        }
    }
    if (BtlMember_HasAbility(chr, 0x76)) {
        amount = 0;
        flags |= 0x200;
    }
    if (amount <= 0) {
        if (!(flags & 0x200)) {
            return 0;
        }
        amount = 0;
    }
    if (!BtlChar_TestFlag(chr, 3) && !(flags & 0x40)) {
        return 0;
    }
    {extern D64 Port_PercentImpact64(int,int,int,int,D64);
     amount=Port_PercentImpact64(owner,chr->side,profile,costume,amount);}
    if (amount > 0) {
        extern void Port_ExhaustionOnDamage(int, int, int);
        extern D64 SpecialDamage64(int,D64,int);
        if (!(flags & 0x2)) amount = SpecialDamage64(chr->side, amount, g->healthMax);
        Port_ExhaustionOnDamage(chr->side, DNative(amount), g->healthMax);
    }

    if (!(flags & 0x2) && amount >= 10) {
        s32 r = amount % 10;

        if (r != 0) {
            amount = DRound(amount);
        }
    }

    extern int Port_TrainingNoKO(int);

    if (Battle_GetMode() == 5 || Battle_GetMode() == 6

        || Port_TrainingNoKO(chr->side)

    ) {
        health = g->health;
        if (amount > health - 1) {
            amount = health - 1;
        }
    } else {
        health = g->health;
    }
    if (flags & 0x4) {
        if (amount > health - 1) {
            amount = health - 1;
        }
    }
    if (flags & 0x400) {
        s32 lethalLimit = health > 0 ? health - 1 : 0;
        if (amount > lethalLimit)
            amount = lethalLimit;
    }
    {extern int DFStoryDamage(int,int,int,int);int cut=DNative(amount),applied=DFStoryDamage(owner,chr->side,health,cut);if(applied!=cut)amount=applied;}
    g->health=health-DNative(amount);
    if(!(flags&2)&&g->health>0&&health>g->health){
        extern void BergAfterDamage(int,int,int,int);
        BergAfterDamage(chr->side,health-g->health,g->healthMax,owner);
    }
    {extern char *getenv(const char*);extern void Port_Dbg3(const char*,int,int,int,int);
     if(amount>0 && getenv("BT3_HEAPCHK"))Port_Dbg3("damage64 actor high low hp",chr->side,(int)(amount>>32),(int)amount,health);}
    if (amount > 0 || (flags & 0x200)) {
        if (flags & 0x8) {
            if (!(flags & 0x10)) {
                StoreCombo64(chr->side,combo,amount,0);
                if (!(flags & 0x20)) {
                    combo->timer = MD_ComboTimer(combo->damage);
                    if (combo->timer > 90) {
                        combo->timer = 90;
                    }
                    combo->changed = 1;
                }
            }
        } else {
            combo->hits = MD_Add(combo->hits,1);
            if (combo->hits == 1) {
                StoreCombo64(chr->side,combo,amount,1);
            } else {
                StoreCombo64(chr->side,combo,amount,0);
            }
            combo->timer = MD_ComboTimer(combo->damage);
            if (combo->timer > 90) {
                combo->timer = 90;
            }
            combo->newHit = 1;
            combo->changed = 1;
        }
    }
    if(amount>0 && health>0){extern void DFContact(int,int,int,int,int);DFContact(owner,chr->side,combo->hits,g->health,flags);}
    combo->drain = (flags >> 2) & 1;
    health = g->health;
    if (health < 0) {
        g->health = 0;
        health = 0;
    }
    if (before > 0 && health == 0) {
        s32 other = BtlOpp_GetPlayer(chr);

        BtlEvent_Raise(chr->side, 0x4A);
        BtlEvent_Raise(other, 0x48);
        if (flags & 0x200000) {
            BtlEvent_Raise(other, 0x53);
        }
        if (flags & 0x400000) {
            BtlEvent_Raise(other, 0x53);
        }
        if (flags & 0x800000) {
            BtlEvent_Raise(other, 0x52);
        }
        if (flags & 0x1000000) {
            BtlEvent_Raise(other, 0x52);
        }
        if (flags & 0x2000000) {
            BtlEvent_Raise(other, 0x51);
        }
    }
    if (amount > 0) {
        BtlEvent_Raise(chr->side, 0x59);
    }
    if (g->health == 0) {
        g->ki = 0;
        g->blast = 0;
        g->maxPower = 0;
        chr->unkFE0 = 0;
        BtlChar_ClearFlag(chr, 0xBE);
        if (Battle_GetMode() == 3) {
            if (BtlMember_CountAlive(chr) <= 0) {
                BtlColl_NextPoolMember(chr);
            }
        }
    }
    return before - health;
}
s32 BtlMember_Damage(BtlMemberChr *chr, s32 amount, s32 flags) {return damage_from(chr,amount,flags,-1,-1,0);}


void BtlMember_AddHealth(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    if (amount > 0) {
        g->health += amount;
        if (g->health > g->healthMax) {
            g->health = g->healthMax;
        }
    }
}


s32 BtlMember_HasHealth(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->health < amount) {
        return 0;
    }
    return 1;
}


s32 BtlMember_AddKi(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);
    s32 over = 0;

    if (amount <= 0) {
        return 0;
    }
    g->ki += amount;
    if (g->ki > g->kiMax) {
        over = g->ki - g->kiMax;
        g->ki = g->kiMax;
    }
    return over;
}


s32 BtlMember_HasKi(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->ki < amount) {
        return 0;
    }
    return 1;
}


s32 BtlMember_SpendKi(BtlMemberChr *chr, s32 amount, s32 force) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);
    s32 ranOut = 0;

    if (force == 0 && BtlChar_TestFlag(chr, 6)) {
        return 0;
    }
    g->ki -= amount;
    if (g->ki < 0) {
        g->ki = 0;
        ranOut = 1;
    }
    g->maxPower = 0;
    return ranOut;
}


s32 BtlMember_DrainKi(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);
    s32 before;

    if (amount <= 0) {
        return 0;
    }
    before = g->ki;
    g->maxPower = 0;
    g->ki = before - amount;
    if (g->ki < 0) {
        g->ki = 0;
    }
    return before - g->ki;
}


void BtlMember_AddBlast(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    g->blast += amount;
    if (g->blast > g->blastMax) {
        g->blast = g->blastMax;
    }
}


s32 BtlMember_HasBlast(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->blast < amount) {
        return 0;
    }
    return 1;
}


void BtlMember_SubBlast(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    g->blast -= amount;
    if (g->blast < 0) {
        g->blast = 0;
    }
}


void BtlMember_AddMaxPower(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    g->maxPower += amount;
    if (g->maxPower > 30000) {
        g->maxPower = 30000;
    }
}


void BtlMember_SubMaxPower(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    g->maxPower -= amount;
    if (g->maxPower < 0) {
        g->maxPower = 0;
    }
}


void BtlMember_SetMaxPower(BtlMemberChr *chr, s32 value) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    g->maxPower = BtlUtil_Clamp(value, 0, 30000);
}


f32 BtlMember_GetHealthRatio(BtlMemberChr *chr) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    if (g->healthMax > 0) {
        return (f32)g->health / (f32)g->healthMax;
    }
    return 0x0p0f;
}


f32 BtlMember_GetTeamHealthRatio(BtlMemberChr *chr) {
    s32 max = 0;
    s32 cur = 0;
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetGauge(chr, i);

        cur += g->health;
        max += g->healthMax;
    }
    if (max > 0) {
        return (f32)cur / (f32)max;
    }
    return 0x0p0f;
}


f32 BtlMember_GetKiRatio(BtlMemberChr *chr) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    if (g->kiMax > 0) {
        return (f32)g->ki / (f32)g->kiMax;
    }
    return 0x0p0f;
}


s32 BtlMember_IsHealthFull(BtlMemberChr *chr) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    if (g->health < g->healthMax) {
        return 0;
    }
    return 1;
}


s32 BtlMember_IsKiFull(BtlMemberChr *chr) {
    BtlMemberGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);

    if (g->ki < g->kiMax) {
        return 0;
    }
    return 1;
}


s32 BtlMember_IsMaxPowerFull(BtlMemberChr *chr) {
    if (BtlMember_GetActiveGauge(chr)->maxPower < 30000) {
        return 0;
    }
    return 1;
}


s32 BtlMember_IsHealthEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->health <= 0;
}


s32 BtlMember_IsKiEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->ki <= 0;
}


s32 BtlMember_IsMaxPowerEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->maxPower <= 0;
}


s32 BtlMember_HasAbility(BtlMemberChr *chr, s32 n) {
    return ({ __auto_type __r2l5 = (n); __auto_type __r2l6 = (BtlMember_GetActiveIndex(chr)); __auto_type __r2l7 = (chr); BtlMember_HasAbilityOf(__r2l7, __r2l6, __r2l5); });
}


s32 BtlMember_HasAbilityOf(BtlMemberChr *chr, s32 member, s32 n) {
    BtlMember * __ptr32 __uptr m = BtlMember_Get(chr, member);
    u32 mask = 1 << (n & 0x1F);

    return (m->ability[n >> 5] & mask) != 0;
}


s32 BtlMember_HasAnyListedAbility(BtlMemberChr *chr) {
    s32 list[11] = { 0x4D, 0x4E, 0x4F, 0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x74 };
    s32 i;

    for (i = 0; i < 11; i++) {
        if (BtlMember_HasAbility(chr, list[i])) {
            return 1;
        }
    }
    return 0;
}



typedef struct {D64 remain,step;} Queued64;
static Queued64 queued[16];
void Queue64(int id,D64 amount,D64 per){
 if((unsigned)id<16)queued[id]=(Queued64){amount,per};
}
static D64 Take64(int id,int total,int per,int last){
 if((unsigned)id>=16)return last?total:per;
 Queued64 *q=&queued[id];
 if(DNative(q->remain)!=total||DNative(q->step)!=per)Queue64(id,total,per);
 D64 part=last||q->step>q->remain?q->remain:q->step;
 q->remain-=part;
 return part;
}
static D64 Port_AssistQueuedDamage(BtlMemberChr*source,D64 damage,s32 flags){
 extern int Port_AssistDamage(int,int,int),Port_AssistBeamQueuedDamage(int,int,int);
 if(damage<=0)return damage;
 /* Both native helpers are pure integer percentages. Read each on base 100. */
 damage=DRatio(damage,Port_AssistBeamQueuedDamage(source->side,BtlOpp_GetPlayer(source),100),100);
 return (flags&0x2000000)?DRatio(damage,Port_AssistDamage(source->side,4,100),100):damage;
}
static int combat_damage_with_profile(void *victim,D64 amount,int flags,int attacker,int profile,int costume){
    extern long long Port_CombatPowerGapForProfile(int,int,int,int);
    BtlMemberChr * __ptr32 __uptr chr = victim;
    extern int Port_PowerArmorStopsDamage(int, int);
    long long gap;


    gap = amount > 0 ? Port_CombatPowerGapForProfile(attacker,chr->side,profile,costume) : 0;
    if (gap) {
        if (BtlMember_GetActiveGauge(chr)->health <= 1)
            return 0;

        amount = gap > amount ? 1 : amount / gap;
        flags |= 0x400;
    }
    {extern void BulmaCombatContact(int,int);int before=BtlMember_GetActiveGauge(chr)->health;int result=damage_from(chr,amount,flags,attacker,profile,costume);if(BtlMember_GetActiveGauge(chr)->health<before)BulmaCombatContact(attacker,chr->side);return result;}
}

int Port_CombatDamageFrom(void *victim,int amount,int flags,int attacker){
    return combat_damage_with_profile(victim,amount,flags,attacker,-1,0);
}


static s32 Port_StoryQueuedHit(BtlMemberChr*source,BtlMemberChr*victim,D64 damage,s32 flags){
    extern int Port_SatanBuuRushHit(void*,int*);
    int costume=0,profile=-1;
    if((flags&0x2000000)&&BtlMember_GetActive(source)->chara==55){
        int assist=Port_SatanBuuRushHit(source,&costume);
        if(assist>=0){profile=112;damage=assist;}
    }
    D64 amount=Port_AssistQueuedDamage(source,damage,flags);
    s32 lost=combat_damage_with_profile(victim,amount,flags,source->side,profile,costume);
    s32 slot=(flags&0x2000000)?4:(flags&0x1000000)?3:(flags&0x800000)?2:-1;
    if(slot>=2){extern int Port_StoryGenkiCinematicHit(int,int,int);if(lost>0||Port_StoryGenkiCinematicHit(source->side,victim->side,slot)){extern void Port_StoryAttackContact(int,int,int);Port_StoryAttackContact(source->side,victim->side,0x100+slot);}}
    return lost;
}




# 1 "port/include/mod_environment_rules.h" 1



static int ENV_Buu(int id){return (id>=112&&id<=117)||(id>=291&&id<=294);}


static int ENV_Liquid(int stage,int has,float native,float radius,float*out){
 if(stage==3){
  *out=0xf00000p-18f;
  if(radius==0x960000p-13f)*out=0xf00000p-19f;
  if(radius==0x960000p-11f)*out=0xf00000p-17f;
  return 1;
 }
 if(!has)return 0;
 *out=native;return 1;
}

static int ENV_Amount(int maxHp,int lava,int inside,int buu){
 int amount;if(maxHp<=0)return 0;
 if(lava){amount=maxHp/20;return amount>0?amount:1;}
 if(!inside)return 0;
 amount=maxHp/1000;if(amount<1)amount=1;if(amount>250)amount=250;return buu?-amount:amount;
}
# 866 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c" 2
static void member_environment(BtlMemberChr *chr){
 extern int Battle_GetStage(void),BtlStage_IsReady(void),BtlScene_IsTimeStopped(void);
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_StoryHeld(int);
 extern int BtlCharApi_IsHidden(int),BtlCharApi_GetChara(int);
 extern float BtlStage_GetRadius(void);
 BtlMemberGauge* __ptr32 __uptr g;BtlMemberPose* __ptr32 __uptr p;float level;int stage,lava=0,amount;
 if(BtlChar_FrameMod(30)||BtlScene_IsTimeStopped()||!BtlStage_IsReady()||Port_NetActive()||BattleReplay_IsActive())return;
 if(!BtlChar_TestFlag(chr,3)||Port_StoryHeld(chr->side)||BtlCharApi_IsHidden(chr->objId))return;
 g=BtlMember_GetActiveGauge(chr);if(g->health<=0)return;
 stage=Battle_GetStage();p=BtlChar_GetPos(chr);

 if(stage==3&&({ __auto_type __r2l11 = (&level); __auto_type __r2l12 = (BtlStage_GetRadius()); __auto_type __r2l13 = (stage); ENV_Liquid(__r2l13, 0, 0, __r2l12, __r2l11); })&&p)lava=p->pos.y>=level-0x800000p-24f;
 amount=({ __auto_type __r2l14 = (ENV_Buu(BtlCharApi_GetChara(chr->objId))); __auto_type __r2l15 = (stage==44); __auto_type __r2l16 = (lava); __auto_type __r2l17 = (g->healthMax); ENV_Amount(__r2l17, __r2l16, __r2l15, __r2l14); });
 {extern void Port_GroundTrace(const char*,int,int,int,int);static int last[16],seen[16];if(stage==3&&chr->side>=0&&chr->side<16&&(!seen[chr->side]||last[chr->side]!=lava)){seen[chr->side]=1;last[chr->side]=lava;Port_GroundTrace("lava(actor,feetYx100,levelYx100,contact)",chr->side,p?(int)(p->pos.y*100):0,(int)(level*100),lava);}}
 if(amount<0){int heal=-amount,room=g->healthMax-g->health;if(heal>room)heal=room;if(heal>0)BtlMember_AddHealth(chr,heal);}
 else if(amount>0)BtlMember_Damage(chr,amount,0x1|0x2|0x8|0x10|0x20|0x80|0x100|0x200);
}


void Port_GrabDiscardDamage(int actor) {
    BtlMemberChr * __ptr32 __uptr chr = BtlChar_Get(actor);

    Queue64(actor,0,0); memset(&chr->queue, 0, sizeof(chr->queue));
    chr->queue.drainFrom = -1;
}



void BtlMembers_UpdateQueuedDamage(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlMemberChr * __ptr32 __uptr chr = BtlChar_Get(i);
        BtlMemberChr * __ptr32 __uptr other;
        s32 active;
        s32 frame;

        if (BtlChar_IsFrozen(chr)) {
            continue;
        }

        member_environment(chr);

        other = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlAnim_TestAttr(chr, 0x200000000)) {
            if (chr->queue.hits >= 2) {
                D64 step=Take64(i,chr->queue.total,chr->queue.perHit,0);
                Port_StoryQueuedHit(chr,other,step,chr->queue.flags);
                chr->queue.total=(unsigned)i<16?DNative(queued[i].remain):chr->queue.total-DNative(step);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-27f);
                BtlChar_Vibrate(other, 0x800000p-23f, 0xccccccp-27f);
            } else {
                Port_StoryQueuedHit(chr,other,Take64(i,chr->queue.total,chr->queue.perHit,1),chr->queue.flags);
                chr->queue.total = 0;
                BtlChar_Vibrate(chr, 0x800000p-23f, 0x999999p-25f);
                BtlChar_Vibrate(other, 0x800000p-23f, 0x999999p-25f);
            }
            chr->queue.hits--;
            other->unkFE4 = 30;
            if (BtlChar_TestFlag(chr, 0x13B)) {
                other->unkFE4 = 0;
            }
        }
        active = 0;
        frame = 0;
        if ((BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 8) && !(BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x10)) {
            active = 1;
            frame = BtlAnim_GetFrame(chr);
        }
        if (BtlCharApi_IsInTechnique(chr->objId) && BtlCharApi_IsInRushSequence(chr->objId)) {
            active = 1;
            frame = BtlCharApi_GetChargedUnkC78(chr->objId);
        }
        if (active && chr->queue.drainFrom < frame) {
            if (chr->queue.drainHealth > 0) {
                s32 amount;
                s32 flags;
                s32 lost;

                if (chr->queue.drainHealthStep < chr->queue.drainHealth) {
                    amount = chr->queue.drainHealthStep;
                    chr->queue.drainHealth -= amount;
                } else {
                    amount = chr->queue.drainHealth;
                    chr->queue.drainHealth = 0;
                }
                flags = chr->queue.flags;
                if (other->combo.hits <= 0) {
                    flags |= 0x1 | 0x2;
                } else {
                    flags |= 0x1 | 0x2 | 0x8;
                }
                lost = Port_StoryQueuedHit(chr,other,amount,flags);
                if (!BtlChar_TestFlag(chr, 0x13C)) {
                    BtlMember_AddHealth(chr, lost);
                }
                other->unkFE4 = 30;
            }
            if (chr->queue.drainKi > 0) {
                s32 amount;
                s32 lost;

                if (chr->queue.drainKiStep < chr->queue.drainKi) {
                    amount = chr->queue.drainKiStep;
                    chr->queue.drainKi -= amount;
                } else {
                    amount = chr->queue.drainKi;
                    chr->queue.drainKi = 0;
                }
                lost = BtlMember_DrainKi(other, amount);
                if (!BtlChar_TestFlag(chr, 0x13C)) {
                    BtlMember_AddKi(chr, lost);
                }
                other->unkFE4 = 30;
            }
        }
        if (BtlChar_TestFlag(chr, 0x8C)) {
            if (chr->queue.total > 0) {
                Port_StoryQueuedHit(chr,other,Take64(i,chr->queue.total,chr->queue.perHit,1),chr->queue.flags);
            }
            Queue64(i,0,0);chr->queue.unk0 = 0;
            chr->queue.total = 0;
            chr->queue.hits = 0;
            chr->queue.perHit = 0;
            chr->queue.flags = 0;
            chr->queue.unk14 = 0;
            chr->queue.drainHealth = 0;
            chr->queue.drainHealthStep = 0;
            chr->queue.unk20 = 0;
            chr->queue.drainKi = 0;
            chr->queue.drainKiStep = 0;
            chr->queue.drainFrom = 0;

            {extern void Port_AssistQueueDone(int);Port_AssistQueueDone(i);}

        }
    }
}



int Port_StoryResourceIO(int actor,int write,int*v){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;BtlMemberGauge* __ptr32 __uptr g;
 if(actor<0||actor>=16||!v||(c=BtlChar_Get(actor))==0||(m=BtlMember_GetActive(c))==0)return 0;
 g=&m->gauge;
 if(!write){v[0]=m->chara;v[1]=m->costume;v[2]=g->health;v[3]=g->healthMax;v[4]=g->ki;v[5]=g->kiMax;v[6]=g->blast;v[7]=g->blastMax;v[8]=g->maxPower;return 1;}
 if(m->chara!=v[0])return 0;
 g->healthMax=v[3]>0?v[3]:g->healthMax;g->health=v[2]<0?0:v[2]>g->healthMax?g->healthMax:v[2];
 g->ki=v[4]<0?0:v[4]>g->kiMax?g->kiMax:v[4];g->blast=v[6]<0?0:v[6]>g->blastMax?g->blastMax:v[6];
 g->maxPower=v[8]<0?0:v[8]>30000?30000:v[8];return 1;
}



int Port_StoryScriptDamage(int actor);
void Port_StoryTailOutfit(int actor){Port_StoryScriptDamage(actor);}





static int sStoryNappaOutfit=-1,sStoryOutfitChara=-1,sStoryOutfitCostume=-1;
int Port_StoryWardrobeBusy(int actor){return actor>=0&&sStoryNappaOutfit==actor;}
int Port_StoryScriptDamage(int actor){BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryActive(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||actor<0||actor>=16||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c)))return 0;
 if(m->gauge.variant)return 1;
 if(sStoryNappaOutfit>=0)return sStoryNappaOutfit==actor;
 sStoryNappaOutfit=actor;sStoryOutfitChara=m->chara;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,m->chara,m->costume,1,m->chara,m->chara,m->chara);return 1;
}
void Port_StoryNappaOutfitReset(void){sStoryNappaOutfit=sStoryOutfitChara=sStoryOutfitCostume=-1;}
void Port_StoryNappaOutfit(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryActive(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=80||m->gauge.health<=0)return;
 if(m->costume==1&&m->gauge.variant==1)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=80;sStoryOutfitCostume=1;
 BtlChange_RequestChara(actor,80,1,1,80,80,80);
}
void Port_StoryTienArmOutfit(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryChapter(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(Port_StoryChapter()!=6||actor<0||actor>=16||sStoryNappaOutfit>=0||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=27||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=27;sStoryOutfitCostume=m->costume;BtlChange_RequestChara(actor,27,m->costume,1,27,27,27);
}

void Port_StoryRaditzOutfit(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryActive(void),Port_StoryChapter(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||Port_StoryChapter()!=2||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=77||m->gauge.health<=0||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=77;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,77,m->costume,1,77,77,77);
}
void Port_StoryStompOutfit(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryActive(void),Port_StoryChapter(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||Port_StoryChapter()!=2||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->gauge.health<=0||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=m->chara;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,m->chara,m->costume,1,m->chara,m->chara,m->chara);
}

void Port_StoryCh4Outfit(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryChapter(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(Port_StoryChapter()!=3||actor<0||actor>=16||sStoryNappaOutfit>=0||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=13||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=13;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,13,m->costume,1,13,13,13);
}
int Port_StoryCh4OutfitReady(int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryChapter(void);
 return Port_StoryChapter()==3&&actor>=0&&actor<16&&(c=BtlChar_Get(actor))&&(m=BtlMember_GetActive(c))&&m->chara==13&&m->gauge.variant==1&&sStoryNappaOutfit!=actor;
}


int Port_StoryAdoptWardrobeLoad(int actor,int chara,int costume,int variant){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;extern int Port_StoryActive(void),Port_StorySceneActorShown(int);
 extern int Port_StoryChapter(void),Port_SequencePartner(int);
 if(!Port_StoryActive()||actor<0||actor>=16||variant!=1||sStoryNappaOutfit>=0||
    !Port_StorySceneActorShown(actor)||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||
    m->chara!=chara||m->costume!=costume||m->gauge.variant!=0)return 0;

 if(Port_StoryChapter()==6&&Port_SequencePartner(actor)>=0)return 0;
 sStoryNappaOutfit=actor;sStoryOutfitChara=chara;sStoryOutfitCostume=costume;return 1;
}
int Port_StoryNappaOutfitOwns(int actor,int chara,int costume,int variant){
 return actor>=0&&actor==sStoryNappaOutfit&&chara==sStoryOutfitChara&&costume==sStoryOutfitCostume&&variant==1;
}


int Port_StoryNappaOutfitLoaded(void*ptr,int actor){
 BtlMemberChr* __ptr32 __uptr c;BtlMember* __ptr32 __uptr m;int chara=-1,costume=-1,variant=-1;
 extern void BtlChange_SetDone(int),BtlChange_GetArgs(int*,int*,int*,int*,int*,int*,int*);
 extern int BtlChange_GetPlayer(void);
 if(actor!=sStoryNappaOutfit||actor<0||BtlChange_GetPlayer()!=actor||ptr!=(c=BtlChar_Get(actor)))return 0;
 BtlChange_GetArgs(&chara,&costume,&variant,0,0,0,0);
 if(!Port_StoryNappaOutfitOwns(actor,chara,costume,variant))return 0;
 m=BtlMember_GetActive(c);m->costume=costume;m->gauge.variant=variant;
 BtlChange_SetDone(actor);sStoryNappaOutfit=-1;return 1;
}

void DFResolve31(BtlMemberChr* c,int a){damage_from(c,10000,0x3c0,a,-1,0);} void DFResolve(BtlMemberChr* c,int a){damage_from(c,1,0,a,-1,0);}

int DFGauge(BtlMemberChr *c){return BtlMember_GetActiveGauge(c)->maxPower;}
int CombatDamage64(void *victim,D64 amount,int flags,int attacker){return combat_damage_with_profile(victim,amount,flags,attacker,-1,0);}
