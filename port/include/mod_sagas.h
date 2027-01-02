/* Round 199: the sagas of the character grid (the idea and the page are Pyrosea98's, nightly of 31-12-2026). Ours go by the
   key each cell is already sorted with (roster_era_order.h), so a new fighter lands in his saga by himself, and the
   order inside a saga is the order of the grid. Pure: port/tests/r199. */
#ifndef MOD_SAGAS_H
#define MOD_SAGAS_H
enum{SG_ALL,SG_DB,SG_SAIYAN,SG_NAMEK,SG_CELL,SG_BUU,SG_FILM,SG_GT,SG_SUPER,SG_DAIMA,SG_HEROES,SG_WHATIF,SG_HOPE,SG_KAKUMEI,SG_OTHER,SG_MV,SG_COUNT};
static int SG_Group(int key){
 if(key<100)return SG_DB;
 if(key<200)return SG_SAIYAN;
 if(key<300)return SG_FILM;
 if(key<400)return SG_NAMEK;
 if(key<500)return SG_FILM;
 if(key<600)return SG_CELL;
 if(key==612)return SG_GT;      /* stands beside his relatives in the grid */
 if(key<800)return SG_FILM;
 if(key<900)return SG_BUU;
 if(key<1200)return SG_FILM;
 if(key<2000)return SG_GT;
 if(key<2600)return SG_SUPER;
 if(key<2700)return SG_DAIMA;
 if(key<2800)return SG_HEROES;
 if(key>=2890&&key<2910)return SG_HOPE;
 if(key>=2910&&key<3000)return SG_KAKUMEI;
 if(key<3000)return SG_WHATIF;
 if((key>=3000&&key<4000)||(key>=13000&&key<14000))return SG_MV;
 return SG_OTHER;
}
static int SG_Step(const int *counts,int group,int dir){int n;for(n=0;n<SG_COUNT;n++){group=(group+dir+SG_COUNT)%SG_COUNT;if(counts[group])return group;}return SG_ALL;}
#endif
