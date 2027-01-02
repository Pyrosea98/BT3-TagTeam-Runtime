/* Round 133: the tactics of the mod "Ultimate AI" for Sparking! ZERO, told in BT3's own moves. The ideas are that
   mod's author's; the code is ours (rules by Neon: ai_r133_*.h; odds, reach and three feints by Gemini).
   Five blocks, each with its switch (bt3_settings.txt, 1 on, 0 off), all under cpu_r133:
     cpu_r133_punish     what the timed punishes (round 126) leave: a far technique, a ki volley, an opening out of reach
     cpu_r133_defense    charged smashes, a long beam while guarding, guard or vanish by ki, a limit to vanish wars
     cpu_r133_feints     fourteen tricks of two or three steps, dropped the moment the rival answers
     cpu_r133_finish     finishing, MAX POWER, a plan when the rival is down, stocks and ki spent with a head
     cpu_r133_tag        when to hand over to a partner, stocks kept for a fusion
   A rule is drawn once per thing seen (after the human delay) or about every 0.7 s in neutral, never each tick.
   Learning (cpu_r133_learn): each rule's odds move up to 10 points either way by situation and by character. What a
   rule gave in 2.5 s is compared with the times it was drawn and its own odds said no: a control group for free.
   bt3_cpu_tactics_r133.txt. A copy of the trainer writes its diary instead ("z" lines) and takes the table of all the copies with each order.
   Exam (cpu_r133_exam 1..6: a block or all against the CPU without them, 7 in turns): paired auto battles.
   Off online and in replays, as everything here (ct_gate, ct_brain_tick). */
#include "ai_r133_tactics.h"
#include "ai_r133_resource.h"
#include "ai_r133_knockdown.h"
#include "ai_r133_context.h"
#include "ai_r133_trial.h"
extern s32 Port_ActorBackTurnedTo(s32,s32);
#define CT_R133_KD0 AI_R133_CTX_RULES /* tallies: the nine plans for a rival who is down come after the rules */
#define CT_R133_TALLY (AI_R133_CTX_RULES+AI_R133_KD_OPTS)
typedef struct{int at,rule,done,dealt,taken;AiR133CtxKey key;}CtR133Try;
static AiR133TacState sR133T[CT_N];static AiR133ResState sR133R[CT_N];static AiR133KdState sR133K[CT_N];
static AiR133CtxModel sR133M;static AiR133CtxCell sR133Ctl[AI_R133_CTX_RULES][4]; /* what is learnt; the control group, per rule and kind of fighter */
static CtR133Try sR133Try[CT_N][4];
static int sR133Mask[CT_N],sR133Prev[CT_N],sR133Due[CT_N],sR133Late[CT_N],sR133Next[CT_N],sR133Grab[CT_N],sR133La[CT_N],sR133Down[CT_N],sR133DownAt[CT_N],sR133KdDue[CT_N],sR133Step[CT_N],sR133Done[CT_N],sR133EHp[CT_N],sR133EvAt[CT_N],sR133Said[CT_N],sR133Save[CT_N],sR133Mode[CT_N],sR133Tick[CT_N];
static signed char sR133Streak[CT_N][AI_R133_RULE_COUNT];
static int sR133Tal[CT_R133_TALLY][3],sR133Ground=36,sR133Loaded,sR133Dirty; /* used, gave more than it cost, sum */
static unsigned short sR133Hist[CT_N][320];
static AiR133Trial sR133Tr;static int sR133Pair,sR133Blk,sR133PSc[CT_N],sR133PVar[CT_N],sR133POk[CT_N],sR133POn[CT_N],sR133Meas[CT_N];
static const char *const kR133Blk[5]={"punish","defense","feints","finish","tag"};
static const char *const kR133Rule[AI_R133_RULE_COUNT]={"P1","P1","P1","P1","P1","P2","P2","P2","P3","P3","P4","P5","P5","P5","P5","D1","D2","D3","D3","D3","D3","D4","D4","F1","F2","F3","F4","F5","F6","F7","F8","F9","F10","F11","R1","R1","R1","R6","R6","T1","T2","T3","T4","T5","F12","F13","F14"};
static const char *const kR133Kd[AI_R133_KD_OPTS]={"behind him","smash","technique","MAX POWER","ki charge","boost","his back","wait","tag"};
static void ct_r133_note(int who,int act){if(who>=0&&who<CT_N&&act>0&&act<320&&sR133Hist[who][act]<60000)sR133Hist[who][act]++;}
static int ct_r133_settings(void){static const char *const n[5]={"cpu_r133_punish","cpu_r133_defense","cpu_r133_feints","cpu_r133_finish","cpu_r133_tag"};int k,m=0;
 /* The exam (3160 pairs of fights, over 520 a block, per mille of health): punish -15 +-8 loses, tag -8 +-8 with no variety: off.
    defense +4 +-8, feints 0 +-8, finish -6 +-9: no clear difference either way, on for the variety they bring. */
 static const int on[5]={0,1,1,1,0};
 if(!Port_Setting("cpu_r133",1))return 0;for(k=0;k<5;k++)if(Port_Setting(n[k],on[k]))m|=1<<k;return m;}
static int ct_r133_on(int i,int blk){return i>=0&&i<CT_N&&(sR133Mask[i]>>blk&1);}

/* ---- the file: r = rule, bin, mean, tries; k = character, rule, mean, tries; g = control group; t = tally ---- */
static void ct_r133_load(void){FILE *f;char tag[16];int ver=0,v[4];if(sR133Loaded)return;sR133Loaded=1;
 f=fopen("bt3_cpu_tactics_r133.txt","r");if(!f)return;
 if(fscanf(f," BT3_R133 v%d",&ver)==1&&ver==1)while((ai_skip_hash_lines(f),fscanf(f," %15s",tag))==1){AiR133CtxCell *c=0;
  if(fscanf(f,"%d %d %d %d",&v[0],&v[1],&v[2],&v[3])!=4)break;
  if(v[0]<0||v[1]<0)continue;
  if(tag[0]=='t'){int q;if(fscanf(f,"%d",&q)!=1)break;(void)q;if(v[0]<CT_R133_TALLY){sR133Tal[v[0]][0]=v[1];sR133Tal[v[0]][1]=v[2];sR133Tal[v[0]][2]=v[3];}continue;}
  if(tag[0]=='r'&&v[0]<AI_R133_CTX_RULES&&v[1]<AI_R133_CTX_FEATS)c=&sR133M.feat[v[0]][v[1]];
  else if(tag[0]=='k'&&v[0]<AI_R133_CTX_CHARAS&&v[1]<AI_R133_CTX_RULES)c=&sR133M.chara[v[0]][v[1]];
  else if(tag[0]=='g'&&v[0]<AI_R133_CTX_RULES&&v[1]<4)c=&sR133Ctl[v[0]][v[1]];
  if(c&&v[3]>0){c->m16=(int16_t)ai_r133_ctx_clamp(v[2],-5120,5120);c->n=(uint16_t)ai_r133_ctx_clamp(v[3],0,60000);}}
 fclose(f);}
static void ct_r133_save(void){FILE *f;int a,b;if(!sR133Dirty||ct_l132_worker())return;sR133Dirty=0;f=fopen("bt3_cpu_tactics_r133.txt.tmp","w");if(!f)return;
 fprintf(f,"BT3_R133 v1\n# Round 133. r: rule, situation, difference with not using it (x16), tries. k: character, rule, the same on top. g: rule, kind of fighter, the control group. t: rule, used, came out ahead, sum\n");
 for(a=0;a<AI_R133_CTX_RULES;a++)for(b=0;b<AI_R133_CTX_FEATS;b++)if(sR133M.feat[a][b].n)fprintf(f,"r %d %d %d %d\n",a,b,(int)sR133M.feat[a][b].m16,(int)sR133M.feat[a][b].n);
 for(a=0;a<AI_R133_CTX_CHARAS;a++)for(b=0;b<AI_R133_CTX_RULES;b++)if(sR133M.chara[a][b].n)fprintf(f,"k %d %d %d %d\n",a,b,(int)sR133M.chara[a][b].m16,(int)sR133M.chara[a][b].n);
 for(a=0;a<AI_R133_CTX_RULES;a++)for(b=0;b<4;b++)if(sR133Ctl[a][b].n)fprintf(f,"g %d %d %d %d\n",a,b,(int)sR133Ctl[a][b].m16,(int)sR133Ctl[a][b].n);
 for(a=0;a<CT_R133_TALLY;a++)if(sR133Tal[a][0])fprintf(f,"t %d %d %d %d 0\n",a,sR133Tal[a][0],sR133Tal[a][1],sR133Tal[a][2]);
 if(fclose(f)==0){remove("bt3_cpu_tactics_r133.txt");rename("bt3_cpu_tactics_r133.txt.tmp","bt3_cpu_tactics_r133.txt");}}

/* ---- the situation ---- */
static int ct_r133_heavy(int a){return a>=0x47&&a<=0x57;} /* charged and full smashes, also out of a dash */
static int ct_r133_kiact(int a){return a==0x95||(a>=0xAD&&a<=0xB3);}
static int ct_r133_grounded(int a){return a==0xD8||(a>=0xDA&&a<=0xDE);}
static int ct_r133_wall(int i){BtlActJChr *c=(i>=0&&i<BtlChar_GetCount())?BtlChar_Get(i):0;return c&&BtlChar_TestFlag(c,0xBA)!=0;} /* the stage between the two heads */
static int ct_r133_boost_slot(BtlActJChr *c,int i){int k,cl;for(k=0;k<2;k++){if(BtlSkill_GetId(c,k)<=0||!ct_due(sCtB[i].b1SlotCd[k])||!ct_skill_ok(c,i,k))continue;cl=ct_b1_class(c,k);if(cl==3||cl==5)return k;}return -1;}
/* The partner in reserve with most health left (-1: none, or no switch now). */
static int ct_r133_ally(BtlActJChr *c,int *pct){int n,cnt,best=-1;BtlActJMember *am=BtlMember_GetActive(c);*pct=0;
 if(!Port_Setting("cpu_smart_tag",1)||!BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F)))return -1;
 cnt=ct_read(c,0x998);
 for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int mx,p;
  if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;mx=ct_read(tg,4);if(mx<=0)continue;p=(int)((long long)tg->health*100/mx);if(p>*pct){*pct=p;best=n;}}
 return best;}
static uint32_t ct_r133_rival(int i,BtlActJChr *en){CtBrain *s=&sCtB[i];int a=s->eAct,now=ct_now(),k;uint32_t f=0;
 if(s->winKind==1&&ct_window_open(i))f|=AI_R133_RS_SPEC_END;
 if(a==0x37)f|=AI_R133_RS_CHARGING;
 for(k=0;k<2;k++)if(BtlSkill_GetId(en,k)>0&&BtlAct_GetSkillAction(en,k)==a){int cl=ct_b1_class(en,k);if(cl==2||cl==3||cl==5)f|=AI_R133_RS_BUFFING;}
 if(sR133Grab[i]&&now-sR133Grab[i]<=15)f|=AI_R133_RS_WHIFF_GRAB;
 if((a>=0xE1&&a<=0xE5)||a==0xD7)f|=AI_R133_RS_RECOVER;
 if(ct_r133_kiact(a))f|=AI_R133_RS_KI_BLAST;
 if(BtlAct_IsTechniqueId(a)){f|=AI_R133_RS_SPEC_ACTIVE;if(!(a>=0x11B&&a<=0x120)&&gPortTarget[s->tgt]==i)f|=AI_R133_RS_ENERGY_IN;}
 if(ct_r133_heavy(a))f|=AI_R133_RS_CHARGE_HVY;else if(ct_melee_act(a)||a==0x44)f|=AI_R133_RS_RAPID_MELEE;
 if(ct_in_hitstun(a)&&!ct_flying(a)){f|=AI_R133_RS_HITSTUN;if(Port_ActorBackTurnedTo(s->tgt,i))f|=AI_R133_RS_HITSTUN_BACK;}
 if(a==0xCE||a==0xD5||a==0xD6||a==0xDF)f|=AI_R133_RS_LAUNCHED;
 if(ct_flying(a))f|=AI_R133_RS_AIR_OR_DOWN; /* (down counts as flying there) */
 if(BtlChar_IsFrozen(en)||ChrCam_IsCutActive(en))f|=AI_R133_RS_SCENE_LOCK;
 if(ct_melee_act(a)||a==0x44||BtlAct_IsTechniqueId(a))f|=AI_R133_RS_ATTACKING;
 else if(s->d>=46.0f&&s->closing<0.5f)f|=AI_R133_RS_NO_DANGER;
 if(ct_is_guard_act((uint16_t)a))f|=AI_R133_RS_FREE|AI_R133_RS_GUARDING;else if(ct_idle_act(a))f|=AI_R133_RS_FREE;
 return f;}
static void ct_r133_in(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJChr *en,AiR133TacIn *in){CtBrain *s=&sCtB[i];int k,p,mates,near,by=0,ki=ct_read(g,12);
 ai_r133_zero(in,(int)sizeof(*in));in->rival_flags=ct_r133_rival(i,en);
 if(ct_free(c,i))in->self_flags|=AI_R133_SS_FREE;
 if(ct_is_guard_act((uint16_t)BtlAct_GetCurrent(c))&&BtlAct_IsTechniqueId(s->eAct))in->self_flags|=AI_R133_SS_GUARD_SPEC;
 if(BtlChar_TestFlag(c,6))in->self_flags|=AI_R133_SS_IN_MAXPOWER;
 if(ct_r133_wall(i))in->self_flags|=AI_R133_SS_WALL_BLOCK;
 if(ct_in_hitstun(BtlAct_GetCurrent(c)))in->self_flags|=AI_R133_SS_HITSTUN;
 if(ct_l129_foes(i,&mates,&near)>=2)for(k=0;k<BtlChar_GetCount()&&k<CT_N;k++)if(k!=i&&k!=s->tgt&&ct_alive_enemy(i,k)&&ct_dist_ab(i,k)<=25.0f)by++;
 if(by)in->self_flags|=AI_R133_SS_MULTI_THREAT;
 if(ki>=20000)in->caps|=AI_R133_CAP_ZBD|AI_R133_CAP_DEFLECT;
 if(ct_r133_boost_slot(c,i)>=0)in->caps|=AI_R133_CAP_BUFF_B1;
 if(ct_r133_ally(c,&p)>=0&&p>=30&&ct_due(s->tagCd)&&sCpuPrideTicks[i]<=0){in->caps|=AI_R133_CAP_TAG_ALLY;if(p>=s->hpPct+10)in->self_flags|=AI_R133_SS_ALLY_HP10;else in->caps&=~AI_R133_CAP_TAG_ALLY;} /* never for one in worse shape */
 if(!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_read(g,20)>=((ct_b1_keep(c)&&s->plan!=3)?200000:100000)&&ct_mp_payable(c,g,i))in->caps|=AI_R133_CAP_MAX_POWER;
 if(!BtlChar_TestFlag(c,6)&&!s->supAt&&(BtlAct_CanUseTechnique(c,2)||BtlAct_CanUseTechnique(c,3)))in->caps|=AI_R133_CAP_BLAST2;
 in->dist_bt3=(int)s->d;in->ki_pct=ki/1000>100?100:ki/1000;in->own_hp_pct=ai_r133_clamp(s->hpPct,0,100);in->rival_hp_pct=ai_r133_clamp(s->eHpPct,0,100);
 in->stock=ct_read(g,20)/100000;in->diff=ct_band(i)+1;in->rival_id=s->tgt;}
static void ct_r133_key(int i,const AiR133TacIn *in,int chara,AiR133CtxKey *k){CtBrain *s=&sCtB[i];uint32_t f=in->rival_flags;int h=0;
 k->arch=ct_l129_arch(i);
 k->rstate=f&(AI_R133_RS_HITSTUN|AI_R133_RS_AIR_OR_DOWN)?4:f&AI_R133_RS_SPEC_ACTIVE?2:f&AI_R133_RS_ATTACKING?1:f&AI_R133_RS_GUARDING?3:f&AI_R133_RS_CHARGING?5:0;
 k->dist_band=in->dist_bt3<=14?0:in->dist_bt3<=45?1:2;k->ki_band=in->ki_pct<25?0:in->ki_pct<65?1:2;k->hp_band=in->own_hp_pct<25?0:in->own_hp_pct<60?1:2;
 if(s->hurtBy[0]+s->hurtBy[1]+s->hurtBy[2]>=4)h=s->hurtBy[0]>=s->hurtBy[1]+s->hurtBy[2]?1:s->hurtBy[1]>=s->hurtBy[0]?2:3; /* what this rival hurts with */
 k->habit=h;k->chara_id=chara;}

/* ---- what came of it ---- */
static void ct_r133_begin(int i,int rule,int done,const AiR133CtxKey *key){int k,old=0;CtR133Try *t;
 for(k=0;k<4;k++){if(!sR133Try[i][k].at){old=k;break;}if(sR133Try[i][k].at<sR133Try[i][old].at)old=k;}
 t=&sR133Try[i][old];t->at=ct_now()>0?ct_now():1;t->rule=rule;t->done=done;t->key=*key;t->dealt=sCtB[i].stDealt;t->taken=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2];}
static void ct_r133_end(int i,CtR133Try *t){int d=sCtB[i].stDealt-t->dealt,k=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2]-t->taken,r;AiR133CtxCell *g;
 t->at=0;if(d<0||k<0)return;r=ai_r133_ctx_clamp(d-k,-320,320);
 if(t->done){sR133Tal[t->rule][0]++;sR133Tal[t->rule][1]+=d>k;sR133Tal[t->rule][2]+=r;sR133Dirty=1;
  if(t->rule<AI_R133_RULE_COUNT){ai_r133_tac_log_result(&sR133T[i],t->rule,d>k,r);if(d>k)sR133Streak[i][t->rule]=0;else if(sR133Streak[i][t->rule]<9)sR133Streak[i][t->rule]++;}}
 if(ct_l132_worker()){FILE *f=fopen("bt3_train_diary.txt","a");
  if(f){fprintf(f,"z %d %d %d %d %d %d %d %d %d %d\n",t->rule,t->done,t->key.arch,t->key.rstate,t->key.dist_band,t->key.ki_band,t->key.hp_band,t->key.habit,t->key.chara_id,r);fclose(f);}}
 if(t->rule>=AI_R133_RULE_COUNT)return;
 g=&sR133Ctl[t->rule][t->key.arch&3];sR133Dirty=1;
 if(!t->done)ai_r133_ctx_cell_add(g,r,AI_R133_CTX_CAP_F);
 else if(g->n>=8)ai_r133_ctx_learn(&sR133M,t->rule,&t->key,r-g->m16/16);} /* without a control group yet there is nothing to compare with */

/* ---- doing it. feint: a step of a trick (short) ---- */
static int ct_r133_do(int i,BtlActJChr *c,int act,int feint){CtBrain *s=&sCtB[i];int ki,k,p;BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g)return 0;ki=ct_read(g,12);
 switch(act){
 case AI_R133_ACT_MELEE:case AI_R133_ACT_CHARGED_MELEE:case AI_R133_ACT_LOW_STRIKE:case AI_R133_ACT_LIFT_STRIKE:case AI_R133_ACT_GRAB:case AI_R133_ACT_CHASE:
  if(!ct_r28_may_melee(i))return 0;break; /* attack turns among allies */
 default:break;}
 switch(act){
 case AI_R133_ACT_ADVANCE:if(s->d>18.0f)return ct_queue(c,i,0x34);if(!ct_queue(c,i,0x1E))return 0;if(!feint)ct_press_after(i,CT_BTN_RUSH,3,5);return 1;
 case AI_R133_ACT_DRAGON_DASH:if(!ct_queue(c,i,0x34))return 0;if(!feint)ct_press_after(i,CT_BTN_RUSH,4,8);return 1;
 case AI_R133_ACT_CHASE:
 case AI_R133_ACT_Z_BURST_DASH:if(ki<CT_KI_RESERVE)return 0;if(ct_queue(c,i,0x33)){ct_press_after(i,CT_BTN_RUSH,3,10);return 1;}
  if(!ct_queue(c,i,0x34))return 0;ct_press_after(i,CT_BTN_RUSH,4,8);return 1;
 case AI_R133_ACT_SIDESTEP:s->sideStep^=1;return ct_queue(c,i,s->sideStep?0x1D:0x1C)||ct_queue(c,i,s->sideStep?0x1C:0x1D);
 case AI_R133_ACT_BACKSTEP:return ct_queue(c,i,0x1B);
 case AI_R133_ACT_VANISH:if(ki<CT_KI_RESERVE)return 0;k=ct_pick_vanish(i);return k>=0&&ct_queue(c,i,k);
 case AI_R133_ACT_ASCEND:return ct_hold(i,0x800u,10,14,CT_HOLD_CANCEL_ON_HIT);
 case AI_R133_ACT_DESCEND:return ct_hold(i,0x1000u,10,14,CT_HOLD_CANCEL_ON_HIT);
 case AI_R133_ACT_GUARD:return ct_guard(c,i,18,36,0);
 case AI_R133_ACT_CHARGE_KI:if(feint)return ct_hold(i,CT_BTN_CHARGE,7,9,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT);
  return ct_charge(c,i,18,40,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0);
 case AI_R133_ACT_KI_BLAST:if(!ct_press(i,CT_BTN_BLAST,feint?2:3))return 0;ct_note(i,0x105);return 1;
 case AI_R133_ACT_CHARGED_KI:if(!ct_hold(i,CT_BTN_BLAST,feint?8:18,feint?10:30,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT))return 0;ct_note(i,0x105);return 1;
 case AI_R133_ACT_MELEE:if(!feint){ct_attack(c,i,s->d*s->d);return 1;}if(!ct_press(i,CT_BTN_RUSH,4))return 0;ct_note(i,0x70);return 1;
 case AI_R133_ACT_LOW_STRIKE:if(!ct_press(i,CT_BTN_RUSH|CT_BTN_DOWN,3))return 0;ct_note(i,0x70);return 1;
 case AI_R133_ACT_LIFT_STRIKE:if(!ct_press(i,CT_BTN_RUSH|CT_BTN_UP,3))return 0;ct_note(i,0x70);return 1;
 case AI_R133_ACT_CHARGED_MELEE:if(!ct_hold(i,CT_BTN_RUSH,feint?5:7,feint?5:9,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT))return 0;ct_note(i,0x47);return 1;
 case AI_R133_ACT_GRAB:return s->d<=12.0f&&sCpuGrabBackoff[i]<=0&&ct_queue(c,i,0xB5);
 case AI_R133_ACT_BLAST1_BUFF:k=ct_r133_boost_slot(c,i);if(k<0||ct_r127_save_stock(i,s->stLastChara,0,ct_read(g,20)))return 0;
  p=BtlAct_GetSkillAction(c,k);BtlAct_SetQueue(c,0,p);ct_note(i,p);s->stB1++;s->b1Use[k]++;s->b1Last=k+1;s->boostAt=ct_now()?ct_now():1;s->b1SlotCd[k]=ct_now()+ct_jit(i,0xB11u,900);s->b1Cd=ct_now()+ct_jit(i,0xB13u,150);return 1;
 case AI_R133_ACT_BLAST2:return ct_super(c,i,0);
 case AI_R133_ACT_ULTIMATE:return ct_super(c,i,1);
 case AI_R133_ACT_MAX_POWER:if(!ct_mp_payable(c,g,i)||!ct_charge(c,i,60,120,CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))return 0;s->maxPowerCd=ct_now()+ct_jit(i,0xEC1u,450);return 1;
 case AI_R133_ACT_TAG:k=ct_r133_ally(c,&p);if(k<0||!BtlMember_SetSwitchTarget(c,k)||!BtlAct_QueueSwitch(c))return 0;s->tagCd=ct_now()+ct_jit(i,0x7A61u,600);return 1;
 default:return 0;}}
static void ct_r133_say(int i,const char *what,const char *name){CtBrain *s=&sCtB[i];if(sR133Said[i]++<12)fprintf(stderr,"bt3: cpu r133: actor%d %s %s (d=%d, rival in 0x%X)\n",i,what,name,(int)s->d,s->eAct);}

/* Stocks kept for a fusion that only lacks them; after 15 s of waiting it gives up. */
static int ct_r133_fusion(int i,BtlActJChr *c,BtlActJGauge *g){AiR133ResCfg rc=ai_r133_res_cfg_default();AiR133FusionPlan p;int k,m,want=0,now=0;
 for(k=0;k<3;k++){if(BtlAct_CanFuse(c,k,1,0,&m))now=1;else if(BtlAct_CanFuse(c,k,0,0,&m))want=1;}
 rc.fusion_giveup_ticks/=10; /* looked at three times a second */
 p=ai_r133_fusion_plan(&sR133R[i],&rc,want||now,now?99:ct_read(g,20)/100000,now?1:98,0,sCtB[i].hpPct,0);return p.save_for_fusion&&!now;}
/* The Director's say on the odds of something about to be done (0..100). kind: AiR133JKind. */
static int ct_r133_direct(int i,BtlActJChr *c,int kind,int base){CtBrain *s=&sCtB[i];BtlActJGauge *g=BtlMember_GetActiveGauge(c);AiR133DirIn d;AiR133ResCfg rc=ai_r133_res_cfg_default();
 if(!g||!ct_r133_on(i,AI_R133_BLK_R))return 100;
 ai_r133_res_zero(&d,(int)sizeof(d));d.kind=(AiR133JKind)kind;d.base_prob=base;d.dist_bt3=(int)s->d;d.ki_pct=ct_read(g,12)/1000;d.own_hp_pct=s->hpPct;d.stock=ct_read(g,20)/100000;d.in_range=1;d.wall_between=ct_r133_wall(i);
 d.kills_or_open=s->backSeen||s->eAct==0x37;d.hit_confirmed=ct_in_hitstun(s->eAct)&&!ct_flying(s->eAct);d.rival_free=ct_idle_act(s->eAct);d.saving_stock=sR133Save[i];
 return ai_r133_director_adjust(&rc,&d).prob;}
/* A Blast 1 of that class now? (asked by ct_b1) */
static int ct_r133_b1_ok(int i,BtlActJChr *c,int cl){int k=cl==1?AI_R133_J_DEF_STOCK:cl==2?AI_R133_J_TECH_HEAL:cl==3?AI_R133_J_TECH_KI:cl==5?AI_R133_J_TECH_BUFF:AI_R133_J_TECH_NORM;
 return ct_chance(i,0x1331u,ct_r133_direct(i,c,k,62));}
/* A vanish at the moment of the blow: not when it only burns the bar (asked by Port_CpuHitDefense). */
static int ct_r133_vanish_ok(int i,int ki,int rki){return !ct_r133_on(i,AI_R133_BLK_D)||ai_r133_counter_budget(ct_band(i)+1,ki/1000,rki/1000,sCtB[i].readRun,20);}

static void ct_r133_muls(int i,int arch,uint16_t *m){static const unsigned char st[4][5]={{85,45,70,75,40},{70,65,50,60,60},{50,70,35,65,70},{60,35,20,80,30}}; /* Gemini: relentless, balanced, zoner, giant */
 int k,md=sR133Mode[i];for(k=0;k<5;k++){int v=256*(100+st[arch&3][k])/160;
  if(md==AI_R133_MODE_LETHAL_CLOSE)v=v*(k==3?330:k==0?290:k==4?96:256)/256;
  else if(md==AI_R133_MODE_SURVIVE_DEF)v=v*(k==1?330:k==2?160:k==4?300:k==3?160:256)/256;
  else if(md==AI_R133_MODE_TAG_RECOVER)v=v*(k==4?330:k==1?290:200)/256;
  else if(md==AI_R133_MODE_PRESSURE)v=v*(k==0||k==2?290:k==4?160:256)/256;
  else if(md==AI_R133_MODE_PREP_POWERED)v=v*(k==3?300:256)/256;
  m[k]=(uint16_t)ai_r133_clamp(v,64,512);}}
/* The rival is on the floor: one plan, while he lies there. */
static int ct_r133_floor(int i,BtlActJChr *c,BtlActJGauge *g,const AiR133TacIn *in,int chara){static const int acts[AI_R133_KD_OPTS]={AI_R133_ACT_Z_BURST_DASH,AI_R133_ACT_CHARGED_MELEE,AI_R133_ACT_BLAST2,AI_R133_ACT_MAX_POWER,AI_R133_ACT_CHARGE_KI,AI_R133_ACT_BLAST1_BUFF,0,AI_R133_ACT_GUARD,AI_R133_ACT_TAG};
 CtBrain *s=&sCtB[i];AiR133KdCfg kc=ai_r133_kd_cfg_default();AiR133KdIn k;int o,p,ok,now=ct_now();AiR133CtxKey key;(void)g;kc.repeat_cap=30; /* the one just used five times gives way */
 ai_r133_zero(&k,(int)sizeof(k));k.ground_ticks_left=sR133Ground+12-(now-sR133DownAt[i]); /* (12: getting up) */
 k.dist_bt3=in->dist_bt3;k.ki_pct=in->ki_pct;k.stock=in->stock;k.own_hp_pct=in->own_hp_pct;k.rival_hp_pct=in->rival_hp_pct;k.in_max_power=(in->self_flags&AI_R133_SS_IN_MAXPOWER)!=0;k.wall_between=(in->self_flags&AI_R133_SS_WALL_BLOCK)!=0;
 k.near_stage_edge=BtlChar_IsStage4Or27()!=0;k.other_rival_near=(in->self_flags&AI_R133_SS_MULTI_THREAT)!=0;k.has_special_reach=(in->caps&AI_R133_CAP_BLAST2)&&in->dist_bt3>=15&&in->dist_bt3<=70;
 k.has_buff_tech=(in->caps&AI_R133_CAP_BUFF_B1)!=0;k.can_max_power=(in->caps&AI_R133_CAP_MAX_POWER)!=0;k.can_tag_ally=(in->caps&AI_R133_CAP_TAG_ALLY)&&ct_r133_on(i,AI_R133_BLK_T)&&ct_r133_ally(c,&p)>=0;
 o=(int)ai_r133_kd_pick(&sR133K[i],&kc,&k,(uint32_t)ct_rand(i,0x1335u,100));
 if(o==AI_R133_KD_TAKE_BACK){s->flankUntil=now+24;s->flankDir=ct_rand(i,0x1336u,2);ok=1;}
 else if(o==AI_R133_KD_SMASH_DOWN&&s->d>9.0f)ok=ct_r133_do(i,c,AI_R133_ACT_ADVANCE,0);
 else ok=ct_r133_do(i,c,acts[o],0);
 if(!ok)return 0;
 ct_r133_key(i,in,chara,&key);ct_r133_begin(i,CT_R133_KD0+o,1,&key);ct_r133_say(i,"has him on the floor:",kR133Kd[o]);return 1;}

/* ---- each tick, after the reactions of before. 1: this fighter is busy with a trick, or has just begun something ---- */
static int ct_r133_tick(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){CtBrain *s=&sCtB[i];AiR133TacState *st=&sR133T[i];AiR133TacCfg cfg;AiR133TacIn in;AiR133TacOut o;AiR133CtxKey key;BtlActJChr *en;int now=ct_now(),k,mask,due=0,neutral=0,step;int8_t dl[AI_R133_RULE_COUNT];uint16_t mul[5];uint32_t ev;
 if(i<0||i>=CT_N||!sR133Mask[i]||!s->sensed||s->tgt<0||s->tgt>=CT_N||s->tgt>=BtlChar_GetCount())return 0;
 en=BtlChar_Get(s->tgt);if(!en)return 0;
 if(sR133La[i]==0xB5&&ct_idle_act(s->eAct)&&s->d<=20.0f)sR133Grab[i]=now>0?now:1;sR133La[i]=s->eAct;
 /* how long a rival stays on the floor, measured */
 if(ct_r133_grounded(s->eAct)){if(!sR133Down[i]){sR133Down[i]=s->tgt+1;sR133DownAt[i]=now;sR133KdDue[i]=now+4+ct_rand(i,0x1334u,5)*(5-ct_band(i));}}
 else if(sR133Down[i]){if(sR133Down[i]==s->tgt+1&&now>sR133DownAt[i]&&now-sR133DownAt[i]<150)sR133Ground=(sR133Ground*15+now-sR133DownAt[i]+8)/16;sR133Down[i]=0;}
 ct_r133_in(i,c,g,en,&in);
 if(sR133EHp[i]!=s->tgt+1){sR133EHp[i]=s->tgt+1;sR133Prev[i]=0;sR133Down[i]=0;}
 if(++sR133Tick[i]%10==0){AiR133ModeIn mi;AiR133ResCfg rc=ai_r133_res_cfg_default();ai_r133_res_zero(&mi,(int)sizeof(mi));
  sR133Save[i]=ct_r133_on(i,AI_R133_BLK_T)&&ct_r133_fusion(i,c,g);rc.min_mode_ticks/=10;rc.urgent_cd_ticks/=10;
  mi.own_hp_pct=in.own_hp_pct;mi.rival_hp_pct=in.rival_hp_pct;mi.ki_pct=in.ki_pct;mi.stock=in.stock;mi.in_max_power=(in.self_flags&AI_R133_SS_IN_MAXPOWER)!=0;mi.can_max_power=(in.caps&AI_R133_CAP_MAX_POWER)!=0;
  mi.save_for_fusion=sR133Save[i];mi.ally_tag_ready=(in.caps&AI_R133_CAP_TAG_ALLY)!=0;mi.own_advantage=s->hpPct>s->eHpPct+10&&s->mood>=0;sR133Mode[i]=(int)ai_r133_mode_tick(&sR133R[i],&rc,&mi);}
 /* a trick under way */
 in.rival_reacted=st->seq_active&&(ct_is_evasive(s->eAct)||BtlAct_IsTechniqueId(s->eAct));step=st->seq_step;
 if(st->seq_active&&!sR133Done[i]&&st->seq_step_ticks>=0){ /* the step waits until the fighter can move, 14 ticks at most */
  if(ct_free(c,i)&&now-sR133EvAt[i]>=1){int a=AI_R133_FEINTS[st->seq_feint_idx].act[step];
   if(ct_r133_do(i,c,a,1))sR133Done[i]=1;else sR133EvAt[i]-=2;}
  if(!sR133Done[i]){if(now-sR133EvAt[i]>=14){st->seq_active=0;ai_r133_tac_log_result(st,st->seq_rule_id,-1,0);return 0;}st->seq_step_ticks=0;}}
 o=ai_r133_tac_tick(st,&in);
 if(o.in_sequence){if(st->seq_step!=step){sR133Done[i]=0;sR133EvAt[i]=now;}return 1;}
 mask=sR133Mask[i];if(m->chara==277)mask&=(1<<AI_R133_BLK_D)|(1<<AI_R133_BLK_T); /* Raichi never attacks */
 if(in.self_flags&AI_R133_SS_IN_MAXPOWER)mask&=(1<<AI_R133_BLK_D)|(1<<AI_R133_BLK_T); /* that ki is the ultimate's (rounds 27..128) */
 /* something new to be seen: looked at after the human delay */
 ev=in.rival_flags&(AI_R133_RS_SPEC_END|AI_R133_RS_CHARGING|AI_R133_RS_BUFFING|AI_R133_RS_WHIFF_GRAB|AI_R133_RS_RECOVER|AI_R133_RS_KI_BLAST|AI_R133_RS_SPEC_ACTIVE|AI_R133_RS_CHARGE_HVY|AI_R133_RS_RAPID_MELEE|AI_R133_RS_HITSTUN|AI_R133_RS_LAUNCHED|AI_R133_RS_SCENE_LOCK);
 if((ev&~(uint32_t)sR133Prev[i])&&!sR133Due[i]){int miss=0,dly=ct_reaction_delay(i,&miss);if(!miss){sR133Due[i]=now+dly>0?now+dly:1;sR133Late[i]=now+dly+8;}}
 sR133Prev[i]=(int)ev;
 if(s->reactKind||sR126Run[i]||s->cbStep<s->cbN){sR133Due[i]=0;ai_r133_opp_claim(st,1,3);return 0;} /* a timed punish or a defence is on its way: it goes first */
 if(sR133Down[i]&&sR133KdDue[i]&&now>=sR133KdDue[i]&&(mask>>AI_R133_BLK_R&1)){
  if(now-sR133KdDue[i]>20)sR133KdDue[i]=0;
  else if(ct_free(c,i)){sR133KdDue[i]=0;if(ct_r133_floor(i,c,g,&in,m->chara))return 1;}}
 if(sR133Due[i]&&now>=sR133Due[i]){if(now>sR133Late[i]||now<sR133Due[i]-3000)sR133Due[i]=0;else if((in.self_flags&(AI_R133_SS_FREE|AI_R133_SS_GUARD_SPEC)))due=1;}
 if(!due&&now>=sR133Next[i]&&(in.self_flags&AI_R133_SS_FREE)){due=neutral=1;}
 if(!due)return 0;
 if(!neutral)sR133Due[i]=0;
 sR133Next[i]=now+ct_jit(i,0x1332u,20);
 cfg=ai_r133_tac_cfg_default();cfg.block_mask=(uint8_t)mask;
 ct_r133_load();ct_r133_key(i,&in,m->chara,&key);ct_r133_muls(i,key.arch,mul);
 for(k=0;k<AI_R133_RULE_COUNT;k++){int q=Port_Setting("cpu_r133_learn",1)?ai_r133_ctx_predict(&sR133M,k,&key):0;if(sR133Streak[i][k]>=3)q-=(sR133Streak[i][k]-2)*4;dl[k]=(int8_t)ai_r133_clamp(q,-10,10);} /* J10: what keeps failing here, less */
 if(ct_r167_on(i))dl[14]=-30; /* Round 167: charging ki before a technique on its way: 1,581 times, 9% came out ahead, -7 per mille against not doing it, worse in every situation */
 if(ct_r141_on(i))dl[21]=-45; /* Round 141: guarding a flurry without the ki to vanish: 5,200 times against 1,700 without it, -7 +-2 per mille, worse in every situation */
 o=ai_r133_tac_select(st,&cfg,&in,dl,mul,(uint32_t)ct_rand(i,0x1333u,1<<20),(uint32_t)ct_rand(i,0x1337u,100));
 if(o.act==AI_R133_ACT_NONE){if(o.skip_id>=0)ct_r133_begin(i,o.skip_id,0,&key);return 0;}
 if(o.in_sequence){sR133Done[i]=0;sR133EvAt[i]=now-1;ct_r133_begin(i,o.rule_id,1,&key);ct_r133_say(i,"tries the trick",kR133Rule[o.rule_id]);return 1;}
 if(in.self_flags&AI_R133_SS_GUARD_SPEC)ct_hold_cancel(i); /* D2: out of the guard, round the beam */
 if(!ct_r133_do(i,c,(int)o.act,0)){ai_r133_opp_release(st,2);return 0;}
 ct_r133_begin(i,o.rule_id,1,&key);ct_r133_say(i,"plays",kR133Rule[o.rule_id]);return 1;}
static void ct_r133_track(void){int i,k,now=ct_now();
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int dead=!g||g->health<=0;
  for(k=0;k<4;k++)if(sR133Try[i][k].at&&(dead||now-sR133Try[i][k].at>=75||now<sR133Try[i][k].at))ct_r133_end(i,&sR133Try[i][k]);}}

/* ---- the fight: who plays with which blocks ---- */
static void ct_r133_assign(int i){extern int Port_AutoBattlePairPhase(void);int k,ex,ph,b;if(i<0||i>=CT_N)return;
 ai_r133_tac_reset(&sR133T[i]);ai_r133_res_reset(&sR133R[i]);ai_r133_kd_reset(&sR133K[i]);
 for(k=0;k<4;k++)sR133Try[i][k].at=0;for(k=0;k<AI_R133_RULE_COUNT;k++)sR133Streak[i][k]=0;for(k=0;k<320;k++)sR133Hist[i][k]=0;
 sR133Prev[i]=sR133Due[i]=sR133Late[i]=sR133Next[i]=sR133Grab[i]=sR133La[i]=sR133Down[i]=sR133KdDue[i]=sR133Done[i]=sR133EHp[i]=sR133Said[i]=sR133Save[i]=sR133Mode[i]=sR133Meas[i]=0;
 sR133Mask[i]=Port_NetActive()||BattleReplay_IsActive()||Port_TargetHuman(i)||ct_band(i)<1?0:ct_r133_settings();
 {static int seq=-1;if(ct_l132_worker()&&sL132Seq!=seq){seq=sL132Seq;sR133Loaded=0;ai_r133_ctx_model_reset(&sR133M);ai_r133_ctx_zero(sR133Ctl,(int)sizeof(sR133Ctl));ai_r133_ctx_zero(sR133Tal,(int)sizeof(sR133Tal));}}
 ct_r133_load();ex=Port_Setting("cpu_r133_exam",0);ph=ct_pair_phase();if(ex<1||!ct_r97_tuning()||!ph)return;
 b=ex>=7?sR133Pair%6+1:ex;sR133Blk=b;k=b==6?31:1<<(b-1);
 if(ph==1){sR133POn[i]=(Port_Team(i)^(sR133Pair/6))&1;sR133POk[i]=0;}
 else sR133POn[i]=!sR133POn[i];
 sR133Mask[i]=sR133POn[i]?k:0;sR133Meas[i]=1;}
static int ct_r133_variety(int i){int k,n=0,top=0;for(k=1;k<320;k++){n+=sR133Hist[i][k];if(sR133Hist[i][k]>top)top=sR133Hist[i][k];}return n>=10?1000-top*1000/n:500;}
static void ct_r133_finish(int quit){extern int Port_AutoBattlePairPhase(void);int i,k,ph=ct_pair_phase(),n=0,v;long long sum=0,var=0;
 if(Port_NetActive()||BattleReplay_IsActive())return;
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++)for(k=0;k<4;k++)if(sR133Try[i][k].at)ct_r133_end(i,&sR133Try[i][k]);
 if(!quit&&ph&&Port_Setting("cpu_r133_exam",0)>0&&ct_r97_tuning()){
  for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int sc,va;
   if(!sR133Meas[i]||!sCtB[i].r28At||!g)continue;sR133Meas[i]=0;sc=ct_l129_score(i,g);va=ct_r133_variety(i);
   if(ph==1){sR133PSc[i]=sc;sR133PVar[i]=va;sR133POk[i]=1;}
   else if(sR133POk[i]){k=sR133POn[i]?1:-1;sum+=k*(sc-sR133PSc[i]);var+=k*(va-sR133PVar[i]);n++;}}
  if(ph==2&&n){v=sR133Blk;fprintf(stderr,"bt3: cpu r133 pair: %d %d %d\n",v,(int)(sum/n),(int)(var/n));
   if(v>=1&&v<=5){AiR133TrVerdict r=ai_r133_tr_add_block_pair(&sR133Tr,0,v-1,(int)(sum/n),(int)(var/n));
    if(r!=AI_R133_TR_CONTINUE)fprintf(stderr,"bt3: cpu r133 exam: %s: %s after %d pairs (mean %lld)\n",kR133Blk[v-1],r==AI_R133_TR_ACCEPT?"BETTER":r==AI_R133_TR_REJECT?"not better":"no clear difference",sR133Tr.blocks[v-1].n,sR133Tr.blocks[v-1].sum_d/sR133Tr.blocks[v-1].n);}}
  if(ph==2)sR133Pair++;}
 ct_r133_save();}
static void ct_r133_report(FILE *f){int k,b,n[5]={0,0,0,0,0},w[5]={0,0,0,0,0},tot=0;long long s[5]={0,0,0,0,0};static const char *const nb[5]={"castigos","defensa","fintas","remates y MAX POWER","relevos"};static const char *const nk[AI_R133_KD_OPTS]={"ir a su espalda","estamparlo","tecnica","MAX POWER","cargar ki","mejora","rodearlo","esperar a que se levante","relevo"};
 if(!f)return;for(k=0;k<AI_R133_RULE_COUNT;k++){b=AI_R133_RULES[k].block;n[b]+=sR133Tal[k][0];w[b]+=sR133Tal[k][1];s[b]+=sR133Tal[k][2];tot+=sR133Tal[k][0];}
 fprintf(f,"\nTACTICAS DE LA RONDA 133 (ideas del mod Ultimate AI; historial completo): %d usos\n",tot);
 for(b=0;b<5;b++)if(n[b])fprintf(f,"  %s: %d usos, sale ganando el %d%%, balance medio %lld por mil\n",nb[b],n[b],w[b]*100/n[b],s[b]/n[b]);
 for(k=0;k<AI_R133_KD_OPTS;k++)if(sR133Tal[CT_R133_KD0+k][0])fprintf(f,"  rival en el suelo, %s: %d veces, balance medio %d por mil\n",nk[k],sR133Tal[CT_R133_KD0+k][0],sR133Tal[CT_R133_KD0+k][2]/sR133Tal[CT_R133_KD0+k][0]);}
