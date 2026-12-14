/* Round 27: Dr. Lychee / Raichi (277) and his ghost warriors (the Hatchiyack ghosts of "Plan to Eradicate the
   Saiyans"). Included by plat_fighters.c after fight_add.

   Set-up (modern select fights only, never online, replays, Dragon History or scenarios; r27_lychee_ghosts=0 turns
   it off): every free fighter slot of a team with Raichi (a team holds 10 at most, a fight PORT_FIGHTER_MAX) is
   loaded with a ghost, parked like a Dragon History reserve fighter (hidden, frozen under the stage, no HUD, no
   target, not counted for the end of the fight). Which ghosts: the catalogue's groups, filtered by the strongest
   rival (0.3x to 1.5x his power first), lower hate levels first, a random selectable costume each.

   In the fight a hate meter (0..100 per ghost) summons them one after another for the whole fight:
   - time: +0.5/s, +1/s more per Saiyan rival standing (3 at most);
   - Raichi's lost health: +2 per 1% lost;
   - a rival changing form: +10 (+5 more for a Saiyan).
   At 25 the next parked ghost appears next to Raichi with 60% of its health (8 s apart, 4 standing at most).
   At the start an opening wave: 1, +1 with Saiyans among the rivals, +1 when the strongest rival is 10MM or more.
   A ghost that falls fades away (parked again) and a new one can come; when Raichi falls all of them fade.
   Standing ghosts guard Raichi: whoever comes near him (or hit him last) is their target. */

#include <time.h>
int Port_FusionConsumedActor(int who);
#define LG_MAX 14
typedef struct LgGhost { int actor, chara, level, owner, state, downAt; } LgGhost; /* state 0 parked, 1 standing, 2 gone */
static LgGhost sLg[LG_MAX];
static int sLgN, sLgHate[2], sLgLastHp[2], sLgNextAt[2], sLgOwner[2], sLgOwners, sLgFrame, sLgOpened[2], sLgSeed;
static int sLgForm[16];

int Port_LycheeGhostParked(int actor) {
    int i;
    for (i = 0; i < sLgN; i++) if (sLg[i].actor == actor) return sLg[i].state != 1;
    return 0;
}
int Port_LycheeGhost(int actor) {
    int i;
    for (i = 0; i < sLgN; i++) if (sLg[i].actor == actor) return 1;
    return 0;
}

/* Saiyans (stock ids, the Super stock 418..450 block and the mod ones the roster names as Saiyans). */
static int lg_saiyan(int c) {
    if ((c >= 0 && c <= 21) || (c >= 29 && c <= 54) || c == 57 || c == 63 || (c >= 71 && c <= 78) || c == 80 || c == 81 ||
        c == 121 || c == 122 || (c >= 131 && c <= 133) || c == 159 || c == 160) return 1;
    if ((c >= 418 && c <= 426) || (c >= 430 && c <= 434) || (c >= 440 && c <= 443) || (c >= 445 && c <= 450)) return 1;
    if (c == 200 || c == 221 || c == 223 || c == 329 || c == 612 || c == 746) return 1; /* Goku/Gohan DBS, Goku Z, Bardock SSJ God, Gine, Turles Crusher Corps */
    return 0;
}

/* The catalogue: villains, enemies and fighters who died at some point of the story. Level 4 comes once a fight.
   canon: the ghosts of the special itself (Freezer, Cooler, Turles, Slug) come first in their level. */
typedef struct LgEntry { short chara, level, canon; } LgEntry;
static const LgEntry kLgCatalog[] = {
    /* 1: Freezer's men, the Ginyu Force, Vegeta's Saiyans (humbled) and minor dead villains */
    {79,1,0},{99,1,0},{98,1,0},{85,1,0},{84,1,0},{109,1,0},{86,1,0},{87,1,0},{88,1,0},{89,1,0},{90,1,0},
    {77,1,0},{80,1,0},{29,1,0},{746,1,0},{747,1,0},{110,1,0},{148,1,0},{150,1,0},
    /* 2: the special's Turles and Slug, Freezer's empire, the film villains, the great apes, androids */
    {121,2,1},{123,2,1},{83,2,0},{82,2,0},{97,2,0},{118,2,0},{120,2,0},{129,2,0},{252,2,0},{253,2,0},{748,2,0},
    {134,2,0},{254,2,0},{265,2,0},{257,2,0},{111,2,0},{78,2,0},{81,2,0},{30,2,0},{524,2,0},{735,2,0},{796,2,0},
    {737,2,0},{803,2,0},{100,2,0},{104,2,0},{103,2,0},{73,2,0},{71,2,0},{155,2,0},
    /* 3: the special's Freezer and Cooler, the great villains */
    {94,3,1},{127,3,1},{96,3,0},{727,3,0},{128,3,0},{797,3,0},{135,3,0},{137,3,0},{107,3,0},{139,3,0},{267,3,0},
    {806,3,0},{497,3,0},{533,3,0},{389,3,0},{125,3,0},{126,3,0},{105,3,0},{112,3,0},
    /* 4: the Tuffle revenge and the Saiyans' worst enemies */
    {140,4,1},{757,4,0},{124,4,0},{133,4,0},{117,4,0},{144,4,0},{255,4,0},{426,4,0},{147,4,0},{138,4,0},
};

static unsigned lg_rand(void) {
    unsigned x = (unsigned)sLgSeed;
    if (x == 0) x = 0x6D2B79F5u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    sLgSeed = (int)x;
    return x;
}

static int lg_costume(int chara) {
    int tries, c;
    for (tries = 0; tries < 4; tries++) {
        c = (int)(lg_rand() % 6u);
        if (Port_ModSelectCostumeOk(chara, c)) return c;
    }
    return Port_ModSelectCostumeOk(chara, 0) ? 0 : -1;
}

static void lg_clear(void) { sLgN = 0; sLgOwners = 0; memset(sLg, 0, sizeof(sLg)); }

/* After the draft's own extras: fill the Raichi team(s). */
static void lg_setup(void) {
    extern long long Port_CharaPowerValue(int, int);
    MsPick p;
    int i, k, owners = 0, ownerActor[2], ownerTeam[2], teamSize[2], total = sMsPlan.total;
    lg_clear();
    if (!Port_Setting("r27_lychee_ghosts", 1) || Port_ScenarioActive() || sMsPlan.mode == 2) return;
    for (i = 0; i < total && owners < 2; i++) {
        int slot = MS_RootSlot(&sMsPlan, i);
        if (!Port_ModSelectPlan(&p, i) || p.chara != 277 || slot < 0) continue;
        ownerActor[owners] = i; ownerTeam[owners] = MS_Side(&sMsPlan, slot); owners++;
    }
    if (!owners) return;
    sLgSeed = (int)time(NULL) ^ 0x2545F491;
    for (k = 0; k < owners; k++) {
        long long rival = 0;
        int n, want, picked = 0, used[sizeof(kLgCatalog) / sizeof(kLgCatalog[0])] = {0}, top = 0, pass;
        teamSize[k] = 0;
        for (i = 0; i < total; i++) {
            int slot = MS_RootSlot(&sMsPlan, i), side = slot >= 0 ? MS_Side(&sMsPlan, slot) : -1;
            if (!Port_ModSelectPlan(&p, i)) continue;
            if (side == ownerTeam[k]) teamSize[k]++;
            else { long long pw = Port_CharaPowerValue(p.chara, p.costume); if (pw > rival) rival = pw; }
        }
        for (i = 0; i < sLgN; i++) if (sLg[i].owner == ownerActor[k]) teamSize[k]++;
        want = 10 - teamSize[k];
        n = PORT_FIGHTER_MAX - 2 - sFightCount;
        if (want > n) want = n;
        if (want <= 0) { fprintf(stderr, "bt3: lychee ghosts: no free fighter slot for actor%d\n", ownerActor[k]); continue; }
        if (rival <= 0) rival = 1000;
        /* pass 0: in the band (0.3x..1.5x the strongest rival); pass 1: the nearest ones; pass 2: repeats of minions */
        for (pass = 0; pass < 3 && picked < want; pass++) {
            int level;
            for (level = 1; level <= 4 && picked < want; level++) {
                int order[sizeof(kLgCatalog) / sizeof(kLgCatalog[0])], m = 0, a, b;
                for (i = 0; i < (int)(sizeof(kLgCatalog) / sizeof(kLgCatalog[0])); i++) if (kLgCatalog[i].level == level) order[m++] = i;
                /* canon first, the rest shuffled */
                for (a = m - 1; a > 0; a--) { b = (int)(lg_rand() % (unsigned)(a + 1)); int t = order[a]; order[a] = order[b]; order[b] = t; }
                for (a = 0, b = 0; a < m; a++) if (kLgCatalog[order[a]].canon) { int t = order[a]; order[a] = order[b]; order[b] = t; b++; }
                for (a = 0; a < m && picked < want; a++) {
                    const LgEntry *e = &kLgCatalog[order[a]];
                    long long pw;
                    int costume, inBand;
                    if (level == 4 && top) break;
                    if (pass < 2 && used[order[a]]) continue;
                    if (pass == 2 && level > 1) break;
                    costume = lg_costume(e->chara);
                    if (costume < 0) continue;
                    pw = Port_CharaPowerValue(e->chara, costume);
                    inBand = pw * 10 >= rival * 3 && pw * 10 <= rival * 15;
                    if (pass == 0 && !inBand) continue;
                    if (pass == 1 && (pw * 50 < rival || pw > rival * 5)) continue; /* nearest: 0.02x..5x */
                    if (!fight_add(e->chara, costume, ownerTeam[k], -1, -1)) continue;
                    sFight[sFightCount - 1].pad = -1;
                    used[order[a]] = 1;
                    if (level == 4) top = 1;
                    sLg[sLgN].actor = 1 + sFightCount; /* extra k is actor k + 2 */
                    sLg[sLgN].chara = e->chara; sLg[sLgN].level = level; sLg[sLgN].owner = ownerActor[k]; sLg[sLgN].state = 0;
                    sLgN++; picked++;
                    if (sLgN >= LG_MAX) break;
                }
            }
        }
        sLgOwner[sLgOwners++] = ownerActor[k];
        fprintf(stderr, "bt3: lychee ghosts: actor%d (team %d) gets %d ghosts against a %lld rival\n", ownerActor[k], ownerTeam[k], picked, rival);
        for (i = 0; i < sLgN; i++) if (sLg[i].owner == ownerActor[k]) fprintf(stderr, "bt3: lychee ghost actor%d chara %d level %d\n", sLg[i].actor, sLg[i].chara, sLg[i].level);
    }
}

void Port_LycheeGhostRoundReset(void) {
    int i;
    for (i = 0; i < sLgN; i++) { sLg[i].state = 0; sLg[i].downAt = 0; }
    memset(sLgHate, 0, sizeof(sLgHate)); memset(sLgLastHp, 0, sizeof(sLgLastHp)); memset(sLgNextAt, 0, sizeof(sLgNextAt));
    memset(sLgOpened, 0, sizeof(sLgOpened)); sLgFrame = 0;
    for (i = 0; i < 16; i++) sLgForm[i] = -1;
}

/* ---- in the fight ---- */
extern void *BtlChar_Get(int);
extern void *BtlMember_GetActive(void *);
extern void *BtlChar_GetPos(void *);
extern int BtlChar_GetCount(void);
extern int Port_IsEnemy(int, int);
extern int Port_StoryReviveActor(int, int);
extern int Port_FighterObjId(int);
extern void *BtlObj_Get(int);
extern void BtlObj_SetPartVisible(void *, unsigned, int);
extern void BtlCtrl_ClearHidden(int);
extern void BtlCtrl_SetPos(int, void *);
extern void BtlAiMgr_ResetSide(int);
extern int gPortTarget[];

static int lg_hp(int a, int max) {
    void *c = BtlChar_Get(a), *m = c ? BtlMember_GetActive(c) : NULL;
    return m ? *(int *)((unsigned char *)m + (max ? 0x44 : 0x40)) : 0;
}
static int lg_chara(int a) {
    void *c = BtlChar_Get(a), *m = c ? BtlMember_GetActive(c) : NULL;
    return m ? *(int *)m : -1; /* BtlMember.chara is its first field */
}
static void lg_park(LgGhost *g, int gone) {
    void *o;
    int id;
    g->state = gone ? 2 : 0;
    id = Port_FighterObjId(g->actor);
    o = id >= 0 ? BtlObj_Get(id) : NULL;
    if (o) BtlObj_SetPartVisible(o, 0, 0);
}

static int lg_summon(int owner, int idx, int standing) {
    LgGhost *g = &sLg[idx];
    void *oc = BtlChar_Get(owner), *o;
    float *op = oc ? (float *)BtlChar_GetPos(oc) : NULL, pos[4];
    int hpMax, id;
    if (!op) return 0;
    g->state = 1; /* no longer parked: Port_ExtraConsumedUpdate leaves it alone */
    hpMax = lg_hp(g->actor, 1);
    if (!Port_StoryReviveActor(g->actor, hpMax > 0 ? hpMax * 60 / 100 : 0)) { g->state = 0; return 0; }
    {
        static const float dx[6] = {9, -9, 0, 7, -7, 0}, dz[6] = {0, 0, 9, -7, -7, -9};
        pos[0] = op[0] + dx[standing % 6]; pos[1] = op[1]; pos[2] = op[2] + dz[standing % 6]; pos[3] = 1.0f;
    }
    BtlCtrl_SetPos(g->actor, pos);
    BtlCtrl_ClearHidden(g->actor);
    id = Port_FighterObjId(g->actor);
    o = id >= 0 ? BtlObj_Get(id) : NULL;
    if (o) BtlObj_SetPartVisible(o, 0, 1);
    BtlAiMgr_ResetSide(g->actor);
    g->downAt = 0;
    fprintf(stderr, "bt3: lychee summons ghost %d (actor%d, level %d) frame %d\n", g->chara, g->actor, g->level, sLgFrame);
    return 1;
}

/* Every fight frame (Port_FormExhaustionTick). */
void Port_LycheeGhostTick(void) {
    int k, i, n = BtlChar_GetCount();
    if (!sLgN) return;
    sLgFrame++;
    if (n > 16) n = 16;
    for (k = 0; k < sLgOwners && k < 2; k++) {
        int owner = sLgOwner[k], hp = lg_hp(owner, 0), hpMax = lg_hp(owner, 1), standing = 0, saiyans = 0, threat = -1;
        long long rival = 0;
        float best = 1e30f, *op;
        void *oc = BtlChar_Get(owner);
        op = oc ? (float *)BtlChar_GetPos(oc) : NULL;
        if (hp <= 0) { /* his creations fade with him */
            for (i = 0; i < sLgN; i++) if (sLg[i].owner == owner && sLg[i].state == 1) { lg_park(&sLg[i], 1); fprintf(stderr, "bt3: lychee ghost actor%d fades (Raichi down)\n", sLg[i].actor); }
            continue;
        }
        for (i = 0; i < n; i++) {
            int c;
            if (!Port_IsEnemy(owner, i) || Port_FusionConsumedActor(i) || lg_hp(i, 0) <= 0) continue;
            c = lg_chara(i);
            if (lg_saiyan(c)) saiyans++;
            { extern long long Port_ActorEffectivePower(int); long long pw = Port_ActorEffectivePower(i); if (pw > rival) rival = pw; }
            if (sLgForm[i] >= 0 && c != sLgForm[i]) sLgHate[k] += lg_saiyan(c) ? 150 : 100; /* a rival changed form */
            sLgForm[i] = c;
            if (op) {
                void *ec = BtlChar_Get(i);
                float *ep = ec ? (float *)BtlChar_GetPos(ec) : NULL;
                if (ep) { float dx = ep[0] - op[0], dy = ep[1] - op[1], dz = ep[2] - op[2], d = dx * dx + dy * dy + dz * dz; if (d < best) { best = d; threat = i; } }
            }
        }
        if (saiyans > 3) saiyans = 3;
        /* hate, in tenths */
        if (sLgFrame % 60 == 0) sLgHate[k] += 5 + saiyans * 10;
        if (sLgLastHp[k] > 0 && hpMax > 0 && hp < sLgLastHp[k]) sLgHate[k] += (sLgLastHp[k] - hp) * 2000 / hpMax; /* +2 per 1% */
        sLgLastHp[k] = hp;
        if (sLgHate[k] > 1000) sLgHate[k] = 1000;
        /* standing ghosts: fade the fallen, guard Raichi */
        for (i = 0; i < sLgN; i++) {
            LgGhost *g = &sLg[i];
            if (g->owner != owner || g->state != 1) continue;
            if (lg_hp(g->actor, 0) <= 0) {
                if (!g->downAt) g->downAt = sLgFrame;
                else if (sLgFrame - g->downAt > 90) { lg_park(g, 1); fprintf(stderr, "bt3: lychee ghost actor%d fades (down)\n", g->actor); }
                continue;
            }
            standing++;
            if (threat >= 0 && best < 45.0f * 45.0f) gPortTarget[g->actor] = threat; /* defend Raichi */
        }
        /* the opening wave, then one by one with the hate */
        if (!sLgOpened[k] && sLgFrame >= 60) {
            int wave = 1 + (saiyans > 0) + (rival >= 10000000LL), done = 0;
            sLgOpened[k] = 1;
            for (i = 0; i < sLgN && done < wave; i++) if (sLg[i].owner == owner && sLg[i].state == 0 && lg_summon(owner, i, standing + done)) done++;
            sLgNextAt[k] = sLgFrame + 480;
            fprintf(stderr, "bt3: lychee opening wave %d (saiyans %d, rival %lld)\n", done, saiyans, rival);
        } else if (sLgOpened[k] && sLgHate[k] >= 250 && sLgFrame >= sLgNextAt[k] && standing < 4) {
            for (i = 0; i < sLgN; i++) if (sLg[i].owner == owner && sLg[i].state == 0) {
                if (lg_summon(owner, i, standing)) { sLgHate[k] -= 250; sLgNextAt[k] = sLgFrame + 480; }
                break;
            }
        }
    }
}
