/*
 * mech_r129.h -- Round 129: Gohan's anger. A bar that fills with the blows he takes and gives and with his fallen
 * friends, and bursts: Rage, the Ultimate's Potential, the Beast. Numbers by Neon (his simulation keeps the average of
 * a fight at what the old Skill 2 gave), with Gemini's review: Future Gohan holds more, the Ultimate less peak and more
 * time, a close friend's fall weighs more, the last one standing fills faster.
 * Uses round 128's gate (one attack counts once). Pure C99, static inline, integers, 30 ticks/s.
 */
#ifndef MECH_R129_H
#define MECH_R129_H
#include "mech_r128.h"
#include "mod_r135_roster.h"

#define MECH_R129_MAX      1000
#define MECH_R129_BURSTS   3
#define MECH_R129_REST_T   300
#define MECH_R129_IDLE_T   180  /* 6 s without a blow: it cools down, 1 % a second */
#define MECH_R129_SKILL    350
#define MECH_R129_SKILL_GO 650
enum { MECH_R129_CHARGE = 0, MECH_R129_BURST, MECH_R129_REST, MECH_R129_SPENT };
enum { MECH_R129_RAGE = 0, MECH_R129_POTENTIAL, MECH_R129_BEAST, MECH_R129_FUTURE }; /* the look */

typedef struct { int fill, burst, tech, guard, ticks, ki, ally, look; } MechR129Prof;
static const MechR129Prof MECH_R129_T[11] = {
    /* filling %, burst %, + techniques, damage cut %, ticks, ki a tick, a fallen friend, look */
    { 0,  0, 0,  0,   0,  0,   0, MECH_R129_RAGE },
    { 6, 36, 0,  5, 300, 45, 500, MECH_R129_RAGE },      /* 1 child */
    { 5, 33, 0,  5, 360, 45, 500, MECH_R129_RAGE },      /* 2 teen, SSJ */
    { 5, 34, 8,  8, 360, 50, 500, MECH_R129_RAGE },      /* 3 teen SSJ2 */
    { 5, 34, 0,  8, 390, 45, 500, MECH_R129_FUTURE },    /* 4 Future */
    { 4, 24, 0,  5, 390, 35, 500, MECH_R129_RAGE },      /* 5 adult, GT */
    { 4, 26, 0,  5, 390, 40, 500, MECH_R129_RAGE },      /* 6 U.20, FnF, Super */
    { 3, 20, 0,  5, 360, 30, 500, MECH_R129_RAGE },      /* 7 Great Saiyaman */
    { 4, 22, 0,  5, 360, 40, 500, MECH_R129_RAGE },      /* 8 SSJ4 */
    { 6, 24, 0,  8, 480, 50, 250, MECH_R129_POTENTIAL }, /* 9 Ultimate */
    { 6, 32, 8, 10, 450, 60, 500, MECH_R129_BEAST },     /* 10 Beast */
};
static const MechR128Profile MECH_R129_TAKEN = { 22, 60, 140 };
static const MechR128Profile MECH_R129_DEALT = { 22, 35, 70 };

static inline int mech_r129_tier(int c) {
    if (r135_card(c) && r135_card(c)->rage) return r135_card(c)->rage; /* round 135 */
    c = r135_twin(c);
    switch (c) {
    case 13: case 284: return 1;
    case 14: case 15: return 2;
    case 16: return 3;
    case 159: case 160: case 163: case 281: return 4;
    case 17: case 18: case 19: case 564: case 72: case 246: return 5;
    case 474: case 475: case 476: case 529: case 530: case 531: case 440: case 441: case 442: return 6;
    case 20: case 723: return 7;
    case 250: case 613: return 8;
    case 21: case 477: case 532: case 443: case 561: return 9;
    case 411: return 10;
    default: return 0;
    }
}

typedef struct { int tier, phase, bar, left, len, used, idle; unsigned fallen; MechR128Gate taken, dealt; } MechR129Gohan;
typedef struct { int dmg, tech, guard, ki; } MechR129Out;

static inline void mech_r129_reset(MechR129Gohan *s) {
    s->tier = s->phase = s->bar = s->left = s->len = s->used = s->idle = 0; s->fallen = 0;
    mech_r128_gate_reset(&s->taken); mech_r128_gate_reset(&s->dealt);
}
/* Another form of his: the bar, the bursts used and the one under way go on (never longer than the new form's). */
static inline void mech_r129_form(MechR129Gohan *s, int tier) {
    if (tier <= 0 || tier > 10) return;
    s->tier = tier;
    if (s->phase == MECH_R129_BURST) { s->len = MECH_R129_T[tier].ticks; if (s->left > s->len) s->left = s->len; }
}
static inline int mech_r129_go(MechR129Gohan *s) {
    if (s->tier <= 0 || s->used >= MECH_R129_BURSTS) return 0;
    s->phase = MECH_R129_BURST; s->bar = MECH_R129_MAX; s->left = s->len = MECH_R129_T[s->tier].ticks; s->used++; s->idle = 0;
    return 1;
}
static inline int mech_r129_add(MechR129Gohan *s, int add) { /* 1: it bursts now */
    if (s->tier <= 0 || s->phase != MECH_R129_CHARGE || add <= 0) return 0;
    s->idle = 0; s->bar = mech_r128_clamp(s->bar + add, 0, MECH_R129_MAX);
    return s->bar >= MECH_R129_MAX ? mech_r129_go(s) : 0;
}
/* A blow taken (or given): twice as much under 40 % health, half as much again when he is the last of his team. */
static inline int mech_r129_hit(MechR129Gohan *s, int taken, int other, int action, int now, int pct, int hp_pct, int last) {
    int want, first, top = taken ? 140 : 70;
    if (s->tier <= 0 || s->phase != MECH_R129_CHARGE) return 0;
    want = taken ? 28 + mech_r128_clamp(pct, 0, 100) * 7 : 12 + mech_r128_clamp(pct, 0, 100) * 3;
    if (hp_pct < 40) want *= 2; else if (last) want += want / 2;
    first = s->used ? 1 : 2; /* round 130: the first one comes sooner (logged: teen Gohan never filled it in 6 fights of 15 to 90 s) */
    return mech_r129_add(s, first * mech_r128_gate(taken ? &s->taken : &s->dealt, taken ? &MECH_R129_TAKEN : &MECH_R129_DEALT, other, action, now, want > top ? top : want));
}
/* A friend falls: once each; one of his own (Piccolo, Goku, his family) half as much again. */
static inline int mech_r129_fallen(MechR129Gohan *s, int ally, int close) {
    int a;
    if (s->tier <= 0 || ally < 0 || ally >= 32 || (s->fallen & (1u << ally))) return 0;
    s->fallen |= 1u << ally; a = MECH_R129_T[s->tier].ally;
    return mech_r129_add(s, close ? a + a / 2 : a);
}
static inline int mech_r129_skill(MechR129Gohan *s) {
    if (s->tier <= 0 || s->phase != MECH_R129_CHARGE) return 0;
    return s->bar >= MECH_R129_SKILL_GO ? mech_r129_go(s) : mech_r129_add(s, MECH_R129_SKILL);
}
/* 1: the burst ends. On the bench the burst and the rest run on, the bar waits. */
static inline int mech_r129_tick(MechR129Gohan *s, int on_field) {
    if (s->tier <= 0) return 0;
    if (s->phase == MECH_R129_BURST) {
        if (s->left > 0) s->left--;
        s->bar = s->len > 0 ? s->left * MECH_R129_MAX / s->len : 0;
        if (s->left > 0) return 0;
        s->bar = 0; s->phase = s->used >= MECH_R129_BURSTS ? MECH_R129_SPENT : MECH_R129_REST; s->left = MECH_R129_REST_T;
        return 1;
    }
    if (s->phase == MECH_R129_REST) { if (--s->left <= 0) { s->left = 0; s->phase = MECH_R129_CHARGE; } return 0; }
    if (s->phase == MECH_R129_CHARGE && on_field && s->bar > 0 && ++s->idle > MECH_R129_IDLE_T && s->idle % 3 == 0) s->bar--;
    return 0;
}
static inline MechR129Out mech_r129_out(const MechR129Gohan *s) {
    MechR129Out o = { 0, 0, 0, 0 }; const MechR129Prof *p;
    if (s->tier <= 0) return o;
    p = &MECH_R129_T[s->tier];
    if (s->phase == MECH_R129_BURST) { o.dmg = p->burst; o.tech = p->tech; o.guard = p->guard; o.ki = p->ki; }
    else if (s->phase == MECH_R129_CHARGE) o.dmg = (p->fill * s->bar + 500) / 1000;
    return o;
}
#endif
