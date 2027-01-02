/*
 * The Beta8 model volumes: the mod's added characters (ids above the stock roster) are not in the stock id
 * space (0x590 + id * 10 + costume), which runs into the voice banks. Their verified bundles are listed in
 * <root>/beta8/bundle-map.bin (B8RM): character, zero-based costume, damaged, and one transport id per file
 * (upper 8 bits volume 3 or 4, lower 24 bits AFS entry). The battle loader asks for a port-only id, and
 * File_OpenById opens that (volume, entry) through ADXF_OpenAfs. The stock characters keep their stock ids.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plat_beta8.h"
#include "plat_beta25.h"
#include "b8_selection_rules.h"
#include "mod_costume_ownership.h"
#include "mod_bardock_forms.h"
#include "mod_multiverse.h"
#include "mod_super_exp.h"
#include "mod_costume_variants.h"
#include "mod_costume_r88.h"

#define B8_MAX_ROWS 4096

typedef struct B8Row {
    uint32_t chara, costume, damaged;
    uint32_t model, anim16, anim24;
    uint32_t param; /* index of the character's 256-byte BtlParam in beta8/btlparam.bin */
} B8Row;

/* The separated select entries and the transformation-only form entries. Each one is an alias of a
   stock character and one of its costumes: the entry has its own select cell, name and power, while the
   model, animation, voice, portrait, parameter block and squared chip come from the stock costume. */
typedef struct B8Alias {
    int id, chara, costume;
} B8Alias;

static const B8Alias sAliases[] = {
    {329,243,3}, /* Bardock God: original ISO438 physical GotenGT SSJ costume4. */
    {326,188,2},{327,180,3},{328,228,2}, /* Past Saiyan Great Apes: exact existing costumes, no model edits. */
    {323,77,2},{324,173,3},{325,173,2}, /* Shorty / Scarface: independent illusion Saiyans */
    {317,196,1},{318,196,2},{319,196,3},{320,111,2},{321,62,2},{322,101,2},
    {312,74,2},{313,193,2}, /* Sword Trunks SSJ2/SSJ3 */
    {314,165,3},{315,232,3}, /* Bardock SSJ1/SSJ3, no Goku identity leak */
    {309,31,2},{310,32,2},{311,12,2},{316,31,3}, /* Scouter Vegeta: SSJ, SSJ3 and Baby branch */
    {302,4,3},{303,5,3},{304,6,3},{305,200,3}, /* Goku Daima: native child SSJ1/2/3/4 models; SSJ4 is hosted by200 costume3 */
    {306,35,2},{307,36,2},{308,237,2}, /* Vegeta Daima: native SSJ1/2/3 models */
    {620,34,1},{621,35,1},{622,36,1},{623,237,1}, /* Vegeta Majin: Vegeta Fin's former costume 2 (index 1) and its Majin SSJ/SSJ2/SSJ3 models */
    {300,109,1}, /* Mucchi: independent GT fighter, not an equipment prop */
    {295,96,1},{296,126,2},{297,127,2},{298,128,2},{299,96,2}, /* audited Mecha Frieza / Cold forms */
    {291,113,3},{292,114,3},{293,115,3},{294,116,3}, /* independent Multiverse Buu */
    { 213, 158, 2 }, /* Oceanus human: imported six-star model */
    { 245, 158, 3 }, /* Oceanus dragon: imported six-star model */
    { 247, 110, 3 }, /* Gokoro: independent Potara result, not Gogeta costume */
    { 212, 210, 1 }, /* Yamu: the separated Spopovich costume 2 (UI 2) */
    { 214,  51, 2 }, /* Gokhan: the separated Vegetto costume 3 (UI 3) */
    { 215,  51, 1 }, /* Vegetto GT: the separated Vegetto costume 2 (UI 2) */
    { 216,  52, 2 }, /* Gokhan Super Saiyajin */
    { 218, 166, 2 }, /* Gokhan Super Saiyajin 2 */
    { 219, 149, 2 }, /* Gokhan Super Saiyajin 3 */
    { 220,  52, 1 }, /* Vegetto GT Super Saiyajin */
    { 221, 166, 1 }, /* Vegetto GT Super Saiyajin 2 */
    { 222, 149, 1 }, /* Vegetto GT Super Saiyajin 3 */
    { 223,  59, 1 }, /* Vegetto GT Super Saiyajin 4 */
    { 224, 110, 0 }, /* Gogetto (Metamoran): Gogeta body, base hair */
    { 225,  54, 2 }, /* Gogetto Super Saiyajin: the dance fusion-of-fusions model */
    { 226, 249, 0 }, /* Gogetto Super Saiyajin 2: Gogeta SSJ2 body */
    { 229, 172, 0 }, /* Gogetto Super Saiyajin 3: Gogeta SSJ3 body */
    { 230,  54, 0 }, /* Gogetto Super Saiyajin 4: Gogeta SSJ4 body */
    { 234,  51, 0 }, /* Gogetto Potara: Vegetto body, base hair */
    { 235,  59, 2 }, /* Gogetto Potara Super Saiyajin: the potara fusion-of-fusions model */
    { 238, 166, 0 }, /* Gogetto Potara Super Saiyajin 2: Vegetto SSJ2 body */
    { 239, 149, 0 }, /* Gogetto Potara Super Saiyajin 3: Vegetto SSJ3 body */
    { 241,  59, 0 }, /* Gogetto Potara Super Saiyajin 4: Vegetto SSJ4 body */
    { 244, 122, 2 },  /* Vegeta Explorador SSJ4: the GT costume 3 model (form of costume 5) */
    { 161, 3, 3 }, { 163, 17, 3 }, { 164, 28, 3 }, { 170, 34, 2 },
    { 177, 39, 3 }, { 178, 41, 3 }, { 179, 44, 3 }, { 181, 45, 3 },
    { 182, 46, 2 }, { 183, 55, 1 }, { 184, 61, 2 }, { 185, 61, 3 },
    { 186, 63, 0 }, { 187, 66, 3 }, { 189, 68, 2 }, { 190, 71, 2 },
    { 192, 71, 3 }, { 194, 76, 2 }, { 195, 77, 3 }, { 197, 80, 2 },
    { 198, 80, 3 }, { 199, 81, 3 }, { 203, 82, 2 }, { 204, 84, 2 },
    { 205, 85, 2 }, { 206, 87, 3 }, { 207, 88, 2 }, { 208, 90, 2 },
    { 209, 90, 3 }, { 242, 98, 2 }, { 251, 99, 2 }, { 252, 100, 2 },
    { 253, 103, 2 }, { 254, 103, 3 }, { 255, 109, 2 }, { 256, 109, 3 }, { 257, 111, 1 },
    { 258, 111, 3 }, { 259, 113, 2 }, { 260, 118, 3 }, { 261, 123, 2 },
    { 262, 124, 2 }, { 263, 124, 3 }, { 264, 129, 2 }, { 265, 130, 2 },
    { 266, 130, 3 }, { 267, 131, 3 }, { 268, 134, 2 }, { 269, 135, 2 },
    { 270, 135, 3 }, { 271, 136, 3 }, { 272, 140, 1 }, { 273, 140, 3 },
    { 274, 145, 2 }, { 275, 146, 1 }, { 276, 146, 2 }, { 277, 151, 1 },
    { 278, 153, 3 }, { 279, 154, 1 }, { 280, 155, 2 }, { 281, 18, 3 },
    { 282, 42, 3 }, { 283, 43, 3 }, { 284, 47, 2 }, { 285, 79, 2 },
    { 286, 136, 2 }, { 287, 142, 3 }, { 288, 143, 0 }, { 289, 143, 3 },
    { 290, 153, 2 }
};
#define B8_ALIAS_COUNT ((int)(sizeof(sAliases) / sizeof(sAliases[0])))

static const B8Alias *b8_alias(int id) {
    int i;

    for (i = 0; i < B8_ALIAS_COUNT; i++) {
        if (sAliases[i].id == id) {
            return &sAliases[i];
        }
    }
    return NULL;
}

/* New outfits are appended; original physical costumes0..3 remain untouched. */
static void b8_profile_route(int *chara,int *costume){
 if(*chara==1&&*costume==4){*costume=0;return;}
 if(*chara==202&&*costume==2){*costume=3;return;}
 if(*chara==312&&*costume==1){*chara=193;*costume=1;return;}
 if(*chara==314&&*costume==4){*chara=165;*costume=4;return;}
 if(*costume!=4)return;
 if(*chara==39){*chara=74;*costume=1;return;}
 if(*chara==40){*costume=1;return;}
 if(*chara==13){*chara=46;*costume=2;}
}
int Port_Beta8CostumeIdentity(int chara,int costume){if(costume==4){if(chara==13)return 182;}return chara;}
void Port_Beta8PowerIdentity(int *chara,int *costume){const B8Alias*a;if(!chara||!costume)return;if((*chara==74||*chara==193)&&*costume==1){*chara=(*chara==74)?81:243;*costume=2;return;}if(((*chara>=105&&*chara<=108)&&*costume==3)||((*chara==122||*chara==240||*chara==236||*chara==38)&&*costume==2)||((*chara==74||*chara==193)&&*costume==2)){*costume=0;return;}b8_profile_route(chara,costume);a=b8_alias(*chara);if(a){*chara=a->chara;*costume=a->costume;}}
/* Costumes that exist in the UI but borrow an existing model. */
static int b8_costume_alias(int chara, int costume) {
    if ((chara == 17 || chara == 18 || chara == 19) && costume >= 4 && costume <= 6) {
        return 0; /* Gohan (AF): new costume 4 reuses the Traje 1 model (round 119: 5 / 6 too) */
    }
    if ((chara == 66 || chara == 67) && costume == 3) {
        return 0; /* Traje 4 de Roshi: el slot fisico 3 es el luchador 187 */
    }
    if (chara == 12 && costume == 2) {
        return 3; /* Traje 3 de Vegeta (Inicio) usa el modelo del Traje 4 (sin SSJ) */
    }
    if (chara == 29 && (costume == 4 || costume == 5)) {
        return 3; /* Traje 5 y 6 de Vegeta Explorador usan el modelo del Traje 4 */
    }
    if (chara == 73 && costume == 4) {
        return 1; /* Traje 5 de Vegeta Fin es copia del Traje 2 (con SSJ3) */
    }
    if ((chara == 91 || chara == 92 || chara == 93 || chara == 94 || chara == 95 || chara == 295) && (costume == 4 || costume == 5)) {
        return 0; /* Trajes 5 y 6 de Freezer usan modelo del Color 1 */
    }
    if ((chara == 71 || chara == 80) && (costume == 2 || costume == 3)) {
        return costume - 2; /* Trajes 3 y 4 de Nappa/Rey Vegeta son copias de 1 y 2 */
    }
    if (chara == 75 && costume == 1) {
        return 0; /* Traje 2 de Fasha es copia de Traje 1 */
    }
    if ((chara >= 31 && chara <= 33) && costume == 2) {
        return 1; /* Traje 3 de Vegeta (Cell) es copia exacta de Traje 2 */
    }
    if ((chara >= 105 && chara <= 108) && costume == 3) {
        return 0; /* Traje 4 de Cell usa el modelo del Color 1 */
    }
    if ((chara == 122 || chara == 240 || chara == 236 || chara == 38) && costume == 2) {
        return 0; /* Traje 3 de Vegeta GT usa el modelo/param del Traje 1 */
    }
    if ((chara == 81 || chara == 243) && costume == 3) {
        return 0; /* Traje 4 de Goten GT usa el modelo/param del Traje 1 */
    }
    if (((chara >= 34 && chara <= 36) || chara == 237) && costume == 4) {
        return 0; /* round 49: Vegeta After (Traje 5) = Traje 1 */
    }
    if ((chara == 74 || chara == 193) && costume >= 1) {
        return 0; /* Trajes 2/3/4 de Trunks GT usan el modelo/param del Traje 1 (evita Trunks Futuro) */
    }
    return costume;
}
/* b8_costume_alias after b8_profile_route: a costume routed INTO Trunks GT 74/193 (Trunks (Espada) 39 c4 -> 74 c1,
   312 c1 -> 193 c1) wants that physical slot (long-hair Future Trunks); the 74/193 -> c0 alias is only for 74/193's own costumes. */
static int b8_routed_costume_alias(int requested, int chara, int costume) {
    if (requested != chara && (chara == 74 || chara == 193)) return costume;
    return b8_costume_alias(chara, costume);
}

/* The transform target an entry asks for, translated to the entry that owns that form. The stock
   target ids are kept when the source has no split form (every other character). */
typedef struct B8FormTarget {
    int source, target, mapped;
} B8FormTarget;

static const B8FormTarget sFormTargets[] = {
 {190,228,328},{328,71,190},{323,188,326},{326,77,323},{324,180,327},{327,173,324},
    {95,96,295},{97,126,296},{296,127,297},{297,128,298},{298,96,299},
    {291,115,292},{292,116,293},{293,117,294},
    {163,18,281},{281,17,163},
    {178,42,282},{178,43,283},{282,43,283},{282,41,178},{283,41,178},
    {182,47,284},{284,46,182},{13,47,284},
    {269,136,286},{269,153,290},{286,153,290},{286,135,269},{290,135,269},
    {260,142,287},{260,143,289},{287,143,289},{287,118,260},{289,118,260},
    { 214,  52, 216 }, { 214, 166, 218 }, { 214, 149, 219 },
    { 216, 166, 218 }, { 216, 149, 219 }, { 216,  51, 214 },
    { 218, 149, 219 }, { 218,  51, 214 },
    { 219,  51, 214 },
    { 215,  52, 220 }, { 215, 166, 221 }, { 215, 149, 222 },
    { 220, 166, 221 }, { 220, 149, 222 }, { 220,  51, 215 },
    { 221, 149, 222 }, { 221,  59, 223 }, { 221,  51, 215 },
    { 222,  59, 223 }, { 222,  51, 215 },
    { 223,  51, 215 }
};
#define B8_FORM_TARGET_COUNT ((int)(sizeof(sFormTargets) / sizeof(sFormTargets[0])))

/* The table holds 1541 rows today; keep it off the exe's static data so the game's own data layout (and the
   adapted initializer .dat) does not move. */
static B8Row *sRows;
static int sCount = -1;

static const char *root_dir(void) {
    const char *r = getenv("BT3_DATA");
    return r != NULL ? r : "gamedata";
}

static void load_map(void) {
    char path[600];
    unsigned char hdr[16];
    FILE *fp;
    uint32_t count, stride, i;

    if (sCount >= 0) {
        return;
    }
    sCount = 0;
    if (Port_IsBeta25()) {
        return; /* Beta 2.5: its own routes (plat_beta25.c); no pak3us3 volume. */
    }
    snprintf(path, sizeof(path), "%s/beta8/bundle-map.bin", root_dir());
    fp = fopen(path, "rb");
    if (fp == NULL) {
        return;
    }
    if (fread(hdr, 1, 16, fp) != 16 || memcmp(hdr, "B8RM", 4) != 0) {
        fclose(fp);
        return;
    }
    memcpy(&count, hdr + 8, 4);
    memcpy(&stride, hdr + 12, 4);
    if (stride != 32 || count > B8_MAX_ROWS) {
        fclose(fp);
        return;
    }
    sRows = (B8Row *)malloc((size_t)count * sizeof(B8Row));
    if (sRows == NULL) {
        fclose(fp);
        return;
    }
    for (i = 0; i < count; i++) {
        uint32_t r[8];

        if (fread(r, 4, 8, fp) != 8) {
            break;
        }
        sRows[sCount].chara = r[0];
        sRows[sCount].costume = r[1];
        sRows[sCount].damaged = r[2];
        sRows[sCount].model = r[3];
        sRows[sCount].anim16 = r[4];
        sRows[sCount].anim24 = r[5];
        sRows[sCount].param = r[6];
        sCount++;
    }
    fclose(fp);
    fprintf(stderr, "bt3: beta8: %d bundle routes\n", sCount);
}

/* Offline models authored by Claude: the form ids whose body/hair comes from a new file in
   <root>/mods/pak3us3/06500..06507.bin. Animation sets follow the verified per-form attack-entry19 donor.
   Damaged model IDs avoid the existing6520..6529portrait reservation. */
typedef struct B8ModelOverride {
    int id, baseChara, baseCostume;
    uint32_t model;
    int costume; /* -1: the custom single-costume entry, 0: stock59 costume0 only */
    uint32_t damagedModel;
} B8ModelOverride;

static const B8ModelOverride sModelOverrides[] = {
    {20,20,2,0x4000BDEu,2,0x4000BE6u}, /* Movie base C3: black-haired model, original stats/animations. */
    {231,231,2,0x4000BDCu,2,0x4000BE4u}, /* Early Kaioken C3 must remain Kaioken, not the movie base. */
    { 213, 134, 0, 0x30018B2u, -1, 0 }, /* archive158*40+2, not158*10+2 */
    { 245, 145, 0, 0x30018B3u, -1, 0 },
    { 224, 110, 0, 0x3001964u, -1, 0x3001970u },
    { 225, 54, 2, 0x300196Cu, -1, 0 },
    { 226, 249, 0, 0x3001965u, -1, 0x3001971u },
    { 229, 172, 0, 0x3001966u, -1, 0x3001972u },
    { 230, 54, 0, 0x3001967u, -1, 0x3001973u },
    { 234, 51, 0, 0x3001968u, -1, 0x3001974u },
    { 235, 59, 2, 0x300196Du, -1, 0 },
    { 238, 166, 0, 0x3001969u, -1, 0x3001975u },
    { 239, 149, 0, 0x300196Au, -1, 0x3001976u },
    { 241, 59, 0, 0x300196Bu, -1, 0x3001977u },
    { 59, 59, 1, 0x300196Fu, 0, 0x3001996u },
};
#define B8_MODEL_OVERRIDE_COUNT ((int)(sizeof(sModelOverrides) / sizeof(sModelOverrides[0])))

static int b8_model_override(int chara,int costume,int damaged,int kind) {
 int i,j,pass;
 for(i=0;i<B8_MODEL_OVERRIDE_COUNT;i++){
  const B8ModelOverride*o=&sModelOverrides[i];
  if(o->id!=chara||(o->costume>=0&&o->costume!=costume))continue;
  if(kind==0)return (int)(0x40000000u|(damaged&&o->damagedModel?o->damagedModel:o->model));
  /* Use the exact damaged animation row when present; an absent damaged
     donor retains its normal animation (the ISO has no damaged54-2/59-2). */
  for(pass=0;pass<(damaged?2:1);pass++)for(j=0;j<sCount;j++){
   int want=damaged&&!pass;
   if((int)sRows[j].chara==o->baseChara&&(int)sRows[j].costume==o->baseCostume&&(int)sRows[j].damaged==want){
    uint32_t t=kind==1?sRows[j].anim16:sRows[j].anim24;
    if(t)return (int)(0x40000000u|t);
   }
  }
  return -1;
 }
 return -1;
}

static int b25_stock_slot(int chara) {
    static const int slots[33] = { 119, 76, 81, 74, 83, 60, 63, 72, 67, 158, 78, 57, 122, 59, 58, 62, 20, 91, 92, 93, 94, 95, 17, 18, 19, 21, 23, 39, 40, 51, 52, 110, 53 };
    if (chara >= 418 && chara <= 450) return slots[chara - 418];
    return -1;
}

static int b25_fixed_costume(int chara) {
    /* Freezer 1a..100% (435..439) use color 3 (costume 2); Gohan (440..443) use color 2 (costume 1);
       Piccolo (444) uses color 3 (2); Trunks 8.0 (445..446) use color 1 (0); Vegetto/Gogeta (447..450) use color 1 (0) */
    if (chara >= 435 && chara <= 439) return 2;
    if (chara >= 440 && chara <= 443) return 1;
    if (chara == 444) return 2;
    if (chara == 445 || chara == 446) return 0;
    if (chara >= 447 && chara <= 450) return 0;
    return -1;
}

static int b25_is_goku_dbs(int c) {
    return c == 418 || c == 419 || c == 420 || c == 421 || c == 332 || c == 344 || c == 363 || c == 364;
}
static int b25_is_vegeta_dbs(int c) {
    return c == 423 || c == 346 || c == 424 || c == 348 || c == 349 || c == 366;
}
static int b25_is_gohan_dbs(int c) {
    return (c >= 440 && c <= 443) || c == 411;
}
static int b25_dbs_remap_costume(int chara, int costume) {
    if (b25_is_goku_dbs(chara) || b25_is_vegeta_dbs(chara)) {
        if (costume == 1 || costume == 5 || costume == 6 || costume == 7) return 0; /* Color 2, 6, 7, 8 use Color 1 model */
        if (costume == 4) return 1; /* Color 5 uses old Color 2 model */
    }
    if ((chara == 422 || chara == 377 || chara == 401 || chara == 425) && costume >= 5) {
        return 0; /* Ramificacion UI/UE desde Goku/Vegeta Super conserva traje 5/6 en logica y usa modelo base */
    }
    if (chara >= 440 && chara <= 443 && costume == 2) return 0; /* Gohan DBS Traje 3 usa modelo Traje 1 */
    if ((chara == 408 || chara == 397) && (costume == 2 || costume == 3)) return 0; /* round 49: Goku (Medio Peliculas Z) Trajes 3/4 = Traje 1 */
    if ((chara == 359 || chara == 360 || chara == 417) && (costume == 2 || costume == 3)) return costume - 2; /* Zamasu T3/T4 (No FS) = T1/T2 */
    if ((chara == 426 || chara == 355 || chara == 357) && costume >= 4) return 0; /* Goku Black T5/T6 (No FS) = T1 */
    return costume;
}

static int b25_p25_id(int legacy) {
    unsigned vol = legacy < 0xD48 ? 6u : 7u;
    unsigned flid = (unsigned)(legacy < 0xD48 ? (legacy - 1) : (legacy - 0xD48));
    return (int)(0x40000000u | (vol << 24) | (flid & 0xFFFFFFu));
}

static long b25_p25_size(int legacy) {
    char path[700];
    FILE *fp;
    long n;
    int flid = legacy < 0xD48 ? (legacy - 1) : (legacy - 0xD48);
    snprintf(path, sizeof(path), "%s/%s/%05d.bin", root_dir(), legacy < 0xD48 ? "p25_1" : "p25_2", flid);
    fp = fopen(path, "rb");
    if (!fp) return -1;
    fseek(fp, 0, SEEK_END);
    n = ftell(fp);
    fclose(fp);
    return n;
}

/* Costume remaps shared by the model loader and every portrait consumer: a select costume whose
   physical slot belongs to another (separated) fighter, or that reuses another costume's model. */
static int b8_model_costume_premap(int chara, int costume) {
    costume = r88_stat_costume(chara, costume); /* Round 88: Gohan (Joven) Traje 5 = Traje 4, Trunks (29M) Traje 6 = Traje 1 */
    if (chara == 23 && costume >= 3 && costume <= 5) costume -= 3; /* round 30f: Piccolo (Fin) Trajes 4..6 = 1..3 with the Estado Kaioken */
    if (chara >= 3 && chara <= 6 && costume == 5) costume = 4;
    if (chara == 429 && costume >= 2 && costume <= 7) costume = 0; /* round 139 */
    if (chara == 60 && costume >= 2 && costume <= 7) costume = 0; /* round 27: Bills Traje 3 (70B) / Traje 4 (200B); round 137: Trajes 5..7 (400B, 1.000B, 5.000B) */
    if ((chara == 97 || (chara >= 296 && chara <= 298)) && costume == 3) costume = 0; /* Round 72: King Cold Traje 4 reuses Traje 1 model/portrait/stats */
    if (chara == 156 && costume == 1) costume = 0; /* round 27: Arale Traje 2 (550B) */
    if (chara == 232 && costume == 4) costume = 0; /* round 39b: Kaioken x20 Traje 5 = Traje 1 model */
    if (chara == 524 && costume >= 2) costume = 1; /* round 27: Tagoma Trajes 3..7 (Ginyu) = Traje 2 */
    if (chara == 652) costume = 0; /* round 36: Shantsa Trajes 1..6 = his only model (versions of power) */
    if (chara == 754) costume = 0; /* round 27: XXI Trajes 1..6 = the Traje 1 model (the Multiverse ISO's second XXI outfit is Tapion) */
    if ((chara == 806 || (chara >= 799 && chara <= 802)) && costume >= 1) costume = 0; /* round 27: Cold = Ginyu Trajes 2 and 3 = Traje 1 model and chain */
    if (chara >= 48 && chara <= 50 && costume == 2) costume = 0;
    if (chara == 21 && costume == 3) costume = 0;
    if (chara == 60 && costume == 2) costume = 0;
    if ((chara == 66 || chara == 67) && costume == 3) costume = 0; /* Traje 4 de Roshi: physical slot 3 is fighter 187 */
    /* round 49c: the What If Trajes of Krilin / Yamcha / Tenshinhan / Chaoz left (now fighters 821..824) */
    if (chara == 71 && costume == 4) costume = 0;
    if (chara == 77 && costume == 4) costume = 0;
    if (chara == 80 && costume == 5) costume = 0;
    if ((chara == 159 || chara == 160 || chara == 163 || chara == 281) && costume >= 4) costume = 3; /* round 49: Traje 6 too */
    if (((chara >= 34 && chara <= 36) || chara == 237) && costume == 4) costume = 0; /* round 49: Vegeta After = Traje 1 model */
    if ((chara == 389 && costume == 1) || (chara == 390 && costume >= 1)) costume = 0;
    if ((chara == 110 || chara == 53 || chara == 249 || chara == 172) && costume == 3) costume = 0;
    if ((chara == 122 || chara == 240 || chara == 236 || chara == 38) && costume == 2) costume = 0;
    if ((chara == 81 || chara == 243) && costume == 3) costume = 0;
    if ((chara == 74 || chara == 193) && costume >= 1) costume = 0;
    if (chara == 113 && costume == 2) costume = 0; /* physical 113 c2 is Majin Duu 259 (alias path, unaffected) */
    if (chara == 173 && costume == 2) costume = 0; /* physical 173 c2 is Cacao 325: Garlic Jr. c2 -> Super Garlic c0 model */
    if (chara == 119 && (costume == 2 || costume == 3)) costume -= 2; /* Super Garlic Jr. (movie) has 2 physical costumes */
    if (chara == 118 && (costume == 4 || costume == 5)) costume -= 3; /* Saga Garlick Jr: Beta 8 Garlic models c1 / c2 */
    if (chara == 173 && (costume == 4 || costume == 5)) costume -= 4; /* saga Super Garlic Jr.: Beta 8 Super Garlic c0 / c1 */
    return costume;
}

/* Battle HUD (ring/hex chips): the physical costume whose small portrait matches the loaded model.
   Separated aliases keep their own id; variant costumes report -1 (use Port_Beta8PortraitFileId). */
int Port_Beta8HudCostume(int chara, int costume) {
    if (Port_IsBeta25()) return costume;
    if (cv_file_id(chara, costume, 0, 4) >= 0 || mt_file_id(chara, costume, 0, 4) >= 0 ||
        sx_file_id(chara, costume, 0, 4) >= 0) return -1;
    if (b8_alias(chara) != NULL) return costume;
    if (chara == 39 && costume == 4) return -1; /* routed to Trunks GT 74 c1: no own small chip, use the large portrait */
    costume = b8_model_costume_premap(chara, costume);
    return b8_costume_alias(chara, costume);
}

/* Round 185: BT2's story fights with the bodies of the disc, the ones its scenes show (bt2_story.c sets this). */
int (*gPortStockBody)(int chara, int costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind) {
    int body = kind == 0 && gPortStockBody != NULL ? gPortStockBody(chara, costume) : 0;
    if (body > 1) return body; /* round 187: a body of BT2's own disc */
    if (body) return 0x590 + chara * 10 + costume + (damaged ? 4 : 0);
    if (Port_IsBeta25()) return Port_Beta25FileId(chara, costume, damaged, kind); /* -1: the stock file */
    if (r135_card(chara) && (kind == 1 || kind == 2)) { /* round 135: the animations and effects of the fighter whose moves it has */
        const R135Outfit *o = r135_some(chara, costume);
        return o ? Port_Beta8ResolveFile(o->moves, o->movesCostume, damaged, kind, 0x590 + o->moves * 10 + 7 + kind) : -1;
    }
    /* Round 27as: Trunks Super Saiyan (40) Traje 4 (4MM) wears Traje 3's model; only the model (kind 0), the rest is
       its own. Whatever Traje 3 loads (a routed file or the stock one), Traje 4 loads the same. */
    if (chara == 40 && costume == 3 && kind == 0) {
        int t3 = Port_Beta8FileId(40, 2, damaged, 0);
        return t3 >= 0 ? t3 : 40 * 10 + 2 + 0x590 + (damaged ? 4 : 0);
    }
    /* Round 153 / 157: Goten (U.16/18) transformed. The Super Saiyajin of the mod has the back of his hair in one flat color:
       new bodies with whole hair; Traje 7 keeps his own clothes (before, he changed into Traje 6). Traje 4 (Xeno) stays. */
    if (chara == 483 && kind == 0 && costume >= 0 && costume < 7) {
        static const int f[7] = R157_FILE_GOTEN_SSJ;
        if (f[costume]) return 0x43000000 | (f[costume] + (damaged ? 6000 : 0));
    }
    if (chara == 562 && costume == 6 && kind == 0) return 0x43000000 | (R153_FILE_GOTEN7_SSJ2 + (damaged ? 6000 : 0));
    /* Round 119: Gohan (AF) Traje 6 / 7 SSJ4 = the other Gohan SSJ4 model (two outfits, mods/pak3us3 11376.. / 11380..) */
    if (chara == 613 && (costume == 5 || costume == 6) && kind == 0) return 0x43000000 | (11000 + (costume == 5 ? 94 : 95) * 4 + (damaged ? 1 : 0));
    costume = b8_model_costume_premap(chara, costume);
    /* round 49d: Yamcha (U.9) Traje 6 (What If Traje 2): his Potencia Maxima wears the What If Kaioken al Limite Traje 2 */
    if (chara == 558 && costume == 5 && kind == 0) return 0x43000000 | (damaged ? 12317 : 12313);
    if (chara == 558 && costume == 6 && kind == 0) return 0x43000000 | (damaged ? 12318 : 12314); /* round 49e: Traje 7 = What If Traje 3 */
    if (chara == 727) { chara = 96; costume = 0; }
    else if (chara == 736) { chara = 459; costume = 0; } /* round 49g: Vegeta SSJ2 Principe de la Destruccion wears Vegeta (U.18) SSJ2 (459): model, animations and attacks, closest to Vegeta (Fin) */
    else if (chara == 749) { if (kind == 0) return 0x43000000 | (30952 + (damaged ? 6000 : 0)); chara = 38; costume = 1; } /* round 142: his SSJ4 Full Power: the moves of the SSJ4 */
    else if (chara == 807) { if (kind == 0) return 0x43000000 | (30954 + (costume & 3) + (damaged ? 6000 : 0)); chara = 464; } /* round 145: Uub (U.18) Kaioken Trascendido: his own four bodies, the moves of his Maximo Kaioken */
    else if (chara == 805) { if (kind == 0) return 0x43000000 | (30970 + (damaged ? 6000 : 0)); chara = kind <= 3 ? 450 : 172; costume = 0; } /* round 209: Gogeta (U.18) Full Control: his base body with the eyes of the power; round 210: the techniques of Super Gogeta (450), whose data is in his body file too */
    else if (chara == 759) { if (kind == 0) return 0x43000000 | (R157_FILE_GOTENKS_SSJ2 + (damaged ? 6000 : 0)); chara = 49; costume = 0; } /* round 157: Gotenks (U.16/18) SSJ2 */
    else if (chara == 733) { if (kind == 0) return 0x43000000 | (30950 + (damaged ? 6000 : 0)); chara = 236; costume = 1; } /* round 142: Vegeta (GT) SSJ3: his own body, the moves of his SSJ2 */
    else if (chara == 728) { chara = 91; costume = 0; } /* round 29c: Freezer (U.8) 1a / 3a Forma wear the stock 1a / 3a forms */
    else if (chara == 793) { chara = 93; costume = 0; }
    if (chara == 277) costume = 0; /* round 27: Raichi's six versions share the model */ /* round 27: Mecha Freezer (100%) = the stock model */
    { int cvId = cv_file_id(chara, costume, damaged, kind); if (cvId >= 0) return cvId; }
    { int mtId = mt_file_id(chara, costume, damaged, kind); if (mtId >= 0) return mtId; }
    { int sxId = sx_file_id(chara, costume, damaged, kind); if (sxId >= 0) return sxId; }
    if (chara == 598) { chara = 149; costume = 0; }
    if (chara >= 330 && chara <= 417) {
        int rc = b25_dbs_remap_costume(chara, costume);
        if (chara == 351 || chara == 352 || chara == 367 || chara == 368 ||
            chara == 369 || chara == 370 || chara == 400 || chara == 371 || chara == 372) rc = 0;
        return Port_Beta25FileIdDirect(chara - 330 + 165, rc, damaged, kind);
    }
    if (chara == 445 || chara == 446) {
        /* Trunks Base/SSJ (Beta 8 color 1 -> slot 39/40, costume 0) */
        chara = (chara == 445) ? 39 : 40;
        costume = 0;
        /* fall through to Beta 8 / stock loader below */
    } else if (chara == 444) {
        /* Piccolo (Super) Base -> Piccolo (Fin) Traje 3 (chara 23, costume 2) */
        chara = 23;
        costume = 2;
        /* fall through to Beta 8 / stock loader below */
    } else if (chara >= 418 && chara <= 450) {
        int slot = b25_stock_slot(chara);
        int fixed = b25_fixed_costume(chara);
        int remapped = b25_dbs_remap_costume(chara, costume);
        int cost = fixed >= 0 ? fixed : ((remapped >= 0 && remapped < 4) ? remapped : 0);
        if (kind == 0) {
            int id = 0x590 + slot * 10 + cost + (damaged ? 4 : 0);
            if (b25_p25_size(id) <= 16) id = 0x590 + slot * 10 + cost;
            if (b25_p25_size(id) <= 16) {
                int fb = fixed >= 0 ? fixed : 0;
                id = 0x590 + slot * 10 + (damaged && b25_p25_size(0x590 + slot * 10 + fb + 4) > 16 ? fb + 4 : fb);
            }
            return b25_p25_id(id);
        }
        if (kind == 1) return b25_p25_id(0x590 + slot * 10 + 8);
        /* Round 192: Freezer Forma Final (Super) throws rocks with his second Blast 2 and has another ultimate; the classic
           Freezer's effects carry his two discs there, read as the rocks' model. The effects made for these techniques are
           the ones of the What-If Freezer. */
        if (chara == 438 && kind == 2) {
            char fx[700];
            FILE *fp;
            snprintf(fx, sizeof(fx), "%s/mods/pak3us3/12477.bin", root_dir());
            fp = fopen(fx, "rb");
            if (fp != NULL) { fclose(fp); return 0x43000000 | 12477; }
        }
        if (kind == 2 || kind == 3) return b25_p25_id(0x590 + slot * 10 + 9);
        if (kind == 4 || kind == 5) return b25_p25_id(8 + slot * 2 + (kind - 4));
        return -1;
    }
    uint32_t transport;
    const B8Alias *alias;
    int i;

    /* Native story import301: exact stock Yajirobe resources in private mod entries.
       Slot60 remains Beerus in every ordinary mod mode. */
    if(chara==301&&costume==0&&kind>=0&&kind<=2)
        return (int)(0x43000000u+(unsigned)(kind==0?(damaged?6801:6800):kind==1?6802:6803));
    load_map();
    {
        int ov = b8_model_override(chara, costume, damaged, kind);
        if (ov >= 0) {
            return ov;
        }
    }
    { int requested = chara;
    b8_profile_route(&chara,&costume);
    /* The separated entries use the stock costume's model bundle (the select costume is not used). */
    alias = b8_alias(chara);
    if (alias != NULL) {
        chara = alias->chara;
        costume = alias->id==186 ? costume : alias->costume;
    } else {
        costume = b8_routed_costume_alias(requested, chara, costume);
    } }
    load_map();
    transport = 0;
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == chara && (int)sRows[i].costume == costume &&
            (int)sRows[i].damaged == (damaged != 0)) {
            transport = kind == 0 ? sRows[i].model : kind == 1 ? sRows[i].anim16 : sRows[i].anim24;
            break;
        }
    }
    if (transport == 0 && (chara == 74 || chara == 193) && costume != 0) {
        for (i = 0; i < sCount; i++) {
            if ((int)sRows[i].chara == chara && (int)sRows[i].costume == 0 &&
                (int)sRows[i].damaged == (damaged != 0)) {
                transport = kind == 0 ? sRows[i].model : kind == 1 ? sRows[i].anim16 : sRows[i].anim24;
                break;
            }
        }
    }
    if (transport == 0) {
        return -1;
    }
    return (int)(0x40000000u | transport);
}

/* The mod's Spopovich cell (210) keeps only its base costume; every separated entry has one costume too.
   -1 leaves the stock table alone. */
int Port_Beta8CostumeCount(int chara,int *costume) { if (Port_IsBeta25()) return Port_Beta25CostumeCount(chara, costume); { int r88n = r88_costume_count(chara); if (r88n > 0) { if (costume && (*costume < 0 || *costume >= r88n)) *costume = 0; return r88n; } } /* Round 88/93: copied costumes (Hit Anime, Dyspo, Cell, Gohan, Trunks) */ { const MultiverseCharInfo *mt = mt_find(chara); if (mt != NULL) { if (costume && (*costume < 0 || *costume >= mt->costumes)) *costume = 0; return mt->costumes; } } { const SuperExpCharInfo *sx = sx_find(chara); if (sx != NULL) { if (costume && (*costume < 0 || *costume >= sx->costumes)) *costume = 0; return sx->costumes; } } if (chara == 23) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; } /* round 30f: Piccolo (Fin) + 3 Estado Kaioken Trajes */ if (chara == 445 || chara == 446) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; } if (chara == 444) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; } /* costume 4: Orange Gigante carrier (base model) */ if (chara == 170) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } /* costume 1: SSJ4 carrier (alias model) */ if (chara == 323 || chara == 324) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } /* costume 2 (UI 3): variant model idx 77/78, no Great Ape */ if (chara == 260 || chara == 287) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } /* Gomah: costume 2 (index 1) = no giant form */ if (chara == 326 || chara == 327) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } /* Shorty / Scarface: costume 1 = no Great Ape, costume 2 (index 1) = with Great Ape; same alias model */ /* Team Bardock forms moved to 195/197 */ if (chara == 112) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara >= 440 && chara <= 443) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 66) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 67) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 97 || (chara >= 296 && chara <= 299)) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } /* Round 72: King Cold Traje 4 */
if (chara >= 91 && chara <= 94) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; } /* Round 74: Frieza 1st..Final all have 6 costumes */
if (chara == 71) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 128) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 122 || chara == 240 || chara == 236 || chara == 38) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 81 || chara == 243) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 74 || chara == 193) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 110 || chara == 53 || chara == 249 || chara == 172) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if ((chara >= 435 && chara <= 439) || chara == 350) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara == 191 || chara == 351 || chara == 352 || chara == 367 || chara == 368 || chara == 369 || chara == 370 || chara == 400 || chara == 371 || chara == 372) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara >= 105 && chara <= 108) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 389) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } if (chara == 390) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; } if (b25_is_goku_dbs(chara)) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } if (b25_is_vegeta_dbs(chara)) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; }
if (chara == 73 || chara == 314 || chara == 315 || chara == 199 || chara == 329) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 159 || chara == 160 || chara == 163 || chara == 281) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; } /* round 49: Traje 6 = copy of Traje 5 with Estado Kaioken x20 */
if ((chara >= 34 && chara <= 36) || chara == 237) { if (costume && (*costume < 0 || *costume >= 5 || !B8CostumeSelectable(chara, *costume))) *costume = 0; return 5; } /* round 49: Vegeta After (Traje 5 = Traje 1 model; base -> SSJ (Kaioken x20) -> SSJ2) */
if (chara >= 3 && chara <= 6) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; }
if (chara == 17 || chara == 18 || chara == 19) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; } /* costume 4: Gohan (AF), SSJ4 carrier */
if (chara >= 17 && chara <= 21 && chara != 20) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 46 || chara == 47) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 44 || chara == 45) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara >= 48 && chara <= 50) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 77) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 80) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; }
if (chara == 429) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } /* round 139: the Beerus of Super: Trajes 3..7 = Traje 1 at 60B, 200B, 400B, 1.000B, 5.000B */
if (chara == 60) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } /* round 137: it said 3, so Traje 4 (200B) could not be reached; Trajes 5..7 are new */
if (chara == 232 && !Port_IsBeta25()) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; } /* round 39b: Kaioken x20 Traje 5 (Goku (Medio) Traje 5's form; Traje 1 model) */
if (chara == 121) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara >= 131 && chara <= 133) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 359) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if ((chara == 408 || chara == 397) && !Port_IsBeta25()) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } /* round 49: Trajes 3 (Kaioken x50) and 4 (x100) */ if (chara == 426 || chara == 355 || chara == 357) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; } if (chara == 406) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 407) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } /* 407 c1 = Orange Gigante route (from 444 c4) */ if (chara >= 330 && chara <= 417) return Port_Beta25CostumeCountDirect(chara - 330 + 165, costume); if (chara >= 418 && chara <= 450) { if (b25_fixed_costume(chara) >= 0) { if (costume) *costume = 0; return 1; } int slot = b25_stock_slot(chara), n = 0, k; for (k = 0; k < 4; k++) if (b25_p25_size(0x590 + slot * 10 + k) > 16) n++; if (n < 1) n = 1; if (costume && *costume >= n) *costume = 0; return n; } if(chara==301){if(costume)*costume=0;return 1;} return B8CostumeCountRule(chara,b8_alias(chara)!=NULL,costume); }

/* Source-verified added-character banks. They use the ISO's separate 46-entry
   rows, not the stock +character voice IDs (which overlap other resources). */
typedef struct B8VoiceRow {uint32_t chara,language,transport,bytes;} B8VoiceRow;
static B8VoiceRow *sVoices;
static int sVoiceCount=-1;
/* Voice manifests are data-driven in the recomp; keep warning bookkeeping separate from the
   stock 0..290 roster so a future character bank cannot index past this table. */
static unsigned char sVoiceWarned[2048];
static void load_voices(void){
 char path[600];FILE *fp;uint32_t h[4],i;
 if(sVoiceCount>=0)return;sVoiceCount=0;if(Port_IsBeta25())return;
 snprintf(path,sizeof(path),"%s/beta8/voice-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return;
 if(fread(h,1,16,fp)!=16||memcmp(h,"B8VC",4)||h[1]!=1||h[2]>4096||h[3]!=16){fclose(fp);return;}
 sVoices=(B8VoiceRow*)malloc(h[2]*sizeof(B8VoiceRow));if(!sVoices){fclose(fp);return;}
 for(i=0;i<h[2];i++){
  B8VoiceRow row;
  if(fread(&row,1,16,fp)!=16||row.chara<165||row.chara>290||row.language>1||(row.transport>>24)!=4||(row.transport&0xffffff)>=5796||row.bytes<20||row.bytes>0x90800){free(sVoices);sVoices=NULL;fclose(fp);return;}
  sVoices[i]=row;
 }
 if(fgetc(fp)!=EOF){free(sVoices);sVoices=NULL;fclose(fp);return;}
 fclose(fp);sVoiceCount=h[2];fprintf(stderr,"bt3: beta8: %d verified ISO voice routes\n",sVoiceCount);
}
int Port_Beta8VoiceDonor(int chara){
 const MultiverseCharInfo *mt = mt_find(chara);
 const SuperExpCharInfo *sx;
 if (mt != NULL) return mt->voiceDonor;
 sx = sx_find(chara);
 return sx != NULL ? sx->voiceDonor : -1;
}
/* Corrected voice donors for Multiverse / Super Expansion entries whose table voiceDonor names the wrong stock
   character (the table value also drives portraits, chips and outfits, so it is not changed there). Used for the
   streamed lines (Port_StreamVoiceDonor) and the battle voice bank (battle_load.c). -1: keep the table value. */
int Port_VoiceDonorOverride(int chara) {
    if (Port_IsBeta25()) return -1;
    switch (chara) {
    case 457: case 458: case 459: case 460: case 461: return 34;  /* Vegeta U.18 (table: Bardock) */
    case 469: return 56;                                          /* Videl (table: Kid Buu) */
    case 489: case 557: return 25;                                /* Krillin U.9 */
    case 490: case 558: return 26;                                /* Yamcha U.9 */
    case 491: case 559: return 27;                                /* Tien U.9 */
    case 492: case 493: case 494: return 73;                      /* Bardock U.3 (table: King Vegeta) */
    case 495: case 496: return 62;                                /* Tapion U.3 */
    case 497: case 498: return 155;                               /* Piccolo Daimaoh U.3 */
    case 503: return 80;                                          /* Nappa U.13 */
    case 813: return 39;                                          /* round 30i: Trunks (U.12) Ultra SSJ: Trunks, like 510 / 511 (ISO slot 43 bank: Freezer) */
    case 514: case 515: return 118;                               /* Kogu (one voice for both forms) */
    case 525: return 87;                                          /* Shisame */
    case 526: return 99;                                          /* Jaco */
    case 540: return 84;                                          /* Botamo */
    case 544: return 88;                                          /* Dyspo */
    case 552: case 554: return 102;                               /* Caulifla / Kefla SSJ2: Android 18 (closest female) */
    case 561: return 160;                                         /* Future Gohan Definitivo */
    case 571: case 572: return 80;                                /* Paragus (table: Saibamen) */
    case 576: return 139;                                         /* Hildegarn first form */
    case 580: return 109;                                         /* Abokado */
    case 592: return 78;                                          /* Pumbukin Great Ape (table 174: no stock bank) */
    case 594: case 595: return 80;                                /* Tottepo Great Ape / SSJ */
    case 610: case 611: return 135;                               /* Gas */
    case 620: return 34; case 621: return 35; case 622: case 623: return 36; /* Vegeta Majin */
    default: return -1;
    }
}

/* The stock character (0..160) whose streamed lines (intro / win / lose / call-outs: file 0x8D4E or 0xCC32 +
   chara * 100 + line) a fighter speaks with. The stream table only has the original roster's banks: an added
   fighter's id would address another character's lines or other data. Beta 2.5 mode is left as it is. */
int Port_StreamVoiceDonor(int logical) {
    int depth;
    if (Port_IsBeta25()) return logical;
    for (depth = 0; depth < 4; depth++) {
        int d;
        if (logical < 0) return 0;
        if (logical <= 160) return logical;
        d = Port_VoiceDonorOverride(logical);
        if (d >= 0) return d;
        { const MultiverseCharInfo *mt = mt_find(logical); if (mt != NULL) { logical = mt->voiceDonor; continue; } }
        { const SuperExpCharInfo *sx = sx_find(logical); if (sx != NULL) { logical = sx->voiceDonor; continue; } }
        switch (logical) {
        /* Beta 8 natives and separated entries (explicit where the model host is not the right voice) */
        case 161: case 302: case 303: case 304: case 305: return 0;    /* Goku Daima: the child voice */
        case 162: return 0;
        case 165: return 4;   case 166: return 52;  case 167: return 23;  case 168: return 152;
        case 169: return 30;  case 171: return 58;  case 172: return 110; case 173: return 118;
        case 174: return 75;  case 175: return 80;  case 176: return 73;  case 180: return 11;
        case 188: return 78;  case 191: return 67;  case 193: return 74;  case 196: return 121;
        case 199: return 73;  /* Bardock SSJ4 (model host Goten GT) */
        case 200: return 10;  case 201: return 144; case 202: return 38;  case 210: return 158;
        case 211: return 83;  case 213: case 245: return 134; case 217: case 248: return 133;
        case 224: case 225: case 226: case 229: case 230: return 110; /* Gogetto (dance) */
        case 234: return 51;  case 235: case 238: case 239: case 241: return 52; /* Gogetto Potara (GV_StreamDonor) */
        case 227: return 65;  case 228: return 71;
        case 231: case 232: return 3; case 233: return 10;
        case 236: case 240: return 122; case 237: return 36;
        case 243: return 81;  case 246: return 72;  case 249: return 110; case 250: return 19;
        case 255: case 272: case 285: case 311: return 140; /* Baby */
        case 256: return 112; /* Majin Kuu */
        case 281: return 160; /* Future Gohan SSJ3 */
        case 296: case 297: case 298: case 299: return 97; /* King Cold forms */
        case 301: return 60;
        case 312: case 313: return 39;
        case 314: case 315: case 329: return 73;
        case 316: return 12;
        case 317: return 139;
        case 318: case 327: return 30; /* Great Apes */
        case 319: return 128; /* Luud */
        case 320: return 58;  /* North Supreme Kai */
        case 321: case 322: return 101;
        case 324: case 325: return 118;
        /* Mega (2.5 characters in Beta 8, 330..417) */
        case 330: case 408: return 1;
        case 331: case 342: case 362: case 398: case 430: case 448: return 52;
        case 332: case 344: case 363: case 364: case 377: case 401: case 422: return 57;
        case 333: return 152; case 334: return 30; case 335: return 111;
        case 336: case 337: case 343: case 359: case 360: case 414: case 417: return 58;
        case 338: return 119; case 339: return 75; case 340: return 80; case 341: return 73;
        case 345: return 30;
        case 346: case 348: case 349: case 365: case 366: case 425: return 35;
        case 347: case 424: case 434: return 36;
        case 350: case 404: return 95;
        case 351: return 31; case 352: return 32;
        case 353: return 77;
        case 354: case 358: return 40;
        case 355: case 357: return 4;
        case 356: return 67; case 361: return 121;
        case 367: case 368: case 371: case 372: return 102; /* Caulifla / Kefla */
        case 369: case 370: case 400: return 56;            /* Kale */
        case 373: case 374: return 100;
        case 375: return 87; case 376: return 83;
        case 378: case 427: return 135;
        case 379: return 131; case 380: return 132; case 381: case 382: case 385: case 386: return 133;
        case 383: return 62;
        case 384: case 399: case 431: case 432: case 433: case 450: return 53;
        case 387: case 388: case 415: case 428: return 126;
        case 389: case 390: case 391: return 155;
        case 392: return 56; case 393: return 71;
        case 394: case 403: case 405: return 121;
        case 395: return 144;
        case 396: case 397: return 3;
        case 402: return 59;
        case 406: case 407: case 409: case 444: return 23;
        case 410: return 105; case 411: return 19; case 412: return 63; case 413: return 101; case 416: return 107;
        /* Beta 2.5 stock (418..450) */
        case 418: case 426: return 3; case 419: return 4; case 420: return 5; case 421: return 6;
        case 423: return 34; case 429: return 60;
        case 435: case 436: case 437: case 438: case 439: return 91 + (logical - 435);
        case 440: return 17; case 441: return 18; case 442: return 19; case 443: return 21;
        case 445: return 39; case 446: return 40; case 447: return 51; case 449: return 110;
        default: break;
        }
        { const B8Alias *a = b8_alias(logical); if (a != NULL && a->chara != logical) { logical = a->chara; continue; } }
        break;
    }
    return (logical >= 0 && logical <= 160) ? logical : 3;
}

int Port_AiDonorChara(int chara) {
    int dummy = 0;
    const MultiverseCharInfo *mt;
    const SuperExpCharInfo *sx;
    if (chara < 0) return 0;
    if (chara <= 160) return chara;
    mt = mt_find(chara);
    if (mt != NULL && mt->voiceDonor >= 0 && mt->voiceDonor <= 160) return mt->voiceDonor;
    sx = sx_find(chara);
    if (sx != NULL && sx->voiceDonor >= 0 && sx->voiceDonor <= 160) return sx->voiceDonor;
    if (chara >= 418 && chara <= 450) {
        int slot = b25_stock_slot(chara);
        if (slot >= 0 && slot <= 160) return slot;
    }
    Port_Beta8PowerIdentity(&chara, &dummy);
    if (chara >= 0 && chara <= 160) return chara;
    return 0;
}
/* Round 133: a voice bank whose own header asks for more bytes than the file has (the one of the Great Ape Raditz,
   353, is cut at 280 KB of 473 in the mod itself): its sample table was read from whatever lay behind it. 1: whole. */
static int r133_bank_whole(int entry){
 static signed char known[88];
 char path[700];unsigned char h[20];FILE *fp;long n;unsigned end;int k=entry/26;
 if(k<0||k>=88)return 1;
 if(known[k])return known[k]>0;
 known[k]=1;
 snprintf(path,sizeof(path),"%s/dlc/%05d.bin",root_dir(),entry);
 fp=fopen(path,"rb");if(!fp)return 1;
 if(fread(h,1,20,fp)==20){
  end=h[16]|h[17]<<8|h[18]<<16|(unsigned)h[19]<<24;
  fseek(fp,0,SEEK_END);n=ftell(fp);
  if(n>16&&end>(unsigned)n){known[k]=-1;fprintf(stderr,"bt3: voice bank %d is cut (%ld of %u bytes): the stand-in voice is used\n",entry,n,end);}
 }
 fclose(fp);return known[k]>0;
}
int Port_Beta8VoiceFileId(int chara,int language){
if(Port_IsBeta25())return Port_Beta25FileId(chara,0,0,6);
 if(chara==449||chara==450||chara==431||chara==432||chara==433||chara==384)return -1;
 if(chara>=330&&chara<=417)return r133_bank_whole((chara-330)*26+23)?Port_Beta25FileIdDirect(chara-330+165,0,0,6):-1;
 if(chara>=418&&chara<=450){
  int slot=b25_stock_slot(chara);
  int leg=(language?0xC7B:0xBDA)+slot;
  if(b25_p25_size(leg)<=16)leg=0xBDA+slot;
  return b25_p25_id(leg);
 }
 { int r26v = r26_voice_file(chara, language); if (r26v >= 0) return r26v; } /* round 26: own ISO voice */
 if(chara==329)chara=73;
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != NULL) chara = mt->voiceDonor; }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != NULL) chara = sx->voiceDonor; }
 if(chara==301&&language>=0&&language<=1)return (int)(0x43000000u+6805u+(unsigned)language);
 int i,alternate=-1;const B8Alias *a=b8_alias(chara);if(a!=NULL)chara=a->chara;if(chara<0||language<0||language>1)return -1;
 load_voices();
 for(i=0;i<sVoiceCount;i++)if((int)sVoices[i].chara==chara){if((int)sVoices[i].language==language)return (int)(0x40000000u|sVoices[i].transport);alternate=i;}
 /* Round 18/19: the other language's bank is swapped in by default (original voices); setting 0 disables it.
    Round 18 notes: 5 of the 28 sessions that logged this
    swap crashed within seconds (Gogeta SSJ2 249 and Gogeta 172 in fusions among them): a bank from the other
    language need not hold every cue the requesting language's tables ask for. The stock compatibility voice stays,
    as for characters with no verified bank. beta8_voice_language_fallback 1 restores the swap. */
 {extern int Port_Setting(const char*,int);
  if(alternate>=0&&!Port_Setting("beta8_voice_language_fallback",1)){if(chara<2048&&!sVoiceWarned[chara])fprintf(stderr,"bt3: beta8: character %d language %d absent; keeping the stock compatibility voice (no cross-language bank)\n",chara,language);if(chara<2048)sVoiceWarned[chara]=1;return -1;}}
 if(alternate>=0){if(chara<2048&&!sVoiceWarned[chara])fprintf(stderr,"bt3: beta8: character %d language %d absent; using its ISO language %u bank\n",chara,language,sVoices[alternate].language);if(chara<2048)sVoiceWarned[chara]=1;return (int)(0x40000000u|sVoices[alternate].transport);}
 if(chara<2048&&!sVoiceWarned[chara])fprintf(stderr,"bt3: beta8: character %d has no verified ISO voice bank; stock compatibility voice remains\n",chara);if(chara<2048)sVoiceWarned[chara]=1;return -1;
}

int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id){
 int mapped=Port_Beta8FileId(chara,costume,damaged,kind);if(mapped>=0)return mapped;
 /* Round 133: a stock fighter has four outfits; a Lychee copy came with Traje 5 or 6, and chara * 10 + 5 + 4 is its
    animation file read as a body (three crashes in the exam, at the torn clothes). Such an outfit wears Traje 1. */
 if(kind==0&&costume>=4)return Port_Beta8ResolveFile(chara,0,damaged,0,stock_id-costume);
 return stock_id;
}
int Port_Beta8CharacterForModel(int id){
 if(Port_IsBeta25())return -1;
 if((unsigned)id==0x43001A90u||(unsigned)id==0x43001A91u)return 301;
 int i;uint32_t transport;if(((uint32_t)id&0xf0000000u)!=0x40000000u)return -1;
 transport=(uint32_t)id&0x0fffffffu;load_map();
 for(i=0;i<B8_MODEL_OVERRIDE_COUNT;i++)if(sModelOverrides[i].model==transport||(sModelOverrides[i].damagedModel&&sModelOverrides[i].damagedModel==transport))return sModelOverrides[i].id;
 if(transport==0x300196eu)return 29;
 for(i=0;i<sCount;i++)if(sRows[i].model==transport)return sRows[i].chara;
 return -1;
}

typedef struct B8PortraitRow {uint32_t chara,costume,transport,bytes;} B8PortraitRow;
static B8PortraitRow *sPortraits;static int sPortraitCount=-1;
static void load_portraits(void){
 char path[600];FILE *fp;uint32_t h[4],i;
 if(sPortraitCount>=0)return;sPortraitCount=0;if(Port_IsBeta25())return;
 snprintf(path,sizeof(path),"%s/beta8/portrait-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return;
 if(fread(h,1,16,fp)!=16||memcmp(h,"B8PM",4)||h[1]!=1||h[2]>4096||h[3]!=16){fclose(fp);return;}
 sPortraits=(B8PortraitRow*)malloc(h[2]*sizeof(B8PortraitRow));if(!sPortraits){fclose(fp);return;}
 for(i=0;i<h[2];i++){
  B8PortraitRow row;uint32_t volume,entry;
  if(fread(&row,1,16,fp)!=16)goto bad;
  volume=row.transport>>24;entry=row.transport&0xffffff;
  if(row.chara>290||row.costume>7||(volume!=3&&volume!=4)||entry>=(volume==3?6440u:5796u)||row.bytes<8||row.bytes>0x16800)goto bad;
  sPortraits[i]=row;
 }
 if(fgetc(fp)!=EOF)goto bad;
 fclose(fp);sPortraitCount=h[2];fprintf(stderr,"bt3: beta8: %d original costume portraits\n",sPortraitCount);return;
bad:free(sPortraits);sPortraits=NULL;fclose(fp);
}

/* Validate native resource file sizes before returning a custom transport.
   Portraits are ordinary BPE resources, never copied into relocated memory. */
static int b8_custom_index(int chara) {
 static const int ids[]={212,214,215,216,218,219,220,221,222,223,224,225,226,229,230,234,235,238,239,241,244,213,245,247};int i;
 for(i=0;i<(int)(sizeof(ids)/sizeof(ids[0]));i++)if(ids[i]==chara)return i;
 return -1;
}
static int b8_mod_resource(int entry,int portrait) {
 char path[700];FILE *fp;long n;uint32_t h[2];int ok;
 snprintf(path,sizeof(path),"%s/mods/pak3us3/%05d.bin",root_dir(),entry);
 fp=fopen(path,"rb");if(!fp)return 0;
 if(fseek(fp,0,SEEK_END)!=0){fclose(fp);return 0;}n=ftell(fp);rewind(fp);
 ok=fread(h,1,8,fp)==8;fclose(fp);
 if(!ok)return 0;
 if(portrait)return n>8&&n<=0x20800&&h[0]==0x20560&&h[1]==(uint32_t)n-8;
 return n==3424&&h[0]==1&&h[1]==8;
}
static int b8_custom_portrait(int chara) {
 static const int ids[]={224,225,226,229,230,234,235,238,239,241};static signed char valid[10];int i;
 for(i=0;i<10;i++)if(ids[i]==chara){
  if(!valid[i])valid[i]=b8_mod_resource(6520+i,1)?1:-1;
  return valid[i]>0?(int)(0x43000000u+(unsigned)(6520+i)):-1;
 }return -1;
}

/* Round 135: the fighter whose techniques a new one has (its hit and super fixes go by it). */
/* Super Baby 1's body carries a broken presentation motion (T-pose in the viewer): show the copy with Baby Vegeta's. */
int Port_Beta8ViewFile(int chara,int costume,int damaged){
 int f=(damaged?36900:30900)+costume;char path[700];FILE *fp;
 if(Port_IsBeta25()||chara!=141||costume<0||costume>7)return -1;
 snprintf(path,sizeof(path),"%s/mods/pak3us3/%05d.bin",root_dir(),f);fp=fopen(path,"rb");if(!fp)return -1;
 fclose(fp);return (int)(0x43000000u|(unsigned)f);
}
int Port_R135Voice(int chara,int costume){const R135Outfit *o=r135_outfit(chara,costume);return o&&o->voice>=0?o->voice:chara;}
int Port_R135Moves(int chara,int costume){const R135Outfit *o=r135_some(chara,costume);return o?o->moves:chara;}
int Port_Beta8PortraitFileId(int chara,int costume){
 if(!Port_IsBeta25()&&r135_card(chara)){ /* round 135: its own, another outfit's, or its twin's */
  int own=31000+(chara-R135_FIRST_ID)*8+(costume>=0&&costume<8?costume:0);const R135Outfit *o=r135_some(chara,costume);
  if(b8_mod_resource(own,1))return (int)(0x43000000u|(unsigned)own);
  if(o){chara=o->moves;costume=o->movesCostume;}
 }
if(Port_IsBeta25()){
  if(chara>=165&&chara<=252){
   extern long Port_Beta25EntrySize(int entry);
   int base=(chara-165)*26;
   int cost=(costume>=0&&costume<4)?costume:0;
   int entry=base+16+cost;
   if(cost!=0&&Port_Beta25EntrySize(entry)<=16){
    entry=base+16;
   }
   if(Port_Beta25EntrySize(entry)<=16){
    return -1;
   }
   /* Volume 4 (DLC.AFS) portrait entry */
   return (int)(0x40000000u|(4u<<24)|((unsigned)entry&0xFFFFFFu));
  }
  return -1;
 }
 /* Round 27aq: Mecha Freezer (100%) 727 loads the stock Mecha Freezer model (Port_Beta8FileId); its file block
    still holds the slot's earlier fighter (Dinodroid), so the portraits are the stock ones too. */
 if(chara==727){chara=96;costume=0;}
 else if(chara==728){chara=91;costume=0;}else if(chara==793){chara=93;costume=0;} /* round 29c */
 if(chara==736){chara=459;costume=0;} /* round 49g: Vegeta SSJ2 Principe de la Destruccion = Vegeta (U.18) SSJ2 */
 if(r93_is_hit_anime(chara,costume)||r94_is_dyspo_light(chara,costume)||(r90_is_early_cell(chara)&&costume>=4)||r119_is_gohan_af_copy(chara,costume)||r134_is_gt_copy(chara,costume)||r142_is_vgt_copy(chara,costume))costume=r88_stat_costume(chara,costume); /* Round 93: the copy's portrait (round 119: Gohan (AF) 6 / 7) */
 if(chara==807)return (int)(0x43000000u|(30958u+(unsigned)(costume&3))); /* round 145: Uub (U.18) Kaioken Trascendido */
 if(chara==749)return (int)(0x43000000u|30953u);
 if(chara==805)return (int)(0x43000000u|30971u); /* round 209: Gogeta (U.18) Full Control */
 if(chara==759)return (int)(0x43000000u|30962u); /* round 157: Gotenks (U.16/18) SSJ2 */
 if(chara==733)return (int)(0x43000000u|30951u); /* round 142: Vegeta (GT) SSJ3 */
 /* Round 122: the guests 825..827 have no portrait of their own in their mods; a missing packed portrait made the
    versus / stage loading ask for it every frame (a freeze after picking Saitama). Use theirs if it is there, the
    base form's for Modo Serio, otherwise the stock fighter whose moves they use (73 / 61). */
 if(chara>=825&&chara<=827){
  int own=12000+(chara-557)*12+10,base825=12000+(825-557)*12+10;
  if(b8_mod_resource(own,1))return (int)(0x43000000u|(unsigned)own);
  if(chara==826&&b8_mod_resource(base825,1))return (int)(0x43000000u|(unsigned)base825);
  chara=(chara==827)?61:73;costume=0;
 }
 /* Costume variants first, like the model path (Port_Beta8FileId), also for the 330..417 block. */
 { int cvId = cv_file_id(chara, costume, 0, 4); if (cvId >= 0) return cvId; }
 /* Same model premap for costumes whose physical portrait slot is another fighter (28 c3 = Zeno) or missing (Garlic). */
 if((chara==28&&costume==3)||(chara==118&&costume>=4)||(chara==119&&costume>=2)||(chara==173&&(costume==2||costume>=4))||(chara==113&&costume==2))costume=b8_model_costume_premap(chara,costume);
 { int mtId = mt_file_id(chara, costume, 0, 4); if (mtId >= 0) return mtId; }
 { int sxId = sx_file_id(chara, costume, 0, 4); if (sxId >= 0) return sxId; }
 if(chara>=330&&chara<=417){
  extern long Port_Beta25EntrySize(int entry);
  int base=(chara-330)*26;
  int remapped=b25_dbs_remap_costume(chara,costume);
  if(chara==351||chara==352||chara==367||chara==368||chara==369||chara==370||chara==400||chara==371||chara==372)
   remapped=0; /* same as the model path: these always load the costume-0 model */
  int cost=(remapped>=0&&remapped<4)?remapped:0;
  int entry=base+16+cost;
  if(cost!=0&&Port_Beta25EntrySize(entry)<=16){
   entry=base+16;
  }
  if(Port_Beta25EntrySize(entry)<=16){
   return -1;
  }
  return (int)(0x40000000u|(5u<<24)|((unsigned)entry&0xFFFFFFu));
 }
 if(chara==445||chara==446){
  chara = (chara == 445) ? 39 : 40;
  costume = 0;
 } else if(chara==444){
  chara = 23;
  costume = 2;
 } else if(chara>=418&&chara<=450){
  int slot = b25_stock_slot(chara);
  return b25_p25_id(0x2F9 + slot);
 }
 if(chara==20&&costume==2)chara=231;else if(chara==231&&costume==2)costume=0;
 if(chara==301)return (int)(0x43000000u+6804u);
 int requested=chara;
 b8_profile_route(&chara,&costume);
 /* Pan's promoted roster id owns the model, but her large portrait is the
    stock Pan face. Keep this mapping here so every consumer (entry select,
    tournament cards, versus/team select and battle panels) agrees. */
 if(chara==186)chara=63;
 if(chara==213&&b8_mod_resource(6702,1))return (int)0x43001A2Eu;
 if(chara==245&&b8_mod_resource(6703,1))return (int)0x43001A2Fu;
 if(chara==247&&b8_mod_resource(6704,1))return (int)0x43001A30u;
 /* New normal Vegetto SSJ4 only; costume1 and logical223 retain GT art. */
 if(chara==59&&costume==0&&b8_mod_resource(6551,1))return (int)(0x43000000u+6551u);
 if(chara==598){chara=149;costume=0;}
 int custom=b8_custom_portrait(chara);if(custom>=0)return custom;
 int i,fallback=-1;const B8Alias *a=b8_alias(chara);if(a!=NULL){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_routed_costume_alias(requested,chara,costume);}if(chara<0||chara>290||costume<0||costume>7)return -1;load_portraits();
 for(i=0;i<sPortraitCount;i++)if((int)sPortraits[i].chara==chara){if((int)sPortraits[i].costume==costume)return (int)(0x40000000u|sPortraits[i].transport);if(!sPortraits[i].costume)fallback=i;}
 return fallback>=0?(int)(0x40000000u|sPortraits[fallback].transport):-1;
}
int Port_Beta8PortraitResolve(int chara,int costume,int legacy){int id=Port_Beta8PortraitFileId(chara,costume);return id>=0?id:legacy;}

int Port_Beta8HasCharacter(int chara){
if (Port_IsBeta25()) return Port_Beta25HasCharacter(chara);
 if(chara>=330&&chara<=450)return Port_HasBeta25DLC();
 if(mt_find(chara)!=NULL||sx_find(chara)!=NULL)return 1;
 if(chara==301)return 1;
 int i;
 /* The separated entries (Yamu, Gokhan, Vegetto GT) and their split forms are aliases of stock
    characters' costumes. Their bundle lookup maps below the added-range check, so without this the
    grid would mark their cells locked (the "Z" card) even though the models resolve. */
 if(b8_alias(chara)!=NULL)return 1;
 if(chara<165||chara>290)return 0;load_map();for(i=0;i<sCount;i++)if((int)sRows[i].chara==chara&&!sRows[i].damaged)return 1;return 0;}

/* The character's BtlParam blocks: the transformation tables of the mod's roster, used to tell a select form
   (a transformation target) from a character that is DLC of its own. */
static unsigned char *sParams;
static int sParamCount = -1;
static void load_params(void) {
    char path[600];
    FILE *fp;
    long size;

    if (sParamCount >= 0) {
        return;
    }
    sParamCount = 0;
    snprintf(path, sizeof(path), "%s/beta8/btlparam.bin", root_dir());
    fp = fopen(path, "rb");
    if (fp == NULL) {
        return;
    }
    fseek(fp, 0, SEEK_END);
    size = ftell(fp);
    fseek(fp, 0, SEEK_SET);
    if (size <= 0 || size % 256 != 0 || size > 256 * 4096) {
        fclose(fp);
        return;
    }
    sParams = (unsigned char *)malloc((size_t)size);
    if (sParams == NULL) {
        fclose(fp);
        return;
    }
    if (fread(sParams, 1, (size_t)size, fp) != (size_t)size) {
        free(sParams);
        sParams = NULL;
        fclose(fp);
        return;
    }
    fclose(fp);
    sParamCount = (int)(size / 256);
}

int Port_Beta8SizeClass(int chara,int costume){
 if(Port_IsBeta25())return -1;
 int requested=chara;
 b8_profile_route(&chara,&costume);
 int i,pass;const B8Alias *a=b8_alias(chara);if(a!=NULL){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_routed_costume_alias(requested,chara,costume);}load_map();load_params();
 for(pass=0;pass<2;pass++)for(i=0;i<sCount;i++)if((int)sRows[i].chara==chara&&sRows[i].costume==(pass?0:costume)&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount)return (signed char)sParams[sRows[i].param*256+2];
 return -1;
}
int Port_Beta8HasParam(int chara) { if(Port_IsBeta25())return 0; /* Beta 8 only */
    if (mt_find(chara) != NULL) return 1;
    int i;
    int costume = 0;
    const B8Alias *a = b8_alias(chara);

    if (a != NULL) {
        chara = a->chara;
        costume = a->costume;
    }
    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == chara && (int)sRows[i].costume == costume && !sRows[i].damaged) {
            return (int)sRows[i].param < sParamCount;
        }
    }
    return 0;
}

int Port_Beta8IsTransform(int source, int target) {
    if(Port_IsBeta25())return 0;
    if(source==285)return target==255;
    if(source==255&&target==285)return 0;
    if(source==190)return target==328;if(source==328)return target==190;
    if(source==323)return target==326;if(source==326)return target==323;
    if(source==324)return target==327;if(source==327)return target==324;
    if(source==95&&target==295)return 1;
    if(source==97)return target==297;
    if(source>=296&&source<=299)return target==97||target==(source==296?297:source==297?298:source==298?299:-1);
    if(source==213)return target==245;
    if(source==245)return target==213;
    int i;
    int costume = 0;
    const unsigned char *b;
    const B8Alias *a = b8_alias(source);

    if (a != NULL) {
        source = a->chara;
        costume = a->costume;
    }
    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == source && (int)sRows[i].costume == costume && !sRows[i].damaged) {
            if ((int)sRows[i].param >= sParamCount) {
                return 0;
            }
            b = sParams + sRows[i].param * 256;
            return b[0x98] == target || b[0x99] == target || b[0x9A] == target || b[0x9B] == target;
        }
    }
    return 0;
}

/* Whether any character in the roster transforms into `target`: the target is a form, not a DLC character of
   its own, wherever the select table groups it. */
int Port_Beta8IsAnyTransform(int target) {
    if(Port_IsBeta25())return 0;
    if(target==285)return 0;
    if(target==255)return 1;
    if(target>=295&&target<=299)return 1;
    if(Port_Beta8SelectFormOwner(target)>=0)return 1;
    static const int sExplicitForms[] = {
        199,243,244,245,216,218,219,220,221,222,223,225,226,229,230,235,238,239,241,
        281,282,283,284,285,286,287,288,289,290
    };
    int i, j;
    for(i=0;i<(int)(sizeof(sExplicitForms)/sizeof(sExplicitForms[0]));i++)if(target==sExplicitForms[i])return 1;

    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        const unsigned char *b;

        if (sRows[i].costume != 0 || sRows[i].damaged != 0 || (int)sRows[i].param >= sParamCount) {
            continue;
        }
        b = sParams + sRows[i].param * 256;
        for (j = 0; j < 4; j++) {
            if (b[0x98 + j] == target) {
                return 1;
            }
        }
    }
    return 0;
}

static B8PortraitRow *sMembers;static int sMemberCount=-1;
int Port_Beta8MemberFileId(int chara,int side){
if(Port_IsBeta25())return side>=0&&side<2?Port_Beta25FileId(chara,0,0,4+side):-1;
 if(chara==301&&side>=0&&side<=1)return (int)(0x43000000u+6807u+(unsigned)side);
 int custom=b8_custom_index(chara);if(custom>=0&&side>=0&&side<2){int entry=6560+custom*2+side;if(b8_mod_resource(entry,0))return (int)(0x43000000u+(unsigned)entry);}
 int i;const B8Alias *a=b8_alias(chara);if(a!=NULL)chara=a->chara;if(chara<165||chara>290||side<0||side>1)return -1;
 if(sMemberCount<0){
  char path[600];FILE *fp;uint32_t h[4],n;sMemberCount=0;
  snprintf(path,sizeof(path),"%s/beta8/member-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return -1;
  if(fread(h,1,16,fp)!=16||memcmp(h,"B8MM",4)||h[1]!=1||h[2]>582||h[3]!=16){fclose(fp);return -1;}
  sMembers=(B8PortraitRow*)malloc(h[2]*sizeof(B8PortraitRow));if(!sMembers){fclose(fp);return -1;}
  for(n=0;n<h[2];n++){
   B8PortraitRow row;
   if(fread(&row,1,16,fp)!=16||row.chara<165||row.chara>290||row.costume>1||(row.transport>>24)!=4||(row.transport&0xffffff)>=5796||row.bytes<8||row.bytes>0x1000){free(sMembers);sMembers=NULL;fclose(fp);return -1;}
   sMembers[n]=row;
  }
  if(fgetc(fp)!=EOF){free(sMembers);sMembers=NULL;fclose(fp);return -1;}
  fclose(fp);sMemberCount=h[2];
 }
 for(i=0;i<sMemberCount;i++)if((int)sMembers[i].chara==chara&&(int)sMembers[i].costume==side)return (int)(0x40000000u|sMembers[i].transport);
 return -1;
}

/* These bundles enter game-owned 32-bit pointer fields. Host malloc is unsafe on native64. */
extern void *Port_LowAlloc(size_t);
extern void Port_LowFree(void *);
static void *b8_game_bundle_alloc(size_t n){return Port_LowAlloc(n);}
static void b8_game_bundle_free(void *p){if(p)Port_LowFree(p);}

/* Exact source model face bundles, exported once; ownership stays with the menu cache. */
void *Port_Beta8LoadSmallPortrait(int chara,int costume){
 char path[700];FILE *fp;unsigned char *b;uint32_t h[3];int i;const B8Alias *a;
 if(chara==727){chara=96;costume=0;} /* round 27aq: stock Mecha Freezer's chip */
 else if(chara==728){chara=91;costume=0;}else if(chara==793){chara=93;costume=0;} /* round 29c */
 if(chara==736){chara=459;costume=0;} /* round 49g: Vegeta SSJ2 Principe de la Destruccion = Vegeta (U.18) SSJ2 */
 a=b8_alias(chara);

 if(chara==255||chara==285||chara==263||chara==163||chara==281||(chara>=291&&chara<=329)||b8_custom_index(chara)>=0||(chara==59&&costume==0)){
  snprintf(path,sizeof(path),"%s/beta8/custom-small-portraits/%03d.bin",root_dir(),chara);
  fp=fopen(path,"rb");if(fp){b=(unsigned char*)b8_game_bundle_alloc(0x2ac0);if(!b){fclose(fp);return NULL;}
   if(fread(b,1,0x2ac0,fp)==0x2ac0&&fgetc(fp)==EOF){memcpy(h,b,12);if(h[0]==2&&h[1]==8&&h[2]==32){fclose(fp);return b;}}
   b8_game_bundle_free(b);fclose(fp);
  }
 }
 if(a==NULL&&((chara==28&&costume==3)||(chara==118&&costume>=4)||(chara==119&&costume>=2)||(chara==173&&(costume==2||costume>=4))||(chara==113&&costume==2)))costume=b8_model_costume_premap(chara,costume); /* 28 c3 chip is Zeno's */
 if(a!=NULL){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_costume_alias(chara,costume);}
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != NULL) { chara = mt->voiceDonor; costume = 0; } }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != NULL) { chara = sx->voiceDonor; costume = 0; } }
 if((chara<165&&chara!=79&&chara!=109)||chara>290||costume<0||costume>7)return NULL;
 for(i=0;i<2;i++){
  snprintf(path,sizeof(path),"%s/beta8/small-portraits/%03d-%d.bin",root_dir(),chara,i?0:costume);
  fp=fopen(path,"rb");if(!fp){if(!costume)return NULL;continue;}
  b=(unsigned char*)b8_game_bundle_alloc(0x2ac0);if(!b){fclose(fp);return NULL;}
  if(fread(b,1,0x2ac0,fp)!=0x2ac0||fgetc(fp)!=EOF){b8_game_bundle_free(b);fclose(fp);return NULL;}
  fclose(fp);memcpy(h,b,12);
  if(h[0]!=2||h[1]!=8||h[2]!=32){b8_game_bundle_free(b);return NULL;}
  return b;
 }
 return NULL;
}
void Port_Beta8FreeSmallPortrait(void *data){b8_game_bundle_free(data);}

/* Exact 64x64 squared chip bundles authored from the large portraits. The stock 212 template is the
   MTexRes/PSMT8 face chip; the menu frame is separate geometry. The split forms use their base entry's
   chip until their own art is authored (the form's large portrait already comes from the stock costume). */
void *Port_Beta8LoadChipBundle(int chara){ if(Port_IsBeta25())return NULL; /* Beta 8 only */
 char path[700];FILE *fp;unsigned char *b;
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != NULL) chara = mt->voiceDonor; }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != NULL) chara = sx->voiceDonor; }
 if(chara<0||chara>329)return NULL;
 snprintf(path,sizeof(path),"%s/beta8/chips/%03d.bin",root_dir(),chara);
 fp=fopen(path,"rb");
 if(fp==NULL){
  int base=-1;
  if(chara==216||chara==218||chara==219)base=214;
  else if(chara>=220&&chara<=223)base=215;
  else if(chara==224)base=110;
  else if(chara==225||chara==230)base=54;
  else if(chara==226)base=249;
  else if(chara==229)base=172;
  else if(chara==234)base=51;
  else if(chara==235||chara==241)base=59;
  else if(chara==238)base=166;
  else if(chara==239)base=149;
  else if(chara==242)base=29;
  else if(chara==244)base=122;
  if(base<0)return NULL;
  snprintf(path,sizeof(path),"%s/beta8/chips/%03d.bin",root_dir(),base);
  fp=fopen(path,"rb");if(fp==NULL)return NULL;
 }
 b=(unsigned char*)b8_game_bundle_alloc(0x1560);if(!b){fclose(fp);return NULL;}
 if(fread(b,1,0x1560,fp)!=0x1560||fgetc(fp)!=EOF){b8_game_bundle_free(b);fclose(fp);return NULL;}
 fclose(fp);return b;
}
void Port_Beta8FreeChipBundle(void *data){b8_game_bundle_free(data);}

/* The stock character an alias resolves to, or -1. The battle loader uses it for the stock voice bank
   and the stock member-face file, which only exist for ids 0..160. */
int Port_Beta8StockAlias(int chara) {
    if(Port_IsBeta25())return -1;
    if(chara==449||chara==450||chara==431||chara==432||chara==433||chara==384)return 53;
    if(chara>=418&&chara<=450)return b25_stock_slot(chara);
    { const MultiverseCharInfo *mt = mt_find(chara); if (mt != NULL) return mt->voiceDonor; }
    { const SuperExpCharInfo *sx = sx_find(chara); if (sx != NULL) return sx->voiceDonor; }
    if(chara==329)return 73;
    if(chara==324||chara==325)return 118; /*173 is a transformed Garlic bank, not a stock voice-table row. */
    if(chara==316)return 12;
    if(chara==312||chara==313)return 39; /* Sword Trunks voice/member owner, not GT donor. */
    if(chara==314||chara==315)return 73; /* Bardock voice, never the Goku costume donor. */
    if(chara==301)return 60; /* Stock table compatibility only; model/voice/face routes are private. */
    if(chara==245)return 134; /* Oceanus retains a female voice; model animation remains Nuova. */
    const B8Alias *a = b8_alias(chara);

    return a != NULL && a->chara < 165 ? a->chara : -1;
}

/* An id the port can actually field: a bundle character (165..290) or an alias entry whose donor is a
   stock character. Aliases hold no bundle row, so Port_Beta8HasCharacter alone reports them missing. */
int Port_Beta8HasEntry(int chara) {
    return Port_Beta8HasCharacter(chara) || Port_Beta8StockAlias(chara) >= 0;
}

/* The form entries of a split cell (the base entry first), or 0 for a character without one. */
int Port_Beta8FormList(int id, int *out, int max) {
    if(Port_IsBeta25())return 0;
    static const int scouter[]={29,30,309,310,318,244,311};
    static const int frieza[]={91,92,93,596,597,94,95,295},cold[]={97,296,297,298,299};
    static const int sGokhanForms[] = { 214, 216, 218, 219 };
    static const int sGtForms[] = { 215, 220, 221, 222, 223 };
    static const int sGogettoForms[] = { 224, 225, 226, 229, 230 };
    static const int sGogettoPotaraForms[] = { 234, 235, 238, 239, 241 };
    static const int sShallotForms[] = { 178, 282, 283 };
    static const int sGohanForms[] = { 182, 284 };
    static const int sFutureGohanForms[] = {159,160,163,281,561};
    /* Juan: parasite first, then normal Baby; evolution has no reverse. */
    static const int sBabyForms[] = { 285, 255 };
    static const int sBardockForms[] = {73,314,315,199,329};
    static const int sKidGohanForms[] = { 13, 284 };
    static const int sRilldForms[] = { 269, 286, 290 };
    static const int sGomahForms[] = { 260, 287, 289 };
    static const int sGokuFinForms[] = {3,560,4,5,6,200};
    static const int sAdultGohanForms[] = {17,18,19,21,564};
    static const int sKidGotenForms[] = {46,47,565};
    static const int sKidTrunksForms[] = {44,45,566};
    static const int sKidGotenksForms[] = {48,49,567,50};
    static const int sRaditzForms[] = {77,188,568};
    static const int sNappaForms[] = {80,175,569};
    static const int sTurlesForms[] = {121,196,570};
    static const int sBrolyForms[] = {131,132,133,573,574,575};
    static const int sKingVegForms[] = {71,228,585};
    static const int sTarbleForms[] = {586,587};
    static const int sMetalCoolerForms[] = {128,588};
    static const int sVegetaMidForms[] = {31,32,33,589};
    static const int sFashaForms[] = {75,174,590};
    static const int sTomaForms[] = {190,328,591};
    /* Team Bardock what-if forms belong to Pumbukin 195 / Tottepo 197 (not to the illusion Saiyans 323/324). */
    static const int sPumbukinForms[] = {195,592,593};
    static const int sTottepoForms[] = {197,594,595};
    const int *src = NULL;
    int n = 0;
    int i;

    if(id==12){static const int inicio[]={12,316};src=inicio;n=2;}
    else if(id==20){static const int movie[]={20,165};src=movie;n=2;} /* 232 lives in Goku (Medio) 1's reel (owner 1); 20 c2 still transforms into it in battle. */
    else if(id==62){static const int tap[]={62,317};src=tap;n=2;} /* Hildegarn's first form under Tapion; stock Hildegarn 139 stays 317's transformation (SX 576/577 are the selectable Hildegarn cell). */
    else if(id==66){static const int roshi[]={66,191};src=roshi;n=2;} /* Round 12: one Max Power form only (191, the one his slot uses); 67 was a duplicate */
    else if(id==118){static const int garlic[]={118,173,119};src=garlic;n=3;}
    else if(id==7){static const int gt[]={7,8,9,169,10,233};src=gt;n=6;} /* Goku GT SSJ2 615 removed (round 9) */
    else if(id==17){static const int ga[]={17,18,19,21,564,613};src=ga;n=6;} /* 613 SSJ4: only Gohan (AF) costume 4 (FormAllowed) */
    else if(id==170){static const int vd[]={170,306,307,308,614};src=vd;n=5;} /* 614 SSJ4: only costume 1 (FormAllowed) */
    else if(id==620){static const int vm[]={620,621,622,623};src=vm;n=4;} /* Vegeta Majin: 623 SSJ3 only on costume 1 (FormAllowed) */
    else if(id==602){static const int f[]={602,603,604};src=f;n=3;}
    else if(id==605){static const int f[]={605,606};src=f;n=2;}
    else if(id==607){static const int f[]={607,608};src=f;n=2;}
    else if(id==610){static const int f[]={610,611};src=f;n=2;}
    else if(id==616){static const int f[]={616,617};src=f;n=2;}
    else if(id==618){static const int f[]={618,619};src=f;n=2;}
    else if(id==29){src=scouter;n=7;}
    else if(id==317){static const int f[]={317,139};src=f;n=2;}
    else if(id==319){static const int f[]={319,266};src=f;n=2;}
    else if(id==39){static const int sword[]={39,40,312,313};src=sword;n=4;}
    else if(id==74){static const int gt[]={74,193};src=gt;n=2;}
    else if(id==161){static const int daima[]={161,302,303,304,305};src=daima;n=5;}
    else if(id==170){static const int daima[]={170,306,307,308};src=daima;n=4;}
    else if(id==91){src=frieza;n=8;}else if(id==97){src=cold;n=5;}
    else if(id==291){static const int mv[]={291,292,293,294};src=mv;n=4;} else if (id == 213) {
        static const int oceanus[] = {213,245}; src=oceanus; n=2;
    } else if (id == 214) {
        src = sGokhanForms;
        n = (int)(sizeof(sGokhanForms) / sizeof(sGokhanForms[0]));
    } else if (id == 215) {
        src = sGtForms;
        n = (int)(sizeof(sGtForms) / sizeof(sGtForms[0]));
    } else if (id == 224) {
        src = sGogettoForms;
        n = (int)(sizeof(sGogettoForms) / sizeof(sGogettoForms[0]));
    } else if (id == 234) {
        src = sGogettoPotaraForms;
        n = (int)(sizeof(sGogettoPotaraForms) / sizeof(sGogettoPotaraForms[0]));
    } else if (id == 178) {
        src = sShallotForms; n = (int)(sizeof(sShallotForms) / sizeof(sShallotForms[0]));
    } else if (id == 182) {
        src = sGohanForms; n = (int)(sizeof(sGohanForms) / sizeof(sGohanForms[0]));
    } else if (id == 159 || id == 163) {
        src = sFutureGohanForms; n = (int)(sizeof(sFutureGohanForms) / sizeof(sFutureGohanForms[0]));
    } else if (id == 3) {
        src = sGokuFinForms; n = (int)(sizeof(sGokuFinForms) / sizeof(sGokuFinForms[0]));
    } else if (id == 17) {
        src = sAdultGohanForms; n = 5;
    } else if (id == 46) {
        src = sKidGotenForms; n = 3;
    } else if (id == 44) {
        src = sKidTrunksForms; n = 3;
    } else if (id == 48) {
        src = sKidGotenksForms; n = 4;
    } else if (id == 77) {
        src = sRaditzForms; n = 3;
    } else if (id == 80) {
        src = sNappaForms; n = 3;
    } else if (id == 121) {
        src = sTurlesForms; n = 3;
    } else if (id == 131) {
        src = sBrolyForms; n = 6;
    } else if (id == 71) {
        src = sKingVegForms; n = 3;
    } else if (id == 586) {
        src = sTarbleForms; n = 2;
    } else if (id == 128) {
        src = sMetalCoolerForms; n = 2;
    } else if (id == 73) {
        src=sBardockForms; n=5;
    } else if (id == 31) {
        src=sVegetaMidForms; n=4;
    } else if (id == 75) {
        src=sFashaForms; n=3;
    } else if (id == 190) {
        src=sTomaForms; n=3;
    } else if (id == 195) {
        src=sPumbukinForms; n=3;
    } else if (id == 197) {
        src=sTottepoForms; n=3;
    } else if (id == 323) {
        static const int f[]={323,326}; src=f; n=2; /* Shorty -> Great Ape */
    } else if (id == 324) {
        static const int f[]={324,327}; src=f; n=2; /* Scarface -> Great Ape */
    } else if (id == 13) {
        src=sKidGohanForms; n=2;
    } else if (id == 285) {
        src = sBabyForms; n = (int)(sizeof(sBabyForms) / sizeof(sBabyForms[0]));
    } else if (id == 269) {
        src = sRilldForms; n = (int)(sizeof(sRilldForms) / sizeof(sRilldForms[0]));
    } else if (id == 260) {
        src = sGomahForms; n = (int)(sizeof(sGomahForms) / sizeof(sGomahForms[0]));
    } else if (id == 257) {
        static const int f_kogu_257[]={257,515}; src=f_kogu_257; n=2;
    } else if (id >= MT_FIRST_ID && id <= MT_LAST_ID) {
        static const int f_goku[]={451,455,452,453,454,456};
        static const int f_veg[]={457,458,459,460,461};
        static const int f_pic[]={462};
        static const int f_uub[]={463,464,807}; /* round 145: + Kaioken Trascendido */
        static const int f_pan18[]={465,466};
        static const int f_pan16[]={467,468};
        static const int f_vid[]={469};
        static const int f_vegetto[]={470,471,472,473};
        static const int f_gohan[]={474,475,476,477};
        static const int f_bra[]={478,479,480};
        static const int f_mbra[]={481};
        static const int f_goten[]={482,483,562};
        static const int f_trunks[]={484,485,563};
        static const int f_gotenks[]={486,487,759,488}; /* round 157: + SSJ2 */
        static const int f_kri[]={489,557}, f_yam[]={490,558}, f_ten[]={491,559};
        static const int f_bar[]={492,493,494};
        static const int f_tap[]={495,496};
        static const int f_dai[]={497,498};
        static const int f_pveg[]={499,500,501,502};
        static const int f_nap[]={503};
        static const int f_rad[]={504,505};
        static const int f_kak[]={506,507,508,509};
        static const int f_tr12[]={510,511,813}; /* round 30d/e: + Ultra SSJ (every Traje) */
        static const int f_cell[]={512}, f_cjr[]={513};
        static const int f_kogu[]={514,515};
        static const int f_broly[]={516,517,518};
        static const int f_buu[]={519,520,521};
        static const int f_gast[]={522};
        switch (id) {
        case 451: src=f_goku; n=6; break; case 457: src=f_veg; n=5; break;
        case 462: src=f_pic; n=1; break;  case 463: src=f_uub; n=3; break;
        case 465: src=f_pan18; n=2; break;case 467: src=f_pan16; n=2; break;
        case 469: src=f_vid; n=1; break;  case 470: src=f_vegetto; n=4; break;
        case 474: src=f_gohan; n=4; break;case 478: src=f_bra; n=3; break;case 481: src=f_mbra; n=1; break;
        case 482: src=f_goten; n=3; break;case 484: src=f_trunks; n=3; break;
        case 486: src=f_gotenks; n=4; break;
        case 489: src=f_kri; n=2; break;  case 490: src=f_yam; n=2; break; case 491: src=f_ten; n=2; break;
        case 492: src=f_bar; n=3; break;  case 495: src=f_tap; n=2; break; case 497: src=f_dai; n=2; break;
        case 499: src=f_pveg; n=4; break; case 503: src=f_nap; n=1; break; case 504: src=f_rad; n=2; break;
        case 506: src=f_kak; n=4; break;  case 510: src=f_tr12; n=3; break;
        case 512: src=f_cell; n=1; break; case 513: src=f_cjr; n=1; break;
        case 516: src=f_broly; n=3; break;
        case 519: src=f_buu; n=3; break;  case 522: src=f_gast; n=1; break;
        }
    }
#include "r26_formlist.inc"
    else if (r135_card(id)) { /* round 135: the family of its card */
        static int r135_f[16]; /* round 137: 8 cut the last forms of 14 families; the select holds MS_FORMS (16) */
        for (n = 0; n < 16 && (i = r135_at(id, n)) >= 0; n++) r135_f[n] = i; /* round 138: in the order of their places */
        src = r135_f;
    }
    else if (id >= SX_FIRST_ID && id <= SX_LAST_ID) {
        static const int sx_gohan_fnf[] = { 529, 530, 531, 532 };
        static const int sx_copy_veg[]  = { 533, 534 };
        static const int sx_frost[]     = { 535, 536, 537, 538, 539 };
        static const int wi_paragus[]   = { 571, 572 };
        static const int wi_hilde[]     = { 576, 577 };
        switch (id) {
        case 529: src = sx_gohan_fnf; n = 4; break;
        case 533: src = sx_copy_veg;  n = 2; break;
        case 535: src = sx_frost;     n = 5; break;
        case 571: src = wi_paragus;   n = 2; break;
        case 576: src = wi_hilde;     n = 2; break;
        default: break;
        }
    } else if (id >= 330 && id <= 450 && Port_HasBeta25DLC()) {
        /* Complete Beta 2.5 Latino roster blocks matching the video order (never mixed into Beta 8 cells) */
        static const int b25_goku_z[]     = { 408, 397, 330 }; /* 396 Kaioken x3 belongs to Saiyan-saga Goku (0 -> 231) */
        static const int b25_goku_dbs[]   = { 418, 419, 420, 421, 332, 344, 363, 364 };
        static const int b25_goku_ui[]    = { 422, 377, 401 };
        static const int b25_vegeta_dbs[] = { 423, 346, 424, 348, 349, 366, 425 }; /* 425 UE: costume 6 only */
        static const int b25_trunks_dbs[] = { 445, 446, 549, 556, 550 };
        static const int b25_frieza_dbs[] = { 435, 436, 437, 438, 439, 350, 404 };
        static const int b25_black[]      = { 426, 355, 357 };
        static const int b25_zamasu[]     = { 359, 360, 417 };
        static const int b25_vegetto[]    = { 447, 448, 331, 598, 342, 430 };
        static const int b25_gogeta[]     = { 449, 450, 431, 432, 433, 384 };
        static const int b25_cabba[]      = { 351, 352, 551 };
        static const int b25_caulifla[]   = { 367, 368, 552 };
        static const int b25_kale[]       = { 369, 400, 370, 553 };
        static const int b25_kefla[]      = { 371, 372, 554 };
        static const int b25_toppo[]      = { 373, 374 };
        static const int b25_jiren[]      = { 427, 378 };
        static const int b25_angels[]     = { 429, 343, 413, 414 };
        static const int b25_broly_dbs[]  = { 379, 380, 381, 382 };
        static const int b25_gohan_sh[]   = { 440, 441, 442, 443, 411 };
        static const int b25_piccolo_sh[] = { 444, 406, 407, 609 }; /* 609: only via 444 costume 4 -> 407 costume 1 */
        static const int b25_cell_max[]   = { 410, 416 };
        static const int b25_moro[]       = { 389, 390, 391 };
        static const int b25_gas[]        = { 394, 403, 405 };
        static const int b25_cumber[]     = { 385, 386 };
        static const int b25_hearts[]     = { 415, 388, 387 };
        static const int b25_kaioshin[]   = { 337, 336 };
        static const int b25_apes[]       = { 345, 334, 339, 340, 341, 353, 361 };
        switch (id) {
        case 408: src = b25_goku_z;     n = 3; break;
        case 418: src = b25_goku_dbs;   n = 8; break;
        case 422: src = b25_goku_ui;    n = 3; break;
        case 423: src = b25_vegeta_dbs; n = 7; break;
        case 445: src = b25_trunks_dbs; n = 5; break;
        case 435: src = b25_frieza_dbs; n = 7; break;
        case 426: src = b25_black;      n = 3; break;
        case 359: src = b25_zamasu;     n = 3; break;
        case 447: src = b25_vegetto;    n = 6; break;
        case 449: src = b25_gogeta;     n = 6; break;
        case 351: src = b25_cabba;      n = 3; break;
        case 367: src = b25_caulifla;   n = 3; break;
        case 369: src = b25_kale;       n = 4; break;
        case 371: src = b25_kefla;      n = 3; break;
        case 373: src = b25_toppo;      n = 2; break;
        case 427: src = b25_jiren;      n = 2; break;
        case 429: src = b25_angels;     n = 4; break;
        case 379: src = b25_broly_dbs;  n = 4; break;
        case 440: src = b25_gohan_sh;   n = 5; break;
        case 444: src = b25_piccolo_sh; n = 4; break;
        case 410: src = b25_cell_max;   n = 2; break;
        case 389: src = b25_moro;       n = 3; break;
        case 394: src = b25_gas;        n = 3; break;
        case 385: src = b25_cumber;     n = 2; break;
        case 415: src = b25_hearts;     n = 3; break;
        case 337: src = b25_kaioshin;   n = 2; break;
        case 345: src = b25_apes;       n = 7; break;
        default: break;
        }
    }
    if (src == NULL || out == NULL || max <= 0) {
        return 0;
    }
    if (n > max) {
        n = max;
    }
    for (i = 0; i < n; i++) {
        out[i] = src[i];
    }
    return n;
}

/* The entry a transformation of `source` really loads: the split forms own their target costume, so the
   stock target ids (52/166/149/59/51) become the separated form entries. */
/* The form chains written into the live BtlParam of the split entries at model load. The stock
   blocks either share the base character's targets or have no upward slots at all, so the
   transformation input, the AI and the skill page all read the split entries from here. */
typedef struct B8FormParam {
    int id;
    int target[4];
} B8FormParam;

static const B8FormParam sFormParams[] = {
    /* Round 48 (roster audit): the SSJ ladders of Gokhan, Vegetto GT, both Gogettos, Gogeta, Vegetto and Goku Daima
       step down one form at a time (they only went back to base): the exhaustion collapse and the CPU step-down
       land in the form below, as Goku (Fin) does. */
    {323,{188,255,255,255}},{324,{180,255,255,255}},{326,{255,255,255,77}},{327,{255,255,255,173}},
    {190,{228,255,255,255}},{328,{255,255,255,71}},
    {62,{255,255,255,255}}, /* Hildegarn belongs to317, not Tapion. */
    {317,{139,255,255,255}},{139,{255,255,255,255}},
    {319,{130,255,255,255}},{266,{255,255,255,255}},
    {318,{29,32,31,122}},
    {312,{193,255,255,39}},{313,{255,255,255,39}},
    {314,{255,232,199,73}},{315,{255,255,199,73}},
    {309,{29,32,196,122}},{310,{29,31,196,122}},{311,{255,255,255,29}},{316,{255,255,255,12}},
    {161,{4,5,6,200}},{302,{5,6,200,3}},{303,{6,200,4,3}},{304,{200,5,4,3}},{305,{6,5,255,3}},
    /* Round 48 (logs: all 3 Vegeta Majin SSJ3 collapses landed in base, the CPU 'held' SSJ3 to 0 stamina for want of a
       lower step): SSJ3 now steps down to SSJ2 / SSJ and SSJ2 to SSJ, as Goku's do, on both Vegeta chains. */
    {170,{35,36,237,255}},{306,{36,237,255,34}},{307,{237,35,255,34}},{308,{36,35,255,34}},
    {620,{35,36,237,255}},{621,{36,237,255,34}},{622,{237,35,255,34}},{623,{36,35,255,34}}, /* Vegeta Majin (FormTarget maps to 620..623) */
    {95,{96,255,255,255}},{295,{255,255,255,255}},
    {97,{126,255,255,255}},{296,{127,255,255,97}},{297,{128,255,255,97}},
    {298,{96,255,255,97}},{299,{255,255,255,97}},
    {291,{255,255,255,255}},{292,{255,255,255,255}},{293,{255,255,255,255}},{294,{255,255,255,255}},
    {159,{160,17,18,255}},{160,{17,18,255,159}},
    {163,{18,255,255,159}},{281,{255,255,255,159}},
    {178,{42,43,255,255}},{282,{43,255,255,41}},{283,{255,255,255,41}},
    {182,{47,255,255,255}},{284,{255,255,255,46}},
    {269,{136,255,255,255}},{286,{153,255,255,135}},{290,{255,255,255,135}},
    {260,{142,143,255,255}},{287,{143,255,255,118}},{289,{255,255,255,118}},
    { 213, { 245, 255, 255, 255 } },
    { 245, { 255, 255, 255, 213 } },
    { 247, { 255, 255, 255, 255 } },
    { 214, { 216, 218, 219, 255 } },
    { 216, { 218, 219, 214, 255 } },
    {218,{219,214,216,255}},
    {219,{214,218,216,255}},
    { 215, { 220, 221, 222, 223 } },
    { 220, { 221, 222, 215, 255 } },
    {221,{222,223,220,215}}, /* GT SSJ2: right -> SSJ4, down -> base; retain up compatibility. */
    {222,{223,215,221,220}},
    {223,{215,222,221,255}},
    { 224, { 225, 226, 229, 230 } },
    { 225, { 226, 229, 230, 224 } },
    {226,{229,230,225,224}},
    {229,{230,226,225,224}},
    {230,{229,226,255,224}},
    { 234, { 235, 238, 239, 241 } },
    { 235, { 238, 239, 241, 234 } },
    {238,{239,241,235,234}},
    {239,{241,238,235,234}},
    {241,{239,238,255,234}},
    { 244, { 31, 32, 196, 29 } },
    { 51, { 52, 166, 149, 59 } },
    {59,{149,166,255,51}},
    {149,{59,166,52,51}}, /* Vegetto SSJ3 -> SSJ4, back to base */
    {172,{54,249,53,110}}, /* Gogeta SSJ3 -> SSJ4, back to base */
    /* Juan 2026-10-27: Gogeta could only reach SSJ4 from SSJ3: the family's other rows were never
       listed, so they kept the stock blocks with no upward slot. Every form lists 54 now, exactly the
       way the Gogetto family's rows all list 230; costs follow the same rule (top form = one blast). */
    { 110, {  53, 249, 172,  54 } },
    {  53, { 249, 172,  54, 110 } },
    {249,{172,54,53,110}},
    {54,{172,249,255,110}}  /* Gogeta SSJ4 -> back to base, like 59/230 */
};
#define B8_FORM_PARAM_COUNT ((int)(sizeof(sFormParams) / sizeof(sFormParams[0])))

typedef struct {int id;unsigned char seq[4],kind[4],obj[4];} B8TransformBits;
static const B8TransformBits sRound2TransformBits[]={
 {312,{0,0,0,1},{2,0,0,1},{255,255,255,255}},{313,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {314,{0,0,0,1},{0,2,2,1},{255,255,255,255}},{315,{0,0,0,1},{0,0,2,1},{255,255,255,255}},
 {309,{0,0,0,1},{0,2,2,1},{255,255,255,255}},
 {310,{0,0,0,1},{0,0,2,1},{255,255,255,255}},
 {311,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {316,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {161,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {170,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {302,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {303,{0,0,1,1},{2,2,1,1},{255,255,255,255}},
 {304,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {305,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {306,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {307,{0,1,0,1},{2,1,0,1},{255,255,255,255}}, /* round 48: slot1 steps down (the revert's sequence and kind) */
 {308,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {620,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {621,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {622,{0,1,0,1},{2,1,0,1},{255,255,255,255}},
 {623,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {159,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {160,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {163,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {281,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {178,{0,0,0,0},{2,2,0,0},{255,255,255,255}},
 {282,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {283,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {182,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {284,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {269,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {286,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {290,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {260,{0,0,0,0},{2,2,0,0},{255,255,255,255}},
 {287,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {289,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {213,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {245,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {224,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {225,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {226,{0,0,1,1},{2,2,1,1},{255,255,255,255}},
 {229,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {230,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {234,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {235,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {238,{0,0,1,1},{2,2,1,1},{255,255,255,255}},
 {239,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {241,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {214,{0,0,0,0},{2,2,2,1},{255,255,255,255}},
 {216,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
 {218,{0,1,1,0},{2,1,1,1},{255,255,255,255}},
 {219,{1,1,1,0},{1,1,1,1},{255,255,255,255}},
 {215,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {220,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
 {221,{0,0,1,1},{2,2,1,1},{255,255,255,255}},
 {222,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {223,{1,1,1,0},{1,1,1,1},{255,255,255,255}},
 {244,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {51,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {59,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 {149,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {172,{0,1,1,1},{2,1,1,1},{255,255,255,255}},
 {110,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {53,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {249,{0,0,1,1},{2,2,1,1},{255,255,255,255}},
 {54,{1,1,0,1},{1,1,0,1},{255,255,255,255}},
 /* Gogeta family (Juan 2026-10-27): the rows above give 110/53/249 their SSJ4 in the first free
    slot and 54 the back-to-base link, using the Gogetto family's own seq/kind convention. */
};
int Port_Beta8PatchFormParam(int chara, void *param) { if(Port_IsBeta25())return 0; /* Beta 8 only */
    unsigned char *p = (unsigned char *)param;
    int i, j;

    if (param == NULL) {
        return 0;
    }
    if(chara==146)for(j=0;j<4;j++)if(p[0x98+j]==147&&p[0x9c+j]<1)p[0x9c+j]=1;
    for (i = 0; i < B8_FORM_PARAM_COUNT; i++) {
        if (sFormParams[i].id != chara) {
            continue;
        }
        for (j = 0; j < 4; j++) {
            int t = sFormParams[i].target[j];

            p[0x98 + j] = (unsigned char)t;
            /* The top form (SSJ4) costs one blast gauge; the rest are free. */
            if(!(chara==161||chara==170||chara==163||chara==178||chara==182||chara>=260))
            p[0x9C + j] = (unsigned char)((t ==245 || t ==147 || t == 59 || t == 54 || t == 223 || t == 230 || t == 241 || t == 244) ? 1 : 0);
            { int k;for(k=0;k<(int)(sizeof(sRound2TransformBits)/sizeof(sRound2TransformBits[0]));k++)if(sRound2TransformBits[k].id==chara){
                p[0xA0+j]=sRound2TransformBits[k].seq[j];p[0xA4+j]=sRound2TransformBits[k].kind[j];p[0xA8+j]=sRound2TransformBits[k].obj[j];break;
            }}
        }
        if(chara==224||chara==234){p[0]=1;p[3]=5;p[0xAD]=0;}else p[3]=0;
        p[0xAC] = (unsigned char)((chara==59||chara==54||chara==230||chara==241||chara==244||chara==245||chara==247)?255:0);
        if((chara>=291&&chara<=299)||chara==95||chara==97){
            p[0xAC]=(chara>=291&&chara<=294)?255:0;
            for(j=0;j<4;j++){int t=sFormParams[i].target[j];p[0x9c+j]=(t!=255&&j!=3)?1:0;p[0xa0+j]=j==3?1:0;p[0xa4+j]=j==3?1:2;p[0xa8+j]=255;}
        }
        /* Native Gohan SSJ2/Goku SSJ3 lightning is flags0 bit4/8;
           retain item ability words and unrelated parameter flags. */
        {int form=0;switch(chara){case 224:case 234:form=1;break;case 225:case 235:form=2;break;
         case 226:case 238:form=4;break;case 229:case 237:case 239:case 230:case 241:case 244:form=8;break;}
         if(form)p[0]=(p[0]&0xf0)|form;}
        return 1;
    }
    return 0;
}

int Port_Beta8FormTarget(int source, int target) {
    if(Port_IsBeta25())return target;
    { int mtT = mt_form_target(source, target); if (mtT >= 0) return mtT; }
    { int sxT = sx_resolve(source, target); if (sxT >= 0) return sxT; }
    if((source==73||source==314||source==315)&&target==243)return 329;
    if(source==39||source==40||source==312||source==313){if(target==74)return 312;if(target==193)return 313;}
    if(source==73||source==176||source==199||source==314||source==315){if(target==165)return 314;if(target==232)return 315;}
    int i;
    if(source==29||source==309||source==310||source==318||source==244){if(target==31)return 309;if(target==32)return 310;}
    if(source==161||(source>=302&&source<=305)){
        if(target==3)return 161;if(target==4)return 302;if(target==5)return 303;if(target==6)return 304;if(target==200)return 305;
    }
    if(source==170||(source>=306&&source<=308)){
        if(target==34)return 170;if(target==35)return 306;if(target==36)return 307;if(target==237)return 308;
    }
    if(source>=620&&source<=623){ /* Vegeta Majin chain keeps its own identities */
        if(target==34)return 620;if(target==35)return 621;if(target==36)return 622;if(target==237)return 623;
    }

    for (i = 0; i < B8_FORM_TARGET_COUNT; i++) {
        if (sFormTargets[i].source == source && sFormTargets[i].target == target) {
            return sFormTargets[i].mapped;
        }
    }
    return target;
}

/* A stock SSJ3 with no upward slot (149 Vegetto / 172 Gogeta, costume 1) gets its SSJ4 on the first
   free slot, so the transformation input reaches it. */
int Port_Beta8FormSlotTarget(int source, int slot, int target) { if(Port_IsBeta25())return target; /* Beta 8 only */
    if (target == 0xFF) {
        if (source == 149 && slot == 0) {
            return 59;
        }
        if (source == 172 && slot == 0) {
            return 54;
        }
    }
    return Port_Beta8FormTarget(source, target);
}

/* Fusion identity of an alias fighter: Vegeta Majin 620..623 fuses exactly as Vegeta Fin 34/35/36/237
   (same recipes, partners, results and clock). Other ids are their own fusion identity. */
int Port_Beta8FusionStockId(int chara) {
    if (Port_IsBeta25()) return chara;
    if (chara == 620) return 34;
    if (chara == 621) return 35;
    if (chara == 622) return 36;
    if (chara == 623) return 237;
    return chara;
}
/* The alias fighter that answers to stock recipe partner id `stock` (the u8 partner lists cannot hold
   ids above 255): 34/35/36/237 -> Vegeta Majin 620..623, else -1. */
int Port_Beta8FusionPartnerAlias(int stock) {
    if (Port_IsBeta25()) return -1;
    if (stock == 34) return 620;
    if (stock == 35) return 621;
    if (stock == 36) return 622;
    if (stock == 237) return 623;
    return -1;
}

/* The entry a fusion really produces. Gokhan is the Goku (Fin) costume 3 + Gohan recipe and Vegetto GT
   the GT base pair; every other result keeps its stock id. `scost`/`pcost` are the UI costume indexes. */
int Port_Beta8FusionPartnerMatches(int source, int candidate) {
    if (source == 482 || source == 483 || source == 562) return candidate == 484 || candidate == 485 || candidate == 563;
    if (source == 484 || source == 485 || source == 563) return candidate == 482 || candidate == 483 || candidate == 562;
    if (source == 81 || source == 243) return candidate == 74 || candidate == 193;
    if (source == 74 || source == 193) return candidate == 81 || candidate == 243;
    if (source == 46 || source == 47 || source == 565) return candidate == 44 || candidate == 45 || candidate == 566;
    if (source == 44 || source == 45 || source == 566) return candidate == 46 || candidate == 47 || candidate == 565;
    if (b25_is_goku_dbs(source)) return b25_is_vegeta_dbs(candidate);
    if (b25_is_vegeta_dbs(source)) return b25_is_goku_dbs(candidate);
    if (source >= 451 && source <= 456) return candidate >= 457 && candidate <= 461;
    if (source >= 457 && source <= 461) return candidate >= 451 && candidate <= 456;
    if (source == 367 || source == 368 || source == 552) return candidate == 369 || candidate == 370 || candidate == 400 || candidate == 553;
    if (source == 369 || source == 370 || source == 400 || source == 553) return candidate == 367 || candidate == 368 || candidate == 552;
    if (source == 359) return candidate == 426 || candidate == 355 || candidate == 357;
    if (source == 426 || source == 355 || source == 357) return candidate == 359;
    if (source == 9) return candidate == 733; /* round 142: Goku (GT) SSJ3 + Vegeta (GT) SSJ3 */
    if (source == 733) return candidate == 9;
    if (source == 10 || source == 233) return candidate == 749; /* the SSJ4 pair with his Full Power */
    if (source == 749) return candidate == 10 || candidate == 233;
    if (source == 578) return candidate == 579;
    if (source == 579) return candidate == 578;
    return 0;
}

#include "mod_r135_fusion.h"
int Port_R135Fusion(int source, int scost, int partner, int pcost, int seq, int *outfit) {
    extern const char *Port_CharaName(int);
    int o = 0, r, i, n;
    const char *suf, *nm;
    if (Port_IsBeta25()) return -1;
    r = r135_fu_pair(source, scost, partner, pcost, seq, &o);
    if (r < 0) return -1;
    if (outfit) *outfit = o;
    if (r135_card(source) && r135_card(source)->tier > 0) { /* in the same form, when the fusion has it */
        n = (int)strlen(Port_CharaName(r135_card(source)->owner)); suf = Port_CharaName(source);
        if ((int)strlen(suf) > n) for (suf += n, n = (int)strlen(Port_CharaName(r)), i = r + 1; r135_card(i) && r135_card(i)->owner == r; i++) {
            nm = Port_CharaName(i);
            if ((int)strlen(nm) > n && !strcmp(nm + n, suf) && r135_outfit(i, o)) return i;
        }
    }
    return r;
}
/* Round 185: the guests of other stories join each other's attacks. */
int Port_ComboGuest(int chara) {
    const R135Card *k;
    if (Port_IsBeta25()) return 0;
    if (chara >= 825 && chara <= 827) return 1;
    k = r135_card(chara);
    return k && (k->owner == R135_ID_GUEST_CAPE || chara == 1254);
}
/* For the skill list of a new fighter: the results (partners 0) or the partners (1) of its recipe with this sequence. */
const char *Port_R135FusionText(int chara, int costume, int seq, int partners) {
    extern const char *Port_CharaName(int);
    static const char *const ro[] = {"Goku (Medio)", "Goku (Fin)", "Trunks (Ni\xC3\xB1o)", "Trunks (U.16/18)", "Supremo Kaiosama"};
    static char b[2][200]; char *t = b[partners != 0];
    int i; size_t at = 0;
    t[0] = 0;
    for (i = 0; r135_card(chara) && i < R135_FUSIONS; i++) {
        const R135Fusion *f = &kR135Fusions[i];
        int other = r135_fu_is(chara, costume, f->a, f->ta) ? f->b : r135_fu_is(chara, costume, f->b, f->tb) ? f->a : 0;
        const char *n;
        if (other == 0 || f->seq != seq) continue;
        n = !partners ? Port_CharaName(f->id) : other > 0 ? Port_CharaName(other) : ro[-1 - other];
        if (strstr(t, n)) continue;
        at += (size_t)snprintf(t + at, sizeof(b[0]) - at, "%s%s", at ? " / " : "", n);
        if (at >= sizeof(b[0]) - 1) break;
    }
    return t;
}
/* Their recipes in the parameters: a new fighter has only these; one of the roster, in a slot it does not use. */
void Port_R135FusionParam(int chara, int costume, unsigned char *p) {
    int has, seq, j, k;
    if (Port_IsBeta25()) return;
    if (r135_card(chara)) for (j = 0; j < 3; j++) { p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255; }
    has = r135_fu_has(chara, costume);
    for (seq = 2; seq >= 1; seq--) if (has & seq) {
        for (j = 0; j < 3; j++) if (p[0xB4+j] != 255 && p[0xB1+j] == seq) break;
        if (j < 3) continue; /* a recipe with that sequence: the new partner uses it */
        for (j = 0; j < 3; j++) if (p[0xB4+j] == 255) break;
        if (j == 3) continue;
        p[0xB4+j]=R135_FU_TOKEN;p[0xAE + j]=3;p[0xB1+j]=(unsigned char)seq;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;
    }
}
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result) {
    if(Port_IsBeta25())return result;
    if(((Port_Beta8FusionStockId(source)==34&&partner==17)||(source==17&&Port_Beta8FusionStockId(partner)==34))&&result==SX_R(616))return 616; /* Vegehan (Vegeta Fin 34 or Vegeta Majin 620) */
    if(((source==159&&partner==39)||(source==39&&partner==159))&&result==SX_R(618))return 618; /* Gohanks */
    if (((source == 482 || source == 483 || source == 562) && (partner == 484 || partner == 485 || partner == 563)) ||
        ((source == 484 || source == 485 || source == 563) && (partner == 482 || partner == 483 || partner == 562)) ||
        ((source == 81 || source == 243) && (partner == 74 || partner == 193)) ||
        ((source == 74 || source == 193) && (partner == 81 || partner == 243))) {
        /* Result tokens: stock Gotenks ids (48/49/50), MT_R(486..488) from the Multiverse recipes (482..485)
           and the raw 250..252 tokens of the Super Expansion SSJ2 entries (562/563). */
        if (result == 759 || result == 226) /* round 157: only two Super Saiyajin 2 make one */
            return (source == 562 || source == 563) && (partner == 562 || partner == 563) ? 759 : 487;
        if (result == 487 || result == 49 || result == MT_R(487) || result == 251) return 487;
        if (result == 488 || result == 50 || result == MT_R(488) || result == 252) return 488;
        return 486;
    }
    if ((b25_is_goku_dbs(source) && b25_is_vegeta_dbs(partner)) ||
        (b25_is_vegeta_dbs(source) && b25_is_goku_dbs(partner))) {
        if (result == 51) return 447;
        if (result == 110) return 449;
    }
    if (((source == 367 || source == 368 || source == 552) && (partner == 369 || partner == 370 || partner == 400 || partner == 553)) ||
        ((partner == 367 || partner == 368 || partner == 552) && (source == 369 || source == 370 || source == 400 || source == 553))) {
        if (result == 206 || result == 371) return 371;
    }
    if ((source == 359 && (partner == 426 || partner == 355 || partner == 357)) ||
        (partner == 359 && (source == 426 || source == 355 || source == 357))) {
        if (result == 195 || result == 360) return 360;
    }
    if (((source == 578 && partner == 579) || (source == 579 && partner == 578)) && result == SX_R(580)) return 580; /* Abo + Kado -> Aka */
    if (((source==3 && partner==23)||(source==23 && partner==3)) && result==51) return 247;
    (void)scost;
    (void)pcost;
    if (((source == 52 && partner == 53) || (source == 53 && partner == 52))) {
        /* Fusion of fusions: the two SSJ1 results are the Gogetto SSJ1 entries, not the base cells. */
        if (result == 54) {
            return 225;
        }
        if (result == 59) {
            return 235;
        }
    }
    if (result == 51) {
        if ((source == 3 && partner == 21) || (source == 21 && partner == 3)) {
            return 214;
        }
    }
    return result;
}


int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity){ if(Port_IsBeta25())return count; /* Beta 8 only */
 int n=count;B8ExploradorFormsRule(chara,forms,&n,capacity);
 if(chara==257&&n<capacity){int k,have=0;for(k=0;k<n;k++)if(forms[k]==515){have=1;break;}if(!have)forms[n++]=515;}
 if(chara==112&&n<capacity){int k,have=0;for(k=0;k<n;k++)if(forms[k]==555){have=1;break;}if(!have)forms[n++]=555;}
 /* round 49d: Vegeta (Fin) cell: the Principe de la Destruccion (736, Traje 5 only) between SSJ2 (36) and SSJ3 (237) */
 if(chara==34&&n<capacity){int k,at=n,have=0;for(k=0;k<n;k++){if(forms[k]==736)have=1;if(forms[k]==36)at=k+1;}
  if(!have){for(k=n;k>at;k--)forms[k]=forms[k-1];forms[at]=736;n++;}}
 /* round 142: Vegeta (GT) cell: his SSJ3 (733, Trajes 4 to 6) between SSJ2 (236) and SSJ4 (38) */
 if(chara==122&&n<capacity){int k,at=n,have=0;for(k=0;k<n;k++){if(forms[k]==733)have=1;if(forms[k]==236)at=k+1;}
  if(!have){for(k=n;k>at;k--)forms[k]=forms[k-1];forms[at]=733;n++;}
  for(k=0;k<n;k++)if(forms[k]==749)break;if(k==n&&n<capacity)forms[n++]=749;} /* the SSJ4 Full Power, last */
 /* Beta 2.5 fighters live in their own separate blocks in the modern roster, never mixed into Beta 8 cells. */
 return n;
}
extern void Port_TextPatch(void *section,int line,const char *name);
/* One spelling/number convention across native menus, modern select, HUD and skill lists. */
const char *Port_Beta8DragonName(int chara){
 switch(chara){
 case 146:return "Syn Shenron (1-star)";
 case 147:return "Omega Shenron (1-star)";
 case 261:return "Haze Shenron (2-star)";
 case 76:return "Eis Shenron (3-star)";
 case 145:return "Neo Shenron (4-star)";
 case 275:return "Rage Shenron (5-star)";
 case 213:return "Oceanus Shenron (6-star)";
 case 245:return "Oceanus Shenron (6-star) Dragon";
 case 276:return "Naturon Shenron (7-star)";
 default:return NULL;
 }
}
void Port_Beta8PatchDragonNames(void*section){
 static const int ids[]={146,147,261,76,145,275,213,245,276};unsigned i;if(!section)return;
 for(i=0;i<sizeof(ids)/sizeof(ids[0]);i++)Port_TextPatch(section,ids[i],Port_Beta8DragonName(ids[i]));
}
void Port_Beta8PatchPowerText(void *section){
 if(Port_IsBeta25())return;
 unsigned i;if(!section)return;for(i=0;i<sizeof(b8PowerTextCandidate)/sizeof(b8PowerTextCandidate[0]);i++)
 Port_TextPatch(section,b8PowerTextCandidate[i].chara,b8PowerTextCandidate[i].text);
}
typedef struct {int id;int row[4];} B8MemberStats;
static const B8MemberStats sRound2Stats[]={
 {269,{150000,80000,100000,5}},{286,{150000,80000,100000,6}},{290,{150000,80000,100000,6}}, /* Rild source135/136/153 gauges, not appended default40K. */
 {326,{60000,100000,100000,5}},{327,{60000,100000,100000,5}},{323,{60000,100000,100000,5}},{324,{60000,100000,100000,5}},
 {261,{400000,100000,100000,6}},
 {275,{400000,100000,100000,6}},
 {276,{400000,100000,100000,6}},
 {213,{225000,100000,100000,6}},
 {245,{450000,100000,100000,6}},
 {224,{250000,100000,100000,6}},
 {225,{450000,100000,100000,7}},
 {226,{450000,100000,100000,7}},
 {229,{450000,100000,100000,7}},
 {230,{450000,100000,100000,8}},
 {234,{350000,100000,100000,6}},
 {235,{450000,100000,100000,7}},
 {238,{450000,100000,100000,7}},
 {239,{450000,100000,100000,7}},
 {241,{450000,100000,100000,8}},
 {214,{350000,100000,100000,6}},
 {215,{350000,100000,100000,6}},
 {216,{450000,100000,100000,7}},
 {218,{450000,100000,100000,7}},
 {219,{450000,100000,100000,6}},
 {220,{450000,100000,100000,7}},
 {221,{450000,100000,100000,7}},
 {222,{450000,100000,100000,6}},
 {223,{450000,100000,100000,6}},
 {244,{80000,60000,100000,6}},
 {166,{500000,100000,100000,7}}, /* Vegetto SSJ2 */
 {169,{420000,100000,100000,7}}, /* Gran Mono Ozaru Dorado */
 {171,{240000,90000,100000,6}},  /* Kibitoshin */
 {172,{500000,100000,100000,7}}, /* Gogeta SSJ3 */
 {194,{600000,100000,100000,7}}, /* Xicor */
 {199,{420000,100000,100000,7}}, /* Bardock SSJ4 */
 {200,{420000,100000,100000,7}}, /* Goku Fin SSJ4 */
 {201,{550000,100000,100000,7}}, /* Super 17 Full Power */
 {202,{420000,100000,100000,7}}, /* Vegeta Fin SSJ4 */
 {217,{550000,100000,100000,7}}, /* Broly SSJ4 */
 {227,{380000,100000,100000,7}}, /* Majuub */
 {233,{500000,100000,100000,7}}, /* Goku GT SSJ4 Full Power */
 {237,{300000,100000,100000,7}}, /* Vegeta Fin SSJ3 */
 {247,{280000,100000,100000,6}}, /* Gokoro */
 {248,{350000,100000,100000,7}}, /* Broly SSJ3 */
 {249,{420000,100000,100000,7}}, /* Gogeta SSJ2 */
 {250,{420000,100000,100000,7}}, /* Gohan SSJ4 */
 {291,{320000,100000,100000,7}}, /* Super Buu Multiverse */
 {292,{360000,100000,100000,7}}, /* Buu Vegeta Absorbed */
 {293,{400000,100000,100000,7}}, /* Buu Goku Absorbed */
 {294,{500000,100000,100000,7}}, /* Buu Full Power */
 {295,{220000,90000,100000,6}},  /* Mecha Freezer mejorada */
 {296,{180000,80000,100000,6}},  /* King Cold 2a */
 {297,{220000,90000,100000,6}},  /* King Cold 3a */
 {298,{280000,100000,100000,7}}, /* King Cold Final */
 {299,{320000,100000,100000,7}}, /* King Cold Gigante */
 {302,{160000,80000,100000,6}},  /* Goku Daima SSJ */
 {303,{200000,90000,100000,6}},  /* Goku Daima SSJ2 */
 {304,{280000,100000,100000,7}}, /* Goku Daima SSJ3 */
 {305,{380000,100000,100000,7}}, /* Goku Daima SSJ4 */
 {306,{160000,80000,100000,6}},  /* Vegeta Daima SSJ */
 {620,{130000,80000,100000,6}},  /* Vegeta Majin (100M, above Vegeta Fin 34 120000) */
 {621,{190000,80000,100000,6}},  /* Vegeta Majin SSJ (5.000M) */
 {622,{240000,100000,100000,7}}, /* Vegeta Majin SSJ2 (10.000M, above Vegeta Fin SSJ2 36 220000) */
 {623,{300000,100000,100000,7}}, /* Vegeta Majin SSJ3 (= Vegeta Fin SSJ3 237) */
 {307,{200000,90000,100000,6}},  /* Vegeta Daima SSJ2 */
 {308,{280000,100000,100000,7}}, /* Vegeta Daima SSJ3 */
 {309,{140000,80000,100000,5}},  /* Vegeta Explorador SSJ */
 {310,{260000,100000,100000,6}}, /* Vegeta Explorador SSJ3 */
 {312,{200000,90000,100000,6}},  /* Trunks Espada SSJ2 */
 {313,{280000,100000,100000,7}}, /* Trunks Espada SSJ3 */
 {314,{140000,80000,100000,5}},  /* Bardock SSJ */
 {315,{260000,100000,100000,6}}, /* Bardock SSJ3 */
 {316,{140000,80000,100000,5}},  /* Vegeta Inicio SSJ */
 {317,{260000,90000,100000,6}},  /* Hildegarn 1a forma */
 {318,{340000,100000,100000,7}}, /* Vegeta Explorador Gran Mono Dorado */
 {321,{260000,90000,100000,6}},  /* Androide 17 GT Tierra */
 {322,{280000,100000,100000,6}}, /* Androide 17 GT Infierno */
 {329,{400000,100000,100000,7}}, /* Bardock Super Saiyajin Dios */
 /* Round 8 stats review (forms no weaker than their base; DLC rows that kept the Beta 8 default 3-4 bars) */
 {173,{120000,80000,100000,7}},  /* B1 Super Garlic Jr.[3] (= 119) */
 {325,{40000,40000,100000,4}},   /* Cacao keeps its old row (its donor row is 173) */
 {191,{60000,40000,100000,4}},   /* B2 Maestro Roshi Maximo Poder (ki 0 -> Kamehameha) */
 {356,{60000,40000,100000,4}},   /* B2 Maestro Roshi Maximo Poder (Beta 2.5 copy) */
 {188,{90000,50000,100000,4}},   /* B3 Gran Mono Raditz */
 {175,{100000,60000,100000,4}},  /* B4 Gran Mono Nappa */
 {174,{90000,50000,100000,4}},   /* B5 Gran Mono Fasha */
 {228,{90000,50000,100000,5}},   /* B6 Gran Mono Rey Vegeta */
 {196,{100000,60000,100000,5}},  /* B7 Gran Mono Turles */
 {195,{70000,50000,100000,4}},   /* B8 Pumbukin */
 {197,{80000,60000,100000,4}},   /* B8 Tottepo */
 {190,{70000,50000,100000,4}},   /* B9 Toma */
 {328,{90000,50000,100000,4}},   /* B9 Toma Great Ape */
 {211,{100000,60000,100000,5}},  /* B10 Zarbon Post-Transformacion */
 {231,{70000,50000,100000,5}},   /* B11 Goku Kaioken X3 */
 {232,{110000,70000,100000,5}},  /* B12 Goku Kaioken X20 */
 {165,{150000,80000,100000,6}},  /* B13 Goku SSJ Falso */
 {330,{150000,80000,100000,6}},  /* B13 Goku SSJ Falso (Beta 2.5 copy) */
 {284,{150000,80000,100000,5}},  /* B14 Gohan nino SSJ */
 {113,{260000,90000,100000,6}},  /* B15 Majin Buu (Pura Maldad) */
 {319,{220000,90000,100000,6}},  /* B16 Luud */
 {266,{260000,100000,100000,7}}, /* B16 Luud (Poder completo) */
 {331,{1050000,100000,100000,7}},/* B18 Vegetto SSJ2 (Super chain) */
 {408,{120000,60000,100000,4}},  /* B20/D5 Goku (Medio Peliculas Z) HP = cell 20 */
 {397,{120000,70000,100000,5}},  /* B20 its Kaioken x20 (Beta 2.5 copy of 232): not below the 408 base after the HP alignment */
 {171,{240000,90000,100000,7}},  /* B21 Kibitoshin blast 7 (>= Supremo Kaiosama) */
 {352,{150000,80000,100000,6}},  /* B21 Cabba SSJ blast 6 */
 {8,{180000,80000,100000,6}},    /* B22 Goku GT SSJ ki */
 {236,{350000,100000,100000,6}}, /* B22 Vegeta GT SSJ2 ki */
 {193,{150000,80000,100000,6}},  /* B22 Trunks GT SSJ ki */
 {163,{40000,90000,100000,6}},   /* B22 Future Gohan SSJ2 ki (hp is costume-overridden) */
 {281,{40000,100000,100000,6}},  /* B22 Future Gohan SSJ3 ki */
 {64,{250000,90000,100000,6}},   /* D9 Uub ki */
 {252,{140000,80000,100000,6}},  /* C Android 14 */
 {253,{140000,80000,100000,6}},  /* C Android 15 */
 {267,{180000,80000,100000,6}},  /* C Bio Broly */
 {265,{130000,80000,100000,6}},  /* C Bido */
 {254,{130000,80000,100000,6}},  /* C Bujin */
 {270,{240000,90000,100000,6}},  /* C South Kai */
 {184,{230000,90000,100000,6}},  /* C Grand Kaioshin */
 {262,{130000,70000,100000,5}},  /* C Yakon */
 {179,{130000,70000,100000,5}},  /* C Minotia */
 {181,{160000,80000,100000,6}},  /* C Uub (end of Z) */
 {186,{120000,60000,100000,5}},  /* C Pan */
 {257,{200000,90000,100000,6}},  /* C Kogu */
 {264,{160000,80000,100000,6}},  /* C Redict */
 {258,{200000,90000,100000,6}},  /* C Super Sigma */
 {285,{100000,70000,100000,5}},  /* C Baby (1st stage) */
 {255,{140000,80000,100000,6}},  /* C Baby */
 {272,{350000,100000,100000,6}}, /* C Baby Goku */
 {161,{130000,80000,100000,6}},  /* C Daima Goku */
 {170,{130000,80000,100000,6}},  /* C Daima Vegeta */
 {177,{120000,70000,100000,5}},  /* C Glorio */
 {260,{240000,90000,100000,6}},  /* C Gomah */
 {287,{380000,100000,100000,7}}, /* C Super Gomah */
 {289,{420000,100000,100000,7}}, /* C/E Super Gomah (giant) */
 {256,{200000,90000,100000,6}},  /* C Majin Kuu */
 {259,{240000,90000,100000,6}},  /* C Majin Duu */
 {271,{240000,90000,100000,6}},  /* C Tamagami 1 */
 {185,{225000,90000,100000,6}},  /* C Tamagami 2 */
 {278,{220000,90000,100000,6}},  /* C Tamagami 3 */
 {178,{160000,80000,100000,6}},  /* C Shallot */
 {282,{220000,90000,100000,6}},  /* C Shallot SSJ */
 {283,{320000,100000,100000,7}}, /* C Shallot SSJ3 */
 {268,{150000,80000,100000,6}},  /* C Towa */
 {273,{350000,100000,100000,7}}, /* C Mira */
 {274,{450000,100000,100000,7}}, /* C Cellbuzer */
 {361,{100000,60000,100000,5}},  /* C Gran Mono Turles (Beta 2.5 copy) */
};
int Port_Beta8UsesMemberStats(int chara){ if(Port_IsBeta25())return 0; /* Beta 8 only */if(mt_find(chara)!=NULL||sx_find(chara)!=NULL)return 1;unsigned i;for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id==chara)return 1;return 0;}
void Port_Beta8ApplyMemberStats(void *rows,int count){ if(Port_IsBeta25())return; /* Beta 8 only */
 unsigned i;if(!rows||count<0||count>4096)return;
 for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id<count)
 memcpy((unsigned char*)rows+sRound2Stats[i].id*16,sRound2Stats[i].row,16);
}
/* Round 135: the fighters that came from Beta 2.5 with a blue aura say type 0, which is gold in this game (blue is 7). */
int Port_AuraKind(int chara,int kind){
 if(kind!=0||Port_IsBeta25())return kind;
 switch(r135_twin(chara)){
 case 344:case 349:case 364:case 365:case 366:case 384:case 430:case 534: /* Blue */
 case 377:case 391:case 401:case 413:case 808: /* Ultra Instinct, Merus */
  return 7;
 default:return kind;}
}
int Port_Beta8EffectTier(int chara){
 chara=r135_twin(chara); /* round 135 */
 if(Port_IsBeta25())return 0;
 if(chara==164||chara==60||chara==229||chara==239||chara==230||chara==241||chara==244)return 2;
 switch(chara){case 225:case 226:case 235:case 238:return 1;default:return 0;}
}
float Port_Beta8AuraMultiplier(int chara){int tier=Port_Beta8EffectTier(chara);return chara==60||chara==164||chara==230||chara==241||chara==244?1.50f:tier==2?1.35f:tier==1?1.20f:1.0f;}
/* Logical identity is needed for244: its model otherwise identifies as its stock alias. */
static int sSsj4Logical[12];
static unsigned sSsj4TraceCount;
int Port_Beta8Ssj4Object(int obj){ if(Port_IsBeta25())return 0; /* Beta 8 only */return obj>=0&&obj<12?sSsj4Logical[obj]:0;}
void Port_Beta8Ssj4Load(int obj,int chara,void*param){ if(Port_IsBeta25())return; /* Beta 8 only */
 unsigned char*p=(unsigned char*)param;int before;FILE*f;
 if(obj<0||obj>=12)return;sSsj4Logical[obj]=(chara==230||chara==241||chara==244)?chara:0;
 if(!sSsj4Logical[obj]||!p)return;before=p[0]|(p[1]<<8);p[0]=(p[0]&0xf0)|8;
 if(sSsj4TraceCount++<128){f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-bind object=%d logical=%d flags_before=%04x flags_after=%04x\n",obj,chara,before,p[0]|(p[1]<<8));fclose(f);}}
}
void Port_Beta8Ssj4TraceAura(int obj,int flags){ if(Port_IsBeta25())return; /* Beta 8 only */
 static int last[12],logical[12];int c=Port_Beta8Ssj4Object(obj);FILE*f;
 if(!c||sSsj4TraceCount>=128)return;if(last[obj]==flags&&logical[obj]==c)return;last[obj]=flags;logical[obj]=c;sSsj4TraceCount++;
 f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-aura object=%d logical=%d actual_flags=%04x enable_requested=%d\n",obj,c,flags,(flags&12)!=0);fclose(f);}
}
static struct {int obj,chara;float amount;} sRound3Charge[12];
void Port_Beta8ChargeReset(void){memset(sRound3Charge,0,sizeof(sRound3Charge));memset(sSsj4Logical,0,sizeof(sSsj4Logical));}
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging){
 extern int Port_NetActive(void),BattleReplay_IsActive(void);float *v;
 if(player<0||player>=12)return 0;
 if(Port_NetActive()||BattleReplay_IsActive()||(!Port_Beta8EffectTier(chara)&&chara!=224&&chara!=234)){sRound3Charge[player].amount=0;return 0;}
 if(sRound3Charge[player].obj!=obj||sRound3Charge[player].chara!=chara)sRound3Charge[player].amount=0;
 sRound3Charge[player].obj=obj;sRound3Charge[player].chara=chara;v=&sRound3Charge[player].amount;
 *v+=charging?.12f:-.18f;if(*v<0)*v=0;if(*v>1)*v=1;return *v;
}
float Port_Beta8ChargeScale(int obj){int i;for(i=0;i<12;i++)if(sRound3Charge[i].obj==obj&&sRound3Charge[i].amount>0){
 int c=sRound3Charge[i].chara;float add=Port_Beta8EffectTier(c)==2?.9f:Port_Beta8EffectTier(c)==1?.7f:.5f;
 return 1+sRound3Charge[i].amount*add;}return 1;}


/* Optional, bounded text-only evidence. Never invalidates textures or expressions. */
static unsigned sB8TraceEpoch,sB8TraceBinds;
static const char*b8_trace_path(void){static const char*path=(const char*)-1;const char*p=__atomic_load_n(&path,__ATOMIC_ACQUIRE);if(p==(const char*)-1){p=getenv("BT3_ROUND3_TRACE");__atomic_store_n(&path,p,__ATOMIC_RELEASE);}return p&&p[0]?p:NULL;}
static unsigned b8_trace_hash(const unsigned char*p,unsigned n){unsigned h=2166136261u,i;for(i=0;i<n;i++)h=(h^p[i])*16777619u;return h;}
void Port_Beta8TraceBind(int fileId,const void*buffer,int size,const void*eyes){
 const char*path=b8_trace_path();const unsigned*w=(const unsigned*)buffer;unsigned a,b,c,h12=0,h13=0,e;FILE*f;
 if(!path||!buffer||size<64||sB8TraceBinds>=64)return;
 a=w[12]&~3u;b=w[13]&~3u;c=w[14]&~3u;
 if(a<=b&&b<=c&&c<=(unsigned)size){h12=b8_trace_hash((const unsigned char*)buffer+a,b-a);h13=b8_trace_hash((const unsigned char*)buffer+b,c-b);}
 e=__atomic_add_fetch(&sB8TraceEpoch,1,__ATOMIC_RELEASE);sB8TraceBinds++;
 f=fopen(path,"ab");if(!f)return;
 fprintf(f,"bind epoch=%u file=%d bytes=%d entry12=%u:%u hash=%08x entry13=%u:%u hash=%08x eyes_current=%d\n",e,fileId,size,a,b,h12,b,c,h13,eyes==(const unsigned char*)buffer+b);fclose(f);
}
unsigned Port_Beta8TraceEpoch(void){return b8_trace_path()?__atomic_load_n(&sB8TraceEpoch,__ATOMIC_ACQUIRE):0;}
void Port_Beta8TraceTexture(unsigned epoch,unsigned long long tex0,unsigned gen,const void*pixels,unsigned bytes,int hit){
 static unsigned lastEpoch,count,total;static unsigned long long keys[64];const char*path=b8_trace_path();unsigned long long key=tex0^((unsigned long long)gen<<27)^((unsigned long long)hit<<63);unsigned i,h=0;FILE*f;
 if(!path||!epoch||total>=512)return;if(lastEpoch!=epoch){lastEpoch=epoch;count=0;}
 for(i=0;i<count;i++)if(keys[i]==key)return;if(count>=64)return;keys[count++]=key;total++;
 if(pixels&&bytes<=4*1024*1024)h=b8_trace_hash((const unsigned char*)pixels,bytes);
 f=fopen(path,"ab");if(!f)return;fprintf(f,"texture epoch=%u tex0=%016llx generation=%08x cache_hit=%d decoded_bytes=%u rgba_hash=%08x\n",epoch,tex0,gen,hit,bytes,h);fclose(f);
}

int Port_Beta8CostumeFormTarget(int source,int costume,int target){
 { int mtT = mt_form_target(source, target); if (mtT >= 0) return mtT; }
 if(source>=529&&source<=531&&costume==0&&(target==SX_R(531)||target==SX_R(532)||target==531||target==532))return 255;
 if(source>=529&&source<=531&&costume==1&&(target==SX_R(532)||target==532))return 255;
 if(source>=535&&source<=538&&costume==0&&(target==SX_R(539)||target==539))return 255;
 if(source==112&&costume!=3&&(target==SX_R(555)||target==555))return 255;
 if(source==112&&costume==3&&target!=SX_R(555)&&target!=555)return 255;
 if((source==445||source==446||source==549||source==556)&&costume>=4&&(target==SX_R(550)||target==550))return 255;
 if((source==445||source==446)&&(target==354||target==358||target==189||target==193))return 255;
 /* Nappa's Great Ape (175) shares its number with the SX_R(569) Nappa SSJ token; only costume 5 (index) authors
    the SSJ token, every other costume keeps the Great Ape. */
 if (source == 80 && target == 175 && costume != 5) return 175;
 { int sxT = sx_resolve(source, target); if (sxT >= 0) return sxT; }
 if (source == 73 && costume == 1 && (target == 199 || target == 314 || target == 315)) return 255;
 if(source>=330&&source<=450){
  int k;
  if(target<0||target==255)return target;
  /* Round 62 (log: Goku (Medio Peliculas Z) Traje 4 -> Kaioken x100 -> SSJ Falso, through the CPU's ordinary
     transform): only Traje 2 has the SSJ Falso; the form-list rule (round 39/49) never reached the form table. */
  if((source==408||source==397)&&costume!=1&&(target==165||target==330))return 255;
  /* Color 2 y 7 (costume 1 y 6) de Goku Super, Vegeta Super & Gohan DBS stops before top form */
  if((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(source)&&target==198)return 255;
  if((costume==1||costume==2)&&b25_is_vegeta_dbs(source)&&target==201)return 255;
  if(costume<6&&b25_is_goku_dbs(source)&&target==199)return 255;
  if(b25_is_vegeta_dbs(source)&&(target==200||target==182))return 255;
  if(costume==1&&source>=440&&source<=443&&target==246)return 255;
  if(source==352&&costume!=1&&target==551)return 255;
  if(source==368&&costume!=1&&target==552)return 255;
  if((source==400||source==370)&&costume!=1&&target==553)return 255;
  if(source==372&&costume!=1&&target==554)return 255;
  if(source==444&&costume==1&&(target==241||target==242||target==406||target==407))return 255;
  if(source==360&&(costume==0||costume==2)&&target==252)return 255;
  if(source>=389&&source<=391&&costume>=1&&(target==225||target==226||target==390||target==391))return 255;
  if((source==122||source==240||source==236)&&costume==2&&target==38)return 255;
  if((source>=506&&source<=508)&&costume!=4&&target==509)return 255;
  /* Block Vegeta Super from transforming into Vegeta Mega Instinto (slot 72 -> 425) unless costume 6 (Traje 7) */
  if(b25_is_vegeta_dbs(source)&&costume!=6&&target==72)return 255;
  /* Block Goku Super from transforming into UI/MUI (slots 83/212/236 -> 422/377/401) unless costume 5/6 */
  if(b25_is_goku_dbs(source)&&(costume<5||costume==7)&&(target==83||target==212||target==236||target==422||target==377||target==401))return 255;
  /* Block Freezer Super from transforming into Black Freezer (slot 239 -> 404) unless costume 1 (Traje 2) */
  if(((source>=435&&source<=439)||source==350)&&costume!=1&&target==239)return 255;
  if(target>=165&&target<=252)return target-165+330;
  /* Freezer Color 3 chain (91..95) stays within 435..439 (including Golden 350 and Black 404 in T2) */
  if(((source>=435&&source<=439)||source==350||(source==404&&costume==1))&&target>=91&&target<=95)return 435+(target-91);
  /* Gohan Color 2 chain (17, 18, 19, 21) stays within 440..443 */
  if(source>=440&&source<=443){
   if(target==17)return 440;if(target==18)return 441;if(target==19)return 442;if(target==21)return 443;
  }
  /* Trunks 8.0 T4 (445, 446) -> Trunks DBS chain */
  if(source==445||source==446){
   if(target==39)return 445;if(target==40)return 446;
  }
  /* Vegetto Color 1 (447, 448) & Gogeta Color 1 (449, 450) */
  if(source==447||source==448){if(target==51)return 447;if(target==52)return 448;}
  if(source==449||source==450){if(target==110)return 449;if(target==53)return 450;}
  for(k=0;k<33;k++)if(b25_stock_slot(418+k)==target)return 418+k;
  return target;
 }
 if(source==285&&target==109)return 255; /* encode donor109, resolve virtual255 after sentinel checks */
 if(source==323&&target==188)return costume==1?326:255;if(source==324&&target==180)return costume==1?327:255;
 if(source==326&&target==77)return 323;if(source==327&&target==173)return 324;
 if(source==190&&target==228)return 328;
 if(source==328&&target==71)return 190;
 if((source==29||source==309||source==310||source==318||source==244)&&target==196)return 318;
 if((source==29||source==309||source==310||source==318)&&target==122)return 244;
 if(source==29&&target==33)return 311;
 if(source==319&&target==130)return 266;
 if(source==244&&target==29)return 29;
 if(source==12&&costume==3&&target==31)return 316;
 if(source==114&&target==145)return 274;if(source==255&&target==100)return 272;
 if((source==159||source==160)&&target==17)return (costume<=1)?255:163;
 if((source==159||source==160)&&target==18)return (costume<=2)?255:281;
 if(source==163&&target==18)return (costume<=2)?255:281;
 if((source==39||source==40)&&target==74)return (costume<=1)?255:312;
 if((source==39||source==40||source==312)&&target==193)return (costume<=2)?255:313;
 if(((source>=91&&source<=95)||source==596||source==597)&&target==96)return (costume!=4)?255:295;
 if(source==93&&(costume==0||costume==4)&&target==94)return 596;
 if((source==596||source==597)&&costume!=0&&target==95)return 255;
 if(source==94&&target==95)return (costume!=0)?255:95;
 if(source==95&&costume==0&&target==94)return 597;
 if((source==31||source==32)&&costume==0&&target==33)return 255;
 if((source==309||source==310)&&costume==3&&(target==196||target==122))return 255;
 /* Round 72: Traje 1 stops at 297; Traje 4 (costume 3) allows 298 (Forma Final) and stops before 299 (Gigante). */
 if(((source==297||source==298)&&costume==0&&(target==128||target==96))||(source==298&&costume==3&&target==96))return 255;
 if((source==77&&costume==0)||((source==79||source==121)&&(costume==0||costume==1)))return 255;
 if(source==123&&costume==0&&target==124)return 255;
 if(source==284&&target==46)return 13;
 if(source==107&&costume==3&&target==108)return 255;
 if((source>=3&&source<=6)&&costume!=4&&target==200)return 255;
 if(costume==5&&((source>=3&&source<=6)||source==560)&&(target==5||target==6||target==200))return 255; /* Round 202: this Goku (Fin) ends at Super Saiyan */
 return Port_Beta8FormTarget(source,target);
}
int Port_Beta8FormSlotTargetForCostume(int source,int costume,int slot,int target){
 if(slot==4){int extra=Port_Beta8ExtraFormField(source,costume,slot,0);if(extra>=0)target=extra;}
 if(target==255)return Port_Beta8FormSlotTarget(source,slot,target);
 return Port_Beta8CostumeFormTarget(source,costume,target);
}
static int b8_transform_costume_raw(int source,int costume,int target);
/* Round 27: the carried outfit must exist on the destination (Multiverse / Super Expansion / round 26 entries have
   their own costume counts): otherwise the model job loads the next roster entry's files. */
int Port_Beta8TransformCostume(int source,int costume,int target){
 int c=b8_transform_costume_raw(source,costume,target);
 const MultiverseCharInfo*mt=mt_find(target);const SuperExpCharInfo*sx=sx_find(target);
 if(mt&&mt->costumes>0&&c>=mt->costumes)c=0;
 if(sx&&sx->costumes>0&&c>=sx->costumes)c=0;
 /* Round 61 (log: Goku (Medio Peliculas Z) Traje 4 -> Kaioken x100 -> SSJ Falso 330 Traje 4, whose model is Bardock
    SSJ): Traje 4 of 330 is Bardock's own, never handed to a Goku coming in from another form. (No general clamp to
    the target's costume count: premapped carriers such as Goku (Medio) Traje 5 -> 232 Traje 5 need it.) */
 if(target==330&&source!=330&&c==3)c=0;
 return c;
}
static int b8_transform_costume_raw(int source,int costume,int target){
 if((source==257&&target==515)||(source==515&&target==257))return 0;
 if(source==112&&target==555)return 0;
 if(source==555&&target==112)return 3;
 if(mt_find(source)!=NULL&&mt_find(target)!=NULL){
  if(source==480&&costume==1)return 0;
  if((source>=482&&source<=485)&&(target>=486&&target<=488))return (costume>=5)?2:(costume>=2?0:costume);
  return costume;
 }
 if((source==81||source==243||source==74||source==193)&&(target>=486&&target<=488))return 2;
 if((source==562||source==563)&&((target>=486&&target<=488)||target==759))return 2;
 if((source==46||source==47||source==565)&&costume==2&&(target==48||target==49||target==50||target==567))return 2;
 if((source==44||source==45||source==566)&&costume==3&&(target==48||target==49||target==50||target==567))return 2;
 if((source==578||source==579)&&target==580)return 0;
 if(target>=599&&target<=619&&sx_find(target)!=NULL&&costume>=sx_find(target)->costumes)return 0; /* new forms with fewer costumes than their base */
 /* Piccolo (Super) carrier costume 4 hands costume 1 to Definitivo/Orange: 407 c1 is the only route to 609. */
 if(source==444&&costume==4&&(target==406||target==407))return 1;
 /* Gohan (AF) 17/18/19/564 and Vegeta Daima 170->306 c1 keep their carrier costume (default passthrough). */
 if((source==62&&target==317)||(source==195&&(target==592||target==593))||(source==197&&(target==594||target==595)))return 0;
 if(source==77&&target==188)return 0;
 if(source==80&&target==175)return 0;
 if((source==592&&target==195)||(source==594&&target==197))return 1; /* 27av: back from Ozaru to Traje 2 */
 if((source==593&&target==195)||(source==595&&target==197))return 2; /* and from SSJ to Traje 3 */
 if(sx_find(source)!=NULL||sx_find(target)!=NULL)return costume;
 if((source==328&&target==190)||(source==190&&target==328))return costume;
 if((source==326&&target==323)||(source==323&&target==326))return costume;
 if((source==327&&target==324)||(source==324&&target==327))return costume;
 if((source==75&&target==174)||(source==174&&target==75))return costume;
 if((source==80&&target==175)||(source==175&&target==80))return costume;
 if((source==71&&target==228)||(source==228&&target==71))return costume;
 /* Fat Buu must not inherit a costume promoted into Majin Duu or Multiverse Buu. */
 if(source==112&&target==113&&costume==2)return 2; /* 100MM costume -> 113 c2 (model premapped to 113 c0) */
 if(source==112&&target==113&&!Port_Beta8CostumeSelectable(113,costume))return 0;
 if(source==121&&target==196)return 0;
 if(source==316&&target==12)return 3;
 if((source==29||source==309||source==310||source==318||source==244)&&(target==309||target==310||target==318||target==244))return costume==3?3:5;
 if(source==11&&target==180&&costume==3)return 0;
 if(target==202&&costume==3)return 2;
 if(source==202&&target==34&&costume==2)return 3;
 if((source>=3&&source<=6)&&costume==4&&target==200)return 4;
 if(source==200&&costume==4&&(target>=3&&target<=6))return 4;
 if((source==39||source==40||source==312||source==313)&&(target==39||target==40||target==312||target==313))return costume;
 if((source==73||source==314||source==315||source==199||source==329)&&(target==73||target==314||target==315||target==199||target==329))return costume;
 if((source==159||source==160||source==163||source==281)&&(target==159||target==160||target==163||target==281))return costume;
 if((source>=91&&source<=95||source==295||source==596||source==597)&&(target>=91&&target<=95||target==295||target==596||target==597))return costume; /* Round 74: keep costume across 596/597 too */
 if((source==97||(source>=296&&source<=299))&&(target==97||(target>=296&&target<=299)))return costume;
 if((source==1||source==232)&&(target==1||target==232))return costume;
 if(source==29&&target==311)return 4;
 if(source==29&&target==30)return 2;
 if((source==309||source==310)&&target==29)return costume==3?3:5;
 if((source==244||source==318)&&target==29)return 5;
 if(source==311&&target==29)return 4;
 if(source==30&&target==29)return 2;
 if((b25_is_goku_dbs(source)&&b25_is_goku_dbs(target))||(b25_is_vegeta_dbs(source)&&b25_is_vegeta_dbs(target))||(b25_is_gohan_dbs(source)&&b25_is_gohan_dbs(target)))return costume;
 if(source>=291&&source<=294)return 0;
 if(source==114&&target==114)return 1;
 if(source==284&&target==13)return 4;
 return costume;
}
int Port_Beta8HasFormPolicy(int source,int costume){
 if(source==329||source==176)return 1;
 if(source==285)return 1;
 if(source>=330&&source<=450)return 1;
 if(mt_find(source)!=NULL)return 1;
 if(sx_find(source)!=NULL)return 1;
 int i;if(((source==159||source==160)&&costume>=4)||(source==13&&costume==4))return 1;
 if(((source==14||source==15)&&costume==4)||((source==41||source==42)&&costume==5))return 1; /* Round 88: the forms text follows the cut slots */
 if(((source>=34&&source<=36)||source==237)&&costume==4)return 1; /* round 49: Vegeta After */
 if(source==1&&costume==4)return 1; /* round 39b: Goku (Medio) Traje 5 -> Kaioken x20 (Port_Beta8PatchCostumeFormParam never ran for him) */
 if(source==12||(source==20&&costume==2)||source==30||source==98||source==99||source==165||source==232||source==22||source==39||source==40||source==74||source==81||source==112||source==259||source==323||source==324||source==325||source==320||source==321||source==322||source==179||source==181||source==193||source==194||source==264||source==271||source==110||source==29||source==73||source==10||source==233||source==146||source==114||source==255||source==77||source==79||source==121||source==123||source==267||(source>=105&&source<=108))return 1;
 for(i=0;i<B8_FORM_PARAM_COUNT;i++)if(sFormParams[i].id==source)return 1;return 0;
}
/* Reduced stock rule: reviewed normal form upgrades above SSJ2 cost one;
   SSJ1/SSJ2 and downward changes are free. Absorptions and unknown forms
   retain their authored costs; donor IDs are not transformation tiers. */
static int b8_reviewed_cost_tier(int c){
 c=r135_twin(c); /* round 135 */
 switch(c){
 case 0:case 1:case 3:case 7:case 11:case 12:case 13:case 14:case 17:case 20:case 29:case 31:case 34:case 39:case 41:case 44:case 46:case 48:case 51:case 73:case 74:case 110:case 122:case 159:case 161:case 170:case 620:case 178:case 214:case 215:case 224:case 234:return 0;
 case 2:case 4:case 8:case 15:case 18:case 32:case 35:case 40:case 42:case 45:case 47:case 49:case 52:case 53:case 160:case 165:case 193:case 216:case 220:case 225:case 235:case 240:case 282:case 302:case 306:case 621:case 309:case 314:case 316:return 1;
 case 5:case 9:case 16:case 19:case 33:case 36:case 43:case 166:case 218:case 221:case 226:case 238:case 281:case 303:case 307:case 622:case 312:return 2;
 case 6:case 21:case 50:case 149:case 172:case 219:case 222:case 229:case 237:case 239:case 283:case 304:case 308:case 623:case 733:case 310:case 313:case 315:return 3;
 case 10:case 54:case 59:case 169:case 199:case 200:case 202:case 223:case 230:case 233:case 241:case 244:case 250:case 305:case 318:case 749:return 4;
 default:return -1;
 }
}
/* Round 48 (roster audit of the live slot tables, every fighter and costume): stock SSJ ladders whose upper forms
   only went back to base gain the form(s) below, written ONLY into an empty slot and only when the form is not
   listed already (no ascent or existing descent is ever replaced; Port_IsFormAllowed still gates each costume).
   A free step down, with the revert's sequence and kind, so the exhaustion collapse and the CPU step-down land
   one form lower instead of in base. */
static void b8_fill_step_downs(int source,unsigned char*p){
 static const short k[][3]={
  {5,4,-1},{10,9,8},{9,8,-1},{200,6,5},          /* Goku (Fin) SSJ2 / SSJ4, Goku (GT) SSJ3 / SSJ4 */
  {16,15,-1},{19,18,-1},                          /* Gohan (Joven) SSJ2, Gohan (Adulto) SSJ2 */
  {33,32,-1},{43,42,-1},                          /* Super Vegeta, Super Trunks */
  {36,35,-1},{237,36,35},{202,237,36},             /* Vegeta (Fin) SSJ2 / SSJ3 / SSJ4 */
  {38,236,240},{236,240,-1},                      /* Vegeta (GT) SSJ4 / SSJ2 */
  {50,49,-1},                                     /* Vegeta (Explorador) 50 -> 49 */
  {163,160,-1},{281,163,160},                     /* Gohan (Futuro) SSJ2 / SSJ3 */
  {166,52,-1},                                    /* Vegetto SSJ2 */
  {312,40,-1},{313,74,40}};                       /* Trunks (Espada) SSJ2 / SSJ3 (74 is the code the chain maps to 312) */
 extern int Port_Setting(const char*,int);int i,n,j,h;
 if(!Port_Setting("form_step_downs",1))return;
 for(i=0;i<(int)(sizeof(k)/sizeof(k[0]));i++){
  if(k[i][0]!=source)continue;
  for(n=1;n<3;n++){int tgt=k[i][n];if(tgt<0)continue;
   for(h=0,j=0;j<4;j++)if(p[0x98+j]==tgt)h=1;
   if(h)continue;
   for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=(unsigned char)tgt;p[0x9C+j]=0;p[0xA0+j]=1;p[0xA4+j]=1;p[0xA8+j]=255;break;}
  }
  break;
 }
}
static void b8_reduce_reviewed_form_costs(int source,int costume,unsigned char*p){
 int j,from=b8_reviewed_cost_tier(source);if(from<0)return;
 for(j=0;j<4;j++){
  int to,target;if(p[0x98+j]==255||p[0x9c+j]==255)continue;
  target=Port_Beta8CostumeFormTarget(source,costume,p[0x98+j]);
  to=b8_reviewed_cost_tier(target);if(to<0)continue;
  p[0x9c+j]=(unsigned char)(to>=3&&to>from);
 }
}

void Port_Beta8PatchCostumeFormParam(int source,int costume,void *param){
 unsigned char*p=(unsigned char*)param;int j;if(!p)return;Port_Beta8PatchFormParam(source,param);
 /* Round 203: Roshi's Traje 2 comes from another disc, whose parameter leads to the old Max Power (67, a duplicate taken out
    in round 12 and refused by Port_Beta8FormAllowed): he could not transform. Every outfit goes to 191. */
 if(source==66)for(j=0;j<4;j++)if(p[0x98+j]==67)p[0x98+j]=191;
 /* Round 88: Gohan (Joven) Traje 5 stops at SSJ (no 16), Trunks (29M) Traje 6 at the Dai Ni Dankai (no 43) */
 for(j=0;j<4;j++)if(p[0x98+j]!=255&&!r88_form_allowed(source,costume,p[0x98+j])){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;}
 if(source==285||source==255){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(source==285){p[0x98]=109;p[0xa4]=8;p[0xac]=0;}
 }
 if(source==323||source==324||source==190||source==326||source==327||source==328){
  int back=source==326||source==327||source==328;
  for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255&&!back;p[0xa0+j]=back?1:0;p[0xa4+j]=p[0x98+j]==255?0:back?1:3;p[0xa8+j]=255;}
  p[0xac]=back?255:0;
  if(!back&&costume==0){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}
  /* Shorty / Scarface: costume 0 has no transformation (cleared above); costume 1 (UI 2) = Great Ape
     (188->326 / 180->327 via sFormTargets). Both costumes load the same alias model. */
  if(source==323&&costume==1){p[0x98]=188;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
  if(source==324&&costume==1){p[0x98]=180;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
  if(source==190&&costume==2){p[0x98]=SX_R(591);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 }
 if((source==260||source==287)&&costume==1){for(j=0;j<4;j++)if(p[0x98+j]==143){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;}} /* Gomah costume 2: no giant slot */
 /* Pumbukin / Tottepo (single alias costume): Ozaru + Super Saiyajin. Needs the matching sx_resolve
    entries for sources 195/197 in mod_super_exp.h. */
 if(source==195||source==197){ /* 27av: Traje 1 base only, Traje 2 base + Ozaru, Traje 3 trained base + SSJ (as Fasha / Toma) */
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(costume==1){p[0x98]=source==195?SX_R(592):SX_R(594);p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
  else if(costume==2){p[0x98]=source==195?SX_R(593):SX_R(595);p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
 }
 if((source==71||source==80)&&(costume==0||costume==1)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==75&&costume==0){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==75&&costume==2){
  p[0x98]=SX_R(590);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
  p[0xac]=0;
 }
 if((source==31||source==32)&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==33){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==297&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==128){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==298&&costume==3){ /* Round 72: King Cold Traje 4 hides Forma Gigante (96->299) */
  for(j=0;j<4;j++)if(p[0x98+j]==96){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==29){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(costume==2){p[0x98]=30;p[0x9c]=1;p[0xa4]=3;p[0xac]=0;}
  else if(costume==3){p[0x98]=31;p[0x9c]=1;p[0xa4]=2;p[0x99]=32;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;}
  else if(costume==4){p[0x98]=33;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
  else if(costume==5){
   const unsigned char targets[4]={31,32,196,122};
   for(j=0;j<4;j++){p[0x98+j]=targets[j];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=targets[j]==196?4:2;p[0xa8+j]=255;}
   p[0xac]=0;
  }
 }
 if((source==309||source==310)&&costume==3){
  for(j=0;j<4;j++)if(p[0x98+j]==196||p[0x98+j]==122){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if((source==79||source==121)&&(costume==0||costume==1)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==123&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==124){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==77&&costume==0){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==1&&costume==4){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;
 }
 if(source==12){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(costume==3){p[0x9b]=31;p[0x9f]=1;p[0xa7]=2;p[0xac]=3;}
 }
 if(source==316){p[0xac]=255;for(j=0;j<4;j++)p[0x9c+j]=0;}
 if(source==20&&costume==2){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;
 }
 if(source==309||source==310||source==311||source==159||source==160||source==163||source==281)
  for(j=0;j<4;j++)p[0x9c+j]=(p[0x98+j]!=255&&j!=3)?1:0;
 if(source==318){p[0xac]=3;for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255;p[0xa4+j]=2;p[0xa0+j]=0;}}
 if(source==317||source==319){p[0xac]=0;p[0x9c]=1;p[0xa4]=2;p[0xa0]=0;}
 if(source==139||source==266){p[0xac]=255;for(j=0;j<4;j++)p[0x9c+j]=0;}
 if(source==309||source==310||source==244){for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255&&p[0x98+j]!=29;p[0xa4+j]=p[0x98+j]==29?1:p[0x98+j]==196?4:2;p[0xa0+j]=p[0x98+j]==29?1:0;}}
 if(source==309)p[0xac]=1;if(source==310)p[0xac]=2;if(source==244)p[0xac]=255;if(source==311)p[0xac]=255;
 /* Authored families replace donor-slot transformations, including inherited disabled costs. */
 if(source==39||source==40||source==74||source==193||source==73){
  const unsigned char sword0[]={40,74,193,255},sword1[]={74,193,255,39},gt0[]={193,255,255,255},gt1[]={255,255,255,74},bardock[]={176,232,199,165};
  const unsigned char*t=source==39?sword0:source==40?sword1:source==74?gt0:source==193?gt1:bardock;
  for(j=0;j<4;j++){p[0x98+j]=t[j];p[0x9c+j]=(t[j]!=255&&!(j==3&&source!=73))?1:0;p[0xa0+j]=(j==3&&source!=73)?1:0;p[0xa4+j]=(j==3&&source!=73)?1:2;p[0xa8+j]=255;}
  p[0xac]=source==73?3:source==193?255:0;
  if(source==73){p[0xa0]=2;p[0xa4]=3;}
 }
 if(source>=312&&source<=315){for(j=0;j<4;j++)p[0x9c+j]=(p[0x98+j]!=255&&j!=3)?1:0;p[0xac]=source==314?1:source==315?2:source==313?255:0;}
 if(source==259||source==325||source==320||source==321||source==322||source==179||source==181||source==194||source==264||source==267||source==271||(source==110&&costume==2)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}p[0xac]=255;
 }
 if((source==22&&p[0x9b]==155)||(source==112&&p[0x9b]==61)||(source==81&&p[0x9b]==73)){p[0x9b]=255;p[0x9f]=0;}
 if(source==61)for(j=0;j<4;j++)if(p[0x98+j]==112){p[0x98+j]=255;p[0x9c+j]=0;}
 /* The donor's era/Great Ape paths do not belong to these identities. */
 if(source==165||source==232){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=j==3;p[0xa4+j]=j==3?1:0;p[0xa8+j]=255;}
  p[0x9b]=source==165?20:(costume==2?20:1);p[0xac]=255;
 }
 if(source==98||source==99)for(j=0;j<4;j++)if(p[0x98+j]==78){p[0x98+j]=255;p[0x9c+j]=0;}
 if((source==93||source==95)&&(costume==0||costume==4)){
  const unsigned char add[2]={source==93?(costume==0?95:96):SX_R(596),SX_R(597)};
  int ai;if(source==93){for(j=0;j<3;j++)if(p[0x98+j]==94){p[0x98+j]=SX_R(596);p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;}}
  for(ai=0;ai<2;ai++)if(add[ai]!=255){
   int placed=0;for(j=0;j<3;j++)if(p[0x98+j]==add[ai]){placed=1;break;}
   if(!placed)for(j=0;j<3;j++)if(p[0x98+j]==255||(costume!=0&&p[0x98+j]==95)||(costume!=4&&p[0x98+j]==96)){
    p[0x98+j]=add[ai];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;break;
   }
  }
 }
 if(source==30)for(j=0;j<4;j++)if(p[0x98+j]==31)p[0x98+j]=29;
 if(source==13&&costume==4){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=j==3;p[0xa4+j]=j==3?1:2;p[0xa8+j]=255;}
  if(source==13){p[0x98]=47;p[0xac]=0;}
 }
 {extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),Port_ScenarioActive(void);if((Port_Setting("easter_eggs",0)||Port_ScenarioActive())&&!Port_NetActive()&&!BattleReplay_IsActive()){
  int targets[2],n=0,k;if(source==114){targets[n++]=114;targets[n++]=145;}if(source==255){targets[n++]=140;targets[n++]=100;}
  for(k=0;k<n;k++){int have=0;for(j=0;j<4;j++)if(p[0x98+j]==targets[k])have=1;if(have)continue;for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=targets[k];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;p[0xac]=0;break;}}
 }}
 {extern int Port_StoryFormSlot(int);int t=Port_StoryFormSlot(source);
  if(t>0&&t<255){int have=0;for(j=0;j<4;j++)if(p[0x98+j]==t)have=1;
   if(!have)for(j=0;j<4;j++)if(p[0x98+j]==255){int ape=t==12||t==30||t==78||t==81||t==180;p[0x98+j]=t;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=ape?3:2;p[0xa8+j]=255;break;}}}
 /* SSJ4 Full Power is the neutral R3 upgrade, including a pristine initial load. */
 if(source==10){int slot=-1;for(j=0;j<4;j++)if(p[0x98+j]==233)slot=j;
  if(slot<0)for(j=0;j<4;j++)if(p[0x98+j]==255){slot=j;p[0x98+j]=233;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;break;}
  if(slot>=0)p[0xac]=(unsigned char)slot;
 }
 if(source==6){
  if(costume==0||costume==2){
   p[0x98]=4;p[0x9c]=0;p[0xa0]=1;p[0xa4]=1;
   p[0x99]=5;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;
  }else if(p[0x9a]==255){
   p[0x9a]=5;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;
  }
 }
 B8BardockPatchCostume(source,costume,p);
 /* Freezer Trajes 1..4 max 100%, Traje 5 max Mecha, Traje 6 max Forma Final */
 if((source>=91&&source<=95)&&costume!=4){
  for(j=0;j<4;j++)if(p[0x98+j]==96||(costume==5&&p[0x98+j]==95)){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if((source>=105&&source<=108)&&costume==3){
  for(j=0;j<4;j++)if(p[0x98+j]==108){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 /* Gohan del Futuro (159,160,163): Traje 1-2 max SSJ, Traje 3 max SSJ2, Traje 4 hasta SSJ3 */
 if(source==159||source==160||source==163){
  if(costume<=1){for(j=0;j<4;j++)if(p[0x98+j]==17||p[0x98+j]==18){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
  else if(costume==2){for(j=0;j<4;j++)if(p[0x98+j]==18){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
 }
 /* Trunks (39,40,312): Traje 1-2 max SSJ, Traje 3 max SSJ2, Traje 4 hasta SSJ3 */
 if(source==39||source==40||source==312){
  if(costume<=1){for(j=0;j<4;j++)if(p[0x98+j]==74||p[0x98+j]==193){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
  else if(costume==2){for(j=0;j<4;j++)if(p[0x98+j]==193){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
 }
 if(source>=330&&source<=450){
  static const struct {
   int id;
   unsigned char tgt[4], cost[4], down[4], stock[4], r3;
  } b25f[] = {
   /* Piccolo Color 3 -> Definitivo -> Orange */
   {444, {241,242,255,255}, {1,1,0,0}, {0,0,0,0}, {1,2,0,0}, 0},
   {406, {242,255,255, 23}, {1,0,0,0}, {0,0,0,1}, {2,0,0,1}, 0},
   {407, {255,255,241, 23}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Trunks Color 1 -> SSJ -> SSJ2 -> SSJ Rage */
   {445, { 40,189,193,255}, {1,1,1,0}, {0,0,0,0}, {1,2,3,0}, 0},
   {446, {189,193,255, 39}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {354, {193,255, 40, 39}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {358, {255,255,189, 39}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Vegetto Color 1 -> Super Vegetto -> SSJ2 -> God -> Blue */
   {447, { 52,166,177,122}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {448, {166,177,122, 51}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {331, {SX_R(598),177,122, 51}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {342, {122,255,166, 51}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {430, {255,255,177, 51}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Gogeta Color 1 -> Super Gogeta -> SSJ2 -> God -> Blue -> UI/Evo (+slot4=384) */
   {449, { 53, 59, 58, 62}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {450, { 59, 58, 62,110}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {431, { 58, 62,219,110}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {432, { 62,219, 59,110}, {1,1,0,0}, {0,0,1,1}, {2,3,1,1}, 0},
   {433, {219,255, 58,110}, {1,0,0,0}, {0,0,1,1}, {3,0,1,1}, 0},
   {384, {255,255, 62,110}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Freezer Color 3 -> 2a -> 3a -> Final -> 100% -> Golden (+slot4=350) */
   {435, { 92, 93, 94, 95}, {1,1,1,1}, {0,0,0,0}, {1,2,2,3}, 0},
   {436, { 93, 94, 95, 91}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {437, { 94, 95,185, 91}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {438, { 95,185,255, 91}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {439, {185,255, 94, 91}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {350, {255, 94, 95, 91}, {0,0,0,0}, {0,1,1,1}, {0,1,1,1}, 255},
   /* Gohan Color 2 -> SSJ -> SSJ2 -> Definitivo -> Bestia */
   {440, { 18, 19, 21,246}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {441, { 19, 21,246, 17}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {442, { 21,246, 18, 17}, {1,1,0,0}, {0,0,1,1}, {1,2,1,1}, 0},
   {443, {246,255, 19, 17}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {411, {255,255, 21, 17}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Goku Medio Peliculas Z -> Kaioken x3 -> Kaioken x20 -> SSJ Falso */
   {408, {255,232,165,255}, {0,1,1,0}, {0,0,0,0}, {0,2,3,0}, 255}, /* no Kaioken x3 (231 -> 396) */
   {396, {232,165,255,243}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {397, {165,255,255,243}, {1,0,0,0}, {0,0,0,1}, {2,0,0,1}, 0},
   {330, {255,255,232,243}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},
   /* Vegeta Mega Instinto (separate slot) & Black Freezer (separate slot) */
   {425, {255,255,255,255}, {0,0,0,0}, {0,0,0,0}, {0,0,0,0}, 255},
   {404, {255,255,255,255}, {0,0,0,0}, {0,0,0,0}, {0,0,0,0}, 255}
  };
  int k;
  for(k=0;k<(int)(sizeof(b25f)/sizeof(b25f[0]));k++){
   if(b25f[k].id==source){
    for(j=0;j<4;j++){p[0x98+j]=b25f[k].tgt[j];p[0x9c+j]=b25f[k].cost[j];p[0xa0+j]=b25f[k].down[j];p[0xa4+j]=b25f[k].stock[j];p[0xa8+j]=255;}
    p[0xac]=b25f[k].r3;
    break;
   }
  }
  /* Inject one-step-down (slot 2) and two-step-down/mid form (slot 1, if free) for 330..450 */
  {
   static const struct { int id; unsigned char prev1, prev2; } b25p[] = {
    {363,179,167},{364,179,167},{344,167, 74},{401,212,179},{377, 83,167},{366,184,183},{349,183, 63},{357,190,255},
    {382,216,215},{381,215,255},{370,235,255},{391,225,255},{405,238,229},{387,223,255},{368,202,255},
    {407,241,255},{358,189, 40},{430,177, 52},{342,166, 52},{384, 62, 59},{433, 58, 53},{432, 59, 53},
    {439, 94, 93},{411, 21, 18},{443, 19, 18},{330,232,255}
   };
   for(k=0;k<(int)(sizeof(b25p)/sizeof(b25p[0]));k++){
    if(b25p[k].id==source){
     if(p[0x9a]==255&&b25p[k].prev1!=255){p[0x9a]=b25p[k].prev1;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
     if(p[0x99]==255&&b25p[k].prev2!=255){p[0x99]=b25p[k].prev2;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;}
     break;
    }
   }
  }
  /* Also ensure Vegeta Super chain never keeps slot 72 (425) in BtlParam unless costume 5/6 */
  if(b25_is_vegeta_dbs(source)){
   for(j=0;j<4;j++)if(p[0x98+j]==200||p[0x98+j]==182||(costume!=6&&p[0x98+j]==72)){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  /* Also ensure Goku Super chain never keeps UI/MUI slots (83=422, 212=377, 236=401) in BtlParam unless costume 5/6 */
  if(b25_is_goku_dbs(source)&&(costume<5||costume==7)){
   for(j=0;j<4;j++)if(p[0x98+j]==83||p[0x98+j]==212||p[0x98+j]==236){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  /* Color 2, 3, 7 (y 8 en Goku) detienen Blue Kaioken / Blue Evolution */
  if(((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(source))||((costume==1||costume==2)&&b25_is_vegeta_dbs(source))){
   int blk=b25_is_goku_dbs(source)?198:201;
   for(j=0;j<4;j++)if(p[0x98+j]==blk){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if(costume<6&&b25_is_goku_dbs(source)){
   for(j=0;j<4;j++)if(p[0x98+j]==199){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if(costume==1&&(source>=440&&source<=443)){
   for(j=0;j<4;j++)if(p[0x98+j]==246){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  /* Costumes 5 and 6: UI branch for Goku Super and UE branch for Vegeta Super */
  if(costume==5||costume==6){
   if(source==344){
    if(costume==6){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=199;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
    else{p[0x99]=83;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;}
   }
   if(source==363){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
   if(source==364){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=179;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==422){unsigned char bk=(costume==5)?198:179;p[0x98]=212;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=236;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9a]=bk;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==377){unsigned char bk=(costume==5)?198:179;p[0x98]=236;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=bk;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=83;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==401){unsigned char bk=(costume==5)?198:179;p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=bk;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=212;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=83;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
   if(source==349){
    if(costume==6){p[0x98]=201;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=72;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
   }
   if(source==366&&costume==6){p[0x98]=72;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
   if(source==425&&costume==6){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=201;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=60;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }
  /* Traje 8 (costume == 7) de Goku Super: copia del Traje 2 pero con acceso exclusivo a Blue Perfecto (364) */
  if(costume==7){
   if(source==344){p[0x98]=199;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0xac]=0;}
   if(source==364){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=179;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }
  /* Freezer Super Traje 2 (costume == 1): Golden (350) -> Black Freezer (239/404) */
  if(costume==1){
   if(source==350){p[0x98]=239;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=94;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=95;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=91;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==404){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=95;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=185;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=94;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }
  /* Piccolo (Super) Traje 2 (costume == 1): sin transformaciones de Definitivo ni Orange */
  if(source==444&&costume==1){
   for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
   p[0xac]=255;
  }
  /* Moro (389) Trajes 2..5 & Moro 73 (390) Traje 2 (costume >= 1): sin transformaciones */
  if(source==389&&costume>=1){
   for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
   p[0xac]=255;
  }
  if(source==390&&costume>=1){
   for(j=0;j<4;j++)if(p[0x98+j]==226){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if((source==110||source==53||source==249||source==172)&&costume==3){
   for(j=0;j<4;j++)if(p[0x98+j]==54){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
   if(source==172&&p[0x9a]==255){p[0x9a]=249;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
  }
  if(source==360&&(costume==0||costume==2)){
   for(j=0;j<4;j++)if(p[0x98+j]==252){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  /* DBS Fusions (Mega Roster 330..450): Vegetto Super (447), Gogeta Super (449), Kefla (371), Zamasu Fusion (360) */
  for(j=0;j<3;j++){p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;}
  if(b25_is_goku_dbs(source)||b25_is_vegeta_dbs(source)){
   int obj=b25_is_goku_dbs(source)?34:3,prt=b25_is_goku_dbs(source)?60:119;
   p[0xB4]=51;p[0xAE]=4;p[0xB1]=2;p[0xB7]=(unsigned char)obj;p[0xBA]=(unsigned char)prt;
   p[0xB5]=110;p[0xAF]=4;p[0xB2]=1;p[0xB8]=(unsigned char)obj;p[0xBE]=(unsigned char)prt;
  }else if(source==367||source==368){
   p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=204;p[0xBA]=204;
  }else if(source==369||source==370||source==400){
   p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=202;p[0xBA]=202;
  }else if(source==359){
   if(costume>=2){p[0xB4]=255;p[0xAE]=0;p[0xB1]=0;p[0xB7]=255;p[0xBA]=255;}
   else{p[0xB4]=195;p[0xAE]=4;p[0xB1]=2;p[0xB7]=190;p[0xBA]=190;}
  }else if(source==426||source==355||source==357){
   if(costume>=4){p[0xB4]=255;p[0xAE]=0;p[0xB1]=0;p[0xB7]=255;p[0xBA]=255;}
   else{p[0xB4]=195;p[0xAE]=4;p[0xB1]=2;p[0xB7]=194;p[0xBA]=194;}
  }
 }
 if(source==73&&costume==1){for(j=0;j<4;j++)if(p[0x98+j]==314||p[0x98+j]==199){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}}
 if(source==73&&costume==4){
  p[0x98]=165;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=232;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;
  p[0x9a]=199;p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;
  p[0x9b]=243;p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;
  p[0xac]=0;
 }
 /* Trunks DBS (445,446) -> SSJ2 (549) -> SSJ2 FP (556) -> SSJ Rage (550, costumes 0..3) */
 if(source==445){
  p[0x98]=40;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=SX_R(549);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;
  p[0x9a]=SX_R(556);p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;
  if(costume<4){p[0x9b]=SX_R(550);p[0x9f]=2;p[0xa3]=0;p[0xa7]=2;}else{p[0x9b]=255;p[0x9f]=0;p[0xa3]=0;p[0xa7]=0;}
  p[0xac]=0;
 }
 if(source==446){
  p[0x98]=SX_R(549);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=SX_R(556);p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;
  if(costume<4){p[0x9a]=SX_R(550);p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;}else{p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;}
  p[0x9b]=39;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;
  p[0xac]=0;
 }
 if(source==351&&costume==1){p[0x98]=187;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=SX_R(551);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==352&&costume==1){p[0x98]=SX_R(551);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=186;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==367&&costume==1){p[0x98]=203;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=SX_R(552);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==368&&costume==1){p[0x98]=SX_R(552);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=202;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==369&&costume==1){p[0x98]=235;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=205;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;p[0x9a]=SX_R(553);p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;p[0x9b]=255;p[0x9f]=0;p[0xa3]=0;p[0xa7]=0;p[0xac]=0;}
 if((source==400||source==370)&&costume==1){p[0x98]=SX_R(553);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=204;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==371&&costume==1){p[0x98]=207;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=SX_R(554);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==372&&costume==1){p[0x98]=SX_R(554);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=206;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==112&&costume==3){p[0x98]=SX_R(555);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 /* What If v2 form slots for existing fighters */
 if(source==3&&costume==5){p[0x98]=4;p[0x9c]=0;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=SX_R(560);p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;p[0xac]=0;}
 if(source==4&&costume==5){for(j=0;j<3;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0x9b]=3;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=3;}
 if(source==560&&costume==5){p[0x99]=p[0x9a]=255;p[0x9d]=p[0x9e]=p[0xa1]=p[0xa2]=p[0xa5]=p[0xa6]=0;} /* round 202: nor through the Kaioken x20 */
 if((source>=3&&source<=6)&&costume==4){p[0x9b]=200;p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;}
 if(source==159&&costume>=4){p[0x9b]=SX_R(561);p[0x9f]=2;p[0xa3]=0;p[0xa7]=2;}
 if(source==281&&costume>=4){p[0x98]=SX_R(561);p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==17&&costume==3){p[0x9a]=SX_R(564);p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;}
 if(source==19&&costume==3){p[0x98]=SX_R(564);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==46&&costume==2){p[0x99]=SX_R(565);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==47&&costume==2){p[0x98]=SX_R(565);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==44&&costume==3){p[0x99]=SX_R(566);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==45&&costume==3){p[0x98]=SX_R(566);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==48&&(costume==0||costume==2)){p[0x9a]=50;p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;p[0x99]=SX_R(567);p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==49&&(costume==0||costume==2)){p[0x98]=SX_R(567);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=50;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
 if(source==50&&(costume==0||costume==2)){p[0x9a]=SX_R(567);p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
 if(source==77&&costume<=1){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}
 if(source==77&&(costume==2||costume==3)){p[0x98]=188;p[0x9c]=1;p[0xa0]=0;p[0xa4]=3;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==77&&costume==4){p[0x98]=SX_R(568);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==80&&costume<=2){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}
 if(source==80&&(costume==3||costume==4)){p[0x98]=175;p[0x9c]=1;p[0xa0]=0;p[0xa4]=3;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==80&&costume==5){p[0x98]=SX_R(569);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==121&&costume==4){p[0x98]=SX_R(570);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==131&&costume>=3){p[0x98]=132;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=133;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9a]=SX_R(573);p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;p[0xac]=0;}
 if(source==132&&costume>=3){p[0x98]=133;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=SX_R(573);p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9b]=131;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==133&&costume>=3){p[0x98]=SX_R(573);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=SX_R(574);p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
 if(source==71&&costume==4){p[0x98]=SX_R(585);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==128&&costume==2){p[0x98]=SX_R(588);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==31&&costume==2){p[0x98]=32;p[0x99]=33;p[0x9A]=SX_R(589);p[0x9B]=255;p[0x9C]=1;p[0x9D]=2;p[0x9E]=2;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=0;p[0xA3]=0;p[0xA4]=2;p[0xA5]=2;p[0xA6]=2;p[0xA7]=0;p[0xAC]=0;}
 if(source==32&&costume==2){p[0x98]=33;p[0x99]=SX_R(589);p[0x9A]=255;p[0x9B]=31;p[0x9C]=1;p[0x9D]=2;p[0x9E]=0;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=0;p[0xA3]=1;p[0xA4]=2;p[0xA5]=2;p[0xA6]=0;p[0xA7]=1;p[0xAC]=0;}
 if(source==33&&costume==2){p[0x98]=SX_R(589);p[0x99]=255;p[0x9A]=32;p[0x9B]=31;p[0x9C]=2;p[0x9D]=0;p[0x9E]=0;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=1;p[0xA3]=1;p[0xA4]=2;p[0xA5]=0;p[0xA6]=1;p[0xA7]=1;p[0xAC]=0;}
 if((source==46||source==47)&&costume==2){const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=44;p[0xBA+4*j]=44;p[0xBA+4*j+1]=45;p[0xBA+4*j+2]=SX_R(566);}}
 if((source==44||source==45)&&costume==3){const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=46;p[0xBA+4*j]=46;p[0xBA+4*j+1]=47;p[0xBA+4*j+2]=SX_R(565);}}
 /* Round 6 carrier-costume forms (mod_super_exp.h resolves the SX tokens per source). */
 if(source==407&&costume==1){p[0x98]=SX_R(609);p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xa8]=255;p[0xac]=0;}
 if((source>=620&&source<=622&&costume==0)||(source>=34&&source<=36&&costume==4)){ /* Vegeta Majin costume 1 (UI) and Vegeta After (round 49): no direct SSJ3 */
  for(j=0;j<4;j++)if(p[0x98+j]==237){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==36&&costume==4){ /* round 49: Vegeta After SSJ2 -> SSJ2 Principe de la Destruccion (736) -> SSJ3 (237) */
  int tk=r26_token(36,736);
  if(tk>=0){for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=(unsigned char)tk;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;if(p[0xac]==255)p[0xac]=(unsigned char)j;break;}}
 }
 if(source==306&&costume==1){p[0x9a]=SX_R(614);p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;p[0xaa]=255;}
 if(source>=17&&source<=19&&costume>=4&&costume<=6){ /* Gohan (AF): 17 -> 18 -> 19 -> 564 -> 613, never Definitivo 21 (round 119: Trajes 6 / 7 too) */
  static const unsigned char af[3][4]={{18,19,SX_R(564),SX_R(613)},{19,SX_R(564),SX_R(613),17},{SX_R(564),SX_R(613),18,17}};
  static const unsigned char ad[3][4]={{0,0,0,0},{0,0,0,1},{0,0,1,1}},as[3][4]={{1,1,2,3},{1,2,3,1},{2,3,1,1}};
  int r=source-17;for(j=0;j<4;j++){p[0x98+j]=af[r][j];p[0x9c+j]=ad[r][j]?0:1;p[0xa0+j]=ad[r][j];p[0xa4+j]=ad[r][j]?1:as[r][j];p[0xa8+j]=255;}p[0xac]=0;
 }
 /* Goku GT SSJ2 615 slot injection removed (round 9) */
 if(source==34||source==620||source==17||source==159||source==39){ /* What-If fusions: Vegehan 616 (34/620+17; 17 lists 34, Majin 620 answers via Port_Beta8FusionPartnerAlias), Gohanks 618 (159+39) */
  int pr=(source==34||source==620)?17:source==17?34:source==159?39:159;unsigned char res=(source==34||source==620||source==17)?SX_R(616):SX_R(618);
  for(j=0;j<3;j++)if(p[0xB4+j]==255){p[0xB4+j]=res;p[0xAE + j]=3;p[0xB1+j]=2;p[0xB7+j]=(unsigned char)pr;p[0xBA+4*j]=(unsigned char)pr;p[0xBA+4*j+1]=p[0xBA+4*j+2]=p[0xBA+4*j+3]=255;break;}
 }
 if(costume==3&&(source==110||source==53||source==249||source==172)){ /* round 209: Gogeta (U.18): the steps of Goku and Vegeta (U.18), up to Full Control */
  static const struct {short s;short t[4];unsigned char c[4],d[4],k[4],first;} g[4]={{110,{53,249,172,805},{1,1,1,1},{0,0,0,0},{1,2,3,2},0},{53,{249,172,805,110},{1,1,1,0},{0,0,0,1},{1,2,2,1},0},
   {249,{172,805,53,110},{1,1,0,0},{0,0,1,1},{2,2,1,1},0},{172,{805,-1,249,110},{1,0,0,0},{0,0,1,1},{2,0,1,1},0}};
  int i;for(i=0;i<4;i++)if(g[i].s==source){for(j=0;j<4;j++){p[0x98+j]=(unsigned char)(g[i].t[j]==805?r26_token(source,805):g[i].t[j]);p[0x9c+j]=g[i].c[j];p[0xa0+j]=g[i].d[j];p[0xa4+j]=g[i].k[j];p[0xa8+j]=255;}p[0xac]=g[i].first;}
 }
 mt_patch_forms(source,costume,p);
 sx_patch_param(source,costume,p);
 if(r142_is_vgt_copy(source,costume)){ /* round 142: base > SSJ > SSJ2 > SSJ3 > SSJ4, every step back, no golden Great Ape */
  static const struct {int s;short t[4];unsigned char c[4],d[4],k[4],first;} g[6]={
   {122,{240,236,733,38},{0,0,1,1},{0,0,0,0},{2,2,2,2},0},{240,{236,733,38,122},{0,1,1,0},{0,0,0,1},{2,2,2,1},0},
   {236,{733,38,240,122},{1,1,0,0},{0,0,1,1},{2,2,1,1},0},{733,{38,236,240,122},{1,0,0,0},{0,1,1,1},{2,1,1,1},0},
   {38,{749,733,240,122},{1,0,0,0},{0,1,1,1},{2,1,1,1},0},{749,{38,733,240,122},{0,0,0,0},{1,1,1,1},{1,1,1,1},255}};
  int i,k;for(i=0;i<6;i++)if(g[i].s==source){for(j=0;j<4;j++){
    p[0x98+j]=(unsigned char)(g[i].t[j]>255?r26_token(source,g[i].t[j]):g[i].t[j]);p[0x9c+j]=g[i].c[j];p[0xa0+j]=g[i].d[j];p[0xa4+j]=g[i].k[j];p[0xa8+j]=255;}p[0xac]=g[i].first;}
  for(j=0;j<3;j++){p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;} /* its fusions: plat_fighters.c */
 }
 if((source==122||source==240||source==236||source==38)&&costume==2){
  for(j=0;j<4;j++)if(p[0x98+j]==38){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  for(j=0;j<3;j++){int k;p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;}
 }
 if((source==74||source==193)&&costume==1){
  int refCh=(source==74)?81:243;load_map();load_params();
  for(j=0;j<sCount;j++)if((int)sRows[j].chara==refCh&&(int)sRows[j].costume==2&&!sRows[j].damaged&&(int)sRows[j].param<sParamCount){
   const unsigned char *src=sParams+sRows[j].param*256;
   memcpy(p,src,0x98);memcpy(p+0xC6,src+0xC6,256-0xC6);break;
  }
 }
 if(((source==81||source==243)&&costume==3)||((source==74||source==193)&&costume==2)){
  const unsigned char f[3]={48,49,50},fc[3]={3,3,4};
  int p0=(source==81||source==243)?74:81,p1=(source==81||source==243)?193:243;
  for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=(unsigned char)p0;p[0xBA+4*j]=(unsigned char)p0;p[0xBA+4*j+1]=(unsigned char)p1;p[0xBA+4*j+2]=255;p[0xBA+4*j+3]=255;}
 }
 if(source==237&&costume==4){ /* round 49: Vegeta After SSJ3 steps down to the Principe first (then SSJ2 / SSJ / base) */
  int tk=r26_token(237,736),have=0;
  for(j=0;j<4;j++)if(p[0x98+j]==202){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;} /* no SSJ4 */
  for(j=0;j<4;j++)if(tk>=0&&p[0x98+j]==tk)have=1;
  if(tk>=0&&!have)for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=(unsigned char)tk;p[0x9c+j]=0;p[0xa0+j]=1;p[0xa4+j]=1;p[0xa8+j]=255;break;}
 }
 b8_fill_step_downs(source,p); /* round 48 */
 b8_reduce_reviewed_form_costs(source,costume,p);
}

/* Selection follows the same patched per-outfit graph as combat. Imported form
   costumes keep their virtual lineage; no flattening to a global family list. */
static int b8_outfit_param(int logical,int outfit,unsigned char *out){
 int c=logical,k=outfit,i;const B8Alias*a;
 if(logical>=330&&logical<=417)c=3;
 else if(mt_find(logical)!=NULL){c=mt_find(logical)->voiceDonor;if(k>=4)k=0;}
 else if(sx_find(logical)!=NULL){c=sx_find(logical)->voiceDonor;if(k>=4)k=0;}
 if((logical==159||logical==160||logical==163||logical==281)&&k>=4)k=3;
 if(logical==77&&k>=4)k=0;
 if(((logical>=34&&logical<=36)||logical==237)&&k==4)k=0; /* round 49: Vegeta After */
 if(logical==80&&k>=4)k=0;
 if((logical==60||logical==429)&&k>=2)k=0;
 if((logical==66||logical==67)&&k>=3)k=0;
 if((logical==17||logical==18||logical==19)&&k==4)k=0;
 if(logical==71&&k>=4)k=0;
 if(logical==128&&k>=2)k=0;
 if((logical==25||logical==27||logical==28)&&k>=3)k=0;
 if(logical==26&&k>=2)k=0;
 if((logical==113||logical==173)&&k==2)k=0;
 if(logical==118&&(k==4||k==5))k-=3;
 if(logical==119&&(k==2||k==3))k-=2;
 if(logical==173&&(k==4||k==5))k-=4;
 if(logical>=131&&logical<=133&&k>=3)k=0;
 if(logical>=31&&logical<=33&&k>=2)k=1;
 if((logical==75||logical==190||logical==323||logical==324)&&k>=2)k=0;
 if((b25_is_goku_dbs(logical)||b25_is_vegeta_dbs(logical)||logical==422||logical==425)&&k>=5)k=0;
 k=r88_stat_costume(logical,k); /* Round 90 (log: no "form patch" line for Gohan 14 c4 / Trunks 41 c5): copied costumes have no BtlParam row: read the row of the costume they copy */
 b8_profile_route(&c,&k);a=b8_alias(c);if(a){c=a->chara;k=a->id==186?k:a->costume;}else{k=b8_costume_alias(c,k);}load_map();load_params();
 /* Oceanus has authored virtual parameters, but her imported costume packages
    have no exact BtlParam row. Combat borrows the donor's parameter block and
    patches it; selection must use the same fallback before graph traversal. */
 if(logical==213||logical==245){
  c=logical==213?134:145;
  for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
   extern void Port_PatchSkillText(int,int,void*,void*);
   memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,NULL);return 1;
  }
 }
 for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&(int)sRows[i].costume==k&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
  extern void Port_PatchSkillText(int,int,void*,void*);
  memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,NULL);return 1;
 }
 if((c==74||c==193)&&k!=0){
  for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&(int)sRows[i].costume==0&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
   extern void Port_PatchSkillText(int,int,void*,void*);
   memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,NULL);return 1;
  }
 }
 return 0;
}
int Port_FusionParams(int chara,int costume,unsigned char *out){ /* round 135: mod_fusion_book.inc */
 extern void Port_PatchSkillText(int,int,void*,void*);
 if(b8_outfit_param(chara,costume,out))return 1;
 /* no row of its own (Goku and Vegeta of Super, Black): its recipes are all in the patches */
 memset(out,0xFF,256);memset(out+0x9c,0,16);memset(out+0xAE,0,6);Port_PatchSkillText(chara,costume,out,NULL);return 1;
}
/* Round 27: Cold = Ginyu in battle (any fighter in that body, the CPU or a player): never out of the family (the old
   Traje 2 reached Janemba), Traje 2 up to the Forma Final, Traje 3 up to the 5a forma. */
int Port_R27BattleFormBlocked(int chara,int costume,int index,int slotId){
 extern int Port_Beta8FormSlotTargetForCostume(int,int,int,int);int dest;
 if(!(chara==806||(chara>=799&&chara<=802)))return 0;
 dest=Port_Beta8FormSlotTargetForCostume(chara,costume,index,slotId);if(dest<0||dest>=2048)return 0;
 if(!(dest==806||(dest>=799&&dest<=802)))return 1;
 if(costume==1&&(dest==801||dest==802))return 1;
 if(costume==2&&dest==802)return 1;
 return 0;}
int Port_Beta8FormAllowed(int base,int costume,int target){
 int ids[80],outfits[80],head=0,n=1,j,k;unsigned char p[256];
 if(target==base)return 1;
 if(r135_card(base))return r135_form_ok(base,costume,target); /* Round 135 */
 if(!r88_form_allowed(base,costume,target))return 0; /* Round 88 */
 /* Extra-costume carriers: the new costume keeps the base costume's reel plus one new form. */
 /* (Same gates as plat_fighters.c: 407 c1 -> 609, 306 c1 -> 614, 17/18/19/564 c4 -> 613 and c4 skips 21.) */
 if(target==609)return (base==444&&costume==4)||((base==406||base==407)&&costume==1);
 if(base==444&&costume==4)return Port_Beta8FormAllowed(444,0,target);
 if(target==613)return (base==17||base==18||base==19||base==564)&&costume>=4&&costume<=6;
 if((base==17||base==18||base==19)&&costume>=4&&costume<=6)return target==17||target==18||target==19||target==564;
 if(target==614)return (base==170||base==306)&&costume==1;
 if(base==170&&costume==1)return Port_Beta8FormAllowed(170,0,target);
 if(base>=34&&base<=36&&costume==4&&target==202)return 0; /* round 49: Vegeta After: SSJ3 only through the Principe (736), no SSJ4 */
 if(target==733||target==749||((base==733||base==749)&&r142_is_vegeta_gt(target)))return r142_is_vgt_copy(base,costume); /* round 142 */
 if(target==736)return base>=34&&base<=36&&costume==4;
 if(target==623&&base>=620&&base<=622)return costume==1; /* Vegeta Majin: SSJ3 only on costume 2 (index 1) */
 if(target==615||base==615)return 0; /* Goku GT SSJ2 removed (round 9) */
 if((base==66||base==191)&&target==67)return 0; /* Roshi: single Max Power form (191) */
 if(target==289&&(base==260||base==287))return costume!=1; /* Gomah costume 2: no giant form */
 if(base==602)return target==603||target==604;
 if(base==603)return target==604||target==602;
 if(base==605)return target==606;
 if(base==607)return target==608;
 if(base==610)return target==611;
 if(base==616)return target==617;
 if(base==618)return target==619;
 /* Recovered hidden forms */
 if(base==62&&target==317)return 1;
 if(base==66&&target==67)return 1;
 if((base==118||base==173)&&target==119&&costume>=4)return 0; /* Saga Garlick Jr (c4/c5): only the saga Super form 173 */
 if(base==118&&target==119)return 1;
 if(base==195)return (costume==1&&target==592)||(costume==2&&target==593); /* Round 28: costume 1 Oozaru, 2 SSJ */
 if(base==197)return (costume==1&&target==594)||(costume==2&&target==595);
 if((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(base)&&target==363)return 0;
 if(costume<6&&b25_is_goku_dbs(base)&&target==364)return 0;
 if(b25_is_goku_dbs(base)&&(costume<5||costume==7)&&(target==422||target==377||target==401))return 0;
 if((costume==1||costume==2)&&b25_is_vegeta_dbs(base)&&target==366)return 0;
 if(b25_is_vegeta_dbs(base)&&(target==365||target==347))return 0;
 if(b25_is_vegeta_dbs(base)&&costume!=6&&target==425)return 0;
 if(((base>=435&&base<=439)||base==350)&&costume!=1&&target==404)return 0;
 if((base==110||base==53||base==249||base==172)&&costume==3&&target==54)return 0;
 if(target==805)return costume==3&&(base==110||base==53||base==249||base==172); /* round 209: only the fusion of the two of Universe 18 */
 if((base==122||base==240||base==236||base==38)&&costume==2&&target==38)return 0;
 if((base==359||base==360)&&(costume==0||costume==2)&&target==417)return 0;
if(base==359&&costume>=2&&(target==360||target==417))return 0;
if((base==426||base==355||base==357)&&costume>=4&&(target==360||target==417))return 0;
 if(base==389&&costume>=1&&(target==390||target==391))return 0;
 if(base==390&&costume>=1&&target==391)return 0;
 if(costume==1&&b25_is_gohan_dbs(base)&&target==411)return 0;
 if((base==351||base==352)&&costume!=1&&target==551)return 0;
 if((base==367||base==368)&&costume!=1&&target==552)return 0;
 if((base==369||base==370||base==400)&&costume!=1&&target==553)return 0;
 if((base==371||base==372)&&costume!=1&&target==554)return 0;
 if(base>=529&&base<=532&&costume==0&&(target==531||target==532))return 0;
 if(base>=529&&base<=532&&costume==1&&target==532)return 0;
 if(base>=535&&base<=539&&costume==0&&target==539)return 0;
 if(base==112&&costume!=3&&target==555)return 0;
 if(base==112&&costume==3)return target==555;
 if(base==555)return target==112;
 if((base==445||base==446||base==549||base==556)&&costume>=4&&target==550)return 0;
 if((base==445||base==446)&&(target==354||target==358))return 0;
 if(base==489){if(target==557)return costume>=5;}
 if(base==490){if(target==558)return costume>=4;} /* round 49e: Yamcha (U.9) Potencia Maxima on Trajes 5-8 (the What If ones; round 38 left it on Traje 5 only) */
 if(base==491){if(target==559)return costume>=5;} /* round 38: Tien (U.9) Kaioken x20 al Limite, Traje 6 only (the state stays on every Traje) */
 if((base>=3&&base<=6)&&target==560)return costume==5;
 if((base>=3&&base<=6)&&costume==5&&(target==5||target==6))return 0;
 if((base>=3&&base<=6)&&target==200)return costume==4;
 if((base==159||base==160||base==163||base==281)&&costume<=1&&(target==160))return 1;
 if((base==159||base==160||base==163||base==281)&&costume==2&&(target==160||target==163))return 1;
 if((base==159||base==160||base==163||base==281)&&costume==3&&(target==160||target==163||target==281))return 1;
 if((base==159||base==160||base==163||base==281)&&costume>=4&&(target==160||target==163||target==281||target==561))return 1;
 if((base==159||base==160||base==163||base==281)&&target==561)return costume>=4;
 if((base==482||base==483)&&target==562)return costume>=5;
 if((base==484||base==485)&&target==563)return costume>=5;
 if((base==17||base==18||base==19)&&costume==3&&(target==18||target==19||target==564))return 1;
 if((base==17||base==18||base==19)&&target==564)return costume==3;
 if(base==17&&target==21&&costume==3)return 0;
 if((base==46||base==47)&&target==565)return costume==2;
 if((base==44||base==45)&&target==566)return costume==3;
 if((base==48||base==49||base==50)&&target==567)return (costume==0||costume==2);
 if(base==77){
  if(costume<2)return 0;
  if(costume<=3)return target==188;
  return target==568;
 }
 if(base==80){
  if(costume<=2)return 0;
  if(costume<=4)return target==175;
  return target==569;
 }
 if(base==121&&target==570)return costume==4;
 if(base==121&&target==196&&costume==4)return 0;
 if(base==571&&target==572)return costume>=2;
 if((base==131||base==132||base==133)&&(target==131||target==132||target==133))return 1;
 if((base==131||base==132||base==133)&&(target==573||target==574))return costume>=3;
 if((base==131||base==132||base==133||base==573||base==574)&&target==575)return costume==4;
 if(base==576&&target==577)return 1;
 if((base==25&&target==581)||(base==27&&target==582)||(base==26&&target==583)||(base==28&&target==584))return 0; /* round 49c: only the What If fighters (821..824) */
 if(base==71&&target==585)return costume==4;
 if(base==71&&costume==4&&target!=585)return 0;
 if(base==586&&target==587)return costume==1;
 if(base==128&&target==588)return costume==2;
 if(base==128&&costume==2&&target!=588)return 0;
 if(base==444&&costume==1&&(target==406||target==407))return 0;
 if(base==506&&costume!=4&&target==509)return 0;
 if(base==29){
  if(costume==0||costume==1)return 0;
  if(costume==2)return target==30;
  if(costume==3)return target==309||target==310;
  if(costume==4)return target==311;
  if(costume==5)return target==309||target==310||target==318||target==244;
 }
 if(base==73){
  if(costume==0||costume==1)return 0;
  if(costume==2)return target==314;
  if(costume==3)return target==314||target==315;
  if(costume==4)return target==314||target==315||target==199||target==329;
 }
 if((base==79||base==121)&&(costume==0||costume==1))return 0;
 if(base==123&&costume==0&&target==124)return 0;
 if(base==267||(base>=291&&base<=294)||base==60)return 0;
 if(base==77&&costume==0)return 0;
 if((base==71||base==80)&&(costume==0||costume==1))return 0;
 if((base>=31&&base<=33)&&target==589)return costume==2;
 if(base==75){if(costume==0)return 0;if(costume==1)return target==174;return target==590;}
 if(base==190){if(costume==0)return 0;if(costume==1)return target==328;return target==591;}
 if(base==323)return costume==1&&target==326; /* Great Ape only on costume 2 (index 1) */
 if(base==324)return costume==1&&target==327;
 if(base==31&&costume==0&&target==33)return 0;
 if(base==97&&costume==0&&(target==298||target==299))return 0;
 if(base==97&&costume==3&&target==299)return 0; /* Round 72: King Cold Traje 4 stops at Forma Final (298) */
 if(base==1&&costume==4)return target==232;
 if(base==91){if(costume!=4&&target==295)return 0;if(costume!=0&&target==95)return 0;if((costume==0||costume==4)&&target==94)return 0;if(costume!=0&&costume!=4&&(target==596||target==597))return 0;}
 if((base==806||base==799||base==800)&&costume==1&&(target==801||target==802))return 0; /* round 27: Cold = Ginyu Traje 2 stops at Forma Final */
 if((base==806||(base>=799&&base<=801))&&costume==2&&target==802)return 0; /* round 27: Cold = Ginyu Traje 3 stops at the 5a forma */
 if(base==728||base==794||base==793||base==803||base==804||base==764){if(costume!=1&&target==764)return 0;if(costume==1&&target==804)return 0;} /* round 29c: Freezer (U.8): Traje 1 -> 5a forma, Traje 2 -> Majin */
 if(base==735||base==796||base==737||base==797||base==798||base==820){if(costume!=1&&target==820)return 0;if(costume==1&&target==798)return 0;} /* round 30: Cooler (U.8): Traje 1 -> 5a forma, Traje 2 -> Majin Cooler */
 if((base>=105&&base<=108)&&costume==3&&target==108)return 0;
 if(base==159){if(costume<=1&&(target==163||target==281))return 0;if(costume==2&&target==281)return 0;}
 if(base==39){if(costume<=1&&(target==312||target==313))return 0;if(costume==2&&target==313)return 0;}
 if((base==408||base==397)&&costume!=1&&target==330)return 0; /* round 49: also Trajes 3/4 */ /* round 39: Goku (Medio Peliculas Z) Traje 1 has no SSJ Falso (Traje 2 does) */
 if((base==408||base==397||base==330)&&target==396)return 0; /* stats review B20: Kaioken x3 is not in 408's reel */
 if(base>=330&&base<=450&&((target>=330&&target<=450)||(base==447&&target==598))&&Port_HasBeta25DLC())return 1;
 if(mt_find(base)!=NULL&&mt_find(target)!=NULL)return 1;
 if((sx_find(base)!=NULL||base==445||base==446||base==351||base==352||base==367||base==368||base==369||base==370||base==400||base==371||base==372)&&(sx_find(target)!=NULL||target==445||target==446||target==351||target==352||target==367||target==368||target==369||target==370||target==400||target==371||target==372))return 1;
 if(base==12&&target==316&&costume!=3)return 0;
 if(base==20&&target==232&&costume!=2)return 0;
 if(base==20&&target==165&&costume>=2)return 0;
 ids[0]=base;outfits[0]=costume;
 while(head<n){int c=ids[head],outfit=outfits[head++];if(!b8_outfit_param(c,outfit,p))continue;
  for(j=0;j<5;j++){
   int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(c,outfit,j,0);
   int cost=j<4?p[0x9c+j]:Port_Beta8ExtraFormField(c,outfit,j,1),t,co;
   if(raw<0||raw==255||cost==255)continue;
   t=Port_Beta8CostumeFormTarget(c,outfit,raw);if(t==target)return 1;
   if(t<0||(t>=330&&!(t<=450&&Port_HasBeta25DLC())&&mt_find(t)==NULL&&sx_find(t)==NULL&&b8_alias(t)==NULL))continue;co=Port_Beta8TransformCostume(c,outfit,t);
   for(k=0;k<n;k++)if(ids[k]==t&&outfits[k]==co)break;
   if(k==n&&n<80){ids[n]=t;outfits[n++]=co;}
  }
 }
 return 0;
}
/* Round 211: the kind 3 of a transformation asks for a stage with the Moon, and it is the great apes' (the game's own data has it
   on nobody else). The added forms used it as if it were "the third step": a Super Saiyan 3, or the Full Control of R3, could only be
   taken under the Moon. BT3_MOON_LIST names them. */
int Port_FormNeedsMoon(int target,int costume){
 extern int Port_CharaKeepsHealth(int);static int listed;
 if(!listed){extern char *getenv(const char *);listed=1;if(getenv("BT3_MOON_LIST")){int c,o,j,t;unsigned char p[256];
  for(c=0;c<1200;c++)for(o=0;o<8;o++){if(!b8_outfit_param(c,o,p))continue;
   for(j=0;j<5;j++){int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(c,o,j,0),kind=j<4?p[0xa4+j]:Port_Beta8ExtraFormField(c,o,j,3);
    if(raw<0||raw==255||kind!=3)continue;t=Port_Beta8CostumeFormTarget(c,o,raw);
    fprintf(stderr,"bt3: moon list: %d:%d slot%d -> %d %s\n",c,o,j,t,Port_CharaKeepsHealth(t)||Port_Beta8SizeClass(t,o)==4?"ape":"FREE");}}}}
 return Port_CharaKeepsHealth(target)||Port_Beta8SizeClass(target,costume)==4;
}
int Port_Beta8SelectFormOwner(int id){if(id==317)return 62;if(id==119)return 118;if(id==592||id==593)return 195;if(id==594||id==595)return 197;if(id==603||id==604)return 602;if(id==606)return 605;if(id==608)return 607;if(id==609)return 444;if(id==611)return 610;if(id==613)return 17;if(id==614)return 170;if(id==615)return 7;if(id==617)return 616;if(id==619)return 618;if(id==67)return 66;if(id==329)return 73;if(id==255)return 285;if(id==285)return -1;if(id==326)return 323;if(id==327)return 324;if(id==328)return 190;if(id==318)return 29;if(id==139)return 317;if(id==266)return 319;if(id==311)return 29;if(id==316)return 12;if(id==312||id==313)return 39;if(id==314||id==315)return 73;if(id>=309&&id<=310)return 29;if(id>=302&&id<=305)return 161;if(id>=306&&id<=308)return 170;if(id>=621&&id<=623)return 620;if(id==295)return 91;if(id>=296&&id<=299)return 97;
if(mt_find(id)!=NULL)return mt_find(id)->owner;
if(sx_find(id)!=NULL)return sx_find(id)->owner;
if(id>=330&&id<=450){
    switch(id){
    case 330: case 396: case 397: return 408;
    case 419: case 420: case 421: case 332: case 344: case 363: case 364: return 418;
    case 377: case 401: return 422;
    case 346: case 424: case 348: case 349: case 366: case 425: return 423;
    case 446: case 354: case 358: return 445;
    case 436: case 437: case 438: case 439: case 350: case 404: return 435;
    case 441: case 442: case 443: case 411: return 440;
    case 355: case 357: return 426;
    case 360: case 417: return 359;
    case 448: case 331: case 342: case 430: return 447;
    case 450: case 431: case 432: case 433: case 384: return 449;
    case 352: return 351;
    case 368: return 367;
    case 370: case 400: return 369;
    case 372: return 371;
    case 374: return 373;
    case 378: return 427;
    case 343: case 413: case 414: return 429;
    case 380: case 381: case 382: return 379;
    case 406: case 407: return 444;
    case 416: return 410;
    case 390: case 391: return 389;
    case 403: case 405: return 394;
    case 386: return 385;
    case 388: case 387: return 415;
    case 336: return 337;
    case 334: case 339: case 340: case 341: case 353: case 361: return 345;
    default: return -1;
    }
}
static const int rows[][2]={{245,213},{292,291},{293,291},{294,291},{180,11},{191,66},{168,152},{173,118},{231,0},{188,77},{174,75},{176,73},{175,80},{228,71},{211,82},{196,121},{165,20},{232,1},{248,131},{217,131},{171,58},{200,3},{237,34},{202,34},{250,17},{166,51},{249,110},{172,110},{169,7},{233,7},{240,122},{236,122},{246,72},{243,81},{193,74},{227,64},{201,144},{54,110},{59,51},{160,159},{163,159},{182,13},{199,73},{244,29},{281,159},{282,178},{283,178},{284,13},{286,269},{287,260},{289,260},{290,269},{216,214},{218,214},{219,214},{220,215},{221,215},{222,215},{223,215},{225,224},{226,224},{229,224},{230,224},{235,234},{238,234},{239,234},{241,234}};int i;for(i=0;i<(int)(sizeof(rows)/sizeof(rows[0]));i++)if(rows[i][0]==id)return rows[i][1];return -1;}

/* Expand only gauge rows in native memory; no original common-file bytes change. */
int *Port_Beta8MultiverseGaugeRows(int *rows,int count){
 static int extended[2048*4];static const int donors[]={113,114,115,116,96,126,127,128,96,109,60,4,5,6,200,35,36,237,31,32,12,74,193,165,232,31,196,196,196,111,62,101,77,173,173,180,188,228,243};int i;
 if(!rows||count<291)return rows;
 memcpy(extended,rows,291*16);
 for(i=0;i<39;i++)memcpy(extended+(291+i)*4,rows+donors[i]*4,16);
 for(i=330;i<2048;i++){
  if(count>=2048&&rows[i*4]>0)memcpy(extended+i*4,rows+i*4,16);
  else memcpy(extended+i*4,rows+3*4,16);
 }
 Port_Beta8ApplyMemberStats(extended,2048); /* alias rows above 619 (Vegeta Majin 620..623) too */
 {const int yaj[]={30000,100000,100000,3};memcpy(extended+301*4,yaj,16);}
 return extended;
}

int Port_Beta8CostumeSelectable(int c,int slot){
if(c==338)return slot==0||slot==1; /* Mega Super Garlic Jr.: physical c2/c3 are Cacao 325 / Scarface 324 */
if(c==557)return slot==5; /* round 49: Trajes 7/8 removed */
if(c==733||c==749)return slot>=3&&slot<=5; /* round 142: Vegeta (GT) SSJ3, Trajes 4 to 6 */
if(c==736)return slot==4; /* round 49d: the Principe, Vegeta (Fin) Traje 5 only */
if(c==558)return slot>=4&&slot<8;
if(c==559)return slot==5;
if(c==560)return slot==5;
if(c==561)return slot==4||slot==5;
if(c==562||c==563)return slot==5||slot==6;
if(c==564)return slot>=3&&slot<=6; /* c4: Gohan (AF) SSJ3 (round 119: c5 / c6 too) */
if(c==613)return slot>=4&&slot<=6;
if(c==406)return slot>=0&&slot<4;
if(c==407||c==306)return slot>=0&&slot<2;
if(c==565)return slot==2;
if(c==566)return slot==3;
if(c==567)return slot==0||slot==2;
if(c==568)return slot==4;
if(c==569)return slot==5;
if(c==570)return slot==4;
if(c==572)return slot>=2&&slot<4;
if(c==573||c==574)return slot==3||slot==4;
if(c==575)return slot==4;
if(c==581)return slot<6; /* round 49c: the forms of the What If fighters, every Traje of theirs */
if(c==582)return slot<4;
if(c==583||c==584)return slot<3;
if(c==585)return slot==4;
if(c==587)return slot==1;
if(c==588)return slot==2;
if(c==596||c==597)return slot==0||slot==4;
if(c==389)return slot>=0&&slot<8;
if(c==390)return slot>=0&&slot<7;
if(c==359)return slot>=0&&slot<4;
if(c==426||c==355||c==357)return slot>=0&&slot<6;
if(r88_costume_count(c)>0)return slot>=0&&slot<r88_costume_count(c); /* Round 93: before the Super Expansion table (Dyspo) */
{const MultiverseCharInfo *mt=mt_find(c);if(mt!=NULL)return slot>=0&&slot<mt->costumes;}{const SuperExpCharInfo *sx=sx_find(c);if(c==805)return slot==3;if(sx!=NULL)return slot>=0&&slot<sx->costumes;}if((c==445||c==446)&&slot>=0&&slot<7)return 1;if(c==444&&slot>=0&&slot<5)return 1;if(c==170&&slot>=0&&slot<2)return 1;if(c>=620&&c<=623&&slot>=0&&slot<2)return 1;if((c==17||c==18||c==19)&&slot>=4&&slot<=6)return 1;if(c==112&&slot>=0&&slot<4)return 1;if(c>=440&&c<=443&&slot>=0&&slot<3)return 1;if((c==66||c==67)&&slot>=0&&slot<4)return 1;
if(c==71&&slot>=0&&slot<5)return 1;
if(c==128&&slot>=0&&slot<3)return 1;
if((c==122||c==240||c==236||c==38)&&slot>=0&&slot<3)return 1;if((c==81||c==243)&&slot>=0&&slot<4)return 1;if((c==74||c==193)&&slot>=0&&slot<3)return 1;if((c==110||c==53||c==249||c==172)&&slot>=0&&slot<4)return 1;if(((c>=435&&c<=439)||c==350||c==404)&&slot>=0&&slot<2)return 1;if((c==191||c==351||c==352||c==367||c==368||c==369||c==370||c==400||c==371||c==372)&&slot>=0&&slot<2)return 1;if(b25_is_goku_dbs(c)&&slot>=0&&slot<8)return 1;if(b25_is_vegeta_dbs(c)&&slot>=0&&slot<7)return 1;if((c==1||c==73||c==314||c==315||c==199||c==329)&&slot>=0&&slot<5)return 1;
if((c==159||c==160||c==163||c==281)&&slot>=0&&slot<6)return 1;
if(r88_costume_count(c)>0&&slot>=0&&slot<r88_costume_count(c))return 1; /* Round 88 */
if((c>=3&&c<=6)&&slot>=0&&slot<6)return B8CostumeSelectable(c,slot);
if((c>=17&&c<=19||c==21)&&slot>=0&&slot<4)return 1;
if((c==46||c==47)&&slot>=0&&slot<3)return 1;
if((c==44||c==45)&&slot>=0&&slot<4)return 1;
if((c>=48&&c<=50)&&slot>=0&&slot<3)return 1;
if(c==77&&slot>=0&&slot<5)return 1;
if(c==80&&slot>=0&&slot<6)return 1;
if((c==60||c==429)&&slot>=0&&slot<8)return 1; /* round 214: Traje 8 */
if(c==277&&slot>=0&&slot<6)return 1;
if((c==97||(c>=296&&c<=299))&&slot>=0&&slot<4)return 1; /* Round 72: King Cold Traje 4 selectable */
if(c==121&&slot>=0&&slot<5)return 1;
if((c>=131&&c<=133)&&slot>=0&&slot<5)return 1;if((c==29||(c>=91&&c<=94))&&slot>=0&&slot<6)return 1; /* Round 74: Frieza 92..94 keep Traje 6 (slot 5) instead of falling back to Traje 1 */if((c==71||c==80||(c>=105&&c<=108))&&slot>=0&&slot<4)return 1;if((c==75||c==190||c==31||c==32||c==33||c==195||c==197)&&slot>=0&&slot<3)return 1;if((c==323||c==324)&&slot>=0&&slot<3)return 1;return B8CostumeSelectable(c,slot);}
int Port_Beta8NextCostume(int c,int current,int delta,int count){return B8NextOwnedCostume(c,current,delta,count);}
/* Version label of costumes whose versions differ in identity or forms (shown after "Costume N"). */
const char *Port_Beta8CostumeLabel(int chara,int costume,int es){
 /* Round 93/94/90 */
 if(r93_is_hit_anime(chara,costume))return es?"Hit (Anime) - Salto Temporal con Progreso Puro":"Hit (Anime) - Time Skip with Pure Progress";
 if(chara==428)return es?"Hit (Manga) - Salto Temporal y Retraso del Tiempo":"Hit (Manga) - Time Skip and Time Lag";
 if(chara==544&&costume==2)return es?"Dyspo (Velocidad de la Luz Maxima)":"Dyspo (Maximum Light Speed)";
 if((chara==105||chara==106)&&costume==4)return es?"Solo Cell 1a forma":"Imperfect Cell only";
 if((chara==105||chara==106)&&costume==5)return es?"Cell 1a forma hasta Semiperfecto":"Imperfect up to Semi-Perfect Cell";
 /* Round 49: Goku (U.18) / Vegeta (U.18) Traje 5 are the pair that fuses into Gogeta (mod_multiverse.h, costume 4). */
 int gogeta=(chara>=451&&chara<=461)&&costume==4;
 if(chara==1&&costume==4)return es?"Kaioken hasta x50 (Estado x20)":"Kaioken up to x50 (State x20)";
 if(chara==408){static const char*e[4]={"Kaioken hasta x20 (Estado x10)","Kaioken hasta x20 - SSJ Falso","Kaioken hasta x50 (Estado x20)","Kaioken hasta x100 (Estado x50)"},*n[4]={"Kaioken up to x20 (State x10)","Kaioken up to x20 - False SSJ","Kaioken up to x50 (State x20)","Kaioken up to x100 (State x50)"};if(costume>=0&&costume<4)return es?e[costume]:n[costume];}
 if(r134_is_gt_copy(chara,costume)&&chara==7)return es?"GT experimentado - Estado Kaioken hasta x20, tambien en SSJ4 Full Power":"Seasoned GT - Kaioken State up to x20, SSJ4 Full Power too";
 if(chara==122&&costume==3)return es?"SSJ3 y SSJ4 Full Power - Sin fusion":"SSJ3 and SSJ4 Full Power - No fusion"; /* round 142 */
 if(chara==122&&costume==4)return es?"SSJ3 y SSJ4 Full Power - Fusion con Goku GT":"SSJ3 and SSJ4 Full Power - Fuses with Goku GT";
 if(chara==122&&costume==5)return es?"GT experimentado, SSJ3 y SSJ4 Full Power - Fusion con Goku GT T4":"Seasoned GT, SSJ3 and SSJ4 Full Power - Fuses with Goku GT Costume 4";
 if(chara==R135_ID_GOKU_BLACK_WHAT_IF&&costume>=0&&costume<8){static const char*const e[8]={"Zenkai normal - Estado Kaioken hasta x20","Zenkai Potenciado - Estado Kaioken hasta x20","Sin poder divino - Zenkai normal","Sin poder divino - Zenkai Potenciado","Black del manga - Sin SSJ4 ni Kaioken","Enmascarado - Sin poder divino - Zenkai normal","Ropa de Zamasu - Sin poder divino - Zenkai normal","Dogi roto - Sin SSJ4 ni Kaioken"},
  *const n[8]={"Normal Zenkai - Kaioken State up to x20","Enhanced Zenkai - Kaioken State up to x20","No divine power - Normal Zenkai","No divine power - Enhanced Zenkai","Manga Black - No SSJ4, no Kaioken","Masked - No divine power - Normal Zenkai","Zamasu's clothes - No divine power - Normal Zenkai","Torn gi - No SSJ4, no Kaioken"};return es?e[costume]:n[costume];}
 {const char*kl=kak_label(chara,costume,es);if(kl)return kl;} /* round 145 */
 {extern int Port_KaiokenCap(int,int);int kk=Port_KaiokenCap(chara,costume);if(kk>0){static char b[80];
   if(gogeta)snprintf(b,sizeof b,es?"Estado Kaioken hasta x%d - Fusion: Gogeta":"Kaioken State up to x%d - Fusion: Gogeta",kk);
   else snprintf(b,sizeof b,es?"Estado Kaioken hasta x%d":"Kaioken State up to x%d",kk);return b;}
 } /* round 30f */
 if(gogeta)return "Fusion: Gogeta";
 if(costume==3&&(chara==110||chara==53||chara==249||chara==172||chara==805))return es?"Goku y Vegeta del Universo 18 - Hasta Control Total":"Goku and Vegeta of Universe 18 - Up to Full Control"; /* round 209 */
 if(chara==34&&costume==4)return es?"Vegeta After - SSJ con Kaioken x20, Principe de la Destruccion":"Vegeta After - SSJ with Kaioken x20, Prince of Destruction";
 if(chara==524&&costume==2)return "Ginyu"; /* round 27: Tagoma Traje 3 */
 if(chara==524&&costume==3)return "Ginyu 90.000";
 if(chara==524&&costume==4)return "Ginyu 150 M";
 if(chara==524&&costume==5)return "Ginyu 1 MM";
 if(chara==524&&costume==6)return "Ginyu 8 MM";
 if(chara==754&&costume==1)return es?"Mec. Raichi Multiverse":"Raichi mech. Multiverse"; /* round 27: XXI and his thralls */
 if(chara==754&&costume==2)return es?"Mec. Raichi Total":"Raichi mech. Total";
 if(chara==754&&costume==3)return "20 B";
 if(chara==754&&costume==4)return es?"20 B Mec. Raichi Multiverse":"20 B Raichi mech. Multiverse";
 if(chara==754&&costume==5)return es?"20 B Mec. Raichi Total":"20 B Raichi mech. Total";
 if(chara==754&&costume==6)return es?"20 B Mec. Raichi Full Total":"20 B Raichi mech. Full Total"; /* ghosts up to the gods (level 6) */
 if(chara==277&&costume>=0&&costume<6){extern const char*Port_LycheeVersionLabel(int);return Port_LycheeVersionLabel(costume);}
 if(chara==652&&costume>=0&&costume<6){extern const char*Port_ShantsaCostumeLabel(int,int);return Port_ShantsaCostumeLabel(costume,es);} /* round 36: his version and how far his illusions reach */
 if(chara==97&&costume==3)return es?"Hasta Forma Final":"Up to Final Form"; /* Round 72 */
 if(chara==806&&costume==1)return es?"Hasta Forma Final":"Up to Final Form";
 if(chara==806&&costume==2)return es?"Hasta la 5a forma":"Up to the 5th form";
 if(chara==155){if(costume==0)return es?"Rejuvenecido":"Rejuvenated";if(costume==1)return es?"Anciano":"Old";}
 if(chara==287&&costume==1)return es?"Ojo Dominado":"Mastered Eye"; /* round 27: Super Gomah Traje 2, the Third Eye that cannot be torn off */
 if(chara==260||chara==287||chara==289){if(costume==0)return es?"Con forma gigante":"With giant form";if(costume==1)return es?"Sin forma gigante":"No giant form";}
 if(chara==323||chara==324||chara==326||chara==327){if(costume==0||costume==2)return es?"Sin Ozaru":"No Great Ape";if(costume==1)return es?"Con Ozaru":"With Great Ape";}
 /* Garlic Jr.: costumes 0..2 and the saga costume 4 are immortal (mod_exhaustion_native.inc garlic_immortal); costume 5 is the mortal saga version. */
 if(chara==118||chara==119||chara==173){
  if(costume>=0&&costume<=2&&chara!=173)return es?"Inmortal":"Immortal";
  if(chara==173&&costume>=0&&costume<=2)return es?"Inmortal":"Immortal";
  if(costume==4&&chara!=119)return es?"Saga Garlick Jr - Inmortal":"Saga Garlick Jr - Immortal";
  if(costume==5&&chara!=119)return "Saga Garlick Jr";
 }
 if(chara>=620&&chara<=623){if(costume==0)return es?"Hasta SSJ2":"Up to SSJ2";if(costume==1)return es?"Hasta SSJ3":"Up to SSJ3";}
 return NULL;
}

/* Separate R3-only fifth choice: native directional0..3 remain Left/Up/Right/Down. */
int Port_Beta8ExtraFormField(int source,int costume,int slot,int field){
 int bardock=B8BardockExtraField(source,slot,field);if(bardock>=0)return bardock;
 if(slot==4&&field>=0&&field<5){
  if(source==451){static const int g6[]={MT_R(456),1,0,3,255};return g6[field];}
  if(source==449||source==450){static const int g5[]={219,1,0,3,255};return g5[field];}
  if(source==435||source==436){static const int f5[]={185,1,0,3,255};return f5[field];}
 }
 return -1;
}
