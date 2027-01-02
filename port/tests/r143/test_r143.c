/* Round 143: MAX POWER with a full-bar ultimate, techniques counted when they begin, motions made to fit. */
#include <stdio.h>
#include <string.h>
#include "ai_r143.h"
#include "anim_shrink.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static unsigned char a[ANIM_SHRINK_MAX], b[0xC000 + 64];
static unsigned short map[ANIM_SHRINK_MAX / 4];
static unsigned track(unsigned at, int rot, unsigned n) { /* key j: frame j, value j */
    unsigned j;
    as_w16(a + at, rot); as_w16(a + at + 2, n);
    for (j = 0; j < n; j++) {
        if (rot) { as_w16(a + at + 4 + j * 8, j); as_w16(a + at + 4 + n * 8 + j * 2, j); }
        else { as_w16(a + at + 4 + j * 24, j); as_w16(a + at + 4 + j * 24 + 22, j); }
    }
    return (at + 4 + n * (rot ? 10 : 24) + 3) & ~3u;
}
int main(void) {
    unsigned at = 0x94 + 16, i, j, out, n, off, last;
    int ok = 1;
    check("99650 of 100000 is charged back with the rival flying", ai_r143_recharge(99650, 100000, 0, 20, 0, 1));
    check("not at close quarters", !ai_r143_recharge(99650, 100000, 0, 8, 1, 1));
    check("not with the ki for it", !ai_r143_recharge(100000, 100000, 0, 90, 1, 1));
    check("not when it was out of reach", !ai_r143_recharge(90000, 100000, 1, 90, 1, 1));
    check("a short lack is not given up", !ai_r143_give_up(200, 99650, 100000, 0, 300));
    check("a long one is", ai_r143_give_up(200, 60000, 100000, 0, 300));
    check("nor at the end of MAX POWER", ai_r143_give_up(200, 99650, 100000, 0, 40));
    check("never begun: not counted", ai_r143_verdict(0, 45, 0) == 3 && ai_r143_verdict(0, 44, 0) == 0);
    check("begun: hit or miss", ai_r143_verdict(1, 10, 5) == 1 && ai_r143_verdict(1, 149, 0) == 0 && ai_r143_verdict(1, 150, 0) == 2);
    check("opening", ai_r143_opening(0, 0) && ai_r143_opening(19, 0) && !ai_r143_opening(20, 0) && !ai_r143_opening(0, 1));
    check("idle", ai_r143_idle_limit(4, 300) == 6 && ai_r143_idle_limit(4, 10) == 20 && ai_r143_idle_limit(3, 100) == 20 && ai_r143_idle_limit(1, 500) == 40);
    a[1] = 1; as_w16(a + 2, 149); as_w16(a + 6, 0);
    for (i = 1; i < 40; i++) { as_w16(a + 6 + i * 2, at / 4); at = track(at, i & 1, 150 - i); }
    as_w16(a + 6 + 40 * 2, as_u16(a + 6 + 2)); /* two bones on one track */
    as_w16(a + 0x94 + 10, at / 4); as_w16(a + at, 0x1234); at += 28; /* a hit shape after the tracks */
    check("the sample is over a layer", at > 0xC000 && at < ANIM_SHRINK_MAX);
    memset(b, 0xEE, sizeof(b));
    out = anim_shrink(a, at, b, 0xC000, map);
    check("fits", out > 0x94 && out <= 0xC000);
    for (i = 0xC000; i < sizeof(b); i++) if (b[i] != 0xEE) ok = 0;
    check("nothing written past the layer", ok);
    for (ok = 1, i = 1; i < 40; i++) {
        off = as_u16(b + 6 + i * 2) * 4; n = as_u16(b + off + 2); last = 0;
        if ((b[off] & 1) != (i & 1) || n < 40 || off + 4 + n * ((i & 1) ? 10 : 24) > out) ok = 0;
        for (j = 0; j < n; j++) {
            unsigned v = as_u16(b + off + 4 + j * ((i & 1) ? 8 : 24)), f = (i & 1) ? as_u16(b + off + 4 + n * 8 + j * 2) : as_u16(b + off + 4 + j * 24 + 22);
            if (v != f || (j ? f <= last : f != 0)) ok = 0;
            last = f;
        }
        if (last != 149 - i) ok = 0;
    }
    check("every track keeps its first and last key, in order", ok);
    check("shared track and hit shape follow", as_u16(b + 6 + 80) == as_u16(b + 8) && as_u16(b + as_u16(b + 0x94 + 10) * 4) == 0x1234);
    check("length and events kept", as_u16(b + 2) == 149 && b[1] == 1);
    as_w16(a + 6 + 2, 0xFFFF);
    check("a broken file is refused", anim_shrink(a, at, b, 0xC000, map) == 0);
    printf("%s\n", bad ? "FAILED" : "all ok");
    return bad != 0;
}
