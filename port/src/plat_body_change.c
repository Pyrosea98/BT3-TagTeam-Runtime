/* Actual-hit Ginyu Body Change. Native model jobs, not a controller/texture swap.
 * The original cinematic owns the first job; the second job is acknowledged here
 * because its victim cannot be relied upon to dispatch while the loader stops time.
 * Requests remain serialized by BtlChange. No participant resumes between commits.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "battle/btl_char_member.h"
extern void *BtlChar_Get(s32);
extern s32 BtlChar_GetCount(void),Port_IsEnemy(s32,s32),Port_NetActive(void),BattleReplay_IsActive(void);
extern void BtlChange_RequestChara(s32,s32,s32,s32,s32,s32,s32),BtlChange_SetReady(s32),BtlChange_SetDone(s32);
extern void BtlAct_Request(void*,s32),BtlChar_SetFlag(void*,s32);
#define BC_MAX 16
extern unsigned Port_FighterTablesHash(int);extern int Port_BodyChangeFixTables(int,int,unsigned,unsigned);
static struct {
 int active,source,target,sourceSlot,targetSlot,loaded,queued,ownersReady,custom;
 unsigned hashS,hashT; /* each fighter's combat tables when the swap started */
 unsigned owners;
 BtlMember body[2];
} bc;
static BtlMember denied[BC_MAX];
static int deniedSlot[BC_MAX],deniedValid[BC_MAX];
static int rd(void*p,int off){return *(s32*)((u8*)p+off);}
static void wr(void*p,int off,int v){*(s32*)((u8*)p+off)=v;}
static BtlMember *member(void *p){int slot=rd(p,0x994),count=rd(p,0x998);return slot>=0&&slot<count&&count<=5?(BtlMember*)((u8*)p+0x9a4+slot*sizeof(BtlMember)):NULL;}
static void form(void*p,const BtlMember*m){
 int *f=(int*)((u8*)p+0x12cc);int i;for(i=0;i<12;i++)f[i]=-1;
 f[1]=m->chara;f[2]=m->costume;f[3]=f[4]=0;f[5]=m->gauge.variant;f[10]=0;
}
/* Round 140: the whole body is asked for: model, animations, effects and voice, as for any change of form. The game asks
   for the model alone, for Ginyu's stolen body fights with the common moves; here it brings its techniques, and they
   came out over the effect groups and packs of the body before it (crash 25-12 11:58, EftObjTech_Draw). */
static void whole(void*p,const BtlMember*m){int *f=(int*)((u8*)p+0x12cc);form(p,m);f[6]=f[7]=f[8]=m->chara;}
static void ask(int side,void*p,const BtlMember*m){whole(p,m);BtlChange_RequestChara(side,m->chara,m->costume,m->gauge.variant,m->chara,m->chara,m->chara);}
/* Round 27: Ginyu bodies. The swap still needs the native Body Change technique (0x280) in the moveset. */
static int bc_owner(const BtlMember*m){return m&&(m->chara==86||m->chara==806||(m->chara>=799&&m->chara<=802)||(m->chara==524&&m->costume>=2));} /* Tagoma Trajes 3..7 */
int Port_BodyChangeBody(int chara,int costume){BtlMember m;memset(&m,0,sizeof m);m.chara=chara;m.costume=costume;return bc_owner(&m);}
/* Round 196: this body's ultimate is the Body Change itself (plat_ginyu.c gives it to the others): its grabs swap nothing. */
extern s32 BtlAct_GetTechniqueAction(void*,s32);
int Port_BodyChangeUltimate(void*chr){BtlMember*m=chr?member(chr):NULL;return bc_owner(m)&&BtlAct_GetTechniqueAction(chr,4)==0x11D;}
/* Round 202: he is leaping with it now (any body whose ultimate it is, Ginyu's own too). */
extern s32 BtlAct_GetCurrent(void*);
int Port_BodyChangeLeaps(int actor){void*p;if(actor<0||actor>=BC_MAX||actor>=BtlChar_GetCount()||(p=BtlChar_Get(actor))==NULL)return 0;
 return BtlAct_GetCurrent(p)==0x11D&&Port_BodyChangeUltimate(p);}
/* Round 27: the other Ginyu bodies (Cold = Ginyu, Tagoma Traje 3) have no Ginyu animations, so no native Body Change
   cinematic. Their ultimate that connects arms the swap; once the attacker is free the same native model jobs run
   (attacker first, then the victim), with the same gauge publication as the native one. */
static int sArmSrc=-1,sArmTgt=-1,sArmAge;
/* Round 27: the Body Change belongs to Ginyu's soul, not to the body. At the start of the fight every member slot that
   holds a Ginyu body is marked; after a swap the soul stays with its fighter (controller and team are kept), so the
   Ginyu keeps the power in any body and the rival who gets the Ginyu body does not. */
static unsigned sSoul[BC_MAX];static int sSoulReady;
static void souls_init(void){int i,k,n=BtlChar_GetCount(),any=0;
 if(sSoulReady)return;
 for(i=0;i<n&&i<BC_MAX;i++){extern int Port_LycheeGhost(int);void*p=BtlChar_Get(i);int cnt;sSoul[i]=0;if(!p||Port_LycheeGhost(i))continue; /* round 27: ghosts never body-change */cnt=rd(p,0x998);if(cnt<=0||cnt>5)continue;any=1;
  for(k=0;k<cnt;k++){BtlMember*m=(BtlMember*)((u8*)p+0x9a4+k*sizeof(BtlMember));if(bc_owner(m))sSoul[i]|=1u<<k;}
  if(sSoul[i])fprintf(stderr,"bt3: body change soul: actor%d mask=%x\n",i,sSoul[i]);}
 if(any)sSoulReady=1;}
int Port_BodyChangeSoul(int actor){void*p;int slot;
 if(actor<0||actor>=BC_MAX)return 0;souls_init();if(!sSoulReady)return 0;
 p=BtlChar_Get(actor);if(!p)return 0;slot=rd(p,0x994);return slot>=0&&slot<5&&(sSoul[actor]&(1u<<slot))?1:0;}
/* A contact technique: a grab (one of its reactions is a catch) or a rush/dash combo (actions 0x11B..0x120).
   Class/slot 2..4 (super, super, ultimate). */
extern s32 BtlSuper_IsThrow(void*,s32),BtlAct_GetTechniqueAction(void*,s32);
static int bc_contact(void*chr,int cls){int act;if(cls<2||cls>4)return 0;if(BtlSuper_IsThrow(chr,cls))return 1;act=BtlAct_GetTechniqueAction(chr,cls);return act>=0x11B&&act<=0x120;}
/* The Ginyu body's contact technique, ultimate first; -1 when it has none. */
int Port_BodyChangeContactSlot(void*chr){static const int a[3]={4,3,2};int k;for(k=0;k<3;k++)if(bc_contact(chr,a[k]))return a[k];return -1;}
/* Does this connecting technique arm the swap? A contact technique; a beam-only moveset falls back to its ultimate. */
int Port_BodyChangeHitArms(void*chr,int cls){BtlMember*a=chr?member(chr):NULL;int slot;if(!a||a->chara==86||!Port_BodyChangeSoul(rd(chr,0))||Port_BodyChangeUltimate(chr))return 0;
 slot=Port_BodyChangeContactSlot(chr);return cls==(slot>=0?slot:4); /* one Body Change technique per body, not every grab */}
extern s32 BtlChar_IsFree(void*);
/* Like Ginyu in the series: only when it is losing (<=50% health or outpowered x1.2) and the other body is worth it
   (more health or more power than its own), at most 2 swaps per fight per fighter, 60 s apart. Same rule for players
   and the CPU; otherwise the grab is a plain grab. */
static int sBcFrame,sBcSwaps[BC_MAX],sBcNextOk[BC_MAX];
extern long long Port_ActorEffectivePower(int);
/* Round 27: Ginyu chooses. Among every rival he weighs the bodies: a stronger body (x1.15 his power) is worth it any
   time he is in trouble; when he is badly hurt a healthier body is worth it too, but not a much weaker one (<70% of his
   power) nor one about to fall (<25% health, unless it is twice as strong). Never the body he has just given away
   (90 s), never a fused or parked fighter. The best score wins: power gain, plus health gain (double when he is hurt). */
static int sBcGave[BC_MAX],sBcGaveAt[BC_MAX];
static int bc_score(int src,int tgt,int hurtOnly){void*p=BtlChar_Get(src),*v=BtlChar_Get(tgt);BtlMember*a=p?member(p):NULL,*b=v?member(v):NULL;
 long long own,foe,pw,hp;int hurt,bpct;
 if(!a||!b||tgt==src||!Port_IsEnemy(src,tgt)||!b->present||b->gauge.health<=0||b->gauge.healthMax<=0||b->gauge.fused||a->gauge.healthMax<=0)return -1;
 if(sBcGave[src]==tgt+1&&sBcFrame-sBcGaveAt[src]<2700)return -1;
 own=Port_ActorEffectivePower(src);foe=Port_ActorEffectivePower(tgt);if(own<=0)own=1;if(foe<=0)foe=1;
 hurt=a->gauge.health*2<=a->gauge.healthMax;bpct=(int)((long long)b->gauge.health*100/b->gauge.healthMax);
 if(bpct<25&&foe<own*2)return -1;
 pw=foe*100/own;if(pw>1000)pw=1000;
 hp=a->gauge.health>0?(long long)b->gauge.health*100/a->gauge.health:300;if(hp>300)hp=300;
 if(foe*100>=own*115)return (int)(pw+hp*(hurt?2:1)/2); /* a stronger body */
 if(hurt&&!hurtOnly&&hp>=130&&foe*10>=own*7)return (int)(pw/2+hp*2); /* a healthier one, not much weaker */
 return -1;}
/* Round 196: the health he has lost in the last three seconds, in percent of his bar. */
static int sBcHp[BC_MAX][4],sBcHpBody[BC_MAX];
static void bc_watch(void){int i,k,n=BtlChar_GetCount();
 if(sBcFrame%30)return;
 for(i=0;i<n&&i<BC_MAX;i++){void*p=BtlChar_Get(i);BtlMember*m=p?member(p):NULL;int body=m?m->chara+1:0;if(!m)continue;
  if(sBcHpBody[i]!=body){sBcHpBody[i]=body;for(k=0;k<4;k++)sBcHp[i][k]=m->gauge.health;}
  for(k=3;k>0;k--)sBcHp[i][k]=sBcHp[i][k-1];sBcHp[i][0]=m->gauge.health;}}
static int bc_burst(int src,const BtlMember*a){int k,top=a->gauge.health;if(sBcHpBody[src]!=a->chara+1)return 0;
 for(k=0;k<4;k++)if(sBcHp[src][k]>top)top=sBcHp[src][k];
 return (int)((long long)(top-a->gauge.health)*100/a->gauge.healthMax);}
/* Is he in trouble? Hurt (<=50%), or some rival outpowers him x1.2; round 196: or outnumbered, or a fifth of his bar gone
   in three seconds. */
static int bc_trouble(int src){void*p=BtlChar_Get(src);BtlMember*a=p?member(p):NULL;int i,n=BtlChar_GetCount();long long own;
 if(!a||a->gauge.healthMax<=0)return 0;if(a->gauge.health*2<=a->gauge.healthMax||bc_burst(src,a)>=20)return 1;
 {int own=0,foes=0;for(i=0;i<n&&i<BC_MAX;i++){void*v=BtlChar_Get(i);BtlMember*b=v?member(v):NULL;if(!b||!b->present||b->gauge.health<=0)continue;if(Port_IsEnemy(src,i))foes++;else own++;}if(foes>own)return 1;}
 own=Port_ActorEffectivePower(src);
 for(i=0;i<n&&i<BC_MAX;i++){void*v=BtlChar_Get(i);BtlMember*b=v?member(v):NULL;
  if(i!=src&&b&&b->present&&b->gauge.health>0&&Port_IsEnemy(src,i)&&own>0&&Port_ActorEffectivePower(i)*10>=own*12)return 1;}
 return 0;}
/* The body Ginyu wants now: -1 when none is worth it, or he is not ready (cooldown, no soul, not in trouble). */
int Port_BodyChangeBest(int src){int i,n=BtlChar_GetCount(),best=-1,bs=-1,s;
 if(src<0||src>=BC_MAX||!Port_BodyChangeSoul(src)||sBcFrame<sBcNextOk[src]||sBcSwaps[src]>=2||!bc_trouble(src))return -1;
 for(i=0;i<n&&i<BC_MAX;i++){s=bc_score(src,i,0);if(s>bs){bs=s;best=i;}}
 /* Round 201: with several rivals he does not change his mind at every blow: the one picked stays while he is worth two
    thirds of the best. */
 {static int pick[BC_MAX];int p=pick[src]-1;if(best>=0&&p>=0&&p!=best&&p<n&&(s=bc_score(src,p,0))>=0&&s*3>=bs*2)best=p;pick[src]=best+1;}
 return best;}
/* CPU: only the chosen body. */
int Port_BodyChangeReady(int src,int tgt){return tgt>=0&&Port_BodyChangeBest(src)==tgt;}
/* A grab that lands (player or CPU): any rival whose body is worth it. */
static int bc_worth_grab(int src,int tgt){
 return src>=0&&src<BC_MAX&&Port_BodyChangeSoul(src)&&sBcFrame>=sBcNextOk[src]&&bc_trouble(src)&&bc_score(src,tgt,0)>=0;}
void Port_BodyChangeArm(int src,int tgt){
 void*p;BtlMember*a;
 if(Port_NetActive()||BattleReplay_IsActive()||bc.active||sArmSrc>=0||src<0||tgt<0||src>=BC_MAX||tgt>=BC_MAX||!Port_IsEnemy(src,tgt))return;
 p=BtlChar_Get(src);a=p?member(p):NULL;if(!a||a->chara==86||!Port_BodyChangeSoul(src)||Port_BodyChangeUltimate(p))return;
 if(!bc_worth_grab(src,tgt))return; /* a plain grab */
 sArmSrc=src;sArmTgt=tgt;sArmAge=0;fprintf(stderr,"bt3: body change armed: actor%d grabbed actor%d\n",src,tgt);
}
static void bc_custom_tick(int busyOwner){
 void*p,*v;BtlMember*a,*b;
 if(sArmSrc<0||bc.active)return;
 if(++sArmAge>240){fprintf(stderr,"bt3: body change dropped: actor%d never free\n",sArmSrc);sArmSrc=-1;return;}
 if(busyOwner>=0)return; /* another model job is running */
 p=BtlChar_Get(sArmSrc);v=BtlChar_Get(sArmTgt);a=p?member(p):NULL;b=v?member(v):NULL;
 if(!a||!b||!Port_BodyChangeSoul(sArmSrc)||!a->present||!b->present||a->gauge.health<=0||b->gauge.health<=0||a->gauge.fused||b->gauge.fused||
    a->gauge.healthMax<=0||b->gauge.healthMax<=0){sArmSrc=-1;return;}
 if(!BtlChar_IsFree(p))return; /* wait for the ultimate to end */
 bc.active=1;bc.custom=1;bc.source=sArmSrc;bc.target=sArmTgt;bc.sourceSlot=rd(p,0x994);bc.targetSlot=rd(v,0x994);
 bc.body[0]=*a;bc.body[1]=*b;bc.loaded=bc.queued=0;bc.hashS=Port_FighterTablesHash(sArmSrc);bc.hashT=Port_FighterTablesHash(sArmTgt);sBcSwaps[sArmSrc]++;sBcNextOk[sArmSrc]=sBcFrame+1800;sBcGave[sArmSrc]=sArmTgt+1;sBcGaveAt[sArmSrc]=sBcFrame;sArmSrc=-1;
 ask(bc.source,p,b);
 fprintf(stderr,"bt3: body change (grab) pair %d/%d bodies %d:%d <-> %d:%d\n",bc.source,bc.target,a->chara,a->costume,b->chara,b->costume);
}
void Port_BodyChangeReset(void){sSoulReady=0;memset(sSoul,0,sizeof(sSoul));sArmSrc=-1;sBcFrame=0;memset(sBcSwaps,0,sizeof(sBcSwaps));memset(sBcNextOk,0,sizeof(sBcNextOk));memset(sBcGave,0,sizeof(sBcGave));memset(&bc,0,sizeof(bc));memset(deniedValid,0,sizeof(deniedValid));}
/* 0: untouched original action (online/replays or not Body Change).
 * 1: form request supplied, including a no-change request for denied local swaps. */
int Port_BodyChangeForm(void *actor){
 int s,t,i,n=BtlChar_GetCount(),action;void *victim;BtlMember *a,*b;
 if(Port_NetActive()||BattleReplay_IsActive()||!actor||rd(actor,0xe90)!=0x280)return 0;
 s=rd(actor,0);if(s<0||s>=n||s>=BC_MAX||(a=member(actor))==NULL||!bc_owner(a))return 0;
 (void)i;(void)n;if(Port_BodyChangeSoul(s))bc.owners|=1u<<s;else bc.owners&=~(1u<<s);bc.ownersReady=1;
 /* Native rejection must not turn into a random body or a free health refill. */
 denied[s]=*a;deniedSlot[s]=rd(actor,0x994);deniedValid[s]=1;form(actor,a);
 t=rd(actor,0xe98);action=rd(actor,0x948);
 if(bc.active||!(bc.owners&(1u<<s))||rd(actor,0xe94)!=s||action<301||action>303||t<0||t>=n||t>=BC_MAX||!Port_IsEnemy(s,t))return 1;
 victim=BtlChar_Get(t);b=victim?member(victim):NULL;
 if(!b||!a->present||!b->present||a->gauge.health<=0||b->gauge.health<=0||a->gauge.healthMax<=0||b->gauge.healthMax<=0||a->gauge.health>a->gauge.healthMax||b->gauge.health>b->gauge.healthMax)return 1;
 if(rd(victim,0xe90)!=0x280||rd(victim,0xe94)!=s||rd(victim,0xe98)!=t||rd(victim,0x948)<313||rd(victim,0x948)>315)return 1;
 /* An in-fight fusion has a separate partner/timer lifecycle. Never duplicate it. */
 if(a->gauge.fused||b->gauge.fused)return 1;
 bc.active=1;bc.custom=0;bc.source=s;bc.target=t;bc.sourceSlot=rd(actor,0x994);bc.targetSlot=rd(victim,0x994);bc.body[0]=*a;bc.body[1]=*b;bc.loaded=bc.queued=0;
 bc.hashS=Port_FighterTablesHash(s);bc.hashT=Port_FighterTablesHash(t);
 deniedValid[s]=0;whole(actor,b);
 sBcSwaps[s]++;sBcNextOk[s]=sBcFrame+1800;sBcGave[s]=t+1;sBcGaveAt[s]=sBcFrame; /* round 196: the cinematic counts like the grab, for the CPU */
 fprintf(stderr,"bt3: body change captured actual pair %d/%d bodies %d:%d <-> %d:%d\n",s,t,a->chara,a->costume,b->chara,b->costume);
 return 1;
}
/* Called before the change queue retires DONE. State values are the native ABI. */
static void probe(void){
 static int frames,started;void*c,*target;BtlMember*m;
 extern void BtlChar_ClearFlag(void*,int);extern int BtlSeq_GetState(void),BtlCtrl_UseTechnique(int,int);extern void BtlAct_SetQueue(void*,unsigned,int);extern int BtlAct_GetTechniqueAction(void*,int);
 if(!getenv("BT3_BODY_CHANGE_PROBE")||started==2||BtlSeq_GetState()!=3)return;
 c=BtlChar_Get(0);if(c&&rd(c,0x948)>=301&&rd(c,0x948)<=303){extern unsigned gGsFrame;started=2;fprintf(stderr,"bt3: body change probe: caught at picture %u\n",gGsFrame);return;}
 if(started&&frames>240)started=0,frames=0;
 if(started){int ta;frames++;target=BtlChar_Get(1);ta=target?rd(target,0x948):0; /* the rival stands still for the picture */
  if(target&&ta>0x37&&ta<0x139&&!(ta>=193&&ta<=235))BtlAct_Request(target,0xB);return;}target=BtlChar_Get(1);m=c?member(c):NULL;if(!m||!bc_owner(m)||!target||rd(c,0x948)>0x37||rd(target,0x948)>0x37)return;
 if(++frames<60)return;
 if(BtlCtrl_UseTechnique(0,4)){int f,action=BtlAct_GetTechniqueAction(c,4);BtlChar_ClearFlag(c,0x11e);for(f=0x120;f<=0x124;f++)BtlChar_ClearFlag(c,f);BtlAct_SetQueue(c,0,0x105);BtlAct_SetQueue(c,1,action);BtlAct_Request(c,0x105);started=1;frames=0;fprintf(stderr,"bt3: owned body change probe requested native ultimate action %x\n",action);}
}
void Port_BodyChangeQueue(int owner,int state){
 void *victim;probe();sBcFrame++;bc_watch();bc_custom_tick(owner);if(!bc.active)return;
 if(bc.custom&&!(bc.loaded&1)&&owner==bc.source&&state==3)BtlChange_SetReady(bc.source);
 if(!bc.queued&&(bc.loaded&1)&&owner==bc.source&&state==5){
  victim=BtlChar_Get(bc.target);if(!victim||rd(victim,0x994)!=bc.targetSlot)return;
  bc.queued=1;ask(bc.target,victim,&bc.body[0]);
 }
 if(bc.queued&&owner==bc.target&&state==3)BtlChange_SetReady(bc.target);
}
static void publish(int side,int slot,const BtlMember*m,int restrictAbilities){
 void*p=BtlChar_Get(side);BtlMember*dst;if(!p||rd(p,0x994)!=slot)return;dst=member(p);if(!dst)return;
 *dst=*m;dst->gauge.unk30=restrictAbilities;
}
/* Native skill/parameter binding must see the incoming identity even when the
 * victim finished its cinematic before its queued model job was serviced. */
void Port_BodyChangeBeforeLoaded(void *actor){
 int side=rd(actor,0);BtlMember*m;
 if(!bc.active||(m=member(actor))==NULL)return;
 if(side==bc.source&&rd(actor,0x994)==bc.sourceSlot)*m=bc.body[1];
 if(side==bc.target&&bc.queued&&rd(actor,0x994)==bc.targetSlot)*m=bc.body[0];
}
/* After native model/parameter/skill binding, restore the body's actual gauges,
 * bonuses and abilities. The native attacker already bound restricted common
 * technique tables (flag A6); retain that intended stolen-body limitation. */
void Port_BodyChangeLoaded(void *actor){
 int side=rd(actor,0);if(side<0||side>=BC_MAX)return;
 if(deniedValid[side]&&rd(actor,0x994)==deniedSlot[side]){publish(side,deniedSlot[side],&denied[side],denied[side].gauge.unk30);deniedValid[side]=0;return;}
 if(!bc.active)return;
  if(side==bc.source&&!(bc.loaded&1)){publish(side,bc.sourceSlot,&bc.body[1],0);bc.loaded|=1;
   if(bc.custom&&!bc.queued){void*victim=BtlChar_Get(bc.target);
    if(victim&&rd(victim,0x994)==bc.targetSlot){bc.queued=1;ask(bc.target,victim,&bc.body[0]);}
    BtlChange_SetDone(side);return;}}
 if(side==bc.target&&bc.queued){
  publish(bc.source,bc.sourceSlot,&bc.body[1],0);publish(side,bc.targetSlot,&bc.body[0],0);bc.loaded|=2;
  {extern void Port_BodyChangeSwapState(int,int);Port_BodyChangeSwapState(bc.source,side);}
  fprintf(stderr,"bt3: body change tables check: actor%d %08x->%08x actor%d %08x->%08x\n",bc.source,bc.hashS,Port_FighterTablesHash(bc.source),side,bc.hashT,Port_FighterTablesHash(side));
  if(Port_BodyChangeFixTables(bc.source,side,bc.hashS,bc.hashT))
   fprintf(stderr,"bt3: body change tables: actor%d <-> actor%d exchanged (supers, forms, stats, skills follow the body)\n",bc.source,side);
  BtlChange_SetDone(side);
  {extern void DemoCam_Stop(void);extern int DemoCam_IsActive(void);if(!bc.custom&&DemoCam_IsActive())DemoCam_Stop();} /* round 202: the shot ends with it, not a second later on nobody */
  BtlAct_Request(BtlChar_Get(bc.source),0xB);BtlAct_Request(actor,0xB);
  BtlChar_SetFlag(BtlChar_Get(bc.source),0x55);BtlChar_SetFlag(actor,0x55);
  fprintf(stderr,"bt3: body change committed actual pair %d/%d; controllers/teams retained, body gauges preserved\n",bc.source,bc.target);
  {extern s32 BtlAct_GetTechniqueAction(void*,s32);void*sp=BtlChar_Get(bc.source);BtlMember*sm=sp?member(sp):NULL,*tm=member(actor);
   if(sm&&tm)fprintf(stderr,"bt3: body change moves: actor%d (soul) body %d:%d techs %x/%x/%x | actor%d body %d:%d techs %x/%x/%x\n",
    bc.source,sm->chara,sm->costume,BtlAct_GetTechniqueAction(sp,2),BtlAct_GetTechniqueAction(sp,3),BtlAct_GetTechniqueAction(sp,4),
    side,tm->chara,tm->costume,BtlAct_GetTechniqueAction(actor,2),BtlAct_GetTechniqueAction(actor,3),BtlAct_GetTechniqueAction(actor,4));}
  bc.active=0;
 }
}

/* Round 27: group fusions. Miza -> Fusion de las chicas needs Iwaza and Kikaza; Paparoni -> Anilaza needs Koitsukai,
   Panca and Bollarator: living, unconsumed teammates. With consume, they are absorbed for good (hidden, parked, out of
   the fight: the same path as the absorptions). 1: allowed (or not a group fusion). */
extern int Port_Team(int),Port_FusionConsumedActor(int);extern void Port_EggConsumeActor(int,int);
int Port_R27GroupFusion(int who,int source,int target,int consume){
 static const int girls[]={710,711},robots[]={644,643,641};const int*need;int n,k,i,found[3],cnt=BtlChar_GetCount();
 if(source==709&&target==712){need=girls;n=2;}else if(source==642&&target==645){need=robots;n=3;}else return 1;
 if(Port_NetActive()||BattleReplay_IsActive())return 0;
 for(k=0;k<n;k++){found[k]=-1;
  for(i=0;i<cnt&&i<BC_MAX;i++){void*p;BtlMember*m;int used=0,j;
   if(i==who||Port_FusionConsumedActor(i)||Port_Team(i)!=Port_Team(who))continue;
   for(j=0;j<k;j++)if(found[j]==i)used=1;if(used)continue;
   p=BtlChar_Get(i);m=p?member(p):NULL;
   if(m&&m->chara==need[k]&&m->present&&m->gauge.health>0){found[k]=i;break;}}
  if(found[k]<0)return 0;}
 if(consume){for(k=0;k<n;k++)Port_EggConsumeActor(who,found[k]);
  fprintf(stderr,"bt3: r27 group fusion: actor%d %d->%d absorbed %d partner(s)\n",who,source,target,n);}
 return 1;
}
