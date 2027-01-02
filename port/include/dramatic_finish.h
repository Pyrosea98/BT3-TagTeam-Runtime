/* Round 200: the framing of a dramatic finish. From Pyrosea98's finishes (nightly of 31-12-2026): the winner holds the pose
   of the blow while the camera closes in on his face. Pure: port/tests/r200. Lengths in heights of the fighter. */
#ifndef DRAMATIC_FINISH_H
#define DRAMATIC_FINISH_H
typedef struct{float side,rise,dist,roll;}FnShot; /* angle from his gaze, height over the head (up is negative), distance */
#define FN_TICKS 102
/* A technique that wins a fight: the Blast 2 and ultimates, beams and rushes. */
static int FN_Kind(int act){return act<0x106||act>0x12F?0:act>=0x11B?2:1;}
/* The duels everybody remembers, either way round: Goku and Vegeta, Goku and Freezer, Gohan and Cell, Goku and Buu... */
static int FN_Rivals(int a,int b){
 static const short p[][2]={{0,29},{231,29},{6,139},{2,94},{2,95},{16,107},{16,108},{16,3},{16,31},{31,107},{31,108},{31,3},{3,107},{3,108}};
 int i;for(i=0;i<(int)(sizeof(p)/sizeof(p[0]));i++)if((a==p[i][0]&&b==p[i][1])||(a==p[i][1]&&b==p[i][0]))return 1;
 return 0;}
/* 0 low and wide (rushes), 1 from above closing across his gaze, 2 over the shoulder, 3 straight in (the duels). */
static int FN_Style(int kind,int win,int lose){if(FN_Rivals(win,lose))return 3;if(kind==2)return 0;return 1+((unsigned)win%2u);}
/* Round 201: the duels everybody remembers end in two beats: first both of them, seen from behind the winner's shoulder
   (the blow's work is done), then the cut to his face. How long the first lasts, and where the camera stands then: angle
   from the line that joins them, height, distance; it drifts backwards while the other one falls. */
#define FN_BEAT 42
static FnShot FN_Both(int win,int lose,int tick){
 FnShot r;float u=(float)tick/(float)FN_BEAT,side=(win*7+lose*3)%2?1.f:-1.f;u=u<0.f?0.f:u>1.f?1.f:u;
 r.side=side*(.52f-.16f*u);r.rise=-.10f-.14f*u;r.dist=1.55f+.55f*u;r.roll=side*.05f*(1.f-u);
 return r;}
static FnShot FN_Frame(int style,int tick){
 static const float k[4][6]={{-.55f,.43f,-.52f,.55f,2.2f,-1.42f},{-.36f,.58f,-.28f,.40f,1.95f,-1.22f},{.52f,-.42f,-.12f,.16f,1.6f,-.90f},{.40f,-.34f,-.10f,.18f,1.85f,-1.18f}};
 const float *s=k[style&3];float u=tick/75.f,w=(tick-75)/27.f;FnShot r;
 u=u<0.f?0.f:u>1.f?1.f:u;w=w<0.f?0.f:w>1.f?1.f:w;
 u=u*u*(3.f-2.f*u);
 r.side=s[0]+s[1]*u;r.rise=s[2]+s[3]*u;r.dist=(s[4]+s[5]*u)*(1.f-.06f*w);r.roll=style==3?(1.f-u)*.08f:0.f;
 return r;}
#endif
