# 1 "/tmp/mega-install13/src/battle/btl_ai_cond.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2





extern s32 gPortTarget[];





# 1 "include/battle/btl_ai_int.h" 1






# 1 "include/battle/btl_ai.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_ai.h" 2
# 16 "include/battle/btl_ai.h"
typedef struct BtlAiVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) BtlAiVec;



typedef struct BtlAiMovePoint {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} BtlAiMovePoint;


typedef struct BtlAiSeqEntry {
               u32 id;

               s8 arg;
               u8 pad05[3];
} BtlAiSeqEntry;


typedef struct BtlAiSeq {
               s32 flags;

               s32 depth;

               s32 phase;
               s32 stepCount;
               s32 step;

               BtlAiSeqEntry stack[8];
               s32 timer;
               s32 unk58;
               s32 unk5C[3];
               s32 ruleSet;
               s32 unk6C[2];
               f32 dirX;
               f32 dirZ;
               s32 unk7C;
               s32 unk80;
               s32 roll;
               s32 threshold;
               s32 unk8C[3];
} BtlAiSeq;







typedef struct BtlAiMovePath {
                BtlAiMovePoint pts[16];
                s32 count;
} BtlAiMovePath;


typedef struct BtlAiMoveWork {
                f32 dist[5];


                u8 unk014[0x0C];
                BtlAiMovePath path;
                u8 unk124[0x0C];
                s32 pathTimer;
                s32 type;
                u8 unk138[0x08];
                BtlAiVec target;
                f32 remain;
                s32 mode;
                s32 dir;
                s32 flags;
                u8 unk160[0x14];
                s32 stuckTimer;
                u8 unk178[0x30];
} BtlAiMoveWork;



typedef struct BtlAiOutput {
               u32 buttons;
               f32 stickX;
               f32 stickY;
               s32 toggle[14];
               s32 toggle44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
               s32 timer;
} BtlAiOutput;


typedef struct BtlAiStatus {
               u64 flags;
               s32 unk8;
               s32 oppClass;
               s32 oppAction;
               s32 react;
               s32 timer18;
               s32 timer1C;
               s32 timer20;
               s32 unk24;
} BtlAiStatus;


typedef struct BtlAiPlan {
               s32 unk0;
               s32 unk4;
               s32 unk8;
               s32 cond;
               s32 condNo;
               struct {
        s32 roll;
        s32 unk4;
    } rolls[8];
               s32 unk54;
               s8 rate[14];
               u8 unk66[0x3E];
               s32 cooldown;
               u8 ruleNo;
               u8 unkA9;
               u8 unkAA;
               u8 unkAB;
               u8 scratch[0x188];
                u8 unk234[4];
} BtlAiPlan;


typedef struct BtlAiWork {
                s32 objId;
                s32 type;
                s32 level;
                s32 unkC;
                s32 unk10[2];
                u8 * __ptr32 __uptr param;
                s32 unk1C[2];
                s32 flags;
                BtlAiSeq seq;
                BtlAiMoveWork move;
                BtlAiOutput out;
                BtlAiStatus status;
                BtlAiPlan plan;
} BtlAiWork;


typedef struct BtlAiActTable {
                u8 unk0[0x288];
                u16 seqFlags[0x80];
                s8 actClass[1];
} BtlAiActTable;


typedef struct BtlAiData {
               s32 size[0x29];
               BtlAiActTable * __ptr32 __uptr act;
               void * __ptr32 __uptr rules[8];
               u8 * __ptr32 __uptr profile[32];

} BtlAiData;


typedef struct BtlAi {
                BtlAiData * __ptr32 __uptr data;
                f32 dist;
                f32 radiusSum;
                s32 sight;






                BtlAiWork work[16];
                s32 frame;
                s32 flags;
                s32 unkA58[2];
} BtlAi;





typedef s32 (* __ptr32 __uptr BtlAiCondFunc)(BtlAiWork *ai, u8 arg);

typedef void (* __ptr32 __uptr BtlAiStateFunc)(BtlAiWork *ai);

typedef s32 (* __ptr32 __uptr BtlAiStepFunc)(BtlAiWork *ai);

void BtlAi_RunSeq(BtlAiWork *ai);
void BtlAi_SendInput(BtlAiWork *ai);
s32 BtlAi_ScaleByLevel(s32 level, s32 lo, s32 hi);
void BtlAi_NoteOpponent(BtlAiWork *ai, s32 react);
s32 BtlAi_GetPairRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge);
s32 BtlAi_GetQuadRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge);
# 8 "include/battle/btl_ai_int.h" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 9 "include/battle/btl_ai_int.h" 2

extern BtlAi * __ptr32 __uptr gBtlAi;
extern BtlAiStateFunc gBtlAiStateFuncs[4];
extern s32 D_002EDA70[];


typedef struct BtlAiChrMoves {
               u8 unk0[0x10];
               s16 unk10[0x47];
               s8 unk9E[2];
} BtlAiChrMoves;


typedef struct BtlAiChrSkills {
                u8 unk0[0x13E];
                s8 unk13E[0x27];
                s8 unk165[0x37];
                s32 cost[1];
} BtlAiChrSkills;


typedef struct BtlAiActBody {
                u8 unk0[0x380];
                u8 actClass[1];
} BtlAiActBody;

extern s32 BtlSeq_GetState(void);
extern s32 BtlChar_IsStage4Or27(void);
extern void BtlCharApi_SetInjectedInput(s32 objId, u32 buttons, f32 stickX, f32 stickY);
extern s32 BtlCharApi_GetUnk974(s32 objId);
extern s32 BtlAiStep_ReachClass(BtlAiWork *ai);
extern s32 BtlAiStep_NotHit(BtlAiWork *ai);
extern void BtlAiPad_Clear(BtlAiOutput *out, s32 keep);
extern void BtlAiPad_EndFrame(BtlAiOutput *out);
extern void BtlAiMove_Dispatch(BtlAiWork *ai);
extern void BtlAiCombo_Dispatch(BtlAiWork *ai);
extern void BtlAiFollow_Dispatch(BtlAiWork *ai);
extern void BtlAiAct36_Dispatch(BtlAiWork *ai);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern s32 BtlCharApi_FindIncomingBlast(s32 objId, s32 arg);
extern void BtlCharApi_MarkIncomingBlast(s32 objId);
extern BtlAiChrSkills *BtlCharApi_GetSkillTable(s32 objId);
extern BtlAiChrMoves *BtlCharApi_GetMoveTable(s32 objId);
extern s32 BtlCharApi_HasBlastLimit(s32 objId);
extern s32 BtlCharApi_GetHp(s32 objId);
extern s32 BtlCharApi_GetMaxPower(s32 objId);
extern s32 BtlCharApi_GetParamUnk14(s32 objId);
extern s32 BtlCharApi_GetParamFlags(s32 objId);
extern s32 BtlCharApi_GetOppSkillKind(s32 objId);
extern s32 BtlCharApi_IsOppSkillFlag4(s32 objId);
extern s32 BtlCharApi_TestOppSkillFlags(s32 objId);
extern s32 BtlCharApi_GetClashCountB(s32 objId);
extern s32 BtlCharApi_GetClashCountA(s32 objId);
extern s32 BtlCharApi_IsMoveSlotActive(s32 objId, u32 slot);
extern s32 BtlCharApi_GetStunTimer(s32 objId);
extern s32 BtlCharApi_GetPromptButtons(s32 objId);
extern s32 BtlCharApi_GetUnk1290(s32 objId);
extern f32 BtlCharApi_GetUnkE44B(s32 objId);
extern s32 BtlCharApi_TestPoseBit80(s32 objId, s32 arg);
extern s32 BtlCharApi_TestFlagBE(s32 objId);
extern s32 BtlCharApi_GetParamByte8F(s32 objId, s32 arg);
extern s32 BtlSide_GetKi(s32 objId);
extern s32 BtlSide_GetBlast(s32 objId);
extern s32 BtlSide_IsPoweredUp(s32 objId);

s32 BtlAiCond_GuardRoll(BtlAiWork *ai);
void BtlAi_ScaleByGauge(BtlAiWork *ai, s32 *lo, s32 *hi);
f32 BtlAi_GetLowGaugeFactor(BtlAiWork *ai);
# 14 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2
# 1 "include/battle/btl_ai_think.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_ai_think.h" 2
# 16 "include/battle/btl_ai_think.h"
typedef struct AiThVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) AiThVec;


typedef struct AiThSeqEntry {
               u32 id;
               s8 kind;
} AiThSeqEntry;


typedef struct AiThSeq {
               s32 flags;
               s32 depth;
               s32 phase;
               s32 stepCount;
               s32 step;
               AiThSeqEntry stack[8];
               s32 timer;
               s32 unk58;
               s32 unk5C[3];
               s32 ruleSet;
               s32 firedSet;
               s32 unk70;
               f32 dirX;
               f32 dirZ;
               s32 unk7C;
               s32 firedRule;
               s32 roll;
               s32 threshold;
               s32 firedGroup;
               s32 unk90[2];
} AiThSeq;


typedef struct AiThRange {
               f32 dist[5];
               u8 unk14[0x194];
} AiThRange;


typedef struct AiThStatus {
               u64 flags;
               s32 unk8;
               s32 oppClass;
               s32 oppAction;
               s32 react;
               s32 timer18;
               s32 timer1C;
               s32 timer20;
               s32 unk24;
} AiThStatus;


typedef struct AiThRoll {
               s32 roll;
               s32 acc;
} AiThRoll;


typedef struct AiThPlan {
               s32 cls;
               s32 next;
               s32 slot;
               s32 cond;
               s32 condNo;
               AiThRoll rolls[8];
               s32 sub;
               s8 rate[14];
               u8 pad66[3];
               s8 total[4][14];


               u8 padA1[3];
               s32 cooldown;
               u8 ruleNo;
               u8 unkA9;
               u8 unkAA;
               u8 range;
               s32 clsCount[14];
               s32 nextCount[14][6];
                s32 unk234;
} AiThPlan;


typedef struct AiThWork {
                s32 objId;
                s32 type;
                s32 level;
                s32 kit;
                s32 costMin;
                s32 costMax;
                void * __ptr32 __uptr param;
                s32 unk1C[2];
                s32 own;
                AiThSeq seq;
                AiThRange range;
                u8 out[0x58];
                AiThStatus status;
                AiThPlan plan;
} AiThWork;
# 128 "include/battle/btl_ai_think.h"
typedef struct AiThRule {
               s16 group;
               u8 pad02[2];
               u8 cond[8];
               u8 arg[8];
               u8 kind;
               u8 pad15[3];
               u8 param;
               u8 pad19[3];
} AiThRule;





typedef struct AiThRuleList {
               s16 count;
               u8 pad02[2];
               AiThRule * __ptr32 __uptr rules;
} AiThRuleList;


typedef struct AiThActTable {
                s32 unk0;
                void * __ptr32 __uptr unk4;
                u8 unk8[0x280];
                u16 seqFlags[0x80];
                s8 actClass[0x400];
                u8 unk788[1];
} AiThActTable;


typedef struct AiThActBody {
                u8 unk0[0x380];
                u8 actClass[1];
} AiThActBody;





typedef struct AiThRates {
                s8 basic[14][8];
                s8 tblA[14][8];
                s8 tblB[14][8];
                u8 act[36];
                s8 tblC[14][4];
                s8 tblD[20][8];
                s8 tblE[14][4];
                s8 tblF[4][8];
                u8 misc[0x1C];
} AiThRates;

typedef struct AiThProfile {
                s32 unk0;
                AiThRates lo;
                AiThRates hi;
} AiThProfile;


typedef struct AiThData {
               s32 size[41];
               AiThActTable * __ptr32 __uptr act;
               AiThRuleList * __ptr32 __uptr rules[8];
               u8 * __ptr32 __uptr profile[32];
} AiThData;
# 203 "include/battle/btl_ai_think.h"
typedef struct AiThMgr {
                AiThData * __ptr32 __uptr data;
                f32 distance;
                f32 radiusSum;
                s32 sight;
                AiThWork work[16];
                s32 frame;
                s32 own;
                s32 unkA58[2];
} AiThMgr;


typedef struct AiThChrMoves {
               u8 unk0[0x10];
               s16 id[2];
               u8 unk14[0x80];
               s8 stock[2];
               u8 unk96[8];
               s8 kind[2];
} AiThChrMoves;


typedef struct AiThChrSkills {
                u32 state[3];
                u32 flags[3];
                s16 unk18[3];
                s16 power[3];
                u8 unk24[0x6F];
                s8 rank[3];
                u8 unk96[0xCF];
                s8 kind[3];
                u8 unk168[0x34];
                s32 cost[3];
} AiThChrSkills;


typedef struct AiThObj {
                u8 unk0[0x934];
                void * __ptr32 __uptr param;
} AiThObj;


typedef s32 (* __ptr32 __uptr AiThCondFunc)(AiThWork *ai, u8 arg);

s32 AiThink_GetSubRate(AiThWork *ai, s32 col, s8 *lo, s8 *hi);
s32 AiThink_GetSubRate4(AiThWork *ai, s32 col, s8 *lo, s8 *hi);
s32 AiThink_FindBasicColumn(s32 cls, s32 code);
s32 AiThink_TestBasic(AiThWork *ai);
s32 AiThink_FindWeightColumn(AiThPlan *plan);
s32 AiThink_TestWeighted(AiThWork *ai, s32 byGauge);
s32 AiThink_TestRate(AiThWork *ai, s32 cond);
s32 AiThink_GetGroupClass(s32 group);
s32 AiThink_HasMoveKind(AiThWork *ai, s32 kind);
s32 AiThink_HasSkillKind(AiThWork *ai, s32 kind);
s32 AiThink_HasAbility(AiThWork *ai, s32 mask);
s32 AiThink_IsCodeUsable(AiThWork *ai, s32 code);
s32 AiThink_SumPairRates(AiThWork *ai, u32 cls, s8 *lo, s8 *hi, u8 *codes);
s32 AiThink_SumQuadRates(AiThWork *ai, u32 cls, s8 *lo, s8 *hi, u8 *codes);
s32 AiThink_SumSubRates(AiThWork *ai, s32 sub);
void AiThink_BuildTotals(AiThWork *ai);
s32 AiThink_GetRollRange(AiThWork *ai, s32 tbl);
s32 AiThink_GetCond38Range(AiThWork *ai);
s32 AiThink_RollGroupGate(AiThWork *ai);
void AiThink_EvalRules(AiThWork *ai, AiThRuleList *list);
s32 AiThink_GetBlastStep(AiThWork *ai);
void AiThink_TickCooldown(AiThWork *ai);
void AiThink_Think(AiThWork *ai);
void AiThink_BindData(s32 owned);
void AiThink_ReadKit(AiThWork *ai);
void AiThink_ResetSide(s32 side, s32 owned);
# 15 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 16 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 17 "/tmp/mega-install13/src/battle/btl_ai_cond.c" 2
# 30 "/tmp/mega-install13/src/battle/btl_ai_cond.c"
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;
                                                                 ;




void BtlAi_NoteOpponent(BtlAiWork *ai, s32 react) {
    BtlAiActTable * __ptr32 __uptr act = gBtlAi->data->act;
    s32 action = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    BtlAiStatus * __ptr32 __uptr st = &ai->status;
    s32 cls = act->actClass[action];

    st->oppAction = action;
    st->oppClass = cls;
    st->react |= react;
}


s32 BtlAiCond_False(BtlAiWork *ai, u8 arg) {
    return 0;
}


s32 BtlAiCond_True(BtlAiWork *ai, u8 arg) {
    return 1;
}


s32 BtlAiCond_Percent(BtlAiWork *ai, u8 arg) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 roll = Rand_Range(100);

    seq->roll = roll;
    seq->threshold = arg;
    return roll < arg;
}


s32 BtlAiCond_Idle(BtlAiWork *ai, u8 arg) {
    return ai->seq.depth == 0;
}


s32 BtlAiCond_LevelAtLeast(BtlAiWork *ai, u8 arg) {
    if (ai->level < arg) {
        return 0;
    }
    return 1;
}


s32 BtlAiCond_LevelBelow(BtlAiWork *ai, u8 arg) {
    return ai->level < arg;
}


s32 BtlAiCond_Status4(BtlAiWork *ai, u8 arg) {
    return ((s32)(ai->status.flags >> 4) & 1) == arg;
}


s32 BtlAiCond_GaugeAPercent(BtlAiWork *ai, u8 arg) {
    if ((f32)BtlSide_GetKi(ai->objId) / 0xc35000p-7f * 0xc80000p-17f >= (f32)arg) {
        return 1;
    }
    return 0;
}


s32 BtlAiCond_GaugeBStock(BtlAiWork *ai, u8 arg) {
    if (BtlSide_GetBlast(ai->objId) / 100000 < arg) {
        return 0;
    }
    return 1;
}




static inline s32 BtlAiCond_TestFlag6(BtlAiWork *ai, u8 arg) {
    return BtlSide_IsPoweredUp(ai->objId) == arg;
}


s32 BtlAiCond_Flag6(BtlAiWork *ai, u8 arg) {
    return BtlAiCond_TestFlag6(ai, arg);
}


s32 BtlAiCond_Status6(BtlAiWork *ai, u8 arg) {
    return ((s32)(ai->status.flags >> 6) & 1) == arg;
}


s32 BtlAiCond_Unk11(BtlAiWork *ai, u8 arg) {
    s32 r;

    if (BtlChar_IsStage4Or27() == 0) {
        r = 0;
    } else {
        r = BtlCharApi_TestPoseBit80(ai->objId, 1) == 0;
    }
    return r == arg;
}


s32 BtlAiCond_Unk12(BtlAiWork *ai, u8 arg) {
    return BtlCharApi_TestOppSkillFlags(ai->objId) == arg;
}


s32 BtlAiCond_Plan8Is2(BtlAiWork *ai, u8 arg) {
    return (ai->plan.unk8 == 2) == arg;
}


s32 BtlAiCond_WorkBit0(BtlAiWork *ai, u8 arg) {
    return (ai->unkC & 1) == arg;
}

s32 BtlAiCond_WorkBit1(BtlAiWork *ai, u8 arg) {
    return ((ai->unkC >> 1) & 1) == arg;
}

s32 BtlAiCond_WorkBit2(BtlAiWork *ai, u8 arg) {
    return ((ai->unkC >> 2) & 1) == arg;
}


s32 BtlAiCond_SetPlan54(BtlAiWork *ai, u8 arg) {
    ai->plan.unk54 = arg;
    return 1;
}


s32 BtlAiCond_SeqFlag2(BtlAiWork *ai, u8 arg) {
    BtlAi * __ptr32 __uptr mgr = gBtlAi;
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    BtlAiActTable * __ptr32 __uptr act = mgr->data->act;

    if (seq->depth == 0) {
        return 0;
    }
    return ((act->seqFlags[(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC)).id] >> 2) & 1) == arg;
}


s32 BtlAiCond_LevelBelowDummy(BtlAiWork *ai, u8 arg) {
    return (ai->level < -1) == arg;
}


s32 BtlAiCond_GuardRoll(BtlAiWork *ai) {
    BtlAiStatus * __ptr32 __uptr st = &ai->status;
    s8 cls = gBtlAi->data->act->actClass[BtlCharApi_GetUnk974((gPortTarget[ai->objId]))];
    s32 roll = Rand_Range(100);
    s32 failRate;

    if (!((u32)(cls - 1) < 7) && cls != 0x16 && cls != 0x17) {
        return 0;
    }
    if (st->flags & 0x1000000) {
        return 0;
    }
    failRate = (ai->level >= 29) ? 5 : ((ai->level >= 21) ? 12 : 25);
    if (roll < failRate) {
        return 0;
    }
    st->react &= ~0x10000;
    return 1;
}


s32 BtlAiCond_React(BtlAiWork *ai, u8 arg) {
    s32 guard[5] = { 20, 40, 60, 80, 95 };
    s32 evade[5] = { 10, 20, 30, 40, 50 };
    s32 blastA[5] = { 0, 4, 8, 12, 15 };
    s32 blastB[5] = { 0, 3, 5, 8, 10 };
    s32 blastC[5] = { 0, 2, 3, 4, 5 };
    s32 step = ((ai)->level < 0 ? 0 : (ai)->level / 6);
    s32 roll = Rand_Range(100);
    s32 action = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    s32 chance;

    switch (arg) {
    case 0:
        BtlAi_NoteOpponent(ai, 0x10000);
        if (BtlCharApi_GetPromptButtons(ai->objId) & 4) {
            return BtlAiCond_GuardRoll(ai);
        }
    case 1:
        chance = ((ai)->level < 0 ? 0 : (guard)[(ai)->level / 6]);
        break;
    case 2:
        BtlAi_NoteOpponent(ai, 0x80000);
        chance = ((ai)->level < 0 ? 0 : (evade)[(ai)->level / 6]);
        break;
    case 3:
        BtlAi_NoteOpponent(ai, 0x100000);
        if (action == 0x37 || action == 0x3C) {
            chance = ((ai)->level < 0 ? 0 : (blastA)[(ai)->level / 6]);
        } else if (action == 0x38 || action == 0x3D) {
            chance = ((ai)->level < 0 ? 0 : (blastB)[(ai)->level / 6]);
        } else if (action == 0x39 || action == 0x3E) {
            chance = ((ai)->level < 0 ? 0 : (blastC)[(ai)->level / 6]);
        } else {
            BtlAi_NoteOpponent(ai, 0x10);
            return 0;
        }
        break;
    default:
        return 0;
    }
    return roll < chance;
}


s32 BtlAiCond_SeqReady(BtlAiWork *ai, u8 arg) {
    return (BtlSeq_GetState() == 2) == arg;
}


s32 BtlAiCond_Stage4Or27(BtlAiWork *ai, u8 arg) {
    return BtlChar_IsStage4Or27() == arg;
}


s32 BtlAiCond_React40000(BtlAiWork *ai, u8 arg) {
    s32 tbl[5] = { 40, 55, 70, 85, 95 };
    s32 chance = ((ai)->level < 0 ? 0 : (tbl)[(ai)->level / 6]);
    s32 roll = Rand_Range(100);

    if (ai->status.react & 0x40000) {
        return 0;
    }
    BtlAi_NoteOpponent(ai, 0x40000);
    return roll < chance;
}


s32 BtlAiCond_Unk24(BtlAiWork *ai, u8 arg) {
    return BtlCharApi_HasBlastLimit(ai->objId) == arg;
}


s32 BtlAiCond_Rate0(BtlAiWork *ai, u8 arg) {
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[0], hi[0]);
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;

    seq->roll = roll;
    seq->threshold = chance;
    if (ai->status.react & 2) {
        BtlAi_NoteOpponent(ai, 0x20);
    }
    return roll < chance;
}


s32 BtlAiCond_Rate5(BtlAiWork *ai, u8 arg) {
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[5], hi[5]);
    s32 a = BtlCharApi_GetParamUnk14(ai->objId);
    s32 b = BtlCharApi_GetParamFlags(ai->objId);

    if (!(a & 0x20) && !(b & 2)) {
        return 0;
    }
    return roll < chance;
}


s32 BtlAiCond_Unk27(BtlAiWork *ai, u8 arg) {
    if (BtlCharApi_FindIncomingBlast(ai->objId, 1) == 2 && arg == 1) {
        return 1;
    }
    return 0;
}


s32 BtlAiCond_Rate6(BtlAiWork *ai, u8 arg) {
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[6], hi[6]);

    BtlAi_NoteOpponent(ai, 0x80);
    return roll < chance;
}


s32 BtlAiCond_Rate1(BtlAiWork *ai, u8 arg) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[1], hi[1]);

    if (BtlCharApi_GetOppSkillKind(ai->objId) == -1) {
        BtlAi_NoteOpponent(ai, 0x40);
    }
    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 BtlAiCond_Rate4(BtlAiWork *ai, u8 arg) {
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[4], hi[4]);

    BtlAi_NoteOpponent(ai, 0x100);
    return roll < chance;
}


s32 BtlAiCond_TypeRateByOppAction(BtlAiWork *ai, u8 arg) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 action = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    u8 * __ptr32 __uptr prof = gBtlAi->data->profile[ai->type];
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )prof + 0x2A8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )prof + 0x568;
    s32 idx = action < 0x3C ? action - 0x37 : action - 0x3C;
    s32 roll = Rand_Range(100);
    s32 chance;

    if ((u32)idx >= 4) {
        return 0;
    }
    chance = BtlAi_ScaleByLevel((ai)->level, lo[idx], hi[idx]);
    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 BtlAiCond_Rate2(BtlAiWork *ai, u8 arg) {
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[2], hi[2]);
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    BtlAiStatus * __ptr32 __uptr st;

    seq->roll = roll;
    seq->threshold = chance;
    st = &ai->status;
    st->react |= 0x400;
    return roll < chance;
}


s32 BtlAiCond_Rate8(BtlAiWork *ai, u8 arg) {
    BtlAiStatus * __ptr32 __uptr st = &ai->status;
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s8 * __ptr32 __uptr lo = (s8 * __ptr32 __uptr )ai->param + 8;
    s8 * __ptr32 __uptr hi = (s8 * __ptr32 __uptr )ai->param + 0x100;
    s32 roll = Rand_Range(100);
    s32 chance = BtlAi_ScaleByLevel((ai)->level, lo[8], hi[8]);
    s32 force = BtlCharApi_GetUnk1290(ai->objId);

    if (arg == 0) {
        st->timer18 = 90;
    } else if (arg == 1) {
        st->timer1C = 90;
        chance += 20;
    }
    seq->roll = roll;
    seq->threshold = chance;
    if (roll < chance || force) {
        return 1;
    }
    return 0;
}


s32 BtlAiCond_TenPercent(BtlAiWork *ai, u8 arg) {
    s32 roll = Rand_Range(100);

    ai->status.timer20 = 90;
    if (BtlAiCond_TestFlag6(ai, 0)) {
        return roll < 10;
    }
    return 0;
}


void BtlAi_ScaleByGauge(BtlAiWork *ai, s32 *lo, s32 *hi) {
    u8 * __ptr32 __uptr prof = gBtlAi->data->profile[ai->type];
    f32 limit = (f32)BtlAi_ScaleByLevel(ai->level, prof[0x2AC], prof[0x56C]);
    f32 pct = (f32)BtlCharApi_GetMaxPower(ai->objId) / 0xea6000p-9f * 0xc80000p-17f;

    s32 a = *lo;
    s32 b = *hi;

    if (limit < pct) {
        f32 k = 0x800000p-23f - (pct - limit) / (0xc80000p-17f - limit);

        *lo = (s32)((f32)a * k);
        *hi = (s32)((f32)b * k);
    }
}


f32 BtlAi_GetLowGaugeFactor(BtlAiWork *ai) {
    f32 pct = (f32)BtlSide_GetKi(ai->objId) / 0xc35000p-7f * 0xc80000p-17f;
    u8 * __ptr32 __uptr prof = gBtlAi->data->profile[ai->type];
    f32 r = 0x800000p-23f;
    s32 lo;
    s32 hi;

    if (pct < 0xa00000p-19f) {
        lo = prof[0x2B7];
        hi = prof[0x577];
    } else if (pct < 0xa00000p-18f) {
        lo = prof[0x2B6];
        hi = prof[0x576];
    } else {
        return r;
    }
    return (f32)BtlAi_ScaleByLevel(ai->level, lo, hi) * 0xccccccp-27f;
}




typedef struct AiRateRow {
              s8 c0;
              s8 pad1[3];
              s8 c4;
              s8 pad5[3];
              s8 c8;
              s8 pad9[3];
              s8 c12;
              s8 padD[3];
} AiRateRow;



s32 BtlAi_GetPairRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge) {
    BtlAiPlan * __ptr32 __uptr plan = &ai->plan;
    s32 lo = 0;
    s32 hi = 0;

    switch (kind) {
    case 0:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c0;
        break;
    case 1:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c8;
        break;
    case 2: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 3: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 4: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 5: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 6: {
        s32 i = off + 0x30;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 7: {
        s32 i = off + 0x30;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 8: {
        s32 i = off + 0x40;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 9: {
        s32 i = off + 0x40;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 10: {
        s32 i = off + 0x50;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 11: {
        s32 i = off + 0x50;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 12: {
        s32 i = off + 0x60;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 13: {
        s32 i = off + 0x60;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    default:
        return 0;
    }
    if (byGauge == 1) {
        BtlAi_ScaleByGauge(ai, &lo, &hi);
    }
    if (D_002EDA70[plan->cond] == 0x26) {
        f32 k = BtlAi_GetLowGaugeFactor(ai);

        lo = (s32)((f32)lo * k);
        hi = (s32)((f32)hi * k);
    }
    return BtlAi_ScaleByLevel(ai->level, lo, hi);
}


s32 BtlAi_GetQuadRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge) {
    s32 lo = 0;
    s32 hi = 0;

    switch (kind) {
    case 0:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c0;
        break;
    case 1:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c4;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c4;
        break;
    case 2:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c8;
        break;
    case 3:
        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + off))->c12;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + off))->c12;
        break;
    case 4: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 5: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c4;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c4;
        break;
    }
    case 6: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 7: {
        s32 i = off + 0x10;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c12;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c12;
        break;
    }
    case 8: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 9: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c4;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c4;
        break;
    }
    case 10: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c8;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c8;
        break;
    }
    case 11: {
        s32 i = off + 0x20;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c12;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c12;
        break;
    }
    case 12: {
        s32 i = off + 0x30;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c0;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c0;
        break;
    }
    case 13: {
        s32 i = off + 0x30;

        lo = ((AiRateRow * __ptr32 __uptr )(base_lo + i))->c4;
        hi = ((AiRateRow * __ptr32 __uptr )(base_hi + i))->c4;
        break;
    }
    default:
        return 0;
    }
    if (byGauge == 1) {
        BtlAi_ScaleByGauge(ai, &lo, &hi);
    }
    return BtlAi_ScaleByLevel(ai->level, lo, hi);
}
# 727 "/tmp/mega-install13/src/battle/btl_ai_cond.c"
extern s32 D_002EDA70[];
extern AiThCondFunc D_002C4768[];
extern u8 D_002EDC70[];
extern u8 D_002EDCE0[];
extern u8 D_002EDD50[];
extern u8 D_002EDDC0[];
extern u8 D_002EDDD8[];
extern u8 D_002EDE10[];
extern u8 D_002EDEB0[];
extern u8 D_002EDEE8[];

extern void *memset(void *dst, s32 c, u32 n);
extern char *strcpy(char *dst, const char *src);
extern AiThObj *BtlObj_Get(s32 id);
extern s32 BtlChar_IsStage4Or27(void);
extern s32 BtlCharApi_GetUnk974(s32 objId);
extern s32 BtlCharApi_TestFlag05(s32 objId);
extern u64 BtlCharApi_GetUnk1288(s32 objId);
extern s32 BtlAi_ScaleByLevel(s32 level, s32 lo, s32 hi);
extern void BtlAiMgr_SetType(s32 side, s32 aiType);
extern void BtlAiMgr_SetLevel(s32 side, s32 cpuLevel);
extern void BtlAiSeq_Reset(AiThSeq *seq);
extern void BtlAiSeq_PushRule(AiThWork *ai, AiThRule *rule);
extern s32 BtlAiSense_IsBehindOpponent(AiThWork *ai);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetPos(s32 objId, AiThVec *out);
extern f32 BtlCharApi_GetCloseRange(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern s32 BtlCharApi_GetHp(s32 objId);
extern s32 BtlCharApi_HasParamBit80(s32 objId);
extern s32 BtlCharApi_GetCpuLevel(s32 objId);
extern s32 BtlCharApi_GetAiType(s32 objId);
extern s32 BtlCharApi_GetParamUnk14(s32 objId);
extern s32 BtlCharApi_GetParamUnk18(s32 objId);
extern s32 BtlCharApi_GetOppSkillClass(s32 objId);
extern s32 BtlCharApi_IsMoveFlag100(s32 objId, s32 slot);
extern s32 BtlCharApi_GetStunTimer(s32 objId);
extern s32 BtlCharApi_IsAnimFlag2800(s32 objId);
extern s32 BtlCharApi_TestPoseBit80(s32 objId, s32 arg);
extern s32 BtlCharApi_TestFlag98(s32 objId);
extern s32 BtlCharApi_GetUnkE40(s32 objId);
extern s32 BtlSide_GetKi(s32 objId);
extern s32 BtlSide_GetBlast(s32 objId);
extern s32 BtlSide_IsPoweredUp(s32 objId);

s32 AiThink_TestMove(AiThWork *ai);
s32 AiThink_TestSkill(AiThWork *ai);
# 790 "/tmp/mega-install13/src/battle/btl_ai_cond.c"
s32 AiThink_GetSubRate(AiThWork *ai, s32 col, s8 *base_lo, s8 *base_hi) {
    s32 lo;
    s32 hi;
    s32 i;

    switch (ai->plan.sub) {
    case 0:
        lo = base_lo[col];
        hi = base_hi[col];
        break;
    case 1:
        lo = base_lo[col + 8];
        hi = base_hi[col + 8];
        break;
    case 2:
        i = col + 0x10;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 3:
        i = col + 0x10;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 4:
        i = col + 0x20;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 5:
        i = col + 0x20;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 6:
        i = col + 0x30;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 7:
        i = col + 0x30;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 8:
        i = col + 0x40;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 9:
        i = col + 0x40;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 10:
        i = col + 0x50;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 11:
        i = col + 0x50;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 12:
        i = col + 0x60;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 13:
        i = col + 0x60;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 14:
        i = col + 0x70;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 15:
        i = col + 0x70;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 16:
        i = col + 0x80;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 17:
        i = col + 0x80;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    case 18:
        i = col + 0x90;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 19:
        i = col + 0x90;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    default:
        return 0;
    }
    return BtlAi_ScaleByLevel(ai->level, lo, hi);
}


s32 AiThink_GetSubRate4(AiThWork *ai, s32 col, s8 *base_lo, s8 *base_hi) {
    s32 lo;
    s32 hi;
    s32 i;

    switch (ai->plan.sub) {
    case 0:
        lo = base_lo[col];
        hi = base_hi[col];
        break;
    case 1:
        lo = base_lo[col + 8];
        hi = base_hi[col + 8];
        break;
    case 2:
        i = col + 0x10;
        lo = base_lo[i];
        hi = base_hi[i];
        break;
    case 3:
        i = col + 0x10;
        lo = base_lo[i + 8];
        hi = base_hi[i + 8];
        break;
    default:
        return 0;
    }
    return BtlAi_ScaleByLevel(ai->level, lo, hi);
}


s32 AiThink_FindBasicColumn(s32 cls, s32 code) {
    u8 * __ptr32 __uptr p;
    s32 i;

    if (cls == 14) {
        return -2;
    }
    p = &D_002EDC70[cls * 8];
    if (code < 0) {
        return -1;
    }
    for (i = 0; i < 8; i++) {
        if (code == *p++) {
            return i;
        }
    }
    return -1;
}


s32 AiThink_TestBasic(AiThWork *ai) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    AiThRoll * __ptr32 __uptr r = &plan->rolls[plan->condNo];
    s32 col = AiThink_FindBasicColumn(plan->cls, plan->cond - 35);

    if (col == -2) {
        return 0;
    }
    if (col == -1) {
        return 0;
    }
    r->acc += BtlAi_GetPairRate((BtlAiWork * __ptr32 __uptr )(ai), plan->cls, col, (s8 * __ptr32 __uptr )prof + 4, (s8 * __ptr32 __uptr )prof + 0x2C4, 0);
    seq->roll = r->roll;
    seq->threshold = r->acc;
    if (r->roll < r->acc) {
        plan->unkA9 = r->roll;
        return 1;
    }
    return 0;
}


s32 AiThCond_BasicNoFlag6(AiThWork *ai, u8 arg) {
    if (BtlSide_IsPoweredUp(ai->objId) != 0) {
        return 0;
    }
    if (BtlCharApi_TestFlag98(ai->objId) != 0) {
        return 0;
    }
    return AiThink_TestBasic(ai);
}




s32 AiThink_FindWeightColumn(AiThPlan *plan) {
    s32 count[6] = { 8, 8, 4, 8, 4, 8 };
    s32 code = plan->cond - 40;
    s32 i;

    if (code < 0) {
        return -1;
    }
    for (i = 0; i < count[plan->next]; i++) {
        u8 v;

        switch (plan->next) {
        case 0:
            v = D_002EDCE0[i + plan->cls * 8];
            break;
        case 1:
            v = D_002EDD50[i + plan->cls * 8];
            break;
        case 2:
            v = D_002EDDD8[i + plan->cls * 4];
            break;
        case 3:
            v = D_002EDE10[i + plan->sub * 8];
            break;
        case 4:
            v = D_002EDEB0[i + plan->cls * 4];
            break;
        case 5:
            v = D_002EDEE8[i + plan->sub * 8];
            break;
        default:
            return -1;
        }
        if (code == v) {
            return i;
        }
    }
    return -1;
}



s32 AiThink_TestWeighted(AiThWork *ai, s32 byGauge) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    AiThStatus * __ptr32 __uptr st = &ai->status;
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    AiThRoll * __ptr32 __uptr r = &plan->rolls[plan->condNo];
    s32 fn = D_002EDA70[plan->cond];
    AiThChrSkills * __ptr32 __uptr skills = ((AiThChrSkills * __ptr32 __uptr )BtlCharApi_GetSkillTable(ai->objId));
    s32 dist = BtlCharApi_GetHp(ai->objId);
    s32 near = BtlAi_ScaleByLevel(ai->level, prof[0x2AE], prof[0x56E]);
    s32 col = AiThink_FindWeightColumn(plan);
    s32 rate;

    if (col == -1) {
        return 0;
    }
    switch (plan->next) {
    case 0:
        rate = BtlAi_GetPairRate((BtlAiWork * __ptr32 __uptr )(ai), plan->cls, col, (s8 * __ptr32 __uptr )prof + 0x74, (s8 * __ptr32 __uptr )prof + 0x334, byGauge);
        break;
    case 1:
        rate = BtlAi_GetPairRate((BtlAiWork * __ptr32 __uptr )(ai), plan->cls, col, (s8 * __ptr32 __uptr )prof + 0xE4, (s8 * __ptr32 __uptr )prof + 0x3A4, byGauge);
        break;
    case 2:
        rate = BtlAi_GetQuadRate((BtlAiWork * __ptr32 __uptr )(ai), plan->cls, col, (s8 * __ptr32 __uptr )prof + 0x178, (s8 * __ptr32 __uptr )prof + 0x438, byGauge);
        break;
    case 3:
        rate = AiThink_GetSubRate(ai, col, (s8 * __ptr32 __uptr )prof + 0x1B0, (s8 * __ptr32 __uptr )prof + 0x470);
        break;
    case 4:
        rate = BtlAi_GetQuadRate((BtlAiWork * __ptr32 __uptr )(ai), plan->cls, col, (s8 * __ptr32 __uptr )prof + 0x250, (s8 * __ptr32 __uptr )prof + 0x510, byGauge);
        break;
    case 5:
        rate = AiThink_GetSubRate4(ai, col, (s8 * __ptr32 __uptr )prof + 0x288, (s8 * __ptr32 __uptr )prof + 0x548);
        break;
    default:
        return 0;
    }
    if (st->flags & 0x3000000000000000) {
        if (fn == 0x31 || fn == 0x51) {
            rate = (s32)((f32)rate * 0x800000p-24f);
        }
        if (st->flags & 0x2000000000000000) {
            if (fn == 0x33 || fn == 0x5E) {
                rate = 0;
            }
            if ((u32)(fn - 0x5F) < 2) {
                if (plan->slot == -1) {
                    return 0;
                }
                if (!(skills->flags[plan->slot] & 0x8000000)) {
                    rate = (s32)((f32)rate * 0x800000p-24f);
                }
            }
        }
    }
    if (dist < 10000) {
        if (near != 0 && fn == 0x5D) {
            rate = near;
        }
    }
    r->acc += rate;
    seq->roll = r->roll;
    seq->threshold = r->acc;
    return r->roll < r->acc;
}



s32 AiThink_TestMove(AiThWork *ai) {
    s32 list[4];
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    s32 count = 0;
    AiThChrMoves * __ptr32 __uptr moves = ((AiThChrMoves * __ptr32 __uptr )BtlCharApi_GetMoveTable(ai->objId));
    s32 stock = BtlSide_GetBlast(ai->objId) / 100000;
    s32 kind = plan->cond - 0x5C;
    s32 dist = BtlCharApi_GetHp(ai->objId);
    s32 oppVal = BtlCharApi_GetStunTimer((gPortTarget[ai->objId]));
    s32 i;
    s32 blocked;

    if ((u32)kind >= 9) {
        return 0;
    }
    plan->slot = -1;
    for (i = 0; i < 2; i++) {
        if (kind != moves->kind[i]) {
            continue;
        }
        if (plan->cooldown > 0) {
            continue;
        }
        blocked = 0;
        switch (kind) {
        case 0:
            if (moves->id[i] == 1) {
                if (BtlCharApi_TestFlag05((gPortTarget[ai->objId])) == 0) {
                    blocked = 1;
                }
            } else if (!(oppVal < 0x1F)) {
                blocked = 1;
            }
            break;
        case 1:
        case 2:
        case 3:
        case 4:
            break;
        case 5:
            if (BtlCharApi_IsMoveFlag100(ai->objId, i) == 0) {
                if ((((__typeof__(*(((s32 (* __ptr32 __uptr )(s32, s32))BtlCharApi_IsMoveSlotActive))) *)(((s32 (* __ptr32 __uptr )(s32, s32))BtlCharApi_IsMoveSlotActive)))(ai->objId, i)) != 0) {
                    blocked = 1;
                }
            }
            break;
        case 6:
            blocked = BtlSide_IsPoweredUp(ai->objId) != 0;
            break;
        case 7:
        case 8:
            break;
        }
        if (blocked) {
            continue;
        }
        if (moves->id[i] == 0x17 && dist < 10000) {
            continue;
        }
        if (stock < moves->stock[i]) {
            continue;
        }
        list[count++] = i;
        plan->slot = i;
    }
    if (count == 0) {
        return 0;
    }
    if (AiThink_TestWeighted(ai, 0) == 0) {
        return 0;
    }
    if (count == 1) {
        plan->slot = list[0];
    } else {
        plan->slot = list[Rand_Range(count)];
    }
    return 1;
}
# 1187 "/tmp/mega-install13/src/battle/btl_ai_cond.c"
s32 AiThink_TestSkill(AiThWork *ai) {
    s32 list[4];
    s32 gauge;
    AiThPlan * __ptr32 __uptr plan;
    s32 kind;
    s32 count;
    s32 anyBasic;
    s32 beatOpp;
    s32 dist;
    s32 strict;
    AiThChrSkills * __ptr32 __uptr skills;
    AiThChrSkills * __ptr32 __uptr opp;
    s32 oppSlot;
    s32 n;
    s32 i;

    n = 2;
    plan = &ai->plan;
    count = 0;
    anyBasic = 0;
    skills = ((AiThChrSkills * __ptr32 __uptr )BtlCharApi_GetSkillTable(ai->objId));
    beatOpp = 0;
    strict = 1;
    gauge = BtlSide_GetKi(ai->objId);
    kind = plan->cond - 0x65;
    dist = BtlCharApi_GetHp(ai->objId);
    oppSlot = BtlCharApi_GetOppSkillClass(ai->objId);
    opp = ((AiThChrSkills * __ptr32 __uptr )BtlCharApi_GetSkillTable((gPortTarget[ai->objId])));
    if (BtlCharApi_GetUnkE40(ai->objId) != 0) {
        return 0;
    }
    if (D_002EDA70[plan->cond] == 0x6B) {
        anyBasic = 1;
    } else if (D_002EDA70[plan->cond] == 0x6A) {
        beatOpp = 1;
        if (oppSlot != -1) {
            if (opp->state[oppSlot] & 0x100) {
                strict = 0;
            } else {
                strict = 1;
            }
        }
    }
    if ((u32)kind >= 7 && anyBasic == 0 && beatOpp == 0) {
        return 0;
    }
    plan->slot = -1;
    if (D_002EDA70[plan->cond] == 0x5E) {
        if (ai->range.dist[0] * 0xc00000p-23f < ((AiThMgr * __ptr32 __uptr )gBtlAi)->distance) {
            return 0;
        }
    }
    if (BtlSide_IsPoweredUp(ai->objId) != 0) {
        n = 3;
    }
    for (i = n - 1; i >= 0; i--) {
        if (anyBasic != 0) {
            if (skills->kind[i] != 1 && skills->kind[i] != 2) {
                continue;
            }
        } else if (beatOpp != 0) {
            if (strict == 1) {
                if (skills->state[i] & 0x100) {
                    continue;
                }
                if (oppSlot != -1) {
                    if (opp->power[oppSlot] > skills->power[i]) {
                        continue;
                    }
                    if (opp->power[oppSlot] == skills->power[i] && skills->rank[i] < opp->rank[oppSlot]) {
                        continue;
                    }
                }
            } else if (oppSlot != -1) {
                if (opp->power[oppSlot] > skills->power[i]) {
                    continue;
                }
            } else if (skills->kind[i] != 3) {
                continue;
            }
        } else if (kind != skills->kind[i]) {
            continue;
        }
        if (skills->kind[i] == 5 && BtlChar_IsStage4Or27() != 0) {
            if (BtlCharApi_TestPoseBit80(ai->objId, 1) == 0) {
                continue;
            }
            if (BtlCharApi_TestPoseBit80((gPortTarget[ai->objId]), 1) == 0) {
                continue;
            }
        }
        if ((skills->flags[i] & 0x2000) || skills->unk18[i] == 0x280) {
            if (dist > 10000) {
                continue;
            }
        }
        if (gauge < skills->cost[i]) {
            continue;
        }
        list[count++] = i;
    }
    if (count == 0) {
        return 0;
    }
    if (count == 1) {
        plan->slot = list[0];
    }
    if (count >= 2) {
        if (list[0] == 2 && (s32)Rand_Range(100) < 50) {
            plan->slot = list[0];
        } else {
            plan->slot = list[Rand_Range(count)];
        }
    }
    if (({ __auto_type __r2l1 = (BtlSide_IsPoweredUp(ai->objId)); __auto_type __r2l2 = (ai); AiThink_TestWeighted(__r2l2, __r2l1); }) == 0) {
        plan->slot = -1;
        return 0;
    }
    return 1;
}


s32 AiThCond_WeightedIfBit0(AiThWork *ai, u8 arg) {
    if (BtlCharApi_GetParamUnk14(ai->objId) & 1) {
        return AiThink_TestWeighted(ai, 0);
    }
    return 0;
}



s32 AiThCond_MiscRate0Or3(AiThWork *ai, u8 arg) {
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    u8 * __ptr32 __uptr lo = prof + 0x2B8;
    u8 * __ptr32 __uptr hi = prof + 0x578;
    s32 roll = Rand_Range(100);
    s32 stage = BtlChar_IsStage4Or27();
    s32 chance;

    switch (arg) {
    case 0:
        chance = BtlAi_ScaleByLevel(ai->level, lo[0], hi[0]);
        break;
    case 1:
        chance = BtlAi_ScaleByLevel(ai->level, lo[3], hi[3]);
        break;
    default:
        chance = 0;
        break;
    }
    if (stage != 0 && BtlCharApi_TestPoseBit80((gPortTarget[ai->objId]), 1) == 0) {
        return 0;
    }
    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_MiscRate1(AiThWork *ai, u8 arg) {
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 chance = BtlAi_ScaleByLevel(ai->level, prof[0x2B9], prof[0x579]);
    s32 roll = Rand_Range(100);
    AiThSeq * __ptr32 __uptr seq = &ai->seq;

    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_MiscRate2(AiThWork *ai, u8 arg) {
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 chance = BtlAi_ScaleByLevel(ai->level, prof[0x2BA], prof[0x57A]);
    s32 roll = Rand_Range(100);
    AiThSeq * __ptr32 __uptr seq = &ai->seq;

    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_MiscRate4(AiThWork *ai, u8 arg) {
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 chance = BtlAi_ScaleByLevel(ai->level, prof[0x2BC], prof[0x57C]);
    s32 roll = Rand_Range(100);
    AiThSeq * __ptr32 __uptr seq = &ai->seq;

    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_React4000(AiThWork *ai, u8 arg) {
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 chance = BtlAi_ScaleByLevel(ai->level, prof[0x2B4], prof[0x574]);
    s32 roll = Rand_Range(100);

    BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x4000);
    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_React8000(AiThWork *ai, u8 arg) {
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 chance = BtlAi_ScaleByLevel(ai->level, prof[0x2B5], prof[0x575]);
    s32 roll = Rand_Range(100);

    BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x8000);
    seq->roll = roll;
    seq->threshold = chance;
    return roll < chance;
}


s32 AiThCond_Basic(AiThWork *ai, u8 arg) {
    return AiThink_TestBasic(ai);
}


s32 AiThCond_Weighted(AiThWork *ai, u8 arg) {
    return AiThink_TestWeighted(ai, 0);
}


s32 AiThCond_WeightedByHeight(AiThWork *ai, u8 arg) {
    AiThStatus * __ptr32 __uptr st = &ai->status;
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    f32 height = BtlCharApi_GetHeight(ai->objId);
    AiThVec pos;
    AiThVec opp;
    f32 dy;

    BtlCharApi_GetPos(ai->objId, &pos);
    BtlCharApi_GetPos((gPortTarget[ai->objId]), &opp);
    dy = opp.y - pos.y;
    switch (D_002EDA70[plan->cond]) {
    case 0x36:
    case 0x53:
        if (opp.y < pos.y - height) {
            return 0;
        }
        if (!(st->flags & 0x30)) {
            return 0;
        }
        break;
    case 0x54:
        if (opp.y < pos.y - height) {
            return 0;
        }
        if (!(st->flags & 0x20)) {
            return 0;
        }
        break;
    case 0x37:
        if (BtlCharApi_IsAnimFlag2800((gPortTarget[ai->objId])) == 0) {
            return 0;
        }
        if (((AiThMgr * __ptr32 __uptr )gBtlAi)->distance > ((AiThMgr * __ptr32 __uptr )gBtlAi)->radiusSum + BtlCharApi_GetRadius(ai->objId)) {
            return 0;
        }
        if ((dy < 0x0p0f ? -dy : dy) > height) {
            return 0;
        }
        if (BtlAiSense_IsBehindOpponent(ai) != 0) {
            return 0;
        }
        break;
    }
    return AiThink_TestWeighted(ai, 0);
}



s32 AiThCond_ActRateByFlags(AiThWork *ai, u8 arg) {
    s32 idx = -1;
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    s32 roll = Rand_Range(100);
    AiThProfile * __ptr32 __uptr prof = (AiThProfile * __ptr32 __uptr )(((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 code = plan->cond - 40;
    u64 f = BtlCharApi_GetUnk1288(ai->objId);
    AiThActTable * __ptr32 __uptr act = ((AiThMgr * __ptr32 __uptr )gBtlAi)->data->act;
    s32 action[2];
    s8 cls[2];
    s32 chance;
    s32 i;

    if (code < 0) {
        return 0;
    }
    for (i = 0; i < 24; i++) {
        if (code == D_002EDDC0[i]) {
            idx = i;
        }
    }
    if (idx == -1) {
        return 0;
    }
    chance = BtlAi_ScaleByLevel(ai->level, prof->lo.act[idx], prof->hi.act[idx]);
    seq->roll = roll;
    seq->threshold = chance;
    if (chance < roll) {
        return 0;
    }
    action[0] = BtlCharApi_GetUnk974(ai->objId);
    action[1] = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    cls[0] = ((AiThActBody * __ptr32 __uptr )((u8 * __ptr32 __uptr )act + 8))->actClass[action[0]];
    cls[1] = ((AiThActBody * __ptr32 __uptr )((u8 * __ptr32 __uptr )act + 8))->actClass[action[1]];
    switch (D_002EDA70[plan->cond]) {
    case 0x38:
        if (!(f & 0x80)) {
            return 0;
        }
        break;
    case 0x39:
        if (!(f & 0x100)) {
            return 0;
        }
        break;
    case 0x3A:
        if (!(f & 0x10000000)) {
            return 0;
        }
        break;
    case 0x3B:
        if (!(f & 4)) {
            return 0;
        }
        break;
    case 0x3C:
        if (!(f & 0x10)) {
            return 0;
        }
        break;
    case 0x3D:
        if (!(f & 0x20000000)) {
            return 0;
        }
        break;
    case 0x3F:
        if (!(f & 0x80000000)) {
            return 0;
        }
        break;
    case 0x49:
        if (!(f & 0x100000000)) {
            return 0;
        }
        break;
    case 0x40:
    case 0x41:
        if (!(f & 8)) {
            return 0;
        }
        break;
    case 0x42:
        if (!(f & 0x200000000)) {
            return 0;
        }
        break;
    case 0x43:
        if (!(f & 0x400000000)) {
            return 0;
        }
        break;
    case 0x44:
        if (!(f & 2)) {
            return 0;
        }
        break;
    case 0x45:
        if (!(f & 1)) {
            return 0;
        }
        break;
    case 0x46:
        if (!(f & 0x20)) {
            return 0;
        }
        break;
    case 0x47:
        if ((f & 0x80000) && cls[0] == 0x10) {
            break;
        }
        return 0;
    case 0x48:
        if (!(f & 0x40)) {
            return 0;
        }
        break;
    case 0x4A:
        if (!(f & 0x1000000000)) {
            return 0;
        }
        break;
    case 0x4B:
        if (!(f & 0x800000000)) {
            return 0;
        }
        break;
    default:
        return 0;
    case 0x3E:
        if ((f & 0x80) && cls[1] == 3) {
            break;
        }
        return 0;
    }
    return 1;
}



s32 AiThink_RollActRate(AiThWork *ai, s32 cond) {
    s32 code = cond - 40;
    s32 roll = Rand_Range(100);
    AiThProfile * __ptr32 __uptr prof = (AiThProfile * __ptr32 __uptr )(((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 idx = -1;
    s32 i;

    for (i = 0; i < 24; i++) {
        if (code == D_002EDDC0[i]) {
            idx = i;
        }
    }
    if (idx == -1) {
        return 0;
    }
    return roll < BtlAi_ScaleByLevel(ai->level, prof->lo.act[idx], prof->hi.act[idx]);
}


s32 AiThCond_WeightedIfAbility(AiThWork *ai, u8 arg) {
    s32 ab = BtlCharApi_GetParamUnk18(ai->objId);
    s32 fn = D_002EDA70[ai->plan.cond];

    if (BtlSide_IsPoweredUp(ai->objId) == 0) {
        return 0;
    }
    switch (fn) {
    case 0x73:
        if (ab & 0x200) {
            break;
        }
        return 0;
    case 0x72:
        if (ab & 0x10) {
            break;
        }
        return 0;
    case 0x75:
        if (!(ab & 8)) {
            return 0;
        }
        break;
    }
    return AiThink_TestWeighted(ai, 0);
}


s32 AiThCond_Move(AiThWork *ai, u8 arg) {
    return AiThink_TestMove(ai);
}


s32 AiThCond_Skill(AiThWork *ai, u8 arg) {
    return AiThink_TestSkill(ai);
}


s32 AiThink_GetGroupClass(s32 group) {
    switch (group) {
    case 7:
        return 0;
    case 8:
        return 1;
    case 9:
        return 2;
    case 10:
        return 3;
    case 11:
        return 4;
    case 12:
        return 5;
    case 14:
        return 6;
    case 16:
        return 7;
    case 17:
        return 8;
    case 18:
        return 9;
    case 19:
        return 10;
    case 20:
        return 11;
    case 23:
        return 12;
    case 24:
        return 13;
    default:
        return 14;
    }
}


s32 AiThink_HasMoveKind(AiThWork *ai, s32 kind) {
    AiThChrMoves * __ptr32 __uptr moves = ((AiThChrMoves * __ptr32 __uptr )BtlCharApi_GetMoveTable(ai->objId));
    s32 i;
    s8 * __ptr32 __uptr p;

    p = moves->kind;
    for (i = 0; i < 2; i++) {
        if (kind == *p++) {
            return 1;
        }
    }
    return 0;
}


s32 AiThink_HasSkillKind(AiThWork *ai, s32 kind) {
    AiThChrSkills * __ptr32 __uptr skills = ((AiThChrSkills * __ptr32 __uptr )BtlCharApi_GetSkillTable(ai->objId));
    s32 i;
    s8 * __ptr32 __uptr p;

    p = skills->kind;
    for (i = 0; i < 3; i++) {
        if (kind == *p++) {
            return 1;
        }
    }
    return 0;
}


s32 AiThink_HasAbility(AiThWork *ai, s32 mask) {
    return (BtlCharApi_GetParamUnk18(ai->objId) & mask) != 0;
}


s32 AiThink_IsCodeUsable(AiThWork *ai, s32 code) {
    s32 r = BtlCharApi_GetParamUnk14(ai->objId) & 1;

    if (code == 0) {
        return r;
    }
    if ((u32)(code - 0x34) < 9) {
        return AiThink_HasMoveKind(ai, code - 0x34);
    }
    if ((u32)(code - 0x3D) < 7) {
        return AiThink_HasSkillKind(ai, code - 0x3D);
    }
    if (code == 0x49) {
        return AiThink_HasSkillKind(ai, 3);
    }
    if (code == 0x4A) {
        return AiThink_HasSkillKind(ai, 1) | AiThink_HasSkillKind(ai, 2);
    }
    switch (code) {
    case 0x52:
        return AiThink_HasAbility(ai, 0x10);
    case 0x53:
        return AiThink_HasAbility(ai, 0x200);
    case 0x54:
        return AiThink_HasAbility(ai, 0x20);
    case 0x55:
        return AiThink_HasAbility(ai, 8);
    }
    return 1;
}


s32 AiThink_SumPairRates(AiThWork *ai, u32 cls, s8 *lo, s8 *hi, u8 *codes) {
    s32 sum = 0;
    s32 c;
    s32 i;

    for (c = 0; c < 8; c++) {
        if (AiThink_IsCodeUsable(ai, (&codes[cls * 8])[c]) != 0) {
            switch (cls) {
            case 0:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c], hi[c]);
                break;
            case 1:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c + 8], hi[c + 8]);
                break;
            case 2:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 3:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 4:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 5:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 6:
                i = c + 0x30;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 7:
                i = c + 0x30;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 8:
                i = c + 0x40;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 9:
                i = c + 0x40;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 10:
                i = c + 0x50;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 11:
                i = c + 0x50;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 12:
                i = c + 0x60;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 13:
                i = c + 0x60;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            }
        }
    }
    return sum;
}


s32 AiThink_SumQuadRates(AiThWork *ai, u32 cls, s8 *lo, s8 *hi, u8 *codes) {
    s32 sum = 0;
    s32 c;
    s32 i;

    for (c = 0; c < 4; c++) {
        if (AiThink_IsCodeUsable(ai, (&codes[cls * 4])[c]) != 0) {
            switch (cls) {
            case 0:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c], hi[c]);
                break;
            case 1:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c + 4], hi[c + 4]);
                break;
            case 2:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c + 8], hi[c + 8]);
                break;
            case 3:
                sum += BtlAi_ScaleByLevel(ai->level, lo[c + 12], hi[c + 12]);
                break;
            case 4:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 5:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 4], hi[i + 4]);
                break;
            case 6:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 7:
                i = c + 0x10;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 12], hi[i + 12]);
                break;
            case 8:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 9:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 4], hi[i + 4]);
                break;
            case 10:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 8], hi[i + 8]);
                break;
            case 11:
                i = c + 0x20;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 12], hi[i + 12]);
                break;
            case 12:
                i = c + 0x30;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i], hi[i]);
                break;
            case 13:
                i = c + 0x30;
                sum += BtlAi_ScaleByLevel(ai->level, lo[i + 4], hi[i + 4]);
                break;
            }
        }
    }
    return sum;
}


s32 AiThink_SumSubRates(AiThWork *ai, s32 sub) {
    s32 sum = 0;
    s32 c;
    s32 i;
    u8 * __ptr32 __uptr codes = &D_002EDEE8[sub * 8];
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s8 * __ptr32 __uptr lo0 = (s8 * __ptr32 __uptr )prof + 0x288;
    s8 * __ptr32 __uptr hi0 = (s8 * __ptr32 __uptr )prof + 0x548;
    s8 * __ptr32 __uptr lo1 = (s8 * __ptr32 __uptr )prof + 0x290;
    s8 * __ptr32 __uptr hi1 = (s8 * __ptr32 __uptr )prof + 0x550;

    i = 0x10;
    for (c = 0; c < 8; c++, i++, codes++) {
        if (AiThink_IsCodeUsable(ai, *codes) != 0) {
            switch (sub) {
            case 0:
                sum += BtlAi_ScaleByLevel(ai->level, lo0[c], hi0[c]);
                break;
            case 1:
                sum += BtlAi_ScaleByLevel(ai->level, lo1[c], hi1[c]);
                break;
            case 2:
                sum += BtlAi_ScaleByLevel(ai->level, lo0[i], hi0[i]);
                break;
            case 3:
                sum += BtlAi_ScaleByLevel(ai->level, lo1[i], hi1[i]);
                break;
            }
        }
    }
    return sum;
}





void AiThink_BuildTotals(AiThWork *ai) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s32 i;
    s32 j;

    for (i = 0; i < 14; i++) {
        plan->total[0][i] = AiThink_SumPairRates(ai, i, (s8 * __ptr32 __uptr )prof + 0x74, (s8 * __ptr32 __uptr )prof + 0x334, D_002EDCE0);
        plan->total[1][i] = AiThink_SumPairRates(ai, i, (s8 * __ptr32 __uptr )prof + 0xE4, (s8 * __ptr32 __uptr )prof + 0x3A4, D_002EDD50);
        plan->total[2][i] = AiThink_SumQuadRates(ai, i, (s8 * __ptr32 __uptr )prof + 0x178, (s8 * __ptr32 __uptr )prof + 0x438, D_002EDDD8);
    }
    for (j = 0; j < 4; j++) {
        plan->total[3][j] = AiThink_SumSubRates(ai, j);
    }
}



s32 AiThink_GetRollRange(AiThWork *ai, s32 tbl) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    s32 idx;
    s8 total;
    s32 dist;
    s32 near;

    if (tbl != 3) {
        idx = plan->cls;
    } else {
        idx = plan->sub;
    }
    total = plan->total[tbl][idx];
    dist = BtlCharApi_GetHp(ai->objId);
    near = BtlAi_ScaleByLevel(ai->level, (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type])[0x2AE], (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type])[0x56E]);
    if (total == 0) {
        return 100;
    }
    if (near == 0) {
        return total;
    }
    if (tbl != 1) {
        return total;
    }
    switch ((u32)plan->cls) {
    case 8:
    case 9:
    case 13:
        break;
    default:
        return total;
    }
    if (dist < 10001) {
        return total + near;
    }
    return total;
}


s32 AiThink_GetCond38Range(AiThWork *ai) {
    f32 k = BtlAi_GetLowGaugeFactor((BtlAiWork * __ptr32 __uptr )(ai));
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    f32 rate;

    if (k == 0x800000p-23f) {
        return 100;
    }
    rate = (f32)ai->plan.rate[plan->cls];
    return (s32)(rate * k - rate) + 100;
}





s32 AiThink_RollGroupGate(AiThWork *ai) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    s32 sum = 0;
    s32 c = 0;
    s32 i;
    s32 sub;
    s32 roll = Rand_Range(100);
    u8 * __ptr32 __uptr prof = (((AiThMgr * __ptr32 __uptr )gBtlAi)->data->profile[(ai)->type]);
    s8 * __ptr32 __uptr lo0 = (s8 * __ptr32 __uptr )prof + 0x288;
    s8 * __ptr32 __uptr hi0 = (s8 * __ptr32 __uptr )prof + 0x548;
    s8 * __ptr32 __uptr lo1 = (s8 * __ptr32 __uptr )prof + 0x290;
    s8 * __ptr32 __uptr hi1 = (s8 * __ptr32 __uptr )prof + 0x550;

    for (; c < 8; c++) {
        sub = plan->sub;
        switch (sub) {
        case 0:
            sum += BtlAi_ScaleByLevel(ai->level, lo0[c], hi0[c]);
            break;
        case 1:
            sum += BtlAi_ScaleByLevel(ai->level, lo1[c], hi1[c]);
            break;
        case 3:
            i = c + 0x10;
            sum += BtlAi_ScaleByLevel(ai->level, lo1[i], hi1[i]);
            break;
        default:
            return 0;
        }
    }
    if (roll < sum) {
        return 0;
    }
    sub = plan->sub;
    switch (sub) {
    case 0:
        BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x200);
        break;
    case 1:
        BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x800);
        break;
    case 3:
        BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x1000);
        break;
    }
    return 1;
}






void AiThink_EvalRules(AiThWork *ai, AiThRuleList *list) {
    s32 res[8];
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    s32 n;
    s32 lastGroup = -1;
    AiThStatus * __ptr32 __uptr st = &ai->status;
    AiThPlan * __ptr32 __uptr plan = &ai->plan;
    s32 skipGroup = -1;
    AiThRule * __ptr32 __uptr rule;
    AiThRoll * __ptr32 __uptr r;
    s32 i;
    s32 pass;
    s32 range;

    for (n = 0; n < list->count; n++) {
        plan->ruleNo = n;
        rule = &list->rules[n];
        if (skipGroup == rule->group) {
            continue;
        }
        if (!((st->flags >> rule->group) & 1)) {
            continue;
        }
        plan->cls = AiThink_GetGroupClass(rule->group);
        if (rule->group == 0x1D) {
            plan->sub = 0;
        } else if (rule->group == 0x24) {
            plan->sub = 1;
        } else if (rule->group == 0x26) {
            plan->sub = 2;
        } else if (rule->group == 0x25) {
            plan->sub = 3;
        }
        if (lastGroup != rule->group) {
            if (rule->group == 0x1D || rule->group == 0x24 || rule->group == 0x25) {
                if (AiThink_RollGroupGate(ai) != 0) {
                    skipGroup = rule->group;
                    continue;
                }
            }
            for (i = 0; i < 8; i++) {
                range = 100;
                res[i] = 0;
                if ((u32)(seq->ruleSet - 1) < 3) {
                    range = AiThink_GetRollRange(ai, seq->ruleSet - 1);
                } else if (seq->ruleSet == 7) {
                    if (plan->sub >= 0) {
                        if (plan->sub < 4) {
                            range = AiThink_GetRollRange(ai, 3);
                        }
                    }
                }
                if (D_002EDA70[rule->cond[0]] == 0x26) {
                    range = AiThink_GetCond38Range(ai);
                }
                plan->range = range;
                r = &plan->rolls[i];
                r->roll = Rand_Range(range);
                r->acc = 0;
            }
        }
        lastGroup = rule->group;
        pass = 0;
        for (i = 0; i < 8; i++) {
            if (rule->cond[i] == 0xFE) {
                pass = res[i];
                if (pass == 0) {
                    break;
                }
                continue;
            }
            if (rule->cond[i] == 0xFF) {
                break;
            }
            pass = rule->cond[i];
            plan->condNo = i;
            plan->cond = pass;
            pass = ((__typeof__(*(D_002C4768[D_002EDA70[pass]])) *)(D_002C4768[D_002EDA70[pass]]))(ai, rule->arg[i]);
            res[i] = pass;
            if (pass == 0) {
                goto next;
            }
        }
        if (pass == 0) {
            continue;
        }
        if (rule->kind == 0) {
            return;
        }
        if (rule->kind == 4) {
            s32 cls = plan->cls;
            s32 next = rule->param - 0x7F;

            plan->next = next;
            plan->unkAA = rule->group;
            if (cls == 14) {
                return;
            }
            plan->nextCount[cls][next]++;
            plan->clsCount[plan->cls]++;
            return;
        }
        if (rule->group == 0x24) {
            BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x800);
        } else if (rule->group == 0x25) {
            BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x1000);
        } else if (rule->group == 0x26) {
            BtlAi_NoteOpponent((BtlAiWork * __ptr32 __uptr )(ai), 0x2000);
        }
        seq->firedRule = n;
        seq->firedGroup = rule->group;
        seq->firedSet = seq->ruleSet;
        BtlAiSeq_PushRule(ai, rule);
        return;
    next:;
    }
}






s32 AiThink_GetBlastStep(AiThWork *ai) {
    AiThActTable * __ptr32 __uptr act = ((AiThMgr * __ptr32 __uptr )gBtlAi)->data->act;
    s32 action = BtlCharApi_GetUnk974(ai->objId);
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    s32 k = action - 0x3C;

    if (act->actClass[action] == 15) {
        return 1;
    }
    if ((u32)k >= 4) {
        return 0;
    }
    if (seq->flags & 0x100) {
        return action - 0x3A;
    }
    return action - 0x3B;
}


void AiThink_TickCooldown(AiThWork *ai) {
    AiThPlan * __ptr32 __uptr plan = &ai->plan;

    if (plan->cooldown > 0) {
        plan->cooldown--;
    }
}


void AiThink_Think(AiThWork *ai) {
    AiThSeq * __ptr32 __uptr seq = &ai->seq;
    AiThData * __ptr32 __uptr data = ((AiThMgr * __ptr32 __uptr )gBtlAi)->data;
    s32 next[6] = { 1, 2, 3, 5, 6, 7 };
    AiThPlan * __ptr32 __uptr plan;

    AiThink_TickCooldown(ai);
    plan = &ai->plan;
    seq->ruleSet = 7;
    plan->next = 5;
    AiThink_EvalRules(ai, data->rules[seq->ruleSet]);
    if (seq->depth != 0) {
        return;
    }
    if (ai->level < 0) {
        return;
    }
    seq->ruleSet = 4;
    AiThink_EvalRules(ai, data->rules[4]);
    if (seq->depth != 0) {
        return;
    }
    seq->ruleSet = 0;
    AiThink_EvalRules(ai, data->rules[0]);
    seq->ruleSet = next[plan->next];
    AiThink_EvalRules(ai, data->rules[seq->ruleSet]);
}



void AiThink_BindData(s32 owned) {
    u8 * __ptr32 __uptr p = 0;
    AiThData * __ptr32 __uptr data;
    s32 i;

    if (owned != 1) {
        u32 * __ptr32 __uptr file = gCommonRes->data[0];

        p = (u8 * __ptr32 __uptr )file + ((file[4] >> 2) << 2);
    }
    if (p == 0) {
        return;
    }
    data = (AiThData * __ptr32 __uptr )p;
    ((AiThMgr * __ptr32 __uptr )gBtlAi)->frame = 0;
    ((AiThMgr * __ptr32 __uptr )gBtlAi)->own &= ~1;
    p = (u8 * __ptr32 __uptr )data + 0x148;
    data->act = (AiThActTable * __ptr32 __uptr )p;
    ((AiThActTable * __ptr32 __uptr )p)->unk4 = (u8 * __ptr32 __uptr )data + 0x8D0;
    p += data->size[0];
    for (i = 0; i < 8; i++) {
        data->rules[i] = (AiThRuleList * __ptr32 __uptr )p;
        ((AiThRuleList * __ptr32 __uptr )p)->rules = (AiThRule * __ptr32 __uptr )(p + 8);
        p += data->size[1 + i];
    }
    for (i = 0; i < 32; i++) {
        data->profile[i] = p;
        if (data->size[9 + i] == 0) {
            data->profile[i] = 0;
        }
        p += data->size[9 + i];
    }
    ((AiThMgr * __ptr32 __uptr )gBtlAi)->data = data;
    if (owned == 1) {
        ((AiThMgr * __ptr32 __uptr )gBtlAi)->own |= 1;
    }
}



void AiThink_ReadKit(AiThWork *ai) {
    AiThChrMoves * __ptr32 __uptr moves = ((AiThChrMoves * __ptr32 __uptr )BtlCharApi_GetMoveTable(ai->objId));
    AiThChrSkills * __ptr32 __uptr skills = ((AiThChrSkills * __ptr32 __uptr )BtlCharApi_GetSkillTable(ai->objId));
    s32 i;

    ai->kit = 0;
    for (i = 0; i < 2; i++) {
        if (moves->kind[i] == 6) {
            ai->kit |= 1;
        }
        if (moves->kind[i] == 7) {
            ai->kit |= 2;
        }
    }
    if ((ai->kit & 3) == 3) {
        ai->kit &= ~2;
    }
    if (BtlCharApi_HasParamBit80(ai->objId) != 0) {
        ai->kit |= 4;
    }
    ai->costMin = (skills->cost[0] < skills->cost[1] ? skills->cost[0] : skills->cost[1]) / 1000;
    ai->costMax = (skills->cost[0] < skills->cost[1] ? skills->cost[1] : skills->cost[0]) / 1000;
}




void AiThink_ResetSide(s32 side, s32 owned) {
    char name[256];
    AiThWork * __ptr32 __uptr ai = &((AiThMgr * __ptr32 __uptr )gBtlAi)->work[side];
    AiThRange * __ptr32 __uptr range = &ai->range;
    void * __ptr32 __uptr param = 0;
    f32 d;

    if (ai->own & 1) {
        if (ai->param != 0) {
            Heap_Free(ai->param);
            ai->param = 0;
        }
    }
    memset(ai, 0, sizeof(AiThWork));
    if (owned == 0) {



        {extern void*BtlChar_Get(s32);extern AiThObj*BtlChar_GetObj(void*);
         void* __ptr32 __uptr c=BtlChar_Get(side);AiThObj* __ptr32 __uptr obj=c?BtlChar_GetObj(c):0;
         param=obj?obj->param:0;}



        strcpy(name, "tpChar->data.pparam_com");
    }
    if (param == 0) {
        ai->param = 0;
        return;
    }
    ai->param = param;
    ai->objId = side;
    ai->own &= ~1;
    ({ __auto_type __r2l3 = (BtlCharApi_GetCpuLevel(side)); __auto_type __r2l4 = (ai->objId); BtlAiMgr_SetLevel(__r2l4, __r2l3); });
    ({ __auto_type __r2l5 = (BtlCharApi_GetAiType(ai->objId)); __auto_type __r2l6 = (ai->objId); BtlAiMgr_SetType(__r2l6, __r2l5); });

    if (side >= 2) {




        extern int Port_FightLevel(int k);
        s32 level = Port_FightLevel(side - 2);
        if (level < 0) {

            level = BtlCharApi_GetCpuLevel(1) >= 0 ? BtlCharApi_GetCpuLevel(1) : 13;
        }
        BtlAiMgr_SetLevel(ai->objId, level);
    }

    BtlAiSeq_Reset(&ai->seq);
    ((AiThMgr * __ptr32 __uptr )gBtlAi)->radiusSum = BtlCharApi_GetRadius(ai->objId) + BtlCharApi_GetRadius((gPortTarget[ai->objId]));
    range->dist[0] = ((AiThMgr * __ptr32 __uptr )gBtlAi)->radiusSum;
    d = BtlCharApi_GetCloseRange(side) - BtlCharApi_GetRadius(side);
    range->dist[1] = d;
    range->dist[2] = d * 0xa00000p-21f;
    range->dist[4] = range->dist[3] = d * 0xa00000p-20f;
    AiThink_ReadKit(ai);
    if (owned != 0) {
        ai->own |= 1;
    }
}
