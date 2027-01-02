/* Round 200: what counts as a technique that ends a fight, the famous duels both ways round, and a camera that closes in
   without jumps and never gets inside the head. */
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include "../../include/dramatic_finish.h"
int main(void) {
    int s, t;

    assert(!FN_Kind(-1) && !FN_Kind(0x44) && !FN_Kind(0x105) && !FN_Kind(0x130));
    assert(FN_Kind(0x106) == 1 && FN_Kind(0x11A) == 1 && FN_Kind(0x11B) == 2 && FN_Kind(0x12F) == 2);
    assert(FN_Rivals(16, 108) && FN_Rivals(108, 16) && FN_Rivals(0, 29) && !FN_Rivals(0, 0) && !FN_Rivals(400, 29));
    assert(FN_Style(1, 16, 107) == 3 && FN_Style(2, 50, 51) == 0 && FN_Style(1, 50, 51) == 1 && FN_Style(1, 51, 50) == 2);
    for (s = 0; s < 4; s++) {
        FnShot a = FN_Frame(s, 0), b;
        for (t = 1; t < 300; t++, a = b) {
            b = FN_Frame(s, t);
            assert(b.dist <= a.dist + 1e-5f && b.dist > 0.5f && a.dist - b.dist < 0.05f);
            assert(fabsf(b.side - a.side) < 0.03f && fabsf(b.rise - a.rise) < 0.03f && fabsf(b.side) < 0.6f);
        }
        assert(b.roll == 0.0f && b.rise > 0.0f && b.rise < 0.15f && b.dist < 0.8f);
    }
    /* Round 201: the first beat of a duel: no jumps, never inside the winner, both ways round on some side. */
    for (s = 0; s < 64; s++) {
        FnShot a = FN_Both(s % 8 * 13, s / 8 * 17, 0), b;
        assert(fabsf(a.side) > 0.4f && fabsf(a.side) < 0.6f && a.dist >= 1.5f);
        for (t = 1; t <= FN_BEAT + 20; t++, a = b) {
            b = FN_Both(s % 8 * 13, s / 8 * 17, t);
            assert(b.dist >= a.dist && b.dist - a.dist < 0.03f && a.side * b.side > 0.0f && fabsf(b.side - a.side) < 0.02f && b.rise < 0.0f);
        }
        assert(b.dist < 2.3f && fabsf(b.roll) < 1e-6f);
    }
    puts("r200: dramatic finish ok");
    return 0;
}
