/*
 * ai_r128.h -- Round 128: MAX POWER keeps the ki of its ultimate, the strength of a fighter for even auto battles
 *              (log2, Q8), and why a punish did not land (30 ticks/s). Design and first code by Neon; in the port the
 *              classifier works on top of round 126's, and a team's strength grows faster than its number.
 *
 * Pure C99, static inline only, integer/Q8 arithmetic, no float/double, no malloc,
 * no <string.h>, no <time.h>, no rand(), single loop variable per function.
 */
#ifndef AI_R128_H
#define AI_R128_H

#include <stdint.h>

#define AI_R128_HZ                 30
#define AI_R128_Q8_ONE             256
#define AI_R128_FAIR_DIFF_Q8       160 /* ~1.54x combined strength ratio */
#define AI_R128_FFA_FAIR_DIFF_Q8   180 /* ~1.63x max spread in 3-4 FFA */
#define AI_R128_MP_LOW_HP_PCT      15  /* Self about to die -> allow B2 */
#define AI_R128_MP_ULT_MARGIN_T    6   /* Min ticks beyond Ult startup */

/* Mechanic strength tiers for matchmaking */
#define AI_R128_MECH_NONE          0
#define AI_R128_MECH_MINOR         1   /* Black, Ganos, Broly */
#define AI_R128_MECH_STRONG        2   /* Gomah 287/289, Regen, Ego, Bergamo, Hildegarn */
#define AI_R128_MECH_BOSS          3   /* Ojo Dominado, Saitama Serio, Shaggy, Angels */

/* ============================================================================
 * 0. Pure integer helpers
 * ============================================================================ */
static inline void ai_r128_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r128_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* Monotonic integer log2(v) in Q8 (256 = 2x). Overflow-safe up to 9e18. */
static inline int ai_r128_ilog2_q8_ll(long long v) {
    uint64_t u;
    int b;
    uint32_t frac;
    if (v <= 1LL) return 0;
    u = (uint64_t)v;
    b = 0;
    while (b < 62 && (u >> (b + 1)) != 0ULL) b++;
    if (b >= 8) frac = (uint32_t)((u >> (b - 8)) & 0xFFu);
    else        frac = (uint32_t)((u << (8 - b)) & 0xFFu);
    return (b << 8) + (int)frac;
}

/* ============================================================================
 * 1. Part C: MAX POWER Blast-2 / Ultimate Guard Policy (30 Hz)
 * ============================================================================ */
typedef enum {
    AI_R128_MP_ALLOW_B2 = 0, /* Blast 2 permitted */
    AI_R128_MP_BLOCK_B2 = 1, /* Hold ki for Ultimate; close distance / wait */
    AI_R128_MP_USE_ULT  = 2  /* Fire Ultimate now */
} AiR128MpPolicy;

typedef struct {
    int enabled;           /* 0 in netplay/replay -> always ALLOW_B2 */
    int in_max_power;      /* 1 if currently in MAX POWER */
    int ult_available;     /* 1 if Ult unlocked, not broken, own_ki >= ult_cost */
    int mp_ticks_left;     /* Remaining MAX POWER ticks (30 Hz) */
    int ult_startup_ticks; /* Startup + travel ticks needed for Ult */
    int dist_q8;           /* Current distance in Q8 */
    int ult_max_range_q8;  /* Effective max range of Ult in Q8 */
    int approach_speed_q8; /* Closing speed in Q8 units/tick */
    int own_hp_pct;        /* 0..100 */
    int rival_hp_pct;      /* 0..100 */
    int b2_est_dmg_pct;    /* Estimated Blast 2 damage in % of rival max HP */
    int b2_in_range;       /* 1 if Blast 2 can connect from here */
    int rival_open;        /* 1 if rival is stunned / charging / whiffing / back */
    int rival_guarding;    /* 1 if rival is guarding */
} AiR128MpIn;

static inline AiR128MpPolicy ai_r128_mp_b2_policy(const AiR128MpIn *in) {
    int min_ult_t;
    int close_t;
    int gap_q8;

    if (!in || !in->enabled || !in->in_max_power || !in->ult_available) {
        return AI_R128_MP_ALLOW_B2;
    }

    min_ult_t = ((in->ult_startup_ticks > 0) ? in->ult_startup_ticks : 10) + AI_R128_MP_ULT_MARGIN_T;

    /* Exception 1: Blast 2 finishes the rival cleanly */
    if (in->b2_in_range && !in->rival_guarding &&
        in->rival_hp_pct > 0 && in->b2_est_dmg_pct >= in->rival_hp_pct) {
        return AI_R128_MP_ALLOW_B2;
    }

    /* Exception 2: self about to die */
    if (in->b2_in_range && in->own_hp_pct > 0 && in->own_hp_pct <= AI_R128_MP_LOW_HP_PCT) {
        return AI_R128_MP_ALLOW_B2;
    }

    /* Exception 3: not enough MAX POWER time left for Ultimate to come out */
    if (in->mp_ticks_left < min_ult_t) {
        return in->b2_in_range ? AI_R128_MP_ALLOW_B2 : AI_R128_MP_BLOCK_B2;
    }

    /* If Ultimate is in range right now */
    if (in->dist_q8 <= in->ult_max_range_q8) {
        if (in->rival_open) return AI_R128_MP_USE_ULT;
        /* Last-chance Ult only if rival is not guarding (avoid 43% blind spam) */
        if (!in->rival_guarding && in->mp_ticks_left <= min_ult_t + 15) {
            return AI_R128_MP_USE_ULT;
        }
        return AI_R128_MP_BLOCK_B2;
    }

    /* Exception 4: Ult out of range AND not enough time to close distance */
    gap_q8 = in->dist_q8 - in->ult_max_range_q8;
    if (in->approach_speed_q8 <= 0) {
        return in->b2_in_range ? AI_R128_MP_ALLOW_B2 : AI_R128_MP_BLOCK_B2;
    }
    close_t = (gap_q8 + in->approach_speed_q8 - 1) / in->approach_speed_q8;
    if (close_t + min_ult_t > in->mp_ticks_left) {
        return in->b2_in_range ? AI_R128_MP_ALLOW_B2 : AI_R128_MP_BLOCK_B2;
    }

    return AI_R128_MP_BLOCK_B2;
}

/* ============================================================================
 * 2. Part D: Fighter & Team Strength Rating (log2 Q8, overflow-safe to 9e18)
 * ============================================================================ */
static inline int ai_r128_fighter_strength(int max_hp,
                                           long long base_power_ll,
                                           long long best_form_power_ll,
                                           int mech_tier) {
    static const int k_mech_bonus[4] = { 0, 45, 90, 140 };
    long long bp;
    long long fp;
    int hp_log;
    int pow_log;
    int tier;

    if (max_hp < 1) max_hp = 1;
    bp = (base_power_ll < 1LL) ? 1LL : base_power_ll;
    fp = (best_form_power_ll > bp) ? best_form_power_ll : bp;

    hp_log  = ai_r128_ilog2_q8_ll((long long)max_hp);
    pow_log = (ai_r128_ilog2_q8_ll(bp) * 3 + ai_r128_ilog2_q8_ll(fp) * 5) / 8;
    tier    = ai_r128_clamp(mech_tier, 0, 3);

    /* 1.0x HP + 0.625x weighted power + mechanic tier bonus */
    return hp_log + (pow_log * 160) / AI_R128_Q8_ONE + k_mech_bonus[tier];
}

/* What a team of n equals is worth over one of them: health adds up and so does damage, but it falls one by one:
   n (n + 1) / 2 times one fighter (3, 6, 10), in log2 Q8. (1 vs 2 in 69 drawn fights: the lone one won 13 %.) */
static inline int ai_r128_size_q8(int n) {
    static const int k[5] = { 0, 0, 406, 662, 850 };
    return k[ai_r128_clamp(n, 0, 4)];
}

/* A fighter and what it can become: the best form weighs 5/8 (its health changes too). */
static inline int ai_r128_blend_strength(int now_q8, int best_form_q8) {
    return best_form_q8 <= now_q8 ? now_q8 : (now_q8 * 3 + best_form_q8 * 5) / 8;
}

static inline int ai_r128_match_is_fair(int strength_a, int strength_b) {
    int diff;
    diff = strength_a - strength_b;
    if (diff < 0) diff = -diff;
    return (diff <= AI_R128_FAIR_DIFF_Q8) ? 1 : 0;
}

static inline int ai_r128_ffa_is_fair(const int *strengths, int count) {
    int i;
    int lo;
    int hi;
    if (!strengths || count < 2) return 1;
    lo = strengths[0];
    hi = strengths[0];
    for (i = 1; i < count; i++) {
        if (strengths[i] < lo) lo = strengths[i];
        if (strengths[i] > hi) hi = strengths[i];
    }
    return ((hi - lo) <= AI_R128_FFA_FAIR_DIFF_Q8) ? 1 : 0;
}

/* ============================================================================
 * 3. Part E: a punish that hit nobody in its time
 * ============================================================================ */
typedef enum {
    AI_R128_MISS_NO_START = 0, /* the attack never began: nothing to learn */
    AI_R128_MISS_WHIFF    = 1, /* it began and touched nobody */
    AI_R128_MISS_LATE     = 2  /* the rival was already acting again when it was due */
} AiR128Miss;

/* rival_acting_at: the tick the rival acted again (0: never seen). */
static inline AiR128Miss ai_r128_miss_kind(int started, int rival_acting_at, int est_impact) {
    if (!started) return AI_R128_MISS_NO_START;
    return rival_acting_at > 0 && rival_acting_at <= est_impact ? AI_R128_MISS_LATE : AI_R128_MISS_WHIFF;
}

#endif /* AI_R128_H */
