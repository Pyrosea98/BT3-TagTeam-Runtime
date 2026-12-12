# 1 "/tmp/bt3/src/battle/tournament_pause_actor.c"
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
# 1 "/tmp/bt3/src/battle/tournament_pause_actor.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/tournament_pause_actor.c" 2
# 1 "include/battle/btl_char_mgr.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_mgr.h" 2
# 34 "include/battle/btl_char_mgr.h"
typedef struct BtlMgrGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 unk1C;
               s32 unk20;
               s32 lowHealth;
               s32 lowHealthIdle;
               s32 unk2C;
               s32 unk30;
               s32 unk34;
} BtlMgrGauge;


typedef struct BtlMgrMember {
               s32 chara;
               s32 costume;
               s32 present;
               s32 bonus[7];
               s32 ability[4];
               s32 cpuLevel;
               s32 aiType;
               BtlMgrGauge gauge;
               u8 unk78[0xA4 - 0x78];
} BtlMgrMember;


typedef struct BtlMgrPose {
               u64 unk0[6];
               u64 unk30[2];
               u64 unk40[2];
               u64 unk50[10];
               s32 unkA0;
               s32 unkA4;
               u64 unkA8[9];
} BtlMgrPose;


typedef struct BtlMgrBytes9 {
    s8 b[9];
} BtlMgrBytes9;


typedef struct BtlMgrObj {
                 u8 unk0[0xA4];
                 u32 * __ptr32 __uptr file[3];
                 u8 unkB0[0xA40 - 0xB0];
                 u32 flags;

                 u8 unkA44[0x1660 - 0xA44];
                 u8 * __ptr32 __uptr unk1660;
} BtlMgrObj;


typedef struct BtlMgrChr {
                 s32 side;
                 s32 pad;
                 s32 index;
                 s32 objId;
                 BtlMgrPose pose;
                 BtlMgrPose prevPose;
                 u8 unk1F0[0x2E0 - 0x1F0];
                 u8 unk2E0[0x49C - 0x2E0];
                 s32 optA;
                 u8 unk4A0[0x4B8 - 0x4A0];
                 s32 optBOff;
                 u8 unk4BC[0x948 - 0x4BC];
                 s32 action;
                 s32 unk94C;
                 s32 prevAction;
                 u8 unk954[0x964 - 0x954];
                 s32 unk964;
                 s32 prev964;
                 u8 unk96C[0x974 - 0x96C];
                 s32 unk974;
                 s32 unk978;
                 s32 prev974;
                 s32 unk980;
                 u8 unk984[0x994 - 0x984];
                 s32 curMember;
                 s32 memberCount;
                 s32 unk99C;
                 s32 unk9A0;
                 BtlMgrMember members[5];
                 s32 nextMember;
                 u8 unkCDC[0xCF4 - 0xCDC];
                 s32 unkCF4;
                 u8 unkCF8[0xD40 - 0xCF8];
                 s32 unkD40;
                 s32 unkD44;
                 s32 unkD48;
                 s32 unkD4C;
                 s32 unkD50;
                 s32 unkD54;
                 f32 unkD58;
                 f32 unkD5C;
                 u8 unkD60[0xD68 - 0xD60];
                 s32 unkD68;
                 s32 unkD6C;
                 s32 unkD70;
                 s32 unkD74;
                 u8 unkD78[0xE00 - 0xD78];
                 s32 unkE00[5];
                 s32 unkE14;
                 s32 unkE18;
                 u8 unkE1C[0xF30 - 0xE1C];
                 u64 unkF30[2];
                 u8 unkF40[0xFB0 - 0xF40];
                 s32 unkFB0;
                 u8 unkFB4[0x1262 - 0xFB4];
                 BtlMgrBytes9 unk1262;
                 BtlMgrBytes9 prev1262;
                 u8 unk1274[0x1278 - 0x1274];
                 s32 injectOn;
                 u8 unk127C[0x12D0 - 0x127C];
                 s32 newChara;
                 s32 newCostume;
                 u8 unk12D8[0x12E0 - 0x12D8];
                 s32 new20;
                 u8 unk12E4[0x12F8 - 0x12E4];
                 s32 fusionMember;
                 s32 unk12FC;
                 s32 unk1300;
                 u8 unk1304[0x1310 - 0x1304];
                 u64 unk1310[2];
                 s32 freeze;
                 s32 freezeNext;
                 s32 freezeDelay;
                 s32 unk132C;
                 s32 unk1330;
                 u8 unk1334[0x1538 - 0x1334];
                 u64 frameBits;
                 u8 unk1540[0x1590 - 0x1540];
                 s32 unk1590;
                 s32 unk1594;
                 u8 unk1598[0x15D0 - 0x1598];
                 s32 padFlagA;
                 s32 unk15D4[5];
                 u32 * __ptr32 __uptr objTbl[3];
                 u8 unk15F4[0x1600 - 0x15F4];
} BtlMgrChr;


typedef struct BtlCharMgr {
                s32 count;
                BtlMgrChr * __ptr32 __uptr chars;
                void * __ptr32 __uptr unk8;
                void * __ptr32 __uptr unkC;
                s32 flags;
                s32 frame;
                s32 unk18;
                s32 unk1C;
                u32 * __ptr32 __uptr tbl[6];
                u8 unk38[8];
                u8 unk40[0x60];
                u8 unkA0[0x90];
                u64 unk130;
                u8 unk138[0x140];
                u8 unk278[8];
} BtlCharMgr;

extern BtlCharMgr * __ptr32 __uptr gBtlChars;

void BtlChar_BindObject(BtlMgrChr *chr);
void BtlChar_CopyMemberBonus(BtlMgrChr *chr, s32 idx);
void BtlChar_CopyAllBonus(BtlMgrChr *chr);
void BtlChar_CopyMemberAbility(BtlMgrChr *chr, s32 idx);
void BtlChar_CopyAllAbility(BtlMgrChr *chr);
void BtlChar_Reset(BtlMgrChr *chr);
void BtlChar_OnModelLoaded(BtlMgrChr *chr);
void BtlChar_OnStageLoaded(BtlMgrChr *chr);
void BtlChar_ResetRound(BtlMgrChr *chr);
void BtlChar_ResetObjWork(BtlMgrChr *chr);
void BtlChars_UpdateFreeze(void);
void BtlChars_UpdateObjFlag2(void);
void BtlChars_ClearObjFlag2(void);
void BtlChars_UpdateCollision(void);
void BtlChar_RaiseEvents(BtlMgrChr *chr);
void BtlChars_CheckRoundReset(void);
void BtlChar_ApplyBonusRequests(BtlMgrChr *chr);
void BtlChar_ApplyAbilityRequests(BtlMgrChr *chr);
void BtlChar_SampleInput(BtlMgrChr *chr);
void BtlChar_BeginFrame(BtlMgrChr *chr);
void BtlChar_UpdateSeqFlags(BtlMgrChr *chr);
void BtlChar_UpdateMotion(BtlMgrChr *chr);
void BtlChar_UpdateStage6(BtlMgrChr *chr);
void BtlChar_UpdateStage7(BtlMgrChr *chr);
void BtlChar_UpdateStage8(BtlMgrChr *chr);
void BtlChar_UpdateStage9(BtlMgrChr *chr);
void BtlChar_UpdateCamera(BtlMgrChr *chr);
void BtlChar_UpdateStage10(BtlMgrChr *chr);
void BtlChar_PostScene(BtlMgrChr *chr);
void BtlChar_UpdateLate(BtlMgrChr *chr);
void BtlChar_EndFrame(BtlMgrChr *chr);
void BtlChar_AllocAll(s32 count);
void BtlChar_FreeAll(void);
void BtlChar_ResetAll(void);
void BtlChars_OnModelLoaded(s32 side);
void BtlChars_OnStageLoaded(void);
void BtlChars_SampleInput(void);
s32 BtlChars_CheckStart(void);
void BtlChars_UpdateInput(void);
void BtlChars_UpdateMain(void);
void BtlChars_PostScene(void);
void BtlChars_EndFrame(void);
# 3 "/tmp/bt3/src/battle/tournament_pause_actor.c" 2
extern s32 BtlChar_GetCount(void);
extern BtlMgrChr *BtlChar_Get(s32);
s32 Port_PauseFighterObjId(s32 pad) {
    extern int Port_FusionConsumedActor(int);
    extern int Port_FusionControlPads(int, int *, int *);
    extern int Port_TargetHuman(int);
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlMgrChr * __ptr32 __uptr chr = BtlChar_Get(i);
        int move, attack;

        if (Port_FusionConsumedActor(i)) {
            continue;
        }
        if (Port_FusionControlPads(i, &move, &attack)) {
            if (pad == move || pad == attack) {
                return chr->objId;
            }
        } else if (chr->pad == pad && Port_TargetHuman(i)) {
            return chr->objId;
        }
    }
    return -1;
}
