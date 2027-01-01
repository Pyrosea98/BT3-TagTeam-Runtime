/* Round 180: the tower and the endless waves (main menu). The player picks his team in the usual
   select; the rivals are drawn for him, a little stronger on every floor, by the strength the auto battles use
   (health and power as this game loads them, the best form, the mechanic). After a win the next rivals are shown and
   the climb goes on; a defeat, or leaving, ends it. State of the climb: here; its result: headless.c. */
#include "mod_mode_setup.h"
/* Round 209: what the menu asked (mod_mode_setup.h): who plays, how many floors, the health between them, the rivals' saga. */
static int tw_opt(int mode,int key){return MO_Fix(mode,key,Port_Setting(MO_KeyName(mode,key),MO_Default(mode,key)));}
#define TW_FLOORS tw_opt(1,MO_LENGTH)
static int tw_cpu(void){return Port_ModSelectPlayerCount()==0;} /* nobody plays: the CPU has both sides */
extern void Port_CarrySet(int,int) __attribute__((weak));extern int Port_CarryGet(int) __attribute__((weak));
typedef struct TwState{int on,mode,floor,mine,strength,fight,players,p620,p624,announced,seen[12],hp[5];MsPick team[5];}TwState;
static TwState sTw;static MsView sTwView; /* (the floor as it was set up) */ /* (3, Royal Rumble, has no climb: rr_fill) */
/* Round 188: the entry of the main menu the match comes from (1 tower, 2 waves, 3 Royal Rumble, 0 none of them); the
   setting is left for the tests. */
static int sTwPick;
void Port_TowerPick(int mode){sTwPick=mode;}
static int tw_mode(void){return sTwPick>0?sTwPick:getenv("BT3_TOWER_TEST")?Port_Setting("tower_mode",0):0;}
int Port_TowerFloor(void){return sTw.on?sTw.floor:0;}
int Port_TowerMode(void){return sTw.on?sTw.mode:0;}
void Port_TowerEnd(void){sTw.on=0;}
static int tw_allowed(const MsView *v){extern int Port_NetSession(void);
 int m=tw_mode();return !sMsTourOutput&&(m==3?v->mode==2:v->mode==1&&MS_Teams(v)==2)&&!Port_ScenarioActive()&&!Port_StoryActive()&&!Port_NetSession()&&m>0;}
/* Round 183: Royal Rumble (mod_rumble.inc): the players have picked: the others on the stage and all the entrants. */
static int ms_slot_strength(MsView *v,int i){int c=v->pick[i].chara,root=Port_Beta8SelectFormOwner(c);return ms_strength_root(root<0?c:root,c,v->pick[i].costume);}
static int rr_mine(const MsView *v,int i){return v->pick[i].pad>=0||(i==0&&(tw_cpu()||getenv("BT3_TOWER_TEST")));} /* the CPU's favourite stands first */
static int rr_fill(MsView *v){extern void Port_RumbleClear(void);extern int Port_RumbleAdd(int,int);extern void Port_TowerSeed(void);
 int i,n=0,s0=0,got,all=tw_opt(3,MO_LENGTH),saga=tw_opt(3,MO_SAGA),tries,at=v->total;MsPick keep;
 for(i=0;i<v->total;i++)if(rr_mine(v,i)){if(v->pick[i].chara<0)continue;s0+=ms_slot_strength(v,i);n++;}
 if(n<1||at>=MS_MAX)return 0;
 s0/=n;Port_TowerSeed();Port_RumbleClear();if(saga)sg_open(v,saga,NULL,NULL);
 for(i=0;i<v->total;i++)if(v->pick[i].chara<0){int pad=v->pick[i].pad,team=v->pick[i].team;if(!ms_auto_pick_even(v,i,s0-128+Rand_Range(257),AI_R128_FAIR_DIFF_Q8/2,&got))return 0;v->pick[i].pad=pad;v->pick[i].team=team;}
 keep=v->pick[at];
 for(i=v->total,tries=0;i<all&&tries<300;tries++){if(v->saga&&tries>=all*3)sg_all(v,NULL,NULL); /* (few fighters in that saga: the rest from anywhere) */
  if(!ms_auto_pick_even(v,at,s0-128+Rand_Range(257),AI_R128_FAIR_DIFF_Q8/2,&got))break;i+=Port_RumbleAdd(v->pick[at].chara,v->pick[at].costume);}
 v->pick[at]=keep;v->error=0;sg_all(v,NULL,NULL);return 1;}
static int tw_boss(int floor){return floor%5==0;}
/* What floor `floor` adds to the strength of its rivals (Q8 of a doubling: 256 = twice as strong). */
static int tw_step(int mode,int floor){int n=TW_FLOORS,top=184+(n-10)*6,d=mode==1?-320+(top+320)*(floor-1)/(n>1?n-1:1):-320+40*(floor-1);if(tw_boss(floor))d+=64;return d>900?900:d;} /* (the last floor of a tall tower is harder, and the way to it gentler) */
static int tw_rivals(int mode,int floor,int mine){int n;if(tw_boss(floor))return 1;n=mode==1?mine:1+(floor-1)/3;return n<1?1:n>5?5:n;}
static int tw_strength(MsView *v){int i,total=0;
 for(i=0;i<sTw.mine;i++)total+=ms_slot_strength(v,i);
 return sTw.mine>0?total/sTw.mine:0;}
/* The two teams of this floor, ready to be confirmed. */
static int tw_fill(MsView *v){int n=tw_rivals(sTw.mode,sTw.floor,sTw.mine),sizes[2],i,want,got=0,diff=0;
 sizes[0]=sTw.mine;sizes[1]=n;v->mode=1;if(!MS_Layout(v,sizes,2))return 0;
 for(i=0;i<sTw.mine;i++)v->pick[i]=sTw.team[i];
 for(i=sTw.mine;i<v->total;i++){memset(&v->pick[i],0,sizeof(v->pick[i]));v->pick[i].team=1;v->pick[i].pad=-1;v->pick[i].chara=-1;}
 want=sTw.strength+tw_step(sTw.mode,sTw.floor)+ms_size_q8(sTw.mine,n,2);
 {int a,saga=tw_opt(sTw.mode,MO_SAGA);if(saga)sg_open(v,saga,NULL,NULL);
  if(Port_CarrySet)for(a=0;a<16;a++){int slot=a<v->total?MS_RootSlot(v,a):-1;Port_CarrySet(a,sTw.floor>1&&slot>=0&&slot<sTw.mine?sTw.hp[slot]:-1);}}
 for(i=sTw.mine;i<v->total;i++){int t,k,again=1; /* (not one of the last twelve rivals, while there is another as strong) */
  for(t=0;t<10&&again;t++){if(!ms_auto_pick_even(v,i,want-diff+(t?Rand_Range(97)-48:0),AI_R128_FAIR_DIFF_Q8/2,&got)){sg_all(v,NULL,NULL);return 0;}
   for(k=again=0;k<12;k++)if(sTw.seen[k]==v->pick[i].chara+1)again=1;}
  memmove(sTw.seen+1,sTw.seen,sizeof(sTw.seen)-sizeof(sTw.seen[0]));sTw.seen[0]=v->pick[i].chara+1;diff=got-(want-diff);
  fprintf(stderr,"bt3: tower: floor %d rival %d (outfit %d) strength %d for %d\n",sTw.floor,v->pick[i].chara,v->pick[i].costume+1,got,want);}
 sg_all(v,NULL,NULL);v->error=0;sTwView=*v;return 1;}
static int tw_start(MsView *v){int i,n=0;extern void Port_TowerSeed(void);
 for(i=0;i<v->total;i++)if(v->pick[i].team==0){if(v->pick[i].chara<0||n>=5)return 0;sTw.team[n++]=v->pick[i];}
 if(n<1)return 0;
 Port_TowerSeed();memset(sTw.seen,0,sizeof(sTw.seen));for(i=0;i<5;i++)sTw.hp[i]=-1;
 sTw.mine=n;sTw.mode=tw_mode()==2?2:1;sTw.floor=1;sTw.fight=Port_ModesFight();sTw.players=Port_ModSelectPlayerCount();
 sTw.p620=*(int*)((char*)gProgress+0x620);sTw.p624=*(int*)((char*)gProgress+0x624);
 sTw.strength=tw_strength(v);sTw.on=1;
 if(!tw_fill(v)){sTw.on=0;return 0;}
 fprintf(stderr,"bt3: tower: mode %d starts, %d fighter(s), strength %d\n",sTw.mode,n,sTw.strength);return 1;}
/* What the CPU climbs by itself is not the player's record. */
static const char *tw_best_key(void){return sTw.mode==1?(sTw.players?"tower_best":"tower_best_cpu"):(sTw.players?"waves_best":"waves_best_cpu");}
static int tw_last(void){return sTw.mode==1?TW_FLOORS:tw_opt(2,MO_LENGTH);} /* 0: no end */
/* The health each one goes up with: all of it, what he had and a third more, or what he had; whoever falls in the last
   case is out, and a player who falls goes on with a mate who is the CPU's. */
static void tw_carry(void){int i,a,n=0,heal=tw_opt(sTw.mode,MO_HEAL),hp[5];
 for(i=0;i<5;i++)sTw.hp[i]=-1;
 if(!heal||!Port_CarryGet)return;
 for(i=0;i<sTw.mine;i++){hp[i]=1000;for(a=0;a<16;a++)if(MS_RootSlot(&sTwView,a)==i){int h=Port_CarryGet(a);if(h>=0)hp[i]=h;break;}}
 for(i=0;i<sTw.mine;i++){int h=heal==1?(hp[i]+350>1000?1000:hp[i]+350):hp[i];
  if(h<=0){int k;if(sTw.team[i].pad<0)continue;for(k=0;k<sTw.mine;k++)if(sTw.team[k].pad<0&&hp[k]>0){sTw.team[k].pad=sTw.team[i].pad;break;}continue;}
  sTw.team[n]=sTw.team[i];sTw.hp[n++]=h<10?10:h;}
 if(n>0)sTw.mine=n;
 fprintf(stderr,"bt3: tower: %d go on, health %d %d %d %d %d (thousandths)\n",sTw.mine,sTw.hp[0],sTw.hp[1],sTw.hp[2],sTw.hp[3],sTw.hp[4]);}
int Port_ModeAutoStage(void){return sTw.on?tw_cpu()&&(sTw.floor>1||getenv("BT3_TOWER_CPU")):getenv("BT3_TOWER_CPU")!=NULL;} /* no stage to choose between floors when the CPU plays */
static void tw_announce(void){extern void Port_UiNotice(const char*);char line[160];int es=Port_Setting("mod_language",1)==1,best=Port_Setting(tw_best_key(),0);
 if(sTw.mode==1)snprintf(line,sizeof(line),es?"Torre: piso %d de %d%s  (récord: %d)":"Tower: floor %d of %d%s  (best: %d)",sTw.floor,TW_FLOORS,tw_boss(sTw.floor)?(es?" - JEFE":" - BOSS"):"",best);
 else snprintf(line,sizeof(line),es?"Oleada %d%s  (récord: %d)":"Wave %d%s  (best: %d)",sTw.floor,tw_boss(sTw.floor)?(es?" - JEFE":" - BOSS"):"",best);
 Port_UiNotice(line);}
/* The fight of a floor is over (headless.c). 1: the select opens again for the next one. */
int Port_TowerResult(int winner,int aborted){extern void Port_UiNotice(const char*);extern int Port_ModesChoosePlayers(int,int);
 char line[160];const char *key;int es=Port_Setting("mod_language",1)==1,done;
 if(!sTw.on)return 0;
 key=tw_best_key();done=!aborted&&winner==0?sTw.floor:sTw.floor-1;
 if(done>Port_Setting(key,0)){Port_SettingSave(key,done);Port_SettingsWrite();}
 fprintf(stderr,"bt3: tower: floor %d: %s\n",sTw.floor,aborted?"left":winner==0?"won":"lost");
 if(!aborted&&winner==0&&(!tw_last()||sTw.floor<tw_last())){
  tw_carry();
  sTw.floor++;gProgress->mode=Port_ModesChoosePlayers(sTw.fight>0?sTw.fight-1:0,sTw.players>=0?sTw.players:1);
  *(int*)((char*)gProgress+0x620)=sTw.p620;*(int*)((char*)gProgress+0x624)=sTw.p624;return 1;}
 if(!aborted&&winner==0&&sTw.mode==2)snprintf(line,sizeof(line),es?"¡Oleadas superadas! Las %d, una tras otra.":"All %d waves cleared!",done);
 else if(!aborted&&winner==0)snprintf(line,sizeof(line),es?"¡Torre superada! Los %d pisos, uno tras otro.":"Tower cleared! All %d floors in a row.",TW_FLOORS);
 else if(sTw.mode==1)snprintf(line,sizeof(line),es?"Fin de la torre: pisos superados, %d de %d":"The climb ends: floors cleared, %d of %d",done,TW_FLOORS);
 else snprintf(line,sizeof(line),es?"Fin de las oleadas: superadas, %d":"The waves end: cleared, %d",done);
 Port_UiNotice(line);sTw.on=0;return 0;}
