/* Round 120: Saitama (825, Modo Serio 826) and Shaggy (827), models by Kinnikuchu. Round 123: measured against the
   rival and by kind of hit (the numbers and the reasons: mech_r123.h, tested in port/tests/r118/test_mech_r123.c).
   - Saitama fights at rival x 70 % at least (Serious x 100 %) and adapts up to x 110 % (Serious x 150 %): hits taken
     weigh most, then hits given and time, more under half life. He adapts per kind: melee, ki blasts and supers each
     hurt less the more of that kind he has taken (supers per technique; the same technique again, less still), never
     below 15 % of the hit. Ki blasts he knows he can swat away (none of the damage); in Serious, also non-Ultimate
     supers once he has seen three. Serious (826) opens at life <= 60 % or once he reaches the rival, never goes back,
     and hits 15 % harder at life <= 30 %.
   - Shaggy goes 1 % -> 3 % -> 10 % -> 50 % -> 100 % (life, time, the rival's Blast 2 / Ultimates); each step raises
     his power (x1.00 .. x2.20 his own, and at least rival x 0 / 50 / 80 / 110 / 200 %) and the share of hits he slips
     (5 .. 32 %, never Ultimates). No Kaioken (the user's call).
   - Round 123: the power they fight with now reaches the damage (ps_off_ratio / ps_def_ratio, like Moro, the copiers,
     Ego and Broly); in round 120 it only moved Port_ActorEffectivePower, which only the CPU read.
   - Round 127 (mech_r127.h, option "mech_sai_progressive"): Saitama starts with nothing adapted; the first hit wakes
     his bar and his power is his own number that grows by learning (no share of the rival worked out every frame). A
     rival's new form puts the bar at 0 until the first hit against it. Shaggy's power no longer jumps with the rival's
     form or with a change of target: it goes there smoothly.
   Off in netplay and replays, like the rest of the mod mechanics. Included at the end of mod_exhaustion_native.inc. */
#include "mech_r123.h"
#include "mech_r127.h"
extern long long Port_CharaPowerValue(int, int);

static MechR118Saitama sR120Sai[EXH_N];   /* the same-technique memory (mech_r118) */
static MechR123Saitama sR123Sai[EXH_N];   /* the adaptation against the rival, per kind */
static MechR118Shaggy sR120Sha[EXH_N];
static int sR120LastTech[EXH_N], sR120LastTechBy[EXH_N], sR120LastQ8[EXH_N], sR120RivalAct[EXH_N];
static int sR123Depth;                    /* Saitama vs Saitama: a rival's power must not ask back for ours */
static int sR123RivalIdx[EXH_N];          /* round 123b: the rival last seen, and its power then (escalation) */
static long long sR123RivalPow[EXH_N];
static MechR127Sai sR127[EXH_N];          /* round 127: what Saitama has learnt, per rival */
static long long sR127Sha[EXH_N];         /* round 127: the power Shaggy fights with, smoothed */
static int sR127ShaUp[EXH_N];             /* ticks left of the quick rise after a phase */

static int r148_evolved(int c);
static void r148_reset(int i); /* round 148: mod_r148_mechs.inc */
static long long r148_power(int i, int chara, long long p);
static void r148_tick(int i, BtlActJChr *c, BtlActJMember *m);
static int r148_hit(int i, int other, BtlActJMember *m, int amount, int heavy, int atk);
static void r148_hud(int i, int chara, int *o);
static int r149_is(int c); /* round 149: mod_r149_mechs.inc */
static void r149_reset(int i);
static long long r149_power(int i, int chara, long long p);
static int r149_kind(BtlActJChr *ac, int tkind, int hkind);
static void r149_tick(int i, BtlActJChr *c, BtlActJMember *m);
static int r149_give(int i, int other, BtlActJMember *m, BtlActJChr *dc, BtlActJMember *dm, int amount, int tkind, int kind);
static int r149_take(int i, int other, BtlActJChr *c, BtlActJMember *m, int amount, int kind);
static void r149_hud(int i, int chara, int *o);
static int r176_is(int c); /* round 176: mod_r176_cape.inc */
static void r176_reset(int i);
static long long r176_power(int i, int chara, long long p);
static void r176_tick(int i, BtlActJChr *c, BtlActJMember *m);
static int r176_give(int i, BtlActJMember *m, BtlActJChr *dc, int amount, int tkind);
static int r176_take(int i, BtlActJChr *c, BtlActJMember *m, int amount);
static void r176_hud(int i, int chara, int *o);
static void r214_reset(int i); /* round 214: mod_r214_mechs.inc */
static void r214_tick(int i, BtlActJChr *c, BtlActJMember *m);
static int r214_give(int i, BtlActJMember *m, int amount);
static int r214_take(int i, int by, BtlActJChr *c, BtlActJMember *m, int amount);
static void r214_hud(int i, BtlActJMember *m, int *o);
#include "mod_r159_mechs.inc" /* round 159: the limiter, healing on transforming */
static int r120_is_saitama(int c) { return !Port_IsBeta25() && (c == 825 || c == 826); }
static int r120_is_shaggy(int c) { return !Port_IsBeta25() && c == 827; }
static int r120_on(void) { return !Port_NetActive() && !BattleReplay_IsActive() && Port_Setting("saitama_shaggy_mechanics", 1); }

static int r127_on(void) { return r120_on() && r124_on() && Port_Setting("mech_sai_progressive", 1); }

static void r120_reset(int i) {
    if (i < 0 || i >= EXH_N) return;
    mech_r127_reset(&sR127[i]);
    r148_reset(i);
    r149_reset(i);
    r176_reset(i);
    r214_reset(i);
    r159_reset(i);
    sR127Sha[i] = 0; sR127ShaUp[i] = 0;
    mech_r118_saitama_reset(&sR120Sai[i]);
    mech_r123_sai_reset(&sR123Sai[i]);
    mech_r118_shaggy_reset(&sR120Sha[i]);
    sR120LastTech[i] = -1; sR120LastTechBy[i] = -1; sR120LastQ8[i] = 256; sR120RivalAct[i] = -1;
    sR123RivalIdx[i] = -1; sR123RivalPow[i] = 0;
}

static int r120_hp_pct(int actor) {
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    int mx;
    if (!g) return -1;
    mx = *(int *)((unsigned char *)g + 4);
    if (mx <= 0) return -1;
    return (int)((long long)g->health * 100 / mx);
}

static int r120_rival(int actor) {
    int t = Port_CamTarget(actor);
    if (t >= 0 && t < EXH_N && t < BtlChar_GetCount() && t != actor && Port_IsEnemy(actor, t)) {
        BtlActJChr *e = BtlChar_Get(t);
        BtlActJGauge *eg = e ? BtlMember_GetActiveGauge(e) : NULL;
        if (eg && eg->health > 0) return t;
    }
    return -1;
}

/* The rival's power as it fights (its own mechanics included); one level deep, then its base. */
static long long r120_rival_power(int actor) {
    int t = r120_rival(actor);
    long long p;
    if (t < 0) return kk_rival_power(actor);
    if (sR123Depth > 0) {
        BtlActJChr *e = BtlChar_Get(t);
        BtlActJMember *em = e ? BtlMember_GetActive(e) : NULL;
        return em ? Port_R214Pow(em) : 0;
    }
    sR123Depth++;
    p = Port_ActorEffectivePower(t);
    sR123Depth--;
    return p;
}

/* Round 127: the power fighter k has now (its base when asked from inside another one's), 0 if it is not there. */
static long long r127_live(int k) {
    BtlActJChr *e = (k >= 0 && k < EXH_N && k < BtlChar_GetCount()) ? BtlChar_Get(k) : NULL;
    BtlActJMember *em = e ? BtlMember_GetActive(e) : NULL;
    BtlActJGauge *eg = e ? BtlMember_GetActiveGauge(e) : NULL;
    long long p;
    if (!em || !eg || eg->health <= 0) return 0;
    if (sR123Depth > 0) return Port_R214Pow(em);
    sR123Depth++;
    p = Port_ActorEffectivePower(k);
    sR123Depth--;
    return p;
}

/* Saitama's record of rival k brought up to date (its form, its power). */
static void r127_see(int actor, int k) {
    BtlActJChr *e = (k >= 0 && k < EXH_N && k < BtlChar_GetCount()) ? BtlChar_Get(k) : NULL;
    BtlActJMember *em = e ? BtlMember_GetActive(e) : NULL;
    long long live = em ? r127_live(k) : 0;
    if (live <= 0) return;
    if (mech_r127_see(&sR127[actor], k, em->chara, live))
        battle_log("SAITAMA-RESET actor=%d rival=%d form=%d vs_rival=%d%%", actor, k, em->chara, mech_r123_vs_rival_pct(sR127[actor].shown, live));
}

/* A hit he gives (taken 0) or takes (1) against k: the resistances per kind as before, the learning by mech_r127. */
static void r127_hit(int actor, int k, long long own, int hkind, int heavy, int taken, int newTech) {
    int ap = sR123Sai[actor].adapt_pm, hp = r120_hp_pct(actor), step;
    mech_r123_sai_on_hit(&sR123Sai[actor], hkind, heavy, taken, newTech, hp);
    sR123Sai[actor].adapt_pm = ap;
    if (k < 0 || k >= EXH_N || !Port_IsEnemy(actor, k)) return;
    r127_see(actor, k);
    step = taken ? (heavy ? MECH_R123_SAI_TAKEN_HEAVY : MECH_R123_SAI_TAKEN_LIGHT) : (heavy ? MECH_R123_SAI_GIVEN_HEAVY : MECH_R123_SAI_GIVEN_LIGHT);
    if (taken && hkind == MECH_R123_KIND_SUPER && !newTech) step = 0; /* a technique teaches once, not per hit */
    if (mech_r127_hit(&sR127[actor], k, own, step, sR123Sai[actor].serious, hp))
        battle_log("SAITAMA-WAKE actor=%d rival=%d taken=%d own=%d%% learnt=%d%%", actor, k, taken,
                   mech_r123_vs_rival_pct(own, sR127[actor].r[k].ref), mech_r123_vs_rival_pct(sR127[actor].level, sR127[actor].r[k].ref));
}

/* Every frame of Saitama: the rival in front, the bar, the power he fights with. */
static void r127_sai_tick(int actor, BtlActJMember *m, int still) {
    long long own = Port_CharaPowerValue(m->chara, m->costume), top = 0, p;
    MechR127Sai *st = &sR127[actor];
    int k, t = r120_rival(actor), ser = sR123Sai[actor].serious;
    if (t >= 0) r127_see(actor, t);
    if (!still) mech_r127_tick(st, t, own, ser, r120_hp_pct(actor));
    for (k = 0; k < EXH_N && k < BtlChar_GetCount(); k++) {
        if (k == actor || !Port_IsEnemy(actor, k)) continue;
        p = r127_live(k);
        if (p > top) top = p;
    }
    st->shown = mech_r127_smooth(st->shown, mech_r127_target(st, own, top, ser), MECH_R127_UP_TAU, MECH_R127_DOWN_TAU);
    if (t >= 0) sR123Sai[actor].adapt_pm = st->r[t].fill_pm; /* the wheel and the HUD read it here */
}

/* Port_ActorEffectivePower: what the adaptation / the phase makes of the base. */
static long long r120_power(int actor, int chara, long long p) {
    if (actor < 0 || actor >= EXH_N || !r120_on()) return p;
    if (r120_is_saitama(chara)) {
        if (r127_on()) return sR127[actor].shown > 0 ? sR127[actor].shown : p; /* round 127: his own number */
        if (r124_on()) { /* round 124: the staircase of his wheel's turns, his adaptation as the fill */
            long long riv = r120_rival_power(actor), rel;
            if (riv <= 0) return p;
            rel = mech_r124_mul_pct_ll(riv, r124_sai_pct(actor, sR123Sai[actor].serious));
            return rel > p ? rel : p;
        }
        return mech_r123_sai_effective(&sR123Sai[actor], p, r120_rival_power(actor));
    }
    if (r120_is_shaggy(chara) && r127_on() && sR127Sha[actor] > 0) return sR127Sha[actor];
    if (r120_is_shaggy(chara)) return mech_r123_shaggy_effective(&sR120Sha[actor], p, r120_rival_power(actor));
    return r176_power(actor, chara, r149_power(actor, chara, r148_power(actor, chara, p)));
}

/* 1: the rival's current action is a Blast 2, 2: an Ultimate, 0: neither. */
static int r120_tech_kind(int who) {
    BtlActJChr *c = (who >= 0 && who < EXH_N && who < BtlChar_GetCount()) ? BtlChar_Get(who) : NULL;
    int a, k;
    if (!c) return 0;
    a = BtlAct_GetCurrent(c);
    if (!BtlAct_IsTechniqueId(a)) return 0;
    if (BtlAct_GetTechniqueAction(c, 4) == a) return 2; /* slots 2, 3: Blast 2; 4: the Ultimate */
    for (k = 2; k < 4; k++) if (BtlAct_GetTechniqueAction(c, k) == a) return 1;
    return 0;
}

/* The kind of the hit being dealt now: the game's own source when it gives one (Port_DmgSrcGet), else the
   attacker's action, as the CPU's damage report reads it (Port_CpuCreditDamage). */
static int r123_hit_kind(BtlActJChr *ac) {
    int a = ac ? BtlAct_GetCurrent(ac) : 0, guess, src;
    guess = BtlAct_IsTechniqueId(a) ? MECH_R123_KIND_SUPER : ct_melee_act(a) ? MECH_R123_KIND_MELEE : MECH_R123_KIND_KI;
    src = Port_DmgSrcGet ? Port_DmgSrcGet() : -1;
    return ai_r84_dmg_kind(src, guess);
}

static unsigned int r123_roll(int who, int amount, unsigned int salt) {
    unsigned int x = (unsigned int)sBattleLogFrame * 2246822519u ^ (unsigned int)(who + 7) * 0x9E3779B9u ^ (unsigned int)amount ^ salt;
    if (x == 0) x = 0x6D2B79F5u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return x % 100u;
}

/* Round 123b: 1 when the rival in front has escalated (+20 % against the last seen of that same rival). */
static int r123_rival_escalated(int actor) {
    int t = r120_rival(actor), up = 0;
    long long p;
    if (t < 0) return 0;
    p = r120_rival_power(actor);
    if (t == sR123RivalIdx[actor]) up = mech_r123_escalated(sR123RivalPow[actor], p);
    if (t != sR123RivalIdx[actor] || up || p < sR123RivalPow[actor]) { sR123RivalIdx[actor] = t; sR123RivalPow[actor] = p; }
    return up;
}

/* Every frame, per fighter (the wear loop). */
static void r120_tick(int actor) {
    BtlActJChr *c; BtlActJMember *m;
    int hp, rv, kind, b2 = 0, ub = 0;
    if (actor < 0 || actor >= EXH_N || !r120_on()) return;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return;
    r148_tick(actor, c, m);
    r149_tick(actor, c, m);
    r176_tick(actor, c, m);
    r214_tick(actor, c, m); /* round 214 */
    r159_tick(actor, c, m);
    if (((r120_is_saitama(m->chara) && !r127_on()) || r120_is_shaggy(m->chara)) && r123_rival_escalated(actor)) {
        if (r120_is_saitama(m->chara)) {
            { int b = sR123Sai[actor].adapt_pm; mech_r123_sai_grow(&sR123Sai[actor], MECH_R123_SAI_ESCALATE_PM, r120_hp_pct(actor)); r124_sai_lin(actor, b); }
            battle_log("SAITAMA-ESCALATE actor=%d rival=%d adapt=%d vs_rival=%d%%", actor, sR123RivalIdx[actor],
                       sR123Sai[actor].adapt_pm, mech_r123_vs_rival_pct(Port_ActorEffectivePower(actor), sR123RivalPow[actor]));
        } else {
            ub = 1; /* Shaggy: the rival going up pushes his phase like an Ultimate seen */
            battle_log("SHAGGY-ESCALATE actor=%d rival=%d", actor, sR123RivalIdx[actor]);
        }
    }
    if (r120_is_saitama(m->chara)) {
        if (m->chara == 826 && !sR123Sai[actor].serious) {
            mech_r118_saitama_enter_serious(&sR120Sai[actor]);
            sR123Sai[actor].serious = 1;
            battle_log("SAITAMA-SERIOUS actor=%d adapt=%d vs_rival=%d%%", actor, sR123Sai[actor].adapt_pm,
                       mech_r123_vs_rival_pct(Port_ActorEffectivePower(actor), r120_rival_power(actor)));
        }
        if (r127_on()) { r127_sai_tick(actor, m, BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)); return; }
        if (BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
        { int b = sR123Sai[actor].adapt_pm; mech_r123_sai_tick(&sR123Sai[actor], r120_hp_pct(actor)); r124_sai_lin(actor, b); }
        return;
    }
    if (!r120_is_shaggy(m->chara)) return;
    if (r127_on()) { /* his power goes to its place smoothly: quick after a phase, slow when it is the rival who changed */
        sR127Sha[actor] = mech_r127_smooth(sR127Sha[actor], mech_r123_shaggy_effective(&sR120Sha[actor],
                              Port_CharaPowerValue(m->chara, m->costume), r120_rival_power(actor)), sR127ShaUp[actor] > 0 ? 45 : 240, 90);
        if (sR127ShaUp[actor] > 0) sR127ShaUp[actor]--;
    } else sR127Sha[actor] = 0;
    if (BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    hp = r120_hp_pct(actor);
    rv = r120_rival(actor);
    kind = r120_tech_kind(rv);
    if (rv >= 0) {
        BtlActJChr *rc = BtlChar_Get(rv);
        int a = rc ? BtlAct_GetCurrent(rc) : -1;
        if (kind && a != sR120RivalAct[actor]) { if (kind == 1) b2 = 1; else ub = 1; } /* once per technique */
        sR120RivalAct[actor] = kind ? a : -1;
    }
    if (mech_r118_shaggy_tick(&sR120Sha[actor], hp, b2, ub, 0)) {
        sR127ShaUp[actor] = 135;
        battle_log("SHAGGY-PHASE actor=%d pct=%d hp=%d vs_rival=%d%%", actor, mech_r118_shaggy_pct(&sR120Sha[actor]), hp,
                   mech_r123_vs_rival_pct(Port_ActorEffectivePower(actor), r120_rival_power(actor)));
    }
}

/* Round 125: ahead of the rival it shows. The first test of round 124 had 825 at 140-175 % of the rival and still
   losing the melee by 74 % (the power ratios of the damage tables do not follow a rival-relative power): when 825-827
   fight above the rival in front, they hit that many times harder and take that many times less (x1 .. x3); below
   him, nothing changes (the adaptation and the phases are the way up). attacking: 1 for a hit they give. */
static int r125_ahead_scale(int self, int other, int amount, int attacking) {
    long long mine, his;
    int q;
    if (amount <= 0 || self < 0 || self >= EXH_N || !Port_Setting("mech_ahead_scale", 1)) return amount;
    mine = Port_ActorEffectivePower(self);
    his = r120_rival_power(self);
    if (r127_on() && other >= 0 && other != self) { long long o = r127_live(other); if (o > 0) his = o; } /* round 127: against the one of this hit, not the one he looks at */
    if (mine <= 0 || his <= 0 || mine <= his) return amount;
    q = mech_r123_vs_rival_pct(mine, his);
    if (q > 300) q = 300;
    if (q <= 100) return amount;
    if (attacking) return r6_clamp_damage((long long)amount * q / 100);
    amount = (int)((long long)amount * 100 / q);
    return amount < 1 ? 1 : amount;
}

/* Port_SpecialAdjustDamage, after the attacker's own rules. */
static int r120_adjust_damage(int defSide, int hitIdx, int amount, int maxHp) {
    BtlActJChr *dc, *ac; BtlActJMember *dm, *am;
    int heavy, tkind, hkind;
    if (defSide < 0 || defSide >= EXH_N || amount <= 0 || !r120_on()) return amount;
    dc = BtlChar_Get(defSide); dm = dc ? BtlMember_GetActive(dc) : NULL;
    /* Round 123b: ki blasts, beams and supers often arrive with no hitter (logged by=-1): the rival in front of the
       one hit is taken as the hitter, so Saitama's / Shaggy's projectiles carry their power and Saitama tells the
       rival's supers apart. */
    if (!(hitIdx >= 0 && hitIdx < EXH_N && hitIdx < BtlChar_GetCount() && hitIdx != defSide)) hitIdx = r120_rival(defSide);
    ac = (hitIdx >= 0 && hitIdx < EXH_N && hitIdx < BtlChar_GetCount() && hitIdx != defSide) ? BtlChar_Get(hitIdx) : NULL;
    am = ac ? BtlMember_GetActive(ac) : NULL;
    tkind = am ? r120_tech_kind(hitIdx) : 0;
    hkind = tkind ? MECH_R123_KIND_SUPER : r123_hit_kind(ac);
    heavy = tkind != 0 || (maxHp > 0 && amount * 20 >= maxHp);
    /* the attacker */
    if (am && r120_is_saitama(am->chara)) { /* he learns from his own hits too; his adapted power hits */
        long long own = Port_CharaPowerValue(am->chara, am->costume);
        int hp = r120_hp_pct(hitIdx);
        float mult = ps_off_ratio(Port_ActorEffectivePower(hitIdx), own, 64.0f);
        if (r127_on()) r127_hit(hitIdx, defSide, own, hkind, heavy, 0, 0);
        else { int b = sR123Sai[hitIdx].adapt_pm; mech_r123_sai_on_hit(&sR123Sai[hitIdx], hkind, heavy, 0, 0, hp); r124_sai_lin(hitIdx, b); }
        if (mult > 1.0f) amount = r6_clamp_damage((long long)((double)amount * (double)mult));
        amount = (int)((long long)amount * mech_r118_saitama_attack_q8(&sR120Sai[hitIdx], hp) / 256);
        amount = r125_ahead_scale(hitIdx, defSide, amount, 1);
        amount = r159_strike(hitIdx, am, amount, heavy);
    } else if (am && r120_is_shaggy(am->chara)) {
        float mult = ps_off_ratio(Port_ActorEffectivePower(hitIdx), Port_CharaPowerValue(am->chara, am->costume), 64.0f);
        if (mult > 1.0f) amount = r6_clamp_damage((long long)((double)amount * (double)mult));
        amount = r125_ahead_scale(hitIdx, defSide, amount, 1);
    }
    if (am) amount = r148_hit(hitIdx, defSide, am, amount, heavy, 1);
    if (dm) amount = r148_hit(defSide, hitIdx, dm, amount, heavy, 0);
    if (am) amount = r149_give(hitIdx, defSide, am, dc, dm, amount, tkind, r149_kind(ac, tkind, hkind));
    if (am) amount = r176_give(hitIdx, am, dc, amount, tkind);
    if (am) amount = r214_give(hitIdx, am, amount); /* round 218 */
    if (dm) amount = r149_take(defSide, hitIdx, dc, dm, amount, r149_kind(ac, tkind, hkind));
    if (dm) amount = r176_take(defSide, dc, dm, amount);
    if (dm) amount = r214_take(defSide, ac ? hitIdx : -1, dc, dm, amount); /* round 214 */
    if (amount <= 0) return 0; /* round 176: getting up */
    /* the defender */
    if (dm && r120_is_saitama(dm->chara)) {
        MechR123Saitama *st = &sR123Sai[defSide];
        long long own = Port_CharaPowerValue(dm->chara, dm->costume);
        int newTech = 0, techQ8 = 256, swat, before = amount;
        float mult;
        if (hkind == MECH_R123_KIND_SUPER && ac) {
            int a = BtlAct_GetCurrent(ac);
            if (a != sR120LastTech[defSide] || hitIdx != sR120LastTechBy[defSide]) { /* once per technique, not per hit */
                sR120LastTech[defSide] = a; sR120LastTechBy[defSide] = hitIdx; newTech = 1;
                sR120LastQ8[defSide] = mech_r118_saitama_tech_resist_q8(&sR120Sai[defSide], (am ? am->chara : 0) * 1024 + a);
            }
            techQ8 = sR120LastQ8[defSide];
        } else sR120LastTech[defSide] = -1;
        if (r127_on()) r127_hit(defSide, hitIdx, own, hkind, heavy, 1, newTech);
        else { int b = st->adapt_pm; mech_r123_sai_on_hit(st, hkind, heavy, 1, newTech, r120_hp_pct(defSide)); r124_sai_lin(defSide, b); }
        swat = mech_r123_sai_swat_pct(st, hkind, tkind == 2);
        if (swat > 0 && (int)r123_roll(defSide, amount, 0x5A17u) < swat) {
            battle_log("SAITAMA-SWAT actor=%d by=%d kind=%d amount=%d pct=%d", defSide, hitIdx, hkind, amount, swat);
            return 0;
        }
        mult = ps_def_ratio(Port_ActorEffectivePower(defSide), own, 64.0f);
        if (mult > 1.0f) amount = (int)((float)amount / mult);
        amount = mech_r123_sai_scale_hit(amount, mech_r123_sai_taken_pm(st, hkind), techQ8);
        amount = r125_ahead_scale(defSide, hitIdx, amount, 0);
        if (newTech || (heavy && (sBattleLogFrame % 60) == 0))
            battle_log("SAITAMA-HIT actor=%d kind=%d %d->%d adapt=%d", defSide, hkind, before, amount, st->adapt_pm);
    }
    if (dm && r120_is_shaggy(dm->chara)) {
        if (tkind != 2 && (int)r123_roll(defSide, amount, 0u) < mech_r118_shaggy_dodge_pct(&sR120Sha[defSide])) {
            battle_log("SHAGGY-SLIP actor=%d by=%d amount=%d pct=%d", defSide, hitIdx, amount, mech_r118_shaggy_pct(&sR120Sha[defSide]));
            return 0;
        }
        if (tkind == 2) sR120Sha[defSide].ub_received++;
        {
            float mult = ps_def_ratio(Port_ActorEffectivePower(defSide), Port_CharaPowerValue(dm->chara, dm->costume), 64.0f);
            if (mult > 1.0f) amount = (int)((float)amount / mult);
            amount = r125_ahead_scale(defSide, hitIdx, amount, 0);
            if (amount < 1) amount = 1;
        }
    }
    return amount;
}

/* Port_IsFormAllowed: Saitama only takes Serious (826) when it is open for him. */
int Port_R120SeriousAllowed(void) {
    int i, n;
    if (!r120_on()) return 1;
    /* Round 122: only the fighters the fight has (the slots past BtlChar_GetCount() hold no fighter: reading them
       crashed the fight's start, BtlChar_Reset -> Port_PatchSkillText -> Port_IsFormAllowed). */
    n = BtlChar_GetCount();
    if (n > EXH_N) n = EXH_N;
    for (i = 0; i < n; i++) {
        BtlActJChr *c = BtlChar_Get(i);
        BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
        if (m && m->chara == 825 && r124_on()) { /* round 124: at life <= 60 % or once his wheel takes him to the rival */
            int hp = r120_hp_pct(i);
            if (r127_on()) { /* round 127: hurt, or two turns in and level with the rival */
                if ((hp >= 0 && hp <= MECH_R123_SAI_SER_HP_PCT) || (sR124W[i].turns >= 2 &&
                    mech_r123_vs_rival_pct(sR127[i].shown, r120_rival_power(i)) >= 100)) return 1;
            } else if ((hp >= 0 && hp <= MECH_R123_SAI_SER_HP_PCT) || r124_sai_pct(i, 0) >= 100) return 1;
        } else if (m && m->chara == 825 &&
            mech_r123_sai_can_serious(&sR123Sai[i], Port_CharaPowerValue(m->chara, m->costume), r120_rival_power(i), r120_hp_pct(i)))
            return 1;
    }
    return 0;
}

/* Port_MechHud: Saitama 5 (aux: adaptation 0..1000, pct: power against the rival %), Shaggy 6 (val: phase,
   pct: against the rival %). */
void Port_R120MechHud(int actor, int chara, int *o) {
    if (actor < 0 || actor >= EXH_N || !r120_on()) return;
    r148_hud(actor, chara, o);
    r149_hud(actor, chara, o);
    r176_hud(actor, chara, o);
    { BtlActJChr *hc = BtlChar_Get(actor); BtlActJMember *hm = hc ? BtlMember_GetActive(hc) : NULL; if (hm) r214_hud(actor, hm, o); }
    if (r120_is_saitama(chara)) {
        long long eff = Port_ActorEffectivePower(actor), riv = r120_rival_power(actor);
        o[0] = 5; o[2] = 0; o[4] = sR123Sai[actor].serious ? 1 : 0;
        o[5] = mech_r118_clamp(sR123Sai[actor].adapt_pm, 0, 1000);
        o[3] = mech_r123_vs_rival_pct(eff, riv);
        o[1] = mech_r159_lim_pack(&sR159L[actor]); /* round 159: his limiter */
    } else if (r120_is_shaggy(chara)) {
        int k = mech_r118_clamp(sR120Sha[actor].pct_idx, 0, 4);
        o[0] = 6; o[1] = k; o[2] = 0; o[3] = mech_r123_vs_rival_pct(Port_ActorEffectivePower(actor), r120_rival_power(actor));
        o[4] = k >= 4 ? 2 : k >= 3 ? 1 : 0; o[5] = mech_r118_shaggy_bar_pm(&sR120Sha[actor]);
    }
}

/* Round 123b: what the CPU measures Saitama / Shaggy by (ct_battle_power and the threat scan in
   mod_cpu_tactics_native.inc): the power they fight with, so a rival feels the adaptation and escalates; 0 for
   anyone else (they keep their base). */
long long Port_R123PressurePower(int actor) {
    BtlActJChr *c; BtlActJMember *m;
    if (actor < 0 || actor >= EXH_N || actor >= BtlChar_GetCount() || !r120_on()) return 0;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (m && (r148_evolved(m->chara) || r149_is(m->chara) || r176_is(m->chara))) return Port_ActorEffectivePower(actor); /* round 148 */
    if (!m || !(r120_is_saitama(m->chara) || r120_is_shaggy(m->chara))) return 0;
    return Port_ActorEffectivePower(actor);
}
