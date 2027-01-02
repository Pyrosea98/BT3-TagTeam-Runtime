/*
 * ai_r129.h -- Round 129: what the CPU would do in each situation before learning anything (the rules of Neon and
 * Gemini's review of the logs), the ki of a last-moment ultimate, and the lone fighter against several.
 * Pure C99, static inline, integers, one loop variable per function.
 */
#ifndef AI_R129_H
#define AI_R129_H
#include "ai_learn_r129.h"

/* The odds of each option up close (0..100 or so): logged, 73 % of the routes begun on a reeling rival land and 42 %
   of the rest; a third began into the rival's own attack. */
typedef struct { int state, super_ready, ki_ok, giant_rival, flanked, charged_rival; } AiR129In;
static inline void ai_r129_close(const AiR129In *in, int *w) {
    static const unsigned char k[AI_L129_STATES][AI_L129_OPTS] = {
        /* probe short long smash grab ki super evade */
        {  0, 54, 34,  8,  0,  0,  5,  0 }, /* reeling: straight in */
        { 16, 50, 18, 10,  4,  4,  4,  2 }, /* free (round 141: ki and a technique too, +9 and +15 per mille over the rest) */
        {  8, 30,  4,  4,  2,  0,  4, 50 }, /* attacking: not a blind trade */
        { 10, 36,  6, 14,  4,  0,  0, 30 }, /* dashing in */
        {  4, 46, 26, 14,  4,  0,  6,  0 }, /* charging ki */
        {  8, 14,  4, 36, 34,  2,  0,  2 }, /* guarding */
    };
    int i, s = in->state < 0 || in->state >= AI_L129_STATES ? 1 : in->state;
    for (i = 0; i < AI_L129_OPTS; i++) w[i] = k[s][i];
    if (!in->super_ready) w[6] = 0;
    if (!in->ki_ok) w[5] = 0;
    if (in->giant_rival) w[4] = 0;
    if (in->flanked) { w[2] /= 2; w[3] /= 2; w[7] += w[7] / 3 + 4; } /* a second rival within 16: short and out */
}
/* From mid range: dash in, ki, Blast 2. */
static inline void ai_r129_mid(const AiR129In *in, int *w) {
    int i;
    for (i = 0; i < AI_L129_OPTS; i++) w[i] = 0;
    w[7] = in->state == 2 ? 60 : 80;
    if (in->ki_ok) w[5] = in->state == 2 ? 6 : 14;
    if (in->super_ready) w[6] = in->state == 0 || in->state == 4 ? 22 : 12; /* round 141 (3): 1,900 of them, +35 per mille over a dash in, in both halves of the diary and at any health */
    if (in->flanked) w[6] /= 3;
}
static inline int ai_r129_draw(const int *w, int roll) { /* roll: 0.. any */
    int i, sum = 0;
    for (i = 0; i < AI_L129_OPTS; i++) sum += w[i];
    if (sum <= 0) return -1;
    roll %= sum; if (roll < 0) roll += sum;
    for (i = 0; i < AI_L129_OPTS; i++) { if (roll < w[i]) return i; roll -= w[i]; }
    return -1;
}

/* In MAX POWER the ki stopped 3 to 7 units under an ultimate of 100000: the last 10 are given. */
static inline int ai_r129_forgive(int ki, int cost) { return cost > 0 && ki < cost && cost - ki <= 10 ? cost : ki; }

/* One against n: how much stronger he is drawn (log2, Q8), from what the lone ones have won so far. */
typedef struct { int n[6], won[6]; } AiR129Solo;
static inline void ai_r129_solo_add(AiR129Solo *s, int foes, int won) {
    if (!s || foes < 2 || foes > 5 || s->n[foes] >= 1000000) return;
    if (s->n[foes] >= 200) { s->n[foes] = s->n[foes] * 9 / 10; s->won[foes] = s->won[foes] * 9 / 10; }
    s->n[foes]++; if (won) s->won[foes]++;
}
static inline int ai_r129_solo_q8(const AiR129Solo *s, int foes) {
    static const int base[6] = { 0, 0, 520, 820, 1040, 1220 };
    int f, pm;
    if (foes < 2 || foes > 5) return 0;
    if (!s || s->n[foes] <= 0) return base[foes];
    f = s->n[foes]; pm = (s->won[foes] * 1000 + f / 2) / f;
    return base[foes] + ai_l129_clamp((450 - pm) * f / ((f + 20) * 2), -220, 260);
}
#endif
