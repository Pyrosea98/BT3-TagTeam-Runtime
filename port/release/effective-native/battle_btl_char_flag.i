# 1 "/src/src/battle/btl_char_flag.c"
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
# 1 "/src/src/battle/btl_char_flag.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_flag.c" 2
# 1 "include/battle/btl_char_flag.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_flag.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/btl_char_flag.h" 2
# 45 "include/battle/btl_char_flag.h"
typedef struct BtlFlagSound {
              s32 handle;
              s32 id;
              u8 kind;
} BtlFlagSound;

typedef struct BtlFlagSoundSet {
               BtlFlagSound slot[4];
               s32 next;
} BtlFlagSoundSet;


typedef struct BtlFlagSndParam {
                      f32 near;
                      f32 far;
                      s32 id;
                      s8 owner;
                      u8 kind;
} BtlFlagSndParam;


typedef struct BtlFlagSndReq {
               Vec4 pos;
               BtlFlagSndParam p;
} BtlFlagSndReq;

typedef struct BtlFlagSndReqList {
               BtlFlagSndReq req[4];
               s32 count;
} BtlFlagSndReqList;


typedef struct BtlClashA {
               s32 timer;
               s32 winner;
               s32 lead;
               f32 bias;
               Vec4 mid;
} BtlClashA;


typedef struct BtlClashB {
              s32 timer;
              s32 winner;
} BtlClashB;


typedef struct BtlClashC {
                      s32 level;
                      s32 count;
                      s32 path;
                      s32 point;
                      s32 hold;
                      s32 pick;
                      s32 prevPick;
} BtlClashC;


typedef struct BtlClashPath {
              s32 end;
              f32 * __ptr32 __uptr points;
              s32 first;
} BtlClashPath;


typedef struct BtlFlagBits {
                       u64 frame;
                       u8 once[8];
} BtlFlagBits;


typedef struct BtlFlagPose {
                      Vec4 pos;
                      Vec4 rot;
                      Vec4 unk20;
                      Vec4 unk30;
                      Vec4 vel;
                      u8 unk50[0x64 - 0x50];
                      f32 unk64;
                      u8 unk68[0x94 - 0x68];
                      f32 yaw;
} BtlFlagPose;


typedef struct BtlFlagChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x950 - 0x10];
                 s32 prevAction;
                 u8 unk954[0x964 - 0x954];
                 s32 unk964;
                 s32 unk968;
                 u8 unk96C[0xD88 - 0x96C];
                 s32 unkD88;
                 u8 unkD8C[0xE4C - 0xD8C];
                 s32 clashCountA;
                 s32 clashCountB;
                 u8 unkE54[0xE58 - 0xE54];
                 s32 unkE58;
                 u8 unkE5C[0xFB0 - 0xE5C];
                 s32 unkFB0;
                 u8 unkFB4[0x1084 - 0xFB4];
                 u8 stage;
                 u8 held[0x28];
                 u8 pulse[0x28];
                 u8 prevHeld[0x28];
                 u8 prevPulse[0x28];
                 u8 stamp[0x13D];
                 u8 unk1262[0x1538 - 0x1262];
                 BtlFlagBits bits;
                 u8 unk1548[0x15A0 - 0x1548];
                 Vec4 unk15A0;
                 u8 unk15B0[0x1600 - 0x15B0];
} BtlFlagChr;


typedef struct BtlFlagRoster {
               s32 count;
               BtlFlagChr * __ptr32 __uptr chars;
               BtlFlagSoundSet * __ptr32 __uptr sounds;
               BtlFlagSoundSet * __ptr32 __uptr loopSounds;
               u8 unk10[0x40 - 0x10];
               s32 clashState;
               u8 unk44[0x50 - 0x44];
               BtlClashA clashA;
               BtlClashB clashB;
               u8 unk78[0x7C - 0x78];
               BtlClashC clashC;
               u8 unk98[0xA0 - 0x98];
               BtlFlagSndReqList snd;
} BtlFlagRoster;


s32 BtlClash_BothInClashA(void);
void BtlClash_HoldClashA(s32 player);
s32 BtlClash_BothInActionFA(void);
void BtlClash_EndActionFA(s32 player);
s32 BtlClash_BothInActionFB(void);
s32 BtlClash_BothInActionFC(void);
void BtlClash_EndActionFC(s32 player);
void BtlClash_SetOrbitCut(s32 player, s32 type);
void BtlClash_SetMidCut(Vec4 *mid, f32 bias);
void BtlClash_SetPathCut(s32 n);
f32 BtlClash_CalcBias(s32 lead);
s32 BtlClash_UpdateA(s32 state);
s32 BtlClash_UpdateB(s32 state);
s32 BtlClash_UpdateC(s32 state);
void BtlClash_Update(void);


BtlFlagSoundSet *BtlCharSnd_GetSet(BtlFlagChr *chr);
BtlFlagSoundSet *BtlCharSnd_GetLoopSet(BtlFlagChr *chr);
s32 BtlCharSnd_IsLoopPlaying(s32 player, s32 kind, s32 id);
s32 BtlCharSnd_IsRequested(s32 owner, s32 kind, s32 id);
void BtlCharSnd_Request(Vec4 *pos, s32 owner, s32 kind, f32 near, f32 far, s32 id);
void BtlCharSnd_StoreHandle(BtlFlagSoundSet *set, s32 handle, s32 player, s32 kind, s32 id, s32 force);
void BtlCharSnd_StopUnrequestedLoops(BtlFlagChr *chr);
void BtlCharSnd_CalcVolPan(Vec4 *pos, s32 *vol, s32 *pan, f32 near, f32 far);
void BtlCharSnd_Init(void);
void BtlCharSnd_ClearRequests(void);
void BtlCharSnd_PlayRequests(void);
void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
void BtlCharSnd_PlayCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayCommonFar(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayBank8(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayOwn(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayStream(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayVoice(BtlFlagChr *chr, s32 line);
void BtlCharSnd_PlayTechSounds(BtlFlagChr *chr);
void BtlCharSnd_Stop(BtlFlagChr *chr, s32 kind, s32 id);
void BtlCharSnd_StopCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_StopOwn(BtlFlagChr *chr, s32 id);
s32 BtlCharSnd_GetBankMask(s32 kind);


void BtlChar_PromoteFlags(BtlFlagChr *chr, u8 stage);
void BtlChar_SetStage(BtlFlagChr *chr, u8 stage);
u32 BtlChar_GetStage(BtlFlagChr *chr);
void BtlChar_SetHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlagRange(BtlFlagChr *chr, u32 a, u32 b);
void BtlChar_ToggleHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_SetFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestPrevFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagRaised(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagDropped(BtlFlagChr *chr, u32 n);
void BtlChar_UpdateLockOn(BtlFlagChr *chr);
void BtlChars_UpdateSightFlag(void);
void BtlChar_SetOnceBit(BtlFlagChr *chr, s32 n);
s32 BtlChar_TestOnceBit(BtlFlagChr *chr, s32 n);
void BtlChar_SetFrameBits(BtlFlagChr *chr, u64 bits);
void BtlChar_RaiseFirstClash(BtlFlagChr *chr);


void BtlOpp_GetTargetPos(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapPos(BtlFlagChr *chr, Vec4 *out, s32 slot);
void BtlOpp_GetTargetRot(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapRot(BtlFlagChr *chr, Vec4 *out, s32 slot);
f32 BtlOpp_GetTargetYaw(BtlFlagChr *chr);
void BtlOpp_GetDelta(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetPoseVec30(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetVelocity(BtlFlagChr *chr, Vec4 *out);
f32 BtlOpp_GetDistance(BtlFlagChr *chr);
f32 BtlOpp_GetDistanceXZ(BtlFlagChr *chr);
f32 BtlOpp_GetGapXZ(BtlFlagChr *chr);
f32 BtlOpp_GetYaw(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromFacing(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromItsFacing(BtlFlagChr *chr);
f32 BtlOpp_GetPitch(BtlFlagChr *chr);
f32 BtlOpp_GetPitchAdjusted(BtlFlagChr *chr);
f32 BtlOpp_GetHalfHeightDiff(BtlFlagChr *chr);
f32 BtlOpp_GetRadius(BtlFlagChr *chr);
s32 BtlOpp_GetParamByte2(BtlFlagChr *chr);
f32 BtlOpp_GetHeight(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFFC(BtlFlagChr *chr);
s32 BtlOpp_GetParamWord0(BtlFlagChr *chr);
s32 BtlOpp_GetPlayer(BtlFlagChr *chr);
s32 BtlOpp_GetObjId(BtlFlagChr *chr);
void *BtlOpp_GetObj(BtlFlagChr *chr);
s32 BtlOpp_GetSeenAction(BtlFlagChr *chr);
s32 BtlOpp_GetSeenUnk964(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFF8(BtlFlagChr *chr);
void BtlOpp_GetUnk15A0(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetNodePos(BtlFlagChr *chr, s32 node, Vec4 *out);
void BtlOpp_GetObjVecFA0(BtlFlagChr *chr, Vec4 *out);
s32 BtlOpp_GetUnkD88(BtlFlagChr *chr);
f32 BtlOpp_GetClosingTime(BtlFlagChr *chr);
s32 BtlOpp_HasAbility(BtlFlagChr *chr, s32 arg);
f32 BtlOpp_GetUnk20F318(BtlFlagChr *chr);
s32 BtlOpp_GetClashCountB(BtlFlagChr *chr);
void BtlOpp_MirrorFlags(BtlFlagChr *chr);
# 3 "/src/src/battle/btl_char_flag.c" 2
# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 6 "include/battle/battle_setup.h" 2
# 73 "include/battle/battle_setup.h"
typedef struct BtlReplayData {
                  u64 unk0[0x1A5F0 / 8];
} BtlReplayData;


typedef struct BtlReplayRec {
                  BtlReplayData data;
                  s32 flags;
} BtlReplayRec;

typedef struct BtlReplay {
                  BattleSetup setup;
                  BtlReplayData data;
                  s32 flags;
                  s32 active;
                  s32 loaded;
                  s32 unk1ABA4;
} BtlReplay;

extern BtlReplay gBattleReplay;
extern s16 gBattleTimeLimitTbl[8];

void BattleResult_CountFrame(void);
void BattleResult_Stub1291B8(void);
void BattleResult_Finish(void);
s32 BattleResult_GetFlags(void);
s32 BattleResult_GetReason(void);
u64 BattleResult_GetEventSummary(void);
BattleResult *BattleResult_GetPtr(void);
s32 BtlClock_ToSeconds(BtlClock *clock);

void BtlEvent_RaiseTimeEvents(void);
void BtlEvent_UpdateRequests(void);
void BtlEventSet_Rotate(BattleEventSet *set);
void BtlEvent_SetBit(u64 *bits, s32 n);
s32 BtlEventSet_IsNew(BattleEventSet *set, s32 n);
s32 BtlEventSet_WasRaised(BattleEventSet *set, s32 n);
void BtlEvent_ClearAll(void);
void BtlEvent_Reset(void);
void BtlEvent_Raise(s32 side, s32 ev);
s32 BtlEvent_IsNew(s32 side, s32 ev);
s32 BtlEvent_WasRaised(s32 side, s32 ev);
void BtlEvent_Update(void);
void BtlEvent_BeginInterrupt(void);
void BtlEvent_EndInterrupt(void);
void BtlEvent_SetWaitOff(s32 off);
s32 BtlEvent_IsWaitOff(void);

void BtlMember_ClampBonus(BattleMember *m, s32 wide);
void BtlMember_ApplyItems(BattleMember *m);
void BtlMember_Init(BattleMember *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, BattleItemSet *items);

void BattleSetup_FixForMode(void);
void BattleSetup_InitCharaBits(BattleCharaBits *dst, BattleCharaBits *src);
void BattleSetup_DefaultOptions(void);
void BattleSetup_Clear(void);
void BattleReplay_ClearDataFlag(void);
void BattleSetup_SetScript(s32 script);
void BattleSetup_SetOptions(s32 optA0, s32 optA1, s32 optB0, s32 optB1);
void BattleSetup_SetOption14(s32 val);
void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                         BattleCharaBits *bits);
void BattleSetup_SetMemberByItemIds(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                    f32 health, u32 *itemIds);
void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                           BattleItemSet *items);
void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                               BattleItemSet *items);
void BattleSetup_Finish(void);
void BattleSetup_FinishEx(s32 wide);

BtlReplay *BattleReplay_GetBuffer(s32 *size);
s32 BattleReplay_Load(BtlReplay *buf, s32 size);
s32 BattleReplay_IsActive(void);
s32 BattleReplay_IsLoaded(void);
BtlReplayRec *BattleReplay_GetData(void);
s32 BattleReplay_TestDataFlag(void);
void BattleReplay_SetActive(s32 active);

s32 Battle_GetHumanSide(void);
s32 Battle_GetOption14(void);
s32 Battle_GetScript(void);
s32 Battle_GetTimeLimit(void);
s32 Battle_IsTimeLimitOff(void);
s32 Battle_GetAnnouncer(void);
s32 Battle_GetBgm(void);
s32 Battle_GetStartStage(void);
s32 Battle_GetStage(void);
void Battle_SetBgm(s32 bgm);
void Battle_SetStartStage(s32 stage);
void Battle_SetStage(s32 stage);
s32 Battle_IsStageChanged(void);
void Battle_ResetStage(void);
s32 Battle_GetRuleUnk10(void);

s32 BattleSide_GetOptionA(s32 side);
s32 BattleSide_GetOptionB(s32 side);
s32 BattleSide_GetPad(s32 side);
s32 BattleSide_GetControl(s32 side);
s32 BattleSide_IsCpu(s32 side);
s32 BattleSide_GetUnk200(s32 side);
s32 BattleSide_GetUnk1FC(s32 side);
s32 BattleSide_GetStartChara(s32 side);
s32 BattleSide_GetStartCostume(s32 side);
s32 BattleSide_GetStartVariant(s32 side);
s32 BattleSide_GetChara(s32 side);
void BattleSide_SetChara(s32 side, s32 chara);
s32 BattleSide_IsCharaChanged(s32 side);
void BattleSide_ResetChara(s32 side);
s32 BattleSide_GetMemberChara(s32 side, s32 idx);
s32 BattleSide_GetMemberCostume(s32 side, s32 idx);
s32 BattleSide_GetMemberVariant(s32 side, s32 idx);
s32 BattleSide_GetMemberCount(s32 side);
s32 BattleSide_GetObjId(s32 side);
s32 BattleSide_GetModelSlot(s32 side);
void BattleSide_SetObjId(s32 side, s32 objId);
void BattleSide_SetModelSlot(s32 side, s32 slot);
void BattleSide_SetForm(s32 side, s32 chara, s32 costume, s32 variant);
s32 BattleSide_IsFormChanged(s32 side);
BattleMember *BattleSide_GetMember(s32 side, s32 idx);
void BattleSide_SetMemberItems(s32 side, s32 idx, BattleItemSet *items);
s32 BattleSide_IsCharaUsable(s32 side, s32 chara);
# 4 "/src/src/battle/btl_char_flag.c" 2





extern BtlFlagChr *BtlChar_Get(s32 i);
extern f32 BtlChar_GetSpacing(BtlFlagChr *chr, s32 arg);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void ColSeg_Set(void *seg, Vec4 *a, Vec4 *b);
extern s32 StgCol_TraceSegment(void *seg);


void BtlChar_PromoteFlags(BtlFlagChr *chr, u8 stage) {
    s32 n;

    for (n = 0; n < 0x13D; n++) {
        if (chr->stamp[n] == stage) {
            s32 i = n >> 3;
            u8 m = 1 << (n & 7);

            chr->prevHeld[i] &= ~m;
            chr->prevHeld[i] |= chr->held[i] & m;
            chr->prevPulse[i] &= ~m;
            chr->prevPulse[i] |= chr->pulse[i] & m;
            chr->pulse[i] &= ~m;
        }
    }
}


void BtlChar_SetStage(BtlFlagChr *chr, u8 stage) {
    if (stage < chr->stage) {
        BtlChar_PromoteFlags(chr, 1);
    }
    BtlChar_PromoteFlags(chr, stage);
    chr->stage = stage;
}


u32 BtlChar_GetStage(BtlFlagChr *chr) {
    return chr->stage;
}


void BtlChar_SetHeldFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] |= m;
    chr->stamp[n] = chr->stage;
}


void BtlChar_ClearFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] &= ~m;
    chr->pulse[i] &= ~m;
    chr->stamp[n] = chr->stage;
}


void BtlChar_ClearFlagRange(BtlFlagChr *chr, u32 a, u32 b) {
    u32 n;

    if (b < a) {
        u32 t = a;
        a = b;
        b = t;
    }
    for (n = a; n <= b; n++) {
        BtlChar_ClearFlag(chr, n);
    }
}


void BtlChar_ToggleHeldFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] ^= m;
    chr->stamp[n] = chr->stage;
}


void BtlChar_SetFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevPulse[i] &= ~m;
        chr->prevPulse[i] |= chr->pulse[i] & m;
        chr->pulse[i] &= ~m;
    }
    chr->pulse[i] |= m;
    chr->stamp[n] = chr->stage;
}


s32 BtlChar_TestFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);
    u8 cur = chr->held[i] | chr->pulse[i];

    return (cur & m) != 0;
}


s32 BtlChar_TestPrevFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);
    u8 prev = chr->prevHeld[i] | chr->prevPulse[i];

    return (prev & m) != 0;
}


s32 BtlChar_IsFlagRaised(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    return ((chr->held[i] | chr->pulse[i]) & ~(chr->prevHeld[i] | chr->prevPulse[i]) & m) != 0;
}


s32 BtlChar_IsFlagDropped(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    u8 cur = chr->held[i] | chr->pulse[i];
    u8 prev = chr->prevHeld[i] | chr->prevPulse[i];

    return (prev & ~cur & m) != 0;
}


void BtlChar_UpdateLockOn(BtlFlagChr *chr) {
    f32 range;

    if (BtlChar_TestFlag(chr, 0x93)) {
        BtlChar_ClearFlag(chr, 5);
    }
    if (BtlChar_TestFlag(chr, 0xB2)) {
        BtlChar_ClearFlag(chr, 5);
    }
    BtlChar_ClearFlag(chr, 0x13);
    if (!BtlChar_TestFlag(chr, 0x1B) && !BtlChar_TestFlag(chr, 0x93) && chr->unkFB0 < 3 &&
        !BtlChar_TestFlag(chr, 0xB2)) {
        range = BtlChar_GetSpacing(chr, 0);
        if (BtlOpp_GetDistance(chr) < range) {
            BtlChar_SetHeldFlag(chr, 0x13);
            BtlChar_SetHeldFlag(chr, 5);
        }
    }
}


void BtlChars_UpdateSightFlag(void) {
    u8 seg[0x20];
    Vec4 a;
    Vec4 b;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(0);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(1);


    {





        extern s32 BtlChar_GetCount(void);
        extern s32 gPortTarget[];
        if (BtlChar_GetCount() >= 3) {

            s32 k;
            for (k = 0; k < BtlChar_GetCount(); k++) {
                BtlFlagChr * __ptr32 __uptr c = BtlChar_Get(k);
                BtlChar_ClearFlag(c, 0xBA);
                BtlCharApi_GetNodePos(c->objId, 0x2F, &a);
                ({ __auto_type __r2l1 = (&b); __auto_type __r2l2 = (BtlChar_Get(gPortTarget[k])->objId); BtlCharApi_GetNodePos(__r2l2, 0x2F, __r2l1); });
                ColSeg_Set(seg, &a, &b);
                if (StgCol_TraceSegment(seg)) {
                    BtlChar_SetHeldFlag(c, 0xBA);
                }
            }
            return;
        }
    }

    BtlChar_ClearFlag(chr0, 0xBA);
    BtlChar_ClearFlag(chr1, 0xBA);
    BtlCharApi_GetNodePos(chr0->objId, 0x2F, &a);
    BtlCharApi_GetNodePos(chr1->objId, 0x2F, &b);
    ColSeg_Set(seg, &a, &b);
    if (StgCol_TraceSegment(seg)) {
        BtlChar_SetHeldFlag(chr0, 0xBA);
        BtlChar_SetHeldFlag(chr1, 0xBA);
    }
}


void BtlChar_SetOnceBit(BtlFlagChr *chr, s32 n) {
    chr->bits.once[n >> 3] |= 1 << (n & 7);
}


s32 BtlChar_TestOnceBit(BtlFlagChr *chr, s32 n) {
    u8 m = 1 << (n & 7);

    return (chr->bits.once[n >> 3] & m) != 0;
}


void BtlChar_SetFrameBits(BtlFlagChr *chr, u64 bits) {
    chr->bits.frame |= bits;
}


void BtlChar_RaiseFirstClash(BtlFlagChr *chr) {

    {


        extern s32 BtlChar_GetCount(void);
        s32 i;

        for (i = 0; i < BtlChar_GetCount(); i++) {
            if (({ __auto_type __r2l3 = (BtlChar_Get(i)); BtlChar_TestOnceBit(__r2l3, 0); })) {
                return;
            }
        }
    }

    if (!({ __auto_type __r2l4 = (BtlChar_Get(0)); BtlChar_TestOnceBit(__r2l4, 0); }) && !({ __auto_type __r2l5 = (BtlChar_Get(1)); BtlChar_TestOnceBit(__r2l5, 0); })) {
        BtlChar_SetOnceBit(chr, 0);
        BtlChar_SetFlag(chr, 0xE3);
        BtlEvent_Raise(chr->player, 0x3C);
    }
}
