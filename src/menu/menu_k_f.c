#ifdef PORT
#include "grand_individual.h"
#include "tag_tournament_port.h"
#include "plat_beta8.h"
#include "plat_stages.h"
#endif
#include "common.h"
#include "menu/menu_l.h"

/*
 * Bracket, 0x368068..0x36B3E0: the loader and the tournament logic of the bracket screen of Dragon World Tour
 * (progress mode 35). One object: its read-only data starts at 0x3B6FD0, 16-byte aligned after the previous
 * object's jump table (menu_k_e.c), and repeats "fl_guide_in" of menu_k_c.c. Was written as two chunks:
 * menu_k_f.c (Bracket_Load, 0x368068..0x368C18) and menu_l.c (the logic, 0x368C18..0x36B3E0). Every function takes
 * the bracket work area; this file sees it as LBracket of menu_l.h (same offsets as Bracket of menu_k.h, which
 * menu_k_b.c .. menu_k_e.c use). The work pointer gBracket (0x3B5918) is not this object's: it lies
 * before gTourBg (0x3B591C, menu_k_d.c) in .data, so an object linked before menu_k_d.c owns it (menu_k_b.c).
 *
 * The tree: 17 entrants. Entrants 0..15 play a knock-out of 15 matches (matches 0..7, 8..11, 12..13, 14); the
 * winner meets entrant 16, the seeded "boss", in match 15. Tree positions 0..15 are the leaves, 16..23, 24..27,
 * 28..29 the nodes of the first three rounds, 30 the boss, 31 the winner of match 14, 32 the champion.
 */

#define BK_RES(n) \
    res = (MTexRes *)MPACK_AT(b->res, n); \
    Res_RelocateOffsets(&res, res, res)

#ifdef PORT
static void *sBracketPortraitRaw[LTOUR_ENTRANT_MAX];
static MTexRes *sBracketPortraitRes[LTOUR_ENTRANT_MAX];
static s32 sBracketPortraitChara[LTOUR_ENTRANT_MAX],sBracketPortraitCostume[LTOUR_ENTRANT_MAX];
void Port_BracketFreePortraits(void){
 s32 i;for(i=0;i<LTOUR_ENTRANT_MAX;i++){
  Port_Beta8FreeSmallPortrait(sBracketPortraitRaw[i]);sBracketPortraitRaw[i]=NULL;sBracketPortraitRes[i]=NULL;
 }
}
static MTexRes *Port_BracketChip(LBracket *b,s32 entrant){
 s32 i,empty=-1,c=b->entrant[entrant].chara,k=b->entrant[entrant].costume;void *raw;MTexRes *res;
 for(i=0;i<LTOUR_ENTRANT_MAX;i++){
  if(sBracketPortraitRaw[i]&&sBracketPortraitChara[i]==c&&sBracketPortraitCostume[i]==k)return sBracketPortraitRes[i];
  if(!sBracketPortraitRaw[i]&&empty<0)empty=i;
 }
 if(empty>=0&&(raw=Port_Beta8LoadSmallPortrait(c,k))!=NULL){
  res=(MTexRes*)raw;Res_RelocateOffsets(&res,raw,raw);
  sBracketPortraitRaw[empty]=raw;sBracketPortraitRes[empty]=res;sBracketPortraitChara[empty]=c;sBracketPortraitCostume[empty]=k;return res;
 }
 if(c<0||c>=(s32)b->chips[0])c=0;
 return (MTexRes*)MPACK_AT(b->chips,c+1);
}
#else
#define Port_BracketChip(b,e) ((MTexRes*)MPACK_AT((b)->chips,(b)->entrant[e].chara+1))
#endif

/* Loads the tournament's archive and backdrop and creates the six movies and the windows. */
void Bracket_Load(LBracket *b) {
#ifdef PORT
    Port_BracketFreePortraits();
#endif
    u8 *bgTex[3];
    MTexRes *res = NULL;
    s32 i;

    if (b->pack == NULL) {
        b->pack = File_LoadSync(gProgress->baseFile + LTOUR_PROG->tour + 6, NULL, 0);
    }
    b->res = Sprite_Unpack(b->pack, NULL, NULL);

    /* title plate and banners */
    BK_RES(32);
    b->texTitle[18] = MTEX(res, 0);
    BK_RES(34);
    b->texTitle[20] = MTEX(res, 0);
    b->texTitle[22] = MTEX(res, 1);
    b->texTitle[19] = MTEX(res, 2);
    b->texTitle[21] = MTEX(res, 3);
    BK_RES(35);
    b->texTitle[17] = MTEX(res, 0);
    b->texTitle[15] = MTEX(res, 1);
    BK_RES(37);
    b->texTitle[16] = MTEX(res, 0);
    BK_RES(1);
    b->texTitle[0] = MTEX(res, 0);
    BK_RES(2);
    b->texTitle[28] = MTEX(res, 0);
    b->texTitle[30] = MTEX(res, 1);
    b->texTitle[27] = MTEX(res, 2);
    b->texTitle[29] = MTEX(res, 3);
    b->texTitle[35] = MTEX(res, 4);
    b->texTitle[34] = MTEX(res, 5);
    BK_RES(3);
    b->texTitle[23] = MTEX(res, 0);
    b->texTitle[24] = MTEX(res, 1);
    b->texTitle[26] = MTEX(res, 2);
    b->texTitle[31] = MTEX(res, 3);
    bgTex[0] = MTEX(res, 3);
    bgTex[2] = MTEX(res, 2);
    BK_RES(5);
    b->texTitle[9] = MTEX(res, 0);
    BK_RES(6);
    b->texTitle[37] = MTEX(res, 0);
    b->texTitle[33] = MTEX(res, 1);
    BK_RES(27);
    b->texTitle[36] = MTEX(res, 0);
    b->texTitle[32] = MTEX(res, 1);
    BK_RES(28);
    b->texTitle[2] = MTEX(res, 0);
    b->texTitle[4] = MTEX(res, 1);
    b->texTitle[6] = MTEX(res, 2);
    b->texTitle[8] = MTEX(res, 3);
    b->texTitle[1] = MTEX(res, 4);
    b->texTitle[3] = MTEX(res, 5);
    b->texTitle[5] = MTEX(res, 6);
    b->texTitle[7] = MTEX(res, 7);
    b->texTitle[25] = MTEX(res, 8);
    bgTex[1] = MTEX(res, 8);
    Flash_Create(&b->flash[LBRK_FL_TITLE], MPACK_AT(b->res, 4), b->texTitle);
    Flash_Play(&b->flash[LBRK_FL_TITLE], 1);
    if (gProgress->flags & MPROG_FLAG10) {
        Flash_GotoLabel(&b->flash[LBRK_FL_TITLE], "fl_title_in", 1);
    }

    /* backdrop: three of the title movie's textures go into its movie too */
    b->file = File_LoadSync(LTOUR_PROG->tour + 0x3C9, NULL, 0);
    TourBg_Init(b->file, LTOUR_PROG->tour, bgTex);

    /* the guide */
    switch (LTOUR_PROG->tour) {
    case LTOUR_BIG:
    case LTOUR_CELL:
        BK_RES(43);
        b->texGuide[0] = MTEX(res, 0);
        b->texGuide[2] = MTEX(res, 1);
        b->texGuide[1] = MTEX(res, 3);
        b->guideTex[0] = res;
        BK_RES(44);
        b->guideTex[1] = res;
        Flash_Create(&b->flash[LBRK_FL_GUIDE], MPACK_AT(b->res, 29), b->texGuide);
        break;
    case LTOUR_WORLD:
    case LTOUR_OTHERWORLD:
        BK_RES(43);
        b->texGuide[0] = MTEX(res, 0);
        b->texGuide[1] = MTEX(res, 1);
        Flash_Create(&b->flash[LBRK_FL_GUIDE], MPACK_AT(b->res, 29), b->texGuide);
        break;
    case LTOUR_YAMCHA:
        BK_RES(43);
        b->texGuide[0] = MTEX(res, 0);
        b->texGuide[2] = MTEX(res, 1);
        b->texGuide[1] = MTEX(res, 3);
        b->guideTex[0] = res;
        BK_RES(44);
        b->guideTex[1] = res;
        BK_RES(45);
        b->texGuide[6] = MTEX(res, 0);
        b->texGuide[8] = MTEX(res, 1);
        b->texGuide[7] = MTEX(res, 3);
        Flash_Create(&b->flash[LBRK_FL_GUIDE], MPACK_AT(b->res, 29), b->texGuide);
        break;
    }
    if (!(gProgress->flags & MPROG_FLAG10)) {
        Flash_Play(&b->flash[LBRK_FL_GUIDE], 1);
        Flash_GotoLabel(&b->flash[LBRK_FL_GUIDE], "fl_guide_in", 1);
    }

    /* the tree and the moving chips */
    BK_RES(7);
    b->texTree[25] = MTEX(res, 0);
    BK_RES(8);
    b->texTree[7] = MTEX(res, 0);
    b->texTree[8] = MTEX(res, 1);
    b->texMoveA[2] = MTEX(res, 0);
    b->texMoveA[3] = MTEX(res, 1);
    b->texMoveB[2] = MTEX(res, 0);
    b->texMoveB[3] = MTEX(res, 1);
    BK_RES(9);
    b->texTree[5] = MTEX(res, 0);
    b->texTree[4] = MTEX(res, 1);
    BK_RES(30);
    b->texTree[0] = MTEX(res, 0);
    b->texTree[1] = MTEX(res, 1);
    b->texTree[2] = MTEX(res, 2);
    b->texTree[3] = MTEX(res, 3);
    Flash_Create(&b->flash[LBRK_FL_TREE], MPACK_AT(b->res, 10), b->texTree);
    BK_RES(11);
    b->texMoveA[0] = MTEX(res, 0);
    b->texMoveB[0] = MTEX(res, 0);
    b->texMoveB[5] = MTEX(res, 1);
    BK_RES(12);
    b->texMoveA[5] = MTEX(res, 0);
    Flash_Create(&b->flash[LBRK_FL_MOVE_A], MPACK_AT(b->res, 13), b->texMoveA);
    Flash_Create(&b->flash[LBRK_FL_MOVE_B], MPACK_AT(b->res, 14), b->texMoveB);

    /* the versus panel */
    BK_RES(17);
    b->texVs[2] = MTEX(res, 0);
    BK_RES(18);
    b->texVs[7] = MTEX(res, 0);
    b->texVs[8] = MTEX(res, 2);
    b->texVs[9] = MTEX(res, 1);
    b->texVs[10] = MTEX(res, 3);
    BK_RES(19);
    b->texVs[1] = MTEX(res, 0);
    b->texVs[4] = MTEX(res, 1);
    BK_RES(20);
    b->texVs[3] = MTEX(res, 0);
    BK_RES(15);
    b->texVs[0] = MTEX(res, 0);
    b->texVs[11] = MTEX(res, 1);
    Flash_Create(&b->flash[LBRK_FL_VS], MPACK_AT(b->res, 16), b->texVs);
    if (gProgress->flags & MPROG_FLAG10) {
        Flash_Play(&b->flash[LBRK_FL_VS], 1);
        Flash_GotoLabel(&b->flash[LBRK_FL_VS], "fl_in", 1);
    }

    /* windows and text */
    b->msgText = MPACK_AT(b->res, 25);
    b->subtitles = MPACK_AT(b->res, 39);
    MsgWin_Init(MPACK_AT(b->res, 26), b->msgText, 0, 0);
    if (!(gProgress->flags & MPROG_FLAG10)) {
        MsgWin_Open();
    }
    Dialog_Init(MPACK_AT(b->res, 36), NULL, 0);
    GetWin_Init(MPACK_AT(b->res, 42), 1);
    b->nameText = MPACK_AT(b->res, 21);
    b->formText = MPACK_AT(b->res, 22);
#ifdef PORT
    {
        /* The bracket has its own text pack too, so the Yamu entry's name/power do not come from the
           versus/team select patches. */
        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(b->nameText, 210, "Spopovich");
        Port_TextPatch(b->nameText, 212, "Yamu");
        Port_TextPatch(b->formText, 210, "180");
        Port_TextPatch(b->formText, 212, "200");
    }
#endif
    b->chips = (u32 *)MPACK_AT(b->res, 23);
    for (i = 0; i < (s32)(b->chips[0]>0&&b->chips[0]<=1024?b->chips[0]:LCHR_CELL_MAX); i++) {
        res = (MTexRes *)MPACK_AT(b->chips, i + 1);
        Res_RelocateOffsets(&res, res, res);
    }
    b->grid = (LChrCell *)(MPACK_AT(b->res, 24) + 0x10);
    b->gridCount = b->res[b->res[24] >> 2];
    b->cpu = (LTourCpu *)MPACK_AT(b->res, 31);
    b->prize = (LTourPrize *)MPACK_AT(b->res, 41);
}

/*
 * Decides a match between two CPU entrants: a coin toss (Rand_Range(2)), the loser is marked, the winner takes the
 * match's tree position and its slot in the next match. If one of the two is already marked lost no toss is made
 * and the MARKED one moves on (the original's logic; it cannot happen, losers never reach a later match).
 */
void Bracket_PlayCpuMatch(LBracket *b, s32 match) {
    s32 win = 0;

    if (b->match_[match].flags & LTOUR_MATCH_DONE) {
        return;
    }
    if (b->entrant[b->match_[match].ent[0]].flags & LTOUR_ENT_PLAYER) {
        return;
    }
    if (b->entrant[b->match_[match].ent[1]].flags & LTOUR_ENT_PLAYER) {
        return;
    }
    if (b->entrant[b->match_[match].ent[0]].flags & LTOUR_ENT_LOST) {
        win = 0;
    } else if (b->entrant[b->match_[match].ent[1]].flags & LTOUR_ENT_LOST) {
        win = 1;
    } else {
        win = Rand_Range(2);
        b->entrant[b->match_[match].ent[win ^ 1]].flags |= LTOUR_ENT_LOST;
    }
    b->entrant[b->match_[match].ent[win]].pos = b->match_[match].pos;
    if (b->match_[match].flags & LTOUR_MATCH_TO_LEFT) {
        b->match_[b->match_[match].next].ent[0] = b->match_[match].ent[win];
    } else if (b->match_[match].flags & LTOUR_MATCH_TO_RIGHT) {
        b->match_[b->match_[match].next].ent[1] = b->match_[match].ent[win];
    }
    b->match_[match].flags |= LTOUR_MATCH_DONE;
}

/* How far the tree is scrolled (pixels) to show the match with view number `view`. */
s32 Bracket_GetViewX(s32 view) {
    switch (view) {
    case 0:
        return 0;
    case 1:
        return 0x50;
    case 2:
        return 0xC4;
    case 3:
        return 0x138;
    case 4:
        return 0x1AC;
    case 5:
        return 0x200;
    case 6:
        return 0x8A;
    case 7:
        return 0x172;
    case 8:
        return 0x16;
    case 9:
        return 0x1E4;
    case 10:
        return 0x100;
    case 11:
        return 0x32;
    }
    return 0;
}

/* x of tree position `pos` inside the tree movie. */
s32 Bracket_GetPosX(s32 pos) {
    switch (pos) {
    case 0:
        return 0x33;
    case 1:
        return 0x6D;
    case 2:
        return 0xA7;
    case 3:
        return 0xE1;
    case 4:
        return 0x11B;
    case 5:
        return 0x155;
    case 6:
        return 0x18F;
    case 7:
        return 0x1C9;
    case 8:
        return 0x203;
    case 9:
        return 0x23D;
    case 10:
        return 0x277;
    case 11:
        return 0x2B1;
    case 12:
        return 0x2EB;
    case 13:
        return 0x325;
    case 14:
        return 0x35F;
    case 15:
        return 0x399;
    case 16:
        return 0x50;
    case 17:
        return 0xC4;
    case 18:
        return 0x137;
    case 19:
        return 0x1AB;
    case 20:
        return 0x21F;
    case 21:
        return 0x293;
    case 22:
        return 0x306;
    case 23:
        return 0x37A;
    case 24:
        return 0x8A;
    case 25:
        return 0x171;
    case 26:
        return 0x259;
    case 27:
        return 0x340;
    case 28:
        return 0xFD;
    case 29:
        return 0x2CC;
    case 30:
        return 0x54;
    case 31:
        return 0x1E5;
    case 32:
        return 0x11E;
    }
    return 0;
}

/* y of tree position `pos`: one height per round. */
s32 Bracket_GetPosY(s32 pos) {
    switch (pos) {
    case 0:
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
    case 11:
    case 12:
    case 13:
    case 14:
    case 15:
        return 0x10D;
    case 16:
    case 17:
    case 18:
    case 19:
    case 20:
    case 21:
    case 22:
    case 23:
        return 0xDC;
    case 24:
    case 25:
    case 26:
    case 27:
        return 0xC9;
    case 28:
    case 29:
        return 0xA7;
    case 30:
    case 31:
        return 0x89;
    case 32:
        return 0x67;
    }
    return 0;
}

/* Builds the fixed table of the 16 matches. */
void Bracket_InitMatches(LBracket *b) {
    memset(b->match_, 0, sizeof(b->match_));
    b->match_[0].ent[0] = 0;
    b->match_[0].ent[1] = 1;
    b->match_[1].ent[0] = 2;
    b->match_[1].ent[1] = 3;
    b->match_[2].ent[0] = 4;
    b->match_[2].ent[1] = 5;
    b->match_[3].ent[0] = 6;
    b->match_[3].ent[1] = 7;
    b->match_[4].ent[0] = 8;
    b->match_[4].ent[1] = 9;
    b->match_[5].ent[0] = 10;
    b->match_[5].ent[1] = 11;
    b->match_[6].ent[0] = 12;
    b->match_[6].ent[1] = 13;
    b->match_[7].ent[0] = 14;
    b->match_[7].ent[1] = 15;
    b->match_[15].ent[0] = 16;

    b->match_[0].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[0].next = 8;
    b->match_[0].pos = 16;
    b->match_[0].vsAnim = 0;
    b->match_[0].view = 0;
    b->match_[0].winAnim = 0;
    b->match_[1].flags = LTOUR_MATCH_TO_RIGHT;
    b->match_[1].next = 8;
    b->match_[1].pos = 17;
    b->match_[1].vsAnim = 0;
    b->match_[1].view = 0;
    b->match_[1].winAnim = 0;
    b->match_[2].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[2].next = 9;
    b->match_[2].pos = 18;
    b->match_[2].vsAnim = 0;
    b->match_[2].view = 1;
    b->match_[2].winAnim = 0;
    b->match_[3].flags = LTOUR_MATCH_TO_RIGHT;
    b->match_[3].next = 9;
    b->match_[3].pos = 19;
    b->match_[3].vsAnim = 0;
    b->match_[3].view = 2;
    b->match_[3].winAnim = 0;
    b->match_[4].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[4].next = 10;
    b->match_[4].pos = 20;
    b->match_[4].vsAnim = 0;
    b->match_[4].view = 3;
    b->match_[4].winAnim = 0;
    b->match_[5].flags = LTOUR_MATCH_TO_RIGHT;
    b->match_[5].next = 10;
    b->match_[5].pos = 21;
    b->match_[5].vsAnim = 0;
    b->match_[5].view = 4;
    b->match_[5].winAnim = 0;
    b->match_[6].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[6].next = 11;
    b->match_[6].pos = 22;
    b->match_[6].vsAnim = 0;
    b->match_[6].view = 5;
    b->match_[6].winAnim = 0;
    b->match_[7].flags = LTOUR_MATCH_TO_RIGHT | LTOUR_MATCH_ROUND_END;
    b->match_[7].next = 11;
    b->match_[7].pos = 23;
    b->match_[7].vsAnim = 0;
    b->match_[7].view = 5;
    b->match_[7].winAnim = 0;
    b->match_[8].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[8].next = 12;
    b->match_[8].pos = 24;
    b->match_[8].vsAnim = 1;
    b->match_[8].view = 0;
    b->match_[8].winAnim = 1;
    b->match_[9].flags = LTOUR_MATCH_TO_RIGHT;
    b->match_[9].next = 12;
    b->match_[9].pos = 25;
    b->match_[9].vsAnim = 1;
    b->match_[9].view = 6;
    b->match_[9].winAnim = 1;
    b->match_[10].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[10].next = 13;
    b->match_[10].pos = 26;
    b->match_[10].vsAnim = 1;
    b->match_[10].view = 7;
    b->match_[10].winAnim = 1;
    b->match_[11].flags = LTOUR_MATCH_TO_RIGHT | LTOUR_MATCH_ROUND_END;
    b->match_[11].next = 13;
    b->match_[11].pos = 27;
    b->match_[11].vsAnim = 1;
    b->match_[11].view = 5;
    b->match_[11].winAnim = 1;
    b->match_[12].flags = LTOUR_MATCH_TO_LEFT;
    b->match_[12].next = 14;
    b->match_[12].pos = 28;
    b->match_[12].vsAnim = 2;
    b->match_[12].view = 8;
    b->match_[12].winAnim = 2;
    b->match_[13].flags = LTOUR_MATCH_TO_RIGHT | LTOUR_MATCH_ROUND_END;
    b->match_[13].next = 14;
    b->match_[13].pos = 29;
    b->match_[13].vsAnim = 2;
    b->match_[13].view = 9;
    b->match_[13].winAnim = 2;
    b->match_[14].flags = LTOUR_MATCH_TO_RIGHT | LTOUR_MATCH_ROUND_END;
    b->match_[14].next = 15;
    b->match_[14].pos = 31;
    b->match_[14].vsAnim = 3;
    b->match_[14].view = 10;
    b->match_[14].winAnim = 3;
    b->match_[15].flags = LTOUR_MATCH_FINAL | LTOUR_MATCH_ROUND_END;
    b->match_[15].pos = 32;
    b->match_[15].vsAnim = 4;
    b->match_[15].view = 11;
    b->match_[15].winAnim = 4;
}

/* 1 when no entrant chosen by a player is still in the tournament. */
s32 Bracket_IsPlayerOut(LBracket *b) {
    s32 i;

    for (i = 0; i < LTOUR_ENTRANT_MAX; i++) {
        if ((b->entrant[i].flags & LTOUR_ENT_PLAYER) && !(b->entrant[i].flags & LTOUR_ENT_LOST)) {
            break;
        }
    }
    return i == LTOUR_ENTRANT_MAX;
}

/*
 * Fills the 17 entrants: the players' choices from gProgress first, then random characters of the grid whose cost
 * fits the level (level 0: below 4, level 1: below 8, level 2: 7 or more; given up after 15 misses in a row), no
 * character twice and never the boss. The boss (entrant 16) depends on the tournament.
 */
#ifdef PORT
extern unsigned Port_TagTourRandomIndex(unsigned);
extern int Port_TournamentEligible(int,int);
extern void Port_WorldFinalSeed(int team);
extern int Port_TournamentCompose(const int *,int);
#endif
void Bracket_FillEntrants(LBracket *b) {
    s32 miss = 0;
    s32 boss = -1;
    s32 i;

#ifdef PORT
    if(Port_TagTourActive()&&Port_TagTourConfig(2)==4){
        int used[17]={0},id;for(i=0;i<LTOUR_PROG->entryNum;i++){memcpy(&b->entrant[i],&LTOUR_PROG->entrant[i],sizeof(LTourEntrant));if((b->entrant[i].unk2&0xFF00)==0x5400)used[b->entrant[i].unk2&255]=1;}
        if(!Port_TagTourSeed(NULL,0,0x59414d43u+(unsigned)Rand_Range(65536))){Port_TagTourCancel();return;}
        for(i=0;i<17;i++){struct TTTeam team;if(i<LTOUR_PROG->entryNum)id=b->entrant[i].unk2-0x5400;else{for(id=0;id<17&&used[id];id++);if(id>=17){Port_TagTourCancel();return;}used[id]=1;memset(&b->entrant[i],0,sizeof(b->entrant[i]));}
            if(i==16)Port_WorldFinalSeed(id);
            if(!Port_TagTourTeam(id,&team)){Port_TagTourCancel();return;}b->entrant[i].unk2=0x5400+id;b->entrant[i].chara=team.fighter[0].character;b->entrant[i].costume=team.fighter[0].costume;memcpy(b->entrant[i].item.id,team.fighter[0].items,sizeof(team.fighter[0].items));}
        b->entrant[16].pos=30;b->entrant[16].flags|=LTOUR_ENT_BOSS;return;
    }
#endif
    switch (LTOUR_PROG->tour) {
    case LTOUR_WORLD:
        boss = Rand_Range(2) ? 0x42 : 0x38;
        break;
    case LTOUR_BIG:
        boss = 0x37;
        break;
    case LTOUR_CELL:
        boss = Rand_Range(2) ? 0x6B : 0x6C;
        break;
    case LTOUR_OTHERWORLD:
        boss = Rand_Range(2) ? 0x3D : 6;
        break;
    case LTOUR_YAMCHA:
        boss = 0x1A;
        break;
    }
    for (i = 0; i < LTOUR_ENTRANT_MAX; i++) {
        LChrCell *cell;
        s32 chara;
        s32 j;

        if (i < LTOUR_PROG->entryNum) {
            memcpy(&b->entrant[i], &LTOUR_PROG->entrant[i], sizeof(LTourEntrant));
        } else {
            for (;;) {
                /* written as integer arithmetic: `&b->grid[n]` adds the two operands the other way round */
                cell = (LChrCell *)(Rand_Range(b->gridCount) * sizeof(LChrCell) + (u32)b->grid);
                if (cell->id <= LCHR_ID_MAX
#ifdef PORT
                    || Port_Beta8HasEntry(cell->id)
#endif
                ) {
                    chara = cell->id;
                    break;
                }
            }
            if (cell->formCount != 0) {
                chara = cell->form[Rand_Range(cell->formCount)];
            }
            if (LTOUR_PROG->level == 0) {
                if (ChrTbl_GetCost(chara) >= 4 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            } else if (LTOUR_PROG->level == 1) {
                if (ChrTbl_GetCost(chara) >= 8 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            } else {
                if (ChrTbl_GetCost(chara) < 7 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            }
            if (i > 0) {
                for (j = 0; j < i; j++) {
                    if (b->entrant[j].chara == chara) {
                        break;
                    }
                }
                if (j != i) {
                    i--;
                    continue;
                }
            }
            if (boss != -1 && boss == chara) {
                i--;
                continue;
            }
            miss = 0;
            b->entrant[i].chara = chara;
        }
    }
#ifdef PORT
    if(Port_TagTourActive()){
        struct TTFighter roster[17];int used[17]={0},n;
        for(n=0;n<17;n++){memset(&roster[n],0,sizeof(roster[n]));roster[n].character=b->entrant[n].chara;roster[n].costume=b->entrant[n].costume;
            if((b->entrant[n].unk2&0xFF00)==0x5400)used[b->entrant[n].unk2&255]=1;}
        if(Grand_Count()){
            extern int Port_ExtraCharaOk(int,char *,int);
            static int catalog[2048],usedChara[2048];int total=0; /* merge: our roster ids reach past 330 */
            char why[160];
            memset(usedChara,0,sizeof(usedChara));
            if((unsigned)b->entrant[0].chara<2048u)usedChara[b->entrant[0].chara]=1;
            for(int cell=0;cell<b->gridCount && total<2048;cell++){
                LChrCell *entry=&b->grid[cell];
                for(int form=-1;form<entry->formCount && form<7;form++){
                    int id=form<0?entry->id:entry->form[form];
                    if(id<0||id>=2048||usedChara[id]||(id>LCHR_ID_MAX&&!Port_Beta8HasEntry(id)))continue;
                    usedChara[id]=1;
                    if(Port_ExtraCharaOk(id,why,sizeof(why)))catalog[total++]=id;
                }
            }
            Grand_Seed(catalog,total,1+Port_TagTourRandomIndex(0xfffffffeu));
            if(!Grand_Count()){Port_TagTourCancel();return;}
        }
        if(!Port_TagTourSeed(roster,17,1+Port_TagTourRandomIndex(0xfffffffeu))){Port_TagTourCancel();return;}
        if(!Grand_Count()){
            extern int Port_ExtraCharaOk(int,char *,int);
            int catalog[1024],total=0,seen[1024]={0}; /* merge: our roster ids reach past 330 */
            char why[160];
            for(int i=0;i<b->gridCount && total<TT_CHARACTERS;i++){ /* Port_TournamentCompose accepts up to TT_CHARACTERS entries */
                LChrCell *family=&b->grid[i];
                if(family->id<0 || family->id>=1024)continue;
                int forms=family->formCount<7?family->formCount:7;
                int first=Port_TagTourRandomIndex(forms+1);
                for(int k=0;k<=forms;k++){
                    int index=(first+k)%(forms+1);
                    int id=index?family->form[index-1]:family->id;
                    if(id<0 || id>=1024 || seen[id] || id==boss)continue;
                    if(id>LCHR_ID_MAX && !Port_Beta8HasEntry(id))continue;
                    if(!Port_ExtraCharaOk(id,why,sizeof(why)))continue;
                    seen[id]=1;catalog[total++]=id;
                }
            }
            if(!Port_TournamentCompose(catalog,total)){Port_TagTourCancel();return;}
        }
        for(n=0;n<17;n++){struct TTTeam team;int id;
            if((b->entrant[n].unk2&0xFF00)==0x5400)id=b->entrant[n].unk2&255;
            else{for(id=0;id<17&&used[id];id++);if(id>=17){Port_TagTourCancel();return;}used[id]=1;}
            if(n==16)Port_WorldFinalSeed(id);
            Port_TagTourTeam(id,&team);b->entrant[n].unk2=0x5400+id;b->entrant[n].chara=team.fighter[0].character;b->entrant[n].costume=team.fighter[0].costume;
            memcpy(b->entrant[n].item.id,team.fighter[0].items,sizeof(team.fighter[0].items));
        }
        b->entrant[16].pos=30;b->entrant[16].flags|=LTOUR_ENT_BOSS;return;
    }
#endif
    if (boss != -1) {
        b->entrant[16].pos = 30;
        b->entrant[16].chara = boss;
        b->entrant[16].flags |= LTOUR_ENT_BOSS;
    }
}

/* Shuffles the 16 first-round entrants, puts a player to the left of a CPU in each pair, numbers the leaves. */
void Bracket_ShuffleEntrants(LBracket *b) {
    LTourEntrant tmp;
    s32 i;

    for (i = 0; i < 16; i++) {
        s32 r = Rand_Range(16);

        tmp = b->entrant[r];
        b->entrant[r] = b->entrant[i];
        b->entrant[i] = tmp;
    }
    for (i = 0; i < 16; i += 2) {
        if (!(b->entrant[i].flags & LTOUR_ENT_PLAYER) && (b->entrant[i + 1].flags & LTOUR_ENT_PLAYER)) {
            tmp = b->entrant[i + 1];
            b->entrant[i + 1] = b->entrant[i];
            b->entrant[i] = tmp;
        }
    }
    for (i = 0; i < 16; i++) {
        b->entrant[i].pos = i;
    }
}

/* Gives the seventeen chips of the tree movie the entrants' small pictures. */
void Bracket_SetChipTex(LBracket *b) {
    s32 tbl[LTOUR_ENTRANT_MAX] = {6, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24};
    s32 i;

    for (i = 0; i < LTOUR_ENTRANT_MAX; i++) {
        b->texTree[tbl[i]] = MTEX(Port_BracketChip(b,i), 0);
    }
}

/* Plays the CPU-only matches in order until the current round's last match is passed. */
void Bracket_PlayCpuMatches(LBracket *b) {
    s32 round = 0;
    s32 i;

    for (i = 0; i < LTOUR_MATCH_MAX; i++) {
        if ((b->entrant[b->match_[i].ent[0]].flags & LTOUR_ENT_PLAYER) ||
            (b->entrant[b->match_[i].ent[1]].flags & LTOUR_ENT_PLAYER)) {
            if (b->match_[i].flags & LTOUR_MATCH_ROUND_END) {
                round++;
                if (b->round < round) {
                    return;
                }
            }
        } else {
            Bracket_PlayCpuMatch(b, i);
            if (b->match_[i].flags & LTOUR_MATCH_ROUND_END) {
                round++;
                if (b->round < round) {
                    return;
                }
            }
        }
    }
}

/* Steps to the next match with a player in it; a round's last match starts the "round over" speech. */
void Bracket_NextMatch(LBracket *b) {
    do {
        if (b->match_[b->match].flags & LTOUR_MATCH_ROUND_END) {
            gProgress->flags &= ~MPROG_FLAG20;
            b->round++;
            if (b->round < LTOUR_ROUND_NUM) {
                b->seq = LBRK_SEQ_ROUND_END;
            }
        }
        b->match++;
        if (b->entrant[b->match_[b->match].ent[0]].flags & LTOUR_ENT_PLAYER) {
            break;
        }
    } while (b->match < 15 && !(b->entrant[b->match_[b->match].ent[1]].flags & LTOUR_ENT_PLAYER));
}

/*
 * Takes over the result of the battle. The pad side is battle side 0: the left entrant when it is a player, else
 * the right one. The loser is marked only while Bracket_IsPlayerOut looks (the mark is taken back at once; the
 * result sequence sets it for good), the winner keeps its remaining health.
 */
void Bracket_ApplyResult(LBracket *b) {
    s32 flags = BattleResult_GetFlags();
    LBattleResult *res = BattleResult_GetPtr();
#ifdef PORT
    if(Port_TagTourActive()&&(flags&3))Port_TagTourResult((flags&1)?0:1);
#endif

    if (flags & 1) {
        if (b->entrant[b->match_[b->match].ent[0]].flags & LTOUR_ENT_PLAYER) {
            b->entrant[b->match_[b->match].ent[1]].flags |= LTOUR_ENT_LOST;
            b->winSide = 0;
            b->flags |= LBRK_RESULT;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= LBRK_PLAYER_OUT;
            }
            b->entrant[b->match_[b->match].ent[0]].health = res->health[0];
            b->entrant[b->match_[b->match].ent[1]].flags ^= LTOUR_ENT_LOST;
        } else {
            b->entrant[b->match_[b->match].ent[0]].flags |= LTOUR_ENT_LOST;
            b->winSide = 1;
            b->flags |= LBRK_RESULT;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= LBRK_PLAYER_OUT;
            }
            b->entrant[b->match_[b->match].ent[1]].health = res->health[0];
            b->entrant[b->match_[b->match].ent[0]].flags ^= LTOUR_ENT_LOST;
        }
    } else if (flags & 2) {
        if (b->entrant[b->match_[b->match].ent[0]].flags & LTOUR_ENT_PLAYER) {
            b->entrant[b->match_[b->match].ent[0]].flags |= LTOUR_ENT_LOST;
            b->winSide = 1;
            b->flags |= LBRK_RESULT;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= LBRK_PLAYER_OUT;
            }
            b->entrant[b->match_[b->match].ent[1]].health = res->health[1];
            b->entrant[b->match_[b->match].ent[0]].flags ^= LTOUR_ENT_LOST;
        } else {
            b->entrant[b->match_[b->match].ent[1]].flags |= LTOUR_ENT_LOST;
            b->winSide = 0;
            b->flags |= LBRK_RESULT;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= LBRK_PLAYER_OUT;
            }
            b->entrant[b->match_[b->match].ent[0]].health = res->health[1];
            b->entrant[b->match_[b->match].ent[1]].flags ^= LTOUR_ENT_LOST;
        }
    }
    b->entrant[b->match_[b->match].ent[0]].flags &= ~LTOUR_ENT_HIDDEN;
    b->entrant[b->match_[b->match].ent[1]].flags &= ~LTOUR_ENT_HIDDEN;
    b->match_[b->match].flags |= LTOUR_MATCH_DONE;
}

#ifdef PORT
int Port_TagTourCpuMatch(LBracket *b){
    struct TTTeam a,c;
    int l=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
    int r=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
    return Port_TagTourTeam(l,&a)&&Port_TagTourTeam(r,&c)&&!a.human&&!c.human;
}
void Port_TagTourSkip(LBracket *b){
    int left=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
    int right=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
    int win=Rand_Range(2),lose=b->match_[b->match].ent[1-win];
    if(!Port_TagTourCpuMatch(b)||!Port_TagTourMatch(left,right,0))return;
    Port_TagTourResult(win);b->winSide=win;
    b->entrant[lose].flags|=LTOUR_ENT_LOST;
    if(Bracket_IsPlayerOut(b))b->flags|=LBRK_PLAYER_OUT;
    b->entrant[lose].flags&=~LTOUR_ENT_LOST;
    b->match_[b->match].flags|=LTOUR_MATCH_DONE;
    Bracket_StartWin(b);
}

#endif

/* Starts the movie of the current match's two chips meeting, and starts loading their large pictures. */
void Bracket_StartVs(LBracket *b) {
    char name[64];
    MFlash *flash = &b->flash[1];
    MTexRes *res;

    b->loadState = LBRK_LOAD_REQUEST;
    b->flags |= LBRK_MOVE_A;
    res = Port_BracketChip(b,b->match_[b->match].ent[0]);
    b->texMoveA[1] = MTEX(res, 0);
    res = Port_BracketChip(b,b->match_[b->match].ent[1]);
    b->texMoveA[4] = MTEX(res, 0);
    b->scroll = -(f32)Bracket_GetViewX(b->match_[b->match].view);
    Flash_SetOffset(&b->flash[0], b->scroll, 0);
    b->entrant[b->match_[b->match].ent[0]].flags |= LTOUR_ENT_HIDDEN;
    b->entrant[b->match_[b->match].ent[1]].flags |= LTOUR_ENT_HIDDEN;
    Flash_Play(flash, 1);
    sprintf(name, "fr_vs_action_%d", b->match_[b->match].vsAnim + 1);
    Flash_GotoLabel(flash, name, 1);
}

/* Starts the movie of the winner's chip moving up to the next node. */
void Bracket_StartWin(LBracket *b) {
    char name[64];
    MFlash *flash = &b->flash[2];
    MTexRes *res;

    b->flags |= LBRK_MOVE_B;
    res = Port_BracketChip(b,b->match_[b->match].ent[0]);
    b->texMoveB[1] = MTEX(res, 0);
    res = Port_BracketChip(b,b->match_[b->match].ent[1]);
    b->texMoveB[4] = MTEX(res, 0);
    b->scroll = -(f32)Bracket_GetViewX(b->match_[b->match].view);
    Flash_SetOffset(&b->flash[0], b->scroll, 0);
    b->entrant[b->match_[b->match].ent[0]].flags |= LTOUR_ENT_HIDDEN;
    b->entrant[b->match_[b->match].ent[1]].flags |= LTOUR_ENT_HIDDEN;
    Flash_Play(flash, 1);
    sprintf(name, b->winSide != 0 ? "fr_win_action_%dR" : "fr_win_action_%dL", b->match_[b->match].winAnim + 1);
    Flash_GotoLabel(flash, name, 1);
}

/* One step of the background loader of the two fighters' large pictures (files 0x2F9 + character). */
/* Size of the bracket's unpacked picture buffers (menu_k_b.c allocates imageRes[] with it). */
#define LBRK_IMAGE_RAW_BYTES 0x20800

/* A compressed picture whose header promises more than the buffers hold must never be decoded: Bpe_Decode has no
   limit and writes on past the end (Power Scale, 28-10: some fighter/costume pictures crashed the bracket). Such a
   picture is replaced by the game's own large picture of the character (file 0x2F9 + character; 0 for added
   fighters), loaded at once. */
static void Bracket_UnpackImage(LBracket *b, s32 side) {
    s32 *head = (s32 *)b->imageFile[side];
    s32 chara = b->entrant[b->match_[b->match].ent[side]].chara;

    if (head[0] <= 0 || head[0] > LBRK_IMAGE_RAW_BYTES || head[1] <= 0 || head[1] > MCHAR_FACE_PACKED_BYTES - 8) {
        File_LoadSync((chara <= 160 ? chara : 0) + 0x2F9, b->imageFile[side], MCHAR_FACE_PACKED_BYTES);
        if (head[0] <= 0 || head[0] > LBRK_IMAGE_RAW_BYTES || head[1] <= 0 || head[1] > MCHAR_FACE_PACKED_BYTES - 8) {
            File_LoadSync(0x2F9, b->imageFile[side], MCHAR_FACE_PACKED_BYTES);
        }
    }
    Sprite_Unpack(b->imageFile[side], b->imageRes[side], NULL);
}

void Bracket_UpdateImages(LBracket *b) {
    s32 chara[2];
    MTexRes *res;
    s32 *p = chara; /* through a pointer: `memset(chara, 0, 8)` is expanded in line, the original calls memset */

    memset(p, 0, 8);
    switch (b->loadState) {
    case LBRK_LOAD_REQUEST:
        b->texVs[6] = NULL;
        b->texVs[5] = NULL;
        chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
        chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
        File_CancelRequests();
        File_Request(Port_Beta8PortraitResolve(chara[0],b->entrant[b->match_[b->match].ent[0]].costume,(chara[0]<=160?chara[0]:0)+0x2F9), b->imageFile[0], MCHAR_FACE_PACKED_BYTES);
        File_Request(Port_Beta8PortraitResolve(chara[1],b->entrant[b->match_[b->match].ent[1]].costume,(chara[1]<=160?chara[1]:0)+0x2F9), b->imageFile[1], MCHAR_FACE_PACKED_BYTES);
        b->loadState = LBRK_LOAD_READ;
        break;
    case LBRK_LOAD_READ:
        if (File_UpdateRequests()) {
            b->loadState = LBRK_LOAD_UNPACK;
        }
        break;
    case LBRK_LOAD_UNPACK:
        Bracket_UnpackImage(b, 0);
        Bracket_UnpackImage(b, 1);
        res = b->imageRes[0];
        Res_RelocateOffsets(&res, res, res);
        b->texVs[6] = MTEX(res, 0);
        res = b->imageRes[1];
        Res_RelocateOffsets(&res, res, res);
        b->texVs[5] = MTEX(res, 0);
        b->flags |= LBRK_IMAGES;
        b->loadState = 0;
        break;
    }
}

/* Loads the two fighters' large pictures at once (when the screen comes back from a battle). */
void Bracket_LoadImages(LBracket *b) {
    s32 chara[2];
    MTexRes *res;
    s32 *p = chara; /* through a pointer: `memset(chara, 0, 8)` is expanded in line, the original calls memset */

    memset(p, 0, 8);
    chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
    chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
    File_LoadSync(Port_Beta8PortraitResolve(chara[0],b->entrant[b->match_[b->match].ent[0]].costume,(chara[0]<=160?chara[0]:0)+0x2F9), b->imageFile[0], MCHAR_FACE_PACKED_BYTES);
    File_LoadSync(Port_Beta8PortraitResolve(chara[1],b->entrant[b->match_[b->match].ent[1]].costume,(chara[1]<=160?chara[1]:0)+0x2F9), b->imageFile[1], MCHAR_FACE_PACKED_BYTES);
    Bracket_UnpackImage(b, 0);
    Bracket_UnpackImage(b, 1);
    res = b->imageRes[0];
    Res_RelocateOffsets(&res, res, res);
    b->texVs[6] = MTEX(res, 0);
    res = b->imageRes[1];
    Res_RelocateOffsets(&res, res, res);
    b->texVs[5] = MTEX(res, 0);
}

/* Draws a random stage among the unlocked ones of a list: 8 stages for the Yamcha Game, 23 for the others. */
s32 Bracket_PickStage(s32 yamcha) {
    s32 list[36];
    s32 count = 0;
    u32 i;

    if (yamcha) {
        s32 tbl[8] = {2, 3, 7, 8, 13, 16, 18, 34};

        for (i = 0; i < 8; i++) {
            if ((LSAVE->stageBits >> tbl[i]) & 1) {
                list[count] = tbl[i];
                count++;
            }
        }
        return list[Rand_Range(count)];
    } else {
        s32 tbl[23] = {0, 1, 5, 9, 10, 11, 12, 14, 15, 17, 19, 20, 21, 22, 23, 24, 25, 26, 29, 30, 31, 32, 33};

        for (i = 0; i < 23; i++) {
            if ((LSAVE->stageBits >> tbl[i]) & 1) {
                list[count] = tbl[i];
                count++;
            }
        }
        return list[Rand_Range(count)];
    }
}

/*
 * The battle hand-off: sets up the current match. A player is always battle side 0 on pad 0; a second player is
 * side 1 on pad 1 (split screen), a CPU is side 1 with the level and items of the table [level][round]. In the
 * Cell Games the players' health carries over from the last battle plus 20, capped at 100.
 */
void Bracket_SetupBattle(LBracket *b) {
    s32 chara[2];
    s32 costume[2];
    LItemSet item[2];
    f32 health[2];
    s32 stage = 0;
    s32 bgm = 0;
    s32 announcer = 0;
    s32 screenMode;
    s32 i;

    Battle_ClearWork();
#ifdef PORT
    if(Grand_Count()){
        int arena=PortStages_GrandTournamentIsland();
        BattleSetup_SetRule(0,4,Rand_Range(9)+8,0,5,arena>=0?arena:Bracket_PickStage(0),1);
        for(int side=0;side<2;side++){
            struct TTFighter fighter;
            Grand_Fighter(side,&fighter);
            BattleSetup_SetSide(side,Grand_Human(side)?0:2,side,1,1,1,0,0);
            BattleSetup_SetMember(side,0,fighter.character,fighter.costume,0,
                b->cpu[LTOUR_PROG->level*LTOUR_ROUND_NUM+b->round].cpuLevel,100.f,fighter.items);
        }
        BattleSetup_Finish();return;
    }
#endif
    if (b->entrant[b->match_[b->match].ent[0]].flags & LTOUR_ENT_PLAYER) {
        if (b->entrant[b->match_[b->match].ent[1]].flags & LTOUR_ENT_PLAYER) {
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 0, 1, 1, 1, 1, 0, 0);
            b->flags |= LBRK_PVP;
            chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
            chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
            costume[0] = b->entrant[b->match_[b->match].ent[0]].costume;
            costume[1] = b->entrant[b->match_[b->match].ent[1]].costume;
            item[0] = b->entrant[b->match_[b->match].ent[0]].item;
            item[1] = b->entrant[b->match_[b->match].ent[1]].item;
            screenMode = 1;
            if (LTOUR_PROG->tour == LTOUR_CELL) {
                health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[0]].health + 20.0f : 100.0f;
                health[1] = b->round != 0 ? b->entrant[b->match_[b->match].ent[1]].health + 20.0f : 100.0f;
                if (health[0] > 100.0f) {
                    health[0] = 100.0f;
                }
                if (health[1] > 100.0f) {
                    health[1] = 100.0f;
                }
            } else {
                health[0] = 100.0f;
                health[1] = 100.0f;
            }
        } else {
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
            b->flags |= LBRK_LEFT_PAD;
            screenMode = 0;
            chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
            chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
            costume[0] = b->entrant[b->match_[b->match].ent[0]].costume;
            costume[1] = b->entrant[b->match_[b->match].ent[1]].costume;
            item[0] = b->entrant[b->match_[b->match].ent[0]].item;
            item[1] = b->cpu[LTOUR_PROG->level * LTOUR_ROUND_NUM + b->round].item;
            for (i = 0; i < 8; i++) {
                item[1].id[i]++;
            }
            if (LTOUR_PROG->tour == LTOUR_CELL) {
                health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[0]].health + 20.0f : 100.0f;
                health[1] = 100.0f;
                if (health[0] > 100.0f) {
                    health[0] = 100.0f;
                }
            } else {
                health[0] = 100.0f;
                health[1] = 100.0f;
            }
        }
    } else {
        BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
        BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
        b->flags |= LBRK_RIGHT_PAD;
        screenMode = 0;
        chara[0] = b->entrant[b->match_[b->match].ent[1]].chara;
        chara[1] = b->entrant[b->match_[b->match].ent[0]].chara;
        costume[0] = b->entrant[b->match_[b->match].ent[1]].costume;
        costume[1] = b->entrant[b->match_[b->match].ent[0]].costume;
        item[0] = b->entrant[b->match_[b->match].ent[1]].item;
        item[1] = b->cpu[LTOUR_PROG->level * LTOUR_ROUND_NUM + b->round].item;
        for (i = 0; i < 8; i++) {
            item[1].id[i]++;
        }
        if (LTOUR_PROG->tour == LTOUR_CELL) {
            health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[1]].health + 20.0f : 100.0f;
            health[1] = 100.0f;
            if (health[0] > 100.0f) {
                health[0] = 100.0f;
            }
        } else {
            health[0] = 100.0f;
            health[1] = 100.0f;
        }
    }
    switch (LTOUR_PROG->tour) {
    case LTOUR_WORLD:
        stage = b->round == 4 ? 0x1B : 4;
#ifdef PORT
        if(Port_TagTourActive()){
            extern int Port_WorldStage(int);
            stage=Port_WorldStage(b->round==4);
            extern void Port_Dbg3(const char*,int,int,int,int);
            Port_Dbg3("World Tournament battle stage/round",stage,b->round,0,0);
        }
#endif
        announcer = 4;
        bgm = 0x12;
        break;
    case LTOUR_BIG:
        announcer = 5;
        stage = Bracket_PickStage(0);
        bgm = Rand_Range(9) + 8;
        break;
    case LTOUR_CELL:
        stage = b->round == 4 ? 6 : 0x1C;
        announcer = 6;
        bgm = Rand_Range(9) + 8;
        break;
    case LTOUR_OTHERWORLD:
        announcer = 2;
        stage = Bracket_PickStage(0);
        bgm = Rand_Range(9) + 8;
        break;
    case LTOUR_YAMCHA:
        announcer = 3;
        stage = Bracket_PickStage(1);
        bgm = Rand_Range(9) + 8;
        break;
    }
#ifdef PORT
    if(Port_TagTourActive()){
        struct TTTeam a,c;int humans=0,m;
        if(Port_TagTourTeam(b->entrant[b->match_[b->match].ent[0]].unk2-0x5400,&a)&&Port_TagTourTeam(b->entrant[b->match_[b->match].ent[1]].unk2-0x5400,&c))
            for(m=0;m<5;m++)humans+=(a.human&&a.owner[m]>=0)+(c.human&&c.owner[m]>=0);
        screenMode=humans>=2?1:0;
    }
#endif
#ifdef PORT
    if(Port_TagTourActive()&&LTOUR_PROG->tour==LTOUR_OTHERWORLD){int other=PortStages_Find("Other World Tournament");if(other>=0)stage=other;}
#endif
#ifdef PORT
    if (LTOUR_PROG->tour == LTOUR_BIG) {
        int island = PortStages_GrandTournamentIsland();
        if (island >= 0)
            stage = island;
    }
#endif
#ifdef PORT
    if(Port_TagTourActive() && LTOUR_PROG->tour==LTOUR_YAMCHA)stage=19;
#endif
    BattleSetup_SetRule(screenMode, 4, bgm, 0, announcer, stage, 1);
    for (i = 0; i < 2; i++) {
        BattleSetup_SetMember(i, 0, chara[i], costume[i], 0,
                              b->cpu[LTOUR_PROG->level * LTOUR_ROUND_NUM + b->round].cpuLevel, health[i], item[i].id);
    }
#ifdef PORT
    if(Port_TagTourActive()){
        int left=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
        int right=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
        int swap=!(b->entrant[b->match_[b->match].ent[0]].flags&LTOUR_ENT_PLAYER);
        if(Port_TagTourMatch(left,right,swap)){
            int side,cpuLv=b->cpu[LTOUR_PROG->level*LTOUR_ROUND_NUM+b->round].cpuLevel;
            int tourDiff=Port_TagTourConfig(3);
            if(tourDiff>=3){cpuLv=26+b->round;if(cpuLv>29)cpuLv=29;}
            else if(tourDiff==2&&cpuLv<(20+b->round))cpuLv=20+b->round;
            for(side=0;side<2;side++){struct TTTeam team;int m,id=side==(swap?1:0)?left:right;
                Port_TagTourTeam(id,&team);
                BattleSetup_SetSide(side,(team.human&&team.owner[0]>=0)?0:2,side,team.count,1,1,0,0);
                for(m=0;m<team.count;m++)BattleSetup_SetMember(side,m,team.fighter[m].character,team.fighter[m].costume,0,
                    cpuLv,m==0?health[side]:100.0f,(void*)team.fighter[m].items);
            }
        }
    }
#endif
    BattleSetup_Finish();
}

/*
 * Pays out the prizes of the tournament (table [tournament].prize[kind][level]) and lists them for the reward
 * window. `second` = the player was the runner-up: only the second-place money. A dragon ball may come on top.
 */
void Bracket_GivePrizes(LBracket *b, s32 second) {
    s32 value;
    s32 i;

    memset(b->reward, 0, sizeof(b->reward));
    b->rewardCount = 0;
    for (i = 0; i < LPRIZE_NUM; i++) {
        value = b->prize[LTOUR_PROG->tour].prize[i][LTOUR_PROG->level];

        if (value < 0) {
            continue;
        }
        if (second == 0) {
            switch (i) {
            case LPRIZE_MONEY_WIN:
                b->reward[b->rewardCount].kind = 6;
                b->reward[b->rewardCount].value = value;
                b->rewardCount++;
                Save_AddMoney(value);
                break;
            case LPRIZE_ITEM:
                if (!(LSAVE->item[value] & SAVE_ITEM_OWNED)) {
                    b->reward[b->rewardCount].kind = 2;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    Save_AddItem(value);
                }
                break;
            case LPRIZE_CHARA_A:
            case LPRIZE_CHARA_B:
                if (!(s32)((LSAVE->charaBits[value / 64] >> (value % 64)) & 1)) {
                    b->reward[b->rewardCount].kind = 0;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    LSAVE->charaBits[value / 64] |= 1LL << (value % 64);
                }
                break;
            case LPRIZE_STAGE:
                if (!(s32)((LSAVE->stageBits >> value) & 1)) {
                    b->reward[b->rewardCount].kind = 1;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    LSAVE->stageBits |= 1LL << value;
                }
                break;
            case LPRIZE_MONEY_SECOND:
            case 6:
                break;
            }
        } else if (i == LPRIZE_MONEY_SECOND) {
            b->reward[b->rewardCount].kind = 6;
            b->reward[b->rewardCount].value = value;
            b->rewardCount++;
            Save_AddMoney(value);
        }
    }
    value = Bracket_DrawDragonBall(LTOUR_PROG->tour, LTOUR_PROG->level, second);
    if (value >= 0) {
        b->reward[b->rewardCount].kind = 9;
        b->reward[b->rewardCount].value = value;
        b->rewardCount++;
        LSAVE->unlockFlags |= 1 << value;
    }
}

/*
 * Draws a dragon ball: -1 when all seven are owned or when Rand_Range(100) misses the chance (percent, by
 * tournament, place and level), else a random one of the missing balls.
 */
s32 Bracket_DrawDragonBall(s32 tour, s32 level, s32 second) {
    s32 list[8];
    s32 count = 0;
    s32 chance[LTOUR_NUM][2][3] = {
        {{20, 30, 40}, {5, 10, 15}}, {{20, 30, 40}, {5, 10, 15}}, {{20, 30, 40}, {5, 10, 15}},
        {{20, 30, 40}, {5, 10, 15}}, {{40, 50, 60}, {15, 20, 25}},
    };
    s32 i;

    if ((LSAVE->unlockFlags & 0x7F) == 0x7F) {
        return -1;
    }
    if ((s32)Rand_Range(100) >= chance[tour][second][level]) {
        return -1;
    }
    for (i = 0; i < 7; i++) {
        if (!(LSAVE->unlockFlags & (s32)(1U << i))) {
            list[count] = i;
            count++;
        }
    }
    return list[Rand_Range(count)];
}

#ifdef PORT
extern int Port_Setting(const char *name, int def);
void Port_TagTourResolveByes(LBracket *b){
    int k, both[8], none[8], bothCount = 0, noneCount = 0;
    if (!b || !Port_TagTourActive() || !Port_Setting("tour_eight_bye", 0)) return;
    for (k = 0; k < 8; k++) {
        int e0 = b->match_[k].ent[0], e1 = b->match_[k].ent[1];
        if (e0 < 0 || e0 >= 17 || e1 < 0 || e1 >= 17) continue;
        int c0 = (b->entrant[e0].unk2 >= 0x5400 && b->entrant[e0].unk2 < 0x5408);
        int c1 = (b->entrant[e1].unk2 >= 0x5400 && b->entrant[e1].unk2 < 0x5408);
        if (c0 && c1) both[bothCount++] = k;
        else if (!c0 && !c1) none[noneCount++] = k;
    }
    int swaps = bothCount < noneCount ? bothCount : noneCount;
    for (k = 0; k < swaps; k++) {
        int kc = both[k], kf = none[k];
        int tmp = b->match_[kc].ent[1];
        b->match_[kc].ent[1] = b->match_[kf].ent[0];
        b->match_[kf].ent[0] = tmp;
    }
    for (k = 0; k < 8; k++) {
        if (b->match_[k].flags & LTOUR_MATCH_DONE) continue;
        int e0 = b->match_[k].ent[0], e1 = b->match_[k].ent[1];
        if (e0 < 0 || e0 >= 17 || e1 < 0 || e1 >= 17) continue;
        int c0 = (b->entrant[e0].unk2 >= 0x5400 && b->entrant[e0].unk2 < 0x5408);
        int c1 = (b->entrant[e1].unk2 >= 0x5400 && b->entrant[e1].unk2 < 0x5408);
        if (c0 == c1) continue;
        int winner = c0 ? e0 : e1;
        int loser = c0 ? e1 : e0;
        b->match_[k].flags |= LTOUR_MATCH_DONE;
        int next_idx = b->match_[k].next;
        if (next_idx >= 8 && next_idx < 16) {
            if (b->match_[k].flags & LTOUR_MATCH_TO_LEFT) b->match_[next_idx].ent[0] = winner;
            else if (b->match_[k].flags & LTOUR_MATCH_TO_RIGHT) b->match_[next_idx].ent[1] = winner;
        }
        b->entrant[loser].flags |= LTOUR_ENT_LOST;
        b->entrant[winner].pos = 0x10 + k;
        b->entrant[winner].health = 100.0f;
    }
    b->round = 1;
    b->match = 8;
}
#endif
