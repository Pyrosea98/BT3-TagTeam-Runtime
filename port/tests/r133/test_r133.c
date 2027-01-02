#include <assert.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>

#include "ai_r133_tactics.h"
#include "ai_r133_resource.h"
#include "ai_r133_knockdown.h"
#include "ai_r133_context.h"
#include "ai_r133_trial.h"

static uint32_t rng_next(uint32_t *s) {
    uint32_t x = (*s == 0u) ? 0x133C0DE1u : *s;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    *s = x;
    return x;
}

static int rng_gauss_208(uint32_t *s) {
    int i;
    int sum = 0;
    for (i = 0; i < 12; i++) sum += (int)(rng_next(s) % 209u);
    return sum - 1248;
}

/* Static large structs (32-bit stack safe) */
static AiR133CtxModel g_cm_a, g_cm_b;
static AiR133CtxDelta g_cd[4], g_cacc1, g_cacc2;

static void test_133a_every_rule_activatable(void) {
    AiR133TacCfg cfg = ai_r133_tac_cfg_default();
    int i;

    for (i = 0; i < AI_R133_RULE_COUNT; i++) {
        const AiR133Rule *r = &AI_R133_RULES[i];
        AiR133TacIn in;
        AiR133Act act = AI_R133_ACT_NONE;
        int dmin = ai_r133_sz_to_bt3((int)r->sz_dist_min, cfg.dist_mul_q8);
        int dmax = ai_r133_sz_to_bt3((int)r->sz_dist_max, cfg.dist_mul_q8);
        ai_r133_zero(&in, (int)sizeof(in));

        in.rival_flags  = r->req_rival;
        in.self_flags   = r->req_self;
        in.caps         = r->req_caps;
        in.dist_bt3     = (r->sz_dist_max > 0u) ? ((dmin + dmax) / 2) : (dmin + 5);
        in.ki_pct       = ((int)r->min_ki_pct + (int)r->max_ki_pct) / 2;
        in.own_hp_pct   = ((int)r->min_own_hp + (int)r->max_own_hp) / 2;
        in.rival_hp_pct = (int)r->max_riv_hp;
        in.stock        = (int)r->min_stock;
        in.diff         = 5;
        assert(ai_r133_rule_matches(r, &cfg, &in, &act) == 1 && act != AI_R133_ACT_NONE);
    }
    puts("PASS 133a: all 47 rules (P, D, F, R1, R6, T1-T5) have valid activating states");
}

static void test_133b_100k_random_legality_and_caps(void) {
    AiR133TacState st;
    AiR133TacCfg cfg = ai_r133_tac_cfg_default();
    uint32_t rng = 0x1330BEEFu;
    int i;

    ai_r133_tac_reset(&st);
    for (i = 0; i < 100000; i++) {
        AiR133TacIn in;
        AiR133TacOut out;
        uint32_t r = rng_next(&rng);
        ai_r133_zero(&in, (int)sizeof(in));
        in.rival_flags  = r & 0x3FFFFu;
        in.self_flags   = (r >> 18) & 0x7Fu;
        in.caps         = (rng_next(&rng)) & 0x3Fu;
        in.dist_bt3     = (int)(rng_next(&rng) % 120u);
        in.ki_pct       = (int)(rng_next(&rng) % 101u);
        in.own_hp_pct   = (int)(rng_next(&rng) % 101u);
        in.rival_hp_pct = (int)(rng_next(&rng) % 101u);
        in.stock        = (int)(rng_next(&rng) % 6u);
        in.diff         = 1 + (int)(rng_next(&rng) % 5u);
        in.rival_id     = (int)(r & 3u);

        ai_r133_tac_tick(&st, &in);
        st.seq_active = 0; /* Isolate rule selection check */
        st.opp_owner = 0;
        out = ai_r133_tac_select(&st, &cfg, &in, NULL, NULL, rng_next(&rng), rng_next(&rng));
        if (out.act != AI_R133_ACT_NONE) {
            const AiR133Rule *rl = &AI_R133_RULES[out.rule_id];
            int dmin = ai_r133_sz_to_bt3((int)rl->sz_dist_min, cfg.dist_mul_q8);
            int dmax = ai_r133_sz_to_bt3((int)rl->sz_dist_max, cfg.dist_mul_q8);
            assert(in.ki_pct >= (int)rl->min_ki_pct && in.ki_pct <= (int)rl->max_ki_pct);
            assert(in.stock >= (int)rl->min_stock);
            if (rl->sz_dist_min > 0u) assert(in.dist_bt3 >= dmin);
            if (rl->sz_dist_max > 0u) assert(in.dist_bt3 <= dmax);
            if (out.act == AI_R133_ACT_Z_BURST_DASH) assert((in.caps & AI_R133_CAP_ZBD) != 0u);
            if ((rl->flags & AI_R133_RF_NO_MULTI) != 0u) {
                assert((in.self_flags & AI_R133_SS_MULTI_THREAT) == 0u);
            }
        }
    }
    puts("PASS 133b: 100k random states respect ki, stock, reach, caps and multi-threat");
}

static void test_133c_feints_complete_and_cancel(void) {
    AiR133TacState st;
    AiR133TacIn in;
    int i;
    int t;

    for (i = 0; i < AI_R133_FEINT_COUNT; i++) {
        ai_r133_tac_reset(&st);
        ai_r133_zero(&in, (int)sizeof(in));
        in.self_flags = AI_R133_SS_FREE;
        in.ki_pct     = 80;
        in.rival_id   = 2;
        st.seq_active    = 1;
        st.seq_rule_id   = 23 + i;
        st.seq_feint_idx = i;
        st.seq_rival_id  = 2;
        for (t = 0; t < 40 && st.seq_active; t++) {
            ai_r133_tac_tick(&st, &in);
        }
        assert(st.seq_active == 0 && t <= 70);
    }
    /* Cancel immediately on rival reaction */
    ai_r133_tac_reset(&st);
    st.seq_active = 1; st.seq_rule_id = 23; st.seq_feint_idx = 0; st.seq_rival_id = 2;
    in.rival_reacted = 1;
    ai_r133_tac_tick(&st, &in);
    assert(st.seq_active == 0 && st.stats[23].cancels == 1u);
    puts("PASS 133c: all 14 feint sequences terminate on time and cancel cleanly");
}

static void test_133d_variety_under_40pct_when_3plus(void) {
    AiR133TacState st;
    AiR133TacCfg cfg = ai_r133_tac_cfg_default();
    AiR133TacIn in;
    uint32_t rng = 0xCAFE1330u;
    int picks[AI_R133_RULE_COUNT];
    int total = 0;
    int i;

    ai_r133_zero(picks, (int)sizeof(picks));
    ai_r133_zero(&in, (int)sizeof(in));
    /* P1 at dist 50 (SZ ~1500), ki 50%: activates rules 1, 2, 3, 4 (4 valid rules) */
    in.rival_flags = AI_R133_RS_SPEC_END;
    in.self_flags  = AI_R133_SS_FREE;
    in.caps        = AI_R133_CAP_ZBD;
    in.dist_bt3    = 50;
    in.ki_pct      = 50;
    in.own_hp_pct  = 80;
    in.rival_hp_pct = 80;
    in.diff        = 5;

    for (i = 0; i < 20000; i++) {
        AiR133TacOut out;
        ai_r133_tac_reset(&st);
        out = ai_r133_tac_select(&st, &cfg, &in, NULL, NULL, rng_next(&rng), 0u);
        assert(out.valid_count >= 3 && out.rule_id >= 0);
        picks[out.rule_id]++;
        total++;
    }
    for (i = 0; i < AI_R133_RULE_COUNT; i++) {
        assert(picks[i] * 100 <= total * 40);
    }
    puts("PASS 133d: no rule exceeds 40% share when 3+ rules are valid");
}

static void test_133e_resource_modes_and_vetoes(void) {
    AiR133ResState st;
    AiR133ResCfg cfg = ai_r133_res_cfg_default();
    AiR133DirIn di;
    AiR133FusionPlan fp;
    uint32_t rng = 0x77771330u;
    int i;
    int last_change = -100;
    AiR133Mode prev;

    /* Absolute vetoes */
    ai_r133_res_zero(&di, (int)sizeof(di));
    di.kind = AI_R133_J_ULTIMATE; di.base_prob = 90; di.wall_between = 1; di.in_range = 1; di.kills_or_open = 1;
    assert(ai_r133_director_adjust(&cfg, &di).prob == 0);
    di.kind = AI_R133_J_TECH_HEAL; di.own_hp_pct = 90; di.base_prob = 80;
    assert(ai_r133_director_adjust(&cfg, &di).prob == 0);

    /* Mode hysteresis under noisy non-urgent inputs: never switches < 30 ticks */
    ai_r133_res_reset(&st);
    prev = st.mode;
    for (i = 0; i < 3000; i++) {
        AiR133ModeIn mi;
        uint32_t r = rng_next(&rng);
        AiR133Mode cur;
        ai_r133_res_zero(&mi, (int)sizeof(mi));
        mi.own_hp_pct      = 45 + (int)(r % 45u);
        mi.rival_hp_pct    = 35 + (int)((r >> 8) % 60u);
        mi.ki_pct          = (int)((r >> 16) % 100u);
        mi.stock           = (int)((r >> 24) % 4u);
        mi.can_max_power   = 1;
        mi.save_for_fusion = (int)(r & 1u);
        mi.own_advantage   = (int)((r >> 1) & 1u);
        cur = ai_r133_mode_tick(&st, &cfg, &mi);
        if (cur != prev) {
            assert((i - last_change) >= cfg.min_mode_ticks);
            last_change = i;
            prev = cur;
        }
    }

    /* T6 fusion saver gives up after fusion_giveup_ticks */
    ai_r133_res_reset(&st);
    for (i = 0; i < cfg.fusion_giveup_ticks; i++) {
        fp = ai_r133_fusion_plan(&st, &cfg, 1, 2, 3, 2, 70, 0);
    }
    assert(st.fusion_gave_up == 1 && fp.allow_transform == 1);
    assert(ai_r133_counter_budget(5, 10, 80, 0, 20) == 0);
    puts("PASS 133e: resource vetoes, mode hysteresis (<=1/s), T6 timeout and J9 pass");
}

static void test_133f_knockdown_timing_and_variety(void) {
    AiR133KdState st;
    AiR133KdCfg cfg = ai_r133_kd_cfg_default();
    uint32_t rng = 0xABCD1330u;
    int i;

    ai_r133_kd_reset(&st);
    for (i = 0; i < 5000; i++) {
        AiR133KdIn in;
        AiR133KdOpt o;
        uint32_t r = rng_next(&rng);
        in.ground_ticks_left = (int)(r % 45u);
        in.dist_bt3          = (int)((r >> 6) % 80u);
        in.ki_pct            = (int)((r >> 13) % 101u);
        in.stock             = (int)((r >> 20) % 5u);
        in.own_hp_pct        = 1 + (int)(rng_next(&rng) % 100u);
        in.rival_hp_pct      = 1 + (int)(rng_next(&rng) % 100u);
        in.in_max_power      = (int)(r & 1u);
        in.wall_between      = (int)((r >> 1) & 1u);
        in.near_stage_edge   = (int)((r >> 2) & 1u);
        in.other_rival_near  = (int)((r >> 3) & 1u);
        in.has_special_reach = (int)((r >> 4) & 1u);
        in.has_buff_tech     = (int)((r >> 5) & 1u);
        in.can_max_power     = 1;
        in.can_tag_ally      = 1;

        o = ai_r133_kd_pick(&st, &cfg, &in, rng_next(&rng));
        assert(cfg.safe_after[o] || cfg.dur_ticks[o] <= in.ground_ticks_left);
    }
    puts("PASS 133f: 5k knockdown picks never start an unsafe action past wakeup");
}

static void test_133g_context_bounds_and_order_independent_merge(void) {
    uint32_t rng = 0x42421330u;
    int i;
    const unsigned char *pa;
    const unsigned char *pb;

    ai_r133_ctx_model_reset(&g_cm_a);
    ai_r133_ctx_model_reset(&g_cm_b);
    for (i = 0; i < 4; i++) ai_r133_ctx_delta_reset(&g_cd[i], 1u, (uint32_t)(i + 1));

    for (i = 0; i < 800; i++) {
        AiR133CtxKey k;
        int w = i & 3;
        int rid = (int)(rng_next(&rng) % AI_R133_RULE_COUNT);
        int rew = (int)(rng_next(&rng) % 641u) - 320;
        k.arch      = (int)(rng_next(&rng) % 4u);
        k.rstate    = (int)(rng_next(&rng) % 6u);
        k.dist_band = (int)(rng_next(&rng) % 3u);
        k.ki_band   = (int)(rng_next(&rng) % 3u);
        k.hp_band   = (int)(rng_next(&rng) % 3u);
        k.habit     = (int)(rng_next(&rng) % 4u);
        k.chara_id  = (int)(rng_next(&rng) % 40u);
        assert(ai_r133_ctx_delta_add(&g_cd[w], &g_cm_a, rid, &k, rew) == 1);
    }

    ai_r133_ctx_delta_reset(&g_cacc1, 1u, 0u);
    assert(ai_r133_ctx_delta_merge(&g_cacc1, &g_cd[0]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc1, &g_cd[1]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc1, &g_cd[2]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc1, &g_cd[3]) == 1);

    ai_r133_ctx_delta_reset(&g_cacc2, 1u, 0u);
    assert(ai_r133_ctx_delta_merge(&g_cacc2, &g_cd[3]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc2, &g_cd[1]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc2, &g_cd[2]) == 1);
    assert(ai_r133_ctx_delta_merge(&g_cacc2, &g_cd[0]) == 1);

    assert(ai_r133_ctx_apply(&g_cm_a, &g_cacc1, 128) == 1);
    assert(ai_r133_ctx_apply(&g_cm_b, &g_cacc2, 128) == 1);

    pa = (const unsigned char *)&g_cm_a;
    pb = (const unsigned char *)&g_cm_b;
    for (i = 0; i < (int)sizeof(AiR133CtxModel); i++) assert(pa[i] == pb[i]);

    /* Verify strict +/-10 clamp even at saturated extremes */
    g_cm_a.feat[0][0].n = 200u; g_cm_a.feat[0][0].m16 = 5120;
    g_cm_a.chara[0][0].n = 200u; g_cm_a.chara[0][0].m16 = 5120;
    {
        AiR133CtxKey k = { 0, 0, 0, 0, 0, 0, 0 };
        int d = ai_r133_ctx_predict(&g_cm_a, 0, &k);
        assert(d >= -10 && d <= 10);
    }
    /* the direct learning: what helps goes up, what hurts goes down, the character on top of its kind */
    ai_r133_ctx_model_reset(&g_cm_b);
    {
        AiR133CtxKey k = { 1, 2, 1, 2, 2, 0, 7 };
        for (i = 0; i < 200; i++) { ai_r133_ctx_learn(&g_cm_b, 5, &k, 120); ai_r133_ctx_learn(&g_cm_b, 6, &k, -120); }
        assert(ai_r133_ctx_predict(&g_cm_b, 5, &k) >= 8 && ai_r133_ctx_predict(&g_cm_b, 6, &k) <= -8 && ai_r133_ctx_predict(&g_cm_b, 7, &k) == 0);
    }
    puts("PASS 133g: context delta bounded +/-10 and 4-diary merge bit-identical");
}

static void test_133h_trial_5block_null_false_positives(void) {
    AiR133TrCfg cfg = ai_r133_tr_cfg_default();
    uint32_t rng = 0x51511330u;
    int i;
    int fwer_hits = 0;

    for (i = 0; i < 60; i++) {
        AiR133Trial tr;
        int b;
        int any_acc = 0;
        ai_r133_tr_reset(&tr);
        for (b = 0; b < 5 * cfg.max_pairs; b++) {
            int blk = b / cfg.max_pairs;
            if (tr.blocks[blk].verdict != AI_R133_TR_CONTINUE) continue;
            if (ai_r133_tr_add_block_pair(&tr, &cfg, blk, rng_gauss_208(&rng), 0) == AI_R133_TR_ACCEPT) {
                any_acc = 1;
            }
        }
        if (any_acc) fwer_hits++;
    }
    /* Family-wise error rate across 5 null blocks stays low */
    assert(fwer_hits <= 6);
    assert(ai_r133_tr_fixed_n_estimate(30, 208, 5) > 450 &&
           ai_r133_tr_fixed_n_estimate(60, 208, 5) < 140);
    printf("PASS 133h: 5-block null FWER=%d/60 (Bonferroni SPRT)\n", fwer_hits);
}

static void test_133i_edge_cases_null_intmax_intmin(void) {
    AiR133TacState ts;
    AiR133TacCfg tc = ai_r133_tac_cfg_default();
    AiR133TacIn ti;
    AiR133ResState rs;
    AiR133DirIn di;
    AiR133KdState ks;
    AiR133KdIn ki;
    AiR133CtxKey ck = { INT_MIN, INT_MAX, -1, 99, -5, 99, INT_MAX };

    ai_r133_tac_reset(&ts);
    ai_r133_zero(&ti, (int)sizeof(ti));
    ti.dist_bt3 = INT_MAX; ti.ki_pct = INT_MIN; ti.own_hp_pct = INT_MAX; ti.diff = INT_MIN;
    assert(ai_r133_tac_select(NULL, NULL, NULL, NULL, NULL, 0u, 0u).act == AI_R133_ACT_NONE);
    assert(ai_r133_tac_select(&ts, &tc, &ti, NULL, NULL, 0xFFFFFFFFu, 0xFFFFFFFFu).act == AI_R133_ACT_NONE);

    ai_r133_res_reset(&rs);
    ai_r133_res_zero(&di, (int)sizeof(di));
    di.base_prob = INT_MAX; di.dist_bt3 = INT_MIN; di.stock = INT_MAX;
    assert(ai_r133_director_adjust(NULL, NULL).prob == 0);
    assert(ai_r133_director_adjust(NULL, &di).prob <= 100);

    ai_r133_kd_reset(&ks);
    ai_r133_zero(&ki, (int)sizeof(ki));
    ki.ground_ticks_left = INT_MIN; ki.dist_bt3 = INT_MAX; ki.ki_pct = INT_MIN;
    assert(ai_r133_kd_pick(&ks, NULL, &ki, 0u) == AI_R133_KD_WAIT_WAKEUP);

    assert(ai_r133_ctx_predict(NULL, -1, NULL) == 0);
    assert(ai_r133_ctx_predict(&g_cm_a, 0, &ck) >= -10 && ai_r133_ctx_predict(&g_cm_a, 0, &ck) <= 10);
    assert(ai_r133_tr_add_block_pair(NULL, NULL, INT_MAX, INT_MIN, INT_MAX) == AI_R133_TR_REJECT);
    puts("PASS 133i: INT_MAX, INT_MIN, NULL pointers and empty tables safe");
}

int main(void) {
    test_133a_every_rule_activatable();
    test_133b_100k_random_legality_and_caps();
    test_133c_feints_complete_and_cancel();
    test_133d_variety_under_40pct_when_3plus();
    test_133e_resource_modes_and_vetoes();
    test_133f_knockdown_timing_and_variety();
    test_133g_context_bounds_and_order_independent_merge();
    test_133h_trial_5block_null_false_positives();
    test_133i_edge_cases_null_intmax_intmin();
    puts("ALL 133 TESTS PASS");
    return 0;
}
