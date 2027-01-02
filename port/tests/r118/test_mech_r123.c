/* Round 123: Saitama / Shaggy against the rival (port/include/mech_r123.h). */
#include <stdio.h>
#include "mech_r123.h"

static int g_fail = 0, g_pass = 0;
#define CHECK(c, name) do { if (c) { g_pass++; } else { g_fail++; printf("FAIL %s (line %d)\n", name, __LINE__); } } while (0)

int main(void) {
    MechR123Saitama s;
    int i;
    const long long own = 110000000000LL, riv = 5500000000000LL; /* the test fight: 110B vs 5.5T */

    mech_r123_sai_reset(&s);
    CHECK(mech_r123_sai_effective(&s, own, riv) == riv * 70 / 100, "R123_SAI_FLOOR_70");
    CHECK(mech_r123_sai_effective(&s, own, 100000000LL) == own, "R123_SAI_OWN_WHEN_STRONGER");
    CHECK(mech_r123_sai_effective(&s, own, 0LL) == own, "R123_SAI_NO_RIVAL");
    s.serious = 1;
    CHECK(mech_r123_sai_effective(&s, own, riv) == riv, "R123_SAI_SERIOUS_FLOOR_100");
    s.adapt_pm = 1000;
    CHECK(mech_r123_sai_effective(&s, own, riv) == riv * 150 / 100, "R123_SAI_SERIOUS_TOP_150");
    s.serious = 0;
    CHECK(mech_r123_sai_effective(&s, own, riv) == riv * 110 / 100, "R123_SAI_TOP_110");

    /* adaptation: taken heavy > given heavy > taken light > given light, more at low life, slows near the top */
    {
        MechR123Saitama a, b, c, d, e;
        int ta, tb, tc, td, te;
        mech_r123_sai_reset(&a); mech_r123_sai_reset(&b); mech_r123_sai_reset(&c);
        mech_r123_sai_reset(&d); mech_r123_sai_reset(&e);
        ta = mech_r123_sai_on_hit(&a, 0, 1, 1, 0, 90);
        tb = mech_r123_sai_on_hit(&b, 0, 1, 0, 0, 90);
        tc = mech_r123_sai_on_hit(&c, 0, 0, 1, 0, 90);
        td = mech_r123_sai_on_hit(&d, 0, 0, 0, 0, 90);
        te = mech_r123_sai_on_hit(&e, 0, 1, 1, 0, 30);
        CHECK(ta == 90 && tb == 45 && tc == 35 && td == 15, "R123_SAI_STEPS");
        CHECK(te == 135, "R123_SAI_LOWHP_X1_5");
        a.adapt_pm = 990;
        CHECK(mech_r123_sai_on_hit(&a, 0, 1, 1, 0, 90) == 1 && a.adapt_pm == 991, "R123_SAI_SLOWS_NEAR_TOP");
        for (i = 0; i < 2000; i++) mech_r123_sai_on_hit(&a, 0, 1, 1, 0, 90);
        CHECK(a.adapt_pm == 1000, "R123_SAI_CAPS_1000");
    }
    /* ~15 heavy hits taken carry him from 70 % to over 100 % of the rival (Serious gate) */
    {
        mech_r123_sai_reset(&s);
        for (i = 0; i < 14; i++) mech_r123_sai_on_hit(&s, 0, 1, 1, 0, 90);
        CHECK(mech_r123_sai_can_serious(&s, own, riv, 90) == 0, "R123_SAI_NOT_YET_14");
        mech_r123_sai_on_hit(&s, 0, 1, 1, 0, 90);
        CHECK(mech_r123_sai_can_serious(&s, own, riv, 90) == 1, "R123_SAI_REACHES_RIVAL");
        mech_r123_sai_reset(&s);
        for (i = 0; i < 3; i++) mech_r123_sai_on_hit(&s, 0, 1, 1, 0, 90);
        CHECK(mech_r123_sai_can_serious(&s, own, riv, 90) == 0 && mech_r123_sai_can_serious(&s, own, riv, 60) == 1,
              "R123_SAI_SERIOUS_GATE");
    }
    /* time: one step every 10 s */
    {
        int g = 0;
        mech_r123_sai_reset(&s);
        for (i = 0; i < 299; i++) g += mech_r123_sai_tick(&s, 90);
        CHECK(g == 0 && mech_r123_sai_tick(&s, 90) == 40, "R123_SAI_TIME");
    }
    /* resistance per kind: the first hit in full, then less; caps; Serious caps higher */
    {
        mech_r123_sai_reset(&s);
        mech_r123_sai_on_hit(&s, MECH_R123_KIND_KI, 0, 1, 0, 90);
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_KI) == 1000, "R123_SAI_KI_FIRST_FULL");
        for (i = 0; i < 4; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_KI, 0, 1, 0, 90);
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_KI) == 760, "R123_SAI_KI_FIVE");
        for (i = 0; i < 50; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_KI, 0, 1, 0, 90);
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_KI) == 500, "R123_SAI_KI_CAP");
        s.serious = 1;
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_KI) == 300, "R123_SAI_KI_CAP_SERIOUS");
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_MELEE) == 1000, "R123_SAI_KINDS_APART");
        /* supers count per technique, not per hit */
        mech_r123_sai_reset(&s);
        mech_r123_sai_on_hit(&s, MECH_R123_KIND_SUPER, 1, 1, 1, 90);
        for (i = 0; i < 10; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_SUPER, 1, 1, 0, 90);
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_SUPER) == 1000, "R123_SAI_SUPER_PER_TECH");
        mech_r123_sai_on_hit(&s, MECH_R123_KIND_SUPER, 1, 1, 1, 90);
        CHECK(mech_r123_sai_taken_pm(&s, MECH_R123_KIND_SUPER) == 900, "R123_SAI_SUPER_SECOND");
    }
    /* scale: kind x technique, never below 15 % */
    CHECK(mech_r123_sai_scale_hit(10000, 500, 128) == 2500, "R123_SAI_SCALE");
    CHECK(mech_r123_sai_scale_hit(10000, 300, 64) == 1500, "R123_SAI_SCALE_FLOOR");
    CHECK(mech_r123_sai_scale_hit(10000, 1000, 256) == 10000, "R123_SAI_SCALE_FULL");
    /* swat */
    {
        mech_r123_sai_reset(&s);
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_KI, 0) == 0, "R123_SAI_SWAT_NONE");
        for (i = 0; i < 5; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_KI, 0, 1, 0, 90);
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_KI, 0) == 20, "R123_SAI_SWAT_KI");
        for (i = 0; i < 50; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_KI, 0, 1, 0, 90);
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_KI, 0) == 40, "R123_SAI_SWAT_KI_CAP");
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_MELEE, 0) == 0, "R123_SAI_SWAT_NOT_MELEE");
        for (i = 0; i < 3; i++) mech_r123_sai_on_hit(&s, MECH_R123_KIND_SUPER, 1, 1, 1, 90);
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_SUPER, 0) == 0, "R123_SAI_SWAT_SUPER_NORMAL_NO");
        s.serious = 1;
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_SUPER, 0) == 20 && mech_r123_sai_swat_pct(&s, MECH_R123_KIND_SUPER, 1) == 0,
              "R123_SAI_SWAT_SUPER_SERIOUS_NOT_ULT");
        CHECK(mech_r123_sai_swat_pct(&s, MECH_R123_KIND_KI, 0) == 60, "R123_SAI_SWAT_KI_SERIOUS");
    }
    CHECK(mech_r123_vs_rival_pct(riv * 7 / 10, riv) == 70 && mech_r123_vs_rival_pct(riv * 20, riv) == 999 &&
          mech_r123_vs_rival_pct(150, 100) == 150, "R123_VS_RIVAL_PCT");
    /* escalation: +20 % of the same rival */
    CHECK(mech_r123_escalated(1000LL, 1200LL) == 1 && mech_r123_escalated(1000LL, 1199LL) == 0 &&
          mech_r123_escalated(0LL, 5000LL) == 0 && mech_r123_escalated(5500000000000LL, 11000000000000LL) == 1,
          "R123_ESCALATED");
    {
        mech_r123_sai_reset(&s);
        CHECK(mech_r123_sai_grow(&s, MECH_R123_SAI_ESCALATE_PM, 90) == 150, "R123_SAI_ESCALATE_SPIKE");
    }
    /* Shaggy floors */
    {
        MechR118Shaggy sh;
        mech_r118_shaggy_reset(&sh);
        CHECK(mech_r123_shaggy_effective(&sh, own, riv) == own, "R123_SHAGGY_1PCT_OWN");
        sh.pct_idx = 1;
        CHECK(mech_r123_shaggy_effective(&sh, own, riv) == riv / 2, "R123_SHAGGY_3PCT_HALF");
        sh.pct_idx = 4;
        CHECK(mech_r123_shaggy_effective(&sh, own, riv) == riv * 2, "R123_SHAGGY_100PCT_X2");
        CHECK(mech_r123_shaggy_effective(&sh, own, 1000LL) == mech_r118_shaggy_power(&sh, own), "R123_SHAGGY_OWN_WHEN_STRONGER");
    }
    printf("%d passed, %d failed\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
