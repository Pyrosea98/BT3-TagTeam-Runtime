# 1 "/src/src/battle/btl_obj.c"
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
# 1 "/src/src/battle/btl_obj.c" 2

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
# 3 "/src/src/battle/btl_obj.c" 2
# 27 "/src/src/battle/btl_obj.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 28 "/src/src/battle/btl_obj.c" 2
# 1 "include/battle/btl_obj.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_obj.h" 2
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
# 6 "include/battle/btl_obj.h" 2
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
# 7 "include/battle/btl_obj.h" 2
# 66 "include/battle/btl_obj.h"
typedef struct BtlObjFlagBits {
    u32 bit0 : 1;
    u32 visible : 1;
    u32 bit2 : 1;
    u32 fade : 1;
    u32 bits4 : 12;
    u32 colorStage : 1;
    u32 colorA : 1;
    u32 colorB : 1;
    u32 black : 1;
    u32 pass1 : 1;
    u32 pass2 : 1;
    u32 colorC : 1;
    u32 bit23 : 1;
    u32 bit24 : 1;
    u32 checkNear : 1;
    u32 bits26 : 6;
} __attribute__((aligned(8))) BtlObjFlagBits;


typedef struct BtlObjBound {
               s32 next;
               u16 unk04;
               u16 last;
               u16 enabled;
               u16 node;
               s32 unk0C;
               Vec4 unk10;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 center;
               Vec4 extent;
} BtlObjBound;


typedef struct BtlObjModel {
               u8 unk00[0xC];
               u32 flags;
               f32 fadeNear;
               f32 fadeFar;
               u8 unk18[0x10];
               s32 alphaRow;
               u8 alpha[16];
} BtlObjModel;



typedef struct BtlObjVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) BtlObjVec;


typedef struct BtlObjBox {
               f32 min[3];
               f32 max[3];
} BtlObjBox;


typedef struct BtlObjBox8 {
               f32 min[3];
               f32 max[3];
} __attribute__((aligned(8))) BtlObjBox8;


typedef struct BtlObjView {
               u32 flags;
               u8 unk04[0x1C];
               Vec4 color;
               u8 unk30[0x10];
               f32 fade;
               f32 dist;
               u8 unk48[8];
} BtlObjView;


typedef struct BtlObjPart {
               u8 unk00[8];
               s32 unk08;
               u8 active;
               u8 unk0D[3];
               Mtx44 mtx;
} BtlObjPart;


typedef struct BtlObjMdl {
               u8 unk00[0x28];
               BtlObjModel * __ptr32 __uptr model;
               BtlObjBound * __ptr32 __uptr bounds;
               u8 unk30[0x68];
               void * __ptr32 __uptr * __ptr32 __uptr anims;
} BtlObjMdl;


typedef struct BtlObjState {
               u32 flags;
               u32 viewFlags;
               u8 unk08[8];
               BtlObjView views[2];
               BtlObjView * __ptr32 __uptr view;
               BtlObjBox box;
               u8 unkCC[0x10];
               f32 unkDC;
               u8 alpha[16];
               u8 alphaAdd;
               u8 unkF1[3];
} BtlObjState;


typedef struct BtlObjBody {
               u8 unk00[0x70];
               BtlObjBox8 box;
               u8 unk88[0x1C];
               f32 scale;
} BtlObjBody;


typedef struct BtlObj {
                 s32 type;
                 s32 unk04;
                 s32 active;
                 s32 chara;
                 s32 id;
                 s32 unk14;
                 BtlObjMdl mdl;
                 u8 unkB4[0x98C];
                 BtlObjState state;
                 u8 unkB34[0x13C];
                 s32 noAnim;
                 u8 unkC74[0x2DC];
                 BtlObjBody body;
                 u8 unkFF8[0x668];
                 u8 * __ptr32 __uptr charaWork;
                 u8 unk1664[0xC];
} BtlObj;


typedef struct BtlResFile {
               void * __ptr32 __uptr buf;
               s32 size;
               s32 id;
               void * __ptr32 __uptr orig;
} BtlResFile;


typedef struct BtlResSlot {
               BtlResFile file[3];
               u32 flags;
               s32 number;
} BtlResSlot;
# 236 "include/battle/btl_obj.h"
typedef struct BtlResWork {
                BtlResSlot slots[24];
                BtlResSlot fixed[2];
                BtlResFile spare[3];
                BtlResFile * __ptr32 __uptr next;
                s32 pending;
                s32 prealloc;
} BtlResWork;


typedef struct BtlObjNode {
               ListNode link;
               s32 id;
               s32 unk0C;
               BtlObj obj;
} BtlObjNode;


typedef struct BtlObjTable {
                  BtlObjNode objs[32];
                  List freeObjs;
                  List usedObjs;
                  u8 unk10E18[0x28];





                  u8 charaWork[3][0x1A0C0];



                  s32 unk44FC0;
                  f32 unk44FC4;
                  u8 unk44FC8[0x38];
} BtlObjTable;


typedef struct BtlObjPoolE0 {
               SListNode link;
               u8 unk04[0x8C];
               Vec4 unk90;
               Vec4 unkA0;
               u8 unkB0[0x30];
} BtlObjPoolE0;

typedef struct BtlObjPoolE0Work {
                  BtlObjPoolE0 nodes[512];
                  SList free;
                  s32 pad;
} BtlObjPoolE0Work;

typedef struct BtlObjPool70 {
               SListNode link;
               u8 unk04[0x6C];
} BtlObjPool70;

typedef struct BtlObjPool70Work {
                BtlObjPool70 nodes[4];
                SList free;
                s32 pad;
} BtlObjPool70Work;


typedef struct BtlObjPool3Work {
                 u8 nodes[0xA140];
                 SList free;
                 s32 pad;
} BtlObjPool3Work;


typedef struct BtlObjLight {
               Vec4 dir;
               Vec4 half;
               Vec4 color;
               void * __ptr32 __uptr res;
               u8 unk34[0xC];
} BtlObjLight;


typedef struct BtlObjDrawList {
               BtlObj * __ptr32 __uptr objs[32];
               s32 count;
} BtlObjDrawList;


typedef struct BtlObjVis {
               u32 flags;
               u32 allocBits;

               s32 viewCount;
               void * __ptr32 __uptr views[2];
               BtlObjDrawList lists[2];
} BtlObjVis;


typedef struct BtlObjWork {
                  BtlObjTable table;
                  BtlObjPoolE0Work poolE0;
                  BtlObjPool70Work pool70;
                  BtlObjPool3Work pool3;
                  BtlObjLight light;
                  BtlObjVis vis;
                  BtlResWork res;
                  u8 pad[8];
} BtlObjWork;

extern BtlObjWork * __ptr32 __uptr gBtlObjWork;
extern BtlObj * __ptr32 __uptr gBtlObjTbl[32];

void BtlObj_InitNop(void);
void BtlObj_TermNop(void);
void BtlObj_RebuildTable(void);

BtlObjVis *BtlObjVis_Get(void);
void BtlObjVis_Clear(void);
s32 BtlObjVis_AllocBit(s32 bit);
void BtlObjVis_FreeBit(s32 bit);
s32 BtlObjVis_AllocFreeBit(void);
s32 BtlObjVis_GetViewCount(void);
s32 BtlObjVis_TestFlags(u32 mask);
BtlObjDrawList *BtlObjVis_GetList(s32 view);
void *BtlObjVis_GetView(s32 view);

BtlObjLight *BtlObjLight_Get(void);
void BtlObjLight_Init(void);
void BtlObjLight_SetDir(Vec4 *dir);
void BtlObjLight_GetDir(Vec4 *out);
void BtlObjLight_GetHalf(Vec4 *out);
void BtlObjLight_SetColor(Vec4 *color);
void BtlObjLight_GetColor(Vec4 *out);
void BtlObjLight_FindRes0(void);
void BtlObjLight_FindRes1(s32 key);

BtlObjPoolE0Work *BtlObjPoolE0_Get(void);
void BtlObjPoolE0_Init(void);
BtlObjPoolE0 *BtlObjPoolE0_Alloc(void);
s32 BtlObjPoolE0_FreeList(SList *list);
s32 BtlObjPoolE0_GetFreeCount(void);

BtlObjPool70Work *BtlObjPool70_Get(void);
void BtlObjPool70_Init(void);
BtlObjPool70 *BtlObjPool70_Alloc(void);
s32 BtlObjPool70_Free(BtlObjPool70 *node);
s32 BtlObjPool70_GetFreeCount(void);

BtlObjPool3Work *BtlObjPool3_Get(void);
SListNode *BtlObjPool3_Alloc(void);
s32 BtlObjPool3_Free(SListNode *node);
s32 BtlObjPool3_GetFreeCount(void);

BtlObjTable *BtlObj_GetTable(void);
List *BtlObj_GetUsedList(void);
void BtlObj_InitTable(void);
f32 BtlObj_GetUnk44FC4(void);
void BtlObj_SetUnk44FC4(f32 value);
s32 BtlObj_GetCount(void);
s32 BtlObj_AllocId(void);
s32 BtlObj_FreeId(s32 id);
BtlObj *BtlObj_Get(s32 id);
u8 *BtlObj_GetCharaWork(u32 id);
void BtlObj_Setup(BtlObj *obj, s32 type, BtlResSlot *res, s32 id, s32 active);
s32 BtlObj_Create(s32 type, BtlResSlot *res, s32 active);
s32 BtlObj_Destroy(s32 id);
s32 BtlObj_CreateChara(s32 slot);
void BtlObj_Rebind(s32 id, s32 slot);
BtlResWork *BtlRes_GetWork(void);
s32 BtlObj_RequestCharaModel(s32 side, s32 chara, s32 costume, s32 variant);
BtlObjWork *BtlObj_GetWork(void);
s32 BtlObj_IsInit(void);
void BtlRes_CommitReloadEx(void);
void BtlObj_Init(s32 prealloc);
void BtlObj_Term(void);

void BtlObj_UpdateBounds(BtlObj *obj, BtlObjState *state);
void BtlObj_CalcViewDist(BtlObjState *state, BtlObjView *view);
void BtlObjView_SetFade(BtlObjView *view, f32 nearDist, f32 farDist);
void BtlObj_UpdateAlpha(BtlObj *obj);
void BtlObj_CalcViewColor(BtlObj *obj, BtlObjView *view);
s32 BtlObj_IsOffscreen(BtlObj *obj);
void BtlObj_UpdateView(BtlObj *obj);
void BtlObj_BuildDrawList(BtlObjDrawList *list, s32 view);
void BtlObj_UpdateAll(void);
void BtlObj_UpdateVisibility(s32 view);
void BtlObj_FinishVisibility(s32 split);
void BtlObj_FillAlphaRow(u8 *table, BtlObj *obj);
void BtlObj_InitDraw(void);
void BtlObj_TermDraw(void);
void BtlObj_BeginDraw(void);
void BtlObj_UploadAlphaTable(void);

BtlResSlot *BtlRes_AllocFixed(void);
BtlResSlot *BtlRes_AllocSlot(void);
BtlResSlot *BtlRes_FindSlot(s32 number);
void BtlRes_CopyFile(BtlResFile *dst, BtlResFile *src);
void BtlRes_SwapFile(BtlResFile *a, BtlResFile *b);
void BtlRes_SetFileId(BtlResFile *file, s32 id);
void BtlRes_SetIds(BtlResSlot *slot, s32 model, s32 anim0, s32 anim1);
s32 BtlRes_FreeFile(BtlResFile *file);
void BtlRes_LoadFile(BtlResFile *file, s32 fromHeap);
void BtlRes_CommitReload(void);
void BtlRes_Init(s32 prealloc);
void BtlRes_Term(void);
s32 BtlRes_Request(s32 fixed, s32 model, s32 anim0, s32 anim1);
void BtlRes_Free(s32 number);
BtlResSlot *BtlRes_GetSlot(s32 number);
void BtlRes_Reload(s32 number, s32 model, s32 anim0, s32 anim1);
void BtlRes_CommitReload2(void);
void BtlRes_LoadSingle(s32 fromHeap, BtlResSlot *slot, s32 model);
void BtlRes_FreeSingle(BtlResSlot *slot);
# 29 "/src/src/battle/btl_obj.c" 2


static BtlObj * __ptr32 __uptr sPortObjTbl[32];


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
# 35 "/src/src/battle/btl_obj.c" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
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
# 36 "/src/src/battle/btl_obj.c" 2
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
# 37 "/src/src/battle/btl_obj.c" 2
# 1 "include/sys/dma.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/dma.h" 2



typedef struct { u64 lo, hi; } __attribute__((aligned(16))) s128;
typedef struct { u64 lo, hi; } __attribute__((aligned(16))) u128;
# 74 "include/sys/dma.h"
extern volatile u32 *Port_DmaChcr(s32 channel);
# 105 "include/sys/dma.h"
typedef union GsQword {
    u128 q;
    u64 d[2];
    u32 w[4];
} GsQword;


typedef struct SifDmaData {
               void * __ptr32 __uptr data;
               void * __ptr32 __uptr addr;
               s32 size;
               s32 mode;
} SifDmaData;

void Dma_InitBuffers(void);
void Dma_AddData(void *src, s32 size);
void Dma_AddRef(void *addr, s32 size);
void Dma_AddNext(void *addr, u32 *retTag);
void Dma_Flush(void);
void *Dma_Alloc(s32 size);
u64 *Dma_BeginDirect(void);
void Dma_EndDirect(u64 *end);
void Dma_ResetBuffers(void);
s32 Dma_GetBufSize(void);
s32 Dma_GetUsedSize(void);
s32 Dma_GetFreeSize(void);
void Dma_LendBufferTails(u32 *tail0, u32 *tail1, s32 *size);
void Dma_ReclaimBufferTails(void);
void Dma_InitController(void);
void Dma_WaitCond(void);
void Dma_WaitVu1(void);
void Dma_SendVif1(u32 chain);
void Dma_SendVif1Sync(u32 chain);
void Dma_SendVif1Spr(u32 chain);
void Dma_SendVif1SprSync(u32 chain);
void Dma_SendGifChain(u32 chain);
void Dma_SendGifChainSync(u32 chain);
void Dma_SendGifNoWait(u32 addr, u32 qwc);
void Dma_SendGif(u32 addr, u32 qwc);
void Dma_WaitGif(void);
void Dma_SendToIop(void *iopAddr, void *data, s32 size);
void Dma_AddTexFlush(void);
void Dma_AddFrame(s32 fbp, s32 fbw, s32 fbmsk);
void Dma_AddClamp(s32 wms, s32 wmt, s32 minu, s32 maxu, s32 minv, s32 maxv);
void Dma_AddScissor(s32 x0, s32 x1, s32 y0, s32 y1);
void Dma_AddTex0(u64 tex0);
void Dma_AddTex1(u64 tex1);
void Dma_AddColClamp(u64 clamp);
void Dma_AddAlpha(u64 alpha);
void Dma_AddXyOffset(s32 x, s32 y);
void Dma_AddZbuf(s32 zbp, s32 zmsk);
void Dma_AddFba(s32 fba);
s32 Dma_Stub101870(void);
void Dma_AddFillRect(s32 x, s32 y, s32 w, s32 h, u32 rgba);
void Dma_PutTexStrips(GsQword * __ptr32 __uptr *pp, s32 x0, s32 y0, s32 x1, s32 y1, s32 xFrac, s32 yFrac, s32 u0, s32 v0, s32 u1, s32 v1,
                      s32 uFrac, s32 vFrac, u32 rgba, s32 blend);
# 38 "/src/src/battle/btl_obj.c" 2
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
# 39 "/src/src/battle/btl_obj.c" 2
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
# 40 "/src/src/battle/btl_obj.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern s32 BtlStage_IsReady(void);



extern void TexFile_UploadOne(void *file, s32 index, s32 tbp, s32 cbp);

extern void BtlObjMdl_Destroy(BtlObj *obj);
extern void BtlObjMdl_Create(s32 type, BtlObj *obj, BtlResSlot *res);
extern void ObjShadow_Update(BtlObj *obj);
extern void ObjShadow_InitPool(void);
extern void ObjShadow_TermPool(void);


extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vu0Screen_StoreMtx(Mtx44 *dst);
extern void Mtx_ProjectInt(s32 *out, Mtx44 *m, Vec4 *v);

extern void StgAabb_SetEmpty(BtlObjBox *box);
extern void ColBox_SetCenterHalf(BtlObjBox *box, Vec4 *center, Vec4 *extent);
extern void ColBox_AddPoint(BtlObjBox *box, Vec4 *point);
extern void ColBox_GetCenter(BtlObjBox *box, Vec4 *center);
extern void ColBox_GetHalf(BtlObjBox *box, Vec4 *extent);
extern s32 ColBox_ContainsPoint(BtlObjBox *box, Vec4 *point);

extern void BtlStage_GetLightVecB(Vec4 *dir);
extern u8 *BtlStage_GetLightColors(void);
extern void BtlStage_GetAmbient(s32 *rgb);

extern void BtlObjAnim_SamplePose(BtlObj *obj);
extern void BtlObjAnim_UpdateEvents(BtlObj *obj);
extern void BtlObjAnim_Step(BtlObj *obj);
extern void BtlObjPose_CalcMatrices(BtlObj *obj);
extern void BtlObjFlash_Reset(BtlObj *obj);
extern void BtlObjFlash_Step(BtlObj *obj);
extern void BtlObjFade_Step(BtlObj *obj);
extern void BtlObjFade_Get(BtlObj *obj, Vec4 *out);
extern void BtlObj_UpdateFace(BtlObj *obj);
extern BtlObjPart *BtlObj_GetNode(BtlObj *obj, s32 node);
extern s32 BtlObj_IsNodeShown(BtlObj *obj, s32 arg);
extern void BtlObj_SaveNodePositions(BtlObj *obj, s32 arg);
extern void BtlObj_InitChains(BtlObj *obj);
extern void BtlObj_UpdateChains(BtlObj *obj);

extern void ObjOutline_Init(void);
extern void ObjOutline_Term(void);
extern void ObjOutline_Draw(void);
extern void ObjGlow_Init(void);
extern void ObjGlow_Term(void);
extern void ObjGlow_SetAlphaTable(u8 *table);
extern void ObjGlow_Draw(void);
extern void GfxPost_CopyAlphaToDepth(void);
extern void GfxAlphaKey_Init(void);
extern void GfxAlphaKey_Term(void);
extern void GfxAlphaKey_Draw(void);

extern f32 gBtlObjFarDist[];






extern BtlObjDrawList *BtlObjVis_GetListExt(s32 view) __asm__("BtlObjVis_GetList");






void BtlObj_InitNop(void) {
}


void BtlObj_TermNop(void) {
}


void BtlObj_RebuildTable(void) {
    BtlObjNode * __ptr32 __uptr node;

    if (gBtlObjWork != 0) {
        memset(sPortObjTbl, 0, sizeof(sPortObjTbl));
        for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
             node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
            sPortObjTbl[node->id] = &node->obj;
        }
    }
}


BtlObjVis *BtlObjVis_Get(void) {
    return &gBtlObjWork->vis;
}


void BtlObjVis_Clear(void) {
    ({ __auto_type __r2l1 = (sizeof(BtlObjVis)); __auto_type __r2l2 = (BtlObjVis_Get()); memset(__r2l2, 0, __r2l1); });
}


s32 BtlObjVis_AllocBit(s32 bit) {
    BtlObjVis * __ptr32 __uptr vis = BtlObjVis_Get();
    u32 mask = 1 << bit;

    if (!(vis->allocBits & mask)) {
        vis->allocBits |= mask;
        return 1;
    }
    return 0;
}


void BtlObjVis_FreeBit(s32 bit) {
    BtlObjVis * __ptr32 __uptr vis = BtlObjVis_Get();

    vis->allocBits &= ~(1 << bit);
}


s32 BtlObjVis_AllocFreeBit(void) {
    s32 i;

    for (i = 0; i < 15; i++) {
        if (BtlObjVis_AllocBit(i)) {
            return i;
        }
    }
    return 0;
}


s32 BtlObjVis_GetViewCount(void) {
    return gBtlObjWork->vis.viewCount;
}


s32 BtlObjVis_TestFlags(u32 mask) {
    return (gBtlObjWork->vis.flags & mask) != 0;
}


BtlObjDrawList *BtlObjVis_GetList(s32 view) {
    return &gBtlObjWork->vis.lists[view];
}


void *BtlObjVis_GetView(s32 view) {
    return gBtlObjWork->vis.views[view];
}


BtlObjLight *BtlObjLight_Get(void) {
    return &gBtlObjWork->light;
}


void BtlObjLight_Init(void) {
    Vec4 dir;
    Vec4 color;
    BtlObjLight * __ptr32 __uptr light = BtlObjLight_Get();
    CommonRes * __ptr32 __uptr res = gCommonRes;

    memset(light, 0, sizeof(BtlObjLight));
    light->res = (u8 * __ptr32 __uptr )res->data[0] + ((((u32 * __ptr32 __uptr )res->data[0])[1] >> 2) << 2);
    Res_RelocateOffsets(&light->res, light->res, light->res);
    Vec4_Set(&dir, 0xae147ap-25f, (-0xc49ba5p-31f), 0xf0e560p-24f, 0x800000p-23f);
    BtlObjLight_SetDir(&dir);
    Vec4_Set(&color, 0xa00000p-20f, 0xa00000p-20f, 0xa00000p-20f, 0x800000p-18f);
    BtlObjLight_SetColor(&color);
}


void BtlObjLight_SetDir(Vec4 *dir) {
    BtlObjLight * __ptr32 __uptr light = BtlObjLight_Get();
    BtlObjVec eye = { 0x0p0f, (-0xccccccp-23f), 0x0p0f, 0x800000p-23f };

    Vec4_Copy(&light->dir, dir);
    Vec3_Normalize(&light->dir, &light->dir);
    Vec4_Copy(&light->half, &light->dir);
    Vec4_Add(&light->half, &light->half, (Vec4 * __ptr32 __uptr )&eye);
    Vec3_Scale(&light->half, &light->half, 0x800000p-24f);
    Vec3_Normalize(&light->half, &light->half);
}


void BtlObjLight_GetDir(Vec4 *out) {
    ({ __auto_type __r2l3 = (&BtlObjLight_Get()->dir); __auto_type __r2l4 = (out); Vec4_Copy(__r2l4, __r2l3); });
}


void BtlObjLight_GetHalf(Vec4 *out) {
    ({ __auto_type __r2l5 = (&BtlObjLight_Get()->half); __auto_type __r2l6 = (out); Vec4_Copy(__r2l6, __r2l5); });
}


void BtlObjLight_SetColor(Vec4 *color) {
    ({ __auto_type __r2l7 = (color); __auto_type __r2l8 = (&BtlObjLight_Get()->color); Vec4_Copy(__r2l8, __r2l7); });
}


void BtlObjLight_GetColor(Vec4 *out) {
    ({ __auto_type __r2l9 = (&BtlObjLight_Get()->color); __auto_type __r2l10 = (out); Vec4_Copy(__r2l10, __r2l9); });
}



void BtlObjLight_FindRes0(void) {
    ({ __auto_type __r2l11 = (BtlObjLight_Get()->res); TexFile_UploadOne(__r2l11, 0, 0x3D40, -1); });
}


void BtlObjLight_FindRes1(s32 key) {
    ({ __auto_type __r2l12 = (key); __auto_type __r2l13 = (BtlObjLight_Get()->res); TexFile_UploadOne(__r2l13, 1, __r2l12, -1); });
}
# 276 "/src/src/battle/btl_obj.c"
extern unsigned Port_GameBigAlloc(int size);
extern int Port_GameBigFree(unsigned addr);

static void * __ptr32 __uptr sPortObjExtra[64];
static s32 sPortObjExtras;
void *Port_ObjExtraAlloc(s32 size) {
    void * __ptr32 __uptr mem;

    if (sPortObjExtras >= 64) {
        return 0;
    }
    mem = (void * __ptr32 __uptr )Port_GameBigAlloc(size);
    if (mem == 0) {
        mem = Heap_Alloc(size, 0x40, 0, 2);
    }
    if (mem != 0) {
        memset(mem, 0, size);
        sPortObjExtra[sPortObjExtras++] = mem;
    }
    return mem;
}
static u8 * __ptr32 __uptr sPortCharaWork[32];


static void Port_ObjExtraFreeAll(s32 heap) {
    s32 i;

    for (i = 0; i < sPortObjExtras; i++) {
        if (!Port_GameBigFree((unsigned)sPortObjExtra[i]) && heap) {
            Heap_Free(sPortObjExtra[i]);
        }
        sPortObjExtra[i] = 0;
    }
    sPortObjExtras = 0;
    memset(sPortCharaWork, 0, sizeof(sPortCharaWork));
}



BtlObjPoolE0Work *BtlObjPoolE0_Get(void) {
    return &gBtlObjWork->poolE0;
}


void BtlObjPoolE0_Init(void) {
    BtlObjPoolE0Work * __ptr32 __uptr pool = BtlObjPoolE0_Get();
    BtlObjPoolE0 * __ptr32 __uptr node;
    s32 i;

    memset(pool, 0, sizeof(BtlObjPoolE0Work));
    node = pool->nodes;
    for (i = 0; i < 512; i++) {
        SList_PushFront(&pool->free, &node->link);
        node++;
    }
}


BtlObjPoolE0 *BtlObjPoolE0_Alloc(void) {
    BtlObjPoolE0 * __ptr32 __uptr node = (BtlObjPoolE0 * __ptr32 __uptr )SList_PopFront(&BtlObjPoolE0_Get()->free);


    if (node == 0) {
        BtlObjPoolE0 * __ptr32 __uptr more = Port_ObjExtraAlloc(128 * sizeof(BtlObjPoolE0));
        s32 i;

        for (i = 0; more != 0 && i < 128; i++) {
            ({ __auto_type __r2l14 = (&more[i].link); __auto_type __r2l15 = (&BtlObjPoolE0_Get()->free); SList_PushFront(__r2l15, __r2l14); });
        }
        node = (BtlObjPoolE0 * __ptr32 __uptr )SList_PopFront(&BtlObjPoolE0_Get()->free);
    }

    if (node == 0) {
        return 0;
    }
    memset(node, 0, sizeof(BtlObjPoolE0));
    Vec4_Set(&node->unk90, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&node->unkA0, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    return node;
}


s32 BtlObjPoolE0_FreeList(SList *list) {
    ({ __auto_type __r2l16 = (list); __auto_type __r2l17 = (&BtlObjPoolE0_Get()->free); SList_AppendList(__r2l17, __r2l16); });
    return 1;
}


s32 BtlObjPoolE0_GetFreeCount(void) {
    return SList_GetCount(&BtlObjPoolE0_Get()->free);
}


BtlObjPool70Work *BtlObjPool70_Get(void) {
    return &gBtlObjWork->pool70;
}


void BtlObjPool70_Init(void) {
    BtlObjPool70Work * __ptr32 __uptr pool = BtlObjPool70_Get();
    s32 i;

    memset(pool, 0, sizeof(BtlObjPool70Work));
    for (i = 0; i < 4; i++) {
        SList_PushFront(&pool->free, &pool->nodes[i].link);
    }
}


BtlObjPool70 *BtlObjPool70_Alloc(void) {
    SListNode * __ptr32 __uptr link = SList_PopFront(&BtlObjPool70_Get()->free);
    BtlObjPool70 * __ptr32 __uptr node = (BtlObjPool70 * __ptr32 __uptr )link;


    if (node == 0) {
        BtlObjPool70 * __ptr32 __uptr more = Port_ObjExtraAlloc(32 * sizeof(BtlObjPool70));
        s32 i;

        for (i = 0; more != 0 && i < 32; i++) {
            ({ __auto_type __r2l18 = (&more[i].link); __auto_type __r2l19 = (&BtlObjPool70_Get()->free); SList_PushFront(__r2l19, __r2l18); });
        }
        node = (BtlObjPool70 * __ptr32 __uptr )SList_PopFront(&BtlObjPool70_Get()->free);
    }

    return node;
}


s32 BtlObjPool70_Free(BtlObjPool70 *node) {
    ({ __auto_type __r2l20 = (&node->link); __auto_type __r2l21 = (&BtlObjPool70_Get()->free); SList_PushBack(__r2l21, __r2l20); });
    return 1;
}


s32 BtlObjPool70_GetFreeCount(void) {
    return SList_GetCount(&BtlObjPool70_Get()->free);
}


BtlObjPool3Work *BtlObjPool3_Get(void) {
    return &gBtlObjWork->pool3;
}


SListNode *BtlObjPool3_Alloc(void) {
    SListNode * __ptr32 __uptr link = SList_PopFront(&BtlObjPool3_Get()->free);
    SListNode * __ptr32 __uptr node = link;

    return node;
}


s32 BtlObjPool3_Free(SListNode *node) {
    ({ __auto_type __r2l22 = (node); __auto_type __r2l23 = (&BtlObjPool3_Get()->free); SList_PushBack(__r2l23, __r2l22); });
    return 1;
}


s32 BtlObjPool3_GetFreeCount(void) {
    return SList_GetCount(&BtlObjPool3_Get()->free);
}


BtlObjTable *BtlObj_GetTable(void) {
    return &gBtlObjWork->table;
}


List *BtlObj_GetUsedList(void) {
    return &BtlObj_GetTable()->usedObjs;
}


void BtlObj_InitTable(void) {


    BtlObjTable * __ptr32 __uptr tbl = BtlObj_GetTable();
    BtlObjNode * __ptr32 __uptr node;
    s32 i;

    memset(tbl, 0, sizeof(BtlObjTable));
    tbl->unk44FC4 = 0x800000p-22f;
    List_Init(&tbl->freeObjs);
    List_Init(&tbl->usedObjs);
    node = tbl->objs;
    for (i = 0; i < 32; i++) {
        node->id = i;
        List_PushBack(&tbl->freeObjs, &node->link);
        node++;
    }
}


f32 BtlObj_GetUnk44FC4(void) {
    return BtlObj_GetTable()->unk44FC4;
}


void BtlObj_SetUnk44FC4(f32 value) {
    BtlObj_GetTable()->unk44FC4 = value;
}


s32 BtlObj_GetCount(void) {
    return List_GetCount(BtlObj_GetUsedList());
}


s32 BtlObj_AllocId(void) {
    BtlObjTable * __ptr32 __uptr tbl = BtlObj_GetTable();
    BtlObjNode * __ptr32 __uptr node = (BtlObjNode * __ptr32 __uptr )List_PopFront(&tbl->freeObjs);


    if (node != 0) {
        List_PushBack(&tbl->usedObjs, &node->link);
        BtlObj_RebuildTable();
        return node->id;
    }
    return -1;
}


s32 BtlObj_FreeId(s32 id) {
    BtlObjTable * __ptr32 __uptr tbl = BtlObj_GetTable();
    BtlObjNode * __ptr32 __uptr node;

    for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
         node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
        if (node->id == id) {
            ({ __auto_type __r2l24 = (List_Remove(&tbl->usedObjs, &node->link)); __auto_type __r2l25 = (&tbl->freeObjs); List_PushBack(__r2l25, __r2l24); });
            return 1;
        }
    }
    return 0;
}


BtlObj *BtlObj_Get(s32 id) {
    return sPortObjTbl[id];
}







extern int Port_FightExtras(void);
static u8 *Port_CharaWork(u32 id) {
    if (id >= 32 || id >= (u32)(2 + Port_FightExtras())) {
        return 0;
    }
    if (sPortCharaWork[id] == 0) {
        sPortCharaWork[id] = Port_ObjExtraAlloc(0x1A0C0);
    }
    return sPortCharaWork[id];
}

u8 *BtlObj_GetCharaWork(u32 id) {
    BtlObjTable * __ptr32 __uptr tbl = BtlObj_GetTable();

    if (id < 3) {
        return tbl->charaWork[id];
    }

    return Port_CharaWork(id);



}


void BtlObj_Setup(BtlObj *obj, s32 type, BtlResSlot *res, s32 id, s32 active) {
    BtlObjMdl_Destroy(obj);
    BtlObjMdl_Create(type, obj, res);


    {extern void Port_BattleScaleObjectChanged(void*);Port_BattleScaleObjectChanged(obj);}

    obj->active = active;
    obj->id = id;
    obj->chara = (res->file[0].id - 0x590) / 10;

    {s32 actual=Port_Beta8CharacterForModel(res->file[0].id);if(actual>=0)obj->chara=actual;}
    {extern void Port_Beta8Ssj4Load(int,int,void*);Port_Beta8Ssj4Load(id,obj->chara,*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x91c));}

    BtlObj_InitChains(obj);
}


s32 BtlObj_Create(s32 type, BtlResSlot *res, s32 active) {
    s32 id = BtlObj_AllocId();
    BtlObj * __ptr32 __uptr obj;

    if (id < 0) {
        return -1;
    }
    obj = BtlObj_Get(id);
    BtlObj_Setup(obj, type, res, id, active);
    if (type == 0) {
        obj->charaWork = BtlObj_GetCharaWork(id);
        BtlObjFlash_Reset(obj);
    }
    return id;
}


s32 BtlObj_Destroy(s32 id) {
    BtlObj * __ptr32 __uptr obj = BtlObj_Get(id);


    if (obj == 0) {
        return 0;
    }
    if (!BtlObj_FreeId(id)) {
        return 0;
    }
    BtlObjMdl_Destroy(obj);
    return 1;
}


s32 BtlObj_CreateChara(s32 slot) {
    return ({ __auto_type __r2l26 = (BtlRes_GetSlot(slot)); BtlObj_Create(0, __r2l26, 1); });
}


void BtlObj_Rebind(s32 id, s32 slot) {
    BtlResSlot * __ptr32 __uptr res = BtlRes_GetSlot(slot);
    BtlObj * __ptr32 __uptr obj = BtlObj_Get(id);

    BtlObj_Setup(obj, 0, res, id, 1);
    obj->charaWork = BtlObj_GetCharaWork(id);
    BtlObjFlash_Reset(obj);
}


BtlResWork *BtlRes_GetWork(void) {
    return &gBtlObjWork->res;
}


s32 BtlObj_RequestCharaModel(s32 side, s32 chara, s32 costume, s32 variant) {
    s32 model;

    if (variant != 0) {
        model = chara * 10 + costume + 0x594;
    } else {
        model = chara * 10 + costume + 0x590;
    }

    return ({ __auto_type __r2l27 = (Port_Beta8ResolveFile(chara,costume,variant!=0,2,chara*10+0x599)); __auto_type __r2l28 = (Port_Beta8ResolveFile(chara,costume,variant!=0,1,chara*10+0x598)); __auto_type __r2l29 = (Port_Beta8ResolveFile(chara,costume,variant!=0,0,model)); BtlRes_Request(1, __r2l29, __r2l28, __r2l27); });



}


BtlObjWork *BtlObj_GetWork(void) {
    return gBtlObjWork;
}


s32 BtlObj_IsInit(void) {
    return gBtlObjWork != 0;
}


void BtlRes_CommitReloadEx(void) {
    BtlRes_CommitReload();
}


void BtlObj_Init(s32 prealloc) {

 {extern void Port_StoryDetachedReset(void);Port_StoryDetachedReset();}




    Port_ObjExtraFreeAll(0);

    gBtlObjWork = Heap_Alloc(sizeof(BtlObjWork), 0x20, 0, 2);
    memset(gBtlObjWork, 0, sizeof(BtlObjWork));
    BtlRes_Init(prealloc);
    BtlObj_InitTable();
    BtlObjPoolE0_Init();
    BtlObjPool70_Init();
    ObjShadow_InitPool();
    BtlObj_InitNop();
    BtlObjLight_Init();
    BtlObjVis_Clear();
    BtlObj_InitDraw();
}


void BtlObj_Term(void) {
    BtlObj_TermDraw();
    BtlObj_TermNop();
    BtlRes_Term();
    ObjShadow_TermPool();

    Port_ObjExtraFreeAll(1);

    Heap_Free(gBtlObjWork);
    gBtlObjWork = 0;
}


void BtlObj_UpdateBounds(BtlObj *obj, BtlObjState *state) {
    Vec4 rel;
    Vec4 center;
    Mtx44 mtx;
    Vec4 unk60;
    Vec4 ext;
    Vec4 unk80[7];
    Vec4 corner[8];
    Vec4 out[8];
    BtlObjBound * __ptr32 __uptr bound = obj->mdl.bounds;
    BtlObjPart * __ptr32 __uptr part;

    StgAabb_SetEmpty(&state->box);
    while (1) {
        if (bound->enabled != 0) {
            part = BtlObj_GetNode(obj, bound->node);
            if (part && BtlObj_IsNodeShown(obj, part->unk08) == 1) {
                part->active = 1;

                {
                  extern char *getenv(const char *);extern void Port_Dbg3(const char *, int, int, int, int);
                  static int dump = -1;static void * __ptr32 __uptr seen[32];static int seenN, seenFrames[32];int k;
                  if (dump < 0) dump = getenv("BT3_STORY_PART_DUMP") != 0;
                  if (dump) {for (k = 0; k < seenN && seen[k] != (void * __ptr32 __uptr )obj; k++);
                   if (k == seenN && seenN < 32) {seen[seenN] = obj;seenFrames[seenN++] = 0;}
                   if (k < 32 && ++seenFrames[k] >= 30000 && seenFrames[k] < 30000 + 160) {Port_Dbg3("story part xyz", k, part->unk08 | bound->node << 16, (int)(part->mtx.m[3][0] * 0xc80000p-17f), (int)(part->mtx.m[3][2] * 0xc80000p-17f));
                    Port_Dbg3("story part y", k, part->unk08, (int)(part->mtx.m[3][1] * 0xc80000p-17f), 0);}}
                }

                Vec3_Sub(&rel, &bound->center, &bound->unk10);
                Mtx_MulVec4(&center, &part->mtx, &rel);
                Mtx_Copy(&mtx, &part->mtx);
                Vec4_Copy((Vec4 * __ptr32 __uptr )mtx.m[3], &center);
                Vec4_Set(&ext, bound->extent.x, bound->extent.y, bound->extent.z, 0x0p0f);
                Vec4_Set(&corner[0], ext.x, ext.y, ext.z, 0x800000p-23f);
                Vec4_Set(&corner[1], -ext.x, ext.y, ext.z, 0x800000p-23f);
                Vec4_Set(&corner[2], ext.x, -ext.y, ext.z, 0x800000p-23f);
                Vec4_Set(&corner[3], -ext.x, -ext.y, ext.z, 0x800000p-23f);
                Vec4_Set(&corner[4], ext.x, ext.y, -ext.z, 0x800000p-23f);
                Vec4_Set(&corner[5], -ext.x, ext.y, -ext.z, 0x800000p-23f);
                Vec4_Set(&corner[6], ext.x, -ext.y, -ext.z, 0x800000p-23f);
                Vec4_Set(&corner[7], -ext.x, -ext.y, -ext.z, 0x800000p-23f);
                Mtx_MulVec4(&out[0], &mtx, &corner[0]);
                Mtx_MulVec4(&out[1], &mtx, &corner[1]);
                Mtx_MulVec4(&out[2], &mtx, &corner[2]);
                Mtx_MulVec4(&out[3], &mtx, &corner[3]);
                Mtx_MulVec4(&out[4], &mtx, &corner[4]);
                Mtx_MulVec4(&out[5], &mtx, &corner[5]);
                Mtx_MulVec4(&out[6], &mtx, &corner[6]);
                Mtx_MulVec4(&out[7], &mtx, &corner[7]);
                ColBox_AddPoint(&state->box, &out[0]);
                ColBox_AddPoint(&state->box, &out[1]);
                ColBox_AddPoint(&state->box, &out[2]);
                ColBox_AddPoint(&state->box, &out[3]);
                ColBox_AddPoint(&state->box, &out[4]);
                ColBox_AddPoint(&state->box, &out[5]);
                ColBox_AddPoint(&state->box, &out[6]);
                ColBox_AddPoint(&state->box, &out[7]);
            } else {
                if(part)part->active = 0;
            }
        }
        if (bound->last != 0) {
            return;
        }
        bound = (BtlObjBound * __ptr32 __uptr )((u8 * __ptr32 __uptr )bound + bound->next);
    }
}


void BtlObj_CalcViewDist(BtlObjState *state, BtlObjView *view) {
    Vec4 center;
    Vec4 ext;
    Vec4 corner[4];
    s32 i;
    f32 dist;

    view->dist = gBtlObjFarDist[0];
    ColBox_GetCenter(&state->box, &center);
    ColBox_GetHalf(&state->box, &ext);
    Vec4_Set(&corner[0], ext.x + center.x, 0x0p0f, ext.z + center.z, 0x800000p-23f);
    Vec4_Set(&corner[1], ext.x + center.x, 0x0p0f, center.z - ext.z, 0x800000p-23f);
    Vec4_Set(&corner[2], center.x - ext.x, 0x0p0f, ext.z + center.z, 0x800000p-23f);
    Vec4_Set(&corner[3], center.x - ext.x, 0x0p0f, center.z - ext.z, 0x800000p-23f);

    for (i = 0; i < 4; i++) {
        dist = View_GetDistXZ(&corner[3]);
        if (dist < view->dist) {
            view->dist = dist;
        }
    }
    if (view->dist > 0x0p0f) {
        view->dist = Port_sqrtf(view->dist);
    }
}


void BtlObjView_SetFade(BtlObjView *view, f32 nearDist, f32 farDist) {
    if (farDist < view->dist) {
        view->fade = 0x0p0f;
        view->flags &= ~0x8;
    } else if (nearDist < view->dist) {
        view->fade = 0x800000p-16f - (view->dist - nearDist) / (farDist - nearDist) * 0x800000p-16f;
        if ((s32)view->fade == 0) {
            view->flags &= ~0x8;
        } else {
            view->flags |= 0x8;
        }
    } else {
        view->fade = 0x800000p-16f;
        view->flags |= 0x8;
    }
}


void BtlObj_UpdateAlpha(BtlObj *obj) {
    BtlObjState * __ptr32 __uptr state = &obj->state;
    BtlObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    s32 i;
    s32 alpha;

    for (i = 0; i < 16; i++) {
        alpha = state->alphaAdd + mdl->model->alpha[i];
        if (alpha >= 0x80) {
            alpha = 0x7F;
        }
        state->alpha[i] = alpha;
    }
}


void BtlObj_CalcViewColor(BtlObj *obj, BtlObjView *view) {
    BtlObjVec color = { 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f };
    s32 ambient[4];

    BtlStage_GetAmbient(ambient);
    if (view->flags & 0x10000) {
        color.x = ambient[0];
        color.y = ambient[1];
        color.z = ambient[2];
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    } else if (view->flags & 0x20000) {
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    } else if (view->flags & 0x40000) {
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    } else if (view->flags & 0x80000) {
        Vec4_Set(&view->color, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-16f);
    } else if (view->flags & 0x100000) {
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    } else if (view->flags & 0x400000) {
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    } else {
        Vec4_Copy(&view->color, (Vec4 * __ptr32 __uptr )&color);
    }
}


s32 BtlObj_IsOffscreen(BtlObj *obj) {
    Vec4 corner[8];
    Vec4 center;
    Vec4 ext;
    Mtx44 mtx;
    s32 count[5];
    s32 scr[4];
    BtlObjBox * __ptr32 __uptr box;
    s32 out = 0;
    s32 total;
    s32 prev;
    s32 i;

    memset(count, 0, sizeof(count));
    box = &obj->state.box;
    ColBox_GetCenter(box, &center);
    ColBox_GetHalf(box, &ext);
    total = 0;
    Vec4_Set(&corner[0], ext.x, ext.y, ext.z, 0x800000p-23f);
    Vec4_Set(&corner[1], -ext.x, ext.y, ext.z, 0x800000p-23f);
    Vec4_Set(&corner[2], ext.x, -ext.y, ext.z, 0x800000p-23f);
    Vec4_Set(&corner[3], -ext.x, -ext.y, ext.z, 0x800000p-23f);
    Vec4_Set(&corner[4], ext.x, ext.y, -ext.z, 0x800000p-23f);
    Vec4_Set(&corner[5], -ext.x, ext.y, -ext.z, 0x800000p-23f);
    Vec4_Set(&corner[6], ext.x, -ext.y, -ext.z, 0x800000p-23f);
    Vec4_Set(&corner[7], -ext.x, -ext.y, -ext.z, 0x800000p-23f);
    Vu0Screen_StoreMtx(&mtx);
    for (i = 0; i < 8; i++) {
        Vec3_Add(&corner[i], &corner[i], &center);
        Mtx_ProjectInt(scr, &mtx, &corner[i]);
        scr[0] -= 0x700;
        scr[1] -= 0x720;
        if (scr[2] < 0) {
            scr[0] = -scr[0];
            scr[1] = -scr[1];
        }
        prev = total;
        if (scr[2] < 0) {
            count[4]++;
            total++;
        }
        if (scr[0] < gBtlCamView->scissorX0) {
            count[0]++;
            total++;
        }
        if (gBtlCamView->scissorX1 + 1 < scr[0]) {
            count[1]++;
            total++;
        }
        if (scr[1] < gBtlCamView->scissorY0) {
            count[2]++;
            total++;
        }
        if (gBtlCamView->scissorY1 + 1 < scr[1]) {
            count[3]++;
            total++;
        }
        if (prev != total) {
            out++;
        }
    }
    if (out == 8) {
        if (count[0] == 8) {
            return 1;
        }
        if (count[1] == 8) {
            return 1;
        }
        if (count[2] == 8) {
            return 1;
        }
        if (count[3] == 8) {
            return 1;
        }
        if (count[4] == 8) {
            return 1;
        }
    }
    return 0;
}


void BtlObj_UpdateView(BtlObj *obj) {
    BtlObjState * __ptr32 __uptr state = &obj->state;
    BtlObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    BtlObjView * __ptr32 __uptr view = obj->state.view;

    memset(view, 0, sizeof(BtlObjView));
    view->flags = state->flags;
    BtlObj_CalcViewDist(state, view);
    if (view->flags & 0x2) {
        if (BtlObj_IsOffscreen(obj)) {
            view->flags &= ~0x2;
        } else {
            if (!(Battle_GetWork()->flags & 0x2000000000000000) && obj->type == 0 &&
                (state->flags & 0x2000000)) {
                BtlObjBody * __ptr32 __uptr body = &obj->body;

                if (body != 0) {
                    Mtx44 cam;
                    Vec4 center;
                    Vec4 ext;
                    BtlObjBox8 box;

                    Mtx_InverseRT(&cam, &gBtlCamView->world2view2);
                    box = body->box;
                    ColBox_GetCenter((BtlObjBox * __ptr32 __uptr )&box, &center);
                    ColBox_GetHalf((BtlObjBox * __ptr32 __uptr )&box, &ext);
                    Vec3_Scale(&ext, &ext, 0x8cccccp-22f);
                    StgAabb_SetEmpty((BtlObjBox * __ptr32 __uptr )&box);
                    ColBox_SetCenterHalf((BtlObjBox * __ptr32 __uptr )&box, &center, &ext);
                    if (ColBox_ContainsPoint((BtlObjBox * __ptr32 __uptr )&box, (Vec4 * __ptr32 __uptr )cam.m[3])) {
                        view->flags = (view->flags & 0xFF00FFFF) | 0x200000;
                    }
                }
            }
            BtlObj_CalcViewColor(obj, view);
            if ((mdl->model->flags & 1) && !(((BtlObjFlagBits * __ptr32 __uptr )&(state->view)->flags)->black || ((BtlObjFlagBits * __ptr32 __uptr )&(state->view)->flags)->pass1 || ((BtlObjFlagBits * __ptr32 __uptr )&(state->view)->flags)->pass2)) {
                BtlObjView_SetFade(view, (mdl->model->fadeNear == 0x0p0f) ? 0xa00000p-18f : mdl->model->fadeNear,
                                   (mdl->model->fadeFar == 0x0p0f) ? 0xf00000p-17f : mdl->model->fadeFar);
            } else {
                view->fade = 0x0p0f;
                view->flags &= ~0x8;
            }
        }
    }
}


void BtlObj_BuildDrawList(BtlObjDrawList *list, s32 view) {
    BtlObj * __ptr32 __uptr own = 0;
    BtlObjNode * __ptr32 __uptr node;
    BtlObj * __ptr32 __uptr obj;
    BtlObjState * __ptr32 __uptr state;
    BtlObjView * __ptr32 __uptr rec;
    s32 pass;

    memset(list, 0, sizeof(BtlObjDrawList));
    for (pass = 0; pass < 3; pass++) {
        for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
             node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
            obj = &node->obj;
            state = &node->obj.state;

            {extern void*Port_StoryGenkiDrawObject(void*);BtlObj* __ptr32 __uptr draw=Port_StoryGenkiDrawObject(obj);
             if(!draw)continue;


             if(draw!=obj){int idx=view==1;if(!state->view||!obj->unk04||!obj->active)continue;draw->state.views[idx]=*state->view;draw->state.view=&draw->state.views[idx];}
             obj=draw;}

            if (obj->unk04 != 0 && obj->active != 0) {
                rec = state->view;
                if (rec->flags & 0x2) {
                    if (pass == 0) {
                        if (!(((BtlObjFlagBits * __ptr32 __uptr )&(rec)->flags)->pass1 || ((BtlObjFlagBits * __ptr32 __uptr )&(rec)->flags)->pass2)) {
                            list->objs[list->count++] = obj;
                        }
                    } else if (pass == 1) {
                        if (rec->flags & 0x100000) {
                            list->objs[list->count++] = obj;
                        }
                    } else if (rec->flags & 0x200000) {




                        extern s32 Port_ViewOwnObj(s32 view);
                        if ((Battle_IsSplitScreen() ? Port_ViewOwnObj(view) : view) == obj->id && obj->type == 0) {



                            own = obj;
                        } else {
                            list->objs[list->count++] = obj;
                        }
                    }
                }
            }
        }
    }
    if (own != 0) {
        list->objs[list->count++] = own;
    }
}


void BtlObj_UpdateAll(void) {
    Vec4 dir;
    BtlObjNode * __ptr32 __uptr node;
    BtlObj * __ptr32 __uptr obj;
    BtlObjState * __ptr32 __uptr state;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (BtlStage_IsReady()) {
        BtlObjVec color = { 0xa00000p-20f, 0xa00000p-20f, 0xa00000p-18f, 0x800000p-17f };
        u8 * __ptr32 __uptr light;

        BtlStage_GetLightVecB(&dir);
        light = BtlStage_GetLightColors();
        if (light != 0) {
            Vec4_Set((Vec4 * __ptr32 __uptr )&color, light[8], light[9], light[10], light[11]);
        }
        BtlObjLight_SetDir(&dir);
        BtlObjLight_SetColor((Vec4 * __ptr32 __uptr )&color);
    }
    for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
         node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
        obj = &node->obj;
        if (obj->unk04 != 0 && obj->active != 0) {
            state = &node->obj.state;
            state->viewFlags = 0;
            if (obj->noAnim == 0) {
                BtlObj_SaveNodePositions(obj, 0);
                BtlObjAnim_Step(obj);
                BtlObjAnim_SamplePose(obj);
                BtlObjAnim_UpdateEvents(obj);
                BtlObjPose_CalcMatrices(obj);
                BtlObj_UpdateChains(obj);
                BtlObjPose_CalcMatrices(obj);
            }
            BtlObj_UpdateBounds(obj, state);
            BtlObj_UpdateFace(obj);
            BtlObjFlash_Step(obj);
            BtlObjFade_Step(obj);
            ObjShadow_Update(obj);
            BtlObj_UpdateAlpha(obj);
        }
    }

    {extern void Port_StoryDetachedStep(void);Port_StoryDetachedStep();}

}


void BtlObj_UpdateVisibility(s32 view) {
    BtlObjVis * __ptr32 __uptr vis = BtlObjVis_Get();
    BtlObjNode * __ptr32 __uptr node;
    BtlObj * __ptr32 __uptr obj;
    BtlObjState * __ptr32 __uptr state;
    s32 idx;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    idx = view == 1;
    vis->views[idx] = gBtlCamView;
    for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
         node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
        obj = &node->obj;
        if (obj->unk04 != 0 && obj->active != 0) {
            state = &node->obj.state;
            state->view = &state->views[idx];
            BtlObj_UpdateView(obj);
        }
    }
    ({ __auto_type __r2l30 = (idx); __auto_type __r2l31 = (BtlObjVis_GetListExt(idx)); BtlObj_BuildDrawList(__r2l31, __r2l30); });
}


void BtlObj_FinishVisibility(s32 split) {
    BtlObjVis * __ptr32 __uptr vis = BtlObjVis_Get();
    BtlObjNode * __ptr32 __uptr node;
    BtlObj * __ptr32 __uptr obj;
    BtlObjState * __ptr32 __uptr state;
    BtlObjView * __ptr32 __uptr rec;
    s32 i;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    vis->flags = 0;
    vis->viewCount = (split == 0) ? 1 : 2;
    for (i = 0; i < vis->viewCount; i++) {
        for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
             node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
            obj = &node->obj;
            if (obj->unk04 != 0 && obj->active != 0) {
                state = &node->obj.state;
                rec = &state->views[i];
                state->viewFlags |= rec->flags;
                vis->flags |= rec->flags;
            }
        }
    }
    BtlObj_UploadAlphaTable();
}


void BtlObj_FillAlphaRow(u8 *table, BtlObj *obj) {
    BtlObjState * __ptr32 __uptr state = &obj->state;
    s32 row = obj->mdl.model->alphaRow * 15;
    s32 i;
    BtlObj * __ptr32 __uptr appearance=obj;

    {extern void*Port_StoryGenkiRenderSource(void*);BtlObj* __ptr32 __uptr source=Port_StoryGenkiRenderSource(obj);
     if(source){appearance=source;state=&source->state;}}


    if (state->flags & 0x80000) {
        for (i = 0; i < 15; i++) {
            table[row + i] = 0xFF;
        }
    } else if (state->flags & 0x40000) {
        Vec4 value;
        u8 alpha;

        BtlObjFade_Get(appearance, &value);
        alpha = (u32)(value.x * 0x800000p-16f);
        for (i = 0; i < 15; i++) {
            table[row + i] = alpha;
        }
    } else if (state->flags & 0x400000) {
        u8 alpha = (u32)state->unkDC;

        for (i = 0; i < 15; i++) {
            table[row + i] = alpha;
        }
    } else {
        for (i = 0; i < 15; i++) {
            table[row + i] = obj->state.alpha[i];
        }
    }
}


void BtlObj_InitDraw(void) {
    ObjOutline_Init();
    ObjGlow_Init();
    GfxAlphaKey_Init();
}


void BtlObj_TermDraw(void) {
    ObjOutline_Term();
    ObjGlow_Term();
    GfxAlphaKey_Term();
}


void BtlObj_BeginDraw(void) {
    Dma_AddScissor(0, 0x1FF, 0, 0x1BF);
    GfxPost_CopyAlphaToDepth();
    GfxAlphaKey_Draw();
    ObjOutline_Draw();
    ObjGlow_Draw();
}


void BtlObj_UploadAlphaTable(void) {
    u8 table[0x100];
    BtlObjNode * __ptr32 __uptr node;
    BtlObj * __ptr32 __uptr obj;

    memset(table, 0, sizeof(table));
    for (node = (BtlObjNode * __ptr32 __uptr )List_GetHead(BtlObj_GetUsedList()); node != 0;
         node = (BtlObjNode * __ptr32 __uptr )List_GetNext(&node->link)) {
        obj = &node->obj;
        if (obj->unk04 != 0 && obj->active != 0) {
            BtlObj_FillAlphaRow(table, obj);
        }
    }
    ObjGlow_SetAlphaTable(table);
}


BtlResSlot *BtlRes_AllocFixed(void) {
    BtlResSlot * __ptr32 __uptr slot = BtlRes_GetWork()->fixed;
    s32 i;

    for (i = 0; i < 2; i++) {
        if (!(slot->flags & 1)) {
            slot->flags |= 1;
            return slot;
        }
        slot++;
    }
    return 0;
}


BtlResSlot *BtlRes_AllocSlot(void) {
    BtlResSlot * __ptr32 __uptr slot = BtlRes_GetWork()->slots;
    s32 i;

    for (i = 0; i < 24; i++) {
        if (!(slot->flags & 1)) {
            slot->flags |= 1;
            return slot;
        }
        slot++;
    }
    return 0;
}


BtlResSlot *BtlRes_FindSlot(s32 number) {
    BtlResSlot * __ptr32 __uptr slot = BtlRes_GetWork()->slots;
    s32 i;

    for (i = 0; i < 24; i++) {
        if (slot->number == number) {
            return slot;
        }
        slot++;
    }
    return 0;
}


void BtlRes_CopyFile(BtlResFile *dst, BtlResFile *src) {
    dst->buf = src->buf;
    dst->size = src->size;
    dst->id = src->id;
}


void BtlRes_SwapFile(BtlResFile *a, BtlResFile *b) {
    BtlResFile tmp;

    tmp.buf = a->buf;
    tmp.size = a->size;
    tmp.id = a->id;
    BtlRes_CopyFile(a, b);
    b->buf = tmp.buf;
    b->size = tmp.size;
    b->id = tmp.id;
}


void BtlRes_SetFileId(BtlResFile *file, s32 id) {
    if (id >= 0) {
        file->id = id;
        file->size = File_GetSize(id);
    } else if (id != (-99)) {
        file->size = 0;
        file->id = -1;
    }
}


void BtlRes_SetIds(BtlResSlot *slot, s32 model, s32 anim0, s32 anim1) {
    BtlRes_SetFileId(&slot->file[0], model);
    BtlRes_SetFileId(&slot->file[1], anim0);
    BtlRes_SetFileId(&slot->file[2], anim1);
}


s32 BtlRes_FreeFile(BtlResFile *file) {
    s32 freed = 0;

    if (file->buf != 0) {
        Heap_Free(file->buf);
        freed = 1;
        file->buf = 0;
        file->size = 0;
        file->id = -1;
    }
    return freed;
}




static s32 sPortFixedModelRoom[3];
static s32 Port_ResFitFixedModel(BtlResFile *file) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();
    s32 i,j,room;void * __ptr32 __uptr old,* __ptr32 __uptr replacement;
    extern unsigned Port_GameBigAlloc(int size);
    for(i=0;i<3;i++)if(res->spare[i].orig==file->buf && file->buf!=0){
        if(file->size<=sPortFixedModelRoom[i])return 1;
        if(file->size<=0 || file->size>0x7FFFF000)return 0;
        room=(file->size+2047)&~2047;
        replacement=(void* __ptr32 __uptr )Port_GameBigAlloc(room);
        if(replacement==0)replacement=Heap_Alloc(room,0x40,0,2);
        if(replacement==0)return 0;
        old=file->buf;


        for(j=0;j<3;j++)if(res->spare[j].buf==old)res->spare[j].buf=replacement;
        for(j=0;j<2;j++)if(res->fixed[j].file[0].buf==old)res->fixed[j].file[0].buf=replacement;
        file->buf=replacement;res->spare[i].orig=replacement;
        sPortFixedModelRoom[i]=room;
        Heap_Free(old);
        return 1;
    }
    return 1;
}



void BtlRes_LoadFile(BtlResFile *file, s32 fromHeap) {
    if (fromHeap == 1) {
        BtlRes_FreeFile(file);
        if (file->id >= 0) {
            file->buf = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(file->id, 0, 0);
        }
    } else {
        if (file->id >= 0) {

            if(!Port_ResFitFixedModel(file))return;

            file->buf = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(file->id, file->buf, file->size);
        }
    }
}


void BtlRes_CommitReload(void) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();

    if (res->pending >= 0) {
        ({ __auto_type __r2l32 = (res->next); __auto_type __r2l33 = (&BtlRes_GetSlot(res->pending)->file[0]); BtlRes_SwapFile(__r2l33, __r2l32); });
        res->pending = -1;
    }
}


void BtlRes_Init(s32 prealloc) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();
    s32 number = 0;
    BtlResSlot * __ptr32 __uptr slot;
    BtlResFile * __ptr32 __uptr spare;
    s32 i;

    memset(res, 0, sizeof(BtlResWork));
    res->prealloc = prealloc;
    if (prealloc != 0) {
        for (i = 0; i < 3; i++) {
            res->spare[i].buf = Heap_Alloc(0xD0000, 0x40, 0, 2);

            sPortFixedModelRoom[i]=0xD0000;

            res->spare[i].size = 0;
            res->spare[i].id = -1;
            res->spare[i].orig = res->spare[i].buf;
            memset(res->spare[i].buf, 0, 0xD0000);
        }
        for (i = 0; i < 2; i++) {
            slot = &res->fixed[i];
            spare = &res->spare[i];
            slot->file[1].buf = Heap_Alloc(0x160800, 0x40, 0, 2);
            slot->file[1].size = 0;
            slot->file[1].id = -1;
            slot->file[2].buf = Heap_Alloc(0xCE800, 0x40, 0, 2);
            slot->file[2].size = 0;
            slot->file[2].id = -1;
            memset(slot->file[1].buf, 0, 0x160800);
            memset(slot->file[2].buf, 0, 0xCE800);
            BtlRes_CopyFile(&slot->file[0], spare);
            slot->number = number++;
        }
        res->next = &res->spare[2];
    }
    for (i = 0; i < 24; i++) {
        slot = &res->slots[i];
        slot->number = number++;
    }
    res->pending = -1;
}


void BtlRes_Term(void) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();
    BtlResSlot * __ptr32 __uptr slot;
    s32 i;


    {

        extern void Port_ResCommitAll(void);
        extern void Port_ResReleaseOld(s32 number);
        Port_ResCommitAll();
        for (i = 0; i < 2 + 24; i++) {
            Port_ResReleaseOld(i);
        }
    }

    for (i = 0; i < 24; i++) {
        BtlRes_Free(res->slots[i].number);
    }
    slot = res->fixed;
    for (i = 0; i < 2; i++) {
        if (slot->file[1].buf != 0) {
            Heap_Free(slot->file[1].buf);
        }
        if (slot->file[2].buf != 0) {
            Heap_Free(slot->file[2].buf);
        }
        slot++;
    }
    for (i = 0; i < 3; i++) {
        if (res->spare[i].orig != 0) {
            Heap_Free(res->spare[i].orig);
        }
    }
}


s32 BtlRes_Request(s32 fixed, s32 model, s32 anim0, s32 anim1) {
    BtlResSlot * __ptr32 __uptr slot;

    if (fixed == 1) {
        slot = BtlRes_AllocFixed();
        if (slot == 0) {
            return -1;
        }
        BtlRes_SetIds(slot, model, anim0, anim1);
        BtlRes_LoadFile(&slot->file[0], 0);
        BtlRes_LoadFile(&slot->file[1], 0);
        BtlRes_LoadFile(&slot->file[2], 0);
    } else {
        slot = BtlRes_AllocSlot();
        if (slot == 0) {
            return -1;
        }
        BtlRes_SetIds(slot, model, anim0, anim1);
        BtlRes_LoadFile(&slot->file[0], 1);
        BtlRes_LoadFile(&slot->file[1], 1);
        BtlRes_LoadFile(&slot->file[2], 1);
        slot->flags |= 2;
    }
    return slot->number;
}


void BtlRes_Free(s32 number) {
    BtlResSlot * __ptr32 __uptr slot;

    if (BtlRes_GetWork()->prealloc != 0 && number < 2) {
        return;
    }
    slot = BtlRes_FindSlot(number);
    if (slot != 0) {
        BtlRes_FreeFile(&slot->file[0]);
        BtlRes_FreeFile(&slot->file[1]);
        BtlRes_FreeFile(&slot->file[2]);
        slot->flags = 0;
    }
}


BtlResSlot *BtlRes_GetSlot(s32 number) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();
    BtlResSlot * __ptr32 __uptr slot;
    s32 i;

    if (res->prealloc != 0) {
        slot = res->fixed;
        for (i = 0; i < 2; i++) {
            if (slot->number == number) {
                return slot;
            }
            slot++;
        }
    }
    slot = res->slots;
    for (i = 0; i < 24; i++) {
        if (slot->number == number) {
            return slot;
        }
        slot++;
    }
    return 0;
}



void BtlRes_Reload(s32 number, s32 model, s32 anim0, s32 anim1) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();
    BtlResSlot * __ptr32 __uptr slot;
    s32 modelOnly = 0;

    if (res->pending < 0 && number < 2) {
        slot = BtlRes_GetSlot(number);
        if (slot != 0) {
            if (model != -1 && anim0 == -1) {
                modelOnly = anim1 == anim0;
            }
            if (!modelOnly) {
                BtlRes_SetIds(slot, (-99), anim0, anim1);
                BtlRes_SetFileId(res->next, model);
                BtlRes_LoadFile(res->next, 0);
                BtlRes_LoadFile(&slot->file[1], 0);
                BtlRes_LoadFile(&slot->file[2], 0);
            } else {
                BtlRes_SetFileId(res->next, model);
                BtlRes_LoadFile(res->next, 0);
            }
            res->pending = number;
        }
    }
}


void BtlRes_CommitReload2(void) {
    BtlResWork * __ptr32 __uptr res = BtlRes_GetWork();

    if (res->pending >= 0) {
        ({ __auto_type __r2l34 = (res->next); __auto_type __r2l35 = (&BtlRes_GetSlot(res->pending)->file[0]); BtlRes_SwapFile(__r2l35, __r2l34); });
        res->pending = -1;
    }
}
# 1567 "/src/src/battle/btl_obj.c"
static BtlResFile sPortResNext[2 + 24][3];
static u8 sPortResPending[2 + 24];

void Port_ResReleaseOld(s32 number);

extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
static void *Port_ResBuffer(s32 id, s32 room) {
    extern unsigned Port_GameBigAlloc(int size);
    extern int Port_HeapFree(int *largest);
    s32 size = File_GetSize(id);
    s32 largest = 0;
    void * __ptr32 __uptr buf;

    if (room < size) {
        room = size;
    }
    buf = (void * __ptr32 __uptr )Port_GameBigAlloc(room);
    if (buf != 0) {
        Port_Dbg3("fighter file buffer: file / at / room / -", id, (int)buf, room, 0);
        return ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, buf, room);
    }
    Port_HeapFree(&largest);
    if (largest < size + 0x200000) {
        return 0;
    }
    return ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, 0, 0);
}





s32 Port_ResRequest(s32 model, s32 anim0, s32 anim1) {
    static const s32 room[3] = { 0xD0000, 0x160800, 0xCE800 };
    BtlResSlot * __ptr32 __uptr slot = BtlRes_AllocSlot();
    s32 i;

    if (slot == 0) {
        return -1;
    }
    for (i = 0; i < 3; i++) {
        BtlRes_FreeFile(&slot->file[i]);
        BtlRes_SetFileId(&slot->file[i], i == 0 ? model : i == 1 ? anim0 : anim1);
        if (slot->file[i].id >= 0) {
            slot->file[i].buf = Port_ResBuffer(slot->file[i].id, room[i]);
            if (slot->file[i].buf == 0) {
                slot->file[i].buf = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(slot->file[i].id, 0, 0);
            }
        }
    }
    slot->flags |= 2;
    return slot->number;
}


s32 Port_ResReload(s32 number, s32 model, s32 anim0, s32 anim1) {
    static const s32 room[3] = { 0xD0000, 0x160800, 0xCE800 };
    BtlResSlot * __ptr32 __uptr slot = BtlRes_FindSlot(number);
    BtlResFile * __ptr32 __uptr next;
    s32 id[3];
    s32 i;

    if (slot == 0 || number < 0 || number >= 2 + 24 || sPortResPending[number]) {
        return 0;
    }
    Port_ResReleaseOld(number);
    next = sPortResNext[number];
    id[0] = model;
    id[1] = anim0;
    id[2] = anim1;
    for (i = 0; i < 3; i++) {
        next[i].buf = 0;
        next[i].id = -1;
        next[i].size = 0;
        if (id[i] >= 0) {
            next[i].buf = Port_ResBuffer(id[i], room[i]);
            if (next[i].buf == 0) {

                break;
            }
            next[i].id = id[i];
            next[i].size = File_GetSize(id[i]);
        }
    }
    sPortResPending[number] = i == 3 ? 1 : 2;
    return i == 3;
}




s32 Port_ResCommit(s32 number) {
    BtlResSlot * __ptr32 __uptr slot = BtlRes_FindSlot(number);
    s32 whole;
    s32 i;

    if (slot == 0 || number < 0 || number >= 2 + 24 || !sPortResPending[number]) {
        return 0;
    }
    whole = sPortResPending[number] == 1;
    sPortResPending[number] = 0;
    for (i = 0; i < 3 && whole; i++) {
        if (sPortResNext[number][i].buf != 0) {
            BtlRes_SwapFile(&slot->file[i], &sPortResNext[number][i]);
        }
    }
    return whole;
}


s32 Port_ResModelFile(s32 number) {
    BtlResSlot * __ptr32 __uptr slot = BtlRes_GetSlot(number);

    return slot != 0 ? slot->file[0].id : -1;
}


void Port_ResReleaseOld(s32 number) {
    s32 i;

    if (number < 0 || number >= 2 + 24 || sPortResPending[number]) {
        return;
    }
    for (i = 0; i < 3; i++) {
        if (sPortResNext[number][i].buf != 0) {
            Port_Dbg3("fighter file buffer freed: slot / at / file / -", number, (int)sPortResNext[number][i].buf, sPortResNext[number][i].id, 0);
        }
        BtlRes_FreeFile(&sPortResNext[number][i]);
    }
}



void Port_ResCommitAll(void) {
    s32 n;

    for (n = 0; n < 2 + 24; n++) {
        Port_ResCommit(n);
    }
}


void BtlRes_LoadSingle(s32 fromHeap, BtlResSlot *slot, s32 model) {
    if (model > 0) {
        if (fromHeap != 0) {
            memset(slot, 0, sizeof(slot->file));
        } else {
            slot->file[1].buf = 0;
            slot->file[2].buf = 0;
        }
        BtlRes_SetIds(slot, model, -1, -1);
        BtlRes_LoadFile(&slot->file[0], fromHeap);
    }
}


void BtlRes_FreeSingle(BtlResSlot *slot) {
    BtlRes_FreeFile(&slot->file[0]);
    BtlRes_FreeFile(&slot->file[1]);
    BtlRes_FreeFile(&slot->file[2]);
    memset(slot, 0, sizeof(slot->file));
}



static int sStoryForearmRes=-1,sStoryForearmObj=-1,sStoryForearmLife;
void Port_StoryDetachedReset(void){extern void Port_StoryDetachedClear(void);sStoryForearmRes=sStoryForearmObj=-1;sStoryForearmLife=0;Port_StoryDetachedClear();}
void Port_StoryDetachedPrepare(void){if(sStoryForearmRes<0)sStoryForearmRes=BtlRes_Request(0,0x43000439,-1,-1);}
int Port_StoryDetachedReady(void){extern int File_UpdateRequests(void);return sStoryForearmRes>=0&&File_UpdateRequests();}
int Port_StoryDetachedSpawn(int source,int unused,float floor){extern int Port_StoryDetachedCapture(int,int,float,float);extern float BtlCharApi_GetHeight(int);BtlResSlot* __ptr32 __uptr r;BtlObj* __ptr32 __uptr o;if(sStoryForearmObj>=0||!Port_StoryDetachedReady()||!(r=BtlRes_GetSlot(sStoryForearmRes)))return 0;sStoryForearmObj=BtlObj_Create(1,r,1);if(sStoryForearmObj<0)return 0;o=BtlObj_Get(sStoryForearmObj);o->noAnim=1;if(!({ __auto_type __r2l36 = (BtlCharApi_GetHeight(source)); __auto_type __r2l37 = (floor); __auto_type __r2l38 = (sStoryForearmObj); __auto_type __r2l39 = (source); Port_StoryDetachedCapture(__r2l39, __r2l38, __r2l37, __r2l36); })){BtlObj_Destroy(sStoryForearmObj);sStoryForearmObj=-1;return 0;}sStoryForearmLife=180;return 1;}
void Port_StoryDetachedStep(void){extern int Port_StoryTienArmSceneActive(void);extern void Port_StoryDetachedClear(void),Port_StoryDetachedMove(void);if(sStoryForearmObj<0)return;if(!Port_StoryTienArmSceneActive()){Port_StoryDetachedClear();BtlObj_Destroy(sStoryForearmObj);sStoryForearmObj=-1;if(sStoryForearmRes>=0)BtlRes_Free(sStoryForearmRes);sStoryForearmRes=-1;return;}Port_StoryDetachedMove();}
