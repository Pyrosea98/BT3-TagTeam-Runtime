/* Round 145: Dragon Ball Kakumei (credit: Darkows, Poisson Labo and Reenko) and Broly (Super sagas). Pure: no game types,
   whole numbers. Who they are, their models and their power: mod_r135_roster.h (generated). */
#ifndef MOD_KAKUMEI_H
#define MOD_KAKUMEI_H
#include "mod_r135_roster.h"
#define KAK_EGO_COSTUME 4 /* Vegeta (Kakumei) Traje 5, "Ego and Instinct": two forms with the same power, changed at will */
/* 1: his Ultra Instinct, 2: his Ultra Ego; 0 any other fighter, form or Traje */
static inline int kak_ego_instinct(int c, int costume) {
    const R135Card *k = r135_card(c);
    if (!k || k->owner != R135_ID_VEGETA_KAKUMEI || costume != KAK_EGO_COSTUME) return 0;
    return k->twin == 377 ? 1 : k->twin == 425 ? 2 : 0;
}
static inline int kak_ego_pair(int a, int b, int costume) {
    int x = kak_ego_instinct(a, costume), y = kak_ego_instinct(b, costume);
    return x && y && x != y;
}
/* the other one of the two, -1 none */
static inline int kak_ego_other(int c, int costume) {
    int i, me = kak_ego_instinct(c, costume);
    for (i = 0; me && i < 16; i++) {
        int d = r135_at(R135_ID_VEGETA_KAKUMEI, i);
        if (d >= 0 && kak_ego_pair(c, d, costume)) return d;
    }
    return -1;
}
/* Broly's Super Saiyan and Legendary forms once mastered: the rage of the calm ones, less wear, a CPU that chooses */
static inline int kak_calm(int c) {
    const R135Card *k = r135_card(c);
    return k && k->fury == 1 && (k->twin == 381 || k->twin == 382);
}
/* percent of each stat curve (mod_exhaustion_native.inc, Port_StatRowMul): 4 blows, 6 ki blast, 7 damage taken, 8 speed, 9/10 techniques */
static inline int kak_row_pct(int c, int costume, int row) {
    switch (kak_ego_instinct(c, costume)) {
    case 1: return row == 4 ? 88 : row == 6 ? 115 : row == 8 ? 120 : 100;
    case 2: return row == 4 ? 130 : row == 9 || row == 10 ? 112 : row == 7 ? 80 : row == 8 ? 85 : 100;
    }
    return 100;
}
/* what each Traje is, 0 none */
static inline const char *kak_label(int c, int costume, int es) {
    static const struct { short own; const char *t[6][2]; } l[] = {
        {R135_ID_GOKU_KAKUMEI, {{"Hasta Blue Kaioken", "Up to Blue Kaioken"}, {"Dogi de Whis - Ultra Instinto", "Whis gi - Ultra Instinct"}, {"Dogi roto, contra Beerus - Ultra Instinto", "Torn gi, against Beerus - Ultra Instinct"}, {"Encadenado - Ultra Instinto Verdadero", "In chains - True Ultra Instinct"}}},
        {R135_ID_VEGETA_KAKUMEI, {{"Armadura de Sadala", "Sadala armor"}, {"Contra Amaron - Furia y Ultra Instinto", "Against Amaron - Fury and Ultra Instinct"}, {"Traje azul - Ultra Ego", "Blue suit - Ultra Ego"}, {"Sin camiseta - Ultra Ego y Ultra Instinto", "Shirtless - Ultra Ego and Ultra Instinct"}, {"Ego e Instinto - Alterna los dos", "Ego and Instinct - Switches between both"}}},
        {R135_ID_GOHAN_KAKUMEI, {{"Dogi morado", "Purple gi"}, {"Dogi naranja - Bestia", "Orange gi - Beast"}, {"Pride Trooper - Bestia", "Pride Trooper - Beast"}, {"Chaqueta blanca - Bestia", "White jacket - Beast"}, {"Contra Jiren - Bestia", "Against Jiren - Beast"}}},
        {R135_ID_BROLY_KAKUMEI, {{"Furia y Legendario sin control", "Fury and Legendary out of control"}, {"Sadala - Aprende a dominar el Legendario", "Sadala - Learns to master the Legendary"}, {"Armadura de Sadala - Poder dominado", "Sadala armor - Mastered power"}, {"Armadura y piel verde - Poder dominado", "Armor and green pelt - Mastered power"}}},
        {R135_ID_BROLY_SAGAS_SUPER, {{"Llegada a la Tierra", "Arrival on Earth"}, {"Contra Goku y Vegeta", "Against Goku and Vegeta"}, {"El final de la pelea - Legendario", "The end of the fight - Legendary"}, {"De vuelta en Vampa - Legendario", "Back on Vampa - Legendary"}, {"Super Hero - Poder dominado", "Super Hero - Mastered power"}, {"Super Hero, al limite - Poder dominado", "Super Hero, at his limit - Mastered power"}}},
        {R135_ID_GOTEN_KAKUMEI, {{"Fusion con el Traje 1 de Trunks", "Fuses with Trunks Costume 1"}, {"Ropa de calle - Fusion con el Traje 2", "Street clothes - Fuses with Costume 2"}, {"Con Whis - Fusion con el Traje 3", "With Whis - Fuses with Costume 3"}, {"Con Whis, gastado - Fusion con el Traje 4", "With Whis, worn - Fuses with Costume 4"}, {"Con Whis, roto - Fusion con el Traje 5", "With Whis, torn - Fuses with Costume 5"}}},
        {R135_ID_TRUNKS_KAKUMEI, {{"Fusion con el Traje 1 de Goten", "Fuses with Goten Costume 1"}, {"Ropa de calle - Fusion con el Traje 2", "Street clothes - Fuses with Costume 2"}, {"Con Whis - Fusion con el Traje 3", "With Whis - Fuses with Costume 3"}, {"Con Whis, gastado - Fusion con el Traje 4", "With Whis, worn - Fuses with Costume 4"}, {"Con Whis, roto - Fusion con el Traje 5", "With Whis, torn - Fuses with Costume 5"}}},
        {R135_ID_GOTENKS_KAKUMEI, {{"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Blue", "Up to Super Saiyan Blue"}, {"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Blue", "Up to Super Saiyan Blue"}}},
    };
    const R135Card *k = r135_card(c);
    int i;
    if (!k || costume < 0 || costume > 5) return 0;
    for (i = 0; i < (int)(sizeof l / sizeof l[0]); i++) if (l[i].own == k->owner) return l[i].t[costume][es ? 0 : 1];
    return 0;
}
#endif
