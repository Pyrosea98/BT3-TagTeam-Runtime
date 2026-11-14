/* 3Hz ordinary CPU transformation planner, ported from prior cpu_tactics.py. */
#ifdef PORT
#include "mod_cpu_form_tiers.inc"
extern int Port_TargetHuman(int),Port_Team(int),Port_CamTarget(int),Battle_GetMode(void),Port_ModesFight(void);
extern s32 BtlChar_IsFree(BtlActJChr *c);
extern int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
extern void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;} CpuTacticsState;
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
static int ct_is_bonded(int fa, int fb) {
    if (!fa || !fb) return 0;
    if (fa == fb) return 1;
    int aG = (fa==4||fa==8||fa==9||fa==11||fa==12||fa==13||fa==14||fa==16||fa==10);
    int bG = (fb==4||fb==8||fb==9||fb==11||fb==12||fb==13||fb==14||fb==16||fb==10);
    if (aG && bG) return 1;
    int aV = (fa==2||fa==3||fa==6||fa==7||fa==5||fa==17||fa==20);
    int bV = (fb==2||fb==3||fb==6||fb==7||fb==5||fb==17||fb==20);
    if (aV && bV) return 1;
    if ((fa==15 && (fb==13||fb==14)) || (fb==15 && (fa==13||fa==14))) return 1;
    return 0;
}
static int ct_is_proud(int f) { return (f==2||f==3||f==6||f==7||f==15); }
int Port_CpuPrideActive(int who) { return who>=0 && who<12 && sCpuPrideTicks[who]>0; }
static int ct_read(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<12;i++){sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuFuryTicks[i]=sCpuPrideTicks[i]=sCpuLastHp[i]=sBt4FatigueTicks[i]=sBt4BlastCooldown[i]=sBt4EvadeSince[i]=sBt4EvadeHp[i]=sCpuRetreatCooldown[i]=sCpuComboRescueCooldown[i]=sCpuAssistCooldown[i]=sCpuPatternNoteAction[i]=sCpuPatternNoteHp[i]=sCpuPatternNoteTime[i]=sCpuAntiPatternCount[i]=sCpuAntiPatternTicks[i]=sEnemyLastAction[i]=sEnemyActionRepeat[i]=sCpuAnticipateCooldown[i]=0;}}
static int ct_gate(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&Battle_GetMode()!=1&&Battle_GetMode()!=5;}
/* The stock TeamSel transformation rule is separate from the mod CPU scopes.
   Extras inherit side1's stock rule, even allied extras. An enabled scope is
   authoritative for CPU transformations only; other native admission stays intact. */
static int Port_CpuTransformOverride(BtlActJChr *c){
 int who=c->player,scope;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 0;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",0);
 return scope==1||scope==2;
}
void Port_CpuTacticsTick(void){int i;if(!ct_gate())return;for(i=0;i<BtlChar_GetCount()&&i<12;i++){
 BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||BtlMember_GetActiveGauge(c)->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
 /* Bounded combat age; keep remaining deadlines when rebasing after many hours. */
 if(sCpuTactics[i].age>=1000000000){sCpuTactics[i].nextEval-=sCpuTactics[i].age;sCpuTactics[i].nextTransform-=sCpuTactics[i].age;sCpuTactics[i].age=0;}
 sCpuTactics[i].age++;
 }
 if(Port_Setting("cpu_fury_pride_fusion",0)){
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
 if(Port_Setting("cpu_bt4_tactics",0)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int cid=BtlMember_GetActive(c)->chara;
   int fam=0,tier=0;ct_tier(cid,&fam,&tier);
   int ki=ct_read(g,12);
   /* Canon fatigue: only a strong form (tier 2+: SSJ2, SSJ3...) with its ki run dry (under a tenth of a bar)
      for 20 seconds in a row tires; any ki back resets it. */
   if(tier>=2 && ki<1000){ sBt4FatigueTicks[i]++; } else { sBt4FatigueTicks[i]=0; }
   if(sBt4BlastCooldown[i]>0) sBt4BlastCooldown[i]--;
   else if(g->health<10000 && ki>=5000 && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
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
        else if(BtlAct_CanUseSkill(c,1)) slot = 1;
        sBt4BlastCooldown[i]=1800;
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
 if(Port_Setting("cpu_retreat_rescue",0)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int act=BtlAct_GetCurrent(c);
   int maxHp=ct_read(g,4);
   int ki=ct_read(g,12);
   if(sCpuRetreatCooldown[i]>0) sCpuRetreatCooldown[i]--;
   else if((act==11||act==0||act==10||act==12||act==13) && BtlChar_IsFree(c) && maxHp>0 && ((long long)g->health*100<=(long long)maxHp*30 || ki<=2000) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    int tgt=Port_CamTarget(i);
    if(tgt>=0 && tgt<BtlChar_GetCount() && Port_IsEnemy(i,tgt)){
     BtlActJChr *en=BtlChar_Get(tgt);
     float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
     if(p1 && p2){
      float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
      if(dx*dx+dy*dy+dz*dz <= 15.0f*15.0f){
       sCpuRetreatCooldown[i]=300;
       BtlAct_SetQueue(c, 0, 27); /* 0x1B: BtlAct_StepHandler (step back) */
       fprintf(stderr, "bt3: cpu retreat: actor%d backdash spacing\n", i);
      }
     }
    }
   }
   if(sCpuComboRescueCooldown[i]>0) sCpuComboRescueCooldown[i]--;
   else if(act>=193 && act<=235 && ki>=10000 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    sCpuComboRescueCooldown[i]=240;
    *(int*)((unsigned char*)g+12)-=5000;
    BtlAct_Request(c, 36); /* 0x24: BtlAct_VanishBehindHandler */
    fprintf(stderr, "bt3: cpu combo rescue: actor%d vanish escape\n", i);
   }
  }
 }
 if(Port_Setting("cpu_adaptive_learning",0)){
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
   if(eAct == sEnemyLastAction[i] && (BtlAct_IsTechniqueId(eAct) || eAct==40 || eAct==41)){
    sEnemyActionRepeat[i]++;
    if(sEnemyActionRepeat[i] >= 3 && sCpuAnticipateCooldown[i] == 0){
     int act=BtlAct_GetCurrent(c);
     if((act==11||act==0||act==10||act==12||act==13) && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
      sCpuAnticipateCooldown[i] = 180;
      BtlAct_SetQueue(c, 0, 33); /* 0x21: BtlAct_VanishStepHandler (vanish step left) */
      fprintf(stderr, "bt3: cpu adaptive: actor%d anticipated habit of actor%d (action%d repeat=%d)\n", i, tgt, eAct, sEnemyActionRepeat[i]);
     }
    }
   } else {
    sEnemyLastAction[i] = eAct;
    sEnemyActionRepeat[i] = 1;
   }
  }
 }
 if(Port_Setting("cpu_team_assist_intercept",0)){
  for(i=0;i<BtlChar_GetCount()&&i<12;i++){
   if(sCpuAssistCooldown[i]>0) sCpuAssistCooldown[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int myKi=ct_read(g,12);
   if(myKi<4000||sCpuAssistCooldown[i]>0)continue;
   int myAct=BtlAct_GetCurrent(c);
   if(!(myAct==11||myAct==0||myAct==10||myAct==12||myAct==13)||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;

   int myTeam=Port_Team(i);
   int bestAlly=-1,bestAttacker=-1;
   float bestDistSq=9999999.0f;
   int a;
   for(a=0;a<BtlChar_GetCount()&&a<12;a++){
    if(a==i||Port_Team(a)!=myTeam)continue;
    BtlActJChr *ally=BtlChar_Get(a);if(!ally||BtlChar_IsDead(ally))continue;
    BtlActJGauge *ag=BtlMember_GetActiveGauge(ally);if(!ag||ag->health<=0)continue;
    int aAct=BtlAct_GetCurrent(ally);
    int inTrouble=(aAct>=193&&aAct<=235)||(aAct>=180&&aAct<=191)||(aAct>=280&&aAct<=350)||BtlAct_IsTechniqueId(aAct);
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

   if(bestAttacker>=0){
    sCpuAssistCooldown[i]=300;
    *(int*)((unsigned char*)g+12)-=4000;
    if(bestDistSq<=15.0f*15.0f){
     BtlAct_SetQueue(c,0,40);
     fprintf(stderr,"bt3: cpu team assist: actor%d (team %d) rushing to intercept enemy%d attacking ally%d\n",i,myTeam,bestAttacker,bestAlly);
    } else {
     int slot=-1;
     if(BtlAct_CanUseSkill(c,0))slot=0;
     else if(BtlAct_CanUseSkill(c,1))slot=1;
     if(slot>=0){
      int bAct=BtlAct_GetSkillAction(c,slot);
      BtlAct_SetQueue(c,0,bAct);
      fprintf(stderr,"bt3: cpu team assist: actor%d (team %d) firing skill%d to intercept enemy%d attacking ally%d\n",i,myTeam,bAct,bestAttacker,bestAlly);
     } else {
      BtlAct_SetQueue(c,0,39);
      fprintf(stderr,"bt3: cpu team assist: actor%d (team %d) firing ki blast to intercept enemy%d attacking ally%d\n",i,myTeam,bestAttacker,bestAlly);
     }
    }
   }
  }
 }
}
static int ct_pressure(int hp,int max,int ki,int enemyHp,int enemyMax,int enemyKi,int lastHp,int tierBehind){
 int ownPct,enemyPct,score=0;if(hp<=0||max<=0||enemyHp<=0||enemyMax<=0)return -1;
 ownPct=(int)((long long)hp*100/max);enemyPct=(int)((long long)enemyHp*100/enemyMax);
 if(ownPct<=50)score++;if(enemyPct-ownPct>=25)score+=2;
 if((long long)enemyKi-ki>=20000)score++;if(lastHp>hp)score++;if(tierBehind)score+=2;
 if(Port_Setting("cpu_adaptive_learning",0)){
  if(enemyPct-ownPct>=35) score+=2;
  else if(ownPct-enemyPct>=40) score-=1;
 }
 return score;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
 static const int cooldowns[]={240,150,90},thresholds[]={3,2,1};
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};
 CpuTacticsState *s;BtlActJChr *enemy;BtlActJMember *m;BtlActJGauge *g,*eg;
 int who=c->player,target,scope,preset,action,k,current,family,tier,ef,et,score,best=-1,bestRank=-1;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return -1;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",0);
 if(!(sCpuPolicyLogged&(1u<<who))){sCpuPolicyLogged|=1u<<who;fprintf(stderr,"bt3: cpu policy: actor%d scope%d native_allowed%d effective_override%d mode%d mod%d\n",who,scope,ct_read(c,0x1300),Port_CpuTransformOverride(c),Battle_GetMode(),Port_ModesFight());}
 if(scope<1||scope>2)return -1;
 s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(current,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),s->lastHp,tier>=0&&et>tier);s->lastHp=g->health;
 preset=Port_Setting("cpu_tactics_preset",0);if(preset<0||preset>2)preset=0;
 if(score<0||(scope==2&&score<thresholds[preset])||s->age<s->nextTransform)return -1;
 if(Port_Setting("cpu_adaptive_learning",0) && sCpuAntiPatternTicks[who]>0){
  float *p1=(float*)BtlChar_GetPos(c), *p2=enemy?(float*)BtlChar_GetPos(enemy):0;
  if(p1 && p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   if(dx*dx+dy*dy+dz*dz <= 15.0f*15.0f) return -1;
  }
 }
 action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;
 for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)return -1;
 if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return -1;
 for(k=0;k<4;k++){
  int dest=BtlParam_GetSlotId(c,k),cost=BtlParam_GetSlotCost(c,k),df,dt,rank;
  if(dest<0||dest>=291||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
   if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  /* Tired (above): one form down, never straight to the base (it once reverted every few seconds, 29-10). */
  if(Port_Setting("cpu_bt4_tactics",0) && sBt4FatigueTicks[who]>=1200 && tier>=2 &&
     family && family==df && dt==tier-1 && BtlAct_CanTransform(c,k,1,1)){
   sBt4FatigueTicks[who]=0;
   fprintf(stderr, "bt3: cpu bt4: actor%d tired, one form down\n", who);
   return k;
  }
  if(family&&family==df&&dt<=tier)continue;
  if(cost<=0&&!(family&&family==df&&dt>tier))continue;
  rank=cost/100000+(family&&family==df?dt*256:0);
  if(rank<=bestRank||!BtlAct_CanTransform(c,k,1,1))continue;best=k;bestRank=rank;
 }
 if(best>=0&&!BtlAct_CanTransform(c,best,1,1))best=-1;
 return best;
}
static void Port_CpuTacticsQueued(BtlActJChr *c,int slot,int success){
 static const int cooldowns[]={240,150,90};int p=Port_Setting("cpu_tactics_preset",0),who=c->player;
 if(!success||who<0||who>=12)return;if(p<0||p>2)p=0;
 if(Port_Setting("cpu_adaptive_learning",0)){
  BtlActJGauge *qg=BtlMember_GetActiveGauge(c);
  sCpuPatternNoteAction[who]=235;
  sCpuPatternNoteHp[who]=qg?qg->health:0;
  sCpuPatternNoteTime[who]=0;
 }
 /* Evaluations are3Hz: old cooldowns24/15/9 evaluations =8/5/3 active seconds. */
 sCpuTactics[who].nextTransform=sCpuTactics[who].age+cooldowns[p];
 fprintf(stderr,"bt3: cpu tactics: actor%d slot%d admitted through ordinary transform, cooldown%d ticks\n",who,slot,cooldowns[p]);
}
#endif

#ifdef PORT
extern int Port_Beta8SizeClass(int,int),BtlChar_FrameMod(int);
static int Port_CpuFormAllowed(BtlActJChr*c,int slot){
 int who=c->player,cid,dest,policy,chance;unsigned seed;char key[48];
 if(Port_NetActive()||BattleReplay_IsActive()||who<0||who>=12||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 1;
 cid=BtlMember_GetActive(c)->chara;dest=BtlParam_GetSlotId(c,slot);
 if(!Port_IsFormAllowed(cid,BtlMember_GetActive(c)->costume,dest))return 0;
 snprintf(key,sizeof(key),"cpu_transform_%d",cid);policy=Port_Setting(key,0);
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
 if(!Port_CpuTransformOverride(c)||Port_FormPresentationOwner()>=0)return 0;
 cid=BtlMember_GetActive(c)->chara;
 if(sCpuTactics[who].age<sCpuFusionEval[who])return 0;sCpuFusionEval[who]=sCpuTactics[who].age+10;
 action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 for(k=0;k<5;k++){static const int queue[]={0x94c,0x954,0x958,0x95c,0x960};if(ct_read(c,queue[k])!=-1)return 0;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||Port_Team(target)==Port_Team(who))return 0;
 enemy=BtlChar_Get(target);if(!enemy)return 0;g=BtlMember_GetActiveGauge(c);eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(cid,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier);
 int isEmergency = 0;
 if(Port_Setting("cpu_fury_pride_fusion",0)){
  int maxHp = ct_read(g,4);
  if(maxHp > 0 && (long long)g->health * 100 <= (long long)maxHp * 15) isEmergency = 1;
 }
 if(!isEmergency && score<1 && (long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=(start+k)%3;if(!BtlAct_CanFuse(c,slot,1,0,&member))continue;
  partner=Port_FusionPartnerActor(who,member);if(partner<0||partner>=BtlChar_GetCount()||Port_TargetHuman(partner)||Port_FusionConsumedActor(partner))continue;
  ally=BtlChar_Get(partner);if(!ally||BtlMember_GetActiveGauge(ally)->health<=0||BtlChar_IsFrozen(ally)||ChrCam_IsCutActive(ally))continue;
  action=BtlAct_GetCurrent(ally);if(action!=7&&action!=11&&action!=15)continue;
  if(BtlAct_QueueFusion(c,slot,member)){sCpuFusionEval[who]=sCpuTactics[who].age+240;fprintf(stderr,"bt3: cpu fusion: actor%d partner%d slot%d %s\n",who,partner,slot,isEmergency?"emergency fusion":"under pressure");return 1;}
 }return 0;
}
#endif
