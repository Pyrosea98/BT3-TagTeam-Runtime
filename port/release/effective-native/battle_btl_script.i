# 1 "/src/src/battle/btl_script.c"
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
# 1 "/src/src/battle/btl_script.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_script.c" 2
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
# 3 "/src/src/battle/btl_script.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2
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
# 6 "include/battle/btl_seq.h" 2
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
# 7 "include/battle/btl_seq.h" 2
# 44 "include/battle/btl_seq.h"
enum {
    BTL_SEQ_STAGE_INTRO = 0,
    BTL_SEQ_INTRO_TALK = 1,
    BTL_SEQ_READY = 2,
    BTL_SEQ_FIGHT = 3,
    BTL_SEQ_FINISH = 4,
    BTL_SEQ_WIN_TALK = 5,
    BTL_SEQ_END = 6,
    BTL_SEQ_STATE_COUNT = 7,
    BTL_SEQ_EXIT = 99
};


typedef s32 (* __ptr32 __uptr BtlSeqFunc)(void *ctx);

typedef s32 (* __ptr32 __uptr BtlSeqPollFunc)(void);


typedef struct BtlSeqState {
               BtlSeqFunc enter;
               BtlSeqFunc preUpdate;
               BtlSeqFunc update;
               BtlSeqFunc exit;
               BtlSeqFunc extra;
               BtlSeqPollFunc poll;
} BtlSeqState;


typedef Ramp BtlSeqTimer;


typedef struct BtlSeqWaitCtx {
               BtlSeqPollFunc poll;
               s32 step;
               BtlSeqTimer timer;
} BtlSeqWaitCtx;


typedef struct BtlSeqTalkCtx {
               BtlSeqPollFunc poll;
               s32 step;
               s32 side[2];
               s32 line[2];
               s32 chara[2];
               BtlSeqTimer timer;
               s32 skip;
} BtlSeqTalkCtx;

typedef struct BtlSeq {
                s32 state;
                union {
        BtlSeqPollFunc poll;
        BtlSeqWaitCtx wait;
        BtlSeqTalkCtx talk;
        u8 raw[0x100];
    } ctx;
                BtlSeqState * __ptr32 __uptr table;
                BtlClock clock;
                BtlClock subClock;
                s32 endCheckOff;
} BtlSeq;

extern BtlSeq * __ptr32 __uptr gBtlSeq;
extern BtlSeqState gBtlSeqTblDefault[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode1[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode5to7[BTL_SEQ_STATE_COUNT];

s32 BtlSeq_FirstState(BtlSeqState *table);
s32 BtlSeq_Call(BtlSeqFunc func, s32 state);
s32 BtlSeq_Reset(void);
s32 BtlSeq_Init(void);
void BtlSeq_Term(void);
s32 BtlSeq_PreUpdate(void);
s32 BtlSeq_Update(void);
BtlClock *BtlSeq_GetClock(void);
BtlClock *BtlSeq_GetSubClock(void);
s32 BtlSeq_GetState(void);
s32 BtlSeq_IsFighting(void);
s32 BtlSeq_IsFinish(void);
s32 BtlSeq_CallExtra(void);
void BtlSeq_SetEndCheckOff(s32 off);
s32 BtlSeq_GetEndCheckOff(void);
void BtlClock_Clear(BtlClock *clock);
s32 BtlClock_Tick(BtlClock *clock);
void BtlSeq_ResetClocks(void);
s32 BtlSeq_TickClocks(void);
void BtlSeq_ResetSubClock(void);
s32 BtlSeq_GetTimeLeft(void);
void BtlSeq_StopTalk(void);
s32 BtlSeq_CheckBattleEnd(void);







typedef struct BtlTextList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlTextList;


typedef struct BtlTextWork {
               u8 unk0[0xC];
               s32 side;
               s32 unk10;
               s32 unk14;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlTextList list[2];
} BtlTextWork;

void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part);
void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit);
s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1);
void BtlText_CountEntries(void);
u16 *BtlText_FindEntry(s32 n);
void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);
# 4 "/src/src/battle/btl_script.c" 2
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
# 5 "/src/src/battle/btl_script.c" 2


# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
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
# 8 "/src/src/battle/btl_script.c" 2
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
# 9 "/src/src/battle/btl_script.c" 2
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
# 10 "/src/src/battle/btl_script.c" 2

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
# 12 "/src/src/battle/btl_script.c" 2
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
# 13 "/src/src/battle/btl_script.c" 2
# 34 "/src/src/battle/btl_script.c"
extern void *memset(void *dst, s32 c, u32 n);


extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *in, f32 scale);

extern s32 Font_GetCmdCount(void);
extern void Font_PushStyle(void);
extern void Font_SetStyle(void *window);
extern s32 Font_GetHeight(void *text);
extern void Font_PrintAt(s32 x, s32 y, void *text);
extern void Font_PopStyle(void);
extern void Font_Flush(s32 state);

extern s32 BtlCtrl_IsActiveDead(s32 side);
extern void HudPrompt_ShowCue(void);
extern void HudPrompt_HideCue(void);
extern void HudPrompt_SetCueDim(s32 arg);
extern s32 BtlCtrl_GetActiveMember(s32 side);

extern List gGscTaskList;

extern BtlScriptWork gBtlScript;


void BtlScript_InitWork(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    s32 i;

    memset(work, 0, sizeof(BtlScriptWork));
    work->story = -1;
    work->textId = -1;
    work->textWindow = 0;
    for (i = 0; i < 300; i++) {
        work->talk.speakers[i].side = 0;
        work->talk.speakers[i].member = 0x7FFF;
    }
}


void BtlScript_Init(void) {
    BtlScript_InitWork();
}


void BtlScript_Nop(void) {
}


void BtlScript_ScanEvents(s32 script) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    GscFile * __ptr32 __uptr file = Gsc_FindFile(script);
    GscChunk * __ptr32 __uptr action;
    u32 * __ptr32 __uptr values;
    u32 * __ptr32 __uptr cmd;
    BtlScriptEvent * __ptr32 __uptr ev;
    s32 id;
    s32 group;
    s32 value;

    action = (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->code + file->code->headSize);
    values = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->data + file->data->headSize);
    while (((((action->tag) & 0xFF000000) >> 24) | (((action->tag) & 0xFF0000) >> 8) | (((action->tag) & 0xFF00) << 8) | (((action->tag) & 0xFF) << 24)) == 0x47534143) {
        id = action->arg;
        cmd = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )action + action->headSize);
        if (id >= 10000) {
            ev = &work->events[id - 10000];
            ev->present = 1;
            group = 4;
            if (id < 10051) {
                group = 3;
                if (id < 10050) {
                    if (id < 10040) {
                        group = id >= 10030;
                    } else {
                        group = 2;
                    }
                }
            }
            ev->group = group;
            ev->cmd4B1 = 0;
            ev->kind = 0;
            while ((*cmd & 0xF) != 0) {
                if ((*cmd & 0xF) == 1) {
                    switch (((u16 * __ptr32 __uptr )cmd)[1]) {
                    case 0x4B1:
                        ev->cmd4B1 = 1;
                        break;
                    case 8:
                        value = values[cmd[1] >> 8];
                        ev->side = (value >> 15) & 1;
                        switch (value & 0xFFF) {
                        case 0x10:
                            ev->kind = 1;
                            break;
                        case 0x11:
                            ev->kind = 1;
                            break;
                        case 0x12:
                            ev->kind = 1;
                            break;
                        case 0x13:
                            ev->kind = 1;
                            break;
                        case 0x14:
                            ev->kind = 1;
                            break;
                        case 0x15:
                        case 0x16:
                        case 0x17:
                            ev->kind = 2;
                            break;
                        }
                        break;
                    }
                }
                cmd = Gsc_NextCommand(cmd);
            }
        }
        action = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((action) + 1) + (action)->headSize + (action)->dataSize));
    }
}


void BtlScript_Restart(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    work->cur.action = 0;
    work->cur.event = 0;
    BtlScript_ResetView();
}


void BtlScript_Update(void) {
    if (BtlSeq_GetState() == 3 || BtlSeq_GetState() == 5) {
        BtlScript_UpdateEvents();
    }
}


void BtlScript_UpdateView(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptCam * __ptr32 __uptr cam = &work->cam;
    BtlScriptCamKey * __ptr32 __uptr key;
    BtlScriptCamKey * __ptr32 __uptr next;
    Vec4 pos;
    Vec4 rot;
    s32 total;
    f32 t;
    s32 state;
    BtlScriptWindow * __ptr32 __uptr window;
    void * __ptr32 __uptr text;

    if (work->shakeTime != 0x0p0f) {
        BtlFacade_ShakeCamera(work->shakeTime);
    }
    if (cam->active) {
        key = &cam->key[cam->index];
        next = &cam->key[cam->index + 1];
        if (cam->index < 8 && (next->flags & 1)) {
            total = next->time * 0x960000p-15f;
            cam->time += 10;
            t = (f32)cam->time / (f32)total;
            if (t > 0x800000p-23f) {
                t = 0x800000p-23f;
            }
            Vec4_Sub(&pos, &key[1].pos, &key->pos);
            Vec4_Sub(&rot, &key[1].rot, &key->rot);
            Vec4_Scale(&pos, &pos, t);
            Vec4_Scale(&rot, &rot, t);
            Vec4_Add(&pos, &pos, &key->pos);
            Vec4_Add(&rot, &rot, &key->rot);
            BtlFacade_SetFixedCamera(&pos, &rot);
            if (total < cam->time) {
                cam->time = 0;
                cam->index++;
            }
        } else {
            cam->active = 0;
            cam->time = 0;
            cam->index = 0;
        }
    }
    if (work->textId >= 0) {
        state = Font_GetCmdCount();
        window = BtlScript_GetWindow(work->textWindow);
        Font_PushStyle();
        Font_SetStyle(window);
        text = BtlScript_GetText(work->textId);
        ({ __auto_type __r2l1 = (text); __auto_type __r2l2 = (window->unk4C - Font_GetHeight(text)); __auto_type __r2l3 = (window->unk48); Font_PrintAt(__r2l3, __r2l2, __r2l1); });
        Font_PopStyle();
        Font_Flush(state);
    }
}


void BtlScript_Free(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    if (work->textFile != 0) {
        Heap_Free(work->textFile);
    }
    if (work->file8 != 0) {
        Heap_Free(work->file8);
    }
    BtlScript_InitWork();
}




s32 BtlScript_IsEventRunning(void) {
    GscTask * __ptr32 __uptr task;
    s32 found = 0;

    for (task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList); task != 0; task = (GscTask * __ptr32 __uptr )List_GetNext(&task->link)) {
        if ((((task->action) < 10000) ? 0 : ((task->action) < 10052))) {
            found = 1;
            break;
        }
    }
    return found;
}


void BtlScript_AbortEvents(void) {
    GscTask * __ptr32 __uptr task;

    for (task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList); task != 0; task = (GscTask * __ptr32 __uptr )List_GetNext(&task->link)) {
        if ((((task->action) < 10000) ? 0 : ((task->action) < 10052))) {
            Gsc_AbortTask(task->id);
        }
    }
}


void BtlScript_SetStory(s32 story) {
    gBtlScript.story = story;
}


s32 BtlScript_GetStory(void) {
    return gBtlScript.story;
}


void BtlScript_RequestTextFile(s32 id) {
    gBtlScript.textFile = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, 0, 0);
}


void *BtlScript_GetText(s32 n) {
    u32 * __ptr32 __uptr file = gBtlScript.textFile;

    return (u8 * __ptr32 __uptr )file + (file[n + 1] / 4) * 4;
}


void BtlScript_RequestFile8(s32 id) {
    gBtlScript.file8 = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, 0, 0);
}


void *BtlScript_GetFile8Entry(s32 n) {
    u32 * __ptr32 __uptr file = gBtlScript.file8;

    return (u8 * __ptr32 __uptr )file + (file[n + 1] / 4) * 4;
}


BtlScriptWindow *BtlScript_GetWindow(s32 n) {
    return &gBtlScript.talk.windows[n];
}


void BtlScript_SetText(s32 window, s32 text) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    work->textWindow = window;
    work->textId = text;
}


void BtlScript_ClearText(s32 text) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    if (work->textId == text) {
        work->textId = -1;
    }
}


void BtlScript_SetSpeaker(s32 n, s32 who) {
    BtlScriptSpeaker * __ptr32 __uptr speaker = &gBtlScript.talk.speakers[n];
    s32 side = (who >> 15) & 1;

    speaker->side = side;
    speaker->member = who & 0xFFF;
}


BtlScriptSpeaker *BtlScript_GetSpeaker(s32 n) {
    return &gBtlScript.talk.speakers[n];
}


BtlScriptEvent *BtlScript_GetCurrentEvent(void) {
    return gBtlScript.cur.event;
}


void BtlScript_ResetView(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    work->talk.requestCount = 0;
    work->pending = 0;
    work->textWindow = 0;
    work->shakeTime = 0x0p0f;
    work->cam.active = 0;
    work->textId = -1;
    BtlScript_StopVoices();
}



s32 BtlScript_IsTriggered(s32 trigger, s32 range) {
    s32 side = (trigger >> 15) & 1;
    s32 result = 0;
    s32 ev = trigger & 0xFFF;

    if (trigger == 0xFFFF) {
        if (BtlFacade_IsWaitOff()) {
            result = 1;
        }
    } else {
        if (!range) {
            goto single;
        }
        switch (ev) {
        case 0x16:
            result = BtlEvent_IsNew(side, 0x16);
        case 0x17:
            result |= BtlEvent_IsNew(side, 0x17);
        case 0x18:
            result |= BtlEvent_IsNew(side, 0x18);
        case 0x19:
            result |= BtlEvent_IsNew(side, 0x19);
        case 0x1A:
            result |= BtlEvent_IsNew(side, 0x1A);
        case 0x1B:
            result |= BtlEvent_IsNew(side, 0x1B);
        case 0x1C:
            result |= BtlEvent_IsNew(side, 0x1C);
            break;
        default:
        single:
            result = BtlEvent_IsNew(side, ev);
            break;
        }
    }
    return result;
}


s32 BtlScript_GetVoiceFile(s32 line) {
    s32 base = 0xD48;

    if (gSaveData->flags & 1) {
        base = 0x47E0;
    }
    return base + BtlScript_GetStory() * 300 + line;
}


void BtlScript_AddLine(s32 trigger, s32 line, s32 once) {
    BtlScriptTalk * __ptr32 __uptr talk = &gBtlScript.talk;
    BtlScriptRequest * __ptr32 __uptr req = &talk->requests[talk->requestCount];
    s32 on = 1;

    req->trigger = trigger;
    req->kind = on;
    req->u.line.enabled = on;
    req->u.line.id = line;
    req->u.line.once = once;
    talk->requestCount++;
}


void BtlScript_AddEvent(s32 trigger, s32 action) {
    BtlScriptTalk * __ptr32 __uptr talk = &gBtlScript.talk;
    BtlScriptRequest * __ptr32 __uptr req = &talk->requests[talk->requestCount];

    BtlScriptWork * __ptr32 __uptr work = (BtlScriptWork * __ptr32 __uptr )((u8 * __ptr32 __uptr )talk - 0x354);

    req->kind = 2;
    req->trigger = trigger;
    req->u.start.action = action;
    req->u.start.event = &work->events[action - 10000];
    talk->requestCount++;
}


s32 BtlScript_IsLineVoiceStopped(BtlScriptLine *line) {
    s32 side;
    s32 window;

    ({ __auto_type __r2l4 = (BtlScript_GetSpeaker(line->id)); __auto_type __r2l5 = (&window); __auto_type __r2l6 = (&side); BtlScript_GetSpeakerSlot(__r2l6, __r2l5, __r2l4); });
    return Voice_IsStopped(side) != 0;
}


void BtlScript_PlayLine(BtlScriptLine *line) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptSpeaker * __ptr32 __uptr speaker;
    s32 file;
    s32 side;
    s32 window;

    speaker = BtlScript_GetSpeaker(line->id);
    file = BtlScript_GetVoiceFile(line->id);
    BtlScript_GetSpeakerSlot(&side, &window, speaker);
    if (work->voice[side * 2 + window] == 0) {
        Voice_PlayDefault(side, file);
        work->voice[side * 2 + window] = line;
        BtlScript_SetText(window, line->id);
    }
}



void BtlScript_GetSpeakerSlot(s32 *side, s32 *window, BtlScriptSpeaker *speaker) {
    *side = speaker->side;
    if (speaker->member != 0x7FFF && BtlCtrl_GetActiveMember(speaker->side) == speaker->member) {
        *window = 0;
    } else {
        *window = 1;
    }
}


s32 BtlScript_IsLinePlaying(BtlScriptLine *line) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    s32 result = 0;

    if (work->voice[0] != 0 || work->voice[1] != 0 || work->voice[2] != 0 || work->voice[3] != 0) {
        result = 1;
    }
    return result;
}



void BtlScript_StartWaitEvents(void) {
    s32 i = 0;
    BattleEvents * __ptr32 __uptr ev = Battle_GetEventWork();
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptTalk * __ptr32 __uptr talk = &work->talk;
    BtlScriptRequest * __ptr32 __uptr req;
    BtlScriptStart * __ptr32 __uptr cur;

    for (req = talk->requests; i < talk->requestCount; i++, req++) {
        if (req->kind == 2 && req->trigger == 0xFFFF) {
            cur = &work->cur;
            *cur = req->u.start;
            Gsc_KillTask(ev->unk4);
            BtlScript_ResetView();
            ev->unk4 = Gsc_StartAction(ev->script, cur->action);
        }
    }
}


void BtlScript_UpdateEvents(void) {
    BtlScript_UpdateLines();
    BtlScript_UpdateRequests();
    BtlScript_StartPending();
    BtlScript_UpdateHud();
}


void BtlScript_UpdateLines(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptLine * __ptr32 __uptr line;
    s32 i;




    for (i = 0; i < 4; i = -~i) {
        line = work->voice[i];
        if (line != 0 && BtlScript_IsLineVoiceStopped(line)) {
            line->timer += 10;
            if (line->timer > 600) {
                BtlScript_ClearText(line->id);
                line->timer = 0;
                if (line->once) {
                    line->enabled = 0;
                }
                work->voice[i] = 0;
            }
        }
    }
}


void BtlScript_UpdateRequests(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptTalk * __ptr32 __uptr talk = &work->talk;
    BtlScriptRequest * __ptr32 __uptr req;
    BtlScriptLine * __ptr32 __uptr line;
    BtlScriptStart * __ptr32 __uptr start;
    s32 i;
    s32 kind;

    for (i = 0, req = talk->requests; i < talk->requestCount; i++, req++) {
        kind = req->kind;
        switch (kind) {
        case 1:
            line = &req->u.line;
            if (line->enabled) {
                if (!BtlScript_IsLinePlaying(line) && BtlScript_IsTriggered(req->trigger, 0)) {
                    BtlScript_PlayLine(line);
                }
            }
            break;
        case 2:
            start = &req->u.start;
            if (BtlScript_IsTriggered(req->trigger, 1)) {
                if (work->pending == 0) {
                    work->pending = req;
                } else {
                    if (start->event->group == 1 || start->event->group == 2 || start->event->group == 3 ||
                        start->event->group == 4) {
                        work->pending = req;
                    }
                    switch (req->trigger & 0xFFF) {
                    case 0x48:
                        work->pending = req;
                        break;
                    case 0x4A:
                        work->pending = req;
                        break;
                    }
                }
            }
            break;
        }
    }
}







void BtlScript_StartPending(void) {
    s32 ok = 0;
    BattleEvents * __ptr32 __uptr ev = Battle_GetEventWork();
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;
    BtlScriptEvent * __ptr32 __uptr info;
    BtlScriptStart * __ptr32 __uptr cur;
    s32 ready;

    if (work->pending != 0) {
        info = work->pending->u.start.event;
        if (info->cmd4B1) {
            if (work->pending->trigger == 0xFFFF || (work->pending->trigger & 0xFFF) == 0x22 ||
                (work->pending->trigger & 0xFFF) == 0x49) {
                ok = 1;
            } else {
                ready = BtlFacade_AreBothInterruptible();
            check:
                if (ready) {
                    if (BtlCtrl_IsActiveDead(0)) {
                        ok = 1;
                    } else if (BtlCtrl_IsActiveDead(1)) {
                        ok = 1;
                    } else if (info->side) {
                        ok = 1;
                    } else if (BtlEvent_IsNew(0, 0x50)) {
                        ok = 1;
                    }
                }
            }
        } else if (info->kind) {
            ready = BtlFacade_CanCharAct(info->side);
            goto check;
        } else {
            if (BtlCtrl_IsActiveDead(0) || BtlCtrl_IsActiveDead(1)) {
                if (BtlFacade_AreBothInterruptible()) {
                    ok = 1;
                }
            } else {
                ok = 1;
            }
        }
        cur = &work->cur;
        if (ok) {
            *cur = work->pending->u.start;
            Gsc_KillTask(ev->unk4);
            BtlScript_ResetView();
            ev->unk4 = Gsc_StartAction(ev->script, cur->action);
        }
    }
}



void BtlScript_UpdateHud(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;


    {
        extern s32 Port_StoryEventCue(s32 pressed);
        extern int Port_StoryActive(void);
        if(Port_StoryActive()){extern s32 Port_StoryR3Pressed(void);Port_StoryEventCue(Port_StoryR3Pressed());HudPrompt_HideCue();return;}
        if (Port_StoryEventCue(BtlEvent_IsNew(0, 0x50))) {
            HudPrompt_ShowCue();
            HudPrompt_SetCueDim(BtlFacade_CanCharAct(0));
            return;
        }
    }

    if (work->pending != 0) {
        if (!BtlCtrl_IsActiveDead(0) && !BtlCtrl_IsActiveDead(1)) {
            if (!work->pending->u.start.event->side) {
                HudPrompt_ShowCue();
                HudPrompt_SetCueDim(BtlFacade_CanCharAct(0));
                return;
            }
        }
    }
    HudPrompt_HideCue();
}


s32 BtlScript_IsSlotBusy(s32 side, s32 window) {
    return gBtlScript.voice[side * 2 + window] != 0;
}


void BtlScript_StopVoice(s32 side) {
    gBtlScript.voice[side * 2] = 0;
    Voice_Stop(side);
}


void BtlScript_StopVoices(void) {
    BtlScriptWork * __ptr32 __uptr work = &gBtlScript;

    work->voice[0] = 0;
    work->voice[1] = 0;
    work->voice[2] = 0;
    work->voice[3] = 0;
    Voice_Stop(0);
    Voice_Stop(1);
    StreamSe_Stop(0);
    StreamSe_Stop(1);
}


s32 BtlScript_IsTextShown(void) {
    return gBtlScript.textId >= 0;
}
