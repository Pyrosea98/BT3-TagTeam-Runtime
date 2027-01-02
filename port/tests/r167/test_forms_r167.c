/* Round 167: forms: bands, no going down and straight back up, leaving in time. */
#include <stdio.h>
#include <assert.h>
#include "ai_r167_forms.h"
int main(void) {
    AiR167Cand s = { 200, 0, 0 }, m = { 350, 18, 0 }, big = { 2000, 60, 0 }, a, b;
    int fat, k, t, rate;
    assert(ai_r167_ratio(1000000000000000000LL, 200000000000000000LL) == 500);
    assert(ai_r167_ratio(9000000000000000000LL, 1) == 10000 && ai_r167_ratio(149, 100) == 149);
    assert(ai_r167_band(100, -1) == 0 && ai_r167_band(150, -1) == 1 && ai_r167_band(151, -1) == 2 && ai_r167_band(500, -1) == 3);
    assert(ai_r167_band(151, 1) == 1 && ai_r167_band(149, 2) == 2 && ai_r167_band(490, 3) == 3 && ai_r167_band(510, 2) == 2);
    assert(ai_r167_band(300, 1) == 2 && ai_r167_band(90, 1) == 0);
    /* ten times stronger: a third for a short while beats a fifth for ever; the one that matches beats both */
    assert(ai_r167_better(3, 0, 90, 1000, 100, m, s) && !ai_r167_better(3, 0, 90, 1000, 100, s, m));
    assert(ai_r167_better(3, 0, 90, 1000, 100, big, m));
    /* a small gap: one step, and the one that matches only when losing */
    a.pow = 110; a.secs = 0; a.fragile = 0; b.pow = 180; b.secs = 0; b.fragile = 0;
    assert(ai_r167_better(1, 0, 90, 140, 100, a, b) && ai_r167_better(1, 1, 60, 140, 100, b, a));
    /* 1.5 to 5: the cheapest that matches, not the greatest; of two that match, the one that lasts */
    a.pow = 260; b.pow = 900; assert(ai_r167_better(2, 0, 90, 250, 100, a, b));
    a.secs = 18; b.pow = 300; b.secs = 120; assert(ai_r167_better(2, 0, 90, 250, 100, b, a));
    assert(ai_r167_better(2, 0, 15, 250, 100, a, b));         /* to finish both are long enough: the cheapest */
    a.pow = 300; a.secs = 18; b.pow = 130; b.secs = 0; assert(ai_r167_better(2, 0, 90, 250, 100, a, b));
    /* up and down: right after leaving a form a short form is not taken back, and any form only with real use ahead; after resting everybody can */
    for (rate = 15; rate <= 3600; rate += 15) {
        fat = 256;
        for (k = 0; k < 3; k++) {
            fat = (fat * 192 + 128) >> 8; if (fat < 96) fat = 96;
            if (rate >= 1800) assert(!ai_r167_reclimb_ok(100000 / 256 * fat, rate, 0, 0));
            for (t = 0; !ai_r167_reclimb_ok((int)(100000LL * fat / 256), rate, 0, 0); t++) { if (fat < 256) fat++; assert(t < 400); }
            assert(ai_r167_useful((int)(100000LL * fat / 256), rate, 0) >= (rate > 2300 ? 12 : 17));
        }
        assert(ai_r167_reclimb_ok(100000, rate, 0, 0));
    }
    assert(ai_r167_leave_weaker(20000, 60, 60, 25, 100) && !ai_r167_leave_weaker(20000, 60, 60, 19, 100));
    assert(!ai_r167_leave_weaker(20000, 60, 20, 90, 100) && !ai_r167_leave_weaker(20000, 18, 60, 90, 100) && !ai_r167_leave_weaker(30000, 60, 60, 90, 100));
    assert(ai_r167_losing(40, 55, 0, 0) && ai_r167_losing(80, 85, 20, 5) && !ai_r167_losing(80, 85, 20, 9) && !ai_r167_losing(80, 60, 5, 0));
    assert(ai_r167_last_gasp(18000, 3000) && !ai_r167_last_gasp(18001, 3000) && !ai_r167_last_gasp(0, 3000) && !ai_r167_last_gasp(5000, 0));
    printf("PASS r167 forms\n");
    return 0;
}
