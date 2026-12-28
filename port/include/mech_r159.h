/* Round 159. Pure: whole numbers, 30 ticks a second.
   1. The limiter of 825 / 826. What he fights with is still worked out by mech_r127.h; here it is read as five seals on
      his strength. Each one gives way when he reaches 35, 55, 80, 100 and 120 % of the rival in front (150 % Serious).
      The first heavy blow within ten seconds of a seal breaking lets it all out: +25 %, +35 % Serious. A rival who
      goes up closes seals again, and they can be broken again: at least eight seconds between two of those blows.
   2. Healing on transforming, for everybody: 10 % of the health the first time each fighter
      takes a stronger form, 30 % a fight at the most, 8 s between two, none for 5 s after a form has given way. The
      form he starts with, going back to one he has already had, and coming down never heal. */
#ifndef MECH_R159_H
#define MECH_R159_H
#define MECH_R159_HZ 30
#define MECH_R159_SEALS 5
typedef struct { int seals, strike, wait, flash, mood; } MechR159Lim; /* mood: 0 bored, 1 awake, 2 serious */
static inline void mech_r159_lim_reset(MechR159Lim *s) { s->seals = s->strike = s->wait = s->flash = s->mood = 0; }
static inline int mech_r159_seals(int pct, int serious) {
    static const short at[2][MECH_R159_SEALS] = {{35, 55, 80, 100, 120}, {35, 55, 80, 120, 150}};
    int i, n = 0;
    for (i = 0; i < MECH_R159_SEALS; i++) if (pct >= at[serious ? 1 : 0][i]) n = i + 1;
    return n;
}
/* one tick with his power against the rival's, in %. 1: a seal breaks now */
static inline int mech_r159_lim_tick(MechR159Lim *s, int pct, int serious) {
    int n = mech_r159_seals(pct, serious), broke = 0;
    if (s->strike > 0) s->strike--;
    if (s->wait > 0) s->wait--;
    if (s->flash > 0) s->flash--;
    if (n > s->seals) { broke = 1; s->flash = MECH_R159_HZ; if (s->wait <= 0) { s->strike = 10 * MECH_R159_HZ; s->wait = 8 * MECH_R159_HZ; } }
    s->seals = n;
    s->mood = serious ? 2 : n >= 1 && n < 4 ? 1 : 0; /* nobody to try against, or already above him: bored */
    return broke;
}
/* percent of the blow he gives */
static inline int mech_r159_strike(MechR159Lim *s, int heavy, int serious) {
    if (!heavy || s->strike <= 0) return 100;
    s->strike = 0;
    return serious ? 135 : 125;
}
/* for the bar: 0-2 seals, 3-4 mood, 5 the blow is ready, 6 a seal has just broken */
static inline int mech_r159_lim_pack(const MechR159Lim *s) { return s->seals | s->mood << 3 | (s->strike > 0) << 5 | (s->flash > 0) << 6; }

#define MECH_R159_FORMS 24
#define MECH_R159_HEAL_PM 100
#define MECH_R159_HEAL_TOP 300
typedef struct { short form[MECH_R159_FORMS]; int n, given, wait, lock, now; } MechR159Heal;
static inline void mech_r159_heal_start(MechR159Heal *h, int form) { h->form[0] = (short)form; h->n = 1; h->given = h->wait = h->lock = 0; h->now = form; }
static inline int mech_r159_heal_had(const MechR159Heal *h, int form) {
    int i;
    for (i = 0; i < h->n; i++) if (h->form[i] == form) return 1;
    return h->n >= MECH_R159_FORMS;
}
/* one tick: the form he has now, whether it is stronger than the last one, whether he may be healed. What he gets back
   (0 almost always). 'fell': the last form gave way by itself. */
static inline int mech_r159_heal_tick(MechR159Heal *h, int form, int stronger, int allowed, int fell, int health, int max) {
    int pm, add, had;
    if (h->wait > 0) h->wait--;
    if (h->lock > 0) h->lock--;
    if (fell) h->lock = 5 * MECH_R159_HZ;
    if (form == h->now) return 0;
    h->now = form; had = mech_r159_heal_had(h, form);
    if (!had) h->form[h->n++] = (short)form;
    if (had || !stronger || !allowed || h->wait > 0 || h->lock > 0 || health <= 0 || health >= max) return 0;
    pm = MECH_R159_HEAL_TOP - h->given; if (pm > MECH_R159_HEAL_PM) pm = MECH_R159_HEAL_PM;
    if (pm <= 0) return 0;
    h->given += pm; h->wait = 8 * MECH_R159_HZ;
    add = (int)((long long)max * pm / 1000);
    return add > max - health ? max - health : add;
}
#endif
