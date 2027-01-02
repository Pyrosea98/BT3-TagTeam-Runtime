/*
 * ai_learn_r129.h -- Round 129: the CPU learns in three layers: inside the fight (what this rival does), between
 * fights (what each option is worth, by kind of fighter, rival state and distance, and what each character adds to
 * that), and about the person at each pad. Design and first code by Neon; in the port:
 *   - an option is worth what it gives OVER the others of the same situation (a good situation is not a good option);
 *   - a character keeps only its difference with its kind of fighter, so 900 characters learn from few tries;
 *   - what was learned weighs more as the tries add up, and only the cell that was used ever changes;
 *   - the champion / challenger test is round 126's paired sequential test.
 * Pure C99, static inline, integers (Q8, 256 = 1), no <string.h>, no rand(), one loop variable per function.
 */
#ifndef AI_LEARN_R129_H
#define AI_LEARN_R129_H
#include <stdint.h>

#define AI_L129_ARCHS   4   /* 0 rushdown, 1 balanced, 2 zoner, 3 giant */
#define AI_L129_STATES  6   /* the rival: 0 reeling, 1 free, 2 attacking, 3 dashing, 4 charging, 5 guarding */
#define AI_L129_DISTS   3   /* 0 close (< 14), 1 mid, 2 far (> 45) */
#define AI_L129_OPTS    8   /* 0 probe, 1 short route, 2 long route, 3 smash, 4 grab, 5 ki, 6 Blast 2, 7 evade (close) / dash in (mid) */
#define AI_L129_CHARAS  2048
#define AI_L129_CAP_A   256 /* window of a kind's cell and of a character's, in tries */
#define AI_L129_CAP_C   64
#define AI_L129_REW_MAX 320
/* inside the fight */
#define AI_L129_CTX     8   /* 0 close, 1 after a block, 2 mid, 3 after a miss, 4 far, 5 low health, 6 getting up, 7 charging */
#define AI_L129_RESP    6   /* 0 guard, 1 attack, 2 step / dash away, 3 vanish, 4 ki, 5 technique / grab */
#define AI_L129_DECAY   218 /* a change of habit shows in 4 or 5 answers */
/* the person at a pad */
#define AI_L129_H_OPEN  6   /* melee, dash, ki, technique, grab, other */
#define AI_L129_H_POST  5   /* after a guard: strikes, keeps guarding, grabs, steps away, vanish / technique */
#define AI_L129_H_ESC   4   /* out of a hit: vanish, guard, steps away, strikes back */
#define AI_L129_H_LOW   5   /* low health: rush, ki, technique, charge, guard */

static inline int ai_l129_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }
static inline void ai_l129_zero(void *p, int n) { unsigned char *b = (unsigned char *)p; int i; if (b) for (i = 0; i < n; i++) b[i] = 0; }
static inline int ai_l129_isqrt(int n) { int x, y; if (n <= 0) return 0; x = n; y = (x + 1) >> 1; while (y < x) { x = y; y = (x + n / x) >> 1; } return x; }

/* ---- 1. inside the fight: what this rival answers in each situation ---- */
typedef struct { uint16_t w[AI_L129_CTX][AI_L129_RESP], n[AI_L129_CTX]; } AiL129Intra;

static inline void ai_l129_push(uint16_t *a, int len, int k) {
    int i, v;
    if (!a || k < 0 || k >= len) return;
    for (i = 0; i < len; i++) a[i] = (uint16_t)((a[i] * AI_L129_DECAY) >> 8);
    v = a[k] + 256; a[k] = (uint16_t)(v > 60000 ? 60000 : v);
}
static inline void ai_l129_l1_observe(AiL129Intra *s, int ctx, int resp) {
    if (!s || ctx < 0 || ctx >= AI_L129_CTX || resp < 0 || resp >= AI_L129_RESP) return;
    ai_l129_push(s->w[ctx], AI_L129_RESP, resp);
    if (s->n[ctx] < 60000) s->n[ctx]++;
}
/* the most used, or -1 below min_sum (256 = one recent time) or min_share; its share in *share */
static inline int ai_l129_top(const uint16_t *a, int len, int min_sum, int min_share, int *share) {
    int i, sum = 0, b = 0;
    if (share) *share = 0;
    for (i = 0; i < len; i++) { sum += a[i]; if (a[i] > a[b]) b = i; }
    if (sum <= 0 || sum < min_sum) return -1;
    if (share) *share = a[b] * 256 / sum;
    return a[b] * 256 / sum >= min_share ? b : -1;
}
/* What to do more (or less) against that habit, Q8. */
static inline int ai_l129_l1_delta(const AiL129Intra *s, int ctx, int opt) {
    static const signed char k[AI_L129_RESP][AI_L129_OPTS] = {
        /* probe short long smash grab  ki  super evade */
        {   0,  -48,   0,  72,  104, -48,   0,    0 }, /* guards */
        {  64,    0, -64,   0,  -64,   0,   0,   96 }, /* strikes */
        {   0,  -56,   0,   0,  -56,  84,  64,   84 }, /* steps away */
        {  80,   80, -72,   0,    0,   0, -72,    0 }, /* vanishes */
        {   0,    0,   0,   0,    0,   0,  64,   92 }, /* ki */
        {  92,    0,   0, -56,    0,   0,   0,   92 }, /* technique, grab */
    };
    int sh, d;
    if (!s || ctx < 0 || ctx >= AI_L129_CTX || opt < 0 || opt >= AI_L129_OPTS || s->n[ctx] < 3) return 0;
    d = ai_l129_top(s->w[ctx], AI_L129_RESP, 1, 115, &sh);
    return d < 0 ? 0 : k[d][opt] * ai_l129_clamp((sh - 100) * 2, 0, 256) / 256;
}

/* ---- 2. between fights ---- */
typedef struct { int16_t m16; uint16_t n; } AiL129Cell; /* running mean x16, tries */
typedef struct {
    AiL129Cell arch[AI_L129_ARCHS][AI_L129_STATES][AI_L129_DISTS][AI_L129_OPTS]; /* the reward */
    AiL129Cell chara[AI_L129_CHARAS][AI_L129_DISTS][AI_L129_OPTS];               /* the character's difference with it */
} AiL129Table;

/* What an opening gave in its 2.5 s, health dealt and taken in per mille. -320..320. */
static inline int ai_l129_reward(int dealt, int taken) {
    int r = (dealt - taken) * 2;
    if (dealt > 0) r += 48; else if (taken > 0) r -= 32;
    return ai_l129_clamp(r, -AI_L129_REW_MAX, AI_L129_REW_MAX);
}
static inline void ai_l129_cell_add(AiL129Cell *c, int r, int cap) {
    int den, diff;
    if (c->n < 60000) c->n++;
    den = c->n < cap ? c->n : cap;
    diff = r * 16 - c->m16;
    c->m16 = (int16_t)ai_l129_clamp(c->m16 + (diff >= 0 ? diff + den / 2 : diff - den / 2) / den, -16 * 2 * AI_L129_REW_MAX, 16 * 2 * AI_L129_REW_MAX);
}
static inline int ai_l129_ok(int arch, int st, int dist, int opt) {
    return arch >= 0 && arch < AI_L129_ARCHS && st >= 0 && st < AI_L129_STATES && dist >= 0 && dist < AI_L129_DISTS && opt >= 0 && opt < AI_L129_OPTS;
}
static inline void ai_l129_learn(AiL129Table *t, int arch, int chara, int st, int dist, int opt, int reward) {
    AiL129Cell *a;
    if (!t || !ai_l129_ok(arch, st, dist, opt)) return;
    a = &t->arch[arch][st][dist][opt];
    if (chara >= 0 && chara < AI_L129_CHARAS && a->n >= 8) ai_l129_cell_add(&t->chara[chara][dist][opt], reward - a->m16 / 16, AI_L129_CAP_C);
    ai_l129_cell_add(a, reward, AI_L129_CAP_A);
}
/* What the options of this situation give on average (the tries weigh, up to a window). */
static inline int ai_l129_level(const AiL129Table *t, int arch, int st, int dist) {
    int o, w; long long s = 0, n = 0;
    for (o = 0; o < AI_L129_OPTS; o++) { const AiL129Cell *c = &t->arch[arch][st][dist][o]; w = c->n < AI_L129_CAP_A ? c->n : AI_L129_CAP_A; s += (long long)c->m16 * w; n += w; }
    return n ? (int)(s / n / 16) : 0;
}
/* How many times more or less an option is taken, as a power of two in Q8 (256: twice, -256: half, 0: as written). A
   difference of 14 (0.7 % of health) doubles it; little evidence moves it little (twice at most at first, 8 times with
   256 tries); `explore` tries the options barely tried a bit more. */
static inline int ai_l129_l2_delta(const AiL129Table *t, int arch, int chara, int st, int dist, int opt, int level, int explore) {
    const AiL129Cell *a, *c; int v, n, d, lim;
    if (!t || !ai_l129_ok(arch, st, dist, opt)) return 0;
    a = &t->arch[arch][st][dist][opt]; n = a->n;
    v = n ? (a->m16 / 16 - level) * n / (n + 16) : 0;
    if (chara >= 0 && chara < AI_L129_CHARAS) { c = &t->chara[chara][dist][opt]; v += c->m16 / 16 * c->n / (c->n + 12); }
    if (v > -12 && v < 12) v = 0; /* noise */
    lim = 256 + 2 * (n < AI_L129_CAP_A ? n : AI_L129_CAP_A);
    d = ai_l129_clamp(v * 256 / 14, -lim, lim);
    if (explore && n < 64) d += 192 / ai_l129_isqrt(n + 1);
    return d;
}
static inline int ai_l129_exp2(int e) { /* 256 * 2^(e / 256), -4..4 */
    int k, f;
    e = ai_l129_clamp(e, -1024, 1024) + 1024; k = e >> 8; f = e & 255;
    return ((256 + f) << k) >> 4;
}

/* ---- 3. the person at a pad ---- */
typedef struct {
    uint16_t open[AI_L129_H_OPEN], gy[AI_L129_DISTS], go[AI_L129_DISTS], post[AI_L129_H_POST], esc[AI_L129_H_ESC], low[AI_L129_H_LOW];
} AiL129Human; /* 26 counters */
#define AI_L129_HUMAN_N 26

static inline void ai_l129_l3_guard(AiL129Human *h, int dist, int did) {
    int y, o;
    if (!h || dist < 0 || dist >= AI_L129_DISTS) return;
    y = (h->gy[dist] * AI_L129_DECAY) >> 8; o = ((h->go[dist] * AI_L129_DECAY) >> 8) + 256;
    h->gy[dist] = (uint16_t)(did ? y + 256 : y); h->go[dist] = (uint16_t)o;
}
static inline int ai_l129_l3_delta(const AiL129Human *h, int dist, int low_hp, int opt) {
    int d = 0, t;
    if (!h || dist < 0 || dist >= AI_L129_DISTS || opt < 0 || opt >= AI_L129_OPTS) return 0;
    if (((h->gy[dist] + 384) * 256) / (h->go[dist] + 1024) >= 145) d += opt == 4 ? 64 : opt == 3 ? 44 : 0; /* he guards here */
    t = ai_l129_top(h->esc, AI_L129_H_ESC, 700, 115, 0);
    if (t == 0) d += opt <= 1 ? 48 : opt == 2 || opt == 6 ? -48 : 0; /* he vanishes out */
    else if (t == 2) d += opt == 7 || opt == 5 ? 48 : 0;
    t = ai_l129_top(h->post, AI_L129_H_POST, 700, 115, 0);
    if (t == 0) d += opt == 7 || opt == 0 ? 40 : 0;
    else if (t == 1) d += opt == 4 || opt == 3 ? 48 : 0;
    t = ai_l129_top(h->open, AI_L129_H_OPEN, 700, 140, 0);
    if (t == 0) d += opt == 7 ? 32 : 0; /* he always walks in swinging */
    if (low_hp) { t = ai_l129_top(h->low, AI_L129_H_LOW, 500, 115, 0); d += t == 2 && opt == 7 ? 64 : t == 4 && opt == 4 ? 56 : t == 3 && opt == 6 ? 48 : 0; }
    return ai_l129_clamp(d, -80, 96);
}

/* ---- the three together ---- */
typedef struct { int band, arch, chara, state, dist, ctx, low_hp, explore; } AiL129Ask;
/* What the CPU sees in front of it goes first, then what it knows of the person, then the record. Weights of 0 stay 0. */
static inline void ai_l129_weights(const AiL129Ask *q, const int *base, const AiL129Intra *l1, const AiL129Table *l2, const AiL129Human *l3, int *out) {
    static const int use[5] = { 0, 32, 96, 200, 256 };
    int i, a, b, c, level;
    if (!q || !base || !out) return;
    level = l2 && ai_l129_ok(q->arch, q->state, q->dist, 0) ? ai_l129_level(l2, q->arch, q->state, q->dist) : 0;
    for (i = 0; i < AI_L129_OPTS; i++) {
        out[i] = base[i] > 0 ? base[i] : 0;
        if (!out[i]) continue;
        a = l1 ? ai_l129_l1_delta(l1, q->ctx, i) : 0;
        b = l2 ? ai_l129_l2_delta(l2, q->arch, q->chara, q->state, q->dist, i, level, q->explore) : 0;
        c = l3 ? ai_l129_l3_delta(l3, q->dist, q->low_hp, i) : 0;
        if (a >= 48 || a <= -48) { b = b * 90 / 256; c /= 2; }
        else if (c >= 32 || c <= -32) b = b * 166 / 256;
        a = ai_l129_clamp(256 + (a + c) * use[ai_l129_clamp(q->band, 0, 4)] / 256, 96, 512);
        out[i] = (int)(((long long)out[i] * 16 * a / 256 * ai_l129_exp2(b * use[ai_l129_clamp(q->band, 0, 4)] / 256) + 128) >> 8); /* x16: small weights keep their shades */
        if (out[i] < 1) out[i] = 1;
    }
}

/* ---- the files: a line per cell with its check ---- */
static inline uint32_t ai_l129_sum(const int *a, int n) { uint32_t h = 2166136261u; int i; for (i = 0; i < n; i++) { h ^= (uint32_t)a[i]; h *= 16777619u; } return h & 0x7FFFFFFFu; }
/* rec: 0 kind / 1 character, k0, k1, k2, option, mean x16, tries, check */
static inline int ai_l129_unpack(AiL129Table *t, const int *r) {
    AiL129Cell c;
    if (!t || !r || (uint32_t)r[7] != ai_l129_sum(r, 7) || r[4] < 0 || r[4] >= AI_L129_OPTS) return 0;
    if (r[5] < -32 * AI_L129_REW_MAX || r[5] > 32 * AI_L129_REW_MAX || r[6] < 1 || r[6] > 60000 || r[3] < 0 || r[3] >= AI_L129_DISTS) return 0;
    c.m16 = (int16_t)r[5]; c.n = (uint16_t)r[6];
    if (r[0] == 0 && ai_l129_ok(r[1], r[2], r[3], r[4])) { t->arch[r[1]][r[2]][r[3]][r[4]] = c; return 1; }
    if (r[0] == 1 && r[1] >= 0 && r[1] < AI_L129_CHARAS) { t->chara[r[1]][r[3]][r[4]] = c; return 1; }
    return 0;
}
static inline void ai_l129_pack(int *r, int kind, int k0, int k1, int k2, int opt, AiL129Cell c) {
    r[0] = kind; r[1] = k0; r[2] = k1; r[3] = k2; r[4] = opt; r[5] = c.m16; r[6] = c.n; r[7] = (int)ai_l129_sum(r, 7);
}
#endif
