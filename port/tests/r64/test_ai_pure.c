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
    /* Round 78: refined vanish chain check */
    CHECK(!ai_vanish_chain_ok_ex(35000, 70000, 80, 10) && ai_vanish_chain_ok_ex(35000, 70000, 25, 10) && ai_vanish_chain_ok_ex(55000, 80000, 80, 10), "r78 vanish survival/high-ki");
    /* Round 79: spark count NaN/huge/step guard & unsigned emit bounds */
    CHECK(ai_aura_spark_count(1.84467e19f, 0.5f) == 1 && ai_aura_spark_count(500.0f, 1.0f) == 32, "T_SPARK_1 huge/cap");
    CHECK(ai_aura_spark_count(0.0f / 0.0f, 0.5f) == 1 && ai_aura_spark_count(10.0f, 0.0f) == 1 && ai_aura_spark_count(10.0f, 5.0f) == 3, "T_SPARK_2 nan/zero/normal");
    CHECK(!ai_emit_idx_valid(-1, 0, 20, 4) && !ai_emit_idx_valid(9999, -5, 20, 4) && ai_emit_idx_valid(5, 2, 20, 4), "T_EMIT_1 unsigned bounds");
    CHECK(!ai_emit_idx_valid(19, 0, 19, 4) && !ai_emit_idx_valid(191, 0, 19, 4) && ai_emit_idx_valid(18, 3, 19, 4), "T_EMIT_2 EFT_SET_KIND_COUNT edges");
    CHECK(ct_is_guard_act(0x38u) && ct_is_guard_act(0xF0u) && ct_is_guard_act(0xF2u) && ct_is_guard_act(0xF4u) && !ct_is_guard_act(0x44u), "T_R80B_GUARD helper");
    CHECK(ai_act_class(0x38, 0, 0, 0, 0, 0, 0) == AC_GUARD && ai_act_class(0xF4, 0, 0, 0, 0, 0, 0) == AC_GUARD, "T_R80B_GUARD ai_act_class");
    /* Round 80: Q8 step-1 range/closing velocity & 8x8 habit model with unigram fallback */
    CHECK(ai_combo_step1_range_ok(9 * 256, 11 * 256, 11 * 256, 0) == 1, "T_R80_RANGE closing ok");
    CHECK(ai_combo_step1_range_ok(10 * 256, 9 * 256, 11 * 256, 0) == 0, "T_R80_RANGE fleeing blocked");
    CHECK(ai_combo_step1_range_ok(8 * 256, 8 * 256, 11 * 256, 1) == 0, "T_R80_RANGE evading blocked");
    {
        AiHabitQ8 hb = {0};
        uint8_t pm = 7u; int pc = 0;
        CHECK(ai_act16_to_macro8(AC_GUARD) == 1u && ai_act16_to_macro8(AC_RUSH) == 0u && ai_act16_to_macro8(AC_SUPER) == 5u, "T_R80_MAP explicit 16->8");
        ai_habit_record(&hb, AC_GUARD); ai_habit_record(&hb, AC_RUSH);
        ai_habit_record(&hb, AC_GUARD); ai_habit_record(&hb, AC_RUSH);
        ai_habit_record(&hb, AC_GUARD); ai_habit_record(&hb, AC_RUSH);
        CHECK(ai_habit_predict(&hb, AC_GUARD, 102, &pm, &pc) == 1 && pm == 0u && pc >= 40, "T_R80_HABIT bigram >=3");
    }
    {
        AiHabitQ8 hu = {0};
        uint8_t pm = 7u; int pc = 0;
        CHECK(ai_habit_record(&hu, AC_RUSH) == 1 && ai_habit_record(&hu, AC_RUSH) == 0, "T_R80C_TRANS skip repeat");
        ai_habit_record(&hu, AC_GUARD); ai_habit_record(&hu, AC_RUSH);
        ai_habit_record(&hu, AC_KIBLAST); ai_habit_record(&hu, AC_RUSH);
        CHECK(ai_habit_predict(&hu, AC_SUPER, 102, &pm, &pc) == 1 && pm == 0u && pc >= 40, "T_R80_HABIT unigram fallback");
    }
    /* Round 81: conditional trailing B2, archetype Q8 weights/clamps, MAX POWER range gate */
    CHECK(ai_r81_cond_b2_ok(1, 0, 0, 15) && ai_r81_cond_b2_ok(0, 0, 1, 20) && !ai_r81_cond_b2_ok(0, 0, 0, 10) && !ai_r81_cond_b2_ok(1, 0, 0, 45), "T_R81_COND_B2");
    CHECK(ai_r81_arch_route_q8(0, 0) == 320 && ai_r81_arch_route_q8(3, 4) == 340 && ai_r81_clamp_arch_q8(50, 0) == 220 && ai_r81_clamp_arch_q8(500, 2) == 280, "T_R81_ARCH");
    CHECK(ai_r81_mp_entry_ok(35, 0, 0) && ai_r81_mp_entry_ok(70, 1, 0) && !ai_r81_mp_entry_ok(60, 0, 0), "T_R81_MP_GATE");
    /* Round 81b: shot null guard & MAX POWER distance/state window */
    { int dummy = 1; CHECK(!ai_r81b_shot_src_ok(&dummy, 0) && !ai_r81b_shot_src_ok(0, &dummy) && ai_r81b_shot_src_ok(&dummy, &dummy), "T_SHOT_NULL"); }
    CHECK(!ai_r81b_mp_window_ok(25, 0, 0, 0, 0, 100000, 80000, 100), "T_R81B_MP_WIN close free blocked");
    CHECK(ai_r81b_mp_window_ok(25, 1, 0, 0, 0, 90000, 80000, 100), "T_R81B_MP_WIN close stun ok");
    CHECK(ai_r81b_mp_window_ok(55, 0, 0, 1, 0, 95000, 80000, 100), "T_R81B_MP_WIN mid charging ok");
    CHECK(!ai_r81b_mp_window_ok(90, 0, 1, 1, 1, 100000, 80000, 100), "T_R81B_MP_WIN far blocked");
    /* Round 82: tex rebase bounds, neutral B2 barrier, MP push window, beam clash, vanish cap */
    CHECK(!ai_r82_tex_next_ok(0u, 0x40A00000u, 0x10000u) && !ai_r82_tex_next_ok(0x20u, 0u, 0x10000u) && !ai_r82_tex_next_ok(0x20u, 3u, 0x10000u) && ai_r82_tex_next_ok(0x20u, 0x40u, 0x10000u), "T_TEX_REBASE");
    CHECK(!ai_r82_b2_neutral_ok(1, 0, 0, 0, 0, 6) && ai_r82_b2_neutral_ok(1, 0, 0, 0, 0, 20) && !ai_r82_b2_neutral_ok(0, 0, 0, 0, 1, 12), "T_R82_B2");
    CHECK(ai_r82_mp_push_window(85000, 80000, 150) && !ai_r82_mp_push_window(100000, 80000, 150), "T_R82_MP_PUSH");
    CHECK(ai_r82_beam_clash_ok(90000, 100000, 60, 40) && !ai_r82_beam_clash_ok(50000, 100000, 60, 40) && !ai_r82_beam_clash_ok(90000, 100000, 25, 40) && !ai_r82_beam_clash_ok(90000, 100000, 60, 15), "T_R82_CLASH");
    CHECK(ai_r82_vanish_cap(2) == 2 && ai_r82_vanish_cap(3) == 4 && ai_r82_vanish_cap(4) == 6, "T_R82_VCAP");
    /* Round 84: damage source and MAX POWER Blast 2 reach */
    CHECK(ai_r84_dmg_kind(0, 2) == 0 && ai_r84_dmg_kind(2, 0) == 2 && ai_r84_dmg_kind(-1, 1) == 1 && ai_r84_dmg_kind(7, 0) == 0 && ai_r84_dmg_kind(-1, 9) == 1, "T84_DMG_SRC");
    CHECK(ai_r84_b2_reach_ok(30) && ai_r84_b2_reach_ok(45) && !ai_r84_b2_reach_ok(145) && !ai_r84_b2_reach_ok(1310) && !ai_r84_b2_reach_ok(-1), "T84_MP_B2_REACH");
    CHECK(ai_r86_chase_ok(10, 30, 1) && !ai_r86_chase_ok(3, 30, 1) && !ai_r86_chase_ok(50, 30, 1) && !ai_r86_chase_ok(10, 12, 1) && !ai_r86_chase_ok(10, 90, 1) && !ai_r86_chase_ok(10, 30, 0), "T86_CHASE");
    CHECK(ai_r87_fuse_weight(0) == 100 && ai_r87_fuse_weight(3) == 25 && ai_r87_fuse_weight(50) == 10 && ai_r87_fuse_weight(-4) == 100, "T87_FUSE_WEIGHT");
    CHECK(ai_r89_route_bonus(80) && ai_r89_route_bonus(300) && !ai_r89_route_bonus(79) && !ai_r89_route_bonus(5000), "T89_ROUTE_BONUS");
    CHECK(ai_r89_punished(20, 30) && !ai_r89_punished(61, 200) && !ai_r89_punished(20, 29) && !ai_r89_punished(-1, 100), "T89_PUNISHED");
    { int k, n = 0; for (k = 0; k < 5; k++) n = ai_r90_dud_step(n, 0, 1); CHECK(n == 0 && !ai_r90_dud_broken(n), "T90_DUD_INTERRUPTED"); }
    { int n = ai_r90_dud_step(0, 0, 0); n = ai_r90_dud_step(n, 0, 0); CHECK(n == 2 && !ai_r90_dud_broken(n), "T90_DUD_2_NOT_BROKEN");
      n = ai_r90_dud_step(n, 0, 0); CHECK(ai_r90_dud_broken(n), "T90_DUD_3"); CHECK(ai_r90_dud_step(2, 1, 0) == 0, "T90_DUD_RESET_ON_HIT"); }
    CHECK(!ai_r90_mp_ok(100000, 100000, 49997) && ai_r90_mp_ok(100000, 40000, 49997) && ai_r90_mp_ok(100000, 100000, 0), "T90_MP_FIT");
    { AiR93Ts t = ai_r93_ts(0, 0, 0); CHECK(t.dur == 30 && t.blind == 30 && t.cd == 360 && t.selfRatePct == 200, "T93_MANGA_SKIP"); }
    { AiR93Ts t = ai_r93_ts(1, 0, 0), u = ai_r93_ts(1, 0, 1); CHECK(t.dur == 45 && t.blind == 0 && t.rivalRatePct == 50 && u.rivalRatePct == 75 && u.dur == 45, "T93_MANGA_LAG"); }
    { AiR93Ts a = ai_r93_ts(2, 0, 0), b = ai_r93_ts(2, 1, 0), c = ai_r93_ts(2, 2, 0);
      CHECK(a.dur == 30 && a.blind == 18 && a.cd == 300 && b.dur == 45 && b.blind == 24 && b.cd == 270 && c.dur == 75 && c.blind == 36 && c.cd == 270, "T93_ANIME_TIERS"); }
    { AiR93Ts s = ai_r93_ts(2, 2, 1); CHECK(s.dur == 37 && s.blind == 0 && s.cd >= s.dur * 2 + 120, "T93_STRONG_RIVAL_HALF_NO_BLIND"); }
    CHECK(ai_r93_pp_tier(0) == 0 && ai_r93_pp_tier(3) == 1 && ai_r93_pp_tier(6) == 2 && ai_r93_pp_dmg_pct(2) == 30 && ai_r93_pp_dmg_pct(1) == 10, "T93_PURE_PROGRESS");
    CHECK(ai_r94_dy_speed_pct(1) == 140 && ai_r94_dy_speed_pct(2) == 180 && ai_r94_dy_power_pct(2) == 10 && ai_r94_dy_taken_pct(1) == 10 && ai_r94_dy_ki_per_s(2) == 600 && AI_R94_DY_MAX_TICKS == 450 && AI_R94_DY_COOLDOWN == 600, "T94_DYSPO");
    { int16_t a[AI_R97_P] = { 256, 256, 256, 256, 256, 256, 256, 256, 256, 256 }, b[AI_R97_P]; uint32_t rng = 12345u; int k, p, ok = 1, moved = 1;
      for (k = 0; k < 200; k++) { int m = 0; ai_r97_mutate(a, b, 256, &rng);
        for (p = 0; p < AI_R97_P; p++) { if (b[p] < kR97Min[p] || b[p] > kR97Max[p] || b[p] % AI_R97_STEP) ok = 0; if (b[p] != a[p]) m = 1; }
        if (!m) moved = 0; }
      CHECK(ok && moved, "T97_MUTATE_IN_RANGE_AND_MOVES"); }
    CHECK(ai_r97_score(300, 100, 1) == 650 && ai_r97_score(0, 2000, 0) == 0 && ai_r97_score(3000, 0, 1) == 1000, "T97_SCORE");
    CHECK(ai_r97_decide(10, 6000, 3600000, 10, 5000, 2500000, 24, 120) == 0, "T97_DECIDE_WAITS");
    { /* clearly better: 40 fights at 600 +-100 vs 40 at 500 +-100 */
      int64_t cs = 0, cq = 0, bs = 0, bq = 0; int k;
      for (k = 0; k < 40; k++) { int c = 600 + (k % 2 ? 100 : -100), b = 500 + (k % 2 ? 100 : -100); cs += c; cq += (int64_t)c * c; bs += b; bq += (int64_t)b * b; }
      CHECK(ai_r97_decide(40, cs, cq, 40, bs, bq, 24, 120) == 1 && ai_r97_decide(40, bs, bq, 40, cs, cq, 24, 120) == -1, "T97_DECIDE_CLEAR");
      CHECK(ai_r97_decide(120, cs * 3, cq * 3, 120, cs * 3, cq * 3, 24, 120) == -1 && ai_r97_decide(60, cs * 3 / 2, cq * 3 / 2, 60, cs * 3 / 2, cq * 3 / 2, 24, 120) == 0, "T97_DECIDE_TIE"); }
    CHECK(ai_r97_sigma(256, 5, 2) > 256 && ai_r97_sigma(512, 5, 0) < 512 && ai_r97_sigma(1024, 5, 5) == 1024 && ai_r97_sigma(256, 5, 0) == 256, "T97_SIGMA");
    { /* the whole loop on a noisy toy: the best is p0 = 384; it climbs there */
      int16_t champ[AI_R97_P] = { 256, 256, 256, 256, 256, 256, 256, 256, 256, 256 }, cand[AI_R97_P]; uint32_t rng = 777u, nz = 99u; int32_t sigma = 256, tr = 0, ac = 0; int gen, k;
      for (gen = 0; gen < 60; gen++) { int64_t cs = 0, cq = 0, bs = 0, bq = 0; int cn = 0, bn = 0, v = 0;
        ai_r97_mutate(champ, cand, sigma, &rng);
        while (!v) { int s1, s2; uint32_t r1 = ai_r97_rng(&nz) % 301u, r2 = ai_r97_rng(&nz) % 301u;
          s1 = 300 + cand[0] / 2 - (cand[0] > 384 ? (cand[0] - 384) : 0) + (int)r1 - 150; s2 = 300 + champ[0] / 2 - (champ[0] > 384 ? (champ[0] - 384) : 0) + (int)r2 - 150;
          cn++; cs += s1; cq += (int64_t)s1 * s1; bn++; bs += s2; bq += (int64_t)s2 * s2; v = ai_r97_decide(cn, cs, cq, bn, bs, bq, 24, 120); }
        tr++; if (v > 0) { ac++; for (k = 0; k < AI_R97_P; k++) champ[k] = cand[k]; }
        if (tr >= 5) { sigma = ai_r97_sigma(sigma, tr, ac); tr = ac = 0; } }
      CHECK(champ[0] >= 336, "T97_ES_CLIMBS_UNDER_NOISE"); }
    { uint16_t pb[AI_R98_PB] = { 0 }, u = 0, o = 0; int k;
      CHECK(ai_r98_share_q8(pb, AI_R98_PB, 0) == -1, "T98_SHARE_NEEDS_DATA");
      for (k = 0; k < 10; k++) ai_r98_bump(pb, AI_R98_PB, 0);
      for (k = 0; k < 3; k++) ai_r98_bump(pb, AI_R98_PB, 2);
      CHECK(ai_r98_share_q8(pb, AI_R98_PB, 0) > 128 && ai_r98_share_q8(pb, AI_R98_PB, 2) < 128, "T98_SHARE");
      for (k = 0; k < 40; k++) ai_r98_bump(pb, AI_R98_PB, 3);
      CHECK(ai_r98_share_q8(pb, AI_R98_PB, 3) > 200, "T98_FORGETS_OLD_HABIT");
      CHECK(ai_r98_ratio_q8(0, 0, 64, 1024) == 64, "T98_PRIOR_ONLY");
      for (k = 0; k < 30; k++) ai_r98_ratio(&u, &o, k % 4 != 0);
      CHECK(ai_r98_ratio_q8(u, o, 64, 1024) >= 141, "T98_VANISHER"); }
    CHECK(ai_r100_power_adj(2000, 1000) >= 145 && ai_r100_power_adj(2000, 1000) <= 150 && ai_r100_power_adj(1000, 1000) == 0
          && ai_r100_power_adj(1, 1000000) == -300 && ai_r100_power_adj(0, 5) == 0, "T100_POWER_ADJ");
    { AiR101PunishIn p; memset(&p, 0, sizeof(p)); p.p_dash_max_dist_q8 = 9216; p.p_win_margin_q8 = 256; p.p_commit_prob_q8 = 218;
      p.diff = 4; p.kind = AI_R101_PUNISH_WHIFF_B2; p.ticks_in_recov = 6; p.est_recov_total = 60; p.dist_q8 = 2000; p.rng = 0;
      CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_NONE, "T101_A1_REACTION_DELAY");
      p.kind = AI_R101_PUNISH_WHIFF_GRAB; p.ticks_in_recov = 12; p.est_recov_total = 40;
      CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_SHORT_RUSH, "T101_A2_SHORT_RUSH");
      p.kind = AI_R101_PUNISH_WHIFF_B2; p.est_recov_total = 60; p.dist_q8 = 7680; p.my_ki = 30000;
      CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_DASH_RUSH, "T101_A3_DASH_RUSH");
      p.ticks_in_recov = 42; p.est_recov_total = 50;
      CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_NONE, "T101_A4_TOO_LATE");
      p.ticks_in_recov = 12; p.est_recov_total = 52; p.dist_q8 = 12000; p.b2_cost = 20000;
      CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_FAST_B2, "T101_A5_B2_FROM_RANGE");
      p.opp_guard = 1; CHECK(ai_r101_punish_decide(&p) == AI_R101_PACT_NONE, "T101_A6_NOT_INTO_GUARD"); }
    { AiR101RushIn r; memset(&r, 0, sizeof(r)); r.p_band_tol_q8 = 2560; r.p_anticip_prob_q8 = 154; r.p_vanish_ki_q8 = 90;
      r.opp_has_rush_b2 = 1; r.opp_facing_me = 1; r.opp_ki = 50000; r.opp_rush_b2_cost = 30000; r.dist_q8 = 5632; r.ticks_in_band = 16; r.diff = 1;
      CHECK(ai_r101_rush_b2_read(&r) == AI_R101_RUSH_NONE, "T101_B1_EASY_OFF");
      r.diff = 4; r.prof_b2_dist_q8 = 7680; r.dist_q8 = 7936; r.rng = 0;
      { int v = ai_r101_rush_b2_read(&r); CHECK(v == AI_R101_RUSH_SIDESTEP || v == AI_R101_RUSH_JUMP, "T101_B2_NEVER_VANISH_EARLY"); }
      r.opp_rush_started = 1; r.my_ki = 50000; r.dist_q8 = 7680;
      CHECK(ai_r101_rush_b2_read(&r) == AI_R101_RUSH_VANISH, "T101_B3_VANISH_ONCE_STARTED");
      r.opp_rush_started = 0; r.prof_b2_freq_q8 = 256; r.rng = 210;
      CHECK(ai_r101_rush_b2_read(&r) == AI_R101_RUSH_NONE, "T101_B4_CAPPED_80");
      r.rng = 0; r.ticks_in_band = 5; CHECK(ai_r101_rush_b2_read(&r) == AI_R101_RUSH_NONE, "T101_B5_DWELL"); }
    { AiR101StageIn m; memset(&m, 0, sizeof(m)); m.p_min_ki_homing_q8 = 77; m.p_chase_max_ticks_q8 = 13312; m.p_b2_finish_bias_q8 = 128;
      m.opp_in_knockback = 1; m.ticks_since_knockback = 12; m.dist_q8 = 6400; m.my_ki = 40000; m.b2_is_fast = 1; m.b2_cost = 30000; m.opp_hp_pct = 20; m.diff = 4;
      CHECK(ai_r101_multistage_decide(&m) == AI_R101_STAGE2_FINISH_B2, "T101_C1_FINISH");
      m.b2_is_fast = 0; m.opp_hp_pct = 60;
      CHECK(ai_r101_multistage_decide(&m) == AI_R101_STAGE2_HOMING, "T101_C2_HOMING");
      m.stage_count = 2; CHECK(ai_r101_multistage_decide(&m) == AI_R101_STAGE2_NONE, "T101_C3_CAP");
      m.stage_count = 0; m.ticks_since_knockback = 5; CHECK(ai_r101_multistage_decide(&m) == AI_R101_STAGE2_NONE, "T101_C3_EARLY");
      m.ticks_since_knockback = 12; m.opp_recovered = 1; CHECK(ai_r101_multistage_decide(&m) == AI_R101_STAGE2_NONE, "T101_C4_RECOVERED"); }
    CHECK(ai_r101_try_hit(1, 0, 0) == 1 && ai_r101_try_hit(1, 0, 15) == 0 && ai_r101_try_hit(0, 30, 10) == 1 && ai_r101_try_hit(2, 15, 0) == 0, "T101_TRY_HIT");
    CHECK(ai_r102_rush_connects(25 * 256, 2 * 256, 12, 18 * 256, 0, 0) == 1 && ai_r102_rush_connects(16 * 256, -1 * 256, 12, 18 * 256, 0, 0) == 0
          && ai_r102_rush_connects(16 * 256, -1 * 256, 12, 18 * 256, 0, 1) == 1 && ai_r102_rush_connects(10 * 256, 0, 12, 18 * 256, 1, 0) == 0
          && ai_r102_rush_connects(40 * 256, 5 * 256, 12, 18 * 256, 0, 0) == 0, "T102_RUSH_AIM");
    CHECK(ai_r102_guard_wait(4) == 18 && ai_r102_back_pct(1) == 0 && ai_r102_back_pct(9) == 50, "T102_BACK_TABLES");
    CHECK(ai_r102_char_off(20, 2, 50, 150) == 1 && ai_r102_char_off(19, 0, 0, 500) == 0 && ai_r102_char_off(30, 5, 50, 150) == 0
          && ai_r102_char_off(30, 2, 100, 150) == 0, "T102_CHAR_OFF");
    { int64_t s = 0, q = 0; int k; for (k = 0; k < 40; k++) { int d = 30 + (k % 2 ? 60 : -60); s += d; q += (int64_t)d * d; }
      CHECK(ai_r103_paired(40, s, q, 30) == 1 && ai_r103_paired(40, -s, q, 30) == -1 && ai_r103_paired(20, s, q, 30) == 0, "T103_PAIRED");
      s = 0; q = 0; for (k = 0; k < 40; k++) { int d = 5 + (k % 2 ? 200 : -200); s += d; q += (int64_t)d * d; }
      CHECK(ai_r103_paired(40, s, q, 30) == 0, "T103_PAIRED_NOISE"); }
    CHECK(kR97Min[9] == 64 && kR97Max[6] == 304 && ai_r97_clamp(7, 1000) == 352, "T103_PARAMS");
    { /* Round 106: a learning file as the game writes it, read back past its comment line */
      FILE *f = tmpfile(); int ver = 0, a = -1, g = -1; char tag[16] = { 0 };
      if (f) { fputs("BT3_TUNE v2\n# Round 97/103: per archetype ...\n\n# another\narch 2 gen 5\n", f); rewind(f);
        if (fscanf(f, " BT3_TUNE v%d", &ver) == 1) { ai_skip_hash_lines(f); if (fscanf(f, " %15s %d gen %d", tag, &a, &g) != 3) a = -1; }
        fclose(f); }
      CHECK(ver == 2 && !strcmp(tag, "arch") && a == 2 && g == 5, "T106_COMMENT_LINES_SKIPPED"); }
    CHECK(ai_r92_ilog2_q8(1) == 0 && ai_r92_ilog2_q8(0) == 0 && ai_r92_ilog2_q8(2) == 256 && ai_r92_ilog2_q8(1024) == 2560 && ai_r92_ilog2_q8(3) == 384, "T92_ILOG2");
    CHECK(ai_r92_clash_factor_q8(1000, 1000, 64) == 256 && ai_r92_clash_factor_q8(2000, 1000, 64) == 320 && ai_r92_clash_factor_q8(1000, 2000, 64) == 192, "T92_FACTOR_DOUBLING");
    CHECK(ai_r92_clash_factor_q8(1LL << 40, 1, 64) == 448 && ai_r92_clash_factor_q8(1, 1LL << 40, 64) == 128 && ai_r92_clash_factor_q8(0, 0, 64) == 256 && ai_r92_clash_factor_q8(5, 1, 0) == 256, "T92_FACTOR_CLAMP");
    CHECK(ai_r91_chase_ok(10, 70, 30, 1) && !ai_r91_chase_ok(2, 70, 30, 1) && !ai_r91_chase_ok(61, 90, 30, 1) && !ai_r91_chase_ok(10, 181, 30, 1) && !ai_r91_chase_ok(10, 70, 11, 1) && !ai_r91_chase_ok(10, 70, 30, 0), "T91_CHASE_FROM_RECOVERY");
    CHECK(ai_r91_reclose_ok(20, 0, 2) && !ai_r91_reclose_ok(20, 1, 2) && !ai_r91_reclose_ok(8, 0, 3) && !ai_r91_reclose_ok(20, 0, 1), "T91_RECLOSE");
    CHECK(ai_r90_broly_floor(10000, 2) == 3000 && ai_r90_broly_floor(10000, 1) == 4000 && ai_r90_broly_floor(0, 2) == 0, "T90_BROLY_FLOOR");
    printf("%s: %d of %d checks passed\n", fails ? "FAILED" : "PASS ai_pure", total - fails, total);
    return fails != 0;
}
