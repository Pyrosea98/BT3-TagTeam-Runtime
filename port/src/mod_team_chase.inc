/*
 * Round 131: Team Chase and the CPU that goes to a fallen teammate. Adapted from "Budokai Tenkaichi 3 Tag Team Mod (PC
 * Recomp)" by tehmufti (src/battle/tag_chase.c and tag_cpu_revive.c, GNU AGPL 3, Beta .8) to this runtime's fighters,
 * targets, assists and revival.
 *
 * Team Chase: a melee blow sends an enemy flying; the attacker's teammate dashes after it and hits it on, then the
 * attacker, in turns; after `team_chase_links` chases the last turn is the finisher: one knocks it up, the other spikes it
 * down. Every dash, blow and point of damage is the game's own (its actions 0x19, 0x6D..0x6F, 0x5A..0x5D). A player
 * presses Dash (Cross) on his turn and Blast (Triangle) for the finisher. The opener pays Ki.
 * Never online, in replays, in Story, in the Grand modes, nor in the learning's paired fights.
 */
extern int Port_IsEnemy(int,int),Port_ClashPartner(int),Port_SequencePartner(int),Port_ClashActorBusy(int),Port_FusionConsumedActor(int);
extern int Port_StoryActive(void),Port_AutoBattlePairPhase(void),Port_CpuBand(int),Port_Beta8SizeClass(int,int);
extern int BtlChar_TestFlag(void*,int),BtlChar_IsDead(void*),BtlSeq_IsFighting(void);
extern float BtlAct_GetHeight(void*);
extern void BtlAnim_Play(void*,int,float),BtlCharSnd_PlayCommon(void*,int),BtlCharApi_GetNodePos(int,int,void*);
extern int EftImpact_SpawnBlast(void*,float,float);
extern void EftGndDust_SpawnBurst(int,float,float),EftGndDust_SpawnLandingScaled(int,void*,void*,float,float);
extern float atan2f(float,float),sinf(float),cosf(float);
extern int gPortTarget[16];
#define TC_N 16
#define TC_DASH 0x19
#define TC_REACH 60.f       /* the strike is asked for inside this distance */
#define TC_STANDOFF 170.f   /* who chases next follows along at this distance */
#define TC_STOP 45.f        /* never carried nearer than this */
#define TC_RANGE 1500.f
#define TC_KEY_DASH 0x2u    /* BTLB_DASH, BTLB_BLAST and the same buttons unmapped */
#define TC_KEY_BLAST 0x4u
#define TC_KEYS (0x2u|0x4u|0x01000000u|0x10000000u|0x20000000u)
enum {TC_NONE,TC_TURN,TC_RUN,TC_STRIKE,TC_CRASH};
static struct {int state,victim,opener,partner,turn,other,links,ticks,window,act,fin,retry,cooldown,kind,wait,lost,want,dashed,ground,earlyReq;unsigned early,skipped;} sTc;
static int sTcPrev[TC_N],sTcMask[TC_N],sTcSaid;
static unsigned sTcHeld[TC_N],sTcPress[TC_N],sTcRng=0x2545F491u;

int Port_CpuReviveBusy(int who);
static int tc_rand(int n){sTcRng^=sTcRng<<13;sTcRng^=sTcRng>>17;sTcRng^=sTcRng<<5;return (int)(sTcRng%(unsigned)(n>0?n:1));}
static int tc_count(void){int n=BtlChar_GetCount();return n>TC_N?TC_N:n;}
static int tc_local(void){void*w=Battle_GetWork();return w&&gBtlSeq!=NULL&&BtlChar_GetCount()>2&&!Grand_Count()&&!Port_NetActive()&&!BattleReplay_IsActive()&&!Port_StoryActive()&&BtlSeq_GetState()==3;}
static int tc_on(void){return tc_local()&&Port_Setting("team_chase",1)&&!Port_AutoBattlePairPhase();}
static void*tc_gauge(int i){void*c=i>=0&&i<tc_count()?BtlChar_Get(i):0;return c?BtlMember_GetActive(c):0;}
static int tc_hp(int i){void*m=tc_gauge(i);return m&&as_read(m,8)?as_read(m,0x40):0;}
static int tc_act(int i){return BtlAct_GetCurrent(BtlChar_Get(i));}
static float*tc_pos(int i){void*c=i>=0&&i<tc_count()?BtlChar_Get(i):0;return c?(float*)BtlChar_GetPos(c):0;}
static float tc_dist(int a,int b){float*p=tc_pos(a),*q=tc_pos(b),x,y,z;if(!p||!q)return 1e9f;x=p[0]-q[0];y=p[1]-q[1];z=p[2]-q[2];return sqrtf(x*x+y*y+z*z);}
static int tc_present(int i){return i>=0&&i<tc_count()&&!Port_FusionConsumedActor(i)&&tc_gauge(i)!=0;}
static int tc_giant(int i){void*m=tc_gauge(i);return m&&Port_Beta8SizeClass(as_read(m,0),as_read(m,4))==4;}
/* The two of a chase must be free of everything that owns a fighter: clashes, sequences, helpers, cut-ins. */
static int tc_owned(int i){void*c=BtlChar_Get(i);return BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)||Port_SequencePartner(i)>=0||sAssist[i].state||Port_ReviveProtected(i);}
static int tc_launched(int a){return a==0xD5||a==0xD6||a==0xDF;}
static int tc_hurt(int a){return (a>=0xBD&&a<=0xD6)||a==0xD9||a==0xDF||a==0xE0||(a>=0xE6&&a<=0xE9);}
static int tc_ground(int a){return a==0xD8||(a>=0xDA&&a<=0xDE)||(a>=0xE1&&a<=0xE5);}
static int tc_links(void){return as_bound("team_chase_links",3,1,8);}
void Port_TeamChaseReset(void){memset(&sTc,0,sizeof(sTc));memset(sTcPrev,0,sizeof(sTcPrev));memset(sTcMask,0,sizeof(sTcMask));memset(sTcHeld,0,sizeof(sTcHeld));memset(sTcPress,0,sizeof(sTcPress));sTcSaid=0;}
/* 1 + the enemy a chaser is after (Port_UpdateTarget keeps it), 0 when free. */
int Port_TeamChaseTarget(int who){return sTc.state&&(who==sTc.turn||who==sTc.other)?sTc.victim+1:0;}
int Port_TeamChaseRunning(void){return sTc.state!=TC_NONE;}
int Port_TeamChaseVictim(int who){return sTc.state&&who==sTc.victim;}

/* `speed` units along the line to the enemy, never nearer than `stop` nor through a wall. */
static void tc_step(int who,int foe,float stop,float speed){
 float*p=tc_pos(who),*e=tc_pos(foe),d,k,point[4],yaw;unsigned char*c=(unsigned char*)BtlChar_Get(who);
 if(!p||!e)return;d=tc_dist(who,foe);if(!(d>stop&&d<1e6f))return;
 k=d-speed;if(k<stop)k=stop;k/=d;
 point[0]=e[0]+(p[0]-e[0])*k;point[1]=e[1]+(p[1]-e[1])*k;point[2]=e[2]+(p[2]-e[2])*k;point[3]=1;
 yaw=atan2f(e[0]-point[0],e[2]-point[2]);
 if(Port_AssistPathBlocked(p,point)||!Port_AssistSafePoint(who,point)||!Port_AssistCommitPosition(who,point,yaw))return;
 p[0x94/4]=yaw;memcpy(c+0x100,c+0x10,0xF0);
}
static void tc_end(const char*why){
 if(sTcSaid<200){sTcSaid++;fprintf(stderr,"bt3: team chase: ends after %d chases%s: %s\n",sTc.links,sTc.fin?" and the finisher":"",why);}
 {int cd=as_bound("team_chase_rest_s",6,1,60)*30;memset(&sTc,0,sizeof(sTc));sTc.cooldown=cd;}
}
static void tc_swap(void){int t=sTc.turn;sTc.turn=sTc.other;sTc.other=t;}
static void tc_ask(int act,int vanish){unsigned char*c=(unsigned char*)BtlChar_Get(sTc.turn);
 sTc.kind=vanish;sTc.want=act;*(int*)(c+0xD68)=Port_TargetHuman(sTc.turn)?1:0; /* (a CPU's blow takes no camera) */
 BtlAct_Request(c,act);sTc.state=TC_STRIKE;sTc.act=0;}
static void tc_vanish(void){tc_ask(sTc.fin==1?0x5C:sTc.fin==2?0x5D:(sTc.links&1)?0x5A:0x5B,1);}
static void tc_blow(void){tc_ask(sTc.fin==1?0x6D:sTc.fin==2?0x6E:BtlAct_GetHeight(BtlChar_Get(sTc.victim))<100.f?0x6D:0x6F,0);}
static void tc_dash(int who){sTc.skipped&=~(1u<<who);BtlAct_Request(BtlChar_Get(who),TC_DASH);}
static void tc_skip(int who){if(sTc.skipped&(1u<<who))return;sTc.skipped|=1u<<who;BtlAnim_Play(BtlChar_Get(who),TC_DASH,.15f);}
static void tc_go(void){float d;sTc.early&=~(1u<<sTc.turn);gPortTarget[sTc.turn]=sTc.victim;sTc.act=sTc.lost=sTc.dashed=0;
 d=tc_dist(sTc.turn,sTc.victim);if(d<=TC_REACH){tc_blow();return;}if(!(d<=TC_RANGE)){tc_vanish();return;}
 if(tc_act(sTc.turn)!=TC_DASH)tc_dash(sTc.turn);sTc.state=TC_RUN;}
static void tc_spike(void){tc_swap();sTc.fin=2;sTc.retry=0;tc_go();}
static void tc_landed(void){
 if(sTc.fin==1){tc_spike();return;}
 if(sTc.fin>=2){struct{float pos[4],dir[4];int id,obj,a,b;}arg;void*v=BtlChar_Get(sTc.victim);int obj=as_read(v,12);
  sTc.fin=3;sTc.state=TC_CRASH;sTc.act=0;memset(&arg,0,sizeof(arg));BtlCharApi_GetNodePos(obj,17,arg.pos);arg.pos[3]=1;arg.dir[1]=-1;arg.obj=obj;
  EftImpact_SpawnBlast(&arg,1.2f,0.f);BtlCharSnd_PlayCommon(v,71);return;}
 sTc.links++;tc_swap();sTc.state=TC_TURN;sTc.act=0;sTc.ticks=sTc.window=24;sTc.wait=2;
}
static int tc_open(int victim){
 int j,n=tc_count(),opener=-1,partner=-1,cost=0,a,pct;float best=1e9f,d;void*m;
 for(j=0;j<n;j++){if(j==victim||!Port_IsEnemy(j,victim)||!tc_present(j)||gPortTarget[j]!=victim||tc_hp(j)<=0||tc_giant(j)||tc_owned(j))continue;
  a=tc_act(j);if(a<0x44||a>=0xAE)continue;d=tc_dist(j,victim);if(d<best){best=d;opener=j;}}
 if(opener<0)return 0;
 best=TC_RANGE;
 for(j=0;j<n;j++){if(j==opener||j==victim||Port_Team(j)!=Port_Team(opener)||!Port_IsEnemy(j,victim)||!tc_present(j)||tc_hp(j)<=0||tc_giant(j)||tc_owned(j)||Port_CpuReviveBusy(j))continue;
  a=tc_act(j);
  if(!Port_TargetHuman(j)){if(a<0xB||a>=0x44||!Port_Setting("team_chase_cpu",1))continue;}
  else if(a>=0xBD||gPortTarget[j]!=victim)continue;
  d=tc_dist(j,victim);if(d<best){best=d;partner=j;}}
 if(partner<0)return 0;
 m=tc_gauge(opener);pct=as_bound("team_chase_ki_cost_percent",10,0,100);cost=(int)((long long)as_read(m,0x50)*pct/100);
 if(as_read(m,0x4c)<cost)return 0;
 if(!Port_TargetHuman(partner)&&!Port_TargetHuman(opener)){sTc.cooldown=30;if(tc_rand(100)>=25+12*Port_CpuBand(partner))return 0;sTc.cooldown=0;}
 if(BtlChar_TestFlag(BtlChar_Get(opener),6))cost=0; /* round 207: in MAX POWER the ki is the ultimate's */
 *(int*)((unsigned char*)m+0x4c)-=cost;
 {int skipped=sTc.skipped;memset(&sTc,0,sizeof(sTc));sTc.skipped=skipped;}
 sTc.victim=victim;sTc.opener=opener;sTc.partner=partner;sTc.turn=partner;sTc.other=opener;sTc.ticks=sTc.window=33;sTc.wait=3;sTc.state=TC_TURN;
 if(sTcSaid<200){sTcSaid++;fprintf(stderr,"bt3: team chase: actor%d launches actor%d, actor%d goes after it (Ki %d)\n",opener,victim,partner,cost);}
 return 1;
}
/* While one strikes the other gets ready: a CPU follows along, a player may press early. */
static void tc_early(void){int next,a,o=sTc.other;
 if(sTc.fin==2||sTc.fin==3)return;
 if(sTc.fin==1)next=1;
 else{next=sTc.links+1<tc_links();
  if(!(sTc.early&(1u<<o))){if(Port_TargetHuman(o)&&!(sTcPress[o]&(next?TC_KEY_DASH:TC_KEY_BLAST)))return;sTc.early|=1u<<o;sTc.earlyReq=0;}}
 if(!next||tc_owned(o))return;
 a=tc_act(o);if(a==TC_DASH){tc_skip(o);tc_step(o,sTc.victim,TC_STANDOFF,28.f);return;}
 if(a<0xB||a>=0x44||sTc.earlyReq>=3)return;sTc.earlyReq++;if(tc_dist(o,sTc.victim)<=TC_STANDOFF)return;
 gPortTarget[o]=sTc.victim;tc_dash(o);
}
static void tc_run(void){int a,w=sTc.turn;unsigned char*c;
 if(!tc_present(sTc.victim)||!tc_present(w)||!tc_present(sTc.other)){tc_end("somebody left");return;}
 sTcMask[w]=sTcMask[sTc.other]=1;a=tc_act(sTc.victim);
 if(sTc.state==TC_CRASH){sTc.act++;
  if(tc_ground(a)){void*v=BtlChar_Get(sTc.victim);int obj=as_read(v,12);float g[4],up[4]={0,-1,0,1};memcpy(g,(unsigned char*)v+0xC0,sizeof(g));g[3]=1;
   EftGndDust_SpawnLandingScaled(obj,g,up,1.f,.8f);EftGndDust_SpawnBurst(obj,.8f,1.f);BtlCharSnd_PlayCommon(v,0x25);tc_end("the enemy hits the ground");}
  else if(!tc_hurt(a)||sTc.act>=60)tc_end("done");
  return;}
 if(tc_hurt(a))sTc.ground=0;else if(++sTc.ground>4){tc_end(tc_ground(a)?"the enemy is down":"the enemy got away");return;}
 if(tc_act(w)>=0xBD||tc_hp(w)<=0||tc_owned(w)){tc_end("the chaser is busy");return;}
 if(sTc.state==TC_TURN){
  if(!Port_TargetHuman(w)){if(++sTc.act<sTc.wait)return;}
  else if(!(sTc.early&(1u<<w))){if(sTc.ticks<=0){tc_end("no button");return;}sTc.ticks--;
   if(!(sTcPress[w]&(sTc.links<tc_links()?TC_KEY_DASH:TC_KEY_BLAST)))return;}
  sTc.retry=0;if(sTc.links>=tc_links()){sTc.earlyReq=0;sTc.early&=~(1u<<w);sTc.fin=1;tc_swap();if(tc_owned(sTc.turn)||tc_act(sTc.turn)>=0xBD||tc_hp(sTc.turn)<=0){tc_end("the partner is busy");return;}}
  tc_go();return;}
 tc_early();c=(unsigned char*)BtlChar_Get(w);sTc.act++;
 if(Port_TargetHuman(w))*(int*)(c+0xD68)=1;
 if(sTc.state==TC_RUN){a=tc_act(w);
  if(sTc.dashed&&a>=0x44&&a<0xAE){sTc.want=a;sTc.kind=0;sTc.state=TC_STRIKE;sTc.act=0;return;} /* struck by himself */
  if(tc_dist(w,sTc.victim)<=TC_REACH){tc_blow();return;}
  if(a!=TC_DASH){if(++sTc.lost>=4)tc_vanish();return;}
  sTc.lost=0;sTc.dashed=1;tc_skip(w);if(sTc.act>=48){tc_vanish();return;}
  tc_step(w,sTc.victim,TC_STOP,28.f);return;}
 if(tc_act(w)==sTc.want&&BtlChar_TestFlag(c,0x5B)){tc_landed();return;}
 if(!sTc.kind)tc_step(w,sTc.victim,TC_STOP,20.f);
 if(sTc.act<(sTc.kind?57:12))return;
 if(!sTc.kind&&sTc.retry<2){sTc.retry++;tc_go();return;}
 if(sTc.fin==1){tc_spike();return;}
 tc_end("the blow missed");
}
void Port_TeamChaseTick(void){int i,n=tc_count(),was;
 if(as_paused()){memset(sTcPress,0,sizeof(sTcPress));return;}
 memset(sTcMask,0,sizeof(sTcMask));
 if(!tc_on()){if(sTc.state)tc_end("off");for(i=0;i<n;i++){sTcPrev[i]=tc_act(i);sTcPress[i]=0;}return;}
 if(sTc.cooldown>0)sTc.cooldown--;
 for(i=0;i<n;i++){int now;if(!tc_present(i))continue;now=tc_act(i);was=sTcPrev[i];sTcPrev[i]=now;
  if(sTc.state||sTc.cooldown||!tc_launched(now)||tc_launched(was)||tc_hp(i)<=0)continue;tc_open(i);}
 if(sTc.state&&sTc.victim>=0)tc_run();
 for(i=0;i<n;i++)sTcPress[i]=0;
}
/* The input record: Dash and Blast of the two chasers belong to the chase. The presses are kept for the next tick. */
unsigned Port_TeamChaseInput(int who,unsigned buttons){
 if(who<0||who>=TC_N)return buttons;
 sTcPress[who]|=buttons&~sTcHeld[who];sTcHeld[who]=buttons;
 return sTc.state&&sTcMask[who]?buttons&~TC_KEYS:buttons;
}
/* out: 0 none / 1 Cross: chase / 2 Triangle: finish; what is left of the window in per mille. */
void Port_TeamChaseHud(int who,int*kind,int*left){int next=sTc.links;*kind=*left=0;
 if(!sTc.state||who<0||who>=TC_N||!Port_TargetHuman(who))return;
 if(who==sTc.turn){if(sTc.state!=TC_TURN)return;*left=sTc.window>0?sTc.ticks*1000/sTc.window:0;}
 else if(who==sTc.other){if(sTc.fin||(sTc.state!=TC_RUN&&sTc.state!=TC_STRIKE)||(sTc.early&(1u<<who)))return;next++;*left=1000;}
 else return;
 *kind=next<tc_links()?1:2;
}

/* ---- a CPU goes to a fallen teammate ------------------------------------------------------------------------------
 * The revival itself is Port_ReviveTick's (range, time, stocks). Until now a CPU revived only when it happened to stand
 * next to the body. It walks there through its own input, as the AI drives it, so it can be hit on the way. */
typedef struct {int body,life,still,hp,climb,rest;float best;} CrHelper;
static CrHelper sCr[TC_N];
static int sCrDown[TC_N],sCrTick,sCrSaid;
void Port_CpuReviveReset(void){memset(sCr,0,sizeof(sCr));memset(sCrDown,0,sizeof(sCrDown));sCrTick=sCrSaid=0;}
int Port_CpuReviveBusy(int who){return who>=0&&who<TC_N&&sCr[who].body>0;}
static int cr_fallen(int i){void*c,*m=tc_gauge(i);extern int Port_StoryNoRevive(int);if(!tc_present(i)||!m||!as_read(m,8)||as_read(m,0x40)>0||as_read(m,0x44)<=0||rv_ringout(i)||Port_StoryNoRevive(i))return 0;c=BtlChar_Get(i);return rv_eligible(c,1);}
static int cr_cost(void){return as_bound("revive_stock_cost",1,0,10)*100000;}
static float cr_radius(void){return (float)as_bound("revive_radius",80,5,400);}
static int cr_free(int i){void*c=BtlChar_Get(i),*m=tc_gauge(i);int a;
 if(!m||Port_TargetHuman(i)||as_read(c,0x1278)!=1||tc_hp(i)<=0||!tc_present(i)||tc_owned(i)||Port_TeamChaseTarget(i)||tc_giant(i))return 0;
 a=tc_act(i);return a>=0xB&&a<0x37&&as_read(m,0x54)>=cr_cost()&&(long long)as_read(m,0x40)*10>=(long long)as_read(m,0x44)*3;}
static void cr_stop(int i,int rest,const char*why){
 if(sCrSaid<120){sCrSaid++;fprintf(stderr,"bt3: cpu revive: actor%d stops going to actor%d after %d s: %s\n",i,sCr[i].body-1,sCr[i].life/30,why);}
 memset(&sCr[i],0,sizeof(sCr[i]));sCr[i].rest=rest;}
/* Per mille and second: difficulty, own health, how near, who is hitting it, how long the body lies, a player down, alone. */
static int cr_will(int i,int body){void*m=tc_gauge(i);int p=90+60*Port_CpuBand(i),hp=(int)((long long)as_read(m,0x40)*100/(as_read(m,0x44)>0?as_read(m,0x44):1)),k,n=tc_count(),up=0,s;float d=tc_dist(i,body);
 if(hp<30)return 0;if(hp<70)p=p*(hp-20)/50;
 p=d<300.f?p*13/10:d<800.f?p:p*6/10;
 for(k=0;k<n;k++){if(!tc_present(k)||tc_hp(k)<=0)continue;
  if(Port_IsEnemy(i,k)){int a=tc_act(k);if(gPortTarget[k]==i&&a>=0x44&&a<0xBD&&tc_dist(i,k)<120.f)p=p*3/10;}else if(Port_Team(k)==Port_Team(i))up++;}
 s=(sCrTick-sCrDown[body])/30;p+=p*(s>10?10:s)/10;if(Port_TargetHuman(body))p=p*14/10;if(up<=1)p=p*15/10;
 return p>1000?1000:p;}
void Port_CpuReviveTick(void){int i,j,n=tc_count();float r=cr_radius();
 if(as_paused())return;
 if(!tc_local()||!rv_gate()||!Port_Setting("cpu_revive_seek",1)){for(i=0;i<n;i++)sCr[i].body=0;return;}
 sCrTick++;
 for(i=0;i<n;i++){CrHelper*h=&sCr[i];int b=h->body-1;float d;
  if(h->rest>0)h->rest--;
  if(b<0)continue;
  h->life++;
  if(tc_hp(i)<=0||Port_TargetHuman(i)){cr_stop(i,0,"it fell");continue;}
  if(!cr_fallen(b)){cr_stop(i,tc_hp(b)>0?0:240,tc_hp(b)>0?"the teammate is up":"the teammate is gone");continue;}
  if(tc_hp(i)<h->hp||tc_act(i)>=0xBD){cr_stop(i,150,"it was hit");continue;}
  if(h->life>360){cr_stop(i,240,"it takes too long");continue;}
  if(tc_owned(i))continue;
  d=tc_dist(i,b);if(h->climb>0)h->climb--;
  if(d<=r*.6f){h->still=0;h->best=d;continue;} /* Port_ReviveCpuHold keeps it there */
  if(h->still>15||Port_AssistPathBlocked(tc_pos(i),tc_pos(b)))h->climb=20;
  if(d<h->best*.96f){h->best=d;h->still=0;}else if(++h->still>150)cr_stop(i,240,"no way through");
 }
 for(i=0;i<n;i++){int helper=-1;
  if(!cr_fallen(i)){sCrDown[i]=0;continue;}
  if(!sCrDown[i]){sCrDown[i]=sCrTick+30+tc_rand(60);continue;} /* (nobody reacts at once) */
  if(sCrTick<sCrDown[i])continue;
  for(j=0;j<n;j++){if(j==i)continue;
   if(sCr[j].body==i+1||(sRevive[j].target==i+1&&!sRevive[j].insufficient))helper=j;
   else if(tc_present(j)&&tc_hp(j)>0&&Port_IsEnemy(j,i)&&tc_dist(j,i)<r*2.5f)helper=j;} /* taken, or an enemy stands over it */
  if(helper>=0)continue;
  for(j=0;j<n;j++){int will;if(j==i||Port_Team(j)!=Port_Team(i)||(sCrTick+j*7)%30||sCr[j].body||sCr[j].rest||!cr_free(j)||tc_dist(i,j)>TC_RANGE)continue;
   will=cr_will(j,i);if(tc_rand(1000)>=will)continue;
   memset(&sCr[j],0,sizeof(sCr[j]));sCr[j].body=i+1;sCr[j].hp=tc_hp(j);sCr[j].best=tc_dist(i,j);
   if(sCrSaid<120){sCrSaid++;fprintf(stderr,"bt3: cpu revive: actor%d goes to actor%d, %d away (chance %d)\n",j,i,(int)sCr[j].best,will);}
   break;}
 }
}
/* The helper's input: the stick is in its movement frame (up: toward its target). 1: it replaces the AI's. */
int Port_CpuReviveInput(int who,unsigned*buttons,float*x,float*y){
 float*a,*b,*t,to,face,flat,dy,r;int body;unsigned key=0;
 if(who<0||who>=TC_N||!sCr[who].body||Port_TargetHuman(who))return 0;body=sCr[who].body-1;
 a=tc_pos(who);b=tc_pos(body);t=tc_pos(gPortTarget[who]);if(!a||!b||!t)return 0;
 r=cr_radius();to=atan2f(b[0]-a[0],b[2]-a[2]);face=atan2f(t[0]-a[0],t[2]-a[2]);
 flat=sqrtf((a[0]-b[0])*(a[0]-b[0])+(a[2]-b[2])*(a[2]-b[2]));dy=b[1]-a[1]; /* (y grows downwards) */
 *x=*y=0.f;
 if(flat>r*.4f){*x=sinf(to-face);*y=-cosf(to-face);if(flat>r*3.f)key|=0x2u;}
 if(sCr[who].climb>0)key=(key&~0x2u)|0x800u;else if(dy>r*.4f)key|=0x1000u;else if(dy<-r*.4f)key|=0x800u;
 *buttons=key;return 1;
}
/* The CPU's brain keeps its hands off these. */
int Port_TeamPlayBusy(int who){return Port_TeamChaseTarget(who)!=0||Port_CpuReviveBusy(who);}
