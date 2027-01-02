/*
 * ai_r133_context.h -- Round 133: integer factorized contextual corrector
 *                      replacing a neural network (+/-10 prob cap, zero with
 *                      few samples, 900-chara residual, order-independent
 *                      4-worker diary merge).
 *
 * Pure C99, static inline only, integer/Q8, no malloc, no <string.h>,
 * no <time.h>, no float/double, no rand(), single loop var per function.
 */
#ifndef AI_R133_CONTEXT_H
#define AI_R133_CONTEXT_H

#include <stdint.h>

#define AI_R133_CTX_RULES       48
#define AI_R133_CTX_FEATS       23  /* 4 arch + 6 rstate + 3 dist + 3 ki + 3 hp + 4 habit */
#define AI_R133_CTX_CHARAS      2048
#define AI_R133_CTX_CAP_F       256
#define AI_R133_CTX_CAP_C       64
#define AI_R133_CTX_MIN_N       8   /* Zero correction below 8 samples */
#define AI_R133_CTX_MIN_CN      6   /* Zero character override below 6 samples */
#define AI_R133_CTX_MAGIC       0x58313333u
#define AI_R133_CTX_MAX_DELTA   10  /* Hard +/-10 probability clamp */
#define AI_R133_CTX_SPAN        1280 /* x16: a tactic worth 8 % of a health bar more than not using it = the full 10 */

typedef struct {
    int16_t  m16; /* Reward mean x16 (-5120..+5120) */
    uint16_t n;   /* Samples seen */
} AiR133CtxCell;

typedef struct {
    AiR133CtxCell feat[AI_R133_CTX_RULES][AI_R133_CTX_FEATS];
    AiR133CtxCell chara[AI_R133_CTX_CHARAS][AI_R133_CTX_RULES];
} AiR133CtxModel;

typedef struct {
    uint32_t magic;
    uint32_t generation;
    uint32_t batch_id;
    uint32_t feat_n[AI_R133_CTX_RULES][AI_R133_CTX_FEATS];
    int64_t  feat_sum[AI_R133_CTX_RULES][AI_R133_CTX_FEATS];
    uint16_t chara_n[AI_R133_CTX_CHARAS][AI_R133_CTX_RULES];
    int32_t  chara_sum[AI_R133_CTX_CHARAS][AI_R133_CTX_RULES];
} AiR133CtxDelta;

typedef struct {
    int arch;       /* 0..3 */
    int rstate;     /* 0..5 */
    int dist_band;  /* 0..2 */
    int ki_band;    /* 0..2 */
    int hp_band;    /* 0..2 */
    int habit;      /* 0..3 */
    int chara_id;   /* 0..899 or -1 */
} AiR133CtxKey;

static inline void ai_r133_ctx_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r133_ctx_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline void ai_r133_ctx_model_reset(AiR133CtxModel *m) {
    ai_r133_ctx_zero(m, (int)sizeof(*m));
}

static inline void ai_r133_ctx_delta_reset(AiR133CtxDelta *d, uint32_t gen, uint32_t batch) {
    if (!d) return;
    ai_r133_ctx_zero(d, (int)sizeof(*d));
    d->magic      = AI_R133_CTX_MAGIC;
    d->generation = gen;
    d->batch_id   = batch;
}

static inline void ai_r133_ctx_extract_bins(const AiR133CtxKey *k, int bins[6]) {
    bins[0] = ai_r133_ctx_clamp(k->arch,      0, 3);
    bins[1] = 4  + ai_r133_ctx_clamp(k->rstate,    0, 5);
    bins[2] = 10 + ai_r133_ctx_clamp(k->dist_band, 0, 2);
    bins[3] = 13 + ai_r133_ctx_clamp(k->ki_band,   0, 2);
    bins[4] = 16 + ai_r133_ctx_clamp(k->hp_band,   0, 2);
    bins[5] = 19 + ai_r133_ctx_clamp(k->habit,     0, 3);
}

/* Predicts strictly bounded +/-10 probability correction for (rule_id, key) */
static inline int ai_r133_ctx_predict(const AiR133CtxModel *m, int rule_id,
                                      const AiR133CtxKey *k) {
    int bins[6];
    int i;
    int sum_m16;
    int active_f;
    int base_m16;
    int ch_m16;
    int total_m16;
    int delta;

    if (!m || !k || rule_id < 0 || rule_id >= AI_R133_CTX_RULES) return 0;
    ai_r133_ctx_extract_bins(k, bins);

    sum_m16 = 0;
    active_f = 0;
    for (i = 0; i < 6; i++) {
        AiR133CtxCell c = m->feat[rule_id][bins[i]];
        if ((int)c.n >= AI_R133_CTX_MIN_N) {
            /* Shrinkage n / (n + 16) prevents noisy spikes */
            int shrunk = ((int)c.m16 * (int)c.n) / ((int)c.n + 16);
            sum_m16 += shrunk;
            active_f++;
        }
    }
    base_m16 = (active_f > 0) ? (sum_m16 / active_f) : 0;

    ch_m16 = 0;
    if (k->chara_id >= 0 && k->chara_id < AI_R133_CTX_CHARAS) {
        AiR133CtxCell cc = m->chara[k->chara_id][rule_id];
        if ((int)cc.n >= AI_R133_CTX_MIN_CN) {
            ch_m16 = ((int)cc.m16 * (int)cc.n) / ((int)cc.n + 16);
        }
    }

    total_m16 = base_m16 + ch_m16;
    /* The mean difference with the control group -> probability points */
    if (total_m16 >= 0) delta = (total_m16 * AI_R133_CTX_MAX_DELTA + AI_R133_CTX_SPAN / 2) / AI_R133_CTX_SPAN;
    else                delta = (total_m16 * AI_R133_CTX_MAX_DELTA - AI_R133_CTX_SPAN / 2) / AI_R133_CTX_SPAN;
    return ai_r133_ctx_clamp(delta, -AI_R133_CTX_MAX_DELTA, AI_R133_CTX_MAX_DELTA);
}

/* Worker records one delayed reward (-320..+320) against frozen model */
static inline int ai_r133_ctx_delta_add(AiR133CtxDelta *d,
                                        const AiR133CtxModel *frozen,
                                        int rule_id,
                                        const AiR133CtxKey *k,
                                        int reward) {
    int bins[6];
    int i;
    int r;
    int arch_m;

    if (!d || !k || d->magic != AI_R133_CTX_MAGIC) return 0;
    if (rule_id < 0 || rule_id >= AI_R133_CTX_RULES) return 0;
    r = ai_r133_ctx_clamp(reward, -320, 320);
    ai_r133_ctx_extract_bins(k, bins);

    for (i = 0; i < 6; i++) {
        if (d->feat_n[rule_id][bins[i]] < 10000000u) {
            d->feat_n[rule_id][bins[i]]++;
            d->feat_sum[rule_id][bins[i]] += (int64_t)r;
        }
    }
    if (k->chara_id >= 0 && k->chara_id < AI_R133_CTX_CHARAS) {
        if (d->chara_n[k->chara_id][rule_id] < 60000u) {
            arch_m = frozen ? ((int)frozen->feat[rule_id][bins[0]].m16 / 16) : 0;
            d->chara_n[k->chara_id][rule_id]++;
            d->chara_sum[k->chara_id][rule_id] += (int32_t)ai_r133_ctx_clamp(r - arch_m, -320, 320);
        }
    }
    return 1;
}

/* Strictly commutative & associative merge: dst += src */
static inline int ai_r133_ctx_delta_merge(AiR133CtxDelta *dst, const AiR133CtxDelta *src) {
    int i;
    if (!dst || !src) return 0;
    if (dst->magic != AI_R133_CTX_MAGIC || src->magic != AI_R133_CTX_MAGIC) return 0;
    if (dst->generation != src->generation) return 0;

    for (i = 0; i < AI_R133_CTX_RULES * AI_R133_CTX_FEATS; i++) {
        int r = i / AI_R133_CTX_FEATS;
        int f = i % AI_R133_CTX_FEATS;
        uint32_t sn = src->feat_n[r][f];
        if (sn > 0u) {
            if (dst->feat_n[r][f] > 10000000u - sn) return 0;
            dst->feat_n[r][f]   += sn;
            dst->feat_sum[r][f] += src->feat_sum[r][f];
        }
    }
    for (i = 0; i < AI_R133_CTX_CHARAS * AI_R133_CTX_RULES; i++) {
        int c = i / AI_R133_CTX_RULES;
        int r = i % AI_R133_CTX_RULES;
        uint16_t sn = src->chara_n[c][r];
        if (sn > 0u) {
            if ((uint32_t)dst->chara_n[c][r] + (uint32_t)sn > 60000u) return 0;
            dst->chara_n[c][r]   = (uint16_t)(dst->chara_n[c][r] + sn);
            dst->chara_sum[c][r] += src->chara_sum[c][r];
        }
    }
    return 1;
}

static inline void ai_r133_ctx_cell_apply(AiR133CtxCell *c, uint32_t k,
                                          int bm16, int cap, int max_w_q8) {
    long long n_old;
    long long fill;
    long long rem;
    long long m_cur;
    long long wn;
    long long wd;
    long long n_next;
    int mw;

    if (!c || k == 0u || cap <= 0) return;
    mw = ai_r133_ctx_clamp(max_w_q8, 16, 240);
    n_old = (long long)c->n;
    m_cur = (long long)c->m16;
    fill = 0LL;
    if (n_old < (long long)cap) {
        fill = (long long)cap - n_old;
        if ((long long)k < fill) fill = (long long)k;
        m_cur = (n_old * m_cur + fill * (long long)bm16 + (n_old + fill) / 2LL) / (n_old + fill);
    }
    rem = (long long)k - fill;
    if (rem > 0LL) {
        wn = 2LL * rem;
        wd = 2LL * (long long)cap + rem;
        if (wn * 256LL > (long long)mw * wd) { wn = (long long)mw; wd = 256LL; }
        m_cur += ((long long)bm16 - m_cur) * wn / wd;
    }
    c->m16 = (int16_t)ai_r133_ctx_clamp((int)m_cur, -5120, 5120);
    n_next = n_old + (long long)k;
    c->n = (uint16_t)(n_next > 65535LL ? 65535LL : n_next);
}

static inline int ai_r133_ctx_apply(AiR133CtxModel *m, const AiR133CtxDelta *d,
                                    int max_batch_w_q8) {
    int i;
    if (!m || !d || d->magic != AI_R133_CTX_MAGIC) return 0;
    for (i = 0; i < AI_R133_CTX_RULES * AI_R133_CTX_FEATS; i++) {
        int r = i / AI_R133_CTX_FEATS;
        int f = i % AI_R133_CTX_FEATS;
        uint32_t k = d->feat_n[r][f];
        if (k > 0u) {
            long long num = d->feat_sum[r][f] * 16LL;
            int bm16 = (int)((num >= 0LL ? (num + (long long)k / 2LL) : (num - (long long)k / 2LL)) / (long long)k);
            ai_r133_ctx_cell_apply(&m->feat[r][f], k, bm16, AI_R133_CTX_CAP_F, max_batch_w_q8);
        }
    }
    for (i = 0; i < AI_R133_CTX_CHARAS * AI_R133_CTX_RULES; i++) {
        int c = i / AI_R133_CTX_RULES;
        int r = i % AI_R133_CTX_RULES;
        uint32_t k = (uint32_t)d->chara_n[c][r];
        if (k > 0u) {
            long long num = (long long)d->chara_sum[c][r] * 16LL;
            int bm16 = (int)((num >= 0LL ? (num + (long long)k / 2LL) : (num - (long long)k / 2LL)) / (long long)k);
            ai_r133_ctx_cell_apply(&m->chara[c][r], k, bm16, AI_R133_CTX_CAP_C, max_batch_w_q8);
        }
    }
    return 1;
}

/* One result, straight into the table (one copy of the game; the trainer does the same sums). `r` is already the
   difference with the control group. A cell's mean stops moving faster than 1/cap. */
static inline void ai_r133_ctx_cell_add(AiR133CtxCell *c, int r, int cap) {
    int n;
    int den;
    int d;
    if (!c || cap <= 0) return;
    n = (int)c->n + 1;
    if (n > 60000) n = 60000;
    den = n < cap ? n : cap;
    d = ai_r133_ctx_clamp(r, -320, 320) * 16 - (int)c->m16;
    d = (d >= 0 ? d + den / 2 : d - den / 2) / den;
    c->m16 = (int16_t)ai_r133_ctx_clamp((int)c->m16 + d, -5120, 5120);
    c->n = (uint16_t)n;
}
static inline void ai_r133_ctx_learn(AiR133CtxModel *m, int rule_id, const AiR133CtxKey *k, int r) {
    int bins[6];
    int i;
    if (!m || !k || rule_id < 0 || rule_id >= AI_R133_CTX_RULES) return;
    ai_r133_ctx_extract_bins(k, bins);
    if (k->chara_id >= 0 && k->chara_id < AI_R133_CTX_CHARAS && (int)m->feat[rule_id][bins[0]].n >= AI_R133_CTX_MIN_N)
        ai_r133_ctx_cell_add(&m->chara[k->chara_id][rule_id], r - (int)m->feat[rule_id][bins[0]].m16 / 16, AI_R133_CTX_CAP_C);
    for (i = 0; i < 6; i++) ai_r133_ctx_cell_add(&m->feat[rule_id][bins[i]], r, AI_R133_CTX_CAP_F);
}

#endif /* AI_R133_CONTEXT_H */
