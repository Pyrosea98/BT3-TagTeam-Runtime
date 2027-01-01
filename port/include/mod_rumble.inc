/* Round 183: Royal Rumble: a free-for-all in which whoever falls is relieved, on the spot, by the next of a list of
   entrants, until the list ends and one is left. The relief is the game's own: a survival course brings its next
   opponent in the same way (BtlColl_NextPoolMember). Drawn in the select (mod_tower.inc); a rematch begins again. */
#define RR_MAX 30
static struct {int on,count,next,entered,chara[RR_MAX],costume[RR_MAX];} sRr;
void Port_RumbleClear(void){memset(&sRr,0,sizeof(sRr));}
int Port_RumbleAdd(int chara,int costume){int i;if(sRr.count>=RR_MAX)return 0;for(i=0;i<sRr.count;i++)if(sRr.chara[i]==chara)return 0;
 sRr.chara[sRr.count]=chara;sRr.costume[sRr.count++]=costume;sRr.on=1;return 1;}
int Port_RumbleOn(void){return sRr.on&&sMsFight;}
int Port_RumbleLeft(void){return Port_RumbleOn()?sRr.count-sRr.next:0;}
static void rr_fight(int onStage){sRr.next=0;sRr.entered=onStage;if(sRr.on)fprintf(stderr,"bt3: rumble: %d on the stage, %d to come\n",onStage,sRr.count);}
/* The next one in for actor `actor` (btl_char_member.c). Players do not come back: their fight ends with them. */
int Port_RumbleNext(int actor,int *chara,int *costume){extern const char *Port_CharaName(int);extern void Port_UiNotice(const char*);MsPick p;char line[160];const char *n;
 if(!Port_RumbleOn()||sRr.next>=sRr.count||(Port_ModSelectPlan(&p,actor)&&p.pad>=0))return 0;
 *chara=sRr.chara[sRr.next];*costume=sRr.costume[sRr.next];sRr.next++;sRr.entered++;
 n=Port_CharaName(*chara);
 snprintf(line,sizeof(line),Port_Setting("mod_language",1)==1?"¡Entra %s!  (%d de %d)":"%s comes in!  (%d of %d)",n&&n[0]?n:"?",sRr.entered,sMsPlan.total+sRr.count);
 Port_UiNotice(line);
 fprintf(stderr,"bt3: rumble: actor %d falls, %d (outfit %d) comes in, %d left\n",actor,*chara,*costume+1,sRr.count-sRr.next);return 1;}
int Port_RumblePending(int actor){extern void *BtlChar_Get(int);void *c;if(!Port_RumbleOn())return 0;c=BtlChar_Get(actor);return c&&Port_TagBenchAlive(c)>0;}
/* Round 194: what the fight's panel says of the mode it belongs to (mod_battle_hud.inc). 0: an ordinary fight. */
int Port_ModeBadge(char *out,int n){extern int Port_TowerMode(void),Port_TowerFloor(void),Port_StoryActive(void);int mode=Port_TowerMode(),at=Port_TowerFloor(),es=Port_Setting("mod_language",1)==1,left;
 if(Port_ScenarioActive()||Port_StoryActive())return 0;
 if(mode>0&&sMsFight){const char *boss=at%5==0?(es?"  JEFE":"  BOSS"):"";
  if(mode==1)snprintf(out,n,es?"TORRE  piso %d de 10%s":"TOWER  floor %d of 10%s",at,boss);else snprintf(out,n,es?"OLEADA %d%s":"WAVE %d%s",at,boss);return 1;}
 if(Port_RumbleOn()){left=Port_RumbleLeft();if(left>0)snprintf(out,n,es?"ROYAL RUMBLE  quedan %d":"ROYAL RUMBLE  %d to come",left);else snprintf(out,n,es?"ROYAL RUMBLE  los últimos":"ROYAL RUMBLE  the last ones");return 1;}
 return 0;}
