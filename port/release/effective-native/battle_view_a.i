# 1 "/src/src/battle/view_a.c"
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
# 1 "/src/src/battle/view_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/view_a.c" 2
# 1 "include/battle/view_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/view_a.h" 2
# 1 "include/sys/job.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/job.h" 2
# 1 "include/sys/queue.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/queue.h" 2


typedef struct QueueNode {
               struct QueueNode * __ptr32 __uptr next;
               void * __ptr32 __uptr value;
} QueueNode;


typedef struct Queue {
               s32 capacity;
               QueueNode * __ptr32 __uptr nodes;
               QueueNode * __ptr32 __uptr freeList;
               QueueNode * __ptr32 __uptr head;
               s32 used;
} Queue;

QueueNode *Queue_AllocNode(Queue *queue);
QueueNode *Queue_GetTail(Queue *queue);
void Queue_Init(Queue *queue, s32 capacity);
void Queue_Destroy(Queue *queue);
void Queue_Clear(Queue *queue);
void *Queue_Push(Queue *queue, void *value);
void *Queue_Peek(Queue *queue);
void *Queue_Pop(Queue *queue);
s32 Queue_Count(Queue *queue);
# 6 "include/sys/job.h" 2




typedef struct Job {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct Job *job);
} Job;

extern Queue * __ptr32 __uptr gJobQueue;

void Job_Clear(void);
void Job_Init(void);
void Job_Destroy(void);
s32 Job_Run(void);
s32 Job_Push(Job *job);
s32 Job_GetCount(void);
# 6 "include/battle/view_a.h" 2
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
# 7 "include/battle/view_a.h" 2
# 26 "include/battle/view_a.h"
typedef struct Flash {
               s32 unk0[3];
               s32 flags;
               s32 unk10[7];
} Flash;


typedef struct FlashRef {
               s32 id;
               s32 unk4;
} FlashRef;


typedef struct FlashUv {
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
               s32 unk10;
} FlashUv;






typedef struct FlashTexRes {
               s32 unk0[4];
               u8 * __ptr32 __uptr tex;
} FlashTexRes;
# 69 "include/battle/view_a.h"
typedef struct TextBox {
               s32 flags;
               void * __ptr32 __uptr text;
               s32 unk8;
               s32 unkC;
               s32 unk10;
               u8 unk14[0x1C];
               u8 color[4];
               u8 color2[4];
               s32 rect[4];
               u8 unk48[8];
               s32 unk50;
               u8 unk54[0x2C];
               s32 unk80;
               u8 unk84[8];
} TextBox;

void TextBox_Init(TextBox *box, void *text, u32 preset);
void TextBox_SetUnk50(TextBox *box, s32 value);
void TextBox_SetUnk80(TextBox *box, s32 value);
void TextBox_SetUnkC(TextBox *box, s32 a, s32 b);
void TextBox_SetRect(TextBox *box, s32 a, s32 b, s32 c, s32 d);
void TextBox_SetColor(TextBox *box, u32 rgba);
void TextBox_SetColor2(TextBox *box, u32 rgba);
# 111 "include/battle/view_a.h"
typedef struct GetWinItem {
               u8 type;
               u8 unk1[0x27];
} GetWinItem;

typedef struct GetWin {
                void * __ptr32 __uptr text[5];
                TextBox box[5];
                Flash flash[1];
                u8 * __ptr32 __uptr tex[13];
                GetWinItem * __ptr32 __uptr items;
                s32 kind;
                s32 box1;
                s32 box2;
                s32 line1;
                s32 line2;
                s32 tall;
                s32 se;
} GetWin;

void GetWin_Init(u32 *pack, s32 lang);
void GetWin_Term(void);
void GetWin_Draw(void);
void GetWin_Open(void);
void GetWin_Close(void);
void GetWin_Next(void);
s32 GetWin_IsAnimating(void);
void GetWin_Setup(s32 kind, s32 value);



typedef struct MsgWin {
               void * __ptr32 __uptr text;
               Flash flash[1];
               u8 * __ptr32 __uptr tex[4];
               s32 side;
               TextBox box;
} MsgWin;

void MsgWin_Init(u32 *pack, void *text, s32 side);
void MsgWin_Term(void);
void MsgWin_Draw(s32 unused0, s32 unused1, s32 line);
void MsgWin_Open(void);
void MsgWin_Close(void);
void MsgWin_SetText(void *text);
void MsgWin_SetSide(s32 side);
void MsgWin_SetBoxParam(s32 a, s32 b);



typedef struct IconWin {
               Flash flash;
               FlashTexRes * __ptr32 __uptr icons;
               u8 * __ptr32 __uptr tex[5];
               s32 unk44;
} IconWin;

void IconWin_Init(u32 *pack, FlashTexRes *icons);
void IconWin_Term(void);
void IconWin_Draw(void);
void IconWin_Open(void);
void IconWin_Close(void);
void IconWin_SetIcon(s32 icon);
# 184 "include/battle/view_a.h"
typedef struct ChrViewFile {
               void * __ptr32 __uptr buf;
               s32 size;
               s32 id;
               void * __ptr32 __uptr orig;
} ChrViewFile;



typedef struct ChrViewSlot {
               SListNode node;
               s32 obj;
               ChrViewFile file[3];
} ChrViewSlot;


typedef struct ChrViewJob {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct ChrViewJob *job);
               s32 state;
               s32 count;
               s32 chara;
               s32 costume;
               s32 damaged;
               ChrViewSlot * __ptr32 __uptr slot;
               u8 * __ptr32 __uptr obj;
} ChrViewJob;

typedef struct ChrView {
               ChrViewJob job;
               s32 loading;
               s32 anim;
               s32 delay;
               s32 stageOn;
               s32 visible;
               s32 zoom;
               ChrViewSlot * __ptr32 __uptr cur;
               ChrViewSlot slot[2];
               SList free;
} ChrView;


typedef struct ChrViewInfo {
               u8 unk0[0x30];
               f32 targetY;
               f32 dist;
               u8 unk38[4];
} ChrViewInfo;

s32 ChrView_GetModelFile(s32 chara, s32 costume, s32 damaged);
ChrViewInfo *ChrView_GetCharaInfo(u32 chara);
ChrViewSlot *ChrView_AllocSlot(void);
s32 ChrView_FreeSlot(ChrViewSlot *slot);
ChrView *ChrView_Get(void);
ChrViewSlot *ChrView_GetCur(void);
void ChrView_SetCur(ChrViewSlot *slot);
s32 ChrView_IsLoading(void);
void ChrView_SetLoading(s32 loading);
void ChrView_SetupCamera(s32 chara);
s32 ChrView_StepLoad(ChrViewJob *job);
s32 ChrView_StepLoadStage(ChrViewJob *job);
s32 ChrView_CancelLoad(void);
s32 ChrView_Hide(void);
s32 ChrView_Show(s32 chara, s32 costume, s32 damaged);
void ChrView_Update(void);
s32 ChrView_IsVisible(void);
void ChrView_Init(void);
void ChrView_Term(void);







typedef struct ProgressEntry {
               s32 unk0;
               s32 unk4[11];
} ProgressEntry;


typedef struct ViewProgress {
                s32 unk0;
                s32 unk4;
                void * __ptr32 __uptr loadPack;
                void * __ptr32 __uptr loadRes;
                void * __ptr32 __uptr loadSprites;
                s32 flags;
                s32 mode;
                s32 unk1C[2];
                s32 unk24;
                s32 unk28[2];
                u8 unk30[0x4C];
                u8 unk7C[0x3C4];
                ProgressEntry unk440[5];
                ProgressEntry unk530[5];
                s32 unk620;
                s32 unk624;
                s32 unk628[3];
                u8 unk634[0x58];
                u8 unk68C[0x144];
                s32 unk7D0;
                u8 unk7D4[0x28];
} ViewProgress;
# 298 "include/battle/view_a.h"
typedef struct ChrGridCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} ChrGridCell;
# 324 "include/battle/view_a.h"
typedef struct NumStyle {
               s32 flags;
               s32 unk4[2];
               s32 w;
               s32 h;
               s32 first;
               s32 count;
} NumStyle;

void Progress_Init(void);
void Progress_ClearSession(void);
void FlashAnim_Blink(Flash *flash, FlashRef *ref, s32 *timer, s32 frame);
void FlashAnim_ShowNext(Flash *flash, FlashRef *ref, s32 frame);
void FlashAnim_Talk(Flash *flash, FlashRef *ref, s32 *timer, s32 frame);
void FlashAnim_ShowNext2(Flash *flash, FlashRef *ref, s32 frame);
void FlashAnim_Sheet(Flash *flash, FlashRef *ref, s32 *timer, s32 *frame, FlashUv *uv, s32 cols, s32 rows, s32 period);
void FlashAnim_Scroll(Flash *flash, FlashRef *ref, FlashUv *uv, f32 *x, f32 *y, f32 dx, f32 dy);
void Num_ToDigits(u8 *digits, s32 value, s32 count, s32 zeroPad);
void Num_DrawDigits(Flash *flash, FlashRef *refs, s32 a2, s32 a3, FlashUv *cells, u8 *digits);
s32 Num_Pow(s32 base, s32 exp);
void Num_Draw(Flash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
void Num_DrawChild(Flash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode,
                   s32 parentFmt);
s32 Num_CountDigits(s32 value);
void Num_DrawEx(Flash *flash, NumStyle *style, char *a, char *b, s32 value);
s32 ChrGrid_IsSelectable(ChrGridCell *cells, s32 index);
s32 ChrGrid_MoveRight(ChrGridCell *cells, s32 *col, s32 row);
s32 ChrGrid_MoveLeft(ChrGridCell *cells, s32 *col, s32 row);
void ChrGrid_MoveDown(ChrGridCell *cells, s32 *col, s32 *row, s32 rows);
void ChrGrid_MoveUp(ChrGridCell *cells, s32 *col, s32 *row, s32 rows);
void ChrGrid_NextForm(s32 *forms, s32 *index);
void ChrGrid_PrevForm(s32 *forms, s32 *index);
s32 ChrGrid_FixCursor(ChrGridCell *cells, s32 *col, s32 *row, s32 rows);
s32 StgGrid_IsSelectable(s32 *ids, s32 index);
void StgGrid_MoveRight(s32 *ids, s32 *col, s32 row);
void StgGrid_MoveLeft(s32 *ids, s32 *col, s32 row);
s32 StgGrid_MoveRightWrap(s32 *ids, s32 *col, s32 row);
void StgGrid_MoveDown(s32 *ids, s32 *col, s32 *row, s32 rows);
void StgGrid_MoveUp(s32 *ids, s32 *col, s32 *row, s32 rows);
void ChrGrid_Build(s32 *outCount, ChrGridCell *out, s32 *inCount, ChrGridCell *in, s32 *customCount,
                   ChrGridCell *custom);
void StgGrid_ApplyUnlocks(s32 *count, s32 *ids);
void BgmList_ApplyUnlocks(s32 *count, s32 *ids);
# 3 "/src/src/battle/view_a.c" 2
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
# 4 "/src/src/battle/view_a.c" 2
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
# 5 "/src/src/battle/view_a.c" 2
# 15 "/src/src/battle/view_a.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 sprintf(char *dst, const char *fmt, ...);

extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Flash_Create(Flash *flash, void *data, void *tex);
extern void Flash_Destroy(Flash *flash);
extern void Flash_Advance(Flash *flash);
extern void Flash_Draw(Flash *flash);
extern void Flash_Play(Flash *flash, s32 arg);
extern void Flash_GotoLabel(Flash *flash, char *label, s32 arg);
extern void Flash_FindLabel(Flash *flash, char *parent, char *name, FlashRef *out);
extern void Flash_ClipSetFlags(Flash *flash, FlashRef *ref, s32 prop, s32 value);
extern void Flash_ClipSetTex(Flash *flash, FlashRef *ref, s32 frame);
extern void Flash_ClipSetUv(Flash *flash, FlashRef *ref, FlashUv *uv);
extern void Font_FlushAll(void);
extern s32 Font_CountLines(u16 *str);

extern void Num_Draw_(Flash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode)
    __asm__("Num_Draw");

extern void TextBox_SetLineOffsets(TextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);
extern void TextBox_AttachLine(Flash *flash, FlashRef *ref, s32 a, s32 b, s32 line, TextBox *box);


GetWin * __ptr32 __uptr gGetWin = 0;


extern int Port_StoryRewardText(int,int,u16*,int);
extern void TextBox_AttachString(Flash*,FlashRef*,s32,s32,u16*,TextBox*);
static int sPortStoryReward=-1;
static u16 sPortStoryRewardText[2][192];



void GetWin_Init(u32 *pack, s32 lang) {
    FlashTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gGetWin = Heap_Alloc(sizeof(GetWin), 0x20, 0, 2);
    memset(gGetWin, 0, sizeof(GetWin));

    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[1] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gGetWin->tex[0] = res->tex;
    gGetWin->tex[12] = res->tex + 0x40;
    gGetWin->tex[2] = res->tex + 0x40 * 2;
    gGetWin->tex[1] = res->tex + 0x40 * 3;

    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[2] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gGetWin->tex[5] = res->tex + 0x40;
    gGetWin->tex[6] = res->tex;
    gGetWin->tex[8] = res->tex + 0x40 * 2;

    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[3] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gGetWin->tex[9] = res->tex + 0x40;
    gGetWin->tex[10] = res->tex + 0x40 * 2;
    gGetWin->tex[11] = res->tex;

    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[4] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gGetWin->tex[7] = res->tex;

    gGetWin->text[0] = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[8] >> 2) << 2)));
    gGetWin->text[1] = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[7] >> 2) << 2)));
    gGetWin->text[2] = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[9] >> 2) << 2)));
    gGetWin->text[3] = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[11] >> 2) << 2)));
    gGetWin->text[4] = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[11] >> 2) << 2)));

    TextBox_Init(&gGetWin->box[0], gGetWin->text[0], 0);
    TextBox_Init(&gGetWin->box[1], gGetWin->text[1], 0);
    TextBox_Init(&gGetWin->box[2], gGetWin->text[2], 0);
    TextBox_Init(&gGetWin->box[3], gGetWin->text[3], 0);
    TextBox_Init(&gGetWin->box[4], gGetWin->text[4], 0);
    TextBox_SetColor(&gGetWin->box[1], 0xFFFF0080);

    for (i = 0; i < 5; i++) {
        TextBox_SetUnk80(&gGetWin->box[i], 1);
        TextBox_SetUnk50(&gGetWin->box[i], 1);
        TextBox_SetUnkC(&gGetWin->box[i], 0x100, 0);
    }

    gGetWin->items = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[10] >> 2) << 2)));
    Flash_Create(gGetWin->flash, ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[lang == 1 ? 5 : 6] >> 2) << 2))), gGetWin->tex);
    Flash_Play(gGetWin->flash, 1);
}


void GetWin_Term(void) {
    Flash_Destroy(gGetWin->flash);
    if (gGetWin != 0) {
        Heap_Free(gGetWin);
        gGetWin = 0;
    }
}


void GetWin_Draw(void) {
    FlashRef ref;
    FlashUv uv;
    char name[0x40];
    Flash * __ptr32 __uptr flash = gGetWin->flash;
    s32 kind = gGetWin->kind;
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gGetWin->flash[i]);
    }

    uv.y0 = 0;
    switch (kind) {
    case 3:
    case 4:
    case 5:
    case 9:
        uv.y0 = 0x80;
        break;
    case 1:
    case 8:
        uv.y0 = 0x40;
        break;
    case 6:
        uv.y0 = 0xC0;
        break;
    }
    uv.y1 = uv.y0 + 0x40;
    uv.x1 = 0x200;
    uv.x0 = 0;
    Flash_FindLabel(flash, 0, "title_get", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (kind >= 7 && kind <= 9) {
        Flash_ClipSetTex(flash, &ref, 1);
    } else {
        Flash_ClipSetTex(flash, &ref, 0);
    }

    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x40;
    switch (kind) {
    case 0:
        uv.x0 = 0x40;
        uv.x1 = 0x80;
        break;
    case 1:
        uv.x0 = 0x80;
        uv.x1 = 0xC0;
        break;
    case 3:
        uv.x0 = 0xC0;
        uv.x1 = 0x100;
        break;
    case 4:
        uv.y0 = 0x40;
        uv.y1 = 0x80;
        break;
    case 5:
        uv.y0 = 0x40;
        uv.x0 = 0x40;
        uv.y1 = 0x80;
        uv.x1 = 0x80;
        break;
    case 6:
        uv.y0 = 0x40;
        uv.y1 = 0x80;
        uv.x0 = 0x80;
        uv.x1 = 0xC0;
        break;
    case 8:
        uv.x1 = 0x80;
        uv.x0 = 0;
        uv.y1 = uv.y0 + 0x80;
        break;
    case 7:
        uv.x1 = 0x40;
        uv.x0 = 0;
        uv.y1 = uv.y0 + 0x40;
        break;
    case 9:
        uv.y0 = 0x40;
        uv.y1 = 0x80;
        uv.x0 = 0xC0;
        uv.x1 = 0x100;
        break;
    }
    Flash_FindLabel(flash, 0, kind != 8 ? "mc_icon_get_1_loop" : "mc_icon_get_2_loop", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, 0, "mc_icon_get_2_loop", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, kind == 8);
    Flash_FindLabel(flash, 0, "mc_icon_get_1_loop", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, kind != 8);

    for (i = 0; i < 7; i++) {
        sprintf(name, "mc_pay_num_%d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 2, kind == 6);
    }
    if (kind == 6) {
        Num_Draw_(flash, "mc_pay_num_%d", 0, 7, gGetWin->line2, 0x20, 0x20, 0);
    }

    Flash_FindLabel(flash, 0, "mc_battle_text_base", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, kind == 8);

    if (gGetWin->line1 >= 0) {
        Flash_FindLabel(flash, 0, "mc_dammy_text_1", &ref);

        if(sPortStoryReward>=0)TextBox_AttachString(flash,&ref,0,0,sPortStoryRewardText[0],&gGetWin->box[gGetWin->box1]);
        else

        TextBox_AttachLine(flash, &ref, 0, 0, gGetWin->line1, &gGetWin->box[gGetWin->box1]);
    } else {
        Flash_FindLabel(flash, 0, "mc_text_base_1", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, 0, "mc_dammy_text_1", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    Flash_Draw(gGetWin->flash);

    if (gGetWin->line2 >= 0) {
        if (kind == 8) {
            if (gGetWin->tall != 0) {
                TextBox_SetLineOffsets(&gGetWin->box[gGetWin->box2], 0xC, 0, 0, 0, 0);
            }
            Flash_FindLabel(flash, 0, "mc_text_base_2", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, 0, "mc_dammy_text_2", &ref);
        if (kind != 6) {

            if(sPortStoryReward>=0)TextBox_AttachString(flash,&ref,0,0,sPortStoryRewardText[1],&gGetWin->box[gGetWin->box2]);
            else

            TextBox_AttachLine(flash, &ref, 0, 0, gGetWin->line2, &gGetWin->box[gGetWin->box2]);
        }
        TextBox_SetLineOffsets(&gGetWin->box[gGetWin->box2], 0, 0, 0, 0, 0);
    } else {
        Flash_FindLabel(flash, 0, "mc_text_base_2", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, kind == 6);
        Flash_FindLabel(flash, 0, "mc_dammy_text_2", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    Font_FlushAll();
}


void GetWin_Open(void) {
    Flash_GotoLabel(gGetWin->flash, "fl_get_in", 1);
    Snd_PlaySe(2, gGetWin->se);
}


void GetWin_Close(void) {
    Flash_GotoLabel(gGetWin->flash, "fl_get_out", 1);
}


void GetWin_Next(void) {
    Flash_GotoLabel(gGetWin->flash, "fl_next_get", 1);
    Snd_PlaySe(2, gGetWin->se);
}


s32 GetWin_IsAnimating(void) {
    if (gGetWin->flash[0].flags & 1) {
        return 1;
    }
    return 0;
}


void GetWin_Setup(s32 kind, s32 value) {

    sPortStoryReward=-1;
    if(kind==8 && value>=0x100 && Port_StoryRewardText(value-0x100,0,sPortStoryRewardText[0],192) && Port_StoryRewardText(value-0x100,1,sPortStoryRewardText[1],192))sPortStoryReward=value-0x100;

    gGetWin->line1 = -1;
    gGetWin->line2 = __builtin_abs(value);
    gGetWin->tall = 0;
    gGetWin->box1 = gGetWin->box2 = 0;

    if (kind == 2) {
        u8 type = gGetWin->items[value].type;

        kind = 5;
        if (type == 1) {
            kind = 4;
        }
        if (type == 0) {



            kind = 4;
            kind--;
        }
        gGetWin->box2 = 2;
        gGetWin->se = 6;
    } else if (kind == 7) {
        gGetWin->box2 = 3;
        gGetWin->se = 7;
    } else if (kind == 8) {

        if(sPortStoryReward>=0){gGetWin->kind=8;gGetWin->se=8;gGetWin->line1=gGetWin->line2=0;gGetWin->box1=3;gGetWin->box2=4;return;}

        gGetWin->se = 8;
        gGetWin->line1 = gGetWin->line2;
        if (gGetWin->line1 < 3) {
            gGetWin->line1 = 0;
        } else if (gGetWin->line1 >= 3 && gGetWin->line1 < 7) {
            gGetWin->line1 = 1;
        } else if (gGetWin->line1 >= 7 && gGetWin->line1 < 14) {
            gGetWin->line1 = 2;
        } else if (gGetWin->line1 >= 14 && gGetWin->line1 < 19) {
            gGetWin->line1 = 3;
        } else if (gGetWin->line1 >= 19 && gGetWin->line1 < 35) {
            gGetWin->line1 = 4;
        } else if (gGetWin->line1 >= 35 && gGetWin->line1 < 40) {
            gGetWin->line1 = 5;
        } else if (gGetWin->line1 >= 40 && gGetWin->line1 < 44) {
            gGetWin->line1 = 6;
        } else if (gGetWin->line1 >= 44 && gGetWin->line1 < 48) {
            gGetWin->line1 = 7;
        }
        gGetWin->box1 = 3;
        gGetWin->box2 = 4;
        gGetWin->line2 += 8;
        if (Font_CountLines(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gGetWin->text[gGetWin->box1]) + ((((u32 * __ptr32 __uptr )(gGetWin->text[gGetWin->box1]))[gGetWin->line2 + 1] >> 2) << 2)))) > 0) {
            gGetWin->tall = 1;
        }
    } else if (kind == 0) {
        gGetWin->line1 = gGetWin->line2;
        gGetWin->box1 = 0;
        gGetWin->box2 = 1;
        gGetWin->se = 7;
    } else if (kind == 6) {
        gGetWin->se = 6;
    } else if (kind == 1) {
        gGetWin->line2 += 0x38;
        gGetWin->box2 = 3;
        gGetWin->se = 7;
    } else if (kind == 9) {
        gGetWin->line2 += 0x5B;
        gGetWin->box2 = 4;
        gGetWin->se = 8;
    }
    gGetWin->kind = kind;
}
