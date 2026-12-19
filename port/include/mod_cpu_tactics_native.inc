/* 3Hz ordinary CPU transformation planner, ported from prior cpu_tactics.py. */
#include "ai_pure_r64.h" /* rounds 64-69: pure helpers */
#ifdef PORT
#include "mod_cpu_form_tiers.inc"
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
static void ct_brain_tick(void);static void ct_brain_reset(void);static float ct_r28_nearest(int);static int sR28Reported,sR28Started,sR28EndTicks,sR28Pct[64],sR28Quit;extern long long Port_CharaPowerValue(int,int);static int ct_window_open(int);
static int ct_r28_may_melee(int);static void ct_r28_mood(int,int*,int*);static void ct_r28_report(void); /* Round 28 */
static int ct_r29_stepdown(int,int,int,int);static int ct_r29_tank(int,int,int);static int ct_r29_gap(int);static int ct_r29_evade_free(int);static int ct_r29_may_hit(int);
static int ct_r29_learn_skip(int);static void ct_r29_learn_start(int);static int ct_r29_armor(int,int);static int ct_r29_super_ok(int,int);static float ct_dist_ab(int,int);static void ct_r29_evaded(int,BtlActJGauge*);static int ct_r29b_busy(int,int);static int ct_r29b_ghost_rival(int); /* Round 29 */
static int sLrTry[8]={7,7,3,0,0,0,0,0},sLrOk[8]={5,2,0,0,0,0,0,0},sSupTgtAt[CT_N],sSupTgtBy[CT_N]; /* Round 29: combo success by rival action (priors from the 28c logs); last Blast 2 per target */
extern int Port_IsEnemy(int,int);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;int target,formAge,formChara,lastBaseSlot,reverts;unsigned triedSlot;int failDest,failFrom,failCount,staminaHold,stepDowns,stHoldSaid;} CpuTacticsState; /* stHoldSaid: round 31d */
static CpuTacticsState sCpuTactics[CT_N];
static unsigned sCpuPolicyLogged;
static int sCpuLastFuseRes[CT_N],sCpuLastFuseAge[CT_N]; /* last fusion result + 1 (0: none), and when */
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
static int ct_broly_kind(int cid){if(Port_IsBeta25())return cid==217?2:(cid>=214&&cid<=216)?1:0;if(cid==133||cid==518||cid==573||cid==574||cid==575||cid==382)return 2;return (cid==131||cid==132||cid==516||cid==517||cid==248||cid==379||cid==380||cid==381)?1:0;}
static int ct_is_moro(int cid){return Port_IsBeta25()?(cid>=224&&cid<=226):(cid>=389&&cid<=391);}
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
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<CT_N;i++)sCpuGrabCooldown[i]=sCpuLastFuseRes[i]=sCpuLastFuseAge[i]=0;for(i=0;i<CT_N;i++){sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuTactics[i].target=-1;sCpuTactics[i].formAge=0;sCpuTactics[i].formChara=-1;sCpuTactics[i].lastBaseSlot=0;sCpuTactics[i].reverts=0;sCpuTactics[i].triedSlot=0;sCpuTactics[i].failDest=sCpuTactics[i].failFrom=-1;sCpuTactics[i].failCount=0;sCpuTactics[i].staminaHold=0;sCpuTactics[i].stepDowns=0;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuChain[i]=0;sCpuFuryTicks[i]=sCpuPrideTicks[i]=sCpuLastHp[i]=sBt4FatigueTicks[i]=sBt4BlastCooldown[i]=sBt4EvadeSince[i]=sBt4EvadeHp[i]=sCpuRetreatCooldown[i]=sCpuComboRescueCooldown[i]=sCpuAssistCooldown[i]=sCpuPatternNoteAction[i]=sCpuPatternNoteHp[i]=sCpuPatternNoteTime[i]=sCpuAntiPatternCount[i]=sCpuAntiPatternTicks[i]=sEnemyLastAction[i]=sEnemyActionRepeat[i]=sCpuAnticipateCooldown[i]=sCpuDominanceCooldown[i]=sCpuDesperationStockCd[i]=sCpuStallTicks[i]=sCpuHpWindow[i]=sCpuHpWindowAge[i]=sCpuClashCooldown[i]=sCpuSkillMechCd[i]=0;sCpuStaminaCd[i]=sCpuStaminaChargeNext[i]=sCpuGrabFails[i]=sCpuGrabPending[i]=sCpuGrabPendHp[i]=sCpuGrabBackoff[i]=sCpuHitTsCd[i]=sCpuHitFollow[i]=sCpuHitLastEAct[i]=sCpuRegenChara[i]=0;}ct_brain_reset();}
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
 int r28At,lockTgt,lockUntil,cornerSince,cornerHp,cornerUntil,cornerCd,cornerAct,rageUntil,rageCd,toyDone,arsCd,tfMark,tfMarkAt,tfUrge,mpRushCd,mpRushSaid,supOppCd,readRun,readRunAt,mvLogged,kiSaid,volSaid,tokSaid;
 int b1SlotCd[2],b1Use[2],b1Last,supLast;
 int kiTryAt,kiTryKi,stKiOk,stKiCut,engageCd,boostAt,lastPick,mpSaid,stEngage; /* Round 28c */ /* Round 28b: both Blast 1 slots and both Blast 2 used in turn */
 int r42Chara,r42BaseST[3],r42BaseSO[3],r42BaseCT[8],r42BaseCO[8]; /* Round 42: learning per character */
 int r44MpSaid,r44RingCd,r44RingSaid,r44GrabSaid,r44SupMissAt; /* Round 44a */
 int r41NoReach,r41KiStuck,r41IdleAt,r41IdleSaid,r41IdleN,r41Dash;float r41Pos[3]; /* Round 41: ultimate out of reach, idle watch */
 int r53TradeSaid; /* Round 53: routes held back from a trade (log cap) */
 int r56ClashSaid; /* Round 56: unanswered beams (log cap) */
 int stBand,stTaken,stDealt,stB1,stVol,stReads,stLowKi,stCorner,stForms,stRetarget,stTok,stLastHp,stLastEHp,stLastTgt,stLastChara;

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
static int ct_chance(int who,unsigned salt,int pct){if(pct>=100)return 1;if(pct<=0)return 0;return ct_rand(who,salt,100)<pct;}
/* +-25% cooldown jitter (humanizer); exact cooldowns with cpu_reaction_humanize 0. */
static int ct_jit(int who,unsigned salt,int cd){if(Port_Setting("cpu_reaction_humanize",1)<=0)return cd;return cd*(75+ct_rand(who,salt^0x51u,51))/100;}
static int ct_in_hitstun(int a){return a>=193&&a<=235;}
static int ct_is_down(int a){return (a>=205&&a<=229)||(a>=0xE1&&a<=0xE5);}
/* Round 29e: blown away (BtlAct_BlowAwayHandler 0xD5/0xD6/0xDF) or knocked down: reeling, but out of a super's path */
static int ct_flying(int a){return a==0xD5||a==0xD6||a==0xDF||ct_is_down(a);}
static int ct_idle_act(int a){return a==0||a==7||a==10||a==11||a==12||a==13;}
static int ct_melee_act(int a){return BtlAct_IsAttackId(a)||a==0x34||a==0x2B||a==0x2C;}
static int ct_cheats(void){return Port_Setting("cpu_resource_cheats",1)!=0;}
/* ---- difficulty ---- */
/* The AI work index is the roster index (ai->objId = side, BTLAI_SIDES = 16): every actor reads its own level,
   extras included (their level comes from Port_FightLevel or side 1, btl_ai_cond.c). */
static int ct_level(int i){int l;if(i<0||i>=CT_N)return 13;l=BtlAiMgr_GetLevel(i);if(l<0)return 13;return l>29?29:l;}
static int ct_md(int i){int m=Port_Setting("cpu_very_hard_mode",0);if(m>=2)return 1;if(m==1&&!(Port_ModesFight()!=2&&Port_Team(i)==Port_Team(0)))return 1;return ct_level(i)>=29;}
/* 0: Very Easy (<6), 1: Easy (6..12), 2: Normal (13..20), 3: Hard (21..28), 4: Very Hard / max difficulty. */
static int ct_band(int i){int l;if(ct_md(i))return 4;l=ct_level(i);return l>=21?3:l>=13?2:l>=6?1:0;}
static int ct_band_pct(int i){static const int p[5]={10,50,65,80,100};return p[ct_band(i)];}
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
 {"quitela",45,55,4|16},{"champa",55,50,2},{"bills",52,55,4},{"beerus",52,55,4},{"whis",30,80,4},{"vados",30,80,4},{"marcarita",30,80,4},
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
static int ct_is_hakai(int cid){return !Port_IsBeta25()&&(cid==429||cid==374||cid==600);}
static int ct_is_bergamo(int cid){return !Port_IsBeta25()&&(cid==607||cid==608);}
static int ct_is_gomah(int cid){return !Port_IsBeta25()&&(cid==260||cid==287||cid==289);}
static int ct_arch_of(int cid){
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
 if(ct_is_gomah(cid))return Port_ActorGomahAdapt(who)>=120?CT_RUSHER:CT_BALANCED; /* adapted Gomah walks through hits */
 if(!Port_IsBeta25()&&cid==606){int gr=Port_ActorGanosGrowth(who);return gr<30?CT_ZONER:gr>=60?CT_RUSHER:CT_BALANCED;}
 if(cid==425&&Port_ActorEgo(who)>=80)return CT_RUSHER;
 if((cid==426||cid==355||cid==357)&&Port_ActorZenkai(who)>=50)return CT_RUSHER;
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
 d+=ai_reaction_pressure_add(s->hpPct,s->cornerSince!=0); /* Round 73: subtle human slip when cornered/low HP */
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
 /* Round 57 (logged: MAX POWER entered with 100000 ki for a 100000 ultimate, faded with 20000..60000): in MAX POWER
    the CPU's own dashes ate the ultimate's ki. No dash then unless 25000 ki are left over the ultimate's cost. */
 if(act==0x34&&who<BtlChar_GetCount()){BtlActJChr *mc=BtlChar_Get(who);BtlActJGauge *mg=mc?BtlMember_GetActiveGauge(mc):0;
  if(mc&&mg&&BtlChar_TestFlag(mc,6)){int uc=BtlSuper_GetKiCost(mc,4);if(uc>0&&ct_read(mg,12)<uc+25000)return 0;}}
 if(Port_Setting("cpu_reaction_humanize",1)>0&&ct_is_evasive(act)&&s->lastEvade==act&&s->evadeRun>=2)return 0;
 if(Port_Setting("cpu_personality",1)){for(k=0;k<4;k++)if(s->histAct[k]==act+1&&now-s->histAt[k]>=0&&now-s->histAt[k]<150)n++;if(n>=2)return 0;}
 return 1;
}
static void ct_note(int who,int act){
 CtBrain *s;if(who<0||who>=CT_N)return;s=&sCtB[who];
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
static int ct_r69_cls(int a){return ai_act_class(a,BtlAct_IsAttackId(a),ct_in_hitstun(a),ct_is_down(a),ct_flying(a),ct_is_evasive(a),BtlAct_IsTechniqueId(a));}
/* Round 67 (after Sparking! Zero's strategy switch): an event stance for 35-50 ticks. Landing a route or a hit
   presses (routes more likely), a whiff covers (ki blasts), a hit taken defends. A Q8 factor on the chance of an
   intent (0 melee, 1 ki, 2 defence), from Hard up, offline only (the brain is). */
static void ct_stance_set(CtBrain *s,int st,int ticks,int now){s->stance=st;s->stanceUntil=now+ticks;}
static int ct_stance_pct(CtBrain *s,int pct,int intent){int left=s->stanceUntil-ct_now(),v;
 if(!Port_Setting("cpu_event_stance",1))return pct;
 v=pct*ai_stance_mult_q8(s->stance,left>0?left:0,intent)/256;return v>95?95:v<0?0:v;}
static void ct_combo_step(int who,CtBrain *s,BtlActJChr *c,BtlActJGauge *g,int now,int n){
 int k;BtlActJChr *fe;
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
   fprintf(stderr,"bt3: cpu combo: actor%d drops %s at step %d (no hit to confirm, d=%d, rival action 0x%X)\n",who,kCbName[s->cbRoute&7],k,s->sensed?(int)s->d:-1,s->eAct);s->cbN=s->cbStep=0;s->cbAt=0;s->lrBucket=0;
   /* Round 73 (competitive play): adapt when step 1 hits a frontal guard (grab 0xB5, low Ground Slash, or side-step). */
   if(s->sensed&&s->eAct==0x38){int mx=ai_blocked_step1_mix(ct_band(who),(int)s->d,s->backSeen,(unsigned)ct_rand(who,0x73A1u,100));
    if(mx==1){BtlAct_SetQueue(c,0,0xB5);ct_note(who,0xB5);
     if(s->r44GrabSaid<10){s->r44GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d throws the guard that stopped its combo (d=%d)\n",who,(int)s->d);}}
    else if(mx==2){s->sideStep^=1;ct_queue(c,who,s->sideStep?0x1D:0x1C);}
    else if(mx==3){ct_cb_add(s,CT_BTN_DOWN|CT_BTN_BLAST,1,CB_PRESS,0);ct_cb_add(s,CT_BTN_RUSH,3,CB_PRESS,10);s->cbRoute=3;s->cbStep=0;s->cbAt=0;}}
   return;}
  s->cbHp=fg->health;}
 s->cbAt=0;s->cbStep++;
 switch(s->cbKind[k]){
  case CB_PRESS:s->press=s->cbBtn[k];s->pressStart=now;s->pressEnd=now+s->cbCnt[k]*2;break;
  case CB_HOLD:s->holdButtons=s->cbBtn[k];s->holdStart=now;s->holdUntil=now+s->cbCnt[k];s->holdFlags=CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT;
   s->holdHp=g?g->health:0;s->holdTgt=s->tgt;break;
  default:if(!ct_super(c,who,BtlChar_TestFlag(c,6)?1:0)){s->cbN=s->cbStep=0;return;}break; /* 27at: in MAX POWER the ultimate */
 }
 if(k>0&&s->cbStep>=s->cbN){if(s->cbOk[s->cbRoute&7]<60000)s->cbOk[s->cbRoute&7]++;ct_stance_set(s,ST_PRESS,50,now); /* round 67 */
  if(s->lrBucket>0){sLrOk[s->lrBucket-1]++;s->lrBucket=0;}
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
/* Round 27aq: timed for the slow-frame report (weak: the tests link without the port) */
extern unsigned long long Port_NowNs(void) __attribute__((weak));extern void Port_ProfAdd(int,unsigned long long) __attribute__((weak));
void Port_CpuInputOverlay(int objId,unsigned *buttons,float *sx,float *sy){
 unsigned long long t0=Port_NowNs?Port_NowNs():0;ct_overlay_body(objId,buttons,sx,sy);if(Port_NowNs&&Port_ProfAdd)Port_ProfAdd(2,Port_NowNs()-t0);}
static void ct_overlay_body(int objId,unsigned *buttons,float *sx,float *sy){
 int i,n,who=-1,now,act;CtBrain *s;BtlActJChr *c;BtlActJGauge *g;
 if(!buttons)return;
 n=BtlChar_GetCount();
 for(i=0;i<n&&i<CT_N;i++){BtlActJChr *o=BtlChar_Get(i);if(o&&ct_read(o,0xC)==objId){who=i;break;}}
 if(who<0)return;
 s=&sCtB[who];if(!s->holdButtons&&!s->press&&s->cbStep>=s->cbN&&ct_now()>=s->flankUntil&&!((*buttons&CT_BTN_RUSH)&&ct_combo_native(who,s)))return;
 if(!Port_Setting("cpu_input_hold",1)||!ct_gate()||Port_TargetHuman(who)){ct_hold_cancel(who);return;}
 c=BtlChar_Get(who);g=c?BtlMember_GetActiveGauge(c):0;
 if(!c||!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(who)){ct_hold_cancel(who);return;}
 now=ct_now();act=BtlAct_GetCurrent(c);
 if(act>=0xE1&&act<=0xE5){ct_hold_cancel(who);return;}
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
   if(!en||BtlChar_IsDead(en)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))){if(s->holdUntil>now+6)s->holdUntil=now+6;}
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
 static const int use[5]={0,0,35,60,75};
 CtBrain *s=&sCtB[who];int band=ct_band(who),md=ct_md(who),w[8]={0,0,0,0,0,0,0,0},k,sum=0,r,rushN,tgtGiant,selfGiant;
 if(!ct_r28_may_melee(who))return 0; /* Round 28: attack tokens */
 /* Round 52/53 (r51 logs: 40 routes dropped at step 1, most with the rival rushing too, action 0x44, or in 0x12E):
    a route is not begun into a trade. A rival that is attacking and not reeling is left to the game's own rush /
    guard; the route starts on the next opening. Forced routes (punish windows) are not held back. */
 if(!s->cbForce&&band>=2&&s->sensed&&!ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)&&(ct_melee_act(s->eAct)||s->eAct==0x44||s->eAct==0x12E)){
  if(s->r53TradeSaid<6){s->r53TradeSaid++;fprintf(stderr,"bt3: cpu combo: actor%d holds its route: rival is attacking (action 0x%X)\n",who,s->eAct);}
  return 0;}
 if(s->cbStep<s->cbN||(!s->cbForce&&!ct_chance(who,0xA74u,ct_stance_pct(s,md?use[4]:use[band],0))))return 0; /* round 67: event stance */
 /* Round 69: the rival model. A rival that attacks next (60% of at least 4 times from what it does now) is let come. */
 if(!s->cbForce&&s->sensed&&ai_tool_ok(md?4:band,TOOL_BIGRAM)&&Port_Setting("cpu_rival_model",1)){int conf=0,nx=ai_bigram_predict(sCtBig[who],ct_r69_cls(s->eAct),&conf);
  if(conf>=60&&(nx==AC_RUSH||nx==AC_SMASH)){static int saidB[CT_N];if(saidB[who]<6){saidB[who]++;fprintf(stderr,"bt3: cpu brain: actor%d reads the rival's habit (attacks next, %d%%): lets it come\n",who,conf);}ct_stance_set(s,ST_DEFEND,20,ct_now());return 0;}
  s->r69Guard=(conf>=60&&nx==AC_GUARD);}
 if(!s->cbForce&&ct_r29_learn_skip(who))return 0; /* Round 29: a combo that keeps failing against this rival action waits */
 s->cbForce=0;
 tgtGiant=s->sensed&&s->tgt>=0&&Port_ActorIsGiant(s->tgt);selfGiant=Port_ActorIsGiant(who);
 w[0]=40;
 if(band>=3){w[5]=12;w[4]=15;if(!selfGiant){w[2]=20;w[3]=15;}} /* Round 53: second rush 25 -> 12 (0 of 19 landed) */
 if(md&&ki>=30000)w[1]=25;
 /* Round 27an: the longer pro strings: two launchers / a smash chased into a technique, and on Very Hard a full
    string ending in a Blast 2. */
 if(band>=3)w[7]=12;
 if(md&&ki>=30000&&!selfGiant)w[6]=20;
 if(tgtGiant||(s->sensed&&s->tgt>=0&&ct_r29_armor(who,s->tgt)>=2)){w[4]+=60;w[7]+=20;w[2]=w[3]=w[6]=0;} /* Round 63: heavy smash routes vs giant or super armour */
 /* Round 42 (competitive play): a rival guarding face on blocks plain rushes and launchers; a fully charged smash
    or Heavy Finish crushes the guard. Turned away it cannot guard: every route is open (and hits ~20% harder). */
 if(s->sensed&&s->eAct==0x38&&!s->backSeen){int q;for(q=0;q<8;q++)if(q!=4&&q!=7)w[q]/=4;w[4]+=40;if(band>=3)w[7]+=25;
  /* Round 70 (SuperCombo BT3: charged attacks crush a guard, a low Ground Slash needs a low guard, grabs go through):
     a guard held half a second or more is mixed up: the grab up close, or the low ground slash, besides the smash. */
  if(band>=3&&Port_Setting("cpu_guard_mix",1)){int gt=ct_now()-s->r70GuardAt,e=ai_pick_ender(0,0,gt,1,band,(unsigned)ct_rand(who,0x7A04u,100));
   /* Round 71: 0xB5 verified in src/battle/btl_act_h.c (BtlAct_GrabDash, yawMode=2, throw 0xB7/0xBB). */
   if(e==3&&s->d<=8.0f&&ct_queue(c,who,0xB5)){if(s->r70GrabSaid<8){s->r70GrabSaid++;fprintf(stderr,"bt3: cpu combo: actor%d grabs a guard held %d ticks (d=%d)\n",who,gt,(int)s->d);}return 1;}
   if(e==2||e==3)w[3]+=20;}}
 if(s->r69Guard&&!s->backSeen){w[4]+=20;w[7]+=10;s->r69Guard=0;} /* round 69: it tends to guard next: a smash breaks it */
 /* Round 53: a rival turned away takes ~20% more and cannot guard: the long routes that end in a Blast 2 */
 if(s->sensed&&s->backSeen){w[0]+=15;if(ki>=30000)w[1]+=30;if(band>=3)w[7]+=15;}
 /* Round 67 (log: rush > heavy finish > Blast 2 landed 1 of 18, ground slash > tornado > technique > Blast 2 1 of 12):
    against a rival face on with the ki to vanish (2 bars, 40 000), a route that ends in a Blast 2 after a vanishable
    finish is a gift; the safe routes (rush > rushing technique, the second rush, the smashes) take its place. */
 if(band>=3&&s->sensed&&!s->backSeen&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *fe=BtlChar_Get(s->tgt);BtlActJGauge *fg=fe?BtlMember_GetActiveGauge(fe):0;
  if(fg&&ai_pick_ender(ct_read(fg,12)/20000,0,0,1,band,(unsigned)ct_rand(who,0xA79u,100))==0){w[1]/=3;w[6]/=3;w[0]+=8;w[5]+=6;}
  else if(fg&&ct_read(fg,12)>=20000){w[1]/=2;w[6]/=2;w[0]+=10;w[5]+=8;}} /* Round 72: deprioritize lowest-landing B2 routes (7/76, 3/59) */
 for(k=0;k<8;k++){
  if(k==s->cbLast&&s->cbTry[k])w[k]/=3; /* the option anti-repetition system: vary the route */
  {int tot=0,q;for(q=0;q<8;q++)tot+=s->cbTry[q];w[k]=w[k]*(20+ct_ucb((int)s->cbOk[k],(int)s->cbTry[k],tot))/100;} /* Round 44b: UCB1 (was the plain success rate after 4 tries) */
  sum+=w[k];}
 if(sum<=0)return 0;
 r=ct_rand(who,0xA77u,sum);for(k=0;k<8;k++){if(r<w[k])break;r-=w[k];}if(k>=8)k=0;
 rushN=3+ct_rand(who,0xA76u,2);
 s->cbN=0;s->cbStep=0;s->cbAt=0;
 switch(k){
  case 0:ct_cb_add(s,CT_BTN_RUSH,rushN+1,CB_PRESS,0);ct_cb_add(s,CT_BTN_BLAST,1,CB_PRESS,0);break;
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
 {BtlActJChr *fe=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;BtlActJGauge *fg=fe?BtlMember_GetActiveGauge(fe):0;s->cbHp=fg?fg->health:0;}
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
 if(d2<=(float)Port_Setting("cpu_combo_start_range",10)*(float)Port_Setting("cpu_combo_start_range",10)&&who<CT_N&&Port_Setting("cpu_expert_combos",1)&&ct_band(who)>=2 /* Round 28c: 15 -> 10: 15 of 27 broke on a first hit that did not reach */&&Port_Setting("cpu_input_hold",1)&&ct_combo_pick(c,who,ki))return 1;
 if(d2<=15.0f*15.0f){if(ct_press(who,CT_BTN_RUSH,3+ct_rand(who,0xA71u,4))){ct_note(who,0x70);return 1;}BtlAct_SetQueue(c,0,0x34);return 1;}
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
static int ct_other_ult_busy(int who){int n=BtlChar_GetCount(),i,now=ct_now();
 for(i=0;i<n&&i<16;i++){BtlActJChr *o;int ua;if(i==who)continue;o=BtlChar_Get(i);if(!o)continue;
  if(sCtUltAt[i]&&now-sCtUltAt[i]>=0&&now-sCtUltAt[i]<150)return 1;
  ua=BtlAct_GetTechniqueAction(o,4);if(ua>0&&BtlAct_GetCurrent(o)==ua)return 1;}
 return 0;}
static int ct_super(BtlActJChr *c,int who,int ult){
 static const int a[3]={4,3,2};int k,best=-1,bestSc=-100000,bestAct=0,smart;CtBrain *s=(who>=0&&who<CT_N)?&sCtB[who]:0;
 smart=s&&Port_Setting("cpu_expert_supers",1);
 for(k=ult?0:1;k<3;k++)if(BtlAct_CanUseTechnique(c,a[k])){int act=BtlAct_GetTechniqueAction(c,a[k]),rush=act>=0x11B&&act<=0x120,sc;
  /* Round 18: rush / dash techniques (actions 0x11B..0x120) only connect up close; from range they whiff (logged:
     Goku U.18 Full Control's ultimate, 3 of 3 missed). A beam is used instead, or nothing yet. */
  if(rush&&s&&s->sensed&&s->d>18.0f)continue;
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
   if(!rush&&s->d<7.0f&&!ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)&&!s->backSeen){if(ct_band(who)>=3&&!BtlChar_TestFlag(c,6))continue;sc-=25;}}
  {BtlActJGauge *gg=BtlMember_GetActiveGauge(c);int cost=BtlSuper_GetKiCost(c,a[k]),ki=gg?ct_read(gg,12):0;
   if(s->plan==3||s->eHpPct<=35)sc+=cost/5000;else if(ki-cost<CT_KI_RESERVE){if(k>0&&ct_band(who)>=2&&!BtlChar_TestFlag(c,6))continue;sc-=15;}} /* Round 28: never empty the defence's ki on a Blast 2 */
  {int tot=(int)s->supTry[0]+(int)s->supTry[1]+(int)s->supTry[2];sc+=(ct_ucb((int)s->supOk[k],(int)s->supTry[k],tot)-60)*2/5;} /* Round 44b: UCB1 */
  if(sc>bestSc){bestSc=sc;best=k;bestAct=act;}}
 if(best<0)return 0;
 if(!ct_r29_super_ok(who,BtlChar_TestFlag(c,6)))return 0; /* Round 29: one Blast 2 per target every 4 s among allies */
 BtlAct_SetQueue(c,0,bestAct);ct_note(who,0x106);
 if(best>=0&&a[best]==4&&who>=0&&who<16){sCtUltAt[who]=ct_now();if(!sCtUltAt[who])sCtUltAt[who]=1;}
 if(smart&&s->sensed&&s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
  if(eg){s->supAt=ct_now();if(!s->supAt)s->supAt=1;s->supK=best;s->supLast=best+1;s->supHp=eg->health;if(s->supTry[best]<60000)s->supTry[best]++;}}
 return 1;
}
/* Free to start something new: idle/moving, nothing queued, not frozen, not in a clash, no hold running. */
static int ct_free(BtlActJChr *c,int who){
 return ct_idle_act(BtlAct_GetCurrent(c))&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_ClashActorBusy(who)&&!ct_hold_active(who);
}
/* Charging is safe far away (>35) from a target that is neither closing in nor attacking, or while it is down. */
static int ct_charge_safe(int who){CtBrain *s=&sCtB[who];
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
static unsigned short sFmInto[1024],sFmCol[1024];static int sFmLoaded,sFmDirty,sFmChara[CT_N],sFmExh[CT_N];static void *sFmMem[CT_N];
static void ct_fm_load(void){FILE *f;int ch,a,b,n=0,fr=0;if(sFmLoaded)return;sFmLoaded=1;f=fopen("bt3_form_memory.txt","r");if(!f)return;
 while(fscanf(f," f %d %d %d",&ch,&a,&b)==3)if(ch>=0&&ch<1024&&a>=0&&b>=0){sFmInto[ch]=(unsigned short)(a>60000?60000:a);sFmCol[ch]=(unsigned short)(b>60000?60000:b);n++;
  if(a>=6&&b*100>=a*45)fr++;}
 fclose(f);fprintf(stderr,"bt3: cpu form memory: %d forms known, %d fragile\n",n,fr);}
static void ct_fm_save(void){FILE *f;int k;if(!sFmDirty)return;sFmDirty=0;f=fopen("bt3_form_memory.txt","w");if(!f)return;
 for(k=0;k<1024;k++)if(sFmInto[k]||sFmCol[k])fprintf(f,"f %d %d %d\n",k,sFmInto[k],sFmCol[k]);fclose(f);}
static void ct_fm_note(int ch,int col){if(ch<0||ch>=1024)return;ct_fm_load();
 if(col){if(sFmCol[ch]<60000)sFmCol[ch]++;if(sFmInto[ch]<sFmCol[ch])sFmInto[ch]=sFmCol[ch];}else if(sFmInto[ch]<60000)sFmInto[ch]++;
 if(sFmInto[ch]>=400){sFmInto[ch]/=2;sFmCol[ch]/=2;}sFmDirty=1;}
/* 0 sturdy or not known yet, 1 fragile (45% of at least 6 ended in a collapse), 2 very fragile (65%). */
static int ct_form_fragile(int ch){int a,b;if(ch<0||ch>=1024||!Port_Setting("cpu_form_learning",1))return 0;ct_fm_load();a=sFmInto[ch];b=sFmCol[ch];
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
#define CT_LRN_N 1024
static unsigned sLrnST[CT_LRN_N][3],sLrnSO[CT_LRN_N][3],sLrnCT[CT_LRN_N][8],sLrnCO[CT_LRN_N][8];
static int sLrnLoaded,sLrnDirty;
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
  for(k=0;k<3;k++){if(sLrnST[ch][k]>20){sLrnST[ch][k]=sLrnST[ch][k]*9/10;sLrnSO[ch][k]=sLrnSO[ch][k]*9/10;}fprintf(f," %u %u",sLrnST[ch][k],sLrnSO[ch][k]);}
  for(k=0;k<8;k++){if(sLrnCT[ch][k]>20){sLrnCT[ch][k]=sLrnCT[ch][k]*9/10;sLrnCO[ch][k]=sLrnCO[ch][k]*9/10;}fprintf(f," %u %u",sLrnCT[ch][k],sLrnCO[ch][k]);}
  fprintf(f,"\n");}
 fclose(f);}
/* what this fighter did since it was seeded goes to its character's record */
static void ct_lrn_bank(int i){CtBrain *s=&sCtB[i];int ch=s->r42Chara-1,k,d,o;
 if(ch<0||ch>=CT_LRN_N)return;
 for(k=0;k<3;k++){d=(int)s->supTry[k]-s->r42BaseST[k];o=(int)s->supOk[k]-s->r42BaseSO[k];if(d>0){sLrnST[ch][k]+=d;sLrnSO[ch][k]+=o>0?(o>d?d:o):0;sLrnDirty=1;}}
 for(k=0;k<8;k++){d=(int)s->cbTry[k]-s->r42BaseCT[k];o=(int)s->cbOk[k]-s->r42BaseCO[k];if(d>0){sLrnCT[ch][k]+=d;sLrnCO[ch][k]+=o>0?(o>d?d:o):0;sLrnDirty=1;}}
 s->r42Chara=0;}
static void ct_lrn_seed(int i,int chara){CtBrain *s=&sCtB[i];int k;unsigned t;
 if(s->r42Chara==chara+1)return;
 if(!Port_Setting("cpu_learn_fighters",1)||chara<0||chara>=CT_LRN_N)return;
 ct_lrn_load();if(s->r42Chara)ct_lrn_bank(i);
 for(k=0;k<3;k++){t=sLrnST[chara][k];s->supTry[k]=(unsigned short)(t>6?6:t);s->supOk[k]=(unsigned short)(t?sLrnSO[chara][k]*s->supTry[k]/t:0);s->r42BaseST[k]=s->supTry[k];s->r42BaseSO[k]=s->supOk[k];}
 for(k=0;k<8;k++){t=sLrnCT[chara][k];s->cbTry[k]=(unsigned short)(t>6?6:t);s->cbOk[k]=(unsigned short)(t?sLrnCO[chara][k]*s->cbTry[k]/t:0);
  /* Round 55: a character that has barely tried a route starts from the whole roster's record of it (as 2 tries):
     with ~800 fighters most have no history of their own, and a route that fails for everyone (the second rush:
     0 of 19) should not be rediscovered fighter by fighter. Its own tries replace this as they come. */
  if(t<3&&Port_Setting("cpu_learn_roster_prior",1)){unsigned pt=0,po=0;int q;for(q=0;q<CT_LRN_N;q++){pt+=sLrnCT[q][k];po+=sLrnCO[q][k];}
   if(pt>=20){s->cbTry[k]=2;s->cbOk[k]=(unsigned short)((po*2+pt/2)/pt);}}
  s->r42BaseCT[k]=s->cbTry[k];s->r42BaseCO[k]=s->cbOk[k];}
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
static void ct_brain_reset(void){int i;{int q;for(q=0;q<CT_N;q++)ct_lrn_bank(q);ct_lrn_save();} /* Round 42 */static const CtBrain z;sR28Quit=!sR28Reported;ct_r28_report();{int q;for(q=0;q<CT_N;q++){if(sR44Reads[q]&&sCtB[q].r28At)fprintf(stderr,"bt3: cpu read: actor%d guarded %d predicted rushes this fight\n",q,sR44Reads[q]);sR44Cd[q]=sR44Said[q]=sR44Reads[q]=0;sR44Prev[q][0]=sR44Prev[q][1]=0;}{unsigned char *zb=&sR44Bg[0][0][0];unsigned zn;for(zn=0;zn<(unsigned)sizeof(sR44Bg);zn++)zb[zn]=0;}}{int q,r;for(q=0;q<CT_N;q++)for(r=0;r<3;r++)sCtDmgK[q][r]=0;}sR28Quit=0;sR28Reported=0;sR28Started=0;sR28EndTicks=0;{int q;for(q=0;q<CT_N;q++)sSupTgtAt[q]=sSupTgtBy[q]=0;}ct_mem_end_fight();ct_fm_save();for(i=0;i<CT_N;i++){sFmChara[i]=-1;sFmExh[i]=0;sFmMem[i]=0;}for(i=0;i<CT_N;i++){sCtB[i]=z;sCtB[i].tgt=-1;sCtB[i].holdTgt=-1;}}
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
  if(cur==511||cur==813){ps->failCount=0;ps->failFrom=-1;} /* round 37: Trunks (U.12): no pending ordinary pick in SSJ / Ultra SSJ */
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
   else if(Port_Setting("cpu_character_ai",1)&&ct_broly_kind(BtlMember_GetActive(c)->chara)&&Port_ActorBrolyFury(i)>=100) ; /* Broly in fury never retreats */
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
    if(lost<=0?1:(lost<need&&now-rb->comboAt<20))goto ct_no_rescue; /* Round 14: no ki spent escaping hits that do no damage */
    /* Round 44a (r42 logs: 201 rescues, some from combos of 1000 HP): the long-hitstun trigger only with little health
       left; in MAX POWER the ki for the ultimate is kept unless the combo really hurts. */
    if(lost<need&&rb->hpPct>=40)goto ct_no_rescue;
    if(BtlChar_TestFlag(c,6)&&ki-5000<BtlSuper_GetKiCost(c,4)&&lost<need*2&&rb->hpPct>=25)goto ct_no_rescue;
    rb->comboAt=0;
    sCpuComboRescueCooldown[i]=ct_jit(i,0xC51u,ct_md(i)?360:600);
    if(ct_legacy_allow(i,0xC52u)&&ct_chance(i,0xC53u,ct_md(i)?90:ct_band_pct(i))){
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
   int idle=((act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c));
   int prevE=sCpuHitLastEAct[i];
   int eStart=(eAct!=prevE)&&(BtlAct_IsAttackId(eAct)||eAct==0x34);
   sCpuHitLastEAct[i]=eAct;
   float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en),d2=999999.0f;
   if(p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
   if(sCpuHitFollow[i]>0){
    sCpuHitFollow[i]--;
    if(idle&&d2<=42.0f*42.0f){sCpuHitFollow[i]=0;ct_attack(c,i,d2);fprintf(stderr,"bt3: cpu hit: actor%d time-skip punish\n",i);}
    continue;
   }
   if(sCtB[i].hitDue){ /* the scheduled time-skip: still an attack coming? */
    if(!ct_due(sCtB[i].hitDue))continue;
    sCtB[i].hitDue=0;
    if(idle&&(BtlAct_IsAttackId(eAct)||eAct==0x34)&&sCpuHitTsCd[i]==0&&d2<=30.0f*30.0f&&Port_HitTimeSkipReady(i)){
     sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;BtlAct_SetQueue(c,0,36);ct_note(i,36);
     fprintf(stderr,"bt3: cpu hit: actor%d vanishes behind actor%d (action%d)\n",i,tgt,eAct);}
    continue;
   }
   if(idle&&eStart&&sCpuHitTsCd[i]==0&&d2<=30.0f*30.0f&&Port_HitTimeSkipReady(i)&&Port_Setting("cpu_reaction_humanize",1)>0){
    sCtB[i].hitDue=ct_now()+4+ct_rand(i,0x4171u,5); /* 4..8 ticks even at max difficulty */
    continue;
   }
   if(idle&&sCpuHitTsCd[i]==0&&d2<=30.0f*30.0f&&Port_HitTimeSkipReady(i)&&Port_Setting("cpu_character_ai",1)&&BtlAct_IsTechniqueId(prevE)&&!BtlAct_IsTechniqueId(eAct)&&ct_chance(i,0x4172u,20)){
    sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;BtlAct_SetQueue(c,0,36);ct_note(i,36); /* counter as a technique ends */
    fprintf(stderr,"bt3: cpu hit: actor%d counters the end of actor%d's technique\n",i,tgt);continue;
   }
   if(idle&&eStart&&sCpuHitTsCd[i]==0&&d2<=30.0f*30.0f&&Port_HitTimeSkipReady(i)){
    sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;
    BtlAct_SetQueue(c,0,36); /* 0x24: BtlAct_VanishBehindHandler */
    fprintf(stderr,"bt3: cpu hit: actor%d vanishes behind actor%d (action%d)\n",i,tgt,eAct);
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
    static unsigned char sCpuGrabTechAlt[CT_N];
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
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){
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
  if(slot>=0){sCpuClashCooldown[i]=ct_jit(i,0xC1Au,240);if(ct_legacy_allow(i,0xC1Bu))BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));}
 }
 ct_brain_tick();
}
/* Backstop for the guards above: the request and queue of a fighter in a clash are put back as they were before the
   tick, so no tactic (transform, tag, skill, rush, grab) can pull one fighter out of a running clash. */
static const int sCtActSlots[5]={0x94c,0x954,0x958,0x95c,0x960};
static void ct_tactics_tick_body(void);
void Port_CpuTacticsTick(void){unsigned long long t0=Port_NowNs?Port_NowNs():0;ct_tactics_tick_body();
 /* Round 29 (I): the brain stops ticking at the KO (state 4+), so the end-of-fight report is printed from here */
 if(BtlSeq_GetState()>=4&&sR28Started&&!sR28Reported&&!Port_NetActive()&&!BattleReplay_IsActive())ct_r28_report();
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
static long long ct_battle_power(int actor,int character,int costume){
 return Port_WorldFinalPower(Port_WorldFinalRank(actor),Port_CharaPowerValue(character,costume));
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
 for(id=0;id<1024;id++){   /* our roster extends past 330 */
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
 if(((cur==511&&dst==813)||(cur==813&&dst==511))&&!(who>=0&&who<CT_N&&sCtStyleUntil[who]&&ct_now()<=sCtStyleUntil[who]&&sCtStyleUntil[who]-ct_now()<=90))return 0;
 /* Round 30g: the CPU never drops Trunks (U.12) back to base on its own (the 30f logs: "vuelve a base" and a stamina
    step-down 813 -> 510), and climbs base -> SSJ first; the style rule does the rest. */
 if(((cur==511||cur==813)&&dst==510)||(cur==510&&dst==813))return 0;
 return Port_IsFormAllowed(cur,cos,dst);}
#define Port_IsFormAllowed(a,b,d) ct_form_allowed(c,a,b,d)
static int ct_can_reach_power(BtlActJChr *c,long long threat){
 int k;BtlActJMember *m=BtlMember_GetActive(c);
 if(!m||threat<=0)return 0;
 for(k=0;k<4;k++){int dest=Port_Beta8FormSlotTargetForCostume(m->chara,m->costume,k,BtlParam_GetSlotId(c,k));
  if(dest<0||dest>=1024||dest==255||dest==m->chara)continue;
  if(!Port_IsFormAllowed(m->chara,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,0,1))continue; /* stock cost aside */
  if(Port_CharaPowerValue(dest,m->costume)>=threat)return 1;
 }
 return 0;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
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
 s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(current==511||current==813){s->triedSlot=0;return -1;} /* round 37: Trunks (U.12) in SSJ / Ultra SSJ: his style decides (ct_char_ai); from base the ordinary system climbs */
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 if(sCpuHpWindow[who]<=0)sCpuHpWindow[who]=g->health;
 int hpDropPct5s=(ct_read(g,4)>0&&sCpuHpWindow[who]>g->health)?(int)((long long)(sCpuHpWindow[who]-g->health)*100/ct_read(g,4)):0;
 if(s->age-sCpuHpWindowAge[who]>=150){sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);em=BtlMember_GetActive(enemy);
 /* Round 46 (competitive play, Neon's review): a transformation is asked in a safe window: not in hitstun, not with the
    rival's blow or technique coming in up close (it cuts the change and wastes the try), unless the health is nearly gone. */
 if(Port_Setting("cpu_safe_transform",1)&&ct_read(g,4)>0&&(long long)g->health*100>(long long)ct_read(g,4)*20&&(ct_in_hitstun(BtlAct_GetCurrent(c))||(sCtB[who].sensed&&sCtB[who].d<=14.0f&&(ct_melee_act(sCtB[who].eAct)||BtlAct_IsTechniqueId(sCtB[who].eAct))))){
  static int said;s->nextEval=s->age+6;if(said<20){said++;fprintf(stderr,"bt3: cpu transform waits: actor%d under the rival's attack (d=%d)\n",who,(int)sCtB[who].d);}return -1;}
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
 /* Stamina care: a draining form under 25% stamina steps one tier down in its own family (LSSJ Broly holds to 10%). */
 /* Round 17 (from 392 logged fights: 22-35% of the transformations into SSJ3 / U.20 final forms ended in a collapse,
    the step-down fired 19 times in all): forms with no family entry (Multiverse / Super Expansion) step down too, to
    the strongest lower form they can reach; the step-down starts at 35% stamina, or holds to 15% while finishing. */
 if(!wasExhausted&&s->age>=s->nextTransform&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)){
  int st=Port_FormStaminaOf(who),lim=(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))?10000:25000;
  if(lim==25000)lim=(sCtB[who].plan==3||sCtB[who].eHpPct<=25)?15000:35000;
  lim=ct_r29_stepdown(who,family,tier,lim); /* Round 29: SSJ1-tier forms hold to 15% (8% with a rival close), at most 2 voluntary drops */
  action=BtlAct_GetCurrent(c);
  if(st>=0&&st<lim&&(action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5){extern int Port_IsFormExhausted(int);int pick=-1,pickDest=-1;long long pickPow=-1,curPow=Port_CharaPowerValue(current,m->costume);
    for(k=0;k<4;k++){
     int dest=BtlParam_GetSlotId(c,k),df,dt;long long pw;
     dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
     if(dest<0||dest>=1024||dest==255||dest==current)continue;
     if(!Port_IsFormAllowed(current,m->costume,dest)||Port_IsFormExhausted(dest))continue;
     if(!BtlAct_CanTransform(c,k,0,1))continue;
     ct_tier(dest,&df,&dt);
     if(family>0&&tier>=1&&df==family&&dt==tier-1){pick=k;pickDest=dest;break;}
     pw=Port_CharaPowerValue(dest,m->costume);
     if(pw>0&&curPow>0&&pw<curPow&&pw>pickPow){pickPow=pw;pick=k;pickDest=dest;}
    }
    /* Round 31d (logs: Vegeta Majin SSJ2 622 -> base 620 at 17% stamina, no SSJ slot between, then straight back to
       SSJ2 at 13% health): a drop that skips a tier to a form the rival out-powers only wastes the next climb. Hold
       the form instead (the exhaustion collapse still comes if the stamina runs out). */
    /* Round 71 (log: Goku 231 dropped to base 8000 at stamina 43490 vs Vegeta 18000):
       general mixed stamina rule for all tier-1 draining forms when the base is weaker than the rival. */
    if(pick>=0&&tier==1){int distNow=sCtB[who].sensed?(int)sCtB[who].d:0;
     if(ai_tier1_hold_stamina(st,ownHpPct,distNow,Port_CharaPowerValue(pickDest,m->costume)<threatPow)){
      if(!s->stHoldSaid){s->stHoldSaid=1;fprintf(stderr,"bt3: cpu stamina: actor%d holds tier-1 %d (stamina %d, hp %d%%, d=%d): weaker base %d\n",who,current,st,ownHpPct,distNow,pickDest);}
      pick=-1;}}
    else if(pick>=0&&!(family>0&&tier>=2)){}
    else if(pick>=0){int pf,pt;ct_tier(pickDest,&pf,&pt);
     if(pf==family&&pt>=0&&pt<tier-1&&Port_CharaPowerValue(pickDest,m->costume)<threatPow){
      if(!s->stHoldSaid){s->stHoldSaid=1;fprintf(stderr,"bt3: cpu stamina: actor%d holds %d (stamina %d): the only drop, %d, is %d tiers down and weaker than the rival\n",who,current,st,pickDest,tier-pt);}
      pick=-1;}}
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
    if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(df!=family||dt!=tier-1||!Port_IsFormAllowed(current,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,0,1))continue;
    /* Round 9b: only drop to a form that still out-powers the threat by 50%; otherwise it climbs straight back up (loop). */
    if(Port_CharaPowerValue(dest,m->costume)<threatPow+threatPow/2)continue;
    sCpuChain[who]=0;s->formAge=0;
    fprintf(stderr,"bt3: cpu power save: actor%d drops one tier (%lld vs %lld) slot%d %d->%d\n",who,ownPow,threatPow,k,current,dest);
    return k;
   }
  }
 }}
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
  if(!(jump&&ownHpPct<=35)&&!PU_AtLeastPercent(threatPow,ownPow,300)&&!ct_safe_window(who,target)){if(++sCtB[who].tfWait<15)return -1;}
  sCtB[who].tfWait=0;
 }
 /* Otra pelea / otro rival: lo probado y el tiempo en la forma no valen. */
 if(s->target!=target){s->target=target;s->triedSlot=0;s->lastBaseSlot=0;s->reverts=0;s->formAge=0;s->formChara=current;}
 if(s->formChara!=current){s->formChara=current;s->formAge=0;}else if(s->formAge<1000000)s->formAge++;
 if(family>0&&tier==1&&!wasExhausted){
  /* Upstream: return to base only while this family still has a stronger branch to try. */
  int spent=72;
  if(enemyHp-ownHp>=ownHpMax/3)spent=24;
  if(s->formAge>=spent&&s->reverts<1&&ct_has_stronger_branch(current,m->costume,ownPow)){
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
    if((jump||wasExhausted||outclassed)&&s->age>=(urgent?20:60)&&s->age>=sCpuDesperationStockCd[who]&&BtlAct_CanTransform(c,k,0,1)){
     int needBlast=BtlParam_GetSlotCost(c,k),curBlast=ct_read(g,20),maxBlast=ct_read(g,24);
     if(ct_cheats()&&needBlast>curBlast&&maxBlast>=needBlast){*(int*)((unsigned char*)g+20)=needBlast;sCpuDesperationStockCd[who]=s->age+(wasExhausted?30:240);}
    }
    if(!BtlAct_CanTransform(c,k,1,1)){
     if(wasExhausted&&inFamily&&(s->age%120)==0)fprintf(stderr,"bt3: cpu retransform blocked: actor%d %d->%d (slot%d cost%d blast%d/%d can0=%d)\n",who,current,dest,k,BtlParam_GetSlotCost(c,k),ct_read(g,20),ct_read(g,24),BtlAct_CanTransform(c,k,0,1));
     continue;
    }
   }
   if(!wasExhausted&&tier==0&&(s->triedSlot&(1u<<(k&3))))continue;
   {extern int Port_ModelBroken(int,int);extern int Port_Beta8TransformCostume(int,int,int); /* round 64: a form whose model was refused */
    if(Port_ModelBroken(dest,Port_Beta8TransformCostume(current,BtlMember_GetActive(c)->costume,dest)))continue;}
   pw=Port_CharaPowerValue(dest,BtlMember_GetActive(c)->costume);
   {int fr=ct_form_fragile(dest); /* Round 27am */
   if(jump&&!wasExhausted&&dt>=3&&dt>tier+1&&ct_read(g,12)<20000&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1))continue; /* heavy-drain jump on low ki */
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
  if(best<0&&urgent&&(s->age%150)==0){ /* round 27: only fighters that have forms at all say so (Raichi, Gast... spammed it) */
   static int nuSaid[CT_N];extern int Port_LycheeGhost(int);BtlActJMember*lm=BtlMember_GetActive(c);int lf=0,lt=-1,lj,lf2,lt2,higher=0;
   if(lm&&Port_CpuFormTier(lm->chara,&lf,&lt)&&lf>0)for(lj=0;lj<1024&&!higher;lj++)if(Port_CpuFormTier(lj,&lf2,&lt2)&&lf2==lf&&lt2>lt)higher=1;
   int fk,anyForm=(!lm||lm->chara==277||lm->chara==754||Port_LycheeGhost(who)||(lf>0&&!higher))?1:0;
   if(anyForm)anyForm=-1; /* -1: stay quiet */
   for(fk=0;fk<4&&!anyForm;fk++){int fd=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,fk,BtlParam_GetSlotId(c,fk));if(fd>=0&&fd<1024&&fd!=255&&fd!=current)anyForm=1;}
   if(anyForm>0&&nuSaid[who]!=current+1&&(nuSaid[who]=current+1))fprintf(stderr,"bt3: cpu transform blocked: actor%d urgent (%lld vs %lld, hp %d%%) but no usable slot\n",who,ownPow,threatPow,ownHpPct);}
  if(best<0&&s->triedSlot){s->triedSlot=0;return -1;}
  if(best>=0){
   /* Round 9b: the same transformation from the same form chosen again means the last attempt never landed;
      after 4 picks back off ~10 s instead of re-queuing it every few ticks. */
   {extern int Port_FormPresentationOwner(void);int po=Port_FormPresentationOwner(); /* Round 29c: another fighter's transformation is on screen: */
    if(po>=0&&po!=who&&s->failFrom==current){s->triedSlot=0;return -1;}}           /* wait for it, it is no failed try (Raditz, Goku: 10 s late) */
   if(s->failFrom==current){if(++s->failCount>=4)/* any destination: alternating two targets that never land also counts */{s->failCount=0;s->nextTransform=s->age+300;
     fprintf(stderr,"bt3: cpu transform: actor%d %d->%d did not land 4 times, backing off\n",who,current,bestDest);return -1;}}
   else{s->failDest=bestDest;s->failFrom=current;s->failCount=1;}
   if(tier==0)s->lastBaseSlot=best;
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
 if(ea==0x38&&la!=0x38)s->r70GuardAt=now; /* round 70: how long the rival has been guarding */
 if(la!=ea&&i<CT_N){int pc=ct_r69_cls(la),cc=ct_r69_cls(ea);if(pc!=cc)ai_bigram_record(sCtBig[i],pc,cc);} /* round 69 */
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
 if(BtlAct_IsTechniqueId(la)&&!BtlAct_IsTechniqueId(ea)&&!ct_in_hitstun(ea))ct_open_window(s,1,24);       /* technique end */
 else if(ea>=0xE1&&ea<=0xE5&&!(la>=0xE1&&la<=0xE5))ct_open_window(s,2,24);                               /* getting up */
 else if(la==0x34&&ea!=0x34&&ct_idle_act(ea)&&d<=20.0f)ct_open_window(s,3,18);                         /* whiffed rush dash */
 else if(ea==0xEA&&la!=0xEA)ct_open_window(s,5,30);                                                    /* guard crash */
 else if(em->chara!=s->eChara&&Port_WasActorExhausted(tgt))ct_open_window(s,6,45);                     /* foe collapsed out of a form */
 else if(ea==0x37&&d>(Port_Setting("cpu_expert_punish",1)?15.0f:35.0f)){if(s->winKind!=4||now>=s->winClose)ct_open_window(s,4,45);else s->winClose=now+10;} /* charging (Round 27aj: mid range too) */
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
/* Defence and punish reactions are scheduled with a human delay; the target is re-checked when they fire. */
static void ct_react_detect(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int ea=s->eAct,la=s->eLastAct,delay,miss,pct,cid=m->chara,charAi=Port_Setting("cpu_character_ai",1);
 if(s->reactKind)return;
 if(s->winNew&&Port_Setting("cpu_punish_windows",1)&&ct_due(s->punishCd)){
  pct=ct_md(i)?100:ct_band_pct(i)*(s->aggr+40)/100;
  if(charAi&&cid==425&&Port_ActorEgo(i)>=80)pct=100;
  if(s->trait&CT_TR_COUNTER)pct+=25; /* Round 20: counter-punchers live for the opening */
  if(ct_chance(i,0x9A1u+(unsigned)s->winNew,pct)){
   delay=ct_reaction_delay(i,&miss);if(s->winNew==2&&delay<12)delay=12; /* arrive in the last ticks of getting up */
   if(!miss&&s->winClose-ct_now()>=delay+6){s->reactKind=3;s->reactDue=ct_now()+delay;return;}
  }
  s->punishCd=ct_now()+ct_jit(i,0x9A2u,20);
 }
 if(!Port_Setting("cpu_defense_mix",1)||!ct_due(s->defenseCd))return;
 if(ct_melee_act(ea)&&s->d<=12.0f&&(s->closing>0.05f||s->d<=6.0f)&&!(ea==s->defSeenAct&&s->tgt==s->defSeenTgt)){
  s->defSeenAct=ea;s->defSeenTgt=s->tgt;
  if(ct_r29_tank(i,s->tgt,(ea>=0xB4&&ea<=0xB6)?3:2)){s->stTank++;return;} /* Round 29: no read against a hit that cannot flinch me */
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  if(charAi){
   if(cid==425){int ego=Port_ActorEgo(i);if(ego<50)pct/=2;else if(ego>=80)pct=pct*6/10;} /* UE Vegeta: tanks for ego, then trades */
   if(ct_is_bergamo(cid)&&Port_ActorBergamoStacks(i)<40)pct=pct*3/10;                    /* Bergamo eats hits early */
   if(ct_is_gomah(cid)&&Port_ActorGomahAdapt(i)<120&&s->hpPct>40)pct=pct*4/10;          /* Gomah adapts by taking hits */
  }
  pct+=s->hurtBy[0]>s->hurtBy[1]?(s->hurtBy[0]>12?20:s->hurtBy[0]):0; /* Round 11: rushes keep landing: guard them more */
  if(ct_r29_gap(i))pct+=30; /* Round 29: an outmatched fighter lives on evasion */
  if(!ct_chance(i,0xDE1u,pct))return;
  delay=ct_reaction_delay(i,&miss);if(miss){s->defenseCd=ct_now()+delay;return;}
  s->reactKind=1;s->reactDue=ct_now()+delay;return;
 }
 if(BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la)){
  if(ct_r29_tank(i,s->tgt,4)){s->stTank++;return;} /* Round 29: full armour shrugs off beams too */
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  pct+=s->hurtBy[1]>s->hurtBy[0]?(s->hurtBy[1]>12?20:s->hurtBy[1]):0; /* Round 11: beams keep landing: dodge them more */
  if(!ct_chance(i,0xDE2u,pct))return;
  delay=ct_reaction_delay(i,&miss);if(miss){s->defenseCd=ct_now()+delay;return;}
  s->reactKind=2;s->reactDue=ct_now()+delay;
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
static void ct_punish(BtlActJChr *c,int i,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int cid=m->chara,ki=ct_read(g,12),charAi=Port_Setting("cpu_character_ai",1);
 if(charAi){
  if(ct_is_hakai(cid)&&(s->eAct==0xEA||s->eHpPct<20)&&ct_super(c,i,1)){fprintf(stderr,"bt3: cpu brain: actor%d hakai finisher\n",i);return;}
  if(ct_is_bergamo(s->eChara)&&ct_band(i)>=2&&ki>=CT_KI_RESERVE&&ct_super(c,i,0))return;   /* burst Bergamo down before he stacks */
  if(ct_is_gomah(s->eChara)&&ct_band(i)>=2&&ki>=CT_KI_RESERVE&&ct_super(c,i,0))return;     /* and Gomah before he adapts */
  if(!Port_IsBeta25()&&cid==599&&kind==4&&s->d>35.0f&&ct_hold(i,CT_BTN_BLAST,20,35,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT))return; /* Granolah snipes a charging foe */
 }
 if((ct_md(i)&&s->eHpPct<25)||(ct_band(i)>=2&&(s->plan==3||kind==6)&&s->eHpPct<40)){if(ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){fprintf(stderr,"bt3: cpu brain: actor%d %s into window%d\n",i,s->supK==0?"ultimate":"super",kind);return;}}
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
 if(!en||BtlChar_IsDead(en)||ct_in_hitstun(act)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||ct_hold_active(i))return;
 ea=BtlAct_GetCurrent(en);
 if(kind==1){ /* incoming melee: guard hold / vanish step / side step */
  int wg,wv,wsd,r,done=0;
  if(!ct_melee_act(ea)||s->d>14.0f)return;
  if(ct_md(i)){wg=55;wv=30;wsd=15;}else{wg=60;wv=10+5*ct_band(i);wsd=40-wv;}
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
  if(!BtlAct_IsTechniqueId(ea))return;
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
  if(Port_Setting("cpu_beam_clash",1)&&!(ea>=0x11B&&ea<=0x120)&&s->d>12.0f&&s->d<clashReach&&ki>=30000&&!ct_is_moro(cid)
     &&mutual){
   static const int bp[5]={10,30,45,55,65};static const int sl[3]={3,2,4};
   BtlActJMember *em=BtlMember_GetActive(en);long long myP=Port_CharaPowerValue(cid,m->costume),enP=em?Port_CharaPowerValue(em->chara,em->costume):0;
   int pct=bp[ct_band(i)],k2;
   if(myP>0&&enP>0){if(myP*2>=enP&&enP*2>=myP)pct+=15;else if(myP*3<enP)pct-=20;}
   if(s->plan==4)pct-=10;if(s->hpPct<=20)pct-=15;
   if(s->trait&CT_TR_PROUD)pct+=20;else if(s->trait&CT_TR_ZONER)pct+=10; /* Round 20: the proud meet a beam head-on */
   if(ct_chance(i,0xBC1u,pct))for(k2=0;k2<3;k2++)if(BtlAct_CanUseTechnique(c,sl[k2])){int ta=BtlAct_GetTechniqueAction(c,sl[k2]);
    if(ta>=0x11B&&ta<=0x120)continue;
    BtlAct_SetQueue(c,0,ta);ct_note(i,0x106);s->defenseCd=now+ct_jit(i,0xBC2u,90);
    fprintf(stderr,"bt3: cpu beam clash: actor%d answers actor%d's beam with slot%d (d=%d, %d%%)\n",i,s->tgt,sl[k2],(int)s->d,pct);
    return;}
  }}
  /* Round 27aj (SuperCombo BT3 Defense; very hard CPU footage): every rush-type Blast 2 crushes a guard, so a
     rush super coming in close is vanished (ki allowing) or stepped around, never guarded. */
  if(ea>=0x11B&&ea<=0x120&&s->d<=30.0f&&cid!=277&&Port_Setting("cpu_expert_defense",1)){
   int v=ki>=CT_KI_RESERVE?ct_pick_vanish(i):-1;s->beamSide^=1;
   if(!(v>=0&&ct_queue(c,i,v))&&!ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);
   fprintf(stderr,"bt3: cpu brain: actor%d slips actor%d's rush super (%s)\n",i,s->tgt,v>=0?"vanish":"side step");
   s->defenseCd=now+ct_jit(i,0xDF4u,60);return;}
  if(s->d<=40.0f&&cid!=277&&ct_r29_gap(i)){s->beamSide^=1; /* Round 29: outmatched: step around the beam, no guard */
   if(ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_r29_evaded(i,g);else ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);
   s->defenseCd=now+ct_jit(i,0xDF3u,60);return;}
  if(s->d>40.0f){s->beamSide^=1;if(!(ki>=CT_KI_RESERVE&&ct_queue(c,i,s->beamSide?0x21:0x22)))ct_queue(c,i,s->beamSide?0x1C:0x1D);}
  else if(s->d>25.0f){s->beamSide^=1;if(!ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END);}
  else{
   BtlActJMember *em=BtlMember_GetActive(en);long long myP=Port_CharaPowerValue(cid,m->costume),enP=em?Port_CharaPowerValue(em->chara,em->costume):0;
   int comparable=myP>0&&enP>0&&myP*2>=enP&&enP*2>=myP;
   (void)comparable;ct_guard(c,i,120,120,CT_HOLD_UNTIL_ENEMY_TECH_END); /* Round 19: the clash answer is above; otherwise guard */
  }
  s->defenseCd=now+ct_jit(i,0xDF3u,60);
  return;
 }
 if(kind==3){ /* punish window */
  if(!ct_window_open(i)||!ct_idle_act(act))return;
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
  if(dest!=destId||!Port_IsFormAllowed(m->chara,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,1,1))continue;
  r=BtlAct_QueueTransform(c,k);Port_CpuTacticsQueued(c,k,r);
  if(r){fprintf(stderr,"bt3: cpu brain: actor%d transforms %d->%d (slot%d)\n",who,m->chara,destId,k);return 1;}
 }
 return 0;
}
/* P2: character mechanics that are not reactions. */
static void ct_char_ai(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int cid=m->chara,now=ct_now(),ki=ct_read(g,12);
 if(!Port_Setting("cpu_character_ai",1))return;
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
 if(cid==426||cid==355||cid==357){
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
 /* Round 27: Ginyu bodies. The native Ginyu (86) uses his ultimate (the Body Change cinematic) when <=35% health,
    outpowered x1.5 or after a 20% burst in 3 s. Cold = Ginyu and Tagoma Traje 3 swap with a grab (the Moro 73 way):
    no plain grabs (a queued grab is dropped) unless the swap would fire; when it would, they close in and grab. */
 if(cid==86&&i<CT_N){
  static int sBcHp[CT_N][4],sBcAt[CT_N];int hpNow=g->health,hpMax=ct_read(g,4),burst=0,k2;
  if(now-sBcAt[i]>=30||now<sBcAt[i]){for(k2=3;k2>0;k2--)sBcHp[i][k2]=sBcHp[i][k2-1];sBcHp[i][0]=hpNow;sBcAt[i]=now;}
  if(hpMax>0&&sBcHp[i][3]>hpNow)burst=(sBcHp[i][3]-hpNow)*100/hpMax;
  if(ct_due(s->charCd)&&ct_free(c,i)){
   long long mp=Port_ActorEffectivePower(i),ep=(s->tgt>=0&&s->tgt<12)?Port_ActorEffectivePower(s->tgt):0;
   if(s->hpPct<=35||(mp>0&&ep*2>=mp*3)||burst>=20){
    if(BtlAct_CanUseTechnique(c,4)){BtlAct_SetQueue(c,0,BtlAct_GetTechniqueAction(c,4));ct_note(i,0x106);s->charCd=now+300;
     fprintf(stderr,"bt3: cpu brain: actor%d goes for the body change (hp %d%%, burst %d%%)\n",i,s->hpPct,burst);return;}
    if(ct_charge(c,i,45,90,CT_HOLD_CANCEL_ON_HIT,0)){s->charCd=now+30;return;}
   }
  }
 }
 {extern int Port_BodyChangeSoul(int);if(cid!=86&&i<CT_N&&Port_BodyChangeSoul(i)){ /* Round 27: Ginyu's soul, in any body */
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
static int sCtMpSpend=150; /* round 65: measured MAX POWER drain, ki per tick */
static void ct_maxpower(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),band=ct_band(i),held,good;static const int pct[5]={0,0,30,45,70};
 if(!BtlChar_TestFlag(c,6)){if(s->mpAt&&!s->mpUsed)fprintf(stderr,"bt3: cpu brain: actor%d's MAX POWER faded unused (ki %d, ultimate costs %d)\n",i,ct_read(g,12),BtlSuper_GetKiCost(c,4));s->mpAt=0;s->mpUsed=0;return;}
 if(!s->mpAt){s->mpAt=now?now:1;s->mpUsed=0;s->mpCd=now+10;s->mpRushSaid=0;s->mpKi0=ct_read(g,12);}
 /* Round 65 (log: 35 of 81 MAX POWER faded unused, entered with the ki for the ultimate: MAX POWER drains it). The drain
    is measured (ki lost per tick, all fighters); when the ki is about to fall under the ultimate's cost, the
    ultimate goes now, unless into a closed guard or out of reach (then it is let go). */
 {int held0=now-s->mpAt,ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4),ua=BtlAct_GetTechniqueAction(c,4),urush=ua>=0x11B&&ua<=0x120;
  if(held0>=30&&s->mpKi0>ki){int sp=(s->mpKi0-ki)/held0;if(sp>0)sCtMpSpend=(sCtMpSpend*7+sp)/8;}
  if(band>=2&&!s->mpUsed&&s->sensed&&s->tgt>=0&&uc>0&&ua>0&&ct_free(c,i)&&BtlAct_CanUseTechnique(c,4)&&!Port_TechBanned(i,ua)&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)
     &&ai_maxpower_fire_now(ki,uc,sCtMpSpend,s->eAct>=0xF0&&s->eAct<=0xF3,(int)s->d,urush?16:45)&&ct_r29_super_ok(i,1)){
   BtlAct_SetQueue(c,0,ua);ct_note(i,0x106);s->mpUsed=1;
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
   if(fair&&s->d<=reach&&ct_r29_super_ok(i,1)){BtlAct_SetQueue(c,0,ua);ct_note(i,0x106);s->mpUsed=1;
    if(s->tgt>=0&&s->tgt<BtlChar_GetCount()){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;if(eg){s->supAt=now?now:1;s->supK=0;s->supLast=1;s->supHp=eg->health;if(s->supTry[0]<60000)s->supTry[0]++;}}
    fprintf(stderr,"bt3: cpu brain: actor%d fires its ultimate early in MAX POWER (d=%d, target %d%%, %d s, %s)\n",i,(int)s->d,s->eHpPct,held/30,s->backSeen?"back turned":ct_in_hitstun(s->eAct)?"reeling":s->eAct==0x37?"charging":"open");return;}
  /* Round 72 (log: 10/12 post-r71 MAX POWER faded unused with ki < ultimate cost): spend it on Blast 2 / close-in rush. */
  if(ai_maxpower_fallback_b2(held,ki,uc)&&!ct_flying(s->eAct)&&!ct_is_down(s->eAct)){
   if(ct_super(c,i,0)){s->mpUsed=1;fprintf(stderr,"bt3: cpu brain: actor%d spends MAX POWER on Blast 2 (ki %d < ult %d, d=%d)\n",i,ki,uc,(int)s->d);return;}
   if(s->d>12.0f&&s->d<=60.0f&&ct_due(s->mpRushCd)){s->mpRushCd=now+20;ct_queue(c,i,0x34);return;}}}}
 }
 good=(ct_in_hitstun(s->eAct)&&!ct_flying(s->eAct)&&s->d<=18.0f)
      ||(BtlAct_IsTechniqueId(s->eAct)&&s->d>=20.0f&&s->d<=70.0f)||(held>=270&&s->d<=25.0f&&!ct_melee_act(s->eAct)&&!ct_flying(s->eAct))
      ||(s->eHpPct<15&&s->d<=25.0f&&!ct_melee_act(s->eAct)&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_is_down(s->eAct)); /* Round 28: a rival at its end */
 if(!good){ /* Round 28: no opening yet: a Violent Rush up close (MAX POWER's own rush), a dash in from mid range */
  int kiOk;{int ki=ct_read(g,12),uc=BtlSuper_GetKiCost(c,4);kiOk=uc<=0||ki>=uc+15000;} /* Round 54: never into the ultimate's ki */
  if(s->d<=12.0f&&kiOk&&ct_due(s->mpRushCd)&&ct_r28_may_melee(i)){s->mpRushCd=now+ct_jit(i,0x28A1u,60);if(ct_press(i,CT_BTN_RUSH,6)&&!s->mpRushSaid++)fprintf(stderr,"bt3: cpu brain: actor%d presses a Violent Rush in MAX POWER\n",i);}
  else if(s->d>12.0f&&s->d<=60.0f&&ct_due(s->mpRushCd)){s->mpRushCd=now+ct_jit(i,0x28A2u,45);ct_queue(c,i,0x34);}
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
 {int lim=ct_band(i)>=4?18:ct_band(i)>=3?30:60;if(s->d>200.0f&&ct_band(i)>=2)lim=10;else if(s->d>25.0f&&ct_band(i)>=3)lim=ct_band(i)>=4?18:30;else if(s->d>60.0f)lim=lim*2/3;if(now-s->r41IdleAt<lim)return;} /* Round 72: less idle in mid-range */
 s->r41IdleAt=now?now:1;s->r41IdleN++;
 if(s->d>12.0f){if(ct_band(i)>=3&&s->d<=60.0f&&ct_chance(i,0x52A1u+(unsigned)s->r41IdleN,40))ct_press(i,CT_BTN_BLAST,3);else ct_queue(c,i,0x34);}
 else if(ct_r28_may_melee(i))ct_press(i,CT_BTN_RUSH,6);else ct_queue(c,i,0x34);
 if(s->r41IdleSaid<8){s->r41IdleSaid++;fprintf(stderr,"bt3: cpu idle: actor%d stood still 2 s (d=%d): %s\n",i,(int)s->d,s->d>12.0f?"dashes in":"attacks");}
}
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
  if(near>=Port_Setting("cpu_group_swarm_cap",3))return;} /* Round 29: three allies on one rival are enough */
 /* flank finished: the back is turned to me while the ally keeps it busy */
 if(s->flankUntil&&now<s->flankUntil+30&&s->d<=16.0f&&Port_ActorBackTurnedTo(s->tgt,i)&&ct_free(c,i)){
  s->flankUntil=0;s->cbForce=1;
  if(ct_combo_pick(c,i,ct_read(g,12)))fprintf(stderr,"bt3: cpu group: actor%d reaches actor%d's back while ally actor%d holds its front\n",i,s->tgt,ally);
  s->cbForce=0;return;}
 if(now<s->flankUntil)return;
 /* relay: the shared target is reeling from the ally's hits and within my reach */
 if(ct_due(s->relayCd)&&s->d<=12.0f&&ct_in_hitstun(BtlAct_GetCurrent(tc))&&ct_free(c,i)){
  s->relayCd=now+ct_jit(i,0xB31u,120);
  if(ct_chance(i,0xB32u,relayPct[band])){s->cbForce=1;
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
/* Round 27an: did that Blast 2 land? The target losing 2% of its health within 2.5 s counts as a hit. */
static void ct_super_eval(int i){CtBrain *s=&sCtB[i];BtlActJChr *en;BtlActJGauge *eg;int now=ct_now(),max,hit;
 if(!s->supAt)return;
 en=(s->tgt>=0&&s->tgt<BtlChar_GetCount())?BtlChar_Get(s->tgt):0;eg=en?BtlMember_GetActiveGauge(en):0;
 if(!eg){s->supAt=0;return;}
 max=ct_read(eg,4);hit=max>0&&s->supHp-eg->health>=max/50;
 if(!hit&&now-s->supAt<150)return;
 if(hit&&s->supOk[s->supK]<60000)s->supOk[s->supK]++;
 if(!hit)s->r44SupMissAt=now?now:1; /* Round 44a: a missed super is not thrown again at once (3 s) */
 fprintf(stderr,"bt3: cpu super: actor%d's %s (slot%d) %s (%d of %d this fight)\n",i,s->supK==0?"Ultimate":"Blast 2",s->supK==0?4:s->supK==1?3:2,hit?"landed":"missed",s->supOk[s->supK],s->supTry[s->supK]);
 s->supAt=0;}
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
  else if(cl==4&&s->d<=12.0f&&(thr||corner||ct_in_hitstun(s->eAct))){want=k;w=4;}
  else if(cl==5&&s->d>12.0f&&s->d<50.0f&&s->eHpPct>20&&(s->plan==1||s->plan==3||corner||!ct_due(s->rageUntil)||(s->plan==0&&(!s->boostAt||now-s->boostAt>=600||now<s->boostAt)))){want=k;w=5;}
  else if(cl==6&&((corner&&s->d<=20.0f)||(s->d>40.0f&&(ct_in_hitstun(s->eAct)||s->eAct==0x37)))){want=k;w=6;}
  else if(cl==0&&s->d<=25.0f&&(thr||corner)&&ct_chance(i,0xB12u,60)){want=k;w=0;}}
 if(want<0)return;
 s->b1SlotCd[want]=now+ct_jit(i,0xB11u,w==1?600:(w==4||w==0)?450:900);s->b1Cd=now+ct_jit(i,0xB13u,150);
 act=BtlAct_GetSkillAction(c,want);BtlAct_SetQueue(c,0,act);ct_note(i,act);s->stB1++;s->b1Use[want]++;s->b1Last=want+1;if(w==3||w==5)s->boostAt=now?now:1;
 fprintf(stderr,"bt3: cpu brain: actor%d uses Blast 1 slot%d %s (%s)\n",i,want,kB1Kind[ct_b1_class(c,want)],why[w]);
}
/* Ki economy: MAX POWER far away with full ki and a stock; idle breathing (charge) when ahead and far. */
/* Round 44a (r42 logs: 25 MAX POWER faded unused, some entered with 20000 or 70000 ki for an 80000 ultimate): MAX POWER
   is charged for only when this fighter's full ki pays its ultimate and the ultimate can be used at all. */
static int ct_mp_payable(BtlActJChr *c,BtlActJGauge *g,int i){
 int uc=BtlSuper_GetKiCost(c,4),km=ct_read(g,16),ua=BtlAct_GetTechniqueAction(c,4);CtBrain *s=&sCtB[i];
 /* Round 65: a full ki that only just pays the ultimate is gone in the 1.5 s MAX POWER needs to find a window (drain
    measured): such a fighter keeps its stocks unless the rival is close and open. */
 if(uc>0&&ua>0&&km>=uc&&!Port_TechBanned(i,ua)&&(ai_maxpower_ok(km,uc,sCtMpSpend,45)||(s->sensed&&s->d<=45.0f&&(s->eAct==0x37||s->backSeen||ct_in_hitstun(s->eAct)))))return 1;
 if(!s->r44MpSaid){s->r44MpSaid=1;fprintf(stderr,"bt3: cpu brain: actor%d keeps its stocks: MAX POWER would not pay its ultimate (ki max %d, ultimate %d)\n",i,km,uc);}
 return 0;}
static void ct_economy(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),kiFull;
 if(!ct_free(c,i)||s->reactKind)return;
 kiFull=BtlMember_IsKiFull(c);
 /* Round 27al: a stock is kept for an evasion / healing Blast 1 (pros keep 1..5): MAX POWER then needs two,
    unless finishing. */
 if(ct_band(i)>=2&&kiFull&&ct_read(g,20)>=((Port_Setting("cpu_expert_b1",1)&&s->plan!=3&&ct_b1_keep(c))?200000:100000)&&s->d>50.0f&&!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_charge_safe(i)&&ct_mp_payable(c,g,i)){
  s->maxPowerCd=now+ct_jit(i,0xEC1u,450);
  if(ct_charge(c,i,60,120,CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))fprintf(stderr,"bt3: cpu brain: actor%d charges to MAX POWER\n",i);
  return;}
 /* Round 27at: with 3 stocks or more and the target under 40% at mid / long range, MAX POWER is gone for to finish
    with the ultimate (ki need not be full: the charge is held longer). */
 if(ct_band(i)>=2&&!s->r41NoReach&&ct_read(g,20)>=300000&&s->sensed&&s->eHpPct<40&&s->d>35.0f&&!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_charge_safe(i)&&ct_mp_payable(c,g,i)){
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
 cnt=ct_read(c,0x998);myPow=Port_CharaPowerValue(am->chara,am->costume);
 if(s->tgt>=0){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJMember *em=en?BtlMember_GetActive(en):0;if(em)enPow=Port_CharaPowerValue(em->chara,em->costume);}
 for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int tMax,pct;long long p;
  if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;tMax=ct_read(tg,4);if(tMax<=0)continue;
  pct=(int)((long long)tg->health*100/tMax);p=Port_CharaPowerValue(tm->chara,tm->costume);
  if(s->hpPct<35){if(pct>60&&pct>bestPct){bestPct=pct;want=n;}}
  /* Round 27ao (team play guides: rotate at orange, not red): Hard and up tag a fresh partner in below 45% health,
     and a draining form about to collapse (under 15% stamina) hands over to a partner instead of losing the form. */
  else if(Port_Setting("cpu_team_rotation",1)&&ct_band(i)>=3&&s->hpPct<45&&s->plan!=3&&pct>=70&&pct>bestPct){bestPct=pct;want=n;}
  else if(Port_Setting("cpu_team_rotation",1)&&ct_band(i)>=2&&s->plan!=3&&Port_FormDrainActive(i)&&Port_FormStaminaOf(i)>=0&&Port_FormStaminaOf(i)<15000
          &&pct>=50&&pct>bestPct){bestPct=pct;want=n;}
  else if(!ct_due(s->enemyTfUntil)&&enPow>0&&myPow>0&&pct>=40&&p*10>=myPow*13&&p>bestPow&&s->hpPct<=s->eHpPct+10){bestPow=p;want=n;}
 }
 if(want>=0&&BtlMember_SetSwitchTarget(c,want)&&BtlAct_QueueSwitch(c)){s->tagCd=now+ct_jit(i,0x7A61u,600);s->enemyTfUntil=0;fprintf(stderr,"bt3: cpu brain: actor%d tags member%d in (%s)\n",i,want,s->hpPct<35?"hurt":"counter-pick");}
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
 else if(tgt>=0&&mp>0&&ep>=mp*2&&s->hpPct<=60&&s->hpPct<s->eHpPct+15&&!ct_can_reach_power(c,ep))plan=4; /* Round 16: outclassed, no form left: play it safe, wait for openings */
 else if(tgt>=0&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(tgt)&&mp>0&&ep>=mp+mp/3&&ep<=mp*2&&s->hpPct>=35&&!ct_can_reach_power(c,ep)&&!ct_outnumbered(i))plan=2; /* bait only 1v1, a moderate gap, and no form reaches the foe */
 else if((tgt>=0&&Port_WasActorExhausted(tgt))||ct_is_gomah(s->eChara)||ct_is_bergamo(s->eChara)||
         s->hpPct>=s->eHpPct+((s->trait&CT_TR_COUNTER)?30:(s->trait&CT_TR_RELENTLESS)?10:20)||(s->moodState>0&&s->hpPct>=s->eHpPct))plan=1; /* Round 20: style and confidence set the bar */
 /* Round 11: team play. An ally that is charging, or badly hurt, under the same foe's pressure: press that foe so
    the ally gets room (cover). */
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
 if(!s->r28At){s->r28At=now?now:1;s->stLastHp=g->health;s->stLastChara=m->chara;s->tfMark=g->health;s->tfMarkAt=now;}
 s->stBand=ct_band(i);
 /* Round 34: a form change rescales the health: not damage taken (the report said 1453%) */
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
 a=Port_CharaPowerValue(mm->chara,mm->costume);b=Port_CharaPowerValue(em->chara,em->costume);return a>0&&b>0&&a>=b*2;}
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
 if(!Port_Setting("cpu_full_arsenal",1)||!ct_due(s->arsCd))return;
 s->arsCd=now+ct_jit(i,0x2A01u,band>=3?60:band==2?90:150);
 deny=!ct_r28_may_melee(i);
 {float nearD=ct_r28_nearest(i);int mp=BtlChar_TestFlag(c,6);
 /* Round 28c (B): in MAX POWER the ki is kept for the ultimate: no volleys; with too little ki for it, a charge
    only when nobody is within 30 */
 if(mp){int uc=BtlSuper_GetKiCost(c,4);
  /* Round 41: Jaco charged at 95000 of 100000 forever (his ki tops out under his ultimate's cost); the others stood
     still for the last 0.2..5%. A charge that raised nothing marks the ultimate out of reach for the fight. */
  if(s->kiTryAt&&now-s->kiTryAt>=40&&now-s->kiTryAt<=200&&ki<=s->kiTryKi&&ki<uc){if(++s->r41KiStuck>=2&&!s->r41NoReach){s->r41NoReach=1;fprintf(stderr,"bt3: cpu brain: actor%d's ki stops at %d, under its ultimate (%d): no more charging for it this fight\n",i,ki,uc);}}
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
 /* Round 28c (C): step in. Pressing, finishing, enraged, cornered, relentless or far stronger fighters with a free
    turn dash in from 10..20 and start the combo from 10 (logged: Freezer fired volleys at 16-17 units, no combo) */
 if(band>=2&&!deny&&ct_due(s->engageCd)&&Port_Setting("cpu_engage",1)&&s->d<=20.0f){
  int want=s->plan==1||s->plan==3||!ct_due(s->rageUntil)||corner||(s->trait&CT_TR_RELENTLESS)||ct_r28_dominant(i,c);
  if(want){s->engageCd=now+ct_jit(i,0x2A06u,60);
   if(s->d<=10.0f){s->cbForce=1;if(ct_combo_pick(c,i,ki))s->stEngage++;s->cbForce=0;return;}
   if(ct_queue(c,i,0x34)){s->stEngage++;return;}}}
 /* ki volleys from 20 (8 while waiting a turn), keeping 30000 ki for the defence; zoners like them more */
 {static int sR72VolStreak[CT_N];
 if(ki>=30000&&s->d>=(deny?8.0f:20.0f)&&s->d<=60.0f&&!ct_threat(i)){int pct=deny?60:(s->trait&CT_TR_ZONER)?55:30;
  /* Round 72 (log: ki 26.6-30.2% vs melee 4.8-5.2%): cap consecutive volleys and force a dash-in instead of ki spam. */
  if(!deny&&!ai_volley_cap_ok(sR72VolStreak[i],band,(s->trait&CT_TR_ZONER)!=0)){sR72VolStreak[i]=0;ct_queue(c,i,0x34);return;}
  if(ct_chance(i,0x2A02u,ct_stance_pct(s,pct,1))){int shots=2+ct_rand(i,0x2A03u,band>=3?5:3);
   /* Round 67 (competitive BT3: short volleys, never long predictable ones): from Very Hard 2-3 blasts, and against a
      guard or a sway 1-2 that cut it, then the step-in comes at once. */
   if(ai_tool_ok(band,TOOL_KIBLAST_CANCEL)){shots=2+ct_rand(i,0x2A04u,2);if(s->eAct==0x38||(s->eAct>=0x20&&s->eAct<=0x24)){shots=1+ct_rand(i,0x2A05u,2);s->engageCd=0;}}
   if(ct_press(i,CT_BTN_BLAST,shots)){s->stVol++;if(!deny)sR72VolStreak[i]++;ct_note(i,0x2B);
    if(s->volSaid<30){s->volSaid++;fprintf(stderr,"bt3: cpu brain: actor%d fires a ki volley (%d blasts, d=%d)%s\n",i,shots,(int)s->d,deny?" while waiting its turn":"");}
    return;}}}}
 /* a charged ki blast from range */
 if(ki>=35000&&s->d>40.0f&&s->d<=80.0f&&ct_chance(i,0x2A04u,(s->trait&CT_TR_ZONER)?35:15)&&ct_hold(i,CT_BTN_BLAST,18,32,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT)){
  s->stVol++;if(s->volSaid<30){s->volSaid++;fprintf(stderr,"bt3: cpu brain: actor%d fires a charged ki blast (d=%d)\n",i,(int)s->d);}return;}
 /* active approach from further out (28g) */
 if(!deny&&band>=2&&(s->plan==1||s->plan==3||!ct_due(s->rageUntil)||corner||(s->trait&CT_TR_RELENTLESS))&&s->d>20.0f&&s->d<=55.0f&&ct_chance(i,0x2A05u,40))ct_queue(c,i,0x34);}}
/* Round 43: every hit credited to the fighter who made it, from the game's damage call (btl_char_member.c): melee,
   ki blasts, beams and ultimates alike (the old estimate only counted the rival's health lost while this fighter
   was in a blow or a technique near him: beams and volleys landing later were lost, 3567% dealt against 9192%
   taken over 152 fighters). stDmgK keeps the split by source for the report and the learning. */
void Port_CpuCreditDamage(int owner,int victim,int amount,int maxHp){
 int pm,a,k;BtlActJChr *c;
 if(owner<0||owner>=CT_N||owner==victim||amount<=0||maxHp<=0)return;
 pm=(int)((long long)amount*1000/maxHp);if(pm<=0)pm=1;
 sCtB[owner].stDealt+=pm;
 c=owner<BtlChar_GetCount()?BtlChar_Get(owner):0;a=c?BtlAct_GetCurrent(c):0;
 k=(sCtB[owner].supAt||BtlAct_IsTechniqueId(a))?2:ct_melee_act(a)?0:1;
 sCtDmgK[owner][k]+=pm;}
/* End-of-fight report (28j): what each CPU did, from the counters kept all fight. */
static void ct_r28_report(void){int i,any=0;extern void Port_HitchFightReport(void) __attribute__((weak));
 if(sR28Reported)return;sR28Reported=1;if(Port_HitchFightReport)Port_HitchFightReport(); /* Round 29b */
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
  fprintf(stderr,"bt3: cpu report: actor%d damage by source: melee %d.%d%% ki %d.%d%% supers %d.%d%%\n",i,sCtDmgK[i][0]/10,sCtDmgK[i][0]%10,sCtDmgK[i][1]/10,sCtDmgK[i][1]%10,sCtDmgK[i][2]/10,sCtDmgK[i][2]%10);}}
static void ct_brain_tick(void){
 int i,n=BtlChar_GetCount();
 /* Round 28c (G): a marker at the start, and the report once one team alone stands for 3 s */
 if(n>0&&!sR28Started){extern void Port_HitchFightReset(void) __attribute__((weak));sR28Started=1;qt_reset();memset(sCtBig,0,sizeof(sCtBig));fprintf(stderr,"bt3: cpu fight: start (%d fighters)\n",n);if(Port_HitchFightReset)Port_HitchFightReset();}
 if(n>1&&!sR28Reported){int t,teams=0,seen[CT_N],j;
  for(t=0;t<n&&t<CT_N;t++){BtlActJChr *x=BtlChar_Get(t);BtlActJGauge *xg=x?BtlMember_GetActiveGauge(x):0;int tm;
   if(!x||BtlChar_IsDead(x)||!xg||xg->health<=0)continue;tm=Port_Team(t);
   for(j=0;j<teams;j++)if(seen[j]==tm)break;if(j==teams&&teams<CT_N)seen[teams++]=tm;}
  if(teams<=1){if(++sR28EndTicks>=90)ct_r28_report();}else sR28EndTicks=0;}
 ct_fm_track(); /* Round 27am */
 ct_r29_siege_all(); /* Round 29 */
 for(i=0;i<n&&i<CT_N;i++){
  BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g;BtlActJMember *m;CtBrain *s=&sCtB[i];
  if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){s->sensed=0;s->reactKind=0;continue;}
  g=BtlMember_GetActiveGauge(c);m=BtlMember_GetActive(c);
  if(!g||!m||g->health<=0){s->sensed=0;s->reactKind=0;continue;}
  ct_personality(i,m->chara);
  if(!Port_TargetHuman(i))ct_lrn_seed(i,m->chara); /* Round 42 */
  ct_sense(i,c,g);
  ct_r28_watch(i,c,g,m); /* Round 28 */
  if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)){s->reactKind=0;continue;}
  if(!s->sensed)continue;
  ct_plan(i,c,g,m);
  ct_react_detect(i,c,m);
  if(s->reactKind&&ct_due(s->reactDue)){int k=s->reactKind;s->reactKind=0;if(ct_now()-s->reactDue<=30)ct_react_exec(i,c,g,m,k);}
  ct_char_ai(i,c,g,m);
  ct_spacing(i,c,g,m);
  ct_super_eval(i);
  ct_maxpower(i,c,g);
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
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier||((Port_WorldFinalRank(who)||Port_WorldFinalRank(target))&&PU_AtLeastPercent(ct_battle_power(target,BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume),ct_battle_power(who,cid,BtlMember_GetActive(c)->costume),150)));
 int isEmergency = 0;
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  int maxHp = ct_read(g,4);
  if(maxHp > 0 && (long long)g->health * 100 <= (long long)maxHp * 15) isEmergency = 1;
 }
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
  if(!isEmergency && score<1 && !outmatched && (long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 }
 /* Round 18: a transformation of its own that reaches the foe comes first; a fusion is the answer when no form is
    enough (or in an emergency). */
 if(!isEmergency&&fuThreat>0&&ct_can_reach_power(c,fuThreat))return 0;
 if(!isEmergency&&Port_Setting("cpu_transform_windows",1)&&!ct_safe_window(who,target)){if(++sCtB[who].fuWait<15)return 0;}
 sCtB[who].fuWait=0;
 /* Round 18: every recipe is weighed instead of rotating through the slots (which made the first listed fusion,
    usually Gogeta, the habitual pick): the weakest result that still matches the foe, else the strongest; results
    within 15% of each other are a coin flip, so the choice is not scripted. */
 {int cSlot[3],cMem[3],cPart[3],cRes[3],nc=0,best=-1,j;long long cPow[3];
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=severeOutmatch?(2-k):((start+k)%3);
  if(!BtlAct_CanFuse(c,slot,1,0,&member)){
   if(severeOutmatch&&sCpuTactics[who].age>=90&&sCpuTactics[who].age>=sCpuDesperationStockCd[who]&&BtlAct_CanFuse(c,slot,0,0,&member)){
    int curBlast=ct_read(g,20),maxBlast=ct_read(g,24),add=curBlast+300000;
    if(add>maxBlast)add=maxBlast;
    if(ct_cheats()&&add>curBlast){*(int*)((unsigned char*)g+20)=add;sCpuDesperationStockCd[who]=sCpuTactics[who].age+240;}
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
   if(pm)r=Port_Beta8FusionResult(sm->chara,sm->costume,pm->chara,pm->costume,r);
   /* Round 25: the same fusion result twice in one match (Gogeta again after the defusion) only in an emergency */
   if(!isEmergency&&sCpuLastFuseRes[who]==r+1&&sCpuLastFuseAge[who]<=sCpuTactics[who].age)continue;
   cSlot[nc]=slot;cMem[nc]=member;cPart[nc]=partner;cRes[nc]=r;cPow[nc]=Port_CharaPowerValue(r,sm->costume);nc++;}
 }
 for(j=0;j<nc;j++){ /* weakest result that matches the foe */
  if(fuThreat>0&&cPow[j]>=fuThreat&&(best<0||cPow[j]<cPow[best]))best=j;}
 if(best<0)for(j=0;j<nc;j++)if(best<0||cPow[j]>cPow[best])best=j; /* none matches: the strongest */
 if(best>=0&&nc>1){int alt=-1;
  for(j=0;j<nc;j++)if(j!=best&&cPow[j]>0&&cPow[best]>0&&cPow[j]*100>=cPow[best]*85&&cPow[j]*85<=cPow[best]*100&&(fuThreat<=0||(cPow[j]>=fuThreat)==(cPow[best]>=fuThreat)))alt=j;
  if(alt>=0&&ct_chance(who,0xF05u,50))best=alt;}
 if(best>=0&&BtlAct_QueueFusion(c,cSlot[best],cMem[best])){sCpuFusionEval[who]=sCpuTactics[who].age+240;sCpuLastFuseRes[who]=cRes[best]+1;sCpuLastFuseAge[who]=sCpuTactics[who].age;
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
  if(ag&&!ai_vanish_chain_ok(ki,ct_read(ag,12),10)){static int saidV[CT_N];if(saidV[def]<6){saidV[def]++;fprintf(stderr,"bt3: cpu brain: actor%d does not vanish actor%d's attack: it would lose the chain (ki %d vs %d)\n",def,atk,ki,ct_read(ag,12));}return 0;}}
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
int Port_CpuBrainTarget(int who,int cur){
 static const char *const wn[6]={"closest","finishable","attacking me","reeling","back turned","covering an ally"};
 CtBrain *s;int n,k,best=-1,now,alive=0,bwhy=0;float bestSc=-1e9f,curSc=-1e9f;
 if(who<0||who>=CT_N||who>=BtlChar_GetCount()||!Port_Setting("cpu_smart_targeting",1)||!ct_gate()||Port_TargetHuman(who))return -1;
 {BtlActJChr *c=BtlChar_Get(who);if(!c||ct_read(c,0x1278)!=1||BtlChar_IsDead(c))return -1;}
 if(ct_band(who)<2)return -1;
 s=&sCtB[who];now=ct_now();n=BtlChar_GetCount();
 for(k=0;k<n&&k<CT_N;k++)if(ct_alive_enemy(who,k))alive++;
 if(alive<2){s->lockTgt=0;return -1;}
 if(s->lockTgt>0&&!ct_due(s->lockUntil)){int t=s->lockTgt-1;
  if(ct_alive_enemy(who,t)){float dt=ct_dist_ab(who,t);int brk=dt>90.0f;
   if(!brk&&dt>60.0f)for(k=0;k<n&&k<CT_N;k++)if(k!=t&&ct_alive_enemy(who,k)&&gPortTarget[k]==who&&ct_dist_ab(who,k)<=12.0f&&ct_melee_act(BtlAct_GetCurrent(BtlChar_Get(k)))){brk=1;break;}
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
  if(k==cur)sc+=15.0f;
  if(ct_r29_armor(who,k)>=2)sc-=40.0f; /* Round 29: a rival my hits cannot flinch is a poor target */
  if(s->sgOn)sc+=(float)(100-hp)*0.6f; /* Round 29: besieged: thin the swarm, the weakest first */
  for(j=0;j<n&&j<CT_N;j++)if(j!=who&&!Port_IsEnemy(who,j)&&gPortTarget[j]==k&&ct_dist_ab(j,k)<=15.0f){BtlActJChr *a=BtlChar_Get(j);if(a&&!BtlChar_IsDead(a))crowd++;}
  if(crowd>=2)sc-=12.0f*(float)(crowd-1);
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
