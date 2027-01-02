/*
 * ai_r118.h - Round 118: reading by type and family with slow forgetting, a punish window after a
 * blocked string (with a human reaction delay), five new punish windows, and the step-vs-step matrix
 * with draws as half a point.
 * Base code: Neon. Numbers: Gemini's round-118 design ([DECISION] list). One change from that design:
 * the family adds to the type (type + family/2) instead of max(type, 0.75 x family), because with
 * max() a fight with 4 repeats of one type never reaches x2 and Gemini's own target (2.5-4 x2 reads
 * per fight on step 5) cannot be met.
 * Pure C99: static inline, integers / Q8 (256 = 1.0), no <string.h>, no float/double, no malloc,
 * no rand(), one loop variable per function (ptr32 translator).
 */
#ifndef AI_R118_H
#define AI_R118_H

#include <stdint.h>
#include <stdio.h>

/* ---------------------------------------------------------------------------------------------
 * Tunables (index 0..4 = step 1..5)
 * --------------------------------------------------------------------------------------------- */
#define AI_R118_Q8_ONE            256
#define AI_R118_TYPE_COUNT        16
#define AI_R118_FAM_COUNT         5
#define AI_R118_READ_CAP_Q8       5120   /* internal cap of a type and of a family */
#define AI_R118_EFF_REPS_CAP_Q8   2304   /* 9 effective repeats = the top of the r117 curve */
#define AI_R118_TYPE_ADD_Q8       256    /* Gemini: +1 repeat to the exact type */
#define AI_R118_FAM_ADD_Q8        128    /* Gemini: +0.5 repeat to its family */
#define AI_R118_FAM_SHARE         128    /* what the family adds to the type when defending (128/256 = 50 %) */

#define AI_R118_BLOCK_MEM         18     /* Gemini: a blocked hit in the last 18 ticks */
#define AI_R118_BLOCK_MAX_DIST    (16 * AI_R118_Q8_ONE) /* Gemini: distance <= 16 */
#define AI_R118_CHAIN_BONUS_BASE  2
#define AI_R118_CHAIN_BONUS_STEP  5
#define AI_R118_CHAIN_BONUS_CAP   15

#define AI_R118_MATRIX_MIN_FIGHTS 20
#define AI_R118_MATRIX_MAX_ENTRY  100000000

static const int AI_R118_OTHER_PEN[5]    = {  64,  48,  32,  24,  16 }; /* Gemini A1 */
static const int AI_R118_GRACE[5]        = {  90, 180, 300, 450, 600 }; /* 3/6/10/15/20 s */
static const int AI_R118_FORGET_EVERY[5] = {   2,   3,   4,   6,   8 }; /* -1 Q8 every N ticks */
static const int AI_R118_WIN_LEN[5]      = {  24,  24,  24,  24,  24 }; /* Gemini A2: 0.8 s */
static const int AI_R118_REACT[5]        = {   8,   6,   5,   3,   2 }; /* Gemini A2: human floor */
static const int AI_R118_TRY_PCT[5]      = {  15,  30,  50,  65,  80 };

/* "good" bands x1000 by step difference 0..+4 (Gemini A3) */
static const int AI_R118_VERDICT_LO[5]   = { 450, 580, 680, 780, 880 };
static const int AI_R118_VERDICT_HI[5]   = { 550, 640, 760, 860, 940 };

/* Five new punish windows (Gemini A2). kind = the ct_open_window kind the runtime uses. */
#define AI_R118_PW_KI_END     9   /* the rival's ki volley ends */
#define AI_R118_PW_VANISH    10   /* the rival's vanish did not connect within 12 ticks */
#define AI_R118_PW_DD_STOP   11   /* the rival's dragon dash stops next to us */
#define AI_R118_PW_LANDING   12   /* the rival lands after a long fall */
#define AI_R118_PW_CHARGE    13   /* the first ticks of a slow Blast 2 / Ultimate */
typedef struct { int kind, max_dist, len; } AiR118PunishWin;
static const AiR118PunishWin AI_R118_PW[5] = {
    { AI_R118_PW_KI_END,  25, 24 },
    { AI_R118_PW_VANISH,  99, 18 },
    { AI_R118_PW_DD_STOP, 14, 18 },
    { AI_R118_PW_LANDING, 18, 20 },
    { AI_R118_PW_CHARGE,  99, 22 },
};
#define AI_R118_VANISH_MISS_TICKS 12

/* ---------------------------------------------------------------------------------------------
 * 0. Helpers
 * --------------------------------------------------------------------------------------------- */
static inline void ai_r118_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r118_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* Window data for one of the five new kinds; NULL for any other kind. */
static inline const AiR118PunishWin *ai_r118_punish_win(int kind) {
    int i;
    for (i = 0; i < 5; i++) if (AI_R118_PW[i].kind == kind) return &AI_R118_PW[i];
    return NULL;
}

/* ---------------------------------------------------------------------------------------------
 * 1. Reading by type and family
 * --------------------------------------------------------------------------------------------- */
static inline int ai_r118_family(int type) {
    /* the 16 opening slots of ai_r111_on_rival_action: 0..7 melee pairs, 8 grab / throw, 9 rush step,
       10..13 technique (by id & 3), 14 dragon dash, 15 ki volley */
    if (type >= 0 && type <= 7) return 0;    /* melee */
    if (type >= 10 && type <= 13) return 1;  /* technique */
    if (type == 9 || type == 14) return 2;   /* rush / dash */
    if (type == 8) return 3;                 /* grab */
    if (type == 15) return 4;                /* ki */
    return -1;
}

typedef struct {
    uint16_t type_q8[AI_R118_TYPE_COUNT];
    uint16_t fam_q8[AI_R118_FAM_COUNT];
    uint16_t openings_since[AI_R118_TYPE_COUNT];
    uint16_t ticks_since[AI_R118_TYPE_COUNT];
    uint16_t fam_ticks_since[AI_R118_FAM_COUNT];
} AiR118Read;

static inline void ai_r118_read_reset(AiR118Read *st) {
    ai_r118_zero(st, (int)sizeof(*st));
}

static inline void ai_r118_read_seen(AiR118Read *st, int type, int step) {
    int i;
    int s;
    int pen;
    int fam;
    int v;
    if (!st || type < 0 || type >= AI_R118_TYPE_COUNT) return;
    s = ai_r118_clamp(step, 1, 5);
    pen = AI_R118_OTHER_PEN[s - 1];

    v = (int)st->type_q8[type] + AI_R118_TYPE_ADD_Q8;
    if (v > AI_R118_READ_CAP_Q8) v = AI_R118_READ_CAP_Q8;
    st->type_q8[type] = (uint16_t)v;

    fam = ai_r118_family(type);
    if (fam >= 0) {
        v = (int)st->fam_q8[fam] + AI_R118_FAM_ADD_Q8;
        if (v > AI_R118_READ_CAP_Q8) v = AI_R118_READ_CAP_Q8;
        st->fam_q8[fam] = (uint16_t)v;
        st->fam_ticks_since[fam] = 0u;
    }

    for (i = 0; i < AI_R118_TYPE_COUNT; i++) {
        if (i == type) {
            st->openings_since[i] = 0u;
            st->ticks_since[i] = 0u;
        } else {
            st->type_q8[i] = ((int)st->type_q8[i] > pen) ? (uint16_t)((int)st->type_q8[i] - pen) : 0u;
            if (st->openings_since[i] < 60000u) st->openings_since[i]++;
        }
    }
}

/* Every tick: after the grace, -1 Q8 every N ticks; the family forgets at half that speed. */
static inline void ai_r118_read_tick(AiR118Read *st, int step) {
    int i;
    int s;
    int grace;
    int every;
    int fam_every;
    if (!st) return;
    s = ai_r118_clamp(step, 1, 5);
    grace = AI_R118_GRACE[s - 1];
    every = AI_R118_FORGET_EVERY[s - 1];
    if (every < 1) every = 1;
    fam_every = every * 2;

    for (i = 0; i < AI_R118_TYPE_COUNT; i++) {
        if (st->ticks_since[i] < 60000u) st->ticks_since[i]++;
        if (st->type_q8[i] > 0u && (int)st->ticks_since[i] > grace &&
            (((int)st->ticks_since[i] - grace) % every) == 0) st->type_q8[i]--;
    }
    for (i = 0; i < AI_R118_FAM_COUNT; i++) {
        if (st->fam_ticks_since[i] < 60000u) st->fam_ticks_since[i]++;
        if (st->fam_q8[i] > 0u && (int)st->fam_ticks_since[i] > grace &&
            (((int)st->fam_ticks_since[i] - grace) % fam_every) == 0) st->fam_q8[i]--;
    }
}

/* Effective repeats for the r117 curve: type + family x 50 %, at most 9 repeats. */
static inline int ai_r118_read_reps_q8(const AiR118Read *st, int type) {
    int fam;
    int total;
    if (!st || type < 0 || type >= AI_R118_TYPE_COUNT) return 0;
    total = (int)st->type_q8[type];
    fam = ai_r118_family(type);
    if (fam >= 0) total += ((int)st->fam_q8[fam] * AI_R118_FAM_SHARE) / AI_R118_Q8_ONE;
    return ai_r118_clamp(total, 0, AI_R118_EFF_REPS_CAP_Q8);
}

/* ---------------------------------------------------------------------------------------------
 * 2. Punish window after a blocked string
 * --------------------------------------------------------------------------------------------- */
typedef struct {
    uint16_t ticks_since_block;
    uint8_t  has_block;
    uint8_t  prev_blocked;
    uint8_t  chain_blocked;
    uint8_t  last_chain;
    uint8_t  pending;
    uint8_t  react_left;
    uint8_t  win_ticks_left;
    uint8_t  locked;
} AiR118BlockStr;

static inline void ai_r118_block_reset(AiR118BlockStr *st) {
    ai_r118_zero(st, (int)sizeof(*st));
}

static inline int ai_r118_block_open_now(AiR118BlockStr *st, int s) {
    st->pending = 0u;
    st->react_left = 0u;
    st->last_chain = st->chain_blocked;
    st->chain_blocked = 0u;
    st->has_block = 0u;
    st->locked = 1u;
    st->win_ticks_left = (uint8_t)AI_R118_WIN_LEN[s - 1];
    return 1;
}

/* Call every tick. Returns 1 on the tick the window opens (after AI_R118_REACT[step]); the window
   lasts win_ticks_left ticks and last_chain says how many hits of the string we blocked. */
static inline int ai_r118_block_tick(AiR118BlockStr *st, int rival_attacking, int rival_technique,
                                     int we_guard_or_recoil, int we_hitstun, int dist_q8, int step) {
    int s;
    if (!st) return 0;
    s = ai_r118_clamp(step, 1, 5);
    if (st->win_ticks_left > 0u) st->win_ticks_left--;

    if (we_hitstun) {
        st->has_block = 0u; st->prev_blocked = 0u; st->chain_blocked = 0u;
        st->pending = 0u; st->react_left = 0u; st->win_ticks_left = 0u;
        return 0;
    }

    if (rival_attacking || rival_technique) {
        st->locked = 0u; st->pending = 0u; st->react_left = 0u; st->win_ticks_left = 0u;
        if (rival_attacking && we_guard_or_recoil) {
            st->has_block = 1u;
            st->ticks_since_block = 0u;
            if (!st->prev_blocked && st->chain_blocked < 250u) st->chain_blocked++;
            st->prev_blocked = 1u;
        } else {
            st->prev_blocked = 0u;
            if (st->has_block && st->ticks_since_block < 60000u) st->ticks_since_block++;
        }
        return 0;
    }

    st->prev_blocked = 0u;
    if (st->has_block && st->ticks_since_block < 60000u) st->ticks_since_block++;

    if (st->pending) {
        if (dist_q8 < 0 || dist_q8 > AI_R118_BLOCK_MAX_DIST) { st->pending = 0u; st->react_left = 0u; return 0; }
        if (st->react_left > 0u) st->react_left--;
        if (st->react_left == 0u) return ai_r118_block_open_now(st, s);
        return 0;
    }

    if (!st->locked && st->has_block) {
        if ((int)st->ticks_since_block <= AI_R118_BLOCK_MEM) {
            if (dist_q8 >= 0 && dist_q8 <= AI_R118_BLOCK_MAX_DIST) {
                st->pending = 1u;
                st->react_left = (uint8_t)AI_R118_REACT[s - 1];
                if (st->react_left == 0u) return ai_r118_block_open_now(st, s);
            }
        } else {
            st->has_block = 0u;
            st->chain_blocked = 0u;
        }
    }
    return 0;
}

static inline int ai_r118_block_want(int step, int chain_blocked, int roll) {
    int s;
    int pct;
    int bonus;
    s = ai_r118_clamp(step, 1, 5);
    pct = AI_R118_TRY_PCT[s - 1];
    if (chain_blocked > AI_R118_CHAIN_BONUS_BASE) {
        bonus = (chain_blocked - AI_R118_CHAIN_BONUS_BASE) * AI_R118_CHAIN_BONUS_STEP;
        if (bonus > AI_R118_CHAIN_BONUS_CAP) bonus = AI_R118_CHAIN_BONUS_CAP;
        pct += bonus;
    }
    pct = ai_r118_clamp(pct, 0, 100);
    return (ai_r118_clamp(roll, 0, 99) < pct) ? 1 : 0;
}

/* Gemini A2: which punish to use. 0 = fastest blow, 1 = grab (rival guarding again within 6 ticks),
   2 = rush step-in (10 < dist <= 16). */
static inline int ai_r118_punish_choice(int dist_q8, int rival_reguard_ticks) {
    if (dist_q8 > 10 * AI_R118_Q8_ONE) return 2;
    if (rival_reguard_ticks >= 0 && rival_reguard_ticks <= 6) return 1;
    return 0;
}

/* ---------------------------------------------------------------------------------------------
 * 3. Step-vs-step matrix: win = 1, draw = 0.5, loss = 0 (crashes are left out by the caller;
 *    the official table is 1 v 1 only, Gemini A3)
 * --------------------------------------------------------------------------------------------- */
typedef struct {
    int wins[6][6];
    int losses[6][6];
    int draws[6][6];
} AiR118Matrix;

static inline void ai_r118_matrix_reset(AiR118Matrix *m) {
    ai_r118_zero(m, (int)sizeof(*m));
}

/* result: 1 A wins, 0 B wins, -1 draw */
static inline void ai_r118_matrix_add(AiR118Matrix *m, int a, int b, int result) {
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return;
    if (result == 1) {
        if (m->wins[a][b] < AI_R118_MATRIX_MAX_ENTRY) m->wins[a][b]++;
        if (a != b && m->losses[b][a] < AI_R118_MATRIX_MAX_ENTRY) m->losses[b][a]++;
    } else if (result == 0) {
        if (m->losses[a][b] < AI_R118_MATRIX_MAX_ENTRY) m->losses[a][b]++;
        if (a != b && m->wins[b][a] < AI_R118_MATRIX_MAX_ENTRY) m->wins[b][a]++;
    } else if (result == -1) {
        if (m->draws[a][b] < AI_R118_MATRIX_MAX_ENTRY) m->draws[a][b]++;
        if (a != b && m->draws[b][a] < AI_R118_MATRIX_MAX_ENTRY) m->draws[b][a]++;
    }
}

static inline int ai_r118_matrix_total(const AiR118Matrix *m, int a, int b) {
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return 0;
    return m->wins[a][b] + m->losses[a][b] + m->draws[a][b];
}

static inline int ai_r118_matrix_rate_raw(const AiR118Matrix *m, int hi, int lo) {
    long long w;
    long long l;
    long long d;
    long long tot;
    w = (long long)m->wins[hi][lo];
    l = (long long)m->losses[hi][lo];
    d = (long long)m->draws[hi][lo];
    tot = w + l + d;
    if (tot < (long long)AI_R118_MATRIX_MIN_FIGHTS) return -1;
    return ai_r118_clamp((int)(((w * 2LL + d) * 1000LL + tot) / (tot * 2LL)), 0, 1000);
}

/* (wins + draws/2) x 1000 / total; for a < b it is 1000 - rate(b, a); -1 under 20 fights. */
static inline int ai_r118_matrix_rate_x10(const AiR118Matrix *m, int a, int b) {
    int r;
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return -1;
    if (a < b) {
        r = ai_r118_matrix_rate_raw(m, b, a);
        return (r < 0) ? -1 : (1000 - r);
    }
    return ai_r118_matrix_rate_raw(m, a, b);
}

/* 0 no data, 1 good, 2 too even, 3 too crushing (or, for the same step, unbalanced) */
static inline int ai_r118_matrix_verdict(const AiR118Matrix *m, int a, int b) {
    int hi;
    int lo;
    int diff;
    int rate;
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return 0;
    hi = (a >= b) ? a : b;
    lo = (a >= b) ? b : a;
    rate = ai_r118_matrix_rate_x10(m, hi, lo);
    if (rate < 0) return 0;
    diff = hi - lo;
    if (diff == 0) return (rate >= AI_R118_VERDICT_LO[0] && rate <= AI_R118_VERDICT_HI[0]) ? 1 : 3;
    if (rate < AI_R118_VERDICT_LO[diff]) return 2;
    if (rate > AI_R118_VERDICT_HI[diff]) return 3;
    return 1;
}

static inline int ai_r118_matrix_to_line(const AiR118Matrix *m, int a, int b, char *buf, int cap) {
    int n;
    if (!m || !buf || cap <= 0 || a < 1 || a > 5 || b < 1 || b > 5) return 0;
    n = snprintf(buf, (size_t)cap, "%d %d %d %d %d", a, b, m->wins[a][b], m->losses[a][b], m->draws[a][b]);
    return (n > 0 && n < cap) ? n : 0;
}

/* in5 = { a, b, wins, losses, draws }; 1 if accepted */
static inline int ai_r118_matrix_from_ints(AiR118Matrix *m, const int in5[5]) {
    int a;
    int b;
    int w;
    int l;
    int d;
    if (!m || !in5) return 0;
    a = in5[0]; b = in5[1]; w = in5[2]; l = in5[3]; d = in5[4];
    if (a < 1 || a > 5 || b < 1 || b > 5) return 0;
    if (w < 0 || l < 0 || d < 0) return 0;
    if (w > AI_R118_MATRIX_MAX_ENTRY || l > AI_R118_MATRIX_MAX_ENTRY || d > AI_R118_MATRIX_MAX_ENTRY) return 0;
    m->wins[a][b] = w; m->losses[a][b] = l; m->draws[a][b] = d;
    if (a != b) { m->wins[b][a] = l; m->losses[b][a] = w; m->draws[b][a] = d; }
    return 1;
}

#endif /* AI_R118_H */
