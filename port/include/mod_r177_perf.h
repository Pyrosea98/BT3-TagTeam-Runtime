/* Round 177: what the picture may cost. Pure rules, integers only, for the test. */
#ifndef MOD_R177_PERF_H
#define MOD_R177_PERF_H
/* The texture cache's budget in MB for a card with `vram` MB (0: not known): a sixth of it, 1024 to 2048; 1536 as
   until now when it is not known. */
static inline int r177_tex_budget(int vram) {
    int mb;
    if (vram <= 0) return 1536;
    mb = vram / 6;
    return mb < 1024 ? (vram < 4096 ? (vram / 4 < 256 ? 256 : vram / 4) : 1024) : mb > 2048 ? 2048 : mb;
}
/* The card choked with `held` MB: the budget until it recovers. */
static inline int r177_tex_choked(int budget, int held) {
    int want = held * 3 / 4;
    if (want < 256) want = 256;
    return held < 320 || (budget != 0 && budget <= want) ? budget : want;
}
/* Every R177_CALM pictures without a choke: a quarter back, up to what the card should have. */
#define R177_CALM 3600
static inline int r177_tex_recover(int budget, int full) {
    int b;
    if (full == 0 || budget >= full) return full;
    b = budget + budget / 4 + 32;
    return b > full ? full : b;
}
/* Smooth motion: how many pictures the next tick may show. work: the last ticks' whole work, the pictures in it (us,
   smoothed); pic: one picture (us); tick: what a tick may take (us); cap: what is allowed now; calm: ticks in a row
   with room for twice as many. Half of them at once when the tick does not fit; back only after three seconds. */
typedef struct R177Smooth { int cap, calm; } R177Smooth;
#define R177_SMOOTH_BACK 90
/* The work smoothed (us): one long tick, whatever its length, is not enough to yield; three in a row are. */
static inline int r177_smooth_avg(int avg, int work, int tick) {
    if (work > tick * 3 / 2) work = tick * 3 / 2;
    return avg <= 0 ? work : (avg * 3 + work) / 4;
}
static inline void r177_smooth(R177Smooth *s, int work, int pic, int tick) {
    if (s->cap < 1) s->cap = 1;
    if (s->cap > 1 && work > tick * 96 / 100) {
        s->cap /= 2;
        s->calm = 0;
        return;
    }
    if (s->cap >= 8) return;
    if (work + pic * s->cap < tick * 82 / 100) {
        if (++s->calm >= R177_SMOOTH_BACK) { s->cap *= 2; s->calm = 0; }
    } else {
        s->calm = 0;
    }
}
#endif
