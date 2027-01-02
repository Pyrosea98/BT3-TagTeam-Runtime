/*
 * ai_r133_trial.h -- Round 133: 5-block Bonferroni-corrected paired SPRT trial,
 *                    variety-preserving acceptance, off-with-reason tracking,
 *                    and joint verification of accepted blocks.
 *
 * Pure C99, static inline only, integer/Q8, no malloc, no <string.h>,
 * no <time.h>, no float/double, no rand(), single loop var per function.
 */
#ifndef AI_R133_TRIAL_H
#define AI_R133_TRIAL_H

#include <stdint.h>

#define AI_R133_TR_BLOCKS  5

typedef enum {
    AI_R133_TR_CONTINUE = 0,
    AI_R133_TR_ACCEPT   = 1,
    AI_R133_TR_REJECT   = 2,
    AI_R133_TR_DOUBTFUL = 3
} AiR133TrVerdict;

typedef enum {
    AI_R133_TR_RSN_NONE = 0,
    AI_R133_TR_RSN_SPRT_WIN,
    AI_R133_TR_RSN_VARIETY_WIN,
    AI_R133_TR_RSN_SPRT_LOSS,
    AI_R133_TR_RSN_NO_GAIN_CAP,
    AI_R133_TR_RSN_JOINT_CONFLICT
} AiR133TrReason;

typedef struct {
    int delta_target;     /* 30 pm default */
    int sigma_floor;      /* 40 pm floor */
    int min_pairs;        /* 80 pairs burn-in */
    int max_pairs;        /* 500 pairs cap per block */
    int bound_hi_q8;      /* 1152 ~= ln(90): Bonferroni alpha=0.05/5=0.01, beta=0.10 */
    int bound_lo_q8;      /* -587 ~= ln(0.10/0.99) */
    int var_min_gain_pm;  /* +60 pm minimum behavioral variety gain */
    int var_max_loss_pm;  /* -10 pm max mean drop (and mean - SE >= -30) */
} AiR133TrCfg;

static inline AiR133TrCfg ai_r133_tr_cfg_default(void) {
    AiR133TrCfg c;
    c.delta_target    = 30;
    c.sigma_floor     = 40;
    c.min_pairs       = 80;
    c.max_pairs       = 500;
    c.bound_hi_q8     = 1152;
    c.bound_lo_q8     = -587;
    c.var_min_gain_pm = 60;
    c.var_max_loss_pm = 10;
    return c;
}

typedef struct {
    int            n;
    long long      sum_d;
    long long      sum_d2;
    long long      sum_var_gain; /* Variety gain in permille (0..1000) per pair */
    AiR133TrVerdict verdict;
    AiR133TrReason  reason;
    uint8_t        kept_off;
} AiR133TrSlot;

typedef struct {
    AiR133TrSlot blocks[AI_R133_TR_BLOCKS];
    AiR133TrSlot joint;
    uint8_t      accepted_mask;
    uint8_t      joint_started;
} AiR133Trial;

static inline void ai_r133_tr_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r133_tr_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline int ai_r133_tr_isqrt_ll(long long n) {
    long long x;
    long long y;
    if (n <= 0LL) return 0;
    x = n;
    y = (x + 1LL) >> 1;
    while (y < x) { x = y; y = (x + n / x) >> 1; }
    return (x > 2147483647LL) ? 2147483647 : (int)x;
}

static inline void ai_r133_tr_reset(AiR133Trial *tr) {
    ai_r133_tr_zero(tr, (int)sizeof(*tr));
}

/* Fixed-horizon sample size estimate for alpha=0.05/num_blocks (Bonferroni), power 80% */
static inline int ai_r133_tr_fixed_n_estimate(int delta_pm, int sigma_pm, int num_blocks) {
    /* (z_alpha + z_0.20)^2 * 100: 1 blk->618, 5 blks->1004, 10 blks->1156 */
    long long k100;
    long long s2;
    long long d2;
    if (delta_pm <= 0 || sigma_pm <= 0) return 0;
    k100 = (num_blocks <= 1) ? 618LL : ((num_blocks <= 5) ? 1004LL : 1156LL);
    s2 = (long long)sigma_pm * (long long)sigma_pm;
    d2 = (long long)delta_pm * (long long)delta_pm;
    return (int)((k100 * s2 + d2 * 50LL) / (d2 * 100LL));
}

static inline long long ai_r133_tr_slot_var(const AiR133TrSlot *s, int sigma_floor) {
    long long fl;
    long long n;
    long long num;
    long long v;
    fl = (long long)((sigma_floor > 1) ? sigma_floor : 1);
    fl = fl * fl;
    if (!s || s->n < 2) return fl;
    n = (long long)s->n;
    num = n * s->sum_d2 - s->sum_d * s->sum_d;
    if (num < 0LL) num = 0LL;
    v = num / (n * (n - 1LL));
    return (v > fl) ? v : fl;
}

static inline AiR133TrVerdict ai_r133_tr_eval_slot(AiR133TrSlot *s, const AiR133TrCfg *cfg) {
    AiR133TrCfg c;
    long long var_eff;
    long long term;
    long long llr;
    int mean;
    int se;
    int var_mean;

    if (!s) return AI_R133_TR_REJECT;
    c = cfg ? *cfg : ai_r133_tr_cfg_default();
    if (s->n < c.min_pairs) {
        s->verdict = AI_R133_TR_CONTINUE;
        return s->verdict;
    }

    var_eff  = ai_r133_tr_slot_var(s, c.sigma_floor);
    term     = 2LL * s->sum_d - (long long)s->n * (long long)c.delta_target;
    llr      = (256LL * (long long)c.delta_target * term) / (2LL * var_eff);
    mean     = (int)(s->sum_d / (long long)s->n);
    se       = ai_r133_tr_isqrt_ll(var_eff / (long long)s->n);
    var_mean = (int)(s->sum_var_gain / (long long)s->n);

    if (llr >= (long long)c.bound_hi_q8) {
        s->verdict  = AI_R133_TR_ACCEPT;
        s->reason   = AI_R133_TR_RSN_SPRT_WIN;
        s->kept_off = 0u;
        return s->verdict;
    }

    /* Variety acceptance when non-losing & clearly less repetitive */
    if ((llr <= (long long)c.bound_lo_q8 || s->n >= c.max_pairs) &&
        var_mean >= c.var_min_gain_pm &&
        mean >= -c.var_max_loss_pm &&
        (mean - se) >= -(c.var_max_loss_pm + 20)) {
        s->verdict  = AI_R133_TR_ACCEPT;
        s->reason   = AI_R133_TR_RSN_VARIETY_WIN;
        s->kept_off = 0u;
        return s->verdict;
    }

    if (llr <= (long long)c.bound_lo_q8) {
        s->verdict  = AI_R133_TR_REJECT;
        s->reason   = AI_R133_TR_RSN_SPRT_LOSS;
        s->kept_off = 1u;
        return s->verdict;
    }
    if (s->n >= c.max_pairs) {
        s->verdict  = AI_R133_TR_DOUBTFUL;
        s->reason   = AI_R133_TR_RSN_NO_GAIN_CAP;
        s->kept_off = 1u;
        return s->verdict;
    }
    s->verdict = AI_R133_TR_CONTINUE;
    return s->verdict;
}

static inline AiR133TrVerdict ai_r133_tr_add_block_pair(AiR133Trial *tr,
                                                        const AiR133TrCfg *cfg,
                                                        int block_idx,
                                                        int diff_pm,
                                                        int variety_gain_pm) {
    AiR133TrSlot *s;
    long long d;
    AiR133TrVerdict v;
    if (!tr || block_idx < 0 || block_idx >= AI_R133_TR_BLOCKS) return AI_R133_TR_REJECT;
    s = &tr->blocks[block_idx];
    d = (long long)ai_r133_tr_clamp(diff_pm, -1000, 1000);
    if (s->n < 100000) {
        s->n++;
        s->sum_d        += d;
        s->sum_d2       += d * d;
        s->sum_var_gain += (long long)ai_r133_tr_clamp(variety_gain_pm, -1000, 1000);
    }
    v = ai_r133_tr_eval_slot(s, cfg);
    if (v == AI_R133_TR_ACCEPT) tr->accepted_mask |= (uint8_t)(1u << block_idx);
    else                        tr->accepted_mask &= (uint8_t)~(1u << block_idx);
    return v;
}

/* Joint verification of all accepted blocks together (single test: bound_hi_q8=768) */
static inline AiR133TrVerdict ai_r133_tr_add_joint_pair(AiR133Trial *tr,
                                                        const AiR133TrCfg *cfg,
                                                        int diff_pm,
                                                        int variety_gain_pm) {
    AiR133TrCfg jc;
    long long d;
    AiR133TrVerdict v;
    if (!tr || tr->accepted_mask == 0u) return AI_R133_TR_REJECT;
    jc = cfg ? *cfg : ai_r133_tr_cfg_default();
    jc.bound_hi_q8 = 768; /* Single joint test (no 5x Bonferroni needed) */
    jc.bound_lo_q8 = -587;
    tr->joint_started = 1u;

    d = (long long)ai_r133_tr_clamp(diff_pm, -1000, 1000);
    if (tr->joint.n < 100000) {
        tr->joint.n++;
        tr->joint.sum_d        += d;
        tr->joint.sum_d2       += d * d;
        tr->joint.sum_var_gain += (long long)ai_r133_tr_clamp(variety_gain_pm, -1000, 1000);
    }
    v = ai_r133_tr_eval_slot(&tr->joint, &jc);
    if (v == AI_R133_TR_REJECT) {
        tr->joint.reason = AI_R133_TR_RSN_JOINT_CONFLICT;
    }
    return v;
}

#endif /* AI_R133_TRIAL_H */
