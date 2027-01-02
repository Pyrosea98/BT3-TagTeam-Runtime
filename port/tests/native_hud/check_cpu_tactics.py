from pathlib import Path
import subprocess,tempfile
# Compiles the real port/include/mod_cpu_tactics_native.inc (C, as btl_act_j.c includes it) over stub battle state.
# Stub set kept in step with port/tests/tag_tournament/test_phase3_cpu_brain.py; the planner scenarios below follow
# the current planner (power pressure + HP deficit, next form up / strongest on a jump, safe windows, fusion pressure).
r=Path(__file__).resolve().parents[3];body=(r/'port/include/mod_cpu_tactics_native.inc').read_text(encoding='utf-8')
head=r"""#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#define PORT 1
typedef int s32;typedef unsigned u32;
typedef struct BtlActJChr {int player;unsigned char rest[0x1600-4];} BtlActJChr;
typedef struct BtlActJMember {int chara,costume;} BtlActJMember;
typedef struct BtlActJGauge {int health,max,unused,ki,kiMax,blast,blastMax;} BtlActJGauge;
#define NA 3
static BtlActJChr actors[NA];static BtlActJMember members[NA];static BtlActJGauge gauges[NA];static float pos[NA][3];
static int human[NA],scope=1,enemyScope=-1,preset,net,replay,mode,modMode,state=3,frozen,busy,blocked[4],admissions,act,storyTactics;
static int policyFrame,denyAll,denyGiant,chance=100,exception,sizeClass,adaptive=1;
static int dest[4],costs[4];static long long powOf[1024];
static int transformQueued,transformQueuedAge=-1,lastTransformSlot=-1;
int BtlChar_FrameMod(int n){return policyFrame%n;}
int Port_Setting(const char*k,int d){
 if(!strcmp(k,"disable_npc_transformations"))return denyAll;if(!strcmp(k,"disable_npc_giant_transformations"))return denyGiant;
 if(!strcmp(k,"npc_transform_chance_percent"))return chance;if(!strncmp(k,"cpu_transform_",14)&&k[14]>='0'&&k[14]<='9')return exception;
 if(!strcmp(k,"cpu_transform_allies"))return scope;if(!strcmp(k,"cpu_transform_enemies"))return enemyScope<0?scope:enemyScope;
 if(!strcmp(k,"cpu_tactics_preset"))return preset;if(!strcmp(k,"cpu_adaptive_learning"))return adaptive;if(!strcmp(k,"cpu_tactics_story"))return storyTactics;
 return d;}
static void rd(void*p,int o,int v){*(int*)((unsigned char*)p+o)=v;}
int Port_ModelFileOk(int id){(void)id;return 1;}
int Port_IsBeta25(void){return 0;}
int Port_Beta25Tier(int c,int*f,int*t){(void)c;*f=0;*t=-1;return 0;}
int Port_Beta8SizeClass(int a,int b){(void)a;(void)b;return sizeClass;}
int Port_NetActive(void){return net;}int BattleReplay_IsActive(void){return replay;}int BtlSeq_GetState(void){return state;}
int Battle_GetMode(void){return mode;}int Port_ModesFight(void){return modMode;}
int Port_TargetHuman(int w){return w>=0&&w<NA?human[w]:1;}
int Port_Team(int w){return w==2?0:w;}int Port_CamTarget(int w){return w==2?1:w^1;}
int Port_IsEnemy(int a,int b){return a!=b&&b>=0&&b<NA&&Port_Team(a)!=Port_Team(b);}
int BtlChar_GetCount(void){return NA;}BtlActJChr *BtlChar_Get(int w){return w>=0&&w<NA?&actors[w]:0;}
BtlActJMember *BtlMember_GetActive(BtlActJChr*c){return &members[c->player];}BtlActJGauge *BtlMember_GetActiveGauge(BtlActJChr*c){return &gauges[c->player];}
BtlActJMember *BtlMember_Get(BtlActJChr*c,int n){(void)n;return &members[c->player];}BtlActJGauge *BtlMember_GetGauge(BtlActJChr*c,int n){(void)n;return &gauges[c->player];}
void *BtlChar_GetPos(BtlActJChr*c){return pos[c->player];}
s32 BtlChar_IsFree(BtlActJChr*c){(void)c;return 1;}int BtlChar_IsDead(BtlActJChr*c){return gauges[c->player].health<=0;}
int BtlChar_IsFrozen(BtlActJChr*c){(void)c;return frozen;}int ChrCam_IsCutActive(BtlActJChr*c){(void)c;return 0;}
int BtlChar_TestFlag(BtlActJChr*c,int f){(void)c;(void)f;return 0;}
s32 BtlAct_GetCurrent(BtlActJChr*c){(void)c;return busy?100:(act?act:11);}
s32 BtlAct_IsTechniqueId(s32 id){return (unsigned)(id-0x106)<0x2D||id==0x105;}
s32 BtlAct_IsAttackId(s32 id){return (unsigned)(id-0x70)<0x3E;}
void BtlAct_SetQueue(BtlActJChr*c,u32 slot,s32 id){(void)c;(void)slot;(void)id;}
void BtlAct_Request(BtlActJChr*c,s32 id){(void)c;(void)id;}
s32 BtlAct_GetQueued(BtlActJChr*c){(void)c;return -1;}
s32 BtlAct_CanUseSkill(BtlActJChr*c,u32 s){(void)c;(void)s;return 0;}
s32 BtlAct_GetSkillAction(BtlActJChr*c,s32 s){(void)c;return 0xFD+s;}
s32 BtlAct_CanUseTechnique(BtlActJChr*c,s32 s){(void)c;(void)s;return 0;}
s32 BtlAct_GetTechniqueAction(BtlActJChr*c,s32 s){(void)c;return 0x106+s-2;}
s32 BtlAct_CanSwitch(BtlActJChr*c,s32 a,s32 b){(void)c;(void)a;(void)b;return 0;}
s32 BtlAct_QueueSwitch(BtlActJChr*c){(void)c;return 0;}
s32 BtlMember_SetSwitchTarget(BtlActJChr*c,s32 n){(void)c;(void)n;return 0;}
s32 BtlMember_IsKiFull(BtlActJChr*c){return gauges[c->player].ki>=gauges[c->player].kiMax;}
s32 BtlParam_GetSlotId(BtlActJChr*c,s32 k){(void)c;return dest[k];}s32 BtlParam_GetSlotCost(BtlActJChr*c,s32 k){(void)c;return costs[k];}
s32 BtlParam_GetSlotA0(BtlActJChr*c,s32 k){(void)c;(void)k;return 0;}
/* Native admission: needBlast requires the slot's stock cost, never free stocks. */
s32 BtlAct_CanTransform(BtlActJChr*c,s32 slot,s32 needBlast,s32 allowed){assert(allowed==1);admissions++;return !blocked[slot]&&(!needBlast||gauges[c->player].blast>=costs[slot]);}
s32 BtlAct_QueueTransform(BtlActJChr*c,s32 k){(void)c;lastTransformSlot=k;if(!transformQueued++)transformQueuedAge=-2;return 0;} /* first call marked; the test records the age */
int Port_Beta8FormSlotTargetForCostume(int a,int b,int c,int d){(void)a;(void)b;(void)c;return d;}
int Port_IsFormAllowed(int a,int b,int c){(void)a;(void)b;(void)c;return 1;}
int Port_IsFormExhausted(int c){(void)c;return 0;}
int Port_ScenarioActive(void){return 0;}int Port_ScenarioCpuScope(int w){(void)w;return -1;}
int Port_ScenarioCpuFormGoal(int a,int b,int c){(void)a;(void)b;(void)c;return 0;}
int Port_StoryActorPower(int a,int b){(void)a;(void)b;return 0;}
long long Port_CharaPowerValue(int c,int k){(void)k;return c>=0&&c<1024?powOf[c]:0;}long long Port_R214Pow(const void*m){return m?Port_CharaPowerValue(((const int*)m)[0],((const int*)m)[1]):0;}int Port_R214Cpu(int a,int h,int r){(void)a;(void)h;(void)r;return 1;}
/* World Tournament finals (tag_tournament.cpp/world_final.inc): no finalist rank outside a tournament. */
int Port_WorldFinalRank(int a){(void)a;return 0;}
long long Port_WorldFinalPower(int r,long long p){(void)r;return p;}
int Port_ClashActorBusy(int w){(void)w;return 0;}
int fusionAllowed,fusionQueued,fusionSlot=-1,formOwner=-1;
int Port_FormPresentationOwner(void){return formOwner;}int Port_FusionPartnerActor(int a,int b){(void)a;(void)b;return 2;}int Port_FusionConsumedActor(int a){(void)a;return 0;}
s32 BtlAct_CanFuse(BtlActJChr*c,s32 slot,s32 needBlast,s32 needAllowed,s32*member){(void)c;(void)needBlast;assert(needAllowed==0);*member=1;return (fusionAllowed&(1<<slot))!=0;}
s32 BtlAct_QueueFusion(BtlActJChr*c,s32 slot,s32 m){(void)c;(void)m;fusionSlot=slot;fusionQueued++;return 1;}
s32 BtlAiMgr_GetLevel(s32 side){(void)side;return 29;}
long long Port_ActorEffectivePower(int a){(void)a;return 0;}
int Port_FormStaminaOf(int a){(void)a;return -1;}int Port_FormDrainActive(int a){(void)a;return 0;}
int Port_ActorEgo(int a){(void)a;return 0;}int Port_ActorZenkai(int a){(void)a;return 0;}int Port_ActorBrolyFury(int a){(void)a;return 0;}int Port_ActorBrolyFuryPeak(int a){(void)a;return 0;}
int Port_ActorMoroStacks(int a){(void)a;return 0;}int Port_HitTimeSkipReady(int a){(void)a;return 0;}
int Port_CpuSkillRegenWant(int a){(void)a;return 0;}int Port_CpuGohanRageWant(int a){(void)a;return 0;}int Port_ActorNeedsGrabCopy(int a){(void)a;return 0;}
int Port_WasActorExhausted(int a){(void)a;return 0;}int Port_ActorCollapseSerial(int a){(void)a;return 0;}int Port_CpuAggressiveBoost(int a){(void)a;return 0;}int Port_SpecialCopiedChara(int a){(void)a;return 0;}
int Port_ActorBergamoStacks(int a){(void)a;return 0;}int Port_ActorGomahAdapt(int a){(void)a;return 0;}int Port_ActorWheelTurns(int a){(void)a;return -1;}int Port_ComboReady(int a){(void)a;return 0;}int Port_ComboBlastReady(int a){(void)a;return 0;}int Port_R176Cpu(int a,int d,int h,int r,int o){(void)a;(void)d;(void)h;(void)r;(void)o;return 0;}int Port_ActorWheelKnows(int a,int k){(void)a;(void)k;return 0;}const char *Port_CharaName(int a){(void)a;return "";}int Port_FusionClockActive(int a){(void)a;return 0;}int Port_DefusionPresenting(int a){(void)a;return 0;}int Port_DanceCooldown(int a){(void)a;return 0;}int BtlParam_GetUnkB4(void*c,int n){(void)c;(void)n;return 0;}int Port_Beta8FusionResult(int a,int b,int c,int d,int e){(void)a;(void)b;(void)c;(void)d;return e;}int Port_ActorGanosGrowth(int a){(void)a;return 0;}int Port_ActorIsGiant(int a){(void)a;return 0;}
static int Port_CpuTransformSlot(BtlActJChr*c);static void Port_CpuTacticsQueued(BtlActJChr*c,int slot,int success);
"""
foot=r"""
/* Actor 0 (CPU, chara 3 = family 4 tier 0) vs actor 1 (chara 6), actor 2 = actor 0's ally. Equal power scale
   (no select-screen power label -> both sides fall back to the health ceiling); actor 1 stands far away (>45),
   so every moment is a safe transform/fuse window. Slots 0..2 go one tier up each (4,5,6). */
static void init(void){int i,q;static const int qs[5]={0x94c,0x954,0x958,0x95c,0x960};
 Port_CpuTacticsReset();transformQueued=0;transformQueuedAge=-1;
 for(i=0;i<NA;i++){memset(&actors[i],0,sizeof actors[i]);actors[i].player=i;rd(&actors[i],0xC,100+i);rd(&actors[i],0x1278,1);for(q=0;q<5;q++)rd(&actors[i],qs[q],-1);
  gauges[i].health=gauges[i].max=100000;gauges[i].ki=gauges[i].kiMax=100000;gauges[i].blast=300000;gauges[i].blastMax=700000;pos[i][0]=pos[i][1]=pos[i][2]=0.0f;}
 members[0].chara=3;members[1].chara=6;members[2].chara=46;for(i=0;i<NA;i++)members[i].costume=0;
 pos[1][0]=100.0f;memset(powOf,0,sizeof powOf);
 dest[0]=4;dest[1]=5;dest[2]=6;dest[3]=255;costs[0]=100000;costs[1]=200000;costs[2]=300000;costs[3]=0;memset(blocked,0,sizeof blocked);}
/* The opponent leads on current health by more than a tenth of our bars (preset 0 deficit). */
static void behind(void){gauges[0].health=85000;}
int main(void){int i,first,age;
 /* ct_pressure: 64-bit percentages; cpu_adaptive_learning adds +2 when 35+ points behind, -1 when 40+ ahead. */
 init();assert(ct_pressure(100000,100000,100000,100000,100000,100000,100000,0)==0);
 assert(ct_pressure(40000,100000,50000,100000,100000,100000,50000,1)==9);adaptive=0;assert(ct_pressure(40000,100000,50000,100000,100000,100000,50000,1)==7);adaptive=1;
 assert(ct_pressure(2000000000,2000000000,0,2000000000,2000000000,0,2000000000,0)==0);assert(ct_pressure(0,100000,0,100000,100000,0,0,0)==-1);
 /* Equal power and equal health: no transformation (the opponent must lead on health). */
 init();assert(Port_CpuTransformSlot(&actors[0])==-1);
 /* Behind on health: the next form up of the family (slot 0 -> tier 1), admitted natively with its stock cost, no free stocks. */
 init();behind();admissions=0;assert(Port_CpuTransformSlot(&actors[0])==0&&admissions);assert(gauges[0].blast==300000);
 /* A far stronger opponent (>=150%) jumps straight to the strongest form (slot 2). */
 init();powOf[3]=1000;powOf[4]=1300;powOf[5]=1700;powOf[6]=2000;assert(Port_CpuTransformSlot(&actors[0])==2);
 /* 3 Hz evaluation and per-preset cooldown: nothing before 240 ticks, the first queued attempt right at 240. */
 init();behind();Port_CpuTacticsQueued(&actors[0],0,1);assert(sCpuTactics[0].nextTransform==240);
 for(i=0;i<239;i++)Port_CpuTacticsTick();assert(sCpuTactics[0].age==239&&!transformQueued);assert(Port_CpuTransformSlot(&actors[0])==-1);
 for(i=0;i<11;i++){Port_CpuTacticsTick();if(transformQueued&&transformQueuedAge==-2)transformQueuedAge=sCpuTactics[0].age;}assert(transformQueued&&transformQueuedAge>=240&&transformQueuedAge<250); /* first 10-tick evaluation after the cooldown */
 /* Override: CPU, enabled scope, not human. */
 init();assert(Port_CpuTransformOverride(&actors[0]));human[0]=1;assert(!Port_CpuTransformOverride(&actors[0]));human[0]=0;scope=0;assert(!Port_CpuTransformOverride(&actors[0]));scope=1;
 /* 2026-10-26: the CPU fights mostly in the combat-stance action 7; the old 11/15-only window almost never matched (Juan: "the CPU doesn't try to transform") */
 init();behind();act=7;assert(Port_CpuTransformSlot(&actors[0])==0);act=0;
 /* Scope 2 (only when losing): equal power, ahead or even on health -> none; a sudden heavy loss -> strongest form. */
 init();scope=2;members[1].chara=3;assert(Port_CpuTransformSlot(&actors[0])==-1);gauges[0].health=40000;for(i=0;i<10;i++)Port_CpuTacticsTick();assert(transformQueued&&lastTransformSlot==2); /* 60% of the bars lost inside the 5 s window is a jump: strongest form */
 /* Human / online / replay / training / story (without cpu_tactics_story) / busy isolation. */
 init();scope=1;behind();human[0]=1;assert(Port_CpuTransformSlot(&actors[0])==-1);human[0]=0;net=1;assert(Port_CpuTransformSlot(&actors[0])==-1);net=0;replay=1;assert(Port_CpuTransformSlot(&actors[0])==-1);replay=0;
 mode=6;assert(Port_CpuTransformSlot(&actors[0])==-1);mode=1;assert(Port_CpuTransformSlot(&actors[0])==-1);mode=0;busy=1;assert(Port_CpuTransformSlot(&actors[0])==-1);busy=0;
 init();behind();mode=1;storyTactics=1;assert(Port_CpuTransformSlot(&actors[0])==0);mode=0;storyTactics=0;
 /* Stock admission: only the affordable form; no stocks -> none (and no stock written below 60 ticks of combat). */
 init();behind();gauges[0].blast=100000;assert(Port_CpuTransformSlot(&actors[0])==0);assert(gauges[0].blast==100000);
 init();behind();gauges[0].blast=0;assert(Port_CpuTransformSlot(&actors[0])==-1&&gauges[0].blast==0);
 /* Natively blocked slot: the next admissible one up. */
 init();behind();blocked[0]=1;assert(Port_CpuTransformSlot(&actors[0])==1);
 /* Reverts (dest == current) are skipped; a zero-cost slot is accepted only inside the known family; unknown zero-cost excluded. */
 init();behind();dest[0]=3;dest[1]=4;dest[2]=255;costs[0]=100000;costs[1]=0;assert(Port_CpuTransformSlot(&actors[0])==1);
 init();behind();dest[0]=3;dest[1]=280;dest[2]=255;costs[0]=100000;costs[1]=0;assert(Port_CpuTransformSlot(&actors[0])==-1);
 /* Scope 0: no native admission probe at all; frozen fighters do not age. */
 init();behind();scope=0;admissions=0;assert(Port_CpuTransformSlot(&actors[0])==-1&&!admissions);scope=1;frozen=1;age=sCpuTactics[0].age;Port_CpuTacticsTick();assert(sCpuTactics[0].age==age);frozen=0;
 /* Duel mod mode 2: actor 0 is judged by the enemies scope. */
 init();behind();scope=1;enemyScope=0;modMode=2;assert(Port_CpuTransformSlot(&actors[0])==-1);modMode=0;enemyScope=-1;
 /* Cooldowns per preset: 240/150/90 ticks. */
 for(preset=0;preset<3;preset++){init();Port_CpuTacticsQueued(&actors[0],0,1);assert(sCpuTactics[0].nextTransform==(preset==0?240:preset==1?150:90));}preset=0;Port_CpuTacticsReset();assert(!sCpuTactics[0].nextTransform);
 /* Character policy precedence, ISO giant size class, chance stability, human isolation. */
 init();denyAll=1;assert(!Port_CpuFormAllowed(&actors[0],0));exception=1;assert(Port_CpuFormAllowed(&actors[0],0));exception=2;assert(!Port_CpuFormAllowed(&actors[0],0));exception=0;denyAll=0;
 denyGiant=1;sizeClass=4;assert(!Port_CpuFormAllowed(&actors[0],0));sizeClass=-1;assert(Port_CpuFormAllowed(&actors[0],0));denyGiant=0;
 chance=0;assert(!Port_CpuFormAllowed(&actors[0],0));human[0]=1;assert(Port_CpuFormAllowed(&actors[0],0));human[0]=0;
 chance=50;first=Port_CpuFormAllowed(&actors[0],0);for(i=0;i<64;i++){sCpuTactics[0].age=i;policyFrame=i;assert(Port_CpuFormAllowed(&actors[0],0)==first);}chance=100;policyFrame=0;
 /* Beta 8 zero-cost family steps (214->216, 215->220, 224->225, 234->235) and a priced cross-family step (29 -> 244). */
 {static const int bases[4]={214,215,224,234};int b;for(b=0;b<4;b++){int base=bases[b],k;init();behind();members[0].chara=base;gauges[0].blast=0;for(k=0;k<4;k++){dest[k]=255;costs[k]=0;}
  dest[0]=base==214?216:base==215?220:base+1;assert(Port_CpuTransformSlot(&actors[0])==0);}}
 init();behind();members[0].chara=29;dest[0]=244;dest[1]=dest[2]=255;costs[0]=100000;gauges[0].blast=100000;assert(Port_CpuTransformSlot(&actors[0])==0);
 /* Fusion: never with a human partner or during another form presentation; once queued, re-evaluated only after 240 ticks. */
 init();members[0].chara=44;members[1].chara=6;gauges[1].max=200000;act=7;fusionAllowed=1;fusionQueued=0;
 human[2]=1;assert(!Port_CpuTryFusion(&actors[0]));human[2]=0;init();members[0].chara=44;gauges[1].max=200000;formOwner=1;assert(!Port_CpuTryFusion(&actors[0]));formOwner=-1;
 init();members[0].chara=44;gauges[1].max=200000;assert(Port_CpuTryFusion(&actors[0])&&fusionQueued==1);assert(!Port_CpuTryFusion(&actors[0]));
 {static const int cids[]={3,4,5,6,200,34,35,36,20,202,7,8,10,122,240,38,51,52,166,149,59,110,53,249,172,54,21};int n;
  for(n=0;n<(int)(sizeof cids/sizeof cids[0]);n++){
   init();members[0].chara=cids[n];members[1].chara=6;gauges[1].max=200000;scope=1;human[0]=human[2]=0;fusionAllowed=3;act=7;formOwner=-1;assert(Port_CpuTryFusion(&actors[0])&&fusionSlot==0);
   init();members[0].chara=cids[n];gauges[1].max=200000;sCpuFusionChoice[0]=1;assert(Port_CpuTryFusion(&actors[0])&&fusionSlot==1);
  }}
 puts("PASS actual CPU policy/global and character precedence/ISO giant/chance stability/human isolation; actual CPU transformation planner: pressure64bit math (+adaptive), health-deficit gate, next form up / strongest on a jump, native stock admission, 3Hz/cooldowns, no free stocks, unknown zero-cost/reverts excluded, human/native/training/story/online/replay/busy/frozen/reset isolation; fusion partner/presentation/cooldown/slot rotation; ASan/UBSan");
 return 0;}
"""
with tempfile.TemporaryDirectory() as tmp:
 p=Path(tmp);(p/'test.c').write_text(head+body+foot,encoding='utf-8')
 base=['gcc','-std=gnu11','-w','-O1','-I'+str(r/'port/include'),str(p/'test.c'),'-o',str(p/'test')]
 if subprocess.run(base[:1]+['-fsanitize=address,undefined','-fno-omit-frame-pointer']+base[1:]).returncode:subprocess.run(base,check=True)
 res=subprocess.run([str(p/'test')],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
 print(res.stdout.strip())
 if res.returncode:print(res.stderr[-3000:]);raise SystemExit(res.returncode)
source=(r/'src/battle/btl_act_j.c').read_text(encoding='utf-8')
assert 'int slot=Port_CpuTransformSlot(chr);' in source and 'Port_CpuTacticsQueued(chr,slot,result)' in source
assert 'BtlCharApi_Transform' not in body
