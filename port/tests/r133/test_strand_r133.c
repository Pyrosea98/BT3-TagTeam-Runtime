/* Round 133e: when a model change is finished without its fighter (ai_change_strand.h). */
#include <stdio.h>
#include "ai_change_strand.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int main(void) {
    int s, t, ok = 1;
    for (s = 0; s < 6; s++) for (t = 0; t < 2000; t += 7) if (s != 3 && s != 4 && ai_change_stranded(s, 0x104, 0x34, t, 0)) ok = 0;
    check("133Q a change still loading is never cut", ok);
    check("133Q dodged out of the scene: 1.5 s", !ai_change_stranded(3, 0x104, 0xB, 44, 0) && ai_change_stranded(3, 0x104, 0xB, 45, 0) && ai_change_stranded(3, 0x12F, 0x34, 45, 0));
    check("133Q inside its scene it waits 12 s", !ai_change_stranded(3, 0x106, 0x106, 359, 0) && ai_change_stranded(3, 0x12F, 0x12F, 360, 0) && !ai_change_stranded(3, 0xEC, 0xEC, 200, 0));
    check("133Q asked from a common action: it keeps its time there", !ai_change_stranded(3, 7, 7, 100, 0) && ai_change_stranded(3, 7, 7, 360, 0));
    check("133Q in Story 10 s, and 30 s inside a scene", !ai_change_stranded(3, 0x104, 0xB, 299, 1) && ai_change_stranded(3, 0x104, 0xB, 300, 1) && !ai_change_stranded(3, 0x106, 0x106, 899, 1) && ai_change_stranded(3, 0x106, 0x106, 900, 1));
    check("133Q two changes at once: 2 s", !ai_change_crossed(3, 1, 0xED, 59) && ai_change_crossed(3, 1, 0xED, 60) && !ai_change_crossed(3, 0, 0xED, 999) && !ai_change_crossed(3, 1, 7, 999) && !ai_change_crossed(1, 1, 0xED, 999));
    check("133Q no vanishing out of a scene or over a change", ai_change_may_vanish(0xC1, 0) && !ai_change_may_vanish(0xC1, 1) && !ai_change_may_vanish(0x104, 0) && !ai_change_may_vanish(0xEC, 0));
    /* Round 193: the time stops for the scene's own fighters only */
    ok = 1;
    for (t = 0x104; t <= 0x13F; t++) if (ai_change_stops(t, 0, 0, 1) || !ai_change_stops(t, 1, 0, 0) || !ai_change_stops(t, 0, 1, 0)) ok = 0;
    check("193A a technique's scene stops its own fighters, not the others", ok);
    check("193A a change of form stops who it holds", ai_change_stops(0xEC, 0, 0, 1) && !ai_change_stops(0xEC, 0, 0, 0) && ai_change_stops(0xF4, 1, 0, 0) && ai_change_stops(0x103, 0, 0, 1) && ai_change_stops(0x140, 0, 0, 1));
    return bad != 0;
}
