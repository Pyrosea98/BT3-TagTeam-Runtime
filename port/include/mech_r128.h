/*
 * mech_r128.h -- Round 128: one attack counts once (hit gate with a budget per second), and Gomah's adaptation tied
 * to the Evil Third Eye. Design and first code by Neon; adapted to the port:
 *   - the battle runs at 30 ticks/s (Neon's constants were for 60);
 *   - Gomah's state stays in mod_exhaustion_native.inc (Body Change, HUD and wheel read it there): only the rules here;
 *   - the power he chases is a floor, as in round 37, not multiplied by his adaptation.
 * Pure C99, static inline, integers only, no <string.h>, no rand(), one loop variable per function.
 */
#ifndef MECH_R128_H
#define MECH_R128_H

#define MECH_R128_HZ              30
#define MECH_R128_POW_MAX         9000000000000000000LL
#define MECH_R128_GATE_SLOTS      4
#define MECH_R128_GATE_MAX_DT     3000

#define MECH_R128_GOMAH_BASE      260
#define MECH_R128_GOMAH_SUPER     287
#define MECH_R128_GOMAH_GIANT     289
#define MECH_R128_GOMAH_PASSIVE_T 90   /* +1 every 3 s with the Eye */
#define MECH_R128_GOMAH_MAX_STACK 600
#define MECH_R128_GOMAH_LOST_S    20   /* stacks lost per second once the Eye is torn off */
#define MECH_R128_GOMAH_REST_S    1    /* and in the base form, the Eye put away */

/* dedup: ticks since the last hit of the same attack; rate: stacks per second; burst: most at once */
typedef struct { int dedup, rate, burst; } MechR128Profile;
static const MechR128Profile MECH_R128_GOMAH   = { 22,  4,  6 }; /* 6 + 40 + 3 passive = 49 < 50 in 10 s: no turn before */
static const MechR128Profile MECH_R128_BERGAMO = { 22, 15, 25 };
static const MechR128Profile MECH_R128_EGO     = { 20, 20, 30 };
static const MechR128Profile MECH_R128_BLACK   = { 22, 12, 18 };
static const MechR128Profile MECH_R128_BROLY   = {  0, 12, 15 }; /* his 1 or 2 a hit is his pace: only the budget */

static inline int mech_r128_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }

/* val * pct / 100, saturated */
static inline long long mech_r128_mul_pct_ll(long long val, int pct) {
    long long q, r;
    if (val <= 0 || pct <= 0) return 0;
    q = val / 100; r = (val % 100) * pct / 100;
    if (q > (MECH_R128_POW_MAX - r) / pct) return MECH_R128_POW_MAX;
    return q * pct + r;
}

/* ---- the gate ---- */
typedef struct { int used, attacker, action, last, granted; } MechR128GateSlot;
typedef struct {
    int init, last, budget; /* budget in 1/30 of a stack */
    int fresh;              /* the last call was a new attack (not the next hit of one already counted) */
    MechR128GateSlot slot[MECH_R128_GATE_SLOTS];
} MechR128Gate;

static inline void mech_r128_gate_reset(MechR128Gate *g) {
    int i;
    if (!g) return;
    g->init = g->last = g->budget = g->fresh = 0;
    for (i = 0; i < MECH_R128_GATE_SLOTS; i++) {
        g->slot[i].used = g->slot[i].attacker = g->slot[i].action = g->slot[i].last = g->slot[i].granted = 0;
    }
}

/* The stacks a hit gives out of the `want` it asks for. The next hits of the same attack (same attacker and action,
   within dedup ticks of the last one) only add what a harder hit asks over what the attack already gave. All the
   attackers share the budget. */
static inline int mech_r128_gate(MechR128Gate *g, const MechR128Profile *p, int attacker, int action, int now, int want) {
    int i, m = -1, free_i = -1, old = 0, dt, max, avail, give;
    if (!g || !p || want <= 0 || p->rate <= 0 || p->burst <= 0) return 0;
    max = p->burst * MECH_R128_HZ;
    if (!g->init || now < g->last) { mech_r128_gate_reset(g); g->init = 1; g->budget = max; } /* a new fight's clock */
    else {
        dt = now - g->last;
        if (dt > MECH_R128_GATE_MAX_DT) dt = MECH_R128_GATE_MAX_DT;
        g->budget = mech_r128_clamp(g->budget + dt * p->rate, 0, max);
    }
    g->last = now; g->fresh = 0;
    for (i = 0; i < MECH_R128_GATE_SLOTS; i++) {
        if (!g->slot[i].used) { if (free_i < 0) free_i = i; continue; }
        if (g->slot[i].attacker == attacker && g->slot[i].action == action) m = i;
        if (g->slot[i].last < g->slot[old].last) old = i;
    }
    avail = g->budget / MECH_R128_HZ;
    if (p->dedup > 0 && m >= 0 && now - g->slot[m].last <= p->dedup) {
        g->slot[m].last = now;
        want -= g->slot[m].granted;
        if (want <= 0) return 0;
    } else {
        if (m < 0) m = free_i >= 0 ? free_i : old;
        g->slot[m].used = 1; g->slot[m].attacker = attacker; g->slot[m].action = action;
        g->slot[m].last = now; g->slot[m].granted = 0;
        g->fresh = 1;
    }
    give = want < avail ? want : avail;
    if (give <= 0) return 0;
    g->budget -= give * MECH_R128_HZ;
    g->slot[m].granted += give;
    return give;
}

/* ---- Gomah ---- (eye: worn and not torn off; fixed: the Eye that cannot be torn off, 287 outfit 2) */
static inline int mech_r128_gomah_want(int chara, int hp_lost_pct) {
    int w = 4 + mech_r128_clamp(hp_lost_pct, 0, 100);
    if (chara == MECH_R128_GOMAH_GIANT) w = w * 3 / 2;
    return mech_r128_clamp(w, 4, 24);
}
static inline int mech_r128_gomah_power_pct(int chara, int fixed, int stacks) {
    int max = fixed ? 250 : chara == MECH_R128_GOMAH_GIANT ? 200 : 180;
    return stacks <= 0 ? 0 : max * stacks / (stacks + 150);
}
static inline int mech_r128_gomah_guard_pct(int fixed, int stacks) {
    return stacks <= 0 ? 0 : (fixed ? 50 : 40) * stacks / (stacks + 120);
}
/* per mille of the max health per second */
static inline int mech_r128_gomah_regen_pm(int chara, int fixed, int stacks) {
    int base = fixed ? 11 : chara == MECH_R128_GOMAH_GIANT ? 10 : 8, more = fixed ? 5 : 4;
    return base + (stacks <= 0 ? 0 : more * stacks / (stacks + 150));
}
/* The power he chases after a new attack: a step of the gap to 80 % of the rival (115 % with the fixed Eye). */
static inline long long mech_r128_gomah_chase(long long cur, long long rival, int fixed) {
    long long goal = mech_r128_mul_pct_ll(rival, fixed ? 115 : 80);
    if (cur < 0) cur = 0;
    return goal > cur ? cur + mech_r128_mul_pct_ll(goal - cur, fixed ? 6 : 3) : cur;
}
/* Without the Eye the stacks fade: returns how many go this tick. */
static inline int mech_r128_gomah_fade(int *acc, int stacks, int lost) {
    int n;
    if (!acc) return 0;
    if (stacks <= 0) { *acc = 0; return 0; }
    *acc += lost ? MECH_R128_GOMAH_LOST_S : MECH_R128_GOMAH_REST_S;
    n = *acc / MECH_R128_HZ; *acc -= n * MECH_R128_HZ;
    return n > stacks ? stacks : n;
}
#endif
