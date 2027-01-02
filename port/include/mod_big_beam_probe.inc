#ifndef MOD_BIG_BEAM_PROBE_INC
#define MOD_BIG_BEAM_PROBE_INC
/* Prepared-state private test only. Stock/ki are seeded; character power
 * labels and normal combat tables are never changed by this fixture. */
#include <stdlib.h>
static int sBeamProbe,sBeamProbeSlot,sBeamProbeFrame,sBeamProbeFired;
void Port_BigBeamFixtureSetup(int defender,int attacker,int slot){
    extern int Port_BeamFixtureMode(void);
    const char *outfit=getenv("BT3_COSTUME");
    int costume=outfit?atoi(outfit):0;
    if(defender<0||defender>2047||attacker<0||attacker>2047||slot<2||slot>4)return; /* mod roster ids extend to 2048 */
    if(costume<0||costume>7)return;
    Battle_ClearWork();BattleSetup_SetRule(0,Port_BeamFixtureMode(),8,0,7,1,0);
    BattleSetup_SetSide(0,1,0,1,1,1,0,NULL);
    BattleSetup_SetSide(1,1,1,1,1,1,0,NULL);
    BattleSetup_SetMember(0,0,defender,costume,0,-1,100.f,NULL);
    BattleSetup_SetMember(1,0,attacker,0,0,-1,100.f,NULL);
    BattleSetup_Finish();sBeamProbe=1;sBeamProbeSlot=slot;sBeamProbeFrame=0;sBeamProbeFired=0;
}
static void big_beam_fixture_tick(void){
    extern int BtlSeq_GetState(void),Port_PowerArmorTier(int,int);
    extern s32 BtlCtrl_UseTechnique(s32,s32),BtlAct_GetTechniqueAction(void*,s32);
    extern void BtlAct_Request(void*,s32),Port_Dbg3(const char*,int,int,int,int);
    extern unsigned int gGsFrame;
    extern int Port_BeamFixtureSlot(void),Port_BeamFixtureStock(void);
    BtlMemberChr *by,*def;BtlMemberGauge *a,*d;int f,action;
    {int slot=Port_BeamFixtureSlot();static int lastState=-1;
     if(!slot)return;
     if(!sBeamProbe){sBeamProbe=1;sBeamProbeSlot=slot;sBeamProbeFrame=0;sBeamProbeFired=0;}
     if(BtlSeq_GetState()!=lastState){lastState=BtlSeq_GetState();Port_Dbg3("beam fixture gate active/state/renderFrame/slot",sBeamProbe,lastState,gGsFrame,slot);}
     if(BtlSeq_GetState()!=3)return;}
    by=BtlChar_Get(1);def=BtlChar_Get(0);if(!by||!def)return;
    a=BtlMember_GetActiveGauge(by);d=BtlMember_GetActiveGauge(def);if(!a||!d)return;
    if(sBeamProbeFrame++==0){
        a->blast=300000;d->blast=Port_BeamFixtureStock();a->ki=a->kiMax;d->ki=d->kiMax;
        Port_Dbg3("beam fixture defender/attacker/tier/renderFrame",BtlMember_GetActive(def)->chara,BtlMember_GetActive(by)->chara,Port_PowerArmorTier(1,0),gGsFrame);
    }
    if(sBeamProbeFrame==180&&!sBeamProbeFired){
        a->ki=a->kiMax;
        if(sBeamProbeSlot==4)a->maxPower=30000;
        if(!BtlCtrl_UseTechnique(1,sBeamProbeSlot)){Port_Dbg3("beam fixture technique rejected",sBeamProbeSlot,gGsFrame,0,0);sBeamProbeFired=-1;return;}
        BtlChar_ClearFlag(by,0xFA);BtlChar_ClearFlag(by,0xFB);
        for(f=0x120;f<=0x124;f++)BtlChar_ClearFlag(by,f);
        BtlChar_ClearFlag(by,0x11E);
        action=BtlAct_GetTechniqueAction(by,sBeamProbeSlot);BtlAct_Request(by,action);sBeamProbeFired=1;
        Port_Dbg3("beam fixture fired renderFrame/slot/action/defenderStocks",gGsFrame,sBeamProbeSlot,action,d->blast);
    }
    if(sBeamProbeFrame==220||sBeamProbeFrame==260||sBeamProbeFrame==320)
        Port_Dbg3("beam fixture after frame/stocks/defenderHealth/attackerHealth",gGsFrame,d->blast,d->health,a->health);
    {static int lastA=-1,lastD=-1;
     if(sBeamProbeFired&&sBeamProbeFrame<500&&(lastA!=a->health||lastD!=d->health)){
       lastA=a->health;lastD=d->health;
       Port_Dbg3("beam fixture health change frame/defender/attacker/stock",gGsFrame,d->health,a->health,d->blast);
     }}
}
#endif
