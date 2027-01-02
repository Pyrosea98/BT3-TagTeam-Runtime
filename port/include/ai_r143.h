/*
 * ai_r143.h -- Round 143: MAX POWER with an ultimate that costs the whole ki bar, techniques learned from wherever they
 * come, the opening of a fight. Pure C99, static inline, integers only. Tested in port/tests/r143/test_r143.c.
 */
#ifndef AI_R143_H
#define AI_R143_H

#define AI_R143_SHORT_KI     25000 /* this much under the ultimate's cost is recharged, not given up */
#define AI_R143_OPENING      20    /* ticks (30 a second) before a CPU may begin a technique */
#define AI_R143_START_WAIT   45    /* a technique asked for and not begun after this was never thrown: no miss */
#define AI_R143_EVAL_WAIT    150

/* MAX POWER, the ki just under the ultimate: may it be charged now? open: the rival flies, lies or reels. */
static inline int ai_r143_recharge(int ki, int ult, int no_reach, int near_d, int safe, int open) {
    if (ult <= 0 || ki >= ult || no_reach) return 0;
    if (near_d > 30 && safe) return 1;
    return ult - ki <= AI_R143_SHORT_KI && near_d > 14 && open;
}
/* The Blast 2 that ends a MAX POWER without its ultimate: not while a short charge would still pay it. */
static inline int ai_r143_give_up(int held, int ki, int ult, int no_reach, int ticks_left) {
    if (held < 90 || ult <= 0 || ki >= ult) return 0;
    if (!no_reach && ult - ki <= AI_R143_SHORT_KI && ticks_left > 75) return 0;
    return 1;
}
/* What to do with the technique being watched: 0 wait, 1 landed, 2 missed, 3 it never began (not counted). */
static inline int ai_r143_verdict(int started, int waited, int dmg) {
    if (dmg > 0) return 1;
    if (!started) return waited >= AI_R143_START_WAIT ? 3 : 0;
    return waited >= AI_R143_EVAL_WAIT ? 2 : 0;
}
static inline int ai_r143_opening(int frame, int human) { return !human && frame >= 0 && frame < AI_R143_OPENING; }
/* Ticks a free fighter may stand before it does something. */
static inline int ai_r143_idle_limit(int band, int d) {
    int lim = band >= 4 ? 20 : band >= 3 ? 30 : 60;
    if (d > 200 && band >= 2) return 6;
    return d > 60 ? lim * 2 / 3 : lim;
}
#endif
