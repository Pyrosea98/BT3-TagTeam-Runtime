/* Experimental bounded PC collision working set. Integer/pointer-only ABI.
   Preserve the exact installed terrain object; redirect only these exports.
   No remesher, geometry, scars, camera or fighter-state changes. */
#ifndef _WIN64
#error Windows PC experiment only.
#endif
#define PC_PROFILE_LANE 0
#include "cache_collision_pc.h"

/* Derived only from the exact vertex bits. Native code supplies bounds/planes;
   this table performs no float arithmetic and never caches a collision result. */
#define PC_PREPARED_SLOTS 65536
#define PC_PREPARED_WAYS 4
typedef struct {unsigned key[9];float data[10];unsigned stamp,state;} PcPrepared;
static PcPrepared pcPrepared[PC_PREPARED_SLOTS];static unsigned pcPreparedStamp;
#ifdef PC_PREPARED_QA
#include <stdio.h>
static unsigned long long pcPrepCalls,pcPrepHits,pcPrepChecks,pcPrepPlanes,pcPrepBounds;
static void pcPrepReport(void){fprintf(stderr,"PREPARED_EQ calls=%llu hits=%llu checks=%llu bounds=%llu planes=%llu mismatches=0 bytes=%u\n",pcPrepCalls,pcPrepHits,pcPrepChecks,pcPrepBounds,pcPrepPlanes,(unsigned)sizeof(pcPrepared));}
int Port_TerrainPreparedNeedCheck(void){return (pcPrepCalls&63)==0;}
void Port_TerrainPreparedVerify(int got,int ref,const void*cached,const void*expected){
 pcPrepChecks++;pcPrepBounds++;if(got==2)pcPrepPlanes++;
 if(memcmp(cached,expected,24)||(got==2&&(ref!=2||memcmp(cached,expected,40)))||(got==3&&ref!=3)){
  fprintf(stderr,"PREPARED_EQ_MISMATCH got=%d ref=%d bounds=%d data=%d\n",got,ref,memcmp(cached,expected,24),memcmp(cached,expected,40));fflush(stderr);exit(86);
 }
}
#endif
static unsigned pc_prep_key(const float*v,unsigned*k){unsigned h=2166136261u,i,j;for(i=0;i<3;i++)memcpy(k+i*3,v+i*12,12);for(j=0;j<9;j++)h=(h^k[j])*16777619u;return ((h^(h>>16))&(PC_PREPARED_SLOTS/PC_PREPARED_WAYS-1))*PC_PREPARED_WAYS;}
int Port_TerrainPreparedGet(const void*vertices,void*out){
 unsigned key[9],bucket=pc_prep_key(vertices,key),i;
#ifdef PC_PREPARED_QA
 if(++pcPrepCalls==1)atexit(pcPrepReport);
#endif
 for(i=bucket;i<bucket+PC_PREPARED_WAYS;i++)if(pcPrepared[i].state&&!memcmp(pcPrepared[i].key,key,36)){
  pcPrepared[i].stamp=++pcPreparedStamp;memcpy(out,pcPrepared[i].data,40);
#ifdef PC_PREPARED_QA
  pcPrepHits++;
#endif
  return pcPrepared[i].state;
 }
 return 0;
}
void Port_TerrainPreparedPut(const void*vertices,const void*data,int state){
 unsigned key[9],bucket=pc_prep_key(vertices,key),i,slot=bucket,oldest=~0u;
 for(i=bucket;i<bucket+PC_PREPARED_WAYS;i++){
  if(pcPrepared[i].state&&!memcmp(pcPrepared[i].key,key,36)){slot=i;break;}
  if(!pcPrepared[i].state){slot=i;oldest=0;}else if(oldest&&pcPrepared[i].stamp<oldest){slot=i;oldest=pcPrepared[i].stamp;}
 }
 memcpy(pcPrepared[slot].key,key,36);memcpy(pcPrepared[slot].data,data,40);pcPrepared[slot].state=state;pcPrepared[slot].stamp=++pcPreparedStamp;
}
static void pc_prepared_clear(void){memset(pcPrepared,0,sizeof(pcPrepared));pcPreparedStamp=0;}

static TccCache pcCollisionCache;
extern void Port_TerrainResetLegacy(void),Port_TerrainConfigureLegacy(int,int);
extern int Port_TerrainProfInfoLegacy(int);
#ifdef PC_CACHE_QA
#include <stdio.h>
extern int Port_TerrainRemeshBoxLegacy(void*,const void*,const void*,void(*)(const float*,void*),void*);
typedef struct CacheSignature {unsigned long long hash;unsigned count;TdEmit forward;void*user;unsigned char*bytes;unsigned capacity;struct CacheSignature*reference;int mismatch;} CacheSignature;
static unsigned long long pcCacheCalls,pcCacheChecks,pcCacheChanged,pcCacheTriangles;
static unsigned pcCachePeak;
static void pcCacheReport(void){fprintf(stderr,"CACHE_EQ_RESULT queries=%llu checked=%llu changed_checks=%llu triangles=%llu peak_bytes=%u mismatches=0\n",pcCacheCalls,pcCacheChecks,pcCacheChanged,pcCacheTriangles,pcCachePeak);}
static void pcCacheSignature(const float*v,void*user){
 CacheSignature*s=user;const unsigned char*p=(const unsigned char*)v;int i;
 if(s->reference){
  if(s->count>=s->reference->count||memcmp(s->reference->bytes+s->count*144u,v,144))s->mismatch=1;
 }else{
  if(s->count==s->capacity){unsigned capacity=s->capacity?s->capacity*2:16;void*next=realloc(s->bytes,capacity*144u);if(!next)exit(87);s->bytes=next;s->capacity=capacity;}
  memcpy(s->bytes+s->count*144u,v,144);
 }
 for(i=0;i<144;i++)s->hash=(s->hash^p[i])*1099511628211ULL;
 s->count++;if(s->forward)s->forward(v,s->user);
}
#endif
void Port_TerrainReset(void){pc_prepared_clear();TCC_Clear(&pcCollisionCache);Port_TerrainResetLegacy();}
void Port_TerrainConfigure(int stage,int enabled){
 if(!enabled||(pcCollisionCache.valid&&pcCollisionCache.state.stage!=stage)){pc_prepared_clear();TCC_Clear(&pcCollisionCache);}
 Port_TerrainConfigureLegacy(stage,enabled);
}
int Port_TerrainRemeshBox(void*state,const void*triangle,const void*box,void(*callback)(const float*,void*),void*user){
#ifdef PC_CACHE_QA
 if(++pcCacheCalls==1)atexit(pcCacheReport);
 if((pcCacheCalls&63)==0){
  CacheSignature old={1469598103934665603ULL,0,0,0},next={1469598103934665603ULL,0,callback,user};
  next.reference=&old;
  int before=Port_TerrainRemeshBoxLegacy(state,triangle,box,pcCacheSignature,&old);
  int after=TCC_Remesh(&pcCollisionCache,(const TdState*)state,triangle,box,pcCacheSignature,&next);
  if(before||old.count){pcCacheChanged++;pcCacheTriangles+=old.count;}
  if(pcCollisionCache.bytes>pcCachePeak)pcCachePeak=pcCollisionCache.bytes;
  if(before!=after||old.count!=next.count||old.hash!=next.hash||next.mismatch){fprintf(stderr,"CACHE_EQ_MISMATCH query=%llu returns=%d/%d triangles=%u/%u hash=%llu/%llu memcmp=%d\n",pcCacheCalls,before,after,old.count,next.count,old.hash,next.hash,next.mismatch);fflush(stderr);exit(86);}
  free(old.bytes);
  if(++pcCacheChecks%2048==0)fprintf(stderr,"CACHE_EQ checks=%llu mismatches=0\n",pcCacheChecks);
  return after;
 }
#endif
 {int result=TCC_Remesh(&pcCollisionCache,(const TdState*)state,triangle,box,callback,user);
#ifdef PC_CACHE_QA
  if(pcCollisionCache.bytes>pcCachePeak)pcCachePeak=pcCollisionCache.bytes;
#endif
  return result;}
}
int Port_TerrainProfInfo(int which){
 if(which==0)return (int)pcCollisionCache.builds;
 if(which==1)return (int)pcCollisionCache.hits;
 if(which==5)return (int)pcCollisionCache.bytes;
 return Port_TerrainProfInfoLegacy(which);
}

#ifdef PC_PREPARED_QA
static unsigned long long pcRayTests,pcRayRejected,pcRayVerified;
static void pc_ray_report(void){fprintf(stderr,"RAY_SKIP_EQ tests=%llu rejected=%llu checked=%llu mismatches=0\n",pcRayTests,pcRayRejected,pcRayVerified);}
void Port_TerrainRayVerifyResult(int result,const void*copy,const void*original,unsigned bytes){
 pcRayVerified++;
 if(result||memcmp(copy,original,bytes)){fprintf(stderr,"RAY_SKIP_MISMATCH result=%d context=%d size=%u\n",result,memcmp(copy,original,bytes),bytes);fflush(stderr);exit(86);}
}
#endif
static int pc_ray_reject(void){
#ifdef PC_PREPARED_QA
 pcRayRejected++;
#endif
 return 1;
}
/* Conservative broad phase only. Unsupported, non-finite or poorly conditioned
   inputs always reach the original callback. Coordinates retain a large outward
   margin; no triangle, normal or collision result is changed here. */
int Port_TerrainRayReject(const void*vertices,const void*segment,const void*bounds){
 const float*v=vertices,*s=segment,*b=bounds;double e1[3],e2[3],n[3],d[3],scale=1,e12=0,e22=0,d2=0,det=0,denom,pad,loT=0,hiT=1;int i,j;
#ifdef PC_PREPARED_QA
 if(++pcRayTests==1)atexit(pc_ray_report);
#endif
 if(s[3]!=1.f||s[7]!=1.f)return 0;
 for(i=0;i<3;i++){
  double aa=s[i],bb=s[i+4];
  if(!isfinite(aa)||!isfinite(bb)||fabs(aa)>1000000.||fabs(bb)>1000000.)return 0;
  if(fabs(aa)>scale)scale=fabs(aa);if(fabs(bb)>scale)scale=fabs(bb);
  if(!isfinite(b[i])||!isfinite(b[i+3])||b[i]>b[i+3]||fabs(b[i])>1000000.||fabs(b[i+3])>1000000.)return 0;
  if(fabs(b[i])>scale)scale=fabs(b[i]);if(fabs(b[i+3])>scale)scale=fabs(b[i+3]);
  for(j=0;j<3;j++)if(!isfinite(v[j*12+i])||fabs(v[j*12+i])>1000000.)return 0;
  e1[i]=(double)v[12+i]-v[i];e2[i]=(double)v[24+i]-v[i];d[i]=bb-aa;e12+=e1[i]*e1[i];e22+=e2[i]*e2[i];d2+=d[i]*d[i];
 }
 n[0]=e1[1]*e2[2]-e1[2]*e2[1];n[1]=e1[2]*e2[0]-e1[0]*e2[2];n[2]=e1[0]*e2[1]-e1[1]*e2[0];
 for(i=0;i<3;i++)det+=d[i]*n[i];denom=e12*e22*d2;
 if(!isfinite(denom)||!isfinite(det)||denom<=1.e-60||det*det<denom*.0025)return 0;
 pad=scale*.005+.001;
 for(i=0;i<3;i++){
  double lo=(double)b[i]-pad,hi=(double)b[i+3]+pad,aa=s[i],ta,tb;
  if(d[i]==0){if(aa<lo||aa>hi)return pc_ray_reject();continue;}
  ta=(lo-aa)/d[i];tb=(hi-aa)/d[i];if(ta>tb){double tmp=ta;ta=tb;tb=tmp;}
  if(ta>loT)loT=ta;if(tb<hiT)hiT=tb;
  if(loT>hiT)return pc_ray_reject();
 }
 return 0;
}

/* Identical signed-magnitude order to RefVu0_LtBits, including +/-0 and
   exponent 255. No host floating-point comparison or rounding here. */
static int pc_box_order(unsigned x){return (x&0x80000000u)?-(int)(x&0x7fffffffu):(int)x;}
int Port_TerrainNativeBoxAdmit(const void*vertices,const void*query,void*output){
 const unsigned*v=vertices,*b=query;unsigned*out=output,lob,hib;int j,k,lo,hi,x,keep=1;
 for(j=0;j<3;j++){
  lob=hib=v[j];lo=hi=pc_box_order(v[j]);
  for(k=1;k<3;k++){x=pc_box_order(v[k*12+j]);if(x<lo){lo=x;lob=v[k*12+j];}if(x>hi){hi=x;hib=v[k*12+j];}}
  out[j]=lob;out[j+3]=hib;
  if(b&&(pc_box_order(b[j])>hi||pc_box_order(b[j+3])<lo))keep=0;
 }
 return keep;
}
#ifdef PC_PREPARED_QA
static unsigned long long pcBoxChecks;
static void pc_box_report(void){fprintf(stderr,"NATIVE_BOX_EQ checks=%llu mismatches=0\n",pcBoxChecks);}
void Port_TerrainNativeBoxVerify(int fast,int original){
 if(++pcBoxChecks==1)atexit(pc_box_report);
 if(fast!=original){fprintf(stderr,"NATIVE_BOX_MISMATCH fast=%d original=%d\n",fast,original);fflush(stderr);exit(86);}
}
#endif

/* Exact function-result memoization. Separate simulation/render lanes, fixed
   storage, complete scar bits + X/Z + requested output mask in each key. */
#define PM_SLOTS 65536
typedef struct {unsigned key[15],out[3],stamp,valid;} PmEntry;
static PmEntry pcProfileMemo[2][PM_SLOTS];
static unsigned pmStamp[2];
#ifdef PC_PROFILE_QA
static unsigned long long pmCalls[2],pmHits[2],pmChecks[2];
static void pm_report(void){int i;for(i=0;i<2;i++)fprintf(stderr,"PROFILE_MEMO_EQ lane=%d calls=%llu hits=%llu checks=%llu mismatches=0 bytes=%u\n",i,pmCalls[i],pmHits[i],pmChecks[i],(unsigned)sizeof(pcProfileMemo[i]));}
void Port_TerrainProfileVerify(int lane,const void*a,const void*b){
 pmChecks[lane]++;if(memcmp(a,b,12)){fprintf(stderr,"PROFILE_MEMO_MISMATCH lane=%d\n",lane);fflush(stderr);exit(86);}
}
#endif
static unsigned pm_bucket(const unsigned*k){unsigned h=k[12]*73856093u^k[13]*19349663u^k[0]*83492791u^k[2]^k[5]^k[14];return ((h^(h>>16))&(PM_SLOTS/4-1))*4;}
int Port_TerrainProfileGet(int lane,const void*key,void*result){
 const unsigned*k=key;unsigned bucket=pm_bucket(k),i;
#ifdef PC_PROFILE_QA
 if(!(pmCalls[0]+pmCalls[1]))atexit(pm_report);pmCalls[lane]++;
#endif
 for(i=bucket;i<bucket+4;i++){PmEntry*e=pcProfileMemo[lane]+i;
  if(e->valid&&!memcmp(e->key,k,60)){e->stamp=++pmStamp[lane];memcpy(result,e->out,12);
#ifdef PC_PROFILE_QA
   pmHits[lane]++;return (pmHits[lane]&63)==0?2:1;
#else
   return 1;
#endif
  }
 }
 return 0;
}
void Port_TerrainProfilePut(int lane,const void*key,const void*result){
 const unsigned*k=key;unsigned bucket=pm_bucket(k),i,slot=bucket,oldest=~0u;
 for(i=bucket;i<bucket+4;i++){
  PmEntry*e=pcProfileMemo[lane]+i;
  if(e->valid&&!memcmp(e->key,k,60)){slot=i;break;}
  if(!e->valid){slot=i;oldest=0;}else if(oldest&&e->stamp<oldest){slot=i;oldest=e->stamp;}
 }
 {PmEntry*e=pcProfileMemo[lane]+slot;memcpy(e->key,k,60);memcpy(e->out,result,12);e->stamp=++pmStamp[lane];e->valid=1;}
}
