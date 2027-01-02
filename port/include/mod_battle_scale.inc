/* Private local battle tables. Rebuilt from original object tables after every form/costume change. */
#include "mod_battle_scale.h"
#include "ai_pure_r64.h" /* round 66 */
#include "mod_power_armor.h"
static StCombatData sBtCombat[16];
static int sBtCostume[16],sBtMode[16],sBtRoundPreset=3;
static void*sBtObjects[16];
void Port_BattleScaleObjectChanged(void*obj){int i;if(!obj)return;for(i=0;i<16;i++)if(sBtObjects[i]==obj)sBtCombat[i].valid=0;}
extern int Port_Setting(const char*,int),Port_ScenarioActive(void);
extern long long Port_CharaPowerValue(int,int);
extern int Port_DragonStrength(int);
int Port_BattleScaleMode(void){int m;if(Port_DragonStrength(0))return -1;if(Port_StoryActive()||Port_ScenarioActive()||Port_NetActive()||BattleReplay_IsActive())return 3;m=sBtRoundPreset;return m>=0&&m<=3?m:3;}
static int sBtPercentArmor;
static int sBtZero = PA_ZERO_DEFAULT, sBtPhysical = PA_PHYSICAL_DEFAULT;

int Port_PercentArmorActive(void) {
    int leads[4];
    if (Port_Bt2FightLeads(leads)) return 0;
    return !Port_DragonStrength(0) && sBtPercentArmor && sBtRoundPreset >= 2 && sBtRoundPreset <= 3 &&
           !Port_StoryActive() && !Port_ScenarioActive() &&
           !Port_NetActive() && !BattleReplay_IsActive();
}

int Port_PercentArmorTier(long long attacker, long long defender) {
    return PA_PercentTier(attacker, defender, sBtZero, sBtPhysical);
}

void Port_BattleScaleReset(void) {
    memset(sBtCombat, 0, sizeof(sBtCombat));
    memset(sBtObjects, 0, sizeof(sBtObjects));
    sBtRoundPreset = Port_Setting("power_scale_preset", 3);
    sBtPercentArmor = Port_Setting("power_gap_rule", 0) == 1;
    sBtZero = Port_Setting("power_gap_zero_percent", PA_ZERO_DEFAULT);
    sBtPhysical = Port_Setting("power_gap_armor_percent", PA_PHYSICAL_DEFAULT);
    if (!PA_ValidThresholds(sBtZero, sBtPhysical)) {
        sBtZero = PA_ZERO_DEFAULT;
        sBtPhysical = PA_PHYSICAL_DEFAULT;
    }
}
/* Round 184: a fight of BT2's story goes by the roster's powers and health bars as any other, but a story has to be won by
   the one who wins it: around the middle of its two first fighters a fighter's strength keeps a fifth of its distance (in
   powers: 10 x the power is about 1.3 x the fight, a Super Saiyan's 50 x about 1.6 x), and nobody shrugs off a blow. */
extern int Port_Bt2FightLeads(int *who); /* bt2_story.c: character, costume of either side's first fighter */
static float bt_story_strength(float strength){int w[4];float mid,k;
 if(strength<=0.f||!Port_Bt2FightLeads(w))return strength;
 mid=sqrtf(PS_Strength(Port_CharaPowerValue(w[0],w[1]),2)*PS_Strength(Port_CharaPowerValue(w[2],w[3]),2));if(mid<=0.f)return strength;
 k=powf(strength/mid,.2f);if(k<.6667f)k=.6667f;if(k>1.5f)k=1.5f;return mid*k;}
static int bt_scale_positive(int value,int top,int old){int n=st_combat_scale(value,top,old);return value>0&&top>0&&old>0&&n<1?1:n;}
/* Nightly: Sim Dragon strength is sqrt(effective run power / reference), from port/abi/sim_power_runtime.cpp. */
extern unsigned Port_DragonCombatStrengthBits(int,int,int);
static float bt_dragon_form_factor(int actor,int chara,int costume){
 union {unsigned bits;float value;} result;
 result.bits=Port_DragonCombatStrengthBits(actor,chara,costume);return result.value;
}
/* The saved/effective power is not capped here. Only native signed damage
   fields saturate at their representable maximum, instead of wrapping. */
static int bt_safe_damage_top(float base,float strength){
 float result=base*strength;
 return result>=2147483648.f?2147483647:result>0?(int)result:0;
}

static void bt_scale_table(StCombatData*s,float strength,float hpScale,int nativeYajirobe){
 int i,old=0,top;
 float atk=strength; /* round 50: the own health no longer multiplies the damage dealt (it made a 60M Freezer with 210000
    health as strong as a 150M Tenshinhan): it scales the damage taken, so fights last the same and the power decides */
 for(i=0;i<(nativeYajirobe?64:ST_COMBAT_ATKS);i++){int v=st_combat_raw(s->atk+i);if(v>old)old=v;}
 top=bt_safe_damage_top(nativeYajirobe?21.f:2000.f,atk);
 for(i=0;i<ST_COMBAT_ATKS;i++){
  int normal=bt_scale_positive(st_combat_raw(s->atk+i),top,old),guard;
  unsigned short originalGuard;memcpy(&originalGuard,s->atk[i].rest,2);
  guard=bt_scale_positive(originalGuard,top,old);if(guard>normal)guard=normal;if(guard>65535)guard=65535;
  memcpy(s->atk[i].rest,&(unsigned short){(unsigned short)guard},2);st_combat_write(s->atk+i,normal);
 }
 old=0;for(i=0;i<BTL_KIBLAST_COUNT;i++)if(s->ki[i].damage>old)old=s->ki[i].damage;
 top=bt_safe_damage_top(nativeYajirobe?730.f:1200.f,atk);for(i=0;i<BTL_KIBLAST_COUNT;i++){s->ki[i].damage=bt_scale_positive(s->ki[i].damage,top,old);s->ki[i].guardDamage=bt_scale_positive(s->ki[i].guardDamage,top,old);}
 for(i=0;i<3;i++){int raw=s->super.damage[i];top=bt_safe_damage_top(nativeYajirobe?(i==0?235.f:i==1?215.f:485.f):(i==0?6500.f:i==1?8500.f:12000.f),atk);if(raw>0){s->super.damage[i]=top;s->super.guardDamage[i]=bt_scale_positive(s->super.guardDamage[i],top,raw);}}
 old=0;for(i=0;i<2;i++)if(s->skill.damage[i]>old)old=s->skill.damage[i];top=bt_safe_damage_top(nativeYajirobe?1000.f:5000.f,atk);
 for(i=0;i<2;i++){s->skill.damage[i]=bt_scale_positive(s->skill.damage[i],top,old);s->skill.guardDamage[i]=bt_scale_positive(s->skill.guardDamage[i],top,old);}
 s->param.damageTaken=(nativeYajirobe?15.f:1.f)*hpScale/strength;s->param.hitReactScale=1.f;
 {unsigned short cls=0;unsigned flags;memcpy(s->param.unk0,&cls,2);memcpy(&flags,s->param.unk0+0x10,4);flags&=~12u;memcpy(s->param.unk0+0x10,&flags,4);}
}
#include "world_final_combat.inc"
static int bt_reference_power(int c){return c==301?970:c==323||c==324?800:c==326||c==327?8000:0;}
extern long long Port_R214Pow(const void*);extern int Port_R214Key(const void*); /* round 214: a power that moves in the fight */
static void *bt_combat_table(void*fighter,int kind,void*original){
 BtlTechBChr*c=fighter;BtlTechBMember*m;BtlTechBObj*o;StCombatData*s;int a,mode,rank,cacheKey;float strength;
 if(!c||Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return original;
 mode=Port_BattleScaleMode();m=BtlMember_GetActive(c);rank=Port_WorldFinalRank(*(int*)fighter);cacheKey=mode+4*rank;if(m&&(mode==1||mode==2))cacheKey+=65536*Port_R214Key(m);if(!m||(mode==3&&!rank&&!bt_reference_power(m->chara)))return original;
 a=*(int*)fighter;if(a<0||a>=16)return original;o=BtlChar_GetObj(c);if(!o||!o->param||!o->atk||!o->kiBlast||!o->super||!o->skill)return original;
 s=&sBtCombat[a];if(!s->valid||sBtObjects[a]!=o||s->chara!=m->chara||sBtCostume[a]!=m->costume||sBtMode[a]!=cacheKey){
 memcpy(&s->param,o->param,sizeof(s->param));memcpy(s->atk,o->atk,sizeof(s->atk));memcpy(s->ki,o->kiBlast,sizeof(s->ki));memcpy(&s->super,o->super,sizeof(s->super));memcpy(&s->skill,o->skill,sizeof(s->skill));
 if(mode!=3||bt_reference_power(m->chara)){
 strength=mode==-1?bt_dragon_form_factor(a,m->chara,m->costume):mode==3?sqrtf((float)bt_reference_power(m->chara)/1200.f):PS_Strength(Port_WorldFinalPower(rank,Port_R214Pow(m)),mode);
 if(mode==2)strength=bt_story_strength(strength);
 {
  float hpScale=1.f;
  if(mode==2&&m->chara!=277){ /* round 27: Raichi's version health is defence only */
   int hpMax=*(const int*)((const unsigned char*)m+0x44);
   if(hpMax>60000)hpScale=powf((float)hpMax/60000.f,0.85f);
  }
  bt_scale_table(s,strength,hpScale,mode==3&&bt_reference_power(m->chara)>0);
  if((m->chara==277||m->chara==652)&&(mode==1||mode==2)){ /* round 36: Shantsa too */ /* round 27: Raichi hits as 86 but takes the hits as his version (10MM..500B):
     with 86 he took ~1000x the damage and fell in every fight */
   extern long long Port_LycheeDefensePower(int),Port_ShantsaDefensePower(int);
   float def=PS_Strength(Port_WorldFinalPower(rank,m->chara==652?Port_ShantsaDefensePower(m->costume):Port_LycheeDefensePower(m->costume)),mode);
   if(def>0.f)s->param.damageTaken=hpScale/def;
  }
 }
 }
 if(rank)world_final_strength(s,world_final_factor(rank,Port_R214Pow(m),mode));
 s->valid=1;sBtObjects[a]=o;s->chara=m->chara;sBtCostume[a]=m->costume;sBtMode[a]=cacheKey;
 }
 switch(kind){case 0:return &s->param;case 1:return s->atk;case 2:return s->ki;case 3:return &s->super;case 4:return &s->skill;default:return original;}
}
/* Round 27: Body Change. The model job reloads the model and the effects but not the fighter's combat tables, so the
   swapped fighters kept their own supers (types), form slots, stats and skills. A fingerprint of each object's tables is
   taken when the swap starts; when it commits, tables that did not follow their body are exchanged. */
static unsigned bt_tables_hash(int a){BtlTechBChr*c=BtlChar_Get(a);BtlTechBObj*o=c?BtlChar_GetObj(c):0;unsigned h=2166136261u;size_t k;
 const unsigned char*t[5];size_t n[5];int j;StCombatData*z=0;
 if(!o||!o->param||!o->atk||!o->kiBlast||!o->super||!o->skill)return 0;
 t[0]=(const unsigned char*)o->param;n[0]=sizeof(z->param);t[1]=(const unsigned char*)o->atk;n[1]=sizeof(z->atk);
 t[2]=(const unsigned char*)o->kiBlast;n[2]=sizeof(z->ki);t[3]=(const unsigned char*)o->super;n[3]=sizeof(z->super);
 t[4]=(const unsigned char*)o->skill;n[4]=sizeof(z->skill);
 for(j=0;j<5;j++)for(k=0;k<n[j];k++){h^=t[j][k];h*=16777619u;}
 return h?h:1;}
unsigned Port_FighterTablesHash(int a){return a>=0&&a<16?bt_tables_hash(a):0;}
static void bt_memswap(void*x,void*y,size_t n){unsigned char*a=x,*b=y,t;size_t i;if(a==b)return;for(i=0;i<n;i++){t=a[i];a[i]=b[i];b[i]=t;}}
/* 1 when the tables were exchanged. */
int Port_BodyChangeFixTables(int a,int b,unsigned hashA,unsigned hashB){
 BtlTechBChr*ca,*cb;BtlTechBObj*oa,*ob;StCombatData*z=0;unsigned na,nb;
 if(a<0||b<0||a>=16||b>=16||!hashA||!hashB||hashA==hashB)return 0;
 na=bt_tables_hash(a);nb=bt_tables_hash(b);
 if(na!=hashA||nb!=hashB)return 0; /* already followed their bodies (or changed by something else) */
 ca=BtlChar_Get(a);cb=BtlChar_Get(b);oa=ca?BtlChar_GetObj(ca):0;ob=cb?BtlChar_GetObj(cb):0;if(!oa||!ob||oa==ob)return 0;
 if(oa->param!=ob->param)bt_memswap(oa->param,ob->param,sizeof(z->param));
 if(oa->atk!=ob->atk)bt_memswap(oa->atk,ob->atk,sizeof(z->atk));
 if(oa->kiBlast!=ob->kiBlast)bt_memswap(oa->kiBlast,ob->kiBlast,sizeof(z->ki));
 if(oa->super!=ob->super)bt_memswap(oa->super,ob->super,sizeof(z->super));
 if(oa->skill!=ob->skill)bt_memswap(oa->skill,ob->skill,sizeof(z->skill));
 sBtCombat[a].valid=0;sBtCombat[b].valid=0; /* rebuild the scaled copies */
 return 1;}
/* Round 50: the roster's health bars follow its power (the curve of calc_power_stats.py, calibrated on the roster):
   an authored bar keeps its character within +-15% of the curve (a tank stays a tank, a 60M fighter no longer carries the
   health of a 2MM one). Raichi / Shantsa (defence by version), Hercule and the giants keep theirs. */
static const float kBtHpPow[]={1e3f,5e4f,1e6f,1e7f,4e7f,1e8f,5e8f,1.5e9f,5e9f,2e10f,6e10f,2.5e11f,6e11f,5e12f,2e13f,1e14f};
static const int kBtHpVal[]={40000,60000,90000,115000,130000,150000,185000,215000,260000,295000,380000,550000,720000,850000,920000,1000000};
static int bt_curve_health(long long power){int i,n=(int)(sizeof kBtHpVal/sizeof*kBtHpVal);float p,t,hp;
 if(power<=0)return 0;p=PS_PositiveFloat(power);if(p<=kBtHpPow[0])return kBtHpVal[0];
 for(i=0;i+1<n;i++)if(p<=kBtHpPow[i+1]){t=(logf(p)-logf(kBtHpPow[i]))/(logf(kBtHpPow[i+1])-logf(kBtHpPow[i]));
  hp=(float)kBtHpVal[i]+t*(float)(kBtHpVal[i+1]-kBtHpVal[i]);return ((int)(hp/5000.f+.5f))*5000;}
 return kBtHpVal[n-1];}
static int bt_curve_exempt(int c){extern int Port_CharaKeepsHealth(int);return c==277||c==652||c==301||Port_CharaKeepsHealth(c);}
int Port_RosterCurveHealth(int chara,int costume,int native){int curve,lo,hi;
 if(bt_curve_exempt(chara)||native<=0)return native;curve=bt_curve_health(Port_CharaPowerValue(chara,costume));if(curve<=0)return native;
 lo=curve-curve*15/100;hi=curve+curve*15/100;lo=lo/1000*1000;hi=hi/1000*1000;
 {int r=native<lo?lo:native>hi?hi:native,mn=native/100*60,mx=native/100*140; /* Round 52: within +-40% of the authored value */
  if(r<mn)r=(mn+999)/1000*1000;if(r>mx)r=mx/1000*1000;return r;}}
int Port_BattleScaleHealth(int chara,int costume,int native){int mode;
 /* Round 71 (log: fight 465870 loaded native 80000/70000 HP when sBtRoundPreset stayed stale at 3):
    refresh preset on character load before computing battle health so every fight honors power_scale_preset. */
 if(!Port_StoryActive()&&!Port_ScenarioActive()&&!Port_NetActive()&&!BattleReplay_IsActive())sBtRoundPreset=Port_Setting("power_scale_preset",3);
 mode=Port_BattleScaleMode();
 if(mode==2){int fixed=Port_RosterCurveHealth(chara,costume,native);static int said[2048];
  if(fixed!=native&&chara>=0&&chara<2048&&said[chara]!=fixed){said[chara]=fixed;{extern void Port_RosterHealthLog(int,int,int,int);Port_RosterHealthLog(chara,costume,native,fixed);}}
  native=fixed;}
 /* Round 66 (log: Sidra / Helles 12:26 and Helles / Kus 11:33 with 1 150 000 each, 5.6 x the roster median 204 000):
    an absolute ceiling of 2.5 x the median, offline only; a god still has 2-10 x the health of a mid fighter. */
 if(native>0&&!Port_NetActive()&&!BattleReplay_IsActive()&&Port_Setting("hp_ceiling",1)){int capd=ai_hp_cap(native,Port_Setting("hp_ceiling_median",204000),0);
  if(capd<native){static int saidC[2048];if(chara>=0&&chara<2048&&saidC[chara]!=capd){saidC[chara]=capd;{extern void Port_RosterHealthLog(int,int,int,int);Port_RosterHealthLog(chara,costume,native,capd);}}native=capd;}}
 if(mode==-1)return 60000;
 if(mode==3)return chara==301&&!Port_StoryActive()?30000:native;
 if(mode==2){float strength=bt_story_strength(PS_Strength(Port_CharaPowerValue(chara,costume),mode)),hp;
 /* Round 71: lower mode-2 HP floor from 60000 to 40000 to match kBtHpVal[0] across the low-power roster. */
 hp=(float)(native>40000?native:40000)*(strength>1.f?strength:1.f);
 return hp>=2147483648.f?2147483647:(int)hp;
 }
 if(mode==1)return (int)(60000.f*PS_Strength(Port_CharaPowerValue(chara,costume),mode));
 return 60000;
}
int Port_BattleScaleDamageCap(int amount,int maximum){int mode=Port_BattleScaleMode(),cap;if(mode==3||amount<=0||maximum<=0)return amount;cap=maximum/(mode==2?4:mode==1?8:4);return amount>cap?cap:amount;}
