/* Round 124: the adaptation wheel (port/include/mech_r124_wheel.h). First version of the checks by Neon. */
#include <stdio.h>
#include "mech_r124_wheel.h"

static int g_pass = 0;
static int g_fail = 0;

#define CHECK(cond, name) do { \
    if (cond) { g_pass++; } \
    else { g_fail++; printf("FAIL %s (line %d)\n", (name), __LINE__); } \
} while (0)

static void run_determinism_sim(MechR124Wheel *out_w, int *out_hp, int *out_o6, int *out_o7) {
    MechR124Wheel w;
    int hp;
    int i;
    mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
    hp = 60000;
    for (i = 0; i < 1200; i++) {
        if ((i % 7) == 0) mech_r124_wheel_feed(&w, 1, 135, MECH_R124_KIND_SAITAMA, hp > 0);
        mech_r124_wheel_tick(&w, 1, hp > 0);
        hp = mech_r124_wheel_apply_heal(&w, hp, 100000);
        if ((i % 25) == 0 && hp > 5000) hp -= 2500;
    }
    *out_w = w;
    *out_hp = hp;
    *out_o6 = mech_r124_pack_o6(&w);
    *out_o7 = mech_r124_pack_o7(&w);
}

int main(void) {
    int i;

    CHECK(mech_r124_wheel_heal_pm(0) == 0, "T01_HEAL_TURN0");
    CHECK(mech_r124_wheel_heal_pm(1) == 100, "T02_HEAL_TURN1_10PCT");
    CHECK(mech_r124_wheel_heal_pm(2) == 80, "T03_HEAL_TURN2_8PCT");
    CHECK(mech_r124_wheel_heal_pm(3) == 60, "T04_HEAL_TURN3_6PCT");
    CHECK(mech_r124_wheel_heal_pm(4) == 50, "T05_HEAL_TURN4_5PCT");
    CHECK(mech_r124_wheel_heal_pm(5) == 0 && mech_r124_wheel_heal_pm(99) == 0, "T06_HEAL_TURN5_PLUS_ZERO");

    {
        MechR124Wheel w;
        int r1, r2;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        r1 = mech_r124_wheel_feed(&w, 1, 600, MECH_R124_KIND_SAITAMA, 1);
        CHECK(r1 == 0 && w.fill_pm == 600 && w.turns == 0 && w.event_seq == 0u, "T07_FEED_PARTIAL");
        r2 = mech_r124_wheel_feed(&w, 1, 400, MECH_R124_KIND_SAITAMA, 1);
        CHECK(r2 == 1 && w.fill_pm == 0 && w.turns == 1 && w.event_seq == 1u &&
              w.event_type == MECH_R124_EVT_TURN && w.pending_heal_pm == 100 && w.last_heal_pm == 100,
              "T08_TURN_AT_1000_AND_RESET");
        CHECK(mech_r124_wheel_pop_snd(&w) == MECH_R124_SND_TURN && mech_r124_wheel_pop_fx(&w) == MECH_R124_FX_TURN,
              "T09_TURN_SND_FX_POP");
    }

    {
        MechR124Wheel w;
        int turned_early, turned_during, turned_on_ready;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_SAITAMA, 1);
        turned_early = mech_r124_wheel_feed(&w, 1, 1200, MECH_R124_KIND_SAITAMA, 1);
        CHECK(turned_early == 0 && w.turns == 1 && w.fill_pm == 1000, "T10_COOLDOWN_HOLDS_AT_1000");
        turned_during = 0;
        for (i = 0; i < MECH_R124_TURN_CD_TICKS - 1; i++) turned_during += mech_r124_wheel_tick(&w, 1, 1);
        CHECK(turned_during == 0 && w.turns == 1, "T11_COOLDOWN_BLOCKS_EARLY_TICK");
        turned_on_ready = mech_r124_wheel_tick(&w, 1, 1);
        CHECK(turned_on_ready == 1 && w.turns == 2 && w.fill_pm == 0 && w.event_seq == 2u && w.last_heal_pm == 80,
              "T12_QUEUED_TURN_FIRES_ON_CD_END");
    }

    {
        MechR124Wheel w;
        int hp;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_GOMAH);
        mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_GOMAH, 1);
        hp = mech_r124_wheel_apply_heal(&w, 50000, 100000);
        CHECK(hp == 60000 && w.pending_heal_pm == 0, "T13_HEAL_APPLY_EXACT");
        w.pending_heal_pm = 100;
        hp = mech_r124_wheel_apply_heal(&w, 96000, 100000);
        CHECK(hp == 100000 && w.pending_heal_pm == 0, "T14_HEAL_NEVER_EXCEEDS_MAX");
        w.pending_heal_pm = 100;
        hp = mech_r124_wheel_apply_heal(&w, 0, 100000);
        CHECK(hp == 0 && w.pending_heal_pm == 0, "T15_NO_HEAL_AT_ZERO_HP");
        CHECK(mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_GOMAH, 0) == 0 && w.turns == 1, "T16_NO_TURN_WHEN_DEAD");
    }
    {
        MechR124Wheel w;
        int total_heal_pm;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        total_heal_pm = 0;
        for (i = 0; i < 6; i++) {
            w.turn_cd_ticks = 0;
            w.snd_cd_ticks = 0;
            mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_SAITAMA, 1);
            total_heal_pm += w.pending_heal_pm;
            w.pending_heal_pm = 0;
            if (i == 4) {
                CHECK(w.turns == 5 && w.event_type == MECH_R124_EVT_AWAKEN && w.last_heal_pm == 0 &&
                      mech_r124_wheel_pop_snd(&w) == MECH_R124_SND_AWAKEN, "T17_TURN5_AWAKEN_ZERO_HEAL");
            }
        }
        CHECK(w.turns == 6 && w.event_seq == 6u && total_heal_pm == 290, "T18_TOTAL_HEAL_CAP_29PCT");
    }

    {
        MechR124Wheel w;
        int s1, s2, s3;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_HILDEGARN);
        mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_HILDEGARN, 1);
        s1 = mech_r124_wheel_pop_snd(&w);
        for (i = 0; i < 10; i++) mech_r124_wheel_tick(&w, 1, 1);
        mech_r124_wheel_break(&w, 1);
        s2 = mech_r124_wheel_pop_snd(&w);
        for (i = 0; i < 20; i++) mech_r124_wheel_tick(&w, 1, 1);
        mech_r124_wheel_break(&w, 1);
        s3 = mech_r124_wheel_pop_snd(&w);
        CHECK(s1 == MECH_R124_SND_TURN && s2 == MECH_R124_SND_NONE && s3 == MECH_R124_SND_BREAK, "T19_SOUND_THROTTLE_HALF_SEC");
    }

    {
        MechR124Wheel w;
        int res = 0;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_HILDEGARN);
        for (i = 0; i < 4; i++) res = mech_r124_hildegarn_on_hit(&w, 1, 5000, 100000, 0, 1);
        CHECK(res == 0 && w.fill_pm == 800 && mech_r124_hildegarn_resist_pct(&w) == 36, "T20_HILD_SMALL_HITS_BUILD");
        mech_r124_hildegarn_on_hit(&w, 1, 5000, 100000, 1, 1);
        CHECK(w.fill_pm == 800, "T21_HILD_NO_ADAPT_WHILE_ATTACKING");
        res = mech_r124_hildegarn_on_hit(&w, 1, 5000, 100000, 0, 1);
        CHECK(res == 1 && w.turns == 1 && w.fill_pm == 0 && mech_r124_hildegarn_residue_pct(&w) == 6 &&
              mech_r124_hildegarn_resist_pct(&w) == 6, "T22_HILD_TURN1_RESIDUE_6PCT");
        mech_r124_hildegarn_on_hit(&w, 1, 5000, 100000, 0, 1);
        mech_r124_hildegarn_on_hit(&w, 1, 5000, 100000, 0, 1);
        CHECK(w.fill_pm == 400 && mech_r124_hildegarn_resist_pct(&w) == 24, "T23_HILD_RESIDUE_PLUS_ACTIVE");
        res = mech_r124_hildegarn_on_hit(&w, 1, 20000, 100000, 0, 1);
        CHECK(res == -1 && w.broken == 1 && w.fill_pm == 0 && w.turns == 1 && w.event_type == MECH_R124_EVT_BREAK &&
              w.event_seq == 2u && mech_r124_hildegarn_resist_pct(&w) == 6, "T24_HILD_BREAK_KEEPS_TURNS");
        mech_r124_hildegarn_on_hit(&w, 1, 4000, 100000, 0, 1);
        CHECK(w.broken == 0 && w.fill_pm == 200, "T25_HILD_REFILL_CLEARS_BREAK");
        w.turns = 6;
        w.fill_pm = 1000;
        CHECK(mech_r124_hildegarn_residue_pct(&w) == 24 && mech_r124_hildegarn_resist_pct(&w) == 55, "T26_HILD_CAPS_24_AND_55");
    }

    {
        MechR124Wheel w;
        int r_n0, r_n0_full, r_n1_zero, r_n5_full, r_s2_zero, r_s5_full;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        r_n0 = mech_r124_saitama_ratio_pct(&w, 0);
        w.fill_pm = 1000;
        r_n0_full = mech_r124_saitama_ratio_pct(&w, 0);
        w.turns = 1;
        w.fill_pm = 0;
        r_n1_zero = mech_r124_saitama_ratio_pct(&w, 0);
        CHECK(r_n0 == 70 && r_n0_full == 90 && r_n1_zero == 90, "T27_SAITAMA_MONOTONIC_NO_DIP");
        w.turns = 2;
        w.fill_pm = 0;
        r_s2_zero = mech_r124_saitama_ratio_pct(&w, 1);
        CHECK(r_s2_zero == 135 && r_s2_zero > mech_r124_saitama_ratio_pct(&w, 0), "T28_SAITAMA_SERIOUS_KEEPS_TURNS");
        w.turns = 9;
        w.fill_pm = 1000;
        r_n5_full = mech_r124_saitama_ratio_pct(&w, 0);
        r_s5_full = mech_r124_saitama_ratio_pct(&w, 1);
        CHECK(r_n5_full == 150 && r_s5_full == 190, "T29_SAITAMA_TURN5_CAPS");
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        mech_r124_saitama_on_rival_scale(&w, 1, 1000000LL, 1190000LL, 1);
        CHECK(w.fill_pm == 0, "T30_SAITAMA_ESC_BELOW_20PCT_IGNORED");
        mech_r124_saitama_on_rival_scale(&w, 1, 1000000LL, 1200000LL, 1);
        CHECK(w.fill_pm == 150, "T31_SAITAMA_ESC_20PCT_FEEDS_150");
        w.turns = 5;
        w.fill_pm = 1000;
        CHECK(mech_r124_saitama_power_ll(&w, 1000000000000000LL, 1) == 1900000000000000LL, "T32_SAITAMA_POWER_1E15_EXACT");
        CHECK(mech_r124_saitama_power_ll(&w, MECH_R124_POW_MAX, 1) == MECH_R124_POW_MAX &&
              mech_r124_mul_q8_ll(MECH_R124_POW_MAX, 1024) == MECH_R124_POW_MAX, "T33_LONGLONG_SATURATION_NO_OVERFLOW");
    }

    {
        MechR124Wheel w;
        int t1, t2;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_GOMAH);
        t1 = mech_r124_gomah_on_stacks(&w, 1, 0, 25, 1);
        CHECK(t1 == 0 && w.fill_pm == 500 && w.turns == 0, "T34_GOMAH_HALF_MILESTONE");
        t2 = mech_r124_gomah_on_stacks(&w, 1, 25, 50, 1);
        CHECK(t2 == 1 && w.fill_pm == 0 && w.turns == 1 && w.pending_heal_pm == 100, "T35_GOMAH_50_STACKS_TURNS");
    }

    {
        MechR124Wheel w;
        int e1, e2;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SHAGGY);
        e1 = mech_r124_shaggy_on_phase(&w, 1, 1, 0);
        e2 = mech_r124_shaggy_on_phase(&w, 1, 1, 400);
        CHECK(e1 == 1 && e2 == 0 && w.turns == 1 && w.event_seq == 1u && w.event_type == MECH_R124_EVT_PHASE_UP &&
              w.pending_heal_pm == 0 && w.has_wheel == 0, "T36_SHAGGY_PHASE_UP_NO_HEAL");
        mech_r124_wheel_reset(&w, MECH_R124_KIND_BROLY);
        CHECK(mech_r124_pulse_update(&w, 1, 25, 100, 4) == 1 && w.event_type == MECH_R124_EVT_THRESHOLD &&
              w.pending_heal_pm == 0 && mech_r124_pulse_update(&w, 1, 30, 100, 4) == 0 &&
              mech_r124_pulse_update(&w, 1, 50, 100, 4) == 1 && w.event_seq == 2u, "T37_PULSE_THRESHOLDS_NO_HEAL");
    }

    {
        MechR124Wheel w;
        int o6, o7;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_HILDEGARN);
        w.turns = 5;
        w.event_seq = 42u;
        w.event_type = MECH_R124_EVT_AWAKEN;
        w.broken = 1;
        w.last_heal_pm = 80;
        w.fill_pm = 875;
        w.residue_pct = 24;
        w.broken_ticks = 45;
        o6 = mech_r124_pack_o6(&w);
        o7 = mech_r124_pack_o7(&w);
        CHECK(o6 >= 0 && o7 >= 0, "T38_PACK_NON_NEGATIVE");
        CHECK(mech_r124_unpack_turns(o6) == 5 && mech_r124_unpack_seq(o6) == 42 &&
              mech_r124_unpack_evt(o6) == MECH_R124_EVT_AWAKEN && mech_r124_unpack_broken(o6) == 1 &&
              mech_r124_unpack_heal_pct(o6) == 8 && mech_r124_unpack_has_wheel(o6) == 1 &&
              mech_r124_unpack_fill_pm(o7) == 875 && mech_r124_unpack_residue(o7) == 24 &&
              mech_r124_unpack_brk_anim(o7) == 127, "T39_PACK_UNPACK_EXACT");
    }

    {
        MechR124Wheel w;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        CHECK(mech_r124_wheel_feed(&w, 0, 1000, MECH_R124_KIND_SAITAMA, 1) == 0 && mech_r124_wheel_tick(&w, 0, 1) == 0 &&
              mech_r124_wheel_break(&w, 0) == 0 && w.turns == 0 && w.fill_pm == 0 && w.event_seq == 0u, "T40_DISABLED_NOOP");
    }

    {
        MechR124Wheel w;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        w.event_seq = 255u;
        mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_SAITAMA, 1);
        CHECK(w.event_seq == 0u && w.turns == 1, "T41_EVENT_SEQ_WRAP_255_TO_0");
    }
    {
        MechR124Wheel wa, wb;
        int hpa, hpb, o6a, o6b, o7a, o7b;
        run_determinism_sim(&wa, &hpa, &o6a, &o7a);
        run_determinism_sim(&wb, &hpb, &o6b, &o7b);
        CHECK(hpa == hpb && o6a == o6b && o7a == o7b && wa.turns == wb.turns && wa.fill_pm == wb.fill_pm &&
              wa.event_seq == wb.event_seq && wa.turns >= 2, "T42_DETERMINISM_IDENTICAL_RUNS"); /* round 125: 8 s between turns */
    }

    /* Round 124 (the port's own): Saitama's linear steps get slower per turn; a wheel never turns twice in 2.5 s;
       Gomah's eye loss (stacks halved) feeds nothing; Shaggy's dial follows a phase down without an event. */
    {
        MechR124Wheel w;
        int turns_fast = 0;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
        CHECK(mech_r124_saitama_lin_step(&w, 90) == 58, "T43_SAITAMA_LIN_STEP_TURN0"); /* round 125: 65 % */
        w.turns = 2;
        CHECK(mech_r124_saitama_lin_step(&w, 90) == 36 && mech_r124_saitama_lin_step(&w, 0) == 0, "T44_SAITAMA_LIN_STEP_SLOWER");
        mech_r124_wheel_reset(&w, MECH_R124_KIND_GOMAH);
        for (i = 0; i < 100; i++) { turns_fast += mech_r124_wheel_feed(&w, 1, 1000, MECH_R124_KIND_GOMAH, 1); mech_r124_wheel_tick(&w, 1, 1); }
        CHECK(turns_fast == 1 && w.turns == 1, "T45_NO_TWO_TURNS_IN_COOLDOWN");
        CHECK(mech_r124_gomah_on_stacks(&w, 1, 100, 50, 1) == 0 && w.fill_pm == 1000, "T46_GOMAH_STACKS_DOWN_FEED_NOTHING");
        mech_r124_wheel_reset(&w, MECH_R124_KIND_SHAGGY);
        mech_r124_shaggy_on_phase(&w, 1, 3, 0);
        CHECK(mech_r124_shaggy_on_phase(&w, 1, 2, 0) == 0 && w.turns == 2 && w.event_seq == 1u, "T47_SHAGGY_PHASE_DOWN_NO_EVENT");
    }

    {
        MechR124Wheel w;
        mech_r124_wheel_reset(&w, MECH_R124_KIND_GOMAH);
        w.turns = 1;
        mech_r124_gomah_on_stacks(&w, 1, 0, 50, 1);
        CHECK(w.fill_pm == 500 && w.turns == 1, "T48_GOMAH_SECOND_TURN_TAKES_100");
    }

    printf("%d passed, %d failed\n", g_pass, g_fail);
    return (g_fail != 0) ? 1 : 0;
}
