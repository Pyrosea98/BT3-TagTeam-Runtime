# 1 "/src/port/build/gen/src/src/battle/view_b.c"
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
# 1 "/src/port/build/gen/src/src/battle/view_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/view_b.c" 2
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
# 3 "/src/port/build/gen/src/src/battle/view_b.c" 2
# 1 "include/battle/view_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/view_b.h" 2
# 29 "include/battle/view_b.h"
typedef struct TextBoxDraw {
               s32 align;
               u16 * __ptr32 __uptr str;
               s32 x;
               s32 y;
               f32 scaleX;
               f32 scaleY;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 noFlush;
               s32 spacingX;
               s32 spacingY;
} TextBoxDraw;

typedef struct TextBoxFull {
               s32 flags;
               void * __ptr32 __uptr text;
               s32 unk8;
               s32 x;
               s32 y;
               s32 lineY[5];
               s32 maxW;
               s32 maxH;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 spacingX;
               s32 spacingY;
               TextBoxDraw draw;
} TextBoxFull;


typedef struct TextBoxClipProp {
               u8 unk0[0x38];
               f32 x;
               f32 unk3C[2];
               f32 y;
               f32 unk48[3];
               f32 mul[4];
               s16 add[4];
} TextBoxClipProp;

struct TextBox;
struct Flash;
struct FlashRef;

void TextBox_SetMaxWidth(struct TextBox *box, s32 w);
void TextBox_SetMaxHeight(struct TextBox *box, s32 h);
void TextBox_SetMaxSize(struct TextBox *box, s32 w, s32 h);
void TextBox_SetLineOffsets(struct TextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
void TextBox_SetSpacing(struct TextBox *box, s32 x, s32 y);
s32 TextBox_DrawClip(TextBoxDraw *draw, TextBoxClipProp *prop);
void TextBox_AttachLine(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, s32 line, struct TextBox *box);
void TextBox_AttachString(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, u16 *str, struct TextBox *box);
# 93 "include/battle/view_b.h"
typedef struct ChrTblEntry {
               s32 aiType;
               s32 unk4;
               u16 flags;
               u16 costumes;
               u16 cost;
               u16 baseLevel;
               s32 exp[7];
               u8 link[4];
               f32 targetY;
               f32 dist;
               u8 unk38[4];
} ChrTblEntry;
# 121 "include/battle/view_b.h"
typedef struct ItemTblEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[8];
               s16 stat[4];
               s32 flags;
               s32 ability[4];
} ItemTblEntry;


typedef struct ChrTblFile {
               u32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ChrTblFile;


typedef struct ItemSetStats {
               s32 stat[4];
               s32 aiType;
} ItemSetStats;

s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
s32 ChrTbl_GetCost(s32 chara);
s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec);
s32 ChrTbl_GetExp(s32 chara, s32 slot);
s32 ChrTbl_GetMaxExp(s32 chara);
s32 ItemSet_Fit(u16 *ids, ItemTblEntry *table, s32 capacity, s32 *used);
void ItemSet_GetBonus(u16 *ids, ItemTblEntry *table, s32 *out);
void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara);
void ItemSet_GetStatsList(s32 *ids, s32 count, s32 *stats, s32 *ability);
s32 ItemTbl_CanEquip(s32 item, s32 chara, ItemTblEntry *table);
s32 ItemTbl_GetClass(s32 item, ItemTblEntry *table);






typedef struct LipSync {
               s32 active;
               u8 * __ptr32 __uptr keys;
               u16 index;
               u16 count;
               f32 time;
               f32 length;
} LipSync;




typedef struct LipPackEntry {
               u32 ofs[2];
} LipPackEntry;

typedef struct LipPack {
               u32 unk0;
               LipPackEntry line[1];
} LipPack;







typedef struct ProgressTeam {
               s32 unk0;
               s32 chara[2][5];
} ProgressTeam;


typedef struct MenuUtilProgress {
                u8 unk0[0x14];
                s32 flags;
                u8 unk18[0xC];
                s32 demoPick;
                u8 unk28[0x69C - 0x28];
                ProgressTeam team[7];
                u8 unk7D0[0x2C];
} MenuUtilProgress;
# 215 "include/battle/view_b.h"
void Voice_PlayWithSubtitle(LipPack *pack, s32 base, s32 line);
void Voice_StopWithLip(void);
void SndOpt_Apply(void);
void Progress_ClearTeams(void);
s32 ChrTbl_IsRelated(s32 a, s32 b);
s32 CpuLevel_FromSetting(u32 setting);
s32 CpuLevel_ToSetting(s32 level);
void Demo_SetupBattle(void);
s32 MenuUtil_ClassifyId(s32 id);
void Text_FindBullet(u8 *text, s32 line, u16 * __ptr32 __uptr *out);
void Text_PutNumber(u16 *dst, u32 value);
void LipSync_Start(u8 *data);
void LipSync_Update(void);
s32 LipSync_IsOpen(void);
void LipSync_Clear(void);
# 244 "include/battle/view_b.h"
struct ShenSeq;


typedef struct ShenSeq {
               s32 step;
               s32 seStep;
               void * __ptr32 __uptr cam;
               void * __ptr32 __uptr cams[2];
               s32 camIdx;
               s32 (* __ptr32 __uptr fn)(struct ShenSeq *seq);
               s32 state;
} ShenSeq;


typedef struct ShenActor {
               s32 unk0[2];
               s32 id;
               u8 * __ptr32 __uptr obj;
               s32 ramp[6];
} ShenActor;


typedef struct ShenJob {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct ShenJob *job);
               s32 state;
} ShenJob;

typedef struct ShenScene {
               ShenJob job;
               ShenActor actor[2];
               ShenSeq seq;
               s32 dragon;
               f32 time;
               s32 frame;
} ShenScene;

s32 ShenScene_StepSeq(ShenSeq *seq);
s32 ShenScene_StepLoad(ShenJob *job);
void ShenScene_InitCams(ShenSeq *seq);
s32 ShenScene_NextCam(ShenSeq *seq);
s32 ShenScene_IsCamEnd(void);
s32 ShenScene_RunSeq(void);
void ShenScene_StartSeq(void);
void ShenScene_Nop(void);
s32 ShenScene_GetState(void);
void ShenScene_SetState(s32 state);
void ShenScene_Nop2(void);
s32 ShenScene_Update(void);
void ShenScene_Init(s32 dragon);
void ShenScene_Term(void);
# 4 "/src/port/build/gen/src/src/battle/view_b.c" 2
# 15 "/src/port/build/gen/src/src/battle/view_b.c"
extern void Flash_ClipSetCallbackC(Flash *flash, FlashRef *ref, void *fn, void *arg);
extern f32 Flash_ClipGetAlpha(Flash *flash, FlashRef *ref);
extern void Gfx_AddDefaultEnv(void);

extern void Font_FlushAll(void);
extern s32 Font_GetWidth(u16 *str);
extern s32 Font_GetHeight(u16 *str);
extern s32 Font_CountLines(u16 *str);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetScaleXY(f32 sx, f32 sy);
extern void Font_SetAlign(s32 align);
extern void Font_SetShadowMode(s32 mode);
extern void Font_SetShadowColor(u32 color);
extern void Font_SetShadowOffset(s32 x, s32 y);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetClip(s32 x0, s32 y0, s32 x1, s32 y1);
extern void Font_SetSpacing(s32 x, s32 y);




void TextBox_SetMaxWidth(TextBox *box, s32 w) {
    ((TextBoxFull * __ptr32 __uptr )(box))->maxW = w;
    ((TextBoxFull * __ptr32 __uptr )(box))->flags |= 8;
}


void TextBox_SetMaxHeight(TextBox *box, s32 h) {
    ((TextBoxFull * __ptr32 __uptr )(box))->maxH = h;
    ((TextBoxFull * __ptr32 __uptr )(box))->flags |= 0x10;
}


void TextBox_SetMaxSize(TextBox *box, s32 w, s32 h) {
    TextBox_SetMaxWidth(box, w);
    TextBox_SetMaxHeight(box, h);
}


void TextBox_SetLineOffsets(TextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5) {
    ((TextBoxFull * __ptr32 __uptr )(box))->flags |= 0x20;
    ((TextBoxFull * __ptr32 __uptr )(box))->lineY[0] = y1;
    ((TextBoxFull * __ptr32 __uptr )(box))->lineY[1] = y2;
    ((TextBoxFull * __ptr32 __uptr )(box))->lineY[2] = y3;
    ((TextBoxFull * __ptr32 __uptr )(box))->lineY[3] = y4;
    ((TextBoxFull * __ptr32 __uptr )(box))->lineY[4] = y5;
}


void TextBox_SetSpacing(TextBox *box, s32 x, s32 y) {
    ((TextBoxFull * __ptr32 __uptr )(box))->flags |= 0x40;
    ((TextBoxFull * __ptr32 __uptr )(box))->spacingX = x;
    ((TextBoxFull * __ptr32 __uptr )(box))->spacingY = y;
}
# 93 "/src/port/build/gen/src/src/battle/view_b.c"
static inline u8 TextBox_ClampByte(s32 c) {
    return c < 0 ? 0 : (c > 0xFF ? 0xFF : c);
}




s32 TextBox_DrawClip(TextBoxDraw *draw, TextBoxClipProp *prop) {
    u32 shadow;

    if (prop != 0) {
        draw->x = (f32)draw->x + prop->x;
        draw->y = (f32)draw->y + prop->y;
        (draw->color[0]) = TextBox_ClampByte((s32)((f32)(draw->color[0]) * (prop->mul[0])) + (prop->add[0]));
        (draw->color[1]) = TextBox_ClampByte((s32)((f32)(draw->color[1]) * (prop->mul[1])) + (prop->add[1]));
        (draw->color[2]) = TextBox_ClampByte((s32)((f32)(draw->color[2]) * (prop->mul[2])) + (prop->add[2]));
        (draw->color[3]) = TextBox_ClampByte((s32)((f32)(draw->color[3]) * (prop->mul[3])) + (prop->add[3]));
        (draw->shadow[0]) = TextBox_ClampByte((s32)((f32)(draw->shadow[0]) * (prop->mul[0])) + (prop->add[0]));
        (draw->shadow[1]) = TextBox_ClampByte((s32)((f32)(draw->shadow[1]) * (prop->mul[1])) + (prop->add[1]));
        (draw->shadow[2]) = TextBox_ClampByte((s32)((f32)(draw->shadow[2]) * (prop->mul[2])) + (prop->add[2]));
        (draw->shadow[3]) = TextBox_ClampByte((s32)((f32)(draw->shadow[3]) * (prop->mul[3])) + (prop->add[3]));
    }
    if (draw->color[3] != 0) {
        shadow = (draw->shadow[0] | (draw->shadow[2] << 16)) | ((draw->shadow[3] << 24) | (draw->shadow[1] << 8));
        Font_PushStyle();
        Font_SetAlign(draw->align);
        Font_SetScaleXY(draw->scaleX, draw->scaleY);
        Font_SetColorRGBA(draw->color[0], draw->color[1], draw->color[2], draw->color[3]);
        Font_SetShadowMode(2);
        Font_SetShadowOffset(1, 2);
        Font_SetShadowColor(shadow);
        Font_SetClip(draw->clip[0], draw->clip[1], draw->clip[2], draw->clip[3]);
        Font_SetSpacing(draw->spacingX, draw->spacingY);
        Font_PrintAt(draw->x, draw->y, draw->str);
        Font_PopStyle();
        if (draw->noFlush != 1) {
            Font_FlushAll();
            Gfx_AddDefaultEnv();
        }
    }
}
# 232 "/src/port/build/gen/src/src/battle/view_b.c"
void TextBox_AttachLine(Flash *flash, FlashRef *ref, s32 x, s32 y, s32 line, TextBox *box) {
    s32 size;
    s32 ofs[2];
    f32 scale[2];
    f32 alpha;
    u16 * __ptr32 __uptr str;

    if (line < 0 || ref->id < 0) {
        Flash_ClipSetCallbackC(flash, ref, 0, 0);
        return;
    }

    ofs[1] = 0; ofs[0] = 0; alpha = Flash_ClipGetAlpha(flash, ref); str = (u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )((TextBoxFull * __ptr32 __uptr )(box))->text + ((((u32 * __ptr32 __uptr )((TextBoxFull * __ptr32 __uptr )(box))->text)[line + 1] >> 2) << 2)); if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 8) { size = Font_GetWidth(str); if (((TextBoxFull * __ptr32 __uptr )(box))->maxW < size) { scale[0] = (f32)((TextBoxFull * __ptr32 __uptr )(box))->maxW / (f32)size; } else { scale[0] = 0x800000p-23f; } } else { scale[0] = 0x800000p-23f; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x10) { size = Font_GetHeight(str); if (((TextBoxFull * __ptr32 __uptr )(box))->maxH < size) { scale[1] = (f32)((TextBoxFull * __ptr32 __uptr )(box))->maxH / (f32)size; } else { scale[1] = 0x800000p-23f; } } else { scale[1] = 0x800000p-23f; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x20) { switch (Font_CountLines(str)) { case 1: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[0]; break; case 2: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[1]; break; case 3: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[2]; break; case 4: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[3]; break; case 5: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[4]; break; } } ((TextBoxFull * __ptr32 __uptr )(box))->draw.x = ofs[0] + ((TextBoxFull * __ptr32 __uptr )(box))->x + x; ((TextBoxFull * __ptr32 __uptr )(box))->draw.y = ofs[1] + ((TextBoxFull * __ptr32 __uptr )(box))->y + y; ((TextBoxFull * __ptr32 __uptr )(box))->draw.scaleX = scale[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.scaleY = scale[1]; if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 2) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[0] = ((TextBoxFull * __ptr32 __uptr )(box))->color[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[1] = ((TextBoxFull * __ptr32 __uptr )(box))->color[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[2] = ((TextBoxFull * __ptr32 __uptr )(box))->color[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[3] = (u32)(((TextBoxFull * __ptr32 __uptr )(box))->color[3] * alpha); } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[0] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[1] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[2] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[3] = (u32)(alpha * 0x800000p-16f); } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 4) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[0] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[1] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[2] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[3] = (u32)(((TextBoxFull * __ptr32 __uptr )(box))->shadow[3] * alpha); } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[0] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[1] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[2] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[3] = (u32)(alpha * 0x800000p-17f); } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 1) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[0] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[1] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[2] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[3] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[3]; } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[2] = 0x1FF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[3] = 0x1BF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[0] = 0; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[1] = 0; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x40) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingX = ((TextBoxFull * __ptr32 __uptr )(box))->spacingX; ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingY = ((TextBoxFull * __ptr32 __uptr )(box))->spacingY; } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingX = 0; ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingY = 0; } ((TextBoxFull * __ptr32 __uptr )(box))->draw.str = str; Flash_ClipSetCallbackC(flash, ref, TextBox_DrawClip, &((TextBoxFull * __ptr32 __uptr )(box))->draw);

}


void TextBox_AttachString(Flash *flash, FlashRef *ref, s32 x, s32 y, u16 *str, TextBox *box) {
    s32 size;
    s32 ofs[2];
    f32 scale[2];
    f32 alpha;

    if (ref->id < 0) {
        Flash_ClipSetCallbackC(flash, ref, 0, 0);
        return;
    }

    ofs[1] = 0; ofs[0] = 0; alpha = Flash_ClipGetAlpha(flash, ref); if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 8) { size = Font_GetWidth(str); if (((TextBoxFull * __ptr32 __uptr )(box))->maxW < size) { scale[0] = (f32)((TextBoxFull * __ptr32 __uptr )(box))->maxW / (f32)size; } else { scale[0] = 0x800000p-23f; } } else { scale[0] = 0x800000p-23f; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x10) { size = Font_GetHeight(str); if (((TextBoxFull * __ptr32 __uptr )(box))->maxH < size) { scale[1] = (f32)((TextBoxFull * __ptr32 __uptr )(box))->maxH / (f32)size; } else { scale[1] = 0x800000p-23f; } } else { scale[1] = 0x800000p-23f; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x20) { switch (Font_CountLines(str)) { case 1: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[0]; break; case 2: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[1]; break; case 3: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[2]; break; case 4: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[3]; break; case 5: ofs[1] += ((TextBoxFull * __ptr32 __uptr )(box))->lineY[4]; break; } } ((TextBoxFull * __ptr32 __uptr )(box))->draw.x = ofs[0] + ((TextBoxFull * __ptr32 __uptr )(box))->x + x; ((TextBoxFull * __ptr32 __uptr )(box))->draw.y = ofs[1] + ((TextBoxFull * __ptr32 __uptr )(box))->y + y; ((TextBoxFull * __ptr32 __uptr )(box))->draw.scaleX = scale[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.scaleY = scale[1]; if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 2) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[0] = ((TextBoxFull * __ptr32 __uptr )(box))->color[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[1] = ((TextBoxFull * __ptr32 __uptr )(box))->color[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[2] = ((TextBoxFull * __ptr32 __uptr )(box))->color[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[3] = (u32)(((TextBoxFull * __ptr32 __uptr )(box))->color[3] * alpha); } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[0] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[1] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[2] = 0xFF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.color[3] = (u32)(alpha * 0x800000p-16f); } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 4) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[0] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[1] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[2] = ((TextBoxFull * __ptr32 __uptr )(box))->shadow[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[3] = (u32)(((TextBoxFull * __ptr32 __uptr )(box))->shadow[3] * alpha); } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[0] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[1] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[2] = 0x20; ((TextBoxFull * __ptr32 __uptr )(box))->draw.shadow[3] = (u32)(alpha * 0x800000p-17f); } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 1) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[0] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[0]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[1] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[1]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[2] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[2]; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[3] = ((TextBoxFull * __ptr32 __uptr )(box))->clip[3]; } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[2] = 0x1FF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[3] = 0x1BF; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[0] = 0; ((TextBoxFull * __ptr32 __uptr )(box))->draw.clip[1] = 0; } if (((TextBoxFull * __ptr32 __uptr )(box))->flags & 0x40) { ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingX = ((TextBoxFull * __ptr32 __uptr )(box))->spacingX; ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingY = ((TextBoxFull * __ptr32 __uptr )(box))->spacingY; } else { ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingX = 0; ((TextBoxFull * __ptr32 __uptr )(box))->draw.spacingY = 0; } ((TextBoxFull * __ptr32 __uptr )(box))->draw.str = str; Flash_ClipSetCallbackC(flash, ref, TextBox_DrawClip, &((TextBoxFull * __ptr32 __uptr )(box))->draw);

}
