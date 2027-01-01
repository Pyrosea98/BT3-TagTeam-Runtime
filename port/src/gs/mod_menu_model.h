/* Game-thread menu reducer. No rendering or live game pointers. */
#ifndef MOD_MENU_MODEL_H
#define MOD_MENU_MODEL_H
#include "../../include/tag_tournament_setup.h"
#include "../../include/coop_selection.h"
#include "../../include/mod_scenarios.h"
#include "../../include/mod_story.h"
#include "../../include/mod_achievements.h"
#include "../../include/mod_mode_setup.h"
struct ModMenuState { int page, cursor, pick; struct TTSetup tour; struct CoopSetup coop; struct ModeSetup mode; };
enum { MM_CLOSED, MM_ROOT, MM_PLAY, MM_PLAYERS, MM_SETTINGS, MM_CREDITS, MM_TOURSETUP, MM_COOPSETUP, MM_SCENARIOS, MM_CHALLENGES, MM_STORY, MM_ACHIEVEMENTS, MM_STORY_RESULT, MM_STORY_SAGAS, MM_SPECTATE, MM_ONLINE, MM_EXTRAS, MM_EVOLUTION, MM_ARCADE, MM_BT2, MM_MODESETUP };
static int mm_count(int page) {
 return page==MM_ROOT?8:page==MM_BT2?207:(page==MM_ONLINE||page==MM_EXTRAS||page==MM_EVOLUTION)?2:page==MM_ARCADE?6:page==MM_PLAY?16:page==MM_SPECTATE?2:page==MM_PLAYERS?3:page==MM_SETTINGS?14:page==MM_ACHIEVEMENTS?MA_COUNT:1;
}
static int mm_root_id(int index){static const unsigned char id[8]={0,1,2,4,5,6,7,8};return index>=0&&index<8?id[index]:0;}
/* Round 209: BT2's story, the tower, the waves and Royal Rumble are among the other ways to play, and not at the
   start with the settings. Play's entries, as they stand on the screen: 0 team, 1 co-op, 2 free-for-all, 3 training,
   4 tournament, 5 scenarios, 6 co-op training, 7 Dragon History, 8 achievements, 9 spectate, 10 configuration,
   11 minigames, 12 tower, 13 waves, 14 Royal Rumble, 15 BT2's story. Launched, the tower, the waves and the rumble
   are "pick" 21 to 23. */
static const unsigned char mmPlay[16]={0,1,2,12,13,14,4,7,15,5,3,6,9,11,8,10};
static int mm_play_id(int index){return index>=0&&index<16?mmPlay[index]:0;}
static int mm_play_at(int id){int i;for(i=0;i<16;i++)if(mmPlay[i]==id)return i;return 0;}
/* BT2's story: the first chapter of each of its 25 sagas. Saga 23 is empty on the disc. */
static const short mmBt2First[26]={0,17,20,23,26,46,49,54,61,64,88,93,100,103,111,132,138,149,156,161,167,173,182,191,198,207};
static int mm_bt2_saga(int part){int s=0;while(s<24&&part>=mmBt2First[s+1])s++;return s;}
static int mm_bt2_chapter(int part,int step){do part=(part+step+207)%207;while(mm_bt2_saga(part)==23);return part;}
static int mm_bt2_jump(int part,int step){int s=mm_bt2_saga(part);do s=(s+step+25)%25;while(s==23);return mmBt2First[s];}
static int mm_columns(int page){return page==MM_PLAY||page==MM_ROOT?3:2;}
/* result: 1..3 launch mode; 10 close; 20..29 settings; 30 native tournament.
   players: Team/Training 1, Co-op 2..4, FFA 1..4 (FFA single default here). */
static void mm_resume(struct ModMenuState *s,int pick){if(pick>=20&&pick<=23){s->page=pick==20?MM_BT2:MM_PLAY;s->cursor=pick==20?0:mm_play_at(pick-9);s->pick=0;return;}s->page=MM_PLAY;s->cursor=mm_play_at(pick>=0&&pick<12?pick:0);s->pick=0;if(pick==7){s->page=MM_STORY;s->cursor=0;}if(pick==9){s->page=MM_SPECTATE;s->cursor=0;}}
static int mm_step(struct ModMenuState *s,unsigned pressed,unsigned repeat,int *players,int *sound) {
 int move=0; *sound=-1;
 /* The custom frontend is the main menu, not a dismissible overlay. */
 if(s->page&&(pressed&0x2000)){s->page=MM_ROOT;s->cursor=0;*sound=2;return 0;}
 if(s->page==MM_ARCADE&&(pressed&(0x400|0x100))){s->page=MM_PLAY;s->cursor=mm_play_at(11);*sound=2;return 0;}
 if(s->page==MM_ARCADE&&(pressed&0x200)){*sound=1;return 220+s->cursor;}
 if(s->page==MM_ROOT&&(pressed&(0x400|0x100))){*sound=2;return 0;}
 if(s->page==MM_BT2){ /* cursor = chapter, pick = level */
  if(pressed&(0x400|0x100)){s->page=MM_PLAY;s->cursor=mm_play_at(15);s->pick=0;*sound=2;return 0;}
  if(pressed&0x800){s->pick=(s->pick+1)%3;*sound=0;return 0;}
  if(repeat&12){s->cursor=mm_bt2_chapter(s->cursor,repeat&4?1:-1);*sound=0;}
  else if(repeat&3){s->cursor=mm_bt2_jump(s->cursor,repeat&2?1:-1);*sound=0;}
  else if(pressed&0x200){*sound=1;return 240;}
  return 0;
 }
 if(s->page==MM_MODESETUP){ /* round 209: pick = 21 to 23 */
  int old=s->mode.cursor,r=MO_Step(&s->mode,pressed,repeat);s->cursor=s->mode.cursor;
  if(r<0){s->page=MM_PLAY;s->cursor=mm_play_at(s->pick-9);s->pick=0;*sound=2;return 0;}
  if(r>0){*sound=1;*players=s->mode.v[MO_WHO]?0:s->mode.mode==3?s->mode.v[MO_PLAYERS]:1;return s->mode.mode==3?2:1;}
  if(old!=s->mode.cursor||(repeat&15))*sound=0;
  return 0;
 }
 if(s->page==MM_SPECTATE){
  if(pressed&0x2000){s->page=MM_CLOSED;*sound=2;return 10;}
  if(pressed&(0x400|0x100)){s->page=MM_PLAY;s->cursor=mm_play_at(9);*sound=2;return 0;}
  if(repeat&15){s->cursor^=1;*sound=0;}
  if(pressed&0x200){*players=0;*sound=1;return s->cursor+1;}
  return 0;
 }
 if(s->page==MM_STORY_SAGAS){
  if(pressed&0x2000){s->page=MM_CLOSED;*sound=2;return 10;}
  if(pressed&(0x400|0x100)){s->page=MM_PLAY;s->cursor=mm_play_at(7);*sound=2;return 0;}
  int delta=(repeat&(1|8))?-1:(repeat&(2|4))?1:0;
  if(delta){s->cursor=(s->cursor+delta+8)%8;*sound=0;}
  if(pressed&0x200){if(ST_SagaFirst(s->cursor)>=0){s->cursor=ST_SagaFirst(s->cursor);s->page=MM_STORY;*sound=1;}else *sound=2;}
  return 0;
 }

 if(s->page==MM_STORY_RESULT){
  if(pressed&0x800){*sound=1;return 45;} /* retry checkpoint */
  if(pressed&0x1000){*sound=1;return 46;} /* restart chapter */
  if(pressed&(0x200|0x400|0x100)){s->page=MM_STORY;*sound=1;return 42;} /* back on the same chapter (cursor) */
  return 0;
 }

 if(s->page==MM_ACHIEVEMENTS){
  if(pressed&0x2000){s->page=MM_CLOSED;*sound=2;return 10;}
  if(pressed&(0x400|0x100)){s->page=MM_PLAY;s->cursor=mm_play_at(8);*sound=2;return 0;}
  if(repeat&3){s->cursor=MA_GroupStart((MA_Group(s->cursor)+(repeat&1?3:1))%4);*sound=0;return 0;}
  int delta=(repeat&8)?-1:(repeat&4)?1:0;
  if(delta){
   int history=MA_Group(s->cursor);
   do {s->cursor=(s->cursor+delta+MA_COUNT)%MA_COUNT;} while(MA_Group(s->cursor)!=history);
   *sound=0;
  }
  if(pressed&0x200)*sound=1;
  return 0;
 }

 if(s->page==MM_SCENARIOS||s->page==MM_CHALLENGES){
  if(pressed&0x2000){s->page=0;*sound=2;return 10;}
  if(pressed&(0x400|0x100)){s->page=s->page==MM_CHALLENGES?MM_SCENARIOS:MM_PLAY;s->cursor=s->page==MM_PLAY?mm_play_at(5):0;*sound=2;return 0;}
  if(s->page==MM_SCENARIOS){int delta=(repeat&(8|1))?-1:(repeat&(4|2))?1:0;if(delta){s->cursor=(s->cursor+delta+SC_FAMILIES)%SC_FAMILIES;*sound=0;}}else if(repeat&(8|4)){int n=SC_Count(s->pick);s->cursor=(s->cursor+(repeat&8?n-1:1))%n;*sound=0;}
  if(s->page==MM_CHALLENGES&&(repeat&3)){int variants=SC_First(s->pick)+s->cursor==16?2:3;s->tour.cursor=(s->tour.cursor+(repeat&2?1:variants-1))%variants;*sound=0;}
  if(pressed&0x200){*sound=1;if(s->page==MM_SCENARIOS){s->pick=s->cursor;s->page=MM_CHALLENGES;s->cursor=0;s->tour.cursor=0;}else {*players=1;return 40;}}
  return 0;
 }
 /* Dragon History chapter page (one chapter so far): Cross starts it (41), back returns to Play. */
 if(s->page==MM_STORY){
  if(pressed&0x800){*sound=0;return 44;} /* Full/Reduced story density */
  /* cursor = chapter (up/down), pick = difficulty (left/right) */
  if(repeat&3){s->pick=(s->pick+(repeat&2?1:2))%3;*sound=0;}
  if((repeat&12)&&ST_COUNT>1){s->cursor=ST_SagaNextChapter(s->cursor,repeat&4?1:-1);*sound=0;}
  if(pressed&0x2000){s->page=0;*sound=2;return 10;}
  if(pressed&(0x400|0x100)){s->page=MM_STORY_SAGAS;s->cursor=0;*sound=2;return 0;}
  if(pressed&0x200){*sound=1;*players=1;return 41;}
  return 0;
 }
 if(s->page==MM_COOPSETUP){
  if(pressed&0x2000){s->page=0;*sound=2;return 10;}
  int r=CS_Step(&s->coop,pressed,repeat);s->cursor=s->coop.cursor;
  if(r<0){s->page=MM_PLAYERS;s->cursor=0;*sound=2;return 0;}
  if(r>0){*players=s->coop.players;*sound=1;return s->pick==6?3:1;}
  if(repeat){*sound=0;} return 0;
 }
 if(s->page==MM_TOURSETUP){if(pressed&0x2000){s->page=0;*sound=2;return 10;}int old=s->tour.cursor;int r=TT_SetupStep(&s->tour,pressed,repeat);s->cursor=s->tour.cursor;
  if(r<0){s->page=MM_PLAY;s->cursor=mm_play_at(4);*sound=2;return 0;}
  if(r>0){*sound=1;return 30;}
  if(old!=s->tour.cursor||repeat&3)*sound=0;
  if(s->tour.error)*sound=2;
  return 0;
 }
 if(!s->page) { if(pressed&0x2000){s->page=MM_ROOT;s->cursor=0;*sound=1;}return 0; }
 if(pressed&0x2000){s->page=0;*sound=2;return 10;}
 if(pressed&(0x400|0x100)) {
  if(s->page==MM_ROOT){s->page=0;*sound=2;return 10;}
  s->page=s->page==MM_PLAYERS?MM_PLAY:MM_ROOT;s->cursor=0;*sound=2;return 0;
 }
 if(repeat&8)move=-mm_columns(s->page);else if(repeat&4)move=mm_columns(s->page);else if(repeat&1)move=-1;else if(repeat&2)move=1;
 if(move){int n=s->page==MM_PLAYERS?((s->pick==1||s->pick==6)?3:4):mm_count(s->page),c=mm_columns(s->page);
  if((repeat&12)&&(s->page==MM_PLAY||s->page==MM_ROOT)){ /* round 209: the last row may be short: up and down stay in their column */
   int rows=(n+c-1)/c,x=s->cursor%c,y=s->cursor/c;do y=(y+(repeat&8?rows-1:1))%rows;while(y*c+x>=n);s->cursor=y*c+x;}
  else s->cursor=(s->cursor+move+n)%n;
  *sound=0;return 0;}
 if(!(pressed&0x200))return 0;
 *sound=1;
 if(s->page==MM_EVOLUTION)return s->cursor?207:200;
 if(s->page==MM_ROOT){
  switch(mm_root_id(s->cursor)){
  case 0:s->page=MM_PLAY;s->cursor=0;break;
  case 1:s->page=MM_EVOLUTION;s->cursor=0;break; /* Evolution Z */
  case 2:return 201; /* Character Reference */
  case 3:return 202; /* Dragon shrine */
  case 4:s->page=MM_SETTINGS;s->cursor=0;break;
  case 5:s->page=MM_ONLINE;s->cursor=0;break;
  case 6:s->page=MM_EXTRAS;s->cursor=0;break;
  case 7:s->page=MM_CREDITS;s->cursor=0;break;
  case 8:return 210; /* deliberate return to title */
  }
 } else if(s->page==MM_ONLINE){return s->cursor?205:203;
 } else if(s->page==MM_EXTRAS){return s->cursor?206:204;
 } else if(s->page==MM_PLAY){
  const int id=mm_play_id(s->cursor);
  if(id==15){s->page=MM_BT2;s->cursor=0;return 0;}
  if(id>=12){s->page=MM_MODESETUP;s->pick=id+9;s->mode.mode=id-11;s->mode.cursor=s->cursor=0;return 0;} /* (the answers: mod_menu_ui.inc) */
  if(id==11){s->page=MM_ARCADE;s->cursor=0;return 0;}
  if(id==10)return 112;
  if(id==9){s->page=MM_SPECTATE;s->cursor=0;return 0;}
  if(id==5){s->page=MM_SCENARIOS;s->cursor=0;return 0;}
  if(id==7){s->page=MM_STORY_SAGAS;s->cursor=0;return 0;}
  if(id==8){s->page=MM_ACHIEVEMENTS;s->cursor=0;return 0;}
  if(id==4){TT_SetupInit(&s->tour);s->page=MM_TOURSETUP;s->cursor=0;return 0;}
  if(id==1||id==2||id==6){s->pick=id;s->page=MM_PLAYERS;s->cursor=0;return 0;}
  *players=1;return id==0?1:3;
 } else if(s->page==MM_PLAYERS){
  if(s->pick==1||s->pick==6){CS_Init(&s->coop,s->cursor+2);s->page=MM_COOPSETUP;s->cursor=0;return 0;}
  *players=s->cursor+1;return 2;
 }
 else if(s->page==MM_SETTINGS)return 100+s->cursor;
 else {s->page=MM_ROOT;s->cursor=6;*sound=2;}
 return 0;
}
#endif
