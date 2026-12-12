/* Juan: Frieza/Cell/Buu retain attained forms in combat. Saiyans keep manual return. */
extern int Port_CpuFormTier(int,int*,int*);
extern long long Port_CharaPowerValue(int,int);
static int Port_IrreversibleFormDrop(BtlActJChr*c,int target){
 BtlActJMember*m=BtlMember_GetActive(c);int family,tier,otherFamily,otherTier,costume;
 long long currentPower,targetPower;
 Port_CpuFormTier(m->chara,&family,&tier);
 if(family!=41&&family!=42&&family!=43&&family!=291)return 0;
 if(target<0||target==255||target==m->chara)return 0;
 Port_CpuFormTier(target,&otherFamily,&otherTier);
 if(otherFamily==family&&otherTier>=0&&otherTier<tier)return 1;
 costume=Port_Beta8TransformCostume(m->chara,m->costume,target);
 currentPower=Port_CharaPowerValue(m->chara,m->costume);targetPower=Port_CharaPowerValue(target,costume);
 return currentPower>0&&targetPower>0&&targetPower<currentPower;
}
