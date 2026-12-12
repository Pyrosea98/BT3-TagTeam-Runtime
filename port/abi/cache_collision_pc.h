/* Simulation-thread cache of remeshed collision tiles. Never caches a callback,
 * fighter state, flags or a camera. Full state/content identity prevents stale hits. */
#ifndef MOD_TERRAIN_COLLISION_CACHE_H
#define MOD_TERRAIN_COLLISION_CACHE_H
#include <stdlib.h>
#include <string.h>
#include "mod_terrain_dynamic.h"
#ifdef __ANDROID__
#define TCC_ENTRIES 256
#define TCC_BUDGET (1024u*1024u)
#define TCC_ENTRY_BUDGET (256u*1024u)
#else
#define TCC_ENTRIES 16384
#define TCC_BUDGET (128u*1024u*1024u)
#define TCC_ENTRY_BUDGET (16u*1024u*1024u)
#endif
#define TCC_WAYS 4
#define TCC_TILE 128.f
typedef struct {float input[36],box[4],*v,*bounds;unsigned n,bytes,stamp;int used,changed;} TccEntry;
typedef struct {TdState state;TccEntry e[TCC_ENTRIES];unsigned bytes,stamp,builds,hits;int valid;} TccCache;
typedef struct {float*v;unsigned n,cap;int failed;} TccBuild;
static void TCC_Clear(TccCache*c){int i;for(i=0;i<TCC_ENTRIES;i++){free(c->e[i].v);free(c->e[i].bounds);}memset(c,0,sizeof(*c));}
static void tcc_collect(const float*v,void*user){TccBuild*b=user;if(b->failed)return;if(b->n==b->cap){unsigned cap=b->cap?b->cap*2:16;void*p;if(cap*144u>TCC_ENTRY_BUDGET){b->failed=1;return;}p=realloc(b->v,cap*144u);if(!p){b->failed=1;return;}b->v=p;b->cap=cap;}memcpy(b->v+b->n++*36,v,144);}
static int tcc_box_hit(const float*v,const float*b){return td_min(v[0],td_min(v[12],v[24]))<=b[2]&&td_max(v[0],td_max(v[12],v[24]))>=b[0]&&td_min(v[2],td_min(v[14],v[26]))<=b[3]&&td_max(v[2],td_max(v[14],v[26]))>=b[1];}
/* Four-way set associative lookup: bounded key work, not a full pool scan
   for every leaf. Keep exact key equality and the same tile/geometry semantics. */
static unsigned tcc_key(const void*tri,const void*box){
 const unsigned char*p=tri;unsigned h=2166136261u;int i;
 for(i=0;i<144;i++)h=(h^p[i])*16777619u;p=box;
 for(i=0;i<16;i++)h=(h^p[i])*16777619u;
 return (h^(h>>16))&(TCC_ENTRIES/TCC_WAYS-1);
}
/* Exact broad phase from td_remesh_top. A declined triangle cannot emit
    replacements, and must not evict changed geometry from this bounded cache. */
static int tcc_can_change(const TdState*t,const float*v){
 int i;float b[4],x0,x1,z0,z1;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(fabsf(s->sx)+fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+1.2f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack)return 1;
  }
 }
 return 0;
}
/* Exact cached XZ bounds. Keep output order and the original overlap predicate.
   Blocks only skip groups that cannot intersect; allocation failure uses the old scan. */
static float *tcc_make_bounds(const float*v,unsigned n){
 unsigned i,k,groups=(n+15u)/16u;float *a=malloc((n+groups)*16u);if(!a)return 0;
 for(i=0;i<n;i++){const float*p=v+i*36;float*b=a+i*4;
  for(k=0;k<3;k++)if(!isfinite(p[k*12])||!isfinite(p[k*12+2])){free(a);return 0;}
  b[0]=td_min(p[0],td_min(p[12],p[24]));b[1]=td_min(p[2],td_min(p[14],p[26]));
  b[2]=td_max(p[0],td_max(p[12],p[24]));b[3]=td_max(p[2],td_max(p[14],p[26]));
 }
 for(i=0;i<groups;i++){
  float*b=a+(n+i)*4;memcpy(b,a+i*64,16);
  for(k=i*16+1;k<n&&k<(i+1)*16;k++){float*q=a+k*4;b[0]=td_min(b[0],q[0]);b[1]=td_min(b[1],q[1]);b[2]=td_max(b[2],q[2]);b[3]=td_max(b[3],q[3]);}
 }
 return a;
}
static int tcc_bounds_hit(const float*a,const float*b){return a[0]<=b[2]&&a[2]>=b[0]&&a[1]<=b[3]&&a[3]>=b[1];}
static int TCC_Remesh(TccCache*c,const TdState*t,const float*v,const float*b,TdEmit cb,void*u){
 float tile[4];int i,slot=-1;unsigned oldest=~0u;TccEntry*e;TccBuild build={0};float*cachedBounds=0;unsigned boundsBytes=0;
 if(!t||!t->enabled||!t->count)return 0;
 if(!b)return TD_Remesh(t,v,cb,u);
 if(!tcc_can_change(t,v))return 0;
 if(!c->valid||memcmp(&c->state,t,sizeof(*t))){TCC_Clear(c);c->state=*t;c->valid=1;}
 memset(tile,0,sizeof(tile)); /* Query-independent geometry identity. */
 unsigned bucket=tcc_key(v,tile)*TCC_WAYS;
 for(i=(int)bucket;i<(int)bucket+TCC_WAYS;i++){
 e=c->e+i;if(e->used&&!memcmp(e->input,v,144)&&!memcmp(e->box,tile,16)){c->hits++;e->stamp=++c->stamp;goto emit;}
 if(!e->used){slot=i;oldest=0;}else if(oldest&&e->stamp<oldest){slot=i;oldest=e->stamp;}}
 c->builds++;i=TD_Remesh(t,v,tcc_collect,&build);
 if(build.failed){free(build.v);return TD_RemeshBox(t,v,b,cb,u);}
 if(!i){free(build.v);return 0;}
 cachedBounds=tcc_make_bounds(build.v,build.n);if(cachedBounds)boundsBytes=(build.n+(build.n+15u)/16u)*16u;
 e=c->e+slot;c->bytes-=e->bytes;free(e->v);free(e->bounds);memset(e,0,sizeof(*e));
 while(c->bytes+build.cap*144u+boundsBytes>TCC_BUDGET){unsigned stamp=~0u;int victim=-1,j;for(j=0;j<TCC_ENTRIES;j++)if(c->e[j].used&&c->e[j].stamp<stamp){stamp=c->e[j].stamp;victim=j;}if(victim<0)break;TccEntry*p=c->e+victim;c->bytes-=p->bytes;free(p->v);free(p->bounds);memset(p,0,sizeof(*p));}
 memcpy(e->input,v,144);memcpy(e->box,tile,16);e->v=build.v;e->n=build.n;e->bounds=cachedBounds;e->bytes=build.cap*144u+boundsBytes;e->changed=i;e->used=1;e->stamp=++c->stamp;c->bytes+=e->bytes;
emit:
 if(e->changed){
  if(e->bounds){unsigned start,j;
   for(start=0;start<e->n;start+=16){
    if(!tcc_bounds_hit(e->bounds+(e->n+start/16)*4,b))continue;
    for(j=start;j<e->n&&j<start+16;j++)if(tcc_bounds_hit(e->bounds+j*4,b))cb(e->v+j*36,u);
   }
  }else for(i=0;i<(int)e->n;i++){const float*p=e->v+i*36;if(tcc_box_hit(p,b))cb(p,u);}
 }return e->changed;
}
#endif
