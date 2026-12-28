/* Round 149: the guest with the wheel. He adapts to whatever hits him. Pure: whole numbers, no game types, 30 ticks a
   second (the fight's own step).
   - Five kinds of blow: 0 melee, 1 ki blasts, 2 energy techniques, 3 cutting / rushing techniques, 4 ultimates. Each
     one he takes fills the wheel (25 % the first of a kind since the last turn, 20 % the next, 2 % a second of
     analysis). A full wheel turns: what fed it most is learnt one level deeper (I / II / III: 35 / 65 / 85 % of it
     avoided; ultimates 70 % at most). A turn needs its time: 12 s the first, 1.5 s more each one after it; several
     rivals feed the same wheel, so they do not turn it faster.
   - His power is a share of the strongest rival that has hit him, never lower than before: 30, 45, 60, 72, 84, 94,
     102, 108, 115 % by turns, then 1 % more each turn. Round 158: there is no fixed limit any more, only a pace: he
     reaches ten times what he had when he is first hit and five times more at each turn, however strong the rival; and
     between turns he goes up a quarter of the next step as the wheel fills. So a huge gap is closed turn by turn.
   - Each turn heals: 10, 8, 6, 5 %, then 3 % of his whole health at the least; since round 151, 35 to 55 % of all he has
     lost if that is more: a third at once, the rest in three seconds. Once he has adapted he also mends by himself
     after four seconds without a blow, faster with each turn.
     Turn 4: his blows go through half the guard. Turn 6: his ultimate cuts
     through what the rival resists. Turn 8: the wheel stays alight. Once a fight, a mortal blow of a kind he already
     knows leaves him standing; round 158: he comes back with 12 % of his health and 4 % more for each turn (44 % at the
     most), over three seconds. A rival fifty times stronger can wake it before he knows a thing.
   - Round 158: he reads habits too, three levels each: who guards all the time (his blows go through it more and more)
     and who keeps running away (the wheel needs less time). From the eighth turn on what he knows still improves,
     less each time: 68 % at the very most, nothing makes him untouchable. */
#ifndef MECH_R149_H
#define MECH_R149_H
#define MECH_R149_HZ 30
#define MECH_R149_KINDS 5
#define MECH_R149_FIRST 10 /* round 158: the most he grows at the first blow, and at each turn */
#define MECH_R149_STEP 5
#define MECH_R149_HABITS 2 /* 0 the rival guards, 1 he runs away */
#define MECH_R149_STAND (45 * MECH_R149_HZ / 30)
#define MECH_R149_FULL 8
#define MECH_R149_NEW_PM 250
#define MECH_R149_AGAIN_PM 200
#define MECH_R149_TIME_PM 20
#define MECH_R149_TECH_PM 200
#define MECH_R149_TECH_CD (25 * MECH_R149_HZ)
#define MECH_R149_TOP 9200000000000000000LL
typedef struct {
    int turns, fill, wait, sec, techCd, saved, awake, lastKind, taught;
    int known[MECH_R149_KINDS], fed[MECH_R149_KINDS];
    long long ref, power; /* the strongest that has hit him; what he fights with (0: his own) */
    int angle;            /* the wheel over his head, 1/256 of a degree */
    int owed, dose, calm; /* round 151: health still to come from the last turn, each tick's share, ticks without a blow */
    long long now;        /* round 158: with the part of the next step the wheel has already filled */
    int habit[MECH_R149_HABITS], seen[MECH_R149_HABITS], read, stand; /* levels, ticks since the last turn, the last one learnt (-1), ticks on his feet for sure */
} MechR149;

/* How hard he is, measured in fights without a screen (4 steps; 0 as first planned, where
   he won nine fights of ten; 3, the one he comes with, about six of ten): the wait, what he avoids, the heal. */
static int mech_r149_soft = 3;
static inline int mech_r149_step(void) { return mech_r149_soft < 0 ? 0 : mech_r149_soft > 3 ? 3 : mech_r149_soft; }
static inline int mech_r149_wait(int turns) {
    static const short w[4][2] = {{360, 45}, {420, 60}, {450, 75}, {480, 90}};
    return w[mech_r149_step()][0] + turns * w[mech_r149_step()][1];
}
static inline int mech_r149_pct(int turns) {
    static const unsigned char p[9] = {30, 45, 60, 72, 84, 94, 102, 108, 115};
    return turns > 8 ? 115 + (turns - 8 > 85 ? 85 : turns - 8) : p[turns < 0 ? 0 : turns];
}
static inline int mech_r149_avoid(int kind, int level) {
    static const unsigned char a[4][4] = {{0, 35, 65, 85}, {0, 28, 50, 70}, {0, 22, 40, 58}, {0, 15, 30, 45}}, u[4] = {70, 60, 50, 40};
    int p = mech_r149_step(), v = a[p][level < 0 ? 0 : level > 3 ? 3 : level];
    return kind == 4 && v > u[p] ? u[p] : v;
}
static inline int mech_r149_heal_pct(int turn) {
    static const unsigned char h[4][6] = {{0, 10, 8, 6, 5, 3}, {0, 7, 6, 4, 3, 2}, {0, 5, 4, 3, 3, 2}, {0, 4, 3, 3, 2, 2}};
    return h[mech_r149_step()][turn < 0 ? 0 : turn > 5 ? 5 : turn];
}
static inline void mech_r149_reset(MechR149 *s) {
    int k;
    s->turns = s->fill = s->sec = s->techCd = s->saved = s->awake = 0;
    s->lastKind = s->taught = -1; s->wait = mech_r149_wait(0); s->ref = s->power = 0; s->angle = 0; s->owed = s->dose = s->calm = 0;
    s->now = 0; s->read = -1; s->stand = 0; for (k = 0; k < MECH_R149_HABITS; k++) s->habit[k] = s->seen[k] = 0;
    for (k = 0; k < MECH_R149_KINDS; k++) s->known[k] = s->fed[k] = 0;
}
/* Round 151: the wheel has turned (count it first). What he recovers at once; the rest comes with mech_r149_regen.
   'force': 0-200 %, the option "r149_regen". */
#define MECH_R149_MEND (3 * MECH_R149_HZ)
#define MECH_R149_CALM (4 * MECH_R149_HZ)
static inline int mech_r149_mend_pct(int turn) { return turn < 1 ? 0 : turn > 5 ? 55 : 30 + 5 * turn; }
static inline int mech_r149_mend(MechR149 *s, int health, int max, int force) {
    long long lost = max > health ? (long long)max - health : 0, h, least = (long long)max * mech_r149_heal_pct(s->turns) / 100;
    if (health <= 0 || max <= 0) return 0;
    force = force < 0 ? 0 : force > 200 ? 200 : force;
    h = lost * mech_r149_mend_pct(s->turns) / 100 * force / 100;
    if (h < least) h = least;
    if (h > lost) h = lost;
    s->owed = (int)(h - h / 3); s->dose = s->owed / MECH_R149_MEND + 1;
    return (int)(h / 3);
}
/* one tick: the health he gets back now */
static inline int mech_r149_regen(MechR149 *s, int health, int max, int force) {
    int h = 0;
    if (health <= 0 || max <= 0) return 0;
    if (s->owed > 0) { h = s->owed < s->dose ? s->owed : s->dose; s->owed -= h; }
    if (s->calm < MECH_R149_CALM) s->calm++;
    else if (s->turns > 0 && force > 0) /* 0.6 % a second after the first turn, 1.3 % from the eighth on */
        h += (int)((long long)max * (5 + (s->turns > 8 ? 8 : s->turns)) * (force > 200 ? 200 : force) / 100 / (1000 * MECH_R149_HZ));
    return h > max - health ? (max > health ? max - health : 0) : h;
}
static inline long long mech_r149_times(long long v, int n) { return v > MECH_R149_TOP / n ? MECH_R149_TOP : v * n; }
static inline long long mech_r149_share(long long v, int pct) { return pct > 0 && v / 100 > MECH_R149_TOP / pct ? MECH_R149_TOP : v / 100 * pct + v % 100 * pct / 100; }
/* what he would fight with after 'turns' turns, from what he has */
static inline long long mech_r149_goal(const MechR149 *s, long long own, int turns, int step) {
    long long have = s->power > own ? s->power : own, want = mech_r149_share(s->ref, mech_r149_pct(turns)), c = mech_r149_times(have, step);
    return want > c ? c : want > have ? want : have;
}
static inline void mech_r149_measure(MechR149 *s, long long own) { /* at the first blow and at each turn */
    if (s->ref <= 0) return;
    s->power = mech_r149_goal(s, own, s->turns, s->turns ? MECH_R149_STEP : MECH_R149_FIRST);
    if (s->now < s->power) s->now = s->power;
}
static inline void mech_r149_climb(MechR149 *s, long long own) { /* a quarter of the next step, as the wheel fills */
    long long v;
    if (s->power <= 0 || s->ref <= 0) return;
    v = s->power + (mech_r149_goal(s, own, s->turns + 1, MECH_R149_STEP) - s->power) / 4000 * s->fill;
    if (v > s->now) s->now = v;
}
static inline long long mech_r149_power(const MechR149 *s, long long own) { return s->now > own ? s->now : own; }
/* what the rival is doing this tick: guarding, running away (once a tick, with the strongest rival) */
static inline void mech_r149_watch(MechR149 *s, int guards, int runs) {
    if (!s->awake) return;
    if (guards) s->seen[0]++;
    if (runs) { s->seen[1]++; if (s->habit[1] > 0 && s->wait > 0 && s->seen[1] % (5 - s->habit[1]) == 0) s->wait--; }
}
/* percent of a blow of his that reaches a guard */
static inline int mech_r149_guard_pct(const MechR149 *s) { return 100 + (s->turns >= 4 ? 50 : 0) + 15 * s->habit[0]; }
/* a blow of 'kind' from a rival of power 'rival' */
static inline void mech_r149_hit(MechR149 *s, int kind, long long own, long long rival) {
    int add;
    if (kind < 0 || kind >= MECH_R149_KINDS) return;
    s->calm = 0;
    if (rival > s->ref) s->ref = rival;
    if (!s->awake) { s->awake = 1; mech_r149_measure(s, own); }
    add = s->fed[kind] ? MECH_R149_AGAIN_PM : MECH_R149_NEW_PM;
    s->fed[kind] += add; s->lastKind = kind;
    s->fill += add;
    if (s->fill > 1000) s->fill = 1000;
}
/* his own technique "Giro de la rueda": 1 if it counts (once each 25 s) */
static inline int mech_r149_spin(MechR149 *s) {
    if (s->techCd > 0) return 0;
    s->techCd = MECH_R149_TECH_CD; s->awake = 1;
    s->fill += MECH_R149_TECH_PM;
    if (s->fill > 1000) s->fill = 1000;
    return 1;
}
/* what the wheel learns now: what fed it most and is not known to the end; -1 nothing */
static inline int mech_r149_lesson(const MechR149 *s) {
    int k, best = -1;
    for (k = 0; k < MECH_R149_KINDS; k++)
        if (s->fed[k] > 0 && s->known[k] < 3 && (best < 0 || s->fed[k] > s->fed[best])) best = k;
    return best;
}
/* One tick. 1: the wheel turns now (what it learnt in *lesson, -1 nothing new). */
static inline int mech_r149_tick(MechR149 *s, long long own, int *lesson) {
    int k, want;
    if (s->techCd > 0) s->techCd--;
    if (s->awake && ++s->sec >= MECH_R149_HZ) { s->sec = 0; s->fill += MECH_R149_TIME_PM; if (s->fill > 1000) s->fill = 1000; }
    if (s->awake && s->wait > 0) s->wait--;
    if (s->stand > 0) s->stand--;
    if (s->awake) mech_r149_climb(s, own);
    /* the wheel moves as he learns: most of the step with the bar, the rest at once when it turns */
    want = (s->turns * 1000 + s->fill * 6 / 10) * 45 * 256 / 1000;
    if (s->angle < want) { k = (want - s->angle) / 8; s->angle += k > 24 ? k : 24; if (s->angle > want) s->angle = want; }
    if (s->fill < 1000 || s->wait > 0) return 0;
    k = mech_r149_lesson(s);
    if (k >= 0) s->known[k]++;
    s->taught = k;
    if (lesson) *lesson = k;
    if (s->turns < 250) s->turns++;
    s->fill = 0; s->wait = mech_r149_wait(s->turns);
    s->read = s->seen[1] > s->seen[0] ? 1 : 0; /* the habit he has seen most: three seconds of it at the least */
    if (s->seen[s->read] < 3 * MECH_R149_HZ || s->habit[s->read] >= 3) s->read = -1; else s->habit[s->read]++;
    for (k = 0; k < MECH_R149_HABITS; k++) s->seen[k] = 0;
    for (k = 0; k < MECH_R149_KINDS; k++) s->fed[k] = 0;
    mech_r149_measure(s, own);
    return 1;
}
/* For the panel on the screen: 0-9 the five levels, 10-12 what the last turn taught + 1, 13-15 what it is learning now
   + 1, 16-23 the wheel's angle (1/256 of a round), 24 his one stand already used, 25 his own spin ready, 26-29 the two habits. */
static inline int mech_r149_pack(const MechR149 *s) {
    int k, b = 0;
    for (k = 0; k < MECH_R149_KINDS; k++) b |= (s->known[k] & 3) << (2 * k);
    b |= (s->taught + 1) << 10;
    b |= (mech_r149_lesson(s) + 1) << 13;
    b |= (s->angle % (360 * 256)) / 360 << 16;
    if (s->saved) b |= 1 << 24;
    if (s->techCd <= 0) b |= 1 << 25;
    b |= (s->habit[0] & 3) << 26 | (s->habit[1] & 3) << 28; /* round 158 */
    return b;
}
/* what is left of a blow of this kind */
static inline int mech_r149_taken(const MechR149 *s, int kind, int amount) {
    if (kind < 0 || kind >= MECH_R149_KINDS || amount <= 0) return amount;
    { static const unsigned char more[8] = {0, 7, 12, 16, 19, 21, 22, 23}; /* round 158: past the eighth turn */
      int v = mech_r149_avoid(kind, s->known[kind]), t = s->turns > 15 ? 7 : s->turns > 8 ? s->turns - 8 : 0, top = v > 68 ? v : 68;
      if (v > 0) { v += more[t]; if (v > top) v = top; }
      amount = (int)((long long)amount * (100 - v) / 100); }
    return amount < 1 ? 1 : amount;
}
/* a mortal blow: 1 if he stays on his feet, once a fight (see mech_r149_rise) and for a second and a half after it */
static inline int mech_r149_survives(MechR149 *s, int kind, int amount, int health, long long own) {
    if (health < 1 || amount < health) return 0;
    if (s->stand > 0) return 1;
    if (s->saved || kind < 0 || kind >= MECH_R149_KINDS || (s->known[kind] < 1 && s->ref / 50 < own)) return 0;
    s->saved = 1; s->stand = MECH_R149_STAND;
    return 1;
}
/* ... and what he comes back with, given by mech_r149_regen in three seconds */
static inline int mech_r149_rise(MechR149 *s, int max, int force) {
    int p = 12 + 4 * (s->turns > 8 ? 8 : s->turns);
    s->owed = (int)((long long)(max > 0 ? max : 0) * p / 100 * (force < 0 ? 0 : force > 200 ? 200 : force) / 100); s->dose = s->owed / MECH_R149_MEND + 1;
    return s->owed;
}
#endif
