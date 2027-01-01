/* Round 200: dramatic finishes (the idea and the framing are Pyrosea98's, nightly of 31-12-2026). The technique that takes the
   last rival down keeps the winner in its pose, alone on the screen, while the camera closes in on him; then the usual
   scene of the winners goes on. Local versus and team fights, player or CPU. Not in the stories, the tower, tournaments, online
   or replays. Setting dramatic_finish. */
#include "dramatic_finish.h"
extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),Port_TagTourActive(void),Port_TowerFloor(void);
extern int BtlChar_GetCount(void),Port_IsEnemy(int,int),BtlCharApi_GetChara(int);
extern float Port_sinf(float),Port_cosf(float),Port_atan2f(float,float),CameraWallFraction(Vec4*,Vec4*);
extern int Port_ObjFace(int,Vec4*),Port_FinishRivals(int,int); /* two actors, by their names, in any form: mod_assists_native.inc */
extern void BtlCharApi_GetNodePos(int,int,Vec4*);
static int fnWho=-1,fnLost=-1,fnKind,fnClock=-1,fnStyle,fnPin,fnBeat;
static int fn_ok(void){return Battle_GetMode()==0&&!Port_NetActive()&&!BattleReplay_IsActive()&&!Port_StoryActive()&&!Bt2Story_Fighting()&&!Port_TagTourActive()&&Port_TowerFloor()==0&&Port_Setting("dramatic_finish",1);}
static int fn_up(int i){return i>=0&&i<BtlChar_GetCount()&&BtlCharApi_GetHp(Port_FighterObjId(i))>0;}
static int fn_won(void){int i,n=BtlChar_GetCount();if(!fn_up(fnWho))return 0;for(i=0;i<n;i++)if(Port_IsEnemy(fnWho,i)&&fn_up(i))return 0;return 1;}
/* btl_char_member.c: a blow that left `v` without health, and what `a` was doing. */
void Port_FinishBlow(int a,int v,int act){
 fnWho=fnLost=-1;fnPin=0;
 if(a<0||a==v||a>=BtlChar_GetCount()||BtlSeq_GetState()!=3||!FN_Kind(act)||!Port_IsEnemy(a,v)||!fn_ok())return;
 fnWho=a;fnLost=v;fnKind=FN_Kind(act);}
/* btl_char_status_anim.c: 1 keeps the last frame of the technique instead of the motion that follows it. */
int Port_FinishKeep(int a,int prev,int next,int frame){int st;
 if(a<0||a!=fnWho||fnKind==2)return 0; /* round 201: many rushes end with him vanishing, on a motion with no pose in it (arms out): those go on into his stance */
 st=BtlSeq_GetState();
 if((st!=3&&st!=4)||next>=0x105)return 0;
 if(fnPin)return 1;
 if(prev<0x105||prev>=0x16B||frame<=0||!fn_won())return 0;
 fnPin=1;return 1;}
static int fn_enter(void){
 fnClock=-1;if(fnWho<0||!fn_ok()||!BattleResult_IsKo()||!BattleResult_HasWinner()||!fn_won())return 0;
 fnClock=0;fnStyle=FN_Style(fnKind,BtlCharApi_GetChara(Port_FighterObjId(fnWho)),BtlCharApi_GetChara(Port_FighterObjId(fnLost)));
 if(Port_FinishRivals(fnWho,fnLost))fnStyle=3;
 fnBeat=0;
 if(fnStyle==3&&Port_Setting("dramatic_duel",1)){ /* round 201: both of them first, when they are not too far apart */
  Vec4 w,l;float x,y,z,q=BtlCharApi_GetHeight(Port_FighterObjId(fnWho))*8.f;
  BtlCharApi_GetNodePos(Port_FighterObjId(fnWho),46,&w);BtlCharApi_GetNodePos(Port_FighterObjId(fnLost),46,&l);
  x=l.x-w.x;y=l.y-w.y;z=l.z-w.z;if(x*x+y*y+z*z<q*q&&x*x+z*z>1.f&&y*y<.2f*(x*x+z*z))fnBeat=FN_BEAT+(fnKind==2?26:0);} /* (the flash of a rush first) */
 {extern void Port_FinishLog(int,int,int,int,int); /* (the object holds the id of the model, not the roster's) */Port_FinishLog(fnWho,fnLost,fnKind,fnStyle,fnPin);}
 return 1;}
static void fn_exit(void){fnClock=-1;fnWho=fnLost=-1;fnPin=0;}
static int fn_on(void){return fnClock>=0&&fnWho>=0&&BtlSeq_GetState()==4;}
int Port_FinishHold(int a){return a==fnWho&&fn_on()&&fnPin;}
static int fn_both(void){return fn_on()&&fnClock<fnBeat;}
/* The first beat of a duel: from behind the winner, over his shoulder, to the one who falls. */
static int fn_view_both(Vec4*eye,Vec4*rot){
 int o=Port_FighterObjId(fnWho),v=Port_FighterObjId(fnLost),k;Vec4 w,l,at;float h,a,d,f,g,x,y,z;
 FnShot s=FN_Both(BtlCharApi_GetChara(o),BtlCharApi_GetChara(v),fnClock-(fnBeat-FN_BEAT));
 BtlCharApi_GetNodePos(o,46,&w);BtlCharApi_GetNodePos(v,46,&l);h=BtlCharApi_GetHeight(o);if(h<4.f)h=4.f;
 x=l.x-w.x;z=l.z-w.z;if(x*x+z*z<.25f)return 0;
 a=Port_atan2f(x,z)+3.14159265f;d=s.dist*h;g=BtlCharApi_GetGroundY(o)-h*.15f;
 for(k=0;k<3;k++){float az=a+(k==1?-s.side:s.side);
  eye->x=w.x+Port_sinf(az)*d;eye->z=w.z+Port_cosf(az)*d;eye->y=w.y+h*s.rise;eye->w=1.f;
  if(eye->y>g&&w.y<g)eye->y=g;
  w.w=1.f;f=CameraWallFraction(&w,eye);
  if(f<1.f&&k<2)continue;
  if(f<1.f){f=f*.9f;if(f<.3f)return 0;eye->x=w.x+(eye->x-w.x)*f;eye->y=w.y+(eye->y-w.y)*f;eye->z=w.z+(eye->z-w.z)*f;}
  break;}
 at.x=w.x+(l.x-w.x)*.6f;at.y=w.y+(l.y-w.y)*.6f;at.z=w.z+(l.z-w.z)*.6f; /* nearer to the one who falls */
 x=at.x-eye->x;y=eye->y-at.y;z=at.z-eye->z;d=Port_sqrtf(x*x+z*z);
 rot->y=Port_atan2f(x,z);rot->x=Port_atan2f(y,d);rot->z=s.roll;rot->w=1.f;
 return 1;}
/* btl_cam.c: the view, while it lasts. Y grows downwards. */
int Port_FinishView(Vec4 *eye,Vec4 *rot){int o,k;Vec4 head,dir;FnShot s;float h,a,d,f,g;
 if(!fn_on())return 0;
 if(fn_both()&&fn_view_both(eye,rot))return 1;
 o=Port_FighterObjId(fnWho);BtlCharApi_GetNodePos(o,46,&head);h=BtlCharApi_GetHeight(o);if(h<4.f)h=4.f;
 a=0.f;if(Port_ObjFace(o,&dir))a=Port_atan2f(dir.x,dir.z);else{BtlCharApi_GetRot(o,&dir);a=dir.y;}
 s=FN_Frame(fnStyle,fnClock-fnBeat);g=BtlCharApi_GetGroundY(o)-h*.12f;
 for(k=0;k<3;k++){ /* a wall in the way: the other side of his face, then closer */
  float az=a+(k==1?-s.side:s.side);d=s.dist*h;
  eye->x=head.x+Port_sinf(az)*d;eye->z=head.z+Port_cosf(az)*d;eye->y=head.y+h*s.rise;eye->w=1.f;
  if(eye->y>g&&head.y<g)eye->y=g;
  head.w=1.f;f=CameraWallFraction(&head,eye);
  if(f<1.f&&k<2)continue;
  if(f<1.f){f=f*.9f;if(f<.2f)f=.2f;eye->x=head.x+(eye->x-head.x)*f;eye->y=head.y+(eye->y-head.y)*f;eye->z=head.z+(eye->z-head.z)*f;d*=f;}
  rot->y=az+3.14159265f;rot->x=Port_atan2f(eye->y-(head.y+h*.10f*(s.dist-.6f)),d);rot->z=s.roll;rot->w=1.f;break;}
 return 1;}
int Port_FinishAlone(int a){return fn_on()?a==fnWho||(a==fnLost&&fn_both()):-1;}
int Port_FinishClock(void){return fn_on()?fnClock:-1;} /* BT3_FINISH_SHOT */
