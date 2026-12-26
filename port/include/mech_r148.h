/* Round 148: the Kebia armour of Pepino (Dragon Ball Kakumei), a machine that evolves. Pure: whole numbers, no game
   types, 30 ticks a second (the fight's own step).
   - Impulso Kebia (his base): an Estado Kaioken with its own name and no red, x5, x10 and x20 (mec135.py, SABE).
   - Evolved armour: against someone stronger, each blow taken or given makes it learn: up to twice its power. It holds
     MECH_R148_TICKS; then there is no core left and the form gives way as any worn form does. */
#ifndef MECH_R148_H
#define MECH_R148_H
#define MECH_R148_HZ 30
#define MECH_R148_TICKS (75 * MECH_R148_HZ)
#define MECH_R148_WARN (10 * MECH_R148_HZ)
#define MECH_R148_LIGHT 14
#define MECH_R148_HEAVY 40
#define MECH_R148_TIME 4 /* a second in front of someone stronger */
typedef struct { int pm; int ticks; int over; } MechR148Kebia; /* pm: 0..1000, what it has learnt */
static inline void mech_r148_reset(MechR148Kebia *k) { k->pm = 0; k->ticks = 0; k->over = 0; }
static inline long long mech_r148_power(const MechR148Kebia *k, long long own) {
    return own <= 0 || k->pm <= 0 ? own : own + own / 1000 * k->pm;
}
/* own: the power of its card; rival: the rival's as it fights. Returns what it learnt. */
static inline int mech_r148_learn(MechR148Kebia *k, int step, long long own, long long rival) {
    int before = k->pm;
    if (step <= 0 || k->over || rival <= mech_r148_power(k, own)) return 0;
    k->pm += step;
    if (k->pm > 1000) k->pm = 1000;
    return k->pm - before;
}
/* One tick in the evolved form. 1: the core runs out now (once). */
static inline int mech_r148_tick(MechR148Kebia *k, long long own, long long rival) {
    if (k->over) return 0;
    if (++k->ticks % MECH_R148_HZ == 0) mech_r148_learn(k, MECH_R148_TIME, own, rival);
    if (k->ticks < MECH_R148_TICKS) return 0;
    k->over = 1;
    return 1;
}
static inline int mech_r148_left_s(const MechR148Kebia *k) { return k->over || k->ticks >= MECH_R148_TICKS ? 0 : (MECH_R148_TICKS - k->ticks + MECH_R148_HZ - 1) / MECH_R148_HZ; }
#endif
