# 1 "/src/src/sys/late_a_b.c"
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
# 1 "/src/src/sys/late_a_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/late_a_b.c" 2
# 1 "include/sys/late_a.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/late_a.h" 2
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
# 6 "include/sys/late_a.h" 2
# 72 "include/sys/late_a.h"
typedef struct ShenWish {
               s32 id;
               u32 kind;
} ShenWish;


typedef struct ShenWishFile {
               ShenWish list0[4];
               ShenWish list1[7];
               ShenWish list2[4];
} ShenWishFile;


typedef struct ShenNode {
               u32 no;
               ShenWish wish;
               struct ShenNode * __ptr32 __uptr prev;
               struct ShenNode * __ptr32 __uptr next;
} ShenNode;


typedef struct ShenItem {
               u8 type;
               u8 unk1[0x27];
} ShenItem;


typedef struct ShenWork {
                u8 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                Flash flash[1];
                s32 unk34;
                u8 * __ptr32 __uptr tex[8];
                void * __ptr32 __uptr msg;
                u8 unk5C[0x3C];
                void * __ptr32 __uptr font;
                TextBox box[5];
                ShenItem * __ptr32 __uptr items;
                s32 result;
                s32 line;
                s32 state;
                s32 answer;
                s32 dragon;
                s32 granted;
                s32 wishMax;
                ShenNode list;
                ShenNode * __ptr32 __uptr top;
                ShenNode * __ptr32 __uptr out;
                s32 cursor;
                s32 unk398;
                s32 flags;
                s32 timer;
} ShenWork;


typedef struct ShenCfm {
               Flash flash[1];
               u8 * __ptr32 __uptr tex[6];
               s32 cursor;
               s32 detail;
               s32 kind;
               s32 id;
               s32 hasDetail;
} ShenCfm;


typedef struct ShenSave {
               u8 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 flags;
               s32 timer;
               s32 result;
               s32 flowState;
} ShenSave;

s32 Shen_Main(void);
void ShenList_Free(ShenNode *head);
void ShenList_Build(ShenNode *head, u32 count);
ShenNode *ShenList_Find(ShenNode *head, s32 no);
ShenWish *ShenList_StepWish(ShenNode *node, s32 steps);
ShenNode *ShenList_Step(ShenNode *node, s32 steps);
void Shen_Say(ShenWork *work, s32 line);
s32 Shen_ClampCursor(s32 *cursor);
void Shen_PlayPlateOk(ShenWork *work);
void Shen_SetPlate(Flash *flash, s32 row, s32 on);
void Shen_MoveCursor(ShenWork *work, s32 dir);
void Shen_SetArrowUvs(Flash *flash);
void Shen_ScissorList(void);
void Shen_ScissorFull(void);
void Shen_DrawList(ShenWork *work);
void Shen_SetupGetWin(ShenWork *work);
void Shen_BuildList(ShenWork *work, ShenWishFile *file);
void Shen_Init(ShenWork *work, s32 section);
void Shen_Advance(ShenWork *work);
void Shen_Draw(ShenWork *work);
void Shen_Term(ShenWork *work);
s32 Shen_UpdateTalk(ShenWork *work);
void Shen_Update(ShenWork *work);
s32 Shen_UpdateExit(ShenWork *work);
s32 Shen_Run(s32 section);

void ShenCfm_Init(u32 *pack);
void ShenCfm_Term(void);
s32 ShenCfm_IsOwned(ShenCfm *cfm);
void ShenCfm_Draw(void);
void ShenCfm_Open(s32 kind, s32 id);
void ShenCfm_MoveCursor(ShenCfm *cfm, s32 dir);
void ShenCfm_PlayPlateOk(ShenCfm *cfm);
s32 ShenCfm_Update(s32 *answer);
void ShenCfm_Close(void);

void ShenSave_OnFlowDone(s32 arg);
void ShenSave_Init(s32 section);
void ShenSave_Term(void);
void ShenSave_Draw(void);
void ShenSave_Advance(void);
void ShenSave_Update(void);
s32 ShenSave_UpdateExit(void);
s32 ShenSave_Run(s32 section);
# 3 "/src/src/sys/late_a_b.c" 2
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
# 4 "/src/src/sys/late_a_b.c" 2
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
# 5 "/src/src/sys/late_a_b.c" 2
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
# 6 "/src/src/sys/late_a_b.c" 2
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
# 7 "/src/src/sys/late_a_b.c" 2
# 17 "/src/src/sys/late_a_b.c"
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
extern void Flash_ClipGotoLabel(Flash *flash, FlashRef *ref, char *label);
extern void Flash_ClipSetColor(Flash *flash, FlashRef *ref, f32 v);
extern void Flash_ClipSetUv(Flash *flash, FlashRef *ref, FlashUv *uv);


extern void ItemHelp_Init(void *pack);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);


ShenCfm * __ptr32 __uptr gShenCfm = 0;


static inline void ShenCfm_DebugFile(const char *name) {
}


static inline void ShenCfm_PlatePlay(Flash *flash, FlashRef *ref, s32 on) {
    if (on) {
        Flash_ClipGotoLabel(flash, ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, ref, "fl_off_start");
    }
}


void ShenCfm_Init(u32 *pack) {
    FlashTexRes * __ptr32 __uptr res = 0;

    gShenCfm = Heap_Alloc(sizeof(ShenCfm), 0x20, 0, 2);
    memset(gShenCfm, 0, sizeof(ShenCfm));

    ShenCfm_DebugFile("host:data/ps2/test/main/SR/reconfir/sr_reconfir_tex_PS2_.dbt");
    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[2] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gShenCfm->tex[0] = res->tex;
    gShenCfm->tex[1] = res->tex + 0x40;
    gShenCfm->tex[2] = res->tex + 0x40 * 2;
    gShenCfm->tex[4] = res->tex + 0x40 * 3;

    ShenCfm_DebugFile("host:data/ps2/test/main/SR/reconfir/sr_reconfir_text_JP_PS2_.dbt");
    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[3] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gShenCfm->tex[3] = res->tex;
    gShenCfm->tex[5] = res->tex + 0x40;

    ShenCfm_DebugFile("host:data/ps2/test/main/SR/reconfir/reconfir_PS2_.fod");
    Flash_Create(gShenCfm->flash, ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[1] >> 2) << 2))), gShenCfm->tex);
    Flash_Play(gShenCfm->flash, 1);

    ShenCfm_DebugFile("host:data/ps2/test/main/SR/reconfir/ez_item_details_JP_PS2_.pak");
    ItemHelp_Init(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[4] >> 2) << 2))));
}


void ShenCfm_Term(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gShenCfm->flash[i]);
    }
    ItemHelp_Term();
    if (gShenCfm != 0) {
        Heap_Free(gShenCfm);
        gShenCfm = 0;
    }
}


s32 ShenCfm_IsOwned(ShenCfm *cfm) {
    switch (cfm->kind) {
    case 0:
        return gSaveData->item[cfm->id] & 1;
    case 1:
        return (gSaveData->stageBits >> cfm->id) & 1;
    case 2:
        return ((*((gSaveData)->charaBits + (cfm->id) / 64)) >> (cfm->id % 64)) & 1;
    case 3:
        return 0;
    }
    return 0;
}


static inline void ShenCfm_SetClipUv(Flash *flash, char *parent, char *name, FlashUv *uv) {
    FlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}





void ShenCfm_Draw(void) {
    FlashUv uv;
    char name[0x100];
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gShenCfm->flash[i]);
    }
    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i << 5;
        uv.x1 = 0x100;
        uv.y1 = (i << 5) + 0x20;
        sprintf(name, "mc_reconfir_plate_%d", i + 1);
        ShenCfm_SetClipUv(gShenCfm->flash, name, "mc_reconfir_text_on", &uv);
        ShenCfm_SetClipUv(gShenCfm->flash, name, "mc_reconfir_text_off", &uv);
    }
    if (!gShenCfm->hasDetail) {
        char name2[0x100];
        FlashRef ref;

        sprintf(name2, "mc_reconfir_plate_%d", 3);
        Flash_FindLabel(gShenCfm->flash, 0, name2, &ref);
        Flash_ClipSetColor(gShenCfm->flash, &ref, 0x800000p-24f);
    }
    if (ShenCfm_IsOwned(gShenCfm)) {
        char name2[0x100];
        FlashRef ref;

        sprintf(name2, "mc_reconfir_plate_%d", 1);
        Flash_FindLabel(gShenCfm->flash, 0, name2, &ref);
        Flash_ClipSetColor(gShenCfm->flash, &ref, 0x800000p-24f);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gShenCfm->flash[i]);
    }
    if (gShenCfm->kind == 0) {
        ItemHelp_Draw(gShenCfm->id);
    }
}


static inline void ShenCfm_SetPlate(ShenCfm *cfm, s32 on) {
    FlashRef ref;
    char name[0x100];

    sprintf(name, "mc_reconfir_plate_%d", cfm->cursor + 1);
    Flash_FindLabel(cfm->flash, 0, name, &ref);
    ShenCfm_PlatePlay(cfm->flash, &ref, on);
}


void ShenCfm_Open(s32 kind, s32 id) {
    gShenCfm->id = id;
    gShenCfm->kind = kind;
    ShenCfm_SetPlate(gShenCfm, 0);
    gShenCfm->cursor = 1;
    ShenCfm_SetPlate(gShenCfm, 1);
    gShenCfm->hasDetail = kind == 0;
    Flash_GotoLabel(gShenCfm->flash, "fl_window_in", 1);
}


static inline void ShenCfm_WrapCursor(s32 *cursor) {
    s32 max = 2;

    if (*cursor < 0) {
        *cursor = max;
    } else if (*cursor > max) {
        *cursor = 0;
    }
}


void ShenCfm_MoveCursor(ShenCfm *cfm, s32 dir) {
    ShenCfm_SetPlate(cfm, 0);
    cfm->detail = 0;
    cfm->cursor += dir;
    ShenCfm_WrapCursor(&cfm->cursor);
    ShenCfm_SetPlate(cfm, 1);
    Snd_PlaySe(1, 0);
}


void ShenCfm_PlayPlateOk(ShenCfm *cfm) {
    FlashRef ref;
    char name[0x100];

    sprintf(name, "mc_reconfir_plate_%d", cfm->cursor + 1);
    Flash_FindLabel(cfm->flash, 0, name, &ref);
    Flash_ClipGotoLabel(cfm->flash, &ref, "fl_ok");
}





s32 ShenCfm_Update(s32 *answer) {
    switch (gShenCfm->detail) {
    case 0:
        if (gPad[0].gameRepeat & 0x00000008) {
            ShenCfm_MoveCursor(gShenCfm, -1);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            ShenCfm_MoveCursor(gShenCfm, 1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            ShenCfm_PlayPlateOk(gShenCfm);
            if ((!gShenCfm->hasDetail && gShenCfm->cursor == 2) || (ShenCfm_IsOwned(gShenCfm) && gShenCfm->cursor == 0)) {
                Snd_PlaySe(1, 7);
            } else {
                Snd_PlaySe(1, 1);
                if (gShenCfm->cursor == 2) {
                    gShenCfm->detail = 1;
                    ItemHelp_Open();
                } else {
                    *answer = gShenCfm->cursor;
                    return 1;
                }
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            *answer = 1;
            Snd_PlaySe(1, 2);
            return 1;
        }
        break;
    case 1:
        if ((*(u64 * __ptr32 __uptr )&gPad[0].gameHeld & ((u64)(0x00000200 | 0x00000400) << 32))) {
            gShenCfm->detail = 0;
            ItemHelp_Close();
        }
        break;
    }
    return 0;
}


void ShenCfm_Close(void) {
    Flash_GotoLabel(gShenCfm->flash, "fl_window_out", 1);
}
