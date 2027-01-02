#include <initializer_list>

#include <assert.h>
#include "../../src/gs/mod_menu_model.h"
int main(){
 ModMenuState s={0,0,0};int p=0,sound=0;
 assert(mm_step(&s,0x2000,0,&p,&sound)==0&&s.page==MM_ROOT&&sound==1);
 assert(mm_step(&s,0,2,&p,&sound)==0&&s.cursor==1); // right
 s.cursor=3; // Settings follows Reference; no always-visible Dragon Ball tile
 assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_SETTINGS);
 s.cursor=4;assert(mm_step(&s,0x200,0,&p,&sound)==104); // actual Controls tab
 for(int i=0;i<14;i++){s.cursor=i;assert(mm_step(&s,0x200,0,&p,&sound)==100+i);}
 assert(mm_step(&s,0x400,0,&p,&sound)==0&&s.page==MM_ROOT);
 assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_PLAY);
 assert(mm_step(&s,0x200,0,&p,&sound)==1&&p==1); // solo team battle
 s={MM_PLAY,mm_play_at(1),0};mm_step(&s,0x200,0,&p,&sound);assert(s.page==MM_PLAYERS);
 for(int i=0;i<3;i++){s={MM_PLAYERS,i,1};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_COOPSETUP&&s.coop.players==i+2);s.coop.cursor=i+2;assert(mm_step(&s,0x200,0,&p,&sound)==1&&p==i+2);}
 s={MM_PLAY,mm_play_at(2),0};mm_step(&s,0x200,0,&p,&sound);
 for(int i=0;i<4;i++){s.cursor=i;assert(mm_step(&s,0x200,0,&p,&sound)==2&&p==i+1);}
 s={MM_PLAY,mm_play_at(3),0};assert(mm_step(&s,0x200,0,&p,&sound)==3&&p==1);
 assert(mm_count(MM_ROOT)==8);for(int n=0;n<8;n++){s={MM_ROOT,n,0};assert(mm_step(&s,0x200,0,&p,&sound)!=202);}
 s={MM_PLAYERS,2,1};assert(mm_step(&s,0x2000,0,&p,&sound)==0&&s.page==MM_ROOT);
 s={MM_PLAY,mm_play_at(4),0};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_TOURSETUP);s.tour.cursor=8;assert(mm_step(&s,0x200,0,&p,&sound)==30);
 s={MM_PLAY,mm_play_at(4),0};mm_step(&s,0x200,0,&p,&sound);assert(mm_step(&s,0x2000,0,&p,&sound)==0&&s.page==MM_ROOT);
 s={MM_PLAY,mm_play_at(5),0};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_SCENARIOS);
 mm_step(&s,0x200,0,&p,&sound);assert(s.page==MM_CHALLENGES);
 assert(mm_step(&s,0x200,0,&p,&sound)==40&&p==1);
 mm_step(&s,0x100,0,&p,&sound);assert(s.page==MM_SCENARIOS);
 mm_step(&s,0x100,0,&p,&sound);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(5));
 for(int f=0;f<SC_FAMILIES;f++){s={MM_SCENARIOS,f,0};int oldp=p;assert(mm_step(&s,0,2,&p,&sound)==0&&s.cursor==(f+1)%SC_FAMILIES&&p==oldp);mm_step(&s,0,1,&p,&sound);assert(s.cursor==f);assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_CHALLENGES&&s.pick==f);}
 // COM routes preserve original mode indexes and return zero human owners.
 s={MM_PLAY,mm_play_at(9),0};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_SPECTATE);
 assert(mm_step(&s,0x200,0,&p,&sound)==1&&p==0);
 s={MM_SPECTATE,1,0};assert(mm_step(&s,0x200,0,&p,&sound)==2&&p==0);
 assert(mm_step(&s,0x400,0,&p,&sound)==0&&s.page==MM_PLAY&&s.cursor==mm_play_at(9));
 mm_resume(&s,9);assert(s.page==MM_SPECTATE);mm_step(&s,0,2,&p,&sound);assert(s.cursor==1);
 assert(mm_step(&s,0x2000,0,&p,&sound)==0&&s.page==MM_ROOT);
 s={MM_PLAY,mm_play_at(10),0};assert(mm_step(&s,0x200,0,&p,&sound)==112&&s.page==MM_PLAY);
 // The expanded Play grid reaches every mode; the new pages do not alias fight launches.
 assert(mm_count(MM_PLAY)==16&&mm_columns(MM_PLAY)==3);
 {bool seen[16]={};for(int i=0;i<16;i++){int id=mm_play_id(i);assert(id>=0&&id<16&&!seen[id]&&mm_play_at(id)==i);seen[id]=true;}}
 // Up and down stay in their column, the short last row included: every entry is one press from its neighbours.
 for(int i=0;i<16;i++){s={MM_PLAY,i,0};int n=0;do{mm_step(&s,0,4,&p,&sound);assert(s.cursor%3==i%3);n++;}while(s.cursor!=i);assert(n==(i%3?5:6));for(;n>0;n--){mm_step(&s,0,8,&p,&sound);assert(s.cursor%3==i%3);}assert(s.cursor==i);}
 s={MM_PLAY,mm_play_at(7),0};
 assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_STORY_SAGAS);
 for(int g=1;g<8;g++){mm_step(&s,0,2,&p,&sound);assert(s.cursor==g);assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_STORY_SAGAS&&sound==2);}
 mm_step(&s,0,2,&p,&sound);assert(s.cursor==0);
 assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_STORY);
 assert(mm_step(&s,0x200,0,&p,&sound)==41&&p==1);
 mm_step(&s,0x100,0,&p,&sound);assert(s.page==MM_STORY_SAGAS);mm_step(&s,0x100,0,&p,&sound);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(7));
 s.cursor=mm_play_at(8);
 p=4;assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_ACHIEVEMENTS&&p==4);
 mm_step(&s,0,8,&p,&sound);assert(s.cursor>0&&MA_Group(s.cursor)==MA_Group(0));
 mm_step(&s,0,4,&p,&sound);assert(s.cursor==0);
 assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_ACHIEVEMENTS&&p==4);
 mm_step(&s,0x100,0,&p,&sound);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(8));
 s={MM_ACHIEVEMENTS,0,0};assert(mm_step(&s,0x2000,0,&p,&sound)==0&&s.page==MM_ROOT);
 // The Home screen cannot fall back into native Duel via Cancel or Select.
 for(unsigned key: {0x100u,0x400u,0x2000u}){s={MM_ROOT,0,0};assert(mm_step(&s,key,0,&p,&sound)==0&&s.page==MM_ROOT);}
 const int routes[]={0,0,201,0,0,0,0,210};
 for(int n=0;n<8;n++){s={MM_ROOT,n,0};assert(mm_step(&s,0x200,0,&p,&sound)==routes[n]);}
 s={MM_EVOLUTION,0,0};assert(mm_step(&s,0x200,0,&p,&sound)==200);s={MM_EVOLUTION,1,0};assert(mm_step(&s,0x200,0,&p,&sound)==207);
 for(int page: {MM_ONLINE,MM_EXTRAS})for(int n=0;n<2;n++){s={page,n,0};int out=mm_step(&s,0x200,0,&p,&sound);assert(out>=203&&out<=206);}
 for(int last=0;last<4;last++){mm_resume(&s,last);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(last));}
 mm_resume(&s,999);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(0));
 // Co-op training has the same team assignment, while normal training remains solo.
 s={MM_PLAY,mm_play_at(6),0};mm_step(&s,0x200,0,&p,&sound);assert(s.page==MM_PLAYERS);mm_step(&s,0x200,0,&p,&sound);assert(s.page==MM_COOPSETUP);s.coop.cursor=2;assert(mm_step(&s,0x200,0,&p,&sound)==3&&p==2);
 for(int n=2;n<=4;n++)for(int mask=0;mask<(1<<n);mask++){CoopSetup c;CS_Init(&c,n);for(int k=0;k<n;k++)c.team[k]=(mask>>k)&1;int seen=0;for(int side=0;side<2;side++){int first=-1;for(int member=0;member<5;member++){int pad=CS_Member(&c,side,member);if(pad>=0){assert(c.team[pad]==side);assert(!(seen&(1<<pad)));seen|=1<<pad;if(first<0)first=pad;}}assert(CS_Leader(&c,side)==first);}assert(seen==(1<<n)-1);}
 // Long repeated directional input stays within the selected page.
 for(int page=1;page<=5;page++)for(unsigned d=1;d<=8;d*=2){s={page,0,1};for(int n=0;n<100;n++){mm_step(&s,0,d,&p,&sound);assert(s.cursor>=0&&s.cursor<(page==MM_PLAYERS?3:mm_count(page)));}}
 // Round 209: the tower, the waves, Royal Rumble and BT2's story stand among the ways to play, with their own questions.
 for(int m=1;m<=3;m++){s={MM_PLAY,mm_play_at(11+m),0};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_MODESETUP&&s.pick==20+m&&s.mode.mode==m);
  for(int k=0;k<MO_N;k++)s.mode.v[k]=MO_Fix(m,k,MO_Default(m,k));
  assert(MO_Rows(&s.mode)==(m==3?6:5));
  for(int k=0;k<MO_START;k++){int v=s.mode.v[k],n=0;if(!*MO_KeyName(m,k))continue;do{v=MO_Move(m,k,v,1);assert(MO_Fix(m,k,v)==v);n++;}while(v!=s.mode.v[k]);assert(n>=2);assert(MO_Move(m,k,MO_Move(m,k,v,1),-1)==v);}
  mm_step(&s,0,4,&p,&sound);assert(s.cursor==1);mm_step(&s,0,8,&p,&sound);mm_step(&s,0,8,&p,&sound);assert(MO_Row(&s.mode,s.cursor)==MO_START);
  p=9;assert(mm_step(&s,0x200,0,&p,&sound)==(m==3?2:1)&&p==1&&s.pick==20+m);
  s.mode.cursor=0;mm_step(&s,0,2,&p,&sound);assert(s.mode.v[MO_WHO]==1&&MO_Rows(&s.mode)==5); // the CPU plays: nobody else is asked for
  assert(mm_step(&s,0x200,0,&p,&sound)==(m==3?2:1)&&p==0);
  if(m==3)for(int n=1;n<5;n++){s.mode.v[MO_WHO]=0;s.mode.v[MO_PLAYERS]=n;s.mode.cursor=99;assert(mm_step(&s,0x200,0,&p,&sound)==2&&p==n);}
  assert(mm_step(&s,0x400,0,&p,&sound)==0&&s.page==MM_PLAY&&s.cursor==mm_play_at(11+m)&&s.pick==0);
  mm_resume(&s,20+m);assert(s.page==MM_PLAY&&s.cursor==mm_play_at(11+m));}
 assert(MO_Fix(3,MO_LENGTH,23)==20&&MO_Fix(1,MO_LENGTH,-5)==5&&MO_Fix(2,MO_SAGA,99)==0);
 s={MM_PLAY,mm_play_at(15),0};assert(mm_step(&s,0x200,0,&p,&sound)==0&&s.page==MM_BT2);
 for(unsigned d=1;d<=8;d*=2){bool seen[207]={};int count=0;s={MM_BT2,0,0};for(int n=0;n<400;n++){mm_step(&s,0,d,&p,&sound);assert(s.cursor>=0&&s.cursor<207&&mm_bt2_saga(s.cursor)!=23);if(!seen[s.cursor]){seen[s.cursor]=true;count++;}}assert(count==(d>=4?200:24));}
 s={MM_BT2,206,0};mm_step(&s,0,4,&p,&sound);assert(s.cursor==0);
 for(int i=1;i<=3;i++){mm_step(&s,0x800,0,&p,&sound);assert(s.pick==i%3);}
 assert(mm_step(&s,0x200,0,&p,&sound)==240);assert(mm_step(&s,0x100,0,&p,&sound)==0&&s.page==MM_PLAY&&s.cursor==mm_play_at(15)&&s.pick==0);
 mm_resume(&s,20);assert(s.page==MM_BT2);
 s={MM_STORY,6,1};assert(mm_step(&s,0x800,0,&p,&sound)==44&&s.cursor==6&&s.pick==1);
 s={MM_STORY_RESULT,6,1};assert(mm_step(&s,0x800,0,&p,&sound)==45);assert(mm_step(&s,0x1000,0,&p,&sound)==46);

}
