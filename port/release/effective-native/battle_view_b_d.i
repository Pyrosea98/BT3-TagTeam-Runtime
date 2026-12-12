# 1 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c"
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
# 1 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 3 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 4 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 5 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 6 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 7 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 8 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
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
# 9 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
# 20 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c"
extern void *memset(void *dst, s32 c, u32 n);


typedef struct ShenBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} ShenBattleWork;


typedef struct ShenCommon {
               s32 unk0;
               void * __ptr32 __uptr stage;
} ShenCommon;

extern ShenBattleWork *Battle_GetWork(void);
extern void Battle_ClearWork(void);
extern s32 BtlRes_Request(s32 fixed, s32 model, s32 anim0, s32 anim1);
extern void *BtlRes_GetSlot(s32 handle);
extern s32 BtlObj_Create(s32 type, void *res, s32 active);
extern u8 *BtlObj_Get(s32 id);
extern void BtlObjAnim_PlayModel(u8 *obj, s32 anim, s32 mode);
extern void BtlObjXf_SetMtx(u8 *obj, Mtx44 *m);
extern void BtlObj_SetUnkB30(u8 *obj, s32 value);
extern void BtlObj_Init(s32 prealloc);
extern void BtlObj_Term(void);
extern void BtlObj_SetUnk44FC4(f32 value);
extern void BtlObj_UpdateAll(void);
extern void BtlObj_UpdateVisibility(s32 view);
extern void BtlObj_FinishVisibility(s32 split);
extern void BtlStage_Update(void);
extern void BtlStage_Term(void);
extern void BtlScene_Init(s32 layerMask);
extern void BtlScene_Term(void);
extern void BtlScene_Update(void);
extern void BtlScene_Draw(s32 first);
extern void StgModel_InitStage(void);
extern void StgModel_Cull(void *view);
extern void StgModel_Draw(void *view);
extern void StgFx_Init(void);
extern void StgFx_Term(void);
extern void StgFx_DrawPreNoCheck(void);
extern void StgFx_DrawNop(void);
extern void StgFx_DrawPost(void);
extern void StgFx_DrawOverlay(void);
extern void StgBlur_SetCenter(s32 view, Vec4 *center, s32 screenSpace);
extern void StgBlur_SetColor0Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
extern void StgBlur_SetColor1Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
extern void StgBlur_SetColor2Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
extern void StgBlur_SetColor3Rgba(s32 view, u8 r, u8 g, u8 b, u8 a);
extern s32 ScrWarp_Spawn(s32 view, Vec4 *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);
extern void ScrXfade_RequestCapture(void);
extern void ScrXfade_Start(s32 request, f32 seconds);
extern void BtlObjDraw_Draw(void);
extern void Gfx_MarkPass(s32 pass);
extern void Gfx_AddDefaultEnv(void);
extern void Ot_Init(void);
extern void Ot_Term(void);
extern s32 Ot_Draw(void);
extern void Dma_ResetBuffers(void);
extern void Adx_StopAll(void);
extern void Load_RunBlocking(void);
extern void Dbg_ProfMark(void *prof);
extern void Dbg_ProfColor(void *prof, u32 color);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);
extern void DemoCam_Init(void);
extern void DemoCam_Term(void);
extern void DemoCam_SetAnim(void *anim);
extern s32 DemoCam_Update(void);
extern f32 DemoCam_GetLength(void);
extern f32 DemoCam_GetTime(void);
extern void DemoCam_SetTime(f32 time);
extern s32 DemoCam_IsActive(void);
extern void DemoCam_StartAuto(void);
extern void DemoCam_AddShake(f32 time);
extern f32 DemoCam_GetShakeTime(void);
extern void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot);
extern void DemoCam_ClearFixed(void);

extern u8 gBattleProf[];
extern void * __ptr32 __uptr gBtlCamView;


extern void *File_Request3(s32 id, void *buf, s32 unused) __asm__("File_Request");


ShenScene * __ptr32 __uptr gShenScene = 0;




extern s32 gPortStoryWishFilm;
# 149 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c"
static inline void ShenScene_PlaySe(s32 id, s32 volume) {
    Snd_PlaySeEx(2, id, volume, 0, 0);
    Snd_PlaySeEx(2, id, volume, 0, 0);
}


typedef Vec4 ShenVec __attribute__((aligned(16)));


static inline void ShenScene_SetBlur(u8 a3, u8 a0, u8 a1, u8 a2) {
    StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, a3);
    StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, a0);
    StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, a1);
    StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, a2);
}


# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  struct _iobuf {
    char *_ptr;
    int _cnt;
    char *_base;
    int _flag;
    int _file;
    int _charbuf;
    int _bufsiz;
    char *_tmpfname;
  };
  typedef struct _iobuf FILE;
# 78 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 1 3




  typedef long _off_t;

  typedef long off32_t;





  __extension__ typedef long long _off64_t;

  __extension__ typedef long long off64_t;
# 26 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 3
typedef off32_t off_t;
# 79 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

__attribute__ ((__dllimport__)) FILE *__cdecl __acrt_iob_func(unsigned index);


  __attribute__ ((__dllimport__)) FILE *__cdecl __iob_func(void);
# 102 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __extension__ typedef long long fpos_t;
# 142 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);

extern
  __attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));

extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);

extern
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
# 560 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;

  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;

  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl scanf(const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...) ;






#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vscanf(const char * __restrict__ Format, va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vsscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vscanf (__format, __local_argv);
  }


#pragma GCC diagnostic pop






  __attribute__ ((__dllimport__)) int __cdecl _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _flsbuf(int _Ch,FILE *_File);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);

  void __cdecl clearerr(FILE *_File);
  int __cdecl fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fcloseall(void);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fdopen(int _FileHandle,const char *_Mode);

  int __cdecl feof(FILE *_File);
  int __cdecl ferror(FILE *_File);
  int __cdecl fflush(FILE *_File);
  int __cdecl fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fgetchar(void);
  int __cdecl fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __cdecl fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__cdecl fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fileno(FILE *_File);



  __attribute__ ((__dllimport__)) char *__cdecl _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _flushall(void);
  FILE *__cdecl fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __cdecl fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fputchar(int _Ch);
  int __cdecl fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __cdecl fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__cdecl freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  int __cdecl fsetpos(FILE *_File,const fpos_t *_Pos);
  int __cdecl fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __cdecl fseek(FILE *_File,long _Offset,int _Origin);
  long __cdecl ftell(FILE *_File);



  __attribute__ ((__dllimport__)) int __cdecl _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __cdecl _ftelli64(FILE *_File);
# 684 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int fseeko64(FILE* stream, _off64_t offset, int whence);
  int fseeko(FILE* stream, _off_t offset, int whence);

  _off_t ftello(FILE * stream);
  _off64_t ftello64(FILE * stream);
# 705 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  size_t __cdecl fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __cdecl getc(FILE *_File);
  int __cdecl getchar(void);
  __attribute__ ((__dllimport__)) int __cdecl _getmaxstdio(void);
  char *__cdecl gets(char *_Buffer) ;
  int __cdecl _getw(FILE *_File);


  void __cdecl perror(const char *_ErrMsg);


  __attribute__ ((__dllimport__)) int __cdecl _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__cdecl _popen(const char *_Command,const char *_Mode);





  int __cdecl putc(int _Ch,FILE *_File);
  int __cdecl putchar(int _Ch);
  int __cdecl puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _putw(int _Word,FILE *_File);


  int __cdecl remove(const char *_Filename);
  int __cdecl rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __cdecl _unlink(const char *_Filename);

  int __cdecl unlink(const char *_Filename) ;


  void __cdecl rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _rmtmp(void);
  void __cdecl setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __cdecl _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _get_output_format(void);
  int __cdecl setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
# 765 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scprintf(const char * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;

  FILE *__cdecl tmpfile(void) ;
  char *__cdecl tmpnam(char *_Buffer);
  int __cdecl ungetc(int _Ch,FILE *_File);
# 787 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
# 854 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"






  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_vsnprintf(char * __restrict__ d,size_t n,const char * __restrict__ format,va_list arg)
                                                                         ;

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv)
  {



    return __ms_vsnprintf (__stream, __n, __format, __local_argv);
  }

  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
# 892 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __ms_vsnprintf (__stream, __n, __format, __local_argv);
  __builtin_va_end( __local_argv );
  return __retval;
}
# 947 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic pop




  __attribute__ ((__dllimport__)) int __cdecl _vscprintf(const char * __restrict__ _Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __cdecl _get_printf_count_output(void);




                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);

                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);

                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wscanf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);

                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wprintf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);
# 1239 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl wscanf(const wchar_t * __restrict__ _Format,...) ;

  int __cdecl __ms_vwscanf (const wchar_t * __restrict__ , va_list);
  int __cdecl __ms_vfwscanf (FILE * __restrict__ ,const wchar_t * __restrict__ ,va_list);
  int __cdecl __ms_vswscanf (const wchar_t * __restrict__ ,const wchar_t * __restrict__ ,va_list);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfwscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vswscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (1)))
  int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vwscanf (__format, __local_argv);
  }



  int __cdecl fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __cdecl wprintf(const wchar_t * __restrict__ _Format,...);
  int __cdecl vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __cdecl vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1283 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);


  wint_t __cdecl fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwchar(void);
  wint_t __cdecl fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwchar(wchar_t _Ch);
  wint_t __cdecl getwc(FILE *_File);
  wint_t __cdecl getwchar(void);
  wint_t __cdecl putwc(wchar_t _Ch,FILE *_File);
  wint_t __cdecl putwchar(wchar_t _Ch);
  wint_t __cdecl ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__cdecl fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __cdecl fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __cdecl _putws(const wchar_t *_Str);
# 1365 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1379 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl __ms_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __cdecl __ms_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...)
  {
    int r;
    va_list argp;
    __builtin_va_start (argp, format);
    r = _vsnwprintf (s, n, format, argp);
    __builtin_va_end (argp);
    return r;
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int __cdecl vsnwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg)
  {
    return _vsnwprintf(s,n,format,arg);
  }





  __attribute__ ((__dllimport__)) int __cdecl _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);



# 1 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 2 3
# 25 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vswprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return vsnwprintf( __stream, __count, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int swprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv;

  __builtin_va_start( __local_argv, __format );
  __retval = vswprintf( __stream, __count, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 1407 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1416 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;



  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) FILE *__cdecl _wpopen(const wchar_t *_Command,const wchar_t *_Mode);




  __attribute__ ((__dllimport__)) int __cdecl _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _ungetwc_nolock(wint_t _Ch,FILE *_File);
# 1472 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) void __cdecl _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __cdecl _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __cdecl _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __cdecl _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _ungetc_nolock(int _Ch,FILE *_File);





  char *__cdecl tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __cdecl fcloseall(void) ;
  FILE *__cdecl fdopen(int _FileHandle,const char *_Format) ;
  int __cdecl fgetchar(void) ;
  int __cdecl fileno(FILE *_File) ;
  int __cdecl flushall(void) ;
  int __cdecl fputchar(int _Ch) ;
  int __cdecl getw(FILE *_File) ;
  int __cdecl putw(int _Ch,FILE *_File) ;
  int __cdecl rmtmp(void) ;
# 1514 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
# 1528 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
# 1537 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
void __cdecl __mingw_str_free(void *ptr);






  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
# 1568 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);







#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl clearerr_s(FILE *_File);

  size_t __cdecl fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 494 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fprintf_s(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _fscanf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fscanf_s(FILE *_File, const char *_Format, ...);
  int __cdecl printf_s(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl scanf_s(const char *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _fscanf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_s_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl sscanf_s(const char *_Src,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s(const char *_Src,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  int __cdecl vfprintf_s(FILE *_File,const char *_Format,va_list _ArgList);
  int __cdecl vprintf_s(const char *_Format,va_list _ArgList);

  int __cdecl vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl vsprintf_s(char *_DstBuf,size_t _Size,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl sprintf_s(char *_DstBuf,size_t _DstSize,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p(FILE *_File,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p(const char *_Format,...);
  __declspec(dllimport) int __cdecl _vscprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_l(char *_DstBuf,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_l(char *_DstBuf,const char *_Format,_locale_t,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_s_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *,_locale_t _Locale,va_list _ArgList);
# 568 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);

  __attribute__ ((__dllimport__)) char* __cdecl gets_s(char*,rsize_t);


  __attribute__ ((__dllimport__)) errno_t __cdecl tmpnam_s(char*,rsize_t);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws_s(wchar_t *_Str,size_t _SizeInWords);
# 786 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fwprintf_s(FILE *_File,const wchar_t *_Format,...);
  int __cdecl wprintf_s(const wchar_t *_Format,...);
  int __cdecl vfwprintf_s(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  int __cdecl vwprintf_s(const wchar_t *_Format,va_list _ArgList);

  int __cdecl vswprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,va_list _ArgList);

  int __cdecl swprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,...);


  __attribute__ ((__dllimport__)) int __cdecl _wprintf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_s_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fwscanf_s(FILE *_File, const wchar_t *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_s_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl swscanf_s(const wchar_t *_Src,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl wscanf_s(const wchar_t *_Format, ...);







  __attribute__ ((__dllimport__)) errno_t __cdecl _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);



  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p(FILE *_File,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p(const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vswprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p(const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vscwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl __swprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,...);
  __attribute__ ((__dllimport__)) int __cdecl __vswprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,va_list _Args);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_l(const wchar_t *_Format,_locale_t _Locale,...);





  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 1582 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 167 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
extern char *getenv(const char *);
extern int Port_SpaceWishChosen(void);
static int farewellFrame=-1,orbitFrame=-1,launchFrame=-1;
void SpaceWish_StartFarewell(void){
    if(gShenScene)farewellFrame=gShenScene->frame;
}
static int SpaceWish_Active(void);
static int spaceCueFrame=-1, entranceSlot=-1;
static u8 * __ptr32 __uptr entranceObj;
static void SpaceWish_RevealCue(void) {
    spaceCueFrame=gShenScene->frame;
    if(getenv("BT3_SND_VERBOSE")) ({ __auto_type __r2l1 = (spaceCueFrame); __auto_type __r2l2 = ("space wish: reveal cue and close-up at scene frame %d\n"); __auto_type __r2l3 = ((__acrt_iob_func(2))); fprintf(__r2l3, __r2l2, __r2l1); });
}

s32 ShenScene_StepSeq(ShenSeq *seq) {
    Mtx44 m;
    ShenVec center;
    f32 lo;
    f32 hi;
    ShenActor * __ptr32 __uptr actor;
    Ramp * __ptr32 __uptr ramp;
    ShenScene * __ptr32 __uptr work;
    f32 shake;
    f32 zero;
    f32 half;
    s32 dragon;
    s32 frame;
    s32 volume;

    switch (seq->step) {
    case 0: {
        ShenActor * __ptr32 __uptr dragon;
        ShenActor * __ptr32 __uptr balls;
        ShenScene * __ptr32 __uptr w;

        if(SpaceWish_Active()){spaceCueFrame= farewellFrame= orbitFrame= launchFrame= -1;}
        Mtx_StoreIdentity(&m);
        ShenScene_NextCam(seq);
        dragon = &gShenScene->actor[0];
        (*(u32 * __ptr32 __uptr )((dragon->obj) + 0xA40)) &= ~0x02000000;
        BtlObjXf_SetMtx(dragon->obj, &m);
        BtlObjAnim_PlayModel(dragon->obj, 0, 2);
        if(entranceObj){
            (*(u32 * __ptr32 __uptr )((entranceObj) + 0xA40))&=~0x02000002u;
            BtlObjXf_SetMtx(entranceObj,&m);
            BtlObjAnim_PlayModel(entranceObj,0,2);
            BtlObj_SetUnkB30(entranceObj,0x40);
        }
        BtlObj_SetUnkB30(dragon->obj, 0x40);
        w = gShenScene;
        balls = &w->actor[1];
        (*(u32 * __ptr32 __uptr )((balls->obj) + 0xA40)) &= ~0x02000000;
        BtlObjXf_SetMtx(balls->obj, &m);
        BtlObjAnim_PlayModel(balls->obj, 0, 2);
        Ramp_Start(((Ramp * __ptr32 __uptr )(&w->actor[1])->ramp), 0x800000p-24f, 0x0p0f, 0xfe0000p-17f);
        BtlObj_SetUnkB30(balls->obj, (u8)(u32)((Ramp * __ptr32 __uptr )(balls)->ramp)->value);
        seq->step++;
        break;
    }
    case 1:
        ramp = ((Ramp * __ptr32 __uptr )(&gShenScene->actor[1])->ramp);
        actor = &gShenScene->actor[1];
        if (Ramp_Step(ramp)) {
            if (((Ramp * __ptr32 __uptr )(actor)->ramp)->value == 0x0p0f) {
                Ramp_Start(ramp, 0x800000p-24f, 0x0p0f, 0xfe0000p-17f);
            } else {
                Ramp_Start(ramp, 0x800000p-24f, 0xfe0000p-17f, 0x0p0f);
            }
        }
        lo = 0x0p0f;
        hi = 0x800000p-23f;
        BtlObj_SetUnkB30(actor->obj, (u8)(u32)((Ramp * __ptr32 __uptr )(actor)->ramp)->value);
        if (!SpaceWish_Active() && DemoCam_GetTime() >= 0xb10000p-15f) {
            static const ShenVec c = {0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f};

            center = c;
            ShenScene_SetBlur(0x40, 0, (u32)lo, (u32)(hi * 0x800000p-16f));
            StgBlur_SetCenter(0, &center, 0);
        }
        if (!ShenScene_IsCamEnd()) {
            break;
        }
        seq->step++;

    case 2: {
        if(SpaceWish_Active() && spaceCueFrame<0) {
            ShenScene_PlaySe(0x3E,0x7F);
            SpaceWish_RevealCue();
            seq->seStep=1;
        }
        work = gShenScene;
        zero = 0x0p0f;
        half = 0x800000p-24f;
        BtlObjAnim_PlayModel(work->actor[0].obj, 1, 2);
        Ramp_Start(((Ramp * __ptr32 __uptr )(&work->actor[0])->ramp), 0x800000p-22f, 0x800000p-17f, zero);
        (*(u32 * __ptr32 __uptr )((gShenScene->actor[1].obj) + 0xA40)) &= ~2;
        {
            ShenVec p[3] = {
                {0xdc28f5p-24f, (-0xb5f958p-17f), (-0x98e353p-19f), 0x800000p-23f},
                {(-0xe41893p-24f), (-0xa9bc6ap-16f), (-0x851581p-18f), 0x800000p-23f},
                {(-0xcc49bap-25f), (-0xa3020cp-22f), (-0xa5ba5ep-20f), 0x800000p-23f},
            };
            ShenVec r[3] = {
                {0xab851ep-20f, 0x0p0f, 0x0p0f, 0x800000p-23f},
                {0x863958p-19f, (-0xd2b020p-24f), 0x0p0f, 0x800000p-23f},
                {0xa48b43p-21f, 0xe46a7ep-22f, 0x0p0f, 0x800000p-23f},
            };

            dragon = gShenScene->dragon;
            r[dragon].x = r[dragon].x * 0xc90fdap-22f / 0xb40000p-16f;
            r[dragon].y = r[dragon].y * 0xc90fdap-22f / 0xb40000p-16f;
            r[dragon].z = r[dragon].z * 0xc90fdap-22f / 0xb40000p-16f;
            DemoCam_SetFixedPose(&p[dragon], &r[dragon]);
            DemoCam_AddShake(0x800000p-23f);
            p[dragon].z = zero;
            p[dragon].x = zero;
            ScrWarp_Spawn(0, &p[dragon], 0xf33333p-22f, 0xa00000p-20f, 0xc80000p-18f, 0xa00000p-20f, half);
        }
        ScrXfade_RequestCapture();
        ScrXfade_Start(1, half);
        ShenScene_SetState(1);
        seq->step++;
    }

    case 3:
        ramp = ((Ramp * __ptr32 __uptr )(&gShenScene->actor[0])->ramp);
        actor = &gShenScene->actor[0];
        if (Ramp_Step(ramp)) {
            if (((Ramp * __ptr32 __uptr )(actor)->ramp)->value == 0x0p0f) {
                Ramp_Start(ramp, 0x800000p-22f, 0x0p0f, 0x800000p-17f);
            } else {
                Ramp_Start(ramp, 0x800000p-22f, 0x800000p-17f, 0x0p0f);
            }
        }
        BtlObj_SetUnkB30(actor->obj, (u8)(u32)((Ramp * __ptr32 __uptr )(actor)->ramp)->value);
        {
            static const ShenVec c = {0x0p0f, (-0x999999p-25f), 0x8cccccp-24f, 0x800000p-23f};

            center = c;
            shake = DemoCam_GetShakeTime();
            ShenScene_SetBlur((u32)(shake * 0xc00000p-17f), (u32)(shake * 0x0p0f), (u32)(shake * 0xd00000p-18f), (u32)(shake * 0x800000p-16f));
            StgBlur_SetCenter(0, &center, 0);
        }
        if (ShenScene_GetState() != 3) {
            break;
        }
        ShenScene_SetState(0);
        ScrXfade_RequestCapture();
        ScrXfade_Start(1, 0x800000p-23f);
        seq->step++;
        break;
    case 4:
        DemoCam_ClearFixed();
        ShenScene_NextCam(seq);
        (*(u32 * __ptr32 __uptr )((gShenScene->actor[0].obj) + 0xA40)) &= ~2;
        {
            ShenActor * __ptr32 __uptr balls = &gShenScene->actor[1];

            (*(u32 * __ptr32 __uptr )((balls->obj) + 0xA40)) |= 2;
            if(!SpaceWish_Active())BtlObjAnim_PlayModel(balls->obj, 1, 1);
            BtlObj_SetUnkB30(balls->obj, 0x7F);
        }
        seq->step++;

    case 5:
        if (SpaceWish_Active()?(launchFrame>=0 && gShenScene->frame-launchFrame>=58):ShenScene_IsCamEnd()) {
            Fade_Start(0, 0, 0x800000p-23f);
            seq->step++;
        }
        break;
    case 6:
        if (Fade_IsDone(0)) {
            return 1;
        }
        break;
    default:
        return 1;
    }
    frame = gShenScene->frame;
    switch (seq->seStep) {
    case 0:
        if (!((u32)seq->step < 2)) {
            break;
        }
        if (DemoCam_GetTime() < 0xb10000p-15f) {
            f32 level = 0x800000p-23f - DemoCam_GetTime() / 0xd20000p-15f;

            if (frame % 27 == 0) {
                volume = level * 0xfe0000p-17f;
                ShenScene_PlaySe(0x3D, volume);
            }
        } else {
            ShenScene_PlaySe(0x3E, 0x7F);
            if(SpaceWish_Active()) SpaceWish_RevealCue();
            seq->seStep++;
        }
        break;
    case 1:
        if (seq->step == 4) {
            if(SpaceWish_Active()){
                orbitFrame=frame;
                if(getenv("BT3_SND_VERBOSE"))({ __auto_type __r2l4 = (farewellFrame); __auto_type __r2l5 = (frame); __auto_type __r2l6 = ("space farewell orbit %d, voice %d\n"); __auto_type __r2l7 = ((__acrt_iob_func(2))); fprintf(__r2l7, __r2l6, __r2l5, __r2l4); });
            }
            ShenScene_PlaySe(0x3F, 0x7F);
            seq->seStep++;
        }
        break;
    case 2:
        if (SpaceWish_Active() ?
            (orbitFrame>=0 && seq->step>=5 && (DemoCam_GetLength()>=0xa10000p-15f && seq->camIdx>=2 ?
                DemoCam_GetTime()>=0xa10000p-15f : frame-orbitFrame>=161)) : DemoCam_GetTime()>=0xa10000p-15f) {
            if(SpaceWish_Active()){
                launchFrame=frame;
                if(getenv("BT3_SND_VERBOSE"))({ __auto_type __r2l8 = (DemoCam_GetTime()); __auto_type __r2l9 = (frame); __auto_type __r2l10 = ("space farewell launch %d, camera %.1f\n"); __auto_type __r2l11 = ((__acrt_iob_func(2))); fprintf(__r2l11, __r2l10, __r2l9, __r2l8); });
            }
            ShenScene_PlaySe(0x40, 0x7F);
            seq->seStep++;
        }
        break;
    }
    return 0;
}
# 400 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c"
extern char *getenv(const char *);
static int SpaceWish_Active(void) {
    return !gPortStoryWishFilm && gShenScene && gShenScene->dragon==2 && Port_SpaceWishChosen();
}

s32 ShenScene_StepLoad(ShenJob *job) {
    ShenCommon * __ptr32 __uptr res = (ShenCommon * __ptr32 __uptr )gCommonRes->unk20;
    ShenActor * __ptr32 __uptr actor;
    s32 i;
    void * __ptr32 __uptr slot;
    ShenScene * __ptr32 __uptr work;

    switch (job->state) {
    case 0: {
        s32 files[3][2] = {{0xD3C, 0xD46}, {0xD3D, 0xD46}, {0xD45, 0xD47}};


        if(!gPortStoryWishFilm && getenv("BT3_ESENCIA_INTERFACE")){
            files[0][0]=0x43001af4; files[0][1]=0x43001af5;
            files[1][0]=0x43001ef4; files[2][0]=0x43001ef5;
        }
        if(SpaceWish_Active()) {files[2][0]=0x43001ef1;files[2][1]=0x43001ef2;}
        if(gPortStoryWishFilm&&gShenScene->dragon==0){files[0][0]=0x43001AF4;files[0][1]=0x43001AF5;}




        res->stage = ({ __auto_type __r2l12 = (SpaceWish_Active() ? 0x43001ef0 : (gPortStoryWishFilm ? 0x171 + 12 : gShenScene->dragon + 0x194)); File_Request3(__r2l12, 0, 0); });



        for (i = 0; i < 2; i++) {
            ShenActor * __ptr32 __uptr a = &gShenScene->actor[i];

            a->id = BtlRes_Request(0, files[gShenScene->dragon][i], -1, -1);
        }
        entranceObj=0;
        entranceSlot=SpaceWish_Active()?BtlRes_Request(0,0x43001ef3,-1,-1):-1;
        job->state++;
        break;
    }
    case 1:
        if (File_UpdateRequests() == 0) {
            return 0;
        }
        for (i = 0; i < 2; i++) {
            actor = &gShenScene->actor[i];
            slot = BtlRes_GetSlot(actor->id);
            if (i == 0) {
                actor->id = BtlObj_Create(1, slot, 1);
            } else {
                actor->id = BtlObj_Create(3, slot, 1);
            }
            actor->obj = BtlObj_Get(actor->id);
        }
        if(entranceSlot>=0) {
            void * __ptr32 __uptr entranceRes=BtlRes_GetSlot(entranceSlot);
            if(entranceRes){
                int id=BtlObj_Create(1,entranceRes,1);
                if(id>=0)entranceObj=BtlObj_Get(id);
            }
        }
        return 1;
    default:
        return 1;
    }
    return 0;
}


void ShenScene_InitCams(ShenSeq *seq) {
    ShenActor * __ptr32 __uptr actor = &gShenScene->actor[0];
    void * __ptr32 __uptr * __ptr32 __uptr cams = seq->cams;
    s32 i;

    for (i = 0; i < 2; i++) {

        {void* __ptr32 __uptr * __ptr32 __uptr cams=((void * __ptr32 __uptr * __ptr32 __uptr )((actor->obj) + 0x908));if(!cams[0] && (gPortStoryWishFilm || getenv("BT3_ESENCIA_INTERFACE")))cams=(void* __ptr32 __uptr * __ptr32 __uptr )(actor->obj+0xB0);seq->cams[i]=cams[i];}



    }
    seq->camIdx = 0;
    seq->cam = *cams;
}


s32 ShenScene_NextCam(ShenSeq *seq) {
    if (seq->cam != 0) {
        DemoCam_SetAnim(seq->cam);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAuto();
        seq->camIdx++;
        if (seq->camIdx >= 2) {
            seq->cam = 0;
        } else {
            seq->cam = seq->cams[seq->camIdx];
        }
        return 1;
    }
    return 0;
}


s32 ShenScene_IsCamEnd(void) {
    f32 time = DemoCam_GetTime();

    if (time >= DemoCam_GetLength()) {
        return 1;
    }
    return 0;
}


s32 ShenScene_RunSeq(void) {
    ShenSeq * __ptr32 __uptr seq = &gShenScene->seq;

    if (seq->fn != 0) {
        if (((__typeof__(*(seq->fn)) *)(seq->fn))(seq) == 0) {
            return 0;
        }
        seq->fn = 0;
    }
    return 1;
}


void ShenScene_StartSeq(void) {
    ShenSeq * __ptr32 __uptr seq = &gShenScene->seq;

    memset(seq, 0, sizeof(ShenSeq));
    seq->fn = ShenScene_StepSeq;
    ShenScene_InitCams(seq);
}


void ShenScene_Nop(void) {
}


s32 ShenScene_GetState(void) {
    return gShenScene->seq.state;
}


void ShenScene_SetState(s32 state) {
    ShenSeq * __ptr32 __uptr seq = &gShenScene->seq;

    if (state == 3 && ShenScene_GetState() != 1) {
        return;
    }
    seq->state = state;
}


void ShenScene_Nop2(void) {
}


# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/shen_glint.inc" 1


extern int Port_Setting(const char *, int);
typedef struct ShenGlint {
    u32 offset;
    u16 phase;
    u16 vertices;
} ShenGlint;

static void Shen_UpdateGlints(void) {
    u8 * __ptr32 __uptr obj = gShenScene->actor[0].obj;
    u8 * __ptr32 __uptr file;
    u32 meshOfs, count, bytes, i;
    ShenGlint * __ptr32 __uptr entry;
    int motion;
    if (!obj) return;
    file = *(u8 * __ptr32 __uptr * __ptr32 __uptr )(obj + 0x18);
    if (!file) return;
    meshOfs = *(u32 * __ptr32 __uptr )(file + 0x6c);
    if (meshOfs < 160 || meshOfs > 16384) return;
    if (*(u32 * __ptr32 __uptr )(file + 144) != 0x544e4c47 || *(u32 * __ptr32 __uptr )(file + 148) != 1) return;
    count = *(u32 * __ptr32 __uptr )(file + 152);
    bytes = *(u32 * __ptr32 __uptr )(file + 156);
    if (count > (meshOfs-160)/sizeof(ShenGlint) || bytes < 148) return;
    motion = Port_Setting("mod_title_motion",1);
    entry = (ShenGlint * __ptr32 __uptr )(file + 160);
    for (i=0; i<count; ++i) {
        u32 j, step = ((u32)gShenScene->frame + entry[i].phase) & 127;
        u32 slot = 0;
        if (entry[i].vertices != 3 || (entry[i].offset & 3) || entry[i].offset > bytes-100) continue;
        if (motion && step < 17) {
            u32 level = step <= 8 ? step : 16-step;
            slot = level >= 7 ? 7 : level >= 5 ? 3 : level >= 3 ? 1 : 10;
        }
        for (j=0; j<3; ++j) {
            f32 * __ptr32 __uptr u = (f32 * __ptr32 __uptr )(file + meshOfs + entry[i].offset + 48*j);
            *u = (slot + 0x800000p-24f)/0x800000p-19f;
        }
    }
}
# 560 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/scene.inc" 1

extern u8 *BtlObj_GetNode(void *,s32);
extern void SpaceWish_ApplyCamera(float, float, float, float, float);
typedef struct WishJointPose { int node,parent; float basis[4][3]; } WishJointPose;
static const WishJointPose spacePose[] = {
# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/pose.inc" 1
{0,0,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x0p0f,0x0p0f}}},
{2,0,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x0p0f,0x0p0f}}},
{3,2,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x0p0f,0x0p0f}}},
{4,3,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0x8a3d6dp-23f}}},
{5,4,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0xccccc6p-25f),(-0xeb8516p-24f)}}},
{6,5,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x947ad0p-24f),(-0xbae146p-22f)}}},
{7,6,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x947ad0p-24f),(-0xbae146p-22f)}}},
{8,5,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xcccccep-24f),(-0xfae144p-24f),(-0xeffffcp-21f)}}},
{9,8,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xef5c26p-22f),(-0xeb8514p-25f),(-0xde1476p-21f)}}},
{10,9,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0x9147a9p-20f),0xeb851bp-25f,(-0xb33360p-24f)}}},
{11,10,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xf75c20p-20f),0xd70a3ap-25f,0xa00007p-20f}}},
{12,11,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xb87adcp-19f),0xe147aap-25f,0xb570a4p-19f}}},
{13,12,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xec51e6p-19f),0xe147aap-25f,0x858520p-18f}}},
{14,5,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xcccccep-24f,(-0xfae144p-24f),(-0xeffffcp-21f)}}},
{15,14,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xef5c26p-22f,(-0xeb8514p-25f),(-0xde1476p-21f)}}},
{16,15,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x9147a9p-20f,0xeb851bp-25f,(-0xb33360p-24f)}}},
{17,16,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xf75c20p-20f,0xd70a3ap-25f,0xa00007p-20f}}},
{18,17,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xb87adcp-19f,0xe147aap-25f,0xb570a4p-19f}}},
{19,18,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xec51e6p-19f,0xe147aap-25f,0x858520p-18f}}},
{20,4,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0x970a46p-21f}}},
{21,20,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xc66669p-20f}}},
{22,21,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xa0a3d7p-19f}}},
{23,22,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0x999997p-22f),(-0xb3332fp-23f),0xde1479p-19f}}},
{24,23,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xc28f58p-22f),0xd70a38p-23f,0xdbae14p-19f}}},
{25,24,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{(-0xca3d6cp-22f),0xef5c23p-22f,0xc147adp-19f}}},
{26,22,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x999997p-22f,(-0xb3332fp-23f),0xde1479p-19f}}},
{27,26,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xc28f58p-22f,0xd70a38p-23f,0xdbae14p-19f}}},
{28,27,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0xca3d6cp-22f,0xef5c23p-22f,0xc147adp-19f}}},
{29,22,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xde3d7ep-19f}}},
{30,29,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0x8dae1cp-18f}}},
{31,30,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xac8f65p-18f}}},
{32,31,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xcb47b9p-18f}}},
{33,32,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xea000dp-18f}}},
{34,33,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0x845c2fp-17f}}},
{35,34,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0x93a3dep-17f}}},
{36,35,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xa30009p-17f}}},
{37,36,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xb2666fp-17f}}},
{38,37,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xc1c298p-17f}}},
{39,38,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xd10a48p-17f}}},
{40,39,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xe07aebp-17f}}},
{41,40,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,(-0x91eb81p-23f),0xefe151p-17f}}},
{42,2,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xc6147ap-20f}}},
{43,42,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xa07ae4p-19f}}},
{44,43,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xdd999cp-19f}}},
{45,44,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0x8d5c2ap-18f}}},
{46,45,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xabeb86p-18f}}},
{47,46,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xca7ae1p-18f}}},
{48,47,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0xe90a3dp-18f}}},
{49,48,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0x83cccep-17f}}},
{50,49,{{0x800000p-23f,0x0p0f,0x0p0f},{0x0p0f,0x800000p-23f,0x0p0f},{0x0p0f,0x0p0f,0x800000p-23f},{0x0p0f,0x9bc284p-18f,0x933334p-17f}}}
# 7 "/tmp/bt3-wish-orbita-fluida/src/battle/scene.inc" 2
};
extern float Mathf_Sin(float);
typedef struct { int offset; float u,v; } SkyPoint;
typedef struct { int unused; u8 * __ptr32 __uptr data; } WishStage;
extern WishStage * __ptr32 __uptr gBtlStage;
static const SkyPoint skyPoints[]={
# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/cielo.inc" 1
{45240,0xcccccdp-28f,(-0xf33332p-24f)},
{45288,0x99999ap-27f,(-0x800000p-23f)},
{45336,0xcccccdp-28f,(-0xf33332p-24f)},
{45384,0xccccccp-27f,(-0xf33332p-24f)},
{45432,0xccccccp-27f,(-0xe66665p-24f)},
{45480,0x99999ap-26f,(-0xe66665p-24f)},
{45528,0x99999ap-26f,(-0xd9999ap-24f)},
{45576,0x99999ap-26f,(-0xe66665p-24f)},
{45624,0xcccccdp-26f,(-0xd9999ap-24f)},
{45672,0xcccccdp-26f,(-0xe66665p-24f)},
{45720,0xcccccdp-26f,(-0xd9999ap-24f)},
{45768,0x800000p-25f,(-0xd9999ap-24f)},
{45816,0x800000p-25f,(-0xcccccdp-24f)},
{45864,0x800000p-25f,(-0xd9999ap-24f)},
{45912,0x99999ap-25f,(-0xcccccdp-24f)},
{45960,0x99999ap-25f,(-0xd9999ap-24f)},
{46008,0x99999ap-25f,(-0xcccccdp-24f)},
{46056,0xb33332p-25f,(-0xcccccdp-24f)},
{46104,0xb33332p-25f,(-0xc00000p-24f)},
{46152,0xb33332p-25f,(-0xcccccdp-24f)},
{46200,0xcccccdp-25f,(-0xc00000p-24f)},
{46248,0xcccccdp-25f,(-0xcccccdp-24f)},
{46296,0xcccccdp-25f,(-0xc00000p-24f)},
{46344,0xe66665p-25f,(-0xc00000p-24f)},
{46392,0xe66665p-25f,(-0xb33332p-24f)},
{46440,0xe66665p-25f,(-0xc00000p-24f)},
{46488,0x800000p-24f,(-0xb33332p-24f)},
{46536,0x800000p-24f,(-0xc00000p-24f)},
{46584,0x800000p-24f,(-0xb33332p-24f)},
{46632,0x8ccccdp-24f,(-0xb33332p-24f)},
{46680,0x8ccccdp-24f,(-0xa66665p-24f)},
{46728,0x8ccccdp-24f,(-0xb33332p-24f)},
{46776,0x99999ap-24f,(-0xa66665p-24f)},
{46824,0x99999ap-24f,(-0xb33332p-24f)},
{46872,0x99999ap-24f,(-0xa66665p-24f)},
{46920,0xa66665p-24f,(-0xa66665p-24f)},
{46968,0xa66665p-24f,(-0x99999ap-24f)},
{47016,0xa66665p-24f,(-0xa66665p-24f)},
{47064,0xb33332p-24f,(-0x99999ap-24f)},
{47112,0xb33332p-24f,(-0xa66665p-24f)},
{47160,0xb33332p-24f,(-0x99999ap-24f)},
{47208,0xc00000p-24f,(-0x99999ap-24f)},
{47256,0xc00000p-24f,(-0x8ccccdp-24f)},
{47304,0xc00000p-24f,(-0x99999ap-24f)},
{47352,0xcccccdp-24f,(-0x8ccccdp-24f)},
{47400,0xcccccdp-24f,(-0x99999ap-24f)},
{47448,0xcccccdp-24f,(-0x8ccccdp-24f)},
{47496,0xd9999ap-24f,(-0x8ccccdp-24f)},
{47544,0xd9999ap-24f,(-0x800000p-24f)},
{47592,0xd9999ap-24f,(-0x8ccccdp-24f)},
{47640,0xe66665p-24f,(-0x800000p-24f)},
{47688,0xe66665p-24f,(-0x8ccccdp-24f)},
{47736,0xe66665p-24f,(-0x800000p-24f)},
{47784,0xf33332p-24f,(-0x800000p-24f)},
{47832,0xe66665p-24f,(-0xe66665p-25f)},
{47880,0xf33332p-24f,(-0x800000p-24f)},
{47928,0xf33332p-24f,(-0xe66665p-25f)},
{47976,0x800000p-23f,(-0x800000p-24f)},
{48024,0xf33332p-24f,(-0xe66665p-25f)},
{48072,0x800000p-23f,(-0xe66665p-25f)},
{48120,0xf33332p-24f,(-0xcccccdp-25f)},
{48168,0x800000p-23f,(-0xcccccdp-25f)},
{48216,0xf33332p-24f,(-0xb33332p-25f)},
{48324,0x0p0f,(-0xf33332p-24f)},
{48372,0xccccccp-29f,(-0x800000p-23f)},
{48420,0x0p0f,(-0xf33332p-24f)},
{48468,0xcccccdp-28f,(-0xf33332p-24f)},
{48516,0xcccccdp-28f,(-0xe66665p-24f)},
{48564,0xccccccp-27f,(-0xe66665p-24f)},
{48612,0xccccccp-27f,(-0xd9999ap-24f)},
{48660,0x99999ap-26f,(-0xd9999ap-24f)},
{48708,0x99999ap-26f,(-0xcccccdp-24f)},
{48756,0x99999ap-26f,(-0xd9999ap-24f)},
{48804,0xcccccdp-26f,(-0xcccccdp-24f)},
{48852,0xcccccdp-26f,(-0xd9999ap-24f)},
{48900,0xcccccdp-26f,(-0xcccccdp-24f)},
{48948,0x800000p-25f,(-0xcccccdp-24f)},
{48996,0x800000p-25f,(-0xc00000p-24f)},
{49044,0x800000p-25f,(-0xcccccdp-24f)},
{49092,0x99999ap-25f,(-0xc00000p-24f)},
{49140,0x99999ap-25f,(-0xcccccdp-24f)},
{49188,0x99999ap-25f,(-0xc00000p-24f)},
{49236,0xb33332p-25f,(-0xc00000p-24f)},
{49284,0xb33332p-25f,(-0xb33332p-24f)},
{49332,0xb33332p-25f,(-0xc00000p-24f)},
{49380,0xcccccdp-25f,(-0xb33332p-24f)},
{49428,0xcccccdp-25f,(-0xc00000p-24f)},
{49476,0xcccccdp-25f,(-0xb33332p-24f)},
{49524,0xe66665p-25f,(-0xb33332p-24f)},
{49572,0xe66665p-25f,(-0xa66665p-24f)},
{49620,0xe66665p-25f,(-0xb33332p-24f)},
{49668,0x800000p-24f,(-0xa66665p-24f)},
{49716,0x800000p-24f,(-0xb33332p-24f)},
{49764,0x800000p-24f,(-0xa66665p-24f)},
{49812,0x8ccccdp-24f,(-0xa66665p-24f)},
{49860,0x8ccccdp-24f,(-0x99999ap-24f)},
{49908,0x8ccccdp-24f,(-0xa66665p-24f)},
{49956,0x99999ap-24f,(-0x99999ap-24f)},
{50004,0x99999ap-24f,(-0xa66665p-24f)},
{50052,0x99999ap-24f,(-0x99999ap-24f)},
{50100,0xa66665p-24f,(-0x99999ap-24f)},
{50148,0xa66665p-24f,(-0x8ccccdp-24f)},
{50196,0xa66665p-24f,(-0x99999ap-24f)},
{50244,0xb33332p-24f,(-0x8ccccdp-24f)},
{50292,0xb33332p-24f,(-0x99999ap-24f)},
{50340,0xb33332p-24f,(-0x8ccccdp-24f)},
{50388,0xc00000p-24f,(-0x8ccccdp-24f)},
{50436,0xc00000p-24f,(-0x800000p-24f)},
{50484,0xc00000p-24f,(-0x8ccccdp-24f)},
{50532,0xcccccdp-24f,(-0x800000p-24f)},
{50580,0xcccccdp-24f,(-0x8ccccdp-24f)},
{50628,0xcccccdp-24f,(-0x800000p-24f)},
{50676,0xd9999ap-24f,(-0x800000p-24f)},
{50724,0xcccccdp-24f,(-0xe66665p-25f)},
{50772,0xd9999ap-24f,(-0x800000p-24f)},
{50820,0xd9999ap-24f,(-0xe66665p-25f)},
{50868,0xe66665p-24f,(-0x800000p-24f)},
{50916,0xd9999ap-24f,(-0xe66665p-25f)},
{50964,0xe66665p-24f,(-0xe66665p-25f)},
{51012,0xd9999ap-24f,(-0xcccccdp-25f)},
{51060,0xe66665p-24f,(-0xe66665p-25f)},
{51108,0xe66665p-24f,(-0xcccccdp-25f)},
{51156,0xf33332p-24f,(-0xe66665p-25f)},
{51204,0xe66665p-24f,(-0xcccccdp-25f)},
{51252,0xf33332p-24f,(-0xcccccdp-25f)},
{51300,0xe66665p-24f,(-0xb33332p-25f)},
{51408,0x0p0f,(-0xe66665p-24f)},
{51456,0x0p0f,(-0xf33332p-24f)},
{51504,0x0p0f,(-0xe66665p-24f)},
{51552,0xcccccdp-28f,(-0xe66665p-24f)},
{51600,0xcccccdp-28f,(-0xd9999ap-24f)},
{51648,0xccccccp-27f,(-0xd9999ap-24f)},
{51696,0xccccccp-27f,(-0xcccccdp-24f)},
{51744,0x99999ap-26f,(-0xcccccdp-24f)},
{51792,0x99999ap-26f,(-0xc00000p-24f)},
{51840,0x99999ap-26f,(-0xcccccdp-24f)},
{51888,0xcccccdp-26f,(-0xc00000p-24f)},
{51936,0xcccccdp-26f,(-0xcccccdp-24f)},
{51984,0xcccccdp-26f,(-0xc00000p-24f)},
{52032,0x800000p-25f,(-0xc00000p-24f)},
{52080,0x800000p-25f,(-0xb33332p-24f)},
{52128,0x800000p-25f,(-0xc00000p-24f)},
{52176,0x99999ap-25f,(-0xb33332p-24f)},
{52224,0x99999ap-25f,(-0xc00000p-24f)},
{52272,0x99999ap-25f,(-0xb33332p-24f)},
{52320,0xb33332p-25f,(-0xb33332p-24f)},
{52368,0xb33332p-25f,(-0xa66665p-24f)},
{52416,0xb33332p-25f,(-0xb33332p-24f)},
{52464,0xcccccdp-25f,(-0xa66665p-24f)},
{52512,0xcccccdp-25f,(-0xb33332p-24f)},
{52560,0xcccccdp-25f,(-0xa66665p-24f)},
{52608,0xe66665p-25f,(-0xa66665p-24f)},
{52656,0xe66665p-25f,(-0x99999ap-24f)},
{52704,0xe66665p-25f,(-0xa66665p-24f)},
{52752,0x800000p-24f,(-0x99999ap-24f)},
{52800,0x800000p-24f,(-0xa66665p-24f)},
{52848,0x800000p-24f,(-0x99999ap-24f)},
{52896,0x8ccccdp-24f,(-0x99999ap-24f)},
{52944,0x8ccccdp-24f,(-0x8ccccdp-24f)},
{52992,0x8ccccdp-24f,(-0x99999ap-24f)},
{53040,0x99999ap-24f,(-0x8ccccdp-24f)},
{53088,0x99999ap-24f,(-0x99999ap-24f)},
{53136,0x99999ap-24f,(-0x8ccccdp-24f)},
{53184,0xa66665p-24f,(-0x8ccccdp-24f)},
{53232,0xa66665p-24f,(-0x800000p-24f)},
{53280,0xa66665p-24f,(-0x8ccccdp-24f)},
{53328,0xb33332p-24f,(-0x800000p-24f)},
{53376,0xb33332p-24f,(-0x8ccccdp-24f)},
{53424,0xb33332p-24f,(-0x800000p-24f)},
{53472,0xc00000p-24f,(-0x800000p-24f)},
{53520,0xb33332p-24f,(-0xe66665p-25f)},
{53568,0xc00000p-24f,(-0x800000p-24f)},
{53616,0xc00000p-24f,(-0xe66665p-25f)},
{53664,0xcccccdp-24f,(-0x800000p-24f)},
{53712,0xc00000p-24f,(-0xe66665p-25f)},
{53760,0xcccccdp-24f,(-0xe66665p-25f)},
{53808,0xc00000p-24f,(-0xcccccdp-25f)},
{53856,0xcccccdp-24f,(-0xe66665p-25f)},
{53904,0xcccccdp-24f,(-0xcccccdp-25f)},
{53952,0xd9999ap-24f,(-0xe66665p-25f)},
{54000,0xcccccdp-24f,(-0xcccccdp-25f)},
{54048,0xd9999ap-24f,(-0xcccccdp-25f)},
{54096,0xcccccdp-24f,(-0xb33332p-25f)},
{54144,0xd9999ap-24f,(-0xcccccdp-25f)},
{54192,0xd9999ap-24f,(-0xb33332p-25f)},
{54240,0xe66665p-24f,(-0xcccccdp-25f)},
{54288,0xd9999ap-24f,(-0xb33332p-25f)},
{54336,0xe66665p-24f,(-0xb33332p-25f)},
{54384,0xd9999ap-24f,(-0x99999ap-25f)},
{54492,0x0p0f,(-0xd9999ap-24f)},
{54540,0x0p0f,(-0xe66665p-24f)},
{54588,0x0p0f,(-0xd9999ap-24f)},
{54636,0xcccccdp-28f,(-0xd9999ap-24f)},
{54684,0xcccccdp-28f,(-0xcccccdp-24f)},
{54732,0xccccccp-27f,(-0xcccccdp-24f)},
{54780,0xccccccp-27f,(-0xc00000p-24f)},
{54828,0x99999ap-26f,(-0xc00000p-24f)},
{54876,0x99999ap-26f,(-0xb33332p-24f)},
{54924,0x99999ap-26f,(-0xc00000p-24f)},
{54972,0xcccccdp-26f,(-0xb33332p-24f)},
{55020,0xcccccdp-26f,(-0xc00000p-24f)},
{55068,0xcccccdp-26f,(-0xb33332p-24f)},
{55116,0x800000p-25f,(-0xb33332p-24f)},
{55164,0x800000p-25f,(-0xa66665p-24f)},
{55212,0x800000p-25f,(-0xb33332p-24f)},
{55260,0x99999ap-25f,(-0xa66665p-24f)},
{55308,0x99999ap-25f,(-0xb33332p-24f)},
{55356,0x99999ap-25f,(-0xa66665p-24f)},
{55404,0xb33332p-25f,(-0xa66665p-24f)},
{55452,0xb33332p-25f,(-0x99999ap-24f)},
{55500,0xb33332p-25f,(-0xa66665p-24f)},
{55548,0xcccccdp-25f,(-0x99999ap-24f)},
{55596,0xcccccdp-25f,(-0xa66665p-24f)},
{55644,0xcccccdp-25f,(-0x99999ap-24f)},
{55692,0xe66665p-25f,(-0x99999ap-24f)},
{55740,0xe66665p-25f,(-0x8ccccdp-24f)},
{55788,0xe66665p-25f,(-0x99999ap-24f)},
{55836,0x800000p-24f,(-0x8ccccdp-24f)},
{55884,0x800000p-24f,(-0x99999ap-24f)},
{55932,0x800000p-24f,(-0x8ccccdp-24f)},
{55980,0x8ccccdp-24f,(-0x8ccccdp-24f)},
{56028,0x8ccccdp-24f,(-0x800000p-24f)},
{56076,0x8ccccdp-24f,(-0x8ccccdp-24f)},
{56124,0x99999ap-24f,(-0x800000p-24f)},
{56172,0x99999ap-24f,(-0x8ccccdp-24f)},
{56220,0x99999ap-24f,(-0x800000p-24f)},
{56268,0xa66665p-24f,(-0x800000p-24f)},
{56316,0x99999ap-24f,(-0xe66665p-25f)},
{56364,0xa66665p-24f,(-0x800000p-24f)},
{56412,0xa66665p-24f,(-0xe66665p-25f)},
{56460,0xb33332p-24f,(-0x800000p-24f)},
{56508,0xa66665p-24f,(-0xe66665p-25f)},
{56556,0xb33332p-24f,(-0xe66665p-25f)},
{56604,0xa66665p-24f,(-0xcccccdp-25f)},
{56652,0xb33332p-24f,(-0xe66665p-25f)},
{56700,0xb33332p-24f,(-0xcccccdp-25f)},
{56748,0xc00000p-24f,(-0xe66665p-25f)},
{56796,0xb33332p-24f,(-0xcccccdp-25f)},
{56844,0xc00000p-24f,(-0xcccccdp-25f)},
{56892,0xb33332p-24f,(-0xb33332p-25f)},
{56940,0xc00000p-24f,(-0xcccccdp-25f)},
{56988,0xc00000p-24f,(-0xb33332p-25f)},
{57036,0xcccccdp-24f,(-0xcccccdp-25f)},
{57084,0xc00000p-24f,(-0xb33332p-25f)},
{57132,0xcccccdp-24f,(-0xb33332p-25f)},
{57180,0xc00000p-24f,(-0x99999ap-25f)},
{57228,0xcccccdp-24f,(-0xb33332p-25f)},
{57276,0xcccccdp-24f,(-0x99999ap-25f)},
{57324,0xd9999ap-24f,(-0xb33332p-25f)},
{57372,0xcccccdp-24f,(-0x99999ap-25f)},
{57420,0xd9999ap-24f,(-0x99999ap-25f)},
{57468,0xcccccdp-24f,(-0x800000p-25f)},
{57576,0x0p0f,(-0xcccccdp-24f)},
{57624,0x0p0f,(-0xd9999ap-24f)},
{57672,0x0p0f,(-0xcccccdp-24f)},
{57720,0xcccccdp-28f,(-0xcccccdp-24f)},
{57768,0xcccccdp-28f,(-0xc00000p-24f)},
{57816,0xccccccp-27f,(-0xc00000p-24f)},
{57864,0xccccccp-27f,(-0xb33332p-24f)},
{57912,0x99999ap-26f,(-0xb33332p-24f)},
{57960,0x99999ap-26f,(-0xa66665p-24f)},
{58008,0x99999ap-26f,(-0xb33332p-24f)},
{58056,0xcccccdp-26f,(-0xa66665p-24f)},
{58104,0xcccccdp-26f,(-0xb33332p-24f)},
{58152,0xcccccdp-26f,(-0xa66665p-24f)},
{58200,0x800000p-25f,(-0xa66665p-24f)},
{58248,0x800000p-25f,(-0x99999ap-24f)},
{58296,0x800000p-25f,(-0xa66665p-24f)},
{58344,0x99999ap-25f,(-0x99999ap-24f)},
{58392,0x99999ap-25f,(-0xa66665p-24f)},
{58440,0x99999ap-25f,(-0x99999ap-24f)},
{58488,0xb33332p-25f,(-0x99999ap-24f)},
{58536,0xb33332p-25f,(-0x8ccccdp-24f)},
{58584,0xb33332p-25f,(-0x99999ap-24f)},
{58632,0xcccccdp-25f,(-0x8ccccdp-24f)},
{58680,0xcccccdp-25f,(-0x99999ap-24f)},
{58728,0xcccccdp-25f,(-0x8ccccdp-24f)},
{58776,0xe66665p-25f,(-0x8ccccdp-24f)},
{58824,0xe66665p-25f,(-0x800000p-24f)},
{58872,0xe66665p-25f,(-0x8ccccdp-24f)},
{58920,0x800000p-24f,(-0x800000p-24f)},
{58968,0x800000p-24f,(-0x8ccccdp-24f)},
{59016,0x800000p-24f,(-0x800000p-24f)},
{59064,0x8ccccdp-24f,(-0x800000p-24f)},
{59112,0x800000p-24f,(-0xe66665p-25f)},
{59160,0x8ccccdp-24f,(-0x800000p-24f)},
{59208,0x8ccccdp-24f,(-0xe66665p-25f)},
{59256,0x99999ap-24f,(-0x800000p-24f)},
{59304,0x8ccccdp-24f,(-0xe66665p-25f)},
{59352,0x99999ap-24f,(-0xe66665p-25f)},
{59400,0x8ccccdp-24f,(-0xcccccdp-25f)},
{59448,0x99999ap-24f,(-0xe66665p-25f)},
{59496,0x99999ap-24f,(-0xcccccdp-25f)},
{59544,0xa66665p-24f,(-0xe66665p-25f)},
{59592,0x99999ap-24f,(-0xcccccdp-25f)},
{59640,0xa66665p-24f,(-0xcccccdp-25f)},
{59688,0x99999ap-24f,(-0xb33332p-25f)},
{59736,0xa66665p-24f,(-0xcccccdp-25f)},
{59784,0xa66665p-24f,(-0xb33332p-25f)},
{59832,0xb33332p-24f,(-0xcccccdp-25f)},
{59880,0xa66665p-24f,(-0xb33332p-25f)},
{59928,0xb33332p-24f,(-0xb33332p-25f)},
{59976,0xa66665p-24f,(-0x99999ap-25f)},
{60024,0xb33332p-24f,(-0xb33332p-25f)},
{60072,0xb33332p-24f,(-0x99999ap-25f)},
{60120,0xc00000p-24f,(-0xb33332p-25f)},
{60168,0xb33332p-24f,(-0x99999ap-25f)},
{60216,0xc00000p-24f,(-0x99999ap-25f)},
{60264,0xb33332p-24f,(-0x800000p-25f)},
{60312,0xc00000p-24f,(-0x99999ap-25f)},
{60360,0xc00000p-24f,(-0x800000p-25f)},
{60408,0xcccccdp-24f,(-0x99999ap-25f)},
{60456,0xc00000p-24f,(-0x800000p-25f)},
{60504,0xcccccdp-24f,(-0x800000p-25f)},
{60552,0xc00000p-24f,(-0xcccccdp-26f)},
{60660,0x0p0f,(-0xc00000p-24f)},
{60708,0x0p0f,(-0xcccccdp-24f)},
{60756,0x0p0f,(-0xc00000p-24f)},
{60804,0xcccccdp-28f,(-0xc00000p-24f)},
{60852,0xcccccdp-28f,(-0xb33332p-24f)},
{60900,0xccccccp-27f,(-0xb33332p-24f)},
{60948,0xccccccp-27f,(-0xa66665p-24f)},
{60996,0x99999ap-26f,(-0xa66665p-24f)},
{61044,0x99999ap-26f,(-0x99999ap-24f)},
{61092,0x99999ap-26f,(-0xa66665p-24f)},
{61140,0xcccccdp-26f,(-0x99999ap-24f)},
{61188,0xcccccdp-26f,(-0xa66665p-24f)},
{61236,0xcccccdp-26f,(-0x99999ap-24f)},
{61284,0x800000p-25f,(-0x99999ap-24f)},
{61332,0x800000p-25f,(-0x8ccccdp-24f)},
{61380,0x800000p-25f,(-0x99999ap-24f)},
{61428,0x99999ap-25f,(-0x8ccccdp-24f)},
{61476,0x99999ap-25f,(-0x99999ap-24f)},
{61524,0x99999ap-25f,(-0x8ccccdp-24f)},
{61572,0xb33332p-25f,(-0x8ccccdp-24f)},
{61620,0xb33332p-25f,(-0x800000p-24f)},
{61668,0xb33332p-25f,(-0x8ccccdp-24f)},
{61716,0xcccccdp-25f,(-0x800000p-24f)},
{61764,0xcccccdp-25f,(-0x8ccccdp-24f)},
{61812,0xcccccdp-25f,(-0x800000p-24f)},
{61860,0xe66665p-25f,(-0x800000p-24f)},
{61908,0xcccccdp-25f,(-0xe66665p-25f)},
{61956,0xe66665p-25f,(-0x800000p-24f)},
{62004,0xe66665p-25f,(-0xe66665p-25f)},
{62052,0x800000p-24f,(-0x800000p-24f)},
{62100,0xe66665p-25f,(-0xe66665p-25f)},
{62148,0x800000p-24f,(-0xe66665p-25f)},
{62196,0xe66665p-25f,(-0xcccccdp-25f)},
{62244,0x800000p-24f,(-0xe66665p-25f)},
{62292,0x800000p-24f,(-0xcccccdp-25f)},
{62340,0x8ccccdp-24f,(-0xe66665p-25f)},
{62388,0x800000p-24f,(-0xcccccdp-25f)},
{62436,0x8ccccdp-24f,(-0xcccccdp-25f)},
{62484,0x800000p-24f,(-0xb33332p-25f)},
{62532,0x8ccccdp-24f,(-0xcccccdp-25f)},
{62580,0x8ccccdp-24f,(-0xb33332p-25f)},
{62628,0x99999ap-24f,(-0xcccccdp-25f)},
{62676,0x8ccccdp-24f,(-0xb33332p-25f)},
{62724,0x99999ap-24f,(-0xb33332p-25f)},
{62772,0x8ccccdp-24f,(-0x99999ap-25f)},
{62820,0x99999ap-24f,(-0xb33332p-25f)},
{62868,0x99999ap-24f,(-0x99999ap-25f)},
{62916,0xa66665p-24f,(-0xb33332p-25f)},
{62964,0x99999ap-24f,(-0x99999ap-25f)},
{63012,0xa66665p-24f,(-0x99999ap-25f)},
{63060,0x99999ap-24f,(-0x800000p-25f)},
{63108,0xa66665p-24f,(-0x99999ap-25f)},
{63156,0xa66665p-24f,(-0x800000p-25f)},
{63204,0xb33332p-24f,(-0x99999ap-25f)},
{63252,0xa66665p-24f,(-0x800000p-25f)},
{63300,0xb33332p-24f,(-0x800000p-25f)},
{63348,0xa66665p-24f,(-0xcccccdp-26f)},
{63396,0xb33332p-24f,(-0x800000p-25f)},
{63444,0xb33332p-24f,(-0xcccccdp-26f)},
{63492,0xc00000p-24f,(-0x800000p-25f)},
{63540,0xb33332p-24f,(-0xcccccdp-26f)},
{63588,0xc00000p-24f,(-0xcccccdp-26f)},
{63636,0xb33332p-24f,(-0x99999ap-26f)},
{63744,0x0p0f,(-0xb33332p-24f)},
{63792,0x0p0f,(-0xc00000p-24f)},
{63840,0x0p0f,(-0xb33332p-24f)},
{63888,0xcccccdp-28f,(-0xb33332p-24f)},
{63936,0xcccccdp-28f,(-0xa66665p-24f)},
{63984,0xccccccp-27f,(-0xa66665p-24f)},
{64032,0xccccccp-27f,(-0x99999ap-24f)},
{64080,0x99999ap-26f,(-0x99999ap-24f)},
{64128,0x99999ap-26f,(-0x8ccccdp-24f)},
{64176,0x99999ap-26f,(-0x99999ap-24f)},
{64224,0xcccccdp-26f,(-0x8ccccdp-24f)},
{64272,0xcccccdp-26f,(-0x99999ap-24f)},
{64320,0xcccccdp-26f,(-0x8ccccdp-24f)},
{64368,0x800000p-25f,(-0x8ccccdp-24f)},
{64416,0x800000p-25f,(-0x800000p-24f)},
{64464,0x800000p-25f,(-0x8ccccdp-24f)},
{64512,0x99999ap-25f,(-0x800000p-24f)},
{64560,0x99999ap-25f,(-0x8ccccdp-24f)},
{64608,0x99999ap-25f,(-0x800000p-24f)},
{64656,0xb33332p-25f,(-0x800000p-24f)},
{64704,0x99999ap-25f,(-0xe66665p-25f)},
{64752,0xb33332p-25f,(-0x800000p-24f)},
{64800,0xb33332p-25f,(-0xe66665p-25f)},
{64848,0xcccccdp-25f,(-0x800000p-24f)},
{64896,0xb33332p-25f,(-0xe66665p-25f)},
{64944,0xcccccdp-25f,(-0xe66665p-25f)},
{64992,0xb33332p-25f,(-0xcccccdp-25f)},
{65040,0xcccccdp-25f,(-0xe66665p-25f)},
{65088,0xcccccdp-25f,(-0xcccccdp-25f)},
{65136,0xe66665p-25f,(-0xe66665p-25f)},
{65184,0xcccccdp-25f,(-0xcccccdp-25f)},
{65232,0xe66665p-25f,(-0xcccccdp-25f)},
{65280,0xcccccdp-25f,(-0xb33332p-25f)},
{65328,0xe66665p-25f,(-0xcccccdp-25f)},
{65376,0xe66665p-25f,(-0xb33332p-25f)},
{65424,0x800000p-24f,(-0xcccccdp-25f)},
{65472,0xe66665p-25f,(-0xb33332p-25f)},
{65520,0x800000p-24f,(-0xb33332p-25f)},
{65568,0xe66665p-25f,(-0x99999ap-25f)},
{65616,0x800000p-24f,(-0xb33332p-25f)},
{65664,0x800000p-24f,(-0x99999ap-25f)},
{65712,0x8ccccdp-24f,(-0xb33332p-25f)},
{65760,0x800000p-24f,(-0x99999ap-25f)},
{65808,0x8ccccdp-24f,(-0x99999ap-25f)},
{65856,0x800000p-24f,(-0x800000p-25f)},
{65904,0x8ccccdp-24f,(-0x99999ap-25f)},
{65952,0x8ccccdp-24f,(-0x800000p-25f)},
{66000,0x99999ap-24f,(-0x99999ap-25f)},
{66048,0x8ccccdp-24f,(-0x800000p-25f)},
{66096,0x99999ap-24f,(-0x800000p-25f)},
{66144,0x8ccccdp-24f,(-0xcccccdp-26f)},
{66192,0x99999ap-24f,(-0x800000p-25f)},
{66240,0x99999ap-24f,(-0xcccccdp-26f)},
{66288,0xa66665p-24f,(-0x800000p-25f)},
{66336,0x99999ap-24f,(-0xcccccdp-26f)},
{66384,0xa66665p-24f,(-0xcccccdp-26f)},
{66432,0x99999ap-24f,(-0x99999ap-26f)},
{66480,0xa66665p-24f,(-0xcccccdp-26f)},
{66528,0xa66665p-24f,(-0x99999ap-26f)},
{66576,0xb33332p-24f,(-0xcccccdp-26f)},
{66624,0xa66665p-24f,(-0x99999ap-26f)},
{66672,0xb33332p-24f,(-0x99999ap-26f)},
{66720,0xa66665p-24f,(-0xccccccp-27f)},
{66828,0x0p0f,(-0xa66665p-24f)},
{66876,0x0p0f,(-0xb33332p-24f)},
{66924,0x0p0f,(-0xa66665p-24f)},
{66972,0xcccccdp-28f,(-0xa66665p-24f)},
{67020,0xcccccdp-28f,(-0x99999ap-24f)},
{67068,0xccccccp-27f,(-0x99999ap-24f)},
{67116,0xccccccp-27f,(-0x8ccccdp-24f)},
{67164,0x99999ap-26f,(-0x8ccccdp-24f)},
{67212,0x99999ap-26f,(-0x800000p-24f)},
{67260,0x99999ap-26f,(-0x8ccccdp-24f)},
{67308,0xcccccdp-26f,(-0x800000p-24f)},
{67356,0xcccccdp-26f,(-0x8ccccdp-24f)},
{67404,0xcccccdp-26f,(-0x800000p-24f)},
{67452,0x800000p-25f,(-0x800000p-24f)},
{67500,0xcccccdp-26f,(-0xe66665p-25f)},
{67548,0x800000p-25f,(-0x800000p-24f)},
{67596,0x800000p-25f,(-0xe66665p-25f)},
{67644,0x99999ap-25f,(-0x800000p-24f)},
{67692,0x800000p-25f,(-0xe66665p-25f)},
{67740,0x99999ap-25f,(-0xe66665p-25f)},
{67788,0x800000p-25f,(-0xcccccdp-25f)},
{67836,0x99999ap-25f,(-0xe66665p-25f)},
{67884,0x99999ap-25f,(-0xcccccdp-25f)},
{67932,0xb33332p-25f,(-0xe66665p-25f)},
{67980,0x99999ap-25f,(-0xcccccdp-25f)},
{68028,0xb33332p-25f,(-0xcccccdp-25f)},
{68076,0x99999ap-25f,(-0xb33332p-25f)},
{68124,0xb33332p-25f,(-0xcccccdp-25f)},
{68172,0xb33332p-25f,(-0xb33332p-25f)},
{68220,0xcccccdp-25f,(-0xcccccdp-25f)},
{68268,0xb33332p-25f,(-0xb33332p-25f)},
{68316,0xcccccdp-25f,(-0xb33332p-25f)},
{68364,0xb33332p-25f,(-0x99999ap-25f)},
{68412,0xcccccdp-25f,(-0xb33332p-25f)},
{68460,0xcccccdp-25f,(-0x99999ap-25f)},
{68508,0xe66665p-25f,(-0xb33332p-25f)},
{68556,0xcccccdp-25f,(-0x99999ap-25f)},
{68604,0xe66665p-25f,(-0x99999ap-25f)},
{68652,0xcccccdp-25f,(-0x800000p-25f)},
{68700,0xe66665p-25f,(-0x99999ap-25f)},
{68748,0xe66665p-25f,(-0x800000p-25f)},
{68796,0x800000p-24f,(-0x99999ap-25f)},
{68844,0xe66665p-25f,(-0x800000p-25f)},
{68892,0x800000p-24f,(-0x800000p-25f)},
{68940,0xe66665p-25f,(-0xcccccdp-26f)},
{68988,0x800000p-24f,(-0x800000p-25f)},
{69036,0x800000p-24f,(-0xcccccdp-26f)},
{69084,0x8ccccdp-24f,(-0x800000p-25f)},
{69132,0x800000p-24f,(-0xcccccdp-26f)},
{69180,0x8ccccdp-24f,(-0xcccccdp-26f)},
{69228,0x800000p-24f,(-0x99999ap-26f)},
{69276,0x8ccccdp-24f,(-0xcccccdp-26f)},
{69324,0x8ccccdp-24f,(-0x99999ap-26f)},
{69372,0x99999ap-24f,(-0xcccccdp-26f)},
{69420,0x8ccccdp-24f,(-0x99999ap-26f)},
{69468,0x99999ap-24f,(-0x99999ap-26f)},
{69516,0x8ccccdp-24f,(-0xccccccp-27f)},
{69564,0x99999ap-24f,(-0x99999ap-26f)},
{69612,0x99999ap-24f,(-0xccccccp-27f)},
{69660,0xa66665p-24f,(-0x99999ap-26f)},
{69708,0x99999ap-24f,(-0xccccccp-27f)},
{69756,0xa66665p-24f,(-0xccccccp-27f)},
{69804,0x99999ap-24f,(-0xcccccdp-28f)},
{69912,0x0p0f,(-0x99999ap-24f)},
{69960,0x0p0f,(-0xa66665p-24f)},
{70008,0x0p0f,(-0x99999ap-24f)},
{70056,0xcccccdp-28f,(-0x99999ap-24f)},
{70104,0xcccccdp-28f,(-0x8ccccdp-24f)},
{70152,0xccccccp-27f,(-0x8ccccdp-24f)},
{70200,0xccccccp-27f,(-0x800000p-24f)},
{70248,0x99999ap-26f,(-0x800000p-24f)},
{70296,0xccccccp-27f,(-0xe66665p-25f)},
{70344,0x99999ap-26f,(-0x800000p-24f)},
{70392,0x99999ap-26f,(-0xe66665p-25f)},
{70440,0xcccccdp-26f,(-0x800000p-24f)},
{70488,0x99999ap-26f,(-0xe66665p-25f)},
{70536,0xcccccdp-26f,(-0xe66665p-25f)},
{70584,0x99999ap-26f,(-0xcccccdp-25f)},
{70632,0xcccccdp-26f,(-0xe66665p-25f)},
{70680,0xcccccdp-26f,(-0xcccccdp-25f)},
{70728,0x800000p-25f,(-0xe66665p-25f)},
{70776,0xcccccdp-26f,(-0xcccccdp-25f)},
{70824,0x800000p-25f,(-0xcccccdp-25f)},
{70872,0xcccccdp-26f,(-0xb33332p-25f)},
{70920,0x800000p-25f,(-0xcccccdp-25f)},
{70968,0x800000p-25f,(-0xb33332p-25f)},
{71016,0x99999ap-25f,(-0xcccccdp-25f)},
{71064,0x800000p-25f,(-0xb33332p-25f)},
{71112,0x99999ap-25f,(-0xb33332p-25f)},
{71160,0x800000p-25f,(-0x99999ap-25f)},
{71208,0x99999ap-25f,(-0xb33332p-25f)},
{71256,0x99999ap-25f,(-0x99999ap-25f)},
{71304,0xb33332p-25f,(-0xb33332p-25f)},
{71352,0x99999ap-25f,(-0x99999ap-25f)},
{71400,0xb33332p-25f,(-0x99999ap-25f)},
{71448,0x99999ap-25f,(-0x800000p-25f)},
{71496,0xb33332p-25f,(-0x99999ap-25f)},
{71544,0xb33332p-25f,(-0x800000p-25f)},
{71592,0xcccccdp-25f,(-0x99999ap-25f)},
{71640,0xb33332p-25f,(-0x800000p-25f)},
{71688,0xcccccdp-25f,(-0x800000p-25f)},
{71736,0xb33332p-25f,(-0xcccccdp-26f)},
{71784,0xcccccdp-25f,(-0x800000p-25f)},
{71832,0xcccccdp-25f,(-0xcccccdp-26f)},
{71880,0xe66665p-25f,(-0x800000p-25f)},
{71928,0xcccccdp-25f,(-0xcccccdp-26f)},
{71976,0xe66665p-25f,(-0xcccccdp-26f)},
{72024,0xcccccdp-25f,(-0x99999ap-26f)},
{72072,0xe66665p-25f,(-0xcccccdp-26f)},
{72120,0xe66665p-25f,(-0x99999ap-26f)},
{72168,0x800000p-24f,(-0xcccccdp-26f)},
{72216,0xe66665p-25f,(-0x99999ap-26f)},
{72264,0x800000p-24f,(-0x99999ap-26f)},
{72312,0xe66665p-25f,(-0xccccccp-27f)},
{72360,0x800000p-24f,(-0x99999ap-26f)},
{72408,0x800000p-24f,(-0xccccccp-27f)},
{72456,0x8ccccdp-24f,(-0x99999ap-26f)},
{72504,0x800000p-24f,(-0xccccccp-27f)},
{72552,0x8ccccdp-24f,(-0xccccccp-27f)},
{72600,0x800000p-24f,(-0xcccccdp-28f)},
{72648,0x8ccccdp-24f,(-0xcccccdp-28f)},
{72696,0x866665p-24f,0x0p0f},
{72804,0x0p0f,(-0x8ccccdp-24f)},
{72852,0x0p0f,(-0x99999ap-24f)},
{72900,0x0p0f,(-0x8ccccdp-24f)},
{72948,0xcccccdp-28f,(-0x8ccccdp-24f)},
{72996,0xcccccdp-28f,(-0x800000p-24f)},
{73044,0xccccccp-27f,(-0x800000p-24f)},
{73092,0xcccccdp-28f,(-0xe66665p-25f)},
{73140,0xccccccp-27f,(-0xe66665p-25f)},
{73188,0xcccccdp-28f,(-0xcccccdp-25f)},
{73236,0xccccccp-27f,(-0xe66665p-25f)},
{73284,0xccccccp-27f,(-0xcccccdp-25f)},
{73332,0x99999ap-26f,(-0xe66665p-25f)},
{73380,0xccccccp-27f,(-0xcccccdp-25f)},
{73428,0x99999ap-26f,(-0xcccccdp-25f)},
{73476,0xccccccp-27f,(-0xb33332p-25f)},
{73524,0x99999ap-26f,(-0xcccccdp-25f)},
{73572,0x99999ap-26f,(-0xb33332p-25f)},
{73620,0xcccccdp-26f,(-0xcccccdp-25f)},
{73668,0x99999ap-26f,(-0xb33332p-25f)},
{73716,0xcccccdp-26f,(-0xb33332p-25f)},
{73764,0x99999ap-26f,(-0x99999ap-25f)},
{73812,0xcccccdp-26f,(-0xb33332p-25f)},
{73860,0xcccccdp-26f,(-0x99999ap-25f)},
{73908,0x800000p-25f,(-0xb33332p-25f)},
{73956,0xcccccdp-26f,(-0x99999ap-25f)},
{74004,0x800000p-25f,(-0x99999ap-25f)},
{74052,0xcccccdp-26f,(-0x800000p-25f)},
{74100,0x800000p-25f,(-0x99999ap-25f)},
{74148,0x800000p-25f,(-0x800000p-25f)},
{74196,0x99999ap-25f,(-0x99999ap-25f)},
{74244,0x800000p-25f,(-0x800000p-25f)},
{74292,0x99999ap-25f,(-0x800000p-25f)},
{74340,0x800000p-25f,(-0xcccccdp-26f)},
{74388,0x99999ap-25f,(-0x800000p-25f)},
{74436,0x99999ap-25f,(-0xcccccdp-26f)},
{74484,0xb33332p-25f,(-0x800000p-25f)},
{74532,0x99999ap-25f,(-0xcccccdp-26f)},
{74580,0xb33332p-25f,(-0xcccccdp-26f)},
{74628,0x99999ap-25f,(-0x99999ap-26f)},
{74676,0xb33332p-25f,(-0xcccccdp-26f)},
{74724,0xb33332p-25f,(-0x99999ap-26f)},
{74772,0xcccccdp-25f,(-0xcccccdp-26f)},
{74820,0xb33332p-25f,(-0x99999ap-26f)},
{74868,0xcccccdp-25f,(-0x99999ap-26f)},
{74916,0xb33332p-25f,(-0xccccccp-27f)},
{74964,0xcccccdp-25f,(-0x99999ap-26f)},
{75012,0xcccccdp-25f,(-0xccccccp-27f)},
{75060,0xe66665p-25f,(-0x99999ap-26f)},
{75108,0xcccccdp-25f,(-0xccccccp-27f)},
{75156,0xe66665p-25f,(-0xccccccp-27f)},
{75204,0xcccccdp-25f,(-0xcccccdp-28f)},
{75252,0xe66665p-25f,(-0xcccccdp-28f)},
{75300,0xd9999ap-25f,0x0p0f},
{75408,0x0p0f,(-0x800000p-24f)},
{75456,0x0p0f,(-0x8ccccdp-24f)},
{75504,0x0p0f,(-0x800000p-24f)},
{75552,0xcccccdp-28f,(-0x800000p-24f)},
{75600,0x0p0f,(-0xe66665p-25f)},
{75648,0xcccccdp-28f,(-0xe66665p-25f)},
{75696,0x0p0f,(-0xcccccdp-25f)},
{75744,0xcccccdp-28f,(-0xcccccdp-25f)},
{75792,0x0p0f,(-0xb33332p-25f)},
{75840,0xcccccdp-28f,(-0xcccccdp-25f)},
{75888,0xcccccdp-28f,(-0xb33332p-25f)},
{75936,0xccccccp-27f,(-0xcccccdp-25f)},
{75984,0xcccccdp-28f,(-0xb33332p-25f)},
{76032,0xccccccp-27f,(-0xb33332p-25f)},
{76080,0xcccccdp-28f,(-0x99999ap-25f)},
{76128,0xccccccp-27f,(-0xb33332p-25f)},
{76176,0xccccccp-27f,(-0x99999ap-25f)},
{76224,0x99999ap-26f,(-0xb33332p-25f)},
{76272,0xccccccp-27f,(-0x99999ap-25f)},
{76320,0x99999ap-26f,(-0x99999ap-25f)},
{76368,0xccccccp-27f,(-0x800000p-25f)},
{76416,0x99999ap-26f,(-0x99999ap-25f)},
{76464,0x99999ap-26f,(-0x800000p-25f)},
{76512,0xcccccdp-26f,(-0x99999ap-25f)},
{76560,0x99999ap-26f,(-0x800000p-25f)},
{76608,0xcccccdp-26f,(-0x800000p-25f)},
{76656,0x99999ap-26f,(-0xcccccdp-26f)},
{76704,0xcccccdp-26f,(-0x800000p-25f)},
{76752,0xcccccdp-26f,(-0xcccccdp-26f)},
{76800,0x800000p-25f,(-0x800000p-25f)},
{76848,0xcccccdp-26f,(-0xcccccdp-26f)},
{76896,0x800000p-25f,(-0xcccccdp-26f)},
{76944,0xcccccdp-26f,(-0x99999ap-26f)},
{76992,0x800000p-25f,(-0xcccccdp-26f)},
{77040,0x800000p-25f,(-0x99999ap-26f)},
{77088,0x99999ap-25f,(-0xcccccdp-26f)},
{77136,0x800000p-25f,(-0x99999ap-26f)},
{77184,0x99999ap-25f,(-0x99999ap-26f)},
{77232,0x800000p-25f,(-0xccccccp-27f)},
{77280,0x99999ap-25f,(-0x99999ap-26f)},
{77328,0x99999ap-25f,(-0xccccccp-27f)},
{77376,0xb33332p-25f,(-0x99999ap-26f)},
{77424,0x99999ap-25f,(-0xccccccp-27f)},
{77472,0xb33332p-25f,(-0xccccccp-27f)},
{77520,0x99999ap-25f,(-0xcccccdp-28f)},
{77568,0xb33332p-25f,(-0xcccccdp-28f)},
{77616,0xa66665p-25f,0x0p0f},
{77724,0xf9999ap-24f,(-0x800000p-23f)},
{77772,0x800000p-23f,(-0xf33332p-24f)},
{77820,0xf33332p-24f,(-0xf33332p-24f)},
{77868,0x800000p-23f,(-0xe66665p-24f)},
{77916,0xf33332p-24f,(-0xe66665p-24f)},
{77964,0x800000p-23f,(-0xd9999ap-24f)},
{78012,0xf33332p-24f,(-0xd9999ap-24f)},
{78060,0x800000p-23f,(-0xcccccdp-24f)},
{78108,0xf33332p-24f,(-0xcccccdp-24f)},
{78156,0x800000p-23f,(-0xc00000p-24f)},
{78204,0xf33332p-24f,(-0xc00000p-24f)},
{78252,0x800000p-23f,(-0xb33332p-24f)},
{78300,0xf33332p-24f,(-0xb33332p-24f)},
{78348,0x800000p-23f,(-0xa66665p-24f)},
{78396,0xf33332p-24f,(-0xa66665p-24f)},
{78444,0x800000p-23f,(-0x99999ap-24f)},
{78492,0xf33332p-24f,(-0x99999ap-24f)},
{78540,0x800000p-23f,(-0x8ccccdp-24f)},
{78588,0xf33332p-24f,(-0x8ccccdp-24f)},
{78636,0x800000p-23f,(-0x800000p-24f)},
{78684,0xf33332p-24f,(-0x8ccccdp-24f)},
{78732,0xf33332p-24f,(-0x800000p-24f)},
{78780,0xf33332p-24f,(-0x8ccccdp-24f)},
{78828,0xe66665p-24f,(-0x8ccccdp-24f)},
{78876,0xf33332p-24f,(-0x8ccccdp-24f)},
{78924,0xe66665p-24f,(-0x99999ap-24f)},
{78972,0xf33332p-24f,(-0x99999ap-24f)},
{79020,0xe66665p-24f,(-0xa66665p-24f)},
{79068,0xf33332p-24f,(-0xa66665p-24f)},
{79116,0xe66665p-24f,(-0xb33332p-24f)},
{79164,0xf33332p-24f,(-0xb33332p-24f)},
{79212,0xe66665p-24f,(-0xc00000p-24f)},
{79260,0xf33332p-24f,(-0xc00000p-24f)},
{79308,0xe66665p-24f,(-0xcccccdp-24f)},
{79356,0xf33332p-24f,(-0xcccccdp-24f)},
{79404,0xe66665p-24f,(-0xd9999ap-24f)},
{79452,0xf33332p-24f,(-0xd9999ap-24f)},
{79500,0xe66665p-24f,(-0xe66665p-24f)},
{79548,0xf33332p-24f,(-0xe66665p-24f)},
{79596,0xe66665p-24f,(-0xf33332p-24f)},
{79644,0xf33332p-24f,(-0xf33332p-24f)},
{79692,0xeccccdp-24f,(-0x800000p-23f)},
{79800,0xe00000p-24f,(-0x800000p-23f)},
{79848,0xe66665p-24f,(-0xf33332p-24f)},
{79896,0xd9999ap-24f,(-0xf33332p-24f)},
{79944,0xe66665p-24f,(-0xe66665p-24f)},
{79992,0xd9999ap-24f,(-0xe66665p-24f)},
{80040,0xe66665p-24f,(-0xd9999ap-24f)},
{80088,0xd9999ap-24f,(-0xd9999ap-24f)},
{80136,0xe66665p-24f,(-0xcccccdp-24f)},
{80184,0xd9999ap-24f,(-0xcccccdp-24f)},
{80232,0xe66665p-24f,(-0xc00000p-24f)},
{80280,0xd9999ap-24f,(-0xc00000p-24f)},
{80328,0xe66665p-24f,(-0xb33332p-24f)},
{80376,0xd9999ap-24f,(-0xb33332p-24f)},
{80424,0xe66665p-24f,(-0xa66665p-24f)},
{80472,0xd9999ap-24f,(-0xa66665p-24f)},
{80520,0xe66665p-24f,(-0x99999ap-24f)},
{80568,0xd9999ap-24f,(-0x99999ap-24f)},
{80616,0xe66665p-24f,(-0x8ccccdp-24f)},
{80664,0xd9999ap-24f,(-0x99999ap-24f)},
{80712,0xd9999ap-24f,(-0x8ccccdp-24f)},
{80760,0xd9999ap-24f,(-0x99999ap-24f)},
{80808,0xcccccdp-24f,(-0x99999ap-24f)},
{80856,0xd9999ap-24f,(-0x99999ap-24f)},
{80904,0xcccccdp-24f,(-0xa66665p-24f)},
{80952,0xd9999ap-24f,(-0xa66665p-24f)},
{81000,0xcccccdp-24f,(-0xb33332p-24f)},
{81048,0xd9999ap-24f,(-0xb33332p-24f)},
{81096,0xcccccdp-24f,(-0xc00000p-24f)},
{81144,0xd9999ap-24f,(-0xc00000p-24f)},
{81192,0xcccccdp-24f,(-0xcccccdp-24f)},
{81240,0xd9999ap-24f,(-0xcccccdp-24f)},
{81288,0xcccccdp-24f,(-0xd9999ap-24f)},
{81336,0xd9999ap-24f,(-0xd9999ap-24f)},
{81384,0xcccccdp-24f,(-0xe66665p-24f)},
{81432,0xd9999ap-24f,(-0xe66665p-24f)},
{81480,0xcccccdp-24f,(-0xf33332p-24f)},
{81528,0xd9999ap-24f,(-0xf33332p-24f)},
{81576,0xd33332p-24f,(-0x800000p-23f)},
{81684,0xc66665p-24f,(-0x800000p-23f)},
{81732,0xcccccdp-24f,(-0xf33332p-24f)},
{81780,0xc00000p-24f,(-0xf33332p-24f)},
{81828,0xcccccdp-24f,(-0xe66665p-24f)},
{81876,0xc00000p-24f,(-0xe66665p-24f)},
{81924,0xcccccdp-24f,(-0xd9999ap-24f)},
{81972,0xc00000p-24f,(-0xd9999ap-24f)},
{82020,0xcccccdp-24f,(-0xcccccdp-24f)},
{82068,0xc00000p-24f,(-0xcccccdp-24f)},
{82116,0xcccccdp-24f,(-0xc00000p-24f)},
{82164,0xc00000p-24f,(-0xc00000p-24f)},
{82212,0xcccccdp-24f,(-0xb33332p-24f)},
{82260,0xc00000p-24f,(-0xb33332p-24f)},
{82308,0xcccccdp-24f,(-0xa66665p-24f)},
{82356,0xc00000p-24f,(-0xa66665p-24f)},
{82404,0xcccccdp-24f,(-0x99999ap-24f)},
{82452,0xc00000p-24f,(-0xa66665p-24f)},
{82500,0xc00000p-24f,(-0x99999ap-24f)},
{82548,0xc00000p-24f,(-0xa66665p-24f)},
{82596,0xb33332p-24f,(-0xa66665p-24f)},
{82644,0xc00000p-24f,(-0xa66665p-24f)},
{82692,0xb33332p-24f,(-0xb33332p-24f)},
{82740,0xc00000p-24f,(-0xb33332p-24f)},
{82788,0xb33332p-24f,(-0xc00000p-24f)},
{82836,0xc00000p-24f,(-0xc00000p-24f)},
{82884,0xb33332p-24f,(-0xcccccdp-24f)},
{82932,0xc00000p-24f,(-0xcccccdp-24f)},
{82980,0xb33332p-24f,(-0xd9999ap-24f)},
{83028,0xc00000p-24f,(-0xd9999ap-24f)},
{83076,0xb33332p-24f,(-0xe66665p-24f)},
{83124,0xc00000p-24f,(-0xe66665p-24f)},
{83172,0xb33332p-24f,(-0xf33332p-24f)},
{83220,0xc00000p-24f,(-0xf33332p-24f)},
{83268,0xb9999ap-24f,(-0x800000p-23f)},
{83376,0x0p0f,(-0xb33332p-25f)},
{83424,0xcccccdp-28f,(-0xb33332p-25f)},
{83472,0x0p0f,(-0x99999ap-25f)},
{83520,0xcccccdp-28f,(-0x99999ap-25f)},
{83568,0x0p0f,(-0x800000p-25f)},
{83616,0xcccccdp-28f,(-0x99999ap-25f)},
{83664,0xcccccdp-28f,(-0x800000p-25f)},
{83712,0xccccccp-27f,(-0x99999ap-25f)},
{83760,0xcccccdp-28f,(-0x800000p-25f)},
{83808,0xccccccp-27f,(-0x800000p-25f)},
{83856,0xcccccdp-28f,(-0xcccccdp-26f)},
{83904,0xccccccp-27f,(-0x800000p-25f)},
{83952,0xccccccp-27f,(-0xcccccdp-26f)},
{84000,0x99999ap-26f,(-0x800000p-25f)},
{84048,0xccccccp-27f,(-0xcccccdp-26f)},
{84096,0x99999ap-26f,(-0xcccccdp-26f)},
{84144,0xccccccp-27f,(-0x99999ap-26f)},
{84192,0x99999ap-26f,(-0xcccccdp-26f)},
{84240,0x99999ap-26f,(-0x99999ap-26f)},
{84288,0xcccccdp-26f,(-0xcccccdp-26f)},
{84336,0x99999ap-26f,(-0x99999ap-26f)},
{84384,0xcccccdp-26f,(-0x99999ap-26f)},
{84432,0x99999ap-26f,(-0xccccccp-27f)},
{84480,0xcccccdp-26f,(-0x99999ap-26f)},
{84528,0xcccccdp-26f,(-0xccccccp-27f)},
{84576,0x800000p-25f,(-0x99999ap-26f)},
{84624,0xcccccdp-26f,(-0xccccccp-27f)},
{84672,0x800000p-25f,(-0xccccccp-27f)},
{84720,0xcccccdp-26f,(-0xcccccdp-28f)},
{84768,0x800000p-25f,(-0xcccccdp-28f)},
{84816,0xe66665p-26f,0x0p0f},
{84924,0xaccccdp-24f,(-0x800000p-23f)},
{84972,0xb33332p-24f,(-0xf33332p-24f)},
{85020,0xa66665p-24f,(-0xf33332p-24f)},
{85068,0xb33332p-24f,(-0xe66665p-24f)},
{85116,0xa66665p-24f,(-0xe66665p-24f)},
{85164,0xb33332p-24f,(-0xd9999ap-24f)},
{85212,0xa66665p-24f,(-0xd9999ap-24f)},
{85260,0xb33332p-24f,(-0xcccccdp-24f)},
{85308,0xa66665p-24f,(-0xcccccdp-24f)},
{85356,0xb33332p-24f,(-0xc00000p-24f)},
{85404,0xa66665p-24f,(-0xc00000p-24f)},
{85452,0xb33332p-24f,(-0xb33332p-24f)},
{85500,0xa66665p-24f,(-0xb33332p-24f)},
{85548,0xb33332p-24f,(-0xa66665p-24f)},
{85596,0xa66665p-24f,(-0xb33332p-24f)},
{85644,0xa66665p-24f,(-0xa66665p-24f)},
{85692,0xa66665p-24f,(-0xb33332p-24f)},
{85740,0x99999ap-24f,(-0xb33332p-24f)},
{85788,0xa66665p-24f,(-0xb33332p-24f)},
{85836,0x99999ap-24f,(-0xc00000p-24f)},
{85884,0xa66665p-24f,(-0xc00000p-24f)},
{85932,0x99999ap-24f,(-0xcccccdp-24f)},
{85980,0xa66665p-24f,(-0xcccccdp-24f)},
{86028,0x99999ap-24f,(-0xd9999ap-24f)},
{86076,0xa66665p-24f,(-0xd9999ap-24f)},
{86124,0x99999ap-24f,(-0xe66665p-24f)},
{86172,0xa66665p-24f,(-0xe66665p-24f)},
{86220,0x99999ap-24f,(-0xf33332p-24f)},
{86268,0xa66665p-24f,(-0xf33332p-24f)},
{86316,0xa00000p-24f,(-0x800000p-23f)},
{86424,0x933332p-24f,(-0x800000p-23f)},
{86472,0x99999ap-24f,(-0xf33332p-24f)},
{86520,0x8ccccdp-24f,(-0xf33332p-24f)},
{86568,0x99999ap-24f,(-0xe66665p-24f)},
{86616,0x8ccccdp-24f,(-0xe66665p-24f)},
{86664,0x99999ap-24f,(-0xd9999ap-24f)},
{86712,0x8ccccdp-24f,(-0xd9999ap-24f)},
{86760,0x99999ap-24f,(-0xcccccdp-24f)},
{86808,0x8ccccdp-24f,(-0xcccccdp-24f)},
{86856,0x99999ap-24f,(-0xc00000p-24f)},
{86904,0x8ccccdp-24f,(-0xc00000p-24f)},
{86952,0x99999ap-24f,(-0xb33332p-24f)},
{87000,0x8ccccdp-24f,(-0xc00000p-24f)},
{87048,0x8ccccdp-24f,(-0xb33332p-24f)},
{87096,0x8ccccdp-24f,(-0xc00000p-24f)},
{87144,0x800000p-24f,(-0xc00000p-24f)},
{87192,0x8ccccdp-24f,(-0xc00000p-24f)},
{87240,0x800000p-24f,(-0xcccccdp-24f)},
{87288,0x8ccccdp-24f,(-0xcccccdp-24f)},
{87336,0x800000p-24f,(-0xd9999ap-24f)},
{87384,0x8ccccdp-24f,(-0xd9999ap-24f)},
{87432,0x800000p-24f,(-0xe66665p-24f)},
{87480,0x8ccccdp-24f,(-0xe66665p-24f)},
{87528,0x800000p-24f,(-0xf33332p-24f)},
{87576,0x8ccccdp-24f,(-0xf33332p-24f)},
{87624,0x866665p-24f,(-0x800000p-23f)},
{87732,0xf33332p-25f,(-0x800000p-23f)},
{87780,0x800000p-24f,(-0xf33332p-24f)},
{87828,0xe66665p-25f,(-0xf33332p-24f)},
{87876,0x800000p-24f,(-0xe66665p-24f)},
{87924,0xe66665p-25f,(-0xe66665p-24f)},
{87972,0x800000p-24f,(-0xd9999ap-24f)},
{88020,0xe66665p-25f,(-0xd9999ap-24f)},
{88068,0x800000p-24f,(-0xcccccdp-24f)},
{88116,0xe66665p-25f,(-0xcccccdp-24f)},
{88164,0x800000p-24f,(-0xc00000p-24f)},
{88212,0xe66665p-25f,(-0xcccccdp-24f)},
{88260,0xe66665p-25f,(-0xc00000p-24f)},
{88308,0xe66665p-25f,(-0xcccccdp-24f)},
{88356,0xcccccdp-25f,(-0xcccccdp-24f)},
{88404,0xe66665p-25f,(-0xcccccdp-24f)},
{88452,0xcccccdp-25f,(-0xd9999ap-24f)},
{88500,0xe66665p-25f,(-0xd9999ap-24f)},
{88548,0xcccccdp-25f,(-0xe66665p-24f)},
{88596,0xe66665p-25f,(-0xe66665p-24f)},
{88644,0xcccccdp-25f,(-0xf33332p-24f)},
{88692,0xe66665p-25f,(-0xf33332p-24f)},
{88740,0xd9999ap-25f,(-0x800000p-23f)},
{88848,0x0p0f,(-0x800000p-25f)},
{88896,0xcccccdp-28f,(-0x800000p-25f)},
{88944,0x0p0f,(-0xcccccdp-26f)},
{88992,0xcccccdp-28f,(-0xcccccdp-26f)},
{89040,0x0p0f,(-0x99999ap-26f)},
{89088,0xcccccdp-28f,(-0xcccccdp-26f)},
{89136,0xcccccdp-28f,(-0x99999ap-26f)},
{89184,0xccccccp-27f,(-0xcccccdp-26f)},
{89232,0xcccccdp-28f,(-0x99999ap-26f)},
{89280,0xccccccp-27f,(-0x99999ap-26f)},
{89328,0xcccccdp-28f,(-0xccccccp-27f)},
{89376,0xccccccp-27f,(-0x99999ap-26f)},
{89424,0xccccccp-27f,(-0xccccccp-27f)},
{89472,0x99999ap-26f,(-0x99999ap-26f)},
{89520,0xccccccp-27f,(-0xccccccp-27f)},
{89568,0x99999ap-26f,(-0xccccccp-27f)},
{89616,0xccccccp-27f,(-0xcccccdp-28f)},
{89664,0x99999ap-26f,(-0xcccccdp-28f)},
{89712,0x800000p-26f,0x0p0f},
{89820,0xc00000p-25f,(-0x800000p-23f)},
{89868,0xcccccdp-25f,(-0xf33332p-24f)},
{89916,0xb33332p-25f,(-0xf33332p-24f)},
{89964,0xcccccdp-25f,(-0xe66665p-24f)},
{90012,0xb33332p-25f,(-0xe66665p-24f)},
{90060,0xcccccdp-25f,(-0xd9999ap-24f)},
{90108,0xb33332p-25f,(-0xd9999ap-24f)},
{90156,0xcccccdp-25f,(-0xcccccdp-24f)},
{90204,0xb33332p-25f,(-0xd9999ap-24f)},
{90252,0xb33332p-25f,(-0xcccccdp-24f)},
{90300,0xb33332p-25f,(-0xd9999ap-24f)},
{90348,0x99999ap-25f,(-0xd9999ap-24f)},
{90396,0xb33332p-25f,(-0xd9999ap-24f)},
{90444,0x99999ap-25f,(-0xe66665p-24f)},
{90492,0xb33332p-25f,(-0xe66665p-24f)},
{90540,0x99999ap-25f,(-0xf33332p-24f)},
{90588,0xb33332p-25f,(-0xf33332p-24f)},
{90636,0xa66665p-25f,(-0x800000p-23f)},
{90744,0x800000p-23f,(-0xcccccdp-25f)},
{90792,0xf33332p-24f,(-0xb33332p-25f)},
{90840,0x800000p-23f,(-0xb33332p-25f)},
{90888,0xf33332p-24f,(-0x99999ap-25f)},
{90936,0x800000p-23f,(-0x99999ap-25f)},
{90984,0xf33332p-24f,(-0x800000p-25f)},
{91032,0x800000p-23f,(-0x800000p-25f)},
{91080,0xf33332p-24f,(-0xcccccdp-26f)},
{91128,0x800000p-23f,(-0xcccccdp-26f)},
{91176,0xf33332p-24f,(-0x99999ap-26f)},
{91224,0x800000p-23f,(-0x99999ap-26f)},
{91272,0xf33332p-24f,(-0xccccccp-27f)},
{91320,0x800000p-23f,(-0xccccccp-27f)},
{91368,0xf33332p-24f,(-0xcccccdp-28f)},
{91416,0x800000p-23f,(-0xcccccdp-28f)},
{91464,0xf9999ap-24f,0x0p0f},
{91572,0xf33332p-24f,(-0xcccccdp-25f)},
{91620,0xe66665p-24f,(-0xb33332p-25f)},
{91668,0xf33332p-24f,(-0xb33332p-25f)},
{91716,0xe66665p-24f,(-0x99999ap-25f)},
{91764,0xf33332p-24f,(-0x99999ap-25f)},
{91812,0xe66665p-24f,(-0x800000p-25f)},
{91860,0xf33332p-24f,(-0x800000p-25f)},
{91908,0xe66665p-24f,(-0xcccccdp-26f)},
{91956,0xf33332p-24f,(-0xcccccdp-26f)},
{92004,0xe66665p-24f,(-0x99999ap-26f)},
{92052,0xf33332p-24f,(-0x99999ap-26f)},
{92100,0xe66665p-24f,(-0xccccccp-27f)},
{92148,0xf33332p-24f,(-0xccccccp-27f)},
{92196,0xe66665p-24f,(-0xcccccdp-28f)},
{92244,0xf33332p-24f,(-0xcccccdp-28f)},
{92292,0xeccccdp-24f,0x0p0f},
{92400,0x8ccccdp-25f,(-0x800000p-23f)},
{92448,0x99999ap-25f,(-0xf33332p-24f)},
{92496,0x800000p-25f,(-0xf33332p-24f)},
{92544,0x99999ap-25f,(-0xe66665p-24f)},
{92592,0x800000p-25f,(-0xe66665p-24f)},
{92640,0x99999ap-25f,(-0xd9999ap-24f)},
{92688,0x800000p-25f,(-0xe66665p-24f)},
{92736,0x800000p-25f,(-0xd9999ap-24f)},
{92784,0x800000p-25f,(-0xe66665p-24f)},
{92832,0xcccccdp-26f,(-0xe66665p-24f)},
{92880,0x800000p-25f,(-0xe66665p-24f)},
{92928,0xcccccdp-26f,(-0xf33332p-24f)},
{92976,0x800000p-25f,(-0xf33332p-24f)},
{93024,0xe66665p-26f,(-0x800000p-23f)},
{93132,0xe66665p-24f,(-0xb33332p-25f)},
{93180,0xd9999ap-24f,(-0x99999ap-25f)},
{93228,0xe66665p-24f,(-0x99999ap-25f)},
{93276,0xd9999ap-24f,(-0x800000p-25f)},
{93324,0xe66665p-24f,(-0x800000p-25f)},
{93372,0xd9999ap-24f,(-0xcccccdp-26f)},
{93420,0xe66665p-24f,(-0xcccccdp-26f)},
{93468,0xd9999ap-24f,(-0x99999ap-26f)},
{93516,0xe66665p-24f,(-0x99999ap-26f)},
{93564,0xd9999ap-24f,(-0xccccccp-27f)},
{93612,0xe66665p-24f,(-0xccccccp-27f)},
{93660,0xd9999ap-24f,(-0xcccccdp-28f)},
{93708,0xe66665p-24f,(-0xcccccdp-28f)},
{93756,0xe00000p-24f,0x0p0f},
{93864,0xd9999ap-24f,(-0x99999ap-25f)},
{93912,0xcccccdp-24f,(-0x800000p-25f)},
{93960,0xd9999ap-24f,(-0x800000p-25f)},
{94008,0xcccccdp-24f,(-0xcccccdp-26f)},
{94056,0xd9999ap-24f,(-0xcccccdp-26f)},
{94104,0xcccccdp-24f,(-0x99999ap-26f)},
{94152,0xd9999ap-24f,(-0x99999ap-26f)},
{94200,0xcccccdp-24f,(-0xccccccp-27f)},
{94248,0xd9999ap-24f,(-0xccccccp-27f)},
{94296,0xcccccdp-24f,(-0xcccccdp-28f)},
{94344,0xd9999ap-24f,(-0xcccccdp-28f)},
{94392,0xd33332p-24f,0x0p0f},
{94500,0xcccccdp-24f,(-0x800000p-25f)},
{94548,0xc00000p-24f,(-0xcccccdp-26f)},
{94596,0xcccccdp-24f,(-0xcccccdp-26f)},
{94644,0xc00000p-24f,(-0x99999ap-26f)},
{94692,0xcccccdp-24f,(-0x99999ap-26f)},
{94740,0xc00000p-24f,(-0xccccccp-27f)},
{94788,0xcccccdp-24f,(-0xccccccp-27f)},
{94836,0xc00000p-24f,(-0xcccccdp-28f)},
{94884,0xcccccdp-24f,(-0xcccccdp-28f)},
{94932,0xc66665p-24f,0x0p0f},
{95040,0xb33332p-26f,(-0x800000p-23f)},
{95088,0xcccccdp-26f,(-0xf33332p-24f)},
{95136,0x99999ap-26f,(-0xf33332p-24f)},
{95184,0xcccccdp-26f,(-0xe66665p-24f)},
{95232,0x99999ap-26f,(-0xf33332p-24f)},
{95280,0x99999ap-26f,(-0xe66665p-24f)},
{95328,0x99999ap-26f,(-0xf33332p-24f)},
{95376,0xccccccp-27f,(-0xf33332p-24f)},
{95424,0x800000p-26f,(-0x800000p-23f)},
{95532,0xc00000p-24f,(-0xcccccdp-26f)},
{95580,0xb33332p-24f,(-0x99999ap-26f)},
{95628,0xc00000p-24f,(-0x99999ap-26f)},
{95676,0xb33332p-24f,(-0xccccccp-27f)},
{95724,0xc00000p-24f,(-0xccccccp-27f)},
{95772,0xb33332p-24f,(-0xcccccdp-28f)},
{95820,0xc00000p-24f,(-0xcccccdp-28f)},
{95868,0xb9999ap-24f,0x0p0f},
{95976,0x0p0f,(-0x99999ap-26f)},
{96024,0xcccccdp-28f,(-0x99999ap-26f)},
{96072,0x0p0f,(-0xccccccp-27f)},
{96120,0xcccccdp-28f,(-0xccccccp-27f)},
{96168,0x0p0f,(-0xcccccdp-28f)},
{96216,0xcccccdp-28f,(-0xcccccdp-28f)},
{96264,0xccccccp-29f,0x0p0f},
{96372,0xb33332p-24f,(-0x99999ap-26f)},
{96420,0xa66665p-24f,(-0xccccccp-27f)},
{96468,0xb33332p-24f,(-0xccccccp-27f)},
{96516,0xa66665p-24f,(-0xcccccdp-28f)},
{96564,0xb33332p-24f,(-0xcccccdp-28f)},
{96612,0xaccccdp-24f,0x0p0f},
{96720,0x8ccccdp-24f,(-0xccccccp-27f)},
{96768,0x99999ap-24f,(-0xccccccp-27f)},
{96816,0x8ccccdp-24f,(-0xcccccdp-28f)},
{96864,0x99999ap-24f,(-0xcccccdp-28f)},
{96912,0x933332p-24f,0x0p0f},
{97020,0xe66665p-25f,(-0xccccccp-27f)},
{97068,0x800000p-24f,(-0xccccccp-27f)},
{97116,0xe66665p-25f,(-0xcccccdp-28f)},
{97164,0x800000p-24f,(-0xcccccdp-28f)},
{97212,0xf33332p-25f,0x0p0f},
{97320,0xb33332p-25f,(-0xccccccp-27f)},
{97368,0xcccccdp-25f,(-0xccccccp-27f)},
{97416,0xb33332p-25f,(-0xcccccdp-28f)},
{97464,0xcccccdp-25f,(-0xcccccdp-28f)},
{97512,0xc00000p-25f,0x0p0f},
{97620,0x800000p-25f,(-0xccccccp-27f)},
{97668,0x99999ap-25f,(-0xccccccp-27f)},
{97716,0x800000p-25f,(-0xcccccdp-28f)},
{97764,0x99999ap-25f,(-0xcccccdp-28f)},
{97812,0x8ccccdp-25f,0x0p0f},
{97920,0x99999ap-26f,(-0xccccccp-27f)},
{97968,0xcccccdp-26f,(-0xccccccp-27f)},
{98016,0x99999ap-26f,(-0xcccccdp-28f)},
{98064,0xcccccdp-26f,(-0xcccccdp-28f)},
{98112,0xb33332p-26f,0x0p0f},
{98220,0xcccccdp-28f,(-0xccccccp-27f)},
{98268,0xccccccp-27f,(-0xccccccp-27f)},
{98316,0xcccccdp-28f,(-0xcccccdp-28f)},
{98364,0xccccccp-27f,(-0xcccccdp-28f)},
{98412,0x99999ap-27f,0x0p0f},
{98520,0xa66665p-24f,(-0xccccccp-27f)},
{98568,0x99999ap-24f,(-0xcccccdp-28f)},
{98616,0xa66665p-24f,(-0xcccccdp-28f)},
{98664,0xa00000p-24f,0x0p0f},
# 14 "/tmp/bt3-wish-orbita-fluida/src/battle/scene.inc" 2
};
typedef struct { int offset,phase; float coords[12]; } StarFacet;
static const StarFacet facets[]={
# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/facetas.inc" 1
{489544,1,{0x0p0f,(-0xd49f10p-19f),(-0xcd16e2p-20f),0xe79499p-26f,(-0xd37ad4p-19f),(-0xcd16e2p-20f),(-0x9851bcp-25f),(-0xd4dbb7p-19f),(-0xcd16e2p-20f),(-0x9e85b9p-26f),(-0xd6aae0p-19f),(-0xcd16e2p-20f)}},
{540248,52,{(-0xebd92ep-21f),(-0xd84d66p-19f),(-0x837721p-21f),(-0xe45774p-21f),(-0xd71e45p-19f),(-0x837721p-21f),(-0xf5b92ap-21f),(-0xd88c50p-19f),(-0x837721p-21f),(-0xf0fca6p-21f),(-0xda6cbep-19f),(-0x837721p-21f)}},
{610256,81,{(-0xf0db0cp-21f),(-0xd6d812p-20f),(-0xe2bdfcp-21f),(-0xe95d8ap-21f),(-0xd47b25p-20f),(-0xe2bdfcp-21f),(-0xfab57bp-21f),(-0xd7559fp-20f),(-0xe2bdfcp-21f),(-0xf5fba0p-21f),(-0xdb1460p-20f),(-0xe2bdfcp-21f)}},
{610492,34,{(-0x92b9aep-19f),0xb237d0p-23f,(-0xeb0a65p-21f),(-0x90f2a5p-19f),0xc42980p-23f,(-0xeb0a65p-21f),(-0x951045p-19f),0xae7e67p-23f,(-0xeb0a65p-21f),(-0x93f12ap-19f),0x920dd7p-23f,(-0xeb0a65p-21f)}},
{644336,74,{(-0xe0283fp-23f),0xb1b49ep-21f,(-0x81a5d2p-20f),(-0xc52234p-23f),0xb5f7dcp-21f,(-0x81a5d2p-20f),(-0x81da63p-22f),0xb0d222p-21f,(-0x81a5d2p-20f),(-0xf2a7d1p-23f),0xaa109fp-21f,(-0x81a5d2p-20f)}},
{644572,53,{0xdbbf4ap-20f,0xabf16cp-23f,(-0xadc925p-21f),0xdef58fp-20f,0xbc27ecp-23f,(-0xadc925p-21f),0xd7859dp-20f,0xa893ffp-23f,(-0xadc925p-21f),0xd98c6dp-20f,0x8ee1d7p-23f,(-0xadc925p-21f)}},
{690336,26,{0xb4091fp-19f,(-0x9c5328p-20f),0xd5e432p-22f,0xb599bbp-19f,(-0x9a599fp-20f),0xd5e432p-22f,0xb1fa20p-19f,(-0x9cbc14p-20f),0xd5e432p-22f,0xb2f6e4p-19f,(-0x9fdd4dp-20f),0xd5e432p-22f}},
{737056,1,{0xdce38fp-20f,(-0xa7508fp-19f),0x944afbp-20f,0xdff27ap-20f,(-0xa65991p-19f),0x944afbp-20f,0xd8dda5p-20f,(-0xa783d2p-19f),0x944afbp-20f,0xdacba2p-20f,(-0xa90b48p-19f),0x944afbp-20f}},
{737292,87,{0xa7ceb8p-21f,(-0x825546p-18f),0xad205bp-20f,0xadc83cp-21f,(-0x81dca4p-18f),0xad205bp-20f,0x9ff2acp-21f,(-0x826e4fp-18f),0xad205bp-20f,0xa3b7bap-21f,(-0x832d80p-18f),0xad205bp-20f}},
{797248,52,{(-0x9410e0p-20f),(-0xf26ca8p-19f),0x8c55b4p-20f,(-0x9129e7p-20f),(-0xf18244p-19f),0x8c55b4p-20f,(-0x97e23cp-20f),(-0xf29d4dp-19f),0x8c55b4p-20f,(-0x960d75p-20f),(-0xf410cap-19f),0x8c55b4p-20f}},
{797484,84,{(-0xd87d52p-21f),(-0x9aa34cp-19f),0xb26ab9p-21f,(-0xd2e00fp-21f),(-0x99c096p-19f),0xb26ab9p-21f,(-0xdfe000p-21f),(-0x9ad25ap-19f),0xb26ab9p-21f,(-0xdc5528p-21f),(-0x9c39aap-19f),0xb26ab9p-21f}},
{848928,24,{0xab0890p-21f,(-0x9a50a7p-20f),0x986745p-22f,0xb07ad6p-21f,(-0x9898cbp-20f),0x986745p-22f,0xa3de6fp-21f,(-0x9aabf1p-20f),0x986745p-22f,0xa74e27p-21f,(-0x9d6514p-20f),0x986745p-22f}},
{878624,47,{0xbbde39p-20f,(-0xdc4e91p-21f),(-0xb5065dp-25f),0xbe8210p-20f,(-0xd8f9b9p-21f),(-0xb5065dp-25f),0xb8652dp-20f,(-0xdcff92p-21f),(-0xb5065dp-25f),0xba0f99p-20f,(-0xe2473fp-21f),(-0xb5065dp-25f)}},
{878860,0,{0x8da098p-20f,(-0xe050f3p-27f),(-0xa550e3p-22f),0x902f22p-20f,(-0x8e98b4p-30f),(-0xa550e3p-22f),0x8a4390p-20f,(-0x859620p-26f),(-0xa550e3p-22f),0x8be08cp-20f,(-0x949c51p-25f),(-0xa550e3p-22f)}},
{898128,16,{0xfbc8cbp-23f,0xe7b42ep-23f,(-0x9f7229p-22f),0x87d0d5p-22f,0xf439f9p-23f,(-0x9f7229p-22f),0xe1ad06p-23f,0xe51ad4p-23f,(-0x9f7229p-22f),0xee32d1p-23f,0xd141f4p-23f,(-0x9f7229p-22f)}},
{898364,58,{(-0xe1964ap-22f),0xd8726cp-21f,(-0xd15d94p-23f),(-0xd7f342p-22f),0xdb7cb6p-21f,(-0xd15d94p-23f),(-0xee439dp-22f),0xd7d0e4p-21f,(-0xd15d94p-23f),(-0xe82f08p-22f),0xd2ff60p-21f,(-0xd15d94p-23f)}},
{928992,0,{(-0xa1b604p-20f),0x8e4879p-20f,0x803361p-25f,(-0x9f5c7fp-20f),0x8fc401p-20f,0x803361p-25f,(-0xa4cd4dp-20f),0x8df9b4p-20f,0x803361p-25f,(-0xa351c5p-20f),0x8ba02fp-20f,0x803361p-25f}},
{955840,90,{(-0x8d2cc6p-20f),0xe8267ap-20f,0xd585a3p-27f,(-0x8ae274p-20f),0xe9986bp-20f,0xd585a3p-27f,(-0x903010p-20f),0xe7d9b3p-20f,0xd585a3p-27f,(-0x8ebe20p-20f),0xe58f61p-20f,0xd585a3p-27f}},
{956076,2,{(-0xc3ed46p-22f),0x84df1fp-19f,(-0xc3d23ap-23f),(-0xbb00b0p-22f),0x85934ep-19f,(-0xc3d23ap-23f),(-0xcfaa96p-22f),0x84b9bap-19f,(-0xc3d23ap-23f),(-0xca0920p-22f),0x839c27p-19f,(-0xc3d23ap-23f)}},
{989536,95,{0xecd8e0p-22f,0x89e1bdp-19f,(-0xd07c39p-22f),0xf583a5p-22f,0x8a90bbp-19f,(-0xd07c39p-22f),0xe17223p-22f,0x89bd6bp-19f,(-0xd07c39p-22f),0xe6ea13p-22f,0x88a812p-19f,(-0xd07c39p-22f)}},
{1023952,23,{0xdd694dp-21f,0xb046bep-20f,(-0xfc669ap-22f),0xe19ca5p-21f,0xb199fdp-20f,(-0xfc669ap-22f),0xd7e2b6p-21f,0xb00055p-20f,(-0xfc669ap-22f),0xda8933p-21f,0xade6a9p-20f,(-0xfc669ap-22f)}},
{1024188,13,{0xfd86a8p-22f,0xb938fcp-21f,(-0xcfb6e9p-23f),0x82d5a4p-21f,0xbbcaa2p-21f,(-0xcfb6e9p-23f),0xf2d063p-22f,0xb8b07ep-21f,(-0xcfb6e9p-23f),0xf7f3afp-22f,0xb49e2ep-21f,(-0xcfb6e9p-23f)}},
{1060480,70,{(-0xf5d73ap-23f),0xe0297cp-21f,0xe927b1p-24f,(-0xe61b16p-23f),0xe2a4e0p-21f,0xe927b1p-24f,(-0x854513p-22f),0xdfa59cp-21f,0xe927b1p-24f,(-0x804e4ap-22f),0xdbb693p-21f,0xe927b1p-24f}},
{1060716,31,{(-0x9d5263p-21f),0xcb1763p-20f,0xf71e42p-23f,(-0x998a19p-21f),0xcc48dcp-20f,0xf71e42p-23f,(-0xa24c26p-21f),0xcad7fdp-20f,0xf71e42p-23f,(-0x9fe935p-21f),0xc8f3d8p-20f,0xf71e42p-23f}},
# 18 "/tmp/bt3-wish-orbita-fluida/src/battle/scene.inc" 2
};
static float SpaceWish_Ease(float t) {
    if(t<0) return 0;
    if(t>1) return 1;
    return t*t*(3-2*t);
}
static void SpaceWish_Motion(u8 *dragon,int frame,int motion) {
    int i,j,k;
    float u=motion?(frame%32768)/0x800000p-8f:0;
    float v=motion?0xc49ba5p-30f*Mathf_Sin(frame*0x83126ep-31f):0;
    u8 * __ptr32 __uptr file=*(u8 * __ptr32 __uptr * __ptr32 __uptr )(dragon+0x18);
    if(gBtlStage && gBtlStage->data){
        for(i=0;i<(int)(sizeof(skyPoints)/sizeof(skyPoints[0]));++i){
            const SkyPoint * __ptr32 __uptr pt=&skyPoints[i];
            float * __ptr32 __uptr uv=(float * __ptr32 __uptr )((u8 * __ptr32 __uptr )gBtlStage+pt->offset);
            uv[0]=pt->u+u;uv[1]=pt->v+v;
        }
    }
    if(!file || *(u32 * __ptr32 __uptr )(file+144)!=0x544e4c47 || *(u32 * __ptr32 __uptr )(file+152)!=24)return;
    for(i=0;i<(int)(sizeof(facets)/sizeof(facets[0]));++i){
        const StarFacet * __ptr32 __uptr f=&facets[i];
        int age=(frame+f->phase)%132;
        float glow=motion?SpaceWish_Ease(0x800000p-23f-(age>10?age-10:10-age)/0xa00000p-20f):0;
        u8 * __ptr32 __uptr pos=file+*(u32 * __ptr32 __uptr )(file+108)+f->offset;
        for(j=0;j<3;++j){
            float * __ptr32 __uptr vert=(float * __ptr32 __uptr )(pos+j*48);
            for(k=0;k<3;++k)vert[k]=f->coords[k]+glow*(f->coords[3+j*3+k]-f->coords[k]);
            vert[8]=0xe00000p-26f;
        }
    }
}
typedef struct {int offset; float x,y,nx,ny;} WishElbowVertex;
static const WishElbowVertex wishElbows[]={
# 1 "/tmp/bt3-wish-orbita-fluida/src/battle/codos.inc" 1
{255408,(-0xb9394fp-20f),(-0xa9249bp-19f),(-0x8172fcp-26f),0xf0e7b2p-24f},
{255456,(-0xb4036dp-20f),(-0xaa1a79p-19f),0xe7b66ap-27f,0xe23639p-24f},
{255692,(-0xb4036dp-20f),(-0xaa1a79p-19f),0xe7b66ap-27f,0xe23639p-24f},
{255740,(-0xb74657p-20f),(-0xaeb52dp-19f),0xdc8267p-27f,0x8660dep-24f},
{255976,(-0xb74657p-20f),(-0xaeb52dp-19f),0xdc8267p-27f,0x8660dep-24f},
{256024,(-0xb7fd96p-20f),(-0xaf4ec5p-19f),0xb853adp-26f,(-0xc9b0b8p-27f)},
{256260,(-0xb7fd96p-20f),(-0xaf4ec5p-19f),0xb853adp-26f,(-0xc9b0b8p-27f)},
{256308,(-0xc7499bp-20f),(-0xb6f905p-19f),0x9671e1p-27f,(-0xe4e7bfp-24f)},
{256544,(-0xc7499bp-20f),(-0xb6f905p-19f),0x9671e1p-27f,(-0xe4e7bfp-24f)},
{256592,(-0xcbe83dp-20f),(-0xb64c3dp-19f),(-0xa0df08p-26f),(-0xea3064p-24f)},
{256828,(-0xcbe83dp-20f),(-0xb64c3dp-19f),(-0xa0df08p-26f),(-0xea3064p-24f)},
{256876,(-0xca1b68p-20f),(-0xb29a7bp-19f),(-0xc83b66p-26f),(-0x8465a2p-24f)},
{257112,(-0xca1b68p-20f),(-0xb29a7bp-19f),(-0xc83b66p-26f),(-0x8465a2p-24f)},
{257160,(-0xc61774p-20f),(-0xaf40bbp-19f),(-0x97f77ap-25f),0xe167a2p-26f},
{257396,(-0xc61774p-20f),(-0xaf40bbp-19f),(-0x97f77ap-25f),0xe167a2p-26f},
{257444,(-0xb9394fp-20f),(-0xa9249bp-19f),(-0x8172fcp-26f),0xf0e7b2p-24f},
{362784,0xb85536p-20f,(-0xaf5bbep-19f),(-0xd05c96p-26f),(-0xda17f4p-27f)},
{362832,0xb7a156p-20f,(-0xaec5d0p-19f),(-0xa6082fp-27f),0x8838c7p-24f},
{363068,0xb7a156p-20f,(-0xaec5d0p-19f),(-0xa6082fp-27f),0x8838c7p-24f},
{363116,0xb439fap-20f,(-0xa9b919p-19f),(-0xa2764cp-27f),0xe96857p-24f},
{363352,0xb439fap-20f,(-0xa9b919p-19f),(-0xa2764cp-27f),0xe96857p-24f},
{363400,0xb9f92ap-20f,(-0xa9564bp-19f),0xee54a7p-27f,0xea73d5p-24f},
{363636,0xb9f92ap-20f,(-0xa9564bp-19f),0xee54a7p-27f,0xea73d5p-24f},
{363684,0xc56effp-20f,(-0xaefb54p-19f),0x9139b5p-25f,0xe7c1e5p-26f},
{363920,0xc56effp-20f,(-0xaefb54p-19f),0x9139b5p-25f,0xe7c1e5p-26f},
{363968,0xc9dd3ap-20f,(-0xb2a27fp-19f),0xf12733p-26f,(-0x800359p-24f)},
{364204,0xc9dd3ap-20f,(-0xb2a27fp-19f),0xf12733p-26f,(-0x800359p-24f)},
{364252,0xcba8dap-20f,(-0xb68c0dp-19f),0xb2ba02p-26f,(-0xeab91bp-24f)},
{364488,0xcba8dap-20f,(-0xb68c0dp-19f),0xb2ba02p-26f,(-0xeab91bp-24f)},
{364536,0xc72d83p-20f,(-0xb6f6bap-19f),(-0xe874a0p-27f),(-0xe7be51p-24f)},
{364772,0xc72d83p-20f,(-0xb6f6bap-19f),(-0xe874a0p-27f),(-0xe7be51p-24f)},
{364820,0xb85536p-20f,(-0xaf5bbep-19f),(-0xd05c96p-26f),(-0xda17f4p-27f)},
# 52 "/tmp/bt3-wish-orbita-fluida/src/battle/scene.inc" 2
};
static void SpaceWish_WeldElbows(u8 *obj,float amplitude){
    u8 * __ptr32 __uptr file=*(u8 * __ptr32 __uptr * __ptr32 __uptr )(obj+0x18);
    int i;
    if(!file || *(u32 * __ptr32 __uptr )(file+144)!=0x544e4c47)return;
    for(i=0;i<(int)(sizeof(wishElbows)/sizeof(wishElbows[0]));++i){
        const WishElbowVertex * __ptr32 __uptr v=&wishElbows[i];
        float side=v->x<0?(-0x800000p-23f):0x800000p-23f;
        float roll=-side*amplitude,c=Mathf_Sin(roll+0xc90fdap-23f),s=Mathf_Sin(roll);
        float dx=v->x-side*0xc00000p-20f,dy=v->y+0xb00000p-19f;
        float * __ptr32 __uptr out=(float * __ptr32 __uptr )(file+*(u32 * __ptr32 __uptr )(file+108)+v->offset);
        out[0]=side*0xc00000p-20f+c*dx-s*dy;out[1]=(-0xb00000p-19f)+s*dx+c*dy;
        out[4]=c*v->nx-s*v->ny;out[5]=s*v->nx+c*v->ny;
    }
}




static float SpaceWish_OrbitAngle(float elapsed, int motion){
    static const float angles[]={
        0x0p0f,0xe95b57p-23f,0xe959b3p-22f,0xaf03afp-21f,0xe95c28p-21f,0x91d916p-20f,0xaf0481p-20f,
        0xcc2fecp-20f,0xec7381p-20f,0x8748b4p-19f,0x9857a7p-19f,0xa91de6p-19f,0xba2cd9p-19f,
        0xcaf2e4p-19f,0xe4d773p-19f,0xfed9b3p-19f,0x8cd42cp-18f,0x9a3dd9p-18f,0xa65930p-18f,
        0xad4154p-18f,0xb01bc0p-18f
    };
    if(!motion)return elapsed*0xa3d70ap-31f;
    if(elapsed<=1)return 0x0p0f;
    float frame=elapsed-1;
    int sample=(int)(frame/0x800000p-20f);
    int last=sizeof(angles)/sizeof(angles[0])-1;
    if(sample>=last)return angles[last];
    return angles[sample]+(angles[sample+1]-angles[sample])*(frame-0x800000p-20f*sample)*0x800000p-26f;
}
static void SpaceWish_Direct(float frame) {
    u8 * __ptr32 __uptr dragon=gShenScene->actor[0].obj,* __ptr32 __uptr balls=gShenScene->actor[1].obj;
    int i,j,k;
    int motion=Port_Setting("mod_title_motion",1);
    int age=spaceCueFrame<0?-1:frame-spaceCueFrame;
    float flight=age<0?1:(motion?SpaceWish_Ease((age-0xd00000p-19f)/0xa80000p-17f):(age>=68?1:0));
    float trail=1-flight;
    float beat=motion?Mathf_Sin(frame*0xb43958p-28f):0;
    float yaw=motion?-0x800000p-25f*trail+0xd70a3dp-27f*Mathf_Sin(frame*0xc49ba5p-29f):0;
    float cy=Mathf_Sin(yaw+0xc90fdap-23f), sy=Mathf_Sin(yaw);
    int farewell=orbitFrame>=0;
    int nativeIntro=entranceObj && age>=0 && motion && gShenScene->seq.step==1;
    int showDragon=!farewell && !nativeIntro && age>=0 && gShenScene->seq.step<5;
    static const float formation[7][2]={{0,-22},{-19,-11},{19,-11},{0,0},{-19,11},{19,11},{0,22}};
    if (!dragon || !balls) return;

    (*(u32 * __ptr32 __uptr )((balls) + 0xA40))&=~0x30000010u;
    (*(u32 * __ptr32 __uptr )((dragon) + 0xA40))&=~0x30000010u;
    if(entranceObj){
        (*(u32 * __ptr32 __uptr )((entranceObj) + 0xA40))&=~0x30000012u;
        if(nativeIntro) (*(u32 * __ptr32 __uptr )((entranceObj) + 0xA40))|=2u;
    }
    if(nativeIntro && getenv("BT3_SND_VERBOSE") && (age==0 || age%16==0)){
        u8 * __ptr32 __uptr neck=BtlObj_GetNode(entranceObj,5);
        if(neck) ({ __auto_type __r2l13 = (((Mtx44 * __ptr32 __uptr )(neck+16))->m[3][2]); __auto_type __r2l14 = (((Mtx44 * __ptr32 __uptr )(neck+16))->m[3][1]); __auto_type __r2l15 = (((Mtx44 * __ptr32 __uptr )(neck+16))->m[3][0]); __auto_type __r2l16 = (DemoCam_GetTime()); __auto_type __r2l17 = (*(float * __ptr32 __uptr )(entranceObj+0xc78)); __auto_type __r2l18 = (age); __auto_type __r2l19 = ("entrance age %d clip %.0f camera %.0f head %.2f %.2f %.2f\n"); __auto_type __r2l20 = ((__acrt_iob_func(2))); fprintf(__r2l20, __r2l19, __r2l18, __r2l17, __r2l16, __r2l15, __r2l14, __r2l13); });
    }
    if(farewell){
        float elapsed=frame-orbitFrame;
        if(launchFrame>=0){
            float pull=motion?SpaceWish_Ease((frame-launchFrame)/0x900000p-18f):0x800000p-23f;
            SpaceWish_ApplyCamera((-0xb80000p-19f)+0xa00000p-21f*pull,(-0xa00000p-21f),(-0xa80000p-17f)-0xb80000p-19f*pull,0,0);
        }else if(motion && elapsed>=76){
            float slide=SpaceWish_Ease((elapsed-0x980000p-17f)/0xa00000p-17f);
            SpaceWish_ApplyCamera((-0xc40000p-18f)+0xe00000p-21f*slide,(-0xc00000p-20f),(-0xb80000p-18f)-0xa00000p-20f*slide,0,0xf5c28fp-27f);
        }else SpaceWish_ApplyCamera((-0xe80000p-19f),(-0xe00000p-21f),(-0x8c0000p-17f),0,0);
    }else if(farewellFrame>=0){
        float push=motion?SpaceWish_Ease((frame-farewellFrame)/0xb00000p-18f):0xb33333p-24f;
        SpaceWish_ApplyCamera(0xc00000p-21f-0x800000p-22f*push,0xc00000p-22f-0xa00000p-21f*push,(-0xc40000p-17f)+0xa80000p-18f*push,0,0);
    }else if(age<0) SpaceWish_ApplyCamera(-23,-3,-65,0,0);
    else if(!nativeIntro) SpaceWish_ApplyCamera(6+9*trail,3-19*trail,-98+58*trail,0,0);
    SpaceWish_Motion(dragon,frame,motion);
    if (showDragon) {
        SpaceWish_WeldElbows(dragon,0xae147ap-26f*beat+0x800000p-25f*trail);
        for(i=0;i<(int)(sizeof(spacePose)/sizeof(spacePose[0]));++i) {
            const WishJointPose * __ptr32 __uptr joint=&spacePose[i];
            u8 * __ptr32 __uptr part=BtlObj_GetNode(dragon,joint->node);
            Mtx44 * __ptr32 __uptr m;
            if(!part) continue;
            m=(Mtx44 * __ptr32 __uptr )(part+0x10);
            Mtx_StoreIdentity(m);
            {
                const float * __ptr32 __uptr bind=joint->basis[3];
                int wing=joint->node==8?-1:joint->node==14?1:0;
                float station=joint->node>=20?bind[2]/0xf00000p-17f:0;
                if(wing) station=0xd3a070p-27f;
                float wave=motion?Mathf_Sin(frame*0xac0831p-28f-station*0xb99999p-21f):0;
                float roll=wing*(0xae147ap-26f*beat+0x800000p-25f*trail);
                float cr=Mathf_Sin(roll+0xc90fdap-23f),sr=Mathf_Sin(roll);
                float px=wing*0xc00000p-20f,py=(-0xb00000p-19f);
                float x=px+(bind[0]-px)*cr-(bind[1]-py)*sr;
                float y=py+(bind[0]-px)*sr+(bind[1]-py)*cr;
                float z=bind[2];

                m->m[0][0]=cr*cy;m->m[0][1]=sr;m->m[0][2]=-cr*sy;
                m->m[1][0]=-sr*cy;m->m[1][1]=cr;m->m[1][2]=sr*sy;
                m->m[2][0]=sy;m->m[2][2]=cy;
                if(joint->node==6 || joint->node==7){


                    float angle=motion ? 0xb851ebp-28f+0x851eb8p-27f*Mathf_Sin(frame*0xd91687p-27f) : 0x8f5c28p-28f;
                    float sn=Mathf_Sin(angle),cs=Mathf_Sin(angle+0xc90fdap-23f);
                    float hy=(-0xccf5c2p-20f),hz=(-0x843d70p-19f);
                    y=hy+cs*(bind[1]-hy)-sn*(bind[2]-hz);
                    z=hz+sn*(bind[1]-hy)+cs*(bind[2]-hz);
                    m->m[1][0]=sn*sy; m->m[1][1]=cs; m->m[1][2]=sn*cy;
                    m->m[2][0]=cs*sy; m->m[2][1]=-sn; m->m[2][2]=cs*cy;
                }
                m->m[3][0]=x*cy+z*sy+4+trail*3+wave*(0x999999p-23f+0xacccccp-22f*station);
                m->m[3][1]=y-trail*0x8cccccp-23f+wave*(0xa66666p-23f+station);
                m->m[3][2]=-x*sy+z+z*(cy-1)+trail*0xc00000p-23f+station*wave*2;
            }
            if(joint->node==0) *(Mtx44 * __ptr32 __uptr )(part+0x50)=*m;
            else {
                u8 * __ptr32 __uptr parent=BtlObj_GetNode(dragon,joint->parent);
                if(parent) *(Mtx44 * __ptr32 __uptr )(part+0x50)=*(Mtx44 * __ptr32 __uptr )(parent+0x10);
            }
        }
        (*(u32 * __ptr32 __uptr )((dragon) + 0xA40))|=2u;
    } else (*(u32 * __ptr32 __uptr )((dragon) + 0xA40))&=~2u;
    {
        (*(u32 * __ptr32 __uptr )((balls) + 0xA40))|=2u;
        for(i=0;i<7;++i) {
            u8 * __ptr32 __uptr part=BtlObj_GetNode(balls,4+i);
            Mtx44 * __ptr32 __uptr m;
            if(!part) continue;
            m=(Mtx44 * __ptr32 __uptr )(part+0x10);
            Mtx_StoreIdentity(m);
            for(j=0;j<3;++j)m->m[j][j]=0xc5ffffp-15f;
            m->m[3][0]=(formation[i][0]-17)*0xe66666p-23f;m->m[3][1]=(formation[i][1]-5)*0xe66666p-23f;m->m[3][2]=76;
            if(farewell){


                float end=launchFrame<0?frame:launchFrame;
                float phase=SpaceWish_OrbitAngle(end-orbitFrame,motion);
                float sn=Mathf_Sin(phase),cs=Mathf_Sin(phase+0xc90fdap-23f);
                float x=formation[i][0]*cs-formation[i][1]*sn;
                float y=formation[i][0]*sn+formation[i][1]*cs;
                float flight=launchFrame<0?0x0p0f:(frame-launchFrame)/0xd80000p-18f;
                if(flight>0x800000p-23f)flight=0x800000p-23f;
                float spread=0xe66666p-23f+flight*(motion?0x800000p-20f:0x800000p-21f);
                m->m[3][0]=(-0xf4ccccp-19f)+x*spread;
                m->m[3][1]=(-0x900000p-20f)+y*spread;
                m->m[3][2]=0x980000p-17f+x*0xf5c28fp-26f+flight*(i==3?0xeb0000p-15f:0xbe0000p-17f);
                for(j=0;j<3;++j)m->m[j][j]*=0x800000p-23f-0xf851ebp-24f*flight;

            }
            *(Mtx44 * __ptr32 __uptr )(part+0x50)=*m;
        }
    }
}
# 561 "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c" 2
static void ShenScene_DrawFrame(void){
    void * __ptr32 __uptr view = gBtlCamView;
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(1);
    StgModel_Cull(view);
    StgModel_Draw(view);
    Dbg_ProfColor(gBattleProf, 0x80FF4040);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPreNoCheck();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(2);
    BtlObjDraw_Draw();
    Dbg_ProfColor(gBattleProf, 0x8040FF40);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawNop();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(4);
    Gfx_AddDefaultEnv();
    BtlScene_Draw(1);
    Ot_Draw();
    Dbg_ProfColor(gBattleProf, 0x804040FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPost();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawOverlay();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Gfx_MarkPass(0);
}
s32 ShenScene_Update(void) {


    if (!(Battle_GetWork()->flags & 0x100)) {
        if (ShenScene_RunSeq()) {
            ShenScene_SetState(2);
        }
    }
    if (DemoCam_IsActive()) {
        DemoCam_Update();
    }
    if (!(Battle_GetWork()->flags & 0x100)) {
        Dbg_ProfMark(gBattleProf);
        BtlObj_UpdateAll();

        if(SpaceWish_Active()) SpaceWish_Direct(gShenScene->frame); else Shen_UpdateGlints();

        BtlObj_UpdateVisibility(0);
        BtlObj_FinishVisibility(0);
        BtlStage_Update();
        BtlScene_Update();
        gShenScene->time += 0x800000p-22f;
        gShenScene->frame++;
        Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    }
    ShenScene_DrawFrame();
    return 0;
}



int SpaceWish_HasHalfFrame(void){
    return SpaceWish_Active() && orbitFrame>=0 && launchFrame<0 &&
           !(Battle_GetWork()->flags & 0x100) && Port_Setting("mod_title_motion",1);
}
void SpaceWish_DrawHalfFrame(void){
    SpaceWish_Direct(gShenScene->frame-0x800000p-24f);
    BtlObj_UpdateVisibility(0);
    BtlObj_FinishVisibility(0);
    ShenScene_DrawFrame();
}



void ShenScene_Init(s32 dragon) {
    ShenJob * __ptr32 __uptr job;

    Battle_GetWork()->flags &= ~0x100;
    gShenScene = Heap_Alloc(sizeof(ShenScene), 0x20, 0, 2);
    memset(gShenScene, 0, sizeof(ShenScene));
    gShenScene->dragon = dragon;
    BtlObj_Init(0);
    BtlObj_SetUnk44FC4(0x800000p-22f);
    Job_Clear();
    job = &gShenScene->job;
    memset(job, 0, sizeof(ShenJob));
    job->step = ShenScene_StepLoad;
    Job_Push((Job * __ptr32 __uptr )job);
    Load_RunBlocking();
    Battle_ClearWork();
    DemoCam_Init();

    {Vec4 eye={0xdc28f5p-24f,(-0xb5f958p-17f),(-0x98e353p-19f),1},rot={0xbf9724p-26f,0,0,1};
     DemoCam_SetFixedPose(&eye,&rot);DemoCam_Update();}

    StgModel_InitStage();
    StgFx_Init();
    Ot_Init();
    BtlScene_Init(8);
    ShenScene_StartSeq();
    Fade_Start(0, 1, 0x800000p-23f);
}


void ShenScene_Term(void) {
    ShenScene_Nop();
    entranceObj=0; entranceSlot=-1;
    Heap_Free(gShenScene);
    File_CancelRequests();
    Job_Clear();
    BtlObj_Term();
    DemoCam_Term();
    StgFx_Term();
    BtlStage_Term();
    BtlScene_Term();
    Ot_Term();
    Dma_ResetBuffers();
    Adx_StopAll();
    Heap_Free(((ShenCommon * __ptr32 __uptr )gCommonRes->unk20)->stage);
    Fade_ResetAll();
}
