/* Round 199: the grid by sagas. The whole roster is kept aside; opening a saga leaves only its cells in the view, and
   everything that looks for a fighter by himself (the finder, the saved teams, the tower) goes back to the whole one. */
static TsCell sSgCells[MS_ROSTER];static int sSgRoots[MS_ROSTER],sSgSize;
static int sg_in(int cid,int g){return cid<0||g==SG_ALL||SG_Group(ms_roster_key(cid))==g;}
static void sg_begin(MsView *v){int i,g;sSgSize=v->roster_count;v->saga=v->sagaMenu=v->sagaFocus=0;
 for(g=0;g<SG_COUNT;g++)v->sagaCount[g]=0;
 for(i=0;i<sSgSize;i++){int id=v->roster[i];sSgRoots[i]=id;sSgCells[i]=sMsCatalog[i];
  if(id>=0){v->sagaCount[SG_ALL]++;g=SG_Group(ms_roster_key(id));if(g)v->sagaCount[g]++;}}
}
/* cursors, costumes: where the other pads stand; each stays on his fighter when the saga has him. NULL: one pad only. */
static void sg_open(MsView *v,int g,int *cursors,int *costumes){
 int i,n=0,p,was[4],mine;
 if(g<0||g>=SG_COUNT||!v->sagaCount[g])return;
 mine=v->cursor<v->roster_count?v->roster[v->cursor]:-1;
 for(p=0;p<4;p++)was[p]=cursors&&cursors[p]<v->roster_count?v->roster[cursors[p]]:-1;
 v->saga=v->sagaFocus=g;
 for(i=0;i<sSgSize;i++)if(sg_in(sSgRoots[i],g)){v->roster[n]=sSgRoots[i];sMsCatalog[n++]=sSgCells[i];}
 v->roster_count=n;v->error=0;
 {int c=-1,first=n>1&&v->roster[0]<0?1:0;
  for(i=0;i<n;i++)if(mine>=0&&v->roster[i]==mine){c=i;break;}
  if(c<0){v->cursor=g==SG_ALL?0:first;v->costume=0;}else v->cursor=c;
  if(cursors)for(p=0;p<4;p++){c=-1;for(i=0;i<n;i++)if(was[p]>=0&&v->roster[i]==was[p]){c=i;break;}
   if(c<0){cursors[p]=g==SG_ALL?0:first;if(costumes)costumes[p]=0;}else cursors[p]=c;}}
}
static void sg_all(MsView *v,int *cursors,int *costumes){v->sagaMenu=0;if(v->saga)sg_open(v,SG_ALL,cursors,costumes);}
/* 1: the sagas took the buttons of this frame. cmd: a click, 6000 + saga, 6100 the page, 6101 and 6102 the one before and after. */
static int sg_input(MsView *v,unsigned pressed,unsigned repeat,unsigned held,int cmd,int *cursors,int *costumes){
 int stick=!!(pressed&PAD_RSTICK_RIGHT)-!!(pressed&PAD_RSTICK_LEFT);
 if(v->sagaMenu){
  int order[SG_COUNT],n=0,i,pos=0,next;
  int d=(repeat&(PAD_LEFT|PAD_LSTICK_LEFT))?-1:(repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))?1:stick;
  int up=(repeat&(PAD_UP|PAD_LSTICK_UP))?-1:(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))?1:0;
  if((pressed&PAD_TRIANGLE)||cmd==6100){v->sagaMenu=0;return 1;}
  if(cmd>=6000&&cmd<6000+SG_COUNT){sg_open(v,cmd-6000,cursors,costumes);v->sagaMenu=0;Snd_PlaySe(1,1);return 1;}
  if(pressed&PAD_CROSS){sg_open(v,v->sagaFocus,cursors,costumes);v->sagaMenu=0;return 1;}
  for(i=0;i<SG_COUNT;i++)if(v->sagaCount[i]){if(i==v->sagaFocus)pos=n;order[n++]=i;}
  if(n&&(d||up)){next=up?pos+4*up:(pos+d+n)%n;if(next<0)next=pos+4*((n-1-pos)/4);if(next>=n)next=pos%4;v->sagaFocus=order[next];Snd_PlaySe(1,0);}
  return 1;
 }
 if((held&PAD_L3))return 0;
 if((pressed&PAD_RSTICK_UP)||cmd==6100){v->sagaMenu=1;v->sagaFocus=v->saga;Snd_PlaySe(1,1);return 1;}
 if(cmd==6101||cmd==6102||stick){sg_open(v,SG_Step(v->sagaCount,v->saga,cmd==6101?-1:cmd==6102?1:stick),cursors,costumes);Snd_PlaySe(1,0);return 1;}
 return 0;
}
