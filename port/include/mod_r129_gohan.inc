/* Round 129: Gohan's anger (rules by Neon, reviewed by Gemini: mech_r129.h). The bar fills with the blows he takes and
   gives, with his fallen friends and with Skill 2, and bursts at 100 %. Replaces round 27's flat bonus of Skill 2 (kept
   behind the option mech_gohan_rage = 0). Off online and in replays. */
static int r129_on(void) { return !Port_NetActive() && !BattleReplay_IsActive() && Port_Setting("mech_gohan_rage", 1); }
static int r129_has(const char *s, const char *w) { int i, j; if (!s) return 0; for (i = 0; s[i]; i++) { for (j = 0; w[j] && s[i + j] == w[j]; j++) { } if (!w[j]) return 1; } return 0; }
static int r129_close(int cid) { /* the ones whose fall makes him snap */
    static const char *const nm[6] = { "Piccolo", "Goku", "Kril", "Videl", "Goten", "Chi-Chi" };
    extern const char *Port_CharaName(int);
    const char *s = Port_CharaName(cid); int i;
    if (black_is_chara(cid)) return 0;
    for (i = 0; i < 6; i++) if (r129_has(s, nm[i])) return 1;
    return s && s[0] == 'P' && s[1] == 'a' && s[2] == 'n' && (!s[3] || s[3] == ' ');
}
static void r129_look(int i, BtlActJChr *c, const char *why) {
    extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
    MechR129Gohan *s = &sR129G[i];
    BtlChar_SetFxBit(c, 0x15); BtlCharSnd_PlayCommon(c, 0x35); BtlCharSnd_PlayCommon(c, 0x52);
    battle_log("GOHAN-RAGE burst actor=%d by=%s number=%d atk=+%d%%", i, why, s->used, mech_r129_out(s).dmg);
    fprintf(stderr, "bt3: gohan: actor%d bursts (%s), %d of %d: +%d%% damage for %d s\n", i, why, s->used, MECH_R129_BURSTS, mech_r129_out(s).dmg, s->len / 30);
}
static int r129_hp_pct(BtlActJGauge *g) { int mx = ct_read(g, 4); return mx > 0 ? (int)((long long)g->health * 100 / mx) : 100; }
/* A blow of `other` he takes (taken 1) or his own on `other`. */
static void r129_hit(int i, int taken, int other, int pct) {
    BtlActJChr *c = i >= 0 && i < EXH_N ? BtlChar_Get(i) : NULL, *a = taken ? (other >= 0 && other < EXH_N ? BtlChar_Get(other) : NULL) : c;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g || g->health <= 0 || !r129_on() || BtlSeq_GetState() != 3 || !mech_r129_tier(m->chara)) return;
    mech_r129_form(&sR129G[i], mech_r129_tier(m->chara));
    if (mech_r129_hit(&sR129G[i], taken, other, a ? BtlAct_GetCurrent(a) : -1, sBattleLogFrame, pct, r129_hp_pct(g), sR129Last[i])) r129_look(i, c, taken ? "blows taken" : "his own blows");
}
static int r129_skill(int i, BtlActJChr *c, int cid) { /* Skill 2. 1: taken care of */
    if (i < 0 || i >= EXH_N || !r129_on() || !mech_r129_tier(cid)) return 0;
    mech_r129_form(&sR129G[i], mech_r129_tier(cid));
    if (mech_r129_skill(&sR129G[i])) r129_look(i, c, "Skill 2");
    else battle_log("GOHAN-RAGE skill actor=%d bar=%d", i, sR129G[i].bar);
    return 1;
}
static void r129_tick(int i, BtlActJChr *c, BtlActJGauge *g, int cid) {
    MechR129Gohan *s = &sR129G[i]; int k, n = BtlChar_GetCount(), mates = 0;
    if (!r129_on() || !mech_r129_tier(cid) || g->health <= 0 || BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    if (s->tier != mech_r129_tier(cid)) mech_r129_form(s, mech_r129_tier(cid));
    for (k = 0; k < n && k < EXH_N; k++) {
        BtlActJChr *a; BtlActJGauge *ag; BtlActJMember *am;
        if (k == i || Port_IsEnemy(i, k)) continue;
        a = BtlChar_Get(k); ag = a ? BtlMember_GetActiveGauge(a) : NULL; am = a ? BtlMember_GetActive(a) : NULL;
        if (!a || !ag || !am) continue;
        if (ag->health > 0 && !BtlChar_IsDead(a)) { mates++; sR129Seen[i] |= 1u << k; }
        else if ((sR129Seen[i] & (1u << k)) && !(s->fallen & (1u << k))) {
            int near = r129_close(am->chara), up = mech_r129_fallen(s, k, near);
            battle_log("GOHAN-RAGE friend down actor=%d friend=%d close=%d bar=%d", i, k, near, s->bar);
            if (up) r129_look(i, c, "a fallen friend");
        }
    }
    sR129Last[i] = s->fallen && !mates;
    { int ki = mech_r129_out(s).ki; if (ki > 0) *(int *)((unsigned char *)g + 12) = exh_ki_cap(g, ct_read(g, 12) + ki); }
    if (mech_r129_tick(s, 1)) battle_log("GOHAN-RAGE burst over actor=%d used=%d", i, s->used);
}
static int r129_dmg_pct(int i, int cid, int tech) {
    MechR129Out o; if (i < 0 || i >= EXH_N || !r129_on() || !mech_r129_tier(cid)) return 0;
    o = mech_r129_out(&sR129G[i]); return o.dmg + (tech ? o.tech : 0);
}
static int r129_guard_pct(int i, int cid) { return i >= 0 && i < EXH_N && r129_on() && mech_r129_tier(cid) ? mech_r129_out(&sR129G[i]).guard : 0; }
/* The CPU: Skill 2 to burst, or to fill the bar once hurt. -1: not his rules. */
static int r129_want(int i, int cid, int hp_pct) {
    MechR129Gohan *s = &sR129G[i];
    if (!r129_on() || !mech_r129_tier(cid)) return -1;
    if (s->phase != MECH_R129_CHARGE || s->used >= MECH_R129_BURSTS) return 0;
    return s->bar >= MECH_R129_SKILL_GO || (hp_pct < 85 && s->bar >= 100 && s->bar < 600);
}
static void r129_hud(int i, int cid, int *o) {
    static const unsigned char look[11] = { 0, 0, 1, 1, 2, 3, 3, 3, 3, 4, 5 };
    const MechR129Gohan *s = &sR129G[i]; int t = mech_r129_tier(cid);
    if (!t || !r129_on() || s->phase == MECH_R129_SPENT) return;
    o[0] = 8; o[1] = s->bar; o[2] = MECH_R129_MAX; o[3] = mech_r129_out(s).dmg; o[4] = look[t]; o[5] = s->phase | (MECH_R129_BURSTS - s->used) << 4;
}
