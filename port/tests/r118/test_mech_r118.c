/* Round 118: tests for mech_r118.h (Saitama, Shaggy, Kaioken by need), Gemini's numbers. */
#include <stdio.h>
#include "mech_r118.h"

static int sPass = 0;
static int sFail = 0;

#define CHECK(c, name) do { \
    if (c) { sPass++; } \
    else { sFail++; printf("FAIL %s (line %d)\n", (name), __LINE__); } \
} while (0)

int main(void) {
    int i;
    long long p15;
    p15 = 1000000000000000LL;

    /* --- 0. Helpers --- */
    {
        MechR118Saitama s;
        s.bonus_ll = 12345LL;
        s.serious = 1;
        mech_r118_zero(&s, (int)sizeof(s));
        CHECK(s.bonus_ll == 0LL && s.serious == 0, "M118_ZERO");
    }
    CHECK(mech_r118_mul_q8_ll(p15, 1024) == 4 * p15 && mech_r118_mul_q8_ll(MECH_R118_POW_MAX, 1024) == MECH_R118_POW_MAX &&
          mech_r118_add_sat_ll(MECH_R118_POW_MAX, p15) == MECH_R118_POW_MAX && mech_r118_mul_pct_ll(p15, 125) == p15 / 4 * 5,
          "M118_SATURATED_ARITH_1E15");

    /* --- 1. Saitama --- */
    {
        /* grows, never above the normal target (the rival), monotonic */
        MechR118Saitama s;
        long long own;
        long long riv;
        long long prev;
        long long cur;
        int mono;
        mech_r118_saitama_reset(&s);
        own = 1000000LL; riv = 2500000LL; prev = own; cur = own; mono = 1;
        for (i = 0; i < 200; i++) {
            mech_r118_saitama_on_hit(&s, own, riv, 1, 80, 1);
            cur = mech_r118_saitama_effective(&s, own);
            if (cur < prev || cur > riv) mono = 0;
            prev = cur;
        }
        CHECK(mono && cur > own && cur <= riv && s.hits_taken == 200, "M118_SAITAMA_GROWS_NOT_OVER_RIVAL");
    }
    {
        /* gradual: after 10 light hits taken he is still well below the rival (the early window) */
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        for (i = 0; i < 10; i++) mech_r118_saitama_on_hit(&s, 1000000LL, 2000000LL, 0, 90, 1);
        CHECK(s.bonus_ll > 0LL && s.bonus_ll < 400000LL, "M118_SAITAMA_GRADUAL_EARLY_WINDOW");
    }
    {
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        CHECK(mech_r118_saitama_on_hit(&s, 5000000LL, 1000000LL, 1, 20, 1) == 0LL && s.bonus_ll == 0LL,
              "M118_SAITAMA_WEAKER_RIVAL_NO_GROWTH");
    }
    {
        /* never above x3 its own base, even against a rival 10x stronger */
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        for (i = 0; i < 400; i++) mech_r118_saitama_on_hit(&s, 1000000LL, 10000000LL, 1, 80, 1);
        CHECK(mech_r118_saitama_effective(&s, 1000000LL) == 3000000LL, "M118_SAITAMA_OWN_X3_CAP");
    }
    {
        /* Serious (own base x2 = its form) keeps the bonus and goes higher than normal */
        MechR118Saitama s;
        long long eff_norm;
        long long bonus_before;
        long long eff_ser;
        mech_r118_saitama_reset(&s);
        for (i = 0; i < 300; i++) mech_r118_saitama_on_hit(&s, 1000000LL, 4000000LL, 1, 80, 1);
        eff_norm = mech_r118_saitama_effective(&s, 1000000LL);
        bonus_before = s.bonus_ll;
        mech_r118_saitama_enter_serious(&s);
        CHECK(s.serious == 1 && s.bonus_ll == bonus_before, "M118_SAITAMA_ENTER_KEEPS_BONUS");
        for (i = 0; i < 300; i++) mech_r118_saitama_on_hit(&s, 2000000LL, 4000000LL, 1, 80, 1);
        eff_ser = mech_r118_saitama_effective(&s, 2000000LL);
        CHECK(eff_norm == 3000000LL && eff_ser > eff_norm && eff_ser == 5000000LL, "M118_SAITAMA_SERIOUS_X125_RIVAL");
    }
    {
        /* low life grows faster; taken > given; heavy > light */
        MechR118Saitama a;
        MechR118Saitama b;
        MechR118Saitama c;
        MechR118Saitama d;
        long long d_hi;
        long long d_lo;
        long long d_giv;
        long long d_lgt;
        mech_r118_saitama_reset(&a); mech_r118_saitama_reset(&b);
        mech_r118_saitama_reset(&c); mech_r118_saitama_reset(&d);
        d_hi = mech_r118_saitama_on_hit(&a, 1000000LL, 2000000LL, 1, 80, 1);
        d_lo = mech_r118_saitama_on_hit(&b, 1000000LL, 2000000LL, 1, 20, 1);
        d_giv = mech_r118_saitama_on_hit(&c, 1000000LL, 2000000LL, 1, 80, 0);
        d_lgt = mech_r118_saitama_on_hit(&d, 1000000LL, 2000000LL, 0, 80, 1);
        CHECK(d_lo > d_hi && d_hi > d_giv && d_hi > d_lgt && d_giv > 0LL, "M118_SAITAMA_MODIFIERS_ORDER");
    }
    {
        /* time: nothing before 10 s, a step at 10 s */
        MechR118Saitama s;
        long long g;
        mech_r118_saitama_reset(&s);
        g = 0LL;
        for (i = 0; i < 299; i++) g += mech_r118_saitama_tick(&s, 1000000LL, 2000000LL, 90);
        CHECK(g == 0LL && mech_r118_saitama_tick(&s, 1000000LL, 2000000LL, 90) > 0LL, "M118_SAITAMA_TIME_EVERY_10S");
    }
    {
        /* adaptive guard: -7.5 % per repeat, cap 30 % normal; Serious continues to 60 % */
        MechR118Saitama s;
        int r[6];
        int rs;
        mech_r118_saitama_reset(&s);
        for (i = 0; i < 6; i++) r[i] = mech_r118_saitama_tech_resist_q8(&s, 0x106);
        CHECK(r[0] == 256 && r[1] == 237 && r[2] < r[1] && r[4] == 179 && r[5] == 179, "M118_SAITAMA_TECH_RESIST_NORMAL");
        mech_r118_saitama_enter_serious(&s);
        rs = 0;
        for (i = 0; i < 3; i++) rs = mech_r118_saitama_tech_resist_q8(&s, 0x106);
        CHECK(rs == 102 && mech_r118_saitama_tech_resist_q8(&s, 0x107) == 256, "M118_SAITAMA_TECH_RESIST_SERIOUS");
    }
    {
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        mech_r118_saitama_tech_resist_q8(&s, 100);
        mech_r118_saitama_tech_resist_q8(&s, 100);
        for (i = 1; i <= 8; i++) mech_r118_saitama_tech_resist_q8(&s, 100 + i);
        CHECK(mech_r118_saitama_tech_resist_q8(&s, 100) == 256, "M118_SAITAMA_TECH_FIFO_EVICT");
    }
    {
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        CHECK(mech_r118_saitama_can_serious(&s, 500LL, 1000LL, 61) == 0 &&
              mech_r118_saitama_can_serious(&s, 500LL, 1000LL, 60) == 1 &&
              mech_r118_saitama_can_serious(&s, 1000LL, 1000LL, 90) == 1 &&
              mech_r118_saitama_can_serious(&s, 999LL, 1000LL, 90) == 0, "M118_SAITAMA_CAN_SERIOUS");
    }
    {
        MechR118Saitama s;
        mech_r118_saitama_reset(&s);
        CHECK(mech_r118_saitama_attack_q8(&s, 10) == 256, "M118_SAITAMA_ATTACK_NORMAL");
        mech_r118_saitama_enter_serious(&s);
        CHECK(mech_r118_saitama_attack_q8(&s, 30) == 294 && mech_r118_saitama_attack_q8(&s, 31) == 256,
              "M118_SAITAMA_ATTACK_SERIOUS_LOWHP");
    }
    {
        /* the bar: 0 at the start, rises, normal stops below the end, Serious can fill it */
        MechR118Saitama s;
        int b0;
        int b1;
        int bn;
        mech_r118_saitama_reset(&s);
        b0 = mech_r118_saitama_bar_pm(&s, 1000000LL, 2000000LL);
        mech_r118_saitama_on_hit(&s, 1000000LL, 2000000LL, 1, 80, 1);
        b1 = mech_r118_saitama_bar_pm(&s, 1000000LL, 2000000LL);
        for (i = 0; i < 400; i++) mech_r118_saitama_on_hit(&s, 1000000LL, 2000000LL, 1, 80, 1);
        bn = mech_r118_saitama_bar_pm(&s, 1000000LL, 2000000LL);
        mech_r118_saitama_enter_serious(&s);
        for (i = 0; i < 400; i++) mech_r118_saitama_on_hit(&s, 1000000LL, 2000000LL, 1, 80, 1);
        CHECK(b0 == 0 && b1 > 0 && bn == 666 && mech_r118_saitama_bar_pm(&s, 1000000LL, 2000000LL) == 1000,
              "M118_SAITAMA_ADAPTATION_BAR");
    }
    {
        MechR118Saitama s;
        long long step;
        mech_r118_saitama_reset(&s);
        mech_r118_saitama_enter_serious(&s);
        step = mech_r118_saitama_on_hit(&s, p15, 2 * p15, 1, 20, 1);
        CHECK(step > 0LL && mech_r118_saitama_effective(&s, p15) <= mech_r118_mul_q8_ll(2 * p15, 320) &&
              mech_r118_saitama_bar_pm(&s, p15, 2 * p15) > 0 &&
              mech_r118_saitama_on_hit(&s, -100LL, -50LL, 1, 10, 1) == 0LL, "M118_SAITAMA_1E15_AND_NEG");
    }

    /* --- 2. Shaggy --- */
    {
        /* time alone: 1 -> 3 % at 12 s, 10 % at 28 s, 50 % at 50 s, and it stays at 50 % without an Ultimate */
        MechR118Shaggy sh;
        int at12;
        int at28;
        int at50;
        mech_r118_shaggy_reset(&sh);
        at12 = -1; at28 = -1; at50 = -1;
        for (i = 1; i <= 90 * 30; i++) {
            mech_r118_shaggy_tick(&sh, 100, 0, 0, 0);
            if (i == 12 * 30) at12 = sh.pct_idx;
            if (i == 28 * 30) at28 = sh.pct_idx;
            if (i == 50 * 30) at50 = sh.pct_idx;
        }
        CHECK(at12 == 1 && at28 == 2 && at50 == 3 && mech_r118_shaggy_pct(&sh) == 50, "M118_SHAGGY_PHASES_BY_TIME");
        mech_r118_shaggy_tick(&sh, 100, 0, 1, 1);
        CHECK(sh.pct_idx == 4 && mech_r118_shaggy_pct(&sh) == 100 && mech_r118_shaggy_tick(&sh, 1, 1, 1, 1) == 0,
              "M118_SHAGGY_100_NEEDS_TIME_AND_ULT");
    }
    {
        /* life: 85 % -> phase up once per tick; 25 % takes him all the way */
        MechR118Shaggy sh;
        mech_r118_shaggy_reset(&sh);
        CHECK(mech_r118_shaggy_tick(&sh, 85, 0, 0, 0) == 1 && mech_r118_shaggy_tick(&sh, 85, 0, 0, 0) == 0, "M118_SHAGGY_LIFE_TRIGGER");
        for (i = 0; i < 5; i++) mech_r118_shaggy_tick(&sh, 25, 0, 0, 0);
        CHECK(sh.pct_idx == 4, "M118_SHAGGY_LOW_LIFE_TO_100");
    }
    {
        /* the rival's Blast 2 moves 1 -> 3 -> 10 % but not 10 -> 50 % (that needs an Ultimate) */
        MechR118Shaggy sh;
        mech_r118_shaggy_reset(&sh);
        mech_r118_shaggy_tick(&sh, 100, 1, 0, 0);
        mech_r118_shaggy_tick(&sh, 100, 1, 0, 0);
        mech_r118_shaggy_tick(&sh, 100, 1, 0, 0);
        CHECK(sh.pct_idx == 2, "M118_SHAGGY_B2_STOPS_AT_10");
        mech_r118_shaggy_tick(&sh, 100, 0, 1, 0);
        CHECK(sh.pct_idx == 3, "M118_SHAGGY_UB_TO_50");
    }
    {
        /* power x1.00 .. x2.20 and dodge 5 .. 32 % rise with the phase; out of range clamps */
        MechR118Shaggy sh;
        long long prev_p;
        long long cur_p;
        int prev_d;
        int ok;
        mech_r118_shaggy_reset(&sh);
        prev_p = 0LL; prev_d = 0; ok = 1;
        for (i = 0; i < MECH_R118_SHAGGY_PHASES; i++) {
            sh.pct_idx = i;
            cur_p = mech_r118_shaggy_power(&sh, p15);
            if (cur_p <= prev_p || mech_r118_shaggy_dodge_pct(&sh) <= prev_d) ok = 0;
            prev_p = cur_p;
            prev_d = mech_r118_shaggy_dodge_pct(&sh);
        }
        sh.pct_idx = 99;
        CHECK(ok && prev_p == mech_r118_mul_q8_ll(p15, 563) && prev_p > p15 * 2 && prev_d == 32 &&
              mech_r118_shaggy_dodge_pct(&sh) == 32 && mech_r118_shaggy_bar_pm(&sh) == 1000, "M118_SHAGGY_POWER_DODGE_BAR");
    }

    /* --- 3. Kaioken by need --- */
    CHECK(mech_r118_kaioken_need(1000LL, 1200LL, 100) == 1 && mech_r118_kaioken_need(2000LL, 1000LL, 100) == 1 &&
          mech_r118_kaioken_need(1000LL, 0LL, 100) == 1 && mech_r118_kaioken_need(-50LL, 1000LL, 100) == 1,
          "M118_KK_ONLY_WHEN_RIVAL_125");
    CHECK(mech_r118_kaioken_need(1000LL, 1250LL, 100) == 2 && mech_r118_kaioken_need(1000LL, 8000LL, 100) == 10 &&
          mech_r118_kaioken_need(1000LL, 15000LL, 100) == 20 && mech_r118_kaioken_need(1000LL, 40000LL, 100) == 50 &&
          mech_r118_kaioken_need(1000LL, 80000LL, 100) == 100, "M118_KK_MIN_SUFFICIENT_STEP");
    CHECK(mech_r118_kaioken_need(1000LL, 900000LL, 20) == 20 && mech_r118_kaioken_need(1000LL, 900000LL, 100) == 100 &&
          mech_r118_kaioken_need(1000LL, 900000LL, 1) == 1, "M118_KK_CLAMPS_TO_MAX_MULT");
    CHECK(mech_r118_kaioken_need(p15, p15 * 15LL, 100) == 20 && mech_r118_kaioken_need(p15, MECH_R118_POW_MAX, 100) == 100,
          "M118_KK_1E15_NO_OVERFLOW");
    {
        int prev_ki;
        int prev_hp;
        int ki;
        int hp;
        int mono;
        prev_ki = -1; prev_hp = -1; mono = 1; ki = 0; hp = 0;
        for (i = 0; i < MECH_R118_KK_STEPS; i++) {
            mech_r118_kaioken_cost(MECH_R118_KK_MULT[i], &ki, &hp);
            if (ki < prev_ki || hp < prev_hp) mono = 0;
            prev_ki = ki; prev_hp = hp;
        }
        CHECK(mono && prev_hp == 22 && mech_r118_kaioken_cost(1, NULL, NULL) == 1 &&
              mech_r118_kaioken_cost(999, &ki, &hp) == 100 && mech_r118_kaioken_cost(15, &ki, &hp) == 10,
              "M118_KK_COSTS_MONOTONIC");
    }
    {
        /* applied once on the phase power, never above x100 the costume */
        MechR118Shaggy sh;
        mech_r118_shaggy_reset(&sh);
        sh.pct_idx = 2;
        CHECK(mech_r118_shaggy_total_power(&sh, 1000000LL, 10) == mech_r118_shaggy_power(&sh, 1000000LL) * 10LL,
              "M118_SHAGGY_KK_ONCE_ON_PHASE");
        sh.pct_idx = 4;
        CHECK(mech_r118_shaggy_total_power(&sh, 1000000LL, 100) == 100000000LL, "M118_SHAGGY_KK_X100_COSTUME_CAP");
    }

    printf("%d/%d passed\n", sPass, sPass + sFail);
    return sFail != 0;
}
