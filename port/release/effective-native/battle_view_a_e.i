# 1 "/src/port/build/gen/src/src/battle/view_a_e.c"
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
# 1 "/src/port/build/gen/src/src/battle/view_a_e.c" 2

# 1 "port/include/plat_beta8.h" 1






int Port_Beta8CostumeSelectable(int,int);
int Port_Beta8NextCostume(int,int,int,int);
int Port_Beta8CostumeCount(int chara,int *costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind);

int Port_Beta8VoiceFileId(int chara,int language);
int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id);
int Port_Beta8CharacterForModel(int file_id);
int Port_Beta8PortraitFileId(int chara,int costume);
int Port_Beta8PortraitResolve(int chara,int costume,int legacy_id);
int Port_Beta8HasCharacter(int chara);
int Port_Beta8HasEntry(int chara);
int Port_Beta8SizeClass(int chara,int costume);
int Port_Beta8HasParam(int chara);
int Port_Beta8IsTransform(int source, int target);
int Port_Beta8IsAnyTransform(int target);
int Port_Beta8MemberFileId(int chara,int side);
void *Port_Beta8LoadSmallPortrait(int chara,int costume);
void Port_Beta8FreeSmallPortrait(void *data);
void *Port_Beta8LoadChipBundle(int chara);
void Port_Beta8FreeChipBundle(void *data);
int Port_Beta8StockAlias(int chara);
void Port_Beta8PowerIdentity(int *chara,int *costume);
int Port_Beta8FormAllowed(int base,int costume,int target);
int Port_Beta8FormList(int id, int *out, int max);
int Port_Beta8PatchFormParam(int chara, void *param);
int Port_Beta8FormTarget(int source, int target);
int Port_Beta8FormSlotTarget(int source, int slot, int target);
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity);
void Port_Beta8PatchPowerText(void *section);
void Port_Beta8ApplyMemberStats(void *rows,int count);
int Port_Beta8UsesMemberStats(int chara);
int Port_Beta8EffectTier(int chara);
float Port_Beta8AuraMultiplier(int chara);
void Port_Beta8ChargeReset(void);
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging);
float Port_Beta8ChargeScale(int obj);
int Port_Beta8Ssj4Object(int obj);
void Port_Beta8Ssj4Load(int obj,int chara,void*param);
void Port_Beta8Ssj4TraceAura(int obj,int flags);
int Port_Beta8CostumeIdentity(int,int);
int Port_Beta8SelectFormOwner(int);
int Port_Beta8HasFormPolicy(int,int);
void Port_Beta8PatchCostumeFormParam(int,int,void*);
int Port_Beta8CostumeFormTarget(int,int,int);
int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
int Port_Beta8TransformCostume(int,int,int);

const char *Port_Beta8DragonName(int);
void Port_Beta8PatchDragonNames(void*);
int Port_Beta8ExtraFormField(int,int,int,int);
# 3 "/src/port/build/gen/src/src/battle/view_a_e.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/src/port/build/gen/src/src/battle/view_a_e.c" 2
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
# 6 "/src/port/build/gen/src/src/battle/view_a_e.c" 2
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
# 7 "/src/port/build/gen/src/src/battle/view_a_e.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 8 "/src/port/build/gen/src/src/battle/view_a_e.c" 2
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
# 9 "/src/port/build/gen/src/src/battle/view_a_e.c" 2
# 30 "/src/port/build/gen/src/src/battle/view_a_e.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 sprintf(char *dst, const char *fmt, ...);

extern void Flash_FindLabel(Flash *flash, char *parent, char *name, FlashRef *out);
extern void Flash_ClipSetFlags(Flash *flash, FlashRef *ref, s32 prop, s32 value);
extern void Flash_ClipSetOffset(Flash *flash, FlashRef *ref, s32 a, s32 b);
extern void Flash_ClipSetTex(Flash *flash, FlashRef *ref, s32 frame);
extern void Flash_ClipSetUv(Flash *flash, FlashRef *ref, FlashUv *uv);


extern void LipSync_Update(void);
extern s32 LipSync_IsOpen(void);


ViewProgress * __ptr32 __uptr gProgress = 0;


void Progress_Init(void) {
    gProgress = Heap_Alloc(sizeof(ViewProgress), 0x20, 0, 2);
    memset(gProgress, 0, sizeof(ViewProgress));
    gProgress->unk4 = 0x1C1;
    gProgress->loadPack = Heap_Alloc(0x3000, 0x40, 0, 2);
    gProgress->loadRes = Heap_Alloc(0x6800, 0x20, 0, 2);
    gProgress->loadSprites = Heap_Alloc(0x380, 0x20, 0, 2);
    gProgress->mode = 1;
    gProgress->flags |= 0x40;
    Progress_ClearSession();
    gProgress->unk24 = -1;
}


void Progress_ClearSession(void) {
    s32 i;

    if (gProgress != 0) {
        memset(gProgress->unk30, 0, sizeof(gProgress->unk30));
        memset(gProgress->unk7C, 0, sizeof(gProgress->unk7C));
        memset(gProgress->unk440, 0, 0x1F4);
        memset(gProgress->unk634, 0, sizeof(gProgress->unk634));
        memset(gProgress->unk68C, 0, sizeof(gProgress->unk68C));
        gProgress->unk7D0 = 0;
        memset(gProgress->unk7D4, 0, sizeof(gProgress->unk7D4));
        for (i = 0; i < 5; i++) {
            gProgress->unk440[i].unk0 = 0;
            gProgress->unk530[i].unk0 = 1;
        }
    }
}



void FlashAnim_Blink(Flash *flash, FlashRef *ref, s32 *timer, s32 frame) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (ref->id < 0) {
        return;
    }
    if (*timer < 36) {
        Flash_ClipSetFlags(flash, ref, 2, 0);
    } else if (*timer < 40) {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame);
    } else if (*timer < 44) {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame + 1);
    } else if (*timer < 48) {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame);
    } else {
        Flash_ClipSetFlags(flash, ref, 2, 0);
    }
    (*timer)++;
    if (*timer >= 136) {
        if ((s32)Rand_Range(12) >= 8) {
            *timer = 0;
        }
    }
    if (*timer > 300) {
        *timer = 0;
    }
}


void FlashAnim_ShowNext(Flash *flash, FlashRef *ref, s32 frame) {
    if (ref->id >= 0) {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame + 1);
    }
}



void FlashAnim_Talk(Flash *flash, FlashRef *ref, s32 *timer, s32 frame) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (ref->id < 0) {
        return;
    }
    LipSync_Update();
    if (LipSync_IsOpen() != 0) {
        (*timer)++;
        if (*timer % 6 == 0) {
            switch ((s32)Rand_Range(3)) {
            case 0:
                Flash_ClipSetFlags(flash, ref, 2, 1);
                Flash_ClipSetTex(flash, ref, frame);
                break;
            case 1:
                Flash_ClipSetFlags(flash, ref, 2, 1);
                Flash_ClipSetTex(flash, ref, frame + 1);
                break;
            case 2:
                Flash_ClipSetFlags(flash, ref, 2, 0);
                Flash_ClipSetTex(flash, ref, frame);
                break;
            }
        }
    } else {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame + 1);
    }
}


void FlashAnim_ShowNext2(Flash *flash, FlashRef *ref, s32 frame) {
    if (ref->id >= 0) {
        Flash_ClipSetFlags(flash, ref, 2, 1);
        Flash_ClipSetTex(flash, ref, frame + 1);
    }
}



void FlashAnim_Sheet(Flash *flash, FlashRef *ref, s32 *timer, s32 *frame, FlashUv *uv, s32 cols, s32 rows, s32 period) {
    FlashUv cell;
    s32 count = cols * rows;
    s32 row;
    s32 col;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (ref->id < 0) {
        return;
    }
    (*timer)++;
    if (*timer % period == 0) {
        *timer = 0;
        (*frame)++;
        if (*frame >= count) {
            *frame = 0;
        }
    }
    if (*frame != 0) {
        col = *frame % cols;
        row = *frame / cols;
    } else {
        row = 0;
        col = 0;
    }
    cell.x0 = uv->x0 + uv->x1 * col;
    cell.y0 = uv->y0 + uv->y1 * row;
    cell.x1 = uv->x1 + uv->x1 * col;
    cell.y1 = uv->y1 + uv->y1 * row;
    cell.unk10 = 0;
    Flash_ClipSetUv(flash, ref, &cell);
}



void FlashAnim_Scroll(Flash *flash, FlashRef *ref, FlashUv *uv, f32 *x, f32 *y, f32 dx, f32 dy) {
    FlashUv cell;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (ref->id < 0) {
        return;
    }
    cell = *uv;
    if (x != 0) {
        cell.x0 += (s32)*x;
        cell.x1 += (s32)*x;
        *x += dx;
        if (dx < 0x0p0f) {
            if (*x < 0x0p0f) {
                *x += (f32)uv->x1;
            }
        } else if ((f32)uv->x1 <= *x) {
            *x -= (f32)uv->x1;
        }
    }
    if (y != 0) {
        cell.y0 += (s32)*y;
        cell.y1 += (s32)*y;
        *y += dy;
        if (dy < 0x0p0f) {
            if (*y < 0x0p0f) {
                *y += (f32)uv->y1;
            }
        } else if ((f32)uv->y1 <= *y) {
            *y -= (f32)uv->y1;
        }
    }
    Flash_ClipSetFlags(flash, ref, 0x200, 1);
    Flash_ClipSetUv(flash, ref, &cell);
}



void Num_ToDigits(u8 *digits, s32 value, s32 count, s32 zeroPad) {
    s32 pow10[8] = { 1, 10, 100, 1000, 10000, 100000, 1000000, 10000000 };
    s32 started = 0;
    s32 i;
    s32 d;

    if (value == 0) {
        for (i = 0; i < count - 1; i++) {
            if (zeroPad != 0) {
                *digits = 0;
            } else {
                *digits = 10;
            }
            digits++;
        }
        digits[0] = 0;
        digits[1] = 0xFF;
    } else {
        i = count - 1;
        value = value < 0 ? -value : value;
        for (; i > 0; i--) {
            d = value / pow10[i];
            if (d == 0 && started) {
                *digits = 0;
                digits++;
            } else if (d != 0) {
                *digits = d;
                digits++;
                value -= d * pow10[i];
                started = 1;
            } else {
                if (zeroPad != 0) {
                    *digits = 0;
                    digits++;
                } else {
                    *digits = 10;
                    digits++;
                }
            }
        }
        digits[0] = value;
        digits[1] = 0xFF;
    }
}



void Num_DrawDigits(Flash *flash, FlashRef *refs, s32 a2, s32 a3, FlashUv *cells, u8 *digits) {
    s32 i;

    for (i = 0; *digits != 0xFF; i++) {
        if (*digits != 10) {
            Flash_ClipSetUv(flash, &refs[i], &cells[*digits]);
            Flash_ClipSetFlags(flash, &refs[i], 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &refs[i], 2, 0);
        }
        Flash_ClipSetOffset(flash, &refs[i], a2, a3);
        digits++;
    }
}


s32 Num_Pow(s32 base, s32 exp) {
    s32 result = base;
    s32 i;

    for (i = 1; i < exp; i++) {
        result *= base;
    }
    return result;
}







extern void Flash_ClipSetWideNumber(Flash *, FlashRef *, s32, s32);
extern void Flash_ClipGetPos(Flash *, FlashRef *, s32 *, s32 *);
static s32 Num_PortMoney(Flash *flash, char *parent, char *fmt, s32 first, s32 count,
                        s32 value, s32 w, s32 h, s32 mode, s32 parentFmt) {
    FlashRef ref,units; FlashUv uv; char name[64]; s32 i,x0=0,y0=0,x1=0,y1=0,pitch;
    if (count != 7 || parentFmt || (strcmp(fmt,"mc_total_point_%d") && strcmp(fmt,"mc_pay_num_%d"))) return 0;
    sprintf(name,fmt,first); Flash_FindLabel(flash,parent,name,&ref);
    units=ref;Flash_ClipSetWideNumber(flash,&ref,0,0);
    if (value <= 9999999 || mode == 2) return 0;
    Flash_ClipGetPos(flash,&units,&x0,&y0);
    sprintf(name,fmt,first+1);Flash_FindLabel(flash,parent,name,&ref);
    Flash_ClipGetPos(flash,&ref,&x1,&y1);pitch=x0>x1?x0-x1:x1-x0;
    if(pitch<1||pitch>w*2)pitch=w/2;
    for (i=0;i<count;i++) {
        sprintf(name,fmt,first+i); Flash_FindLabel(flash,parent,name,&ref);
        Flash_ClipSetFlags(flash,&ref,2,i==0);
        if (!i) {
            uv.x0=uv.y0=uv.unk10=0;uv.x1=w;uv.y1=h;
            Flash_ClipSetUv(flash,&ref,&uv);
            Flash_ClipSetWideNumber(flash,&ref,value,pitch);
        }
    }
    return 1;
}

void Num_Draw(Flash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode) {
    FlashRef ref;
    char name[0x40];
    FlashUv uv;
    s32 started = 0;
    s32 i;
    s32 d;
    s32 digit;


    if (Num_PortMoney(flash,0,fmt,first,count,value,w,h,mode,0)) return;

    if (count == 0) {
        count = Num_CountDigits(value);
    }
    i = count - 1;
    value = value < 0 ? -value : value;
    for (; i >= 0; i--) {
        sprintf(name, fmt, i + first);
        Flash_FindLabel(flash, 0, name, &ref);
        if (mode != 2) {
            if (i != 0) {
                d = value / Num_Pow(10, i);
            } else {
                d = value;
            }
            if (d == 0 && started) {
                digit = 0;
            } else if (d != 0) {
                if (i != 0) {
                    value -= d * Num_Pow(10, i);
                } else {
                    value -= d;
                }
                digit = d;
                started = 1;
            } else if (mode != 0 || i == 0) {
                digit = 0;
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
                continue;
            }
        } else {
            digit = 10;
        }
        uv.y0 = h * (digit / 4);
        uv.y1 = h * (digit / 4) + h;
        uv.x0 = w * (digit % 4);
        uv.x1 = w * (digit % 4) + w;
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
}



void Num_DrawChild(Flash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode,
                   s32 parentFmt) {
    FlashRef ref;
    char name[0x40];
    FlashUv uv;
    s32 started = 0;
    s32 i;
    s32 d;
    s32 digit;


    if (Num_PortMoney(flash,parent,fmt,first,count,value,w,h,mode,parentFmt)) return;

    if (count == 0) {
        count = Num_CountDigits(value);
    }
    i = count - 1;
    value = value < 0 ? -value : value;
    for (; i >= 0; i--) {
        if (parentFmt != 0) {
            sprintf(name, parent, i + first);
            Flash_FindLabel(flash, name, fmt, &ref);
        } else {
            sprintf(name, fmt, i + first);
            Flash_FindLabel(flash, parent, name, &ref);
        }
        if (mode != 2) {
            if (i != 0) {
                d = value / Num_Pow(10, i);
            } else {
                d = value;
            }
            if (d == 0 && started) {
                digit = 0;
            } else if (d != 0) {
                if (i != 0) {
                    value -= d * Num_Pow(10, i);
                } else {
                    value -= d;
                }
                digit = d;
                started = 1;
            } else if (mode != 0 || i == 0) {
                digit = 0;
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
                continue;
            }
        } else {
            digit = 10;
        }
        uv.y0 = h * (digit / 4);
        uv.y1 = h * (digit / 4) + h;
        uv.x0 = w * (digit % 4);
        uv.x1 = w * (digit % 4) + w;
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
}


s32 Num_CountDigits(s32 value) {
    s32 digits = 1;

    value = __builtin_abs(value);
    while (value >= Num_Pow(10, digits)) {
        digits++;
    }
    return digits;
}
# 486 "/src/port/build/gen/src/src/battle/view_a_e.c"
void Num_DrawEx(Flash *flash, NumStyle *style, char *a, char *b, s32 value) {
    FlashRef ref;
    char name[0x40];
    FlashUv uv;
    s32 digit = 0;
    s32 sign = 0;
    s32 started = 0;
    s32 signPos = 0;
    s32 count;
    s32 i;
    s32 d;
    s32 flags;

    if (style->count == 0) {
        count = Num_CountDigits(value);
    } else {
        count = style->count;
    }
    if (style->flags & 2) {
        if (value <= 0) {
            if (value < 0) {
                sign = -1;
            } else {
                sign = 0;
            }
        } else {
            sign = 1;
        }
        signPos = Num_CountDigits(value);
    }
    i = count - 1;
    value = value < 0 ? -value : value;
    for (; i >= 0; i--) {
        if (b == 0) {
            sprintf(name, a, i + style->first);
            Flash_FindLabel(flash, 0, name, &ref);
        } else if (style->flags & 8) {
            sprintf(name, a, i + style->first);
            Flash_FindLabel(flash, name, b, &ref);
        } else if (style->flags & 4) {
            sprintf(name, b, i + style->first);
            Flash_FindLabel(flash, a, name, &ref);
        }
        flags = style->flags;
        if (flags & 0x10) {
            digit = 10;
        } else {
            if (i != 0) {
                d = value / Num_Pow(10, i);
            } else {
                d = value;
            }
            if (d == 0 && started) {
                digit = 0;
            } else if (d != 0) {
                if (i != 0) {
                    value -= d * Num_Pow(10, i);
                } else {
                    value -= d;
                }
                digit = d;
                started = 1;
            } else if ((flags & 1) || i == 0) {
                digit = 0;
            } else {
                if ((flags & 2) && signPos == i && sign != 0) {
                    if (sign > 0) {
                        digit = 10;
                        goto draw;
                    }
                    if (sign < 0) {
                        digit = 10;
                    }
                    goto draw;
                }
                Flash_ClipSetFlags(flash, &ref, 2, 0);
                continue;
            }
        }
    draw:
        uv.y0 = style->h * (digit / 4);
        uv.y1 = style->h * (digit / 4) + style->h;
        uv.x0 = style->w * (digit % 4);
        uv.x1 = style->w * (digit % 4) + style->w;
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
}



static s32 ChrGrid_IsAdded(s32 id) {

    return id >= 0xA5 && id <= 0x122;




}



static s32 ChrGrid_IsCharaId(s32 id) {
    if (id >= 0 && id < 0xA1) {
        return 1;
    }
    return ChrGrid_IsAdded(id);
}


s32 ChrGrid_IsSelectable(ChrGridCell *cells, s32 index) {
    s32 ok = 1;

    if (!ChrGrid_IsCharaId(cells[index].id) && cells[index].id >= 0xA2) {
        ok = cells[index].id == 0xA3;
    }
    return ok;
}


s32 ChrGrid_MoveRight(ChrGridCell *cells, s32 *col, s32 row) {
    s32 start = *col;
    s32 ok = 1;
    s32 id;

    for (;;) {
        (*col)++;
        if (*col >= 7) {
            *col = 0;
        }
        if (start == *col) {
            ok = 0;
            break;
        }
        id = cells[row * 7 + *col].id;
        if (ChrGrid_IsCharaId(id) || id == 0xA1) {
            break;
        }
        if (id == 0xA3) {
            goto end;
        }
    }
end:
    return ok;
}


s32 ChrGrid_MoveLeft(ChrGridCell *cells, s32 *col, s32 row) {
    s32 start = *col;
    s32 ok = 1;
    s32 id;

    for (;;) {
        (*col)--;
        if (*col < 0) {
            *col = 7 - 1;
        }
        if (start == *col) {
            ok = 0;
            break;
        }
        id = cells[row * 7 + *col].id;
        if (ChrGrid_IsCharaId(id) || id == 0xA1) {
            break;
        }
        if (id == 0xA3) {
            goto end;
        }
    }
end:
    return ok;
}


void ChrGrid_MoveDown(ChrGridCell *cells, s32 *col, s32 *row, s32 rows) {
    s32 id;

    do {
        (*row)++;
        if (*row > rows - 1) {
            *row = 0;
        }
        id = cells[*row * 7 + *col].id;
        if (ChrGrid_IsCharaId(id) || id == 0xA1) {
            return;
        }
        if (id == 0xA3) {
            return;
        }
    } while (ChrGrid_MoveRight(cells, col, *row) == 0);
}


void ChrGrid_MoveUp(ChrGridCell *cells, s32 *col, s32 *row, s32 rows) {
    s32 id;

    do {
        (*row)--;
        if (*row < 0) {
            *row = rows - 1;
        }
        id = cells[*row * 7 + *col].id;
        if (ChrGrid_IsCharaId(id) || id == 0xA1) {
            return;
        }
        if (id == 0xA3) {
            return;
        }
    } while (ChrGrid_MoveRight(cells, col, *row) == 0);
}


void ChrGrid_NextForm(s32 *forms, s32 *index) {
    s32 start = *index;

    do {
        (*index)++;
        if (*index >= 7) {
            *index = 0;
        }
        if (start == *index) {
            break;
        }
    } while (!ChrGrid_IsCharaId(forms[*index]));
}


void ChrGrid_PrevForm(s32 *forms, s32 *index) {
    s32 start = *index;

    do {
        (*index)--;
        if (*index < 0) {
            *index = 7 - 1;
        }
        if (start == *index) {
            break;
        }
    } while (!ChrGrid_IsCharaId(forms[*index]));
}



s32 ChrGrid_FixCursor(ChrGridCell *cells, s32 *col, s32 *row, s32 rows) {
    if (!ChrGrid_IsCharaId(cells[*row * 7 + *col].id)) {
        if (ChrGrid_MoveRight(cells, col, *row) == 0) {
            ChrGrid_MoveDown(cells, col, row, rows);
        }
    }
}


s32 StgGrid_IsSelectable(s32 *ids, s32 index) {
    return ids[index] < 0x3E;
}


void StgGrid_MoveRight(s32 *ids, s32 *col, s32 row) {
    do {
        (*col)++;
        if (*col >= 7) {
            *col = 0;
        } else if (*col == 6) {
            break;
        }
    } while (ids[row * 6 + *col] >= 0x3E);
}


void StgGrid_MoveLeft(s32 *ids, s32 *col, s32 row) {
    for (;;) {
        (*col)--;
        if (*col < 0) {
            *col = 6;
            return;
        }
        if (ids[row * 6 + *col] < 0x3E) {
            return;
        }
    }
}


s32 StgGrid_MoveRightWrap(s32 *ids, s32 *col, s32 row) {
    s32 start = *col;
    s32 ok = 1;

    do {
        (*col)++;
        if (*col >= 6) {
            *col = 0;
        }
        if (start == *col) {
            ok = 0;
            break;
        }
    } while (ids[row * 6 + *col] >= 0x3E);
    return ok;
}


void StgGrid_MoveDown(s32 *ids, s32 *col, s32 *row, s32 rows) {

    for (;;) {
        (*row)++;
        if (*row > rows - 1) {
            *row = 0;
        }
        if (ids[*row * 6 + *col] < 0x3E) {
            break;
        }
        if (StgGrid_MoveRightWrap(ids, col, *row) != 0) {
            return;
        }
    }
}


void StgGrid_MoveUp(s32 *ids, s32 *col, s32 *row, s32 rows) {

    for (;;) {
        (*row)--;
        if (*row < 0) {
            *row = rows - 1;
        }
        if (ids[*row * 6 + *col] < 0x3E) {
            break;
        }
        if (StgGrid_MoveRightWrap(ids, col, *row) != 0) {
            return;
        }
    }
}


static s32 Port_GridCharaUnlocked(s32 id){
 if(id==54||id==59)return 1;
 if(id>=0xA1&&id<=0xA4)return 1;
 if(id>=165)return Port_Beta8HasEntry(id);
 if(id<0||id>160)return 0;
 return (s32)(((*((gSaveData)->charaBits + (id) / 64))>>(id%64))&1);
}






extern int Port_Beta8HasParam(int chara);
extern int Port_Beta8FormList(int id, int *out, int max);
extern int Port_Beta8SelectFormOwner(int id);
extern int Port_Beta8IsTransform(int source, int target);
extern int Port_Beta8IsAnyTransform(int target);
extern void Port_DlcLog(int base, int candidate, int isForm);
extern void Port_DlcAudit(void *cells, int count, int mode);




static s32 ChrGrid_IsCellForm(ChrGridCell *c, const s32 *orig, s32 ocount, s32 id) {
    static const s32 sCuratedForms[] = { 233 };
    s32 k;

    for (k = 0; k < (s32)(sizeof(sCuratedForms) / sizeof(sCuratedForms[0])); k++) {
        if (id == sCuratedForms[k]) {
            return 1;
        }
    }
    if (Port_Beta8IsAnyTransform(id)) {
        return 1;
    }
    if (Port_Beta8HasParam(c->id) && Port_Beta8IsTransform(c->id, id)) {
        return 1;
    }
    for (k = 0; k < ocount; k++) {
        s32 f = orig[k];

        if (f != id && Port_Beta8HasParam(f) && Port_Beta8IsTransform(f, id)) {
            return 1;
        }
    }
    return 0;
}



typedef struct {
    s32 id, after;
} PortDlcEntry;

static const PortDlcEntry sDlcEntries[] = {
    { 213, 146 },
    { 247, 23 },
    { 212, 210 },
    { 167, 22 },
    { 214, 51 },
    { 215, 51 },
    { 224, 51 },
    { 234, 51 },
    { 161, 3 }, { 163, 17 }, { 164, 28 }, { 170, 34 }, { 177, 39 },
    { 178, 41 }, { 179, 44 }, { 181, 45 }, { 182, 46 }, { 183, 55 },
    { 300, 55 },
    { 184, 61 }, { 185, 61 }, { 186, 63 }, { 187, 66 }, { 189, 68 },
    { 190, 71 }, { 192, 71 }, { 194, 76 }, { 195, 77 }, { 197, 80 },
    { 198, 80 }, { 203, 82 }, { 204, 84 }, { 205, 85 },
    { 206, 87 }, { 207, 88 }, { 208, 90 }, { 209, 90 }, { 242, 98 },
    { 251, 99 }, { 252, 100 }, { 253, 103 }, { 254, 103 }, { 255, 109 },
    { 256, 109 }, { 257, 111 }, { 258, 111 }, { 259, 113 }, { 260, 118 },
    { 261, 123 }, { 262, 124 }, { 263, 124 }, { 264, 129 }, { 265, 135 },
    { 266, 130 }, { 267, 131 }, { 268, 134 }, { 269, 135 }, { 270, 135 },
    { 271, 136 }, { 272, 140 }, { 273, 140 }, { 274, 145 }, { 275, 146 },
    { 276, 146 }, { 277, 151 }, { 278, 153 }, { 279, 154 }, { 280, 155 }
};


static s32 ChrGrid_CuratedEntry(s32 id) {
    s32 i;

    for (i = 0; i < ((s32)(sizeof(sDlcEntries) / sizeof(sDlcEntries[0]))); i++) {
        if (sDlcEntries[i].id == id) {
            return i;
        }
    }
    return -1;
}





static s32 ChrGrid_PromoteAdded(ChrGridCell *out, s32 outMax, ChrGridCell *in, s32 inCount) {
    s32 seenAll[256];
    s32 curatedDone[((s32)(sizeof(sDlcEntries) / sizeof(sDlcEntries[0])))];
    s32 cellIds[256];
    s32 ncell = 0;
    s32 nseen = 0, o = 0, i, j, k;
    s32 randomIndex = -1;

    if (out == 0 || in == 0 || outMax <= 0) {
        return 0;
    }
    Port_DlcAudit(in, inCount, gProgress->mode);
    for (i = 0; i < ((s32)(sizeof(sDlcEntries) / sizeof(sDlcEntries[0]))); i++) {
        curatedDone[i] = 0;
    }
    for (i = 0; i < inCount && ncell < (s32)(sizeof(cellIds) / sizeof(cellIds[0])); i++) {
        if (in[i].id != 0xA4 && in[i].id != 0xA1) {
            cellIds[ncell++] = in[i].id;
        }
    }
    for (i = 0; i < inCount && o < outMax - 1; i++) {
        ChrGridCell c = in[i];
        s32 orig[7];
        s32 ocount = c.formCount;
        s32 keep = 0;
        s32 local[7];
        s32 nlocal = 0;

        if (c.id == 0xA1) {
            randomIndex = i;
            continue;
        }
        if (c.id == 54 || c.id == 59 || c.id == 160 || (c.id>=165&&Port_Beta8SelectFormOwner(c.id)>=0)) {
            continue;
        }
        if (c.id == 0xA4) {
            continue;
        }
        if (ocount > 7) {
            ocount = 7;
        }
        for (j = 0; j < ocount; j++) {
            orig[j] = c.form[j];
        }
        for (j = 0; j < ocount; j++) {
            s32 id = orig[j];

            if (ChrGrid_IsAdded(id)) {
                s32 isForm;

                if (ChrGrid_CuratedEntry(id) >= 0) {
                    continue;
                }
                isForm = ChrGrid_IsCellForm(&c, orig, ocount, id);
                Port_DlcLog(c.id, id, isForm);
                if (isForm) {
                    c.form[keep++] = id;
                } else {
                    s32 seen = 0;

                    for (k = 0; k < nseen; k++) {
                        if (seenAll[k] == id) {
                            seen = 1;
                            break;
                        }
                    }
                    if (!seen) {
                        if (nseen < (s32)(sizeof(seenAll) / sizeof(seenAll[0]))) {
                            seenAll[nseen++] = id;
                        }
                        if (nlocal < 7) {
                            local[nlocal++] = id;
                        }
                    }
                }
            } else {
                c.form[keep++] = id;
            }
        }
        c.formCount = keep;



        if (c.id == 51 || c.id == 110) {
            s32 extra = c.id == 51 ? 59 : 54;
            s32 have = 0;

            for (j = 0; j < c.formCount; j++) {
                if (c.form[j] == extra) {
                    have = 1;
                }
            }
            if (!have && c.formCount > 0 && c.formCount < 7) {
                c.form[c.formCount++] = extra;
            }
        }

        out[o++] = c;
        for (k = 0; k < nlocal && o < outMax - 1; k++) {
            out[o].id = local[k];
            out[o].formCount = 0;
            o++;
        }
        for (k = 0; k < ((s32)(sizeof(sDlcEntries) / sizeof(sDlcEntries[0]))) && o < outMax - 1; k++) {
            s32 id = sDlcEntries[k].id;
            s32 isCell = 0;

            if(Port_Beta8SelectFormOwner(id)>=0){curatedDone[k]=1;continue;}
            if (curatedDone[k] || sDlcEntries[k].after != c.id) {
                continue;
            }
            for (j = 0; j < ncell; j++) {
                if (cellIds[j] == id) {
                    isCell = 1;
                    break;
                }
            }
            if (!isCell) {
                out[o].id = id;
                out[o].formCount = 0;
                o++;
                Port_DlcLog(c.id, id, 0);
            }
            curatedDone[k] = 1;
        }
    }
    for (k = 0; k < ((s32)(sizeof(sDlcEntries) / sizeof(sDlcEntries[0]))) && o < outMax - 1; k++) {
        s32 id = sDlcEntries[k].id;
        s32 isCell = 0;

        if(Port_Beta8SelectFormOwner(id)>=0){curatedDone[k]=1;continue;}
        if (curatedDone[k]) {
            continue;
        }
        for (j = 0; j < ncell; j++) {
            if (cellIds[j] == id) {
                isCell = 1;
                break;
            }
        }
        if (!isCell) {
            out[o].id = id;
            out[o].formCount = 0;
            o++;
            Port_DlcLog(sDlcEntries[k].after, id, 0);
        }
        curatedDone[k] = 1;
    }


    for (k = 0; k < o; k++) {
        s32 n;
        if(out[k].id==0xA3)continue;
        n = Port_Beta8FormList(out[k].id, out[k].form, 7);

        if (n > 0) {
            out[k].formCount = n;
        }
        out[k].formCount=Port_Beta8AppendSelectForms(out[k].id,out[k].form,out[k].formCount,7);
    }
    if (randomIndex >= 0 && o < outMax) {
        out[o] = in[randomIndex];
        out[o].formCount = 0;
        o++;
    }
    Port_DlcAudit(out, o, gProgress->mode);
    return o;
}
# 1097 "/src/port/build/gen/src/src/battle/view_a_e.c"
void ChrGrid_Build(s32 *outCount, ChrGridCell *out, s32 *inCount, ChrGridCell *in, s32 *customCount,
                   ChrGridCell *custom) {
    s32 flags = 0;
    s32 mode;
    s32 i;
    s32 j;
    s32 pad;

    if (gProgress->mode >= 0x26 && gProgress->mode < 0x2A) {
        if (gProgress->mode == 0x28) {
            if (gProgress->unk624 == 2) {
                flags |= 4;
            }
        }
    }
    mode = gProgress->mode;
    if (mode >= 0x21 && mode < 0x24) {
        flags |= 2;
    }
    if (mode >= 0xD && mode < 0x1F) {
        flags |= 2;
        flags |= 4;
        if (mode == 0x15) {
            flags |= 8;
        }
    }
    *outCount = 0;
    if (mode >= 0x30 && mode < 0x33) {
        flags |= 2;
        flags |= 4;
        flags |= 8;
    }

    {
        static ChrGridCell sPromoted[165];
        s32 n = ChrGrid_PromoteAdded(sPromoted, 165, in, *inCount);

        if (n > 0) {
            in = sPromoted;
            *inCount = n;
        }
    }


    for (i = 0; i < *inCount; i++) {
        if (in[i].formCount != 0) {
            out[*outCount].formCount = 0;
            for (j = 0; j < in[i].formCount; j++) {
                if ((flags & 1) || Port_GridCharaUnlocked(in[i].form[j])) {
                    out[*outCount].form[out[*outCount].formCount] = in[i].form[j];
                    out[*outCount].formCount++;
                }
            }
            if (out[*outCount].formCount >= 2) {
                if (flags & 8) {
                    out[*outCount].formCount = 0;
                    out[*outCount].id = out[*outCount].form[0];
                    (*outCount)++;
                    continue;
                }
                out[*outCount].id = out[*outCount].form[0];
            } else if (out[*outCount].formCount == 1) {
                out[*outCount].formCount = 0;
                out[*outCount].id = out[*outCount].form[0];
                (*outCount)++;
                continue;
            } else {
                out[*outCount].id = 0xA2;
            }
        } else {
            switch (in[i].id) {
            case 0xA3:
                if (flags & 2) {
                    out[*outCount].id = 0xA4;
                } else {
                    out[*outCount] = in[i];
                }
                break;
            case 0xA1:
                if (flags & 4) {
                    out[*outCount].id = 0xA4;
                } else {
                    out[*outCount] = in[i];
                }
                break;
            default:
                if ((flags & 1) || Port_GridCharaUnlocked(in[i].id)) {
                    out[*outCount] = in[i];
                } else {
                    out[*outCount].id = 0xA2;
                }
                break;
            }
        }
        (*outCount)++;
    }

    pad = (*outCount + (7 - 1)) / 7 * 7;
    if (pad != 0) {
        pad -= *outCount;
        for (i = 0; i < pad; i++) {
            out[*outCount].id = 0xA4;
            out[*outCount].formCount = 0;
            (*outCount)++;
        }
    }

    if (!(flags & 2) && custom != 0) {
        *customCount = 0;
        for (i = 0; i < 14; i++) {
            custom[i].id = 0xA2;
            custom[i].formCount = 0;
            if (gSaveData->rec[i].chara >= 0) {
                for (j = 0; j < *inCount; j++) {
                    if (gSaveData->rec[i].chara == in[j].id) {
                        custom[i] = out[j];
                        custom[i].id = gSaveData->rec[i].chara;
                        custom[i].form[0] = gSaveData->rec[i].chara;
                        (*customCount)++;
                        break;
                    }
                }
            }
        }
    }
}






void StgGrid_ApplyUnlocks(s32 *count, s32 *ids) {
    s32 flags = 0;
    s32 i;

    if (gProgress->mode == 0x28) {
        flags = 4;
    }
    for (i = 0; i < *count; i++) {
        s32 id = ids[i];

        switch (id) {
        case 0x23:
            if (flags & 2) {
                ids[i] = 0x3F;
            }
            break;
        case 4:
        case 0x1B:


            {extern int Port_NetSession(void);if(!Port_NetSession())break;}

            if (!(flags & 1)) {
                if (!(s32)((gSaveData->stageBits >> id) & 1LL)) {
                    ids[i] = 0x3E;
                } else if (flags & 4) {
                    ids[i] = 0x3F;
                }
            }
            break;
        default:
            if (!(flags & 1)) {
                if (!(s32)((gSaveData->stageBits >> id) & 1LL)) {
                    ids[i] = 0x3E;
                }
            }
            break;
        }
    }
}
# 1277 "/src/port/build/gen/src/src/battle/view_a_e.c"
void BgmList_ApplyUnlocks(s32 *count, s32 *ids) {
    s32 flags = 0;
    s32 i;

    if (gProgress->mode == 0x3E) {
        flags = 2;
    }
    for (i = 0; i < *count; i++, ids++) {
        if (*ids == 0x18) {
            if (flags & 2) {
                *ids = 0x19;
            }
        } else if (!(flags & 1)) {
            if (!(gSaveData->bgmBits & (1 << *ids))) {
                *ids = 0x19;
            }
        }
    }
}






extern void TextBox_SetMaxWidth(TextBox *box, s32 a);
extern void TextBox_SetLineOffsets(TextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);


void TextBox_Init(TextBox *box, void *text, u32 preset) {
    memset(box, 0, sizeof(TextBox));
    box->text = text;
    switch (preset) {
    case 1:
        TextBox_SetUnk50(box, 2);
        TextBox_SetUnkC(box, 0x100, 0);
        TextBox_SetMaxWidth(box, 0xE1);
        break;
    case 2:
        TextBox_SetUnk50(box, 0);
        TextBox_SetUnkC(box, 0, 0);
        TextBox_SetMaxWidth(box, 0xE1);
        break;
    case 3:
        TextBox_SetUnk50(box, 2);
        TextBox_SetUnkC(box, 0x100, 0);
        TextBox_SetColor(box, 0xFFFF0080);
        TextBox_SetMaxWidth(box, 0xD4);
        break;
    case 4:
        TextBox_SetUnk50(box, 0);
        TextBox_SetUnkC(box, 0, 0);
        TextBox_SetColor(box, 0xFFFF0080);
        TextBox_SetMaxWidth(box, 0xD4);
        break;
    case 5:
        TextBox_SetUnk50(box, 0);
        TextBox_SetUnk80(box, 1);
        TextBox_SetUnkC(box, 0, 0);
        TextBox_SetLineOffsets(box, 0x20, 0x14, 0xA, 0, 0);
        break;
    case 6:
        TextBox_SetUnk50(box, 0);
        TextBox_SetMaxWidth(box, 0x160);
        break;
    case 0:
        break;
    }
}

void TextBox_SetUnk50(TextBox *box, s32 value) {
    box->unk50 = value;
}

void TextBox_SetUnk80(TextBox *box, s32 value) {
    box->unk80 = value;
}

void TextBox_SetUnkC(TextBox *box, s32 a, s32 b) {
    box->unkC = a;
    box->unk10 = b;
}


void TextBox_SetRect(TextBox *box, s32 a, s32 b, s32 c, s32 d) {
    box->rect[3] = d;
    box->rect[0] = a;
    box->rect[1] = c;
    box->rect[2] = b;
    box->flags |= 1;
}


void TextBox_SetColor(TextBox *box, u32 rgba) {
    box->flags |= 2;
    box->color[0] = rgba >> 24;
    box->color[1] = rgba >> 16;
    box->color[2] = rgba >> 8;
    box->color[3] = rgba;
}


void TextBox_SetColor2(TextBox *box, u32 rgba) {
    box->flags |= 4;
    box->color2[0] = rgba >> 24;
    box->color2[1] = rgba >> 16;
    box->color2[2] = rgba >> 8;
    box->color2[3] = rgba;
}
