/* Round 118: tests for ai_r118.h (Neon's tests, adapted to Gemini's numbers). */
#include <stdio.h>
#include "ai_r118.h"

static int sPass = 0;
static int sFail = 0;

#define CHECK(c, name) do { \
    if (c) { sPass++; } \
    else { sFail++; printf("FAIL %s (line %d)\n", (name), __LINE__); } \
} while (0)

static int open_after_one_block(int step, int dist) {
    AiR118BlockStr bs;
    int t;
    ai_r118_block_reset(&bs);
    ai_r118_block_tick(&bs, 1, 0, 1, 0, dist, step);
    for (t = 0; t < 40; t++) if (ai_r118_block_tick(&bs, 0, 0, 0, 0, dist, step)) return t;
    return -1;
}

int main(void) {
    int i;
    int t;

    /* --- 0. Helpers, families, the new punish windows --- */
    {
        AiR118Read r;
        r.type_q8[0] = 999u;
        r.fam_q8[4] = 888u;
        ai_r118_zero(&r, (int)sizeof(r));
        CHECK(r.type_q8[0] == 0u && r.fam_q8[4] == 0u, "T118_ZERO");
    }
    CHECK(ai_r118_clamp(-10, 0, 100) == 0 && ai_r118_clamp(200, 0, 100) == 100 &&
          ai_r118_clamp(50, 0, 100) == 50, "T118_CLAMP");
    CHECK(ai_r118_family(0) == 0 && ai_r118_family(7) == 0 && ai_r118_family(10) == 1 && ai_r118_family(13) == 1 &&
          ai_r118_family(9) == 2 && ai_r118_family(14) == 2 && ai_r118_family(8) == 3 && ai_r118_family(15) == 4, "T118_FAMILY_VALID");
    CHECK(ai_r118_family(-1) == -1 && ai_r118_family(16) == -1 && ai_r118_family(99) == -1, "T118_FAMILY_INVALID");
    {
        const AiR118PunishWin *ki = ai_r118_punish_win(AI_R118_PW_KI_END);
        const AiR118PunishWin *dd = ai_r118_punish_win(AI_R118_PW_DD_STOP);
        CHECK(ki && ki->max_dist == 25 && ki->len == 24 && dd && dd->max_dist == 14 && dd->len == 18 &&
              ai_r118_punish_win(8) == NULL && ai_r118_punish_win(-1) == NULL, "T118_PUNISH_WINDOWS_TABLE");
    }
    CHECK(ai_r118_punish_choice(5 * 256, -1) == 0 && ai_r118_punish_choice(5 * 256, 4) == 1 &&
          ai_r118_punish_choice(5 * 256, 9) == 0 && ai_r118_punish_choice(14 * 256, 2) == 2,
          "T118_PUNISH_CHOICE_BY_DISTANCE");

    /* --- 1. Reading --- */
    {
        AiR118Read r;
        ai_r118_read_reset(&r);
        ai_r118_read_seen(&r, 2, 5);
        CHECK(r.type_q8[2] == 256u && r.fam_q8[0] == 128u && r.openings_since[2] == 0u &&
              r.openings_since[8] == 1u && ai_r118_read_reps_q8(&r, 2) == 256 + 64, "T118_READ_SEEN_BASIC");
    }
    {
        AiR118Read r1;
        AiR118Read r5;
        ai_r118_read_reset(&r1);
        ai_r118_read_reset(&r5);
        ai_r118_read_seen(&r1, 0, 1); ai_r118_read_seen(&r1, 10, 1);
        ai_r118_read_seen(&r5, 0, 5); ai_r118_read_seen(&r5, 10, 5);
        CHECK(r1.type_q8[0] == 256u - 64u && r5.type_q8[0] == 256u - 16u && r5.openings_since[0] == 1u,
              "T118_READ_OTHER_PENALTY_BY_STEP");
    }
    {
        AiR118Read r;
        ai_r118_read_reset(&r);
        for (i = 0; i < 45; i++) ai_r118_read_seen(&r, 0, 5);
        CHECK(r.type_q8[0] == (uint16_t)AI_R118_READ_CAP_Q8 && r.fam_q8[0] == (uint16_t)AI_R118_READ_CAP_Q8 &&
              ai_r118_read_reps_q8(&r, 0) == AI_R118_EFF_REPS_CAP_Q8, "T118_READ_CAPS");
    }
    {
        AiR118Read r;
        ai_r118_read_reset(&r);
        ai_r118_read_seen(&r, -5, 5);
        ai_r118_read_seen(&r, 20, 5);
        CHECK(ai_r118_read_reps_q8(&r, -1) == 0 && ai_r118_read_reps_q8(&r, 16) == 0 && r.type_q8[0] == 0u,
              "T118_READ_INVALID_EDGES");
    }
    {
        /* no forgetting during the grace; afterwards the family loses less than the type */
        AiR118Read r;
        int after_grace;
        ai_r118_read_reset(&r);
        ai_r118_read_seen(&r, 10, 3);
        for (t = 0; t < AI_R118_GRACE[2]; t++) ai_r118_read_tick(&r, 3);
        after_grace = (int)r.type_q8[10];
        for (t = 0; t < 160; t++) ai_r118_read_tick(&r, 3);
        CHECK(after_grace == 256 && r.type_q8[10] < 256u && (128 - (int)r.fam_q8[1]) < (256 - (int)r.type_q8[10]),
              "T118_READ_FORGET_GRACE_AND_FAM_HALF");
    }
    {
        /* grace by step: step 5 keeps a repeat 20 s, step 1 only 3 s */
        AiR118Read r1;
        AiR118Read r5;
        ai_r118_read_reset(&r1);
        ai_r118_read_reset(&r5);
        ai_r118_read_seen(&r1, 3, 1);
        ai_r118_read_seen(&r5, 3, 5);
        for (t = 0; t < 610; t++) { ai_r118_read_tick(&r1, 1); ai_r118_read_tick(&r5, 5); }
        CHECK(r5.type_q8[3] >= 250u && r1.type_q8[3] == 0u, "T118_READ_GRACE_BY_STEP");
    }
    {
        /* Key test: a 113 s fight (3390 ticks), 10 openings of 4 types, one every 11 s (today's data) */
        static const int k_seq[10] = { 0, 10, 0, 9, 0, 15, 0, 10, 9, 15 };
        AiR118Read r5;
        AiR118Read r1;
        int max5;
        int max1;
        int cur;
        int idx;
        ai_r118_read_reset(&r5);
        ai_r118_read_reset(&r1);
        max5 = 0; max1 = 0; idx = 0;
        for (t = 0; t < 3390; t++) {
            if (idx < 10 && t == idx * 330) {
                ai_r118_read_seen(&r5, k_seq[idx], 5);
                ai_r118_read_seen(&r1, k_seq[idx], 1);
                cur = ai_r118_read_reps_q8(&r5, 0); if (cur > max5) max5 = cur;
                cur = ai_r118_read_reps_q8(&r1, 0); if (cur > max1) max1 = cur;
                idx++;
            }
            ai_r118_read_tick(&r5, 5);
            ai_r118_read_tick(&r1, 1);
        }
        CHECK(max5 > 1024, "T118_READ_113S_STEP5_REACHES_X2");
        CHECK(max1 <= 512, "T118_READ_113S_STEP1_STAYS_LOW");
    }
    {
        AiR118Read r;
        ai_r118_read_reset(&r);
        ai_r118_read_seen(&r, 8, 5);
        for (t = 0; t < 6000; t++) ai_r118_read_tick(&r, 5);
        CHECK(r.type_q8[8] == 0u && r.fam_q8[3] == 0u && ai_r118_read_reps_q8(&r, 8) == 0,
              "T118_READ_DECAY_TO_ZERO");
    }

    /* --- 2. Window after a blocked string --- */
    {
        /* hit-guard, hit-guard, recovery, idle: one window, after the step-5 reaction (2 ticks) */
        AiR118BlockStr bs;
        int opens;
        int open_tick;
        ai_r118_block_reset(&bs);
        opens = 0; open_tick = -1;
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 10 * 256, 5);
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 10 * 256, 5);
        ai_r118_block_tick(&bs, 0, 0, 1, 0, 10 * 256, 5);
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 10 * 256, 5);
        for (t = 0; t < 30; t++) {
            if (ai_r118_block_tick(&bs, 0, 0, 0, 0, 10 * 256, 5)) { opens++; if (open_tick < 0) open_tick = t; }
        }
        CHECK(opens == 1 && open_tick == AI_R118_REACT[4] && bs.last_chain == 2u, "T118_BLOCK_SEQ_OPENS_ONCE");
    }
    {
        AiR118BlockStr bs;
        int opens;
        ai_r118_block_reset(&bs);
        opens = 0;
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 10 * 256, 5);
        for (t = 0; t < 3; t++) opens += ai_r118_block_tick(&bs, 0, 0, 0, 0, 10 * 256, 5);
        CHECK(opens == 1 && bs.win_ticks_left == (uint8_t)AI_R118_WIN_LEN[4], "T118_BLOCK_WINDOW_LENGTH");
    }
    {
        AiR118BlockStr bs;
        int opens;
        ai_r118_block_reset(&bs);
        opens = 0;
        ai_r118_block_tick(&bs, 1, 0, 0, 0, 10 * 256, 5);
        for (t = 0; t < 25; t++) opens += ai_r118_block_tick(&bs, 0, 0, 0, 0, 10 * 256, 5);
        CHECK(opens == 0, "T118_BLOCK_NO_GUARD_NO_OPEN");
    }
    {
        AiR118BlockStr bs;
        int opens;
        ai_r118_block_reset(&bs);
        opens = 0;
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 10 * 256, 5);
        ai_r118_block_tick(&bs, 0, 0, 0, 1, 10 * 256, 5);
        for (t = 0; t < 20; t++) opens += ai_r118_block_tick(&bs, 0, 0, 0, 0, 10 * 256, 5);
        CHECK(opens == 0, "T118_BLOCK_HITSTUN_NO_OPEN");
    }
    CHECK(open_after_one_block(5, 17 * 256) == -1 && open_after_one_block(5, 16 * 256) >= 0, "T118_BLOCK_DISTANCE_16");
    CHECK(open_after_one_block(1, 8 * 256) == AI_R118_REACT[0] && open_after_one_block(3, 8 * 256) == AI_R118_REACT[2] &&
          open_after_one_block(5, 8 * 256) == AI_R118_REACT[4] && AI_R118_REACT[0] > AI_R118_REACT[2] &&
          AI_R118_REACT[2] > AI_R118_REACT[4] && AI_R118_REACT[4] > 0, "T118_BLOCK_REACT_DELAY_BY_STEP");
    {
        AiR118BlockStr bs;
        int opens1;
        int opens2;
        ai_r118_block_reset(&bs);
        opens1 = 0; opens2 = 0;
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 8 * 256, 5);
        for (t = 0; t < 50; t++) opens1 += ai_r118_block_tick(&bs, 0, 0, 0, 0, 8 * 256, 5);
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 8 * 256, 5);
        for (t = 0; t < 20; t++) opens2 += ai_r118_block_tick(&bs, 0, 0, 0, 0, 8 * 256, 5);
        CHECK(opens1 == 1 && opens2 == 1, "T118_BLOCK_NO_DOUBLE_WINDOW");
    }
    {
        AiR118BlockStr bs;
        int opens;
        ai_r118_block_reset(&bs);
        opens = 0;
        ai_r118_block_tick(&bs, 1, 0, 1, 0, 8 * 256, 5);
        for (t = 0; t < AI_R118_BLOCK_MEM + 5; t++) ai_r118_block_tick(&bs, 0, 1, 0, 0, 8 * 256, 5);
        for (t = 0; t < 20; t++) opens += ai_r118_block_tick(&bs, 0, 0, 0, 0, 8 * 256, 5);
        CHECK(opens == 0, "T118_BLOCK_EXPIRED_MEMORY");
    }
    {
        int c1;
        int c5_2;
        int c5_5;
        int c5_20;
        c1 = 0; c5_2 = 0; c5_5 = 0; c5_20 = 0;
        for (i = 0; i < 100; i++) {
            c1 += ai_r118_block_want(1, 2, i);
            c5_2 += ai_r118_block_want(5, 2, i);
            c5_5 += ai_r118_block_want(5, 5, i);
            c5_20 += ai_r118_block_want(5, 20, i);
        }
        CHECK(c1 == AI_R118_TRY_PCT[0] && c1 < c5_2 && c5_5 > c5_2 && c5_5 == c5_20 &&
              c5_5 == AI_R118_TRY_PCT[4] + AI_R118_CHAIN_BONUS_CAP, "T118_BLOCK_WANT_SCALING_AND_CAP");
    }

    /* --- 3. Matrix --- */
    {
        AiR118Matrix m;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 19; i++) ai_r118_matrix_add(&m, 5, 5, -1);
        CHECK(ai_r118_matrix_rate_x10(&m, 5, 5) == -1 && ai_r118_matrix_verdict(&m, 5, 5) == 0 &&
              ai_r118_matrix_total(&m, 5, 5) == 19, "T118_MATRIX_MIN_FIGHTS");
    }
    {
        AiR118Matrix m;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 21; i++) ai_r118_matrix_add(&m, 5, 5, -1);
        CHECK(ai_r118_matrix_rate_x10(&m, 5, 5) == 500 && ai_r118_matrix_verdict(&m, 5, 5) == 1,
              "T118_MATRIX_DRAWS_HALF_POINT");
    }
    {
        /* today's 5 v 5: 321 A wins of 805, the rest split between B wins and draws -> close to 50 % */
        AiR118Matrix m;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 321; i++) ai_r118_matrix_add(&m, 5, 5, 1);
        for (i = 0; i < 330; i++) ai_r118_matrix_add(&m, 5, 5, 0);
        for (i = 0; i < 154; i++) ai_r118_matrix_add(&m, 5, 5, -1);
        CHECK(ai_r118_matrix_verdict(&m, 5, 5) == 1, "T118_MATRIX_TODAYS_5V5_IS_GOOD");
    }
    {
        AiR118Matrix m;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 16; i++) ai_r118_matrix_add(&m, 5, 5, 1);
        for (i = 0; i < 4; i++) ai_r118_matrix_add(&m, 5, 5, 0);
        CHECK(ai_r118_matrix_rate_x10(&m, 5, 5) == 800 && ai_r118_matrix_verdict(&m, 5, 5) == 3,
              "T118_MATRIX_MIRROR_UNBALANCED");
    }
    {
        AiR118Matrix m;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 14; i++) ai_r118_matrix_add(&m, 4, 2, 1);
        for (i = 0; i < 4; i++) ai_r118_matrix_add(&m, 4, 2, 0);
        for (i = 0; i < 3; i++) ai_r118_matrix_add(&m, 4, 2, -1);
        CHECK(ai_r118_matrix_rate_x10(&m, 4, 2) + ai_r118_matrix_rate_x10(&m, 2, 4) == 1000 &&
              ai_r118_matrix_verdict(&m, 4, 2) == 1 && ai_r118_matrix_verdict(&m, 2, 4) == 1, "T118_MATRIX_SYMMETRY");
    }
    {
        AiR118Matrix m;
        int v_low;
        int v_ok;
        int v_hi;
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 20; i++) ai_r118_matrix_add(&m, 3, 2, (i < 10) ? 1 : 0);
        v_low = ai_r118_matrix_verdict(&m, 3, 2);
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 20; i++) ai_r118_matrix_add(&m, 3, 2, (i < 12) ? 1 : 0);
        v_ok = ai_r118_matrix_verdict(&m, 3, 2);
        ai_r118_matrix_reset(&m);
        for (i = 0; i < 20; i++) ai_r118_matrix_add(&m, 3, 2, (i < 16) ? 1 : 0);
        v_hi = ai_r118_matrix_verdict(&m, 3, 2);
        CHECK(v_low == 2 && v_ok == 1 && v_hi == 3, "T118_MATRIX_VERDICT_DIFF1");
    }
    {
        AiR118Matrix m;
        AiR118Matrix m2;
        char line[64];
        int p[5];
        int bad[5];
        int n;
        int got;
        ai_r118_matrix_reset(&m);
        ai_r118_matrix_reset(&m2);
        for (i = 0; i < 15; i++) ai_r118_matrix_add(&m, 5, 1, 1);
        for (i = 0; i < 3; i++) ai_r118_matrix_add(&m, 5, 1, 0);
        for (i = 0; i < 2; i++) ai_r118_matrix_add(&m, 5, 1, -1);
        n = ai_r118_matrix_to_line(&m, 5, 1, line, (int)sizeof(line));
        got = sscanf(line, "%d %d %d %d %d", &p[0], &p[1], &p[2], &p[3], &p[4]);
        CHECK(n > 0 && got == 5 && ai_r118_matrix_from_ints(&m2, p) == 1 && m2.wins[5][1] == 15 &&
              m2.losses[5][1] == 3 && m2.draws[5][1] == 2 && m2.losses[1][5] == 15 && m2.wins[1][5] == 3,
              "T118_MATRIX_ROUNDTRIP");
        bad[0] = 0; bad[1] = 1; bad[2] = 5; bad[3] = 5; bad[4] = 0;
        CHECK(ai_r118_matrix_from_ints(&m2, bad) == 0, "T118_MATRIX_REJECT_BAD_STEP");
        bad[0] = 5; bad[1] = 1; bad[2] = -1; bad[3] = 5; bad[4] = 0;
        CHECK(ai_r118_matrix_from_ints(&m2, bad) == 0 && ai_r118_matrix_rate_x10(&m, 0, 5) == -1 &&
              ai_r118_matrix_verdict(&m, 6, 1) == 0, "T118_MATRIX_REJECT_EDGES");
    }

    printf("%d/%d passed\n", sPass, sPass + sFail);
    return sFail != 0;
}
