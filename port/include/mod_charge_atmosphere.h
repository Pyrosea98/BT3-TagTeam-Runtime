/* Threshold follows Goku SSJ3 in his default costume. */
#ifndef MOD_CHARGE_ATMOSPHERE_H
#define MOD_CHARGE_ATMOSPHERE_H
#include "mod_ground_charge.h"
/* Atmosphere belongs to outdoor skies, never space, interiors or the void. */
extern int Port_GroundStageMaterial(int), PortStages_ImportedArena(int);
extern int PortStages_GrandTournamentIsland(void);
static int GCA_StageAllowed(int stage){if(stage>=0 && stage==PortStages_GrandTournamentIsland())return 1;if((stage==39 || PortStages_ImportedArena(stage)==3) && Port_GroundStageMaterial(stage)==1)return 1;switch(stage){case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 9:case 10:case 11:case 12:case 13:case 14:case 15:case 17:case 19:case 20:case 21:case 22:case 23:case 24:case 25:case 26:case 27:case 28:case 29:case 30:case 31:case 32:case 34:case 40:case 42:case 43:return 1;default:return 0;}}
extern long long Port_CharaPowerValue(int,int);
static float GcaLogPower(long long power){
 int decades=0;volatile int mantissa;
 while(power>10000000LL){power/=10;decades++;}
 mantissa=(int)power;
 return (float)decades+logf((float)mantissa)*.4342944819f;
}
static int GCA_Power(long long power){
 long long threshold=Port_CharaPowerValue(6,0);
 int level;
 if(threshold<=0||power<threshold)return 0;
 if(power<5000000000000LL){
  float floor=GcaLogPower(threshold),span=12.698970f-floor;
  level=span>0.f?(int)(175.f+50.f*(GcaLogPower(power)-floor)/span):175;
  return level<175?175:level>224?224:level;
 }
 if(power<10000000000000LL)return 225+(int)((power-5000000000000LL)/200000000000LL);
 level=(int)(250.f+125.f*(GcaLogPower(power)-13.f));
 return level<250?250:level>1000?1000:level;
}

typedef struct {int tier,age,ttl,charging,max,strength;} GcaActor;
typedef struct {GcaActor actors[GC_ACTORS];int level;} GcaState;
static void GCA_Reset(GcaState*s){unsigned i;unsigned char*p=(unsigned char*)s;for(i=0;i<sizeof(*s);i++)p[i]=0;}
static void GCA_Touch(GcaState*s,int actor,long long power,int charging,int max,int eligible){
 GcaActor*a;if(actor<0||actor>=GC_ACTORS)return;a=s->actors+actor;
 if(!eligible||(!charging&&!max)){*a=(GcaActor){0};return;}
 if(!a->ttl)a->age=0;a->tier=GC_PowerTier(power);a->strength=GCA_Power(power);a->ttl=2;a->charging=charging;a->max=max;
 if(max&&a->age<19)a->age=19; /* persistent native flag6 */
}
static void GCA_Step(GcaState*s,int quality,int paused){int i,target=0;if(quality<1||quality>2){GCA_Reset(s);return;}if(paused)return;
 for(i=0;i<GC_ACTORS;i++){GcaActor*a=s->actors+i;if(a->ttl>0){a->ttl--;if(a->age<10800)a->age++;}else *a=(GcaActor){0};
 if(a->ttl>0&&a->age>18&&(a->charging||a->max)&&a->strength>target)target=a->strength;}
 /* About0.2 seconds at the native30Hz tick; never stack ten fighters' darkness. */
 if(target>s->level){s->level+=167;if(s->level>target)s->level=target;}
 else if(target<s->level){s->level-=167;if(s->level<target)s->level=target;}
}
static int GCA_Active(const GcaState*s){return s->level>0;}
static int GCA_Storm(const GcaState*s){int i,n=0;for(i=0;i<GC_ACTORS;i++)if(s->actors[i].ttl>0&&s->actors[i].max&&s->actors[i].strength>n)n=s->actors[i].strength;return n<s->level?n:s->level;}
#endif
