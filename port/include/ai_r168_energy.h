/* Round 168: energy attacks: when one arrives, how near it passes, and why a defence failed. Integers only, Q8 game
   units, one tick = one engine frame (30 a second). Tested in port/tests/r168/test_energy_r168.c. */
#ifndef AI_R168_ENERGY_H
#define AI_R168_ENERGY_H
#include <stdint.h>
#define AI_R168_FAR 999   /* it does not come, or not within reach of this look ahead */
#define AI_R168_LOOK 90
#define AI_R168_LIM 1048576 /* 4096 units: positions are clamped here, so nothing below can overflow */

static inline int ai_r168_lim(int v, int m) { return v > m ? m : v < -m ? -m : v; }
static inline int ai_r168_isqrt(int64_t v) {
    int64_t r = 0, b = (int64_t)1 << 44;
    if (v <= 0) return 0;
    while (b > v) b >>= 2;
    while (b) { if (v >= r + b) { v -= r + b; r = (r >> 1) + b; } else r >>= 1; b >>= 2; }
    return (int)r;
}
/* r: from the attack to the fighter; v: what the attack moves in a tick, less what the fighter moves. Ticks until it is
   within reach (Q8) of him, or until it passes nearest; miss: how near it passes. Moving away or still: FAR. */
static inline int ai_r168_eta(const int r[3], const int v[3], int reach, int *miss) {
    int64_t dot = 0, v2 = 0, r2 = 0, t, c2 = 0;
    int k, d, sp, lead;
    for (k = 0; k < 3; k++) {
        int64_t a = ai_r168_lim(r[k], AI_R168_LIM), b = ai_r168_lim(v[k], 65536);
        dot += a * b; v2 += b * b; r2 += a * a;
    }
    d = ai_r168_isqrt(r2);
    if (miss) *miss = d;
    if (d <= reach) return 0;
    if (v2 < 16 || dot <= 0) return AI_R168_FAR;
    t = dot * 256 / v2;                       /* Q8 ticks, below 2^50 / 16 */
    if (t > AI_R168_LOOK * 256) return AI_R168_FAR;
    for (k = 0; k < 3; k++) {
        int64_t c = ai_r168_lim(r[k], AI_R168_LIM) - (int64_t)ai_r168_lim(v[k], 65536) * t / 256;
        c2 += c * c;
    }
    k = ai_r168_isqrt(c2);
    if (miss) *miss = k;
    sp = ai_r168_isqrt(v2);
    if (k < reach && sp > 0) {                /* it touches him before the nearest point */
        lead = (int)((int64_t)ai_r168_isqrt((int64_t)reach * reach - c2) * 256 / sp);
        t = t > lead ? t - lead : 0;
    }
    return (int)((t + 128) / 256);
}

/* What the fighter's brain did about a technique. */
enum { AI_R168_D_NONE, AI_R168_D_DICE, AI_R168_D_SLIP, AI_R168_D_WAIT, AI_R168_D_DONE, AI_R168_D_BUSY, AI_R168_D_COOL,
       AI_R168_D_OTHER, AI_R168_D_TANK, AI_R168_D_OVER };
/* How a threat ended. */
enum { AI_R168_NOSHOT, AI_R168_WIDE, AI_R168_DODGED, AI_R168_GUARDED, AI_R168_TURNED, AI_R168_COMBO, AI_R168_DROPPED,
       AI_R168_EARLY, AI_R168_PIERCED, AI_R168_NOTSEEN, AI_R168_NODICE, AI_R168_SLIPPED, AI_R168_WASBUSY, AI_R168_COOLING,
       AI_R168_LATE, AI_R168_ATTACKING, AI_R168_ONPURPOSE, AI_R168_CAUSES };
typedef struct {
    int shot, near_, contact;            /* tick of the first shot, did one come near, tick of the first contact (-1) */
    int dodge, turned, guard, hit;       /* contacts by outcome (turned: deflected, reflected, absorbed) */
    int guard_at, guard_end, evade_at, evade_end; /* first and last tick seen guarding / evading during the threat, -1 */
    int stun, guarding, attacking;       /* at the first hit: reeling already, in guard, in an attack of its own */
    int dec, start;                      /* AI_R168_D_*, tick the threat began */
} AiR168End;
static inline int ai_r168_cause(const AiR168End *e) {
    if (e->hit <= 0) {
        if (e->turned) return AI_R168_TURNED;
        if (e->guard) return AI_R168_GUARDED;
        if (e->dodge) return AI_R168_DODGED;
        if (e->shot < 0) return AI_R168_NOSHOT;
        return e->near_ && e->evade_at >= 0 ? AI_R168_DODGED : AI_R168_WIDE;
    }
    if (e->stun) return AI_R168_COMBO;
    if (e->guarding) return AI_R168_PIERCED;
    if (e->guard_end >= e->start && e->guard_end < e->contact && e->contact - e->guard_end <= 45) return AI_R168_DROPPED;
    if (e->evade_end >= e->start && e->evade_end < e->contact) return AI_R168_EARLY;
    if (e->dec == AI_R168_D_TANK) return AI_R168_ONPURPOSE;
    if (e->dec == AI_R168_D_DICE) return AI_R168_NODICE;
    if (e->dec == AI_R168_D_SLIP) return AI_R168_SLIPPED;
    if (e->dec == AI_R168_D_BUSY) return AI_R168_WASBUSY;
    if (e->dec == AI_R168_D_COOL || e->dec == AI_R168_D_OTHER) return AI_R168_COOLING;
    if (e->attacking) return AI_R168_ATTACKING;
    return e->dec == AI_R168_D_NONE ? AI_R168_NOTSEEN : AI_R168_LATE;
}
#endif
