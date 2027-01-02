/*
 * ai_r133_knockdown.h -- Round 133: knockdown okizeme planner (R2-R5 + 5 extras).
 *                        Enforces duration <= ground_ticks unless safe, applies
 *                        recent-use penalty (-6/use, max -12) and 2nd-best variety.
 *
 * Pure C99, static inline only, integer/Q8, 30 ticks/s, no malloc, no <string.h>,
 * no <time.h>, no float/double, no rand(), single loop var per function.
 */
#ifndef AI_R133_KNOCKDOWN_H
#define AI_R133_KNOCKDOWN_H

#include <stdint.h>

#define AI_R133_KD_OPTS     9
#define AI_R133_KD_HIST_LEN 6

typedef enum {
    AI_R133_KD_CHASE_BACK  = 0, /* R4: chase behind rival (650..1600, ki>=20) */
    AI_R133_KD_SMASH_DOWN  = 1, /* R5: slam strike (<=600, ki>=20) */
    AI_R133_KD_SPECIAL     = 2, /* R2: Blast 2 that connects (ki>=65, no wall) */
    AI_R133_KD_MAX_POWER   = 3, /* R3: enter MAX POWER (stock>=1, ki>=35) */
    AI_R133_KD_CHARGE_KI   = 4, /* Charge ki */
    AI_R133_KD_BUFF_TECH   = 5, /* Blast 1 buff */
    AI_R133_KD_TAKE_BACK   = 6, /* Reposition behind rival */
    AI_R133_KD_WAIT_WAKEUP = 7, /* Safe oki wait */
    AI_R133_KD_TAG_OUT     = 8  /* Safe tag recovery */
} AiR133KdOpt;

typedef struct {
    int enabled;
    int dist_mul_q8;              /* 256 = SZ/30 */
    int dur_ticks[AI_R133_KD_OPTS];
    int safe_after[AI_R133_KD_OPTS]; /* 1 = safe even if finishes after wakeup */
    int repeat_pen;               /* Default 6 per recent use */
    int repeat_cap;               /* Default 12 max penalty */
    int second_pick_pct;          /* Default 22% chance to pick 2nd-best if close */
    int second_margin;            /* Max score gap (default 14) for 2nd-best pick */
} AiR133KdCfg;

static inline AiR133KdCfg ai_r133_kd_cfg_default(void) {
    AiR133KdCfg c;
    c.enabled         = 1;
    c.dist_mul_q8     = 256;
    c.dur_ticks[0]    = 18; c.safe_after[0] = 0; /* CHASE_BACK */
    c.dur_ticks[1]    = 14; c.safe_after[1] = 0; /* SMASH_DOWN */
    c.dur_ticks[2]    = 22; c.safe_after[2] = 0; /* SPECIAL */
    c.dur_ticks[3]    = 28; c.safe_after[3] = 0; /* MAX_POWER */
    c.dur_ticks[4]    = 18; c.safe_after[4] = 1; /* CHARGE_KI (cancellable) */
    c.dur_ticks[5]    = 24; c.safe_after[5] = 0; /* BUFF_TECH */
    c.dur_ticks[6]    = 14; c.safe_after[6] = 1; /* TAKE_BACK */
    c.dur_ticks[7]    =  6; c.safe_after[7] = 1; /* WAIT_WAKEUP */
    c.dur_ticks[8]    = 16; c.safe_after[8] = 1; /* TAG_OUT */
    c.repeat_pen      = 6;
    c.repeat_cap      = 12;
    c.second_pick_pct = 22;
    c.second_margin   = 14;
    return c;
}

typedef struct {
    int8_t  hist[AI_R133_KD_HIST_LEN];
    int     hist_len;
    int     hist_pos;
} AiR133KdState;

typedef struct {
    int ground_ticks_left;
    int dist_bt3;
    int ki_pct;            /* 0..100 */
    int stock;
    int own_hp_pct;        /* 0..100 */
    int rival_hp_pct;      /* 0..100 */
    int in_max_power;
    int wall_between;
    int near_stage_edge;
    int other_rival_near;  /* 1 in 3+ fight when flanked */
    int has_special_reach; /* 1 if Blast 2 reaches from dist_bt3 */
    int has_buff_tech;
    int can_max_power;
    int can_tag_ally;      /* 1 if healthier ally ready */
} AiR133KdIn;

static inline void ai_r133_kd_reset(AiR133KdState *st) {
    int i;
    if (!st) return;
    for (i = 0; i < AI_R133_KD_HIST_LEN; i++) st->hist[i] = -1;
    st->hist_len = 0;
    st->hist_pos = 0;
}

static inline int ai_r133_kd_sz(int sz, int mul_q8) {
    if (sz <= 0) return 0;
    if (mul_q8 <= 0) mul_q8 = 256;
    return (int)(((long long)sz * (long long)mul_q8 + 3840LL) / 7680LL);
}

static inline int ai_r133_kd_recent_uses(const AiR133KdState *st, int opt) {
    int i;
    int cnt;
    if (!st) return 0;
    cnt = 0;
    for (i = 0; i < st->hist_len && i < AI_R133_KD_HIST_LEN; i++) {
        if ((int)st->hist[i] == opt) cnt++;
    }
    return cnt;
}

static inline void ai_r133_kd_record(AiR133KdState *st, int opt) {
    if (!st || opt < 0 || opt >= AI_R133_KD_OPTS) return;
    st->hist[st->hist_pos] = (int8_t)opt;
    st->hist_pos = (st->hist_pos + 1) % AI_R133_KD_HIST_LEN;
    if (st->hist_len < AI_R133_KD_HIST_LEN) st->hist_len++;
}

static inline AiR133KdOpt ai_r133_kd_pick(AiR133KdState *st,
                                          const AiR133KdCfg *cfg,
                                          const AiR133KdIn *in,
                                          uint32_t roll_0_99) {
    AiR133KdCfg c;
    int sc[AI_R133_KD_OPTS];
    int i;
    int d600, d650, d1600;
    int best1, best2;
    int s1, s2;
    int pick;

    if (!in) return AI_R133_KD_WAIT_WAKEUP;
    c = cfg ? *cfg : ai_r133_kd_cfg_default();
    if (!c.enabled) return AI_R133_KD_WAIT_WAKEUP;

    d600  = ai_r133_kd_sz(600,  c.dist_mul_q8);
    d650  = ai_r133_kd_sz(650,  c.dist_mul_q8);
    d1600 = ai_r133_kd_sz(1600, c.dist_mul_q8);

    for (i = 0; i < AI_R133_KD_OPTS; i++) sc[i] = -1;

    /* Base legal scoring for all 9 options */
    if (in->ki_pct >= 20 && in->dist_bt3 >= d650 && in->dist_bt3 <= d1600) {
        sc[AI_R133_KD_CHASE_BACK] = 74 + (in->rival_hp_pct <= 30 ? 12 : 0);
    }
    if (in->ki_pct >= 20 && in->dist_bt3 >= 0 && in->dist_bt3 <= d600) {
        sc[AI_R133_KD_SMASH_DOWN] = 76 + (in->near_stage_edge ? 10 : 0);
    }
    if (in->ki_pct >= 65 && !in->wall_between && in->has_special_reach) {
        sc[AI_R133_KD_SPECIAL] = 82 + (in->rival_hp_pct <= 35 ? 16 : 0);
    }
    if (in->can_max_power && !in->in_max_power && in->stock >= 1 &&
        in->ki_pct >= 35 && !in->other_rival_near) {
        sc[AI_R133_KD_MAX_POWER] = 72 + (in->ki_pct >= 65 ? 10 : 0);
    }
    if (in->ki_pct >= 0 && in->ki_pct < 85 && !in->other_rival_near) {
        sc[AI_R133_KD_CHARGE_KI] = (in->ki_pct < 40) ? 70 : 52;
    }
    if (in->has_buff_tech && in->stock >= 1 && !in->other_rival_near) {
        sc[AI_R133_KD_BUFF_TECH] = 66 + (in->stock >= 3 ? 12 : 0);
    }
    if (in->dist_bt3 >= 0 && in->dist_bt3 <= d650) {
        sc[AI_R133_KD_TAKE_BACK] = 62 + (in->near_stage_edge ? 8 : 0);
    }
    sc[AI_R133_KD_WAIT_WAKEUP] = 48 + (in->other_rival_near ? 24 : 0) + (in->near_stage_edge ? 8 : 0);
    if (in->can_tag_ally && in->own_hp_pct > 0 && in->own_hp_pct <= 40) {
        sc[AI_R133_KD_TAG_OUT] = 84 + ((40 - in->own_hp_pct) / 2);
    }

    /* Enforce duration constraint and apply repeat penalty (-6/use, max -12) */
    best1 = -1; best2 = -1;
    s1 = -1; s2 = -1;
    for (i = 0; i < AI_R133_KD_OPTS; i++) {
        int pen;
        if (sc[i] < 0) continue;
        if (!c.safe_after[i] && c.dur_ticks[i] > in->ground_ticks_left) {
            sc[i] = -1;
            continue;
        }
        pen = ai_r133_kd_recent_uses(st, i) * c.repeat_pen;
        if (pen > c.repeat_cap) pen = c.repeat_cap;
        sc[i] -= pen;
        if (sc[i] < 1) sc[i] = 1;

        if (sc[i] > s1) {
            s2 = s1; best2 = best1;
            s1 = sc[i]; best1 = i;
        } else if (sc[i] > s2) {
            s2 = sc[i]; best2 = i;
        }
    }

    if (best1 < 0) return AI_R133_KD_WAIT_WAKEUP;
    pick = best1;
    if (best2 >= 0 && (s1 - s2) <= c.second_margin &&
        (int)(roll_0_99 % 100u) < c.second_pick_pct) {
        pick = best2;
    }
    ai_r133_kd_record(st, pick);
    return (AiR133KdOpt)pick;
}

#endif /* AI_R133_KNOCKDOWN_H */
