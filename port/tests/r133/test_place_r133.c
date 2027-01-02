/* Round 133f: a fighter's place on the map (place_r133.h). */
#include <stdio.h>
#include <string.h>
#include <math.h>
#include "place_r133.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int main(void) {
    float r[4] = {10, -20, 300, 180}, p[60];
    unsigned h[5] = {4, 20, 40, 100, 100 + 16 * 10}, old[5] = {4, 20, 40, 100, 0};
    int i, ok = 1;
    check("133X a real place is kept", place_rec_ok(r));
    for (i = 0; i < 4; i++) { float s[4]; memcpy(s, r, sizeof s); s[i] = NAN; if (place_rec_ok(s)) ok = 0; s[i] = INFINITY; if (place_rec_ok(s)) ok = 0; s[i] = 1e20f; if (place_rec_ok(s)) ok = 0; }
    check("133X no number, no place: the angle too", ok);
    check("133X the table ends where its file says", place_rec_inside(h, 9) && !place_rec_inside(h, 10) && !place_rec_inside(h, -1) && place_rec_inside(old, 200));
    memset(p, 0, sizeof p);
    ok = place_pose_ok(p);
    for (i = 0; i < 40; i++) { memset(p, 0, sizeof p); p[i] = i & 1 ? NAN : -INFINITY; if (place_pose_ok(p)) ok = 0; }
    memset(p, 0, sizeof p); p[0] = 2300.0f; p[2] = -4584.0f; p[50] = NAN;
    check("133X a pose with one broken number is not kept", ok && place_pose_ok(p));
    return bad != 0;
}
