/* Round 111: the ladder calibrated (ai_r111.h). Neon's tests adapted (CHECK instead of assert) plus ours. */
#include <stdio.h>
#include "ai_r110.h"
#include "ai_r111.h"

static int sPass, sFail;
#define CHECK(c, name) do { if (c) sPass++; else { sFail++; printf("FAIL %s (line %d)\n", name, __LINE__); } } while (0)

int main(void) {
    int p, ok, s, b, prev, op_a, poke, tech;
    AiR111OpenState os;
    AiR111HitWin hw;

    ok = 1;
    for (p = 1; p <= 99; p++) ok &= ai_r111_logit_q8_to_pct(ai_r111_pct_to_logit_q8(p)) == p;
    CHECK(ok, "T111_LOGIT_ROUNDTRIP");
    CHECK(ai_r111_mul_q8_to_ln_q8(256) == 0 && ai_r111_mul_q8_to_ln_q8(512) == 177 && ai_r111_mul_q8_to_ln_q8(1024) == 355
          && ai_r111_mul_q8_to_ln_q8(128) == -177, "T111_LN_TABLE");

    /* Defence: without reading it is exactly the r110 value; reading only adds, up to the step's reading cap */
    CHECK(ai_r111_defense_read(85, 256, 256, 90) == 85 && ai_r111_defense_read(60, 256, 256, 90) == 60, "T111_NO_READ_UNCHANGED");
    CHECK(ai_r111_defense_read(85, 512, 256, 90) == 90 && ai_r111_defense_read(85, 1024, 256, 97) == 96, "T111_READ_TO_CAP");
    CHECK(ai_r111_defense_read(60, 512, 256, 90) == 75, "T111_READ_X2_FROM_60");
    CHECK(ai_r111_defense_read(60, 1024, 256, 90) == 86, "T111_READ_X4_FROM_60");
    CHECK(ai_r111_defense_read(70, 256, 384, 90) > 70 && ai_r111_defense_read(70, 256, 384, 90) < ai_r111_defense_read(70, 384, 256, 90), "T111_OBSTRUCT_DAMPED");
    CHECK(ai_r111_defense_read(100, 1024, 384, 90) == 100 && ai_r111_defense_read(95, 512, 256, 90) == 95, "T111_NEVER_LOWERS");
    ok = 1;
    for (s = 60; s <= 85; s++) { prev = ai_r111_defense_read(s, 256, 256, 90); for (b = 288; b <= 1280; b += 64) { int v = ai_r111_defense_read(s, b, 256, 90); ok &= v >= prev && v <= 90; prev = v; } }
    CHECK(ok, "T111_READ_MONOTONE");
    CHECK(ai_r111_read_cap(1) == 100 && ai_r111_read_cap(4) == 90 && ai_r111_read_cap(5) == 97, "T111_READ_CAPS");

    /* Step capped by the difficulty band; reflex floors */
    CHECK(ai_r111_max_step(0) == 1 && ai_r111_max_step(2) == 3 && ai_r111_max_step(4) == 5 && ai_r111_max_step(9) == 5, "T111_MAX_STEP");
    { /* round 126b: from the human delay of each difficulty to the final one, every step is faster than the one below */
      static const int lo[5] = { 20, 16, 11, 7, 6 }, hi[5] = { 34, 28, 14, 9, 8 };
      int s, f, ok = 1, t[6][2], u[6][2];
      for (s = 1; s <= 5; s++) for (f = 0; f < 2; f++) { AiR110Lv L = ai_r110_level(s); int a = lo[s - 1], b = hi[s - 1], fl = ai_r111_react_floor(s, f == 0);
        if (s > 1) { int r = ai_r110_resolve_delay(a, &L, f ? AI_R110_REACT_Z_COUNTER : AI_R110_REACT_MELEE_GUARD); if (r < a) a = r; if (a < fl) a = fl;
          r = ai_r110_resolve_delay(b, &L, f ? AI_R110_REACT_Z_COUNTER : AI_R110_REACT_MELEE_GUARD); if (r < b) b = r; if (b < fl) b = fl; }
        t[s][f] = a; u[s][f] = b; printf("  step %d %s: %d..%d ticks\n", s, f ? "general" : "defence", a, b);
        if (s > 1 && u[s][f] >= t[s - 1][f]) ok = 0; }
      CHECK(ok, "T126B_REFLEXES_IN_ORDER"); }
    CHECK(ai_r111_react_floor(1, 1) == 0 && ai_r111_react_floor(2, 1) == 8 && ai_r111_react_floor(3, 1) == 6 && ai_r111_react_floor(3, 0) == 7 && ai_r111_react_floor(4, 1) == 4 && ai_r111_react_floor(4, 0) == 5
          && ai_r111_react_floor(5, 1) == 3 && ai_r111_react_floor(5, 0) == 4, "T111_REACT_FLOOR");

    /* Openings: one emission per combo, stable hash, single pokes, specials */
    ai_r111_open_reset(&os);
    ok = ai_r111_on_rival_action(&os, 0x2B, 8, 1, 100u) == 8;
    ok &= ai_r111_on_rival_action(&os, 0x2B, 8, 1, 101u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x00, -1, 0, 110u) == -1;
    CHECK(ok, "T111_OPEN_GRAB");
    ok = ai_r111_on_rival_action(&os, 0x44, -1, 1, 150u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x44, -1, 1, 152u) == -1;
    op_a = ai_r111_on_rival_action(&os, 0x45, -1, 1, 156u);
    ok &= op_a >= 0 && op_a <= 7;
    ok &= ai_r111_on_rival_action(&os, 0x46, -1, 1, 162u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x47, -1, 1, 168u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x48, -1, 1, 174u) == -1;
    CHECK(ok, "T111_OPEN_COMBO_ONCE");
    ok = ai_r111_on_rival_action(&os, 0x00, -1, 0, 195u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x44, -1, 1, 210u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x45, -1, 1, 214u) == op_a;
    CHECK(ok, "T111_OPEN_SAME_HASH");
    ok = ai_r111_on_rival_action(&os, 0x00, -1, 0, 240u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x44, -1, 1, 250u) == -1;
    ok &= ai_r111_on_rival_action(&os, 0x00, -1, 0, 255u) == -1;
    poke = ai_r111_on_rival_action(&os, 0x00, -1, 0, 265u);
    ok &= poke >= 0 && poke <= 7;
    ok &= ai_r111_on_rival_action(&os, 0x00, -1, 0, 266u) == -1;
    CHECK(ok, "T111_OPEN_POKE");
    tech = ai_r111_on_rival_action(&os, 0x106, 10 + (0x106 & 3), 1, 300u);
    CHECK(tech == 12, "T111_OPEN_TECHNIQUE");

    /* Hit attribution in teams */
    ai_r111_hitwin_start(&hw, 0, 3, 100000, 100u, 40u);
    ok = ai_r111_hitwin_sample(&hw, 92000, 2, 110u, 1) == -1;
    ok &= ai_r111_hitwin_sample(&hw, 92000, 2, 140u, 1) == 0;
    CHECK(ok && hw.own_dmg == 0 && hw.other_dmg == 8000, "T111_HIT_ALLY_ONLY");
    ai_r111_hitwin_start(&hw, 0, 3, 100000, 200u, 40u);
    CHECK(ai_r111_hitwin_sample(&hw, 97000, 0, 205u, 1) == 1 && hw.own_dmg == 3000 && hw.active == 0u && hw.action_slot == 3, "T111_HIT_OWN");

    /* Plan of 10 s + event stance */
    CHECK(ai_r111_combine_stance_plan_q8(1, 0, 0, AI_R111_INTENT_DEFENSE) == 294, "T111_PLAN_ONLY");
    CHECK(ai_r111_combine_stance_plan_q8(1, 360, 25, AI_R111_INTENT_MELEE) == 328, "T111_STANCE_WINS");
    CHECK(ai_r111_combine_stance_plan_q8(1, 360, 25, AI_R111_INTENT_DEFENSE) == 344, "T111_NO_STACKING");
    CHECK(ai_r111_combine_stance_plan_q8(2, 0, 0, AI_R111_INTENT_MELEE) == 243 && ai_r111_combine_stance_plan_q8(0, 1000, 5, AI_R111_INTENT_MELEE) == 410, "T111_PLAN_BOUNDS");

    printf("ai_r111: %d/%d passed\n", sPass, sPass + sFail);
    return sFail ? 1 : 0;
}
