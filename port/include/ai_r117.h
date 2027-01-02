/*
 * ai_r117.h - Round 117 of the CPU AI (Neon's header, 30 ticks = 1 s).
 * Pure C99, static inline only, integers / Q8 (256 = 1.0), no <string.h>, no float/double, no malloc, no rand().
 * 1. the read curve rescaled to openings (one per rival combo since round 111: 20 repeats were never reached);
 * 2. a book per rival kept between fights (seeded at the start, never to the top without this fight confirming);
 * 3. punishing an opening by recovery and distance, with hit-confirm and learning what fails;
 * 4. the game's difficulty decides the step; 5. step against step matrix for CPU vs CPU nights;
 * bonus: a WrapAngle that would turn over 4096 times (a hang seen on 2026-12-22).
 */
#ifndef AI_R117_H
#define AI_R117_H

#include <stdint.h>
#include <stdio.h>

#define AI_R117_Q8_ONE          256
#define AI_R117_ACTION_SLOTS    16
#define AI_R117_PUNISH_ACTS     7      /* 0..6 */
#define AI_R117_BOOK_MAX_Q8     20480  /* ~80 openings with decay */
#define AI_R117_BOOK_MAX_FIGHTS 60000
#define AI_R117_FORGET_GRACE    90     /* 3 s before forgetting starts */

static inline void ai_r117_zero(void *p, int n) {
    unsigned char *b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (int i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r117_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* ---------------- 1. read curve for openings (1 repeat = 256 Q8 = 1 opening) ---------------- */
static inline int ai_r117_guard_cap_q8(int step, int defensive) {
    static const int k_caps[5] = { 256, 512, 640, 768, 1024 };
    int s = ai_r117_clamp(step, 1, 5);
    return k_caps[s - 1] + (defensive ? AI_R117_Q8_ONE : 0);
}

/* 0->x1.00, 1->300, 2->360, 3->432, 4->512 (x2), 5->608, 6->720, 7->848, 8->960, 9->1024 (x4).
   Monotone, never under 256, within cap_q8 (under 256: 256). */
static inline int ai_r117_guard_mul_q8(int reps_q8, int defensive, int cap_q8) {
    static const int k_curve[10] = { 256, 300, 360, 432, 512, 608, 720, 848, 960, 1024 };
    int hi = (cap_q8 < AI_R117_Q8_ONE) ? AI_R117_Q8_ONE : cap_q8;
    int r = (reps_q8 <= 0) ? 0 : (reps_q8 >= 2304 ? 2304 : reps_q8);
    int idx = r >> 8;
    int raw;
    if (idx >= 9) {
        raw = k_curve[9];
    } else {
        int frac = r & 255;
        int dy = k_curve[idx + 1] - k_curve[idx];
        raw = k_curve[idx] + ((dy * frac + 128) >> 8);
    }
    if (defensive) raw += AI_R117_Q8_ONE;
    return ai_r117_clamp(raw, AI_R117_Q8_ONE, hi);
}

/* Slow forgetting by time (a query on ticks_since, not applied every tick): 3 s grace, then 1 Q8 every 2 ticks. */
static inline int ai_r117_forget_q8(int reps_q8, int ticks_since) {
    if (reps_q8 <= 0) return 0;
    if (ticks_since <= AI_R117_FORGET_GRACE) return reps_q8;
    long long extra = (long long)ticks_since - (long long)AI_R117_FORGET_GRACE;
    long long drop = extra >> 1;
    if (drop >= (long long)reps_q8) return 0;
    return (int)((long long)reps_q8 - drop);
}

/* ---------------- 2. the book per rival, between fights ---------------- */
typedef struct {
    uint16_t open_q8[AI_R117_ACTION_SLOTS];
    uint16_t fights;
} AiR117RivalBook;

static inline void ai_r117_book_reset(AiR117RivalBook *book) {
    ai_r117_zero(book, (int)sizeof(*book));
}

/* adds one fight's reads, older ones x9/10, saturated */
static inline void ai_r117_book_add(AiR117RivalBook *book, const uint16_t reps_q8[AI_R117_ACTION_SLOTS]) {
    if (!book || !reps_q8) return;
    for (int i = 0; i < AI_R117_ACTION_SLOTS; i++) {
        long long prev = ((long long)book->open_q8[i] * 9LL) / 10LL;
        long long next = prev + (long long)reps_q8[i];
        if (next > (long long)AI_R117_BOOK_MAX_Q8) next = (long long)AI_R117_BOOK_MAX_Q8;
        book->open_q8[i] = (uint16_t)next;
    }
    if (book->fights < (uint16_t)AI_R117_BOOK_MAX_FIGHTS) book->fights++;
}

/* 0..100 by fights (0-1 fights: almost nothing) */
static inline int ai_r117_book_confidence(const AiR117RivalBook *book) {
    static const uint8_t k_conf[16] = { 0u, 8u, 20u, 35u, 48u, 60u, 70u, 78u, 84u, 89u, 93u, 95u, 97u, 98u, 99u, 100u };
    if (!book) return 0;
    if (book->fights >= 15u) return 100;
    return (int)k_conf[book->fights];
}

/* Seed at the start: step 1 -> 0; 2 -> <= 1 opening; 3 -> 1.5; 4 -> 2; 5 -> 3. Never the top by itself. */
static inline void ai_r117_book_seed(const AiR117RivalBook *book, uint16_t out_reps_q8[AI_R117_ACTION_SLOTS], int step) {
    static const uint16_t k_decay_den_q8[21] = {
        256u, 256u, 486u, 694u, 880u, 1048u, 1200u, 1336u, 1458u, 1568u, 1667u,
        1757u, 1837u, 1909u, 1974u, 2033u, 2086u, 2133u, 2176u, 2214u, 2249u
    };
    static const int k_step_pct[5] = {   0,  25,  40,  55,  75 };
    static const int k_step_cap[5] = {   0, 256, 384, 512, 768 };
    if (!out_reps_q8) return;
    ai_r117_zero(out_reps_q8, (int)(sizeof(uint16_t) * AI_R117_ACTION_SLOTS));
    int s = ai_r117_clamp(step, 1, 5);
    if (!book || s <= 1 || book->fights == 0u) return;
    int conf = ai_r117_book_confidence(book);
    int pct  = k_step_pct[s - 1];
    int cap  = k_step_cap[s - 1];
    long long den = (book->fights <= 20u) ? (long long)k_decay_den_q8[book->fights] : 2560LL;
    for (int i = 0; i < AI_R117_ACTION_SLOTS; i++) {
        long long avg_q8 = ((long long)book->open_q8[i] * 256LL) / den;
        long long seeded = (avg_q8 * (long long)conf * (long long)pct) / 10000LL;
        if (seeded < 0LL) seeded = 0LL;
        if (seeded > (long long)cap) seeded = (long long)cap;
        out_reps_q8[i] = (uint16_t)seeded;
    }
}

static inline int ai_r117_book_to_ints(const AiR117RivalBook *book, int out17[17]) {
    if (!book || !out17) return 0;
    out17[0] = (int)book->fights;
    for (int i = 0; i < AI_R117_ACTION_SLOTS; i++) out17[i + 1] = (int)book->open_q8[i];
    return 17;
}

static inline int ai_r117_book_to_line(const AiR117RivalBook *book, char *buf, int cap) {
    if (!book || !buf || cap <= 0) return 0;
    int n = snprintf(buf, (size_t)cap, "%u %u %u %u %u %u %u %u %u %u %u %u %u %u %u %u %u",
        (unsigned)book->fights,
        (unsigned)book->open_q8[0],  (unsigned)book->open_q8[1],  (unsigned)book->open_q8[2],  (unsigned)book->open_q8[3],
        (unsigned)book->open_q8[4],  (unsigned)book->open_q8[5],  (unsigned)book->open_q8[6],  (unsigned)book->open_q8[7],
        (unsigned)book->open_q8[8],  (unsigned)book->open_q8[9],  (unsigned)book->open_q8[10], (unsigned)book->open_q8[11],
        (unsigned)book->open_q8[12], (unsigned)book->open_q8[13], (unsigned)book->open_q8[14], (unsigned)book->open_q8[15]);
    return (n > 0 && n < cap) ? n : 0;
}

/* 1 if every value is valid, 0 rejects (the book is left empty) */
static inline int ai_r117_book_from_ints(AiR117RivalBook *book, const int in17[17]) {
    int i; /* (one i for both loops: the ptr32 build hoists loop declarations) */
    if (!book) return 0;
    ai_r117_book_reset(book);
    if (!in17) return 0;
    if (in17[0] < 0 || in17[0] > AI_R117_BOOK_MAX_FIGHTS) return 0;
    for (i = 0; i < AI_R117_ACTION_SLOTS; i++) {
        if (in17[i + 1] < 0 || in17[i + 1] > AI_R117_BOOK_MAX_Q8) return 0;
    }
    book->fights = (uint16_t)in17[0];
    for (i = 0; i < AI_R117_ACTION_SLOTS; i++) book->open_q8[i] = (uint16_t)in17[i + 1];
    return 1;
}

/* ---------------- 3. punishing an opening ---------------- */
typedef struct {
    int act;         /* 0 none, 1 short combo, 2 long combo, 3 smash, 4 grab, 5 ki blast, 6 technique */
    int delay_ticks; /* human floor: >= 6 on step 5, 18..24 on step 1 */
    int confirm;     /* 1 = go on only if the first blow connects */
} AiR117Punish;

typedef struct {
    uint16_t weight_q8[AI_R117_PUNISH_ACTS]; /* 256 base; 96..384 */
    uint8_t  fail_streak[AI_R117_PUNISH_ACTS];
} AiR117PunishLearn;

static inline void ai_r117_punish_learn_reset(AiR117PunishLearn *st) {
    if (!st) return;
    ai_r117_zero(st, (int)sizeof(*st));
    for (int i = 0; i < AI_R117_PUNISH_ACTS; i++) st->weight_q8[i] = AI_R117_Q8_ONE;
}

/* 3 misses in a row: -48 (floor 96); a hit: +24 (top 384) */
static inline int ai_r117_punish_learn(AiR117PunishLearn *st, int act, int hit) {
    if (!st || act <= 0 || act >= AI_R117_PUNISH_ACTS) return AI_R117_Q8_ONE;
    if (st->weight_q8[act] == 0u) st->weight_q8[act] = AI_R117_Q8_ONE;
    int w = (int)st->weight_q8[act];
    if (hit) {
        st->fail_streak[act] = 0u;
        w = ai_r117_clamp(w + 24, 96, 384);
    } else {
        if (st->fail_streak[act] < 255u) st->fail_streak[act]++;
        if (st->fail_streak[act] >= 3u) w = ai_r117_clamp(w - 48, 96, 384);
    }
    st->weight_q8[act] = (uint16_t)w;
    return w;
}

static inline AiR117Punish ai_r117_punish_pick(int opening_type, int rival_recovery_ticks, int dist_dm,
                                               int own_ki_pct, int step, int roll) {
    static const int k_min_delay[5]   = { 18, 14, 10,  8,  6 };
    static const int k_delay_span[5]  = {  7,  5,  4,  3,  3 };
    static const int k_pick_prob[5]   = { 15, 25, 35, 45, 53 };
    static const int k_confirm_pct[5] = { 10, 30, 55, 80, 95 };
    AiR117Punish out;
    ai_r117_zero(&out, (int)sizeof(out));
    int s    = ai_r117_clamp(step, 1, 5);
    int r    = ai_r117_clamp(roll, 0, 99);
    int ki   = ai_r117_clamp(own_ki_pct, 0, 100);
    int op   = ai_r117_clamp(opening_type, 0, AI_R117_ACTION_SLOTS - 1);
    int dist = (dist_dm < 0) ? 0 : dist_dm;
    out.delay_ticks = k_min_delay[s - 1] + ((r + op) % k_delay_span[s - 1]);
    if (rival_recovery_ticks <= out.delay_ticks) return out;
    if (r >= k_pick_prob[s - 1]) return out;
    int margin = rival_recovery_ticks - out.delay_ticks;
    int act = 0;
    if (dist < 15) {
        if (margin < 4) act = 0;
        else if (margin < 10) act = 1;
        else if (margin < 16) act = (dist < 10 && (op == 8 || op == 15)) ? 4 : 3;
        else act = (s >= 3) ? 2 : 3;
    } else if (dist <= 40) {
        if (margin < 8) act = 0;
        else if (margin < 18) act = (ki >= 15) ? 5 : 0;
        else {
            if (ki >= 40) act = 6;
            else if (margin >= 22 && s >= 3) act = 1;
            else if (ki >= 15) act = 5;
            else act = 0;
        }
    } else {
        if (margin < 12) act = 0;
        else if (margin < 22) act = (ki >= 15) ? 5 : 0;
        else {
            if (ki >= 45) act = 6;
            else if (ki >= 15) act = 5;
            else act = 0;
        }
    }
    out.act = act;
    if (act == 1 || act == 2) {
        int r2 = (r * 29 + 17) % 100;
        out.confirm = (r2 < k_confirm_pct[s - 1]) ? 1 : 0;
    }
    return out;
}

/* the learnt weight: a punish that keeps failing is dropped or made safer */
static inline AiR117Punish ai_r117_punish_apply_learn(AiR117Punish p, const AiR117PunishLearn *st, int roll) {
    if (!st || p.act <= 0 || p.act >= AI_R117_PUNISH_ACTS) return p;
    int w = (st->weight_q8[p.act] == 0u) ? AI_R117_Q8_ONE : (int)st->weight_q8[p.act];
    if (w >= AI_R117_Q8_ONE) return p;
    int keep_pct = (w * 100 + 128) >> 8;
    int r = ai_r117_clamp(roll, 0, 99);
    if (r >= keep_pct) {
        if (p.act == 2)      p.act = 1;
        else if (p.act == 6) p.act = 5;
        else { p.act = 0; p.confirm = 0; }
    }
    return p;
}

/* ---------------- 4. the difficulty decides the step (band 0..4 -> step 1..5) ---------------- */
static inline int ai_r117_step_from_band(int band) { return ai_r117_clamp(band, 0, 4) + 1; }

/* automatic within [max(1, band) .. band + 1]: up after 2 player wins in a row, down after 3 CPU wins in a row */
static inline int ai_r117_step_auto(int band, int level, int player_streak, int cpu_streak) {
    int b  = ai_r117_clamp(band, 0, 4);
    int lo = (b < 1) ? 1 : b;
    int hi = b + 1;
    int lv = ai_r117_clamp(level, lo, hi);
    if (player_streak >= 2 && cpu_streak <= 0) lv++;
    else if (cpu_streak >= 3 && player_streak <= 0) lv--;
    return ai_r117_clamp(lv, lo, hi);
}

/* ---------------- 5. step against step (CPU vs CPU) ---------------- */
typedef struct {
    int fights[6][6];
    int wins[6][6];
} AiR117Matrix;

static inline void ai_r117_matrix_reset(AiR117Matrix *m) { ai_r117_zero(m, (int)sizeof(*m)); }

/* a_won: 1 A wins, 0 B wins, -1 draw (a fight, no win) */
static inline void ai_r117_matrix_add(AiR117Matrix *m, int stepA, int stepB, int a_won) {
    if (!m || stepA < 1 || stepA > 5 || stepB < 1 || stepB > 5) return;
    if (m->fights[stepA][stepB] < 1000000000) {
        m->fights[stepA][stepB]++;
        if (a_won == 1) m->wins[stepA][stepB]++;
    }
    if (stepA != stepB && m->fights[stepB][stepA] < 1000000000) {
        m->fights[stepB][stepA]++;
        if (a_won == 0) m->wins[stepB][stepA]++;
    }
}

/* permille of A's wins against B; -1 under 20 fights */
static inline int ai_r117_matrix_rate(const AiR117Matrix *m, int a, int b) {
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return -1;
    int f = m->fights[a][b];
    if (f < 20) return -1;
    long long num = (long long)m->wins[a][b] * 1000LL + (long long)(f / 2);
    return ai_r117_clamp((int)(num / (long long)f), 0, 1000);
}

/* 0 no data, 1 right, 2 too even, 3 too crushing */
static inline int ai_r117_matrix_verdict(const AiR117Matrix *m, int a, int b) {
    static const int k_min_ok[5] = { 400, 600, 700, 800, 850 };
    static const int k_max_ok[5] = { 600, 800, 900, 950, 980 };
    if (!m || a < 1 || a > 5 || b < 1 || b > 5) return 0;
    int hi = (a >= b) ? a : b;
    int lo = (a >= b) ? b : a;
    int rate = ai_r117_matrix_rate(m, hi, lo);
    if (rate < 0) return 0;
    int diff = hi - lo;
    if (diff == 0) return (rate < k_min_ok[0] || rate > k_max_ok[0]) ? 3 : 1;
    if (rate < k_min_ok[diff]) return 2;
    if (rate > k_max_ok[diff]) return 3;
    return 1;
}

/* ---------------- bonus: a WrapAngle that would turn over 4096 times (IEEE float32 exponents) ---------------- */
static inline int ai_r117_hard_wrap_steps(int angle_exp, int range_exp) {
    if (range_exp <= 0 || range_exp >= 255) return 1;
    if (angle_exp >= 255) return 1;
    if (angle_exp <= 0) return 0;
    return ((angle_exp - range_exp) >= 12) ? 1 : 0;
}

static inline int ai_r117_hard_wrap_f32bits(uint32_t angle_bits, uint32_t range_bits) {
    int a_exp = (int)((angle_bits >> 23) & 0xFFu);
    int r_exp = (int)((range_bits >> 23) & 0xFFu);
    return ai_r117_hard_wrap_steps(a_exp, r_exp);
}

#endif /* AI_R117_H */
