# 1 "/tmp/bt3/src/sys/loading.c"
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
# 1 "/tmp/bt3/src/sys/loading.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/sys/loading.c" 2
# 1 "include/sys/loading.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/loading.h" 2
# 32 "include/sys/loading.h"
typedef struct LoadSprite {
               s32 flags;
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
               s32 u0;
               s32 v0;
               s32 u1;
               s32 v1;
               s32 tex;
               s32 r;
               s32 g;
               s32 b;
               s32 a;
} LoadSprite;
# 56 "include/sys/loading.h"
typedef struct LoadRect {
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
} LoadRect;


typedef struct LoadPulse {
               s32 rect[4];
               f32 size;
               f32 angle;
               f32 amp;
               f32 speed;
} LoadPulse;






typedef union LoadScreen {
    struct {
                    s32 frames;
                    u32 timer;
                    u16 period;
                    u16 count;
                    s16 presses;
                    u16 frame;
                    u16 cycles;
                    u16 type;
                    s32 target;
                    void * __ptr32 __uptr res;
                    LoadSprite * __ptr32 __uptr sprites;
                    s32 items[30 * 3];
                    s32 flags;
                    LoadPulse pulse;
    };
    s32 words[0x1AC / 4];
} LoadScreen;


typedef struct Progress {
               s32 unk0[2];
               void * __ptr32 __uptr loadPack;
               void * __ptr32 __uptr loadRes;
               LoadSprite * __ptr32 __uptr loadSprites;
               s32 flags;
               s32 mode;
               s32 unk1C;
               s32 lastLoadType;
} Progress;

extern LoadScreen gLoadScreen;
extern Progress * __ptr32 __uptr gProgress;

void Load_RunBlocking(void);
void Load_BuildSprites(void);
void Load_InitScreen(void);
void Load_UpdateScreen(void);
void Load_ReadInput(void);
void Load_DrawScreen(void);
void Load_RunFileQueue(void);
# 3 "/tmp/bt3/src/sys/loading.c" 2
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
# 4 "/tmp/bt3/src/sys/loading.c" 2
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
# 5 "/tmp/bt3/src/sys/loading.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 6 "/tmp/bt3/src/sys/loading.c" 2


extern void Port_GsMarker(s32 effect);
extern int Port_PageAspectMilli(void);





extern void *memset(void *dst, s32 value, u32 size);

extern void Dma_ResetBuffers(void);
extern void Dma_Flush(void);
extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 vsyncs);
extern void Snd_Update(void);
extern void Fade_Start(s32 idx, s32 dir, f32 seconds);
extern s32 Fade_IsDone(s32 idx);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void File_Stub264D90(void);

extern void PadWatch_SetEnabled(s32 enable);
extern void Fade_ResetAll(void);
extern void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
extern void Sprite_DrawList(void *res, s32 x, s32 y, LoadSprite *list);
extern s32 Rand_IntRange(s32 a, s32 b);
extern f32 Mathf_Sin(f32 angle);
extern void Num_ToDigits(u8 *digits, s32 value, s32 count, s32 zeroPad);
extern s32 Num_CountDigits(s32 value);


typedef struct LoadPad {
                u8 unk0[0x148];
                u32 held;
                u8 unk14C[4];
                u32 pressed;
                u8 unk154[0x38];
                u32 gamePressed;
                u8 unk190[0x30];
} LoadPad;

extern LoadPad gPad[2];
extern void Pad_Update(void);
# 71 "/tmp/bt3/src/sys/loading.c"
extern void PrivateLoad_Begin(void),PrivateLoad_Tick(u32 held,u32 pressed),PrivateLoad_End(void);
extern void PrivatePad_Release(void),PrivateLoad_State(int state);
# 1 "port/include/ultimate_deck.h" 1



enum UltimateDeckScreen {
    ULTIMATE_DECK_NONE,
    ULTIMATE_MISSION,
    ULTIMATE_SURVIVAL,
    ULTIMATE_SIM,
    ULTIMATE_DISC_RANK_RESULT,
    ULTIMATE_DISC_COURSE_RESULT,
    ULTIMATE_DISC_RANK,
    ULTIMATE_DISC_COURSES
};



typedef struct UltimateDeckList {
    int active;
    int selection;
    int item[5];
    int detail[5];
    int playerPlace;
    int phase, speech, rivalPlace, won, time[3], bestRank, foeCount, foes[8], foeCostumes[8];
} UltimateDeckList;

enum UltimateResultPhase {
    ULTIMATE_INTRO, ULTIMATE_COUNT, ULTIMATE_PAGES, ULTIMATE_PAY, ULTIMATE_REWARD,
    ULTIMATE_COMPLETE, ULTIMATE_CONTINUE, ULTIMATE_GAME_OVER, ULTIMATE_TRAIN,
    ULTIMATE_CLEAR, ULTIMATE_LEAVE
};

typedef struct UltimateResultView {
    int phase, outcome, speech, page, pages, count, rank, rankVisible, record;
    int total, convert, money, choice, place, time[3], foeCount, foes[8], costumes[8];
    int value[4], points[4];
    char title[96], reward[112], bonus[3][96];
} UltimateResultView;

typedef struct UltimateMatchRoster {
    int count, ids[8], costumes[8];
} UltimateMatchRoster;




int Port_UltimatePoolRoster(int *ids, int *costumes, int foughtOnly);
void Port_UltimateMatch(int mode, const UltimateMatchRoster *teams);
void Port_UltimateResult(const UltimateResultView *result);
void Port_UltimateDeckList(const UltimateDeckList *list);
void Port_UltimateDeckPublish(enum UltimateDeckScreen screen, int fade);
void Ui_UltimateDeckPresent(int sw, int sh, float aspect, int *x, int *y, int *w, int *h);
# 74 "/tmp/bt3/src/sys/loading.c" 2
extern s32 BattleSide_GetMemberCount(s32 side);
extern s32 BattleSide_GetMemberChara(s32 side, s32 member);
extern s32 BattleSide_GetMemberCostume(s32 side, s32 member);

static void Load_UltimateMatchRoster(int side, UltimateMatchRoster *roster) {
    int i;
    const int count = BattleSide_GetMemberCount(side);
    for (i = 0; i < count && i < 8; ++i) {
        const int id = BattleSide_GetMemberChara(side, i);
        if (id >= 0 && id != 255) {
            roster->ids[roster->count] = id;
            roster->costumes[roster->count++] = BattleSide_GetMemberCostume(side, i);
        }
    }
}

static void Load_UltimateMatch(int mode) {
    UltimateMatchRoster teams[2] = {{0}};
    Load_UltimateMatchRoster(0, &teams[0]);
    if (mode == 30)
        teams[1].count = Port_UltimatePoolRoster(teams[1].ids, teams[1].costumes, 0);
    else
        Load_UltimateMatchRoster(1, &teams[1]);
    Port_UltimateMatch(mode, teams);
}

static void Load_PrivateBlocking(int battle){
    const int mode = gProgress->mode;
    const int match = battle && (mode == 16 || mode == 30);
    int requested=0;
    PadWatch_SetEnabled(0);
    Dma_ResetBuffers();
    Fade_ResetAll();
    gProgress->flags |= 0x4000;
    if(battle){
        PrivatePad_Release();
        if (match)
            Load_UltimateMatch(mode);
        else
            PrivateLoad_Begin();
    }
    PrivateLoad_State(battle?1:3);
    while(Job_GetCount()>0 || (battle&&!requested)){
        const int readyBeforeJobs = Job_GetCount() == 0;
        Snd_Update();
        Gfx_BeginFrame();
        Pad_Update();
        if (!readyBeforeJobs) Job_Run();
        if (battle) {
            if ((!match || readyBeforeJobs) && (gPad[0].pressed & 0x0008 ))
                requested = 1;
            PrivateLoad_State(Job_GetCount()>0?1:2);
            if (!match) PrivateLoad_Tick(gPad[0].held,gPad[0].pressed);
        }
        Gfx_EndFrame(1);
        Dma_Flush();
    }
    if(battle){
        if (match)
            Port_UltimateMatch(0, 0);
        else
            PrivateLoad_End();
        PrivatePad_Release();
    }
    PrivateLoad_State(0);
    Dma_ResetBuffers();
    gProgress->flags &= ~0x4000;
    PadWatch_SetEnabled(1);
}
void Load_RunBattleBlocking(void){Load_PrivateBlocking(1);}

void Load_RunBlocking(void) {

    Load_PrivateBlocking(0);
    return;

    s32 busy = 1;
    s32 done = 0;
    s32 prev;
    f32 fadeSeconds=0x800000p-23f;

    {extern int Port_StoryActive(void),Port_StoryChapter(void);int ch=Port_StoryChapter();
     if(Port_StoryActive()&&(ch==17||ch==18))fadeSeconds=0xb851ebp-26f;}


    PadWatch_SetEnabled(0);
    Dma_ResetBuffers();
    Load_InitScreen();
    Fade_ResetAll();
    Fade_Start(0, 1, fadeSeconds);
    gProgress->flags |= 0x4000;
    for (;;) {
        Snd_Update();
        prev = busy;
        Gfx_BeginFrame();
        Pad_Update();
        busy = Job_Run();
        if (prev != busy) {
            Fade_Start(0, 0, fadeSeconds);
        }
        if (!busy) {
            if (Fade_IsDone(0)) {
                done = 1;
            }
        }
        Load_UpdateScreen();
        Load_DrawScreen();
        Gfx_EndFrame(2);
        Dma_Flush();
        if (done) {
            break;
        }
        Load_ReadInput();
    }
    Dma_ResetBuffers();
    gProgress->flags &= ~0x4000;
    PadWatch_SetEnabled(1);
}


void Load_BuildSprites(void) {
    LoadSprite * __ptr32 __uptr spr;
    s32 i;

    gLoadScreen.sprites = gProgress->loadSprites;
    memset(gLoadScreen.sprites, 0, 16 * sizeof(LoadSprite));
    switch (gLoadScreen.type) {
    case 0:
        spr = gLoadScreen.sprites;
        (spr)->flags = (5); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x200); (spr)->y1 = (0x1C0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0x22); (spr)->g = (0x49); (spr)->b = (0x68); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0x2D); (spr)->y0 = (0x109); (spr)->x1 = (0x6D); (spr)->y1 = (0x189); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0x40); (spr)->v1 = (0x80); (spr)->tex = (1); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0x13); (spr)->y0 = (0x13E); (spr)->x1 = (0x93); (spr)->y1 = (0x1A9); (spr)->u0 = (0); (spr)->v0 = (0x15); (spr)->u1 = (0x80); (spr)->v1 = (0x80); (spr)->tex = (0); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0x71); (spr)->y0 = (0x145); (spr)->x1 = (0x88); (spr)->y1 = (0x156); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0x17); (spr)->v1 = (0x11); (spr)->tex = (0); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        for (i = 0; i < 9; i++) {
            (spr)->flags = (1); (spr)->x0 = (0x71); (spr)->y0 = (0x13F - i * 6); (spr)->x1 = (0x88); (spr)->y1 = (0x148 - i * 6); (spr)->u0 = (0x20); (spr)->v0 = (0); (spr)->u1 = (0x37); (spr)->v1 = (9); (spr)->tex = (0); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        }
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        break;
    case 1:
        spr = gLoadScreen.sprites;
        (spr)->flags = (5); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x200); (spr)->y1 = (0x1C0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0x46); (spr)->g = (0x10); (spr)->b = (0x12); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0x1A); (spr)->y0 = (0x129); (spr)->x1 = (0x9A); (spr)->y1 = (0x1A9); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0x80); (spr)->v1 = (0x80); (spr)->tex = (0); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0x79); (spr)->y0 = (0x141); (spr)->x1 = (0xBC); (spr)->y1 = (0x180); (spr)->u0 = (0); (spr)->v0 = (0x40); (spr)->u1 = (0x43); (spr)->v1 = (0x7F); (spr)->tex = (2); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        for (i = 0; i < 3; i++) {
            (spr)->flags = (1); (spr)->x0 = (0x8B + i * 12); (spr)->y0 = (0x151); (spr)->x1 = (0x99 + i * 12); (spr)->y1 = (0x16D); (spr)->u0 = (0x20); (spr)->v0 = (0x1C); (spr)->u1 = (0x30); (spr)->v1 = (0x38); (spr)->tex = (2); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        }
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        memset(&gLoadScreen.pulse, 0, sizeof(LoadPulse));
        *(LoadRect * __ptr32 __uptr )gLoadScreen.pulse.rect = *(LoadRect * __ptr32 __uptr )&gLoadScreen.sprites[4].x0;
        gLoadScreen.pulse.amp = 0x800000p-24f;
        gLoadScreen.pulse.speed = 0xccccccp-26f;
        break;
    case 2:
        spr = gLoadScreen.sprites;
        (spr)->flags = (5); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x200); (spr)->y1 = (0x1C0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0x1F); (spr)->g = (0x52); (spr)->b = (0x18); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x40); (spr)->y1 = (0x40); (spr)->u0 = (0x40); (spr)->v0 = (0x40); (spr)->u1 = (0x80); (spr)->v1 = (0x80); (spr)->tex = (1); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x40); (spr)->y1 = (0x40); (spr)->u0 = (0x40); (spr)->v0 = (0); (spr)->u1 = (0x80); (spr)->v1 = (0x40); (spr)->tex = (1); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        (spr)->flags = (1); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0x40); (spr)->y1 = (0x80); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0x40); (spr)->v1 = (0x80); (spr)->tex = (0); (spr)->r = (0x80); (spr)->g = (0x80); (spr)->b = (0x80); (spr)->a = (0x80); (spr)++;
        (spr)->flags = (2); (spr)->x0 = (0); (spr)->y0 = (0); (spr)->x1 = (0); (spr)->y1 = (0); (spr)->u0 = (0); (spr)->v0 = (0); (spr)->u1 = (0); (spr)->v1 = (0); (spr)->tex = (0); (spr)->r = (0); (spr)->g = (0); (spr)->b = (0); (spr)->a = (0); (spr)++;
        memset(gLoadScreen.items, 0, sizeof(gLoadScreen.items));
        for (i = 0; i < 30; i++) {
            gLoadScreen.items[i * 3 + 1] = Rand_IntRange(0x10, 0x19C);
            gLoadScreen.items[i * 3 + 2] = Rand_IntRange(0x30, 0x160);
        }
        gLoadScreen.target = Rand_Range(30);
        break;
    }
}


void Load_InitScreen(void) {
    memset(&gLoadScreen, 0, sizeof(LoadScreen));
    do {
        gLoadScreen.type = Rand_Range(3);
    } while (gLoadScreen.type + 1 == gProgress->lastLoadType);

    (*&gProgress->lastLoadType) = gLoadScreen.type + 1;
    (*&gProgress->loadPack) = File_LoadSync(gLoadScreen.type + 0x3C1, gProgress->loadPack, 0x3000);
    Sprite_Unpack(gProgress->loadPack, gProgress->loadRes, 0);
    gLoadScreen.res = gProgress->loadRes;
    Res_RelocateOffsets(&gLoadScreen.res, gLoadScreen.res, gLoadScreen.res);
    switch (gLoadScreen.type) {
    case 0:
        gLoadScreen.period = 12;
        gLoadScreen.presses = 1;
        gLoadScreen.cycles = 3;
        break;
    case 1:
        gLoadScreen.period = 0;
        gLoadScreen.presses = 2;
        gLoadScreen.cycles = 1;
        break;
    case 2:
        gLoadScreen.period = 12;
        gLoadScreen.presses = 5;
        gLoadScreen.cycles = 5;
        break;
    }
    Load_BuildSprites();
}


void Load_UpdateScreen(void) {
    switch (gLoadScreen.type) {
    case 0:
        if (gLoadScreen.period < gLoadScreen.timer || gLoadScreen.presses == 0) {
            gLoadScreen.presses = 1;
            gLoadScreen.frame ^= 1;
            gLoadScreen.timer = 0;
            if (gLoadScreen.frame == 0) {
                gLoadScreen.cycles--;
                if (gLoadScreen.cycles == 0) {
                    if (gLoadScreen.count < 100) {
                        gLoadScreen.count++;
                    }
                    gLoadScreen.cycles = 3;
                }
            }
        }
        break;
    case 1:
        if (gLoadScreen.presses == 0) {
            gLoadScreen.frame ^= 1;
            gLoadScreen.presses = gLoadScreen.frame + 2;
            if (gLoadScreen.frame == 0) {
                gLoadScreen.cycles--;
                if (gLoadScreen.cycles == 0) {
                    if (gLoadScreen.count < 999) {
                        gLoadScreen.count++;
                    }
                    gLoadScreen.cycles = 1;
                }
            }
        }
        break;
    case 2:
        if (gLoadScreen.period < gLoadScreen.timer || (gLoadScreen.flags & 2)) {
            gLoadScreen.timer = 0;
            gLoadScreen.frame ^= 1;
            if (gLoadScreen.flags & 1) {
                if (gLoadScreen.count < 30) {
                    do {
                        gLoadScreen.target = Rand_Range(30);
                    } while (gLoadScreen.items[gLoadScreen.target * 3 + 0] & 1);
                } else {
                    gLoadScreen.count = 0;
                    Load_BuildSprites();
                }
                gLoadScreen.flags &= ~1;
            }
        }
        if (gLoadScreen.presses == 0) {
            if (gLoadScreen.frame == 1) {
                gLoadScreen.items[gLoadScreen.target * 3 + 0] |= 1;
                gLoadScreen.presses = 5;
                gLoadScreen.flags |= 1;
                gLoadScreen.count++;
            }
        }
        break;
    }
    gLoadScreen.timer++;
}


void Load_ReadInput(void) {
    if (gLoadScreen.flags & 2) {
        gLoadScreen.flags &= ~2;
    }
    if (gPad[0].gamePressed & 0x200) {
        gLoadScreen.presses--;
        gLoadScreen.flags |= 2;
        if (gLoadScreen.presses < 0) {
            gLoadScreen.presses = 0;
        }
    }
    if (gPad[1].gamePressed & 0x200) {
        gLoadScreen.presses--;
        gLoadScreen.flags |= 2;
        if (gLoadScreen.presses < 0) {
            gLoadScreen.presses = 0;
        }
    }
}
# 378 "/tmp/bt3/src/sys/loading.c"
static s32 Load_ItemDrawX(s32 x) {
    s32 aspect = Port_PageAspectMilli();
    s32 extra;

    if (aspect <= 1340) {
        return x;
    }
    extra = (512 * (aspect * 3 - 4000) + 2000) / 4000;
    return x + ((x - 0x10) * extra + (0x19C - 0x10) / 2) / (0x19C - 0x10);
}






void Load_DrawScreen(void) {
    u8 digits[16];
    s32 i;



    Port_GsMarker(0x17);

    switch (gLoadScreen.type) {
    case 0:
        Sprite_DrawList(0, 0, 0, gLoadScreen.sprites);
        gLoadScreen.sprites[2].u0 = gLoadScreen.frame << 6;
        gLoadScreen.sprites[2].u1 = gLoadScreen.sprites[2].u0 + 0x40;
        Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[2]);
        for (i = 0; i < 10; i++) {
            gLoadScreen.sprites[5 + i].flags = 0;
        }
        for (i = 0; i < gLoadScreen.count % 10; i++) {
            gLoadScreen.sprites[5 + i].flags = 1;
        }
        Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[5]);
        for (i = 0; i < 10; i++) {
            gLoadScreen.sprites[5 + i].flags = 1;
        }
        for (i = 0; i < gLoadScreen.count / 10; i++) {
            Sprite_DrawList(gLoadScreen.res, 30 + i * 25, 60, &gLoadScreen.sprites[5]);
        }
        break;
    case 1:
        Sprite_DrawList(0, 0, 0, gLoadScreen.sprites);
        gLoadScreen.sprites[2].tex = gLoadScreen.frame;
        Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[2]);
        gLoadScreen.pulse.size += Mathf_Sin(gLoadScreen.pulse.angle) * gLoadScreen.pulse.amp;
        gLoadScreen.pulse.angle += gLoadScreen.pulse.speed;

        if (gLoadScreen.pulse.angle >= 0xc90fdap-22f) {
            gLoadScreen.pulse.angle -= 0xc90fdap-21f;
        }
        gLoadScreen.sprites[4].y0 = gLoadScreen.pulse.rect[1] - (s32)gLoadScreen.pulse.size;
        gLoadScreen.sprites[4].y1 = gLoadScreen.pulse.rect[3] + (s32)gLoadScreen.pulse.size;
        gLoadScreen.sprites[4].x0 = gLoadScreen.pulse.rect[0] - (s32)gLoadScreen.pulse.size;
        gLoadScreen.sprites[4].x1 = gLoadScreen.pulse.rect[2] + (s32)gLoadScreen.pulse.size;
        Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[4]);
        if (gLoadScreen.count != 0) {
            Num_ToDigits(digits, gLoadScreen.count, 3, 0);
            for (i = 0; i < 3; i++) {
                LoadSprite * __ptr32 __uptr spr = &gLoadScreen.sprites[6 + i];

                spr->flags = digits[i] != 10;
                spr->v0 = (digits[i] >> 3) * 28;
                spr->v1 = spr->v0 + 28;
                spr->u0 = (digits[i] & 7) << 4;
                spr->u1 = spr->u0 + 16;
            }
            switch (Num_CountDigits(gLoadScreen.count)) {
            default:
                Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[6]);
                break;
            case 1:
                Sprite_DrawList(gLoadScreen.res, -14, 0, &gLoadScreen.sprites[6]);
                break;
            case 2:
                Sprite_DrawList(gLoadScreen.res, -7, 0, &gLoadScreen.sprites[6]);
                break;
            }
        } else {
            Sprite_DrawList(gLoadScreen.res, 0, 0, &gLoadScreen.sprites[6]);
        }
        break;
    case 2:
        Sprite_DrawList(0, 0, 0, gLoadScreen.sprites);
        for (i = 0; i < 30; i++) {
            if (gLoadScreen.target != i && !((gLoadScreen.items[(i) * 3]) & 1) &&
                (((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3 + 1]) + 0x20 <= (((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3 + 1]) + 0x40) {
                ({ __auto_type __r2l1 = (&gLoadScreen.sprites[4]); __auto_type __r2l2 = ((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3 + 1])); __auto_type __r2l3 = (Load_ItemDrawX((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3]))); __auto_type __r2l4 = (gLoadScreen.res); Sprite_DrawList(__r2l4, __r2l3, __r2l2, __r2l1); });
            }
        }
        if (gLoadScreen.flags & 1) {
            gLoadScreen.sprites[6].u0 = 0;
            gLoadScreen.sprites[6].u1 = gLoadScreen.sprites[6].u0 + 0x40;
            gLoadScreen.sprites[6].tex = 1;
            ({ __auto_type __r2l5 = (&gLoadScreen.sprites[2]); __auto_type __r2l6 = ((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3 + 1])); __auto_type __r2l7 = (Load_ItemDrawX((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3]))); __auto_type __r2l8 = (gLoadScreen.res); Sprite_DrawList(__r2l8, __r2l7, __r2l6, __r2l5); });
        } else {
            gLoadScreen.sprites[6].u0 = gLoadScreen.frame << 6;
            gLoadScreen.sprites[6].u1 = gLoadScreen.sprites[6].u0 + 0x40;
            gLoadScreen.sprites[6].tex = 0;
        }
        ({ __auto_type __r2l9 = (&gLoadScreen.sprites[6]); __auto_type __r2l10 = ((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3 + 1]) - 0x40); __auto_type __r2l11 = (Load_ItemDrawX((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3]))); __auto_type __r2l12 = (gLoadScreen.res); Sprite_DrawList(__r2l12, __r2l11, __r2l10, __r2l9); });
        for (i = 0; i < 30; i++) {
            if (gLoadScreen.target != i && !((gLoadScreen.items[(i) * 3]) & 1) &&
                (((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3 + 1]) + 0x20 > (((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(gLoadScreen.target) * 3 + 1]) + 0x40) {
                ({ __auto_type __r2l13 = (&gLoadScreen.sprites[4]); __auto_type __r2l14 = ((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3 + 1])); __auto_type __r2l15 = (Load_ItemDrawX((((LoadScreen * __ptr32 __uptr )&gLoadScreen.timer)->items[(i) * 3]))); __auto_type __r2l16 = (gLoadScreen.res); Sprite_DrawList(__r2l16, __r2l15, __r2l14, __r2l13); });
            }
        }
        break;
    }

    Port_GsMarker(0x13);

}


void Load_RunFileQueue(void) {
    PadWatch_SetEnabled(0);
    Dma_ResetBuffers();
    Load_InitScreen();
    for (;;) {
        Gfx_BeginFrame();
        Pad_Update();
        Load_UpdateScreen();
        Load_DrawScreen();
        Gfx_EndFrame(2);
        Dma_Flush();
        File_Stub264D90();
        gLoadScreen.frames++;
        if (File_UpdateRequests()) {
            break;
        }
        Load_ReadInput();
    }
    Dma_ResetBuffers();
    PadWatch_SetEnabled(1);
}
