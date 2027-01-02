/*
 * mech_r118.h - Round 118: Saitama (adaptation without absorbing + Serious Mode + the adaptation
 * bar) and Shaggy (power percentage by phases, angel dodge, Kaioken by need up to x100).
 * Base code: Neon. Numbers: Gemini's round-118 design ([DECISION] list).
 * Pure C99: static inline, integers / Q8 (256 = 1.0), no <string.h>, no float/double, no malloc,
 * no rand(), one loop variable per function. Powers are long long and saturate (10^15 x 1024 is safe).
 */
#ifndef MECH_R118_H
#define MECH_R118_H

#include <stdint.h>
#include <stddef.h>

#define MECH_R118_Q8_ONE   256
#define MECH_R118_POW_MAX  9000000000000000000LL

/* ---------------------------------------------------------------------------------------------
 * Saitama tunables ([0] = normal, [1] = Serious)
 * --------------------------------------------------------------------------------------------- */
#define MECH_R118_SAITAMA_TECH_SLOTS   8
static const int MECH_R118_SAITAMA_CAP_Q8[2]     = { 256, 320 };  /* x1.00 / x1.25 the rival */
#define MECH_R118_SAITAMA_OWN_CAP_X     3                        /* never above x3 its own base */
static const int MECH_R118_SAITAMA_STEP_LIGHT[2] = {   3,   6 };  /* % of the gap per light hit */
static const int MECH_R118_SAITAMA_STEP_HEAVY[2] = {   6,  12 };  /* % of the gap per heavy hit */
static const int MECH_R118_SAITAMA_RES_STEP_PM[2] = { 75, 150 };  /* -7.5 % / -15 % per repeat of a technique */
static const int MECH_R118_SAITAMA_RES_CAP_PM[2]  = { 300, 600 }; /* cap 30 % / 60 % */
/* Gemini B3 weights 45 / 25 / 15 / 15 %: received = 1.0, given = 25/45, time = 15/45 every 10 s,
   low life (< 50 %) = +15/45 on top. */
#define MECH_R118_SAITAMA_W_RECEIVED    256
#define MECH_R118_SAITAMA_W_GIVEN       142
#define MECH_R118_SAITAMA_W_TIME         85
#define MECH_R118_SAITAMA_W_LOWHP        85
#define MECH_R118_SAITAMA_LOWHP_PCT      50
#define MECH_R118_SAITAMA_TIME_TICKS    300  /* 10 s */
#define MECH_R118_SAITAMA_SER_HP_PCT     60  /* Gemini B1: Serious when life <= 60 % ... */
#define MECH_R118_SAITAMA_SER_RATIO     100  /* ... or adapted power >= 100 % of the rival */
#define MECH_R118_SAITAMA_ATK_LOWHP_PCT  30  /* Serious: +15 % attack at life <= 30 % */
#define MECH_R118_SAITAMA_ATK_LOWHP_Q8  294

/* ---------------------------------------------------------------------------------------------
 * Shaggy tunables (Gemini C1-C4)
 * --------------------------------------------------------------------------------------------- */
#define MECH_R118_SHAGGY_PHASES 5
static const int MECH_R118_SHAGGY_PCT[5]       = {   1,   3,  10,  50, 100 };
static const int MECH_R118_SHAGGY_POW_Q8[5]    = { 256, 294, 346, 435, 563 }; /* x1.00 .. x2.20 */
static const int MECH_R118_SHAGGY_DODGE_PCT[5] = {   5,  10,  16,  24,  32 };
/* to leave phase k: life <= HP[k], or fight time >= SEC[k], or the rival's move (1 = Blast 2 or
   Ultimate, 2 = Ultimate only); the last step needs time AND an Ultimate received (or life <= 25 %). */
static const int MECH_R118_SHAGGY_UP_HP[4]  = { 85, 70, 45, 25 };
static const int MECH_R118_SHAGGY_UP_SEC[4] = { 12, 28, 50, 75 };
static const int MECH_R118_SHAGGY_UP_MOVE[4] = { 1, 1, 2, 0 };

/* Kaioken by need (Gemini C4): only when the rival is >= 1.25x the current power; it covers the gap
   up to rival x 1.05 and is applied once, never on top of the phase twice. */
#define MECH_R118_KK_STEPS        6
#define MECH_R118_KK_TRIGGER_PCT  125
#define MECH_R118_KK_TARGET_PCT   105
#define MECH_R118_KK_X100_MAX_S    14   /* x100 at most ~12-15 s in a row */
static const int MECH_R118_KK_MULT[6]        = { 1,  2,  10,  20,   50,  100 };
static const int MECH_R118_KK_KI_PER_S[6]    = { 0, 60, 450, 700, 1200, 1800 };
static const int MECH_R118_KK_HP_PM_PER_S[6] = { 0,  2,   5,   9,   14,   22 }; /* life per mille per second */

/* ---------------------------------------------------------------------------------------------
 * 0. Helpers and saturating long long arithmetic
 * --------------------------------------------------------------------------------------------- */
static inline void mech_r118_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int mech_r118_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline long long mech_r118_add_sat_ll(long long a, long long b) {
    if (a < 0LL) a = 0LL;
    if (b < 0LL) b = 0LL;
    if (a >= MECH_R118_POW_MAX || b >= MECH_R118_POW_MAX - a) return MECH_R118_POW_MAX;
    return a + b;
}

static inline long long mech_r118_mul_int_sat_ll(long long val, int mult) {
    if (val <= 0LL || mult <= 0) return 0LL;
    if (val > MECH_R118_POW_MAX / (long long)mult) return MECH_R118_POW_MAX;
    return val * (long long)mult;
}

static inline long long mech_r118_mul_q8_ll(long long val, int q8) {
    long long hi;
    long long lo_part;
    if (val <= 0LL || q8 <= 0) return 0LL;
    hi = val >> 8;
    lo_part = ((val & 255LL) * (long long)q8) >> 8;
    if (hi > (MECH_R118_POW_MAX - lo_part) / (long long)q8) return MECH_R118_POW_MAX;
    return hi * (long long)q8 + lo_part;
}

static inline long long mech_r118_mul_pct_ll(long long val, int pct) {
    long long q;
    long long r_part;
    if (val <= 0LL || pct <= 0) return 0LL;
    q = val / 100LL;
    r_part = ((val % 100LL) * (long long)pct) / 100LL;
    if (q > (MECH_R118_POW_MAX - r_part) / (long long)pct) return MECH_R118_POW_MAX;
    return q * (long long)pct + r_part;
}

/* ---------------------------------------------------------------------------------------------
 * 1. Saitama
 * --------------------------------------------------------------------------------------------- */
typedef struct {
    long long bonus_ll;
    int       serious;
    int       same_tech_hits[MECH_R118_SAITAMA_TECH_SLOTS];
    int       tech_ids[MECH_R118_SAITAMA_TECH_SLOTS];
    uint8_t   tech_used[MECH_R118_SAITAMA_TECH_SLOTS];
    int       tech_next_slot;
    int       hits_taken;
    int       hits_given;
    int       time_ticks;
} MechR118Saitama;

static inline void mech_r118_saitama_reset(MechR118Saitama *st) {
    mech_r118_zero(st, (int)sizeof(*st));
}

static inline long long mech_r118_saitama_effective(const MechR118Saitama *st, long long own_power_ll) {
    if (own_power_ll < 0LL) own_power_ll = 0LL;
    if (!st || st->bonus_ll <= 0LL) return own_power_ll;
    return mech_r118_add_sat_ll(own_power_ll, st->bonus_ll);
}

/* Where the adaptation is heading: rival x cap (Serious: also never above x3 its own base). */
static inline long long mech_r118_saitama_target(const MechR118Saitama *st, long long own_power_ll,
                                                 long long rival_power_ll) {
    int mode;
    long long target;
    long long own_cap;
    mode = (st && st->serious) ? 1 : 0;
    target = mech_r118_mul_q8_ll(rival_power_ll, MECH_R118_SAITAMA_CAP_Q8[mode]);
    /* x3 its own base in both modes (Gemini put it on Serious; on normal too, or normal could end up
       above Serious against a much stronger rival). Serious' own base is its form's (x2 the costume). */
    own_cap = mech_r118_mul_int_sat_ll(own_power_ll, MECH_R118_SAITAMA_OWN_CAP_X);
    if (own_cap > 0LL && target > own_cap) target = own_cap;
    return target;
}

/* One growth step of pct % of the gap, weighted (Q8); returns what was added. */
static inline long long mech_r118_saitama_grow(MechR118Saitama *st, long long own_power_ll,
                                               long long rival_power_ll, int pct, int weight_q8, int hp_pct) {
    long long target;
    long long curr;
    long long gap;
    long long step;
    int w;
    if (!st) return 0LL;
    if (own_power_ll < 0LL) own_power_ll = 0LL;
    if (rival_power_ll < 0LL) rival_power_ll = 0LL;
    if (st->bonus_ll < 0LL) st->bonus_ll = 0LL;
    target = mech_r118_saitama_target(st, own_power_ll, rival_power_ll);
    curr = mech_r118_add_sat_ll(own_power_ll, st->bonus_ll);
    if (curr >= target) return 0LL;
    gap = target - curr;
    w = weight_q8 + ((hp_pct >= 0 && hp_pct < MECH_R118_SAITAMA_LOWHP_PCT) ? MECH_R118_SAITAMA_W_LOWHP : 0);
    step = mech_r118_mul_q8_ll(mech_r118_mul_pct_ll(gap, pct), w);
    if (step < 1LL) step = 1LL;
    if (step > gap) step = gap;
    st->bonus_ll = mech_r118_add_sat_ll(st->bonus_ll, step);
    return step;
}

/* A hit given or received. Diminishing returns come from growing by a share of what is left. */
static inline long long mech_r118_saitama_on_hit(MechR118Saitama *st, long long own_power_ll,
                                                 long long rival_power_ll, int heavy, int hp_pct, int received) {
    int mode;
    if (!st) return 0LL;
    if (received) st->hits_taken++; else st->hits_given++;
    mode = st->serious ? 1 : 0;
    return mech_r118_saitama_grow(st, own_power_ll, rival_power_ll,
                                  heavy ? MECH_R118_SAITAMA_STEP_HEAVY[mode] : MECH_R118_SAITAMA_STEP_LIGHT[mode],
                                  received ? MECH_R118_SAITAMA_W_RECEIVED : MECH_R118_SAITAMA_W_GIVEN, hp_pct);
}

/* Every tick: a light step weighted 15/45 every 10 s of fighting. */
static inline long long mech_r118_saitama_tick(MechR118Saitama *st, long long own_power_ll,
                                               long long rival_power_ll, int hp_pct) {
    int mode;
    if (!st) return 0LL;
    if (++st->time_ticks < MECH_R118_SAITAMA_TIME_TICKS) return 0LL;
    st->time_ticks = 0;
    mode = st->serious ? 1 : 0;
    return mech_r118_saitama_grow(st, own_power_ll, rival_power_ll, MECH_R118_SAITAMA_STEP_LIGHT[mode],
                                  MECH_R118_SAITAMA_W_TIME, hp_pct);
}

/* The adaptation bar (Mahoraga style), 0..1000: how far the adapted power has gone from its base
   to where it can go (rival x 1.25, or x3 own base). Normal mode tops out below the end. */
static inline int mech_r118_saitama_bar_pm(const MechR118Saitama *st, long long own_power_ll,
                                           long long rival_power_ll) {
    MechR118Saitama ser;
    long long full;
    long long span;
    long long done;
    if (!st || own_power_ll <= 0LL || st->bonus_ll <= 0LL) return 0;
    ser.serious = 1;
    full = mech_r118_saitama_target(&ser, own_power_ll, rival_power_ll);
    if (full <= own_power_ll) return 1000;
    span = full - own_power_ll;
    done = st->bonus_ll;
    if (done >= span) return 1000;
    if (span > 1000000000000LL) { span /= 1000000LL; done /= 1000000LL; if (span < 1LL) span = 1LL; }
    return mech_r118_clamp((int)(done * 1000LL / span), 0, 1000);
}

/* Adaptive guard: the n-th time the same technique hits, -7.5 % (normal) / -15 % (Serious) per
   repeat, capped at 30 % / 60 %. Damage multiplier in Q8 (256 = full). Remembers 8 techniques. */
static inline int mech_r118_saitama_tech_resist_q8(MechR118Saitama *st, int tech_id) {
    int i;
    int slot;
    int mode;
    int red_pm;
    if (!st) return MECH_R118_Q8_ONE;
    slot = -1;
    for (i = 0; i < MECH_R118_SAITAMA_TECH_SLOTS; i++) {
        if (st->tech_used[i] && st->tech_ids[i] == tech_id) { slot = i; break; }
    }
    if (slot < 0) {
        slot = st->tech_next_slot % MECH_R118_SAITAMA_TECH_SLOTS;
        st->tech_next_slot = (slot + 1) % MECH_R118_SAITAMA_TECH_SLOTS;
        st->tech_used[slot] = 1u;
        st->tech_ids[slot] = tech_id;
        st->same_tech_hits[slot] = 1;
    } else if (st->same_tech_hits[slot] < 1000) {
        st->same_tech_hits[slot]++;
    }
    mode = st->serious ? 1 : 0;
    red_pm = (st->same_tech_hits[slot] - 1) * MECH_R118_SAITAMA_RES_STEP_PM[mode];
    if (red_pm > MECH_R118_SAITAMA_RES_CAP_PM[mode]) red_pm = MECH_R118_SAITAMA_RES_CAP_PM[mode];
    return ((1000 - red_pm) * MECH_R118_Q8_ONE + 500) / 1000;
}

/* Gemini B1: Serious (R3) when life <= 60 % or the adapted power reaches the rival. */
static inline int mech_r118_saitama_can_serious(const MechR118Saitama *st, long long own_power_ll,
                                                long long rival_power_ll, int hp_pct) {
    if (!st) return 0;
    if (st->serious) return 1;
    if (hp_pct >= 0 && hp_pct <= MECH_R118_SAITAMA_SER_HP_PCT) return 1;
    if (rival_power_ll <= 0LL) return 0;
    return mech_r118_saitama_effective(st, own_power_ll) >=
           mech_r118_mul_pct_ll(rival_power_ll, MECH_R118_SAITAMA_SER_RATIO);
}

/* Serious keeps the bonus and the technique memory and never goes back for the rest of the fight. */
static inline void mech_r118_saitama_enter_serious(MechR118Saitama *st) {
    if (st) st->serious = 1;
}

/* Serious: +15 % attack at life <= 30 % (Q8). */
static inline int mech_r118_saitama_attack_q8(const MechR118Saitama *st, int hp_pct) {
    return (st && st->serious && hp_pct >= 0 && hp_pct <= MECH_R118_SAITAMA_ATK_LOWHP_PCT)
           ? MECH_R118_SAITAMA_ATK_LOWHP_Q8 : MECH_R118_Q8_ONE;
}

/* ---------------------------------------------------------------------------------------------
 * 2. Shaggy
 * --------------------------------------------------------------------------------------------- */
typedef struct {
    int pct_idx;      /* 0..4 -> 1, 3, 10, 50, 100 % */
    int ticks;        /* fight time in ticks */
    int b2_seen;      /* rival Blast 2 since the last phase change */
    int ub_seen;      /* rival Ultimates since the last phase change */
    int ub_received;  /* Ultimates that hit Shaggy in the whole fight */
} MechR118Shaggy;

static inline void mech_r118_shaggy_reset(MechR118Shaggy *st) {
    mech_r118_zero(st, (int)sizeof(*st));
}

/* Every tick. Returns 1 when the phase goes up (only up, one phase per tick). */
static inline int mech_r118_shaggy_tick(MechR118Shaggy *st, int hp_pct, int rival_b2, int rival_ub,
                                        int ub_hit_me) {
    int k;
    int up;
    if (!st) return 0;
    st->pct_idx = mech_r118_clamp(st->pct_idx, 0, MECH_R118_SHAGGY_PHASES - 1);
    if (st->ticks < 1000000) st->ticks++;
    if (rival_b2) st->b2_seen++;
    if (rival_ub) st->ub_seen++;
    if (ub_hit_me) st->ub_received++;
    if (st->pct_idx >= MECH_R118_SHAGGY_PHASES - 1) return 0;
    k = st->pct_idx;
    up = (hp_pct >= 0 && hp_pct <= MECH_R118_SHAGGY_UP_HP[k]);
    if (k < 3) {
        if (st->ticks >= MECH_R118_SHAGGY_UP_SEC[k] * 30) up = 1;
        if (MECH_R118_SHAGGY_UP_MOVE[k] == 1 && (st->b2_seen || st->ub_seen)) up = 1;
        if (MECH_R118_SHAGGY_UP_MOVE[k] == 2 && st->ub_seen) up = 1;
    } else if (st->ticks >= MECH_R118_SHAGGY_UP_SEC[k] * 30 && st->ub_received >= 1) {
        up = 1;
    }
    if (!up) return 0;
    st->pct_idx++;
    st->b2_seen = 0;
    st->ub_seen = 0;
    return 1;
}

static inline int mech_r118_shaggy_pct(const MechR118Shaggy *st) {
    return MECH_R118_SHAGGY_PCT[st ? mech_r118_clamp(st->pct_idx, 0, MECH_R118_SHAGGY_PHASES - 1) : 0];
}

static inline long long mech_r118_shaggy_power(const MechR118Shaggy *st, long long costume_power_ll) {
    return mech_r118_mul_q8_ll(costume_power_ll,
                               MECH_R118_SHAGGY_POW_Q8[st ? mech_r118_clamp(st->pct_idx, 0, MECH_R118_SHAGGY_PHASES - 1) : 0]);
}

static inline int mech_r118_shaggy_dodge_pct(const MechR118Shaggy *st) {
    return MECH_R118_SHAGGY_DODGE_PCT[st ? mech_r118_clamp(st->pct_idx, 0, MECH_R118_SHAGGY_PHASES - 1) : 0];
}

/* The phase bar 0..1000 (1 % .. 100 %), for the HUD. */
static inline int mech_r118_shaggy_bar_pm(const MechR118Shaggy *st) {
    return mech_r118_shaggy_pct(st) * 10;
}

/* Kaioken by need: 1 unless the rival is >= 1.25x our current power; then the smallest step in
   {2,10,20,50,100} (up to max_mult) with own x step >= rival x 1.05, or the biggest allowed. */
static inline int mech_r118_kaioken_need(long long own_eff_ll, long long rival_ll, int max_mult) {
    int i;
    int m;
    int best;
    long long target;
    if (own_eff_ll <= 0LL || rival_ll <= 0LL || max_mult <= 1) return 1;
    if (rival_ll < mech_r118_mul_pct_ll(own_eff_ll, MECH_R118_KK_TRIGGER_PCT)) return 1;
    target = mech_r118_mul_pct_ll(rival_ll, MECH_R118_KK_TARGET_PCT);
    best = 1;
    for (i = 1; i < MECH_R118_KK_STEPS; i++) {
        m = MECH_R118_KK_MULT[i];
        if (m > max_mult) break;
        best = m;
        if (mech_r118_mul_int_sat_ll(own_eff_ll, m) >= target) return m;
    }
    return best;
}

/* Cost of the step at or below mult; returns that step. */
static inline int mech_r118_kaioken_cost(int mult, int *ki_per_s, int *hp_permille_per_s) {
    int i;
    int idx;
    idx = 0;
    for (i = 0; i < MECH_R118_KK_STEPS; i++) if (mult >= MECH_R118_KK_MULT[i]) idx = i;
    if (ki_per_s) *ki_per_s = MECH_R118_KK_KI_PER_S[idx];
    if (hp_permille_per_s) *hp_permille_per_s = MECH_R118_KK_HP_PM_PER_S[idx];
    return MECH_R118_KK_MULT[idx];
}

/* Total power: the Kaioken once, on top of the phase power, never above x100 the costume. */
static inline long long mech_r118_shaggy_total_power(const MechR118Shaggy *st, long long costume_power_ll,
                                                     int kk_mult) {
    long long p;
    long long top;
    p = mech_r118_mul_int_sat_ll(mech_r118_shaggy_power(st, costume_power_ll), kk_mult < 1 ? 1 : kk_mult);
    top = mech_r118_mul_int_sat_ll(costume_power_ll, 100);
    return (p > top) ? top : p;
}

#endif /* MECH_R118_H */
