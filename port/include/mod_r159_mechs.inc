/* Round 159 in the fight (the rules: mech_r159.h): the limiter of 825 / 826 and the healing on transforming, for
   everybody but him and the guest with the wheel, who mends by himself. Included by mod_r120_saitama_shaggy.inc; in netplay and replays both are off. */
#include "mech_r159.h"
#define R159_MEMBERS 6
extern int Port_FusionClockActive(int);
static MechR159Lim sR159L[EXH_N];
static MechR159Heal sR159H[EXH_N][R159_MEMBERS];
static void *sR159Who[EXH_N][R159_MEMBERS];
static long long sR159Pow[EXH_N][R159_MEMBERS];
static int sR159Owner[EXH_N][R159_MEMBERS];
static int r120_is_saitama(int c);
static long long r120_rival_power(int actor);
static int r159_heals(void) { return Port_Setting("r159_form_heal", 1); }
static void r159_reset(int i) {
    int k;
    mech_r159_lim_reset(&sR159L[i]);
    for (k = 0; k < R159_MEMBERS; k++) sR159Who[i][k] = NULL;
}
static void r159_tick(int i, BtlActJChr *c, BtlActJMember *m) {
    BtlActJGauge *g = BtlMember_GetActiveGauge(c);
    const R135Card *k = r135_card(m->chara);
    int s, own = (k ? k->owner : -2) + (Port_FusionClockActive(i) ? 100000 : 0), heal, mx;
    long long p;
    if (!g || g->health <= 0) return;
    if (r120_is_saitama(m->chara)) {
        long long riv = r120_rival_power(i);
        if (riv > 0 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c) &&
            mech_r159_lim_tick(&sR159L[i], mech_r123_vs_rival_pct(Port_ActorEffectivePower(i), riv), m->chara == 826))
            battle_log("LIMITER-SEAL actor=%d seals=%d blow=%d", i, sR159L[i].seals, sR159L[i].strike > 0);
        return;
    }
    if (r149_is(m->chara) || !r159_heals()) return;
    for (s = 0; s < R159_MEMBERS; s++) if (sR159Who[i][s] == (void *)m || !sR159Who[i][s]) break;
    if (s >= R159_MEMBERS) return;
    p = Port_CharaPowerValue(m->chara, m->costume);
    if (!sR159Who[i][s] || sR159Owner[i][s] != own) { /* the first time he is seen, or he is now somebody else (a fusion) */
        const int first = !sR159Who[i][s];
        sR159Who[i][s] = m; sR159Owner[i][s] = own; sR159Pow[i][s] = p;
        { int given = first ? 0 : sR159H[i][s].given; mech_r159_heal_start(&sR159H[i][s], m->chara); sR159H[i][s].given = given; }
        return;
    }
    mx = *(int *)((unsigned char *)g + 4);
    heal = mech_r159_heal_tick(&sR159H[i][s], m->chara, p > sR159Pow[i][s], 1, Port_WasActorExhausted(i) != 0, g->health, mx);
    sR159Pow[i][s] = p;
    if (heal > 0) {
        extern void BtlChar_SetFxBit(void *, int);
        g->health += heal; BtlChar_SetFxBit(c, 0x15);
        battle_log("FORM-HEAL actor=%d chara=%d heal=%d hp=%d/%d given=%d", i, m->chara, heal, g->health, mx, sR159H[i][s].given);
    }
}
/* round 172: would this form still give him the healing of the first time? */
int Port_R172HealLeft(int i, int chara) {
    BtlActJChr *c = i >= 0 && i < EXH_N ? BtlChar_Get(i) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    int s;
    if (!m || !r159_heals() || r120_is_saitama(m->chara) || r149_is(m->chara) || Port_NetActive() || BattleReplay_IsActive()) return 0;
    for (s = 0; s < R159_MEMBERS; s++) if (sR159Who[i][s] == (void *)m) return !mech_r159_heal_had(&sR159H[i][s], chara) && sR159H[i][s].given < MECH_R159_HEAL_TOP;
    return 0;
}
static int r159_strike(int i, BtlActJMember *m, int amount, int heavy) {
    int p = mech_r159_strike(&sR159L[i], heavy, m->chara == 826);
    if (p == 100) return amount;
    battle_log("LIMITER-BLOW actor=%d %d%%", i, p);
    return r6_clamp_damage((long long)amount * p / 100);
}
