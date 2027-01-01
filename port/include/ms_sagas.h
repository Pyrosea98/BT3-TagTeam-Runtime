#ifndef MS_SAGAS_H
#define MS_SAGAS_H
#include "roster_era_order.h"
enum { SG_ALL,SG_DB,SG_SAIYAN,SG_NAMEK,SG_CELL,SG_BUU,SG_FILM,SG_GT,
       SG_SUPER,SG_DAIMA,SG_AF,SG_HEROES,SG_WHATIF,SG_MV,SG_OTHER,SG_COUNT };
static int sg_group(int cid){
 int key=RosterEraKey(cid==285?255:cid);
 /* Sort order and story membership diverge for expansion packs. */
 switch(cid){
 case 257:return SG_FILM; /* Kogu, Bojack crew */
 case 291:return SG_MV; /* Super Buu U16 */
 case 418:case 423:case 429:case 435:case 440:case 444:case 528:return SG_SUPER;
 }
 if(cid==194||(cid>=641&&cid<=657)||(cid>=674&&cid<=679))return SG_AF;
 if(cid>=658&&cid<=660)return SG_GT;
 if(key<100)return SG_DB;
 if(key<200)return SG_SAIYAN;
 if(key<300)return SG_FILM;
 if(key<400)return SG_NAMEK;
 if(key<500)return SG_FILM;
 if(key<600)return SG_CELL;
 if(key<800)return SG_FILM;
 if(key<900)return SG_BUU;
 if(key<1200)return SG_FILM;
 if(key<2000)return SG_GT;
 if(key<2100||(key>=2400&&key<2450)||(key>=2500&&key<2600))return SG_FILM;
 if(key<2600)return SG_SUPER;
 if(key<2700)return SG_DAIMA;
 if(key<2800)return SG_HEROES;
 if(key<3000)return SG_WHATIF;
 return key<3900?SG_MV:SG_OTHER;
}
static int sg_in(int cid,int group){
 return cid>=0 && (!group || sg_group(cid)==group || (group==SG_AF && cid==17));
}
static int sg_step(const int *counts,int group,int dir){
 int n;
 for(n=0;n<SG_COUNT;n++){
  group=(group+dir+SG_COUNT)%SG_COUNT;
  if(counts[group])return group;
 }
 return SG_ALL;
}
#endif
