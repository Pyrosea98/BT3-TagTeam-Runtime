/*
 * mech_r123.h - Round 123: Saitama and Shaggy measured against the rival, by kind of hit.
 *
 * What the round-120 test fight showed (Saitama 110B vs Goku (Super) 5.5T, power_scale_preset 2):
 *  - the adaptation could never reach a rival 50x stronger (it stopped at x3 his own base), and
 *  - the adapted power never reached the damage: it only moved Port_ActorEffectivePower, which the CPU reads;
 *    the other power mechanics (Moro, copiers, Ego, Broly) scale their hits with ps_off_ratio / ps_def_ratio and
 *    these two did not. He dealt 0.4 % and took 62.8 % before Serious, 98.7 % in all.
 *  - ki blasts and supers only hurt less when the very same technique repeated; volleys never.
 *
 * Saitama now (all of it relative to the rival in front of him, so it works at any point of the roster):
 *  - his power never drops below rival x 70 % (Serious x 100 %); the adaptation (0..1000 per mille) climbs from
 *    there to rival x 110 % (Serious x 150 %). Hits taken weigh most, then hits given and time; more at low life;
 *    each step is a share of what is left (it slows down near the top).
 *  - he adapts per kind of hit: melee, ki blasts, supers (Blast 2 / Ultimates). Each kind he has taken hurts less
 *    (melee a little, ki a lot, supers per technique that lands), capped, never below 15 % of the hit.
 *  - ki blasts he has adapted to: a chance to swat them away (none of the damage); in Serious also non-Ultimate
 *    supers after he has seen three.
 *  - Serious opens at life <= 60 % or when the adapted power reaches the rival, never goes back, keeps everything.
 * Shaggy: each phase also sets a floor against the rival (1 % none, 3 % 50 %, 10 % 80 %, 50 % 110 %, 100 % 200 %).
 *
 * Pure C99: static inline, integers, no <string.h>, no float, no rand(); one loop variable per function.
 */
#ifndef MECH_R123_H
#define MECH_R123_H

#include "mech_r118.h"

#define MECH_R123_KIND_MELEE  0
#define MECH_R123_KIND_KI     1
#define MECH_R123_KIND_SUPER  2

static const int MECH_R123_SAI_FLOOR_PCT[2] = {  70, 100 };  /* x rival, normal / Serious */
static const int MECH_R123_SAI_TOP_PCT[2]   = { 110, 150 };
/* adaptation per event, per mille of what is left */
#define MECH_R123_SAI_TAKEN_HEAVY   90
#define MECH_R123_SAI_TAKEN_LIGHT   35
#define MECH_R123_SAI_GIVEN_HEAVY   45
#define MECH_R123_SAI_GIVEN_LIGHT   15
#define MECH_R123_SAI_TIME          40   /* every 10 s */
#define MECH_R123_SAI_TIME_TICKS   300
#define MECH_R123_SAI_LOWHP_PCT     50   /* below: x1.5 */
#define MECH_R123_SAI_SER_HP_PCT    60
/* resistance per kind (per mille of the hit), per hit of that kind (supers: per technique), and its cap */
static const int MECH_R123_SAI_RES_STEP[3]   = {  10,  60, 100 };
static const int MECH_R123_SAI_RES_CAP[2][3] = { { 200, 500, 400 }, { 300, 700, 600 } };
#define MECH_R123_SAI_FLOOR_PM     150   /* a hit never does less than 15 % */
/* swat: ki blasts, 5 % per ki hit taken (Serious 8 %), cap 40 % (Serious 60 %); Serious supers 20 % after 3 */
#define MECH_R123_SAI_SWAT_KI_STEP     5
#define MECH_R123_SAI_SWAT_KI_STEP_SER 8
#define MECH_R123_SAI_SWAT_KI_CAP     40
#define MECH_R123_SAI_SWAT_KI_CAP_SER 60
#define MECH_R123_SAI_SWAT_SUPER_PCT  20
#define MECH_R123_SAI_SWAT_SUPER_SEEN  3

typedef struct {
    int adapt_pm;      /* 0..1000 */
    int serious;
    int kind_hits[3];  /* hits taken per kind (supers: techniques) */
    int ticks;
} MechR123Saitama;

static inline void mech_r123_sai_reset(MechR123Saitama *st) {
    mech_r118_zero(st, (int)sizeof(*st));
}

/* The power he fights with: his own, or the rival-relative floor..top by the adaptation, whichever is higher. */
static inline long long mech_r123_sai_effective(const MechR123Saitama *st, long long own_ll, long long rival_ll) {
    int mode, pct;
    long long rel;
    if (own_ll < 0LL) own_ll = 0LL;
    if (!st || rival_ll <= 0LL) return own_ll;
    mode = st->serious ? 1 : 0;
    pct = MECH_R123_SAI_FLOOR_PCT[mode] +
          (MECH_R123_SAI_TOP_PCT[mode] - MECH_R123_SAI_FLOOR_PCT[mode]) * mech_r118_clamp(st->adapt_pm, 0, 1000) / 1000;
    rel = mech_r118_mul_pct_ll(rival_ll, pct);
    return rel > own_ll ? rel : own_ll;
}

/* One adaptation step: step per mille of what is left (x1.5 below half life). Returns what was added. */
static inline int mech_r123_sai_grow(MechR123Saitama *st, int step_pm, int hp_pct) {
    int left, add;
    if (!st || step_pm <= 0) return 0;
    st->adapt_pm = mech_r118_clamp(st->adapt_pm, 0, 1000);
    if (hp_pct >= 0 && hp_pct < MECH_R123_SAI_LOWHP_PCT) step_pm = step_pm * 3 / 2;
    left = 1000 - st->adapt_pm;
    add = left * step_pm / 1000;
    if (add < 1 && left > 0) add = 1;
    st->adapt_pm += add;
    return add;
}

/* A hit taken or given. kind: MECH_R123_KIND_*; new_tech: a super that has not hit him yet in this landing. */
static inline int mech_r123_sai_on_hit(MechR123Saitama *st, int kind, int heavy, int received, int new_tech, int hp_pct) {
    if (!st) return 0;
    if (received) {
        kind = mech_r118_clamp(kind, 0, 2);
        if (kind != MECH_R123_KIND_SUPER || new_tech) {
            if (st->kind_hits[kind] < 100000) st->kind_hits[kind]++;
        }
        return mech_r123_sai_grow(st, heavy ? MECH_R123_SAI_TAKEN_HEAVY : MECH_R123_SAI_TAKEN_LIGHT, hp_pct);
    }
    return mech_r123_sai_grow(st, heavy ? MECH_R123_SAI_GIVEN_HEAVY : MECH_R123_SAI_GIVEN_LIGHT, hp_pct);
}

static inline int mech_r123_sai_tick(MechR123Saitama *st, int hp_pct) {
    if (!st) return 0;
    if (++st->ticks < MECH_R123_SAI_TIME_TICKS) return 0;
    st->ticks = 0;
    return mech_r123_sai_grow(st, MECH_R123_SAI_TIME, hp_pct);
}

/* What is left of a hit of this kind, per mille (1000 = all of it). The kind's count is read as it is now. */
static inline int mech_r123_sai_taken_pm(const MechR123Saitama *st, int kind) {
    int mode, red, n;
    if (!st) return 1000;
    kind = mech_r118_clamp(kind, 0, 2);
    mode = st->serious ? 1 : 0;
    n = st->kind_hits[kind] - 1;   /* the first one of a kind lands in full */
    if (n <= 0) return 1000;
    red = n > 1000 ? 1000 * MECH_R123_SAI_RES_STEP[kind] : n * MECH_R123_SAI_RES_STEP[kind];
    if (red > MECH_R123_SAI_RES_CAP[mode][kind]) red = MECH_R123_SAI_RES_CAP[mode][kind];
    return 1000 - red;
}

/* Combines the kind's resistance with the same-technique one (Q8 from mech_r118); never below 15 %. */
static inline int mech_r123_sai_scale_hit(int amount, int kind_pm, int tech_q8) {
    long long v;
    int floor_v;
    if (amount <= 0) return amount;
    if (tech_q8 <= 0 || tech_q8 > 256) tech_q8 = 256;
    v = (long long)amount * kind_pm / 1000;
    v = v * tech_q8 / 256;
    floor_v = (int)((long long)amount * MECH_R123_SAI_FLOOR_PM / 1000);
    if (v < floor_v) v = floor_v;
    if (v < 1) v = 1;
    return (int)v;
}

/* The chance (%) that he swats this hit away. Ultimates (is_ult) never. */
static inline int mech_r123_sai_swat_pct(const MechR123Saitama *st, int kind, int is_ult) {
    int p;
    if (!st || is_ult) return 0;
    if (kind == MECH_R123_KIND_KI) {
        p = (st->kind_hits[MECH_R123_KIND_KI] - 1) * (st->serious ? MECH_R123_SAI_SWAT_KI_STEP_SER : MECH_R123_SAI_SWAT_KI_STEP);
        if (p < 0) p = 0;
        return p > (st->serious ? MECH_R123_SAI_SWAT_KI_CAP_SER : MECH_R123_SAI_SWAT_KI_CAP)
            ? (st->serious ? MECH_R123_SAI_SWAT_KI_CAP_SER : MECH_R123_SAI_SWAT_KI_CAP) : p;
    }
    if (kind == MECH_R123_KIND_SUPER && st->serious && st->kind_hits[MECH_R123_KIND_SUPER] >= MECH_R123_SAI_SWAT_SUPER_SEEN)
        return MECH_R123_SAI_SWAT_SUPER_PCT;
    return 0;
}

static inline int mech_r123_sai_can_serious(const MechR123Saitama *st, long long own_ll, long long rival_ll, int hp_pct) {
    if (!st) return 0;
    if (st->serious) return 1;
    if (hp_pct >= 0 && hp_pct <= MECH_R123_SAI_SER_HP_PCT) return 1;
    if (rival_ll <= 0LL) return 0;
    return mech_r123_sai_effective(st, own_ll, rival_ll) >= rival_ll;
}

/* The adapted power against the rival, % (for the HUD; 999 at most). */
static inline int mech_r123_vs_rival_pct(long long eff_ll, long long rival_ll) {
    long long r;
    if (eff_ll <= 0LL || rival_ll <= 0LL) return 0;
    if (eff_ll / 10LL >= rival_ll) return 999;
    r = rival_ll > 1000000000000LL ? (eff_ll / (rival_ll / 100LL)) : (eff_ll * 100LL / rival_ll);
    return r > 999 ? 999 : (int)r;
}

/* Round 123b ("every time the rival reaches him, he moves ahead"): the rival escalating - its power up by 20 % or
   more against the last one seen of the same rival (a transformation, a power-up) - answers with a spike of
   adaptation for Saitama, and pushes Shaggy's phase. */
#define MECH_R123_ESCALATE_PCT     120
#define MECH_R123_SAI_ESCALATE_PM  150

static inline int mech_r123_escalated(long long prev_ll, long long now_ll) {
    if (prev_ll <= 0LL || now_ll <= 0LL) return 0;
    return now_ll >= mech_r118_mul_pct_ll(prev_ll, MECH_R123_ESCALATE_PCT);
}

/* Shaggy: each phase's floor against the rival. */
static const int MECH_R123_SHAGGY_RIVAL_PCT[5] = { 0, 50, 80, 110, 200 };

static inline long long mech_r123_shaggy_effective(const MechR118Shaggy *st, long long own_ll, long long rival_ll) {
    long long p = mech_r118_shaggy_power(st, own_ll), rel;
    int k = st ? mech_r118_clamp(st->pct_idx, 0, MECH_R118_SHAGGY_PHASES - 1) : 0;
    if (rival_ll <= 0LL || MECH_R123_SHAGGY_RIVAL_PCT[k] <= 0) return p;
    rel = mech_r118_mul_pct_ll(rival_ll, MECH_R123_SHAGGY_RIVAL_PCT[k]);
    return rel > p ? rel : p;
}

#endif /* MECH_R123_H */
