#ifndef MOD_SUPER_EXP_H
#define MOD_SUPER_EXP_H

#include <stddef.h>

#include "mod_r26_roster.h"
#include "mod_r135_roster.h"
#include "mod_kakumei.h"
#define SX_FIRST_ID 523
#define SX_LAST_ID  619
#define SX_COUNT    (SX_LAST_ID - SX_FIRST_ID + 1) /* 97: tokens SX_R() span 129..225 */
#define SX_R(id)    ((unsigned char)(129 + ((id) - SX_FIRST_ID)))

typedef struct {
    int id;
    int voiceDonor;
    int costumes;
    const char *name;
    const char *power;
    int hp, ki, unk8, blast;
    int owner;
} SuperExpCharInfo;

static const SuperExpCharInfo kSuperExpChars[SX_COUNT] = {
    /* 523..528: Super Expansion main block */
    { 523, 101, 4, "Androide 17 (Super)",               "60MM",   380000, 100000, 100000, 7,  -1 },
    { 524,  77, 7, "Tagoma",                            "40MM",   350000, 100000, 100000, 7,  -1 },
    { 525,  79, 2, "Shisame",                           "1.5MM",  220000,  90000, 100000, 6,  -1 },
    { 526, 157, 2, "Jaco",                              "10.000",  60000,  50000, 100000, 4,  -1 },
    { 527, 102, 3, "Androide 18 (Super)",               "600M",   190000,  85000, 100000, 6,  -1 },
    { 528,  13, 2, "Monaka",                            "20",      40000,  40000, 100000, 3,  -1 },
    /* 529..532: Gohan (Fukkatsu No F) */
    { 529,  17, 3, "Gohan (Fukkatsu No F)",             "40M",    130000,  70000, 100000, 5,  -1 },
    { 530,  18, 3, "Gohan (FnF) Super Saiyajin",        "2MM",    220000,  90000, 100000, 6, 529 },
    { 531,  19, 3, "Gohan (FnF) Super Saiyajin 2",      "4MM",    250000,  95000, 100000, 6, 529 },
    { 532,  21, 3, "Gohan (FnF) Potencial Unleashed",   "60MM",   380000, 100000, 100000, 7, 529 },
    /* 533..534: Copy Vegeta */
    { 533,  34, 3, "Copy Vegeta",                       "110MM",  450000, 100000, 100000, 7,  -1 },
    { 534,  34, 3, "Copy Vegeta Super Saiyan Blue",     "550B",   1000000, 100000, 100000, 7, 533 },
    /* 535..539: Frost (U.6) */
    { 535,  91, 2, "Frost (U.6) 1a Forma",              "57.4M",  140000,  75000, 100000, 5,  -1 },
    { 536,  92, 2, "Frost (U.6) 2a Forma",              "114.4M", 155000,  80000, 100000, 5, 535 },
    { 537,  93, 2, "Frost (U.6) 3a Forma",              "230M",   170000,  85000, 100000, 6, 535 },
    { 538,  94, 2, "Frost (U.6) Forma Final",           "6.5MM",  260000,  95000, 100000, 6, 535 },
    { 539,  95, 2, "Frost (U.6) 100% Poder",            "13MM",   285000, 100000, 100000, 7, 535 },
    /* 540..546: Universe 6 / ToP / Moro */
    { 540,  83, 2, "Botamo (U.6)",                      "270M",   170000,  80000, 100000, 6,  -1 },
    { 541,  84, 2, "Magetta (U.6)",                     "15MM",   290000, 100000, 100000, 7,  -1 },
    { 542,  23, 4, "Saonel (U.6)",                      "57MM",   375000, 100000, 100000, 7,  -1 },
    { 543,  23, 2, "Pirina (U.6)",                      "57MM",   375000, 100000, 100000, 7,  -1 },
    { 544, 100, 2, "Dyspo (U.11)",                      "250B",   1000000, 100000, 100000, 7,  -1 },
    { 545,  24, 7, "Seven Three",                       "4MM",    175000,  90000, 100000, 6,  -1 },
    { 546,  86, 2, "Saganbo",                           "2B",     795000, 100000, 100000, 7,  -1 },
    /* 547..548: Gammas (after Cell Max) */
    { 547, 101, 1, "Gamma 1",                           "400B",   1000000, 100000, 100000, 7,  -1 },
    { 548, 101, 1, "Gamma 2",                           "400B",   1000000, 100000, 100000, 7,  -1 },
    /* 549..556: New SSJ2 / SSJ Rage / Skinny Buu forms */
    { 549,  39, 7, "Trunks (DBS) Super Saiyajin 2",              "11MM",   280000, 100000, 100000, 7, 445 },
    { 550,  41, 7, "Trunks (DBS) Super Saiyajin Rage",           "300MM",  585000, 100000, 100000, 7, 445 },
    { 551,  44, 2, "Cabba Super Saiyajin 2",                     "10MM",   280000,  95000, 100000, 6, 351 },
    { 552,  56, 2, "Caulifla Super Saiyajin 2",                  "11.5MM", 280000,  95000, 100000, 6, 367 },
    { 553,  56, 2, "Kale Super Saiyajin 2",                      "50B",    965000, 100000, 100000, 7, 369 },
    { 554,  56, 2, "Kefla Super Saiyajin 2",                     "10.000B", 780000, 100000, 100000, 7, 371 },
    { 555, 112, 1, "Skinny Majin Buu",                           "50MM",   365000, 100000, 100000, 7, 112 },
    { 556,  39, 7, "Trunks (DBS) Super Saiyajin 2 (Full Power)", "44MM",   355000, 100000, 100000, 7, 445 },
    /* 557..580: What If v2 ISO expansion */
    { 557,  12, 8, "Mestre Kuririn (U.9) Kaioken Trascendental", "5MM",     232000,  85000, 100000, 6, 489 }, /* round 30: wiki Kaioken al maximo */
    { 558,  11, 8, "Android Yamcha (U.9) Potencia Máxima",       "100MM",  400000, 100000, 100000, 7, 490 }, /* round 30: base x20 */
    { 559,  14, 8, "Tenshinhan (U.9) Kaioken Trascendental",     "7.5MM",    245000,  90000, 100000, 6, 491 }, /* round 49: base 150M x100 (x150/x200 on low health) */
    { 560,   3, 6, "Goku (Fin) Kaioken x20 al Límite",                     "1.6MM",  215000,  90000, 100000, 6,   3 },
    { 561,  21, 6, "Future Gohan Definitivo",                    "90MM",   430000, 100000, 100000, 7, 159 },
    { 562,  46, 7, "Goten (U.16/18) Super Saiyajin 2",           "4.5MM",  255000,  95000, 100000, 6, 482 },
    { 563,  44, 7, "Trunks (U.16/18) Super Saiyajin 2",          "4.5MM",  255000,  95000, 100000, 6, 484 },
    { 564,  19, 5, "Gohan (Adulto) Super Saiyajin 3",            "40MM",   350000, 100000, 100000, 7,  17 },
    { 565,  47, 3, "Goten (Nino) Super Saiyajin 2",              "2MM",    225000,  90000, 100000, 6,  46 },
    { 566,  45, 4, "Trunks (Nino) Super Saiyajin 2",             "2MM",    225000,  90000, 100000, 6,  44 },
    { 567,  49, 3, "Gotenks (Nino) Super Saiyajin 2",            "13MM",   285000, 100000, 100000, 7,  48 },
    { 568,  77, 5, "Raditz Super Saiyajin",                      "150M",   160000,  80000, 100000, 6,  77 },
    { 569,  80, 6, "Nappa Super Saiyajin",                       "200M",   165000,  80000, 100000, 6,  80 },
    { 570, 121, 5, "Turles Super Saiyajin",                      "150M",   160000,  80000, 100000, 6, 121 },
    { 571,  79, 4, "Paragus",                                    "4.2K",    45000,  45000, 100000, 3,  -1 },
    { 572,  79, 4, "Paragus Super Saiyajin",                     "350M",   175000,  85000, 100000, 6, 571 },
    { 573, 133, 5, "Broly Super Saiyajin Legendario 2",          "400MM",  640000, 100000, 100000, 7, 131 },
    { 574, 133, 5, "Broly Super Saiyajin Legendario 3",          "5B",     850000, 100000, 100000, 7, 131 },
    { 575, 133, 5, "Broly Super Saiyajin Legendario 4",          "40B",    955000, 100000, 100000, 7, 131 },
    { 576, 153, 1, "Hildegarn (Primera Forma)",                  "42MM",   350000, 100000, 100000, 7,  -1 },
    { 577, 139, 1, "Hildegarn (Forma Final)",                    "85MM",   420000, 100000, 100000, 7, 576 },
    { 578, 109, 1, "Abo",                                        "1.2M",    90000,  65000, 100000, 5,  -1 },
    { 579, 109, 1, "Kado",                                       "1.2M",    90000,  65000, 100000, 5,  -1 },
    { 580,  48, 1, "Abokado",                                    "3.5MM",  245000,  95000, 100000, 6,  -1 },
    /* 581..587: DB New Hope Kaioken x10, Rey Vegeta SSJ, Tarble. Round 49c: 581..584 are the forms of the What If fighters 821..824 */
    { 581,  25, 6, "Krilin Kaioken al Límite",                             "75M",    145000,  75000, 100000, 5,  25 },
    { 582,  27, 4, "Tenshinhan Kaioken al Límite",                         "130M",   160000,  80000, 100000, 6,  27 },
    { 583,  26, 3, "Yamcha Kaioken al Límite",                             "70M",    140000,  75000, 100000, 5,  26 },
    { 584,  28, 3, "Chaoz Kaioken al Límite",                              "25M",    120000,  70000, 100000, 5,  28 },
    { 585,  71, 5, "Rey Vegeta Super Saiyajin",                  "500M",   190000,  85000, 100000, 6,  71 },
    { 586,  34, 2, "Tarble",                                     "1.000",   60000,  50000, 100000, 4,  -1 },
    { 587,  34, 2, "Tarble Super Saiyajin",                      "500M",   190000,  85000, 100000, 6, 586 },
    { 588, 128, 3, "Metal Cooler (5ta Forma)",                   "2.1MM",  230000,  90000, 100000, 6, 128 },
    /* 589..595: Vegeta Dai San Dankai & Team Bardock What-If */
    { 589,  31, 3, "Vegeta (Cell) Dai San Dankai",               "15.5MM",   290000, 100000, 100000, 7,  31 },
    { 590,  75, 3, "Fasha Super Saiyajin",                       "150M",     160000,  80000, 100000, 6,  75 },
    { 591,  71, 3, "Toma Super Saiyajin",                        "175M",     160000,  80000, 100000, 6, 190 },
    { 592, 174, 3, "Pumbukin Ozaru",                             "8K",       100000,  60000, 100000, 5, 195 }, /* stats review B8 */
    { 593,  77, 3, "Pumbukin Super Saiyajin",                    "135M",     155000,  80000, 100000, 6, 195 },
    { 594, 174, 3, "Tottepo Ozaru",                              "8K",       100000,  60000, 100000, 5, 197 }, /* stats review B8 */
    { 595,  71, 3, "Tottepo Super Saiyajin",                     "155M",     160000,  80000, 100000, 6, 197 },
    /* 596..597: Freezer (Z) Traje 1 & 5 What-If 4a Forma (30M) y 50% de Poder (60M) */
    { 596,  94, 5, "Freezer (4a Forma)",                         "30M",      180000,  85000, 100000, 6,  91 },
    { 597,  94, 5, "Freezer (50% de Poder)",                     "60M",      210000,  90000, 100000, 6,  91 },
    /* 598: Vegetto (Super) SSJ3 (usa modelo de Vegetto SSJ3 149) */
    { 598, 149, 4, "Vegetto (Super) Super Saiyajin 3",           "480.000B", 1100000, 100000, 100000, 7, 447 },
    /* 599..612: Super ISO round 6 (files 12000 + (id-557)*12, extract_super_assets.py SX12_CHARS) */
    { 599,  62, 4, "Granolah",                                   "150.000B", 1100000, 100000, 100000, 7,  -1 },
    { 600,  60, 3, "Champa (U.6)",                               "4.5T",     1000000, 100000, 100000, 7,  -1 },
    { 601, 102, 3, "Vados (U.6)",                                "7.5T",     1000000, 100000, 100000, 7,  -1 },
    { 602, 102, 1, "Brianne de Chateau (U.2)",                   "150M",      160000, 100000, 100000, 7,  -1 },
    { 603, 102, 2, "Ribrianne (U.2)",                            "450M",      280000, 100000, 100000, 7, 602 },
    { 604, 102, 2, "Ribrianne Gigante (U.2)",                    "30MM",      520000, 100000, 100000, 7, 602 },
    { 605,  62, 1, "Ganos (U.4)",                                "8M",        120000,  75000, 100000, 5,  -1 },
    { 606,  62, 4, "Ganos Forma Verdadera (U.4)",                "80MM",      330000, 100000, 100000, 7, 605 },
    { 607,  86, 2, "Bergamo (U.9)",                              "80MM",      300000, 100000, 100000, 7,  -1 },
    { 608,  86, 3, "Bergamo Gigante (U.9)",                      "2B",        700000, 100000, 100000, 7, 607 },
    { 609,  23, 2, "Piccolo (Super) Orange Gigante",             "7.500B",    900000, 100000, 100000, 7, 444 },
    { 610, 135, 2, "Gas",                                        "8.000B",    900000, 100000, 100000, 7,  -1 },
    { 611, 135, 1, "Gas (Potenciado por las Dragon Balls)",      "100.000B", 1200000, 100000, 100000, 7, 610 },
    { 612, 157, 1, "Gine",                                       "600",        40000,  40000, 100000, 3,  -1 },
    /* 613..619: What-If ISO round 6 (files 12000 + (id-557)*12, extract_whatif_assets.py) */
    /* 613: reached only from Gohan (Adulto) 17 costume 4 "Gohan (AF)"; 5 logical costumes so the AF costume 4 is kept */
    { 613,  19, 7, "Gohan (AF) Super Saiyajin 4",                "2.5B",      820000, 100000, 100000, 7,  17 },
    { 614,  38, 2, "Vegeta (Daima) Super Saiyajin 4",            "280MM",     380000, 100000, 100000, 7, 170 },
    { 615,   8, 2, "Goku (GT) Super Saiyajin 2",                 "62.500M",   230000,  90000, 100000, 6,   7 },
    { 616,  34, 2, "Vegehan",                                    "100MM",     440000, 100000, 100000, 7,  -1 },
    { 617,  35, 2, "Vegehan Super Saiyajin",                     "5B",        850000, 100000, 100000, 7, 616 },
    { 618, 159, 1, "Gohanks (Futuro)",                           "400M",      180000,  90000, 100000, 6,  -1 },
    { 619, 160, 1, "Gohanks (Futuro) Super Saiyajin",            "20MM",      305000, 100000, 100000, 7, 618 },
};

#include "mod_r26_chars.inc"
#include "mod_r135_chars.inc"
static inline const SuperExpCharInfo *sx_find(int chara) {
    if (chara >= R135_FIRST_ID) return chara <= R135_LAST_ID ? &kR135Chars[chara - R135_FIRST_ID] : NULL; /* round 135 */
    if (chara >= R26_FIRST_ID) return r26_find(chara);
    if (chara < SX_FIRST_ID || chara > SX_LAST_ID) return NULL;
    return &kSuperExpChars[chara - SX_FIRST_ID];
}

static inline int sx_file_id(int chara, int costume, int damaged, int kind) {
    const SuperExpCharInfo *info = sx_find(chara);
    int c, k, base;
    if (info == NULL || chara == 598) return -1;
    if (chara >= R135_FIRST_ID) { /* round 135: the body of its card (moves and portrait: plat_beta8.c) */
        const R135Outfit *o = r135_some(chara, costume);
        return kind == 0 && o ? 0x43000000 | (o->file + (damaged ? 6000 : 0)) : -1; /* its torn body: + 6000 */
    }
    if (kind != 0 && (chara == 549 || chara == 556)) chara = (chara == 549) ? 556 : 549; /* round 40: Trunks (DBS) SSJ2 and SSJ2 (Full Power) swap their HUD, miniature and select pictures (models unchanged) */
    c = (costume >= 0 && costume < info->costumes) ? costume : 0;
    if ((chara == 549 || chara == 550 || chara == 556) && c >= 4 && c <= 6) {
        c = (c == 4) ? 0 : (c == 5) ? 2 : 3;
    }
    if (chara >= 557 && c >= 4) {
        c = 0;
    }
    if (chara == 813) { /* round 30e: Ultra SSJ file per Trunks (U.12) outfit (ISO slot 43 order 0,2,3,1 vs slots 39/40) */
        static const unsigned char kUssj[4] = {0, 2, 1, 3}; /* round 46: the 30e match by textures (0,2,3,1) with Trajes 3 and 4 swapped as 30h meant; 30h's {0,3,2,1} swapped Trajes 2 and 3 instead (Traje 2 SSJ -> a wrong Ultra SSJ) */
        c = kUssj[c & 3];
    }
    if (chara == 545) {
        c = (costume <= 3) ? 0 : (costume <= 6) ? (costume - 3) : 0;
    }
    if (chara == 586 || chara == 587 || chara == 588) {
        c = 0;
    }
    if (kind == 4) k = 10;
    else if (kind == 0) k = damaged ? (4 + c) : c;
    else if (kind == 1) k = 8;
    else if (kind == 2) k = 9;
    else return -1;
    base = (chara >= 557) ? (12000 + (chara - 557) * 12) : (9000 + (chara - SX_FIRST_ID) * 12);
    return 0x43000000 | (base + k);
}

static inline int sx_has_new_form(int source) {
    return source == 445 || source == 446 || source == 351 || source == 352 ||
           source == 367 || source == 368 || source == 369 || source == 370 ||
           source == 400 || source == 371 || source == 372 || source == 112 ||
           source == 489 || source == 490 || source == 491 || source == 3 ||
           source == 159 || source == 160 || source == 163 || source == 281 ||
           source == 482 || source == 483 || source == 484 || source == 485 ||
           source == 17  || source == 18  || source == 19  || source == 21  ||
           source == 46  || source == 47  || source == 44  || source == 45  ||
           source == 48  || source == 49  || source == 50  ||
           source == 77  || source == 80  || source == 121 ||
           source == 131 || source == 132 || source == 133 ||
           source == 71 || /* round 49c: 25..28 lost their What If form (fighters 821..824 own it) */
           source == 128 || source == 31  || source == 32  || source == 33 ||
           source == 75  || source == 190 || source == 323 || source == 324 || source == 195 || source == 197 ||
           source == 93  || source == 94  || source == 95 || source == 331 ||
           source == 7   || source == 8   || source == 306 || source == 407;
}

static inline int sx_resolve(int source, int target) {
    if (target < 0 || target == 255) return -1;
    if (source >= R135_FIRST_ID) return r135_resolve(source, target); /* round 135 */
    { int r26 = r26_resolve(source, target); if (r26 >= 0) return r26; } /* round 26 roster (mod_r26_roster.h) */
    if (sx_find(source) == NULL) {
        if (!sx_has_new_form(source)) return -1;
        /* Only resolve the exact SX_R(X) token(s) authored for this non-sx source;
           never hijack Beta 2.5 (165..252) or vanilla/Beta8 (129..164) IDs! */
        if (source == 112 && target == SX_R(555)) return 555;
        if ((source == 445 || source == 446) && (target == SX_R(549) || target == SX_R(550) || target == SX_R(556))) return SX_FIRST_ID + (target - 129);
        if ((source == 351 || source == 352) && target == SX_R(551)) return 551;
        if ((source == 367 || source == 368) && target == SX_R(552)) return 552;
        if ((source == 369 || source == 370 || source == 400) && target == SX_R(553)) return 553;
        if ((source == 371 || source == 372) && target == SX_R(554)) return 554;
        if (source == 489 && target == SX_R(557)) return 557;
        if (source == 490 && target == SX_R(558)) return 558;
        if (source == 491 && target == SX_R(559)) return 559;
        if (source == 3 && target == SX_R(560)) return 560;
        if ((source == 159 || source == 281) && target == SX_R(561)) return 561;
        if ((source == 482 || source == 483) && target == SX_R(562)) return 562;
        if ((source == 484 || source == 485) && target == SX_R(563)) return 563;
        if ((source == 17 || source == 18 || source == 19) && target == SX_R(564)) return 564;
        if ((source == 46 || source == 47) && target == SX_R(565)) return 565;
        if ((source == 44 || source == 45) && target == SX_R(566)) return 566;
        if ((source == 48 || source == 49) && target == SX_R(567)) return 567;
        if (source == 77 && target == SX_R(568)) return 568;
        if (source == 80 && target == SX_R(569)) return 569;
        if (source == 121 && target == SX_R(570)) return 570;
        if ((source == 131 || source == 132 || source == 133) && (target == SX_R(573) || target == SX_R(574))) return SX_FIRST_ID + (target - 129);
        if (source == 71 && target == SX_R(585)) return 585;
        if (source == 128 && target == SX_R(588)) return 588;
        if ((source == 31 || source == 32 || source == 33) && target == SX_R(589)) return 589;
        if (source == 75 && target == SX_R(590)) return 590;
        if (source == 190 && target == SX_R(591)) return 591;
        if (source == 195 && (target == SX_R(592) || target == SX_R(593))) return SX_FIRST_ID + (target - 129);
        if (source == 197 && (target == SX_R(594) || target == SX_R(595))) return SX_FIRST_ID + (target - 129);
        if ((source == 93 || source == 94 || source == 95) && target == SX_R(596)) return 596;
        if ((source == 93 || source == 94 || source == 95) && target == SX_R(597)) return 597;
        if (source == 331 && target == SX_R(598)) return 598;
        /* Round 6: costume-gated entries (the gate itself lives in FormAllowed / Port_IsFormAllowed) */
        if ((source == 17 || source == 18 || source == 19) && target == SX_R(613)) return 613; /* Gohan (AF) costume 4 */
        if ((source == 7 || source == 8) && target == SX_R(615)) return 615;               /* Goku GT -> SSJ2 */
        if (source == 306 && target == SX_R(614)) return 614;                              /* Vegeta Daima extra costume */
        if (source == 407 && target == SX_R(609)) return 609;                              /* Piccolo Orange extra costume */
        return -1;
    }
    if (source == 555 && target == 112) return 112;
    /* Authored raw stock targets that fall inside the SX token range (129..204): resolve them before
       the generic token mapping, or Broly 131/133 became 525/527, Future Gohan 159 -> 553, 177 -> 571. */
    if ((source == 573 || source == 574 || source == 575) && (target == 131 || target == 133)) return target;
    if (source == 561 && target == 159) return 159;
    if (source == 598 && target == 177) return 342;
    /* Round 6 SX forms: raw native targets (never SX tokens). None of them lies inside 129..225 today; keep
       them before the generic token mapping anyway so a future id range change cannot hijack them. */
    if (source == 609) { if (target == 254) return 407; if (target == 241) return 406; }      /* Orange Gigante -> Orange / Definitivo */
    if ((source == 610 || source == 611) && target == 229) return 394;                       /* Gas -> Gas Heata (B25 slot 229) */
    if (source == 613 && target == 17) return 17;                                            /* SSJ4 -> Gohan (AF) */
    if (source == 614 && target == 254) return 306;
    if (source == 614 && target == 253) return 308; /* round 48: Vegeta Daima SSJ4 -> SSJ3 */                                          /* Daima SSJ4 -> Vegeta Daima */
    if (source == 615 && (target == 7 || target == 8 || target == 9)) return target;         /* GT SSJ2 -> base / SSJ / SSJ3 */
    if (target >= 129 && target < 129 + SX_COUNT) {
        return SX_FIRST_ID + (target - 129);
    }
    if (sx_find(source) != NULL) {
        if (source == 549 || source == 550 || source == 556) {
            if (target == 39) return 445;
            if (target == 40) return 446;
            return target; /* Trunks DBS forms back to 445/446 */
        }
        /* round 48: 253 is the form below (SSJ / Kale berserk): the second down slot was base twice */
        if (source == 551) return (target == 254) ? 351 : (target == 253) ? 352 : target; /* Cabba SSJ2 -> 351/352 */
        if (source == 552) return (target == 254) ? 367 : (target == 253) ? 368 : target; /* Caulifla SSJ2 -> 367/368 */
        if (source == 553) return (target == 254) ? 369 : (target == 253) ? 370 : target; /* Kale SSJ2 -> 369/400/370 */
        if (source == 554) return (target == 254) ? 371 : (target == 253) ? 372 : target; /* Kefla SSJ2 -> 371/372 */
        if (source == 557 && target == 254) return 489;
        if (source == 558 && target == 254) return 490;
        if (source == 559 && target == 254) return 491;
        if (source == 560) return target; /* Goku Fin KKx20 -> 3,4,5,6 */
        if (source == 561) return (target == 254) ? 281 : target;
        if (source == 562) {
            if (target == 254) return 482; if (target == 253) return 483;
            if (target == 250) return 486; if (target == 251) return 487; if (target == 252) return 488;
            return target;
        }
        if (source == 563) {
            if (target == 254) return 484; if (target == 253) return 485;
            if (target == 250) return 486; if (target == 251) return 487; if (target == 252) return 488;
            return target;
        }
        if (source == 564 || source == 565 || source == 566 || source == 567 ||
            source == 568 || source == 569 || source == 570 ||
            source == 573 || source == 574 || source == 575 ||
            source == 581 || source == 582 || source == 583 || source == 584 || source == 585 ||
            source == 588 || source == 589 || source == 590) {
            return target;
        }
        if (source == 591) return (target == 254) ? 190 : target;
        if (source == 592 || source == 593) return (target == 254) ? 195 : target;
        if (source == 594 || source == 595) return (target == 254) ? 197 : target;
        if (source == 596 || source == 597) return (target == 254) ? 91 : target;
        if (source == 598) {
            if (target == 177) return 342;
            if (target == 122) return 430;
            if (target == 254) return 331;
            if (target == 51) return 447;
            return target;
        }
    }
    return -1;
}

static inline void sx_set_slots(unsigned char *p, const unsigned char t[4], const unsigned char c[4],
                                const unsigned char d[4], const unsigned char s[4], unsigned char def) {
    int j;
    (void)c;
    for (j = 0; j < 4; j++) {
        p[0x98 + j] = t[j];
        p[0x9C + j] = (d[j] || !c[j]) ? 0 : s[j];
        p[0xA0 + j] = d[j];
        p[0xA4 + j] = (t[j] == 255) ? 0 : (d[j] ? 1 : 2);
        p[0xA8 + j] = 255;
    }
    p[0xAC] = def;
}

#include "mod_r26_slots.inc"
static inline void sx_patch_param(int source, int costume, unsigned char *p) {
    int j, k;
    if (sx_find(source) == NULL) return;
    for (j = 0; j < 3; j++) {
        p[0xB4 + j] = 255; p[0xAE + j] = 0; p[0xB1 + j] = 0; p[0xB7 + j] = 255;
        for (k = 0; k < 4; k++) p[0xBA + 4 * j + k] = 255;
    }
    if (source >= R135_FIRST_ID) { /* round 135: the forms this outfit has, up with their cost, down free */
        static const unsigned char none[4] = {255, 255, 255, 255};
        const R135Outfit *o = r135_outfit(source, costume);
        unsigned char c[4] = {0, 0, 0, 0}, d[4] = {0, 0, 0, 0}, s[4] = {0, 0, 0, 0};
        int up = 0;
        for (j = 0; o && j < 4; j++) if (o->to[j] != 255) {
            d[j] = o->down[j]; c[j] = !d[j]; s[j] = (unsigned char)(d[j] ? 1 : up++ ? 2 : 1);
            if (kak_ego_instinct(source, costume)) c[j] = 0; /* round 145: he masters both, the change costs nothing */
        }
        sx_set_slots(p, o ? o->to : none, c, d, s, up ? 0 : 255);
        return;
    }
    if (source >= R26_FIRST_ID) { r26_patch_slots(source, costume, p); return; }
    switch (source) {
    /* Gohan (FnF): Costume 0=Base+SSJ, 1=+SSJ2, 2=+PU */
    case 529: {
        int s2 = (costume >= 1), pu = (costume >= 2);
        const unsigned char t[4] = { SX_R(530), s2 ? SX_R(531) : 255, pu ? SX_R(532) : 255, 255 };
        const unsigned char c[4] = { 1, s2 ? 1 : 0, pu ? 1 : 0, 0 };
        const unsigned char d[4] = { 0, 0, 0, 0 };
        const unsigned char s[4] = { 1, s2 ? 2 : 0, pu ? 2 : 0, 0 };
        sx_set_slots(p, t, c, d, s, 0);
        break;
    }
    case 530: {
        int s2 = (costume >= 1), pu = (costume >= 2);
        const unsigned char t[4] = { s2 ? SX_R(531) : 255, pu ? SX_R(532) : 255, 255, SX_R(529) };
        const unsigned char c[4] = { s2 ? 1 : 0, pu ? 1 : 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 0, 1 };
        const unsigned char s[4] = { s2 ? 1 : 0, pu ? 2 : 0, 0, 1 };
        sx_set_slots(p, t, c, d, s, s2 ? 0 : 255);
        break;
    }
    case 531: {
        int pu = (costume >= 2);
        const unsigned char t[4] = { pu ? SX_R(532) : 255, 255, SX_R(530), SX_R(529) };
        const unsigned char c[4] = { pu ? 1 : 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { pu ? 2 : 0, 0, 1, 1 };
        sx_set_slots(p, t, c, d, s, pu ? 0 : 255);
        break;
    }
    case 532: {
        const unsigned char t[4] = { 255, 255, SX_R(531), SX_R(529) };
        const unsigned char c[4] = { 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 0, 0, 1, 1 };
        sx_set_slots(p, t, c, d, s, 255);
        break;
    }
    /* Copy Vegeta -> SSB */
    case 533: { const unsigned char t[4]={SX_R(534),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 534: { const unsigned char t[4]={255,255,255,SX_R(533)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    /* Frost (U.6): Costume 0=no 100%, Costume 1=with 100% */
    case 535: { const unsigned char t[4]={SX_R(536),SX_R(537),SX_R(538),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,2,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 536: { const unsigned char t[4]={SX_R(537),SX_R(538),255,SX_R(535)},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 537: { const unsigned char t[4]={SX_R(538),255,SX_R(536),SX_R(535)},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={1,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 538: {
        int fp = (costume >= 1);
        const unsigned char t[4]={fp?SX_R(539):255,255,SX_R(537),SX_R(535)},c[4]={fp?1:0,0,0,0},d[4]={0,0,1,1},s[4]={fp?2:0,0,1,1};
        sx_set_slots(p,t,c,d,s,fp?0:255); break;
    }
    case 539: { const unsigned char t[4]={255,255,SX_R(538),SX_R(535)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    /* Trunks DBS forms: 549 (SSJ2) -> 556 (SSJ2 FP) -> 550 (Rage on costumes 0..3) */
    case 549: {
        int rage = (costume < 4);
        const unsigned char t[4] = { SX_R(556), rage ? SX_R(550) : 255, 40, 39 };
        const unsigned char c[4] = { 1, rage ? 1 : 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 1, rage ? 2 : 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, 0);
        break;
    }
    case 556: {
        int rage = (costume < 4);
        const unsigned char t[4] = { rage ? SX_R(550) : 255, 255, SX_R(549), 39 };
        const unsigned char c[4] = { rage ? 1 : 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { rage ? 2 : 0, 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, rage ? 0 : 255);
        break;
    }
    case 550: {
        const unsigned char t[4] = { 255, 255, SX_R(556), 39 };
        const unsigned char c[4] = { 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 0, 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, 255);
        break;
    }
    case 551: { const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 552: { const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=204;p[0xBA]=204; break; }
    case 553: { const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=202;p[0xBA]=202; break; }
    case 554: { const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 555: { const unsigned char t[4]={255,255,255,112},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    /* What If v2 forms 557..580 */
    case 557: case 558: case 559: {
        const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1};
        sx_set_slots(p,t,c,d,s,255); break;
    }
    case 560: {
        const unsigned char t[4]={4,5,6,3},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,3,1};
        sx_set_slots(p,t,c,d,s,0); break;
    }
    case 561: {
        const unsigned char t[4]={255,255,254,159},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255); break;
    }
    case 562: {
        const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        /* Partner tokens 255: 253/254 are real Beta 8 native ids (a teammate with that id would be taken as the
           partner). The costume-checked matcher (Port_Beta8FusionPartnerMatches) finds 484/485/563; results 250..252
           are resolved by Port_Beta8FusionResult. */
        {int j;const unsigned char f[3]={251,226,252},fc[3]={3,3,4}; /* round 157: SSJ, SSJ2 (226 = 759) or SSJ3; two Super Saiyajin 2 no longer make a base Gotenks */ for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=255;p[0xBA+4*j]=255;p[0xBA+4*j+1]=255;}}
        break;
    }
    case 563: {
        const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={251,226,252},fc[3]={3,3,4}; /* round 157: SSJ, SSJ2 (226 = 759) or SSJ3; two Super Saiyajin 2 no longer make a base Gotenks */ for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=255;p[0xBA+4*j]=255;p[0xBA+4*j+1]=255;}}
        break;
    }
    case 564: {
        if (costume >= 4 && costume <= 6) { /* Gohan (AF): SSJ3 -> SSJ4 (613); round 119: Trajes 6 / 7 */
            const unsigned char t[4]={SX_R(613),255,19,17},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0);
        } else {
            const unsigned char t[4]={255,255,19,17},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255);
        }
        break;
    }
    case 565: {
        const unsigned char t[4]={255,255,47,46},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=44;p[0xBA+4*j]=44;p[0xBA+4*j+1]=45;p[0xBA+4*j+2]=SX_R(566);}}
        break;
    }
    case 566: {
        const unsigned char t[4]={255,255,45,44},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=46;p[0xBA+4*j]=46;p[0xBA+4*j+1]=47;p[0xBA+4*j+2]=SX_R(565);}}
        break;
    }
    case 567: { const unsigned char t[4]={50,255,49,48},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 568: { const unsigned char t[4]={255,255,255,77},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 569: { const unsigned char t[4]={255,255,255,80},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 570: { const unsigned char t[4]={255,255,255,121},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 571: { int ssj=(costume>=2); const unsigned char t[4]={ssj?SX_R(572):255,255,255,255},c[4]={ssj?1:0,0,0,0},d[4]={0,0,0,0},s[4]={ssj?1:0,0,0,0}; sx_set_slots(p,t,c,d,s,ssj?0:255); break; }
    case 572: { const unsigned char t[4]={255,255,255,SX_R(571)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 573: { const unsigned char t[4]={SX_R(574),255,133,131},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 574: { int ssj4=(costume>=4); const unsigned char t[4]={ssj4?SX_R(575):255,255,SX_R(573),131},c[4]={ssj4?1:0,0,0,0},d[4]={0,0,1,1},s[4]={ssj4?2:0,0,1,1}; sx_set_slots(p,t,c,d,s,ssj4?0:255); break; }
    case 575: { const unsigned char t[4]={255,255,SX_R(574),131},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 576: { const unsigned char t[4]={SX_R(577),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 577: { const unsigned char t[4]={255,255,255,SX_R(576)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 578: {
        const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0};
        sx_set_slots(p,t,c,d,s,255);
        p[0xB4]=SX_R(580);p[0xAE]=3;p[0xB1]=1;p[0xB7]=SX_R(579);p[0xBA]=SX_R(579);
        break;
    }
    case 579: {
        const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0};
        sx_set_slots(p,t,c,d,s,255);
        p[0xB4]=SX_R(580);p[0xAE]=3;p[0xB1]=1;p[0xB7]=SX_R(578);p[0xBA]=SX_R(578);
        break;
    }
    case 580: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    case 581: { const unsigned char t[4]={255,255,255,(unsigned char)r26_token(581, 821)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 582: { const unsigned char t[4]={255,255,255,(unsigned char)r26_token(582, 822)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 583: { const unsigned char t[4]={255,255,255,(unsigned char)r26_token(583, 823)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 584: { const unsigned char t[4]={255,255,255,(unsigned char)r26_token(584, 824)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 585: { const unsigned char t[4]={255,255,255,71},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 586: { int ssj=(costume==1); const unsigned char t[4]={ssj?SX_R(587):255,255,255,255},c[4]={ssj?1:0,0,0,0},d[4]={0,0,0,0},s[4]={ssj?1:0,0,0,0}; sx_set_slots(p,t,c,d,s,ssj?0:255); break; }
    case 587: { const unsigned char t[4]={255,255,255,SX_R(586)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 588: { const unsigned char t[4]={255,255,255,128},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 589: { const unsigned char t[4]={255,255,33,31},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 590: { const unsigned char t[4]={255,255,255,75},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 591: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 592: case 593: case 594: case 595: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 596: { int fp=(costume==0); int fifth=(costume==4); const unsigned char t[4]={SX_R(597),fp?95:(fifth?96:255),255,254},c[4]={1,(fp||fifth)?1:0,0,0},d[4]={0,0,0,1},s[4]={2,(fp||fifth)?2:0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 597: { int fp=(costume==0); int fifth=(costume==4); const unsigned char t[4]={fp?95:(fifth?96:255),255,255,254},c[4]={(fp||fifth)?1:0,0,0,0},d[4]={0,0,0,1},s[4]={(fp||fifth)?2:0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 598: { const unsigned char t[4]={177,122,254,51},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,3,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    /* Round 6. Byte 2 = native size class: 4 = giant (mod_giants_native.inc). */
    case 602: { const unsigned char t[4]={SX_R(603),SX_R(604),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 603: { const unsigned char t[4]={SX_R(604),255,255,SX_R(602)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 604: { const unsigned char t[4]={255,255,SX_R(603),SX_R(602)},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 605: { const unsigned char t[4]={SX_R(606),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 606: { const unsigned char t[4]={255,255,255,SX_R(605)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 607: { /* costume 2 (round 26): Bergamo without the giant form */ const unsigned char t[4]={costume?255:SX_R(608),255,255,255},c[4]={costume?0:1,0,0,0},d[4]={0,0,0,0},s[4]={costume?0:2,0,0,0}; sx_set_slots(p,t,c,d,s,costume?255:0); break; }
    case 608: { const unsigned char t[4]={255,255,255,SX_R(607)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 609: { const unsigned char t[4]={255,255,241,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 610: { const unsigned char t[4]={SX_R(611),229,255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 611: { const unsigned char t[4]={229,255,255,SX_R(610)},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 613: { const unsigned char t[4]={255,255,SX_R(564),17},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 614: { const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; /* round 48: SSJ4 -> SSJ3 too */ sx_set_slots(p,t,c,d,s,255); break; }
    case 615: { const unsigned char t[4]={9,255,8,7},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 616: { const unsigned char t[4]={SX_R(617),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 617: { const unsigned char t[4]={255,255,255,SX_R(616)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 618: { const unsigned char t[4]={SX_R(619),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 619: { const unsigned char t[4]={255,255,255,SX_R(618)},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    default: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    }
}

#endif /* MOD_SUPER_EXP_H */
