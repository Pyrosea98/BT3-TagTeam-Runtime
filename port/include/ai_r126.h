/*
 * ai_r126.h -- Round 126: timing-aware CPU punishes, (window, action) learning,
 *              and integer paired sequential test (SPRT) for A/B validation.
 *
 * Pure C99, static inline only, integer/Q8 arithmetic (256 = 1.0), no malloc,
 * no <string.h>, no <time.h>, no float/double, no rand(), no hidden globals,
 * single loop variable declared per function.
 */
#ifndef AI_R126_H
#define AI_R126_H

#include <stdint.h>

/* ============================================================================
 * 0. Configuration constants (override before including if brain Hz differs)
 * ============================================================================ */
#ifndef AI_R126_BRAIN_HZ
#define AI_R126_BRAIN_HZ          30
#endif

#define AI_R126_Q8_ONE            256
#define AI_R126_WIN_SLOTS         16   /* Window kinds 0..15 (no collapsing >=6) */
#define AI_R126_LEARN_ACTS        9    /* Actions 0..8 (1..8 are attack punishes) */
#define AI_R126_LEARN_MIN_SAMPLES 6    /* Min samples before weight influences pick */
#define AI_R126_W_MIN_Q8          128  /* 0.50x min learned weight */
#define AI_R126_W_MAX_Q8          384  /* 1.50x max learned weight */
#define AI_R126_DECAY_Q8          248  /* ~3.1% pull toward 256 per decay step */
#define AI_R126_EVAL_GRACE_TICKS  14   /* Extra ticks after est_impact to confirm */
#define AI_R126_EVAL_MIN_TICKS    12
#define AI_R126_EVAL_MAX_TICKS    75

/* Archetypes */
#define AI_R126_ARCH_AGGRO        0
#define AI_R126_ARCH_BALANCED     1
#define AI_R126_ARCH_ZONER        2
#define AI_R126_ARCH_GIANT        3

/* Punish actions */
typedef enum {
    AI_R126_ACT_NONE          = 0,
    AI_R126_ACT_FAST_HIT      = 1,
    AI_R126_ACT_SHORT_COMBO   = 2,
    AI_R126_ACT_LONG_COMBO    = 3,
    AI_R126_ACT_SMASH         = 4,
    AI_R126_ACT_GRAB          = 5,
    AI_R126_ACT_KI_BLAST      = 6,
    AI_R126_ACT_TECH          = 7,
    AI_R126_ACT_DASH_HIT      = 8,
    AI_R126_ACT_UTIL_APPROACH = 9,  /* Window too short to hit: close distance */
    AI_R126_ACT_UTIL_CHARGE   = 10, /* Window too short/far: charge ki */
    AI_R126_ACT_COUNT         = 11
} AiR126PunishAct;

/* Recheck verdicts */
typedef enum {
    AI_R126_RECHECK_CANCEL = 0,
    AI_R126_RECHECK_KEEP   = 1,
    AI_R126_RECHECK_SWITCH = 2
} AiR126RecheckRes;

/* Evaluation outcomes */
typedef enum {
    AI_R126_EVAL_PENDING      = 0,
    AI_R126_EVAL_OWN_HIT      = 1,
    AI_R126_EVAL_ALLY_HIT     = 2,
    AI_R126_EVAL_BLOCKED      = 3,
    AI_R126_EVAL_EVADED       = 4,
    AI_R126_EVAL_OUT_OF_RANGE = 5,
    AI_R126_EVAL_LATE         = 6,
    AI_R126_EVAL_INTERRUPTED  = 7,
    AI_R126_EVAL_NO_START     = 8, /* round 128: the attack never began (teaches nothing) */
    AI_R126_EVAL_WHIFF        = 9  /* round 128: it began and touched nobody */
} AiR126EvalRes;

/* Action timing & reach table (calibrated for AI_R126_BRAIN_HZ = 30) */
typedef struct {
    int startup_ticks; /* Request -> active hit frame */
    int range_q8;      /* Max hit/cast distance in Q8 (256 = 1 unit) */
    int speed_q8;      /* Projectile or dash closing speed in Q8 units/tick */
    int min_margin;    /* Safety margin ticks required beyond startup+travel */
    int base_value;    /* Base offensive utility */
} AiR126ActSpec;

static const AiR126ActSpec AI_R126_ACT_TBL[AI_R126_LEARN_ACTS] = {
    /* startup, range_q8, speed_q8, margin, val */
    {  0,     0,    0, 0,   0 }, /* 0 NONE */
    {  4,  2560,    0, 2,  55 }, /* 1 FAST_HIT      (10u) */
    {  5,  2560,    0, 3,  85 }, /* 2 SHORT_COMBO   (10u) */
    {  7,  2304,    0, 5, 120 }, /* 3 LONG_COMBO    ( 9u) */
    {  9,  2816,    0, 4, 100 }, /* 4 SMASH         (11u) */
    {  6,  2048,    0, 3,  95 }, /* 5 GRAB          ( 8u) */
    {  6, 15360, 1024, 3,  50 }, /* 6 KI_BLAST      (60u, 4.0u/t) */
    { 42, 17920, 1280, 4, 145 }, /* 7 TECH          (70u, 5.0u/t; measured in the fight logs: fires at 46 ticks, median of 105) */
    {  7, 11520,  640, 4, 105 }  /* 8 DASH_HIT      (45u, 2.5u/t) */
};

/* ============================================================================
 * 1. Pure helpers
 * ============================================================================ */
static inline void ai_r126_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r126_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* ============================================================================
 * 2. Learning by (window_kind, action) pair
 * ============================================================================ */
typedef struct {
    uint16_t weight_q8[AI_R126_WIN_SLOTS][AI_R126_LEARN_ACTS];
    uint16_t samples[AI_R126_WIN_SLOTS][AI_R126_LEARN_ACTS];
} AiR126PunishLearn;

static inline void ai_r126_learn_reset(AiR126PunishLearn *st) {
    int i;
    if (!st) return;
    ai_r126_zero(st, (int)sizeof(*st));
    for (i = 0; i < AI_R126_WIN_SLOTS * AI_R126_LEARN_ACTS; i++) {
        st->weight_q8[i / AI_R126_LEARN_ACTS][i % AI_R126_LEARN_ACTS] = AI_R126_Q8_ONE;
    }
}

static inline int ai_r126_learn_get_q8(const AiR126PunishLearn *st, int win_kind, int act) {
    if (!st) return AI_R126_Q8_ONE;
    if (win_kind < 0 || win_kind >= AI_R126_WIN_SLOTS) return AI_R126_Q8_ONE;
    if (act <= 0 || act >= AI_R126_LEARN_ACTS) return AI_R126_Q8_ONE;
    if ((int)st->samples[win_kind][act] < AI_R126_LEARN_MIN_SAMPLES) return AI_R126_Q8_ONE;
    return ai_r126_clamp((int)st->weight_q8[win_kind][act], AI_R126_W_MIN_Q8, AI_R126_W_MAX_Q8);
}

static inline void ai_r126_learn_update(AiR126PunishLearn *st, int win_kind,
                                        int act, AiR126EvalRes res) {
    int w;
    int delta;
    if (!st) return;
    if (win_kind < 0 || win_kind >= AI_R126_WIN_SLOTS) return;
    if (act <= 0 || act >= AI_R126_LEARN_ACTS) return;
    if (res == AI_R126_EVAL_PENDING || res == AI_R126_EVAL_ALLY_HIT || res == AI_R126_EVAL_NO_START) return;

    w = (int)st->weight_q8[win_kind][act];
    if (w == 0) w = AI_R126_Q8_ONE;

    /* Slow decay toward 256 before applying reward */
    w = AI_R126_Q8_ONE + (((w - AI_R126_Q8_ONE) * AI_R126_DECAY_Q8) / AI_R126_Q8_ONE);

    delta = 0;
    if (res == AI_R126_EVAL_OWN_HIT)           delta =  28;
    else if (res == AI_R126_EVAL_INTERRUPTED)  delta = -14;
    else if (res == AI_R126_EVAL_BLOCKED)      delta = -18;
    else if (res == AI_R126_EVAL_EVADED)       delta = -20;
    else if (res == AI_R126_EVAL_OUT_OF_RANGE) delta = -24;
    else if (res == AI_R126_EVAL_LATE)         delta = -26;
    else if (res == AI_R126_EVAL_WHIFF)        delta = -16;

    w = ai_r126_clamp(w + delta, AI_R126_W_MIN_Q8, AI_R126_W_MAX_Q8);
    st->weight_q8[win_kind][act] = (uint16_t)w;
    if (st->samples[win_kind][act] < 60000u) st->samples[win_kind][act]++;
}

/* Optional inter-fight slow decay over the whole table */
static inline void ai_r126_learn_decay_all(AiR126PunishLearn *st) {
    int i;
    int r;
    int c;
    int w;
    if (!st) return;
    for (i = 0; i < AI_R126_WIN_SLOTS * AI_R126_LEARN_ACTS; i++) {
        r = i / AI_R126_LEARN_ACTS;
        c = i % AI_R126_LEARN_ACTS;
        w = (int)st->weight_q8[r][c];
        if (w == 0) w = AI_R126_Q8_ONE;
        w = AI_R126_Q8_ONE + (((w - AI_R126_Q8_ONE) * AI_R126_DECAY_Q8) / AI_R126_Q8_ONE);
        st->weight_q8[r][c] = (uint16_t)ai_r126_clamp(w, AI_R126_W_MIN_Q8, AI_R126_W_MAX_Q8);
    }
}

/* ============================================================================
 * 3. Part A: Timing-aware punish selector, recheck & evaluator
 * ============================================================================ */
typedef struct {
    int enabled;           /* Master flag (cpu_punish_r126; 0 in netplay/replay) */
    int win_kind;          /* 1..13 (0..15) */
    int rem_ticks;         /* Ticks left AFTER human reaction delay */
    int dist_q8;           /* Distance in Q8 (256 = 1 unit) */
    int approach_speed_q8; /* Closing speed in Q8 units/tick (>= 0) */
    int own_ki;            /* Current ki (same units as own_ki_max / tech_cost) */
    int own_ki_max;        /* Max ki (e.g. 100000; if <= 0 assumes 100000) */
    int tech_cost;         /* Ki cost of chosen punish super (<= 0 = unavailable) */
    int own_hp_pct;        /* 0..100 */
    int rival_hp_pct;      /* 0..100 */
    int rival_guarding;    /* 1 if rival is guarding */
    int rival_back;        /* 1 if rival's back is exposed */
    int rival_in_air;      /* 1 if rival is airborne */
    int rival_on_ground;   /* 1 if rival is flat on the ground */
    int step;              /* CPU ladder step 1..5 */
    int arch;              /* 0 aggro, 1 balanced, 2 zoner, 3 giant */
    int no_grab;           /* Round 167: 1 = the rival neither guards nor charges ki, a grab is not worth it */
} AiR126PunishIn;

typedef struct {
    int act;               /* AiR126PunishAct */
    int confirm;           /* 1 = hit-confirm first hit before extending */
    int est_impact_ticks;  /* Estimated ticks from execution to impact (0 for utility) */
    int score;             /* Selected action score (diagnostic) */
} AiR126PunishOut;

/* Returns estimated ticks to impact, or -1 if unreachable/illegal */
static inline int ai_r126_est_impact_ticks(const AiR126PunishIn *in, int act) {
    AiR126ActSpec sp;
    int dist;
    int spd;
    int gap;
    int travel;
    int ki_max;
    int ki_blast_cost;
    int dash_ki_min;

    if (!in || act <= 0 || act >= AI_R126_LEARN_ACTS) return -1;
    sp = AI_R126_ACT_TBL[act];
    dist = (in->dist_q8 < 0) ? 0 : in->dist_q8;
    if (dist > 65536) dist = 65536;
    ki_max = (in->own_ki_max > 0) ? in->own_ki_max : 100000;
    ki_blast_cost = ki_max / 10; /* 10% of max ki */
    dash_ki_min   = ki_max / 8;  /* 12.5% of max ki */

    /* Legality against guard / ground / air / ki */
    if (in->rival_guarding) {
        if (act != AI_R126_ACT_GRAB && act != AI_R126_ACT_SMASH) return -1;
    }
    if (in->rival_on_ground) {
        if (act == AI_R126_ACT_GRAB || act == AI_R126_ACT_LONG_COMBO ||
            act == AI_R126_ACT_SHORT_COMBO) {
            return -1;
        }
    }
    if ((in->rival_in_air || in->no_grab) && act == AI_R126_ACT_GRAB) return -1;

    if (act == AI_R126_ACT_TECH) {
        if (in->tech_cost <= 0 || in->own_ki < in->tech_cost) return -1;
    } else if (act == AI_R126_ACT_KI_BLAST) {
        if (in->own_ki < ki_blast_cost) return -1;
    } else if (act == AI_R126_ACT_DASH_HIT) {
        if (in->own_ki < dash_ki_min) return -1;
    }

    /* Travel calculation */
    if (act >= AI_R126_ACT_FAST_HIT && act <= AI_R126_ACT_GRAB) {
        if (dist <= sp.range_q8) {
            travel = 0;
        } else {
            gap = dist - sp.range_q8;
            /* Allow only a short step-in (<= 4 units = 1024 Q8) for melee */
            if (gap > 1024 || in->approach_speed_q8 <= 0) return -1;
            spd = in->approach_speed_q8;
            travel = (gap + spd - 1) / spd;
        }
    } else if (act == AI_R126_ACT_KI_BLAST || act == AI_R126_ACT_TECH) {
        if (dist > sp.range_q8 || sp.speed_q8 <= 0) return -1;
        travel = (dist + sp.speed_q8 - 1) / sp.speed_q8;
    } else {
        /* AI_R126_ACT_DASH_HIT */
        if (dist > sp.range_q8) return -1;
        spd = (in->approach_speed_q8 > sp.speed_q8) ? in->approach_speed_q8 : sp.speed_q8;
        if (spd <= 0) return -1;
        gap = (dist > 2304) ? (dist - 2304) : 0; /* Close to 9u melee */
        travel = (gap > 0) ? ((gap + spd - 1) / spd) : 0;
    }

    return sp.startup_ticks + travel;
}

static inline int ai_r126_step_allows_act(int step, int act) {
    if (step <= 1) {
        return (act == AI_R126_ACT_FAST_HIT || act == AI_R126_ACT_SHORT_COMBO ||
                act == AI_R126_ACT_SMASH || act == AI_R126_ACT_KI_BLAST) ? 1 : 0;
    }
    if (step == 2) {
        return (act != AI_R126_ACT_LONG_COMBO && act != AI_R126_ACT_TECH) ? 1 : 0;
    }
    return 1;
}

static inline int ai_r126_arch_bonus(int arch, int act) {
    if (arch == AI_R126_ARCH_AGGRO) {
        if (act == AI_R126_ACT_LONG_COMBO)  return  25;
        if (act == AI_R126_ACT_DASH_HIT)    return  20;
        if (act == AI_R126_ACT_SHORT_COMBO) return  15;
        if (act == AI_R126_ACT_KI_BLAST)    return -15;
    } else if (arch == AI_R126_ARCH_ZONER) {
        if (act == AI_R126_ACT_TECH)        return  25;
        if (act == AI_R126_ACT_KI_BLAST)    return  25;
        if (act == AI_R126_ACT_GRAB)        return -15;
        if (act == AI_R126_ACT_LONG_COMBO)  return -10;
    } else if (arch == AI_R126_ARCH_GIANT) {
        if (act == AI_R126_ACT_SMASH)       return  30;
        if (act == AI_R126_ACT_GRAB)        return  25;
        if (act == AI_R126_ACT_TECH)        return  10;
        if (act == AI_R126_ACT_LONG_COMBO)  return -20;
    }
    return 0;
}

static inline void ai_r126_punish_pick(const AiR126PunishIn *in,
                                       const AiR126PunishLearn *learn,
                                       int roll,
                                       AiR126PunishOut *out) {
    /* Step attempt probability (%) and hit-confirm probability (%) */
    static const int k_try_pct[5]     = { 30, 50, 70, 86, 96 };
    static const int k_confirm_pct[5] = {  0, 25, 55, 80, 95 };
    /* Extra timing slop on low steps so step 1 misses tight windows */
    static const int k_step_slop[5]   = {  5,  3,  2,  1,  0 };

    int i;
    int s;
    int r;
    int arch;
    int best_act;
    int best_score;
    int best_impact;
    int est;
    int needed;
    int sc;
    int w_q8;
    int ki_max;

    if (!out) return;
    ai_r126_zero(out, (int)sizeof(*out));
    if (!in || !in->enabled || in->rem_ticks <= 0) return;

    s = ai_r126_clamp(in->step, 1, 5);
    r = ai_r126_clamp(roll, 0, 99);
    arch = ai_r126_clamp(in->arch, 0, 3);
    ki_max = (in->own_ki_max > 0) ? in->own_ki_max : 100000;

    /* Human/step hesitation gate */
    if (r >= k_try_pct[s - 1]) return;

    best_act = AI_R126_ACT_NONE;
    best_score = -100000;
    best_impact = 0;

    for (i = 1; i < AI_R126_LEARN_ACTS; i++) {
        if (!ai_r126_step_allows_act(s, i)) continue;
        est = ai_r126_est_impact_ticks(in, i);
        if (est < 0) continue;

        /* CORE RULE: must arrive within remaining window including safety margin */
        needed = est + AI_R126_ACT_TBL[i].min_margin + k_step_slop[s - 1];
        if (needed > in->rem_ticks) continue;

        sc = AI_R126_ACT_TBL[i].base_value + ai_r126_arch_bonus(arch, i);

        /* Situational modifiers */
        if (in->rival_back) {
            if (i == AI_R126_ACT_LONG_COMBO)       sc += 35;
            else if (i == AI_R126_ACT_SHORT_COMBO) sc += 20;
            else if (i == AI_R126_ACT_TECH)        sc += 25;
        }
        if (in->rival_guarding) {
            if (i == AI_R126_ACT_GRAB)  sc += 30;
            if (i == AI_R126_ACT_SMASH) sc += 20;
        }
        /* Finish low-HP rival cleanly with super or heavy combo */
        if (in->rival_hp_pct > 0 && in->rival_hp_pct <= 28) {
            if (i == AI_R126_ACT_TECH)       sc += 35;
            if (i == AI_R126_ACT_LONG_COMBO) sc += 15;
        }
        /* Close-range tech inside Step-In barrier (< 7u) penalized unless guard-broken */
        if (i == AI_R126_ACT_TECH && in->dist_q8 < 1792 && in->win_kind != 5) {
            sc -= 35;
        }
        /* Window-specific boost: ki charge (4) / guard break (5) / transform drop (6) */
        if ((in->win_kind == 4 || in->win_kind == 5 || in->win_kind == 6) &&
            (i == AI_R126_ACT_TECH || i == AI_R126_ACT_DASH_HIT || i == AI_R126_ACT_LONG_COMBO)) {
            sc += 15;
        }
        /* Slight penalty on low steps for slower actions to feel clumsier */
        if (s <= 2 && AI_R126_ACT_TBL[i].startup_ticks >= 7) {
            sc -= 15;
        }

        /* Apply learned (window, action) weight in Q8 (256 until >= 6 samples) */
        w_q8 = ai_r126_learn_get_q8(learn, in->win_kind, i);
        sc = (sc * w_q8) / AI_R126_Q8_ONE;

        /* Small deterministic tie-breaker / controlled variety on low steps */
        if (s <= 2) sc += ((r + i * 17) % 13) - 6;

        if (sc > best_score) {
            best_score  = sc;
            best_act    = i;
            best_impact = est;
        }
    }

    if (best_act != AI_R126_ACT_NONE) {
        out->act              = best_act;
        out->est_impact_ticks = best_impact;
        out->score            = best_score;
        if (best_act == AI_R126_ACT_SHORT_COMBO || best_act == AI_R126_ACT_LONG_COMBO ||
            best_act == AI_R126_ACT_DASH_HIT) {
            int r2 = (r * 37 + in->win_kind * 13) % 100;
            out->confirm = (r2 < k_confirm_pct[s - 1]) ? 1 : 0;
        }
        return;
    }

    /* No attack arrives in time: use window for utility if >= 8 ticks remain */
    if (in->rem_ticks >= 8 && s >= 2) {
        if (in->dist_q8 > 4096 && in->own_ki * 100 < ki_max * 40) {
            out->act = AI_R126_ACT_UTIL_CHARGE;
        } else if (in->dist_q8 > 3072) {
            out->act = AI_R126_ACT_UTIL_APPROACH;
        }
    }
}

/* Revalidates right before execution (after human reaction delay expires) */
static inline AiR126RecheckRes ai_r126_punish_recheck(const AiR126PunishOut *prev,
                                                      const AiR126PunishIn *now_in,
                                                      const AiR126PunishLearn *learn,
                                                      int self_hitstun,
                                                      int rival_attacking,
                                                      int roll,
                                                      AiR126PunishOut *out) {
    int est;
    int margin;

    if (!out) return AI_R126_RECHECK_CANCEL;
    ai_r126_zero(out, (int)sizeof(*out));
    if (!prev || !now_in || !now_in->enabled) return AI_R126_RECHECK_CANCEL;
    if (self_hitstun || rival_attacking || now_in->rem_ticks <= 0) {
        return AI_R126_RECHECK_CANCEL;
    }

    /* Utility actions remain valid if window still has >= 6 ticks */
    if (prev->act == AI_R126_ACT_UTIL_APPROACH || prev->act == AI_R126_ACT_UTIL_CHARGE) {
        if (now_in->rem_ticks >= 6) {
            *out = *prev;
            return AI_R126_RECHECK_KEEP;
        }
        return AI_R126_RECHECK_CANCEL;
    }

    /* Check whether the previously chosen punish action is still legal & on time */
    if (prev->act > 0 && prev->act < AI_R126_LEARN_ACTS) {
        est = ai_r126_est_impact_ticks(now_in, prev->act);
        margin = AI_R126_ACT_TBL[prev->act].min_margin;
        if (est >= 0 && (est + margin) <= now_in->rem_ticks) {
            *out = *prev;
            out->est_impact_ticks = est;
            return AI_R126_RECHECK_KEEP;
        }
    }

    /* Try switching to a faster/legal action with the updated state */
    ai_r126_punish_pick(now_in, learn, roll, out);
    if (out->act != AI_R126_ACT_NONE) {
        return AI_R126_RECHECK_SWITCH;
    }
    return AI_R126_RECHECK_CANCEL;
}

/* Dynamic evaluation deadline replacing the fixed 30-tick timer */
static inline int ai_r126_punish_eval_deadline(int est_impact_ticks) {
    int d;
    if (est_impact_ticks < 0) est_impact_ticks = 0;
    d = est_impact_ticks + AI_R126_EVAL_GRACE_TICKS;
    return ai_r126_clamp(d, AI_R126_EVAL_MIN_TICKS, AI_R126_EVAL_MAX_TICKS);
}

typedef struct {
    int act;
    int est_impact_ticks;
    int elapsed_ticks;
    int dist_q8;
    int self_actor;
    int last_attacker_actor;
    int rival_hp_lost;    /* > 0 if rival HP dropped since execution */
    int self_hitstun;     /* 1 if we got hit before landing */
    int rival_blocked;    /* 1 if rival blocked / guard-recoiled */
    int rival_evaded;     /* 1 if rival vanished / dodged */
    int rival_recovered;  /* 1 if rival already exited recovery */
} AiR126EvalIn;

static inline AiR126EvalRes ai_r126_punish_eval(const AiR126EvalIn *in) {
    int deadline;
    int reach_q8;

    if (!in || in->act <= 0 || in->act >= AI_R126_LEARN_ACTS) {
        return AI_R126_EVAL_PENDING;
    }

    /* Immediate decisive outcomes before deadline */
    if (in->rival_hp_lost > 0 && in->last_attacker_actor == in->self_actor) {
        return AI_R126_EVAL_OWN_HIT;
    }
    if (in->self_hitstun)  return AI_R126_EVAL_INTERRUPTED;
    if (in->rival_evaded)  return AI_R126_EVAL_EVADED;
    if (in->rival_blocked) return AI_R126_EVAL_BLOCKED;

    deadline = ai_r126_punish_eval_deadline(in->est_impact_ticks);
    if (in->act == AI_R126_ACT_TECH) /* measured: a quarter land after 57 ticks, a tenth after 74 */
        deadline = ai_r126_clamp(deadline + 14, AI_R126_EVAL_MIN_TICKS, AI_R126_EVAL_MAX_TICKS);
    if (in->elapsed_ticks < deadline) {
        return AI_R126_EVAL_PENDING;
    }

    /* Deadline expired without own hit */
    if (in->rival_hp_lost > 0 && in->last_attacker_actor != in->self_actor) {
        return AI_R126_EVAL_ALLY_HIT;
    }
    reach_q8 = AI_R126_ACT_TBL[in->act].range_q8;
    if (in->dist_q8 > reach_q8 + 512) {
        return AI_R126_EVAL_OUT_OF_RANGE;
    }
    if (in->rival_recovered) {
        return AI_R126_EVAL_LATE;
    }
    return AI_R126_EVAL_LATE;
}

/* ============================================================================
 * 4. Part B: Integer Paired SPRT (Sequential Probability Ratio Test)
 *    Tests H0: mean(d) <= 0 vs H1: mean(d) >= delta_target on paired diffs.
 * ============================================================================ */
typedef enum {
    AI_R126_SPRT_CONTINUE     = 0,
    AI_R126_SPRT_ACCEPT       = 1,
    AI_R126_SPRT_REJECT       = -1,
    AI_R126_SPRT_INCONCLUSIVE = 2
} AiR126SprtVerdict;

typedef struct {
    int       n;            /* Observed paired fights */
    long long sum_d;        /* Sum of paired differences (A - B) */
    long long sum_d2;       /* Sum of squared differences */
    int       delta_target; /* Target improvement to detect (e.g. 30 pts) */
    int       sigma_floor;  /* Min std floor to stop early-sample false positives */
    int       min_n;        /* Burn-in pairs before any accept/reject (e.g. 40) */
    int       max_n;        /* Hard cap (e.g. 400 -> INCONCLUSIVE) */
    int       bound_hi_q8;  /* Upper LLR bound in Q8 (e.g. 768 ~= ln(20)) */
    int       bound_lo_q8;  /* Lower LLR bound in Q8 (e.g. -399 ~= ln(0.20/0.95)) */
} AiR126Sprt;

static inline void ai_r126_sprt_init(AiR126Sprt *s, int delta_target, int sigma_floor,
                                     int min_n, int max_n,
                                     int bound_hi_q8, int bound_lo_q8) {
    if (!s) return;
    ai_r126_zero(s, (int)sizeof(*s));
    s->delta_target = (delta_target > 1) ? delta_target : 1;
    s->sigma_floor  = (sigma_floor > 1) ? sigma_floor : 1;
    s->min_n        = (min_n >= 10) ? min_n : 10;
    s->max_n        = (max_n >= s->min_n) ? max_n : s->min_n;
    s->bound_hi_q8  = (bound_hi_q8 > 64) ? bound_hi_q8 : 768;
    s->bound_lo_q8  = (bound_lo_q8 < -64) ? bound_lo_q8 : -399;
}

static inline void ai_r126_sprt_add(AiR126Sprt *s, int diff) {
    long long d;
    if (!s || s->n >= 100000) return;
    d = (long long)ai_r126_clamp(diff, -10000, 10000);
    s->n++;
    s->sum_d  += d;
    s->sum_d2 += d * d;
}

/* Unbiased integer sample variance with sigma_floor^2 floor */
static inline long long ai_r126_sprt_var(const AiR126Sprt *s) {
    long long floor_v;
    long long n;
    long long num;
    long long den;
    long long v;
    if (!s) return 1LL;
    floor_v = (long long)s->sigma_floor * (long long)s->sigma_floor;
    if (s->n < 2) return floor_v;
    n = (long long)s->n;
    num = n * s->sum_d2 - s->sum_d * s->sum_d;
    if (num < 0LL) num = 0LL;
    den = n * (n - 1LL);
    v = num / den;
    return (v > floor_v) ? v : floor_v;
}

/* Approximate LLR in Q8: 256 * delta * (2 * sum_d - n * delta) / (2 * var_eff) */
static inline int ai_r126_sprt_llr_q8(const AiR126Sprt *s) {
    long long var_eff;
    long long term;
    long long num;
    long long den;
    long long llr;
    if (!s || s->n < 2) return 0;
    var_eff = ai_r126_sprt_var(s);
    term = 2LL * s->sum_d - (long long)s->n * (long long)s->delta_target;
    num = 256LL * (long long)s->delta_target * term;
    den = 2LL * var_eff;
    if (den <= 0LL) return 0;
    llr = num / den;
    if (llr >  1000000LL) return  1000000;
    if (llr < -1000000LL) return -1000000;
    return (int)llr;
}

static inline AiR126SprtVerdict ai_r126_sprt_verdict(const AiR126Sprt *s) {
    int llr;
    if (!s || s->n < s->min_n) return AI_R126_SPRT_CONTINUE;
    llr = ai_r126_sprt_llr_q8(s);
    if (llr >= s->bound_hi_q8) return AI_R126_SPRT_ACCEPT;
    if (llr <= s->bound_lo_q8) return AI_R126_SPRT_REJECT;
    if (s->n >= s->max_n)      return AI_R126_SPRT_INCONCLUSIVE;
    return AI_R126_SPRT_CONTINUE;
}

#endif /* AI_R126_H */

