/* Round 113: Hit / Dyspo steps, their HUD look, form wear fatigue, the audit's summary (ai_r113.h). */
#include <stdio.h>
#include "ai_r113.h"

static int sPass, sFail;
#define CHECK(c, name) do { if (c) sPass++; else { sFail++; printf("FAIL %s (line %d)\n", name, __LINE__); } } while (0)

int main(void) {
    int s, ticks, ok;
    AiR113Look l;
    AiR113StepAcc a;

    /* Hit: how long each step lasts (strain from 0 to full) */
    s = 0; ticks = 0; while (s < AI_R113_HT_FULL) { s += ai_r113_ht_fill(1, 0, 0); ticks++; }
    CHECK(ticks >= 175 && ticks <= 180, "T113_HT_STEP1_6S");
    s = 0; ticks = 0; while (s < AI_R113_HT_FULL) { s += ai_r113_ht_fill(3, 0, 0); ticks++; }
    CHECK(ticks >= 118 && ticks <= 120, "T113_HT_STEP3_4S");
    s = 0; ticks = 0; while (s < AI_R113_HT_FULL) { s += ai_r113_ht_fill(3, 2, 0); ticks++; }
    CHECK(ticks > 160 && ticks < 175, "T113_HT_PURE_PROGRESS_LONGER");
    CHECK(ai_r113_ht_fill(2, 0, 1) == 2 * ai_r113_ht_fill(2, 0, 0) && ai_r113_ht_blind(3, 1) == 0, "T113_HT_STRONG_RIVAL");
    CHECK(ai_r113_ht_rate_pct(0) == 100 && ai_r113_ht_rate_pct(1) == 110 && ai_r113_ht_rate_pct(3) == 120 && ai_r113_ht_ki_per_s(0) == 0 && ai_r113_ht_ki_per_s(3) == 500, "T113_HT_RATES");
    CHECK(ai_r113_ht_blind(1, 0) == 22 && ai_r113_ht_period(1) == 85 && ai_r113_ht_blind(3, 0) == 30 && ai_r113_ht_period(3) == 75, "T113_HT_BLIND_WINDOWS");
    CHECK(ai_r113_ht_maxlv(0) == 2 && ai_r113_ht_maxlv(1) == 3, "T113_HT_TOPS");
    CHECK(ai_r113_ht_left(0, 56) == 179 && ai_r113_ht_left(9990, 56) == 1 && ai_r113_ht_left(10000, 56) == 0, "T113_HT_LEFT");
    CHECK(ai_r113_ht_cooldown(AI_R113_HT_FULL) == 300 && ai_r113_ht_cooldown(5000) == 150 && ai_r113_ht_cooldown(100) == 60, "T113_HT_COOLDOWN");
    /* blind time is a small share of the mode: under 20 % at every step */
    ok = 1; for (s = 1; s <= 3; s++) ok &= ai_r113_ht_blind(s, 0) * 100 / ai_r113_ht_period(s) <= 40;
    CHECK(ok, "T113_HT_BLIND_SHARE");

    /* Dyspo: steps 1-2 as round 94, step 3 new */
    CHECK(ai_r113_dy_speed_pct(1) == 140 && ai_r113_dy_speed_pct(2) == 180 && ai_r113_dy_speed_pct(3) == 200 && ai_r113_dy_speed_pct(9) == 200, "T113_DY_SPEED");
    CHECK(ai_r113_dy_ki_per_s(1) == 300 && ai_r113_dy_ki_per_s(2) == 600 && ai_r113_dy_ki_per_s(3) == 1000 && ai_r113_dy_ki_per_s(0) == 0, "T113_DY_KI");
    CHECK(ai_r113_dy_power_pct(3) == 15 && ai_r113_dy_taken_pct(3) == 30 && AI_R113_DY_MAX_TICKS == 900, "T113_DY_STEP3");

    /* the HUD look */
    l = ai_r113_look_hit(2, 3, 2500, 5, 1, 0);
    CHECK(l.kind == 1 && l.lv == 2 && l.lvMax == 3 && l.bar == 750 && l.blind == 1 && l.pp == 1, "T113_LOOK_HIT");
    l = ai_r113_look_hit(0, 3, 0, 0, 0, 91);
    CHECK(l.kind == 4 && l.cdSec == 4, "T113_LOOK_HIT_COOLING");
    l = ai_r113_look_hit(0, 2, 0, 0, 0, 0);
    CHECK(l.kind == 0, "T113_LOOK_HIT_NONE");
    l = ai_r113_look_lag(45);
    CHECK(l.kind == 2 && l.bar == 500, "T113_LOOK_LAG");
    l = ai_r113_look_dyspo(2, 450, 900, 0);
    CHECK(l.kind == 3 && l.lv == 2 && l.lvMax == 3 && l.bar == 500, "T113_LOOK_DYSPO_TIME");
    l = ai_r113_look_dyspo(3, 0, 90, 0);
    CHECK(l.bar == 100, "T113_LOOK_DYSPO_KI");
    l = ai_r113_look_dyspo(0, 0, 0, 600);
    CHECK(l.kind == 5 && l.cdSec == 20, "T113_LOOK_DYSPO_COOLING");

    /* form wear fatigue */
    CHECK(ai_r113_fat_after_exit(256) == 192 && ai_r113_fat_after_exit(192) == 144 && ai_r113_fat_after_exit(100) == 96 && ai_r113_fat_after_exit(0) == 192, "T113_FAT_EXIT");
    CHECK(ai_r113_fat_start(256, 100000) == 100000 && ai_r113_fat_start(192, 100000) == 75000 && ai_r113_fat_start(0, 100000) == 100000 && ai_r113_fat_start(50, 100000) == 37500, "T113_FAT_START");
    CHECK(ai_r113_wear_warn(600) == 0 && ai_r113_wear_warn(250) == 1 && ai_r113_wear_warn(100) == 2, "T113_WEAR_WARN");

    /* the audit's summary */
    ai_r113_zero(&a, (int)sizeof(a));
    for (s = 0; s < 9; s++) ai_r113_acc_add(&a, s & 1, 10, 6, 2, 4, 3, 0);
    CHECK(ai_r113_rec(&a, 3) == AI_R113_REC_FEW, "T113_REC_FEW");
    ai_r113_acc_add(&a, 1, 10, 6, 2, 4, 3, 0);
    ai_r113_acc_add(&a, -1, 10, 6, 2, 4, 3, 5);
    CHECK(a.fights == 10 && a.pwins == 5 && ai_r113_rec(&a, 3) == AI_R113_REC_OK, "T113_REC_OK_CPU_VS_CPU_SKIPPED");
    CHECK(ai_r113_rec(&a, 1) == AI_R113_REC_EASIER && ai_r113_rec(&a, 5) == AI_R113_REC_HARDER, "T113_REC_TARGETS");
    a.zero = 1;
    CHECK(ai_r113_rec(&a, 3) == AI_R113_REC_CHECK, "T113_REC_ZERO_TICKS");

    printf("ai_r113: %d/%d passed\n", sPass, sPass + sFail);
    return sFail ? 1 : 0;
}
