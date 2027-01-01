/*
 * Round 132: a throw or a won clash can go on (in the way of Raging Blast 2). While the enemy flies away the one who
 * threw it, or won, has half a second: Dash (Cross) runs after it and strikes, Blast (Triangle) vanishes and appears on
 * it. It costs Ki, does less damage than a free blow, happens once for each throw or clash and twice in a combo at most,
 * and the one in the air has a moment to recover (Guard). The rules and their numbers: follow_r132.h (Neon, Gemini); the
 * dash, the blows and the recovery are the game's own actions, as in the team chase (mod_team_chase.inc).
 * Never online, in replays, in Story nor in the Grand modes. Settings combo_follow, combo_follow_cpu.
 */
#include "follow_r132.h"
extern void ChrCam_EndCut(void*);
#define FW_GUARD 0x1u
typedef struct {int victim,evt,evtAge,want,act,lost,asked,cpuAt,rolled,done,hp,ground,retry;} FwRun;
static FollowR132State sFw[TC_N];
static FwRun sFx[TC_N];
static int sFwPrev[TC_N],sFwSaid,sFwTally[6]; /* windows, dashes, vanishes, landed, escaped, nothing */
static unsigned sFwHeld[TC_N],sFwPress[TC_N];

static int fw_on(void){void*w=Battle_GetWork();return w&&gBtlSeq!=NULL&&Port_Setting("combo_follow",1)&&!Grand_Count()&&!Port_NetActive()&&!BattleReplay_IsActive()&&!Port_StoryActive()&&BtlSeq_GetState()==3;}
static FollowR132Cfg fw_cfg(void){FollowR132Cfg c=follow_r132_cfg_default();c.active_ticks=54;c.max_chase_dist_q8=400*256;c.max_vanish_dist_q8=300*256;return c;} /* (this game's units: a thrown enemy is 60 to 200 away) */
static int fw_flying(int a){return tc_launched(a)||a==0xCE||(a>=0xCF&&a<=0xD1)||a==0xD4;}
static int fw_thrown(int a){return a==0xB8||a==0xBA||a==0xBC;}
static int fw_thrower(int a){return a==0xB7||a==0xB9||a==0xBB;}
static int fw_clash(int a){return a==0xFA||a==0xFC;}
static int fw_busy(int i){void*c=BtlChar_Get(i);return !tc_present(i)||tc_hp(i)<=0||BtlChar_IsFrozen(c)||Port_SequencePartner(i)>=0||sAssist[i].state||Port_ReviveProtected(i)||Port_TeamChaseTarget(i)||Port_CpuReviveBusy(i)||tc_giant(i);}
int Port_FollowBusy(int who){return who>=0&&who<TC_N&&(sFw[who].phase==FOLLOW_R132_ST_PENDING||sFw[who].phase==FOLLOW_R132_ST_ACTIVE);}
void Port_FollowReset(void){int i;if(sFwTally[0])fprintf(stderr,"bt3: follow: %d openings after a throw or a clash: %d chased, %d vanished, %d landed, %d recovered in the air\n",sFwTally[0],sFwTally[1],sFwTally[2],sFwTally[3],sFwTally[4]);
 memset(sFx,0,sizeof(sFx));memset(sFwPrev,0,sizeof(sFwPrev));memset(sFwHeld,0,sizeof(sFwHeld));memset(sFwPress,0,sizeof(sFwPress));memset(sFwTally,0,sizeof(sFwTally));sFwSaid=0;for(i=0;i<TC_N;i++){follow_r132_reset(&sFw[i]);sFx[i].victim=-1;}}
static void fw_end(int i,const char*why){FollowR132Cfg c=fw_cfg();
 if(sFwSaid<120&&why){sFwSaid++;fprintf(stderr,"bt3: follow: actor%d on actor%d: %s\n",i,sFx[i].victim,why);}
 if(Port_FollowBusy(i))follow_r132_cancel(&sFw[i],&c);
 if(tc_present(i)&&tc_act(i)==TC_DASH)BtlAct_Request(BtlChar_Get(i),0xB);
 sFx[i].victim=-1;sFx[i].evt=0;}
static void fw_strike(int i,int act){unsigned char*c=(unsigned char*)BtlChar_Get(i);sFx[i].want=act;sFx[i].act=0;sFx[i].hp=tc_hp(sFx[i].victim);*(int*)(c+0xD68)=Port_TargetHuman(i)?1:0;BtlAct_Request(c,act);}
static int fw_blow(int v){return BtlAct_GetHeight(BtlChar_Get(v))<100.f?0x6D:0x6F;}
static void fw_start(int i,FollowR132Act kind){FwRun*f=&sFx[i];void*c=BtlChar_Get(i);
 gPortTarget[i]=f->victim;ChrCam_EndCut(c);f->asked=1;f->lost=f->ground=f->retry=0;
 if(kind==FOLLOW_R132_ACT_VANISH)fw_strike(i,(i^f->victim)&1?0x5A:0x5B);
 else if(tc_dist(i,f->victim)<=TC_REACH)fw_strike(i,fw_blow(f->victim));
 else {f->want=TC_DASH;f->act=0;BtlAct_Request(c,TC_DASH);}}
/* The one in the air: Guard inside its moment, or a CPU that reads it (once, by difficulty). */
static int fw_escapes(int v,FwRun*f){int*ki=(int*)((unsigned char*)tc_gauge(v)+0x4c);
 if(*ki<10000||!fw_flying(tc_act(v)))return 0;
 if(Port_TargetHuman(v)){if(!(sFwPress[v]&FW_GUARD))return 0;}
 else {if(f->rolled)return 0;f->rolled=1;if(tc_rand(100)>=4+9*Port_CpuBand(v))return 0;}
 if(!BtlChar_TestFlag(BtlChar_Get(v),6))*ki-=10000;BtlAct_Request(BtlChar_Get(v),0xD7);return 1;}
static void fw_run(int i,const FollowR132Cfg*cfg){
 FwRun*f=&sFx[i];FollowR132State*s=&sFw[i];FollowR132In in;FollowR132Out out;int v=f->victim,a,va,was=s->phase;void*m;
 if(v<0||!tc_present(v)||tc_hp(v)<=0||fw_busy(i)){fw_end(i,Port_FollowBusy(i)?"it cannot go on":0);follow_r132_reset(s);return;}
 a=tc_act(i);va=tc_act(v);m=tc_gauge(i);
 follow_r132_zero(&in,(int)sizeof(in));in.enabled=1;in.ki=as_read(m,0x4c);in.dist_q8=(int)(tc_dist(i,v)*256.f);in.rival_in_air=fw_flying(va);in.combo_hits=tc_hurt(va);
 in.interrupted=a>=0xBD&&!(a>=0xFA&&a<=0xFC);
 if(f->evt){if(!Port_ClashActorBusy(i)){in.evt=(FollowR132Event)f->evt;f->evt=0;f->cpuAt=2+tc_rand(3)+(4-(Port_CpuBand(i)>4?4:Port_CpuBand(i)));f->rolled=f->asked=0;f->done=0;}
  else if(++f->evtAge>15){fw_end(i,0);return;}}
 if(Port_TargetHuman(i))in.btns_now=(sFwPress[i]&TC_KEY_DASH?FOLLOW_R132_BTN_CHASE:0)|(sFwPress[i]&TC_KEY_BLAST?FOLLOW_R132_BTN_VANISH:0);
 else if(s->phase==FOLLOW_R132_ST_WINDOW&&f->cpuAt>0&&--f->cpuAt==0&&Port_Setting("combo_follow_cpu",1)){
  int mx=as_read(m,0x44),vm=as_read(tc_gauge(v),0x44),k=(int)follow_r132_cpu_decide(s,cfg,Port_CpuBand(i)+1,in.ki,as_read(m,0x50)*3/10,mx>0?(int)((long long)tc_hp(i)*100/mx):100,vm>0?(int)((long long)tc_hp(v)*100/vm):100,0,in.dist_q8,tc_rand(100));
  {extern int Port_CpuBodyNext(int) __attribute__((weak));if(Port_CpuBodyNext&&Port_CpuBodyNext(i))k=0;} /* round 202 */
  in.btns_now=k==1?FOLLOW_R132_BTN_CHASE:k==2?FOLLOW_R132_BTN_VANISH:0;}
 if(a==0xB8)in.interrupted=1;
 out=follow_r132_step(s,cfg,&in);
 if(was==FOLLOW_R132_ST_NONE&&s->phase==FOLLOW_R132_ST_WINDOW)sFwTally[0]++;
 if(s->phase==FOLLOW_R132_ST_PENDING){
  if(!f->asked){fw_start(i,out.req_act);return;}
  if(a==f->want){int ki=0;if(follow_r132_confirm(s,cfg,in.ki,&ki)){if(BtlChar_TestFlag(BtlChar_Get(i),6))ki=0;*(int*)((unsigned char*)m+0x4c)-=ki;sFwTally[s->active_act==FOLLOW_R132_ACT_VANISH?2:1]++;
   if(sFwSaid<120){sFwSaid++;fprintf(stderr,"bt3: follow: actor%d %s actor%d, %d away (Ki %d)\n",i,s->active_act==FOLLOW_R132_ACT_VANISH?"vanishes after":"runs after",v,in.dist_q8/256,ki);}}
   else fw_end(i,"no Ki");}
  return;}
 if(s->phase!=FOLLOW_R132_ST_ACTIVE){
  if(was==FOLLOW_R132_ST_PENDING||was==FOLLOW_R132_ST_ACTIVE)fw_end(i,in.interrupted?"it was hit":"it did not reach it");
  else if(s->phase==FOLLOW_R132_ST_NONE&&!f->evt)f->victim=-1;
  return;}
 if(f->done)return;
 if(out.defend_open&&fw_escapes(v,f)){sFwTally[4]++;fw_end(i,"it recovers in the air");return;}
 f->act++;
 if(f->want==TC_DASH){
  if(tc_hurt(va))f->ground=0;else if(++f->ground>5){fw_end(i,"it got up first");return;}
  if(in.dist_q8<=(int)(TC_REACH*256.f)){fw_strike(i,fw_blow(v));return;}
  if(a!=TC_DASH){if(++f->lost>=4)fw_end(i,"it lost it");return;}
  f->lost=0;tc_step(i,v,TC_STOP,28.f);return;}
 if((a==f->want&&BtlChar_TestFlag(BtlChar_Get(i),0x5B))||(f->act>1&&a>=0x44&&a<0xAE&&tc_hp(v)<f->hp)){f->done=1;sFwTally[3]++;fw_end(i,"lands");return;} /* what comes next is a normal combo */
 if(f->want>=0x6B)tc_step(i,v,TC_STOP,20.f);
 if(f->want>=0x6B&&f->act>=12&&f->retry<2&&tc_hurt(va)){f->retry++;if(in.dist_q8<=(int)(TC_REACH*256.f))fw_strike(i,fw_blow(v));else{f->want=TC_DASH;f->act=f->lost=0;BtlAct_Request(BtlChar_Get(i),TC_DASH);}return;} /* carried on a little: again, as in the team chase */
 if(f->act>=40||(f->act>12&&a!=f->want))fw_end(i,"it misses");
}
void Port_FollowTick(void){int i,j,n=tc_count();FollowR132Cfg cfg;
 if(as_paused()){memset(sFwPress,0,sizeof(sFwPress));return;}
 if(!fw_on()){for(i=0;i<n;i++){if(sFx[i].victim>=0||sFw[i].phase){sFx[i].victim=-1;follow_r132_reset(&sFw[i]);}sFwPrev[i]=tc_act(i);sFwPress[i]=0;}return;}
 cfg=fw_cfg();
 for(i=0;i<n;i++){int now,was,evt=0,by=-1;if(!tc_present(i))continue;now=tc_act(i);was=sFwPrev[i];
  if(!fw_flying(now)||fw_flying(was))continue;
  for(j=0;j<n&&by<0;j++){if(j==i||!Port_IsEnemy(i,j)||!tc_present(j))continue;
   if(fw_thrown(was)&&fw_thrower(sFwPrev[j])&&gPortTarget[j]==i){by=j;evt=FOLLOW_R132_EVT_THROW_END;}
   else if(fw_clash(was)&&(fw_clash(sFwPrev[j])||tc_act(j)==0xB)&&gPortTarget[j]==i){by=j;evt=FOLLOW_R132_EVT_CLASH_WIN;}}
  if(by<0||Port_FollowBusy(by)||fw_busy(by))continue;
  sFx[by].victim=i;sFx[by].evt=evt;sFx[by].evtAge=0;}
 for(i=0;i<n;i++)if(sFx[i].victim>=0||sFw[i].phase!=FOLLOW_R132_ST_NONE){if(sFx[i].victim>=0)fw_run(i,&cfg);else{FollowR132In in;follow_r132_zero(&in,(int)sizeof(in));in.enabled=1;in.combo_hits=1;follow_r132_step(&sFw[i],&cfg,&in);}}
  else sFw[i].combo_uses=0;
 for(i=0;i<n;i++){sFwPrev[i]=tc_act(i);sFwPress[i]=0;}
}
/* The input record: during the half second, and while it runs, Dash and Blast belong to this. */
unsigned Port_FollowInput(int who,unsigned buttons){int ph;
 if(who<0||who>=TC_N)return buttons;
 sFwPress[who]|=buttons&~sFwHeld[who];sFwHeld[who]=buttons;ph=sFw[who].phase;
 return sFx[who].victim>=0&&(ph==FOLLOW_R132_ST_WINDOW||ph==FOLLOW_R132_ST_PENDING||ph==FOLLOW_R132_ST_ACTIVE)?buttons&~TC_KEYS:buttons;}
/* What the blow of a follow-up is worth. */
int Port_FollowDamage(int attacker,int amount){return attacker>=0&&attacker<TC_N&&amount>0&&sFw[attacker].phase==FOLLOW_R132_ST_ACTIVE&&sFw[attacker].dmg_q8>0?(int)((long long)amount*sFw[attacker].dmg_q8/256):amount;}
/* 3: Cross runs after it, Triangle vanishes. */
void Port_FollowHud(int who,int*kind,int*left){FollowR132Cfg c;
 if(who<0||who>=TC_N||!Port_TargetHuman(who)||sFx[who].victim<0||sFw[who].phase!=FOLLOW_R132_ST_WINDOW)return;
 c=fw_cfg();if(as_read(tc_gauge(who),0x4c)<c.chase_cost[sFw[who].combo_uses>0])return;*kind=3;*left=sFw[who].phase_ticks*1000/c.window_ticks;}
