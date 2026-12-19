/* Rounds 64-69: unit tests of port/include/ai_pure_r64.h, no game needed.
   gcc -std=c99 -O1 -Wall -Werror -I port/include port/tests/r64/test_ai_pure.c -lm -o /tmp/t && /tmp/t */
#include <math.h>
#include <stdio.h>
#include <string.h>
#include "ai_pure_r64.h"

static int fails, total;
#define CHECK(cond, name) do { total++; if (!(cond)) { fails++; printf("FAIL %s\n", name); } } while (0)

int main(void) {
    /* T2: aura flames */
    CHECK(ai_flame_count(1e30f, 0.5f) == 1, "T2 flames huge");
    CHECK(ai_flame_count(NAN, 0.5f) == 1, "T2 flames NaN");
    CHECK(ai_flame_count(10.0f, 0.5f) == 21, "T2 flames 10/0.5");
    CHECK(ai_flame_count(100.0f, 0.5f) == 32, "T2 flames capped 32");
    CHECK(ai_flame_count(0.2f, 0.5f) == 1, "T2 flames short");
    /* T3: model entries */
    CHECK(!ai_entry_ok(0x40A00000u, 0x100u, 0xB2800u), "T3 entry past file");
    CHECK(ai_entry_floatlike(0x40A00000u), "T3 float-like");
    CHECK(ai_entry_ok(0x100u, 0x100u, 0x200u), "T3 entry ok");
    CHECK(!ai_entry_ok(0xB3800u, 1u, 0xB3800u), "T3 entry at end");
    /* T4/T5/T14: MAX POWER */
    CHECK(!ai_maxpower_ok(100000, 100000, 300, 60), "T4 no margin");
    CHECK(ai_maxpower_ok(100000, 60000, 300, 60), "T4 margin");
    CHECK(!ai_maxpower_ok(100000, 60000, 0, 150), "T4 no window in 4 s");
    CHECK(ai_maxpower_fire_now(61000, 60000, 300, 0, 20, 45), "T5 fire before it fades");
    CHECK(!ai_maxpower_fire_now(61000, 60000, 300, 1, 20, 80), "T14 not into a guard");
    CHECK(!ai_maxpower_fire_now(61000, 60000, 300, 0, 90, 45), "T14 not out of reach");
    CHECK(!ai_maxpower_fire_now(90000, 60000, 300, 0, 20, 45), "T5 still time");
    CHECK(ai_ult_early_ok(1, 0, 0, 80) && !ai_ult_early_ok(0, 1, 1, 80) && ai_ult_early_ok(0, 1, 1, 30), "ult early");
    /* T9: r26 dodge */
    CHECK(!ai_r26_dodge_allowed(1000, 900, 3), "T9 cooldown");
    CHECK(ai_r26_dodge_allowed(1300, 900, 3), "T9 after 4 s");
    CHECK(!ai_r26_dodge_allowed(99999, 900, 20), "T9 fight cap");
    /* T8/T15: health ceiling */
    CHECK(ai_hp_cap(1150000, 204000, 28000) == 510000, "T15 god vs Pilaf keeps 510000");
    CHECK(ai_hp_cap(1150000, 204000, 500000) <= 800000 && ai_hp_cap(1150000, 204000, 500000) == 510000, "T8 two high");
    CHECK(ai_hp_cap(900000, 600000, 450000) == 720000, "T8 1.6x weakest high");
    CHECK(ai_hp_cap(60000, 204000, 28000) == 60000, "T8 small untouched");
    CHECK(ai_despair_q8(9000) == 256 && ai_despair_q8(9300) == 258 && ai_despair_q8(100000) == 256 + 60 * 256 / 100, "despair");
    /* tech failures */
    CHECK(ai_tech_fail_counts(0, 0, 1) && !ai_tech_fail_counts(1, 0, 1) && !ai_tech_fail_counts(0, 1, 1), "tech fail filter");
    /* T17: action classes */
    CHECK(ai_act_class(0x44, 1, 0, 0, 0, 0, 0) == AC_RUSH, "T17 rush");
    CHECK(ai_act_class(0x04, 0, 0, 0, 0, 0, 0) != AC_RUSH, "T17 0x04 not rush");
    CHECK(ai_act_class(0x134, 0, 0, 0, 0, 0, 0) != AC_RUSH, "T17 0x134 not rush");
    CHECK(ai_act_class(0xD0, 0, 1, 1, 1, 0, 0) == AC_DOWN, "T17 down first");
    /* T16: bigrams */
    {
        static uint8_t tb[16][16];
        int i, conf, best;
        memset(tb, 0, sizeof(tb));
        for (i = 0; i < 260; i++) ai_bigram_record(tb, 2, 5);
        CHECK(tb[2][5] >= 125 && tb[2][5] <= 250, "T16 no u8 overflow");
        best = ai_bigram_predict(tb, 2, &conf);
        CHECK(best == 5 && conf == 100, "T16 predict");
        CHECK(ai_bigram_predict(tb, 3, &conf) == 0 && conf == 0, "T16 empty row");
    }
    /* stance, enders, approach, defence */
    CHECK(ai_stance_mult_q8(ST_PRESS, 10, 0) == 360 && ai_stance_mult_q8(ST_PRESS, 0, 0) == 256, "stance");
    CHECK(ai_pick_ender(3, 0, 0, 1, 4, 10) == 0 && ai_pick_ender(1, 0, 0, 1, 4, 10) == 1 && ai_pick_ender(3, 0, 20, 1, 4, 1) == 3, "enders");
    CHECK(ai_neutral_move(30, 0, 0, 1, 2, 0) == 2 && ai_neutral_move(8, 0, 0, 0, 2, 0) == 4, "neutral");
    CHECK(ai_special_defense(1, 0, 0, 3, 90, 1) == 0 && ai_special_defense(1, 1, 0, 3, 90, 1) == 1 && ai_special_defense(2, 0, 0, 3, 90, 1) == 2 && ai_special_defense(0, 0, 1, 0, 50, 1) == 3, "special defence");
    CHECK(!ai_vanish_chain_ok(20000, 50000, 20) && !ai_vanish_chain_ok(50000, 20000, 3) && ai_vanish_chain_ok(50000, 20000, 10), "vanish chain");
    CHECK(ai_reaction_floor(4) == 6 && ai_reaction_floor(0) == 20, "reaction floor");
    CHECK(!ai_tool_ok(2, TOOL_SAFE_ENDER) && ai_tool_ok(4, TOOL_BIGRAM) && !ai_tool_ok(3, TOOL_BIGRAM), "tool layers");
    /* T12/T18: ln and UCB1 */
    {
        uint32_t n;
        double worst = 0.0;
        for (n = 2; n < 2000000u; n += (n < 5000u ? 1u : 997u)) {
            double e = fabs((double)ai_ln_q8(n) - log((double)n) * 256.0);
            if (e > worst) worst = e;
        }
        printf("ln_q8 worst error %.2f LSB\n", worst);
        CHECK(worst <= 4.0, "T18 ln within 4 LSB");
        CHECK(ai_ucb1_q8(100, 0, 10, 362) == 0x7FFFFFFF, "T10 unexplored first");
        CHECK(ai_ucb1_q8(100, 1, 10, 362) > ai_ucb1_q8(100, 9, 10, 362), "T10 fewer tries explore more");
        CHECK(ai_isqrt(65536u) == 256u && ai_isqrt(0u) == 0u, "isqrt");
    }
    CHECK(ai_weight_update(100, 50, 20, 120) == 120 && ai_weight_update(30, -50, 20, 120) == 20, "weight band");
    CHECK(ai_melee_target(0) == 45 && ai_melee_target(2) == 15, "melee targets");
    /* Round 71: mixed tier-1 stamina hold */
    CHECK(ai_tier1_hold_stamina(43490, 80, 40, 1) == 1, "r71 hold at 43% stamina");
    CHECK(ai_tier1_hold_stamina(15000, 80, 10, 1) == 1, "r71 hold when rival close");
    CHECK(ai_tier1_hold_stamina(15000, 30, 40, 1) == 1, "r71 hold when HP low");
    CHECK(ai_tier1_hold_stamina(15000, 60, 40, 1) == 0, "r71 allow rest when safe");
    CHECK(ai_tier1_hold_stamina(43490, 30, 10, 0) == 0, "r71 allow drop if base >= rival");
    /* Round 72: volley cap, MAX POWER Blast 2 fallback, beam clash reach */
    CHECK(ai_volley_cap_ok(0, 4, 0) && ai_volley_cap_ok(1, 4, 0) && !ai_volley_cap_ok(2, 4, 0), "r72 volley cap hard/vh");
    CHECK(ai_volley_cap_ok(2, 4, 1) && !ai_volley_cap_ok(3, 4, 1), "r72 volley cap zoner");
    CHECK(!ai_maxpower_fallback_b2(60, 30000, 80000) && ai_maxpower_fallback_b2(90, 30000, 80000) && !ai_maxpower_fallback_b2(120, 90000, 80000), "r72 maxpower fallback");
    CHECK(ai_beam_clash_reach(4, 65000) == 150 && ai_beam_clash_reach(2, 90000) == 90 && ai_beam_clash_reach(4, 40000) == 90, "r72 beam clash reach");
    /* Round 73: blocked step-1 mixup and humanized pressure jitter */
    CHECK(ai_blocked_step1_mix(4, 6, 0, 20) == 1 && ai_blocked_step1_mix(4, 6, 0, 60) == 3 && ai_blocked_step1_mix(4, 6, 0, 85) == 2, "r73 guard mix close");
    CHECK(ai_blocked_step1_mix(4, 12, 0, 30) == 2 && ai_blocked_step1_mix(4, 6, 1, 10) == 0 && ai_blocked_step1_mix(1, 6, 0, 10) == 0, "r73 guard mix mid/back/easy");
    CHECK(ai_reaction_pressure_add(25, 1) == 2 && ai_reaction_pressure_add(70, 1) == 1 && ai_reaction_pressure_add(25, 0) == 0, "r73 pressure jitter");
    printf("%s: %d of %d checks passed\n", fails ? "FAILED" : "PASS ai_pure", total - fails, total);
    return fails != 0;
}
