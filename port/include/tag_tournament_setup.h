#ifndef TAG_TOURNAMENT_SETUP_H
#define TAG_TOURNAMENT_SETUP_H
#include "tag_tournament_core.h"
struct TTSetup {struct TTConfig config;int cursor,error,one_for_all,enemies;};
static void TT_SetupInit(struct TTSetup *u){int i;u->config.players=1;u->config.team_size=3;u->config.type=0;u->config.difficulty=1;for(i=0;i<4;i++)u->config.player_team[i]=i;u->cursor=0;u->error=0;u->one_for_all=0;u->enemies=1;}
enum { TT_ROW_MODE=9, TT_ROW_ENEMIES=10 };
static int TT_SetupRows(int type,int one_for_all){
 return type!=1?9:one_for_all?5:10;
}
static int TT_SetupRow(int type,int one_for_all,int cursor){
 static const int individual[]={2,TT_ROW_MODE,TT_ROW_ENEMIES,3,8};
 static const int tag[]={0,1,2,TT_ROW_MODE,3,4,5,6,7,8};
 return type!=1?cursor:one_for_all?individual[cursor]:tag[cursor];
}
/* 1 confirmed; -1 cancelled; 0 still choosing. Original game button meanings. */
static int TT_SetupStep(struct TTSetup *u,unsigned pressed,unsigned repeat){
 int *value=0,limit=0,dir=(repeat&2)?1:(repeat&1)?-1:0;
 const int rows=TT_SetupRows(u->config.type,u->one_for_all);
 const int row=TT_SetupRow(u->config.type,u->one_for_all,u->cursor);
 if(pressed&(0x400|0x100|0x2000))return -1;
 if(repeat&8){u->cursor=(u->cursor+rows-1)%rows;return 0;}
 if(repeat&4){u->cursor=(u->cursor+1)%rows;return 0;}
 if(row==TT_ROW_MODE && dir){
  u->one_for_all=!u->one_for_all;
  u->cursor=u->one_for_all?1:3;
  u->error=0;return 0;
 }
 if(row==TT_ROW_ENEMIES && dir){u->enemies=1+(u->enemies-1+dir+9)%9;return 0;}
 if(row==0){value=&u->config.players;limit=5;}
 else if(row==1){value=&u->config.team_size;limit=5;}
 else if(row==2){value=&u->config.type;limit=5;}
 else if(row==3){value=&u->config.difficulty;limit=3;}
 else if(row<8&&row-4<u->config.players){value=&u->config.player_team[row-4];limit=4;}
 if(value&&dir){int start=row==1?1:0;*value=(*value-start+dir+limit)%limit+start;u->error=0;if(row==2){u->one_for_all=0;u->cursor=2;}}
 if((pressed&0x200)&&row==8){struct TTState check;if(u->one_for_all||TT_Begin(&check,&u->config))return 1;u->error=1;}
 return 0;
}
#endif
