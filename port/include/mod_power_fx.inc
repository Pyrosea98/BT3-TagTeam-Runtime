/* Round 198: the aura and the shake of a charge grow with the fighter's power (Pyrosea98, nightly of 31-12-2026,
   mega_power_fx.inc). Only what is seen. The forms that had a bigger aura of their own keep it when it is the bigger.
   Setting power_aura_fx. */
extern long long Port_CharaPowerValue(int,int);
extern int BtlCharApi_GetCostume(int),BtlCharApi_GetChara(int),Port_NetActive(void),BattleReplay_IsActive(void),Port_Setting(const char*,int);
static int FxPowerBand(long long p){
 if(p>=1000000000000000000LL)return 5;
 if(p>=100000000000000000LL)return 4;
 if(p>=1000000000000000LL)return 3;
 if(p>=100000000000000LL)return 2;
 return p>=10000000000000LL;
}
static int FxActive(int obj,int c){ /* looked up once per body and costume: the power table is long */
 static int who[32],cos[32],band[32];int k;
 if(obj<0||c<0||Port_NetActive()||BattleReplay_IsActive()||!Port_Setting("power_aura_fx",1))return 0;
 k=BtlCharApi_GetCostume(obj);
 if(obj>=32)return FxPowerBand(Port_CharaPowerValue(c,k));
 if(who[obj]!=c+1||cos[obj]!=k){who[obj]=c+1;cos[obj]=k;band[obj]=FxPowerBand(Port_CharaPowerValue(c,k));}
 return band[obj];
}
