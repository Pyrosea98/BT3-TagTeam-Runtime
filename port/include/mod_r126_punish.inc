/* Round 126 (design and pure code: Neon, ai_r126.h): punishes that arrive in time.
   Before, every window ended in the generic attack whatever its length or the distance, and the result was read a
   fixed 30 ticks later. Now: the action is picked by what fits in the window after the reaction, checked again as it
   is carried out, and judged at its own time (own hit, an ally's, blocked, evaded, out of range, late, interrupted).
   What was learnt is kept per fighter type, window and action (bt3_cpu_r126.txt). Setting cpu_punish_r126 (1), CPU
   steps 2..5. In the auto battles it is measured against the old way in paired fights, one figure per pair (the two
   sides of a fight mirror each other: counting both would double the evidence), and dropped if it is not better. */
static int sR126On[CT_N],sR126Win[CT_N],sR126El[CT_N],sR126Own[CT_N],sR126Ally[CT_N],sR126Last[CT_N],sR126Tgt[CT_N],sR126Run[CT_N],sR126Force[CT_N],sR126Said[CT_N],sR126Ch[CT_N],sR126Act[CT_N],sR126Est[CT_N];
static AiR126PunishOut sR126Plan[CT_N];
static AiR126PunishLearn sR126Ln[4];
static int sR126Tal[AI_R126_WIN_SLOTS][AI_R126_LEARN_ACTS][10]; /* [0] tries, [1..9] results (8, 9 since round 128) */
static int sR128St[CT_N],sR128Rec[CT_N],sR128Own0[CT_N]; /* round 128: its attack began, the tick the rival acted again, the action it was in */
static int sR126Hist[AI_R126_LEARN_ACTS][12];                  /* ticks to the first own hit, by 4 */
static int sR143Ev[CT_N]; /* round 143: punishes the rival dodged, one off for each that lands */
static int sR126Util,sR126Cancel,sR126Loaded,sR126Verdict,sR126Flip;
static AiR126Sprt sR126Ab;
static int sR126PairHave[CT_N],sR126PairOn[CT_N],sR126PairSc[CT_N],sR126PairOk[CT_N],sR126Meas[CT_N];
static const char *const kR126Act[AI_R126_ACT_COUNT]={"none","quick hit","short combo","long combo","smash","grab","ki blast","technique","dash and hit","approach","ki charge"};
static int ct_r126_arch(int i){CtBrain *s=&sCtB[i];return Port_ActorIsGiant(i)?3:(s->trait&CT_TR_ZONER)?2:(s->trait&CT_TR_RELENTLESS)?0:1;}
static int ct_r126_ok(int i){return i>=0&&i<CT_N&&sR126On[i]&&ct_r110_lv(i)>1&&Port_Setting("cpu_punish_r126",1);}
static void ct_r126_fighter_reset(int i){if(i<0||i>=CT_N)return;sR126Run[i]=sR126Force[i]=sR126Said[i]=0;sR143Ev[i]=0;ai_r126_zero(&sR126Plan[i],(int)sizeof(sR126Plan[i]));}
static void ct_r126_fill(int i,BtlActJChr *c,int rem,AiR126PunishIn *in){CtBrain *s=&sCtB[i];BtlActJGauge *g=BtlMember_GetActiveGauge(c);int k,ap=(int)(s->closing*256.0f);
 ai_r126_zero(in,(int)sizeof(*in));in->enabled=1;in->win_kind=s->winKind;in->rem_ticks=rem;in->dist_q8=(int)(s->d*256.0f);
 in->approach_speed_q8=ai_r126_clamp(ap,256,1024);in->own_ki=g?ct_read(g,12):0;in->own_ki_max=100000;
 for(k=2;k<4;k++)if(BtlAct_CanUseTechnique(c,k)){int a=BtlAct_GetTechniqueAction(c,k),kc=BtlSuper_GetKiCost(c,k);
  if(kc<=0||Port_TechBanned(i,a)||(a>=0x11B&&a<=0x120&&s->d>18.0f))continue;if(!in->tech_cost||kc<in->tech_cost)in->tech_cost=kc;}
 in->own_hp_pct=s->hpPct;in->rival_hp_pct=s->eHpPct;in->rival_guarding=ct_is_guard_act((uint16_t)s->eAct)?1:0;in->rival_back=s->backSeen?1:0;
 in->rival_in_air=(s->eAct==0xD5||s->eAct==0xD6||s->eAct==0xDF)?1:0;in->rival_on_ground=(ct_is_down(s->eAct)&&!(s->eAct>=0xE1&&s->eAct<=0xE5))?1:0; /* getting up: standing by the time it lands */
 in->step=ct_r110_lv(i);in->arch=ct_r126_arch(i);
 in->no_grab=Port_Setting("cpu_punish_r167",1)&&ct_r167_on(i)&&!in->rival_guarding&&s->eAct!=0x37;} /* Round 167: 99 grabs, 9 landed */
/* Round 143 (392 punishes logged: 64 dodged, the first cause of failure, nearly all begun with 0 to 2 ticks to spare):
   a rival that has just dodged one is given only those with more time to spare, 2 ticks a dodge, up to 6; one that
   lands takes a step back. Setting cpu_punish_margin (1). */
static int ct_r143_evaded(int i){int n=sR143Ev[i];return Port_Setting("cpu_punish_margin",1)&&ct_r143_on(i)?(n>3?6:n*2):0;}
/* A window opened: 1 = a punish is on its way. */
static int ct_r126_sched(int i,BtlActJChr *c,BtlActJMember *m){CtBrain *s=&sCtB[i];AiR126PunishIn in;AiR126PunishOut out;int miss=0,delay,roll,now=ct_now(),k=s->winNew,w;
 if(m->chara==277)return 0; /* Raichi never attacks */
 delay=ct_reaction_delay(i,&miss);delay=ct_r110_delay(i,k==3?AI_R110_REACT_RUSH_HSM:AI_R110_REACT_Z_COUNTER,delay,&miss);if(k==2&&delay<12)delay=12;
 if(miss){s->punishCd=now+ct_jit(i,0x9A2u,20);return 0;}
 ct_r126_fill(i,c,s->winClose-now-delay-ct_r143_evaded(i),&in);
 roll=ct_rand(i,0x1261u+(unsigned)k,100);if(s->trait&CT_TR_COUNTER)roll-=12;if(ct_r110_lv(i)>=3&&s->hpPct<50)roll-=5;if(ct_md(i)||(r135_mech(m->chara)==425&&Port_ActorEgo(i)>=80))roll=0;
 ai_r126_punish_pick(&in,&sR126Ln[in.arch],roll,&out);sR126Force[i]=0;
 /* A foe charging ki, guard-crashed or dropped out of its form: a technique (about 46 ticks to fire in the logs, longer
    than most windows) stays an option, as before, at odds that follow how it has been landing. */
 if((k==4||k==5||k==6)&&ct_band(i)>=2&&in.tech_cost>0&&in.own_ki>=30000&&Port_Setting("cpu_expert_punish",1)){
  w=ai_r126_learn_get_q8(&sR126Ln[in.arch],k,AI_R126_ACT_TECH);
  if(ct_chance(i,0x9A5u+(unsigned)k,(ct_md(i)?90:ct_band(i)>=3?65:35)*w/256)){out.act=AI_R126_ACT_TECH;out.est_impact_ticks=ai_r126_est_impact_ticks(&in,AI_R126_ACT_TECH);
   if(out.est_impact_ticks<0)out.est_impact_ticks=AI_R126_ACT_TBL[AI_R126_ACT_TECH].startup_ticks;sR126Force[i]=1;}}
 if(out.act==AI_R126_ACT_NONE){s->punishCd=now+ct_jit(i,0x9A2u,10);return 0;}
 sR126Plan[i]=out;s->reactKind=3;s->reactDue=now+delay;return 1;}
static int ct_r126_do(int i,BtlActJChr *c,int act,int confirm){CtBrain *s=&sCtB[i];BtlActJGauge *g=BtlMember_GetActiveGauge(c);int ki=g?ct_read(g,12):0;
 if(act!=AI_R126_ACT_KI_BLAST&&act!=AI_R126_ACT_TECH&&act!=AI_R126_ACT_UTIL_CHARGE&&!ct_r28_may_melee(i))return 0; /* Round 28: attack tokens */
 switch(act){
 case AI_R126_ACT_FAST_HIT:if(!ct_press(i,CT_BTN_RUSH,3))return 0;ct_note(i,0x70);return 1;
 case AI_R126_ACT_SHORT_COMBO:if(!ct_press(i,CT_BTN_RUSH,confirm?4:6))return 0;ct_note(i,0x70);return 1;
 case AI_R126_ACT_LONG_COMBO:if(Port_Setting("cpu_expert_combos",1)&&ct_combo_pick(c,i,ki))return 1; /* hit-confirmed route */
  if(!ct_press(i,CT_BTN_RUSH,6))return 0;ct_note(i,0x70);return 1;
 case AI_R126_ACT_SMASH:return ct_hold(i,CT_BTN_RUSH,7,9,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT);
 case AI_R126_ACT_GRAB:return sCpuGrabBackoff[i]<=0&&ct_queue(c,i,0xB5);
 case AI_R126_ACT_KI_BLAST:if(!ct_press(i,CT_BTN_BLAST,4))return 0;ct_note(i,0x105);return 1;
 case AI_R126_ACT_TECH:return ct_super(c,i,BtlChar_TestFlag(c,6)?1:0);
 case AI_R126_ACT_DASH_HIT:if(!ct_queue(c,i,0x34))return 0;ct_press_after(i,CT_BTN_RUSH,4,8);return 1;
 case AI_R126_ACT_UTIL_APPROACH:return ki>=CT_KI_RESERVE&&ct_queue(c,i,0x34);
 case AI_R126_ACT_UTIL_CHARGE:return ct_charge_safe(i)&&ct_charge(c,i,12,30,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0);
 default:return 0;}}
static void ct_r126_begin(int i,int act,int est){CtBrain *s=&sCtB[i];BtlActJChr *en=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
 if(!eg||act<=0||act>=AI_R126_LEARN_ACTS)return;
 sR126Act[i]=act;sR126Est[i]=est;sR126Win[i]=s->winKind;sR126El[i]=sR126Own[i]=sR126Ally[i]=0;sR126Last[i]=eg->health;sR126Ch[i]=s->eChara;sR126Tgt[i]=s->tgt;sR126Run[i]=1;sR128St[i]=sR128Rec[i]=0;sR128Own0[i]=BtlAct_GetCurrent(BtlChar_Get(i));}
static int ct_punish_char(BtlActJChr *c,int i,BtlActJGauge *g,BtlActJMember *m,int kind);
/* The reaction is due (window kind already checked open and the fighter idle). */
static void ct_r126_exec(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){CtBrain *s=&sCtB[i];AiR126PunishIn in;AiR126PunishOut next,plan=sR126Plan[i];AiR126RecheckRes rr;int now=ct_now(),atk;
 ct_r126_fill(i,c,s->winClose-now-ct_r143_evaded(i),&in);atk=ct_melee_act(s->eAct)||(BtlAct_IsTechniqueId(s->eAct)&&s->winKind!=AI_R118_PW_CHARGE);
 /* Round 167: he is already dodging: the next blow is thrown away (382 of 2,459 long combos were dodged) */
 if(Port_Setting("cpu_punish_r167",1)&&ct_r167_on(i)&&ct_is_evasive(s->eAct)){sR126Cancel++;s->punishCd=now+ct_jit(i,0x9A3u,15);return;}
 if(!atk&&ct_punish_char(c,i,g,m,s->winKind)){ct_r126_begin(i,AI_R126_ACT_TECH,AI_R126_ACT_TBL[AI_R126_ACT_TECH].startup_ticks);s->punishCd=now+ct_jit(i,0x9A3u,45);return;}
 if(sR126Force[i]&&!atk){next=plan;rr=AI_R126_RECHECK_KEEP;}
 else rr=ai_r126_punish_recheck(&plan,&in,&sR126Ln[in.arch],0,atk,0,&next);
 if(rr==AI_R126_RECHECK_CANCEL){sR126Cancel++;s->punishCd=now+ct_jit(i,0x9A3u,15);return;}
 if(!ct_r126_do(i,c,next.act,next.confirm)){ /* refused (no technique fits, repeated too much): what else arrives */
  if(next.act!=AI_R126_ACT_TECH){in.approach_speed_q8=0;next.act=AI_R126_ACT_FAST_HIT;next.confirm=0;next.est_impact_ticks=ai_r126_est_impact_ticks(&in,next.act);
   if(next.est_impact_ticks<0||!ct_r126_do(i,c,next.act,0)){s->punishCd=now+ct_jit(i,0x9A3u,15);return;}}
  else{in.tech_cost=0;ai_r126_punish_pick(&in,&sR126Ln[in.arch],0,&next);if(next.act==AI_R126_ACT_NONE||!ct_r126_do(i,c,next.act,next.confirm)){s->punishCd=now+ct_jit(i,0x9A3u,15);return;}}}
 if(next.act<AI_R126_LEARN_ACTS){ct_r126_begin(i,next.act,next.est_impact_ticks);
  if(sR126Said[i]++<4)fprintf(stderr,"bt3: cpu punish_r126: actor%d window%d d=%d left=%d: %s, due in %d\n",i,s->winKind,(int)s->d,in.rem_ticks,kR126Act[next.act],next.est_impact_ticks);}
 else sR126Util++;
 s->punishCd=now+ct_jit(i,0x9A3u,next.act<AI_R126_LEARN_ACTS?45:20);}
/* Every tick: the running punish is judged. */
static void ct_r126_tick(int i,BtlActJChr *c){AiR126EvalIn ev;AiR126EvalRes r;BtlActJChr *en;BtlActJGauge *eg;int t,act,ea,own,est,mx,drop,who,ok,w;
 if(i<0||i>=CT_N||!sR126Run[i])return;t=sR126Tgt[i];en=(t>=0&&t<BtlChar_GetCount())?BtlChar_Get(t):0;eg=en?BtlMember_GetActiveGauge(en):0;if(!eg||!BtlMember_GetActive(en)||BtlMember_GetActive(en)->chara!=sR126Ch[i]){sR126Run[i]=0;return;} /* swapped or transformed: no verdict */
 act=sR126Act[i];est=sR126Est[i];own=BtlAct_GetCurrent(c);ea=BtlAct_GetCurrent(en);mx=ct_read(eg,4);
 drop=sR126Last[i]-eg->health;sR126Last[i]=eg->health;
 if(drop>0){who=Port_R111LastHitBy(t,ct_now());if(who==i)sR126Own[i]=1;else if(who>=0)sR126Ally[i]=1;else if((long long)drop*400>=mx)sR126Own[i]=1;} /* unseen by the hook (beams): from 0.25 % up, so a form's own drain does not count */
 if(!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c))sR126El[i]++; /* a cinematic does not use up the time */
 if(ct_melee_act(own)||own==0x44||BtlAct_IsAttackId(own)||BtlAct_IsTechniqueId(own)||(act==AI_R126_ACT_DASH_HIT&&(own==0x34||ct_flying(own)))
   ||(act==AI_R126_ACT_KI_BLAST&&own!=sR128Own0[i]&&own>15&&!ct_in_hitstun(own)))sR128St[i]=1;
 if(!sR128Rec[i]&&sR126El[i]>1&&(ct_is_guard_act((uint16_t)ea)||ct_is_evasive(ea)||ct_melee_act(ea)))sR128Rec[i]=sR126El[i];
 ai_r126_zero(&ev,(int)sizeof(ev));ev.act=act;ev.est_impact_ticks=est;ev.elapsed_ticks=sR126El[i];ev.dist_q8=(int)(sCtB[i].d*256.0f);ev.self_actor=i;
 ev.rival_hp_lost=sR126Own[i]||sR126Ally[i];ev.last_attacker_actor=sR126Own[i]?i:-1;ev.self_hitstun=ct_in_hitstun(own)?1:0;
 ev.rival_blocked=act!=AI_R126_ACT_GRAB&&sR126El[i]>=est+6&&ct_is_guard_act((uint16_t)ea); /* Round 167: a guard does not stop a grab: 57 of 99 were written down as blocked */ev.rival_evaded=sR126El[i]*2>=est&&ct_is_evasive(ea);
 r=ai_r126_punish_eval(&ev);
 if(r==AI_R126_EVAL_PENDING&&act==AI_R126_ACT_TECH&&sR126El[i]>=45)r=AI_R126_EVAL_LATE; /* round 128: no technique landed after tick 35 of its own time */
 if(r==AI_R126_EVAL_PENDING)return;
 if(r==AI_R126_EVAL_LATE||r==AI_R126_EVAL_OUT_OF_RANGE){ /* round 128: why */
  AiR128Miss k=ai_r128_miss_kind(sR128St[i],sR128Rec[i],est);
  if(k==AI_R128_MISS_NO_START){r=AI_R126_EVAL_NO_START;fprintf(stderr,"bt3: cpu punish_nostart: actor%d act=%d was in 0x%X, is in 0x%X, queued 0x%X, d=%d\n",i,act,sR128Own0[i],own,BtlAct_GetQueued(c),(int)sCtB[i].d);}
  else if(r==AI_R126_EVAL_LATE&&k==AI_R128_MISS_WHIFF)r=AI_R126_EVAL_WHIFF;}
 sR126Run[i]=0;w=ai_r126_clamp(sR126Win[i],0,AI_R126_WIN_SLOTS-1);ok=r==AI_R126_EVAL_OWN_HIT;
 ai_r126_learn_update(&sR126Ln[ct_r126_arch(i)],w,act,r);sR126Tal[w][act][0]++;sR126Tal[w][act][(int)r]++;
 if(ok){if(sR143Ev[i])sR143Ev[i]--;}else if(r==AI_R126_EVAL_EVADED&&sR143Ev[i]<3)sR143Ev[i]++; /* Round 143 */
 if(ok){sR126Hist[act][ai_r126_clamp(sR126El[i]/4,0,11)]++;}
 sR111A[i][11]++;if(ok)sR111A[i][12]++;if(w==8){sR111A[i][26]++;if(ok)sR111A[i][27]++;}if(w>=9&&w<=13){sR111A[i][28]++;if(ok)sR111A[i][29]++;}
 ai_r110_on_obstruct_result(&sR110L[i],ok);
 fprintf(stderr,"bt3: cpu punish_eval actor=%d step=%d win=%d act=%d res=%d est=%d elap=%d\n",i,ct_r110_lv(i),w,act,(int)r,est,sR126El[i]);}
