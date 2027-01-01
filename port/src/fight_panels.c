/*
 * The fight panels (gs/ui.cpp): the side bars of a 4:3 fight in a wide window show each side's fighter, its team and
 * its gauges. This file reads them once per blank on the game's thread (Port_VBlank, plat_stub.c) into a copy the
 * render thread takes (PortPanels_Read).
 *
 * It only reads: nothing here writes the game's memory or draws a random number, so the game runs the same with it
 * on or off and an online session stays in step. Blanks being run again after a rollback are skipped. Its own
 * variables are not game state.
 *
 * The fighter is read at its offsets (include/battle/btl_char_member.h: BtlMemberChr, BtlMember, BtlMemberGauge);
 * the port's files do not include the game's headers.
 */
#include "grand_individual.h"
#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "gs/fight_panels.h"
#include "plat_beta8.h"

#if defined(__x86_64__) && defined(__clang__)
#undef __ptr32 /* the Windows headers of mingw define these two away */
#undef __uptr
#define GAME_PTR *__ptr32 __uptr
#else
#define GAME_PTR *
#endif

static int sSceneVisible;
void PortPanels_SetSceneVisible(int visible) { __atomic_store_n(&sSceneVisible,visible!=0,__ATOMIC_RELEASE); }

extern int gPortResim; /* gs/state.c: blanks being run again */

/* src/battle/btl_char_mgr.c / btl_seq.c: there from Battle_Init to Battle_Term, NULL outside (see a11y_game.c) */
extern void GAME_PTR gBtlChars;
extern void GAME_PTR gBtlSeq;
extern void GAME_PTR Battle_GetWork(void);
typedef struct {
    char unk0[0x30];
    uint32_t flags; /* 0x30: HUD_SHOW_* */
} FpHud;
extern FpHud GAME_PTR gHud; /* include/battle/hud_a.h; read only while this battle's roster and sequence are there */
#define HUD_SHOW_GAUGES 0x01

extern void GAME_PTR BtlChar_FindBySide(int side);
extern int BtlCharApi_GetChara(int objId);
extern int BtlChar_TestFlag(void GAME_PTR chr, unsigned n);
#define CHR_POWERED_UP 6

extern int Port_FilePath(int ptid, int flid, const char *fname, char *out, int size); /* plat_file.c */
#define FACE_FILE 0x2F9 /* the large portraits (the character select's): file FACE_FILE + character of partition 1 */
#define CHARA_MAX 2048 /* stock roster, native aliases, Yajirobe (301), Beta 2.5 (330..450), Multiverse (451..522), Super Expansion (523+) */

/* include/battle/btl_char_member.h: BtlMemberChr */
#define CHR_ACTIVE 0x994
#define CHR_MEMBER_COUNT 0x998
#define CHR_SWITCH_TARGET 0x9A0
#define CHR_MEMBERS 0x9A4
#define MEMBER_SIZE 0xA4
#define MEMBER_CHARA 0x00
#define MEMBER_COSTUME 0x04
#define MEMBER_PRESENT 0x08
#define MEMBER_GAUGE 0x40 /* hp, hpMax, unk8, ki, kiMax, blast, blastMax, maxPower */
#define CHR_COMBO 0xD40   /* damage, hits, timer: the combo landing on this fighter */

static FpState sState;           /* the copy the render thread reads */
static volatile unsigned sSeq;   /* odd while it is written */
static int sWritten;

/* Which portrait each slot's path is for, so the files are looked up only when a member changes. */
static int sPathKey[2][FP_MEMBERS];
static char sPath[2][FP_MEMBERS][FP_PATH];

static int rd(uint8_t GAME_PTR p, int off) {
    return *(int GAME_PTR)(p + off);
}

static void portrait_path(int side, int slot, int chara, int costume) {
    int key = (chara << 8 | (costume & 0xFF)) + 1, id;

    if (sPathKey[side][slot] == key) {
        return;
    }
    sPathKey[side][slot] = key;
    sPath[side][slot][0] = '\0';
    if (chara < 0 || chara >= CHARA_MAX) {
        return;
    }
    id=Port_Beta8PortraitFileId(chara,costume);
    if(id>=0){if(!Port_FilePath((id>>24)&15,id&0xffffff,NULL,sPath[side][slot],FP_PATH))sPath[side][slot][0]=0;}
    else if(chara<1||chara>160||!Port_FilePath(1,FACE_FILE+chara-1,NULL,sPath[side][slot],FP_PATH))sPath[side][slot][0]=0; /* stock faces only */

}

static void read_side(FpState *st, int side) {
    FpSide *s = &st->side[side];
    uint8_t GAME_PTR chr = (uint8_t GAME_PTR)BtlChar_FindBySide(side);
    uint8_t GAME_PTR foe = (uint8_t GAME_PTR)BtlChar_FindBySide(side ^ 1);
    uint8_t GAME_PTR m;
    int i, objChara;

    memset(s, 0, sizeof(*s));
    s->next = -1;
    if (chr == NULL) {
        return;
    }
    s->active = rd(chr, CHR_ACTIVE);
    s->count = rd(chr, CHR_MEMBER_COUNT);
    if (s->count < 1 || s->count > FP_MEMBERS || s->active < 0 || s->active >= s->count) {
        return;
    }
    s->found = 1;
    objChara = BtlCharApi_GetChara(rd(chr,12));
    for (i = 0; i < s->count; i++) {
        FpMember *o = &s->m[i];
        m = chr + CHR_MEMBERS + i * MEMBER_SIZE;
        o->present = rd(m, MEMBER_PRESENT) != 0;
        o->chara = i == s->active && objChara >= 0 && objChara < CHARA_MAX ? objChara : rd(m, MEMBER_CHARA);
        o->costume = rd(m, MEMBER_COSTUME);
        o->hp = rd(m, MEMBER_GAUGE + 0x00);
        o->hpMax = rd(m, MEMBER_GAUGE + 0x04);
        if (o->present) {
            portrait_path(side, i, o->chara, o->costume);
            memcpy(o->path, sPath[side][i], FP_PATH);
        }
    }
    m = chr + CHR_MEMBERS + s->active * MEMBER_SIZE;
    s->ki = rd(m, MEMBER_GAUGE + 0x0C);
    s->kiMax = rd(m, MEMBER_GAUGE + 0x10);
    s->blast = rd(m, MEMBER_GAUGE + 0x14);
    s->blastMax = rd(m, MEMBER_GAUGE + 0x18);
    s->maxPower = rd(m, MEMBER_GAUGE + 0x1C);
    s->poweredUp = BtlChar_TestFlag(chr, CHR_POWERED_UP) != 0;
    i = rd(chr, CHR_SWITCH_TARGET); /* (raw: BtlMember_GetSwitchTarget would move it) */
    if (i >= 0 && i < s->count && i != s->active && s->m[i].present && s->m[i].hp > 0) {
        s->next = i;
    }
    if (foe != NULL) {
        s->comboDamage = rd(foe, CHR_COMBO + 0x00);
        s->comboHits = rd(foe, CHR_COMBO + 0x04);
        s->comboTimer = rd(foe, CHR_COMBO + 0x08);
    }
}

typedef struct FpPoint {float x,y,z,w;} __attribute__((aligned(16))) FpPoint;
extern void GAME_PTR BtlChar_Get(int);
extern void GAME_PTR BtlMember_GetActive(void GAME_PTR);
extern int BtlChar_GetCount(void),Port_FightConsumed(int),Port_Team(int),Port_TargetHuman(int),Port_FusionClockSeconds(int);
extern int Port_ModHudViewCount(void),Port_ModHudProject(int,FpPoint*,int*,int*),Port_HudPartFighter(int),Port_CamTarget(int),Port_QuadMode(void);
extern void BtlCharApi_GetNodePos(int,int,FpPoint*);
extern const char *Port_CharaName(int);
extern int Port_Setting(const char*,int);
static FpActor sHudLastAlive[FP_ACTORS];
static void read_fusion_partners(FpState *st){
 extern int Port_FusionPartnerInfo(void*,int*,int*,int*);
 extern void *BtlMember_Get(void*,int);
 int i,q,realCount=st->actorCount;
 for(i=0;i<realCount;i++){
  void *c=BtlChar_Get(i);int source,obj,member,slot;unsigned char *m;FpActor *a;FpPoint head;
  if(!c||!Port_FusionPartnerInfo(c,&source,&obj,&member))continue;
  m=(unsigned char*)BtlMember_Get(c,member);if(!m)continue;
  slot=source>=0&&source<realCount?source:st->actorCount;
  if(slot>=FP_ACTORS)continue;
  a=&st->actor[slot];
  if(!a->present&&source>=0&&sHudLastAlive[source].chara==rd(m,0)&&sHudLastAlive[source].costume==rd(m,4))*a=sHudLastAlive[source];
  if(!a->present){memset(a,0,sizeof(*a));a->present=1;a->chara=rd(m,0);a->costume=rd(m,4);a->hp=rd(m,0x40);a->hpMax=rd(m,0x44);a->ki=rd(m,0x4c);a->kiMax=rd(m,0x50);a->blast=rd(m,0x54);a->blastMax=rd(m,0x58);a->maxPower=rd(m,0x5c);a->team=Port_Team(i);a->fusionMove=a->fusionAttack=-1;snprintf(a->name,sizeof(a->name),"%s",Port_CharaName(a->chara));}
  if(slot==st->actorCount)st->actorCount++;
  BtlCharApi_GetNodePos(obj,0x30,&head);
  for(q=0;q<st->viewCount;q++)a->visible[q]=Port_ModHudProject(q,&head,&a->x[q],&a->y[q]);
 }
}
static void read_revive_rings(FpState*st){
 extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),BtlChar_FrameMod(int);
 extern float BtlCharApi_GetGroundY(int);extern void*BtlChar_GetPos(void*);
 static float circle[25][2];static int made;int i,j,q,radius,height,speed;float phase,wave;
 {extern int Port_StoryActive(void);if(Port_StoryActive())return;}
 if(Grand_Count()||!Port_Setting("revive_enabled",1)||!Port_Setting("show_revive_ring",1)||Port_NetActive()||BattleReplay_IsActive())return;
 if(!made){for(j=0;j<25;j++){float angle=j*6.283185307f/24;circle[j][0]=cosf(angle);circle[j][1]=sinf(angle);}made=1;}
 radius=Port_Setting("revive_radius",80);if(radius<5)radius=5;if(radius>400)radius=400;
 height=Port_Setting("revive_ring_wave_height",8);if(height<0)height=0;if(height>40)height=40;
 speed=Port_Setting("revive_ring_wave_speed_percent",100);if(speed<10)speed=10;if(speed>400)speed=400;
 phase=BtlChar_FrameMod(30000)*speed*.0003333333f;wave=.5f+.5f*sinf(phase*6.283185307f);
 for(i=0;i<BtlChar_GetCount()&&i<FP_ACTORS;i++){
  void*c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):0;float*p,y;FpReviveRing*ring=&st->reviveRing[i];
  {extern int Port_StoryNoRevive(int),Port_StorySceneParked(int),Port_FusionConsumedActor(int);if(Port_StoryNoRevive(i)||Port_StorySceneParked(i)||Port_FusionConsumedActor(i))continue;
   {extern int Port_TagTourActive(void),BtlCtrl_TestFlag7(int);if(Port_TagTourActive()&&BtlCtrl_TestFlag7(i))continue;}}
  if(!m||!rd(m,8)||rd(m,0x40)>0||rd(m,0x44)<=0||(i>=2&&Port_FightConsumed(i-2)))continue;
  p=(float*)BtlChar_GetPos(c);if(!p)continue;y=BtlCharApi_GetGroundY(rd(c,12));if(!(y>=-1000000&&y<=1000000))continue;
  ring->active=1;ring->team=Port_Team(i);
  for(j=0;j<25;j++){FpPoint point={p[0]+circle[j][0]*radius,y-1-height*wave,p[2]+circle[j][1]*radius,1};
   for(q=0;q<st->viewCount;q++)ring->visible[q][j]=Port_ModHudProject(q,&point,&ring->x[q][j],&ring->y[q][j]);
  }
 }
}
/* Round 169: the list of techniques of each view's own fighter (names: the fighter's own list, battle object + 0xBC). From
   PRODIGYBT3's Tenkaichi3-PAL-Online and the BT4decomp port (AGPL-3.0), here for every view of a split screen. */
extern int BtlInput_IsHeld(void GAME_PTR chr, unsigned mask);
extern int BtlSuper_GetKiCost(void GAME_PTR chr, int slot);
extern int BtlSkill_GetBlastCost(void GAME_PTR chr, int slot);
extern void GAME_PTR BtlChar_GetObj(void GAME_PTR chr);
/* The name of entry n of a name list (u16 text: lines "xx[&NNN]*...name" after a first character): UTF-8 */
static void entry_name(const uint16_t GAME_PTR p, int n, char *out, int size) {
    int k = 0;
    out[0] = '\0';
    if (p == NULL) {
        return;
    }
    p += 1;
    while (*p != 0) {
        const uint16_t GAME_PTR line;
        p += 2;
        if (p[-1] == 0 || p[-2] == 0) {
            return;
        }
        if (p[0] == '&') {
            p += 4; /* (an unlock condition: the entry counts whatever it says) */
        }
        if (p[0] == '@') {
            return;
        }
        if (p[0] == '*') {
            if (n <= 0) {
                int i;
                for (i = 0; i < 4 && p[i] != 0; i++) {
                }
                for (line = p + i; *line != 0 && *line != 10 && *line != 13 && k < size - 4; line++) {
                    unsigned c = *line;
                    if (c < 0x80) {
                        out[k++] = (char)c;
                    } else if (c < 0x800) {
                        out[k++] = (char)(0xC0 | (c >> 6));
                        out[k++] = (char)(0x80 | (c & 0x3F));
                    } else {
                        out[k++] = (char)(0xE0 | (c >> 12));
                        out[k++] = (char)(0x80 | ((c >> 6) & 0x3F));
                        out[k++] = (char)(0x80 | (c & 0x3F));
                    }
                }
                while (k > 0 && out[k - 1] == ' ') {
                    k--;
                }
                out[k] = '\0';
                return;
            }
            n--;
        }
        while (*p != 0 && *p != 10 && *p != 13) {
            p++;
        }
        if (*p != 0) {
            p++;
        }
    }
}
/* Round 169: what the modern camera (gs/cam_modern.c) asks of a fighter: its number, its target's, their health. */
void Port_CamFighters(int objId,int *me,int *foe,int *hp,int *foeHp){
 extern void GAME_PTR BtlChar_FindByObjId(int);
 void GAME_PTR c=BtlChar_FindByObjId(objId);int i,n=BtlChar_GetCount();uint8_t GAME_PTR m;
 *me=*foe=*hp=*foeHp=-1;if(!c)return;
 for(i=0;i<n;i++)if(BtlChar_Get(i)==c)*me=i;
 if(*me<0)return;
 m=(uint8_t GAME_PTR)c+CHR_MEMBERS+rd((uint8_t GAME_PTR)c,CHR_ACTIVE)*MEMBER_SIZE;*hp=rd(m,MEMBER_GAUGE);
 *foe=Port_CamTarget(*me);
 if(*foe>=0&&*foe<n&&(c=BtlChar_Get(*foe))!=0){m=(uint8_t GAME_PTR)c+CHR_MEMBERS+rd((uint8_t GAME_PTR)c,CHR_ACTIVE)*MEMBER_SIZE;*foeHp=rd(m,MEMBER_GAUGE);}
}
/* The name shown: the fighter's own; some of the community's fighters come without any, and get what the button is. */
static void move_name(const uint16_t GAME_PTR names,int k,char *out,int size){
 static const char *const plain[2][FP_MOVES]={{"Skill 1","Skill 2","Technique 1","Technique 2","Ultimate"},
  {"Habilidad 1","Habilidad 2","T\xc3\xa9" "cnica 1","T\xc3\xa9" "cnica 2","T\xc3\xa9" "cnica definitiva"}};
 char any[64];int j;
 entry_name(names,k,out,size);
 if(out[0])return;
 for(j=0;j<FP_MOVES;j++){entry_name(names,j,any,(int)sizeof(any));if(any[0])return;} /* (only this one is missing: he has none) */
 snprintf(out,size,"%s",plain[Port_Setting("mod_language",1)==1][k]);
}
static void read_moves(FpState *st){
 int q,k;
 for(q=0;q<st->viewCount;q++){FpView *v=&st->view[q];void GAME_PTR c;uint8_t GAME_PTR obj;const uint16_t GAME_PTR names;
  if(v->me<0||v->me>=st->actorCount||!st->actor[v->me].present||!st->actor[v->me].player)continue;
  c=BtlChar_Get(v->me);if(!c)continue;
  v->chargeHeld=BtlInput_IsHeld(c,0x200)!=0;
  obj=(uint8_t GAME_PTR)BtlChar_GetObj(c);if(!obj)continue;
  names=*(const uint16_t GAME_PTR GAME_PTR)(obj+0xBC);
  for(k=0;k<FP_MOVES;k++){FpMove *m=&v->move[k];
   move_name(names,k,m->name,(int)sizeof(m->name));
   if(!m->name[0])continue;
   m->cost=k<2?BtlSkill_GetBlastCost(c,k):BtlSuper_GetKiCost(c,k);
   m->usable=(k<2?st->actor[v->me].blast:st->actor[v->me].ki)>=m->cost&&(k<4||st->actor[v->me].poweredUp);
  }
 }
}
/* (the tests, BT3_MOVES_LOG: the list of every fighter, once a fight) */
void Port_MovesLog(void){
 int i,k,n=BtlChar_GetCount();char name[64];
 for(i=0;i<n;i++){void GAME_PTR c=BtlChar_Get(i);uint8_t GAME_PTR obj=c?(uint8_t GAME_PTR)BtlChar_GetObj(c):0;uint8_t GAME_PTR m=c?(uint8_t GAME_PTR)BtlMember_GetActive(c):0;
  if(!obj||!m)continue;
  fprintf(stderr,"bt3: moves: %d",rd(m,0));
  for(k=0;k<FP_MOVES;k++){move_name(*(const uint16_t GAME_PTR GAME_PTR)(obj+0xBC),k,name,(int)sizeof(name));fprintf(stderr," | %s (%d)",name,k<2?BtlSkill_GetBlastCost(c,k):BtlSuper_GetKiCost(c,k));}
  fprintf(stderr,"\n");}
}
static void read_actors(FpState *st){
 int i,q,n=Port_ModHudViewCount(),quad=Port_QuadMode();FpPoint head;
 if(n<1||n>4)n=1;st->viewCount=n;st->actorCount=BtlChar_GetCount();if(st->actorCount>FP_ACTORS)st->actorCount=FP_ACTORS;
 for(q=0;q<n;q++){
  FpView *v=&st->view[q];v->x=n==1?0:(q&1)*256;v->y=n>2&&q>=2?224:0;
  v->w=n==1||(n==3&&q==2)?512:256;v->h=n>2?224:448;v->me=Port_HudPartFighter(q);v->target=Port_CamTarget(v->me);{extern int Port_TakeoverHud(int);v->takeover=Port_TakeoverHud(v->me);{extern int Port_StoryActive(void);if(Port_StoryActive())v->takeover=0;}}
 }
 for(i=0;i<st->actorCount;i++){
  uint8_t GAME_PTR c=(uint8_t GAME_PTR)BtlChar_Get(i);uint8_t GAME_PTR m;FpActor *a=&st->actor[i];
  a->team=Port_Team(i);
  if(!c||(i>=2&&Port_FightConsumed(i-2)))continue;m=(uint8_t GAME_PTR)BtlMember_GetActive(c);if(!m||!rd(m,8)||rd(m,0x40)<=0)continue;
  a->present=1;a->chara=rd(m,0);a->costume=rd(m,4);a->hp=rd(m,0x40);a->hpMax=rd(m,0x44);a->ki=rd(m,0x4c);a->kiMax=rd(m,0x50);
  a->blast=rd(m,0x54);a->blastMax=rd(m,0x58);a->maxPower=rd(m,0x5c);a->poweredUp=BtlChar_TestFlag(c,6);a->player=Port_TargetHuman(i)?rd(c,4)+1:0;a->team=Port_Team(i);a->fusionSeconds=Port_FusionClockSeconds(i);a->fusionMove=a->fusionAttack=-1;a->fusionSwap=0;
  {extern int Port_FusionControlPads(int,int*,int*),Port_FusionControlSeconds(int);if(Port_FusionControlPads(i,&a->fusionMove,&a->fusionAttack)){a->player=a->fusionAttack+1;a->fusionSwap=Port_FusionControlSeconds(i);}}

  {
   extern int Port_SpecialCopiedChara(int);
   int copied = Port_SpecialCopiedChara(i);
   if (copied >= 0) {
    snprintf(a->name,sizeof(a->name),"%s [+%s]",Port_CharaName(a->chara),Port_CharaName(copied));
   } else {
    extern const char *Port_CharaNameCostume(int,int);
    snprintf(a->name,sizeof(a->name),"%s",Port_CharaNameCostume(a->chara,a->costume)); /* round 49 */
   }
  }
  {extern void Port_ReviveHud(int,int*,int*,int*,int*);Port_ReviveHud(i,&a->reviveTarget,&a->reviveProgress,&a->reviveRecovering,&a->reviveInsufficient);}
  {extern void Port_TeamChaseHud(int,int*,int*);Port_TeamChaseHud(i,&a->chaseKind,&a->chaseLeft);} /* round 131 */
  {extern void Port_FollowHud(int,int*,int*);if(!a->chaseKind)Port_FollowHud(i,&a->chaseKind,&a->chaseLeft);} /* round 132 */
  {extern void Port_AssistHud(int,int*,int*,int*);Port_AssistHud(i,&a->assistKind,&a->assistState,&a->assistHelpers);}
  {extern void Port_AssistMoveHud(int,char*,int);Port_AssistMoveHud(i,a->assistMove,(int)sizeof(a->assistMove));if(a->assistMove[0]&&!a->assistKind)a->assistKind=3;} /* round 193 */
  {extern void Port_KaiokenHud(int,int*,int*);Port_KaiokenHud(i,&a->kaioken,&a->kaiokenTension);} /* round 45 */
  {extern int Port_KaiokenNoTint(int);a->kaiokenAndroid=Port_KaiokenNoTint(i);} /* round 61 */
  {extern void Port_SpeedHud(int,int*);int o[7];Port_SpeedHud(i,o);a->speedKind=o[0];a->speedLv=o[1];a->speedLvMax=o[2];a->speedBar=o[3];a->speedCd=o[4];a->speedBlind=o[5];a->speedPp=o[6];} /* round 113 */
  {extern void Port_WearHud(int,int*,int*,int*);Port_WearHud(i,&a->wearBar,&a->wearWarn,&a->wearStyle);} /* round 113/115 */
  {extern int Port_RestHud(int,int*);a->restKind=Port_RestHud(i,&a->restVal);} /* round 170 */
  {extern void Port_MechHud(int,int*);int o[8];Port_MechHud(i,o);a->mechKind=o[0];a->mechVal=o[1];a->mechMax=o[2];a->mechPct=o[3];a->mechStyle=o[4];a->mechAux=o[5];a->mechWheelPack=o[6];a->mechWheelFill=o[7];} /* round 119, 124 */
  {extern void Port_KaiokenHudEx(int,int*,int*,int*);Port_KaiokenHudEx(i,&a->kaiokenSore,&a->kaiokenLock,&a->kaiokenTop);} /* round 49 */
  {extern int Port_FusionReadyMask(void GAME_PTR),Port_FusionConsentHud(int),Port_FusionClockProgress(int);a->fusionReadyMask=Port_FusionReadyMask(c);a->fusionAccept=Port_FusionConsentHud(i);a->fusionProgress=Port_FusionClockProgress(i);}
  sHudLastAlive[i]=*a;
  BtlCharApi_GetNodePos(rd(c,12),0x30,&head);
  for(q=0;q<n;q++)a->visible[q]=Port_ModHudProject(q,&head,&a->x[q],&a->y[q]);
 }
 read_revive_rings(st);
}

/* The defuse cinematic's crack, read even while the stock close-up hides the gauges. */
static short crack_clamp(int v){return (short)(v<-32000?-32000:v>32000?32000:v);}
static void read_defuse_lights(FpState *st){
 extern int Port_DefuseLight(void GAME_PTR,int*,int*),Port_DefuseCrack(void GAME_PTR,int,int*,int);
 int i,q,k,n=0,grow,white,buf[6*FP_CRACK_SEGS];
 if(!st->viewCount){int n=Port_ModHudViewCount();if(n<1||n>4)n=1;st->viewCount=n;
  for(q=0;q<n;q++){FpView *v=&st->view[q];v->x=n==1?0:(q&1)*256;v->y=n>2&&q>=2?224:0;v->w=n==1||(n==3&&q==2)?512:256;v->h=n>2?224:448;v->me=Port_HudPartFighter(q);v->target=Port_CamTarget(v->me);}}
 for(i=0;i<BtlChar_GetCount()&&i<FP_ACTORS;i++){
  uint8_t GAME_PTR c=(uint8_t GAME_PTR)BtlChar_Get(i);FpDefuseLight *l;
  if(n>=FP_CRACKS||!c||!Port_DefuseLight(c,&grow,&white))continue;
  l=&st->defuse[n++];l->active=1;
  for(q=0;q<st->viewCount&&q<FP_VIEWS;q++){
   l->count[q]=Port_DefuseCrack(c,q,buf,FP_CRACK_SEGS);
   for(k=0;k<l->count[q];k++){FpCrackSeg *s=&l->seg[q][k];int *b=buf+6*k;
    s->x0=crack_clamp(b[0]);s->y0=crack_clamp(b[1]);s->x1=crack_clamp(b[2]);s->y1=crack_clamp(b[3]);
    s->alpha=(unsigned char)(b[4]<0?0:b[4]>255?255:b[4]);s->width=(unsigned short)(b[5]<1?1:b[5]>4000?4000:b[5]);}
  }
 }
}

void PortPanels_GameTick(void) {
    static FpState st;
    FpHud GAME_PTR h;

    if (gPortResim) {
        return;
    }
    memset(&st, 0, sizeof(st));
    if (__atomic_load_n(&sSceneVisible,__ATOMIC_ACQUIRE) && gBtlChars != NULL && gBtlSeq != NULL) {
        read_side(&st, 0);
        read_side(&st, 1);
        st.battle = st.side[0].found && st.side[1].found;
        h = gHud;
        {extern int Port_StoryAssistBlocked(void);st.gauges = st.battle && h != NULL && (h->flags & HUD_SHOW_GAUGES) != 0 && !Port_StoryAssistBlocked();}
        if(st.gauges){uint8_t GAME_PTR work=(uint8_t GAME_PTR)Battle_GetWork();st.paused=work&&(rd(work,0x19F0)&0x100)!=0;if(!work||(rd(work,0x19F0)&(0x4000|0x2000|0x8000)))st.gauges=0;else {read_actors(&st);read_fusion_partners(&st);read_moves(&st);}}
        if (st.battle && !st.paused) read_defuse_lights(&st);
    }
    if (!st.battle) {
        memset(sHudLastAlive,0,sizeof(sHudLastAlive));
        memset(sPathKey, 0, sizeof(sPathKey)); /* (a mod switched between fights is looked up again) */
    }
    __atomic_add_fetch(&sSeq, 1, __ATOMIC_ACQ_REL);
    memcpy(&sState, &st, sizeof(st));
    __atomic_add_fetch(&sSeq, 1, __ATOMIC_ACQ_REL);
    sWritten = 1;
}

int PortPanels_Read(FpState *out) {
    if (!__atomic_load_n(&sSceneVisible,__ATOMIC_ACQUIRE)) { memset(out,0,sizeof(*out)); return 1; }
    unsigned a, b;
    int tries;

    if (!sWritten) {
        return 0;
    }
    for (tries = 0; tries < 64; tries++) {
        a = __atomic_load_n(&sSeq, __ATOMIC_ACQUIRE);
        if (a & 1) {
            continue;
        }
        memcpy(out, &sState, sizeof(*out));
        __atomic_thread_fence(__ATOMIC_ACQUIRE);
        b = __atomic_load_n(&sSeq, __ATOMIC_ACQUIRE);
        if (a == b) {
            return 1;
        }
    }
    return 0;
}

