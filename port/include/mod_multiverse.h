#ifndef MOD_MULTIVERSE_H
#define MOD_MULTIVERSE_H

#include "mod_r26_roster.h" /* round 30: r26_token, Trunks (U.12) Ultra SSJ (813) */

#define MT_FIRST_ID 451
#define MT_LAST_ID  522
#define MT_COUNT    (MT_LAST_ID - MT_FIRST_ID + 1) /* 72 */

typedef struct {
    int id;
    int mtSlot;
    int voiceDonor;
    int costumes;
    const char *name;
    const char *power;
    int hp, ki, unk8, blast;
    int owner;
} MultiverseCharInfo;

static const MultiverseCharInfo kMultiverseChars[MT_COUNT] = {
    /* Goku U.18 */
    { 451,   3,   3, 5, "Goku (U.18)",                     "150M",   150000,  80000, 100000, 6,  -1 },
    { 452,   4,   3, 5, "Goku (U.18) Super Saiyajin",      "7.5MM",  270000,  80000, 100000, 6, 451 },
    { 453,   5,   3, 5, "Goku (U.18) Super Saiyajin 2",    "15MM",   290000,  90000, 100000, 6, 451 },
    { 454,   6,   3, 5, "Goku (U.18) Super Saiyajin 3",    "60MM",   380000, 100000, 100000, 7, 451 },
    { 455,   0,   3, 5, "Goku (U.18) Máximo Kaioken",                "15MM",    240000, 100000, 100000, 7, 451 },
    { 456,  66,   3, 5, "Goku (U.18) Control Total",       "250MM",  550000, 100000, 100000, 7, 451 },
    /* Vegeta U.18 */
    { 457,  34,  73, 5, "Vegeta (U.18)",                   "150M",   160000,  80000, 100000, 6,  -1 },
    { 458,  35,  73, 5, "Vegeta (U.18) Super Saiyajin",    "7.5MM",  270000,  80000, 100000, 6, 457 },
    { 459,  36,  73, 5, "Vegeta (U.18) Super Saiyajin 2",  "15MM",   290000,  90000, 100000, 6, 457 },
    { 460,  79,  73, 5, "Vegeta (U.18) Super Saiyajin 3",  "60MM",   380000, 100000, 100000, 7, 457 },
    { 461,  82,  73, 5, "Vegeta (U.18) Control Total",     "250MM",  550000, 100000, 100000, 7, 457 },
    /* Piccolo U.16/18 */
    { 462,  23,  23, 6, "Piccolo (U.16/18)",               "8MM",    270000,  90000, 100000, 6,  -1 },
    /* Uub U.18 */
    { 463,  64,  64, 4, "Uub (U.18)",                      "1MM",    200000,  85000, 100000, 6,  -1 },
    { 464,  65,  64, 4, "Uub (U.18) Máximo Kaioken",       "100MM",  440000, 100000, 100000, 7, 463 },
    /* Pan U.18 & U.16 */
    { 465,  63,  63, 3, "Pan (U.18)",                      "15M",    120000,  60000, 100000, 5,  -1 },
    { 466, 157,  63, 2, "Pan (U.18) Super Saiyajin",       "750M",   195000,  80000, 100000, 6, 465 },
    { 467,  57,  63, 4, "Pan (U.16)",                      "15M",    120000,  60000, 100000, 5,  -1 },
    { 468, 146,  63, 2, "Pan (U.16) Super Saiyajin",       "750M",   195000,  80000, 100000, 6, 467 },
    /* Videl U.16/18 */
    { 469, 117, 117, 4, "Videl (U.16/18)",                 "140",     40000,  40000, 100000, 3,  -1 },
    /* Vegetto U.16 */
    { 470,  51,  51, 4, "Vegetto (U.16)",                  "160MM",  495000, 100000, 100000, 7,  -1 },
    { 471,  52,  51, 4, "Vegetto (U.16) Super Saiyajin",   "8B",     875000, 100000, 100000, 7, 470 },
    { 472,  53,  51, 2, "Vegetto (U.16) Super Saiyajin 2", "16B",    910000, 100000, 100000, 7, 470 },
    { 473,  54,  51, 3, "Vegetto (U.16) Super Saiyajin 3", "64B",    980000, 100000, 100000, 7, 470 },
    /* Gohan U.20 */
    { 474,  17,  17, 4, "Gohan (U.20)",                    "100M",   150000,  80000, 100000, 6,  -1 },
    { 475,  18,  17, 4, "Gohan (U.20) Super Saiyajin",     "5MM",    260000,  80000, 100000, 6, 474 },
    { 476,  19,  17, 4, "Gohan (U.20) Super Saiyajin 2",   "10MM",   280000,  90000, 100000, 6, 474 },
    { 477,  21,  17, 4, "Gohan (U.20) Definitivo",         "100MM",  440000, 100000, 100000, 7, 474 },
    /* Son Bra U.16 + Majin Bra */
    { 478,   7,  63, 3, "Son Bra (U.16)",                  "40MM",   350000, 100000, 100000, 6,  -1 },
    { 479,   8,  63, 3, "Son Bra (U.16) Super Saiyajin",   "2B",     795000, 100000, 100000, 7, 478 },
    { 480,   9,  63, 2, "Son Bra (U.16) Super Saiyajin 2", "4B",     835000, 100000, 100000, 7, 478 },
    { 481,  10,  63, 3, "Majin Bra (U.16)",                "5B",     850000, 100000, 100000, 7,  -1 },
    /* Goten, Trunks & Gotenks U.16/18 */
    { 482,   1,  46, 7, "Goten (U.16/18)",                 "2.4M",   110000,  80000, 100000, 5,  -1 },
    { 483,   2,  46, 7, "Goten (U.16/18) Super Saiyajin",  "120M",   160000,  80000, 100000, 6, 482 },
    { 484,  41,  44, 7, "Trunks (U.16/18)",                "2.4M",   110000,  80000, 100000, 5,  -1 },
    { 485,  42,  44, 7, "Trunks (U.16/18) Super Saiyajin", "120M",   160000,  80000, 100000, 6, 484 },
    { 486,  48,  48, 3, "Gotenks (U.16/18)",               "240M",   170000,  90000, 100000, 6,  -1 },
    { 487,  49,  48, 3, "Gotenks (U.16/18) Super Saiyajin","12MM",   280000, 100000, 100000, 6, 486 },
    { 488,  50,  48, 3, "Gotenks (U.16/18) Super Saiyajin 3","96MM", 435000, 100000, 100000, 7, 486 },
    /* U.9 Humans */
    { 489,  25,  12, 6, "Mestre Kuririn (U.9)",            "100M",   160000,  70000, 100000, 6,  -1 }, /* round 30: wiki (Kaioken pasivo, mod_exhaustion_native.inc) */
    { 490,  26,  11, 8, "Android Yamcha (U.9)",            "5MM",    257000,  90000, 100000, 6,  -1 }, /* round 30: wiki */
    { 491,  27,  14, 6, "Tenshinhan (U.9)",                "150M",   170000,  75000, 100000, 6,  -1 }, /* round 49: base 150M (was the wiki 4.5MM, now reached with Kaioken x30; x100 = 15MM) */
    /* Bardock U.3 */
    { 492,  73,  71, 4, "Bardock (U.3)",                   "15M",    120000,  70000, 100000, 5,  -1 },
    { 493,  74,  71, 4, "Bardock (U.3) Super Saiyajin",    "750M",   195000,  85000, 100000, 6, 492 },
    { 494,  86,  71, 2, "Bardock (U.3) Super Saiyajin 2",  "1.5MM",  240000, 100000, 100000, 6, 492 },
    /* Tapion U.3 */
    { 495,  62, 151, 4, "Tapion (U.3)",                    "1M",    140000,  60000, 100000, 5,  -1 }, /* bars/ki/blast = stock Tapion 62 */
    { 496, 124, 151, 2, "Tapion (U.3) Modo Hildegarn",     "85MM",   420000, 100000, 100000, 7, 495 },
    /* Piccolo Daimaoh U.3 */
    { 497, 155,  23, 4, "Piccolo Daimaoh (U.3)",           "200M",   165000,  80000, 100000, 6,  -1 },
    { 498,  22,  23, 4, "Piccolo Daimaoh (Kamisama Abs.)", "600M",   190000,  80000, 100000, 6, 497 },
    /* U.13 Saiyans */
    { 499,  31,  29, 3, "Principe Vegeta (U.13)",          "70M",    150000,  80000, 100000, 5,  -1 },
    { 500,  32,  29, 3, "Principe Vegeta (U.13) SSJ",      "3.5MM",  245000,  90000, 100000, 6, 499 },
    { 501,  33,  29, 3, "Principe Vegeta (U.13) SSJ2",     "7MM",    270000, 100000, 100000, 6, 499 },
    { 502,  38,  29, 3, "Principe Vegeta (U.13) SSJ3",     "28MM",   320000, 100000, 100000, 7, 499 },
    { 503,  80,  75, 2, "Nappa (U.13)",                    "6M",     120000,  80000, 100000, 5,  -1 },
    { 504,  77,  77, 3, "Raditz (U.13)",                   "5M",     110000,  70000, 100000, 5,  -1 },
    { 505,  72,  77, 4, "Raditz (U.13) Potencial Liberado","5MM",    260000,  90000, 100000, 6, 504 },
    { 506, 121,   3, 5, "Kakarotto (U.13)",                "50M",    150000,  80000, 100000, 5,  -1 },
    { 507,  98,   3, 5, "Kakarotto (U.13) Super Saiyajin", "2.5MM",  235000,  90000, 100000, 6, 506 },
    { 508,  99,   3, 5, "Kakarotto (U.13) Super Saiyajin 2","5MM",   260000, 100000, 100000, 6, 506 },
    { 509, 122,   3, 5, "Kakarotto (U.13) Ozaru Dorado",   "25MM",   310000, 100000, 100000, 7, 506 },
    /* Trunks U.12, Cell U.17, Kogu U.6, Broly U.20, Majin Buu U.20, Gast U.7 */
    { 510,  39,  39, 4, "Trunks (U.12)",                   "80M",    150000,  80000, 100000, 5,  -1 },
    { 511,  40,  39, 4, "Trunks (U.12) Super Saiyajin",    "4MM",    250000,  90000, 100000, 6, 510 },
    { 512, 108, 108, 5, "Cell (U.17)",                     "100MM",  440000, 100000, 100000, 7,  -1 },
    { 513, 109, 109, 2, "Cell Jr. (U.17)",                 "10MM",   280000,  90000, 100000, 6,  -1 },
    { 514, 118, 118, 3, "Kogu (U.6)",                      "1.8MM",  220000,  80000, 100000, 6,  -1 },
    { 515, 119, 111, 2, "Kogu Full Power",                 "2.7MM",  235000,  90000, 100000, 6, 257 },
    { 516, 131, 131, 4, "Broly (U.20)",                    "250M",   170000,  85000, 100000, 6,  -1 },
    { 517, 132, 131, 4, "Broly (U.20) Super Saiyajin",     "12.5MM", 285000, 100000, 100000, 7, 516 },
    { 518, 133, 131, 4, "Broly (U.20) Legendario SSJ",     "12B",    895000, 100000, 100000, 7, 516 },
    { 519, 112, 112, 4, "Majin Buu (U.20)",                "12MM",   280000, 100000, 100000, 6,  -1 },
    { 520,  59, 112, 4, "Majin Buu (U.20) Piccolo Abs.",   "14MM",   280000, 100000, 100000, 6, 519 },
    { 521, 103, 112, 2, "Zen Buu (U.20)",                  "500MM",  720000, 100000, 100000, 7, 519 },
    { 522, 147,  23, 2, "Gast Carcolh (U.7)",              "400MM",  640000, 100000, 100000, 7,  -1 },
};

static inline const MultiverseCharInfo *mt_find(int chara) {
    if (chara < MT_FIRST_ID || chara > MT_LAST_ID) return NULL;
    return &kMultiverseChars[chara - MT_FIRST_ID];
}

static inline int mt_file_id(int chara, int costume, int damaged, int kind) {
    const MultiverseCharInfo *info = mt_find(chara);
    int s, sub, c;
    if (info == NULL) return -1;
    s = info->mtSlot;
    c = (costume >= 0 && costume < 4) ? costume : 0;
    if (chara >= 451 && chara <= 461 && costume == 4) c = 0;
    if (chara >= 486 && chara <= 488 && costume == 2) c = 0;
    /* round 30e: Trunks (U.12) is back to his 4 ISO outfits, every one with the Ultra Super Saiyajin (813) */
    if (chara == 512 && (costume == 3 || costume == 4)) c = 0; /* round 49: Cell (U.17) Traje 5 = copy of Traje 4 (x100) */
    else if (chara == 462 && costume >= 3 && costume <= 5) c = costume - 3; /* round 30f: Trajes 4..6 = 1..3 with the Estado Kaioken */
    if (kind == 4) return (int)(0x43000000u + (unsigned)(7000 + s * 12 + 10));
    if (kind < 0 || kind > 3) return -1;
    sub = (kind == 0) ? (damaged ? 4 + c : c) : (kind == 1 ? 8 : 9);
    /* 07924/07925 (Raditz U.13 c0/c1) collide with the nightly-20261211 island stage files; they live at 08896/08897. */
    if (7000 + s * 12 + sub == 7924 || 7000 + s * 12 + sub == 7925) return (int)(0x43000000u + (unsigned)(8896 + (7000 + s * 12 + sub - 7924)));
    return (int)(0x43000000u + (unsigned)(7000 + s * 12 + sub));
}

static inline int mt_form_target(int source, int target) {
    if (source == 257 && target == 65) return 515; /* MT_R(515) = 65 */
    if (source == 515 && target == 254) return 257;
    if (target < 0 || target == 255 || mt_find(source) == NULL) return -1;
    { int r26 = r26_resolve(source, target); if (r26 >= 0) return r26; } /* round 30d: Trunks (U.12) -> Ultra SSJ (813), not the raw byte (226 = Gogetto SSJ2) */
    if (target == 254) return 455; /* raw token for Goku U18 KKx20 */
    if (target == 253) return 456; /* raw token for Goku U18 Control Total */
    if (target >= 163 && target <= 194) return 557 + (target - 163); /* What If SX_R(557..588) */
    if (target >= 1 && target <= MT_COUNT) return MT_FIRST_ID + target - 1; /* raw 1..72 -> 451..522 */
    return target;
}

static inline void mt_set_slots(unsigned char *p, const unsigned char tgt[4], const unsigned char cost[4], const unsigned char down[4], const unsigned char stock[4], unsigned char r3) {
    int j;
    for (j = 0; j < 4; j++) {
        p[0x98 + j] = tgt[j]; p[0x9c + j] = cost[j];
        p[0xa0 + j] = down[j]; p[0xa4 + j] = stock[j];
        p[0xa8 + j] = 255;
    }
    p[0xac] = r3;
}

/* Raw token = (id - 450), fits in 1..72 (< 255). */
#define MT_R(id) ((unsigned char)((id) - 450))

static inline void mt_patch_forms(int source, int costume, unsigned char *p) {
    int j, k;
    if (source == 257) {
        const unsigned char t[4]={MT_R(515),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0};
        mt_set_slots(p,t,c,d,s,0);
        return;
    }
    if (mt_find(source) == NULL) return;
    for (j = 0; j < 3; j++) { p[0xB4 + j] = 255; p[0xAE + j] = 0; p[0xB1 + j] = 0; p[0xB7 + j] = 255; for (k = 0; k < 4; k++) p[0xBA + 4 * j + k] = 255; }
    if (costume == 4 && source >= 451 && source <= 461) {
        /* No raw partner id: 73 (Bardock) / 3 (Goku Fin) would let those teammates answer the recipe. The
           costume-checked matcher in BtlAct_CanFuse / BtlAct_QueueFusion finds the U.18 partner. */
        int prt = 255;
        p[0xB4] = 110; p[0xAE] = 4; p[0xB1] = 1; p[0xB7] = (unsigned char)prt; p[0xBA] = (unsigned char)prt;
    }
    switch (source) {
    /* Goku U.18: 451 -> 455 (KKx20) -> 452 (SSJ) -> 453 (SSJ2) -> 454 (SSJ3) (+R3=456 Control Total) */
    case 451: { const unsigned char t[4]={MT_R(455),MT_R(452),MT_R(453),MT_R(454)},c[4]={1,1,1,1},d[4]={0,0,0,0},s[4]={1,1,2,3}; mt_set_slots(p,t,c,d,s,0); break; }
    case 455: { const unsigned char t[4]={MT_R(452),MT_R(453),MT_R(454),MT_R(451)},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,3,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 452: { const unsigned char t[4]={MT_R(453),MT_R(454),MT_R(456),MT_R(451)},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,2,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 453: { const unsigned char t[4]={MT_R(454),MT_R(456),MT_R(452),MT_R(451)},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,2,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 454: { const unsigned char t[4]={MT_R(456),255,MT_R(453),MT_R(451)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 456: { const unsigned char t[4]={255,255,MT_R(454),MT_R(451)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Vegeta U.18: 457 -> 458,459,460,461 */
    case 457: { const unsigned char t[4]={MT_R(458),MT_R(459),MT_R(460),MT_R(461)},c[4]={1,1,1,1},d[4]={0,0,0,0},s[4]={1,2,3,2}; mt_set_slots(p,t,c,d,s,0); break; }
    case 458: { const unsigned char t[4]={MT_R(459),MT_R(460),MT_R(461),MT_R(457)},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,2,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 459: { const unsigned char t[4]={MT_R(460),MT_R(461),MT_R(458),MT_R(457)},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,2,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 460: { const unsigned char t[4]={MT_R(461),255,MT_R(459),MT_R(457)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 461: { const unsigned char t[4]={255,255,MT_R(460),MT_R(457)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Uub U.18 */
    case 463: { const unsigned char t[4]={MT_R(464),(unsigned char)r26_token(463, 807),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={2,3,0,0}; /* round 145: + Kaioken Trascendido (807) */ mt_set_slots(p,t,c,d,s,0); break; }
    case 464: { const unsigned char t[4]={(unsigned char)r26_token(464, 807),255,255,MT_R(463)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    /* Pan U.18 / U.16 */
    case 465: { const unsigned char t[4]={MT_R(466),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 466: { const unsigned char t[4]={255,255,255,MT_R(465)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    case 467: { const unsigned char t[4]={MT_R(468),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 468: { const unsigned char t[4]={255,255,255,MT_R(467)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Vegetto U.16 */
    case 470: { const unsigned char t[4]={MT_R(471),MT_R(472),MT_R(473),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 471: { const unsigned char t[4]={MT_R(472),MT_R(473),255,MT_R(470)},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 472: { const unsigned char t[4]={MT_R(473),255,MT_R(471),MT_R(470)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 473: { const unsigned char t[4]={255,255,MT_R(472),MT_R(470)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Gohan U.20 */
    case 474: { const unsigned char t[4]={MT_R(475),MT_R(476),MT_R(477),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 475: { const unsigned char t[4]={MT_R(476),MT_R(477),255,MT_R(474)},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 476: { const unsigned char t[4]={MT_R(477),255,MT_R(475),MT_R(474)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 477: { const unsigned char t[4]={255,255,MT_R(476),MT_R(474)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Son Bra U.16 */
    case 478: { const unsigned char t[4]={MT_R(479),MT_R(480),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 479: { const unsigned char t[4]={MT_R(480),255,255,MT_R(478)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={1,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 480: { const unsigned char t[4]={255,255,MT_R(479),MT_R(478)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    case 481: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Goten & Trunks -> Gotenks U.16/18 (Base, SSJ, SSJ3; costume>=5 añade SSJ2) */
    case 482: { int s2=(costume>=5); const unsigned char t[4]={MT_R(483),s2?168:255,255,255},c[4]={1,s2?1:0,0,0},d[4]={0,0,0,0},s[4]={1,s2?2:0,0,0}; mt_set_slots(p,t,c,d,s,0); {const unsigned char f[3]={MT_R(486),MT_R(487),MT_R(488)},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=MT_R(484);p[0xBA+4*j]=MT_R(484);p[0xBA+4*j+1]=MT_R(485);}} break; }
    case 483: { int s2=(costume>=5); const unsigned char t[4]={s2?168:255,255,255,MT_R(482)},c[4]={s2?1:0,0,0,0},d[4]={0,0,0,1},s[4]={s2?1:0,0,0,1}; mt_set_slots(p,t,c,d,s,s2?0:255); {const unsigned char f[3]={MT_R(486),MT_R(487),MT_R(488)},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=MT_R(484);p[0xBA+4*j]=MT_R(484);p[0xBA+4*j+1]=MT_R(485);}} break; }
    case 484: { int s2=(costume>=5); const unsigned char t[4]={MT_R(485),s2?169:255,255,255},c[4]={1,s2?1:0,0,0},d[4]={0,0,0,0},s[4]={1,s2?2:0,0,0}; mt_set_slots(p,t,c,d,s,0); {const unsigned char f[3]={MT_R(486),MT_R(487),MT_R(488)},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=MT_R(482);p[0xBA+4*j]=MT_R(482);p[0xBA+4*j+1]=MT_R(483);}} break; }
    case 485: { int s2=(costume>=5); const unsigned char t[4]={s2?169:255,255,255,MT_R(484)},c[4]={s2?1:0,0,0,0},d[4]={0,0,0,1},s[4]={s2?1:0,0,0,1}; mt_set_slots(p,t,c,d,s,s2?0:255); {const unsigned char f[3]={MT_R(486),MT_R(487),MT_R(488)},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=MT_R(482);p[0xBA+4*j]=MT_R(482);p[0xBA+4*j+1]=MT_R(483);}} break; }
    case 486: { const unsigned char t[4]={MT_R(487),(unsigned char)r26_token(486, 759),MT_R(488),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; /* round 157: + SSJ2 (759) */ mt_set_slots(p,t,c,d,s,0); break; }
    case 487: { const unsigned char t[4]={(unsigned char)r26_token(487, 759),MT_R(488),255,MT_R(486)},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 488: { const unsigned char t[4]={255,(unsigned char)r26_token(488, 759),MT_R(487),MT_R(486)},c[4]={0,0,0,0},d[4]={0,1,1,1},s[4]={0,1,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* U.9 Humans + Kaioken x20 (557=163, 558=164, 559=165) */
    case 489: { if (costume >= 5) { const unsigned char t[4]={163,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } else { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); } break; }
    case 490: { if (costume >= 4) { const unsigned char t[4]={164,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } else { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); } break; }
    case 491: { if (costume >= 5) { const unsigned char t[4]={165,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } else { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); } break; } /* round 49: Trascendental only on Traje 6, like Krillin */
    /* Bardock U.3 */
    case 492: { const unsigned char t[4]={MT_R(493),MT_R(494),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 493: { const unsigned char t[4]={MT_R(494),255,255,MT_R(492)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={1,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 494: { const unsigned char t[4]={255,255,MT_R(493),MT_R(492)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Tapion U.3 */
    case 495: { const unsigned char t[4]={MT_R(496),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 496: { const unsigned char t[4]={255,255,255,MT_R(495)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); p[2]=4; break; } /* Hildegarn body: native giant size class */
    /* Piccolo Daimaoh U.3 */
    case 497: { const unsigned char t[4]={MT_R(498),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 498: { const unsigned char t[4]={255,255,255,MT_R(497)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Principe Vegeta U.13 */
    case 499: { const unsigned char t[4]={MT_R(500),MT_R(501),MT_R(502),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 500: { const unsigned char t[4]={MT_R(501),MT_R(502),255,MT_R(499)},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 501: { const unsigned char t[4]={MT_R(502),255,MT_R(500),MT_R(499)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 502: { const unsigned char t[4]={255,255,MT_R(501),MT_R(499)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Raditz U.13 */
    case 504: { const unsigned char t[4]={MT_R(505),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 505: { const unsigned char t[4]={255,255,255,MT_R(504)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Kakarotto U.13: trajes 1..4 tope SSJ2; traje 5 (costume==4) usa modelo traje 1 y habilita Ozaru Dorado (509) */
    case 506: { int ooz = (costume == 4); const unsigned char t[4]={MT_R(507),MT_R(508),ooz?MT_R(509):255,255},c[4]={1,1,ooz?1:0,0},d[4]={0,0,0,0},s[4]={1,2,ooz?3:0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 507: { int ooz = (costume == 4); const unsigned char t[4]={MT_R(508),ooz?MT_R(509):255,255,MT_R(506)},c[4]={1,ooz?1:0,0,0},d[4]={0,0,0,1},s[4]={1,ooz?2:0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 508: { int ooz = (costume == 4); const unsigned char t[4]={ooz?MT_R(509):255,255,MT_R(507),MT_R(506)},c[4]={ooz?1:0,0,0,0},d[4]={0,0,1,1},s[4]={ooz?2:0,0,1,1}; mt_set_slots(p,t,c,d,s,ooz?0:255); break; }
    case 509: { const unsigned char t[4]={255,255,MT_R(508),MT_R(506)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Trunks U.12 */
    case 510:
        if (r26_token(510, 813) >= 0) { /* round 30e: every Traje -> SSJ / Ultra SSJ (813) */
            const unsigned char t[4]={MT_R(511),(unsigned char)r26_token(510, 813),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
        { const unsigned char t[4]={MT_R(511),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 511:
        if (r26_token(511, 813) >= 0) { /* round 30e: SSJ <-> Ultra SSJ on every Traje, the style switch */
            const unsigned char t[4]={(unsigned char)r26_token(511, 813),255,255,MT_R(510)},c[4]={0,0,0,0} /* round 30g: a mastered switch costs no ki */,d[4]={0,0,0,1},s[4]={1,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
        { const unsigned char t[4]={255,255,255,MT_R(510)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Kogu (257) -> Full Power (515) */
    case 515: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Broly U.20 */
    case 516: { const unsigned char t[4]={MT_R(517),MT_R(518),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 517: { const unsigned char t[4]={MT_R(518),255,255,MT_R(516)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 518: { const unsigned char t[4]={255,255,MT_R(517),MT_R(516)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    /* Majin Buu U.20 */
    case 519: { const unsigned char t[4]={MT_R(520),MT_R(521),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 520: { const unsigned char t[4]={MT_R(521),255,255,MT_R(519)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 521: { const unsigned char t[4]={255,255,MT_R(520),MT_R(519)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    default: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); break; }
    }
}

#endif /* MOD_MULTIVERSE_H */
