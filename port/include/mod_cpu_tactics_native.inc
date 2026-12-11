/* 3Hz ordinary CPU transformation planner, ported from prior cpu_tactics.py. */
#ifdef PORT
#include "mod_cpu_form_tiers.inc"
#include "mod_power_ratio.h"
extern int Port_TargetHuman(int),Port_Team(int),Port_CamTarget(int),Battle_GetMode(void),Port_ModesFight(void);
extern s32 BtlChar_IsFree(BtlActJChr *c);
extern int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
extern void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;int target,formAge,formChara,lastBaseSlot,reverts;unsigned triedSlot;} CpuTacticsState;
static CpuTacticsState sCpuTactics[12];
static unsigned sCpuPolicyLogged;
static int sCpuFusionEval[12],sCpuFusionChoice[12];
static int sCpuFuryTicks[12],sCpuPrideTicks[12],sCpuLastHp[12];
static int sBt4FatigueTicks[12],sBt4BlastCooldown[12],sBt4EvadeSince[12],sBt4EvadeHp[12];
static int sCpuRetreatCooldown[12],sCpuComboRescueCooldown[12];
static int sCpuAssistCooldown[12];
static int sCpuPatternNoteAction[12],sCpuPatternNoteHp[12],sCpuPatternNoteTime[12];
static int sCpuAntiPatternCount[12],sCpuAntiPatternTicks[12];
static int sEnemyLastAction[12],sEnemyActionRepeat[12],sCpuAnticipateCooldown[12];
static int sCpuDominanceCooldown[12];
static int sCpuDesperationStockCd[12];
static int sCpuStallTicks[12];
static int sCpuHpWindow[12],sCpuHpWindowAge[12];
static int sCpuClashCooldown[12];
static int sCpuGrabCooldown[12];
static int sCpuSkillMechCd[12];
/* Set when the planner jumps toward the top form because the opponent is far stronger: the next form is then
   re-evaluated as soon as the change settles instead of waiting out the ordinary cooldown. */
static int sCpuChain[12];
/* Round-4 CPU refinements; each is gated by its own Port_Setting toggle (cpu_stamina_care, cpu_moro73_smart,
   cpu_ego_zenkai_press, cpu_skill_smart). The getters live in mod_exhaustion_native.inc (included later). */
extern long long Port_ActorEffectivePower(int);
extern int Port_FormStaminaOf(int),Port_FormDrainActive(int),Port_ActorEgo(int),Port_ActorZenkai(int),Port_ActorBrolyFury(int),Port_ActorMoroStacks(int),Port_HitTimeSkipReady(int);
extern int Port_CpuSkillRegenWant(int),Port_CpuGohanRageWant(int),Port_ActorNeedsGrabCopy(int);
/* btl_char_flag_clash.c: 1 while the actor is in, or about to enter, a clash (0xFA..0xFC, beam struggle). Nothing
   here may queue an action, transform, tag or fusion into a fighter in a clash: the sequence waits for both. */
extern int Port_ClashActorBusy(int);
extern s32 BtlMember_SetSwitchTarget(BtlActJChr*,s32);
static int sCpuStaminaCd[12],sCpuStaminaChargeNext[12];
static int sCpuGrabFails[12],sCpuGrabPending[12],sCpuGrabPendHp[12],sCpuGrabBackoff[12];
static int sCpuHitTsCd[12],sCpuHitFollow[12],sCpuHitLastEAct[12];
static int sCpuRegenChara[12]; /* chara+1 of a fighter seen wanting cell regen: its skill slot 1 is the regen */
static int ct_broly_kind(int cid){if(Port_IsBeta25())return cid==217?2:(cid>=214&&cid<=216)?1:0;if(cid==133||cid==518||cid==573||cid==574||cid==575||cid==382)return 2;return (cid==131||cid==132||cid==516||cid==517||cid==248||cid==379||cid==380||cid==381)?1:0;}
static int ct_is_moro(int cid){return Port_IsBeta25()?(cid>=224&&cid<=226):(cid>=389&&cid<=391);}
/* Skill slot usable for a generic purpose (blast, clash, assist, stall breaker): slot 1 stays reserved for the
   cell regen of a fighter who has it, so regen is never burnt as a clash. */
static int ct_skill_ok(BtlActJChr *c,int who,int slot){
 if(!BtlAct_CanUseSkill(c,slot))return 0;
 if(slot==1&&who>=0&&who<12&&Port_Setting("cpu_skill_smart",1)){BtlActJMember *m=BtlMember_GetActive(c);
  if(Port_CpuSkillRegenWant(who)){if(m)sCpuRegenChara[who]=m->chara+1;return 0;}
  if(m&&sCpuRegenChara[who]==m->chara+1)return 0;}
 return 1;
}
/* Broly fury damps retreat/threat weighting: percent kept, 100 with no fury down to 33 at fury>=200. */
static int ct_broly_damp(int who,int cid){int f;if(!Port_Setting("cpu_skill_smart",1)||!ct_broly_kind(cid))return 100;f=Port_ActorBrolyFury(who);if(f<0)f=0;if(f>200)f=200;return 10000/(100+f);}
static int ct_stamina_low(int who,int ki){int st;if(!Port_Setting("cpu_stamina_care",1)||!Port_Setting("form_exhaustion_enabled",1)||!Port_FormDrainActive(who))return 0;st=Port_FormStaminaOf(who);return st>=0&&(st<40000||ki<5000);}
/* A grab/copy attempt was queued: an attempt still pending when the next one starts counts as a miss; six misses
   in a row hand the fighter to the native AI for 300 ticks. */
static void ct_grab_attempt(int gi,int tgt){BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount())?BtlChar_Get(tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
 if(gi<0||gi>=12)return;
 if(sCpuGrabPending[gi]>0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabPending[gi]=0;sCpuGrabBackoff[gi]=300;fprintf(stderr,"bt3: cpu grab: actor%d gives up grabbing for 5s\n",gi);return;}
 sCpuGrabPending[gi]=75;sCpuGrabPendHp[gi]=eg?eg->health:0;}
static int ct_is_bonded(int fa, int fb) {
    if (!fa || !fb) return 0;
    if (fa == fb) return 1;
    /* Goku/Gohan group: 200/223 Goku DBS / Goku Z (2.5), 221 Gohan DBS. Family 10 is now only Great Saiyaman 2. */
    int aG = (fa==4||fa==8||fa==9||fa==11||fa==12||fa==13||fa==14||fa==16||fa==200||fa==221||fa==223||
              fa==240||fa==243||fa==244||fa==246||fa==247||fa==248||fa==250||fa==251||fa==255);
    int bG = (fb==4||fb==8||fb==9||fb==11||fb==12||fb==13||fb==14||fb==16||fb==200||fb==221||fb==223||
              fb==240||fb==243||fb==244||fb==246||fb==247||fb==248||fb==250||fb==251||fb==255);
    if (aG && bG) return 1;
    /* Vegeta/Trunks group: 201 Vegeta DBS, 208 Trunks DBS, 204 Vegetto DBS (as family 3). */
    int aV = (fa==2||fa==3||fa==6||fa==7||fa==5||fa==17||fa==20||fa==201||fa==204||fa==208||
              fa==241||fa==245||fa==247||fa==249||fa==254||fa==256||fa==257);
    int bV = (fb==2||fb==3||fb==6||fb==7||fb==5||fb==17||fb==20||fb==201||fb==204||fb==208||
              fb==241||fb==245||fb==247||fb==249||fb==254||fb==256||fb==257);
    if (aV && bV) return 1;
    if ((fa==15 && (fb==13||fb==14||fb==221)) || (fb==15 && (fa==13||fa==14||fa==221))) return 1;
    if ((fa==205 && fb==1) || (fb==205 && fa==1)) return 1;   /* Gogeta DBS <-> Gogeta */
    if ((fa==253 && fb==246) || (fb==253 && fa==246)) return 1;
    if ((fa==248 && fb==249) || (fb==248 && fa==249)) return 1;
    return 0;
}
static int ct_is_proud(int f) { return (f==2||f==3||f==6||f==7||f==15||f==201||f==241||f==245||f==254||f==256||f==259); }
int Port_CpuPrideActive(int who) { return who>=0 && who<12 && sCpuPrideTicks[who]>0; }
static int ct_read(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<12;i++)sCpuGrabCooldown[i]=0;for(i=0;i<12;i++){sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuTactics[i].target=-1;sCpuTactics[i].formAge=0;sCpuTactics[i].formChara=-1;sCpuTactics[i].lastBaseSlot=0;sCpuTactics[i].reverts=0;sCpuTactics[i].triedSlot=0;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuChain[i]=0;sCpuFuryTicks[i]=sCpuPrideTicks[i]=sCpuLastHp[i]=sBt4FatigueTicks[i]=sBt4BlastCooldown[i]=sBt4EvadeSince[i]=sBt4EvadeHp[i]=sCpuRetreatCooldown[i]=sCpuComboRescueCooldown[i]=sCpuAssistCooldown[i]=sCpuPatternNoteAction[i]=sCpuPatternNoteHp[i]=sCpuPatternNoteTime[i]=sCpuAntiPatternCount[i]=sCpuAntiPatternTicks[i]=sEnemyLastAction[i]=sEnemyActionRepeat[i]=sCpuAnticipateCooldown[i]=sCpuDominanceCooldown[i]=sCpuDesperationStockCd[i]=sCpuStallTicks[i]=sCpuHpWindow[i]=sCpuHpWindowAge[i]=sCpuClashCooldown[i]=sCpuSkillMechCd[i]=0;sCpuStaminaCd[i]=sCpuStaminaChargeNext[i]=sCpuGrabFails[i]=sCpuGrabPending[i]=sCpuGrabPendHp[i]=sCpuGrabBackoff[i]=sCpuHitTsCd[i]=sCpuHitFollow[i]=sCpuHitLastEAct[i]=sCpuRegenChara[i]=0;}}
static int ct_gate(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&Battle_GetMode()!=1&&Battle_GetMode()!=5&&Battle_GetMode()!=6&&Port_ModesFight()!=3;}/* The stock TeamSel transformation rule is separate from the mod CPU scopes.
   Extras inherit side1's stock rule, even allied extras. An enabled scope is
   authoritative for CPU transformations only; other native admission stays intact. */
static int Port_CpuTransformOverride(BtlActJChr *c){
 int who=c->player,scope;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 0;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 return scope==1||scope==2;
}
static void ct_tick_body(void){int i;if(!ct_gate())return;for(i=0;i<BtlChar_GetCount()&&i<12;i++){
 BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||BtlMember_GetActiveGauge(c)->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
 /* Bounded combat age; keep remaining deadlines when rebasing after many hours. */
 if(sCpuTactics[i].age>=1000000000){sCpuTactics[i].nextEval-=sCpuTactics[i].age;sCpuTactics[i].nextTransform-=sCpuTactics[i].age;sCpuTactics[i].age=0;}
 sCpuTactics[i].age++;
 {extern int Port_WasActorExhausted(int);int ex=Port_WasActorExhausted(i);
  if((sCpuTactics[i].age>=sCpuTactics[i].nextEval||(ex&&sCpuTactics[i].age>=sCpuTactics[i].nextTransform))&&BtlChar_IsFree(c)&&!Port_ClashActorBusy(i)){
   if(ex)sCpuTactics[i].nextEval=sCpuTactics[i].age;
   int slot=Port_CpuTransformSlot(c);
   if(slot>=0){int result=BtlAct_QueueTransform(c,slot);Port_CpuTacticsQueued(c,slot,result);if(result&&ex){extern int BtlAct_GetQueued(BtlActJChr*);BtlAct_Request(c,BtlAct_GetQueued(c));}}
  }}
 }
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);
   int hp = g ? g->health : 0;
   if(sCpuLastHp[i] > 0 && hp <= 0){
    int deadFam=0,deadTier=0;
    ct_tier(BtlMember_GetActive(c)->chara, &deadFam, &deadTier);
    int j;
    for(j=0;j<BtlChar_GetCount()&&j<12;j++){
     if(j==i || Port_Team(j)!=Port_Team(i) || Port_TargetHuman(j))continue;
     BtlActJChr *tm=BtlChar_Get(j);if(!tm)continue;
     BtlActJGauge *tg=BtlMember_GetActiveGauge(tm);
     if(!tg || tg->health <= 0)continue;
     int tFam=0,tTier=0;
     ct_tier(BtlMember_GetActive(tm)->chara, &tFam, &tTier);
     if(ct_is_bonded(deadFam, tFam)){
      sCpuFuryTicks[j] = 300;
      sCpuTactics[j].nextTransform = sCpuTactics[j].age;
      *(int*)((unsigned char*)tg + 12) = 50000;
      fprintf(stderr, "bt3: cpu fury: actor%d enraged by fallen teammate%d\n", j, i);
     }
    }
    for(j=0;j<BtlChar_GetCount()&&j<12;j++){
     if(Port_Team(j)==Port_Team(i) || Port_TargetHuman(j))continue;
     BtlActJChr *en=BtlChar_Get(j);if(!en)continue;
     BtlActJGauge *eg=BtlMember_GetActiveGauge(en);
     if(!eg || eg->health <= 0)continue;
     int eFam=0,eTier=0;
     ct_tier(BtlMember_GetActive(en)->chara, &eFam, &eTier);
     if(ct_is_proud(eFam)){
      sCpuPrideTicks[j] = 150;
      fprintf(stderr, "bt3: cpu pride: actor%d pride active after KO\n", j);
     }
    }
   }
   sCpuLastHp[i] = hp;
   if(sCpuFuryTicks[i] > 0){
    sCpuFuryTicks[i]--;
    if(g && ct_read(g,12) < 40000) *(int*)((unsigned char*)g + 12) = 40000;
   }
   if(sCpuPrideTicks[i] > 0) sCpuPrideTicks[i]--;
  }
 }
 if(Port_Setting("cpu_bt4_tactics",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   int isHuman=Port_TargetHuman(i)!=0;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int cid=BtlMember_GetActive(c)->chara;
   int fam=0,tier=0;ct_tier(cid,&fam,&tier);
   int ki=ct_read(g,12);
   int maxHp=ct_read(g,4);
   /* Canon fatigue: only a strong form (tier 2+: SSJ2, SSJ3...) with its ki run dry (under a tenth of a bar)
      for 20 seconds in a row tires; any ki back resets it. */
   if(!isHuman && tier>=2 && ki<1000){ sBt4FatigueTicks[i]++; } else { sBt4FatigueTicks[i]=0; }
   if(sBt4BlastCooldown[i]>0) sBt4BlastCooldown[i]--;
   else if(!isHuman && maxHp>0 && g->health<=(maxHp/10) && ki>=5000 && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c) && !Port_ClashActorBusy(i)){
    int tgt=Port_CamTarget(i);
    if(tgt>=0 && tgt<BtlChar_GetCount() && Port_IsEnemy(i,tgt)){
     BtlActJChr *en=BtlChar_Get(tgt);
     if(en && !BtlChar_IsDead(en)){
      float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en);
      if(p1 && p2){
       float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
       if(dx*dx+dy*dy+dz*dz <= 50.0f*50.0f){
        int slot = -1;
        if(BtlAct_CanUseSkill(c,0)) slot = 0;
        else if(ct_skill_ok(c,i,1)) slot = 1;
        {
         extern s32 BtlAiMgr_GetLevel(s32);
         int lvl=BtlAiMgr_GetLevel(i<2?i:1);
         sBt4BlastCooldown[i]=(lvl>=24&&Port_Setting("cpu_bt4_extreme",1))?900:1800;
        }
        *(int*)((unsigned char*)g+12)-=5000;
        if(slot >= 0){
         int bAct = BtlAct_GetSkillAction(c, slot);
         BtlAct_SetQueue(c, 0, bAct);
         fprintf(stderr, "bt3: cpu bt4: actor%d emergency blast (skill %d) queued\n", i, bAct);
        } else {
         BtlAct_SetQueue(c, 0, 32); /* 0x20: VanishStep back defensively */
         fprintf(stderr, "bt3: cpu bt4: actor%d emergency vanish back queued\n", i);
        }
       }
      }
     }
    }
   }
   int act=BtlAct_GetCurrent(c);
   int tgt=Port_CamTarget(i);
   int isEvading=((act>=27 && act<=29) || (act>=32 && act<=36));
   if(isEvading && tgt>=0 && tgt<BtlChar_GetCount()){
    BtlActJChr *en=BtlChar_Get(tgt);
    int eAct=en?BtlAct_GetCurrent(en):0;
    if(BtlAct_IsTechniqueId(eAct)){
     if(!sBt4EvadeSince[i]){
      sBt4EvadeSince[i]=1;
      sBt4EvadeHp[i]=g->health;
     } else {
      sBt4EvadeSince[i]++;
      if(g->health < sBt4EvadeHp[i]){
       sBt4EvadeSince[i]=0;
      } else if(sBt4EvadeSince[i]>=30){
       void *m=BtlMember_GetActive(c);
       if(m){ *(int*)((unsigned char*)m+0x54)+=100000; }
       sBt4EvadeSince[i]=0;
       fprintf(stderr, "bt3: cpu bt4: actor%d clean evade +1 stock\n", i);
      }
     }
    } else { sBt4EvadeSince[i]=0; }
   } else { sBt4EvadeSince[i]=0; }
  }
 }
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1)continue;
  if(sCpuSkillMechCd[i]>0){sCpuSkillMechCd[i]--;continue;}
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  int act=BtlAct_GetCurrent(c);
  if((act==11||act==0||act==10||act==12||act==13) && ct_read(c,0x94c)==-1 && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
   extern int Port_CpuSkillRegenWant(int), Port_CpuGohanRageWant(int);
   extern s32 BtlAct_CanUseSkill(BtlActJChr*, u32), BtlAct_GetSkillAction(BtlActJChr*, s32);
   int rageOk=Port_CpuGohanRageWant(i);
   if(rageOk&&!Port_CpuSkillRegenWant(i)&&Port_Setting("cpu_skill_smart",1)){
    int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
    float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;rageOk=0;
    if(en&&!BtlChar_IsDead(en)&&p1&&p2){int ea=BtlAct_GetCurrent(en);float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
     if(dx*dx+dy*dy+dz*dz<=35.0f*35.0f||(ea>=193&&ea<=235))rageOk=1;}
   }
   if((Port_CpuSkillRegenWant(i) || rageOk) && BtlAct_CanUseSkill(c, 1)){
    int bAct = BtlAct_GetSkillAction(c, 1);
    BtlAct_Request(c, bAct);
    sCpuSkillMechCd[i] = 360;
   }
  }
 }
 if(Port_Setting("cpu_retreat_rescue",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int act=BtlAct_GetCurrent(c);
   int maxHp=ct_read(g,4);
   int ki=ct_read(g,12);
   if(sCpuRetreatCooldown[i]>0) sCpuRetreatCooldown[i]--;
   else if((act==11||act==0||act==10||act==12||act==13) && ct_read(c,0x94c)==-1 && BtlChar_IsFree(c) && maxHp>0 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    float *p1=(float*)BtlChar_GetPos(c);
    int nearCount=0, nearAllies=0, j;
    if(p1){
     for(j=0;j<BtlChar_GetCount()&&j<12;j++){
      if(j==i)continue;
      BtlActJChr *other=BtlChar_Get(j);if(!other||BtlChar_IsDead(other))continue;
      float *p2=(float*)BtlChar_GetPos(other);if(!p2)continue;
      float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
      if(dx*dx+dy*dy+dz*dz <= 18.0f*18.0f){
       if(Port_IsEnemy(i,j)) nearCount++;
       else nearAllies++;
      }
     }
    }
    extern int Port_CpuAggressiveBoost(int);
    int rNeed=2;{BtlActJMember *rm=BtlMember_GetActive(c);int dp=rm?ct_broly_damp(i,rm->chara):100;if(dp<100)rNeed=(200+dp-1)/dp;}
    if(!Port_CpuAggressiveBoost(i) && nearCount>=rNeed && (nearAllies==0 || g->health < maxHp/2)){
     sCpuRetreatCooldown[i]=480;
     BtlAct_SetQueue(c, 0, 27); /* 0x1B: BtlAct_StepHandler (step back) */
     fprintf(stderr, "bt3: cpu retreat: actor%d backdash spacing (near=%d)\n", i, nearCount);
    }
   }
   if(sCpuComboRescueCooldown[i]>0) sCpuComboRescueCooldown[i]--;
   else if(act>=193 && act<=235 && ki>=25000 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    sCpuComboRescueCooldown[i]=600;
    *(int*)((unsigned char*)g+12)-=5000;
    BtlAct_Request(c, 36); /* 0x24: BtlAct_VanishBehindHandler */
    fprintf(stderr, "bt3: cpu combo rescue: actor%d vanish escape\n", i);
   }
  }
 }
 /* Stamina care: a CPU in a draining form with low stamina or ki recovers ki (charges when far, steps back then
    charges when close) and in tag battles tags out to a healthy partner when stamina and HP are both low. */
 if(Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)){
  extern s32 BtlMember_IsKiFull(BtlActJChr*);
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   if(sCpuStaminaCd[i]>0)sCpuStaminaCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuStaminaChargeNext[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuStaminaChargeNext[i]=0;continue;}
   if(sCpuStaminaCd[i]>0)continue;
   int act=BtlAct_GetCurrent(c);
   if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(sCpuStaminaChargeNext[i]){sCpuStaminaChargeNext[i]=0;sCpuStaminaCd[i]=90;if(!BtlMember_IsKiFull(c))BtlAct_SetQueue(c,0,0x37);continue;}
   if(!Port_FormDrainActive(i))continue;
   int st=Port_FormStaminaOf(i),ki=ct_read(g,12),maxHp=ct_read(g,4);
   if(st<0)continue;
   if(st<20000&&maxHp>0&&(long long)g->health*100<(long long)maxHp*40&&BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F))){
    int n,cnt=ct_read(c,0x998),best=-1,bestHp=0;BtlActJMember *am=BtlMember_GetActive(c);
    for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int tMax;
     if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;tMax=ct_read(tg,4);
     if(tMax<=0||(long long)tg->health*100<(long long)tMax*50)continue;
     if(best<0||tg->health>bestHp){best=n;bestHp=tg->health;}}
    if(best>=0&&BtlMember_SetSwitchTarget(c,best)&&BtlAct_QueueSwitch(c)){sCpuStaminaCd[i]=600;fprintf(stderr,"bt3: cpu stamina: actor%d tags out to member%d (stamina %d)\n",i,best,st);continue;}
   }
   if((st<40000||ki<5000)&&!BtlMember_IsKiFull(c)){
    int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
    float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;float d2=999999.0f;
    if(en&&!BtlChar_IsDead(en)&&p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
    if(d2>30.0f*30.0f){sCpuStaminaCd[i]=120;BtlAct_SetQueue(c,0,0x37);}
    else{sCpuStaminaCd[i]=20;sCpuStaminaChargeNext[i]=1;BtlAct_SetQueue(c,0,27);} /* 0x1B step back, then charge */
   }
  }
 }
 /* Hit (428): with Time-Skip ready, vanish behind an enemy attack/rush as it starts, then punish within ~120 ticks. */
 if(Port_Setting("cpu_skill_smart",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   if(sCpuHitTsCd[i]>0)sCpuHitTsCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuHitFollow[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuHitFollow[i]=0;continue;}
   int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
   if(!en||BtlChar_IsDead(en)){sCpuHitFollow[i]=0;continue;}
   int act=BtlAct_GetCurrent(c),eAct=BtlAct_GetCurrent(en);
   int idle=((act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c));
   int eStart=(eAct!=sCpuHitLastEAct[i])&&(BtlAct_IsAttackId(eAct)||eAct==0x34);
   sCpuHitLastEAct[i]=eAct;
   float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en),d2=999999.0f;
   if(p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
   if(sCpuHitFollow[i]>0){
    sCpuHitFollow[i]--;
    if(idle&&d2<=42.0f*42.0f){sCpuHitFollow[i]=0;BtlAct_SetQueue(c,0,(d2<=15.0f*15.0f)?0x34:0x2B);fprintf(stderr,"bt3: cpu hit: actor%d time-skip punish\n",i);}
    continue;
   }
   if(idle&&eStart&&sCpuHitTsCd[i]==0&&d2<=30.0f*30.0f&&Port_HitTimeSkipReady(i)){
    sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;
    BtlAct_SetQueue(c,0,36); /* 0x24: BtlAct_VanishBehindHandler */
    fprintf(stderr,"bt3: cpu hit: actor%d vanishes behind actor%d (action%d)\n",i,tgt,eAct);
   }
  }
 }
 if(Port_Setting("cpu_adaptive_learning",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int tgt=Port_CamTarget(i);
   if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(i,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
   BtlActJGauge *eg=BtlMember_GetActiveGauge(en);if(!eg||eg->health<=0)continue;
   if(sCpuAntiPatternTicks[i]>0) sCpuAntiPatternTicks[i]--;
   if(sCpuPatternNoteAction[i]>0){
    sCpuPatternNoteTime[i]++;
    int maxHp = ct_read(g,4);
    if(maxHp>0 && (sCpuPatternNoteHp[i] - g->health) >= (maxHp * 15 / 100)){
     sCpuAntiPatternCount[i]++;
     sCpuAntiPatternTicks[i] = 300;
     fprintf(stderr, "bt3: cpu adaptive: actor%d punished for action%d (count=%d), entering safe mode\n", i, sCpuPatternNoteAction[i], sCpuAntiPatternCount[i]);
     sCpuPatternNoteAction[i] = 0;
    } else if(sCpuPatternNoteTime[i] >= 90){
     sCpuPatternNoteAction[i] = 0;
    }
   }
   int eAct=BtlAct_GetCurrent(en);
   if(sCpuAnticipateCooldown[i]>0) sCpuAnticipateCooldown[i]--;
   if(eAct != sEnemyLastAction[i]){
    if(BtlAct_IsTechniqueId(eAct)){
     sEnemyActionRepeat[i] = (sEnemyActionRepeat[i] > 0 && sEnemyLastAction[i] == eAct) ? (sEnemyActionRepeat[i] + 1) : (sEnemyActionRepeat[i] + 1);
    } else if(eAct != 11 && eAct != 0 && eAct != 10 && eAct != 12 && eAct != 13 && eAct != 40 && eAct != 41){
     sEnemyActionRepeat[i] = 0;
    }
    sEnemyLastAction[i] = eAct;
    if(BtlAct_IsTechniqueId(eAct) && sCpuAnticipateCooldown[i] == 0){
     extern s32 BtlAiMgr_GetLevel(s32);
     int lvl=BtlAiMgr_GetLevel(i<2?i:1);
     int extreme=(lvl>=24&&Port_Setting("cpu_bt4_extreme",1));
     int repNeed=extreme?2:3;
     if(sEnemyActionRepeat[i] >= repNeed){
      int act=BtlAct_GetCurrent(c);
      if((act==11||act==0||act==10||act==12||act==13) && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
       sCpuAnticipateCooldown[i] = extreme ? 90 : 180;
       sEnemyActionRepeat[i] = 0;
       BtlAct_SetQueue(c, 0, 33); /* 0x21: BtlAct_VanishStepHandler (vanish step left) */
       fprintf(stderr, "bt3: cpu adaptive: actor%d anticipated habit of actor%d (action%d repeat=%d)\n", i, tgt, eAct, repNeed);
      }
     }
    }
   }
  }
 }
 if(Port_Setting("cpu_team_assist_intercept",1)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   if(sCpuAssistCooldown[i]>0) sCpuAssistCooldown[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int myKi=ct_read(g,12);
   if(myKi<25000||sCpuAssistCooldown[i]>0)continue;
   int myAct=BtlAct_GetCurrent(c);
   if(!(myAct==11||myAct==0||myAct==10||myAct==12||myAct==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;

   int myTeam=Port_Team(i);
   int bestAlly=-1,bestAttacker=-1;
   float bestDistSq=9999999.0f;
   int a;
   for(a=0;a<BtlChar_GetCount()&&a<12;a++){
    if(a==i||Port_Team(a)!=myTeam)continue;
    BtlActJChr *ally=BtlChar_Get(a);if(!ally||BtlChar_IsDead(ally))continue;
    BtlActJGauge *ag=BtlMember_GetActiveGauge(ally);if(!ag||ag->health<=0)continue;
    int aAct=BtlAct_GetCurrent(ally);
    int inTrouble=(aAct>=193&&aAct<=235)||BtlAct_IsTechniqueId(aAct);
    if(!inTrouble)continue;

    int e,attacker=-1;
    for(e=0;e<BtlChar_GetCount()&&e<12;e++){
     if(!Port_IsEnemy(i,e))continue;
     BtlActJChr *en=BtlChar_Get(e);if(!en||BtlChar_IsDead(en))continue;
     int eTgt=Port_CamTarget(e);
     int eAct=BtlAct_GetCurrent(en);
     float *pEn=(float*)BtlChar_GetPos(en),*pAl=(float*)BtlChar_GetPos(ally);
     if(pEn&&pAl){
      float edx=pEn[0]-pAl[0],edy=pEn[1]-pAl[1],edz=pEn[2]-pAl[2];
      if(edx*edx+edy*edy+edz*edz<=25.0f*25.0f||eTgt==a||eAct>=30){
       attacker=e;
       break;
      }
     }
    }
    if(attacker<0)continue;

    float *pMe=(float*)BtlChar_GetPos(c),*pAtk=(float*)BtlChar_GetPos(BtlChar_Get(attacker));
    if(!pMe||!pAtk)continue;
    float mdx=pMe[0]-pAtk[0],mdy=pMe[1]-pAtk[1],mdz=pMe[2]-pAtk[2];
    float mDistSq=mdx*mdx+mdy*mdy+mdz*mdz;

    int o,otherIsCloser=0;
    for(o=0;o<BtlChar_GetCount()&&o<12;o++){
     if(o==i||o==a||Port_Team(o)!=myTeam||Port_TargetHuman(o))continue;
     BtlActJChr *other=BtlChar_Get(o);
     if(!other||BtlChar_IsDead(other)||!BtlChar_IsFree(other))continue;
     float *pOther=(float*)BtlChar_GetPos(other);if(!pOther)continue;
     float odx=pOther[0]-pAtk[0],ody=pOther[1]-pAtk[1],odz=pOther[2]-pAtk[2];
     if(odx*odx+ody*ody+odz*odz<mDistSq){
      otherIsCloser=1;
      break;
     }
    }
    if(otherIsCloser)continue;

    if(mDistSq<bestDistSq){
     bestDistSq=mDistSq;
     bestAlly=a;
     bestAttacker=attacker;
    }
   }

   if(bestAttacker>=0 && bestDistSq<=40.0f*40.0f){
    int slot=-1;
    if(BtlAct_CanUseSkill(c,0))slot=0;
    else if(ct_skill_ok(c,i,1))slot=1;
    if(slot>=0){
     int bAct=BtlAct_GetSkillAction(c,slot);
     sCpuAssistCooldown[i]=600;
     BtlAct_SetQueue(c,0,bAct);
     fprintf(stderr,"bt3: cpu team assist: actor%d (team %d) firing skill%d to intercept enemy%d attacking ally%d\n",i,myTeam,bAct,bestAttacker,bestAlly);
    }
   }
  }
 }
 /* Power-dominance aggression: fighters with >=2x power advantage actively press & overwhelm weaker targets. */
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  if(sCpuDominanceCooldown[i]>0)sCpuDominanceCooldown[i]--;
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  if(sCpuDominanceCooldown[i]>0)continue;
  int act=BtlAct_GetCurrent(c);
  if(!(act==11||act==0||act==10||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
  int tgt=Port_CamTarget(i);
  if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(i,tgt))continue;
  BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
  BtlActJMember *mm=BtlMember_GetActive(c),*em=BtlMember_GetActive(en);if(!mm||!em)continue;
  extern long long Port_CharaPowerValue(int,int);
  long long myP=Port_CharaPowerValue(mm->chara,mm->costume),enP=Port_CharaPowerValue(em->chara,em->costume);
  {int pn=2,pd=1;
   if(Port_Setting("cpu_ego_zenkai_press",1)){
    if(mm->chara==425&&Port_ActorEgo(i)>=50){pn=1;pd=1;}
    else if((mm->chara==426&&Port_ActorZenkai(i)>=50)||((mm->chara==355||mm->chara==357)&&((mm->costume==5&&!Port_IsBeta25())||Port_ActorZenkai(i)>=50))){pn=3;pd=2;}
    if(pn!=2){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;}
   }
   if(myP<=0||enP<=0||myP*pd<enP*pn)continue;}
  float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en);if(!p1||!p2)continue;
  float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
  if(d2<=18.0f*18.0f||d2>36.0f*36.0f)continue;
  int ki=ct_read(g,12);
  if(ki<15000)continue;
  sCpuDominanceCooldown[i]=(myP>=enP*40)?90:(myP>=enP*10)?120:180;
  {
    int slot=-1;
    if(ct_skill_ok(c,i,1))slot=1;
    else if(BtlAct_CanUseSkill(c,0))slot=0;
    if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));
    else BtlAct_SetQueue(c,0,0x34);
  }
  }
 /* Anti-stall / standoff breaker: only break true >5s passive/overcharge standoffs. */
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)){sCpuStallTicks[i]=0;continue;}
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)){sCpuStallTicks[i]=0;continue;}
  int act=BtlAct_GetCurrent(c);
  int passive=(act==0||act==10||act==11||act==12||act==13||act==0x37);
  if(!passive){sCpuStallTicks[i]=0;continue;}
  int ki=ct_read(g,12);
  int tgt=Port_CamTarget(i);
  float d2=999999.0f;
  BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
  float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
  if(en&&!BtlChar_IsDead(en)&&p1&&p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   d2=dx*dx+dy*dy+dz*dz;
  }
  if(act==0x37&&ki<45000&&d2>25.0f*25.0f){sCpuStallTicks[i]=0;continue;}
  if(act==0x37&&d2>18.0f*18.0f&&ct_stamina_low(i,ki)){sCpuStallTicks[i]=0;continue;}
  int chargingSparking=(act==0x37&&ki>=35000&&ki<50000&&ct_read(g,20)>=100000);
  sCpuStallTicks[i]++;
  int limit=chargingSparking?300:((act==0x37)?((d2<=25.0f*25.0f)?90:180):240);
  if(sCpuStallTicks[i]>=limit&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)){
   if(en&&!BtlChar_IsDead(en)&&p1&&p2){
    sCpuStallTicks[i]=0;
    if(d2<=22.0f*22.0f){
     int slot=(ki>=20000)?(ct_skill_ok(c,i,1)?1:(BtlAct_CanUseSkill(c,0)?0:-1)):-1;
     BtlAct_SetQueue(c,0,(slot>=0)?BtlAct_GetSkillAction(c,slot):39);
    }else{
     int slot=(ki>=25000)?(BtlAct_CanUseSkill(c,0)?0:(ct_skill_ok(c,i,1)?1:-1)):-1;
     BtlAct_SetQueue(c,0,(slot>=0)?BtlAct_GetSkillAction(c,slot):((ki>=12000)?0x2B:0x34));
    }
   }
  }
 }
 /* Beam-clash encouragement: comparable rivals with high Ki counter incoming techniques. */
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  if(sCpuGrabCooldown[i]>0)sCpuGrabCooldown[i]--;
 }
 if(Port_Setting("cpu_moro73_smart",1)){
  int gi;
  for(gi=0;gi<BtlChar_GetCount()&&gi<12;gi++){
   if(sCpuGrabBackoff[gi]>0){sCpuGrabBackoff[gi]--;sCpuGrabPending[gi]=0;}
   else if(sCpuGrabPending[gi]>0){
    int tgt=Port_CamTarget(gi);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount())?BtlChar_Get(tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
    if(!Port_ActorNeedsGrabCopy(gi)||(eg&&eg->health<sCpuGrabPendHp[gi])){sCpuGrabPending[gi]=0;sCpuGrabFails[gi]=0;}
    else if(--sCpuGrabPending[gi]==0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabBackoff[gi]=300;fprintf(stderr,"bt3: cpu grab: actor%d gives up grabbing for 5s\n",gi);}
   }
   /* Moro: an incoming technique/beam is food below 200 stacks - guard to absorb it instead of dashing in. */
   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||ct_read(c,0x1278)!=1)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);BtlActJMember *gm=BtlMember_GetActive(c);
   if(!g||g->health<=0||!gm||!ct_is_moro(gm->chara)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))||Port_ActorMoroStacks(gi)>=200)continue;
   int act=BtlAct_GetCurrent(c);
   if(sCpuGrabCooldown[gi]<20)sCpuGrabCooldown[gi]=20; /* no dash/grab into the beam */
   if(act!=0x38&&(act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c))BtlAct_Request(c,0x38);
  }
 }
 /* Predileccion de agarre para Seven-Three (545), Moro 73 (390) y Moro (389) */
 {
  extern int Port_ActorNeedsGrabCopy(int);
  int gi;
  for(gi=0;gi<BtlChar_GetCount()&&gi<12;gi++){
   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||sCpuGrabCooldown[gi]>0)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(!Port_ActorNeedsGrabCopy(gi)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||Port_ClashActorBusy(gi))continue;
   if(BtlAct_GetCurrent(c)==0x37&&ct_read(g,12)>=35000&&ct_read(g,12)<50000&&ct_read(g,20)>=100000)continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
   if(!en||BtlChar_IsDead(en)||BtlChar_IsFrozen(en)||ChrCam_IsCutActive(en)||!p1||!p2)continue;
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
   BtlActJMember *gm=BtlMember_GetActive(c);
   int isMoro73=(gm&&(Port_IsBeta25()?gm->chara==225:gm->chara==390)); /* 224..226: Moro only in 2.5 (Gogetto in Beta 8) */
   int isGrabCopier=(gm&&(gm->chara==545||(Port_IsBeta25()?(gm->chara>=224&&gm->chara<=226):(gm->chara>=389&&gm->chara<=391))));
   int smartGrab=Port_Setting("cpu_moro73_smart",1);
   if(smartGrab){
    int eAct=BtlAct_GetCurrent(en);
    if(sCpuGrabBackoff[gi]>0)continue;                                      /* gave up: native AI for now */
    if(eAct==0x38||(eAct>=205&&eAct<=229)||BtlAct_IsTechniqueId(eAct))continue; /* guarding, down/getting up, super */
    if(gm&&gm->chara==545&&Port_ActorEffectivePower(tgt)<=Port_ActorEffectivePower(gi))continue; /* nothing worth copying */
   }
   if(isMoro73){
    if(d2<=22.0f*22.0f){
     BtlAct_SetQueue(c,0,0xB5);if(smartGrab)ct_grab_attempt(gi,tgt);
     sCpuGrabCooldown[gi]=60;
    }else if(d2<=75.0f*75.0f){
     BtlAct_SetQueue(c,0,0x34);
     sCpuGrabCooldown[gi]=35;
    }
   }else if(isGrabCopier){
    static unsigned char sCpuGrabTechAlt[12];
    if(d2<=30.0f*30.0f){
     if(BtlAct_CanUseTechnique(c,3)&&(sCpuGrabTechAlt[gi]||d2>22.0f*22.0f)){
      sCpuGrabTechAlt[gi]=0;
      BtlAct_SetQueue(c,0,BtlAct_GetTechniqueAction(c,3));if(smartGrab)ct_grab_attempt(gi,tgt);
      sCpuGrabCooldown[gi]=90;
     }else if(d2<=22.0f*22.0f){
      sCpuGrabTechAlt[gi]=1;
      BtlAct_SetQueue(c,0,0xB5);if(smartGrab)ct_grab_attempt(gi,tgt);
      sCpuGrabCooldown[gi]=75;
     }else{
      BtlAct_SetQueue(c,0,0x34);
      sCpuGrabCooldown[gi]=40;
     }
    }else if(d2<=70.0f*70.0f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=45;}
   }else{
    if(d2<=15.0f*15.0f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=90;}
    else if(d2<=42.0f*42.0f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=60;}
   }
  }
 }
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  if(sCpuClashCooldown[i]>0)sCpuClashCooldown[i]--;
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||sCpuClashCooldown[i]>0)continue;
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  int egoPress=0;{BtlActJMember *cm=BtlMember_GetActive(c);egoPress=(cm&&cm->chara==425&&Port_Setting("cpu_ego_zenkai_press",1)&&Port_ActorEgo(i)>=50);}
  if(ct_read(g,12)<(egoPress?25000:40000))continue;
  int act=BtlAct_GetCurrent(c);
  if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
  int tgt=Port_CamTarget(i);
  if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(i,tgt))continue;
  BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
  if(!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en)))continue;
  BtlActJMember *mm=BtlMember_GetActive(c),*em=BtlMember_GetActive(en);if(!mm||!em)continue;
  extern long long Port_CharaPowerValue(int,int);
  long long myP=Port_CharaPowerValue(mm->chara,mm->costume),enP=Port_CharaPowerValue(em->chara,em->costume);
  if(egoPress){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;if(myP<=0||enP<=0||myP<enP/3)continue;}
  else if(myP<=0||enP<=0||myP<enP/2||enP<myP/2)continue;
  int slot=ct_skill_ok(c,i,1)?1:(BtlAct_CanUseSkill(c,0)?0:-1);
  if(slot>=0){sCpuClashCooldown[i]=240;BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));}
 }
}
/* Backstop for the guards above: the request and queue of a fighter in a clash are put back as they were before the
   tick, so no tactic (transform, tag, skill, rush, grab) can pull one fighter out of a running clash. */
static const int sCtActSlots[5]={0x94c,0x954,0x958,0x95c,0x960};
void Port_CpuTacticsTick(void){
 int i,k,snap[12][5];unsigned mask=0;
 if(!ct_gate())return;
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){BtlActJChr *c=BtlChar_Get(i);if(!c||!Port_ClashActorBusy(i))continue;mask|=1u<<i;for(k=0;k<5;k++)snap[i][k]=ct_read(c,sCtActSlots[k]);}
 ct_tick_body();
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){BtlActJChr *c=BtlChar_Get(i);int changed=0;if(!c||!(mask&(1u<<i)))continue;
  for(k=0;k<5;k++)if(ct_read(c,sCtActSlots[k])!=snap[i][k]){*(int*)((unsigned char*)c+sCtActSlots[k])=snap[i][k];changed=1;}
  if(changed)fprintf(stderr,"bt3: cpu tactics: actor%d action dropped during clash\n",i);
 }
}
static int ct_pressure(int hp,int max,int ki,int enemyHp,int enemyMax,int enemyKi,int lastHp,int tierBehind){
 int ownPct,enemyPct,score=0;if(hp<=0||max<=0||enemyHp<=0||enemyMax<=0)return -1;
 ownPct=(int)((long long)hp*100/max);enemyPct=(int)((long long)enemyHp*100/enemyMax);
 if(ownPct<=50)score++;if(enemyPct-ownPct>=25)score+=2;
 if((long long)enemyKi-ki>=20000)score++;if(lastHp>hp)score++;if(tierBehind)score+=2;
 if(Port_Setting("cpu_adaptive_learning",1)){
  if(enemyPct-ownPct>=35) score+=2;
  else if(ownPct-enemyPct>=40) score-=1;
 }
 return score;
}
/* Form tiers (the mod's own table) for other modules: 1 when the character is known, 0 otherwise. */
int Port_CpuFormTier(int chara,int *family,int *tier){ct_tier(chara,family,tier);return *family!=0;}

/* The strength comes from the select screen's power label ("8.000", "5.4B", "400MM"), the same value the roster
   shows; when it is missing or unreadable the per-form health ceiling stands in. The engine itself carries no
   numeric battle power. */
extern long long Port_CharaPowerValue(int,int);
/* Lead in current HP the opponent needs before the CPU transforms: a tenth of the form's bars, never below the
   10000 of a stock health bar. `cpu_tactics_preset` 1 halves the lead, 2 transforms on any lost hit point. */
static int ct_deficit(int ownMax,int preset){
 int d;
 if(preset<=0)d=ownMax/10;else if(preset==1)d=ownMax/20;else return 0;
 return d>10000?d:10000;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};
 CpuTacticsState *s;BtlActJChr *enemy;BtlActJMember *m,*em;BtlActJGauge *g,*eg;
 int who=c->player,target,scope,preset,action,k,current,family,tier;
 int ownHpMax,ownHp,enemyHp,need,jump,best=-1,bestTier=0,bestCost=0,bestDest=0;
 int haveFamily=0,haveAny=0;
 long long ownPow,enemyPow,bestPow=0;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1||Port_ClashActorBusy(who))return -1;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 if(!(sCpuPolicyLogged&(1u<<who))){sCpuPolicyLogged|=1u<<who;fprintf(stderr,"bt3: cpu policy: actor%d scope%d native_allowed%d effective_override%d mode%d mod%d\n",who,scope,ct_read(c,0x1300),Port_CpuTransformOverride(c),Battle_GetMode(),Port_ModesFight());}
 if(scope<1||scope>2)return -1;
 s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 if(sCpuHpWindow[who]<=0)sCpuHpWindow[who]=g->health;
 int hpDropPct5s=(ct_read(g,4)>0&&sCpuHpWindow[who]>g->health)?(int)((long long)(sCpuHpWindow[who]-g->health)*100/ct_read(g,4)):0;
 if(s->age-sCpuHpWindowAge[who]>=150){sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);em=BtlMember_GetActive(enemy);
 ct_tier(current,&family,&tier);
 preset=Port_Setting("cpu_tactics_preset",1);if(preset<0||preset>2)preset=1;
 ownPow=Port_CharaPowerValue(m->chara,m->costume);
 enemyPow=Port_CharaPowerValue(em->chara,em->costume);
 {extern int Port_StoryActorPower(int,int);int a=Port_StoryActorPower(who,m->chara),b=Port_StoryActorPower(target,em->chara);if(a>0)ownPow=a;if(b>0)enemyPow=b;}
 if(ownPow<=0||enemyPow<=0){ownPow=ct_read(g,4);enemyPow=ct_read(eg,4);}   /* one scale for both sides */
 ownHpMax=ct_read(g,4);ownHp=g->health;enemyHp=eg->health;
 s->lastHp=ownHp;
 if(ownPow<=0||enemyPow<=0||ownHp<=0||enemyHp<=0)return -1;
 /* Scenario absorptions are objectives, not strength-pressure choices. Do not
    bypass native action/stock/target checks or queue a form without its donors. */
 {extern int Port_ScenarioCpuFormGoal(int,int,int);int ready=1;
  if(s->age<s->nextTransform)ready=0;
  action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))ready=0;
  for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)ready=0;
  if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))ready=0;
  if(ready)for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k);dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
   if(!Port_IsFormAllowed(current,m->costume,dest))continue;
   if(!Port_ScenarioCpuFormGoal(who,current,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
   sCpuChain[who]=1;fprintf(stderr,"bt3: cpu scenario progression: actor%d %d->%d slot%d native admitted\n",who,current,dest,k);return k;
  }
 }
 /* Scan all living enemies & allies so 1vN swarming / multi-enemy threat is factored in. */
 int enemiesAlive=0,alliesAlive=0,nearbyEnemies=0;
 long long maxEnemyPow=enemyPow,sumEnemyPow=0;
 float *myPos=(float*)BtlChar_GetPos(c);
 {
  int j,cnt=BtlChar_GetCount();
  for(j=0;j<cnt&&j<12;j++){
   BtlActJChr *other=BtlChar_Get(j);if(!other)continue;
   BtlActJGauge *og=BtlMember_GetActiveGauge(other);if(!og||og->health<=0)continue;
   if(Port_Team(j)==Port_Team(who)){alliesAlive++;continue;}
   enemiesAlive++;
   BtlActJMember *om=BtlMember_GetActive(other);
   long long ep=om?Port_CharaPowerValue(om->chara,om->costume):0;
   {extern int Port_StoryActorPower(int,int);int sp=om?Port_StoryActorPower(j,om->chara):0;if(sp>0)ep=sp;}
   if(ep<=0)ep=ct_read(og,4);
   if(ep>maxEnemyPow)maxEnemyPow=ep;
   sumEnemyPow+=ep;
   if(myPos){
    float *epos=(float*)BtlChar_GetPos(other);
    if(epos){
     float dx=myPos[0]-epos[0],dy=myPos[1]-epos[1],dz=myPos[2]-epos[2];
     if(dx*dx+dy*dy+dz*dz<=35.0f*35.0f)nearbyEnemies++;
    }
   }
  }
 }
 int ownHpPct=(ownHpMax>0)?(int)((long long)ownHp*100/ownHpMax):100;
 int outnumbered=(enemiesAlive>alliesAlive);
 int swarmed=(nearbyEnemies>=2&&ownHpPct<=85)||(nearbyEnemies>=3&&ownHpPct<=95);
 int battered=(ownHpPct<=55)||(hpDropPct5s>=18);
 long long threatPow=(outnumbered&&sumEnemyPow>maxEnemyPow)?sumEnemyPow:maxEnemyPow;
 extern int Port_WasActorExhausted(int);
 int wasExhausted=Port_WasActorExhausted(who);
 {int dp=ct_broly_damp(who,current);if(dp<100)threatPow=threatPow*dp/100;}
 /* Stamina care: a draining form under 25% stamina steps one tier down in its own family (LSSJ Broly holds to 10%). */
 if(!wasExhausted&&family>0&&tier>=1&&s->age>=s->nextTransform&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)){
  int st=Port_FormStaminaOf(who),lim=(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))?10000:25000;
  action=BtlAct_GetCurrent(c);
  if(st>=0&&st<lim&&(action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5)for(k=0;k<4;k++){
    extern int Port_IsFormExhausted(int);int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
    if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(df!=family||dt!=tier-1)continue;
    if(!Port_IsFormAllowed(current,m->costume,dest)||Port_IsFormExhausted(dest))continue;
    if(!BtlAct_CanTransform(c,k,0,1))continue;
    sCpuChain[who]=0;s->formAge=0;
    fprintf(stderr,"bt3: cpu stamina: actor%d drops one tier (stamina %d) slot%d %d->%d\n",who,st,k,current,dest);
    return k;
   }
  }
 }
 /* Transform if: a rival is near/above our power (>=85%), combined enemies overwhelm us,
    we are actively swarmed (1vN harassment), our HP/DPS pressure is high, or we previously collapsed and cooled down. */
 if(!PU_AtLeastPercent(threatPow,ownPow,85)&&!swarmed&&!battered&&!wasExhausted)return -1;
 /* Far stronger opponent (or heavy swarm / massive burst DPS): jump straight to strongest form. */
 jump=PU_AtLeastPercent(maxEnemyPow,ownPow,150)||(swarmed&&ownHpPct<=50)||(hpDropPct5s>=30)||(outnumbered&&PU_AtLeastPercent(sumEnemyPow,ownPow,200)&&ownHpPct<=70);
 if(!jump&&!wasExhausted&&ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))return -1; /* LSSJ Broly stays in LSSJ */
 if(!jump&&!swarmed&&!battered&&!wasExhausted){
  /* Otherwise only once the opponent actually leads on current health. */
  need=ct_deficit(ownHpMax,preset);
  if(enemyHp-ownHp<need)return -1;
 }
 if(!jump&&!swarmed&&!battered&&scope==2&&ownHp>=enemyHp)return -1;
 if(s->age<s->nextTransform)return -1;
 if(!wasExhausted&&Port_Setting("cpu_adaptive_learning",1) && sCpuAntiPatternTicks[who]>0){
  float *p1=(float*)BtlChar_GetPos(c), *p2=enemy?(float*)BtlChar_GetPos(enemy):0;
  if(p1 && p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   if(dx*dx+dy*dy+dz*dz <= 15.0f*15.0f) return -1;
  }
 }
 action=BtlAct_GetCurrent(c);
 if(!wasExhausted){
  if((action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;
  for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)return -1;
  if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return -1;
 } else if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||!BtlChar_IsFree(c)) {
  return -1;
 }
 /* Otra pelea / otro rival: lo probado y el tiempo en la forma no valen. */
 if(s->target!=target){s->target=target;s->triedSlot=0;s->lastBaseSlot=0;s->reverts=0;s->formAge=0;s->formChara=current;}
 if(s->formChara!=current){s->formChara=current;s->formAge=0;}else if(s->formAge<1000000)s->formAge++;
 if(family>0&&tier==1&&!wasExhausted){
  int spent=72;
  if(enemyHp-ownHp>=ownHpMax/3)spent=24;
  if(s->formAge>=spent&&s->reverts<1){
   for(k=0;k<4;k++){
    int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
    if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(Port_IsFormExhausted(dest))continue;
    if(df!=family||dt!=0)continue;                          /* solo la base de esta familia */
    if(!BtlAct_CanTransform(c,k,0,1))continue;              /* volver no cuesta ki */
    s->triedSlot|=1u<<(s->lastBaseSlot&3);s->reverts++;s->formAge=0;sCpuChain[who]=0;
    fprintf(stderr,"bt3: cpu transform: actor%d vuelve a base (salida%d no alcanzo, %lld vs %lld), slot%d base%d\n",who,s->lastBaseSlot,ownPow,enemyPow,k,dest);
    return k;
   }
  }
 }
 for(k=0;k<4;k++){
  int dest=BtlParam_GetSlotId(c,k),cost=BtlParam_GetSlotCost(c,k),df,dt,inFamily;
  long long pw;
  dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
  if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
  if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(Port_IsFormExhausted(dest))continue;
  if(!Port_Setting("form_exhaustion_enabled",1) && Port_Setting("cpu_bt4_tactics",1) && sBt4FatigueTicks[who]>=1200 && tier>=2 &&
     family && family==df && dt==tier-1 && !(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1)) && BtlAct_CanTransform(c,k,1,1)){
   sBt4FatigueTicks[who]=0;
   fprintf(stderr, "bt3: cpu bt4: actor%d tired, one form down\n", who);
   return k;
  }
  if(BtlParam_GetSlotA0(c,k)==1)continue;
  if(family&&family==df&&dt<=tier)continue;
  inFamily=(family&&family==df&&dt>tier);
  if(cost<=0&&!inFamily)continue;
   if(!BtlAct_CanTransform(c,k,1,1)){
    if((jump||wasExhausted)&&s->age>=60&&s->age>=sCpuDesperationStockCd[who]&&BtlAct_CanTransform(c,k,0,1)){
     int needBlast=BtlParam_GetSlotCost(c,k),curBlast=ct_read(g,20),maxBlast=ct_read(g,24);
     if(needBlast>curBlast&&maxBlast>=needBlast){*(int*)((unsigned char*)g+20)=needBlast;sCpuDesperationStockCd[who]=s->age+(wasExhausted?30:240);}
    }
    if(!BtlAct_CanTransform(c,k,1,1)){
     if(wasExhausted&&inFamily&&(s->age%120)==0)fprintf(stderr,"bt3: cpu retransform blocked: actor%d %d->%d (slot%d cost%d blast%d/%d can0=%d)\n",who,current,dest,k,BtlParam_GetSlotCost(c,k),ct_read(g,20),ct_read(g,24),BtlAct_CanTransform(c,k,0,1));
     continue;
    }
   }
   if(!wasExhausted&&tier==0&&(s->triedSlot&(1u<<(k&3))))continue;
   pw=Port_CharaPowerValue(dest,BtlMember_GetActive(c)->costume);
   if(jump&&!wasExhausted&&dt>=3&&dt>tier+1&&ct_read(g,12)<20000&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1))continue; /* heavy-drain jump on low ki */
   if(jump||(wasExhausted&&battered)){
    if(best<0||pw>bestPow||(pw==bestPow&&(dt>bestTier||(dt==bestTier&&cost>bestCost)))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
   }else if(wasExhausted&&inFamily){
    /* Measure rival power: pick the lowest tier in family that matches threatPow, or highest if none reaches it. */
    int enough=(pw>=threatPow);
    int curEnough=(best>=0&&bestPow>=threatPow);
    if(best<0){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(enough&&(!curEnough||dt<bestTier||(dt==bestTier&&pw<bestPow))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&dt>bestTier))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
   }else if(inFamily){
    if(!haveFamily){haveFamily=1;best=k;bestTier=dt;bestDest=dest;}
    else if(dt<bestTier){best=k;bestTier=dt;bestDest=dest;}
   }else if(!haveFamily){
    if(!haveAny){haveAny=1;best=k;bestCost=cost;bestDest=dest;}
    else if(cost<bestCost){best=k;bestCost=cost;bestDest=dest;}
   }
  }
  if(best<0&&s->triedSlot){s->triedSlot=0;return -1;}
  if(best>=0){
   if(tier==0)s->lastBaseSlot=best;
   sCpuChain[who]=(jump||wasExhausted)?1:0;
  fprintf(stderr,"bt3: cpu transform: actor%d slot%d destino%d power %lld vs %lld, health %d vs %d, jump%d rama%d paso%d actual%d\n",who,best,bestDest,ownPow,enemyPow,ownHp,enemyHp,jump,family,tier,current);
 }
 return best;
}
static void Port_CpuTacticsQueued(BtlActJChr *c,int slot,int success){
 static const int cooldowns[]={240,150,90};int p=Port_Setting("cpu_tactics_preset",1),who=c->player,wait,chain;
 if(who>=0&&who<12){chain=sCpuChain[who];sCpuChain[who]=0;}else chain=0;
 if(!success||who<0||who>=12)return;if(p<0||p>2)p=1;
 if(Port_Setting("cpu_adaptive_learning",1)){
  BtlActJGauge *qg=BtlMember_GetActiveGauge(c);
  sCpuPatternNoteAction[who]=235;
  sCpuPatternNoteHp[who]=qg?qg->health:0;
  sCpuPatternNoteTime[who]=0;
 }
 wait=chain?10:cooldowns[p];
  sCpuTactics[who].nextTransform=sCpuTactics[who].age+wait;
 fprintf(stderr,"bt3: cpu tactics: actor%d slot%d admitted through ordinary transform, cooldown%d ticks\n",who,slot,wait);}
#endif

#ifdef PORT
extern int Port_Beta8SizeClass(int,int),BtlChar_FrameMod(int);
static int Port_CpuFormAllowed(BtlActJChr*c,int slot){
 int who=c->player,cid,dest,policy,chance;unsigned seed;char key[48];
 if(Port_NetActive()||BattleReplay_IsActive()||who<0||who>=12||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 1;
 cid=BtlMember_GetActive(c)->chara;dest=Port_Beta8FormSlotTargetForCostume(cid,BtlMember_GetActive(c)->costume,slot,BtlParam_GetSlotId(c,slot));
 if(!Port_IsFormAllowed(cid,BtlMember_GetActive(c)->costume,dest))return 0;
 snprintf(key,sizeof(key),"cpu_transform_%d",cid);policy=Port_Setting(key,0);
 if(Port_ScenarioActive())return 1;
 if(policy==2)return 0;
 if(policy!=1){if(Port_Setting("disable_npc_transformations",0))return 0;
  if(Port_Setting("disable_npc_giant_transformations",0)&&Port_Beta8SizeClass(dest,BtlMember_GetActive(c)->costume)==4)return 0;
 }
 chance=Port_Setting("npc_transform_chance_percent",100);if(chance>=100)return 1;if(chance<=0)return 0;
 /* Stable for64active CPU ticks. A retry/probe cannot reroll admission, and
    the battle RNG used for damage and AI remains untouched. */
 seed=(unsigned)(BtlChar_FrameMod(0x7fffffff)/64)^(unsigned)(who*0x45d9f3bu)^0x9e3779b9u;
 seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;
 return (seed&255u)<(unsigned)((chance*256+50)/100);
}
#endif

#ifdef PORT
/* All native/custom pairs use their authored recipes and the ordinary fusion commit. Never
   steal a human partner; strength pressure uses native HP/ki and form tiers. */
static int Port_CpuTryFusion(BtlActJChr*c){
 extern int Port_FusionPartnerActor(int,int),Port_FusionConsumedActor(int),Port_FormPresentationOwner(void);
 int who=c->player,cid,action,target,k,slot,start,member,partner,ef,et,family,tier,score;BtlActJChr*enemy,*ally;BtlActJGauge*g,*eg;
 if(!Port_CpuTransformOverride(c)||Port_FormPresentationOwner()>=0||Port_ClashActorBusy(who))return 0;
 cid=BtlMember_GetActive(c)->chara;
 if(sCpuTactics[who].age<sCpuFusionEval[who])return 0;sCpuFusionEval[who]=sCpuTactics[who].age+10;
 action=BtlAct_GetCurrent(c);if(!BtlChar_IsFree(c)||(action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 for(k=0;k<5;k++){static const int queue[]={0x94c,0x954,0x958,0x95c,0x960};if(ct_read(c,queue[k])!=-1)return 0;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||Port_Team(target)==Port_Team(who))return 0;
 enemy=BtlChar_Get(target);if(!enemy)return 0;g=BtlMember_GetActiveGauge(c);eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(cid,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier);
 int isEmergency = 0;
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  int maxHp = ct_read(g,4);
  if(maxHp > 0 && (long long)g->health * 100 <= (long long)maxHp * 15) isEmergency = 1;
 }
 int severeOutmatch=0;
 {
  long long ownP=Port_CharaPowerValue(cid,BtlMember_GetActive(c)->costume);
  long long enP=Port_CharaPowerValue(BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume);
  int maxHp=ct_read(g,4);
  int below75=(maxHp>0 && (long long)g->health*4 <= (long long)maxHp*3);
  int outmatched=(PU_AtLeastPercent(enP,ownP,130) && (below75 || sCpuTactics[who].age>=180));
  severeOutmatch=(ownP>0&&enP>=ownP*3);
  if(!isEmergency && score<1 && !outmatched && (long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 }
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=severeOutmatch?(2-k):((start+k)%3);
  if(!BtlAct_CanFuse(c,slot,1,0,&member)){
   if(severeOutmatch&&sCpuTactics[who].age>=90&&sCpuTactics[who].age>=sCpuDesperationStockCd[who]&&BtlAct_CanFuse(c,slot,0,0,&member)){
    int curBlast=ct_read(g,20),maxBlast=ct_read(g,24),add=curBlast+300000;
    if(add>maxBlast)add=maxBlast;
    if(add>curBlast){*(int*)((unsigned char*)g+20)=add;sCpuDesperationStockCd[who]=sCpuTactics[who].age+240;}
   }
   if(!BtlAct_CanFuse(c,slot,1,0,&member))continue;
  }
  partner=Port_FusionPartnerActor(who,member);
  if(partner>=0){
   if(partner>=BtlChar_GetCount()||Port_TargetHuman(partner)||Port_FusionConsumedActor(partner))continue;
   ally=BtlChar_Get(partner);if(!ally||BtlMember_GetActiveGauge(ally)->health<=0||BtlChar_IsFrozen(ally)||ChrCam_IsCutActive(ally))continue;
   action=BtlAct_GetCurrent(ally);if((action>=0xEC&&action<=0xF8)||Port_ClashActorBusy(partner))continue;
  }
  if(BtlAct_QueueFusion(c,slot,member)){sCpuFusionEval[who]=sCpuTactics[who].age+240;fprintf(stderr,"bt3: cpu fusion: actor%d partner%d slot%d %s\n",who,partner,slot,isEmergency?"emergency fusion":"under pressure");return 1;}
 }return 0;
}
#endif
