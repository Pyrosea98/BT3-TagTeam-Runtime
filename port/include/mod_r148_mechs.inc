/* Round 148: the Kebia armour in the fight (the rules: mech_r148.h). Included after mod_r120_saitama_shaggy.inc, whose
   entry points (r120_power, r120_adjust_damage, r120_tick, r120_reset, Port_R120MechHud) call these. */
static int r148_evolved(int c) { return !Port_IsBeta25() && kak_kebia(c) == 3; }
static void r148_reset(int i) { mech_r148_reset(&sR148[i]); sR148In[i] = 0; }
static long long r148_power(int i, int chara, long long p) { return r148_evolved(chara) ? mech_r148_power(&sR148[i], p) : p; }
static void r148_tick(int i, BtlActJChr *c, BtlActJMember *m) {
    int in = r148_evolved(m->chara);
    if (!in) { if (sR148In[i]) r148_reset(i); return; } /* out of it: the next time it starts from the beginning */
    if (!sR148In[i]) { mech_r148_reset(&sR148[i]); sR148In[i] = 1; battle_log("KEBIA-EVOLVE actor=%d chara=%d", i, m->chara); }
    if (BtlChar_IsFrozen(c) || ChrCam_IsCutActive(c)) return;
    if (mech_r148_tick(&sR148[i], Port_CharaPowerValue(m->chara, m->costume), r120_rival_power(i)))
        battle_log("KEBIA-SPENT actor=%d learnt=%d", i, sR148[i].pm);
    if (sR148[i].over) sFormStamina[i] = 0; /* no core left: the form gives way (round 48) */
}
/* the learning and what its new power does to a blow; atk 1: he gives it */
static int r148_hit(int i, int other, BtlActJMember *m, int amount, int heavy, int atk) {
    long long own = Port_CharaPowerValue(m->chara, m->costume);
    float mult;
    if (!r148_evolved(m->chara)) return amount;
    mech_r148_learn(&sR148[i], heavy ? MECH_R148_HEAVY : MECH_R148_LIGHT, own, other >= 0 ? r127_live(other) : r120_rival_power(i));
    if (sR148[i].pm <= 0) return amount;
    mult = atk ? ps_off_ratio(Port_ActorEffectivePower(i), own, 64.0f) : ps_def_ratio(Port_ActorEffectivePower(i), own, 64.0f);
    if (mult <= 1.0f) return amount;
    if (atk) return r6_clamp_damage((long long)((double)amount * (double)mult));
    amount = (int)((float)amount / mult);
    return amount < 1 ? 1 : amount;
}
static void r148_hud(int i, int chara, int *o) {
    if (!r148_evolved(chara)) return;
    o[0] = 10; o[1] = sR148[i].pm / 10; o[2] = 100; o[3] = sR148[i].pm / 10;
    o[5] = mech_r148_left_s(&sR148[i]); o[4] = o[5] * MECH_R148_HZ <= MECH_R148_WARN ? 1 : 0;
}
