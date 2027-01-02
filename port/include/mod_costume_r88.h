#ifndef MOD_COSTUME_R88_H
#define MOD_COSTUME_R88_H
/* Round 88: costumes added by copying another one (model, power, health), with fewer forms.
   - Gohan (Joven, Saga de Cell, 14 / SSJ 15 / SSJ2 16) Traje 5 (index 4) = Traje 4 (index 3), up to SSJ (no 16).
   - Trunks (Saga de Cell, 29M, 41 / Dai Ni 42 / Dai San 43) Traje 6 (index 5) = Traje 1 (index 0), up to Dai Ni (no 43).
   - (Round 84b) Gohan del Futuro Traje 6 shares Traje 5 through cv_find / mod_super_exp.h. */
static inline int r88_is_teen_gohan(int chara) { return chara >= 14 && chara <= 16; }
static inline int r88_is_cell_trunks(int chara) { return chara >= 41 && chara <= 43; }
/* Round 90: Cell 1a forma (105) Traje 5 (index 4) = Traje 1 with no form at all; Traje 6 (index 5) = Traje 1 up to
   the 2a forma (106, also Traje 1's model, power and health), never Perfecto (107). */
static inline int r90_is_early_cell(int chara) { return chara == 105 || chara == 106; }
/* Round 93: Hit (428) Traje 5 (index 4) = Traje 1, "Hit (Anime)" with Pure Progress (Trajes 1..4 are "Hit (Manga)").
   Round 94: Dyspo (544) Traje 3 (index 2) = Traje 1, Velocidad de la Luz Maxima. */
static inline int r93_is_hit_anime(int chara, int costume) { return chara == 428 && (costume == 2 || costume == 3); } /* Round 113: Traje 3 (Traje 1's look) and Traje 4 (Traje 2's) */
static inline int r94_is_dyspo_light(int chara, int costume) { return chara == 544 && costume == 2; }
/* the costume whose model, power and health this one uses */
/* Round 119: Gohan (AF) Traje 6 / 7 (index 5 / 6) = Traje 5 (index 4) in route, power and health; only the SSJ4
   (613) wears another model (Port_Beta8FileId). */
static inline int r119_is_gohan_af_copy(int chara, int costume) {
    return ((chara >= 17 && chara <= 19) || chara == 564 || chara == 613) && (costume == 5 || costume == 6);
}
/* Round 134: Goku (GT) Traje 4 (index 3) = Traje 3 in every form (look, techniques, fusions), with the
   Kaioken state (kk_cap) and a power of his own (r134_gt_power): a Goku who has mastered it. The game's table gives Goku (GT)
   three costumes, so round 49's Traje 4 could never be chosen, and it would have worn Traje 1's body. */
static inline int r134_is_goku_gt(int chara) { return (chara >= 7 && chara <= 10) || chara == 233; }
static inline int r134_is_gt_copy(int chara, int costume) { return r134_is_goku_gt(chara) && costume == 3; }
/* Round 142: Vegeta (GT) Trajes 4, 5 and 6 (indexes 3 to 5) = Traje 2 (look, techniques, health) with a Super Saiyan 3 of his
   own (733) between the SSJ2 and the SSJ4, a Super Saiyan 4 Full Power (749) above it, and without the golden Great Ape. Traje 4 never fuses; Traje 5 fuses with Trajes 1 to 3
   of Goku (GT); Traje 6 has the power of Goku (GT) Traje 4 and fuses with that one only. */
static inline int r142_is_vegeta_gt(int chara) { return chara == 122 || chara == 240 || chara == 236 || chara == 38 || chara == 733 || chara == 749; }
static inline int r142_is_vgt_copy(int chara, int costume) { return r142_is_vegeta_gt(chara) && costume >= 3 && costume <= 5; }
/* 1: this Vegeta (GT) may fuse with this Goku (GT) at all */
static inline int r142_gt_pair(int vcost, int gcost) {
    if (vcost == 2 || vcost == 3) return 0;
    if (vcost == 4) return gcost >= 0 && gcost <= 2;
    if (vcost == 5) return gcost == 3;
    return 1;
}
/* 0: a fusion with a Vegeta (GT) in it that the outfits forbid. Any other pair of fighters: 1. */
static inline int r142_fusion_ok(int source, int scost, int partner, int pcost, int result) {
    const int sv = r142_is_vegeta_gt(source), pv = r142_is_vegeta_gt(partner);
    const int v = sv ? scost : pcost, g = sv ? pcost : scost, goku = sv ? partner : source;
    if (!sv && !pv) return 1;
    if (!r134_is_goku_gt(goku)) return v < 2;
    if (!r142_gt_pair(v, g)) return 0;
    if (v >= 4 || goku == 10 || goku == 233) return 1;
    /* Trajes 1 and 2, below the SSJ4: the Potara asks for Goku's Traje 3 (or its copy, Traje 4), as it always did; the
       dance too when he is the one who starts it. */
    if (result == 215 || result == 220 || !sv) return g == 2 || g == 3;
    return 1;
}
/* Five times Traje 3 in every form: his base is what grew, the forms multiply it as they always did. NULL: not him. */
static inline const char *r134_gt_power(int chara, int costume) {
    if (r142_is_vegeta_gt(chara) && costume == 5) switch (chara) { /* round 142: the same steps as his Goku */
    case 122: return "6.250M";
    case 240: return "312.500M";
    case 236: return "625.000M";
    case 733: return "2.5B";
    case 38: return "25B";
    case 749: return "50B";
    }
    if (!r134_is_gt_copy(chara, costume)) return 0;
    switch (chara) {
    case 7: return "6.250M";
    case 8: return "312.500M";
    case 9: return "2.5B";
    case 10: return "25B";
    case 233: return "50B";
    }
    return 0;
}
static inline int r88_stat_costume(int chara, int costume) {
    if (r134_is_gt_copy(chara, costume)) return 2;
    if (r142_is_vgt_copy(chara, costume)) return 1;
    if (r119_is_gohan_af_copy(chara, costume)) return 4;
    if (r88_is_teen_gohan(chara) && costume == 4) return 3;
    if (r88_is_cell_trunks(chara) && costume == 5) return 0;
    if (r90_is_early_cell(chara) && (costume == 4 || costume == 5)) return 0;
    if (r93_is_hit_anime(chara, costume)) return costume == 3 ? 1 : 0;
    if (r94_is_dyspo_light(chara, costume)) return 0;
    return costume;
}
/* costumes of the chain (-1: unchanged) */
static inline int r88_costume_count(int chara) {
    if (r88_is_teen_gohan(chara)) return 5;
    if (r88_is_cell_trunks(chara)) return 6;
    if (r90_is_early_cell(chara)) return 6;
    if (chara == 428) return 4; /* Round 113: the old Trajes 3 and 4 are gone */
    if (chara == 544) return 3;
    if (r134_is_goku_gt(chara)) return 4;
    if (r142_is_vegeta_gt(chara)) return 6;
    return -1;
}
/* 0: this form is cut from the new costume */
static inline int r88_form_allowed(int base, int costume, int target) {
    if ((base == 14 || base == 15) && costume == 4 && target == 16) return 0;
    if ((base == 41 || base == 42) && costume == 5 && target == 43) return 0;
    if (base == 105 && costume == 4) return 0;                       /* Round 90: Cell Traje 5, no forms */
    if (base == 106 && costume == 4) return 0;
    if ((base == 105 || base == 106) && costume == 5 && target != 105 && target != 106) return 0; /* Traje 6: 1a <-> 2a */
    if (r134_is_gt_copy(base, costume) && target == 169) return 0;   /* Round 134: no Golden Great Ape, SSJ3 -> SSJ4 */
    if (r142_is_vegeta_gt(base) && (target == 733 || target == 749)) return r142_is_vgt_copy(base, costume); /* Round 142 */
    if (r142_is_vgt_copy(base, costume) && target == 169) return 0;
    if (base == 428 && target != 428) return 0; /* Round 93: Hit's Traje 3 carried Goku's forms (59, 58, 54, 110) */
    return 1;
}
#endif
