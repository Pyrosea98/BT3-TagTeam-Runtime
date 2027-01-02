/* Round 128: port/include/mech_r128.h and ai_r128.h (first version of the checks by Neon; 30 ticks/s). */
#include <stdio.h>
#include "mech_r128.h"
#include "ai_r128.h"
#include "ai_r126.h"
static int ok, bad;
#define CHECK(c, n) do { if (c) { ok++; printf("PASS %s\n", n); } else { bad++; printf("FAIL %s (line %d)\n", n, __LINE__); } } while (0)

/* a fight for a Gomah with the Eye: an attack of `hits` hits every `every` ticks; the tick of his first 50 stacks */
static int first_turn(int chara, int hits, int every, int pct) {
    MechR128Gate g; int t, s = 0; mech_r128_gate_reset(&g);
    for (t = 0; t < 6000; t++) {
        if (t % every < hits) s += mech_r128_gate(&g, &MECH_R128_GOMAH, 1, 100 + t / every, t, mech_r128_gomah_want(chara, pct));
        if (t % MECH_R128_GOMAH_PASSIVE_T == 0 && t) s++;
        if (s >= 50) return t;
    }
    return -1;
}
int main(void) {
    MechR128Gate g; int i, a, b, c, sum;
    mech_r128_gate_reset(&g);
    for (sum = 0, i = 0; i < 20; i++) sum += mech_r128_gate(&g, &MECH_R128_BERGAMO, 1, 0x106, i * 3, 10);
    CHECK(sum == 10, "128a_20_HITS_ONE_ATTACK");
    mech_r128_gate_reset(&g);
    for (sum = 0, i = 0; i < 20; i++) sum += mech_r128_gate(&g, &MECH_R128_BERGAMO, 1, 0x106, i * 3, i == 10 ? 18 : 10);
    CHECK(sum == 18, "128b_HARDER_HIT_ADDS_THE_REST");
    mech_r128_gate_reset(&g);
    a = mech_r128_gate(&g, &MECH_R128_BERGAMO, 1, 0x44, 0, 4); b = mech_r128_gate(&g, &MECH_R128_BERGAMO, 1, 0x52, 5, 4); c = mech_r128_gate(&g, &MECH_R128_BERGAMO, 1, 0x52, 40, 4);
    CHECK(a == 4 && b == 4 && c == 4, "128c_TWO_ATTACKS_AND_A_REPEAT_COUNT");
    mech_r128_gate_reset(&g);
    for (sum = 0, i = 0; i < 10; i++) sum += mech_r128_gate(&g, &MECH_R128_GOMAH, 1 + i % 3, 0x44, i / 3, 5);
    CHECK(sum == 6, "128d_THREE_RIVALS_ONE_BUDGET");
    mech_r128_gate_reset(&g); mech_r128_gate(&g, &MECH_R128_GOMAH, 1, 7, 5000, 6);
    CHECK(mech_r128_gate(&g, &MECH_R128_GOMAH, 1, 7, 3, 6) == 6, "128e_NEW_FIGHT_CLOCK");
    for (sum = 0, i = 0, mech_r128_gate_reset(&g); i < 30; i++) sum += mech_r128_gate(&g, &MECH_R128_BROLY, 1, 0x44, i, 1);
    CHECK(sum >= 24 && sum <= 27, "128f_BROLY_KEEPS_HIS_PACE");
    a = first_turn(287, 1, 5, 20); b = first_turn(289, 20, 25, 10); c = first_turn(287, 10, 75, 3);
    printf("  first turn: hit without a pause %d ticks, giant %d, an attack every 2.5 s %d (30 = 1 s)\n", a, b, c);
    CHECK(a >= 300 && b >= 300 && c >= 450 && c <= 900, "128g_FIRST_TURN_NOT_BEFORE_10_S");
    CHECK(mech_r128_gomah_power_pct(287, 0, 609) < 180 && mech_r128_gomah_power_pct(287, 1, 600) == 200 && mech_r128_gomah_guard_pct(0, 600) < 40 && mech_r128_gomah_guard_pct(1, 600) < 50
          && mech_r128_gomah_power_pct(287, 1, 100) > mech_r128_gomah_power_pct(289, 0, 100) && mech_r128_gomah_power_pct(289, 0, 100) > mech_r128_gomah_power_pct(287, 0, 100)
          && mech_r128_gomah_regen_pm(287, 0, 600) <= 12 && mech_r128_gomah_regen_pm(287, 1, 600) <= 16, "128h_CEILINGS");
    { int acc = 0, s = 40, t = 0; while (s > 0 && t < 1000) { s -= mech_r128_gomah_fade(&acc, s, 1); t++; } CHECK(t == 60, "128i_TORN_OFF_FADES_40_IN_2_S");
      acc = 0; s = 40; for (t = 0; t < 300; t++) s -= mech_r128_gomah_fade(&acc, s, 0); CHECK(s == 30, "128j_EYE_AWAY_1_A_SECOND"); }
    { long long p = 1000; for (i = 0; i < 400; i++) p = mech_r128_gomah_chase(p, 100000, 1); CHECK(p <= 115000 && p > 100000, "128k_CHASE_STOPS_AT_115");
      CHECK(mech_r128_gomah_chase(5, MECH_R128_POW_MAX, 1) > 5 && mech_r128_gomah_chase(200000, 100000, 0) == 200000 && mech_r128_mul_pct_ll(MECH_R128_POW_MAX, 300) == MECH_R128_POW_MAX, "128l_NO_OVERFLOW_9E18"); }
    { AiR128MpIn m; ai_r128_zero(&m, (int)sizeof m); m.enabled = m.in_max_power = m.ult_available = m.b2_in_range = 1; m.mp_ticks_left = 120; m.ult_startup_ticks = 12; m.dist_q8 = 5120; m.ult_max_range_q8 = 11520; m.approach_speed_q8 = 640; m.own_hp_pct = 70; m.rival_hp_pct = 50; m.b2_est_dmg_pct = 5;
      CHECK(ai_r128_mp_b2_policy(&m) == AI_R128_MP_BLOCK_B2, "128m_MP_HOLDS_THE_BLAST_2");
      m.rival_open = 1; CHECK(ai_r128_mp_b2_policy(&m) == AI_R128_MP_USE_ULT, "128n_MP_ULTIMATE_INTO_THE_OPENING");
      m.rival_open = 0; m.rival_hp_pct = 4; a = ai_r128_mp_b2_policy(&m); m.rival_hp_pct = 50; m.own_hp_pct = 12; b = ai_r128_mp_b2_policy(&m); m.own_hp_pct = 70; m.mp_ticks_left = 10; c = ai_r128_mp_b2_policy(&m);
      CHECK(a == 0 && b == 0 && c == 0, "128o_MP_BLAST_2_TO_FINISH_WHEN_DYING_OR_LATE");
      m.mp_ticks_left = 120; m.ult_available = 0; CHECK(ai_r128_mp_b2_policy(&m) == 0, "128p_MP_NO_ULTIMATE_FREE"); }
    a = ai_r128_fighter_strength(144000, 100000, 100000, 0); b = ai_r128_fighter_strength(48000, 100000, 100000, 0); c = ai_r128_fighter_strength(48000, 600000, 600000, 0);
    CHECK(!ai_r128_match_is_fair(a, b) && ai_r128_match_is_fair(a, c), "128q_144000_VS_48000_NOT_EVEN");
    CHECK(ai_r128_size_q8(1) == 0 && ai_r128_size_q8(3) > ai_r128_size_q8(2) && ai_r128_size_q8(9) == 850 && ai_r128_blend_strength(100, 50) == 100 && ai_r128_blend_strength(100, 900) == 600, "128r_TEAMS_AND_FORMS");
    for (i = 1, c = 1; i < 62; i++) if (ai_r128_ilog2_q8_ll(1LL << i) != i * 256 || ai_r128_ilog2_q8_ll((1LL << i) + (1LL << i) / 2) <= i * 256) c = 0;
    CHECK(c && ai_r128_fighter_strength(2000000000, 9000000000000000000LL, 9000000000000000000LL, 3) > 10000, "128s_LOG2_TO_9E18");
    CHECK(ai_r128_miss_kind(0, 3, 9) == AI_R128_MISS_NO_START && ai_r128_miss_kind(1, 0, 9) == AI_R128_MISS_WHIFF && ai_r128_miss_kind(1, 5, 9) == AI_R128_MISS_LATE && ai_r128_miss_kind(1, 15, 9) == AI_R128_MISS_WHIFF, "128t_WHY_IT_MISSED");
    { AiR126PunishLearn l; ai_r126_learn_reset(&l); ai_r126_learn_update(&l, 3, 3, AI_R126_EVAL_NO_START); a = l.samples[3][3]; b = l.weight_q8[3][3];
      ai_r126_learn_update(&l, 3, 3, AI_R126_EVAL_WHIFF); CHECK(a == 0 && (b == 0 || b == 256) && l.samples[3][3] == 1 && l.weight_q8[3][3] == 240, "128u_NO_START_TEACHES_NOTHING"); }
    printf("%d passed, %d failed\n", ok, bad); return bad != 0;
}
