# 1 "/src/src/battle/btl_ai_act.c"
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
# 1 "/src/src/battle/btl_ai_act.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_ai_act.c" 2





extern s32 gPortTarget[];





# 1 "include/battle/btl_ai_act.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_ai_act.h" 2
# 15 "include/battle/btl_ai_act.h"
typedef struct AiActVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) AiActVec;


typedef struct AiActEntry {
               s32 id;
               s8 arg;
               u8 pad05[3];
} AiActEntry;


typedef struct AiActSeq {
               s32 flags;

               s32 depth;
               s32 phase;
               s32 unk0C[2];
               AiActEntry stack[8];
               u8 unk54[0x44];
} AiActSeq;


typedef struct AiActMove {
                f32 dist[5];
                u8 unk014[0x148];
                s32 flags;
                AiActVec lastPos;
                s32 stillTimer;

                s32 stuckTimer;
                u8 unk178[8];
} AiActMove;


typedef struct AiActAtk {
               s32 hold;
               s32 press;
               f32 charge;
               s32 state;
               s32 flags;
               s32 waitTimer;
               s32 idleTimer;
               s32 oppKind;

               s32 step;
               s32 choice;
} AiActAtk;






typedef struct AiActPad {
               s32 buttons;
               f32 stickX;
               f32 stickY;
               s32 mark[14];


               s32 flip;
               f32 accX;
               f32 accY;
               s32 unk50;
               s32 timer;
} AiActPad;


typedef struct AiActStatus {
               u64 flags;
               s32 downTimer;
               s32 oppClass;
               s32 oppAction;
               s32 react;

               s32 timer18;
               s32 timer1C;
               s32 timer20;
               f32 unk24;
} AiActStatus;


typedef struct AiActSide {
                s32 side;
                s32 aiType;
                s32 cpuLevel;
                u8 unk00C[0x0C];
                u8 * __ptr32 __uptr param;
                u8 unk01C[0x0C];
                AiActSeq act;
                AiActMove move;
                AiActAtk atk;
                AiActPad pad;
                AiActStatus st;
                u8 unk2E8[0x238];
} AiActSide;


typedef struct AiActTables {
                u8 unk000[0x288];
                u16 actFlags[0x80];
                s8 stateClass[0x200];
                u8 stateFlags[1];
} AiActTables;


typedef struct AiActTables8 {
                u8 unk000[0x380];
                u8 stateClass[0x200];
                u8 stateFlags[1];
} AiActTables8;

typedef struct AiActData {
               s32 size[0x29];
               AiActTables * __ptr32 __uptr tables;
               void * __ptr32 __uptr rules[8];
               u8 * __ptr32 __uptr typeTbl[32];
} AiActData;
# 145 "include/battle/btl_ai_act.h"
typedef struct AiActMgr {
                AiActData * __ptr32 __uptr data;
                f32 dist;
                f32 radiusSum;
                s32 sight;
                AiActSide side[16];
                s32 frame;
                s32 flags;
                u8 padA58[8];
} AiActMgr;
# 172 "include/battle/btl_ai_act.h"
typedef void (* __ptr32 __uptr AiActPhaseFunc)(AiActSide *s);

void BtlAiMove_Dispatch(AiActSide *s);
void BtlAiPad_Clear(AiActPad *pad, s32 keep);
void BtlAiPad_AddButtons(AiActPad *pad, s32 bits);
void BtlAiPad_TrackStill(AiActSide *s);
void BtlAiPad_Set(AiActSide *s, s32 hold, s32 press, s32 once, s16 special, f32 x, f32 y);
void BtlAiPad_EndFrame(AiActPad *pad);
void BtlAiAtk_Reset(s32 side, AiActAtk *atk);
f32 BtlAiAtk_RollCharge(AiActSide *s, s8 base, s8 range);
void BtlAiAtk_SetInput(AiActSide *s, u32 kind);
s32 BtlAiAtk_PickOption(AiActSide *s, s8 *lo, s8 *hi);
s32 BtlAiAtk_PickLastStep(AiActSide *s, s8 *lo, s8 *hi);
void BtlAiCombo_Init(AiActSide *s);
void BtlAiCombo_Start(AiActSide *s);
void BtlAiAtk_Run(AiActSide *s);
void BtlAiAtk_End(AiActSide *s);
void BtlAiCombo_Dispatch(AiActSide *s);
void BtlAiFollow_Init(AiActSide *s);
void BtlAiFollow_Start(AiActSide *s);
void BtlAiFollow_End(AiActSide *s);
void BtlAiFollow_Dispatch(AiActSide *s);
void BtlAiAct36_Init(AiActSide *s);
void BtlAiAct36_Start(AiActSide *s);
void BtlAiAct36_Dispatch(AiActSide *s);
s32 BtlAiSense_GetRange(AiActSide *s);
s32 BtlAiSense_CheckBit56(AiActSide *s);
s32 BtlAiSense_CheckBit57(AiActSide *s);
s32 BtlAiSense_CheckBit58(AiActSide *s);
s32 BtlAiSense_CheckBit60(AiActSide *s);
s32 BtlAiSense_CheckBit61(AiActSide *s);
s32 BtlAiSense_IsBehindOpponent(AiActSide *s);
s32 BtlAiSense_CheckBit32(AiActSide *s);
s32 BtlAiSense_CheckSwitch(AiActSide *s);
s32 BtlAiSense_CheckAct10(AiActSide *s);
s32 BtlAiSense_Basic(AiActSide *s);
void BtlAiSense_NoteOppState(AiActSide *s);
s32 BtlAiSense_IsBusy(AiActSide *s);
s32 BtlAiSense_CheckBit49(AiActSide *s);
s32 BtlAiSense_CheckBit50(AiActSide *s);
s32 BtlAiSense_CheckBit51(AiActSide *s);
s32 BtlAiSense_CheckBit43(AiActSide *s);
s32 BtlAiSense_CheckBit40(AiActSide *s);
s32 BtlAiSense_CheckBit41(AiActSide *s);
s32 BtlAiSense_CheckBit28(AiActSide *s);
s32 BtlAiSense_CheckBit29(AiActSide *s);
s32 BtlAiSense_CheckBit35(AiActSide *s);
s32 BtlAiSense_CheckBit31(AiActSide *s);
s32 BtlAiSense_CheckBit33(AiActSide *s);
s32 BtlAiSense_CheckBit34(AiActSide *s);
s32 BtlAiSense_CheckBit36(AiActSide *s);
s32 BtlAiSense_CheckBit37(AiActSide *s);
s32 BtlAiSense_CheckBit38(AiActSide *s);
s32 BtlAiSense_CheckBit39(AiActSide *s);
void BtlAiSense_Reactions(AiActSide *s);
s32 BtlAiSense_IsSteep(AiActSide *s);
void BtlAiSense_Derived(AiActSide *s);
void BtlAiSense_Update(AiActSide *s);
# 14 "/src/src/battle/btl_ai_act.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 15 "/src/src/battle/btl_ai_act.c" 2
# 48 "/src/src/battle/btl_ai_act.c"
typedef struct AiActPrm {
    u8 bit0 : 1;
    u8 bit1 : 1;
} AiActPrm;

typedef struct AiActRow {
    s8 v[3];
} AiActRow;

extern AiActMgr * __ptr32 __uptr gBtlAi;
extern AiActPhaseFunc gBtlAiMovePhases[4];
extern AiActPhaseFunc gBtlAiComboPhases[4];
extern AiActPhaseFunc gBtlAiFollowPhases[4];
extern AiActPhaseFunc gBtlAiAct36Phases[4];




static const AiActRow sAiActChargeRows[8] = {
    { { 0, 0, 12 } }, { { 10, 3, 12 } }, { { 10, 3, 12 } }, { { 0, 0, 0 } },
    { { 10, 3, 12 } }, { { 0, 0, 12 } }, { { 10, 3, 12 } }, { { 0, 0, 0 } },
};

extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern void Vec3_Sub(AiActVec *dst, AiActVec *a, AiActVec *b);
extern void Vec3_Normalize(AiActVec *dst, AiActVec *src);
extern f32 Vec3_Length(AiActVec *v);
extern f32 Vec3_Dot(AiActVec *a, AiActVec *b);
extern f32 Vec3_Dist(AiActVec *a, AiActVec *b);

extern s32 BtlSeq_GetState(void);
extern s32 BtlAi_ScaleByLevel(s32 level, s32 lo, s32 hi);
extern s32 BtlAiSeq_IsInterrupted(AiActSide *s, s32 actionId);


extern s32 BtlCharApi_GetUnk974(s32 objId);
extern u64 BtlCharApi_GetUnk1288(s32 objId);
extern s32 BtlCharApi_CheckUnkCAC(s32 objId);
extern s32 BtlCharApi_GetParamByte84(s32 objId, u32 n);
extern s32 BtlCharApi_GetParamByte8A(s32 objId);
extern s32 BtlCharApi_GetParamByte8D(s32 objId);
extern s32 BtlCharApi_TestFlag05(s32 objId);
extern void BtlCharApi_GetPos(s32 objId, AiActVec *out);
extern void BtlCharApi_GetRot(s32 objId, AiActVec *out);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern f32 BtlCharApi_GetChargeRate(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern s32 BtlCharApi_IsUnkCACPaired(s32 objId);
extern s32 BtlCharApi_GetAction(s32 objId);
extern s32 BtlCharApi_GetBlastShots(s32 objId);
extern s32 BtlCharApi_GetBlastRoom(s32 objId);
extern s32 BtlCharApi_GetBlastRoomB(s32 objId);
extern s32 BtlCharApi_TestFlag66(s32 objId);
extern s32 BtlCharApi_FindIncomingBlast(s32 objId, s32 mode);
extern f32 BtlCharApi_GetTechniqueProgress(s32 objId);
extern u32 BtlCharApi_GetAttackAttr(s32 objId);
extern s32 BtlCharApi_GetHp(s32 objId);
extern s32 BtlCharApi_GetHpMax(s32 objId);
extern s32 BtlCharApi_CanTransform(s32 objId);
extern s32 BtlCharApi_CanFuse(s32 objId);
extern s32 BtlCharApi_CanSwitch(s32 objId);
extern s32 BtlCharApi_IsUnk1070Set(s32 objId);
extern s32 BtlCharApi_GetTransformCost(s32 objId);
extern s32 BtlCharApi_IsChangingForm(s32 objId);
extern s32 BtlCharApi_GetParamFlags(s32 objId);
extern s32 BtlCharApi_GetOppSkillKind(s32 objId);
extern s32 BtlCharApi_IsOppSkillFlag4(s32 objId);
extern s32 BtlCharApi_GetOppMoveKind(s32 objId);
extern s32 BtlCharApi_GetStunTimer(s32 objId);
extern s32 BtlCharApi_GetPromptButtons(s32 objId);
extern s32 BtlCharApi_GetUnk1290(s32 objId);
extern s32 BtlCharApi_IsUnk106CLow(s32 objId);
extern s32 BtlCharApi_GetArmorBreakLevel(s32 objId);
extern s32 BtlCharApi_GetParamByte2(s32 objId);
extern s32 BtlCharApi_TestFlagBE(s32 objId);
extern s32 BtlSide_GetKi(s32 side);
extern s32 BtlSide_GetBlast(s32 side);
extern s32 BtlSide_IsPoweredUp(s32 side);
# 142 "/src/src/battle/btl_ai_act.c"
void BtlAiMove_Dispatch(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;

    if (act->depth > 0 && BtlAiSeq_IsInterrupted(s, ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id)) {
        act->depth = 0;
        return;
    }
    ((__typeof__(*(gBtlAiMovePhases[act->phase])) *)(gBtlAiMovePhases[act->phase]))(s);
}


void BtlAiPad_Clear(AiActPad *pad, s32 keep) {
    s32 i;

    if (keep == 0) {
        for (i = 15; i >= 0; i--) {
            pad->mark[i] = 0;
        }
        pad->flip = 0;
        pad->timer = 0;
    }
    pad->buttons = 0;
    pad->stickX = 0x0p0f;
    pad->stickY = 0x0p0f;
    pad->accX = 0x0p0f;
    pad->accY = 0x0p0f;
}


void BtlAiPad_AddButtons(AiActPad *pad, s32 bits) {
    if (bits & 0x0001) {
        pad->buttons |= 1;
    }
    if (bits & 0x0002) {
        pad->buttons |= 2;
    }
    if (bits & 0x0004) {
        pad->buttons |= 4;
    }
    if (bits & 0x0008) {
        pad->buttons |= 8;
    }
    if (bits & 0x0010) {
        pad->buttons |= 0x10;
    }
    if (bits & 0x0020) {
        pad->buttons |= 0x20;
    }
    if (bits & 0x0040) {
        pad->buttons |= 0x40;
    }
    if (bits & 0x0080) {
        pad->buttons |= 0x80;
    }
    if (bits & 0x0100) {
        pad->buttons |= 0x4000;
    }
    if (bits & 0x0200) {
        pad->buttons |= 0x200;
    }
    if (bits & 0x0800) {
        pad->buttons |= 0x800;
    }
    if (bits & 0x1000) {
        pad->buttons |= 0x1000;
    }
    if (bits & 0x2000) {
        pad->buttons |= 0x2000;
    }
}



void BtlAiPad_TrackStill(AiActSide *s) {
    AiActVec pos;
    AiActVec d;
    AiActMove * __ptr32 __uptr m = &s->move;
    f32 len;

    if (s->pad.buttons & 0x1802) {
        BtlCharApi_GetPos(s->side, &pos);
        Vec3_Sub(&d, &pos, &m->lastPos);
        len = Vec3_Length(&d);
        if (len < BtlCharApi_GetRadius(s->side)) {
            if (++m->stillTimer > 30) {
                m->flags |= 1;
            }
        }
        m->lastPos = pos;
    } else {
        m->stillTimer = 0;
        m->flags &= ~1;
    }
}


void BtlAiPad_Set(AiActSide *s, s32 hold, s32 press, s32 once, s16 special, f32 x, f32 y) {
    AiActPad * __ptr32 __uptr pad = &s->pad;
    s32 i;

    for (i = 0; i < 14; i++) {
        if (!(pad->mark[i] & 2)) {
            s32 bits = once & (1 << i);

            if (bits) {
                BtlAiPad_AddButtons(pad, bits);
                pad->mark[i] |= 2;
            }
        }
        if (!(pad->mark[i] & 1)) {
            BtlAiPad_AddButtons(pad, press & (1 << i));
        }
        BtlAiPad_AddButtons(pad, hold & (1 << i));
    }
    if ((hold & 0x600) == 0x600 && (press & 0x2000)) {
        pad->buttons = 0x8000;
    }
    switch (special) {
    case 1:
        if (!(pad->flip & 1)) {
            pad->buttons = 0x10000;
        } else {
            pad->buttons = 0x40000;
        }
        break;
    case 2:
        if (!(pad->flip & 1)) {
            pad->buttons = 0x20000;
        } else {
            pad->buttons = 0x40000;
        }
        break;
    case 3:
        if (!(pad->mark[3] & 4)) {
            pad->timer = 2;
            pad->mark[3] |= 4;
            pad->buttons &= ~8;
        }
        break;
    }
    pad->stickX = (pad->accX + x) * 0x800000p-24f;
    pad->stickY = (pad->accY + y) * 0x800000p-24f;
    pad->accX = pad->stickX;
    pad->accY = pad->stickY;
    BtlAiPad_TrackStill(s);
}


void BtlAiPad_EndFrame(AiActPad *pad) {
    s32 i;

    if (pad->timer > 0) {
        pad->timer--;
    }
    for (i = 0; i < 14; i++) {
        pad->mark[i] ^= 1;
    }
    pad->flip ^= 1;
}


void BtlAiAtk_Reset(s32 side, AiActAtk *atk) {
    atk->hold = 0;
    atk->press = 0;
    atk->charge = 0x0p0f;
    atk->state = BtlCharApi_GetUnk974(side);
    atk->flags &= ~7;
    atk->waitTimer = 15;
    atk->idleTimer = 15;
}




f32 BtlAiAtk_RollCharge(AiActSide *s, s8 base, s8 range) {
    s32 roll = Rand_Range(100);
    s32 chance[5] = { 10, 20, 30, 40, 50 };
    AiActSide * __ptr32 __uptr opp = &gBtlAi->side[(gPortTarget[s->side])];
    s32 kind = opp->atk.oppKind;
    f32 ret = 0x0p0f;
    s32 thr;

    if (kind == 2) {
        thr = chance[s->cpuLevel < 0 ? 0 : s->cpuLevel / 6] + 20;
    } else {
        thr = chance[s->cpuLevel < 0 ? 0 : s->cpuLevel / 6];
    }
    if (roll < thr) {
        if (kind == 2) {
            if ((s32)Rand_Range(100) < thr) {
                if (range > 0) {
                    ret = 0x800000p-23f;
                } else {
                    ret = 0x0p0f;
                }
            } else {
                ret = 0x8cccccp-23f;
            }
        } else {
            ret = base * 0xccccccp-27f;
        }
    } else if (range != 0) {
        ret = (s32)Rand_Range(range) * 0xccccccp-27f;
    }
    return ret;
}



void BtlAiAtk_SetInput(AiActSide *s, u32 kind) {
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    s32 action = BtlCharApi_GetAction(s->side);
    s32 state = BtlCharApi_GetUnk974(s->side);
    s32 row = 0;
    u8 bit = s->param[0] & 1;
    f32 t;

    if ((u32)(state - 0x37) < 4 || (u32)(state - 0x3C) < 4) {
        row = BtlCharApi_GetParamByte84(s->side, state < 0x3C ? state - 0x37 : state - 0x3C);
    } else if (state == 0x1B) {
        if (kind == 0) {
            if (action == 0x1F) {
                row = BtlCharApi_GetParamByte8D(s->side) / 2;
            } else {
                row = BtlCharApi_GetParamByte8A(s->side) / 2;
            }
        }
    } else {
        return;
    }
    switch (kind) {
    case 0:
        atk->charge = BtlAiAtk_RollCharge(s, sAiActChargeRows[row].v[bit], sAiActChargeRows[row].v[2]);
        if (atk->charge != 0x0p0f) {
            atk->hold |= 0x0004;
        } else {
            atk->press |= 0x0004;
        }
        break;
    case 1:
    case 2:
        t = BtlAiAtk_RollCharge(s, sAiActChargeRows[0].v[bit], sAiActChargeRows[0].v[2]);
        atk->charge = t;
        atk->hold |= kind == 1 ? 0x0010 : 0x0020;
        if (t == 0x0p0f) {
            atk->press |= 0x0004;
        } else {
            atk->hold |= 0x0004;
        }
        break;
    case 3:
        atk->charge = BtlAiAtk_RollCharge(s, sAiActChargeRows[6].v[bit], sAiActChargeRows[6].v[2]);
        if (atk->charge == 0x0p0f) {
            atk->charge = 0xccccccp-27f;
        }
        atk->hold |= 0x0008;
        {
            s32 dir = Rand_Range(4);

            atk->hold |= 1 << (dir + 4);
        }
        break;
    case 4:
        atk->hold |= 0x0001;
        break;
    case 5:
        atk->press |= 0x0001;
        atk->hold |= Rand_Range(2) == 0 ? 0x0040 : 0x0080;
        break;
    case 6:
        atk->press |= 0x0002;
        break;
    case 7:
        atk->flags |= 1;
        atk->hold |= 0x0010;
        atk->press |= 0x0002;
        break;
    case 8:
        atk->press |= 0x0002;
        atk->hold |= Rand_Range(2) == 0 ? 0x0040 : 0x0080;
        break;
    }
}



s32 BtlAiAtk_PickOption(AiActSide *s, s8 *lo, s8 *hi) {
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 state = BtlCharApi_GetUnk974(s->side);
    s32 step = state < 0x3C ? state - 0x37 : state - 0x3C;
    s32 roll = Rand_Range(100) + 1;
    s32 sum;

    atk->choice = -1;
    lo += step * 12;
    hi += step * 12;
    sum = BtlAi_ScaleByLevel(s->cpuLevel, lo[0], hi[0]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 0);
        atk->choice = 0;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[1], hi[1]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 1);
        atk->choice = 1;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[2], hi[2]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 2);
        atk->choice = 2;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[3], hi[3]);
    if (sum >= roll) {
        atk->choice = 3;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[4], hi[4]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 3);
        atk->choice = 4;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[5], hi[5]);
    if (sum >= roll) {
        atk->choice = 5;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[6], hi[6]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 5);
        atk->choice = 6;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[7], hi[7]);
    if (sum >= roll) {
        if (st->flags & 0x2000000000000000) {
            BtlAiAtk_SetInput(s, 3);
        } else {
            BtlAiAtk_SetInput(s, 6);
        }
        atk->choice = 7;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[8], hi[8]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 7);
        atk->choice = 8;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[9], hi[9]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 8);
        atk->choice = 9;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[10], hi[10]);
    if (sum >= roll) {
        atk->choice = 10;
        atk->flags |= 2;
        return 1;
    }
    atk->choice = 11;
    return 0;
}



s32 BtlAiAtk_PickLastStep(AiActSide *s, s8 *lo, s8 *hi) {
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    s32 roll = Rand_Range(100) + 1;
    s32 sum;

    sum = BtlAi_ScaleByLevel(s->cpuLevel, lo[0], hi[0]);
    if (sum >= roll) {
        act->phase = 0;
        e->id = 0x21;
        e->arg = 0;
        act->depth = 1;
        return 1;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[1], hi[1]);
    if (sum >= roll) {
        atk->press |= 0x0002;
        return 1;
    }
    return 0;
}


void BtlAiCombo_Init(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974(s->side)];

    BtlAiPad_Set(s, 0, 0x0008, 0, 0, 0x0p0f, 0x0p0f);
    if ((u32)(cls - 13) < 2) {
        act->phase = 1;
        BtlAiCombo_Start(s);
    }
}




void BtlAiCombo_Start(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    s32 picked = 0;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];
    AiActSeq * __ptr32 __uptr act = &s->act;
    s32 step;

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    step = state[0] < 0x3C ? state[0] - 0x37 : state[0] - 0x3C;
    BtlAiAtk_Reset(s->side, atk);
    atk->oppKind = 0;
    atk->step = step;
    if (!((u32)((u8)cls[0] - 13) < 2)) {
        act->phase = 3;
        BtlAiAtk_End(s);
        return;
    }
    if (step == 4) {
        if (cls[0] == 13) {
            BtlAiAtk_PickLastStep(s, (s8 * __ptr32 __uptr )s->param + 0x44, (s8 * __ptr32 __uptr )s->param + 0x13C);
        }
        if (e->id == 0x21) {
            return;
        }
    } else {
        if (cls[1] == 0x1A) {
            atk->oppKind = 2;
            picked = BtlAiAtk_PickOption(s, (s8 * __ptr32 __uptr )s->param + 0x88, (s8 * __ptr32 __uptr )s->param + 0x180);
        } else if ((u8)(cls[1] - 13) < 2) {
            atk->oppKind = 1;
            picked = BtlAiAtk_PickOption(s, (s8 * __ptr32 __uptr )s->param + 0xB8, (s8 * __ptr32 __uptr )s->param + 0x1B0);
        } else if (cls[0] == 13) {
            picked = BtlAiAtk_PickOption(s, (s8 * __ptr32 __uptr )s->param + 0x14, (s8 * __ptr32 __uptr )s->param + 0x10C);
        } else if (cls[0] == 14) {
            picked = BtlAiAtk_PickOption(s, (s8 * __ptr32 __uptr )s->param + 0x50, (s8 * __ptr32 __uptr )s->param + 0x148);
        }
        if (picked == 0) {
            atk->press |= 0x0008;
        }
    }
    act->phase = 2;
    BtlAiPad_Clear(&s->pad, 0);
}




void BtlAiAtk_Run(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state = BtlCharApi_GetUnk974(s->side);
    f32 held = BtlCharApi_GetChargeRate(s->side);
    AiActEntry * __ptr32 __uptr e = ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC));
    s32 cls = tbl->stateClass[state];

    BtlAiPad_Clear(&s->pad, 1);
    if (atk->flags & 2) {
        if (cls != 0) {
            return;
        }
        if (--atk->idleTimer >= 0) {
            return;
        }
        act->phase = 3;
        return;
    }
    if (state != atk->state) {
        if (atk->hold & (0x0004 | 0x0008)) {
            if (atk->charge <= held || cls == 0) {
                atk->hold = 0;
            }
            if (cls == 8) {
                act->phase = 3;
            }
        } else if (atk->flags & 1) {
            if (cls == 11) {
                act->phase = 3;
            }
        } else {
            if (e->id == 0x1A) {
                act->phase = 3;
            } else {
                act->phase = 1;
            }
            return;
        }
    } else if (atk->waitTimer > 0) {
        atk->waitTimer--;
    } else {
        act->phase = 3;
    }
    BtlAiPad_Set(s, atk->hold, atk->press, 0, 0, 0x0p0f, 0x0p0f);
}


void BtlAiAtk_End(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;

    act->depth = 0;
    act->phase = 0;
}


void BtlAiCombo_Dispatch(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;

    if (BtlAiSeq_IsInterrupted(s, ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id)) {
        act->phase = 3;
    }
    if (BtlAiSense_GetRange(s)) {
        act->phase = 3;
    }
    ((__typeof__(*(gBtlAiComboPhases[act->phase])) *)(gBtlAiComboPhases[act->phase]))(s);
}


void BtlAiFollow_Init(AiActSide *s) {
    s->act.phase = 1;
    BtlAiFollow_Start(s);
}




void BtlAiFollow_Start(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    s32 roll = Rand_Range(100) + 1;
    s32 action = BtlCharApi_GetAction(s->side);
    s32 dir = Rand_Range(3);
    s8 * __ptr32 __uptr hi;
    s8 * __ptr32 __uptr lo;
    s32 sum;

    if (action == 0x1F) {
        lo = (s8 * __ptr32 __uptr )s->param + 0x48;
        hi = (s8 * __ptr32 __uptr )s->param + 0x140;
    } else {
        lo = (s8 * __ptr32 __uptr )s->param + 0x80;
        hi = (s8 * __ptr32 __uptr )s->param + 0x178;
    }
    BtlAiAtk_Reset(s->side, atk);
    act->phase = 2;
    BtlAiPad_Clear(&s->pad, 0);
    sum = BtlAi_ScaleByLevel(s->cpuLevel, lo[0], hi[0]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 0);
        return;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[1], hi[1]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 1);
        return;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[2], hi[2]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 2);
        return;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[3], hi[3]);
    if (sum >= roll) {
        atk->press |= 0x0008;
        if (action == 0x1F) {
            switch (dir) {
            case 0:
                atk->hold |= 0x0010;
                break;
            case 1:
                atk->hold |= 0x0020;
                break;
            }
            atk->flags |= 4;
        }
        return;
    }
    sum += BtlAi_ScaleByLevel(s->cpuLevel, lo[4], hi[4]);
    if (sum >= roll) {
        BtlAiAtk_SetInput(s, 0);
        return;
    }
    atk->press |= 0x0008;
}



void BtlAiFollow_End(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974(s->side)];
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];

    if (cls != 11) {
        if (atk->flags & 4) {
            act->phase = 0;
            e->id = 0x19;
            e->arg = 0;
            act->depth = 1;
        } else {
            act->depth = 0;
            act->phase = 0;
        }
    }
}


void BtlAiFollow_Dispatch(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;

    if (BtlAiSeq_IsInterrupted(s, ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id)) {
        act->phase = 3;
    }
    ((__typeof__(*(gBtlAiFollowPhases[act->phase])) *)(gBtlAiFollowPhases[act->phase]))(s);
}



void BtlAiAct36_Init(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974(s->side)];
    u64 w = BtlCharApi_GetUnk1288(s->side);

    BtlAiPad_Set(s, 0, 0x0004, 0, 0, 0x0p0f, 0x0p0f);
    if (!(w & 0x1000)) {
        act->phase = 3;
    } else if (cls == 0x12) {
        act->phase = 1;
        BtlAiAct36_Start(s);
    }
}




void BtlAiAct36_Start(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActAtk * __ptr32 __uptr atk = &s->atk;
    s32 roll = Rand_Range(100) + 1;
    u8 * __ptr32 __uptr param = s->param;
    s32 bit = (param[0] & 2) != 0;
    s8 * __ptr32 __uptr row;
    s32 canPress;
    s8 * __ptr32 __uptr lo;
    s32 canHold;
    s8 * __ptr32 __uptr hi;
    u64 w;

    row = (s8 * __ptr32 __uptr )param + BtlCharApi_GetBlastShots(s->side) * 2;
    lo = row + 0xE6;
    hi = row + 0x1DE;
    canPress = BtlCharApi_GetBlastRoom(s->side);
    canHold = BtlCharApi_GetBlastRoomB(s->side);
    w = BtlCharApi_GetUnk1288(s->side);
    BtlAiAtk_Reset(s->side, atk);
    act->phase = 2;
    BtlAiPad_Clear(&s->pad, 0);
    if (BtlAi_ScaleByLevel(s->cpuLevel, lo[0], hi[0]) < roll || (canPress == 0 && canHold == 0)) {
        act->phase = 3;
    } else if (BtlAi_ScaleByLevel(s->cpuLevel, lo[1], hi[1]) >= roll && canHold != 0 && (w & 0x2000)) {
        atk->charge = BtlAiAtk_RollCharge(s, sAiActChargeRows[6].v[bit], sAiActChargeRows[6].v[2]);
        atk->hold |= 0x0004;
    } else if (canPress == 0 || !(w & 0x1000)) {
        act->phase = 3;
    } else {
        atk->press |= 0x0004;
    }
}


void BtlAiAct36_Dispatch(AiActSide *s) {
    AiActSeq * __ptr32 __uptr act = &s->act;

    if (BtlAiSeq_IsInterrupted(s, ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id)) {
        act->phase = 3;
    }
    ((__typeof__(*(gBtlAiAct36Phases[act->phase])) *)(gBtlAiAct36Phases[act->phase]))(s);
}


s32 BtlAiSense_GetRange(AiActSide *s) {
    u64 flags = s->st.flags;

    if (flags & 0x10) {
        return 0;
    }
    if (flags & 0x20) {
        return 1;
    }
    if (flags & 0x40) {
        return 2;
    }
    return -1;
}




s32 BtlAiSense_CheckBit56(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 cost = BtlCharApi_GetTransformCost(s->side);
    s32 gauge = BtlSide_GetBlast(s->side);
    s32 hp = BtlCharApi_GetHp(s->side);
    f32 ratio = (f32)hp / (f32)BtlCharApi_GetHpMax(s->side);
    s32 limit = BtlAi_ScaleByLevel(s->cpuLevel, (s8)s->param[0xF], (s8)s->param[0x107]);

    if (!BtlCharApi_GetUnk1290(s->side)) {
        if (BtlCharApi_IsChangingForm(s->side)) {
            st->timer18 = 600;
            return 0;
        }
        if (--st->timer18 > 0) {
            return 0;
        }
        st->timer18 = -1;
        if ((f32)limit < ratio * 0xc80000p-17f) {
            return 0;
        }
    }
    if (!BtlCharApi_CanTransform(s->side)) {
        return 0;
    }
    if (cost == 0) {
        return 0;
    }
    if (gauge < cost) {
        return 0;
    }
    return 1;
}


s32 BtlAiSense_CheckBit57(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 hp = BtlCharApi_GetHp(s->side);
    f32 ratio = (f32)hp / (f32)BtlCharApi_GetHpMax(s->side);
    s32 limit = BtlAi_ScaleByLevel(s->cpuLevel, (s8)s->param[0xF], (s8)s->param[0x107]) + 20;

    if (BtlCharApi_IsChangingForm(s->side)) {
        st->timer1C = 600;
        return 0;
    }
    if (!BtlCharApi_CanFuse(s->side)) {
        return 0;
    }
    if (--st->timer1C > 0) {
        return 0;
    }
    st->timer1C = -1;
    if ((f32)limit < ratio * 0xc80000p-17f) {
        return 0;
    }
    return 1;
}



s32 BtlAiSense_CheckBit58(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 hp = BtlCharApi_GetHp(s->side);
    s32 gauge = BtlSide_GetKi(s->side);
    u8 * __ptr32 __uptr type = gBtlAi->data->typeTbl[s->aiType];
    s32 limit = BtlAi_ScaleByLevel(s->cpuLevel, type[0x2AD], type[0x56D]);
    s32 max;
    s32 score;
    f32 r;

    if (BtlSide_IsPoweredUp(s->side)) {
        return 0;
    }
    if (!BtlCharApi_CanSwitch(s->side)) {
        return 0;
    }
    if (--st->timer20 > 0) {
        return 0;
    }
    st->timer20 = -1;
    max = BtlCharApi_GetHpMax(s->side);
    r = (f32)hp / (f32)max;
    score = (s32)((0x800000p-23f - r) * 0x8c0000p-17f);
    r = (f32)gauge / 0xc35000p-7f;
    score += (s32)((0x800000p-23f - r) * 0xf00000p-19f);
    if (score < limit) {
        return 0;
    }
    return 1;
}


s32 BtlAiSense_CheckBit60(AiActSide *s) {
    if (BtlCharApi_GetArmorBreakLevel(s->side) < 4) {
        return 0;
    }
    return 1;
}


s32 BtlAiSense_CheckBit61(AiActSide *s) {
    return BtlCharApi_GetParamByte2((gPortTarget[s->side])) == 4;
}



s32 BtlAiSense_IsBehindOpponent(AiActSide *s) {
    AiActVec v;
    AiActVec face;
    AiActVec pos;
    AiActVec opp;
    AiActVec dir;


    if ((u32)s->side >= 16 || (u32)(gPortTarget[s->side]) >= 16) {
        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        Port_Dbg3("AI: bad side / its target / slot / targets[2]", s->side, (u32)s->side < 16 ? (gPortTarget[s->side]) : -1, (int)(s - gBtlAi->side), gPortTarget[2]);
        return 0;
    }

    BtlCharApi_GetRot((gPortTarget[s->side]), &v);
    face.x = Port_sinf(v.y);
    face.y = 0x0p0f;
    face.z = Port_cosf(v.y);
    face.w = 0x0p0f;
    Vec3_Normalize(&face, &face);
    BtlCharApi_GetPos(s->side, &pos);
    BtlCharApi_GetPos((gPortTarget[s->side]), &opp);
    Vec3_Sub(&v, &opp, &pos);
    v.y = 0x0p0f;
    Vec3_Normalize(&dir, &v);
    if (0x0p0f < Vec3_Dot(&face, &dir)) {
        return 1;
    }
    return 0;
}





s32 BtlAiSense_CheckBit32(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    f32 progress = BtlCharApi_GetTechniqueProgress((gPortTarget[s->side]));
    u32 attr = BtlCharApi_GetAttackAttr((gPortTarget[s->side]));
    s32 kind = BtlCharApi_GetOppSkillKind(s->side);
    s32 sub = BtlCharApi_GetOppMoveKind(s->side);
    f32 radius = BtlCharApi_GetRadius(s->side);
    f32 speed = BtlCharApi_GetSpeed((gPortTarget[s->side]));
    s32 ready = BtlCharApi_IsUnk106CLow(s->side);
    s32 ret;

    if ((u32)(kind - 1) < 2 || kind == 5) {
        if (radius + speed < gBtlAi->dist) {
            return 0;
        }
    } else if ((u32)(kind - 3) < 2 || kind == 6) {
        if (BtlCharApi_FindIncomingBlast(s->side, 2) == -1) {
            return 0;
        }
    } else if (sub == 0) {
        if (BtlCharApi_FindIncomingBlast(s->side, 3) == -1) {
            return 0;
        }
    } else {
        if (!(attr & 1)) {
            return 0;
        }
        if (progress < 0x800000p-23f || 0xc00000p-22f <= progress) {
            return 0;
        }
    }
    ret = ready != 0;
    if (st->react & 0x40) {
        ret = 0;
    }
    return ret;
}


s32 BtlAiSense_CheckSwitch(AiActSide *s) {
    s32 ret = BtlCharApi_GetPromptButtons(s->side) != 0;

    if (s->st.react & 0x10000) {
        ret = 0;
    }
    return ret;
}



s32 BtlAiSense_CheckAct10(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];
    AiActMove * __ptr32 __uptr m = &s->move;

    if (s->act.depth == 0 || e->id != 10) {
        return 0;
    }
    if (st->unk24 * 0x800000p-24f > gBtlAi->dist) {
        if (gBtlAi->dist > m->dist[1]) {
            return 2;
        }
    }
    return 1;
}


s32 BtlAiSense_Basic(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    AiActMove * __ptr32 __uptr m = &s->move;
    AiActSeq * __ptr32 __uptr act = &s->act;
    s32 seq = BtlSeq_GetState();
    f32 ratio = (f32)BtlSide_GetKi(s->side) / 0xc35000p-7f;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974(s->side)];
    s32 r;

    if (seq == 3) {
        st->flags |= 2;
    } else if (seq == 2) {
        st->flags |= 4;
    }
    if (!BtlCharApi_TestFlag05(s->side)) {
        st->flags |= 8;
    }
    if (m->dist[1] + BtlCharApi_GetRadius(s->side) * 0x800000p-22f > gBtlAi->dist) {
        st->flags |= 0x10;
    } else if (m->dist[2] + BtlCharApi_GetRadius(s->side) * 0x800000p-22f > gBtlAi->dist) {
        st->flags |= 0x20;
    } else {
        st->flags |= 0x40;
    }
    st->react |= 1;
    if (BtlAiSense_IsBehindOpponent(s) && (st->flags & 0x10)) {
        st->react &= ~1;
    }
    if (ratio * 0xc80000p-17f < 0xa00000p-19f) {
        st->flags |= 0x0080000000000000;
    } else if (ratio * 0xc80000p-17f < 0xf00000p-18f) {
        st->flags |= 0x0040000000000000;
    } else if (ratio * 0xc80000p-17f < 0xc80000p-17f) {
        st->flags |= 0x0020000000000000;
    } else {
        st->flags |= 0x0010000000000000;
    }
    if (BtlAiSense_CheckBit56(s)) {
        st->flags |= 0x0100000000000000;
    }
    if (BtlAiSense_CheckBit57(s)) {
        st->flags |= 0x0200000000000000;
    }
    if (BtlAiSense_CheckBit58(s)) {
        st->flags |= 0x0400000000000000;
    }
    if (BtlAiSense_CheckBit60(s)) {
        st->flags |= 0x1000000000000000;
    }
    if (BtlAiSense_CheckBit61(s)) {
        st->flags |= 0x2000000000000000;
    }
    if (cls == 0x20) {
        st->flags |= 0x200000;
    }
    if (BtlCharApi_IsInClashA(s->side)) {
        st->flags |= 0x400000;
    }
    if (act->flags & 0x80) {
        st->flags |= 0x0800000000000000;
    }
    if (BtlAiSense_CheckBit32(s)) {
        st->flags |= 0x100000000;
    }
    if (BtlAiSense_CheckSwitch(s)) {
        st->flags |= 0x8000000;
    }
    r = BtlAiSense_CheckAct10(s);
    if (r > 0) {
        if (r == 2) {
            st->flags |= 0x8000000000000000;
        }
        st->react |= 8;
    }
    return 0;
}


void BtlAiSense_NoteOppState(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActStatus * __ptr32 __uptr st = &s->st;

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    if (state[1] == 0x97 || state[1] == 0x189) {
        st->react |= 4;
    }
}







s32 BtlAiSense_IsBusy(AiActSide *s) {
    AiActTables8 * __ptr32 __uptr tbl = (AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gBtlAi->data->tables + 8);
    s32 state = BtlCharApi_GetUnk974(s->side);
    u8 busy = tbl->stateFlags[state] & 1;
    s32 cls = (s8)tbl->stateClass[state] - 15;
    s32 r = BtlCharApi_CheckUnkCAC(s->side);
    AiActStatus * __ptr32 __uptr st = &s->st;

    if (busy) {
        return 1;
    }
    if ((u32)cls < 3) {
        if (r == 1) {
            st->downTimer = 4;
            return 1;
        }
        if (--st->downTimer > 0) {
            return 1;
        }
        st->downTimer = 0;
    }
    return 0;
}


s32 BtlAiSense_CheckBit49(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974(s->side)];
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];

    if (cls == 6) {
        if (act->depth == 0) {
            return 1;
        }
        return e->id != 0x50;
    }
    return 0;
}


s32 BtlAiSense_CheckBit50(AiActSide *s) {
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];

    if (BtlCharApi_GetStunTimer(s->side)) {
        return e->id == 0x51 ? 1 : 2;
    }
    return 0;
}


s32 BtlAiSense_CheckBit51(AiActSide *s) {
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];

    if (BtlCharApi_TestFlagBE(s->side)) {
        return e->id == 0x52 ? 1 : 2;
    }
    return 0;
}


s32 BtlAiSense_CheckBit43(AiActSide *s) {
    u64 w = BtlCharApi_GetUnk1288(s->side);
    AiActStatus * __ptr32 __uptr st = &s->st;
    u64 other = w & 0x1C0000000000;

    w &= 0x20000000000;
    if (w == 0) {
        return 0;
    }
    if (other != 0) {
        return 0;
    }
    if (st->react & 0x80000) {
        return 1;
    }
    return 0;
}




s32 BtlAiSense_CheckBit40(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];
    AiActSide * __ptr32 __uptr opp = &gBtlAi->side[(gPortTarget[s->side])];
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 oppState = BtlCharApi_GetUnk974((gPortTarget[s->side]));
    s32 cls = tbl->stateClass[oppState];
    u64 w = BtlCharApi_GetUnk1288(s->side);

    if (!BtlSide_IsPoweredUp(opp->side)) {
        st->react &= ~0x10;
        return 0;
    }
    if (!BtlAiSense_IsBehindOpponent(opp)) {
        st->react &= ~0x10;
        return 0;
    }
    if (!((u32)(cls - 13) < 2)) {
        st->react &= ~0x10;
        return 0;
    }
    if (!(w & 0x400000000000)) {
        return 0;
    }
    if (st->react & 0x10) {
        return 0;
    }
    if (st->react & 0x100000) {
        if (st->oppAction == oppState) {
            return 0;
        }
        st->react &= ~0x100000;
    }
    if (act->depth > 0 && e->id == 0x5C) {
        return 0;
    }
    return 1;
}



s32 BtlAiSense_CheckBit41(AiActSide *s) {
    AiActMove * __ptr32 __uptr m = &s->move;
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActEntry * __ptr32 __uptr e = &s->act.stack[0];

    if (!BtlAiSense_IsBehindOpponent(&gBtlAi->side[(gPortTarget[s->side])])) {
        return 0;
    }
    if (m->dist[1] < gBtlAi->dist) {
        return 0;
    }
    if (act->depth > 0) {
        if (e->id == 6) {
            return 0;
        }
        if (e->id == 0x5C) {
            return 0;
        }
        if (e->id == 0x50) {
            return 0;
        }
    }
    return 1;
}



s32 BtlAiSense_CheckBit28(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActStatus * __ptr32 __uptr st = &s->st;

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    if (!(st->flags & 0x10)) {
        return 0;
    }
    if ((u8)(cls[0] - 13) < 11) {
        return 0;
    }
    if (BtlAiSense_IsBehindOpponent(&gBtlAi->side[(gPortTarget[s->side])])) {
        return 0;
    }
    if (!((u32)((u8)cls[1] - 13) < 5)) {
        return 0;
    }
    if (!BtlCharApi_IsUnkCACPaired(s->side)) {
        return 0;
    }
    if (st->react & 0x20) {
        return 0;
    }
    return 1;
}


s32 BtlAiSense_CheckBit29(AiActSide *s) {
    s32 cls = gBtlAi->data->tables->stateClass[BtlCharApi_GetUnk974((gPortTarget[s->side]))];
    AiActStatus * __ptr32 __uptr st = &s->st;

    if (st->react & 0x200) {
        return 0;
    }
    if (!((u32)(cls - 15) < 3)) {
        return 0;
    }
    if (st->flags & 0x10) {
        return 1;
    }
    return 0;
}



s32 BtlAiSense_CheckBit35(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    f32 progress = BtlCharApi_GetTechniqueProgress((gPortTarget[s->side]));

    if (!BtlCharApi_GetOppSkillKind(s->side)) {
        return 0;
    }
    if (st->react & 0x400) {
        return 0;
    }
    if (progress == (-0x800000p-23f)) {
        return 0;
    }
    if (BtlCharApi_IsUnk1070Set(s->side)) {
        return 0;
    }
    if (0x800000p-23f < progress) {
        return 0;
    }
    return 1;
}



s32 BtlAiSense_CheckBit31(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    f32 progress = BtlCharApi_GetTechniqueProgress((gPortTarget[s->side]));
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974((gPortTarget[s->side]))];

    if (!BtlCharApi_GetOppSkillKind(s->side)) {
        if (progress < 0x0p0f) {
            return 0;
        }
        if (0x800000p-23f < progress) {
            return 0;
        }
    } else {
        if (cls != 0x18) {
            return 0;
        }
        if (progress < 0x800000p-23f || 0xc00000p-22f <= progress) {
            return 0;
        }
    }
    if (st->react & 0x80) {
        return 0;
    }
    return 1;
}


s32 BtlAiSense_CheckBit33(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;

    if (BtlCharApi_GetUnk1288(s->side) & 0x200000000000) {
        if (st->react & 0x100) {
        return 0;
    }
    return 1;
    }
    return 0;
}



s32 BtlAiSense_CheckBit34(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActSeq * __ptr32 __uptr act = &s->act;
    s32 step;

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    step = state[1] < 0x3C ? state[1] - 0x37 : state[1] - 0x3C;
    if (cls[0] == 0x1A) {
        if (!((u32)step < 4)) {
            return 0;
        }
        if (act->depth != 0 && ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id == 0x47) {
            return 0;
        }
        return BtlCharApi_TestFlag66(s->side);
    }
    return 0;
}


s32 BtlAiSense_CheckBit36(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 kind = BtlCharApi_GetOppSkillKind(s->side);

    if (kind == -1) {
        return 0;
    }
    if ((u32)(kind - 1) < 2) {
        if (st->react & 0x800) {
        return 0;
    }
    return 1;
    }
    return 0;
}


s32 BtlAiSense_CheckBit37(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 kind = BtlCharApi_GetOppSkillKind(s->side);

    if (kind == -1) {
        return 0;
    }
    if (kind == 3) {
        if (st->react & 0x1000) {
        return 0;
    }
    return 1;
    }
    return 0;
}


s32 BtlAiSense_CheckBit38(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    s32 kind = BtlCharApi_GetOppSkillKind(s->side);

    if (kind == -1) {
        return 0;
    }
    if (kind == 0) {
        if (st->react & 0x2000) {
        return 0;
    }
    return 1;
    }
    return 0;
}


s32 BtlAiSense_CheckBit39(AiActSide *s) {
    s32 a = BtlCharApi_IsOppSkillFlag4(s->side);
    s32 b = BtlCharApi_GetParamFlags(s->side);
    s32 ret = a != 0;

    if (!(b & 2)) {
        ret = 0;
    }
    return ret;
}


void BtlAiSense_Reactions(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActSeq * __ptr32 __uptr act = &s->act;
    AiActStatus * __ptr32 __uptr st = &s->st;
    u64 w = BtlCharApi_GetUnk1288(s->side);
    AiActEntry * __ptr32 __uptr e;
    s32 r;

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    r = BtlAiSense_CheckBit51(s);
    if (r != 0) {
        if (r == 2) {
            st->flags |= 0x0008000000000000;
        }
        return;
    }
    r = BtlAiSense_CheckBit50(s);
    if (r != 0) {
        if (r == 2) {
            st->flags |= 0x0004000000000000;
        }
        return;
    }
    if (cls[0] == 2) {
        e = &s->act.stack[0];
        if (!(act->depth > 0 && e->id == 0x55)) {
            st->flags |= 0x40000000000;
        }
    }
    if (cls[0] == 4 && !(st->react & 0x20000)) {
        st->flags |= 0x0001000000000000;
    }
    if (BtlAiSense_CheckBit49(s)) {
        st->flags |= 0x0002000000000000;
    }
    if (BtlAiSense_CheckBit43(s)) {
        st->flags |= 0x80000000000;
    }
    if ((u32)((u8)cls[0] - 1) < 7) {
        act->flags &= ~0x80;
    }
    if (BtlAiSense_CheckBit40(s)) {
        st->flags |= 0x10000000000;
    }
    if (BtlAiSense_CheckBit41(s)) {
        st->flags |= 0x20000000000;
    }
    if (BtlAiSense_CheckBit28(s) == 1) {
        st->flags |= 0x10000000;
        st->react |= 2;
    }
    if (BtlAiSense_CheckBit29(s) == 1) {
        st->flags |= 0x20000000;
        st->react |= 0x200;
        st->oppClass = cls[1];
    }
    if (BtlCharApi_FindIncomingBlast(s->side, 0) != -1) {
        st->flags |= 0x40000000;
    }
    if (BtlAiSense_CheckBit35(s) == 1) {
        st->flags |= 0x800000000;
    }
    if (BtlAiSense_CheckBit31(s) == 1) {
        st->flags |= 0x80000000;
    }
    if (!(st->react & 0x8000)) {
        if (w & 0x40000000000) {
            st->flags |= 0x400000000000;
        }
        if (w & 0x80000000000) {
            st->flags |= 0x800000000000;
        }
    }
    if (w & 0x100000000000) {
        if (!(st->react & 0x4000)) {
            s32 id = 0;

            if (act->depth > 0) {
                id = ((AiActEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(act) + ((act)->depth << 3) + 0xC))->id;
            }
            if (!((u32)(id - 0x53) < 2)) {
                st->flags |= 0x200000000000;
            }
        }
    }
    if (BtlAiSense_CheckBit33(s) == 1) {
        st->flags |= 0x200000000;
    }
    if (BtlAiSense_CheckBit34(s) == 1) {
        st->flags |= 0x400000000;
    }
    if ((u32)((u8)cls[0] - 1) < 6) {
        st->flags |= 0x100000000000;
    }
    if (BtlAiSense_CheckBit36(s) == 1) {
        st->flags |= 0x1000000000;
    }
    if (BtlAiSense_CheckBit37(s) == 1) {
        if (st->react & 8) {
            st->flags |= 0x4000000000000000;
        }
        st->flags |= 0x2000000000;
    }
    if (BtlAiSense_CheckBit38(s) == 1) {
        st->flags |= 0x4000000000;
    }
    if (BtlAiSense_CheckBit39(s) == 1) {
        st->flags |= 0x8000000000;
    }
}


s32 BtlAiSense_IsSteep(AiActSide *s) {
    AiActVec pos;
    AiActVec opp;
    f32 a;

    BtlCharApi_GetPos(s->side, &pos);
    BtlCharApi_GetPos((gPortTarget[s->side]), &opp);
    if (Vec3_Dist(&opp, &pos) < 0xf00000p-19f) {
        return 0;
    }
    a = -({ __auto_type __r2l1 = (Vec3_Dist(&opp, &pos)); __auto_type __r2l2 = (opp.y - pos.y); Port_atan2f(__r2l2, __r2l1); });
    if (a < 0x0p0f) {
        if (!((-0xb33333p-24f) < a)) {
            return 1;
        }
    } else {
        if (!(a < 0xb33333p-24f)) {
            return 1;
        }
    }
    return 0;
}


void BtlAiSense_Derived(AiActSide *s) {
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 state[2];
    s8 cls[2];
    AiActStatus * __ptr32 __uptr st = &s->st;
    u64 w = BtlCharApi_GetUnk1288(s->side);
    s32 oppBusy = BtlCharApi_GetStunTimer((gPortTarget[s->side]));

    (state)[0] = BtlCharApi_GetUnk974((s)->side); (state)[1] = BtlCharApi_GetUnk974((gPortTarget[(s)->side])); (cls)[0] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[0]]; (cls)[1] = ((AiActTables8 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(tbl) + 8))->stateClass[(state)[1]];
    if (st->react & 1) {
        st->flags |= 0x2000;
    } else {
        st->flags |= 0x4000;
    }
    if (BtlSide_IsPoweredUp(s->side)) {
        st->flags |= 0x8000;
    }
    if (st->flags & 0x10) {
        st->flags |= 0x80;
        if (st->flags & 0x8000) {
            st->flags |= 0x400;
        }
    } else if (st->flags & 0x20) {
        st->flags |= 0x100;
        if (st->flags & 0x8000) {
            st->flags |= 0x800;
        }
    } else if (st->flags & 0x40) {
        st->flags |= 0x200;
        if (st->flags & 0x8000) {
            st->flags |= 0x1000;
        }
    }
    if (BtlAiSense_IsSteep(s)) {
        st->flags |= 0x800000;
    }
    if (gBtlAi->sight & 1) {
        st->flags |= 0x1000000;
    }
    if (w & 0x3FB00809FF) {
        st->flags |= 0x2000000;
    }
    if (cls[1] == 6 || oppBusy > 0) {
        st->flags |= 0x10000;
    }
    if ((u8)(cls[1] - 3) < 5 && cls[1] != 6) {
        if (st->react & 4) {
            st->flags |= 0x40000;
        } else {
            st->flags |= 0x20000;
        }
    } else {
        st->react &= ~4;
    }
    if (st->flags & 0x40) {
        if (cls[1] == 7 || cls[1] == 2) {
            st->flags |= 0x80000;
        }
    }
    if (st->flags & 0x30) {
        if (cls[1] == 2 || cls[1] == 5) {
            st->flags |= 0x100000;
        }
    }
    if (cls[0] == 11) {
        st->flags |= 0x4000000;
    }
}






void BtlAiSense_Update(AiActSide *s) {
    AiActStatus * __ptr32 __uptr st = &s->st;
    AiActTables * __ptr32 __uptr tbl = gBtlAi->data->tables;
    s32 cls = tbl->stateClass[BtlCharApi_GetUnk974((gPortTarget[s->side]))];
    s32 react;
    s32 i;

    react = st->react & ~0xB;
    st->flags = 0;
    st->react = react;
    if (cls != st->oppClass) {
        for (i = 5; i < 21; i++) {
            react &= ~(1 << i);
        }
        st->react = react;
    }
    if (BtlAiSense_Basic(s)) {
        return;
    }
    BtlAiSense_NoteOppState(s);
    if (BtlAiSense_IsBusy(s)) {
        return;
    }
    BtlAiSense_Reactions(s);
    BtlAiSense_Derived(s);
}
