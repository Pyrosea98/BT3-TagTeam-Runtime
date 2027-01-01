/* Round 208: a CPU fighter whose form is locked keeps out of harm's way until he can have it back (ai_r208_shelter.h).
   Logged, in a Royal Rumble of twenty: Cabba fell to his base form at 53 %, went on to "finish" a rival at 5 %, spent his
   two Blast 1 on attacking and fell with two on him, a little before his forms were his again.
   He is steered through the input overlay (the stick is read against his own camera), so he walks, dashes and flies by the
   game's own rules: no speed, ki or armour that a player does not have. Setting cpu_shelter (1). */
#include "ai_r208_shelter.h"
extern float BtlStage_GetInnerRadius(void) __attribute__((weak)); /* (the brain's own tests have no stage) */
extern int Port_R208Lock(int) __attribute__((weak));
typedef struct R208 {AiShSt st;int side,cd,b1,hpAt,hp,said,until,runs,ticks,back,hurt,from;float x,z;} R208;
static R208 sR208[CT_N];static int sR208Now;
static int ct_r208_on(int i){int v,ph;if(!Port_Setting("cpu_shelter",1)||!Port_R208Lock)return 0;v=Port_Setting("cpu_r208_side",0);if(!v)return 1;if(v<3)return Port_Team(i)==v-1;
 ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_r208_live(int i){return i>=0&&i<CT_N&&sR208[i].st.state>SH_OFF&&sR208[i].st.state!=SH_FINISH&&ct_now()-sR208Now<3&&ct_now()>=sR208Now;}
/* what he sees, and where to go */
static void ct_r208_look(int i,BtlActJChr *c,BtlActJMember *m,AiShIn *f){
 CtBrain *s=&sCtB[i];R208 *r=&sR208[i];int k,n=BtlChar_GetCount(),foes=0,others=0;float *p=(float*)BtlChar_GetPos(c),*q,R=BtlStage_GetInnerRadius?BtlStage_GetInnerRadius():300.0f;
 long long x=0,z=0,mp=Port_ActorEffectivePower(i),best=0;(void)m;
 memset(f,0,sizeof(*f));f->lock=Port_R208Lock(i);f->band=ct_band(i);f->hp=s->hpPct;f->ehp=s->eHpPct;f->d=(int)s->d;f->d2=f->near1=9999;if(!p||f->lock<=0)return;
 f->kind=(s->trait&CT_TR_RELENTLESS)?3:(s->trait&(CT_TR_PROUD|CT_TR_ARROGANT))?2:s->baseCaution>=60?1:0;
 f->guard=ct_is_guard_act((uint16_t)s->eAct);
 for(k=0;k<n&&k<CT_N;k++){int d;long long ep;if(!ct_alive_enemy(i,k)||!(q=(float*)BtlChar_GetPos(BtlChar_Get(k))))continue;
  foes++;d=(int)ct_dist_ab(i,k);if(d<f->near1)f->near1=d;if(k!=s->tgt&&d<f->d2)f->d2=d;if(d<=14)f->near14++;if(d<=25)f->near25++;
  if(gPortTarget[k]==i){if(d<=60)f->onMe++;}else if(gPortTarget[k]>=0&&gPortTarget[k]<CT_N&&Port_IsEnemy(k,gPortTarget[k]))others++;
  ep=Port_ActorEffectivePower(k);if(ep>best&&(d<=120||k==s->tgt))best=ep;
  ai_sh_push(&x,&z,(int)(q[0]-p[0]),(int)(q[2]-p[2]),d,gPortTarget[k]==i);}
 /* somebody between me and whoever comes: a mate, or a rival who is busy with another */
 if(f->onMe)for(k=0;k<n&&k<CT_N;k++){float dk;if(k==i||BtlChar_IsDead(BtlChar_Get(k))||gPortTarget[k]==i||!(q=(float*)BtlChar_GetPos(BtlChar_Get(k))))continue;
  dk=ct_dist_ab(i,k);if(dk<30.0f||dk>160.0f)continue;x+=(int)((q[0]-p[0])*500.0f/dk);z+=(int)((q[2]-p[2])*500.0f/dk);break;}
 f->ffa=others>=2;f->wall=R>60.0f&&p[0]*p[0]+p[2]*p[2]>(R-30.0f)*(R-30.0f);
 if(mp<1)mp=1;f->ratio=best/mp>=100?10000:(int)(best*100/mp);
 ai_sh_edge(&x,&z,(int)p[0],(int)p[2],R>60.0f?(int)R:100000,r->side?r->side:1);r->x=(float)(int)x;r->z=(float)(int)z; /* (no __floatdisf in this port) */
 if(foes==1&&s->tgt>=0&&s->tgt<CT_N){R208 *o=&sR208[s->tgt];int hp=s->hpPct+s->eHpPct;
  if(ct_r208_live(s->tgt)&&(s->hpPct>s->eHpPct||(s->hpPct==s->eHpPct&&i<s->tgt))){f->rival=1;(void)o;}
  if(hp!=r->hp){r->hp=hp;r->hpAt=ct_now();}f->quiet=ct_now()>=r->hpAt?ct_now()-r->hpAt:0;}
 else r->hp=-1;}
/* a Blast 1 that helps to get away or to get well: never one to attack with */
static int ct_r208_b1(int i,BtlActJChr *c,const AiShIn *f){
 CtBrain *s=&sCtB[i];int k,now=ct_now(),act;if(!ct_due(s->b1Cd)||now<sR208[i].b1||!ct_free(c,i))return 0;
 for(k=0;k<2;k++){int cl;if(!ct_due(s->b1SlotCd[k])||BtlSkill_GetId(c,k)<=0||!ct_skill_ok(c,i,k))continue;cl=ct_b1_class(c,k);
  if(!((cl==1&&f->near1<=25&&f->onMe)||(cl==2&&f->hp<=60&&f->near1>28)||(cl==4&&f->near1<=11&&(f->near14>=2||f->wall))||(cl==6&&f->near1<=18)||(cl==0&&f->near1<=14&&f->near14)))continue;
  act=BtlAct_GetSkillAction(c,k);BtlAct_SetQueue(c,0,act);ct_note(i,act);s->stB1++;s->b1Use[k]++;s->b1Last=k+1;s->b1SlotCd[k]=now+ct_jit(i,0x208B1u,450);s->b1Cd=now+120;sR208[i].b1=now+150;
  fprintf(stderr,"bt3: cpu shelter: actor%d uses Blast 1 slot%d %s (d=%d)\n",i,k,kB1Kind[cl],f->near1);return 1;}
 return 0;}
/* 1: he is looking after himself, and the rest of the brain waits */
static int ct_shelter(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 static const char *const nm[8]={"off","breaks contact","keeps away","lets the others fight","gets ki","in a corner","waits for the form","goes for the finish"};
 CtBrain *s=&sCtB[i];R208 *r=&sR208[i];AiShIn f;int now=ct_now(),was=r->st.state,st,ki=ct_read(g,12),kx=ct_read(g,16);
 if(now<sR208Now){memset(sR208,0,sizeof(sR208));}sR208Now=now;
 if(!ct_r208_on(i)||Port_Setting("cpu_personality",1)==0){r->st.state=SH_OFF;return 0;}
 ct_r208_look(i,c,m,&f);st=ai_sh_step(&r->st,&f,now);
 if(st!=was&&was==SH_OFF&&st!=SH_OFF){r->runs++;r->from=now;r->side=(i&1)?-1:1;r->hurt=s->hpPct;ct_hold_cancel(i);
  fprintf(stderr,"bt3: cpu shelter: actor%d looks after himself: %d s without his form (hp %d%%, power x%d.%02d, %d near)\n",i,f.lock,f.hp,f.ratio/100,f.ratio%100,f.near25);}
 if(st!=was&&r->said<60){r->said++;if(was!=SH_OFF||st==SH_FINISH)fprintf(stderr,"bt3: cpu shelter: actor%d %s (d=%d, %d s left, hp %d%%)\n",i,st==SH_OFF?(f.lock<=0?"has his form again":"fights on"):nm[st],f.near1,f.lock,f.hp);}
 if(st==SH_OFF){if(was!=SH_OFF&&f.lock<=0)r->back++;return 0;}
 if(st==SH_FINISH)return 0;
 r->ticks++;
 if(now>=r->until){r->until=now+90;if(f.wall)r->side=-r->side;}
 s->plan=4;s->r41IdleAt=now?now:1;s->cbN=s->cbStep=0;s->flankUntil=0;
 ct_smart_tag(i,c,m);                                        /* a mate to hand over to comes first */
 if(s->holdButtons&&(s->holdButtons&(CT_BTN_RUSH|CT_BTN_BLAST)))s->holdButtons=0;
 s->press=0;
 if((s->holdButtons&CT_BTN_CHARGE)&&(f.near1<=22||st==SH_BREAK||st==SH_CORNER))s->holdButtons=0;
 if(ct_r208_b1(i,c,&f)||now<r->cd)return 1;
 if(!ct_free(c,i))return 1;
 if(ct_threat(i)&&f.near1<=14&&ct_chance(i,0x20801u,ct_band(i)>=4?70:ct_band(i)==3?55:35)){ct_guard(c,i,10,20,0);r->cd=now+24;return 1;}
 if(st==SH_CORNER||st==SH_BREAK){int a=ki>=CT_KI_RESERVE+10000&&f.near1<=12?0x20:st==SH_CORNER?(r->side>0?0x1C:0x1D):0x1B;if(ct_queue(c,i,a))r->cd=now+ct_jit(i,0x20802u,a==0x20?40:22);return 1;}
 if((st==SH_RECOVER||st==SH_HIDE)&&kx>0&&(long long)ki*100<(long long)kx*60&&!ct_threat(i)){if(ct_charge(c,i,24,45,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0))r->cd=now+50;return 1;}
 return 1;}
/* the stick and the buttons, every tick: away, along the edge, a dash now and then, up out of a squeeze */
static int ct_r208_steer(int i,BtlActJChr *c,unsigned *buttons,float *sx,float *sy){
 extern float BtlAct_GetHeight(void*);extern void Port_StickTowards(float,float,float,float*,float*) __attribute__((weak));
 R208 *r=&sR208[i];CtBrain *s=&sCtB[i];int st=r->st.state,now=ct_now();float h;
 if(!ct_r208_live(i)||!sx||!sy)return 0;
 *buttons&=~(CT_BTN_FACE|CT_BTN_UP|CT_BTN_DOWN|0x40u|0x80u|0x800u|0x1000u);*sx=*sy=0.0f;
 if(s->holdButtons&&now>=s->holdStart)return 0;              /* guarding or getting ki: the overlay does it */
 if(r->x==0.0f&&r->z==0.0f)return 1;
 if(Port_StickTowards)Port_StickTowards(r->x,r->z,*(float*)((unsigned char*)c+0x4A0),sx,sy);else return 1; /* (the brain's own tests have no libm) */
 h=BtlAct_GetHeight(c);
 if((st==SH_CORNER||st==SH_BREAK)&&h<60.0f)*buttons|=0x800u;else if(h>90.0f)*buttons|=0x1000u;
 if(st!=SH_RETURN&&st!=SH_HIDE&&(now+i*5)%18<2)*buttons|=0x2u; /* a dash the way he is going */
 return 1;}
/* Round 209: another fighter in this place (the Royal Rumble): the plans, the waits and the fear were the fallen one's. */
void Port_CpuFighterReplaced(int i){if(i<0||i>=CT_N)return;ct_tac_reset_one(i);sR127Wait[i]=0;sR208[i].st.state=sR208[i].st.since=sR208[i].st.seen=sR208[i].st.finish=sR208[i].st.rest=0;}
static void ct_r208_report(void){int i;for(i=0;i<CT_N;i++)if(sR208[i].runs)fprintf(stderr,"bt3: cpu shelter: actor%d: %d times, %d s, the form back %d times\n",i,sR208[i].runs,sR208[i].ticks/30,sR208[i].back);memset(sR208,0,sizeof(sR208));}
