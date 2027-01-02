/* Round 128: Gomah's adaptation with the Evil Third Eye on, and its end (rules: mech_r128.h). Included in
   mod_exhaustion_native.inc. */
static void r128_gomah_hit(int d, int cid, int fixed, BtlActJGauge *dg, int hitIdx, int pctLost, int maxHp) {
    int got;
    if (!r128_eye(d, cid)) return;
    got = r128_gate(d, hitIdx, mech_r128_gomah_want(cid, pctLost), &MECH_R128_GOMAH);
    if (got <= 0) return;
    sGomahAdapt[d] = mech_r128_clamp(sGomahAdapt[d] + got, 0, MECH_R128_GOMAH_MAX_STACK);
    if (sR128Gate[d].fresh) { /* once an attack: the power he chases, and the fixed Eye's health (1 %, up to double) */
        long long atk = (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != d) ? Port_ActorEffectivePower(hitIdx) : 0, cur = Port_ActorEffectivePower(d);
        long long to = mech_r128_gomah_chase(cur, atk, fixed), before = sGomahChase[d];
        if (to > cur && to > before) {
            sGomahChase[d] = to;
            if (before == 0 || to / 2 > before) battle_log("GOMAH-CHASE actor=%d power=%lld rival=%lld", d, to, atk);
        }
        if (fixed && maxHp > 0) {
            int gain;
            if (sGomahBaseMax[d] <= 0 || sGomahBaseMax[d] > maxHp) sGomahBaseMax[d] = maxHp;
            gain = sGomahBaseMax[d] / 100;
            if (maxHp - sGomahBaseMax[d] > sGomahBaseMax[d] - gain) gain = sGomahBaseMax[d] - (maxHp - sGomahBaseMax[d]);
            if (gain > 0) { *(int *)((unsigned char *)dg + 4) = maxHp + gain; dg->health += gain; }
        }
    }
    if (sGomahAdapt[d] / 50 > sGomahLastMilestone[d]) {
        sGomahLastMilestone[d] = sGomahAdapt[d] / 50;
        if (!r124_on()) { extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
          BtlChar_SetFxBit(BtlChar_Get(d), 0x15); BtlCharSnd_PlayCommon(BtlChar_Get(d), 0x35); }
        battle_log("GOMAH-ADAPT actor=%d stacks=%d power=+%d%% guard=%d%%", d, sGomahAdapt[d],
                   mech_r128_gomah_power_pct(cid, fixed, sGomahAdapt[d]), mech_r128_gomah_guard_pct(fixed, sGomahAdapt[d]));
    }
}

/* Every tick (30 a second). */
static void r128_gomah_tick(int i, BtlActJChr *chr, BtlActJGauge *g, int cid, int costume, int maxHp) {
    int fixed = gomah_eye_fixed(cid, costume), n;
    if (g->health <= 0 || maxHp <= 0 || BtlChar_IsFrozen(chr) || ChrCam_IsCutActive(chr)) return;
    if (!r128_eye(i, cid)) {
        n = mech_r128_gomah_fade(&sR128Fade[i], sGomahAdapt[i], sGomahEyeLost[i]);
        if (n > 0) {
            sGomahChase[i] -= sGomahChase[i] / sGomahAdapt[i] * n;
            sGomahAdapt[i] -= n;
            if (sGomahAdapt[i] <= 0) { sGomahAdapt[i] = 0; sGomahChase[i] = 0; if (sGomahEyeLost[i]) battle_log("GOMAH-FADE actor=%d", i); }
            sGomahLastMilestone[i] = sGomahAdapt[i] / 50;
        }
        return;
    }
    sR128Fade[i] = 0;
    if (sBattleLogFrame % MECH_R128_GOMAH_PASSIVE_T == 0) sGomahAdapt[i] = mech_r128_clamp(sGomahAdapt[i] + 1, 0, MECH_R128_GOMAH_MAX_STACK);
    if (g->health < maxHp) {
        sGomahRegenAcc[i] += (int)((long long)maxHp * mech_r128_gomah_regen_pm(cid, fixed, sGomahAdapt[i]) / MECH_R128_HZ > 1000000000LL ? 1000000000LL
                                   : (long long)maxHp * mech_r128_gomah_regen_pm(cid, fixed, sGomahAdapt[i]) / MECH_R128_HZ);
        if (sGomahRegenAcc[i] >= 1000) {
            n = sGomahRegenAcc[i] / 1000; sGomahRegenAcc[i] -= n * 1000;
            g->health = n >= maxHp - g->health ? maxHp : g->health + n;
        }
        if (++sGomahFx[i] >= 360) { extern void BtlChar_SetFxBit(void *, int); sGomahFx[i] = 0; BtlChar_SetFxBit(chr, 0x15); } /* the flesh knits back */
    }
    if (sGomahEye[i] > 0) { /* as before: ki, and the Eye mends */
        if (sBattleLogFrame % 60 == 0) { n = ct_read(g, 12) + 300; *(int *)((unsigned char *)g + 12) = n > 100000 ? 100000 : n; }
        if (sBattleLogFrame % 120 == 0 && sGomahEye[i] < 100) sGomahEye[i]++;
    }
}
