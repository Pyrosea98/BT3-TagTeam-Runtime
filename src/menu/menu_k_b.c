#ifdef PORT
#include "tag_tournament_port.h"
#include "tag_tournament_grid.h"
#include "tag_tournament_view.h"
static void *sPortBracketGrid;
extern int Port_TagTourCpuMatch(void *bracket);
extern void Port_TagTourSkip(void *bracket);
#endif
#include "tournament_series.h"
#include "common.h"
#ifdef PORT
extern void Port_TournamentDraw(void *flash, const char *selected);
extern void Port_TournamentFrame(int stage,int level,int cursor,int round);
extern int Port_WorldSceneDialogue(void *);
extern int Port_WorldSceneEnabled(void);
extern void Port_WorldSceneReset(void);
extern void Port_WorldBracketContext(int,int,int,int);
#endif
#include "menu/menu_k.h"
#include "sys/pad.h"
#include "sys/save.h"

/*
 * Bracket, 0x364DA8..0x3660A0: the tournament bracket screen (progress mode 35), first source file: the screen's
 * own functions, which all work on gBracket. The guide's speech (menu_k_c.c), the clip set-up (menu_k_e.c) and the
 * loader and bracket logic (menu_k_f.c, menu_l) take the work pointer as an argument and are other source files.
 */

Bracket *gBracket = NULL; /* 0x3B5918 */

#define BRK_ENT(n) (gBracket->ents.e[n])
#define BRK_MATCH (gBracket->matches.m[gBracket->match])

/* Done callback of the save flow (both outcomes): leave the screen, the tournament is over. */
void Bracket_OnSaveDone(void) {
    gBracket->flags |= BRK_DONE;
    gBracket->flags |= BRK_LEAVING;
    gBracket->timer = 0xF;
    gBracket->result = 0;
}

/* Allocates and loads the screen, then takes the tournament over from gProgress (or draws a new bracket). */
void Bracket_Init(void) {
    s32 i;

    gBracket = Heap_Alloc(sizeof(Bracket), 0x20, 0, 2);
    memset(gBracket, 0, sizeof(Bracket));
    Bracket_Load(gBracket);
    McFlow_Init(1);
    McFlow_SetDoneCb(0, Bracket_OnSaveDone, 0);
    McFlow_SetDoneCb(1, Bracket_OnSaveDone, 0);
#ifdef PORT
    if(gBracket->gridCount>0&&gBracket->gridCount<=1024){
        s32 capacity=TT_GridCapacity(gBracket->gridCount);
        sPortBracketGrid=Heap_Alloc(capacity*sizeof(gBracket->gridBuf[0]),0x20,0,2);
        ChrGrid_Build(&gBracket->gridOutCount,sPortBracketGrid,&gBracket->gridCount,gBracket->grid,NULL,NULL);
        gBracket->grid=sPortBracketGrid;
    }else
#endif
    {
        ChrGrid_Build(&gBracket->gridOutCount,gBracket->gridBuf,&gBracket->gridCount,gBracket->grid,NULL,NULL);
        gBracket->grid=gBracket->gridBuf;
    }
    gBracket->gridCount=gBracket->gridOutCount;
    gBracket->imageFile[0] = Heap_Alloc(MCHAR_FACE_PACKED_BYTES, 0x40, 0, 2);
    gBracket->imageFile[1] = Heap_Alloc(MCHAR_FACE_PACKED_BYTES, 0x40, 0, 2);
    gBracket->imageRes[0] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gBracket->imageRes[1] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gBracket->ents = TOUR_PROG2->ents;
    if (!(gProgress->flags & MPROG_TOUR_RUNNING)) {
        /* a new tournament */
        memset(&TOUR_PROG2->matches, 0, sizeof(TourMatches));
        TOUR_PROG2->round = 0;
        TOUR_PROG2->match = 0;
        Bracket_FillEntrants(gBracket);
        Bracket_ShuffleEntrants(gBracket);
        Bracket_InitMatches(gBracket);
#ifdef PORT
        if (Port_TagTourActive() && Port_Setting("tour_eight_bye", 0)) {
            extern void Port_TagTourResolveByes(void *bracket);
            Port_TagTourResolveByes(gBracket);
        }
#endif
        StreamSe_PlayDefault(0, BRK_SE_FANFARE);
        gBracket->flags |= BRK_FANFARE;
    }
    if (gProgress->flags & MPROG_TOUR_RUNNING) {
        /* back from a battle */
        gBracket->round = TOUR_PROG2->round;
        gBracket->match = TOUR_PROG2->match;
        gBracket->matches = TOUR_PROG2->matches;
        if(!Grand_Count()){
            Bracket_LoadImages(gBracket);
            Bracket_ApplyResult(gBracket);
            Bracket_PlayCpuMatches(gBracket);
        }
        switch (TOUR_PROG2->tour) {
        case TOUR_WORLD:
            Bgm_Play(BRK_BGM_WORLD);
            break;
        case TOUR_CELL:
            Bgm_Play(BRK_BGM_CELL);
            break;
        case TOUR_BIG:
        case TOUR_OTHERWORLD:
            Bgm_Play(BRK_BGM_OTHER);
            break;
        case TOUR_YAMCHA:
            Bgm_Play(BRK_BGM_OTHER);
            break;
        }
    }
    /* skip the matches no player entrant takes part in */
    while (gBracket->match < 15) {
        if ((BRK_ENT(BRK_MATCH.ent[0]).flags & TOUR_ENT_PLAYER) || (BRK_ENT(BRK_MATCH.ent[1]).flags & TOUR_ENT_PLAYER)) {
            break;
        }
        gBracket->match++;
    }
    Bracket_SetChipTex(gBracket);
    gBracket->voiceLine = -1;
    for (i = 0; i < 2; i++) {
        TextBox_Init(&gBracket->nameBox[i], gBracket->nameText, i + 1);
        TextBox_Init(&gBracket->formBox[i], gBracket->formText, i + 3);
    }
}

/* Frees everything Init and Load allocated. */
void Bracket_Term(void) {
#ifdef PORT
    if(sPortBracketGrid){Heap_Free(sPortBracketGrid);sPortBracketGrid=NULL;}
    {struct TTBracketView v={0};Port_TagTourBracketPublish(&v);}
    Port_WorldSceneReset();
    Port_WorldBracketContext(0,0,0,0);
    Port_TournamentFrame(0,0,0,0);
#endif
    s32 i;

    GetWin_Term();
    Dialog_Term();
    MsgWin_Term();
    McFlow_Term();
    TourBg_Term();
    for (i = 0; i < BRACKET_FLASH_NUM; i++) {
        Flash_Destroy(&gBracket->flash[i]);
    }
#ifdef PORT
    { extern void Port_BracketFreePortraits(void); Port_BracketFreePortraits(); }
#endif
    if (gBracket->imageFile[0] != NULL) {
        Heap_Free(gBracket->imageFile[0]);
        gBracket->imageFile[0] = NULL;
    }
    if (gBracket->imageFile[1] != NULL) {
        Heap_Free(gBracket->imageFile[1]);
        gBracket->imageFile[1] = NULL;
    }
    if (gBracket->imageRes[0] != NULL) {
        Heap_Free(gBracket->imageRes[0]);
        gBracket->imageRes[0] = NULL;
    }
    if (gBracket->imageRes[1] != NULL) {
        Heap_Free(gBracket->imageRes[1]);
        gBracket->imageRes[1] = NULL;
    }
    if (gBracket->res != NULL) {
        Heap_Free(gBracket->res);
        gBracket->res = NULL;
    }
    if (gBracket->file != NULL) {
        Heap_Free(gBracket->file);
        gBracket->file = NULL;
    }
    if (gBracket->pack != NULL) {
        Heap_Free(gBracket->pack);
        gBracket->pack = NULL;
    }
    if (gBracket != NULL) {
        Heap_Free(gBracket);
        gBracket = NULL;
    }
}

/* Draws the backdrop, the tree, the moving chips, the guide with its message window, the panels and the reward window. */
#ifdef PORT
extern int Port_BigTournamentHostEnabled(void);
extern void Port_BigTournamentVoiceState(int);
extern int Port_BigTournamentUsesCaption(int);
extern s32 Voice_GetStat(s32);
#endif
void Bracket_Draw(void) {
#ifdef PORT
    int modern=Port_TagTourActive()&&TT_BracketModern(gBracket->flags);
    int series=Port_SeriesKind();
    int bigScene=Port_BigTournamentHostEnabled() || series;
    if(bigScene) Port_BigTournamentVoiceState(Voice_GetStat(0));
    int customCaption=Port_WorldSceneDialogue(gBracket) || series || (bigScene && Port_BigTournamentUsesCaption(gBracket->voiceLine));
    int worldScene=Port_WorldSceneEnabled();
    if (worldScene || bigScene) {
        int stick=(gPad[0].pressed&PAD_RSTICK_RIGHT)!=0;
        stick-=(gPad[0].pressed&PAD_RSTICK_LEFT)!=0;
        Port_WorldBracketContext(gBracket->started,(gBracket->flags&BRK_INPUT)!=0,stick,gBracket->seq);
    }
#endif
#ifdef PORT
    Port_TournamentFrame(3,0,0,gBracket->round);
    Port_TagTourHudState(-1,-1,-1,Port_TagTourActive()&&(gBracket->flags&BRK_INPUT)&&Port_TagTourCpuMatch(gBracket));
#endif
#ifdef PORT
    {struct TTBracketView v;int i,j;memset(&v,0,sizeof(v));
     v.active=modern;v.round=gBracket->round;v.match=gBracket->match;v.flags=gBracket->flags;v.win_side=gBracket->winSide;v.sequence=gBracket->seq;
     if(v.active){
      if(v.match>=0 && v.match<16){
       int left=gBracket->matches.m[v.match].ent[0],right=gBracket->matches.m[v.match].ent[1];
       extern void Port_TourPair(int,int);
       if(left>=0 && left<17 && right>=0 && right<17)
        Port_TourPair(gBracket->ents.e[left].unk2-0x5400,gBracket->ents.e[right].unk2-0x5400);
      }
      for(i=0;i<17;i++){struct TTTeam team;int id=gBracket->ents.e[i].unk2-0x5400;v.team[i]=id;v.entry_flags[i]=gBracket->ents.e[i].flags;
       if(Port_TagTourTeam(id,&team)){v.count[i]=team.count;v.human[i]=team.human;for(j=0;j<team.count&&j<5;j++){v.character[i][j]=team.fighter[j].character;v.costume[i][j]=team.fighter[j].costume;}}
      }
      for(i=0;i<16;i++){v.match_flags[i]=gBracket->matches.m[i].flags;v.entrant[i][0]=gBracket->matches.m[i].ent[0];v.entrant[i][1]=gBracket->matches.m[i].ent[1];v.next[i]=gBracket->matches.m[i].next;}
     }Grand_View(&v.individual);Port_TagTourBracketPublish(&v);
    }
#endif
    TourBg_Draw();
    Bracket_SetupDraw(gBracket);
    #ifdef PORT
    if(!modern)Port_TournamentDraw(&gBracket->flash[BRK_FL_TREE],NULL);
    #else
    Flash_Draw(&gBracket->flash[BRK_FL_TREE]);
    #endif
    #ifdef PORT
    if(!modern)Port_TournamentDraw(&gBracket->flash[BRK_FL_MOVE_A],NULL);
    #else
    Flash_Draw(&gBracket->flash[BRK_FL_MOVE_A]);
    #endif
    #ifdef PORT
    if(!modern)Port_TournamentDraw(&gBracket->flash[BRK_FL_MOVE_B],NULL);
    #else
    Flash_Draw(&gBracket->flash[BRK_FL_MOVE_B]);
    #endif
    if (gBracket->flags & BRK_VS_FRONT) {
        #ifdef PORT
        if(!modern)Port_TournamentDraw(&gBracket->flash[BRK_FL_VS],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_VS]);
        #endif
        #ifdef PORT
        if (!bigScene)
            Port_TournamentDraw(&gBracket->flash[BRK_FL_TITLE],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_TITLE]);
        #endif
#ifdef PORT
        if (!customCaption)
#endif
        MsgWin_Draw(0, 0, (gBracket->flags & BRK_NO_TEXT) ? -1 : gBracket->voiceLine);
        #ifdef PORT
        if (!Port_WorldSceneEnabled() && !bigScene)
            Port_TournamentDraw(&gBracket->flash[BRK_FL_GUIDE],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_GUIDE]);
        #endif
    } else {
#ifdef PORT
        if (!customCaption)
#endif
        MsgWin_Draw(0, 0, (gBracket->flags & BRK_NO_TEXT) ? -1 : gBracket->voiceLine);
        #ifdef PORT
        if (!Port_WorldSceneEnabled() && !bigScene)
            Port_TournamentDraw(&gBracket->flash[BRK_FL_GUIDE],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_GUIDE]);
        #endif
        #ifdef PORT
        if(!modern)Port_TournamentDraw(&gBracket->flash[BRK_FL_VS],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_VS]);
        #endif
        #ifdef PORT
        if (!bigScene)
            Port_TournamentDraw(&gBracket->flash[BRK_FL_TITLE],NULL);
        #else
        Flash_Draw(&gBracket->flash[BRK_FL_TITLE]);
        #endif
    }
    GetWin_Draw();
}

/* Advances the movies and the bracket animation: the two chips meet, the winner moves up, the next step is chosen. */
void Bracket_Update(void) {
    s32 i;

    for (i = 0; i < BRACKET_FLASH_NUM; i++) {
        Flash_Advance(&gBracket->flash[i]);
#ifdef PORT
        if(i==BRK_FL_TREE&&(Port_WorldSceneEnabled() || Port_SeriesKind())&&
           (gBracket->flash[i].flags&1)&&!(gBracket->flash[i].flags&8)){
            for(int step=0;step<3&&!(gBracket->flash[i].flags&8);step++)Flash_Advance(&gBracket->flash[i]);
        }
#endif
    }
    if (gBracket->flags & BRK_FANFARE) {
        if (StreamSe_GetStat(0) == 5) {
            switch (TOUR_PROG2->tour) {
            case TOUR_WORLD:
                Bgm_Play(BRK_BGM_WORLD);
                break;
            case TOUR_CELL:
                Bgm_Play(BRK_BGM_CELL);
                break;
            case TOUR_BIG:
            case TOUR_OTHERWORLD:
                Bgm_Play(BRK_BGM_OTHER);
                break;
            case TOUR_YAMCHA:
                Bgm_Play(BRK_BGM_OTHER);
                break;
            }
            gBracket->flags &= ~BRK_FANFARE;
        }
    }
    if (gBracket->flags & BRK_SCROLL_BACK) {
        gBracket->scroll += gBracket->scrollSpeed;
        if ((s32)gBracket->scroll >= 0x200) {
            gBracket->scroll = 512.0f;
            gBracket->flags ^= BRK_SCROLL_BACK;
        }
    }
    if(Grand_Count()){
        if(gBracket->started && !gBracket->seq && !(gBracket->flags&(BRK_BUSY|BRK_LEAVING)))gBracket->flags|=BRK_INPUT;
        return;
    }
    if (gBracket->flags & BRK_BUSY) {
        return;
    }
    if (!(gBracket->flags & (BRK_INPUT | BRK_MOVE_B))) {
        if (gBracket->flash[BRK_FL_TREE].flags & 1) {
            if (gBracket->flash[BRK_FL_TREE].flags & 8) {
                if (gProgress->flags & MPROG_TOUR_RUNNING) {
                    Bracket_StartWin(gBracket);
                } else {
                    gBracket->flags |= BRK_INPUT;
                }
            }
        }
    }
    if (gBracket->flags & BRK_MOVE_A) {
        if (gBracket->flash[BRK_FL_MOVE_A].flags & 1) {
            if (gBracket->flash[BRK_FL_MOVE_A].se & 1) {
                Snd_PlaySe(2, 0x3A);
            }
            if (gBracket->flash[BRK_FL_MOVE_A].flags & 8) {
                s32 frames;

                gBracket->flags ^= BRK_MOVE_A;
                gBracket->seq = 1;
                Flash_Reset(&gBracket->flash[BRK_FL_VS], 1);
                Flash_Play(&gBracket->flash[BRK_FL_VS], 1);
                Flash_GotoLabel(&gBracket->flash[BRK_FL_GUIDE], "fl_guide_out", 1);
                MsgWin_Close();
                gBracket->flags |= BRK_SCROLL_BACK;
                frames = 30;
                gBracket->scrollSpeed = (0x200 - (s32)gBracket->scroll) / frames;
            }
        }
    }
    if (gBracket->flags & BRK_MOVE_B) {
        if (gBracket->flash[BRK_FL_MOVE_B].flags & 8) {
            gBracket->flags ^= BRK_MOVE_B;
            gBracket->flags |= BRK_INPUT;
            BRK_ENT(BRK_MATCH.ent[gBracket->winSide ^ 1]).flags |= TOUR_ENT_LOST;
            BRK_ENT(BRK_MATCH.ent[0]).flags &= ~TOUR_ENT_HIDDEN;
            BRK_ENT(BRK_MATCH.ent[1]).flags &= ~TOUR_ENT_HIDDEN;
            Flash_SetFlag(&gBracket->flash[BRK_FL_MOVE_B], 4, 1);
            BRK_ENT(BRK_MATCH.ent[gBracket->winSide]).pos = BRK_MATCH.pos;
            if (gBracket->flags & BRK_PLAYER_OUT) {
                gBracket->flags |= BRK_BUSY;
                gBracket->flags ^= BRK_INPUT;
                if (TOUR_PROG2->entry == 0 && (BRK_MATCH.flags & TOUR_MATCH_FINAL)) {
                    gBracket->flags |= BRK_RUNNER_UP;
                    gBracket->seq = 0x15F;
                } else {
                    gBracket->seq = 0xC9;
                }
            } else {
                if (BRK_MATCH.flags & TOUR_MATCH_FINAL) {
                    if (BRK_ENT(BRK_MATCH.ent[gBracket->winSide]).flags & TOUR_ENT_PLAYER) {
                        gBracket->flags ^= BRK_INPUT;
                        if (TOUR_PROG2->entry == 0 || (Port_TagTourActive() && Port_TagTourConfig(0)>0)) {
                            gBracket->seq = 0xFB;
                        } else {
                            gBracket->seq = 0x12D;
                        }
                        gBracket->flags |= BRK_BUSY;
                        return;
                    }
                } else if (BRK_MATCH.flags & TOUR_MATCH_TO_LEFT) {
                    gBracket->matches.m[BRK_MATCH.next].ent[0] = BRK_MATCH.ent[gBracket->winSide];
                } else if (BRK_MATCH.flags & TOUR_MATCH_TO_RIGHT) {
                    gBracket->matches.m[BRK_MATCH.next].ent[1] = BRK_MATCH.ent[gBracket->winSide];
                }
                Bracket_NextMatch(gBracket);
            }
        }
    }
}

/* Left / right scroll the tree while the player may look at it; confirm starts the next match. */
#ifdef PORT
static int sPortTournamentConfirm;
extern void PortInput_KeyboardContext(unsigned);
#endif
void Bracket_Input(s32 *result) {
#ifdef PORT
    if(Grand_Count()){
        if(!gBracket->seq && (gBracket->flags&BRK_INPUT)){
            if(gPad[0].gamePressed&0x400){Bracket_OnSaveDone();return;}
            if(gPad[0].gamePressed&0x200){
                gBracket->flags&=~BRK_INPUT;gBracket->seq=1;Snd_PlaySe(1,1);
            }
        }
        return;
    }
    /* A single Cross during the bracket entrance must not be lost while the
       native announcer/animation still owns BRK_INPUT. */
    if(Port_TagTourActive()&&(gPad[0].pressed&PAD_CROSS))sPortTournamentConfirm=1;
#endif
    if (gBracket->flags & BRK_INPUT) {
#ifdef PORT
        if(Port_TagTourActive()&&(gPad[0].gamePressed&0x400)){
            gBracket->flags|=BRK_LEAVING|BRK_BUSY;gBracket->flags&=~BRK_INPUT;gBracket->result=0;gBracket->timer=0xF;return;
        }
        if(Port_TagTourActive()&&Port_TagTourCpuMatch(gBracket)&&(gPad[0].gamePressed&0x800)){
            gBracket->flags&=~BRK_INPUT;Port_TagTourSkip(gBracket);Snd_PlaySe(1,1);return;
        }
#endif
        if (gPad[0].gameHeld & 1) {
            if (gBracket->scroll < 0.0f) {
                gBracket->scroll += 3.0f;
                if (gBracket->scroll > 0.0f) {
                    gBracket->scroll = 0.0f;
                }
            }
        } else if (gPad[0].gameHeld & 2) {
            if (gBracket->scroll > -512.0f) {
                gBracket->scroll -= 3.0f;
                if (gBracket->scroll < -512.0f) {
                    gBracket->scroll = -512.0f;
                }
            }
        } else if ((gPad[0].gamePressed & 0x200)
#ifdef PORT
                   ||(Port_TagTourActive()&&sPortTournamentConfirm)
#endif
        ) {
#ifdef PORT
            sPortTournamentConfirm=0;
#endif
            Bracket_StartVs(gBracket);
            gBracket->flags ^= BRK_INPUT;
            Snd_PlaySe(1, 1);
        }
    }
}

/*
 * Runs the bracket screen until it fades out. Returns 1 to go on to a battle (the tournament state is written back
 * to gProgress and Bracket_SetupBattle sets the battle up) or 0 when the tournament is over (the state is cleared).
 */
s32 Bracket_Run(void) {
    s32 result = 1;

    Bracket_Init();
#ifdef PORT
    sPortTournamentConfirm=0;PortInput_KeyboardContext(1);
#endif
    gBracket->result = result;
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Bracket_UpdateImages(gBracket);
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & MPROG_FREEZE)) {
            Bracket_UpdateSeq(gBracket);
            Bracket_Update();
        }
        Bracket_Draw();
        gBracket->mcState = McFlow_Update();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & MPROG_FREEZE) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gProgress->flags & MPROG_TOUR_RUNNING)) {
                if (gBracket->started == 0) {
                    gBracket->started = 1;
                    gBracket->seq = 0x33;
                }
            } else if (gBracket->started == 0) {
                gBracket->started = 1;
                if(Grand_Count() && Grand_Eliminated()){
                    gBracket->flags|=BRK_BUSY;gBracket->seq=0xC9;
                }else gBracket->seq = 0x97;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if (gBracket->loadState != 0) {
                continue;
            }
            break;
        }
        if (gBracket->flags & BRK_LEAVING) {
            if (--gBracket->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gBracket->mcState == 0) {
            Bracket_Input(&gBracket->result);
        }
    }
    if (gBracket->result != 0) {
        gProgress->flags |= MPROG_TOUR_RUNNING;
        TOUR_PROG2->round = gBracket->round;
        TOUR_PROG2->match = gBracket->match;
        TOUR_PROG2->ents = gBracket->ents;
        TOUR_PROG2->matches = gBracket->matches;
        Bracket_SetupBattle(gBracket);
    } else {
        TOUR_PROG2->round = 0;
        TOUR_PROG2->match = 0;
        memset(&TOUR_PROG2->ents, 0, sizeof(TourEntrants));
        memset(&TOUR_PROG2->matches, 0, sizeof(TourMatches));
        gProgress->flags &= ~MPROG_TOUR_RUNNING;
        gProgress->flags &= ~MPROG_TOUR_GREETED;
    }
    result = gBracket->result;
    Bracket_Term();
    Dma_ResetBuffers();
    return result;
}

