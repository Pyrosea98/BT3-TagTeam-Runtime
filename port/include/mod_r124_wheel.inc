/* Round 124: the adaptation wheel (mech_r124_wheel.h; design and first code by Neon). Included at the end of
   mod_exhaustion_native.inc, after mod_r120_saitama_shaggy.inc; the state (sR124W) and the forward declarations are
   at the top of mod_exhaustion_native.inc.
   - Saitama (825/826): the wheel's fill is his adaptation (adapt_pm), grown linearly here (r124_sai_lin: each turn
     makes the next one 25 % slower); a full wheel turns, heals and starts his adaptation again from 0 one step
     higher on his staircase against the rival (r124_sai_pct).
   - Gomah: his stacks fill it (50 for the first turn, 100 for the second...). His old 50-stack flash and sound give
     way to the wheel's.
   - Hildegarn: his old adaptation (r124_hilde_hit) with the wheel: a permanent 6 % per turn, cracked by heavy hits.
   - Shaggy: the dial (an event per phase). Moro / Broly / Ego: a pulse per quarter of their bar.
   Off in netplay and replays and with the option "mech_wheel" off (the old rules then, unchanged). */

static int sR125BaseMax[EXH_N], sR125Chara[EXH_N], sR125Logged[EXH_N]; /* round 125: r125_tick */
static int r149_hud_wheel(int i, int chara, int *o);
static int r124_on(void) { return !Port_NetActive() && !BattleReplay_IsActive() && Port_Setting("mech_wheel", 1); }

static void r124_reset(int i) {
    if (i < 0 || i >= EXH_N) return;
    mech_r124_wheel_reset(&sR124W[i], MECH_R124_KIND_NONE);
    sR125Chara[i] = 0; sR125BaseMax[i] = 0; sR125Logged[i] = 0;
}

static int r124_kind_of(int chara) {
    if (r120_is_saitama(chara)) return r120_on() ? MECH_R124_KIND_SAITAMA : 0;
    if (r120_is_shaggy(chara)) return r120_on() ? MECH_R124_KIND_SHAGGY : 0;
    if (gomah_is_chara(chara) && gomah_on()) return MECH_R124_KIND_GOMAH;
    if (hilde_is_chara(chara)) return MECH_R124_KIND_HILDEGARN;
    if (moro_is_chara(chara)) return MECH_R124_KIND_MORO;
    if (broly_tier(chara) > 0) return MECH_R124_KIND_BROLY;
    if (ue_is_chara(chara)) return MECH_R124_KIND_EGO;
    return 0;
}

/* The wheel of the actor for this kind (a new kind, e.g. after a tag: a fresh wheel). */
static MechR124Wheel *r124_wheel(int i, int kind) {
    MechR124Wheel *w;
    if (i < 0 || i >= EXH_N) return NULL;
    w = &sR124W[i];
    if (w->kind != kind) {
        mech_r124_wheel_reset(w, kind);
        if (kind == MECH_R124_KIND_GOMAH) w->prev_src = sGomahAdapt[i];
    }
    return w;
}

/* Saitama: his power against the rival in % (the staircase of his turns, his adaptation as the fill). */
static int r124_sai_pct(int i, int serious) {
    MechR124Wheel tmp;
    if (i < 0 || i >= EXH_N) return 100;
    tmp = sR124W[i];
    if (tmp.kind != MECH_R124_KIND_SAITAMA) { mech_r124_wheel_reset(&tmp, MECH_R124_KIND_SAITAMA); }
    tmp.fill_pm = mech_r124_clamp(sR123Sai[i].adapt_pm, 0, 1000);
    return mech_r124_saitama_ratio_pct(&tmp, serious);
}

/* Saitama: what mech_r123 added since 'before' (a step of what was left) made a linear step, slower per turn,
   so the wheel fills in a steady time and comes round again. */
static void r124_sai_lin(int i, int before) {
    MechR123Saitama *st;
    int after, left, step, add;
    if (i < 0 || i >= EXH_N || !r124_on()) return;
    st = &sR123Sai[i];
    after = st->adapt_pm;
    left = 1000 - before;
    if (after <= before || left <= 0) return;
    step = (int)((long long)(after - before) * 1000 / left);
    add = mech_r124_saitama_lin_step(&sR124W[i], step);
    if (add < 1) add = 1;
    st->adapt_pm = mech_r124_clamp(before + add, 0, 1000);
}

/* Hildegarn hit (r124_on): the reduction he has, then the hit feeds or cracks his wheel. Returns the new amount. */
static int r124_hilde_hit(int d, int amount, int maxHp, int isAttacking) {
    MechR124Wheel *w = r124_wheel(d, MECH_R124_KIND_HILDEGARN);
    int r;
    if (!w || maxHp <= 0 || amount <= 0) return amount;
    if ((long long)amount * 100LL >= (long long)maxHp * MECH_R124_HILD_BREAK_PCT) {
        int had = w->fill_pm > 0 && !w->broken;
        mech_r124_wheel_break(w, 1);
        if (had) amount = (int)((long long)amount * 115 / 100); /* the old rule: a strong super breaks his intangibility */
        battle_log("WHEEL-BREAK actor=%d kind=7 turns=%d amount=%d", d, w->turns, amount);
    } else {
        int res = isAttacking ? mech_r124_hildegarn_residue_pct(w) : mech_r124_hildegarn_resist_pct(w);
        amount = (int)((long long)amount * (100 - res) / 100);
        if (amount < 1) amount = 1;
        if (!isAttacking && mech_r124_wheel_feed(w, 1, MECH_R124_HILD_HIT_PM, MECH_R124_KIND_HILDEGARN, 1))
            battle_log("WHEEL-TURN actor=%d kind=7 turns=%d residue=%d%%", d, w->turns, mech_r124_hildegarn_residue_pct(w));
    }
    sHildeAdapt[d] = w->broken ? 0 : (w->fill_pm * MECH_R124_HILD_ADAPT_MAX + 500) / 1000; /* the rest of the file reads it */
    return amount;
}

/* Vegeta's PFE strips Hildegarn's adaptation (the old -15): the same out of the wheel's fill. */
static void r124_hilde_drain(int d, int adapt) {
    MechR124Wheel *w;
    if (d < 0 || d >= EXH_N || !r124_on() || sR124W[d].kind != MECH_R124_KIND_HILDEGARN) return;
    w = &sR124W[d];
    w->fill_pm = mech_r124_clamp(w->fill_pm - adapt * 1000 / MECH_R124_HILD_ADAPT_MAX, 0, 1000);
}

/* Every frame, per living fighter. */
static void r124_tick(int i) {
    BtlActJChr *c; BtlActJMember *m; BtlActJGauge *g;
    MechR124Wheel *w;
    int k, snd, fx, turned = 0;
    if (i < 0 || i >= EXH_N || !r124_on()) return;
    c = BtlChar_Get(i); m = c ? BtlMember_GetActive(c) : NULL; g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g) return;
    k = r124_kind_of(m->chara);
    w = r124_wheel(i, k);
    if (!w || !k) return;
    if (BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    switch (k) {
    case MECH_R124_KIND_SAITAMA:
        w->fill_pm = mech_r124_clamp(sR123Sai[i].adapt_pm, 0, 1000);
        turned = mech_r124_wheel_tick(w, 1, g->health > 0);
        if (turned) {
            sR123Sai[i].adapt_pm = 0;
            if (r127_on()) {
                int rv = r120_rival(i);
                mech_r127_turned(&sR127[i], rv, sR123Sai[i].serious);
                if (rv >= 0) battle_log("SAITAMA-STEP actor=%d rival=%d vs_rival=%d%% goal=%d%%", i, rv,
                                        mech_r123_vs_rival_pct(sR127[i].shown, r120_rival_power(i)), sR127[i].r[rv].goal_pm / 10);
            }
        }
        break;
    case MECH_R124_KIND_GOMAH:
        if (r128_on() && !r128_eye(i, m->chara)) { /* round 128: no Eye: his wheel stands still, its turns kept (no new heals by changing form) */
            w->prev_src = sGomahAdapt[i]; w->pending_heal_pm = 0;
            break;
        }
        if (sGomahAdapt[i] != w->prev_src) {
            turned = mech_r124_gomah_on_stacks(w, 1, w->prev_src, sGomahAdapt[i], g->health > 0);
            w->prev_src = sGomahAdapt[i];
        }
        turned |= mech_r124_wheel_tick(w, 1, g->health > 0);
        break;
    case MECH_R124_KIND_HILDEGARN:
        turned = mech_r124_wheel_tick(w, 1, g->health > 0);
        if (turned) sHildeAdapt[i] = 0;
        break;
    case MECH_R124_KIND_SHAGGY:
        mech_r124_shaggy_on_phase(w, 1, sR120Sha[i].pct_idx, mech_r118_shaggy_bar_pm(&sR120Sha[i]));
        mech_r124_wheel_tick(w, 1, g->health > 0);
        break;
    case MECH_R124_KIND_MORO:
        mech_r124_pulse_update(w, 1, sMoroAbsorbed[i], MORO_STACK_CAP, 4);
        mech_r124_wheel_tick(w, 1, g->health > 0);
        break;
    case MECH_R124_KIND_BROLY:
        mech_r124_pulse_update(w, 1, sBrolyFury[i], 100, 4);
        mech_r124_wheel_tick(w, 1, g->health > 0);
        break;
    default:
        mech_r124_pulse_update(w, 1, sUeEgo[i], 200, 4);
        mech_r124_wheel_tick(w, 1, g->health > 0);
        break;
    }
    if (turned) battle_log("WHEEL-TURN actor=%d kind=%d turns=%d heal=%d", i, k, w->turns, w->last_heal_pm);
    if (w->pending_heal_pm > 0) {
        int mx = *(int *)((unsigned char *)g + 4), before = g->health;
        g->health = mech_r124_wheel_apply_heal(w, g->health, mx);
        if (g->health != before) battle_log("WHEEL-HEAL actor=%d kind=%d turns=%d hp=%d->%d", i, k, w->turns, before, g->health);
    }
    snd = mech_r124_wheel_pop_snd(w);
    fx = mech_r124_wheel_pop_fx(w);
    if (snd || fx) {
        extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
        if (snd == MECH_R124_SND_TURN || snd == MECH_R124_SND_BREAK) BtlCharSnd_PlayCommon(c, 0x52);
        else if (snd == MECH_R124_SND_AWAKEN) { BtlCharSnd_PlayCommon(c, 0x52); BtlCharSnd_PlayCommon(c, 0x35); }
        else if (snd) BtlCharSnd_PlayCommon(c, 0x35);
        if (fx == MECH_R124_FX_TURN || fx == MECH_R124_FX_PULSE) BtlChar_SetFxBit(c, 0x15);
        else if (fx == MECH_R124_FX_AWAKEN) { BtlChar_SetFxBit(c, 0x38); BtlChar_SetFxBit(c, 0x15); }
        else if (fx == MECH_R124_FX_BREAK) BtlChar_SetFxBit(c, 0x38);
    }
}

/* Round 125: the life of the fighters whose mechanic raises their power follows it, as a transformation's does (the
   rival transforms and gets a bigger life; 825 adapting to him kept his own and lost on life alone). Never lower, the
   share of life kept (like a transformation):
   - 825/826 and 827: their max life rises to the rival's max x their power against him (at most x1: at the rival's
     level or above, the rival's life);
   - Moro, Broly, Ego: max life x (1 + half their power bonus), at most x2 and the roster ceiling (2.5 x the median).
   Gomah already grows his own (round 37). Option mech_hp_follow; off in netplay and replays. */

static void r125_tick(int i) {
    BtlActJChr *c; BtlActJMember *m; BtlActJGauge *g;
    int k, mx, target = 0;
    if (i < 0 || i >= EXH_N || Port_NetActive() || BattleReplay_IsActive() || !Port_Setting("mech_hp_follow", 1)) return;
    c = BtlChar_Get(i); m = c ? BtlMember_GetActive(c) : NULL; g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g || g->health <= 0) return;
    mx = *(int *)((unsigned char *)g + 4);
    if (mx <= 0) return;
    if (sR125Chara[i] != m->chara + 1) { sR125Chara[i] = m->chara + 1; sR125BaseMax[i] = mx; sR125Logged[i] = mx; }
    k = r124_kind_of(m->chara);
    if (k == MECH_R124_KIND_SAITAMA || k == MECH_R124_KIND_SHAGGY || (r120_on() && r149_is(m->chara))) {
        int rv = r120_rival(i), pct;
        BtlActJChr *rc = rv >= 0 ? BtlChar_Get(rv) : NULL;
        BtlActJGauge *rg = rc ? BtlMember_GetActiveGauge(rc) : NULL;
        if (!rg) return;
        pct = mech_r123_vs_rival_pct(Port_ActorEffectivePower(i), r120_rival_power(i));
        if (pct > 100) pct = 100;
        target = (int)((long long)*(int *)((unsigned char *)rg + 4) * pct / 100);
    } else if (k == MECH_R124_KIND_MORO || k == MECH_R124_KIND_BROLY || k == MECH_R124_KIND_EGO) {
        int bonus, ceil = Port_Setting("hp_ceiling_median", 204000) / 2 * 5;
        if (k == MECH_R124_KIND_MORO) { int s = sMoroAbsorbed[i]; bonus = s <= 200 ? s * 100 / 150 : 133 + (s - 200) / 4; }
        else if (k == MECH_R124_KIND_BROLY) bonus = broly_tier(m->chara) == 2 ? sBrolyFury[i] : sBrolyFury[i] / 2;
        else bonus = sUeEgo[i] * 3 / 4;
        if (bonus > 200) bonus = 200;
        target = (int)((long long)sR125BaseMax[i] * (100 + bonus / 2) / 100);
        if (target > ceil) target = ceil;
    } else return;
    if (target <= mx) return;
    g->health = (int)((long long)g->health * target / mx);
    if (g->health < 1) g->health = 1;
    *(int *)((unsigned char *)g + 4) = target;
    if (target >= sR125Logged[i] / 100 * 105) { sR125Logged[i] = target; battle_log("HP-FOLLOW actor=%d kind=%d max=%d->%d hp=%d", i, k, mx, target, g->health); }
}

/* Port_MechHud o[6], o[7] (the wheel's words, mech_r124_pack_*), and Hildegarn's bar (kind 7: val adapt 0..45,
   max 45, pct what he shrugs off, style 1 cracked, aux the fill). */
static void r124_hud(int i, int chara, int *o) {
    MechR124Wheel *w;
    int k;
    o[6] = 0; o[7] = 0;
    if (i < 0 || i >= EXH_N || !r124_on()) return;
    if (r149_hud_wheel(i, chara, o)) return; /* round 149 */
    k = r124_kind_of(chara);
    if (!k || sR124W[i].kind != k) return;
    if (k == MECH_R124_KIND_GOMAH && r128_on() && !r128_eye(i, chara)) return;
    w = &sR124W[i];
    if (k == MECH_R124_KIND_HILDEGARN && o[0] == 0) {
        o[0] = MECH_R124_KIND_HILDEGARN;
        o[1] = w->broken ? 0 : (w->fill_pm * MECH_R124_HILD_ADAPT_MAX + 500) / 1000;
        o[2] = MECH_R124_HILD_ADAPT_MAX;
        o[3] = mech_r124_hildegarn_resist_pct(w);
        o[4] = w->broken ? 1 : 0;
        o[5] = w->fill_pm;
    }
    o[6] = mech_r124_pack_o6(w);
    o[7] = mech_r124_pack_o7(w);
}
