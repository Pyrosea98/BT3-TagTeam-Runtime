#include <stdio.h>
#include "ai_r126.h"

static int sPass = 0;
static int sFail = 0;

#define CHECK(c, name) do { \
    if (c) { sPass++; } \
    else { sFail++; printf("FAIL %s (line %d)\n", (name), __LINE__); } \
} while (0)

static AiR126PunishIn make_base_in(int win_kind, int rem_ticks, int dist_u, int step) {
    AiR126PunishIn in;
    ai_r126_zero(&in, (int)sizeof(in));
    in.enabled           = 1;
    in.win_kind          = win_kind;
    in.rem_ticks         = rem_ticks;
    in.dist_q8           = dist_u * 256;
    in.approach_speed_q8 = 512; /* 2 u/tick */
    in.own_ki            = 60000;
    in.own_ki_max        = 100000;
    in.tech_cost         = 40000;
    in.own_hp_pct        = 70;
    in.rival_hp_pct      = 60;
    in.step              = step;
    in.arch              = AI_R126_ARCH_BALANCED;
    return in;
}

/* Simulates 100 diverse opening windows for a given ladder step.
 * Returns total landed punish score; checks invariant: never picks late action. */
static int sim_step_punishes(int step, int *out_late_violations, int *out_attempts) {
    static const int k_win[5]  = { 1, 4, 5, 8, 12 };
    static const int k_rem[5]  = { 24, 30, 18, 10, 14 };
    static const int k_dist[5] = { 32, 25, 8, 7, 14 };
    int i;
    int score;
    int violations;
    int attempts;
    AiR126PunishIn in;
    AiR126PunishOut out;

    score = 0;
    violations = 0;
    attempts = 0;

    for (i = 0; i < 100; i++) {
        in = make_base_in(k_win[i % 5], k_rem[i % 5], k_dist[i % 5], step);
        ai_r126_punish_pick(&in, NULL, (i * 13) % 100, &out);
        if (out.act > 0 && out.act < AI_R126_LEARN_ACTS) {
            attempts++;
            if (out.est_impact_ticks + AI_R126_ACT_TBL[out.act].min_margin > in.rem_ticks) {
                violations++;
            }
            /* Value converted: base_value + confirm bonus */
            score += AI_R126_ACT_TBL[out.act].base_value + (out.confirm ? 15 : 0);
        }
    }
    *out_late_violations = violations;
    *out_attempts = attempts;
    return score;
}

int main(void) {
    int i;

    /* --- 1. Null / disabled / absurd inputs --- */
    {
        AiR126PunishIn in;
        AiR126PunishOut out;
        ai_r126_punish_pick(NULL, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_NONE, "T126_NULL_IN_SAFE");

        in = make_base_in(1, 30, 8, 5);
        in.enabled = 0;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_NONE, "T126_DISABLED_NOOP");

        in = make_base_in(-99, -50, -500, -10);
        in.own_ki = -100;
        in.own_ki_max = -1;
        in.tech_cost = -5;
        ai_r126_punish_pick(&in, NULL, -40, &out);
        CHECK(out.act == AI_R126_ACT_NONE, "T126_NEG_ABSURD_SAFE");

        in = make_base_in(999, 100000, 999999, 99);
        ai_r126_punish_pick(&in, NULL, 999, &out);
        CHECK(out.act == AI_R126_ACT_NONE, "T126_HUGE_ROLL_ABSURD_SAFE");
    }

    /* --- 2. Core rule: NEVER pick an action that cannot arrive in time --- */
    {
        AiR126PunishIn in;
        AiR126PunishOut out;
        /* Close (8u), only 5 ticks left: FAST_HIT needs 4+2=6 -> cannot hit */
        in = make_base_in(8, 5, 8, 5);
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_NONE, "T126_TOO_SHORT_NO_ATTACK");

        /* Close (8u), 6 ticks left: FAST_HIT needs 4+2=6 -> arrives on time */
        in = make_base_in(8, 6, 8, 5);
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_FAST_HIT && out.est_impact_ticks == 4,
              "T126_EXACT_TIGHT_FAST_HIT");

        /* 40u away, 20 ticks left:
         * TECH needs 42+8+4=54 (too late), DASH_HIT needs 7+13+4=24 (too late),
         * KI_BLAST needs 6+10+3=19 <= 20 -> picks KI_BLAST */
        in = make_base_in(1, 20, 40, 5);
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_KI_BLAST && out.est_impact_ticks == 16,
              "T126_FAR_PICKS_ONLY_TIMELY_OPT");

        /* 50u away, 12 ticks left, low ki -> nothing hits -> UTIL_CHARGE */
        in = make_base_in(4, 12, 50, 5);
        in.own_ki = 20000;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_UTIL_CHARGE && out.est_impact_ticks == 0,
              "T126_FALLBACK_UTIL_CHARGE");

        /* 30u away, 10 ticks left, plenty of ki, no tech/ki fits (KI needs 6+8+3=17) -> UTIL_APPROACH */
        in = make_base_in(4, 10, 30, 5);
        in.own_ki = 80000;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_UTIL_APPROACH, "T126_FALLBACK_UTIL_APPROACH");
    }

    /* --- 3. Situational legality: guard, ground, air, back, archetype --- */
    {
        AiR126PunishIn in;
        AiR126PunishOut out;
        /* Guarding rival at 7u, 11 ticks left: GRAB needs 6+3=9 (ok), SMASH needs 9+4=13 (late) */
        in = make_base_in(8, 11, 7, 5);
        in.rival_guarding = 1;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_GRAB, "T126_GUARD_PICKS_GRAB");

        /* Airborne rival: GRAB forbidden -> picks combo/smash instead */
        in = make_base_in(12, 20, 7, 5);
        in.rival_in_air = 1;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act != AI_R126_ACT_GRAB && out.act != AI_R126_ACT_NONE,
              "T126_AIR_NO_GRAB");

        /* Grounded rival at 8u with no ki -> only FAST_HIT or SMASH legal (no grab/combo) */
        in = make_base_in(2, 20, 8, 5);
        in.rival_on_ground = 1;
        in.own_ki = 0;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_SMASH || out.act == AI_R126_ACT_FAST_HIT,
              "T126_GROUND_NO_COMBO_OR_GRAB");

        /* Archetype contrast at 20u, 55 ticks left (a technique takes 42 to start): Zoner picks TECH, Aggro picks DASH_HIT (no tech) */
        in = make_base_in(4, 30, 20, 5);
        in.arch = AI_R126_ARCH_ZONER;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act != AI_R126_ACT_TECH && out.act != AI_R126_ACT_NONE, "T126_NO_TECH_IN_ONE_SECOND");
        in.rem_ticks = 55;
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_TECH, "T126_ZONER_PREFERS_TECH");

        in.arch = AI_R126_ARCH_AGGRO;
        in.tech_cost = 0; /* No super available */
        ai_r126_punish_pick(&in, NULL, 0, &out);
        CHECK(out.act == AI_R126_ACT_DASH_HIT, "T126_AGGRO_PREFERS_DASH_HIT");
    }

    /* --- 4. Recheck before execution --- */
    {
        AiR126PunishIn in;
        AiR126PunishOut plan;
        AiR126PunishOut next;
        AiR126RecheckRes rr;

        in = make_base_in(1, 25, 8, 5);
        ai_r126_punish_pick(&in, NULL, 0, &plan);

        /* Rival started attacking -> CANCEL */
        rr = ai_r126_punish_recheck(&plan, &in, NULL, 0, 1, 0, &next);
        CHECK(rr == AI_R126_RECHECK_CANCEL && next.act == AI_R126_ACT_NONE,
              "T126_RECHECK_CANCEL_ON_RIVAL_ATK");

        /* Self in hitstun -> CANCEL */
        rr = ai_r126_punish_recheck(&plan, &in, NULL, 1, 0, 0, &next);
        CHECK(rr == AI_R126_RECHECK_CANCEL, "T126_RECHECK_CANCEL_ON_HITSTUN");

        /* Still valid -> KEEP */
        rr = ai_r126_punish_recheck(&plan, &in, NULL, 0, 0, 0, &next);
        CHECK(rr == AI_R126_RECHECK_KEEP && next.act == plan.act, "T126_RECHECK_KEEP");

        /* Rival raised guard during delay & distance 7u -> SWITCH to GRAB/SMASH */
        in.rival_guarding = 1;
        in.dist_q8 = 7 * 256;
        in.rem_ticks = 14;
        rr = ai_r126_punish_recheck(&plan, &in, NULL, 0, 0, 0, &next);
        CHECK(rr == AI_R126_RECHECK_SWITCH &&
              (next.act == AI_R126_ACT_GRAB || next.act == AI_R126_ACT_SMASH),
              "T126_RECHECK_SWITCH_ON_GUARD");
    }

    /* --- 5. Dynamic evaluation deadline & classification --- */
    {
        AiR126EvalIn ev;
        CHECK(ai_r126_punish_eval_deadline(4) == 18 &&
              ai_r126_punish_eval_deadline(22) == 36 &&
              ai_r126_punish_eval_deadline(100) == AI_R126_EVAL_MAX_TICKS,
              "T126_EVAL_DEADLINE_DYNAMIC");

        ai_r126_zero(&ev, (int)sizeof(ev));
        ev.act = AI_R126_ACT_TECH;
        ev.est_impact_ticks = 22; /* deadline = 36, 50 for a technique */
        ev.elapsed_ticks = 30;
        ev.self_actor = 0;
        ev.last_attacker_actor = 2; /* Ally hit, not us yet */
        ev.rival_hp_lost = 4000;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_PENDING, "T126_EVAL_ALLY_WAIT_UNTIL_DEADLINE");

        ev.elapsed_ticks = 49;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_PENDING, "T126_EVAL_TECH_LONGER_GRACE");
        ev.elapsed_ticks = 50;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_ALLY_HIT, "T126_EVAL_ALLY_NOT_OWN");

        ev.last_attacker_actor = 0;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_OWN_HIT, "T126_EVAL_OWN_HIT");

        ev.rival_hp_lost = 0;
        ev.self_hitstun = 1;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_INTERRUPTED, "T126_EVAL_INTERRUPTED");

        ev.self_hitstun = 0;
        ev.rival_evaded = 1;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_EVADED, "T126_EVAL_EVADED");

        ev.rival_evaded = 0;
        ev.rival_blocked = 1;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_BLOCKED, "T126_EVAL_BLOCKED");

        ev.rival_blocked = 0;
        ev.dist_q8 = 30000; /* > 17920 + 512 */
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_OUT_OF_RANGE, "T126_EVAL_OUT_OF_RANGE");

        ev.dist_q8 = 4000;
        ev.rival_recovered = 1;
        CHECK(ai_r126_punish_eval(&ev) == AI_R126_EVAL_LATE, "T126_EVAL_LATE");
    }

    /* --- 6. Learning per (window, action) with min samples, bounds & isolation --- */
    {
        AiR126PunishLearn ln;
        ai_r126_learn_reset(&ln);
        /* 5 failures (< 6 min samples): weight still returns neutral 256 */
        for (i = 0; i < 5; i++) {
            ai_r126_learn_update(&ln, 12, AI_R126_ACT_LONG_COMBO, AI_R126_EVAL_LATE);
        }
        CHECK(ai_r126_learn_get_q8(&ln, 12, AI_R126_ACT_LONG_COMBO) == 256,
              "T126_LEARN_MIN_SAMPLES_GATE");

        /* 6th failure activates weight; window 13 remains untouched (no slot-6 collapse) */
        ai_r126_learn_update(&ln, 12, AI_R126_ACT_LONG_COMBO, AI_R126_EVAL_LATE);
        CHECK(ai_r126_learn_get_q8(&ln, 12, AI_R126_ACT_LONG_COMBO) < 256 &&
              ai_r126_learn_get_q8(&ln, 13, AI_R126_ACT_LONG_COMBO) == 256,
              "T126_LEARN_SEPARATE_WINDOWS");

        /* Ally hit never alters weight or samples */
        int w_before = (int)ln.weight_q8[12][AI_R126_ACT_LONG_COMBO];
        int s_before = (int)ln.samples[12][AI_R126_ACT_LONG_COMBO];
        ai_r126_learn_update(&ln, 12, AI_R126_ACT_LONG_COMBO, AI_R126_EVAL_ALLY_HIT);
        CHECK((int)ln.weight_q8[12][AI_R126_ACT_LONG_COMBO] == w_before &&
              (int)ln.samples[12][AI_R126_ACT_LONG_COMBO] == s_before,
              "T126_LEARN_IGNORES_ALLY_HIT");

        /* Saturation bounds [128..384] */
        for (i = 0; i < 40; i++) {
            ai_r126_learn_update(&ln, 12, AI_R126_ACT_LONG_COMBO, AI_R126_EVAL_LATE);
            ai_r126_learn_update(&ln, 5, AI_R126_ACT_TECH, AI_R126_EVAL_OWN_HIT);
        }
        CHECK(ai_r126_learn_get_q8(&ln, 12, AI_R126_ACT_LONG_COMBO) == AI_R126_W_MIN_Q8 &&
              ai_r126_learn_get_q8(&ln, 5, AI_R126_ACT_TECH) == AI_R126_W_MAX_Q8,
              "T126_LEARN_BOUNDS");
    }

    /* --- 7. Determinism & Ladder simulation (Step 5 > Step 3 > Step 1, 0 late picks) --- */
    {
        int v1, v3, v5;
        int a1, a3, a5;
        int sc1, sc3, sc5, sc5_repeat;
        sc1        = sim_step_punishes(1, &v1, &a1);
        sc3        = sim_step_punishes(3, &v3, &a3);
        sc5        = sim_step_punishes(5, &v5, &a5);
        sc5_repeat = sim_step_punishes(5, &v5, &a5);
        CHECK(v1 == 0 && v3 == 0 && v5 == 0, "T126_SIM_ZERO_LATE_VIOLATIONS");
        CHECK(sc5 > sc3 && sc3 > sc1 && a5 > a3 && a3 > a1, "T126_SIM_STEP_MONOTONIC");
        CHECK(sc5 == sc5_repeat, "T126_DETERMINISM");
    }

    /* --- 8. Part B: Integer Paired SPRT --- */
    {
        AiR126Sprt sp;
        /* Real dataset check: n=1618, sum_d=-7239, sum_d2=84834591 -> var=52444, REJECT */
        ai_r126_sprt_init(&sp, 30, 40, 40, 2000, 768, -399);
        sp.n      = 1618;
        sp.sum_d  = -7239LL;
        sp.sum_d2 = 84834591LL;
        CHECK(ai_r126_sprt_var(&sp) == 52444LL &&
              ai_r126_sprt_verdict(&sp) == AI_R126_SPRT_REJECT,
              "T126_SPRT_REAL_DATA_REJECT");

        /* Burn-in respected: n=39 stays CONTINUE even with strong positive diffs */
        ai_r126_sprt_init(&sp, 30, 40, 40, 400, 768, -399);
        for (i = 0; i < 39; i++) ai_r126_sprt_add(&sp, (i & 1) ? 120 : 0);
        CHECK(ai_r126_sprt_verdict(&sp) == AI_R126_SPRT_CONTINUE, "T126_SPRT_MIN_N_GATE");

        /* At n=40 with mean +60 vs delta 30 -> ACCEPT */
        ai_r126_sprt_add(&sp, 120);
        CHECK(ai_r126_sprt_verdict(&sp) == AI_R126_SPRT_ACCEPT, "T126_SPRT_ACCEPT_CLEAR_GAIN");

        /* Exact midpoint (+15 with delta=30) -> LLR=0 -> INCONCLUSIVE at max_n */
        ai_r126_sprt_init(&sp, 30, 40, 40, 120, 768, -399);
        for (i = 0; i < 120; i++) ai_r126_sprt_add(&sp, (i & 1) ? 45 : -15);
        CHECK(ai_r126_sprt_llr_q8(&sp) == 0 &&
              ai_r126_sprt_verdict(&sp) == AI_R126_SPRT_INCONCLUSIVE,
              "T126_SPRT_INCONCLUSIVE_CAP");

        /* Extreme absurd inputs clamped safely without int64 overflow */
        ai_r126_sprt_init(&sp, 30, 40, 40, 400, 768, -399);
        for (i = 0; i < 40; i++) ai_r126_sprt_add(&sp, 1000000000);
        CHECK(ai_r126_sprt_verdict(&sp) == AI_R126_SPRT_ACCEPT, "T126_SPRT_EXTREME_CLAMP");
    }

    printf("%d/%d passed\n", sPass, sPass + sFail);
    return (sFail != 0) ? 1 : 0;
}

