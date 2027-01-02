/*
 * ai_r130.h -- Round 130: what the logs of round 129 asked for. A blow that hits nothing costs something, an option that
 * keeps missing is left, training fights try what is barely tried (the measured ones do not), a lost test keeps part of
 * what was learnt, and the lone fighter's draw follows his results faster.
 * Pure C99, static inline, integers, one loop variable per function.
 */
#ifndef AI_R130_H
#define AI_R130_H
#include "ai_r129.h"

/* What a choice gave. Nothing dealt and nothing taken was 0, better than most: a fighter missed 35 of 36 of the same. */
static inline int ai_r130_reward(int opt, int dealt, int taken) {
    static const unsigned char cost[AI_L129_OPTS] = { 16, 24, 28, 28, 24, 8, 32, 0 };
    int r = ai_l129_reward(dealt, taken);
    if (dealt <= 0 && opt >= 0 && opt < AI_L129_OPTS) r -= cost[opt];
    return ai_l129_clamp(r, -AI_L129_REW_MAX, AI_L129_REW_MAX);
}

/* Misses in a row, by option, against the present rival. */
typedef struct { unsigned char n[AI_L129_OPTS]; } AiR130Miss;
static inline void ai_r130_miss_add(AiR130Miss *m, int opt, int dealt) {
    int i;
    if (!m || opt < 0 || opt >= AI_L129_OPTS || opt == 7) return;
    if (dealt > 0) { m->n[opt] = 0; for (i = 0; i < AI_L129_OPTS; i++) m->n[i] /= 2; }
    else if (m->n[opt] < 200) m->n[opt]++;
}
/* 1/1, 1/1, 1/2, 1/4, 1/8: two misses are chance, from the third it is a habit. */
static inline int ai_r130_cut(int misses) { return misses < 3 ? 1 : misses == 3 ? 2 : misses == 4 ? 4 : 8; }
static inline void ai_r130_miss_odds(const AiR130Miss *m, int ki_ok, int super_ready, int giant, int *b) {
    int i, melee;
    if (!m || !b) return;
    melee = m->n[0] + m->n[1] + m->n[2] + m->n[3];
    for (i = 0; i < AI_L129_OPTS; i++) if (b[i] > 0) { b[i] /= ai_r130_cut(m->n[i]); if (b[i] < 1) b[i] = 1; }
    if (melee < 5) return; /* the strikes do not reach this rival: something else */
    if (ki_ok) b[5] += 18 / ai_r130_cut(m->n[5]);
    if (super_ready) b[6] += 16 / ai_r130_cut(m->n[6]);
    if (!giant) b[4] += 14 / ai_r130_cut(m->n[4]);
}
/* The same for the CPU without arbiter, by route. After `total` drops in a row: 0 go on, 1 technique, 2 ki, 3 side step. */
static inline int ai_r130_other_way(int total) { return total < 5 ? 0 : 1 + total % 3; }

/* A training fight: 3 times in 10 the option least tried in this situation. -1: draw as always. */
static inline int ai_r130_train(const AiL129Table *t, int arch, int st, int dist, const int *w, int roll) {
    int i, b = -1;
    if (!t || !w || roll < 0 || roll % 10 >= 3 || !ai_l129_ok(arch, st, dist, 0)) return -1;
    for (i = 0; i < AI_L129_OPTS; i++) if (w[i] > 0 && (b < 0 || t->arch[arch][st][dist][i].n < t->arch[arch][st][dist][b].n)) b = i;
    return b;
}
/* Pairs in threes: two measured, one to train. */
static inline int ai_r130_is_training(int pair) { return pair >= 0 && pair % 3 == 2; }

/* A lost test: the champion's cells come back; where it knows nothing, half the opinion with a quarter of the tries. */
static inline AiL129Cell ai_r130_fade_cell(AiL129Cell c, int div) {
    c.n = (uint16_t)(c.n / div); c.m16 = (int16_t)(c.n ? c.m16 / 2 : 0); return c;
}
static inline void ai_r130_back(AiL129Table *a, const AiL129Table *champ, int div) {
    AiL129Cell *x = (AiL129Cell *)a; const AiL129Cell *y = (const AiL129Cell *)champ; int i;
    if (!a || div < 1) return;
    for (i = 0; i < (int)(sizeof(*a) / sizeof(AiL129Cell)); i++) x[i] = y && y[i].n ? y[i] : ai_r130_fade_cell(x[i], div);
}

/* One against n: round 129 moved 143 of 256 at most for 1 won of 7. Faster, and as far as four times stronger. */
static inline int ai_r130_solo_q8(const AiR129Solo *s, int foes) {
    static const int base[6] = { 0, 0, 520, 820, 1040, 1220 };
    int f, pm;
    if (foes < 2 || foes > 5) return 0;
    if (!s || s->n[foes] <= 0) return base[foes];
    f = s->n[foes]; pm = (s->won[foes] * 1000 + f / 2) / f;
    return base[foes] + ai_l129_clamp((450 - pm) * 3 * f / ((f + 8) * 2), -300, 512);
}
/* A frozen automatic fight (frames without anyone moving): 1 let the ones in an action go, 2 everybody, 3 end it. */
static inline int ai_r130_unstick(int still, int limit) {
    if (limit <= 0 || still < limit / 12) return 0;
    return still >= limit / 4 ? 3 : still >= limit / 6 ? 2 : 1;
}
#endif
