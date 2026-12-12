# 1 "/src/src/battle/view_a_c.c"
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
# 1 "/src/src/battle/view_a_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/view_a_c.c" 2

extern int Port_TournamentActive(void);
extern void Port_TournamentDraw(void *flash,const char *selected);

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
# 7 "/src/src/battle/view_a_c.c" 2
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
# 8 "/src/src/battle/view_a_c.c" 2






extern void *memset(void *dst, s32 c, u32 n);

extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Flash_Create(Flash *flash, void *data, void *tex);
extern void Flash_Destroy(Flash *flash);
extern void Flash_Advance(Flash *flash);
extern void Flash_Draw(Flash *flash);
extern void Flash_Play(Flash *flash, s32 arg);
extern void Flash_GotoLabel(Flash *flash, char *label, s32 arg);


IconWin * __ptr32 __uptr gIconWin = 0;


void IconWin_Init(u32 *pack, FlashTexRes *icons) {
    FlashTexRes * __ptr32 __uptr res = 0;

    gIconWin = Heap_Alloc(sizeof(IconWin), 0x20, 0, 2);
    memset(gIconWin, 0, sizeof(IconWin));

    res = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[1] >> 2) << 2)));
    Res_RelocateOffsets(&res, res, res);
    gIconWin->tex[1] = res->tex;
    gIconWin->tex[0] = res->tex + 0x40;
    gIconWin->tex[3] = res->tex + 0x40 * 2;
    gIconWin->tex[2] = icons->tex;
    gIconWin->tex[4] = icons->tex + 0x40;
    gIconWin->icons = icons;

    Flash_Create(&gIconWin->flash, ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[2] >> 2) << 2))), gIconWin->tex);
    Flash_Play(&gIconWin->flash, 1);
}


void IconWin_Term(void) {
    Flash_Destroy(&gIconWin->flash);
    if (gIconWin != 0) {
        Heap_Free(gIconWin);
        gIconWin = 0;
    }
}


void IconWin_Draw(void) {
    s32 i;

    Flash_Advance(&gIconWin->flash);

    for (i = 0; i < 1; i++) {

        if(Port_TournamentActive()) Port_TournamentDraw(&gIconWin->flash,0);
        else

        Flash_Draw(&gIconWin->flash);
    }
}


void IconWin_Open(void) {
    Flash_GotoLabel(&gIconWin->flash, "fl_in", 1);
}


void IconWin_Close(void) {
    Flash_GotoLabel(&gIconWin->flash, "fl_out", 1);
}






void IconWin_PortHideWords(void) {
    gIconWin->tex[4] = 0;
    gIconWin->tex[2] = 0;
}


void IconWin_SetIcon(s32 icon) {
    if (gIconWin->icons != 0) {
        gIconWin->tex[4] = gIconWin->icons->tex + icon * 0x40 + 0x40;
    }
}
