#include <stdio.h>
#include <string.h>
#include "mod_terrain_bridge.h"
#include "plat_stages.h"
#include "mod_terrain_walls.h"
#include "mod_terrain_charge.h"
#include "mod_terrain_collision_cache.h"
static TccCache sCollisionCache;
static TwMesh sWalls;
extern void Port_TerrainCollectStatic(void*,void*);
extern void Port_TerrainApplyStructures(void*);
extern int Port_TerrainProfOn(void);extern unsigned Port_TerrainProfNow(void);extern void Port_TerrainProfAdd(int,unsigned);extern void Port_TerrainProfCount(int);
extern unsigned Port_HitchNow(void);extern void Port_HitchAdd(int,unsigned); /* Round 27an: gs_draw.c hitch log */
static void td_apply_structures(void*s){unsigned t0=Port_TerrainProfNow(),h0=Port_HitchNow();Port_TerrainApplyStructures(s);Port_TerrainProfAdd(5,t0);Port_HitchAdd(1,h0);}
void Port_TerrainCollectTriangle(void*i,void*t,const void*v){TW_Collect(i,t,v);}
static int sChargeSlot[16],sTerrainMaterial=-1;
static TdState sTerrain;static unsigned char sTerrainLock;static unsigned sLogs;
static void td_lock(void){if(__atomic_test_and_set(&sTerrainLock,__ATOMIC_ACQUIRE)){unsigned t0=Port_TerrainProfNow();while(__atomic_test_and_set(&sTerrainLock,__ATOMIC_ACQUIRE)){}Port_TerrainProfAdd(6,t0);} }
static void td_unlock(void){__atomic_clear(&sTerrainLock,__ATOMIC_RELEASE);}
void Port_TerrainReset(void){td_lock();TCC_Clear(&sCollisionCache);TW_Clear(&sWalls);memset(&sTerrain,0,sizeof(sTerrain));memset(sChargeSlot,0,sizeof(sChargeSlot));sTerrainMaterial=-1;sLogs=0;td_unlock();}
void Port_TerrainConfigure(int stage,int enabled){td_lock();if(sTerrain.stage!=stage||!enabled){TCC_Clear(&sCollisionCache);TW_Clear(&sWalls);memset(&sTerrain,0,sizeof(sTerrain));memset(sChargeSlot,0,sizeof(sChargeSlot));sTerrainMaterial=-1;sTerrain.stage=stage;}sTerrain.enabled=enabled;td_unlock();}
void Port_TerrainSetMaterial(int stage,int kind){td_lock();if(stage==sTerrain.stage)sTerrainMaterial=kind>=0&&kind<=8?kind:-1;td_unlock();}
int Port_TerrainGetMaterial(int stage){int kind;td_lock();kind=stage==sTerrain.stage?sTerrainMaterial:-1;td_unlock();return kind;}
int Port_TerrainSnapshot(void*out){int n;td_lock();memcpy(out,&sTerrain,sizeof(sTerrain));n=sTerrain.enabled?sTerrain.count:0;td_unlock();return n;}
static int td_commit_locked(TdState*next){TwInput in={0};TwMesh walls={0};int ok;unsigned t0=Port_TerrainProfNow(),h0=Port_HitchNow();Port_TerrainCollectStatic(next,&in);ok=TW_Build(&in,next,&walls);if(ok){TW_Clear(&sWalls);sWalls=walls;sTerrain=*next;}else{TW_Clear(&walls);fprintf(stderr,"bt3: terrain boundary build rejected (capacity/allocation)\n");}TW_InputClear(&in);Port_TerrainProfAdd(4,t0);Port_HitchAdd(0,h0);return ok;}
int Port_TerrainAdd(void*event){TdEvent*e=event;int ret,count,stage;td_lock();TdState next=sTerrain;ret=TD_Add(&next,e);if(ret&&!td_commit_locked(&next))ret=0;count=sTerrain.count;stage=sTerrain.stage;td_unlock();if(ret)td_apply_structures(&next);if(sLogs++<128)fprintf(stderr,"bt3: terrain-dynamic stage=%d event=%d owner=%d result=%d count=%d xyz100=%d,%d,%d radius100=%d depth100=%d\n",stage,e->kind,e->owner,ret,count,(int)(e->ax*100),(int)(e->ay*100),(int)(e->az*100),(int)(e->r*100),(int)(e->depth*100));return ret;}
/* Fitted impacts keep the non-overlapping height-field invariant. */
int Port_TerrainImpact(void*event){TdEvent e=*(TdEvent*)event;TdState t;int i;
 extern int Battle_GetStage(void);
 extern float BtlStage_GetRadius(void);
 if (!e.kind && PortStages_ImportedArena(Battle_GetStage())==1 &&
     fabsf(e.ay)<5.f && td_max(fabsf(e.ax),fabsf(e.az))<BtlStage_GetRadius()*(195.f/575.f)){
  /* Hard paving breaks into a steep-sided cavity under a direct impact. */
  e.fx=12;
  e.depth=td_min(240.f,td_max(e.depth,e.r*.26f));
 }
 if(!Port_TerrainSnapshot(&t))return Port_TerrainAdd(&e);
 if(!e.kind){
  /* A contact on the bottom of an existing pit is still the same terrain layer.
   * Deepen it in-place instead of creating a second floor at the pit's Y. */
  for(i=0;i<t.count;i++){TdScar*c=t.scars+i;float ground=c->ay+c->sx*(e.ax-c->ax)+c->sz*(e.az-c->az);
   if(td_dist2(c,e.ax,e.az)<c->r*c->r*.8f&&e.ay>=ground-4&&e.ay<=ground+c->depth+8){
    int ret=0;td_lock();if(sTerrain.serial==t.serial&&c->level<3){TdState next=sTerrain;next.scars[i].depth=td_min(240,c->depth+e.depth*.35f);next.scars[i].level++;next.serial++;if(td_commit_locked(&next)){t=next;ret=2;}}td_unlock();if(ret)td_apply_structures(&t);return ret;
   }
  }
  int fit=TQ_Fit(&t,&e);if(fit==1)return Port_TerrainAdd(&e);return 0;
 }

 {float dx=e.bx-e.ax,dz=e.bz-e.az,len=sqrtf(dx*dx+dz*dz);int k,start=0,run=0,best=0,lo=0,hi=0;
  for(k=0;k<=128;k++){float u=(float)k/128.f,x=e.ax+dx*u,z=e.az+dz*u;int free=1;
   for(i=0;i<t.count;i++){TdScar*c=t.scars+i;if(fabsf(c->ay-e.ay)<140&&td_dist2(c,x,z)<(c->r+e.r+3)*(c->r+e.r+3)){free=0;break;}}
   if(free){if(!run)start=k;run++;if(run>best){best=run;lo=start;hi=k;}}else run=0;
  }
  /* One extra sample of clearance accounts for gaps between the fit samples. */
  if(lo>0)lo++;if(hi<128)hi--;if(hi<=lo||(hi-lo)*len/128.f<10)return 0;
  float u=(float)lo/128.f,v=(float)hi/128.f;e.bx=e.ax+dx*v;e.bz=e.az+dz*v;e.ax+=dx*u;e.az+=dz*u;e.ay+=e.sx*dx*u+e.sz*dz*u;
 }
 return Port_TerrainAdd(&e);
}
/* A charge owns one persistent pressure scar. Grow it in bounded steps, replacing
 * its own slot only. Never erase another attack's crater or heal a deeper scar. */
int Port_TerrainCharge(void*event,int step){
 TdEvent e=*(TdEvent*)event;TdState next,without;int ret=0,slot,owner=e.owner,i;float scale;
 if(owner<0||owner>=16||step<1||step>12)return 0;
 td_lock();next=sTerrain;slot=sChargeSlot[owner]-1;
 if(slot>=next.count||slot<0||td_dist2(next.scars+slot,e.ax,e.az)>4)slot=-1;
 without=next;
 if(slot>=0){for(i=slot;i+1<without.count;i++)without.scars[i]=without.scars[i+1];without.count--;}
 scale=(float)(step-1)/11.f;scale=scale*scale*(3.f-2.f*scale);
 e.r*=.15f+.85f*scale;e.depth*=.02f+.98f*scale;
 if(TQ_Fit(&without,&e)==1){
  if(slot>=0){TdScar old=next.scars[slot];if(e.r<old.r)e.r=old.r;if(e.depth<old.depth)e.depth=old.depth;}
  if(TD_Add(&without,&e)==1){
   if(slot>=0)next.scars[slot]=without.scars[without.count-1];
   else {slot=next.count;next.scars[next.count++]=without.scars[without.count-1];}
   next.serial++;TwInput in={0};TwMesh walls={0};unsigned t0=Port_TerrainProfNow();Port_TerrainCollectStatic(&next,&in);
   if(TW_Build(&in,&next,&walls)){TW_Clear(&sWalls);sWalls=walls;sTerrain=next;sChargeSlot[owner]=slot+1;ret=1;}else TW_Clear(&walls);
   TW_InputClear(&in);Port_TerrainProfAdd(4,t0);
  }
 }
 td_unlock();if(ret)td_apply_structures(&next);return ret;
}
int Port_TerrainRemesh(void*s,const void*v,void(*cb)(const float*,void*),void*u){return TD_Remesh((const TdState*)s,v,cb,u);}

int Port_TerrainHasScar(void*point){float*p=point;TdState t;int i;if(!Port_TerrainSnapshot(&t))return 0;for(i=0;i<t.count;i++){TdScar*c=t.scars+i;if(td_dist2(c,p[0],p[2])<c->r*c->r&&fabsf(p[1]-c->ay)<c->depth+5)return 1;}return 0;}

int Port_TerrainActive(void){int n;td_lock();n=sTerrain.enabled?sTerrain.count:0;td_unlock();return n;}

int Port_TerrainEnabled(void){int on;td_lock();on=sTerrain.enabled;td_unlock();return on;}

int Port_TerrainRemeshBox(void*s,const void*v,const void*b,void(*cb)(const float*,void*),void*u){return TCC_Remesh(&sCollisionCache,(const TdState*)s,v,b,cb,u);}

/* Immutable skirt list, built only when the scar pool changes. Pointer/int ABI. */
int Port_TerrainWalls(void*state,const void*box,void(*cb)(const float*,void*),void*u){
 const TdState*t=state;const float*b=box;int i,n=0;td_lock();
 if(t->enabled&&t->serial==sTerrain.serial&&t->stage==sTerrain.stage)for(i=0;i<sWalls.n;i++){
 const float*v=sWalls.v+i*36;if(b&&(td_min(v[0],td_min(v[12],v[24]))>b[2]||td_max(v[0],td_max(v[12],v[24]))<b[0]||td_min(v[2],td_min(v[14],v[26]))>b[3]||td_max(v[2],td_max(v[14],v[26]))<b[1]))continue;cb(v,u);n++;}
 td_unlock();return n;
}
int Port_TerrainProfInfo(int which){int i,r=0;switch(which){case 0:return (int)sCollisionCache.builds;case 1:return (int)sCollisionCache.hits;case 2:return sTerrain.enabled?sTerrain.count:0;case 3:for(i=0;i<sTerrain.count;i++)if(sTerrain.scars[i].r>r)r=(int)sTerrain.scars[i].r;return r;case 4:return (int)sWalls.n;}return 0;}
