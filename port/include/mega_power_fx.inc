
extern long long Port_CharaPowerValue(int,int);
extern int BtlCharApi_GetCostume(int),Port_NetActive(void),BattleReplay_IsActive(void);
static int FxPowerBand(long long p){
 if(p>=1000000000000000000LL)return 5;
 if(p>=100000000000000000LL)return 4;
 if(p>=1000000000000000LL)return 3;
 if(p>=100000000000000LL)return 2;
 return p>=10000000000000LL;
}
static int FxActive(int obj,int c){
 if(obj<0||c<0||Port_NetActive()||BattleReplay_IsActive())return 0;
 return FxPowerBand(Port_CharaPowerValue(c,BtlCharApi_GetCostume(obj)));
}

static int FxShakeBand(int obj,int c){
 int t=Port_Beta8EffectTier(c),b=FxActive(obj,c);
 int floor=t==2?5:t==1?2:0;
 return b>floor?b:floor;
}
static float FxShake(int b,int burst){
 static const float sustained[6]={1.5f,1.5f,2.f,2.5f,3.f,3.5f};
 static const float instant[6]={0.f,1.f,1.5f,2.f,2.5f,3.f};
 return burst?instant[b]:sustained[b];
}
static float FxAura(int obj,int c){
 static const float scale[6]={1.f,1.10f,1.20f,1.35f,1.45f,1.50f};
 float special=Port_Beta8AuraMultiplier(c),general=scale[FxActive(obj,c)];
 return special>general?special:general;
}

