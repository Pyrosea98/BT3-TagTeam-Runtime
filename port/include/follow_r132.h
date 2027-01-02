/*
 * follow_r132.h -- Round 132: post-throw / post-clash follow-up state machine
 *                  (chase or vanish-strike), 6-tick rising-edge input buffer,
 *                  anti-infinite limits, pending ki confirmation, defender
 *                  counterplay window, and CPU decision logic (30 ticks/s).
 *
 * Pure C99, static inline only, integer/Q8, no malloc, no <string.h>, no <time.h>,
 * no float/double, no rand(), single loop variable per function.
 */
#ifndef FOLLOW_R132_H
#define FOLLOW_R132_H

#include <stdint.h>

#define FOLLOW_R132_HZ             30
#define FOLLOW_R132_Q8_ONE         256
#define FOLLOW_R132_BTN_CHASE      (1u << 0)
#define FOLLOW_R132_BTN_VANISH     (1u << 1)
#define FOLLOW_R132_MAX_PER_COMBO  2

typedef enum {
    FOLLOW_R132_ST_NONE     = 0,
    FOLLOW_R132_ST_WINDOW   = 1,
    FOLLOW_R132_ST_PENDING  = 2, /* Requested: waiting engine confirm/cancel */
    FOLLOW_R132_ST_ACTIVE   = 3,
    FOLLOW_R132_ST_COOLDOWN = 4
} FollowR132Phase;

typedef enum {
    FOLLOW_R132_EVT_NONE      = 0,
    FOLLOW_R132_EVT_THROW_END = 1,
    FOLLOW_R132_EVT_CLASH_WIN = 2
} FollowR132Event;

typedef enum {
    FOLLOW_R132_ACT_NONE   = 0,
    FOLLOW_R132_ACT_CHASE  = 1,
    FOLLOW_R132_ACT_VANISH = 2
} FollowR132Act;

/* Defender guaranteed counterplay type */
typedef enum {
    FOLLOW_R132_DEF_NONE       = 0,
    FOLLOW_R132_DEF_AIR_RECOV  = 1, /* Ukemi / Z-Counter vs Chase (7 ticks) */
    FOLLOW_R132_DEF_VANISH_ZCT = 2  /* Timed Vanish / Z-Counter vs Vanish (5 ticks) */
} FollowR132DefType;

typedef struct {
    int window_ticks;       /* 15 ticks (0.50 s) to accept follow-up */
    int input_buffer_ticks; /* 6 ticks (0.20 s) pre-window rising-edge buffer */
    int active_ticks;       /* 24 ticks (0.80 s) max active duration */
    int cooldown_ticks;     /* 18 ticks (0.60 s) post-follow cooldown */
    int max_per_combo;      /* Hard anti-infinite cap (default 2) */
    int max_chase_dist_q8;  /* 45u = 11520 Q8 */
    int max_vanish_dist_q8; /* 36u = 9216 Q8 */
    int chase_cost[2];      /* 1st / 2nd in combo: 12000, 22000 */
    int vanish_cost[2];     /* 1st / 2nd in combo: 20000, 35000 */
    int dmg_scale_q8[2];    /* Diminishing damage: 205 (80%), 140 (55%) */
    int def_chase_start;    /* Tick 5 of active */
    int def_chase_len;      /* 7 ticks (233 ms) */
    int def_vanish_start;   /* Tick 4 of active */
    int def_vanish_len;     /* 5 ticks (167 ms) */
} FollowR132Cfg;

static inline FollowR132Cfg follow_r132_cfg_default(void) {
    FollowR132Cfg c;
    c.window_ticks       = 15;
    c.input_buffer_ticks = 6;
    c.active_ticks       = 24;
    c.cooldown_ticks     = 18;
    c.max_per_combo      = FOLLOW_R132_MAX_PER_COMBO;
    c.max_chase_dist_q8  = 45 * FOLLOW_R132_Q8_ONE;
    c.max_vanish_dist_q8 = 36 * FOLLOW_R132_Q8_ONE;
    c.chase_cost[0]      = 12000;
    c.chase_cost[1]      = 22000;
    c.vanish_cost[0]     = 20000;
    c.vanish_cost[1]     = 35000;
    c.dmg_scale_q8[0]    = 205;
    c.dmg_scale_q8[1]    = 140;
    c.def_chase_start    = 5;
    c.def_chase_len      = 7;
    c.def_vanish_start   = 4;
    c.def_vanish_len     = 5;
    return c;
}

typedef struct {
    FollowR132Phase phase;
    FollowR132Act   active_act;
    FollowR132Act   buf_act;
    uint32_t        prev_btns;
    int             buf_ticks;
    int             phase_ticks;
    int             combo_uses;
    int             fight_uses;
    int             pending_ki_cost;
    int             ki_charged;
    int             dmg_q8;
    int             last_cpu_act;
} FollowR132State;

typedef struct {
    int             enabled;
    FollowR132Event evt;
    uint32_t        btns_now;             /* Current button bitmask (rising edge checked) */
    int             ki;                   /* 0..100000 */
    int             dist_q8;              /* Distance to rival in Q8 */
    int             rival_in_air;         /* 1 if rival launched / airborne */
    int             near_wall;            /* 1 if wall bounce nearby */
    int             combo_hits;           /* 0 resets combo_uses */
    int             self_dead;
    int             rival_dead;
    int             interrupted;          /* 1 if attacker got hitstunned */
    int             third_party_interfered; /* 1 if another enemy intervened in 3+ fight */
} FollowR132In;

typedef struct {
    FollowR132Act     req_act;       /* Action to request while PENDING */
    int               pending_ki;    /* Ki to charge ONLY upon confirm() */
    int               dmg_q8;        /* Q8 damage multiplier for the follow-up hit */
    FollowR132DefType defend_type;   /* Counterplay open for defender during ACTIVE */
    int               defend_open;   /* 1 right now if defender can escape/counter */
} FollowR132Out;

static inline void follow_r132_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int follow_r132_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline void follow_r132_reset(FollowR132State *st) {
    follow_r132_zero(st, (int)sizeof(*st));
}

static inline int follow_r132_act_cost(const FollowR132Cfg *c, FollowR132Act act, int combo_uses) {
    int idx = follow_r132_clamp(combo_uses, 0, 1);
    if (act == FOLLOW_R132_ACT_CHASE)  return c->chase_cost[idx];
    if (act == FOLLOW_R132_ACT_VANISH) return c->vanish_cost[idx];
    return 0;
}

static inline int follow_r132_can_start_act(const FollowR132Cfg *c,
                                            const FollowR132State *st,
                                            const FollowR132In *in,
                                            FollowR132Act act) {
    int cost;
    int max_cap;
    int dist;
    if (act == FOLLOW_R132_ACT_NONE) return 0;
    max_cap = follow_r132_clamp(c->max_per_combo, 1, FOLLOW_R132_MAX_PER_COMBO);
    if (st->combo_uses >= max_cap) return 0;
    if (!in->rival_in_air && !in->near_wall) return 0;
    dist = (in->dist_q8 < 0) ? 0 : in->dist_q8;
    if (act == FOLLOW_R132_ACT_CHASE && dist > c->max_chase_dist_q8) return 0;
    if (act == FOLLOW_R132_ACT_VANISH && dist > c->max_vanish_dist_q8) return 0;
    cost = follow_r132_act_cost(c, act, st->combo_uses);
    if (in->ki < cost || cost <= 0) return 0;
    return 1;
}

/* Engine calls this when the requested move ACTUALLY starts.
 * Charges ki ONCE and never exceeds current_ki (never negative). */
static inline int follow_r132_confirm(FollowR132State *st,
                                      const FollowR132Cfg *cfg,
                                      int current_ki,
                                      int *out_ki_charged) {
    FollowR132Cfg c;
    int charge;
    if (out_ki_charged) *out_ki_charged = 0;
    if (!st || st->phase != FOLLOW_R132_ST_PENDING || st->ki_charged) return 0;
    if (st->pending_ki_cost <= 0 || current_ki < st->pending_ki_cost) {
        st->phase           = FOLLOW_R132_ST_COOLDOWN;
        st->pending_ki_cost = 0;
        st->active_act      = FOLLOW_R132_ACT_NONE;
        c = cfg ? *cfg : follow_r132_cfg_default();
        st->phase_ticks     = c.cooldown_ticks;
        return 0;
    }
    c = cfg ? *cfg : follow_r132_cfg_default();
    charge = st->pending_ki_cost;
    if (charge > current_ki) charge = current_ki;
    if (charge < 0) charge = 0;

    st->ki_charged      = 1;
    st->pending_ki_cost = 0;
    st->phase           = FOLLOW_R132_ST_ACTIVE;
    st->phase_ticks     = 0;
    if (st->combo_uses < FOLLOW_R132_MAX_PER_COMBO) st->combo_uses++;
    if (st->fight_uses < 100000) st->fight_uses++;
    if (out_ki_charged) *out_ki_charged = charge;
    return 1;
}

/* Engine calls this if the requested move failed to start or was aborted */
static inline void follow_r132_cancel(FollowR132State *st, const FollowR132Cfg *cfg) {
    FollowR132Cfg c;
    if (!st) return;
    c = cfg ? *cfg : follow_r132_cfg_default();
    st->pending_ki_cost = 0;
    st->ki_charged      = 0;
    st->active_act      = FOLLOW_R132_ACT_NONE;
    st->buf_act         = FOLLOW_R132_ACT_NONE;
    st->buf_ticks       = 0;
    st->phase           = FOLLOW_R132_ST_COOLDOWN;
    st->phase_ticks     = c.cooldown_ticks;
}

/* 30 Hz step function */
static inline FollowR132Out follow_r132_step(FollowR132State *st,
                                             const FollowR132Cfg *cfg,
                                             const FollowR132In *in) {
    FollowR132Out out;
    FollowR132Cfg c;
    uint32_t newly;
    FollowR132Act want;

    follow_r132_zero(&out, (int)sizeof(out));
    if (!st || !in || !in->enabled) return out;
    c = cfg ? *cfg : follow_r132_cfg_default();

    /* Reset per-combo counter once combo ends cleanly */
    if (in->combo_hits <= 0 && st->phase != FOLLOW_R132_ST_ACTIVE &&
        st->phase != FOLLOW_R132_ST_PENDING && in->evt == FOLLOW_R132_EVT_NONE) {
        st->combo_uses = 0;
    }

    /* Rising-edge button detection (holding a button NEVER counts) */
    newly = in->btns_now & (~st->prev_btns);
    st->prev_btns = in->btns_now;

    if ((newly & FOLLOW_R132_BTN_VANISH) != 0u) {
        st->buf_act   = FOLLOW_R132_ACT_VANISH;
        st->buf_ticks = c.input_buffer_ticks;
    } else if ((newly & FOLLOW_R132_BTN_CHASE) != 0u) {
        st->buf_act   = FOLLOW_R132_ACT_CHASE;
        st->buf_ticks = c.input_buffer_ticks;
    } else if (st->buf_ticks > 0) {
        st->buf_ticks--;
        if (st->buf_ticks == 0) st->buf_act = FOLLOW_R132_ACT_NONE;
    }

    /* Hard abort on death, hitstun, or 3rd-party interference */
    if (in->self_dead || in->rival_dead || in->interrupted || in->third_party_interfered) {
        st->pending_ki_cost = 0;
        st->ki_charged      = 0;
        st->active_act      = FOLLOW_R132_ACT_NONE;
        st->buf_act         = FOLLOW_R132_ACT_NONE;
        st->buf_ticks       = 0;
        if (in->third_party_interfered && !in->self_dead && !in->rival_dead) {
            st->phase       = FOLLOW_R132_ST_COOLDOWN;
            st->phase_ticks = c.cooldown_ticks;
        } else {
            st->phase       = FOLLOW_R132_ST_NONE;
            st->phase_ticks = 0;
        }
        return out;
    }

    /* Event opens window if idle and under anti-infinite cap */
    if (in->evt != FOLLOW_R132_EVT_NONE && st->phase == FOLLOW_R132_ST_NONE) {
        int max_cap = follow_r132_clamp(c.max_per_combo, 1, FOLLOW_R132_MAX_PER_COMBO);
        if (st->combo_uses < max_cap) {
            st->phase       = FOLLOW_R132_ST_WINDOW;
            st->phase_ticks = c.window_ticks;
        }
    }

    if (st->phase == FOLLOW_R132_ST_WINDOW) {
        want = st->buf_act;
        if (want != FOLLOW_R132_ACT_NONE && follow_r132_can_start_act(&c, st, in, want)) {
            int idx = follow_r132_clamp(st->combo_uses, 0, 1);
            st->phase           = FOLLOW_R132_ST_PENDING;
            st->active_act      = want;
            st->pending_ki_cost = follow_r132_act_cost(&c, want, st->combo_uses);
            st->ki_charged      = 0;
            st->dmg_q8          = c.dmg_scale_q8[idx];
            st->phase_ticks     = 6; /* Max 6 ticks to confirm before auto-cancel */
            st->buf_act         = FOLLOW_R132_ACT_NONE;
            st->buf_ticks       = 0;
            out.req_act         = want;
            out.pending_ki      = st->pending_ki_cost;
            out.dmg_q8          = st->dmg_q8;
            return out;
        }
        if (st->phase_ticks > 0) st->phase_ticks--;
        if (st->phase_ticks <= 0) st->phase = FOLLOW_R132_ST_NONE;
        return out;
    }

    if (st->phase == FOLLOW_R132_ST_PENDING) {
        if (st->phase_ticks > 0) st->phase_ticks--;
        if (st->phase_ticks <= 0) {
            follow_r132_cancel(st, &c);
            return out;
        }
        out.req_act    = st->active_act;
        out.pending_ki = st->pending_ki_cost;
        out.dmg_q8     = st->dmg_q8;
        return out;
    }

    if (st->phase == FOLLOW_R132_ST_ACTIVE) {
        st->phase_ticks++;
        out.dmg_q8 = st->dmg_q8;
        if (st->active_act == FOLLOW_R132_ACT_CHASE) {
            out.defend_type = FOLLOW_R132_DEF_AIR_RECOV;
            if (st->phase_ticks >= c.def_chase_start &&
                st->phase_ticks < c.def_chase_start + c.def_chase_len) {
                out.defend_open = 1;
            }
        } else if (st->active_act == FOLLOW_R132_ACT_VANISH) {
            out.defend_type = FOLLOW_R132_DEF_VANISH_ZCT;
            if (st->phase_ticks >= c.def_vanish_start &&
                st->phase_ticks < c.def_vanish_start + c.def_vanish_len) {
                out.defend_open = 1;
            }
        }
        if (st->phase_ticks >= c.active_ticks) {
            st->phase       = FOLLOW_R132_ST_COOLDOWN;
            st->phase_ticks = c.cooldown_ticks;
            st->active_act  = FOLLOW_R132_ACT_NONE;
            st->ki_charged  = 0;
        }
        return out;
    }

    if (st->phase == FOLLOW_R132_ST_COOLDOWN) {
        if (st->phase_ticks > 0) st->phase_ticks--;
        if (st->phase_ticks <= 0) st->phase = FOLLOW_R132_ST_NONE;
    }
    return out;
}

/* CPU decision: never spends reserved Ultimate ki; varies chase vs vanish */
static inline FollowR132Act follow_r132_cpu_decide(FollowR132State *st,
                                                   const FollowR132Cfg *cfg,
                                                   int diff_1_5,
                                                   int own_ki,
                                                   int ult_reserve_ki,
                                                   int own_hp_pct,
                                                   int rival_hp_pct,
                                                   int near_wall,
                                                   int dist_q8,
                                                   int roll_0_99) {
    static const int k_prob[5] = { 15, 32, 52, 68, 82 };
    FollowR132Cfg c;
    int d;
    int spendable;
    int prob;
    int can_c;
    int can_v;
    int c_cost;
    int v_cost;
    int r;
    int vanish_pct;
    FollowR132Act pick;

    if (!st || st->phase != FOLLOW_R132_ST_WINDOW) return FOLLOW_R132_ACT_NONE;
    c = cfg ? *cfg : follow_r132_cfg_default();
    d = follow_r132_clamp(diff_1_5, 1, 5);
    if (d <= 2 && st->combo_uses >= 1) return FOLLOW_R132_ACT_NONE;
    if (st->combo_uses >= follow_r132_clamp(c.max_per_combo, 1, FOLLOW_R132_MAX_PER_COMBO)) {
        return FOLLOW_R132_ACT_NONE;
    }

    spendable = own_ki - ((ult_reserve_ki > 0) ? ult_reserve_ki : 0);
    if (spendable <= 0) return FOLLOW_R132_ACT_NONE;

    prob = k_prob[d - 1];
    if (rival_hp_pct > 0 && rival_hp_pct <= 25) prob += 15; /* Press for KO */
    if (own_hp_pct > 0 && own_hp_pct <= 25)     prob -= 10; /* Conserve ki */
    if (st->combo_uses >= 1)                    prob -= 22;
    if (st->fight_uses >= 4)                    prob -= 10; /* Variety over fight */
    prob = follow_r132_clamp(prob, 5, 92);

    r = follow_r132_clamp(roll_0_99, 0, 99);
    if (r >= prob) return FOLLOW_R132_ACT_NONE;

    c_cost = follow_r132_act_cost(&c, FOLLOW_R132_ACT_CHASE, st->combo_uses);
    v_cost = follow_r132_act_cost(&c, FOLLOW_R132_ACT_VANISH, st->combo_uses);
    can_c = (spendable >= c_cost && dist_q8 >= 0 && dist_q8 <= c.max_chase_dist_q8) ? 1 : 0;
    can_v = (d >= 2 && spendable >= v_cost && dist_q8 >= 0 && dist_q8 <= c.max_vanish_dist_q8) ? 1 : 0;

    if (!can_c && !can_v) return FOLLOW_R132_ACT_NONE;
    if (can_c && !can_v)  pick = FOLLOW_R132_ACT_CHASE;
    else if (!can_c)      pick = FOLLOW_R132_ACT_VANISH;
    else {
        vanish_pct = near_wall ? 65 : 42;
        if (st->last_cpu_act == FOLLOW_R132_ACT_VANISH) vanish_pct -= 20;
        if (st->last_cpu_act == FOLLOW_R132_ACT_CHASE)  vanish_pct += 20;
        pick = (((r * 13 + st->fight_uses * 7) % 100) < vanish_pct)
               ? FOLLOW_R132_ACT_VANISH : FOLLOW_R132_ACT_CHASE;
    }
    st->last_cpu_act = (int)pick;
    return pick;
}

#endif /* FOLLOW_R132_H */

