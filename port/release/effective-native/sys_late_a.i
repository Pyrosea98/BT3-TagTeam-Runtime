# 1 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c"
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
# 1 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 3 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 4 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 5 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 81 "include/sys/save.h"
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
# 6 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 7 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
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
# 8 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
# 17 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 sprintf(char *dst, const char *fmt, ...);
extern s32 sceGsSyncPath(s32 mode, u16 timeout);

extern void *File_LoadSync(s32 id, void *buf, s32 unused);
extern void File_Stub264D90(void);
extern void Pad_SetRepeat(s32 delay, s32 interval);
extern void Pad_Update(void);
extern u32 Rand_Range(u32 n);
extern void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Voice_PlayWithSubtitle(void *subtitles, s32 base, s32 line);
extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 vsyncs);
extern void Dma_Flush(void);
extern void Dma_ResetBuffers(void);
extern void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_Update(void);
extern void ColorFade_Draw(void);
extern s32 ColorFade_IsFadingOut(void);

extern void Flash_Create(Flash *flash, void *data, void *tex);
extern void Flash_Destroy(Flash *flash);
extern void Flash_Advance(Flash *flash);
extern void Flash_Draw(Flash *flash);
extern void Flash_Play(Flash *flash, s32 arg);
extern void Flash_GotoLabel(Flash *flash, const char *label, s32 arg);
extern void Flash_FindLabel(Flash *flash, const char *parent, const char *name, FlashRef *out);
extern void Flash_ClipGotoLabel(Flash *flash, FlashRef *ref, const char *label);
extern void Flash_ClipSetCallbackA(Flash *flash, FlashRef *ref, void (*cb)(void), s32 arg);
extern void Flash_ClipSetCallbackB(Flash *flash, FlashRef *ref, void (*cb)(void), s32 arg);
extern void Flash_ClipSetColor(Flash *flash, FlashRef *ref, f32 v);
extern void Flash_ClipSetUv(Flash *flash, FlashRef *ref, FlashUv *uv);

extern void TextBox_AttachLine(Flash *flash, FlashRef *ref, s32 a, s32 b, s32 line, TextBox *box);

extern s32 ShenScene_GetState(void);
extern void ShenScene_SetState(s32 state);
extern void ShenScene_Update(void);
extern void ShenScene_Init(s32 dragon);
extern void ShenScene_Term(void);
extern void MsgWin_Init4(u32 *pack, void *text, s32 side, void *unused) __asm__("MsgWin_Init");
extern void Dialog_Init(u32 *file, u32 *msgTbl, s32 size);
extern void Dialog_Term(void);
extern void Dialog_Draw(s32 visible);

extern void ShenCfm_Init(u32 *pack);
extern void ShenCfm_Term(void);
extern void ShenCfm_Draw(void);
extern void ShenCfm_Open(s32 kind, s32 id);
extern s32 ShenCfm_Update(s32 *answer);
extern void ShenCfm_Close(void);
extern s32 ShenSave_Run(s32 section);


extern u32 * __ptr32 __uptr gMenuArc12;
extern ViewProgress * __ptr32 __uptr gProgress;


static inline void Shen_DebugFile(const char *name) {
}

s32 Shen_Run(s32 section);
void Shen_Say(ShenWork *work, s32 line);


s32 Shen_Main(void) {
    s32 done = 0;
    s32 ret = 1;

    if (gMenuArc12 == 0) {
        gMenuArc12 = File_LoadSync(gProgress->unk4 + 0x18, 0, 0);
    }
    do {
        switch (gProgress->mode) {
        case 70:
            Bgm_Play(0x10B18);
            Pad_SetRepeat(20, 1);
            Shen_Run(2);
            Adx_StopAll();
            Pad_SetRepeat(40, 3);
            gProgress->mode = 71;
            break;
        case 71:
            ShenSave_Run(2);
            ret = 0;
            Adx_StopAll();
            done = 1;
            gProgress->mode = 4;
            break;
        }
        sceGsSyncPath(0, 0);
    } while (!done);
    if (gMenuArc12 != 0) {
        Heap_Free(gMenuArc12);
        gMenuArc12 = 0;
    }
    return ret;
}


void ShenList_Free(ShenNode *head) {
    ShenNode * __ptr32 __uptr node = head->next;
    ShenNode * __ptr32 __uptr next;

    while (node->no != 0) {
        next = node->next;
        Heap_Free(node);
        node = next;
    }
}


void ShenList_Build(ShenNode *head, u32 count) {
    u32 i;
    ShenNode * __ptr32 __uptr cur;
    s32 n;
    ShenNode * __ptr32 __uptr prev;
    ShenNode * __ptr32 __uptr first;
    ShenNode * __ptr32 __uptr node;

    i = 1;
    cur = head;
    cur->no = 0;
    n = 0;
    prev = 0;
    first = head;
    node = 0;
    for (; i < count; i++) {
        node = Heap_Alloc(sizeof(ShenNode), 0x20, 0, 2);
        memset(node, 0, sizeof(ShenNode));
        n++;
        node->no = i;
        cur->prev = prev;
        cur->next = node;
        prev = cur;
        if (n != count - 1) {
            cur = node;
        }
    }
    first->prev = node;
    node->next = first;
    node->prev = cur;
}


ShenNode *ShenList_Find(ShenNode *head, s32 no) {
    ShenNode * __ptr32 __uptr node = head;

    if (no < 0 && node->prev->no < no) {
        return 0;
    }
    if (head->no != no) {
        do {
            node = node->next;
        } while (node->no != no);
    }
    return node;
}


ShenWish *ShenList_StepWish(ShenNode *node, s32 steps) {
    s32 dir = steps;
    s32 i = 0;

    if (steps == 0) {
        return &node->wish;
    }
    if (steps < 0) {
        steps = -steps;
    }
    for (; i != steps; i++) {
        if (dir < 0) {
            node = node->prev;
        } else if (dir > 0) {
            node = node->next;
        }
    }
    return &node->wish;
}


ShenNode *ShenList_Step(ShenNode *node, s32 steps) {
    s32 dir = steps;
    s32 i = 0;

    if (steps == 0) {
        return node;
    }
    if (steps < 0) {
        steps = -steps;
    }
    for (; i != steps; i++) {
        if (dir < 0) {
            node = node->prev;
        } else if (dir > 0) {
            node = node->next;
        }
    }
    return node;
}


extern char *getenv(const char *);
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_ImportedArena(int stage);
int PortStages_Count(void);
const char *PortStages_File(int stage);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);
int PortStages_IsOtherWorldTournament(int id);
int PortStages_GrandTournamentIsland(void);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 224 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
# 1 "/tmp/bt3-wish-orbita-fluida/src/sys/catalogo.h" 1
typedef struct WishEntry {
    int kind, value;
    const char * __ptr32 __uptr title[2], * __ptr32 __uptr description[2];
} WishEntry;
static const WishEntry wishes[]={
# 1 "/tmp/bt3-wish-orbita-fluida/src/sys/deseos.inc" 1
{0,1,{"I want a battle at breakneck speed","Quiero que la batalla vaya a toda velocidad"},{"Reveal the Turbo code. Combat runs at 150% speed.","Revela la combinaci\303\263n de Turbo, que acelera el combate al 150 %."}},
{1,214,{"I want to face the power of father and son","Quiero enfrentarme al poder de padre e hijo"},{"Unlock Gokhan.","Desbloquea a Gokhan."}},
{1,224,{"I want to challenge the master of the Fusion Dance","Quiero desafiar al maestro de la danza de la fusi\303\263n"},{"Unlock Gogetto (Metamoran).","Desbloquea a Gogetto (Metamoran)."}},
{1,234,{"I want to challenge the master of the Potara earrings","Quiero desafiar al maestro de los pendientes Pothala"},{"Unlock Gogetto (Potara).","Desbloquea a Gogetto (Pothala)."}},
{2,50000,{"I want to fill my pockets","Quiero llenar mis bolsillos"},{"Receive 50,000 Zeni.","Recibe 50.000 zeni."}},
{3,0,{"I want to meet the androids","Quiero conocer a los androides"},{"Unlock Dr. Gero\342\200\231s Laboratory.","Desbloquea el Laboratorio de Gero."}},
{0,0,{"I want each second of battle to last longer","Quiero que cada segundo de combate dure m\303\241s"},{"Reveal the Slow Motion code. Combat runs at 75% speed.","Revela la combinaci\303\263n de C\303\241mara lenta, que reduce la velocidad del combate al 75 %."}},
{1,247,{"I want to face an unlikely fusion","Quiero enfrentarme a una fusi\303\263n inesperada"},{"Unlock Gokoro.","Desbloquea a Gokoro."}},
{2,100000,{"I want to be rich","Quiero hacerme rico"},{"Receive 100,000 Zeni.","Recibe 100.000 zeni."}},
{3,1,{"I want to fight in Buu\342\200\231s labyrinth","Quiero combatir en el laberinto de Buu"},{"Unlock Inside Buu.","Desbloquea el Interior de Buu."}},
{0,3,{"I want even my allies to surprise me","Quiero que hasta mis aliados sean impredecibles"},{"Reveal the Switcharoo code. Every 30 seconds, two opponents swap teams and retain their HP.","Revela la combinaci\303\263n de Switcharoo. Cada 30 segundos intercambia a un luchador de cada equipo sin alterar sus puntos de vida."}},
{1,194,{"I want to challenge a Saiyan who defies the gods","Quiero retar a un saiyajin que desaf\303\255a a los dioses"},{"Unlock Zaiko (Xicor).","Desbloquea a Zaiko."}},
{2,1000000,{"I want to be a millionaire","Quiero convertirme en millonario"},{"Receive 1,000,000 Zeni.","Recibe 1.000.000 de zeni."}},
{3,2,{"I want to bring down the Red Ribbon Army","Quiero acabar con la Patrulla Roja"},{"Unlock the Red Ribbon Army base.","Desbloquea el Base de la Patrulla Roja."}},
{0,2,{"I want a god\342\200\231s challenge","Quiero el reto de un dios"},{"Reveal the Impartial Beerus code. Hit a rival to pass the mark within 20 seconds.","Revela la combinaci\303\263n de Bills imparcial. Tienes 20 segundos para pasarle la marca a un rival con un golpe antes de que Bills ataque."}},
{1,60,{"I want to face destruction","Quiero enfrentarme a la destrucci\303\263n"},{"Unlock Beerus.","Desbloquea a Bills."}},
{1,164,{"I want to face the Omni-King","Quiero enfrentarme al Rey del Todo"},{"Unlock Zeno.","Desbloquea a Zeno-sama."}},
{2,100000000,{"I want to be the richest being in the universe","Quiero ser la persona m\303\241s rica del universo"},{"Receive 100,000,000 Zeni.","Recibe 100.000.000 de zeni."}},
{3,3,{"I want to enter the world champion\342\200\231s tournament","Quiero entrar al torneo del campe\303\263n del mundo"},{"Unlock Grand Tournament Island.","Desbloquea el recinto del Gran Torneo de Mr. Sat\303\241n."}}
# 7 "/tmp/bt3-wish-orbita-fluida/src/sys/catalogo.h" 2
};
static const int starts[]={0,6,10,14,19};
static const char * __ptr32 __uptr const stageFiles[]={"Laboratorio_Gero.unk","Inside_Buu_v2.unk","Base_Patrulla_Roja.unk","Grand_Tournament_Island.unk"};
# 225 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
extern int strcmp(const char *,const char *);
extern void Port_WishView(int dragon,int choice,int phase,int yes,int owned,int remaining,int speech);
static int wishDragon=-1,choice,confirmYes;
int Port_SpaceWishChosen(void){return wishDragon==3;}
static int Wish_CharBit(int id){
    switch(id){
    case 60:return 60;
    case 214:case 216:case 218:case 219:return 165;
    case 224:case 225:case 226:case 229:case 230:return 166;
    case 234:case 235:case 238:case 239:case 241:return 167;
    case 247:return 168;
    case 194:return 169;
    case 164:return 170;
    default:return -1;
    }
}
int Port_WishCharaOpen(int id){
    int bit=Wish_CharBit(id);
    return bit<0 || !gSaveData || !getenv("BT3_ESENCIA_INTERFACE") || ((*((gSaveData)->charaBits + (bit) / 64))&(1LL << ((bit) % 64)))!=0;
}
int Port_WishStageOpen(int id){
    int i;
    if(!gSaveData || !getenv("BT3_ESENCIA_INTERFACE"))return 1;
    const char * __ptr32 __uptr file=PortStages_File(id);
    for(i=0;i<4;i++)if(!strcmp(file,stageFiles[i]))return (gSaveData->stageBits&(1ULL<<(56+i)))!=0;
    return 1;
}
extern int Port_AchievementAsked(int);
extern int Port_NetSession(void);
extern int Port_Setting(const char*,int);
extern void Port_SettingSave(const char*,int),Port_SettingsWrite(void);
int Port_UnlockContentAllowed(void){return gSaveData!=0&&!Port_NetSession();}
int Port_UnlockContentAll(void){
    int i,bit;
    if(!Port_UnlockContentAllowed())return 0;
    for(i=0;i<161;i++)gSaveData->charaBits[i/64]|=1ULL<<(i%64);
    for(i=0;i<starts[4];i++)if(wishes[i].kind==1){bit=Wish_CharBit(wishes[i].value);if(bit>=0)gSaveData->charaBits[bit/64]|=1ULL<<(bit%64);}
    for(i=0;i<35;i++)gSaveData->stageBits|=1ULL<<i;
    for(i=0;i<4;i++)gSaveData->stageBits|=1ULL<<(56+i);
    gSaveData->bgmBits|=(1U<<20)-1;
    for(i=0;i<350;i++)gSaveData->item[i]|=1;
    for(i=0;i<9;i++){gSaveData->slot[i].flags|=3;gSaveData->slot[i].val[0]|=0xffff;}
    Port_SettingSave("content_unlock_all",1);
    Port_SettingsWrite();
    return 1;
}

int Port_WishCodeMask(void){
    if(Port_Setting("content_unlock_all",0))return 15;
    int mask=0;
    for(int i=0;i<starts[4];i++)
        if(wishes[i].kind==0 && Port_AchievementAsked(i))mask|=1<<wishes[i].value;
    return mask;
}
static int Wish_Owned(const WishEntry *w){
    if(w->kind==0)return Port_Setting("content_unlock_all",0)||Port_AchievementAsked((int)(w-wishes))!=0;
    if(!gSaveData)return 0;
    if(w->kind==1){int bit=Wish_CharBit(w->value);return bit>=0 && (gSaveData->charaBits[bit/64]&(1ULL<<(bit%64)))!=0;}
    if(w->kind==3)return w->value>=0 && w->value<4 && (gSaveData->stageBits&(1ULL<<(56+w->value)))!=0;
    return 0;
}
extern void SpaceWish_StartFarewell(void);
extern void Port_AchievementWish(int);
static void Wish_Grant(const WishEntry *w){
    if(w->kind==1){
        int bit=Wish_CharBit(w->value);
        (*((gSaveData)->charaBits + (bit) / 64))|=(1LL << ((bit) % 64));
    }else if(w->kind==2)Save_AddMoney(w->value);
    else if(w->kind==3)gSaveData->stageBits|=1ULL<<(56+w->value);


}
/* Keep the existing weights among eligible dragons, excluding the last invocation. */
static int Wish_DrawDragon(int extended,int last,int roll){
    int weights[4]={40,20,20,20},count=extended?4:2,total=0,i;
    if(!extended)weights[0]=weights[1]=50;
    for(i=0;i<count;i++)if(i!=last)total+=weights[i];
    if(total<=0)return 0;
    roll%=total;if(roll<0)roll+=total;
    for(i=0;i<count;i++)if(i!=last){if(roll<weights[i])return i;roll-=weights[i];}
    return 0;
}
extern int Port_Setting(const char*,int);
extern void Port_SettingSave(const char*,int),Port_SettingsWrite(void);
static int Wish_PickDragon(int extended){
    int last=Port_Setting("wish_last_dragon",-1);
    int total=100;
    if(last>=0&&last<(extended?4:2))total-=extended?(last==0?40:20):50;
    int dragon=Wish_DrawDragon(extended,last,(int)Rand_Range(total));
    Port_SettingSave("wish_last_dragon",dragon);
    Port_SettingsWrite();
    return dragon;
}

static void Wish_Build(ShenWork *work){
    const char * __ptr32 __uptr preview=getenv("BT3_WISH_PREVIEW_DRAGON");
    if(preview && preview[0]>='0' && preview[0]<='3' && !preview[1])wishDragon=preview[0]-'0';
    else wishDragon=Wish_PickDragon((gSaveData->slot[8].flags&1)!=0);
    choice=0; confirmYes=0;
    work->dragon=wishDragon==3?2:wishDragon;
    work->wishMax=wishDragon==1?3:1;
    ShenScene_Init(work->dragon);

    ShenList_Build(&work->list,4);
    work->out=work->top=&work->list;
}
static void Wish_Input(ShenWork *work){
    int count=starts[wishDragon+1]-starts[wishDragon];
    const WishEntry * __ptr32 __uptr w=&wishes[starts[wishDragon]+choice];
    int repeat=gPad[0].gameRepeat,pressed=gPad[0].gamePressed;
    switch(work->state){
    case 0:
        if(repeat&(0x00000008|0x00000004)){
            choice=(choice+(repeat&0x00000008?count-1:1))%count;Snd_PlaySe(1,0);
        }else if(pressed&0x00000200){
            if(Wish_Owned(w)){Snd_PlaySe(1,7);break;}
            confirmYes=0;work->state=1;Snd_PlaySe(1,1);
        }
        break;
    case 1:
        if(repeat&(0x00000008|0x00000004|0x00000001|0x00000002)){confirmYes=!confirmYes;Snd_PlaySe(1,0);}
        else if((pressed&0x00000400)||((pressed&0x00000200)&&!confirmYes)){work->state=0;Snd_PlaySe(1,2);}
        else if(pressed&0x00000200){
            Wish_Grant(w);Port_AchievementWish((int)(w-wishes));work->granted++;work->state=2;
            Shen_Say(work,work->dragon==1?12:4);Snd_PlaySe(1,1);
        }
        break;
    case 2:
        if(pressed&(0x00000200|0x00000400)){
            if(work->granted==work->wishMax){
                Shen_Say(work,work->dragon==1?15:7);
                Flash_GotoLabel(work->flash,"fl_out",1);
                if(wishDragon==3)SpaceWish_StartFarewell();
                work->state=3;
            }else work->state=0;
            Snd_PlaySe(1,1);
        }
        break;
    }
}


static int spaceVoice, spaceIdleFrames, spacePrompted;
static unsigned spaceVoiceClock;

static int SpaceVoice_Active(const ShenWork *work) {
    return wishDragon==3;
}

static void SpaceVoice_Play(int cue) {
    char name[24];
    sprintf(name,"SUPER/%02d.ADX",cue);
    Adx_PlayFilePaused(ADX_CH_VOICE0,name,0x80,0);
    Adx_Resume(ADX_CH_VOICE0);
    spaceVoice=cue;
}

static void SpaceVoice_Say(int line) {
    static const int greetings[]={10,11,4}, grants[]={1,9,6}, farewells[]={2,3};
    if (line<=2) {
        spaceIdleFrames=spacePrompted=0;
        SpaceVoice_Play(greetings[spaceVoiceClock%3]);
    } else if (line==7) {
        SpaceVoice_Play(farewells[spaceVoiceClock%2]);
    } else {
        SpaceVoice_Play(grants[spaceVoiceClock%3]);
    }
}

static void SpaceVoice_Tick(ShenWork *work) {
    ++spaceVoiceClock;
    if (!SpaceVoice_Active(work)) return;
    if (spaceVoice && Voice_GetStat(0)==5) spaceVoice=0;
    if (work->state!=0 || !(work->flags&0x200) ||
        (gPad[0].gamePressed || gPad[0].gameRepeat)) {
        spaceIdleFrames=0;
    } else if (!spacePrompted && !spaceVoice && ++spaceIdleFrames>=900) {
        spacePrompted=1;
        SpaceVoice_Play(spaceVoiceClock%2 ? 5 : 7);
    }
}

void Shen_Say(ShenWork *work, s32 line) {
    if (SpaceVoice_Active(work)) SpaceVoice_Say(line);
    else if(wishDragon>=0) Voice_Play(0,0x85B7+line,0x80,0);
    else Voice_PlayWithSubtitle(0, 0x85B7, line);
    work->line = line;
}


s32 Shen_ClampCursor(s32 *cursor) {
    s32 max = 3;

    if (*cursor < 0) {
        *cursor = 0;
        return 1;
    }
    if (*cursor > max) {
        *cursor = max;
        return 1;
    }
    return 0;
}





const char gShenPlateFmt[] __attribute__((aligned(8))) = "mc_menu_plate_%d";


void Shen_PlayPlateOk(ShenWork *work) {
    FlashRef ref;
    char name[0x100];

    sprintf(name, gShenPlateFmt, work->cursor + 1);
    Flash_FindLabel(work->flash, 0, name, &ref);
    Flash_ClipGotoLabel(work->flash, &ref, "fl_ok");
}


void Shen_SetPlate(Flash *flash, s32 row, s32 on) {
    FlashRef ref;
    char name[0x100];

    sprintf(name, gShenPlateFmt, row + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void Shen_MoveCursor(ShenWork *work, s32 dir) {
    Shen_SetPlate(work->flash, work->cursor, 0);
    if (dir == 0) {
        work->cursor--;
    } else if (dir == 1) {
        work->cursor++;
    }
    if (Shen_ClampCursor(&work->cursor)) {
        if (dir == 0) {
            work->top = work->top->prev;
            Flash_GotoLabel(work->flash, "fl_list_down", 1);
            work->out = ShenList_Step(work->top, 4);
        } else if (dir == 1) {
            work->top = work->top->next;
            Flash_GotoLabel(work->flash, "fl_list_up", 1);
            work->out = ShenList_Step(work->top, -1);
        }
    }
    Shen_SetPlate(work->flash, work->cursor, 1);
    Snd_PlaySe(1, 0);
}


static inline void Shen_SetClipUv(Flash *flash, const char *parent, const char *name, FlashUv *uv) {
    FlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


void Shen_SetArrowUvs(Flash *flash) {
    FlashUv uv;

    uv.x1 = 0x20;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    uv.x0 = 0;
    Shen_SetClipUv(flash, "mc_yajirusi_up", "mc_yajirusi_icon_up", &uv);
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    Shen_SetClipUv(flash, "mc_yajirusi_down", "mc_yajirusi_icon_down", &uv);
}


void Shen_ScissorList(void) {
    Sprite_SetScissor(0, 0x200, 0x6A, 0x11E);
}


void Shen_ScissorFull(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


static inline s32 Shen_IsOwned(s32 kind, s32 n) {
    switch (kind) {
    case 0:
        return (u8)(gSaveData->item[n] & 1);
    case 1:
        return (s32)((gSaveData->stageBits >> n) & 1) != 0;
    case 2:
        return (s32)(((*((gSaveData)->charaBits + (n) / 64)) >> (n % 64)) & 1) != 0;
    case 3:
        return 0;
    }
    return 0;
}





const char gShenIconClip[] __attribute__((aligned(8))) = "mc_icon_play";
const char gShenTextClip[] __attribute__((aligned(8))) = "mc_menu_text_off";
# 516 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c"
static inline void Shen_FindClip(Flash *flash, const char *parent, const char *name, FlashRef *ref) {
    Flash_FindLabel(flash, parent, name, ref);
}

void Shen_DrawList(ShenWork *work) {
    char name[0x100];
    FlashRef ref;
    FlashUv uv;
    Flash * __ptr32 __uptr flash = work->flash;
    ShenNode * __ptr32 __uptr node;
    s32 i;

    Shen_SetArrowUvs(flash);
    node = work->top;
    for (i = 0; i < 5; i++) {
        sprintf(name, gShenPlateFmt, i + 1);
        switch (node->wish.kind) {
        case 0: {
            s32 idx = node->wish.id - 1;
            s32 cell;

            if (work->items[idx].type != 0) {
                cell = work->items[idx].type != 2 ? 2 : 1;
            } else {
                cell = 3;
            }
            uv.x0 = cell << 6;
            uv.y0 = 0;
            uv.x1 = (cell << 6) + 0x40;
            uv.y1 = 0x40;
            break;
        }
        case 1:
            uv.x0 = 0x40;
            uv.x1 = 0x80;
            uv.y0 = 0x40;
            uv.y1 = 0x80;
            break;
        case 2:
            uv.x0 = 0;
            uv.x1 = 0x40;
            uv.y0 = 0x40;
            uv.y1 = 0x80;
            break;
        case 3:
            uv.x0 = 0;
            uv.x1 = 0x40;
            uv.y0 = 0;
            uv.y1 = 0x40;
            break;
        }
        Shen_SetClipUv(flash, name, gShenIconClip, &uv);
        Flash_FindLabel(flash, name, gShenIconClip, &ref);
        Flash_ClipSetCallbackA(flash, &ref, Shen_ScissorList, 0);
        Flash_ClipSetCallbackB(flash, &ref, Shen_ScissorFull, 0);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetCallbackA(flash, &ref, Shen_ScissorList, 0);
        Flash_ClipSetCallbackB(flash, &ref, Shen_ScissorFull, 0);
        if (Shen_IsOwned(node->wish.kind, node->wish.id - 1)) {
            Flash_ClipSetColor(flash, &ref, 0x800000p-24f);
        } else {
            Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
        }
        Shen_FindClip(flash, name, gShenTextClip, &ref);
        {
            s32 no = node->no;
            s32 line;

            if (work->dragon == 1) {
                line = no + 4;
            } else {
                line = no;
                if (work->dragon == 2) {
                    line += 11;
                }
            }
            TextBox_AttachLine(flash, &ref, 0, 0, line, &work->box[i]);
        }
        if (i == 3) {
            node = work->out;
        } else {
            node = node->next;
        }
    }
}

                                                         ;


void Shen_SetupGetWin(ShenWork *work) {
    ShenWish * __ptr32 __uptr wish = &ShenList_Step(work->top, work->cursor)->wish;

    switch (wish->kind) {
    case 0:
        GetWin_Setup(2, wish->id - 1);
        break;
    case 1:
        GetWin_Setup(1, wish->id - 1);
        break;
    case 2:
        GetWin_Setup(0, wish->id - 1);
        break;
    case 3:
        GetWin_Setup(6, wish->id);
        break;
    }
}
# 641 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c"
static inline void ShenList_Fill(ShenNode *head, ShenWish *src, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        ShenList_Find(head, i)->wish = *src++;
    }
}

void Shen_BuildList(ShenWork *work, ShenWishFile *file) {
    s32 a;
    s32 b;
    s32 c;
    s32 r;
    ShenNode * __ptr32 __uptr list;

    if (gSaveData->slot[8].flags & 1) {
        a = 40;
        b = 60;
        c = 100;
    } else {
        a = 50;
        b = 100;
        c = 200;
    }
    r = Rand_Range(100);
    if (r >= b && r < c) {
        work->dragon = 2;
        work->wishMax = 1;
        ShenScene_Init(2);
        ShenList_Build(&work->list, 4);
        list = &work->list;
        ShenList_Fill(list, file->list2, 4);
        work->out = list;
    } else if (r >= a && r < b) {
        work->dragon = 1;
        work->wishMax = 3;
        ShenScene_Init(1);
        ShenList_Build(&work->list, 7);
        list = &work->list;
        ShenList_Fill(list, file->list1, 7);
        work->out = list;
    } else {
        work->dragon = 0;
        work->wishMax = 1;
        ShenScene_Init(0);
        ShenList_Build(&work->list, 4);
        list = &work->list;
        ShenList_Fill(list, file->list0, 4);
        work->out = list;
    }
    work->top = list;
}

                                                          ;


void Shen_Init(ShenWork *work, s32 section) {
    FlashTexRes * __ptr32 __uptr res = 0;
    s32 i;

    work->pack = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc12) + ((((u32 * __ptr32 __uptr )(gMenuArc12))[section] >> 2) << 2)));
    work->res = Sprite_Unpack(work->pack, 0, 0);

    Shen_DebugFile("host:data/test/shenron/sr_select_top_tex_PS2_.dbt");
    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[4] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    work->tex[0] = res->tex;
    work->tex[1] = res->tex + 0x40;
    work->tex[2] = res->tex + 0x40 * 2;
    work->tex[4] = res->tex + 0x40 * 3;
    work->tex[5] = res->tex + 0x40 * 4;
    work->tex[6] = res->tex + 0x40 * 5;
    work->tex[7] = res->tex + 0x40 * 6;
    work->tex[3] = 0;
    Shen_DebugFile("host:data/test/shenron/shenron_PS2_.fod");
    for (i = 0; i < 1; i++) {
        Flash_Create(&work->flash[i], ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[3] >> 2) << 2))), work->tex);
    }

    Shen_DebugFile("host:data/test/shenron/sr_select_top_title_JP_PS2_.dbt");
    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[5] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    Shen_DebugFile("host:data/test/shenron/if_title_line_PS2_.pak");
    IconWin_Init(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[8] >> 2) << 2))), res);

    Shen_DebugFile("host:data/test/shenron/shenron_msg_JP_PS2_.pak");
    work->msg = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[1] >> 2) << 2)));
    Shen_DebugFile("host:data/test/shenron/if_msg_window_PS2_.pak");
    MsgWin_Init4(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[9] >> 2) << 2))), work->msg, 0, work->unk5C);
    Shen_DebugFile("host:data/test/shenron/if_system_window_JP_PS2_.pak");
    Dialog_Init(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[10] >> 2) << 2))), work->msg, 0);
    Shen_DebugFile("host:data/test/shenron/reconfir_JP_PS2_.pak");
    ShenCfm_Init(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[6] >> 2) << 2))));
    Shen_DebugFile("host:data/test/shenron/zitem_parameter_PS2_.dat");
    work->items = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[7] >> 2) << 2)));
    Shen_DebugFile("host:data/test/shenron/get_window_JP_PS2_.pak");
    GetWin_Init(((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[11] >> 2) << 2))), 0);

    Shen_DebugFile("host:data/test/shenron/font_BattleTutorial_CC_JP_PS2_.pak");
    work->font = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[13] >> 2) << 2)));
    for (i = 0; i < 5; i++) {
        TextBox_Init(&work->box[i], work->font, 2);
        TextBox_SetRect(&work->box[i], 0, 0x200, 0x6A, 0x11E);
    }

    Shen_DebugFile("host:data/test/shenron/shenron_list_PS2_.dat");
    if(getenv("BT3_ESENCIA_INTERFACE")) Wish_Build(work);
    else Shen_BuildList(work, ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(work->res) + ((((u32 * __ptr32 __uptr )(work->res))[2] >> 2) << 2))));
    gSaveData->unlockFlags &= ~0x7F;
}


void Shen_Advance(ShenWork *work) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&work->flash[i]);
    }
}


# 1 "include/sys/color_fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/color_fade.h" 2
# 21 "include/sys/color_fade.h"
typedef struct ColorFade {
               s32 flags;
               u8 r;
               u8 g;
               u8 b;
               u8 a;
               s32 alpha;
               s32 step;
} ColorFade;

extern ColorFade gColorFade;

void ColorFade_Draw(void);
void ColorFade_Update(void);
void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
s32 ColorFade_IsInDone(void);
s32 ColorFade_IsOutDone(void);
s32 ColorFade_IsFadingIn(void);
s32 ColorFade_IsFadingOut(void);
# 763 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c" 2
extern ShenCfm * __ptr32 __uptr gShenCfm;
extern void Port_EsenciaWishFrame(int phase, int granted, int total, int fade);
typedef struct {
    s32 kind, id, owned;
    u16 name[64];
} ShenEsenciaRow;
extern void Port_EsenciaWishRows(const ShenEsenciaRow *rows, int cursor);
static s32 sEsenciaWish;

static void Shen_PublishRows(const ShenWork *work) {
    ShenEsenciaRow rows[4] = {0};
    const ShenNode * __ptr32 __uptr node = work->top;
    const u32 * __ptr32 __uptr font = work->font;
    s32 i;
    for (i = 0; i < 4; ++i, node = node->next) {
        s32 line = node->no + (work->dragon == 1 ? 4 : work->dragon == 2 ? 11 : 0);
        u32 offset = font[line + 1] & ~3u;
        const u16 * __ptr32 __uptr name = (const u16 * __ptr32 __uptr )((const u8 * __ptr32 __uptr )font + offset);
        s32 j = 0;
        rows[i].kind = node->wish.kind;
        rows[i].id = node->wish.id;
        rows[i].owned = Shen_IsOwned(node->wish.kind, node->wish.id - 1);
        if (*name == 0xfeff) ++name;
        while (j < 63 && *name >= 32) rows[i].name[j++] = *name++;
    }
    Port_EsenciaWishRows(rows, work->cursor);
}

static void Shen_PublishEsencia(const ShenWork *work) {
    s32 phase = 0;
    if (!sEsenciaWish) return;
    if(wishDragon>=0){
        int visible=(work->flags&0x001)&&!(work->flags&0x002);
        int phase=!visible?0:work->state==1?3:work->state==2?4:
            work->state==0&&(work->flags&0x200)?2:1;
        int owned=0;
        for(int i=starts[wishDragon];i<starts[wishDragon+1];i++)if(Wish_Owned(&wishes[i]))owned|=1<<(i-starts[wishDragon]);
        int talking=(work->flags&0x100)&&Voice_GetStat(0)!=5;
        Port_WishView(wishDragon,choice,phase,confirmYes,owned,work->wishMax-work->granted,talking?(wishDragon==3?spaceVoice:work->line):-1);
        Port_EsenciaWishFrame(phase,work->granted,work->wishMax,gColorFade.a);
        return;
    }
    if ((work->flags & 0x001) && !(work->flags & 0x002)) {
        phase = 1;
        if (work->state == 1) {
            phase = gShenCfm->detail ? 5 : 3;
        } else if (work->state == 2) {
            phase = GetWin_IsAnimating() ? 1 : 4;
        } else if (work->state == 0 && (work->flags & 0x200)) {
            phase = 2;
            Shen_PublishRows(work);
        }
    }
    ({ __auto_type __r2l1 = (gColorFade.a); __auto_type __r2l2 = (work->wishMax); __auto_type __r2l3 = (work->granted); __auto_type __r2l4 = (phase | ((SpaceVoice_Active(work) && work->line>=0 ? spaceVoice : 0)<<16)); Port_EsenciaWishFrame(__r2l4, __r2l3, __r2l2, __r2l1); });
}



void Shen_Draw(ShenWork *work) {
    s32 i;

    if (!(work->flags & 0x001)) {
        if (ShenScene_GetState() == 1) {
            work->flags |= 0x001 | 0x008;
        }
    } else if (work->flags & 0x008) {
        IconWin_Open();
        MsgWin_Open();
        work->flags ^= 0x008;
    }
    if(wishDragon<0) Shen_DrawList(work);
    ShenScene_Update();
    for (i = 0; i < 1; i++) {

        if (!sEsenciaWish)

        Flash_Draw(&work->flash[i]);
    }

    if (!sEsenciaWish)

    IconWin_Draw();
    GetWin_Draw();
    if (wishDragon<0) MsgWin_Draw(0, 0, work->line);
    ShenCfm_Draw();
    Dialog_Draw(0);
}


void Shen_Term(ShenWork *work) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Destroy(&work->flash[i]);
    }
    ShenList_Free(&work->list);
    ShenCfm_Term();
    IconWin_Term();
    Dialog_Term();
    MsgWin_Term();
    ShenScene_Term();
    GetWin_Term();
    if (work->res != 0) {
        Heap_Free(work->res);
        work->res = 0;
    }
}


static inline s32 Shen_PressedOk(void) {
    if (gPad[0].gamePressed & 0x00000200) {
        Snd_PlaySe(1, 1);
        return 1;
    }
    return 0;
}






s32 Shen_UpdateTalk(ShenWork *work) {
    if (!(work->flags & 0x100)) {
        s32 line = Rand_Range(2);

        if (work->dragon != 1) {
            if (line == 1) {
                line = 2;
            }
        }
        Shen_Say(work, work->dragon == 1 ? line + 8 : line);
        work->flags |= 0x100;
    } else if (work->line == (work->dragon == 1 ? 8 : 0) || work->line == (work->dragon == 1 ? 9 : 1)
        || work->line == (work->dragon == 1 ? 10 : 2)) {
        if (Voice_GetStat(0) == 5 || Shen_PressedOk()) {
            Flash_Play(work->flash, 1);
        }
        if (!(work->flags & 0x200)) {
            if (work->flash[0].unk0[2] & 2) {
                Shen_SetPlate(work->flash, work->cursor, 1);
                work->flags |= 0x200;
            }
        }
        return 0;
    } else if (work->line == (work->dragon == 1 ? 15 : 7) && !(work->flags & 0x400)) {
        if (Voice_GetStat(0) == 5 || Shen_PressedOk()) {
            MsgWin_Close();
            IconWin_Close();
            work->timer = 40;
            work->line = -1;
            work->flags |= 0x400;
        }
    } else if (work->flags & 0x400) {
        work->timer--;
        if (work->timer == -1) {
            ShenScene_SetState(3);
            work->flags ^= 0x400;
        }
    } else {
        return 0;
    }
    return 1;
}


void Shen_Update(ShenWork *work) {
    s32 ready;
    ShenWish * __ptr32 __uptr wish;

    if (work->flags & 0x002) {
        return;
    }
    ready = ShenScene_GetState();
    if (ready != 1) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (GetWin_IsAnimating()) {
        return;
    }
    SpaceVoice_Tick(work);
    if (Shen_UpdateTalk(work)) {
        return;
    }
    if (!(work->flash[0].unk0[2] & 2)) {
        return;
    }
    if(wishDragon>=0){if(work->flags & 0x200)Wish_Input(work);return;}
    switch (work->state) {
    case 0:
        if (gPad[0].gameRepeat & 0x00000008) {
            Shen_MoveCursor(work, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            Shen_MoveCursor(work, 1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            s32 kind = ShenList_StepWish(work->top, work->cursor)->kind;
            s32 id = ShenList_StepWish(work->top, work->cursor)->id - 1;

            work->state = 1;
            Shen_PlayPlateOk(work);
            ShenCfm_Open(kind, id);
            Snd_PlaySe(1, 1);
        }
        break;
    case 1:
        if (ShenCfm_Update(&work->answer)) {
            switch (work->answer) {
            case 0: {
                s32 line;

                work->granted++;
                work->state = 2;
                work->flags |= 0x040;
                ShenCfm_Close();
                Shen_SetupGetWin(work);
                GetWin_Open();
                wish = ShenList_StepWish(work->top, work->cursor);
                line = Rand_Range(2);
                if (line == 0) {
                    line = 2;
                }
                Shen_Say(work, work->dragon == 1 ? line + 11 : line + 3);
                switch (wish->kind) {
                case 0:
                    Save_AddItem(wish->id - 1);
                    break;
                case 1:
                    gSaveData->stageBits |= 1LL << (wish->id - 1);
                    break;
                case 2:
                    (*((gSaveData)->charaBits + (wish->id - 1) / 64)) |= (1LL << ((wish->id - 1) % 64));
                    break;
                case 3:
                    Save_AddMoney(wish->id);
                    break;
                }
                break;
            }
            case 1:
                work->state = 0;
                ShenCfm_Close();
                break;
            }
        }
        break;
    case 2:
        if ((*(u64 * __ptr32 __uptr )&gPad[0].gameHeld & ((u64)(0x00000200 | 0x00000400) << 32))) {
            ShenWish * __ptr32 __uptr got = ShenList_StepWish(work->top, work->cursor);

            if (got->kind == 2 && got->id == 0xA0 && !Shen_IsOwned(got->kind, got->id)) {
                (*((gSaveData)->charaBits + (got->id) / 64)) |= (1LL << ((got->id) % 64));
                GetWin_Setup(0, got->id);
                GetWin_Next();
            } else {
                GetWin_Close();
                if (work->wishMax == work->granted) {
                    Shen_Say(work, work->dragon == 1 ? 15 : 7);
                    Flash_GotoLabel(work->flash, "fl_out", 1);
                    work->state = 3;
                } else {
                    work->state = 0;
                }
            }
            Snd_PlaySe(1, 1);
        }
        break;
    }
}


s32 Shen_UpdateExit(ShenWork *work) {
    if (ShenScene_GetState() == 2 && !(work->flags & 0x002)) {
        work->flags |= 0x002;
    }
    if (work->flags & 0x002) {
        if (!(work->flags & 0x004)) {
            work->flags |= 0x004;
            work->unk398 = 30;
            ColorFade_StartOut(0, 0, 0, 20);
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            if (work->result == 0) {
                Bgm_FadeOutStep();
            }
        } else {
            return 1;
        }
    }
    return 0;
}







s32 Shen_Run(s32 section) {
    ShenWork work;

    memset(&work, 0, sizeof(ShenWork));

    sEsenciaWish = getenv("BT3_ESENCIA_INTERFACE") != 0;

    spaceVoice=spaceIdleFrames=spacePrompted=0;
    Shen_Init(&work, section);
    ColorFade_StartIn(0, 0, 0, 20);
    for (;;) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        Shen_Advance(&work);
        Shen_Draw(&work);
        ColorFade_Draw();

        Shen_PublishEsencia(&work);

        extern int SpaceWish_HasHalfFrame(void);
        extern void SpaceWish_DrawHalfFrame(void);
        int split=SpaceWish_HasHalfFrame();
        Gfx_EndFrame(split?1:2);
        if(split){
            Dma_Flush();
            SpaceWish_DrawHalfFrame();
            ColorFade_Draw();
            Gfx_EndFrame(1);
        }
        Dma_Flush();
        File_Stub264D90();
        if (Shen_UpdateExit(&work)) {
            break;
        }
        Shen_Update(&work);
    }

    Port_EsenciaWishFrame(0, 0, 0, 0);
    wishDragon=-1; Port_WishView(-1,0,0,0,0,0,-1);
    sEsenciaWish = 0;

    Shen_Term(&work);
    Dma_ResetBuffers();
    return work.result;
}



s32 gPortStoryWishFilm;
void Port_StoryWishScene(void){
    s32 f,ready=0;extern void Port_StorySubtitle(int,int,int);
    gPortStoryWishFilm=1;Bgm_Play(0x10B18);ShenScene_Init(0);ColorFade_StartIn(0,0,0,20);
    for(f=0;f<1800;f++){
        Gfx_BeginFrame();Pad_Update();ColorFade_Update();Snd_Update();ShenScene_Update();ColorFade_Draw();Gfx_EndFrame(2);Dma_Flush();File_Stub264D90();
        if(ShenScene_GetState()==1){
            if(++ready==1)Port_StorySubtitle(5,1,1);
            if(ready>=210){Port_StorySubtitle(-1,0,0);ShenScene_SetState(3);}
        }
        if(ShenScene_GetState()==2)break;
    }
    Port_StorySubtitle(-1,0,0);ShenScene_Term();gPortStoryWishFilm=0;Dma_ResetBuffers();
}
