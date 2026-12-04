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
};

static inline const CostumeVariantEntry *cv_find(int chara, int costume) {
    unsigned i;
    if ((chara == 445 || chara == 446) && costume >= 4 && costume <= 6) {
        costume = (costume == 4) ? 0 : (costume == 5) ? 2 : 3;
    }
    for (i = 0; i < sizeof(kCostumeVariants) / sizeof(kCostumeVariants[0]); i++) {
        if (kCostumeVariants[i].chara == chara && kCostumeVariants[i].costume == costume) {
            return &kCostumeVariants[i];
        }
    }
    return NULL;
}

static inline int cv_file_id(int chara, int costume, int damaged, int kind) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    int base;
    if (v == NULL) return -1;
    base = 11000 + v->variantIdx * 4;
    if (kind == 0) return 0x43000000 | (base + (damaged ? 1 : 0));
    if (kind == 4) return 0x43000000 | (base + 2);
    return -1;
}

#endif /* MOD_COSTUME_VARIANTS_H */
