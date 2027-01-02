/*
 * mech_r214.h -- Round 214: Beerus by percentages and the echo of the God. Pure (whole numbers only).
 * The scale: 1000 steps are ten times the power. 0 = 50M, 6000 = 50B (0.001 %), 11000 = 5T (100 %). Under 6000 he is
 * only playing: it lets him face the fighters of Namek, the androids and Buu on even terms.
 */
#ifndef MECH_R214_H
#define MECH_R214_H
#define MECH_R214_HZ 30
#define MECH_R214_SEEN 6000   /* 0.001 %, 50B */
#define MECH_R214_WHOLE 11000 /* 100 %, 5T */
#define MECH_R214_LEAST -5000 /* 500: the saga of the Saiyans (round 215) */
#define MECH_R214_GAP 1000    /* ten times: a blow can startle him */
#define MECH_R214_WIN 90      /* three seconds */
#define MECH_R214_WIN_PM 120  /* at most 12 % of his life in them while he is startled */

static inline int mech_r214_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }

/* 10^(i/20) * 1000 */
static const int kMechR214Man[21] = {1000, 1122, 1259, 1413, 1585, 1778, 1995, 2239, 2512, 2818, 3162, 3548, 3981, 4467, 5012, 5623, 6310, 7079, 7943, 8913, 10000};

static inline long long mech_r214_power(int pos) {
    long long p = 50000; /* 50M / 1000 */
    int d, r, i;
    if (pos < 0) return mech_r214_power((pos < MECH_R214_LEAST ? MECH_R214_LEAST : pos) + 5000) / 100000;
    pos = mech_r214_clamp(pos, 0, MECH_R214_WHOLE);
    for (d = pos / 1000; d > 0; d--) p *= 10;
    r = pos % 1000; i = r / 50;
    return p * (kMechR214Man[i] + (kMechR214Man[i + 1 > 20 ? 20 : i + 1] - kMechR214Man[i]) * (r % 50) / 50);
}
/* the last step whose power is not over p */
static inline int mech_r214_pos(long long p) {
    int lo = 0, hi = MECH_R214_WHOLE - MECH_R214_LEAST, m;
    if (p <= mech_r214_power(MECH_R214_LEAST)) return MECH_R214_LEAST;
    if (p < mech_r214_power(0)) hi = -MECH_R214_LEAST - 1;
    while (lo < hi) { m = (lo + hi + 1) / 2; if (mech_r214_power(m + MECH_R214_LEAST) <= p) lo = m; else hi = m - 1; }
    return lo + MECH_R214_LEAST;
}

/* Traje 1 .. 8: where he starts and how far he goes */
typedef struct { int floor, top; } MechR214Suit;
static inline MechR214Suit mech_r214_suit(int costume) {
    static const MechR214Suit s[8] = {
        {  6000, 11000 }, /* 0.001 % -> 100 %: the whole Destroyer */
        {  4301,  6000 }, /* 1B -> 50B (0.001 %): for the Super Saiyans */
        {  6146,  7000 }, /* 70B -> 0.01 % */
        {  6602,  7699 }, /* 200B -> 0.05 % */
        {  6903,  8301 }, /* 400B -> 0.2 % */
        {  7301,  9301 }, /* 1.000B -> 2 % */
        {  8000, 10000 }, /* 5.000B -> 10 % */
        {  9000, 10398 }, /* 1 % -> 25 % (the other one is 1T, 20 %) */
    };
    return s[costume >= 0 && costume < 8 ? costume : 0];
}
static inline int mech_r214_elite(long long rival);
/* Every Traje comes down to a weaker rival, a little under what he will want: its own floor is for the strong ones (round 215). */
static inline int mech_r214_start(int costume, long long rival) {
    int f = mech_r214_suit(costume).floor, p;
    if (rival <= 0) return f;
    if (rival >= mech_r214_power(10000)) return f;
    p = 70 * (100 + mech_r214_elite(rival)) / 100;
    p = mech_r214_pos(rival / 100 * p + rival % 100 * p / 100);
    return p < f ? p : f;
}
/* 0 dreaming, 1 one finger, 2 half asleep, 3 bored, 4 playing, 5 interested, 6 entertained, 7 the Destroyer */
static inline int mech_r214_stage(int pos) { return pos < 3000 ? 0 : pos < 5000 ? 1 : pos < 6000 ? 2 : pos >= 10000 ? 7 : 3 + (pos - 6000) / 1000; }

/* His life: it grows with him (the share he has left is kept by the caller). */
static inline int mech_r214_health(int pos) {
    static const int h[12] = {130000, 185000, 260000, 360000, 450000, 520000, 600000, 800000, 1100000, 1650000, 5200000, 14006645};
    int i, r;
    if (pos < 0) return 130000 + 18 * (pos < MECH_R214_LEAST ? MECH_R214_LEAST : pos);
    pos = mech_r214_clamp(pos, 0, MECH_R214_WHOLE);
    i = pos / 1000; r = pos % 1000;
    return i >= 11 ? h[11] : h[i] + (h[i + 1] - h[i]) / 1000 * r + (h[i + 1] - h[i]) % 1000 * r / 1000;
}

/* What he wants: 80 % of all the rivals together (round 218; it was the strongest and a little more), 100 % hurt, 120 % at
   the end. extra: what they have not shown yet, at most a quarter. */
static inline int mech_r214_mult(int hp, int extra) {
    return (hp > 65 ? 80 : hp > 35 ? 100 : 120) * (100 + mech_r214_clamp(extra, -50, 280)) / 100;
}
static inline long long mech_r214_sum(long long a, long long b) { const long long m = 1900000000000000000LL; return a <= 0 ? b > 0 ? b : 0 : b <= 0 ? a : a > m - b ? m : a + b; }
/* With mates he answers for his part only, never for less than the strongest. */
static inline long long mech_r214_share(long long sum, long long top, int mates) { long long p = sum / (1 + (mates > 0 ? mates : 0)); return p > top ? p : top; }
/* ten times more in reserve: 10 %; 25 % at most */
static inline int mech_r214_reach(long long live, long long best) { return live <= 0 || best <= live ? 0 : mech_r214_clamp((mech_r214_pos(best) - mech_r214_pos(live)) / 100, 0, 25); }
/* Measured: Ultra Instinct slips so much that he lost every fight at twice its power (a fixed Beerus at 3.3 times wins
   about half), so over 500B he takes them more seriously: three times as much at the top. */
static inline int mech_r214_elite(long long rival) {
    int p = mech_r214_pos(rival); /* and the other way: his blows are so good that at 80 % he won 21 of 21 under 50B, so there he wants half */
    return p <= 6000 ? -50 : p < 7500 ? (p - 6000) * 85 / 1500 - 50 : mech_r214_clamp((p - 7000) / 12, 0, 230);
}
static inline long long mech_r214_mul_pct(long long p, int pct) { return p / 100 * pct + p % 100 * pct / 100; }

typedef struct {
    int on, pos, sub, low, cap, want;   /* sub: thirtieths of a step */
    int pool, poolT;                    /* steps owed by the blows taken, and how many this second */
    int neck;                           /* ticks he stays at a door (a new ten times) */
    int win, winPm;                     /* the startle: ticks left and life lost in them */
    int scares, peak;
    int joy, joyRest, joyT, joyPm, joyN; /* round 216: a good fight: ticks left, until the next one, the blows of these three seconds */
    int idle, bored, boredAt;            /* nobody hits him: ticks, and where he was when he got bored */
    long long seen;                      /* the strongest rival's power a moment ago */
    /* round 218: the game is over (1, for a while, again and again) and the Destroyer (2, until the end) */
    int game, left, len, rest, times, tired, guard, armed, armedT;
    int age, slot[12], slotT, at, hitAt[16], first, corner; /* the last six seconds, and who hit him when */
    int foes, lost, calm, owed, healed, healSub, hurt, fx;        /* the life of this beating, and what of it comes back */
} MechR214;

static inline void mech_r214_reset(MechR214 *s) { MechR214 z = {0}; *s = z; }
static inline void mech_r214_begin(MechR214 *s, int costume, long long rival) {
    mech_r214_reset(s); s->on = 1; s->cap = mech_r214_suit(costume).top;
    s->pos = s->low = s->want = s->peak = mech_r214_start(costume, rival);
}
#define MECH_R214_OVER_PCT 145 /* of all of them together, for a while */
#define MECH_R214_LAST_PCT 130 /* less, and for good */
#define MECH_R214_OVER_REST 900
#define MECH_R214_TIRED 105    /* three seconds and a half without interest: the gap to answer him */
#define MECH_R214_HEAL_MAX 200 /* thousandths of his life in a whole fight */
static inline int mech_r214_goal(const MechR214 *s, long long rival, int hp, int extra) {
    int k;
    if (rival <= 0) return s->pos;
    k = mech_r214_elite(rival); if (s->foes >= 2 && k < -20) k = -20; /* measured: two of the Z at half measures beat him */
    extra = mech_r214_clamp(extra, 0, 25) + k;
    hp = s->game ? (s->game == 1 ? MECH_R214_OVER_PCT : MECH_R214_LAST_PCT) * mech_r214_mult(100, extra) / 80 : mech_r214_mult(hp, extra) * (s->tired > 0 ? 85 : 100) / 100;
    return mech_r214_clamp(mech_r214_pos(mech_r214_mul_pct(rival > 1900000000000000000LL ? 1900000000000000000LL : rival, hp)), s->low, s->cap);
}
static inline int mech_r214_up(MechR214 *s, int steps) { /* 1: he went through a door */
    int was = s->pos, next = was + steps;
    if (next > s->want) next = s->want;
    if (next <= was) return 0;
    if (was / 1000 != next / 1000 && next >= MECH_R214_SEEN) { s->pos = next / 1000 * 1000; s->neck = s->game ? 4 : 18; s->sub = 0; if (s->pos > s->peak) s->peak = s->pos; return 1; }
    s->pos = next; if (next > s->peak) s->peak = next;
    return 0;
}
static inline int mech_r214_six(const MechR214 *s) { int i, n = 0; for (i = 0; i < 12; i++) n += s->slot[i]; return n; }
/* who: 0..15, -1 nobody knows. The share of a blow that reaches him: two at once do not add up as two. */
static inline int mech_r214_armour(MechR214 *s, int who) {
    static const int many[5] = {100, 100, 54, 52, 50}; /* measured: with more power than two together he still lost to them */
    int p = s->game ? 85 : s->tired > 0 ? 120 : 100;
    if (s->guard > 0) return 0;
    p = p * many[mech_r214_clamp(s->foes, 0, 4)] / 100;
    if (who < 0 || who > 15) return p;
    if (s->first > 0 && s->first != who + 1 && s->hitAt[s->first - 1] && s->age + 1 - s->hitAt[s->first - 1] <= 30) p = p * 65 / 100;
    else s->first = who + 1;
    return p;
}
/* and his own blows against several: he does not play with them one by one */
static inline int mech_r214_reply(const MechR214 *s) { return s->foes >= 2 && s->tired <= 0 ? 125 : 100; }
static inline void mech_r214_note(MechR214 *s, int who, int pm) { /* what he lost in the end */
    if (pm <= 0) return;
    s->slot[s->at] += pm; s->lost += pm; s->calm = 0; s->hurt = 45;
    if (who >= 0 && who <= 15) s->hitAt[who] = s->age + 1;
}
static inline void mech_r214_enter(MechR214 *s, int game, int foes) {
    int i, can = MECH_R214_HEAL_MAX - s->healed, most = game == 1 ? 50 : 120;
    s->game = game; s->len = s->left = game == 1 ? foes <= 1 ? 360 : foes == 2 ? 450 : 540 : 0;
    s->times++; s->tired = 0; s->guard = 12; s->armed = 0; s->corner = 0; s->bored = 0; s->idle = 0; s->joy = 0; s->win = 0; s->winPm = 0;
    s->owed = s->lost < most ? s->lost : most; if (s->owed > can) s->owed = can;
    s->lost = 0; s->hurt = 0; s->healSub = 0; for (i = 0; i < 12; i++) s->slot[i] = 0;
}
#define MECH_R219_WORN 60
/* A tick of his patience. level: the rivals' power over his, %; last: the life of the only rival left (100 with more);
   ready: nothing that must not be cut is going on. 1 or 2: it begins now; 3: he loses interest. */
static inline int mech_r214_patience(MechR214 *s, int hp, int foes, int level, int last, int ready) {
    int i, n = 0, want = 0, six;
    if (!s->on) return 0;
    s->age++; s->foes = foes;
    if (++s->slotT >= 15) { s->slotT = 0; s->at = (s->at + 1) % 12; s->slot[s->at] = 0; }
    if (s->guard > 0) s->guard--;
    if (s->hurt > 0) s->hurt--;
    if (s->tired > 0) s->tired--;
    if (s->rest > 0) s->rest--;
    if (++s->calm >= 300) s->lost = 0;
    for (i = 0; i < 16; i++) if (s->hitAt[i] && s->age + 1 - s->hitAt[i] <= 60) n++;
    s->corner = mech_r214_clamp(s->corner + (n >= 2 ? 1 : -1), 0, 90);
    if (s->game == 1 && --s->left <= 0) { s->game = 0; s->rest = MECH_R214_OVER_REST; s->tired = MECH_R214_TIRED; s->owed = 0; return 3; }
    if (s->game == 2 || foes <= 0) return 0;
    if (s->armed && --s->armedT <= 0) s->armed = 0;
    if (s->age >= 240 && !(foes == 1 && last <= 12)) {
        six = mech_r214_six(s);
        if (hp <= 30 && level >= 20) want = 2;
        else if (!s->times && foes >= 3 && hp <= MECH_R219_WORN && level >= 20 && six > 0) want = 1; /* round 219: three or more wear him down little by little */
        else if (!s->game && s->rest <= 0 && (six >= (hp > 80 ? 250 : 180) || (s->corner >= 60 && hp <= 85 && six >= 60))) want = s->times >= 2 ? 2 : 1;
        if (want > s->armed) { s->armed = want; s->armedT = 180; }
    }
    if (!s->armed || !ready) return 0;
    want = s->armed; mech_r214_enter(s, want, foes); return want;
}
/* thousandths of his life that come back in this tick */
static inline int mech_r214_heal(MechR214 *s) {
    int k;
    if (!s->game || s->owed <= 0 || (s->game == 1 && s->hurt > 0)) return 0;
    s->healSub += s->game == 1 ? 6 : 40; k = s->healSub / 30; s->healSub %= 30; /* 5 % in about eight seconds, 12 % in three */
    if (k > s->owed) k = s->owed;
    s->owed -= k; s->healed += k; return k;
}
#define MECH_R214_JOY 300       /* ten seconds climbing half again as fast, never over what he wants */
#define MECH_R214_BORED 450     /* fifteen seconds without a blow */
#define MECH_R214_BORED_DROP 500 /* half a plate */
static inline void mech_r214_enjoy(MechR214 *s) {
    s->idle = 0; s->bored = 0;
    if (s->joyRest > 0 || s->game) return;
    s->joy = MECH_R214_JOY; s->joyRest = MECH_R214_JOY + 600; s->joyPm = 0; s->joyN = 0; s->joyT = 0;
}
/* a tick; rival <= 0: nobody in front. 1: through a door */
static inline int mech_r214_tick(MechR214 *s, long long rival, int hp, int extra) {
    int gap, rate, k;
    if (!s->on) return 0;
    if (s->win > 0 && --s->win == 0) s->winPm = 0;
    if (++s->poolT >= MECH_R214_HZ) s->poolT = 0;
    if (rival > 0) s->want = mech_r214_goal(s, rival, hp, extra);
    if (s->joy > 0) s->joy--;
    if (s->joyRest > 0) s->joyRest--;
    if (s->joyT > 0 && --s->joyT == 0) { s->joyPm = 0; s->joyN = 0; }
    if (s->game) s->idle = 0;
    if (rival > 0) { if (s->seen > 0 && rival / 3 * 2 >= s->seen) mech_r214_enjoy(s); s->seen = rival; } /* a stronger form */
    if (rival > 0 && ++s->idle >= MECH_R214_BORED && !s->bored) { s->bored = 1; s->boredAt = s->pos; s->joy = 0; s->sub = 0; }
    if (s->bored) { /* he lets go, a little */
        int stop = mech_r214_clamp(s->boredAt - MECH_R214_BORED_DROP, MECH_R214_LEAST, MECH_R214_WHOLE);
        s->pool = 0; s->sub += 60; k = s->sub / MECH_R214_HZ; s->sub %= MECH_R214_HZ;
        s->pos -= k; if (s->pos < stop) s->pos = stop;
        return 0;
    }
    gap = s->want - s->pos;
    if (gap < 0) {
        int stop = s->peak - 1000;
        s->pool = 0; s->sub -= 60;
        if (s->sub <= -MECH_R214_HZ) { s->pos += s->sub / MECH_R214_HZ; s->sub %= MECH_R214_HZ; if (s->pos < s->want) s->pos = s->want; if (s->pos < stop) s->pos = stop; if (s->pos < s->low) s->pos = s->low; }
        return 0;
    }
    if (s->sub < 0) s->sub = 0;
    if (!gap) { s->pool = 0; s->sub = 0; return 0; }
    if (s->neck > 0) { s->neck--; return 0; }
    rate = gap >= 3000 ? 500 : gap >= 1300 ? 350 : gap >= 500 ? 180 : 80;
    if (s->joy > 0) rate += rate / 2;
    if (s->game) rate = gap > 600 ? gap : 600; /* three seconds, however far */
    if (s->pool > 0) { k = s->pool < 9 ? s->pool : 9; s->pool -= k; rate += k * MECH_R214_HZ; }
    s->sub += rate; k = s->sub / MECH_R214_HZ; s->sub %= MECH_R214_HZ;
    return mech_r214_up(s, k);
}
/* A blow of pm thousandths of his life reaches him: how many of them he takes. *door as in the tick. */
static inline int mech_r214_hit(MechR214 *s, int pm, int *door) {
    int gap = s->want - s->pos;
    *door = 0;
    if (!s->on || pm <= 0) return pm;
    s->pool = mech_r214_clamp(s->pool + 80, 0, 250); s->idle = 0; s->bored = 0;
    s->joyT = MECH_R214_WIN; s->joyPm += pm; s->joyN++;
    if (s->joyN >= 4 && s->joyPm >= 90) mech_r214_enjoy(s); /* a good string of blows */
    if (gap < MECH_R214_GAP || s->game) { s->win = 0; s->winPm = 0; return pm; }
    if (s->win <= 0) { s->win = MECH_R214_WIN; s->winPm = 0; }
    if (s->winPm + pm > MECH_R214_WIN_PM) {
        if (s->winPm >= 1000) return (pm + 9) / 10; /* what is left of it: a tenth */
        pm = MECH_R214_WIN_PM - s->winPm; if (pm < 1) pm = 1;
        { s->scares++; *door = mech_r214_up(s, gap >= 3000 ? 1200 : 600); s->winPm = 1000; } /* once in each startle */
        return pm;
    }
    s->winPm += pm;
    return pm;
}

/* The echo of the God: what the body keeps from him. who 0 Goku, 1 Vegeta; tier 0 the base, then SSJ, SSJ2, SSJ3. */
static inline long long mech_r214_echo_power(int who, int tier) {
    static const long long p[4] = {110000000000LL, 5500000000000LL, 11000000000000LL, 44000000000000LL};
    return tier < 0 || tier > (who ? 2 : 3) ? 0 : p[tier];
}
static inline int mech_r214_echo_ticks(int who) { return (who ? 10 : 15) * MECH_R214_HZ; }
#endif
