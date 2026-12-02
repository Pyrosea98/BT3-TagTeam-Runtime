#ifndef MOD_SUPER_EXP_H
#define MOD_SUPER_EXP_H

#include <stddef.h>

#define SX_FIRST_ID 523
#define SX_LAST_ID  556
#define SX_COUNT    (SX_LAST_ID - SX_FIRST_ID + 1) /* 34 */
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
    { 524,  77, 2, "Tagoma",                            "40MM",   320000, 100000, 100000, 7,  -1 },
    { 525,  79, 4, "Shisame",                           "1.5MM",  220000,  90000, 100000, 6,  -1 },
    { 526, 157, 2, "Jaco",                              "10.000",  60000,  50000, 100000, 4,  -1 },
    { 527, 102, 3, "Androide 18 (Super)",               "600M",   190000,  85000, 100000, 6,  -1 },
    { 528,  13, 2, "Monaka",                            "20",      40000,  40000, 100000, 3,  -1 },
    /* 529..532: Gohan (Fukkatsu No F) */
    { 529,  17, 3, "Gohan (Fukkatsu No F)",             "40M",    120000,  70000, 100000, 5,  -1 },
    { 530,  18, 3, "Gohan (FnF) Super Saiyajin",        "2MM",    220000,  90000, 100000, 6, 529 },
    { 531,  19, 3, "Gohan (FnF) Super Saiyajin 2",      "4MM",    250000,  95000, 100000, 6, 529 },
    { 532,  21, 3, "Gohan (FnF) Potencial Unleashed",   "60MM",   380000, 100000, 100000, 7, 529 },
    /* 533..534: Copy Vegeta */
    { 533,  34, 3, "Copy Vegeta",                       "110MM",  380000, 100000, 100000, 7,  -1 },
    { 534,  34, 3, "Copy Vegeta Super Saiyan Blue",     "550B",   720000, 100000, 100000, 7, 533 },
    /* 535..539: Frost (U.6) */
    { 535,  91, 2, "Frost (U.6) 1a Forma",              "57.4M",  140000,  75000, 100000, 5,  -1 },
    { 536,  92, 2, "Frost (U.6) 2a Forma",              "114.4M", 140000,  80000, 100000, 5, 535 },
    { 537,  93, 2, "Frost (U.6) 3a Forma",              "230M",   160000,  85000, 100000, 6, 535 },
    { 538,  94, 2, "Frost (U.6) Forma Final",           "6.5MM",  260000,  95000, 100000, 6, 535 },
    { 539,  95, 2, "Frost (U.6) 100% Poder",            "13MM",   320000, 100000, 100000, 7, 535 },
    /* 540..546: Universe 6 / ToP / Moro */
    { 540,  83, 2, "Botamo (U.6)",                      "270M",   180000,  80000, 100000, 6,  -1 },
    { 541,  84, 2, "Magetta (U.6)",                     "15MM",   340000, 100000, 100000, 7,  -1 },
    { 542,  23, 4, "Saonel (U.6)",                      "57MM",   360000, 100000, 100000, 7,  -1 },
    { 543,  23, 2, "Pirina (U.6)",                      "57MM",   360000, 100000, 100000, 7,  -1 },
    { 544, 100, 2, "Dyspo (U.11)",                      "250B",   650000, 100000, 100000, 7,  -1 },
    { 545,  24, 4, "Seven Three",                       "88MM",   380000, 100000, 100000, 7,  -1 },
    { 546,  86, 1, "Saganbo",                           "2B",     480000, 100000, 100000, 7,  -1 },
    /* 547..548: Gammas (after Cell Max) */
    { 547, 101, 1, "Gamma 1",                           "400B",   650000, 100000, 100000, 7,  -1 },
    { 548, 101, 1, "Gamma 2",                           "400B",   650000, 100000, 100000, 7,  -1 },
    /* 549..556: New SSJ2 / SSJ Rage / Skinny Buu forms */
    { 549,  39, 7, "Trunks (DBS) Super Saiyajin 2",              "11MM",   280000, 100000, 100000, 7, 445 },
    { 550,  41, 7, "Trunks (DBS) Super Saiyajin Rage",           "300MM",  585000, 100000, 100000, 7, 445 },
    { 551,  44, 2, "Cabba Super Saiyajin 2",                     "10MM",   260000,  95000, 100000, 6, 351 },
    { 552,  56, 2, "Caulifla Super Saiyajin 2",                  "11.5MM", 260000,  95000, 100000, 6, 367 },
    { 553,  56, 2, "Kale Super Saiyajin 2",                      "15MM",   300000, 100000, 100000, 7, 369 },
    { 554,  56, 2, "Kefla Super Saiyajin 2",                     "10T",    850000, 100000, 100000, 7, 371 },
    { 555, 112, 1, "Skinny Majin Buu",                           "50MM",   365000, 100000, 100000, 7, 112 },
    { 556,  39, 7, "Trunks (DBS) Super Saiyajin 2 (Full Power)", "44MM",   355000, 100000, 100000, 7, 445 },
};

static inline const SuperExpCharInfo *sx_find(int chara) {
    if (chara < SX_FIRST_ID || chara > SX_LAST_ID) return NULL;
    return &kSuperExpChars[chara - SX_FIRST_ID];
}

static inline int sx_file_id(int chara, int costume, int damaged, int kind) {
    const SuperExpCharInfo *info = sx_find(chara);
    int c, k, base;
    if (info == NULL) return -1;
    c = (costume >= 0 && costume < info->costumes) ? costume : 0;
    if ((chara == 549 || chara == 550 || chara == 556) && c >= 4 && c <= 6) {
        c = (c == 4) ? 0 : (c == 5) ? 2 : 3;
    }
    if (kind == 4) k = 10;
    else if (kind == 0) k = damaged ? (4 + c) : c;
    else if (kind == 1) k = 8;
    else if (kind == 2) k = 9;
    else return -1;
    base = 9000 + (chara - SX_FIRST_ID) * 12;
    return 0x43000000 | (base + k);
}

static inline int sx_has_new_form(int source) {
    return source == 445 || source == 446 || source == 351 || source == 352 ||
           source == 367 || source == 368 || source == 369 || source == 370 ||
           source == 400 || source == 371 || source == 372 || source == 112;
}

static inline int sx_resolve(int source, int target) {
    if (target < 0 || target == 255) return -1;
    if (sx_find(source) == NULL && !sx_has_new_form(source)) return -1;
    if (source == 112 && target == SX_R(555)) return 555;
    if (source == 555 && target == 112) return 112;
    if (target >= 129 && target < 129 + SX_COUNT) {
        if (sx_find(source) == NULL && target < 155) return -1;
        return SX_FIRST_ID + (target - 129);
    }
    if (sx_find(source) != NULL) {
        if (source == 549 || source == 550 || source == 556) {
            if (target == 39) return 445;
            if (target == 40) return 446;
            return target; /* Trunks DBS forms back to 445/446 */
        }
        if (source == 551) return target; /* Cabba SSJ2 -> 351/352 */
        if (source == 552) return target; /* Caulifla SSJ2 -> 367/368 */
        if (source == 553) return target; /* Kale SSJ2 -> 369/400/370 */
        if (source == 554) return target; /* Kefla SSJ2 -> 371/372 */
    }
    return -1;
}

static inline void sx_set_slots(unsigned char *p, const unsigned char t[4], const unsigned char c[4],
                                const unsigned char d[4], const unsigned char s[4], unsigned char def) {
    int j;
    (void)c;
    for (j = 0; j < 4; j++) {
        p[0x98 + j] = t[j];
        p[0x9C + j] = s[j];
        p[0xA0 + j] = d[j];
        p[0xA4 + j] = (t[j] == 255) ? 0 : (d[j] ? 1 : 2);
        p[0xA8 + j] = 255;
    }
    p[0xAC] = def;
}

static inline void sx_patch_param(int source, int costume, unsigned char *p) {
    int j, k;
    if (sx_find(source) == NULL) return;
    for (j = 0; j < 3; j++) {
        p[0xB4 + j] = 255; p[0xAE + j] = 0; p[0xB1 + j] = 0; p[0xB7 + j] = 255;
        for (k = 0; k < 4; k++) p[0xBA + 4 * j + k] = 255;
    }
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
    case 551: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 552: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 553: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 554: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 555: { const unsigned char t[4]={255,255,255,112},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    default: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    }
}

#endif /* MOD_SUPER_EXP_H */
