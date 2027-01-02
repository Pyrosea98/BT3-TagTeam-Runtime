/* Round 214: Beerus by percentages, the echo of the God (mech_r214.h). */
#include <stdio.h>
#include <string.h>
#include "mech_r214.h"
static int bad;
#define CK(c, ...) do { if (!(c)) { bad++; printf("FAIL " __VA_ARGS__); printf("\n"); } } while (0)
#define MB 1000000000000LL
/* seconds to reach goal pm of what he wants, a blow of pm every gap ticks; life lost in *lost */
static int climb(int cos, long long riv, int hp, int gap, int pm, int max, int *lost, MechR214 *s) {
    int t, door; *lost = 0; mech_r214_begin(s, cos, riv);
    for (t = 1; t <= max * 30; t++) {
        if (!gap) s->idle = 0; /* (round 216: a fight that goes on) */
        mech_r214_tick(s, riv, hp, 0);
        if (gap && t % gap == 0) *lost += mech_r214_hit(s, pm, &door);
        if (s->pos >= s->want) return t / 30;
    }
    return -1;
}
int main(void) {
    MechR214 s; int i, t, l, l2, d; long long p, q;
    CK(mech_r214_power(0) == 50000000LL && mech_r214_power(6000) == 50 * MB && mech_r214_power(11000) == 5000000 * MB, "ends");
    CK(mech_r214_power(-5000) == 500 && mech_r214_power(-1000) == 5000000, "the least");
    for (i = -4000, p = mech_r214_power(-4001); i <= 11000; i++, p = q) { q = mech_r214_power(i); if (q <= p) { CK(0, "power falls at %d", i); break; } if (mech_r214_pos(q) != i) { CK(0, "pos %d -> %d", i, mech_r214_pos(q)); break; } }
    for (i = -4999; i <= 11000; i++) if (mech_r214_health(i) < mech_r214_health(i - 1)) { CK(0, "life falls at %d", i); break; }
    CK(mech_r214_health(11000) == 14006645 && mech_r214_health(6000) == 600000, "life");
    for (i = 0; i < 8; i++) { MechR214Suit u = mech_r214_suit(i); CK(u.floor < u.top && u.top <= 11000, "suit %d", i); }
    CK(mech_r214_power(mech_r214_suit(7).top) > 1000000 * MB, "Traje 8 ends over the other one's 1T");
    CK(mech_r214_start(0, 1500 * MB) == 6000 && mech_r214_start(0, 150000000LL) < 500, "starts");
    for (i = 0; i < 8; i++) { static const long long r[5] = {150000000LL, 5000000000LL, 100000000000LL, 44000000000000LL, 100000000000000LL}; for (d = 0; d < 5; d++) { p = mech_r214_power(mech_r214_start(i, r[d])); CK(p <= r[d] / 10 * 7, "Traje %d starts over rival %d: %lld", i + 1, d, p); } CK(mech_r214_start(i, 300000 * MB) == mech_r214_suit(i).floor, "Traje %d, its floor", i + 1); }
    /* even fights below: never over 120 % of the rival */
    for (i = 0; i < 6; i++) { static const long long r[6] = {150000000LL, 5000000000LL, 100000000000LL, 5500000000000LL, 44000000000000LL, 100000000000000LL};
        t = climb(0, r[i], 100, 0, 0, 90, &l, &s); p = mech_r214_power(s.pos); CK(t >= 0 && p <= r[i] / 100 * 81 && p >= r[i] / 100 * 38, "rival %d: %lld after %d s", i, p, t);
        mech_r214_begin(&s, 0, r[i]); for (d = 0; d < 9000; d++) { s.idle = 0; mech_r214_tick(&s, r[i], 20, 0); } p = mech_r214_power(s.pos); CK(p <= r[i] / 100 * 121 && p >= r[i] / 100 * 58, "last third, rival %d: %lld", i, p); }
    /* against the strongest: he gets there, and it costs */
    t = climb(0, 300000 * MB, 100, 20, 60, 90, &l, &s); CK(t >= 4 && t <= 20 && l >= 120 && l <= 700, "Ultra Instinct under fire: %d s, %d thousandths", t, l); printf("ui %d s %d pm pos %d\n", t, l, s.pos);
    t = climb(0, 300000 * MB, 100, 300, 1, 90, &l2, &s); CK(t >= 10 && t <= 40, "hardly touched: %d s", t); printf("hardly touched %d s\n", t);
    /* the startle */
    mech_r214_begin(&s, 0, 300000 * MB); mech_r214_tick(&s, 300000 * MB, 100, 0); i = s.pos; l = mech_r214_hit(&s, 400, &d); CK(l == 120 && s.pos > i + 900, "startled: %d, %d", l, s.pos);
    CK(mech_r214_hit(&s, 400, &d) <= 40, "once");
    mech_r214_begin(&s, 0, 100 * MB); mech_r214_tick(&s, 100 * MB, 100, 0); CK(mech_r214_hit(&s, 400, &d) == 400, "no help against an equal");
    /* the rival falls: he comes down with him, one step of ten at most */
    climb(0, 300000 * MB, 100, 0, 0, 90, &l, &s); i = s.pos; for (t = 0; t < 1800; t++) { s.idle = 0; mech_r214_tick(&s, 100 * MB, 100, 0); }
    CK(s.pos == i - 1000, "comes down one step of ten: %d -> %d", i, s.pos);
    CK(mech_r214_elite(100 * MB) == -33 && mech_r214_elite(1500LL) == -50, "elite");
    CK(mech_r214_sum(3, 4) == 7 && mech_r214_sum(1800000000000000000LL, 1800000000000000000LL) == 1900000000000000000LL && mech_r214_sum(0, 5) == 5, "the sum");
    CK(mech_r214_share(200, 100, 0) == 200 && mech_r214_share(200, 100, 1) == 100 && mech_r214_share(300, 200, 1) == 200, "with a mate, his part");
    CK(mech_r214_reach(100 * MB, 100 * MB) == 0 && mech_r214_reach(100 * MB, 1000 * MB) == 10 && mech_r214_reach(100 * MB, 300000 * MB) == 25, "in reserve %d", mech_r214_reach(100 * MB, 1000 * MB));
    mech_r214_begin(&s, 0, 9000000000000000000LL); for (t = 0; t < 9000; t++) { s.idle = 0; mech_r214_tick(&s, 9000000000000000000LL, 10, 80); }
    CK(s.pos == 11000, "a rival over him: 100 %% (%d)", s.pos);
    /* round 216: his moods */
    mech_r214_begin(&s, 0, 300000 * MB); mech_r214_tick(&s, 300000 * MB, 100, 0); CK(!s.joy && !s.bored, "the usual one");
    for (i = 0; i < 4; i++) { mech_r214_hit(&s, 30, &d); mech_r214_tick(&s, 300000 * MB, 100, 0); } CK(s.joy > 0, "a good string of blows");
    for (t = 0; t < 400; t++) { if (t % 60 == 0) mech_r214_hit(&s, 1, &d); mech_r214_tick(&s, 300000 * MB, 100, 0); } CK(!s.joy && s.joyRest > 0, "it passes");
    climb(0, 5 * MB, 100, 0, 0, 90, &l, &s); s.idle = 0; s.bored = 0; s.joy = s.joyRest = 0; mech_r214_tick(&s, 11 * MB, 100, 0); CK(s.joy > 0, "a stronger form in front of him");
    climb(0, 100 * MB, 100, 0, 0, 90, &l, &s); i = s.pos; s.idle = 0; s.bored = 0; for (t = 0; t < 449; t++) mech_r214_tick(&s, 100 * MB, 100, 0);
    CK(!s.bored && s.pos == i, "fourteen seconds");
    for (t = 0; t < 900; t++) mech_r214_tick(&s, 100 * MB, 100, 0);
    CK(s.bored && s.pos == i - 500, "bored, half a plate: %d -> %d", i, s.pos);
    mech_r214_hit(&s, 10, &d); for (t = 0; t < 300; t++) mech_r214_tick(&s, 100 * MB, 100, 0);
    CK(!s.bored && s.pos == s.want, "a blow wakes him up");
    { /* round 218: the game is over, and the Destroyer */
        int k, h, got = 0, n1 = 0; long long a, b;
        mech_r214_begin(&s, 0, 200 * MB); for (t = 0; t < 3000; t++) { s.idle = 0; mech_r214_tick(&s, 200 * MB, 100, 0); } a = mech_r214_power(s.pos); CK(a > 110 * MB && a < 160 * MB, "two Gods: %lld", a / MB);
        for (t = 0; t < 200; t++) mech_r214_patience(&s, 70, 1, 200, 100, 1);
        mech_r214_note(&s, 1, 300); CK(!mech_r214_patience(&s, 70, 1, 200, 100, 1), "not in the first eight seconds");
        for (t = 0; t < 300; t++) CK(!mech_r214_patience(&s, 70, 1, 200, 100, 1) || t > 30, "first");
        mech_r214_reset(&s); mech_r214_begin(&s, 0, 200 * MB); for (t = 0; t < 300; t++) { CK(!mech_r214_patience(&s, 70, 2, 200, 100, 1), "calm"); mech_r214_tick(&s, 200 * MB, 70, 0); }
        mech_r214_note(&s, 1, 100); mech_r214_note(&s, 2, 100); CK(!mech_r214_patience(&s, 70, 2, 200, 100, 0) && s.armed == 1, "it waits for the technique to end");
        k = mech_r214_patience(&s, 70, 2, 200, 100, 1); CK(k == 1 && s.left == 450 && mech_r214_armour(&s, 1) == 0, "it begins: %d %d", k, s.left);
        b = mech_r214_power(s.pos);
        for (t = 0; t < 449; t++) { mech_r214_tick(&s, 200 * MB, 70, 0); h = mech_r214_heal(&s); got += h; CK(!mech_r214_patience(&s, 70, 2, 200, 100, 1), "it lasts"); if (t == 120) n1 = s.pos; }
        CK(mech_r214_power(n1) > 200 * MB && mech_r214_power(n1) < 330 * MB && b < 160 * MB, "four seconds: %lld", mech_r214_power(n1) / MB); CK(got == 50, "a twentieth comes back: %d", got);
        CK(mech_r214_patience(&s, 70, 2, 200, 100, 1) == 3 && s.tired > 0 && mech_r214_armour(&s, 3) == 64 && mech_r214_reply(&s) == 100, "he loses interest");
        mech_r214_note(&s, 1, 300); CK(!mech_r214_patience(&s, 60, 2, 200, 100, 1), "not again so soon");
        for (t = 0; t < 900; t++) mech_r214_patience(&s, 60, 2, 200, 100, 1);
        mech_r214_note(&s, 1, 300); CK(mech_r214_patience(&s, 60, 2, 200, 100, 1) == 1, "the second time");
        for (t = 0; t < 1400; t++) mech_r214_patience(&s, 60, 2, 200, 100, 1);
        mech_r214_note(&s, 1, 300); CK(mech_r214_patience(&s, 60, 2, 200, 100, 1) == 2, "the third is for good");
        for (got = t = 0; t < 9000; t++) { got += mech_r214_heal(&s); CK(!mech_r214_patience(&s, 60, 2, 200, 100, 1) && s.game == 2, "until the end"); } CK(got == 120 && s.healed <= 200, "an eighth: %d", got);
        mech_r214_reset(&s); mech_r214_begin(&s, 0, 200 * MB); for (t = 0; t < 300; t++) mech_r214_patience(&s, 90, 1, 200, 100, 1);
        CK(!mech_r214_patience(&s, 25, 1, 200, 8, 1), "the rival is done for"); CK(!mech_r214_patience(&s, 25, 1, 10, 100, 1), "a weak one"); CK(mech_r214_patience(&s, 25, 1, 120, 100, 1) == 2, "at the end, an equal");
        mech_r214_begin(&s, 1, 200 * MB); s.game = 1; for (t = 0; t < 900; t++) mech_r214_tick(&s, 200 * MB, 20, 25); CK(s.pos == 6000, "the top of his Traje holds: %d", s.pos);
        mech_r214_begin(&s, 0, 200 * MB); s.age = 100; CK(mech_r214_armour(&s, 1) == 100, "the first"); mech_r214_note(&s, 1, 10); CK(mech_r214_armour(&s, 2) == 65 && mech_r214_armour(&s, 1) == 100, "the second at once");
        mech_r214_begin(&s, 0, 200 * MB); for (t = 0; t < 400; t++) { if (t % 20 == 0) mech_r214_note(&s, t / 20 % 2, 8); if (mech_r214_patience(&s, 80, 2, 200, 100, 1)) break; } CK(t >= 239 && t < 400, "surrounded: %d", t);
        for (k = 2; k <= 3; k++) { /* round 219: worn down slowly, 1 % of his life a second by one blow at a time */
            mech_r214_begin(&s, 0, 200 * MB); for (h = t = 0; t < 1500 && !h; t++) { if (t % 90 == 0) mech_r214_note(&s, 1, 30); h = mech_r214_patience(&s, 100 - t / 30, k, 80, 100, 1); }
            CK(k == 2 ? !h : h == 1 && t > 1170 && t < 1260, "worn down by %d: %d at %d", k, h, t); }
        mech_r214_begin(&s, 0, 200 * MB); for (t = 0; t < 900; t++) { if (t % 90 == 0) mech_r214_note(&s, 1, 30); CK(!mech_r214_patience(&s, 50, 4, 10, 100, 1), "weak ones do not worry him"); }
    }
    CK(mech_r214_echo_power(0, 3) == 44 * MB && mech_r214_echo_power(1, 3) == 0 && mech_r214_echo_power(1, 2) == 11 * MB && mech_r214_echo_power(0, 4) == 0 && mech_r214_echo_ticks(1) == 300, "the echo");
    printf(bad ? "%d FAIL\n" : "r214 ok\n", bad); return bad != 0;
}
