/* Round 167: which form to take, when to leave it and when to take it again (integers only, 30 ticks a second).
   The four bands are the player's idea (climb step by step when the gap is small, go straight to the form that stands
   up to him when it is large); the margins around their limits and the "losing" signal come from Neon's review. */
#ifndef AI_R167_FORMS_H
#define AI_R167_FORMS_H

typedef struct {
    long long pow;  /* the power it enters with */
    int secs;       /* seconds of use it has ahead, 0 = it does not wear or is not known */
    int fragile;    /* 0..2: how often it ended in a collapse (bt3_form_memory.txt) */
} AiR167Cand;

/* rival / own in hundredths, 0..10000, safe up to 9e18 */
static inline int ai_r167_ratio(long long rival, long long own) {
    long long r;
    if (rival <= 0) return 0;
    if (own <= 0) return 10000;
    while (rival > 40000000000000000LL || own > 40000000000000000LL) { rival >>= 1; own >>= 1; }
    if (own <= 0) return 10000;
    r = rival * 100 / own;
    return r > 10000 ? 10000 : (int)r;
}
/* 0 the rival is no stronger, 1 up to 1.5 times, 2 up to 5 times, 3 five times or more. prev: the band it was in with this
   form and this rival (-1 none): it is left only once clearly out of it. */
static inline int ai_r167_band(int ratio, int prev) {
    if (prev == 0 && ratio <= 105) return 0;
    if (prev == 1 && ratio >= 95 && ratio <= 160) return 1;
    if (prev == 2 && ratio >= 140 && ratio < 535) return 2;
    if (prev == 3 && ratio >= 465) return 3;
    return ratio <= 100 ? 0 : ratio <= 150 ? 1 : ratio < 500 ? 2 : 3;
}
/* 15 points of health behind, or a fifth of it gone in the last seconds with hardly an answer */
static inline int ai_r167_losing(int hp, int rivalHp, int lost, int rivalLost) {
    return hp + 15 <= rivalHp || (lost >= 20 && rivalLost < 8);
}
/* The bar (0..100000) under which the CPU leaves a form by itself, and the seconds of use above it. */
static inline int ai_r167_leave_at(int rate, int finishing) {
    int l = rate * (rate >= 1200 ? 35 : 25);
    if (finishing) return 8000;
    return l < 15000 ? 15000 : l > 45000 ? 45000 : l;
}
static inline int ai_r167_useful(int start, int rate, int finishing) {
    int u;
    if (rate <= 0) return 0;
    u = start - ai_r167_leave_at(rate, finishing);
    return u <= 0 ? 0 : u / rate;
}
/* Back up only for 20 s of use (10 to finish or when nothing else stands up to him); a form too short for that even when
   rested asks for 85 % of what it can give. */
static inline int ai_r167_reclimb_ok(int start, int rate, int finishing, int hopeless) {
    int need = finishing || hopeless ? 10 : 20, full;
    if (rate <= 0 || start >= 100000) return 1;
    full = ai_r167_useful(100000, rate, finishing) * 85 / 100;
    if (need > full) need = full;
    return ai_r167_useful(start, rate, finishing) >= need;
}
/* Leave in time although the form below is weaker than the rival: it keeps a fifth of his power and this is no moment to
   hold on (about to finish him, or about to fall). */
static inline int ai_r167_leave_weaker(int bar, int hp, int rivalHp, long long below, long long rival) {
    return bar < 25000 && hp > 20 && rivalHp > 22 && below > 0 && below >= rival / 5;
}
/* Is a the better pick? Both can be taken now. */
static inline int ai_r167_better(int band, int losing, int rivalHp, long long rival, long long own, AiR167Cand a, AiR167Cand b) {
    int ea = a.pow >= rival, eb = b.pow >= rival, rem = rivalHp * 90 / 100, la, lb;
    if ((a.pow > own) != (b.pow > own)) return a.pow > own;
    if (band == 1 && !losing) return a.pow < b.pow;           /* a step */
    if (ea != eb) return ea;
    if (!ea) return a.pow > b.pow;                            /* nobody reaches him: the strongest */
    if (rem < 15) rem = 15;
    la = a.secs <= 0 || a.secs >= rem; lb = b.secs <= 0 || b.secs >= rem;
    if (la != lb) return la;                                  /* both stand up to him: the one that lasts */
    if (!la && a.secs != b.secs && (a.secs * 2 < b.secs || b.secs * 2 < a.secs)) return a.secs > b.secs;
    if (a.fragile != b.fragile) return a.fragile < b.fragile;
    return a.pow < b.pow;                                     /* and then the cheapest */
}
/* A form about to give way that will not be left in time: 6 s of bar or less. */
static inline int ai_r167_last_gasp(int bar, int rate) {
    int l = rate * 6;
    if (l < 6000) l = 6000;
    return rate > 0 && bar > 0 && bar <= l;
}
#endif
