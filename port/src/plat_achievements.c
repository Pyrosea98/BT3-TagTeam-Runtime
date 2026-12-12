/* Local achievements: game thread emits bits, render thread owns disk state.
 * Two alternating versioned/checksummed slots preserve the previous valid save
 * if a write is interrupted. Native memory-card files are never touched. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sys/stat.h>
#ifdef _WIN32
#include <direct.h>
#define mkdir(path,mode) _mkdir(path)
#endif
#include "port_host.h"
#include "mod_achievements.h"
static PORT_HOST unsigned sPending,sPendingHigh,sSequence,sPendingWishes,sWishes,sKnownWishes;
static PORT_HOST MaBits sMask;
static PORT_HOST int sLoaded,sSaveOk=1,sDirty;
static PORT_HOST time_t sRetryAfter;
/* Presentation metadata does not change stable unlock IDs or saved progress. */
int Port_AchievementRank(int index){static const int ranks[MA_COUNT]={MA_GOLD,MA_PLATINUM,MA_BRONZE,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_BRONZE,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_GOLD,MA_PLATINUM,MA_GOLD,MA_PLATINUM,MA_PLATINUM,MA_GOLD,MA_GOLD,MA_GOLD,MA_PLATINUM,MA_PLATINUM,MA_PLATINUM,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_GOLD,MA_GOLD,MA_GOLD,MA_GOLD,MA_PLATINUM};return index>=0&&index<MA_COUNT?ranks[index]:-1;}
static int dragon(int id){switch(id){case 146:case 147:return 1;case 261:return 2;case 76:return 3;case 145:return 4;case 275:return 5;case 213:case 245:return 6;case 276:return 7;}return 0;}
unsigned Port_AchievementEvaluate(const int *ids,const int *teams,const int *pads,int n,int winner,int form,int flags,int reason,int eligible){
 int i,solo=-1,ours=0,theirs=0;unsigned stars=0;
 if(!eligible||!ids||!teams||!pads||n!=8||winner<0||winner>1||flags!=(1<<winner)||!(reason&1)||(reason&0x18000))return 0;
 for(i=0;i<n;i++){
  if(teams[i]<0||teams[i]>1)return 0;
  if(teams[i]==winner){ours++;solo=i;}
  else {int star=dragon(ids[i]);if(!star||(stars&(1u<<star)))return 0;stars|=1u<<star;theirs++;}
 }
 if(ours!=1||theirs!=7||stars!=254u||pads[solo]<0||pads[solo]>3)return 0;
 /* Goku GT, Goku (End), full-power Goku GT. Fusions are deliberately excluded. */
 return MA_DRAGONS|((form==10||form==200||form==233)?MA_SSJ4_GOKU:0);
}
void Port_AchievementSubmit(unsigned bits){__atomic_fetch_or(&sPending,bits,__ATOMIC_RELEASE);}
void Port_AchievementSubmitId(int id){
 if(id<0||id>=MA_COUNT)return;
 if(id<32)Port_AchievementSubmit(1u<<id);
 else __atomic_fetch_or(&sPendingHigh,1u<<(id-32),__ATOMIC_RELEASE);
}
int Port_AchievementAsked(int id){return id>=0 && id<19 && (__atomic_load_n(&sKnownWishes,__ATOMIC_ACQUIRE)&(1u<<id));}
void Port_AchievementWish(int id){
 if(id>=0 && id<19){__atomic_fetch_or(&sKnownWishes,1u<<id,__ATOMIC_RELEASE);__atomic_fetch_or(&sPendingWishes,1u<<id,__ATOMIC_RELEASE);}
}
static unsigned checksum(unsigned seq,unsigned mask){return 0x42543341u^seq^(mask*2654435761u);}
static int path_for(char *out,unsigned slot){const char *root=getenv("BT3_SAVES");int n;if(!root||!*root)root="saves";mkdir(root,0755);n=snprintf(out,1024,"%s/achievements-%u.dat",root,slot);return n>0&&n<1024;}
static unsigned checksum_v2(unsigned seq,unsigned low,unsigned high){
 return checksum(seq,low)^0x32414348u^(high*2246822519u);
}
static unsigned checksum_v3(unsigned seq,unsigned lo,unsigned hi,unsigned wishes){return checksum_v2(seq,lo,hi)^0x57495348u^(wishes*3266489917u);}
static void load(void){
 for(unsigned slot=0;slot<2;slot++){
  char path[1024],header[8];
  unsigned seq,low,high=0,wishes=0,check;
  if(!path_for(path,slot))continue;
  FILE *f=fopen(path,"rb");
  if(!f)continue;
  int valid=0;
  if(fscanf(f,"%7s",header)==1){
   if(strcmp(header,"BT3ACH1")==0)
    valid=fscanf(f,"%u %u %x",&seq,&low,&check)==3&&check==checksum(seq,low);
   else if(strcmp(header,"BT3ACH3")==0)
    valid=fscanf(f,"%u %u %u %u %x",&seq,&low,&high,&wishes,&check)==5 && wishes<0x80000 && check==checksum_v3(seq,low,high,wishes);
   else if(strcmp(header,"BT3ACH2")==0)
    valid=fscanf(f,"%u %u %u %x",&seq,&low,&high,&check)==4&&check==checksum_v2(seq,low,high);
  }
  fclose(f);
  if(valid&&seq>=sSequence){sSequence=seq;sWishes=wishes;sMask=((MaBits)high<<32)|low;}
 }
 __atomic_fetch_or(&sKnownWishes,sWishes,__ATOMIC_RELEASE);sLoaded=1;
}
static PORT_HOST unsigned sAchievementSaveEpoch;
unsigned Port_AchievementSaveEpoch(void){return sAchievementSaveEpoch;}
static void save(void){char path[1024];unsigned seq=sSequence+1;FILE *f;int ok;if(!path_for(path,seq&1u)){sSaveOk=0;return;}f=fopen(path,"wb");if(!f){sSaveOk=0;return;}
 unsigned low=(unsigned)sMask,high=(unsigned)(sMask>>32);
 if(sWishes)ok=fprintf(f,"BT3ACH3 %u %u %u %u %08x\n",seq,low,high,sWishes,checksum_v3(seq,low,high,sWishes))>0;
 else if(high)ok=fprintf(f,"BT3ACH2 %u %u %u %08x\n",seq,low,high,checksum_v2(seq,low,high))>0;
 else ok=fprintf(f,"BT3ACH1 %u %u %08x\n",seq,low,checksum(seq,low))>0;if(fflush(f)!=0)ok=0;if(fclose(f)!=0)ok=0;sSaveOk=ok;if(ok){sSequence=seq;sDirty=0;++sAchievementSaveEpoch;}}
MaBits Port_AchievementUpdate(void){if(!sLoaded)load();
 MaBits pending=__atomic_exchange_n(&sPending,0,__ATOMIC_ACQ_REL);
 pending|=(MaBits)__atomic_exchange_n(&sPendingHigh,0,__ATOMIC_ACQ_REL)<<32;
 unsigned newWishes=__atomic_exchange_n(&sPendingWishes,0,__ATOMIC_ACQ_REL)&~sWishes;
 if(newWishes){
  static const unsigned sets[]={0x3fu,0x3c0u,0x3c00u,0x7c000u,0x7ffffu};
  sWishes|=newWishes;sDirty=1;
  for(int i=0;i<5;i++)if((sWishes&sets[i])==sets[i])pending|=MA_BIT(MA_WISH_FIRST+i);
 }
 MaBits fresh=pending&~sMask;if(fresh){sMask|=fresh;sDirty=1;}if(sDirty&&(fresh||time(NULL)>=sRetryAfter)){save();sRetryAfter=time(NULL)+5;}return fresh;}
MaBits Port_AchievementMask(void){return sMask;}
int Port_AchievementSaveOk(void){return sSaveOk;}
