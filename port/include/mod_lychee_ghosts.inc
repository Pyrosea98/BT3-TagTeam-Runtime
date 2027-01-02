/* Round 27: Dr. Lychee / Raichi (277) and his ghost warriors (the Hatchiyack ghosts of "Plan to Eradicate the
   Saiyans"). Included by plat_fighters.c after fight_add.

   Raichi himself: the select shows (and the CPU reads) 86 units, so rivals never power up because of him and his own
   blows stay at 86 units; his defence (percent armour), health and his ghosts follow the costume's version:
     Traje 1 100MM | Traje 2 10MM | Traje 3 2B | Traje 4 20B | Traje 5 200B | Traje 6 500B.
   Only the 200B and 500B versions call Dragon Ball Super villains (levels 5 and 6).

   Set-up (modern select fights; never online, replays, Dragon History, scenarios or Beta 2.5; r27_lychee_ghosts=0
   turns it off). Every free fighter slot of Raichi's team (10 a team, 16 a fight: the engine's limit of loaded
   fighters) is loaded with a parked ghost (the Dragon History reserve mechanism: hidden, frozen under the stage, no
   HUD, no target, not counted for the end of the fight). The casting scores every catalogue entry the version allows:
     + inside 0.3x..1.5x the strongest rival's power (the nearest the better), the special's own ghosts first,
     + the squad that answers the rivals (Saiyan rivals: Saiyan ghosts, Tuffle revenge and the Saiyan hunters),
     - a third ghost of the same squad, a random part so no two fights cast alike,
     at most a third of the cast from the two top levels it reaches, a random selectable costume each.

   The director (every half second): a hate meter (time +1/s, +1/s more per Saiyan rival standing up to 3; Raichi's
   lost health +3 per 1%; a rival changing form +10, +15 for a Saiyan) pays 20 per ghost. How many should stand: two
   per rival standing, +1 under half health, +1 under a quarter, capped by the version. Which ghost: the one whose
   power best answers the strongest rival standing (aiming at 0.6x early, up to 1.3x with the hate or Raichi low).
   Opening wave: 1, +1 with Saiyan rivals, +1 with more than one rival, +1 when a rival out-powers the version.
   Emergency: Raichi under 30% with nobody standing calls one at once (every 10 s).
   A fallen ghost fades; 20 s later Hatchiyack can re-form it (10% less health each time, 35% at least), so the
   number of ghosts a fight sees has no limit, only how many are loaded. Raichi's fall takes all of them.
   Standing ghosts guard Raichi: whoever comes near him (or keeps hitting him) is their target.

   Round 27: XXI (754, Multiverse U.5) owns the same mechanic: the Devourer of Worlds and the warriors he enslaved
   (Janemba first, as in the comic). Trajes 1..3 at 800MM (normal, Mec. Raichi Multiverse, Mec. Raichi Total), Trajes
   4..6 the same three at 20B (800000 health). At 800MM his casting sits where Raichi's 2B version does (up to level
   4, 65% ghosts, 4 standing); at 20B up to level 5 (70%, 5 standing). "Mec. Raichi Multiverse": only Multiverse and
   original Dragon Ball and Z warriors; Traje 4 "Mec. Raichi Total": the whole catalogue up to level 4. Both favour Janemba, then
   the Multiverse. He fights the way he does in the comic (ct_plan): patient behind his thralls, he strikes himself
   to finish a weakened rival or once nobody of his stands. No Hatchiyack dome: he takes his damage. */

/* Round 27: the hate economy (DB Multiverse: against Vegeta U.13 Raichi tests him with the Frost demons, throws the
   whole Saiyan race at him "as planned, I haven't used my strongest ghosts yet", and only then Broly; "Hatred is an
   energy I can manage freely"; Broly "cannot be summoned again anytime soon").
   - A summon costs hate by level: 6 / 10 / 16 / 24 / 32 / 40 (levels 1..6).
   - The cast keeps 1-2 fodder ghosts (the lowest levels, Saiyans against Saiyans) on top of the ones that answer the rival.
   - Strike: the strongest ready ghost once the rival is worn (under 60% health, or just dropped a form, or Raichi
     under 40%) or the hate is near full, and he can pay it.
   - Reserve: a strong ghost (half the rival or more) waits for that moment; meanwhile only fodder, and only with
     the reserve still covered.
   - Attrition: when nothing of his can answer the rival, cheap ghosts wear him down (ki, stamina, time).
   - A level 4+ ghost who fell needs 40 s to re-form (20 s the rest). The opening wave and the emergency are free. */
#include <time.h>
int Port_FusionConsumedActor(int who);
long long Port_LycheeDefensePower(int costume); /* plat_fighters.c */
#define LG_MAX 14
typedef struct LgGhost { int actor, chara, costume, level, owner, state, downAt, reforms, calls, fodder, squad, summonAt, fell, spent; long long power; } LgGhost; /* calls: summons in this match, rematches included */ /* state 0 parked, 1 standing, 2 fallen */
static LgGhost sLg[LG_MAX];
static int sLgN, sLgOwners, sLgFrame, sLgSeed;
static int sLgKind[2]; static long long sLgPow[2]; /* 0 Raichi, 1 XXI Multiverse, 2 XXI Total; the owner's power */
static int sLgOwner[2], sLgVer[2], sLgHate[2], sLgLastHp[2], sLgNextAt[2], sLgOpened[2], sLgEmergAt[2], sLgHurtAt[2];
static int sLgForm[16];
static int sLgChargeUntil[2], sLgChargeTgt[2], sLgChargeAt[2]; /* round 27: the all-out charge */
static int sLgRoomLog[2], sLgOwnSide[2] = {1, 1};
/* Round 27: what the fights taught, kept in bt3_lychee_memory.txt beside the game:
   perf <fighters on the field> <sum of fight fps x10> <samples>   -> the field cap this PC can carry
   ghost <chara> <summons> <frames standing>                      -> ghosts that last are preferred a little */
#define LG_MEM_CHARA 2048
static int sLgMemLoaded, sLgMemDirty, sLgPfSum[17], sLgPfN[17];
static unsigned short sLgLifeN[LG_MEM_CHARA]; static int sLgLifeSum[LG_MEM_CHARA];
static void lg_mem_load(void) {
    FILE *f; char kind[16]; int a, b, c;
    if (sLgMemLoaded) return;
    sLgMemLoaded = 1;
    f = fopen("bt3_lychee_memory.txt", "r");
    if (!f) return;
    while (fscanf(f, "%15s %d %d %d", kind, &a, &b, &c) == 4) {
        if (!strcmp(kind, "perf") && a >= 0 && a <= 16 && c >= 0) { sLgPfSum[a] = b; sLgPfN[a] = c; }
        else if (!strcmp(kind, "ghost") && a >= 0 && a < LG_MEM_CHARA && b >= 0) { sLgLifeN[a] = (unsigned short)(b > 60000 ? 60000 : b); sLgLifeSum[a] = c; }
    }
    fclose(f);
}
static void lg_mem_save(void) {
    FILE *f; int i;
    if (!sLgMemDirty) return;
    sLgMemDirty = 0;
    f = fopen("bt3_lychee_memory.txt", "w");
    if (!f) return;
    for (i = 0; i <= 16; i++) if (sLgPfN[i]) fprintf(f, "perf %d %d %d\n", i, sLgPfSum[i], sLgPfN[i]);
    for (i = 0; i < LG_MEM_CHARA; i++) if (sLgLifeN[i]) fprintf(f, "ghost %d %d %d\n", i, sLgLifeN[i], sLgLifeSum[i]);
    fclose(f);
}
static void lg_mem_perf(int active, int fps10) {
    if (active < 0 || active > 16) return;
    if (sLgPfN[active] >= 400) { sLgPfSum[active] /= 2; sLgPfN[active] /= 2; } /* the recent fights weigh more */
    sLgPfSum[active] += fps10; sLgPfN[active]++; sLgMemDirty = 1;
}
static void lg_mem_life(int chara, int frames) {
    if (chara < 0 || chara >= LG_MEM_CHARA || frames < 0) return;
    if (frames > 30 * 300) frames = 30 * 300;
    if (sLgLifeN[chara] >= 50) { sLgLifeSum[chara] /= 2; sLgLifeN[chara] /= 2; }
    sLgLifeSum[chara] += frames; sLgLifeN[chara]++; sLgMemDirty = 1;
}
/* Round 27: 6 fighters unless this PC proved slow below that (under 26.5 fight fps over 4+ samples); a larger field
   that proved smooth raises it (up to 9). A size never seen does not count against it (it was stuck at 4 when only
   4-fighter fights had been measured: Raichi against four got one ghost). */
static int lg_mem_field_max(void) {
    int c, cap = 6;
    for (c = 4; c <= 6; c++) if (sLgPfN[c] >= 4 && sLgPfSum[c] / sLgPfN[c] < 265) { cap = c > 4 ? c - 1 : 4; break; }
    if (cap == 6) for (c = 7; c <= 9; c++) { if (sLgPfN[c] >= 4 && sLgPfSum[c] / sLgPfN[c] >= 265) cap = c; else break; }
    return cap;
}
/* A small pull toward ghosts that stood long (over 20 s on average), away from the ones that fell at once. */
static int lg_mem_bonus(int chara) {
    int s;
    if (chara < 0 || chara >= LG_MEM_CHARA || sLgLifeN[chara] < 2) return 0;
    s = sLgLifeSum[chara] / sLgLifeN[chara] / 30 - 20;
    return s > 20 ? 20 : s < -20 ? -20 : s;
}
static long long sLgPerfT0; static int sLgPerfCut, sLgRoom[2] = {6, 6}, sLgRecallAt[2];
static long long sLgRivPow[16]; static int sLgWornAt[2], sLgSurgeAt[2]; /* round 27: a rival who fused or transformed far up */ /* round 27: a rival who dropped a form is worn out for a while */

/* Raichi's versions: costume -> label, health, top catalogue level, ghost health %, frames between calls, standing cap */
typedef struct LgVersion { const char *power; int health, maxLevel, ghostHp, respite, standing; } LgVersion;
static const LgVersion kLgVer[6] = {
    {"100MM", 500000, 4, 60, 420, 4}, {"10MM", 400000, 3, 55, 480, 3}, {"2B", 600000, 4, 65, 390, 4},
    {"20B", 700000, 4, 70, 360, 5}, {"200B", 850000, 5, 75, 330, 5}, {"500B", 1000000, 6, 80, 300, 6},
};
static const LgVersion *lg_version(int costume) { return &kLgVer[costume >= 0 && costume < 6 ? costume : 0]; }
static const LgVersion kLgXxi = {"800MM", 550000, 4, 65, 390, 4}, kLgXxiHi = {"20B", 800000, 5, 70, 360, 5},
    kLgXxiFull = {"20B Full", 800000, 6, 75, 330, 6}; /* XXI: 800MM / 20B / Traje 7 Full Total: up to the gods */
static const LgVersion *lg_xxi_version(int costume) { return costume == 6 ? &kLgXxiFull : costume >= 3 ? &kLgXxiHi : &kLgXxi; }
/* Round 35/36: Shantsa (652, Universe 4) owns the mechanic too: his illusion field (Dragon Ball Super, Tournament of
   Power). Like Raichi he reads (and hits) as 90 units; his defence and health follow the costume's version, never
   above 100MM; the illusions follow Raichi's scale (Traje 1 calls like Raichi 10MM ... Traje 6 like Raichi 500B):
     Traje 1 10MM nv.3 | 2 25MM nv.4 | 3 50MM nv.4 | 4 75MM nv.4 | 5 100MM nv.5 | 6 100MM nv.6.
   Illusions are of almost anyone (illusions need no death): Raichi's catalogue plus the whole roster, the erased
   universes (9, 10, 2, 6) and the rivals' own era first; never the angels, Zeno and his guards, the Great Priest,
   giants, other summoners, non-fighters or anyone on the field.
   His own rules: concentration (a blow of 8% of his health in a second dispels one illusion; while he is being hit he
   cannot raise new ones) and distance (far from every rival, over 40 units, the illusions mend 1% a second; with a
   rival on top of him, under 12, they fray 2% a second). He hides behind them and finishes worn rivals himself. */
static const LgVersion kShzVer[6] = {
    {"10MM", 350000, 3, 55, 420, 3}, {"25MM", 400000, 4, 60, 400, 4}, {"50MM", 450000, 4, 65, 390, 4},
    {"75MM", 500000, 4, 70, 360, 5}, {"100MM", 550000, 5, 75, 330, 5}, {"100MM", 600000, 6, 80, 300, 6},
};
static const int kShzRaichiRef[6] = {1, 0, 2, 3, 4, 5}; /* the Raichi version whose ghost scale each Traje uses */
static const LgVersion *lg_shz_version(int costume) { return &kShzVer[costume >= 0 && costume < 6 ? costume : 0]; }
static long long lg_shz_ref(int v) { return Port_LycheeDefensePower(kShzRaichiRef[v >= 0 && v < 6 ? v : 0]); }
const char *Port_ShantsaVersionLabel(int costume) { return lg_shz_version(costume)->power; }
int Port_ShantsaHealth(int costume) { return lg_shz_version(costume)->health; }
const char *Port_ShantsaCostumeLabel(int costume, int es) {
    static char b[96];
    static const char *const kEs[7] = {"", "", "", "villanos Z", "GT y Baby", "villanos de Super", "dioses"};
    static const char *const kEn[7] = {"", "", "", "Z villains", "GT and Baby", "Super villains", "gods"};
    static const char *const kPow[6] = {"10 MM", "25 MM", "50 MM", "75 MM", "100 MM", "100 MM"};
    int v = costume >= 0 && costume < 6 ? costume : 0, lv = kShzVer[v].maxLevel;
    snprintf(b, sizeof b, es ? "%s \xC2\xB7 ilusiones nv. %d (%s)" : "%s \xC2\xB7 illusions lv. %d (%s)", kPow[v], lv, es ? kEs[lv] : kEn[lv]);
    return b;
}
static const LgVersion *lg_kind_version(int kind, int costume) { return kind == 3 ? lg_shz_version(costume) : kind ? lg_xxi_version(costume) : lg_version(costume); }
static const LgVersion *lg_owner_version(int k) { return lg_kind_version(sLgKind[k], sLgVer[k]); }
/* 0 Raichi, 1 XXI Mec. Raichi Multiverse (Trajes 2 / 5), 2 XXI Mec. Raichi Total (Trajes 3 / 6), -1 no owner */
static int lg_is_owner(int chara, int costume) { return chara == 652 ? 3 : chara == 277 ? 0 : (chara == 754 && costume == 6) ? 2 : (chara == 754 && costume >= 0 && costume <= 5 && costume % 3) ? costume % 3 : -1; }
/* XXI's favourites: Janemba, then the Multiverse. Traje 3 only takes Multiverse and Z warriors. */
static int lg_multiverse(int c) {
    return (c >= 480 && c <= 523) || (c >= 751 && c <= 781) || (c >= 796 && c <= 806) || c == 735 || c == 737 || c == 783 || c == 728 || c == 793 || c == 794 /* round 29f: Freezer (U.8) forms */ || (c >= 809 && c <= 820); /* round 30 */
}
static int lg_z(int c) {
    static const short z[] = {91, 119, 153, 192, 198, 203, 204, 205, 206, 207, 209, 210, 212, 242, 251, 252, 253, 254, 257, 262, 263,
                              265, 267, 323, 324, 325, 335, 338, 568, 569, 570, 571, 572, 573, 574, 575, 585, 588, 596, 597, 620,
                              727, 733, 734, 738, 744, 745, 746, 747, 748};
    int i;
    if (c < 140 && c != 76) return 1; /* stock Z and original Dragon Ball villains */
    if (c == 148 || c == 150 || c == 151 || c == 152 || c == 154 || c == 155 || c == 279 || c == 333) return 1; /* original Dragon Ball: Tao Pai Pai, General Blue, Devilman, Pilaf, Piccolo Daimao and his sons */
    for (i = 0; i < (int)(sizeof(z) / sizeof(z[0])); i++) if (z[i] == c) return 1;
    return 0;
}
static int lg_janemba(int c) { return c == 137 || c == 138; }
const char *Port_LycheeVersionLabel(int costume) { return lg_version(costume)->power; }
int Port_LycheeHealth(int costume) { return lg_version(costume)->health; }

/* Round 27: giant forms (great apes, giant Slug, Hildegarn, Gran Mono Baby, giant Cell, Bergamo, Ribrianne, Gomah, King
   Cold, Watagash, Cold = Ginyu 6a forma...) fill the screen: Raichi's ghosts never take them. */
static int lg_giant(int c) {
    static const short g[] = {30, 124, 139, 143, 169, 174, 175, 188, 196, 228, 289, 299, 318, 328, 361, 496, 509, 576, 577, 592,
                              594, 604, 608, 609, 645, 720, 721, 722, 766, 802, 78, 319};
    int i;
    for (i = 0; i < (int)(sizeof(g) / sizeof(g[0])); i++) if (g[i] == c) return 1;
    return 0;
}
/* Round 27ar: ghosts that keep the form they were called in: Kale berserk (never calmed, never further) and
   Ribrianne (never the giant). */
static int lg_fixed_form(int c) { return c == 370 || c == 603; }
int Port_LycheeGhostFixedForm(int actor) {
    int i;
    for (i = 0; i < sLgN; i++) if (sLg[i].actor == actor) return lg_fixed_form(sLg[i].chara);
    return 0;
}
int Port_LycheeGhostFormBlocked(int actor, int chara, int costume, int index, int slotId) {
    extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
    int k, dest;
    for (k = 0; k < sLgN; k++) if (sLg[k].actor == actor) break;
    if (k >= sLgN || actor < 0) return 0;
    if (lg_fixed_form(sLg[k].chara)) return 1;
    dest = Port_Beta8FormSlotTargetForCostume(chara, costume, index, slotId);
    return lg_giant(dest) || lg_giant(slotId);
}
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

/* Saiyans: stock ids, the Beta 2.5 block (330..417 in the Beta 8 roster), the Super stock 418..450, mod ones. */
static int lg_saiyan(int c) {
    if ((c >= 0 && c <= 21) || (c >= 29 && c <= 54) || c == 57 || c == 63 || (c >= 71 && c <= 78) || c == 80 || c == 81 ||
        c == 121 || c == 122 || (c >= 131 && c <= 133) || c == 159 || c == 160) return 1;
    if (c == 330 || c == 331 || c == 332 || c == 334 || (c >= 339 && c <= 342) || (c >= 344 && c <= 349) || c == 352 ||
        c == 353 || c == 354 || c == 358 || (c >= 361 && c <= 366) || c == 368 || (c >= 370 && c <= 372) || c == 377 ||
        (c >= 379 && c <= 382) || c == 384 || c == 386 || c == 393 || (c >= 396 && c <= 399) || c == 401 || c == 402 ||
        c == 408 || c == 411 || c == 412) return 1;
    if ((c >= 418 && c <= 425) || (c >= 430 && c <= 434) || (c >= 440 && c <= 443) || (c >= 445 && c <= 450)) return 1;
    if (c == 200 || c == 221 || c == 223 || c == 329 || c == 612 || c == 746 || (c >= 549 && c <= 553) || (c >= 560 && c <= 575) ||
        (c >= 585 && c <= 595) || (c >= 613 && c <= 619) || (c >= 729 && c <= 732) || c == 795) return 1;
    return 0;
}

/* Squads */
enum { SQ_FREEZER = 1, SQ_SAIYAN, SQ_MOVIE, SQ_ANDROID, SQ_BUU, SQ_GT, SQ_HUNTER, SQ_SUPER, SQ_GOD };
typedef struct LgEntry { short chara, level, squad, canon, fixc; } LgEntry; /* fixc: costume + 1, 0 = random */
/* Villains, enemies and fighters who died at some point of the story. canon: the special's own ghosts (Turles, Slug,
   Freezer, Cooler), Baby (the Tuffle revenge) and Hatchiyack's warrior. */
static const LgEntry kLgCatalog[] = {
    /* 1: henchmen, the Ginyu Force, Vegeta's Saiyans humbled, minor villains */
    {79,1,SQ_FREEZER,0},{99,1,SQ_FREEZER,0},{98,1,SQ_FREEZER,0},{85,1,SQ_FREEZER,0},{84,1,SQ_FREEZER,0},{82,1,SQ_FREEZER,0},
    {86,1,SQ_FREEZER,0},{87,1,SQ_FREEZER,0},{816,1,SQ_FREEZER,0},{817,1,SQ_FREEZER,0},{818,1,SQ_FREEZER,0},{819,1,SQ_FREEZER,0}, /* round 30: the Ginyu Force (U.8) */{88,1,SQ_FREEZER,0},{89,1,SQ_FREEZER,0},{90,1,SQ_FREEZER,0},
    {77,1,SQ_SAIYAN,0},{80,1,SQ_SAIYAN,0},{29,1,SQ_SAIYAN,0},{746,1,SQ_SAIYAN,0},{571,1,SQ_SAIYAN,0},
    {747,1,SQ_MOVIE,0},{744,1,SQ_MOVIE,0},{745,1,SQ_MOVIE,0},{148,1,SQ_MOVIE,0},{150,1,SQ_MOVIE,0},{109,1,SQ_ANDROID,0},
    {578,1,SQ_FREEZER,0},{579,1,SQ_FREEZER,0},{791,1,SQ_FREEZER,0},{698,1,SQ_ANDROID,0},{699,1,SQ_ANDROID,0}, /* round 27: Abo, Kado, Sorbet, Magenta, Carmine */
    {152,1,SQ_MOVIE,0},{333,1,SQ_MOVIE,0},{151,1,SQ_MOVIE,0},{154,1,SQ_MOVIE,0},{279,1,SQ_MOVIE,0},{703,1,SQ_FREEZER,0},
    {210,1,SQ_BUU,0},{212,1,SQ_BUU,0},{335,1,SQ_BUU,0},{205,1,SQ_BUU,0},{262,1,SQ_BUU,0},{242,1,SQ_MOVIE,0},{192,1,SQ_MOVIE,0},
    {198,1,SQ_MOVIE,0},{251,1,SQ_MOVIE,0},{209,1,SQ_MOVIE,0},{325,1,SQ_MOVIE,0}, /* round 27o: Pilaf machines, Piccolo Daimao's sons, Devilman, Raspberry, Babidi's men, Wheelo's and Turles' warriors */
    /* 2: Turles and Slug, Freezer's empire, the film villains, the great apes, androids, Saiyan elites */
    {121,2,SQ_MOVIE,1},{123,2,SQ_MOVIE,1},{83,2,SQ_FREEZER,0},{97,2,SQ_FREEZER,0},{596,2,SQ_FREEZER,0},{597,2,SQ_FREEZER,0},
    {524,2,SQ_FREEZER,0},{735,2,SQ_FREEZER,0},{796,2,SQ_FREEZER,0},{737,2,SQ_FREEZER,0},{728,2,SQ_FREEZER,0},{794,2,SQ_FREEZER,0},{793,2,SQ_FREEZER,0}, /* round 29f: Freezer (U.8) 1a-3a */
    {727,2,SQ_FREEZER,0},{806,2,SQ_FREEZER,0},{118,2,SQ_MOVIE,0},{120,2,SQ_MOVIE,0},{129,2,SQ_ANDROID,0},{748,2,SQ_ANDROID,0},
    {134,2,SQ_MOVIE,0},{254,2,SQ_MOVIE,0},{265,2,SQ_MOVIE,0},{257,2,SQ_MOVIE,0},{111,2,SQ_BUU,0},{100,2,SQ_ANDROID,0},
    {104,2,SQ_ANDROID,0},{103,2,SQ_ANDROID,0},{155,2,SQ_MOVIE,0},
    {71,2,SQ_SAIYAN,0},{73,2,SQ_SAIYAN,0},{568,2,SQ_SAIYAN,0},{569,2,SQ_SAIYAN,0},{570,2,SQ_SAIYAN,0},{572,2,SQ_SAIYAN,0},
    {585,2,SQ_SAIYAN,0},{790,2,SQ_MOVIE,0},
    {580,2,SQ_FREEZER,0},{525,2,SQ_FREEZER,0},{782,2,SQ_SUPER,0}, /* Abokado, Shisami, Gryll, early Saganbo */
    {323,2,SQ_SAIYAN,1},{324,2,SQ_SAIYAN,1},{91,2,SQ_FREEZER,0},{203,2,SQ_MOVIE,0},{204,2,SQ_MOVIE,0},{206,2,SQ_FREEZER,0},
    {207,2,SQ_FREEZER,0},{263,2,SQ_FREEZER,0},{252,2,SQ_ANDROID,0},{253,2,SQ_ANDROID,0},{258,2,SQ_GT,0},{264,2,SQ_GT,0},
    {183,2,SQ_GT,0},{269,2,SQ_GT,0},{535,2,SQ_FREEZER,0},{536,2,SQ_FREEZER,0},{537,2,SQ_FREEZER,0},
    {667,2,SQ_SUPER,0},{668,2,SQ_SUPER,0},{540,2,SQ_SUPER,0}, /* the Trio de Danger (U.9), Botamo (U.6) */ /* round 27o: Shorty and Scarface (the special's Saiyans), Freezer 1st form, Slug's and Cooler's men, A14/A15, Myuu's machines, Frost 1st-3rd */
    /* 3: the special's Freezer and Cooler, the great Z villains */
    {94,3,SQ_FREEZER,1},{127,3,SQ_FREEZER,1},{96,3,SQ_FREEZER,0},{95,3,SQ_FREEZER,0},{126,3,SQ_FREEZER,0},{128,3,SQ_FREEZER,0},
    {588,3,SQ_FREEZER,0},{797,3,SQ_FREEZER,0},{798,3,SQ_FREEZER,0},{803,3,SQ_FREEZER,0},{804,3,SQ_FREEZER,0},{764,3,SQ_FREEZER,0},{820,3,SQ_FREEZER,0}, /* round 30: Majin Cooler (U.8) */ /* round 29f: Freezer (U.8) Final / 5a / Majin, Cooler (U.8) level */{800,3,SQ_FREEZER,0},{801,3,SQ_FREEZER,0},
    {125,3,SQ_FREEZER,0},{135,3,SQ_MOVIE,0},{136,3,SQ_MOVIE,0},{137,3,SQ_MOVIE,0},{119,3,SQ_MOVIE,0},{130,3,SQ_ANDROID,0},
    {105,3,SQ_ANDROID,0},{106,3,SQ_ANDROID,0},{107,3,SQ_ANDROID,0},{108,3,SQ_ANDROID,0},{738,3,SQ_ANDROID,0},{267,3,SQ_ANDROID,0},
    {112,3,SQ_BUU,0},{113,3,SQ_BUU,0},{718,3,SQ_BUU,0},{497,3,SQ_MOVIE,0},
    {757,3,SQ_HUNTER,1},
    {545,3,SQ_SUPER,0},{705,3,SQ_SUPER,0},{706,3,SQ_SUPER,0},{707,3,SQ_SUPER,0},{708,3,SQ_SUPER,0},{709,3,SQ_SUPER,0},{710,3,SQ_SUPER,0},{711,3,SQ_SUPER,0},{759,3,SQ_MOVIE,0},{805,3,SQ_MOVIE,0},{733,3,SQ_FREEZER,0},{734,3,SQ_FREEZER,0}, /* Seven-Three, Moro's prisoners, Bujin, Bido, Freezer 5a, Mecha Freezer FP */
    {492,3,SQ_SAIYAN,0},{493,3,SQ_SAIYAN,0},{494,3,SQ_SAIYAN,0},{504,3,SQ_SAIYAN,0},{505,3,SQ_SAIYAN,0},{503,3,SQ_SAIYAN,0},
    {506,3,SQ_SAIYAN,0},{507,3,SQ_SAIYAN,0},{508,3,SQ_SAIYAN,0},{499,3,SQ_SAIYAN,0},{500,3,SQ_SAIYAN,0},{501,3,SQ_SAIYAN,0},
    {502,3,SQ_SAIYAN,0},{390,3,SQ_SUPER,0,3},{498,3,SQ_MOVIE,0},{513,3,SQ_ANDROID,0},{514,3,SQ_MOVIE,0},{515,3,SQ_MOVIE,0},
    {516,3,SQ_SAIYAN,0},{517,3,SQ_SAIYAN,0},{519,3,SQ_BUU,0},{520,3,SQ_BUU,0}, /* Multiverse Saiyans and villains, weak Moro */
    {101,3,SQ_ANDROID,0},{102,3,SQ_ANDROID,0},{322,3,SQ_ANDROID,0}, /* Androids 17 and 18 (the future's killers), 17 of Hell (GT) */
    {153,3,SQ_HUNTER,1},{338,3,SQ_MOVIE,0},{321,3,SQ_ANDROID,0},{261,3,SQ_GT,0}, /* round 27ar: Rage (275) and Naturon (276) Shenron no longer called */{256,3,SQ_BUU,0},
    {259,3,SQ_BUU,0},{620,3,SQ_BUU,0},{712,3,SQ_SUPER,0},{538,3,SQ_FREEZER,0},{539,3,SQ_FREEZER,0},
    {541,3,SQ_SUPER,0},{271,3,SQ_BUU,0},{185,3,SQ_BUU,0},{278,3,SQ_BUU,0}, /* Magetta (U.6), the Tamagami of Daima */ /* round 27o: Hatchiyack, Super Garlic Jr., 17 (GT), Haze/Rage/Naturon, Kuu/Duu, Majin Vegeta, the girls' fusion, Frost Final/100% */
    /* 4: the Tuffle revenge, GT and the worst enemies of the Saiyans */
    {140,4,SQ_HUNTER,1},{141,4,SQ_HUNTER,0},{142,4,SQ_HUNTER,0},{255,4,SQ_HUNTER,0},
    {131,4,SQ_SAIYAN,0},{132,4,SQ_SAIYAN,0},{133,4,SQ_SAIYAN,0},{573,4,SQ_SAIYAN,0},{574,4,SQ_SAIYAN,0},{575,4,SQ_SAIYAN,0},
    {115,4,SQ_BUU,0},{116,4,SQ_BUU,0},{117,4,SQ_BUU,0},{138,4,SQ_MOVIE,0},{144,4,SQ_GT,0},{145,4,SQ_GT,0},{146,4,SQ_GT,0},
    {147,4,SQ_GT,0},{765,4,SQ_ANDROID,0},{754,4,SQ_GT,0},{777,4,SQ_GT,0},
    {546,4,SQ_SUPER,0},{114,4,SQ_BUU,0}, /* Saganbo, Skinny Buu */
    {390,4,SQ_SUPER,0,4},{512,4,SQ_ANDROID,0},{518,4,SQ_SAIYAN,0},{521,4,SQ_BUU,0},{481,4,SQ_BUU,0},
    {272,4,SQ_HUNTER,0},{76,4,SQ_GT,0},{213,4,SQ_GT,0},{260,4,SQ_BUU,0},{268,4,SQ_HUNTER,0},{273,4,SQ_HUNTER,0},{274,4,SQ_ANDROID,0},
    {194,4,SQ_HUNTER,0},{606,4,SQ_SUPER,0},{807,4,SQ_SUPER,0},{607,4,SQ_SUPER,0}, /* round 27o: Baby Goku, Eis/Oceanus, Gomah, Towa, Mira, Cellbuzer, Xicor; Ganos and Bergamo (80MM) from level 5 */
    /* 5 (200B and up): Dragon Ball Super villains */
    {359,5,SQ_SUPER,0},{355,5,SQ_SUPER,0},{357,5,SQ_SUPER,0},{360,5,SQ_SUPER,0},{426,5,SQ_SUPER,0},{436,5,SQ_FREEZER,0},{438,5,SQ_FREEZER,0},{439,5,SQ_FREEZER,0},
    {350,5,SQ_FREEZER,0},{544,5,SQ_SUPER,0},{373,5,SQ_SUPER,0},{428,5,SQ_SUPER,0},{547,5,SQ_ANDROID,0},{548,5,SQ_ANDROID,0},
    {379,5,SQ_SAIYAN,0},{380,5,SQ_SAIYAN,0},{381,5,SQ_SAIYAN,0},{385,5,SQ_SAIYAN,0},{386,5,SQ_SAIYAN,0},{389,5,SQ_SUPER,0},
    {390,5,SQ_SUPER,0},{410,5,SQ_ANDROID,0},{415,5,SQ_HUNTER,0},{388,5,SQ_HUNTER,0},{599,5,SQ_HUNTER,0},{610,5,SQ_HUNTER,0},
    {611,5,SQ_HUNTER,0},{534,5,SQ_HUNTER,0},{533,5,SQ_HUNTER,0},
    /* 6 (500B): the Super gods and their equals */
    {378,6,SQ_GOD,0},{427,6,SQ_GOD,0},{374,6,SQ_GOD,0},{391,6,SQ_GOD,0},{394,6,SQ_HUNTER,0},{403,6,SQ_HUNTER,0},{405,6,SQ_HUNTER,0},
    {404,6,SQ_FREEZER,0},{417,6,SQ_GOD,0},{387,6,SQ_HUNTER,0},{416,6,SQ_ANDROID,0},{382,6,SQ_SAIYAN,0},{395,6,SQ_GOD,0},
    /* Round 27ar: more villains and rivals from the roster (no giants, no heroes) */
    {717,1,SQ_SAIYAN,0},{716,1,SQ_SAIYAN,0},{700,1,SQ_SUPER,0},{702,1,SQ_SUPER,0},{704,1,SQ_SUPER,0}, /* Kid Raditz, Kid Broly, Macki (Heeter), Flayk, Penne Macareni */
    {726,2,SQ_ANDROID,0},{669,2,SQ_SUPER,0},{605,2,SQ_SUPER,0},{783,2,SQ_ANDROID,0}, /* Beta 1, Basil doped, Ganos, Dr. Rotta */
    {542,3,SQ_SUPER,0},{543,3,SQ_SUPER,0},{603,3,SQ_SUPER,0}, /* Saonel and Pirina (U.6); Ribrianne (fixed form: lg_fixed_form) */
    {370,5,SQ_SAIYAN,0}, /* Kale berserk (Legendary Super Saiyan, 500B; fixed form) */
    {647,6,SQ_GOD,0},{662,6,SQ_GOD,0}, /* Quitela and Sidra, the scheming gods of destruction */
};
#define LG_CAT ((int)(sizeof(kLgCatalog) / sizeof(kLgCatalog[0])))

static unsigned lg_rand(void) {
    unsigned x = (unsigned)sLgSeed;
    if (x == 0) x = 0x6D2B79F5u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    sLgSeed = (int)x;
    return x;
}
static int lg_costume(int chara) {
    int tries, c;
    if (chara == 754) return 0; /* XXI as a ghost: the plain 800MM one, never his own thralls' outfits */
    if (chara == 806) return (lg_rand() & 1u) ? 1 : 2; /* round 27: Cold = Ginyu Traje 2 or 3 (never the 6a forma) */
    if (chara == 390) { static const int mc[4] = {0, 1, 5, 6}; c = mc[lg_rand() % 4u]; return Port_ModSelectCostumeOk(390, c) ? c : 0; } /* round 27: Cold = Ginyu up to the Final / 5a forma, never the 6a */
    for (tries = 0; tries < 4; tries++) {
        c = (int)(lg_rand() % 6u);
        if (Port_ModSelectCostumeOk(chara, c)) return c;
    }
    return Port_ModSelectCostumeOk(chara, 0) ? 0 : -1;
}
/* Round 27: look-alikes are never cast together (Abo 578 and Kado 579 stood side by side as two "Raditz"). */
static int lg_twin(int a, int b) { return (a == 578 && b == 579) || (a == 579 && b == 578); }
static int lg_twin_cast(int owner, int chara) {
    int q;
    for (q = 0; q < sLgN; q++) if (sLg[q].owner == owner && lg_twin(sLg[q].chara, chara)) return 1;
    return 0;
}
/* |log10(a/b)| x 100, rough and integer */
static int lg_gap(long long a, long long b) {
    int g = 0;
    if (a <= 0) a = 1;
    if (b <= 0) b = 1;
    while (a > b * 10) { a /= 10; g += 100; }
    while (b > a * 10) { b /= 10; g += 100; }
    return g + (int)(a > b ? (a - b) * 100 / (b * 10) : (b - a) * 100 / (a * 10));
}

#include "roster_era_order.h"
/* Round 36: never an illusion: the angels, Zeno and his guards, the Great Priest, non-fighters, giants, summoners */
static int lg_shz_banned(int ch) {
    extern const char *Port_CharaName(int);
    static const short ids[] = {630, 638, 648, 659, 661, 663, 676, 689, 697, 714, 164, 277, 754, 652};
    static const char *const names[] = {"Whis", "Vados", "Merus", "Zeno", "Gran Sacerdote", "Daishinkan", "Bulma", "Chi-Chi", "Chichi", "Oolong", "Puar"};
    const char *nm = Port_CharaName(ch);
    int i;
    if (lg_giant(ch)) return 1;
    for (i = 0; i < (int)(sizeof(ids) / sizeof(ids[0])); i++) if (ids[i] == ch) return 1;
    if (!nm || !nm[0]) return 1;
    for (i = 0; i < (int)(sizeof(names) / sizeof(names[0])); i++) if (!strncmp(nm, names[i], strlen(names[i]))) return 1;
    return 0;
}
static int lg_root(int ch) { extern int Port_Beta8SelectFormOwner(int); int o = Port_Beta8SelectFormOwner(ch); return o >= 0 ? o : ch; }
/* Round 35/36: Shantsa's cast: Raichi's catalogue, then the whole roster. canon bit 2: erased universes (9, 10, 2, 6),
   bit 4: the era of a rival. Fighters on the field (by family root) are left out. */
static LgEntry sLgShz[2048 + LG_CAT];
static int lg_shz_catalog(const int *fieldRoots, int nField, const int *rivalKeys, int nRival) {
    extern const char *Port_CharaName(int);
    extern long long Port_CharaPowerValue(int, int);
    static const char *const kErased[] = {"(U.9)", "(U.10)", "(U.2)", "(U.6)"};
    int ch, n = 0, j, lv, have, root, key, cap = (int)(sizeof(sLgShz) / sizeof(sLgShz[0]));
    long long pw;
    for (ch = 0; ch < 2048 && n < cap; ch++) {
        const char *nm = Port_CharaName(ch);
        if (lg_shz_banned(ch)) continue;
        root = lg_root(ch);
        for (have = 0, j = 0; j < nField; j++) if (fieldRoots[j] == root) have = 1;
        if (have) continue;
        for (have = -1, j = 0; j < LG_CAT; j++) if (kLgCatalog[j].chara == ch) { have = j; break; }
        if (have >= 0) sLgShz[n] = kLgCatalog[have];
        else {
            if (!Port_ModSelectCostumeOk(ch, 0)) continue;
            pw = Port_CharaPowerValue(ch, 0);
            if (pw <= 0) continue;
            lv = pw < 3000000LL ? 1 : pw < 300000000LL ? 2 : pw < 30000000000LL ? 3 : pw < 3000000000000LL ? 4 : pw < 300000000000000LL ? 5 : 6;
            sLgShz[n].chara = (short)ch; sLgShz[n].level = (short)lv; sLgShz[n].squad = lg_saiyan(ch) ? SQ_SAIYAN : SQ_SUPER;
            sLgShz[n].canon = 0; sLgShz[n].fixc = 1; /* Traje 1 (checked above): no costume roll for the whole roster at load */
        }
        sLgShz[n].canon = 0;
        for (j = 0; j < 4; j++) if (nm && strstr(nm, kErased[j])) sLgShz[n].canon |= 2;
        key = RosterEraKey(root);
        for (j = 0; j < nRival; j++) if (key < 9000 && rivalKeys[j] < 9000 && (key - rivalKeys[j] <= 100 && rivalKeys[j] - key <= 100)) sLgShz[n].canon |= 4;
        n++;
    }
    return n;
}
static void lg_clear(void) { sLgN = 0; sLgOwners = 0; memset(sLg, 0, sizeof(sLg)); }

/* After the draft's own extras: cast the Raichi team(s). */
static void lg_setup(void) {
    extern long long Port_CharaPowerValue(int, int);
    extern int Port_IsBeta25(void);
    MsPick p;
    int i, k, owners = 0, ownerActor[2], ownerTeam[2], ownerCostume[2], ownerKind[2], total = sMsPlan.total;
    lg_clear();
    if (!Port_Setting("r27_lychee_ghosts", 1) || Port_ScenarioActive() || Port_IsBeta25() || sMsPlan.mode == 2) return;
    lg_mem_load();
    for (i = 0; i < total && owners < 2; i++) {
        int slot = MS_RootSlot(&sMsPlan, i);
        if (!Port_ModSelectPlan(&p, i) || lg_is_owner(p.chara, p.costume) < 0 || slot < 0) continue;
        ownerKind[owners] = lg_is_owner(p.chara, p.costume);
        ownerActor[owners] = i; ownerTeam[owners] = MS_Side(&sMsPlan, slot); ownerCostume[owners] = p.costume; owners++;
    }
    if (!owners) return;
    sLgSeed = (int)time(NULL) ^ 0x2545F491;
    for (k = 0; k < owners; k++) {
        const LgVersion *ver = lg_kind_version(ownerKind[k], ownerCostume[k]);
        long long rival = 0, rivalTop, aimAt, ceiling, ownPow = ownerKind[k] == 3 ? lg_shz_ref(ownerCostume[k]) : ownerKind[k] ? Port_CharaPowerValue(754, ownerCostume[k]) : Port_LycheeDefensePower(ownerCostume[k]);
        const LgEntry *cat = kLgCatalog;
        int catN = LG_CAT;
        int verIdx, fodder, main, want, picked = 0, teamSize = 0, rivals = 0, saiyans = 0, squadCount[16] = {0}, topCount = 0, topMax, used[2048 + LG_CAT], rolled[2048 + LG_CAT];
        memset(used, 0, sizeof(used));
        for (i = 0; i < total; i++) {
            int slot = MS_RootSlot(&sMsPlan, i), side = slot >= 0 ? MS_Side(&sMsPlan, slot) : -1;
            if (!Port_ModSelectPlan(&p, i)) continue;
            if (side == ownerTeam[k]) teamSize++;
            else { long long pw = Port_CharaPowerValue(p.chara, p.costume); rivals++; if (lg_saiyan(p.chara)) saiyans++; if (pw > rival) rival = pw; }
        }
        for (i = 0; i < sLgN; i++) if (sLg[i].owner == ownerActor[k]) teamSize++;
        want = 10 - teamSize;
        if (want > PORT_FIGHTER_MAX - 2 - sFightCount) want = PORT_FIGHTER_MAX - 2 - sFightCount;
        if (want > Port_Setting("lychee_ghost_max", 6)) want = Port_Setting("lychee_ghost_max", 6); /* round 64: 12 fighters loaded ran at 23-25 fps */
        if (want <= 0) { fprintf(stderr, "bt3: lychee ghosts: no free fighter slot for actor%d\n", ownerActor[k]); continue; }
        if (rival <= 0) rival = 1000;
        { /* round 27: the rivals' strongest form of their family: the last third of the cast answers it */
            extern int Port_CpuFormTier(int, int *, int *);
            int j, f, t, rf, rt;
            rivalTop = rival;
            for (i = 0; i < total; i++) {
                int slot = MS_RootSlot(&sMsPlan, i);
                if (!Port_ModSelectPlan(&p, i) || (slot >= 0 && MS_Side(&sMsPlan, slot) == ownerTeam[k])) continue;
                if (!Port_CpuFormTier(p.chara, &rf, &rt) || rf <= 0) continue;
                for (j = 0; j < 2048; j++) {
                    long long pw;
                    if (!Port_CpuFormTier(j, &f, &t) || f != rf) continue;
                    /* round 27: forms his outfit cannot take, as in Port_IsFormAllowed (not called here: it drags beta25 into
                       the loader tests). Trunks (DBS) shares a family with 354/358 (250B), which he never takes; his
                       Trajes 5..7 have no SSJ Rage. */
                    if ((rf == 208 && (j == 354 || j == 358)) || (rf == 208 && j == 550 && p.costume >= 4)) continue;
                    pw = Port_CharaPowerValue(j, p.costume);
                    if (pw > rivalTop) rivalTop = pw;
                }
            }
        }
        if (ownerKind[k] == 3) { /* round 35/36: Shantsa's illusions */
            int roots[MS_MAX], keys[MS_MAX], nr = 0, nk = 0;
            for (i = 0; i < total; i++) {
                int slot = MS_RootSlot(&sMsPlan, i);
                if (!Port_ModSelectPlan(&p, i)) continue;
                if (nr < MS_MAX) roots[nr++] = lg_root(p.chara);
                if (slot >= 0 && MS_Side(&sMsPlan, slot) != ownerTeam[k] && nk < MS_MAX) keys[nk++] = RosterEraKey(lg_root(p.chara));
            }
            catN = lg_shz_catalog(roots, nr, keys, nk); cat = sLgShz;
        }
        for (i = 0; i < catN; i++) rolled[i] = cat[i].fixc ? cat[i].fixc - 1 : lg_costume(cat[i].chara);
        if (ownPow <= 0) ownPow = 800000000LL;
        verIdx = ownerCostume[k];
        /* Round 27: a rival who reaches more than 20x the version (Vegetto U.16 8T against Raichi 100MM): the ghosts
           (not Raichi's own health or defence) come from the first version whose power covers a third of that form;
           XXI's 800MM outfits call like his 20B ones. */
        if (rivalTop > ownPow * 20 && ownerKind[k] == 3) { /* round 36: Shantsa: the illusions of the first Traje whose scale
                                                                covers a third of that form (his own health and defence stay) */
            int v;
            for (v = verIdx + 1; v < 6 && lg_shz_ref(v) * 3 < rivalTop; v++) {}
            if (v > 5) v = 5;
            if (v != verIdx) {
                verIdx = v; ver = lg_shz_version(v); ownPow = lg_shz_ref(v);
                fprintf(stderr, "bt3: lychee ghosts: actor%d's illusions rise to the Traje %d scale (rivals reach %lld)\n", ownerActor[k], v + 1, rivalTop);
            }
        }
        if (rivalTop > ownPow * 20 && ownerKind[k] != 3) {
            if (!ownerKind[k]) { /* the weakest version above his that covers a third of that form (the versions are not
                                     in power order: 0 = 100MM, 1 = 10MM), else the strongest */
                int v, best = -1, top = -1;
                for (v = 0; v < 6; v++) {
                    long long dp = Port_LycheeDefensePower(v);
                    if (dp <= ownPow) continue;
                    if (top < 0 || dp > Port_LycheeDefensePower(top)) top = v;
                    if (dp * 3 >= rivalTop && (best < 0 || dp < Port_LycheeDefensePower(best))) best = v;
                }
                if (best >= 0) verIdx = best; else if (top >= 0) verIdx = top;
            }
            else if (verIdx < 3) verIdx += 3;
            if (verIdx != ownerCostume[k]) {
                ver = ownerKind[k] ? lg_xxi_version(verIdx) : lg_version(verIdx);
                ownPow = ownerKind[k] ? Port_CharaPowerValue(754, verIdx) : Port_LycheeDefensePower(verIdx);
                if (ownPow <= 0) ownPow = 20000000000000LL;
                fprintf(stderr, "bt3: lychee ghosts: actor%d's ghosts rise to the %s version (rivals reach %lld)\n", ownerActor[k], ver->power, rivalTop);
            }
        }
        ceiling = ownPow * 3; /* nothing far above his own version */
        if (ownerKind[k] && verIdx == 6) ceiling = Port_LycheeDefensePower(5) * 3; /* XXI Full Total: the gods, as Raichi 500B */
        topMax = (want + 2) / 3;
        fodder = want >= 6 ? 2 : want >= 4 ? 1 : 0; /* round 27: cheap ghosts for the attrition */
        main = want - fodder;
        while (picked < want && sLgN < LG_MAX) {
            int best = -1, bestScore = -1000000, bestCostume = 0, isFodder = picked >= main;
            aimAt = (picked * 3 >= main * 2 && rivalTop > rival) ? (rivalTop < ceiling ? rivalTop : ceiling) : rival;
            long long bestPower = 0;
            for (i = 0; i < catN; i++) {
                const LgEntry *e = &cat[i];
                int score, costume;
                long long pw;
                if (e->level > ver->maxLevel || used[i] || e->chara == 754) continue; /* XXI never casts himself */
                if (lg_twin_cast(ownerActor[k], e->chara)) continue; /* round 27: Abo and Kado look alike (two "Raditz") */
                if (ownerKind[k] == 1 && !lg_multiverse(e->chara) && !lg_z(e->chara)) continue; /* XXI Traje 3: Multiverse, Dragon Ball and Z only */
                if (e->level >= ver->maxLevel - 1 && e->level >= 3 && topCount >= topMax) continue;
                costume = rolled[i];
                if (costume < 0) continue;
                pw = Port_CharaPowerValue(e->chara, costume);
                if (pw <= 0 || pw > ceiling) continue;
                if (isFodder) { /* the lowest levels, weaker than the rival; Saiyans against Saiyans (nostalgia) */
                    if (pw > rival) continue;
                    score = 1000 - e->level * 150 + (saiyans && e->squad == SQ_SAIYAN ? 180 : 0) + (int)(lg_rand() % 320u);
                    if (score > bestScore) { bestScore = score; best = i; bestPower = pw; }
                    continue;
                }
                score = 1000 - lg_gap(pw, aimAt) * 3;                                  /* answers the rival */
                if (pw * 10 >= aimAt * 3 && pw * 10 <= aimAt * 15) score += 300;      /* inside the band */
                if (ownerKind[k] == 1 || ownerKind[k] == 2) { if (lg_janemba(e->chara)) score += 600; else if (lg_multiverse(e->chara)) score += 220; } /* XXI: Janemba, then his Multiverse */
                else if (e->canon) score += 150;
                if (ownerKind[k] == 3) score += ((e->canon & 2) ? 250 : 0) + ((e->canon & 4) ? 120 : 0); /* round 35/36: the erased universes, the rival's era */
                if (saiyans && (e->squad == SQ_SAIYAN || e->squad == SQ_HUNTER)) score += 120;
                if (!saiyans && e->squad == SQ_FREEZER) score += 40;
                if (squadCount[e->squad] >= 2) score -= 160 * (squadCount[e->squad] - 1);
                score += (int)(lg_rand() % 140u);
                (void)costume;
                if (score > bestScore) { bestScore = score; best = i; bestPower = pw; }
            }
            if (best < 0) break;
            used[best] = 1;
            bestCostume = rolled[best];
            if (bestCostume < 0 || !fight_add(cat[best].chara, bestCostume, ownerTeam[k], -1, -1)) continue;
            sFight[sFightCount - 1].pad = -1;
            {
                LgGhost *g = &sLg[sLgN++];
                memset(g, 0, sizeof(*g));
                g->actor = 1 + sFightCount; /* extra k is actor k + 2 */
                g->chara = cat[best].chara; g->costume = bestCostume; g->level = cat[best].level;
                g->owner = ownerActor[k]; g->power = Port_CharaPowerValue(g->chara, bestCostume); g->squad = cat[best].squad;
                if (g->power <= 0) g->power = bestPower;
                g->fodder = isFodder;
            }
            squadCount[cat[best].squad]++;
            if (cat[best].level >= ver->maxLevel - 1 && cat[best].level >= 3) topCount++;
            picked++;
        }
        sLgOwner[sLgOwners] = ownerActor[k]; sLgVer[sLgOwners] = verIdx; sLgKind[sLgOwners] = ownerKind[k]; sLgPow[sLgOwners] = ownPow; sLgOwners++;
        fprintf(stderr, "bt3: lychee ghosts: actor%d (team %d, %s version %s) casts %d ghosts against %d rivals (%d Saiyans), strongest %lld\n",
                ownerActor[k], ownerTeam[k], ownerKind[k] == 3 ? "Shantsa" : ownerKind[k] == 1 ? "XXI Multiverse" : ownerKind[k] == 2 ? "XXI Total" : "Raichi", ver->power, picked, rivals, saiyans, rival);
        fprintf(stderr, "bt3: lychee ghosts: rivals' strongest reachable form %lld\n", rivalTop);
        for (i = 0; i < sLgN; i++) if (sLg[i].owner == ownerActor[k])
            fprintf(stderr, "bt3: lychee ghost actor%d chara %d costume %d level %d power %lld\n", sLg[i].actor, sLg[i].chara, sLg[i].costume, sLg[i].level, sLg[i].power);
    }
}

void Port_LycheeGhostRoundReset(void) {
    int i;
    lg_mem_save();
    { /* Round 27: in a rematch the ghosts of the last round wait behind the unused ones (XXI sent the same ones again);
         once every ghost of an owner has fought, the cycle starts over. */
        int o, any, fresh;
        for (i = 0; i < sLgN; i++) if (sLg[i].state != 0) sLg[i].spent = 1;
        for (o = 0; o < sLgN; o++) {
            any = 0; fresh = 0;
            for (i = 0; i < sLgN; i++) if (sLg[i].owner == sLg[o].owner) { any++; if (!sLg[i].spent) fresh++; }
            if (any && !fresh) for (i = 0; i < sLgN; i++) if (sLg[i].owner == sLg[o].owner) sLg[i].spent = 0;
        }
    }
    for (i = 0; i < sLgN; i++) { sLg[i].state = 0; sLg[i].downAt = 0; sLg[i].reforms = 0; sLg[i].fell = 0; } /* calls stay: a rematch starts with the others */
    sLgSeed ^= (int)time(NULL) * 2654435761u ^ sLgFrame;
    memset(sLgHate, 0, sizeof(sLgHate)); memset(sLgWornAt, 0, sizeof(sLgWornAt)); sLgPerfT0 = 0; sLgPerfCut = 0; sLgRoom[0] = sLgRoom[1] = 6; sLgRecallAt[0] = sLgRecallAt[1] = 0; memset(sLgChargeUntil, 0, sizeof(sLgChargeUntil)); sLgRoomLog[0] = sLgRoomLog[1] = 0; sLgOwnSide[0] = sLgOwnSide[1] = 1; memset(sLgChargeAt, 0, sizeof(sLgChargeAt)); memset(sLgSurgeAt, 0, sizeof(sLgSurgeAt)); memset(sLgRivPow, 0, sizeof(sLgRivPow)); memset(sLgLastHp, 0, sizeof(sLgLastHp)); memset(sLgNextAt, 0, sizeof(sLgNextAt));
    memset(sLgOpened, 0, sizeof(sLgOpened)); memset(sLgEmergAt, 0, sizeof(sLgEmergAt)); memset(sLgHurtAt, 0, sizeof(sLgHurtAt));
    sLgFrame = 0;
    for (i = 0; i < 16; i++) sLgForm[i] = -1;
}

/* ---- in the fight ---- */
extern void *BtlChar_Get(int);
extern void *BtlMember_GetActive(void *);
extern void *BtlChar_GetPos(void *);
extern int BtlChar_GetCount(void);
extern int Port_IsEnemy(int, int);
extern int Port_StoryReviveActor(int, int);
extern int BtlAct_GetCurrent(void *);
extern void *BtlMember_GetActiveGauge(void *);
extern void BtlAct_Request(void *, int), BtlChar_ClearFlag(void *, int), BtlObjBody_Warp(void *, void *), Port_ReviveSpectator(int);
extern int Port_FighterObjId(int);
extern void *BtlObj_Get(int);
extern void BtlObj_SetPartVisible(void *, unsigned, int);
extern void BtlCtrl_ClearHidden(int);
extern void BtlCtrl_SetPos(int, void *);
extern void BtlAiMgr_ResetSide(int);
extern int gPortTarget[];

static int lg_rd(int a, int off) {
    void *c = BtlChar_Get(a), *m = c ? BtlMember_GetActive(c) : NULL;
    return m ? *(int *)((unsigned char *)m + off) : 0;
}
#define lg_hp(a) lg_rd(a, 0x40)
#define lg_hpmax(a) lg_rd(a, 0x44)
static int lg_chara(int a) { void *c = BtlChar_Get(a), *m = c ? BtlMember_GetActive(c) : NULL; return m ? *(int *)m : -1; }
static long long lg_power(int a) {
    extern long long Port_CharaPowerValue(int, int);
    void *c = BtlChar_Get(a), *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return 0;
    if (*(int *)m == 277) return Port_LycheeDefensePower(*(int *)((unsigned char *)m + 4));
    if (*(int *)m == 652) { extern long long Port_ShantsaDefensePower(int); return Port_ShantsaDefensePower(*(int *)((unsigned char *)m + 4)); }
    return Port_CharaPowerValue(*(int *)m, *(int *)((unsigned char *)m + 4));
}
static void lg_park(LgGhost *g) {
    void *o;
    int id = Port_FighterObjId(g->actor);
    g->state = 2;
    o = id >= 0 ? BtlObj_Get(id) : NULL;
    if (o) BtlObj_SetPartVisible(o, 0, 0);
}

static int lg_summon(int k, int idx, int standing, const char *why) {
    LgGhost *g = &sLg[idx];
    const LgVersion *ver = lg_owner_version(k);
    void *oc = BtlChar_Get(sLgOwner[k]), *o;
    float *op = oc ? (float *)BtlChar_GetPos(oc) : NULL, pos[4];
    int hpMax, id, pct = ver->ghostHp - 10 * g->reforms, prev = g->state, act;
    void *gc;
    static const float dx[8] = {9, -9, 0, 7, -7, 0, 12, -12}, dz[8] = {0, 0, 9, -7, -7, -9, 5, 5};
    if (!op) return 0;
    if (pct < 35) pct = 35;
    if (prev == 2) g->reforms++;
    g->state = 1; /* no longer parked: Port_ExtraConsumedUpdate leaves it alone */
    hpMax = lg_hpmax(g->actor);
    gc = BtlChar_Get(g->actor);
    act = gc ? BtlAct_GetCurrent(gc) : -1;
    if (!Port_StoryReviveActor(g->actor, hpMax > 0 ? hpMax * pct / 100 : 0)) { g->state = prev; return 0; }
    pos[0] = op[0] + dx[standing & 7]; pos[1] = op[1]; pos[2] = op[2] + dz[standing & 7]; pos[3] = 1.0f;
    BtlCtrl_SetPos(g->actor, pos);
    BtlCtrl_ClearHidden(g->actor);
    id = Port_FighterObjId(g->actor);
    o = id >= 0 ? BtlObj_Get(id) : NULL;
    if (o) BtlObj_SetPartVisible(o, 0, 1);
    /* Round 27: a ghost who never reached the lying-down state (summoned in the opening wave, still in his entry)
       got no get-up from the revive and stood in the bind pose (Zangya's T-pose): bring him in like a fighter
       released from a fusion (flags cleared, body warped, action 0xB). */
    if (gc && act != 0xEB && act != 216) { /* 216: lying down, the revive's native get-up handles it */
        int f;
        float *gp = (float *)BtlChar_GetPos(gc);
        for (f = 0xF3; f <= 0xF8; f++) BtlChar_ClearFlag(gc, f);
        BtlChar_ClearFlag(gc, 0xFC); BtlChar_ClearFlag(gc, 0xFD);
        if (o && gp) BtlObjBody_Warp(o, gp);
        Port_ReviveSpectator(g->actor);
        BtlAct_Request(gc, 0xB);
    }
    BtlAiMgr_ResetSide(g->actor);
    g->downAt = 0; g->calls++; g->summonAt = sLgFrame; g->fell = 0;
    fprintf(stderr, "bt3: lychee summons ghost %d (actor%d, level %d, %d%% health%s, from action %d) frame %d: %s\n", g->chara, g->actor, g->level, pct,
            prev == 2 ? ", re-formed" : "", act, sLgFrame, why);
    return 1;
}

/* Parked, or fallen long enough ago: 20 s, 40 s for level 4 and up ("cannot be summoned again anytime soon"). */
/* Round 27: a ghost destroyed in this fight does not come back while fresh ones wait (DB Multiverse: the ghosts Vegeta
   kills stay dead, Raichi sends new ones); with none left he re-forms after 60 s (90 s from level 4). A ghost called
   back unhurt is ready again after 10 s. */
static int lg_fresh_left(int owner) {
    int i;
    for (i = 0; i < sLgN; i++) if (sLg[i].owner == owner && sLg[i].state == 0 && !sLg[i].spent) return 1;
    return 0;
}
static int lg_ready(const LgGhost *g) {
    if (g->state == 1) return 0;
    if (g->state == 0 && g->spent && (lg_fresh_left(g->owner) || sLgFrame < 900)) return 0; /* the rematch: last round's ghosts after the others */
    if (g->state == 2) {
        if (!g->downAt) return 0;
        if (!g->fell) return sLgFrame - g->downAt >= 300;
        if (lg_fresh_left(g->owner)) return 0;
        if (sLgFrame - g->downAt < (g->level >= 4 ? 2700 : 1800)) return 0;
    }
    return 1;
}
static int lg_cost(const LgGhost *g) { static const int c[7] = {60, 60, 100, 160, 240, 320, 400}; return c[g->level >= 0 && g->level <= 6 ? g->level : 6]; }
/* Round 27: squads (DB Multiverse: Freezer, Cooler and King Cold together, then the Saiyan race): a ready ghost of the
   same squad, the one nearest `aim`, else -1. */
static const char *lg_squad_name(int s) {
    static const char *n[10] = {"mixed", "Frost demons", "Saiyans", "movie villains", "androids", "Majin", "GT", "hunters", "Super", "gods"};
    return s >= 0 && s < 10 ? n[s] : "mixed";
}
static int lg_ready(const LgGhost *g);
/* `cap`: the squad's leader. A squadmate is never stronger than the one who leads (the round 27ac opening against
   Trunks at 110MM brought Xicor at 100B beside Towa at 100MM: the strong ones wait, as in the manga). */
static int lg_pick_mate(int k, int squad, long long aim, long long cap) {
    int i, best = -1, bg = 1 << 30;
    for (i = 0; i < sLgN; i++) {
        LgGhost *g = &sLg[i];
        int gap;
        if (g->owner != sLgOwner[k] || g->squad != squad || !lg_ready(g)) continue;
        if (cap > 0 && g->power > cap) continue;
        gap = lg_gap(g->power, aim) + g->calls * 15;
        if (gap < bg) { bg = gap; best = i; }
    }
    return best;
}
/* The strongest ready ghost (the strike) and the cheapest (fodder first: the attrition). */
static int lg_pick_strong(int k) {
    int i, best = -1;
    long long bp = -1;
    for (i = 0; i < sLgN; i++) {
        LgGhost *g = &sLg[i];
        long long v;
        if (g->owner != sLgOwner[k] || !lg_ready(g)) continue;
        v = g->power - g->power / 20 * g->reforms;
        if (v > bp) { bp = v; best = i; }
    }
    return best;
}
static int lg_pick_cheap(int k) {
    int i, best = -1, bs = 1 << 30;
    for (i = 0; i < sLgN; i++) {
        LgGhost *g = &sLg[i];
        int s;
        if (g->owner != sLgOwner[k] || !lg_ready(g)) continue;
        s = (g->fodder ? 0 : 1000) + g->level * 100 + g->calls * 30 + (int)(lg_rand() % 50u);
        if (s < bs) { bs = s; best = i; }
    }
    return best;
}

/* The ghost that best answers `aim` among the parked ones (fresh first) and the fallen ready to re-form. */
static int lg_pick(int k, long long aim) {
    int i, best = -1, bestGap = 1 << 30;
    for (i = 0; i < sLgN; i++) {
        LgGhost *g = &sLg[i];
        int gap;
        if (g->owner != sLgOwner[k]) continue;
        if (!lg_ready(g)) continue;
        gap = lg_gap(g->power, aim) + (g->state == 2 ? 60 + 40 * g->reforms : 0)
            + 45 * g->calls + (int)(lg_rand() % 70u) /* round 27: fresh faces first, a random part, so a rematch varies */
            - (sLgKind[k] && lg_janemba(g->chara) && !g->calls ? 400 : 0) /* XXI sends Janemba first */
            - lg_mem_bonus(g->chara); /* round 27: what the earlier fights taught */
        if (gap < bestGap) { bestGap = gap; best = i; }
    }
    return best;
}

/* Every fight frame (Port_FormExhaustionTick). */
/* Ghosts of `owner` standing now (XXI's AI: patient behind them, he finishes the weakened himself). */
int Port_LycheeStanding(int owner) {
    int i, n = 0;
    for (i = 0; i < sLgN; i++) if (sLg[i].owner == owner && sLg[i].state == 1 && lg_hp(sLg[i].actor) > 0) n++;
    return n;
}
static void lg_tick_body(void);
extern unsigned long long Port_NowNs(void) __attribute__((weak));
extern void Port_ProfAdd(int, unsigned long long) __attribute__((weak));
void Port_LycheeGhostTick(void) { /* round 27aq: timed for the slow-frame report */
    unsigned long long t0 = Port_NowNs ? Port_NowNs() : 0;
    lg_tick_body();
    if (Port_NowNs && Port_ProfAdd) Port_ProfAdd(3, Port_NowNs() - t0);
}
static void lg_tick_body(void) {
    int k, i, n = BtlChar_GetCount();
    if (!sLgN) return;
    sLgFrame++;
    if (n > 16) n = 16;
    { /* Round 27: every fighter on the field costs (a creator's note: story mode slows with many bodies). Every 300 fight
         frames (10 s at the native 30) the real time is measured; under 26 fight fps one ghost fewer stands (up to 2),
         at 29 or more the cut is given back. */
        extern unsigned long long SDL_GetTicksNS(void) __attribute__((weak)); /* (the tests link without SDL) */
        long long now;
        if (SDL_GetTicksNS) {
            now = (long long)(SDL_GetTicksNS() / 1000ULL);
            if (sLgFrame % 300 == 0) {
                if (sLgPerfT0 > 0 && now > sLgPerfT0) {
                    int fps10 = (int)(3000000000LL / (now - sLgPerfT0)), st = 0, q, old = sLgPerfCut;
                    for (q = 0; q < sLgN; q++) if (sLg[q].state == 1) st++;
                    { int on = 0; for (q = 0; q < n; q++) if (BtlChar_Get(q) && lg_hp(q) > 0 && !Port_FusionConsumedActor(q)) on++; lg_mem_perf(on, fps10); }
                    if (fps10 < 260 && sLgPerfCut < 2) sLgPerfCut++;
                    else if (fps10 >= 290 && sLgPerfCut > 0) sLgPerfCut--;
                    fprintf(stderr, "bt3: lychee perf: %d.%d fight fps over 10 s, %d ghosts standing, %d fighters loaded, cut %d%s\n",
                            fps10 / 10, fps10 % 10, st, n, sLgPerfCut, sLgPerfCut != old ? " (changed)" : "");
                }
                sLgPerfT0 = now;
            }
        }
    }
    for (k = 0; k < sLgOwners && k < 2; k++) {
        const LgVersion *ver = lg_owner_version(k);
        int owner = sLgOwner[k], hp = lg_hp(owner), hpMax = lg_hpmax(owner), standing = 0, saiyans = 0, rivals = 0, threat = -1, desired, hpPct;
        long long rival = 0, mine = 0, aim;
        int rivalHp = 100, rivalActor = -1, rv[16];
        float best = 1e30f, *op;
        void *oc = BtlChar_Get(owner);
        op = oc ? (float *)BtlChar_GetPos(oc) : NULL;
        if (hp <= 0) { /* his creations fade with him */
            for (i = 0; i < sLgN; i++) if (sLg[i].owner == owner && sLg[i].state == 1) {
                lg_park(&sLg[i]); sLg[i].downAt = 0;
                fprintf(stderr, "bt3: lychee ghost actor%d fades (Raichi down)\n", sLg[i].actor);
            }
            continue;
        }
        hpPct = hpMax > 0 ? hp * 100 / hpMax : 100;
        for (i = 0; i < n; i++) {
            int c;
            if (!Port_IsEnemy(owner, i) || Port_FusionConsumedActor(i) || lg_hp(i) <= 0) continue;
            c = lg_chara(i);
            if (rivals < 16) rv[rivals] = i;
            rivals++;
            if (lg_saiyan(c)) saiyans++;
            { long long pw = lg_power(i);
              if (pw > rival) { rival = pw; rivalActor = i; rivalHp = lg_hpmax(i) > 0 ? (int)((long long)lg_hp(i) * 100 / lg_hpmax(i)) : 100; if (rivalHp < 0) rivalHp = 0; if (rivalHp > 100) rivalHp = 100; }
              if (sLgRivPow[i] > 0 && pw / 6 < sLgRivPow[i] / 10) { sLgWornAt[k] = sLgFrame; sLgSurgeAt[k] = 0; } /* dropped a form (or defused): worn out */
              if (sLgRivPow[i] > 0 && pw / 3 > sLgRivPow[i] && pw > sLgPow[k] / 20) { /* fused or transformed far up (no overflow at 5e18) */
                  if (!sLgSurgeAt[k] || sLgFrame - sLgSurgeAt[k] > 900)
                      fprintf(stderr, "bt3: lychee director: actor%d surges %lld -> %lld: the strong ghosts wait, fodder wears him down\n", i, sLgRivPow[i], pw);
                  sLgSurgeAt[k] = sLgFrame;
              }
              sLgRivPow[i] = pw; }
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
        if (sLgFrame % 60 == 0) sLgHate[k] += 10 + saiyans * 10;
        if (sLgLastHp[k] > 0 && hpMax > 0 && hp < sLgLastHp[k]) { sLgHate[k] += (sLgLastHp[k] - hp) * 3000 / hpMax; sLgHurtAt[k] = sLgFrame; }
        sLgLastHp[k] = hp;
        if (sLgHate[k] > 1000) sLgHate[k] = 1000;
        if (sLgKind[k] == 3) { /* round 36: Shantsa's concentration and distance */
            static int winAt[2], winHp[2], dispel[2];
            if (sLgFrame - winAt[k] >= 30 || winHp[k] < hp) { winAt[k] = sLgFrame; winHp[k] = hp; }
            else if (hpMax > 0 && (long long)(winHp[k] - hp) * 100 >= (long long)hpMax * 8) {
                fprintf(stderr, "bt3: shantsa: an 8%% blow (%d%% in one second)\n", (int)((long long)(winHp[k] - hp) * 100 / hpMax));
                dispel[k] = 1; winAt[k] = sLgFrame; winHp[k] = hp;
            }
            if (dispel[k]) { /* the weakest standing illusion, never in the middle of an attack, an assist or a hit */
                int q, back = -1, bs = 1 << 30;
                for (q = 0; q < sLgN; q++) {
                    LgGhost *g = &sLg[q];
                    void *gcb;
                    int a2, s2;
                    if (g->owner != owner || g->state != 1 || lg_hp(g->actor) <= 0) continue;
                    gcb = BtlChar_Get(g->actor);
                    a2 = gcb ? BtlAct_GetCurrent(gcb) : -1;
                    if (!(a2 == 7 || (a2 >= 11 && a2 <= 26) || a2 == 67)) continue;
                    s2 = lg_hp(g->actor);
                    if (s2 < bs) { bs = s2; back = q; }
                }
                if (back >= 0) {
                    lg_mem_life(sLg[back].chara, sLgFrame - sLg[back].summonAt);
                    lg_park(&sLg[back]); sLg[back].downAt = sLgFrame; sLg[back].fell = 0; dispel[k] = 0;
                    fprintf(stderr, "bt3: shantsa: concentration broken (8%% blow): illusion %d (actor%d) fades\n", sLg[back].chara, sLg[back].actor);
                } else if (sLgFrame - winAt[k] > 60) { dispel[k] = 0; fprintf(stderr, "bt3: shantsa: concentration broken, but no illusion was free to fade\n"); }
            }
            if (sLgFrame % 30 == 0 && op) { /* distance, every second */
                int q, mend = best > 40.0f * 40.0f, fray = best < 12.0f * 12.0f;
                if (mend || fray) for (q = 0; q < sLgN; q++) {
                    LgGhost *g = &sLg[q];
                    void *gc2, *gm;
                    int h, hm;
                    if (g->owner != owner || g->state != 1) continue;
                    gc2 = BtlChar_Get(g->actor); gm = gc2 ? BtlMember_GetActive(gc2) : NULL;
                    if (!gm) continue;
                    h = *(int *)((unsigned char *)gm + 0x40); hm = *(int *)((unsigned char *)gm + 0x44);
                    if (h <= 0 || hm <= 0) continue;
                    h += mend ? hm / 100 : -(hm / 50);
                    if (h > hm) h = hm;
                    if (h < 1) h = 1;
                    *(int *)((unsigned char *)gm + 0x40) = h;
                }
            }
        }
        /* standing ghosts: fade the fallen, guard Raichi */
        for (i = 0; i < sLgN; i++) {
            LgGhost *g = &sLg[i];
            if (g->owner != owner || g->state != 1) continue;
            if (lg_hp(g->actor) <= 0) {
                if (!g->downAt) { g->downAt = sLgFrame; lg_mem_life(g->chara, sLgFrame - g->summonAt); }
                else if (sLgFrame - g->downAt > 90) { lg_park(g); g->downAt = sLgFrame; g->fell = 1; fprintf(stderr, "bt3: lychee ghost actor%d fades (down)\n", g->actor); }
                continue;
            }
            standing++;
            mine += g->power;
            if (threat >= 0 && (best < 50.0f * 50.0f || sLgFrame - sLgHurtAt[k] < 90)) gPortTarget[g->actor] = threat; /* defend Raichi */
            else if (sLgChargeUntil[k] > sLgFrame && sLgChargeTgt[k] >= 0 && lg_hp(sLgChargeTgt[k]) > 0) gPortTarget[g->actor] = sLgChargeTgt[k]; /* the charge */
            else if (rivals >= 2) gPortTarget[g->actor] = rv[(standing - 1) % (rivals < 16 ? rivals : 16)]; /* round 27: teamwork, every rival has his ghosts */
        }
        if (sLgFrame % 30) continue; /* the director decides twice a second */
        { /* Round 27: the fighters on the field (every team, Raichi included) are what slows the game (1 vs 2 with four
             ghosts: 18-22 fight fps). `lychee_field_max` (default 6) bounds them; the ghosts get what is left. */
            int q, active = 0, fieldMax = Port_Setting("lychee_field_max", 0);
            if (fieldMax <= 0) fieldMax = lg_mem_field_max(); /* 0: learned from this PC's own fights */
            if (fieldMax < 3) fieldMax = 3;
            int own = 0, parity, room;
            for (q = 0; q < n; q++) {
                void *qc = BtlChar_Get(q);
                if (!qc || lg_hp(q) <= 0 || Port_FusionConsumedActor(q)) continue;
                active++;
                if (!Port_IsEnemy(owner, q) && !Port_LycheeGhost(q)) own++; /* Raichi / XXI and his real teammates */
            }
            /* Round 27: every grouping. What the field leaves, but an outnumbered owner always gets enough ghosts to even
               the sides and one more (up to 3), the field stretched to 2 over the cap at most:
               1v1 -> 4 (by the cap) | 1v2 -> 3 | 1v3 -> 3 | 1v4 -> 3 | 2v2 -> 2 | 2v4 -> 2 | 3v1 -> 1+ */
            parity = rivals - own + 1;
            if (parity > 3) parity = 3;
            room = fieldMax - (active - standing);
            if (room < parity) room = parity;
            if ((active - standing) + room > fieldMax + 2) room = fieldMax + 2 - (active - standing);
            if (room < 1) room = 1;
            if (room != sLgRoom[k] || !sLgOpened[k])
                if (sLgFrame - sLgRoomLog[k] >= 300 || !sLgOpened[k]) {
                    fprintf(stderr, "bt3: lychee director: field %d vs %d (%d on the field, cap %d): room for %d ghosts\n", own, rivals, active - standing, fieldMax, room);
                    sLgRoomLog[k] = sLgFrame;
                }
            sLgRoom[k] = room;
            sLgOwnSide[k] = own;
        }
        desired = rivals * 2 + (hpPct < 50) + (hpPct < 25);
        if (sLgKind[k] == 3) desired = ver->standing; /* round 37: the illusionist fills the field (the room and the frame rate still bound it) */
        if (desired > ver->standing) desired = ver->standing;
        if (sLgPerfCut) { /* the game is slowing down: never below evening the sides when he is outnumbered */
            int floor = rivals > sLgOwnSide[k] ? (rivals - sLgOwnSide[k] > 2 ? 2 : rivals - sLgOwnSide[k]) : 1;
            desired -= sLgPerfCut; if (desired < floor) desired = floor;
        }
        if (desired > sLgRoom[k]) desired = sLgRoom[k];
        /* Slow and over the mark: he calls one back (DB Multiverse: "call back Broly"), the spent fodder first, and keeps
           half its hate. One every 10 s. */
        if (sLgPerfCut && standing > desired && sLgFrame - sLgRecallAt[k] >= 300) {
            int q, back = -1, bs = 1 << 30;
            for (q = 0; q < sLgN; q++) {
                LgGhost *g = &sLg[q];
                int s;
                if (g->owner != owner || g->state != 1 || lg_hp(g->actor) <= 0) continue;
                { /* round 27: never in the middle of an attack, an assist or a hit (a ghost hidden mid-assist left its
                     hit volumes without bones: crash in BtlObjHit_BuildVolumes) */
                    void *gcb = BtlChar_Get(g->actor);
                    int a = gcb ? BtlAct_GetCurrent(gcb) : -1;
                    if (!(a == 7 || (a >= 11 && a <= 26) || a == 67)) continue;
                }
                s = (g->fodder ? 0 : 1000) + g->level * 100 + (lg_hpmax(g->actor) > 0 ? (int)((long long)lg_hp(g->actor) * 100 / lg_hpmax(g->actor)) : 100);
                if (s < bs) { bs = s; back = q; }
            }
            if (back >= 0) {
                lg_park(&sLg[back]); sLg[back].downAt = sLgFrame; sLg[back].fell = 0;
                sLgHate[k] += lg_cost(&sLg[back]) / 2; if (sLgHate[k] > 1000) sLgHate[k] = 1000;
                sLgRecallAt[k] = sLgFrame;
                lg_mem_life(sLg[back].chara, sLgFrame - sLg[back].summonAt);
                if (sLgNextAt[k] < sLgFrame + 450) sLgNextAt[k] = sLgFrame + 450; /* 15 s before the next summon: no churn */
                fprintf(stderr, "bt3: lychee director: ghost %d (actor%d) called back to spare the field (%d standing, mark %d)\n", sLg[back].chara, sLg[back].actor, standing, desired);
                continue;
            }
        }
        aim = rival * (6 + sLgHate[k] / 150 + (hpPct < 40 ? 3 : 0)) / 10; /* 0.6x .. 1.3x the strongest rival */
        if (aim > rival * 13 / 10) aim = rival * 13 / 10;
        if (!sLgOpened[k]) {
            if (sLgFrame >= 45) {
                int wave = 1 + (saiyans > 0) + (rivals > 1) + (rival > sLgPow[k]), done = 0, pick;
                if (wave < rivals - sLgOwnSide[k] + 1) wave = rivals - sLgOwnSide[k] + 1; /* outnumbered: even the sides at once */
                if (sLgKind[k] == 3) wave = ver->standing; /* round 37: Shantsa opens with his whole field */
                if (wave > sLgRoom[k]) wave = sLgRoom[k];
                if (wave > ver->standing) wave = ver->standing;
                sLgOpened[k] = 1;
                { /* the opening is a squad: the first answers the rival, his squadmates follow (Freezer, Cooler, King Cold) */
                    int squad = -1; long long lead = 0;
                    while (done < wave) {
                        pick = squad >= 0 ? lg_pick_mate(k, squad, aim, lead) : -1;
                        if (pick < 0) pick = lg_pick(k, aim);
                        if (pick < 0 || !lg_summon(k, pick, standing + done, "opening wave")) break;
                        if (squad < 0) { squad = sLg[pick].squad; lead = sLg[pick].power; }
                        done++;
                    }
                    sLgNextAt[k] = sLgFrame + ver->respite;
                    fprintf(stderr, "bt3: lychee director: opening wave %d, %s squad (rivals %d, saiyans %d, strongest %lld, version %s)\n", done,
                            lg_squad_name(squad), rivals, saiyans, rival, ver->power);
                }
            }
            continue;
        }
        if (sLgKind[k] == 3 && sLgFrame - sLgHurtAt[k] < 90) continue; /* round 36: Shantsa, hit in the last 3 s: no new illusion */
        if (standing == 0 && hpPct < 30 && sLgFrame - sLgEmergAt[k] >= 600) {
            int pick = lg_pick(k, rival);
            if (pick >= 0 && lg_summon(k, pick, 0, "emergency")) { sLgEmergAt[k] = sLgFrame; sLgNextAt[k] = sLgFrame + ver->respite; }
            continue;
        }
        if (standing < desired && sLgFrame >= sLgNextAt[k]) {
            int top = lg_pick_strong(k), worn = rivalHp <= 60 || (sLgWornAt[k] && sLgFrame - sLgWornAt[k] < 600) || hpPct < 40;
            int pick = -1, cost = 0, reserve = 0;
            const char *mode = "";
            char why[128];
            int surging = sLgSurgeAt[k] && sLgFrame - sLgSurgeAt[k] < 900 && !worn; /* 30 s: fusions and forms drain */
            if (top >= 0 && (worn || (sLgHate[k] >= 900 && !surging)) && sLgHate[k] >= lg_cost(&sLg[top])) { pick = top; mode = "strike"; }
            else if (surging) { /* Raichi against Vegeta: the Saiyan race first, Broly when he is spent */
                pick = lg_pick_cheap(k);
                if (pick == top && top >= 0 && sLg[top].power * 2 >= rival) pick = -1;
                mode = "wear the surge";
            }
            else if (top >= 0 && sLg[top].power * 2 >= rival && !worn) {
                reserve = lg_cost(&sLg[top]); /* a strong ghost waits for the right moment: only fodder, the reserve kept */
                pick = lg_pick_cheap(k);
                if (pick == top || (pick >= 0 && sLgHate[k] < reserve + lg_cost(&sLg[pick]))) pick = -1;
                mode = "reserve";
            } else {
                pick = lg_pick(k, aim); /* nothing answers him: the attrition, cheap first when the best is hopeless */
                if (pick >= 0 && sLg[pick].power * 20 < rival) pick = lg_pick_cheap(k);
                mode = "attrition";
            }
            if (pick >= 0) cost = lg_cost(&sLg[pick]);
            if (pick >= 0 && sLgHate[k] >= cost) {
                snprintf(why, sizeof(why), "%s: hate %d (cost %d%s), %d/%d standing, rival %lld at %d%%", mode, sLgHate[k] / 10, cost / 10,
                         reserve ? ", strong one in reserve" : "", standing, desired, rival, rivalHp);
                if (lg_summon(k, pick, standing, why)) {
                    sLgHate[k] -= cost; sLgNextAt[k] = sLgFrame + ver->respite; standing++;
                    if (mode[0] == 's' && mode[1] == 't' && standing < desired) { /* "they cooperate as a team": a squadmate with him */
                        int mate = lg_pick_mate(k, sLg[pick].squad, aim, sLg[pick].power);
                        if (mate >= 0 && sLgHate[k] >= lg_cost(&sLg[mate])) {
                            snprintf(why, sizeof(why), "%s squad beside ghost %d (cost %d)", lg_squad_name(sLg[pick].squad), sLg[pick].chara, lg_cost(&sLg[mate]) / 10);
                            if (lg_summon(k, mate, standing, why)) { sLgHate[k] -= lg_cost(&sLg[mate]); standing++; }
                        }
                    }
                }
            }
        }
        /* Round 27: "all of them charge at once" (Raichi against Vegeta): three or more standing and the rival worn, or a
           strike just landed: for 6 s every ghost goes for the strongest rival; 20 s between charges. */
        if (rivalActor >= 0 && standing >= 3 && sLgFrame - sLgChargeAt[k] >= 600 &&
            (rivalHp <= 60 || (sLgWornAt[k] && sLgFrame - sLgWornAt[k] < 600) || sLgNextAt[k] - ver->respite == sLgFrame)) {
            sLgChargeAt[k] = sLgFrame; sLgChargeUntil[k] = sLgFrame + 180; sLgChargeTgt[k] = rivalActor;
            fprintf(stderr, "bt3: lychee director: all %d ghosts charge actor%d (rival at %d%%)\n", standing, rivalActor, rivalHp);
        }
    }
}
