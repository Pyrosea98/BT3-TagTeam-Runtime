/* Round 149: the guest with the wheel in the fight (the rules: mech_r149.h). Included after mod_r124_wheel.inc: his
   wheel on the screen is that one, fed from here. Off with the option "saitama_shaggy_mechanics" as the other guests,
   and in netplay and replays. */
static int sR149Act[EXH_N];
static int sR151Regen = 100; /* round 151: how hard he regenerates, % (option "r149_regen", 0-200) */
static MechR124Wheel sR149W[EXH_N]; /* only what the screen, the sound and the flash need */
static int r149_is(int c) { return !Port_IsBeta25() && kak_wheel(c); }
static void r149_reset(int i) { mech_r149_reset(&sR149[i]); sR149In[i] = 0; sR149Act[i] = -1; mech_r124_wheel_reset(&sR149W[i], MECH_R124_KIND_SAITAMA); }
static long long r149_power(int i, int chara, long long p) { return r149_is(chara) ? mech_r149_power(&sR149[i], p) : p; }
/* the kind of a blow for him (mech_r149.h); tkind: 1 a Blast 2, 2 an ultimate; hkind: mech_r123's */
static int r149_kind(BtlActJChr *ac, int tkind, int hkind) {
    int a = ac ? BtlAct_GetCurrent(ac) : 0;
    if (tkind == 2) return 4;
    if (tkind == 1 || hkind == MECH_R123_KIND_SUPER) return a >= 0x11B && a <= 0x120 ? 3 : 2; /* the rush techniques (ct_r110_blast_sc) */
    return hkind == MECH_R123_KIND_KI ? 1 : 0;
}
/* demons and the like: his sword was made for them */
static int r149_evil(int c) {
    static const short v[] = {76, 91, 92, 93, 94, 95, 96, 97, 105, 106, 107, 108, 109, 111, 112, 113, 114, 115, 116, 117, 118, 119, 123, 124, 126, 127, 128, 135, 136, 137, 138, 139,
        140, 141, 142, 143, 145, 146, 147, 153, 155, 173, 213, 245, 255, 261, 263, 267, 272, 275, 287, 289, 291, 297, 317, 350, 355, 357, 389, 390, 391, 404, 410, 416, 426,
        435, 436, 437, 438, 439, 481, 496, 497, 498, 512, 513, 519, 520, 555, 576, 577, 747, 764, 803};
    int k, t = r135_twin(c);
    if (r149_is(c)) return 0;
    for (k = 0; k < (int)(sizeof v / sizeof v[0]); k++) if (v[k] == t) return 1;
    return 0;
}
static void r149_tick(int i, BtlActJChr *c, BtlActJMember *m) {
    static const char *const nm[5] = {"melee", "ki", "energy", "cut", "ultimate"};
    MechR149 *s = &sR149[i];
    MechR124Wheel *w = &sR149W[i];
    BtlActJGauge *g = BtlMember_GetActiveGauge(c);
    long long own;
    int a, lesson = -1, snd, fx;
    if (!r149_is(m->chara)) { if (sR149In[i]) r149_reset(i); return; }
    if (!sR149In[i]) { mech_r149_soft = Port_Setting("r149_step", 3); sR151Regen = Port_Setting("r149_regen", 100); r149_reset(i); sR149In[i] = 1; battle_log("WHEEL149-IN actor=%d costume=%d", i, m->costume); }
    if (!g || g->health <= 0 || BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    own = Port_CharaPowerValue(m->chara, m->costume);
    a = BtlAct_GetCurrent(c);
    if (a != sR149Act[i]) { /* his two Blast 1: the wheel's own spin, and coming out of the shadow behind the rival */
        if (BtlAct_IsTechniqueId(a) && BtlAct_GetTechniqueAction(c, 0) == a) {
            if (mech_r149_spin(s)) battle_log("WHEEL149-SPIN actor=%d fill=%d", i, s->fill);
        }
        sR149Act[i] = a;
    }
    { /* round 158: what the one he looks at does all the time */
        float *p, *q, d = 0;
        int r = r120_rival(i);
        BtlActJChr *rc = r >= 0 && r < BtlChar_GetCount() ? BtlChar_Get(r) : NULL;
        if (rc && (p = (float *)BtlChar_GetPos(c)) != NULL && (q = (float *)BtlChar_GetPos(rc)) != NULL) d = (p[0] - q[0]) * (p[0] - q[0]) + (p[1] - q[1]) * (p[1] - q[1]) + (p[2] - q[2]) * (p[2] - q[2]);
        if (rc) mech_r149_watch(s, ct_is_guard_act((uint16_t)BtlAct_GetCurrent(rc)), d > 45.0f * 45.0f && BtlAct_GetCurrent(rc) < 0x100);
    }
    if (mech_r149_tick(s, own, &lesson)) {
        long long riv = r120_rival_power(i);
        int mx = *(int *)((unsigned char *)g + 4), before = g->health, heal = mech_r149_mend(s, before, mx, sR151Regen);
        mech_r124_wheel_turn(w);
        w->pending_heal_pm = 0; w->last_heal_pm = mx > 0 ? (int)((long long)(heal + s->owed) * 1000 / mx) : 0; w->turns = s->turns;
        g->health += heal;
        if (s->read >= 0) battle_log("WHEEL149-HABIT actor=%d %s level=%d", i, s->read ? "runs" : "guards", s->habit[s->read]);
        battle_log("WHEEL149-TURN actor=%d turns=%d learnt=%s level=%d vs_rival=%d%% hp=%d->%d owed=%d", i, s->turns, lesson < 0 ? "-" : nm[lesson],
                   lesson < 0 ? 0 : s->known[lesson], mech_r123_vs_rival_pct(Port_ActorEffectivePower(i), riv), before, g->health, s->owed);
    }
    g->health += mech_r149_regen(s, g->health, *(int *)((unsigned char *)g + 4), sR151Regen); /* round 151 */
    w->fill_pm = mech_r124_clamp(s->fill, 0, 999);
    mech_r124_wheel_tick(w, 1, 1);
    snd = mech_r124_wheel_pop_snd(w); fx = mech_r124_wheel_pop_fx(w);
    { extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
      if (snd) BtlCharSnd_PlayCommon(c, 0x52);
      if (snd == MECH_R124_SND_AWAKEN) BtlCharSnd_PlayCommon(c, 0x35);
      if (fx) BtlChar_SetFxBit(c, 0x15);
      if (fx == MECH_R124_FX_AWAKEN) BtlChar_SetFxBit(c, 0x38); }
    if (s->turns >= MECH_R149_FULL && sBattleLogFrame % 90 == i) { extern void BtlChar_SetFxBit(void *, int); BtlChar_SetFxBit(c, 0x15); } /* alight from the eighth on */
}
/* a blow he gives */
static int r149_give(int i, int other, BtlActJMember *m, BtlActJChr *dc, BtlActJMember *dm, int amount, int tkind, int kind) {
    long long own;
    float mult;
    if (!r149_is(m->chara)) return amount;
    own = Port_CharaPowerValue(m->chara, m->costume);
    mult = ps_off_ratio(Port_ActorEffectivePower(i), own, 64.0f);
    if (mult > 1.0f) amount = r6_clamp_damage((long long)((double)amount * (double)mult));
    amount = r125_ahead_scale(i, other, amount, 1);
    if (dm && r149_evil(dm->chara) && (kind == 0 || kind == 3)) amount = r6_clamp_damage((long long)amount * 125 / 100); /* the sword */
    if (dc && ct_is_guard_act((uint16_t)BtlAct_GetCurrent(dc))) amount = r6_clamp_damage((long long)amount * mech_r149_guard_pct(&sR149[i]) / 100);
    if (sR149[i].turns >= 6 && tkind == 2) amount = r6_clamp_damage((long long)amount * 135 / 100); /* the cut that reaches the world */
    return amount;
}
/* a blow he takes */
static int r149_take(int i, int other, BtlActJChr *c, BtlActJMember *m, int amount, int kind) {
    MechR149 *s = &sR149[i];
    BtlActJGauge *g;
    long long own, riv;
    float mult;
    if (!r149_is(m->chara)) return amount;
    own = Port_CharaPowerValue(m->chara, m->costume);
    riv = other >= 0 && other != i && Port_IsEnemy(i, other) ? r127_live(other) : r120_rival_power(i); /* his own side's blows teach nothing */
    if (!(other >= 0 && other != i && !Port_IsEnemy(i, other))) mech_r149_hit(s, kind, own, riv);
    mult = ps_def_ratio(Port_ActorEffectivePower(i), own, 64.0f);
    if (mult > 1.0f) amount = (int)((float)amount / mult);
    amount = mech_r149_taken(s, kind, r125_ahead_scale(i, other, amount, 0));
    g = BtlMember_GetActiveGauge(c);
    if (g && mech_r149_survives(s, kind, amount, g->health, own)) {
        if (s->stand == MECH_R149_STAND) mech_r149_rise(s, *(int *)((unsigned char *)g + 4), sR151Regen); /* round 158 */
        battle_log("WHEEL149-STANDS actor=%d kind=%d amount=%d hp=%d owed=%d", i, kind, amount, g->health, s->owed);
        amount = g->health - 1;
    }
    return amount;
}
static void r149_hud(int i, int chara, int *o) {
    const MechR149 *s = &sR149[i];
    if (!r149_is(chara)) return;
    o[0] = 11; o[1] = s->fill; o[2] = 1000; o[3] = mech_r123_vs_rival_pct(Port_ActorEffectivePower(i), r120_rival_power(i));
    o[4] = s->turns >= MECH_R149_FULL ? 1 : 0; o[5] = mech_r149_pack(s);
}
static int r149_hud_wheel(int i, int chara, int *o) {
    if (!r149_is(chara) || i < 0 || i >= EXH_N) return 0;
    o[6] = mech_r124_pack_o6(&sR149W[i]); o[7] = mech_r124_pack_o7(&sR149W[i]);
    return 1;
}
/* his turns so far, -1 anyone else; the level at which he knows a kind (the CPU reads both) */
int Port_ActorWheelTurns(int i) {
    BtlActJChr *c = i >= 0 && i < EXH_N && i < BtlChar_GetCount() ? BtlChar_Get(i) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    return m && r120_on() && r149_is(m->chara) ? sR149[i].turns : -1;
}
int Port_ActorWheelKnows(int i, int kind) { return Port_ActorWheelTurns(i) < 0 || kind < 0 || kind >= MECH_R149_KINDS ? 0 : sR149[i].known[kind]; }
/* The bone of his wheel (bobj_a.c): degrees for this object, 0 when it is not his. */
int Port_WheelBone(int objId, float *deg) {
    int i, n = BtlChar_GetCount();
    if (n > EXH_N) n = EXH_N;
    for (i = 0; i < n; i++) if (sR149In[i]) {
        BtlActJChr *c = BtlChar_Get(i);
        if (!c || c->objId != objId) continue;
        *deg = (float)(sR149[i].angle % (360 * 256)) / 256.0f;
        return 1;
    }
    return 0;
}
