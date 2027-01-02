/* 3Hz ordinary CPU transformation planner, ported from prior cpu_tactics.py. */
#include "ai_pure_r64.h" /* rounds 64-69: pure helpers */
#ifdef PORT
#include "mod_cpu_form_tiers.inc"
#include "wear_r133.h" /* wear_undoes */
#include "mod_power_ratio.h"
#include "mod_quick_transform.inc" /* round 31 */
extern int Port_TargetHuman(int),Port_Team(int),Port_CamTarget(int),Battle_GetMode(void),Port_ModesFight(void);
extern s32 BtlChar_IsFree(BtlActJChr *c);
extern int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
extern void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id);
#ifndef PORT_FIGHTER_MAX
#define PORT_FIGHTER_MAX 16 /* port_fighters.h: actors a fight may have */
#endif
/* Every per-actor table is PORT_FIGHTER_MAX long (it was 12 while fights can have 16 actors). The exhaustion
   getters bound-check their own 12-entry tables and answer 0 beyond them. */
#define CT_N PORT_FIGHTER_MAX
extern int Port_AutoBattlePairPhase(void);
static int ct_pair_phase(void){return Port_Setting("cpu_r143_side",0)==3||Port_Setting("cpu_r167_side",0)==3||Port_Setting("cpu_r168_side",0)==3||Port_Setting("cpu_r169_side",0)==3?0:Port_AutoBattlePairPhase();} /* round 143: with side 3 (each fight again with the sides swapped) only round 143 is measured */
/* Round 199: a dummy has nobody at the controls; the brain leaves him alone as it leaves a player. */
extern int Port_TargetHuman(int);extern int Port_DummyActor(int) __attribute__((weak));
static int ct_hands_off(int i){return Port_TargetHuman(i)||(Port_DummyActor&&Port_DummyActor(i));}
#define Port_TargetHuman(i) ct_hands_off(i)
static void ct_brain_tick(void);static void ct_brain_reset(void);static float ct_r28_nearest(int);static int sR28Reported,sR28Started,sR28EndTicks,sR28Pct[64],sR28Quit;extern long long Port_CharaPowerValue(int,int);static int ct_window_open(int);static int sR143End;static void ct_r143_end(void);
static int ct_l129_on(int);static void ct_l129_assign(int);static void ct_l129_finish(int);static void ct_l129_track(void);static void ct_l129_forgive(BtlActJChr*,BtlActJGauge*);static int ct_l129_alone(int);static int ct_l129_close(BtlActJChr*,int,int);static int ct_l129_mid(BtlActJChr*,int,int);static void ct_l129_mask(int,int*);static int ct_l129_route(int,int);static void ct_l129_watch(int,BtlActJChr*);static void ct_l129_human(int,BtlActJChr*,int,int);static void ct_l129_reset(void);static void ct_l129_report(FILE*);static int sL129Opt[CT_N],sL129ReelCd[CT_N]; /* Round 129 */
static int ct_r28_may_melee(int);static void ct_r28_mood(int,int*,int*);static void ct_r28_report(void); /* Round 28 */
static int ct_r29_stepdown(int,int,int,int);static int ct_r29_tank(int,int,int);static int ct_r29_gap(int);static int ct_r29_evade_free(int);static int ct_r29_may_hit(int);
static int ct_r29_learn_skip(int);static void ct_r29_learn_start(int);static int ct_r29_armor(int,int);static int ct_r29_super_ok(int,int);static float ct_dist_ab(int,int);static void ct_r29_evaded(int,BtlActJGauge*);static int ct_r29b_busy(int,int);static int ct_r29b_ghost_rival(int); /* Round 29 */
static int sLrTry[8]={7,7,3,0,0,0,0,0},sLrOk[8]={5,2,0,0,0,0,0,0},sSupTgtAt[CT_N],sSupTgtBy[CT_N]; /* Round 29: combo success by rival action (priors from the 28c logs); last Blast 2 per target */
extern int Port_IsEnemy(int,int);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;int target,formAge,formChara,lastBaseSlot,reverts;unsigned triedSlot;int failDest,failFrom,failCount,staminaHold,stepDowns,stHoldSaid;} CpuTacticsState; /* stHoldSaid: round 31d */
static CpuTacticsState sCpuTactics[CT_N];
static unsigned sCpuPolicyLogged;
static int sCpuLastFuseRes[CT_N],sCpuLastFuseAge[CT_N]; /* last fusion result + 1 (0: none), and when */
static int sFar211[CT_N],sFuse211[CT_N]; /* round 211: a rival ten times stronger; when it may be helped to fuse again */
static int sCpuFusionEval[CT_N],sCpuFusionChoice[CT_N];
static int sCpuFuryTicks[CT_N],sCpuPrideTicks[CT_N],sCpuLastHp[CT_N];
static int sBt4FatigueTicks[CT_N],sBt4BlastCooldown[CT_N],sBt4EvadeSince[CT_N],sBt4EvadeHp[CT_N];
static int sCpuRetreatCooldown[CT_N],sCpuComboRescueCooldown[CT_N];
static int sCpuAssistCooldown[CT_N];
static int sCpuPatternNoteAction[CT_N],sCpuPatternNoteHp[CT_N],sCpuPatternNoteTime[CT_N];
static int sCpuAntiPatternCount[CT_N],sCpuAntiPatternTicks[CT_N];
static int sEnemyLastAction[CT_N],sEnemyActionRepeat[CT_N],sCpuAnticipateCooldown[CT_N];
static int sCpuDominanceCooldown[CT_N];
static int sCpuDesperationStockCd[CT_N];
static int sCpuStallTicks[CT_N];
static int sCpuHpWindow[CT_N],sCpuHpWindowAge[CT_N];
static int sCpuClashCooldown[CT_N];
static int sCpuGrabCooldown[CT_N];
static int sCpuSkillMechCd[CT_N];
/* Set when the planner jumps toward the top form because the opponent is far stronger: the next form is then
   re-evaluated as soon as the change settles instead of waiting out the ordinary cooldown. */
static int sCpuChain[CT_N];
/* Round-4 CPU refinements; each is gated by its own Port_Setting toggle (cpu_stamina_care, cpu_moro73_smart,
   cpu_ego_zenkai_press, cpu_skill_smart). The getters live in mod_exhaustion_native.inc (included later). */
extern long long Port_ActorEffectivePower(int);
extern long long Port_R214Pow(const void*);extern int Port_R214Cpu(int,int,int); /* round 214 */
extern int Port_HitTimeSkipStart(int,int);static int sR93CpuSaid[CT_N];
extern int Port_FormStaminaOf(int),Port_FormDrainActive(int),Port_ActorEgo(int),Port_ActorZenkai(int),Port_ActorBrolyFury(int),Port_ActorMoroStacks(int),Port_HitTimeSkipReady(int);
extern int Port_CpuSkillRegenWant(int),Port_CpuGohanRageWant(int),Port_ActorNeedsGrabCopy(int);
/* btl_char_flag_clash.c: 1 while the actor is in, or about to enter, a clash (0xFA..0xFC, beam struggle). Nothing
   here may queue an action, transform, tag or fusion into a fighter in a clash: the sequence waits for both. */
extern int Port_ClashActorBusy(int);
extern s32 BtlMember_SetSwitchTarget(BtlActJChr*,s32);
static int sCpuStaminaCd[CT_N],sCpuStaminaChargeNext[CT_N];
static int sCpuGrabFails[CT_N],sCpuGrabPending[CT_N],sCpuGrabPendHp[CT_N],sCpuGrabBackoff[CT_N];
static int sCpuHitTsCd[CT_N],sCpuHitFollow[CT_N],sCpuHitLastEAct[CT_N];
static int sCpuRegenChara[CT_N]; /* chara+1 of a fighter seen wanting cell regen: its skill slot 1 is the regen */
static int ct_broly_kind(int cid){if(r135_fury(cid))return r135_fury(cid);cid=r135_twin(cid);if(Port_IsBeta25())return cid==217?2:(cid>=214&&cid<=216)?1:0;if(cid==133||cid==518||cid==573||cid==574||cid==575||cid==382)return 2;return (cid==131||cid==132||cid==516||cid==517||cid==248||cid==379||cid==380||cid==381)?1:0;}
static int ct_is_moro(int cid){return Port_IsBeta25()?(cid>=224&&cid<=226):(r135_mech(cid)>=389&&r135_mech(cid)<=391);}
/* Skill slot usable for a generic purpose (blast, clash, assist, stall breaker): slot 1 stays reserved for the
   cell regen of a fighter who has it, so regen is never burnt as a clash. */
static int ct_skill_ok(BtlActJChr *c,int who,int slot){
 if(!BtlAct_CanUseSkill(c,slot))return 0;
 if(slot==1&&who>=0&&who<CT_N&&Port_Setting("cpu_skill_smart",1)){BtlActJMember *m=BtlMember_GetActive(c);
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
 if(gi<0||gi>=CT_N)return;
 if(sCpuGrabPending[gi]>0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabPending[gi]=0;sCpuGrabBackoff[gi]=300;fprintf(stderr,"bt3: cpu grab: actor%d gives up grabbing for 300 ticks (10 s)\n",gi);return;}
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
    /* 287 Vegeta Majin (620..623) bonds like Vegeta Fin (family 5). */
    int aV = (fa==2||fa==3||fa==6||fa==7||fa==5||fa==17||fa==20||fa==201||fa==204||fa==208||
              fa==241||fa==245||fa==247||fa==249||fa==254||fa==256||fa==257||fa==287);
    int bV = (fb==2||fb==3||fb==6||fb==7||fb==5||fb==17||fb==20||fb==201||fb==204||fb==208||
              fb==241||fb==245||fb==247||fb==249||fb==254||fb==256||fb==257||fb==287);
    if (aV && bV) return 1;
    if ((fa==15 && (fb==13||fb==14||fb==221)) || (fb==15 && (fa==13||fa==14||fa==221))) return 1;
    if ((fa==205 && fb==1) || (fb==205 && fa==1)) return 1;   /* Gogeta DBS <-> Gogeta */
    if ((fa==253 && fb==246) || (fb==253 && fa==246)) return 1;
    if ((fa==248 && fb==249) || (fb==248 && fa==249)) return 1;
    return 0;
}
static int ct_is_proud(int f) { return (f==2||f==3||f==6||f==7||f==15||f==201||f==241||f==245||f==254||f==256||f==259); }
int Port_CpuPrideActive(int who) { return who>=0 && who<CT_N && sCpuPrideTicks[who]>0; }
static int ct_read(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
static void ct_tac_reset_one(int i){sFar211[i]=sFuse211[i]=0;sCpuGrabCooldown[i]=sCpuLastFuseRes[i]=sCpuLastFuseAge[i]=0;sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuTactics[i].target=-1;sCpuTactics[i].formAge=0;sCpuTactics[i].formChara=-1;sCpuTactics[i].lastBaseSlot=0;sCpuTactics[i].reverts=0;sCpuTactics[i].triedSlot=0;sCpuTactics[i].failDest=sCpuTactics[i].failFrom=-1;sCpuTactics[i].failCount=0;sCpuTactics[i].staminaHold=0;sCpuTactics[i].stepDowns=0;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuChain[i]=0;sCpuFuryTicks[i]=sCpuPrideTicks[i]=sCpuLastHp[i]=sBt4FatigueTicks[i]=sBt4BlastCooldown[i]=sBt4EvadeSince[i]=sBt4EvadeHp[i]=sCpuRetreatCooldown[i]=sCpuComboRescueCooldown[i]=sCpuAssistCooldown[i]=sCpuPatternNoteAction[i]=sCpuPatternNoteHp[i]=sCpuPatternNoteTime[i]=sCpuAntiPatternCount[i]=sCpuAntiPatternTicks[i]=sEnemyLastAction[i]=sEnemyActionRepeat[i]=sCpuAnticipateCooldown[i]=sCpuDominanceCooldown[i]=sCpuDesperationStockCd[i]=sCpuStallTicks[i]=sCpuHpWindow[i]=sCpuHpWindowAge[i]=sCpuClashCooldown[i]=sCpuSkillMechCd[i]=0;sCpuStaminaCd[i]=sCpuStaminaChargeNext[i]=sCpuGrabFails[i]=sCpuGrabPending[i]=sCpuGrabPendHp[i]=sCpuGrabBackoff[i]=sCpuHitTsCd[i]=sCpuHitFollow[i]=sCpuHitLastEAct[i]=sCpuRegenChara[i]=0;}
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<CT_N;i++)ct_tac_reset_one(i);ct_brain_reset();}
/* Off online, in replays, outside the fight state, in training. Story battles (mode 1): on by default since round 47
   (the difficulty chosen applies there too), but never while a story event or scene is running. */
extern int BtlScript_IsEventRunning(void);
static int ct_gate(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&(Battle_GetMode()!=1||(Port_Setting("cpu_tactics_story",1)&&!BtlScript_IsEventRunning()))&&Battle_GetMode()!=5&&Battle_GetMode()!=6&&Port_ModesFight()!=3;}
/* ==== Round-6 CPU brain: shared helpers (input hold, difficulty, RNG, humanizer, attack) ====
   Timings are battle ticks. The battle logic runs at a fixed 30 Hz (docs/systems/boot_and_frame.md: the sequence
   timers count seconds * 30), so 30 ticks are one second and 300 ticks ten. Everything here runs only inside
   ct_gate (never online, in a replay or in training). Each module has its own Port_Setting toggle:
     cpu_input_hold (1)        held/pressed virtual-pad buttons instead of one-frame queued 0x37/0x38
     cpu_very_hard_mode (0)    0 follow the menu level, 1 max difficulty for enemy CPUs, 2 for every CPU
     cpu_tactics_story (1)     also run the CPU tactics in story battles (Battle_GetMode()==1), not during events
     cpu_reaction_humanize (1) 0 instant reactions, 1 human reaction times, 2 slower / more misses
     cpu_defense_mix (1)       guard / vanish / side-step mix against melee and beams
     cpu_punish_windows (1)    attack the opponent's recovery windows
     cpu_spacing_ai (1)        archetype ranges, rush/circle dash, zoner retreat
     cpu_resource_cheats (1)   keep the old direct ki/stock writes (0: no free resources)
     cpu_transform_windows (1) transform/fuse in safe windows, power-save detransform
     cpu_smart_tag (1)         tag out when hurt, tag in the best counter after an enemy transforms
     cpu_character_ai (1)      per-character mechanics (Moro, Hit, UE Vegeta, Black, Bergamo, Ganos, ...)
     cpu_personality (1)       per-actor aggression/caution, idle breathing, anti-repetition
   The engine CPU level is 0..29 (menu 0..4 -> 0,6,13,21,29); it is only read here, never written. */
#define CT_TICK_HZ 30
#define CT_HOLD_MAX 300
#define CT_KI_RESERVE 20000
#define CT_BERGAMO_GIANT 60
#define CT_HOLD_EXCLUSIVE 1
#define CT_HOLD_UNTIL_KI_FULL 2
#define CT_HOLD_CANCEL_ON_HIT 4
#define CT_HOLD_CANCEL_ON_THREAT 8
#define CT_HOLD_UNTIL_ENEMY_TECH_END 16
#define CT_BTN_GUARD 0x1u
#define CT_BTN_BLAST 0x4u
#define CT_BTN_RUSH 0x8u
#define CT_BTN_CHARGE 0x200u
#define CT_BTN_FACE (0x1u|0x2u|0x4u|0x8u|0x200u|0x100000u|0x1000000u)
enum{CT_RUSHER=0,CT_BALANCED=1,CT_ZONER=2};
extern int BtlChar_FrameMod(int);
extern s32 BtlMember_IsKiFull(BtlActJChr*);
extern s32 BtlAiMgr_GetLevel(s32);
extern int Port_IsFormExhausted(int);
extern int Port_SpecialCopiedChara(int);
/* New-character getters (mod_exhaustion_native.inc / new-character work): Bergamo's stacks from hits received,
   Ganos True Form's percent growth, whether the actor is a giant. */
extern int Port_ActorWheelTurns(int),Port_ActorWheelKnows(int,int); /* round 149 */
extern int Port_R176Cpu(int,int,int,int,int); /* round 176 */
extern int Port_ActorBergamoStacks(int),Port_ActorGanosGrowth(int),Port_ActorIsGiant(int),Port_ActorGomahAdapt(int),Port_WasActorExhausted(int);
typedef struct CtBrain{
 unsigned holdButtons,press;int holdStart,holdUntil,holdFlags,holdHp,holdTgt,pressStart,pressEnd;
 /* Round 27al: an expert combo route, run step by step by the input overlay; every step after the first only goes
    out while the target is in hitstun (hit-confirm). Tries / landings per route teach which routes work. */
 unsigned cbBtn[6];signed char cbCnt[6],cbKind[6],cbGap[6];int cbN,cbStep,cbAt,cbRoute,cbLast;unsigned short cbTry[8],cbOk[8];
 int b1Cd; /* Round 27al: next defensive / healing / power-up Blast 1 */
 int cbCd,supAt,supK,supHp,cbHp,cbDeadline,flankUntil,flankDir,flankCd,relayCd,grpLog; /* 27ap: group play */
 int mpAt,mpUsed,mpCd; /* 27au: MAX POWER spent on the ultimate */
 int mpKi0; /* round 65: ki when MAX POWER began (its drain is measured) */
 int stance,stanceUntil,r67AbortSaid; /* round 67: event stance (press / cover / defend) */
 int r69Guard; /* round 69: the rival model expects a guard */
 int r70DashAt,r70ApproachCd,r70GuardAt,r70Said,r70GrabSaid; /* round 70: 3D approach, guard mix */
 int cbForce;unsigned short supTry[3],supOk[3]; /* Round 27an: combo roll pacing; Blast 2 tries / hits */
 int sensed,tgt,eAct,eLastAct,eChara,eHpPct,hpPct,eDownAt;float d,lastD,closing;
 int winKind,winOpen,winClose,winNew;
 int backSeen,counterAt[2]; /* Round 27ak: target's back seen last tick; last impact read (vanish, Z-Counter) */
 int reactKind,reactDue,defSeenAct,defSeenTgt;
 int hpMark,hpMarkAt,adrenUntil;
 int histAct[4],histAt[4],histPos,lastEvade,evadeRun;
 int foeEvade[4];
 int persChara,aggr,caution,baseAggr,baseCaution;
 int plan,planUntil,comboAt,comboHp; /* Round 10: game plan; combo being taken (start tick / HP) */
 int hurtBy[3],lastHp; /* Round 11: what has hurt us this fight (0 melee/rush, 1 technique/beam, 2 other) */
 int trait,mood,moodState,moodTick,lastEHpPct,lastOwnPct,planLock; /* Round 20: style traits, mood, plan commitment */
 int rivHurt[CT_N][3],rivEvade[CT_N][4]; /* Round 20: fight memory kept per rival */
 int defenseCd,punishCd,spacingCd,breathCd,maxPowerCd,tagCd,charCd,backoffPhase,backoffAt,hitDue,tfWait,fuWait,enemyTfUntil,beamSide,sideStep;
 /* Round 28 */
 int lastActR168; /* Round 168: the act it was in before this tick's hits */
 int r28At,lockTgt,lockUntil,cornerSince,cornerHp,cornerUntil,cornerCd,cornerAct,rageUntil,rageCd,toyDone,arsCd,tfMark,tfMarkAt,tfUrge,mpRushCd,mpRushSaid,supOppCd,readRun,readRunAt,mvLogged,kiSaid,volSaid,tokSaid;
 int b1SlotCd[2],b1Use[2],b1Last,supLast;
 int kiTryAt,kiTryKi,stKiOk,stKiCut,engageCd,boostAt,lastPick,mpSaid,stEngage; /* Round 28c */ /* Round 28b: both Blast 1 slots and both Blast 2 used in turn */
 int r42Chara,r42BaseST[3],r42BaseSO[3],r42BaseCT[8],r42BaseCO[8]; /* Round 42: learning per character */
 int r44MpSaid,r44RingCd,r44RingSaid,r44GrabSaid,r44SupMissAt; /* Round 44a */
 int r41NoReach,r41KiStuck,r41IdleAt,r41IdleSaid,r41IdleN,r41Dash;float r41Pos[3]; /* Round 41: ultimate out of reach, idle watch */
 int r53TradeSaid; /* Round 53: routes held back from a trade (log cap) */
 int r56ClashSaid; /* Round 56: unanswered beams (log cap) */
 int stBand,stTaken,stDealt,stB1,stVol,stReads,stLowKi,stCorner,stForms,stRetarget,stTok,stLastHp,stLastEHp,stLastTgt,stLastChara,stLastMax;

 int sgSince,sgLast,sgOn,sgAwakeCd,sgArmorUntil,sgVanish,sgSaid,sgHitAt[CT_N],stSiege,stAwake,stExit,stTank,stGapEv,stEvClean,stLearnSkip,stRespect,
     evWinAt,evWinN,evRun,evLastAt,evPendAt,evPendHp,lrBucket; /* Round 29: siege, tank mode, power-gap evasion, combo learning */
} CtBrain;
static CtBrain sCtB[CT_N];
static int ct_now(void){return BtlChar_FrameMod(0x7fffffff);}
/* An absolute-frame deadline has passed (a deadline far in the future means the frame clock was reset). */
static int ct_due(int at){int now=ct_now();return now>=at||at-now>3000;}
static float ct_sqrtf(float x){float r;int k;if(x<=0.0f)return 0.0f;r=x>1.0f?x*0.5f:1.0f;for(k=0;k<24;k++)r=0.5f*(r+x/r);return r;}
/* Deterministic xorshift seeded per frame, actor and call site: never the battle Rand_Range, so damage/AI rolls
   and replays are untouched (same pattern as Port_CpuFormAllowed). */
static unsigned ct_mix(unsigned s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
static unsigned ct_rng(int who,unsigned salt){unsigned s=(unsigned)ct_now()*0x9E3779B1u^(unsigned)(who+1)*0x45d9f3bu^salt*0x27d4eb2du^0xA511E9B3u;if(!s)s=0x6b43a9b5u;s=ct_mix(s);s=ct_mix(s);return ct_mix(s);}
static int ct_rand(int who,unsigned salt,int n){return n>0?(int)(ct_rng(who,salt)%(unsigned)n):0;}
static int sBodyWant[CT_N]; /* (below: until when he is after a body) */
static int ct_chance(int who,unsigned salt,int pct){if(pct>=100)return 1;if(pct<=0)return 0;return ct_rand(who,salt,100)<pct;}
/* +-25% cooldown jitter (humanizer); exact cooldowns with cpu_reaction_humanize 0. */
static int ct_jit(int who,unsigned salt,int cd){if(Port_Setting("cpu_reaction_humanize",1)<=0)return cd;return cd*(75+ct_rand(who,salt^0x51u,51))/100;}
/* Round 167: the common short stagger is 0xC0 (192, BtlAct_HitStaggerHandler, with 0xBD): the range began one action too
   late, so nobody ever knew that he, or his rival, was being hit by it. cpu_r167_side: as cpu_r143_side, to measure it. */
static int sR167Who=-1;static int ct_r167_on(int i);static int ct_r168_def(int i);static int ct_r168_live(int i); /* Round 168 */
struct CtBrain;static int ct_x_free(int i,int act),ct_x_want(int i,unsigned buttons),ct_x_on(int i);static void ct_x_report(void); /* Round 169 */
/* Round 167, forms: since when it is in this one, the band, the step taken, health 5 to 10 s ago, why the bar was let run out */
static int sR167Cur[CT_N],sR167Since[CT_N],sR167Band[CT_N],sR167Tgt[CT_N],sR167From[CT_N],sR167Snap[CT_N][6],sR167Why[CT_N],sR167Low[CT_N],sR167Seen[CT_N],sR167Gasp[CT_N],sR167Act[CT_N];
extern int Port_FormDrainPerSec(int) __attribute__((weak));extern int Port_R170ClimbBar(int,int) __attribute__((weak));extern int Port_FormLocked(int,int) __attribute__((weak));extern int Port_R171MemberBar(int,int,int) __attribute__((weak));extern int Port_R167FormRate(int,int) __attribute__((weak));
static int ct_r170_on(int i),ct_outnumbered(int i);static int sR170Why[CT_N][9]; /* Round 170 */
static int ct_r173_on(int i),ct_r173_pincer(int i),ct_r173_let_go(int i,int t);extern int Port_R172Resting(int) __attribute__((weak));extern int Port_R172HealLeft(int,int) __attribute__((weak));
#include "ai_r173_team.h" /* Rounds 172 and 173 */
static int ct_in_hitstun(int a){return (a>=193&&a<=235)||((a==0xC0||a==0xBD)&&(sR167Who<0||ct_r167_on(sR167Who)));}
static int ct_is_down(int a){return (a>=205&&a<=229)||(a>=0xE1&&a<=0xE5);}
/* Round 29e: blown away (BtlAct_BlowAwayHandler 0xD5/0xD6/0xDF) or knocked down: reeling, but out of a super's path */
static int ct_flying(int a){return a==0xD5||a==0xD6||a==0xDF||ct_is_down(a);}
static int ct_idle_act(int a){return a==0||a==7||a==10||a==11||a==12||a==13||a==14;} /* Round 169: 0xE, walking up close, is as free as 0xD */
static int ct_melee_act(int a){return BtlAct_IsAttackId(a)||a==0x34||a==0x2B||a==0x2C||a==0xB5||a==0xB7||a==0xBB;} /* Round 80c: include grabs/throws */
static int ct_cheats(void){return Port_Setting("cpu_resource_cheats",1)!=0;}
/* ---- difficulty ---- */
/* The AI work index is the roster index (ai->objId = side, BTLAI_SIDES = 16): every actor reads its own level,
   extras included (their level comes from Port_FightLevel or side 1, btl_ai_cond.c). */
static int ct_level(int i){int l;if(i<0||i>=CT_N)return 13;l=BtlAiMgr_GetLevel(i);if(l<0)return 13;return l>29?29:l;}
/* Round 189: a rival of BT2's story plays at the level chosen for the story, whatever the Very Hard mode says. */
extern int Bt2Story_Active(void) __attribute__((weak));
static int ct_md(int i){int m=Port_Setting("cpu_very_hard_mode",0);if(m>0&&Bt2Story_Active&&Bt2Story_Active()&&Port_Team(i)!=Port_Team(0))m=0;if(m>=2)return 1;if(m==1&&!(Port_ModesFight()!=2&&Port_Team(i)==Port_Team(0)))return 1;return ct_level(i)>=29;}
/* 0: Very Easy (<6), 1: Easy (6..12), 2: Normal (13..20), 3: Hard (21..28), 4: Very Hard / max difficulty. */
static int ct_band(int i){int l;if(ct_md(i))return 4;l=ct_level(i);return l>=21?3:l>=13?2:l>=6?1:0;}
extern int Port_TeamPlayBusy(int) __attribute__((weak)); /* round 131: mod_team_chase.inc */
extern int Port_FollowBusy(int) __attribute__((weak)); /* round 132: mod_follow.inc */
int Port_CpuBand(int i){return i>=0&&i<CT_N?ct_band(i):0;}
static int ct_band_pct(int i){static const int p[5]={10,50,65,80,100};return p[ct_band(i)];}
/* Round 97: this fight's tuned multipliers of each CPU (256 = as written), set when it enters the fight. */
static int16_t sR97Act[CT_N][AI_R97_P];
static int sR97Set[CT_N],sR97Arch[CT_N],sR97Cand[CT_N];
static int ct_r97_q(int who,int p,int base){if(who<0||who>=CT_N||!sR97Set[who]||p<0||p>=AI_R97_P)return base;return (int)((long long)base*sR97Act[who][p]/256);}
/* Round 98: the player's habits, by actor slot (a person's seat). */
typedef struct{uint16_t pb[AI_R98_PB],vanU,vanO,b2d[6];int loaded,events;}CtR98;
static CtR98 sR98[4];
static int sR98Prev[CT_N],sR98GuardAt[CT_N],sR98Said[CT_N];
static int ct_r98_human(int i);
static void ct_r97_assign(int i);static void ct_r101_assign(int i);static void ct_r101_track(void);static void ct_r98_watch(void);
/* Round 101: the three tactics, on or off for this fighter in this fight (an A/B test per archetype in the auto
   battles: a tactic set that makes the CPU worse beyond 2 standard errors over 60+ fights a side is switched off). */
static int sR101On[CT_N],sR101Ab[CT_N],sR101Arch[CT_N],sR101TechHp[CT_N],sR101Whiff[CT_N],sR101BandAt[CT_N],sR101Cd[CT_N];
static int sR101TrAt[CT_N],sR101TrK[CT_N],sR101TrDealt[CT_N],sR101TrTaken[CT_N],sR101Tries[CT_N][5],sR101Hits[CT_N][5];
static void ct_r101_begin(int i,int k);
/* Round 102: tactics 3 (back in 1 v 1) and 4 (rush Blast 2 prediction); a tally per fighter and tactic. */
#define CT_R102_CH 2048
static int sR102Tal[CT_R102_CH][5][4],sR101TrChara[CT_N],sR102GuardAt[CT_N];
static int ct_r102_chara(int i){BtlActJChr *c=(i>=0&&i<BtlChar_GetCount())?BtlChar_Get(i):0;BtlActJMember *m=c?BtlMember_GetActive(c):0;return (m&&m->chara>=0&&m->chara<CT_R102_CH)?m->chara:-1;}
static int ct_r101_ok(int i,int k){int ch;extern int Port_AutoBattleRunning(void);
 if(i<0||i>=CT_N||!sR101On[i]||k<0||k>4)return 0;ch=ct_r102_chara(i);
 if(ch>=0&&ai_r102_char_off(sR102Tal[ch][k][0],sR102Tal[ch][k][1],sR102Tal[ch][k][2],sR102Tal[ch][k][3]))
  return Port_AutoBattleRunning()&&ct_rand(i,0x102Du+(unsigned)k,4)==0; /* off for him; a few tries kept in the auto battles to see if it changes */
 return 1;}
static uint32_t ct_r101_rng(int i,unsigned salt){return (uint32_t)ct_rand(i,salt,65536)|((uint32_t)ct_rand(i,salt^0x5A5Au,65536)<<16);}
static const CtR98 *ct_r98_of(int tgt){if(tgt<0||tgt>=4||!Port_Setting("cpu_learn_player",1)||!ct_r98_human(tgt))return 0;return &sR98[tgt];}
static int ct_allow(int i,unsigned salt){return ct_chance(i,salt,ct_band_pct(i));}
/* The older modules run untouched from Normal up; Very Easy / Easy only use them now and then. */
static int ct_legacy_allow(int i,unsigned salt){return ct_band(i)>=2||ct_allow(i,salt);}
/* ---- Round 16: per-character fighting style ----
   Matched on the character's name (every ID range, Multiverse and Super Expansion included), first match wins;
   values are aggression / caution before a small per-actor jitter. Unknown names keep the old hashed personality. */
extern const char *Port_CharaName(int);
/* Traits: 1 zoner (keeps range, beams), 2 proud (holds ground, seeks beam clashes, frustration turns to rage),
   4 counter-puncher (waits, punishes harder), 8 relentless (always closes in, never backs off). */
#define CT_TR_ZONER 1
#define CT_TR_PROUD 2
#define CT_TR_COUNTER 4
#define CT_TR_RELENTLESS 8
/* Round 28: 16 arrogant villain (toys with the rival at first, never flees), 32 protector (covers hurt allies),
   64 trickster (lives on its odd Blast 1 tricks) */
#define CT_TR_ARROGANT 16
#define CT_TR_PROTECTOR 32
#define CT_TR_TRICKSTER 64
typedef struct{const char *k;signed char a,c,t;}CtStyle;
static const CtStyle kCtStyles[]={
 /* Round 28: every roster character with a known temperament (Google Neon's 16 profiles merged with the anime / manga):
    arrogant villains toy with the rival at first and are pushed into their next form; the proud and the berserkers
    never back off; protectors cover hurt allies; tricksters use their odd Blast 1 tricks; strategists wait to punish.
    Unknown names keep the hashed personality (+ pride from the form family). First match wins: specific first. */
 {"saitama (modo",74,24,4|8},{"saitama (serious",74,24,4|8},{"saitama",48,52,4},{"shaggy",40,60,64}, /* round 125: the guests; round 127: 825 calm, waits and counters; 826 relentless; 827 the trickster */
 {"jr",80,15,8},{"cell",60,46,1|2|16},{"freezer",58,42,1|2|16},{"frieza",58,42,1|2|16},{"cooler",64,40,2|16},{"cold",50,50,1|16},
 {"black",70,35,2|16},{"zamas",62,28,2|16},{"baby",66,35,2|16},{"janemba",78,22,8},{"hildegarn",85,10,8},{"bojack",72,30,2|16},
 {"zangya",55,45,0},{"slug",58,48,16},{"garlic",55,50,16},{"turles",72,30,2|16},{"dabura",58,48,2|16},{"babidi",15,85,64},
 {"zarbon",55,45,16},{"dodoria",72,25,8},{"ginyu",60,45,16},{"recoome",80,15,8},{"burter",70,30,0},{"jeice",60,40,0},{"guldo",30,60,64},
 {"cui",60,40,2},{"salza",60,45,2},{"neiz",50,50,1},{"dore",70,30,0},{"sorbet",20,80,1},{"shisame",62,38,0},{"tagoma",60,40,2},
 {"mira",68,40,8},{"towa",35,65,1|64},{"bido",75,25,8},{"bujin",45,55,1|64},{"kogu",60,45,2},{"xicor",75,30,8},{"hatchiyack",55,50,1},
 {"omega",62,40,2|16},{"syn",62,40,2|16},{"shenron",62,40,2|16},{"nuova",55,50,4},{"eis",62,38,0},{"rilld",55,55,4},{"gero",40,60,1},
 {"arinsu",40,60,16},{"moro",50,55,4|16},{"seven",55,50,4},{"saganbo",65,35,8},{"gas",80,20,8},{"granolah",70,35,4},{"elec",50,55,16},
 {"macki",50,50,1},{"gomah",60,45,2|16},{"degesu",65,35,0},
 {"broly",85,15,8},{"kale",85,15,8},{"kefla",72,30,8},{"caulifla",74,28,2},{"cabba",62,45,0},{"nappa",80,20,8},{"raditz",70,30,2},
 {"paragus",50,55,0},{"tarble",40,60,1},{"gine",40,60,32},{"toma",68,35,0},{"tora",68,35,0},{"fasha",66,35,0},{"pumbukin",72,28,8},
 {"tottepo",60,45,0},{"shallot",70,35,2},{"bardock",74,28,2},{"vegetto",72,38,2|16},{"gogeta",72,38,2},{"gogetto",72,38,2},
 {"vegehan",70,40,2},{"gohanks",68,42,0},{"gotenks",80,18,16},{"goten",76,22,0},{"vegeta",78,30,2},{"kakarotto",66,40,0},{"goku",66,40,0},
 {"gohan",55,50,32},{"gokhan",55,50,32},{"trunks",65,45,0},{"pan",60,40,0},{"uub",62,42,0},
 {"piccolo",45,62,1|32},{"nail",50,55,4},{"kami",35,70,1},{"krilin",40,66,1|64},{"krillin",40,66,1|64},{"tenshinhan",48,60,1|64},
 {"chaoz",30,65,64},{"yamcha",62,35,0},{"yajirobe",35,70,4},{"satan",50,30,64},{"videl",60,40,0},{"roshi",35,72,4|64},{"mestre",35,72,4|64},
 {"mutaito",40,60,4},{"arale",85,10,8},{"tapion",45,60,4},{"androide",55,50,1},{"android",55,50,1},{"gamma",58,48,1},
 {"hit",40,70,4},{"jiren",62,50,4},{"toppo",60,50,2},{"dyspo",82,20,8},{"kahseral",55,50,1},{"cocotte",40,60,1},{"vewon",55,45,0},
 {"zirloin",55,50,1},{"zarbuto",62,38,0},{"rabanra",55,50,1},{"katopesla",62,40,0},{"obuni",60,45,4},{"rumsshi",55,50,2|16},
 {"quitela",45,55,4|16},{"champa",55,50,2},{"bills",52,55,4},{"beerus",52,55,4},{"whis",30,80,4},{"vados",30,80,4},{"awamo",30,80,4},{"sour",30,80,4},{"cognac",30,80,4},{"korn",30,80,4},{"mojito",30,80,4},{"martinu",30,80,4},{"marcarita",30,80,4},
 {"merus",55,55,4},{"gowasu",30,75,4},{"zeno",10,90,4},{"kaio",40,60,1},{"shin",40,60,1},{"botamo",30,80,4},{"magetta",45,65,4},
 {"frost",50,50,1|16},{"auta",50,50,4},{"ribrianne",55,50,1},{"brianne",55,50,1},{"rozie",60,40,0},{"kakunsa",78,20,8},{"lavender",65,30,64},
 {"bergamo",70,32,8},{"basil",78,22,8},{"anilaza",80,20,8},{"koitsukai",60,40,0},{"borgos",60,40,0},{"panca",60,40,0},{"biarra",70,25,8},
 {"bollarator",60,40,0},{"saonel",62,42,0},{"pirina",62,42,0},{"methiop",60,40,0},{"majora",55,50,4},{"dercori",40,60,1|64},
 {"harmira",50,55,1},{"jimizu",60,40,0},{"prum",65,35,0},{"kunshi",55,50,4},{"murichim",55,50,4},{"murisam",65,35,0},{"sidra",50,55,1},
 {"liquir",50,50,1},{"shantza",45,55,1|64},{"camparri",60,40,0},{"monaka",20,80,4},{"yunba",70,30,0},{"jaco",40,60,64},{"cheelai",40,60,64},
 {"scarface",65,30,0},{"shorty",65,30,0},{"spopovich",80,15,8},{"yakon",70,25,8},{"pui",60,40,0},{"yamu",60,40,0},{"ganos",62,32,8},
 {"glorio",50,55,4},{"tamagami",55,55,4},{"luud",50,55,1},{"gran",70,35,4},{"abo",65,30,0},{"kado",55,50,0},
 {"buu",76,18,8},{"boo",76,18,8},{"majin",72,25,0}
};
static int ct_alpha(char ch){return (ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z');}
static int ct_word_has(const char *n,const char *k){int i,j;
 for(i=0;n[i];i++){if(i>0&&ct_alpha(n[i-1]))continue;
  for(j=0;k[j];j++){char ch=n[i+j];if(ch>='A'&&ch<='Z')ch=(char)(ch-'A'+'a');if(ch!=k[j])break;}
  if(!k[j]&&!ct_alpha(n[i+j]))return 1;}
 return 0;}
static int ct_style(int cid,int *a,int *c,int *t){const char *n=Port_CharaName(cid);unsigned k;
 if(!n||!n[0])return 0;
 for(k=0;k<sizeof(kCtStyles)/sizeof(kCtStyles[0]);k++)if(ct_word_has(n,kCtStyles[k].k)){*a=kCtStyles[k].a;*c=kCtStyles[k].c;*t=kCtStyles[k].t;return 1;}
 return 0;}
static const char *ct_profile_name(int t){
 if(t&CT_TR_ARROGANT)return "arrogant villain";if(t&CT_TR_RELENTLESS)return "berserker";if(t&CT_TR_PROUD)return "proud warrior";
 if(t&CT_TR_PROTECTOR)return "protector";if(t&CT_TR_TRICKSTER)return "trickster";if(t&CT_TR_COUNTER)return "strategist";if(t&CT_TR_ZONER)return "zoner";return "adaptive";}
/* ---- personality (P3) ---- */
static void ct_personality(int who,int cid){
 CtBrain *s=&sCtB[who];unsigned h;int f=0,t=0;
 if(s->persChara==cid+1)return;s->persChara=cid+1;
 if(!Port_Setting("cpu_personality",1)){s->aggr=s->baseAggr=60;s->caution=s->baseCaution=40;return;}
 h=ct_mix(ct_mix((unsigned)(cid+1)*0x2545F491u^(unsigned)(who+1)*0x9E3779B1u^0x5bd1e995u));
 {int sa,sc,st=0;s->trait=0;
  if(ct_style(cid,&sa,&sc,&st)){s->trait=st; /* Round 16: the character's own style, +-5 per actor so two copies differ */
   s->aggr=sa+(int)(h%11u)-5;h=ct_mix(h);s->caution=sc+(int)(h%11u)-5;
   if(s->aggr<10)s->aggr=10;if(s->aggr>95)s->aggr=95;if(s->caution<5)s->caution=5;if(s->caution>90)s->caution=90;
   {const char *pn=Port_CharaName(cid);fprintf(stderr,"bt3: cpu style: actor%d chara%d %s aggr%d caution%d trait%d: %s\n",who,cid,pn?pn:"?",s->aggr,s->caution,s->trait,ct_profile_name(s->trait));}
  }else{
   s->aggr=40+(int)(h%41u);h=ct_mix(h);s->caution=20+(int)(h%41u);
   ct_tier(cid,&f,&t);if(ct_is_proud(f)){s->aggr+=10;if(s->aggr>90)s->aggr=90;}
  }}
 s->baseAggr=s->aggr;s->baseCaution=s->caution;s->plan=0;s->planUntil=0;
}
/* ---- archetypes ---- */
static int ct_is_hakai(int cid){return !Port_IsBeta25()&&(cid==429||cid==374||cid==600||kak_hakai(cid)||(r135_card(cid)&&(r135_twin(cid)==429||r135_twin(cid)==374)));} /* round 146: + the new gods */
static int ct_is_bergamo(int cid){return !Port_IsBeta25()&&(r135_mech(cid)==607||cid==608);}
static int ct_is_gomah(int cid){return !Port_IsBeta25()&&(cid==287||cid==289||(cid==260&&!Port_Setting("mech_one_attack",1)));} /* round 128: he adapts with the Eye on */
static int ct_arch_of(int cid){
 if(kak_mastered(cid)||kak_dodge_every(cid))return CT_BALANCED; /* round 145: the mastered Broly chooses, he does not just rush */
 cid=r135_twin(cid); /* Round 135 */
 if(ct_broly_kind(cid))return CT_RUSHER;
 if(Port_IsBeta25())return CT_BALANCED;
 if(cid==599||cid==601||(cid>=602&&cid<=604)||(cid>=435&&cid<=439))return CT_ZONER;
 if(cid==600||cid==429||cid==373||cid==374||cid==427||cid==378||cid==607||cid==608||cid==609||cid==610||cid==611||cid==496)return CT_RUSHER;
 return CT_BALANCED;
}
static int ct_arch(int who,int cid){
 int a=ct_arch_of(cid);
 if(!Port_Setting("cpu_character_ai",1))return a;
 if(ct_is_moro(cid))return Port_ActorMoroStacks(who)>=200?CT_RUSHER:CT_BALANCED;
 if(cid==545){int cc=Port_SpecialCopiedChara(who);if(cc>0&&cc!=545)return ct_arch_of(cc);}
 if(ct_is_bergamo(cid))return Port_ActorBergamoStacks(who)>=40?CT_RUSHER:CT_BALANCED;
 if(Port_ActorWheelTurns(who)>=0)return Port_ActorWheelTurns(who)>=4?CT_RUSHER:CT_BALANCED; /* round 149 */
 if(ct_is_gomah(cid))return Port_ActorGomahAdapt(who)>=120?CT_RUSHER:CT_BALANCED; /* adapted Gomah walks through hits */
 if(!Port_IsBeta25()&&cid==606){int gr=Port_ActorGanosGrowth(who);return gr<30?CT_ZONER:gr>=60?CT_RUSHER:CT_BALANCED;}
 if(r135_mech(cid)==425&&Port_ActorEgo(who)>=80)return CT_RUSHER;
 if((r135_mech(cid)==426||r135_mech(cid)==355||r135_mech(cid)==357)&&Port_ActorZenkai(who)>=50)return CT_RUSHER;
 return a;
}
/* Preferred fighting range: rusher 8..15, balanced 15..30, zoner 35..60; giants x1.6. */
static void ct_pref_range(int who,int cid,float *lo,float *hi){
 int a=ct_arch(who,cid);
 if(a==CT_RUSHER){*lo=8.0f;*hi=15.0f;}else if(a==CT_ZONER){*lo=35.0f;*hi=60.0f;}else{*lo=15.0f;*hi=30.0f;}
 if(Port_ActorIsGiant(who)){*lo*=1.6f;*hi*=1.6f;}
}
/* ---- humanizer (P1) ---- */
/* Reaction delay in ticks and whether this reaction is missed altogether. Very Hard 5..11 / 10% miss, Hard 8..15
   / 20%, Normal 12..22 / 35% (Easy and Very Easy slower still); fatigue +1 tick per 10% HP lost below 50%;
   adrenaline (>=15% HP lost within 150 ticks) gives 3..6 ticks for 90 ticks. */
/* ---- Round 110: the difficulty ladder, with the curves measured in Sparking! ZERO's AI (INFORME-IA-SPARKING-ZERO.md;
   pure code: ai_r110.h). Setting cpu_ladder: 0 off (the CPU exactly as before), 1..5 a fixed step, 6 automatic
   (default: starts at 1 = as before, up one step after 2 wins of the player in a row, down after 2 losses).
   Step 1 changes nothing; 2 = Sparking level 8 (Strong), 3 = 11, 4 = 16 (the hard story fights), 5 = 20 (Super).
   Per step: reaction delay by family, defence chance x level, in-fight learning (guard what the rival repeats, drop
   what keeps failing, push interruptions that fail), punishing ki charge, a plan every 10 s, clash strength, the
   Blast 2 picked by its tags. Auto battles: cpu_ladder_auto_battles (default 1 = as before). Offline only. ---- */
#include "ai_r110.h"
#include "ai_r111.h"
#include "ai_r113.h" /* Round 113: the audit file and its summary */ /* Round 111: the ladder calibrated (Neon): reading on top of the usual defence, openings, hit attribution, plan + stance */
#include "ai_r117.h" /* Round 117: difficulty -> step, the read curve for openings, the rival book, punishing, step matrix (Neon) */
static uint16_t sR117Sd[CT_N][16]; /* Round 117: what each fighter started with from its rival book (ct_r117_seed) */
#include "ai_r143.h" /* Round 143: MAX POWER with a full-bar ultimate, techniques counted when they begin, the opening */
#include "ai_r128.h" /* Round 128: MAX POWER for the ultimate, even draws, why a punish missed (Neon) */
#include "ai_r132.h" /* Round 132: a frozen challenger, the styles (Neon, Gemini) */
#include "ai_r130.h" /* Round 130: misses, training fights, what a lost test keeps */
#include "ai_r129.h" /* Round 129: learning in three layers, the options, one against several (Neon, Gemini) */
#include "ai_r168_energy.h" /* Round 168: when an energy attack arrives, why a defence failed */
#include "ai_r170_wear.h" /* Round 170: when to go up, hold or come down with bars that remember */
#include "ai_r167_forms.h" /* Round 167: the form for the gap, leaving it in time, no going down and straight back up */
#include "ai_r126.h" /* Round 126: punishes by the time left, learning per window and action, paired SPRT (Neon) */
static int ct_r133_on(int i,int blk);static int ct_r133_wall(int i);static int ct_r133_heavy(int a);static int ct_r133_b1_ok(int i,BtlActJChr *c,int cl);static int ct_r133_vanish_ok(int i,int ki,int rki);static void ct_r133_note(int who,int act);static void ct_r133_assign(int i);static void ct_r133_finish(int quit);static void ct_r133_report(FILE *f); /* Round 133 */
static void ct_r126_fighter_reset(int i);static void ct_r126_tick(int i,BtlActJChr *c);static void ct_r126_assign(int i);static int ct_r126_testing(void);static void ct_r126_finish(int quit);static void ct_r126_report(FILE *f);
#include "ai_r118.h" /* Round 118: reading by type and family with slow forgetting, the blocked-string window, the 1 v 1 matrix (Neon + Gemini) */
static AiR118Read sR118R[CT_N];static AiR118BlockStr sR118Bs[CT_N];static int sR118On[CT_N];
static AiR111OpenState sR111Op[CT_N];static AiR111HitWin sR111Hw[CT_N];static int sR111CurType[CT_N],sR111Plan[CT_N],sR111Uniq[CT_N],sR111A[CT_N][32],sR111Reported;
extern int Port_R111LastHitBy(int victim,int now); /* mod_exhaustion_native.inc: who hit the victim this tick (-2 unknown) */
static void ct_stance_set(CtBrain *s,int st,int ticks,int now);
static AiR110LearnState sR110L[CT_N];static AiR110PlanState sR110P[CT_N];static AiR110LadderState sR110Lad;
static int sR110Lv[CT_N],sR110Init[CT_N],sR110PendT[CT_N],sR110PendAt[CT_N],sR110PendHp[CT_N],sR110ObsK[CT_N],sR110ObsAt[CT_N],
 sR110ObsHp[CT_N],sR110ObsEHp[CT_N],sR110LastHp[CT_N],sR110LastEHp[CT_N],sR110LastOwn[CT_N],sR110ChgCancel[CT_N],sR110Loaded,sR110Ended,sR110Said[CT_N];
static AiR110Lv sR110Tab[5];static int sR110TabOk;
static const AiR110Lv *ct_r110_tab(int lv){int k;if(!sR110TabOk){for(k=0;k<5;k++)sR110Tab[k]=ai_r110_level(k+1);sR110TabOk=1;}return &sR110Tab[ai_r110_clamp(lv,1,5)-1];}
static void ct_r110_load(void){if(sR110Loaded)return;sR110Loaded=1;if(!ai_r110_ladder_load("bt3_cpu_ladder.txt",&sR110Lad))ai_r110_ladder_init(&sR110Lad,1,0);}
static int ct_r110_step(int i){int st=Port_Setting("cpu_ladder",7); /* round 117: 7 = by the game's difficulty (the default) */extern int Port_AutoBattleRunning(void);
 if(st<=0||i<0||i>=CT_N||Port_NetActive()||BattleReplay_IsActive())return 1;
 /* Round 112: a step per side (side 1 = the team of the first fighter, side 2 = the rest; 0 = the general one).
    It wins over the general step and the auto battles' one, so 5 against 3 can be watched. */
 {int sd=Port_Setting(Port_Team(i)==Port_Team(0)?"cpu_ladder_side1":"cpu_ladder_side2",0),mx=ai_r111_max_step(ct_band(i));
  if(sd>=1&&sd<=5)return sd>mx?mx:sd;}
 if(Port_AutoBattleRunning()){int r=ai_r110_clamp(Port_Setting("cpu_ladder_auto_battles",1),1,5),mx=ai_r111_max_step(ct_band(i));return r>mx?mx:r;}
 /* Round 117: the difficulty decides the step (Very easy 1 .. Very hard 5); Automatic moves inside [max(1, band) .. band + 1]. */
 if(st==7)return ai_r117_step_from_band(ct_band(i));
 if(st==6){int b=ct_band(i),lo=b<1?1:b;ct_r110_load();return ai_r110_clamp(sR110Lad.current_level,lo,b+1);}
 {int r=st<=5?st:(ct_r110_load(),ai_r110_clamp(sR110Lad.current_level,1,5)),mx=ai_r111_max_step(ct_band(i)); /* Round 111: no elite reflexes on an easy CPU */
  return r>mx?mx:r;}}
static int ct_r110_lv(int i){return (i>=0&&i<CT_N&&sR110Init[i])?sR110Lv[i]:1;}
/* The rival's attack type (0..15) the learning keeps apart; -1 not an attack. Melee by its blow (the same string
   repeated is the same blows), then techniques, rush supers, ki blasts, rush dash, grabs, smashes. */
static int ct_r110_type(int a){if(a==0x2B||a==0x2C)return 11;if(a==0x34)return 10;if(a==0x38)return 9;if(a==0x37)return -1;
 if(a>=0x11B&&a<=0x120)return 12;if(BtlAct_IsTechniqueId(a))return 8;if(a==0xB5||a==0xB7||a==0xBB)return 13;if(BtlAct_IsAttackId(a))return a&7;return -1;}
/* Defence chance: x the step's multiplier, x what was learnt (repeats of this attack, failed interruptions); the
   cap (85 %, 95 % on step 5) never lowers a chance that was already higher. */
static int ct_r110_def(int i,int pct,int type){const AiR110Lv *L;int lm,om,r,nr,lv=ct_r110_lv(i);if(lv<=1)return pct;L=ct_r110_tab(lv);
 (void)type;type=sR111CurType[i]; /* Round 111: the rival's current opening (one per combo), not each blow */
 lm=(type>=0&&type<16&&Port_Setting("cpu_read_r117",1))?ai_r117_guard_mul_q8(sR118On[i]?ai_r118_read_reps_q8(&sR118R[i],type):sR110L[i].type_reps_q8[type],sR110L[i].defensive_profile,ai_r117_guard_cap_q8(lv,sR110L[i].defensive_profile)) /* Round 118: type + half its family, forgotten slowly */
   :ai_r110_guard_mul(&sR110L[i],type,L); /* Round 117: the curve for openings (Neon) */
 if(type>=0&&type<16&&sR117Sd[i][type]>0&&lm>256)sR111A[i][25]++; /* a read the book started */
 om=ai_r110_obstruct_mul(&sR110L[i],L);
 nr=ai_r110_apply_defense_prob(pct,L,256,ai_r110_def_cap(lv));if(nr<pct)nr=pct; /* without reading: exactly as in r110 */
 r=ai_r111_defense_read(nr,lm,om,ai_r111_read_cap(lv)); /* reading and failed interruptions on top (log-odds) */
 sR111A[i][22]++;if(nr>=ai_r110_def_cap(lv))sR111A[i][2]++;if(lm>256)sR111A[i][3]++;if(lm>=512)sR111A[i][9]++;if(lm>=L->guard_learn_cap_q8&&lm>256)sR111A[i][10]++;
 if(lm>=512&&sR110Said[i]<6){sR110Said[i]++;fprintf(stderr,"bt3: cpu ladder: actor%d has read the repeated attack type %d (guard x%d.%02d)\n",i,type,lm/256,(lm%256)*100/256);}
 return r>pct?r:pct;}
/* The reaction delay of the family: the step's (never slower than before); from step 4 no slips. */
static int ct_r110_delay(int i,int fam,int d,int *miss){int lv=ct_r110_lv(i),t;if(lv<=1)return d;
 t=ai_r110_resolve_delay(d,ct_r110_tab(lv),(AiR110ReactFam)fam);if(t<d)d=t;if(lv>=4&&miss)*miss=0;
 if(Port_Setting("cpu_reaction_humanize",1)>0){int f=ai_r111_react_floor(lv,fam<=2);if(d<f)d=f;} /* Round 111: never 0 ticks (it looked like reading the pad) */
 if(fam<=2){sR111A[i][4]++;sR111A[i][5]+=d;}else{sR111A[i][16]++;sR111A[i][6]+=d;}if(d==0)sR111A[i][7]++;return d;}
static void ct_r110_obs(int i,int kind){if(ct_r110_lv(i)<=1||i<0||i>=CT_N)return;sR110ObsK[i]=kind;sR110ObsAt[i]=ct_now()?ct_now():1;sR110ObsHp[i]=sR110LastOwn[i];sR110ObsEHp[i]=sR110LastEHp[i];}
/* Own actions: a type that keeps failing is used less (x0.92 at 3, x0.76 at 4, x0.50 from 5 misses). */
static int ct_r110_act_ok(int who,int act){int t,m;if(ct_r110_lv(who)<=1)return 1;t=ct_r110_type(act);if(t<0)return 1;
 m=ai_r110_action_mul(&sR110L[who],t,ct_r110_tab(ct_r110_lv(who)));return m>=256||ct_rand(who,0x110Au+(unsigned)t,256)<m;}
static void ct_r110_note(int who,int act){int t;if(who<0||who>=CT_N||ct_r110_lv(who)<=1)return;t=ct_r110_type(act);if(t<0||sR111Hw[who].active||sR110LastEHp[who]<=0)return;
 ai_r111_hitwin_start(&sR111Hw[who],who,t,sR110LastEHp[who],(uint32_t)ct_now(),40);} /* Round 111 */
/* Ki charge punish (ChargeReaction*): the chance, the Dragon Dash entry and the mid-way cancel by step and range. */
static int ct_r110_charge(int i,int pct,int *dash){AiR110ChargePlan p;int lv=ct_r110_lv(i);CtBrain *s=&sCtB[i];
 if(dash)*dash=0;if(lv<=1)return pct;
 p=ai_r110_charge_punish(s->d<=15.0f?AI_R110_RANGE_SHORT:s->d<=40.0f?AI_R110_RANGE_MEDIUM:AI_R110_RANGE_LONG,ct_r110_tab(lv),ct_rand(i,0x110Cu,100));
 if(dash)*dash=p.use_dragon_dash;sR110ChgCancel[i]=ct_chance(i,0x110Du,p.cancel_prob_pct);sR111A[i][13]++;if(p.use_dragon_dash)sR111A[i][15]++;
 return p.react_prob_pct>pct?p.react_prob_pct:pct;}
/* Blast 2 tags (ESSAiBlastType): a rush super breaks guard and comes out fast; a beam can be met by a beam. */
static int ct_r110_blast_sc(int who,int act){CtBrain *s;unsigned fl;int rush=act>=0x11B&&act<=0x120,oppKi=0,m;
 if(who<0||who>=CT_N||ct_r110_lv(who)<=1)return 0;s=&sCtB[who];if(!s->sensed)return 0;
 fl=rush?(AI_R110_BLAST_BREAK_GUARD|AI_R110_BLAST_FAST):AI_R110_BLAST_COUNTERABLE;
 if(s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;if(eg)oppKi=ct_read(eg,12);}
 m=ai_r110_blast_tag_mul_q8(fl,ct_is_guard_act((uint16_t)s->eAct),ct_in_hitstun(s->eAct)||ct_is_down(s->eAct),0,!rush&&oppKi>=30000&&s->d>12.0f);
 return (m-256)/8;}
/* Combo escape (BlownAwayReaction): how long a combo runs before the vanish escape is considered. */
static int ct_r110_rescue_wait(int i){int lv=ct_r110_lv(i),t;if(lv<=1)return 20;t=ct_r110_tab(lv)->react_ticks[AI_R110_REACT_BLOWN_AWAY]+6;return t<20?t:20;}
static int sR110Dash[CT_N];
/* ---- Round 117: what the CPU reads of a rival is kept between fights ----
   The night of 2026-12-22 (492 auto battles, step 5) showed the reading never deep (0 reads at the top): a type the
   rival used was forgotten 2 s later (4 Q8 a tick) while openings come every ~10 s, and the curve wanted 20 repeats
   of one type where a fight has ~12 openings in all. Now: forgetting after 3 s at 1 Q8 every 2 ticks (Neon), the curve
   for openings (x2 at 4, the step's top at 9), and a book per rival (its character, or a person's seat) in
   bt3_cpu_reads.txt: what it opened with, fight after fight (older x0.9). A fighter starts with part of it (step 2: 1
   opening at most .. step 5: 3), never the top: this fight has to confirm it. Setting cpu_learn_rivals (1). */
#define CT_R117_BOOKS 2052 /* round 135: 2048 characters + 4 seats (1024 + 4 before) */
static AiR117RivalBook sR117Book[CT_R117_BOOKS];static int sR117BookLoaded,sR117BookDirty;
static int sR117Key[CT_N],sR117Seeded[CT_N],sR117ObsWin[CT_N];static uint16_t sR117Cnt[CT_N][16];
static AiR117PunishLearn sR117Pl[CT_N];
static void ct_r117_fighter_reset(int i){if(i<0||i>=CT_N)return;ct_r126_fighter_reset(i);sR117Key[i]=-1;sR117Seeded[i]=0;sR117ObsWin[i]=0;
 ai_r117_zero(sR117Cnt[i],(int)sizeof(sR117Cnt[i]));ai_r117_zero(sR117Sd[i],(int)sizeof(sR117Sd[i]));ai_r117_punish_learn_reset(&sR117Pl[i]);
 ai_r118_read_reset(&sR118R[i]);ai_r118_block_reset(&sR118Bs[i]);sR118On[i]=Port_Setting("cpu_read_r118",1)!=0;} /* Round 118 */
static void ct_r117_book_load(void){FILE *f;int k,v[17],key,old=0;if(sR117BookLoaded)return;sR117BookLoaded=1;f=fopen("bt3_cpu_reads.txt","r");if(!f)return;
 /* Round 135: the first line is a comment and the numbers were read from it, so no book ever came back: skip it.
    v1 kept the people at 1024 + seat, v2 at 2048 + seat. */
 k=fgetc(f);if(k=='#'){char l[24];int n=0;while((k=fgetc(f))!=EOF&&k!='\n')if(n<23)l[n++]=(char)k;l[n]=0;old=n>16&&l[15]=='v'&&l[16]=='1';}else if(k!=EOF)ungetc(k,f);
 while(fscanf(f,"%d",&key)==1){for(k=0;k<17;k++)if(fscanf(f,"%d",&v[k])!=1)break;if(k<17)break;
  if(old&&key>=1024&&key<1028)key+=1024;
  if(key<0||key>=CT_R117_BOOKS)continue;ai_r117_book_from_ints(&sR117Book[key],v);}
 fclose(f);}
static void ct_r117_book_save(void){FILE *f;int key;char line[200];if(!sR117BookDirty)return;sR117BookDirty=0;f=fopen("bt3_cpu_reads.txt","w");if(!f)return;
 fprintf(f,"# bt3 cpu reads v2 (round 135): key (character id, 2048+seat for a person) fights then 16 opening types in Q8\n");
 for(key=0;key<CT_R117_BOOKS;key++)if(sR117Book[key].fights&&ai_r117_book_to_line(&sR117Book[key],line,(int)sizeof(line)))fprintf(f,"%d %s\n",key,line);
 fclose(f);}
static int ct_r117_key(int tgt){BtlActJChr *e;BtlActJMember *em;if(tgt<0||tgt>=BtlChar_GetCount())return -1;
 if(Port_TargetHuman(tgt))return 2048+(tgt&3);e=BtlChar_Get(tgt);em=e?BtlMember_GetActive(e):0;return (em&&em->chara>=0&&em->chara<2048)?em->chara:-1;}
static void ct_r117_seed(int i,int tgt){int k,key,tot=0;
 if(sR117Seeded[i]||!Port_Setting("cpu_learn_rivals",1))return;key=ct_r117_key(tgt);if(key<0)return;sR117Seeded[i]=1;sR117Key[i]=key;
 ct_r117_book_load();ai_r117_book_seed(&sR117Book[key],sR117Sd[i],sR110Lv[i]);
 for(k=0;k<16;k++){if(sR117Sd[i][k]>sR110L[i].type_reps_q8[k])sR110L[i].type_reps_q8[k]=sR117Sd[i][k];if(sR117Sd[i][k]>sR118R[i].type_q8[k])sR118R[i].type_q8[k]=sR117Sd[i][k];tot+=sR117Sd[i][k];}
 sR111A[i][24]=tot;
 if(tot)fprintf(stderr,"bt3: cpu reads: actor%d starts with its book of rival key %d (%d fights, %d.%02d openings)\n",i,key,sR117Book[key].fights,tot/256,(tot%256)*100/256);}
/* the same as ai_r110_tick, with Neon's slow forgetting */
static void ct_r117_learn_tick(AiR110LearnState *st){int k;
 if(!Port_Setting("cpu_read_r117",1)){ai_r110_tick(st);return;}
 for(k=0;k<AI_R110_ACTION_SLOTS;k++){
  if(st->type_reps_q8[k]>0u){if(st->since_type_ticks[k]<60000u)st->since_type_ticks[k]++;
   if(st->since_type_ticks[k]>AI_R117_FORGET_GRACE&&(st->since_type_ticks[k]&1u))st->type_reps_q8[k]--;}
  if(st->own_fail_streak[k]>0u&&++st->own_idle_ticks[k]>=450u){st->own_fail_streak[k]--;st->own_idle_ticks[k]=0u;}}
 if(st->obstruct_fail_streak>0u&&++st->obstruct_idle_ticks>=300u){st->obstruct_fail_streak--;st->obstruct_idle_ticks=0u;}}
/* Every tick, per CPU fighter (after ct_sense). */
static void ct_r110_tick(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),eh=0,lv,own=BtlAct_GetCurrent(c),landed,taken,blocked,max=ct_read(g,4);AiR110Plan pl;
 if(!sR110Init[i]){sR110Init[i]=1;sR110Lv[i]=ct_r110_step(i);ai_r110_learn_reset(&sR110L[i],ct_arch(i,m->chara)==2||(s->trait&CT_TR_ZONER));ai_r110_plan_reset(&sR110P[i]);
  sR110PendT[i]=sR110ObsK[i]=sR110ChgCancel[i]=sR110Said[i]=0;sR110LastOwn[i]=g->health;sR110LastEHp[i]=0;
  ai_r111_open_reset(&sR111Op[i]);ai_r111_zero(&sR111Hw[i],sizeof(sR111Hw[i]));sR111CurType[i]=-1;sR111Plan[i]=0;sR111Uniq[i]=0;{int q;for(q=0;q<32;q++)sR111A[i][q]=0;}
  ct_r117_fighter_reset(i);
  if(sR110Lv[i]>1)fprintf(stderr,"bt3: cpu ladder: actor%d plays at step %d (Sparking AI level %d)\n",i,sR110Lv[i],ct_r110_tab(sR110Lv[i])->ai_level);}
 lv=sR110Lv[i];if(lv<=1)return;
 if(s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;if(eg)eh=eg->health;}
 ct_r117_learn_tick(&sR110L[i]);if(sR118On[i])ai_r118_read_tick(&sR118R[i],lv);if(!sR117Seeded[i]&&s->tgt>=0)ct_r117_seed(i,s->tgt); /* Round 117 / 118 */
 {int t=ct_r110_type(s->eAct),k=-1,e; /* Round 111: one learning step per opening, not per blow */
  if(t==11||t==13)k=8;else if(t==9)k=9;else if(t==8)k=10+(s->eAct&3);else if(t==10)k=14;else if(t==12)k=15;
  e=ai_r111_on_rival_action(&sR111Op[i],s->eAct,k,t>=0&&s->d<=60.0f,(uint32_t)now);
  if(e>=0){ai_r110_on_rival_attack(&sR110L[i],e);if(sR118On[i])ai_r118_read_seen(&sR118R[i],e,lv);sR111CurType[i]=e;sR111A[i][8]++;sR111Uniq[i]|=1<<e;
   if(e<16){int v=(int)sR117Cnt[i][e]+256;sR117Cnt[i][e]=(uint16_t)(v>5120?5120:v);}}}
 landed=sR110LastEHp[i]>0&&eh>0&&eh<sR110LastEHp[i];taken=g->health<sR110LastOwn[i];
 blocked=ct_is_guard_act((uint16_t)own)&&ct_melee_act(s->eAct)&&s->eAct!=s->eLastAct;
 /* own action result 40 ticks on: did the rival lose health? */
 if(sR111Hw[i].active){int who=Port_R111LastHitBy(s->tgt,now),r;if(who==-2)who=i; /* a hit the hook did not see (beams): counted as own, as before */
  r=ai_r111_hitwin_sample(&sR111Hw[i],eh,who,(uint32_t)now,1);
  if(r>=0){ai_r110_on_own_result(&sR110L[i],sR111Hw[i].action_slot,r==1);sR111A[i][17]++;if(r==1)sR111A[i][18]++;else if(sR111Hw[i].other_dmg>0)sR111A[i][19]++;}}
 /* interruption / defence result 30 ticks on: a defence held if we lost under 1 %, a punish if the rival lost health */
 if(sR110ObsK[i]&&now-sR110ObsAt[i]>=30){int ok=sR110ObsK[i]==3?eh<sR110ObsEHp[i]:(max<=0||(long long)(sR110ObsHp[i]-g->health)*100<max);
  if(sR110ObsK[i]==3){sR111A[i][11]++;if(ok)sR111A[i][12]++;ai_r117_punish_learn(&sR117Pl[i],sR117ObsWin[i]<6?sR117ObsWin[i]:6,ok); /* Round 117 */
   if(sR117ObsWin[i]==8){sR111A[i][26]++;if(ok)sR111A[i][27]++;}if(sR117ObsWin[i]>=9&&sR117ObsWin[i]<=13){sR111A[i][28]++;if(ok)sR111A[i][29]++;}}else{sR111A[i][0]++;if(ok)sR111A[i][1]++;}
  ai_r110_on_obstruct_result(&sR110L[i],ok);sR110ObsK[i]=0;}
 /* the plan every 10 s (DefaultRepeatedInterval): attack / defend as a stance; watch leaves the brain as it is */
 pl=ai_r110_plan_tick(&sR110P[i],landed,taken,blocked);
 sR111Plan[i]=(int)pl;sR111A[i][(int)pl==0?20:(int)pl==1?21:23]++;if(!ct_due(s->stanceUntil))sR111A[i][14]++; /* Round 111: the plan is mixed in ct_stance_pct, never over the event stance */
 sR110LastEHp[i]=eh;sR110LastOwn[i]=g->health;}
static int sR113PWon=-1,sR113T0; /* round 113: the fight's result for the audit (-1 no person), its start */
static void ct_r110_fight_start(void){int i;for(i=0;i<CT_N;i++)sR110Init[i]=0;sR110Ended=0;sR111Reported=0;sR113PWon=-1;sR113T0=ct_now();}
/* Round 111: the audit, once per fight and CPU fighter on a step above 1 (Neon's 7 lines; thresholds in the notes). */
/* Round 113: the audit's summary per step (bt3_cpu_audit_summary.txt), from every line written so far. */
static void ct_r113_summary(void){FILE *f=fopen("bt3_cpu_audit.tsv","rb");char ln[512];static AiR113StepAcc acc[5];static long pos;static int cpu;int s;
 if(!f)return;
 fseek(f,0,SEEK_END);if(!pos||ftell(f)<pos){ai_r113_zero(acc,(int)sizeof(acc));pos=cpu=0;}fseek(f,pos,SEEK_SET); /* Round 143: only what is new since the last fight (17 ms) */
 while(fgets(ln,sizeof(ln),f)){int v[30],n;if(ln[0]<'0'||ln[0]>'9')continue;
  n=sscanf(ln,"%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d",&v[0],&v[1],&v[2],&v[3],&v[4],&v[5],&v[6],&v[7],&v[8],&v[9],&v[10],&v[11],&v[12],&v[13],&v[14],&v[15],&v[16],&v[17],&v[18],&v[19],&v[20]);
  if(n<21||v[1]<1||v[1]>5)continue;if(v[5]<0){cpu++;continue;}
  ai_r113_acc_add(&acc[v[1]-1],v[5],v[7],v[8],v[17]+v[18],v[19],v[20],v[14]);}
 pos=ftell(f);fclose(f);f=fopen("bt3_cpu_audit_summary.txt","w");if(!f)return;
 fprintf(f,"# CPU ladder audit (round 113): one line per step, fights against a person (CPU against CPU lines: %d)\n# step fights player_wins%% defence_ok%% reads_per_fight x10 punish_ok%% verdict\n",cpu);
 for(s=0;s<5;s++){const AiR113StepAcc *a=&acc[s];static const char *vn[5]={"few fights (under 10)","on target","make it harder","make it easier","check: 0-tick reactions"};
  fprintf(f,"%d\t%d\t%d\t%d\t%d\t%d\t%s\n",s+1,a->fights,a->fights?a->pwins*100/a->fights:0,a->defTries?a->defOk*100/a->defTries:0,a->fights?a->reads*10/a->fights:0,a->punTry?a->punOk*100/a->punTry:0,vn[ai_r113_rec(a,s+1)]);}
 fclose(f);}
/* ---- Round 117: step against step, the rival books banked, and a report anyone can read ----
   Every fight: the book of each CPU's rival gets this fight's openings; the first CPU of each side meets the others'
   in bt3_cpu_matrix.txt (step A, step B, fights, A's wins); a row per CPU in bt3_cpu_audit_r117.tsv; and
   bt3_cpu_informe.txt is written again in Spanish: steps against each other with a verdict, how each step fought this
   session, the books kept, the crashes and hangs the auto battles came back from. */
static AiR117Matrix sR117M;static int sR117MLoaded;static long long sR117S[6][16];static int sR117Fights;
/* Round 118 (Gemini A3): the official step table counts only 1 v 1 fights, a draw is half a point, a crash never
   reaches here; bt3_cpu_matrix_1v1.txt = "a b wins losses draws" per pair. */
static AiR118Matrix sR118M;static int sR118MLoaded;
static void ct_r118_matrix_io(int save){FILE *f;int v[5],a,b;char line[64];
 if(!save){if(sR118MLoaded)return;sR118MLoaded=1;f=fopen("bt3_cpu_matrix_1v1.txt","r");if(!f)return;
  {char hdr[160];if(!fgets(hdr,sizeof(hdr),f)){fclose(f);return;}}
  while(fscanf(f,"%d %d %d %d %d",&v[0],&v[1],&v[2],&v[3],&v[4])==5)if(v[0]>=v[1])ai_r118_matrix_from_ints(&sR118M,v);
  fclose(f);return;}
 f=fopen("bt3_cpu_matrix_1v1.txt","w");if(!f)return;fprintf(f,"# step_a step_b a_wins a_losses draws, 1 v 1 only (round 118)\n");
 for(a=5;a>=1;a--)for(b=a;b>=1;b--)if(ai_r118_matrix_total(&sR118M,a,b)&&ai_r118_matrix_to_line(&sR118M,a,b,line,(int)sizeof(line)))fprintf(f,"%s\n",line);
 fclose(f);}
static void ct_r117_matrix_io(int save){FILE *f;int a,b,x,y;
 if(!save){if(sR117MLoaded)return;sR117MLoaded=1;f=fopen("bt3_cpu_matrix.txt","r");if(!f)return;
  {char hdr[160];if(!fgets(hdr,sizeof(hdr),f)){fclose(f);return;}}
  while(fscanf(f,"%d %d %d %d",&a,&b,&x,&y)==4)if(a>=1&&a<=5&&b>=1&&b<=5&&x>=0&&y>=0&&y<=x){sR117M.fights[a][b]=x;sR117M.wins[a][b]=y;}
  fclose(f);return;}
 f=fopen("bt3_cpu_matrix.txt","w");if(!f)return;fprintf(f,"# step_a step_b fights a_wins (round 117)\n");
 for(a=1;a<=5;a++)for(b=1;b<=5;b++)if(sR117M.fights[a][b])fprintf(f,"%d %d %d %d\n",a,b,sR117M.fights[a][b],sR117M.wins[a][b]);fclose(f);}
/* the side that won: alive and with the most health left in permille; -2 no side clear */
static int ct_r117_winner(void){int n=BtlChar_GetCount(),t,best=-2,bv=-1,tie=0;long long hp[8]={0},mx[8]={0};int al[8]={0};
 for(t=0;t<n&&t<CT_N;t++){BtlActJChr *x=BtlChar_Get(t);BtlActJGauge *xg=x?BtlMember_GetActiveGauge(x):0;int sd=Port_Team(t);
  if(!x||!xg||sd<0||sd>7)continue;mx[sd]+=ct_read(xg,4)>0?ct_read(xg,4):1;if(!BtlChar_IsDead(x)&&xg->health>0){al[sd]=1;hp[sd]+=xg->health;}}
 for(t=0;t<8;t++)if(al[t]&&mx[t]>0){int v=(int)(hp[t]*1000/mx[t]);if(v>bv){bv=v;best=t;tie=0;}else if(v==bv)tie=1;}
 return tie?-2:best;}
static void ct_r117_report(void){int n=BtlChar_GetCount(),i,j,win=ct_r117_winner(),lead[8],k;FILE *f;
 for(k=0;k<8;k++)lead[k]=-1;
 for(i=0;i<n&&i<CT_N;i++){int *a=sR111A[i],lv;if(!sR110Init[i]||Port_TargetHuman(i))continue;lv=ai_r110_clamp(sR110Lv[i],1,5);
  {int sd=Port_Team(i);if(sd>=0&&sd<8&&lead[sd]<0)lead[sd]=i;}
  if(sR117Key[i]>=0&&sR117Key[i]<CT_R117_BOOKS){int any=0;for(k=0;k<16;k++)any|=sR117Cnt[i][k];if(any){ai_r117_book_add(&sR117Book[sR117Key[i]],sR117Cnt[i]);sR117BookDirty=1;}}
  sR117S[lv][0]++;sR117S[lv][1]+=a[0];sR117S[lv][2]+=a[1];sR117S[lv][3]+=a[3];sR117S[lv][4]+=a[9];sR117S[lv][5]+=a[10];
  sR117S[lv][6]+=a[11];sR117S[lv][7]+=a[12];sR117S[lv][8]+=a[24]>0;sR117S[lv][9]+=a[25];sR117S[lv][10]+=a[8];
  sR117S[lv][11]+=a[26];sR117S[lv][12]+=a[27];sR117S[lv][13]+=a[28];sR117S[lv][14]+=a[29]; /* Round 118 */
  f=fopen("bt3_cpu_audit_r118.tsv","a");
  if(f){BtlActJChr *x=BtlChar_Get(i);BtlActJMember *xm=x?BtlMember_GetActive(x):0;int rs=-1;
   for(j=0;j<n&&j<CT_N;j++)if(Port_Team(j)!=Port_Team(i)&&sR110Init[j]){rs=Port_TargetHuman(j)?0:sR110Lv[j];break;}
   fseek(f,0,SEEK_END);if(ftell(f)==0)fprintf(f,"step\tband\tchara\tactor\tside_won\trival_step\tsecs\tdef_tries\tdef_ok\twith_read\treads_x2\treads_max\topenings\tpunish_try\tpunish_ok\tblocked_str_try\tblocked_str_ok\tbook_seed_q8\tbook_reads\tnew_win_try\tnew_win_ok\n");
   fprintf(f,"%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\n",lv,ct_band(i),xm?(int)xm->chara:-1,i,win<-1?-1:(win==Port_Team(i)),rs,(ct_now()-sR113T0)/30,
    a[0],a[1],a[3],a[9],a[10],a[8],a[11],a[12],a[26],a[27],a[24],a[25],a[28],a[29]);fclose(f);}}
 ct_r117_book_save();
 /* step against step: the first CPU of each side against the others' */
 if(win>=-1){ct_r117_matrix_io(0);
  for(i=0;i<8;i++)for(j=i+1;j<8;j++)if(lead[i]>=0&&lead[j]>=0){int sa=ai_r110_clamp(sR110Lv[lead[i]],1,5),sb=ai_r110_clamp(sR110Lv[lead[j]],1,5);
   ai_r117_matrix_add(&sR117M,sa,sb,win==i?1:win==j?0:-1);}
  ct_r117_matrix_io(1);}
 if(n==2&&lead[Port_Team(0)&7]==0&&lead[Port_Team(1)&7]==1&&Port_Team(0)!=Port_Team(1)){int sa=ai_r110_clamp(sR110Lv[0],1,5),sb=ai_r110_clamp(sR110Lv[1],1,5),t0=Port_Team(0),t1=Port_Team(1);
  ct_r118_matrix_io(0);if(sa>=sb)ai_r118_matrix_add(&sR118M,sa,sb,win==t0?1:win==t1?0:-1);else ai_r118_matrix_add(&sR118M,sb,sa,win==t1?1:win==t0?0:-1);ct_r118_matrix_io(1);} /* Round 118: 1 v 1 only */
 sR117Fights++;
 /* the report */
 f=fopen("bt3_cpu_informe.txt","w");if(!f)return;
 {int a,b,crash=0,hang=0;FILE *h;
  fprintf(f,"INFORME DE LA CPU (ronda 118; la fecha es la del archivo)\n\nPeleas en esta sesion: %d\n",sR117Fights);
  {int st=Port_Setting("cpu_ladder",7);fprintf(f,"Escalera: %s\n",st==7?"segun la dificultad (Muy facil 1 ... Muy dificil 5)":st==6?"automatica dentro de la dificultad":st==0?"apagada":"escalon fijo");}
  fprintf(f,"\nCOMO PELEA CADA ESCALON (esta sesion)\n");
  for(a=1;a<=5;a++){long long *s=sR117S[a];if(!s[0])continue;
   #define R117T(v) (int)((v)*10/s[0]/10),(int)((v)*10/s[0]%10)
   fprintf(f,"  Escalon %d: %d luchadores | defensa %d%% | lecturas %d.%d por pelea (x2: %d.%d, al maximo: %d.%d) | aperturas %d.%d | castigos %d.%d por pelea, aciertan %d%% | empezo con su libro el %d%% de las veces, %d lecturas salieron del libro\n",
    a,(int)s[0],(int)(s[1]?s[2]*100/s[1]:0),R117T(s[3]),R117T(s[4]),R117T(s[5]),R117T(s[10]),R117T(s[6]),(int)(s[6]?s[7]*100/s[6]:0),(int)(s[8]*100/s[0]),(int)s[9]);
   fprintf(f,"             castigo tras tu combo bloqueado: %d.%d intentos por pelea, aciertan %d%% | ventanas nuevas (ki, vanish, aterrizaje, tecnica pegada): %d.%d por pelea, aciertan %d%%\n",
    R117T(s[11]),(int)(s[11]?s[12]*100/s[11]:0),R117T(s[13]),(int)(s[13]?s[14]*100/s[13]:0)); /* Round 118 */
   #undef R117T
   }
  fprintf(f,"\nESCALON CONTRA ESCALON (solo 1 contra 1, empate = medio punto; objetivo Gemini: igual = 45-55%%, +1 = 58-64%%, +2 = 68-76%%, +3 = 78-86%%, +4 = 88-94%%)\n");
  ct_r118_matrix_io(0);
  for(a=5;a>=1;a--)for(b=a;b>=1;b--){int tot=ai_r118_matrix_total(&sR118M,a,b),r=ai_r118_matrix_rate_x10(&sR118M,a,b),v=ai_r118_matrix_verdict(&sR118M,a,b);if(!tot)continue;
   if(r<0)fprintf(f,"  %d contra %d: %d peleas (hacen falta 20)\n",a,b,tot);
   else fprintf(f,"  %d contra %d: %d peleas (%d empates), el %d puntua el %d.%d%% -> %s\n",a,b,tot,sR118M.draws[a][b],a,r/10,r%10,v==1?"bien":v==2?"demasiado igualado":v==3?(a==b?"desequilibrado":"demasiado aplastante"):"sin datos");}
  {int any=0;for(a=1;a<=5;a++)for(b=1;b<=5;b++)any|=ai_r118_matrix_total(&sR118M,a,b);if(!any)fprintf(f,"  (todavia ninguna pelea 1 contra 1 desde la ronda 118)\n");}
  {int books=0,k2;for(k2=0;k2<CT_R117_BOOKS;k2++)books+=sR117Book[k2].fights>0;fprintf(f,"\nLIBROS DE RIVALES: la CPU recuerda como abren %d rivales (bt3_cpu_reads.txt)\n",books);}
  ct_r126_report(f); /* Round 126 */
  ct_l129_report(f); /* Round 129 */
  ct_r133_report(f); /* Round 133 */
  h=fopen("bt3_crash_history.txt","r");if(h){char ln[256];while(fgets(ln,sizeof(ln),h))if(ln[0]=='='&&ln[1]=='='){int q,c2=0,h2=0;for(q=0;ln[q]&&ln[q+4];q++){if(ln[q]=='c'&&ln[q+1]=='r'&&ln[q+2]=='a'&&ln[q+3]=='s'&&ln[q+4]=='h')c2=1;if(ln[q]=='h'&&ln[q+1]=='a'&&ln[q+2]=='n'&&ln[q+3]=='g')h2=1;}crash+=c2;hang+=!c2&&h2;}fclose(h);}
  fprintf(f,"\nESTABILIDAD (peleas automaticas, historial completo): %d cierres por fallo y %d cuelgues, el juego volvio a abrirse solo (bt3_crash_history.txt)\n",crash,hang);}
 fclose(f);}
static void ct_r111_report(void){int i,b;if(sR111Reported)return;sR111Reported=1;
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){int *a=sR111A[i],tk,u=0;if(!sR110Init[i]||sR110Lv[i]<=1)continue;tk=a[20]+a[21]+a[23];for(b=0;b<16;b++)u+=(sR111Uniq[i]>>b)&1;
  fprintf(stderr,"bt3: cpu def_audit actor=%d step=%d tries=%d ok=%d decisions=%d at_cap_no_read=%d with_read=%d\n",i,sR110Lv[i],a[0],a[1],a[22],a[2],a[3]);
  fprintf(stderr,"bt3: cpu react_audit actor=%d step=%d avg_def_t=%d avg_gen_t=%d zero_t=%d\n",i,sR110Lv[i],a[4]?a[5]/a[4]:-1,a[16]?a[6]/a[16]:-1,a[7]);
  fprintf(stderr,"bt3: cpu learn_audit actor=%d openings=%d uniq=%d reads_x2=%d reads_max=%d\n",i,a[8],u,a[9],a[10]);
  fprintf(stderr,"bt3: cpu punish_audit actor=%d open_try=%d open_hit=%d ki_try=%d zbd=%d\n",i,a[11],a[12],a[13],a[15]);
  fprintf(stderr,"bt3: cpu hitwin_audit actor=%d wins=%d mine=%d ally_only=%d whiff=%d\n",i,a[17],a[18],a[19],a[17]-a[18]-a[19]);
  fprintf(stderr,"bt3: cpu stance_audit actor=%d plan_atk=%d plan_def=%d plan_wat=%d ev_active_pct=%d\n",i,a[20],a[21],a[23],tk?a[14]*100/tk:0);
  /* Round 113: stderr is lost when the game starts from its launcher: one line per CPU fighter in bt3_cpu_audit.tsv */
  {FILE *f=fopen("bt3_cpu_audit.tsv","a");BtlActJChr *x=BtlChar_Get(i);BtlActJMember *xm=x?BtlMember_GetActive(x):0;
   if(f){fseek(f,0,SEEK_END);if(ftell(f)==0)fprintf(f,"fights\tstep\tband\tchara\tactor\tplayer_won\tsecs\tdef_tries\tdef_ok\tdef_decisions\tat_cap_no_read\twith_read\tavg_def_t\tavg_gen_t\tzero_t\topenings\tuniq\treads_x2\treads_max\tpunish_try\tpunish_ok\tki_try\tzbd\thitwin\tmine\tally_only\tplan_atk\tplan_def\tplan_wat\tev_active_pct\n");
    fprintf(f,"%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\n",
     sR110Lad.total_fights,sR110Lv[i],ct_band(i),xm?(int)xm->chara:-1,i,sR113PWon,(ct_now()-sR113T0)/30,a[0],a[1],a[22],a[2],a[3],a[4]?a[5]/a[4]:-1,a[16]?a[6]/a[16]:-1,a[7],a[8],u,a[9],a[10],a[11],a[12],a[13],a[15],a[17],a[18],a[19],a[20],a[21],a[23],tk?a[14]*100/tk:0);fclose(f);}}}
}
/* The fight is over: the ladder moves (only fights with a person; never auto battles, net or replays). */
static void ct_r110_end(void){int n=BtlChar_GetCount(),t,h=-1,alive=0,before;extern int Port_AutoBattleRunning(void);
 if(sR110Ended||n<2||Port_Setting("cpu_ladder",7)<=0||Port_AutoBattleRunning()||Port_NetActive()||BattleReplay_IsActive())return;
 for(t=0;t<n&&t<CT_N;t++)if(Port_TargetHuman(t)){h=t;break;}
 if(h<0)return;sR110Ended=1;
 {long long hp[2]={0,0},mx[2]={0,0};int al[2]={0,0};
  for(t=0;t<n&&t<CT_N;t++){BtlActJChr *x=BtlChar_Get(t);BtlActJGauge *xg=x?BtlMember_GetActiveGauge(x):0;int sd=Port_Team(t)==Port_Team(h)?0:1;
   if(!x||!xg)continue;if(!BtlChar_IsDead(x)&&xg->health>0){al[sd]=1;hp[sd]+=xg->health;}mx[sd]+=ct_read(xg,4)>0?ct_read(xg,4):1;}
  if(al[0]&&al[1])alive=hp[0]*(mx[1]>0?mx[1]:1)>=hp[1]*(mx[0]>0?mx[0]:1); /* time out: the side with more health left */
  else alive=al[0];}
 sR113PWon=alive;ct_r110_load();before=sR110Lad.current_level;
 {int st=Port_Setting("cpu_ladder",7);sR110Lad.fixed_level=(st>=1&&st<=5)?st:0;
  if(st==6){ /* Round 117: up after 2 player wins in a row, down after 3 CPU wins in a row, inside the difficulty's range */
   int b=2,nl;for(t=0;t<n&&t<CT_N;t++)if(t!=h&&Port_Team(t)!=Port_Team(h)){b=ct_band(t);break;}
   sR110Lad.total_fights++;if(alive){sR110Lad.player_win_streak++;sR110Lad.cpu_win_streak=0;}else{sR110Lad.cpu_win_streak++;sR110Lad.player_win_streak=0;}
   {int lo=b<1?1:b;before=ai_r110_clamp(before,lo,b+1);}
   nl=ai_r117_step_auto(b,before,sR110Lad.player_win_streak,sR110Lad.cpu_win_streak);
   if(nl!=before){sR110Lad.player_win_streak=0;sR110Lad.cpu_win_streak=0;}
   sR110Lad.current_level=nl;}
  else ai_r110_ladder_after_fight(&sR110Lad,!alive);}
 ai_r110_ladder_save("bt3_cpu_ladder.txt",&sR110Lad);
 {int b=-1;for(t=0;t<n&&t<CT_N;t++)if(t!=h&&Port_Team(t)!=Port_Team(h)){b=ct_band(t);break;}
  fprintf(stderr,"bt3: cpu ladder_fight step=%d band=%d p_won=%d streak=%d fights=%d\n",before,b,alive,sR110Lad.player_win_streak-sR110Lad.cpu_win_streak,sR110Lad.total_fights);}
 fprintf(stderr,"bt3: cpu ladder: %s; step %d -> %d (%d fights)\n",alive?"the player won":"the CPU won",before,sR110Lad.current_level,sR110Lad.total_fights);}
/* Clashes (Power / Blast / Speed Impact): the CPU's mash count in percent (100 = as before), btl_char_flag_clash.c. */
int Port_R110ClashPct(int actor,int beam){const AiR110Lv *L;int lv,p,sp;
 if(actor<0||actor>=CT_N||Port_NetActive()||BattleReplay_IsActive())return 100;lv=ct_r110_lv(actor);if(lv<=1)return 100;L=ct_r110_tab(lv);
 if(beam)return ai_r110_clash_pct(ai_r110_clash_blast_x1000(L,ct_rand(actor,0x110Eu,256)));
 p=ai_r110_clash_pct(ai_r110_clash_power_x1000(L,ct_rand(actor,0x110Fu,256)));sp=ai_r110_clamp(ai_r110_clash_speed_pps_x10(L)*100/60,75,150);return (p+sp)/2;}
static int ct_reaction_delay(int who,int *miss){
 static const int lo[5]={20,16,11,7,6},hi[5]={34,28,14,9,8},mp[5]={65,50,35,20,10}; /* Round 28: human reaction times; round 68: Very Hard 6-8 ticks (Phillip, the Melee AI that plays like a person: 13-21 frames at 60) */
 int mode=Port_Setting("cpu_reaction_humanize",1),b,l,h,m,d;CtBrain *s=&sCtB[who];
 if(miss)*miss=0;
 if(mode<=0)return 0;
 b=ct_band(who);l=lo[b];h=hi[b];m=mp[b];
 if(mode>=2){l=l*3/2;h=h*3/2;m+=10;}
 if(s->adrenUntil&&!ct_due(s->adrenUntil)){l=3;h=6;}
 d=l+ct_rand(who,0x7E1u,h-l+1);
 if(s->hpPct<50)d+=(50-s->hpPct)/10;
 if(b<=2)d+=ai_reaction_pressure_add(s->hpPct,s->cornerSince!=0); /* Round 78: keep Hard/VH sharp when cornered */
 if(s->plan==4&&b<4){d+=2;m+=10;} /* Round 10: under pressure (survive plan) people slip, except at max difficulty */
 if(miss)*miss=ct_chance(who,0x7E2u,m);
 return d;
}
/* ---- action history: never the same evasive more than twice in a row (humanizer), never the same action more
   than twice within 150 ticks (personality) ---- */
static int ct_is_evasive(int a){return a==0x1B||a==0x1C||a==0x1D||(a>=0x20&&a<=0x24)||a==0x33;}
static int ct_act_ok(int who,int act){
 CtBrain *s;int k,n=0,now;
 if(act>=0x25&&act<=0x2A)return 0; /* air recover, never an attack */
 if(who<0||who>=CT_N)return 1;s=&sCtB[who];now=ct_now();
 if(Port_FollowBusy&&Port_FollowBusy(who))return 0; /* Round 132: after the one it threw */
 if(Port_TeamPlayBusy&&Port_TeamPlayBusy(who))return 0; /* Round 131: in a team chase, or on its way to a fallen teammate */
 /* Round 57 (logged: MAX POWER entered with 100000 ki for a 100000 ultimate, faded with 20000..60000): in MAX POWER
    the CPU's own dashes ate the ultimate's ki. No dash then unless 25000 ki are left over the ultimate's cost. */
 if(act==0x34&&who<BtlChar_GetCount()){BtlActJChr *mc=BtlChar_Get(who);BtlActJGauge *mg=mc?BtlMember_GetActiveGauge(mc):0;
  if(mc&&mg&&BtlChar_TestFlag(mc,6)){int uc=BtlSuper_GetKiCost(mc,4);if(uc>0&&ct_read(mg,12)<uc+25000)return 0;}}
 if(Port_Setting("cpu_reaction_humanize",1)>0&&ct_is_evasive(act)&&s->lastEvade==act&&s->evadeRun>=2)return 0;
 if(Port_Setting("cpu_personality",1)){for(k=0;k<4;k++)if(s->histAct[k]==act+1&&now-s->histAt[k]>=0&&now-s->histAt[k]<150)n++;if(n>=2)return 0;}
 if(!ct_r110_act_ok(who,act))return 0; /* Round 110: what keeps failing is used less */
 return 1;
}
static void ct_note(int who,int act){
 CtBrain *s;if(who<0||who>=CT_N)return;s=&sCtB[who];ct_r110_note(who,act);ct_r133_note(who,act); /* Rounds 110, 133 */
 s->histAct[s->histPos&3]=act+1;s->histAt[s->histPos&3]=ct_now();s->histPos=(s->histPos+1)&3;
 if(ct_is_evasive(act)){if(s->lastEvade==act)s->evadeRun++;else{s->lastEvade=act;s->evadeRun=1;}}
}
static int ct_queue(BtlActJChr *c,int who,int act){if(!ct_act_ok(who,act))return 0;BtlAct_SetQueue(c,0,act);ct_note(who,act);return 1;}
/* ---- input-hold layer (P0) ---- */
static int ct_hold_active(int who){CtBrain *s;int now;if(who<0||who>=CT_N)return 0;s=&sCtB[who];now=ct_now();
 return (s->holdButtons&&now<s->holdUntil&&now>=s->holdStart)||(s->press&&now<s->pressEnd)||s->cbStep<s->cbN;}
static int ct_holding(int who,unsigned b){CtBrain *s;if(who<0||who>=CT_N)return 0;s=&sCtB[who];return (s->holdButtons&b)&&!ct_due(s->holdUntil);}
static void ct_hold_cancel(int who){if(who<0||who>=CT_N)return;sCtB[who].holdButtons=0;sCtB[who].press=0;sCtB[who].pressEnd=0;sCtB[who].cbN=0;sCtB[who].cbStep=0;sCtB[who].cbAt=0;sCtB[who].flankUntil=0;}
/* Holds `buttons` for minF..maxF ticks (never more than CT_HOLD_MAX). Flags: CT_HOLD_EXCLUSIVE replaces the AI's
   word and stick, otherwise the buttons are added; UNTIL_KI_FULL, CANCEL_ON_HIT, CANCEL_ON_THREAT end it early;
   UNTIL_ENEMY_TECH_END ends it 6 ticks after the target's technique. Hitstun / getting up always cancels. */
static int ct_hold(int who,unsigned buttons,int minF,int maxF,int flags){
 CtBrain *s;BtlActJChr *c;BtlActJGauge *g;int now;
 if(who<0||who>=CT_N||!buttons||!Port_Setting("cpu_input_hold",1))return 0;
 if(minF<1)minF=1;if(maxF>CT_HOLD_MAX)maxF=CT_HOLD_MAX;if(minF>maxF)minF=maxF;
 s=&sCtB[who];now=ct_now();
 s->holdButtons=buttons;s->holdStart=now;s->holdUntil=now+minF+ct_rand(who,0x401u^buttons,maxF-minF+1);s->holdFlags=flags;
 c=who<BtlChar_GetCount()?BtlChar_Get(who):0;g=c?BtlMember_GetActiveGauge(c):0;s->holdHp=g?g->health:0;s->holdTgt=Port_CamTarget(who);
 return 1;
}
/* `count` presses of `buttons` (down on alternate ticks, as the AI pad's "press"), starting `delay` ticks later. */
static int ct_press_after(int who,unsigned buttons,int count,int delay){
 CtBrain *s;int now;
 if(who<0||who>=CT_N||!buttons||count<=0||!Port_Setting("cpu_input_hold",1))return 0;
 if(delay<0)delay=0;if(delay>60)delay=60;if(count>20)count=20;
 s=&sCtB[who];now=ct_now();s->press=buttons;s->pressStart=now+delay;s->pressEnd=s->pressStart+count*2;
 return 1;
}
static int ct_press(int who,unsigned buttons,int count){return ct_press_after(who,buttons,count,0);}
static int ct_threat(int who){CtBrain *s=&sCtB[who];
 if(!s->sensed||s->tgt<0)return 0;
 if(s->d<=25.0f&&(ct_melee_act(s->eAct)||BtlAct_IsTechniqueId(s->eAct)))return 1;
 return s->closing>0.8f&&s->d<30.0f;}
/* ---- Round 27al: expert combo routes (SuperCombo BT3 Offense: Strings; pro footage) ----
   Buttons: RUSH = Square, BLAST = Triangle (Ki), UP / DOWN on the stick. A press step taps its buttons `cnt` times
   on alternate ticks, a hold step keeps them down `cnt` ticks (a charged smash), a super step fires the Blast 2. */
#define CB_PRESS 0
#define CB_HOLD 1
#define CB_SUPER 2
#define CT_BTN_UP 0x10u
#define CT_BTN_DOWN 0x20u
static const char *const kCbName[8]={"rush > rushing technique","rush > heavy finish > Blast 2","lift strike > air combo",
 "ground slash > dragon tornado","full power smash > dragon smash","rush > technique > second rush",
 "ground slash > tornado > technique > Blast 2","full smash > dragon smash > technique"};
static int ct_super(BtlActJChr *c,int who,int ult);
static void ct_cb_add(CtBrain *s,unsigned b,int cnt,int kind,int gap){
 if(s->cbN<6){s->cbBtn[s->cbN]=b;s->cbCnt[s->cbN]=(signed char)cnt;s->cbKind[s->cbN]=(signed char)kind;s->cbGap[s->cbN]=(signed char)gap;s->cbN++;}}
/* Round 44b: UCB1 in integers (no float from long long: the port has no __floatdidf). Percent of success plus an
   exploration bonus that shrinks as an option is tried: sqrt(log2(all tries) * 2000 / its tries). An option never
   tried scores 160; a well-tried one its success rate (0..100) plus a few points. */
static int ct_isqrt(unsigned v){unsigned r=0,b=1u<<30;while(b>v)b>>=2;while(b){if(v>=r+b){v-=r+b;r=(r>>1)+b;}else r>>=1;b>>=2;}return (int)r;}
static int ct_ucb(int ok,int tries,int total){int lg=1;unsigned tt=(unsigned)(total>2?total:2);
 if(tries<=0)return 160;while(tt>>=1)lg++;return ok*100/tries+ct_isqrt((unsigned)(lg*2000/tries));}
/* Round 69: the rival model inside a fight (bigrams of its action classes, as seen by each CPU fighter: 16 x 16 u8,
   a full cell halves its row). Very Hard reads it: a rival that tends to attack next is not walked into with a
   route, a rival that tends to guard next meets a smash. Reset at every fight start; offline only (the brain is). */
static uint8_t sCtBig[CT_N][16][16];
static AiHabitQ8 sCtHabit[CT_N]; /* Round 80: 8x8 compressed bigram + unigram fallback */
static int sR130Rt[CT_N][9],sR130RtTgt[CT_N]; /* Round 130: drops in a row by route, [8] of any route, against sR130RtTgt - 1 */
static int sR80RangeSkip[CT_N], sR80GuardSeen[CT_N], sR80GrabTry[CT_N];
static int sR80SupDmg0[CT_N], sR80SupAct[CT_N], sR80HabitCd[CT_N];
static int sR80cHabitRec[CT_N], sR80cHabitHit[CT_N], sR80cGuardAny[CT_N];
static struct { int act, cnt; } sR80cNear[32];
static int sCtDmgK[CT_N][3];
static int ct_r69_cls(int a){return ai_act_class(a,BtlAct_IsAttackId(a),ct_in_hitstun(a),ct_is_down(a),ct_flying(a),ct_is_evasive(a),BtlAct_IsTechniqueId(a));}
/* Round 67 (after Sparking! Zero's strategy switch): an event stance for 35-50 ticks. Landing a route or a hit
   presses (routes more likely), a whiff covers (ki blasts), a hit taken defends. A Q8 factor on the chance of an
   intent (0 melee, 1 ki, 2 defence), from Hard up, offline only (the brain is). */
static void ct_stance_set(CtBrain *s,int st,int ticks,int now){s->stance=st;s->stanceUntil=now+ticks;}
static int ct_stance_pct(CtBrain *s,int pct,int intent){int left=s->stanceUntil-ct_now(),v,who=(int)(s-sCtB),q;
 if(!Port_Setting("cpu_event_stance",1))return pct;
 q=ai_stance_mult_q8(s->stance,left>0?left:0,intent);
 if(who>=0&&who<CT_N&&ct_r110_lv(who)>1)q=ai_r111_combine_stance_plan_q8(sR111Plan[who],left>0?q:0,left,intent); /* Round 111: plan of 10 s + event stance */
 v=pct*q/256;return v>95?95:v<0?0:v;}
/* Round 86 (r83c: 51 routes landed, none followed up): after a route lands, a rival knocked away and still reeling
   is chased with a Dragon Dash into a rush, as players do; once per landed route. */
static int sR86ChaseAt[CT_N],sR86Chases[CT_N],sR91FreeAt[CT_N];
static void ct_r86_chase(int who,CtBrain *s,BtlActJChr *c,int now){
 int at=sR86ChaseAt[who],own;
 if(!at)return;
 if(now-at>180){sR86ChaseAt[who]=0;sR91FreeAt[who]=0;return;}
 /* Round 91: the window opens when the fighter itself is free again (its rushing technique over) */
 own=BtlAct_GetCurrent(c);
 if(s->holdButtons||s->press||BtlAct_IsAttackId(own)||BtlAct_IsTechniqueId(own)||ct_in_hitstun(own)){sR91FreeAt[who]=0;return;}
 if(!sR91FreeAt[who])sR91FreeAt[who]=now?now:1;
 if(!s->sensed)return;
 {int win=ct_r97_q(who,2,60);if(win<8)win=8; /* Round 97: tuned window */
 if(now-sR91FreeAt[who]>win){sR86ChaseAt[who]=0;sR91FreeAt[who]=0;return;}
 if(!ai_r91_chase_ok((now-sR91FreeAt[who])*60/win,now-at,(int32_t)s->d,ct_in_hitstun(s->eAct)))return;}
 {int stage=-1; /* Round 101 C: a Blast 2 to finish a reeling rival far away, or the Dragon Homing as before */
  if(ct_r101_ok(who,2)){AiR101StageIn in;BtlActJGauge *mg=BtlMember_GetActiveGauge(c);int k,cost=0,fast=0;
   memset(&in,0,sizeof(in));
   for(k=2;k<4;k++)if(BtlAct_CanUseTechnique(c,k)){int a=BtlAct_GetTechniqueAction(c,k),kc=BtlSuper_GetKiCost(c,k);if(a>0&&!(a>=0x11B&&a<=0x120)&&kc>0&&(!cost||kc<cost)){cost=kc;fast=1;}}
   in.dist_q8=(int32_t)(s->d*256.0f);in.ticks_since_knockback=(uint16_t)(now-at>60000?60000:now-at);in.my_ki=mg?ct_read(mg,12):0;in.b2_cost=cost;
   in.opp_hp_pct=s->eHpPct;in.opp_in_knockback=(uint8_t)ct_in_hitstun(s->eAct);in.opp_recovered=(uint8_t)!ct_in_hitstun(s->eAct);in.b2_is_fast=(uint8_t)fast;
   in.diff=(uint8_t)ct_band(who);in.p_min_ki_homing_q8=77;in.p_chase_max_ticks_q8=52*256;in.p_b2_finish_bias_q8=ct_r97_q(who,9,128);if(in.p_b2_finish_bias_q8>250)in.p_b2_finish_bias_q8=250;in.rng=ct_r101_rng(who,0x101Cu);
   stage=ai_r101_multistage_decide(&in);
   if(stage==AI_R101_STAGE2_FINISH_B2&&ct_super(c,who,0)){sR86ChaseAt[who]=0;sR91FreeAt[who]=0;ct_r101_begin(who,2);
    if(sR101Tries[who][2]<=6)fprintf(stderr,"bt3: cpu r101: actor%d finishes the knocked-away rival with a Blast 2 (d=%d, rival %d%%)\n",who,(int)s->d,s->eHpPct);return;}}
 sR86ChaseAt[who]=0;sR91FreeAt[who]=0;
 if(ct_queue(c,who,0x34)){if(stage==AI_R101_STAGE2_HOMING)ct_r101_begin(who,2);ct_press_after(who,CT_BTN_RUSH,3+ct_rand(who,0x86Cu,3),8);sR86Chases[who]++;
  if(sR86Chases[who]<=12)fprintf(stderr,"bt3: cpu combo: actor%d r86 chases the route (d=%d, rival action 0x%X)\n",who,(int)s->d,s->eAct);}}
}
/* Round 89 (learning v2): a route is judged by what it really did. A landing that took 8% of the rival's health or
   more counts double; a drop that the rival punished (3% or more of this fighter's health within 2 s) counts as a
   second failure. Both feed the UCB1 route weights (cbOk / cbTry), so each fighter keeps what works for it. */
static int sR89DropAt[CT_N],sR89DropHp[CT_N],sR89DropMax[CT_N],sR89DropRoute[CT_N],sR89Said[CT_N],sR89StartHp[CT_N];
static void ct_r89_punish_check(int who,CtBrain *s,BtlActJGauge *g,int now){
 int at=sR89DropAt[who],loss;
 if(!at||!g||sR89DropMax[who]<=0)return;
 if(now-at>60){sR89DropAt[who]=0;return;}
 loss=(int)((long long)(sR89DropHp[who]-g->health)*1000/sR89DropMax[who]);
 if(!ai_r89_punished(now-at,loss))return;
 sR89DropAt[who]=0;if(s->cbTry[sR89DropRoute[who]&7]<60000)s->cbTry[sR89DropRoute[who]&7]++;
 if(sR89Said[who]++<8)fprintf(stderr,"bt3: cpu learn: actor%d r89 %s was punished (%d.%d%% in %d ticks): weighs less\n",who,kCbName[sR89DropRoute[who]&7],loss/10,loss%10,now-at);
}
static void ct_combo_step(int who,CtBrain *s,BtlActJChr *c,BtlActJGauge *g,int now,int n){
 int k;BtlActJChr *fe;
 if(who>=0&&who<CT_N)ct_r89_punish_check(who,s,g,now);
 if(who>=0&&who<CT_N&&s->cbStep>=s->cbN)ct_r86_chase(who,s,c,now);
 if(s->cbStep>=s->cbN||s->holdButtons||s->press)return;
 k=s->cbStep;
 if(!s->cbAt){s->cbAt=now+s->cbGap[k];if(!s->cbAt)s->cbAt=1;s->cbDeadline=s->cbAt+20;}
 if(now<s->cbAt)return;
 /* Round 27ao (logs: 16 routes started, 16 dropped at step 1): the confirm was read the tick the presses ended, while
    the fighter was often still closing in. It now waits up to 20 ticks, and the target losing health since the last
    step confirms as well as a hit reaction. */
 if(k>0){BtlActJGauge *fg;int conf;fe=(s->tgt>=0&&s->tgt<n)?BtlChar_Get(s->tgt):0;fg=fe?BtlMember_GetActiveGauge(fe):0;
  conf=fe&&fg&&!BtlChar_IsDead(fe)&&(ct_in_hitstun(BtlAct_GetCurrent(fe))||fg->health<s->cbHp);
  if(!conf){if(fe&&fg&&!BtlChar_IsDead(fe)&&now<s->cbDeadline)return;
   /* Round 67 (log: 47 of 52 drops at step 1; 14 of 18 starts against a rival rushing too, 0x44): a first step that
      met the rival's own attack is a trade, not a whiff. The route is called off without counting as a failure and
      the fighter turns to its defence for a second. */
   if(k==1&&ct_band(who)>=2&&s->sensed&&(s->eAct==0x44||s->eAct==0x12E||ct_melee_act(s->eAct))&&!ct_in_hitstun(s->eAct)){
    if(s->cbTry[s->cbRoute&7])s->cbTry[s->cbRoute&7]--;
    if(s->r67AbortSaid<8){s->r67AbortSaid++;fprintf(stderr,"bt3: cpu combo: actor%d calls off %s at step 1: the rival attacks back (action 0x%X), defends\n",who,kCbName[s->cbRoute&7],s->eAct);}
    s->cbN=s->cbStep=0;s->cbAt=0;s->lrBucket=0;ct_stance_set(s,ST_DEFEND,30,now);return;}
   ct_stance_set(s,ST_COVER,35,now); /* round 67: a whiff covers */
   {const CtR98 *hp=ct_r98_of(s->tgt);if(hp&&s->sensed&&ct_is_guard_act((uint16_t)s->eAct)&&ai_r98_share_q8(hp->pb,AI_R98_PB,0)>=102){ct_stance_set(s,ST_DEFEND,30,now); /* Round 98 */
    if(sR98Said[who]++<3)fprintf(stderr,"bt3: cpu learn: actor%d reads the player (actor%d strikes back after his guard): guards\n",who,s->tgt);}}
   if(k==1&&who>=0&&who<CT_N&&sR130RtTgt[who]==s->tgt+1){sR130Rt[who][s->cbRoute&7]++;sR130Rt[who][8]++;} /* Round 130 */
   fprintf(stderr,"bt3: cpu combo: actor%d drops %s at step %d (no hit to confirm, d=%d, rival action 0x%X)\n",who,kCbName[s->cbRoute&7],k,s->sensed?(int)s->d:-1,s->eAct);s->cbN=s->cbStep=0;s->cbAt=0;s->lrBucket=0;
   if(who>=0&&who<CT_N&&g){sR89DropAt[who]=now?now:1;sR89DropHp[who]=g->health;sR89DropMax[who]=ct_read(g,4);sR89DropRoute[who]=s->cbRoute&7;} /* Round 89 */
   /* Round 91: the rival stepped away: close in again with a dash instead of standing there */
   if(k==1&&s->sensed&&Port_Setting("cpu_route_reclose",1)&&ct_chance(who,0x91C1u,ct_r97_q(who,3,100))&&ai_r91_reclose_ok((int32_t)s->d,ct_melee_act(s->eAct)||s->eAct==0x44||s->eAct==0x12E,ct_band(who))&&ct_queue(c,who,0x34)){
    static int said[CT_N];if(who>=0&&who<CT_N&&said[who]++<6)fprintf(stderr,"bt3: cpu combo: actor%d r91 closes in again after the drop (d=%d)\n",who,(int)s->d);}
   /* Round 73 (competitive play): adapt when step 1 hits a frontal guard (grab 0xB5, low Ground Slash, or side-step). */
   if(s->sensed&&ct_is_guard_act((uint16_t)s->eAct)){int mx=ai_blocked_step1_mix(ct_band(who),(int)s->d,s->backSeen,(unsigned)ct_rand(who,0x73A1u,100));
    if(sBodyWant[who]>ct_now()&&sBodyWant[who]<=ct_now()+60&&Port_Setting("bc_grab",60)>0)mx=1; /* round 202: the grab that opens the Body Change */
    if(mx==1){BtlAct_SetQueue(c,0,0xB5);ct_note(who,0xB5);
     if(s->r44GrabSaid<10){s->r44GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d throws the guard that stopped its combo (d=%d)\n",who,(int)s->d);}}
    else if(mx==2){s->sideStep^=1;ct_queue(c,who,s->sideStep?0x1D:0x1C);}
    else if(mx==3&&s->d<=8.0f){ct_cb_add(s,CT_BTN_DOWN|CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,10);s->cbRoute=3;s->cbStep=0;s->cbAt=0;s->cbHp=fg->health;} /* Round 78: confirm dist + update cbHp */
    else if(mx==3){s->sideStep^=1;ct_queue(c,who,s->sideStep?0x1D:0x1C);}}
   return;}
  s->cbHp=fg->health;}
 s->cbAt=0;s->cbStep++;
 switch(s->cbKind[k]){
  case CB_PRESS:s->press=s->cbBtn[k];s->pressStart=now;s->pressEnd=now+s->cbCnt[k]*2;break;
  case CB_HOLD:s->holdButtons=s->cbBtn[k];s->holdStart=now;s->holdUntil=now+s->cbCnt[k];s->holdFlags=CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT;
   s->holdHp=g?g->health:0;s->holdTgt=s->tgt;break;
  default:/* Round 81: trailing B2 conditional on rival reeling/down/back-turned within range. */
   if(!ai_r81_cond_b2_ok(ct_in_hitstun(s->eAct),ct_is_down(s->eAct),s->backSeen,(int)s->d))break;
   if(!ct_super(c,who,BtlChar_TestFlag(c,6)?1:0)){s->cbN=s->cbStep=0;return;}break; /* 27at: in MAX POWER the ultimate */
 }
 if(k>0&&s->cbStep>=s->cbN){if(s->cbOk[s->cbRoute&7]<60000)s->cbOk[s->cbRoute&7]++;ct_stance_set(s,ST_PRESS,50,now); /* round 67 */
  if(s->lrBucket>0){sLrOk[s->lrBucket-1]++;s->lrBucket=0;}
  if(who>=0&&who<CT_N)sR130Rt[who][s->cbRoute&7]=sR130Rt[who][8]=0; /* Round 130 */
  if(who>=0&&who<CT_N&&Port_Setting("cpu_route_chase",1))sR86ChaseAt[who]=now?now:1; /* Round 86 */
  {BtlActJChr *fe2=(s->tgt>=0&&s->tgt<n)?BtlChar_Get(s->tgt):0;BtlActJGauge *fg2=fe2?BtlMember_GetActiveGauge(fe2):0;int mx=fg2?ct_read(fg2,4):0; /* Round 89 */
   if(fg2&&mx>0&&who>=0&&who<CT_N&&sR89StartHp[who]>0){int dpm=(int)((long long)(sR89StartHp[who]-fg2->health)*1000/mx); /* from the route's start (cbHp moves each step) */
    if(ai_r89_route_bonus(dpm)){int r=s->cbRoute&7;if(s->cbOk[r]<60000)s->cbOk[r]++;if(s->cbTry[r]<60000)s->cbTry[r]++;
     if(who>=0&&who<CT_N&&sR89Said[who]++<8)fprintf(stderr,"bt3: cpu learn: actor%d r89 %s took %d.%d%%: counts double\n",who,kCbName[r],dpm/10,dpm%10);}}}
  fprintf(stderr,"bt3: cpu combo: actor%d lands %s\n",who,kCbName[s->cbRoute&7]);}
}
/* Round 27an (logs: one combo route in two fights; they only ran in punish windows): when the game's own AI starts a
   rush up close, a Normal+ CPU turns it into a combo route (rolled at most every 0.75 s, by ct_combo_pick's odds). */
static int ct_combo_pick(BtlActJChr *c,int who,int ki);
static int ct_combo_native(int who,CtBrain *s){
 BtlActJChr *c;BtlActJGauge *g;int now=ct_now(),act;
 if(now<s->cbCd||!s->sensed||s->d>9.0f||ct_band(who)<2)return 0; /* Round 27ao: from 14, a rush begun that far is still a dash */
 if(!Port_Setting("cpu_expert_combos",1)||!Port_Setting("cpu_input_hold",1)||!ct_gate()||Port_TargetHuman(who))return 0;
 c=BtlChar_Get(who);g=c?BtlMember_GetActiveGauge(c):0;
 if(!c||!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(who))return 0;
 act=BtlAct_GetCurrent(c);if(!ct_idle_act(act)&&act!=0x19)return 0;
 s->cbCd=now+45;
 return ct_combo_pick(c,who,ct_read(g,12));
}
/* Hook from BtlAi_SendInput (btl_ai_seq.c) before the word reaches the fighter. objId is the fighter's object id
   (BtlChar_FindByObjId's key, fighter +0xC); the actor index is the fighter's place in BtlChar_Get. */
static void ct_overlay_body(int objId,unsigned *buttons,float *sx,float *sy);
static int ct_r127_save_stock(int i,int chara,int costume,int stock);static int ct_free(BtlActJChr *c,int who);
#include "mod_r169_neutral.inc" /* Round 169 */
/* Round 27aq: timed for the slow-frame report (weak: the tests link without the port) */
extern unsigned long long Port_NowNs(void) __attribute__((weak));extern void Port_ProfAdd(int,unsigned long long) __attribute__((weak));
void Port_CpuInputOverlay(int objId,unsigned *buttons,float *sx,float *sy){
 unsigned long long t0=Port_NowNs?Port_NowNs():0;ct_overlay_body(objId,buttons,sx,sy);if(Port_NowNs&&Port_ProfAdd)Port_ProfAdd(2,Port_NowNs()-t0);}
static int ct_r208_live(int),ct_r208_steer(int,BtlActJChr*,unsigned*,float*,float*); /* Round 208 */
static void ct_overlay_body(int objId,unsigned *buttons,float *sx,float *sy){
 int i,n,who=-1,now,act;CtBrain *s;BtlActJChr *c;BtlActJGauge *g;
 if(!buttons)return;
 n=BtlChar_GetCount();
 for(i=0;i<n&&i<CT_N;i++){BtlActJChr *o=BtlChar_Get(i);if(o&&ct_read(o,0xC)==objId){who=i;break;}}
 if(who<0)return;
 s=&sCtB[who];if(!ct_r208_live(who)&&!s->holdButtons&&!s->press&&s->cbStep>=s->cbN&&ct_now()>=s->flankUntil&&!((*buttons&CT_BTN_RUSH)&&ct_combo_native(who,s))&&!ct_x_want(who,*buttons))return;
 if(!Port_Setting("cpu_input_hold",1)||!ct_gate()||Port_TargetHuman(who)){ct_hold_cancel(who);return;}
 c=BtlChar_Get(who);g=c?BtlMember_GetActiveGauge(c):0;
 if(!c||!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(who)){ct_hold_cancel(who);return;}
 now=ct_now();act=BtlAct_GetCurrent(c);
 if(act>=0xE1&&act<=0xE5){ct_hold_cancel(who);return;}
 if(ct_r208_live(who)&&!ct_in_hitstun(act)&&ct_r208_steer(who,c,buttons,sx,sy))return;
 if(!ct_r208_live(who)&&ct_x_on(who)){if(ct_x_string(who,s,c,buttons,sx,sy,now,act))return;ct_x_reel(who,s,c,g,buttons,sx,sy,now,act);ct_x_patience(who,s,c,buttons,now,act);} /* Round 169 */
 if(ct_in_hitstun(act)){
  /* A guard keeps its hold through blocked hits; anything else (or a real hit through the guard) ends. */
  int maxHp=ct_read(g,4);
  if(!(s->holdButtons&CT_BTN_GUARD)||act==0xEA||g->health<s->holdHp-(maxHp>0?maxHp/50:0)){ct_hold_cancel(who);return;}
 }
 if(s->holdButtons){
  int drop=0;
  if(now>=s->holdUntil||now<s->holdStart||s->holdUntil-s->holdStart>CT_HOLD_MAX)drop=1;
  else if((s->holdFlags&CT_HOLD_CANCEL_ON_HIT)&&g->health<s->holdHp)drop=1;
  else if((s->holdFlags&CT_HOLD_UNTIL_KI_FULL)&&BtlMember_IsKiFull(c))drop=1;
  else if((s->holdFlags&CT_HOLD_CANCEL_ON_THREAT)&&ct_threat(who))drop=1;
  if(!drop&&(s->holdFlags&CT_HOLD_UNTIL_ENEMY_TECH_END)){
   BtlActJChr *en=(s->holdTgt>=0&&s->holdTgt<n)?BtlChar_Get(s->holdTgt):0;
   if(!en||BtlChar_IsDead(en)||(!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))&&!(ct_r168_def(who)&&ct_r168_live(who)))){if(s->holdUntil>now+6)s->holdUntil=now+6;}
  }
  if(drop)s->holdButtons=0;
  else if(s->holdFlags&CT_HOLD_EXCLUSIVE){*buttons=s->holdButtons;if(sx)*sx=0.0f;if(sy)*sy=0.0f;}
  else *buttons|=s->holdButtons;
 }
 if(s->press&&now>=s->pressStart){
  if(now>=s->pressEnd||s->pressEnd-s->pressStart>CT_HOLD_MAX)s->press=0;
  if(s->press&&now>=s->pressStart&&now<s->pressEnd){*buttons&=~CT_BTN_FACE;if(((now-s->pressStart)&1)==0)*buttons|=s->press;}
 }
 ct_combo_step(who,s,c,g,now,n); /* Round 27al: the next step of a combo route, hit-confirmed */
 /* Round 27ap: flanking. Sideways on the stick circles the locked target (heading = atan2(x,-y) + camera yaw);
    nothing is pressed meanwhile, so the fighter walks round instead of attacking into the target's front. */
 if(now<s->flankUntil&&!s->holdButtons&&!s->press&&s->cbStep>=s->cbN){*buttons&=~CT_BTN_FACE;if(sx)*sx=s->flankDir?0.8f:-0.8f;if(sy)*sy=s->d>11.0f?-0.6f:0.0f;} /* 27aq: a spiral in (sideways alone only circled) */
 else if(!s->holdButtons&&!s->press&&s->cbStep>=s->cbN&&!ct_r208_live(who))ct_x_overlay(who,s,c,g,buttons,sx,sy,now,act); /* Round 169 */
}
/* Ki charge as a held CHARGE button (the charge handler ends the moment CHARGE is released, so a queued 0x37
   dies at once). With cpu_input_hold 0 the old one-shot queue is kept when `fallback` is set. */
static int ct_charge(BtlActJChr *c,int who,int minF,int maxF,int flags,int fallback){
 if(ct_hold(who,CT_BTN_CHARGE,minF,maxF,flags|CT_HOLD_EXCLUSIVE)){ct_note(who,0x37);return 1;}
 if(fallback){BtlAct_SetQueue(c,0,0x37);return 1;}
 return 0;
}
static int ct_guard(BtlActJChr *c,int who,int minF,int maxF,int flags){
 if(ct_hold(who,CT_BTN_GUARD,minF,maxF,flags|CT_HOLD_EXCLUSIVE)){ct_note(who,0x38);return 1;}
 BtlAct_Request(c,0x38);return 1;
}
/* Distance (squared) to the actor's enemy target, 1e12 when it has none. */
static float ct_dist2(int who,int *outTgt){
 int tgt=Port_CamTarget(who);BtlActJChr *c,*en;float *p1,*p2,dx,dy,dz;
 if(outTgt)*outTgt=-1;
 if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(who,tgt))return 1e12f;
 c=BtlChar_Get(who);en=BtlChar_Get(tgt);if(!c||!en||BtlChar_IsDead(en))return 1e12f;
 p1=(float*)BtlChar_GetPos(c);p2=(float*)BtlChar_GetPos(en);if(!p1||!p2)return 1e12f;
 if(outTgt)*outTgt=tgt;dx=p1[0]-p2[0];dy=p1[1]-p2[1];dz=p1[2]-p2[2];return dx*dx+dy*dy+dz*dz;
}
/* A safe moment to transform/fuse: the target is down or getting up, far (>45), or flying away from our combo
   ender (hitstun at >18), or there is no target. */
static int ct_safe_window(int who,int tgt){
 BtlActJChr *en;int ea;float d2;
 if(tgt<0||tgt>=BtlChar_GetCount())return 1;en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))return 1;
 ea=BtlAct_GetCurrent(en);if(ct_is_down(ea))return 1;
 d2=ct_dist2(who,0);if(d2>45.0f*45.0f)return 1;
 return ct_in_hitstun(ea)&&d2>18.0f*18.0f;
}
/* Attack by distance (replaces the old 39/40 placeholders, 0x25..0x2A being air recovery): close, a rush combo
   (RUSH pressed 3..6 times); mid, rush dash 0x34 then RUSH presses; far, vanish attack 0x2B or a charged blast. */
/* Round 27al: picks a combo route by difficulty, by what this fighter is (giants have no Lift Strike / Ground
   Slash), by the target (super armour: a full power smash) and by what has landed this fight (never the same route
   twice in a row; routes that keep dropping lose weight). Normal mostly plain rushing techniques; Hard adds the
   launchers and resets; Very Hard adds Heavy Finish into a Blast 2. */
static int ct_combo_pick(BtlActJChr *c,int who,int ki){
 static const int use0[5]={0,0,50,78,92}; /* Round 80c: raise route start odds to lift melee volume */
 int use[5];{int q;for(q=0;q<5;q++)use[q]=ct_r97_q(who,0,use0[q]);} /* Round 97: tuned per archetype */
 CtBrain *s=&sCtB[who];int band=ct_band(who),md=ct_md(who),w[8]={0,0,0,0,0,0,0,0},k,sum=0,r,rushN,tgtGiant,selfGiant,probe;
 if(!ct_r28_may_melee(who))return 0; /* Round 28: attack tokens */
 /* Round 52/53 (r51 logs: 40 routes dropped at step 1, most with the rival rushing too, action 0x44, or in 0x12E):
    a route is not begun into a trade. A rival that is attacking and not reeling is left to the game's own rush /
    guard; the route starts on the next opening. Forced routes (punish windows) are not held back. */
 if(!s->cbForce&&!ct_l129_on(who)&&band>=2&&s->sensed&&!ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)&&(ct_melee_act(s->eAct)||s->eAct==0x44||s->eAct==0x12E)){
  if(s->r53TradeSaid<6){s->r53TradeSaid++;fprintf(stderr,"bt3: cpu combo: actor%d holds its route: rival is attacking (action 0x%X)\n",who,s->eAct);}
  return 0;}
 if(s->cbStep<s->cbN||(!s->cbForce&&!ct_chance(who,0xA74u,ct_stance_pct(s,md?use[4]:use[band],0))))return 0; /* round 67: event stance */
 /* Round 80 (log: drops step1 35/41 = 85.4%): skip non-forced route if rival is evading or moving out of reach in 3 ticks. */
 if(!s->cbForce&&s->sensed&&band>=2&&s->d>0.0f){int32_t dq=(int32_t)(s->d*256.0f),pq=(int32_t)(s->lastD*256.0f);
  if(s->lastD>0.0f&&!ai_combo_step1_range_ok(dq,pq,11*256,ct_is_evasive(s->eAct))){sR80RangeSkip[who]++;return 0;}}
 /* Round 69/80: 8x8 compressed rival habit model with unigram fallback (threshold Q8 102 ~= 40%). */
 if(!s->cbForce&&s->sensed&&ai_tool_ok(md?4:band,TOOL_BIGRAM)&&Port_Setting("cpu_rival_model",1)){uint8_t pm=7u;int conf=0;
  if(ai_habit_predict(&sCtHabit[who],(uint8_t)ct_r69_cls(s->eAct),102,&pm,&conf)){sR80cHabitHit[who]++;
   if(pm==0u){static int saidB[CT_N];if(saidB[who]<6){saidB[who]++;fprintf(stderr,"bt3: cpu brain: actor%d reads the rival's habit (attacks next, %d%%): lets it come\n",who,conf);}ct_stance_set(s,ST_DEFEND,20,ct_now());return 0;}
   s->r69Guard=(pm==1u);}}
 /* Round 130 (log: 35 of 36 rushes of one fighter hit nothing, 120 s without damage): five drops in a row and it tries
    something else, in turn: its technique, a ki volley, a step to the side. */
 if(!s->cbForce&&sR130RtTgt[who]==s->tgt+1&&sR130Rt[who][8]>=5){int q=ai_r130_other_way(sR130Rt[who][8]),done=0;
  if(q==1)done=ct_super(c,who,0);else if(q==2)done=ki>=20000&&ct_press(who,CT_BTN_BLAST,3);
  else{s->sideStep^=1;done=ct_queue(c,who,s->sideStep?0x1D:0x1C);}
  sR130Rt[who][8]++;if(sR130Rt[who][8]>60)sR130Rt[who][8]=5;
  if(done){static int said[CT_N];if(said[who]++<4)fprintf(stderr,"bt3: cpu combo: actor%d keeps missing actor%d (%d in a row): tries something else\n",who,s->tgt,sR130Rt[who][8]-1);return 1;}}
 if(!s->cbForce&&!ct_l129_on(who)&&ct_r29_learn_skip(who))return 0; /* Round 29: a combo that keeps failing against this rival action waits */
 if(ct_l129_close(c,who,ki)>=0)return 1; /* Round 129: the arbiter chose something else than a route */
 s->cbForce=0;
 tgtGiant=s->sensed&&s->tgt>=0&&Port_ActorIsGiant(s->tgt);selfGiant=Port_ActorIsGiant(who);
 w[0]=58; /* Round 81: rush > rushing technique (57.8% in r80c) */
 if(band>=3){w[5]=14;w[4]=30;if(!selfGiant){w[2]=12;w[3]=10;}} /* Round 81: boost full power smash (50%), lower weak launchers */
 if(md&&ki>=30000)w[1]=14; /* Round 81: conditional B2 ender */
 /* Round 82: on Hard/VH when rival has >=2 ki bars (40000+), bias 80% toward safe un-vanishable rushing technique route. */
 if(band>=3&&s->sensed&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *fe=BtlChar_Get(s->tgt);BtlActJGauge *fg=fe?BtlMember_GetActiveGauge(fe):0;
  if(fg&&ct_read(fg,12)>=40000){w[0]=(w[0]*135)/100;w[1]/=2;w[5]+=8;}} /* Round 86 (r83c: route 0 was 74 of 89): safe variety, the second rush */
 /* Round 27an: the longer pro strings: two launchers / a smash chased into a technique, and on Very Hard a full
    string ending in a Blast 2. */
 if(band>=3)w[7]=16;
 if(md&&ki>=30000&&!selfGiant)w[6]=10;
 if(tgtGiant||(s->sensed&&s->tgt>=0&&ct_r29_armor(who,s->tgt)>=2)){w[4]+=60;w[7]+=20;w[2]=w[3]=w[6]=0;} /* Round 63: heavy smash routes vs giant or super armour */
 /* Round 81b: at d=9..13 only allow fast rush > rushing technique (3 step-1 drops in 32); slow routes wait for d<=9. */
 if(!s->cbForce&&s->sensed&&s->d>9.0f&&s->d<=13.0f){w[1]=w[2]=w[3]=w[4]=w[5]=w[6]=w[7]=0;}
 /* Round 42 (competitive play): a rival guarding face on blocks plain rushes and launchers; a fully charged smash
    or Heavy Finish crushes the guard. Turned away it cannot guard: every route is open (and hits ~20% harder). */
 if(s->sensed&&ct_is_guard_act((uint16_t)s->eAct)&&!s->backSeen){int q;for(q=0;q<8;q++)if(q!=4&&q!=7)w[q]/=4;w[4]+=40;if(band>=3)w[7]+=25;
  /* Round 70 (SuperCombo BT3: charged attacks crush a guard, a low Ground Slash needs a low guard, grabs go through):
     a guard held half a second or more is mixed up: the grab up close, or the low ground slash, besides the smash. */
  if(band>=3&&Port_Setting("cpu_guard_mix",1)){int gt=ct_now()-s->r70GuardAt,e=ai_pick_ender(0,0,gt,1,band,(unsigned)ct_rand(who,0x7A04u,100));
   /* Round 71/80/81b: lower guard-grab threshold from 15->7 ticks at d<=11. */
   sR80GuardSeen[who]++;
   {const CtR98 *hp=ct_r98_of(s->tgt);int gw=ct_r97_q(who,1,7);if(hp&&ai_r98_share_q8(hp->pb,AI_R98_PB,2)>=102)gw=gw*4/7; /* Round 97/98: a player who sits in his guard is grabbed sooner */
   if((e==3||gt>=gw)&&s->d<=11.0f&&sL129Opt[who]<0){sR80GrabTry[who]++;if(ct_queue(c,who,0xB5)){if(s->r70GrabSaid<8){s->r70GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d grabs a guard held %d ticks (d=%d)\n",who,gt,(int)s->d);}return 1;}}
   if(e==2||e==3)w[3]+=20;}}}
 if(s->r69Guard&&!s->backSeen){w[4]+=20;w[7]+=10;s->r69Guard=0;} /* round 69: it tends to guard next: a smash breaks it */
 /* Round 53: a rival turned away takes ~20% more and cannot guard: the long routes that end in a Blast 2 */
 if(s->sensed&&s->backSeen){w[0]+=15;if(ki>=30000)w[1]+=30;if(band>=3)w[7]+=15;}
 /* Round 67 (log: rush > heavy finish > Blast 2 landed 1 of 18, ground slash > tornado > technique > Blast 2 1 of 12):
    against a rival face on with the ki to vanish (2 bars, 40 000), a route that ends in a Blast 2 after a vanishable
    finish is a gift; the safe routes (rush > rushing technique, the second rush, the smashes) take its place. */
 if(band>=3&&s->sensed&&!s->backSeen&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *fe=BtlChar_Get(s->tgt);BtlActJGauge *fg=fe?BtlMember_GetActiveGauge(fe):0;
  if(fg&&ai_pick_ender(ct_read(fg,12)/20000,0,0,1,band,(unsigned)ct_rand(who,0xA79u,100))==0){w[1]/=3;w[6]/=3;w[0]+=8;w[5]+=6;}
  /* Round 98: a player who vanishes most of what comes at him (and has the 2 bars) gets the safe routes */
  {const CtR98 *hp=ct_r98_of(s->tgt);if(hp&&fg&&ct_read(fg,12)>=40000&&ai_r98_ratio_q8(hp->vanU,hp->vanO,64,1024)>=141){w[1]/=3;w[6]/=3;w[0]+=6;w[4]+=6;
   if(sR98Said[who]++<3)fprintf(stderr,"bt3: cpu learn: actor%d reads the player (actor%d vanishes often): no Blast 2 after a vanishable finish\n",who,s->tgt);}}} /* Round 78: only penalize B2 routes when rival has >= 2 bars to vanish */
 if(sR130RtTgt[who]!=s->tgt+1){sR130RtTgt[who]=s->tgt+1;for(k=0;k<9;k++)sR130Rt[who][k]=0;} /* Round 130: a route that keeps missing this rival */
 for(k=0;k<8;k++)if(w[k]>0){w[k]/=ai_r130_cut(sR130Rt[who][k]);if(w[k]<1)w[k]=1;}
 ct_l129_mask(who,w); /* Round 129: the kind of route the arbiter chose */
 {int arch=selfGiant?3:(s->trait&CT_TR_ZONER)?2:(s->trait&CT_TR_RELENTLESS)?0:1;
 for(k=0;k<8;k++){
  if(k==s->cbLast&&s->cbTry[k])w[k]/=3; /* the option anti-repetition system: vary the route */
  w[k]=(w[k]*ai_r81_arch_route_q8(arch,k))>>8; /* Round 81: Q8 archetype band weights */
  {int tot=0,q;for(q=0;q<8;q++)tot+=s->cbTry[q];w[k]=w[k]*(20+ct_ucb((int)s->cbOk[k],(int)s->cbTry[k],tot))/100;} /* Round 44b: UCB1 */
  sum+=w[k];}}
 if(sum<=0)return 0;
 r=ct_rand(who,0xA77u,sum);for(k=0;k<8;k++){if(r<w[k])break;r-=w[k];}if(k>=8)k=0;
 rushN=3+ct_rand(who,0xA76u,2);
 s->cbN=0;s->cbStep=0;s->cbAt=0;probe=ct_l129_route(who,k);
 switch(k){
  case 0:if(probe){ct_cb_add(s,CT_BTN_RUSH,2,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,0);}else ct_cb_add(s,CT_BTN_RUSH,rushN+1,CB_PRESS,0);ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);break;
  case 1:ct_cb_add(s,CT_BTN_RUSH,4,CB_PRESS,0);ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,0,0,CB_SUPER,10);break;
  case 2:ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,0);ct_cb_add(s,CT_BTN_UP|CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,5,CB_PRESS,8);break;
  case 3:ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,0);ct_cb_add(s,CT_BTN_DOWN|CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,10);break;
  case 4:ct_cb_add(s,CT_BTN_RUSH,32,CB_HOLD,0);ct_cb_add(s,CT_BTN_RUSH,4,CB_PRESS,12);break;
  case 6:ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,0);ct_cb_add(s,CT_BTN_DOWN|CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,10);
   ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,0,0,CB_SUPER,10);break;
  case 7:ct_cb_add(s,CT_BTN_RUSH,32,CB_HOLD,0);ct_cb_add(s,CT_BTN_RUSH,4,CB_PRESS,12);ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);break;
  default:ct_cb_add(s,CT_BTN_RUSH,4,CB_PRESS,0);ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,4,CB_PRESS,8);break;
 }
 s->cbRoute=k;s->cbLast=k;if(s->cbTry[k]<60000)s->cbTry[k]++;
 ct_r29_learn_start(who);
 {BtlActJChr *fe=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;BtlActJGauge *fg=fe?BtlMember_GetActiveGauge(fe):0;s->cbHp=fg?fg->health:0;if(who>=0&&who<CT_N)sR89StartHp[who]=s->cbHp;} /* Round 89 */
 ct_note(who,0x70);
 fprintf(stderr,"bt3: cpu combo: actor%d starts %s (d=%d, rival action 0x%X)\n",who,kCbName[k],s->sensed?(int)s->d:-1,s->eAct);
 return 1;
}
static int ct_attack(BtlActJChr *c,int who,float d2){
 {BtlActJMember *am=BtlMember_GetActive(c);if(am&&am->chara==277)return 0;} /* round 27: Raichi never attacks */
 BtlActJGauge *g=BtlMember_GetActiveGauge(c);int ki=g?ct_read(g,12):0;
 /* Round 27ai/27aj/27al: up close a strong CPU runs a real combo route (rushing techniques, launchers, smash into
    Dragon Smash; a charged smash first against super armour), hit-confirmed step by step. */
 if(who<CT_N&&d2<=45.0f*45.0f&&!ct_r28_may_melee(who))return 0; /* Round 28: attack tokens */
 if(d2<=(float)Port_Setting("cpu_combo_start_range",14)*(float)Port_Setting("cpu_combo_start_range",14)&&who<CT_N&&Port_Setting("cpu_expert_combos",1)&&ct_band(who)>=2 /* Round 80b: 10->14 so ai_combo_step1_range_ok filters the closing transition */&&Port_Setting("cpu_input_hold",1)&&ct_combo_pick(c,who,ki))return 1;
 if(d2<=15.0f*15.0f){if(ct_press(who,CT_BTN_RUSH,3+ct_rand(who,0xA71u,4))){ct_note(who,0x70);return 1;}BtlAct_SetQueue(c,0,0x34);return 1;}
 if(d2<=45.0f*45.0f&&who<CT_N&&ct_l129_mid(c,who,ki))return 1; /* Round 129 */
 if(d2<=45.0f*45.0f){BtlAct_SetQueue(c,0,0x34);ct_press_after(who,CT_BTN_RUSH,3+ct_rand(who,0xA72u,4),8);ct_note(who,0x34);return 1;}
 if(ki>=15000&&ct_chance(who,0xA73u,50)&&ct_hold(who,CT_BTN_BLAST,18,32,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT)){ct_note(who,0x105);return 1;}
 BtlAct_SetQueue(c,0,ki>=12000?0x2B:0x34);ct_note(who,ki>=12000?0x2B:0x34);return 1;
}
/* A super (technique slot 3 then 2; with `ult` the ultimate slot 4 first). */
int Port_TechBanned(int actor,int act); /* mod_exhaustion_native.inc: round 41 watchdog */
/* Round 52: one ultimate on screen at a time. Logged (r51, 4-fighter fight): two cinematic ultimates landed in the
   same second and the game went to black. While another fighter is performing its ultimate (its current action is
   its slot 4 technique) or began one under 5 s ago, the CPU picks a Blast 2 or waits instead of its own ultimate. */
static int sCtUltAt[16];
/* which side fights with round 143: 0 both, 1 or 2 one of them (cpu_r143_side, to measure it against the one before) */
static int ct_r143_on(int i){int v=Port_Setting("cpu_r143_side",0),ph;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_r167_on(int i){int v=Port_Setting("cpu_r167_side",0),ph;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int sR143Rep,sR143On[CT_N],sR143Prev[CT_N],sR143Not; /* Round 143: the watched technique began, the action before, how many never did */
static int ct_other_ult_busy(int who){int n=BtlChar_GetCount(),i,now=ct_now();
 for(i=0;i<n&&i<16;i++){BtlActJChr *o;int ua;if(i==who)continue;o=BtlChar_Get(i);if(!o)continue;
  if(sCtUltAt[i]&&now-sCtUltAt[i]>=0&&now-sCtUltAt[i]<150)return 1;
  ua=BtlAct_GetTechniqueAction(o,4);if(ua>0&&BtlAct_GetCurrent(o)==ua)return 1;}
 return 0;}
/* Round 128 (rules by Neon, ai_r128.h; option "cpu_mp_guard"): in MAX POWER the ki is the ultimate's. Spending any ki
   ends MAX POWER, and six callers asked for a Blast 2 without looking (logged: 18 of 77 MAX POWER lost, 10 of them to
   a Blast 2 to the unit of ki). A Blast 2 only when it finishes the rival, when the fighter is about to fall, or when
   the ultimate can no longer come out or reach. 0 free, 1 hold, 2 the ultimate now. */
extern s32 BtlParam_GetMaxPowerDrain(BtlActJChr*) __attribute__((weak));
static int sR128B2Dmg=40; /* what a Blast 2 that lands takes, tenths of a % (running mean) */
static int sR128Hold[CT_N],sR128Holds;
static int ct_r128_mp(BtlActJChr *c,int i){CtBrain *s;BtlActJGauge *g;AiR128MpIn in;int ua,uc,dr,rush;AiR128MpPolicy p;
 if(i<0||i>=CT_N||!BtlChar_TestFlag(c,6)||!Port_Setting("cpu_mp_guard",1))return 0;
 s=&sCtB[i];g=BtlMember_GetActiveGauge(c);if(!s->sensed||s->tgt<0||!g)return 0;
 ua=BtlAct_GetTechniqueAction(c,4);uc=BtlSuper_GetKiCost(c,4);rush=ua>=0x11B&&ua<=0x120;ai_r128_zero(&in,(int)sizeof(in));
 in.enabled=1;in.in_max_power=1;in.ult_available=ua>0&&ct_read(g,12)>=uc&&BtlAct_CanUseTechnique(c,4)&&!Port_TechBanned(i,ua);
 dr=BtlParam_GetMaxPowerDrain?BtlParam_GetMaxPowerDrain(c):100;in.mp_ticks_left=ct_read(g,28)/(dr>0?dr:100);
 in.ult_startup_ticks=12;in.dist_q8=(int)(s->d*256.0f);in.ult_max_range_q8=(rush?16:45)*256;in.approach_speed_q8=640; /* a dash: 2.5 units a tick */
 in.own_hp_pct=s->hpPct;in.rival_hp_pct=s->eHpPct;in.b2_est_dmg_pct=sR128B2Dmg/10;in.b2_in_range=s->d<=70.0f;
 in.rival_open=(s->eAct==0x37||s->backSeen||ct_in_hitstun(s->eAct))&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct);in.rival_guarding=ct_is_guard_act((uint16_t)s->eAct)?1:0;
 p=ai_r128_mp_b2_policy(&in);if(p==AI_R128_MP_ALLOW_B2)return 0;
 if(sR128Hold[i]!=s->mpAt+1){sR128Hold[i]=s->mpAt+1;sR128Holds++;fprintf(stderr,"bt3: cpu brain: actor%d keeps its ki for the ultimate (d=%d, %d ticks of MAX POWER left)\n",i,(int)s->d,in.mp_ticks_left);}
 return p==AI_R128_MP_USE_ULT?2:1;}
#include "mod_r169_team.inc" /* Round 169 */
/* Round 196: until when his ki is kept for the Body Change (0: nothing to keep it for). */
static int sBodyWant[CT_N],sBodyNext[CT_N];
/* Round 201: the order to go for a body was lost: ten other habits run after it in the same tick, and the next ticks'
   reactions too. sBodyAct: he did something for it in this tick, nothing else decides; sBodyGo: until when the leap just
   ordered is insisted on. */
static int sBodyAct[CT_N],sBodyGo[CT_N],sBodyGrab[CT_N]; /* sBodyGrab: round 202, what is insisted on is the grab that opens the way */
/* Flying, charging or in the middle of his own blows is no reason to wait (measured: four fifths of the time he was "busy"). */
static int ct_body_free(int i,BtlActJChr *c,int reeling){
 int a=BtlAct_GetCurrent(c);
 if(ct_free(c,i))return 1;
 return (a==0xF||a==0x10||a==0x37||ct_idle_act(a)||(reeling&&a==0x44))&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_ClashActorBusy(i);}
extern u32 BtlParam_GetFlags2() __attribute__((weak)); /* (the tests link without it) */
static int ct_fast_grab(BtlActJChr *c){return BtlParam_GetFlags2!=NULL&&(BtlParam_GetFlags2(c)&0x80000)!=0;}
static int ct_body_hold(int i,BtlActJChr *c){
 int now=ct_now(),act;
 if(sBodyGo[i]<=now||sBodyGo[i]>now+30)return 0;
 act=BtlAct_GetCurrent(c);
 if(sBodyGrab[i]>now&&sBodyGrab[i]<=now+30){
  if((act>=0xB4&&act<=0xBB)||ct_in_hitstun(act)||ct_is_down(act)){sBodyGo[i]=0;return 0;}
  if(ct_body_free(i,c,0))BtlAct_SetQueue(c,0,ct_fast_grab(c)?0xB6:0xB5);
  return 1;}
 if(act==0x11D||ct_in_hitstun(act)||ct_is_down(act)||!BtlAct_CanUseTechnique(c,4)){sBodyGo[i]=0;return 0;}
 if(ct_body_free(i,c,0))BtlAct_SetQueue(c,0,0x11D);
 return 1;}
static int ct_super(BtlActJChr *c,int who,int ult){
 static const int a[3]={4,3,2};int k,best=-1,bestSc=-100000,bestAct=0,smart,only=0;CtBrain *s=(who>=0&&who<CT_N)?&sCtB[who]:0;
 smart=s&&Port_Setting("cpu_expert_supers",1);
 if(ct_tm_veto(who))return 0; /* Round 169: a loose rival near */
 if(ult&&s&&!Port_R214Cpu(who,s->hpPct,s->eHpPct))return 0; /* round 214: Beerus playing */
 {int mp=ct_r128_mp(c,who);if(mp==1&&!ult)return 0;if(mp){ult=1;only=1;}} /* round 128 */
 for(k=ult?0:1;k<(only?1:3);k++)if(BtlAct_CanUseTechnique(c,a[k])){int act=BtlAct_GetTechniqueAction(c,a[k]),rush=act>=0x11B&&act<=0x120,sc;
  /* Round 18: rush / dash techniques (actions 0x11B..0x120) only connect up close; from range they whiff (logged:
     Goku U.18 Full Control's ultimate, 3 of 3 missed). A beam is used instead, or nothing yet. */
  if(rush&&s&&s->sensed){int ea2=s->eAct; /* Round 102 E: where the rival will be, not where he is */
   if(ct_r101_ok(who,4)){if(!ai_r102_rush_connects((int32_t)(s->d*256.0f),(int32_t)(s->closing*256.0f),12,18*256,(ea2>=0x1B&&ea2<=0x1D)||(ea2>=0x20&&ea2<=0x24),ct_in_hitstun(ea2)||ct_is_down(ea2)))continue;}
   else if(s->d>18.0f)continue;}
  {extern int Port_BodyChangeUltimate(void*) __attribute__((weak)),Port_BodyChangeBest(int);if(k==0&&Port_BodyChangeUltimate&&Port_BodyChangeUltimate(c)&&(!s||Port_BodyChangeBest(who)!=s->tgt))continue;} /* Round 196: no swap for a worse body */
  if(k>0&&s&&sBodyWant[who]&&ct_now()<sBodyWant[who]&&ct_now()>sBodyWant[who]-200)continue; /* and no Blast 2 while he gathers ki for it */
  if(Port_TechBanned(who,act))continue; /* Round 41: a technique that froze this fight */
  if(k==0&&ct_other_ult_busy(who))continue; /* Round 52: one ultimate at a time */
  if(!smart){best=k;bestAct=act;break;}
  /* Round 27an: the right Blast 2 for the moment, not the first one that is ready. The ultimate first when asked
     for; a rush technique up close, a beam from range; to finish, the heaviest (most ki); otherwise one that leaves
     the ki to defend; and the one that has been landing this fight. */
  sc=k==0?30:0; /* Round 28b: no fixed preference between the two Blast 2 */
  if(k>0&&s->supLast==k+1)sc-=12; /* and the one just used gives way to the other */
  if(s->sensed){if(rush)sc+=s->d<=12.0f?15:0;else if(s->d>25.0f)sc+=10;
   /* Round 53 (r51 logs: Blast 2 8 of 21): a beam from inside the step-in barrier at a rival that is not reeling
      or down mostly whiffs; it gives way to a rush technique or waits for the distance. */
   /* Round 82: keep beams outside step-in barrier (d<=8) and avoid raw neutral B2 when rival is free. */
   if(!rush&&s->d<=8.0f){if(ct_band(who)>=3&&!BtlChar_TestFlag(c,6))continue;sc-=25;}
   if(ct_band(who)>=3&&!BtlChar_TestFlag(c,6)&&!ai_r82_b2_neutral_ok(ct_in_hitstun(s->eAct),ct_is_down(s->eAct),s->eAct==0x37,s->backSeen,rush,(int)s->d))sc-=30;}
  {BtlActJGauge *gg=BtlMember_GetActiveGauge(c);int cost=BtlSuper_GetKiCost(c,a[k]),ki=gg?ct_read(gg,12):0;
   if(s->plan==3||s->eHpPct<=35)sc+=cost/5000;else if(ki-cost<CT_KI_RESERVE){if(k>0&&ct_band(who)>=2&&!BtlChar_TestFlag(c,6))continue;sc-=15;}} /* Round 28: never empty the defence's ki on a Blast 2 */
  {int tot=(int)s->supTry[0]+(int)s->supTry[1]+(int)s->supTry[2];sc+=(ct_ucb((int)s->supOk[k],(int)s->supTry[k],tot)-60)*2/5;} /* Round 44b: UCB1 */
  sc+=ct_r110_blast_sc(who,act); /* Round 110: Blast 2 tags */
  {extern int Port_ComboReady(int),Port_ComboBlastReady(int);int cr=k==0?Port_ComboReady(who):Port_ComboBlastReady(who);if(cr)sc+=k?12:cr<2?25:s->eHpPct<=12&&cr>2?0:25+10*(cr-1);} /* Rounds 182 and 185: his partner can join it. 193: the more in a move the better, not on one about to fall */
  if(s->tgt>=0&&Port_ActorWheelTurns(s->tgt)>=0)sc-=20*Port_ActorWheelKnows(s->tgt,k==0?4:rush?3:2)+(k==0&&s->eHpPct>45?40:0); /* round 149: what his wheel knows least; the ultimate kept to finish */
  if(sc>bestSc){bestSc=sc;best=k;bestAct=act;}}
 if(best<0)return 0;
 if(!ct_r29_super_ok(who,BtlChar_TestFlag(c,6)))return 0; /* Round 29: one Blast 2 per target every 4 s among allies */
 if(s&&(s->holdButtons&CT_BTN_CHARGE)&&ct_r143_on(who))ct_hold_cancel(who); /* Round 143: a ki charge still held ate the technique (logged: queued, and in 0x37 all the while) */
 BtlAct_SetQueue(c,0,bestAct);ct_note(who,0x106);
 if(bestAct>=0x11B&&bestAct<=0x120&&s&&s->sensed&&ct_r101_ok(who,4))ct_r101_begin(who,4); /* Round 102 E */
 if(best>=0&&a[best]==4&&who>=0&&who<16){sCtUltAt[who]=ct_now();if(!sCtUltAt[who])sCtUltAt[who]=1;}
 if(smart&&s->sensed&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
  if(eg){s->supAt=ct_now();if(!s->supAt)s->supAt=1;s->supK=best;s->supLast=best+1;s->supHp=eg->health;sR80SupDmg0[who]=sCtDmgK[who][2];sR80SupAct[who]=bestAct;sR143On[who]=!ct_r143_on(who);if(sR143On[who]&&s->supTry[best]<60000)s->supTry[best]++;}} /* Round 143: a try only once it begins */
 return 1;
}
/* Free to start something new: idle/moving, nothing queued, not frozen, not in a clash, no hold running. */
static int ct_free(BtlActJChr *c,int who){
 return (ct_idle_act(BtlAct_GetCurrent(c))||ct_x_free(who,BtlAct_GetCurrent(c)))&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_ClashActorBusy(who)&&!ct_hold_active(who);
}
/* Charging is safe far away (>35) from a target that is neither closing in nor attacking, or while it is down. */
static int ct_charge_safe(int who){CtBrain *s=&sCtB[who];
 if(BtlChar_GetCount()>2&&ct_r173_on(who)&&ct_outnumbered(who)&&ct_r28_nearest(who)<=35.0f)return 0; /* Round 173: any of them, not only my own rival */
 if(!s->sensed)return 1;
 if(ct_is_down(s->eAct)&&ct_now()-s->eDownAt<=60)return 1;
 return s->d>35.0f&&s->closing<0.5f&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_melee_act(s->eAct);}
/* ---- Round 16: what the CPU has learned about the human player, kept between fights ----
   Damage the human deals by class (melee/rush, technique/beam, other) and the human's most used techniques, stored
   in bt3_cpu_memory.txt next to the game. Every fight that taught something decays the old counts by 10% before
   saving, so the CPU follows the player's current habits. At the start of a fight a CPU facing a human starts with
   that damage profile as its fight memory, and anticipates the human's two favourite techniques one repeat sooner.
   Setting cpu_learn_player (1). Only inside ct_gate: never online or in replays. */
#define CT_MEM_ACTS 8
static int sMemLoaded,sMemDirty,sMemHurt[3],sMemAct[CT_MEM_ACTS],sMemCnt[CT_MEM_ACTS];
static int ct_mem_on(void){return Port_Setting("cpu_learn_player",1)!=0;}
static void ct_mem_load(void){FILE *f;int k;
 if(sMemLoaded)return;sMemLoaded=1;f=fopen("bt3_cpu_memory.txt","r");if(!f)return;
 if(fscanf(f,"v1 %d %d %d",&sMemHurt[0],&sMemHurt[1],&sMemHurt[2])==3)
  for(k=0;k<CT_MEM_ACTS;k++)if(fscanf(f,"%d %d",&sMemAct[k],&sMemCnt[k])!=2)break;
 fclose(f);
 for(k=0;k<3;k++)if(sMemHurt[k]<0||sMemHurt[k]>100000)sMemHurt[k]=0;
 for(k=0;k<CT_MEM_ACTS;k++)if(sMemCnt[k]<0||sMemCnt[k]>100000)sMemCnt[k]=0;
}
static void ct_mem_save(void){FILE *f=fopen("bt3_cpu_memory.txt","w");int k;
 if(!f)return;fprintf(f,"v1 %d %d %d\n",sMemHurt[0],sMemHurt[1],sMemHurt[2]);
 for(k=0;k<CT_MEM_ACTS;k++)if(sMemCnt[k]>0)fprintf(f,"%d %d\n",sMemAct[k],sMemCnt[k]);
 fclose(f);}
static void ct_mem_note_hurt(int cls){int j;ct_mem_load();if(cls<0||cls>2)return;
 if(++sMemHurt[cls]>500)for(j=0;j<3;j++)sMemHurt[j]/=2;sMemDirty=1;}
static void ct_mem_note_act(int act){int k,lo=0;ct_mem_load();
 for(k=0;k<CT_MEM_ACTS;k++)if(sMemCnt[k]>0&&sMemAct[k]==act){if(++sMemCnt[k]>500){int j;for(j=0;j<CT_MEM_ACTS;j++)sMemCnt[j]/=2;}sMemDirty=1;return;}
 for(k=1;k<CT_MEM_ACTS;k++)if(sMemCnt[k]<sMemCnt[lo])lo=k;
 sMemAct[lo]=act;sMemCnt[lo]=1;sMemDirty=1;}
/* The act is one of the human's two most used techniques (seen at least 10 times). */
static int ct_mem_habit(int act){int k,b1=-1,b2=-1;ct_mem_load();
 for(k=0;k<CT_MEM_ACTS;k++){if(sMemCnt[k]<10)continue;if(b1<0||sMemCnt[k]>sMemCnt[b1]){b2=b1;b1=k;}else if(b2<0||sMemCnt[k]>sMemCnt[b2])b2=k;}
 return (b1>=0&&sMemAct[b1]==act)||(b2>=0&&sMemAct[b2]==act);}
static void ct_mem_seed(CtBrain *s){int t,j;ct_mem_load();t=sMemHurt[0]+sMemHurt[1]+sMemHurt[2];
 if(t<10)return;for(j=0;j<3;j++)s->hurtBy[j]=(int)((long long)sMemHurt[j]*10/t);}
static void ct_mem_end_fight(void){int k;
 if(!sMemDirty)return;sMemDirty=0;
 for(k=0;k<3;k++)sMemHurt[k]=sMemHurt[k]*9/10;for(k=0;k<CT_MEM_ACTS;k++)sMemCnt[k]=sMemCnt[k]*9/10;
 ct_mem_save();}
/* ---- Round 27am: form memory. How often a fighter that took each form collapsed out of it (exhaustion or ki
   fatigue), kept in bt3_form_memory.txt next to the game ("f <chara> <times taken> <collapses>", halved past 400).
   Pros keep a lower form when the higher one hurts them; with this mod's power scaling the higher form usually
   matters, so the memory only decides between forms that already match the threat. */
static unsigned short sFmInto[2048],sFmCol[2048];static int sFmLoaded,sFmDirty,sFmChara[CT_N],sFmExh[CT_N];static void *sFmMem[CT_N];
static void ct_fm_load(void){FILE *f;int ch,a,b,n=0,fr=0;if(sFmLoaded)return;sFmLoaded=1;f=fopen("bt3_form_memory.txt","r");if(!f)return;
 while(fscanf(f," f %d %d %d",&ch,&a,&b)==3)if(ch>=0&&ch<2048&&a>=0&&b>=0){sFmInto[ch]=(unsigned short)(a>60000?60000:a);sFmCol[ch]=(unsigned short)(b>60000?60000:b);n++;
  if(a>=6&&b*100>=a*45)fr++;}
 fclose(f);fprintf(stderr,"bt3: cpu form memory: %d forms known, %d fragile\n",n,fr);}
static void ct_fm_save(void){FILE *f;int k;if(!sFmDirty)return;sFmDirty=0;f=fopen("bt3_form_memory.txt","w");if(!f)return;
 for(k=0;k<2048;k++)if(sFmInto[k]||sFmCol[k])fprintf(f,"f %d %d %d\n",k,sFmInto[k],sFmCol[k]);fclose(f);}
static void ct_fm_note(int ch,int col){if(ch<0||ch>=2048)return;ct_fm_load();
 if(col){if(sFmCol[ch]<60000)sFmCol[ch]++;if(sFmInto[ch]<sFmCol[ch])sFmInto[ch]=sFmCol[ch];}else if(sFmInto[ch]<60000)sFmInto[ch]++;
 if(sFmInto[ch]>=400){sFmInto[ch]/=2;sFmCol[ch]/=2;}sFmDirty=1;}
/* 0 sturdy or not known yet, 1 fragile (45% of at least 6 ended in a collapse), 2 very fragile (65%). */
static int ct_form_fragile(int ch){int a,b;if(ch<0||ch>=2048||!Port_Setting("cpu_form_learning",1))return 0;ct_fm_load();a=sFmInto[ch];b=sFmCol[ch];
 if(a<6)return 0;if(b*100>=a*65)return 2;if(b*100>=a*45)return 1;return 0;}
/* Every fighter teaches it (humans too): a form taken by the same member counts once, a collapse out of it once. */
static void ct_fm_track(void){extern int Port_ActorExhaustedFrom(int);int i,n=BtlChar_GetCount();
 for(i=0;i<n&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);BtlActJMember *m=c?BtlMember_GetActive(c):0;int ex;
  if(!m||m->chara<0){sFmChara[i]=-1;continue;}
  ex=Port_WasActorExhausted(i);
  if(ex&&!sFmExh[i])ct_fm_note(Port_ActorExhaustedFrom(i),1);
  else if(!ex&&sFmChara[i]>=0&&m->chara!=sFmChara[i]&&sFmMem[i]==(void*)m)ct_fm_note(m->chara,0);
  sFmExh[i]=ex;sFmChara[i]=m->chara;sFmMem[i]=(void*)m;}}
/* ---- Round 42: the CPU learns per character, between fights ----
   bt3_cpu_memory.txt only learned a human's habits, so in auto battles (CPU against CPU) it never grew (9 bytes).
   Now every fighter's Blast 2 / ultimate tries and hits, and its combo routes' tries and landings, are banked per
   character in bt3_cpu_learn.txt (older counts decay by 10% each save). At the start of a fight (and after a
   transformation) a fighter begins with its character's record scaled to a few tries, so the routes and techniques
   that landed before are chosen more and the ones that kept failing less (ct_super, ct_combo_pick already weigh
   this fight's counts). Setting cpu_learn_fighters (1). */
#define CT_LRN_N 2048
static unsigned sLrnST[CT_LRN_N][3],sLrnSO[CT_LRN_N][3],sLrnCT[CT_LRN_N][8],sLrnCO[CT_LRN_N][8];
static int sLrnLoaded,sLrnDirty;static unsigned char sLrnFought[CT_LRN_N]; /* Round 129 */
static void ct_lrn_load(void){FILE *f;int ch,k;unsigned v[22];
 if(sLrnLoaded)return;sLrnLoaded=1;f=fopen("bt3_cpu_learn.txt","r");if(!f)return;
 while(fscanf(f,"%d",&ch)==1){for(k=0;k<22;k++)if(fscanf(f,"%u",&v[k])!=1)break;if(k<22)break;
  if(ch<0||ch>=CT_LRN_N)continue;
  for(k=0;k<3;k++){sLrnST[ch][k]=v[k*2]>100000?0:v[k*2];sLrnSO[ch][k]=v[k*2+1]>sLrnST[ch][k]?sLrnST[ch][k]:v[k*2+1];}
  for(k=0;k<8;k++){sLrnCT[ch][k]=v[6+k*2]>100000?0:v[6+k*2];sLrnCO[ch][k]=v[7+k*2]>sLrnCT[ch][k]?sLrnCT[ch][k]:v[7+k*2];}}
 fclose(f);}
static void ct_lrn_save(void){FILE *f;int ch,k;
 if(!sLrnDirty)return;sLrnDirty=0;f=fopen("bt3_cpu_learn.txt","w");if(!f)return;
 for(ch=0;ch<CT_LRN_N;ch++){unsigned any=0;for(k=0;k<3;k++)any|=sLrnST[ch][k];for(k=0;k<8;k++)any|=sLrnCT[ch][k];if(!any)continue;
  fprintf(f,"%d",ch);
  {int old=Port_Setting("cpu_learn_r129",1)?(sLrnFought[ch]?200:0x7FFFFFFF):20;sLrnFought[ch]=0; /* Round 129: every save took a tenth off all 900 characters over 20 tries, whoever had fought */
  for(k=0;k<3;k++){if(sLrnST[ch][k]>(unsigned)old){sLrnST[ch][k]=sLrnST[ch][k]*9/10;sLrnSO[ch][k]=sLrnSO[ch][k]*9/10;}fprintf(f," %u %u",sLrnST[ch][k],sLrnSO[ch][k]);}
  for(k=0;k<8;k++){if(sLrnCT[ch][k]>(unsigned)old){sLrnCT[ch][k]=sLrnCT[ch][k]*9/10;sLrnCO[ch][k]=sLrnCO[ch][k]*9/10;}fprintf(f," %u %u",sLrnCT[ch][k],sLrnCO[ch][k]);}}
  fprintf(f,"\n");}
 fclose(f);}
/* what this fighter did since it was seeded goes to its character's record */
static void ct_lrn_bank(int i){CtBrain *s=&sCtB[i];int ch=s->r42Chara-1,k,d,o;
 if(ch<0||ch>=CT_LRN_N)return;
 sLrnFought[ch]=1;
 for(k=0;k<3;k++){d=(int)s->supTry[k]-s->r42BaseST[k];o=(int)s->supOk[k]-s->r42BaseSO[k];if(d>0){sLrnST[ch][k]+=d;sLrnSO[ch][k]+=o>0?(o>d?d:o):0;sLrnDirty=1;}}
 for(k=0;k<8;k++){d=(int)s->cbTry[k]-s->r42BaseCT[k];o=(int)s->cbOk[k]-s->r42BaseCO[k];if(d>0){sLrnCT[ch][k]+=d;sLrnCO[ch][k]+=o>0?(o>d?d:o):0;sLrnDirty=1;}}
 s->r42Chara=0;}
static void ct_lrn_seed(int i,int chara){CtBrain *s=&sCtB[i];int k;unsigned t;
 if(s->r42Chara==chara+1)return;
 if(!Port_Setting("cpu_learn_fighters",1)||chara<0||chara>=CT_LRN_N)return;
 ct_lrn_load();if(s->r42Chara)ct_lrn_bank(i);
 {int cap=(Port_Setting("cpu_learn_r117",1)&&ct_band(i)>=3)?10:6;if(Port_Setting("cpu_learn_r129",1))cap=cap*12/5; /* Round 117: Hard and up trust their record more (round 129: 24 and 14 tries) */
 for(k=0;k<3;k++){t=sLrnST[chara][k];s->supTry[k]=(unsigned short)(t>(unsigned)cap?(unsigned)cap:t);s->supOk[k]=(unsigned short)(t?sLrnSO[chara][k]*s->supTry[k]/t:0);s->r42BaseST[k]=s->supTry[k];s->r42BaseSO[k]=s->supOk[k];}
 for(k=0;k<8;k++){t=sLrnCT[chara][k];s->cbTry[k]=(unsigned short)(t>(unsigned)cap?(unsigned)cap:t);s->cbOk[k]=(unsigned short)(t?sLrnCO[chara][k]*s->cbTry[k]/t:0);
  /* Round 55: a character that has barely tried a route starts from the whole roster's record of it (as 2 tries):
     with ~800 fighters most have no history of their own, and a route that fails for everyone (the second rush:
     0 of 19) should not be rediscovered fighter by fighter. Its own tries replace this as they come. */
  if(t<3&&Port_Setting("cpu_learn_roster_prior",1)){unsigned pt=0,po=0;int q;for(q=0;q<CT_LRN_N;q++){pt+=sLrnCT[q][k];po+=sLrnCO[q][k];}
   if(pt>=20){s->cbTry[k]=2;s->cbOk[k]=(unsigned short)((po*2+pt/2)/pt);}}
  s->r42BaseCT[k]=s->cbTry[k];s->r42BaseCO[k]=s->cbOk[k];}} /* (round 117: the cap block) */
 s->r42Chara=chara+1;
 {unsigned tt=0;for(k=0;k<3;k++)tt+=sLrnST[chara][k];for(k=0;k<8;k++)tt+=sLrnCT[chara][k];
  {unsigned ct=0;for(k=0;k<8;k++)ct+=sLrnCT[chara][k];if(tt)fprintf(stderr,"bt3: cpu learn: actor%d chara%d starts with its record (ultimate %u/%u, Blast 2 %u/%u and %u/%u, combo tries %u)\n",i,chara,sLrnSO[chara][0],sLrnST[chara][0],sLrnSO[chara][1],sLrnST[chara][1],sLrnSO[chara][2],sLrnST[chara][2],ct);}}
}
/* Round 44b: what the rival does next, learned from what it just did (pairs of its action classes: rush, guard,
   down / reeling, charge, dash, technique, vanish, other). Per observer, 512 bytes; a row halves at 250. */
static unsigned char sR44Bg[CT_N][64][8],sR44Prev[CT_N][2];static int sR44Cd[CT_N],sR44Said[CT_N],sR44Reads[CT_N];
static int ct_r44_cls(int a){if(a==0x38)return 1;if(a==0x37)return 3;if(a==0x34)return 4;if(a==0x24)return 6;if(BtlAct_IsTechniqueId(a))return 5;if(ct_melee_act(a))return 0;if(ct_in_hitstun(a)||ct_is_down(a))return 2;return 7;}
static void ct_r44_note(int i,int la,int ea){int a=ct_r44_cls(la),b=ct_r44_cls(ea),ctx,q;unsigned char *row;
 if(i<0||i>=CT_N||a==b)return;
 ctx=((sR44Prev[i][0]&7)<<3)|(a&7);row=sR44Bg[i][ctx];
 if(++row[b]>=250)for(q=0;q<8;q++)row[q]>>=1;
 sR44Prev[i][0]=(unsigned char)a;sR44Prev[i][1]=(unsigned char)b;}
static int ct_r44_predict(int i,int *conf){unsigned char *row;int q,sum=0,best=-1,bv=0;
 if(i<0||i>=CT_N){*conf=0;return -1;}
 row=sR44Bg[i][((sR44Prev[i][0]&7)<<3)|(sR44Prev[i][1]&7)];
 for(q=0;q<8;q++){sum+=row[q];if(row[q]>bv){bv=row[q];best=q;}}
 *conf=sum>=6?bv*100/sum:0;return best;}
static int sCtDmgK[CT_N][3]; /* round 43: damage dealt by source: 0 melee, 1 ki blasts, 2 Blast 2 / ultimate (per mille of the victim's health) */
static int sCtTakenK[CT_N][3]; /* Round 85: damage taken by the same sources (the melee net balance: dealt - taken) */
static void ct_r143_flush(void);
static void ct_brain_reset(void){int i;{int q;for(q=0;q<CT_N;q++)ct_lrn_bank(q);ct_lrn_save();} /* Round 42 */static const CtBrain z;if(sR143End&&!sR28Reported)ct_r143_flush();else sR28Quit=!sR28Reported;ct_r28_report();sR143End=0;ct_l129_reset();{int q,r;for(q=0;q<CT_N;q++){sR130RtTgt[q]=0;for(r=0;r<9;r++)sR130Rt[q][r]=0;}}{int q;for(q=0;q<CT_N;q++){if(sR44Reads[q]&&sCtB[q].r28At)fprintf(stderr,"bt3: cpu read: actor%d guarded %d predicted rushes this fight\n",q,sR44Reads[q]);sR44Cd[q]=sR44Said[q]=sR44Reads[q]=0;sR44Prev[q][0]=sR44Prev[q][1]=0;}{unsigned char *zb=&sR44Bg[0][0][0];unsigned zn;for(zn=0;zn<(unsigned)sizeof(sR44Bg);zn++)zb[zn]=0;}}{int q,r;for(q=0;q<CT_N;q++)for(r=0;r<3;r++){sCtDmgK[q][r]=0;sCtTakenK[q][r]=0;}}sR28Quit=0;sR28Reported=0;sR28Started=0;sR28EndTicks=0;{int q;for(q=0;q<CT_N;q++)sSupTgtAt[q]=sSupTgtBy[q]=0;}ct_mem_end_fight();ct_fm_save();for(i=0;i<CT_N;i++){sFmChara[i]=-1;sFmExh[i]=0;sFmMem[i]=0;}for(i=0;i<CT_N;i++){sCtB[i]=z;sCtB[i].tgt=-1;sCtB[i].holdTgt=-1;}}
/* The stock TeamSel transformation rule is separate from the mod CPU scopes.
   Extras inherit side1's stock rule, even allied extras. An enabled scope is
   authoritative for CPU transformations only; other native admission stays intact. */
static int Port_CpuTransformOverride(BtlActJChr *c){
 int who=c->player,scope;
 if(who<0||who>=CT_N||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 0;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 return scope==1||scope==2;
}
static void ct_tick_body(void){int i;if(!ct_gate())return;for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
 BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||BtlMember_GetActiveGauge(c)->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
 /* Bounded combat age; keep remaining deadlines when rebasing after many hours. */
 if(sCpuTactics[i].age>=1000000000){sCpuTactics[i].nextEval-=sCpuTactics[i].age;sCpuTactics[i].nextTransform-=sCpuTactics[i].age;sCpuTactics[i].age=0;}
 sCpuTactics[i].age++;
 /* Round 26: a transformation picked but not landed yet starts the moment the fighter is free. An offensive plan
    keeps queueing attacks over it and the instant retry fired while the fighter was busy, so it never ran (8 of 1879
    picks in the logs: Goku Fin 3->4 three times, 5->6, 34->36, 453->456, 484->563, 530->531). */
 {static int sPendAt[CT_N];CpuTacticsState *ps=&sCpuTactics[i];int cur=BtlMember_GetActive(c)->chara;
  /* round 26: the form changed, so the last pick landed: forget it. Since round 25 every pick from the same form counted
     as a miss, so landing, collapsing back to base and transforming again also ended in a 10 s back-off. */
  static int sPendTries[CT_N];
  if(ps->failCount>0&&ps->failFrom!=cur){ps->failCount=0;ps->failFrom=-1;}
  if(cur==511||cur==813||kak_ego_instinct(cur,BtlMember_GetActive(c)->costume)){ps->failCount=0;ps->failFrom=-1;} /* round 37: Trunks (U.12): no pending ordinary pick in SSJ / Ultra SSJ */
  if(!ps->failCount)sPendTries[i]=0;
  /* Round 31c: never while a transformation is already running (0xEC..0xF0): restarting it orphans its model load */
  if(ps->failCount>=1&&ps->failFrom==cur&&ps->age>=sPendAt[i]&&BtlChar_IsFree(c)&&!Port_ClashActorBusy(i)
     &&!(BtlAct_GetCurrent(c)>=0xEC&&BtlAct_GetCurrent(c)<=0xF0)&&!Port_QuickTransformRunning(i)){int k;
   for(k=0;k<4;k++){int d=Port_Beta8FormSlotTargetForCostume(cur,BtlMember_GetActive(c)->costume,k,BtlParam_GetSlotId(c,k));
    /* Round 27ap (logged: 142->143 started 13 times, never landing): six starts, then a 10 s back-off. */
    if(d==ps->failDest&&sPendTries[i]>=6){ps->failCount=0;ps->failFrom=-1;sPendTries[i]=0;ps->nextTransform=ps->age+300;
     fprintf(stderr,"bt3: cpu transform: actor%d gives up %d->%d after 6 starts that did not land\n",i,cur,d);break;}
    if(d==ps->failDest&&BtlAct_CanTransform(c,k,1,1)&&BtlAct_QueueTransform(c,k)){BtlAct_Request(c,BtlAct_GetQueued(c));sPendAt[i]=ps->age+15;sPendTries[i]++;
     fprintf(stderr,"bt3: cpu transform: actor%d pending %d->%d started while free\n",i,cur,d);break;}}
   if(k==4)sPendAt[i]=ps->age+15;}}
 {extern int Port_WasActorExhausted(int);int ex=Port_WasActorExhausted(i);
  if((sCpuTactics[i].age>=sCpuTactics[i].nextEval||(ex&&sCpuTactics[i].age>=sCpuTactics[i].nextTransform))&&BtlChar_IsFree(c)&&!Port_ClashActorBusy(i)){
   if(ex)sCpuTactics[i].nextEval=sCpuTactics[i].age;
   int slot=Port_CpuTransformSlot(c);
   if(slot>=0){int result=BtlAct_QueueTransform(c,slot);Port_CpuTacticsQueued(c,slot,result);if(result){extern int BtlAct_GetQueued(BtlActJChr*);BtlAct_Request(c,BtlAct_GetQueued(c));}} /* round 26: start now, the fighter is free */
  }}
 }
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);
   int hp = g ? g->health : 0;
   if(sCpuLastHp[i] > 0 && hp <= 0){
    int deadFam=0,deadTier=0;
    ct_tier(BtlMember_GetActive(c)->chara, &deadFam, &deadTier);
    int j;
    for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++){
     if(j==i || Port_Team(j)!=Port_Team(i) || Port_TargetHuman(j))continue;
     BtlActJChr *tm=BtlChar_Get(j);if(!tm)continue;
     BtlActJGauge *tg=BtlMember_GetActiveGauge(tm);
     if(!tg || tg->health <= 0)continue;
     int tFam=0,tTier=0;
     ct_tier(BtlMember_GetActive(tm)->chara, &tFam, &tTier);
     if(ct_is_bonded(deadFam, tFam)){
      sCpuTactics[j].nextTransform = sCpuTactics[j].age;
      if(ct_cheats()){sCpuFuryTicks[j] = 300;*(int*)((unsigned char*)tg + 12) = 50000;}
      else sCpuFuryTicks[j] = ct_md(j) ? 40 : 0; /* no free ki: max difficulty gets a short +1500/tick surge */
      fprintf(stderr, "bt3: cpu fury: actor%d enraged by fallen teammate%d\n", j, i);
     }
    }
    for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++){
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
    if(g && ct_cheats()){ if(ct_read(g,12) < 40000) *(int*)((unsigned char*)g + 12) = 40000; }
    else if(g){ int nk=ct_read(g,12)+1500,mk=ct_read(g,16); if(mk>0&&nk>mk)nk=mk; *(int*)((unsigned char*)g + 12) = nk; }
   }
   if(sCpuPrideTicks[i] > 0) sCpuPrideTicks[i]--;
  }
 }
 if(Port_Setting("cpu_bt4_tactics",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   int isHuman=Port_TargetHuman(i)!=0;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int cid=BtlMember_GetActive(c)->chara;
   int fam=0,tier=0;ct_tier(cid,&fam,&tier);
   int ki=ct_read(g,12);
   int maxHp=ct_read(g,4);
   /* Canon fatigue: only a strong form (tier 2+: SSJ2, SSJ3...) with its ki run dry (under a tenth of a bar)
      for 1200 ticks in a row (40 s at 30 Hz) tires; any ki back resets it. */
   if(!isHuman && tier>=2 && ki<1000){ sBt4FatigueTicks[i]++; } else { sBt4FatigueTicks[i]=0; }
   if(sBt4BlastCooldown[i]>0) sBt4BlastCooldown[i]--;
   else if(!isHuman && maxHp>0 && g->health<=(maxHp/10) && ki>=5000 && !ct_legacy_allow(i,0xB41u)) sBt4BlastCooldown[i]=ct_jit(i,0xB42u,300);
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
         int lvl=ct_level(i);
         sBt4BlastCooldown[i]=ct_jit(i,0xB43u,((lvl>=24||ct_md(i))&&Port_Setting("cpu_bt4_extreme",1))?900:1800);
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
       if(m&&ct_cheats()){ *(int*)((unsigned char*)m+0x54)+=100000; fprintf(stderr, "bt3: cpu bt4: actor%d clean evade +1 stock\n", i); }
       sBt4EvadeSince[i]=0;
      }
     }
    } else { sBt4EvadeSince[i]=0; }
   } else { sBt4EvadeSince[i]=0; }
  }
 }
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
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
     if(dx*dx+dy*dy+dz*dz<=35.0f*35.0f||(ea>=193&&ea<=235)||(Port_Setting("cpu_punish_windows",1)&&ct_window_open(i)))rageOk=1;}
   }
   if(Port_CpuSkillRegenWant(i)&&Port_Setting("cpu_character_ai",1)){int rt=-1;float rd2=ct_dist2(i,&rt);
    if(rt>=0&&(rd2<=40.0f*40.0f||BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(rt)))))continue;}
   if(Port_CpuSkillRegenWant(i)&&!BtlAct_CanUseSkill(c,1)){ /* round 27: say why a Namekian does not regenerate */
    static int lastAt[CT_N];int now=ct_now();
    {extern int Port_LycheeGhost(int); /* round 27: a Namekian ghost gets the stocks for its regeneration then, not on summon
       (full stocks on summon let a fresh ghost fire a super in its first frames: crash in BtlAct_SuperBeamHandler) */
     if(Port_LycheeGhost(i)){BtlActJGauge*rg=BtlMember_GetActiveGauge(c);if(rg){int cur=ct_read(rg,20),mx=ct_read(rg,24);if(mx>0&&cur<400000)*(int*)((unsigned char*)rg+20)=mx<400000?mx:400000;}}}
    if(now-lastAt[i]>600||now<lastAt[i]){lastAt[i]=now;BtlActJMember *rm=BtlMember_GetActive(c);
     fprintf(stderr,"bt3: namek regen: actor%d chara %d wants Habilidad 2 but cannot use it (skill action %d)\n",i,rm?rm->chara:-1,BtlAct_GetSkillAction(c,1));}
   }
   if((Port_CpuSkillRegenWant(i) || rageOk) && BtlAct_CanUseSkill(c, 1)){
    int bAct = BtlAct_GetSkillAction(c, 1);
    BtlAct_Request(c, bAct);
    sCpuSkillMechCd[i] = 360;
   }
  }
 }
 if(Port_Setting("cpu_retreat_rescue",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int act=BtlAct_GetCurrent(c);
   int maxHp=ct_read(g,4);
   int ki=ct_read(g,12);
   if(sCpuRetreatCooldown[i]>0) sCpuRetreatCooldown[i]--;
   else if(Port_Setting("cpu_character_ai",1)&&ct_broly_kind(BtlMember_GetActive(c)->chara)&&!kak_mastered(BtlMember_GetActive(c)->chara)&&Port_ActorBrolyFury(i)>=100) ; /* Broly in fury never retreats */
   else if((act==11||act==0||act==10||act==12||act==13) && ct_read(c,0x94c)==-1 && BtlChar_IsFree(c) && maxHp>0 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    float *p1=(float*)BtlChar_GetPos(c);
    int nearCount=0, nearAllies=0, j;
    if(p1){
     for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++){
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
    if(!Port_CpuAggressiveBoost(i) && nearCount>=rNeed && (nearAllies==0 || g->health < maxHp/2) &&
       ct_due(sCtB[i].cornerUntil)&&!(sCtB[i].trait&CT_TR_ARROGANT)&&!((sCtB[i].trait&(CT_TR_PROUD|CT_TR_RELENTLESS))&&(long long)g->health*10>(long long)maxHp*3)){ /* Round 28: villains never flee, the cornered fight back */ /* Round 20: the proud and the relentless hold their ground */
     sCpuRetreatCooldown[i]=ct_jit(i,0x2E1u,480);
     if(ct_legacy_allow(i,0x2E2u)){BtlAct_SetQueue(c, 0, 27);ct_note(i,27);} /* 0x1B: BtlAct_StepHandler (step back) */
     fprintf(stderr, "bt3: cpu retreat: actor%d backdash spacing (near=%d)\n", i, nearCount);
    }
   }
   if(sCpuComboRescueCooldown[i]>0) sCpuComboRescueCooldown[i]--;
   else if(act>=193 && act<=235 && ki>=25000 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    /* Round 10: a person does not vanish on the first touch. Escape once the combo is real (>=6% HP lost or ~0.7 s
       of hitstun), sooner when the hits are heavy or HP is low; lower bands sometimes eat the whole combo. */
    CtBrain *rb=&sCtB[i];int now=ct_now(),lost,need;
    if(!rb->comboAt||now-rb->comboAt>60||now<rb->comboAt){rb->comboAt=now;rb->comboHp=g->health;}
    lost=rb->comboHp-g->health;need=maxHp>0?maxHp*6/100:1;if(rb->hpPct<30)need/=2;
    if(lost<=0?1:(lost<need&&now-rb->comboAt<ct_r110_rescue_wait(i)))goto ct_no_rescue; /* Round 110: BlownAwayReaction */ /* Round 14: no ki spent escaping hits that do no damage */
    /* Round 44a (r42 logs: 201 rescues, some from combos of 1000 HP): the long-hitstun trigger only with little health
       left; in MAX POWER the ki for the ultimate is kept unless the combo really hurts. */
    if(lost<need&&rb->hpPct>=40)goto ct_no_rescue;
    if(BtlChar_TestFlag(c,6)&&ki-5000<BtlSuper_GetKiCost(c,4)&&lost<need*2&&rb->hpPct>=25)goto ct_no_rescue;
    rb->comboAt=0;
    sCpuComboRescueCooldown[i]=ct_jit(i,0xC51u,ct_md(i)?360:600);
    if(ct_legacy_allow(i,0xC52u)&&ct_chance(i,0xC53u,(ct_md(i)||ct_r110_lv(i)>=4)?90:ct_band_pct(i))){
    *(int*)((unsigned char*)g+12)-=5000;
    BtlAct_Request(c, 36); /* 0x24: BtlAct_VanishBehindHandler */
    ct_note(i,36);fprintf(stderr, "bt3: cpu combo rescue: actor%d vanish escape (combo -%d HP)\n", i, lost);}
    ct_no_rescue:;
   }
   else if(!(act>=193&&act<=235))sCtB[i].comboAt=0;
  }
 }
 /* Stamina care: a CPU in a draining form with low stamina or ki recovers ki (charges when far, steps back then
    charges when close) and in tag battles tags out to a healthy partner when stamina and HP are both low. */
 if(Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)){
  extern s32 BtlMember_IsKiFull(BtlActJChr*);
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
   if(sCpuStaminaCd[i]>0)sCpuStaminaCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuStaminaChargeNext[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuStaminaChargeNext[i]=0;continue;}
   if(sCpuStaminaCd[i]>0)continue;
   int act=BtlAct_GetCurrent(c);
   if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(sCpuStaminaChargeNext[i]){sCpuStaminaChargeNext[i]=0;sCpuStaminaCd[i]=90;if(!BtlMember_IsKiFull(c)&&!ct_hold_active(i)&&ct_charge_safe(i))ct_charge(c,i,45,150,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,1);continue;}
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
    if(ct_hold_active(i))continue;
    if(d2>35.0f*35.0f&&ct_charge_safe(i)){sCpuStaminaCd[i]=120;ct_charge(c,i,45,150,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,1);}
    else{sCpuStaminaCd[i]=20;sCpuStaminaChargeNext[i]=1;BtlAct_SetQueue(c,0,27);} /* 0x1B step back, then charge */
   }
  }
 }
 /* Hit (428): with Time-Skip ready, vanish behind an enemy attack/rush as it starts, then punish within ~120 ticks. */
 if(Port_Setting("cpu_skill_smart",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
   if(sCpuHitTsCd[i]>0)sCpuHitTsCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuHitFollow[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuHitFollow[i]=0;continue;}
   int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
   if(!en||BtlChar_IsDead(en)){sCpuHitFollow[i]=0;continue;}
   int act=BtlAct_GetCurrent(c),eAct=BtlAct_GetCurrent(en);
   /* Round 93 (r89: 0 time skips in 38 fights, 3 of them with Hit): the old trigger wanted Hit standing idle within
      30 at the very tick an attack began. Now: free (not attacking, not reeling) within 45 as the rival's attack or
      dash starts (a beam or a rush: the Retraso del Tiempo for the Manga Hit), and on the offence up close. */
   int idle=(BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!BtlAct_IsAttackId(act)&&!BtlAct_IsTechniqueId(act)&&!ct_in_hitstun(act)&&!ct_is_down(act));
   int prevE=sCpuHitLastEAct[i];
   int eStart=(eAct!=prevE)&&(BtlAct_IsAttackId(eAct)||eAct==0x34||BtlAct_IsTechniqueId(eAct));
   sCpuHitLastEAct[i]=eAct;
   float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en),d2=999999.0f;
   if(p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
   if(sCpuHitFollow[i]>0){
    sCpuHitFollow[i]--;
    if(idle&&d2<=42.0f*42.0f){sCpuHitFollow[i]=0;ct_attack(c,i,d2);fprintf(stderr,"bt3: cpu hit: actor%d time-skip punish\n",i);}
    continue;
   }
   {BtlActJMember *hm=BtlMember_GetActive(c);int anime=hm&&(hm->costume==2||hm->costume==3),ready=Port_HitTimeSkipReady(i);
    if(sCtB[i].hitDue){ /* the scheduled reaction: still coming? */
     if(!ct_due(sCtB[i].hitDue))continue;
     sCtB[i].hitDue=0;
     if(ready&&d2<=45.0f*45.0f&&(BtlAct_IsAttackId(eAct)||eAct==0x34||BtlAct_IsTechniqueId(eAct))){
      int lag=!anime&&(BtlAct_IsTechniqueId(eAct)||eAct==0x34);
      if(Port_HitTimeSkipStart(i,lag)){sCpuHitTsCd[i]=60;sCpuHitFollow[i]=lag?60:90;
       if(!lag){BtlAct_SetQueue(c,0,36);ct_note(i,36);}
       fprintf(stderr,"bt3: cpu hit: actor%d %s against actor%d (action 0x%X, d=%d)\n",i,lag?"slows time":"skips time",tgt,eAct,(int)ct_sqrtf(d2));}}
     else if(sR93CpuSaid[i]++<6)fprintf(stderr,"bt3: cpu hit: actor%d lets it go: %s (d=%d, rival action 0x%X)\n",i,!ready?"his time is cooling":d2>45.0f*45.0f?"too far":"the attack is over",(int)ct_sqrtf(d2),eAct);
     continue;
    }
    if(eStart&&sCpuHitTsCd[i]==0&&d2<=45.0f*45.0f&&ready){
     if(idle){sCtB[i].hitDue=ct_now()+(Port_Setting("cpu_reaction_humanize",1)>0?3+ct_rand(i,0x4171u,4):1);continue;}
     if(sR93CpuSaid[i]++<6)fprintf(stderr,"bt3: cpu hit: actor%d cannot answer actor%d's attack: busy (action 0x%X)\n",i,tgt,act);
    }
    /* on the offence: a rival up close and not attacking, now and then (more often the stronger his Pure Progress) */
    if(idle&&ready&&sCpuHitTsCd[i]==0&&d2<=18.0f*18.0f&&!BtlAct_IsAttackId(eAct)&&ct_chance(i,0x4173u,anime?5:3)){
     if(Port_HitTimeSkipStart(i,0)){sCpuHitTsCd[i]=60;ct_attack(c,i,d2);fprintf(stderr,"bt3: cpu hit: actor%d skips time on the offence (d=%d)\n",i,(int)ct_sqrtf(d2));}}
   }
  }
 }
 if(Port_Setting("cpu_adaptive_learning",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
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
    {int hum=Port_TargetHuman(tgt)&&ct_mem_on();if(hum&&BtlAct_IsTechniqueId(eAct))ct_mem_note_act(eAct);
     if(hum&&ct_mem_habit(eAct)&&sEnemyActionRepeat[i]>0)sEnemyActionRepeat[i]++;} /* Round 16: a known habit is read one repeat sooner */
    if(BtlAct_IsTechniqueId(eAct) && sCpuAnticipateCooldown[i] == 0){
     int lvl=ct_level(i);
     int extreme=((lvl>=24||ct_md(i))&&Port_Setting("cpu_bt4_extreme",1));
     int repNeed=extreme?2:3;
     if(sEnemyActionRepeat[i] >= repNeed){
      int act=BtlAct_GetCurrent(c);
      if((act==11||act==0||act==10||act==12||act==13) && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
       sCpuAnticipateCooldown[i] = ct_jit(i,0xA11u,extreme ? 90 : 180);
       sEnemyActionRepeat[i] = 0;
       if(ct_legacy_allow(i,0xA12u)&&!ct_queue(c, i, 33))ct_queue(c, i, 34); /* 0x21 / 0x22: BtlAct_VanishStepHandler (left, else right) */
       fprintf(stderr, "bt3: cpu adaptive: actor%d anticipated habit of actor%d (action%d repeat=%d)\n", i, tgt, eAct, repNeed);
      }
     }
    }
   }
  }
 }
 if(Port_Setting("cpu_team_assist_intercept",1)){
  for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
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
   for(a=0;a<BtlChar_GetCount()&&a<CT_N;a++){
    if(a==i||Port_Team(a)!=myTeam)continue;
    BtlActJChr *ally=BtlChar_Get(a);if(!ally||BtlChar_IsDead(ally))continue;
    BtlActJGauge *ag=BtlMember_GetActiveGauge(ally);if(!ag||ag->health<=0)continue;
    int aAct=BtlAct_GetCurrent(ally);
    int inTrouble=(aAct>=193&&aAct<=235)||BtlAct_IsTechniqueId(aAct);
    if(!inTrouble)continue;

    int e,attacker=-1;
    for(e=0;e<BtlChar_GetCount()&&e<CT_N;e++){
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
    for(o=0;o<BtlChar_GetCount()&&o<CT_N;o++){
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
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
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
  long long myP=Port_R214Pow(mm),enP=Port_R214Pow(em);
  {int pn=2,pd=1;
   if(Port_Setting("cpu_ego_zenkai_press",1)){
    if(r135_mech(mm->chara)==425&&Port_ActorEgo(i)>=50){pn=1;pd=1;}
    else if((r135_mech(mm->chara)==426&&Port_ActorZenkai(i)>=50)||((r135_mech(mm->chara)==355||r135_mech(mm->chara)==357)&&((r135_mech_costume(mm->chara,mm->costume)==5&&!Port_IsBeta25())||Port_ActorZenkai(i)>=50))){pn=3;pd=2;}
    else {extern long long Port_R123PressurePower(int);if(Port_R123PressurePower(i)>0){pn=6;pd=5;}} /* round 125: 825-827 press once 20 % above the rival as they fight */
    if(pn!=2){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;}
   }
   if(myP<=0||enP<=0||myP*pd<enP*pn)continue;}
  float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en);if(!p1||!p2)continue;
  float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
  if(d2<=18.0f*18.0f||d2>36.0f*36.0f)continue;
  int ki=ct_read(g,12);
  if(ki<15000)continue;
  sCpuDominanceCooldown[i]=ct_jit(i,0xD01u,(myP>=enP*40)?90:(myP>=enP*10)?120:180);
  if(!ct_legacy_allow(i,0xD02u)||ct_hold_active(i))continue;
  {
    int slot=-1;
    if(ct_skill_ok(c,i,1))slot=1;
    else if(BtlAct_CanUseSkill(c,0))slot=0;
    if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));
    else ct_attack(c,i,d2);
  }
  }
 /* Anti-stall / standoff breaker: only break true passive/overcharge standoffs (240 ticks = 8 s at 30 Hz; charging
    90..300). A charge/guard the input-hold layer is keeping is not a stall. */
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)){sCpuStallTicks[i]=0;continue;}
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)){sCpuStallTicks[i]=0;continue;}
  int act=BtlAct_GetCurrent(c);
  int passive=(act==0||act==10||act==11||act==12||act==13||act==0x37);
  if(!passive||ct_hold_active(i)){sCpuStallTicks[i]=0;continue;}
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
     if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));else ct_attack(c,i,d2);
    }else{
     int slot=(ki>=25000)?(BtlAct_CanUseSkill(c,0)?0:(ct_skill_ok(c,i,1)?1:-1)):-1;
     if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));else ct_attack(c,i,d2);
    }
   }
  }
 }
 /* Beam-clash encouragement: comparable rivals with high Ki counter incoming techniques. */
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
  if(sCpuGrabCooldown[i]>0)sCpuGrabCooldown[i]--;
 }
 if(Port_Setting("cpu_moro73_smart",1)){
  int gi;
  for(gi=0;gi<BtlChar_GetCount()&&gi<CT_N;gi++){
   if(sCpuGrabBackoff[gi]>0){sCpuGrabBackoff[gi]--;sCpuGrabPending[gi]=0;}
   else if(sCpuGrabPending[gi]>0){
    int tgt=Port_CamTarget(gi);BtlActJChr *en=(tgt>=0&&tgt<BtlChar_GetCount())?BtlChar_Get(tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
    if(!Port_ActorNeedsGrabCopy(gi)||(eg&&eg->health<sCpuGrabPendHp[gi])){sCpuGrabPending[gi]=0;sCpuGrabFails[gi]=0;}
    else if(--sCpuGrabPending[gi]==0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabBackoff[gi]=300;fprintf(stderr,"bt3: cpu grab: actor%d gives up grabbing for 300 ticks (10 s)\n",gi);}
   }
   /* Moro: an incoming technique/beam is food below 200 stacks - guard to absorb it instead of dashing in. */
   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||ct_read(c,0x1278)!=1)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);BtlActJMember *gm=BtlMember_GetActive(c);
   if(!g||g->health<=0||!gm||!ct_is_moro(gm->chara)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))||Port_ActorMoroStacks(gi)>=200)continue;
   int act=BtlAct_GetCurrent(c);
   if(sCpuGrabCooldown[gi]<20)sCpuGrabCooldown[gi]=20; /* no dash/grab into the beam */
   /* GUARD held (absorbing) until 6 ticks after the technique, at most 120 ticks; a one-frame 0x38 request dropped at once. */
   if(act!=0x38&&(act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!ct_holding(gi,CT_BTN_GUARD))ct_guard(c,gi,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);
  }
 }
 /* Predileccion de agarre para Seven-Three (545), Moro 73 (390) y Moro (389) */
 {
  extern int Port_ActorNeedsGrabCopy(int);
  int gi;
  for(gi=0;gi<BtlChar_GetCount()&&gi<CT_N;gi++){
   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||sCpuGrabCooldown[gi]>0)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(!Port_ActorNeedsGrabCopy(gi)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||Port_ClashActorBusy(gi)||ct_hold_active(gi))continue;
   {BtlActJMember *mm0=BtlMember_GetActive(c);if(mm0&&ct_is_moro(mm0->chara)&&Port_Setting("cpu_character_ai",1)&&!ct_window_open(gi))continue;} /* Moro grabs only into a punish window */
   if(BtlAct_GetCurrent(c)==0x37&&ct_read(g,12)>=35000&&ct_read(g,12)<50000&&ct_read(g,20)>=100000)continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
   if(!en||BtlChar_IsDead(en)||BtlChar_IsFrozen(en)||ChrCam_IsCutActive(en)||!p1||!p2)continue;
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
   BtlActJMember *gm=BtlMember_GetActive(c);
   int isMoro73=(gm&&(Port_IsBeta25()?gm->chara==225:gm->chara==390)); /* 224..226: Moro only in 2.5 (Gogetto in Beta 8) */
   int isGrabCopier=(gm&&(gm->chara==545||(Port_IsBeta25()?(gm->chara>=224&&gm->chara<=226):(r135_mech(gm->chara)>=389&&r135_mech(gm->chara)<=391))));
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
    static unsigned char sCpuGrabTechAlt[CT_N];
    if(d2<=30.0f*30.0f){
     if(BtlAct_CanUseTechnique(c,3)&&!ct_r128_mp(c,gi)&&(sCpuGrabTechAlt[gi]||d2>22.0f*22.0f)){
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
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
  if(sCpuClashCooldown[i]>0)sCpuClashCooldown[i]--;
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||sCpuClashCooldown[i]>0)continue;
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  int egoPress=0;{BtlActJMember *cm=BtlMember_GetActive(c);egoPress=(cm&&r135_mech(cm->chara)==425&&Port_Setting("cpu_ego_zenkai_press",1)&&Port_ActorEgo(i)>=50);}
  if(ct_read(g,12)<(egoPress?25000:40000))continue;
  int act=BtlAct_GetCurrent(c);
  if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
  int tgt=Port_CamTarget(i);
  if(tgt<0||tgt>=BtlChar_GetCount()||!Port_IsEnemy(i,tgt))continue;
  BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
  if(!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en)))continue;
  BtlActJMember *mm=BtlMember_GetActive(c),*em=BtlMember_GetActive(en);if(!mm||!em)continue;
  extern long long Port_CharaPowerValue(int,int);
  long long myP=Port_R214Pow(mm),enP=Port_R214Pow(em);
  if(egoPress){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;if(myP<=0||enP<=0||myP<enP/3)continue;}
  else if(myP<=0||enP<=0||myP<enP/2||enP<myP/2)continue;
  int slot=ct_skill_ok(c,i,1)?1:(BtlAct_CanUseSkill(c,0)?0:-1);
  if(slot>=0){sCpuClashCooldown[i]=ct_jit(i,0xC1Au,240);if(ct_legacy_allow(i,0xC1Bu))BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));}
 }
 ct_brain_tick();
}
/* Backstop for the guards above: the request and queue of a fighter in a clash are put back as they were before the
   tick, so no tactic (transform, tag, skill, rush, grab) can pull one fighter out of a running clash. */
static const int sCtActSlots[5]={0x94c,0x954,0x958,0x95c,0x960};
static void ct_tactics_tick_body(void);
/* Round 169: what each of the two fighters does on every tick, for reading a replay (headless.c, BT3_FIGHT_LOG) */
extern int Port_FightLogOn(void) __attribute__((weak));extern void Port_FightLogTick(const int *,int) __attribute__((weak));
static void ct_r169_log(void){int i,k,v[20];if(!Port_FightLogOn||!Port_FightLogTick||!Port_FightLogOn()||BtlChar_GetCount()<2)return;memset(v,0,sizeof(v));
 for(i=0;i<2;i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;BtlActJMember *m=c?BtlMember_GetActive(c):0;const float *p=c?(const float*)BtlChar_GetPos(c):0;
  if(!c||!g||!m||!p)return;v[i*10]=m->chara;v[i*10+1]=BtlAct_GetCurrent(c);v[i*10+2]=g->health;v[i*10+3]=ct_read(g,12);v[i*10+4]=ct_read(g,20);
  for(k=0;k<3;k++)v[i*10+5+k]=(int)(p[k]*100.0f);v[i*10+8]=BtlChar_IsFrozen(c)!=0;v[i*10+9]=BtlChar_IsFree(c)!=0;}
 Port_FightLogTick(v,20);}
void Port_CpuTacticsTick(void){ct_r169_log();unsigned long long t0=Port_NowNs?Port_NowNs():0;ct_tactics_tick_body();
 if(BtlSeq_GetState()==3){ct_r98_watch();ct_r101_track();} /* Round 98, 101 */
 /* Round 29 (I): the brain stops ticking at the KO (state 4+), so the end-of-fight report is printed from here */
 if(BtlSeq_GetState()>=4&&sR28Started&&!sR28Reported&&!Port_NetActive()&&!BattleReplay_IsActive())ct_r143_end();
 if(Port_NowNs&&Port_ProfAdd)Port_ProfAdd(1,Port_NowNs()-t0);}
static void ct_tactics_tick_body(void){
 int i,k,snap[CT_N][5];unsigned mask=0;
 if(!ct_gate())return;
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);if(!c||!Port_ClashActorBusy(i))continue;mask|=1u<<i;for(k=0;k<5;k++)snap[i][k]=ct_read(c,sCtActSlots[k]);}
 ct_tick_body();
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);int changed=0;if(!c||!(mask&(1u<<i)))continue;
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
/* Nightly: tournament finalists fight at their final rank's power floor. */
extern int Port_WorldFinalRank(int);
extern long long Port_WorldFinalPower(int,long long);
/* Round 127: Goku (U.18)'s Kaioken form (455) counts by the step he is on (it enters at x50, a Super Saiyan's power;
   its table value is x100, so the CPU saw no reason to go on to SSJ). */
static int sR127Look[CT_N],sR127Wait[CT_N]; /* the form check's log, ticks waiting for a quiet moment */
extern int Port_KaiokenFormPct(int) __attribute__((weak));
static long long ct_battle_power(int actor,int character,int costume);
static long long ct_r127_goku(int actor,int character,long long p){int pct;
 if((character!=455&&character!=464&&character!=807)||Port_IsBeta25())return p; /* round 145: and Uub (U.18)'s */
 pct=Port_KaiokenFormPct?Port_KaiokenFormPct(actor):0;
 return pct>0&&pct<100?p*pct/100:p;}
/* Goku (U.18) keeps the Blast stock of his next form while the rival is a match for him. */
static int ct_r127_save_stock(int i,int chara,int costume,int stock){int t;BtlActJChr *e;BtlActJMember *em;
 if((chara!=451&&chara!=455&&chara!=260)||Port_IsBeta25()||stock>=200000)return 0;
 t=Port_CamTarget(i);if(t<0||t>=BtlChar_GetCount()||t==i)return 0;
 e=BtlChar_Get(t);em=e?BtlMember_GetActive(e):0;if(!em)return 0;
 return PU_AtLeastPercent(ct_battle_power(t,em->chara,em->costume),ct_battle_power(i,chara,costume),85);}
static long long ct_battle_power(int actor,int character,int costume){
 extern long long Port_R123PressurePower(int);
 BtlActJChr*pc=actor>=0&&actor<BtlChar_GetCount()?BtlChar_Get(actor):0;BtlActJMember*pm=pc?BtlMember_GetActive(pc):0;
 long long p=ct_r127_goku(actor,character,pm&&pm->chara==character&&pm->costume==costume?Port_R214Pow(pm):Port_CharaPowerValue(character,costume)),pp=Port_R123PressurePower(actor); /* round 214: his own number now */ /* round 123b: Saitama / Shaggy as they fight */
 if(pp>p)p=pp;
 return Port_WorldFinalPower(Port_WorldFinalRank(actor),p);
}
/* Lead in current HP the opponent needs before the CPU transforms: a tenth of the form's bars, never below the
   10000 of a stock health bar. `cpu_tactics_preset` 1 halves the lead, 2 transforms on any lost hit point. */
static int ct_deficit(int ownMax,int preset){
 int d;
 if(preset<=0)d=ownMax/10;else if(preset==1)d=ownMax/20;else return 0;
 return d>10000?d:10000;
}
/* Return to base only if this family still has a stronger branch to try.
   A terminal form does not become useful by abandoning it against a stronger foe. */
static int ct_has_stronger_branch(int current,int costume,long long power){
 int id,family,tier,f,t;ct_tier(current,&family,&tier);
 if(family<=0)return 0;
 for(id=0;id<2048;id++){   /* our roster extends past 330 */
  ct_tier(id,&f,&t);
  if(id!=current&&f==family&&t>0&&Port_CharaPowerValue(id,costume)>power)return 1;
 }
 return 0;
}
/* Round 10: can any form this fighter can take right now (allowed, not exhausted, affordable) match `threat`? */
/* Round 30c: Trunks (U.12) Traje 2 switches SSJ <-> Ultra SSJ by range (ct_char_ai). The general planner, the native AI
   (Port_CpuFormAllowed) and the step-down never take that pair on their own: only for 3 s after the style rule asked. */
static int sCtStyleUntil[CT_N];
static int ct_form_allowed(BtlActJChr *c,int cur,int cos,int dst){int who=c?c->player:-1;
 /* Round 30i: a window left from an earlier fight (the clock starts again each fight) no longer counts: the 30g logs
    show the planner taking 511 -> 813 at the start of a fight, then the style rule undoing it. */
 if(((cur==511&&dst==813)||(cur==813&&dst==511)||kak_ego_pair(cur,dst,cos))&&!(who>=0&&who<CT_N&&sCtStyleUntil[who]&&ct_now()<=sCtStyleUntil[who]&&sCtStyleUntil[who]-ct_now()<=90))return 0;
 /* Round 30g: the CPU never drops Trunks (U.12) back to base on its own (the 30f logs: "vuelve a base" and a stamina
    step-down 813 -> 510), and climbs base -> SSJ first; the style rule does the rest. */
 if(((cur==511||cur==813)&&dst==510)||(cur==510&&dst==813))return 0;
 if(wear_undoes(cur,cos,dst))return 0; /* round 202: a body that evolves does not go back */
 if(kak_ego_instinct(cur,cos)&&!kak_ego_instinct(dst,cos))return 0; /* round 145: Ego and Instinct: he does not step down on his own */
 return Port_IsFormAllowed(cur,cos,dst);}
#define Port_IsFormAllowed(a,b,d) ct_form_allowed(c,a,b,d)
static int ct_form_locked(BtlActJChr *c,int dst){return Port_FormLocked?Port_FormLocked(c?c->player:-1,dst):Port_IsFormExhausted(dst);} /* Round 170 */
/* Round 170: since when and with what health it went up, the rival's last step up; why it did not climb (for the log) */
static int sR170At[CT_N],sR170Hp[CT_N],sR170En[CT_N],sR170EnAt[CT_N],sR172Save[CT_N],sR172Rest[CT_N],sR172Go[CT_N],sR171Want[CT_N],sR171Cd[CT_N],sR170Lose[CT_N];
static int ct_r170_on(int i){int v=Port_Setting("cpu_r170_side",0),ph;if(!Port_Setting("cpu_forms_r170",1)||ct_band(i)<2)return 0;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_r171_on(int i){return ct_r170_on(i)&&Port_Setting("cpu_team_r171",1);}
/* Rounds 172 and 173, with a side of their own to measure them */
static int ct_r172_side(int i){int v=Port_Setting("cpu_r172_side",0),ph;if(ct_band(i)<2)return 0;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_r172_on(int i){return Port_Setting("cpu_forms_r172",1)&&ct_r172_side(i);}
static int ct_r173_on(int i){return Port_Setting("cpu_team_r173",1)&&ct_r172_side(i);}
/* Round 172: my rival came down to rest a form (the picture shows it to everybody): once a rest, go for him or not */
static int ct_r172_press(int i){CtBrain *s=&sCtB[i];int t=s->tgt;long long mp,ep;
 if(!Port_R172Resting||t<0||t>=CT_N||!ct_r172_on(i)||!Port_R172Resting(t)){sR172Rest[i]=0;return 0;}
 if(sR172Rest[i]!=t+1){sR172Rest[i]=t+1;sR172Go[i]=ct_chance(i,0x172A1u,ai_r172_press_pct(ct_band(i)-2));
  if(sR172Go[i]&&++sR170Why[i][5]<=4)fprintf(stderr,"bt3: cpu forms: actor%d presses actor%d, who rests his form\n",i,t);}
 mp=Port_ActorEffectivePower(i);ep=Port_ActorEffectivePower(t);
 if(Port_Setting("cpu_shelter",1)){int k; /* Round 208: every one for himself: one after him is enough, and not out of ki */
  BtlActJGauge *pg=BtlMember_GetActiveGauge(BtlChar_Get(i));if(pg&&ct_read(pg,12)<25000)return 0;
  for(k=0;k<i;k++)if(k!=t&&Port_IsEnemy(i,k)&&sR172Rest[k]==t+1&&sR172Go[k]&&sCtB[k].tgt==t&&sCtB[k].sensed)return 0;}
 return sR172Go[i]&&ai_r172_press_ok(s->hpPct,ai_r167_ratio(ep,mp),ct_outnumbered(i));}
/* Round 171: a mate holds this rival (he is on the mate or reeling from him) and I am out of it */
static int ct_r171_cover(int i,int t){int j,n=BtlChar_GetCount();BtlActJChr *e;
 if(n<3||t<0||t>=n||t>=CT_N||ct_dist_ab(i,t)<=30.0f)return 0;
 e=BtlChar_Get(t);if(!e||gPortTarget[t]==i)return 0;
 for(j=0;j<n&&j<CT_N;j++)if(j!=i&&!Port_IsEnemy(i,j)&&gPortTarget[j]==t&&ct_dist_ab(j,t)<=25.0f){BtlActJChr *f=BtlChar_Get(j);if(f&&!BtlChar_IsDead(f)&&(gPortTarget[t]==j||ct_in_hitstun(BtlAct_GetCurrent(e))))return 1;}
 return 0;}
/* Round 171: somebody fit to come in */
static int ct_r171_partner(int i,BtlActJChr *c){int n,cnt=ct_read(c,0x998);BtlActJMember *am=BtlMember_GetActive(c);
 if(cnt<2||!Port_Setting("cpu_smart_tag",1)||!BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F)))return 0;
 for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);
  if(tm&&tg&&tm!=am&&tm->chara>=0&&tg->health>0&&ct_read(tg,4)>0&&(long long)tg->health*2>=ct_read(tg,4)&&(!Port_R171MemberBar||Port_R171MemberBar(i,n,tm->chara)>=20000))return 1;}
 return 0;}
static int ct_can_reach_power(BtlActJChr *c,long long threat){
 int k;BtlActJMember *m=BtlMember_GetActive(c);
 if(!m||threat<=0)return 0;
 for(k=0;k<5;k++){int dest=Port_Beta8FormSlotTargetForCostume(m->chara,m->costume,k,BtlParam_GetSlotId(c,k));
  if(dest<0||dest>=2048||dest==255||dest==m->chara)continue;
  if(!Port_IsFormAllowed(m->chara,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,0,1))continue; /* stock cost aside */
  if(Port_CharaPowerValue(dest,m->costume)>=threat)return 1;
 }
 return 0;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
 if(c&&Port_TeamPlayBusy&&Port_TeamPlayBusy(ct_read(c,0)))return -1; /* round 131 */
 if(c&&Port_FollowBusy&&Port_FollowBusy(ct_read(c,0)))return -1; /* round 132 */
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};
 CpuTacticsState *s;BtlActJChr *enemy;BtlActJMember *m,*em;BtlActJGauge *g,*eg;
 int who=c->player,target,scope,preset,action,k,current,family,tier;
 int ownHpMax,ownHp,enemyHp,need,jump,best=-1,bestTier=0,bestCost=0,bestDest=0;
 int haveFamily=0,haveAny=0,outclassed=0,urgent=0;
 long long ownPow,enemyPow,bestPow=0;int bestFr=9; /* Round 27am: form memory of the pick */
 if(who<0||who>=CT_N||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1||Port_ClashActorBusy(who))return -1;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 if(!(sCpuPolicyLogged&(1u<<who))){sCpuPolicyLogged|=1u<<who;fprintf(stderr,"bt3: cpu policy: actor%d scope%d native_allowed%d effective_override%d mode%d mod%d\n",who,scope,ct_read(c,0x1300),Port_CpuTransformOverride(c),Battle_GetMode(),Port_ModesFight());}
 if(scope<1||scope>2)return -1;
 sR167Who=who;s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(current==511||current==813||kak_ego_instinct(current,m->costume)){s->triedSlot=0;return -1;} /* round 37: Trunks (U.12) in SSJ / Ultra SSJ: his style decides (ct_char_ai); from base the ordinary system climbs */
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 if(sR167Cur[who]!=current||s->age<sR167Since[who]){
  if(s->age<sR167Since[who]||!sR167Cur[who])sR170At[who]=sR170En[who]=sR170EnAt[who]=sR171Want[who]=sR171Cd[who]=sR170Lose[who]=sR172Save[who]=0; /* Round 170 */
  else if(Port_CharaPowerValue(current,m->costume)>Port_CharaPowerValue(sR167Cur[who],m->costume)){sR170At[who]=s->age+1;sR170Hp[who]=0;sR170Lose[who]=0;sR127Wait[who]=0;}
  if(s->age<sR167Since[who]){sR167Tgt[who]=sR167From[who]=0;sR167Snap[who][0]=sR167Snap[who][3]=0;}
  sR167Cur[who]=current;sR167Since[who]=s->age;sR167Band[who]=-1;sR167Why[who]=sR167Low[who]=sR167Gasp[who]=0;}
 sR167Seen[who]=1;
 if(sCpuHpWindow[who]<=0)sCpuHpWindow[who]=g->health;
 int hpDropPct5s=(ct_read(g,4)>0&&sCpuHpWindow[who]>g->health)?(int)((long long)(sCpuHpWindow[who]-g->health)*100/ct_read(g,4)):0;
 if(s->age-sCpuHpWindowAge[who]>=150){sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);em=BtlMember_GetActive(enemy);
 /* Round 46 (competitive play, Neon's review): a transformation is asked in a safe window: not in hitstun, not with the
    rival's blow or technique coming in up close (it cuts the change and wastes the try), unless the health is nearly gone. */
 int leap167=Port_Setting("cpu_form_leap",1)&&ct_r167_on(who),stun167=ct_in_hitstun(BtlAct_GetCurrent(c)),cap167=current==451&&!Port_IsBeta25()?150:0;
 int under167=stun167||(sCtB[who].sensed&&sCtB[who].d<=14.0f&&(ct_melee_act(sCtB[who].eAct)||BtlAct_IsTechniqueId(sCtB[who].eAct)));
 /* Round 167: a rival three times stronger never stops, so nobody waits for the perfect moment more than 2.5 s */
 if(leap167&&!cap167&&PU_AtLeastPercent(ct_battle_power(target,em->chara,em->costume),ct_battle_power(who,m->chara,m->costume),300))cap167=75;
 /* Round 211 (logged: Goku (U.18), base, 7 % health against a rival 4,000 times stronger): his own rule took the place of the one
    above. It counts for him too, and from ten times up one second of waiting is enough, whoever it is. */
 int far211=Port_Setting("cpu_forms_r211",1)&&PU_AtLeastPercent(ct_battle_power(target,em->chara,em->costume),ct_battle_power(who,m->chara,m->costume),1000);
 if(leap167&&far211)cap167=30;
 if(ct_r170_on(who)&&sR170Lose[who]&&(!cap167||cap167>60))cap167=60; /* Round 170: nor when it is losing: the one who is winning does not let go (logged: waiting from 49 % to 6 %) */
 if(Port_Setting("cpu_safe_transform",1)&&ct_read(g,4)>0&&(long long)g->health*100>(long long)ct_read(g,4)*20&&under167
    /* Round 127: Goku (U.18) in base waits 5 s of it at most (34 s logged with a rival who never stops), hitstun aside */
    &&!(cap167&&!stun167&&(sR127Wait[who]+=6)>cap167)){
  static int said;s->nextEval=s->age+6;if(said<20){said++;fprintf(stderr,"bt3: cpu transform waits: actor%d under the rival's attack (d=%d)\n",who,(int)sCtB[who].d);}return -1;}
 if(current!=451&&!far211&&(!under167||!leap167)&&!(ct_r170_on(who)&&sR170Lose[who]))sR127Wait[who]=0;
 ct_tier(current,&family,&tier);
 preset=Port_Setting("cpu_tactics_preset",1);if(preset<0||preset>2)preset=1;
 ownPow=ct_battle_power(who,m->chara,m->costume);
 enemyPow=ct_battle_power(target,em->chara,em->costume);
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
  for(j=0;j<cnt&&j<CT_N;j++){
   BtlActJChr *other=BtlChar_Get(j);if(!other)continue;
   BtlActJGauge *og=BtlMember_GetActiveGauge(other);if(!og||og->health<=0)continue;
   if(Port_Team(j)==Port_Team(who)){alliesAlive++;continue;}
   enemiesAlive++;
   BtlActJMember *om=BtlMember_GetActive(other);
   long long ep=om?ct_r127_goku(j,om->chara,Port_R214Pow(om)):0;
   {extern long long Port_R123PressurePower(int);long long pp=Port_R123PressurePower(j);if(pp>ep)ep=pp;} /* round 123b */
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
 int battered=(ownHpPct<=55)||(hpDropPct5s>=18)||(who<CT_N&&!ct_due(sCtB[who].tfUrge)); /* Round 28: 15% lost in 15 s */
 long long threatPow=(outnumbered&&sumEnemyPow>maxEnemyPow)?sumEnemyPow:maxEnemyPow;
 extern int Port_WasActorExhausted(int);
 int wasExhausted=Port_WasActorExhausted(who);
 /* Round 27at: a collapse is not undone at once (logged twice: collapsed at 3-6% health, the next evaluation climbed
    straight back up, 623->620->622 and 6->3->5). For 10 s after it the fighter stays in the form it landed in,
    whatever the danger; after that the usual rules for a collapsed fighter apply. */
 {static int exAt[CT_N],exPrev[CT_N],exSaid[CT_N],exSer[CT_N];extern int Port_ActorCollapseSerial(int);int ser=Port_ActorCollapseSerial(who);
  if(wasExhausted&&!exPrev[who]){exAt[who]=s->age;exSaid[who]=0;}exPrev[who]=wasExhausted;
  /* round 50: a second collapse with no form change between (597 -> 91 after 95 -> 597) re-arms the hold too */
  if(ser!=exSer[who]){if(ser>exSer[who]&&wasExhausted){exAt[who]=s->age;exSaid[who]=0;}exSer[who]=ser;}
  if(wasExhausted&&s->age-exAt[who]<300){if(!exSaid[who]++)fprintf(stderr,"bt3: cpu transform held: actor%d stays down for 10 s after its collapse\n",who);return -1;}
  /* and under 10% health no climb while worn (a collapse in the last 30 s, or under 60% stamina): unless swarmed
     by three or more with the stamina for it, the only clear emergency a climb answers */
  if(ownHpPct<10&&((exAt[who]&&s->age-exAt[who]<900)||(Port_FormStaminaOf(who)>=0&&Port_FormStaminaOf(who)<60000))
     &&!(nearbyEnemies>=3&&Port_FormStaminaOf(who)>=60000)){static int wSaid[CT_N];if(wSaid[who]!=exAt[who]+1){wSaid[who]=exAt[who]+1;fprintf(stderr,"bt3: cpu transform held: actor%d at %d%% health and worn\n",who,ownHpPct);}return -1;}}
 {int dp=ct_broly_damp(who,current);if(dp<100)threatPow=threatPow*dp/100;}
 /* Round 167: the gap in four bands, and whether it is losing (health 5 to 10 s ago against now) */
 int r167=Port_Setting("cpu_forms_r167",1)&&ct_r167_on(who)&&Port_R170ClimbBar&&Port_R167FormRate&&ownPow>0&&threatPow>0,band167=2,losing167=0,fin167=0,eHpPct=ct_read(eg,4)>0?(int)((long long)enemyHp*100/ct_read(eg,4)):100;
 if(r167){int *p=sR167Snap[who];
  if(sR167Tgt[who]!=target+1){sR167Tgt[who]=target+1;sR167Band[who]=-1;sR167From[who]=0;p[0]=p[3]=0;}
  if(!p[0]||s->age-p[0]>=150){p[3]=p[0];p[4]=p[1];p[5]=p[2];p[0]=s->age?s->age:1;p[1]=ownHpPct;p[2]=eHpPct;}
  losing167=ai_r167_losing(ownHpPct,eHpPct,p[3]&&s->age-p[3]<=330?p[4]-ownHpPct:0,p[3]&&s->age-p[3]<=330?p[5]-eHpPct:0);
  fin167=eHpPct<=25;band167=sR167Band[who]=ai_r167_band(ai_r167_ratio(threatPow,ownPow),sR167Band[who]);}
 int r170=r167&&ct_r170_on(who),r171=r170&&ct_r171_on(who),lv170=ct_band(who)-2,ratio170=ai_r167_ratio(threatPow,ownPow),cover171=r171&&ct_r171_cover(who,target);
 if(r170){int en=target*4096+em->chara+1;
  if(sR170En[who]&&sR170En[who]!=en&&(sR170En[who]-1)/4096==target&&Port_R214Pow(em)>Port_CharaPowerValue((sR170En[who]-1)%4096,em->costume))sR170EnAt[who]=s->age+1;
  sR170En[who]=en;if(!losing167)sR170Lose[who]=0;else if(!sR170Lose[who])sR170Lose[who]=s->age+1; /* (since when it is losing) */
  if(sR170At[who]&&s->age+1-sR170At[who]<60&&ownHpPct>sR170Hp[who])sR170Hp[who]=ownHpPct;} /* (the health it gets on going up comes a moment later) */
 /* Round 127: Goku (U.18) leaves the Kaioken for SSJ before it gives way (logged: 8 falls to base, 3 climbs to SSJ;
    one of them at 42 % stamina), when the SSJ is there to take. */
 if(current==455&&!wasExhausted&&!Port_IsBeta25()&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)
    &&Port_FormStaminaOf(who)>=0&&Port_FormStaminaOf(who)<60000&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)){
  action=BtlAct_GetCurrent(c);
  if(action==0||action==7||action==10||action==11||action==12||action==13||action==15){
   for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k);
    dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
    if(dest!=452||!Port_IsFormAllowed(current,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
    sCpuChain[who]=0;s->formAge=0;
    fprintf(stderr,"bt3: cpu stamina: actor%d leaves the Kaioken for SSJ (stamina %d) slot%d\n",who,Port_FormStaminaOf(who),k);
    return k;
   }
  }
 }
 /* Round 128: base Gomah has nothing without the Evil Third Eye: he puts it on after losing 10 % or 7 s in, and not
    again while he recovers from having dropped it. */
 if(current==260&&!wasExhausted&&!Port_IsBeta25()&&Port_Setting("mech_one_attack",1)&&(ownHpPct<=90||s->age>=210)&&s->age>=s->nextTransform&&s->age>=s->staminaHold
    &&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)){
  action=BtlAct_GetCurrent(c);
  if(action==0||action==7||action==10||action==11||action==12||action==13||action==15){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5)for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k);
    dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
    if(dest!=287||!Port_IsFormAllowed(current,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
    sCpuChain[who]=0;s->formAge=0;
    fprintf(stderr,"bt3: cpu gomah: actor%d puts the Third Eye on (hp %d%%) slot%d\n",who,ownHpPct,k);
    return k;
   }
  }
 }
 if((current==451||current==455)&&!Port_IsBeta25()&&(s->age>=sR127Look[who]||sR127Look[who]>s->age+150)&&(sR127Look[who]=s->age+150))
  fprintf(stderr,"bt3: cpu form check: actor%d chara%d %lld vs %lld stamina %d blast %d/%d worn%d\n",who,current,ownPow,threatPow,Port_FormStaminaOf(who),ct_read(g,20),ct_read(g,24),wasExhausted);
 /* Stamina care: a draining form under 25% stamina steps one tier down in its own family (LSSJ Broly holds to 10%). */
 /* Round 17 (from 392 logged fights: 22-35% of the transformations into SSJ3 / U.20 final forms ended in a collapse,
    the step-down fired 19 times in all): forms with no family entry (Multiverse / Super Expansion) step down too, to
    the strongest lower form they can reach; the step-down starts at 35% stamina, or holds to 15% while finishing. */
 if(!wasExhausted&&s->age>=s->nextTransform&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)){
  int any167=0,st=Port_FormStaminaOf(who),lim=(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))?10000:25000;
  if(lim==25000)lim=(sCtB[who].plan==3||sCtB[who].eHpPct<=25)?15000:35000;
  lim=ct_r29_stepdown(who,family,tier,lim);
  if(r170)lim=ai_r170_leave_at(lim,eHpPct,cover171,r171&&ct_outnumbered(who)); /* Round 170, 171 */
  /* Round 171: with a mate fit to come in, the form is not left: he comes in (ct_smart_tag), three seconds to do it */
  if(r171&&st>=0&&st<lim){
   if(sR171Want[who]&&s->age>=sR171Want[who]&&s->age-sR171Want[who]<90)return -1;
   if(s->age>=sR171Cd[who]){int p171=ai_r171_tag_pct(lv170,st,s->stepDowns,ownHpPct);
    if(p171&&eHpPct>15&&ct_r171_partner(who,c)){sR171Cd[who]=s->age+600;if(ct_chance(who,0x171A1u,p171)){sR171Want[who]=s->age;sR170Why[who][4]++;return -1;}}}}
  /* Round 29: SSJ1-tier forms hold to 15% (8% with a rival close), at most 2 voluntary drops */
  action=BtlAct_GetCurrent(c);
  /* Round 167: at least 8 s in a form before leaving it, unless it is about to give way; and why it is not left, for the log */
  if(st>=0&&(st<lim||(lim==0&&st<15000))){sR167Low[who]++;sR167Why[who]=lim==0?4:5;
   sR167Act[who]=action;
   if(r167&&lim>0&&s->age-sR167Since[who]<240&&st>=8000){lim=0;sR167Why[who]=3;}
   /* and the first moment that will do: it asked for a fighter standing still with nothing in hand, and in a fight there is
      hardly one (logged: up to 37 s asking, 16 of 22 collapses). Free is enough, as when climbing in a hurry, but not in
      the middle of its own blow, technique or charge. */
   else if(r167&&st<lim){s->nextEval=s->age+3;any167=sR167Low[who]>=4&&BtlChar_IsFree(c)&&!stun167&&!ct_melee_act(action)&&!BtlAct_IsTechniqueId(action)&&!BtlAct_IsAttackId(action)&&!(action>=0xEC&&action<=0xF8);}}
  if(st>=0&&st<lim&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&(any167||((action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)))){
   for(k=0;k<5&&!any167;k++)if(ct_read(c,queues[k])!=-1)break;
   if(any167)k=5;
   if(k==5){extern int Port_IsFormExhausted(int);int pick=-1,pickDest=-1;long long pickPow=-1,curPow=Port_CharaPowerValue(current,m->costume);
    for(k=0;k<4;k++){
     int dest=BtlParam_GetSlotId(c,k),df,dt;long long pw;
     dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
     if(dest<0||dest>=2048||dest==255||dest==current)continue;
     if(!Port_IsFormAllowed(current,m->costume,dest)||ct_form_locked(c,dest))continue;
     if(!BtlAct_CanTransform(c,k,0,1))continue;
     ct_tier(dest,&df,&dt);
     if(family>0&&tier>=1&&df==family&&dt==tier-1){pick=k;pickDest=dest;break;}
     pw=Port_CharaPowerValue(dest,m->costume);
     if(pw>0&&curPow>0&&pw<curPow&&pw>pickPow){pickPow=pw;pick=k;pickDest=dest;}
    }
    /* Round 170: the point is to rest: a form that does not wear and still stands a quarter of the rival before one that does */
    int easy170=0;
    if(r170&&pick>=0&&Port_R167FormRate(pickDest,m->costume)>0){long long ep=-1;int ek=-1,ed=-1;
     for(k=0;k<4;k++){int dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,BtlParam_GetSlotId(c,k));long long pw;
      if(dest<0||dest>=2048||dest==255||dest==current||Port_R167FormRate(dest,m->costume)!=0)continue;
      if(!Port_IsFormAllowed(current,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,0,1))continue;
      pw=Port_CharaPowerValue(dest,m->costume);if(pw>0&&pw<curPow&&pw>=threatPow/4&&pw>ep){ep=pw;ek=k;ed=dest;}}
     if(ek>=0){pick=ek;pickDest=ed;easy170=1;}}
    /* Round 31d (logs: Vegeta Majin SSJ2 622 -> base 620 at 17% stamina, no SSJ slot between, then straight back to
       SSJ2 at 13% health): a drop that skips a tier to a form the rival out-powers only wastes the next climb. Hold
       the form instead (the exhaustion collapse still comes if the stamina runs out). */
    /* Round 71 (log: Goku 231 dropped to base 8000 at stamina 43490 vs Vegeta 18000):
       general mixed stamina rule for all tier-1 draining forms when the base is weaker than the rival. */
    if(easy170){}
    else if(pick>=0&&tier==1){int distNow=sCtB[who].sensed?(int)sCtB[who].d:0;
     if(ai_tier1_hold_stamina(st,ownHpPct,distNow,Port_CharaPowerValue(pickDest,m->costume)<threatPow)
        &&!(r167&&ai_r167_leave_weaker(st,ownHpPct,eHpPct,Port_CharaPowerValue(pickDest,m->costume),threatPow))){ /* Round 167: a collapse locks it a minute */
      sR167Why[who]=1;
      if(!s->stHoldSaid){s->stHoldSaid=1;fprintf(stderr,"bt3: cpu stamina: actor%d holds tier-1 %d (stamina %d, hp %d%%, d=%d): weaker base %d\n",who,current,st,ownHpPct,distNow,pickDest);}
      pick=-1;}}
    else if(pick>=0&&!(family>0&&tier>=2)){}
    else if(pick>=0){int pf,pt;ct_tier(pickDest,&pf,&pt);
     if(pf==family&&pt>=0&&pt<tier-1&&Port_CharaPowerValue(pickDest,m->costume)<threatPow
        &&!(r167&&ai_r167_leave_weaker(st,ownHpPct,eHpPct,Port_CharaPowerValue(pickDest,m->costume),threatPow))){
      sR167Why[who]=1;
      if(!s->stHoldSaid){s->stHoldSaid=1;fprintf(stderr,"bt3: cpu stamina: actor%d holds %d (stamina %d): the only drop, %d, is %d tiers down and weaker than the rival\n",who,current,st,pickDest,tier-pt);}
      pick=-1;}}
    else sR167Why[who]=2;
    if(pick>=0){
     sCpuChain[who]=0;s->formAge=0;s->staminaHold=s->age+(450<<(s->stepDowns<2?s->stepDowns:2));if(s->stepDowns<8)s->stepDowns++;
     /* Round 18: 15 s to recover before climbing again. Round 27an: 30 s, then 60 s after each further step-down
        (logged: Goku 6->5->6->5 four times in one fight, the ki of every climb wasted). */
     fprintf(stderr,"bt3: cpu stamina: actor%d drops one tier (stamina %d) slot%d %d->%d\n",who,st,pick,current,pickDest);
     return pick;
    }
   }
  }
 }
 /* Power save: a draining form far above an opponent (<= 1/5 of our power) drops one tier in its own family.
    Round 31: with quick transformations on (a drop costs no presentation) 1/3 is enough. */
 {int psr=Port_Setting("transform_quick",1)>0?3:5;
 if(!wasExhausted&&family>0&&tier>=1&&s->age>=s->nextTransform&&Port_Setting("cpu_transform_windows",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)
    &&!(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))&&threatPow>0&&threatPow*psr<=ownPow&&maxEnemyPow*psr<=ownPow&&!ct_r29b_ghost_rival(who)&&!swarmed&&!battered){ /* Round 29b: not against Raichi (86) with ghosts behind */
  action=BtlAct_GetCurrent(c);
  if((action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5)for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
    if(dest<0||dest>=2048||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(df!=family||dt!=tier-1||!Port_IsFormAllowed(current,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,0,1))continue;
    /* Round 9b: only drop to a form that still out-powers the threat by 50%; otherwise it climbs straight back up (loop). */
    if(Port_CharaPowerValue(dest,m->costume)<threatPow+threatPow/2)continue;
    sCpuChain[who]=0;s->formAge=0;
    fprintf(stderr,"bt3: cpu power save: actor%d drops one tier (%lld vs %lld) slot%d %d->%d\n",who,ownPow,threatPow,k,current,dest);
    return k;
   }
  }
 }}
 /* Round 170: nothing is spent on a rival nearly beaten; a breath before answering his step up; and against somebody no
    stronger, one step when it is losing and the next only with more health gone since (the two would run to the top) */
 if(r170&&!wasExhausted){
  if(ai_r170_no_need(lv170,ownHpPct,eHpPct,ratio170)){sR170Why[who][0]++;return -1;}
  if(!swarmed&&ai_r170_breath(lv170,sR170EnAt[who]?s->age+1-sR170EnAt[who]:-1,ratio170,ownHpPct)){sR170Why[who][1]++;return -1;}
  if(!swarmed&&band167==0&&ownHpPct>35&&cover171){sR170Why[who][3]++;return -1;}
  if(!swarmed&&band167<=1&&!ai_r170_step_ok(lv170,sR170At[who]?s->age+1-sR170At[who]:-1,sR170Hp[who],ownHpPct,eHpPct)){sR170Why[who][2]++;return -1;}
  if(band167==0&&losing167)battered=1;}
 /* Transform if: a rival is near/above our power (>=85%), combined enemies overwhelm us,
    we are actively swarmed (1vN harassment), our HP/DPS pressure is high, or we previously collapsed and cooled down. */
 if(!PU_AtLeastPercent(threatPow,ownPow,85)&&!swarmed&&!battered&&!wasExhausted)return -1;
 /* Far stronger opponent (or heavy swarm / massive burst DPS): jump straight to strongest form. */
 jump=PU_AtLeastPercent(maxEnemyPow,ownPow,150)||(swarmed&&ownHpPct<=50)||(hpDropPct5s>=30)||(outnumbered&&PU_AtLeastPercent(sumEnemyPow,ownPow,200)&&ownHpPct<=70);
 if(!jump&&!wasExhausted&&ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))return -1; /* LSSJ Broly stays in LSSJ */
 /* Round 10: the game plan drives the form too. Baiting a draining foe: no transformation race while healthy. */
 if(!jump&&!wasExhausted&&!swarmed&&sCtB[who].plan==2&&ownHpPct>50&&!ct_can_reach_power(c,threatPow))return -1; /* a form that matches the foe always wins over baiting */
 /* Round 9: a clearly stronger rival (>=110%) is answered at once on Normal/Very Hard instead of waiting to lose health. */
 outclassed=preset>=1&&PU_AtLeastPercent(threatPow,ownPow,110);
 if(!jump&&!swarmed&&!battered&&!wasExhausted&&!outclassed){
  /* Otherwise only once the opponent actually leads on current health. */
  need=ct_deficit(ownHpMax,preset);
  if(enemyHp-ownHp<need)return -1;
 }
 if(!jump&&!swarmed&&!battered&&!outclassed&&scope==2&&ownHp>=enemyHp)return -1;
 if(s->age<s->nextTransform)return -1;
 /* Round 18: a transformation already queued or playing is not queued again. Re-queuing it every 10 ticks reset it
    before it could start, so under pressure it never landed (logged: 453->456 and 460->461, three tries 10 frames
    apart, again and again). */
 {int ca=BtlAct_GetCurrent(c),qa=BtlAct_GetQueued(c);if((ca>=0xEC&&ca<=0xF0)||(qa>=0xEC&&qa<=0xF0))return -1;}
 /* Round 12: urgent = a jump while swarmed, outclassed x3 or under half health (the Goku U.18 1v2 case: he never
    got an idle frame under pressure and only transformed at 20% health). Urgent transforms accept any free moment. */
 urgent=jump&&(swarmed||outnumbered||PU_AtLeastPercent(threatPow,ownPow,300)||ownHpPct<=50);
 /* Round 18: right after a stamina step-down the fighter does not climb straight back into a draining form (logged:
    Goku SSJ3 -> SSJ2 at 26% stamina, back to SSJ3, down again at 11%), unless it is in real danger. */
 /* Round 27an: after a step-down the climb also waits for 60% stamina (at most 30 s past the hold). */
 if(!wasExhausted&&(s->age<s->staminaHold||(s->stepDowns&&Port_FormStaminaOf(who)>=0&&Port_FormStaminaOf(who)<Port_Setting("cpu_reclimb_stamina",60)*1000)||(Port_FormDrainActive(who)&&Port_FormStaminaOf(who)>=0&&Port_FormStaminaOf(who)<35000)) /* Round 29b: no time escape: back up only with the stamina for it (Bardock SSJ2 <-> SSJ six times) */
    &&!(urgent&&ownHpPct<=35&&(Port_FormStaminaOf(who)<0||Port_FormStaminaOf(who)>=40000))){ /* Round 27ap: not back into a collapse (logged: 350 down at 35% stamina, straight back up in danger, collapsed) */
  if((s->age%150)==0)fprintf(stderr,"bt3: cpu transform held: actor%d recovering stamina after a step-down\n",who);
  return -1;}
 if(!wasExhausted&&!urgent&&Port_Setting("cpu_adaptive_learning",1) && sCpuAntiPatternTicks[who]>0){
  float *p1=(float*)BtlChar_GetPos(c), *p2=enemy?(float*)BtlChar_GetPos(enemy):0;
  if(p1 && p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   if(dx*dx+dy*dy+dz*dz <= 15.0f*15.0f) return -1;
  }
 }
 action=BtlAct_GetCurrent(c);
 if(!wasExhausted&&!urgent){
  if((action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;
  for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)return -1;
  if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return -1;
 } else if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||!BtlChar_IsFree(c)) {
  return -1;
 }
 /* Safe windows: no transformation to finish a weak opponent (<=20% HP, our power >= theirs); otherwise wait
    (at most 150 ticks) until the target is down, far or knocked away, unless a jump is urgent. */
 if(!wasExhausted&&Port_Setting("cpu_transform_windows",1)){
  int eMax=ct_read(eg,4);
  if(eMax>0&&(long long)enemyHp*5<=(long long)eMax&&ownPow>=enemyPow&&ownHpPct>25)return -1;
  if(!(jump&&ownHpPct<=35)&&!PU_AtLeastPercent(threatPow,ownPow,300)&&!ct_safe_window(who,target)){if(++sCtB[who].tfWait<(r170&&losing167?4:15))return -1;}
  sCtB[who].tfWait=0;
 }
 /* Otra pelea / otro rival: lo probado y el tiempo en la forma no valen. */
 if(s->target!=target){s->target=target;s->triedSlot=0;s->lastBaseSlot=0;s->reverts=0;s->formAge=0;s->formChara=current;}
 if(s->formChara!=current){s->formChara=current;s->formAge=0;}else if(s->formAge<1000000)s->formAge++;
 if(family>0&&tier==1&&!wasExhausted){
  /* Upstream: return to base only while this family still has a stronger branch to try. */
  int spent=72;
  if(enemyHp-ownHp>=ownHpMax/3)spent=24;
  /* Round 202 (the player's word): nobody drops to his base to try another branch. cpu_base_detour 1 brings it back. */
  if(Port_Setting("cpu_base_detour",0)&&s->formAge>=spent&&s->reverts<1&&ct_has_stronger_branch(current,m->costume,ownPow)){
   for(k=0;k<4;k++){
    int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
    if(dest<0||dest>=2048||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(ct_form_locked(c,dest))continue;
    if(df!=family||dt!=0)continue;                          /* solo la base de esta familia */
    if(!BtlAct_CanTransform(c,k,0,1))continue;              /* volver no cuesta ki */
    s->triedSlot|=1u<<(s->lastBaseSlot&7);s->reverts++;s->formAge=0;sCpuChain[who]=0;
    fprintf(stderr,"bt3: cpu transform: actor%d vuelve a base (salida%d no alcanzo, %lld vs %lld), slot%d base%d\n",who,s->lastBaseSlot,ownPow,enemyPow,k,dest);
    return k;
   }
  }
 }
 /* Round 167: against somebody ten times stronger a small step is worth nothing. A form that gives a real fight (a third of
    his power) is taken directly, and when it only lacks its stock the small step waits for it, two seconds at most. */
 int hopeless=leap167&&threatPow/10>=ownPow&&!wasExhausted,holdFor=-1,cd167=hopeless?90:240;
 /* Round 167: with a small gap, one step; the next only when it is losing */
 AiR167Cand best167={0,0,0};int bar167=100000,step170=r170&&band167<=1;
 if(r167&&(band167!=1||sR167From[who]==current+1))sR167From[who]=0;
 if(r167&&band167==1&&!losing167&&sR167From[who]&&!swarmed)return -1;
 /* Round 211: the fifth choice too (the one of R3: Goku (U.18)'s Full Control, and others): the CPU never looked at it */
 for(k=0;k<(Port_Setting("cpu_forms_r211",1)?5:4);k++){
  int dest=BtlParam_GetSlotId(c,k),cost=BtlParam_GetSlotCost(c,k),df,dt,inFamily;
  long long pw;
  dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
  if(dest<0||dest>=2048||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
  if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(ct_form_locked(c,dest))continue;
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
    if((jump||wasExhausted||outclassed)&&s->age>=(urgent?20:60)&&s->age>=sCpuDesperationStockCd[who]&&BtlAct_CanTransform(c,k,0,1)){
     int needBlast=BtlParam_GetSlotCost(c,k),curBlast=ct_read(g,20),maxBlast=ct_read(g,24);
     if(ct_cheats()&&needBlast>curBlast&&maxBlast>=needBlast){*(int*)((unsigned char*)g+20)=needBlast;sCpuDesperationStockCd[who]=s->age+(wasExhausted?30:cd167);}
    }
    if(!BtlAct_CanTransform(c,k,1,1)){
     if(hopeless&&Port_CharaPowerValue(dest,m->costume)>=threatPow/3){
      int free167=BtlAct_CanTransform(c,k,0,1),left=(s->age<20?20:s->age)>sCpuDesperationStockCd[who]?(s->age<20?20-s->age:0):sCpuDesperationStockCd[who]-s->age;
      static int said167;if(free167&&ct_cheats()&&ct_read(g,24)>=BtlParam_GetSlotCost(c,k)&&left>0&&left<=60)holdFor=dest;
      if(said167<40){said167++;fprintf(stderr,"bt3: cpu leap blocked: actor%d %d->%d cost%d blast%d/%d free%d wait%d\n",who,current,dest,BtlParam_GetSlotCost(c,k),ct_read(g,20),ct_read(g,24),free167,left);}
     }
     if(wasExhausted&&inFamily&&(s->age%120)==0)fprintf(stderr,"bt3: cpu retransform blocked: actor%d %d->%d (slot%d cost%d blast%d/%d can0=%d)\n",who,current,dest,k,BtlParam_GetSlotCost(c,k),ct_read(g,20),ct_read(g,24),BtlAct_CanTransform(c,k,0,1));
     continue;
    }
   }
   if(!wasExhausted&&tier==0&&(s->triedSlot&(1u<<(k&7))))continue;
   {extern int Port_ModelBroken(int,int);extern int Port_Beta8TransformCostume(int,int,int); /* round 64: a form whose model was refused */
    if(Port_ModelBroken(dest,Port_Beta8TransformCostume(current,BtlMember_GetActive(c)->costume,dest)))continue;}
   pw=Port_CharaPowerValue(dest,BtlMember_GetActive(c)->costume);
   if((dest==455||dest==464)&&!Port_IsBeta25())pw/=2; /* round 127: it enters at x50 of x100 (round 145: Uub (U.18) too) */
   if(dest==807)pw=pw/5*3; /* round 145: the Trascendido enters at x120 of x200 */
   if(r167&&pw>0){int rate=Port_R167FormRate(dest,m->costume);AiR167Cand x;bar167=Port_R170ClimbBar(who,dest);
    if(band167==0&&!swarmed&&ownHpPct>40&&!(r170&&losing167)&&(rate>0||(rate<0&&inFamily)))continue;   /* already the stronger one: the bar is not spent */
    if(!ai_r167_reclimb_ok(bar167,rate,fin167,hopeless)){static int said;if(said<60){said++;fprintf(stderr,"bt3: cpu form rests: actor%d %d->%d would climb with %d%% of its bar\n",who,current,dest,bar167/1000);}continue;}
    if(jump&&!wasExhausted&&!(hopeless&&(far211||pw>=threatPow/3))&&dt>=3&&dt>tier+1&&ct_read(g,12)<20000&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1))continue; /* round 211: with little ki too, when the rival is far above */
    if((band167==1&&!losing167)||step170){if(haveFamily&&!inFamily)continue;if(inFamily&&!haveFamily){haveFamily=1;best=-1;}}
    x.pow=pw;x.secs=ai_r167_useful(bar167,rate,fin167);x.fragile=ct_form_fragile(dest);
    if(best<0||ai_r167_better(step170?1:band167,step170?0:losing167,eHpPct,threatPow,ownPow,x,best167)){best167=x;best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;bestFr=x.fragile;}
    continue;}
   {int fr=ct_form_fragile(dest); /* Round 27am */
   if(jump&&!wasExhausted&&!(hopeless&&pw>=threatPow/3)&&dt>=3&&dt>tier+1&&ct_read(g,12)<20000&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1))continue; /* heavy-drain jump on low ki */
   if(jump||(wasExhausted&&battered)){
    /* Round 9: power matching. Take the cheapest form that beats the threat by 10% (less drain, no overkill);
       if none does, the strongest one. */
    long long want=threatPow+threatPow/10;
    int enough=(pw>=want),curEnough=(best>=0&&bestPow>=want);
    /* Round 27am: among forms that beat the threat, the one that has collapsed less (then the cheapest). */
    if(best<0||(enough&&(!curEnough||fr<bestFr||(fr==bestFr&&pw<bestPow)))||(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&(dt>bestTier||(dt==bestTier&&cost>bestCost)))))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;bestFr=fr;}
   }else if(inFamily&&preset>=1){
    /* Round 9: also outside a jump, go straight to the lowest form of the family that matches the threat
       instead of climbing one tier per cooldown. */
    int enough=(pw>=threatPow),curEnough=(best>=0&&bestPow>=threatPow);
    if(!haveFamily){haveFamily=1;best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;bestFr=fr;}
    else if(enough&&(!curEnough||fr<bestFr||(fr==bestFr&&(dt<bestTier||(dt==bestTier&&pw<bestPow))))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;bestFr=fr;}
    else if(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&dt>bestTier))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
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
   } /* Round 27am: fr */
  }
  if(holdFor>=0&&best>=0&&bestPow<threatPow/3){s->nextEval=s->age+5;return -1;}
  if(best<0&&urgent&&(s->age%150)==0){ /* round 27: only fighters that have forms at all say so (Raichi, Gast... spammed it) */
   static int nuSaid[CT_N];extern int Port_LycheeGhost(int);BtlActJMember*lm=BtlMember_GetActive(c);int lf=0,lt=-1,lj,lf2,lt2,higher=0;
   if(lm&&Port_CpuFormTier(lm->chara,&lf,&lt)&&lf>0)for(lj=0;lj<2048&&!higher;lj++)if(Port_CpuFormTier(lj,&lf2,&lt2)&&lf2==lf&&lt2>lt)higher=1;
   int fk,anyForm=(!lm||lm->chara==277||lm->chara==754||Port_LycheeGhost(who)||(lf>0&&!higher))?1:0;
   if(anyForm)anyForm=-1; /* -1: stay quiet */
   for(fk=0;fk<4&&!anyForm;fk++){int fd=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,fk,BtlParam_GetSlotId(c,fk));if(fd>=0&&fd<2048&&fd!=255&&fd!=current)anyForm=1;}
   if(anyForm>0&&nuSaid[who]!=current+1&&(nuSaid[who]=current+1))fprintf(stderr,"bt3: cpu transform blocked: actor%d urgent (%lld vs %lld, hp %d%%) but no usable slot\n",who,ownPow,threatPow,ownHpPct);}
  if(best<0&&s->triedSlot){s->triedSlot=0;return -1;}
  if(best>=0){
   /* Round 9b: the same transformation from the same form chosen again means the last attempt never landed;
      after 4 picks back off ~10 s instead of re-queuing it every few ticks. */
   {extern int Port_FormPresentationOwner(void);int po=Port_FormPresentationOwner(); /* Round 29c: another fighter's transformation is on screen: */
    if(po>=0&&po!=who&&s->failFrom==current){s->triedSlot=0;return -1;}}           /* wait for it, it is no failed try (Raditz, Goku: 10 s late) */
   /* Round 209: while somebody else's change is being served every request is refused (btl_act_j.c, checks 1 and 2): no try
      at all, and again as soon as it is over. Three such refusals and a fourth look used to cost ten seconds in base. */
   {extern int Port_FormPresentationOwner(void);extern int Port_ChangeSceneBusy(int) __attribute__((weak));int po=Port_FormPresentationOwner();
    if((po>=0&&po!=who)||(Port_ChangeSceneBusy&&Port_ChangeSceneBusy(who))){s->triedSlot=0;s->nextEval=s->age+3;return -1;}}
   /* Round 172: the first transformation heals: with next to nothing lost it waits a little (five seconds at most) */
   if(r167&&Port_R172HealLeft&&ct_r172_on(who)&&!swarmed&&ownHpPct>92&&Port_R172HealLeft(who,bestDest)){
    if(!sR172Save[who]){sR172Save[who]=s->age+1;sR170Why[who][7]++;}
    if(ai_r172_keep_heal(ownHpPct,band167,1,s->age+1-sR172Save[who])){s->nextEval=s->age+10;return -1;}}
   if(s->failFrom==current){if(++s->failCount>=4)/* any destination: alternating two targets that never land also counts */{s->failCount=0;s->nextTransform=s->age+300;
     fprintf(stderr,"bt3: cpu transform: actor%d %d->%d did not land 4 times, backing off\n",who,current,bestDest);return -1;}}
   else{s->failDest=bestDest;s->failFrom=current;s->failCount=1;}
   if(tier==0)s->lastBaseSlot=best;
   if(r167){if(band167==1&&!sR167From[who])sR167From[who]=current+1;fprintf(stderr,"bt3: cpu form up: actor%d %d->%d band%d ratio%d losing%d hp%d rhp%d secs%d bar%d after%d\n",who,current,bestDest,band167,ai_r167_ratio(threatPow,ownPow),losing167,ownHpPct,eHpPct,best167.secs,Port_R170ClimbBar(who,bestDest)/1000,losing167&&sR170Lose[who]?(s->age+1-sR170Lose[who])/30:0);}
   sCpuChain[who]=(jump||wasExhausted||(bestPow>0&&bestPow<threatPow))?1:0; /* still short: next step after the short cooldown */
  fprintf(stderr,"bt3: cpu transform: actor%d slot%d destino%d power %lld vs %lld, health %d vs %d, jump%d rama%d paso%d actual%d\n",who,best,bestDest,ownPow,enemyPow,ownHp,enemyHp,jump,family,tier,current);
 }
 return best;
}
/* Round 14: a retry of a CPU transformation whose last queued action never ran (overwritten before it executed):
   the caller requests it at once, like the post-collapse retransformation. */
int Port_CpuTransformRetry(int who){return who>=0&&who<CT_N&&sCpuTactics[who].failCount>=2;}
static void Port_CpuTacticsQueued(BtlActJChr *c,int slot,int success){
 static const int cooldowns[]={240,150,90};int p=Port_Setting("cpu_tactics_preset",1),who=c->player,wait,chain;
 if(who>=0&&who<CT_N){chain=sCpuChain[who];sCpuChain[who]=0;}else chain=0;
 if(!success||who<0||who>=CT_N)return;if(p<0||p>2)p=1;
 if(Port_Setting("cpu_adaptive_learning",1)){
  BtlActJGauge *qg=BtlMember_GetActiveGauge(c);
  sCpuPatternNoteAction[who]=235;
  sCpuPatternNoteHp[who]=qg?qg->health:0;
  sCpuPatternNoteTime[who]=0;
 }
 wait=chain?30:cooldowns[p]; /* Round 18: 30, not 10: a queued transformation under pressure needs time to start */
 /* Round 31: a quick transformation does not stop the fight, so the next decision can come sooner: the CPU changes
    form when the fight asks for it (a drop when the rival is far below, back up when it is not) */
 if(Port_QuickTransformPending(who)&&wait>45)wait=45;
  sCpuTactics[who].nextTransform=sCpuTactics[who].age+wait;
 fprintf(stderr,"bt3: cpu tactics: actor%d slot%d admitted through ordinary transform, cooldown%d ticks\n",who,slot,wait);}
/* ==== Round-6 CPU brain: per-tick sense, reactions, punish windows, character mechanics, spacing, economy, tag ====
   Called from ct_tick_body (inside ct_gate). Every action goes through the native queue/request or the input-hold
   layer; the clash backstop in Port_CpuTacticsTick still restores the queues of a fighter in a clash. */
static void ct_open_window(CtBrain *s,int kind,int len){int now=ct_now();s->winKind=kind;s->winOpen=now;s->winClose=now+len;s->winNew=kind;}
static int ct_window_open(int who){CtBrain *s;int now;if(who<0||who>=CT_N)return 0;s=&sCtB[who];now=ct_now();return s->sensed&&s->winKind&&now>=s->winOpen&&now<s->winClose;}
/* Distance, closing speed, the target's action transitions (punish windows), its evasion habits and transforms. */
static void ct_sense(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),tgt=Port_CamTarget(i),max=ct_read(g,4),la,ea,k;BtlActJChr *en;BtlActJGauge *eg;BtlActJMember *em;float *p1,*p2,dx,dy,dz,d;
 s->hpPct=max>0?(int)((long long)g->health*100/max):100;
 if(!s->hpMark||now-s->hpMarkAt>=150||now<s->hpMarkAt){s->hpMark=g->health;s->hpMarkAt=now;}
 else if(max>0&&(long long)(s->hpMark-g->health)*100>=(long long)max*15){s->adrenUntil=now+90;s->hpMark=g->health;s->hpMarkAt=now;}
 s->winNew=0;
 en=(tgt>=0&&tgt<BtlChar_GetCount()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
 if(!en||BtlChar_IsDead(en)){s->sensed=0;s->tgt=-1;return;}
 eg=BtlMember_GetActiveGauge(en);em=BtlMember_GetActive(en);
 p1=(float*)BtlChar_GetPos(c);p2=(float*)BtlChar_GetPos(en);
 if(!eg||!em||!p1||!p2){s->sensed=0;return;}
 dx=p1[0]-p2[0];dy=p1[1]-p2[1];dz=p1[2]-p2[2];d=ct_sqrtf(dx*dx+dy*dy+dz*dz);
 ea=BtlAct_GetCurrent(en);
 {int emax=ct_read(eg,4);s->eHpPct=emax>0?(int)((long long)eg->health*100/emax):100;}
 if(s->tgt!=tgt||!s->sensed){
  /* Round 20: what this fighter learned about its last rival is kept for that rival, and the new rival's memory
     comes back (team fights switch targets constantly; before, the habits of one foe were mixed with the next). */
  if(s->tgt>=0&&s->tgt<CT_N){for(k=0;k<3;k++)s->rivHurt[s->tgt][k]=s->hurtBy[k];for(k=0;k<4;k++)s->rivEvade[s->tgt][k]=s->foeEvade[k];}
  s->tgt=tgt;s->eAct=s->eLastAct=ea;s->d=s->lastD=d;s->closing=0.0f;s->winKind=0;s->eChara=em->chara;s->defSeenAct=-1;
  if(tgt<CT_N){for(k=0;k<3;k++)s->hurtBy[k]=s->rivHurt[tgt][k];for(k=0;k<4;k++)s->foeEvade[k]=s->rivEvade[tgt][k];}else for(k=0;k<4;k++)s->foeEvade[k]=0;
  s->lastEHpPct=s->eHpPct;s->sensed=1;
  if(Port_TargetHuman(tgt)&&ct_mem_on()&&!s->hurtBy[0]&&!s->hurtBy[1]&&!s->hurtBy[2])ct_mem_seed(s); /* Round 16 */
  return;
 }
 la=s->eAct;s->eLastAct=la;s->eAct=ea;s->lastD=s->d;s->d=d;s->closing=s->lastD-d;
 ct_r44_note(i,la,ea); /* Round 44b */
 if(ct_is_guard_act((uint16_t)ea)){sR80cGuardAny[i]++;if(!ct_is_guard_act((uint16_t)la))s->r70GuardAt=now;} /* round 70/80b/80c */
 if(d<=15.0f&&ea!=0){int q,freeQ=-1;for(q=0;q<32;q++){if(sR80cNear[q].cnt>0&&sR80cNear[q].act==ea){sR80cNear[q].cnt++;freeQ=-2;break;}if(freeQ<0&&sR80cNear[q].cnt==0)freeQ=q;}if(freeQ>=0){sR80cNear[freeQ].act=ea;sR80cNear[freeQ].cnt=1;}}
 if(la!=ea&&i<CT_N){int pc=ct_r69_cls(la),cc=ct_r69_cls(ea);if(pc!=cc){ai_bigram_record(sCtBig[i],pc,cc);if(ai_habit_record(&sCtHabit[i],(uint8_t)cc))sR80cHabitRec[i]++;}} /* round 69/80/80c */
 if(ct_is_down(ea)&&!ct_is_down(la))s->eDownAt=now;
 /* Round 11: fight memory. Each chunk of health we lose (>=1%) is booked to what the foe was doing; the counts
    halve when they grow large so recent habits weigh more. */
 if(s->lastHp>g->health&&max>0&&(long long)(s->lastHp-g->health)*100>=max){
  int cls=(ct_melee_act(ea)||ct_melee_act(la))?0:(BtlAct_IsTechniqueId(ea)||BtlAct_IsTechniqueId(la))?1:2,j;
  if(++s->hurtBy[cls]>40)for(j=0;j<3;j++)s->hurtBy[j]/=2;
  if(Port_TargetHuman(tgt)&&ct_mem_on())ct_mem_note_hurt(cls); /* Round 16: remembered between fights */
 }
 s->lastHp=g->health;
 /* Round 20: mood. Every second, damage dealt to the rival lifts it and damage taken lowers it (3 points per 1% of
    health), drifting back toward calm. Confident fighters press and take risks; frustrated ones turn cautious,
    except the proud, whose frustration turns into rage. */
 if(now-s->moodTick>=30||now<s->moodTick){int dE=s->lastEHpPct-s->eHpPct,dO=s->lastOwnPct-s->hpPct,ms;
  if(s->moodTick){if(dE>0&&dE<60)s->mood+=dE*3;if(dO>0&&dO<60)s->mood-=dO*3;
   if(ct_band(i)>=2){if(dO>=3&&dO<60)ct_stance_set(s,ST_DEFEND,45,now);else if(dE>=3&&dE<60)ct_stance_set(s,ST_PRESS,50,now);}} /* round 67 */
  if(s->mood>0)s->mood-=2;else if(s->mood<0)s->mood+=2;
  if(s->mood>100)s->mood=100;if(s->mood<-100)s->mood=-100;
  ms=s->mood>=50?1:s->mood<=-50?-1:0;
  if(ms!=s->moodState){s->moodState=ms;if(ms)fprintf(stderr,"bt3: cpu mood: actor%d %s (%d)\n",i,ms>0?"confident":((s->trait&CT_TR_PROUD)?"enraged":"frustrated"),s->mood);}
  s->moodTick=now;s->lastEHpPct=s->eHpPct;s->lastOwnPct=s->hpPct;}
 /* punish windows */
 {int r118open=0,r118on=i<CT_N&&sR118On[i]&&ct_r110_lv(i)>1&&Port_Setting("cpu_punish_r118",1); /* Round 118 */
 if(r118on){int oa=BtlAct_GetCurrent(c);r118open=ai_r118_block_tick(&sR118Bs[i],ct_melee_act(ea)&&!BtlAct_IsTechniqueId(ea),BtlAct_IsTechniqueId(ea),ct_is_guard_act((uint16_t)oa),ct_in_hitstun(oa),(int)(d*256.0f),ct_r110_lv(i));}
 if(BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la))sR101TechHp[i]=g->health>0?g->health:1; /* Round 101 A: health as the rival's technique starts */
 if(BtlAct_IsTechniqueId(la)&&!BtlAct_IsTechniqueId(ea)&&!ct_in_hitstun(ea)){
  sR101Whiff[i]=sR101TechHp[i]>0&&g->health>=sR101TechHp[i];sR101TechHp[i]=0; /* it missed this fighter */
  ct_open_window(s,1,(ct_r101_ok(i,0)&&sR101Whiff[i])?40:24);}       /* technique end */
 else if(ea>=0xE1&&ea<=0xE5&&!(la>=0xE1&&la<=0xE5))ct_open_window(s,2,24);                               /* getting up */
 else if(la==0x34&&ea!=0x34&&ct_idle_act(ea)&&d<=20.0f)ct_open_window(s,3,18);                         /* whiffed rush dash */
 else if(ea==0xEA&&la!=0xEA)ct_open_window(s,5,30);                                                    /* guard crash */
 else if(r118open)ct_open_window(s,8,sR118Bs[i].win_ticks_left>0?sR118Bs[i].win_ticks_left:AI_R118_WIN_LEN[4]); /* Round 118: a string we blocked, remembered 18 ticks (it opened in 2 of 1391 fighters when it had to match one exact tick) */
 else if(!r118on&&ct_melee_act(la)&&ct_idle_act(ea)&&d<=15.0f&&ct_is_guard_act((uint16_t)BtlAct_GetCurrent(c))&&Port_Setting("cpu_punish_r117",1))ct_open_window(s,8,20); /* Round 117 (kept when r118 is off) */
 else if(r118on&&la>=0x11B&&la<=0x120&&!(ea>=0x11B&&ea<=0x120)&&!BtlAct_IsTechniqueId(ea)&&d<=25.0f)ct_open_window(s,AI_R118_PW_KI_END,24); /* Round 118: its ki volley ended */
 else if(r118on&&ct_is_evasive(la)&&!ct_is_evasive(ea)&&ct_idle_act(ea)&&d<=20.0f)ct_open_window(s,AI_R118_PW_VANISH,18); /* Round 118: its vanish / step came out with nothing */
 else if(r118on&&(la==0xD5||la==0xD6||la==0xDF)&&!ct_flying(ea)&&!ct_in_hitstun(ea)&&d<=18.0f)ct_open_window(s,AI_R118_PW_LANDING,20); /* Round 118: it lands after a fall */
 else if(r118on&&BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la)&&d<=12.0f)ct_open_window(s,AI_R118_PW_CHARGE,22); /* Round 118: it starts a technique right next to us */
 else if(em->chara!=s->eChara&&Port_WasActorExhausted(tgt))ct_open_window(s,6,45);                     /* foe collapsed out of a form */
 else if(ea==0x37&&d>(Port_Setting("cpu_expert_punish",1)?15.0f:35.0f)){if(s->winKind!=4||now>=s->winClose)ct_open_window(s,4,45);else s->winClose=now+10;} /* charging (Round 27aj: mid range too) */
 }
 /* Round 27ak: the target shows its back up close (pros chase this: no guard from behind, ~20% more damage). */
 {extern s32 Port_ActorBackTurnedTo(s32,s32);
  int bt=d<=20.0f&&ct_idle_act(ea)&&Port_Setting("cpu_expert_combos",1)&&Port_ActorBackTurnedTo(tgt,i);
  if(bt&&!s->backSeen&&(!s->winKind||now>=s->winClose))ct_open_window(s,7,20);
  s->backSeen=bt;}
 /* learning: which way this opponent evades */
 if(ea!=la){if(ea==0x21||ea==0x1C)s->foeEvade[0]++;else if(ea==0x22||ea==0x1D)s->foeEvade[1]++;else if(ea==0x20||ea==0x1B)s->foeEvade[2]++;else if(ea==0x23)s->foeEvade[3]++;
  for(k=0;k<4;k++)if(s->foeEvade[k]>60){int j;for(j=0;j<4;j++)s->foeEvade[j]/=2;break;}}
 /* the opponent transformed upward: a tag-in check follows */
 if(em->chara!=s->eChara){int f0=0,t0=0,f1=0,t1=0;ct_tier(s->eChara,&f0,&t0);ct_tier(em->chara,&f1,&t1);if(f1&&f1==f0&&t1>t0)s->enemyTfUntil=now+150;s->eChara=em->chara;}
}
#include "mod_r126_punish.inc" /* Round 126 */
#include "mod_r168_energy.inc" /* Round 168 */
/* Defence and punish reactions are scheduled with a human delay; the target is re-checked when they fire. */
static void ct_react_detect(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int ea=s->eAct,la=s->eLastAct,delay,miss,pct,cid=m->chara,charAi=Port_Setting("cpu_character_ai",1);
 if(s->reactKind){if(BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la))ct_r168_note(i,AI_R168_D_OTHER,0);return;}
 /* Round 101 A: a whiffed Blast 2 / Ultimate: rush in, Dragon Dash in, or answer from range with a Blast 2 */
 if(s->winNew==1&&sR101Whiff[i]&&!ct_r126_ok(i)/* Round 126 answers it */&&ct_r101_ok(i,0)&&Port_Setting("cpu_punish_windows",1)&&ct_due(s->punishCd)){
  AiR101PunishIn in;BtlActJGauge *mg=BtlMember_GetActiveGauge(c);int k,cost=0,r;memset(&in,0,sizeof(in));sR101Whiff[i]=0;
  for(k=2;k<4;k++)if(BtlAct_CanUseTechnique(c,k)){int kc=BtlSuper_GetKiCost(c,k);if(kc>0&&(!cost||kc<cost))cost=kc;}
  in.dist_q8=(int32_t)(s->d*256.0f);in.diff=(uint8_t)ct_band(i);in.ticks_in_recov=(uint16_t)ai_r101_diff_delay_60(in.diff);in.est_recov_total=(uint16_t)(in.ticks_in_recov+40);
  in.my_ki=mg?ct_read(mg,12):0;in.b2_cost=cost;in.kind=AI_R101_PUNISH_WHIFF_B2;in.my_hitstun=(uint8_t)ct_in_hitstun(BtlAct_GetCurrent(c));in.opp_guard=(uint8_t)ct_is_guard_act((uint16_t)ea);
  in.p_dash_max_dist_q8=ct_r97_q(i,7,36*256);in.p_win_margin_q8=256;in.p_commit_prob_q8=ct_r97_q(i,6,218);if(in.p_commit_prob_q8>250)in.p_commit_prob_q8=250; /* Round 103: tuned */in.rng=ct_r101_rng(i,0x101Au);
  r=ai_r101_punish_decide(&in);
  if(r==AI_R101_PACT_FAST_B2&&ct_free(c,i)&&ct_super(c,i,0)){ct_r101_begin(i,0);s->punishCd=ct_now()+ct_jit(i,0x9A2u,20);
   if(sR101Tries[i][0]<=6)fprintf(stderr,"bt3: cpu r101: actor%d answers actor%d's whiffed super with a Blast 2 (d=%d)\n",i,s->tgt,(int)s->d);return;}
  if(r==AI_R101_PACT_SHORT_RUSH||r==AI_R101_PACT_DASH_RUSH){int dl=ct_jit(i,0x101Du,5);sR126Plan[i].act=0;s->reactKind=3;s->reactDue=ct_now()+dl;ct_r101_begin(i,0);
   if(sR101Tries[i][0]<=6)fprintf(stderr,"bt3: cpu r101: actor%d punishes actor%d's whiffed super (%s, d=%d)\n",i,s->tgt,r==AI_R101_PACT_DASH_RUSH?"dragon dash":"rush",(int)s->d);return;}}
 /* Round 101 B: a rival with a rush Blast 2 and the ki for it, waiting at its distance: step out of its line first */
 if(ct_r101_ok(i,1)&&s->sensed&&ct_due(sR101Cd[i])&&ct_due(s->defenseCd)&&ct_free(c,i)&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){
  BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0,*mg=BtlMember_GetActiveGauge(c);int k,rc=0;
  if(en&&eg&&mg)for(k=2;k<4;k++){int a=BtlAct_GetTechniqueAction(en,k);if(a>=0x11B&&a<=0x120){int kc=BtlSuper_GetKiCost(en,k);if(kc>0&&(!rc||kc<rc))rc=kc;}}
  if(rc){extern s32 Port_ActorBackTurnedTo(s32,s32);AiR101RushIn in;const CtR98 *hp=ct_r98_of(s->tgt);int center=22,tol=10,r,jit;
   memset(&in,0,sizeof(in));
   if(hp){int b,best=-1,bv=0;static const int mid[6]={3,9,16,27,47,70};for(b=0;b<6;b++)if(hp->b2d[b]>bv){bv=hp->b2d[b];best=b;}
    if(best>=0){int sh=ai_r98_share_q8(hp->b2d,6,best);if(sh>0){center=mid[best];in.prof_b2_dist_q8=center*256;in.prof_b2_freq_q8=(uint16_t)sh;}}}
   if(ct_idle_act(ea)&&s->d>=(float)(center-tol)&&s->d<=(float)(center+tol)){if(!sR101BandAt[i])sR101BandAt[i]=ct_now()?ct_now():1;}else sR101BandAt[i]=0;
   jit=ct_rand(i,0x101Eu,11);
   in.dist_q8=(int32_t)(s->d*256.0f);in.opp_ki=ct_read(eg,12);in.opp_rush_b2_cost=rc;in.my_ki=ct_read(mg,12);
   in.ticks_in_band=(uint16_t)(sR101BandAt[i]&&ct_now()-sR101BandAt[i]>jit?ct_now()-sR101BandAt[i]-jit:0);
   in.opp_has_rush_b2=1;in.opp_facing_me=(uint8_t)!Port_ActorBackTurnedTo(s->tgt,i);in.my_hitstun=(uint8_t)ct_in_hitstun(BtlAct_GetCurrent(c));in.diff=(uint8_t)ct_band(i);
   in.p_band_tol_q8=tol*256;in.p_anticip_prob_q8=ct_r97_q(i,8,154);in.p_vanish_ki_q8=90;in.rng=ct_r101_rng(i,0x101Bu);
   if(in.ticks_in_band>=12){r=ai_r101_rush_b2_read(&in);sR101BandAt[i]=0;
    if(r!=AI_R101_RUSH_NONE){s->beamSide^=1;
     if(ct_queue(c,i,s->beamSide?0x1C:0x1D)){ct_r101_begin(i,1);
      if(sR101Tries[i][1]<=6)fprintf(stderr,"bt3: cpu r101: actor%d steps out of actor%d's rush line (d=%d, rival ki %d)\n",i,s->tgt,(int)s->d,in.opp_ki);}}
    sR101Cd[i]=ct_now()+60+ct_jit(i,0x101Fu,30);}}}
 if(s->winNew&&Port_Setting("cpu_punish_windows",1)&&ct_due(s->punishCd)&&ct_r126_ok(i)){if(ct_r126_sched(i,c,m))return;} /* Round 126 */
 else if(s->winNew&&Port_Setting("cpu_punish_windows",1)&&ct_due(s->punishCd)){
  sR126Plan[i].act=0;
  pct=ct_md(i)?100:ct_band_pct(i)*(s->aggr+40)/100;
  if(charAi&&r135_mech(cid)==425&&Port_ActorEgo(i)>=80)pct=100;
  if(s->trait&CT_TR_COUNTER)pct+=25; /* Round 20: counter-punchers live for the opening */
  if(ct_r110_lv(i)>1){int dsh=0;if(s->winNew==4)pct=ct_r110_charge(i,pct,&dsh);sR110Dash[i]=dsh; /* Round 110: ki charge punish */
   pct=pct*ai_r110_obstruct_mul(&sR110L[i],ct_r110_tab(ct_r110_lv(i)))/256;if(ct_r110_lv(i)>=3&&s->hpPct<50)pct+=10;
   if(Port_Setting("cpu_punish_r117",1)){static const int fl[6]={0,0,20,35,50,65};int lv2=ct_r110_lv(i),wk=s->winNew<6?s->winNew:6,w=sR117Pl[i].weight_q8[wk];
    if(pct<fl[lv2])pct=fl[lv2];if(w>0&&w!=256)pct=pct*w/256;}
   if(s->winNew==8&&sR118On[i]&&Port_Setting("cpu_punish_r118",1)){int lv3=ai_r118_clamp(ct_r110_lv(i),1,5),p8=AI_R118_TRY_PCT[lv3-1],cb=sR118Bs[i].last_chain;
    if(cb>AI_R118_CHAIN_BONUS_BASE){int bo=(cb-AI_R118_CHAIN_BONUS_BASE)*AI_R118_CHAIN_BONUS_STEP;p8+=bo>AI_R118_CHAIN_BONUS_CAP?AI_R118_CHAIN_BONUS_CAP:bo;}if(pct<p8)pct=p8;}} /* Round 118 */ /* Round 117: a step floor (Gemini's 2.5..6 tries a fight), less of a punish that keeps failing on this rival */ /* failed interruptions push; below half health it presses (Confident) */
  if(ct_chance(i,0x9A1u+(unsigned)s->winNew,pct)){
   delay=ct_reaction_delay(i,&miss);delay=ct_r110_delay(i,s->winNew==3?AI_R110_REACT_RUSH_HSM:AI_R110_REACT_Z_COUNTER,delay,&miss);if(s->winNew==2&&delay<12)delay=12; /* arrive in the last ticks of getting up */
   if(!miss&&s->winClose-ct_now()>=delay+6){s->reactKind=3;s->reactDue=ct_now()+delay;return;}
  }
  s->punishCd=ct_now()+ct_jit(i,0x9A2u,20);
 }
 if(!Port_Setting("cpu_defense_mix",1)||!ct_due(s->defenseCd)){if(BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la))ct_r168_note(i,AI_R168_D_COOL,0);return;}
 if(ct_melee_act(ea)&&s->d<=12.0f&&(s->closing>0.05f||s->d<=6.0f)&&!(ea==s->defSeenAct&&s->tgt==s->defSeenTgt)){
  s->defSeenAct=ea;s->defSeenTgt=s->tgt;
  if(ct_r29_tank(i,s->tgt,(ea>=0xB4&&ea<=0xB6)?3:2)){s->stTank++;return;} /* Round 29: no read against a hit that cannot flinch me */
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  if(charAi){
   if(r135_mech(cid)==425){int ego=Port_ActorEgo(i);if(ego<50)pct/=2;else if(ego>=80)pct=pct*6/10;} /* UE Vegeta: tanks for ego, then trades */
   if(ct_is_bergamo(cid)&&Port_ActorBergamoStacks(i)<40)pct=pct*3/10;                    /* Bergamo eats hits early */
   if(ct_is_gomah(cid)&&Port_ActorGomahAdapt(i)<120&&s->hpPct>40)pct=pct*4/10;          /* Gomah adapts by taking hits */
   {int wt=Port_ActorWheelTurns(i);if(wt>=0&&wt<4&&s->hpPct>30)pct=pct*4/10;} /* round 149: he lets the light blows in: they turn his wheel */
  }
  pct+=s->hurtBy[0]>s->hurtBy[1]?(s->hurtBy[0]>12?20:s->hurtBy[0]):0; /* Round 11: rushes keep landing: guard them more */
  if(ct_r29_gap(i))pct+=30; /* Round 29: an outmatched fighter lives on evasion */
  pct=ct_r110_def(i,pct,ct_r110_type(ea)); /* Round 110 */
  if(ct_x_on(i))pct+=ct_xn(i,XN_GUARD); /* Round 169 */
  if(!ct_chance(i,0xDE1u,pct))return;
  delay=ct_reaction_delay(i,&miss);delay=ct_r110_delay(i,(ea==0x2B||ea==0x2C)?AI_R110_REACT_THROW_ESC:AI_R110_REACT_MELEE_GUARD,delay,&miss);if(miss){s->defenseCd=ct_now()+delay;return;}
  s->reactKind=1;s->reactDue=ct_now()+delay;return;
 }
 if(!ct_r168_def(i)&&BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la)){ /* Round 168: else ct_r168_decide */
  if(ct_r29_tank(i,s->tgt,4)){s->stTank++;ct_r168_note(i,AI_R168_D_TANK,0);return;} /* Round 29: full armour shrugs off beams too */
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  pct+=s->hurtBy[1]>s->hurtBy[0]?(s->hurtBy[1]>12?20:s->hurtBy[1]):0; /* Round 11: beams keep landing: dodge them more */
  pct=ct_r110_def(i,pct,ct_r110_type(ea)); /* Round 110 */
  if(!ct_chance(i,0xDE2u,pct)){ct_r168_note(i,AI_R168_D_DICE,0);return;}
  delay=ct_reaction_delay(i,&miss);delay=ct_r110_delay(i,AI_R110_REACT_KI_GUARD,delay,&miss);if(miss){s->defenseCd=ct_now()+delay;ct_r168_note(i,AI_R168_D_SLIP,0);return;}
  ct_r168_note(i,AI_R168_D_WAIT,0);s->reactKind=2;s->reactDue=ct_now()+delay;
 }
}
/* Vanish-step direction, weighted toward the sides this opponent uses least; never three times in a row. */
static int ct_pick_vanish(int who){
 static const int dir[4]={0x21,0x22,0x20,0x23},base[4]={30,30,25,15};
 CtBrain *s=&sCtB[who];int w[4],k,tot=0,sum=0,r;
 for(k=0;k<4;k++)tot+=s->foeEvade[k];
 for(k=0;k<4;k++){w[k]=base[k]+(tot>0?8*(tot-s->foeEvade[k])*10/(tot*4+1):0);if(!ct_act_ok(who,dir[k]))w[k]=0;sum+=w[k];}
 if(sum<=0)return -1;
 r=ct_rand(who,0x7A1u,sum);for(k=0;k<4;k++){if(r<w[k])return dir[k];r-=w[k];}
 return -1;
}
/* A fighter's own answers to an opening (1: done). */
static int ct_punish_char(BtlActJChr *c,int i,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int cid=m->chara,ki=ct_read(g,12),charAi=Port_Setting("cpu_character_ai",1);
 if(charAi){
  if(ct_is_hakai(cid)&&(s->eAct==0xEA||s->eHpPct<20)&&ct_super(c,i,1)){fprintf(stderr,"bt3: cpu brain: actor%d hakai finisher\n",i);return 1;}
  if(ct_is_bergamo(s->eChara)&&ct_band(i)>=2&&ki>=CT_KI_RESERVE&&ct_super(c,i,0))return 1;   /* burst Bergamo down before he stacks */
  if(s->tgt>=0&&Port_ActorWheelTurns(s->tgt)>=0&&ct_band(i)>=2&&ki>=CT_KI_RESERVE&&ct_super(c,i,0))return 1; /* round 149: before his wheel turns */
  if(ct_is_gomah(s->eChara)&&ct_band(i)>=2&&ki>=CT_KI_RESERVE&&ct_super(c,i,0))return 1;     /* and Gomah before he adapts */
  if(!Port_IsBeta25()&&cid==599&&kind==4&&s->d>35.0f&&ct_hold(i,CT_BTN_BLAST,20,35,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT))return 1; /* Granolah snipes a charging foe */
 }
 if((ct_md(i)&&s->eHpPct<25)||(ct_band(i)>=2&&(s->plan==3||kind==6)&&s->eHpPct<40)){if(ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){fprintf(stderr,"bt3: cpu brain: actor%d %s into window%d\n",i,s->supK==0?"ultimate":"super",kind);return 1;}}
 return 0;}
static void ct_punish(BtlActJChr *c,int i,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int cid=m->chara,ki=ct_read(g,12);if(ct_punish_char(c,i,g,m,kind))return;
 /* Round 27ai: a guard crash, a foe collapsing out of a form and a foe charging ki far away are the openings
    strong players spend a Blast 2 on (logged: only 13 supers in ~260 finishing plans). */
 if(Port_Setting("cpu_expert_punish",1)&&ct_band(i)>=2&&(kind==4||kind==5||kind==6)&&ki>=30000&&cid!=277
    &&ct_chance(i,0x9A5u+(unsigned)kind,ct_md(i)?90:ct_band(i)>=3?65:35)&&ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){
  fprintf(stderr,"bt3: cpu brain: actor%d expert punish, super into window%d (d=%d)\n",i,kind,(int)s->d);return;}
 ct_attack(c,i,s->d*s->d);
}
static void ct_react_exec(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int act=BtlAct_GetCurrent(c),ki=ct_read(g,12),now=ct_now(),ea,cid=m->chara,charAi=Port_Setting("cpu_character_ai",1);
 BtlActJChr *en=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;
 if(kind==3&&sR126Plan[i].act>0&&ct_r126_ok(i)&&ct_idle_act(act)&&s->cbStep>=s->cbN&&ct_window_open(i))ct_hold_cancel(i); /* Round 126: a button held for something else (guard, ki) gives way to the opening; it dropped most punishes */
 if(!en||BtlChar_IsDead(en)||ct_in_hitstun(act)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||ct_hold_active(i)){if(kind==2)ct_r168_note(i,AI_R168_D_BUSY,0);return;}
 ea=BtlAct_GetCurrent(en);
 if(kind==1){ /* incoming melee: guard hold / vanish step / side step */
  int wg,wv,wsd,r,done=0;
  if(!ct_melee_act(ea)||s->d>14.0f)return;
  ct_r110_obs(i,1); /* Round 110 */
  if(ct_md(i)){wg=55;wv=30;wsd=15;}else{wg=60;wv=10+5*ct_band(i);wsd=40-wv;}
  if(ct_x_on(i)&&Port_Setting("cpu_x_def",1)){int q=wsd*(ct_band(i)>=4?70:ct_band(i)==3?55:30)/100;wsd-=q;wg+=q*2/3;wv+=q-q*2/3;} /* Round 169: experts guard or vanish; the side step costs them more */
  if(ct_r133_on(i,1)){ /* Round 133: ki to spare, it slips more; a charged smash is not guarded but avoided */
   if(ki>=45000){wv+=12;wg-=12;}if(ct_r133_heavy(ea)){int q=wg*6/10;wg-=q;wsd+=q/2;if(ki>=CT_KI_RESERVE)wv+=q-q/2;else wsd+=q-q/2;}}
  if(cid==277){wg=60;wv=40;wsd=0;} /* Raichi: guard or vanish, nothing else */
  {BtlActJMember *xm=BtlMember_GetActive(c);if((cid==652||(cid==754&&xm&&((xm->costume>=0&&xm->costume<=5&&xm->costume%3)||xm->costume==6)))){wg=45;wv=40;wsd=15;}} /* round 35: Shantsa too */ /* XXI the sorcerer slips away (his warriors fight) */
  if(charAi){
   if(ct_is_hakai(cid))wg=wg*7/10;                                   /* gods of destruction trade blows */
   if(!Port_IsBeta25()&&cid==601){wg/=2;wv*=2;}                       /* Vados relies on evasion */
  }
  {extern s32 Port_ActorHitFromBehind(s32,s32); /* Round 27ak: a guard does nothing against a hit from behind */
   if(cid!=277&&Port_Setting("cpu_expert_defense",1)&&Port_ActorHitFromBehind(s->tgt,i)){wsd+=wg;wg=0;}}
  if(ki<CT_KI_RESERVE){wv=0;
   /* Round 27ai: a guard crash with no ki left means fatigue; with little ki, step aside more than guard. */
   if(cid!=277&&Port_Setting("cpu_expert_defense",1)){wsd+=wg/2;wg-=wg/2;}}
  if(cid!=277&&ct_r29_gap(i)){ /* Round 29: outmatched (power gap): side steps first, a few free every 5 s, then ki */
   if(ct_r29_evade_free(i)){wg=15;wv=ki>=CT_KI_RESERVE?25:0;wsd=60;}else if(ki>=CT_KI_RESERVE){wg=40;wv=60;wsd=0;}else{wg=100;wv=0;wsd=0;}}
  {int wa=0;extern s32 Port_ActorHitFromBehind(s32,s32);
   /* Round 27al: the Auto-Counter stance (actions 0x67..0x69: hold guard, tap Ki). Entered as a rush lands it is
      the Sonic Sway (0x67's first ten frames, characters with the sway: the attacker loses 2000 ki), otherwise an
      Auto-Counter. It drains ki every frame and does nothing against smashes or from behind: only with ki to spare. */
   if(Port_Setting("cpu_expert_counters",1)&&cid!=277&&ki>=30000&&ct_band(i)>=3&&!Port_ActorHitFromBehind(s->tgt,i))wa=ct_md(i)?12:7;
   /* Round 42: 2 stances in 31 fights. Against a rival whose damage is mostly rushes (what the stance counters),
      from Normal up, more often. */
   if(Port_Setting("cpu_expert_counters",1)&&cid!=277&&ki>=30000&&ct_band(i)>=2&&!Port_ActorHitFromBehind(s->tgt,i)&&s->hurtBy[0]>2*(s->hurtBy[1]+s->hurtBy[2])&&s->hurtBy[0]>0)wa+=8;
   r=ct_rand(i,0xDF1u,wg+wv+wsd+wa>0?wg+wv+wsd+wa:1);
   if(wa&&r>=wg+wv+wsd){if(ct_queue(c,i,0x67)){ct_hold(i,CT_BTN_GUARD,20,34,0);done=1;
    fprintf(stderr,"bt3: cpu brain: actor%d takes the auto-counter stance against actor%d\n",i,s->tgt);}}
  else if(r>=wg&&r<wg+wv){int v=ct_pick_vanish(i);if(v>=0&&ct_queue(c,i,v)){done=1;ct_r29_evaded(i,g);}}
  else if(r>=wg+wv){s->sideStep^=1;if(ct_queue(c,i,s->sideStep?0x1D:0x1C)){done=1;ct_r29_evaded(i,g);}}}
  if(!done)ct_guard(c,i,18,36,0);
  s->defenseCd=now+((done&&ct_r29_gap(i)&&s->evRun<Port_Setting("cpu_evasion_chain",3))?20:ct_jit(i,0xDF2u,ct_md(i)?20:40)); /* Round 29: evasion chains */
  return;
 }
 if(kind==2){ /* incoming technique / beam */
  if(!BtlAct_IsTechniqueId(ea)){ct_r168_note(i,AI_R168_D_OVER,0);return;}
  ct_r168_note(i,AI_R168_D_DONE,0);ct_r110_obs(i,2); /* Round 110 */
  /* Round 19: beam clashes. 392 logged fights had none: an incoming beam was always dodged from range, and at mid
     range against a comparable rival the code deferred to a "clash module" that did nothing (no guard, no answer).
     Now a fighter facing a beam aimed at it answers with a beam of its own (never a rush technique), so the two
     meet head-on and the native beam struggle starts; allies can then join it through the assist system. The
     chance grows with difficulty and with a comparable rival, and drops when far weaker, hurt or surviving. */
  /* Round 56 (r51 logs: 0 beam clashes in 20 fights): in a 1 vs 1 the two always face each other, so the mutual
     lock is not asked for there; up to 90 units (was 70). Why an incoming beam was not answered is logged (capped). */
  {int mutual=BtlChar_GetCount()<=2||(Port_CamTarget(i)==s->tgt&&Port_CamTarget(s->tgt)==i);
   float clashReach=(float)ai_beam_clash_reach(ct_band(i),ki); /* Round 72: 150 on Hard/VH with ki >= 60000 */
   if(Port_Setting("cpu_beam_clash",1)&&s->r56ClashSaid<6&&!(ea>=0x11B&&ea<=0x120)&&!(s->d>12.0f&&s->d<clashReach&&ki>=30000&&mutual)){s->r56ClashSaid++;
    fprintf(stderr,"bt3: cpu beam clash: actor%d does not answer actor%d's beam (d=%d, ki %d, %s)\n",i,s->tgt,(int)s->d,ki,!mutual?"not facing each other":ki<30000?"low ki":"distance");}
  {BtlActJGauge *egC=en?BtlMember_GetActiveGauge(en):0;int oppKiC=egC?ct_read(egC,12):0;
  if(Port_Setting("cpu_beam_clash",1)&&!(ea>=0x11B&&ea<=0x120)&&ai_r82_beam_clash_ok(ki,oppKiC,s->hpPct,(int)s->d)&&s->d<clashReach&&!ct_is_moro(cid)
     &&mutual){
   static const int bp[5]={10,15,25,30,30};static const int sl[3]={3,2,4};
   int pct=(s->trait&(CT_TR_PROUD|CT_TR_ARROGANT))?55:bp[ct_band(i)],k2;
   if(ct_chance(i,0xBC1u,pct))for(k2=0;k2<3;k2++)if(BtlAct_CanUseTechnique(c,sl[k2])&&(sl[k2]==4||!ct_r128_mp(c,i))){int ta=BtlAct_GetTechniqueAction(c,sl[k2]);
    if(ta>=0x11B&&ta<=0x120)continue;
    BtlAct_SetQueue(c,0,ta);ct_note(i,0x106);s->defenseCd=now+ct_jit(i,0xBC2u,90);
    fprintf(stderr,"bt3: cpu beam clash: actor%d answers actor%d's beam with slot%d (d=%d, %d%%)\n",i,s->tgt,sl[k2],(int)s->d,pct);
    return;}
  }}}
  /* Round 27aj (SuperCombo BT3 Defense; very hard CPU footage): every rush-type Blast 2 crushes a guard, so a
     rush super coming in close is vanished (ki allowing) or stepped around, never guarded. */
  /* Round 201: nobody expects the body change: it is read one time in three (bc_read), or it never caught a CPU. */
  if(ea==0x11D&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){extern int Port_BodyChangeUltimate(void*) __attribute__((weak)),Port_BodyChangeSoul(int);
   if(Port_BodyChangeUltimate&&Port_BodyChangeSoul(s->tgt)&&Port_BodyChangeUltimate(BtlChar_Get(s->tgt))&&!ct_chance(i,0xBD1u,Port_Setting("bc_read",33))){
    fprintf(stderr,"bt3: cpu brain: actor%d does not read actor%d's body change\n",i,s->tgt);s->defenseCd=now+75;return;}}
  if(ea>=0x11B&&ea<=0x120&&s->d<=30.0f&&cid!=277&&Port_Setting("cpu_expert_defense",1)){
   int v=ki>=CT_KI_RESERVE?ct_pick_vanish(i):-1;s->beamSide^=1;
   if(!(v>=0&&ct_queue(c,i,v))&&!ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);
   fprintf(stderr,"bt3: cpu brain: actor%d slips actor%d's rush super (%s)\n",i,s->tgt,v>=0?"vanish":"side step");
   s->defenseCd=now+ct_jit(i,0xDF4u,60);return;}
  if(ct_r168_def(i)){ct_r168_shield(i,c,g);return;} /* Round 168 */
  if(s->d<=40.0f&&cid!=277&&ct_r29_gap(i)){s->beamSide^=1; /* Round 29: outmatched: step around the beam, no guard */
   if(ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_r29_evaded(i,g);else ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);
   s->defenseCd=now+ct_jit(i,0xDF3u,60);return;}
  if(s->d>40.0f){s->beamSide^=1;if(!(ki>=CT_KI_RESERVE&&ct_queue(c,i,s->beamSide?0x21:0x22)))ct_queue(c,i,s->beamSide?0x1C:0x1D);}
  else if(s->d>25.0f){s->beamSide^=1;if(!ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);}
  else{
   BtlActJMember *em=BtlMember_GetActive(en);long long myP=Port_CharaPowerValue(cid,m->costume),enP=em?Port_R214Pow(em):0;
   int comparable=myP>0&&enP>0&&myP*2>=enP&&enP*2>=myP;
   (void)comparable;ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END); /* Round 19: the clash answer is above; otherwise guard */
  }
  s->defenseCd=now+ct_jit(i,0xDF3u,60);
  return;
 }
 if(kind==3){ /* punish window */
  if(!ct_window_open(i)||!ct_idle_act(act))return;
  if(sR126Plan[i].act>0&&ct_r126_ok(i)){ct_r126_exec(i,c,g,m);sR126Plan[i].act=0;return;} /* Round 126 */
  if(s->winKind==4&&sR110ChgCancel[i]){sR110ChgCancel[i]=0;s->punishCd=now+ct_jit(i,0x9A3u,45);return;} /* Round 110: the mid-way cancel (ChargeReactionCancel) */
  sR117ObsWin[i]=s->winKind;ct_r110_obs(i,3);
  if(s->winKind==4&&sR110Dash[i]){sR110Dash[i]=0;if(s->d>15.0f&&ct_queue(c,i,0x34)){fprintf(stderr,"bt3: cpu ladder: actor%d dashes at actor%d charging ki (d=%d)\n",i,s->tgt,(int)s->d);s->punishCd=now+ct_jit(i,0x9A3u,45);return;}}
  ct_punish(c,i,g,m,s->winKind);
  s->punishCd=now+ct_jit(i,0x9A3u,45);
 }
}
/* Queues a transformation into `destId` through the ordinary admission (scope, model, stock, exception rules). */
static int ct_transform_to(BtlActJChr *c,int who,int destId){
 static const int q[5]={0x94c,0x954,0x958,0x95c,0x960};int k,r;BtlActJMember *m=BtlMember_GetActive(c);
 if(!m||!Port_CpuTransformOverride(c)||Port_ClashActorBusy(who))return 0;
 for(k=0;k<5;k++)if(ct_read(c,q[k])!=-1)return 0;
 if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return 0;
 for(k=0;k<4;k++){int dest=Port_Beta8FormSlotTargetForCostume(m->chara,m->costume,k,BtlParam_GetSlotId(c,k));
  if(dest!=destId||!Port_IsFormAllowed(m->chara,m->costume,dest)||ct_form_locked(c,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
  r=BtlAct_QueueTransform(c,k);Port_CpuTacticsQueued(c,k,r);
  if(r){fprintf(stderr,"bt3: cpu brain: actor%d transforms %d->%d (slot%d)\n",who,m->chara,destId,k);return 1;}
 }
 return 0;
}
/* Round 145: Vegeta (Kakumei) Traje 5, "Ego and Instinct", as Trunks (U.12) with his two styles: the Ultra Instinct for speed and
   dodging (rival far, firing from range, an Ultimate on its way), the Ultra Ego for the exchange (rival on top of him or coming in,
   or to finish him). Each one at least 8 s, at most 4 changes a minute, never while a change is running. */
static int sKakAt[CT_N],sKakWas[CT_N],sKakSw[CT_N][4],sKakD[CT_N],sKakExch[CT_N];
static void ct_kak_style(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int cid=m->chara,now=ct_now(),st=kak_ego_instinct(cid,m->costume),k,o,ea,melee,shot,closing,held,want=0,budget=0,rhp=100;
 BtlActJChr *en;BtlActJGauge *eg;extern int BtlAct_GetQueued(BtlActJChr*);
 if(!st){sKakWas[i]=0;return;}
 if(s->tgt<0||!ct_due(s->charCd)||!ct_free(c,i))return;
 if(now<sKakAt[i]){sKakAt[i]=now;for(k=0;k<4;k++)sKakSw[i][k]=0;sKakExch[i]=now;} /* another fight: its clock starts again */
 if(cid!=sKakWas[i]){
  if(kak_ego_pair(sKakWas[i],cid,m->costume)){for(o=0,k=1;k<4;k++)if(sKakSw[i][k]<sKakSw[i][o])o=k;sKakSw[i][o]=now?now:1;}
  sKakWas[i]=cid;sKakAt[i]=now;
 }
 en=BtlChar_Get(s->tgt);if(!en)return;
 eg=BtlMember_GetActiveGauge(en);if(eg&&ct_read(eg,4)>0)rhp=(int)((long long)eg->health*100/ct_read(eg,4));
 ea=BtlAct_GetCurrent(en);melee=ct_melee_act(ea);shot=BtlAct_IsTechniqueId(ea);
 closing=sKakD[i]>0&&(float)sKakD[i]-s->d>=1.5f;sKakD[i]=(int)s->d;
 if((melee&&s->d<=22.0f)||s->d<=9.0f)sKakExch[i]=now;
 for(k=0;k<4;k++)if(!sKakSw[i][k]||now-sKakSw[i][k]>=1800)budget++;
 held=now-sKakAt[i];
 if(!budget||held<240||ct_in_hitstun(BtlAct_GetCurrent(c))||Port_QuickTransformRunning(i)||(BtlAct_GetCurrent(c)>=0xEC&&BtlAct_GetCurrent(c)<=0xF0))return;
 if(st==1)want=!shot&&!(melee&&s->d<=9.0f)&&((s->d<=22.0f&&(melee||closing))||s->d<=9.0f||(rhp<25&&s->d<=30.0f));
 else want=(shot&&s->d>=14.0f)||(s->d>=45.0f&&now-sKakExch[i]>=90)||(s->hpPct<20&&s->d>=22.0f);
 if(!want)return;
 sCtStyleUntil[i]=now+90;
 if(ct_transform_to(c,i,kak_ego_other(cid,m->costume))){BtlAct_Request(c,BtlAct_GetQueued(c));s->sgArmorUntil=now+30;s->charCd=now+40;
  fprintf(stderr,"bt3: cpu style: actor%d Vegeta (Kakumei) -> %s (d=%.0f, %s)\n",i,st==1?"Ultra Ego":"Ultra Instinct",s->d,shot?"rival firing":melee?"attacking":closing?"closing in":"range");}
 else s->charCd=now+12;
}
/* P2: character mechanics that are not reactions. */
static void ct_char_ai(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int cid=m->chara,now=ct_now(),ki=ct_read(g,12);
 if(!Port_Setting("cpu_character_ai",1))return;
 ct_kak_style(i,c,m); /* round 145 */
 if(kak_cape(cid)&&s->tgt>=0&&s->sensed&&ct_due(s->charCd)&&ct_free(c,i)){ /* round 176: the calm in time, and the great blow before the other one leaves */
  int k,mine=0,his=0,w;for(k=0;k<CT_N&&k<BtlChar_GetCount();k++)if(BtlChar_Get(k)&&ct_hp_pct_of(k)>0){if(k==i||!Port_IsEnemy(i,k))mine++;else his++;}
  w=Port_R176Cpu(i,(int)s->d,s->hpPct,s->eHpPct,his>mine);
  if(w==2&&!ct_melee_act(s->eAct)&&BtlSkill_GetId(c,1)>0&&ct_skill_ok(c,i,1)){BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,1));s->b1Use[1]++;s->b1Last=2;s->charCd=now+120;fprintf(stderr,"bt3: cpu brain: actor%d calms the shadow (d=%.0f)\n",i,s->d);return;}
  if(w==5&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)&&ct_super(c,i,1)){s->charCd=now+90;return;}
 }
 /* Round 30 (every Traje since 30e): Trunks (U.12) fights the way the comic shows: the Ultra Super Saiyajin for the exchange up close
    (strength, toughness), back to the Super Saiyajin for speed when the rival opens the distance or the ki runs low. */
 if((cid==511||cid==813)&&s->tgt>=0&&ct_due(s->charCd)&&ct_free(c,i)){
  /* Round 30d, as the Multiverse comic shows him against Vegeta: the Ultra SSJ only when it is needed (to stop or take
     a blow in an exchange, or to land a heavy one up close), back to the Super Saiyajin for the sword and the speed. */
  /* Round 30e: the Ultra SSJ clock starts whenever he reaches it (an ordinary transform too: in 30d it started at 0 and
     he dropped it at once), and he keeps it at least ~3 s unless the ki runs out or the rival is far away. */
  /* Round 30g: he masters both forms (no ki for the switch, light drain), so he switches the moment the fight asks:
     Ultra SSJ when the rival comes into the exchange (attacking up close, on top of him, or wearing him down up
     close); SSJ when the rival takes the distance, fires from range, or the exchange is over. Short holds (2 s in
     SSJ, 3 s in Ultra SSJ) keep him from flickering. */
  /* Round 30i (the 30g logs): the switch was only queued, so it waited behind the fight (four "-> SSJ" in a row
     before it happened) and the Ultra SSJ came too late, with the rival already on top of him. Now the switch
     starts at once while he is free, with half a second of super armour (a mastered form, no opening), and he
     takes the Ultra SSJ as the rival closes in, before the exchange. The form clock only moves when the form
     really changes. */
  /* Round 37 (the r36 logs: 20, 9 and 41 form changes in three fights against Vegeta): the ordinary transform system
     pulled him back to Ultra SSJ (more power) every time the style dropped to SSJ, and a switch was asked up to four
     times before it showed. Now the style alone decides in SSJ / Ultra SSJ (from base the ordinary system climbs),
     Ultra SSJ holds at least 8 s and SSJ 5 s, he drops back only with the rival far (35+) and no exchange for 3 s (or
     after 20 s with no melee at 22+), at most 4 switches a minute, and never while a change is running. */
  static int sTrSw[CT_N][4],sTrExch[CT_N];int trBudget=0,trK,trBusy=Port_QuickTransformRunning(i)||(BtlAct_GetCurrent(c)>=0xEC&&BtlAct_GetCurrent(c)<=0xF0);
  static int sUssjAt[CT_N],sSsjAt[CT_N],sTrWas[CT_N],sTrPrevD[CT_N];BtlActJChr *en=BtlChar_Get(s->tgt);
  int ea=en?BtlAct_GetCurrent(en):0,held,melee=ct_melee_act(ea),shot=en&&BtlAct_IsTechniqueId(ea),closing;
  extern int BtlAct_GetQueued(BtlActJChr*);
  if(cid!=sTrWas[i]){if(cid==813)sUssjAt[i]=now;else sSsjAt[i]=now;if(sTrWas[i]){int o=0;for(trK=1;trK<4;trK++)if(sTrSw[i][trK]<sTrSw[i][o])o=trK;sTrSw[i][o]=now?now:1;}sTrWas[i]=cid;} /* round 46: a switch spends the budget when it happens, not when it is asked (r42: asked 3 times, the rival's blow cut it) */
  held=now-(cid==813?sUssjAt[i]:sSsjAt[i]);
  closing=sTrPrevD[i]>0&&(float)sTrPrevD[i]-s->d>=1.5f;sTrPrevD[i]=(int)s->d;
  if((melee&&s->d<=22.0f)||s->d<=9.0f)sTrExch[i]=now;
  /* Round 60: the fluid style stays (4 switches a minute, SSJ 5 s, Ultra SSJ 8 s); what round 59 keeps is the exit:
     he leaves the Ultra SSJ with the rival really away (60+) or firing from range, not after every knock-away
     that throws him 35 out only for the rival to come straight back. */
  for(trK=0;trK<4;trK++)if(!sTrSw[i][trK]||now-sTrSw[i][trK]>=1800)trBudget++;
  if(trBusy||!trBudget)return;
  if(cid==511&&held>=150&&!shot&&!(melee&&s->d<=9.0f)&&!ct_in_hitstun(BtlAct_GetCurrent(c))&&((s->d<=22.0f&&(melee||closing))||s->d<=9.0f||(s->hpPct<50&&s->d<=14.0f))){ /* round 46: not under the blow itself: as the rival comes in */
   sCtStyleUntil[i]=now+90;
   if(ct_transform_to(c,i,813)){BtlAct_Request(c,BtlAct_GetQueued(c));s->sgArmorUntil=now+30;s->charCd=now+40;
    fprintf(stderr,"bt3: cpu style: actor%d Trunks (U.12) -> Ultra SSJ (d=%.0f, rival %s)\n",i,s->d,melee?"attacking":closing?"closing in":"on top of him");}
   else s->charCd=now+12;return;}
  if(cid==813&&held>=240&&((s->d>=60.0f&&now-sTrExch[i]>=90)||(shot&&s->d>=35.0f)||(held>=600&&!melee&&s->d>=35.0f&&now-sTrExch[i]>=120))){
   sCtStyleUntil[i]=now+90;
   if(ct_transform_to(c,i,511)){BtlAct_Request(c,BtlAct_GetQueued(c));s->sgArmorUntil=now+30;s->charCd=now+40;
    fprintf(stderr,"bt3: cpu style: actor%d Trunks (U.12) -> SSJ (d=%.0f, %s)\n",i,s->d,shot?"rival firing":s->d>=22.0f?"rival at range":"exchange over");}
   else s->charCd=now+12;return;}
 }
 /* Black Goku / Rose: badly hurt, back off, charge for 60 ticks, then return (zenkai press is the archetype). */
 if(r135_mech(cid)==426||r135_mech(cid)==355||r135_mech(cid)==357){
  if(s->backoffPhase==1){if(ct_due(s->backoffAt)){s->backoffPhase=0;if(ct_free(c,i)&&ct_charge(c,i,60,60,CT_HOLD_CANCEL_ON_HIT,0))fprintf(stderr,"bt3: cpu brain: actor%d backs off to charge\n",i);}return;}
  if(s->hpPct<30&&s->d<40.0f&&ct_due(s->charCd)&&ct_free(c,i)){
   if(ct_queue(c,i,ki>=CT_KI_RESERVE?0x20:0x1B)){s->backoffPhase=1;s->backoffAt=now+12;}
   s->charCd=now+ct_jit(i,0xB1u,600);return;
  }
 }
 /* Round 27: a giant Gomah with the Evil Third Eye: close in and grab to tear it off (Piccolo / Majin Kuu). */
 {extern int Port_GomahEye(int);
  if((s->eChara==289||s->eChara==287)&&s->tgt>=0&&Port_GomahEye(s->tgt)>0&&ct_due(s->charCd)&&ct_free(c,i)&&s->sensed){
   if(s->d<=20.0f){BtlAct_SetQueue(c,0,0xB5);s->charCd=now+ct_jit(i,0x3E7u,150);fprintf(stderr,"bt3: cpu brain: actor%d grabs at Gomah's Third Eye\n",i);return;}
   if(s->d<=60.0f&&ct_rand(i,0x3E8u,100)<35){BtlAct_SetQueue(c,0,0x34);s->charCd=now+40;return;}
  }}
 /* Round 196: Ginyu (86), Tagoma with his soul and Cold = Ginyu: the ultimate IS the Body Change. In trouble (hurt, beaten
    down, outnumbered or outpowered: plat_body_change.c) and with a body worth it, he goes for that one: charges until the
    ultimate is ready, closes in and throws it, and again if it misses. Never on a body that is not worth it (ct_super). */
 {extern int Port_BodyChangeUltimate(void*) __attribute__((weak)),Port_BodyChangeBest(int),Port_BodyChangeSoul(int);extern int gPortTarget[];
 if(i<CT_N&&Port_BodyChangeUltimate&&Port_BodyChangeUltimate(c)&&Port_BodyChangeSoul(i)){
  /* MAX POWER is what the ultimate asks for, and it takes one stock: with none he fights on as always. His own clock
     (bcCd), not the one the other habits share. */
  static int said[CT_N],bcCd[CT_N];int best=Port_BodyChangeBest(i),mpw=BtlChar_TestFlag(c,6)!=0,can=best>=0&&(mpw||ct_read(g,20)>=100000);
  if(now<bcCd[i]-400)bcCd[i]=0; /* (a new fight) */
  /* Round 202: the grab opens the way to it. One that lands puts the rival on the floor: time to charge to MAX, or to leap
     at him as he gets up. bc_grab: how often he tries it from close in, in percent (0: never). */
  static int gCd[CT_N],gAt[CT_N];int ca=BtlAct_GetCurrent(c),after;
  if(now<gCd[i]-400)gCd[i]=0;if(now<gAt[i])gAt[i]=0;
  if((ca==0xB7||ca==0xB9||ca==0xBB)&&can&&s->tgt==best){if(!gAt[i]||now-gAt[i]>60)fprintf(stderr,"bt3: cpu brain: actor%d has grabbed the body he wants: now the body change\n",i);gAt[i]=now;bcCd[i]=0;}
  after=gAt[i]&&now-gAt[i]<150;sBodyNext[i]=can&&after?now+10:0;
  sBodyWant[i]=can?now+40:0;
  {static int tr[CT_N];if(now<tr[i])tr[i]=0;if(now>=tr[i]+150&&Port_Setting("bc_trace",0)){tr[i]=now;
   fprintf(stderr,"bt3: bc trace: actor%d best %d tgt %d can %d max %d ki %d stock %d d %d act 0x%X rival 0x%X on %d free %d cd %d\n",i,best,s->tgt,can,mpw,ct_read(g,12),ct_read(g,20),(int)s->d,BtlAct_GetCurrent(c),s->eAct,best>=0?gPortTarget[best]:-9,ct_free(c,i),bcCd[i]-now);}}
  if(can&&now>=bcCd[i]){
   if(s->tgt!=best){gPortTarget[i]=best;bcCd[i]=now+10;if(said[i]++<12)fprintf(stderr,"bt3: cpu brain: actor%d wants actor%d's body (hp %d%%)\n",i,best,s->hpPct);return;}
   if(!mpw&&BtlAct_GetCurrent(c)==0x37&&s->sensed&&!ct_threat(i)){sBodyAct[i]=now+1;if(!ct_hold_active(i))ct_charge(c,i,60,120,CT_HOLD_CANCEL_ON_HIT,0);return;} /* round 201: on with it until MAX */
   if(s->sensed&&ct_body_free(i,c,ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)&&s->d<=24.0f)){
    /* The plain grab (0xB5) only against a guard, right in front of him: of 35 on purpose at anything else none landed. The
       fast one (0xB6, twice the speed: only some bodies have it, Tagoma's among them) is what does land. Those of his own
       routes lead to the body change all the same. */
    int fast=ct_fast_grab(c);
    int held=ct_is_guard_act((uint16_t)s->eAct);
    if(!after&&now>=gCd[i]&&s->d<=(float)(Port_Setting("bc_grab_reach",11)+(fast?3:0))&&(held||(fast&&!ct_melee_act(s->eAct)&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)))&&!(mpw&&(s->backSeen||s->eAct==0x37))){
     if(Port_Setting("bc_grab",60)>0&&ct_chance(i,0xBD2u,Port_Setting("bc_grab",60))){sBodyGrab[i]=sBodyGo[i]=now+14; /* a guard is what a grab is for */gCd[i]=now+120;bcCd[i]=now+20;ct_hold_cancel(i);BtlAct_SetQueue(c,0,fast?0xB6:0xB5);ct_note(i,0xB5);sBodyAct[i]=now+1;
      fprintf(stderr,"bt3: cpu brain: actor%d grabs to open the body change (hp %d%%, rival 0x%X, max %d)\n",i,s->hpPct,s->eAct,mpw);return;}
     gCd[i]=now+40;}
    if(BtlAct_CanUseTechnique(c,4)){
     /* He leaps at the rival: the surest moment is a rival charging, reeling or with his back turned; the others wait
        while there is MAX POWER left. */
     BtlActJGauge*bg=BtlMember_GetActiveGauge(BtlChar_Get(best));int tired=bg&&ct_read(bg,12)<CT_KI_RESERVE; /* (no ki to vanish with) */
     int away=gPortTarget[best]>=0&&gPortTarget[best]!=i&&!ct_free(BtlChar_Get(best),best), /* round 201: in a team fight, busy with somebody else */
      open=away||tired||after||s->eAct==0x37||s->backSeen||(ct_in_hitstun(s->eAct)&&s->d<=24.0f),left=ct_read(g,28)/(BtlParam_GetMaxPowerDrain?(BtlParam_GetMaxPowerDrain(c)>0?BtlParam_GetMaxPowerDrain(c):100):100);
     {int k,near=0; /* another rival on top of him cuts the leap short: he waits a little for a gap (bc_calm) */
      for(k=0;k<BtlChar_GetCount()&&k<CT_N;k++)if(k!=best&&ct_alive_enemy(i,k)&&gPortTarget[k]==i&&ct_dist_ab(i,k)<=(float)Port_Setting("bc_calm",22)&&!ct_in_hitstun(BtlAct_GetCurrent(BtlChar_Get(k)))&&!ct_is_down(BtlAct_GetCurrent(BtlChar_Get(k))))near=1;
      if(near&&left>90){bcCd[i]=now+4;return;}}
     if(s->d<=(float)(open?46:40)&&(open||left<Port_Setting("bc_wait",250))&&(!ct_is_down(s->eAct)||(after&&s->eAct>=0xE1&&s->eAct<=0xE5))&&!BtlAct_IsTechniqueId(s->eAct)&&!Port_TechBanned(i,BtlAct_GetTechniqueAction(c,4))){
      BtlAct_SetQueue(c,0,BtlAct_GetTechniqueAction(c,4));ct_note(i,0x106);bcCd[i]=now+75;ct_hold_cancel(i);sBodyAct[i]=now+1;sBodyGo[i]=now+14;sBodyGrab[i]=0;
      fprintf(stderr,"bt3: cpu brain: actor%d goes for the body change (hp %d%%, d=%d, rival 0x%X%s, %d left)\n",i,s->hpPct,(int)s->d,s->eAct,open?" open":"",left);return;}
     if(s->d>(open?40.0f:12.0f)&&BtlAct_GetCurrent(c)!=0x34){ct_hold_cancel(i);BtlAct_SetQueue(c,0,0x34);bcCd[i]=now+12;sBodyAct[i]=now+1;return;} /* dash in */
     bcCd[i]=now+(after?2:6);
    }else if(!mpw&&(ct_charge_safe(i)||(after&&ct_is_down(s->eAct))||((s->d>16.0f||(gPortTarget[best]>=0&&gPortTarget[best]!=i))&&!ct_melee_act(s->eAct)&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_threat(i)))&&
      ct_charge(c,i,BtlMember_IsKiFull(c)?60:100,BtlMember_IsKiFull(c)?120:200,CT_HOLD_CANCEL_ON_HIT,0)){bcCd[i]=now+12;sBodyAct[i]=now+1;
     if(said[i]++<12)fprintf(stderr,"bt3: cpu brain: actor%d charges for the body change (hp %d%%)\n",i,s->hpPct);return;}
    else if(!mpw&&s->d<=16.0f&&ct_read(g,12)>=CT_KI_RESERVE&&!ct_melee_act(s->eAct)&&ct_queue(c,i,0x20)){bcCd[i]=now+14;sBodyAct[i]=now+1;return;} /* room first */
   }
  }
 }}
 {extern int Port_BodyChangeSoul(int),Port_BodyChangeUltimate(void*) __attribute__((weak));if(i<CT_N&&Port_BodyChangeUltimate&&!Port_BodyChangeUltimate(c)&&Port_BodyChangeSoul(i)){ /* (round 196: in a stolen body, the grab is his way out) */ /* Round 27: Ginyu's soul, in any body */
  extern int Port_BodyChangeReady(int,int),Port_BodyChangeBest(int);extern int gPortTarget[];
  int best=Port_BodyChangeBest(i),ready=best>=0&&s->tgt==best;
  if(best>=0&&s->tgt>=0&&s->tgt!=best&&ct_due(s->charCd)){gPortTarget[i]=best;s->charCd=now+20; /* goes for the chosen body */
   fprintf(stderr,"bt3: cpu brain: actor%d picks actor%d's body (hp %d%%)\n",i,best,s->hpPct);}
  {extern int BtlAct_GetQueued(BtlActJChr*);extern void BtlAct_ClearQueue(BtlActJChr*);if(!ready&&BtlAct_GetQueued(c)==0xB5)BtlAct_ClearQueue(c);} /* no plain grabs */
  if(ready&&ct_due(s->charCd)&&ct_free(c,i)&&s->sensed){
   /* Round 59 (log: Tagoma grabbed 46 times over two fights, never landed one; Cold = Ginyu swapped at once through
      his rush ultimate): a contact technique of the body (a grab super or a rush) arms the swap too and lands far
      more often, so it goes first; a plain grab only from close in and never into the rival's own attack (an
      attack beats a grab), best against a guard or a fighter who is down or recovering. */
   {extern int Port_BodyChangeContactSlot(void*);int cs=Port_BodyChangeContactSlot(c);
    if(cs>=2&&s->d<=45.0f&&BtlAct_CanUseTechnique(c,cs)){BtlAct_SetQueue(c,0,BtlAct_GetTechniqueAction(c,cs));ct_note(i,0x106);s->charCd=now+90;
     fprintf(stderr,"bt3: cpu brain: actor%d uses its contact technique (slot%d) for the body change (hp %d%%)\n",i,cs,s->hpPct);return;}}
   if(s->d<=14.0f&&!ct_melee_act(s->eAct)){static int gSaid[CT_N];BtlAct_SetQueue(c,0,0xB5);s->charCd=now+(s->eAct>=0xF0&&s->eAct<=0xF3?45:75);
    if(gSaid[i]++<12)fprintf(stderr,"bt3: cpu brain: actor%d grabs for the body change (hp %d%%, rival act 0x%X)\n",i,s->hpPct,s->eAct);return;}
   if(s->d<=14.0f){s->charCd=now+15;}                                 /* the rival is swinging: let the guard / counter code answer */
   else if(s->d<=75.0f){BtlAct_SetQueue(c,0,0x34);s->charCd=now+35;return;} /* dash in */
  }
 }}
 /* Round 27: Saibaman. Badly hurt (<=25%) or far outpowered (x5): charge ki, then the ultimate (self-destruct). */
 if(cid==79&&ct_due(s->charCd)&&ct_free(c,i)){
  long long mp=Port_ActorEffectivePower(i),ep=(s->tgt>=0&&s->tgt<12)?Port_ActorEffectivePower(s->tgt):0;
  if(s->hpPct<=25||(mp>0&&ep>=mp*5)){
   if(ct_super(c,i,1)){s->charCd=now+240;fprintf(stderr,"bt3: cpu brain: actor%d saibaman self-destruct (hp %d%%)\n",i,s->hpPct);return;}
   if(ct_charge(c,i,45,90,CT_HOLD_CANCEL_ON_HIT,0)){s->charCd=now+30;return;}
  }
 }
 /* Round 27: Dr. Lychee / Raichi fights from inside Hatchiyack's dome: no brawling, he keeps away (backs off and
    dodges out) whenever the target closes in; his ghosts do the fighting. */
 if(cid==277){
  if(!ct_due(s->charCd)||!ct_free(c,i))return;
  if(ct_threat(i)&&s->d<16.0f){ct_guard(c,i,18,40,0);s->charCd=now+ct_jit(i,0x277u,25);return;}          /* block what comes */
  if(s->d<45.0f){if(ct_queue(c,i,ki>=CT_KI_RESERVE?0x20:0x1B))s->charCd=now+ct_jit(i,0x278u,40);return;} /* slip away */
  if(ki<60000&&s->d>60.0f&&ct_charge(c,i,40,80,CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){s->charCd=now+30;return;}
  s->charCd=now+20;return; /* never attacks: his ghosts fight */
 }
 if(Port_IsBeta25())return;
 /* Bergamo: becomes the giant once the stacks pass the threshold or his HP drops under half. */
 if(cid==607&&ct_due(s->charCd)&&ct_free(c,i)&&(Port_ActorBergamoStacks(i)>=CT_BERGAMO_GIANT||s->hpPct<50)){s->charCd=now+(ct_transform_to(c,i,608)?300:60);return;}
 /* Ganos: True Form as soon as HP is under half (max difficulty: under 85% or after 10 s). */
 /* Tapion (U.3): lets the sealed Hildegarn out when hurt (<45%) or badly outpowered (x3), only with the ki to
    hold the form; inside, reverts when the seal drain gets dangerous (<15% HP) or the ki runs dry (<15000). */
 if(cid==495&&ct_due(s->charCd)&&ct_free(c,i)&&s->hpPct>=15&&ki>=20000){
  long long mp=Port_ActorEffectivePower(i),ep=(s->tgt>=0&&s->tgt<12)?Port_ActorEffectivePower(s->tgt):0;
  if(s->hpPct<45||(mp>0&&ep>=mp*3)){s->charCd=now+(ct_transform_to(c,i,496)?300:60);return;}
 }
 if(cid==496&&ct_due(s->charCd)&&ct_free(c,i)&&(s->hpPct<15||ki<15000)){s->charCd=now+(ct_transform_to(c,i,495)?300:60);return;}
 if(cid==605&&ct_due(s->charCd)&&ct_free(c,i)&&(s->hpPct<50||(ct_md(i)&&(s->hpPct<85||sCpuTactics[i].age>=300)))){s->charCd=now+(ct_transform_to(c,i,606)?300:60);return;}
}
/* Spacing: keep the archetype's range, rush in, circle-dash behind a committed opponent, zoners back off. */
static void ct_spacing(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),arch,ki=ct_read(g,12);float lo,hi,d=s->d;
 if(!Port_Setting("cpu_spacing_ai",1)||!ct_due(s->spacingCd)||s->reactKind||!ct_free(c,i))return;
 s->spacingCd=now+ct_jit(i,0x5A9u,ct_md(i)?35:50);
 if(!ct_allow(i,0x5A1u))return;
 arch=ct_arch(i,m->chara);ct_pref_range(i,m->chara,&lo,&hi);
 if(Port_Setting("cpu_personality",1)){ /* Round 20: the character's way of fighting */
  if(s->trait&CT_TR_RELENTLESS)arch=CT_RUSHER;
  else if((s->trait&CT_TR_ZONER)&&arch==CT_BALANCED&&s->plan!=3)arch=CT_ZONER;}
 if(Port_Setting("cpu_character_ai",1)&&!Port_IsBeta25()){
  if(s->eChara==606&&Port_ActorGanosGrowth(s->tgt)<60)arch=CT_RUSHER;   /* press Ganos before he grows */
  if(ct_is_bergamo(s->eChara)&&arch==CT_ZONER)arch=CT_BALANCED;         /* no chip war against Bergamo */
 }
 if(s->plan==2)arch=CT_ZONER;                                    /* make the drained foe chase */
 else if(s->plan!=3&&s->hurtBy[1]>=s->hurtBy[0]+6&&arch==CT_ZONER)arch=CT_BALANCED; /* Round 11: losing the beam war: close in */
 else if(s->plan!=3&&s->hurtBy[0]>=s->hurtBy[1]+6&&arch==CT_RUSHER&&s->hpPct<60)arch=CT_BALANCED; /* losing the brawl: stop trading */
 else if((s->plan==1||s->plan==3)&&arch==CT_BALANCED)arch=CT_RUSHER; /* press / finish */
 if(s->aggr>=70){lo*=0.85f;hi*=0.85f;}
 if(arch!=CT_ZONER&&d>=10.0f&&d<=30.0f&&(s->eAct==0x37||BtlAct_IsTechniqueId(s->eAct))){
  if(ct_queue(c,i,0x33)){ct_press_after(i,CT_BTN_RUSH,3,10);s->spacingCd=now+ct_jit(i,0x5A3u,90);return;}
 }
 if(arch!=CT_ZONER&&d>30.0f&&s->plan==1&&sR172Rest[i]==s->tgt+1&&sR172Go[i]&&ct_chance(i,0x172A2u,ai_r172_press_pct(ct_band(i)-2))){ct_queue(c,i,0x34);return;} /* Round 172: no rest from far away */
 if(d>hi+10.0f){
  if(arch!=CT_ZONER&&d>45.0f&&ct_chance(i,0x5A4u,s->aggr))ct_queue(c,i,0x34);
  else if(arch==CT_ZONER&&ki>=CT_KI_RESERVE&&ct_chance(i,0x5A5u,40))ct_hold(i,CT_BTN_BLAST,18,32,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT);
  return;
 }
 if(arch==CT_ZONER){
  if(d<lo-2.0f&&s->closing>=0.0f){ct_queue(c,i,ki>=CT_KI_RESERVE?0x20:0x1B);s->spacingCd=now+ct_jit(i,0x5A6u,75);return;}
  if(d<=hi+10.0f&&ki>=CT_KI_RESERVE&&ct_chance(i,0x5A7u,35))ct_hold(i,CT_BTN_BLAST,18,32,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT);
  return;
 }
 if(arch==CT_BALANCED&&d<lo-3.0f&&s->closing>0.3f&&ct_chance(i,0x5A8u,s->caution))ct_queue(c,i,0x1B);
}
/* ---- Round 27ap: group play (this mod's fights put every fighter on the field at once) ----
   Flank: when an ally already holds the target's front (it is closer and engaged), a Normal+ CPU circles to the
   target's back instead of queueing behind the ally, and the moment the back is turned to it, it opens a combo
   there (a guard does nothing from behind). Relay: when an ally's hit has the shared target reeling within reach,
   a free CPU joins in with a combo route of its own, so two allies chain on one target. Setting cpu_group_tactics. */
extern s32 Port_ActorBackTurnedTo(s32,s32);
static int ct_combo_pick(BtlActJChr *c,int who,int ki);
/* Round 27au: MAX POWER is spent, not wasted. Logged: 19 charges to MAX POWER and 1 ultimate, because the ultimate
   only came from a punish window or a combo end inside the few seconds MAX POWER lasts. Now, in MAX POWER and free:
   the ultimate (ct_super keeps a rush ultimate to 18 units; beyond, a beam or a Blast 2) into a reeling target up
   close, or at a target in beam range that is not attacking, or after 5 s whatever the moment. Every half second a
   chance by difficulty (Normal 30%, Hard 45%, Very Hard 70%). A MAX POWER that fades unused is logged. */
/* Round 143: a technique is watched from the moment it is asked for, by any road, and counted as a try only when it
   begins: the ones that never came out counted as misses, the last-chance ultimate and the game's own AI's were not
   seen at all. Setting cpu_tech_count (1). */
static void ct_r143_asked(int i,int k,int act){CtBrain *s=&sCtB[i];BtlActJChr *en=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
 if(!eg)return;s->supAt=ct_now();if(!s->supAt)s->supAt=1;s->supK=k;s->supLast=k+1;s->supHp=eg->health;sR80SupDmg0[i]=sCtDmgK[i][2];sR80SupAct[i]=act;sR143On[i]=!ct_r143_on(i);if(sR143On[i]&&s->supTry[k]<60000)s->supTry[k]++;}
static void ct_r143_watch(int i,BtlActJChr *c){CtBrain *s=&sCtB[i];int act=BtlAct_GetCurrent(c),prev=sR143Prev[i],k,q=-1;
 sR143Prev[i]=act;if(act==prev||!BtlAct_IsTechniqueId(act)||BtlAct_IsTechniqueId(prev))return;
 for(k=2;k<=4;k++)if(BtlAct_GetTechniqueAction(c,k)==act)q=4-k;
 if(q<0||!ct_r143_on(i))return;
 if(!(s->supAt&&!sR143On[i]&&sR80SupAct[i]==act)){if(!Port_Setting("cpu_tech_count",1))return;ct_r143_asked(i,q,act);}
 if(!s->supAt)return;
 sR143On[i]=1;s->supAt=ct_now()?ct_now():1;if(s->supTry[s->supK]<60000)s->supTry[s->supK]++;}
static int sCtMpSpend=150; /* round 65: measured MAX POWER drain, ki per tick */
static int ct_r143_mp(int i){return Port_Setting("cpu_mp_full_bar",1)&&ct_r143_on(i);}
static int ct_r143_mpleft(BtlActJChr *c,BtlActJGauge *g){int dr=BtlParam_GetMaxPowerDrain?BtlParam_GetMaxPowerDrain(c):100;return ct_read(g,28)/(dr>0?dr:100);}
static void ct_maxpower(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),band=ct_band(i),held,good;static const int pct[5]={0,0,30,45,70};
 /* Round 128: whoever fired it, the ultimate counts (4 of 22 "unused" had fired it from a punish) */
 if(s->mpAt&&!s->mpUsed){int ca=BtlAct_GetCurrent(c);if((ca>0&&ca==BtlAct_GetTechniqueAction(c,4))||(i<16&&sCtUltAt[i]>=s->mpAt&&sCtUltAt[i]<=now))s->mpUsed=1;}
 if(!BtlChar_TestFlag(c,6)){if(s->mpAt&&!s->mpUsed)fprintf(stderr,"bt3: cpu brain: actor%d's MAX POWER faded unused (ki %d, ultimate costs %d, action 0x%X, after %d ticks)\n",i,ct_read(g,12),BtlSuper_GetKiCost(c,4),BtlAct_GetCurrent(c),now-s->mpAt);s->mpAt=0;s->mpUsed=0;return;}
 if(!s->mpAt){s->mpAt=now?now:1;s->mpUsed=0;s->mpCd=now+10;s->mpRushSaid=0;s->mpKi0=ct_read(g,12);}
 /* Round 65 (log: 35 of 81 MAX POWER faded unused, entered with the ki for the ultimate: MAX POWER drains it). The drain
    is measured (ki lost per tick, all fighters); when the ki is about to fall under the ultimate's cost, the
    ultimate goes now, unless into a closed guard or out of reach (then it is let go). */
 {int held0=now-s->mpAt,ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4),ua=BtlAct_GetTechniqueAction(c,4),urush=ua>=0x11B&&ua<=0x120;
  if(held0>=30&&s->mpKi0>ki){int sp=(s->mpKi0-ki)/held0;if(sp>0)sCtMpSpend=(sCtMpSpend*7+sp)/8;}
  if(band>=2&&!s->mpUsed&&s->sensed&&s->tgt>=0&&uc>0&&ua>0&&ct_free(c,i)&&BtlAct_CanUseTechnique(c,4)&&!Port_TechBanned(i,ua)&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)
     &&((s->mpKi0>ki&&held0>=30)||ct_r143_mpleft(c,g)<=45||!ct_r143_mp(i)) /* Round 143: MAX POWER does not take the ki by itself: with an ultimate worth the whole bar this fired it blind on entering */
     &&ai_maxpower_fire_now(ki,uc,sCtMpSpend,s->eAct>=0xF0&&s->eAct<=0xF3,(int)s->d,urush?16:45)&&ct_r29_super_ok(i,1)){
   ct_r143_asked(i,0,ua);BtlAct_SetQueue(c,0,ua);ct_note(i,0x106);s->mpUsed=1;
   fprintf(stderr,"bt3: cpu brain: actor%d fires its ultimate before MAX POWER fades (ki %d, ultimate %d, drain %d/tick, d=%d)\n",i,ki,uc,sCtMpSpend,(int)s->d);return;}}
 if(band<2||s->mpUsed||!Port_Setting("cpu_maxpower_ultimates",1)||!ct_due(s->mpCd)||!s->sensed||s->tgt<0||!ct_free(c,i))return;
 s->mpCd=now+15;held=now-s->mpAt;
 /* Round 27av: logged 1 of 15 landed when fired at a free target (91% health, guarding / dodging) or at 72..273
    units. Now only into a real opening: reeling up close, or committed to its own technique
    at beam range. Otherwise the CPU closes in and starts a combo at once, whose end is the ultimate (27at); only
    when MAX POWER is about to fade (9 s) a last try up to 40 units. */
 s->cbCd=0;
 /* Round 29e: logged 5 of 19 Blast 2 and 3 of 14 ultimates: the "6 s, whatever the moment" try mostly missed.
    Now the last try is at 9 s, up close and with the rival not attacking; a flying or downed rival is no opening. */
 {int ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4),ua=BtlAct_GetTechniqueAction(c,4),urush=ua>=0x11B&&ua<=0x120;
  /* Round 41: logged 49 standing charges in MAX POWER for the last few hundred ki and 89 of ~100 fighters with no
     ultimate: the ultimate waited 9 s for a perfect opening while the ki leaked into Violent Rushes and vanishes.
     With the ki for it, after 1.5 s the CPU takes any fair shot: a beam ultimate from up to 45 units at a rival that
     is not attacking, charging, turned away or reeling; a rush ultimate dashes in first. */
  /* Round 63 (log: 28/89 MAX POWER faded unused): clear openings (charging/back turned/reeling) fire at 0.5 s instead of 1.5 s. */
  {int openNow=(s->eAct==0x37||s->backSeen||ct_in_hitstun(s->eAct));
  if(uc>0&&ki>=uc&&BtlAct_CanUseTechnique(c,4)&&!Port_TechBanned(i,ua)&&held>=(openNow?15:45)&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)){
   int fair=!ct_melee_act(s->eAct)&&(openNow||BtlAct_IsTechniqueId(s->eAct)||(ai_ult_early_ok(0,!(s->eAct>=0xF0&&s->eAct<=0xF3),!urush,(int)s->d)&&ct_chance(i,0x41A1u,held>=180?85:50))); /* round 65: Kus fired 10 early, 8 missed: a free rival only for a beam at 12..40 */
   /* Round 54 (r51 logs: 13 of 55 MAX POWER faded, 3 of them with the ki for the ultimate): after 6 s the beam
      ultimate is taken from up to 70 units, nearly any moment the rival is not attacking. */
   float reach=urush?16.0f:(held>=180?70.0f:45.0f);
   if(urush&&s->d>16.0f&&s->d<=60.0f){s->mpRushCd=now+20;ct_queue(c,i,0x34);return;}
   if(fair&&s->d<=reach&&ct_r29_super_ok(i,1)){ct_r143_asked(i,0,ua);BtlAct_SetQueue(c,0,ua);ct_note(i,0x106);s->mpUsed=1;
    fprintf(stderr,"bt3: cpu brain: actor%d fires its ultimate early in MAX POWER (d=%d, target %d%%, %d s, %s)\n",i,(int)s->d,s->eHpPct,held/30,s->backSeen?"back turned":ct_in_hitstun(s->eAct)?"reeling":s->eAct==0x37?"charging":"open");return;}}
  /* Round 82: when <= 60 ticks of ki remain above ultimate cost, force a window via Dragon Dash / Heavy Finish instead of waiting. */
  if(ai_r82_mp_push_window(ki,uc,sCtMpSpend)&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)&&ct_due(s->mpRushCd)){
   if(s->d<=12.0f&&ct_is_guard_act((uint16_t)s->eAct)){s->mpRushCd=now+18;ct_queue(c,i,0xB5);return;}
   if(s->d>12.0f&&s->d<=60.0f){s->mpRushCd=now+18;ct_queue(c,i,0x34);return;}}
  /* Round 75 (fix r72 dead branch): moved outside if(ki>=uc) so it really runs when ki < ultimate cost after 3 s. */
  /* Round 143 (log: ki 99650 of 100000, 3 s waiting, then a Blast 2): the little that is missing is charged back. */
  if(ct_r143_mp(i)&&(!s->kiTryAt||now-s->kiTryAt>=50)&&ai_r143_recharge(ki,uc,s->r41NoReach,(int)ct_r28_nearest(i),ct_charge_safe(i),ct_flying(s->eAct)||ct_is_down(s->eAct)||ct_in_hitstun(s->eAct))
     &&ct_charge(c,i,8,45,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){s->kiTryAt=now?now:1;s->kiTryKi=ki;
   if(s->kiSaid<20){s->kiSaid++;fprintf(stderr,"bt3: cpu brain: actor%d charges ki for its ultimate in MAX POWER (%d of %d, r143)\n",i,ki,uc);}return;}
  if((ct_r143_mp(i)?ai_r143_give_up(held,ki,uc,s->r41NoReach,ct_r143_mpleft(c,g)):ai_maxpower_fallback_b2(held,ki,uc))&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)){
   if(ai_r84_b2_reach_ok((int32_t)s->d)&&ct_super(c,i,0)){s->mpUsed=1;fprintf(stderr,"bt3: cpu brain: actor%d spends MAX POWER on Blast 2 (ki %d < ult %d, d=%d)\n",i,ki,uc,(int)s->d);return;}
   if(s->d>12.0f&&ct_due(s->mpRushCd)){s->mpRushCd=now+20;ct_queue(c,i,0x34);return;}}}
 }
 good=(ct_in_hitstun(s->eAct)&&!ct_flying(s->eAct)&&s->d<=18.0f)
      ||(BtlAct_IsTechniqueId(s->eAct)&&s->d>=20.0f&&s->d<=70.0f)||(held>=270&&s->d<=25.0f&&!ct_melee_act(s->eAct)&&!ct_flying(s->eAct))
      ||(s->eHpPct<15&&s->d<=25.0f&&!ct_melee_act(s->eAct)&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_is_down(s->eAct)); /* Round 28: a rival at its end */
 if(!good){ /* Round 28: no opening yet: a Violent Rush up close (MAX POWER's own rush), a dash in from mid range */
  int kiOk;{int ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4);kiOk=uc<=0||ki>=uc+15000;} /* Round 54: never into the ultimate's ki */
  if(s->d<=12.0f&&kiOk&&ct_due(s->mpRushCd)&&ct_r28_may_melee(i)){s->mpRushCd=now+ct_jit(i,0x28A1u,60);if(ct_press(i,CT_BTN_RUSH,6)&&!s->mpRushSaid++)fprintf(stderr,"bt3: cpu brain: actor%d presses a Violent Rush in MAX POWER\n",i);}
  else if(s->d>12.0f&&s->d<=60.0f&&ct_due(s->mpRushCd)){
   {int ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4),ua=BtlAct_GetTechniqueAction(c,4);if(ct_r143_mp(i)&&uc>0&&ki>=uc&&!kiOk&&!(ua>=0x11B&&ua<=0x120))return;} /* Round 143: a dash costs ki; a beam reaches from here */
   s->mpRushCd=now+ct_jit(i,0x28A2u,45);ct_queue(c,i,0x34);}
  return;}
 if(!(held>=270||ct_chance(i,0xC71u,pct[band]+20)))return;
 if(ct_super(c,i,1)){s->mpUsed=1;
  fprintf(stderr,"bt3: cpu brain: actor%d spends MAX POWER on the %s (d=%d, target %d%%, %d s in MAX POWER)\n",i,s->supK==0?"ultimate":"Blast 2",(int)s->d,s->eHpPct,held/30);}
}
/* Round 41: no standing around. A fighter that is free, has a target and has not moved 3 units nor done anything for
   2 s (logged: two Vegetto in MAX POWER standing still) dashes in from range or starts its rush up close. Charging ki
   far from danger is left alone (it is a hold). Said at most 8 times a fight per fighter. Setting cpu_no_idle (1). */
/* Round 44a (r42 logs: 3 fights of 75 lost by ring out after ~11 s of fighting, 88% against 95% health): on the
   Tenkaichi Budokai / Cell Games stages, a fighter above the ground outside the ring while its target stands over the
   ring dashes back towards it instead of landing out. */
extern int BtlChar_IsStage4Or27(void);extern float BtlChar_RingOutHeight(void);extern float BtlAct_GetGroundY(void*);
static int ct_r44_ring(int i,BtlActJChr *c){CtBrain *s=&sCtB[i];int now=ct_now();BtlActJChr *e;float h;
 if(!BtlChar_IsStage4Or27()||!Port_Setting("cpu_ring_sense",1)||ct_band(i)<1||!s->sensed||s->tgt<0||s->tgt>=BtlChar_GetCount()||now<s->r44RingCd)return 0;
 e=BtlChar_Get(s->tgt);if(!e)return 0;h=BtlChar_RingOutHeight();
 if(BtlAct_GetGroundY(c)<h||!(BtlAct_GetGroundY(e)<h))return 0; /* (the game lands a fighter when its ground Y is under the ring-out height: over the ring) */
 if(!ct_free(c,i)&&!ct_flying(BtlAct_GetCurrent(c)))return 0;
 s->r44RingCd=now+20;ct_queue(c,i,0x34);
 if(s->r44RingSaid<6){s->r44RingSaid++;fprintf(stderr,"bt3: cpu ring: actor%d is over the ground outside the ring: dashes back towards actor%d\n",i,s->tgt);}
 return 1;}
static void ct_r41_idle(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now();float *p=(float*)BtlChar_GetPos(c),dx,dz;
 (void)g;
 if(ct_r44_ring(i,c))return;
 /* Round 44b: a rival that, from what it just did, usually rushes in next is met with a guard (Hard and up, not
    every time, and only up close); one that usually charges next opens the Blast 2 window sooner. */
 if(s->sensed&&s->tgt>=0&&ct_band(i)>=3&&now>=sR44Cd[i]&&Port_Setting("cpu_read_rival",1)){int conf,pr=ct_r44_predict(i,&conf);
  if(pr==0&&conf>=55&&s->d<=12.0f&&!ct_melee_act(s->eAct)&&ct_free(c,i)&&ct_chance(i,0x44B1u,ct_band(i)>=4?60:40)){
   sR44Cd[i]=now+75;if(ct_guard(c,i,10,20,0)){sR44Reads[i]++;if(sR44Said[i]<6){sR44Said[i]++;fprintf(stderr,"bt3: cpu read: actor%d expects a rush from actor%d (%d%%): guards\n",i,s->tgt,conf);}return;}}
  else if(pr==3&&conf>=55&&s->d>=20.0f&&s->d<=80.0f){sR44Cd[i]=now+60;s->supOppCd=0;}}
 if(!p||!Port_Setting("cpu_no_idle",1)||ct_band(i)<1||!s->sensed||s->tgt<0)return;
 dx=p[0]-s->r41Pos[0];dz=p[2]-s->r41Pos[2];
 if(!s->r41IdleAt||dx*dx+dz*dz>9.0f||!ct_free(c,i)){s->r41IdleAt=now?now:1;s->r41Pos[0]=p[0];s->r41Pos[1]=p[1];s->r41Pos[2]=p[2];return;}
 /* Round 52 (r51 logs: 44 "stood still 2 s"; Vegetto mirrors waited on each other): Very Hard 0.7 s, Hard 1 s, else
    2 s (far away: two thirds of it); from range not always the same dash: a ki volley first sometimes. */
 /* Round 63 (log: idle d=508 right after transform; 152 idle events in last 20 fights): dash in promptly when very far. */
 /* Round 78: restore proven healthy idle timings (20 VH / 30 Hard / 60 rest, 12 if d>200) so neutral/flanks aren't cut by blind dashes. */
 {int lim=ai_r143_idle_limit(ct_band(i),ct_r143_on(i)?(int)s->d:s->d>200.0f?100:(int)s->d);if(now-s->r41IdleAt<lim)return;}
 s->r41IdleAt=now?now:1;s->r41IdleN++;
 if(s->d>12.0f){if(ct_band(i)>=3&&s->d<=60.0f&&ct_chance(i,0x52A1u+(unsigned)s->r41IdleN,40))ct_press(i,CT_BTN_BLAST,3);else ct_queue(c,i,0x34);}
 else if(ct_r28_may_melee(i))ct_press(i,CT_BTN_RUSH,6);else ct_queue(c,i,0x34);
 /* Round 75: log the real wait time (not always "2 s") so analyze_ai_score.py does not over-penalize fast dashes. */
 {int limShown=ai_r143_idle_limit(ct_band(i),(int)s->d);
  if(s->r41IdleSaid<8&&(limShown>=60||(s->r41IdleN%2)==1)){s->r41IdleSaid++;fprintf(stderr,"bt3: cpu idle: actor%d stood still %d.%d s (d=%d): %s\n",i,limShown/30,((limShown%30)*10)/30,(int)s->d,s->d>12.0f?"dashes in":"attacks");}}
}
/* Round 102 D: 1 v 1, the rival keeps his guard up close: circle him for the back (the group flank's spiral), then
   the forced route once it shows. */
static void ct_r102_back(int i,BtlActJChr *c,BtlActJGauge *g){CtBrain *s=&sCtB[i];int now=ct_now(),n=BtlChar_GetCount(),a,alive=0;extern s32 Port_ActorBackTurnedTo(s32,s32);
 if(!ct_r101_ok(i,3)||ct_band(i)<2||!s->sensed||s->tgt<0||s->tgt>=n||BtlChar_TestFlag(c,6)||s->cbStep<s->cbN)return;
 for(a=0;a<n;a++){BtlActJChr *ac=BtlChar_Get(a);BtlActJGauge *ag=ac?BtlMember_GetActiveGauge(ac):0;if(ac&&!BtlChar_IsDead(ac)&&ag&&ag->health>0)alive++;}
 if(alive!=2)return; /* (with more, ct_group flanks with an ally) */
 if(s->flankUntil&&now<s->flankUntil+30&&s->d<=16.0f&&Port_ActorBackTurnedTo(s->tgt,i)&&ct_free(c,i)){
  s->flankUntil=0;s->cbForce=1;
  if(ct_combo_pick(c,i,ct_read(g,12))&&sR101Tries[i][3]<=6)fprintf(stderr,"bt3: cpu r102: actor%d gets round to actor%d's back (1 v 1)\n",i,s->tgt);
  s->cbForce=0;return;}
 if(now<s->flankUntil)return;
 if(ct_is_guard_act((uint16_t)s->eAct)&&!s->backSeen&&s->d<=14.0f){if(!sR102GuardAt[i])sR102GuardAt[i]=now?now:1;}else{sR102GuardAt[i]=0;return;}
 if(now-sR102GuardAt[i]<ai_r102_guard_wait(ct_band(i))||!ct_free(c,i)||!ct_due(s->flankCd))return;
 s->flankCd=now+90+ct_jit(i,0x102Bu,60);sR102GuardAt[i]=0;
 if(!ct_chance(i,0x102Au,ai_r102_back_pct(ct_band(i))))return;
 s->flankUntil=now+40;s->flankDir=ct_rand(i,0x102Cu,2);ct_r101_begin(i,3);
 if(sR101Tries[i][3]<=6)fprintf(stderr,"bt3: cpu r102: actor%d circles actor%d, who keeps his guard up\n",i,s->tgt);}
#include "mod_r173_team.inc" /* Round 173 */
static void ct_group(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),n=BtlChar_GetCount(),a,ally=-1,band=ct_band(i);float *pt,*pa,best=1e9f;BtlActJChr *tc;
 static const int relayPct[5]={0,0,25,45,65},flankPct[5]={0,0,30,55,75};
 if(BtlChar_TestFlag(c,6)&&ct_now()<s->flankUntil)s->flankUntil=0; /* 27au: in MAX POWER the ultimate, not a flank */
 if(!Port_Setting("cpu_group_tactics",1)||band<2||BtlChar_TestFlag(c,6)||!s->sensed||s->tgt<0||s->tgt>=n||s->cbStep<s->cbN)return;
 tc=BtlChar_Get(s->tgt);pt=tc?(float*)BtlChar_GetPos(tc):0;if(!pt)return;
 for(a=0;a<n&&a<CT_N;a++){BtlActJChr *ac;BtlActJGauge *ag;float dx,dy,dz,d2;
  if(a==i||Port_IsEnemy(i,a))continue;ac=BtlChar_Get(a);if(!ac||BtlChar_IsDead(ac))continue;ag=BtlMember_GetActiveGauge(ac);if(!ag||ag->health<=0)continue;
  pa=(float*)BtlChar_GetPos(ac);if(!pa)continue;dx=pa[0]-pt[0];dy=pa[1]-pt[1];dz=pa[2]-pt[2];d2=dx*dx+dy*dy+dz*dz;
  if(d2<best){best=d2;ally=a;}}
 if(ally<0||best>15.0f*15.0f)return; /* no ally engaged with my target */
 if(ct_r29_armor(i,s->tgt)>=2)return; /* Round 29: no flank / relay into armour that will not flinch */
 {int near=0;for(a=0;a<n&&a<CT_N;a++){BtlActJChr *ac;if(a==i||Port_IsEnemy(i,a))continue;ac=BtlChar_Get(a);if(!ac||BtlChar_IsDead(ac))continue;if(ct_dist_ab(a,s->tgt)<=15.0f)near++;}
  if(near>=Port_Setting("cpu_group_swarm_cap",2))return;} /* Round 80: cap simultaneous melee allies at 2 */
 /* flank finished: the back is turned to me while the ally keeps it busy */
 if(s->flankUntil&&now<s->flankUntil+30&&s->d<=16.0f&&Port_ActorBackTurnedTo(s->tgt,i)&&ct_free(c,i)){
  s->flankUntil=0;s->cbForce=1;
  if(ct_combo_pick(c,i,ct_read(g,12)))fprintf(stderr,"bt3: cpu group: actor%d reaches actor%d's back while ally actor%d holds its front\n",i,s->tgt,ally);
  s->cbForce=0;return;}
 if(now<s->flankUntil)return;
 /* relay: the shared target is reeling from the ally's hits and within my reach */
 if(ct_in_hitstun(BtlAct_GetCurrent(tc))&&ct_due(s->relayCd)&&ct_r173_let_go(i,s->tgt)){s->relayCd=now+45;return;} /* Round 173: he is given a way out */
 if(ct_due(s->relayCd)&&s->d<=12.0f&&ct_in_hitstun(BtlAct_GetCurrent(tc))&&ct_free(c,i)){
  s->relayCd=now+ct_jit(i,0xB31u,120);
  if(ct_chance(i,0xB32u,ct_r173_on(i)?ai_r173_link_pct(band-2):relayPct[band])){s->cbForce=1;
   if(ct_combo_pick(c,i,ct_read(g,12)))fprintf(stderr,"bt3: cpu group: actor%d joins ally actor%d's combo on actor%d\n",i,ally,s->tgt);
   s->cbForce=0;}
  return;}
 /* Round 73: double-team confirm (Hard/VH): ally holds target in hitstun while I have ki at mid range -> Blast 2 confirm. */
 if(band>=3&&ct_due(s->relayCd)&&s->d>12.0f&&s->d<=35.0f&&ct_read(g,12)>=40000&&ct_in_hitstun(BtlAct_GetCurrent(tc))&&ct_free(c,i)){
  s->relayCd=now+ct_jit(i,0xB36u,150);
  if(ct_chance(i,0xB37u,band>=4?55:35)&&ct_super(c,i,0)){
   fprintf(stderr,"bt3: cpu group: actor%d confirms Blast 2 on actor%d held by ally actor%d (d=%d)\n",i,s->tgt,ally,(int)s->d);return;}}
 /* flank: the ally is closer to the target than I am, the target is not already showing me its back */
 if(ct_due(s->flankCd)&&s->d>6.0f&&s->d<=28.0f&&best<s->d*s->d&&!Port_ActorBackTurnedTo(s->tgt,i)&&ct_free(c,i)&&!ct_threat(i)){
  s->flankCd=now+ct_jit(i,0xB33u,240);
  if(ct_chance(i,0xB34u,flankPct[band])){s->flankDir=ct_rand(i,0xB35u,2);s->flankUntil=now+45+(int)(s->d*3.0f); /* 27aq: time to get round, by distance */
   if(s->grpLog++<40)fprintf(stderr,"bt3: cpu group: actor%d flanks actor%d (ally actor%d holds its front)\n",i,s->tgt,ally);}}
}
static int sR208Scene[CT_N];
/* Round 27an: did that Blast 2 land? The target losing 2% of its health within 2.5 s counts as a hit. */
static void ct_super_eval(int i){CtBrain *s=&sCtB[i];BtlActJChr *en;BtlActJGauge *eg;int now=ct_now(),max,hit;
 if(!s->supAt)return;
 en=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;eg=en?BtlMember_GetActiveGauge(en):0;
 if(!eg){s->supAt=0;return;}
 {int supDelta=sCtDmgK[i][2]-sR80SupDmg0[i];
 max=ct_read(eg,4);
 /* Round 80b: require real attributed super damage (avoids false positives from ki blasts or allies). */
 hit=(supDelta>0)&&sR143On[i];
 {int act=(int)BtlAct_GetCurrent(BtlChar_Get(i)),age=now-s->supAt;
  /* Round 208: a rush that caught its man (0x12D..0x12F) is not over yet: the blow comes at the end of the scene */
  if(!hit&&sR143On[i]&&act>=0x12D&&act<=0x12F&&age<900){sR208Scene[i]=now;return;}
  if(!hit&&sR143On[i]&&sR208Scene[i]&&now>=sR208Scene[i]&&now-sR208Scene[i]<20&&age<900)return; /* (the damage is counted a moment after) */
  sR208Scene[i]=0;}
 {int v=ai_r143_verdict(sR143On[i],now-s->supAt,hit);if(!v)return;
  if(v==3){sR143Not++;if(sR143Not<=40)fprintf(stderr,"bt3: cpu super: actor%d's technique 0x%X never began (in 0x%X): not counted\n",i,sR80SupAct[i],BtlAct_GetCurrent(BtlChar_Get(i)));
   if(s->supK==0){if(i<16)sCtUltAt[i]=0;s->mpUsed=0;}s->supAt=0;return;}}
 if(hit&&s->supOk[s->supK]<60000)s->supOk[s->supK]++;
 if(hit&&s->supK!=0){int dm=supDelta>1000?1000:supDelta;sR128B2Dmg=(sR128B2Dmg*7+dm)/8;} /* round 128 */
 if(!hit)s->r44SupMissAt=now?now:1; /* Round 44a: a missed super is not thrown again at once (3 s) */
 if(hit){BtlActJMember *sm=BtlMember_GetActive(BtlChar_Get(i));FILE *fa=fopen("bt3_super_audit.log","a");
  if(fa){fprintf(fa,"chara=%d action=0x%X slot=%d dmg_pm=%d\n",sm?sm->chara:-1,sR80SupAct[i],s->supK==0?4:s->supK==1?3:2,supDelta);fclose(fa);}}
 fprintf(stderr,"bt3: cpu super: actor%d's %s (slot%d) %s (dmg %d.%d%%, %d of %d this fight)\n",i,s->supK==0?"Ultimate":"Blast 2",s->supK==0?4:s->supK==1?3:2,hit?"landed":"missed",supDelta>0?supDelta/10:0,supDelta>0?supDelta%10:0,s->supOk[s->supK],s->supTry[s->supK]);
 s->supAt=0;}}
/* Round 27al: what a Blast 1 slot does (btl_act_i.h skill ids): 1 evasion stock (Afterimage-like: ids 0xC, 0x32,
   0x37; 0x33 a timed evasion), 2 healing (health change > 0: Senzu, Sleep, Rebirth), 3 power-up (attribute 0x200:
   full ki and powered-up mode), 0 anything else (left to the older emergency use). */
static const char *const kB1Kind[7]={"special","evasion","healing","power-up","attack","stat boost","teleport"};
static int ct_b1_class(BtlActJChr *c,int slot){extern s32 BtlSkill_GetHealthChange(BtlActJChr*,s32),BtlSkill_GetStatKind(BtlActJChr*,s32),BtlSkill_GetHitCount(BtlActJChr*,s32);
 int id=BtlSkill_GetId(c,slot),fl=BtlSkill_GetFlags(c,slot),act;
 if(id<=0)return 0;
 if(id==0xC||id==0x32||id==0x37||id==0x33)return 1;
 if(BtlSkill_GetHealthChange(c,slot)>0)return 2;
 if(fl&0x200)return 3;
 /* Round 28: the rarer ones too, read from the skill data: an attack (hits: Explosive Wave and the like), a stat
    boost (Kaioken-like, timed), a teleport (actions 0xFF/0x100); anything else is a special (Solar Flare-like) */
 if(BtlSkill_GetHitCount(c,slot)>0)return 4;
 if(BtlSkill_GetStatKind(c,slot)!=0)return 5;
 act=BtlAct_GetSkillAction(c,slot);if(act==0xFF||act==0x100)return 6;
 return 0;}
/* Round 169: the slot kept for the cell regen is not an escape */
static int Port_CpuEscapeSlotOk(int who,int slot){BtlActJChr *c=BtlChar_Get(who);BtlActJMember *m=c?BtlMember_GetActive(c):0;return !(slot==1&&m&&sCpuRegenChara[who]==m->chara+1);}
/* A slot holds a Blast 1 worth keeping a stock for (an evasion or a heal). */
static int ct_b1_keep(BtlActJChr *c){int k,cl;for(k=0;k<2;k++){if(BtlSkill_GetId(c,k)<=0)continue;cl=ct_b1_class(c,k);if(cl==1||cl==2)return 1;}return 0;}
/* Round 27al (pro footage: Afterimage on demand, Senzu / Sleep when safe, stat boosts before a push): each Blast 1
   at its moment, Normal and up. The game itself refuses an evasion while stocks of it are left.
   Round 28: every kind of Blast 1 is used, both slots: attacks against a swarm up close, stat boosts before an
   exchange, teleports out of a squeeze or behind a busy rival, specials up close under threat. */
static void ct_b1(int i,BtlActJChr *c,BtlActJMember *m){
 static const char *const why[7]={"to disrupt up close","evasion before the exchange","healing at a distance","power-up for the push","burst against the pressure","stat boost before engaging","teleport"};
 CtBrain *s=&sCtB[i];int now=ct_now(),k,kk,first,cl,want=-1,w=0,thr,corner,act;
 if(!Port_Setting("cpu_expert_b1",1)||ct_band(i)<2||!ct_due(s->b1Cd)||!ct_free(c,i)||s->reactKind||m->chara==277)return;
 thr=ct_threat(i);corner=!ct_due(s->cornerUntil);
 /* Round 28b: the less used slot is looked at first (alternating when even), each slot on its own cooldown */
 first=s->b1Use[0]!=s->b1Use[1]?(s->b1Use[0]>s->b1Use[1]):(s->b1Last==1);
 for(kk=0;kk<2&&want<0;kk++){k=(kk+first)&1;if(!ct_due(s->b1SlotCd[k])||BtlSkill_GetId(c,k)<=0||!ct_skill_ok(c,i,k))continue;cl=ct_b1_class(c,k);
  if(cl==1&&s->d<=30.0f&&(thr||corner||(s->plan==1&&s->d<=20.0f))){want=k;w=1;}
  else if(cl==2&&s->hpPct<=35&&s->d>30.0f&&!thr){want=k;w=2;}
  else if(cl==3&&s->d>15.0f&&s->d<60.0f&&s->eHpPct>25&&(s->plan==1||s->plan==3||corner||(s->plan==0&&(!s->boostAt||now-s->boostAt>=600||now<s->boostAt)))){want=k;w=3;} /* 28c: in neutral too, every 20 s */
  else if(cl==4&&s->d<=12.0f&&(thr||corner||(ct_in_hitstun(s->eAct)&&!(ct_x_on(i)&&Port_Setting("cpu_x_b1",1))))){want=k;w=4;}
  else if(cl==5&&s->d>12.0f&&s->d<50.0f&&s->eHpPct>20&&(s->plan==1||s->plan==3||corner||!ct_due(s->rageUntil)||(s->plan==0&&(!s->boostAt||now-s->boostAt>=600||now<s->boostAt)))){want=k;w=5;}
  else if(cl==6&&((corner&&s->d<=20.0f)||(s->d>40.0f&&(ct_in_hitstun(s->eAct)||s->eAct==0x37)))){want=k;w=6;}
  else if(cl==0&&s->d<=25.0f&&(thr||corner)&&ct_chance(i,0xB12u,60)){want=k;w=0;}}
 if(want<0)return;
 {BtlActJGauge *bg=BtlMember_GetActiveGauge(c);if(bg&&ct_b1_class(c,want)!=2&&ct_r127_save_stock(i,m->chara,m->costume,ct_read(bg,20)))return;} /* round 127 */
 if(!ct_r133_b1_ok(i,c,ct_b1_class(c,want))){s->b1Cd=now+45;return;} /* Round 133: stocks spent with a head */
 s->b1SlotCd[want]=now+ct_jit(i,0xB11u,w==1?600:(w==4||w==0)?450:900);s->b1Cd=now+ct_jit(i,0xB13u,150);
 act=BtlAct_GetSkillAction(c,want);BtlAct_SetQueue(c,0,act);ct_note(i,act);s->stB1++;s->b1Use[want]++;s->b1Last=want+1;if(w==3||w==5)s->boostAt=now?now:1;
 fprintf(stderr,"bt3: cpu brain: actor%d uses Blast 1 slot%d %s (%s)\n",i,want,kB1Kind[ct_b1_class(c,want)],why[w]);
}
/* Ki economy: MAX POWER far away with full ki and a stock; idle breathing (charge) when ahead and far. */
/* Round 44a (r42 logs: 25 MAX POWER faded unused, some entered with 20000 or 70000 ki for an 80000 ultimate): MAX POWER
   is charged for only when this fighter's full ki pays its ultimate and the ultimate can be used at all. */
static int sR90MpCap[CT_LRN_N]; /* Round 90: the ki MAX POWER really reached, per chara (0 unknown) */
static int ct_mp_payable(BtlActJChr *c,BtlActJGauge *g,int i){
 int uc=BtlSuper_GetKiCost(c,4),km=ct_read(g,16),ua=BtlAct_GetTechniqueAction(c,4);CtBrain *s=&sCtB[i];
 {BtlActJMember *pm=BtlMember_GetActive(c);int ch=pm?pm->chara:-1;
  if(ch>=0&&ch<CT_LRN_N&&sR90MpCap[ch]>0&&!ai_r90_mp_ok(km,uc,sR90MpCap[ch])){
   if(!s->r44MpSaid){s->r44MpSaid=1;fprintf(stderr,"bt3: cpu brain: actor%d keeps its stocks: in MAX POWER its ki stopped at %d, under its ultimate (%d) (r90)\n",i,sR90MpCap[ch],uc);}
   return 0;}}
 /* Round 65: a full ki that only just pays the ultimate is gone in the 1.5 s MAX POWER needs to find a window (drain
    measured): such a fighter keeps its stocks unless the rival is close and open. */
 if(uc>0&&ua>0&&km>=uc&&!Port_TechBanned(i,ua)&&(ai_maxpower_ok(km,uc,sCtMpSpend,45)||(s->sensed&&s->d<=45.0f&&(s->eAct==0x37||s->backSeen||ct_in_hitstun(s->eAct)))))return 1;
 if(!s->r44MpSaid){s->r44MpSaid=1;fprintf(stderr,"bt3: cpu brain: actor%d keeps its stocks: MAX POWER would not pay its ultimate (ki max %d, ultimate %d)\n",i,km,uc);}
 return 0;}
/* Round 167: why a form gave way: 0 never looked at (always busy), 1 the one below is too weak, 2 none to go to, 3 just taken,
   4 no voluntary drops left, 5 busy each time it looked, 6 a blow with the bar still high */
void Port_R167CollapseNote(int i,int from,int bar){CpuTacticsState *s;if(i<0||i>=CT_N||!sR167Seen[i])return;s=&sCpuTactics[i];
 fprintf(stderr,"bt3: cpu form lost: actor%d from%d bar%d why%d low%d held%d drops%d hp%d rhp%d act0x%X\n",i,from,bar/1000,sR167Low[i]?sR167Why[i]:bar>=15000?6:0,sR167Low[i],(s->age-sR167Since[i])/30,s->stepDowns,sCtB[i].hpPct,sCtB[i].eHpPct,sR167Act[i]);}
/* Round 167: a form that is about to give way and will not be left in time goes out with its best technique. One try a form. */
static int ct_r167_gasp(int i,BtlActJChr *c){CtBrain *s=&sCtB[i];int bar,ult;
 if(!Port_Setting("cpu_last_gasp",1)||!ct_r167_on(i)||ct_band(i)<2||sR167Gasp[i]||!Port_FormDrainActive(i)||!s->sensed)return 0;
 bar=Port_FormStaminaOf(i);if(!ai_r167_last_gasp(bar,Port_FormDrainPerSec?Port_FormDrainPerSec(i):0))return 0;
 if(ct_is_guard_act((uint16_t)s->eAct)||ct_is_evasive(s->eAct)||s->d<9.0f||s->d>70.0f)return 0;
 ult=BtlAct_CanUseTechnique(c,4)?1:0;if(!ct_super(c,i,ult))return 0;
 sR167Gasp[i]=1;fprintf(stderr,"bt3: cpu last gasp: actor%d bar%d d=%d ult%d hp%d rhp%d\n",i,bar/1000,(int)s->d,ult,s->hpPct,s->eHpPct);return 1;}
static void ct_economy(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),kiFull;
 if(!ct_free(c,i)||s->reactKind)return;
 if(ct_r167_gasp(i,c))return;
 kiFull=BtlMember_IsKiFull(c);
 /* Round 172: its own form rests and nobody is near: ki, that rests it faster */
 if(!kiFull&&Port_R172Resting&&ct_r172_on(i)&&ct_due(s->breathCd)&&ct_charge_safe(i)&&ct_r28_nearest(i)>35.0f&&Port_R172Resting(i)){
  static const unsigned char p172[3]={40,70,90};int l172=ct_band(i)-2;s->breathCd=now+ct_jit(i,0x172B1u,120);
  if(ct_chance(i,0x172B2u,p172[l172<0?0:l172>2?2:l172])&&ct_charge(c,i,45,100,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){sR170Why[i][6]++;return;}}
 /* Round 27al: a stock is kept for an evasion / healing Blast 1 (pros keep 1..5): MAX POWER then needs two,
    unless finishing. */
 if(ct_band(i)>=2&&kiFull&&ct_read(g,20)>=((Port_Setting("cpu_expert_b1",1)&&s->plan!=3&&ct_b1_keep(c))?200000:100000)&&ai_r81b_mp_window_ok((int32_t)s->d,ct_in_hitstun(s->eAct),ct_is_down(s->eAct),s->eAct==0x37,ct_is_evasive(s->eAct),ct_read(g,12),BtlSuper_GetKiCost(c,4),sCtMpSpend)&&!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_charge_safe(i)&&ct_mp_payable(c,g,i)){
  s->maxPowerCd=now+ct_jit(i,0xEC1u,450);
  if(ct_charge(c,i,60,120,CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))fprintf(stderr,"bt3: cpu brain: actor%d charges to MAX POWER\n",i);
  return;}
 /* Round 27at: with 3 stocks or more and the target under 40% at mid / long range, MAX POWER is gone for to finish
    with the ultimate (ki need not be full: the charge is held longer). */
 if(ct_band(i)>=2&&!s->r41NoReach&&ct_read(g,20)>=300000&&s->sensed&&s->eHpPct<40&&ai_r81b_mp_window_ok((int32_t)s->d,ct_in_hitstun(s->eAct),ct_is_down(s->eAct),s->eAct==0x37,ct_is_evasive(s->eAct),ct_read(g,12),BtlSuper_GetKiCost(c,4),sCtMpSpend)&&!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_charge_safe(i)&&ct_mp_payable(c,g,i)){
  s->maxPowerCd=now+ct_jit(i,0xEC3u,300);
  if(ct_charge(c,i,kiFull?60:90,kiFull?120:180,CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))fprintf(stderr,"bt3: cpu brain: actor%d charges to MAX POWER for the ultimate finish (target %d%%)\n",i,s->eHpPct);
  return;
 }
 /* Round 10: after a collapse, use the distance to rebuild ki so the retransformation is ready when the cooldown ends. */
 if(ct_band(i)>=2&&Port_WasActorExhausted(i)&&!kiFull&&ct_read(g,12)<60000&&s->d>35.0f&&ct_due(s->breathCd)&&ct_charge_safe(i)){
  s->breathCd=now+ct_jit(i,0xEC4u,180);
  if(ct_charge(c,i,40,90,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))fprintf(stderr,"bt3: cpu brain: actor%d recharges ki after collapse\n",i);
  return;
 }
 if(Port_Setting("cpu_personality",1)&&!kiFull&&s->d>50.0f&&s->hpPct-s->eHpPct>=15&&ct_due(s->breathCd)&&ct_charge_safe(i)){
  s->breathCd=now+ct_jit(i,0xEC2u,240);
  if(ct_chance(i,0xEC3u,30+s->caution))ct_charge(c,i,30,60,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0);
 }
}
/* Tag battles: tag out when hurt (HP<35%, partner >60%), tag in the best power match after the enemy transforms. */
static void ct_smart_tag(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),n,cnt,want=-1,bestPct=0;long long bestPow=0,myPow,enPow=0;BtlActJMember *am=m;
 if(!Port_Setting("cpu_smart_tag",1)||ct_band(i)<1||!ct_due(s->tagCd)||sCpuPrideTicks[i]>0||!ct_free(c,i))return;
 if(!BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F))){s->tagCd=now+30;return;}
 int want171=ct_r171_on(i)&&sR171Want[i]&&sCpuTactics[i].age>=sR171Want[i]&&sCpuTactics[i].age-sR171Want[i]<90;
 cnt=ct_read(c,0x998);myPow=Port_R214Pow(am);
 if(s->tgt>=0){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJMember *em=en?BtlMember_GetActive(en):0;if(em)enPow=Port_R214Pow(em);}
 for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int tMax,pct;long long p;
  if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;tMax=ct_read(tg,4);if(tMax<=0)continue;
  pct=(int)((long long)tg->health*100/tMax);p=Port_R214Pow(tm);
  if(want171&&pct>=50&&(!Port_R171MemberBar||Port_R171MemberBar(i,n,tm->chara)>=20000)){if(pct>bestPct){bestPct=pct;want=n;}continue;} /* Round 171 */
  if(s->hpPct<35){if(pct>60&&pct>bestPct){bestPct=pct;want=n;}}
  /* Round 27ao (team play guides: rotate at orange, not red): Hard and up tag a fresh partner in below 45% health,
     and a draining form about to collapse (under 15% stamina) hands over to a partner instead of losing the form. */
  /* Round 167: his form gave way and the rival is well above him: a partner takes over while it is locked */
  else if(Port_Setting("cpu_forms_r167",1)&&ct_r167_on(i)&&ct_band(i)>=2&&s->plan!=3&&Port_WasActorExhausted(i)&&enPow>0&&myPow>0&&enPow/3*2>=myPow&&pct>=50&&pct+10>=s->hpPct){if(pct>bestPct){bestPct=pct;want=n;}}
  else if(Port_Setting("cpu_team_rotation",1)&&ct_band(i)>=3&&s->hpPct<45&&s->plan!=3&&pct>=70&&pct>bestPct){bestPct=pct;want=n;}
  else if(Port_Setting("cpu_team_rotation",1)&&ct_band(i)>=2&&s->plan!=3&&Port_FormDrainActive(i)&&Port_FormStaminaOf(i)>=0&&Port_FormStaminaOf(i)<15000
          &&pct>=50&&pct>bestPct){bestPct=pct;want=n;}
  else if(!ct_due(s->enemyTfUntil)&&enPow>0&&myPow>0&&pct>=40&&p*10>=myPow*13&&p>bestPow&&s->hpPct<=s->eHpPct+10){bestPow=p;want=n;}
 }
 if(want>=0&&BtlMember_SetSwitchTarget(c,want)&&BtlAct_QueueSwitch(c)){s->tagCd=now+ct_jit(i,0x7A61u,600);s->enemyTfUntil=0;sR171Want[i]=0;fprintf(stderr,"bt3: cpu brain: actor%d tags member%d in (%s)\n",i,want,want171?"form running out":s->hpPct<35?"hurt":"counter-pick");}
 else s->tagCd=now+30;
}
/* Round 10: game plan. Every ~3 s each CPU reads the fight and picks a plan that shapes its aggression, caution
   and spacing (the per-character personality is the baseline): 0 neutral, 1 press (ahead or foe exhausted /
   adapting), 2 bait (foe in a draining form clearly stronger than us: stay out and let the form burn), 3 finish
   (foe low), 4 survive (we are low and behind: play safe, wait for punishes). */
static int ct_outnumbered(int i){int a,n=BtlChar_GetCount(),foes=0,mates=0;
 for(a=0;a<n&&a<CT_N;a++){BtlActJChr *ac=BtlChar_Get(a);BtlActJGauge *ag;if(!ac||BtlChar_IsDead(ac))continue;ag=BtlMember_GetActiveGauge(ac);if(!ag||ag->health<=0)continue;
  if(Port_IsEnemy(i,a))foes++;else mates++;}
 return foes>mates;}
static void ct_plan(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 static const char *names[5]={"neutral","press","bait","finish","survive"};
 CtBrain *s=&sCtB[i];int now=ct_now(),plan=0,da=0,dc=0,tgt=s->tgt;long long mp,ep;
 if(!Port_Setting("cpu_personality",1)||ct_band(i)<2){s->aggr=s->baseAggr;s->caution=s->baseCaution;return;}
 if(!ct_due(s->planUntil))return;
 s->planUntil=now+ct_jit(i,0x91Au,90);
 mp=Port_ActorEffectivePower(i);ep=(tgt>=0&&tgt<CT_N)?Port_ActorEffectivePower(tgt):0;
 if(s->eHpPct<=25&&s->hpPct>=s->eHpPct)plan=3;
 else if(s->hpPct<=25&&s->eHpPct>=s->hpPct+25)plan=4;
 else if(Port_Setting("cpu_forms_r167",1)&&ct_r167_on(i)&&tgt>=0&&mp>0&&ep/3*2>=mp&&s->eHpPct>25&&Port_WasActorExhausted(i)&&!ct_can_reach_power(c,ep))plan=4; /* Round 167: its form is locked: keep safe until it can climb again */
 else if(tgt>=0&&mp>0&&ep>=mp*2&&s->hpPct<=60&&s->hpPct<s->eHpPct+15&&!ct_can_reach_power(c,ep))plan=4; /* Round 16: outclassed, no form left: play it safe, wait for openings */
 else if(tgt>=0&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(tgt)&&mp>0&&ep>=mp+mp/3&&ep<=mp*2&&s->hpPct>=35&&!ct_can_reach_power(c,ep)&&!ct_outnumbered(i))plan=2; /* bait only 1v1, a moderate gap, and no form reaches the foe */
 else if((tgt>=0&&Port_WasActorExhausted(tgt))||(tgt>=0&&Port_ActorWheelTurns(tgt)>=0)||ct_is_gomah(s->eChara)||ct_is_bergamo(s->eChara)||
         s->hpPct>=s->eHpPct+((s->trait&CT_TR_COUNTER)?30:(s->trait&CT_TR_RELENTLESS)?10:20)||(s->moodState>0&&s->hpPct>=s->eHpPct))plan=1; /* Round 20: style and confidence set the bar */
 /* Round 11: team play. An ally that is charging, or badly hurt, under the same foe's pressure: press that foe so
    the ally gets room (cover). */
 if(ct_r172_press(i)&&plan==0)plan=1; /* Round 172 */
 if(plan==0&&tgt>=0){int a,n=BtlChar_GetCount();
  for(a=0;a<n&&a<CT_N;a++){BtlActJChr *ac;BtlActJGauge *ag;int amax,act;
   if(a==i||Port_IsEnemy(i,a)||Port_CamTarget(tgt)!=a)continue;
   ac=BtlChar_Get(a);if(!ac||BtlChar_IsDead(ac))continue;ag=BtlMember_GetActiveGauge(ac);if(!ag||ag->health<=0)continue;
   amax=ct_read(ag,4);act=BtlAct_GetCurrent(ac);
   if(act==0x37||(amax>0&&(long long)ag->health*100<(long long)amax*30)){plan=1;break;}
  }
 }
 /* Round 20: commitment. A plan is kept at least ~8 s unless something decisive happens (the rival or this fighter
    under 25%, or a burst of 15% health lost); a press is only dropped once the lead falls under 10 points. */
 if(s->plan==1&&plan==0&&s->hpPct>=s->eHpPct+10)plan=1;
 {int strong=(plan==3&&s->eHpPct<=25)||(plan==4&&s->hpPct<=25)||now<s->adrenUntil;
  if(plan!=s->plan&&now<s->planLock&&!strong)plan=s->plan;}
 if(plan!=s->plan)s->planLock=now+ct_jit(i,0x91Bu,240);
 switch(plan){case 1:da=20;dc=-10;break;case 2:da=-25;dc=30;break;case 3:da=30;dc=-15;break;case 4:da=-10;dc=25;break;}
 /* Round 20: mood on top of the plan: +-20 aggression; frustration adds caution, or rage for the proud. */
 da+=s->mood/5;dc-=s->mood/6;
 if((s->trait&CT_TR_PROUD)&&s->moodState<0){da+=15;dc-=15-s->mood/6;}
 {int ra=0,rc=0;ct_r28_mood(i,&ra,&rc);da+=ra;dc+=rc;} /* Round 28: toying, rage, cornered, a rival in MAX POWER */
 s->aggr=s->baseAggr+da;if(s->aggr<10)s->aggr=10;if(s->aggr>95)s->aggr=95;
 s->caution=s->baseCaution+dc;if(s->caution<5)s->caution=5;if(s->caution>90)s->caution=90;
 if(m&&m->chara==277){plan=2;s->aggr=10;s->caution=90;} /* round 27: Raichi only survives */
 if(m&&(m->chara==652||(m->chara==754&&((m->costume>=0&&m->costume<=5&&m->costume%3)||m->costume==6)))){ /* round 27: XXI with his thralls (Raichi mechanic); round 35: Shantsa behind his illusions */
  extern int Port_LycheeStanding(int);int st=Port_LycheeStanding(i);
  if(s->eHpPct<=35||st==0){plan=3;s->aggr=80;s->caution=30;} /* the kill, or nobody of his left: he fights */
  else{plan=2;s->aggr=25;s->caution=75;}                        /* patient: his warriors wear the rival down */
 }
 if(plan!=s->plan){s->plan=plan;fprintf(stderr,"bt3: cpu plan: actor%d -> %s (hp %d%% vs %d%%)\n",i,names[plan],s->hpPct,s->eHpPct);}
}
/* ==== Round 28 (PLAN_IA_CEREBRO_R28.md): the brain's big step ====
   Own target choice with commitment, attack tokens (no five-on-one swarm), cornered mode, rage and toying by
   personality, transformation on damage taken, Blast 2 into real openings, the whole arsenal (ki volleys, charged
   ki blasts, both Blast 1 slots of every kind, Blast 2, Ultimate), a ki floor that keeps the defence alive, and an
   end-of-fight report per fighter. Normal and up; Very Easy / Easy keep the native AI (only volleys from Easy). */
extern int gPortTarget[];
static int ct_alive_enemy(int i,int k){BtlActJChr *e;BtlActJGauge *eg;
 if(k<0||k>=BtlChar_GetCount()||k>=CT_N||k==i||!Port_IsEnemy(i,k))return 0;e=BtlChar_Get(k);if(!e||BtlChar_IsDead(e))return 0;
 eg=BtlMember_GetActiveGauge(e);return eg&&eg->health>0;}
static float ct_dist_ab(int a,int b){BtlActJChr *x=BtlChar_Get(a),*y=BtlChar_Get(b);float *p,*q,dx,dy,dz;
 if(!x||!y)return 1e9f;p=(float*)BtlChar_GetPos(x);q=(float*)BtlChar_GetPos(y);if(!p||!q)return 1e9f;
 dx=p[0]-q[0];dy=p[1]-q[1];dz=p[2]-q[2];return ct_sqrtf(dx*dx+dy*dy+dz*dz);}
static int ct_hp_pct_of(int k){BtlActJChr *e=(k>=0&&k<BtlChar_GetCount())?BtlChar_Get(k):0;BtlActJGauge *eg=e?BtlMember_GetActiveGauge(e):0;int mx=eg?ct_read(eg,4):0;
 return mx>0?(int)((long long)eg->health*100/mx):100;}
/* Attack tokens (DOOM 2016 / the kung-fu circle): only so many allies trade blows with one target at a time
   (Normal 2, Hard 2, Very Hard 3); the others wait their turn with ki volleys, charges and flanks. Logged before:
   five fighters on a lone Freezer, 32 combos and 59 flanks against his 3. */
static int ct_r28_may_melee(int who){static const int slots[5]={9,9,2,2,3};CtBrain *s;int n,j,eng=0;float myD;
 if(!ct_r29_may_hit(who))return 0; /* Round 29: no melee into armour that will not flinch */
 if(who<0||who>=CT_N||!Port_Setting("cpu_attack_tokens",1))return 1;
 s=&sCtB[who];if(!s->sensed||s->tgt<0||ct_band(who)<2||!ct_due(s->cornerUntil))return 1;
 n=BtlChar_GetCount();myD=s->d;
 for(j=0;j<n&&j<CT_N;j++){BtlActJChr *a;BtlActJGauge *ag;float dj;
  if(j==who||Port_IsEnemy(who,j)||gPortTarget[j]!=s->tgt)continue;a=BtlChar_Get(j);if(!a||BtlChar_IsDead(a))continue;
  ag=BtlMember_GetActiveGauge(a);if(!ag||ag->health<=0)continue;
  dj=ct_dist_ab(j,s->tgt);if(dj<=14.0f&&(dj<myD||(dj==myD&&j<who)))eng++;}
 if(eng<((s->tgt<CT_N&&sCtB[s->tgt].sgOn&&slots[ct_band(who)]>2)?2:slots[ct_band(who)]))return 1; /* Round 29: two at a time on a besieged rival */
 s->stTok++;if(s->tokSaid<25&&(s->stTok%30)==1){s->tokSaid++;fprintf(stderr,"bt3: cpu tokens: actor%d waits its turn on actor%d (%d allies already on it)\n",who,s->tgt,eng);}
 return 0;}
/* Personality on top of the plan: arrogant villains toy with the rival at first; rage after a heavy blow; cornered
   fighters fight back; a rival in MAX POWER is respected. */
static void ct_r28_mood(int i,int *ra,int *rc){CtBrain *s=&sCtB[i];
 if((s->trait&CT_TR_ARROGANT)&&!s->toyDone&&s->r28At){*ra-=12;*rc-=10;}
 if(!ct_due(s->rageUntil)){*ra+=20;*rc-=15;}
 if(!ct_due(s->cornerUntil)){*ra+=15;*rc-=10;}
 if(s->sensed&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *e=BtlChar_Get(s->tgt);if(e&&BtlChar_TestFlag(e,6)){*ra-=5;*rc+=15;}}}
/* What every fighter carries, read from its own data, once per form. */
static void ct_r28_moveset(int i,BtlActJChr *c,BtlActJMember *m){char b[260];int k,o=0;const char *nm=Port_CharaName(m->chara);
 b[0]=0;
 for(k=0;k<2;k++){int id=BtlSkill_GetId(c,k);if(id>0&&o<200)o+=snprintf(b+o,sizeof(b)-(size_t)o," B1-%d %s(id %d)",k+1,kB1Kind[ct_b1_class(c,k)],id);}
 for(k=2;k<5;k++){int a=BtlAct_GetTechniqueAction(c,k);if(a>0&&o<220)o+=snprintf(b+o,sizeof(b)-(size_t)o," %s 0x%X %s %dki",k==4?"ULT":k==3?"B2-2":"B2-1",a,(a>=0x11B&&a<=0x120)?"rush":"beam",BtlSuper_GetKiCost(c,k));}
 fprintf(stderr,"bt3: cpu moveset: actor%d %s:%s\n",i,nm?nm:"?",b);}
static void ct_r28_watch(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),max=ct_read(g,4),n=BtlChar_GetCount(),k,nearN=0;
 if(!s->r28At){s->r28At=now?now:1;s->stLastHp=g->health;s->stLastChara=m->chara;s->tfMark=g->health;s->tfMarkAt=now;ct_r97_assign(i);ct_r101_assign(i);ct_r126_assign(i);ct_l129_assign(i);ct_r133_assign(i);}
 s->stBand=ct_band(i);
 /* Round 34: a form change rescales the health: not damage taken (the report said 1453%) */
 /* Round 219: and so does a power that moves by itself (Beerus: "taken 9724%", and a false "lost 15%"): the marks follow the bar */
 if(m->chara==s->stLastChara&&max>0&&s->stLastMax>0&&max!=s->stLastMax){
  s->stLastHp=(int)((long long)s->stLastHp*max/s->stLastMax);s->tfMark=(int)((long long)s->tfMark*max/s->stLastMax);s->cornerHp=(int)((long long)s->cornerHp*max/s->stLastMax);
  if(s->stLastHp>g->health&&s->stLastHp-g->health<=max/1000+2)s->stLastHp=g->health;} /* (what the division leaves is no blow) */
 s->stLastMax=max;
 if(m->chara!=s->stLastChara){s->stForms++;s->stLastChara=m->chara;}
 else if(s->stLastHp>g->health&&max>0)s->stTaken+=(int)((long long)(s->stLastHp-g->health)*1000/max);
 s->stLastHp=g->health;if(i<64&&ct_read(g,4)>0)sR28Pct[i]=(int)((long long)(g->health>0?g->health:0)*100/ct_read(g,4)); /* round 37: for a fight left half way */
 if(s->sensed&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *e=BtlChar_Get(s->tgt);BtlActJGauge *eg=e?BtlMember_GetActiveGauge(e):0;
  if(eg){int emax=ct_read(eg,4),a=BtlAct_GetCurrent(c);
   (void)a; /* round 43: damage dealt is credited where the game applies it (Port_CpuCreditDamage) */
   s->stLastTgt=s->tgt+1;s->stLastEHp=eg->health;}}
 if(s->kiTryAt&&(now-s->kiTryAt>=90||now<s->kiTryAt)){int ki=ct_read(g,12);
  if(ki>=s->kiTryKi+5000){s->stKiOk++;if(s->stKiOk<=25)fprintf(stderr,"bt3: cpu brain: actor%d recharged ki %d -> %d\n",i,s->kiTryKi,ki);}else s->stKiCut++;
  s->kiTryAt=0;}
 if(BtlChar_TestFlag(c,6)){if(!s->mpSaid){s->mpSaid=1;fprintf(stderr,"bt3: cpu brain: actor%d enters MAX POWER with %d ki (ultimate costs %d)\n",i,ct_read(g,12),BtlSuper_GetKiCost(c,4));}}
 else if(s->mpSaid){s->mpSaid=0;}
 if(s->stBand<2)return;
 if(s->mvLogged!=m->chara+1){s->mvLogged=m->chara+1;ct_r28_moveset(i,c,m);}
 /* arrogant villains stop toying after 75 s, once hurt to 60%, or with the rival nearly done */
 if((s->trait&CT_TR_ARROGANT)&&!s->toyDone&&(now-s->r28At>=2250||now<s->r28At||s->hpPct<=60||(s->sensed&&s->eHpPct<=20))){
  s->toyDone=1;s->rageUntil=now+300;
  fprintf(stderr,"bt3: cpu persona: actor%d stops toying and fights seriously (health %d%%)\n",i,s->hpPct);}
 /* the proud, the berserkers and the villains turn a heavy blow (15%% in 5 s) into rage */
 if((s->trait&(CT_TR_PROUD|CT_TR_RELENTLESS|CT_TR_ARROGANT))&&!ct_due(s->adrenUntil)&&ct_due(s->rageUntil)&&ct_due(s->rageCd)){
  s->rageUntil=now+240+ct_rand(i,0x28E1u,120);s->rageCd=now+900;
  fprintf(stderr,"bt3: cpu persona: actor%d is enraged by a heavy blow (health %d%%)\n",i,s->hpPct);}
 /* 15% health lost within 15 s: the next form is wanted (anime: the villain is pushed into his next form) */
 if(now-s->tfMarkAt>=450||now<s->tfMarkAt){s->tfMark=g->health;s->tfMarkAt=now;}
 else if(max>0&&(long long)(s->tfMark-g->health)*100>=(long long)max*15){s->tfUrge=now+150;s->tfMark=g->health;s->tfMarkAt=now;
  fprintf(stderr,"bt3: cpu persona: actor%d lost 15%% in 15 s: looks for its next form\n",i);}
 /* cornered: two or more rivals within 25 for 6 s while losing health */
 for(k=0;k<n&&k<CT_N;k++)if(ct_alive_enemy(i,k)&&ct_dist_ab(i,k)<=25.0f)nearN++;
 if(nearN>=2){if(!s->cornerSince){s->cornerSince=now?now:1;s->cornerHp=g->health;}
  else if(ct_due(s->cornerUntil)&&ct_due(s->cornerCd)&&now-s->cornerSince>=180&&max>0&&(long long)(s->cornerHp-g->health)*100>=(long long)max*5){
   s->cornerUntil=now+300+ct_rand(i,0x28E2u,61);s->cornerCd=now+900;s->cornerSince=0;s->stCorner++;s->cornerAct=1;
   fprintf(stderr,"bt3: cpu cornered: actor%d surrounded by %d (health %d%%): breaks out and fights back\n",i,nearN,s->hpPct);}}
 else s->cornerSince=0;}
static float ct_r28_nearest(int i){int k,n=BtlChar_GetCount();float best=1e9f,d;for(k=0;k<n&&k<CT_N;k++)if(ct_alive_enemy(i,k)){d=ct_dist_ab(i,k);if(d<best)best=d;}return best;}
/* far stronger than its target (twice the power or more) */
static int ct_r28_dominant(int i,BtlActJChr *c){BtlActJMember *mm=BtlMember_GetActive(c),*em;BtlActJChr *e;long long a,b;
 if(!mm||sCtB[i].tgt<0||sCtB[i].tgt>=BtlChar_GetCount())return 0;e=BtlChar_Get(sCtB[i].tgt);em=e?BtlMember_GetActive(e):0;if(!em)return 0;
 a=Port_R214Pow(mm);b=Port_R214Pow(em);return a>0&&b>0&&a>=b*2;}
/* ---- Round 29 (logs of 16-12: a tier-3 Freezer swarmed by four, reading hits that could not flinch him; 29 form
   changes in one fight; 10 of 29 "reeling" Blast 2 landed; combos into a rival rush 29%, into ki blasts 0%) ---- */
extern int Port_PowerArmorTier(int,int);
/* `at`'s power armour against `by`, 0..4 (btl_char_hit.c): 2+ = no flinch from physical hits, 4 = all contact */
static int ct_r29_armor(int by,int at){int n=BtlChar_GetCount();if(by<0||at<0||by>=n||at>=n||by==at)return 0;return Port_PowerArmorTier(by,at);}
/* tank mode: no read, no guard, no ki spent against a hit my armour already stops */
static int ct_r29_tank(int i,int by,int min){return by>=0&&Port_Setting("cpu_tank_mode",1)&&ct_r29_armor(by,i)>=min;}
/* power-gap evasion: only when the rival is armoured against me and I am not against it */
static int ct_r29_gap(int i){CtBrain *s=&sCtB[i];
 if(!s->sensed||s->tgt<0||!Port_Setting("cpu_power_gap_evasion",1))return 0;
 return ct_r29_armor(s->tgt,i)==0&&ct_r29_armor(i,s->tgt)>=1;}
static int ct_r29_evade_free(int i){CtBrain *s=&sCtB[i];int now=ct_now();
 if(now-s->evWinAt>=150||now<s->evWinAt){s->evWinAt=now;s->evWinN=0;}
 return s->evWinN<Port_Setting("cpu_evasion_free_per5s",4);}
static void ct_r29_evaded(int i,BtlActJGauge *g){CtBrain *s=&sCtB[i];int now=ct_now();
 if(!ct_r29_gap(i))return;
 if(now-s->evLastAt>60||now<s->evLastAt)s->evRun=0;
 s->evRun++;s->evLastAt=now;s->evWinN++;s->stGapEv++;s->evPendAt=now?now:1;s->evPendHp=g?g->health:0;
 if(s->stGapEv<=20)fprintf(stderr,"bt3: cpu evade: actor%d slips actor%d (power gap, chain %d)\n",i,s->tgt,s->evRun);}
/* a clean evasion (no health lost 20 ticks later) pays 3000 ki, and a Blast stock every third (every one under siege) */
static void ct_r29_evade_reward(int i,BtlActJGauge *g){CtBrain *s=&sCtB[i];int now=ct_now();
 if(!s->evPendAt||(now>=s->evPendAt&&now-s->evPendAt<20))return;
 if(g->health>=s->evPendHp){int ki=ct_read(g,12),kx=ct_read(g,16);s->stEvClean++;
  ki+=3000;if(kx>0&&ki>kx)ki=kx;*(int*)((unsigned char*)g+12)=ki;
  if(s->stEvClean%(s->sgOn?1:3)==0){int st=ct_read(g,20),sx=ct_read(g,24);st+=100000;if(sx>0&&st>sx)st=sx;*(int*)((unsigned char*)g+20)=st;}}
 s->evPendAt=0;}
/* voluntary step-down of a first-tier form (SSJ1 and the like): exhaustion still collapses it at 0 */
/* Round 29b: voluntary step-down by the time the form has left, from each form's own drain (mod_exhaustion_native.inc:
   SSJ1 450/s, SSJ2 900/s, SSJ God / UI 600/s, Blue 1200/s, SSJ3 1500/s, Kaioken / 100% / Golden / Oozaru 2100/s, Kaioken
   x20 3000/s; mastered forms less). 12 s left (22 s for forms of 1200/s and more: idle moments are scarce, the Round 17
   SSJ3 collapses), half when finishing, 4 s less with a rival within 30; between 5% and 40% of the bar. At most 3
   voluntary drops a fight; the exhaustion collapse at 0 is unchanged. LSSJ Broly keeps its own 10%. */
extern int Port_FormDrainPerSec(int) __attribute__((weak));
static int ct_r29_stepdown(int who,int family,int tier,int lim){int rate,secs,l;(void)family;(void)tier;
 if(who<0||who>=CT_N||lim==10000||!Port_Setting("cpu_stepdown_by_time",1))return lim;
 if(sCpuTactics[who].stepDowns>=Port_Setting("cpu_stepdown_max",3))return 0;
 rate=Port_FormDrainPerSec?Port_FormDrainPerSec(who):0;if(rate<=0)return lim;
 secs=Port_Setting("cpu_stepdown_secs",25); /* Round 29c: 12 s was too short in 6-man fights (Bardock SSJ2 down to 0%, 3 collapses) */if(rate>=1200)secs+=10;
 if(sCtB[who].plan==3||sCtB[who].eHpPct<=25)secs/=2;else if(ct_r28_nearest(who)<=30.0f)secs-=4;
 if(secs<5)secs=5;
 l=rate*secs;{int lo=(sCtB[who].plan==3||sCtB[who].eHpPct<=25)?8000:15000;if(l<lo)l=lo;}if(l>45000)l=45000;return l;}
/* Round 29b: the rival has its hands full: back turned to me, attacking someone else, reeling or charging */
static int ct_r29b_busy(int who,int t){BtlActJChr *e;int ea;extern s32 Port_ActorBackTurnedTo(s32,s32);
 if(t<0||t>=BtlChar_GetCount())return 0;e=BtlChar_Get(t);if(!e)return 0;ea=BtlAct_GetCurrent(e);
 return Port_ActorBackTurnedTo(t,who)||ct_in_hitstun(ea)||ea==0x37||(t<CT_N&&gPortTarget[t]!=who&&(ct_melee_act(ea)||BtlAct_IsTechniqueId(ea)));}
/* Round 29b: the rival team has Raichi's ghosts (standing or waiting to come in) */
static int ct_r29b_ghost_rival(int who){int k,n=BtlChar_GetCount();extern int Port_LycheeGhost(int);
 for(k=0;k<n&&k<CT_N;k++)if(k!=who&&Port_IsEnemy(who,k)&&Port_LycheeGhost(k))return 1;return 0;}
static int ct_r29_may_hit(int who){CtBrain *s;int t;extern s32 Port_ActorBackTurnedTo(s32,s32);
 if(who<0||who>=CT_N||!Port_Setting("cpu_respect_armor",1))return 1;s=&sCtB[who];
 if(!s->sensed||s->tgt<0||s->tgt>=BtlChar_GetCount()||!ct_due(s->cornerUntil))return 1;
 t=ct_r29_armor(who,s->tgt);
 if(t>=2&&!ct_r29b_busy(who,s->tgt)){s->stRespect++;return 0;} /* Round 29b: tier 1 is fair game (launchers still flinch); tier 2+ only while it is busy */
 return 1;}
/* combo learning: the rival's action when a combo starts, in 8 buckets, kept for the session */
static int ct_r29_bucket(int a){if(ct_in_hitstun(a))return 0;if(a==0xAE)return 2;if(a==0x38)return 3;if(a==0x34)return 6;if(BtlAct_IsTechniqueId(a))return 4;if(ct_melee_act(a))return 1;if(ct_idle_act(a))return 5;return 7;}
static int ct_r29_learn_skip(int who){CtBrain *s=&sCtB[who];int b,t,o;
 if(!Port_Setting("cpu_learn_combos",1)||!s->sensed)return 0;
 b=ct_r29_bucket(s->eAct);t=sLrTry[b];o=sLrOk[b];
 if(t<4||o*100>=t*35||ct_rand(who,0x2D01u,100)<20)return 0; /* one in five still tries: the counts keep learning */
 s->stLearnSkip++;if(s->stLearnSkip<=10||(s->stLearnSkip%50)==0)fprintf(stderr,"bt3: cpu learn: actor%d holds its combo (rival action 0x%X: %d of %d landed)\n",who,s->eAct,o,t);
 return 1;}
static void ct_r29_learn_start(int who){CtBrain *s=&sCtB[who];int b;
 if(!s->sensed){s->lrBucket=0;return;}b=ct_r29_bucket(s->eAct);
 if(sLrTry[b]>=200){sLrTry[b]/=2;sLrOk[b]/=2;}sLrTry[b]++;s->lrBucket=b+1;}
/* super token: allies do not stack Blast 2s on one rival within 4 s (MAX POWER ultimates excepted) */
static int ct_r29_super_ok(int who,int mp){CtBrain *s;int t,now=ct_now();
 if(ct_r133_on(who,3)&&ct_r133_wall(who))return 0; /* Round 133: never into a wall */
 if(who<0||who>=CT_N||mp)return 1;s=&sCtB[who];
 if(!s->sensed||s->tgt<0||s->tgt>=CT_N)return 1;t=s->tgt;
 /* Round 29b: no Blast 2 into all-contact armour unless the rival is busy (logged: 1 of 16 landed on Golden Freezer) */
 if(Port_Setting("cpu_respect_armor",1)&&ct_r29_armor(who,t)>=4&&!ct_r29b_busy(who,t)){s->stRespect++;
  if(s->sgSaid<10){s->sgSaid++;fprintf(stderr,"bt3: cpu brain: actor%d keeps its Blast 2: actor%d's armour stops it\n",who,t);}return 0;}
 if(!Port_Setting("siege_enabled",1))return 1;
 if(sSupTgtAt[t]&&sSupTgtBy[t]!=who+1&&now>=sSupTgtAt[t]&&now-sSupTgtAt[t]<120){
  if(s->sgSaid<10){s->sgSaid++;fprintf(stderr,"bt3: cpu siege: actor%d holds its Blast 2: an ally fired at actor%d %d ticks ago\n",who,t,now-sSupTgtAt[t]);}
  return 0;}
 sSupTgtAt[t]=now?now:1;sSupTgtBy[t]=who+1;return 1;}
/* siege: 3+ rivals that can hurt me attacked me within 4 s, or 3+ stood within 25 for 3 s (1 s grace). A CPU breaks
   out (Blast 1 / vanish / Blast 2, a free frontal vanish, its next form); after 4 s it awakens once per 30 s: ki to
   60%, a Blast stock, 0.5 s of super armour; and regains 1.5% ki a second while it lasts. Humans: siege_awaken 2. */
static void ct_r29_siege(int i){CtBrain *s=&sCtB[i];BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;
 int now=ct_now(),n=BtlChar_GetCount(),k,dist=0,nearN=0,cond,human,aw;
 if(!c||!g||g->health<=0||BtlChar_IsDead(c)){s->sgOn=0;s->sgSince=0;return;}
 human=Port_TargetHuman(i)||ct_read(c,0x1278)!=1;
 if(!human)ct_r29_evade_reward(i,g);
 if(!Port_Setting("siege_enabled",1))return;
 for(k=0;k<n&&k<CT_N;k++){float d;int ea;BtlActJChr *e;
  if(!ct_alive_enemy(i,k)){s->sgHitAt[k]=0;continue;}
  if(ct_r29_armor(k,i)>=2)continue; /* attackers my armour shrugs off do not count */
  d=ct_dist_ab(i,k);if(d>25.0f)continue;nearN++;
  e=BtlChar_Get(k);ea=e?BtlAct_GetCurrent(e):0;
  if(gPortTarget[k]==i&&(ct_melee_act(ea)||BtlAct_IsTechniqueId(ea)))s->sgHitAt[k]=now?now:1;}
 for(k=0;k<n&&k<CT_N;k++)if(s->sgHitAt[k]&&now>=s->sgHitAt[k]&&now-s->sgHitAt[k]<=120)dist++;
 cond=dist>=3||nearN>=3;
 if(cond){s->sgLast=now;if(!s->sgSince)s->sgSince=now?now:1;}
 if(!s->sgOn){
  if(cond&&(dist>=3||now-s->sgSince>=90)){s->sgOn=1;s->stSiege++;s->sgVanish=!human&&ct_band(i)>=2;
   fprintf(stderr,"bt3: cpu siege: actor%d besieged (%d attackers in 4 s, %d rivals within 25, health %d%%)\n",i,dist,nearN,ct_hp_pct_of(i));
   if(!human&&ct_band(i)>=2&&ct_due(s->cornerUntil)){s->cornerUntil=now+300;s->cornerAct=1;s->tfUrge=now+150;}}
  else if(!cond&&s->sgSince&&now-s->sgLast>30)s->sgSince=0;
  return;}
 if(!cond&&now-s->sgLast>30){s->sgOn=0;s->sgSince=0;s->sgVanish=0;s->stExit++;
  fprintf(stderr,"bt3: cpu siege: actor%d is out of the swarm (health %d%%)\n",i,ct_hp_pct_of(i));return;}
 aw=Port_Setting("siege_awaken",1);
 if(aw<=0||(human&&aw<2))return;
 {int kx=ct_read(g,16),ki=ct_read(g,12);
  if(kx>0&&ki<kx){ki+=kx/2000>0?kx/2000:1;if(ki>kx)ki=kx;*(int*)((unsigned char*)g+12)=ki;}
  if(now-s->sgSince>=120&&ct_due(s->sgAwakeCd)){int st=ct_read(g,20),sx=ct_read(g,24),k0=ki;
   s->sgAwakeCd=now+900;s->sgArmorUntil=now+15;if(!s->sgArmorUntil)s->sgArmorUntil=1;s->stAwake++;
   if(kx>0&&ki<kx*6/10){ki=kx*6/10;*(int*)((unsigned char*)g+12)=ki;}
   st+=100000;if(sx>0&&st>sx)st=sx;*(int*)((unsigned char*)g+20)=st;
   fprintf(stderr,"bt3: cpu siege: actor%d awakens under the swarm: ki %d -> %d, +1 stock, super armour 0.5 s\n",i,k0,ki);}}}
/* Round 29b: what the engine changes did, in the log (btl_char_hit.c, btl_char_mgr.c) */
void Port_KnockLog(int by,int at,int tier,int mulx10){static int said;
 if(said<40){said++;fprintf(stderr,"bt3: knock-away: actor%d sends actor%d flying x%d.%d (armour tier %d)\n",by,at,mulx10/10,mulx10%10,tier);}}
void Port_FormFreezeNote(int owner,int held,int free_){static int lastOwner=-1,said;
 if(owner<0){lastOwner=-1;return;}
 if(owner!=lastOwner&&said<60){lastOwner=owner;said++;fprintf(stderr,"bt3: form freeze: actor%d transforms: %d fighters wait, %d keep fighting\n",owner,held,free_);}}
static void ct_r29_siege_all(void){int i,n=BtlChar_GetCount();for(i=0;i<n&&i<CT_N;i++)ct_r29_siege(i);}
/* Round 29 (T2/T3, btl_act_h_b.c / btl_char_mgr.c): transformations. The fast path is never used online or in
   replays (the model load time differs per machine). */
int Port_TransformFastOk(int player){(void)player;return Port_Setting("transform_fast",1)&&!Port_NetActive()&&!BattleReplay_IsActive();}
void Port_FormShowLog(int player,int frames,int fast){static int said;BtlActJChr *c=(player>=0&&player<BtlChar_GetCount())?BtlChar_Get(player):0;BtlActJMember *m=c?BtlMember_GetActive(c):0;
 if(said<200){said++;fprintf(stderr,"bt3: form show: actor%d -> %d after %d frames%s\n",player,m?m->chara:-1,frames,fast==2?" (quick transformation)":fast?" (fast: model already loaded)":"");}}
int Port_FormFreezeWants(int i,int owner){static const int q[5]={0x94c,0x954,0x958,0x95c,0x960};BtlActJChr *c;int a,k,n=BtlChar_GetCount();
 if(!Port_Setting("transform_freeze_scope",1)||Port_NetActive()||BattleReplay_IsActive())return 1;
 if(i<0||owner<0||i>=n||owner>=n||i>=CT_N||owner>=CT_N)return 1;
 if(gPortTarget[i]==owner||gPortTarget[owner]==i||ct_dist_ab(i,owner)<=35.0f)return 1;
 c=BtlChar_Get(i);if(!c)return 1;a=BtlAct_GetCurrent(c);if(a>=0xEC&&a<=0xF3)return 1;
 for(k=0;k<5;k++){int p=ct_read(c,q[k]);if(p>=0xEC&&p<=0xF3)return 1;}
 return 0;}
/* asked by Port_PowerArmorTier: an awakened fighter has super armour (tier 2) for half a second */
int Port_CpuSiegeArmor(int at){CtBrain *s;int now;
 if(at<0||at>=CT_N||!ct_gate())return 0;s=&sCtB[at];if(!s->sgArmorUntil)return 0;now=ct_now();
 if(now>=s->sgArmorUntil||s->sgArmorUntil-now>3000){s->sgArmorUntil=0;return 0;}return 1;}
static void ct_r28_act(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),band=ct_band(i),ki=ct_read(g,12),corner=!ct_due(s->cornerUntil),deny;
 if(m->chara==277)return; /* Raichi */
 /* cornered break-out: an attack / evasion / teleport / special Blast 1 (usable in hitstun), else a vanish out of
    the combo, else a Blast 2 into the crowd */
 if(s->cornerAct&&band>=2){int k,done=0;s->cornerAct=0;
  for(k=0;k<2&&!done;k++){int cl;if(BtlSkill_GetId(c,k)<=0||!ct_skill_ok(c,i,k))continue;cl=ct_b1_class(c,k);
   if(cl==4||cl==1||cl==6||cl==0){BtlAct_Request(c,BtlAct_GetSkillAction(c,k));s->stB1++;s->b1Use[k]++;s->b1Last=k+1;done=1;
    fprintf(stderr,"bt3: cpu cornered: actor%d breaks out with Blast 1 slot%d (%s)\n",i,k,kB1Kind[cl]);}}
  if(!done&&ki>=CT_KI_RESERVE+5000&&ct_in_hitstun(BtlAct_GetCurrent(c))){*(int*)((unsigned char*)g+12)-=5000;BtlAct_Request(c,36);done=1;
   fprintf(stderr,"bt3: cpu cornered: actor%d vanishes out of the swarm\n",i);}
  if(!done&&ct_free(c,i)&&ki>=40000&&ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){done=1;fprintf(stderr,"bt3: cpu cornered: actor%d answers the swarm with a Blast 2\n",i);}
  if(done)return;}
 if(band<1||!s->sensed||s->tgt<0||s->reactKind||s->cbStep<s->cbN||!ct_free(c,i))return;
 /* Blast 2 into a real opening (28e): the rival charging ki, reeling from an ally's combo at range, or busy with
    its own technique on someone else */
 if(band>=1&&!s->supAt&&ct_due(s->supOppCd)&&!BtlChar_TestFlag(c,6)&&!(s->r44SupMissAt&&now-s->r44SupMissAt<90)){int open=0;
  if(s->eAct==0x37&&s->d>=20.0f&&s->d<=80.0f)open=1;
  else if(ct_in_hitstun(s->eAct)&&!ct_flying(s->eAct)&&s->d>=18.0f&&s->d<=35.0f)open=2; /* Round 29: from 60 (logged: 10 of 29 landed). 29e: not while it flies (7 of 18) */
  else if(BtlAct_IsTechniqueId(s->eAct)&&gPortTarget[s->tgt]!=i&&s->d>=20.0f&&s->d<=70.0f)open=3;
  /* Round 41 (competitive play): a rival turned away is the cleanest opening for a beam (it cannot guard or vanish
     in time) */
  else if(s->backSeen&&!ct_melee_act(s->eAct)&&!ct_flying(s->eAct)&&s->d>=15.0f&&s->d<=60.0f)open=4;
  if(open){static const int p[5]={0,10,40,60,80}; /* Round 44a (r42: 35 Blast 2 for 152 fighters): from 0/25/40/60 */static const char *const on[6]={"","charging","reeling","busy with another","turned away","getting up"};
   s->supOppCd=now+ct_jit(i,0x28F1u,open==2?90:150);
   if(ct_chance(i,0x28F2u,p[band]+(corner?20:0))&&ct_super(c,i,0)){fprintf(stderr,"bt3: cpu brain: actor%d fires a Blast 2 at actor%d %s (d=%d)\n",i,s->tgt,on[open],(int)s->d);return;}}}
 /* Round 129 (logged: 73 % of the routes begun on a reeling rival land, 42 % of the rest): straight in, without waiting
    for the arsenal's turn */
 if(band>=2&&ct_l129_on(i)&&s->d<=12.0f&&ct_in_hitstun(s->eAct)&&!ct_flying(s->eAct)&&ct_due(sL129ReelCd[i])&&Port_Setting("cpu_expert_combos",1)){
  sL129ReelCd[i]=now+(ct_x_on(i)?ct_xn(i,XN_REEL):20);if(ct_x_on(i))sX169[i].reels++;s->cbForce=1;if(ct_combo_pick(c,i,ki)){s->stEngage++;s->cbForce=0;return;}s->cbForce=0;}
 if(!Port_Setting("cpu_full_arsenal",1)||!ct_due(s->arsCd))return;
 s->arsCd=now+ct_jit(i,0x2A01u,band>=3?60:band==2?90:150);
 deny=!ct_r28_may_melee(i);
 {float nearD=ct_r28_nearest(i);int mp=BtlChar_TestFlag(c,6);
 /* Round 28c (B): in MAX POWER the ki is kept for the ultimate: no volleys; with too little ki for it, a charge
    only when nobody is within 30 */
 if(mp){int uc=BtlSuper_GetKiCost(c,4);
  /* Round 41: Jaco charged at 95000 of 100000 forever (his ki tops out under his ultimate's cost); the others stood
     still for the last 0.2..5%. A charge that raised nothing marks the ultimate out of reach for the fight. */
  if(s->kiTryAt&&now-s->kiTryAt>=40&&now-s->kiTryAt<=200&&ki<=s->kiTryKi&&ki<uc){if(++s->r41KiStuck>=2&&!s->r41NoReach){s->r41NoReach=1;fprintf(stderr,"bt3: cpu brain: actor%d's ki stops at %d, under its ultimate (%d): no more charging for it this fight\n",i,ki,uc);
   {BtlActJMember *pm=BtlMember_GetActive(c);if(pm&&pm->chara>=0&&pm->chara<CT_LRN_N)sR90MpCap[pm->chara]=ki;}}}
  if(s->r41NoReach||ki>=uc-15000)return;
  if(uc>0&&ki<uc&&nearD>30.0f&&ct_charge_safe(i)&&ct_charge(c,i,30,75,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){
   s->kiTryAt=now?now:1;s->kiTryKi=ki;if(s->kiSaid<20){s->kiSaid++;fprintf(stderr,"bt3: cpu brain: actor%d charges ki for its ultimate in MAX POWER (%d of %d)\n",i,ki,uc);}}
  return;}
 /* Round 28c (A): the ki floor, only with nobody within 30 (logged: a swarmed Freezer "recharged" at 16470,
    16470, 2011, 2011, 2011: the threat cancelled every charge); counted only when the ki really rises */
 if(band>=2&&ki<35000&&nearD>30.0f&&ct_charge_safe(i)){
  if(ct_charge(c,i,30,75,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){s->kiTryAt=now?now:1;s->kiTryKi=ki;}
  return;}
 /* Round 70 (competitive BT3: rising or sinking breaks the line of a beam and closes in at an angle; actions 0x14 ascend
    and 0x15 descend are held with R1 / R2, BTLB_ASCEND 0x800 / BTLB_DESCEND 0x1000, and end when the button is let
    go). Against a rival firing a technique or a charged ki blast at 15..60, the fighter rises (or sinks when it is
    already high) for 10-14 ticks, then dashes in: it comes from above or below instead of straight down the beam. */
 {extern float BtlAct_GetHeight(void*);
  if(s->r70DashAt&&ct_due(s->r70DashAt)){s->r70DashAt=0;if(s->sensed&&s->d>12.0f&&ct_queue(c,i,0x34))return;}
  if(ai_tool_ok(band,TOOL_3D_APPROACH)&&Port_Setting("cpu_3d_approach",1)&&s->sensed&&ct_due(s->r70ApproachCd)&&s->d>=15.0f&&s->d<=60.0f
     &&(BtlAct_IsTechniqueId(s->eAct)||s->eAct==0xAF||s->eAct==0xB1)){
   int mv=ai_neutral_move((int)s->d,s->eAct==0x37,0,1,ki/20000,(unsigned)ct_rand(i,0x7A01u,100));
   s->r70ApproachCd=now+ct_jit(i,0x7A02u,90);
   if(mv==2&&ct_chance(i,0x7A03u,band>=4?70:band>=3?55:40)){unsigned b=BtlAct_GetHeight(c)>25.0f?0x1000u:0x800u;
    if(ct_hold(i,b,10,14,CT_HOLD_CANCEL_ON_HIT)){s->r70DashAt=now+15;
     if(s->r70Said<8){s->r70Said++;fprintf(stderr,"bt3: cpu brain: actor%d %s out of the line of actor%d's attack (d=%d), then dashes in\n",i,b==0x800u?"rises":"sinks",s->tgt,(int)s->d);}
     return;}}}}
 /* Round 81b: fast grab bypasses ct_combo_pick cooldown when rival holds guard >= 7 ticks at d<=11. */
 if(band>=3&&s->sensed&&!s->backSeen&&s->d<=11.0f&&ct_is_guard_act((uint16_t)s->eAct)&&now-s->r70GuardAt>=7&&Port_Setting("cpu_guard_mix",1)){
  sR80GrabTry[i]++;if(ct_queue(c,i,0xB5)){if(s->r70GrabSaid<8){s->r70GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d grabs a guard held %d ticks (d=%d)\n",i,now-s->r70GuardAt,(int)s->d);}return;}}
 /* Round 80b: query the 8x8 rival habit model up to d<=40 (not trapped inside ct_combo_pick d<=10). */
 if(band>=3&&s->sensed&&s->d<=40.0f&&ai_tool_ok(ct_md(i)?4:band,TOOL_BIGRAM)&&Port_Setting("cpu_rival_model",1)&&ct_due(sR80HabitCd[i])){
  uint8_t pm=7u;int conf=0;
  if(ai_habit_predict(&sCtHabit[i],(uint8_t)ct_r69_cls(s->eAct),102,&pm,&conf)){sR80cHabitHit[i]++;
   sR80HabitCd[i]=now+45;
   if(pm==1u&&s->d<=12.0f){s->r69Guard=1;if(s->d<=8.0f&&!s->backSeen){sR80GrabTry[i]++;if(ct_queue(c,i,0xB5)){if(s->r70GrabSaid<8){s->r70GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d grabs a predicted guard (%d%%, d=%d)\n",i,conf,(int)s->d);}return;}}}
   else if(pm==0u&&s->d<=15.0f){ct_stance_set(s,ST_DEFEND,20,now);{static int saidH[CT_N];if(saidH[i]<6){saidH[i]++;fprintf(stderr,"bt3: cpu brain: actor%d reads the rival's habit (attacks next, %d%%, d=%d): prepares guard\n",i,conf,(int)s->d);}}}
   else if((pm==2u||pm==3u)&&s->d>=15.0f&&s->d<=40.0f&&!ct_threat(i)){if(ct_queue(c,i,0x34)){{static int saidH2[CT_N];if(saidH2[i]<6){saidH2[i]++;fprintf(stderr,"bt3: cpu brain: actor%d reads the rival's habit (%s next, %d%%, d=%d): dashes in\n",i,pm==3u?"charge":"ki",conf,(int)s->d);}}return;}}}}
 /* Round 28c/80c: step in & pressure inertia (45 ticks ST_PRESS keeps chaining melee up to d<=14). */
 if(band>=2&&!deny&&Port_Setting("cpu_engage",1)&&s->d<=20.0f&&(ct_due(s->engageCd)||(s->stance==ST_PRESS&&now<s->stanceUntil&&s->d<=14.0f))){
  int want=(s->stance==ST_PRESS&&now<s->stanceUntil)||s->plan==1||s->plan==3||!ct_due(s->rageUntil)||corner||(s->trait&CT_TR_RELENTLESS)||ct_r28_dominant(i,c);
  if(want){s->engageCd=now+ct_jit(i,0x2A06u,(s->stance==ST_PRESS&&now<s->stanceUntil)?20:40);
   if(s->d<=14.0f){s->cbForce=1;if(ct_combo_pick(c,i,ki))s->stEngage++;s->cbForce=0;return;}
   if(ct_l129_mid(c,i,ki))return; /* Round 129 */
   if(ct_queue(c,i,0x34)){s->stEngage++;return;}}}
 /* ki volleys from 20 (8 while waiting a turn), keeping 30000 ki for the defence; zoners like them more */
 {static int sR72VolStreak[CT_N];
 if(ki>=30000&&s->d>=(deny?8.0f:20.0f)&&s->d<=60.0f&&!ct_threat(i)){int isMid=(!deny&&s->d>=12.0f&&s->d<=35.0f&&!ct_melee_act(s->eAct)&&ct_r29_armor(i,s->tgt)<2);
  int pct=deny?60:(s->trait&CT_TR_ZONER)?55:(isMid&&band>=3?15:(band>=4?20:30)); /* Round 80b: mid-range push toward d<=10 melee */
  if(isMid&&band>=3&&!ct_chance(i,0x80B1u,pct)){if(ct_queue(c,i,0x34)){s->stEngage++;return;}}
  /* Round 72 (log: ki 26.6-30.2% vs melee 4.8-5.2%): cap consecutive volleys and force a dash-in instead of ki spam. */
  /* Round 78 (fix r72 blind dash): only dash in after volley cap when rival is not attacking/firing; combo directly if d<=10. */
  if(!deny&&!ai_volley_cap_ok(sR72VolStreak[i],band,(s->trait&CT_TR_ZONER)!=0)){sR72VolStreak[i]=0;
   if(s->d<=10.0f){ct_combo_pick(c,i,ki);return;}
   if(!ct_threat(i)&&!ct_melee_act(s->eAct)&&!BtlAct_IsTechniqueId(s->eAct)){ct_queue(c,i,0x34);return;}}
  if(ct_chance(i,0x2A02u,ct_stance_pct(s,pct,1))){int shots=2+ct_rand(i,0x2A03u,band>=3?5:3);
   /* Round 67 (competitive BT3: short volleys, never long predictable ones): from Very Hard 2-3 blasts, and against a
      guard or a sway 1-2 that cut it, then the step-in comes at once. */
   if(ai_tool_ok(band,TOOL_KIBLAST_CANCEL)){shots=2+ct_rand(i,0x2A04u,2);if(s->eAct==0x38||(s->eAct>=0x20&&s->eAct<=0x24)){shots=1+ct_rand(i,0x2A05u,2);s->engageCd=0;}}
   if(ct_press(i,CT_BTN_BLAST,shots)){s->stVol++;if(!deny)sR72VolStreak[i]++;ct_note(i,0x2B);
    if(s->volSaid<30){s->volSaid++;fprintf(stderr,"bt3: cpu brain: actor%d fires a ki volley (%d blasts, d=%d)%s\n",i,shots,(int)s->d,deny?" while waiting its turn":"");}
    return;}}}}
 /* a charged ki blast from range */
 if(ki>=35000&&s->d>40.0f&&s->d<=80.0f&&ct_chance(i,0x2A04u,ct_r97_q(i,4,(s->trait&CT_TR_ZONER)?35:15))&&ct_hold(i,CT_BTN_BLAST,18,32,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT)){
  s->stVol++;if(s->volSaid<30){s->volSaid++;fprintf(stderr,"bt3: cpu brain: actor%d fires a charged ki blast (d=%d)\n",i,(int)s->d);}return;}
 /* active approach from further out (28g) */
 if(!deny&&band>=2&&(s->plan==1||s->plan==3||!ct_due(s->rageUntil)||corner||(s->trait&CT_TR_RELENTLESS))&&s->d>20.0f&&s->d<=55.0f&&ct_chance(i,0x2A05u,ct_r97_q(i,5,40)))ct_queue(c,i,0x34);}}
/* Round 43: every hit credited to the fighter who made it, from the game's damage call (btl_char_member.c): melee,
   ki blasts, beams and ultimates alike (the old estimate only counted the rival's health lost while this fighter
   was in a blow or a technique near him: beams and volleys landing later were lost, 3567% dealt against 9192%
   taken over 152 fighters). stDmgK keeps the split by source for the report and the learning. */
extern int Port_DmgSrcGet(void) __attribute__((weak));
void Port_CpuCreditDamage(int owner,int victim,int amount,int maxHp){
 int pm,a,k,src;BtlActJChr *c;
 if(owner<0||owner>=CT_N||owner==victim||amount<=0||maxHp<=0)return;
 pm=(int)((long long)amount*1000/maxHp);if(pm<=0)pm=1;
 sCtB[owner].stDealt+=pm;
 c=owner<BtlChar_GetCount()?BtlChar_Get(owner):0;a=c?BtlAct_GetCurrent(c):0;
 k=BtlAct_IsTechniqueId(a)?2:ct_melee_act(a)?0:(sCtB[owner].supAt&&ct_now()-sCtB[owner].supAt<90?2:1); /* Round 80c: melee hits during supAt stay melee */
 src=Port_DmgSrcGet?Port_DmgSrcGet():-1;k=ai_r84_dmg_kind(src,k); /* Round 84: the hit's own source first */
 sCtDmgK[owner][k]+=pm;if(victim>=0&&victim<CT_N)sCtTakenK[victim][k]+=pm;}
/* ---------------- Round 99: an auto battle where nothing happens any more ----------------
   Called once a fight frame with that frame's number (0 = a new fight). 1 = stalled: nobody has lost or gained
   health for auto_battles_stall_sec seconds of fight (120 by default), or no fighter has moved for a quarter of
   that (frozen). Game time, so it works the same in turbo. */
/* Round 130: what each one was doing, and a way out. level 1: the ones in an action are sent back to neutral; 2: everybody
   but the knocked out; 0: only the note. */
static void ct_r130_unstick(int level,int secs){int i;
 fprintf(stderr,"bt3: auto battle: stuck for %d s of fight:%s\n",secs,level?" lets the fighters go":" noted");
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;BtlActJMember *m=c?BtlMember_GetActive(c):0;CtBrain *s=&sCtB[i];int a;
  if(!g||!m)continue;a=BtlAct_GetCurrent(c);
  fprintf(stderr,"bt3: auto battle: stuck: actor%d chara %d action 0x%X hp %d ki %d frozen %d clash %d scene %d target %d d %d combo %d/%d hold 0x%X press 0x%X\n",i,m->chara,a,g->health,ct_read(g,12),BtlChar_IsFrozen(c)!=0,Port_ClashActorBusy(i)!=0,ct_read(c,0x1278),s->tgt,(int)s->d,s->cbStep,s->cbN,(unsigned)s->holdButtons,(unsigned)s->press);
  if(!level||g->health<=0||BtlChar_IsDead(c))continue;
  s->cbN=s->cbStep=0;s->cbAt=0;s->holdButtons=0;s->press=0;
  if(level>1||(a!=0&&!BtlChar_IsFrozen(c)))BtlAct_Request(c,0);}}
int Port_AutoBattleStalled(int frame){static int hpAt,mvAt,lastHp,kick,noted;static float lp[CT_N][3];int i,n=BtlChar_GetCount(),hp=0,moved=0,lim;
 lim=Port_Setting("auto_battles_stall_sec",120);if(lim<=0)return 0;if(lim<20)lim=20;lim*=60;
 if(frame<=1){hpAt=mvAt=0;kick=noted=0;lastHp=-1;for(i=0;i<CT_N;i++)lp[i][0]=lp[i][1]=lp[i][2]=0;}
 if(frame%30)return 0;
 for(i=0;i<n&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;float *p=c?(float*)BtlChar_GetPos(c):0;
  if(g)hp+=g->health;
  if(p){float d=(p[0]-lp[i][0])*(p[0]-lp[i][0])+(p[1]-lp[i][1])*(p[1]-lp[i][1])+(p[2]-lp[i][2])*(p[2]-lp[i][2]);if(d>0.04f)moved=1;lp[i][0]=p[0];lp[i][1]=p[1];lp[i][2]=p[2];}}
 if(hp!=lastHp){lastHp=hp;hpAt=frame;noted=0;}
 if(moved){mvAt=frame;kick=0;}
 {int u=ai_r130_unstick(frame-mvAt,lim);if(u>kick&&u<3){kick=u;ct_r130_unstick(u,(frame-mvAt)/60);}}
 if(!noted&&frame-hpAt>=lim/2){noted=1;ct_r130_unstick(0,(frame-hpAt)/60);}
 if(frame-hpAt>=lim){fprintf(stderr,"bt3: auto battle: no damage for %d s of fight: next fight\n",lim/60);return 1;}
 if(frame-mvAt>=lim/4){fprintf(stderr,"bt3: auto battle: nobody moved for %d s (frozen): next fight\n",lim/240);return 1;}
 return 0;}
/* ---------------- Round 97: self-tuning per archetype ---------------- */
typedef struct{int16_t champ[AI_R97_P],cand[AI_R97_P];int32_t sigma,gen,trials,accepts,cn,bn,toggle;int64_t csum,csq,bsum,bsq;}CtR97;
static CtR97 sR97[AI_R97_ARCH];
static int sR97Loaded;
static uint32_t sR97Rng=0x97A1u;
static AiR126Sprt sR126Tn[AI_R97_ARCH];static int sR126TpHave[CT_N],sR126TpArch[CT_N],sR126TpCand[CT_N],sR126TpSc[CT_N],sR126TpOk[CT_N]; /* Round 126: the candidate in pairs */
static void ct_r97_new_cand(int a){ai_r97_mutate(sR97[a].champ,sR97[a].cand,sR97[a].sigma,&sR97Rng);sR97[a].cn=sR97[a].bn=0;sR97[a].csum=sR97[a].csq=sR97[a].bsum=sR97[a].bsq=0;ai_r126_sprt_init(&sR126Tn[a],30,40,40,250,768,-399);}
static void ct_r97_load(void){FILE *f;int a,p;char tag[16];
 if(sR97Loaded)return;sR97Loaded=1;
 for(a=0;a<AI_R97_ARCH;a++){for(p=0;p<AI_R97_P;p++)sR97[a].champ[p]=256;sR97[a].sigma=256;sR97[a].gen=sR97[a].trials=sR97[a].accepts=sR97[a].toggle=0;}
 f=fopen("bt3_cpu_tune.txt","r");
 if(f){int ver=0;if(fscanf(f," BT3_TUNE v%d",&ver)==1&&(ver==1||ver==2)){int np=ver==2?AI_R97_P:6; /* Round 103 */
   while((ai_skip_hash_lines(f),fscanf(f," %15s",tag))==1){int v[AI_R97_P];long long cs,cq,bs,bq;int cn,bn,g,sg,tr,ac; /* Round 106 */
    if(strcmp(tag,"arch")!=0||fscanf(f,"%d",&a)!=1||a<0||a>=AI_R97_ARCH)break;
    if(fscanf(f," gen %d sigma %d trials %d accepts %d",&g,&sg,&tr,&ac)!=4)break;
    sR97[a].gen=g;sR97[a].sigma=sg<128?128:sg>1024?1024:sg;sR97[a].trials=tr;sR97[a].accepts=ac;
    {char t2[16];int ok=fscanf(f," %15s",t2)==1&&!strcmp(t2,"champ");for(p=0;p<np&&ok;p++)ok=fscanf(f,"%d",&v[p])==1;if(!ok)break;for(p=np;p<AI_R97_P;p++)v[p]=256;}
    for(p=0;p<AI_R97_P;p++)sR97[a].champ[p]=ai_r97_clamp(p,v[p]);
    {char t2[16];int ok=fscanf(f," %15s",t2)==1&&!strcmp(t2,"cand");for(p=0;p<np&&ok;p++)ok=fscanf(f,"%d",&v[p])==1;if(!ok)break;for(p=np;p<AI_R97_P;p++)v[p]=256;}
    for(p=0;p<AI_R97_P;p++)sR97[a].cand[p]=ai_r97_clamp(p,v[p]);
    if(fscanf(f," stats %d %lld %lld %d %lld %lld",&cn,&cs,&cq,&bn,&bs,&bq)!=6)break;
    sR97[a].cn=cn;sR97[a].csum=cs;sR97[a].csq=cq;sR97[a].bn=bn;sR97[a].bsum=bs;sR97[a].bsq=bq;}}
  fclose(f);}
 for(a=0;a<AI_R97_ARCH;a++){int same=1;for(p=0;p<AI_R97_P;p++)if(sR97[a].cand[p]!=sR97[a].champ[p]||sR97[a].cand[p]==0)same=0;
  {int zero=1,nd=0;for(p=0;p<AI_R97_P;p++){if(sR97[a].cand[p])zero=0;if(sR97[a].cand[p]!=sR97[a].champ[p])nd++;}if(zero||same||nd>3)ct_r97_new_cand(a);}} /* Round 126: a candidate of before, with more than 3 changes, is drawn again */
 sR97Rng^=(uint32_t)ct_now()*2654435761u^(uint32_t)(sR97[0].gen*7919+sR97[1].gen*104729+sR97[2].cn*31+sR97[3].bn);}
static void ct_r97_save(void){FILE *f=fopen("bt3_cpu_tune.txt.tmp","w");int a,p;
 if(!f)return;fprintf(f,"BT3_TUNE v2\n# Round 97/103: per archetype (0 rushdown, 1 balanced, 2 zoner, 3 giant): route odds, guard-grab wait, chase window, re-close, ki volley, approach dash, punish odds, punish dash reach, rush read odds, Blast 2 finish odds (Q8, 256 = as written)\n");
 for(a=0;a<AI_R97_ARCH;a++){fprintf(f,"arch %d gen %d sigma %d trials %d accepts %d\n champ",a,sR97[a].gen,sR97[a].sigma,sR97[a].trials,sR97[a].accepts);
  for(p=0;p<AI_R97_P;p++)fprintf(f," %d",sR97[a].champ[p]);fprintf(f,"\n cand");for(p=0;p<AI_R97_P;p++)fprintf(f," %d",sR97[a].cand[p]);
  fprintf(f,"\n stats %d %lld %lld %d %lld %lld\n",sR97[a].cn,(long long)sR97[a].csum,(long long)sR97[a].csq,sR97[a].bn,(long long)sR97[a].bsum,(long long)sR97[a].bsq);}
 if(fclose(f)==0){remove("bt3_cpu_tune.txt");rename("bt3_cpu_tune.txt.tmp","bt3_cpu_tune.txt");}}
static int ct_r97_tuning(void){extern int Port_AutoBattleRunning(void);return Port_Setting("cpu_autotune",1)&&Port_AutoBattleRunning()&&!Port_NetActive()&&!BattleReplay_IsActive();}
static void ct_r97_assign(int i){int a,p;CtBrain *s;
 if(i<0||i>=CT_N)return;sR97Set[i]=0;
 if(!Port_Setting("cpu_tuned_params",1)||Port_NetActive()||BattleReplay_IsActive()||Port_TargetHuman(i))return;
 ct_r97_load();s=&sCtB[i];
 a=Port_ActorIsGiant(i)?3:(s->trait&CT_TR_ZONER)?2:(s->trait&CT_TR_RELENTLESS)?0:1;
 sR97Arch[i]=a;sR97Cand[i]=0;
 if(ct_r97_tuning()&&Port_Setting("cpu_tuner",0)&&!ct_r126_testing()){extern int Port_AutoBattlePairPhase(void);int ph=ct_pair_phase(); /* Round 126: the repeat of the pair, the other way round */
  if(ph==2&&sR126TpHave[i]&&sR126TpArch[i]==a)sR97Cand[i]=!sR126TpCand[i];else{sR97[a].toggle^=1;sR97Cand[i]=sR97[a].toggle;if(ph==2)sR126TpHave[i]=0;}
  if(ph==1){sR126TpHave[i]=1;sR126TpArch[i]=a;sR126TpCand[i]=sR97Cand[i];sR126TpOk[i]=0;}else if(ph!=2)sR126TpHave[i]=0;}
 for(p=0;p<AI_R97_P;p++)sR97Act[i][p]=sR97Cand[i]?sR97[a].cand[p]:sR97[a].champ[p];
 sR97Set[i]=1;}
static void ct_r97_finish(void){extern int Port_AutoBattlePairPhase(void);int i,a,any=0,ph=ct_pair_phase(),pn[AI_R97_ARCH];long long pd[AI_R97_ARCH];
 for(a=0;a<AI_R97_ARCH;a++){pn[a]=0;pd[a]=0;}
 if(!ct_r97_tuning()||!Port_Setting("cpu_tuner",0)||ct_r126_testing())return; /* Round 129: parked, 7 candidates and none better */
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){CtBrain *s=&sCtB[i];BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int tk,sc,v;
  if(!sR97Set[i]||!s->r28At||!g)continue;
  tk=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2];sc=ai_r97_score(s->stDealt,tk,g->health>0);a=sR97Arch[i];
  {int j,m=0;long long own=Port_ActorEffectivePower(i),sum=0; /* Round 100: luck of the draw out */
   for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++)if(j!=i){long long p=Port_ActorEffectivePower(j);if(p>0){sum+=p;m++;}}
   if(m){sc-=ai_r100_power_adj(own,sum/m);if(sc<0)sc=0;if(sc>1000)sc=1000;}}
  if(sR97Cand[i]){sR97[a].cn++;sR97[a].csum+=sc;sR97[a].csq+=(long long)sc*sc;}else{sR97[a].bn++;sR97[a].bsum+=sc;sR97[a].bsq+=(long long)sc*sc;}
  any=1;sR97Set[i]=0;
  if(ph==1&&sR126TpHave[i]){sR126TpSc[i]=sc;sR126TpOk[i]=1;}
  else if(ph==2&&sR126TpHave[i]&&sR126TpOk[i]){pd[a]+=sR97Cand[i]?sc-sR126TpSc[i]:sR126TpSc[i]-sc;pn[a]++;sR126TpHave[i]=0;}
  if(ph)continue; /* Round 126: in pairs the verdict comes from the pairs, below */
  v=ai_r97_decide(sR97[a].cn,sR97[a].csum,sR97[a].csq,sR97[a].bn,sR97[a].bsum,sR97[a].bsq,40,160); /* Round 100: 40 a side */
  if(v){int p;sR97[a].trials++;
   if(v>0){sR97[a].accepts++;sR97[a].gen++;for(p=0;p<AI_R97_P;p++)sR97[a].champ[p]=sR97[a].cand[p];}
   fprintf(stderr,"bt3: cpu tune: archetype %d candidate %s after %d fights (mean %lld vs %lld): %d %d %d %d %d %d, generation %d\n",a,v>0?"TAKES OVER":"dropped",sR97[a].cn,
           (long long)(sR97[a].csum/(sR97[a].cn?sR97[a].cn:1)),(long long)(sR97[a].bsum/(sR97[a].bn?sR97[a].bn:1)),
           sR97[a].champ[0],sR97[a].champ[1],sR97[a].champ[2],sR97[a].champ[3],sR97[a].champ[4],sR97[a].champ[5],sR97[a].gen);
   if(sR97[a].trials>=5){sR97[a].sigma=ai_r97_sigma(sR97[a].sigma,sR97[a].trials,sR97[a].accepts);sR97[a].trials=sR97[a].accepts=0;}
   ct_r97_new_cand(a);}}
 for(a=0;a<AI_R97_ARCH;a++)if(pn[a]){int v,p;ai_r126_sprt_add(&sR126Tn[a],(int)(pd[a]/pn[a]));v=(int)ai_r126_sprt_verdict(&sR126Tn[a]);if(!v)continue;
  sR97[a].trials++;if(v==1){sR97[a].accepts++;sR97[a].gen++;for(p=0;p<AI_R97_P;p++)sR97[a].champ[p]=sR97[a].cand[p];}
  fprintf(stderr,"bt3: cpu tune: archetype %d candidate %s after %d pairs (mean %lld per mille), generation %d\n",a,v==1?"TAKES OVER":"dropped",sR126Tn[a].n,sR126Tn[a].sum_d/sR126Tn[a].n,sR97[a].gen);
  if(sR97[a].trials>=5){sR97[a].sigma=ai_r97_sigma(sR97[a].sigma,sR97[a].trials,sR97[a].accepts);sR97[a].trials=sR97[a].accepts=0;}
  ct_r97_new_cand(a);}
 if(any)ct_r97_save();}
/* ---------------- Round 101: the tactics' A/B test and their tally ---------------- */
typedef struct{int onN,offN,disabled,pN;long long onS,onQ,offS,offQ,pS,pQ;}CtR101Gate;
static int sR103PairOn[CT_N],sR103PairHave[CT_N],sR103PairSc[CT_N],sR103PairScOk[CT_N],sR103PairArch[CT_N];
static CtR101Gate sR101G[AI_R97_ARCH];
static long long sR101Tot[5][4]; /* per tactic: tries, hits, dealt, taken (per mille), over all runs */
static int sR101Loaded,sR101Toggle[AI_R97_ARCH];
static void ct_r101_load(void){FILE *f;int a,k;
 if(sR101Loaded)return;sR101Loaded=1;f=fopen("bt3_cpu_r101.txt","r");if(!f)return;
 {int ver=0;if(fscanf(f," BT3_R101 v%d",&ver)==1&&ver==1){ai_skip_hash_lines(f); /* Round 106 */
  for(a=0;a<AI_R97_ARCH;a++){int aa;CtR101Gate *G=&sR101G[a];if(fscanf(f," arch %d on %d %lld %lld off %d %lld %lld disabled %d",&aa,&G->onN,&G->onS,&G->onQ,&G->offN,&G->offS,&G->offQ,&G->disabled)!=8)break;}
  for(k=0;k<5;k++){int kk;if(fscanf(f," tactic %d %lld %lld %lld %lld",&kk,&sR101Tot[k][0],&sR101Tot[k][1],&sR101Tot[k][2],&sR101Tot[k][3])!=5)break;}
  {char t3[16];int aa,pn;long long ps,pq;while(fscanf(f," %15s %d %d %lld %lld",t3,&aa,&pn,&ps,&pq)==5)if(!strcmp(t3,"paired")&&aa>=0&&aa<AI_R97_ARCH){sR101G[aa].pN=pn;sR101G[aa].pS=ps;sR101G[aa].pQ=pq;}}}}
 fclose(f);
 f=fopen("bt3_cpu_r101_chars.txt","r"); /* Round 102 */
 if(f){int ver=0,ch,kk,v[4];if(fscanf(f," BT3_R101C v%d",&ver)==1&&ver==1&&(ai_skip_hash_lines(f),1))
  while(fscanf(f," %d %d %d %d %d %d",&ch,&kk,&v[0],&v[1],&v[2],&v[3])==6)if(ch>=0&&ch<CT_R102_CH&&kk>=0&&kk<5){int q;for(q=0;q<4;q++)sR102Tal[ch][kk][q]=v[q];}
  fclose(f);}}
static void ct_r101_save(void){FILE *f=fopen("bt3_cpu_r101.txt.tmp","w");int a,k;
 if(!f)return;fprintf(f,"BT3_R101 v1\n# Round 101: tactics A/B per archetype (fights, score sum, sum of squares) and per tactic (A punish, B rush read, C extension): tries hits dealt taken\n");
 for(a=0;a<AI_R97_ARCH;a++){CtR101Gate *G=&sR101G[a];fprintf(f,"arch %d on %d %lld %lld off %d %lld %lld disabled %d\n",a,G->onN,G->onS,G->onQ,G->offN,G->offS,G->offQ,G->disabled);}
 for(k=0;k<5;k++)fprintf(f,"tactic %d %lld %lld %lld %lld\n",k,sR101Tot[k][0],sR101Tot[k][1],sR101Tot[k][2],sR101Tot[k][3]);
 for(a=0;a<AI_R97_ARCH;a++)fprintf(f,"paired %d %d %lld %lld\n",a,sR101G[a].pN,sR101G[a].pS,sR101G[a].pQ); /* Round 103 */
 if(fclose(f)==0){remove("bt3_cpu_r101.txt");rename("bt3_cpu_r101.txt.tmp","bt3_cpu_r101.txt");}
 f=fopen("bt3_cpu_r101_chars.txt.tmp","w"); /* Round 102: per fighter and tactic (3 back in 1 v 1, 4 rush Blast 2 prediction) */
 if(f){int ch;fprintf(f,"BT3_R101C v1\n# chara tactic tries landed dealt taken (per mille)\n");
  for(ch=0;ch<CT_R102_CH;ch++)for(k=0;k<5;k++)if(sR102Tal[ch][k][0])fprintf(f,"%d %d %d %d %d %d\n",ch,k,sR102Tal[ch][k][0],sR102Tal[ch][k][1],sR102Tal[ch][k][2],sR102Tal[ch][k][3]);
  if(fclose(f)==0){remove("bt3_cpu_r101_chars.txt");rename("bt3_cpu_r101_chars.txt.tmp","bt3_cpu_r101_chars.txt");}}}
static void ct_r101_assign(int i){int a,k;CtBrain *s;
 if(i<0||i>=CT_N)return;sR101On[i]=sR101Ab[i]=0;sR101TrAt[i]=0;sR101Whiff[i]=sR101TechHp[i]=sR101BandAt[i]=0;sR101Cd[i]=0;
 for(k=0;k<5;k++)sR101Tries[i][k]=sR101Hits[i][k]=0;sR102GuardAt[i]=0;
 if(!Port_Setting("cpu_r101_use",0)||Port_NetActive()||BattleReplay_IsActive()||Port_TargetHuman(i))return;
 ct_r101_load();s=&sCtB[i];a=Port_ActorIsGiant(i)?3:(s->trait&CT_TR_ZONER)?2:(s->trait&CT_TR_RELENTLESS)?0:1;sR101Arch[i]=a;
 if(ct_r97_tuning()&&!ct_r126_testing()&&sR101G[a].pN<200){extern int Port_AutoBattlePairPhase(void);int ph=ct_pair_phase(); /* Round 126: settled after 200 pairs (1.600 said no difference), and one test at a time */
  if(ph==2&&sR103PairHave[i]&&sR103PairArch[i]==a)sR101On[i]=!sR103PairOn[i]; /* Round 103: the repeat, switched the other way */
  else{sR101Toggle[a]^=1;sR101On[i]=sR101Toggle[a];}
  sR101Ab[i]=1;
  if(ph==1){sR103PairOn[i]=sR101On[i];sR103PairHave[i]=1;sR103PairArch[i]=a;sR103PairScOk[i]=0;}else if(ph!=2)sR103PairHave[i]=0;}
 else sR101On[i]=!sR101G[a].disabled;}
static void ct_r101_begin(int i,int k){int tk;
 if(i<0||i>=CT_N||k<0||k>4)return;sR101Tries[i][k]++;if(sR101TrAt[i])return;sR101TrChara[i]=ct_r102_chara(i);
 tk=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2];sR101TrAt[i]=ct_now()?ct_now():1;sR101TrK[i]=k;sR101TrDealt[i]=sCtB[i].stDealt;sR101TrTaken[i]=tk;}
static void ct_r101_track(void){int i,now=ct_now();
 for(i=0;i<CT_N;i++)if(sR101TrAt[i]&&now-sR101TrAt[i]>=90){int k=sR101TrK[i],dl=sCtB[i].stDealt-sR101TrDealt[i],tk=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2]-sR101TrTaken[i];
  sR101TrAt[i]=0;if(ai_r101_try_hit(k,dl,tk))sR101Hits[i][k]++;
  sR101Tot[k][0]++;sR101Tot[k][1]+=ai_r101_try_hit(k,dl,tk);sR101Tot[k][2]+=dl;sR101Tot[k][3]+=tk;
  {int ch=sR101TrChara[i];if(ch>=0&&ch<CT_R102_CH&&sR102Tal[ch][k][0]<1000000){int *t=sR102Tal[ch][k],was=ai_r102_char_off(t[0],t[1],t[2],t[3]);
   t[0]++;t[1]+=ai_r101_try_hit(k,dl,tk);t[2]+=dl;t[3]+=tk;
   if(!was&&ai_r102_char_off(t[0],t[1],t[2],t[3]))fprintf(stderr,"bt3: cpu r102: tactic %d switched off for %s (%d tries, %d landed): it costs him more than it gives\n",k,Port_CharaName(ch)?Port_CharaName(ch):"?",t[0],t[1]);}}}}
static void ct_r101_finish(void){int i,any=0;
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){int t=sR101Tries[i][0]+sR101Tries[i][1]+sR101Tries[i][2];
  t+=sR101Tries[i][3]+sR101Tries[i][4];
  if(t)fprintf(stderr,"bt3: cpu r101: actor%d tactics: punish %d/%d, rush read %d/%d, extension %d/%d, back %d/%d, rush aim %d/%d (landed/tried)\n",i,sR101Hits[i][0],sR101Tries[i][0],sR101Hits[i][1],sR101Tries[i][1],sR101Hits[i][2],sR101Tries[i][2],sR101Hits[i][3],sR101Tries[i][3],sR101Hits[i][4],sR101Tries[i][4]);
  if(t)any=1;}
 if(!sR28Quit&&ct_r97_tuning())for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){CtBrain *s=&sCtB[i];BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int tk,sc,a,j,m=0,was;long long own,sum=0;CtR101Gate *G;
  if(!sR101Ab[i]||!s->r28At||!g)continue;
  tk=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2];sc=ai_r97_score(s->stDealt,tk,g->health>0);
  own=Port_ActorEffectivePower(i);for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++)if(j!=i){long long p=Port_ActorEffectivePower(j);if(p>0){sum+=p;m++;}}
  if(m){sc-=ai_r100_power_adj(own,sum/m);if(sc<0)sc=0;if(sc>1000)sc=1000;}
  a=sR101Arch[i];G=&sR101G[a];sR101Ab[i]=0;any=1;
  if(sR101On[i]){G->onN++;G->onS+=sc;G->onQ+=(long long)sc*sc;}else{G->offN++;G->offS+=sc;G->offQ+=(long long)sc*sc;}
  {extern int Port_AutoBattlePairPhase(void);int ph=ct_pair_phase(); /* Round 103: paired differences */
   if(ph==1&&sR103PairHave[i]){sR103PairSc[i]=sc;sR103PairScOk[i]=1;}
   else if(ph==2&&sR103PairHave[i]&&sR103PairScOk[i]&&sR103PairArch[i]==a){long long df=sR101On[i]?sc-sR103PairSc[i]:sR103PairSc[i]-sc;G->pN++;G->pS+=df;G->pQ+=df*df;sR103PairHave[i]=sR103PairScOk[i]=0;}}
  was=G->disabled;
  if(G->pN>=30)G->disabled=ai_r103_paired(G->pN,G->pS,G->pQ,30)<0; /* the paired test once it has 30 pairs */
  else G->disabled=ai_r97_decide(G->offN,G->offS,G->offQ,G->onN,G->onS,G->onQ,60,1<<30)==1; /* off better by 2 SE */
  if(was!=G->disabled)fprintf(stderr,"bt3: cpu r101: archetype %d tactics %s (on %lld over %d fights, off %lld over %d)\n",a,G->disabled?"SWITCHED OFF: they do worse":"back on",
     G->onN?G->onS/G->onN:0,G->onN,G->offN?G->offS/G->offN:0,G->offN);}
 if(any)ct_r101_save();}
#include "mod_r126_ab.inc" /* Round 126 */
static int ct_r98_human(int i);
#include "mod_r129_learn.inc" /* Round 129 */
#include "mod_r133_tactics.inc" /* Round 133 */
/* ---------------- Round 98: the player's habits ---------------- */
static int ct_r98_human(int i){extern int Port_ActorHumanDriven(int);extern int Port_AutoBattleRunning(void);
 if(i<0||i>=BtlChar_GetCount()||Port_AutoBattleRunning())return 0;return Port_TargetHuman(i)||Port_ActorHumanDriven(i);}
static void ct_r98_load(int slot){FILE *f;char tag[16];int sl;
 if(slot<0||slot>=4||sR98[slot].loaded)return;sR98[slot].loaded=1;
 f=fopen("bt3_player_profile.txt","r");if(!f)return;
 {int ver=0;if(fscanf(f," BT3_PLAYER v%d",&ver)==1&&ver==1&&(ai_skip_hash_lines(f),1))
  while(fscanf(f," %15s %d",tag,&sl)==2&&!strcmp(tag,"slot")){unsigned v[13];int q;
   if(fscanf(f,"%u %u %u %u %u %u %u %u %u %u %u %u %u",&v[0],&v[1],&v[2],&v[3],&v[4],&v[5],&v[6],&v[7],&v[8],&v[9],&v[10],&v[11],&v[12])!=13)break;
   if(sl==slot){for(q=0;q<AI_R98_PB;q++)sR98[slot].pb[q]=(uint16_t)(v[q]>65000u?65000u:v[q]);sR98[slot].vanU=(uint16_t)v[5];sR98[slot].vanO=(uint16_t)v[6];
    for(q=0;q<6;q++)sR98[slot].b2d[q]=(uint16_t)v[7+q];}}}
 fclose(f);}
static void ct_r98_save(void){FILE *f;int sl,q,any=0;
 for(sl=0;sl<4;sl++)if(sR98[sl].events)any=1;if(!any)return;
 f=fopen("bt3_player_profile.txt.tmp","w");if(!f)return;
 fprintf(f,"BT3_PLAYER v1\n# Round 98: by seat: after a guard (strikes back, grabs, keeps guarding, steps away, technique), vanish used/chances, Blast 2 by distance (6 bands)\n");
 for(sl=0;sl<4;sl++){fprintf(f,"slot %d",sl);for(q=0;q<AI_R98_PB;q++)fprintf(f," %u",sR98[sl].pb[q]);fprintf(f," %u %u",sR98[sl].vanU,sR98[sl].vanO);
  for(q=0;q<6;q++)fprintf(f," %u",sR98[sl].b2d[q]);fprintf(f,"\n");sR98[sl].events=0;}
 if(fclose(f)==0){remove("bt3_player_profile.txt");rename("bt3_player_profile.txt.tmp","bt3_player_profile.txt");}}
/* Each tick: what every person's fighter does, as anyone watching the screen would see it. */
static void ct_r98_watch(void){int i,n=BtlChar_GetCount(),now=ct_now();
 if(!Port_Setting("cpu_learn_player",1)||Port_NetActive()||BattleReplay_IsActive())return;
 for(i=0;i<n&&i<4;i++){BtlActJChr *c;int act,prev;CtR98 *h=&sR98[i];
  if(!ct_r98_human(i)){sR98Prev[i]=-1;continue;}
  c=BtlChar_Get(i);if(!c)continue;ct_r98_load(i);
  act=BtlAct_GetCurrent(c);prev=sR98Prev[i];sR98Prev[i]=act;
  if(ct_is_guard_act((uint16_t)act)){if(!sR98GuardAt[i])sR98GuardAt[i]=now?now:1;
   else if(sR98GuardAt[i]>0&&now-sR98GuardAt[i]>=45){ai_r98_bump(h->pb,AI_R98_PB,2);h->events++;sR98GuardAt[i]=-1;}} /* (-1: counted) */
  if(prev<0||act==prev)continue;
  ct_l129_human(i,c,prev,act); /* Round 129 */
  if(ct_is_guard_act((uint16_t)prev)&&!ct_is_guard_act((uint16_t)act)){int k=-1;
   if(ct_melee_act(act)||act==0x44)k=0;else if(act==0xB5)k=1;else if(act==0x34||(act>=0x1B&&act<=0x1D))k=3;else if(BtlAct_IsTechniqueId(act))k=4;
   if(k>=0&&sR98GuardAt[i]>=0){ai_r98_bump(h->pb,AI_R98_PB,k);h->events++;}sR98GuardAt[i]=0;}
  else if(!ct_is_guard_act((uint16_t)act))sR98GuardAt[i]=0;
  if(act>=0x20&&act<=0x24&&!(prev>=0x20&&prev<=0x24)){ai_r98_ratio(&h->vanU,&h->vanO,1);h->events++;}
  else if(ct_in_hitstun(act)&&!ct_in_hitstun(prev)){ai_r98_ratio(&h->vanU,&h->vanO,0);h->events++;}
  if(BtlAct_IsTechniqueId(act)&&!BtlAct_IsTechniqueId(prev)){int t=Port_CamTarget(i);float *p1,*p2;
   if(t>=0&&t<n&&t!=i){p1=(float*)BtlChar_GetPos(c);p2=(float*)BtlChar_GetPos(BtlChar_Get(t));
    if(p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];int d=(int)ct_sqrtf(dx*dx+dy*dy+dz*dz);
     ai_r98_bump(h->b2d,6,d<=6?0:d<=12?1:d<=20?2:d<=35?3:d<=60?4:5);h->events++;}}}}}
/* Round 143 (log: 28 to 50 ms in one frame at the end of every fight): the reports and the files of what was learnt go
   out one a frame. Left half way, the rest goes out at once; the auto battles, which close the fight soon, do it all
   together as before. Setting cpu_end_spread (1). */
static void ct_r143_step(int k){int live=!Port_NetActive()&&!BattleReplay_IsActive();unsigned long long t0=Port_NowNs?Port_NowNs():0;
 switch(k){
 case 0:ct_r110_end();break;
 case 1:sR143Rep=!sR111Reported;ct_r111_report();break;
 case 2:if(sR143Rep)ct_r113_summary();break;
 case 3:if(sR143Rep&&live)ct_r117_report();break;
 case 4:if(!sR28Quit)ct_r97_finish();break; /* Round 97 (a fight left half way does not count) */
 case 5:ct_r101_finish();break; /* Round 101 */
 case 6:ct_r126_finish(sR28Quit);break; /* Round 126 */
 case 7:ct_l129_finish(sR28Quit);break; /* Round 129 */
 case 8:ct_r133_finish(sR28Quit);break; /* Round 133 */
 case 9:ct_r98_save();break; /* Round 98 */
 default:break;}
 if(Port_NowNs&&Port_Setting("cpu_end_times",0))fprintf(stderr,"bt3: cpu end: step %d took %d us\n",k,(int)((unsigned)(Port_NowNs()-t0)/1000u));}
static void ct_r143_flush(void){while(sR143End<10)ct_r143_step(sR143End++);}
static void ct_r143_end(void){extern int Port_AutoBattleRunning(void);
 if(sR28Reported)return;
 if(Port_AutoBattleRunning()||!Port_Setting("cpu_end_spread",1))ct_r143_flush();
 if(sR143End<10){ct_r143_step(sR143End++);return;}
 ct_r28_report();}
/* End-of-fight report (28j): what each CPU did, from the counters kept all fight. */
static void ct_r208_report(void);
static void ct_r28_report(void){int i,any=0;ct_r208_report();ct_x_report();ct_tm_report();{extern void Port_MovesLog(void) __attribute__((weak));extern char *getenv(const char *);if(Port_MovesLog&&getenv("BT3_MOVES_LOG"))Port_MovesLog();}extern void Port_HitchFightReport(void) __attribute__((weak));
 if(sR28Reported)return;sR28Reported=1;if(Port_HitchFightReport)Port_HitchFightReport(); /* Round 29b */
 if(sR143End<4)sR143End=4; /* left half way: as before, only what was learnt */
 ct_r143_flush();ct_r168_report();
 for(i=0;i<CT_N;i++){CtBrain *s=&sCtB[i];int k,cbT=0,cbO=0;const char *nm;
  if(!s->r28At||(!sR28Quit&&i>=BtlChar_GetCount())){s->r28At=0;continue;} /* round 35: no fighter of an earlier fight (round 37: a fight left half way is reported from its own counters) */
  for(k=0;k<8;k++){cbT+=s->cbTry[k];cbO+=s->cbOk[k];}
  if(!any++)fprintf(stderr,sR28Quit?"bt3: cpu report: ---- end of fight (Round 28, left half way) ----\n":"bt3: cpu report: ---- end of fight (Round 28) ----\n");
  if(sR28Quit&&i<64)fprintf(stderr,"bt3: cpu report: actor%d health left %d%% (last seen)\n",i,sR28Pct[i]);
  nm=Port_CharaName(s->stLastChara);
  /* Round 34: the blow that ends a fighter comes after its last watch: counted here, with the health left */
  {BtlActJChr *rc=!sR28Quit&&i<BtlChar_GetCount()?BtlChar_Get(i):0;BtlActJGauge *rg=rc?BtlMember_GetActiveGauge(rc):0;int rmax=rg?ct_read(rg,4):0;
   if(rg&&rmax>0){if(s->stLastHp>rg->health)s->stTaken+=(int)((long long)(s->stLastHp-rg->health)*1000/rmax);s->stLastHp=rg->health;
    fprintf(stderr,"bt3: cpu report: actor%d health left %d%%\n",i,(int)((long long)(rg->health>0?rg->health:0)*100/rmax));}}
  fprintf(stderr,"bt3: cpu report: actor%d %s [%s, band %d] dealt ~%d.%d%% taken %d.%d%% | combos %d/%d | Blast 2 slot1 %d/%d slot2 %d/%d | Ultimate %d/%d | Blast 1 slot1 %d slot2 %d | ki volleys %d | reads %d (low ki %d) | cornered %d | forms %d | retargets %d | waited %d | ki recharged %d cut %d | step-ins %d | siege %d awakens %d exits %d | tank-skips %d | gap-evades %d clean %d | learn-skips %d | armour-respect %d | step-downs %d\n",
   i,nm?nm:"?",ct_profile_name(s->trait),s->stBand,s->stDealt/10,s->stDealt%10,s->stTaken/10,s->stTaken%10,cbO,cbT,s->supOk[2],s->supTry[2],s->supOk[1],s->supTry[1],s->supOk[0],s->supTry[0],
   s->b1Use[0],s->b1Use[1],s->stVol,s->stReads,s->stLowKi,s->stCorner,s->stForms,s->stRetarget,s->stTok,s->stKiOk,s->stKiCut,s->stEngage,s->stSiege,s->stAwake,s->stExit,s->stTank,s->stGapEv,s->stEvClean,s->stLearnSkip,s->stRespect,sCpuTactics[i].stepDowns);
  fprintf(stderr,"bt3: cpu report: actor%d damage by source: melee %d.%d%% ki %d.%d%% supers %d.%d%% | r80 range-skip %d guard-seen %d grab-try %d | r80c habit-rec %d habit-hit %d guard-any %d\n",i,sCtDmgK[i][0]/10,sCtDmgK[i][0]%10,sCtDmgK[i][1]/10,sCtDmgK[i][1]%10,sCtDmgK[i][2]/10,sCtDmgK[i][2]%10,sR80RangeSkip[i],sR80GuardSeen[i],sR80GrabTry[i],sR80cHabitRec[i],sR80cHabitHit[i],sR80cGuardAny[i]);
  {int net=sCtDmgK[i][0]-sCtTakenK[i][0],an=net<0?-net:net; /* Round 85 */
   {extern int Port_ActorBrolyFuryPeak(int),Port_ActorBrolyFury(int);int bp=Port_ActorBrolyFuryPeak(i);
    if(bp>0)fprintf(stderr,"bt3: cpu report: actor%d broly fury peak %d end %d (power +%d%%)\n",i,bp,Port_ActorBrolyFury(i),bp);} /* Round 90 */
   fprintf(stderr,"bt3: cpu report: actor%d damage taken by source: melee %d.%d%% ki %d.%d%% supers %d.%d%% | r85 melee net %s%d.%d%%\n",i,sCtTakenK[i][0]/10,sCtTakenK[i][0]%10,sCtTakenK[i][1]/10,sCtTakenK[i][1]%10,sCtTakenK[i][2]/10,sCtTakenK[i][2]%10,net<0?"-":"+",an/10,an%10);}}
 {int gtot=0,q;for(q=0;q<CT_N;q++)gtot+=sR80cGuardAny[q];
  if(any&&gtot==0){int b1=-1,b2=-1,b3=-1;for(q=0;q<32;q++){if(sR80cNear[q].cnt<=0)continue;
    if(b1<0||sR80cNear[q].cnt>sR80cNear[b1].cnt){b3=b2;b2=b1;b1=q;}
    else if(b2<0||sR80cNear[q].cnt>sR80cNear[b2].cnt){b3=b2;b2=q;}
    else if(b3<0||sR80cNear[q].cnt>sR80cNear[b3].cnt){b3=q;}}
   fprintf(stderr,"bt3: cpu r80c: guard-any=0 top3 opp_act d<=15: 0x%X(%d) 0x%X(%d) 0x%X(%d)\n",
    b1>=0?sR80cNear[b1].act:0,b1>=0?sR80cNear[b1].cnt:0,
    b2>=0?sR80cNear[b2].act:0,b2>=0?sR80cNear[b2].cnt:0,
    b3>=0?sR80cNear[b3].act:0,b3>=0?sR80cNear[b3].cnt:0);}}}
#include "mod_r208_shelter.inc" /* Round 208 */
static void ct_brain_tick(void){
 int i,n=BtlChar_GetCount();
 /* Round 28c (G): a marker at the start, and the report once one team alone stands for 3 s */
 if(n>0&&!sR28Started){extern void Port_HitchFightReset(void) __attribute__((weak));sR28Started=1;ct_r110_fight_start();qt_reset();memset(sCtBig,0,sizeof(sCtBig));memset(sCtHabit,0,sizeof(sCtHabit));memset(sR80RangeSkip,0,sizeof(sR80RangeSkip));memset(sR80GuardSeen,0,sizeof(sR80GuardSeen));memset(sR80GrabTry,0,sizeof(sR80GrabTry));memset(sR80SupDmg0,0,sizeof(sR80SupDmg0));memset(sR80SupAct,0,sizeof(sR80SupAct));memset(sR80HabitCd,0,sizeof(sR80HabitCd));memset(sR80cHabitRec,0,sizeof(sR80cHabitRec));memset(sR80cHabitHit,0,sizeof(sR80cHabitHit));memset(sR80cGuardAny,0,sizeof(sR80cGuardAny));memset(sR80cNear,0,sizeof(sR80cNear));fprintf(stderr,"bt3: cpu fight: start (%d fighters)\n",n);if(Port_HitchFightReset)Port_HitchFightReset();}
 if(n>1&&!sR28Reported){int t,teams=0,seen[CT_N],j;
  for(t=0;t<n&&t<CT_N;t++){BtlActJChr *x=BtlChar_Get(t);BtlActJGauge *xg=x?BtlMember_GetActiveGauge(x):0;int tm;
   if(!x||BtlChar_IsDead(x)||!xg||xg->health<=0)continue;tm=Port_Team(t);
   for(j=0;j<teams;j++)if(seen[j]==tm)break;if(j==teams&&teams<CT_N)seen[teams++]=tm;}
  if(teams<=1){if(++sR28EndTicks>=90||sR143End)ct_r143_end();}else sR28EndTicks=0;}
 ct_fm_track(); /* Round 27am */
 ct_r168_tick(); /* Round 168 */
 ct_l129_track(); /* Round 129 */
 ct_r133_track(); /* Round 133 */
 ct_r29_siege_all(); /* Round 29 */
 for(i=0;i<n&&i<CT_N;i++){
  BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g;BtlActJMember *m;CtBrain *s=&sCtB[i];
  if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){s->sensed=0;s->reactKind=0;continue;}
  g=BtlMember_GetActiveGauge(c);m=BtlMember_GetActive(c);
  if(!g||!m||g->health<=0){s->sensed=0;s->reactKind=0;continue;}
  sR167Who=i;ct_personality(i,m->chara);
  if(!Port_TargetHuman(i))ct_lrn_seed(i,m->chara); /* Round 42 */
  ct_sense(i,c,g);
  ct_r110_tick(i,c,g,m); /* Round 110 */
  ct_r126_tick(i,c); /* Round 126 */
  ct_l129_watch(i,c);ct_l129_forgive(c,g); /* Round 129 */
  ct_r28_watch(i,c,g,m); /* Round 28 */
  ct_r143_watch(i,c); /* Round 143 */
  if(ct_r168_def(i))ct_r168_decide(i,c); /* Round 168 */
  if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)){if(!(s->reactKind==2&&ct_r168_def(i)))s->reactKind=0;continue;}
  if(!s->sensed)continue;
  {static int on[CT_N],at[CT_N];int a=BtlAct_GetCurrent(c),v=gPortTarget[i]; /* bc_trace: the leap, tick by tick */
   if(sBodyGo[i]>ct_now()&&!on[i]&&Port_Setting("bc_trace",0)){on[i]=70;at[i]=0;fprintf(stderr,"bt3: bc leap: actor%d",i);}
   if(on[i]>0&&--on[i]%5==0&&v>=0&&v<BtlChar_GetCount()){fprintf(stderr," [%X d%d >%d %X%s]",a,(int)ct_dist_ab(i,v),v,BtlAct_GetCurrent(BtlChar_Get(v)),BtlChar_IsFrozen(BtlChar_Get(v))?"*":"");if(!on[i])fprintf(stderr,"\n");}}
  if(ct_body_hold(i,c))continue; /* Round 201 */
  ct_plan(i,c,g,m);
  if(s->reactKind==2&&ct_r168_def(i))ct_r168_act(i,c,g,m);else /* Round 168 */
  ct_react_detect(i,c,m);
  if(s->reactKind&&!(s->reactKind==2&&ct_r168_def(i))&&ct_due(s->reactDue)){int k=s->reactKind;s->reactKind=0;if(ct_now()-s->reactDue<=30)ct_react_exec(i,c,g,m,k);}
  if(ct_shelter(i,c,g,m))continue; /* Round 208 */
  if(ct_r133_tick(i,c,g,m))continue; /* Round 133: a trick under way, or something just begun */
  ct_char_ai(i,c,g,m);if(sBodyAct[i]==ct_now()+1)continue; /* Round 201 */
  ct_spacing(i,c,g,m);
  ct_super_eval(i);
  ct_maxpower(i,c,g);
  ct_r102_back(i,c,g); /* Round 102 */
  ct_r173_team(i,c,g); /* Round 173 */
  ct_group(i,c,g);
  ct_b1(i,c,m);
  ct_r28_act(i,c,g,m); /* Round 28: break-outs, Blast 2 openings, the whole arsenal */
  ct_economy(i,c,g);
  ct_r41_idle(i,c,g); /* Round 41 */
  ct_smart_tag(i,c,m);
 }
}
#endif

#ifdef PORT
extern int Port_Beta8SizeClass(int,int),BtlChar_FrameMod(int);
static int Port_CpuFormAllowed(BtlActJChr*c,int slot){
 int who=c->player,cid,dest,policy,chance;unsigned seed;char key[48];
 if(Port_NetActive()||BattleReplay_IsActive()||who<0||who>=CT_N||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 1;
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
/* Round 87: how many times each fusion result was picked this session (variety), and the switch (cpu_fuse_variety). */
static int sR87FusePicks[2048];
static int Port_SettingFuseVariety(void){return Port_Setting("cpu_fuse_variety",1)!=0;}
static int Port_CpuTryFusion(BtlActJChr*c){
 extern int Port_FusionPartnerActor(int,int),Port_FusionConsumedActor(int),Port_FormPresentationOwner(void);
 int who=c->player,cid,action,target,k,slot,start,member,partner,ef,et,family,tier,score;BtlActJChr*enemy,*ally;BtlActJGauge*g,*eg;
 {extern s32 Port_ChangeSceneBusy(s32) __attribute__((weak));if(Port_ChangeSceneBusy&&Port_ChangeSceneBusy(who))return 0;}
 if(!Port_CpuTransformOverride(c)||Port_FormPresentationOwner()>=0||Port_ClashActorBusy(who))return 0;
 cid=BtlMember_GetActive(c)->chara;
 if(sCpuTactics[who].age<sCpuFusionEval[who])return 0;sCpuFusionEval[who]=sCpuTactics[who].age+(sFar211[who]?2:10); /* round 211: it asked every ten ticks for a fighter standing free */
 action=BtlAct_GetCurrent(c);if(!BtlChar_IsFree(c)||(action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 for(k=0;k<5;k++){static const int queue[]={0x94c,0x954,0x958,0x95c,0x960};if(ct_read(c,queue[k])!=-1)return 0;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||Port_Team(target)==Port_Team(who))return 0;
 enemy=BtlChar_Get(target);if(!enemy)return 0;g=BtlMember_GetActiveGauge(c);eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(cid,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier||((Port_WorldFinalRank(who)||Port_WorldFinalRank(target))&&PU_AtLeastPercent(ct_battle_power(target,BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume),ct_battle_power(who,cid,BtlMember_GetActive(c)->costume),150)));
 int isEmergency = 0;
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  int maxHp = ct_read(g,4);
  if(maxHp > 0 && (long long)g->health * 100 <= (long long)maxHp * 15) isEmergency = 1;
 }
 /* Round 135 (the tests, BT3_AB_PAIR=2): the pair fuses as soon as it can, with the Blast stock it needs */
 {extern char *getenv(const char *);const char *e=getenv("BT3_AB_PAIR");if(e&&*e=='2'){isEmergency=1;if(ct_read(g,20)<500000&&ct_read(g,24)>=500000)*(int*)((unsigned char*)g+20)=500000;}}
 int severeOutmatch=0;long long fuThreat=0;
 if(Port_DanceCooldown(who)>0||Port_FusionClockActive(who)||Port_DefusionPresenting(who))return 0; /* Round 18 */
 {
  long long ownP=Port_CharaPowerValue(cid,BtlMember_GetActive(c)->costume);
  long long enP=Port_CharaPowerValue(BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume);
  fuThreat=enP;
  int maxHp=ct_read(g,4);
  int below75=(maxHp>0 && (long long)g->health*4 <= (long long)maxHp*3);
  int outmatched=(PU_AtLeastPercent(enP,ownP,130) && (below75 || sCpuTactics[who].age>=180));
  severeOutmatch=(ownP>0&&enP>=ownP*3);
  /* Round 211: a rival ten times stronger: nobody waits to lose a quarter of the health, nor for the perfect moment */
  sFar211[who]=ownP>0&&enP/10>=ownP&&Port_Setting("cpu_forms_r211",1);
  if(sFar211[who]&&sCpuTactics[who].age>=60)outmatched=1;
  if(!isEmergency && score<1 && !outmatched && (long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 }
 /* Round 18: a transformation of its own that reaches the foe comes first; a fusion is the answer when no form is
    enough (or in an emergency). */
 if(!isEmergency&&fuThreat>0&&ct_can_reach_power(c,fuThreat))return 0;
 if(!isEmergency&&Port_Setting("cpu_transform_windows",1)&&!ct_safe_window(who,target)){if(++sCtB[who].fuWait<(sFar211[who]?8:15))return 0;}
 sCtB[who].fuWait=0;
 /* (Round 87: see below, the weighted pick among the matching results) */
 /* Round 18: every recipe is weighed instead of rotating through the slots (which made the first listed fusion,
    usually Gogeta, the habitual pick): the weakest result that still matches the foe, else the strongest; results
    within 15% of each other are a coin flip, so the choice is not scripted. */
 {int cSlot[3],cMem[3],cPart[3],cRes[3],nc=0,best=-1,j;long long cPow[3];
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=severeOutmatch?(2-k):((start+k)%3);
  if(!BtlAct_CanFuse(c,slot,1,0,&member)){
   if(severeOutmatch&&sCpuTactics[who].age>=(sFar211[who]?45:90)&&(sFar211[who]?sCpuTactics[who].age>=sFuse211[who]:sCpuTactics[who].age>=sCpuDesperationStockCd[who])&&BtlAct_CanFuse(c,slot,0,0,&member)){
    int curBlast=ct_read(g,20),maxBlast=ct_read(g,24),add=curBlast+(sFar211[who]?500000:300000); /* round 211: a fusion may cost four stocks: three now and the rest eight seconds later came too late */
    if(add>maxBlast)add=maxBlast;
    if(ct_cheats()&&add>curBlast){*(int*)((unsigned char*)g+20)=add;if(!sFar211[who])sCpuDesperationStockCd[who]=sCpuTactics[who].age+240; /* (round 211: apart, or the fusion cannot pay its first form) */ sFuse211[who]=sCpuTactics[who].age+240;}
   }
   if(!BtlAct_CanFuse(c,slot,1,0,&member))continue;
  }
  partner=Port_FusionPartnerActor(who,member);
  if(partner>=0){
   if(partner>=BtlChar_GetCount()||Port_TargetHuman(partner)||Port_FusionConsumedActor(partner))continue;
   /* Round 18: never a partner whose own fusion clock, defusion reload or dance cooldown is still running (a
      logged crash followed an emergency fusion into a partner that was mid original-body reload). */
   if(partner<12&&(Port_FusionClockActive(partner)||Port_DefusionPresenting(partner)||Port_DanceCooldown(partner)>0))continue;
   ally=BtlChar_Get(partner);if(!ally||BtlMember_GetActiveGauge(ally)->health<=0||BtlChar_IsFrozen(ally)||ChrCam_IsCutActive(ally))continue;
   action=BtlAct_GetCurrent(ally);if((action>=0xEC&&action<=0xF8)||Port_ClashActorBusy(partner))continue;
  }
  {BtlActJMember *sm=BtlMember_GetActive(c),*pm=BtlMember_Get(c,member);int r=BtlParam_GetUnkB4(c,slot);
   if(pm){extern int Port_R135Fusion(int,int,int,int,int,int*);int f135=Port_R135Fusion(sm->chara,sm->costume,pm->chara,pm->costume,BtlParam_GetUnkB1(c,slot),NULL);r=f135>=0?f135:Port_Beta8FusionResult(sm->chara,sm->costume,pm->chara,pm->costume,r);}
   /* Round 25: the same fusion result twice in one match (Gogeta again after the defusion) only in an emergency */
   if(!isEmergency&&sCpuLastFuseRes[who]==r+1&&sCpuLastFuseAge[who]<=sCpuTactics[who].age)continue;
   cSlot[nc]=slot;cMem[nc]=member;cPart[nc]=partner;cRes[nc]=r;cPow[nc]=Port_CharaPowerValue(r,sm->costume);nc++;}
 }
 /* Round 87 (user: "always Gogeta, almost never Vegetto"): every result that matches the foe is a candidate, picked
    by weight; a result already picked this session weighs less (Gogeta 3 times: 25 vs 100 for Vegetto). Powers
    are compared as long long; the weights never depend on their size. */
 if(Port_SettingFuseVariety()){int wsum=0,wj[3],r;
  for(j=0;j<nc;j++){wj[j]=(fuThreat<=0||cPow[j]>=fuThreat)?ai_r87_fuse_weight(sR87FusePicks[cRes[j]&2047]):0;wsum+=wj[j];}
  if(wsum>0){r=ct_rand(who,0xF87u,wsum);for(j=0;j<nc;j++){if(r<wj[j]){best=j;break;}r-=wj[j];}}}
 if(best<0)for(j=0;j<nc;j++){ /* weakest result that matches the foe */
  if(fuThreat>0&&cPow[j]>=fuThreat&&(best<0||cPow[j]<cPow[best]))best=j;}
 if(best<0)for(j=0;j<nc;j++)if(best<0||cPow[j]>cPow[best])best=j; /* none matches: the strongest */
 if(best>=0&&nc>1&&!Port_SettingFuseVariety()){int alt=-1;
  for(j=0;j<nc;j++)if(j!=best&&cPow[j]>0&&cPow[best]>0&&cPow[j]*100>=cPow[best]*85&&cPow[j]*85<=cPow[best]*100&&(fuThreat<=0||(cPow[j]>=fuThreat)==(cPow[best]>=fuThreat)))alt=j;
  if(alt>=0&&ct_chance(who,0xF05u,50))best=alt;}
 if(best>=0&&BtlAct_QueueFusion(c,cSlot[best],cMem[best])){sCpuFusionEval[who]=sCpuTactics[who].age+240;if(sR87FusePicks[cRes[best]&2047]<1000)sR87FusePicks[cRes[best]&2047]++;sCpuLastFuseRes[who]=cRes[best]+1;sCpuLastFuseAge[who]=sCpuTactics[who].age;
  fprintf(stderr,"bt3: cpu fusion: actor%d partner%d slot%d -> %d (power %lld vs %lld, %d options) %s\n",who,cPart[best],cSlot[best],cRes[best],cPow[best],fuThreat,nc,isEmergency?"emergency fusion":"under pressure");return 1;}
 }return 0;
}
#endif

/* Round 27ak: asked by the hit code when an attack is about to land on CPU fighter `def` (kind 0: vanish, 1:
   Z-Counter; +0x10 when the attack comes from behind). Modelled on the AI Advanced mod (Z-Counter 40% / teleport
   65% at max difficulty) but humbler and human: never from behind, never without the ki a counter needs (a classic
   exploit: the very hard CPU countering on an empty gauge), less with low health (the game's own vanish window
   shrinks from 4 to 2 frames under 30%), one read per attack, and 25 ticks between reads. */
int Port_CpuHitDefense(int def,int atk,int kind){
 static const int vp[5]={0,0,10,20,30},zp[5]={0,0,6,12,20};
 BtlActJChr *c;BtlActJGauge *g;BtlActJMember *m;CtBrain *s;int now,pct,band,ki;
 if(def<0||def>=CT_N||def>=BtlChar_GetCount()||(kind&0x10)||!Port_Setting("cpu_expert_counters",1)||!ct_gate())return 0;
 c=BtlChar_Get(def);if(!c||Port_TargetHuman(def)||ct_read(c,0x1278)!=1||atk<0||!Port_IsEnemy(def,atk))return 0;
 g=BtlMember_GetActiveGauge(c);m=BtlMember_GetActive(c);if(!g||!m||g->health<=0)return 0;
 s=&sCtB[def];now=ct_now();
 if(Port_Setting("cpu_tank_mode",1)&&ct_r29_armor(atk,def)>=2){s->stTank++;return 0;} /* Round 29: tanks the hit, keeps the ki */
 if(!(kind&1)&&s->sgOn&&s->sgVanish&&Port_Setting("siege_enabled",1)){s->sgVanish=0;s->counterAt[0]=now?now:1; /* Round 29: one free frontal vanish per siege */
  fprintf(stderr,"bt3: cpu siege: actor%d slips the swarm with a free vanish (actor%d's attack)\n",def,atk);return 1;}
 {int *ca=&s->counterAt[kind&1];if(*ca&&now>=*ca&&now-*ca<25)return 0;*ca=now?now:1;}
 ki=ct_read(g,12);if(ki<CT_KI_RESERVE){s->stLowKi++;return 0;}
 band=ct_band(def);pct=(kind&1)?zp[band]:vp[band];
 /* Round 68 (BT3: a vanish chain is won by the one with more ki): no vanish into a chain it would lose. */
 if(!(kind&1)&&band>=2&&Port_Setting("cpu_vanish_by_ki",1)){BtlActJChr *ac=BtlChar_Get(atk);BtlActJGauge *ag=ac?BtlMember_GetActiveGauge(ac):0;
  if(ag&&!ai_vanish_chain_ok_ex(ki,ct_read(ag,12),s->hpPct,10)){static int saidV[CT_N];if(saidV[def]<6){saidV[def]++;fprintf(stderr,"bt3: cpu brain: actor%d does not vanish actor%d's attack: it would lose the chain (ki %d vs %d)\n",def,atk,ki,ct_read(ag,12));}return 0;}} /* Round 78 */
 if(!(kind&1)){BtlActJChr *ac=BtlChar_Get(atk);BtlActJGauge *ag=ac?BtlMember_GetActiveGauge(ac):0;if(ag&&!ct_r133_vanish_ok(def,ki,ct_read(ag,12)))return 0;} /* Round 133 */
 {static const int cap[5]={0,0,1,2,3}; /* Round 28: a run of reads within 3 s is capped per difficulty */
  if(now-s->readRunAt>90||now<s->readRunAt)s->readRun=0;if(s->readRun>=cap[band])return 0;}
 if((kind&1)&&m->chara==277)return 0; /* Raichi never trades blows */
 if(s->hpPct<30)pct=pct*6/10;
 if(s->trait&CT_TR_COUNTER)pct+=pct/2;
 if(!ct_chance(def,0x2C1u+(unsigned)(kind&1),pct))return 0;
 s->readRun++;s->readRunAt=now;s->stReads++;
 fprintf(stderr,"bt3: cpu brain: actor%d reads actor%d's attack: %s\n",def,atk,(kind&1)?"z-counter":"vanish");
 return 1;
}
/* Round 28d: a CPU's own target in team fights (2+ rivals standing), asked by Port_UpdateTarget every frame. A
   utility score (close, finishable, attacking me, reeling, back turned, a protector covering a hurt ally, the
   current one a little stickier, a rival already crowded by my allies less), then a 4..6 s commitment, broken when
   the target falls or flies far off while another rival hits me up close. Logged before: 12 "finish" plans with no
   KO, the target flipping with the camera. */
/* Round 131: who has been hurting each fighter (ai_r131.h); written by every hit, forgotten with the fight. */
#include "ai_r131.h"
static AiR131Grudge sR131G[CT_N][CT_N];static int sR131Now;
void Port_CpuGrudge(int by,int who){int now=ct_now();if(who<0||who>=CT_N||by<0||by>=CT_N)return;if(now<sR131Now)memset(sR131G,0,sizeof(sR131G));sR131Now=now;ai_r131_hit(&sR131G[who][by],now);}
static int ct_r131_grudge(int who,int by){return ct_now()<sR131Now||!Port_Setting("cpu_grudge",1)?0:ai_r131_grudge(&sR131G[who][by],ct_now());}
/* Round 201: whoever is after a body keeps his eyes on that one, and on whom he leaps at until the leap is over: the choice
   of targets took him back to the closest rival one tick later, and in team fights the body change caught nobody. -1: free. */
/* Round 202: he has just thrown the one whose body he wants: what comes next is that, not running after him (mod_follow.inc). */
int Port_CpuBodyNext(int who){return who>=0&&who<CT_N&&sBodyNext[who]>ct_now()&&sBodyNext[who]<=ct_now()+30&&Port_Setting("bc_grab",60)>0;}
static int ct_body_target(int who,int cur){extern int Port_BodyChangeBest(int),Port_BodyChangeUltimate(void*) __attribute__((weak));BtlActJChr*c=BtlChar_Get(who);int t;
 if(!c||!Port_BodyChangeUltimate||!Port_BodyChangeUltimate(c))return -1;
 if(BtlAct_GetCurrent(c)==0x11D||sBodyGo[who]>ct_now())return cur>=0&&cur<CT_N&&ct_alive_enemy(who,cur)?cur:-1;
 if(sBodyWant[who]<=ct_now()||sBodyWant[who]>ct_now()+60)return -1;
 t=Port_BodyChangeBest(who);return t>=0&&t<CT_N&&ct_alive_enemy(who,t)?t:-1;}
int Port_CpuTeamRescue(int who,int cur){ /* Round 169: btl_char_flag_opp.c; -1 none */
 BtlActJChr *c;int h,n=BtlChar_GetCount();
 if(who<0||who>=CT_N||n<4||who>=n||!ct_gate()||!Port_Setting("cpu_smart_targeting",1))return -1;
 ct_tm_tick();c=BtlChar_Get(who);if(!c||ct_read(c,0x1278)!=1||BtlChar_IsDead(c)||ct_band(who)<2)return -1;
 if(ct_body_target(who,cur)>=0)return -1;
 h=ct_tm_rescue(who,cur);if(h>=0){sCtB[who].lockTgt=h+1;sCtB[who].lockUntil=ct_now()+30;}
 return h;}
int Port_CpuBrainTarget(int who,int cur){
 static const char *const wn[7]={"closest","finishable","attacking me","reeling","back turned","covering an ally","it keeps hurting me"};
 CtBrain *s;int n,k,best=-1,now,alive=0,bwhy=0,alone;float bestSc=-1e9f,curSc=-1e9f;
 if(who<0||who>=CT_N||who>=BtlChar_GetCount()||!Port_Setting("cpu_smart_targeting",1)||!ct_gate()||Port_TargetHuman(who))return -1;
 {BtlActJChr *c=BtlChar_Get(who);if(!c||ct_read(c,0x1278)!=1||BtlChar_IsDead(c))return -1;}
 if(ct_band(who)<2)return -1;
 s=&sCtB[who];now=ct_now();n=BtlChar_GetCount();
 for(k=0;k<n&&k<CT_N;k++)if(ct_alive_enemy(who,k))alive++;
 if(alive<2){s->lockTgt=0;return -1;}
 {int t=ct_body_target(who,cur);if(t>=0){s->lockTgt=t+1;s->lockUntil=now+30;return t;}}
 alone=ct_l129_alone(who);
 if(s->lockTgt>0&&!ct_due(s->lockUntil)){int t=s->lockTgt-1;
  if(ct_alive_enemy(who,t)){float dt=ct_dist_ab(who,t);int brk=dt>90.0f;
   if(!brk&&dt>60.0f)for(k=0;k<n&&k<CT_N;k++)if(k!=t&&ct_alive_enemy(who,k)&&gPortTarget[k]==who&&ct_dist_ab(who,k)<=12.0f&&ct_melee_act(BtlAct_GetCurrent(BtlChar_Get(k)))){brk=1;break;}
   if(!brk)for(k=0;k<n&&k<CT_N;k++)if(k!=t&&ct_alive_enemy(who,k)&&ai_r131_break(ct_r131_grudge(who,k),ct_r131_grudge(who,t))){brk=1;break;} /* Round 131 */
   if(!brk)return t;}
  s->lockTgt=0;}
 for(k=0;k<n&&k<CT_N;k++){float d,sc;int hp,ea,w=0,j,crowd=0;BtlActJChr *e;
  if(!ct_alive_enemy(who,k))continue;e=BtlChar_Get(k);d=ct_dist_ab(who,k);hp=ct_hp_pct_of(k);ea=BtlAct_GetCurrent(e);
  sc=100.0f-d*0.6f; /* Round 28c: distance weighs less: finishing, threats and backs count */
  if(hp<=25){sc+=40.0f;w=1;}else sc+=(float)((100-hp)/4);
  if(gPortTarget[k]==who&&d<=25.0f&&(ct_melee_act(ea)||BtlAct_IsTechniqueId(ea))){sc+=45.0f;w=2;}
  if(ct_in_hitstun(ea)&&d<=30.0f){sc+=15.0f;if(!w)w=3;}
  if(ct_is_down(ea))sc-=25.0f;
  {extern s32 Port_ActorBackTurnedTo(s32,s32);if(d<=25.0f&&Port_ActorBackTurnedTo(k,who)){sc+=20.0f;if(!w)w=4;}}
  if(s->trait&CT_TR_PROTECTOR){int a=gPortTarget[k];if(a>=0&&a<n&&a!=who&&!Port_IsEnemy(who,a)&&ct_hp_pct_of(a)<45&&(ct_melee_act(ea)||BtlAct_IsTechniqueId(ea))){sc+=40.0f;w=5;}}
  {int gr=ai_r131_points(ct_r131_grudge(who,k));sc+=(float)gr;if(gr>=20&&!w)w=6;
   if(k!=cur&&cur>=0&&cur<CT_N&&ai_r131_break(ct_r131_grudge(who,k),ct_r131_grudge(who,cur)))sc+=20.0f;} /* Round 131: whoever has been hurting it, from any distance */
  if(k==cur)sc+=15.0f;
  if(ct_r29_armor(who,k)>=2)sc-=40.0f; /* Round 29: a rival my hits cannot flinch is a poor target */
  if(s->sgOn||alone||(ct_r173_on(who)&&ct_outnumbered(who)))sc+=(float)(100-hp)*0.6f; /* (round 129: and one against several) */ /* Round 29: besieged: thin the swarm, the weakest first */
  for(j=0;j<n&&j<CT_N;j++)if(j!=who&&!Port_IsEnemy(who,j)&&gPortTarget[j]==k&&ct_dist_ab(j,k)<=15.0f){BtlActJChr *a=BtlChar_Get(j);if(a&&!BtlChar_IsDead(a))crowd++;}
  if(alone)for(j=0;j<n&&j<CT_N;j++)if(j!=k&&ct_alive_enemy(who,j)&&ct_dist_ab(j,k)<=16.0f)sc-=14.0f; /* Round 130: alone, the one who is away from the others */
  if(crowd>=2)sc-=12.0f*(float)(crowd-1);
  sc+=(float)ct_tm_score(who,k,hp,d,ea); /* Round 169 */
  /* Round 42: every one for himself: at the start all four picked actor0. A rival two others already go for is
     left to them (unless it is about to fall: then it is a race for the KO). */
  if(hp>25){int others=0;for(j=0;j<n&&j<CT_N;j++)if(j!=who&&j!=k&&Port_IsEnemy(who,j)&&gPortTarget[j]==k&&ct_dist_ab(j,k)<=30.0f){BtlActJChr *a=BtlChar_Get(j);if(a&&!BtlChar_IsDead(a))others++;}
   if(others>=1)sc-=10.0f*(float)others;}
  if(k==cur)curSc=sc;
  if(sc>bestSc){bestSc=sc;best=k;bwhy=w;}}
 if(best>=0&&best!=cur&&!bwhy&&curSc>-1e8f&&bestSc-curSc<20.0f&&!s->sgOn)best=cur; /* Round 29b: "closer" alone is no reason to switch (Golden Freezer: 45 switches, 27 "closest") */
 if(best<0)return -1;
(void)cur;
 s->lockTgt=best+1;s->lockUntil=now+(s->sgOn?240:180+ct_rand(who,0x28D1u,61)); /* Round 29: 8 s under siege */
 if(best!=s->lastPick-1){s->lastPick=best+1;s->stRetarget++;if(s->stRetarget<=40)fprintf(stderr,"bt3: cpu target: actor%d picks actor%d (%s, for %d s)\n",who,best,wn[bwhy],(s->lockUntil-now)/30);}
 return best;}
#undef Port_IsFormAllowed /* round 30c: the CPU-only gate stays inside this file */
