#include "common.h"
#include "battle/btl_char_member.h"
#include "mod_damage_safe.h"
#include "mod_combat_damage.h"

/*
 * Team members, parameters and gauges of a fighter: 0x1CDCA8..0x1CF578.
 *
 *   0x1CDD40..0x1CE630  member entries: parameter load, lookups, the active member, the switch candidate
 *   0x1CE630..0x1CF220  health, ki, blast stock and the +0x1C gauge of the active member; abilities
 *   0x1CF220            per-frame queued damage and drain
 *   (0x1CF578..0x1D00D8, the one-frame effect request bits and the effects / sounds they spawn, is the first part
 *   of src/battle/btl_char_fx.c: BtlFx_UpdateGroundFx needs the request-bit helpers in its translation unit)
 *
 * Units: health 10000 per bar; ki 0..100000; blast stock 100000 per stock; the +0x1C gauge 0..30000.
 * Nothing here regenerates a gauge over time: this module only offers the add / spend calls. The per-frame
 * function (BtlMembers_UpdateQueuedDamage) applies damage and drain that a fighter queued against its opponent.
 * No random draw is made by the gauge code; the effect code picks sound variants with BtlChar_FrameMod.
 *
 * The file starts at 0x1CDCA8 with BtlColl_NextPoolMember: BtlMember_Damage only compiles to the original bytes
 * when that callee is defined earlier in the same file, so the original object starts there or earlier.
 *
 * Callees outside this file, as far as this file shows what they are:
 *   BtlAnim_GetFlags(BtlAnim_GetId(chr))  flags of the current animation: 0x800 halves damage taken, 8 without 0x10
 *                                         is the window in which queued drain runs
 *   BtlAnim_TestAttr(chr, 1 << 33)        the animation's "deal the queued hit now" event
 *   BtlOpp_HasAbility(chr, n)              BtlMember_HasAbility(the opponent, n)
 *   BtlParam_GetDamageTakenScale(chr)                    float at (object + 0x91C) + 0x7C: the character's damage-taken multiplier
 *   BtlStat_GetScale7(chr)                second damage-taken multiplier, from the member's bonus level
 *   BtlColl_NextPoolMember(chr)                    side 1 in mode 3: brings in the next opponent of the pool (BtlMember_Replace)
 *   EftShot_Request / EftTransform_Start / EftTransform_Flash / EftTransform_End / EftImpact_SpawnHit   effect spawners
 */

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

extern BtlMemberRoster *gBtlChars;

/* Opponent queue of mode 3 (battle work + 0x5A8); local view of BattleMemberPool. */
typedef struct BtlMemberPool {
    /* 0x00 */ s32 cur;
    /* 0x04 */ s32 count;
    /* 0x08 */ u8 members[50][0x64];
} BtlMemberPool;

extern BtlMemberPool *Battle_GetWork5A8(void);

/* Mode 3: brings in the next opponent of the pool for side 1. 0x1CDCA8, in front of the member code proper: it is
 * the first function of this file because BtlMember_Damage only compiles to the original bytes with it defined
 * above (the functions before it are src/battle/btl_char_coll_b.c). */
void BtlColl_NextPoolMember(BtlMemberChr *chr) {
    BtlMemberPool *pool;
    s32 next;

    if (chr->side != 1) {
        return;
    }
    pool = Battle_GetWork5A8();
    if (pool == NULL) {
        return;
    }
    next = pool->cur + 1;
    if (next < pool->count) {
        if (BtlMember_Replace(chr, (BtlMemberSetup *)pool->members[next]) >= 0) {
            pool->cur = next;
        }
    }
}

/* Loads a member's gauge maxima from the character table and its abilities; with init also the starting values. */
void BtlMember_LoadParams(BtlMemberChr *chr, s32 member, s32 init, f32 healthPct, s32 variant) {
    BtlMember *m = BtlMember_Get(chr, member);
    BtlMemberGauge *g = &m->gauge;

    if (init) {
        g->unk30 = 0;
        g->fused = 0;
    }
#ifdef PORT
    /* New split forms use their own maxima, including fusion-born forms.
       The native transformation path already preserves current health ratio. */
    extern int Port_Beta8UsesMemberStats(int),Port_BattleScaleMode(void);
    if (g->fused == 0 || Port_Beta8UsesMemberStats(m->chara) || Port_BattleScaleMode()!=3) {
#else
    if (g->fused == 0) {
#endif
        g->healthMax = gBtlChars->paramTbl[m->chara].healthMax;
        #ifdef PORT
        {extern int Port_BattleScaleHealth(int,int,int);g->healthMax=Port_BattleScaleHealth(m->chara,m->costume,g->healthMax);}
#endif
        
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
#ifdef PORT
        {extern int Port_ScenarioHealthMax(int,int);g->healthMax=Port_ScenarioHealthMax(chr->side,g->healthMax);}
        {extern int Port_CostumeHealthMax(int,int,int);g->healthMax=Port_CostumeHealthMax(m->chara,m->costume,g->healthMax);}
        {extern int Port_PotaraHealthBars(int);int bars=Port_PotaraHealthBars(m->chara);if(bars>0&&g->healthMax>bars*10000)g->healthMax=bars*10000;}
#endif
    }
    g->kiMax = 100000;
    g->blastMax = gBtlChars->paramTbl[m->chara].blastStocks * 100000;
    if (init) {
        g->health = g->healthMax * healthPct / 100.0f;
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

/* Returns member entry n. */
BtlMember *BtlMember_Get(BtlMemberChr *chr, s32 n) {
    return &chr->members[n];
}

/* Returns the entry of the member that is fighting. */
BtlMember *BtlMember_GetActive(BtlMemberChr *chr) {
    return BtlMember_Get(chr, chr->active);
}

/* Returns the present member that is the given character, or NULL. */
BtlMember *BtlMember_FindPresent(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->present != 0 && BtlMember_Get(chr, i)->chara == chara) {
            return BtlMember_Get(chr, i);
        }
    }
    return NULL;
}

/* Returns the index of the present member that is the given character, or -1. */
s32 BtlMember_FindPresentIndex(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->present != 0 && BtlMember_Get(chr, i)->chara == chara) {
            return i;
        }
    }
    return -1;
}

/* Returns the gauge block of member n. */
BtlMemberGauge *BtlMember_GetGauge(BtlMemberChr *chr, s32 n) {
    return &BtlMember_Get(chr, n)->gauge;
}

/* Returns the gauge block of the member that is fighting. */
BtlMemberGauge *BtlMember_GetActiveGauge(BtlMemberChr *chr) {
    return &BtlMember_GetActive(chr)->gauge;
}

/* Rebuilds the first defeated, non-active slot from a setup member; returns the slot or -1. */
s32 BtlMember_Replace(BtlMemberChr *chr, BtlMemberSetup *src) {
    s32 slot = -1;
    s32 i;
    BtlMember *m;
    f32 health;

    for (i = 0; i < BTL_MEMBER_SLOTS; i++) {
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

/* Returns the index of the member that is the given character (present or not), or -1. */
s32 BtlMember_FindIndex(BtlMemberChr *chr, s32 chara) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        if (BtlMember_Get(chr, i)->chara == chara) {
            return i;
        }
    }
    return -1;
}

/* Sets which member is fighting. */
void BtlMember_SetActiveIndex(BtlMemberChr *chr, s32 n) {
    chr->active = n;
}

/* Counts the present members that still have health. */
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

/* Returns which member is fighting. */
s32 BtlMember_GetActiveIndex(BtlMemberChr *chr) {
    return chr->active;
}

/* Returns the switch candidate after moving it off a defeated member and off the active one. */
s32 BtlMember_GetSwitchTarget(BtlMemberChr *chr) {
    if (BtlMember_GetGauge(chr, chr->switchTarget)->health <= 0) {
        BtlMember_NextSwitchTarget(chr);
    }
#ifdef PORT
    /* Mirrored fusion rows are live allies on stage, not bench members: never hand one to the switch flow. */
    { extern int Port_IsFusionMirror(const void *,int);
      if (Port_IsFusionMirror(chr, chr->switchTarget)) {
          BtlMember_NextSwitchTarget(chr);
      } }
#endif
    if (chr->switchTarget == chr->active) {
        BtlMember_NextSwitchTarget(chr);
    }
    return chr->switchTarget;
}

/* Sets the switch candidate; returns 1 if it was acceptable as given. */
s32 BtlMember_SetSwitchTarget(BtlMemberChr *chr, s32 n) {
    chr->switchTarget = n;
    return n == BtlMember_GetSwitchTarget(chr);
}

/* Moves the switch candidate to the next living member that is not fighting. */
void BtlMember_NextSwitchTarget(BtlMemberChr *chr) {
    s32 i;
    s32 n;
#ifdef PORT
    extern int Port_IsFusionMirror(const void *,int);
#endif

    for (i = 0; i < chr->memberCount; i++) {
        n = (chr->switchTarget + i + 1) % chr->memberCount;
#ifdef PORT
        if (Port_IsFusionMirror(chr, n)) {
            continue;
        }
#endif
        if (n != chr->active && BtlMember_GetGauge(chr, n)->health > 0) {
            chr->switchTarget = n;
            return;
        }
    }
}

/* Moves the switch candidate to the previous living member that is not fighting. */
void BtlMember_PrevSwitchTarget(BtlMemberChr *chr) {
    s32 i;
    s32 n;
#ifdef PORT
    extern int Port_IsFusionMirror(const void *,int);
#endif

    for (i = chr->memberCount - 1; i >= 0; i--) {
        n = (chr->switchTarget + i) % chr->memberCount;
#ifdef PORT
        if (Port_IsFusionMirror(chr, n)) {
            continue;
        }
#endif
        if (n != chr->active && BtlMember_GetGauge(chr, n)->health > 0) {
            chr->switchTarget = n;
            return;
        }
    }
}

/* Takes health from the active member after every modifier; returns the health actually lost.
 *
 * In order: halved when the current animation has flag 0x800; combo scaling from the 5th hit (3% less per hit down to
 * 50%, or 2% down to 70% when the attacker has ability 0x5D); the two defense multipliers (a non-zero amount never
 * drops below 1); drain is cancelled by ability 0x3F and halved by 0x3E; ability 0x76 takes no damage at all; nothing
 * happens outside fighter flag 3 unless BTL_DMG_ANY_STATE; amounts of 10 or more are rounded up to a multiple of 10;
 * modes 5 and 6, drain and BTL_DMG_NO_KILL leave at least 1 health. Then the combo counters, the KO events
 * (0x4A for the side, 0x48 and 0x51..0x53 for the opponent), event 0x59 for any loss, and on reaching 0 the ki, blast
 * and +0x1C gauges are emptied.
 */
/* Only matches with BtlColl_NextPoolMember defined above in this file (bgtz, not bgtzl, after BtlMember_CountAlive). */
static s32 damage_from(BtlMemberChr *chr, s32 amount, s32 flags,int owner,int profile,int costume) {
#ifdef PORT
    {extern int Port_DragonPowerTier(int,int);if(amount>0&&owner>=0&&Port_DragonPowerTier(owner,chr->side)>=2)return 0;}
    {extern int Port_ReviveProtected(int);if(Port_ReviveProtected(chr->side))return 0;}
    /* BtlMemberChr.side is the actor ID at offset 0 (BtlChar_Init: side=i).
       Do not confuse it with HitChr.side at offset 8, which is the view/team. */
    {extern int Port_StoryProtectedDamage(int,int);if(Port_StoryProtectedDamage(chr->side,flags))return 0;}
#endif

    BtlMemberCombo *combo = &chr->combo;
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);
    s32 before = g->health;

    s32 health;

    if (!(flags & BTL_DMG_NO_HALVE)) {
        if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
            amount /= 2;
        }
    }
    if (!(flags & BTL_DMG_NO_SCALING)) {
        s32 n = combo->hits - 4;

        if (n > 0) {
            s32 pct = n>=17?50:100-n*3;

            if (BtlOpp_HasAbility(chr, 0x5D)) {
                pct = n>=15?70:100-n*2;
            }
            amount = MD_MulDiv(amount,pct,100);
        }
    }
    if (!(flags & BTL_DMG_NO_DEFENSE)) {
        s32 second = 1;
        s32 v = MD_FloatScale(amount,BtlParam_GetDamageTakenScale(chr));

        if (v <= 0 && amount > 0) {
            amount = 1;
        } else {
            amount = v;
        }
        if (flags & BTL_DMG_GUARD_MASK) {
            second = BtlOpp_HasAbility(chr, 0x4C) == 0;
        }
        if (second) {
            v = MD_FloatScale(amount,BtlStat_GetScale7(chr));
            if (v <= 0 && amount > 0) {
                amount = 1;
            } else {
                amount = v;
            }
        }
    }
#ifdef PORT
    {extern int Port_BattleScaleDamageCap(int,int);if(!(flags&BTL_DMG_FORCE))amount=Port_BattleScaleDamageCap(amount,g->healthMax);}
#endif
    if (flags & BTL_DMG_DRAIN) {
        if (BtlMember_HasAbility(chr, 0x3F)) {
            amount = 0;
        } else if (BtlMember_HasAbility(chr, 0x3E)) {
            amount /= 2;
        }
    }
    if (BtlMember_HasAbility(chr, 0x76)) {
        amount = 0;
        flags |= BTL_DMG_FORCE;
    }
    if (amount <= 0) {
        if (!(flags & BTL_DMG_FORCE)) {
            return 0;
        }
        amount = 0;
    }
    if (!BtlChar_TestFlag(chr, 3) && !(flags & BTL_DMG_ANY_STATE)) {
        return 0;
    }
#ifdef PORT
    /* Merge note: upstream's percent-armor scaling runs before our special adjust / exhaustion feed, so the
       exhaustion drain sees the damage actually dealt. */
    {extern int Port_PercentImpact(int,int,int,int,int);
     amount=Port_PercentImpact(owner,chr->side,profile,costume,amount);}
    if (amount > 0) {
        extern void Port_ExhaustionOnDamage(int, int, int);
        extern int Port_SpecialAdjustDamage(int, int, int);
        if (!(flags & BTL_DMG_EXACT)) amount = Port_SpecialAdjustDamage(chr->side, amount, g->healthMax);
        Port_ExhaustionOnDamage(chr->side, amount, g->healthMax);
        { extern void Port_CpuCreditDamage(int, int, int, int); Port_CpuCreditDamage(owner, chr->side, amount, g->healthMax); } /* round 43: every hit to its maker (beams and ki too) */
    }
#endif
    if (!(flags & BTL_DMG_EXACT) && amount >= 10) {
        s32 r = amount % 10;

        if (r != 0) {
            amount = MD_Round10(amount);
        }
    }
#ifdef PORT
    extern int Port_TrainingNoKO(int);
#endif
    if (Battle_GetMode() == 5 || Battle_GetMode() == 6
#ifdef PORT
        || Port_TrainingNoKO(chr->side)
#endif
    ) {
        health = g->health;
        if (amount > health - 1) {
            amount = health - 1;
        }
    } else {
        health = g->health;
    }
    if (flags & BTL_DMG_DRAIN) {
        if (amount > health - 1) {
            amount = health - 1;
        }
    }
    if (flags & BTL_DMG_NO_KILL) {
        s32 lethalLimit = health > 0 ? health - 1 : 0;
        if (amount > lethalLimit)
            amount = lethalLimit;
    }
    g->health = health - amount;
#ifdef PORT
    if (health > 0 && g->health <= 0) { /* round 200 */
        extern void Port_FinishBlow(int, int, int) __attribute__((weak));
        extern int BtlChar_GetCount(void);
        int who = owner;
        if (Port_FinishBlow) Port_FinishBlow(who, chr->side, who >= 0 && who < BtlChar_GetCount() ? BtlAct_GetCurrent(BtlChar_Get(who)) : -1);
    }
#endif
    if (amount > 0 || (flags & BTL_DMG_FORCE)) {
        if (flags & BTL_DMG_NO_HIT) {
            if (!(flags & BTL_DMG_NO_TOTAL)) {
                combo->damage = MD_Add(combo->damage,amount);
                if (!(flags & BTL_DMG_NO_TIMER)) {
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
                combo->damage = amount;
            } else {
                combo->damage = MD_Add(combo->damage,amount);
            }
            combo->timer = MD_ComboTimer(combo->damage);
            if (combo->timer > 90) {
                combo->timer = 90;
            }
            combo->newHit = 1;
            combo->changed = 1;
        }
    }
    combo->drain = (flags >> 2) & 1;
    health = g->health;
    if (health < 0) {
        g->health = 0;
        health = 0;
    }
    if (amount > 0) {
        extern void Port_StagePhaseHit(int flags); /* round 181 */
        Port_StagePhaseHit(flags);
    }
    { extern void Port_DamageLog(int actor, int owner, int asked, int before, int after, int flags);
      if (amount > 0) Port_DamageLog(chr->side, owner, amount, before, health, flags); }
    if (before > 0 && health == 0) {
        s32 other = BtlOpp_GetPlayer(chr);

        BtlEvent_Raise(chr->side, 0x4A);
        BtlEvent_Raise(other, 0x48);
        if (flags & BTL_DMG_KO_EV53_A) {
            BtlEvent_Raise(other, 0x53);
        }
        if (flags & BTL_DMG_KO_EV53_B) {
            BtlEvent_Raise(other, 0x53);
        }
        if (flags & BTL_DMG_KO_EV52_A) {
            BtlEvent_Raise(other, 0x52);
        }
        if (flags & BTL_DMG_KO_EV52_B) {
            BtlEvent_Raise(other, 0x52);
        }
        if (flags & BTL_DMG_KO_EV51) {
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
#ifdef PORT
        {   /* Round 183: Royal Rumble: the next entrant takes the place of the one who fell */
            extern int Port_RumbleNext(int actor, int *chara, int *costume);
            extern void BtlMember_Init(void *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, void *items);
            int c, k;
            u32 in[0x64 / 4];
            extern void Port_RumbleFall(int actor, int by);
            extern int Port_LastHitter(int victim);
            extern int Port_RumbleFirst(int actor, int before);
            int first = Port_RumbleFirst(chr->side, before); /* round 208: one entrant per fall, not one per blow */
            if (first) Port_RumbleFall(chr->side, owner >= 0 ? owner : Port_LastHitter(chr->side)); /* round 211 */
            if (first && Port_RumbleNext(chr->side, &c, &k)) {
                memset(in, 0, sizeof(in));
                BtlMember_Init(in, c, k, 0, BtlMember_Get(chr, chr->active)->cpuLevel, 100.0f, NULL);
                BtlMember_Replace(chr, (BtlMemberSetup *)in);
            }
        }
#endif
        if (Battle_GetMode() == 3) {
            if (BtlMember_CountAlive(chr) <= 0) {
                BtlColl_NextPoolMember(chr);
            }
        }
    }
    return before - health;
}
s32 BtlMember_Damage(BtlMemberChr *chr, s32 amount, s32 flags) {return damage_from(chr,amount,flags,-1,-1,0);}

/* Gives health to the active member, up to its maximum. */
void BtlMember_AddHealth(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    if (amount > 0) {
        g->health += amount;
        if (g->health > g->healthMax) {
            g->health = g->healthMax;
        }
    }
}

/* Whether the active member has at least this much health. */
s32 BtlMember_HasHealth(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->health < amount) {
        return 0;
    }
    return 1;
}

/* Gives ki to the active member; returns what did not fit. */
s32 BtlMember_AddKi(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);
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

/* Whether the active member has at least this much ki. */
s32 BtlMember_HasKi(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->ki < amount) {
        return 0;
    }
    return 1;
}

/* Spends ki (nothing is spent under flag 6 unless forced); returns 1 if the gauge ran out. */
s32 BtlMember_SpendKi(BtlMemberChr *chr, s32 amount, s32 force) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);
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

/* Takes ki away from the active member; returns how much was taken. */
s32 BtlMember_DrainKi(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);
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

/* Adds to the blast stock gauge, up to its maximum. */
void BtlMember_AddBlast(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    g->blast += amount;
    if (g->blast > g->blastMax) {
        g->blast = g->blastMax;
    }
}

/* Whether the blast stock gauge holds at least this much. */
s32 BtlMember_HasBlast(BtlMemberChr *chr, s32 amount) {
    if (BtlMember_GetActiveGauge(chr)->blast < amount) {
        return 0;
    }
    return 1;
}

/* Spends blast stock, down to 0. */
void BtlMember_SubBlast(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    g->blast -= amount;
    if (g->blast < 0) {
        g->blast = 0;
    }
}

/* Adds to the +0x1C gauge, up to 30000. */
void BtlMember_AddMaxPower(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    g->maxPower += amount;
    if (g->maxPower > 30000) {
        g->maxPower = 30000;
    }
}

/* Subtracts from the +0x1C gauge, down to 0. */
void BtlMember_SubMaxPower(BtlMemberChr *chr, s32 amount) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    g->maxPower -= amount;
    if (g->maxPower < 0) {
        g->maxPower = 0;
    }
}

/* Sets the +0x1C gauge, clamped to 0..30000. */
void BtlMember_SetMaxPower(BtlMemberChr *chr, s32 value) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    g->maxPower = BtlUtil_Clamp(value, 0, 30000);
}

/* Health of the active member as a fraction of its maximum. */
f32 BtlMember_GetHealthRatio(BtlMemberChr *chr) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    if (g->healthMax > 0) {
        return (f32)g->health / (f32)g->healthMax;
    }
    return 0.0f;
}

/* Health of the whole team as a fraction of the summed maxima. */
f32 BtlMember_GetTeamHealthRatio(BtlMemberChr *chr) {
    s32 max = 0;
    s32 cur = 0;
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlMemberGauge *g = BtlMember_GetGauge(chr, i);

        cur += g->health;
        max += g->healthMax;
    }
    if (max > 0) {
        return (f32)cur / (f32)max;
    }
    return 0.0f;
}

/* Ki of the active member as a fraction of its maximum. */
f32 BtlMember_GetKiRatio(BtlMemberChr *chr) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    if (g->kiMax > 0) {
        return (f32)g->ki / (f32)g->kiMax;
    }
    return 0.0f;
}

/* Whether the active member's health is at its maximum. */
s32 BtlMember_IsHealthFull(BtlMemberChr *chr) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    if (g->health < g->healthMax) {
        return 0;
    }
    return 1;
}

/* Whether the active member's ki is at its maximum. */
s32 BtlMember_IsKiFull(BtlMemberChr *chr) {
    BtlMemberGauge *g = BtlMember_GetActiveGauge(chr);

    if (g->ki < g->kiMax) {
        return 0;
    }
    return 1;
}

/* Whether the +0x1C gauge is at 30000. */
s32 BtlMember_IsMaxPowerFull(BtlMemberChr *chr) {
    if (BtlMember_GetActiveGauge(chr)->maxPower < 30000) {
        return 0;
    }
    return 1;
}

/* Whether the active member has no health left. */
s32 BtlMember_IsHealthEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->health <= 0;
}

/* Whether the active member has no ki left. */
s32 BtlMember_IsKiEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->ki <= 0;
}

/* Whether the +0x1C gauge is empty. */
s32 BtlMember_IsMaxPowerEmpty(BtlMemberChr *chr) {
    return BtlMember_GetActiveGauge(chr)->maxPower <= 0;
}

/* Whether the active member has ability bit n. */
s32 BtlMember_HasAbility(BtlMemberChr *chr, s32 n) {
    return BtlMember_HasAbilityOf(chr, BtlMember_GetActiveIndex(chr), n);
}

/* Whether the given member has ability bit n. */
s32 BtlMember_HasAbilityOf(BtlMemberChr *chr, s32 member, s32 n) {
    BtlMember *m = BtlMember_Get(chr, member);
    u32 mask = 1 << (n & 0x1F);

    return (m->ability[n >> 5] & mask) != 0;
}

/* Whether the active member has any of eleven listed abilities. */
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

#ifdef PORT
static s32 Port_AssistQueuedDamage(BtlMemberChr*source,s32 damage,s32 flags){
    extern int Port_AssistDamage(int,int,int),Port_AssistBeamQueuedDamage(int,int,int);
    damage=Port_AssistBeamQueuedDamage(source->side,BtlOpp_GetPlayer(source),damage);
    if((flags&0x2000000)&&damage>0){extern void Port_ComboHit(int,int);Port_ComboHit(source->side,BtlOpp_GetPlayer(source));} /* round 182 */
    return (flags&0x2000000)?Port_AssistDamage(source->side,4,damage):damage;
}
#else
#define Port_AssistQueuedDamage(source,damage,flags) (damage)
#endif
#ifdef PORT
/* Only damage with an identified combat source inherits that fighter's power gap. */
static int combat_damage_with_profile(void *victim,int amount,int flags,int attacker,int profile,int costume){
    extern long long Port_CombatPowerGapForProfile(int,int,int,int);
    BtlMemberChr *chr = victim;
    extern int Port_PowerArmorStopsDamage(int, int);
    long long gap;


    gap = amount > 0 ? Port_CombatPowerGapForProfile(attacker,chr->side,profile,costume) : 0;
    if (gap) {
        if (BtlMember_GetActiveGauge(chr)->health <= 1)
            return 0;
        /* Reduce chip by the whole power ratio before native defense and rounding. */
        amount = gap > amount ? 1 : amount / (int)gap;
        flags |= BTL_DMG_NO_KILL;
    }
    {extern void BulmaCombatContact(int,int);int before=BtlMember_GetActiveGauge(chr)->health;int result=damage_from(chr,amount,flags,attacker,profile,costume);if(BtlMember_GetActiveGauge(chr)->health<before)BulmaCombatContact(attacker,chr->side);return result;}
}

/* Round 84: the source of the damage being applied, for the CPU's report and learning (techniques by their flags). */
static int sPortDmgSrc=-1;
int Port_DmgSrcSet(int src){int o=sPortDmgSrc;sPortDmgSrc=src;return o;}
int Port_DmgSrcGet(void){return sPortDmgSrc;}
int Port_CombatDamageFrom(void *victim,int amount,int flags,int attacker){
    int o=sPortDmgSrc,r;
    {extern int Port_FollowDamage(int,int);if(!(flags&0x3E00000))amount=Port_FollowDamage(attacker,amount);} /* round 132 */
    if(flags&0x3E00000)sPortDmgSrc=2;
    r=combat_damage_with_profile(victim,amount,flags,attacker,-1,0);
    sPortDmgSrc=o;return r;
}

/* Rush-cinematic hits bypass projectile collision. Notify Story only AFTER actual native damage. */
static s32 Port_StoryQueuedHit(BtlMemberChr*source,BtlMemberChr*victim,s32 damage,s32 flags){
    extern int Port_SatanBuuRushHit(void*,int*);
    int costume=0,profile=-1;
    if((flags&0x2000000)&&BtlMember_GetActive(source)->chara==55){
        int assist=Port_SatanBuuRushHit(source,&costume);
        if(assist>=0){profile=112;damage=assist;}
    }
    int amount=Port_AssistQueuedDamage(source,damage,flags);
    s32 lost;{int o=Port_DmgSrcSet((flags&0x3E00000)?2:-1);lost=combat_damage_with_profile(victim,amount,flags,source->side,profile,costume);Port_DmgSrcSet(o);}
    s32 slot=(flags&0x2000000)?4:(flags&0x1000000)?3:(flags&0x800000)?2:-1;
    if(source&&victim&&damage>0&&(slot==3||slot==-1)){extern void Port_SpecialCopyOnAttack(void*,void*);Port_SpecialCopyOnAttack(source,victim);}
    if(slot>=2){extern int Port_StoryGenkiCinematicHit(int,int,int);if(lost>0||Port_StoryGenkiCinematicHit(source->side,victim->side,slot)){extern void Port_StoryAttackContact(int,int,int);Port_StoryAttackContact(source->side,victim->side,0x100+slot);}}
    return lost;
}
#else
#define Port_StoryQueuedHit(source,victim,damage,flags) BtlMember_Damage(victim,damage,flags)
#endif
#ifdef PORT
#include "mod_environment_rules.h"
static void member_environment(BtlMemberChr *chr){
 extern int Battle_GetStage(void),BtlStage_IsReady(void),BtlScene_IsTimeStopped(void);
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_StoryHeld(int);
 extern int BtlCharApi_IsHidden(int),BtlCharApi_GetChara(int);
 extern float BtlStage_GetRadius(void);
 BtlMemberGauge*g;BtlMemberPose*p;float level;int stage,lava=0,amount;
 if(BtlChar_FrameMod(30)||BtlScene_IsTimeStopped()||!BtlStage_IsReady()||Port_NetActive()||BattleReplay_IsActive())return;
 if(!BtlChar_TestFlag(chr,3)||Port_StoryHeld(chr->side)||BtlCharApi_IsHidden(chr->objId))return;
 g=BtlMember_GetActiveGauge(chr);if(g->health<=0)return;
 stage=Battle_GetStage();p=BtlChar_GetPos(chr);
 /* Dying Namek is the reviewed native lava stage. Y increases downward. */
 if(stage==3&&ENV_Liquid(stage,0,0,BtlStage_GetRadius(),&level)&&p)lava=p->pos.y>=level-.5f;
 amount=ENV_Amount(g->healthMax,lava,stage==44,ENV_Buu(BtlCharApi_GetChara(chr->objId)));
 {extern void Port_GroundTrace(const char*,int,int,int,int);static int last[16],seen[16];if(stage==3&&chr->side>=0&&chr->side<16&&(!seen[chr->side]||last[chr->side]!=lava)){seen[chr->side]=1;last[chr->side]=lava;Port_GroundTrace("lava(actor,feetYx100,levelYx100,contact)",chr->side,p?(int)(p->pos.y*100):0,(int)(level*100),lava);}}
 if(amount<0){int heal=-amount,room=g->healthMax-g->health;if(heal>room)heal=room;if(heal>0)BtlMember_AddHealth(chr,heal);}
 else if(amount>0)BtlMember_Damage(chr,amount,BTL_DMG_NO_DEFENSE|BTL_DMG_EXACT|BTL_DMG_NO_HIT|BTL_DMG_NO_TOTAL|BTL_DMG_NO_TIMER|BTL_DMG_NO_HALVE|BTL_DMG_NO_SCALING|BTL_DMG_FORCE);
}
#endif
#ifdef PORT
void Port_GrabDiscardDamage(int actor) {
    BtlMemberChr *chr = BtlChar_Get(actor);

    memset(&chr->queue, 0, sizeof(chr->queue));
    chr->queue.drainFrom = -1;
}
#endif

/* Per frame: deals the damage each fighter has queued against its opponent, and runs its health / ki drain. */
void BtlMembers_UpdateQueuedDamage(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlMemberChr *chr = BtlChar_Get(i);
        BtlMemberChr *other;
        s32 active;
        s32 frame;

        if (BtlChar_IsFrozen(chr)) {
            continue;
        }
#ifdef PORT
        member_environment(chr);
#endif
        other = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlAnim_TestAttr(chr, 0x200000000)) {
            if (chr->queue.hits >= 2) {
                Port_StoryQueuedHit(chr,other,chr->queue.perHit,chr->queue.flags);
                chr->queue.total -= chr->queue.perHit;
                BtlChar_Vibrate(chr, 1.0f, 0.1f);
                BtlChar_Vibrate(other, 1.0f, 0.1f);
            } else {
                Port_StoryQueuedHit(chr,other,chr->queue.total,chr->queue.flags);
                chr->queue.total = 0;
                BtlChar_Vibrate(chr, 1.0f, 0.3f);
                BtlChar_Vibrate(other, 1.0f, 0.3f);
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
                    flags |= BTL_DMG_NO_DEFENSE | BTL_DMG_EXACT;
                } else {
                    flags |= BTL_DMG_NO_DEFENSE | BTL_DMG_EXACT | BTL_DMG_NO_HIT;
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
                Port_StoryQueuedHit(chr,other,chr->queue.total,chr->queue.flags);
            }
            chr->queue.unk0 = 0;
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
#ifdef PORT
            {extern void Port_AssistQueueDone(int);Port_AssistQueueDone(i);}
#endif
        }
    }
}

#ifdef PORT
/* Session checkpoint numeric state. Resource/model loading remains native; never memcpy pointers or pending drains. */
int Port_StoryResourceIO(int actor,int write,int*v){
 BtlMemberChr*c;BtlMember*m;BtlMemberGauge*g;
 if(actor<0||actor>=16||!v||(c=BtlChar_Get(actor))==0||(m=BtlMember_GetActive(c))==0)return 0;
 g=&m->gauge;
 if(!write){v[0]=m->chara;v[1]=m->costume;v[2]=g->health;v[3]=g->healthMax;v[4]=g->ki;v[5]=g->kiMax;v[6]=g->blast;v[7]=g->blastMax;v[8]=g->maxPower;return 1;}
 if(m->chara!=v[0])return 0; /* restore only after the real form's resources finish binding */
 g->healthMax=v[3]>0?v[3]:g->healthMax;g->health=v[2]<0?0:v[2]>g->healthMax?g->healthMax:v[2];
 g->ki=v[4]<0?0:v[4]>g->kiMax?g->kiMax:v[4];g->blast=v[6]<0?0:v[6]>g->blastMax?g->blastMax:v[6];
 g->maxPower=v[8]<0?0:v[8]>30000?30000:v[8];return 1;
}
#endif

#ifdef PORT
int Port_StoryScriptDamage(int actor);
void Port_StoryTailOutfit(int actor){Port_StoryScriptDamage(actor);}
#endif

#ifdef PORT
/* Quiet Story wardrobe swap: uses the native model queue, without a finisher
   action, damage, gauge refill or transformation. Costume indices are zero-based. */
static int sStoryNappaOutfit=-1,sStoryOutfitChara=-1,sStoryOutfitCostume=-1;
int Port_StoryWardrobeBusy(int actor){return actor>=0&&sStoryNappaOutfit==actor;}
int Port_StoryScriptDamage(int actor){BtlMemberChr*c;BtlMember*m;extern int Port_StoryActive(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||actor<0||actor>=16||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c)))return 0;
 if(m->gauge.variant)return 1;
 if(sStoryNappaOutfit>=0)return sStoryNappaOutfit==actor;
 sStoryNappaOutfit=actor;sStoryOutfitChara=m->chara;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,m->chara,m->costume,1,m->chara,m->chara,m->chara);return 1;
}
void Port_StoryNappaOutfitReset(void){sStoryNappaOutfit=sStoryOutfitChara=sStoryOutfitCostume=-1;}
void Port_StoryNappaOutfit(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryActive(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=80||m->gauge.health<=0)return;
 if(m->costume==1&&m->gauge.variant==1)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=80;sStoryOutfitCostume=1;
 BtlChange_RequestChara(actor,80,1,1,80,80,80);
}
void Port_StoryTienArmOutfit(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryChapter(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(Port_StoryChapter()!=6||actor<0||actor>=16||sStoryNappaOutfit>=0||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=27||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=27;sStoryOutfitCostume=m->costume;BtlChange_RequestChara(actor,27,m->costume,1,27,27,27);
}
/* Same quiet loader handshake; no finisher, transform or combat profile change. */
void Port_StoryRaditzOutfit(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryActive(void),Port_StoryChapter(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||Port_StoryChapter()!=2||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=77||m->gauge.health<=0||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=77;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,77,m->costume,1,77,77,77);
}
void Port_StoryStompOutfit(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryActive(void),Port_StoryChapter(void);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(!Port_StoryActive()||Port_StoryChapter()!=2||actor<0||actor>=16||sStoryNappaOutfit>=0||
    !(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->gauge.health<=0||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=m->chara;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,m->chara,m->costume,1,m->chara,m->chara,m->chara);
}
/* CH4 only: apply damage AFTER the child is rebound, including its ending double. */
void Port_StoryCh4Outfit(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryChapter(void);extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 if(Port_StoryChapter()!=3||actor<0||actor>=16||sStoryNappaOutfit>=0||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||m->chara!=13||m->gauge.variant)return;
 sStoryNappaOutfit=actor;sStoryOutfitChara=13;sStoryOutfitCostume=m->costume;
 BtlChange_RequestChara(actor,13,m->costume,1,13,13,13);
}
int Port_StoryCh4OutfitReady(int actor){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryChapter(void);
 return Port_StoryChapter()==3&&actor>=0&&actor<16&&(c=BtlChar_Get(actor))&&(m=BtlMember_GetActive(c))&&m->chara==13&&m->gauge.variant==1&&sStoryNappaOutfit!=actor;
}
/* A scene may take ownership after a normal hit has already queued damaged clothes.
   Complete that SAME model/variant request quietly; never adopt a transform or a new costume. */
int Port_StoryAdoptWardrobeLoad(int actor,int chara,int costume,int variant){
 BtlMemberChr*c;BtlMember*m;extern int Port_StoryActive(void),Port_StorySceneActorShown(int);
 extern int Port_StoryChapter(void),Port_SequencePartner(int);
 if(!Port_StoryActive()||actor<0||actor>=16||variant!=1||sStoryNappaOutfit>=0||
    !Port_StorySceneActorShown(actor)||!(c=BtlChar_Get(actor))||!(m=BtlMember_GetActive(c))||
    m->chara!=chara||m->costume!=costume||m->gauge.variant!=0)return 0;
 /* CH8's live paired rush must acknowledge its own load before advancing the shot. */
 if(Port_StoryChapter()==6&&Port_SequencePartner(actor)>=0)return 0;
 sStoryNappaOutfit=actor;sStoryOutfitChara=chara;sStoryOutfitCostume=costume;return 1;
}
int Port_StoryNappaOutfitOwns(int actor,int chara,int costume,int variant){
 return actor>=0&&actor==sStoryNappaOutfit&&chara==sStoryOutfitChara&&costume==sStoryOutfitCostume&&variant==1;
}
/* Read the actual load request: a quiet wardrobe swap never prepares the
   fighter's transformation form fields, so those fields are not its identity. */
int Port_StoryNappaOutfitLoaded(void*ptr,int actor){
 BtlMemberChr*c;BtlMember*m;int chara=-1,costume=-1,variant=-1;
 extern void BtlChange_SetDone(int),BtlChange_GetArgs(int*,int*,int*,int*,int*,int*,int*);
 extern int BtlChange_GetPlayer(void);
 if(actor!=sStoryNappaOutfit||actor<0||BtlChange_GetPlayer()!=actor||ptr!=(c=BtlChar_Get(actor)))return 0;
 BtlChange_GetArgs(&chara,&costume,&variant,0,0,0,0);
 if(!Port_StoryNappaOutfitOwns(actor,chara,costume,variant))return 0;
 m=BtlMember_GetActive(c);m->costume=costume;m->gauge.variant=variant;
 BtlChange_SetDone(actor);sStoryNappaOutfit=-1;return 1;
}
#endif
