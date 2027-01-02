/* Round 176 in the fight: the guest with the cape, his sun and his shadow (the rules: mech_r176.h). Included after
   mod_r149_mechs.inc; the entry points of mod_r120_saitama_shaggy.inc call these. What he has built up goes with him when
   he leaves for the bench: one memory for each member of the side. Off in netplay and in replays (r120_on). */
static int r176_is(int c) { return !Port_IsBeta25() && kak_cape(c); }
static int r176_phase(int c) { const R135Card *k = r135_card(c); return !k || !k->tier ? MECH_R176_BASE : k->tier == R176_VOID_TIER ? MECH_R176_VOID : MECH_R176_FORM; }
static void r176_reset(int i) { int k; for (k = 0; k < R176_MEMBERS; k++) sR176[i][k].who = NULL; sR176Hold[i] = 0; sR176Open[i] = 0; }
static R176Mem *r176_mem(int i, BtlActJMember *m) {
    int k;
    if (i < 0 || i >= EXH_N || !m) return NULL;
    for (k = 0; k < R176_MEMBERS; k++) if (sR176[i][k].who == (void *)m) return &sR176[i][k];
    for (k = 0; k < R176_MEMBERS; k++) if (!sR176[i][k].who) break;
    if (k == R176_MEMBERS) return NULL;
    sR176[i][k].who = m; mech_r176_reset(&sR176[i][k].s); sR176[i][k].was = r176_phase(m->chara); sR176[i][k].act = -1; sR176[i][k].tech = 0; sR176[i][k].drained = 0; sR176[i][k].falling = 0;
    if (sR176[i][k].was != MECH_R176_BASE) sR176[i][k].s.sun = MECH_R176_HALF; /* the fight starts in his form */
    if (sR176[i][k].was == MECH_R176_VOID) mech_r176_enter_void(&sR176[i][k].s, m->costume);
    return &sR176[i][k];
}
static R176Mem *r176_of(int i, BtlActJMember **mm) {
    BtlActJChr *c = i >= 0 && i < EXH_N && i < BtlChar_GetCount() ? BtlChar_Get(i) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m || !r176_is(m->chara) || !r120_on()) return NULL;
    *mm = m; return r176_mem(i, m);
}
/* Port_FormLocked: his form needs half a sun, and the other one comes and goes when it wants. */
static int r176_locked(int i, int target) {
    BtlActJMember *m = NULL; R176Mem *r = r176_of(i, &m); int to;
    if (!r || !r176_is(target)) return 0;
    if (sR176Open[i]) return -1;
    to = r176_phase(target);
    if (r176_phase(m->chara) == MECH_R176_VOID || to == MECH_R176_VOID) return 1;
    return to == MECH_R176_FORM && !mech_r176_can_form(&r->s);
}
static int r176_go(int i, BtlActJChr *c, BtlActJMember *m, int tier) {
    extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
    extern s32 Port_ChangePending(s32); extern int Port_QuickTransformRunning(int); extern int Port_FormPresentationOwner(void);
    int k, act = BtlAct_GetCurrent(c), dest = r135_at(r135_card(m->chara)->owner, tier), ok = 0;
    if (dest < 0 || sR176Hold[i] > 0 || !BtlChar_IsFree(c) || Port_ClashActorBusy(i) || (act >= 0xEC && act <= 0xF8) || Port_QuickTransformRunning(i) || Port_ChangePending(i) || Port_FormPresentationOwner() >= 0) return 0;
    for (k = 0; k < 4; k++) if (Port_Beta8FormSlotTargetForCostume(m->chara, m->costume, k, BtlParam_GetSlotId(c, k)) == dest) break;
    if (k == 4) return 0;
    sR176Open[i] = 1;
    if (BtlAct_QueueTransform(c, k)) { c->form.cost = 0; BtlAct_Request(c, BtlAct_GetQueued(c)); ok = 1; }
    sR176Open[i] = 0; sR176Hold[i] = ok ? 45 : 10;
    battle_log("SUN-CHANGE actor=%d %d->%d slot=%d ok=%d", i, m->chara, dest, k, ok);
    return ok;
}
static void r176_tick(int i, BtlActJChr *c, BtlActJMember *m) {
    BtlActJGauge *g; R176Mem *r; int a, ph, k, heal = 0, want, mx;
    extern void BtlChar_SetFxBit(void *, int);
    if (sR176Hold[i] > 0) sR176Hold[i]--;
    if (!r176_is(m->chara) || !(r = r176_mem(i, m))) return;
    g = BtlMember_GetActiveGauge(c); ph = r176_phase(m->chara);
    if (ph != r->was) {
        if (ph == MECH_R176_VOID) mech_r176_enter_void(&r->s, m->costume);
        else if (r->was == MECH_R176_VOID) mech_r176_leave_void(&r->s);
        else if (ph == MECH_R176_BASE && r->falling) mech_r176_lose_form(&r->s);
        battle_log("SUN-PHASE actor=%d chara=%d phase=%d sun=%d shadow=%d", i, m->chara, ph, r->s.sun, r->s.shadow);
        r->was = ph; r->falling = 0;
    }
    if (!g || g->health <= 0) return;
    a = BtlAct_GetCurrent(c); /* also under a cut: his Blast 1 and his ultimate have one */
    if (a != r->act) { /* a technique begins or ends */
        for (k = 0; k < 5; k++) if (BtlAct_IsTechniqueId(a) && BtlAct_GetTechniqueAction(c, k) == a) break;
        if (BtlSkill_GetId(c, 1) > 0 && BtlAct_GetSkillAction(c, 1) == a) { int off = mech_r176_calm(&r->s, m->costume, ph); battle_log("SUN-CALM actor=%d off=%d sun=%d shadow=%d", i, off, r->s.sun, r->s.shadow); }
        mech_r176_tech(&r->s, m->costume, k == 4 ? 2 : k == 2 || k == 3 ? 1 : 0);
        r->act = a; r->tech = k < 5 ? k + 1 : 0; r->drained = 0;
    }
    if (BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    mx = ct_read(g, 4);
    want = mech_r176_tick(&r->s, m->costume, ph, &heal);
    if (heal > 0 && g->health < mx) { g->health += heal; if (g->health > mx) g->health = mx; }
    if (r->s.rise == MECH_R176_RISE - 1) BtlChar_SetFxBit(c, 0x38);
    if (want == MECH_R176_LOSE_FORM) r->falling = 1;
    if (want) r176_go(i, c, m, want == MECH_R176_GO_VOID ? R176_VOID_TIER : 0);
}
static long long r176_power(int i, int chara, long long p) {
    BtlActJMember *m = NULL; R176Mem *r;
    if (!r176_is(chara) || !(r = r176_of(i, &m))) return p;
    return mech_r124_mul_pct_ll(p, mech_r176_give_pct(&r->s, m->costume, r176_phase(chara), 0));
}
static int r176_pm(BtlActJChr *c, int amount) { BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL; int mx = g ? ct_read(g, 4) : 0; return mx > 0 ? mech_r176_clamp((int)((long long)amount * 1000 / mx), 0, 1000) : 0; }
static int r176_give(int i, BtlActJMember *m, BtlActJChr *dc, int amount, int tkind) {
    R176Mem *r; int ph, p;
    if (!r176_is(m->chara) || !(r = r176_mem(i, m))) return amount;
    ph = r176_phase(m->chara); p = mech_r176_give_pct(&r->s, m->costume, ph, tkind == 2);
    amount = r6_clamp_damage((long long)amount * p / 100);
    if (dc && r->s.charge && ct_is_guard_act((uint16_t)BtlAct_GetCurrent(dc))) amount = r6_clamp_damage((long long)amount * 2); /* through the guard */
    if (dc && mech_r176_dark(m->costume, ph) && r->tech == 4 && !r->drained) { /* the rooms of shame: they take ki */
        BtlActJGauge *g = BtlMember_GetActiveGauge(dc); int ki = g ? ct_read(g, 12) : 0, cut = ki < 9000 ? ki : 9000;
        r->drained = 1; if (g && cut > 0) { *(int *)((unsigned char *)g + 12) = ki - cut; battle_log("SUN-SHAME actor=%d ki=-%d", i, cut); }
    }
    mech_r176_gave(&r->s, m->costume, ph, r176_pm(dc, amount));
    return amount;
}
static int r176_take(int i, BtlActJChr *c, BtlActJMember *m, int amount) {
    R176Mem *r; BtlActJGauge *g; int ph;
    if (!r176_is(m->chara) || !(r = r176_mem(i, m))) return amount;
    ph = r176_phase(m->chara);
    amount = (int)((long long)amount * mech_r176_take_pct(&r->s, m->costume, ph) / 100);
    if (amount <= 0) return 0;
    mech_r176_took(&r->s, m->costume, ph, r176_pm(c, amount), amount);
    g = BtlMember_GetActiveGauge(c);
    if (g && g->health > 0 && amount >= g->health && mech_r176_stands(&r->s, m->costume, ct_read(g, 4))) {
        battle_log("SUN-STANDS actor=%d amount=%d hp=%d owed=%d", i, amount, g->health, r->s.owed);
        amount = g->health - 1;
    }
    return amount;
}
static void r176_hud(int i, int chara, int *o) {
    BtlActJMember *m = NULL; R176Mem *r; int ph;
    if (!r176_is(chara) || !(r = r176_of(i, &m))) return;
    ph = r176_phase(chara);
    o[0] = 12; o[1] = r->s.sun; o[2] = MECH_R176_FULL; o[3] = mech_r176_give_pct(&r->s, m->costume, ph, 0); o[4] = ph; o[5] = mech_r176_pack(&r->s, m->costume, ph);
}
/* the CPU: 2 the calm now, 5 the ultimate before the other one goes (slot + 1); 0 nothing */
int Port_R176Cpu(int i, int dist, int hp, int rhp, int outnumbered) {
    BtlActJMember *m = NULL; R176Mem *r = r176_of(i, &m); int ph;
    if (!r) return 0;
    ph = r176_phase(m->chara);
    if (ph == MECH_R176_VOID) return r->s.left > 0 && r->s.left <= 6 * MECH_R176_HZ && dist <= 60 ? 5 : 0;
    if (r->s.sun >= MECH_R176_FULL && dist <= 45 && rhp > 0 && ph == MECH_R176_FORM) return 5;
    return mech_r176_wants_calm(&r->s, m->costume, ph, dist, hp, rhp, outnumbered) ? 2 : 0;
}
