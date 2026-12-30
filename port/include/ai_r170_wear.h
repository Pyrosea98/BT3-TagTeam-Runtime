/* Round 170: the wear of a form is remembered, and when the CPU goes up, holds or comes down (integers only, 30 ticks a
   second). Rules: Neon's review, checked and fitted to this game. A bar at 65 % or more does not break while the fighter keeps
   a quarter of his health, so that is what a worn form needs before it is taken again. */
#ifndef AI_R170_WEAR_H
#define AI_R170_WEAR_H
#define R170_FULL 3000000 /* a bar is kept in thirtieths of the 0..100000 of the game: a rate a second adds up exactly */
#define R170_REST_BASE 2500 /* a second: 40 s from empty to full in base */
#define R170_REST_EASY 1800 /* in a form that does not wear */
#define R170_REST_WORN 1000 /* in another one that does (500 at first: over a minute from 32 % to 65 %) */
#define R170_REST_BENCH 1200
static inline int ai_r170_rate(int bench, int wearing, int tier) {
    return bench ? R170_REST_BENCH : wearing ? R170_REST_WORN : tier <= 0 ? R170_REST_BASE : R170_REST_EASY;
}
static inline int ai_r170_rest(int bar30, int rate) { bar30 += rate; return bar30 > R170_FULL ? R170_FULL : bar30; }
/* seconds left until it can be taken again (0 now) */
static inline int ai_r170_wait(int bar, int min, int rate) { return bar >= min ? 0 : rate <= 0 ? 999 : (min - bar + rate - 1) / rate; }

/* No stronger rival (or nearly): the first step up when it is losing; another only after a while in this form and with 12 more
   points of health gone, or nearly beaten. since: ticks since the last step up (-1 none); hp0: the health it had then. */
static inline int ai_r170_step_ok(int lv, int since, int hp0, int hp, int rivalHp) {
    static const short gap[3] = {600, 450, 360};
    if (since < 0) return 1;
    if (hp <= 25 && hp + 10 <= rivalHp && since >= 300) return 1;
    return since >= gap[lv < 0 ? 0 : lv > 2 ? 2 : lv] && hp0 - hp >= 12;
}
/* The rival is nearly beaten: no form is spent on him. ratio: his power against mine in hundredths. */
static inline int ai_r170_no_need(int lv, int hp, int rivalHp, int ratio) {
    if (hp <= 18) return 0;
    return (rivalHp <= 3 && ratio < 500) || (rivalHp <= (lv >= 2 ? 10 : 8) && ratio <= 200);
}
/* The rival has just gone up: a breath before answering, unless he is twice as strong or it is pressing. */
static inline int ai_r170_breath(int lv, int since, int ratio, int hp) {
    static const short beat[3] = {150, 120, 90};
    return since >= 0 && since < beat[lv < 0 ? 0 : lv > 2 ? 2 : lv] && ratio < 200 && hp > 35;
}
/* The bar at which it comes down by itself. cover: a mate holds the rival, a good moment; alone: more rivals than us. */
static inline int ai_r170_leave_at(int lim, int rivalHp, int cover, int alone) {
    if (lim <= 0) return lim;
    if (rivalHp <= 15) return lim < 8000 ? lim : 8000;
    if (alone) return lim < 22000 ? lim : 22000;
    if (cover && lim < 45000) return 45000;
    return lim;
}
/* Round 171: the form is running out and a mate can come in: per cent of the times it hands over instead of coming down. */
static inline int ai_r171_tag_pct(int lv, int bar, int drops, int hp) {
    static const unsigned char pct[3] = {35, 75, 95};
    if (bar > 30000 || !(drops >= 1 || hp <= 45)) return 0;
    return pct[lv < 0 ? 0 : lv > 2 ? 2 : lv];
}
#endif
