/* Round 176: the guest with the cape. A sun he fills by fighting and the shadow that comes with it. Pure: whole numbers,
   no game types, 30 ticks a second (the fight's own step).
   - The sun (0..1000): it grows with the blows he gives, a little with the ones he takes and by itself. Half a sun opens
     his form; with a whole one his ultimate hits harder and spends half of it.
   - The shadow (0..1000) grows while the form lasts, more with what he takes (at the most a step a second, however many
     blows there are). It makes him hit up to 20 % harder and take up to 28 % more. The calm (his second Blast 1) takes 35 % of it.
   - A whole shadow: Trajes 2 and 4 become the other one for 30 and 40 s, then come back spent (12 s) and not again in
     60 s; Trajes 1 and 3 lose the form, 8 s spent. Traje 5 lives in the shadow: it grows as he hits. Traje 6 has it
     tamed: no price. Traje 7: with a whole sun the next technique hits 15 % harder and goes through the guard. Traje 8
     gets back 40 % of a heavy blow in 4 s if nobody touches him.
   - Trajes 4, 5 and 8 stand up from death once a fight: a fifth of their life in 2 s (15 % if spent). */
#ifndef MECH_R176_H
#define MECH_R176_H
#define MECH_R176_HZ 30
#define MECH_R176_FULL 1000
#define MECH_R176_HALF 500
#define MECH_R176_VOID_LOCK (60 * MECH_R176_HZ)
#define MECH_R176_SPENT (12 * MECH_R176_HZ)
#define MECH_R176_SPENT_FORM (8 * MECH_R176_HZ)
#define MECH_R176_RISE (2 * MECH_R176_HZ)
#define MECH_R176_MEND (4 * MECH_R176_HZ)
#define MECH_R176_STEP 150 /* the most the shadow takes from blows in a second */
enum { MECH_R176_BASE, MECH_R176_FORM, MECH_R176_VOID };
enum { MECH_R176_NOTHING, MECH_R176_GO_VOID, MECH_R176_LEAVE_VOID, MECH_R176_LOSE_FORM };
typedef struct {
    int sun, shadow, frac;       /* frac: ticks towards the next point of what grows by itself */
    int step, stepT;             /* what the blows have added in this second */
    int left, lock, spent;       /* ticks of the other one left; until he may come again; spent */
    int risen, rise, owed, owedT; /* stood up already; ticks of getting up; life still to give back and in how long */
    int mend, mendT;             /* Traje 8 */
    int ult, charge;             /* an ultimate with a whole sun going on; Traje 7's charged technique going on */
    int calm;                    /* ticks since the last calm, for the bar */
} MechR176;
static inline int mech_r176_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }
static inline void mech_r176_reset(MechR176 *s) { int i; for (i = 0; i < (int)(sizeof *s / sizeof(int)); i++) ((int *)s)[i] = 0; }
static inline int mech_r176_void_s(int costume) { return costume == 1 ? 30 : costume == 3 ? 40 : 0; }
static inline int mech_r176_rises(int costume) { return costume == 3 || costume == 4 || costume == 7; }
static inline int mech_r176_falls(int costume) { return costume == 0 || costume == 2; }
static inline int mech_r176_dark(int costume, int phase) { return phase == MECH_R176_VOID || costume == 4; }
static inline int mech_r176_can_form(const MechR176 *s) { return s->sun >= MECH_R176_HALF && s->spent <= 0; }
/* a blow of `pm` thousandths of the life of who takes it */
static inline void mech_r176_shade(MechR176 *s, int add) {
    if (s->step + add > MECH_R176_STEP) add = MECH_R176_STEP - s->step;
    if (add <= 0) return;
    s->step += add; s->shadow = mech_r176_clamp(s->shadow + add, 0, MECH_R176_FULL);
}
static inline void mech_r176_gave(MechR176 *s, int costume, int phase, int pm) {
    if (s->spent <= 0) s->sun = mech_r176_clamp(s->sun + mech_r176_clamp(pm * 2, 3, 120), 0, MECH_R176_FULL);
    if (costume == 4) mech_r176_shade(s, mech_r176_clamp(pm * 2, 2, 60)); /* he feeds on it */
    else if (phase == MECH_R176_FORM) mech_r176_shade(s, mech_r176_clamp(pm / 2, 1, 20));
}
static inline void mech_r176_took(MechR176 *s, int costume, int phase, int pm, int life) {
    if (s->spent <= 0) s->sun = mech_r176_clamp(s->sun + mech_r176_clamp(pm, 1, 60), 0, MECH_R176_FULL);
    if (phase == MECH_R176_FORM && costume != 4) mech_r176_shade(s, mech_r176_clamp(pm * 2, 3, 90));
    s->mend = s->mendT = 0; /* touched: what was coming back is lost */
    if (costume == 7 && pm >= 40 && life > 0) { s->mend = life * 2 / 5; s->mendT = MECH_R176_MEND; }
}
static inline int mech_r176_give_pct(const MechR176 *s, int costume, int phase, int ultimate) {
    int p = 100;
    if (phase != MECH_R176_BASE || costume == 4) p += s->shadow * 20 / MECH_R176_FULL;
    if (ultimate && s->ult) p += 25;
    if (s->charge) p += 15;
    if (s->spent > 0) p = p * 80 / 100;
    return p;
}
static inline int mech_r176_take_pct(const MechR176 *s, int costume, int phase) {
    if (s->rise > 0) return 0;
    if (phase == MECH_R176_VOID || costume == 5 || (phase == MECH_R176_BASE && costume != 4)) return 100;
    return 100 + s->shadow * (costume == 4 ? 14 : 28) / MECH_R176_FULL;
}
static inline int mech_r176_calm(MechR176 *s, int costume, int phase) { /* what it takes away */
    int was = s->shadow;
    if (mech_r176_dark(costume, phase)) { s->sun = mech_r176_clamp(s->sun + 150, 0, MECH_R176_FULL); return 0; } /* the roar */
    if (phase == MECH_R176_BASE) { s->sun = mech_r176_clamp(s->sun + 200, 0, MECH_R176_FULL); return 0; }
    s->shadow = s->shadow * 65 / 100; s->calm = MECH_R176_HZ; return was - s->shadow;
}
/* he starts a technique: 1 a Blast 2, 2 the ultimate, 0 it ended */
static inline void mech_r176_tech(MechR176 *s, int costume, int kind) {
    if (!kind) { s->ult = s->charge = 0; return; }
    if (s->sun < MECH_R176_FULL) return;
    if (kind == 2) s->ult = 1;
    else if (costume != 6) return;
    if (costume == 6) s->charge = 1;
    s->sun = MECH_R176_HALF;
}
/* a mortal blow: 1 he stays standing */
static inline int mech_r176_stands(MechR176 *s, int costume, int maxHp) {
    if (s->risen || !mech_r176_rises(costume)) return 0;
    s->risen = 1; s->rise = MECH_R176_RISE; s->owedT = MECH_R176_RISE; s->mend = s->mendT = 0;
    s->owed = (int)((long long)maxHp * (s->spent > 0 ? 15 : 20) / 100);
    return 1;
}
static inline int mech_r176_pay(int *owed, int *t) { int g; if (*t <= 0 || *owed <= 0) return 0; g = *owed / *t; *owed -= g; if (--*t == 0) { g += *owed; *owed = 0; } return g; }
/* the change has happened */
static inline void mech_r176_enter_void(MechR176 *s, int costume) { s->left = mech_r176_void_s(costume) * MECH_R176_HZ; s->shadow = MECH_R176_FULL; }
static inline void mech_r176_leave_void(MechR176 *s) { s->left = 0; s->shadow = 0; s->sun = 0; s->lock = MECH_R176_VOID_LOCK; s->spent = MECH_R176_SPENT; }
static inline void mech_r176_lose_form(MechR176 *s) { s->shadow = 0; s->sun /= 2; s->spent = MECH_R176_SPENT_FORM; }
/* one tick of the fight; heal: life to give back now */
static inline int mech_r176_tick(MechR176 *s, int costume, int phase, int *heal) {
    *heal = mech_r176_pay(&s->owed, &s->owedT) + mech_r176_pay(&s->mend, &s->mendT);
    if (s->rise > 0) s->rise--;
    if (s->lock > 0) s->lock--;
    if (s->spent > 0) s->spent--;
    if (s->calm > 0) s->calm--;
    if (++s->stepT >= MECH_R176_HZ) { s->stepT = 0; s->step = 0; }
    if (phase == MECH_R176_VOID) { if (s->left > 0) s->left--; return s->left > 0 ? MECH_R176_NOTHING : MECH_R176_LEAVE_VOID; }
    if (++s->frac >= 6) { /* five times a second */
        s->frac = 0;
        if (s->spent <= 0) s->sun = mech_r176_clamp(s->sun + 1, 0, MECH_R176_FULL);
        if (phase == MECH_R176_FORM && costume != 4) s->shadow = mech_r176_clamp(s->shadow + 1, 0, MECH_R176_FULL);
        else if (phase == MECH_R176_BASE && costume != 4) s->shadow = mech_r176_clamp(s->shadow - 4, 0, MECH_R176_FULL);
    }
    if (phase == MECH_R176_FORM && s->shadow >= MECH_R176_FULL) {
        if (mech_r176_void_s(costume)) return s->lock > 0 ? MECH_R176_NOTHING : MECH_R176_GO_VOID;
        if (mech_r176_falls(costume)) return MECH_R176_LOSE_FORM;
    }
    return MECH_R176_NOTHING;
}
/* for the bar: shadow 10 bits, seconds 7, may rise 1, has risen 1, getting up 1, costume 3, phase 2, spent 1, calm 1 */
static inline int mech_r176_pack(const MechR176 *s, int costume, int phase) {
    int t = phase == MECH_R176_VOID ? s->left : s->spent;
    t = mech_r176_clamp((t + MECH_R176_HZ - 1) / MECH_R176_HZ, 0, 127);
    return mech_r176_clamp(s->shadow, 0, 1000) | t << 10 | (mech_r176_rises(costume) ? 1 << 17 : 0) | (s->risen ? 1 << 18 : 0) | (s->rise > 0 ? 1 << 19 : 0) |
           (costume & 7) << 20 | phase << 23 | (s->spent > 0 && phase != MECH_R176_VOID ? 1 << 25 : 0) | (s->calm > 0 ? 1 << 26 : 0);
}
/* the CPU: is it time for the calm? shadow, distance, life of both (%), rivals in front of him more than his own side,
   and whether the other one would come (Trajes 2 and 4) */
static inline int mech_r176_wants_calm(const MechR176 *s, int costume, int phase, int dist, int hp, int rhp, int outnumbered) {
    if (phase != MECH_R176_FORM || costume >= 4 || dist < 22) return 0;
    if (mech_r176_void_s(costume) && s->lock <= 0 && (hp + 20 <= rhp || rhp <= 35 || outnumbered)) return 0; /* let him come */
    return s->shadow >= (dist >= 60 ? 550 : 700);
}
#endif
