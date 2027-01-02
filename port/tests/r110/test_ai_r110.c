/* Round 110: the difficulty ladder (ai_r110.h). Neon's tests plus the integration helpers. */
#include <stdio.h>
#include "ai_r110.h"

static int sPass, sFail;
#define CHECK(c, name) do { if (c) sPass++; else { sFail++; printf("FAIL %s (line %d)\n", name, __LINE__); } } while (0)

int main(void) {
    AiR110Lv lv1 = ai_r110_level(1), lv2 = ai_r110_level(2), lv3 = ai_r110_level(3), lv4 = ai_r110_level(4), lv5 = ai_r110_level(5);
    AiR110LearnState st;
    AiR110ChargePlan cp1, cp2, cp2s, cp4, cp5;
    AiR110LadderState ls, ls2;
    AiR110PlanState ps;
    char txt[192];
    int i, t, before, acc = 0, presses = 0, ok;

    CHECK(lv1.is_neutral == 1 && lv1.def_prob_mul_q8 == 256 && lv1.guard_learn_cap_q8 == 256, "T110_LV1_NEUTRAL");
    CHECK(lv2.ai_level == 8 && lv2.def_prob_mul_q8 == 291 && lv2.guard_learn_cap_q8 == 512, "T110_LV2");
    CHECK(lv3.ai_level == 11 && lv3.def_prob_mul_q8 == 337 && lv3.guard_learn_cap_q8 == 640, "T110_LV3");
    CHECK(lv4.ai_level == 16 && lv4.def_prob_mul_q8 == 512 && lv4.guard_learn_cap_q8 == 768, "T110_LV4");
    CHECK(lv5.ai_level == 20 && lv5.def_prob_mul_q8 == 512 && lv5.guard_learn_cap_q8 == 1024, "T110_LV5");
    CHECK(ai_r110_level(-3).ladder == 1 && ai_r110_level(99).ladder == 5, "T110_LV_CLAMP");

    CHECK(ai_r110_resolve_delay(12, &lv1, AI_R110_REACT_MELEE_GUARD) == 12, "T110_DELAY_NEUTRAL");
    CHECK(lv2.react_ticks[AI_R110_REACT_MELEE_GUARD] == 5 && lv2.react_ticks[AI_R110_REACT_Z_COUNTER] == 11, "T110_DELAY_LV2");
    CHECK(lv3.react_ticks[AI_R110_REACT_KI_GUARD] == 2 && lv3.react_ticks[AI_R110_REACT_THROW_ESC] == 6, "T110_DELAY_LV3");
    CHECK(lv4.react_ticks[AI_R110_REACT_FAST_AVOID] == 0 && lv5.react_ticks[AI_R110_REACT_RUSH_HSM] == 0, "T110_DELAY_LV45");
    CHECK(ai_r110_apply_defense_prob(60, &lv5, 512, 95) == 95 && ai_r110_apply_defense_prob(60, &lv1, 512, 95) == 60, "T110_DEF_CAP");

    ai_r110_learn_reset(&st, 0);
    CHECK(ai_r110_guard_mul(&st, 3, &lv5) == 256, "T110_GUARD_FRESH");
    for (i = 0; i < 8; i++) ai_r110_on_rival_attack(&st, 3);
    CHECK(ai_r110_guard_mul(&st, 3, &lv2) == 512, "T110_GUARD_8");
    for (i = 0; i < 12; i++) ai_r110_on_rival_attack(&st, 3);
    CHECK(ai_r110_guard_mul(&st, 3, &lv1) == 256 && ai_r110_guard_mul(&st, 3, &lv2) == 512 && ai_r110_guard_mul(&st, 3, &lv3) == 640
          && ai_r110_guard_mul(&st, 3, &lv4) == 768 && ai_r110_guard_mul(&st, 3, &lv5) == 1024, "T110_GUARD_CAPS");
    before = ai_r110_guard_mul(&st, 3, &lv5);
    for (t = 0; t < 400; t++) ai_r110_tick(&st);
    CHECK(ai_r110_guard_mul(&st, 3, &lv5) < before, "T110_DECAY");
    for (t = 0; t < 1500; t++) ai_r110_tick(&st);
    CHECK(ai_r110_guard_mul(&st, 3, &lv5) == 256, "T110_DECAY_FULL");
    ai_r110_learn_reset(&st, 1);
    for (i = 0; i < 20; i++) ai_r110_on_rival_attack(&st, 1);
    CHECK(ai_r110_guard_mul(&st, 1, &lv2) == 768 && ai_r110_guard_mul(&st, 1, &lv3) == 896 && ai_r110_guard_mul(&st, 1, &lv4) == 1024
          && ai_r110_guard_mul(&st, 1, &lv5) == 1280, "T110_GUARD_DEFENSIVE");

    ai_r110_learn_reset(&st, 0);
    ai_r110_on_own_result(&st, 4, 0); ai_r110_on_own_result(&st, 4, 0);
    ok = ai_r110_action_mul(&st, 4, &lv4) == 256;
    ai_r110_on_own_result(&st, 4, 0); ok &= ai_r110_action_mul(&st, 4, &lv4) == 236;
    ai_r110_on_own_result(&st, 4, 0); ok &= ai_r110_action_mul(&st, 4, &lv4) == 195;
    ai_r110_on_own_result(&st, 4, 0); ok &= ai_r110_action_mul(&st, 4, &lv4) == 128;
    ai_r110_on_own_result(&st, 4, 1); ok &= ai_r110_action_mul(&st, 4, &lv4) == 236;
    ai_r110_on_own_result(&st, 4, 1); ok &= ai_r110_action_mul(&st, 4, &lv4) == 256;
    CHECK(ok, "T110_OWN_FAIL");
    ai_r110_on_obstruct_result(&st, 0); ok = ai_r110_obstruct_mul(&st, &lv4) == 256;
    ai_r110_on_obstruct_result(&st, 0); ok &= ai_r110_obstruct_mul(&st, &lv4) == 261;
    ai_r110_on_obstruct_result(&st, 0); ok &= ai_r110_obstruct_mul(&st, &lv4) == 279;
    ai_r110_on_obstruct_result(&st, 0); ok &= ai_r110_obstruct_mul(&st, &lv4) == 320;
    ai_r110_on_obstruct_result(&st, 0); ok &= ai_r110_obstruct_mul(&st, &lv4) == 384;
    ai_r110_on_obstruct_result(&st, 1); ok &= ai_r110_obstruct_mul(&st, &lv4) == 256;
    CHECK(ok, "T110_OBSTRUCT");

    cp1 = ai_r110_charge_punish(AI_R110_RANGE_MEDIUM, &lv1, 0);
    cp2 = ai_r110_charge_punish(AI_R110_RANGE_MEDIUM, &lv2, 10);
    cp2s = ai_r110_charge_punish(AI_R110_RANGE_SHORT, &lv2, 0);
    cp4 = ai_r110_charge_punish(AI_R110_RANGE_MEDIUM, &lv4, 50);
    cp5 = ai_r110_charge_punish(AI_R110_RANGE_MEDIUM, &lv5, 50);
    CHECK(cp1.react_prob_pct == 0 && cp1.use_dragon_dash == 0, "T110_CHARGE_NEUTRAL");
    CHECK(cp2.react_prob_pct == 18 && cp2.zbd_prob_pct == 22 && cp2.use_dragon_dash == 1 && cp2.cancel_prob_pct == 50 && cp2s.use_dragon_dash == 0, "T110_CHARGE_LV2");
    CHECK(cp4.react_prob_pct == 74 && cp4.cancel_prob_pct == 0 && cp4.use_dragon_dash == 1 && cp5.react_prob_pct == 90 && cp5.cancel_prob_pct == 0, "T110_CHARGE_HIGH");

    CHECK(ai_r110_clash_power_x1000(&lv2, 0) == 450 && ai_r110_clash_power_x1000(&lv2, 255) == 640
          && ai_r110_clash_power_x1000(&lv5, 0) == 950 && ai_r110_clash_power_x1000(&lv5, 255) == 975, "T110_POWER_IMPACT");
    CHECK(ai_r110_clash_blast_x1000(&lv2, 0) == 370 && ai_r110_clash_blast_x1000(&lv2, 255) == 690 && ai_r110_clash_blast_x1000(&lv4, 0) == 750
          && ai_r110_clash_blast_x1000(&lv4, 255) == 900 && ai_r110_clash_blast_x1000(&lv5, 0) == 800, "T110_BLAST_IMPACT");
    for (t = 0; t < 30; t++) presses += ai_r110_clash_speed_tick(&acc, &lv5);
    CHECK(ai_r110_clash_speed_pps_x10(&lv5) == 120 && presses == 12, "T110_SPEED_IMPACT");

    ai_r110_ladder_init(&ls, 1, 0);
    ok = ai_r110_ladder_after_fight(&ls, 0) == 1;
    ok &= ai_r110_ladder_after_fight(&ls, 0) == 2;
    ok &= ai_r110_ladder_after_fight(&ls, 1) == 2;
    ok &= ai_r110_ladder_after_fight(&ls, 1) == 1;
    ok &= ai_r110_ladder_after_fight(&ls, 1) == 1;
    ok &= ai_r110_ladder_after_fight(&ls, 1) == 1;
    CHECK(ok, "T110_LADDER_STEPS");
    ls.current_level = 4; ls.player_win_streak = 1; ls.total_fights = 17;
    ok = ai_r110_ladder_format(&ls, txt, sizeof(txt)) == 1 && ai_r110_ladder_parse(&ls2, txt) == 1;
    CHECK(ok && ls2.current_level == 4 && ls2.fixed_level == 0 && ls2.player_win_streak == 1 && ls2.total_fights == 17, "T110_LADDER_ROUNDTRIP");
    CHECK(ai_r110_ladder_parse(&ls2, "# comentario roto\nbasura xyz\n") == 0 && ls2.current_level == 1, "T110_LADDER_BROKEN_FILE");
    ai_r110_ladder_init(&ls, 1, 4);
    CHECK(ai_r110_ladder_after_fight(&ls, 0) == 4 && ai_r110_ladder_after_fight(&ls, 0) == 4, "T110_LADDER_FIXED");

    CHECK(ai_r110_blast_tag_mul_q8(AI_R110_BLAST_BREAK_GUARD, 1, 0, 0, 0) > 256 && ai_r110_blast_tag_mul_q8(0u, 0, 0, 1, 0) < 256, "T110_BLAST_TAGS");
    ai_r110_plan_reset(&ps);
    for (t = 0; t < 299; t++) ai_r110_plan_tick(&ps, 0, t < 4, 0);
    ok = ai_r110_plan_tick(&ps, 0, 0, 0) == AI_R110_PLAN_DEFEND;
    for (t = 0; t < 299; t++) ai_r110_plan_tick(&ps, t < 3, 0, 0);
    ok &= ai_r110_plan_tick(&ps, 0, 0, 0) == AI_R110_PLAN_ATTACK;
    for (t = 0; t < 299; t++) ai_r110_plan_tick(&ps, 0, 0, 0);
    ok &= ai_r110_plan_tick(&ps, 0, 0, 0) == AI_R110_PLAN_WATCH;
    CHECK(ok, "T110_PLAN_10S");

    CHECK(ai_r110_def_cap(1) == 100 && ai_r110_def_cap(4) == 85 && ai_r110_def_cap(5) == 95 && ai_r110_def_cap(9) == 95, "T110_DEF_CAP_STEPS");
    CHECK(ai_r110_clash_pct(500) == 100 && ai_r110_clash_pct(975) == 147 && ai_r110_clash_pct(370) == 87 && ai_r110_clash_pct(0) == 75 && ai_r110_clash_pct(2000) == 150, "T110_CLASH_PCT");

    printf("ai_r110: %d/%d passed\n", sPass, sPass + sFail);
    return sFail ? 1 : 0;
}
