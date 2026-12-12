#include <algorithm>
#include <cmath>
#include <climits>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include "sim_power_exact.h"
/* Existing UI object stays intact: only its symbol names/visibility change. */
extern "C" {
extern unsigned char Port_SimRunSnapshot[];
void Port_DragonPrepareFightOriginal();
int Port_DragonStrength(int);
int Port_DragonLevel();
int Port_DragonOpponent();
int BtlChar_GetCount();void*BtlChar_Get(int);void*BtlMember_GetActive(void*);
int Port_CpuFormTier(int,int*,int*);
void Port_DragonResultOriginal(int,int,void*,void*,int);
long long Port_CharaPowerValue(int,int);
}
struct SimRunSnapshot {int wins,member[12],state[14],fatigue,potential,lastEvent,repeat;int64_t power,base;};
static_assert(sizeof(SimRunSnapshot)==144 && offsetof(SimRunSnapshot,power)==128,"Save layout must stay unchanged");
static int64_t simAnchor[16];
static double simReference=1.;
static double sim_double(SpPower p){return double(p.hi)*18446744073709551616.+double(p.lo);}
static int simLastChara=-1,simLastCostume,simFirstChara=-1;
static SimRunSnapshot sim_read(){SimRunSnapshot s;std::memcpy(&s,Port_SimRunSnapshot,sizeof s);return s;}
static int64_t sim_catalog(int c,int k){return std::max(1LL,Port_CharaPowerValue(c,k));}
extern "C" void Port_DragonPrepareFight(){
 Port_DragonPrepareFightOriginal();std::memset(simAnchor,0,sizeof simAnchor);simLastChara=-1;simFirstChara=-1;
 SimRunSnapshot s=sim_read();
 /* Persisted reference belongs to training, even if a checkpoint resumes SSJ. */
 simAnchor[0]=std::max(int64_t(1),s.base);
 simReference=std::max(sim_double(sp_effective(s.power,sim_catalog(s.member[7],s.member[6]),simAnchor[0])),double(sim_catalog(Port_DragonOpponent(),0)));
}
static int64_t sim_anchor(int actor,int c,int k){
 if(!simAnchor[actor])simAnchor[actor]=sim_catalog(c,k);
 return simAnchor[actor];
}
/* Integer bit ABI: native soft-float consumers never receive an XMM float. */
extern "C" unsigned Port_DragonFormFactorBits(int actor,int c,int k){
 float factor=1.f;unsigned bits;
 if(actor>=0&&actor<16&&Port_DragonStrength(actor&1)){
  if(actor==0){if(simFirstChara<0)simFirstChara=c;simLastChara=c;simLastCostume=k;}
  const int64_t anchor=sim_anchor(actor,c,k),form=sim_catalog(c,k);
  factor=(float)std::sqrt(double(form)/double(anchor));
 }
 std::memcpy(&bits,&factor,4);return bits;
}
static int64_t sim_target(int wins){
 static const int opening[]={67,70,71,86,90,104,110,123,137,260};
 if(wins<10)return opening[std::max(0,wins)];if(wins>=99)return INT64_MAX;
 return (int64_t)std::round(260.*std::exp(std::log(double(INT64_MAX)/260.)*(wins-9)/90.));
}
extern "C" int Port_DragonEffectivePowerText(int actor,int c,int k,char*out,int cap){
 if(actor<0||actor>=16||cap<1||!Port_DragonStrength(actor&1))return 0;
 SimRunSnapshot s=sim_read();
 SpPower effective=(actor&1)?SpPower{0,(uint64_t)sim_catalog(c,k)}:sp_effective(s.power,sim_catalog(c,k),std::max(int64_t(1),s.base));
 sp_format(effective,out,(size_t)cap);return 1;
}

extern "C" void Port_DragonResult(int won,int final,void*member,void*state,int health){
 if(won&&Port_DragonLevel()>0&&member&&simLastChara>=0&&simFirstChara>=0){
  int firstFamily,firstTier,lastFamily,lastTier;
  Port_CpuFormTier(simFirstChara,&firstFamily,&firstTier);Port_CpuFormTier(simLastChara,&lastFamily,&lastTier);
  if((firstFamily==41||firstFamily==42||firstFamily==43||firstFamily==291)&&lastFamily==firstFamily){
   int*m=(int*)member;m[7]=simLastChara;m[6]=simLastCostume;
  }
 }
 Port_DragonResultOriginal(won,final,member,state,health);simLastChara=simFirstChara=-1;
}

static bool sim_live_power(int actor,SpPower&out){
 if(!Port_DragonStrength(0)||Port_DragonLevel()<1||actor<0||actor>=BtlChar_GetCount())return false;
 void*c=BtlChar_Get(actor);if(!c)return false;int*m=(int*)BtlMember_GetActive(c);if(!m)return false;
 SimRunSnapshot s=sim_read();out=(actor&1)?SpPower{0,(uint64_t)sim_catalog(m[0],m[1])}:sp_effective(s.power,sim_catalog(m[0],m[1]),std::max(int64_t(1),s.base));return true;
}
extern "C" unsigned Port_DragonCombatStrengthBits(int actor,int c,int k){
 (void)Port_DragonFormFactorBits(actor,c,k); // Retain the form checkpoint tracking.
 SimRunSnapshot s=sim_read();SpPower power=(actor&1)?SpPower{0,(uint64_t)sim_catalog(c,k)}:sp_effective(s.power,sim_catalog(c,k),std::max(int64_t(1),s.base));
 float strength=(float)std::sqrt(sim_double(power)/std::max(1.,simReference));unsigned bits;std::memcpy(&bits,&strength,4);return bits;
}
static bool sim_le(SpPower a,SpPower b){return a.hi<b.hi||(a.hi==b.hi&&a.lo<=b.lo);}
extern "C" int Port_DragonPowerTier(int attacker,int defender){
 SpPower a,d;if(attacker==defender||!sim_live_power(attacker,a)||!sim_live_power(defender,d))return -1;
 return sim_le(a,sp_div64(d,50))?2:sim_le(a,sp_div64(d,5))?1:0;
}
