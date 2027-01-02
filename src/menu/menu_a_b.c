#include "common.h"
#include "menu/menu_a.h"
#ifdef PORT
#include "plat_beta8.h"
#include "coop_selection.h"


/* Small model-face portraits for the mod's added characters, used instead of the stock chip atlas (which
   carries a placeholder face/name for the added ids). Shared by every menu chip reel; the cache owns the
   relocated texture bundles for the life of the process. */
static void *sMenuChipRaw[512];
static MTexRes *sMenuChipTex[512];
static s32 sMenuChipChara[512], sMenuChipCostume[512], sMenuChipCount;

MTexRes *Port_MenuChip(s32 chara, s32 costume) {
    s32 i, empty = -1;
    void *raw;
    MTexRes *res;

    if (chara < 0xA1 || chara >= 2048) {
        return NULL;
    }
    for (i = 0; i < sMenuChipCount; i++) {
        if (sMenuChipRaw[i] != NULL && sMenuChipChara[i] == chara && sMenuChipCostume[i] == costume) {
            return sMenuChipTex[i];
        }
        if (sMenuChipRaw[i] == NULL && empty < 0) {
            empty = i;
        }
    }
    if (empty < 0 && sMenuChipCount < (s32)(sizeof(sMenuChipRaw) / sizeof(sMenuChipRaw[0]))) {
        empty = sMenuChipCount++;
    }
    if (empty < 0 || (raw = Port_Beta8LoadChipBundle(chara)) == NULL) {
        return NULL;
    }
    res = (MTexRes *)raw;
    Res_RelocateOffsets(&res, raw, raw);
    sMenuChipRaw[empty] = raw;
    sMenuChipTex[empty] = res;
    sMenuChipChara[empty] = chara;
    sMenuChipCostume[empty] = costume;
    return res;
}
#endif

/* The menu archives, one per group of modes (overlay .data, 0x3B0E84..0x3B0EB8); see menu_a.h. */
void *gMenuArc0 = NULL;
void *gMenuArc1 = NULL;
void *gMenuArc2 = NULL;
void *gMenuArc3 = NULL;
void *gMenuArc4 = NULL;
void *gMenuArc5 = NULL;
void *gMenuArc6 = NULL;
void *gMenuArc7 = NULL;
void *gMenuArc8 = NULL;
void *gMenuArc9 = NULL;
void *gMenuArc10 = NULL;
void *gMenuArc11 = NULL;
void *gMenuArc12 = NULL; /* file baseFile + 0x18: loaded and freed by the wish screen (src/sys/late_a.c) */

/*
 * Progress_Main, 0x336A90..0x336FC0: the entry point of the menu overlay and its mode dispatcher. The main
 * executable's Game_Main calls it (by address, 0x336A90) right after Overlay_Load(0), and calls Battle_Main when
 * it returns. Its only read-only data is the 70-entry jump table at 0x3B1130.
 *
 * gProgress->mode -> handler (anything not listed does nothing, so the loop spins on it):
 *    1          Title_Run(1)        0x337D70  title screen
 *    2          Movie_PlayOpening   main      opening movie, then mode 1
 *    4          MainMenu_Run(2)     0x336838  main menu
 *    6..10      Hist_Main
 *   13..30      Ub_Main
 *   33..35      Tour_Main
 *   38..41      Duel_Main
 *   44..45      TrainMode_Main
 *   48..50      EvoMode_Main       (result ignored)
 *   53..56      Dc_Main
 *   60          CharRefMode_Main       (result ignored)
 *   62          OptMode_Main       (result ignored)
 *   70          Shen_Main           main 0x2BD230 (result ignored)
 * A handler that returns non-zero ends the loop: the overlay returns and the battle starts.
 */

extern void FirstRun_Main(void); /* first run: loads the third archive partition */
extern s32 Hist_Main(void);
extern s32 Ub_Main(void);
extern s32 Tour_Main(void);
extern s32 Duel_Main(void);
extern s32 TrainMode_Main(void);
extern void EvoMode_Main(void);
extern s32 Dc_Main(void);
extern void CharRefMode_Main(void);
extern void OptMode_Main(void);

#define MENU_BGM_TITLE 0x10B16

#define MENU_ARC_FREE(p) \
    if ((p) != NULL) { \
        Heap_Free(p); \
        (p) = NULL; \
    }

/* Runs the menus until one of them starts a battle. Chooses the first screen from how the last battle ended. */
s32 Progress_Main(s32 arg) {
    s32 done = 0;
    s32 flags;
    s32 reason;
    s32 ret;

    Pad_SetRepeat(0x28, 3);
#ifdef PORT
    {extern char*getenv(const char*);extern int atoi(const char*),Port_ModesChoosePlayers(int,int);extern void Port_StoryChoose(int);static int probed;
     char*p=getenv("BT3_STORY_PROBE");if(p&&!probed){probed=1;gProgress->flags&=~MPROG_FIRST_RUN;if(getenv("BT3_STORY_CHAIN_PROBE")){extern void Port_StoryFightStarted(void);extern unsigned Port_StoryResult(int,int,int);Port_StoryChoose(4);Port_StoryFightStarted();Port_StoryResult(0,1,1);}else Port_StoryChoose(atoi(p));gProgress->mode=Port_ModesChoosePlayers(0,1);*(s32*)((u8*)gProgress+0x620)=0;*(s32*)((u8*)gProgress+0x624)=1;}}
#endif
#ifdef PORT
    {extern char*getenv(const char*);extern void Port_StoryWishScene(void);static int done;if(getenv("BT3_STORY_WISH_PROBE")&&!done){done=1;gProgress->flags&=~MPROG_FIRST_RUN;Port_StoryWishScene();}}
#endif
    if (gProgress->flags & MPROG_FIRST_RUN) {
        FirstRun_Main();
        gProgress->flags &= ~MPROG_FIRST_RUN;
    }
#ifdef PORT
    {   /* round 184: a battle of BT2's story is over (battle/bt2_story.c) */
        extern s32 Bt2Story_AfterBattle(void);
        s32 next = Bt2Story_AfterBattle();
        if (next == 1) { return 0; }
        if (next == 2) { gProgress->mode = 4; BattleResult_Set(0, 0); }
    }
#endif
    flags = BattleResult_GetFlags();
    reason = BattleResult_GetReason();
#ifdef PORT
    { extern int Port_StoryInterludeAdvance(void),Port_ModesChoosePlayers(int,int);
      for(;;){
        extern int Port_StoryWishPending(void);extern void Port_StoryWishScene(void);
        if(Port_StoryWishPending())Port_StoryWishScene();
        if(!Port_StoryInterludeAdvance())break;
        gProgress->mode=Port_ModesChoosePlayers(0,1);*(s32*)((u8*)gProgress+0x620)=0;*(s32*)((u8*)gProgress+0x624)=1;
        if(Duel_Main())return 0;
      }
    }
    {extern int Port_StoryWishPending(void);extern void Port_StoryWishScene(void);if(Port_StoryWishPending())Port_StoryWishScene();}
    { extern int Port_StoryTakeReturn(void);
      extern void Port_ModMenuReturnFromStory(void);
      if(Port_StoryTakeReturn()){
          {extern void Port_StoryMusicEnd(void);Port_StoryMusicEnd();}
          gProgress->mode=4;
          Port_ModMenuReturnFromStory();
          /* Use the original Dragon History memory-card flow: same save and Zeni balance. */
          { extern s32 HistSave_Run(s32 section);
            if(gMenuArc2==NULL)gMenuArc2=File_LoadSync(gProgress->baseFile+0xC,NULL,0);
            if(gMenuArc2!=NULL){
                extern s32 HistResult_Run(s32 section);
                s32 oldSaga=gProgress->subMenu,oldEpisode=gProgress->subMenuItem;
                /* The native success/failure movie precedes the card save, then our recap.
                   Chapter 1 uses the first Saiyan title; custom rewards are already committed. */
                gProgress->subMenu=0;gProgress->subMenuItem=0;
                HistResult_Run(3);
                gProgress->prevMode=8;HistSave_Run(4);
                gProgress->subMenu=oldSaga;gProgress->subMenuItem=oldEpisode;
                MENU_ARC_FREE(gMenuArc2);
            }
          }
          flags=0; /* A chapter returns to its result page, never Duel's rematch menu. */
      }
    }
#endif
    if (flags & 8) {
        if (reason & 8) {
            gProgress->flags &= ~MPROG_FLAG10;
            gProgress->flags &= ~MPROG_FLAG20;
            gProgress->mode = 4;
        } else if (reason & 0x10) {
            if (gProgress->mode >= 38 && gProgress->mode <= 41) {
                if (gProgress->unk624 != 0) {
                    gProgress->mode = 40;
                } else {
                    gProgress->mode = 39;
                }
            } else if (gProgress->mode >= 44 && gProgress->mode <= 45) {
                gProgress->mode = 45;
            }
        } else if (reason & 0x80) {
            gProgress->mode = 38;
        } else if (reason & 0x800) {
            gProgress->mode = 6;
        } else if (reason & 0x1000) {
            gProgress->mode = 56;
            gProgress->unk68C |= 1;
        }
#ifdef PORT
        {   /* Tenkaichi Budokai Online's sparring fight (Train While Waiting): its "Back to Budokai Online" goes back
               to the search (menu/port_tbo.c) */
            extern s32 gPortTboSpar;

            if (gPortTboSpar && (reason & 0x10)) {
                gPortScreen = PORT_SCREEN_TBO;
                gProgress->mode = MPROG_MODE_PORT_SCREEN;
            }
            gPortTboSpar = 0;
        }
#endif
    }
    if (gProgress->mode == 1 || gProgress->mode == 4) {
        if (gMenuArc1 == NULL) {
            gMenuArc1 = File_LoadSync(gProgress->baseFile + 1, NULL, 0);
        }
    }
    Snd_LoadBankFile(2, 0x14C);

    do {
        #ifdef PORT
        if (Port_CoopTraining() && gProgress->mode == 45) gProgress->mode = 40;
#endif
        switch (gProgress->mode) {
        case 2:
            PadWatch_SetEnabled(0);
            Movie_PlayOpening();
            PadWatch_SetEnabled(1);
            gProgress->mode = 1;
            break;
        case 1:
#if defined(PORT) && defined(_WIN32) && !defined(__ANDROID__)
            {
                extern int Port_EsenciaTitleMusic(void);
                if (!Port_EsenciaTitleMusic()) Bgm_Play(MENU_BGM_TITLE);
            }
#else
            Bgm_Play(MENU_BGM_TITLE);
#endif
            ret = Title_Run(1);
            Adx_StopAll();
            switch (ret) {
            case 1:
                done = 1;
                break;
            default:
                gProgress->mode = 4;
                break;
            case 2:
                gProgress->mode = ret;
                MENU_ARC_FREE(gMenuArc1);
                break;
            }
            break;
        case 4:
            Bgm_Play(MENU_BGM_TITLE);
            if (MainMenu_Run(2)) {
                Adx_StopAll();
                MENU_ARC_FREE(gMenuArc1);
            } else {
                Adx_StopAll();
                gProgress->mode = 1;
            }
            break;
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
            if (Hist_Main()) {
                done = 1;
            }
            break;
        case 13:
        case 14:
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
        case 22:
        case 23:
        case 24:
        case 25:
        case 26:
        case 27:
        case 28:
        case 29:
        case 30:
            if (Ub_Main()) {
                done = 1;
            }
            break;
        case 33:
        case 34:
        case 35:
            if (Tour_Main()) {
                done = 1;
            }
            break;
        case 38:
        case 39:
        case 40:
        case 41:
            if (Duel_Main()) {
                done = 1;
            }
            break;
        case 44:
        case 45:
            if (TrainMode_Main()) {
                done = 1;
            }
            break;
        case 48:
        case 49:
        case 50:
            EvoMode_Main();
            break;
        case 53:
        case 54:
        case 55:
        case 56:
            if (Dc_Main()) {
                done = 1;
            }
            break;
        case 60:
            CharRefMode_Main();
            break;
        case 62:
            OptMode_Main();
            break;
        case 70:
            Shen_Main();
            break;
#ifdef PORT
        case MPROG_MODE_BT2: {
            extern s32 Bt2Story_Launch(void);
            if (Bt2Story_Launch()) { done = 1; } else { gProgress->mode = 4; }
            break;
        }
        case MPROG_MODE_PORT_SCREEN: /* the port's own screens (menu/port_screen.c) */
            if (PortScreen_Main()) {
                done = 1;
            }
            break;
#endif
        }
    } while (!done);

#ifdef PORT
    {
        /* a fight of one of the extra modes (chosen on the main menu) says in the log who is in it */
        extern void Port_ModesFightLog(void); /* port/src/plat_modes.c */
        Port_ModesFightLog();
    }
#endif
    Pad_SetRepeat(0x14, 1);
    Snd_UnloadBank(2);
    MENU_ARC_FREE(gMenuArc0);
    MENU_ARC_FREE(gMenuArc1);
    MENU_ARC_FREE(gMenuArc2);
    MENU_ARC_FREE(gMenuArc3);
    MENU_ARC_FREE(gMenuArc4);
    MENU_ARC_FREE(gMenuArc5);
    MENU_ARC_FREE(gMenuArc6);
    MENU_ARC_FREE(gMenuArc7);
    MENU_ARC_FREE(gMenuArc8);
    MENU_ARC_FREE(gMenuArc9);
    MENU_ARC_FREE(gMenuArc10);
    MENU_ARC_FREE(gMenuArc11);
    return 0;
}
