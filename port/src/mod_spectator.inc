/*
 * Round 132: a camera of its own for the fights nobody plays (COM against COM, automatic fights). It stands beside the
 * two who matter, far enough for both to be in the picture, and changes subject when something happens elsewhere: a
 * clash, a technique, somebody about to fall. Who to follow and for how long: cam_r132.h (Neon, with Gemini's rules: a
 * shot lasts two and a half seconds at least). Opening the frame at once and closing it slowly is an idea of NauTaro's
 * DBZ BT4 Tag Team Decomp. A technique's own scenes, clashes, intros and endings keep the game's camera.
 * Local only. Settings spectator_camera, spectator_camera_follow (0: the director; 1..10: that fighter).
 */
#include "cam_r132.h"
extern int BtlCharApi_HasCamPriority(int),BtlCam_TraceStage(void*,void*,void*,float*,int*);
typedef struct {CamR132State dir;int live,primary,secondary,native,tick,side;float eye[4],rot[4],focus[3],dist,yaw,hp[CAM_R132_MAX_FIGHTERS],burst[CAM_R132_MAX_FIGHTERS];
 int secWant,secHold,shots,frames,inside,blocked,ticks,own;} ScState;
static ScState sSc;
#define SC_BODY 9.f     /* the middle of a body over its feet (y grows downwards) */
#define SC_TX .52f      /* half the picture's width and height at distance 1, of a 4:3 view */
#define SC_TY .44f
static float sc_wrap(float a){while(a>3.14159265f)a-=6.2831853f;while(a<-3.14159265f)a+=6.2831853f;return a;}
extern int Port_ComViewChosen(void); /* round 133: L3 chose a fighter to watch */
static int sc_on(void){void*w=Battle_GetWork();int i,n=tc_count();
 if(!w||gBtlSeq==NULL||n<2||Port_NetActive()||BattleReplay_IsActive()||Port_StoryActive()||BtlSeq_GetState()!=3||!Port_Setting("spectator_camera",1)||Port_ComViewChosen()>=0)return 0;
 for(i=0;i<n;i++)if(Port_TargetHuman(i))return 0;
 return 1;}
void Port_SpectatorReset(void){if(sSc.frames)fprintf(stderr,"bt3: spectator camera: %d s, %d changes of subject, %d per cent of the time its own, %d per cent with both in the picture, %d per cent with a wall behind\n",sSc.ticks/30,sSc.shots,(int)((long long)sSc.frames*100/(sSc.ticks>0?sSc.ticks:1)),(int)((long long)sSc.inside*100/sSc.frames),(int)((long long)sSc.blocked*100/sSc.frames));
 memset(&sSc,0,sizeof(sSc));cam_r132_reset(&sSc.dir);sSc.side=1;}
static int sc_clash(int i){int a=tc_act(i);return a>=0xFA&&a<=0xFC;}
static int sc_scene(int i){return BtlCharApi_HasCamPriority(as_read(BtlChar_Get(i),12))||ChrCam_IsCutActive(BtlChar_Get(i));}
/* The distance from which a point at (right,up,ahead) of the focus is in the picture. */
static float sc_need(float right,float up,float ahead){float x=(fabsf(right)+14.f)/(SC_TX*.8f),y=(fabsf(up)+14.f)/(SC_TY*.8f);return (x>y?x:y)-ahead;}
static void sc_direct(void){CamR132Fighter f[CAM_R132_MAX_FIGHTERS];CamR132Cfg cfg=cam_r132_cfg_default();CamR132Out o;int i,n=tc_count(),want=Port_Setting("spectator_camera_follow",0);
 if(n>CAM_R132_MAX_FIGHTERS)n=CAM_R132_MAX_FIGHTERS;
 cfg.min_hold_ticks=75;cam_r132_zero(f,(int)sizeof(f));
 for(i=0;i<n;i++){int mx,hp;f[i].rival_idx=-1;if(!tc_present(i))continue;
  f[i].active=1;hp=tc_hp(i);mx=as_read(tc_gauge(i),0x44);if(mx<1)mx=1;f[i].alive=hp>0;f[i].hp_pct=(int)((long long)hp*100/mx);
  if(sSc.hp[i]>0.f&&(float)hp<sSc.hp[i])sSc.burst[i]+=(sSc.hp[i]-(float)hp)*100.f/(float)mx;
  sSc.hp[i]=(float)hp;sSc.burst[i]*=.97f;f[i].recent_dmg_pct=(int)(sSc.burst[i]*3.f);
  f[i].rival_idx=gPortTarget[i];if(f[i].rival_idx>=n||f[i].rival_idx==i)f[i].rival_idx=-1;
  f[i].dist_q8=f[i].rival_idx>=0?(int)(tc_dist(i,f[i].rival_idx)*256.f):0;
  if(sc_clash(i))f[i].event_flags|=CAM_R132_EVT_CLASH;
  if(sc_scene(i))f[i].event_flags|=CAM_R132_EVT_ULTIMATE;
  if(hp>0&&f[i].hp_pct<=12)f[i].event_flags|=CAM_R132_EVT_NEAR_KO;}
 if(want>0&&want<=n)cam_r132_set_manual(&sSc.dir,want-1);else cam_r132_set_auto(&sSc.dir);
 o=cam_r132_step(&sSc.dir,&cfg,f,n);
 if(o.primary!=sSc.primary||!sSc.live){int swap=sSc.live&&o.primary==sSc.secondary&&o.secondary==sSc.primary;if(!swap){sSc.shots+=o.primary!=sSc.primary;if(o.transition==CAM_R132_TR_CUT||!sSc.live||(o.primary>=0&&sSc.primary>=0&&tc_dist(o.primary,sSc.primary)>250.f))sSc.live=0;}}
 /* its rival changes: only when it lasts half a second, so the picture does not swing to and fro */
 if(o.primary==sSc.primary&&sSc.live&&sSc.secondary>=0&&o.secondary!=sSc.secondary&&tc_present(sSc.secondary)&&tc_hp(sSc.secondary)>0){
  if(o.secondary!=sSc.secWant){sSc.secWant=o.secondary;sSc.secHold=0;}
  if(++sSc.secHold<15)o.secondary=sSc.secondary;}
 else sSc.secHold=0;
 sSc.ticks++;sSc.primary=o.primary;sSc.secondary=o.secondary;}
extern int Port_ComViewWide(void); /* round 210: everybody in the picture */
static int sc_wide(float*eye,float*rot){float lo[3],hi[3],mid[3],fw[3],rt[3],need=90.f,*p,pitch=-.30f;int i,k,n=tc_count(),m=0;
 for(i=0;i<n;i++){if(!tc_present(i)||tc_hp(i)<=0||!(p=tc_pos(i)))continue;for(k=0;k<3;k++){if(!m||p[k]<lo[k])lo[k]=p[k];if(!m||p[k]>hi[k])hi[k]=p[k];}m++;}
 if(!m)return 0;
 for(k=0;k<3;k++)mid[k]=(lo[k]+hi[k])*.5f;mid[1]-=SC_BODY;
 if(!sSc.live){memcpy(sSc.focus,mid,sizeof(mid));sSc.dist=0.f;}else for(k=0;k<3;k++)sSc.focus[k]+=(mid[k]-sSc.focus[k])*.08f;
 sSc.yaw=sc_wrap(sSc.yaw+.0025f);
 fw[0]=sinf(sSc.yaw)*cosf(pitch);fw[1]=-sinf(pitch);fw[2]=cosf(sSc.yaw)*cosf(pitch);rt[0]=cosf(sSc.yaw);rt[1]=0.f;rt[2]=-sinf(sSc.yaw);
 for(i=0;i<n;i++){float x,y,z,r;if(!tc_present(i)||tc_hp(i)<=0||!(p=tc_pos(i)))continue;x=p[0]-sSc.focus[0];y=p[1]-SC_BODY-sSc.focus[1];z=p[2]-sSc.focus[2];
  r=sc_need(x*rt[0]+z*rt[2],y,x*fw[0]+y*fw[1]+z*fw[2]);if(r>need)need=r;}
 if(need>700.f)need=700.f;
 sSc.dist+=(need-sSc.dist)*(sSc.live?need>sSc.dist?.15f:.03f:1.f);
 for(k=0;k<3;k++)sSc.eye[k]=sSc.focus[k]-fw[k]*sSc.dist;
 sSc.eye[3]=1.f;sSc.rot[0]=pitch;sSc.rot[1]=sSc.yaw;sSc.rot[2]=0.f;sSc.rot[3]=1.f;sSc.live=1;
 memcpy(eye,sSc.eye,16);memcpy(rot,sSc.rot,16);return 1;}
/* One tick. 0: the game's camera; 1: eye and rot are ours; 2: the game's camera of fighter *who. */
int Port_SpectatorCamera(int side,float*eye,float*rot,int*who){float *a,*b,mid[3],fw[3],rt[3],dx,dz,flat,axis,want,need,d,frac=1.f,goal[4],from[4],out[4],pitch;int k;
 if(!sc_on()){sSc.live=0;sSc.native=0;return 0;}
 if(side==0&&!as_paused())sc_direct();
 else {if(sSc.primary<0||(!sSc.live&&!sSc.native))return 0;*who=sSc.primary;if(sSc.native)return 2;memcpy(eye,sSc.eye,16);memcpy(rot,sSc.rot,16);return 1;}
 if(sSc.primary<0||!tc_present(sSc.primary))return 0;
 *who=sSc.primary;
 if(Port_ComViewWide()&&!sc_scene(sSc.primary)){sSc.native=0;return sc_wide(eye,rot);}
 if(sc_scene(sSc.primary)||sc_clash(sSc.primary)){sSc.native=8;sSc.live=0;return 2;}
 if(sSc.native>0){sSc.native--;if(sSc.native)return 2;}
 a=tc_pos(sSc.primary);b=sSc.secondary>=0&&tc_present(sSc.secondary)?tc_pos(sSc.secondary):a;if(!a||!b)return 0;
 dx=b[0]-a[0];dz=b[2]-a[2];flat=sqrtf(dx*dx+dz*dz);axis=flat>4.f?atan2f(dx,dz):sSc.yaw-1.2f*(float)sSc.side;
 /* beside them when they are near, over the shoulder when they are far apart */
 d=flat<90.f?1.35f:flat>420.f?.22f:1.35f-(flat-90.f)*(1.13f/330.f);
 if(!sSc.live)sSc.side=sc_wrap(sSc.yaw-axis)<0.f?-1:1;
 want=axis+d*(float)sSc.side;
 {float other=sc_wrap(axis-d*(float)sSc.side-sSc.yaw),same=sc_wrap(want-sSc.yaw);if(sSc.live&&fabsf(other)+.9f<fabsf(same)){sSc.side=-sSc.side;want=axis+d*(float)sSc.side;}}
 k=0;for(;k<3;k++)mid[k]=(a[k]+b[k])*.5f;mid[1]-=SC_BODY;
 if(!sSc.live){sSc.yaw=sc_wrap(want);memcpy(sSc.focus,mid,sizeof(mid));sSc.dist=0.f;}
 else {float turn=sc_wrap(want-sSc.yaw)*.06f;if(turn>.05f)turn=.05f;if(turn<-.05f)turn=-.05f;sSc.yaw=sc_wrap(sSc.yaw+turn);for(k=0;k<3;k++)sSc.focus[k]+=(mid[k]-sSc.focus[k])*.22f;}
 pitch=-.12f-(flat>200.f?.06f:0.f);
 fw[0]=sinf(sSc.yaw)*cosf(pitch);fw[1]=-sinf(pitch);fw[2]=cosf(sSc.yaw)*cosf(pitch);rt[0]=cosf(sSc.yaw);rt[1]=0.f;rt[2]=-sinf(sSc.yaw);
 for(need=52.f,k=0;k<2;k++){float*p=k?b:a,x=p[0]-sSc.focus[0],y=p[1]-SC_BODY-sSc.focus[1],z=p[2]-sSc.focus[2],r=sc_need(x*rt[0]+z*rt[2],y,x*fw[0]+y*fw[1]+z*fw[2]);if(r>need)need=r;}
 if(need>900.f)need=900.f;
 if(need>sSc.dist)sSc.dist+=(need-sSc.dist)*(sSc.live?.35f:1.f);else sSc.dist+=(need-sSc.dist)*.05f;
 for(k=0;k<3;k++){from[k]=sSc.focus[k];goal[k]=sSc.focus[k]-fw[k]*sSc.dist;}
 from[3]=goal[3]=1.f;memcpy(out,goal,sizeof(out));
 sSc.frames++;
 if(BtlCam_TraceStage(out,goal,from,&frac,NULL)){sSc.blocked++;
  if(frac*sSc.dist<30.f){sSc.native=30;sSc.live=0;return 2;} /* no room for it: the fighter's own camera for a second */
  for(k=0;k<3;k++)out[k]+=fw[k]*2.f;}
 out[3]=1.f;memcpy(sSc.eye,out,sizeof(out));sSc.rot[0]=pitch;sSc.rot[1]=sSc.yaw;sSc.rot[2]=0.f;sSc.rot[3]=1.f;sSc.live=1;
 memcpy(eye,sSc.eye,16);memcpy(rot,sSc.rot,16);return 1;}
/* After the view is built: are both in the picture? (the summary in the log) */
void Port_SpectatorCheck(void){extern int Port_ProjectPoint(void*,int*,int*);int k,x,y,ok=1;float p[4];
 for(k=0;k<2;k++){int i=k?sSc.secondary:sSc.primary;float*q;if(i<0||!tc_present(i))continue;q=tc_pos(i);if(!q)continue;memcpy(p,q,12);p[1]-=SC_BODY;p[3]=1.f;
  if(!Port_ProjectPoint(p,&x,&y)){ok=0;continue;}x=x/16-1792;y=y/16-1824;if(x<0||x>512||y<0||y>448)ok=0;}
 sSc.inside+=ok;}
