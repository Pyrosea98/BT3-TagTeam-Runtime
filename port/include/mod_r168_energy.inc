/* Round 168: every energy attack that comes at a CPU fighter, from the pose to its end: what the fighter did, when it
   arrived and why it landed. cpu_energy_log: 0 off, 1 techniques, 2 ki blasts too.
   What it showed: the scene of a super holds its target still from the pose until the shot, and the brain forgot there
   what it had decided; the shot then lands a tick or two after he is let go. (The game reads
   nobody's buttons while he is held: a shot that lands on the first free tick cannot be guarded, by a person either.)
   cpu_energy_def (1): the decision outlives the scene, a busy fighter answers when it is free if the shot has not come
   yet, and a guard is held until the shot is over, not until the pose is. cpu_r168_side: as cpu_r167_side. */
extern void *Port_R168List(void) __attribute__((weak)); /* eft_det_a.c: this frame's records */
static void ct_react_exec(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m,int kind);
typedef struct {int open,act,start,fire,near_,contact,lastSeen,poseEnd,recs,etaFire,missMin,dStart,speed,rad,c[6],gAt,gEnd,eAt,eEnd,stun,guarding,attacking,vact,dec,decAt,doAct,hp0,lost,said,fz,cut,cl,fr,frLast,liveAt,etaNow,armed;} CtR168;
static CtR168 sR168[CT_N][CT_N][2];static int sR168Now,sR168Hp[CT_N],sR168Tal[2][2][AI_R168_CAUSES],sR168Loss[2][2][AI_R168_CAUSES];
static const char *const kR168[AI_R168_CAUSES]={"noshot","wide","dodged","guarded","turned","combo","dropped","early","pierced","notseen","dice","slip","busy","cooldown","late","attacking","onpurpose"};
static int ct_r168_on(int i){int v=Port_Setting("cpu_r168_side",0),ph;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_r168_def(int i){return Port_Setting("cpu_energy_def",1)&&Port_Setting("cpu_defense_mix",1)&&ct_r168_on(i);}
/* The technique of its target is still a danger: the pose, or a shot that can reach it. A fighter is some 20 units tall
   and his place is his feet: a shot at his chest already "passes" 10 to 14 units away. */
static int ct_r168_live(int i){CtR168 *t;int o=sCtB[i].tgt;if(o<0||o>=CT_N)return 0;t=&sR168[i][o][1];
 return t->open&&(ct_now()-t->liveAt<=2||(t->act&&!t->poseEnd));}
static CtR168 *ct_r168_open(int i,int o,int ty,int now){CtR168 *t=&sR168[i][o][ty];BtlActJGauge *g;if(t->open)return t;
 {static const CtR168 z;*t=z;}t->open=1;t->start=now;t->fire=t->contact=t->gAt=t->gEnd=t->eAt=t->eEnd=-1;t->lastSeen=now;t->liveAt=now-9;t->etaNow=AI_R168_FAR;t->missMin=99999;t->etaFire=-1;t->dStart=(int)sCtB[i].d;
 g=BtlMember_GetActiveGauge(BtlChar_Get(i));t->hp0=g?ct_read(g,4):0;return t;}
/* What the brain decided about the technique of its target. */
static void ct_r168_note(int i,int dec,int act){CtR168 *t;int o=sCtB[i].tgt;if(o<0||o>=CT_N||!sR168[i][o][1].open)return;t=&sR168[i][o][1];
 if(t->dec==AI_R168_D_DONE)return;t->dec=dec;t->decAt=ct_now();if(act)t->doAct=act;}
static void ct_r168_close(int i,int o,int ty){CtR168 *t=&sR168[i][o][ty];AiR168End e;int w,sd=ct_r168_on(i)?1:0,lv=Port_Setting("cpu_energy_log",1);
 if(!t->open)return;t->open=0;e.start=t->start;e.shot=t->fire;e.near_=t->near_;e.contact=t->contact;e.dodge=t->c[0];e.turned=t->c[1]+t->c[2]+t->c[3];e.guard=t->c[4];e.hit=t->c[5];
 e.guard_at=t->gAt;e.guard_end=t->gEnd;e.evade_at=t->eAt;e.evade_end=t->eEnd;e.stun=t->stun;e.guarding=t->guarding;e.attacking=t->attacking;e.dec=t->dec;
 w=ai_r168_cause(&e);sR168Tal[sd][ty][w]++;if(t->hp0>0)sR168Loss[sd][ty][w]+=(int)((long long)t->lost*1000/t->hp0);
 if(lv<1||w==AI_R168_NOSHOT||(lv<2&&(!ty||w==AI_R168_WIDE)))return;
#define R168T(x) ((x)<0?-1:(x)-t->start)
 fprintf(stderr,"bt3: cpu energy: %s a%d o%d ty%d act0x%X band%d side%d pose%d fire%d hit%d eta%d miss%d d%d sp%d rad%d recs%d dec%d@%d do0x%X g%d..%d e%d..%d c%d/%d/%d/%d/%d/%d vact0x%X lost%d fz%d cut%d cl%d fr%d@%d\n",
  kR168[w],i,o,ty,(unsigned)t->act,ct_band(i),sd,R168T(t->poseEnd?t->poseEnd:-1),R168T(t->fire),R168T(t->contact),t->etaFire,t->missMin/256,t->dStart,t->speed,t->rad,t->recs,t->dec,t->decAt?R168T(t->decAt):-1,(unsigned)t->doAct,
  R168T(t->gAt),R168T(t->gEnd),R168T(t->eAt),R168T(t->eEnd),t->c[0],t->c[1],t->c[2],t->c[3],t->c[4],t->c[5],(unsigned)t->vact,t->hp0>0?(int)((long long)t->lost*1000/t->hp0):0,t->fz,t->cut,t->cl,t->fr,t->frLast?R168T(t->frLast):-1);
#undef R168T
}
/* A record touched fighter `v` (object id = place in the fight): how 0 dodged, 1 deflected, 2 reflected, 3 absorbed, 4 guarded, 5 hit. */
void Port_R168Contact(int v,int o,int type,int how){CtR168 *t;int a,now;
 if(v<0||o<0||v>=CT_N||o>=CT_N||v==o||how<0||how>5||v>=BtlChar_GetCount()||o>=BtlChar_GetCount()||(Port_Setting("cpu_energy_log",1)<=0&&!Port_Setting("cpu_energy_def",1))||!ct_gate()||Port_TargetHuman(v))return;
 now=ct_now();t=ct_r168_open(v,o,type==1,now);t->lastSeen=t->liveAt=now;t->near_=1;if(t->fire<0)t->fire=now;t->c[how]++;
 if(t->contact<0||(how==5&&t->c[5]==1)){a=sCtB[v].lastActR168;t->contact=now;t->vact=a;t->stun=ct_in_hitstun(a)||ct_is_down(a);t->guarding=ct_is_guard_act((uint16_t)a);t->attacking=ct_melee_act(a)||BtlAct_IsTechniqueId(a);}}
static void ct_r168_tick(void){int n=BtlChar_GetCount(),i,o,ty,k,q,now=ct_now(),cnt;const unsigned char *L;
 if(!Port_R168List||(Port_Setting("cpu_energy_log",1)<=0&&!Port_Setting("cpu_energy_def",1)))return;
 if(now<sR168Now||now-sR168Now>300){memset(sR168,0,sizeof(sR168));}sR168Now=now;
 L=(const unsigned char*)Port_R168List();if(!L)return;cnt=ct_read(L,0x6400);if(cnt<0||cnt>64)cnt=cnt<0?0:64;
 for(i=0;i<n&&i<CT_N;i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int act,drop;float *p,*mv;static float last[CT_N][3];
  if(!c||!g||Port_TargetHuman(i)||ct_read(c,0x1278)!=1)continue;
  act=BtlAct_GetCurrent(c);sCtB[i].lastActR168=act;p=(float*)BtlChar_GetPos(c);if(!p)continue;mv=last[i];
  drop=sR168Hp[i]-g->health;sR168Hp[i]=g->health;
  for(o=0;o<n&&o<CT_N;o++){BtlActJChr *e;int ea;CtR168 *t;if(o==i||!Port_IsEnemy(i,o))continue;e=BtlChar_Get(o);if(!e)continue;ea=BtlAct_GetCurrent(e);
   if(BtlAct_IsTechniqueId(ea)&&Port_CamTarget(o)==i&&g->health>0){t=ct_r168_open(i,o,1,now);if(!t->act)t->act=ea;t->lastSeen=now;t->poseEnd=0;}
   else if((t=&sR168[i][o][1])->open&&!t->poseEnd&&t->act)t->poseEnd=now;}
  for(o=0;o<n&&o<CT_N;o++)sR168[i][o][0].etaNow=sR168[i][o][1].etaNow=AI_R168_FAR;
  for(k=0;k<cnt;k++){const unsigned char *r=L+0x190*k;const float *f=(const float*)(r+0x20),*f0=(const float*)(r+0x30);int R[3],V[3],eta,miss,rad=1024;CtR168 *t;
   o=ct_read(r,0);ty=ct_read(r,0xC)==1;if(ty){int src=ct_read(r,0x64);if(!src||*(const int*)(uintptr_t)(unsigned)(src+4)<2)continue;} /* slots 0 and 1 are blows, not energy */
   if(o<0||o>=n||o>=CT_N||o==i||!Port_IsEnemy(i,o))continue;
   for(q=0;q<3;q++){float a=p[q]-f[q],b=(f[q]-f0[q])-(p[q]-mv[q]);if(a>4000.0f||a<-4000.0f||b>250.0f||b<-250.0f)break;R[q]=(int)(a*256.0f);V[q]=(int)(b*256.0f);}
   if(q<3)continue;eta=ai_r168_eta(R,V,rad+2048,&miss);
   if(!sR168[i][o][ty].open&&(eta==AI_R168_FAR||miss>20*256))continue;
   t=ct_r168_open(i,o,ty,now);t->lastSeen=now;t->recs++;
   if(t->fire<0){t->fire=now;t->etaFire=eta;t->speed=(int)ct_sqrtf((f[0]-f0[0])*(f[0]-f0[0])+(f[1]-f0[1])*(f[1]-f0[1])+(f[2]-f0[2])*(f[2]-f0[2]));
    {const float *sb=ct_read(r,0x80)?(const float*)(uintptr_t)(unsigned)ct_read(r,0x80):0;int st=ct_read(r,0x70);if(sb&&(st==0||st==1))t->rad=(int)(sb[st?8:4]*10.0f);}}
   if(miss<t->missMin)t->missMin=miss;if(miss<=16*256)t->near_=1;if(eta!=AI_R168_FAR&&miss<=20*256){t->liveAt=now;if(eta<t->etaNow)t->etaNow=eta;}}
  for(o=0;o<n&&o<CT_N;o++)for(ty=0;ty<2;ty++){CtR168 *t=&sR168[i][o][ty];if(!t->open)continue;
   if(t->contact<0){int z=BtlChar_IsFrozen(c),u=ChrCam_IsCutActive(c),l=Port_ClashActorBusy(i);t->fz+=z!=0;t->cut+=u!=0;t->cl+=l!=0;if(!z&&!u&&!l&&BtlChar_IsFree(c)&&!ct_in_hitstun(act)){t->fr++;t->frLast=now;}}
   if(t->contact<0||now<=t->contact){if(ct_is_guard_act((uint16_t)act)){if(t->gAt<0)t->gAt=now;t->gEnd=now;}if(ct_is_evasive(act)){if(t->eAt<0)t->eAt=now;t->eEnd=now;}}
   if(drop>0&&t->c[5]&&now-t->lastSeen<=3)t->lost+=drop;
   if(now-t->lastSeen>12||now-t->start>900)ct_r168_close(i,o,ty);}
  mv[0]=p[0];mv[1]=p[1];mv[2]=p[2];}}
/* The technique of its target: seen once, also from inside the scene that holds it, and whatever it was doing. */
static void ct_r168_decide(int i,BtlActJChr *c){CtBrain *s=&sCtB[i];CtR168 *t;int pct,delay,miss;
 if(!s->sensed||s->tgt<0||s->tgt>=CT_N||!BtlAct_IsTechniqueId(s->eAct))return;t=&sR168[i][s->tgt][1];
 if(!t->open||t->dec!=AI_R168_D_NONE||s->reactKind==2)return;(void)c;
 if(ct_r29_tank(i,s->tgt,4)){s->stTank++;ct_r168_note(i,AI_R168_D_TANK,0);return;}
 pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;pct+=s->hurtBy[1]>s->hurtBy[0]?(s->hurtBy[1]>12?20:s->hurtBy[1]):0;
 pct=ct_r110_def(i,pct,ct_r110_type(s->eAct));
 if(!ct_chance(i,0xDE2u,pct)){ct_r168_note(i,AI_R168_D_DICE,0);return;}
 delay=ct_reaction_delay(i,&miss);delay=ct_r110_delay(i,AI_R110_REACT_KI_GUARD,delay,&miss);if(miss){ct_r168_note(i,AI_R168_D_SLIP,0);return;}
 ct_r168_note(i,AI_R168_D_WAIT,0);s->reactKind=2;s->reactDue=ct_now()+delay;}
/* Guard, or out of its way: a step is short, so only with the shot in sight and time to take it; else the guard. */
static void ct_r168_shield(int i,BtlActJChr *c,BtlActJGauge *g){CtBrain *s=&sCtB[i];CtR168 *t=&sR168[i][s->tgt][1];int ki=ct_read(g,12),now=ct_now(),act=0;
 extern s32 Port_ActorHitFromBehind(s32,s32);int back=Port_ActorHitFromBehind(s->tgt,i),seen=t->fire>=0&&t->etaNow>=4&&t->etaNow<=8; /* a step begun with less is still in its first pose when it lands */
 t->armed=1;
 int slip=ct_x_on(i)&&Port_Setting("cpu_x_def",1)&&ki>=CT_KI_RESERVE; /* Round 169: seven frames out of reach, from any distance, as experts do */
 if(back||(seen&&(s->d>25.0f||slip||ct_r29_gap(i)||ki<CT_KI_RESERVE))){s->beamSide^=1;
  if((s->d>40.0f||slip)&&ki>=CT_KI_RESERVE)act=s->beamSide?0x21:0x22;
  if((act&&ct_queue(c,i,act))||ct_queue(c,i,act=s->beamSide?0x1C:0x1D)){ct_r168_note(i,AI_R168_D_DONE,act);t->doAct=act;s->defenseCd=now+12;return;}}
 ct_hold_cancel(i);ct_guard(c,i,150,150,CT_HOLD_UNTIL_ENEMY_TECH_END);ct_r168_note(i,AI_R168_D_DONE,0x38);t->doAct=0x38;s->defenseCd=now+12;}
/* Every tick while the answer is owed: held by the scene or busy, it waits; when the danger is over it is dropped. */
static void ct_r168_act(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){CtBrain *s=&sCtB[i];int act=BtlAct_GetCurrent(c);
 if(!ct_r168_live(i)){s->reactKind=0;return;}
 if(!ct_due(s->reactDue))return;
 if(act==0x38&&!ct_in_hitstun(act)){s->reactKind=0;ct_hold_cancel(i);ct_guard(c,i,150,150,CT_HOLD_UNTIL_ENEMY_TECH_END);ct_r168_note(i,AI_R168_D_DONE,0x38);sR168[i][s->tgt][1].doAct=0x38;s->defenseCd=ct_now()+12;return;} /* the guard is up: keep it */
 if(ct_in_hitstun(act)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1){ct_r168_note(i,AI_R168_D_BUSY,0);return;}
 if(ct_hold_active(i))ct_hold_cancel(i);
 s->reactKind=0;if(sR168[i][s->tgt][1].fire>=0&&!BtlAct_IsTechniqueId(s->eAct))ct_r168_shield(i,c,g);else ct_react_exec(i,c,g,m,2);}
static void ct_r168_report(void){int s,ty,w;for(s=0;s<2;s++)for(ty=0;ty<2;ty++){int any=0;for(w=0;w<AI_R168_CAUSES;w++)any+=sR168Tal[s][ty][w];if(!any)continue;
  fprintf(stderr,"bt3: cpu energy total: side%d ty%d",s,ty);for(w=0;w<AI_R168_CAUSES;w++)if(sR168Tal[s][ty][w])fprintf(stderr," %s=%d/%d",kR168[w],sR168Tal[s][ty][w],sR168Loss[s][ty][w]);fprintf(stderr,"\n");}
 memset(sR168Tal,0,sizeof(sR168Tal));memset(sR168Loss,0,sizeof(sR168Loss));memset(sR168,0,sizeof(sR168));}
