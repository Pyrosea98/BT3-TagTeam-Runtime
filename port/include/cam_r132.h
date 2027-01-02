/*
 * cam_r132.h -- Round 132: spectator camera director (decision only, up to 10
 *               fighters, 30 ticks/s). Enforces min hold time, priority events,
 *               <= 1.5 s (45 ticks) focus on defeated fighters, and manual lock.
 *
 * Pure C99, static inline only, integer/Q8, no malloc, no <string.h>, no <time.h>,
 * no float/double, no rand(), single loop variable per function.
 */
#ifndef CAM_R132_H
#define CAM_R132_H

#include <stdint.h>

#define CAM_R132_HZ             30
#define CAM_R132_MAX_FIGHTERS   10
#define CAM_R132_DEAD_MAX_TICKS 45  /* 1.5 s hard cap on defeated fighter */

/* Important event bitmask */
#define CAM_R132_EVT_NONE       0u
#define CAM_R132_EVT_NEAR_KO    (1u << 0)
#define CAM_R132_EVT_TRANSFORM  (1u << 1)
#define CAM_R132_EVT_ULTIMATE   (1u << 2)
#define CAM_R132_EVT_CLASH      (1u << 3)

typedef enum {
    CAM_R132_SHOT_CLOSE = 0,
    CAM_R132_SHOT_PAIR  = 1,
    CAM_R132_SHOT_WIDE  = 2
} CamR132Shot;

typedef enum {
    CAM_R132_TR_HOLD = 0,
    CAM_R132_TR_MOVE = 1,
    CAM_R132_TR_CUT  = 2
} CamR132Trans;

typedef struct {
    int      active;         /* 1 if slot is a fighter in this match */
    int      alive;          /* 1 if alive, 0 if defeated */
    int      hp_pct;         /* 0..100 */
    int      rival_idx;      /* 0..count-1 or -1 */
    int      dist_q8;        /* Distance to rival in Q8 */
    uint32_t event_flags;    /* CAM_R132_EVT_* */
    int      recent_dmg_pct; /* 0..100 recent burst damage dealt/taken */
} CamR132Fighter;

typedef struct {
    int min_hold_ticks;    /* Default 60 (2.0 s) normal minimum shot time */
    int min_urgent_ticks;  /* Default 15 (0.5 s) floor for urgent cut */
    int switch_margin;     /* Hysteresis score margin (default 120) */
    int pair_max_dist_q8;  /* <= 30u (7680 Q8) -> PAIR shot; else WIDE */
    int max_dead_ticks;    /* Hard cap <= 45 ticks (1.5 s) */
} CamR132Cfg;

typedef struct {
    int primary;
    int secondary;
    int hold_ticks;
    int manual_lock;       /* 1 if user locked a fighter */
    int manual_idx;        /* 0..9 */
    int dead_ticks[CAM_R132_MAX_FIGHTERS];
} CamR132State;

typedef struct {
    int          primary;       /* 0..count-1 or -1 */
    int          secondary;     /* 0..count-1 or -1 */
    CamR132Shot  shot;
    CamR132Trans transition;
    int          locked_manual;
} CamR132Out;

static inline void cam_r132_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int cam_r132_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline CamR132Cfg cam_r132_cfg_default(void) {
    CamR132Cfg c;
    c.min_hold_ticks   = 60;
    c.min_urgent_ticks = 15;
    c.switch_margin    = 120;
    c.pair_max_dist_q8 = 30 * 256;
    c.max_dead_ticks   = CAM_R132_DEAD_MAX_TICKS;
    return c;
}

static inline void cam_r132_reset(CamR132State *st) {
    if (!st) return;
    cam_r132_zero(st, (int)sizeof(*st));
    st->primary    = -1;
    st->secondary  = -1;
    st->manual_idx = -1;
}

static inline void cam_r132_set_manual(CamR132State *st, int fighter_idx) {
    if (!st) return;
    if (fighter_idx >= 0 && fighter_idx < CAM_R132_MAX_FIGHTERS) {
        st->manual_lock = 1;
        st->manual_idx  = fighter_idx;
    } else {
        st->manual_lock = 0;
        st->manual_idx  = -1;
    }
}

static inline void cam_r132_set_auto(CamR132State *st) {
    if (!st) return;
    st->manual_lock = 0;
    st->manual_idx  = -1;
}

static inline int cam_r132_fighter_score(const CamR132Fighter *f, int dead_t, int max_dead) {
    int sc;
    int dmg;
    int hp;
    if (!f || !f->active) return -100000;
    if (!f->alive) {
        if (dead_t >= max_dead) return -50000; /* Expired defeated cap */
        return 40 - dead_t;                    /* Brief KO linger <= 1.5 s */
    }
    sc = 100;
    dmg = cam_r132_clamp(f->recent_dmg_pct, 0, 100);
    hp  = cam_r132_clamp(f->hp_pct, 0, 100);
    sc += dmg * 3;
    if (hp <= 20) sc += 50;
    if ((f->event_flags & CAM_R132_EVT_NEAR_KO)   != 0u) sc += 140;
    if ((f->event_flags & CAM_R132_EVT_TRANSFORM) != 0u) sc += 320;
    if ((f->event_flags & CAM_R132_EVT_ULTIMATE)  != 0u) sc += 420;
    if ((f->event_flags & CAM_R132_EVT_CLASH)     != 0u) sc += 500;
    return sc;
}

static inline int cam_r132_is_urgent(uint32_t flags) {
    return ((flags & (CAM_R132_EVT_CLASH | CAM_R132_EVT_ULTIMATE |
                      CAM_R132_EVT_TRANSFORM)) != 0u) ? 1 : 0;
}

static inline CamR132Out cam_r132_step(CamR132State *st,
                                       const CamR132Cfg *cfg,
                                       const CamR132Fighter *fighters,
                                       int count) {
    CamR132Out out;
    CamR132Cfg c;
    int i;
    int n;
    int max_dead;
    int best_idx;
    int best_score;
    int cur_valid;
    int cur_score;
    int cur_expired_dead;
    int next_p;
    int next_s;
    int urgent_new;

    out.primary       = -1;
    out.secondary     = -1;
    out.shot          = CAM_R132_SHOT_WIDE;
    out.transition    = CAM_R132_TR_HOLD;
    out.locked_manual = 0;

    if (!st || !fighters || count <= 0) return out;
    c = cfg ? *cfg : cam_r132_cfg_default();
    n = cam_r132_clamp(count, 0, CAM_R132_MAX_FIGHTERS);
    max_dead = cam_r132_clamp(c.max_dead_ticks, 1, CAM_R132_DEAD_MAX_TICKS);

    best_idx   = -1;
    best_score = -100000;
    for (i = 0; i < n; i++) {
        int sc;
        if (!fighters[i].active) {
            st->dead_ticks[i] = 0;
            continue;
        }
        if (fighters[i].alive) {
            st->dead_ticks[i] = 0;
        } else if (st->dead_ticks[i] < 100000) {
            st->dead_ticks[i]++;
        }
        sc = cam_r132_fighter_score(&fighters[i], st->dead_ticks[i], max_dead);
        if (sc > best_score) {
            best_score = sc;
            best_idx   = i;
        }
    }

    if (best_idx < 0) {
        st->primary   = -1;
        st->secondary = -1;
        return out;
    }

    /* Validate current primary */
    cur_valid = (st->primary >= 0 && st->primary < n && fighters[st->primary].active) ? 1 : 0;
    cur_expired_dead = (cur_valid && !fighters[st->primary].alive &&
                        st->dead_ticks[st->primary] >= max_dead) ? 1 : 0;

    /* Manual lock mode (releases automatically if locked fighter dead >= 1.5 s) */
    if (st->manual_lock) {
        int mi = st->manual_idx;
        int m_ok = (mi >= 0 && mi < n && fighters[mi].active &&
                    (fighters[mi].alive || st->dead_ticks[mi] < max_dead)) ? 1 : 0;
        if (m_ok) {
            next_p = mi;
            out.locked_manual = 1;
        } else {
            st->manual_lock = 0;
            st->manual_idx  = -1;
            next_p = best_idx;
        }
    } else if (!cur_valid || cur_expired_dead) {
        next_p = best_idx;
    } else {
        cur_score  = cam_r132_fighter_score(&fighters[st->primary],
                                            st->dead_ticks[st->primary], max_dead);
        urgent_new = (best_idx != st->primary && cam_r132_is_urgent(fighters[best_idx].event_flags)) ? 1 : 0;

        if (best_idx == st->primary) {
            next_p = st->primary;
        } else if (urgent_new && st->hold_ticks >= c.min_urgent_ticks &&
                   best_score > cur_score + 60) {
            next_p = best_idx;
        } else if (st->hold_ticks >= c.min_hold_ticks &&
                   best_score >= cur_score + c.switch_margin) {
            next_p = best_idx;
        } else {
            next_p = st->primary;
        }
    }

    /* Secondary subject: valid alive rival of primary */
    next_s = fighters[next_p].rival_idx;
    if (next_s < 0 || next_s >= n || next_s == next_p || !fighters[next_s].active ||
        (!fighters[next_s].alive && st->dead_ticks[next_s] >= max_dead)) {
        next_s = -1;
    }

    /* Transition choice */
    if (!cur_valid || next_p != st->primary) {
        if (!cur_valid || cam_r132_is_urgent(fighters[next_p].event_flags) || cur_expired_dead) {
            out.transition = CAM_R132_TR_CUT;
        } else {
            out.transition = CAM_R132_TR_MOVE;
        }
        st->hold_ticks = 0;
    } else {
        out.transition = CAM_R132_TR_HOLD;
        if (st->hold_ticks < 100000) st->hold_ticks++;
    }

    st->primary   = next_p;
    st->secondary = next_s;
    out.primary   = next_p;
    out.secondary = next_s;

    /* Shot framing */
    if ((fighters[next_p].event_flags & CAM_R132_EVT_TRANSFORM) != 0u) {
        out.shot = CAM_R132_SHOT_CLOSE;
    } else if ((fighters[next_p].event_flags & CAM_R132_EVT_CLASH) != 0u && next_s >= 0) {
        out.shot = CAM_R132_SHOT_PAIR;
    } else if ((fighters[next_p].event_flags & CAM_R132_EVT_ULTIMATE) != 0u) {
        out.shot = (next_s >= 0 && fighters[next_p].dist_q8 <= c.pair_max_dist_q8)
                   ? CAM_R132_SHOT_PAIR : CAM_R132_SHOT_CLOSE;
    } else if (next_s >= 0 && fighters[next_p].dist_q8 >= 0 &&
               fighters[next_p].dist_q8 <= c.pair_max_dist_q8) {
        out.shot = CAM_R132_SHOT_PAIR;
    } else if (next_s >= 0) {
        out.shot = CAM_R132_SHOT_WIDE;
    } else {
        out.shot = CAM_R132_SHOT_CLOSE;
    }

    return out;
}

#endif /* CAM_R132_H */

