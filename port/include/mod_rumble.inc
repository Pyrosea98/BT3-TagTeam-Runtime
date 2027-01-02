#include "mod_mode_setup.h"
/* Round 183: Royal Rumble: a free-for-all in which whoever falls is relieved, on the spot, by the next of a list of
   entrants, until the list ends and one is left. The relief is the game's own: a survival course brings its next
   opponent in the same way (BtlColl_NextPoolMember). Drawn in the select (mod_tower.inc); a rematch begins again. */
#define RR_MAX 60
static struct {int on,count,next,entered,chara[RR_MAX],costume[RR_MAX];} sRr;
/* Round 211: the standings: in the order they fell (the last one standing is the first), and how many each put out. */
static struct {int fallen,done,down[16],kos[16],who[16],dress[16],rowChara[RR_MAX],rowCostume[RR_MAX],rowKos[RR_MAX],rowPad[RR_MAX];} sRrTab;
void Port_RumbleClear(void){memset(&sRr,0,sizeof(sRr));}
int Port_RumbleAdd(int chara,int costume){int i;if(sRr.count>=RR_MAX)return 0;for(i=0;i<sRr.count;i++)if(sRr.chara[i]==chara)return 0;
 sRr.chara[sRr.count]=chara;sRr.costume[sRr.count++]=costume;sRr.on=1;return 1;}
int Port_RumbleOn(void){return sRr.on&&sMsFight;}
int Port_RumbleLeft(void){return Port_RumbleOn()?sRr.count-sRr.next:0;}
static void rr_fight(int onStage){memset(&sRrTab,0,sizeof(sRrTab));sRr.next=0;sRr.entered=onStage;if(sRr.on)fprintf(stderr,"bt3: rumble: %d on the stage, %d to come\n",onStage,sRr.count);}
static void rr_row(int actor){MsPick p;int c=-1,k=0,n=sRrTab.fallen; /* (as he came in, whatever he has turned into since) */
 if(actor<16&&sRrTab.who[actor]){c=sRrTab.who[actor]-1;k=sRrTab.dress[actor];}else if(Port_ModSelectPlan(&p,actor)){c=p.chara;k=p.costume;}
 if(c<0||n>=RR_MAX)return;
 sRrTab.rowChara[n]=c;sRrTab.rowCostume[n]=k;sRrTab.rowKos[n]=actor<16?sRrTab.kos[actor]:0;
 sRrTab.rowPad[n]=Port_ModSelectPlan(&p,actor)&&p.pad>=0?p.pad+1:0;sRrTab.fallen++;if(actor<16)sRrTab.kos[actor]=0;}
/* A blow finds actor `actor` at 0: the first since he fell? The rest of the combo landed on the same body and each of its
   blows called for another entrant (up to six gone in one fall, rounds 183 to 207). `before`: his health before it. */
int Port_RumbleFirst(int actor,int before){if(actor<0||actor>=16||!Port_RumbleOn())return 0;
 if(before<=0&&sRrTab.down[actor])return 0;
 sRrTab.down[actor]=1;return 1;}
/* Round 209: 1, once, when the entrant announced for `actor` is the one who stands there now. */
static int sRrFresh[16];
int Port_RumbleFresh(int actor,int chara){if(actor<0||actor>=16||!sRrFresh[actor])return 0;if(!Port_RumbleOn()){sRrFresh[actor]=0;return 0;}
 if(chara!=sRrFresh[actor]-1)return 0;sRrFresh[actor]=0;return 1;}
/* Actor `actor` has fallen (btl_char_member.c), `by` put him out (-1: nobody knows). */
void Port_RumbleFall(int actor,int by){extern int BtlChar_GetCount(void),BtlChar_IsDead(void*);extern void *BtlChar_Get(int);int i,left=-1,all;
 if(!Port_RumbleOn()||sRrTab.done||actor<0||actor>=16)return;
 if(by>=0&&by<16&&by!=actor)sRrTab.kos[by]++;
 fprintf(stderr,"bt3: rumble: fall %d: actor %d by %d\n",sRrTab.fallen+1,actor,by);
 rr_row(actor);all=sMsPlan.total+sRr.count;
 if(sRrTab.fallen<all-1)return;
 for(i=0;i<BtlChar_GetCount();i++)if(i!=actor&&BtlChar_Get(i)&&!BtlChar_IsDead(BtlChar_Get(i)))left=i;
 if(left>=0)rr_row(left);
 sRrTab.done=1;
 fprintf(stderr,"bt3: rumble: standings:");for(i=0;i<5&&i<sRrTab.fallen;i++)fprintf(stderr," %d. %d (%d KO)",i+1,sRrTab.rowChara[sRrTab.fallen-1-i],sRrTab.rowKos[sRrTab.fallen-1-i]);fprintf(stderr,"\n");}
/* The row of place `place` (0 the winner); 0 when there is none, or the rumble is not over. */
int Port_RumbleRow(int place,int *chara,int *costume,int *kos,int *pad){int n=sRrTab.fallen-1-place;if(!Port_RumbleOn()||!sRrTab.done||place<0||n<0)return 0;
 *chara=sRrTab.rowChara[n];*costume=sRrTab.rowCostume[n];*kos=sRrTab.rowKos[n];*pad=sRrTab.rowPad[n];return sRrTab.fallen;}
/* The next one in for actor `actor` (btl_char_member.c). Players do not come back: their fight ends with them. */
int Port_RumbleNext(int actor,int *chara,int *costume){extern const char *Port_CharaName(int);extern void Port_UiNotice(const char*);MsPick p;char line[160];const char *n;
 if(!Port_RumbleOn()||sRr.next>=sRr.count||(Port_ModSelectPlan(&p,actor)&&p.pad>=0))return 0;
 *chara=sRr.chara[sRr.next];*costume=sRr.costume[sRr.next];sRr.next++;sRr.entered++;if(actor>=0&&actor<16){sRrTab.who[actor]=*chara+1;sRrTab.dress[actor]=*costume;sRrFresh[actor]=*chara+1;}
 n=Port_CharaName(*chara);
 snprintf(line,sizeof(line),Port_Setting("mod_language",1)==1?"¡Entra %s!  (%d de %d)":"%s comes in!  (%d of %d)",n&&n[0]?n:"?",sRr.entered,sMsPlan.total+sRr.count);
 Port_UiNotice(line);
 fprintf(stderr,"bt3: rumble: actor %d falls, %d (outfit %d) comes in, %d left\n",actor,*chara,*costume+1,sRr.count-sRr.next);return 1;}
int Port_RumblePending(int actor){extern void *BtlChar_Get(int);void *c;if(!Port_RumbleOn())return 0;c=BtlChar_Get(actor);return c&&Port_TagBenchAlive(c)>0;}
/* Round 194: what the fight's panel says of the mode it belongs to (mod_battle_hud.inc). 0: an ordinary fight. */
int Port_ModeBadge(char *out,int n){extern int Port_TowerMode(void),Port_TowerFloor(void),Port_StoryActive(void);int mode=Port_TowerMode(),at=Port_TowerFloor(),es=Port_Setting("mod_language",1)==1,left;
 if(Port_ScenarioActive()||Port_StoryActive())return 0;
 if(mode>0&&sMsFight){const char *boss=at%5==0?(es?"  JEFE":"  BOSS"):"";
  if(mode==1)snprintf(out,n,es?"TORRE  piso %d de %d%s":"TOWER  floor %d of %d%s",at,MO_Fix(1,MO_LENGTH,Port_Setting("tower_floors",10)),boss);else snprintf(out,n,es?"OLEADA %d%s":"WAVE %d%s",at,boss);return 1;}
 if(Port_RumbleOn()){left=Port_RumbleLeft();if(left>0)snprintf(out,n,es?"ROYAL RUMBLE  quedan %d":"ROYAL RUMBLE  %d to come",left);else snprintf(out,n,es?"ROYAL RUMBLE  los últimos":"ROYAL RUMBLE  the last ones");return 1;}
 return 0;}
