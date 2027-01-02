/* Round 196: Hit (428, any costume) and Guldo (90) stop time. The mechanic, its computer play and its effects are
   Pyrosea98's (nightly of 31-12-2026, port/release/effective-native); here it takes up to 12 fighters instead of 4, a
   fallen or fused fighter does not block it, and the setting time_stop turns it off.
   L3 held (without R3): Hit stops it for a second, for 30000 ki or with six clean hits behind him; Guldo for as long as
   he holds it and has ki (600 a tick). Not online, in replays or in the stories. Local only: the state is not in the
   online snapshot. */
#define TS_N 12
static int tsOwner=-1,tsForm,tsLeft,tsCd[TS_N],tsHeld[TS_N],tsPrev[TS_N],tsCeil,tsLock;
static int testingContact,tsCast,castCamera;
void TimeSpecialEnd(int);
extern void TimeFxReset(void);
extern s32 ScrWarp_Spawn(s32 view, Vec4 *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);
extern s32 Battle_IsSplitScreen(void), BtlScene_IsSingleView(void);
static int rushEnd[TS_N],rushTarget[TS_N];
static int landed[TS_N],retry[TS_N];
static int committed[TS_N];
static int flank[TS_N];
static int intent[TS_N],sideStep[TS_N];
static int aiWindow[TS_N][4];
static int aiTarget[TS_N],aiCount[TS_N],aiFollow[TS_N],aiWatch[TS_N],aiHp[TS_N],aiForm[TS_N],aiGap,aiAge;
static int lineUp[TS_N],castTried[TS_N],specialWait[TS_N],startedHits[TS_N],exitSide[TS_N],endTap[TS_N];
static int timeChoose(BtlActJChr*c,int i,int f,int foe,int ki,int remaining,float d){
 BtlActJGauge*eg=BtlMember_GetActiveGauge(BtlChar_Get(foe));
 int max=ct_read(eg,4),weak=max>0&&(long long)eg->health*100<=22LL*max;
 int punish=intent[i]==1||intent[i]==5;
 int finish=landed[i]>=2;
 if(castTried[i]||specialWait[i]||remaining<8||d>22500.f||!Port_IsEnemy(i,foe)||eg->health<=0)return 0;
 if(lineUp[i]&&(f==428?30-tsLeft:tsLeft)<lineUp[i])return 0;
 if(!ct_idle_act(BtlAct_GetCurrent(c))||!BtlChar_IsFree(c))return 0;
 if(f==428&&!finish&&!weak&&!(punish&&d>225.f)&&d<1600.f)return 0;
 if(f==90&&(!finish&&!weak&&d<256.f))return 0;
 if(f==90&&!finish&&tsLeft<flank[i])return 0;
 for(int m=0;m<3;m++){
  int slot=m==0?4:(m==1?(f==428?2:3):(f==428?3:2));
  if(slot==4&&!weak)continue;
  if(!BtlAct_CanUseTechnique(c,slot))continue;
  int cost=BtlSuper_GetKiCost(c,slot),action=BtlAct_GetTechniqueAction(c,slot);
  if(cost<0||ki<cost+(f==90?4800:0)||!BtlAct_IsTechniqueId(action))continue;
  if(action>=0x11b&&action<=0x120&&(d>225.f||remaining<24))continue;
  castTried[i]=4;specialWait[i]=600;
  BtlAct_SetQueue(c,0,action);
  battle_log("TIME_CHOICE actor=%d slot=%d action=%d ki=%d cost=%d hits=%d dist2=%d weak=%d",i,slot,action,ki,cost,landed[i],(int)d,weak);
  return 1;
 }
 return 0;
}

static int timeMobile(int a){return ct_idle_act(a)||a==15||a==16||a==55||a==56;}
int TimeHeldActor(int i){return !castCamera&&!testingContact&&tsOwner>=0 && i!=tsOwner && (unsigned)i<TS_N;}
void TimeButton(int i,unsigned raw){if((unsigned)i<TS_N)tsHeld[i]=(raw&6)==2;}
static void timeReset(void){
 int i;tsCast=castCamera=0;TimeFxReset();tsOwner=-1;tsLeft=tsLock=aiGap=aiAge=0;for(i=0;i<TS_N;i++)specialWait[i]=rushEnd[i]=aiFollow[i]=aiWatch[i]=aiCount[i]=0;
 for(i=0;i<TS_N;i++)for(int k=0;k<4;k++)aiWindow[i][k]=0;
 for(i=0;i<TS_N;i++)tsHeld[i]=tsPrev[i]=tsCd[i]=0;
}
static void ts_tip(void);
void TimeStep(int busy){
 ts_tip();
 extern int Port_StoryActive(void),Bt2Story_Active(void),Port_FusionConsumedActor(int);extern s32 Port_ChangeSceneBusy(s32);
 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3||BtlChar_GetCount()<2||BtlChar_GetCount()>TS_N||Port_StoryActive()||Bt2Story_Active()||!Port_Setting("time_stop",1)){timeReset();return;}
 int n=BtlChar_GetCount();int i,old=tsOwner,edge[TS_N];
 tsOwner=-1;
 for(i=0;i<TS_N;i++){
  edge[i]=tsHeld[i]&&!tsPrev[i];tsPrev[i]=tsHeld[i];
  
 }
 castCamera=0;
 if(old>=0&&old<n){
  BtlActJChr*caster=BtlChar_Get(old);
  if(caster&&BtlMember_GetActive(caster)->chara==tsForm&&BtlMember_GetActiveGauge(caster)->health>0&&
     (tsCast||BtlAct_IsTechniqueId(BtlAct_GetCurrent(caster)))){
   if(!tsCast)battle_log("TIME_CAST actor=%d act=%d",old,BtlAct_GetCurrent(caster));
   tsOwner=old;
   if(++tsCast>360){TimeSpecialEnd(-2);return;}
   if(busy||ChrCam_IsCutActive(caster)){
    castCamera=1;
    return;
   }
   if(tsForm==428){
    if(tsLeft<=0){TimeSpecialEnd(-2);return;}
    tsLeft--;
   }else{
    int *energy=(int*)((unsigned char*)BtlMember_GetActiveGauge(caster)+12);
    if(*energy<=0||tsCeil<=0||(Port_TargetHuman(old)&&!tsHeld[old])){TimeSpecialEnd(-2);return;}
    if(*energy>tsCeil)*energy=tsCeil;
    *energy=*energy>600?*energy-600:0;tsCeil=*energy;tsLeft++;
   }
   return;
  }
 }
 tsCast=0;
 if(busy)return;
 if(aiAge<30000)aiAge++;
 if(aiGap>0)aiGap--;
 for(i=0;i<n;i++){
  if(specialWait[i]>0)specialWait[i]--;if(tsCd[i]>0)tsCd[i]--;
  if(rushEnd[i]>0)rushEnd[i]--;
  for(int j=0;j<4;j++)if(aiWindow[i][j]>0)aiWindow[i][j]--;
  if(aiFollow[i])aiFollow[i]--;
  if(aiWatch[i]>0){
   BtlActJChr *actor=BtlChar_Get(i),*foe=aiTarget[i]<n?BtlChar_Get(aiTarget[i]):0;
   if(!actor||!foe||BtlChar_IsDead(actor)||BtlChar_IsDead(foe)||Port_CamTarget(i)!=aiTarget[i]||BtlMember_GetActive(actor)->chara!=aiForm[i]){
    aiWatch[i]=aiFollow[i]=0;continue;
   }
   int hp=BtlMember_GetActiveGauge(foe)->health,act=BtlAct_GetCurrent(actor);if(ct_in_hitstun(act)||act==192)aiFollow[i]=0;
   if(hp<aiHp[i]||aiWatch[i]%4==0)battle_log("TIME_RESULT actor=%d action=%d ticks=%d damage=%d",i,act,31-aiWatch[i],aiHp[i]-hp);
   if(aiFollow[i]&&landed[i]&&!retry[i]&&tsOwner<0&&old<0&&ct_idle_act(act)&&
      !ct_is_down(BtlAct_GetCurrent(foe))&&BtlChar_IsFree(actor)&&!BtlChar_IsFrozen(actor)&&
      !ChrCam_IsCutActive(actor)&&!Port_TargetHuman(i)&&ct_dist2(i,0)<=225.f){
    retry[i]=1;
    ct_press_after(i,8u,4,3);
    BtlAct_SetQueue(actor,0,68);
    battle_log("TIME_CHAIN actor=%d contacts=%d",i,landed[i]);
   }
   aiHp[i]=hp;aiWatch[i]--;
  }
 }
 for(i=0;i<n;i++){
  BtlActJChr*c=BtlChar_Get(i);
  /* (a fighter who is out, or inside a fusion, does not keep the others from it) */
  if(!c)return;
  if(Port_FusionConsumedActor(i)||BtlMember_GetActiveGauge(c)->health<=0)continue;
  if(ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)||Port_ChangeSceneBusy(i)||BtlChar_IsFrozen(c))return;
 }
 for(i=0;i<n;i++){
  if(old>=0?i!=old:tsCd[i])continue;
  BtlActJChr*c=BtlChar_Get(i);
  int f=BtlMember_GetActive(c)->chara;
  if((f!=90&&f!=428)||BtlMember_GetActiveGauge(c)->health<=0||Port_FusionConsumedActor(i))continue;
  int human=Port_TargetHuman(i),plan=0;
  int target=Port_CamTarget(i);
  if(target<0||target>=n||target==i)continue;
  if(old>=0&&!human){
   if(aiTarget[i]!=target||aiForm[i]!=f)return;
   int counter=f==90&&committed[i]!=0&&ct_dist2(i,0)<=400.f;
   if((f==428&&tsLeft<=0)||(f==90&&(tsCeil<=0||*(int*)((unsigned char*)BtlMember_GetActiveGauge(c)+12)<=0))){
    int e=BtlAct_GetCurrent(BtlChar_Get(target));
    float dist=ct_dist2(i,0);
    int attack=(landed[i]&&dist<625.f)||counter||(!ct_is_down(e)&&!ct_in_hitstun(e)&&Port_CamTarget(target)==i&&
      (f==428?dist<1024.f:(dist>=900.f&&dist<22500.f&&tsCeil>=6000&&!ct_melee_act(e))));
    aiWatch[i]=30;aiHp[i]=BtlMember_GetActiveGauge(BtlChar_Get(target))->health;
    if(f==90&&exitSide[i])attack=0;
    aiFollow[i]=attack?(landed[i]?(f==428?26:18):((f==428||counter)?12:5)):0;
    battle_log("TIME_RELEASE actor=%d attack=%d dist2=%d",i,attack,(int)dist);
    return;
   }
  }
  if(old<0){
   if(human){if(!edge[i])continue;}
   else{
    BtlActJChr *enemy=BtlChar_Get(target);
    if(aiWindow[i][f==428?3:1]||aiGap||aiAge<65||!Port_Setting("cpu_character_ai",1)||Port_CamTarget(target)!=i)continue;
    int ea=BtlAct_GetCurrent(enemy);
    float d=ct_dist2(i,0);
    if(ct_is_down(ea)||ct_in_hitstun(ea)||!Port_IsEnemy(i,target))continue;
    BtlActJPose *us=BtlChar_GetPos(c),*them=BtlChar_GetPos(enemy);
    float dy=us->pos.y-them->pos.y;
    extern int TimeIncoming(int,float,float,float);
    int shot=TimeIncoming(enemy->objId,us->pos.x,us->pos.y+5.f,us->pos.z);
    int strike=(ea==52||(ea>=68&&ea<=173&&BtlAct_IsAttackId(ea)))&&d<=1600.f&&dy*dy<225.f;
    CtBrain *brain=&sCtB[i];
    int seen=brain->sensed&&brain->tgt==target;
    int punish=seen&&ct_window_open(i)&&(brain->winKind==1||brain->winKind==5);
    int closing=seen&&brain->closing>0.6f&&d<1225.f&&(ea==15||ea==16);
    int opening=(ea==55||(punish&&!ct_idle_act(ea)))&&d<2704.f&&dy*dy<144.f;
    // A close rush can retain its active collision for the entire stop.
    // Let that phase pass instead of freezing a live counter at punch range.
    if(ea==52&&f==428){
     if(d<=1600.f&&dy*dy<144.f){rushEnd[i]=7;rushTarget[i]=target;}
     continue;
    }
    if(ea==52&&d<=400.f)continue;
    if(f==428&&rushEnd[i]&&rushTarget[i]==target&&ct_idle_act(ea)&&d<=625.f&&dy*dy<64.f)opening=1;
    if(shot&&(f==90||d<6400.f))plan=1;
    else if(strike)plan=2;
    else if((ea==174||ea==175)&&d<1600.f&&dy*dy<144.f)plan=5;
    else if(f==428&&opening)plan=3;
    else if(f==428&&closing&&dy*dy<100.f){
     // Track the dash without spending Ki on its moving hurtbox.
     rushTarget[i]=target;
     rushEnd[i]=7;
     continue;
    }
    if(!plan)continue;
   }
  }
  BtlActJGauge*g=BtlMember_GetActiveGauge(c);
  int*k=(int*)((unsigned char*)g+12);
  if(human&&BtlInput_IsHeld(c,0x220d))return;
  if(old<0){
   if(!(human?ct_idle_act(BtlAct_GetCurrent(c)):timeMobile(BtlAct_GetCurrent(c))))continue;
   if(f==428){
    if(sHitTimeSkipCd[i]>0)continue;
    if(sHitCleanHits[i]<6&&!sHitVanishTicks[i]){if(*k<30000)continue;*k-=30000;}
    sHitCleanHits[i]=sHitVanishTicks[i]=0;sHitTimeSkipCd[i]=180;
    tsLeft=30;tsCd[i]=180;
   }else{
    if(*k<(human?10000:20000))continue;
    tsLeft=0;tsCd[i]=300;
   }
   if(!human){
    lineUp[i]=castTried[i]=startedHits[i]=endTap[i]=exitSide[i]=0;landed[i]=retry[i]=0;committed[i]=0;intent[i]=plan;
    BtlActJPose *pos=BtlChar_GetPos(c),*opp=BtlChar_GetPos(BtlChar_Get(target));
    sideStep[i]=(pos->pos.x*opp->pos.z-pos->pos.z*opp->pos.x)>0.f?0x40:0x80;
    battle_log("TIME_PLAN actor=%d goal=%d dist2=%d",i,plan,(int)ct_dist2(i,0));
    if(f==90){
     // Reserve Ki for the approach and counter. Sidestep longer against a rush.
     int budget=*k/600-14;
     flank[i]=plan==1?10:plan==2?(BtlAct_GetCurrent(c)==15?12:21):12;
     if(flank[i]>budget)flank[i]=budget>0?budget:0;
    }
    // Step away from the attack line first. Recheck cost, range and legality before spending.
    if(!specialWait[i]&&ct_dist2(i,0)>225.f&&ct_dist2(i,0)<22500.f){
     int delay=f==90?8:6;
     if(f==90||plan==1||plan==5||ct_dist2(i,0)>=1600.f){
      for(int slot=2;slot<=3;slot++){
       int cost=BtlSuper_GetKiCost(c,slot),action=BtlAct_GetTechniqueAction(c,slot);
       if(cost<=0||*k<cost+(f==90?(delay+10)*600:0)||!BtlAct_CanUseTechnique(c,slot))continue;
       if(action>=0x11b&&action<=0x120)continue;
       lineUp[i]=delay;
       if(f==90)flank[i]=delay;
       break;
      }
     }
    }
    aiCount[i]++;aiTarget[i]=target;aiForm[i]=f;aiGap=240;
    for(int j=3;j>0;j--)aiWindow[i][j]=aiWindow[i][j-1];
    aiWindow[i][0]=1800;
    tsCd[i]=(f==428?240:450)+(aiCount[i]*37+i*11)%76;
    battle_log("TIME_DECISION actor=%d tick=%d cooldown=%d enemy=%d",i,aiAge,tsCd[i],BtlAct_GetCurrent(BtlChar_Get(target)));
   }
   TimeFxReset();tsCeil=*k;tsForm=f;
   fprintf(stderr,"bt3: time stop: actor%d (%s) ki %d, %d fighters\n",i,f==428?"Hit":"Guldo",*k,n);
  }
  if(f!=tsForm||(f==428&&tsLeft<=0))return;
  if(f==90){
   if((human&&!tsHeld[i])||*k<=0||tsCeil<=0)return;
   if(*k>tsCeil)*k=tsCeil;
   *k=*k>600?*k-600:0;tsCeil=*k;
   if(tsCd[i]<300)tsCd[i]=300;
  }
  if(!human&&castTried[i]>0&&!--castTried[i])lineUp[i]=0;
  if(!human&&!castTried[i]){
   int elapsed=f==428?30-tsLeft:tsLeft;
   int left=f==428?tsLeft:*k/600;
   float range=ct_dist2(i,0);
   int act=BtlAct_GetCurrent(c);
   if(f==90&&left<10&&range>225.f)exitSide[i]=1;
   if(lineUp[i]&&elapsed>=lineUp[i]+4)lineUp[i]=0;
   if(!exitSide[i]&&!timeChoose(c,i,f,target,*k,left,range)&&!lineUp[i]){
    if(f==90&&tsLeft>=flank[i]&&range>3600.f&&left>16&&timeMobile(act))
     BtlAct_SetQueue(c,0,52);
    if(committed[i]&&ct_idle_act(act)&&elapsed>=committed[i]+5){
     if(f==90&&landed[i]-startedHits[i]>=3)flank[i]=tsLeft+8;
     committed[i]=0;
    }
    if(!committed[i]&&ct_idle_act(act)&&range<=225.f&&left>=4&&(f==428||tsLeft>=flank[i])){
     committed[i]=elapsed+1;startedHits[i]=landed[i];endTap[i]=0;
     BtlAct_SetQueue(c,0,68);
     ct_press_after(i,8u,4,3);
     battle_log("TIME_STRIKE actor=%d elapsed=%d dist2=%d",i,elapsed,(int)range);
    }
   }
  }
  tsOwner=i;if(f==428)tsLeft--;else tsLeft++;
  if(old<0){
      Vec4 pt;BtlCharApi_GetNodePos(c->objId,3,&pt);
   int views=Battle_IsSplitScreen()&&!BtlScene_IsSingleView()?2:1;
   for(int view=0;view<views;view++)ScrWarp_Spawn(view,&pt,.27f,5.f,35.f,f==428?12.f:8.f,.08f);
   battle_log("TIME_START human=%d actor=%d count=%d target=%d",human,i,n,target);
  }
  BtlActJPose *o=BtlChar_GetPos(c),*v=BtlChar_GetPos(BtlChar_Get(target));battle_log("TIME actor=%d form=%d left=%d act=%d ki=%d x=%d z=%d vx=%d vz=%d",i,f,tsLeft,BtlAct_GetCurrent(c),*k,(int)(1000*o->pos.x),(int)(1000*o->pos.z),(int)(1000*v->pos.x),(int)(1000*v->pos.z));
  return;
 }
}

int TimeWorld(void){return !castCamera&&tsOwner>=0 && BtlSeq_GetState()==3;}

extern void TimeTint(int,int,int);
void TimeCastTesting(int on){testingContact=on;}
int TimeCastOwner(void){
 if(!tsCast||tsOwner<0||tsOwner>=BtlChar_GetCount())return -1;
 return BtlChar_Get(tsOwner)->objId;
}
void TimeSpecialEnd(int target){
 int i=tsOwner;
 if(i<0||i>=TS_N)return;
 battle_log("TIME_SPECIAL_END actor=%d target=%d",i,target);
 tsCast=castCamera=0;tsOwner=-1;tsLeft=0;aiFollow[i]=aiWatch[i]=0;TimeFxReset();
}
void TimePaint(void){
 if(TimeWorld())TimeTint(tsForm,(tsForm==428?30-tsLeft:tsLeft),tsCeil);
}

int TimeCpuStep(int i){
 if(tsCast||(unsigned)i>=TS_N||(tsOwner!=i&&!aiFollow[i])||Port_TargetHuman(i)||BtlSeq_GetState()!=3)return 0;
 if(TimeWorld()&&tsOwner==i){
  float d=ct_dist2(i,0);
  int side=sideStep[i];
  if(castTried[i])return 0x100;
  if(lineUp[i])return (tsForm==428?30-tsLeft:tsLeft)<=lineUp[i]?side:0x100;
  if(exitSide[i])return side|0x20;
  if(committed[i]){
   int hits=landed[i]-startedHits[i];
   int age=(tsForm==428?30-tsLeft:tsLeft)-committed[i];
   if(hits>=(tsForm==428?4:3)&&!endTap[i]&&d<=400.f){
    endTap[i]=1;battle_log("TIME_FINISH actor=%d hits=%d",i,hits);return 4;
   }
   return (age%4==1||age%4==2)?8:0x100;
  }
  if((tsForm==90&&tsLeft<=flank[i])||(intent[i]==1&&tsForm==428&&tsLeft>25))return side;
  return d>225.f?0x10:0x100;
 }
 if(tsOwner<0&&aiFollow[i]&&Port_CamTarget(i)==aiTarget[i]){
  float d=ct_dist2(i,0);
  if(aiForm[i]==90&&!landed[i]&&committed[i]==0)return aiFollow[i]==5?0x100:4;
  if(d>1024.f)return 0;
  if(d>400.f)return 0x10;
  return (aiFollow[i]%4)<2?0x100:8;
 }
 return 0;
}

int TimeContact(void){
 if(!TimeWorld())return 0;
 extern void BtlBodyHit_Update(void),BtlHit_BeginFrame(void*),BtlHit_TestHit(void*),BtlHit_ApplyHit(void*),BtlColl_UpdateFrozen(void*);
 int i=tsOwner,enemy=Port_CamTarget(i);
 if(enemy<0||enemy>=BtlChar_GetCount())return 1;
 BtlActJChr *c=BtlChar_Get(i);
 BtlActJGauge *g=BtlMember_GetActiveGauge(BtlChar_Get(enemy));
 int hp=g->health;
 int special=tsCast||BtlAct_IsTechniqueId(BtlAct_GetCurrent(c));
 if(special&&!tsCast){tsCast=1;battle_log("TIME_CAST actor=%d act=%d",i,BtlAct_GetCurrent(c));}
 int oldHP[TS_N];
 for(int k=0;k<BtlChar_GetCount();k++)oldHP[k]=BtlMember_GetActiveGauge(BtlChar_Get(k))->health;
 testingContact=1;
 BtlBodyHit_Update();
 BtlHit_BeginFrame(c);
 BtlColl_UpdateFrozen(c);
 BtlHit_TestHit(c);
 // HitStatus.target, resolved by the native guard/dodge and collision passes.
 int actual=ct_read(c,0xF40);
 BtlHit_ApplyHit(c);
 testingContact=0;
 if(actual>=0&&actual<BtlChar_GetCount()&&Port_IsEnemy(i,actual)){
  enemy=actual;g=BtlMember_GetActiveGauge(BtlChar_Get(enemy));hp=oldHP[enemy];
 }
 if(tsOwner==i&&special&&(actual>=0||hp>g->health)){
  TimeSpecialEnd(actual);
  return 1;
 }
 if(hp>g->health&&!Port_TargetHuman(i))landed[i]++;
 if(hp!=g->health)battle_log("TIME_CONTACT actor=%d damage=%d left=%d",i,hp-g->health,tsLeft);
 return 1;
}
/* The button, said once in a fight where a player has one of them. */
static void ts_tip(void){static int said;int i,age=BtlAiMgr_GetFrame();extern void Port_UiNotice(const char*);
 if(age<30){said=0;return;}
 if(said||BtlSeq_GetState()!=3||!Port_Setting("time_stop",1)||Port_NetActive()||BattleReplay_IsActive())return;
 for(i=0;i<BtlChar_GetCount()&&i<TS_N;i++){BtlActJChr*c=BtlChar_Get(i);int f=c?BtlMember_GetActive(c)->chara:-1;
  if((f!=90&&f!=428)||!Port_TargetHuman(i))continue;
  said=1;Port_UiNotice(Port_Setting("mod_language",1)==1?(f==428?"Hit: L3 detiene el tiempo un segundo (30.000 de ki)":"Guldo: mantén L3 para detener el tiempo (gasta ki)")
   :(f==428?"Hit: L3 stops time for a second (30,000 ki)":"Guldo: hold L3 to stop time (drains ki)"));return;}
}
