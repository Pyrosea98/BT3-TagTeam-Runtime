/* Round 117: read curve, rival book, punish, difficulty step, step matrix, WrapAngle guard (ai_r117.h, Neon). */
#include <stdio.h>
#include "ai_r117.h"

static int sPass = 0;
static int sFail = 0;

#define CHECK(c, name) do { \
    if (c) { sPass++; } \
    else { sFail++; printf("FAIL %s (line %d)\n", (name), __LINE__); } \
} while (0)

int main(void) {
    {
        AiR117RivalBook b;
        b.fights = 77u;
        b.open_q8[15] = 999u;
        ai_r117_zero(&b, (int)sizeof(b));
        CHECK(b.fights == 0u && b.open_q8[0] == 0u && b.open_q8[15] == 0u, "T117_ZERO");
    }
    CHECK(ai_r117_clamp(-50, 0, 100) == 0 && ai_r117_clamp(500, 0, 100) == 100 && ai_r117_clamp(42, 0, 100) == 42, "T117_CLAMP");

    CHECK(ai_r117_guard_mul_q8(0, 0, 1024) == 256 && ai_r117_guard_mul_q8(1024, 0, 1024) == 512 &&
          ai_r117_guard_mul_q8(2304, 0, 1024) == 1024, "T117_GUARD_MUL_ANCHORS");
    {
        int mono_ok = 1, prev = 256;
        for (int r = 0; r <= 2560; r += 16) {
            int v = ai_r117_guard_mul_q8(r, 0, 1024);
            if (v < prev || v < 256 || v > 1024) mono_ok = 0;
            prev = v;
        }
        CHECK(mono_ok, "T117_GUARD_MUL_MONOTONIC");
    }
    CHECK(ai_r117_guard_mul_q8(-999, 0, 1024) == 256 && ai_r117_guard_mul_q8(1000000, 0, 1024) == 1024 &&
          ai_r117_guard_mul_q8(2304, 0, 512) == 512 && ai_r117_guard_mul_q8(2304, 0, 100) == 256, "T117_GUARD_MUL_EDGES");
    CHECK(ai_r117_guard_mul_q8(0, 1, 1280) == 512 && ai_r117_guard_mul_q8(1024, 1, 1280) == 768 &&
          ai_r117_guard_mul_q8(2304, 1, 1280) == 1280 && ai_r117_guard_mul_q8(2304, 1, 768) == 768 &&
          ai_r117_guard_cap_q8(1, 0) == 256 && ai_r117_guard_cap_q8(5, 1) == 1280, "T117_GUARD_MUL_DEFENSIVE");
    CHECK(ai_r117_forget_q8(1024, 0) == 1024 && ai_r117_forget_q8(1024, 90) == 1024 && ai_r117_forget_q8(1024, 92) == 1023 &&
          ai_r117_forget_q8(1024, 390) == 874 && ai_r117_forget_q8(1024, 1000000) == 0 && ai_r117_forget_q8(-50, 100) == 0 &&
          ai_r117_forget_q8(500, -10) == 500, "T117_FORGET_SLOW_AND_EDGES");
    {
        uint16_t reps[AI_R117_ACTION_SLOTS];
        ai_r117_zero(reps, (int)sizeof(reps));
        for (int k = 0; k < 10; k++) {
            int t = ((k & 1) == 0) ? 2 : 5;
            int v = (int)reps[t] + 256;
            reps[t] = (uint16_t)(v > 5120 ? 5120 : v);
            for (int i = 0; i < AI_R117_ACTION_SLOTS; i++)
                if (i != t && reps[i] > 0u) reps[i] = (reps[i] > 64u) ? (uint16_t)(reps[i] - 64u) : 0u;
        }
        int m2 = ai_r117_guard_mul_q8((int)reps[2], 0, 1024);
        int m5 = ai_r117_guard_mul_q8((int)reps[5], 0, 1024);
        CHECK(reps[2] == 960u && reps[5] == 1024u && m2 == 492 && m5 >= 512, "T117_TEN_OPENINGS_TWO_TYPES_X2");
    }

    {
        AiR117RivalBook bk;
        uint16_t reps[AI_R117_ACTION_SLOTS];
        ai_r117_book_reset(&bk);
        ai_r117_zero(reps, (int)sizeof(reps));
        reps[3] = 1000u;
        ai_r117_book_add(&bk, reps);
        int ok1 = (bk.fights == 1u && bk.open_q8[3] == 1000u);
        reps[3] = 0u;
        ai_r117_book_add(&bk, reps);
        int ok2 = (bk.fights == 2u && bk.open_q8[3] == 900u);
        reps[3] = 5120u;
        for (int i = 0; i < 60; i++) ai_r117_book_add(&bk, reps);
        CHECK(ok1 && ok2 && bk.open_q8[3] == (uint16_t)AI_R117_BOOK_MAX_Q8 && bk.fights == 62u, "T117_BOOK_ADD_DECAY_SAT");
    }
    {
        AiR117RivalBook bk;
        ai_r117_book_reset(&bk);
        int c0 = ai_r117_book_confidence(&bk);
        bk.fights = 1u;   int c1 = ai_r117_book_confidence(&bk);
        bk.fights = 5u;   int c5 = ai_r117_book_confidence(&bk);
        bk.fights = 15u;  int c15 = ai_r117_book_confidence(&bk);
        bk.fights = 500u; int c500 = ai_r117_book_confidence(&bk);
        CHECK(c0 == 0 && c1 == 8 && c5 == 60 && c15 == 100 && c500 == 100, "T117_BOOK_CONFIDENCE");
    }
    {
        AiR117RivalBook bk;
        uint16_t reps[AI_R117_ACTION_SLOTS], s1[AI_R117_ACTION_SLOTS], s2[AI_R117_ACTION_SLOTS], s5[AI_R117_ACTION_SLOTS];
        ai_r117_book_reset(&bk);
        ai_r117_zero(reps, (int)sizeof(reps));
        reps[4] = 2048u;
        for (int i = 0; i < 20; i++) ai_r117_book_add(&bk, reps);
        ai_r117_book_seed(&bk, s1, 1);
        ai_r117_book_seed(&bk, s2, 2);
        ai_r117_book_seed(&bk, s5, 5);
        int mul5 = ai_r117_guard_mul_q8((int)s5[4], 0, 1024);
        CHECK(s1[4] == 0u && s2[4] == 256u && s5[4] == 768u && mul5 < 1024, "T117_BOOK_SEED_CAPS_AND_NO_INSTANT_MAX");
    }
    {
        AiR117RivalBook bk;
        uint16_t reps[AI_R117_ACTION_SLOTS], out[AI_R117_ACTION_SLOTS];
        ai_r117_book_reset(&bk);
        ai_r117_book_seed(&bk, out, 5);
        int ok0 = (out[4] == 0u);
        ai_r117_zero(reps, (int)sizeof(reps));
        reps[4] = 1024u;
        ai_r117_book_add(&bk, reps);
        ai_r117_book_seed(&bk, out, 5);
        CHECK(ok0 && out[4] == 61u, "T117_BOOK_SEED_LOW_FIGHTS");
    }
    {
        AiR117RivalBook bk, bk2;
        int arr[17], parsed[17];
        char line[160];
        ai_r117_book_reset(&bk);
        bk.fights = 12u; bk.open_q8[0] = 300u; bk.open_q8[7] = 4500u; bk.open_q8[15] = 20480u;
        int n_ints = ai_r117_book_to_ints(&bk, arr);
        int ok_from = ai_r117_book_from_ints(&bk2, arr);
        int len = ai_r117_book_to_line(&bk, line, (int)sizeof(line));
        int got = sscanf(line, "%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d",
            &parsed[0], &parsed[1], &parsed[2], &parsed[3], &parsed[4], &parsed[5], &parsed[6], &parsed[7], &parsed[8],
            &parsed[9], &parsed[10], &parsed[11], &parsed[12], &parsed[13], &parsed[14], &parsed[15], &parsed[16]);
        CHECK(n_ints == 17 && ok_from == 1 && len > 0 && got == 17 && bk2.fights == 12u && bk2.open_q8[7] == 4500u &&
              bk2.open_q8[15] == 20480u && parsed[0] == 12 && parsed[8] == 4500, "T117_BOOK_SERIALIZE_ROUNDTRIP");
    }
    {
        AiR117RivalBook bk;
        int bad[17];
        ai_r117_zero(bad, (int)sizeof(bad));
        bad[0] = -1;                int r1 = ai_r117_book_from_ints(&bk, bad);
        bad[0] = 70000;             int r2 = ai_r117_book_from_ints(&bk, bad);
        bad[0] = 5; bad[8] = -5;    int r3 = ai_r117_book_from_ints(&bk, bad);
        bad[8] = 30000;             int r4 = ai_r117_book_from_ints(&bk, bad);
        int r5 = ai_r117_book_from_ints(&bk, NULL);
        CHECK(r1 == 0 && r2 == 0 && r3 == 0 && r4 == 0 && r5 == 0 && bk.fights == 0u, "T117_BOOK_FROM_INTS_REJECT");
    }

    {
        int floor5_ok = 1, range1_ok = 1;
        for (int roll = 0; roll < 100; roll++) {
            AiR117Punish p5 = ai_r117_punish_pick(roll & 15, 40, 10, 80, 5, roll);
            AiR117Punish p1 = ai_r117_punish_pick(roll & 15, 40, 10, 80, 1, roll);
            if (p5.delay_ticks < 6 || p5.delay_ticks > 8) floor5_ok = 0;
            if (p1.delay_ticks < 18 || p1.delay_ticks > 24) range1_ok = 0;
        }
        CHECK(floor5_ok && range1_ok, "T117_PUNISH_DELAY_HUMAN_FLOOR");
    }
    {
        int hits[5];
        ai_r117_zero(hits, (int)sizeof(hits));
        for (int s = 1; s <= 5; s++)
            for (int r = 0; r < 100; r++) {
                AiR117Punish p = ai_r117_punish_pick(0, 36, 10, 80, s, r);
                if (p.act != 0) hits[s - 1]++;
            }
        CHECK(hits[0] == 15 && hits[1] == 25 && hits[2] == 35 && hits[3] == 45 && hits[4] == 53, "T117_PUNISH_RATES_BY_STEP");
    }
    {
        AiR117Punish p_late  = ai_r117_punish_pick(0, 5, 8, 80, 5, 0);
        AiR117Punish p_short = ai_r117_punish_pick(0, 12, 8, 80, 5, 0);
        AiR117Punish p_smash = ai_r117_punish_pick(0, 18, 8, 80, 5, 0);
        AiR117Punish p_grab  = ai_r117_punish_pick(8, 20, 8, 80, 5, 0);
        AiR117Punish p_long  = ai_r117_punish_pick(0, 26, 8, 80, 5, 0);
        CHECK(p_late.act == 0 && p_short.act == 1 && p_smash.act == 3 && p_grab.act == 4 && p_long.act == 2, "T117_PUNISH_CLOSE_CHOICES");
    }
    {
        AiR117Punish m_ki   = ai_r117_punish_pick(0, 18, 25, 50, 5, 0);
        AiR117Punish m_tech = ai_r117_punish_pick(0, 28, 25, 50, 5, 0);
        AiR117Punish m_noki = ai_r117_punish_pick(0, 28, 25, 0, 5, 0);
        AiR117Punish f_ki   = ai_r117_punish_pick(0, 22, 60, 50, 5, 0);
        AiR117Punish f_tech = ai_r117_punish_pick(0, 32, 60, 60, 5, 0);
        AiR117Punish f_noki = ai_r117_punish_pick(0, 32, 60, 0, 5, 0);
        CHECK(m_ki.act == 5 && m_tech.act == 6 && m_noki.act == 1 && f_ki.act == 5 && f_tech.act == 6 && f_noki.act == 0, "T117_PUNISH_MID_AND_FAR");
    }
    {
        int c2 = 0, c5 = 0;
        for (int r = 0; r < 100; r++) {
            AiR117Punish p2 = ai_r117_punish_pick(0, 22, 8, 80, 2, r);
            AiR117Punish p5 = ai_r117_punish_pick(0, 30, 8, 80, 5, r);
            if (p2.act == 1 && p2.confirm) c2++;
            if (p5.act == 2 && p5.confirm) c5++;
        }
        CHECK(c2 == 8 && c5 == 51, "T117_PUNISH_CONFIRM_SCALING"); /* (Neon wrote 50: 51 of the 53 picks confirm) */
    }
    {
        AiR117Punish p1 = ai_r117_punish_pick(-5, -10, -20, -30, -1, -5);
        AiR117Punish p2 = ai_r117_punish_pick(99, 100000, 100000, 999, 99, 999);
        CHECK(p1.act == 0 && p1.delay_ticks >= 18 && p2.act == 0 && p2.delay_ticks >= 6, "T117_PUNISH_EDGES");
    }
    {
        AiR117PunishLearn pl;
        ai_r117_punish_learn_reset(&pl);
        int w1 = ai_r117_punish_learn(&pl, 2, 0);
        int w2 = ai_r117_punish_learn(&pl, 2, 0);
        int w3 = ai_r117_punish_learn(&pl, 2, 0);
        int w4 = ai_r117_punish_learn(&pl, 2, 0);
        for (int i = 0; i < 10; i++) ai_r117_punish_learn(&pl, 2, 0);
        int w_floor = (int)pl.weight_q8[2];
        int w_hit = ai_r117_punish_learn(&pl, 2, 1);
        for (int i = 0; i < 20; i++) ai_r117_punish_learn(&pl, 2, 1);
        int w_cap = (int)pl.weight_q8[2];
        int w_inv = ai_r117_punish_learn(&pl, 0, 0);
        CHECK(w1 == 256 && w2 == 256 && w3 == 208 && w4 == 160 && w_floor == 96 && w_hit == 120 && pl.fail_streak[2] == 0u &&
              w_cap == 384 && w_inv == 256, "T117_PUNISH_LEARN_FAIL3_AND_HIT");
    }
    {
        AiR117PunishLearn pl;
        ai_r117_punish_learn_reset(&pl);
        for (int i = 0; i < 6; i++) ai_r117_punish_learn(&pl, 2, 0);
        AiR117Punish base = { 2, 6, 1 };
        AiR117Punish kept = ai_r117_punish_apply_learn(base, &pl, 10);
        AiR117Punish deg  = ai_r117_punish_apply_learn(base, &pl, 90);
        CHECK(kept.act == 2 && deg.act == 1, "T117_PUNISH_APPLY_LEARN");
    }

    CHECK(ai_r117_step_from_band(0) == 1 && ai_r117_step_from_band(1) == 2 && ai_r117_step_from_band(2) == 3 &&
          ai_r117_step_from_band(3) == 4 && ai_r117_step_from_band(4) == 5 && ai_r117_step_from_band(-5) == 1 &&
          ai_r117_step_from_band(99) == 5, "T117_STEP_FROM_BAND");
    CHECK(ai_r117_step_auto(2, 2, 1, 0) == 2 && ai_r117_step_auto(2, 2, 2, 0) == 3 && ai_r117_step_auto(2, 3, 0, 2) == 3 &&
          ai_r117_step_auto(2, 3, 0, 3) == 2, "T117_STEP_AUTO_STREAKS");
    CHECK(ai_r117_step_auto(2, 3, 5, 0) == 3 && ai_r117_step_auto(0, 1, 5, 0) == 1 && ai_r117_step_auto(4, 5, 5, 0) == 5 &&
          ai_r117_step_auto(3, 3, 0, 5) == 3 && ai_r117_step_auto(4, 4, 0, 5) == 4 && ai_r117_step_auto(-2, 0, 2, 0) == 1 &&
          ai_r117_step_auto(10, 99, 0, 3) == 4, "T117_STEP_AUTO_BOUNDS");

    {
        AiR117Matrix m;
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 19; i++) ai_r117_matrix_add(&m, 4, 3, 1);
        int r19 = ai_r117_matrix_rate(&m, 4, 3);
        int v19 = ai_r117_matrix_verdict(&m, 4, 3);
        ai_r117_matrix_add(&m, 4, 3, 1);
        int r20 = ai_r117_matrix_rate(&m, 4, 3);
        CHECK(r19 == -1 && v19 == 0 && r20 == 1000, "T117_MATRIX_MIN_SAMPLE");
    }
    {
        AiR117Matrix m;
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 15; i++) ai_r117_matrix_add(&m, 4, 3, 1);
        for (int i = 0; i < 5; i++)  ai_r117_matrix_add(&m, 4, 3, 0);
        for (int i = 0; i < 5; i++)  ai_r117_matrix_add(&m, 4, 3, -1);
        ai_r117_matrix_add(&m, 0, 3, 1);
        ai_r117_matrix_add(&m, 6, 3, 1);
        CHECK(ai_r117_matrix_rate(&m, 4, 3) == 600 && ai_r117_matrix_rate(&m, 3, 4) == 200 &&
              ai_r117_matrix_rate(&m, 0, 3) == -1 && ai_r117_matrix_verdict(&m, 6, 3) == 0, "T117_MATRIX_RATE_AND_DRAW");
    }
    {
        AiR117Matrix m;
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 20; i++) ai_r117_matrix_add(&m, 4, 3, (i < 11) ? 1 : 0);
        int v_close = ai_r117_matrix_verdict(&m, 4, 3);
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 20; i++) ai_r117_matrix_add(&m, 4, 3, (i < 14) ? 1 : 0);
        int v_ok = ai_r117_matrix_verdict(&m, 4, 3);
        int v_sym = ai_r117_matrix_verdict(&m, 3, 4);
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 20; i++) ai_r117_matrix_add(&m, 4, 3, (i < 18) ? 1 : 0);
        int v_crush = ai_r117_matrix_verdict(&m, 4, 3);
        CHECK(v_close == 2 && v_ok == 1 && v_sym == 1 && v_crush == 3, "T117_MATRIX_VERDICT_DIFF1");
    }
    {
        AiR117Matrix m;
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 100; i++) ai_r117_matrix_add(&m, 5, 1, (i < 80) ? 1 : 0);
        int v_low = ai_r117_matrix_verdict(&m, 5, 1);
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 100; i++) ai_r117_matrix_add(&m, 5, 1, (i < 90) ? 1 : 0);
        int v_ok = ai_r117_matrix_verdict(&m, 5, 1);
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 100; i++) ai_r117_matrix_add(&m, 5, 1, (i < 99) ? 1 : 0);
        int v_high = ai_r117_matrix_verdict(&m, 5, 1);
        ai_r117_matrix_reset(&m);
        for (int i = 0; i < 20; i++) ai_r117_matrix_add(&m, 3, 3, (i < 10) ? 1 : 0);
        int v_mir_ok = ai_r117_matrix_verdict(&m, 3, 3);
        CHECK(v_low == 2 && v_ok == 1 && v_high == 3 && v_mir_ok == 1, "T117_MATRIX_VERDICT_DIFF4_AND_MIRROR");
    }

    CHECK(ai_r117_hard_wrap_steps(129, 129) == 0 && ai_r117_hard_wrap_steps(140, 129) == 0 &&
          ai_r117_hard_wrap_steps(141, 129) == 1 && ai_r117_hard_wrap_steps(200, 129) == 1, "T117_HARD_WRAP_NORMAL");
    CHECK(ai_r117_hard_wrap_steps(255, 129) == 1 && ai_r117_hard_wrap_steps(130, 0) == 1 && ai_r117_hard_wrap_steps(130, 255) == 1 &&
          ai_r117_hard_wrap_steps(0, 129) == 0 && ai_r117_hard_wrap_f32bits(0x7F800000u, 0x40C90FDBu) == 1 &&
          ai_r117_hard_wrap_f32bits(0x41200000u, 0x40C90FDBu) == 0, "T117_HARD_WRAP_SPECIALS");

    printf("%d/%d passed\n", sPass, sPass + sFail);
    return sFail != 0;
}
