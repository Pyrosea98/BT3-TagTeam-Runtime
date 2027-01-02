/* Round 214 in the fight (the rules: mech_r214.h). Included after mod_r176_cape.inc; called from r120_tick, r120_reset,
   r120_adjust_damage and Port_R120MechHud. Off in netplay and replays (r120_on).
   - Beerus (60) fights with a share of his power that follows the strongest rival. The number is his real one: his damage
     table, his defence, the armour, the CPU and every rival's mechanic read it through Port_R214Pow.
   - Goku and Vegeta (Super Sagas), Traje 1: after the God leaves them, the body keeps what it learnt. */
typedef struct { const void *who; MechR214 s; long long riv; int neck, scare, echo, clock, god, said, mood, extra; } R214Mem;
static R214Mem sR214[EXH_N][R176_MEMBERS];

static int r214_beerus(int c) { return c == 60 && !Port_IsBeta25(); }
static int r214_saga(int c) { int o = r135_card(c) ? r135_card(c)->owner : 0; return Port_IsBeta25() ? 0 : o == R135_ID_GOKU_SAGAS_SUPER ? 1 : o == R135_ID_VEGETA_SAGAS_SUPER ? 2 : 0; }
static int r214_god(int saga) { return saga == 1 ? 4 : 3; }
static int r214_live_mode(void) { extern int Port_BattleScaleMode(void); int m = Port_BattleScaleMode(); return r120_on() && (m == 1 || m == 2); }
static int r214_on(void) { return Port_Setting("beerus_percent", 1) && r214_live_mode(); }
static int r214_echo_on(void) { return Port_Setting("god_echo", 1) && r214_live_mode(); }
static void r214_reset(int i) { memset(sR214[i], 0, sizeof sR214[i]); }
static R214Mem *r214_mem(int i, const void *m, int make) {
    int k;
    if (i < 0 || i >= EXH_N || !m) return NULL;
    for (k = 0; k < R176_MEMBERS; k++) if (sR214[i][k].who == m) return &sR214[i][k];
    for (k = 0; k < R176_MEMBERS && make; k++) if (!sR214[i][k].who) { sR214[i][k].who = m; return &sR214[i][k]; }
    return NULL;
}
static R214Mem *r214_any(const void *m) { int i; R214Mem *r; for (i = 0; i < EXH_N; i++) if ((r = r214_mem(i, m, 0))) return r; return NULL; }

/* What a fighter's own body is worth now: his card's power, or what these two mechanics make of it. */
long long Port_R214Pow(const void *member) {
    int c, k, g; R214Mem *r; const R135Card *d; long long e;
    if (!member) return 0;
    c = ((const int *)member)[0]; k = ((const int *)member)[1];
    if (r214_beerus(c)) {
        if (!r214_on()) return Port_CharaPowerValue(c, k);
        r = r214_any(member);
        return mech_r214_power(r && r->s.on ? r->s.pos : mech_r214_suit(k).floor);
    }
    if (k == 0 && (g = r214_saga(c)) && (d = r135_card(c))->tier < r214_god(g) && (r = r214_any(member)) && r->echo && r214_echo_on()) {
        e = mech_r214_echo_power(g - 1, d->tier);
        if (e > 0) return e;
    }
    return Port_CharaPowerValue(c, k);
}
/* bt_combat_table: another number, another table. 0 for everybody else. */
int Port_R214Key(const void *member) {
    int c = ((const int *)member)[0], k = ((const int *)member)[1]; R214Mem *r;
    if (r214_beerus(c)) return r214_on() && (r = r214_any(member)) && r->s.on ? 1 + (r->s.pos - MECH_R214_LEAST) / 25 : 0;
    return k == 0 && r214_saga(c) && (r = r214_any(member)) && r->echo ? 1 : 0;
}
int Port_R214Echo(int chara, int costume) { return costume == 0 && r214_saga(chara) == 1 && r135_card(chara)->tier == 4 && r214_echo_on(); }

static void r214_life(BtlActJGauge *g, int pos) {
    extern int Port_PotaraHealthBars(int);
    int mx = ct_read(g, 4), want = mech_r214_health(pos), bars = Port_PotaraHealthBars(60);
    long long h;
    if (bars > 0 && want > bars * 10000) want = bars * 10000;
    if (mx <= 0 || mx == want || g->health <= 0) return;
    h = ((long long)g->health * want + mx / 2) / mx;
    *(int *)((unsigned char *)g + 4) = want;
    g->health = h < 1 ? 1 : h > want ? want : (int)h;
}
static void r214_door(int i, BtlActJChr *c, R214Mem *r) {
    extern void BtlChar_SetFxBit(void *, int);
    r->neck = 24; BtlChar_SetFxBit(c, 0x38);
    battle_log("BEERUS-DOOR actor=%d pos=%d stage=%d", i, r->s.pos, mech_r214_stage(r->s.pos));
}
/* Round 218: the wave of Destruction. It sets everybody apart, harms nobody and cuts no technique, throw or change. */
static struct { int n; float x, z; } sR214Push[EXH_N];
static int r214_busy(int k, BtlActJChr *e) {
    extern s32 Port_ChangePending(s32); extern int Port_QuickTransformRunning(int);
    int a = BtlAct_GetCurrent(e);
    return BtlChar_IsFrozen(e) || BtlAct_IsTechniqueId(a) || (a >= 0xEC && a <= 0xFC) || a == 0xB5 || a == 0xB7 || a == 0xBB || Port_ClashActorBusy(k) || Port_ChangePending(k) || Port_QuickTransformRunning(k);
}
static void r214_wave(int i, BtlActJChr *c) {
    extern int Port_DefuseClipOk(int, int); extern void Port_KaiokenWave(int, int), Port_DefusionBurst(int);
    const float *p = (const float *)BtlChar_GetPos(c); int k;
    Port_DefusionBurst(i); Port_KaiokenWave(i, 100);
    for (k = 0; p && k < EXH_N && k < BtlChar_GetCount(); k++) {
        BtlActJChr *e = BtlChar_Get(k); BtlActJGauge *g = e ? BtlMember_GetActiveGauge(e) : NULL; const float *q = e ? (const float *)BtlChar_GetPos(e) : NULL; float x, z, d;
        if (k == i || !e || !q || !g || g->health <= 0 || !Port_IsEnemy(i, k) || r127_live(k) <= 0 || ct_dist_ab(i, k) > 30.0f || r214_busy(k, e) || ct_flying(BtlAct_GetCurrent(e)) || !Port_DefuseClipOk(e->objId, 0xB3) || !Port_DefuseClipOk(e->objId, 0xB1)) continue;
        x = q[0] - p[0]; z = q[2] - p[2]; d = ct_sqrtf(x * x + z * z);
        if (d < 0.01f) { x = k & 1 ? 1.0f : -1.0f; z = 0.0f; d = 1.0f; }
        BtlAct_Request(e, 0xC2); sR214Push[k].n = BtlChar_IsStage4Or27() ? 0 : 9; /* nobody loses by ring out to it */ sR214Push[k].x = x / d; sR214Push[k].z = z / d;
    }
}
static void r214_slide(int k, BtlActJChr *c) {
    extern int Port_AssistSafePoint(int, float *), Port_AssistCommitPosition(int, const float *, float);
    const float *q; float p[4], step;
    if (sR214Push[k].n <= 0) return;
    step = 0.35f * (float)sR214Push[k].n--; q = (const float *)BtlChar_GetPos(c);
    if (!q || r214_busy(k, c)) { sR214Push[k].n = 0; return; }
    p[0] = q[0] + sR214Push[k].x * step; p[1] = q[1]; p[2] = q[2] + sR214Push[k].z * step; p[3] = 1.0f;
    if (Port_AssistSafePoint(k, p)) Port_AssistCommitPosition(k, p, BtlChar_GetPos(c)->rot.y);
}
/* The best a rival can still turn into from where he is. */
static long long r214_reserve(int k) {
    extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int); extern long long Port_CharaPowerValue(int, int);
    BtlActJChr *e = BtlChar_Get(k); BtlActJMember *m = e ? BtlMember_GetActive(e) : NULL; long long best = 0, p; int j, to;
    for (j = 0; m && j < 4; j++) { to = Port_Beta8FormSlotTargetForCostume(m->chara, m->costume, j, BtlParam_GetSlotId(e, j)); if (to >= 0 && to != m->chara && (p = Port_CharaPowerValue(to, m->costume)) > best) best = p; }
    return best;
}
static int r214_serious(void) { return Port_Setting("beerus_serious", 1); }
static void r214_bills_tick(int i, BtlActJChr *c, BtlActJMember *m, R214Mem *r) {
    BtlActJGauge *g = BtlMember_GetActiveGauge(c);
    long long p[EXH_N], top = 0, sum = 0; int k, best = -1, extra = 0, mx, foes = 0, mates = 0, ready, pc, w;
    if (!g || g->health <= 0) return;
    for (k = 0; k < EXH_N && k < BtlChar_GetCount(); k++) {
        p[k] = k != i && Port_IsEnemy(i, k) ? r127_live(k) : 0;
        if (p[k] > 0) { foes++; sum = mech_r214_sum(sum, p[k]); }
        if (p[k] > top) { top = p[k]; best = k; }
        if (k != i && !Port_IsEnemy(i, k) && r127_live(k) > 0) mates++;
    }
    sum = mech_r214_share(sum, top, mates); /* round 218: all of them together, not only the strongest */
    if (!r->s.on) {
        if (top <= 0) return;
        mech_r214_begin(&r->s, m->costume, sum); r->clock = 0;
        battle_log("BEERUS-START actor=%d costume=%d pos=%d top=%d", i, m->costume, r->s.pos, r->s.cap);
    }
    if (best >= 0) { if (r->clock-- <= 0) { r->clock = 30; r->extra = mech_r214_reach(top, r214_reserve(best)); } r->riv = sum; }
    extra = r->extra;
    if (r->neck > 0) r->neck--;
    if (r->scare > 0) r->scare--;
    mx = ct_read(g, 4);
    pc = mx > 0 ? (int)((long long)g->health * 100 / mx) : 100;
    if (!BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)) {
        if (mech_r214_tick(&r->s, sum, pc, extra)) r214_door(i, c, r);
        k = BtlAct_GetCurrent(c); ready = r214_serious() && !r214_busy(i, c) && !ct_flying(k);
        for (k = 0; k < EXH_N && k < BtlChar_GetCount() && ready; k++) if (p[k] > 0 && ct_dist_ab(i, k) < 60.0f) { int a = BtlAct_GetCurrent(BtlChar_Get(k)); if (BtlAct_IsTechniqueId(a) || a == 0xB5 || a == 0xB7 || a == 0xBB) ready = 0; }
        w = mech_r214_mul_pct(sum, 100) > 0 ? mech_r123_vs_rival_pct(sum, mech_r214_power(r->s.pos)) : 0;
        { BtlActJGauge *bg = best >= 0 && foes == 1 ? BtlMember_GetActiveGauge(BtlChar_Get(best)) : NULL; int bm = bg ? ct_read(bg, 4) : 0;
          k = r214_serious() ? mech_r214_patience(&r->s, pc, foes, w, bm > 0 ? (int)((long long)bg->health * 100 / bm) : 100, ready) : 0; }
        if (k == 1 || k == 2) {
            extern void BtlChar_SetFxBit(void *, int);
            if (ct_in_hitstun(BtlAct_GetCurrent(c))) BtlAct_Request(c, 0xB);
            r214_wave(i, c); BtlChar_SetFxBit(c, 0x38); r->neck = 24;
        }
        if (k) battle_log("BEERUS-SERIOUS actor=%d %s pos=%d want=%d hp=%d foes=%d owed=%d", i, k == 1 ? "game-over" : k == 2 ? "destroyer" : "loses-interest", r->s.pos, r->s.want, pc, foes, r->s.owed);
        if ((k = mech_r214_heal(&r->s)) > 0 && g->health < mx) { g->health += (int)((long long)mx * k / 1000); if (g->health > mx) g->health = mx; }
    }
    k = r->s.joy > 0 ? 1 : r->s.bored ? 2 : 0;
    if (k != r->mood) { r->mood = k; battle_log("BEERUS-MOOD actor=%d %s pos=%d want=%d", i, k == 1 ? "enjoying" : k ? "bored" : "usual", r->s.pos, r->s.want); }
    r214_life(g, r->s.pos);
    if (sBattleLogFrame % 150 == 0) battle_log("BEERUS actor=%d pos=%d want=%d rival%%=%d hp=%d/%d scares=%d", i, r->s.pos, r->s.want, mech_r123_vs_rival_pct(mech_r214_power(r->s.pos), sum), g->health, ct_read(g, 4), r->s.scares);
}
static void r214_tick(int i, BtlActJChr *c, BtlActJMember *m) {
    R214Mem *r; int g, tier;
    r214_slide(i, c);
    for (g = 0; g < R176_MEMBERS; g++) if (sR214[i][g].who && sR214[i][g].who != m && sR214[i][g].s.game == 1) { sR214[i][g].s.game = 0; sR214[i][g].s.rest = MECH_R214_OVER_REST; } /* he left the ring */
    if (r214_beerus(m->chara)) { if (r214_on() && (r = r214_mem(i, m, 1))) r214_bills_tick(i, c, m, r); return; }
    if (m->costume != 0 || !(g = r214_saga(m->chara)) || !r214_echo_on() || !(r = r214_mem(i, m, 1))) return;
    tier = r135_card(m->chara)->tier;
    if (r->said > 0) r->said--;
    if (r->echo) return;
    if (tier == r214_god(g)) { r->god = 1; if (!BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)) r->clock++; }
    else if (r->god && tier < r214_god(g) && sExhaustedActor[i]) r->clock = mech_r214_echo_ticks(g - 1); /* it left him worn out */
    else if (tier != r214_god(g)) r->god = 0;
    if (r->clock >= mech_r214_echo_ticks(g - 1)) {
        extern void BtlChar_SetFxBit(void *, int);
        r->echo = 1; r->said = 150; BtlChar_SetFxBit(c, 0x38);
        battle_log("GOD-ECHO actor=%d chara=%d", i, m->chara);
    }
}
static int r214_take(int i, int by, BtlActJChr *c, BtlActJMember *m, int amount) {
    BtlActJGauge *g = BtlMember_GetActiveGauge(c); R214Mem *r; int mx, pm, out, door, was;
    if (!r214_beerus(m->chara) || !r214_on() || !g || !(r = r214_mem(i, m, 0)) || !r->s.on) return amount;
    mx = ct_read(g, 4); if (mx <= 0) return amount;
    amount = (int)((long long)amount * mech_r214_armour(&r->s, by) / 100); if (amount <= 0) return 0; /* round 218 */
    pm = mech_r214_clamp((int)((long long)amount * 1000 / mx), 1, 1000); was = r->s.scares;
    out = mech_r214_hit(&r->s, pm, &door); mech_r214_note(&r->s, by, out);
    if (door) r214_door(i, c, r);
    if (r->s.scares != was) { r->scare = 30; battle_log("BEERUS-STARTLED actor=%d pm=%d->%d pos=%d want=%d", i, pm, out, r->s.pos, r->s.want); }
    return out >= pm ? amount : (int)((long long)mx * out / 1000) > 0 ? (int)((long long)mx * out / 1000) : 1;
}
static int r214_give(int i, BtlActJMember *m, int amount) { R214Mem *r; return r214_beerus(m->chara) && r214_on() && (r = r214_mem(i, m, 0)) && r->s.on ? r6_clamp_damage((long long)amount * mech_r214_reply(&r->s) / 100) : amount; }
static void r214_hud(int i, BtlActJMember *m, int *o) {
    R214Mem *r; int g;
    if (r214_beerus(m->chara) && r214_on() && (r = r214_mem(i, m, 0)) && r->s.on) {
        o[0] = 13; o[1] = r->s.pos; o[2] = r->s.cap; o[3] = r->riv > 0 ? mech_r123_vs_rival_pct(mech_r214_power(r->s.pos), r->riv) : 0;
        o[4] = mech_r214_stage(r->s.pos); o[5] = (r->neck > 0) | (r->scare > 0) << 1 | (r->s.want > r->s.pos + 20 && !r->s.bored) << 2 | (r->s.joy > 0) << 3 | r->s.bored << 4 /* round 216 */
            | (r->s.game == 1) << 5 | (r->s.game == 2) << 6 | (r->s.tired > 0) << 7 | (r->s.owed > 0 && !(r->s.game == 1 && r->s.hurt > 0)) << 8 | (r->s.len > 0 ? r->s.left * 100 / r->s.len : 0) << 9; /* round 218 */
    } else if (m->costume == 0 && (g = r214_saga(m->chara)) && r214_echo_on() && (r = r214_mem(i, m, 0)) && (r->echo || r->god)) {
        int tier = r135_card(m->chara)->tier;
        if (r->echo && !r->said && tier >= r214_god(g)) return; /* nothing to tell while he is a god again */
        o[0] = 14; o[1] = r->echo ? 1000 : r->clock * 1000 / mech_r214_echo_ticks(g - 1); o[2] = 1000; o[4] = g - 1; o[5] = r->echo ? r->said > 0 ? 2 : 1 : 0;
    }
}
/* btl_char_fx.c: his aura stays lit while he is serious */
static int r214_lit(int i) { BtlActJChr *c = BtlChar_Get(i); BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; R214Mem *r; return m && r214_beerus(m->chara) && r214_on() && (r = r214_mem(i, m, 0)) && r->s.game; }
/* the CPU, in ct_super: 0 no technique now. Playing, he keeps the great ones for the end. */
int Port_R214Cpu(int i, int hp, int rhp) {
    BtlActJChr *c = i >= 0 && i < EXH_N && i < BtlChar_GetCount() ? BtlChar_Get(i) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; R214Mem *r;
    if (!m || !r214_beerus(m->chara) || !r214_on() || !(r = r214_mem(i, m, 0)) || !r->s.on) return 1;
    if (r->s.tired > 0 || (r->s.game == 1 && r->s.left < 75)) return 0; /* round 218: nothing long when he is about to lose interest */
    if (r->s.game) return 1;
    return r->s.pos >= MECH_R214_SEEN || rhp <= 15 || hp < 30;
}
