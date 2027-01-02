/*
 * mech_r127.h -- Round 127: 825 / 826 start with nothing adapted and learn the rival as they fight (30 ticks/s).
 *   - The power is his own number, not a share of the rival worked out again every frame. It only goes up by learning.
 *   - Each rival has his own record: the first hit given or taken wakes it (at least 15 % of the rival), then hits and
 *     fighting time fill the bar and take him to the next step (15, 35, 55, 80, 100, 120, 150 %; Serious up to 190 %).
 *   - A rival's NEW form at +20 % power or more puts the bar at 0 and asleep until the first hit against that form; the
 *     power he had stays. A form already seen does not, nor does a power-up inside the same form (Kaioken x2 and the
 *     like): the reference follows that one at about 3 % a second.
 *   - What he fights with goes up smoothly (no jump on waking, on Serious or on a change of target), and never above the
 *     top of his ladder against the strongest living rival.
 *   - Many hits at once do not teach more than 100 per mille a second (beams of many hits, several rivals at once).
 * Pure C99, integer arithmetic, no heap, no <string.h>, no float, no rand(). Tested in port/tests/r127/test_mech_r127.c.
 */
#ifndef MECH_R127_H
#define MECH_R127_H

#include "mech_r124_wheel.h"

#define MECH_R127_RIVALS        16
#define MECH_R127_SEEN          8
#define MECH_R127_TOUCH_PM      150   /* the first hit: at least this much of the rival */
#define MECH_R127_NEWFORM_PCT   120
#define MECH_R127_RATE_FIGHT    28    /* per mille a second while hits are being traded */
#define MECH_R127_RATE_IDLE     8     /* ... and when 6 s went by without one */
#define MECH_R127_FIGHT_TICKS   180
#define MECH_R127_HIT_CAP       100   /* per mille a second from hits */
#define MECH_R127_RESET_BONUS   20    /* % faster per new form already faced, up to three */
#define MECH_R127_LADDER_N      7
#define MECH_R127_LADDER_SER_N  8
#define MECH_R127_UP_TAU        90
#define MECH_R127_DOWN_TAU      30
static const int MECH_R127_LADDER[MECH_R127_LADDER_SER_N] = { 150, 350, 550, 800, 1000, 1200, 1500, 1900 };

typedef struct {
    long long ref;             /* the power of the rival he measures himself by */
    int chara;                 /* the form in front, +1 (0: not met) */
    int seen[MECH_R127_SEEN];  /* forms faced, +1 */
    int seen_n;
    int awake;
    int fill_pm;               /* 0..1000: the bar */
    int goal_pm;               /* where the bar takes him, per mille of ref */
    int hit_at;
} MechR127Rival;

typedef struct {
    long long level;           /* what he has learnt to match, in power */
    long long shown;           /* what he fights with now */
    MechR127Rival r[MECH_R127_RIVALS];
    int resets;
    int t;
    int acc;
    int win_at;
    int win_used;
} MechR127Sai;

static inline void mech_r127_reset(MechR127Sai *st) { mech_r124_zero(st, (int)sizeof(*st)); }

static inline long long mech_r127_mul_pm(long long v, int pm) {
    long long q, r;
    if (v <= 0LL || pm <= 0) return 0LL;
    q = v / 1000LL;
    r = (v % 1000LL) * (long long)pm / 1000LL;
    if (q > (MECH_R124_POW_MAX - r) / (long long)pm) return MECH_R124_POW_MAX;
    return q * (long long)pm + r;
}

/* v as per mille of ref, at most 9999. */
static inline int mech_r127_ratio_pm(long long v, long long ref) {
    long long r;
    if (v <= 0LL || ref <= 0LL) return 0;
    if (v / 10LL >= ref) return 9999;
    r = v > MECH_R124_POW_MAX / 1000LL ? v / (ref / 1000LL > 0LL ? ref / 1000LL : 1LL) : v * 1000LL / ref;
    return r > 9999LL ? 9999 : (int)r;
}

static inline int mech_r127_top_pm(int serious) {
    return MECH_R127_LADDER[(serious ? MECH_R127_LADDER_SER_N : MECH_R127_LADDER_N) - 1];
}

/* The next step of the ladder worth a whole bar from this ratio. */
static inline int mech_r127_next_goal(int ratio_pm, int serious) {
    int i, n;
    n = serious ? MECH_R127_LADDER_SER_N : MECH_R127_LADDER_N;
    for (i = 0; i < n; i++) if (MECH_R127_LADDER[i] >= ratio_pm + 30) return MECH_R127_LADDER[i];
    return MECH_R127_LADDER[n - 1];
}

/* The rival as he stands now. Returns 1 when a new, stronger form put the bar at 0. */
static inline int mech_r127_see(MechR127Sai *st, int k, int chara, long long live) {
    MechR127Rival *r;
    int i, known, reset;
    long long up;
    if (!st || k < 0 || k >= MECH_R127_RIVALS || live <= 0LL || chara < 0) return 0;
    r = &st->r[k];
    if (r->chara == chara + 1) {
        if (live < r->ref) r->ref = live;
        else if (live > r->ref) {
            up = r->ref / 1000LL + 1LL;
            r->ref = (live - r->ref <= up) ? live : r->ref + up;
        }
        return 0;
    }
    known = 0;
    for (i = 0; i < r->seen_n; i++) if (r->seen[i] == chara + 1) known = 1;
    reset = 0;
    if (!known) {
        if (r->seen_n < MECH_R127_SEEN) r->seen[r->seen_n++] = chara + 1;
        if (r->awake && live >= mech_r124_mul_pct_ll(r->ref, MECH_R127_NEWFORM_PCT)) {
            r->awake = 0;
            r->fill_pm = 0;
            r->goal_pm = 0;
            if (st->resets < 100) st->resets++;
            reset = 1;
        }
    }
    r->chara = chara + 1;
    r->ref = live;
    return reset;
}

static inline void mech_r127_grow(MechR127Sai *st, MechR127Rival *r, int d, int serious) {
    long long goal, diff;
    int left, ratio;
    if (d <= 0 || r->ref <= 0LL) return;
    ratio = mech_r127_ratio_pm(st->level, r->ref);
    if (r->goal_pm <= 0 || (ratio >= r->goal_pm && r->goal_pm < mech_r127_top_pm(serious)))
        r->goal_pm = mech_r127_next_goal(ratio, serious);
    left = 1000 - r->fill_pm;
    if (left <= 0) return;
    if (d > left) d = left;
    goal = mech_r127_mul_pm(r->ref, r->goal_pm);
    diff = goal - st->level;
    if (diff > 0LL) st->level += diff / left * d + diff % left * d / left;
    r->fill_pm += d;
}

static inline int mech_r127_pace(const MechR127Sai *st, int step, int hp_pct) {
    step = step * (100 + MECH_R127_RESET_BONUS * mech_r124_clamp(st->resets, 0, 3)) / 100;
    if (hp_pct >= 0 && hp_pct < 50) step = step * 3 / 2;
    return step;
}

/* A hit given or taken against rival k. Returns 1 when it wakes the record. */
static inline int mech_r127_hit(MechR127Sai *st, int k, long long own, int step_pm, int serious, int hp_pct) {
    MechR127Rival *r;
    long long touch;
    int step;
    if (!st || k < 0 || k >= MECH_R127_RIVALS) return 0;
    r = &st->r[k];
    if (r->ref <= 0LL) return 0;
    if (own > st->level) st->level = own;
    r->hit_at = st->t;
    if (!r->awake) {
        r->awake = 1;
        r->fill_pm = 0;
        touch = mech_r127_mul_pm(r->ref, MECH_R127_TOUCH_PM);
        if (touch > st->level) st->level = touch;
        r->goal_pm = mech_r127_next_goal(mech_r127_ratio_pm(st->level, r->ref), serious);
        return 1;
    }
    if (st->t - st->win_at >= 30 || st->t < st->win_at) { st->win_at = st->t; st->win_used = 0; }
    step = mech_r127_pace(st, step_pm, hp_pct);
    if (step > MECH_R127_HIT_CAP - st->win_used) step = MECH_R127_HIT_CAP - st->win_used;
    if (step <= 0) return 0;
    st->win_used += step;
    mech_r127_grow(st, r, step, serious);
    return 0;
}

/* One tick against rival k (the one in front). */
static inline void mech_r127_tick(MechR127Sai *st, int k, long long own, int serious, int hp_pct) {
    MechR127Rival *r;
    int rate, d;
    if (!st) return;
    if (st->t < 1000000000) st->t++;
    if (own > st->level) st->level = own;
    if (k < 0 || k >= MECH_R127_RIVALS) return;
    r = &st->r[k];
    if (!r->awake) return;
    rate = st->t - r->hit_at <= MECH_R127_FIGHT_TICKS ? MECH_R127_RATE_FIGHT : MECH_R127_RATE_IDLE;
    st->acc += mech_r127_pace(st, rate, hp_pct);
    d = st->acc / 30;
    st->acc -= d * 30;
    mech_r127_grow(st, r, d, serious);
}

/* The wheel turned: a new bar towards the next step. */
static inline void mech_r127_turned(MechR127Sai *st, int k, int serious) {
    MechR127Rival *r;
    if (!st || k < 0 || k >= MECH_R127_RIVALS) return;
    r = &st->r[k];
    r->fill_pm = 0;
    r->goal_pm = mech_r127_next_goal(mech_r127_ratio_pm(st->level, r->ref), serious);
}

/* What he should be fighting with: what he learnt, his own at least, the ladder's top over the strongest at most. */
static inline long long mech_r127_target(const MechR127Sai *st, long long own, long long strongest, int serious) {
    long long v, top;
    v = st ? st->level : 0LL;
    if (strongest > 0LL) {
        top = mech_r127_mul_pm(strongest, mech_r127_top_pm(serious));
        if (v > top) v = top;
    }
    return v > own ? v : own;
}

/* One tick of a value going smoothly to its target (0: it starts there). */
static inline long long mech_r127_smooth(long long cur, long long target, int up_tau, int down_tau) {
    long long d;
    if (cur <= 0LL || up_tau < 1 || down_tau < 1) return target;
    if (target > cur) { d = (target - cur) / up_tau; return cur + (d > 0LL ? d : 1LL); }
    if (target < cur) { d = (cur - target) / down_tau; return cur - (d > 0LL ? d : 1LL); }
    return cur;
}

#endif /* MECH_R127_H */
