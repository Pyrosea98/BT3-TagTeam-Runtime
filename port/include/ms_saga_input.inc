/* One game-thread draft at a time. Always derive tabs from the mode's
   already unlocked catalog, never from a global list of character IDs. */
static TsCell sgCells[MS_ROSTER];
static int sgRoots[MS_ROSTER],sgSize;
static int sg_outfit(const MsView *v,int cid){
 return v->saga==SG_AF&&cid==17&&Port_ModSelectCostumeOk(cid,4)?4:0;
}
/* Only combine reviewed alternate packs, never names or shared skeletons.
   Keep all IDs in All and use the mode's unlocked cells as the source. */
static int sg_family(int id){
 switch(id){
 case 409:return 167; case 408:return 20; case 392:return 56;
 case 337:return 58; case 375:return 210; case 383:return 62;
 case 412:return 186; case 394:return 610;
 default:return id;
 }
}
static int sg_visible(int i,int g){
 int id=sgRoots[i],j;
 if(!sg_in(id,g)||(g==SG_AF&&id==17&&!Port_ModSelectCostumeOk(17,4)))return 0;
 if(g!=SG_ALL)for(j=0;j<i;j++)
  if(sg_family(sgRoots[j])==sg_family(id)&&sg_in(sgRoots[j],g))return 0;
 return 1;
}
static int sg_costume(MsView *v,int id,int dir){
 int next=ms_next_costume(id,v->costume,dir),i;
 if(v->phase!=1||v->saga==SG_ALL||(dir>0?next>v->costume:next<v->costume))return next;
 /* Crossing the end of an outfit list also cycles the alternate release. */
 for(i=0;i<sgSize;i++){
  int alt=sgRoots[i],outfit;
  if(alt==id||sg_family(alt)!=sg_family(id)||!sg_in(alt,v->saga))continue;
  outfit=ms_next_costume(alt,dir>0?-1:0,dir);
  if(outfit<0||!Port_Beta8CostumeSelectable(alt,outfit)||!Port_ModSelectCostumeOk(alt,outfit))continue;
  v->roster[v->cursor]=alt;sMsCatalog[v->cursor]=sgCells[i];return outfit;
 }
 return next;
}
static void sg_begin(MsView *v){
 int i,g;
 sgSize=v->roster_count;
 v->saga=0;v->sagaMenu=1;v->sagaFocus=0;
 for(g=0;g<SG_COUNT;g++)v->sagaCount[g]=0;
 for(i=0;i<sgSize;i++){
  int id=v->roster[i];
  sgRoots[i]=id;sgCells[i]=sMsCatalog[i];
  for(g=0;g<SG_COUNT;g++)if(sg_visible(i,g))v->sagaCount[g]++;
 }
}
static void sg_open(MsView *v,int g){
 int i,n=0;
 if(g<0||g>=SG_COUNT||!v->sagaCount[g])return;
 v->saga=v->sagaFocus=g;
 for(i=0;i<sgSize;i++){
  int id=sgRoots[i];
  if(id>=0&&!sg_visible(i,g))continue;
  v->roster[n]=id;sMsCatalog[n++]=sgCells[i];
 }
 v->roster_count=n;v->sagaMenu=0;v->cursor=0;v->costume=sg_outfit(v,v->roster[0]);
 v->form_count=v->form_cursor=v->error=v->preset=0;
}
static int sg_input(MsView *v,unsigned pressed,unsigned repeat,unsigned held,int cmd){
 (void)held;
 int stick=!!(pressed&PAD_RSTICK_RIGHT)-!!(pressed&PAD_RSTICK_LEFT);
 int d=(repeat&(PAD_LEFT|PAD_LSTICK_LEFT))?-1:(repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))?1:0;
 if(v->sagaMenu){
  int vertical=(repeat&(PAD_UP|PAD_LSTICK_UP))?-1:(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))?1:0;
  if(pressed&PAD_TRIANGLE)return 0;
  if(cmd>=6000&&cmd<6000+SG_COUNT){sg_open(v,cmd-6000);return 1;}
  if(pressed&PAD_CROSS){sg_open(v,v->sagaFocus);return 1;}
  if(stick)d=stick;
  if(vertical){
   int order[SG_COUNT],n=0,i,pos=0;
   for(i=0;i<SG_COUNT;i++)if(v->sagaCount[i]){if(i==v->sagaFocus)pos=n;order[n++]=i;}
   if(n){int next=pos+4*vertical;if(next<0)next=pos+4*((n-1-pos)/4);if(next>=n)next=pos%4;v->sagaFocus=order[next];}
  }else if(d)v->sagaFocus=sg_step(v->sagaCount,v->sagaFocus,d);
  if(vertical||d)Snd_PlaySe(1,0);
  return 1;
 }
 if((pressed&PAD_TRIANGLE)||cmd==6100){v->sagaMenu=1;v->sagaFocus=v->saga;return 1;}
 if(cmd==6101||cmd==6102||stick){
  sg_open(v,sg_step(v->sagaCount,v->saga,cmd==6101?-1:cmd==6102?1:stick));
  Snd_PlaySe(1,0);return 1;
 }
 return 0;
}
extern void Port_ChrViewRandomStage(void);
