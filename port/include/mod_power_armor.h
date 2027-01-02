/* Local power-gap reaction:
   1 = 2.5x (light physical armor), 2 = 5x (all physical armor),
   3 = 15x (physical + grab/clash armor), 4 = 40x (all-contact armor). */
#ifndef MOD_POWER_ARMOR_H
#define MOD_POWER_ARMOR_H
static int PA_Physical(int kind,int action,int reaction){
 if(kind<0||action<0||action>=0xEC)return 0;
 /* Grabs, throws, Ki-charge bursts and technique/script-only records are not fists. */
 if(kind==0x55||kind==0x56||kind==0x57||kind==0x66)return 0;
 if(reaction==1||reaction==9||reaction==0xE||reaction==0x1D||reaction==0x1E||reaction==0x22||reaction==0x29)return 0;
 return kind<=0x54||(kind>=0x59&&kind<=0x5E)||(kind>=0x67&&kind<=0x6B)||(kind>=0x7E&&kind<=0x86);
}
static int PA_Outclassed(long long attacker,long long defender){
 /* Division avoids overflow even for MAX / imported high-power identities. */
 return attacker>0&&defender>0&&attacker<=defender/5;
}
static int PA_Tier(long long attacker,long long defender){
 if(attacker<=0||defender<=0)return 0;
 if(attacker<=defender/40)return 4;
 if(attacker<=defender/15)return 3;
 if(PA_Outclassed(attacker,defender))return 2;
 if((attacker<=defender/5*2+(defender%5)*2/5))return 1;
 return 0;
}
/* Sliders share these bounds in the menu and the round snapshot. */
enum { PA_ZERO_DEFAULT = 70, PA_PHYSICAL_DEFAULT = 80 };
static inline int PA_ValidThresholds(int zero, int physical) {
    return zero >= 1 && zero < physical && physical <= 100;
}
static inline int PA_BelowPercent(long long attacker, long long defender, int percent) {
    /* ceil(defender * percent / 100), without overflowing the power type. */
    long long limit = (defender / 100) * percent + ((defender % 100) * percent + 99) / 100;
    return attacker < limit;
}
static inline int PA_PercentTier(long long attacker, long long defender, int zero, int physical) {
    if (attacker <= 0 || defender <= 0)
        return 0;
    if (PA_BelowPercent(attacker, defender, zero))
        return 2;
    return PA_BelowPercent(attacker, defender, physical);
}
#endif
