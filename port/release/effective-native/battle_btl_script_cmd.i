# 1 "/src/src/battle/btl_script_cmd.c"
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
# 1 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/battle/btl_script_cmd.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_script_cmd.h" 2
# 108 "include/battle/btl_script_cmd.h"
typedef struct BtlScriptCmdWindow {
               f32 scaleX;
               f32 scaleY;
               f32 unk8;
               u32 color;
               s32 unk10;
               s32 unk14;
               s32 unk18;
               s32 unk1C;
               s32 unk20;
               s32 unk24;
               u32 color28;
               s16 unk2C;
               s16 unk2E;
               u8 unk30[0x18];
               s32 x;
               s32 y;
} BtlScriptCmdWindow;


typedef struct BtlScriptCmdItems {
               s32 id[8];
} BtlScriptCmdItems;



typedef struct BtlScriptCmdWork {
               s32 story;
               void * __ptr32 __uptr textFile;
               void * __ptr32 __uptr file8;
               BtlScriptCmdItems items[2][5];
} BtlScriptCmdWork;


typedef struct BtlScriptCmdFade {
               s32 slot;
               s32 frames;
               s32 wait;
} BtlScriptCmdFade;


typedef struct BtlScriptCmdTalk {
               s32 channel;
               s32 line;
               s32 timer;
               s32 side;
               void * __ptr32 __uptr lip;
               s32 lipStarted;
} BtlScriptCmdTalk;


typedef struct BtlScriptCmdButton {
               s32 pressed;
               s32 button;
} BtlScriptCmdButton;


typedef struct BtlScriptCmdReward {
               s32 unk0[3];
               s32 unkC[3];
               s32 unk18[3];
               s32 unk24[3];
               s32 unk30[3];
} BtlScriptCmdReward;


typedef struct BtlScriptCmdProgress {
               s32 unk0;
               u8 unk4[0x38];
               s32 difficulty;
               BtlScriptCmdReward reward;
} BtlScriptCmdProgress;

s32 BtlScriptCmd_SetCamera(u32 phase, void *taskWork);
s32 BtlScriptCmd_ClearCamera(u32 phase, void *taskWork);
s32 BtlScriptCmd_ShakeCamera(u32 phase, void *taskWork);
s32 BtlScriptCmd_StopShake(u32 phase, void *taskWork);
s32 BtlScriptCmd_MoveCamera(u32 phase, void *taskWork);
s32 BtlScriptCmd_PlaceChar(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCharPos(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCharDir(u32 phase, void *taskWork);
s32 BtlScriptCmd_ClearCtrl100(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCtrl100(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCtrlFE(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCtrlFF(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCtrl101(u32 phase, void *taskWork);
s32 BtlScriptCmd_ClearCtrl101(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetCtrl102(u32 phase, void *taskWork);
s32 BtlScriptCmd_MoveChar(u32 phase, void *taskWork);
s32 BtlScriptCmd_StopCharMoves(u32 phase, void *taskWork);
s32 BtlScriptCmd_FadeIn(u32 phase, void *taskWork);
s32 BtlScriptCmd_FadeOut(u32 phase, void *taskWork);
s32 BtlScriptCmd_ResetFades(u32 phase, void *taskWork);
s32 BtlScriptCmd_Nop1301(u32 phase, void *taskWork);
s32 BtlScriptCmd_LoadText(u32 phase, void *taskWork);
s32 BtlScriptCmd_LoadFile8(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetWindow(u32 phase, void *taskWork);
s32 BtlScriptCmd_PlayBgm(u32 phase, void *taskWork);
s32 BtlScriptCmd_StopBgm(u32 phase, void *taskWork);
s32 BtlScriptCmd_PlaySe(u32 phase, void *taskWork);
s32 BtlScriptCmd_PlayVoice(u32 phase, void *taskWork);
s32 BtlScriptCmd_Talk(u32 phase, void *taskWork);
s32 BtlScriptCmd_Wait(u32 phase, void *taskWork);
s32 BtlScriptCmd_WaitButton(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetStory(u32 phase, void *taskWork);
s32 BtlScriptCmd_Nop3(u32 phase, void *taskWork);
s32 BtlScriptCmd_EndEvent(u32 phase, void *taskWork);
s32 BtlScriptCmd_BeginScene(u32 phase, void *taskWork);
s32 BtlScriptCmd_EndScene(u32 phase, void *taskWork);
s32 BtlScriptCmd_Battle(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetResult(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetTriggers(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetRule(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetSide(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetMember(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetStatus0(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetStatus1(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetSpeakers(u32 phase, void *taskWork);
s32 BtlScriptCmd_SetRewards(u32 phase, void *taskWork);
# 3 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/battle/btl_script.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_script.h" 2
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
# 6 "include/battle/btl_script.h" 2
# 19 "include/battle/btl_script.h"
typedef struct BtlScriptEvent {
    u8 present : 1;
    u8 group : 3;
    u8 cmd4B1 : 1;
    u8 side : 1;
    u8 kind : 2;
} BtlScriptEvent;


typedef struct BtlScriptCamKey {
               s32 flags;
               f32 time;
               s32 unk8[2];
               Vec4 pos;
               Vec4 rot;
} BtlScriptCamKey;


typedef struct BtlScriptCam {
               s32 active;
               s32 time;
               s32 index;
               s32 unkC;
               BtlScriptCamKey key[9];
} BtlScriptCam;


typedef struct BtlScriptWindow {
               u8 unk0[0x48];
               s32 unk48;
               s32 unk4C;
} BtlScriptWindow;







typedef struct BtlScriptSpeaker {
               s16 side;
               s16 member;
} BtlScriptSpeaker;


typedef struct BtlScriptLine {
               s8 enabled;
               s8 once;
               s16 timer;
               s32 id;
} BtlScriptLine;


typedef struct BtlScriptStart {
               s32 action;
               BtlScriptEvent * __ptr32 __uptr event;
} BtlScriptStart;


typedef struct BtlScriptRequest {
               s32 kind;
               s32 trigger;
               union {
        BtlScriptLine line;
        BtlScriptStart start;
    } u;
} BtlScriptRequest;


typedef struct BtlScriptTalk {
                BtlScriptWindow windows[2];
                BtlScriptSpeaker speakers[300];
                BtlScriptRequest requests[50];
                s32 requestCount;
} BtlScriptTalk;


typedef struct BtlScriptWork {
                s32 story;
                void * __ptr32 __uptr textFile;
                void * __ptr32 __uptr file8;
                u8 unkC[0x140];
                BtlScriptEvent events[52];
                BtlScriptStart cur;
                s16 textWindow;
                s16 textId;
                f32 shakeTime;
                BtlScriptCam cam;
                BtlScriptRequest * __ptr32 __uptr pending;
                BtlScriptTalk talk;
                BtlScriptLine * __ptr32 __uptr voice[4];
                u8 unkBD8[8];
} BtlScriptWork;

void BtlScript_InitWork(void);
void BtlScript_Init(void);
void BtlScript_Nop(void);
void BtlScript_ScanEvents(s32 script);
void BtlScript_Restart(void);
void BtlScript_Update(void);
void BtlScript_UpdateView(void);
void BtlScript_Free(void);
s32 BtlScript_IsEventRunning(void);
void BtlScript_AbortEvents(void);
void BtlScript_SetStory(s32 story);
s32 BtlScript_GetStory(void);
void BtlScript_RequestTextFile(s32 id);
void *BtlScript_GetText(s32 n);
void BtlScript_RequestFile8(s32 id);
void *BtlScript_GetFile8Entry(s32 n);
BtlScriptWindow *BtlScript_GetWindow(s32 n);
void BtlScript_SetText(s32 window, s32 text);
void BtlScript_ClearText(s32 text);
void BtlScript_SetSpeaker(s32 n, s32 who);
BtlScriptSpeaker *BtlScript_GetSpeaker(s32 n);
BtlScriptEvent *BtlScript_GetCurrentEvent(void);
void BtlScript_ResetView(void);
s32 BtlScript_IsTriggered(s32 trigger, s32 range);
s32 BtlScript_GetVoiceFile(s32 line);
void BtlScript_AddLine(s32 trigger, s32 line, s32 once);
void BtlScript_AddEvent(s32 trigger, s32 action);
s32 BtlScript_IsLineVoiceStopped(BtlScriptLine *line);
void BtlScript_PlayLine(BtlScriptLine *line);
void BtlScript_GetSpeakerSlot(s32 *side, s32 *window, BtlScriptSpeaker *speaker);
s32 BtlScript_IsLinePlaying(BtlScriptLine *line);
void BtlScript_StartWaitEvents(void);
void BtlScript_UpdateEvents(void);
void BtlScript_UpdateLines(void);
void BtlScript_UpdateRequests(void);
void BtlScript_StartPending(void);
void BtlScript_UpdateHud(void);
s32 BtlScript_IsSlotBusy(s32 side, s32 window);
void BtlScript_StopVoice(s32 side);
void BtlScript_StopVoices(void);
s32 BtlScript_IsTextShown(void);
# 4 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/sys/gsc.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gsc.h" 2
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
# 6 "include/sys/gsc.h" 2
# 34 "include/sys/gsc.h"
typedef struct GscChunk {
               u32 tag;
               u32 headSize;
               u32 dataSize;
               s32 arg;
} GscChunk;






typedef s32 (* __ptr32 __uptr GscHandler)(s32 phase, void *work);


typedef struct GscCommand {
               s32 id;
               GscHandler handler;
} GscCommand;


typedef struct GscFile {
               ListNode link;
               s32 unk8;
               s32 handle;
               s32 taskSerial;
               GscChunk * __ptr32 __uptr file;
               GscChunk * __ptr32 __uptr head;
               GscChunk * __ptr32 __uptr code;
               GscChunk * __ptr32 __uptr data;
} GscFile;


typedef struct GscTask {
               ListNode link;
               s32 unk8;
               s32 id;
               s32 action;
               GscChunk * __ptr32 __uptr data;
               u32 * __ptr32 __uptr pc;
               u32 * __ptr32 __uptr operand;
               s32 flags;
               s32 time;
               s32 child;
               s32 abort;
               u8 work[0x20];
} GscTask;

void Gsc_Init(GscCommand *commands, s32 fileMax, s32 taskMax);
void Gsc_InitDefault(GscCommand *commands);
void Gsc_Exit(void);
void Gsc_Nop(void);
void Gsc_SetCommands(GscCommand *commands);
void Gsc_Update(void);
void Gsc_StepTaskById(s32 id);
void Gsc_NotifyAll(void);
void Gsc_StepTask(GscTask *task);
s32 Gsc_LoadFile(GscChunk *file);
void Gsc_UnloadFile(s32 handle);
GscFile *Gsc_FindFile(s32 handle);
s32 Gsc_IsFileLoaded(s32 handle);
s32 Gsc_GetFileCount(void);
GscTask *Gsc_FindTask(s32 id);
s32 Gsc_IsTaskAlive(s32 id);
s32 Gsc_GetTaskCount(void);
s32 Gsc_GetTaskTime(s32 id);
s32 Gsc_StartMain(s32 handle);
void Gsc_RunAction(s32 handle, s32 action);
s32 Gsc_StartAction(s32 handle, s32 action);
void Gsc_KillTask(s32 id);
void Gsc_AbortTask(s32 id);
s32 Gsc_HasAction(s32 handle, s32 action);
GscTask *Gsc_GetCurrentTask(void);
s32 Gsc_CallAction(s32 action);
s32 Gsc_GetCurrentTime(void);
s32 Gsc_IsCurrentBegun(void);
void Gsc_DumpFile(s32 handle);
void Gsc_DumpCurrent(void);
void Gsc_DumpCommand(u32 *cmd, GscChunk *data);
void Gsc_DumpFileNode(GscFile *file);
void Gsc_DumpCommandsById(GscFile *file, s32 id);
s32 Gsc_GetInt(void);
f32 Gsc_GetFloat(void);
char *Gsc_GetString(void);
s32 Gsc_GetIntOr(s32 def);
f32 Gsc_GetFloatOr(f32 def);
char *Gsc_GetStringOr(char *def);
s32 Gsc_SkipOperand(void);
void Gsc_ResetOperands(void);
s32 Gsc_FindOption(s8 letter);
s32 Gsc_FindOptionN(s8 letter, s32 n);
s32 Gsc_SeekOption(s32 n);
s32 Gsc_CountOptions(void);
s32 Gsc_CountOption(s8 letter);
s32 Gsc_HasOperand(void);
s32 Gsc_MakeFileHandle(s32 serial);
s32 Gsc_MakeTaskId(s32 handle, s32 serial);
s32 Gsc_GetFileHandle(s32 id);
u32 *Gsc_NextCommand(u32 *cmd);
void *GscTask_PeekOperand(GscTask *task);
void *GscTask_NextOperand(GscTask *task, s32 type);
GscHandler Gsc_FindHandler(s32 id);
GscFile *Gsc_GetFreeFile(void);
void Gsc_LinkFile(GscFile *file);
void Gsc_FreeFile(GscFile *file);
GscTask *Gsc_GetFreeTask(void);
void Gsc_LinkTask(GscTask *task);
void Gsc_FreeTask(GscTask *task);
u32 *Gsc_FindAction(GscChunk *code, s32 action, s32 unused);
# 5 "/src/src/battle/btl_script_cmd.c" 2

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
# 7 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/battle/battle_work.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_work.h" 2
# 96 "include/battle/battle_work.h"
typedef struct BattleRes {
               s32 unk0;
               void * __ptr32 __uptr stage;
               void * __ptr32 __uptr unk8;
               void * __ptr32 __uptr bank;
               void * __ptr32 __uptr script;
               void * __ptr32 __uptr transition;
               void * __ptr32 __uptr sndCommon;
               void * __ptr32 __uptr sndStage;
               void * __ptr32 __uptr sndChara[2];
               s32 unk28;
               s32 stageSize;
               s32 unk30;
               s32 bankSize;
               u8 unk38[0x18];
} BattleRes;
# 139 "include/battle/battle_work.h"
typedef struct BtlJob {
               SListNode node;
               s32 (* __ptr32 __uptr step)(struct BtlJob *job);
               s32 state;
               s32 kind;
               s32 side;
               s32 chara;
               s32 animChara;
               s32 unk1C;
               s32 voiceChara;
               s32 costume;
               s32 variant;
               s32 modelOnly;
               s32 initial;
               u8 unk34[0xC];
} BtlJob;


typedef struct BtlJobPool {
                BtlJob jobs[8];
                SList free;
} BtlJobPool;
# 171 "include/battle/battle_work.h"
void Battle_ClearWork(void);
void Battle_ResetWork(void);
void Battle_UpdateWork(void);
s32 Battle_Load(void);
s32 Battle_Unload(void);

BtlJobPool *BtlJob_GetPool(void);
void BtlJob_InitPool(void);
BtlJob *BtlJob_Alloc(void);
s32 BtlJob_Free(BtlJob *job);
s32 BtlJob_GetFreeCount(void);

void BtlLoad_BeginStageSwap(void);
void BtlLoad_EndStageSwap(void);
s32 BtlLoad_StepStageReload(BtlJob *job);
s32 BtlLoad_StepStageChange(BtlJob *job);
s32 BtlLoad_StepObject(BtlJob *job);
s32 BtlLoad_StepChara(BtlJob *job);
s32 BtlLoad_StepInitial(BtlJob *job);
s32 BtlLoad_RequestStageReload(s32 stage);
s32 BtlLoad_RequestStageChange(s32 stage);
void BtlLoad_PollObjectRequest(void);
void BtlLoad_PollCharaRequest(void);
void BtlLoad_Reload(void);
void BtlLoad_PushInitialJob(void);
void BtlLoad_FreeAll(void);

void BattleResult_Clear(void);
void BattleResult_Set(s32 flags, s32 reason);
s32 BattleResult_IsAborted(void);
s32 Battle_IsRematchRequested(void);
s32 BattleResult_HasWinner(void);
s32 BattleResult_IsPlayerWin(void);
s32 BattleResult_IsReasonBit20(void);
s32 BattleResult_GetWinnerSide(void);
s32 BattleResult_IsKo(void);
s32 BattleResult_IsTimeUp(void);
s32 BattleResult_IsReasonBit2(void);
s32 BattleResult_IsReasonBit18(void);
s32 BattleResult_IsReasonBit5or6(void);
s32 BattleResult_IsWinnerEvent59Clear(void);
s32 BattleResult_IsEvent3CSet(s32 side);
void BattleResult_CollectEvents(BattleResult *result);
# 8 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/battle/btl_facade.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_facade.h" 2
# 43 "include/battle/btl_facade.h"
typedef struct BtlFacadeItem {
               u16 id;
               u16 unk2;
} BtlFacadeItem;







struct Vec4;


s32 BtlFacade_ShakeCamera(f32 time);
void BtlFacade_SetFixedCamera(struct Vec4 *pos, struct Vec4 *rot);
void BtlFacade_GetFixedCamera(struct Vec4 *pos, struct Vec4 *rot);
void BtlFacade_ClearFixedCamera(void);


void BtlFacade_SetObjSubState14(s32 side, s32 arg);
void BtlFacade_EndObjSubState3(s32 side);
void BtlFacade_SetCpuParam8(s32 value);
void BtlFacade_SetCpuParam4(s32 value);


void BtlFacade_SetCharPos(s32 side, struct Vec4 *pos);
void BtlFacade_SetCharRot(s32 side, struct Vec4 *dir);
void BtlFacade_PlayCharMotion(s32 side, s32 type, s32 mode, f32 value);
s32 BtlFacade_IsCharMotionPlaying(s32 side);
s32 BtlFacade_IsCharAction4(s32 side);
void BtlFacade_StopCharMotion(s32 side);
void BtlFacade_SetCtrlFE(s32 side);
void BtlFacade_SetCtrlFF(s32 side);
void BtlFacade_SetCtrl101(s32 side);
void BtlFacade_ClearCtrl101(s32 side);
void BtlFacade_SetCtrl102(s32 side);
void BtlFacade_ClearCtrl100(s32 side);
void BtlFacade_SetCtrl100(s32 side);
void BtlFacade_SetCtrl10D(s32 side);
void BtlFacade_ClearCtrl10D(s32 side);


s32 BtlFacade_GetActiveMember(s32 side);
void BtlFacade_NotifyMemberItems(s32 side, s32 member);
void BtlFacade_SetMemberItems(s32 side, s32 member, BtlFacadeItem *src);
void BtlFacade_AddHp(s32 side, s32 member, f32 ratio);
void BtlFacade_RaiseHp(s32 side, s32 member, f32 ratio);
void BtlFacade_LowerHp(s32 side, s32 member, f32 ratio);
void BtlFacade_AddGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_RaiseGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_LowerGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_AddGauge14(s32 side, s32 member, s32 value);
void BtlFacade_RaiseGauge14(s32 side, s32 member, s32 value);
void BtlFacade_LowerGauge14(s32 side, s32 member, s32 value);
void BtlFacade_SetMaxPower(s32 side, s32 on);


void BtlFacade_Transform(s32 side, s32 id);
void BtlFacade_Fuse(s32 side, s32 id);
void BtlFacade_ChangeMember(s32 side, s32 member);
void BtlFacade_PulseCtrl10D(s32 side);
s32 BtlFacade_AreBothInterruptible(void);
s32 BtlFacade_CanCharAct(s32 side);
void BtlFacade_ForceAction01(s32 side, s32 second);
void BtlFacade_ForceAction23(s32 side, s32 second);
void BtlFacade_ForceAction4(s32 side);
void BtlFacade_Nop(void);
void BtlFacade_ForceBoth111(void);
void BtlFacade_ForceBoth110(void);
void BtlFacade_ForceActions(s32 kind0, s32 kind1);


s32 BtlFacade_CallSeqExtra(void);
s32 BtlFacade_CallSeqExtra2(void);
s32 BtlFacade_ResetSubClock(void);
void BtlFacade_SetEndCheckOff(s32 off);
s32 BtlFacade_GetEndCheckOff(void);
void BtlFacade_RequestStageChange(void);
void BtlFacade_SetFlag200(void);
void BtlFacade_ClearFlag200(void);
void BtlFacade_SetResult(s32 kind);
s32 BtlFacade_IsNotFinished(void);
void BtlFacade_BeginInterrupt(void);
void BtlFacade_EndInterrupt(void);
void BtlFacade_BeginWait(void);
s32 BtlFacade_IsWaitOff(void);
# 9 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/battle/btl_scene.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_scene.h" 2
# 83 "include/battle/btl_scene.h"
typedef struct BtlTaskClass {
               void (* __ptr32 __uptr update)(void *task);
               void (* __ptr32 __uptr init)(void *task, void *arg);
               void (* __ptr32 __uptr term)(void *task);
               void (* __ptr32 __uptr postUpdate)(void *task);
               void (* __ptr32 __uptr reset)(void *task);
               void (* __ptr32 __uptr draw)(void *task);
} BtlTaskClass;


typedef struct BtlSceneRate {
               f32 rate[6];
               f32 scale;
} BtlSceneRate;


typedef struct BtlScene {
               void * __ptr32 __uptr root;
               void * __ptr32 __uptr group;
               void * __ptr32 __uptr layer[5];
               s32 layerMask;
               s32 notFirstView;
               s32 singleView;
               s32 flags;
               BtlSceneRate * __ptr32 __uptr rates;
               u32 randState;
} BtlScene;


typedef struct BtlBlastRec {
               s32 objId;
               s32 unk4[2];
               s32 active;
               u8 unk10[0x40];
               s32 flags;
               u8 unk54[0x13C];
} BtlBlastRec;

typedef struct BtlBlastList {
                 BtlBlastRec rec[64];
                 s32 count;
} BtlBlastList;

extern BtlScene * __ptr32 __uptr gBtlScene;
extern s32 gBtlSceneCharCount;

void BtlScene_Init(s32 layerMask);
void BtlScene_Term(void);
void BtlScene_Update(void);
void BtlScene_PostUpdate(void);
void BtlScene_Reset(s32 mode);
void BtlScene_Draw(s32 first);

s32 *BtlScene_GetCommonEntry(s32 idx);
s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
s32 BtlScene_GetPackEntrySize(s32 *base, s32 idx);
s32 BtlScene_TestCharPackBit(s32 side, s32 bit);
s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
s32 BtlScene_GetStageData(void);

s32 BtlScene_IsTimeStopped(void);
s32 BtlScene_IsCharStopped(s32 objId);
s32 BtlScene_IsAnyCharStopped(void);
void BtlScene_SetCharCount(s32 count);
s32 BtlScene_GetCharCount(void);
s32 BtlScene_IsSecondView(void);
s32 BtlScene_IsCharInView(s32 objId);
s32 BtlScene_IsStageFlagOn(void);
s32 BtlScene_GetStageFlag(void);
void BtlScene_SetSingleView(s32 singleView);
s32 BtlScene_IsSingleView(void);

void BtlScene_FreeLayer0(void);
void BtlScene_CreateLayer0(void);
void *BtlScene_GetGroup(void);
void BtlScene_FreeCharLayer2(s32 chr);
void BtlScene_CreateCharLayer2(s32 chr);
void BtlScene_FreeChar(s32 chr);
void BtlScene_CreateChar(s32 chr);

s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);

void BtlScene_RequestStageChange(void);
s32 BtlScene_IsStageChangeRequested(void);
void BtlScene_ClearStageChangeRequest(void);
void BtlScene_CheckStageChange(void);

void BtlScene_InitRates(void);
void BtlScene_TermRates(void);
void BtlScene_SetCharRate(s32 chr, s32 slot, f32 value);
f32 BtlScene_GetCharRate(s32 chr, s32 slot);
void BtlScene_UpdateAllCharScales(void);
void BtlScene_UpdateCharScales(void);
f32 BtlScene_GetCharScale(s32 chr);

void BtlSceneRoot_Init(void *task);
void BtlSceneRoot_Term(void);
void BtlSceneRoot_Update(void);
void BtlScene_CreateLayers(void *group);
void BtlScene_FreeLayers(void);

s32 BtlScene_Rand(void);
f32 BtlScene_RandF(void);
f32 BtlScene_RandRangeF(f32 a, f32 b);
s32 BtlScene_RandRange(s32 a, s32 b);
void BtlScene_UpdateRecords(void);
# 10 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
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
# 11 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/sys/fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/fade.h" 2
# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 6 "include/sys/fade.h" 2
# 47 "include/sys/fade.h"
typedef Ramp FadeRamp;


typedef struct Fade {
               f32 color[4];
               f32 from[4];
               f32 to[4];
               f32 delta[4];
               FadeRamp ramp;
               s32 flags;
               s32 unk5C;
} Fade;


typedef struct FadeColors {
               f32 clear[4];
               f32 opaque[4];
} FadeColors;

extern Fade gFade[3];
extern FadeColors gFadeColors[3];

void Fade_DrawRect(Fade *fade);
void FadeSlot_Reset(Fade *fade);
void FadeSlot_SetPause(Fade *fade, s32 pause);
void FadeSlot_CalcColor(Fade *fade);
s32 FadeSlot_IsPaused(Fade *fade);
s32 FadeSlot_IsActive(Fade *fade);
s32 FadeSlot_IsDone(Fade *fade);
void FadeSlot_Update(Fade *fade);
void FadeSlot_Draw(Fade *fade);
void Fade_Init(void);
void Fade_Term(void);
void Fade_ResetAll(void);
void Fade_Reset(s32 idx);
void Fade_PauseAll(s32 pause);
void Fade_Pause(s32 idx, s32 pause);
s32 Fade_IsPaused(s32 idx);
s32 Fade_IsActive(s32 idx);
s32 Fade_IsDone(s32 idx);
void Fade_Start(s32 idx, s32 dir, f32 seconds);
void Fade_UpdateAll(void);
void Fade_DrawScreen(void);
void Fade_DrawSlot2(void);
# 12 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 13 "/src/src/battle/btl_script_cmd.c" 2
# 1 "include/sys/save.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/save.h" 2
# 25 "include/sys/save.h"
s32 Save_GetStoryRank(s32 chapter);
void Save_RaiseStoryRank(s32 chapter, s32 rank);
# 59 "include/sys/save.h"
typedef struct SaveSlot {
               s32 flags;
               s32 val[3];
} SaveSlot;


typedef struct SaveCustom {
               u16 item[3][8];
               s32 unk30;
               u16 level;
               u16 unk36;
} SaveCustom;


typedef struct SaveRec {
               u8 unk0[0x14];
               u16 level;
               u16 unk16;
               s32 chara;
} SaveRec;

typedef struct SaveData {
                 s32 unk0;
                 s32 unk4;
                 s32 unlockFlags;
                 s32 unkC;
                 SaveSlot slot[9];
                 u8 unkA0[0x208 - 0xA0];
                 s32 unk208;
                 s32 unk20C;
                 u8 unk210[0x77C - 0x210];
                 s32 unk77C;
                 u8 unk780[0xA08 - 0x780];
                 s32 unkA08;
                 s32 unkA0C;
                 s32 unkA10;
                 u8 unkA14[0xC10 - 0xA14];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 s32 rule[6];
                 u8 unkC4C[0x1008 - 0xC4C];
                 s32 unk1008;
                 s32 unk100C;
                 u8 unk1010[0x1208 - 0x1010];
                 s32 unk1208;
                 u8 unk120C[0x1608 - 0x120C];
                 s32 flags;
                 s32 key[2][8];
                 s32 keyEdit[2][8];
                 s32 unk168C[2];
                 s32 unk1694;
                 s32 unk1698;
                 s32 screenX;
                 s32 screenY;
                 s32 soundMode;
                 s32 bgmVolume;
                 s32 seVolume;
                 u8 unk16B0[0x1808 - 0x16B0];
                 SaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
                 u8 unk302C[0x4000 - 0x302C];
} SaveData;


typedef struct ItemFile {
               s32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ItemFile;

typedef struct ItemInfo {
               u8 unk0[0x14];
               s32 flags;
               u8 unk18[0x10];
} ItemInfo;

extern SaveData * __ptr32 __uptr gSaveData;





void Save_UnlockAll(SaveData *opt);
void Save_SetDefaults(SaveData *opt);
void Save_Stub266600(SaveData *opt);
void Save_Init(void);
void Save_AddItem(s32 idx);
void Save_AddMoney(s32 amount);
void Save_ResetRules(void);
# 14 "/src/src/battle/btl_script_cmd.c" 2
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
# 15 "/src/src/battle/btl_script_cmd.c" 2
# 30 "/src/src/battle/btl_script_cmd.c"
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);




extern void BtlFacade_PlayCharMotion(s32 side, s32 type, s32 mode, f32 value);






extern BtlScriptCmdWindow *Font_GetStyle(void);

extern void BtlStage_GetStartPlace(s32 side, Vec4 *pos, Vec4 *rot, s32 arg);

extern void BtlFacade_SetCpuParam8Ex(s32 value, s32 unused) __asm__("BtlFacade_SetCpuParam8");

extern BtlScriptCmdProgress * __ptr32 __uptr gProgress;
extern BtlScriptWork gBtlScript;
# 58 "/src/src/battle/btl_script_cmd.c"
s32 BtlScriptCmd_SetCamera(u32 phase, void *taskWork) {
    Vec4 pos;
    Vec4 rot;
    BtlScriptCam * __ptr32 __uptr cam = &gBtlScript.cam;
    s32 ret = 0;

    switch (phase) {
    case 0:
    case 4:
        cam->active = 0;
        cam->time = 0;
        cam->index = 0;
        pos.x = Gsc_GetFloat();
        pos.y = Gsc_GetFloat();
        pos.z = Gsc_GetFloat();
        rot.x = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.y = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.z = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        BtlFacade_SetFixedCamera(&pos, &rot);
        ret = 1;
        break;
    case 1:
    case 2:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_ClearCamera(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_ClearFixedCamera();
    }
    return 1;
}


s32 BtlScriptCmd_ShakeCamera(u32 phase, void *taskWork) {
    s32 ret = 0;
    f32 time;

    switch (phase) {
    case 0:
        time = Gsc_GetFloat();
        BtlFacade_ShakeCamera(time);
        if (Gsc_FindOption('l')) {
            gBtlScript.shakeTime = time;
        }
        ret = 1;
        break;
    case 4:
        ret = 1;
        break;
    case 1:
    case 2:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_StopShake(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

        work->shakeTime = 0x0p0f;
        BtlFacade_ShakeCamera(work->shakeTime);
    }
    return 1;
}



s32 BtlScriptCmd_MoveCamera(u32 phase, void *taskWork) {
    Vec4 pos;
    Vec4 rot;
    Vec4 curPos;
    Vec4 curRot;
    BtlScriptCam * __ptr32 __uptr cam = &gBtlScript.cam;
    s32 ret = 0;
    s32 i;
    BtlScriptCam * __ptr32 __uptr p;
    BtlScriptCam * __ptr32 __uptr last;
    f32 time;

    switch (phase) {
    case 0:
        cam->active = 0;
        cam->time = 0;
        cam->index = 0;
        for (i = 8; i >= 0; i--) {
            cam->key[i].flags = 0;
        }
        if (Gsc_FindOption('l')) {
            BtlFacade_GetFixedCamera(&curPos, &curRot);
            Vec4_Copy(&cam->key[0].pos, &curPos);
            Vec4_Copy(&cam->key[0].rot, &curRot);
            cam->key[0].time = 0x0p0f;
            cam->key[0].flags = 1;
            p = cam;
            for (i = 0; Gsc_FindOptionN('l', i) && i < 8;) {
                i++;
                time = Gsc_GetFloat();
                pos.x = Gsc_GetFloat();
                pos.y = Gsc_GetFloat();
                pos.z = Gsc_GetFloat();
                rot.x = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
                rot.y = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
                rot.z = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
                Vec4_Copy(&p->key[1].pos, &pos);
                Vec4_Copy(&p->key[1].rot, &rot);
                p->key[1].flags = 1;
                p->key[1].time = time;
                p = ((BtlScriptCam * __ptr32 __uptr )((u8 * __ptr32 __uptr )(p) + sizeof(BtlScriptCamKey)));
            }
            cam->active = 1;
        }
        if (Gsc_FindOption('w') == 0) {
            ret = 1;
        }
        break;
    case 2:
        if (cam->active == 0) {
            ret = 1;
        }
        break;
    case 4:
        cam->active = 0;
        for (last = cam;; last = ((BtlScriptCam * __ptr32 __uptr )((u8 * __ptr32 __uptr )(last) + sizeof(BtlScriptCamKey)))) {
            if (last->key[1].flags == 0) {
                BtlFacade_GetFixedCamera(&last->key[0].pos, &last->key[0].rot);
                break;
            }
        }
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_PlaceChar(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        Vec4 pos;
        Vec4 rot;
        s32 side = (((Gsc_GetInt()) >> 15) & 1);

        pos.x = Gsc_GetFloat();
        pos.y = Gsc_GetFloat();
        pos.z = Gsc_GetFloat();
        pos.w = 0x800000p-23f;
        rot.x = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.y = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.z = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.w = 0x800000p-23f;
        BtlFacade_SetCharPos(side, &pos);
        BtlFacade_SetCharRot(side, &rot);
    }
    return 1;
}


s32 BtlScriptCmd_SetCharPos(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        Vec4 pos;
        s32 side = (((Gsc_GetInt()) >> 15) & 1);

        pos.x = Gsc_GetFloat();
        pos.y = Gsc_GetFloat();
        pos.z = Gsc_GetFloat();
        pos.w = 0x800000p-23f;
        BtlFacade_SetCharPos(side, &pos);
    }
    return 1;
}


s32 BtlScriptCmd_SetCharDir(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        Vec4 rot;
        s32 side = (((Gsc_GetInt()) >> 15) & 1);

        rot.x = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.y = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.z = ((Gsc_GetFloat()) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.w = 0x800000p-23f;
        BtlFacade_SetCharRot(side, &rot);
    }
    return 1;
}


s32 BtlScriptCmd_ClearCtrl100(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_ClearCtrl100((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_SetCtrl100(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_SetCtrl100((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_SetCtrlFE(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_SetCtrlFE((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_SetCtrlFF(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_SetCtrlFF((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_SetCtrl101(u32 phase, void *taskWork) {
    if (phase == 0) {
        BtlFacade_SetCtrl101((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_ClearCtrl101(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_ClearCtrl101((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}


s32 BtlScriptCmd_SetCtrl102(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_SetCtrl102((((Gsc_GetInt()) >> 15) & 1));
    }
    return 1;
}





s32 BtlScriptCmd_MoveChar(u32 phase, void *taskWork) {
    s32 * __ptr32 __uptr work = taskWork;
    s32 ret = 0;
    s32 side;
    s32 type;
    s32 loop;
    s32 done;
    f32 value;

    switch (phase) {
    case 0:
    case 4:
        side = (((Gsc_GetInt()) >> 15) & 1);
        value = 0x0p0f;
        type = Gsc_GetInt();
        if (Gsc_FindOption('t')) {
            value = Gsc_GetFloat();
        }
        done = 1;
        loop = Gsc_FindOption('l') != 0;
        if (Gsc_FindOption('w')) {
            ret = loop;
        } else {
            ret = done;
        }
        BtlFacade_ClearCtrl100(side);
        work[0] = side;
        BtlFacade_PlayCharMotion(side, type, loop, value);
        if (phase == 4) {
            ret = 1;
        }
        break;
    case 2:
        ret = BtlFacade_IsCharMotionPlaying(work[0]) == 0;
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_StopCharMoves(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlFacade_StopCharMotion(0);
        BtlFacade_StopCharMotion(1);
    }
    return 1;
}



s32 BtlScriptCmd_FadeIn(u32 phase, void *taskWork) {
    BtlScriptCmdFade * __ptr32 __uptr work = taskWork;
    s32 ret = 0;
    f32 time;

    switch (phase) {
    case 0:
    case 4:
        time = Gsc_GetFloat();
        if (Gsc_FindOption('W') == 0) {
            work->slot = 0;
        } else {
            work->slot = 1;
        }
        Fade_Start(work->slot, 1, time);
        work->frames = 0;
        work->wait = Gsc_FindOption('w');
        if (work->wait == 0) {
            ret = 1;
        }
        break;
    case 2:
        if (Fade_IsDone(work->slot)) {
            ret = work->frames > 0;
            work->frames++;
        }
        break;
    case 1:
        if (work->wait != 0) {
            Fade_Reset(work->slot);
        }
        break;
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_FadeOut(u32 phase, void *taskWork) {
    BtlScriptCmdFade * __ptr32 __uptr work = taskWork;
    s32 ret = 0;
    f32 time;

    switch (phase) {
    case 0:
    case 4:
        time = Gsc_GetFloat();
        if (Gsc_FindOption('W') == 0) {
            work->slot = 0;
        } else {
            work->slot = 1;
        }
        Fade_Start(work->slot, 0, time);
        work->frames = 0;
        work->wait = Gsc_FindOption('w');
        if (work->wait == 0) {
            ret = 1;
        }
        break;
    case 2:
        if (Fade_IsDone(work->slot)) {
            ret = work->frames > 0;
            work->frames++;
        }
        break;
    case 1:
        if (work->wait != 0) {
            Fade_Reset(work->slot);
        }
        break;
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_ResetFades(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        Fade_Reset(0);
        Fade_Reset(1);
    }
    return 1;
}


s32 BtlScriptCmd_Nop1301(u32 phase, void *taskWork) {
    return 1;
}


s32 BtlScriptCmd_LoadText(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 base;

        base = -1;
        switch (gProgress->unk0) {
        case 0:
            base = 0x231;
            break;
        case 1:
            base = 0x263;
            break;
        }
        BtlScript_RequestTextFile(base + BtlScript_GetStory());
    }
    return 1;
}


s32 BtlScriptCmd_LoadFile8(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 base;

        if (gSaveData->flags & 1) {
            base = 0x2C7;
        } else {
            base = 0x295;
        }
        BtlScript_RequestFile8(base + BtlScript_GetStory());
    }
    return 1;
}



s32 BtlScriptCmd_SetWindow(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlScriptCmdWindow * __ptr32 __uptr win;
        u8 r;
        u8 g;
        u8 b;
        s32 a;

        Gsc_FindOption('l');
        if (Gsc_GetInt() == 1) {
            Gsc_FindOption('n');
            win = (BtlScriptCmdWindow * __ptr32 __uptr )BtlScript_GetWindow(Gsc_GetIntOr(0));
            *win = *Font_GetStyle();
            Gsc_FindOption('d');
            win->x = Gsc_GetIntOr(0);
            win->y = Gsc_GetIntOr(0);
            Gsc_FindOption('a');
            win->scaleX = Gsc_GetFloatOr(0x800000p-23f);
            win->scaleY = Gsc_GetFloatOr(0x800000p-23f);
            Gsc_FindOption('s');
            win->unk8 = Gsc_GetFloatOr(0x800000p-23f);
            Gsc_FindOption('c');
            r = Gsc_GetIntOr(0xFF);
            g = Gsc_GetIntOr(0xFF);
            b = Gsc_GetIntOr(0xFF);
            a = Gsc_GetIntOr(0x80);
            win->color = r | (a << 24) | ((b << 16) | (g << 8));
            Gsc_FindOption('p');
            win->unk14 = Gsc_GetIntOr(2);
            win->unk18 = Gsc_GetIntOr(5);
            Gsc_FindOption('w');
            win->unk1C = Gsc_GetIntOr(0);
            Gsc_FindOption('T');
            win->unk24 = Gsc_GetIntOr(2);
            Gsc_FindOption('O');
            win->unk2C = Gsc_GetIntOr(1);
            win->unk2E = Gsc_GetIntOr(2);
            Gsc_FindOption('C');
            r = Gsc_GetIntOr(0xFF);
            g = Gsc_GetIntOr(0xFF);
            b = Gsc_GetIntOr(0xFF);
            a = Gsc_GetIntOr(0x80);
            win->color28 = r | (a << 24) | ((b << 16) | (g << 8));
        }
    }
    return 1;
}


s32 BtlScriptCmd_PlayBgm(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        Bgm_Play(Gsc_GetInt() + 0x10B16);
    }
    return 1;
}


s32 BtlScriptCmd_StopBgm(u32 phase, void *taskWork) {
    s32 ret = 0;

    switch (phase) {
    case 0:
    case 4:
        Bgm_FadeOutStep();
        if (Gsc_FindOption('w') == 0) {
            ret = 1;
        }
        break;
    case 2:
        ret = Bgm_IsStopped() != 0;
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_PlaySe(u32 phase, void *taskWork) {
    if (phase == 0) {
        ({ __auto_type __r2l1 = (Gsc_GetInt()); Snd_PlaySe(4, __r2l1); });
    }
    return 1;
}



s32 BtlScriptCmd_PlayVoice(u32 phase, void *taskWork) {
    s32 * __ptr32 __uptr work = taskWork;
    s32 ret = 0;
    s32 line;

    switch (phase) {
    case 0:
        line = Gsc_GetInt();
        if (Gsc_FindOption('h')) {
            work[0] = Gsc_GetInt();
        }
        ret = Gsc_FindOption('w') == 0;
        work[0] = 0;
        ({ __auto_type __r2l2 = (BtlScript_GetVoiceFile(line)); Voice_PlayDefault(0, __r2l2); });
        break;
    case 2:
        if (Voice_IsStopped(work[0])) {
            ret = 1;
        }
        break;
    case 4:
        if (Gsc_IsCurrentBegun()) {
            Voice_Stop(work[0]);
        }
        ret = 1;
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}




s32 BtlScriptCmd_Talk(u32 phase, void *taskWork) {
    BtlScriptCmdTalk * __ptr32 __uptr work = taskWork;
    s32 who;
    s32 side;
    s32 member;
    s32 line;
    s32 channel;
    s32 ret = 0;

    switch (phase) {
    case 0:
        channel = 0;
        who = Gsc_GetInt();
        member = who & 0xFFF;
        side = (((who) >> 15) & 1);
        line = Gsc_GetInt();
        if (Gsc_FindOption('h')) {
            channel = Gsc_GetInt();
        }
        ret = Gsc_FindOption('w') == 0;
        if (BtlFacade_GetActiveMember(side) == member) {
            BtlScript_SetText(0, line);
        } else {
            BtlScript_SetText(1, line);
        }
        work->channel = channel;
        work->timer = 600;
        work->line = line;
        work->side = side;
        ({ __auto_type __r2l3 = (BtlScript_GetVoiceFile(line)); __auto_type __r2l4 = (channel); Voice_PlayDefault(__r2l4, __r2l3); });
        work->lip = 0;
        work->lipStarted = 0;
        if (BtlFacade_GetActiveMember(side) == member) {
            work->lip = BtlScript_GetFile8Entry(line);
        }
        break;
    case 2:
        if (work->lip != 0 && work->lipStarted == 0 && Adx_GetStat(work->channel + 4) == 3) {
            BtlFacade_SetObjSubState14(work->side, (s32)work->lip);
            work->lipStarted = 1;
        }
        if (Voice_IsStopped(work->channel)) {
            BtlFacade_EndObjSubState3(work->side);
            work->timer -= 10;
            if (work->timer <= 0) {
                ret = 1;
            }
        }
        break;
    case 1:
        BtlScript_ClearText(work->line);
        break;
    case 4:
        if (Gsc_IsCurrentBegun()) {
            Voice_Stop(work->channel);
            BtlFacade_EndObjSubState3(work->side);
        }
        ret = 1;
        break;
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_Wait(u32 phase, void *taskWork) {
    s32 ret = 0;

    switch (phase) {
    case 2:
        if (Gsc_GetCurrentTime() < (s32)(Gsc_GetFloat() * 0x960000p-15f)) {
            break;
        }
    case 4:
        ret = 1;
        break;
    case 0:
    case 1:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_WaitButton(u32 phase, void *taskWork) {
    BtlScriptCmdButton * __ptr32 __uptr work = taskWork;
    s32 ret = 0;

    switch (phase) {
    case 0:
        work->button = Gsc_GetInt();
        work->pressed = 0;
        break;
    case 2:
        if (work->pressed != 0) {
            ret = 1;
        } else if (gPad[0].gamePressed & (1 << work->button)) {
            work->pressed = 1;
        }
        break;
    case 4:
        ret = 1;
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}


s32 BtlScriptCmd_SetStory(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        BtlScript_SetStory(Gsc_GetInt());
    }
    return 1;
}


s32 BtlScriptCmd_Nop3(u32 phase, void *taskWork) {
    return 1;
}



s32 BtlScriptCmd_EndEvent(u32 phase, void *taskWork) {
    BtlScriptEvent * __ptr32 __uptr event = gBtlScript.cur.event;

    if (phase == 0 || phase == 4) {
        if (event == 0 || event->group == 0 || !event->cmd4B1) {
            BtlFacade_StopCharMotion(0);
            BtlFacade_StopCharMotion(1);
            BtlFacade_ClearFixedCamera();
        }
    }
    return 1;
}




s32 BtlScriptCmd_BeginScene(u32 phase, void *taskWork) {
    Vec4 pos0;
    Vec4 pos1;
    Vec4 rot0;
    Vec4 rot1;
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    if (phase == 0 || phase == 4) {
        if (work->cur.event != 0 && work->cur.event->cmd4B1) {
            BtlFacade_BeginInterrupt();
            BtlScene_Reset(2);
            BtlScene_Reset(3);
            BtlStage_GetStartPlace(0, &pos0, &rot0, 0);
            BtlStage_GetStartPlace(1, &pos1, &rot1, 0);
            BtlFacade_SetCharPos(0, &pos0);
            BtlFacade_SetCharRot(0, &rot0);
            BtlFacade_SetCharPos(1, &pos1);
            BtlFacade_SetCharRot(1, &rot1);
            BtlFacade_PlayCharMotion(0, 0, 1, 0x0p0f);
            BtlFacade_PlayCharMotion(1, 0, 1, 0x0p0f);
        }
        if (work->cur.event == 0) {
            BtlStage_GetStartPlace(0, &pos0, &rot0, 0);
            BtlStage_GetStartPlace(1, &pos1, &rot1, 0);
            BtlFacade_SetCharPos(0, &pos0);
            BtlFacade_SetCharRot(0, &rot0);
            BtlFacade_SetCharPos(1, &pos1);
            BtlFacade_SetCharRot(1, &rot1);
            BtlFacade_PlayCharMotion(0, 0, 1, 0x0p0f);
            BtlFacade_PlayCharMotion(1, 0, 1, 0x0p0f);
        }
    }
    return 1;
}



s32 BtlScriptCmd_EndScene(u32 phase, void *taskWork) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    if (phase == 0 || phase == 4) {
        if (work->cur.event != 0 && work->cur.event->cmd4B1) {
            BtlFacade_SetCtrlFF(0);
            BtlFacade_SetCtrlFF(1);
            BtlFacade_ClearCtrl101(0);
            BtlFacade_ClearCtrl101(1);
            BtlFacade_ShakeCamera(0x0p0f);
            BtlFacade_EndInterrupt();
        }
        if (work->cur.event == 0) {
            BtlFacade_SetCtrlFF(0);
            BtlFacade_SetCtrlFF(1);
            BtlFacade_ClearCtrl101(0);
            BtlFacade_ClearCtrl101(1);
            BtlFacade_ShakeCamera(0x0p0f);
        }
    }
    return 1;
}


s32 BtlScriptCmd_Battle(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 what;
        s32 arg;
        s32 side;

        BtlFacade_BeginWait();
        what = Gsc_GetInt();
        arg = Gsc_GetInt();
        side = (((what) >> 15) & 1);
        switch (what & 0xFFF) {
        case 0:
            break;
        case 1:
            BtlFacade_CallSeqExtra();
            break;
        case 2:
            BtlFacade_CallSeqExtra2();
            break;
        case 3:
            BtlFacade_RequestStageChange();
            break;
        case 4:
            BtlFacade_ForceBoth110();
            break;
        case 5:
        case 6:
        case 7:
            BtlFacade_ForceBoth111();
            break;
        case 8:
            BtlFacade_ForceActions(2, 2);
            break;
        case 9:
            BtlFacade_ForceActions(2, 3);
            break;
        case 10:
            BtlFacade_ForceActions(3, 2);
            break;
        case 11:
            BtlFacade_ForceActions(3, 3);
            break;
        case 12:
            BtlFacade_ForceActions(4, 4);
            break;
        case 13:
        case 14:
        case 15:
            break;
        case 16:
            BtlFacade_ChangeMember(side, 0);
            break;
        case 17:
            BtlFacade_ChangeMember(side, 1);
            break;
        case 18:
            BtlFacade_ChangeMember(side, 2);
            break;
        case 19:
            BtlFacade_ChangeMember(side, 3);
            break;
        case 20:
            BtlFacade_ChangeMember(side, 4);
            break;
        case 21:
        case 22:
            BtlFacade_Transform(side, arg);
            break;
        case 23:
            BtlFacade_Fuse(side, arg);
            break;
        case 24:
            BtlFacade_SetMaxPower(side, 1);
            break;
        case 25:
            BtlFacade_ForceAction01(side, 0);
            break;
        case 26:
            BtlFacade_ForceAction01(side, 1);
            break;
        case 27:
            BtlFacade_ForceAction23(side, 0);
            break;
        case 28:
            BtlFacade_ForceAction23(side, 1);
            break;
        case 29:
            BtlFacade_ForceAction4(side);
            break;
        }
        BtlFacade_ResetSubClock();
    }
    return 1;
}



s32 BtlScriptCmd_SetResult(u32 phase, void *taskWork) {
    s32 * __ptr32 __uptr work = taskWork;
    s32 ret = 0;
    s32 result;

    switch (phase) {
    case 0:
    case 4:
        work[0] = 0;
        result = Gsc_GetInt();
        if (result >= 0) {
            BtlFacade_SetResult(result);
        } else {
            ret = 1;
        }
        break;
    case 2:
        if (BtlFacade_IsNotFinished()) {
            ret = work[0] > 0;
            work[0]++;
        }
        break;
    case 1:
    case 3:
        break;
    }
    return ret;
}



s32 BtlScriptCmd_SetTriggers(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 i;
        s32 trigger;

        BtlScript_ResetView();
        i = 0;
        while (({ __auto_type __r2l5 = (i++); __auto_type __r2l6 = ('a'); Gsc_FindOptionN(__r2l6, __r2l5); })) {
            trigger = Gsc_GetInt();
            ({ __auto_type __r2l7 = (Gsc_GetInt()); __auto_type __r2l8 = (trigger); BtlScript_AddEvent(__r2l8, __r2l7); });
        }
        i = 0;
        while (({ __auto_type __r2l9 = (i++); __auto_type __r2l10 = ('v'); Gsc_FindOptionN(__r2l10, __r2l9); })) {
            trigger = Gsc_GetInt();
            ({ __auto_type __r2l11 = (Gsc_GetInt()); __auto_type __r2l12 = (trigger); BtlScript_AddLine(__r2l12, __r2l11, 1); });
        }
    }
    return 1;
}



s32 BtlScriptCmd_SetRule(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 stage = Gsc_GetInt();
        s32 bgm = Gsc_GetInt();
        s32 timeLimit = Gsc_GetInt();
        s32 announcer = Gsc_GetInt();
        s32 unk10 = Gsc_GetInt();

        Battle_ClearWork();
        BattleSetup_SetRule(0, 1, bgm, timeLimit, announcer, stage, unk10);
    }
    return 1;
}


s32 BtlScriptCmd_SetSide(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 side = Gsc_GetInt();
        s32 count = Gsc_GetInt();

        BattleSetup_SetSide(side, side != 0 ? 2 : 0, 0, count, 0, 0, 0, 0);
    }
    return 1;
}




s32 BtlScriptCmd_SetMember(u32 phase, void *taskWork) {
    BtlScriptCmdItems items;
    BtlScriptCmdWork * __ptr32 __uptr work = (BtlScriptCmdWork * __ptr32 __uptr )&gBtlScript;

    if (phase == 0 || phase == 4) {
        s32 who = Gsc_GetInt();
        s32 member = who & 0xFFF;
        s32 side = (((who) >> 15) & 1);
        s32 chara = Gsc_GetInt();
        s32 costume = Gsc_GetInt();
        s32 variant = Gsc_GetInt();
        s32 cpuLevel = Gsc_GetInt();
        s32 item7 = Gsc_GetInt();
        s32 health = Gsc_GetInt();

        items.id[0] = Gsc_GetInt();
        items.id[1] = Gsc_GetInt();
        items.id[2] = Gsc_GetInt();
        items.id[3] = Gsc_GetInt();
        items.id[4] = Gsc_GetInt();
        items.id[5] = Gsc_GetInt();
        items.id[6] = Gsc_GetInt();
        items.id[7] = item7;
        if (chara >= 0) {
            switch (gProgress->difficulty) {
            case 1:
                cpuLevel += 6;
                break;
            case 2:
                cpuLevel += 9;
                break;
            }
            BattleSetup_SetMemberByItemIds(side, member, chara, costume, variant, cpuLevel, health, (u32 * __ptr32 __uptr )&items);
            work->items[side][member] = items;
        }
    }
    return 1;
}



s32 BtlScriptCmd_SetStatus0(u32 phase, void *taskWork) {
    BtlScriptCmdWork * __ptr32 __uptr work = (BtlScriptCmdWork * __ptr32 __uptr )&gBtlScript;

    if (phase == 0 || phase == 4) {
        s32 member = BtlFacade_GetActiveMember(0);
        s32 value;
        BtlScriptCmdItems * __ptr32 __uptr items;

        if (Gsc_FindOption('C')) {
            member = Gsc_GetInt();
        }
        if (Gsc_FindOption('h')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseHp(0, member, value);
            } else {
                BtlFacade_LowerHp(0, member, -value);
            }
        }
        if (Gsc_FindOption('H')) {
            ({ __auto_type __r2l13 = (Gsc_GetInt()); __auto_type __r2l14 = (member); BtlFacade_AddHp(0, __r2l14, __r2l13); });
        }
        if (Gsc_FindOption('f')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseGaugeC(0, member, value);
            } else {
                BtlFacade_LowerGaugeC(0, member, -value);
            }
        }
        if (Gsc_FindOption('F')) {
            ({ __auto_type __r2l15 = (Gsc_GetInt()); __auto_type __r2l16 = (member); BtlFacade_AddGaugeC(0, __r2l16, __r2l15); });
        }
        if (Gsc_FindOption('b')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseGauge14(0, member, value);
            } else {
                BtlFacade_LowerGauge14(0, member, -value);
            }
        }
        if (Gsc_FindOption('B')) {
            ({ __auto_type __r2l17 = (Gsc_GetInt()); __auto_type __r2l18 = (member); BtlFacade_AddGaugeC(0, __r2l18, __r2l17); });
        }
        items = &work->items[0][member];
        if (Gsc_FindOption('0')) {
            items->id[0] = Gsc_GetInt();
        }
        if (Gsc_FindOption('1')) {
            items->id[1] = Gsc_GetInt();
        }
        if (Gsc_FindOption('2')) {
            items->id[2] = Gsc_GetInt();
        }
        if (Gsc_FindOption('3')) {
            items->id[3] = Gsc_GetInt();
        }
        if (Gsc_FindOption('4')) {
            items->id[4] = Gsc_GetInt();
        }
        if (Gsc_FindOption('5')) {
            items->id[5] = Gsc_GetInt();
        }
        if (Gsc_FindOption('6')) {
            items->id[6] = Gsc_GetInt();
        }
        BtlFacade_SetMemberItems(0, member, (BtlFacadeItem * __ptr32 __uptr )items);
    }
    return 1;
}



s32 BtlScriptCmd_SetStatus1(u32 phase, void *taskWork) {
    s32 side = 1;
    BtlScriptCmdWork * __ptr32 __uptr work = (BtlScriptCmdWork * __ptr32 __uptr )&gBtlScript;

    if (phase == 0 || phase == 4) {
        s32 member = BtlFacade_GetActiveMember(side);
        s32 value;
        BtlScriptCmdItems * __ptr32 __uptr items;

        if (Gsc_FindOption('C')) {
            member = Gsc_GetInt();
        }
        if (Gsc_FindOption('l')) {
            value = Gsc_GetInt();
            switch (gProgress->difficulty) {
            case 1:
                value += 6;
                break;
            case 2:
                value += 9;
                break;
            }
            BtlFacade_SetCpuParam8Ex(value, 0);
        }
        if (Gsc_FindOption('h')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseHp(side, member, value);
            } else {
                BtlFacade_LowerHp(side, member, -value);
            }
        }
        if (Gsc_FindOption('H')) {
            ({ __auto_type __r2l19 = (Gsc_GetInt()); __auto_type __r2l20 = (member); __auto_type __r2l21 = (side); BtlFacade_AddHp(__r2l21, __r2l20, __r2l19); });
        }
        if (Gsc_FindOption('f')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseGaugeC(side, member, value);
            } else {
                BtlFacade_LowerGaugeC(side, member, -value);
            }
        }
        if (Gsc_FindOption('F')) {
            ({ __auto_type __r2l22 = (Gsc_GetInt()); __auto_type __r2l23 = (member); __auto_type __r2l24 = (side); BtlFacade_AddGaugeC(__r2l24, __r2l23, __r2l22); });
        }
        if (Gsc_FindOption('b')) {
            value = Gsc_GetInt();
            if (value > 0) {
                BtlFacade_RaiseGauge14(side, member, value);
            } else {
                BtlFacade_LowerGauge14(side, member, -value);
            }
        }
        if (Gsc_FindOption('B')) {
            ({ __auto_type __r2l25 = (Gsc_GetInt()); __auto_type __r2l26 = (member); __auto_type __r2l27 = (side); BtlFacade_AddGaugeC(__r2l27, __r2l26, __r2l25); });
        }
        items = &work->items[side][member];
        if (Gsc_FindOption('0')) {
            items->id[0] = Gsc_GetInt();
        }
        if (Gsc_FindOption('1')) {
            items->id[1] = Gsc_GetInt();
        }
        if (Gsc_FindOption('2')) {
            items->id[2] = Gsc_GetInt();
        }
        if (Gsc_FindOption('3')) {
            items->id[3] = Gsc_GetInt();
        }
        if (Gsc_FindOption('4')) {
            items->id[4] = Gsc_GetInt();
        }
        if (Gsc_FindOption('5')) {
            items->id[5] = Gsc_GetInt();
        }
        if (Gsc_FindOption('6')) {
            items->id[6] = Gsc_GetInt();
        }
        if (Gsc_FindOption('a')) {
            items->id[7] = Gsc_GetInt();
        }
        BtlFacade_SetMemberItems(side, member, (BtlFacadeItem * __ptr32 __uptr )items);
    }
    return 1;
}


s32 BtlScriptCmd_SetSpeakers(u32 phase, void *taskWork) {
    if (phase == 0 || phase == 4) {
        s32 i;
        s32 line;

        i = 0;
        while (({ __auto_type __r2l28 = (i++); __auto_type __r2l29 = ('v'); Gsc_FindOptionN(__r2l29, __r2l28); })) {
            line = Gsc_GetInt();
            ({ __auto_type __r2l30 = (Gsc_GetInt()); __auto_type __r2l31 = (line); BtlScript_SetSpeaker(__r2l31, __r2l30); });
        }
    }
    return 1;
}


s32 BtlScriptCmd_SetRewards(u32 phase, void *taskWork) {
    BtlScriptCmdReward * __ptr32 __uptr reward = &gProgress->reward;

    if (phase == 0 || phase == 4) {
        reward->unk0[0] = Gsc_GetInt();
        reward->unk0[1] = Gsc_GetInt();
        reward->unk0[2] = Gsc_GetInt();
        reward->unkC[0] = Gsc_GetInt();
        reward->unkC[1] = Gsc_GetInt();
        reward->unkC[2] = Gsc_GetInt();
        reward->unk24[0] = Gsc_GetInt();
        reward->unk24[1] = Gsc_GetInt();
        reward->unk24[2] = Gsc_GetInt();
        reward->unk18[0] = Gsc_GetInt();
        reward->unk18[1] = Gsc_GetInt();
        reward->unk18[2] = Gsc_GetInt();
        reward->unk30[0] = Gsc_GetInt();
        reward->unk30[1] = Gsc_GetInt();
        reward->unk30[2] = Gsc_GetInt();
    }
    return 1;
}
