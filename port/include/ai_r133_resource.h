/*
 * ai_r133_resource.h -- Round 133: Director rules (J1-J10), 8 general modes
 *                       with hysteresis, J9 counter-exchange budget, and
 *                       T6/T7 fusion/transform stock planner (30 ticks/s).
 *
 * Pure C99, static inline only, integer/Q8 (256=1.0), no malloc, no <string.h>,
 * no <time.h>, no float/double, no rand(), single loop var per function.
 */
#ifndef AI_R133_RESOURCE_H
#define AI_R133_RESOURCE_H

#include <stdint.h>

#define AI_R133_RES_HZ  30

/* 8 general director modes */
typedef enum {
    AI_R133_MODE_NORMAL         = 0,
    AI_R133_MODE_SURVIVE_DEF    = 1,
    AI_R133_MODE_POWERED_FINISH = 2,
    AI_R133_MODE_PREP_POWERED   = 3,
    AI_R133_MODE_PREP_FUSION    = 4,
    AI_R133_MODE_TAG_RECOVER    = 5,
    AI_R133_MODE_PRESSURE       = 6,
    AI_R133_MODE_LETHAL_CLOSE   = 7
} AiR133Mode;

/* Action classes governed by J1-J10 */
typedef enum {
    AI_R133_J_ULTIMATE  = 0,
    AI_R133_J_TECH_NORM = 1,
    AI_R133_J_TECH_BUFF = 2,
    AI_R133_J_TECH_HEAL = 3,
    AI_R133_J_TECH_KI   = 4,
    AI_R133_J_DEF_STOCK = 5,
    AI_R133_J_FUSION    = 6,
    AI_R133_J_OTHER     = 7
} AiR133JKind;

/* Primary reason returned by Director */
typedef enum {
    AI_R133_RSN_NONE = 0,
    AI_R133_RSN_VETO_RANGE_OR_WALL,
    AI_R133_RSN_VETO_FULL_HP,
    AI_R133_RSN_J1_ULT_BOOST,
    AI_R133_RSN_J1_ULT_FAR_FREE,
    AI_R133_RSN_J2_ULT_CONFIRM,
    AI_R133_RSN_J3_STOCK_SCALE,
    AI_R133_RSN_J4_BUFF_SAFE,
    AI_R133_RSN_J5_HEAL_NEEDED,
    AI_R133_RSN_J6_KI_RECOVER,
    AI_R133_RSN_J7_SAVE_STOCK_DEF,
    AI_R133_RSN_J8_FUSION_PUSH,
    AI_R133_RSN_J10_ADAPT
} AiR133Reason;

typedef struct {
    int enabled;
    int dist_mul_q8;          /* 256 = SZ/30 */
    int min_mode_ticks;       /* 30 ticks (1.0 s) min hold for non-urgent switch */
    int urgent_cd_ticks;      /* 12 ticks (0.4 s) anti-thrash on urgent modes */
    int fusion_giveup_ticks;  /* 450 ticks (15 s) before giving up waiting for fusion */
    int j8_allow_stock2_cond; /* 1 = enable +25 boost at stock==2 when ally_ready/threat */
} AiR133ResCfg;

static inline AiR133ResCfg ai_r133_res_cfg_default(void) {
    AiR133ResCfg c;
    c.enabled              = 1;
    c.dist_mul_q8          = 256;
    c.min_mode_ticks       = 30;
    c.urgent_cd_ticks      = 12;
    c.fusion_giveup_ticks  = 450;
    c.j8_allow_stock2_cond = 1;
    return c;
}

typedef struct {
    AiR133Mode mode;
    int        mode_ticks;
    int        urgent_cd;
    int        fusion_wait_ticks;
    int        fusion_gave_up;
} AiR133ResState;

static inline void ai_r133_res_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r133_res_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline int ai_r133_res_sz_to_bt3(int sz, int mul_q8) {
    if (sz <= 0) return 0;
    if (mul_q8 <= 0) mul_q8 = 256;
    return (int)(((long long)sz * (long long)mul_q8 + 3840LL) / 7680LL);
}

static inline void ai_r133_res_reset(AiR133ResState *st) {
    ai_r133_res_zero(st, (int)sizeof(*st));
}

/* ============================================================================
 * 1. T6 & T7: Fusion saving and normal transformation planner
 * ============================================================================ */
typedef struct {
    int save_for_fusion; /* 1 = hold Blast Stock for fusion */
    int allow_transform; /* 1 = allowed to spend stock on transformation */
    int prefer_fusion;   /* 1 = execute fusion now */
} AiR133FusionPlan;

static inline AiR133FusionPlan ai_r133_fusion_plan(AiR133ResState *st,
                                                   const AiR133ResCfg *cfg,
                                                   int fusion_possible,
                                                   int stock,
                                                   int fusion_cost,
                                                   int transform_cost,
                                                   int own_hp_pct,
                                                   int ally_needs_transform) {
    AiR133FusionPlan p;
    AiR133ResCfg c;
    ai_r133_res_zero(&p, (int)sizeof(p));
    if (!st) return p;
    c = cfg ? *cfg : ai_r133_res_cfg_default();
    if (!c.enabled) return p;

    if (!fusion_possible) {
        st->fusion_wait_ticks = 0;
        st->fusion_gave_up    = 0;
        p.allow_transform = (own_hp_pct >= 20 && transform_cost > 0 && stock >= transform_cost) ? 1 : 0;
        return p;
    }

    if (fusion_cost <= 0) fusion_cost = 3;
    if (stock >= fusion_cost) {
        st->fusion_wait_ticks = 0;
        st->fusion_gave_up    = 0;
        p.prefer_fusion       = 1;
        p.save_for_fusion     = 1;
        return p;
    }

    /* Waiting for fusion stock: give up after fusion_giveup_ticks so CPU never stalls */
    if (!st->fusion_gave_up) {
        if (st->fusion_wait_ticks < 100000) st->fusion_wait_ticks++;
        if (st->fusion_wait_ticks >= c.fusion_giveup_ticks) {
            st->fusion_gave_up = 1;
        }
    }

    if (!st->fusion_gave_up) {
        p.save_for_fusion = 1;
        /* T6: spend on transform before fusion ONLY if partner needs it */
        if (ally_needs_transform && own_hp_pct >= 20 &&
            transform_cost > 0 && stock >= transform_cost) {
            p.allow_transform = 1;
        }
    } else {
        /* Gave up waiting: fall back to T7 normal transform */
        p.allow_transform = (own_hp_pct >= 20 && transform_cost > 0 && stock >= transform_cost) ? 1 : 0;
    }
    return p;
}

/* ============================================================================
 * 2. General Mode Selector (8 modes with enter/exit hysteresis & >= 1 s hold)
 * ============================================================================ */
typedef struct {
    int own_hp_pct;
    int rival_hp_pct;
    int ki_pct;
    int stock;
    int in_max_power;
    int can_max_power;
    int save_for_fusion;
    int ally_tag_ready;   /* 1 if healthier ally available */
    int own_advantage;    /* 1 if ahead on HP & momentum */
} AiR133ModeIn;

static inline AiR133Mode ai_r133_mode_tick(AiR133ResState *st,
                                           const AiR133ResCfg *cfg,
                                           const AiR133ModeIn *in) {
    AiR133ResCfg c;
    AiR133Mode want;
    int urgent;
    int stay_ok;

    if (!st || !in) return AI_R133_MODE_NORMAL;
    c = cfg ? *cfg : ai_r133_res_cfg_default();
    if (!c.enabled) return AI_R133_MODE_NORMAL;

    if (st->mode_ticks < 100000) st->mode_ticks++;
    if (st->urgent_cd > 0) st->urgent_cd--;

    /* Check exit hysteresis for current mode before picking a new one */
    stay_ok = 0;
    if (st->mode == AI_R133_MODE_LETHAL_CLOSE && in->rival_hp_pct <= 26) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_POWERED_FINISH && in->in_max_power) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_TAG_RECOVER && in->ally_tag_ready && in->own_hp_pct <= 44) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_SURVIVE_DEF && in->own_hp_pct <= 34) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_PREP_FUSION && in->save_for_fusion && in->own_hp_pct >= 28) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_PREP_POWERED && in->can_max_power && !in->in_max_power &&
             in->ki_pct >= 55 && in->stock >= 1) stay_ok = 1;
    else if (st->mode == AI_R133_MODE_PRESSURE && in->own_advantage && in->own_hp_pct >= 45) stay_ok = 1;

    /* Desired mode by priority */
    want = AI_R133_MODE_NORMAL;
    urgent = 0;
    if (in->rival_hp_pct > 0 && in->rival_hp_pct <= 20) {
        want = AI_R133_MODE_LETHAL_CLOSE;
        if (in->rival_hp_pct <= 15) urgent = 1;
    } else if (in->in_max_power) {
        want = AI_R133_MODE_POWERED_FINISH;
        urgent = 1;
    } else if (in->own_hp_pct > 0 && in->own_hp_pct <= 34 && in->ally_tag_ready) {
        want = AI_R133_MODE_TAG_RECOVER;
        if (in->own_hp_pct <= 20) urgent = 1;
    } else if (in->own_hp_pct > 0 && in->own_hp_pct <= 26) {
        want = AI_R133_MODE_SURVIVE_DEF;
        if (in->own_hp_pct <= 18) urgent = 1;
    } else if (in->save_for_fusion) {
        want = AI_R133_MODE_PREP_FUSION;
    } else if (in->can_max_power && in->stock >= 1 && in->ki_pct >= 65) {
        want = AI_R133_MODE_PREP_POWERED;
    } else if (in->own_advantage && in->own_hp_pct >= 55) {
        want = AI_R133_MODE_PRESSURE;
    }

    if (want == st->mode) return st->mode;
    if (stay_ok && !urgent) return st->mode;

    if (urgent) {
        if (st->urgent_cd <= 0) {
            st->mode       = want;
            st->mode_ticks = 0;
            st->urgent_cd  = c.urgent_cd_ticks;
        }
    } else if (st->mode_ticks >= c.min_mode_ticks) {
        st->mode       = want;
        st->mode_ticks = 0;
    }
    return st->mode;
}

/* ============================================================================
 * 3. Director Probability Adjuster (J1-J8, J10; vetoes ALWAYS win)
 * ============================================================================ */
typedef struct {
    AiR133JKind kind;
    int         base_prob;          /* 0..100 */
    int         dist_bt3;
    int         ki_pct;             /* 0..100 */
    int         own_hp_pct;         /* 0..100 */
    int         stock;
    int         in_range;           /* 1 if target within move reach */
    int         wall_between;       /* 1 if obstacle blocks line */
    int         kills_or_open;      /* 1 if Ult finishes rival or rival is open */
    int         hit_confirmed;      /* 1 if combo hit confirmed (J2) */
    int         rival_free;         /* 1 if rival free/mobile */
    int         saving_stock;       /* 1 if saving stock for fusion/MAX POWER */
    int         j8_cond_met;        /* Secondary fusion condition at stock==2 */
    int         fail_streak;        /* J10: consecutive fails of this tactic */
    int         rival_habit_repeat; /* J10: rival repeats vulnerable habit */
} AiR133DirIn;

typedef struct {
    int          prob;
    AiR133Reason reason;
} AiR133DirOut;

/* Priority order: 1) Absolute vetoes -> 2) Core J1-J8 rules -> 3) J10 adaptation */
static inline AiR133DirOut ai_r133_director_adjust(const AiR133ResCfg *cfg,
                                                   const AiR133DirIn *in) {
    AiR133DirOut out;
    AiR133ResCfg c;
    int p;
    int d350, d700, d750, d950, d2800;

    out.prob   = in ? ai_r133_res_clamp(in->base_prob, 0, 100) : 0;
    out.reason = AI_R133_RSN_NONE;
    if (!in) return out;
    c = cfg ? *cfg : ai_r133_res_cfg_default();
    if (!c.enabled) return out;

    p     = out.prob;
    d350  = ai_r133_res_sz_to_bt3(350,  c.dist_mul_q8);
    d700  = ai_r133_res_sz_to_bt3(700,  c.dist_mul_q8);
    d750  = ai_r133_res_sz_to_bt3(750,  c.dist_mul_q8);
    d950  = ai_r133_res_sz_to_bt3(950,  c.dist_mul_q8);
    d2800 = ai_r133_res_sz_to_bt3(2800, c.dist_mul_q8);

    /* 1. Absolute vetoes ALWAYS win */
    if (in->kind == AI_R133_J_ULTIMATE && (!in->in_range || in->wall_between)) {
        out.prob = 0; out.reason = AI_R133_RSN_VETO_RANGE_OR_WALL; return out;
    }
    if (in->kind == AI_R133_J_TECH_HEAL && in->own_hp_pct >= 88) {
        out.prob = 0; out.reason = AI_R133_RSN_VETO_FULL_HP; return out;
    }

    /* 2. Core J1-J8 adjustments */
    if (in->kind == AI_R133_J_ULTIMATE) {
        if (in->hit_confirmed && in->dist_bt3 >= d350 && in->dist_bt3 <= d2800) {
            p = ai_r133_res_clamp(p + 30, 0, 94);
            out.reason = AI_R133_RSN_J2_ULT_CONFIRM;
        } else if (in->kills_or_open) {
            p = ai_r133_res_clamp(p + 35, 0, 96);
            out.reason = AI_R133_RSN_J1_ULT_BOOST;
        } else if (in->rival_free && in->dist_bt3 > d950) {
            p = p / 4;
            out.reason = AI_R133_RSN_J1_ULT_FAR_FREE;
        }
    } else if (in->kind == AI_R133_J_TECH_NORM) {
        if (in->stock >= 4) {
            p = ai_r133_res_clamp(p + 30, 0, 88);
            out.reason = AI_R133_RSN_J3_STOCK_SCALE;
        } else if (in->stock == 3) {
            p = ai_r133_res_clamp(p + 12, 0, 65);
            out.reason = AI_R133_RSN_J3_STOCK_SCALE;
        } else if (in->stock <= 2 && in->saving_stock) {
            p = p / 2;
            out.reason = AI_R133_RSN_J3_STOCK_SCALE;
        }
    } else if (in->kind == AI_R133_J_TECH_BUFF) {
        if (in->dist_bt3 >= d750) {
            p = ai_r133_res_clamp(p + 20, 0, 88);
            out.reason = AI_R133_RSN_J4_BUFF_SAFE;
        }
        if (in->saving_stock) {
            p = p / 2;
            out.reason = AI_R133_RSN_J4_BUFF_SAFE;
        }
    } else if (in->kind == AI_R133_J_TECH_HEAL) {
        if (in->dist_bt3 >= d750 && in->stock >= 1) {
            p = ai_r133_res_clamp(p + 30, 0, 92);
            out.reason = AI_R133_RSN_J5_HEAL_NEEDED;
        }
    } else if (in->kind == AI_R133_J_TECH_KI) {
        if (in->ki_pct >= 85) {
            p = p / 4;
            out.reason = AI_R133_RSN_J6_KI_RECOVER;
        } else if (in->ki_pct <= 40 && in->dist_bt3 >= d700) {
            p = ai_r133_res_clamp(p + 22, 0, 86);
            out.reason = AI_R133_RSN_J6_KI_RECOVER;
        }
    } else if (in->kind == AI_R133_J_DEF_STOCK) {
        if (in->own_hp_pct > 30) {
            p = p / 4;
            out.reason = AI_R133_RSN_J7_SAVE_STOCK_DEF;
        }
    } else if (in->kind == AI_R133_J_FUSION) {
        if (in->stock >= 3) {
            p = ai_r133_res_clamp(p + 45, 0, 95);
            out.reason = AI_R133_RSN_J8_FUSION_PUSH;
        } else if (in->stock == 2 && c.j8_allow_stock2_cond && in->j8_cond_met) {
            p = ai_r133_res_clamp(p + 25, 0, 95);
            out.reason = AI_R133_RSN_J8_FUSION_PUSH;
        }
    }

    /* 3. J10: downweight failing tactics & punish repeated rival habits */
    if (in->fail_streak >= 3) {
        int drop = ai_r133_res_clamp((in->fail_streak - 2) * 12, 0, 40);
        p = ai_r133_res_clamp(p - drop, 0, 98);
        if (out.reason == AI_R133_RSN_NONE) out.reason = AI_R133_RSN_J10_ADAPT;
    }
    if (in->rival_habit_repeat > 0 && p > 0) {
        int boost = ai_r133_res_clamp(in->rival_habit_repeat * 6, 0, 18);
        p = ai_r133_res_clamp(p + boost, 0, 96);
        if (out.reason == AI_R133_RSN_NONE) out.reason = AI_R133_RSN_J10_ADAPT;
    }

    out.prob = p;
    return out;
}

/* ============================================================================
 * 4. J9: Counter-exchange budget (prevents burning entire ki bar in vanish wars)
 * ============================================================================ */
static inline int ai_r133_counter_budget(int diff_1_5, int own_ki_pct,
                                         int rival_ki_pct, int exchanges_in_row,
                                         int ult_reserve_pct) {
    static const int k_max_ex[5] = { 1, 2, 3, 4, 5 };
    int d = ai_r133_res_clamp(diff_1_5, 1, 5);
    int cap = k_max_ex[d - 1];
    int floor_ki = ai_r133_res_clamp(ult_reserve_pct, 15, 70);

    if (exchanges_in_row < 0) exchanges_in_row = 0;
    if (own_ki_pct < floor_ki) return 0;
    /* Stop earlier if losing the ki war */
    if (own_ki_pct + 15 < rival_ki_pct && exchanges_in_row >= (cap > 1 ? cap - 1 : 1)) {
        return 0;
    }
    return (exchanges_in_row < cap) ? 1 : 0;
}

#endif /* AI_R133_RESOURCE_H */
