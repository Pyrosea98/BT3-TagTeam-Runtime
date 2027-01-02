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
/* ---- Round 146: the warriors of Sadala, Freezer and Beerus ---- */
static inline int kak_is(int c, int owner, int tier) { const R135Card *k = r135_card(c); return k && k->owner == owner && k->tier == tier; }
/* a power that no longer rules its owner: Broly's mastered forms and Kale's controlled ones */
static inline int kak_mastered(int c) {
    const R135Card *k = r135_card(c);
    return kak_calm(c) || (k && k->owner == R135_ID_KALE_KAKUMEI && k->tier > 0);
}
/* percent that the energy of destruction takes off a weak blow. Beerus has his own by his twin; 0 none */
static inline int kak_hakai(int c) { return kak_is(c, R135_ID_FREEZER_KAKUMEI, 3) ? 12 : kak_is(c, R135_ID_AMARON_KAKUMEI, 1) ? 15 : 0; } /* round 148: + Amaron, destroyer */
/* "Ego e Instinto" of Beerus: he slips away from one hit of each five; 0 never */
static inline int kak_dodge_every(int c) { return kak_is(c, R135_ID_BEERUS_KAKUMEI, 3) ? 5 : 0; }
/* round 148: Pepino: 1 his body (the state "Impulso Kebia"), 2 the armour, 3 the evolved one (mech_r148.h); 0 anyone else */
static inline int kak_kebia(int c) { const R135Card *k = r135_card(c); return k && k->owner == R135_ID_PEPINO_KAKUMEI ? 1 + k->tier : 0; }
/* round 149: the guest with the wheel (mech_r149.h) */
static inline int kak_wheel(int c) { const R135Card *k = r135_card(c); return k && k->owner == R135_ID_GUEST_WHEEL ? 1 : 0; }
static inline int kak_cape(int c) { const R135Card *k = r135_card(c); return k && k->owner == R135_ID_GUEST_CAPE ? 1 : 0; } /* round 176 */
/* round 147: "Sacrificio" of Doola: the life it takes, tenths of % a second; it stops at a tenth of his health */
static inline int kak_burn10(int c) { return kak_is(c, R135_ID_DOOLA_KAKUMEI, 1) ? 6 : 0; }
/* wear look (see mod_exhaustion_native.inc), 0 its twin's: 7 purple, 11 magenta, 14 crimson, 15 Legendary green */
static inline int kak_wear_look(int c) {
    const R135Card *k = r135_card(c);
    if (!k || !k->tier) return 0;
    if (k->owner == R135_ID_KEFLA_KAKUMEI || k->owner == R135_ID_KALE_KAKUMEI) return 15;
    if (k->owner == R135_ID_BEERUS_KAKUMEI) return k->tier == 1 ? 7 : k->tier == 2 ? 20 : 6;
    if (k->owner == R135_ID_SALAGA_KAKUMEI || k->owner == R135_ID_DROMEL_KAKUMEI) return 7;
    if (k->owner == R135_ID_DOOLA_KAKUMEI) return 15;
    if (k->owner == R135_ID_AMARON_KAKUMEI) return k->tier == 1 ? 7 : 11;
    if (k->owner == R135_ID_PEPINO_KAKUMEI) return 21;
    if (k->owner == R135_ID_GUEST_CAPE) return k->tier == 4 || k->tier == 8 ? 7 : k->tier == 5 ? 14 : k->tier == 7 ? 5 : 9; /* round 176 */
    return 0;
}
/* the passive of each one. hpPct: health left */
static inline int kak_passive(int c, int row, int hpPct) {
    const R135Card *k = r135_card(c);
    int blow = row == 4, ki = row == 6, hurt = row == 7, speed = row == 8, tech = row == 9 || row == 10;
    if (!k) return 100;
    switch (k->owner) {
    case R135_ID_REY_SADALA_KAKUMEI: /* the first king: he does not give ground, and less with his back to the wall */
        return blow ? 108 : hurt ? (hpPct < 40 ? 86 : 93) : 100;
    case R135_ID_CABBA_KAKUMEI: /* the lesson of Vegeta: his pride wakes up when he is losing */
        return hpPct < 40 ? (blow || tech ? 115 : speed ? 108 : 100) : tech ? 104 : 100;
    case R135_ID_CAULIFLA_KAKUMEI: /* the prodigy: faster in each new level */
        return speed ? 104 + 2 * (k->tier > 3 ? 3 : k->tier) : blow ? 105 : 100;
    case R135_ID_KALE_KAKUMEI: /* the legendary power under control: hard to hurt, heavy shots */
        return !k->tier ? 100 : hurt ? 92 : blow || ki ? 108 : 100;
    case R135_ID_KEFLA_KAKUMEI: /* the two sisters: the speed of one and the power of the other */
        return speed ? 106 : ki || tech ? 108 : 100;
    case R135_ID_FREEZER_KAKUMEI: /* the destroyer: the Hakai in his techniques */
        return k->tier != 3 ? 100 : tech || ki ? 112 : speed ? 104 : 100;
    case R135_ID_BEERUS_KAKUMEI:
        if (k->tier == 1) return blow ? 115 : hurt ? 90 : speed ? 95 : 100;   /* Ultra Ego: he takes it and gives it back */
        if (k->tier == 2) return tech ? 118 : ki ? 112 : hurt ? 106 : 100;      /* Supernova: everything outward, no guard */
        if (k->tier == 3) return blow || tech ? 108 : hurt ? 94 : speed ? 112 : 100; /* Ego and Instinct in one */
        break;
    /* ---- Round 147 ---- */
    case R135_ID_PICCOLO_KAKUMEI: /* the weights slow him and cover him; without them, fast; Ultimate, his techniques */
        if (k->tier == 0) return speed ? 95 : hurt ? 96 : 100;
        if (k->tier == 1) return speed ? 112 : 100;
        return tech ? 110 : hurt ? 94 : speed ? 105 : 100;
    case R135_ID_KRILLIN_KAKUMEI: /* the cleverest of the humans: he slips away and cuts */
        return speed ? 104 : tech ? (k->tier ? 114 : 106) : 100;
    case R135_ID_YAMCHA_KAKUMEI: /* the Wolf Fang: fists before anything else */
        return blow ? (k->tier ? 112 : 106) : speed ? 104 : 100;
    case R135_ID_TENSHINHAN_KAKUMEI: /* the Kikoho: more than his body can give */
        return tech ? (k->tier ? 118 : 108) : hurt && k->tier ? 104 : 100;
    case R135_ID_SALAGA_KAKUMEI: /* the demon of the clan: horns, bone and hide */
        return blow ? (k->tier ? 112 : 104) : hurt && k->tier ? 90 : 100;
    case R135_ID_DOOLA_KAKUMEI: /* the life he gives up: everything hits harder, him too */
        return !k->tier ? 100 : blow ? 118 : tech || ki ? 112 : hurt ? 110 : 100;
    case R135_ID_DROMEL_KAKUMEI: /* the armour, and then the destroyer (his energy of destruction, by his twin) */
        return !k->tier ? (hurt ? 94 : 100) : tech ? 110 : ki ? 108 : hurt ? 96 : 100;
    /* ---- Round 148 ---- */
    case R135_ID_AMARON_KAKUMEI: /* the hunter of Sadala; destroyer, his techniques erase; unmasked, he only wants to break */
        if (k->tier == 0) return blow ? 104 : hurt ? 96 : 100;
        if (k->tier == 1) return tech ? 112 : ki ? 108 : hurt ? 94 : 100;
        return blow ? 118 : speed ? 106 : hurt ? 108 : 100;
    case R135_ID_PEPINO_KAKUMEI: /* the fists of the Tsufuru science: quick alone, hard inside the armour */
        if (k->tier == 0) return speed ? 105 : tech ? 104 : 100;
        if (k->tier == 1) return hurt ? 90 : ki ? 106 : 100;
        return hurt ? 90 : blow || tech ? 106 : speed ? 104 : 100;
    case R135_ID_GUEST_WHEEL: /* round 149: blade and brute strength; his own ki is the least of it */
        return blow ? 108 : ki ? 92 : 100;
    }
    return 100;
}
/* percent of each stat curve (mod_exhaustion_native.inc, Port_StatRowMul): 4 blows, 6 ki blast, 7 damage taken, 8 speed, 9/10 techniques */
static inline int kak_row_pct(int c, int costume, int row) {
    if (kak_cape(c) && costume >= 1) return row == 4 || row == 6 || row == 9 || row == 10 ? (costume == 4 ? 110 : costume == 3 ? 66 : costume <= 2 ? 73 : 80) : row == 7 ? (costume == 4 ? 88 : costume == 3 ? 130 : costume <= 2 ? 122 : 114) : 100; /* round 176: his moves are borrowed from one of the strongest; measured */
    switch (kak_ego_instinct(c, costume)) {
    case 1: return row == 4 ? 88 : row == 6 ? 115 : row == 8 ? 120 : 100;
    case 2: return row == 4 ? 130 : row == 9 || row == 10 ? 112 : row == 7 ? 80 : row == 8 ? 85 : 100;
    }
    return 100;
}
/* what each Traje is, 0 none */
static inline const char *kak_label(int c, int costume, int es) {
    static const struct { short own; const char *t[8][2]; } l[] = {
        {R135_ID_GOKU_KAKUMEI, {{"Hasta Blue Kaioken", "Up to Blue Kaioken"}, {"Dogi de Whis - Ultra Instinto", "Whis gi - Ultra Instinct"}, {"Dogi roto, contra Beerus - Ultra Instinto", "Torn gi, against Beerus - Ultra Instinct"}, {"Encadenado - Ultra Instinto Verdadero", "In chains - True Ultra Instinct"}}},
        {R135_ID_VEGETA_KAKUMEI, {{"Armadura de Sadala", "Sadala armor"}, {"Contra Amaron - Furia y Ultra Instinto", "Against Amaron - Fury and Ultra Instinct"}, {"Traje azul - Ultra Ego", "Blue suit - Ultra Ego"}, {"Sin camiseta - Ultra Ego y Ultra Instinto", "Shirtless - Ultra Ego and Ultra Instinct"}, {"Ego e Instinto - Alterna los dos", "Ego and Instinct - Switches between both"}}},
        {R135_ID_GOHAN_KAKUMEI, {{"Dogi morado", "Purple gi"}, {"Dogi naranja - Bestia", "Orange gi - Beast"}, {"Pride Trooper - Bestia", "Pride Trooper - Beast"}, {"Chaqueta blanca - Bestia", "White jacket - Beast"}, {"Contra Jiren - Bestia", "Against Jiren - Beast"}}},
        {R135_ID_BROLY_KAKUMEI, {{"Furia y Legendario sin control", "Fury and Legendary out of control"}, {"Sadala - Aprende a dominar el Legendario", "Sadala - Learns to master the Legendary"}, {"Armadura de Sadala - Poder dominado", "Sadala armor - Mastered power"}, {"Armadura y piel verde - Poder dominado", "Armor and green pelt - Mastered power"}}},
        {R135_ID_BROLY_SAGAS_SUPER, {{"Llegada a la Tierra", "Arrival on Earth"}, {"Contra Goku y Vegeta", "Against Goku and Vegeta"}, {"El final de la pelea - Legendario", "The end of the fight - Legendary"}, {"De vuelta en Vampa - Legendario", "Back on Vampa - Legendary"}, {"Super Hero - Poder dominado", "Super Hero - Mastered power"}, {"Super Hero, al limite - Poder dominado", "Super Hero, at his limit - Mastered power"}}},
        {R135_ID_GOTEN_KAKUMEI, {{"Fusion con el Traje 1 de Trunks", "Fuses with Trunks Costume 1"}, {"Ropa de calle - Fusion con el Traje 2", "Street clothes - Fuses with Costume 2"}, {"Con Whis - Fusion con el Traje 3", "With Whis - Fuses with Costume 3"}, {"Con Whis, gastado - Fusion con el Traje 4", "With Whis, worn - Fuses with Costume 4"}, {"Con Whis, roto - Fusion con el Traje 5", "With Whis, torn - Fuses with Costume 5"}}},
        {R135_ID_TRUNKS_KAKUMEI, {{"Fusion con el Traje 1 de Goten", "Fuses with Goten Costume 1"}, {"Ropa de calle - Fusion con el Traje 2", "Street clothes - Fuses with Costume 2"}, {"Con Whis - Fusion con el Traje 3", "With Whis - Fuses with Costume 3"}, {"Con Whis, gastado - Fusion con el Traje 4", "With Whis, worn - Fuses with Costume 4"}, {"Con Whis, roto - Fusion con el Traje 5", "With Whis, torn - Fuses with Costume 5"}}},
        {R135_ID_REY_SADALA_KAKUMEI, {{"Abrigo rojo", "Red coat"}, {"Abrigo rojo - Super Saiyajin", "Red coat - Super Saiyan"}, {"Armadura de combate - Super Saiyajin", "Battle armor - Super Saiyan"}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_CABBA_KAKUMEI, {{"Su armadura de siempre", "His usual armor"}, {"Armadura de Sadala", "Sadala armor"}, {"Armadura rota", "Torn armor"}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_CAULIFLA_KAKUMEI, {{"Hasta SSJ2 - Fusion con Kale 1 y 4", "Up to SSJ2 - Fuses with Kale 1 and 4"}, {"Ropa rota - Hasta Super Saiyajin 3", "Torn clothes - Up to Super Saiyan 3"}, {"Hasta SSJ3 - Fusion con Kale 1 y 4", "Up to SSJ3 - Fuses with Kale 1 and 4"}, {"Con capa - Fusion con el Traje 4 de Kale", "With cape - Fuses with Kale Costume 4"}, {0, 0}, {0, 0}}},
        {R135_ID_KALE_KAKUMEI, {{"Fusion con los Trajes 1 y 3 de Caulifla", "Fuses with Caulifla Costumes 1 and 3"}, {"Ropa rota - Hasta Legendaria 2", "Torn clothes - Up to Legendary 2"}, {"Hasta Legendaria 2", "Up to Legendary 2"}, {"Con capa - Fusion con Caulifla 1, 3 y 4", "With cape - Fuses with Caulifla 1, 3 and 4"}, {"Ropa de siempre - Hasta Legendaria 2", "Usual clothes - Up to Legendary 2"}, {0, 0}}},
        {R135_ID_KEFLA_KAKUMEI, {{"Hasta Super Saiyajin 3", "Up to Super Saiyan 3"}, {"Ropa de la fusion - Hasta Super Saiyajin 3", "Fusion clothes - Up to Super Saiyan 3"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_FREEZER_KAKUMEI, {{"Hasta Golden", "Up to Golden"}, {"Ropa de destructor - Hasta Golden destructor", "Destroyer attire - Up to Destroyer Golden"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_BEERUS_KAKUMEI, {{"Hasta Ultra Ego", "Up to Ultra Ego"}, {"Capa blanca - Hasta Ego e Instinto", "White cape - Up to Ego and Instinct"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_PICCOLO_KAKUMEI, {{"Con capa y pesas", "Cape and weights"}, {"Sin capa", "No cape"}, {"Dogi roto", "Torn gi"}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_KRILLIN_KAKUMEI, {{"Dogi de la Tortuga", "Turtle gi"}, {"Ropa de entrenamiento", "Training clothes"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_YAMCHA_KAKUMEI, {{"Dogi de la Tortuga", "Turtle gi"}, {"Ropa de entrenamiento", "Training clothes"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_TENSHINHAN_KAKUMEI, {{"Dogi clasico", "Classic gi"}, {"Sin camiseta", "Shirtless"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_SALAGA_KAKUMEI, {{"Ropa roja y azul - Forma demoniaca", "Red and blue clothes - Demonic form"}, {"Ropa rota - Forma demoniaca", "Torn clothes - Demonic form"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_DOOLA_KAKUMEI, {{"Ropa roja y azul - Sacrificio", "Red and blue clothes - Sacrifice"}, {"Ropa rota - Sacrificio", "Torn clothes - Sacrifice"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_DROMEL_KAKUMEI, {{"Armadura granate - Destructor", "Maroon armor - Destroyer"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_AMARON_KAKUMEI, {{"Con capa - Hasta Furia desatada", "With cape - Up to Unleashed Fury"}, {"Sin capa - Hasta Furia desatada", "No cape - Up to Unleashed Fury"}, {0, 0}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_PEPINO_KAKUMEI, {{"Uniforme - Impulso Kebia", "Uniform - Kebia Boost"}, {"Uniforme - Hasta Kebia evolucionada", "Uniform - Up to evolved Kebia"}, {"Herido - Hasta Kebia evolucionada", "Wounded - Up to evolved Kebia"}, {0, 0}, {0, 0}, {0, 0}}},
        {R135_ID_GUEST_WHEEL, {{"Clasico - Base 100M", "Classic - Base 100M"}, {"Vendajes - Base 1.000M", "Bandages - Base 1,000M"}, {"De la sombra - Base 10.000M", "From the shadow - Base 10,000M"}, {"Hakama roja - Base 100.000M", "Red hakama - Base 100,000M"}, {"Adaptacion completa - Base 1B", "Full adaptation - Base 1B"}, {"Sello roto - Base 50B", "Broken seal - Base 50B"}, {"General del vacio - Base 150B", "General of the void - Base 150B"}, {"Los ocho caminos - Base 400B", "The eight paths - Base 400B"}}},
        {R135_ID_GUEST_CAPE, {{"De calle - Primer Destello", "Street clothes - First Flash"}, {"Dorado - Mil Soles y el Vacío", "Golden - A Thousand Suns and the Void"}, {"Clásico - Un Millón de Soles", "Classic - A Million Suns"}, {"Oscuro - Un Millón de Soles y el Vacío", "Dark - A Million Suns and the Void"}, {"El Vacío - Noche Eterna", "The Void - Eternal Night"}, {"Fusionado - Equilibrio Absoluto", "Merged - Absolute Balance"}, {"Encendido - Todo su potencial", "Alight - His full potential"}, {"Jinete - Semilla de la Muerte", "Horseman - Death Seed"}}},
        {R135_ID_GOTENKS_KAKUMEI, {{"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Blue", "Up to Super Saiyan Blue"}, {"Hasta Super Saiyajin Dios", "Up to Super Saiyan God"}, {"Hasta Super Saiyajin Blue", "Up to Super Saiyan Blue"}}},
    };
    const R135Card *k = r135_card(c);
    int i;
    if (!k || costume < 0 || costume > 7) return 0;
    for (i = 0; i < (int)(sizeof l / sizeof l[0]); i++) if (l[i].own == k->owner) return l[i].t[costume][es ? 0 : 1];
    return 0;
}
#endif
