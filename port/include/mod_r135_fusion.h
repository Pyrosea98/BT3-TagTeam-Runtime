/* Round 135: the fusions of the new fighters. As with Black and Zamasu, a fusion belongs to certain Trajes and to one partner:
   this list is all there is (the user: not everybody with everybody). At least one of the two is new; one of the roster
   comes in only where there is no new version of him, and the roster's own recipes stay as they were. The result is a new
   fighter too, in the Traje of that saga, and in the form of the one who starts it when it has one with the same name.
   In a fighter's parameters a recipe of these is a slot "Potara" (sequence 2) or "dance" (1) with result R135_FU_TOKEN:
   who the partner is decides the rest. Included by plat_beta8.c. */
#ifndef MOD_R135_FUSION_H
#define MOD_R135_FUSION_H
#include "mod_r135_roster.h"
#define R135_FU_TOKEN 254
#define T_(n) (1 << ((n) - 1))
enum { RO_GOKU_NAMEK = -1, RO_GOKU_BUU = -2, RO_SHIN = -3 }; /* of the roster */
typedef struct { short a; unsigned char ta; short b; unsigned char tb; unsigned char seq; short id; unsigned char t; } R135Fusion;
static const R135Fusion kR135Fusions[] = { /* one, its Trajes; the other, his; 1 dance, 2 Potara; the fusion, its Traje */
    { R135_ID_GOKU_SAGAS_SUPER, T_(5), R135_ID_VEGETA_SAGAS_SUPER, T_(4) | T_(5), 2, R135_ID_VEGETTO_WHAT_IF, 3 }, /* Black */
    { R135_ID_GOKU_SAGAS_SUPER, T_(5), R135_ID_VEGETA_KAIOKEN, T_(6), 2, R135_ID_VEGETTO_WHAT_IF, 4 },             /* Black, with the Kaioken */
    { R135_ID_GOKU_SAGAS_SUPER, T_(5), RO_SHIN, 255, 2, R135_ID_GOKU_Y_SHIN_WHAT_IF, 1 },
    { R135_ID_GOKU_SAGAS_SUPER, T_(6), R135_ID_VEGETA_SAGAS_SUPER, T_(6) | T_(7), 1, R135_ID_GOGETA_WHAT_IF, 3 },  /* the Power, against Jiren */
    { R135_ID_GOKU_DEATH_BATTLE, 255, R135_ID_VEGETA_KAIOKEN, T_(8), 2, R135_ID_VEGETTO_WHAT_IF, 5 },              /* Xeno */
    { R135_ID_GOKU_DEATH_BATTLE, 255, R135_ID_VEGETA_KAIOKEN, T_(8), 1, R135_ID_GOGETA_WHAT_IF, 4 },
    { R135_ID_VEGETA_KAIOKEN, T_(1), RO_GOKU_NAMEK, 255, 2, R135_ID_VEGETTO_WHAT_IF, 1 },                          /* Namek */
    { R135_ID_VEGETA_KAIOKEN, T_(3), RO_GOKU_BUU, 255, 2, R135_ID_VEGETTO_WHAT_IF, 2 },                            /* Buu */
    { R135_ID_VEGETA_KAIOKEN, T_(3), RO_GOKU_BUU, 255, 1, R135_ID_GOGETA_WHAT_IF, 1 },
    { R135_ID_GOHAN_WHAT_IF, T_(2), RO_GOKU_BUU, 255, 2, R135_ID_GOKHAN, 1 },                                      /* Buu; Ultimate */
    { R135_ID_GOHAN_WHAT_IF, T_(3), RO_GOKU_BUU, 255, 2, R135_ID_GOKHAN, 2 },
    { R135_ID_GOTEN_WHAT_IF, T_(1), R135_ID_TRUNKS_WHAT_IF, T_(1), 1, R135_ID_GOTENKS_WHAT_IF, 1 },                     /* each Goten, his Trunks and their Gotenks */
    { R135_ID_GOTEN_WHAT_IF, T_(2), R135_ID_TRUNKS_WHAT_IF, T_(2), 1, R135_ID_GOTENKS_WHAT_IF, 2 },
    { R135_ID_GOTEN_WHAT_IF, T_(3), R135_ID_TRUNKS_WHAT_IF, T_(3), 1, R135_ID_GOTENKS_WHAT_IF, 3 },
    { R135_ID_GOTEN_WHAT_IF, T_(4), R135_ID_TRUNKS_WHAT_IF, T_(4), 1, R135_ID_GOTENKS_WHAT_IF, 4 },
    { R135_ID_GOTEN_WHAT_IF, T_(5), R135_ID_TRUNKS_WHAT_IF, T_(5), 1, R135_ID_GOTENKS_WHAT_IF, 5 },
    { R135_ID_GOTEN_WHAT_IF, T_(6), R135_ID_TRUNKS_WHAT_IF, T_(6), 1, R135_ID_GOTENKS_WHAT_IF, 6 },
    { R135_ID_GOTEN_WHAT_IF, T_(7), R135_ID_TRUNKS_WHAT_IF, T_(7), 1, R135_ID_GOTENKS_WHAT_IF, 7 },
    { R135_ID_GOHAN_DEL_FUTURO_WHAT_IF, T_(4), R135_ID_TRUNKS_DEL_FUTURO_WHAT_IF, T_(3), 2, R135_ID_GOHANKS_DEL_FUTURO_WHAT_IF, 1 }, /* Babidi */
    { R135_ID_GOHAN_DEL_FUTURO_WHAT_IF, T_(6), R135_ID_TRUNKS_DEL_FUTURO_WHAT_IF, T_(5), 2, R135_ID_TRUHAN_WHAT_IF, 1 },             /* Black */
    { R135_ID_GOKU_BLACK_WHAT_IF, T_(1) | T_(2), R135_ID_BABY_WHAT_IF, T_(3), 2, R135_ID_BABY_VEGETTO_BLACK, 1 },
    { R135_ID_GOKU_BLACK_WHAT_IF, T_(1) | T_(2), R135_ID_BABY_WHAT_IF, T_(4), 2, R135_ID_BABY_VEGETTO_BLACK, 2 },
    { R135_ID_GOTEN_KAKUMEI, T_(1), R135_ID_TRUNKS_KAKUMEI, T_(1), 1, R135_ID_GOTENKS_KAKUMEI, 1 }, /* round 145: the same Traje, both */
    { R135_ID_GOTEN_KAKUMEI, T_(2), R135_ID_TRUNKS_KAKUMEI, T_(2), 1, R135_ID_GOTENKS_KAKUMEI, 2 },
    { R135_ID_GOTEN_KAKUMEI, T_(3), R135_ID_TRUNKS_KAKUMEI, T_(3), 1, R135_ID_GOTENKS_KAKUMEI, 3 },
    { R135_ID_GOTEN_KAKUMEI, T_(4), R135_ID_TRUNKS_KAKUMEI, T_(4), 1, R135_ID_GOTENKS_KAKUMEI, 4 },
    { R135_ID_GOTEN_KAKUMEI, T_(5), R135_ID_TRUNKS_KAKUMEI, T_(5), 1, R135_ID_GOTENKS_KAKUMEI, 5 },
    { R135_ID_CAULIFLA_KAKUMEI, T_(4), R135_ID_KALE_KAKUMEI, T_(4), 2, R135_ID_KEFLA_KAKUMEI, 1 }, /* round 146: the two with a cape */
    { R135_ID_CAULIFLA_KAKUMEI, T_(1) | T_(3), R135_ID_KALE_KAKUMEI, T_(1) | T_(4), 2, R135_ID_KEFLA_KAKUMEI, 1 }, /* round 174 (the user) */
};
#undef T_
#define R135_FUSIONS ((int)(sizeof(kR135Fusions) / sizeof(kR135Fusions[0])))
/* is c, in this costume (from 0), the one of the list? */
static int r135_fu_is(int c, int costume, int who, int trajes) {
    static const short namek[] = {1,2,231,232,0}, buu[] = {3,4,5,6,0}, shin[] = {58,0};
    static const short *const ro[] = {namek, buu, shin};
    const short *l;
    if (who > 0) return r135_card(c) && r135_card(c)->owner == who && (trajes >> (costume & 7) & 1);
    for (l = ro[-1 - who]; *l; l++) if (*l == c) return 1;
    return 0;
}
/* The fused fighter (its base form) of a pair with this sequence, -1 none; *outfit: its Traje, from 0 */
static int r135_fu_pair(int a, int ca, int b, int cb, int seq, int *outfit) {
    int i;
    for (i = 0; i < R135_FUSIONS; i++) {
        const R135Fusion *f = &kR135Fusions[i];
        if (f->seq != seq || !((r135_fu_is(a, ca, f->a, f->ta) && r135_fu_is(b, cb, f->b, f->tb)) ||
                               (r135_fu_is(b, cb, f->a, f->ta) && r135_fu_is(a, ca, f->b, f->tb)))) continue;
        if (outfit) *outfit = f->t - 1;
        return f->id;
    }
    return -1;
}
/* bit 1: it has a dance, bit 2: a Potara */
static int r135_fu_has(int c, int costume) {
    int i, r = 0;
    for (i = 0; i < R135_FUSIONS; i++)
        if (r135_fu_is(c, costume, kR135Fusions[i].a, kR135Fusions[i].ta) || r135_fu_is(c, costume, kR135Fusions[i].b, kR135Fusions[i].tb)) r |= kR135Fusions[i].seq;
    return r;
}
#endif
