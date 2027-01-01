# 1 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c"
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
# 1 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 3 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
# 1 "include/battle/orbit_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/orbit_cam.h" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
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
# 6 "include/battle/btl_cam.h" 2
# 65 "include/battle/btl_cam.h"
typedef struct View {
                Mtx44 world2view;
                Mtx44 world2view2;
                Mtx44 view2screen;
                Mtx44 view2clip;
                Mtx44 unk100;
                Mtx44 world2screen;
                Mtx44 world2clip;
                Mtx44 unk1C0;
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
                Vec4 screenSize;
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                f32 aspectX;
                f32 aspectY;
                f32 centerX;
                f32 centerY;
                f32 zMin;
                f32 zMax;
                f32 nearZ;
                f32 farZ;
                f32 unk258;
                f32 unk25C;
} __attribute__((aligned(16))) View;







typedef struct BtlCamView {
                View view;
                Vec4 pos;
                Vec4 rot;
                s32 split;
                s32 index;
                s32 priority;
                s32 unk28C;
} BtlCamView;


typedef struct BtlCam {
                View layouts[3];
                BtlCamView views[2];
                BtlCamView * __ptr32 __uptr cur;
                u8 unkC44[0xC];
} BtlCam;


typedef struct CamShake {
               f32 time[4];
               f32 strength[4];
} CamShake;

extern BtlCam * __ptr32 __uptr gBtlCam;
extern View * __ptr32 __uptr gBtlCamView;

void View_BuildProjection(View *view);
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258);
void View_UpdateMatrices(View *view, Vec4 *pos);
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot);
void View_Apply(View *view, s32 scissor);
f32 View_GetDistXZ(Vec4 *pos);
void View_InitLayout(View *view, s32 layout);

void BtlCam_SetViewLayout(BtlCamView *view, s32 layout);
void BtlCam_InitViews(void);
void BtlCam_BuildView(BtlCamView *view, s32 apply);
void BtlCam_Reset(void);
void BtlCam_Init(void);
void BtlCam_Term(void);
void BtlCam_UpdateView(s32 side);
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj);
s32 BtlCam_GetDefaultView(void);
void BtlCam_SetLayout(s32 split, s32 apply);
s32 BtlCam_GetPriorityView(void);
void BtlCam_SelectView(s32 idx);
void BtlCam_ApplyView(s32 scissor);
s32 BtlCam_UpdateOverride(void);

void DbgCam_Init(void);
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed);
void DbgCam_SetLocked(s32 locked);

void CamShake_Add(CamShake *shake, f32 strength, f32 time);
void CamShake_Tick(CamShake *shake);
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs);
f32 CamShake_GetTime(CamShake *shake);
# 6 "include/battle/orbit_cam.h" 2
# 23 "include/battle/orbit_cam.h"
typedef struct OrbitCam {
               Vec4 eye;
               Vec4 angles;
               Vec4 target;
               f32 dist;
               f32 distMin;
               f32 distMax;
               f32 pitchLimit;
               s32 padLocked;
               s32 floorClamp;
               u8 unk48[8];
               View view;
} OrbitCam;

extern OrbitCam * __ptr32 __uptr gOrbitCam;

void OrbitCam_Reset(void);
void OrbitCam_Init(void);
void OrbitCam_Term(void);
void OrbitCam_Update(s32 usePad);
void OrbitCam_SetTarget(f32 x, f32 y, f32 z);
void OrbitCam_SetAngles(f32 pitch, f32 yaw, f32 roll);
void OrbitCam_SetDist(f32 dist);
void OrbitCam_SetDistRange(f32 min, f32 max);
void OrbitCam_SetPitchLimit(f32 limit);
void OrbitCam_GetTarget(Vec4 *out);
void OrbitCam_GetAngles(Vec4 *out);
f32 OrbitCam_GetDist(void);
void OrbitCam_GetDistRange(f32 *min, f32 *max);
f32 OrbitCam_GetPitchLimit(void);
void OrbitCam_ClearAngles(void);
void OrbitCam_SetPadLocked(s32 locked);
void OrbitCam_SetFloorClamp(s32 clamp);
# 4 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 5 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 6 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 7 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 8 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2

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
int Port_Beta8FusionStockId(int chara);
int Port_Beta8FusionPartnerAlias(int stock);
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
# 10 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 11 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
# 1 "port/include/mod_select.h" 1



# 1 "port/include/ms_sagas.h" 1


# 1 "port/include/roster_era_order.h" 1





static int RosterEraKey(int id){static const int rows[][2]={

{11,0},{68,1},{66,2},{356,3},{189,4},{157,5},{152,6},{333,7},{69,8},{150,9},{70,10},{156,11},{148,12},{151,13},{155,14},{154,15},{279,16},{280,17},{187,18},
{661,19},{662,20},{663,21},{664,22},{665,23},{666,24},{667,25},{668,26},{670,27},{671,28},{672,29},

{0,100},{13,101},{22,102},{25,103},{26,104},{27,105},{28,106},{301,107},{208,108},{77,109},{79,110},{80,111},{29,112},{345,113},

{73,150},{612,151},{75,152},{190,153},{195,154},{197,155},{71,156},{393,157},

{118,200},{338,201},{120,202},{242,203},{192,204},{121,205},{198,206},{251,207},{325,208},{209,209},{123,210},{203,211},{204,212},

{1,300},{12,301},{167,302},{409,303},{24,304},{82,305},{376,306},{84,307},{85,308},{98,309},{99,310},{86,311},{87,312},{88,313},{89,314},{90,315},{91,316},{96,317},{97,318},

{126,400},{125,401},{206,402},{207,403},{128,404},{263,405},

{3,500},{14,501},{23,502},{159,503},{618,504},{39,505},{41,506},{31,507},{100,508},{101,509},{102,510},{103,511},{104,512},{105,513},{109,514},

{20,600},{408,601},{129,602},{252,603},{253,604},{131,605},{571,606},{267,607},{135,608},{134,609},{265,610},{254,611},

{34,800},{620,801},{434,802},{17,803},{44,804},{46,805},{48,806},{55,807},{56,808},{392,809},{58,810},{337,811},{320,812},{270,813},{184,814},{656,815},{335,816},{210,817},{375,818},{212,819},{205,820},{262,821},{111,822},{112,823},{114,824},{115,825},{116,826},{117,827},{51,828},

{61,900},{137,901},{110,902},{62,903},{383,904},{179,905},{576,906},{277,907},{153,908},{323,909},{324,910},

{181,1000},{586,1001},{578,1002},{579,1003},{580,1004},

{7,1200},{122,1201},{72,1202},{81,1203},{74,1204},{186,1205},{412,1206},{64,1207},{319,1208},{257,1209},{183,1210},{300,1211},{264,1212},{258,1213},{269,1214},{255,1215},{272,1216},{140,1217},{321,1218},{322,1219},{144,1220},{145,1221},{76,1222},{261,1223},{275,1224},{276,1225},{213,1226},{146,1227},

{418,2000},{423,2001},{57,2002},{60,2003},{429,2004},{528,2005},

{435,2050},{524,2051},{525,2052},{526,2053},{529,2054},

{600,2100},{601,2101},{428,2102},{351,2103},{535,2104},{540,2105},{541,2106},

{533,2150},

{445,2200},{426,2201},{359,2202},{447,2203},

{607,2250},

{164,2300},{602,2301},{605,2302},{367,2303},{369,2304},{371,2305},{542,2306},{543,2307},{422,2308},{523,2309},{527,2310},{427,2311},{373,2312},{544,2313},

{379,2400},{449,2401},

{389,2450},{545,2451},{546,2452},{599,2453},{610,2454},{394,2455},

{440,2500},{444,2501},{547,2502},{548,2503},{410,2504},

{161,2600},{170,2601},{177,2602},{260,2603},{256,2604},{259,2605},{271,2606},{185,2607},{278,2608},

{178,2700},{268,2701},{273,2702},{385,2703},{415,2704},{395,2705},{194,2706},{641,2710},{647,2711},{653,2712},{674,2713},{677,2714},{274,2707},{291,2708},

{215,2800},{214,2801},{224,2802},{234,2803},{616,2804},{247,2805},

{451,3000},{457,3001},{462,3002},{463,3003},{465,3004},{469,3005},{482,3006},{484,3007},{486,3008},

{467,3100},{470,3101},{478,3102},{481,3103},

{474,3200},{516,3201},{519,3202},

{489,3300},{490,3301},{491,3302},

{492,3400},{495,3401},{497,3402},

{499,3500},{503,3501},{504,3502},{506,3503},

{510,3600},

{512,3700},{513,3701},

{522,3800}
};unsigned i;for(i=0;i<sizeof(rows)/sizeof(rows[0]);i++)if(rows[i][0]==id)return rows[i][1];return 9000+id;}
# 4 "port/include/ms_sagas.h" 2
enum { SG_ALL,SG_DB,SG_SAIYAN,SG_NAMEK,SG_CELL,SG_BUU,SG_FILM,SG_GT,
       SG_SUPER,SG_DAIMA,SG_AF,SG_HEROES,SG_WHATIF,SG_MV,SG_OTHER,SG_COUNT };
static int sg_group(int cid){
 int key=RosterEraKey(cid==285?255:cid);
 if(cid==194||(cid>=641&&cid<=657)||(cid>=674&&cid<=679))return SG_AF;
 if(cid>=658&&cid<=660)return SG_GT;
 if(key<100)return SG_DB;
 if(key<200)return SG_SAIYAN;
 if(key<300)return SG_FILM;
 if(key<400)return SG_NAMEK;
 if(key<500)return SG_FILM;
 if(key<600)return SG_CELL;
 if(key<800)return SG_FILM;
 if(key<900)return SG_BUU;
 if(key<1200)return SG_FILM;
 if(key<2000)return SG_GT;
 if(key<2100||(key>=2400&&key<2450)||(key>=2500&&key<2600))return SG_FILM;
 if(key<2600)return SG_SUPER;
 if(key<2700)return SG_DAIMA;
 if(key<2800)return SG_HEROES;
 if(key<3000)return SG_WHATIF;
 return key<3900?SG_MV:SG_OTHER;
}
static int sg_in(int cid,int group){
 return cid>=0 && (!group || sg_group(cid)==group || (group==SG_AF && cid==17));
}
static int sg_step(const int *counts,int group,int dir){
 int n;
 for(n=0;n<SG_COUNT;n++){
  group=(group+dir+SG_COUNT)%SG_COUNT;
  if(counts[group])return group;
 }
 return SG_ALL;
}
# 5 "port/include/mod_select.h" 2
# 16 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[512],formDisabled[10];
 int roster[512];
 int forms[10];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
 int potara_available, potara_red, potara_bars, potara_draft;
 int saga,sagaMenu,sagaFocus,sagaCount[SG_COUNT];
 int dummy[16];
} MsView;
typedef struct MsStageView {int active,music,cursor,count,bgmCursor,bgmCount,preview;int stages[192],songs[160],confirmedSong,playingSong;} MsStageView;
void Port_ModernStagePublish(const MsStageView *view);
int Port_ModernStageActive(void);
void Port_ModSelectPublish(const MsView *view);
int Port_ModSelectActive(void);
int Port_ModSelectRun(void);
int Port_ModSelectTournamentRun(MsPick *out,int count);
void Port_ModSelectClear(void);
void Port_ModSelectPlayers(int n);
int Port_ModSelectPlayerCount(void);
int Port_ModSelectCommit(const MsView *view);
int Port_ModSelectPlan(MsPick *out,int actor);
int Port_ModSelectPlanCount(void);
int Port_ModSelectMulti(void);
void Port_ModSelectResult(int team);
int Port_ModSelectWinnerPad(void);
int Port_ModSelectWinningTeam(void);
int Port_ModSelectPlayerWin(void);
int Port_ModSelectItems(int actor,unsigned short *out);
int Port_ModSelectSaveCell(int chara);
int Port_PotaraRedEnabled(int chara);
int Port_PotaraHealthBars(int chara);
void Port_PotaraSetOptions(int chara,int red,int healthBars);
int Port_ModSelectEnabled(void);
int Port_ModSelectCostumeOk(int chara,int costume);




static int MS_Size(int size){return size<1?1:size>9?9:size;}

static int MS_Resize(MsView *v,int side,int delta){
 int a=v->a,b=v->total-v->a;
 if(side==0)a+=delta;else b+=delta;
 if(a<1||b<1||a+b>10)return 0;
 v->a=a;v->total=a+b;return 1;
}
static int MS_Teams(const MsView*v){return v->mode==4?1:v->mode==2?v->total:v->team_count>2?v->team_count:2;}
static int MS_Count(const MsView*v,int team){int i,n=0;for(i=0;i<v->total;i++)if((v->mode==2?i:v->team_count>2?v->pick[i].team:(i<v->a?0:1))==team)n++;return n;}

static int MS_Layout(MsView*v,const int*sizes,int count){int t,j,i=0,total=0;if(count<2||count>10)return 0;for(t=0;t<count;t++){if(sizes[t]<1)return 0;total+=sizes[t];}if(total>10)return 0;v->team_count=count;v->total=total;v->a=sizes[0];for(t=0;t<count;t++)for(j=0;j<sizes[t];j++)v->pick[i++].team=t;return 1;}
static int MS_Edit(MsView*v,int row,int delta){int sizes[10],n=MS_Teams(v),i,best=0,total=v->total;for(i=0;i<n;i++)sizes[i]=MS_Count(v,i);if(row==0){if(delta>0){if(n==10)return 0;if(total==10){for(i=1;i<n;i++)if(sizes[i]>sizes[best])best=i;if(sizes[best]<=1)return 0;sizes[best]--;}sizes[n++]=1;}else{if(n<=2)return 0;n--;for(i=0;i<4;i++)if(v->human_team[i]>=n)v->human_team[i]=n-1;}}else{if(row<1||row>n||sizes[row-1]+delta<1||total+delta>10)return 0;sizes[row-1]+=delta;}return MS_Layout(v,sizes,n);}
static int MS_Side(const MsView *s,int slot){return s->mode==4?0:s->mode==2?slot:s->team_count>2?s->pick[slot].team:(slot<s->a?0:1);}
static int MS_RootSlot(const MsView *s,int actor){
 if(actor<0||actor>=s->total)return -1;
 if(s->mode==2)return actor;
 if(actor==0)return 0;
 if(actor==1)return s->a;
 return actor-1<s->a?actor-1:actor;
}
static int MS_Valid(const MsView *s){
 int i,j;unsigned seen=0;if(!s||s->mode<1||s->mode>3||s->total<2||s->total>16||s->a<1||s->a>=s->total)return 0;
 if(s->team_count>16||s->team_count==1||s->team_count<0)return 0;
 if(s->team_count>2&&(s->pick[0].team!=0||s->pick[s->a].team!=1))return 0;
 for(i=0;i<s->total;i++){
  if(s->team_count>2&&((i<s->a?s->pick[i].team!=0:s->pick[i].team==0)||(i&&s->pick[i].team<s->pick[i-1].team)))return 0;
  if(s->pick[i].team<0||s->pick[i].team>=(s->team_count>2?s->team_count:s->mode==2?s->total:2))return 0;
  seen|=1u<<s->pick[i].team;
  if(s->pick[i].chara<0||s->pick[i].chara>=1024||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=1024||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 12 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
# 1 "port/include/mod_preview_frame.h" 1



static int MPF_Fit(const float *lo,const float *hi,float wide,float current,float *distance,float *height){
 float h,w,d,span,fit;int i;
 if(!(current>0&&current<100000))return 0;
 for(i=0;i<3;i++)if(!(lo[i]>-100000&&hi[i]<100000&&hi[i]>=lo[i]))return 0;
 h=hi[1]-lo[1];w=hi[0]-lo[0];d=hi[2]-lo[2];span=h>w?h:w;if(d>span)span=d;
 if(h<0xa3d70ap-30f||span<=current*0xc00000p-24f)return 0;
 if(!(wide>0x800000p-24f&&wide<0x800000p-21f))wide=1;
 w/=wide*0xb33333p-24f;fit=(h>w?h:w)*0x999999p-22f+d*0x800000p-24f;
 if(!(fit>current&&fit<100000))return 0;
 *distance=fit;*height=(lo[1]+hi[1])*0x800000p-24f+h*0x8f5c28p-27f;return 1;
}
static int MPF_FitBody(const float *lo,const float *hi,float wide,float *dist,float *height){
 float h,w,d;int i;for(i=0;i<3;i++)if(!(lo[i]>-100000&&hi[i]<100000&&hi[i]>=lo[i]))return 0;
 h=hi[1]-lo[1];w=hi[0]-lo[0];d=hi[2]-lo[2];if(h<1||h>10000)return 0;
 if(!(wide>0x800000p-24f&&wide<4)){wide=1;}
 w/=wide*0xb33333p-24f;*dist=(h>w?h:w)*0xa66666p-22f+d*0x800000p-24f;
 *height=(lo[1]+hi[1])*0x800000p-24f+h*0xccccccp-28f;return *dist>1&&*dist<100000;
}



static int MPF_ChildBounds(float *box,float head,float left,float right){
 float foot=left>right?left:right,h=foot-head,top,bottom;
 if(!(h>0x800000p-24f&&h<50&&head>-100000&&foot<100000))return 0;
 top=head-h*0xccccccp-24f;bottom=foot+h*0xa3d70ap-26f;
 if(box[1]<top)box[1]=top;
 if(box[4]>bottom)box[4]=bottom;
 return box[4]>box[1];
}
static float MPF_Abs(float x){return x<0?-x:x;}

static float MPF_FootBottom(const float *m,const float *rel,const float *extent){
 return m[13]+rel[0]*m[1]+rel[1]*m[5]+rel[2]*m[9]
  +MPF_Abs(extent[0]*m[1])+MPF_Abs(extent[1]*m[5])+MPF_Abs(extent[2]*m[9]);
}

static float MPF_GroundLift(float left,float right,float top,float bottom){
 float h=bottom-top,foot=left>right?left:right;
 if(!(h>0xa3d70ap-30f&&h<100000&&left>-100000&&left<100000&&right>-100000&&right<100000))return 0;
 if(!(foot>=top-h*0xccccccp-27f&&foot<=bottom+h*0xccccccp-27f)||foot<=0x800000p-24f)return 0;
 return -foot-0xccccccp-28f;
}
# 13 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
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
# 14 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
# 1 "port/include/tag_tournament_theme.h" 1



static int TT_ThemeStage(int type,int other){switch(type){case 0:return 4;case 1:return 40;case 2:return 6;case 3:return other>=0?other:7;case 4:return 19;default:return 4;}}
static int TT_ThemeMusic(int type){switch(type){case 0:return 0x10B29;case 1:case 3:return 0x10B18;case 2:return 0x10B24;default:return 0x10B1B;}}
# 15 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2
static int sChrViewFitPending,sChrViewFitChara;
static int sChrViewDynamic;
static int sChrViewTournament;
extern int Port_WorldStage(int final);
extern unsigned Port_GameBigAlloc(int size);
extern void Port_Dbg3(const char *,int,int,int,int);
void Port_ChrViewTournament(int on){sChrViewTournament=on;}
static s32 sStagePreviewSize,sStagePreviewLoading,sStagePreviewGero;
static void * __ptr32 __uptr sStagePreviewBuffer;
static int sStagePreviewFile=-1,sStagePreviewId=-1;static float sStagePreviewAngle,sStagePreviewPitch;
extern int strcmp(const char *,const char *);
extern f32 Mathf_Sin(f32);
extern void BtlRes_FreeSingle(void *);
extern void Port_StageSurfacePreviewInit(s32 size);
extern void Port_StageSurfacePreviewDraw(void);
extern void Port_StageSurfacePreviewTerm(void);
# 42 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c"
extern void *memset(void *dst, s32 c, u32 n);


typedef struct ChrViewBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} ChrViewBattleWork;

typedef struct ChrViewStage {
               s32 unk0[2];
               s32 flags;
} ChrViewStage;


typedef struct ChrViewCommon {
               s32 unk0;
               void * __ptr32 __uptr stage;
} ChrViewCommon;

extern ChrViewBattleWork *Battle_GetWork(void);
extern void BtlRes_LoadSingle(s32 fromHeap, void *slot, s32 model);
extern s32 BtlObj_Create(s32 type, void *res, s32 active);
extern u8 *BtlObj_Get(s32 id);
extern s32 BtlObj_Destroy(s32 id);
extern void BtlObjAnim_PlayModel(u8 *obj, s32 anim, s32 mode);
extern void BtlObj_SetPartVisible(u8 *obj, u32 part, s32 on);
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
extern void StgAmb_Init(void);
extern void StgAmb_Term(void);
extern void StgModel_InitStage(void);
extern void StgFx_Init(void);
extern void StgFx_Term(void);
extern void StgFx_DrawPreNoCheck(void);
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
extern void StgModel_Cull(void *view);
extern void StgModel_Draw(void *view);
extern void BtlObjDraw_Draw(void);

extern u8 gBattleProf[];
extern ChrViewStage * __ptr32 __uptr gBtlStage;


extern void *File_Request3(s32 id, void *buf, s32 unused) __asm__("File_Request");


ChrView * __ptr32 __uptr gChrView = 0;
static int mannequin,manFrame;




s32 ChrView_GetModelFile(s32 chara, s32 costume, s32 damaged) {

    return Port_Beta8ResolveFile(chara,costume,damaged,0,chara*10+costume+0x590 +(damaged?4:0));

    if (damaged != 0) {
        return chara * 10 + costume + (0x590 + 4);
    }
    return chara * 10 + costume + 0x590;
}


ChrViewInfo *ChrView_GetCharaInfo(u32 chara) {
    ChrViewInfo * __ptr32 __uptr table = ((void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2)));


    if(chara==244)chara=29;


    if(chara==161||(chara>=302&&chara<=305))chara=11;
    if(chara==170||(chara>=306&&chara<=308))chara=28;
    if(chara>=0xA1){int alias=Port_Beta8StockAlias(chara);chara=alias>=0?(u32)alias:0;}

    if (chara >= 0xA1) {
        return 0;
    }
    return &table[chara];
}


ChrViewSlot *ChrView_AllocSlot(void) {
    ChrViewSlot * __ptr32 __uptr slot = (ChrViewSlot * __ptr32 __uptr )SList_PopFront(&gChrView->free);

    if (slot == 0) {
        return 0;
    }
    return slot;
}


s32 ChrView_FreeSlot(ChrViewSlot *slot) {
    if (slot != 0) {

        if(sChrViewDynamic)BtlRes_FreeSingle(&slot->file);

        SList_PushFront(&gChrView->free, &slot->node);
        return 1;
    }
    return 0;
}


ChrView *ChrView_Get(void) {
    return gChrView;
}


ChrViewSlot *ChrView_GetCur(void) {
    return gChrView->cur;
}

void ChrView_SetCur(ChrViewSlot *slot) {
    gChrView->cur = slot;
}


s32 ChrView_IsLoading(void) {
    return gChrView->loading;
}

void ChrView_SetLoading(s32 loading) {
    gChrView->loading = loading;
}


void ChrView_SetupCamera(s32 chara) {
    ChrViewInfo * __ptr32 __uptr info = ChrView_GetCharaInfo(chara);

    if (info != 0) {

        sChrViewFitPending=sChrViewDynamic?3:0;sChrViewFitChara=chara;

        OrbitCam_Reset();
        OrbitCam_SetFloorClamp(1);
        OrbitCam_SetTarget(0x0p0f, info->targetY, 0x0p0f);
        OrbitCam_SetAngles(0x0p0f,

            sStagePreviewId==41?0x0p0f:

            0xc90fdap-22f, 0x0p0f);
        OrbitCam_SetDist(info->dist);

        if(sChrViewDynamic){
            extern f32 Port_WideFactor(void);
            f32 dist=info->dist*0xc00000p-23f;

            ({ __auto_type __r2l1 = (0x0p0f); __auto_type __r2l2 = (info->targetY+info->dist*0x999999p-26f); __auto_type __r2l3 = (dist*0x86a7efp-25f*Port_WideFactor()*(sStagePreviewId==41?-1:1)); OrbitCam_SetTarget(__r2l3, __r2l2, __r2l1); });
            OrbitCam_SetDist(dist);
            OrbitCam_SetDistRange(dist,dist);
        }else

        if (gChrView->zoom != 0) {
            OrbitCam_SetDistRange(0xc00000p-22f, 0xc80000p-17f);
        } else {
            OrbitCam_SetDistRange(info->dist, info->dist);
        }
        OrbitCam_SetPitchLimit(0xc90fdap-24f);
    }
}


s32 ChrView_StepLoad(ChrViewJob *job) {
    s32 file;
    ChrViewSlot * __ptr32 __uptr old;

    switch (job->state) {
    case 0:
        ChrView_SetLoading(1);
        if (job->count++ >= gChrView->delay) {
            job->state++;
        }
        if (gChrView->delay != 0) {
            break;
        }

    case 1:
        file = ChrView_GetModelFile(job->chara, job->costume, job->damaged);
        job->slot = ChrView_AllocSlot();
        if (job->slot == 0) {
            return 1;
        }
        BtlRes_LoadSingle(

            sChrViewDynamic,



            &job->slot->file, file);



        if(mannequin&&sChrViewDynamic){
            ChrViewFile * __ptr32 __uptr motion=&job->slot->file[1];
            motion->id=0x598;motion->size=File_GetSize(motion->id);
            motion->buf=File_Request3(motion->id,0,0);
        }

        job->state++;
        break;
    case 2:
        if (File_UpdateRequests() == 0) {
            return 0;
        }
        job->slot->obj = BtlObj_Create(mannequin?0:3, &job->slot->file, 1);
        job->obj = BtlObj_Get(job->slot->obj);


        if(sStagePreviewId==41){extern void BtlObjXf_Update(u8*);*(f32 * __ptr32 __uptr )(job->obj+0x964)=0xc90fdap-22f;BtlObjXf_Update(job->obj);}

        BtlObjAnim_PlayModel(job->obj, gChrView->anim, 2);
        (*(u32 * __ptr32 __uptr )((job->obj) + 0xA40)) &= ~0x02000000;
        BtlObj_SetPartVisible(job->obj, 0, 0);
        job->count = 0;
        job->state++;

    case 3:
        if (job->count++ >= 3) {
            ChrView_SetupCamera(job->chara);
            BtlObj_SetPartVisible(job->obj, 0, 1);
            old = ChrView_GetCur();
            if (old != 0) {
                BtlObj_Destroy(old->obj);
                ChrView_FreeSlot(old);
            }
            ChrView_SetCur(job->slot);
            gChrView->stageOn = 1;
            gChrView->visible = 1;
            StgAmb_Init();
            ChrView_SetLoading(0);
            return 1;
        }
        break;
    default:
        return 1;
    }
    return 0;
}


s32 ChrView_StepLoadStage(ChrViewJob *job) {
    ChrViewCommon * __ptr32 __uptr res = (ChrViewCommon * __ptr32 __uptr )gCommonRes->unk20;

    switch (job->state) {
    case 0: {
        int file = 0x197;
        void * __ptr32 __uptr buffer = 0;

        if (sStagePreviewFile >= 0) {
            file = sStagePreviewFile;
            buffer = sStagePreviewBuffer;
            sStagePreviewBuffer = 0;
        } else if (sChrViewTournament) {
            int stage = TT_ThemeStage(sChrViewTournament-1,-1);
            if (sChrViewTournament == 1) {
                stage = Port_WorldStage(0);
            } else if (sChrViewTournament == 2) {
                int island = PortStages_GrandTournamentIsland();
                if (island >= 0) stage = island;
            } else if (sChrViewTournament == 4) {
                int other = PortStages_Find("Other World Tournament");
                if (other >= 0) stage = other;
            }
            file = stage>=0x2A ? 0xD48+70000+stage-0x2A : 1142+stage;
            if (stage >= 0x2A) {
                int size = File_GetSize(file);
                if (size > 0x6CB800) buffer = (void * __ptr32 __uptr )Port_GameBigAlloc(size);
                if (size <= 8 || (size > 0x6CB800 && buffer == 0)) {
                    stage = TT_ThemeStage(sChrViewTournament-1,-1);
                    file = 1142+stage;
                }
            }
            Port_Dbg3("Tournament character select kind/stage/file",sChrViewTournament-1,stage,file,0);
        }

        res->stage = File_Request3(file,buffer,0);
        job->state++;
        break;
    }
    case 1:
        return File_UpdateRequests() != 0;
    default:
        return 1;
    }
    return 0;
}


s32 ChrView_CancelLoad(void) {
    if (ChrView_IsLoading() == 1) {

        if(sChrViewDynamic){
            s32 i;


            if(gChrView->job.slot!=0)for(i=0;i<3;i++)
                Port_FileKeepRequestBuffer(gChrView->job.slot->file[i].buf);
            File_CancelRequests();
        }

        if (gChrView->job.slot != 0) {
            if (gChrView->job.state >= 3) {
                BtlObj_Destroy(gChrView->job.slot->obj);
            }
            ChrView_FreeSlot(gChrView->job.slot);
        }
        File_CancelRequests();
        Job_Clear();
        ChrView_SetLoading(0);
        return 1;
    }
    return 0;
}


s32 ChrView_Hide(void) {
    mannequin=0;
    ChrViewSlot * __ptr32 __uptr slot = ChrView_GetCur();

    gChrView->stageOn = 0;
    StgAmb_Term();
    gChrView->visible = 0;
    if (ChrView_IsLoading() == 1) {
        ChrView_CancelLoad();
    }
    if (slot != 0) {
        BtlObj_Destroy(slot->obj);
        ChrView_FreeSlot(slot);
        ChrView_SetCur(0);
        return 1;
    }
    return 0;
}


static s32 manShow(s32,s32,s32,int);
int Port_ViewerMannequin(void *obj){
 return mannequin&&gChrView&&gChrView->cur&&BtlObj_Get(gChrView->cur->obj)==obj;
}
static void manPose(void){
 extern void BtlObjAnim_PlayAuto(u8 *, int, int);
 extern int BtlObj_HasWork(u8*);
 static const int times[]={0,66,82,151,197,219,241,265,314,336,358,380};
 static const int clips[]={0,0x34,0x35,0,55,56,57,0,403,404,405,0};
 int i;
 if(!mannequin||!gChrView->cur||ChrView_IsLoading()||!gChrView->cur->file[1].buf)return;
 if(!BtlObj_HasWork(BtlObj_Get(gChrView->cur->obj)))return;
 for(i=0;i<12;i++)if(manFrame==times[i]){
  ({ __auto_type __r2l4 = (clips[i]); __auto_type __r2l5 = (BtlObj_Get(gChrView->cur->obj)); BtlObjAnim_PlayAuto(__r2l5, __r2l4, 2); });
 }
 manFrame=(manFrame+1)%441;
}
void Port_ChrViewRandomStage(void){
    if(ChrView_IsLoading())return;
    if(ChrView_GetCur())ChrView_Hide();
    ChrView_SetupCamera(0);
    manShow(0,0,0,1);manFrame=0;
    gChrView->stageOn=1;
    gChrView->visible=1;
    StgAmb_Init();
}



static s32 manShow(s32 chara,s32 costume,s32 damaged,int dummy) {
    ChrViewJob * __ptr32 __uptr job;
    mannequin=dummy;

    if (ChrView_IsLoading() == 1) {
        ChrView_CancelLoad();
    }
    job = &ChrView_Get()->job;
    memset(job, 0, sizeof(ChrViewJob));
    job->step = ChrView_StepLoad;
    job->chara = chara;
    job->costume = costume;
    job->damaged = damaged;
    Job_Push((Job * __ptr32 __uptr )job);
    return 1;
}
s32 ChrView_Show(s32 chara,s32 costume,s32 damaged){return manShow(chara,costume,damaged,0);}


static f32 ChrView_FootBottom(u8 *obj,u8 *part,s32 node,f32 bodyHeight){
 extern u8 *ChrView_Bound(u8*,s32) __asm__("BtlObj_FindBound");
 u8 * __ptr32 __uptr bound=ChrView_Bound(obj,node);f32 rel[3];int i;
 if(bound&&*(u16 * __ptr32 __uptr )(bound+8)){
  for(i=0;i<3;i++)rel[i]=((f32 * __ptr32 __uptr )(bound+0x40))[i]-((f32 * __ptr32 __uptr )(bound+0x10))[i];
  return MPF_FootBottom((f32 * __ptr32 __uptr )(part+0x10),rel,(f32 * __ptr32 __uptr )(bound+0x50));
 }

 bodyHeight*=0xccccccp-29f;if(bodyHeight>1)bodyHeight=1;if(bodyHeight<0xccccccp-27f)bodyHeight=0xccccccp-27f;
 return *(f32 * __ptr32 __uptr )(part+0x44)+bodyHeight;
}



static int refStreetActive;
static void refHostPose(void);
void ChrView_Update(void) {
    View * __ptr32 __uptr view;

    OrbitCam_Update(1);
    Dbg_ProfMark(gBattleProf);
    if (gChrView->stageOn != 0) {
        gBtlStage->flags &= ~1;
    } else {
        gBtlStage->flags |= 1;
    }

    manPose();

    BtlObj_UpdateAll();
    if(refStreetActive)refHostPose();



    if(sChrViewDynamic&&sChrViewFitPending&&gChrView->cur&&gChrView->visible){
        extern f32 Port_WideFactor(void);extern void Port_ModSelectTrace(int,int,int);
        extern u8 *ChrView_Node(u8*,s32) __asm__("BtlObj_GetNode");
        extern void BtlObjXf_Update(u8*),BtlObjPose_CalcMatrices(u8*),BtlObj_UpdateBounds(u8*,u8*);
        u8 * __ptr32 __uptr obj=BtlObj_Get(gChrView->cur->obj);f32 * __ptr32 __uptr box=(f32 * __ptr32 __uptr )(obj+0xAF4),dist,y,wide=Port_WideFactor(),frameBox[6];
        u8 * __ptr32 __uptr left=ChrView_Node(obj,0xB),* __ptr32 __uptr right=ChrView_Node(obj,0xF);
        if(left&&right){

            f32 lift=({ __auto_type __r2l6 = (box[4]); __auto_type __r2l7 = (box[1]); __auto_type __r2l8 = (ChrView_FootBottom(obj,right,0xF,box[4]-box[1])); __auto_type __r2l9 = (ChrView_FootBottom(obj,left,0xB,box[4]-box[1])); MPF_GroundLift(__r2l9, __r2l8, __r2l7, __r2l6); });
            if(sChrViewFitChara==187&&lift==0){f32 lf=ChrView_FootBottom(obj,left,0xB,box[4]-box[1]),rf=ChrView_FootBottom(obj,right,0xF,box[4]-box[1]);f32 foot=lf>rf?lf:rf;if(foot<(-0x800000p-24f)&&foot>-1000)lift=-foot-0xccccccp-28f;}
            if(lift!=0){
                Vec4 target;*(f32 * __ptr32 __uptr )(obj+0x954)+=lift;
                BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);
                OrbitCam_GetTarget(&target);OrbitCam_SetTarget(target.x,target.y+lift,target.z);OrbitCam_Update(0);
                Port_ModSelectTrace(6,sChrViewFitChara,(int)(lift*100));
            }
        }
        if(sChrViewTournament){


            struct ChrViewGround {f32 x,y,z;u8 rest[0x24];} hit;
            extern s32 BtlStage_ProbeGround(s32,Vec4*,void*);
            Vec4 probe={0,-1000,0,1};memset(&hit,0,sizeof(hit));
            BtlStage_ProbeGround(-1,&probe,&hit);
            if(hit.y>-999&&hit.y<10000){
                *(f32 * __ptr32 __uptr )(obj+0x954)+=hit.y;
                BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);
                Port_ModSelectTrace(6,sChrViewFitChara,(int)(hit.y*100));
            }
        }

        {int k;for(k=0;k<6;k++)frameBox[k]=box[k];}
        if(sChrViewFitChara==161||sChrViewFitChara==170||(sChrViewFitChara>=302&&sChrViewFitChara<=308)){
            u8 * __ptr32 __uptr head=ChrView_Node(obj,0x30);
            if(head&&left&&right)MPF_ChildBounds(frameBox,*(f32* __ptr32 __uptr )(head+0x44),*(f32* __ptr32 __uptr )(left+0x44),*(f32* __ptr32 __uptr )(right+0x44));
        }
        if(MPF_FitBody(frameBox,frameBox+3,wide,&dist,&y)){
            if(sChrViewFitChara==275||sChrViewFitChara==276){float body=box[4]-box[1],width=(box[3]-box[0])/(wide*0xb33333p-24f);dist=(body>width?body:width)*0xf33333p-23f+(box[5]-box[2])*0x999999p-26f;}


            if((sChrViewFitChara==275||sChrViewFitChara==666)&&dist>100){float factor=100/dist;*(f32* __ptr32 __uptr )(obj+0xA20)*=factor;*(f32* __ptr32 __uptr )(obj+0x954)*=factor;BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);dist=100;y=(box[1]+box[4])*0x800000p-24f+(box[4]-box[1])*0xccccccp-28f;}
            OrbitCam_SetTarget((box[0]+box[3])*0x800000p-24f+dist*0x86a7efp-25f*wide*(sStagePreviewId==41?-1:1),y,(box[2]+box[5])*0x800000p-24f);
            OrbitCam_SetDist(dist);OrbitCam_SetDistRange(dist,dist);OrbitCam_Update(0);
            Port_ModSelectTrace(5,sChrViewFitChara,(int)(dist*100));sChrViewFitPending=0;
        }else --sChrViewFitPending;
    }

    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    if (ChrView_IsVisible()) {
        BtlObj_UpdateVisibility(0);
        BtlObj_FinishVisibility(0);
        BtlStage_Update();

    if(sStagePreviewFile<0)

    BtlScene_Update();
        view = gBtlCamView;
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(1);
        StgModel_Cull(view);
        if (!refStreetActive) StgModel_Draw(view);
        Dbg_ProfColor(gBattleProf, 0x80FF4040);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(3);
        if (!refStreetActive) StgFx_DrawPreNoCheck();
        Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(2);
        if (refStreetActive) {
            extern void BtlObjLight_GetDir(Vec4*), BtlObjLight_GetColor(Vec4*);
            extern void BtlObjLight_SetDir(Vec4*), BtlObjLight_SetColor(Vec4*);
            Vec4 beforeDir,beforeColor,sun={(-0xa147aep-24f),(-0xa66666p-24f),0xdc28f5p-25f,1},highlight={3,3,4,12};
            BtlObjLight_GetDir(&beforeDir);BtlObjLight_GetColor(&beforeColor);
            BtlObjLight_SetDir(&sun);BtlObjLight_SetColor(&highlight);
            BtlObjDraw_Draw();
            BtlObjLight_SetDir(&beforeDir);BtlObjLight_SetColor(&beforeColor);
        } else BtlObjDraw_Draw();
        Dbg_ProfColor(gBattleProf, 0x8040FF40);
        Gfx_MarkPass(0);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(4);
        Gfx_AddDefaultEnv();

        if (sStagePreviewFile >= 0) {
            Port_StageSurfacePreviewDraw();
        } else

        {
            BtlScene_Draw(1);
        }
        Ot_Draw();
        Dbg_ProfColor(gBattleProf, 0x804040FF);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(0);
        Dbg_ProfColor(gBattleProf, 0x804040FF);
    }
}


s32 ChrView_IsVisible(void) {
    return gChrView->visible;
}


static void ChrView_Begin(void) {

    sChrViewFitPending=0;

    s32 i;
    ChrViewJob * __ptr32 __uptr job;

    Battle_GetWork()->flags &= ~0x100;
    gChrView = Heap_Alloc(sizeof(ChrView), 0x20, 0, 2);
    memset(gChrView, 0, sizeof(ChrView));
    gChrView->anim = 7;

    sChrViewDynamic=Port_ModSelectActive()||sStagePreviewFile>=0;

    for (i = 0; i < 2; i++) {

        gChrView->slot[i].file[0].buf = sChrViewDynamic?0:Heap_Alloc(0xCE000,0x40,0,2);



        gChrView->slot[i].file[0].size = 0;
        gChrView->slot[i].file[0].id = -1;
        if(gChrView->slot[i].file[0].buf)*(s32 * __ptr32 __uptr )gChrView->slot[i].file[0].buf = 0;
        SList_PushFront(&gChrView->free, &gChrView->slot[i].node);
    }
    BtlObj_Init(0);
    BtlObj_SetUnk44FC4(0x800000p-23f);
    OrbitCam_Init();
    Job_Clear();
    job = &ChrView_Get()->job;
    memset(job, 0, sizeof(ChrViewJob));
    job->step = ChrView_StepLoadStage;
    Job_Push((Job * __ptr32 __uptr )job);
}

static void ChrView_Finish(void) {
    StgModel_InitStage();
    StgAmb_Term();
    StgFx_Init();
    Ot_Init();

    if (sStagePreviewFile >= 0) {
        Port_StageSurfacePreviewInit(sStagePreviewSize);
    } else

    {
        BtlScene_Init(8);
    }

    if (sStagePreviewFile < 0)

    Fade_Start(0, 1, 0x800000p-23f);
}

void ChrView_Init(void) {
    ChrView_Begin();
    Load_RunBlocking();
    ChrView_Finish();
}


void ChrView_Term(void) {
    mannequin=0;
    s32 i;

    for (i = 0; i < 2; i++) {

        if(sChrViewDynamic)BtlRes_FreeSingle(&gChrView->slot[i].file);
        else

        Heap_Free(gChrView->slot[i].file[0].buf);
    }
    Heap_Free(gChrView);gChrView=0;
    File_CancelRequests();
    Job_Clear();
    BtlObj_Term();
    OrbitCam_Term();

    if (sStagePreviewFile >= 0) {
        Port_StageSurfacePreviewTerm();
    }

    StgFx_Term();
    BtlStage_Term();

    if(sStagePreviewFile<0)

    BtlScene_Term();
    Ot_Term();
    Dma_ResetBuffers();

    if(sStagePreviewFile<0)

    Adx_StopAll();
    Heap_Free(((ChrViewCommon * __ptr32 __uptr )gCommonRes->unk20)->stage);
    Fade_ResetAll();
}



void Port_StagePreviewCancelPending(void) {
    if (!sStagePreviewLoading) return;
    ChrViewCommon * __ptr32 __uptr res = (ChrViewCommon * __ptr32 __uptr )gCommonRes->unk20;
    extern void Port_FileKeepRequestBuffer(void *);
    Port_FileKeepRequestBuffer(res->stage);
    File_CancelRequests();
    Job_Clear();
    Heap_Free(res->stage);
    res->stage = 0;
    Heap_Free(gChrView);
    gChrView = 0;
    BtlObj_Term();
    OrbitCam_Term();
    sStagePreviewLoading = 0;
    sStagePreviewId = sStagePreviewFile = -1;
}

void Port_StagePreviewEnd(void) {
    Port_StagePreviewCancelPending();
    if (sStagePreviewId >= 0 && gChrView) ChrView_Term();
    sStagePreviewId = sStagePreviewFile = -1;
}
int Port_StagePreviewStep(int stage){
 extern int Port_IsAddedStage(int);extern float BtlStage_GetRadius(void);extern unsigned Port_GameBigAlloc(int);int file,size;float radius;
 if(stage<0||stage==35){Port_StagePreviewEnd();return 0;}
 if(stage!=sStagePreviewId){
  file=Port_IsAddedStage(stage)?0xD48+70000+stage-42:1142+stage;
  size=File_GetSize(file);if(size<=8)return 0;
  Port_StagePreviewEnd();




  if(size>0x6CB800){
   sStagePreviewBuffer=(void * __ptr32 __uptr )Port_GameBigAlloc(size);
   if(!sStagePreviewBuffer)return 0;
  }
  sStagePreviewFile=file;
  sStagePreviewSize=size;
  sStagePreviewId=stage;
  sStagePreviewLoading=1;
  ChrView_Begin();
  return 0;
 }
 if (sStagePreviewLoading) {
  if (Job_Run()) return 0;
  ChrView_Finish();
  sStagePreviewLoading=0;
  sStagePreviewAngle=0xc90fcfp-22f;
  gChrView->stageOn=1;gChrView->visible=1;
  OrbitCam_SetFloorClamp(0);
  OrbitCam_SetPadLocked(1);
  radius=BtlStage_GetRadius();
  if(!(radius>50&&radius<100000))radius=400;
  sStagePreviewGero = ({ __auto_type __r2l10 = ("Laboratorio_Gero.unk"); __auto_type __r2l11 = (PortStages_File(stage)); strcmp(__r2l11, __r2l10); }) == 0;
  if (sStagePreviewGero) {

   const float scale = radius / 0x80c000p-13f;
   sStagePreviewAngle = 0x0p0f;
   sStagePreviewPitch = 0x0p0f;
   OrbitCam_SetTarget(-0xe60000p-17f * scale,-0x900000p-16f * scale,0x820000p-15f * scale);
   radius = 0xb50000p-15f * scale;
  } else if (({ __auto_type __r2l12 = ("Grand_Tournament_Island.unk"); __auto_type __r2l13 = (PortStages_File(stage)); strcmp(__r2l13, __r2l12); }) == 0) {
   sStagePreviewAngle = 0x9eb851p-22f;
   sStagePreviewPitch = (-0xf0a3d7p-25f);
   const float islandScale=radius/0x80c000p-13f;
   OrbitCam_SetTarget(-0xc80000p-17f*islandScale,-0x870000p-16f*islandScale,0x960000p-17f*islandScale);
   radius = 0x884000p-13f*islandScale;
  } else {
   radius *= 0x8cccccp-24f;
   sStagePreviewPitch = (-0x800000p-25f);
   if (stage == 20 || stage == 21) {
    radius *= 0xccccccp-23f;
    sStagePreviewPitch = (-0xe66666p-25f);
   }
   OrbitCam_SetTarget(0,-radius*((stage==20||stage==21)?0xe66666p-25f:0x999999p-26f),0);
  }
  OrbitCam_SetDist(radius);
  OrbitCam_SetDistRange(radius,radius);
 }
 sStagePreviewAngle += sStagePreviewGero ? 0x9374bcp-30f : 0xc49ba5p-33f;
 ({ __auto_type __r2l14 = (sStagePreviewGero ? Mathf_Sin(sStagePreviewAngle)*0x851eb8p-27f : sStagePreviewAngle); __auto_type __r2l15 = (sStagePreviewPitch); OrbitCam_SetAngles(__r2l15, __r2l14, 0); });
 ChrView_Update();
 return 1;
}






static f32 simHeight;
static int simActor = -1, simSlot = -1, simPose = -1, simTicks;
static int visitFace = -1, visitObj = -1;
static ChrViewFile visitFiles[3];
static Vec4 visitCenter;
static int visitFrames;
static f32 visitSole;
extern int Port_SimReadModel(int face, int *size);
extern int Port_SimClock(void);
extern void Port_SimTiming(int face,int stage,int elapsed);

static void SimVisitClear(void) {
    if (visitObj >= 0) BtlObj_Destroy(visitObj);
    visitObj = -1;
    BtlRes_FreeSingle(visitFiles);
}

enum { SIM_KARIN_TOWER = 0x7000, SIM_EARTH = 0x7001 };

static int SimVisitStage(int face,int event) {
    if (face == 0) {
        for (int id=0x2A; id<0x2A +PortStages_Count(); ++id)
            if (!({ __auto_type __r2l16 = ("King_Kai_Planet.unk"); __auto_type __r2l17 = (PortStages_File(id)); strcmp(__r2l17, __r2l16); })) return id;
        return 7;
    }
    if (face == 1) return SIM_KARIN_TOWER;
    if (face == 5) return 5;
    if (face == 4) return event == 33 ? 8 : 5;
    if (face == 2 || face == 3 || face == 6) return 12;
    if (face == 8) return 19;
    if (face == 9) return 7;
    return 22;
}

static int simEarthUnavailable;
static f32 simOrbit;

static void SimChangeMap(int stage) {
    if (sStagePreviewId == stage) return;
    int size = 0, file = SIM_EARTH;
    void * __ptr32 __uptr next;
    if (stage == SIM_EARTH) {
        if (simEarthUnavailable) return;
        next = (void * __ptr32 __uptr )Port_SimReadModel(-1,&size);
        if (!next) { simEarthUnavailable = 1; return; }
        simOrbit = 0x0p0f;
    } else {
        file = stage == SIM_KARIN_TOWER ? 0x197 :
            stage >= 0x2A ? 0xD48+70000+stage-0x2A : 1142+stage;
        size = File_GetSize(file);
        if (size <= 8) return;
        next = (void * __ptr32 __uptr )Port_GameBigAlloc(size);
        if (!next) return;
        File_LoadSync(file,next,0);
    }
    ChrViewCommon * __ptr32 __uptr res = (ChrViewCommon * __ptr32 __uptr )gCommonRes->unk20;
    StgAmb_Term();
    Port_StageSurfacePreviewTerm();
    StgFx_Term();
    BtlStage_Term();
    Dma_ResetBuffers();
    Heap_Free(res->stage);
    res->stage = next;
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    StgModel_InitStage();
    StgFx_Init();
    Port_StageSurfacePreviewInit(size);
    StgAmb_Init();
}

static void SimVisit(int face,int event,int action) {
    int stage = face < 0 && action == 3 ? SIM_EARTH : SimVisitStage(face,event);
    if (face == visitFace) {
        SimChangeMap(stage);
        return;
    }
    int start = Port_SimClock();
    SimVisitClear();
    visitFace = face;
    SimChangeMap(stage);
    visitCenter.x = visitCenter.z = 0;
    visitFrames = 0;
    visitSole = 0;
    if (face >= 0 && sStagePreviewId == 8) {
        extern int BtlStage_GetStartPlace(int,Vec4 *,Vec4 *,int);
        Vec4 rot;
        BtlStage_GetStartPlace(0,&visitCenter,&rot,0);
    }
    if (face >= 0) {
        int chara = face == 0 ? 208 : face == 4 ? 187 : face == 5 ? 280 : face == 9 ? 58 : -1;
        if (chara >= 0) {
            ({ __auto_type __r2l18 = (ChrView_GetModelFile(chara,0,0)); __auto_type __r2l19 = (visitFiles); BtlRes_LoadSingle(1, __r2l19, __r2l18); });
            while (!File_UpdateRequests()) {}
        } else {
            visitFiles[0].buf = (void * __ptr32 __uptr )Port_SimReadModel(refStreetActive && face==6 ? 106 : face,&visitFiles[0].size);
            visitFiles[0].id = 0x590;
        }
        if (visitFiles[0].buf) {
            visitObj = BtlObj_Create(3,visitFiles,1);
            if (visitObj >= 0) {
                u8 * __ptr32 __uptr guest = BtlObj_Get(visitObj);
                (*(u32 * __ptr32 __uptr )((guest) + 0xA40)) &= ~0x02000000;
                BtlObjAnim_PlayModel(guest,7,face == 6 ? 1 : 2);
            }
        }
    }
    ({ __auto_type __r2l20 = (Port_SimClock()-start); __auto_type __r2l21 = (sStagePreviewId); __auto_type __r2l22 = (face); Port_SimTiming(__r2l22, __r2l21, __r2l20); });
}

int Port_SimGuestVisible(void) { return visitObj >= 0 ? visitFace+1 : 0; }
int Port_SimPaozBegin(int fighter, int costume) {
    extern int BtlRes_Request(int,int,int,int), BtlObj_CreateChara(int);
    extern unsigned Port_GameBigAlloc(int);
    const int stage = 22, file = 1142 + stage;
    const int size = File_GetSize(file);
    if (size <= 8) return 0;
    {
        sStagePreviewBuffer = (void * __ptr32 __uptr )Port_GameBigAlloc(size);
        if (!sStagePreviewBuffer) return 0;
    }
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    ChrView_Init();
    simSlot = ({ __auto_type __r2l23 = (Port_Beta8ResolveFile(fighter,costume,0,2,0x599+10*fighter)); __auto_type __r2l24 = (Port_Beta8ResolveFile(fighter,costume,0,1,0x598+10*fighter)); __auto_type __r2l25 = (ChrView_GetModelFile(fighter,costume,0)); BtlRes_Request(0, __r2l25, __r2l24, __r2l23); });
    if (simSlot >= 0) {
        while (!File_UpdateRequests()) {}
        simActor = BtlObj_CreateChara(simSlot);
    }
    if (simActor < 0) {
        Port_StagePreviewEnd();
        simSlot = -1;
        return 0;
    }
    (*(u32 * __ptr32 __uptr )((BtlObj_Get(simActor)) + 0xA40)) &= ~0x02000000;
    gChrView->stageOn = gChrView->visible = 1;
    OrbitCam_SetFloorClamp(0);
    OrbitCam_SetPadLocked(1);
    StgAmb_Init();
    simEarthUnavailable = 0;
    simHeight = 0;
    simPose = -1;
    simTicks = 0;
    return 1;
}

void Port_SimPaozDraw(int action,int face,int event) {
    SimVisit(face,event,action);
    if (face >= 0) action = -1;
    extern void BtlObjAnim_PlayAuto(u8 *, int, int);
    extern int BtlStage_ProbeGround(int,Vec4 *,void *);
    extern f32 Port_WideFactor(void);
    static int lastAction = -1;
    u8 * __ptr32 __uptr obj = BtlObj_Get(simActor);
    f32 * __ptr32 __uptr root = (f32 * __ptr32 __uptr )(obj+0x950);
    f32 * __ptr32 __uptr bounds = (f32 * __ptr32 __uptr )(obj+0xAF4);
    f32 height = bounds[4] - bounds[1];
    if (!(height > 1 && height < 500)) height = 10;
    if (action != lastAction) simTicks = 0;
    lastAction = action;
    int frame = simTicks++;
    if (!simHeight && action < 0 && frame >= 4) simHeight = height;
    if (simHeight) height = simHeight;
    int motion = 0;

    const int rush[] = {55,56,57}, sway[] = {403,404,405};
    if (action == 0) motion = rush[(frame / 22) % 3];
    if (action == 1) motion = sway[(frame / 22) % 3];
    if (action == 2) motion = (frame / 38) % 2 ? 57 : 404;
    if (action == 3) motion = 0x19;
    if (action == 4) motion = 388;
    if (action == 5) motion = frame < 38 ? 1 : 413;
    if (simPose != motion) {
        BtlObjAnim_PlayAuto(obj,motion,action==4?1:2);
        simPose = motion;
    }
    extern int Port_Setting(const char *,int);
    extern f32 BtlStage_GetRadius(void);
    const int flying = action == 3;
    const int reduced = flying && !Port_Setting("mod_title_motion",1);
    const int lap = reduced ? 1440 : 840;
    const f32 phase = (frame % lap) * (0xc90fdap-21f / lap);
    f32 radius = BtlStage_GetRadius() * 0xa3d70ap-25f;
    if (!(radius > 80 && radius < 2000)) radius = 300;
    root[0] = flying ? radius*Mathf_Sin(phase) : 0;
    root[2] = flying ? radius*(1-Mathf_Sin(phase+0xc90fdap-23f)) : 0;
    if (flying && sStagePreviewId == SIM_EARTH) {
        unsigned held = Port_Pad(0)->held;

        f32 step = reduced ? 0xb78034p-32f : 0xb43958p-31f;
        if (held & (0x00000010|0x00080000)) step *= 0xccccccp-23f;
        if (held & (0x00000040|0x00040000)) step *= 0xb33333p-25f;
        simOrbit += step;
        if (simOrbit >= 0xc90fdap-21f) simOrbit -= 0xc90fdap-21f;
        root[0] = 0xe60000p-15f*Mathf_Sin(simOrbit);
        root[2] = 0xe60000p-15f*Mathf_Sin(simOrbit+0xc90fdap-23f);

    }
    if (visitObj >= 0) { root[0] = visitCenter.x+height*0xc7ae14p-24f; root[2] = visitCenter.z; }
    Vec4 probe = {root[0],-1000,root[2],1};
    struct {f32 x,y,z;u8 rest[0x24];} hit = {0};
    BtlStage_ProbeGround(-1,&probe,&hit);
    f32 ground = hit.y > -999 && hit.y < 10000 ? hit.y : 0;
    root[1] = ground;
    if (flying) {

        f32 ceiling = -radius*0xd99999p-24f;
        root[1] = ground - height - 0xa00000p-17f;
        if (sStagePreviewId == SIM_EARTH) ceiling = (-0xf00000p-17f);
        if (root[1] > ceiling) root[1] = ceiling;
    }
    *(f32 * __ptr32 __uptr )(obj+0x964) = action == 3 ? 0xc90fdap-23f-phase : (-0xe66666p-25f);
    if (flying && sStagePreviewId == SIM_EARTH) *(f32 * __ptr32 __uptr )(obj+0x964) = simOrbit+0xc90fdap-23f;
    extern void BtlObjXf_Update(u8 *);
    if (visitObj >= 0) {
        u8 * __ptr32 __uptr guest = BtlObj_Get(visitObj);
        f32 * __ptr32 __uptr p = (f32 * __ptr32 __uptr )(guest+0x950);
        if ((visitFace == 1 || visitFace == 4) && visitFrames == 4) {
            extern u8 *SimGuestNode(u8*,s32) __asm__("BtlObj_GetNode");
            f32 * __ptr32 __uptr box = (f32 * __ptr32 __uptr )(guest+0xAF4);
            f32 bottom = box[4];
            if (visitFace == 4) {
                u8 * __ptr32 __uptr left = SimGuestNode(guest,0xB), * __ptr32 __uptr right = SimGuestNode(guest,0xF);
                if (left && right) {
                    f32 lf = ChrView_FootBottom(guest,left,0xB,box[4]-box[1]);
                    f32 rf = ChrView_FootBottom(guest,right,0xF,box[4]-box[1]);
                    bottom = lf > rf ? lf : rf;
                }
            }
            if (bottom < p[1] && bottom > p[1]-height*2) visitSole = p[1]-bottom;
        }
        ++visitFrames;
        p[0] = visitCenter.x-height*0xc7ae14p-24f; p[2] = visitCenter.z;
        probe.x = p[0]; probe.z = p[2]; probe.y = -1000;
        BtlStage_ProbeGround(-1,&probe,&hit);
        p[1] = (hit.y > -999 && hit.y < 10000 ? hit.y : ground) + visitSole;
        if (visitFace == 8) p[1] -= 0xe00000p-21f;
        *(f32 * __ptr32 __uptr )(guest+0x964) = 0x8a3d70p-23f;
        *(f32 * __ptr32 __uptr )(obj+0x964) = (-0x8a3d70p-23f);
        BtlObjXf_Update(guest);
    }
    BtlObjXf_Update(obj);
    f32 dist = height*0xb33333p-22f;


    if (flying) dist *= 0xb99999p-23f;
    f32 bearing = flying && !reduced ? 0xc90fdap-23f-phase+0xa3d70ap-25f : 0xc90fdap-22f;
    if (flying && sStagePreviewId == SIM_EARTH) bearing = reduced ? 0x0p0f : simOrbit+0xc90fdap-23f;
    OrbitCam_SetAngles(flying ? (-0xf5c28fp-26f) : (-0xb851ebp-27f),bearing,0);
    ({ __auto_type __r2l26 = (root[2]); __auto_type __r2l27 = (root[1]-height*0x851eb8p-24f); __auto_type __r2l28 = (root[0]+dist*0x8f5c28p-26f*Port_WideFactor()); OrbitCam_SetTarget(__r2l28, __r2l27, __r2l26); });
    if (visitObj >= 0) {
        f32 * __ptr32 __uptr box = (f32 * __ptr32 __uptr )(BtlObj_Get(visitObj)+0xAF4);
        f32 h = box[4]-box[1];
        if (h > height && h < 200) height = h;
        dist = height*0xd99999p-22f;
        OrbitCam_SetTarget(visitCenter.x,ground-height*0xb851ebp-25f,visitCenter.z);
    }
    OrbitCam_SetDistRange(dist,dist);
    OrbitCam_SetDist(dist);
    ChrView_Update();
}

# 1 "/tmp/bt3-af-1213-gt/src/battle/character_ref_scene.inc" 1


static int refScene;


# 1 "/tmp/bt3-af-1213-gt/src/battle/bulma-model-size.inc" 1
# 7 "/tmp/bt3-af-1213-gt/src/battle/character_ref_scene.inc" 2
static int refLine=-1,refSpeech;
static float refHeight,refAperture;
static const u16 * __ptr32 __uptr refKeys;
static int refKeyCount,refLipFrame;
struct RefDeform {unsigned offset;float x,y,breeze,lip,restZ,advance;};
static const struct RefDeform facialVerts[]={
# 1 "/tmp/bt3-af-1213-gt/src/battle/gestos-vertices.inc" 1
{485176,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{485272,0xef34d6p-31f,(-0xf36041p-20f),0xd3fb95p-32f,0x0p0f},
{485412,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{485460,(-0xc116c9p-24f),(-0xd7795dp-20f),0xd0e560p-27f,0x0p0f},
{485508,(-0xdea37ap-24f),(-0xd78996p-20f),0xd0e560p-27f,0x0p0f},
{485648,(-0xcd133fp-24f),(-0xda5e16p-20f),0x851eb8p-27f,0x0p0f},
{485696,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{485744,(-0xa9b983p-24f),(-0xd5df6fp-20f),0x851eb8p-27f,0x0p0f},
{485884,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{485932,0xef9bfdp-25f,(-0xcf9ab4p-20f),0x851eb8p-27f,0x0p0f},
{485980,0xffc82ap-25f,(-0xd038e5p-20f),0x851eb8p-27f,0x0p0f},
{486120,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{486168,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{486216,(-0xdbdaa4p-24f),(-0xdeb2c0p-20f),0xb73cb5p-27f,0x0p0f},
{486264,(-0xdbdaa4p-24f),(-0xdeb2c0p-20f),0xb73cb5p-27f,0x0p0f},
{486312,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{486360,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{486500,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{486548,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{486596,(-0xef37fbp-28f),(-0xdff9dap-20f),0xa9c7a7p-27f,0x0p0f},
{486644,(-0xef37fbp-28f),(-0xdff9dap-20f),0xa9c7a7p-27f,0x0p0f},
{486692,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{486740,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{486976,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{487024,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{487072,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{487216,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{487264,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{487312,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{487408,0x8f3237p-31f,(-0xf4dc86p-20f),0xb4be38p-36f,0x0p0f},
{487548,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{487596,0xba95c8p-27f,(-0xe89f6ap-20f),0xda7648p-29f,0x0p0f},
{487644,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{487784,0xe4c22fp-24f,(-0xe059a9p-20f),0xd36ba7p-28f,0x0p0f},
{487832,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{487880,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{488020,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{488068,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{488116,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{488164,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{488212,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{488260,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{488308,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{488356,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{488404,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{488544,(-0xe72581p-25f),(-0xd061c6p-20f),0x851eb8p-27f,0x0p0f},
{488592,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{488640,(-0x9b8561p-24f),(-0xd3bfc6p-20f),0x851eb8p-27f,0x0p0f},
{488780,(-0xbeedddp-24f),(-0xe9e3c6p-20f),0xbe1e13p-29f,0x0p0f},
{488828,(-0xcbd7c2p-24f),(-0xe86238p-20f),0xdfe8e9p-29f,0x0p0f},
{488876,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{489016,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{489064,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{489112,(-0xd9563ap-24f),(-0xd5a838p-20f),0x851eb8p-27f,0x0p0f},
{489160,(-0xd9563ap-24f),(-0xd5a838p-20f),0x851eb8p-27f,0x0p0f},
{489208,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{489256,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{489304,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{489352,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{489400,(-0xcd133fp-24f),(-0xda5e16p-20f),0x851eb8p-27f,0x0p0f},
{489448,(-0xcd133fp-24f),(-0xda5e16p-20f),0x851eb8p-27f,0x0p0f},
{489496,(-0xd8816fp-24f),(-0xdd8604p-20f),0xf99138p-28f,0x0p0f},
{489544,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{489592,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{489640,(-0xd8816fp-24f),(-0xdd8604p-20f),0xf99138p-28f,0x0p0f},
{489688,(-0xdc08c7p-24f),(-0xe1e1b0p-20f),0xbf624bp-28f,0x0p0f},
{489828,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{489876,(-0x9b6a3fp-23f),(-0xe7805ep-20f),0xf4478ap-29f,0x0p0f},
{489924,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{490064,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{490112,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{490160,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{490208,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{490256,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{490304,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{490352,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{490400,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{490448,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{490496,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{490544,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{490592,(-0xcbd7c2p-24f),(-0xe86238p-20f),0xdfe8e9p-29f,0x0p0f},
{490640,(-0xcbd7c2p-24f),(-0xe86238p-20f),0xdfe8e9p-29f,0x0p0f},
{490688,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{490736,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{490784,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{490832,(-0xcbd7c2p-24f),(-0xe86238p-20f),0xdfe8e9p-29f,0x0p0f},
{490880,(-0xc92f3cp-24f),(-0xe87615p-20f),0xae4b01p-28f,0x0p0f},
{490928,(-0xc92f3cp-24f),(-0xe87615p-20f),0xae4b01p-28f,0x0p0f},
{490976,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{491024,(-0xbd29fep-24f),(-0xe8e7cap-20f),0xa6628dp-28f,0x0p0f},
{491164,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{491212,(-0xa4f9c1p-24f),(-0xd8ea89p-20f),0xd0e560p-27f,0x0p0f},
{491260,(-0xfd1fa2p-25f),(-0xdaf136p-20f),0xd0e560p-27f,0x0p0f},
{491400,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{491448,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{491496,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{491544,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{491592,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{491640,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{491688,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{491736,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{491784,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{491832,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{491880,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{491928,(-0x82101fp-23f),(-0xdad551p-20f),0xd0e560p-27f,0x0p0f},
{491976,(-0x82101fp-23f),(-0xdad551p-20f),0xd0e560p-27f,0x0p0f},
{492024,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{492072,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{492120,(-0x8821d0p-23f),(-0xe01687p-20f),0xd6e5b5p-28f,0x0p0f},
{492168,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{492216,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{492264,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{492312,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{492360,(-0xcbb02dp-24f),(-0xdaa953p-20f),0x851eb8p-27f,0x0p0f},
{492500,(-0xd81bcap-24f),(-0xd87f57p-20f),0xd0e560p-27f,0x0p0f},
{492548,(-0xdbdaa4p-24f),(-0xdeb2c0p-20f),0xb73cb5p-27f,0x0p0f},
{492596,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{492644,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{492692,(-0xd81bcap-24f),(-0xd87f57p-20f),0xd0e560p-27f,0x0p0f},
{492740,(-0xcb2a27p-24f),(-0xd7dc29p-20f),0xd0e560p-27f,0x0p0f},
{492788,(-0xcb2a27p-24f),(-0xd7dc29p-20f),0xd0e560p-27f,0x0p0f},
{492836,(-0xd81bcap-24f),(-0xd87f57p-20f),0xd0e560p-27f,0x0p0f},
{492884,(-0xceae9fp-24f),(-0xd9844dp-20f),0xd0e560p-27f,0x0p0f},
{492932,(-0xceae9fp-24f),(-0xd9844dp-20f),0xd0e560p-27f,0x0p0f},
{492980,(-0xd81bcap-24f),(-0xd87f57p-20f),0xd0e560p-27f,0x0p0f},
{493028,(-0xdbdaa4p-24f),(-0xdeb2c0p-20f),0xb73cb5p-27f,0x0p0f},
{493168,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{493216,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{493264,0xc23715p-24f,(-0xeb96a7p-20f),0x999ccfp-29f,0x0p0f},
{493404,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{493452,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{493500,0xc773f2p-24f,(-0xd851adp-20f),0xd0e560p-27f,0x0p0f},
{493548,0xc773f2p-24f,(-0xd851adp-20f),0xd0e560p-27f,0x0p0f},
{493596,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{493644,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{493692,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{493740,0xc773f2p-24f,(-0xd851adp-20f),0xd0e560p-27f,0x0p0f},
{493788,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{493836,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{493884,0xc773f2p-24f,(-0xd851adp-20f),0xd0e560p-27f,0x0p0f},
{493932,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{494072,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{494120,(-0xb5bf05p-25f),(-0xdd859dp-20f),0xc3d4dap-27f,0x0p0f},
{494168,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{494216,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{494264,(-0xb5bf05p-25f),(-0xdd859dp-20f),0xc3d4dap-27f,0x0p0f},
{494312,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
{494360,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
{494408,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{494456,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{494504,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{494552,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
{494600,(-0xef37fbp-28f),(-0xdff9dap-20f),0xa9c7a7p-27f,0x0p0f},
{494648,(-0xef37fbp-28f),(-0xdff9dap-20f),0xa9c7a7p-27f,0x0p0f},
{494696,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{494744,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{494792,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{494840,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{494888,(-0xfd1fa2p-25f),(-0xdaf136p-20f),0xd0e560p-27f,0x0p0f},
{495028,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{495076,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{495124,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{495264,(-0xf6b26bp-25f),(-0xdec149p-20f),0xb6a24ep-27f,0x0p0f},
{495312,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{495360,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{495408,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{495456,(-0xf6b26bp-25f),(-0xdec149p-20f),0xb6a24ep-27f,0x0p0f},
{495504,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{495644,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{495692,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{495740,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{495788,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{495836,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{495884,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{495932,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{495980,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{496028,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{496168,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{496216,(-0x82101fp-23f),(-0xdad551p-20f),0xd0e560p-27f,0x0p0f},
{496264,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{496312,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{496360,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{496408,(-0xf9cb25p-24f),(-0xde326cp-20f),0xbc949cp-27f,0x0p0f},
{496548,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{496596,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{496644,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{496784,0xba95c8p-27f,(-0xe89f6ap-20f),0xda7648p-29f,0x0p0f},
{496832,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{496880,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{496928,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{496976,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{497024,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{497072,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{497120,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{497168,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{497216,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{497264,(-0xe1b2b2p-24f),(-0xe1faebp-20f),0xbe1c3fp-28f,0x0p0f},
{497312,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{497360,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{497408,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{497456,(-0xe1b2b2p-24f),(-0xe1faebp-20f),0xbe1c3fp-28f,0x0p0f},
{497504,(-0xe1b2b2p-24f),(-0xe1faebp-20f),0xbe1c3fp-28f,0x0p0f},
{497552,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{497600,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{497648,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{497696,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{497744,(-0xe1b2b2p-24f),(-0xe1faebp-20f),0xbe1c3fp-28f,0x0p0f},
{497792,(-0xe1b2b2p-24f),(-0xe1faebp-20f),0xbe1c3fp-28f,0x0p0f},
{497840,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{497888,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{498028,0xe4c22fp-24f,(-0xe059a9p-20f),0xd36ba7p-28f,0x0p0f},
{498076,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{498124,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{498172,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{498220,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{498268,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{498316,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{498364,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{498412,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{498460,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{498508,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{498556,0xb58201p-24f,(-0xd594bap-20f),0x851eb8p-27f,0x0p0f},
{498604,0xb58201p-24f,(-0xd594bap-20f),0x851eb8p-27f,0x0p0f},
{498652,0xa0a655p-24f,(-0xda995bp-20f),0x851eb8p-27f,0x0p0f},
{498700,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{498748,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{498796,0xdb3471p-24f,(-0xd4f9f0p-20f),0x851eb8p-27f,0x0p0f},
{498844,0xb58201p-24f,(-0xd594bap-20f),0x851eb8p-27f,0x0p0f},
{498892,0xb58201p-24f,(-0xd594bap-20f),0x851eb8p-27f,0x0p0f},
{498940,0xdb3471p-24f,(-0xd4f9f0p-20f),0x851eb8p-27f,0x0p0f},
{498988,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{499036,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{499084,0xb58201p-24f,(-0xd594bap-20f),0x851eb8p-27f,0x0p0f},
{499132,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{499272,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{499320,0xe4c22fp-24f,(-0xe059a9p-20f),0xd36ba7p-28f,0x0p0f},
{499368,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{499416,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{499464,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{499512,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{499560,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{499608,0xc23715p-24f,(-0xeb96a7p-20f),0x999ccfp-29f,0x0p0f},
{499656,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{499704,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{499752,0xc23715p-24f,(-0xeb96a7p-20f),0x999ccfp-29f,0x0p0f},
{499800,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{499940,(-0xcc3a42p-25f),(-0xe3bdcfp-20f),0x83923ap-27f,0x0p0f},
{499988,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{500036,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{500176,0x88302bp-23f,(-0xe07747p-20f),0xa4aeffp-27f,0x0p0f},
{500224,0xdf9703p-24f,(-0xdd0eddp-20f),0xc8d9abp-27f,0x0p0f},
{500272,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{500320,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{500368,0xdf9703p-24f,(-0xdd0eddp-20f),0xc8d9abp-27f,0x0p0f},
{500416,0xd470fbp-24f,(-0xda15aap-20f),0xd0e560p-27f,0x0p0f},
{500556,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{500604,(-0xfde2efp-26f),(-0xcf01ecp-20f),0x851eb8p-27f,0x0p0f},
{500652,(-0x8bb46fp-25f),(-0xce78bfp-20f),0x851eb8p-27f,0x0p0f},
{500700,(-0x8bb46fp-25f),(-0xce78bfp-20f),0x851eb8p-27f,0x0p0f},
{500748,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{500796,(-0xe72581p-25f),(-0xd061c6p-20f),0x851eb8p-27f,0x0p0f},
{500936,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{500984,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{501032,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{501080,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{501128,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{501176,0xe4c22fp-24f,(-0xe059a9p-20f),0xd36ba7p-28f,0x0p0f},
{501224,0xe4c22fp-24f,(-0xe059a9p-20f),0xd36ba7p-28f,0x0p0f},
{501272,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{501320,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{501368,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{501416,0xcac16dp-24f,(-0xe48976p-20f),0x9dc776p-28f,0x0p0f},
{501464,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{501512,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{501560,0x928af0p-23f,(-0xe13ad2p-20f),0xc7db38p-28f,0x0p0f},
{501608,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{501656,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{501704,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{501752,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{501800,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{501848,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{501896,0x9b3387p-23f,(-0xe704cbp-20f),0xff9846p-29f,0x0p0f},
{501944,0x9b3387p-23f,(-0xe704cbp-20f),0xff9846p-29f,0x0p0f},
{501992,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{502040,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{502088,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{502136,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{502184,0xc43979p-24f,(-0xf2a292p-20f),0xd60d93p-32f,0x0p0f},
{502232,0xc43979p-24f,(-0xf2a292p-20f),0xd60d93p-32f,0x0p0f},
{502280,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{502328,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{502376,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{502424,0xc43979p-24f,(-0xf2a292p-20f),0xd60d93p-32f,0x0p0f},
{502472,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{502612,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{502660,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{502708,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{502756,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{502804,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{502852,(-0x93c89fp-27f),(-0xd5d3ecp-20f),0x851eb8p-27f,0x0p0f},
{502900,(-0x93c89fp-27f),(-0xd5d3ecp-20f),0x851eb8p-27f,0x0p0f},
{502948,0xd8bbf5p-25f,(-0xd53996p-20f),0x851eb8p-27f,0x0p0f},
{502996,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{503044,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{503092,(-0x93c89fp-27f),(-0xd5d3ecp-20f),0x851eb8p-27f,0x0p0f},
{503140,(-0xef40a3p-26f),(-0xdaffeap-20f),0x851eb8p-27f,0x0p0f},
{503188,(-0xef40a3p-26f),(-0xdaffeap-20f),0x851eb8p-27f,0x0p0f},
{503236,(-0x93c89fp-27f),(-0xd5d3ecp-20f),0x851eb8p-27f,0x0p0f},
{503284,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{503332,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{503380,(-0x93c89fp-27f),(-0xd5d3ecp-20f),0x851eb8p-27f,0x0p0f},
{503428,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{503568,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{503616,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{503664,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{503712,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{503760,0xeaf922p-25f,(-0xe63459p-20f),0xd7b9e3p-28f,0x0p0f},
{503808,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{503856,0x81dd5cp-25f,(-0xe9f669p-20f),0x93e9ccp-28f,0x0p0f},
{503904,0xeaf922p-25f,(-0xe63459p-20f),0xd7b9e3p-28f,0x0p0f},
{503952,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{504000,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{504048,0xeaf922p-25f,(-0xe63459p-20f),0xd7b9e3p-28f,0x0p0f},
{504096,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{504144,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{504192,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{504240,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{504380,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{504428,0xea2cdcp-24f,(-0xe8628dp-20f),0xdfe16cp-29f,0x0p0f},
{504476,0x87b23ep-23f,(-0xe3dda1p-20f),0xa6218fp-28f,0x0p0f},
{504524,0x87b23ep-23f,(-0xe3dda1p-20f),0xa6218fp-28f,0x0p0f},
{504572,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{504620,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{504668,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{504716,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{504764,0x9b3387p-23f,(-0xe704cbp-20f),0xff9846p-29f,0x0p0f},
{504812,0x9b3387p-23f,(-0xe704cbp-20f),0xff9846p-29f,0x0p0f},
{504860,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{504908,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{504956,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{505004,0x9b3387p-23f,(-0xe704cbp-20f),0xff9846p-29f,0x0p0f},
{505052,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{505100,0x9ab1ddp-23f,(-0xe663b2p-20f),0x8742b7p-28f,0x0p0f},
{505148,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{505196,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{505244,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{505292,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{505340,0x95b552p-23f,(-0xdb73dfp-20f),0x851eb8p-27f,0x0p0f},
{505388,0x95b552p-23f,(-0xdb73dfp-20f),0x851eb8p-27f,0x0p0f},
{505436,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{505484,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{505532,0x9f49c7p-23f,(-0xe048b4p-20f),0xd44c27p-28f,0x0p0f},
{505580,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{505628,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{505676,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{505724,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{505772,0x88302bp-23f,(-0xe07747p-20f),0xa4aeffp-27f,0x0p0f},
{505820,0x88302bp-23f,(-0xe07747p-20f),0xa4aeffp-27f,0x0p0f},
{505868,0x92d424p-23f,(-0xe2742ap-20f),0xb8048ep-28f,0x0p0f},
{505916,0x87b23ep-23f,(-0xe3dda1p-20f),0xa6218fp-28f,0x0p0f},
{506056,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{506104,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{506152,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{506200,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{506248,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{506296,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{506344,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{506392,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{506440,0xd5b38dp-24f,(-0xdbb05fp-20f),0x851eb8p-27f,0x0p0f},
{506488,0xd5b38dp-24f,(-0xdbb05fp-20f),0x851eb8p-27f,0x0p0f},
{506536,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{506584,0xc1e6abp-24f,(-0xd6546bp-20f),0xd0e560p-27f,0x0p0f},
{506632,0xc1e6abp-24f,(-0xd6546bp-20f),0xd0e560p-27f,0x0p0f},
{506680,0xd5b38dp-24f,(-0xdbb05fp-20f),0x851eb8p-27f,0x0p0f},
{506728,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{506868,0xcd0b63p-24f,(-0xe685bbp-20f),0xd1c48ep-28f,0x0p0f},
{506916,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{506964,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{507012,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{507060,0xcd0b63p-24f,(-0xe685bbp-20f),0xd1c48ep-28f,0x0p0f},
{507108,0xd9c422p-24f,(-0xe58ba1p-20f),0xe432e7p-28f,0x0p0f},
{507156,0xd9c422p-24f,(-0xe58ba1p-20f),0xe432e7p-28f,0x0p0f},
{507204,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{507252,0xe28ef6p-24f,(-0xe43223p-20f),0xa202e1p-28f,0x0p0f},
{507300,0xe28ef6p-24f,(-0xe43223p-20f),0xa202e1p-28f,0x0p0f},
{507348,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{507396,0xd5b38dp-24f,(-0xdbb05fp-20f),0x851eb8p-27f,0x0p0f},
{507444,0xd5b38dp-24f,(-0xdbb05fp-20f),0x851eb8p-27f,0x0p0f},
{507492,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{507540,0xe28ef6p-24f,(-0xe43223p-20f),0xa202e1p-28f,0x0p0f},
{507588,0xe28ef6p-24f,(-0xe43223p-20f),0xa202e1p-28f,0x0p0f},
{507636,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{507684,0x912d45p-23f,(-0xe47799p-20f),0x9ea480p-28f,0x0p0f},
{507732,0x912d45p-23f,(-0xe47799p-20f),0x9ea480p-28f,0x0p0f},
{507780,0xe28ef6p-24f,(-0xe43223p-20f),0xa202e1p-28f,0x0p0f},
{507828,0xea2cdcp-24f,(-0xe8628dp-20f),0xdfe16cp-29f,0x0p0f},
{507876,0xea2cdcp-24f,(-0xe8628dp-20f),0xdfe16cp-29f,0x0p0f},
{507924,0x912d45p-23f,(-0xe47799p-20f),0x9ea480p-28f,0x0p0f},
{507972,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{508020,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{508068,0x912d45p-23f,(-0xe47799p-20f),0x9ea480p-28f,0x0p0f},
{508116,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{508164,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{508212,0x912d45p-23f,(-0xe47799p-20f),0x9ea480p-28f,0x0p0f},
{508260,0x8e5e23p-23f,(-0xdf4376p-20f),0xb14125p-27f,0x0p0f},
{508400,(-0xd82ecap-24f),(-0xf0da3cp-20f),0xd82ca7p-31f,0x0p0f},
{508448,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{508496,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{508544,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{508592,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{508640,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{508688,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{508736,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{508784,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{508832,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{508880,(-0xb00346p-25f),(-0xf42edcp-20f),0xbd0a8cp-33f,0x0p0f},
{508928,0xef34d6p-31f,(-0xf36041p-20f),0xd3fb95p-32f,0x0p0f},
{508976,0xef34d6p-31f,(-0xf36041p-20f),0xd3fb95p-32f,0x0p0f},
{509024,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{509072,0xd42917p-27f,(-0xf0859dp-20f),0xbae355p-30f,0x0p0f},
{509212,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{509260,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{509308,0xa752b9p-24f,(-0xe29648p-20f),0x8f0b67p-27f,0x0p0f},
{509356,0xa752b9p-24f,(-0xe29648p-20f),0x8f0b67p-27f,0x0p0f},
{509404,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{509452,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{509500,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{509548,0xa752b9p-24f,(-0xe29648p-20f),0x8f0b67p-27f,0x0p0f},
{509596,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{509644,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{509692,0xa752b9p-24f,(-0xe29648p-20f),0x8f0b67p-27f,0x0p0f},
{509740,0x9f54c0p-24f,(-0xdddc52p-20f),0xc02f6ap-27f,0x0p0f},
{509788,0x9f54c0p-24f,(-0xdddc52p-20f),0xc02f6ap-27f,0x0p0f},
{509836,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{509884,0x8b5c3ap-24f,(-0xdbff8dp-20f),0xd0e560p-27f,0x0p0f},
{509932,0x8b5c3ap-24f,(-0xdbff8dp-20f),0xd0e560p-27f,0x0p0f},
{509980,0x9f54c0p-24f,(-0xdddc52p-20f),0xc02f6ap-27f,0x0p0f},
{510028,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{510076,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{510124,0x9f54c0p-24f,(-0xdddc52p-20f),0xc02f6ap-27f,0x0p0f},
{510172,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{510220,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{510268,0x9f54c0p-24f,(-0xdddc52p-20f),0xc02f6ap-27f,0x0p0f},
{510316,0xa752b9p-24f,(-0xe29648p-20f),0x8f0b67p-27f,0x0p0f},
{510456,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{510504,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{510552,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{510600,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{510648,(-0xe24d5ep-24f),(-0xe7d0c6p-20f),0xb9f059p-28f,0x0p0f},
{510696,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{510744,(-0xa6bc2fp-24f),(-0xecd4c9p-20f),0xc90567p-29f,0x0p0f},
{510792,(-0xe24d5ep-24f),(-0xe7d0c6p-20f),0xb9f059p-28f,0x0p0f},
{510840,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{510888,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{510936,(-0xe24d5ep-24f),(-0xe7d0c6p-20f),0xb9f059p-28f,0x0p0f},
{510984,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{511032,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{511080,(-0x836d87p-23f),(-0xe864d8p-20f),0xdfad04p-29f,0x0p0f},
{511128,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{511176,(-0x8ae8b0p-23f),(-0xde5a50p-20f),0xbaea63p-27f,0x0p0f},
{511224,(-0xf9cb25p-24f),(-0xde326cp-20f),0xbc949cp-27f,0x0p0f},
{511272,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{511320,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{511368,(-0xf9cb25p-24f),(-0xde326cp-20f),0xbc949cp-27f,0x0p0f},
{511416,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{511464,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{511512,(-0xf9cb25p-24f),(-0xde326cp-20f),0xbc949cp-27f,0x0p0f},
{511560,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{511608,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{511656,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{511704,(-0xc1adb8p-24f),(-0xd6005ep-20f),0xd0e560p-27f,0x0p0f},
{511844,0xbdba0ap-32f,(-0xdada90p-20f),0xd0e560p-27f,0x0p0f},
{511892,0xc19da9p-26f,(-0xdc6758p-20f),0xcffae6p-27f,0x0p0f},
{511940,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{511988,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{512036,0xc19da9p-26f,(-0xdc6758p-20f),0xcffae6p-27f,0x0p0f},
{512084,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{512132,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{512180,0xc19da9p-26f,(-0xdc6758p-20f),0xcffae6p-27f,0x0p0f},
{512228,0xbdba0ap-32f,(-0xdada90p-20f),0xd0e560p-27f,0x0p0f},
{512276,0xbdba0ap-32f,(-0xdada90p-20f),0xd0e560p-27f,0x0p0f},
{512324,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{512372,(-0x93675dp-25f),(-0xdaa292p-20f),0xd0e560p-27f,0x0p0f},
{512420,(-0x93675dp-25f),(-0xdaa292p-20f),0xd0e560p-27f,0x0p0f},
{512468,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{512516,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{512564,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{512612,(-0x93675dp-25f),(-0xdaa292p-20f),0xd0e560p-27f,0x0p0f},
{512660,0xbdba0ap-32f,(-0xdada90p-20f),0xd0e560p-27f,0x0p0f},
{512800,(-0xe1ea99p-25f),(-0xdc4341p-20f),0xd0e560p-27f,0x0p0f},
{512848,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{512896,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{512944,(-0xa07c41p-25f),(-0xde1acap-20f),0xbd9181p-27f,0x0p0f},
{512992,(-0xfd1fa2p-25f),(-0xdaf136p-20f),0xd0e560p-27f,0x0p0f},
{513040,(-0xe1ea99p-25f),(-0xdc4341p-20f),0xd0e560p-27f,0x0p0f},
{513088,(-0xe1ea99p-25f),(-0xdc4341p-20f),0xd0e560p-27f,0x0p0f},
{513136,(-0xfd1fa2p-25f),(-0xdaf136p-20f),0xd0e560p-27f,0x0p0f},
{513184,(-0xa4f9c1p-24f),(-0xd8ea89p-20f),0xd0e560p-27f,0x0p0f},
{513232,(-0xa4f9c1p-24f),(-0xd8ea89p-20f),0xd0e560p-27f,0x0p0f},
{513280,(-0xe1ea99p-25f),(-0xdc4341p-20f),0xd0e560p-27f,0x0p0f},
{513328,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{513376,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{513424,(-0xe1ea99p-25f),(-0xdc4341p-20f),0xd0e560p-27f,0x0p0f},
{513472,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{513520,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{513568,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{513616,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{513664,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{513712,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{513760,(-0xf72192p-26f),(-0xe9bd9bp-20f),0x97bfbcp-28f,0x0p0f},
{513808,(-0xf72192p-26f),(-0xe9bd9bp-20f),0x97bfbcp-28f,0x0p0f},
{513856,0x8fb5d0p-27f,(-0xe952a8p-20f),0x9f07f2p-28f,0x0p0f},
{513904,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{513952,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{514000,0x8fb5d0p-27f,(-0xe952a8p-20f),0x9f07f2p-28f,0x0p0f},
{514048,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{514096,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{514144,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{514192,0xbdba0ap-32f,(-0xdada90p-20f),0xd0e560p-27f,0x0p0f},
{514332,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{514380,0xbb5e0fp-28f,(-0xcd96d0p-20f),0x851eb8p-27f,0x0p0f},
{514428,(-0xd10129p-27f),(-0xcdf25cp-20f),0x851eb8p-27f,0x0p0f},
{514476,(-0xd10129p-27f),(-0xcdf25cp-20f),0x851eb8p-27f,0x0p0f},
{514524,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{514572,(-0xfde2efp-26f),(-0xcf01ecp-20f),0x851eb8p-27f,0x0p0f},
{514712,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{514760,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{514808,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{514856,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{514904,0x81f466p-23f,(-0xdb0e21p-20f),0x851eb8p-27f,0x0p0f},
{514952,0xdb3471p-24f,(-0xd4f9f0p-20f),0x851eb8p-27f,0x0p0f},
{515000,0xdb3471p-24f,(-0xd4f9f0p-20f),0x851eb8p-27f,0x0p0f},
{515048,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{515096,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{515144,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{515192,0xdb3471p-24f,(-0xd4f9f0p-20f),0x851eb8p-27f,0x0p0f},
{515240,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{515288,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{515336,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{515384,0xef9bfdp-25f,(-0xcf9ab4p-20f),0x851eb8p-27f,0x0p0f},
{515432,0xef9bfdp-25f,(-0xcf9ab4p-20f),0x851eb8p-27f,0x0p0f},
{515480,0xb22be0p-25f,(-0xce75e1p-20f),0x851eb8p-27f,0x0p0f},
{515528,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{515576,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{515624,0xb22be0p-25f,(-0xce75e1p-20f),0x851eb8p-27f,0x0p0f},
{515672,0xa5ec5ep-25f,(-0xceff96p-20f),0x851eb8p-27f,0x0p0f},
{515720,0xa5ec5ep-25f,(-0xceff96p-20f),0x851eb8p-27f,0x0p0f},
{515768,0xb0c586p-25f,(-0xce452dp-20f),0x851eb8p-27f,0x0p0f},
{515816,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{515864,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{515912,0xa5ec5ep-25f,(-0xceff96p-20f),0x851eb8p-27f,0x0p0f},
{515960,0xbabc51p-26f,(-0xcdfc06p-20f),0x851eb8p-27f,0x0p0f},
{516008,0xbabc51p-26f,(-0xcdfc06p-20f),0x851eb8p-27f,0x0p0f},
{516056,0xbb5e0fp-28f,(-0xcd96d0p-20f),0x851eb8p-27f,0x0p0f},
{516104,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{516244,0x94d068p-24f,(-0xd12656p-20f),0x851eb8p-27f,0x0p0f},
{516292,0xc3b18ep-24f,(-0xd5d8edp-20f),0x851eb8p-27f,0x0p0f},
{516340,0xcb94d8p-24f,(-0xd676f3p-20f),0x851eb8p-27f,0x0p0f},
{516388,0xcb94d8p-24f,(-0xd676f3p-20f),0x851eb8p-27f,0x0p0f},
{516436,0xffc82ap-25f,(-0xd038e5p-20f),0x851eb8p-27f,0x0p0f},
{516484,0x94d068p-24f,(-0xd12656p-20f),0x851eb8p-27f,0x0p0f},
{516532,0x94d068p-24f,(-0xd12656p-20f),0x851eb8p-27f,0x0p0f},
{516580,0xffc82ap-25f,(-0xd038e5p-20f),0x851eb8p-27f,0x0p0f},
{516628,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{516676,0x8365b9p-24f,(-0xcf21cbp-20f),0x851eb8p-27f,0x0p0f},
{516724,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{516772,0x94d068p-24f,(-0xd12656p-20f),0x851eb8p-27f,0x0p0f},
{516820,0x94d068p-24f,(-0xd12656p-20f),0x851eb8p-27f,0x0p0f},
{516868,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{516916,0xc3b18ep-24f,(-0xd5d8edp-20f),0x851eb8p-27f,0x0p0f},
{516964,0xc3b18ep-24f,(-0xd5d8edp-20f),0x851eb8p-27f,0x0p0f},
{517012,0xd470fbp-24f,(-0xda15aap-20f),0xd0e560p-27f,0x0p0f},
{517060,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{517108,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{517156,0xd470fbp-24f,(-0xda15aap-20f),0xd0e560p-27f,0x0p0f},
{517204,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{517252,0x862f62p-23f,(-0xdb0c20p-20f),0x851eb8p-27f,0x0p0f},
{517300,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{517348,0x95b552p-23f,(-0xdb73dfp-20f),0x851eb8p-27f,0x0p0f},
{517396,0x95b552p-23f,(-0xdb73dfp-20f),0x851eb8p-27f,0x0p0f},
{517444,0xe04381p-24f,(-0xd5ac52p-20f),0x851eb8p-27f,0x0p0f},
{517492,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{517540,0x8db845p-23f,(-0xd8ed90p-20f),0x851eb8p-27f,0x0p0f},
{517588,0x95b552p-23f,(-0xdb73dfp-20f),0x851eb8p-27f,0x0p0f},
{517636,0x9d843bp-23f,(-0xdfd71fp-20f),0xda3169p-28f,0x0p0f},
{517824,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{517872,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{517920,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{518016,0xd5bd50p-25f,(-0xf47ad7p-20f),0x92d65bp-34f,0x0p0f},
{518064,0xd5bd50p-25f,(-0xf47ad7p-20f),0x92d65bp-34f,0x0p0f},
{518112,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{518160,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{518208,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{518256,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{518304,0x812807p-24f,(-0xf119afp-20f),0x9cebbep-30f,0x0p0f},
{518352,0x812807p-24f,(-0xf119afp-20f),0x9cebbep-30f,0x0p0f},
{518400,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{518448,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{518588,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{518636,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{518684,0xc23715p-24f,(-0xeb96a7p-20f),0x999ccfp-29f,0x0p0f},
{518732,0xc23715p-24f,(-0xeb96a7p-20f),0x999ccfp-29f,0x0p0f},
{518780,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{518828,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{518876,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{518924,0x827503p-23f,(-0xea8806p-20f),0xb01eb6p-29f,0x0p0f},
{518972,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{519020,0x8165fdp-23f,(-0xeef914p-20f),0xadb46ep-30f,0x0p0f},
{519068,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{519116,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{519164,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{519212,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{519260,0x975efap-24f,(-0xf418f1p-20f),0x86f7abp-33f,0x0p0f},
{519308,0x975efap-24f,(-0xf418f1p-20f),0x86f7abp-33f,0x0p0f},
{519356,0xbb399fp-24f,(-0xf44e51p-20f),0xc8b134p-34f,0x0p0f},
{519500,0x975efap-24f,(-0xf418f1p-20f),0x86f7abp-33f,0x0p0f},
{519548,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{519596,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{519644,0x975efap-24f,(-0xf418f1p-20f),0x86f7abp-33f,0x0p0f},
{519692,0xd13059p-24f,(-0xf0f674p-20f),0xd0f15fp-31f,0x0p0f},
{519832,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{519880,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{519928,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
{519976,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
{520024,(-0xb5bf05p-25f),(-0xdd859dp-20f),0xc3d4dap-27f,0x0p0f},
{520072,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{520120,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{520168,(-0xb5bf05p-25f),(-0xdd859dp-20f),0xc3d4dap-27f,0x0p0f},
{520216,(-0xf6b26bp-25f),(-0xdec149p-20f),0xb6a24ep-27f,0x0p0f},
{520264,(-0xf6b26bp-25f),(-0xdec149p-20f),0xb6a24ep-27f,0x0p0f},
{520312,(-0xb5bf05p-25f),(-0xdd859dp-20f),0xc3d4dap-27f,0x0p0f},
{520360,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{520408,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{520456,(-0xf6b26bp-25f),(-0xdec149p-20f),0xb6a24ep-27f,0x0p0f},
{520504,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{520552,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{520600,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{520648,(-0xba8dd9p-24f),(-0xd84784p-20f),0xd0e560p-27f,0x0p0f},
{520788,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{520836,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{520884,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{520932,(-0x81b1c7p-23f),(-0xe25994p-20f),0x916da7p-27f,0x0p0f},
{520980,(-0xe24d5ep-24f),(-0xe7d0c6p-20f),0xb9f059p-28f,0x0p0f},
{521028,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{521076,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{521124,(-0xe24d5ep-24f),(-0xe7d0c6p-20f),0xb9f059p-28f,0x0p0f},
{521172,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{521220,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{521268,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{521316,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{521364,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{521412,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{521460,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{521508,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{521556,(-0x9c53f3p-24f),(-0xe7e6a4p-20f),0xb8635ep-28f,0x0p0f},
{521604,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{521652,(-0xa598bfp-25f),(-0xefa0f8p-20f),0xeb6594p-30f,0x0p0f},
{521700,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{521748,0xd42917p-27f,(-0xf0859dp-20f),0xbae355p-30f,0x0p0f},
{521796,0xd42917p-27f,(-0xf0859dp-20f),0xbae355p-30f,0x0p0f},
{521844,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{521892,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{521940,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{521988,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{522036,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{522084,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{522132,(-0xe9df10p-26f),(-0xe94afep-20f),0x9f8e3dp-28f,0x0p0f},
{522180,(-0xc56cd7p-25f),(-0xe2b42fp-20f),0x8ddfa5p-27f,0x0p0f},
{522320,(-0xcbb02dp-24f),(-0xdaa953p-20f),0x851eb8p-27f,0x0p0f},
{522368,(-0xc116c9p-24f),(-0xd7795dp-20f),0xd0e560p-27f,0x0p0f},
{522416,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{522464,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{522512,(-0xc116c9p-24f),(-0xd7795dp-20f),0xd0e560p-27f,0x0p0f},
{522560,(-0xdea37ap-24f),(-0xd78996p-20f),0xd0e560p-27f,0x0p0f},
{522608,(-0xdea37ap-24f),(-0xd78996p-20f),0xd0e560p-27f,0x0p0f},
{522656,(-0xe5b823p-24f),(-0xd8dfa3p-20f),0x851eb8p-27f,0x0p0f},
{522704,(-0x82101fp-23f),(-0xdad551p-20f),0xd0e560p-27f,0x0p0f},
{522752,(-0x82101fp-23f),(-0xdad551p-20f),0xd0e560p-27f,0x0p0f},
{522800,(-0xdea37ap-24f),(-0xd78996p-20f),0xd0e560p-27f,0x0p0f},
{522848,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{522896,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{522944,(-0xdea37ap-24f),(-0xd78996p-20f),0xd0e560p-27f,0x0p0f},
{522992,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{523040,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{523088,(-0xef996fp-24f),(-0xd989eap-20f),0xd0e560p-27f,0x0p0f},
{523136,(-0xc1adb8p-24f),(-0xd6005ep-20f),0xd0e560p-27f,0x0p0f},
{523184,(-0xc1adb8p-24f),(-0xd6005ep-20f),0xd0e560p-27f,0x0p0f},
{523232,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{523280,(-0xcd230bp-24f),(-0xdb15d5p-20f),0xd0e560p-27f,0x0p0f},
{523328,(-0xcd230bp-24f),(-0xdb15d5p-20f),0xd0e560p-27f,0x0p0f},
{523376,(-0xc1adb8p-24f),(-0xd6005ep-20f),0xd0e560p-27f,0x0p0f},
{523424,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{523472,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{523520,(-0xcd230bp-24f),(-0xdb15d5p-20f),0xd0e560p-27f,0x0p0f},
{523568,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{523616,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{523664,(-0xe1abe1p-24f),(-0xdc2791p-20f),0xd0e560p-27f,0x0p0f},
{523712,(-0xd59231p-24f),(-0xe2b107p-20f),0x8dff43p-27f,0x0p0f},
{523852,(-0xcc3a42p-25f),(-0xe3bdcfp-20f),0x83923ap-27f,0x0p0f},
{523900,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{523948,(-0xf72192p-26f),(-0xe9bd9bp-20f),0x97bfbcp-28f,0x0p0f},
{523996,(-0xf72192p-26f),(-0xe9bd9bp-20f),0x97bfbcp-28f,0x0p0f},
{524044,(-0xcc3a42p-25f),(-0xe3bdcfp-20f),0x83923ap-27f,0x0p0f},
{524092,(-0x8f54b0p-24f),(-0xe93e2cp-20f),0xa06f38p-28f,0x0p0f},
{524140,(-0x8f54b0p-24f),(-0xe93e2cp-20f),0xa06f38p-28f,0x0p0f},
{524188,(-0xcc3a42p-25f),(-0xe3bdcfp-20f),0x83923ap-27f,0x0p0f},
{524236,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{524284,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{524332,(-0x8f54b0p-24f),(-0xe93e2cp-20f),0xa06f38p-28f,0x0p0f},
{524380,(-0xbd29fep-24f),(-0xe8e7cap-20f),0xa6628dp-28f,0x0p0f},
{524428,(-0xbd29fep-24f),(-0xe8e7cap-20f),0xa6628dp-28f,0x0p0f},
{524476,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{524524,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{524572,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{524620,(-0xf322d1p-24f),(-0xe36bc4p-20f),0xabb84fp-28f,0x0p0f},
{524668,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{524716,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{524764,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{524812,(-0xcd230bp-24f),(-0xdb15d5p-20f),0xd0e560p-27f,0x0p0f},
{524860,(-0xcd230bp-24f),(-0xdb15d5p-20f),0xd0e560p-27f,0x0p0f},
{524908,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{524956,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{525004,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{525052,(-0xd6e621p-24f),(-0xda00e7p-20f),0xd0e560p-27f,0x0p0f},
{525100,(-0xc116c9p-24f),(-0xd7795dp-20f),0xd0e560p-27f,0x0p0f},
{525148,(-0xc116c9p-24f),(-0xd7795dp-20f),0xd0e560p-27f,0x0p0f},
{525196,(-0xe941b7p-24f),(-0xdd2a79p-20f),0xfe7ebbp-28f,0x0p0f},
{525244,(-0xcbb02dp-24f),(-0xdaa953p-20f),0x851eb8p-27f,0x0p0f},
{525384,(-0xceae9fp-24f),(-0xd9844dp-20f),0xd0e560p-27f,0x0p0f},
{525432,(-0xdbdaa4p-24f),(-0xdeb2c0p-20f),0xb73cb5p-27f,0x0p0f},
{525480,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{525528,(-0xc00e7bp-24f),(-0xe0387bp-20f),0xa73b09p-27f,0x0p0f},
{525576,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{525624,(-0xceae9fp-24f),(-0xd9844dp-20f),0xd0e560p-27f,0x0p0f},
{525672,(-0xceae9fp-24f),(-0xd9844dp-20f),0xd0e560p-27f,0x0p0f},
{525720,(-0xcb2a27p-24f),(-0xd7dc29p-20f),0xd0e560p-27f,0x0p0f},
{525768,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{525816,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{525864,(-0xcb2a27p-24f),(-0xd7dc29p-20f),0xd0e560p-27f,0x0p0f},
{525912,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{525960,(-0xb1ea88p-24f),(-0xdcff23p-20f),0xc98463p-27f,0x0p0f},
{526008,(-0xba8dd9p-24f),(-0xd84784p-20f),0xd0e560p-27f,0x0p0f},
{526056,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{526104,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{526152,(-0xba8dd9p-24f),(-0xd84784p-20f),0xd0e560p-27f,0x0p0f},
{526200,(-0x8883bap-24f),(-0xdb381cp-20f),0xd0e560p-27f,0x0p0f},
{526248,(-0x8883bap-24f),(-0xdb381cp-20f),0xd0e560p-27f,0x0p0f},
{526296,(-0xba8dd9p-24f),(-0xd84784p-20f),0xd0e560p-27f,0x0p0f},
{526344,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{526392,(-0x9be671p-24f),(-0xda52bdp-20f),0xd0e560p-27f,0x0p0f},
{526440,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{526488,(-0x8883bap-24f),(-0xdb381cp-20f),0xd0e560p-27f,0x0p0f},
{526536,(-0x8883bap-24f),(-0xdb381cp-20f),0xd0e560p-27f,0x0p0f},
{526584,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{526632,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{526680,(-0xa059a7p-24f),(-0xdd5e34p-20f),0xc57e64p-27f,0x0p0f},
{526728,(-0xfc8a7ap-26f),(-0xdf734cp-20f),0xaf496dp-27f,0x0p0f},
{526776,(-0xcc3a42p-25f),(-0xe3bdcfp-20f),0x83923ap-27f,0x0p0f},
{526916,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{526964,0x9571afp-24f,(-0xe846fcp-20f),0xb197eap-28f,0x0p0f},
{527012,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{527060,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{527108,0x9571afp-24f,(-0xe846fcp-20f),0xb197eap-28f,0x0p0f},
{527156,0xcd0b63p-24f,(-0xe685bbp-20f),0xd1c48ep-28f,0x0p0f},
{527296,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{527344,(-0xfd1fa2p-25f),(-0xdaf136p-20f),0xd0e560p-27f,0x0p0f},
{527392,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{527440,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{527488,(-0x86a183p-25f),(-0xdb3281p-20f),0xd0e560p-27f,0x0p0f},
{527536,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{527584,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{527632,(-0x8baf96p-27f),(-0xdd5ed2p-20f),0xc577b7p-27f,0x0p0f},
{527680,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{527728,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{527776,0xbbab21p-27f,(-0xe09394p-20f),0xa389e2p-27f,0x0p0f},
{527824,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{527872,0x844ae8p-28f,(-0xde85c5p-20f),0xb91b19p-27f,0x0p0f},
{527920,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{527968,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{528016,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{528064,0x873d3ap-25f,(-0xe42a79p-20f),0xfed149p-28f,0x0p0f},
{528112,0xeaf922p-25f,(-0xe63459p-20f),0xd7b9e3p-28f,0x0p0f},
{528160,0xeaf922p-25f,(-0xe63459p-20f),0xd7b9e3p-28f,0x0p0f},
{528208,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{528256,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{528304,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{528352,0x97ae24p-24f,(-0xe4b00bp-20f),0xf4ab9ep-28f,0x0p0f},
{528400,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{528448,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{528496,0xd38d1dp-25f,(-0xdfabd4p-20f),0xacf7e8p-27f,0x0p0f},
{528544,0x8fb5d0p-27f,(-0xe952a8p-20f),0x9f07f2p-28f,0x0p0f},
{528592,0x8fb5d0p-27f,(-0xe952a8p-20f),0x9f07f2p-28f,0x0p0f},
{528640,0x9571afp-24f,(-0xe846fcp-20f),0xb197eap-28f,0x0p0f},
{528688,0x909dd0p-24f,(-0xe46f29p-20f),0xf99669p-28f,0x0p0f},
{528828,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{528876,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{528924,0xd42917p-27f,(-0xf0859dp-20f),0xbae355p-30f,0x0p0f},
{528972,0xd42917p-27f,(-0xf0859dp-20f),0xbae355p-30f,0x0p0f},
{529020,0xef34d6p-31f,(-0xf36041p-20f),0xd3fb95p-32f,0x0p0f},
{529068,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{529116,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{529164,0xef34d6p-31f,(-0xf36041p-20f),0xd3fb95p-32f,0x0p0f},
{529308,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{529356,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{529404,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{529928,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{529976,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{530024,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{530072,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{530120,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{530264,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{530312,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{530360,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{530456,0xd5bd50p-25f,(-0xf47ad7p-20f),0x92d65bp-34f,0x0p0f},
{530504,0xd5bd50p-25f,(-0xf47ad7p-20f),0x92d65bp-34f,0x0p0f},
{530552,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{530600,0xa3e9eap-25f,(-0xf318b2p-20f),0xa3e31ep-32f,0x0p0f},
{530648,0xa3e9eap-25f,(-0xf318b2p-20f),0xa3e31ep-32f,0x0p0f},
{530696,0xd5bd50p-25f,(-0xf47ad7p-20f),0x92d65bp-34f,0x0p0f},
{530744,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{530792,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{530840,0xa3e9eap-25f,(-0xf318b2p-20f),0xa3e31ep-32f,0x0p0f},
{530888,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{530936,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{530984,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{531032,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{531080,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{531128,0xd1595fp-25f,(-0xf12878p-20f),0x99ff0fp-30f,0x0p0f},
{531176,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{531224,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{531272,0xd6937dp-26f,(-0xed4010p-20f),0xbbe93fp-29f,0x0p0f},
{531320,0xdf88b8p-26f,(-0xf37947p-20f),0xc4ab40p-32f,0x0p0f},
{531460,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{531508,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{531556,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{531604,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{531652,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{531700,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{531748,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{531796,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{531844,(-0xef40a3p-26f),(-0xdaffeap-20f),0x851eb8p-27f,0x0p0f},
{531892,(-0xef40a3p-26f),(-0xdaffeap-20f),0x851eb8p-27f,0x0p0f},
{531940,(-0xaf7da5p-24f),(-0xdb9fb3p-20f),0x851eb8p-27f,0x0p0f},
{531988,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{532036,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{532084,(-0xef40a3p-26f),(-0xdaffeap-20f),0x851eb8p-27f,0x0p0f},
{532132,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{532180,0xe1f926p-26f,(-0xdabb63p-20f),0x851eb8p-27f,0x0p0f},
{532228,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{532276,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{532324,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{532372,(-0x8393eep-25f),(-0xe06ab2p-20f),0xd28a48p-28f,0x0p0f},
{532420,0xba95c8p-27f,(-0xe89f6ap-20f),0xda7648p-29f,0x0p0f},
{532468,0xba95c8p-27f,(-0xe89f6ap-20f),0xda7648p-29f,0x0p0f},
{532516,0xbd5c10p-25f,(-0xdfb06ap-20f),0xdc35e8p-28f,0x0p0f},
{532564,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{532612,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{532660,0xba95c8p-27f,(-0xe89f6ap-20f),0xda7648p-29f,0x0p0f},
{532708,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{532756,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{532804,0xe908e5p-25f,(-0xeb139fp-20f),0xa46be5p-29f,0x0p0f},
{532852,0x9c7b99p-24f,(-0xf152f1p-20f),0xb9a6eap-31f,0x0p0f},
{532992,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{533040,(-0xfde2efp-26f),(-0xcf01ecp-20f),0x851eb8p-27f,0x0p0f},
{533088,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{533136,0x9f6017p-29f,(-0xccdebep-20f),0x851eb8p-27f,0x0p0f},
{533184,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{533232,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{533280,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{533328,(-0x9ca2fcp-24f),(-0xd60e21p-20f),0x851eb8p-27f,0x0p0f},
{533376,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{533424,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{533472,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{533520,(-0xfbdf4bp-25f),(-0xcfc7cdp-20f),0x851eb8p-27f,0x0p0f},
{533568,(-0xfbdf4bp-25f),(-0xcfc7cdp-20f),0x851eb8p-27f,0x0p0f},
{533616,(-0x8790d9p-25f),(-0xce4835p-20f),0x851eb8p-27f,0x0p0f},
{533664,(-0xe72581p-25f),(-0xd061c6p-20f),0x851eb8p-27f,0x0p0f},
{533712,(-0xe72581p-25f),(-0xd061c6p-20f),0x851eb8p-27f,0x0p0f},
{533760,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{533808,(-0xfbdf4bp-25f),(-0xcfc7cdp-20f),0x851eb8p-27f,0x0p0f},
{533856,(-0xfbdf4bp-25f),(-0xcfc7cdp-20f),0x851eb8p-27f,0x0p0f},
{533904,(-0xc35fd3p-24f),(-0xd604e0p-20f),0x851eb8p-27f,0x0p0f},
{533952,(-0xd9563ap-24f),(-0xd5a838p-20f),0x851eb8p-27f,0x0p0f},
{534000,(-0xd9563ap-24f),(-0xd5a838p-20f),0x851eb8p-27f,0x0p0f},
{534048,(-0xfbdf4bp-25f),(-0xcfc7cdp-20f),0x851eb8p-27f,0x0p0f},
{534096,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{534144,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{534192,(-0xd9563ap-24f),(-0xd5a838p-20f),0x851eb8p-27f,0x0p0f},
{534240,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{534288,(-0x9a95a7p-23f),(-0xdd01ccp-20f),0x80588cp-27f,0x0p0f},
{534336,(-0xcf1f9ap-24f),(-0xd57a8cp-20f),0x851eb8p-27f,0x0p0f},
{534384,(-0x8a6ea0p-23f),(-0xdc4581p-20f),0x851eb8p-27f,0x0p0f},
{534524,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{534572,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{534620,0xc9c9b4p-24f,(-0xdc4b49p-20f),0xd0e560p-27f,0x0p0f},
{534668,0xc9c9b4p-24f,(-0xdc4b49p-20f),0xd0e560p-27f,0x0p0f},
{534716,0x9d4877p-24f,(-0xd9ebb9p-20f),0xd0e560p-27f,0x0p0f},
{534764,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{534812,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{534860,0x9d4877p-24f,(-0xd9ebb9p-20f),0xd0e560p-27f,0x0p0f},
{534908,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{534956,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{535004,0x9d4877p-24f,(-0xd9ebb9p-20f),0xd0e560p-27f,0x0p0f},
{535052,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{535100,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{535148,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{535196,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{535244,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{535292,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{535340,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{535388,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{535436,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{535484,0xc42f1ep-24f,(-0xd97c8ep-20f),0xd0e560p-27f,0x0p0f},
{535532,0xc42f1ep-24f,(-0xd97c8ep-20f),0xd0e560p-27f,0x0p0f},
{535580,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{535628,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{535676,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{535724,0xc9c9b4p-24f,(-0xdc4b49p-20f),0xd0e560p-27f,0x0p0f},
{535772,0xc42f1ep-24f,(-0xd97c8ep-20f),0xd0e560p-27f,0x0p0f},
{535820,0xc42f1ep-24f,(-0xd97c8ep-20f),0xd0e560p-27f,0x0p0f},
{535868,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{535916,0xc9c9b4p-24f,(-0xdc4b49p-20f),0xd0e560p-27f,0x0p0f},
{535964,0xc9c9b4p-24f,(-0xdc4b49p-20f),0xd0e560p-27f,0x0p0f},
{536012,0xdd600fp-24f,(-0xdbf5a2p-20f),0xd0e560p-27f,0x0p0f},
{536060,0x9d4877p-24f,(-0xd9ebb9p-20f),0xd0e560p-27f,0x0p0f},
{536200,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{536248,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{536296,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{536344,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{536392,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{536440,0x95e774p-24f,(-0xdae574p-20f),0xd0e560p-27f,0x0p0f},
{536488,0x95e774p-24f,(-0xdae574p-20f),0xd0e560p-27f,0x0p0f},
{536536,0xc70510p-24f,(-0xdc353ep-20f),0xd0e560p-27f,0x0p0f},
{536584,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{536632,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{536680,0xaa8a92p-24f,(-0xddb996p-20f),0xc1a4d7p-27f,0x0p0f},
{536728,0x95e774p-24f,(-0xdae574p-20f),0xd0e560p-27f,0x0p0f},
{536776,0x95e774p-24f,(-0xdae574p-20f),0xd0e560p-27f,0x0p0f},
{536824,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{536872,0xaa8a92p-24f,(-0xddb996p-20f),0xc1a4d7p-27f,0x0p0f},
{536920,0xaa8a92p-24f,(-0xddb996p-20f),0xc1a4d7p-27f,0x0p0f},
{536968,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{537016,0x8b5c3ap-24f,(-0xdbff8dp-20f),0xd0e560p-27f,0x0p0f},
{537064,0x8b5c3ap-24f,(-0xdbff8dp-20f),0xd0e560p-27f,0x0p0f},
{537112,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{537160,0xaa8a92p-24f,(-0xddb996p-20f),0xc1a4d7p-27f,0x0p0f},
{537208,0xaa8a92p-24f,(-0xddb996p-20f),0xc1a4d7p-27f,0x0p0f},
{537256,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{537304,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{537352,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{537400,0xa2a4fcp-24f,(-0xe27947p-20f),0x902ea6p-27f,0x0p0f},
{537448,0xcd0b63p-24f,(-0xe685bbp-20f),0xd1c48ep-28f,0x0p0f},
{537496,0xcd0b63p-24f,(-0xe685bbp-20f),0xd1c48ep-28f,0x0p0f},
{537544,0xd72cf9p-24f,(-0xdc742ap-20f),0xcf6eb2p-27f,0x0p0f},
{537592,0xb89656p-24f,(-0xdd10f4p-20f),0xc8c2fep-27f,0x0p0f},
{537732,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{537780,0xfba094p-24f,(-0xe49965p-20f),0xf6626fp-28f,0x0p0f},
{537828,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{537876,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{537924,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{537972,0xc43979p-24f,(-0xf2a292p-20f),0xd60d93p-32f,0x0p0f},
{538020,0xc43979p-24f,(-0xf2a292p-20f),0xd60d93p-32f,0x0p0f},
{538068,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{538116,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538164,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538212,0x9c477fp-24f,(-0xf3d1cbp-20f),0x90c0d7p-32f,0x0p0f},
{538260,0x812807p-24f,(-0xf119afp-20f),0x9cebbep-30f,0x0p0f},
{538308,0x812807p-24f,(-0xf119afp-20f),0x9cebbep-30f,0x0p0f},
{538356,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{538404,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538452,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538500,0x813c24p-24f,(-0xecec21p-20f),0xc626a0p-29f,0x0p0f},
{538548,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{538596,0x930e0bp-24f,(-0xe8a34ep-20f),0xab2344p-28f,0x0p0f},
{538644,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{538692,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538740,0xb667a4p-24f,(-0xefbd08p-20f),0xe54e99p-30f,0x0p0f},
{538788,0xfba094p-24f,(-0xe49965p-20f),0xf6626fp-28f,0x0p0f},
{538836,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{538884,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{538932,0xfba094p-24f,(-0xe49965p-20f),0xf6626fp-28f,0x0p0f},
{538980,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{539028,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{539076,0xdf255fp-24f,(-0xe45a86p-20f),0xfb2811p-28f,0x0p0f},
{539124,0xb51ad9p-24f,(-0xdd3664p-20f),0xc72d28p-27f,0x0p0f},
{539264,0xcc2506p-24f,(-0xd77469p-20f),0xd0e560p-27f,0x0p0f},
{539312,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{539360,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{539408,0xd8981bp-24f,(-0xdab41ap-20f),0xd0e560p-27f,0x0p0f},
{539456,0xc1e6abp-24f,(-0xd6546bp-20f),0xd0e560p-27f,0x0p0f},
{539504,0xcc2506p-24f,(-0xd77469p-20f),0xd0e560p-27f,0x0p0f},
{539552,0xcc2506p-24f,(-0xd77469p-20f),0xd0e560p-27f,0x0p0f},
{539600,0xc1e6abp-24f,(-0xd6546bp-20f),0xd0e560p-27f,0x0p0f},
{539648,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{539696,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{539744,0xcc2506p-24f,(-0xd77469p-20f),0xd0e560p-27f,0x0p0f},
{539792,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{539840,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{539888,0xf7121bp-24f,(-0xd973cbp-20f),0xd0e560p-27f,0x0p0f},
{539936,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{539984,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{540032,0xe68e2ep-24f,(-0xd93edfp-20f),0xd0e560p-27f,0x0p0f},
{540080,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{540128,0xf0de4bp-24f,(-0xdc73d6p-20f),0xcf724ap-27f,0x0p0f},
{540176,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{540224,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{540272,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{540320,0x8a5d41p-23f,(-0xdd3314p-20f),0xc75113p-27f,0x0p0f},
{540368,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{540416,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{540464,0xf0a233p-24f,(-0xe02858p-20f),0xa7e303p-27f,0x0p0f},
{540512,0xfba094p-24f,(-0xe49965p-20f),0xf6626fp-28f,0x0p0f},
{540560,0xfba094p-24f,(-0xe49965p-20f),0xf6626fp-28f,0x0p0f},
{540608,0x8f6734p-23f,(-0xe396d0p-20f),0x85127fp-27f,0x0p0f},
{540656,0x84118fp-23f,(-0xeb90dfp-20f),0x9a15e5p-29f,0x0p0f},
{540796,0xa3e9eap-25f,(-0xf318b2p-20f),0xa3e31ep-32f,0x0p0f},
{540844,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{540892,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{540940,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{540988,0x8b3c81p-25f,(-0xf46671p-20f),0x86315cp-33f,0x0p0f},
{541180,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{541228,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{541324,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{541372,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{541564,0x8f3237p-31f,(-0xf4dc86p-20f),0xb4be38p-36f,0x0p0f},
{541612,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{541660,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{541708,0x8f3237p-31f,(-0xf4dc86p-20f),0xb4be38p-36f,0x0p0f},
{541756,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{541804,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{541852,0x8f3237p-31f,(-0xf4dc86p-20f),0xb4be38p-36f,0x0p0f},
{541900,(-0x96be37p-25f),(-0xf1fe5cp-20f),0x90416bp-31f,0x0p0f},
{541948,(-0x96be37p-25f),(-0xf1fe5cp-20f),0x90416bp-31f,0x0p0f},
{541996,0x8f3237p-31f,(-0xf4dc86p-20f),0xb4be38p-36f,0x0p0f},
{542044,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{542092,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{542140,(-0x96be37p-25f),(-0xf1fe5cp-20f),0x90416bp-31f,0x0p0f},
{542188,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{542328,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{542376,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{542424,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{542472,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{542520,(-0xa3357ep-24f),(-0xe2cbf0p-20f),0xb3a2b9p-28f,0x0p0f},
{542568,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{542616,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{542664,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{542712,(-0x96be37p-25f),(-0xf1fe5cp-20f),0x90416bp-31f,0x0p0f},
{542760,(-0x96be37p-25f),(-0xf1fe5cp-20f),0x90416bp-31f,0x0p0f},
{542808,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{542856,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{542904,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{542952,(-0x9d1d8ap-26f),(-0xeba6f3p-20f),0x98479fp-29f,0x0p0f},
{543000,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{543048,0x90fc4fp-25f,(-0xeea62dp-20f),0xb9b1b2p-30f,0x0p0f},
{543096,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{543144,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{543192,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{543240,0xdaaac1p-27f,(-0xf3176ep-20f),0xa468d5p-32f,0x0p0f},
{543288,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{543336,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{543384,0x9f5f4dp-25f,(-0xf121d4p-20f),0xc5f0e5p-31f,0x0p0f},
{543432,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{543480,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{543528,0xe3e037p-26f,(-0xf50697p-20f),0xc2a85bp-38f,0x0p0f},
{543576,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{543624,0x88b588p-25f,(-0xf5167cp-20f),0xc06f46p-40f,0x0p0f},
{543672,0xace421p-25f,(-0xf335b2p-20f),0x980fd6p-32f,0x0p0f},
{543720,0xa3e9eap-25f,(-0xf318b2p-20f),0xa3e31ep-32f,0x0p0f},
{543860,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{543908,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{543956,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{544004,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{544052,(-0x9b6a3fp-23f),(-0xe7805ep-20f),0xf4478ap-29f,0x0p0f},
{544100,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{544148,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{544196,(-0x9b6a3fp-23f),(-0xe7805ep-20f),0xf4478ap-29f,0x0p0f},
{544244,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{544292,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{544340,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{544388,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{544436,(-0x9d2ec7p-24f),(-0xf11abfp-20f),0x9cb5d8p-30f,0x0p0f},
{544484,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{544532,(-0xd82ecap-24f),(-0xf0da3cp-20f),0xd82ca7p-31f,0x0p0f},
{544580,(-0xd82ecap-24f),(-0xf0da3cp-20f),0xd82ca7p-31f,0x0p0f},
{544628,(-0x8298f6p-23f),(-0xed6410p-20f),0xe9f216p-30f,0x0p0f},
{544676,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{544724,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{544772,(-0xd82ecap-24f),(-0xf0da3cp-20f),0xd82ca7p-31f,0x0p0f},
{544820,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{544868,(-0x86e8f2p-24f),(-0xf46a55p-20f),0xa659f1p-34f,0x0p0f},
{544916,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{544964,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{545012,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{545060,(-0xf46174p-25f),(-0xf3dd6dp-20f),0xb02724p-33f,0x0p0f},
{545108,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{545156,(-0x857bf9p-24f),(-0xeda9d2p-20f),0xdf47f9p-30f,0x0p0f},
{545204,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{545252,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{545392,(-0xd539b9p-24f),(-0xe5a732p-20f),0x901d79p-28f,0x0p0f},
{545440,(-0xbeedddp-24f),(-0xe9e3c6p-20f),0xbe1e13p-29f,0x0p0f},
{545488,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{545536,(-0xeea78ap-24f),(-0xecdec7p-20f),0xfea2d2p-30f,0x0p0f},
{545584,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{545632,(-0xd539b9p-24f),(-0xe5a732p-20f),0x901d79p-28f,0x0p0f},
{545680,(-0xd539b9p-24f),(-0xe5a732p-20f),0x901d79p-28f,0x0p0f},
{545728,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{545776,(-0xdc08c7p-24f),(-0xe1e1b0p-20f),0xbf624bp-28f,0x0p0f},
{545824,(-0xdc08c7p-24f),(-0xe1e1b0p-20f),0xbf624bp-28f,0x0p0f},
{545872,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{545920,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{545968,(-0xfc2f82p-24f),(-0xda902ep-20f),0x851eb8p-27f,0x0p0f},
{546016,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{546064,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{546112,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{546160,(-0x92bd97p-23f),(-0xe451adp-20f),0xa07ad1p-28f,0x0p0f},
{546208,(-0x9b6a3fp-23f),(-0xe7805ep-20f),0xf4478ap-29f,0x0p0f},
{546256,(-0x9b6a3fp-23f),(-0xe7805ep-20f),0xf4478ap-29f,0x0p0f},
{546304,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{546352,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{546400,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{546448,(-0xa2e7dep-23f),(-0xe20b4dp-20f),0xbd48d0p-28f,0x0p0f},
{546496,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{546544,(-0x95c9eep-23f),(-0xe1d12ep-20f),0xc037e3p-28f,0x0p0f},
{546592,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{546640,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{546688,(-0x8947a6p-23f),(-0xe9e646p-20f),0xbde710p-29f,0x0p0f},
{546736,(-0xef7ed3p-24f),(-0xe89a80p-20f),0xdae60fp-29f,0x0p0f},
{546784,(-0xc46897p-24f),(-0xf02e5dp-20f),0x82b236p-30f,0x0p0f},
{546924,0xcc09c3p-27f,(-0xe65661p-20f),0xd53acfp-28f,0x0p0f},
{546972,(-0xef37fbp-28f),(-0xdff9dap-20f),0xa9c7a7p-27f,0x0p0f},
{547020,(-0xa51761p-26f),(-0xe1d85ap-20f),0x968879p-27f,0x0p0f},
# 14 "/tmp/bt3-af-1213-gt/src/battle/character_ref_scene.inc" 2
};
static const struct {unsigned offset;float v;} refMouthUV[]={
# 1 "/tmp/bt3-af-1213-gt/src/battle/expresion-labios.inc" 1
{569604,0x98f944p-24f},
{569652,0x9beac5p-24f},
{569700,0x9a453fp-24f},
{569748,0x9a453fp-24f},
{569796,0x9beac5p-24f},
{569844,0x985961p-24f},
{571072,0x93bef1p-24f},
{571120,0x985961p-24f},
{571168,0x9548d2p-24f},
{571216,0x9548d2p-24f},
{571264,0x985961p-24f},
{571312,0x9a453fp-24f},
{571360,0x9a453fp-24f},
{571408,0x9548d2p-24f},
{571456,0x95aa31p-24f},
{571504,0x95aa31p-24f},
{571552,0x9a453fp-24f},
{571600,0x94f715p-24f},
{571648,0x94f715p-24f},
{571696,0x9a453fp-24f},
{571744,0x98f944p-24f},
{571792,0x98f944p-24f},
{571840,0x94f715p-24f},
{571888,0x93c525p-24f},
{572264,0x94154ep-24f},
{572312,0x93c525p-24f},
{572360,0x90de13p-24f},
{572408,0x90de13p-24f},
{572456,0x94154ep-24f},
{572504,0x91fe5fp-24f},
{573260,0x985961p-24f},
{573308,0x99c86bp-24f},
{573356,0x93bef1p-24f},
{573404,0x93bef1p-24f},
{573452,0x99c86bp-24f},
{573500,0x90c19fp-24f},
{573548,0x90c19fp-24f},
{573596,0x93bef1p-24f},
{573644,0x93f5a4p-24f},
{573692,0x93f5a4p-24f},
{573740,0x90c19fp-24f},
{573788,0x9314dap-24f},
{573836,0x9314dap-24f},
{573884,0x93f5a4p-24f},
{573932,0x9451cbp-24f},
{573980,0x9451cbp-24f},
{574028,0x9314dap-24f},
{574076,0x94154ep-24f},
{574124,0x94154ep-24f},
{574172,0x9314dap-24f},
{574220,0x91fe5fp-24f},
{574268,0x91fe5fp-24f},
{574316,0x9314dap-24f},
{574364,0x8e8436p-24f},
{574412,0x8e8436p-24f},
{574460,0x91fe5fp-24f},
{574508,0x90de13p-24f},
{574556,0x90de13p-24f},
{574604,0x8e8436p-24f},
{574652,0x895a52p-24f},
{574792,0x9f862ep-24f},
{574840,0x9878dap-24f},
{574888,0x94cad1p-24f},
{574936,0x94cad1p-24f},
{574984,0x9878dap-24f},
{575032,0x8f5f68p-24f},
{575080,0x8f5f68p-24f},
{575128,0x94cad1p-24f},
{575176,0x8c0cb8p-24f},
{575224,0x8c0cb8p-24f},
{575272,0x94cad1p-24f},
{575320,0x894c4cp-24f},
{575368,0x894c4cp-24f},
{575416,0x90c19fp-24f},
{575464,0x94cad1p-24f},
{575512,0x94cad1p-24f},
{575560,0x90c19fp-24f},
{575608,0x99c86bp-24f},
{575656,0x99c86bp-24f},
{575704,0x94cad1p-24f},
{575752,0xa78bf0p-24f},
{575800,0xa78bf0p-24f},
{575848,0x99c86bp-24f},
{575896,0xa64661p-24f},
{575944,0xa64661p-24f},
{575992,0x99c86bp-24f},
{576040,0x9beac5p-24f},
{576088,0x9beac5p-24f},
{576136,0x99c86bp-24f},
{576184,0x985961p-24f},
{576324,0x90de13p-24f},
{576372,0x93c525p-24f},
{576420,0x98f944p-24f},
{576468,0x98f944p-24f},
{576516,0x90de13p-24f},
{576564,0x94d3d6p-24f},
{576612,0x94d3d6p-24f},
{576660,0x98f944p-24f},
{576708,0xa60610p-24f},
{576756,0xa60610p-24f},
{576804,0x98f944p-24f},
{576852,0x9beac5p-24f},
{576900,0x9beac5p-24f},
{576948,0xa64661p-24f},
{576996,0xa60610p-24f},
{577044,0xa60610p-24f},
{577092,0xa90000p-24f},
{577140,0xa64661p-24f},
{577188,0xa64661p-24f},
{577236,0xa90000p-24f},
{577284,0xa78bf0p-24f},
{577332,0xa78bf0p-24f},
{577380,0xa90000p-24f},
{577428,0xa39460p-24f},
{577476,0xa39460p-24f},
{577524,0xa78bf0p-24f},
{577572,0x94cad1p-24f},
{577620,0x94cad1p-24f},
{577668,0xa39460p-24f},
{577716,0x9f862ep-24f},
{580960,0x895a52p-24f},
{581008,0x90de13p-24f},
{581056,0x8960eep-24f},
{581104,0x8960eep-24f},
{581152,0x90de13p-24f},
{581200,0x94d3d6p-24f},
{581248,0x94d3d6p-24f},
{581296,0x8c25f6p-24f},
{581344,0x8960eep-24f},
{581392,0x8960eep-24f},
{581440,0x8c25f6p-24f},
{581488,0x850000p-24f},
{581536,0x850000p-24f},
{581584,0x8c25f6p-24f},
{581632,0x850000p-24f},
{581680,0x850000p-24f},
{581728,0x850000p-24f},
{581776,0x850000p-24f},
{581824,0x850000p-24f},
{581872,0x850000p-24f},
{581920,0x850000p-24f},
{581968,0x850000p-24f},
{582016,0x850000p-24f},
{582064,0x850000p-24f},
{582112,0x850000p-24f},
{582160,0x850000p-24f},
{582208,0x850000p-24f},
{582256,0x850000p-24f},
{582304,0x850000p-24f},
{582352,0x850000p-24f},
{588136,0x9314dap-24f},
{588184,0x90c19fp-24f},
{588232,0x8f2e83p-24f},
{588280,0x8f2e83p-24f},
{588328,0x90c19fp-24f},
{588376,0x895383p-24f},
{588424,0x895383p-24f},
{588472,0x90c19fp-24f},
{588520,0x894c4cp-24f},
{588568,0x894c4cp-24f},
{588616,0x850000p-24f},
{588664,0x895383p-24f},
{588712,0x895383p-24f},
{588760,0x850000p-24f},
{588808,0x850000p-24f},
{588856,0x850000p-24f},
{588904,0x850000p-24f},
{588952,0x850000p-24f},
{589000,0x850000p-24f},
{589048,0x850000p-24f},
{589096,0x850000p-24f},
{589144,0x850000p-24f},
{589192,0x850000p-24f},
{589240,0x850000p-24f},
{589288,0x850000p-24f},
{589336,0x850000p-24f},
{589384,0x850000p-24f},
{589432,0x850000p-24f},
{589480,0x850000p-24f},
{589528,0x850000p-24f},
{589668,0x898267p-24f},
{589716,0x895383p-24f},
{589764,0x8f2e83p-24f},
{589812,0x8f2e83p-24f},
{589860,0x89f3c8p-24f},
{589908,0x898267p-24f},
{589956,0x898267p-24f},
{590004,0x89f3c8p-24f},
{590052,0x8514d4p-24f},
{590100,0x8514d4p-24f},
{590148,0x898267p-24f},
{590196,0x850000p-24f},
{590244,0x850000p-24f},
{590292,0x850000p-24f},
{590340,0x8514d4p-24f},
{590388,0x8514d4p-24f},
{590436,0x850000p-24f},
{590484,0x89f3c8p-24f},
{590532,0x89f3c8p-24f},
{590580,0x850000p-24f},
{590628,0x895a52p-24f},
{590676,0x895a52p-24f},
{590724,0x8e8436p-24f},
{590772,0x89f3c8p-24f},
{590820,0x89f3c8p-24f},
{590868,0x8e8436p-24f},
{590916,0x8f2e83p-24f},
{590964,0x8f2e83p-24f},
{591012,0x8e8436p-24f},
{591060,0x9314dap-24f},
{598992,0x8f2c81p-24f},
{599040,0x9f9bcep-24f},
{599088,0x8f2c81p-24f},
{599228,0x8f2c81p-24f},
{599276,0x9f9bcep-24f},
{599324,0x9f9bcep-24f},
{599464,0x8f2c81p-24f},
{599512,0x8f2c81p-24f},
{599560,0x9f9bcep-24f},
{599700,0x8f2c81p-24f},
{599748,0x9f9bcep-24f},
{599796,0x9f9bcep-24f},
{599936,0x8f2c81p-24f},
{599984,0x9f9bcep-24f},
{600032,0x8f2c81p-24f},
{600172,0x8f2c81p-24f},
{600220,0x9f9bcep-24f},
{600268,0x9f9bcep-24f},
{600408,0x8f2c81p-24f},
{600456,0x8f2c81p-24f},
{600504,0x9f9bcep-24f},
{600644,0x8f2c81p-24f},
{600692,0x9f9bcep-24f},
{600740,0x9f9bcep-24f},
# 17 "/tmp/bt3-af-1213-gt/src/battle/character_ref_scene.inc" 2
};
static void refExpression(float wind){
    float wanted=0;
    if(refKeys && refSpeech>0){
        int k=0;
        while(k+1<refKeyCount && refKeys[(k+1)*2]<=refLipFrame)k++;
        if(refKeys[2*k+1])wanted=0xa8f5c2p-24f+0x8a3d70p-25f*Mathf_Sin((refLipFrame-refKeys[2*k])*0xccccccp-25f);
        refLipFrame+=2;
    }
    refAperture+=(wanted-refAperture)*0xe66666p-25f;
    if(visitFiles[0].size!=1099872)return;
    u8 * __ptr32 __uptr buf=visitFiles[0].buf;
    int frame=refAperture<0xb851ebp-26f?0:(refAperture<0xa66666p-24f?1:2);
    for(unsigned m=0;m<sizeof(refMouthUV)/sizeof(refMouthUV[0]);m++){
        *(float* __ptr32 __uptr )(buf+258464 +refMouthUV[m].offset)=refMouthUV[m].v+frame*0xa00000p-26f;
    }
    for(unsigned i=0;i<sizeof(facialVerts)/sizeof(facialVerts[0]);i++){
        const struct RefDeform * __ptr32 __uptr p=facialVerts+i;
        float * __ptr32 __uptr v=(float* __ptr32 __uptr )(buf+258464 +p->offset);
        if(p->advance)v[2]=p->restZ-refAperture*p->advance;
        v[0]=p->x+wind*p->breeze;
        v[1]=p->y+wind*p->breeze*0xb33333p-25f+refAperture*p->lip;
    }
}
void Port_RefSpeaking(int page,int row,int notice){
    int line=page>=2?(page*128+row*8+notice):-1;
    if(line!=refLine){

        extern void Port_Dbg3(const char*,int,int,int,int);
        refSpeech=refLipFrame=refKeyCount=0;refKeys=0;refLine=line;
        if(visitObj>=0){
            int track=(notice?notice+4:row)%10;
            if(line>=0 && visitFiles[0].buf && visitFiles[0].size>252){
                u8 * __ptr32 __uptr data=(u8* __ptr32 __uptr )visitFiles[0].buf;
                unsigned offset=((unsigned* __ptr32 __uptr )data)[53+track];
                if(offset<(unsigned)visitFiles[0].size-20 && *(unsigned* __ptr32 __uptr )(data+offset)==0x5350494c){
                    u8 * __ptr32 __uptr lip=data+offset;

                    int keys=*(u16* __ptr32 __uptr )(lip+8);
                    if(keys>0 && keys<32 && offset+16+keys*4<=(unsigned)visitFiles[0].size)
                        {refKeys=(const u16* __ptr32 __uptr )(lip+16);refKeyCount=keys;refSpeech=refKeys[2*(keys-1)]/2+1;}
                }
                Port_Dbg3("Bulma dialogue track / duration / key count / line",track,refSpeech,refKeyCount,line);
            }
        }
    }
}
static void refJoint(u8 *body,int joint,float x,float y,float z){
    extern u8 *RefGetJoint(u8*,int) __asm__("BtlObj_GetNode");
    u8 * __ptr32 __uptr part=RefGetJoint(body,joint);
    if(!part)return;
    float * __ptr32 __uptr q=(float * __ptr32 __uptr )(part+0xA0);
    float sx=Mathf_Sin(x*0x800000p-24f),cx=Mathf_Sin(x*0x800000p-24f+0xc90fdap-23f);
    float sy=Mathf_Sin(y*0x800000p-24f),cy=Mathf_Sin(y*0x800000p-24f+0xc90fdap-23f);
    float sz=Mathf_Sin(z*0x800000p-24f),cz=Mathf_Sin(z*0x800000p-24f+0xc90fdap-23f);
    q[0]=sx*cy*cz-cx*sy*sz;q[1]=cx*sy*cz+sx*cy*sz;
    q[2]=cx*cy*sz-sx*sy*cz;q[3]=cx*cy*cz+sx*sy*sz;
}
static void refHostPose(void){
    extern void BtlObjPose_CalcMatrices(u8*);
    extern int Port_Setting(const char*,int);
    if(!refStreetActive||visitObj<0)return;
    u8 * __ptr32 __uptr body=BtlObj_Get(visitObj);
    extern int Port_RefWindStep(void);
    float phase=Port_RefWindStep()*0x8efa35p-33f;
    float wind=Port_Setting("mod_title_motion",1)?Mathf_Sin(2*phase-0xccccccp-27f)+0x8f5c28p-25f*Mathf_Sin(3*phase-0xa3d70ap-26f):0;


    refJoint(body,8,0,0xccccccp-29f,(-0xb851ebp-28f));refJoint(body,12,0,(-0x999999p-27f),0x8f5c28p-27f);
    refJoint(body,9,(-0x8f5c28p-28f),0,0xf5c28fp-28f);refJoint(body,13,0x999999p-26f,0,(-0xb851ebp-27f));
    refJoint(body,17,0,(-0x8f5c28p-27f),0x8f5c28p-28f);
    for(int arm=18;arm<=44;arm++)refJoint(body,arm,0,0,0);
    refJoint(body,46,0,0xccccccp-28f,(-0xd4fdf3p-29f));
    refJoint(body,47,0,0xa3d70ap-29f,0xa3d70ap-29f);
    extern int BtlObj_GetJawRot(u8*,Vec4*);
    Vec4 jaw={0,0,0,1};
    if(refSpeech>0 && BtlObj_GetJawRot(body,&jaw))refJoint(body,49,jaw.x*0xf33333p-24f,0,0);
    else refJoint(body,49,0,0,0);
    for(int id=79;id<=83;id++)refJoint(body,id,0xd4fdf3p-30f*wind,0x9374bcp-29f*wind,(id==83?0xb43958p-28f:0xfdf3b6p-29f)*wind);
    refExpression(wind);
    BtlObjPose_CalcMatrices(body);
    if(refSpeech>0)refSpeech--;
}

void Port_RefBegin(void) {
    extern unsigned Port_GameBigAlloc(int);
    const int stage = SimVisitStage(6, 0), file = 1142 + stage;
    const int size = File_GetSize(file);
    if (size <= 8) return;
    sStagePreviewBuffer = (void * __ptr32 __uptr )Port_GameBigAlloc(size);
    if (!sStagePreviewBuffer) return;
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    ChrView_Init();
    gChrView->stageOn = gChrView->visible = 1;
    OrbitCam_SetFloorClamp(0);
    OrbitCam_SetPadLocked(1);
    StgAmb_Init();
    refStreetActive=1;
    SimVisit(6, 0, 0);
    refLine=-1;refSpeech=0;refHeight=refAperture=0;refKeys=0;
    refScene = refStreetActive = 1;
}

void Port_RefDraw(void) {
    extern int BtlStage_ProbeGround(int, Vec4 *, void *);
    extern void BtlObjXf_Update(u8 *);
    extern f32 Port_WideFactor(void);
    if (!refScene) return;
    if (visitObj >= 0) {
        u8 * __ptr32 __uptr body = BtlObj_Get(visitObj);
        f32 * __ptr32 __uptr root = (f32 * __ptr32 __uptr )(body + 0x950);
        f32 * __ptr32 __uptr box = (f32 * __ptr32 __uptr )(body + 0xAF4);
        f32 height = box[4] - box[1];
        Vec4 probe = {0, -1000, 0, 1};
        struct { f32 x, y, z; u8 rest[0x24]; } hit = {0};
        BtlStage_ProbeGround(-1, &probe, &hit);
        root[0] = root[2] = 0;
        root[1] = hit.y > -999 && hit.y < 10000 ? hit.y : 0;
        *(f32 * __ptr32 __uptr )(body + 0x964) = 0xc28f5cp-25f;
        BtlObjXf_Update(body);
        if (!(height > 10 && height < 200)) height = 42;
        extern int Port_PageAspectMilli(void);

        if(refHeight==0 && box[4]-box[1]>10 && box[4]-box[1]<200)refHeight=height;
        float framing=refHeight>0?refHeight:height;
        float dist=framing*0xd70a3dp-24f;
        OrbitCam_SetAngles((-0x9374bcp-29f),0xc90fcfp-22f,0);
        OrbitCam_SetTarget(dist*0xa8f5c2p-25f,root[1]-framing*0xa66666p-24f,0);
        OrbitCam_SetDistRange(dist,dist);
        OrbitCam_SetDist(dist);
    }
    gChrView->stageOn=0;
    extern OrbitCam * __ptr32 __uptr gOrbitCam;
    extern int Port_PageAspectMilli(void);
    float savedAspect=gOrbitCam->view.aspect;
    float pageWide=Port_PageAspectMilli()*0xc49ba5p-34f;
    float savedCenter=gOrbitCam->view.centerX;
    gOrbitCam->view.centerX=savedCenter+0xfa0000p-17f*(0x800000p-23f-0x800000p-23f/pageWide);
    gOrbitCam->view.aspect=savedAspect*pageWide/Port_WideFactor();
    View_BuildProjection(&gOrbitCam->view);
    ChrView_Update();
    gOrbitCam->view.centerX=savedCenter;
    gOrbitCam->view.aspect=savedAspect;
}

void Port_RefEnd(void) {
    if (!refScene) return;
    SimVisitClear();
    visitFace = -1;
    Port_StagePreviewEnd();
    refScene = refStreetActive = 0;
}
# 1040 "/tmp/bt3-af-1213-gt/src/battle/view_a_d.c" 2

void Port_SimPaozEnd(void) {
    extern void BtlRes_Free(int);
    SimVisitClear();
    visitFace = -1;
    if (simActor >= 0) BtlObj_Destroy(simActor);
    if (simSlot >= 0) BtlRes_Free(simSlot);
    simActor = simSlot = -1;
    Port_StagePreviewEnd();
}
