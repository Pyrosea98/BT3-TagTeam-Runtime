/*
 * ai_r132.h -- Round 132: training without a picture. The challenger is frozen while it is measured, six written styles
 * (by Neon, with Gemini's review) to train and to be measured against, and a weighted draw of the rival.
 * Who plays what (a "mode"): 0 the CPU of round 128, 1 what is being learnt, 2 the champion, 3 the frozen challenger,
 * 10..15 a style, 20..27 an old champion.
 * Pure C99, static inline, integers, one loop variable per function.
 */
#ifndef AI_R132_H
#define AI_R132_H
#include "ai_r130.h"
#define AI_R132_STYLES 6  /* 0 rushdown, 1 defensive, 2 zoner, 3 grappler, 4 evade and counter, 5 techniques */
#define AI_R132_OLD    8
#define AI_R132_M_STYLE 10
#define AI_R132_M_OLD   20
#define AI_R132_RIVALS 24

/* [style][close, mid][rival's state][option]; at mid range only ki, Blast 2 and dash in exist. */
static const uint8_t AI_R132_STYLE_WEIGHTS[AI_R132_STYLES][2][AI_L129_STATES][AI_L129_OPTS] = {
    /* 0: Aggressive (rushdown) */
    {
        { /* close: 0 probe, 1 short, 2 long, 3 smash, 4 grab, 5 ki, 6 B2, 7 evade */
            {  5, 25, 45, 10,  0,  0, 15,  0 }, /* 0 reeling */
            { 15, 30, 30, 10,  5,  0,  5,  5 }, /* 1 free */
            { 15, 35, 15, 10,  0,  0, 10, 15 }, /* 2 attacking */
            { 10, 30, 30, 15,  5,  0,  5,  5 }, /* 3 dashing */
            {  5, 20, 45, 15,  5,  0, 10,  0 }, /* 4 charging */
            {  5, 10,  5, 40, 30,  0,  5,  5 }  /* 5 guarding */
        },
        { /* mid: ONLY 5, 6, 7 non-zero */
            { 0,0,0,0,0,  5, 25, 70 },
            { 0,0,0,0,0, 10, 15, 75 },
            { 0,0,0,0,0, 15, 25, 60 },
            { 0,0,0,0,0, 10, 20, 70 },
            { 0,0,0,0,0,  5, 20, 75 },
            { 0,0,0,0,0, 10, 15, 75 }
        }
    },
    /* 1: Defensive (guard / safe punish) */
    {
        {
            { 10, 45, 20, 10,  0,  5, 10,  0 },
            { 35, 20,  5,  5,  5, 10,  5, 15 },
            { 10, 10,  0,  5,  0,  5,  5, 65 },
            { 25, 15,  0,  5,  0, 15,  5, 35 },
            { 10, 30, 15, 10,  0, 15, 20,  0 },
            { 35, 10,  0, 10, 15, 10,  0, 20 }
        },
        {
            { 0,0,0,0,0, 40, 40, 20 },
            { 0,0,0,0,0, 55, 25, 20 },
            { 0,0,0,0,0, 50, 35, 15 },
            { 0,0,0,0,0, 55, 30, 15 },
            { 0,0,0,0,0, 45, 35, 20 },
            { 0,0,0,0,0, 60, 25, 15 }
        }
    },
    /* 2: Zoner (distance / ki) */
    {
        {
            {  5, 15,  5,  5,  0, 35, 35,  0 },
            { 15,  5,  0,  5,  0, 45, 20, 10 },
            {  5,  5,  0,  0,  0, 35, 15, 40 },
            { 10,  5,  0,  0,  0, 50, 20, 15 },
            {  5,  5,  0,  0,  0, 40, 50,  0 },
            { 15,  5,  0, 10,  5, 45, 10, 10 }
        },
        {
            { 0,0,0,0,0, 45, 50,  5 },
            { 0,0,0,0,0, 65, 30,  5 },
            { 0,0,0,0,0, 60, 35,  5 },
            { 0,0,0,0,0, 65, 30,  5 },
            { 0,0,0,0,0, 50, 45,  5 },
            { 0,0,0,0,0, 70, 25,  5 }
        }
    },
    /* 3: Grappler (grab-heavy) */
    {
        {
            {  5, 20, 15, 20, 30,  0, 10,  0 },
            { 15, 10,  5, 15, 45,  0,  5,  5 },
            { 10, 10,  5, 15, 25,  0,  5, 30 },
            { 10, 10,  5, 15, 45,  5,  5,  5 },
            {  5, 10, 10, 15, 50,  0, 10,  0 },
            {  5,  0,  0, 20, 70,  0,  0,  5 }
        },
        {
            { 0,0,0,0,0, 10, 10, 80 },
            { 0,0,0,0,0, 10,  5, 85 },
            { 0,0,0,0,0, 15, 10, 75 },
            { 0,0,0,0,0, 10, 10, 80 },
            { 0,0,0,0,0,  5, 10, 85 },
            { 0,0,0,0,0, 10,  5, 85 }
        }
    },
    /* 4: Evade & Counter */
    {
        {
            { 10, 35, 30, 10,  5,  0, 10,  0 },
            { 30, 25,  5,  5,  5,  5,  5, 20 },
            {  5, 10,  0,  0,  0,  5,  5, 75 },
            { 20, 20,  5,  5,  0,  5,  5, 40 },
            { 15, 35, 20, 10,  5,  5, 10,  0 },
            { 25, 15,  0, 10, 20,  5,  0, 25 }
        },
        {
            { 0,0,0,0,0, 25, 25, 50 },
            { 0,0,0,0,0, 35, 20, 45 },
            { 0,0,0,0,0, 40, 25, 35 },
            { 0,0,0,0,0, 35, 20, 45 },
            { 0,0,0,0,0, 25, 25, 50 },
            { 0,0,0,0,0, 40, 15, 45 }
        }
    },
    /* 5: Techniques (Blast 2 focus) */
    {
        {
            {  0, 10, 10,  5,  0,  5, 70,  0 },
            { 15, 10,  5, 10,  5, 15, 35,  5 },
            {  5,  5,  0,  5,  0, 15, 35, 35 },
            { 10,  5,  5, 10,  0, 15, 45, 10 },
            {  0,  5,  5,  5,  0, 10, 75,  0 },
            { 10,  5,  0, 30, 15, 10, 25,  5 }
        },
        {
            { 0,0,0,0,0, 15, 75, 10 },
            { 0,0,0,0,0, 20, 70, 10 },
            { 0,0,0,0,0, 25, 65, 10 },
            { 0,0,0,0,0, 20, 70, 10 },
            { 0,0,0,0,0, 10, 80, 10 },
            { 0,0,0,0,0, 25, 65, 10 }
        }
    }
};

/* The odds of a style, with what cannot be done now taken out. */
static inline void ai_r132_style(int style, const AiR129In *in, int mid, int far_close, int back, int *w) {
    int i, s;
    if (!in || !w) return;
    style = style < 0 || style >= AI_R132_STYLES ? 0 : style;
    s = in->state < 0 || in->state >= AI_L129_STATES ? 1 : in->state;
    for (i = 0; i < AI_L129_OPTS; i++) w[i] = AI_R132_STYLE_WEIGHTS[style][mid ? 1 : 0][s][i];
    if (!in->super_ready) w[6] = 0;
    if (!in->ki_ok) w[5] = 0;
    if (in->giant_rival) w[4] = 0;
    if (!mid && back) w[7] = 0;
    if (!mid && far_close) w[2] = w[3] = 0;
}

/* Who to train or be measured against: a mode and its weight. */
typedef struct { int n, mode[AI_R132_RIVALS], w[AI_R132_RIVALS]; } AiR132Rivals;
static inline int ai_r132_mode_ok(int m, int olds) {
    return m == 0 || m == 2 || (m >= AI_R132_M_STYLE && m < AI_R132_M_STYLE + AI_R132_STYLES) ||
           (m >= AI_R132_M_OLD && m < AI_R132_M_OLD + AI_R132_OLD && m - AI_R132_M_OLD < olds);
}
static inline void ai_r132_rival_add(AiR132Rivals *r, int mode, int w) {
    if (!r || r->n < 0 || r->n >= AI_R132_RIVALS || w <= 0 || !ai_r132_mode_ok(mode, AI_R132_OLD)) return;
    r->mode[r->n] = mode; r->w[r->n] = w > 100000 ? 100000 : w; r->n++;
}
static inline int ai_r132_rival_pick(const AiR132Rivals *r, int roll, int fallback) {
    int i, sum = 0;
    if (!r || roll < 0) return fallback;
    for (i = 0; i < r->n && i < AI_R132_RIVALS; i++) sum += r->w[i];
    if (sum <= 0) return fallback;
    roll %= sum;
    for (i = 0; i < r->n && i < AI_R132_RIVALS; i++) { if (roll < r->w[i]) return r->mode[i]; roll -= r->w[i]; }
    return fallback;
}
/* Who a side plays as in a pair. `mine`: the side being measured (or trained). Against the champion the sides switch
   in the repeat; against anybody else the rival stays and the challenger gives its place to the champion, so what is
   measured is how much better than the champion it does against that same rival. */
static inline int ai_r132_side_mode(int phase, int mine, int training, int rival, int champ) {
    if (training) return ((phase == 2) ^ (mine != 0)) ? 1 : rival;
    if (rival == champ) return ((phase == 2) ^ (mine != 0)) ? 3 : champ;
    return !mine ? rival : phase == 2 ? champ : 3;
}
#endif
