/* Round 131: the pure part of ai_r131.h. */
#include <assert.h>
#include <stdio.h>
#include "ai_r131.h"
int main(void) {
    AiR131Grudge g = { 0, 0 }; int i, a, last;
    assert(ai_r131_grudge(&g, 100) == 0 && ai_r131_grudge(0, 1) == 0); ai_r131_hit(&g, 100); assert(ai_r131_points(ai_r131_grudge(&g, 100)) == 0); puts("PASS 131J: one hit is nothing");
    for (i = 0; i < 40; i++) ai_r131_hit(&g, 100 + i); assert(g.n == 16); last = 16; for (a = 0; a < 300; a++) { i = ai_r131_grudge(&g, 139 + a); assert(i <= last); last = i; } assert(!last && !ai_r131_grudge(&g, 139 + 240) && !ai_r131_grudge(&g, 5)); puts("PASS 131K: a beam counts 16 at most, fades, gone in 8 s, and never from the future");
    for (i = 0; i < 40; i++) assert(ai_r131_points(i) <= 28 && ai_r131_points(i) >= 0); assert(ai_r131_break(10, 3) && !ai_r131_break(9, 0) && !ai_r131_break(16, 7)); puts("PASS 131L: it leaves its rival only for one that hurts it far more");
    return 0;
}
