#ifndef MOD_COSTUME_VARIANTS_H
#define MOD_COSTUME_VARIANTS_H

typedef struct {
    int chara;
    int costume;
    int variantIdx; /* 11000 + variantIdx * 4 + {0:normal, 1:damaged, 2:portrait} */
    const char *powerOverride; /* NULL = inherit base power */
    int hpOverride;            /* 0 = inherit base hp */
} CostumeVariantEntry;

static const CostumeVariantEntry kCostumeVariants[] = {
    /* Round 26: Saganbo costume 2 = start of the Moro saga (same model, files 9277/9281) */
    { 546, 1, -1, "5MM", 260000 },
    /* round 27: costume copies with their own power (model premapped in plat_beta8.c) */
    { 60, 1, -1, "1B", 470000 }, /* round 214 */
    { 60, 7, -1, "1T", 8000000 },
    { 429, 1, -1, "1B", 470000 },
    { 429, 7, -1, "1T", 8000000 },
    { 60, 2, -1, "70B", 660000 },
    { 60, 3, -1, "200B", 750000 },
    { 60, 4, -1, "400B", 820000 }, /* round 137 */
    { 60, 5, -1, "1.000B", 880000 },
    { 60, 6, -1, "5.000B", 950000 },
    { 429, 2, -1, "60B", 650000 }, /* round 139: Beerus (Super), the same ladder */
    { 429, 3, -1, "200B", 750000 },
    { 429, 4, -1, "400B", 820000 },
    { 429, 5, -1, "1.000B", 880000 },
    { 429, 6, -1, "5.000B", 950000 },
    { 156, 1, -1, "550B", 1000000 },
    { 232, 4, -1, "90M", 0 }, /* round 49: Kaioken x50 form at its x30 (Goku Medio 3M x30). round 39b: Goku Kaioken x20 Traje 5 (Goku (Medio) Traje 5's form) = the Traje 1 model */
    { 724, 1, -1, "200B", 900000 }, /* Mr. Satan Super Saiyan Traje 2: Goku SSJ God level */
    /* Trunks (DBS) 445 & 446: costumes 0..3 (and 4..6 mapped to 0,2,3) from Super ISO Future Trunks (39, 40) */
    { 445, 0,  0, "110M",  150000 },
    { 445, 1,  1, "110M",  150000 },
    { 445, 2,  2, "110M",  150000 },
    { 445, 3,  3, "110M",  150000 },
    { 446, 0,  4, "5.5MM", 260000 },
    { 446, 1,  5, "5.5MM", 260000 },
    { 446, 2,  6, "5.5MM", 260000 },
    { 446, 3,  7, "5.5MM", 260000 },
    /* Piccolo (Super) 444: costumes 2 & 3 from Piccolo (23) */
    { 444, 2,  8, NULL, 0 },
    { 444, 3,  9, NULL, 0 },
    /* Master Roshi 66 & 191: costume 1 from Super ISO Roshi (66, 67) */
    {  66, 1, 10, "5.000",  60000 },
    { 191, 1, 11, "30.000", 80000 },
    /* Tenshinhan (U.9) 491 & Mestre Kuririn (U.9) 489: costume 4 */
    { 491, 4, 12, NULL, 0 },
    { 489, 4, 13, NULL, 0 },
    /* Cabba (351, 352), Caulifla (367, 368), Kale (369, 400, 370), Kefla (371, 372) */
    { 351, 1, 14, NULL, 0 },
    { 352, 1, 15, NULL, 0 },
    { 367, 1, 16, NULL, 0 },
    { 368, 1, 17, NULL, 0 },
    { 369, 1, 18, NULL, 0 },
    { 400, 1, 19, NULL, 0 },
    { 370, 1, 20, NULL, 0 },
    { 371, 1, 21, NULL, 0 },
    { 372, 1, 22, NULL, 0 },
    /* Goten U.16/18 (482, 483) & Trunks U.16/18 (484, 485): costume 4 = Goten/Trunks (Superhero) */
    { 482, 4, 23, NULL, 0 },
    { 483, 4, 24, NULL, 0 },
    { 484, 4, 25, NULL, 0 },
    { 485, 4, 26, NULL, 0 },
    /* Majin Buu (112): costume 3 = Majin Buu (Super ISO) */
    { 112, 3, 27, "25MM", 310000 },
    /* What If v2 ISO variants. Krillin/Yamcha/Tien U.9 use idx 79..81: idx 28..31 belong to the
       Super ISO variants (Moro 389, Goku Super 420/421) and sharing them loaded the wrong model. */
    { 489, 5, 79, NULL, 0 },
    { 490, 4, 80, NULL, 0 },
    { 491, 5, 81, NULL, 0 },
    { 159, 4, -1, "85M",    150000 },
    { 160, 4, -1, "4.25MM", 255000 },
    { 163, 4, -1, "8.5MM",  275000 },
    { 281, 4, -1, "34MM",   310000 },
    { 482, 5, 37, "45M",    120000 },
    { 482, 6, 38, "45M",    120000 },
    { 483, 5, 39, "2.25MM", 220000 },
    { 484, 5, 40, "45M",    120000 },
    { 484, 6, 68, "45M",    120000 },
    { 485, 5, 41, "2.25MM", 220000 },
    { 485, 6, 69, "2.25MM", 220000 },
    { 563, 5, 70, "4.5MM",  235000 },
    { 563, 6, 71, "4.5MM",  235000 },
    {  17, 3, 42, "100M",   150000 },
    {  18, 3, 43, "5MM",    260000 },
    {  19, 3, 44, "10MM",   280000 },
    {  46, 2, 45, "20M",    120000 },
    {  47, 2, 46, "1MM",    205000 },
    {  44, 3, 47, "20M",    120000 },
    {  45, 3, 48, "1MM",    205000 },
    {  77, 2, 49, NULL,   0 },
    {  77, 3, 50, NULL,   0 },
    {  77, 4, -1, "3M",   100000 },
    {  80, 3, 53, NULL,   0 },
    {  80, 4, 54, NULL,   0 },
    {  80, 5, -1, "4M",   105000 },
    { 121, 4, 57, "3M",   100000 },
    { 131, 3, 58, "150M", 160000 },
    { 132, 3, 59, "7.5MM",270000 },
    { 133, 3, 60, "200MM",405000 },
    { 131, 4, 58, "1MM",  205000 },
    { 132, 4, 59, "50MM", 365000 },
    { 133, 4, 60, "2.5B", 560000 },
    { 573, 4, -1, "5B",   620000 },
    { 574, 4, -1, "10B",  680000 },
    { 489, 6, 61, NULL,   0 },
    { 489, 7, 62, NULL,   0 },
    { 490, 5, 63, NULL,   0 },
    { 490, 6, 64, NULL,   0 },
    { 490, 7, 65, NULL,   0 },
    { 491, 6, 66, NULL,   0 },
    { 491, 7, 67, NULL,   0 },
    { 175, 0, 72, NULL,   0 },
    { 188, 0, 73, NULL,   0 },
    { 821, 4, 90, NULL,   0 }, /* round 49c: Krilin (What If) Trajes 5-6, from the What If ISO (slot 25) */
    { 821, 5, 91, NULL,   0 },
    { 581, 4, 92, NULL,   0 }, /* round 49c: his Kaioken al Limite in those Trajes (slot 148) */
    { 581, 5, 93, NULL,   0 },
    {  71, 4, -1, "10M",  115000 },
    { 586, 1, -1, "10M",  115000 },
    { 128, 2, 74, "350M", 175000 },
    {  31, 2, -1, "30M",  125000 },
    {  32, 2, -1, "1.5MM", 215000 },
    {  33, 2, -1, "3MM",  240000 },
    {  75, 2, 75, "3M",   100000 },
    { 190, 2, 76, "3.5M", 105000 },
    /* 27av: Pumbukin / Tottepo Traje 3, trained base = their Super Saiyajin / 50 (same model) */
    { 195, 2, -1, "2.7M", 100000 },
    { 197, 2, -1, "3.1M", 110000 },
    /* King Piccolo (155): Traje 1 = rejuvenated (young model), Traje 2 = old King Piccolo (official 260) */
    { 155, 0, -1, "320",  80000 },
    { 155, 1, -1, "260",  70000 },
    /* Garlic Jr. saga costumes (models premapped to 118 c1/c2 and 173 c0/c1): c4 immortal, c5 mortal */
    { 118, 4, -1, "1M", 90000 },
    { 118, 5, -1, "1M", 90000 },
    { 173, 4, -1, "3M", 0 },      /* HP = 173 row 120000 (stats review B1) */
    { 173, 5, -1, "3M", 0 },
    { 173, 2, -1, "371", 0 },     /* Garlic Jr. c2 -> Super c2 (model premapped to c0); disc label slot 2 is Cacao's 6.500 */
    { 323, 2, 77, "2.7M", 100000 },
    { 324, 2, 78, "3.1M", 100000 },
    /* Moro (389): Trajes 3..7 = Moro Envejecido (v28) ordenados de menor a mayor, Traje 8 = Young Form (v29) */
    { 389, 2, 28, "22.000M", 340000 },
    { 389, 3, 28, "100MM",   440000 },
    { 389, 4, 28, "2B",      520000 },
    { 389, 5, 28, "20B",     620000 },
    { 389, 6, 28, "450B",    850000 },
    { 389, 7, 29, "1.100B",  950000 },
    /* Goku Super SSJ2 (420) & SSJ3 (421) Traje 3 (costume 2) desde ISO Super */
    { 420, 2, 30, NULL,           0 },
    { 421, 2, 31, NULL,           0 },
    /* Round 6 (Super ISO): Vegeta Ultra Ego (Super) slot 178. 425 is only reached in battle as Vegeta Super 423
       costume 6 -> 425 costume 6, so that costume shows the main Super ISO UE model (slot 178 c0, idx 82).
       idx 83..85 (slot 178 c1..c3) are extracted but unused until 425 gets a selectable costume path. */
    { 425, 6, 82, NULL,           0 },
    /* Piccolo Power Awakening slot 144 c0..c2 onto Piccolo (Super) Definitivo 406 costumes 1..3 (idx 86..88), inherit power */
    { 406, 1, 86, NULL,           0 },
    { 406, 2, 87, NULL,           0 },
    { 406, 3, 88, NULL,           0 },
    /* idx 89: What-If Future Gohan T1 (moved off idx 31, which is Goku SSJ3 421 c2). Not referenced: 159 c4 keeps -1. */
    /* Round 6: Gohan (AF) = new costume 4 of Gohan (Adulto) 17/18/19 (base model, ~+35% power), the only route to SSJ4 613 */
    {  17, 4, -1, "101M",    150000 }, /* stats review D4: HP like costume 3 (same power) */
    {  18, 4, -1, "5.060M",  260000 },
    {  19, 4, -1, "10.125M", 280000 },
    /* Round 8 stats review: power strings that leaked from other slots (A) and costume HP (D) */
    {  62, 3, -1, "1MM",   140000 }, /* P3 Tapion c3: label slot 3 inherited Android 17 GT's 200MM */
    {  27, 2, -1, "90M",   150000 }, /* P4 Tenshinhan c2 (Cell saga) */
    { 110, 1, -1, "45MM",       0 }, /* P5 Gogeta c1 = c0 (was 10B, above its SSJ forms) */
    {  66, 3, -1, "139",        0 }, /* P6 Roshi c3: 288 was Mr. Popo's label */
    { 191, 3, -1, "180",        0 }, /* P6 Roshi Max Power c3 */
    { 260, 0, -1, "28MM",       0 }, /* P7 Gomah (320 was Garlic Jr.'s label) */
    { 211, 3, -1, "30.000",     0 }, /* B10 Zarbon transformed c3 = Zarbon c3 */
    { 113, 0, -1, "25MM",       0 }, /* B15 Majin Buu (Pura Maldad) >= Majin Buu c0 */
    { 113, 1, -1, "25MM",       0 },
    { 113, 2, -1, "100MM", 440000 }, /* B15 from Majin Buu c2 (100MM, 440000) */
    {  13, 4, -1, NULL,     90000 }, /* D1 Gohan (Nino) c4 1.2M */
    { 167, 2, -1, NULL,    155000 }, /* D6 Piccolo (Medio) Saga Namek 100M costumes */
    { 167, 3, -1, NULL,    155000 },
    { 409, 2, -1, NULL,    155000 },
    {   3, 2, -1, NULL,    150000 }, /* D8 Goku (Fin) c2 250M */
    {   7, 2, -1, NULL,    150000 }, /* D8 Goku (GT) c2/c3 1.25MM */
    {   7, 3, -1, NULL,    150000 },
};

#include "mod_r135_roster.h"
static inline const CostumeVariantEntry *cv_find(int chara, int costume) {
    unsigned i;
    if ((chara == 445 || chara == 446) && costume >= 4 && costume <= 6) {
        costume = (costume == 4) ? 0 : (costume == 5) ? 2 : 3;
    }
    /* Round 84b: the base (159) too, so Traje 6 has Traje 5's power and health in every form */
    if ((chara == 159 || chara == 160 || chara == 163 || chara == 281) && costume >= 4 && costume <= 6) {
        costume = 4;
    }
    if ((chara == 483) && costume == 6) {
        costume = 5;
    }
    for (i = 0; i < sizeof(kCostumeVariants) / sizeof(kCostumeVariants[0]); i++) {
        if (kCostumeVariants[i].chara == chara && kCostumeVariants[i].costume == costume) {
            return &kCostumeVariants[i];
        }
    }
    return NULL;
}

static inline const char *cv_power_override(int chara, int costume) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    if (chara >= R135_FIRST_ID) { const R135Outfit *o = r135_some(chara, costume); return o ? o->power : NULL; } /* round 135 */
    if (v && v->powerOverride) return v->powerOverride;
    if (chara == 486 && costume == 2) return "9MM";
    if (chara == 487 && costume == 2) return "450MM";
    if (chara == 759 && costume == 2) return "900MM"; /* round 157 */
    if (chara == 488 && costume == 2) return "3.6B";
    if (chara == 48  && costume == 2) return "4MM";
    if (chara == 49  && costume == 2) return "200MM";
    if (chara == 50  && costume == 2) return "1.6B";
    if (chara == 567 && costume == 2) return "400MM";
    if (chara == 571 && costume >= 2) return "7M";
    if (chara == 572 && costume >= 2) return "350M";
    if (chara == 573 && costume == 4) return "1B";
    if (chara == 574 && costume == 4) return "20B";
    if (chara == 564 && costume >= 4 && costume <= 6) return "54MM";   /* Gohan (AF) SSJ3 (round 119: 6 / 7) */
    if (chara == 825 || chara == 827) { static const char *const p[4] = {"180M", "110.000M", "100B", "550B"}; return p[costume & 3]; } /* round 120: Goku (Fin) / Goku (Super) base, God, Blue */
    if (chara == 826) { static const char *const p[4] = {"360M", "220.000M", "200B", "1.100B"}; return p[costume & 3]; }     /* Modo Serio x2 */
    if (chara == 397) return costume == 3 ? "180M" : costume == 2 ? "90M" : "60M"; /* round 49: Goku (Medio Peliculas Z) Kaioken: x20 / x50 form at x30 / Maximo at x60 */
    if (chara == 363) return "1.100B";                /* round 49: Goku Blue Kaioken (Beta 8 id) = Blue x2; the Kaioken climbs from there */
    return NULL;
}

static inline int cv_hp_override(int chara, int costume) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    if (chara >= R135_FIRST_ID) { const R135Outfit *o = r135_some(chara, costume); return o ? o->hp : 0; } /* round 135 */
    if (v && v->hpOverride > 0) return v->hpOverride;
    if (chara == 486 && costume == 2) return 275000;
    if (chara == 487 && costume == 2) return 665000;
    if (chara == 759 && costume == 2) return 745000; /* round 157 */
    if (chara == 488 && costume == 2) return 830000;
    if (chara == 48  && costume == 2) return 250000;
    if (chara == 49  && costume == 2) return 525000;
    if (chara == 50  && costume == 2) return 780000;
    if (chara == 567 && costume == 2) return 640000;
    if (chara == 571 && costume >= 2) return 110000;
    if (chara == 572 && costume >= 2) return 175000;
    if (chara == 573 && costume == 4) return 750000;
    if (chara == 574 && costume == 4) return 920000;
    if (chara == 564 && costume >= 4 && costume <= 6) return 360000;   /* Gohan (AF) SSJ3 (round 119: 6 / 7) */
    if (chara >= 825 && chara <= 827) { static const int h[4] = {150000, 400000, 900000, 1000000}; return h[costume & 3]; } /* round 120 */
    return 0;
}

static inline int cv_file_id(int chara, int costume, int damaged, int kind) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    int base;
    if (v == NULL || v->variantIdx < 0) return -1;
    if (chara == 389 && (v->variantIdx == 28 || v->variantIdx == 29) && (kind == 1 || kind == 2)) { /* Moro anim/super sets */
        return 0x43000000 | (11400 + (v->variantIdx - 28) * 2 + (kind == 2 ? 1 : 0));
    }
    base = 11000 + v->variantIdx * 4;
    if (kind == 0) return 0x43000000 | (base + (damaged ? 1 : 0));
    if (kind == 4) return 0x43000000 | (base + 2);
    return -1;
}

#endif /* MOD_COSTUME_VARIANTS_H */
