# 1 "/src/src/battle/btl_char_flag_snd.c"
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
# 1 "/src/src/battle/btl_char_flag_snd.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_flag_snd.c" 2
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
# 3 "/src/src/battle/btl_char_flag_snd.c" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
# 65 "include/battle/btl_cam.h"
typedef struct View {
                Mtx44 world2view;
                Mtx44 world2view2;
                Mtx44 view2screen;
                Mtx44 view2clip;
                Mtx44 unk100;
                Mtx44 world2screen;
                Mtx44 world2clip;
                Mtx44 unk1C0;
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
                Vec4 screenSize;
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                f32 aspectX;
                f32 aspectY;
                f32 centerX;
                f32 centerY;
                f32 zMin;
                f32 zMax;
                f32 nearZ;
                f32 farZ;
                f32 unk258;
                f32 unk25C;
} __attribute__((aligned(16))) View;







typedef struct BtlCamView {
                View view;
                Vec4 pos;
                Vec4 rot;
                s32 split;
                s32 index;
                s32 priority;
                s32 unk28C;
} BtlCamView;


typedef struct BtlCam {
                View layouts[3];
                BtlCamView views[2];
                BtlCamView * __ptr32 __uptr cur;
                u8 unkC44[0xC];
} BtlCam;


typedef struct CamShake {
               f32 time[4];
               f32 strength[4];
} CamShake;

extern BtlCam * __ptr32 __uptr gBtlCam;
extern View * __ptr32 __uptr gBtlCamView;

void View_BuildProjection(View *view);
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258);
void View_UpdateMatrices(View *view, Vec4 *pos);
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot);
void View_Apply(View *view, s32 scissor);
f32 View_GetDistXZ(Vec4 *pos);
void View_InitLayout(View *view, s32 layout);

void BtlCam_SetViewLayout(BtlCamView *view, s32 layout);
void BtlCam_InitViews(void);
void BtlCam_BuildView(BtlCamView *view, s32 apply);
void BtlCam_Reset(void);
void BtlCam_Init(void);
void BtlCam_Term(void);
void BtlCam_UpdateView(s32 side);
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj);
s32 BtlCam_GetDefaultView(void);
void BtlCam_SetLayout(s32 split, s32 apply);
s32 BtlCam_GetPriorityView(void);
void BtlCam_SelectView(s32 idx);
void BtlCam_ApplyView(s32 scissor);
s32 BtlCam_UpdateOverride(void);

void DbgCam_Init(void);
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed);
void DbgCam_SetLocked(s32 locked);

void CamShake_Add(CamShake *shake, f32 strength, f32 time);
void CamShake_Tick(CamShake *shake);
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs);
f32 CamShake_GetTime(CamShake *shake);
# 4 "/src/src/battle/btl_char_flag_snd.c" 2
# 1 "include/sys/snd.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/snd.h" 2
# 26 "include/sys/snd.h"
enum {
    SND_RPC_INIT = 0x0,
    SND_RPC_TERM = 0x1,
    SND_RPC_RESET = 0x2,
    SND_RPC_SET_BANK = 0x3,
    SND_RPC_FREE_BANK = 0x4,
    SND_RPC_SET_MONO = 0x5,
    SND_RPC_SET_PAUSE = 0x6,
    SND_RPC_SET_VOLUME = 0x7,
    SND_RPC_CMD_8 = 0x8,
    SND_RPC_TICK = 0x9,
    SND_RPC_STOP_BANK = 0xA,
    SND_RPC_CMD_B = 0xB,
    SND_RPC_CMD_C = 0xC,
    SND_RPC_QUEUE = 0xD,
    SND_RPC_CMD_E = 0xE,
    SND_RPC_FIGHTERS = 0xF
};


enum {
    SND_CMD_PLAY = 0,
    SND_CMD_STOP_ID = 1,
    SND_CMD_STOP_HANDLE = 2
};


typedef struct SndCmd {
               u8 type;
               u8 loop;
               u16 handle;
               u8 bank;
               u8 id;
               u8 volume;
               u8 pan;
               s32 pitch;
} SndCmd;


typedef struct SndQueue {
                u32 count;
                SndCmd cmd[32];
} SndQueue;


typedef struct SndSifClient {
               void * __ptr32 __uptr pktAddr;
               u32 rpcId;
               s32 semaId;
               u32 mode;
               u32 command;
               void * __ptr32 __uptr buff;
               void * __ptr32 __uptr cbuff;
               void * __ptr32 __uptr endFunc;
               void * __ptr32 __uptr endParam;
               void * __ptr32 __uptr serve;
} SndSifClient;


typedef struct SndRpc {
               s32 reply[16];
               SndSifClient client;
               SndQueue queue;
} SndRpc;


typedef union SndRpcBuf {
    s32 w[0x62];
    s16 h[0xC4];
    SndQueue queue;
} SndRpcBuf;


typedef struct SndBankFile {
               u32 unk00;
               u32 bodyOfs;
               u32 hdOfs;
               u32 seqOfs;
               u32 endOfs;
} SndBankFile;


typedef struct SndBank {
               s32 spuAddr;
               void * __ptr32 __uptr seqIop;
               void * __ptr32 __uptr hdIop;
               void * __ptr32 __uptr body;
               void * __ptr32 __uptr hd;
               void * __ptr32 __uptr seq;
               s32 bodySize;
               s32 hdSize;
               s32 seqSize;
               s32 spuSize;
               s32 hdIopSize;
               s32 seqIopSize;
               s32 pending;
               s32 uploading;
               u8 vagMax;
               u8 loopBits[0x13];
} SndBank;


typedef struct SndMgr {
                SndBank bank[8];
                void * __ptr32 __uptr iopBuf;
                s32 spuMarkCount;
                s32 spuMark[16];
} SndMgr;


typedef struct SndVagParam {
               u32 vagOffset;
               u16 sampleRate;
               u8 loop;
               u8 pad;
} SndVagParam;

typedef struct SndVagInfoChunk {
               u32 creator;
               u32 type;
               u32 size;
               u32 maxNumber;
               u32 offset[1];
} SndVagInfoChunk;

extern SndRpc * __ptr32 __uptr gSndRpc;
extern SndMgr * __ptr32 __uptr gSndMgr;
extern SndRpcBuf gSndRpcBuf;
extern u16 gSndSerial;
extern s32 gSndBankVolume[8];

s32 Snd_RpcCall(s32 cmd, void *data, s32 size);
s32 Snd_RpcIsBusy(void);
void Snd_RpcInit(void);
void Snd_RpcTerm(void);
void Snd_RpcReset(void);
void Snd_RpcSetBank(s32 mask, s32 spuAddr, void *hdIop, void *seqIop);
void Snd_RpcFreeBank(s32 mask);
s32 Snd_QueuePlay(s32 mask, u32 id, u32 volume, u32 pan, s32 pitch, s32 loop);
void Snd_QueueStopId(s32 mask, u32 id);
void Snd_QueueStopHandle(s32 handle);
void Snd_RpcCmdB(s32 a, s32 b);
void Snd_RpcCmdC(s32 a);
void Snd_RpcFlush(void);
void Snd_RpcSetMono(s32 mono);
void Snd_RpcSetPause(s32 mask, s32 on);
void Snd_RpcStopBank(s32 mask);
void Snd_RpcSetVolume(s32 mask, s32 volume);
void Snd_RpcCmd8(s32 a);
void Snd_SpuTransfer(void *iopAddr, s32 spuAddr, s32 size);
s32 Snd_SpuTransferWait(void);
s32 Snd_SpuTransferCheck(void);
void Snd_RpcCmdE(void);
void Snd_RpcSetFighters(s32 count, s32 *ids);
s32 Snd_BankIndex(u32 mask);
s32 Snd_ScaleVolume(s32 bank, s32 volume);
s32 Snd_ScalePan(s32 pan);
s32 Snd_ScalePitch(s32 pitch);
void Snd_SetupBank(SndBank *bank, u32 mask, SndBankFile *file, s32 alloc);
void Snd_SendBank(SndBank *bank, s32 sync);
void Snd_Init(void);
void Snd_Term(void);
void Snd_Reset(void);
void Snd_Update(void);
void Snd_LoadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_ReloadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_LoadBankFile(u32 mask, s32 fileId);
void Snd_UnloadBank(u32 mask);
s32 Snd_IsUploadDone(void);
void Snd_PushSpuMark(void);
s32 Snd_PopSpuMark(void);
void Snd_SetStereo(s32 stereo);
void Snd_SetMasterVolume(s32 volume);
s32 Snd_PlaySe(u32 mask, s32 id);
s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);
void Snd_StopSe(u32 mask, s32 id);
void Snd_StopHandle(s32 handle);
void Snd_CmdB(s32 a, s32 b);
void Snd_CmdC(s32 a);
void Snd_SetPause(s32 mask, s32 on);
void Snd_StopBank(s32 mask);
void Snd_StopBankAndResume(s32 mask);
void Snd_Cmd8(s32 a);
s32 Snd_IsLoopSe(u32 mask, s32 id);
s32 Snd_GetVagMax(u32 mask);
s32 Snd_IsBankLoaded(u32 mask);
void Snd_CmdE(void);
void Snd_SendFighters(void);
SndVagInfoChunk *SndHd_GetVagInfo(u32 *head);
s32 SndHd_GetVagMax(SndBankFile *file);
void SndHd_GetLoopFlags(SndBankFile *file, u8 *flags);
void SndHd_GetLoopBits(SndBankFile *file, u8 *bits);
# 5 "/src/src/battle/btl_char_flag_snd.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 6 "include/sys/file.h" 2
# 23 "include/sys/file.h"
typedef void * __ptr32 __uptr ADXF;
typedef void * __ptr32 __uptr ADXT_HN;


typedef struct AfsPartition {
               char * __ptr32 __uptr name;
               s32 infoSize;
               void * __ptr32 __uptr info;
} AfsPartition;


typedef struct AdxPlayer {
               char * __ptr32 __uptr label;
               s32 workSize;
               s32 reloadSct;
               void * __ptr32 __uptr work;
               ADXT_HN adxt;
} AdxPlayer;


typedef struct AdxDvdFsParam {
               char * __ptr32 __uptr rootDir;
               s32 unk4[4];
} AdxDvdFsParam;


typedef struct AdxFcacheParam {
               char * __ptr32 __uptr dirFile;
               s32 maxFiles;
               void * __ptr32 __uptr buf;
               s32 bufSize;
} AdxFcacheParam;





typedef struct FileReq {
               ListNode node;
               s32 flags;
               s32 id;
               s32 sectors;
               void * __ptr32 __uptr buf;
} FileReq;

enum {
    FILE_QUEUE_IDLE,
    FILE_QUEUE_OPEN,
    FILE_QUEUE_READ,
    FILE_QUEUE_WAIT,
    FILE_QUEUE_NEXT
};


typedef struct FileReqQueue {
               s32 state;
               ADXF adxf;
               List free;
               List pending;
               FileReq entries[32];
} FileReqQueue;

s32 Vsync_Handler(s32 cause);
void Vsync_InstallHandler(void);
void Vsync_Wait(u32 count);

void File_Init(void);
void File_InitAdx(void);
void File_LoadPartition1(void);
s32 File_LoadPartitionNw(s32 pt);
s32 File_IsPartitionLoaded(s32 pt);
s32 File_WaitPartition(s32 pt);
void File_WaitPartitionTimeout(s32 pt);

s32 Disc_Identify(void);
s32 Disc_GetDriveState(void);

void File_InitRequests(void);
s32 File_IsBusy(void);
s32 File_GetPendingCount(void);
void File_CancelRequests(void);

void Port_FileKeepRequestBuffer(void *buffer);

void *File_Request(s32 id, void *buf);
s32 File_UpdateRequests(void);
FileReqQueue *File_GetRequestQueue(void);

void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused);
void *File_LoadSyncByName(char *name, void *buf, s32 unused);
void *File_LoadSync(s32 id, void *buf, s32 unused);
s32 File_GetSize(s32 id);
ADXF File_OpenById(s32 id);
void File_StartAdxById(ADXT_HN adxt, s32 id);
# 6 "include/sys/adx.h" 2


enum {
    ADX_CH_BGM,
    ADX_CH_MAP,
    ADX_CH_SE0,
    ADX_CH_SE1,
    ADX_CH_VOICE0,
    ADX_CH_VOICE1
};
# 39 "include/sys/adx.h"
typedef struct AdxSaveView {
                 u8 unk0[0x1608];
                 s32 flags;
                 u8 unk160C[0x16A4 - 0x160C];
                 s32 volume[3];
} AdxSaveView;

s32 Adx_CalcOutVol(s32 ch, s32 vol);
s32 Adx_ConvPan(s32 pan);
s32 Adx_CalcVolume(s32 ch, s32 vol);
s32 Adx_Stub265720(void);
void Adx_StopAll(void);
void Adx_PauseSeVoice(void);
void Adx_ResumeSeVoice(void);
void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_Stop(s32 ch);
void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan);
void Adx_Resume(s32 ch);
void Adx_SetVolume(s32 ch, s32 vol);
s32 Adx_GetStat(s32 ch);
s32 Adx_IsStopped(s32 ch);
void Adx_SetPan(s32 ch, s32 pan0, s32 pan1);
void Adx_FadeOutStep(s32 ch);
void Adx_SetMono(s32 mono);

void Bgm_PlayEx(s32 id, s32 vol, s32 pan);
void Bgm_Play(s32 id);
void Bgm_Stop(void);
void Bgm_SetVolume(s32 vol);
s32 Bgm_GetStat(void);
s32 Bgm_IsStopped(void);
void Bgm_FadeOutStep(void);

void MapBgm_PlayEx(s32 id, s32 vol, s32 pan);
void MapBgm_Play(s32 id);
void MapBgm_Stop(void);
void MapBgm_SetVolume(s32 vol);
s32 MapBgm_GetStat(void);
s32 MapBgm_IsStopped(void);
void MapBgm_FadeOutStep(void);

void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan);
void Voice_PlayChara(s32 voice, s32 chara, s32 line);
void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayDefault(s32 voice, s32 id);
void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayPausedDefault(s32 voice, s32 id);
void Voice_Resume(s32 voice);
void Voice_Stop(s32 voice);
s32 Voice_GetStat(s32 voice);
s32 Voice_IsStopped(s32 voice);
void Voice_FadeOutStep(s32 voice);

void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayDefault(s32 se, s32 id);
void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayPausedDefault(s32 se, s32 id);
void StreamSe_Resume(s32 se);
void StreamSe_Stop(s32 se);
s32 StreamSe_GetStat(s32 se);
s32 StreamSe_IsStopped(s32 se);
void StreamSe_FadeOutStep(s32 se);
# 6 "/src/src/battle/btl_char_flag_snd.c" 2
# 18 "/src/src/battle/btl_char_flag_snd.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Sin(f32 x);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern f32 BtlUtil_WrapAngle(f32 a);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern s32 BtlChar_GetCount(void);
extern BtlFlagChr *BtlChar_Get(s32 i);
extern void *BtlChar_GetObj(BtlFlagChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlFlagChr *chr);
extern void BtlObj_SetSubState(void *obj, s32 state, s32 arg);
extern s32 Battle_IsSplitScreen(void);
extern s32 Battle_GetMode(void);
extern s32 BtlScript_IsTextShown(void);
extern s32 BtlAnim_TestAttr(BtlFlagChr *chr, u64 mask);
extern s32 BtlAct_GetCurrentClass(BtlFlagChr *chr);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlSuper_GetFlags(BtlFlagChr *chr, s32 slot);

extern BtlFlagRoster * __ptr32 __uptr gBtlChars;

extern void *BtlMember_GetActive(void*);
# 1 "port/include/mod_gogetto_voice.h" 1





static int GV_StreamDonor(int logical,int original){switch(logical){
 case 234:return 51;
 case 235:case 238:case 239:case 241:return 52;
 default:return original;}}
# 44 "/src/src/battle/btl_char_flag_snd.c" 2


const s32 gBtlSndBankMask[8] = { 4, 8, 0x10, 0x20, -1, -1, -1, -1 };


BtlFlagSoundSet *BtlCharSnd_GetSet(BtlFlagChr *chr) {
    if (gBtlChars != 0) {
        return &gBtlChars->sounds[chr->player];
    }
    return 0;
}


BtlFlagSoundSet *BtlCharSnd_GetLoopSet(BtlFlagChr *chr) {
    if (gBtlChars != 0) {
        return &gBtlChars->loopSounds[chr->player];
    }
    return 0;
}


s32 BtlCharSnd_IsLoopPlaying(s32 player, s32 kind, s32 id) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlFlagSound * __ptr32 __uptr slot = BtlCharSnd_GetLoopSet(chr)->slot;
    s32 i;

    if (chr == 0) {
        return 0;
    }
    for (i = 0; i < 4; i++, slot++) {
        if (slot->handle >= 0 && id == slot->id && kind == slot->kind) {
            return 1;
        }
    }
    return 0;
}






static struct { s32 owner, kind, id; } sPortSndOver[32];
static s32 sPortSndOverN;



s32 BtlCharSnd_IsRequested(s32 owner, s32 kind, s32 id) {
    BtlFlagSndReqList * __ptr32 __uptr list = &gBtlChars->snd;
    s32 i;


    for (i = 0; i < sPortSndOverN; i++) {
        if (sPortSndOver[i].owner == owner && sPortSndOver[i].kind == kind && sPortSndOver[i].id == id) {
            return 1;
        }
    }

    for (i = 0; i < list->count; i++) {
        if (owner == list->req[i].p.owner && id == list->req[i].p.id && kind == list->req[i].p.kind) {
            return 1;
        }
    }
    return 0;
}


void BtlCharSnd_Request(Vec4 *pos, s32 owner, s32 kind, f32 near, f32 far, s32 id) {
 extern int DFGoneSound(int,int,int); if(DFGoneSound(owner,kind,id))return;
    BtlFlagSndReqList * __ptr32 __uptr list = &gBtlChars->snd;
    BtlFlagSndReq * __ptr32 __uptr req;
    s32 ok;

    if (gBtlChars != 0) {
        ok = list->count < 4;
        req = &list->req[list->count];

        if (!ok && sPortSndOverN < 32) {
            sPortSndOver[sPortSndOverN].owner = owner;
            sPortSndOver[sPortSndOverN].kind = kind;
            sPortSndOver[sPortSndOverN].id = (u8)id;
            sPortSndOverN++;
        }

        if (ok) {
            Vec4_Copy(&req->pos, pos);
            req->p.owner = owner;
            req->p.kind = kind;
            req->p.id = id;
            req->p.near = near;
            req->p.far = far;
            list->count++;
        }
    }
}


void BtlCharSnd_StoreHandle(BtlFlagSoundSet *set, s32 handle, s32 player, s32 kind, s32 id, s32 force) {
    s32 i;

    if (BtlChar_Get(player) != 0) {
        for (i = 0; i < 4; i++) {
            s32 n = (set->next + i) % 4;

            if (set->slot[n].handle < 0 || force) {
                set->slot[n].handle = handle;
                set->slot[n].kind = kind;
                set->slot[n].id = (u8)id;
                set->next = (set->next + 1) % 4;
                break;
            }
        }
    }
}


void BtlCharSnd_StopUnrequestedLoops(BtlFlagChr *chr) {
    BtlFlagSound * __ptr32 __uptr slot = BtlCharSnd_GetLoopSet(chr)->slot;
    s32 i;

    for (i = 0; i < 4; i++, slot++) {
        if (slot->handle >= 0 && !BtlCharSnd_IsRequested(chr->player, slot->kind, slot->id)) {
            Snd_StopHandle(slot->handle);
            slot->handle = -1;
        }
    }
}


void BtlCharSnd_CalcVolPan(Vec4 *pos, s32 *vol, s32 *pan, f32 near, f32 far) {
    Vec4 d;
    Vec4 fwd;
    Mtx44 cam;
    f32 dist;
    f32 ang;
    s32 v;
    s32 p;

    if (Battle_IsSplitScreen()) {
        *vol = 0x40;
        *pan = 0;
        return;
    }
    Mtx_InverseRT(&cam, &gBtlCamView->world2view2);
    Vec4_Sub(&d, pos, (Vec4 * __ptr32 __uptr )cam.m[3]);
    dist = Vec3_Length(&d);
    Vec4_Copy(&fwd, (Vec4 * __ptr32 __uptr )cam.m[2]);
    if (__builtin_fabsf(d.x) < 0x83126ep-33f && __builtin_fabsf(d.z) < 0x83126ep-33f) {
        ang = 0x0p0f;
    } else if (__builtin_fabsf(fwd.x) < 0x83126ep-33f && __builtin_fabsf(fwd.z) < 0x83126ep-33f) {
        ang = 0x0p0f;
    } else {
        ang = Port_atan2f(d.x, d.z);
        ang = BtlUtil_WrapAngle(ang - Port_atan2f(fwd.x, fwd.z));
    }
    v = BtlUtil_Clamp((0x800000p-23f - (dist - near) / (far - near)) * 0x800000p-16f, 0, 0x80);
    p = ({ __auto_type __r2l1 = (Mathf_Sin(ang) * 0x800000p-17f); BtlUtil_Clamp(__r2l1, -0x40, 0x40); });
    if (Battle_GetMode() == 1) {
        if (BtlScript_IsTextShown()) {
            v = BtlUtil_Max(v - 0x20, 0);
        }
    }
    *vol = v;
    *pan = p;
}


void BtlCharSnd_Init(void) {
    BtlFlagSndReqList * __ptr32 __uptr list = &gBtlChars->snd;
    s32 i;
    s32 j;

    for (i = 0; i < 4; i++) {
        BtlFlagSndParam * __ptr32 __uptr p = &list->req[i].p;

        p->kind = -1;
        p->id = 0xFF;
        p->owner = -1;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(i);
        BtlFlagSoundSet * __ptr32 __uptr set = BtlCharSnd_GetSet(chr);
        BtlFlagSoundSet * __ptr32 __uptr loop = BtlCharSnd_GetLoopSet(chr);

        for (j = 0; j < 4; j++) {
            set->slot[j].handle = -1;
            loop->slot[j].handle = -1;
        }
    }
}


void BtlCharSnd_ClearRequests(void) {
    BtlFlagSndReqList * __ptr32 __uptr list = &gBtlChars->snd;
    s32 i;

    for (i = 0; i < 4; i++) {
        BtlFlagSndParam * __ptr32 __uptr p = &list->req[i].p;

        p->kind = -1;
        p->id = 0xFF;
        p->owner = -1;
    }
    list->count = 0;

    sPortSndOverN = 0;

}


void BtlCharSnd_PlayRequests(void) {
    BtlFlagSndReqList * __ptr32 __uptr list = &gBtlChars->snd;
    s32 i;

    for (i = 0; i < list->count; i++) {
        BtlFlagSndReq * __ptr32 __uptr req = &list->req[i];
        s32 vol;
        s32 pan;
        s32 owner;
        BtlFlagChr * __ptr32 __uptr chr;
        s32 chara;
        s32 handle;

        owner = 0;
        if (req->p.owner >= 0) {
            owner = req->p.owner;
        }
        chr = BtlChar_Get(owner);
        chara = *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlChar_GetObj(chr) + 0xC);
        if (BtlChar_TestMemberUnk70(chr)) {
            chara = 0x56;
        }



        if (owner >= 2 && req->p.kind >= 4) {
            continue;
        }

        switch (req->p.kind) {
        case 4:
            BtlCharSnd_CalcVolPan(&req->pos, &vol, &pan, req->p.near, req->p.far);
 { extern int DF702Audible(int);
 if((req->p.kind==2||req->p.kind==3||req->p.kind==5||req->p.kind==6)&&vol<78&&DF702Audible(owner)){
  extern void Port_Dbg3(const char*,int,int,int,int);
  Port_Dbg3("DF702 voice owner id vol floor",owner,req->p.id,vol,78);
  vol=78;pan/=2;
 }}

            extern int liveDFaudio(void);
   if(liveDFaudio()){
    extern void Port_Dbg3(const char*,int,int,int,int);
    Port_Dbg3("DF stream before",owner,req->p.id,vol,pan);
    if(req->p.id==0x8d30||req->p.id==0x8d31){vol=82;pan=0;}
    else if(vol<68){vol=68;pan/=2;}
   }
   extern void trackBeam6127(int,int);trackBeam6127(owner,req->p.id);StreamSe_Play(owner, req->p.id, vol, pan);
            break;
        case 5:
        case 6:
            BtlCharSnd_CalcVolPan(&req->pos, &vol, &pan, req->p.near, req->p.far);
 { extern int DF702Audible(int);
 if((req->p.kind==2||req->p.kind==3||req->p.kind==5||req->p.kind==6)&&vol<78&&DF702Audible(owner)){
  extern void Port_Dbg3(const char*,int,int,int,int);
  Port_Dbg3("DF702 voice owner id vol floor",owner,req->p.id,vol,78);
  vol=78;pan/=2;
 }}


            {int* __ptr32 __uptr member=BtlMember_GetActive(chr);if(member)chara=GV_StreamDonor(member[0],chara);}

            Voice_PlayCharaEx(owner, chara, req->p.id, vol, pan);
            break;
        case 7:
            BtlCharSnd_CalcVolPan(&req->pos, &vol, &pan, req->p.near, req->p.far);
 { extern int DF702Audible(int);
 if((req->p.kind==2||req->p.kind==3||req->p.kind==5||req->p.kind==6)&&vol<78&&DF702Audible(owner)){
  extern void Port_Dbg3(const char*,int,int,int,int);
  Port_Dbg3("DF702 voice owner id vol floor",owner,req->p.id,vol,78);
  vol=78;pan/=2;
 }}

            Voice_Play(owner, req->p.id, vol, pan);
            break;
        default:
            if (Snd_IsLoopSe(gBtlSndBankMask[req->p.kind], req->p.id)) {
                if (!BtlCharSnd_IsLoopPlaying(owner, req->p.kind, req->p.id)) {
                    BtlCharSnd_CalcVolPan(&req->pos, &vol, &pan, req->p.near, req->p.far);
 { extern int DF702Audible(int);
 if((req->p.kind==2||req->p.kind==3||req->p.kind==5||req->p.kind==6)&&vol<78&&DF702Audible(owner)){
  extern void Port_Dbg3(const char*,int,int,int,int);
  Port_Dbg3("DF702 voice owner id vol floor",owner,req->p.id,vol,78);
  vol=78;pan/=2;
 }}

                    handle = Snd_PlaySeEx(gBtlSndBankMask[req->p.kind], req->p.id, vol, pan, 0);
                    ({ __auto_type __r2l2 = (req->p.id); __auto_type __r2l3 = (req->p.kind); __auto_type __r2l4 = (owner); __auto_type __r2l5 = (handle); __auto_type __r2l6 = (BtlCharSnd_GetLoopSet(chr)); BtlCharSnd_StoreHandle(__r2l6, __r2l5, __r2l4, __r2l3, __r2l2, 0); });
                }
            } else {
                BtlCharSnd_CalcVolPan(&req->pos, &vol, &pan, req->p.near, req->p.far);
 { extern int DF702Audible(int);
 if((req->p.kind==2||req->p.kind==3||req->p.kind==5||req->p.kind==6)&&vol<78&&DF702Audible(owner)){
  extern void Port_Dbg3(const char*,int,int,int,int);
  Port_Dbg3("DF702 voice owner id vol floor",owner,req->p.id,vol,78);
  vol=78;pan/=2;
 }}

                handle = Snd_PlaySeEx(gBtlSndBankMask[req->p.kind], req->p.id, vol, pan, 0);
                ({ __auto_type __r2l7 = (req->p.id); __auto_type __r2l8 = (req->p.kind); __auto_type __r2l9 = (owner); __auto_type __r2l10 = (handle); __auto_type __r2l11 = (BtlCharSnd_GetSet(chr)); BtlCharSnd_StoreHandle(__r2l11, __r2l10, __r2l9, __r2l8, __r2l7, 1); });
            }
            break;
        }
    }
    BtlCharSnd_StopUnrequestedLoops(BtlChar_Get(0));
    BtlCharSnd_StopUnrequestedLoops(BtlChar_Get(1));

    {


        extern s32 BtlChar_GetCount(void);
        for (i = 2; i < BtlChar_GetCount(); i++) {
            if (BtlChar_Get(i) != 0) {
                BtlCharSnd_StopUnrequestedLoops(BtlChar_Get(i));
            }
        }
    }

}


void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far) {
    BtlCharSnd_Request(pos, -1, kind, near, far, id);
}


void BtlCharSnd_PlayCommon(BtlFlagChr *chr, s32 id) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 3, &pos);
    BtlCharSnd_Request(&pos, chr->player, 0, 0xc80000p-16f, 0xbb8000p-13f, id);
}


void BtlCharSnd_PlayCommonFar(BtlFlagChr *chr, s32 id) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 3, &pos);
    BtlCharSnd_Request(&pos, chr->player, 0, 0xc35000p-7f, 0xc35000p-7f, id);
}


void BtlCharSnd_PlayBank8(BtlFlagChr *chr, s32 id) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 3, &pos);
    BtlCharSnd_Request(&pos, chr->player, 1, 0xc80000p-16f, 0xbb8000p-13f, id);
}


void BtlCharSnd_PlayOwn(BtlFlagChr *chr, s32 id) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 0x30, &pos);
    BtlCharSnd_Request(&pos, chr->player, chr->player + 2, 0xc80000p-16f, 0xbb8000p-13f, id);
}


void BtlCharSnd_PlayStream(BtlFlagChr *chr, s32 id) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 3, &pos);
    BtlCharSnd_Request(&pos, chr->player, 4, 0xc80000p-16f, 0xbb8000p-13f, id);
}


void BtlCharSnd_PlayVoice(BtlFlagChr *chr, s32 line) {
    Vec4 pos;

    BtlCharApi_GetNodePos(chr->objId, 0x30, &pos);
    BtlCharSnd_Request(&pos, chr->player, chr->player + 5, 0xc80000p-16f, 0xbb8000p-13f, line);
}


void BtlCharSnd_PlayTechSounds(BtlFlagChr *chr) {
    s32 line = -1;
    s32 se = -1;
    void * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 slot = BtlAct_GetCurrentClass(chr);

    if (slot < 0) {
        return;
    }
    switch (slot) {
    case 0:
        se = -1;
        line = 0x53;
        break;
    case 1:
        se = -1;
        line = 0x55;
        break;
    case 2:
        se = 0x2D;
        line = 0x57;
        break;
    case 3:
        se = 0x31;
        line = 0x59;
        break;
    case 4:
        se = 0x35;
        line = 0x5B;
        break;
    }
    if (se >= 0) {
        if (BtlAnim_TestAttr(chr, 0x10000)) {
            BtlCharSnd_PlayOwn(chr, se);
        }
        if (BtlAnim_TestAttr(chr, 0x20000)) {
            if (!(BtlOpp_GetParamWord0(chr) & 0x80) || !(BtlSuper_GetFlags(chr, slot) & 0x20)) {
                BtlCharSnd_PlayOwn(chr, se + 1);
            }
        }
        if (BtlAnim_TestAttr(chr, 0x40000)) {
            if (!(BtlOpp_GetParamWord0(chr) & 0x80) || !(BtlSuper_GetFlags(chr, slot) & 0x40)) {
                BtlCharSnd_PlayOwn(chr, se + 2);
            }
        }
        if (BtlAnim_TestAttr(chr, 0x80000)) {
            BtlCharSnd_PlayOwn(chr, se + 3);
        }
    }
    if (line >= 0) {
        if (BtlAnim_TestAttr(chr, 0x8000)) {
            BtlCharSnd_PlayVoice(chr, line);
            BtlObj_SetSubState(obj, 2, line);
        }
        if (BtlAnim_TestAttr(chr, 0x8000000000)) {
            BtlCharSnd_PlayVoice(chr, line + 1);
            BtlObj_SetSubState(obj, 2, line + 1);
        }
    }
}


void BtlCharSnd_Stop(BtlFlagChr *chr, s32 kind, s32 id) {
    BtlFlagSound * __ptr32 __uptr slot = BtlCharSnd_GetSet(chr)->slot;
    s32 i;

    for (i = 0; i < 4; i++, slot++) {
        if (slot->handle >= 0 && !BtlCharSnd_IsRequested(chr->player, slot->kind, slot->id) && slot->kind == kind &&
            slot->id == id) {
            Snd_StopHandle(slot->handle);
            slot->handle = -1;
        }
    }
}


void BtlCharSnd_StopCommon(BtlFlagChr *chr, s32 id) {
    BtlCharSnd_Stop(chr, 0, id);
}


void BtlCharSnd_StopOwn(BtlFlagChr *chr, s32 id) {
    BtlCharSnd_Stop(chr, chr->player + 2, id);
}



s32 BtlCharSnd_GetBankMask(s32 kind) {
    return gBtlSndBankMask[kind];
}
