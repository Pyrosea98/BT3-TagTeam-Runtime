/* Round 165: how long each form of a new fighter holds (mod_r165_wear.h). */
#include <stdio.h>
#include "mod_r135_roster.h"
#include "mod_r165_wear.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static int secs(int c, int t) { const R165Wear *w = r165_wear(c, t - 1); return w ? (1000 * w->period + w->step * 3 / 2) / (3 * w->step) : 0; }
int main(void) {
    int c, t, n = 0, ok = 1, way = 1, last = 0;
    for (c = R135_FIRST_ID; c <= R135_LAST_ID; c++) for (t = 0; t < 16; t++) {
        const R165Wear *w = r165_wear(c, t);
        if (!w) continue;
        n++;
        if (w->chara != c || !w->step || !w->period || t >= r135_card(c)->costumes) { ok = 0; printf("  %d %d\n", c, t); }
        if (secs(c, t + 1) < 30 || secs(c, t + 1) > 1400) ok = 0;
        if (r135_outfit(c, t) && r135_down(c, t, r135_card(c)->twin) < 0) { way = 0; printf("  no way down %d T%d\n", c, t + 1); }
        last = c;
    }
    printf("  %d forms and Trajes, last %d\n", n, last);
    check("165 every row is a real form with its rate", ok && n > 100);
    check("165 every one of them has somewhere to fall", way);
    check("165 the roster keeps its own rates", !r165_wear(344, 0) && !r165_wear(377, 0) && !r165_wear(R135_FIRST_ID - 1, 0) && !r165_wear(925, 1) && !r165_wear(925, -1) && !r165_wear(925, 16));
    check("165 Goku / Vegeta (Super): Blue mastered from the Tournament of Power on", secs(925, 6) == 100 && secs(925, 7) == 667 && secs(925, 8) == 667 && !secs(947, 5) && secs(947, 6) == 667 && secs(947, 7) == 667 && secs(936, 1) == 667);
    check("165 Vegeta (Kakumei): Blue > Evolution > Fury", secs(1161, 1) == 1000 && secs(1162, 1) == 667 && secs(1163, 2) == 500 && secs(1172, 1) == 1000);
    check("165 Beasts like Ultra Instinct, Golden mastered", secs(1181, 2) == secs(1175, 2) && secs(1181, 2) == 111 && secs(1227, 1) == 500 && secs(1228, 2) == 111 && secs(1207, 3) == 167);
    return bad != 0;
}
