/* Round 168: arrival of an energy attack and the cause of a failed defence. */
#include <stdio.h>
#include <assert.h>
#include <limits.h>
#include "ai_r168_energy.h"
static int eta(int x, int y, int vx, int vy, int reach, int *m) { int r[3] = {0}, v[3] = {0}; r[0] = x * 256; r[1] = y * 256; v[0] = vx * 256; v[1] = vy * 256; return ai_r168_eta(r, v, reach * 256, m); }
int main(void) {
    int m, k, r[3], v[3];
    AiR168End e = { 40, 1, 60, 0, 0, 0, 1, -1, -1, -1, -1, 0, 0, 0, AI_R168_D_DONE, 0 };
    assert(eta(60, 0, 3, 0, 0, &m) == 20 && m == 0);
    assert(eta(60, 0, 3, 0, 3, &m) == 19);
    assert(eta(60, 10, 3, 0, 3, &m) == 20 && m == 10 * 256);      /* passes 10 units wide */
    assert(eta(60, 0, -3, 0, 3, &m) == AI_R168_FAR);              /* going away */
    assert(eta(60, 0, 0, 0, 3, &m) == AI_R168_FAR && m == 60 * 256); /* still: never "arriving" */
    assert(eta(2, 0, 0, 0, 3, &m) == 0);                          /* on him already */
    assert(eta(60, 0, 200, 0, 3, &m) == 0);                       /* nearly instant */
    assert(eta(600, 0, 3, 0, 3, &m) == AI_R168_FAR);              /* beyond the look ahead */
    for (k = 0; k < 3; k++) { r[k] = INT_MAX; v[k] = INT_MIN + 1; }
    assert(ai_r168_eta(r, v, 768, &m) == AI_R168_FAR && m > 0);
    for (k = 0; k < 3; k++) v[k] = INT_MAX;
    assert(ai_r168_eta(r, v, 768, &m) == 16 && m < 4096);
    for (k = 0; k < 40000; k += 7) { int q = ai_r168_isqrt((int64_t)k * k); assert(q == k && (k < 2 || ai_r168_isqrt((int64_t)k * k - 1) == k - 1)); }
    e.guard_at = 10; e.guard_end = 50; assert(ai_r168_cause(&e) == AI_R168_DROPPED);
    e.guarding = 1; assert(ai_r168_cause(&e) == AI_R168_PIERCED); e.guarding = 0;
    e.guard_at = e.guard_end = -1; e.evade_at = 7; e.evade_end = 19; assert(ai_r168_cause(&e) == AI_R168_EARLY);
    e.stun = 1; assert(ai_r168_cause(&e) == AI_R168_COMBO); e.stun = 0;
    e.evade_at = e.evade_end = -1; e.dec = AI_R168_D_BUSY; assert(ai_r168_cause(&e) == AI_R168_WASBUSY);
    e.dec = AI_R168_D_NONE; assert(ai_r168_cause(&e) == AI_R168_NOTSEEN); e.attacking = 1; assert(ai_r168_cause(&e) == AI_R168_ATTACKING);
    e.hit = 0; e.guard = 3; assert(ai_r168_cause(&e) == AI_R168_GUARDED);
    e.guard = 0; assert(ai_r168_cause(&e) == AI_R168_WIDE); e.evade_at = 5; assert(ai_r168_cause(&e) == AI_R168_DODGED);
    e.shot = -1; assert(ai_r168_cause(&e) == AI_R168_NOSHOT);
    printf("PASS r168 energy\n");
    return 0;
}
