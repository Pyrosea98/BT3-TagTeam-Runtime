/* Round 176: the guest with the cape: his sun, his shadow (mech_r176.h) and his cards. */
#include <stdio.h>
#include <string.h>
#include "mod_r135_roster.h"
#include "mod_kakumei.h"
#include "mech_r176.h"
static int bad;
#define CK(c, ...) do { if (!(c)) { bad++; printf("FAIL " __VA_ARGS__); printf("\n"); } } while (0)
enum { B = MECH_R176_BASE, F = MECH_R176_FORM, V = MECH_R176_VOID };
/* seconds of the form until something is asked for; a blow of pm taken every gap ticks (0: none) */
static int until(MechR176 *s, int cos, int ph, int gap, int pm, int max, int *what) {
    int t, h; *what = 0;
    for (t = 1; t <= max * 30; t++) { if (gap && t % gap == 0) mech_r176_took(s, cos, ph, pm, pm * 100); if ((*what = mech_r176_tick(s, cos, ph, &h))) return t / 30; }
    return -1;
}
int main(void) {
    MechR176 s; int i, w, t, h, sum, c = R135_ID_GUEST_CAPE;
    static const int tier[8] = {1, 2, 3, 3, 4, 5, 6, 7};
    /* the cards: nobody else changes number, every Traje has its form, only 2 and 4 the other one */
    CK(c == 1256 && R135_LAST_ID == 1264 && R135_TAIL2_ID == 1255 && r135_card(1254)->owner == 1254, "ids %d %d", c, R135_LAST_ID);
    CK(r135_card(1255)->owner != 1254 && r135_at(r135_card(1255)->owner, r135_card(1255)->tier) == 1255, "the one of round 167 is still found");
    for (i = 0; i < 9; i++) CK(r135_at(c, i) == c + i, "tier %d", i);
    CK(kak_cape(c) && kak_cape(c + 8) && !kak_cape(1255) && !kak_cape(427) && !kak_wheel(c), "who he is");
    for (i = 0; i < 8; i++) {
        static const char *const pw[8][2] = {{"20M", "150M"}, {"600M", "2.400M"}, {"15MM", "50MM"}, {"30MM", "100MM"}, {"100MM", "200MM"}, {"150MM", "350MM"}, {"20MM", "75MM"}, {"50MM", "160MM"}}; int k, n = 0;
        for (k = 1; k < 9; k++) if (r135_form_ok(c, i, c + k)) n++;
        CK(r135_form_ok(c, i, c + tier[i]) && n == (mech_r176_void_s(i) ? 2 : 1), "Traje %d: %d forms", i + 1, n);
        CK(!strcmp(r135_outfit(c, i)->power, pw[i][0]) && !strcmp(r135_outfit(c + tier[i], i)->power, pw[i][1]), "Traje %d power", i + 1);
        CK(kak_label(c, i, 1) && kak_label(c, i, 0), "label %d", i);
    }
    CK(!strcmp(r135_outfit(c + 8, 1)->power, "3.600M") && !strcmp(r135_outfit(c + 8, 3)->power, "150MM"), "the other one is worth half more");
    /* the sun */
    mech_r176_reset(&s); CK(!mech_r176_can_form(&s), "no sun, no form");
    for (i = 0; i < 9; i++) mech_r176_gave(&s, 1, B, 28); CK(mech_r176_can_form(&s) && s.shadow == 0, "a quarter of a life opens his form (%d)", s.sun);
    for (i = 0; i < 9; i++) mech_r176_gave(&s, 1, F, 28); CK(s.sun == 1000 && s.shadow > 0, "whole sun");
    mech_r176_tech(&s, 1, 1); CK(s.sun == 1000 && !s.charge, "his Blast 2 costs no sun");
    mech_r176_tech(&s, 1, 2); CK(s.sun == 500 && s.ult && mech_r176_give_pct(&s, 1, B, 1) == 125 && mech_r176_give_pct(&s, 1, B, 0) == 100, "the great blow"); mech_r176_tech(&s, 1, 0); CK(!s.ult, "it ends");
    mech_r176_reset(&s); s.sun = 1000; mech_r176_tech(&s, 6, 1); CK(s.charge && mech_r176_give_pct(&s, 6, B, 0) == 115, "Traje 7 loads it");
    /* the shadow */
    mech_r176_reset(&s); t = until(&s, 1, F, 0, 0, 400, &w); CK(t >= 190 && t <= 210 && w == MECH_R176_GO_VOID, "alone: %d s", t);
    mech_r176_reset(&s); t = until(&s, 1, F, 45, 20, 400, &w); CK(t >= 25 && t <= 60, "taking blows: %d s", t); h = t;
    mech_r176_reset(&s); t = until(&s, 1, F, 3, 20, 400, &w); CK(t >= 5 && t <= h, "a hail of them has a top a second: %d s", t);
    CK(mech_r176_give_pct(&s, 1, F, 0) == 120 && mech_r176_take_pct(&s, 1, F) == 128 && mech_r176_take_pct(&s, 5, F) == 100 && mech_r176_take_pct(&s, 4, F) == 114, "what the shadow gives and asks for");
    CK(mech_r176_calm(&s, 1, F) == 350 && s.shadow == 650, "the calm");
    CK(!mech_r176_calm(&s, 4, F) && s.shadow == 650, "no calm in the shadow");
    /* Trajes 2 and 4 */
    for (i = 1; i < 4; i += 2) { mech_r176_reset(&s); mech_r176_enter_void(&s, i); t = until(&s, i, V, 0, 0, 90, &w); CK(t == mech_r176_void_s(i) && w == MECH_R176_LEAVE_VOID, "Traje %d: %d s", i + 1, t);
        CK(mech_r176_tick(&s, i, V, &h) == MECH_R176_LEAVE_VOID, "it insists until it happens");
        mech_r176_leave_void(&s); CK(mech_r176_give_pct(&s, i, B, 0) == 80 && !mech_r176_can_form(&s), "spent");
        mech_r176_gave(&s, i, B, 100); CK(s.sun == 0, "no sun while spent");
        for (t = 0; t < 12 * 30; t++) mech_r176_tick(&s, i, B, &h); CK(mech_r176_give_pct(&s, i, B, 0) == 100, "rested");
        s.shadow = 1000; for (t = 0, w = 0; t < 47 * 30; t++) if (mech_r176_tick(&s, i, F, &h)) w++; CK(!w, "not again in a minute"); t = until(&s, i, F, 0, 0, 5, &w); CK(t >= 0 && w == MECH_R176_GO_VOID, "and then again"); }
    /* 1 and 3 lose it, 6 pays nothing */
    for (i = 0; i < 8; i++) { mech_r176_reset(&s); s.shadow = 1000; w = mech_r176_tick(&s, i, F, &h); CK((w == MECH_R176_LOSE_FORM) == (i == 0 || i == 2), "Traje %d falls %d", i + 1, w); }
    mech_r176_lose_form(&s); CK(s.spent == 240 && s.shadow == 0, "eight seconds");
    /* death, once */
    for (i = 0; i < 8; i++) { mech_r176_reset(&s); w = mech_r176_stands(&s, i, 100000); CK(w == (i == 3 || i == 4 || i == 7), "Traje %d stands %d", i + 1, w); if (!w) continue;
        CK(mech_r176_take_pct(&s, i, F) == 0, "not touched while he gets up"); for (sum = t = 0; t < 90; t++) { mech_r176_tick(&s, i, B, &h); sum += h; } CK(sum == 20000 && s.rise == 0, "a fifth: %d", sum); CK(!mech_r176_stands(&s, i, 100000), "only once"); }
    mech_r176_reset(&s); s.spent = 100; mech_r176_stands(&s, 3, 100000); CK(s.owed == 15000, "less if spent");
    /* Traje 8 mends */
    mech_r176_reset(&s); mech_r176_took(&s, 7, B, 60, 6000); for (sum = t = 0; t < 130; t++) { mech_r176_tick(&s, 7, B, &h); sum += h; } CK(sum == 2400, "two fifths: %d", sum);
    mech_r176_took(&s, 7, B, 60, 6000); for (sum = t = 0; t < 130; t++) { if (t == 60) mech_r176_took(&s, 7, B, 5, 500); mech_r176_tick(&s, 7, B, &h); sum += h; } CK(sum < 1300, "cut short: %d", sum);
    /* the CPU and the bar */
    mech_r176_reset(&s); s.shadow = 720; CK(mech_r176_wants_calm(&s, 1, F, 40, 60, 60, 0) && !mech_r176_wants_calm(&s, 1, F, 12, 60, 60, 0) && !mech_r176_wants_calm(&s, 1, F, 40, 30, 60, 0) && !mech_r176_wants_calm(&s, 1, F, 40, 60, 60, 1) && mech_r176_wants_calm(&s, 0, F, 40, 30, 60, 1), "when to calm down");
    for (i = 0; i < 8; i++) { s.left = 1200; s.risen = i & 1; w = mech_r176_pack(&s, i, V); CK((w & 1023) == 720 && (w >> 10 & 127) == 40 && (w >> 20 & 7) == i && (w >> 23 & 3) == V && w >= 0, "pack %d", i); }
    printf(bad ? "R176 %d FAIL\n" : "R176 ok\n", bad); return bad != 0;
}
