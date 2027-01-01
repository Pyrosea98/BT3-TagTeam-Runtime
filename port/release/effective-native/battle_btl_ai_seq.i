# 1 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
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
# 1 "/tmp/mega-install13/src/battle/btl_ai_seq.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/mega-install13/src/battle/btl_ai_seq.c" 2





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
# 14 "/tmp/mega-install13/src/battle/btl_ai_seq.c" 2
# 1 "include/battle/btl_ai_seq_a.h" 1
# 13 "include/battle/btl_ai_seq_a.h"
typedef struct BtlAiSeqStep {
               s8 handler;
               s8 group;

               u8 pad02[2];
               s16 special;
               s16 cls;
               s32 hold;
               s32 press;
               s32 once;
} BtlAiSeqStep;


typedef struct BtlAiSeqBody {
                u16 first[0x80];
                u8 count[0x80];
                s8 pick[0x80];
                s8 timeout[0x80];

                u16 flags[0x80];
                s8 stateClass[0x200];
                u8 stateFlags[0x200];

} BtlAiSeqBody;


typedef struct BtlAiSeqActTable {
                s32 unk0;
                BtlAiSeqStep * __ptr32 __uptr steps;
                BtlAiSeqBody body;
} BtlAiSeqActTable;
# 62 "include/battle/btl_ai_seq_a.h"
typedef struct BtlAiSeqA {
               s32 flags;
               s32 depth;
               s32 phase;
               s32 group;

               s32 step;
               BtlAiSeqEntry stack[8];
               s32 timer;

               s32 waitTimer;
               s32 startState;
               f32 charge;
               f32 startDist;
               s32 ruleSet;
               s32 unk6C[2];
               f32 dirX;
               f32 dirZ;
               s32 prevId;
               s32 unk80;
               s32 roll;
               s32 threshold;
               s32 unk8C[3];
} BtlAiSeqA;



typedef s32 (* __ptr32 __uptr BtlAiPickFunc)(BtlAiWork *ai, s32 n, s32 arg);

s32 BtlAiSeq_IsInterrupted(BtlAiWork *ai, s32 id);
s32 BtlAiSeq_CheckHeight(BtlAiWork *ai, s32 mode);
s32 BtlAiSeq_CheckStageAbort(BtlAiWork *ai, s32 id);
void BtlAiSeq_PhaseInit(BtlAiWork *ai);
void BtlAiSeq_PhaseStart(BtlAiWork *ai);
void BtlAiSeq_PhaseRun(BtlAiWork *ai);
s32 BtlAiSeq_RollPowerUpChain(BtlAiWork *ai);
void BtlAiSeq_PhaseEnd(BtlAiWork *ai);

s32 BtlAiPick_Random(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_ByArg(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_ArgSeconds(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_ArgFrames(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_KiTarget(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_SkillCharge(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_LevelDelay(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_ComboBranch(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_FusionSlot(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_TransformSlot(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_SwitchMember(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_DummyMode(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_PromptButton(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_GuardMode(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_Direction(BtlAiWork *ai, s32 n, s32 arg);
s32 BtlAiPick_SetTimer(BtlAiWork *ai, s32 n, s32 arg);

s32 BtlAiStep_ReachClass(BtlAiWork *ai);
s32 BtlAiStep_ChargeKi(BtlAiWork *ai);
s32 BtlAiStep_UntilBlocked(BtlAiWork *ai);
s32 BtlAiStep_Countdown(BtlAiWork *ai);
s32 BtlAiStep_BlockedOrCharged(BtlAiWork *ai);
s32 BtlAiStep_BlockedAndCharged(BtlAiWork *ai);
s32 BtlAiStep_NotHit(BtlAiWork *ai);
s32 BtlAiStep_Charged(BtlAiWork *ai);
s32 BtlAiStep_GuardUntilSafe(BtlAiWork *ai);
s32 BtlAiStep_GuardCountdown(BtlAiWork *ai);
s32 BtlAiStep_ReachClassNoShots(BtlAiWork *ai);
s32 BtlAiStep_OneFrame(BtlAiWork *ai);
s32 BtlAiStep_FacingOpponent(BtlAiWork *ai);
s32 BtlAiStep_SwitchQueued(BtlAiWork *ai);
# 15 "/tmp/mega-install13/src/battle/btl_ai_seq.c" 2
# 44 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
typedef struct BtlAiSeqData {
               s32 size[0x29];
               BtlAiSeqActTable * __ptr32 __uptr act;
               void * __ptr32 __uptr rules[8];
               u8 * __ptr32 __uptr profile[32];
} BtlAiSeqData;





extern BtlAiPickFunc gBtlAiPickFuncs[16];
extern BtlAiStepFunc gBtlAiStepFuncs[24];

extern void BtlAiPad_Set(BtlAiWork *ai, s32 hold, s32 press, s32 once, s16 special, f32 x, f32 y);
extern s32 BtlAiSense_IsBehindOpponent(BtlAiWork *ai);
extern s32 AiThink_RollActRate(BtlAiWork *ai, s32 cond);
extern s32 AiThink_GetBlastStep(BtlAiWork *ai);
extern f32 BtlCharApi_GetAltitude(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlStage_GetTop(void);
extern f32 BtlStage_GetInnerRadius(void);
extern void BtlCharApi_GetPos(s32 objId, BtlAiVec *out);
extern void BtlCharApi_GetRot(s32 objId, BtlAiVec *out);
extern f32 BtlCharApi_GetChargeRate(s32 objId);
extern s32 BtlCharApi_AnyHasFlag128(void);

extern s32 Port_AiPairHasFlag128(s32 objId);




extern s32 BtlCharApi_GetUnkD74Diff(s32 objId);
extern s32 BtlCharApi_PickFusionSlot(s32 objId);
extern s32 BtlCharApi_PickTransformSlot(s32 objId);
extern s32 BtlCharApi_GetActiveMember(s32 objId);
extern s32 BtlCharApi_GetMemberCount(s32 objId);
extern s32 BtlCharApi_GetMemberHpPercent(s32 objId, s32 member);
extern s32 BtlCharApi_GetMemberKiPercent(s32 objId, s32 member);
extern s32 BtlCharApi_GetSwitchTarget(s32 objId);
extern s32 BtlCharApi_IsBlockedByOpponent(s32 objId);
extern u64 BtlCharApi_GetUnk1288(s32 objId);
extern s32 BtlCharApi_CheckUnkCAC(s32 objId);
extern s32 BtlCharApi_IsBlastPassing(s32 objId);
extern s32 BtlCharApi_GetBlastShots(s32 objId);
extern f32 Vec3_Length(BtlAiVec *v);
extern void Vec3_Normalize(BtlAiVec *dst, BtlAiVec *src);
extern void Vec3_Scale(BtlAiVec *dst, BtlAiVec *src, f32 s);
extern void Vec3_Add(BtlAiVec *dst, BtlAiVec *a, BtlAiVec *b);
extern void Vec3_Sub(BtlAiVec *dst, BtlAiVec *a, BtlAiVec *b);
extern f32 Vec3_Dot(BtlAiVec *a, BtlAiVec *b);
extern void Vec3_RotateY(BtlAiVec *dst, BtlAiVec *src, f32 angle);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);






s32 BtlAiSeq_IsInterrupted(BtlAiWork *ai, s32 id) {
    BtlAiSeqBody * __ptr32 __uptr body = &((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body;
    u16 flags = body->flags[id];
    s8 cls = body->stateClass[BtlCharApi_GetUnk974(ai->objId)];
    s32 kind = BtlCharApi_GetOppSkillKind(ai->objId);
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    if ((u16)(flags & 0x01) && !(seq->flags & 0x400) && (u32)(cls - 1) < 7) {
        return 1;
    }
    if (flags & 0x08) {
        if (cls == 0x20 || BtlCharApi_IsInClashA(ai->objId) != 0) {
            return 1;
        }
    }
    if ((flags & 0x10) && kind != -1) {
        return 1;
    }
    return 0;
}



s32 BtlAiSeq_CheckHeight(BtlAiWork *ai, s32 mode) {
    BtlAiVec pos;
    f32 alt = BtlCharApi_GetAltitude(ai->objId);
    f32 height = BtlCharApi_GetHeight(ai->objId);
    f32 limit = BtlStage_GetTop() + height + 0xa00000p-20f;

    BtlCharApi_GetPos(ai->objId, &pos);
    switch (mode) {
    case 0:
        if (pos.y < limit) {
            return 1;
        }
        break;
    case 1:
        if (BtlChar_IsStage4Or27() != 0 && BtlCharApi_TestPoseBit80(ai->objId, 1) == 0) {
            return 1;
        }
        if (alt < 0xa00000p-20f) {
            return 1;
        }
        break;
    }
    return 0;
}
# 160 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
s32 BtlAiSeq_CheckStageAbort(BtlAiWork *ai, s32 id) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiOutput * __ptr32 __uptr out = &ai->out;
    s8 cls = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body.stateClass[BtlCharApi_GetUnk974(ai->objId)];
    s32 special = BtlChar_IsStage4Or27();
    s32 pose[2];
    BtlAiVec pos;

    pose[0] = BtlCharApi_TestPoseBit80(ai->objId, 1);
    pose[1] = BtlCharApi_TestPoseBit80((gPortTarget[ai->objId]), 1);
    BtlCharApi_GetPos(ai->objId, &pos);
    switch (id) {
    case 9:
    case 11:
    case 21:
        if (special != 0) {
            if (pose[0] == 0) {
                return 1;
            }
            if ((-0xa00000p-17f) < pos.y) {
                return 1;
            }
        }
        break;
    case 13:
        if (special != 0) {
            if (pose[1] == 0) {
                return 1;
            }
        }
        break;
    case 15:
        if (BtlAiSeq_CheckHeight(ai, seq->step) != 0) {
            return 1;
        }
        break;
    case 16:
        if (BtlAiSeq_CheckHeight(ai, 0) != 0) {
            return 1;
        }
        break;
    case 17:
        if (BtlAiSeq_CheckHeight(ai, 1) != 0) {
            return 1;
        }
        break;
    case 29:
        if (special != 0) {
            if (pose[0] == 0) {
                return 1;
            }
            if (seq->depth != 1) {
                return 0;
            }
            if (cls != 12) {
                return 0;
            }
            if (out->timer > 0) {
                return 0;
            }
            ai->out.toggle[3] &= ~4;
        }
        break;
    }
    return 0;
}






void BtlAiSeq_PhaseInit(BtlAiWork *ai) {
    BtlAiOutput * __ptr32 __uptr out = &ai->out;
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));
    BtlAiSeqBody * __ptr32 __uptr body = &((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body;
    u16 flags = body->flags[top->id];
    s8 cls = body->stateClass[BtlCharApi_GetUnk974(ai->objId)];

    seq->group = 0;
    BtlAiPad_Clear(out, 0);
    if (BtlAiSeq_IsInterrupted(ai, top->id) != 0) {
        seq->phase = 3;
        return;
    }
    if (flags & 0x02) {
        if (cls != 0) {
            if (cls == 10) {
                BtlAiPad_Clear(out, 1);
                BtlAiPad_Set(ai, 0, 2, 0, 0, 0x0p0f, 0x0p0f);
            }
            return;
        }
    }
    seq->phase = 1;
    BtlAiSeq_PhaseStart(ai);
}






void BtlAiSeq_PhaseStart(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiStatus * __ptr32 __uptr status = &ai->status;
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));
    BtlAiSeqActTable * __ptr32 __uptr act = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act;
    BtlAiSeqBody * __ptr32 __uptr body = &act->body;
    BtlAiSeqStep * __ptr32 __uptr steps = &act->steps[body->first[top->id]];
    u8 count = body->count[top->id];
    s8 pick = body->pick[top->id];
    s32 n;
    s32 i;
    s32 sel;

    BtlAiPad_Clear(&ai->out, 0);
    seq->timer = 0;
    seq->waitTimer = 0;
    seq->flags &= ~0x1E40;
    seq->startState = BtlCharApi_GetUnk974(ai->objId);
    seq->charge = BtlCharApi_GetChargeRate(ai->objId);
    seq->startDist = gBtlAi->dist;
    seq->dirX = 0x0p0f;
    seq->dirZ = 0x0p0f;
    n = 0;
    for (i = 0; i < count; i++) {
        if (seq->group == steps[i].group) {
            n++;
        }
    }
    if (n == 0) {
        seq->phase = 3;
        return;
    }
    sel = ((__typeof__(*(gBtlAiPickFuncs[pick])) *)(gBtlAiPickFuncs[pick]))(ai, n, top->arg);
    if (sel < 0) {
        seq->phase = 3;
        return;
    }
    n = 0;
    for (i = 0; i < count; i++) {
        if (seq->group == steps[i].group) {
            if (sel == n) {
                seq->step = i;
                break;
            }
            n++;
        }
    }
    seq->phase = 2;
    if (top->id == 10) {
        if (seq->step == 0) {
            *(f32 * __ptr32 __uptr )&status->unk24 = gBtlAi->dist;
        }
    } else {
        *(f32 * __ptr32 __uptr )&status->unk24 = 0x0p0f;
    }
    BtlAiSeq_PhaseRun(ai);
}
# 330 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
void BtlAiSeq_PhaseRun(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));
    BtlAiSeqActTable * __ptr32 __uptr act = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act;
    BtlAiSeqBody * __ptr32 __uptr body = &act->body;
    s8 timeout = body->timeout[top->id];
    BtlAiSeqStep * __ptr32 __uptr step = &act->steps[body->first[top->id]];
    s32 state[2];
    s8 cls[2];

    state[0] = BtlCharApi_GetUnk974(ai->objId);
    state[1] = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    cls[0] = body->stateClass[state[0]];
    cls[1] = body->stateClass[state[1]];
    step = &step[seq->step];
    if (!(seq->flags & 0x40) && cls[0] == step->cls && seq->startState != state[0]) {
        seq->flags |= 0x40;
    }
    if (((__typeof__(*(gBtlAiStepFuncs[step->handler])) *)(gBtlAiStepFuncs[step->handler]))(ai) != 0) {
        seq->phase = 1;
        seq->group++;
        return;
    }
    if (BtlAiSeq_IsInterrupted(ai, top->id) != 0) {
        seq->phase = 3;
        return;
    }
    if (timeout > 0 && !(seq->flags & 0x40)) {
        if (Port_AiPairHasFlag128((ai)->objId) == 0) {
            seq->waitTimer++;
        }
        if (timeout * 30 < seq->waitTimer) {
            seq->phase = 3;
            return;
        }
    }
    if (BtlAiSeq_CheckStageAbort(ai, top->id) != 0) {
        seq->phase = 3;
        return;
    }
    if (seq->flags & 0x800) {
        BtlAiPad_Set(ai, 0, 0, 0, 0, 0x0p0f, 0x0p0f);
    } else {
        BtlAiPad_Set(ai, step->hold, step->press, step->once, step->special, 0x0p0f, 0x0p0f);
    }
}





s32 BtlAiSeq_RollPowerUpChain(BtlAiWork *ai) {
    BtlAiSeqEntry * __ptr32 __uptr first = &ai->seq.stack[0];
    s32 diff = BtlCharApi_GetUnkD74Diff(ai->objId);

    if (BtlSide_IsPoweredUp(ai->objId) == 0) {
        return 0;
    }
    switch (first->id) {
    case 0x2D:
    case 0x2E:
        if (diff != 0) {
            return 0;
        }
        break;
    case 0x22:
    case 0x24:
    case 0x26:
    case 0x29:
    case 0x2A:
    case 0x2B:
    case 0x32:
    case 0x35:
        break;
    default:
        return 0;
    }
    return AiThink_RollActRate(ai, 0x4C) != 0;
}




void BtlAiSeq_PhaseEnd(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s8 cls = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body.stateClass[BtlCharApi_GetUnk974(ai->objId)];
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));

    if (cls == 10 && top->id != 14) {
        BtlAiPad_Clear(&ai->out, 1);
        BtlAiPad_Set(ai, 0, 2, 0, 0, 0x0p0f, 0x0p0f);
        return;
    }
    seq->depth--;
    if (seq->depth <= 0) {
        if (BtlAiSeq_RollPowerUpChain(ai) != 0) {
            seq->phase = 0;
            top = &seq->stack[0];
            seq->prevId = top->id;
            top->id = 0x43;
            top->arg = 0;
            seq->depth = 1;
            return;
        }
        seq->flags &= ~0x80;
    }
    seq->phase = 0;
}




s32 BtlAiPick_Random(BtlAiWork *ai, s32 n, s32 arg) {
    return Rand_Range(n);
}


s32 BtlAiPick_ByArg(BtlAiWork *ai, s32 n, s32 arg) {
    if (arg < n) {
        return arg;
    }
    return -1;
}



s32 BtlAiPick_ArgSeconds(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 sel;

    if (arg < 0) {
        sel = -arg % 10;
    } else {
        sel = arg % 10;
    }
    if (sel == 9) {
        sel = BtlAiPick_Random(ai, n, 0);
    }
    if (sel >= n) {
        return -1;
    }
    seq->timer = arg / 10 * 30;
    return sel;
}





s32 BtlAiPick_ArgFrames(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 sel;
    s32 t;
    s32 roll;

    if (arg < 0) {
        sel = -arg % 10;
    } else {
        sel = arg % 10;
    }
    if (arg < 0) {
        t = Rand_Range(-arg / 10) + 1;
    } else {
        t = arg / 10;
    }
    roll = Rand_Range(100);
    seq->timer = t;
    if (n != 5) {
        return 0;
    }
    if (sel == 8) {
        if (roll < 30) {
            seq->timer = -1;
        } else if (roll < 60) {
            seq->timer = 10;
        } else {
            seq->timer = Rand_Range(10);
        }
    }
    if ((u32)(sel - 8) < 2 || sel == 5) {
        sel = BtlAiPick_Random(ai, n, 0);
    }
    return sel;
}




s32 BtlAiPick_KiTarget(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    switch (arg) {
    case 0:
        seq->timer = 100;
        break;
    case 1:
        seq->timer = 101;
        break;
    case 2:
        seq->timer = ai->unk10[1];
        break;
    case 3:
        seq->timer = ai->unk10[0];
        break;
    }
    return 0;
}




s32 BtlAiPick_SkillCharge(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiSeqA * __ptr32 __uptr seq;
    BtlAiPlan * __ptr32 __uptr plan = &ai->plan;
    s32 roll;

    seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    roll = Rand_Range(100);
    if (plan->unk8 == -1) {
        return -1;
    }
    if (plan->unk8 == 2) {
        return -1;
    }
    if (roll < 30) {
        seq->timer = 100;
    } else if (roll < 60) {
        seq->timer = 0;
    } else {
        seq->timer = Rand_Range(100);
    }
    return plan->unk8;
}





s32 BtlAiPick_LevelDelay(BtlAiWork *ai, s32 n, s32 arg) {
    f32 tbl[5] = { 0xb40000p-18f, 0x870000p-18f, 0xb40000p-19f, 0xb40000p-20f, 0x0p0f };
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    f32 r = (s32)Rand_Range(100) * 0xa3d70ap-30f;
    s32 level = ai->level;
    f32 base = tbl[level < 0 ? 0 : level / 6] * 0x800000p-24f;

    switch (arg) {
    case 1:
        seq->timer = base + base * r;
        break;
    case 2:
        if (level < 0) {
            seq->timer = 0;
        } else {
            seq->timer = (29 - level) * 0xb08d3dp-24f + 0xa00000p-20f;
        }
        break;
    }
    return 0;
}







s32 BtlAiPick_ComboBranch(BtlAiWork *ai, s32 n, s32 arg) {
    s32 roll;
    BtlAiStatus * __ptr32 __uptr status;
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 sum = 0;
    u8 * __ptr32 __uptr prof;
    s32 kind;
    u8 * __ptr32 __uptr hi;
    u8 * __ptr32 __uptr lo;
    s32 i;
    s32 col;

    status = &ai->status;
    prof = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->profile[ai->type];
    kind = AiThink_GetBlastStep(ai);
    roll = Rand_Range(100);
    if (n == 1) {
        seq->flags &= ~0x100;
        return 0;
    }
    i = 0;
    lo = prof + 0x15C;
    hi = prof + 0x41C;
    col = kind * 3 + 0x10;
    for (; i < 3; i++) {
        sum += BtlAi_ScaleByLevel(ai->level, lo[col], hi[col]);
        col++;
        if (kind == 1 && (seq->flags & 0x100) && i == 1) {
            return 0;
        }
        if (roll < sum) {
            if (kind == 0 && i == 1) {
                seq->flags |= 0x100;
            }
            if (i == 2 && (status->flags & 0x2000000000000000)) {
                return 0;
            }
            return i;
        }
    }
    return 0;
}


s32 BtlAiPick_FusionSlot(BtlAiWork *ai, s32 n, s32 arg) {
    s32 slot = BtlCharApi_PickFusionSlot(ai->objId);

    if (slot == -1) {
        slot = 0;
    }
    return slot;
}


s32 BtlAiPick_TransformSlot(BtlAiWork *ai, s32 n, s32 arg) {
    s32 slot = BtlCharApi_PickTransformSlot(ai->objId);

    if (slot == -1) {
        slot = 0;
    }
    return slot;
}






s32 BtlAiPick_SwitchMember(BtlAiWork *ai, s32 n, s32 arg) {

    extern int Port_CpuPrideActive(int who);
    if (Port_CpuPrideActive(ai->objId)) return 0;

    s32 score[8];
    s32 member[8];
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 found = 0;
    s32 cur = BtlCharApi_GetActiveMember(ai->objId);
    s32 roll = Rand_Range(100);
    s32 count = BtlCharApi_GetMemberCount(ai->objId);
    s32 i;
    s32 j;
    s32 t;
    s32 sel;

    for (i = 0; i < count; i++) {
        if (cur != i && BtlCharApi_GetMemberHpPercent(ai->objId, i) != 0) {
            s32 hp = BtlCharApi_GetMemberHpPercent(ai->objId, i);
            s32 ki = BtlCharApi_GetMemberKiPercent(ai->objId, i);

            score[found] = (s32)(hp * 0xb33333p-24f) + (s32)(ki * 0x999999p-25f);
            member[found] = i;
            found++;
        }
    }
    if (found == 1) {
        seq->timer = member[0];
        return 0;
    }
    for (i = 0; i < found - 1; i++) {
        for (j = found - 1; j > i; j--) {
            if (score[j] > score[j - 1]) {
                t = score[j];
                score[j] = score[j - 1];
                score[j - 1] = t;
                t = member[j];
                member[j] = member[j - 1];
                member[j - 1] = t;
            }
        }
    }
    switch (found) {
    case 2:
        if (roll < 60) {
            sel = member[0];
        } else {
            sel = member[1];
        }
        break;
    case 3:
        if (roll < 50) {
            sel = member[0];
        } else if (roll < 85) {
            sel = member[1];
        } else {
            sel = member[2];
        }
        break;
    case 4:
        if (roll < 40) {
            sel = member[0];
        } else if (roll < 70) {
            sel = member[1];
        } else {
            sel = member[2];
        }
        break;
    default:
        sel = 0;
        break;
    }
    seq->timer = sel;
    return BtlAiPick_Random(ai, n, 0);
}


s32 BtlAiPick_DummyMode(BtlAiWork *ai, s32 n, s32 arg) {
    s32 level = ai->level;

    if (!(level < -1)) {
        return 0;
    }
    return -level - 2;
}



s32 BtlAiPick_PromptButton(BtlAiWork *ai, s32 n, s32 arg) {
    s32 prompt = BtlCharApi_GetPromptButtons(ai->objId);

    if (prompt & 0x10) {
        return 0;
    }
    if (prompt & 0x20) {
        return 1;
    }
    if (prompt & 0x40) {
        return 2;
    }
    if (prompt & 0x80) {
        return 3;
    }
    if (prompt & 4) {
        return 4;
    }
    return -1;
}



s32 BtlAiPick_GuardMode(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    switch (arg) {
    case 1:
        seq->timer = 0;
        return 0;
    case 2:
        seq->timer = 15;
        return 0;
    case 3:
        seq->timer = -1;
        return 0;
    }
    return -1;
}
# 800 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
s32 BtlAiPick_Direction(BtlAiWork *ai, s32 n, s32 arg) {
    BtlAiVec pos;
    BtlAiVec rot;
    BtlAiVec dir;
    BtlAiVec probe;
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 sel = arg < 0 ? -arg % 10 : arg % 10;
    s32 sum = 0;
    s32 special = BtlChar_IsStage4Or27();
    s32 best;
    s32 roll;
    s32 i;
    s32 range;
    f32 radius;
    f32 far;
    f32 len;

    if (n == 1) {
        return 0;
    }
    if (n == 8 || n == 4) {
        best = -2;
        radius = BtlStage_GetInnerRadius();
        range = n * 10;
        BtlCharApi_GetPos(ai->objId, &pos);
        len = Vec3_Length(&pos);
        far = 0x0p0f;
        if (radius * 0x800000p-24f < len || special != 0) {
            BtlCharApi_GetRot(ai->objId, &rot);
            dir.x = Port_sinf(rot.y);
            dir.y = far;
            dir.z = Port_cosf(rot.y);
            dir.w = far;
            Vec3_Normalize(&dir, &dir);
            for (i = 0; i < n; i++) {
                Vec3_Scale(&probe, &dir, 0xf00000p-20f);
                Vec3_Add(&probe, &pos, &probe);
                len = Vec3_Length(&probe);
                if (far < len) {
                    far = len;
                    best = i;
                }
                Vec3_RotateY(&dir, &dir, 0xc90fd9p-24f);
            }
            range = n == 8 ? 0x3B : 0x21;
        }
        roll = Rand_Range(range);
        for (i = 0; i < n; i++) {
            if (n == 8) {
                if (best != -2 && (best == i || (best + 1) % n == i || (best + 7) % n == i)) {
                    sum += 3;
                } else {
                    sum += 10;
                }
            } else {
                if (best == i) {
                    sum += 3;
                } else {
                    sum += 10;
                }
            }
            if (roll < sum) {
                sel = i;
                break;
            }
        }
    }
    if (sel >= n) {
        return -1;
    }
    seq->timer = arg / 10 * 30;
    return sel;
}


s32 BtlAiPick_SetTimer(BtlAiWork *ai, s32 n, s32 arg) {
    ai->seq.timer = arg;
    return 0;
}






s32 BtlAiStep_ReachClass(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));
    BtlAiSeqActTable * __ptr32 __uptr act = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act;
    BtlAiSeqBody * __ptr32 __uptr body = &act->body;
    BtlAiSeqStep * __ptr32 __uptr step = &act->steps[body->first[top->id]];
    s32 state = BtlCharApi_GetUnk974(ai->objId);
    s8 cls = body->stateClass[state];
    u8 flags = body->stateFlags[state];

    if (step->cls == -1) {
        return 1;
    }
    if (seq->startState == state && cls != 0) {
        return 0;
    }
    if (top->id == 0x2E && (seq->flags & 0x40)) {
        return 1;
    }
    if (flags & 2) {
        return 0;
    }
    step = &step[seq->step];
    return cls == step->cls;
}





s32 BtlAiStep_ChargeKi(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 ki = BtlSide_GetKi(ai->objId);
    s32 want = (f32)seq->timer / 0xc80000p-17f * 0xc35000p-7f;

    if (BtlAiSense_IsBehindOpponent(&gBtlAi->work[(gPortTarget[ai->objId])]) != 0) {
        return 1;
    }
    if (seq->timer == 101) {
        if (BtlSide_IsPoweredUp(ai->objId) != 0) {
            return 1;
        }
    } else if (!(ki < want)) {
        return 1;
    }
    return 0;
}



s32 BtlAiStep_UntilBlocked(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiSeqActTable * __ptr32 __uptr act = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act;
    s32 blocked = BtlCharApi_IsBlockedByOpponent(ai->objId);
    s8 cls = act->body.stateClass[BtlCharApi_GetUnk974(ai->objId)];
    u64 flag = BtlCharApi_GetUnk1288(ai->objId) & 0x20000000;

    if (cls == 0) {
        return 1;
    }
    seq->startDist = gBtlAi->dist;
    if (flag) {
        return 1;
    }
    return blocked;
}



s32 BtlAiStep_Countdown(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    if (Port_AiPairHasFlag128((ai)->objId) != 0) {
        return 0;
    }
    seq->timer--;
    return seq->timer < 1;
}


s32 BtlAiStep_BlockedOrCharged(BtlAiWork *ai) {
    s32 a = BtlAiStep_UntilBlocked(ai);
    s32 b = BtlAiStep_Charged(ai);
    s32 ret = 0;

    if (a != 0 || b != 0) {
        ret = 1;
    }
    return ret;
}


s32 BtlAiStep_BlockedAndCharged(BtlAiWork *ai) {
    s32 a = BtlAiStep_UntilBlocked(ai);
    s32 b = BtlAiStep_Charged(ai);

    return a != 0 && b != 0;
}


s32 BtlAiStep_NotHit(BtlAiWork *ai) {
    s8 cls = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body.stateClass[BtlCharApi_GetUnk974(ai->objId)];

    if ((u32)(cls - 1) < 7) {
        return 0;
    }
    return 1;
}




s32 BtlAiStep_Charged(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq;
    f32 rate = BtlCharApi_GetChargeRate(ai->objId);

    seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    if ((seq->flags & 0x40) && rate == 0x0p0f) {
        return 1;
    }
    if (rate < seq->charge) {
        return 1;
    }
    seq->charge = rate;
    if (seq->timer == -1) {
        if (rate == 0x800000p-23f) {
            if ((seq->flags & 0x200) == 0) {
                seq->flags |= 0x200;
            } else {
                return 1;
            }
        }
        return 0;
    }
    if ((f32)seq->timer <= rate * 0xa00000p-20f) {
        return 1;
    }
    return 0;
}
# 1045 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
s32 BtlAiStep_GuardUntilSafe(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    BtlAiSeqActTable * __ptr32 __uptr act = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act;
    s32 state = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    s8 cls = act->body.stateClass[state];
    s32 attacking = BtlCharApi_CheckUnkCAC((gPortTarget[ai->objId]));
    s32 passing = BtlCharApi_IsBlastPassing(ai->objId);
    BtlAiSeqEntry * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC));
    u8 flags = act->body.stateFlags[state];
    s32 kind = BtlCharApi_GetOppSkillKind(ai->objId);
    s32 hitCls = 0x10;
    s32 ret = 0;
    s32 none;

    if (!((u32)(kind - 1) < 2)) {
        ret = 1;
    }
    if (top->id == 0x45) {
        if (cls == hitCls) {
            seq->step = 1;
        } else if (cls == 0x11) {
            seq->step = 2;
        } else {
            seq->step = 0;
        }
    }
    none = 0;
    if (seq->timer == -1) {
        return ret;
    }
    if (seq->timer != none) {
        return passing == 0;
    }
    if (flags & 2) {
        return 0;
    }
    return attacking == 0;
}




s32 BtlAiStep_GuardCountdown(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    u8 flags = ((BtlAiSeqData * __ptr32 __uptr )gBtlAi->data)->act->body.stateFlags[BtlCharApi_GetUnk974((gPortTarget[ai->objId]))];
    s32 attacking = BtlCharApi_CheckUnkCAC((gPortTarget[ai->objId]));

    if (flags & 2) {
        return 0;
    }
    if (attacking != 0) {
        seq->timer = 30;
    }
    if (Port_AiPairHasFlag128((ai)->objId) != 0) {
        return 0;
    }
    seq->timer--;
    if (seq->timer < 0) {
        return 1;
    }
    return 0;
}


s32 BtlAiStep_ReachClassNoShots(BtlAiWork *ai) {
    s32 done = BtlAiStep_ReachClass(ai);
    s32 shots = BtlCharApi_GetBlastShots(ai->objId);

    return done != 0 && shots == 0;
}


s32 BtlAiStep_OneFrame(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    if (seq->timer == -1) {
        return 1;
    }
    seq->timer = -1;
    return 0;
}




s32 BtlAiStep_FacingOpponent(BtlAiWork *ai) {
    BtlAiVec rot;
    BtlAiVec face;
    BtlAiVec pos;
    BtlAiVec opp;
    BtlAiVec dir;
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);

    BtlCharApi_GetRot(ai->objId, &rot);
    face.x = Port_sinf(rot.y);
    face.y = 0x0p0f;
    face.z = Port_cosf(rot.y);
    face.w = 0x0p0f;
    Vec3_Normalize(&face, &face);
    if (seq->dirX == face.x && seq->dirZ == face.z) {
        BtlAiPad_Clear(&ai->out, 0);
    }
    seq->dirZ = face.z;
    seq->dirX = face.x;
    BtlCharApi_GetPos(ai->objId, &pos);
    BtlCharApi_GetPos((gPortTarget[ai->objId]), &opp);
    Vec3_Sub(&rot, &opp, &pos);
    rot.y = 0x0p0f;
    Vec3_Normalize(&dir, &rot);
    if (0x0p0f < Vec3_Dot(&face, &dir)) {
        return 1;
    }
    return 0;
}


s32 BtlAiStep_SwitchQueued(BtlAiWork *ai) {
    BtlAiSeqA * __ptr32 __uptr seq = ((BtlAiSeqA * __ptr32 __uptr )&(ai)->seq);
    s32 target = BtlCharApi_GetSwitchTarget(ai->objId);
    s32 want = seq->timer;

    return want == target;
}
# 1185 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
s32 BtlAiStep_Unk14(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s8 cls = gBtlAi->data->act->actClass[BtlCharApi_GetUnk974(ai->objId)];
    s32 roll = Rand_Range(100);
    u8 * __ptr32 __uptr prof = gBtlAi->data->profile[ai->type];
    u8 * __ptr32 __uptr lo = prof + 0x2AC;
    u8 * __ptr32 __uptr hi = prof + 0x56C;
    s32 val[2];
    s32 a;
    s32 b;

    switch (seq->timer) {
    case 1:
        a = BtlAi_ScaleByLevel(ai->level, lo[4], hi[4]);
        b = BtlAi_ScaleByLevel(ai->level, lo[3], hi[3]);
        val[0] = BtlCharApi_GetClashCountB(ai->objId);
        val[1] = BtlCharApi_GetClashCountB((gPortTarget[ai->objId]));
        break;
    case 2:
        a = BtlAi_ScaleByLevel(ai->level, lo[6], hi[6]);
        b = BtlAi_ScaleByLevel(ai->level, lo[5], hi[5]);
        val[0] = BtlCharApi_GetClashCountA(ai->objId);
        val[1] = BtlCharApi_GetClashCountA((gPortTarget[ai->objId]));
        break;
    default:
        return 1;
    }
    if (!(val[0] > val[1])) {
        a = b;
    }
    if (roll < a) {
        seq->step = (seq->step + 1) % 4;
    }
    switch (seq->timer) {
    case 1:
        if (cls == 0x20) {
            break;
        }
        return 1;
    case 2:
        if (BtlCharApi_IsInClashA(ai->objId)) {
            break;
        }
        return 1;
    default:
        return 0;
    }
    return 0;
}


s32 BtlAiStep_Unk15(BtlAiWork *ai) {
    BtlAiPlan * __ptr32 __uptr plan = &ai->plan;
    s32 busy = BtlAiStep_ReachClass(ai);
    BtlAiChrMoves * __ptr32 __uptr p = BtlCharApi_GetMoveTable(ai->objId);
    s32 step;
    BtlAiSeq * __ptr32 __uptr seq;

    seq = &ai->seq;
    step = seq->step;
    if ((u32)step >= 2) {
        return 1;
    }
    if (busy != 0) {
        return 1;
    }
    if (p->unk9E[step] == 4) {
        seq->flags |= 0x400;
    }
    switch (p->unk10[step]) {
    case 0xC:
    case 0x33:
    case 0x37:
        if (BtlCharApi_IsMoveSlotActive(ai->objId, step) != 0) {
            return 1;
        }
        break;
    }
    plan->cooldown = 300;
    return 0;
}


s32 BtlAiStep_WaitNear2(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    BtlAiMoveWork * __ptr32 __uptr move = &ai->move;

    seq->timer++;
    if (seq->timer > 60) {
        return 1;
    }
    if (move->dist[1] + move->dist[1] < gBtlAi->dist) {
        return 0;
    }
    return 1;
}
# 1297 "/tmp/mega-install13/src/battle/btl_ai_seq.c"
s32 BtlAiStep_FireSkill(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    BtlAiPlan * __ptr32 __uptr plan = &ai->plan;
    BtlAiChrSkills * __ptr32 __uptr p = BtlCharApi_GetSkillTable(ai->objId);
    BtlAiActTable * __ptr32 __uptr act = gBtlAi->data->act;
    s32 busy = BtlAiStep_ReachClass(ai);
    f32 rate = BtlCharApi_GetUnkE44B(ai->objId);
    u32 * __ptr32 __uptr top = &(*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC)).id;
    s32 action[2];
    s8 cls[2];
    BtlAiActBody * __ptr32 __uptr tbl;
    s8 kind;
    u8 uc;

    if (plan->unk8 == -1) {
        return 1;
    }
    action[0] = BtlCharApi_GetUnk974(ai->objId);
    action[1] = BtlCharApi_GetUnk974((gPortTarget[ai->objId]));
    tbl = (BtlAiActBody * __ptr32 __uptr )((u8 * __ptr32 __uptr )act + 8);
    cls[0] = tbl->actClass[action[0]];
    cls[1] = tbl->actClass[action[1]];
    if (busy == 0 && !(seq->flags & 0x1000)) {
        if (seq->flags & 0x40) {
            if (p->cost[plan->unk8] > BtlSide_GetKi(ai->objId)) {
                return 1;
            }
            seq->flags = (seq->flags ^ 0x800) & ~0x40;
        }
    } else {
        seq->flags |= 0x1000;
        if (*top == 0x3F) {
            return 1;
        }
        seq->unk58 = 0;
        if (!(p->unk165[plan->unk8] == 5 && BtlChar_IsStage4Or27() != 0)) {
            goto tail;
        }
        if (cls[0] != 0x16) {
            return 1;
        }
        seq->step = 3;
        if (BtlCharApi_TestPoseBit80(ai->objId, 1) == 0) {
            seq->step = 2;
            return 0;
        }
    }
    return 0;
tail:
    kind = p->unk13E[plan->unk8];
    if (kind == 2) {
        if (cls[0] != 0x16) {
            return 1;
        }
        uc = cls[1];
        if (cls[1] == kind) {
            return 0;
        }
        if (cls[1] != 0x1C) {
            if (cls[1] != cls[0] && cls[1] != 0x17) {
                if (cls[1] == 0x19) {
                    return 1;
                }
                if (cls[1] == 0x18) {
                    return 1;
                }
                if ((u32)(uc - 0xF) < 3) {
                    return 1;
                }
                if ((s32)(rate * 0xc80000p-17f) < seq->timer) {
                    return 0;
                }
            }
        }
    }
    return 1;
}


s32 BtlAiStep_Unk18(BtlAiWork *ai) {
    s32 near[5] = { 15, 7, 5, 3, 3 };
    s32 far[5] = { 15, 10, 7, 5, 3 };
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 dist = BtlCharApi_GetHp(ai->objId);
    s32 t = seq->timer;

    seq->step = 1;
    seq->timer = t - 1;
    if ((u32)(t - 2) >= 15) {
        if (dist < 10000) {
            seq->timer = near[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        } else {
            seq->timer = far[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        }
        seq->step = 0;
    }
    return BtlAiStep_NotHit(ai);
}


s32 BtlAiStep_Unk19(BtlAiWork *ai) {
    s32 near[5] = { 15, 7, 5, 3, 3 };
    s32 far[5] = { 15, 10, 7, 5, 3 };
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 dist = BtlCharApi_GetHp(ai->objId);
    s32 t = seq->timer;

    seq->step = 1;
    seq->timer = t - 1;
    if ((u32)(t - 2) >= 15) {
        if (dist < 10000) {
            seq->timer = near[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        } else {
            seq->timer = far[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        }
        seq->step = 0;
    }
    return BtlCharApi_GetStunTimer(ai->objId) < 1;
}


s32 BtlAiStep_Unk20(BtlAiWork *ai) {
    return BtlCharApi_IsOppSkillFlag4(ai->objId) == 0;
}


s32 BtlAiStep_Unk21(BtlAiWork *ai) {
    s32 near[5] = { 15, 7, 5, 3, 3 };
    s32 far[5] = { 15, 10, 7, 5, 3 };
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 dist = BtlCharApi_GetHp(ai->objId);
    s32 t = seq->timer;

    seq->step = 1;
    seq->timer = t - 1;
    if ((u32)(t - 2) >= 15) {
        if (dist < 10000) {
            seq->timer = near[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        } else {
            seq->timer = far[((ai)->level < 0 ? 0 : (ai)->level / 6)];
        }
        seq->step = 0;
    }
    return BtlCharApi_TestFlagBE(ai->objId) == 0;
}


s32 BtlAiStep_WaitNear3(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    BtlAiMoveWork * __ptr32 __uptr move = &ai->move;

    seq->timer++;
    if (seq->timer > 60) {
        return 1;
    }
    if (move->dist[1] * 0xc00000p-22f < gBtlAi->dist) {
        return 0;
    }
    return BtlAiStep_ReachClass(ai);
}


s32 BtlAiStep_Unk23(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 busy = BtlAiStep_ReachClass(ai);
    BtlAiChrSkills * __ptr32 __uptr p = BtlCharApi_GetSkillTable(ai->objId);
    s8 cls = gBtlAi->data->act->actClass[BtlCharApi_GetUnk974(ai->objId)];
    s32 n;

    if (busy == 0) {
        return 0;
    }
    if (BtlChar_IsStage4Or27() == 0) {
        return 1;
    }
    switch (seq->unk7C) {
    case 0x32:
        n = 7;
        break;
    case 0x2A:
        n = 4;
        break;
    case 0x24:
        n = 2;
        break;
    case 0x35:
        n = 8;
        break;
    case 0x26:
        n = 6;
        break;
    case 0x22:
        n = 1;
        break;
    case 0x2B:
        n = 5;
        break;
    case 0x29:
        n = 3;
        break;
    case 0x2D:
    case 0x2E:
        n = 0;
        break;
    default:
        return 0;
    }
    if (p->unk165[BtlCharApi_GetParamByte8F(ai->objId, n)] != 5) {
        return 1;
    }
    seq->step = 0;
    if (BtlCharApi_TestPoseBit80(ai->objId, 1) == 0) {
        seq->step = 1;
    }
    return cls == 0;
}




void BtlAi_RunInstant(BtlAiWork *ai) {
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;

    switch ((*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC)).arg) {
    case 0:
        BtlCharApi_MarkIncomingBlast(ai->objId);
        break;
    case 1:
        seq->flags |= 0x80;
        break;
    case 2:
        BtlAi_NoteOpponent(ai, 0x20000);
        break;
    }
}


void BtlAi_RunSeq(BtlAiWork *ai) {
    BtlAiOutput * __ptr32 __uptr out = &ai->out;
    BtlAiSeq * __ptr32 __uptr seq = &ai->seq;

    BtlAiPad_Clear(out, 1);
    if (seq->depth > 0) {
        switch ((*(BtlAiSeqEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(seq) + ((seq)->depth << 3) + 0xC)).id) {
        case 3:
            BtlAi_RunInstant(ai);
            seq->depth--;
            break;
        case 7:
            BtlAiMove_Dispatch(ai);
            break;
        case 0x19:
            BtlAiCombo_Dispatch(ai);
            break;
        case 0x1A:
            BtlAiFollow_Dispatch(ai);
            break;
        case 0x36:
            BtlAiAct36_Dispatch(ai);
            break;
        default:
            ((__typeof__(*(gBtlAiStateFuncs[seq->phase])) *)(gBtlAiStateFuncs[seq->phase]))(ai);
            break;
        }
        BtlAiPad_EndFrame(out);
    }
}


void BtlAi_SendInput(BtlAiWork *ai) {

    {extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),Battle_GetMode(void),Port_ModesFight(void),BtlAiMgr_GetFrame(void);
     extern void *BtlChar_Get(int),*BtlMember_GetActive(void*);extern int BtlChar_TestFlag(void*,int);
     int behavior=Port_Setting("training_cpu_behavior",1);
     if(!Port_NetActive()&&!BattleReplay_IsActive()&&(Battle_GetMode()==6||Port_ModesFight()==3)){
      void * __ptr32 __uptr c=BtlChar_Get(ai->objId);int * __ptr32 __uptr g=c?(int* __ptr32 __uptr )((char* __ptr32 __uptr )BtlMember_GetActive(c)+0x40):0;unsigned buttons=0;
      if(!g||g[0]<=0)return;
      if(Port_Setting("training_refill_ki",0)&&behavior!=4)g[3]=g[4];
      if(Port_Setting("training_refill_stocks",0))g[5]=g[6];
      if(behavior==1){BtlCharApi_SetInjectedInput(ai->objId,ai->out.buttons,ai->out.stickX,ai->out.stickY);return;}
      if(behavior>=2){int beat=BtlAiMgr_GetFrame()%30;
       if(behavior==4&&!BtlChar_TestFlag(c,6))buttons=0x200;
       else if(g[3]<g[4]/2)buttons=0x200;
       else if(beat<15)buttons=0x200|(behavior==3?2:4)|(behavior==4?0x20:0);
      }
      BtlCharApi_SetInjectedInput(ai->objId,buttons,0,0);return;
     }
    }





    {extern void Port_CpuInputOverlay(int,unsigned*,float*,float*);
     unsigned buttons=ai->out.buttons;float sx=ai->out.stickX,sy=ai->out.stickY;
     Port_CpuInputOverlay(ai->objId,&buttons,&sx,&sy);
     BtlCharApi_SetInjectedInput(ai->objId,buttons,sx,sy);return;}

    BtlCharApi_SetInjectedInput(ai->objId, ai->out.buttons, ai->out.stickX, ai->out.stickY);
}



s32 BtlAi_ScaleByLevel(s32 level, s32 lo, s32 hi) {
    if (level < 0) {
        level = 0;
    }
    return lo + (s32)((f32)(hi - lo) / 0xe80000p-19f * (f32)level + 0xa3d70ap-30f);
}
