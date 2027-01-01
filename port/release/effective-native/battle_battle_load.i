# 1 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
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
# 1 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2


# 1 "port/include/coop_selection.h" 1


struct CoopSetup {int players,team[4],cursor;};
static void CS_Init(struct CoopSetup *s,int n){int i;s->players=n<2?2:n>4?4:n;s->cursor=0;for(i=0;i<4;i++)s->team[i]=i<2?0:1;}
static int CS_Leader(const struct CoopSetup *s,int side){int i;for(i=0;i<s->players;i++)if(s->team[i]==side)return i;return -1;}
static int CS_Member(const struct CoopSetup *s,int side,int member){int i,k=0;for(i=0;i<s->players;i++)if(s->team[i]==side){if(k++==member)return i;}return -1;}
static int CS_Step(struct CoopSetup *s,unsigned p,unsigned repeat){
 if(p&(0x400|0x100))return -1;
 if(repeat&8)s->cursor=(s->cursor+s->players)%(s->players+1);
 else if(repeat&4)s->cursor=(s->cursor+1)%(s->players+1);
 else if((repeat&3)&&s->cursor<s->players)s->team[s->cursor]^=1;
 if((p&0x200)&&s->cursor==s->players)return 1;
 return 0;
}



int Port_CoopActive(void);
void Port_CoopConfigure(int players,int t0,int t1,int t2,int t3,int training);
void Port_CoopReset(void);
int Port_CoopLeader(int side);
int Port_CoopMemberPad(int side,int member);
int Port_CoopSelectionPad(int side,int member,int selecting);
int Port_CoopTraining(void);
int Port_CoopPlayerViews(void);
# 4 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2

# 1 "port/include/tag_tournament_port.h" 1


# 1 "port/include/tag_tournament_core.h" 1


# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 1 3
# 56 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/stdint.h" 1 3
# 28 "/usr/x86_64-w64-mingw32/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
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
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 135 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wint_t.h" 1 3
# 136 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 33 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3


typedef signed char int8_t;
typedef unsigned char uint8_t;
typedef short int16_t;
typedef unsigned short uint16_t;
typedef int int32_t;
typedef unsigned uint32_t;
__extension__ typedef long long int64_t;
__extension__ typedef unsigned long long uint64_t;


typedef signed char int_least8_t;
typedef unsigned char uint_least8_t;
typedef short int_least16_t;
typedef unsigned short uint_least16_t;
typedef int int_least32_t;
typedef unsigned uint_least32_t;
__extension__ typedef long long int_least64_t;
__extension__ typedef unsigned long long uint_least64_t;





typedef signed char int_fast8_t;
typedef unsigned char uint_fast8_t;
typedef short int_fast16_t;
typedef unsigned short uint_fast16_t;
typedef int int_fast32_t;
typedef unsigned int uint_fast32_t;
__extension__ typedef long long int_fast64_t;
__extension__ typedef unsigned long long uint_fast64_t;


__extension__ typedef long long intmax_t;
__extension__ typedef unsigned long long uintmax_t;
# 57 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 2 3
# 4 "port/include/tag_tournament_core.h" 2





struct TTConfig {int players,team_size,type,difficulty,player_team[4];};
struct TTFighter {int character,costume;uint16_t items[8];};
struct TTTeam {int count,owner[5],human,eliminated;struct TTFighter fighter[5];};
struct TTState {
 int active,draft[4],draft_count,draft_pos,ready,match_armed,side_team[2],pad_route[4],member_pad[2][5],watch_pending,watch_answer;
 struct TTConfig config;struct TTTeam team[17];
};
int TT_Begin(struct TTState*,const struct TTConfig*);
void TT_Cancel(struct TTState*);
int TT_DraftTeam(const struct TTState*);
int TT_DraftOwner(const struct TTState*,int member);
int TT_SetMember(struct TTState*,int team,int member,const struct TTFighter*);
int TT_CommitDraft(struct TTState*);
int TT_FillCpuTeams(struct TTState*,const struct TTFighter *valid_roster,int count,uint32_t seed);
int TT_PrepareMatch(struct TTState*,int native_left_team,int native_right_team,int native_swaps_sides);
int TT_RecordResult(struct TTState*,int native_winner_side);
int TT_AnswerWatch(struct TTState*,int watch);
# 4 "port/include/tag_tournament_port.h" 2
# 1 "port/include/tag_tournament_random.h" 1




struct TTRandomChoice {int family,character,costume;};
static __inline__ unsigned TT_DrawNext(unsigned*seed){unsigned x=*seed?*seed:1;x^=x<<13;x^=x>>17;x^=x<<5;return *seed=x;}


static __inline__ int TT_DrawFighter(const struct TTRandomChoice*p,int n,const int*exclude,int ne,unsigned*seed,struct TTFighter*out){
 int families[330],forms[330],nf=0,nt=0,i,j,family,form,cost[8],nc=0;
 if(!p||!out||!seed||n<1||n>(330*8)||ne<0||ne>5||(!exclude&&ne))return 0;
 for(i=0;i<n;i++){
  int reject=0;for(j=0;j<ne;j++)if(p[i].family==exclude[j])reject=1;
  if(reject)continue;
  for(j=0;j<nf;j++)if(families[j]==p[i].family)break;
  if(j==nf&&nf<330)families[nf++]=p[i].family;
 }
 if(!nf)return 0;
 family=families[TT_DrawNext(seed)%(unsigned)nf];
 for(i=0;i<n;i++)if(p[i].family==family){for(j=0;j<nt;j++)if(forms[j]==p[i].character)break;if(j==nt&&nt<330)forms[nt++]=p[i].character;}
 if(!nt)return 0;
 form=forms[TT_DrawNext(seed)%(unsigned)nt];
 for(i=0;i<n;i++)if(p[i].family==family&&p[i].character==form){for(j=0;j<nc;j++)if(cost[j]==p[i].costume)break;if(j==nc&&nc<8)cost[nc++]=p[i].costume;}
 if(!nc)return 0;
 out->character=form;out->costume=cost[TT_DrawNext(seed)%(unsigned)nc];for(i=0;i<8;i++)out->items[i]=0;return 1;
}
# 5 "port/include/tag_tournament_port.h" 2






int Port_TagTourBegin(const struct TTConfig *config);
void Port_TagTourCancel(void);
int Port_TagTourActive(void);
int Port_TagTourConfig(int field);
int Port_TagTourDraftTeam(void);
void Port_TagTourDraftCursor(int member);
void Port_TagTourDraftStop(void);
int Port_TagTourDraftMember(int member,int character,int costume,const unsigned short *items);
int Port_TagTourCommit(void);
int Port_TagTourRandomCatalog(const struct TTRandomChoice*,int,unsigned);
int Port_TagTourRandomFighter(const int*,int,struct TTFighter*);
int Port_TagTourSeed(const struct TTFighter *roster,int count,unsigned seed);
int Port_TagTourTeam(int team,struct TTTeam *out);
int Port_TagTourMatch(int left,int right,int swap);
int Port_TagTourMemberPad(int side,int member);
int Port_TagTourPadRoute(int socket);
int Port_TagTourResult(int side);
int Port_TagTourViews(void);
void Port_TagTourHudState(int team,int member,int owner,int cpu_match);
void Port_ModMenuReturnFromTournament(void);
# 6 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "include/battle/battle_work.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_work.h" 2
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
# 6 "include/battle/battle_work.h" 2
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
# 7 "include/battle/battle_work.h" 2
# 96 "include/battle/battle_work.h"
typedef struct BattleRes {
               s32 unk0;
               void * __ptr32 __uptr stage;
               void * __ptr32 __uptr unk8;
               void * __ptr32 __uptr bank;
               void * __ptr32 __uptr script;
               void * __ptr32 __uptr transition;
               void * __ptr32 __uptr sndCommon;
               void * __ptr32 __uptr sndStage;
               void * __ptr32 __uptr sndChara[2];
               s32 unk28;
               s32 stageSize;
               s32 unk30;
               s32 bankSize;
               u8 unk38[0x18];
} BattleRes;
# 139 "include/battle/battle_work.h"
typedef struct BtlJob {
               SListNode node;
               s32 (* __ptr32 __uptr step)(struct BtlJob *job);
               s32 state;
               s32 kind;
               s32 side;
               s32 chara;
               s32 animChara;
               s32 unk1C;
               s32 voiceChara;
               s32 costume;
               s32 variant;
               s32 modelOnly;
               s32 initial;
               u8 unk34[0xC];
} BtlJob;


typedef struct BtlJobPool {
                BtlJob jobs[8];
                SList free;
} BtlJobPool;
# 171 "include/battle/battle_work.h"
void Battle_ClearWork(void);
void Battle_ResetWork(void);
void Battle_UpdateWork(void);
s32 Battle_Load(void);
s32 Battle_Unload(void);

BtlJobPool *BtlJob_GetPool(void);
void BtlJob_InitPool(void);
BtlJob *BtlJob_Alloc(void);
s32 BtlJob_Free(BtlJob *job);
s32 BtlJob_GetFreeCount(void);

void BtlLoad_BeginStageSwap(void);
void BtlLoad_EndStageSwap(void);
s32 BtlLoad_StepStageReload(BtlJob *job);
s32 BtlLoad_StepStageChange(BtlJob *job);
s32 BtlLoad_StepObject(BtlJob *job);
s32 BtlLoad_StepChara(BtlJob *job);
s32 BtlLoad_StepInitial(BtlJob *job);
s32 BtlLoad_RequestStageReload(s32 stage);
s32 BtlLoad_RequestStageChange(s32 stage);
void BtlLoad_PollObjectRequest(void);
void BtlLoad_PollCharaRequest(void);
void BtlLoad_Reload(void);
void BtlLoad_PushInitialJob(void);
void BtlLoad_FreeAll(void);

void BattleResult_Clear(void);
void BattleResult_Set(s32 flags, s32 reason);
s32 BattleResult_IsAborted(void);
s32 Battle_IsRematchRequested(void);
s32 BattleResult_HasWinner(void);
s32 BattleResult_IsPlayerWin(void);
s32 BattleResult_IsReasonBit20(void);
s32 BattleResult_GetWinnerSide(void);
s32 BattleResult_IsKo(void);
s32 BattleResult_IsTimeUp(void);
s32 BattleResult_IsReasonBit2(void);
s32 BattleResult_IsReasonBit18(void);
s32 BattleResult_IsReasonBit5or6(void);
s32 BattleResult_IsWinnerEvent59Clear(void);
s32 BattleResult_IsEvent3CSet(s32 side);
void BattleResult_CollectEvents(BattleResult *result);
# 9 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
# 73 "include/battle/battle_setup.h"
typedef struct BtlReplayData {
                  u64 unk0[0x1A5F0 / 8];
} BtlReplayData;


typedef struct BtlReplayRec {
                  BtlReplayData data;
                  s32 flags;
} BtlReplayRec;

typedef struct BtlReplay {
                  BattleSetup setup;
                  BtlReplayData data;
                  s32 flags;
                  s32 active;
                  s32 loaded;
                  s32 unk1ABA4;
} BtlReplay;

extern BtlReplay gBattleReplay;
extern s16 gBattleTimeLimitTbl[8];

void BattleResult_CountFrame(void);
void BattleResult_Stub1291B8(void);
void BattleResult_Finish(void);
s32 BattleResult_GetFlags(void);
s32 BattleResult_GetReason(void);
u64 BattleResult_GetEventSummary(void);
BattleResult *BattleResult_GetPtr(void);
s32 BtlClock_ToSeconds(BtlClock *clock);

void BtlEvent_RaiseTimeEvents(void);
void BtlEvent_UpdateRequests(void);
void BtlEventSet_Rotate(BattleEventSet *set);
void BtlEvent_SetBit(u64 *bits, s32 n);
s32 BtlEventSet_IsNew(BattleEventSet *set, s32 n);
s32 BtlEventSet_WasRaised(BattleEventSet *set, s32 n);
void BtlEvent_ClearAll(void);
void BtlEvent_Reset(void);
void BtlEvent_Raise(s32 side, s32 ev);
s32 BtlEvent_IsNew(s32 side, s32 ev);
s32 BtlEvent_WasRaised(s32 side, s32 ev);
void BtlEvent_Update(void);
void BtlEvent_BeginInterrupt(void);
void BtlEvent_EndInterrupt(void);
void BtlEvent_SetWaitOff(s32 off);
s32 BtlEvent_IsWaitOff(void);

void BtlMember_ClampBonus(BattleMember *m, s32 wide);
void BtlMember_ApplyItems(BattleMember *m);
void BtlMember_Init(BattleMember *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, BattleItemSet *items);

void BattleSetup_FixForMode(void);
void BattleSetup_InitCharaBits(BattleCharaBits *dst, BattleCharaBits *src);
void BattleSetup_DefaultOptions(void);
void BattleSetup_Clear(void);
void BattleReplay_ClearDataFlag(void);
void BattleSetup_SetScript(s32 script);
void BattleSetup_SetOptions(s32 optA0, s32 optA1, s32 optB0, s32 optB1);
void BattleSetup_SetOption14(s32 val);
void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                         BattleCharaBits *bits);
void BattleSetup_SetMemberByItemIds(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                    f32 health, u32 *itemIds);
void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                           BattleItemSet *items);
void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                               BattleItemSet *items);
void BattleSetup_Finish(void);
void BattleSetup_FinishEx(s32 wide);

BtlReplay *BattleReplay_GetBuffer(s32 *size);
s32 BattleReplay_Load(BtlReplay *buf, s32 size);
s32 BattleReplay_IsActive(void);
s32 BattleReplay_IsLoaded(void);
BtlReplayRec *BattleReplay_GetData(void);
s32 BattleReplay_TestDataFlag(void);
void BattleReplay_SetActive(s32 active);

s32 Battle_GetHumanSide(void);
s32 Battle_GetOption14(void);
s32 Battle_GetScript(void);
s32 Battle_GetTimeLimit(void);
s32 Battle_IsTimeLimitOff(void);
s32 Battle_GetAnnouncer(void);
s32 Battle_GetBgm(void);
s32 Battle_GetStartStage(void);
s32 Battle_GetStage(void);
void Battle_SetBgm(s32 bgm);
void Battle_SetStartStage(s32 stage);
void Battle_SetStage(s32 stage);
s32 Battle_IsStageChanged(void);
void Battle_ResetStage(void);
s32 Battle_GetRuleUnk10(void);

s32 BattleSide_GetOptionA(s32 side);
s32 BattleSide_GetOptionB(s32 side);
s32 BattleSide_GetPad(s32 side);
s32 BattleSide_GetControl(s32 side);
s32 BattleSide_IsCpu(s32 side);
s32 BattleSide_GetUnk200(s32 side);
s32 BattleSide_GetUnk1FC(s32 side);
s32 BattleSide_GetStartChara(s32 side);
s32 BattleSide_GetStartCostume(s32 side);
s32 BattleSide_GetStartVariant(s32 side);
s32 BattleSide_GetChara(s32 side);
void BattleSide_SetChara(s32 side, s32 chara);
s32 BattleSide_IsCharaChanged(s32 side);
void BattleSide_ResetChara(s32 side);
s32 BattleSide_GetMemberChara(s32 side, s32 idx);
s32 BattleSide_GetMemberCostume(s32 side, s32 idx);
s32 BattleSide_GetMemberVariant(s32 side, s32 idx);
s32 BattleSide_GetMemberCount(s32 side);
s32 BattleSide_GetObjId(s32 side);
s32 BattleSide_GetModelSlot(s32 side);
void BattleSide_SetObjId(s32 side, s32 objId);
void BattleSide_SetModelSlot(s32 side, s32 slot);
void BattleSide_SetForm(s32 side, s32 chara, s32 costume, s32 variant);
s32 BattleSide_IsFormChanged(s32 side);
BattleMember *BattleSide_GetMember(s32 side, s32 idx);
void BattleSide_SetMemberItems(s32 side, s32 idx, BattleItemSet *items);
s32 BattleSide_IsCharaUsable(s32 side, s32 chara);
# 10 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2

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
# 7 "include/battle/btl_seq.h" 2
# 44 "include/battle/btl_seq.h"
enum {
    BTL_SEQ_STAGE_INTRO = 0,
    BTL_SEQ_INTRO_TALK = 1,
    BTL_SEQ_READY = 2,
    BTL_SEQ_FIGHT = 3,
    BTL_SEQ_FINISH = 4,
    BTL_SEQ_WIN_TALK = 5,
    BTL_SEQ_END = 6,
    BTL_SEQ_STATE_COUNT = 7,
    BTL_SEQ_EXIT = 99
};


typedef s32 (* __ptr32 __uptr BtlSeqFunc)(void *ctx);

typedef s32 (* __ptr32 __uptr BtlSeqPollFunc)(void);


typedef struct BtlSeqState {
               BtlSeqFunc enter;
               BtlSeqFunc preUpdate;
               BtlSeqFunc update;
               BtlSeqFunc exit;
               BtlSeqFunc extra;
               BtlSeqPollFunc poll;
} BtlSeqState;


typedef Ramp BtlSeqTimer;


typedef struct BtlSeqWaitCtx {
               BtlSeqPollFunc poll;
               s32 step;
               BtlSeqTimer timer;
} BtlSeqWaitCtx;


typedef struct BtlSeqTalkCtx {
               BtlSeqPollFunc poll;
               s32 step;
               s32 side[2];
               s32 line[2];
               s32 chara[2];
               BtlSeqTimer timer;
               s32 skip;
} BtlSeqTalkCtx;

typedef struct BtlSeq {
                s32 state;
                union {
        BtlSeqPollFunc poll;
        BtlSeqWaitCtx wait;
        BtlSeqTalkCtx talk;
        u8 raw[0x100];
    } ctx;
                BtlSeqState * __ptr32 __uptr table;
                BtlClock clock;
                BtlClock subClock;
                s32 endCheckOff;
} BtlSeq;

extern BtlSeq * __ptr32 __uptr gBtlSeq;
extern BtlSeqState gBtlSeqTblDefault[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode1[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode5to7[BTL_SEQ_STATE_COUNT];

s32 BtlSeq_FirstState(BtlSeqState *table);
s32 BtlSeq_Call(BtlSeqFunc func, s32 state);
s32 BtlSeq_Reset(void);
s32 BtlSeq_Init(void);
void BtlSeq_Term(void);
s32 BtlSeq_PreUpdate(void);
s32 BtlSeq_Update(void);
BtlClock *BtlSeq_GetClock(void);
BtlClock *BtlSeq_GetSubClock(void);
s32 BtlSeq_GetState(void);
s32 BtlSeq_IsFighting(void);
s32 BtlSeq_IsFinish(void);
s32 BtlSeq_CallExtra(void);
void BtlSeq_SetEndCheckOff(s32 off);
s32 BtlSeq_GetEndCheckOff(void);
void BtlClock_Clear(BtlClock *clock);
s32 BtlClock_Tick(BtlClock *clock);
void BtlSeq_ResetClocks(void);
s32 BtlSeq_TickClocks(void);
void BtlSeq_ResetSubClock(void);
s32 BtlSeq_GetTimeLeft(void);
void BtlSeq_StopTalk(void);
s32 BtlSeq_CheckBattleEnd(void);







typedef struct BtlTextList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlTextList;


typedef struct BtlTextWork {
               u8 unk0[0xC];
               s32 side;
               s32 unk10;
               s32 unk14;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlTextList list[2];
} BtlTextWork;

void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part);
void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit);
s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1);
void BtlText_CountEntries(void);
u16 *BtlText_FindEntry(s32 n);
void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);
# 11 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 12 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 13 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 14 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 15 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 16 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 17 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 27 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
# 1 "port/include/port_fighters.h" 1
# 19 "port/include/port_fighters.h"
int Port_FightExtras(void);
int Port_FightChara(int k);
int Port_FightCostume(int k);
int Port_FightTeam(int k);
int Port_FightLevel(int k);
int Port_FightMember(int k);
int Port_FightRoster(void);



extern int gPortExtraSlot[(16 - 2)], gPortExtraObj[(16 - 2)];
extern int gPortExtraObjs;
# 28 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 29 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "port/include/mod_select.h" 1
# 14 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[302],formDisabled[7];
 int roster[302];
 int forms[7];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
 int potara_available, potara_red, potara_bars, potara_draft;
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
  if(s->pick[i].chara<0||s->pick[i].chara>=330||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=330||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 30 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "port/include/mod_achievements.h" 1



typedef uint64_t MaBits;
# 22 "port/include/mod_achievements.h"
enum { MA_HISTORY_FIRST=18, MA_HISTORY_LAST=25, MA_KAME_ALTERNATIVE=30, MA_ALLIANCE_ALTERNATIVE=31,
       MA_GOHAN_ALTERNATIVE=32, MA_NAPPA_ALTERNATIVE=33, MA_VEGETA_ALTERNATIVE=34 };
static inline int MA_IsHistory(int index){return (index>=MA_HISTORY_FIRST&&index<=MA_HISTORY_LAST)||(index>=MA_KAME_ALTERNATIVE&&index<=MA_VEGETA_ALTERNATIVE);}
static inline int MA_Group(int id){return id>=35?2:MA_IsHistory(id)?0:1;}
static inline int MA_GroupStart(int group){return group==0?MA_HISTORY_FIRST:group==1?0:35;}
enum {MA_BRONZE,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_RANK_COUNT};
int Port_AchievementRank(int index);

unsigned Port_AchievementEvaluate(const int *ids,const int *teams,const int *pads,int count,int winner,int finalForm,int flags,int reason,int eligible);
void Port_AchievementSubmit(unsigned bits);
void Port_AchievementSubmitId(int id);

MaBits Port_AchievementUpdate(void);
MaBits Port_AchievementMask(void);
int Port_AchievementSaveOk(void);
unsigned Port_AchievementSaveEpoch(void);
# 31 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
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
# 32 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2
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
# 33 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c" 2

static s32 Port_BattleVoiceFile(s32 chara){

 extern int Port_TestRoster(int,int),Port_TestDemoMode(void);
 extern void Port_Dbg3(const char*,int,int,int,int);
 int original=gSaveData->flags&1;

 s32 language=(gSaveData->flags&1)!=0;
 Port_Dbg3("DF language chara old new bank",chara,original,language,chara+(language?0xC7B:0xBDA));

 if(chara==301)return Port_Beta8VoiceFileId(chara,language);
 if(chara>160){
  s32 stock=Port_Beta8StockAlias(chara);
  if(chara==592 && stock==174){
   extern int Port_VoiceDonorOverride(int);
   stock=Port_VoiceDonorOverride(chara);
   if(stock<0 || stock>160)stock=0;
  }
  if(stock>=0)chara=stock;
  else {s32 file=Port_Beta8VoiceFileId(chara,language);if(file>=0)return file;chara=0;}
 }
 if(chara<0)chara=0;
 return chara+(language?0xC7B:0xBDA);
}

static s32 Port_BattleMemberFile(s32 chara,s32 side){
 s32 mapped=Port_Beta8MemberFileId(chara,side);
 s32 stock;
 if(mapped>=0)return mapped;
 stock=Port_Beta8StockAlias(chara);
 if(stock>=0)chara=stock;
 else if(chara<0||chara>160)chara=0;
 if(chara<0||chara>160){
    mapped=Port_Beta8MemberFileId(chara,side);
    if(mapped>=0)return mapped;
    chara=0;
 }
 return chara*2+side+8;
}
extern int Port_ExtraSetup(int mode, int members0, int members1, int split, int replay, int script);
extern int Port_ExtraAdd(int side, int index, int chara, int costume, int level);
extern void Port_ExtraDone(void);
extern int Port_TestRoster(int side, int index);
extern int Port_TestDemoMode(void);
extern void Port_TargetReset(void);
static u8 sPortExtraScene[(16 - 2)];
static s32 sPortExtraAsked;
static void Port_LoadExtras(void);
static s32 Port_LoadExtraFiles(void);




typedef struct PortFighterForm {
    s32 chara, costume, variant;
    s32 startChara, startCostume, startVariant;
    s32 whole;
} PortFighterForm;
static PortFighterForm sPortFighter[16];
extern s32 BtlChar_GetCount(void);
extern s32 Port_FighterObjId(s32 i);
extern s32 Port_ResReload(s32 number, s32 model, s32 anim0, s32 anim1);
extern s32 Port_ResRequest(s32 model, s32 anim0, s32 anim1);
extern s32 Port_ResCommit(s32 number);
extern void Port_ResReleaseOld(s32 number);
extern void Port_ResCommitAll(void);
extern s32 Port_ResModelFile(s32 number);
extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
extern int Port_HeapFree(int *largest);

static s32 Port_FighterSlot(s32 i) {
    return i >= 2 && i < 2 + Port_FightExtras() ? gPortExtraSlot[i - 2] : -1;
}

static s32 Port_LoadFighters(void) {
    return gPortExtraObjs > 0 ? BtlChar_GetCount() : 2;
}

static s32 Port_LoadObj(s32 i) {
    return i >= 2 ? Port_FighterObjId(i) : BattleSide_GetObjId(i);
}
# 134 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
extern void *memset(void *dst, s32 c, u32 n);
extern void *memcpy(void *dst, const void *src, u32 n);
extern s32 Port_Rand(void);

extern BtlJobPool gBtlJobPool;
extern s32 gBtlLoadHandle;
extern s32 gBtlLoadObj;





extern void Fade_Start(s32 idx, s32 dir, f32 seconds);
extern s32 Fade_IsDone(s32 idx);
extern void Snd_LoadBank(s32 mask, void *data, s32 arg);
extern void Snd_UnloadBank(s32 mask);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern s32 BtlObj_Get(s32 id);


extern void Snd_Reset(void);
extern void Snd_ReloadBank(s32 mask, void *data, s32 arg);
extern s32 Snd_IsUploadDone(void);

extern void BtlScene_FreeChar(s32 side);
extern void BtlScene_CreateChar(s32 side);


extern void StgModel_InitStage(void);
extern void EftStage_Recreate(void);
extern void EftStage_ResetAll(void);
extern void EftBurst_Start(void);
extern s32 EftBurst_IsBusy(void);
extern void EftBurst_End(void);
extern void StgNav_Rebind(void);
extern void BtlStage_Term(void);
extern void StgFx_SetDisabled(s32 arg);
extern void StgFx_Reset(void);


extern void BtlAiMgr_ResetSide(s32 side);
extern void BtlChars_OnModelLoaded(s32 side);
extern void BtlChars_OnStageLoaded(void);
extern s32 BtlChange_IsPendingType0(s32 side);
extern s32 BtlChange_IsPendingType1(s32 side);
extern void BtlChange_GetArgs(s32 *a, s32 *b, s32 *c, s32 *d, s32 *e, s32 *f, s32 *g);
extern void BtlChange_NotifyTaken(void);
extern void BtlChange_NotifyLoaded(void);
extern s32 BtlChange_IsReady(void);
extern void BtlCtrl_AttachPartner(s32 side, s32 handle, s32 obj);
extern s32 BtlSide_GetActiveMember(s32 side);
extern s32 BtlCtrl_IsSwitching(s32 side);


extern s32 BtlObj_Create(s32 slot, s32 model, s32 arg);
extern s32 BtlObj_CreateChara(s32 id);
extern void BtlObj_Rebind(s32 objId, s32 id);
extern s32 BtlObj_RequestCharaModel(s32 side, s32 chara, s32 costume, s32 variant);
extern void BtlRes_CommitReloadEx(void);
extern void BtlObj_Init(s32 arg);
extern void BtlObj_Term(void);
extern s32 BtlRes_Request(s32 arg, s32 file, s32 file8, s32 file9);
extern s32 BtlRes_GetSlot(s32 handle);
extern void BtlRes_Reload(s32 id, s32 file, s32 file8, s32 file9);
extern void BtlRes_CommitReload2(void);
extern void BtlObjAnim_PlayAuto(s32 obj, s32 arg, s32 arg2);
extern void BtlObjAnim_PlayModel(s32 obj, s32 arg, s32 arg2);


extern void Gsc_InitDefault(s32 *tbl);
extern void Gsc_Exit(void);
extern s32 Gsc_LoadFile(void *data);
extern void Gsc_UnloadFile(s32 script);
extern s32 Gsc_StartMain(s32 script);
extern void Gsc_RunAction(s32 script, s32 arg);
extern void BtlScript_Init(void);
extern void BtlScript_Nop(void);
extern void BtlScript_ScanEvents(s32 script);
extern void BtlScript_Restart(void);
extern void BtlScript_Free(void);




BtlJobPool *BtlJob_GetPool(void) {
    return &gBtlJobPool;
}


void BtlJob_InitPool(void) {
    BtlJobPool * __ptr32 __uptr pool = BtlJob_GetPool();
    s32 i;

    memset(pool, 0, sizeof(BtlJobPool));
    for (i = 0; i < 8; i++) {
        SList_PushFront(&pool->free, &pool->jobs[i].node);
    }
}


BtlJob *BtlJob_Alloc(void) {
    BtlJob * __ptr32 __uptr job = (BtlJob * __ptr32 __uptr )SList_PopFront(&BtlJob_GetPool()->free);

    if (job == 0) {
        return 0;
    }
    memset(job, 0, sizeof(BtlJob));
    return job;
}


s32 BtlJob_Free(BtlJob *job) {
    BtlJobPool * __ptr32 __uptr pool = BtlJob_GetPool();

    if (job != 0) {
        SList_PushFront(&pool->free, &job->node);
        return 1;
    }
    return 0;
}


s32 BtlJob_GetFreeCount(void) {
    return SList_GetCount(&BtlJob_GetPool()->free);
}


void BtlLoad_BeginStageSwap(void) {
    EftStage_ResetAll();
    BtlStage_Term();
    StgFx_SetDisabled(1);
}


void BtlLoad_EndStageSwap(void) {
    StgModel_InitStage();
    BtlChars_OnStageLoaded();
    StgNav_Rebind();
    EftStage_Recreate();
    StgFx_Reset();
}


s32 BtlLoad_StepStageReload(BtlJob *job) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));
    s32 id;

    switch (job->state) {
    case 0:
        Battle_GetWork()->flags |= 0x2000;
        job->state++;
        break;
    case 1:
        BtlLoad_BeginStageSwap();



        if (Port_IsAddedStage(Battle_GetStage())) {
            id = (Port_IsAddedStage(Battle_GetStage()) ? (0xD48 + 70000 + ((Battle_GetStage()) - 0x2A)) : ((Battle_GetStage()) + 1142));
        } else

        if (Battle_IsSplitScreen()) {
            {int map=Battle_GetStage(); id=map+((map>=35 && map<=38)?1142:1204);}
        } else {
            id = ((Battle_GetStage()) + 1142);
        }
        res->stage = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, res->stage, res->stageSize);
        res->bank = ({ __auto_type __r2l1 = (res->bankSize); __auto_type __r2l2 = (res->bank); __auto_type __r2l3 = ((((Port_IsAddedStage(Battle_GetStage()) || (Battle_GetStage()) >= 35) ? 0 : (Battle_GetStage())) + 0x14E)); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l3, __r2l2, __r2l1); });
        job->state++;
        return 0;
    case 2:
        if (!File_UpdateRequests()) {
            return 0;
        }
        Snd_ReloadBank(8, res->bank, 0);
        job->state++;
        break;
    case 3:
        if (Battle_GetWork()->flags & 0x100) {
            return 0;
        }
        Battle_GetWork()->flags &= ~0x2000;
        BtlLoad_EndStageSwap();
        BtlJob_Free(job);
        return 1;
    default:
        return 1;
    }
    return 0;
}


s32 BtlLoad_StepStageChange(BtlJob *job) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));

    switch (job->state) {
    case 0:
        Battle_GetWork()->flags |= 0x2000;
        job->state++;
        break;
    case 1:
        if (job->kind == 3) {
            res->transition = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(0x1BF, 0, 0);
        } else {
            res->transition = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(0x1C0, 0, 0);
        }
        BtlLoad_BeginStageSwap();
        job->state++;
        break;
    case 2:
        if (!File_UpdateRequests()) {
            return 0;
        }
        job->state++;
        break;
    case 3:
        if (Battle_GetWork()->flags & 0x100) {
            return 0;
        }
        EftBurst_Start();
        job->state++;
        return 0;
    case 4:
        res->stage = ({ __auto_type __r2l4 = (res->stageSize); __auto_type __r2l5 = (res->stage); __auto_type __r2l6 = ((Port_IsAddedStage(Battle_GetStage()) ? (0xD48 + 70000 + ((Battle_GetStage()) - 0x2A)) : ((Battle_GetStage()) + 1142))); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l6, __r2l5, __r2l4); });
        res->bank = ({ __auto_type __r2l7 = (res->bankSize); __auto_type __r2l8 = (res->bank); __auto_type __r2l9 = ((((Port_IsAddedStage(Battle_GetStage()) || (Battle_GetStage()) >= 35) ? 0 : (Battle_GetStage())) + 0x14E)); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l9, __r2l8, __r2l7); });
        job->state++;
        return 0;
    case 5:
        if (!File_UpdateRequests()) {
            return 0;
        }
        Snd_ReloadBank(8, res->bank, 0);
        job->state++;

    case 6:
        if (Battle_GetWork()->flags & 0x100) {
            return 0;
        }
        if (EftBurst_IsBusy()) {
            return 0;
        }
        Fade_Start(2, 0, 0x800000p-23f);
        job->state++;
        break;
    case 7:
        if (Fade_IsDone(2)) {
            EftBurst_End();
            job->state++;
        }
        break;
    case 8:
        if (Battle_GetWork()->flags & 0x100) {
            return 0;
        }
        Battle_GetWork()->flags &= ~0x2000;
        BtlLoad_EndStageSwap();
        if (res->transition != 0) {
            Heap_Free(res->transition);
            res->transition = 0;
        }
        job->state++;
        break;
    case 9:
        Fade_Start(2, 1, 0x800000p-23f);
        BtlJob_Free(job);
        return 1;
    default:
        return 1;
    }
    return 0;
}


s32 BtlLoad_StepObject(BtlJob *job) {
    s32 id;
    s32 ready;

    switch (job->state) {
    case 0:
        Battle_GetWork()->flags |= 0x1000;
        id = job->chara + 0xC1C;
        if (job->chara < 0x100) {
            if (job->unk1C != 0) {
                id = job->chara * 10 + job->animChara + (0x590 + 4);
            } else {
                id = job->chara * 10 + job->animChara + 0x590;
            }
        }

        if(job->kind==2){
            extern int Port_StorySbcObject(int,int);


            if(job->modelOnly < 1 && !Port_StorySbcObject(job->side,job->chara)){
                s32 bundle=Port_Beta8FileId(job->chara,job->animChara,job->unk1C!=0,0);
                if(bundle>=0)id=bundle;
            }
            if (job->modelOnly == 2 && job->chara == 274) {
                extern int Port_FilePath(int, int, const char *, char *, int);
                char path[512];



                if (Port_FilePath(3, 6990, 0, path, sizeof(path))) {
                    id = 0x43001B4E;
                }
            }
            if(Port_StorySbcObject(job->side,job->chara)){
                extern char*getenv(const char*);

                if(getenv("BT3_STORY_SBC_REFERENCE"))id=0x43001500;
            }
            if(job->chara==279){extern void Port_Dbg3(const char*,int,int,int,int);({ __auto_type __r2l10 = (Port_StorySbcObject(job->side,job->chara)); __auto_type __r2l11 = (id); __auto_type __r2l12 = (job->chara); __auto_type __r2l13 = (job->side); __auto_type __r2l14 = ("story auxiliary resource"); Port_Dbg3(__r2l14, __r2l13, __r2l12, __r2l11, __r2l10); });}
        }

        gBtlLoadHandle = BtlRes_Request(0, id, -1, -1);
        job->state++;
        return 0;
    case 1:
        if (!File_UpdateRequests()) {
            return 0;
        }
        switch (job->kind) {
        case 0:
            break;
        case 2:
            BtlChange_NotifyLoaded();
            break;
        }
        job->state++;
        break;
    case 2:
        ready = 1;
        if (Battle_GetWork()->flags & 0x100) {
            return 0;
        }
        switch (job->kind) {
        case 0:
            break;
        case 2:
            ready = BtlChange_IsReady();
            break;
        }
        if (!ready) {
            return 0;
        }
        switch (job->kind) {
        case 0:
            gBtlLoadObj = ({ __auto_type __r2l15 = (BtlRes_GetSlot(gBtlLoadHandle)); BtlObj_Create(2, __r2l15, 1); });
            ({ __auto_type __r2l16 = (BtlObj_Get(gBtlLoadObj)); BtlObjAnim_PlayModel(__r2l16, 0, 2); });
            break;
        case 2:
            gBtlLoadObj = ({ __auto_type __r2l17 = (BtlRes_GetSlot(gBtlLoadHandle)); __auto_type __r2l18 = (job->costume); BtlObj_Create(__r2l18, __r2l17, 1); });
            if (gBtlLoadObj >= 0) {


                BtlCtrl_AttachPartner(job->side, gBtlLoadHandle, gBtlLoadObj);
            }
            break;
        }
        Battle_GetWork()->flags &= ~0x1000;
        BtlJob_Free(job);
        return 1;
    default:
        return 1;
    }
    return 0;
}


s32 BtlLoad_StepChara(BtlJob *job) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));
    s32 model;
    s32 voice;
    s32 file8;
    s32 file9;
    s32 member;
    s32 ready;
    BattleMember * __ptr32 __uptr m;

    switch (job->state) {
    case 0:
        model=job->chara*10+job->costume+0x590 +(job->variant!=0?4:0);

        model=Port_Beta8ResolveFile(job->chara,job->costume,job->variant!=0,0,model);


        if(job->chara==22&&job->costume==0&&job->variant&&Port_StoryChapter()==6)
            model=Port_Beta8ResolveFile(23,0,1,0,model);


        if (job->side >= 2) {




            s32 largest = 0;
            s32 all;
            file8 = job->modelOnly == 0
                        ? Port_Beta8ResolveFile(job->animChara,job->costume,job->variant!=0,1,job->animChara*10+0x590 +8)
                        : -1;
            file9 = job->modelOnly == 0
                        ? Port_Beta8ResolveFile(job->unk1C,job->costume,job->variant!=0,2,job->unk1C*10+0x590 +9)
                        : -1;
            sPortFighter[job->side].whole = ({ __auto_type __r2l19 = (file9); __auto_type __r2l20 = (file8); __auto_type __r2l21 = (model); __auto_type __r2l22 = (Port_FighterSlot(job->side)); Port_ResReload(__r2l22, __r2l21, __r2l20, __r2l19); });
            all = Port_HeapFree(&largest);
            Port_Dbg3("fighter change, files asked: fighter / model / animations / given the memory", job->side, model, file8, sPortFighter[job->side].whole);
            Port_Dbg3("fighter change: the heap free in all, bytes / its largest block", job->side, all, largest, 0);
        } else

        if (job->modelOnly == 0) {
            file8=job->animChara*10+0x590 +8;
            file9=job->unk1C*10+0x590 +9;

            file8=Port_Beta8ResolveFile(job->animChara,job->costume,job->variant!=0,1,file8);
            file9=Port_Beta8ResolveFile(job->unk1C,job->costume,job->variant!=0,2,file9);

            voice = Port_BattleVoiceFile(job->voiceChara);
            ({ __auto_type __r2l23 = (file9); __auto_type __r2l24 = (file8); __auto_type __r2l25 = (model); __auto_type __r2l26 = (BattleSide_GetModelSlot(job->side)); BtlRes_Reload(__r2l26, __r2l25, __r2l24, __r2l23); });
            res->bank = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(voice, res->bank, res->bankSize);
            if (!BtlCtrl_IsSwitching(job->side)) {
                BattleMember * __ptr32 __uptr next;

                member = 0;
                if (job->initial == 0) {
                    member = BtlSide_GetActiveMember(job->side);
                }
                next = BattleSide_GetMember(job->side, member);
                next->buf[1] = ({ __auto_type __r2l27 = (next->buf[1]); __auto_type __r2l28 = (Port_BattleMemberFile(job->chara,job->side)); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l28, __r2l27, 0x1000); });
            }
        } else {
            ({ __auto_type __r2l29 = (model); __auto_type __r2l30 = (BattleSide_GetModelSlot(job->side)); BtlRes_Reload(__r2l30, __r2l29, -1, -1); });
        }
        Battle_GetWork()->flags |= 0x800;
        job->state++;
        break;
    case 1:
        if (!File_UpdateRequests()) {
            return 0;
        }
        switch (job->kind) {
        case 0:
            break;
        case 1:
            BtlChange_NotifyLoaded();
            break;
        }
        job->state++;
        break;
    case 2:
        ready = 1;
        switch (job->kind) {
        case 0:
            break;
        case 1:
            ready = BtlChange_IsReady();
            break;
        }
        if (!ready) {
            break;
        }
        job->state++;

        if (job->side >= 2) {




            s32 obj = Port_LoadObj(job->side);
            s32 slot = Port_FighterSlot(job->side);
            s32 got = Port_ResCommit(slot);

            BtlObj_Rebind(obj, slot);
            switch (job->kind) {
            case 0:
                ({ __auto_type __r2l31 = (BtlObj_Get(obj)); BtlObjAnim_PlayAuto(__r2l31, 0, 2); });
                break;
            case 1:
                BtlChars_OnModelLoaded(job->side);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-bind-done");}


                break;
            }
            if (job->modelOnly == 0) {
                BtlAiMgr_ResetSide(job->side);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-ai-done");}




                BtlScene_FreeChar(obj);
                BtlScene_CreateChar(obj);
                sPortExtraScene[job->side - 2] = 1;
            }







            ({ __auto_type __r2l32 = (got); __auto_type __r2l33 = (job->modelOnly); __auto_type __r2l34 = (Port_ResModelFile(slot)); __auto_type __r2l35 = (job->side); __auto_type __r2l36 = ("fighter change, bound: fighter / model file of its slot now / only the model / new files"); Port_Dbg3(__r2l36, __r2l35, __r2l34, __r2l33, __r2l32); });
            BtlJob_Free(job);
            Battle_GetWork()->flags &= ~0x800;
            return 1;
        }

        BtlRes_CommitReload2();
        if (job->modelOnly == 0) {
            if (job->side == 0) {
                Snd_ReloadBank(0x10, res->bank, 0);
            } else {
                Snd_ReloadBank(0x20, res->bank, 0);
            }
        }
        ({ __auto_type __r2l37 = (BattleSide_GetModelSlot(job->side)); __auto_type __r2l38 = (BattleSide_GetObjId(job->side)); BtlObj_Rebind(__r2l38, __r2l37); });
        switch (job->kind) {
        case 0:
            ({ __auto_type __r2l39 = (BtlObj_Get(BattleSide_GetObjId(job->side))); BtlObjAnim_PlayAuto(__r2l39, 0, 2); });
            break;
        case 1:
            BtlChars_OnModelLoaded(job->side);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-bind-done");}


            break;
        }
        if (job->modelOnly == 0) {
            BtlAiMgr_ResetSide(job->side);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-ai-done");}




            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-fx-begin");}

BtlScene_CreateChar(job->side);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-fx-done");}





            if (job->side == 1) {
                s32 k;

                for (k = 0; k < gPortExtraObjs; k++) {
                    if (!sPortExtraScene[k]) {
                        BtlScene_CreateChar(gPortExtraObj[k]);
                        BtlAiMgr_ResetSide(gPortExtraObj[k]);
                        sPortExtraScene[k] = 1;
                    }
                }
            }

            if (!BtlCtrl_IsSwitching(job->side)) {
                m = ({ __auto_type __r2l40 = (BtlSide_GetActiveMember(job->side)); __auto_type __r2l41 = (job->side); BattleSide_GetMember(__r2l41, __r2l40); });
                if (m != 0) {


            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-member-begin");}

Res_RelocateOffsets(&m->buf[1], m->buf[1], m->buf[1]);

            {extern void Port_FusionReloadCheckpoint(int,const char*);Port_FusionReloadCheckpoint(job->side,"load-member-done");}


                    m->data = m->buf[1];
                }
            }
        }
        BtlJob_Free(job);
        Battle_GetWork()->flags &= ~0x800;
        return 1;
    default:
        return 1;
    }
    return 0;
}


static s32 BtlLoad_StepInitialOnce(BtlJob *job) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));
    BattleMember * __ptr32 __uptr m;
    BattleEvents * __ptr32 __uptr ev;
    s32 side;
    s32 i;
    s32 id;

    switch (job->state) {
    case 0:

        Port_LoadExtras();

        res->sndCommon = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(0x14A, 0, 0);
        res->sndStage = ({ __auto_type __r2l42 = ((((Port_IsAddedStage(Battle_GetStartStage()) || (Battle_GetStartStage()) >= 35) ? 0 : (Battle_GetStartStage())) + 0x14E)); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l42, 0, 0); });
        res->sndChara[0] = ({ __auto_type __r2l43 = (Port_BattleVoiceFile(BattleSide_GetStartChara(0))); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l43, 0, 0); });
        res->sndChara[1] = ({ __auto_type __r2l44 = (Port_BattleVoiceFile(BattleSide_GetStartChara(1))); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l44, 0, 0); });
        job->state++;
        return 0;
    case 1:
        if (!File_UpdateRequests()) {
            return 0;
        }
        job->state++;

    case 2:
        Snd_LoadBank(4, res->sndCommon, 0);
        Snd_LoadBank(8, res->sndStage, 0);
        Snd_LoadBank(0x10, res->sndChara[0], 0);
        Snd_LoadBank(0x20, res->sndChara[1], 0);
        job->state++;
        break;
    case 3:
        if (!Snd_IsUploadDone()) {
            break;
        }
        Heap_Free(res->sndCommon);
        res->sndCommon = 0;
        Heap_Free(res->sndStage);
        res->sndStage = 0;
        Heap_Free(res->sndChara[0]);
        res->sndChara[0] = 0;
        Heap_Free(res->sndChara[1]);
        res->sndChara[1] = 0;
        job->state++;
        break;
    case 4:
        ({ __auto_type __r2l133 = (({ __auto_type __r2l45 = (BattleSide_GetStartVariant(0)); __auto_type __r2l46 = (BattleSide_GetStartCostume(0)); __auto_type __r2l47 = (BattleSide_GetStartChara(0)); BtlObj_RequestCharaModel(0, __r2l47, __r2l46, __r2l45); })); BattleSide_SetModelSlot(0, __r2l133); });
        ({ __auto_type __r2l134 = (({ __auto_type __r2l48 = (BattleSide_GetStartVariant(1)); __auto_type __r2l49 = (BattleSide_GetStartCostume(1)); __auto_type __r2l50 = (BattleSide_GetStartChara(1)); BtlObj_RequestCharaModel(1, __r2l50, __r2l49, __r2l48); })); BattleSide_SetModelSlot(1, __r2l134); });



        for (i = 0; i < (16 - 2); i++) {
            gPortExtraSlot[i] = gPortExtraObj[i] = -1;
            sPortExtraScene[i] = 0;
        }
        gPortExtraObjs = 0;
        sPortExtraAsked = 0;
        Port_TargetReset();


        {


            extern int Port_StageBufSize(void);
            res->stageSize = Port_StageBufSize();
        }




        {



            extern unsigned Port_GameBigAlloc(int size);
            res->stage = 0;
            if (res->stageSize > 0x6CB800) {
                res->stage = (void * __ptr32 __uptr )Port_GameBigAlloc(res->stageSize);
            }
            if (res->stage == 0) {
                res->stage = Heap_Alloc(res->stageSize, 0x40, 0, 2);
            }
        }



        memset(res->stage, 0, res->stageSize);
        res->bankSize = 0x90800;
        res->bank = Heap_Alloc(res->bankSize, 0x40, 0, 2);
        memset(res->bank, 0, res->bankSize);
        for (side = 0; side < 2; side++) {
            for (i = 0; i < 5; i++) {
                m = BattleSide_GetMember(side, i);
                m->buf[0] = Heap_Alloc(0x1000, 0x40, 0, 2);
                m->buf[1] = Heap_Alloc(0x1000, 0x40, 0, 2);
                m->data = m->buf[0];
                memset(m->buf[0], 0, 0x1000);
                memset(m->buf[1], 0, 0x1000);
            }
        }



        if (Port_IsAddedStage(Battle_GetStartStage())) {
            id = (Port_IsAddedStage(Battle_GetStartStage()) ? (0xD48 + 70000 + ((Battle_GetStartStage()) - 0x2A)) : ((Battle_GetStartStage()) + 1142));
        } else

        if (Battle_IsSplitScreen()) {
            {int map=Battle_GetStartStage(); id=map+((map>=35 && map<=38)?1142:1204);}
        } else {
            id = ((Battle_GetStartStage()) + 1142);
        }
        res->stage = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(id, res->stage, res->stageSize);
        for (side = 0; side < 2; side++) {
            for (i = 0; (u32)i < (u32)BattleSide_GetMemberCount(side); i++) {
                m = BattleSide_GetMember(side, i);
                m->buf[0] = ({ __auto_type __r2l51 = (m->buf[0]); __auto_type __r2l52 = (Port_BattleMemberFile(m->chara,side)); ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(__r2l52, __r2l51, 0x1000); });
            }
        }
        res->unk8 = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(gProgress->unk0[0] + 6, 0, 0);
        job->state++;
        break;
    case 5:
        if (!File_UpdateRequests()) {
            return 0;
        }

        if (Port_LoadExtraFiles()) {
            return 0;
        }

        for (side = 0; side < 2; side++) {
            for (i = 0; (u32)i < (u32)BattleSide_GetMemberCount(side); i++) {
                m = BattleSide_GetMember(side, i);
                Res_RelocateOffsets(&m->buf[0], m->buf[0], m->buf[0]);
            }
        }
        BtlJob_Free(job);
        return 1;
    case 0x5A:
        res->script = ((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(s32, void *, s32))File_Request)))(job->kind + 0x1FF, 0, 0);
        job->state++;
        return 0;
    case 0x5B:
        if (!File_UpdateRequests()) {
            return 0;
        }
        ev = Battle_GetEventWork();
        ev->script = Gsc_LoadFile(res->script);
        Gsc_RunAction(ev->script, 1000);
        BtlScript_ScanEvents(ev->script);
        BtlScript_Nop();
        BattleSetup_Finish();
        job->state = 0;
        break;
    default:
        return 1;
    }
    return 0;
}


extern int Port_StoryActive(void);
extern int Port_StoryChapter(void);
extern unsigned Port_StoryPresentationClock(void);

s32 BtlLoad_StepInitial(BtlJob *job) {

 int ch=Port_StoryChapter(),n;
 if(Port_StoryActive()&&(ch==17||ch==18)){
  for(n=0;n<12;n++){
   int old=job->state;unsigned start=Port_StoryPresentationClock();
   int done=BtlLoad_StepInitialOnce(job);
   if(getenv("BT3_STORY_LOAD_TRACE"))({ __auto_type __r2l53 = (Port_StoryPresentationClock()-start); __auto_type __r2l54 = (done); __auto_type __r2l55 = (old); __auto_type __r2l56 = (ch); __auto_type __r2l57 = ("story load ch%d state%d done%d cost%u ms\n"); __auto_type __r2l58 = ((__acrt_iob_func(2))); fprintf(__r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53); });
   if(done)return done;
   if(job->state==old)return 0;
  }
  return 0;
 }

 return BtlLoad_StepInitialOnce(job);
}


s32 BtlLoad_RequestStageReload(s32 stage) {
    BtlJob * __ptr32 __uptr job;

    if ((Battle_GetWork()->flags & 0x800) || (Battle_GetWork()->flags & 0x1000) ||
        (Battle_GetWork()->flags & 0x2000) || Battle_GetStage() == stage) {
        return 0;
    }
    job = BtlJob_Alloc();
    memset(job, 0, sizeof(BtlJob));
    job->step = BtlLoad_StepStageReload;
    job->state = 0;
    job->kind = stage;
    Battle_SetStage(stage);
    Job_Push((Job * __ptr32 __uptr )job);
    return 1;
}


s32 BtlLoad_RequestStageChange(s32 stage) {
    BtlJob * __ptr32 __uptr job;

    if ((Battle_GetWork()->flags & 0x800) || (Battle_GetWork()->flags & 0x1000)) {
        return 0;
    }
    if ((Battle_GetWork()->flags & 0x2000) || (stage >= 0 && Battle_GetStage() == stage)) {
        return 0;
    }
    if (stage < 0) {
        return 0;
    }
    job = BtlJob_Alloc();
    memset(job, 0, sizeof(BtlJob));
    job->step = BtlLoad_StepStageChange;
    job->state = 0;
    job->kind = stage;
    Battle_SetStage(stage);
    Job_Push((Job * __ptr32 __uptr )job);
    Fade_Start(2, 1, 0x800000p-23f);
    return 1;
}


void BtlLoad_PollObjectRequest(void) {
    s32 id;
    s32 costume;
    s32 variant;
    s32 slot;
    s32 side;
    BtlJob * __ptr32 __uptr job;


    for (side = 0; side < Port_LoadFighters(); side++) {



        if (BtlChange_IsPendingType1(side)) {
            s32 nativeObject;
            BtlChange_GetArgs(&id, &costume, &variant, &nativeObject, 0, 0, &slot);
            job = BtlJob_Alloc();
            memset(job, 0, sizeof(BtlJob));
            job->step = BtlLoad_StepObject;
            job->side = side;
            job->kind = 2;
            job->costume = slot;
            job->chara = id;
            job->animChara = costume;
            job->unk1C = variant;
            job->modelOnly = nativeObject;
            Job_Push((Job * __ptr32 __uptr )job);
            BtlChange_NotifyTaken();
        }
    }
}


void BtlLoad_PollCharaRequest(void) {
    s32 chara;
    s32 costume;
    s32 variant;
    s32 animChara;
    s32 unk1C;
    s32 voiceChara;
    s32 side;
    s32 modelOnly;
    BtlJob * __ptr32 __uptr job;


    for (side = 0; side < Port_LoadFighters(); side++) {



        if (BtlChange_IsPendingType0(side)) {
            BtlChange_GetArgs(&chara, &costume, &variant, &animChara, &unk1C, &voiceChara, 0);
            if (animChara < 0 && unk1C < 0 && voiceChara < 0) {
                modelOnly = 1;
            } else {
                modelOnly = 0;
            }
            job = BtlJob_Alloc();
            memset(job, 0, sizeof(BtlJob));
            job->side = side;
            job->kind = 1;
            job->step = BtlLoad_StepChara;
            job->chara = chara;
            job->animChara = animChara;
            job->unk1C = unk1C;
            job->voiceChara = voiceChara;
            job->costume = costume;
            job->variant = variant;
            job->modelOnly = modelOnly;
            job->initial = 0;

            if (side >= 2) {


                if (modelOnly == 0) {
                    BtlScene_FreeChar(Port_LoadObj(side));
                }
                sPortFighter[side].chara = chara;
                sPortFighter[side].costume = costume;
                sPortFighter[side].variant = variant;
                Job_Push((Job * __ptr32 __uptr )job);
                BtlChange_NotifyTaken();
                continue;
            }

            if (modelOnly == 0) {
                BtlScene_FreeChar(side);
            }
            BattleSide_SetForm(job->side, job->chara, job->costume, job->variant);
            Job_Push((Job * __ptr32 __uptr )job);
            BtlChange_NotifyTaken();
        }
    }
}



static inline BattleSide *Side(s32 n);
static int Port_RematchModelMismatch(int chara,int costume,int variant,int slot){
 int expected;if(slot<0)return 0;expected=Port_Beta8ResolveFile(chara,costume,variant,0,chara*10+costume+0x590+(variant?4:0));return Port_ResModelFile(slot)!=expected;
}

void BtlLoad_Reload(void) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));
    s32 side;
    s32 i;
    s32 chara;
    s32 costume;
    s32 variant;
    BtlJob * __ptr32 __uptr job;
    BattleMember * __ptr32 __uptr m;

    if (res != 0 && res->transition != 0) {
        Battle_GetWork()->flags &= ~0x2000;
        Heap_Free(res->transition);
        res->transition = 0;
    }


    {MsPick original;int actor;for(actor=0;actor<Port_LoadFighters();actor++)if(Port_ModSelectPlan(&original,actor)){
      if(actor<2){Side(actor)->startForm.chara=original.chara;Side(actor)->startForm.costume=original.costume;Side(actor)->startForm.variant=0;Side(actor)->members[Side(actor)->lead].chara=original.chara;Side(actor)->members[Side(actor)->lead].costume=original.costume;}
      else {sPortFighter[actor].startChara=original.chara;sPortFighter[actor].startCostume=original.costume;sPortFighter[actor].startVariant=0;}
    }}

    BtlRes_CommitReloadEx();
    Job_Clear();
    BtlJob_InitPool();

    ({ __auto_type __r2l59 = (Battle_GetStartStage()); ((__typeof__(*(((s32 (* __ptr32 __uptr )(s32, s32))BtlLoad_RequestStageReload))) *)(((s32 (* __ptr32 __uptr )(s32, s32))BtlLoad_RequestStageReload)))(__r2l59, 0); });
    for (side = 0; side < 2; side++) {
        if (BattleSide_IsFormChanged(side)

 ||({ __auto_type __r2l60 = (BattleSide_GetModelSlot(side)); __auto_type __r2l61 = (BattleSide_GetStartVariant(side)); __auto_type __r2l62 = (BattleSide_GetStartCostume(side)); __auto_type __r2l63 = (BattleSide_GetStartChara(side)); Port_RematchModelMismatch(__r2l63, __r2l62, __r2l61, __r2l60); })

 ) {
            chara = BattleSide_GetStartChara(side);
            costume = BattleSide_GetStartCostume(side);
            variant = BattleSide_GetStartVariant(side);
            BattleSide_SetForm(side, chara, costume, variant);
            job = BtlJob_Alloc();



            if (job == 0) { Load_RunBlocking(); job = BtlJob_Alloc(); }

            memset(job, 0, sizeof(BtlJob));
            job->step = BtlLoad_StepChara;
            job->side = side;
            job->kind = 0;
            job->chara = chara;
            job->animChara = chara;
            job->unk1C = chara;
            job->voiceChara = chara;
            job->costume = costume;
            job->variant = variant;
            job->modelOnly = 0;
            job->initial = 1;
            BtlScene_FreeChar(side);

            if (side == 1) {
                for (i = 0; i < gPortExtraObjs; i++) {
                    if (sPortExtraScene[i]) {
                        BtlScene_FreeChar(gPortExtraObj[i]);
                        sPortExtraScene[i] = 0;
                    }
                }
            }

            Job_Push((Job * __ptr32 __uptr )job);
        } else {
            ({ __auto_type __r2l64 = (BattleSide_GetModelSlot(side)); __auto_type __r2l65 = (BattleSide_GetObjId(side)); BtlObj_Rebind(__r2l65, __r2l64); });
        }
    }




    Port_ResCommitAll();
    for (side = 2; side < Port_LoadFighters(); side++) {
        PortFighterForm * __ptr32 __uptr f = &sPortFighter[side];

        if (Port_FighterSlot(side) < 0) {
            continue;
        }
        ({ __auto_type __r2l66 = (Port_FighterSlot(side)); __auto_type __r2l67 = (Port_LoadObj(side)); BtlObj_Rebind(__r2l67, __r2l66); });
        Port_ResReleaseOld(Port_FighterSlot(side));
        if (f->chara != f->startChara || f->costume != f->startCostume || f->variant != f->startVariant || ({ __auto_type __r2l68 = (Port_FighterSlot(side)); __auto_type __r2l69 = (f->startVariant); __auto_type __r2l70 = (f->startCostume); __auto_type __r2l71 = (f->startChara); Port_RematchModelMismatch(__r2l71, __r2l70, __r2l69, __r2l68); })) {
            f->chara = f->startChara;
            f->costume = f->startCostume;
            f->variant = f->startVariant;
            job = BtlJob_Alloc();



            if (job == 0) { Load_RunBlocking(); job = BtlJob_Alloc(); }

            memset(job, 0, sizeof(BtlJob));
            job->step = BtlLoad_StepChara;
            job->side = side;
            job->kind = 0;
            job->chara = f->chara;
            job->animChara = f->chara;
            job->unk1C = f->chara;
            job->voiceChara = f->chara;
            job->costume = f->costume;
            job->variant = f->variant;
            job->modelOnly = 0;
            job->initial = 1;
            BtlScene_FreeChar(Port_LoadObj(side));
            Job_Push((Job * __ptr32 __uptr )job);
        }
    }

    if (BtlJob_GetFreeCount() != 8) {
        Load_RunBlocking();
    }
    for (side = 0; side < 2; side++) {
        for (i = 0; (u32)i < (u32)BattleSide_GetMemberCount(side); i++) {
            m = BattleSide_GetMember(side, i);
            m->data = m->buf[0];
        }
    }
}


void BtlLoad_PushInitialJob(void) {
    BtlJob * __ptr32 __uptr job;

    BtlJob_InitPool();
    job = BtlJob_Alloc();
    memset(job, 0, sizeof(BtlJob));
    job->step = BtlLoad_StepInitial;
    job->kind = Battle_GetScript();
    if (job->kind >= 0) {
        job->state = 0x5A;
    }
    Job_Push((Job * __ptr32 __uptr )job);
}


void BtlLoad_FreeAll(void) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x20));
    BattleEvents * __ptr32 __uptr ev = Battle_GetEventWork();
    BattleMember * __ptr32 __uptr m;
    s32 side;
    s32 i;

    if (Battle_GetMode() == 1) {
        Gsc_UnloadFile(ev->script);
        Heap_Free(res->script);
        res->script = 0;
    }
    for (side = 0; side < 2; side++) {
        for (i = 0; i < 5; i++) {
            m = BattleSide_GetMember(side, i);
            Heap_Free(m->buf[0]);
            m->buf[0] = 0;
            Heap_Free(m->buf[1]);
            m->buf[1] = 0;
        }
    }
    Heap_Free(res->bank);
    res->bank = 0;
    Heap_Free(res->unk8);
    res->unk8 = 0;
    Heap_Free(res->stage);
    res->stage = 0;
    if (res != 0 && res->transition != 0) {
        Battle_GetWork()->flags &= ~0x2000;
        Heap_Free(res->transition);
        res->transition = 0;
    }
    Snd_Reset();
    Snd_UnloadBank(4);
    Snd_UnloadBank(8);
    Snd_UnloadBank(0x10);
    Snd_UnloadBank(0x20);
}


void BattleResult_Clear(void) {
    ({ __auto_type __r2l72 = (sizeof(BattleResult)); __auto_type __r2l73 = (Battle_GetResult()); memset(__r2l73, 0, __r2l72); });
}


void BattleResult_Set(s32 flags, s32 reason) {
    BattleResult * __ptr32 __uptr result = Battle_GetResult();

    result->winner = flags;
    result->reason = reason;
    if (reason & 0x8000) {
        BattleReplay_SetActive(0);
    }
    if (reason & 0x10000) {
        BattleReplay_SetActive(1);
    }
}


s32 BattleResult_IsAborted(void) {
    if (Battle_GetResult()->winner & 8) {
        return 1;
    }
    return 0;
}


s32 Battle_IsRematchRequested(void) {
    return (Battle_GetResult()->reason & 0x18000) != 0;
}


s32 BattleResult_HasWinner(void) {
    return (Battle_GetResult()->winner & 3) != 0;
}


s32 BattleResult_IsPlayerWin(void) {

    if(Port_ModSelectMulti())return Port_ModSelectPlayerWin();

    BattleResult * __ptr32 __uptr result = Battle_GetResult();

    if (Battle_IsSplitScreen() || Battle_GetMode() == 8 || Battle_GetMode() == 1) {
        return 1;
    }
    if (result->winner & 1) {
        return 1;
    }
    return 0;
}


s32 BattleResult_IsReasonBit20(void) {
    return (Battle_GetResult()->reason >> 20) & 1;
}


s32 BattleResult_GetWinnerSide(void) {
    s32 winner = Battle_GetResult()->winner;

    if (winner & 1) {
        return 0;
    }
    if (winner & 2) {
        return 1;
    }
    return 0;
}


s32 BattleResult_IsKo(void) {
    return Battle_GetResult()->reason & 1;
}


s32 BattleResult_IsTimeUp(void) {
    return (Battle_GetResult()->reason >> 1) & 1;
}


s32 BattleResult_IsReasonBit2(void) {
    return (Battle_GetResult()->reason >> 2) & 1;
}


s32 BattleResult_IsReasonBit18(void) {
    return (Battle_GetResult()->reason >> 18) & 1;
}


s32 BattleResult_IsReasonBit5or6(void) {
    return (Battle_GetResult()->reason & 0x60) != 0;
}


s32 BattleResult_IsWinnerEvent59Clear(void) {
    return ({ __auto_type __r2l74 = (BattleResult_GetWinnerSide()); BtlEvent_WasRaised(__r2l74, 0x59); }) == 0;
}


s32 BattleResult_IsEvent3CSet(s32 side) {
    return BtlEvent_WasRaised(side, 0x3C) != 0;
}







void BattleResult_CollectEvents(BattleResult *result) {
    u32 i;
    u32 count;
    u16 sum;
    s32 j;
    BattleMember * __ptr32 __uptr m;

    result->eventSummary = 0;
    if (BtlEvent_WasRaised(0, 0x51)) { result->eventSummary |= (1); };
    if (BtlEvent_WasRaised(0, 0x52)) { result->eventSummary |= (2); };
    if (BtlEvent_WasRaised(0, 0x53)) { result->eventSummary |= (4); };
    if (!BtlEvent_WasRaised(0, 0x59)) {
        result->eventSummary |= 8;
    }
    if (BtlEvent_WasRaised(0, 0x54)) { result->eventSummary |= (0x10); };
    if (BtlEvent_WasRaised(0, 0x37) && BtlEvent_WasRaised(0, 0x38) && BtlEvent_WasRaised(0, 0x39) && BtlEvent_WasRaised(0, 0x3A) &&
        BtlEvent_WasRaised(0, 0x3B)) {
        result->eventSummary |= 0x100;
    }
    if (BtlEvent_WasRaised(0, 0x55)) { result->eventSummary |= (0x200); };
    if (BtlEvent_WasRaised(0, 0x57)) { result->eventSummary |= (0x400); };
    if (BtlEvent_WasRaised(0, 0x34)) { result->eventSummary |= (0x2000); };
    if (BtlEvent_WasRaised(0, 0x3E)) { result->eventSummary |= (0x8000); };
    if (BtlEvent_WasRaised(0, 0x32)) { result->eventSummary |= (0x10000); };
    if (BtlEvent_WasRaised(0, 0x3F)) { result->eventSummary |= (0x20000); };
    if (BtlEvent_WasRaised(0, 0x40)) { result->eventSummary |= (0x40000); };
    if (BtlEvent_WasRaised(0, 0x56)) { result->eventSummary |= (0x80000); };
    if (BtlEvent_WasRaised(0, 0x36)) { result->eventSummary |= (0x1000000); };
    if (BtlEvent_WasRaised(0, 0x24)) { result->eventSummary |= (0x2000000); };
    if (BtlEvent_WasRaised(0, 0x25)) { result->eventSummary |= (0x2000000); };
    if (BtlEvent_WasRaised(0, 0x26)) { result->eventSummary |= (0x4000000); };
    if (BtlEvent_WasRaised(0, 0x27)) { result->eventSummary |= (0x4000000); };
    if (BtlEvent_WasRaised(0, 0x28)) { result->eventSummary |= (0x8000000); };
    if (BtlEvent_WasRaised(0, 0x1F)) { result->eventSummary |= (0x10000000); };
    if (BtlEvent_WasRaised(0, 0x33)) { result->eventSummary |= (1ULL << 31); };
    if (BtlEvent_WasRaised(0, 0x41)) { result->eventSummary |= (1ULL << 32); };
    if (BtlEvent_WasRaised(0, 0x45)) { result->eventSummary |= (1ULL << 33); };
    if (BtlEvent_WasRaised(0, 0x42)) { result->eventSummary |= (1ULL << 34); };
    if (BtlEvent_WasRaised(0, 0x43)) { result->eventSummary |= (1ULL << 35); };
    if (BtlEvent_WasRaised(0, 0x44)) { result->eventSummary |= (1ULL << 36); };
    if (!BtlEvent_WasRaised(0, 0x22)) {
        result->eventSummary |= 1ULL << 37;
    }
    if (BtlEvent_WasRaised(0, 0x58)) { result->eventSummary |= (1ULL << 39); };
    if (!BtlEvent_WasRaised(0, 0x4E) && (u32)BattleSide_GetMemberCount(0) >= 2) {
        result->eventSummary |= 1ULL << 40;
    }
    if (BtlEvent_WasRaised(0, 0x21)) { result->eventSummary |= (1ULL << 41); };
    if (BtlEvent_WasRaised(0, 0x3C)) { result->eventSummary |= (1ULL << 42); };
    if (BtlEvent_WasRaised(0, 0x1E)) { result->eventSummary |= (1ULL << 44); };
    count = BattleSide_GetMemberCount(0);
    sum = 0;
    for (i = 0; i < count; i++) {
        m = BattleSide_GetMember(0, i);
        if (m != 0) {
            for (j = 0; j < 8; j++) {
                sum += m->items.id[j];
            }
        }
    }
    if (sum == 0) {
        result->eventSummary |= 1ULL << 45;
    }
    if (BtlEvent_WasRaised(0, 0x46)) { result->eventSummary |= (1ULL << 46); };
    if (BtlEvent_WasRaised(0, 0x47)) { result->eventSummary |= (1ULL << 47); };
}
# 1414 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
s32 BtlFacade_AreBothInterruptible(void);
void BtlFacade_SetFlag200(void);
void BtlFacade_ClearFlag200(void);
void BtlFacade_ClearFixedCamera(void);
void BtlScript_StartWaitEvents(void);
void Hud_SlideOut(f32 t);
void Hud_SlideIn(f32 t);

void ItemSet_GetStats(BattleItemSet *items, s32 *stats, s32 *ability, s32 chara);
# 1431 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
static inline BattleSide *Side(s32 n) {
    BattleSetup * __ptr32 __uptr setup = Battle_GetSetup();


    if (n >= 2) {
        n = 1;
    }


    return &setup->sides[n];
}

static inline BattleMember *Member(s32 n, s32 i) {
    BattleSide * __ptr32 __uptr side = Side(n);

    return &side->members[i];
}
# 1457 "/tmp/bt3-regresiones-010510/src/battle/battle_load.c"
static void Port_LoadExtras(void) {
    BattleSetup * __ptr32 __uptr setup = Battle_GetSetup();
    s32 s, i, roster;



    if (Battle_GetMode() == 7 && Port_TestDemoMode() >= 0) {
        extern int Port_TestScreen(void);
        setup->rule.mode = Port_TestDemoMode();
        setup->rule.timeLimit = 0;
        BattleReplay_SetActive(0);
        BattleReplay_ClearDataFlag();
        if (Port_TestScreen() >= 0) {
            setup->rule.screenMode = Port_TestScreen();
        }
    }

    for (s = 0; s < 2; s++) {
        BattleSide * __ptr32 __uptr side = &setup->sides[s];
        s32 level = side->members[side->lead].cpuLevel;

        for (i = 0; i < 5 && Port_TestRoster(s, i) >= 0; i++) {
            ({ __auto_type __r2l75 = (0xc80000p-17f); __auto_type __r2l76 = (level); __auto_type __r2l77 = (Port_TestRoster(s, i)); __auto_type __r2l78 = (&side->members[i]); BtlMember_Init(__r2l78, __r2l77, 0, 0, __r2l76, __r2l75, 0); });
        }
        if (i > 0) {
            side->memberCount = i;
            side->lead = 0;
            side->startForm.chara = side->form.chara = side->members[0].chara;
            side->startForm.costume = side->form.costume = 0;
            side->startForm.variant = side->form.variant = 0;
        }
    }
    {


        extern int Port_LocalQuadFight(int mode, int members0, int members1, int replay, int script);
        if (!Battle_IsSplitScreen() && ({ __auto_type __r2l79 = (Battle_GetScript() >= 0); __auto_type __r2l80 = (BattleReplay_IsActive()); __auto_type __r2l81 = (setup->sides[1].memberCount); __auto_type __r2l82 = (setup->sides[0].memberCount); __auto_type __r2l83 = (Battle_GetMode()); Port_LocalQuadFight(__r2l83, __r2l82, __r2l81, __r2l80, __r2l79); })) {
            setup->rule.screenMode = 1;
            if (!Port_CoopActive() && !Port_ModSelectPlanCount()) {
                setup->sides[1].control = 0;
                setup->sides[1].pad = 1;
            }
        }
    }
    roster = ({ __auto_type __r2l84 = (Battle_GetScript() >= 0); __auto_type __r2l85 = (BattleReplay_IsActive()); __auto_type __r2l86 = (Battle_IsSplitScreen()); __auto_type __r2l87 = (setup->sides[1].memberCount); __auto_type __r2l88 = (setup->sides[0].memberCount); __auto_type __r2l89 = (Battle_GetMode()); Port_ExtraSetup(__r2l89, __r2l88, __r2l87, __r2l86, __r2l85, __r2l84); });
    if (roster == 0) {
        return;
    }
    for (s = 0; s < 2; s++) {
        BattleSide * __ptr32 __uptr side = &setup->sides[s];

        if (side->lead != 0) {
            BattleMember first = side->members[side->lead];

            side->members[side->lead] = side->members[0];
            side->members[0] = first;
            side->lead = 0;
        }
        for (i = 1; i < side->memberCount && i < 5; i++) {
            BattleMember * __ptr32 __uptr m = &side->members[i];

            Port_ExtraAdd(s, i, m->chara, m->costume, m->cpuLevel);
        }
        side->memberCount = 1;
    }
    Port_ExtraDone();
}






static s32 Port_LoadExtraFiles(void) {
    s32 asked = 0;

    for (; sPortExtraAsked < Port_FightExtras() && (asked + 1) * 3 <= 32; sPortExtraAsked++, asked++) {
        s32 k = sPortExtraAsked;
        s32 c = Port_FightChara(k);
        s32 cost = Port_FightCostume(k);
        s32 model = -1, anim0 = -1, anim1 = -1;


        if (Port_Beta8FileId(c,cost,0,0)>=0) {
            model = Port_Beta8FileId(c, cost, 0, 0);
            anim0 = Port_Beta8FileId(c, cost, 0, 1);
            anim1 = Port_Beta8FileId(c, cost, 0, 2);
        }
        if (model < 0) {
            model = c * 10 + cost + 0x590;
        }
        if (anim0 < 0) {
            anim0 = c * 10 + 0x598;
        }
        if (anim1 < 0) {
            anim1 = c * 10 + 0x599;
        }
        gPortExtraSlot[k] = Port_ResRequest(model, anim0, anim1);
        memset(&sPortFighter[2 + k], 0, sizeof(PortFighterForm));
        sPortFighter[2 + k].chara = sPortFighter[2 + k].startChara = c;
        sPortFighter[2 + k].costume = sPortFighter[2 + k].startCostume = Port_FightCostume(k);
    }
    return asked;
}



void BattleResult_CountFrame(void) {
    BattleResult * __ptr32 __uptr res = Battle_GetResult();

    if (BtlEvent_IsNew(0, 0x48)) {
        res->frames++;
    }
}


void BattleResult_Stub1291B8(void) {
}



void Port_AchievementBattleResult(void) {
    BattleResult * __ptr32 __uptr res=Battle_GetResult();
    {extern void Port_StoryFoundBall(int);Port_StoryFoundBall(res->unk44);}
    {extern unsigned Port_ScenarioResult(int,int,int,const int*,int,int);extern void Port_ScenarioSetFinalHp(const int*,int);extern int Port_ScenarioActorForm(int);extern int BtlCharApi_GetHp(int);int forms[16],hp[16],j,n=BtlChar_GetCount();
     if(n>0&&n<=16){for(j=0;j<n;j++){forms[j]=Port_ScenarioActorForm(j);hp[j]=BtlCharApi_GetHp(j);}Port_ScenarioSetFinalHp(hp,n);
      Port_AchievementSubmit(({ __auto_type __r2l90 = (Port_ModesFight()==1&&!BattleReplay_IsActive()&&!Port_NetActive()); __auto_type __r2l91 = (n); __auto_type __r2l92 = (forms); __auto_type __r2l93 = (res->reason); __auto_type __r2l94 = (res->winner); __auto_type __r2l95 = (res->winner==1?0:res->winner==2?1:-1); Port_ScenarioResult(__r2l95, __r2l94, __r2l93, __r2l92, __r2l91, __r2l90); }));}}

    {
        int ids[10],teams[10],pads[10],i,n=Port_ModSelectPlanCount();
        int winner=res->winner==1?0:res->winner==2?1:-1;
        int eligible=Port_ModesFight()==1&&!BattleReplay_IsActive()&&!Port_NetActive();
        if(n==8&&winner>=0){
            for(i=0;i<n;i++){MsPick pick;if(!Port_ModSelectPlan(&pick,i))break;ids[i]=pick.chara;teams[i]=pick.team;pads[i]=pick.pad;}
            if(i==n){unsigned bits=({ __auto_type __r2l96 = (eligible); __auto_type __r2l97 = (res->reason); __auto_type __r2l98 = (res->winner); __auto_type __r2l99 = (Side(winner)->form.chara); __auto_type __r2l100 = (winner); __auto_type __r2l101 = (n); __auto_type __r2l102 = (pads); __auto_type __r2l103 = (teams); __auto_type __r2l104 = (ids); Port_AchievementEvaluate(__r2l104, __r2l103, __r2l102, __r2l101, __r2l100, __r2l99, __r2l98, __r2l97, __r2l96); });
                Port_AchievementSubmit(bits);
                ({ __auto_type __r2l105 = (bits); __auto_type __r2l106 = (Side(winner)->form.chara); __auto_type __r2l107 = (eligible); __auto_type __r2l108 = (n); __auto_type __r2l109 = (res->reason); __auto_type __r2l110 = (res->winner); __auto_type __r2l111 = (winner); __auto_type __r2l112 = ("bt3: achievement result winner%d flags%d reason%x roster%d eligible%d form%d award%x\n"); __auto_type __r2l113 = ((__acrt_iob_func(2))); fprintf(__r2l113, __r2l112, __r2l111, __r2l110, __r2l109, __r2l108, __r2l107, __r2l106, __r2l105); });
            }
        }
    }
}



void BattleResult_Finish(void) {
    BattleResult * __ptr32 __uptr res = Battle_GetResult();

    BattleResult_CollectEvents(res);
    res->clock = *BtlSeq_GetClock();
    if (res->winner & 8) {
        res->unk8 = 1;
    }
    if (res->reason & 0x20) {
        res->winner |= 2;
    }
    if (res->reason & 0x40) {
        res->winner |= 1;
    }

    Port_AchievementBattleResult();

}


s32 BattleResult_GetFlags(void) {
    return Battle_GetResult()->winner;
}


s32 BattleResult_GetReason(void) {
    return Battle_GetResult()->reason;
}


u64 BattleResult_GetEventSummary(void) {
    return Battle_GetResult()->eventSummary;
}


BattleResult *BattleResult_GetPtr(void) {
    return Battle_GetResult();
}


s32 BtlClock_ToSeconds(BtlClock *clock) {
    return clock->hours * 3600 + clock->minutes * 60 + clock->seconds;
}


void BtlEvent_RaiseTimeEvents(void) {
    s32 tbl[19] = { 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60, 70, 80, 90, 100, 120, 140, 160, 180 };
    s32 sec;
    u32 i;

    sec = BtlClock_ToSeconds(BtlSeq_GetSubClock());
    for (i = 0; i < 19; i++) {
        if (sec >= tbl[i]) {
            BtlEvent_Raise(0, i);
            BtlEvent_Raise(1, i);
        }
    }
}


void BtlEvent_UpdateRequests(void) {
    BattleEvents * __ptr32 __uptr ev = Battle_GetEventWork();
    s32 i;

    if (ev->interrupt != 0) {
        if (BtlFacade_AreBothInterruptible() != 0) {
            BtlEvent_Raise(0, 0x4C);
            BtlEvent_Raise(1, 0x4C);
            BtlFacade_ClearFlag200();
            ev->interrupt = 0;
        }
    }
    if (ev->waitFlag == 1) {
        if (BtlEvent_IsNew(0, 0x4D) || BtlEvent_IsNew(1, 0x4D) || BtlEvent_IsNew(0, 0x4E) || BtlEvent_IsNew(1, 0x4E)) {
            ev->waitFlag = 0;
        }
    }
    for (i = 0; i < 2; i++) {
        if (BtlEvent_IsNew(i, 0x4F)) {
            BtlFacade_ClearFixedCamera();
        }
    }
}


void BtlEventSet_Rotate(BattleEventSet *set) {
    s32 i;

    for (i = 0; i < 2; i++) {
        set->prev[i] = set->now[i];
        set->held[i] |= set->now[i];
        set->now[i] = 0;
    }
}


void BtlEvent_SetBit(u64 *bits, s32 n) {
    u64 mask = 1;

    bits += n / 64;
    *bits |= mask << (n % 64);
}


s32 BtlEventSet_IsNew(BattleEventSet *set, s32 n) {
    return ((set->now[n / 64] & ~set->prev[n / 64]) >> (n % 64)) & 1;
}


s32 BtlEventSet_WasRaised(BattleEventSet *set, s32 n) {
    return (set->held[n / 64] >> (n % 64)) & 1;
}


void BtlEvent_ClearAll(void) {
    ({ __auto_type __r2l114 = (sizeof(BattleEvents)); __auto_type __r2l115 = (Battle_GetEventWork()); memset(__r2l115, 0, __r2l114); });
}


void BtlEvent_Reset(void) {
    s32 keep = Battle_GetEventWork()->script;

    BtlEvent_ClearAll();
    Battle_GetEventWork()->script = keep;
}






extern s32 Port_Team(s32 i);
static s32 BtlEvent_Side(s32 side) {
    if (side >= 2) {
        return Port_Team(side) == 0 ? 0 : 1;
    }
    return side < 0 ? 0 : side;
}






void BtlEvent_Raise(s32 side, s32 ev) {
    ((side) = BtlEvent_Side(side));
    ({ __auto_type __r2l116 = (ev); __auto_type __r2l117 = (Battle_GetEventWork()->set[side].now); BtlEvent_SetBit(__r2l117, __r2l116); });
    switch (ev) {
    case 0x5A:
    case 0x5B:
        BtlScript_StartWaitEvents();
        break;
    }
}


s32 BtlEvent_IsNew(s32 side, s32 ev) {
    ((side) = BtlEvent_Side(side));
    return ({ __auto_type __r2l118 = (ev); __auto_type __r2l119 = (&Battle_GetEventWork()->set[side]); BtlEventSet_IsNew(__r2l119, __r2l118); });
}


s32 BtlEvent_WasRaised(s32 side, s32 ev) {
    ((side) = BtlEvent_Side(side));
    return ({ __auto_type __r2l120 = (ev); __auto_type __r2l121 = (&Battle_GetEventWork()->set[side]); BtlEventSet_WasRaised(__r2l121, __r2l120); });
}


void BtlEvent_Update(void) {
    BattleEvents * __ptr32 __uptr ev = Battle_GetEventWork();
    s32 i;

    BtlEvent_UpdateRequests();
    for (i = 0; i < 2; i++) {
        BtlEventSet_Rotate(&ev->set[i]);
    }
    BtlEvent_RaiseTimeEvents();
}


void BtlEvent_BeginInterrupt(void) {
    Battle_GetEventWork()->interrupt = 1;
    BtlFacade_SetFlag200();
    Hud_SlideOut(0x800000p-23f);
}


void BtlEvent_EndInterrupt(void) {
    Hud_SlideIn(0x800000p-23f);
}


void BtlEvent_SetWaitOff(s32 off) {
    Battle_GetEventWork()->waitFlag = off == 0;
}


s32 BtlEvent_IsWaitOff(void) {
    return Battle_GetEventWork()->waitFlag == 0;
}


void BtlMember_ClampBonus(BattleMember *m, s32 wide) {
    s32 min;
    s32 max;

    if (wide != 0) {
        min = -20;
        max = 60;
    } else {
        min = -20;
        max = 20;
    }
    if (m->bonus[0] > max) {
        m->bonus[0] = max;
    } else if (m->bonus[0] < -20) {
        m->bonus[0] = min;
    }
    if (m->bonus[1] > max) {
        m->bonus[1] = max;
    } else if (m->bonus[1] < -20) {
        m->bonus[1] = min;
    }
    if (m->bonus[2] > max) {
        m->bonus[2] = max;
    } else if (m->bonus[2] < -20) {
        m->bonus[2] = min;
    }
    if (m->bonus[3] > max) {
        m->bonus[3] = max;
    } else if (m->bonus[3] < -20) {
        m->bonus[3] = min;
    }
    if (m->bonus[4] > max) {
        m->bonus[4] = max;
    } else if (m->bonus[4] < -20) {
        m->bonus[4] = min;
    }
    if (m->bonus[5] > max) {
        m->bonus[5] = max;
    } else if (m->bonus[5] < -20) {
        m->bonus[5] = min;
    }
    if (m->bonus[6] > max) {
        m->bonus[6] = max;
    } else if (m->bonus[6] < -20) {
        m->bonus[6] = min;
    }
    if (m->bonus[7] > max) {
        m->bonus[7] = max;
    } else if (m->bonus[7] < -20) {
        m->bonus[7] = min;
    }
}


void BtlMember_ApplyItems(BattleMember *m) {
    s32 ability[4];
    s32 stats[5];
    s32 i;

    ItemSet_GetStats(&m->items, stats, ability, m->chara);
    m->bonus[0] = 0;
    m->bonus[1] = stats[2];
    m->bonus[2] = stats[0];
    m->bonus[3] = stats[1];
    m->bonus[4] = stats[2];
    m->bonus[5] = stats[3];
    m->bonus[6] = stats[3];
    m->bonus[7] = stats[3];
    m->aiType = stats[4];
    for (i = 0; i < 4; i++) {
        m->ability[i] = ability[i];
    }
}






void BtlMember_Init(BattleMember *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                    BattleItemSet *items) {
    memset(m, 0, sizeof(BattleMember));
    if (items != 0) {
        m->items = *items;
    }
    BtlMember_ApplyItems(m);
    m->chara = chara;
    m->costume = costume;
    m->variant = variant;
    m->cpuLevel = cpuLevel;
    m->health = health;
}


void BattleSetup_FixForMode(void) {
    BattleRule * __ptr32 __uptr rule = &Battle_GetSetup()->rule;
    BattleSide * __ptr32 __uptr side;
    s32 i;
    s32 j;

    if (Battle_GetMode() != 0 && Battle_GetMode() != 4 && !Port_CoopTraining()) {
        if (rule->screenMode == 1) {
            rule->screenMode = 0;
        }
    }
    if (Battle_GetMode() == 9) {
        if (rule->timeLimit != 0) {
            rule->timeLimit = 0;
        }
    }
    if (Battle_GetMode() == 7) {
        if (rule->timeLimit != 5) {
            rule->timeLimit = 5;
        }
    }
    for (i = 0; i < 2; i++) {
        side = &Battle_GetSetup()->sides[i];
        switch (Battle_GetMode()) {
        case 2:
            break;
        case 9:
            if (side->control != 2) {
                side->control = 2;
                for (j = 0; j < 5; j++) {
                    BattleMember * __ptr32 __uptr m = &Battle_GetSetup()->sides[i].members[j];

                    m->cpuLevel = 29;
                    m->aiType = 0;
                }
            }
            break;
        case 6:

            if(Port_CoopTraining()||Port_ModesFight()==3 )break;

            if (side->memberCount != 1) {
                side->memberCount = 1;
            }
            if (i == 0) {
                if (side->control != 0) {
                    side->control = 0;
                }
            }
            if (i == 1) {
                if (side->control != 2) {
                    side->control = 2;
                }
                if (side->members[0].cpuLevel != -1) {
                    side->members[0].cpuLevel = -1;
                }
            }
            break;
        case 4:

            if(Port_TagTourActive())break;

            if (side->memberCount != 1) {
                side->memberCount = 1;
            }
            break;
        case 3:
            if (i == 0) {
                if (side->memberCount != 1) {
                    side->memberCount = 1;
                }
                if (side->control != 0) {
                    side->control = 0;
                }
            }
            if (i == 1) {
                if (side->control != 2) {
                    side->control = 2;
                }
            }
            break;
        case 7:
            if (side->control != 2) {
                side->control = 2;
            }
            break;
        }
    }
    if (Battle_GetMode() == 9) {
        Battle_GetSetup()->rule.mode = 6;
    }
}


void BattleSetup_InitCharaBits(BattleCharaBits *dst, BattleCharaBits *src) {
    if (src != 0) {
        *dst = *src;
    } else {
        memset(dst, 0, sizeof(BattleCharaBits));
        dst->bits[0] = gSaveData->charaBits[0];
        dst->bits[1] = gSaveData->charaBits[1];
        dst->bits[2] = gSaveData->charaBits[2];
    }
}



extern int Port_NetSideOptions(int *camera, int *shake);

void BattleSetup_DefaultOptions(void) {
    BattleOption * __ptr32 __uptr opt = &Battle_GetSetup()->option;

    if (opt->isSet == 0) {
        memset(opt, 0, sizeof(BattleOption));
        opt->optA[0] = gSaveData->unk1694;
        opt->optA[1] = gSaveData->unk1694;
        opt->optB[0] = gSaveData->unk1698;
        opt->optB[1] = gSaveData->unk1698;

        {

            int camera[2], shake[2];
            if (Port_NetSideOptions(camera, shake)) {
                opt->optA[0] = camera[0];
                opt->optA[1] = camera[1];
                opt->optB[0] = shake[0];
                opt->optB[1] = shake[1];
            }
        }

    }
}


void BattleSetup_Clear(void) {
    ({ __auto_type __r2l122 = (sizeof(BattleSetup)); __auto_type __r2l123 = (Battle_GetSetup()); memset(__r2l123, 0, __r2l122); });
    Battle_GetSetup()->magic[0] = 'b';
    Battle_GetSetup()->magic[1] = 't';
    Battle_GetSetup()->magic[2] = 'l';
    Battle_GetSetup()->magic[3] = 's';
    Battle_GetSetup()->version = 7;
}


void BattleReplay_ClearDataFlag(void) {
    BattleReplay_GetData()->flags &= ~1;
}


void BattleSetup_SetScript(s32 script) {
    Battle_GetSetup()->script = script + 1;
}


void BattleSetup_SetOptions(s32 optA0, s32 optA1, s32 optB0, s32 optB1) {
    BattleOption * __ptr32 __uptr opt = &Battle_GetSetup()->option;

    memset(opt, 0, sizeof(BattleOption));
    opt->isSet = 1;
    opt->optA[0] = optA0;
    opt->optA[1] = optA1;
    opt->optB[0] = optB0;
    opt->optB[1] = optB1;
}


void BattleSetup_SetOption14(s32 val) {
    BattleOption * __ptr32 __uptr opt = &Battle_GetSetup()->option;

    memset(opt, 0, sizeof(BattleOption));
    opt->isSet = 1;
    opt->unk14 = val;
    opt->optA[0] = gSaveData->unk1694;
    opt->optA[1] = gSaveData->unk1694;
    opt->optB[0] = gSaveData->unk1698;
    opt->optB[1] = gSaveData->unk1698;
}


void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10) {
    BattleRule * __ptr32 __uptr rule = &Battle_GetSetup()->rule;


    {
        extern int Port_TestScreen(void);
        if (Port_TestScreen() >= 0) {
            screenMode = Port_TestScreen();
        }
    }

    rule->screenMode = screenMode;
    rule->mode = mode;

    {
        extern int Port_TestBgm(void);
        if (Port_TestBgm() >= 0) {
            bgm = Port_TestBgm();
        }
    }

    if (bgm == 24) {
        rule->bgm = Port_Rand() % 24;
    } else {
        rule->bgm = bgm;
    }
    rule->timeLimit = timeLimit;
    rule->announcer = announcer;
    rule->unk10 = unk10;

    {
        extern int Port_TestStage(void);
        if (Port_TestStage() >= 0) {
            stage = Port_TestStage();
        }
    }

    rule->stage = stage;
    rule->curStage = stage;
}


void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                   BattleCharaBits *bits) {
    BattleSide * __ptr32 __uptr side = Side(sideNo);

    side->control = control;
    side->pad = pad;
    side->memberCount = memberCount;
    side->unk200 = unk200;
    side->unk1FC = unk1FC;
    side->lead = lead;
    BattleSetup_InitCharaBits(&side->charaBits, bits);
}


void BattleSetup_SetMemberByItemIds(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                    f32 health, u32 *itemIds) {
    BattleMember * __ptr32 __uptr m = Member(sideNo, idx);
    BattleItemSet items;
    s32 i;

    memset(&items, 0, sizeof(items));
    for (i = 0; i < 8; i++) {
        items.id[i] = *(u16 * __ptr32 __uptr )&itemIds[i] + 1;
    }
    BtlMember_Init(m, chara, costume, variant, cpuLevel, health, &items);
}


void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                           BattleItemSet *items) {
    ({ __auto_type __r2l124 = (items); __auto_type __r2l125 = (health); __auto_type __r2l126 = (cpuLevel); __auto_type __r2l127 = (variant); __auto_type __r2l128 = (costume); __auto_type __r2l129 = (chara); __auto_type __r2l130 = (Member(sideNo, idx)); BtlMember_Init(__r2l130, __r2l129, __r2l128, __r2l127, __r2l126, __r2l125, __r2l124); });
}


void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                               BattleItemSet *items) {
    BattleMemberPool * __ptr32 __uptr pool = Battle_GetWork5A8();

    pool->count = count;
    pool->cur = 0;
    BtlMember_Init(&pool->members[idx], chara, costume, variant, cpuLevel, health, items);
}


void BattleSetup_Finish(void) {
    BattleSetup_FinishEx(0);
}


void BattleSetup_FinishEx(s32 wide) {
    s32 cpuWide;
    s32 i;
    s32 j;
    BattleSide * __ptr32 __uptr side;
    BattleMember * __ptr32 __uptr m;
    BattleRule * __ptr32 __uptr rule;
    BattleSetup * __ptr32 __uptr setup;
    BattleMemberPool * __ptr32 __uptr pool;

    BattleSetup_FixForMode();
    switch (Battle_GetMode()) {
    case 1:
    case 2:
    case 3:
    case 4:
        cpuWide = 1;
        break;
    default:
        cpuWide = 0;
        break;
    }
    if (Battle_GetMode() == 3) {
        pool = Battle_GetWork5A8();
        pool->cur = 0;
        for (j = 0; j < 50; j++) {
            BtlMember_ClampBonus(&pool->members[j], 1);
        }
        Battle_GetSetup()->sides[1].members[0] = pool->members[0];
    }
    for (i = 0; i < 2; i++) {
        setup = Battle_GetSetup();
        side = &setup->sides[i];
        side->startForm.chara = side->members[side->lead].chara;
        side->startForm.costume = side->members[side->lead].costume;
        side->startForm.variant = side->members[side->lead].variant;
        side->form.chara = side->startForm.chara;
        side->form.costume = side->startForm.costume;
        side->form.variant = side->startForm.variant;
        switch (Battle_GetMode()) {
        case 2:
        case 3:
        case 4:
        case 7:
        case 9:
            if (side->control != 2) {
                break;
            }
        case 1:
            side->charaBits.bits[0] = -1;
            side->charaBits.bits[1] = -1;
            side->charaBits.bits[2] = -1;
            break;
        case 5:
        case 6:
        case 8:
            break;
        }
        for (j = 0; j < 5; j++) {
            m = &Battle_GetSetup()->sides[i].members[j];
            if (side->control == 2) {
                if (cpuWide) {
                    BtlMember_ClampBonus(m, 1);
                } else {
                    BtlMember_ClampBonus(m, 0);
                }
            } else if (wide) {
                BtlMember_ClampBonus(m, 1);
            } else {
                BtlMember_ClampBonus(m, 0);
            }
        }
    }
    rule = &Battle_GetSetup()->rule;
    rule->unk18 = 0;


    { extern int Port_StoryDragonBallSearch(void);
    if (Battle_GetMode() == 1 || Port_StoryDragonBallSearch()) {



        for (i = 0; i < 7; i++) {
            s32 mask = 1 << i;

            if (!(gSaveData->unlockFlags & mask)) {
                rule->unk18 = i + 1;
                break;
            }
        }
    }

    }

    BattleSetup_DefaultOptions();
    Battle_GetSetup()->unk5A0 = 1;
    memset(&gBattleReplay, 0, sizeof(BtlReplay));
    gBattleReplay.setup = *Battle_GetSetup();
}


BtlReplay *BattleReplay_GetBuffer(s32 *size) {
    BtlReplay * __ptr32 __uptr rep;

    if (size != 0) {
        *size = sizeof(BtlReplay);
    }
    rep = &gBattleReplay;
    rep->loaded = 0;
    rep->unk1ABA4 = 0;
    return rep;
}


s32 BattleReplay_Load(BtlReplay *buf, s32 size) {
    if (buf != 0) {
        if (size == sizeof(BtlReplay)) {
            if (*(u64 * __ptr32 __uptr )buf == (((u64)7 << 32) | 0x736C7462)) {
                *Battle_GetSetup() = buf->setup;
                memset(&gBattleReplay, 0, sizeof(BtlReplay));
                gBattleReplay.setup = buf->setup;
                memcpy(&gBattleReplay.data, &buf->data, sizeof(BtlReplayData) + sizeof(s32));
                gBattleReplay.active = 1;
                gBattleReplay.loaded = 1;
                return 1;
            }
        }
    }
    return 0;
}


s32 BattleReplay_IsActive(void) {
    return gBattleReplay.active;
}


s32 BattleReplay_IsLoaded(void) {
    return gBattleReplay.loaded;
}


BtlReplayRec *BattleReplay_GetData(void) {
    return (BtlReplayRec * __ptr32 __uptr )&gBattleReplay.data;
}


s32 BattleReplay_TestDataFlag(void) {
    BtlReplayRec * __ptr32 __uptr data = BattleReplay_GetData();

    if (BattleReplay_IsActive() == 0) {
        return 1;
    }
    if ((data->flags & 1) != 0) {
        return 1;
    }
    return 0;
}


void BattleReplay_SetActive(s32 active) {
    gBattleReplay.active = active;
}


s32 Battle_GetHumanSide(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        if (Side(i)->control == 0) {
            return i;
        }
    }
    return -1;
}


s32 Battle_GetOption14(void) {
    return Battle_GetSetup()->option.unk14;
}


s32 Battle_GetScript(void) {
    return Battle_GetSetup()->script - 1;
}


s32 Battle_IsSplitScreen(void) {

    {extern int Port_FusionViews(int);if(Battle_GetSetup()->rule.screenMode==1&&Port_FusionViews(-1)==1)return 0;}

    return Battle_GetSetup()->rule.screenMode == 1;
}


s32 Battle_GetMode(void) {
    return Battle_GetSetup()->rule.mode;
}


s32 Battle_GetTimeLimit(void) {
    return gBattleTimeLimitTbl[Battle_GetSetup()->rule.timeLimit];
}


s32 Battle_IsTimeLimitOff(void) {
    return Battle_GetSetup()->rule.timeLimit == 0;
}


s32 Battle_GetAnnouncer(void) {
    return Battle_GetSetup()->rule.announcer;
}


s32 Battle_GetBgm(void) {
    return Battle_GetSetup()->rule.bgm;
}



void Battle_SetBgm(s32 bgm) {
    Battle_GetSetup()->rule.bgm = bgm;
}


s32 Battle_GetStartStage(void) {
    return Battle_GetSetup()->rule.stage;
}



void Battle_SetStartStage(s32 stage) {
    Battle_GetSetup()->rule.stage = stage;
    Battle_GetSetup()->rule.curStage = stage;
}


s32 Battle_GetStage(void) {
    return Battle_GetSetup()->rule.curStage;
}


void Battle_SetStage(s32 stage) {
    Battle_GetSetup()->rule.curStage = stage;
}


s32 Battle_IsStageChanged(void) {
    return Battle_GetStartStage() != Battle_GetStage();
}


void Battle_ResetStage(void) {
    BattleRule * __ptr32 __uptr rule = &Battle_GetSetup()->rule;

    rule->curStage = Battle_GetSetup()->rule.stage;
}


s32 Battle_GetRuleUnk10(void) {
    return Battle_GetSetup()->rule.unk10;
}


s32 BattleSide_GetOptionA(s32 side) {
    s32 * __ptr32 __uptr p = Battle_GetSetup()->option.optA;

    return p[side];
}


s32 BattleSide_GetOptionB(s32 side) {
    s32 * __ptr32 __uptr p = Battle_GetSetup()->option.optB;

    return p[side];
}


s32 BattleSide_GetPad(s32 side) {
    return Side(side)->pad;
}


s32 BattleSide_GetControl(s32 side) {
    return Side(side)->control;
}


s32 BattleSide_IsCpu(s32 side) {
    return Side(side)->control == 2;
}


s32 BattleSide_GetUnk200(s32 side) {
    return Side(side)->unk200;
}


s32 BattleSide_GetUnk1FC(s32 side) {
    return Side(side)->unk1FC;
}


s32 BattleSide_GetStartChara(s32 side) {
    return Side(side)->startForm.chara;
}


s32 BattleSide_GetStartCostume(s32 side) {
    return Side(side)->startForm.costume;
}


s32 BattleSide_GetStartVariant(s32 side) {
    return Side(side)->startForm.variant;
}


s32 BattleSide_GetChara(s32 side) {
    return Side(side)->form.chara;
}


void BattleSide_SetChara(s32 side, s32 chara) {
    Side(side)->form.chara = chara;
}


s32 BattleSide_IsCharaChanged(s32 side) {
    return BattleSide_GetStartChara(side) != BattleSide_GetChara(side);
}


void BattleSide_ResetChara(s32 side) {
    ({ __auto_type __r2l131 = (BattleSide_GetStartChara(side)); __auto_type __r2l132 = (side); BattleSide_SetChara(__r2l132, __r2l131); });
}


s32 BattleSide_GetMemberChara(s32 side, s32 idx) {
    return Member(side, idx)->chara;
}


s32 BattleSide_GetMemberCostume(s32 side, s32 idx) {
    return Member(side, idx)->costume;
}


s32 BattleSide_GetMemberVariant(s32 side, s32 idx) {
    return Member(side, idx)->variant;
}


s32 BattleSide_GetMemberCount(s32 side) {
    return Side(side)->memberCount;
}


s32 BattleSide_GetObjId(s32 side) {
    return Side(side)->objId;
}


s32 BattleSide_GetModelSlot(s32 side) {
    return Side(side)->modelSlot;
}


void BattleSide_SetObjId(s32 side, s32 objId) {
    Side(side)->objId = objId;
}


void BattleSide_SetModelSlot(s32 side, s32 slot) {
    Side(side)->modelSlot = slot;
}


void BattleSide_SetForm(s32 side, s32 chara, s32 costume, s32 variant) {
    Side(side)->form.chara = chara;
    Side(side)->form.costume = costume;
    Side(side)->form.variant = variant;
}


s32 BattleSide_IsFormChanged(s32 side) {
    if (Side(side)->form.chara != Side(side)->startForm.chara) {
        return 1;
    }
    if (Side(side)->form.costume != Side(side)->startForm.costume) {
        return 1;
    }
    return Side(side)->form.variant != Side(side)->startForm.variant;
}


BattleMember *BattleSide_GetMember(s32 side, s32 idx) {
    return Member(side, idx);
}


void BattleSide_SetMemberItems(s32 side, s32 idx, BattleItemSet *items) {
    BattleMember * __ptr32 __uptr m = BattleSide_GetMember(side, idx);

    if (items != 0) {
        m->items = *items;
        BtlMember_ApplyItems(m);
    }
}


s32 BattleSide_IsCharaUsable(s32 side, s32 chara) {
    u64 * __ptr32 __uptr bits;

    if(chara==54||chara==59||chara==110||chara==149)return 1;
    if(chara>=165||(chara>=161&&Port_Beta8StockAlias(chara)>=0))return Port_Beta8HasEntry(chara);
    if(chara<0||chara>160)return 0;

    bits = Side(side)->charaBits.bits;

    return (bits[chara / 64] >> (chara % 64)) & 1;
}
