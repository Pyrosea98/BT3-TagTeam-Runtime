/* Round 197: the Ultra Instinct and the angels dodge with their body. The poses and the movement are Pyrosea98's (nightly
   of 31-12-2026, port/release/effective-native/battle_btl_act_j.i and battle_bobj_a.i: mod_ui_body.inc), who gives them
   to four fighters, dodging every blow while there is ki. Here they are only how the dodge of round 26 looks: one blow
   in five (the Ultra Instinct) or in four (the angels), by the same counter, and no ki. Techniques go on as they were.
   Setting ui_dodge_poses. */
extern float Port_sqrtf(float),Port_atan2f(float,float);
enum { HIT, COVERED, LEAN, VANISH };
typedef struct { int resolved, avoided; } UiTicket;
typedef struct { int move, cost; } UiResult;
static int uiForm[12],uiPending[12],uiDir[12];
typedef struct {unsigned tick,zoneStart; int key,zone; UiTicket ticket;} UiTrack;
static UiTrack uiTrack[12][12][3];
static int uiSlot17(int);static void ui_rest(int);
static int sUiHits[EXH_N];
/* Every how many blows he dodges one (0: never): Goku Instinto 5, the angels 4, the new ones by their twin. */
static int ui_every_of(BtlActJMember *m){
 int uc=r135_twin(m->chara),un=Port_IsBeta25()?m->chara:((uc>=330&&uc<=417)?uc-165:-1);
 if(!Port_Setting("ui_dodge",1))return 0;
 return (un==212||un==236)?5:(un==178||un==248||un==249)?4:kak_dodge_every(m->chara);
}
static int ui_every(BtlActJChr*c){BtlActJMember*m=BtlMember_GetActive(c);
 return m&&uiSlot17(m->chara)>=0&&Port_Setting("ui_dodge_poses",1)?ui_every_of(m):0;}
static int ui_next(BtlActJChr*c){int e=ui_every(c);return e&&(sUiHits[c->player]+1)%e==0;} /* the next blow is the one */
static int ui_trace(void){static int v=-1;if(v<0)v=getenv("BT3_UI17")!=0;return v;}
/* One blow, one answer, however many frames it touches him. */
static UiResult ui_contact(int i,BtlActJChr*c,UiTicket*t){UiResult r={0};int e=ui_every(c),act=BtlAct_GetCurrent(c);
 if(t->resolved){if(t->avoided)r.move=COVERED;return r;}
 t->resolved=1;
 if(!e||++sUiHits[i]%e)return r;
 if(ct_in_hitstun(act)||ct_is_down(act)||BtlAct_IsTechniqueId(act)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)){--sUiHits[i];return r;} /* his body cannot answer: the next one */
 t->avoided=1;r.move=LEAN;
 fprintf(stderr,"bt3: ui dodge: chara%d side%d (pose)\n",BtlMember_GetActive(c)->chara,i);
 return r;}
/* 1: his blows and ki blasts are counted at the contact, above; the damage stage only counts techniques. */
int Port_UiPoseCounts(int i){BtlActJChr*c=i>=0&&i<12&&i<BtlChar_GetCount()?BtlChar_Get(i):0;return c&&!Port_NetActive()&&!BattleReplay_IsActive()&&ui_every(c)>0;}
static void *uiModel17[12];
extern int BtlChar_FrameMod(int);
static unsigned uiPause[12],meleeTick17[12];

typedef struct {unsigned stamp,last,start,dip;int lowSide,previousFlip,gesture;float y,vy,prev;int dir,flip,style37;unsigned avoidStart;int avoidKind,avoidSide;float press47,turn47,lag47,level47,longArm47,hazard47,staff48,stride49,stance50,lane50,speed50;int pick50;} Air21;
static Air21 air21[12];
void Shot21(int i,float y,float vy){
 if((unsigned)i<12){air21[i].stamp=BtlChar_FrameMod(0x7fffffff);air21[i].y=y;air21[i].vy=vy;}
}
int Flip21(int i){return air21[i].flip;}
int Gesture24(int i){
 Air21*a=air21+i;
 return a->lowSide && (unsigned)BtlChar_FrameMod(0x7fffffff)-a->dip<6?a->gesture:0;
}
int AirAge37(int i){
 Air21*a=air21+i;
 unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 return a->dir&&!a->lowSide&&dt<=27?(int)dt:-1;
}
int AirStyle37(int i){return air21[i].style37;}
int Step35(int i){
 Air21*a=air21+i;
 unsigned t=BtlChar_FrameMod(0x7fffffff);
 if(a->lowSide&&a->gesture==2&&t-a->dip<6)return t-a->dip;
 if(!a->lowSide&&a->dir&&t-a->start>=15&&t-a->start<=27)return 6+(t-a->start-15)*7/12;
 return -1;
}
float Low23(int i){
 Air21*a=air21+i;unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->dip;
 static const float w[]={.35f,.82f,1,.89f,.55f,.23f,.06f};
 unsigned landing=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 if(a->dir&&!a->lowSide&&landing<2)return a->dir*(landing?.38f:.27f);
 if(a->dir&&landing>=15&&landing<=27&&!a->lowSide){
  static const float land[]={.14f,.43f,.68f,.79f,.76f,.65f,.49f,.33f,.20f,.12f,.08f,.05f,.02f};
  return a->dir*land[landing-15];
 }
 if(a->gesture){
  static const float ease[]={.47f,.92f,1.f,.70f,.26f,.05f};
  return dt<6?a->lowSide*ease[dt]:0;
 }
 return dt<7?a->lowSide*w[dt]:0;
}
float Phase21(int i){
 Air21*a=air21+i;unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 return a->dir&&dt>=2&&dt<15?a->dir*((float)dt-1.f)/14.f:0;
}
static int uiAge[12];
static float calm17[12],bend17[12],hips17[12],lag17[12];
float UiRelax17(int i){return calm17[i];}
float UiLean17(int i){return bend17[i];}
float UiHips17(int i){return hips17[i];}
float UiLag17(int i){return lag17[i];}
enum { SLIP17=1, BACK17, DUCK17, SIDE17, LOW17 };
static int foot17[12];
static float lift17[12];
int UiFoot17(int i){return foot17[i];}
float UiLift17(int i){return lift17[i];}
static int side17[12];
static int style17[12],cycle17[12][6];
static float strikeX17[12],strikeZ17[12];
float UiFaceX17(int i){return Mathf_Sin(BtlChar_GetPos(BtlChar_Get(i))->rot.y);}
float UiFaceZ17(int i){return Mathf_Cos(BtlChar_GetPos(BtlChar_Get(i))->rot.y);}
float UiHitX17(int i){return strikeX17[i];}
float UiHitZ17(int i){return strikeZ17[i];}
static float neck17[12],back17[12],duck17[12];
float UiNeck17(int i){return neck17[i];}
float UiBack17(int i){return back17[i];}
float UiDuck17(int i){return duck17[i];}
static int choose17(int i,int type,int key){
 /* Indexed by strike, follow-up, heavy, grab, shot and technique.
    Cycle independently so the same input does not force the same response. */
 static const int choices[6][4]={
  {SLIP17,SIDE17,BACK17,SLIP17},{BACK17,SLIP17,DUCK17,SIDE17},
  {DUCK17,SIDE17,BACK17,DUCK17},{BACK17,DUCK17,SIDE17,BACK17},
  {SLIP17,DUCK17,SLIP17,SIDE17},{SIDE17,BACK17,SIDE17,DUCK17}};
 int f=type==1?3:type==2?(key>=2?5:4):key==85||key==86||key==181?3:key<5?(key&1):2;
 int k=cycle17[i][f],pick=choices[f][k];
 while(pick==style17[i]){k=(k+1)&3;pick=choices[f][k];}
 cycle17[i][f]=(k+1)&3;
 return pick;
}
static void uiFlow17(int i){
 int t=uiAge[i],mode=style17[i];
 if(!t){
  lift17[i]=0;neck17[i]=back17[i]=duck17[i]=calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;
  return;
 }
 float w=t==12?.42f:t==11?.86f:t>=9?1.f:t==8?.94f:t==7?.79f:t==6?.59f:t==5?.38f:t==4?.20f:t==3?.075f:0;
 float sign=side17[i]?side17[i]:uiDir[i]?1.f:-1.f;
 float rate=t<=2?.78f:.65f;
 float last=bend17[i];
 lift17[i]+=(mode==LOW17?.64f:rate)*((mode==LOW17?w:0)-lift17[i]);
 neck17[i]+=rate*((mode==SLIP17?w*sign:0)-neck17[i]);
 back17[i]+=rate*((mode==BACK17?w:0)-back17[i]);
 duck17[i]+=rate*((mode==DUCK17?w:0)-duck17[i]);
 float lateral=mode==LOW17?.14f:mode==SIDE17?1.f:mode==DUCK17?.30f:mode==BACK17?.12f:0;
 if(uiSlot17(uiForm[i])==178)lateral=1;
 bend17[i]+=rate*(w*sign*lateral-last);
 hips17[i]+=(bend17[i]-hips17[i])*(t<4?.76f:.45f);
 lag17[i]+=(last-lag17[i])*.55f;
 float ease=mode==LOW17?.18f:mode==SLIP17?0:mode==DUCK17?.32f:1.f;
 calm17[i]+=rate*(w*ease-calm17[i]);
}
static int area17(int a,int key){
 if(key<2||key>4||a<0||a>=BtlChar_GetCount())return 0;
 extern void *BtlChar_GetObj(BtlActJChr*);
 unsigned char*o=BtlChar_GetObj(BtlChar_Get(a));
 if(!o)return 0;
 unsigned char * data=*(unsigned char * *)(o+0x92c);
 return data?data[0x138+key-2]:0;
}
typedef struct {int t,a,key;float x,z,r;} Zone17;
static Zone17 zones17[12];
static void follow56(int i,Zone17 h,int begin);
static int wide56(int i,int a,int key){
 Zone17 h=zones17[i];
 return h.t==BtlChar_FrameMod(0x7fffffff)&&h.a==a&&h.key==key&&h.r>=50&&area17(a,key)==4;
}
void UiZone17(int i,int a,int key,float*lo,float*hi){
 if((unsigned)i>=12||!uiModel17[i])return;
 int kind=area17(a,key);
 if(kind!=3&&kind!=4)return;
 float x=(hi[0]-lo[0])*.5f,z=(hi[2]-lo[2])*.5f;
 float r=x<z?x:z;
 if(!(r>0&&r<1000))return;
 if(kind==4&&(r<50||x>1.25f*z||z>1.25f*x))return;
 zones17[i]=(Zone17){BtlChar_FrameMod(0x7fffffff),a,key,(lo[0]+hi[0])*.5f,(lo[2]+hi[2])*.5f,r};
 if(kind==4)follow56(i,zones17[i],0);
}
typedef struct {float x,z,ox,oz;int tick,n;float dy;} Step17;
static Step17 travel17[12];
typedef struct {float x,z,nx,nz;int until;} Lane17;
static Lane17 lane17[12];
static void advance17(int i){
 Step17*s=travel17+i;
 int t=BtlChar_FrameMod(0x7fffffff);
 if(!s->n||s->tick==t)return;
 BtlActJChr*c=BtlChar_Get(i);
 if(t!=s->tick+1||!c||Port_ClashActorBusy(i)||BtlChar_IsFrozen(c)){s->n=0;return;}
 BtlActJPose*p=BtlChar_GetPos(c);
 float w=s->n==5?.29f:s->n==4?.32f:s->n==3?.22f:s->n==2?.12f:.05f;
 float q[4]={p->pos.x+w*s->x,p->pos.y+w*s->dy,p->pos.z+w*s->z,1};
 if(!Port_AssistSafePoint(i,q)||!Port_AssistCommitPosition(i,q,p->rot.y)){s->n=0;return;}
 s->tick=t;--s->n;
 if(ui_trace())fprintf(stderr,"step17 t%d p%d left%d dx%d dz%d\n",t,i,s->n,(int)((p->pos.x-s->ox)*100),(int)((p->pos.z-s->oz)*100));
}
enum { ANGEL_BURST47=1006 };
static void start17(int i,int key,float vx,float vz){
 BtlActJPose*p=BtlChar_GetPos(BtlChar_Get(i));
 float l=Port_sqrtf(vx*vx+vz*vz);
 if(!(l>.001f)){vx=strikeX17[i];vz=strikeZ17[i];l=Port_sqrtf(vx*vx+vz*vz);}
 if(!(l>.001f))return;
 float rise=0;
 if((key==2||key==3||key==4)&&BtlChar_GetCount()>2){
  float bx=strikeX17[i],bz=strikeZ17[i];
  for(int j=0;j<BtlChar_GetCount();j++){
   BtlActJChr*op=BtlChar_Get(j);
   if(j==i||!op||!Port_IsEnemy(i,j)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(op)))continue;
   BtlActJPose*r=BtlChar_GetPos(op);
   float x=r->pos.x-p->pos.x,z=r->pos.z-p->pos.z,dot=bx*x+bz*z;
   if(dot<0&&dot*dot>.75f*(x*x+z*z)*(bx*bx+bz*bz)){
    rise=-28.f;
    break;
   }
  }
 }
 float d=key==ANGEL_BURST47?14.f:key==5?74.f:key==4?36.f:key>=2?32.f:key<0?6.f:9.f;
 int tick=BtlChar_FrameMod(0x7fffffff);
 Lane17*old=lane17+i;
 float nx=vz/l,nz=-vx/l;
 int sign=nx*p->pos.x+nz*p->pos.z>0?-1:1;
 /* A second sidestep should not turn back into a beam we just cleared. */
 if(old->until>tick){
  float gap=(p->pos.x-old->x)*old->nx+(p->pos.z-old->z)*old->nz;
  float change=nx*old->nx+nz*old->nz;
  if(__builtin_fabsf(gap*change)>.01f)sign=gap*change>0?1:-1;
 }
 for(int k=0;k<4;k++){
  float r=(k>=2?.62f:1.f)*((k&1)?-1:1)*d*sign;
  float x=nx*r,z=nz*r;
  float q[4]={p->pos.x+x,p->pos.y+rise,p->pos.z+z,1};
  if(!Port_AssistSafePoint(i,q))continue;
  if(key>=2)*old=(Lane17){p->pos.x,p->pos.z,nx,nz,tick+36};
  travel17[i]=(Step17){x,z,p->pos.x,p->pos.z,tick-1,5,rise};
  if(rise&&ui_trace())fprintf(stderr,"cross17 t%d rise%d\n",tick,(int)rise);
  advance17(i);return;
 }
}

static void retreat17(int i,int a,int key){
 BtlActJPose*p=BtlChar_GetPos(BtlChar_Get(i));
 Zone17 h=zones17[i];
 int t=BtlChar_FrameMod(0x7fffffff);
 if(h.t!=t||h.a!=a||h.key!=key)h=(Zone17){t,a,key,p->pos.x+strikeX17[i],p->pos.z+strikeZ17[i],150};
 float x=p->pos.x-h.x,z=p->pos.z-h.z,l=Port_sqrtf(x*x+z*z);
 if(l<.01f){x=1;z=0;l=1;}
 /* The first shell can be smaller than the expanding blast. */
 float dist=(h.r<150.f?150.f:h.r)+28-l;
 if(dist<20)dist=20;
 if(dist>220)dist=220;
 for(int j=0;j<7;j++){
  float u=j==0?0:j==1?.6f:j==2?-.6f:j==3?1.f:j==4?-1.f:j==5?.8f:-.8f;
  float v=j==0?1.f:j<=2?.8f:j<=4?0:-.6f;
  float dx=(x*v-z*u)*(dist+l)/l-x,dz=(z*v+x*u)*(dist+l)/l-z;
  float q[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
  if(!Port_AssistSafePoint(i,q))continue;
  travel17[i]=(Step17){dx,dz,p->pos.x,p->pos.z,t-1,5};
  if(ui_trace())fprintf(stderr,"zone17 t%d radius%d start%d end%d\n",t,(int)h.r,(int)l,(int)(dist+l));
  advance17(i);return;
 }
}

/* Keep following the measured footprint only while the paid contact
   and the same effect are live. Re-evaluate clearance after each step. */
typedef struct {int src,key,seen,start,count,last;float x,z,r,dx,dz;void *owner;} Wave56;
static Wave56 wave56[12];
/* Omega's column follows a single attack ticket. Fix the transverse
   axis at cast time. Recomputing it from each landing causes drift. */
typedef struct {
 float x,z,rx,rz,from,to;
 int dir,air,goku,next;
} Weave57;
static Weave57 weave57[12];

static int omega57(BtlActJChr*src,int key){
 BtlActJMember*m=BtlMember_GetActive(src);
 return m&&m->chara==147&&key==2;
}
static void cross57(int i,BtlActJChr*c,BtlActJPose*p,Wave56*w,Zone17 h,int begin){
 Weave57*u=weave57+i;
 int t=h.t;
 if(begin){
  float x=strikeX17[i],z=strikeZ17[i],d=Port_sqrtf(x*x+z*z);
  if(d<.01f){x=UiFaceX17(i);z=UiFaceZ17(i);d=1;}
  int goku=uiSlot17(uiForm[i])==83||uiSlot17(uiForm[i])==212;
  *u=(Weave57){p->pos.x,p->pos.z,z/d,-x/d,0,0,0,0,goku,t};
  travel17[i].n=0;
  air21[i]=(Air21){0};
 }
 float ex=p->pos.x-h.x,ez=p->pos.z-h.z;
 float px=p->pos.x-u->x,pz=p->pos.z-u->z;
 float along=px*u->rx+pz*u->rz,offset=px*u->rz-pz*u->rx;
 /* Yield to another action instead of snapping the actor back. */
 if(ex*ex+ez*ez>h.r*h.r||offset*offset>64.f||travel17[i].n||
    (!begin&&BtlAct_GetCurrent(c)!=11&&BtlAct_GetCurrent(c)!=67)){w->owner=0;return;}
 if(t>=u->next){
  int seq=w->count%6;
  int air=u->goku&&(seq==2||seq==5);
  int dir=u->dir?-u->dir:(w->dx*u->rx+w->dz*u->rz>0?1:-1);
  float limit=u->goku?(air?19.f:seq==0||seq==3?14.f:16.f):(seq%3==0?11.f:13.f);
  float goal=0;
  for(int j=0;j<4;j++){
   float v=dir*limit*(1.f-j*.23f);
   float dx=(v-along)*u->rx,dz=(v-along)*u->rz;
   float end[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
   float mid[4]={p->pos.x+.5f*dx,p->pos.y,p->pos.z+.5f*dz,1};
   float x=end[0]-h.x,z=end[2]-h.z;
   if(x*x+z*z<h.r*h.r&&Port_AssistSafePoint(i,end)&&Port_AssistSafePoint(i,mid)){goal=v;break;}
  }
  if(!goal){w->owner=0;return;}
  u->from=along;u->to=goal;u->dir=dir;
  u->air=air?(seq==2?1:2):0;
  if(u->air&&uiSlot17(uiForm[i])==212)u->air=3-u->air;
  int period=air?19:u->goku?(seq==0||seq==3?5:6):7+(seq&1);
  u->next=t+period;
  w->last=t;w->count++;
  style17[i]=SIDE17;side17[i]=dir;
  if(!begin){uiDir[i]^=1;uiAge[i]=12;uiFlow17(i);}
 }
 int k=t-w->last;
 float a=u->air?(k-1.f)/11.f:(k+1.f)/5.f;
 a=a<0?0:a>1?1:a;
 float desired=u->from+(u->to-u->from)*a*a*(3.f-2.f*a);
 float d=desired-along;
 if(d>11.f||d< -11.f){w->owner=0;return;}
 if(d>.001f||d<-.001f){
  float q[4]={p->pos.x+d*u->rx,p->pos.y,p->pos.z+d*u->rz,1};
  float mid[4]={p->pos.x+.5f*d*u->rx,p->pos.y,p->pos.z+.5f*d*u->rz,1};
  if(!Port_AssistSafePoint(i,mid)||!Port_AssistSafePoint(i,q)||!Port_AssistCommitPosition(i,q,p->rot.y)){w->owner=0;return;}
 }
 /* Leave a trace at the apex as well as at push-off. */
 if(u->air&&k==7){uiDir[i]^=1;uiAge[i]=12;uiFlow17(i);}
 /* TRACE57 */
}
static int active57(int i){
 Wave56*w=&wave56[i];
 return w->owner&&w->count&&weave57[i].dir&&
   (unsigned)BtlChar_FrameMod(0x7fffffff)-w->seen<=1;
}
int UiVault57(int i){
 if(!active57(i)||!weave57[i].air)return 0;
 int k=BtlChar_FrameMod(0x7fffffff)-wave56[i].last;
 static const int phase[]={0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,18,21,24};
 if((unsigned)k>=19)return 0;
 return (weave57[i].air<<6)|(weave57[i].dir>0?32:0)|phase[k];
}

static void follow56(int i,Zone17 h,int begin){
 Wave56 *w=&wave56[i];
 int a=h.a,t=h.t;
 if((unsigned)a>=12||a>=BtlChar_GetCount()||h.key<2||h.key>4)return;
 BtlActJChr*c=BtlChar_Get(i),*src=BtlChar_Get(a);
 if(!c||!src||Port_NetActive()||BattleReplay_IsActive()||Port_ClashActorBusy(i)||
    Port_ClashActorBusy(a)||BtlChar_IsFrozen(c)||!BtlMember_GetActiveGauge(c)||
    BtlMember_GetActiveGauge(c)->health<=0){w->owner=0;return;}
 BtlActJPose*p=BtlChar_GetPos(c);
 if(!p)return;
 if(begin){
  float x=strikeX17[i],z=strikeZ17[i],d=Port_sqrtf(x*x+z*z);
  if(d<.01f){x=UiFaceX17(i);z=UiFaceZ17(i);d=1;}
  float sign=(z*p->pos.x-x*p->pos.z)>0?-1:1;
  *w=(Wave56){a,h.key,t,t,0,t-6,h.x,h.z,h.r,sign*z/d,-sign*x/d,src};
 }else{
  if(!w->owner||w->src!=a||w->key!=h.key)return;
  if(w->seen==t)return;
  UiTrack*hit=&uiTrack[i][a][2];
  float mx=h.x-w->x,mz=h.z-w->z;
  if(w->owner!=src||t-w->seen!=1||t-w->start>90||uiPending[i]||
     mx*mx+mz*mz>64.f||h.r+1<w->r||hit->key!=h.key||!hit->ticket.avoided){
   w->owner=0;return;
  }
  w->seen=t;
 }
 if(begin)weave57[i]=(Weave57){0};
 if(omega57(src,h.key)){
  w->r=h.r;w->x=h.x;w->z=h.z;
  cross57(i,c,p,w,h,begin);
  return;
 }
 float growth=h.r-w->r;
 w->r=h.r;w->x=h.x;w->z=h.z;
 if(!begin&&(travel17[i].n||t-w->last<5||w->count>=6))return;
 float x=p->pos.x-h.x,z=p->pos.z-h.z;
 float gap=Port_sqrtf(x*x+z*z);
 if(!begin&&gap>h.r+20.f+growth*5.f)return;
 if(gap>10.f){w->dx=x/gap;w->dz=z/gap;}
 float stride=h.r-gap+54.f;
 if(stride<48.f)stride=48.f;
 if(stride>80.f)stride=80.f;
 /* Alternate the leading shoulder while preserving outward velocity.
    If a wall blocks the step, test the other angle and a shorter step. */
 for(int j=0;j<8;j++){
  float s=((j^w->count)&1)?-1.f:1.f;
  float cross=j&2?.71f:.31f,forward=j&2?.70f:.95f;
  float scale=j>=4?.61f:1;
  float dx=(forward*w->dx+s*cross*w->dz)*stride*scale;
  float dz=(forward*w->dz-s*cross*w->dx)*stride*scale;
  if(begin&&j>=4&&gap<10.f){dx=-dx;dz=-dz;}
  float end[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
  float mid[4]={p->pos.x+dx*.5f,p->pos.y,p->pos.z+dz*.5f,1};
  if(!Port_AssistSafePoint(i,end)||!Port_AssistSafePoint(i,mid))continue;
  travel17[i]=(Step17){dx,dz,p->pos.x,p->pos.z,t-1,5,0};
  advance17(i);
  if(travel17[i].n!=4)continue;
  if(!begin)uiDir[i]^=1;
  w->count++;w->last=t;
  side17[i]=s>0?1:-1;
  style17[i]=SIDE17;
  if(!begin){uiAge[i]=12;uiFlow17(i);}
  return;
 }
}

/* One continuous slip around the rush, with three echo samples. Never drag the
   opponent or move a fighter through a wall to finish the arc. */
typedef struct {int src,dir,start,tick;float x,z,fx,fz,gap,radius;void *target;} Pass52;
static Pass52 pass52[12];
int UiRush52(int i){
 Pass52 *r=pass52+i;
 unsigned t=(unsigned)BtlChar_FrameMod(0x7fffffff)-r->start;
 if(r->dir&&t<12)return r->dir*((int)t+1);
 /* The arc and the expanding blast share the push-off pose only.
    The support side follows travel, independently of the echo. */
 Wave56*w=&wave56[i];
 unsigned step=(unsigned)BtlChar_FrameMod(0x7fffffff)-w->last;
 if(active57(i)){
  static const int beat[]={1,2,3,5,7,9,11};
  return !weave57[i].air&&step<7?weave57[i].dir*beat[step]:0;
 }
 if(w->owner&&w->count&&step<9){
  static const int beat[]={1,2,4,6,8,9,10,11,12};
  if(weave57[i].dir)return 0;
  float side=travel17[i].x*UiFaceZ17(i)-travel17[i].z*UiFaceX17(i);
  return side>0?beat[step]:-beat[step];
 }
 return 0;
}
int UiMaster52(int i){return uiSlot17(uiForm[i])==212;}
static int point52(int i,Pass52*r,int k,float y,float *q){
 static const float lateral[]={.46f,.85f,.985f,.91f,.63f,.23f,.08f};
 static const float across[]={0,.052f,.235f,.52f,.79f,.955f,1};
 float d=(r->gap+r->radius)*across[k]-r->gap;
 float b=r->dir*r->radius*1.07f*lateral[k];
 q[0]=r->x+d*r->fx+b*r->fz;q[1]=y;q[2]=r->z+d*r->fz-b*r->fx;q[3]=1;
 return Port_AssistSafePoint(i,q);
}
static void move52(int i){
 Pass52*r=pass52+i;int t=BtlChar_FrameMod(0x7fffffff);
 if(!r->dir||r->tick==t)return;
 int k=t-r->start;
 BtlActJChr*c=BtlChar_Get(i),*a=r->src<BtlChar_GetCount()?BtlChar_Get(r->src):0;
 if(k<0||k>=12||r->tick+1!=t||!c||!a||a!=r->target||travel17[i].n||
    Port_ClashActorBusy(i)||Port_ClashActorBusy(r->src)||BtlChar_IsFrozen(c)||
    !BtlMember_GetActiveGauge(c)||BtlMember_GetActiveGauge(c)->health<=0){r->dir=0;return;}
 r->tick=t;if(k>=7)return;
 BtlActJPose*p=BtlChar_GetPos(c),*b=BtlChar_GetPos(a);float q[4];
 if(!p||!b||!point52(i,r,k,p->pos.y,q)){r->dir=0;return;}
 float dx=q[0]-p->pos.x,dz=q[2]-p->pos.z;
 float ax=q[0]-b->pos.x,az=q[2]-b->pos.z;
 /* Test the intervening ground too. Commit just once per simulation tick. */
 float mid[4]={q[0]-.5f*dx,q[1],q[2]-.5f*dz,1};
 float u=dx*dx+dz*dz;
 float f=u>.0001f?(ax*dx+az*dz)/u:0;
 if(f<0)f=0;
 if(f>1)f=1;
 float mx=ax-f*dx,mz=az-f*dz;
 if(u>121.f||ax*ax+az*az<36.f||(k&&mx*mx+mz*mz<36.f)||
    !Port_AssistSafePoint(i,mid)||!Port_AssistCommitPosition(i,q,Port_atan2f(-ax,-az))){r->dir=0;return;}
}
static void rush52(int i,int a){
 BtlActJChr*src=BtlChar_Get(a);if(!src||uiPending[i])return;
 BtlActJPose*b=BtlChar_GetPos(src),*p=BtlChar_GetPos(BtlChar_Get(i));
 if(!b||!p)return;
 float x=b->pos.x-p->pos.x,z=b->pos.z-p->pos.z,l=Port_sqrtf(x*x+z*z);
 if(l<.01f||l>24.f)return;
 int tick=BtlChar_FrameMod(0x7fffffff),side=(x*Mathf_Cos(p->rot.y)-z*Mathf_Sin(p->rot.y))>.25f?-1:1;
 for(int j=0;j<4;j++){
  Pass52 r={a,j&1?-side:side,tick,tick-1,b->pos.x,b->pos.z,x/l,z/l,l,j<2?13.6f:10.2f,src};
  float q[4];int k=0;
  for(;k<7;k++)if(!point52(i,&r,k,p->pos.y,q))break;
  if(k<7)continue;
  travel17[i].n=0;air21[i]=(Air21){0};pass52[i]=r;move52(i);return;
 }
}
static float reachLeg17[12];
float UiPivot17(int i){return reachLeg17[i];}
/* Smooth one shoulder roll per approaching limb, in simulation time. */
static float roll18[12],velocity18[12],trail18[12],hand18[12];
static float arc30[12],delay30[12];
float UiArc30(int i){return arc30[i];}
float UiDelay30(int i){return delay30[i];}
float UiRoll18(int i){return roll18[i];}
float UiTrail18(int i){return trail18[i];}
static void reset18(int i){roll18[i]=velocity18[i]=trail18[i]=hand18[i]=0;}
static float brace17[12],sweep17[12],waist17[12],high17[12];
float UiWaist17(int i){return waist17[i];}
float UiHigh17(int i){return high17[i];}
static int nearFoot17[12],cue17[12],hold17[12];
float UiBrace17(int i){return brace17[i];}
float UiPeak19(int i){
 float t=(hold17[i]-10)*.115f;
 return 1.f/(1.f+t*t*2.f);
}
float UiSweep17(int i){float x=sweep17[i];return x*x*(3-2*x);}
int UiNear17(int i){return nearFoot17[i];}
void UiClear17(int i){
 if((unsigned)i<12){pass52[i].dir=0;wave56[i].owner=0;}
 if((unsigned)i>=12)return;
 air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;travel17[i].n=0;uiAge[i]=style17[i]=0;uiFlow17(i);
}
int UiEcho17(int i){
 if((unsigned)i<12&&pass52[i].dir){
  int t=(int)((unsigned)BtlChar_FrameMod(0x7fffffff)-pass52[i].start);
  if(t>=0&&t<12){
   static const int opacity[]={12,9,12,9,12,11,9,7,5,3,2,1};
   int reverse=t>=2&&t<4;
   return (uiDir[i]^reverse?1:-1)*opacity[t];
  }
 }
 return (unsigned)i<12 && uiAge[i]>0 ? uiDir[i]?uiAge[i]:-uiAge[i] : 0;
}

int UiActor17(void*obj){
 for(int i=0;i<12;i++)if(uiModel17[i]==obj)return i;
 return -1;
}
int UiPose17(void *obj){return UiEcho17(UiActor17(obj));}
/* 83 the learner's guard, 212 the master's, 178 the angels' (robes, staff): the three families of poses. */
static int uiSlot17(int id){
 static const short sign[]={422,401,928,958,1009,1175,1166,391,1232},master[]={377,901,929,939,976,1176,398},
  angel[]={343,601,413,808,414,625,630,638,648,659,661,663,676,689,697};
 unsigned k;
 if(Port_IsBeta25())return id==83||id==212||id==178?id:-1;
 for(k=0;k<sizeof sign/sizeof*sign;k++)if(id==sign[k])return 83;
 for(k=0;k<sizeof master/sizeof*master;k++)if(id==master[k])return 212;
 for(k=0;k<sizeof angel/sizeof*angel;k++)if(id==angel[k])return 178;
 return -1;
}
extern void BtlChar_SetHeldFlag(BtlActJChr*,int);
extern int BtlChar_FrameMod(int);
extern int BtlChar_TestFlag(BtlActJChr*,int);
int UiRoll46(int i){
 if((unsigned)i>=12)return 0;
 int r=uiSlot17(uiForm[i]);return r==83||r==212;
}
int UiRobe17(int i){return (unsigned)i<12 && uiSlot17(uiForm[i])==178;}
static void uiLog17(int i,int a,int type,int key,int move,int cost){
 static int trace=-1;
 if(trace<0)trace=ui_trace()!=0;
 if(!trace)return;
 BtlActJChr*c=BtlChar_Get(i);
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 FILE*f=fopen("ui17.log","a");
 if(f){extern int Port_TargetHuman(int);fprintf(f,"%d p%d id%d suit%d a%d type%d key%d move%d cost%d hp%d ki%d act%d human%d pad%d\n",BtlChar_FrameMod(0x7fffffff),i,BtlMember_GetActive(c)->chara,BtlMember_GetActive(c)->costume,a,type,key,move,cost,g->health,ct_read(g,12),BtlAct_GetCurrent(c),Port_TargetHuman(i),c->pad);fclose(f);}
}
extern int UiVolume17(int,int,float*);
typedef struct {float p[13][3];int ok[13],obj,tick;} Sample17;
static Sample17 now17[12],prev17[12];
static void sample17(int i,BtlActJChr*c){
 static const int node[]={21,35,20,34,11,15,10,14,46,2,9,13,48};
 Sample17*s=&now17[i];int t=BtlChar_FrameMod(0x7fffffff);
 float f[3],r[3];
 if(s->tick!=t)prev17[i]=*s;
 s->obj=c->objId;s->tick=t;
 for(int k=0;k<13;k++)s->ok[k]=(unsigned)c->objId<32&&Port_DefuseNodeFrame(c->objId,node[k],s->p[k],f,r);
}
static int contact17(int i,int a){
 Sample17*d=now17+i,*s=now17+a,*old=prev17+a,*last=prev17+i;
 float p[3],best=1e9f,vx=0,vz=0;
 int limb=-1;
 if(!UiVolume17(s->obj,d->obj,p)||!d->ok[8]||!d->ok[9]||s->tick!=d->tick)return 0;
 float scale=d->p[9][1]-d->p[8][1];
 if(scale<.1f)return 0;
 for(int k=0;k<8;k++)if(s->ok[k]){
  float *q=s->p[k],x=p[0]-q[0],y=p[1]-q[1],z=p[2]-q[2],dx=0,dy=0,dz=0;
  if(old->tick+1==s->tick&&old->obj==s->obj&&old->ok[k]&&last->ok[9]&&last->obj==d->obj&&last->tick+1==d->tick){
   dx=q[0]-old->p[k][0]-d->p[9][0]+last->p[9][0];
   dy=q[1]-old->p[k][1]-d->p[9][1]+last->p[9][1];
   dz=q[2]-old->p[k][2]-d->p[9][2]+last->p[9][2];
  }
  float score=(x*x+y*y+z*z)/(1+.06f*(dx*dx+dy*dy+dz*dz));
  if(score<best){best=score;limb=k;vx=dx;vz=dz;}
 }
 if(limb<0)return 0;
 float h=(d->p[9][1]-p[1])/scale;
 if(vx*vx+vz*vz>.01f){strikeX17[i]=-vx;strikeZ17[i]=-vz;}
 if(d->ok[10]&&d->ok[11]){
  float x=d->p[11][0]-d->p[10][0],z=d->p[11][2]-d->p[10][2];
  float drift=x*vx+z*vz;
  if(__builtin_fabsf(drift)<.05f)drift=x*(p[0]-d->p[8][0])+z*(p[2]-d->p[8][2]);
  side17[i]=drift>0?-1:1;
 }
 if(ui_trace())fprintf(stderr,"contact17 t%d limb%d height%d dx%d dz%d side%d dist%d\n",s->tick,limb,(int)(100*h),(int)(100*vx),(int)(100*vz),side17[i],(int)(100*best));
 if((h<-.40f||BtlAtk_GetId(BtlChar_Get(a))==75)&&waist17[i]<.15f&&d->ok[4]&&d->ok[5]&&d->ok[6]&&d->ok[7]){
  float bestLeg=1e9f;
  for(int j=0;j<2;j++){
   float*ank=d->p[4+j],*knee=d->p[6+j];
   float den=ank[1]-knee[1],w=den>.01f?(p[1]-knee[1])/den:0;
   w=w<0?0:w>1?1:w;
   float x=knee[0]+w*(ank[0]-knee[0])-p[0],z=knee[2]+w*(ank[2]-knee[2])-p[2];
   if(x*x+z*z<bestLeg){bestLeg=x*x+z*z;foot17[i]=j;}
  }
  if(sweep17[i]>.05f)foot17[i]=nearFoot17[i];
  side17[i]=foot17[i]?-1:1;
  return LOW17;
 }
 return h>=.94f?(limb>=4?DUCK17:SLIP17):h>.35f?BACK17:SIDE17;
}

/* Piccolo's point-blank energy burst occupies a melee slot. */
static float longSweep17[12];
float UiLongSweep17(int i){return longSweep17[i];}
static int burst17(BtlActJChr*src,int k){
 if(!src||Port_IsBeta25()||!BtlMember_GetActive(src))return 0;
 /* The pulse train shares a single windup and one attack ticket.
    Key 46 is a separate palm attack in the original moveset. */
 if(k>=126&&k<=128&&BtlAct_GetCurrent(src)==102)return 1;
 return k==46&&BtlAct_GetCurrent(src)==97&&BtlMember_GetActive(src)->chara==22;
}
extern int UiVector17(int,int,int,int,float,float);
/* Only the close-range energy burst commits early through the contact handler. */
/* Predict the closest point of an approaching hand or foot in defender space. */
static int headLane25(int i,int a,BtlActJPose*to){
 Sample17*cur=now17+a,*prev=prev17+a,*d=now17+i;
 if(!d->ok[8]||!d->ok[9]||cur->tick!=prev->tick+1||cur->obj!=prev->obj)return 0;
 float neck=to->pos.y-d->p[8][1],trunk=d->p[9][1]-d->p[8][1];
 if(neck<3||trunk<1)return 0;
 for(int k=0;k<6;k++){
  if(k==2||k==3||!cur->ok[k]||!prev->ok[k])continue;
  float*q=cur->p[k],*r=prev->p[k];
  float x=q[0]-to->pos.x,z=q[2]-to->pos.z,dx=q[0]-r[0],dz=q[2]-r[2];
  float speed=dx*dx+dz*dz,closing=-(x*dx+z*dz);
  if(speed<.06f*trunk*trunk||closing<=0)continue;
  /* Steep downward arcs cross the lowered head. Keep a lateral exit. */
  if(q[1]-r[1]>.50f*trunk)continue;
  float t=closing/speed;
  if(t>2.3f)continue;
  x+=dx*t;z+=dz*t;
  float y=to->pos.y-q[1]-(q[1]-r[1])*t;
  if(x*x+z*z<.52f*trunk*trunk&&to->pos.y-q[1]>neck-.17f*trunk&&y>neck-.12f*trunk&&y<neck+.74f*trunk)return 1;
 }
 return 0;
}
static int oldClip32[12];
int UiPrevious32(int i){return oldClip32[i];}
static int clip31[12],age31[12];
static float retreat33[12];
float UiRetreat33(int i){return retreat33[i];}
int UiFrame33(void){return BtlChar_FrameMod(0x7fffffff);}
int UiKey31(int i){return clip31[i]*32+age31[i];}
/* Short physical dodges. No contact tickets, gauge writes or movement
   here. Cache one decision per windup so the dodge cannot feed back
   into its own incoming-height measurement. */
int UiPath46(int i){
 Air21 *a=&air21[i];
 unsigned age=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->avoidStart;
 unsigned span=a->avoidKind==5||a->avoidKind==7||a->avoidKind==1?26:a->avoidKind==9?20:14;
 if(!a->avoidKind||age>=span||AirAge37(i)>=0||Low23(i)||travel17[i].n)return 0;
 return a->avoidKind*64+(a->avoidSide>0?32:0)+age;
}
/* Read a kick from the moving ankle and the preceding direction of
   travel. A rising foot in a close horizontal arc takes priority over
   a trailing wrist, but a slow step cannot start an acrobatic dodge. */
static void kick51(int i,int a,int key,BtlActJPose *to,int role,int age){
 Air21*g=air21+i;
 Sample17 *cur=now17+a,*prev=prev17+a;
 unsigned t=BtlChar_FrameMod(0x7fffffff),elapsed=t-g->avoidStart;
 if(!to||cur->obj!=prev->obj||cur->tick!=prev->tick+1||cur->tick!=now17[i].tick||
    AirAge37(i)>=0||Low23(i)||travel17[i].n)return;
 if((g->avoidKind==1&&elapsed<16)||(g->avoidKind==7&&elapsed<26)||(g->avoidKind==8&&elapsed<14)||(g->avoidKind==9&&elapsed<16))return;
 if(key==75||key==18||key==23||key==33)return;
 float sn=Mathf_Sin(to->rot.y),cs=Mathf_Cos(to->rot.y);
 float best=0,lane=0;
 int which=-1,low=0;
 for(int j=4;j<=5;j++){
  if(!cur->ok[j]||!prev->ok[j])continue;
  float *b=cur->p[j],*p=prev->p[j],dx=b[0]-p[0],dz=b[2]-p[2];
  float x=b[0]-to->pos.x,z=b[2]-to->pos.z;
  float depth=x*sn+z*cs,side=x*cs-z*sn,forward=-dx*sn-dz*cs,cross=dx*cs-dz*sn;
  float h=to->pos.y-b[1],rise=p[1]-b[1];
  if(depth<-.8f||depth>22.f||__builtin_fabsf(side)>13.f)continue;
  float top=role==212?11.8f:9.55f;
  int sweep=age>=1&&key>=3&&h<5.8f&&rise<1.f&&forward>2.4f&&depth<8.5f&&__builtin_fabsf(cross)>1.6f;
  if(!sweep && !(h+.85f*rise>top&&h>6.2f&&
       ((forward>1.1f&&h>top-.8f)||(rise>1.8f&&forward>-.7f)||(h>top&&depth<7&&rise>1.f))))continue;
  float score=forward+.55f*rise+.23f*__builtin_fabsf(cross)+.18f*(22-depth);
  if(score<=best)continue;
  best=score;which=j;lane=side-.78f*cross;low=sweep;
 }
 if(which<0)return;
 if(__builtin_fabsf(lane)<.42f)lane=which==4?-1.f:1.f;
 int chain=key==17||key==90;
 if(chain&&g->avoidKind==5&&elapsed<6)t=g->avoidStart;
 g->avoidKind=low?1:chain?7:key==72?9:8;
 g->avoidStart=t;g->avoidSide=lane>0?-1:1;
}
static void anticipate46(int i,int a,int key,BtlActJPose *to,int role){
 Sample17 *cur=&now17[a],*old=&prev17[a],*def=&now17[i];
 Air21 *path=&air21[i];
 unsigned now=BtlChar_FrameMod(0x7fffffff);
 if(!to||!def->ok[9]||!def->ok[8]||cur->obj!=old->obj||old->tick+1!=cur->tick||
    cur->tick!=def->tick||AirAge37(i)>=0||Low23(i)||travel17[i].n)return;
 float sn=Mathf_Sin(to->rot.y),cs=Mathf_Cos(to->rot.y);
 float unit=role==212?15.1f:11.3f;
 float best=1e8f,height=0,across=0,rise=0,offset=0,closing=0;
 int limb=-1;
 for(int j=0;j<6;j++){
  /* A planted foot in the chamber of a charged punch is not a sweep. */
  if((j>=4&&(key==23||key==33))||j==2||j==3||!cur->ok[j]||!old->ok[j])continue;
  float *p=cur->p[j],*q=old->p[j];
  float x=p[0]-to->pos.x,z=p[2]-to->pos.z;
  float dx=p[0]-q[0],dz=p[2]-q[2],dy=q[1]-p[1];
  float speed=dx*dx+dz*dz,approach=-x*dx-z*dz;
  float t=approach/(speed+.01f);t=t<0?0:t>1.65f?1.65f:t;
  float bx=x+dx*t,bz=z+dz*t;
  float score=bx*bx+bz*bz+.08f*(x*x+z*z)+(approach<=0?6.f:0);
  if(score>=best)continue;
  best=score;limb=j;offset=bx*cs-bz*sn;across=dx*cs-dz*sn;
  height=(to->pos.y-p[1]+dy*t)/unit;rise=dy/unit;closing=approach;
 }
 if(limb<0)return;
 int kind=0;
 /* The attack family describes the windup. New trajectories use the
    projected point and direction, not a character or costume id. */
 if(key==75)kind=1;
 else if(key==72)kind=2;
 else if(key==17||key==18||key==90)kind=5;
 else if(key==23||key==33||key==3||key==4||key==5||key==11||key==12){
  if(best<70.f&&closing>0){
   if(limb>=4&&height<.39f&&rise<.08f)kind=1;
   else if(rise>.13f&&height<1.35f)kind=2;
   else if(height>.89f&&rise>-.22f)kind=4;
   else kind=3;
  }
 }else if(key<3&&limb<2&&best<38.f&&closing>0&&height>.87f&&
           __builtin_fabsf(across)>1.9f&&rise>-.15f)kind=4;
 /* Keep moving under the return hook even while the fist chambers. */
 unsigned elapsed=now-path->avoidStart;
 if(key==3&&path->avoidKind==4&&elapsed>=5&&elapsed<=9&&!kind)kind=4;
 if(!kind&&(key==33||key==23))kind=3;
 if(!kind)return;
 if((path->avoidKind==1&&elapsed<16)||(path->avoidKind==7&&elapsed<26)||(path->avoidKind==8&&elapsed<12&&key!=75))return;
 if(path->avoidKind==5&&key==18&&now-path->avoidStart<26)return;
 if(path->avoidKind==4&&kind==4&&elapsed>=5&&elapsed<=10){
  path->avoidKind=6;path->avoidStart=now;
  return;
 }
 if(path->avoidKind&&now-path->avoidStart<9){
  if(key==18||kind==path->avoidKind||path->avoidKind==1)return;
 }
 path->avoidKind=kind;path->avoidStart=now;
 path->avoidSide=(__builtin_fabsf(offset)>.48f?offset:across)>0?-1:1;
 if(kind==1&&cur->ok[limb]){
  float *p=cur->p[limb],*q=old->p[limb];
  float origin=(p[0]-to->pos.x)*cs-(p[2]-to->pos.z)*sn-.6f*((p[0]-q[0])*cs-(p[2]-q[2])*sn);
  if(__builtin_fabsf(origin)>.35f)path->avoidSide=origin>0?-1:1;
 }
 /* When a high guard hand is retracting, slip into the space it
    leaves. The other fist is the one about to cross the midline. */
 if(key==23&&limb<2&&closing<0&&height>1.04f&&kind==3)
  path->avoidSide=offset>0?1:-1;
 if(ui_trace())fprintf(stderr,"path46 t%d p%d key%d limb%d h%d rise%d side%d kind%d\n",now,i,key,limb,(int)(100*height),(int)(100*rise),path->avoidSide,kind);
}
/* The floating guard pivots from the ankles. The hip trails the turn,
   and the eyes stay on the attacker. Sample once per combat step. */
float UiTall47(int i){return air21[i].longArm47;}
int UiBeat50(int i){return Gesture24(i)?(int)((unsigned)BtlChar_FrameMod(0x7fffffff)-air21[i].dip):0;}
float UiStance50(int i){return air21[i].stance50;}
float UiStride49(int i){return air21[i].stride49;}
float UiStaff48(int i){return air21[i].staff48;}
float UiLine47(int i){return air21[i].hazard47;}
float UiPressure47(int i){return air21[i].press47;}
float UiTurn47(int i){return air21[i].turn47;}
float UiFollow47(int i){return air21[i].lag47;}
float UiLevel47(int i){return air21[i].level47;}
static float arm47(int a){
 Sample17 *s=now17+a;
 if(!s->ok[0]||!s->ok[2])return 0;
 float d=0;
 for(int j=0;j<3;j++){float v=s->p[0][j]-s->p[2][j];d+=v*v;}
 return Port_sqrtf(d);
}
static void pressure47(int i,int role,int cue,int age,float dist,float closeGuard){
 Air21 *g=air21+i;
 int key=cue&255,src=(cue>>8)-1;
 float weight=0,side=0,level=0,clear=0;
 if(cue&&age<=13){
  Sample17 *a=now17+src;
  int arm=key==2||key==1?1:0;
  float length=arm47(src);
  int tall=length>4.f;
  if(!age){
   g->longArm47=(length-3.05f)*.62f;
   g->longArm47=g->longArm47<0?0:g->longArm47>1?1:g->longArm47;
   g->level47=0;
   if(a->ok[8]){
    BtlActJPose*to=BtlChar_GetPos(BtlChar_Get(i));
    if(to)g->level47=(to->pos.y-a->p[8][1])/20.f;
   }
  }
  level=g->level47;
  if(role==178){
   /* Tall strikers need more backward clearance. Small ones reach
      the skirt below the belt, so clear their line with the shins. */
   static const float entry[]={.24f,.56f,.83f,1,1,.98f,.93f,.83f,.71f,.53f,.34f,.18f,.08f,.02f};
   float v=entry[age];
   if(!tall&&age<2)v=age?.91f:.72f;
   if(key==17||key==18||key==90)v=age<3?v:age<10?1.f:v;
   if(key==75)v=0;
   weight=v*(tall?1.f:level<.70f?.84f:.90f);
   side=weight*(arm?1.f:-1.f);
  }else if(key==0||key==1||key==23||key==33){
   float near=dist<115.f?1.f:dist<145.f?(145.f-dist)/30.f:0;
   static const float pull[]={.84f,.96f,1,.99f,.92f,.75f,.50f,.28f,.12f,.04f,0,0,0,0};
   if(role==212&&age&&key==0&&dist>115.f&&dist<145.f){
    float extended=(145.f-dist)/21.f;
    near=extended<1.f?extended:1.f;
   }
   weight=near*pull[age];
  }
 }
 /* During recovery, watch the limb closest to the original guard.
    Base the release on the striker, never on the displaced defender. */
 if(cue&&age<=(key==90||(role==83&&key==11)?31:23)){
  BtlActJPose *p=BtlChar_GetPos(BtlChar_Get(i));
  Sample17 *a=now17+src,*b=prev17+src;
  if(p&&b->obj==a->obj&&b->tick+1==a->tick){
   for(int j=0;j<8;j++){
    if(!a->ok[j]||!b->ok[j])continue;
    float *l=a->p[j],*m=b->p[j];
    float y=p->pos.y-l[1];
    if(y<3||y>22)continue;
    float x=l[0]-p->pos.x,z=l[2]-p->pos.z;
    float dx=l[0]-m[0],dz=l[2]-m[2];
    float k=-(x*dx+z*dz)/(.1f+dx*dx+dz*dz);
    k=k<0?0:k>1.12f?1.12f:k;
    x+=k*dx;z+=k*dz;
    float radius=role==83&&(key==90||key==75||key==11)&&age>8?8.65f:6.6f;
    float risk=(radius-Port_sqrtf(x*x+z*z))*.31f;
    if(risk>clear)clear=risk>1.f?1.f:risk;
   }
  }
  if(role==178){
   float reserve=.81f*clear;
   if((key==17&&age<=19)||(key==18&&age<5)){
    if(age>=2||key==18)reserve=.96f;
    if(closeGuard<.95f)closeGuard=.95f;
   }
   if(key==75){
    /* Carry the hem through the returning elbow without a second nod. */
    static const float trim[]={.05f,.13f,.20f,.235f,.24f,.23f,.20f,.14f,.08f,.03f};
    reserve=age>=9&&age<19?trim[age-9]*g->longArm47:0;
   }
   if(weight<reserve)weight=reserve;
  }
 }
 /* Keep the front knee clear at point-blank range while the
    opponent is still in neutral. This changes posture only. */
 if(role==178){
  g->staff48+=(closeGuard>g->staff48?.43f:.18f)*(closeGuard-g->staff48);
  if(g->staff48<.003f)g->staff48=0;
 }
 /* The upright stance is nearly extended. Soften both knees before
    the incoming hand reaches the guard. The pose does not trigger a dodge. */
 if(role==212){
  if(!cue&&clear<.24f*closeGuard)clear=.24f*closeGuard;
  if(cue&&!age&&key==0&&g->press47<.22f){
   weight*=.61f;
   clear*=.68f;
  }
 }
 if(cue&&role==83&&key==23&&age>13&&clear<closeGuard)
  clear+=.44f*(closeGuard-clear);
 if(!cue&&role==83&&closeGuard>0&&g->hazard47<closeGuard)
  clear=g->hazard47+.50f*(closeGuard-g->hazard47);
 else if(!cue&&role==83&&clear<closeGuard)clear=closeGuard;
 g->hazard47+=(clear>g->hazard47?.72f:.28f)*(clear-g->hazard47);
 if(g->hazard47<.009f)g->hazard47=0;
 float rate=weight>g->press47?(role==178?.82f:1.f):.30f;
 g->press47+=rate*(weight-g->press47);
 /* Evaluate lateral origin in the defender's frame, before a hook
    crosses the center line. Ignore receding limbs, toes on the floor
    and estimates from a different actor. Latch the best approach. */
 if(cue && age<4){
  Sample17 *s=now17+src,*old=prev17+src;
  BtlActJPose *p=BtlChar_GetPos(BtlChar_Get(i));
  if(!age){g->speed50=0;g->pick50=-1;}
  if(p&&s->obj==old->obj&&old->tick+1==s->tick){
   float sn=Mathf_Sin(p->rot.y),cs=Mathf_Cos(p->rot.y);
   for(int j=0;j<=5;j++){
    if(j==2||j==3||!s->ok[j]||!old->ok[j])continue;
    float *b=s->p[j],*a=old->p[j];
    float x=b[0]-p->pos.x,z=b[2]-p->pos.z,dx=b[0]-a[0],dz=b[2]-a[2];
    float lateral=x*cs-z*sn,across=dx*cs-dz*sn,close=-dx*sn-dz*cs;
    float depth=x*sn+z*cs,height=p->pos.y-b[1];
    if(depth<-.5f||height<2.3f||height>30.f)continue;
    if(j>=4 && height<5.f && depth>6.f && close<5.f)continue;
    if(close<.24f && !(j<2 && close>0 && depth<5.f && __builtin_fabsf(across)>2.f))continue;
    float offset=lateral-.44f*across;
    if(__builtin_fabsf(offset)<.48f)continue;
    float score=close+.16f*__builtin_fabsf(across)-.09f*depth;
    if(score<.04f||score<=g->speed50*1.55f)continue;
    g->pick50=j;g->speed50=score;g->lane50=offset;
   }
  }
 }
 float desired50=g->lane50>0?1.f:g->lane50<0?-1.f:role==212?-1.f:1.f;
 if(g->stride49<.05f||(!age&&g->stride49<.2f))g->stance50=desired50;
 else{
  float change=desired50-g->stance50;
  g->stance50+=change>.31f?.31f:change<-.31f?-.31f:change;
 }
 /* Advance once per battle tick. Let the hips follow a change of side
    only once, independent of how many cameras draw this fighter. */
 int ground49=cue&&age<(role==178&&key==17?17:9)&&key!=75&&(role==178||key==0||key==1||key==23||key==33||key==2||key==3||key==4||key==5);
 float drive49=ground49?(role==178?.155f:.185f):-.124f;
 g->stride49+=drive49;
 if(g->stride49>1)g->stride49=1;
 if(g->stride49<0)g->stride49=0;
 g->lag47+=.40f*(g->turn47-g->lag47);
 g->turn47+=.42f*(side-g->turn47);
 if(g->press47<.005f)g->press47=0;
}
/* Nothing to dodge yet: the anticipation fades. */
static void ui_rest(int i){
 waist17[i]*=.6f;high17[i]*=.6f;brace17[i]*=.6f;sweep17[i]*=.6f;reachLeg17[i]*=.6f;roll18[i]*=.6f;trail18[i]*=.6f;velocity18[i]=0;cue17[i]=hold17[i]=0;
}
static void prepare17(int i,BtlActJChr*c,int role){
 extern int Port_IsEnemy(int,int);
 int lowArm33=0; int cue=0,window=10,longSweep=0; float turn=0;
 float closeGuard=0,pivot=0,waist=0,high=0,jab=0,sweep=0,best=484;
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 Sample17*d=&now17[i];
 if(clip31[i]&&++age31[i]>=(clip31[i]==5?17:11))clip31[i]=age31[i]=0;
 if(!g||g->health<=0||uiPending[i]||travel17[i].n||BtlChar_TestFlag(c,0xBE)||
   0){
  air21[i].lane50=air21[i].stance50=air21[i].stride49=air21[i].staff48=air21[i].hazard47=air21[i].press47=air21[i].lag47=air21[i].turn47=0;air21[i].avoidKind=0;retreat33[i]=0;clip31[i]=age31[i]=0;longSweep17[i]=0;if(!travel17[i].n||!g||g->health<=0||uiPending[i])air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;return;
 }
 for(int a=0;a<BtlChar_GetCount()&&a<12;a++){
  BtlActJChr*src=BtlChar_Get(a);
  if(a==i||!src||!Port_IsEnemy(i,a))continue;
  int key=BtlAtk_GetId(src),act=BtlAct_GetCurrent(src);
  if((role==83||role==212)&&(key<0||key==23||key==33)&&(act==11||act==14||act==75)&&BtlAct_GetCurrent(c)==11){
   BtlActJPose *p=BtlChar_GetPos(c),*q=BtlChar_GetPos(src);
   if(p&&q){
    float x=q->pos.x-p->pos.x,z=q->pos.z-p->pos.z,y=q->pos.y-p->pos.y;
    float gap=Port_sqrtf(x*x+y*y+z*z);
    float proximity=(12.5f-gap)*.48f;
    if(proximity>closeGuard&&x*Mathf_Sin(p->rot.y)+z*Mathf_Cos(p->rot.y)>.82f*gap)
     closeGuard=proximity>.86f?.86f:proximity;
   }
  }
  /* Test the neutral grip line against the incoming arm, even before
     the hit flag goes live. Never chase the displaced hand itself. */
  if(role==178&&BtlAct_GetCurrent(c)==11){
   BtlActJPose *p=BtlChar_GetPos(c);
   Sample17 *s=now17+a;
   if(p){
    float sn=Mathf_Sin(p->rot.y),cs=Mathf_Cos(p->rot.y);
    for(int j=0;j<8;j++)if(s->ok[j]){
     float x=s->p[j][0]-p->pos.x,z=s->p[j][2]-p->pos.z,h=p->pos.y-s->p[j][1];
     float u=x*cs-z*sn-4.3f,v=x*sn+z*cs-4.4f;
     float w=(7.2f-Port_sqrtf(u*u+v*v))*.27f;
     if(h>2&&h<26&&w>closeGuard)closeGuard=w>1?1:w;
    }
   }
  }
  /* Palm wave winds up with 46 already set. Only anticipate on its release. */
  static unsigned palmStart[12][12],palmPrev[12][12];
  int palm=key==46&&burst17(src,key);
  unsigned now=BtlChar_FrameMod(0x7fffffff);
  if(palm){
   if(!now||now-palmPrev[i][a]>1)palmStart[i][a]=now;
   palmPrev[i][a]=now;
  }
  if((palm?now-palmStart[i][a]==8:key==127&&burst17(src,key))&&!BtlChar_IsFrozen(c)){
   BtlActJPose*f=BtlChar_GetPos(src),*p=BtlChar_GetPos(c);
   if(f&&p){
    float dx=p->pos.x-f->pos.x,dz=p->pos.z-f->pos.z,dy=p->pos.y-f->pos.y;
    float front=dx*Mathf_Sin(f->rot.y)+dz*Mathf_Cos(f->rot.y);
    if(front>0&&front*front>.81f*(dx*dx+dz*dz)&&dx*dx+dz*dz+dy*dy<(palm?169:324))
     UiVector17(i,a,0,key,dx,dz);
   }
   continue;
  }
  int pic= !Port_IsBeta25()&&BtlMember_GetActive(src)&&BtlMember_GetActive(src)->chara==22;
  if(!(((act==94&&key==72)||(act==96&&key==11))||(act==68&&key>=0&&key<=5)||(act==75&&(key==23||key==33))||(act==99&&(key==17||key==18))||(act==96&&key==12)||(act==95&&key==75)||(act==101&&key==90)))continue;
  BtlActJPose*from=BtlChar_GetPos(src),*to=BtlChar_GetPos(c);
  if(!from||!to)continue;
  float x=from->pos.x-to->pos.x,z=from->pos.z-to->pos.z,y=from->pos.y-to->pos.y;
  float dist=x*x+z*z+y*y;
  float reach47=arm47(a)*3.9f;
  if(reach47<15.f)reach47=15.f;
  if(dist>best||dist>reach47*reach47||x*Mathf_Sin(from->rot.y)+z*Mathf_Cos(from->rot.y)>-.55f*Port_sqrtf(dist))continue;
  /* During Whis recovery finish only the last gesture. Do not start
     another and then snap back at impact. */
  best=dist;
  cue=(a+1)*256+key;
  longSweep=pic&&key==75;
  window=longSweep?14:key==11?17:key==72?12:key==17?14:key==75?9:key==23?11:10;
  pivot=jab=sweep=high=waist=0;
  turn=0;
  if(role!=178 && ((act==68 && key<=3)||(act==75&&key==23))){
   if(cue17[i]!=cue){
    Sample17*att=&now17[a];
    hand18[i]=key==0||key==3?1.f:-1.f;
    if(att->ok[0]&&att->ok[1]){
     float reach=(att->p[0][0]-att->p[1][0])*x+(att->p[0][2]-att->p[1][2])*z;
     if(__builtin_fabsf(reach)>2)hand18[i]=reach<0?1.f:-1.f;
    }
   }
   turn=hand18[i];
  }
  if(key==75&&d->ok[4]&&d->ok[5]){
   if(sweep17[i]<.05f)nearFoot17[i]=x*(d->p[5][0]-d->p[4][0])+z*(d->p[5][2]-d->p[4][2])>0;
   sweep=1;
  }else{
   /* Long reach threatens the hip even with the neck clear. */
   Sample17*att=&now17[a];
   int hand=turn<0?1:0;
   lowArm33=att->ok[hand]&&d->ok[8]&&att->p[hand][1]>d->p[8][1]+2.f;
   float reach=0;
   if(att->ok[0]&&att->ok[2])for(int j=0;j<3;j++){
    float v=att->p[0][j]-att->p[2][j];reach+=v*v;
   }
   if(pic&&act==96&&key==11)waist=1;
   if(act==68&&key==4){waist=1;if(reach>6.4f)pivot=1;}
   if(role==178){if(act==68&&key==3&&reach>6.4f)high=1;}
   else if(high17[i]<.32f&&headLane25(i,a,to))high=1;
   jab=key>=4||reach>6.4f?1.f:(key&1)?1.f:(role==212?.52f:.91f);
  }
 }
 /* Attack ids linger through recovery. Let the body return once the
    striking limb has passed, even before the engine clears the id. */
 if(cue17[i]!=cue){cue17[i]=cue;hold17[i]=0;}
 if(cue&&(role==83||role==212)&&hold17[i]<2){
  int k=cue&255;
  if(!hold17[i]||!air21[i].avoidKind||(unsigned)BtlChar_FrameMod(0x7fffffff)-air21[i].avoidStart>10)
   anticipate46(i,(cue>>8)-1,k,BtlChar_GetPos(c),role);
 }
 if(cue&&(role==83||role==212)&&hold17[i]<7)
  kick51(i,(cue>>8)-1,cue&255,BtlChar_GetPos(c),role,hold17[i]);
 pressure47(i,role,cue,hold17[i],best,closeGuard);
 if(hold17[i]<32)hold17[i]++;
 if((role==83||role==212)&&UiPath46(i)){
  high=waist=pivot=jab=0;
  high17[i]=waist17[i]=brace17[i]=0;
 }
 if(role==83||role==212){
  if(sweep||waist||UiPath46(i))clip31[i]=age31[i]=0;
  else if((high&&clip31[i]!=5)||(jab&&hold17[i]==1&&(!clip31[i]||age31[i]>=5))){
   int key=cue&255;
   oldClip32[i]=clip31[i]*32+age31[i];
   clip31[i]=high?5:key==1||key==23?3:key==2?1:lowArm33?2:turn<0?4:2;
   age31[i]=0;
   if(ui_trace())fprintf(stderr,"psa31 t%d p%d clip%d key%d\n",BtlChar_FrameMod(0x7fffffff),i,clip31[i],key);
  }
 }
 /* Stay out of reach during the second extension of a chained punch. */
 float withdraw33=(cue&&((cue&255)==23)&&hold17[i]>=9&&hold17[i]<=16&&role==83)?1.f:0.f;
 retreat33[i]+=(withdraw33?.43f:.30f)*(withdraw33-retreat33[i]);
 if(retreat33[i]<.01f)retreat33[i]=0;
 if(hold17[i]>window)jab=sweep=waist=high=0;
 longSweep17[i]+=((longSweep&&sweep?1.f:0.f)-longSweep17[i])*.43f;
 reachLeg17[i]+=(pivot?.52f:.34f)*(pivot-reachLeg17[i]);
 waist17[i]+=(waist?.65f:.42f)*(waist-waist17[i]);
 if(role==178)high17[i]+=(high?.64f:.36f)*(high-high17[i]);
 else{
  static unsigned last[12];
  unsigned t=BtlChar_FrameMod(0x7fffffff);
  if(high){
   last[i]=t;
   if(ui_trace())fprintf(stderr,"duck25 t%d p%d\n",t,i);
  }
  if(!high17[i]&&!high)last[i]=~0u;
  /* Lead with the shoulder, pass through the low point, then unwind. */
  unsigned age=t-last[i];
  if(!high17[i])arc30[i]=delay30[i]=0;
  if(!high&&!high17[i])age=100;
  float depth=age<7?1.f:age==7?.86f:age==8?.60f:age==9?.30f:0.f;
  float pass=age<2?-.75f:age<7?-.75f+.35f*(age-1):age<10?1.f:0.f;
  if(waist||sweep)depth=pass=0;
  arc30[i]+=.52f*(pass-arc30[i]);
  delay30[i]+=.32f*(arc30[i]-delay30[i]);
  high17[i]+=(depth>high17[i]?.47f:waist||sweep?.75f:.46f)*(depth-high17[i]);
  if(high17[i]<.01f)high17[i]=0;
 }
 if(role==83||role==212){
  Air21 *q=&air21[i];
  if(q->avoidKind==1&&(unsigned)BtlChar_FrameMod(0x7fffffff)-q->avoidStart<19){
   sweep=0;sweep17[i]=0;longSweep17[i]=0;
  }
 }
 /* Unwind before the next strike, carry the remaining velocity across the combo. */
 float goal=turn*(hold17[i]<=4?1.f:hold17[i]==5?.8f:hold17[i]==6?.47f:hold17[i]==7?.2f:0.f);
 velocity18[i]=.39f*velocity18[i]+.29f*(goal-roll18[i]);
 roll18[i]+=velocity18[i];
 trail18[i]+=.42f*(roll18[i]-trail18[i]);
 if(!goal&&__builtin_fabsf(roll18[i])+__builtin_fabsf(velocity18[i])+__builtin_fabsf(trail18[i])<.003f)reset18(i);
 if(role!=178&&jab&&hold17[i]>5&&!waist&&!sweep){
  float release=(hold17[i]-5)*.16f;
  jab*=release<.84f?1-release:.16f;
 }
 brace17[i]+=(jab?.60f:.32f)*(jab-brace17[i]);
 /* Ease into a sweep over three simulation ticks, recover over five. */
 float phase=sweep17[i]+(sweep?.34f:-.2f);
 sweep17[i]=phase<0?0:phase>1?1:phase;
}
void UiTick17(int i){
 BtlActJChr*c=BtlChar_Get(i);
 if(!c){uiModel17[i]=0;UiClear17(i);return;}
 BtlActJMember*m=BtlMember_GetActive(c);
 if(!m){uiModel17[i]=0;UiClear17(i);return;}
 int id=m->chara;
 if(!BtlChar_FrameMod(0x7fffffff)||uiForm[i]!=id){
  pass52[i].dir=0;wave56[i].owner=0;
  retreat33[i]=0;clip31[i]=age31[i]=0;longSweep17[i]=0;air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;lane17[i]=(Lane17){0};lift17[i]=0;meleeTick17[i]=~0u;travel17[i].n=0;style17[i]=0;__builtin_memset(cycle17[i],0,sizeof cycle17[i]);neck17[i]=back17[i]=duck17[i]=0;
  calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;uiAge[i]=0;uiPause[i]=0;uiForm[i]=id;uiPending[i]=uiDir[i]=0;
  __builtin_memset(uiTrack[i],0,sizeof uiTrack[i]);
  if(BtlChar_FrameMod(0x7fffffff))uiLog17(i,-1,-1,0,0,0);
 }
 sample17(i,c);
 if(uiPending[i])UiClear17(i);
 if(uiAge[i]>0)--uiAge[i];
 if(BtlChar_FrameMod(0x7fffffff)>0&&BtlChar_FrameMod(10)==0)uiLog17(i,-1,-2,0,0,0);
 int role=uiSlot17(id);
 extern void *BtlChar_GetObj(BtlActJChr*);
 uiModel17[i]=0;
 if(role>=0 && !Port_NetActive() && !BattleReplay_IsActive() && BtlSeq_GetState()==3){
  uiModel17[i]=BtlChar_GetObj(c);advance17(i);move52(i);if(ui_next(c)||uiAge[i])prepare17(i,c,role);else ui_rest(i);
  uiFlow17(i);
 }else{pass52[i].dir=0;wave56[i].owner=0;calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;}
}
int UiVector17(int i,int a,int type,int key,float vx,float vz){
 if(i<0||i>=12||a<0||a>=12||a==i||Port_NetActive()||BattleReplay_IsActive()||Port_ClashActorBusy(i)||Port_ClashActorBusy(a))return 0;
 BtlActJChr*c=BtlChar_Get(i);
 if(!c||!BtlMember_GetActive(c))return 0;
 int id=BtlMember_GetActive(c)->chara;
 int slot=ui_every(c)?uiSlot17(id):-1;
 /* Techniques and grabs are not for these: a beam counts tick by tick in Port_SpecialAdjustDamage, as always. */
 if(slot<0||type==1||(type==2&&key>=2))return 0;
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 if(!g||g->health<=0)return 0;
 unsigned frame=BtlChar_FrameMod(0x7fffffff);
 int burst=type==0&&a<BtlChar_GetCount()&&burst17(BtlChar_Get(a),key);
 if(burst&&key!=46)key=126;
 UiTrack*t=&uiTrack[i][a][type];
 if(t->key!=key||frame-t->tick>(burst?24:type==2&&key>=2?18:type==0&&key==17?3:2))t->ticket=(UiTicket){0};
 t->tick=frame;t->key=key;
 int beam=(slot==83||slot==212)&&type==2&&key>=2&&key<=4&&area17(a,key)==0;
 if((type==0||beam)&&(slot==83||slot==212)&&uiForm[i]==id&&uiAge[i]>0&&
    (meleeTick17[i]==frame||lane17[i].until==frame+36)&&!t->ticket.resolved&&
    (beam||lane17[i].until==frame+36)){
  if(beam&&lane17[i].until!=frame+36){
   style17[i]=SIDE17;start17(i,key,vx,vz);
  }
  t->ticket=(UiTicket){1,1};t->zone=0;
  uiLog17(i,a,type,key,COVERED,0);return 1;
 }
 /* One body movement covers simultaneous melee from several attackers. */
 if(type==0&&(slot==83||slot==212)&&uiForm[i]==id&&meleeTick17[i]==frame&&uiAge[i]==12){
  t->ticket=(UiTicket){1,1};t->zone=0;
  uiLog17(i,a,type,key,COVERED,0);return 1;
 }
 UiResult r=ui_contact(i,c,&t->ticket);
 if(r.move==COVERED&&t->zone&&frame-t->zoneStart>=5){
  if((slot==83||slot==212)&&!uiPending[i]){
   /* Escape the secondary wave as part of the same paid technique. */
   if(t->zone==1&&!travel17[i].n){
    t->zone=2;style17[i]=SIDE17;
    uiDir[i]^=1;side17[i]=0;
    start17(i,2,vx,vz);
    uiAge[i]=12;uiFlow17(i);
   }
   uiLog17(i,a,type,key,COVERED,0);return 1;
  }
  t->ticket.avoided=0;
  UiClear17(i);
  uiLog17(i,a,type,key,HIT,0);return 0;
 }
 if(r.move==COVERED){uiLog17(i,a,type,key,r.move,0);return 1;}
 if(r.move){
  wave56[i].owner=0;
  t->zone=type==2&&key>=2&&area17(a,key)==3;
  t->zoneStart=frame;
  if(type==0)meleeTick17[i]=frame;
  if(type!=2||key>=2)air21[i].lowSide=0;
  if(type!=0||burst||key==85||key==86||key==181)air21[i].avoidKind=0;
  uiDir[i]^=1;side17[i]=0;
  strikeX17[i]=strikeZ17[i]=0;
  if(a<BtlChar_GetCount()){
   BtlActJChr*src=BtlChar_Get(a);
   if(src){
    BtlActJPose*from=BtlChar_GetPos(src),*here=BtlChar_GetPos(c);
    strikeX17[i]=from->pos.x-here->pos.x;
    strikeZ17[i]=from->pos.z-here->pos.z;
   }
  }
  int shape=type==0&&key!=85&&key!=86&&key!=181?contact17(i,a):0;
  style17[i]=shape?shape:choose17(i,type,key);
  if(type==2&&key<2){
   start17(i,-1,vx,vz);
   Air21*air=air21+i;
   if((slot==83||slot==212)&&air->stamp==frame&&travel17[i].n&& !uiPending[i]){
    BtlActJPose*p=BtlChar_GetPos(c);
    float height=p->pos.y-air->y;
    float dir=travel17[i].x*Mathf_Cos(p->rot.y)-travel17[i].z*Mathf_Sin(p->rot.y);
    if(!Phase21(i)&&(!air->dir||frame-air->start>27)){
     int follow=air->last&&frame-air->last<=14;
     int rising=air->vy<-.8f;
     int pose=0;
     if(height>=13.f||rising)pose=3;
     else if(!follow&&height>5.f)pose=height>=11.f?1:2;
     else if(follow&&dir*air->prev>0&&frame-air->start>15)
      pose=height>10.5f?3:height>7.f?2:0;
     style17[i]=SIDE17;
     /* A second shot along the same line calls for a low pass under
        the return, reserving the full roll for an actual crossover. */
     int cut50=follow&&dir*air->prev>0&&frame-air->dip>=5&&frame-air->dip<12&&height>6.f&&height<13.f;
     if(cut50)pose=4;
     if(pose==air->gesture&&frame-air->dip<13)pose=0;
     if(pose&&(!air->lowSide||frame-air->dip>=5)){
      air->gesture=pose;air->dip=frame;air->lowSide=(dir>0?1:-1)*(cut50?-1:1);
     }
     int reverse=dir*air->prev<0;
     int lowFollow=air->previousFlip&&height<11.6f&&air->vy>0.f;
     if((reverse||lowFollow)&&air->last&&frame-air->last<=14&&frame-air->start>24&&height<13.f&&height>0&&air->vy>=-.8f){
      /* MUI stands taller than Sign. Measure the crossing against the
         standing torso instead of applying the crouched guard cutoff. */
      float belt=slot==212?10.8f:9.f;
      int skim=slot==212&&height>=9.f&&height<10.25f&&air->vy<=.065f;
      air->flip=!air->previousFlip && !skim && (height<belt || air->vy>.20f);
      /* Low shot: roll. A descending cross shot gives room for a
         diagonal aerial. Flatter mid shots favour a scissor step. */
      air->style37=air->flip?1:height>=10.25f?0:air->vy>.065f?2:3;
      air->avoidKind=0;air->previousFlip=air->flip||air->style37==2;air->lowSide=0;air->start=frame;air->dir=dir>0?1:-1;
     }
    }
    air->prev=dir;air->last=frame;
    if(ui_trace())fprintf(stderr,"pose24 actor%d flip%d low%d gesture%d\n",i,air->flip,(int)(Low23(i)*100),Gesture24(i));
    if(ui_trace())fprintf(stderr,"air21 t%d h%d vy%d dir%d phase%d\n",frame,(int)(height*100),(int)(air->vy*100),(int)(dir*100),(int)(Phase21(i)*100));
   }
  }
  /* Physical strikes and grabs stay in place. */
  if(burst){style17[i]=SIDE17;start17(i,slot==178?ANGEL_BURST47:2,vx,vz);}
  if(type==1){
   style17[i]=SIDE17;
   if(slot==83||slot==212||slot==178)rush52(i,a);
  }else if(type==2||burst)pass52[i].dir=0;
  if(type==2&&key>=2){
   int kind=area17(a,key);
   if(ui_trace())fprintf(stderr,"kind17 t%d k%d range%d\n",frame,kind,(int)Port_sqrtf(strikeX17[i]*strikeX17[i]+strikeZ17[i]*strikeZ17[i]));
   style17[i]=SIDE17;
   if(kind==3)retreat17(i,a,key);else if(wide56(i,a,key))follow56(i,zones17[i],1);else start17(i,kind==4?5:key,vx,vz);
  }
  uiAge[i]=12;uiFlow17(i);
  if(ui_trace())fprintf(stderr,"variant17 frame%d actor%d key%d style%d\n",frame,i,key,style17[i]);
 }
 uiLog17(i,a,type,key,r.move,r.cost);
 return r.move!=0;
}

int Ui17(int i,int a,int type,int key){return UiVector17(i,a,type,key,0,0);}
int UiReady17(int i){
 return (unsigned)i<12&&uiModel17[i]&&(!travel17[i].n||meleeTick17[i]==BtlChar_FrameMod(0x7fffffff))&&uiSlot17(uiForm[i])>=0&&
 !uiPending[i]&&BtlMember_GetActive(BtlChar_Get(i))->chara==uiForm[i]&&ui_next(BtlChar_Get(i));
}
