# 1 "/src/port/build/gen/src/src/battle/hud_b.c"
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
# 1 "/src/port/build/gen/src/src/battle/hud_b.c" 2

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
# 3 "/src/port/build/gen/src/src/battle/hud_b.c" 2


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
# 6 "/src/port/build/gen/src/src/battle/hud_b.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/src/port/build/gen/src/src/battle/hud_b.c" 2
# 1 "include/battle/hud_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_b.h" 2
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
# 6 "include/battle/hud_b.h" 2








typedef struct HudBSprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               s16 pos[4];
               s16 uv[4];
               u8 r, g, b, a;
} HudBSprite;


typedef struct HudBShake {
               u16 count;
               u16 amp;
} HudBShake;



typedef struct HudBGroup {
               u32 flags;
               u8 unk4[0xC];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 sprCount;
               HudBSprite * __ptr32 __uptr * __ptr32 __uptr sprList;
               u32 childCount;
               struct HudBGroup * __ptr32 __uptr * __ptr32 __uptr childList;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
} HudBGroup;

struct HudBObj;


void HudGauge_SelectSide(s32 side);
void HudGauge_SetHp(s32 side, s32 hp);
void HudGauge_SetKi(s32 side, s32 ki);
void HudGauge_SetMaxPower(s32 side, s32 value);
void HudGauge_SetBlast(s32 side, s32 blast);
void HudGauge_SetStatIcons(s32 side, s32 mask, s32 pos);
void HudGauge_SetKiReserve(s32 side, s32 value);
void HudGauge_ShakeHp(s32 side, u16 count, u16 amp);
void HudGauge_ShakeKi(s32 side, u16 count, u16 amp);
void HudGauge_SetFighter(s32 side, struct HudBObj *obj);
void HudGauge_SlideOut(f32 seconds);
void HudGauge_SlideIn(f32 seconds);
void HudGauge_SetSwitching(s32 side, s32 switching);
void HudGauge_Init(HudBGroup * __ptr32 __uptr *out, void *res);
# 9 "/src/port/build/gen/src/src/battle/hud_b.c" 2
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
# 10 "/src/port/build/gen/src/src/battle/hud_b.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 11 "/src/port/build/gen/src/src/battle/hud_b.c" 2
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
# 12 "/src/port/build/gen/src/src/battle/hud_b.c" 2



extern s32 Port_HudFighter(s32 side);
static s32 sHudMiniWho = -1;
# 45 "/src/port/build/gen/src/src/battle/hud_b.c"
typedef struct HudBTex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudBTex;


typedef struct HudBRes {
               u8 unk0[0x10];
               HudBTex * __ptr32 __uptr tex;
} HudBRes;


typedef struct HudBObj {
                u8 unk0[0x50];
                HudBRes * __ptr32 __uptr faceRes;
                u8 unk54[0xA40 - 0x54];
                u32 unkA40;
} HudBObj;


typedef struct HudBWork {
                void * __ptr32 __uptr res;
                HudBSprite * __ptr32 __uptr spr;
                HudBGroup * __ptr32 __uptr grp;
                HudBShake shake[2][3];
                s32 side;
                s32 hpShown[2];
                s32 hp[2];
                s32 auraAlpha[2];
                Ramp lowHpPulse[2];
                s32 blast[2];
                s32 ki[2];
                s32 kiShown[2];
                Ramp kiBarFlash[2];
                Ramp kiFullPulse[2];
                s32 maxPower[2];
                Ramp blastFlash[2];
                u32 statMask[2];
                u32 statPos[2];
                s32 kiReserve[2];
                u32 statPrev[2];
                s32 statTo[2][4];
                s32 statFrom[2][4];
                Ramp statRamp[2];
                s32 statState[2];
                Ramp hpBarFade[2];
                HudBRes * __ptr32 __uptr faceRes[2];
                HudBObj * __ptr32 __uptr obj[2];
                s32 switching[2];
                Ramp slide[2];
                Ramp slideAll;
                s32 hpDrain[2];
                s32 kiDrain[2];
                Ramp kiReservePulse[2];
} HudBWork;

extern HudBWork * __ptr32 __uptr gHudGauge;




extern void HudSprite_Show(HudBSprite *spr, s32 show);
extern void HudSprite_SetColor(HudBSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudNode_SetPos(HudBGroup *node, s32 x, s32 y);
extern void HudSprite_SetRect(HudBSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
extern void HudSprite_SetUv(HudBSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
extern void HudSprite_InitPlain(HudBSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudBSprite *spr, s32 dx, s32 dy);
extern void HudNode_Show(HudBGroup *node, s32 show);
extern void *memcpy(void *dst, const void *src, u32 n);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_powf(f32 x, f32 y);
extern void HudGfx_CallBegin(void (*fn)(void));
extern void HudGfx_CallEnd(void (*fn)(void));




extern int Port_HudSwap(void);




extern void HudSprite_SetMirror(HudBSprite *spr, s32 mirror);
extern void HudSprite_InitTex(HudBSprite *spr, void *res, s32 tex, s32 sub);
extern void HudSprite_DrawAlphaClear(HudBSprite *spr);
extern void HudSprite_DrawAt(HudBSprite *spr, void *res, s32 a, s32 b, s32 c);
extern void HudSprite_Draw(HudBSprite *spr, void *res, s32 flag);
extern void HudGauge_GsBeginMask(void);
extern void HudGauge_GsEndMask(void);
extern void HudGauge_GsBeginMask2(void);
extern void HudGauge_GsEndMask2(void);
extern void HudGauge_UpdateHp(void);
extern HudBObj *BtlCtrl_GetObj(s32 side);
extern s32 BtlSide_GetBlastMax(s32 side);
extern s32 BtlSide_IsPoweredUp(s32 side);
extern s32 BtlCtrl_IsActiveDead(s32 side);



void HudGauge_UpdateHpBarCount(void) {
    s32 side = gHudGauge->side;
    s32 bars = gHudGauge->hpShown[side] / 10000;
    s32 i;

    if (gHudGauge->hpShown[side] % 10000 == 0 && bars != 0) {
        bars--;
    }
    for (i = 0; i < 6; i++) {
        HudBSprite * __ptr32 __uptr spr = &gHudGauge->spr[9 + i];
        HudSprite_SetColor(spr, 0x80, 0x80, 0x80, 0x80);
        if (i < bars) {
            HudSprite_Show(spr, 1);
        } else if (i == bars) {
            if (gHudGauge->hpBarFade[side].value == 0x0p0f) {
                HudSprite_Show(spr, 0);
            } else {
                HudSprite_Show(spr, 1);
                HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)(gHudGauge->hpBarFade[side].value * 0x800000p-16f));
            }
        } else {
            HudSprite_Show(spr, 0);
        }
    }
}



void HudGauge_UpdateRoot(HudBGroup *node) {
    if (!(Battle_GetWork()->flags & 0x100) && gHudGauge->side == 0) {
        Ramp_Step(&gHudGauge->slideAll);
    }
    HudNode_SetPos(node, gHudGauge->slideAll.value * (-0x800000p-15f), gHudGauge->slideAll.value * (-0xe00000p-16f));
}


void HudGauge_UpdatePanel(HudBGroup *node) {
    Ramp * __ptr32 __uptr ramp = &gHudGauge->slide[gHudGauge->side];

    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(ramp);
    }
    HudNode_SetPos(node, (s32)(ramp->value * (-0x800000p-15f)) - 2, (s32)(ramp->value * (-0xe00000p-16f)) + 8);
}




void HudGauge_UpdateHpTrail(void) {
    s32 side = gHudGauge->side;
    s32 i;

    for (i = 0; i < 3; i++) {
        HudBShake * __ptr32 __uptr sh = &gHudGauge->shake[side][i];
        HudBGroup * __ptr32 __uptr grp;

        switch (i) {
        case 0:
            grp = &gHudGauge->grp[1];
            break;
        case 1:
            grp = &gHudGauge->grp[3];
            break;
        case 2:
            grp = &gHudGauge->grp[4];
            break;
        default:
            continue;
        }
        if (sh->count != 0) {
            if ((Battle_GetWork()->flags & 0x100)) {
                continue;
            }
            sh->count--;
            grp->ofsX = Rand_IntRange(-sh->amp, sh->amp);
            grp->ofsY = Rand_IntRange(-sh->amp, sh->amp);
        } else {
            grp->ofsX = 0;
            grp->ofsY = 0;
        }
    }
    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(&gHudGauge->hpBarFade[side]);
        if (gHudGauge->hp[side] < gHudGauge->hpShown[side]) {
            if (gHudGauge->hp[side] < gHudGauge->hpShown[side] - 20000) {
                gHudGauge->hpDrain[side] = ((gHudGauge->hpDrain[side]) < (200) ? (200) : (gHudGauge->hpDrain[side]));
            } else if (gHudGauge->hp[side] < gHudGauge->hpShown[side] - 10000) {
                gHudGauge->hpDrain[side] = ((gHudGauge->hpDrain[side]) < (150) ? (150) : (gHudGauge->hpDrain[side]));
            } else if (gHudGauge->hp[side] < gHudGauge->hpShown[side] - 5000) {
                gHudGauge->hpDrain[side] = ((gHudGauge->hpDrain[side]) < (120) ? (120) : (gHudGauge->hpDrain[side]));
            }
            if (gHudGauge->hpShown[side] > 10000 && gHudGauge->hpShown[side] % 10000 > 0 &&
                gHudGauge->hpShown[side] % 10000 <= gHudGauge->hpDrain[side]) {
                Ramp_Start(&gHudGauge->hpBarFade[side], 0xccccccp-26f, 0x800000p-23f, 0x0p0f);
            }
            gHudGauge->hpShown[side] -= gHudGauge->hpDrain[side];
            if (gHudGauge->hpShown[side] < gHudGauge->hp[side]) {
                gHudGauge->hpShown[side] = gHudGauge->hp[side];
            }
        } else {
            gHudGauge->hpShown[side] = gHudGauge->hp[side];
            gHudGauge->hpDrain[side] = 100;
        }
    }
}
# 281 "/src/port/build/gen/src/src/battle/hud_b.c"
void HudGauge_UpdateAura(void);

void HudGauge_UpdateAura(void) {
    s32 ofs[2];
    s16 tbl[10][4] = {
        { 0x00, 0x40, 0x00, 0x40 }, { 0x40, 0x80, 0x00, 0x40 }, { 0x80, 0xC0, 0x00, 0x40 }, { 0xC0, 0x100, 0x00, 0x40 },
        { 0x00, 0x40, 0x40, 0x80 }, { 0x40, 0x80, 0x40, 0x80 }, { 0x80, 0xC0, 0x40, 0x80 }, { 0xC0, 0x100, 0x40, 0x80 },
        { 0x00, 0x40, 0x80, 0xC0 }, { 0x40, 0x80, 0x80, 0xC0 },
    };
    s32 n;
    s32 i;
    HudBSprite * __ptr32 __uptr spr;
    Ramp * __ptr32 __uptr ramp;

    if (BtlSide_IsPoweredUp((sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(gHudGauge->side))) && !BtlCtrl_IsActiveDead((sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(gHudGauge->side)))) {
        gHudGauge->auraAlpha[gHudGauge->side] += 0x10;
        if (gHudGauge->auraAlpha[gHudGauge->side] > 0x80) {
            gHudGauge->auraAlpha[gHudGauge->side] = 0x80;
        }
    } else {
        gHudGauge->auraAlpha[gHudGauge->side] -= 0x10;
        if (gHudGauge->auraAlpha[gHudGauge->side] < 0) {
            gHudGauge->auraAlpha[gHudGauge->side] = 0;
        }
    }
    for (i = 0; i < 10; i++) {
        spr = &gHudGauge->spr[53 + i];
        n = i;
        if (!(Battle_GetWork()->flags & 0x100)) {
            do {
                n = Rand_IntRange(0, 9);
            } while (tbl[n][0] == spr->uv[0] && tbl[n][1] == spr->uv[1] && tbl[n][2] == spr->uv[2] &&
                     tbl[n][3] == spr->uv[3]);
        }
        spr->uv[0] = tbl[n][0];
        spr->uv[1] = tbl[n][1];
        spr->uv[2] = tbl[n][2];
        spr->uv[3] = tbl[n][3];
        if ((Battle_GetWork()->flags & 0x100)) {
            ofs[0] = 0;
            ofs[1] = -8;
        } else {
            ofs[0] = Rand_IntRange(-5, 5);
            ofs[1] = Rand_IntRange(-5, 5) - 8;
        }
        HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
        HudSprite_Move(spr, (i % 5) * 46 + ofs[0], (i / 5) * 20 + ofs[1]);
        HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)gHudGauge->auraAlpha[gHudGauge->side]);
    }
    spr = &gHudGauge->spr[62];
    HudSprite_InitPlain(spr, 0, 0, 0xFF, (u8)((f32)gHudGauge->auraAlpha[gHudGauge->side] * 0x800000p-30f * 0xb00000p-18f));
    HudSprite_SetRect(spr, 0, 0x180, 0, 0x6C);
    ramp = &gHudGauge->lowHpPulse[gHudGauge->side];
    if (gHudGauge->hp[gHudGauge->side] <= 10000 && !BtlCtrl_IsActiveDead(gHudGauge->side)) {
        if (!(Battle_GetWork()->flags & 0x100) && Ramp_Step(ramp)) {
            if (ramp->value == 0x0p0f) {
                Ramp_Start(ramp, 0x800000p-24f, 0x0p0f, 0x800000p-23f);
            } else {
                Ramp_Start(ramp, 0x800000p-24f, 0x800000p-23f, 0x0p0f);
            }
        }
    } else {
        if (!(Battle_GetWork()->flags & 0x100) && Ramp_Step(ramp) && ramp->value == 0x800000p-23f) {
            Ramp_Start(ramp, 0x800000p-24f, 0x800000p-23f, 0x0p0f);
        }
    }
    spr = &gHudGauge->spr[63];
    HudSprite_InitPlain(spr, 0xFF, 0, 0, (u8)(ramp->value * 0xb00000p-18f));
    HudSprite_SetRect(spr, 0, 0x180, 0, 0x6C);
}

                                                           ;
                                                                 ;




void HudGauge_UpdateKi(void) {
    s32 shown = gHudGauge->kiShown[gHudGauge->side];
    s32 ki = gHudGauge->ki[gHudGauge->side];
    s32 extra = gHudGauge->kiReserve[gHudGauge->side];
    s32 i;
    s32 lo;
    s32 n;
    HudBSprite * __ptr32 __uptr spr;

    if (ki < shown - 40000) {
        gHudGauge->kiDrain[gHudGauge->side] = ((gHudGauge->kiDrain[gHudGauge->side]) < (800) ? (800) : (gHudGauge->kiDrain[gHudGauge->side]));
    } else if (ki < shown - 20000) {
        gHudGauge->kiDrain[gHudGauge->side] = ((gHudGauge->kiDrain[gHudGauge->side]) < (606) ? (606) : (gHudGauge->kiDrain[gHudGauge->side]));
    } else {
        gHudGauge->kiDrain[gHudGauge->side] = ((gHudGauge->kiDrain[gHudGauge->side]) < (400) ? (400) : (gHudGauge->kiDrain[gHudGauge->side]));
    }
    if (!(Battle_GetWork()->flags & 0x100) && ki < gHudGauge->kiShown[gHudGauge->side]) {
        gHudGauge->kiShown[gHudGauge->side] -= gHudGauge->kiDrain[gHudGauge->side];
    }
    if (ki >= gHudGauge->kiShown[gHudGauge->side]) {
        gHudGauge->kiShown[gHudGauge->side] = ki;
        gHudGauge->kiDrain[gHudGauge->side] = 400;
    }
    shown = gHudGauge->kiShown[gHudGauge->side];
    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[20 + i];
        if (shown >= i * 20000 + 20000) {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
        } else if (i * 20000 >= shown) {
            HudSprite_Show(spr, 0);
        } else {
            n = (shown % 20000) * 17 / 20000;
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0x11 - n, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x21 - n, 0x21);
        }
        HudSprite_Move(spr, i * 8, 0);
    }
    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[25 + i];
        if (ki >= i * 20000 + 20000) {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
        } else if (i * 20000 >= ki) {
            HudSprite_Show(spr, 0);
        } else {
            n = ki - i * 20000;
            n = n * 17 / 20000;
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0x11 - n, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x21 - n, 0x21);
        }
        HudSprite_Move(spr, i * 8, 0);
    }
    if (Ramp_Step(&gHudGauge->kiReservePulse[gHudGauge->side]) && extra != 0) {
        if (gHudGauge->kiReservePulse[gHudGauge->side].value == 0x0p0f) {
            Ramp_Start(&gHudGauge->kiReservePulse[gHudGauge->side], 0x999999p-25f, 0x0p0f, 0x800000p-23f);
        } else {
            Ramp_Start(&gHudGauge->kiReservePulse[gHudGauge->side], 0x999999p-25f, 0x800000p-23f, 0x0p0f);
        }
    }
    n = extra / 20000;
    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[15 + i];
        HudSprite_SetColor(spr, (u8)(gHudGauge->kiReservePulse[gHudGauge->side].value * 0xc00000p-16f), 0, 0, 0x40);
        if (extra >= i * 20000 + 20000) {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
        } else if (i * 20000 >= extra) {
            HudSprite_Show(spr, 0);
        } else {
            n = extra - i * 20000;
            n = n * 17 / 20000;
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0x11 - n, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x21 - n, 0x21);
        }
        HudSprite_Move(spr, i * 8, 0);
    }
}


void HudGauge_UpdateMaxPower(void) {
    s32 * __ptr32 __uptr p = gHudGauge->maxPower;
    s32 v = p[gHudGauge->side];
    s32 i;
    s32 n;
    HudBSprite * __ptr32 __uptr spr;

    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[30 + i];
        if (v >= i * 6000 + 6000) {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
        } else if (i * 6000 >= v) {
            HudSprite_Show(spr, 0);
        } else {
            n = (v - i * 6000) * 17 / 6000;
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 0xE, 0x11 - n, 0x11);
            HudSprite_SetUv(spr, 0x10, 0x1E, 0x21 - n, 0x21);
        }
        HudSprite_Move(spr, i * 8, 0);
    }
}



void HudGauge_UpdateKiLamps(void) {
    Ramp * __ptr32 __uptr a = &gHudGauge->kiBarFlash[gHudGauge->side];
    Ramp * __ptr32 __uptr b = &gHudGauge->kiFullPulse[gHudGauge->side];
    s32 ki = gHudGauge->ki[gHudGauge->side];
    s32 bars = ki / 20000;
    s32 i;
    s32 r;
    u8 alpha;
    HudBSprite * __ptr32 __uptr spr;

    if (!(Battle_GetWork()->flags & 0x100)) {
        r = Ramp_Step(a);
    } else {
        r = a->value == a->target;
    }
    if (r) {
        if (!(Battle_GetWork()->flags & 0x100)) {
            r = Ramp_Step(b);
        } else {
            r = 0;
        }
        if (r) {
            if (b->value == 0x0p0f) {
                Ramp_Start(b, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
            } else {
                Ramp_Start(b, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
            }
        }
        if (ki > 99999) {
            alpha = b->value * 0x800000p-16f;
            for (i = 0; i < 5; i++) {
                spr = &gHudGauge->spr[65 + i];
                HudSprite_Show(spr, 1);
                HudSprite_SetColor(spr, 0x80, 0x80, 0x80, alpha);
            }
            return;
        }
    }
    alpha = a->value * 0x800000p-16f;
    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[65 + i];
        if (bars == i + 1) {
            HudSprite_Show(spr, 1);
            HudSprite_SetColor(spr, 0x80, 0x80, 0x80, alpha);
        } else {
            HudSprite_Show(spr, 0);
        }
    }
}



void HudGauge_UpdateMaxPowerLamps(HudBGroup *node) {
    s32 v = gHudGauge->maxPower[gHudGauge->side];
    Ramp * __ptr32 __uptr b = &gHudGauge->kiFullPulse[gHudGauge->side];
    s32 bars;
    s32 i;
    u8 alpha;
    HudBSprite * __ptr32 __uptr spr;

    HudNode_Show(node, 1);
    bars = v / 6000;
    alpha = b->value * 0xccccccp-24f * 0x800000p-16f;
    for (i = 0; i < 5; i++) {
        spr = &gHudGauge->spr[70 + i];
        if (bars >= i + 1) {
            HudSprite_Show(spr, 1);
            HudSprite_SetColor(spr, 0x80, 0x80, 0x80, alpha);
            HudSprite_Show(&gHudGauge->spr[65 + i], 0);
        } else {
            HudSprite_Show(spr, 0);
        }
    }
}




void HudGauge_UpdateBlast(void) {
    Ramp * __ptr32 __uptr ramp = &gHudGauge->blastFlash[gHudGauge->side];
    s32 blast = gHudGauge->blast[gHudGauge->side];
    u16 tbl[8][4] = {
        { 0x00, 0x20, 0x00, 0x20 }, { 0x20, 0x40, 0x00, 0x20 }, { 0x40, 0x60, 0x00, 0x20 }, { 0x60, 0x80, 0x00, 0x20 },
        { 0x00, 0x20, 0x20, 0x40 }, { 0x20, 0x40, 0x20, 0x40 }, { 0x40, 0x60, 0x20, 0x40 }, { 0x60, 0x80, 0x20, 0x40 },
    };
    s32 max = BtlSide_GetBlastMax((sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(gHudGauge->side)));
    HudBSprite * __ptr32 __uptr spr;
    u32 n;
    s32 r;

    n = blast / 100000;
    spr = &gHudGauge->spr[35];
    if (n >= 8) {
        n = 7;
    }
    HudSprite_SetRect(spr, -0x20, 0, 0, 0x20);
    HudSprite_SetUv(spr, tbl[n][0], tbl[n][1], tbl[n][2], tbl[n][3]);
    HudSprite_Move(spr, 10, -16);
    if (!(Battle_GetWork()->flags & 0x100)) {
        r = Ramp_Step(ramp);
    } else {
        r = 0;
    }
    if (r) {
        if (blast >= max) {
            if (ramp->value == 0x0p0f) {
                Ramp_Start(ramp, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
            } else {
                Ramp_Start(ramp, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
            }
        } else if (ramp->value == 0x800000p-23f) {
            Ramp_Start(ramp, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
        }
    }
    spr = &gHudGauge->spr[75];
    HudSprite_SetRect(spr, -0x20, 0, 0, 0x20);
    HudSprite_SetUv(spr, tbl[n][0], tbl[n][1], tbl[n][2], tbl[n][3]);
    HudSprite_Move(spr, 10, -16);
    if (ramp->value > 0x0p0f) {
        HudSprite_Show(spr, 1);
    } else {
        HudSprite_Show(spr, 0);
    }
    HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)(ramp->value * 0x800000p-16f));
    n = blast % 100000;
    n = n * 25 / 100000;
    spr = &gHudGauge->spr[37];
    HudSprite_SetRect(spr, n, n + 0x1A, 0, 6);
    HudSprite_Move(spr, 5, 3);
    if (blast >= max) {
        HudSprite_Show(&gHudGauge->spr[36], 0);
        HudSprite_Show(&gHudGauge->spr[38], 0);
        HudSprite_Show(&gHudGauge->spr[37], 0);
    } else {
        HudSprite_Show(&gHudGauge->spr[36], 1);
        HudSprite_Show(&gHudGauge->spr[38], 1);
        HudSprite_Show(&gHudGauge->spr[37], 1);
    }
    spr = &gHudGauge->spr[48];
    if (blast >= max) {
        HudSprite_Show(spr, 0);
    } else {
        HudSprite_Show(spr, 1);
    }
}





void HudGauge_UpdateStatIcons(void) {
    s32 side = gHudGauge->side;
    u32 mask = gHudGauge->statMask[side];
    u32 pos = gHudGauge->statPos[side];
    u32 prev = gHudGauge->statPrev[side];
    s32 * __ptr32 __uptr state = &gHudGauge->statState[side];
    s32 * __ptr32 __uptr to = gHudGauge->statTo[side];
    Ramp * __ptr32 __uptr ramp = &gHudGauge->statRamp[side];
    HudBSprite * __ptr32 __uptr icon = &gHudGauge->spr[43];
    HudBSprite * __ptr32 __uptr frames = &gHudGauge->spr[39];
    HudBSprite * __ptr32 __uptr shades = &gHudGauge->spr[49];
    u8 col[2][4] = { { 0x80, 0x80, 0x80, 0x80 }, { 0x40, 0x40, 0x40, 0x80 } };
    s32 * __ptr32 __uptr from = gHudGauge->statFrom[side];
    u32 removed = (mask ^ prev) & prev;
    u32 added = (mask ^ prev) & mask;
    u32 kept = mask & prev;
    s32 r;
    s32 i;
    s32 x;
    u8 * __ptr32 __uptr c;
    f32 t;

    if (*state == 0) {
        if (removed != 0) {
            *state = 0;
        } else if (added != 0) {
            *state = 2;
        } else {
            *state = -1;
        }
    }
    switch (*state) {
    case 0:
        Ramp_Start(ramp, 0xccccccp-26f, 0x800000p-23f, 0x0p0f);
        (*state)++;
    case 1:
        if (!(Battle_GetWork()->flags & 0x100)) {
            r = Ramp_Step(ramp);
        } else {
            r = 0;
        }
        for (i = 0; i < 4; i++) {
            c = (pos & (1 << i)) ? col[0] : col[1];
            HudSprite_InitTex(icon, gHudGauge->res, i + 0x13, 0);
            if (removed & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_SetColor(icon, c[0], c[1], c[2], (u8)((f32)c[3] * ramp->value));
                HudSprite_Show(&frames[i], 1);
                HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, (u8)(ramp->value * 0x800000p-16f));
                HudSprite_Show(&shades[i], 0);
            } else if (prev & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_SetColor(icon, c[0], c[1], c[2], c[3]);
                HudSprite_Show(&frames[i], 1);
                HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, 0x80);
                HudSprite_Show(&shades[i], 1);
            } else {
                HudSprite_Show(icon, 0);
                HudSprite_Show(&frames[i], 0);
                HudSprite_Show(&shades[i], 0);
            }
            HudSprite_Move(icon, 5, -5);
            HudSprite_Move(icon, from[i], 0);
            HudSprite_SetRect(&frames[i], 0, 0x2A, 0, 0x16);
            HudSprite_SetUv(&frames[i], 0, 0x2A, 0x16, 0x2C);
            HudSprite_Move(&frames[i], 0x66, 0x18);
            HudSprite_Move(&frames[i], from[i], 0);
            HudSprite_SetRect(&shades[i], 3, 0x27, 1, 0x15);
            HudSprite_SetUv(&shades[i], 0, 0x24, 0x2C, 0x40);
            HudSprite_Move(&shades[i], 0x66, 0x18);
            HudSprite_Move(&shades[i], from[i], 0);
            icon++;
        }
        if (r) {
            (*state)++;
        }
        break;
    case 2:
        Ramp_Start(ramp, 0x999999p-25f, 0x0p0f, 0x800000p-23f);
        (*state)++;
    case 3:
        if (!(Battle_GetWork()->flags & 0x100)) {
            r = Ramp_Step(ramp);
        } else {
            r = 0;
        }
        for (i = 0; i < 4; i++) {
            c = (pos & (1 << i)) ? col[0] : col[1];
            HudSprite_InitTex(icon, gHudGauge->res, i + 0x13, 0);
            if (kept & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_Show(&frames[i], 1);
                HudSprite_Show(&shades[i], 1);
            } else {
                HudSprite_Show(icon, 0);
                HudSprite_Show(&frames[i], 0);
                HudSprite_Show(&shades[i], 0);
            }
            t = 0x800000p-23f - Port_powf(0x800000p-23f - ramp->value, 0xc00000p-22f);
            x = (f32)from[i] + (f32)(to[i] - from[i]) * t;
            HudSprite_SetColor(icon, c[0], c[1], c[2], c[3]);
            HudSprite_Move(icon, 5, -5);
            HudSprite_Move(icon, x, 0);
            HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, 0x80);
            HudSprite_SetRect(&frames[i], 0, 0x2A, 0, 0x16);
            HudSprite_SetUv(&frames[i], 0, 0x2A, 0x16, 0x2C);
            HudSprite_Move(&frames[i], 0x66, 0x18);
            HudSprite_Move(&frames[i], x, 0);
            HudSprite_SetRect(&shades[i], 3, 0x27, 1, 0x15);
            HudSprite_SetUv(&shades[i], 0, 0x24, 0x2C, 0x40);
            HudSprite_Move(&shades[i], 0x66, 0x18);
            HudSprite_Move(&shades[i], x, 0);
            icon++;
        }
        if (r) {
            if (added != 0) {
                (*state)++;
            } else {
                *state = -1;
            }
        }
        break;
    case 4:
        Ramp_Start(ramp, 0xccccccp-26f, 0x0p0f, 0x800000p-23f);
        (*state)++;
    case 5:
        if (!(Battle_GetWork()->flags & 0x100)) {
            r = Ramp_Step(ramp);
        } else {
            r = 0;
        }
        for (i = 0; i < 4; i++) {
            c = (pos & (1 << i)) ? col[0] : col[1];
            HudSprite_InitTex(icon, gHudGauge->res, i + 0x13, 0);
            if (added & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_SetColor(icon, c[0], c[1], c[2], (u8)((f32)c[3] * ramp->value));
                HudSprite_Show(&frames[i], 1);
                HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, (u8)(ramp->value * 0x800000p-16f));
                HudSprite_Show(&shades[i], 0);
            } else if (mask & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_SetColor(icon, c[0], c[1], c[2], c[3]);
                HudSprite_Show(&frames[i], 1);
                HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, 0x80);
                HudSprite_Show(&shades[i], 1);
            } else {
                HudSprite_Show(icon, 0);
                HudSprite_Show(&frames[i], 0);
                HudSprite_Show(&shades[i], 0);
            }
            HudSprite_Move(icon, 5, -5);
            HudSprite_Move(icon, to[i], 0);
            HudSprite_SetRect(&frames[i], 0, 0x2A, 0, 0x16);
            HudSprite_SetUv(&frames[i], 0, 0x2A, 0x16, 0x2C);
            HudSprite_Move(&frames[i], 0x66, 0x18);
            HudSprite_Move(&frames[i], to[i], 0);
            HudSprite_SetRect(&shades[i], 3, 0x27, 1, 0x15);
            HudSprite_SetUv(&shades[i], 0, 0x24, 0x2C, 0x40);
            HudSprite_Move(&shades[i], 0x66, 0x18);
            HudSprite_Move(&shades[i], to[i], 0);
            icon++;
        }
        if (r) {
            (*state)++;
        }
        break;
    default:
        for (i = 0; i < 4; i++) {
            c = (pos & (1 << i)) ? col[0] : col[1];
            HudSprite_InitTex(icon, gHudGauge->res, i + 0x13, 0);
            if (mask & (1 << i)) {
                HudSprite_Show(icon, 1);
                HudSprite_Show(&frames[i], 1);
                HudSprite_Show(&shades[i], 1);
            } else {
                HudSprite_Show(icon, 0);
                HudSprite_Show(&frames[i], 0);
                HudSprite_Show(&shades[i], 0);
            }
            HudSprite_SetColor(icon, c[0], c[1], c[2], c[3]);
            HudSprite_Move(icon, 5, -5);
            HudSprite_Move(icon, to[i], 0);
            HudSprite_SetColor(&frames[i], 0x80, 0x80, 0x80, 0x80);
            HudSprite_SetRect(&frames[i], 0, 0x2A, 0, 0x16);
            HudSprite_SetUv(&frames[i], 0, 0x2A, 0x16, 0x2C);
            HudSprite_Move(&frames[i], 0x66, 0x18);
            HudSprite_Move(&frames[i], to[i], 0);
            HudSprite_SetRect(&shades[i], 3, 0x27, 1, 0x15);
            HudSprite_SetUv(&shades[i], 0, 0x24, 0x2C, 0x40);
            HudSprite_Move(&shades[i], 0x66, 0x18);
            HudSprite_Move(&shades[i], to[i], 0);
            icon++;
        }
        break;
    }
}


extern int Port_AspectMilli(void);
extern void Port_GsMarker(s32 effect);


static void HudGauge_HpAnchor(s32 stretch) {
    Port_GsMarker((stretch ? 0x15 : 0x10) + (((gHudGauge->side) ^ Port_HudSwap()) != 0));
}


static s32 HudGauge_WideHpExtra(void) {
    extern int Port_HudLayout(void);
    s32 aspect = Port_AspectMilli();
    return Port_HudLayout() == 1 && aspect > 1340 ? (256 * (aspect * 3 - 4000) + 2000) / 4000 : 0;
}


static void HudGauge_DrawWideFrame(HudBSprite *spr, s32 clear) {
    s32 extra = HudGauge_WideHpExtra();
    HudBSprite piece;
    s32 i;

    if (!extra) {
        if (clear) { HudSprite_DrawAlphaClear(spr); }
        else { HudSprite_Draw(spr, gHudGauge->res, 0); }
        return;
    }
    HudGauge_HpAnchor(1);
    for (i = 0; i < 4; i++) {
        piece = *spr;
        if (i == 3) {
            piece.pos[2] = piece.uv[2] = 27;
        } else {
            piece.pos[3] = piece.uv[3] = 27;
            if (i == 0) {
                piece.pos[1] = piece.uv[1] = 210;
            } else if (i == 1) {
                piece.pos[0] = piece.uv[0] = 210;
                piece.uv[1] = 220;
                piece.pos[1] = 220 + extra;
            } else {
                piece.uv[0] = 220;
                piece.pos[0] = 220 + extra;
                piece.pos[1] += extra;
            }
        }
        if (clear) { HudSprite_DrawAlphaClear(&piece); }
        else { HudSprite_Draw(&piece, gHudGauge->res, 0); }
    }
    HudGauge_HpAnchor(0);
}





static void HudGauge_DrawHpSprite(s32 index, s32 flag, s32 clear) {
    HudBSprite * __ptr32 __uptr spr = &gHudGauge->spr[index];
    s32 extra = HudGauge_WideHpExtra();
    s32 cuts[4] = {0, 64, 144, 160};
    s32 i, origin = spr->pos[0] * (160 + extra) / 160;
    HudBSprite piece;

    if (!extra) {
        if (clear) { HudSprite_DrawAlphaClear(spr); }
        else { HudSprite_Draw(spr, gHudGauge->res, flag); }
        return;
    }
    for (i = 0; i < 3; i++) {
        piece = *spr;
        piece.pos[0] = origin + cuts[i] + (i == 2 ? extra : 0);
        piece.pos[1] = origin + cuts[i + 1] + (i >= 1 ? extra : 0);
        piece.uv[0] = cuts[i];
        piece.uv[1] = cuts[i + 1];
        if (clear) { HudSprite_DrawAlphaClear(&piece); }
        else { HudSprite_Draw(&piece, gHudGauge->res, flag); }
    }
}
# 906 "/src/port/build/gen/src/src/battle/hud_b.c"
void HudGauge_DrawHp(void) {

    HudGauge_HpAnchor(1);

    HudGauge_DrawHpSprite(8, 0, 1);
    HudGauge_UpdateHp();
    HudGfx_CallBegin(HudGauge_GsBeginMask);
    HudGauge_DrawHpSprite(1, 0, 0);
    HudGauge_DrawHpSprite(2, 1, 0);
    HudGauge_DrawHpSprite(3, 0, 0);
    HudGfx_CallEnd(HudGauge_GsEndMask);
    HudGauge_DrawHpSprite(8, 0, 1);
    HudGfx_CallBegin(HudGauge_GsBeginMask);
    HudGauge_DrawHpSprite(4, 0, 0);
    HudGauge_DrawHpSprite(5, 1, 0);
    HudGauge_DrawHpSprite(6, 0, 0);
    HudGfx_CallEnd(HudGauge_GsEndMask);
    HudGauge_DrawHpSprite(8, 0, 1);
    HudGfx_CallBegin(HudGauge_GsBeginMask);
    HudGauge_DrawHpSprite(7, 1, 0);
    HudGauge_DrawHpSprite(8, 0, 0);
    HudGfx_CallEnd(HudGauge_GsEndMask);

    HudGauge_HpAnchor(0);

}




void HudGauge_DrawAura(HudBGroup *node) {
    HudBSprite * __ptr32 __uptr spr = &gHudGauge->spr[47];
    u32 i;


    HudGauge_DrawWideFrame(spr, 1);



    HudGfx_CallBegin(HudGauge_GsBeginMask2);

    HudGauge_DrawWideFrame(spr, 0);



    HudSprite_Draw(&gHudGauge->spr[48], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[49], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[50], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[51], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[52], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[63], gHudGauge->res, 1);
    for (i = 0; i < node->sprCount; i++) {
        HudSprite_Draw(node->sprList[i], gHudGauge->res, 1);
    }
    HudGfx_CallEnd(HudGauge_GsEndMask2);

    HudGauge_DrawWideFrame(spr, 1);



}


void HudGauge_DrawHpBarCount(HudBGroup *node) {
    u32 i;

    HudGauge_UpdateHpBarCount();
    for (i = 0; i < node->sprCount; i++) {
        HudSprite_Draw(node->sprList[i], gHudGauge->res, 0);
    }
}


void HudGauge_DrawBlast(void) {
    HudSprite_DrawAlphaClear(&gHudGauge->spr[38]);
    HudGfx_CallBegin(HudGauge_GsBeginMask);
    HudSprite_Draw(&gHudGauge->spr[37], gHudGauge->res, 1);
    HudSprite_Draw(&gHudGauge->spr[38], gHudGauge->res, 0);
    HudGfx_CallEnd(HudGauge_GsEndMask);
    HudSprite_Draw(&gHudGauge->spr[35], gHudGauge->res, 0);
    HudSprite_Draw(&gHudGauge->spr[75], gHudGauge->res, 0);
}


void HudGauge_ClearFaceTexMark(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        if (gHudGauge->faceRes[i] != 0) {
            HudBTex * __ptr32 __uptr tex = gHudGauge->faceRes[i]->tex;

            tex += ((i) ^ Port_HudSwap());
            tex->mark = 0;
        }
    }
}


void HudGauge_DrawFace(HudBGroup *node) {
    u32 i;
    HudBSprite * __ptr32 __uptr spr;

    gHudGauge->faceRes[gHudGauge->side] = gHudGauge->obj[gHudGauge->side]->faceRes;
    if (gHudGauge->faceRes[gHudGauge->side] != 0) {
        HudGauge_ClearFaceTexMark();
        for (i = 0; i < node->sprCount; i++) {
            spr = node->sprList[i];


            ({ __auto_type __r2l1 = (((gHudGauge->side) ^ Port_HudSwap())); __auto_type __r2l2 = (gHudGauge->faceRes[gHudGauge->side]); __auto_type __r2l3 = (spr); HudSprite_InitTex(__r2l3, __r2l2, __r2l1, 0); });
            if (BtlCtrl_GetObj((sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(gHudGauge->side)))->unkA40 & 0x40000) {
                HudSprite_SetColor(spr, 0x80, 0x50, 0x70, 0x80);
            } else {
                HudSprite_SetColor(spr, 0x80, 0x80, 0x80, 0x80);
            }
            ({ __auto_type __r2l4 = (((gHudGauge->side) ^ Port_HudSwap())); __auto_type __r2l5 = (spr); HudSprite_SetMirror(__r2l5, __r2l4); });
            HudSprite_DrawAt(spr, gHudGauge->faceRes[gHudGauge->side], 0, 0x2C00, 0x2CD0);
        }
    }
}


void HudGauge_DrawSprites(HudBGroup *node) {
    u32 i;

    for (i = 0; i < node->sprCount; i++) {

        if (node->sprList[i] == &gHudGauge->spr[0]) {
            HudGauge_DrawWideFrame(node->sprList[i], 0);
            continue;
        }

        HudSprite_Draw(node->sprList[i], gHudGauge->res, 0);
    }
}
# 1049 "/src/port/build/gen/src/src/battle/hud_b.c"
extern void Port_GsMarker(s32 effect);


void HudGauge_SelectSide(s32 side) {
    s32 flip = ((side) ^ Port_HudSwap()) != 0;
    s32 i;

    gHudGauge->side = side;

    Port_GsMarker(((side) ^ Port_HudSwap()) ? 0x11 : 0x10);

    gHudGauge->grp->flags = (gHudGauge->grp->flags & ~2) | (flip << 1);
    HudSprite_SetMirror(&gHudGauge->spr[35], flip);
    HudSprite_SetMirror(&gHudGauge->spr[75], flip);
    for (i = 0; i < 4; i++) {
        HudSprite_SetMirror(&gHudGauge->spr[43 + i], flip);
    }
}


void HudGauge_SetHp(s32 side, s32 hp) {
    gHudGauge->hp[side] = hp;
}


void HudGauge_SetKi(s32 side, s32 ki) {
    if (gHudGauge->ki[side] / 20000 < ki / 20000) {
        Ramp_Start(&gHudGauge->kiBarFlash[side], 0x800000p-23f, 0x800000p-23f, 0x0p0f);
        if (ki > 99999) {
            Ramp_Start(&gHudGauge->kiFullPulse[side], 0x800000p-23f, 0x0p0f, 0x800000p-23f);
        }
    }
    gHudGauge->ki[side] = ki;
}

void HudGauge_SetMaxPower(s32 side, s32 value) {
    gHudGauge->maxPower[side] = value;
}


void HudGauge_SetBlast(s32 side, s32 blast) {
    if (gHudGauge->blast[side] / 100000 < blast / 100000) {
        Ramp_Start(&gHudGauge->blastFlash[side], 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    }
    gHudGauge->blast[side] = blast;
}



void HudGauge_SetStatIcons(s32 side, s32 mask, s32 pos) {
    s32 n = 0;
    s32 i;

    if (mask == gHudGauge->statMask[side] &&
        gHudGauge->statPos[side] ==
            ((mask & pos) | (gHudGauge->statPrev[side] & gHudGauge->statPos[side] & ~mask))) {
        return;
    }
    gHudGauge->statPrev[side] = gHudGauge->statMask[side];
    gHudGauge->statMask[side] = mask;
    gHudGauge->statPos[side] = (mask & pos) | (gHudGauge->statPrev[side] & gHudGauge->statPos[side] & ~mask);
    gHudGauge->statState[side] = 0;
    memcpy(gHudGauge->statFrom[side], gHudGauge->statTo[side], sizeof(gHudGauge->statTo[side]));
    for (i = 0; i < 4; i++) {
        if (gHudGauge->statMask[side] & (1 << i)) {
            gHudGauge->statTo[side][i] = n * 24;
            n++;
        } else {
            gHudGauge->statTo[side][i] = n * 24;
        }
    }
}

void HudGauge_SetKiReserve(s32 side, s32 value) {
    gHudGauge->kiReserve[side] = value;
}



void HudGauge_ShakeHp(s32 side, u16 count, u16 amp) {
    gHudGauge->shake[side][0].count = count;
    gHudGauge->shake[side][0].amp = amp;
    gHudGauge->shake[side][1].count = count;
    gHudGauge->shake[side][1].amp = amp;
}


void HudGauge_ShakeKi(s32 side, u16 count, u16 amp) {
    gHudGauge->shake[side][0].count = count;
    gHudGauge->shake[side][0].amp = amp;
    gHudGauge->shake[side][2].count = count;
    gHudGauge->shake[side][2].amp = amp;
}

void HudGauge_SetFighter(s32 side, HudBObj *obj) {
    gHudGauge->obj[side] = obj;
}


void HudGauge_SlideOut(f32 seconds) {
    Ramp_Start(&gHudGauge->slideAll, seconds, 0x0p0f, 0x800000p-23f);
}

void HudGauge_SlideIn(f32 seconds) {
    Ramp_Start(&gHudGauge->slideAll, seconds, 0x800000p-23f, 0x0p0f);
}



void HudGauge_SetSwitching(s32 side, s32 switching) {
    if (gHudGauge->switching[side] != switching) {
        if (switching) {
            Ramp_Start(&gHudGauge->slide[side], 0x999999p-25f, 0x0p0f, 0x800000p-23f);
        } else {
            Ramp_Start(&gHudGauge->slide[side], 0x999999p-25f, 0x800000p-23f, 0x0p0f);
        }
        if (!switching) {
            gHudGauge->hpShown[side] = 0;
            gHudGauge->kiShown[side] = 0;
        }
    }
    gHudGauge->switching[side] = switching;
}




void HudGauge_Init(HudBGroup * __ptr32 __uptr *out, void *res) {
    HudBSprite * __ptr32 __uptr spr;
    HudBGroup * __ptr32 __uptr grp;
    s32 i;

    gHudGauge = Heap_Alloc(sizeof(HudBWork), 0x20, 0, 2);
    memset(gHudGauge, 0, sizeof(HudBWork));
    gHudGauge->spr = Heap_Alloc(76 * sizeof(HudBSprite), 0x20, 0, 2);
    memset(gHudGauge->spr, 0, 76 * sizeof(HudBSprite));
    gHudGauge->grp = Heap_Alloc(12 * sizeof(HudBGroup), 0x20, 0, 2);
    memset(gHudGauge->grp, 0, 12 * sizeof(HudBGroup));
    gHudGauge->res = res;
    for (i = 0; i < 2; i++) {
        gHudGauge->statState[i] = -1;
    }
    for (i = 0; i < 2; i++) {
        gHudGauge->faceRes[i] = 0;
        gHudGauge->obj[i] = 0;
    }
    spr = &gHudGauge->spr[0];
    HudSprite_InitTex(spr, res, 6, 0);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[7];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0x30, 0x40);
    HudSprite_Move(spr, 0xA0, 0);
    spr = &gHudGauge->spr[8];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0, 0x10);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[5];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0x30, 0x40);
    HudSprite_Move(spr, 0xA0, 0);
    spr = &gHudGauge->spr[6];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0, 0x10);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[2];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0x30, 0x40);
    HudSprite_Move(spr, 0xA0, 0);
    spr = &gHudGauge->spr[3];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0, 0x10);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[1];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0, 0x10);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[4];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_SetRect(spr, 0, 0xA0, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0xA0, 0, 0x10);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[9];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[10];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 9, 0);
    spr = &gHudGauge->spr[11];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 0x12, 0);
    spr = &gHudGauge->spr[12];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 0x1B, 0);
    spr = &gHudGauge->spr[13];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 0x24, 0);
    spr = &gHudGauge->spr[14];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x10, 0x10, 0x20);
    HudSprite_Move(spr, 0x2D, 0);
    spr = &gHudGauge->spr[15];
    HudSprite_InitTex(spr, res, 8, 3);
    HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
    HudSprite_Move(spr, 0x20, 0);
    spr = &gHudGauge->spr[16];
    HudSprite_InitTex(spr, res, 8, 3);
    HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
    HudSprite_Move(spr, 0x18, 0);
    spr = &gHudGauge->spr[17];
    HudSprite_InitTex(spr, res, 8, 3);
    HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
    HudSprite_Move(spr, 0x10, 0);
    spr = &gHudGauge->spr[18];
    HudSprite_InitTex(spr, res, 8, 3);
    HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
    HudSprite_Move(spr, 8, 0);
    spr = &gHudGauge->spr[19];
    HudSprite_InitTex(spr, res, 8, 3);
    HudSprite_SetRect(spr, 0, 0xE, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x1E, 0x10, 0x21);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[20];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x1C, 0);
    spr = &gHudGauge->spr[21];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x15, 0);
    spr = &gHudGauge->spr[22];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0xE, 0);
    spr = &gHudGauge->spr[23];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 7, 0);
    spr = &gHudGauge->spr[24];
    HudSprite_InitTex(spr, res, 8, 2);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[25];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x1C, 0);
    spr = &gHudGauge->spr[26];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x15, 0);
    spr = &gHudGauge->spr[27];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0xE, 0);
    spr = &gHudGauge->spr[28];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 7, 0);
    spr = &gHudGauge->spr[29];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[30];
    HudSprite_InitTex(spr, res, 8, 5);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x1C, 0);
    spr = &gHudGauge->spr[31];
    HudSprite_InitTex(spr, res, 8, 5);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0x15, 0);
    spr = &gHudGauge->spr[32];
    HudSprite_InitTex(spr, res, 8, 5);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0xE, 0);
    spr = &gHudGauge->spr[33];
    HudSprite_InitTex(spr, res, 8, 5);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 7, 0);
    spr = &gHudGauge->spr[34];
    HudSprite_InitTex(spr, res, 8, 5);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x11);
    HudSprite_SetUv(spr, 0x10, 0x20, 0x10, 0x21);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[35];
    HudSprite_InitTex(spr, res, 0xE, 0);
    HudSprite_SetRect(spr, -32, 0, 0, 0x20);
    HudSprite_SetUv(spr, 0, 0x20, 0, 0x20);
    HudSprite_Move(spr, 0xA, -6);
    spr = &gHudGauge->spr[36];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x30, 0, 0xC);
    HudSprite_SetUv(spr, 0, 0x30, 0, 0xC);
    HudSprite_Move(spr, 0x1B, 0x2E);
    spr = &gHudGauge->spr[37];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_SetRect(spr, 0, 0x1A, 0, 6);
    HudSprite_SetUv(spr, 0xC0, 0xDA, 0, 6);
    HudSprite_Move(spr, 5, 3);
    spr = &gHudGauge->spr[38];
    HudSprite_InitTex(spr, res, 8, 1);
    HudSprite_SetRect(spr, 0, 0x1A, 0, 6);
    HudSprite_SetUv(spr, 0xA1, 0xBB, 0, 6);
    HudSprite_Move(spr, 5, 3);
    spr = &gHudGauge->spr[39];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x2A, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x2A, 0x16, 0x2C);
    HudSprite_Move(spr, 0, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[40];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x2A, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x2A, 0x16, 0x2C);
    HudSprite_Move(spr, 0x18, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[41];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x2A, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x2A, 0x16, 0x2C);
    HudSprite_Move(spr, 0x30, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[42];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x2A, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x2A, 0x16, 0x2C);
    HudSprite_Move(spr, 0x48, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[43];
    HudSprite_InitTex(spr, res, 0x13, 0);
    HudSprite_Move(spr, 5, -5);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[44];
    HudSprite_InitTex(spr, res, 0x14, 0);
    HudSprite_Move(spr, 5, -5);
    HudSprite_Move(spr, 0x18, 0);
    spr = &gHudGauge->spr[45];
    HudSprite_InitTex(spr, res, 0x15, 0);
    HudSprite_Move(spr, 5, -5);
    HudSprite_Move(spr, 0x30, 0);
    spr = &gHudGauge->spr[46];
    HudSprite_InitTex(spr, res, 0x16, 0);
    HudSprite_Move(spr, 5, -5);
    HudSprite_Move(spr, 0x48, 0);
    spr = &gHudGauge->spr[47];
    HudSprite_InitTex(spr, res, 7, 0);
    spr = &gHudGauge->spr[48];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 0, 0x30, 1, 0xB);
    HudSprite_SetUv(spr, 0, 0x30, 0xC, 0x16);
    HudSprite_Move(spr, 0x1B, 0x2E);
    spr = &gHudGauge->spr[49];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 3, 0x27, 1, 0x15);
    HudSprite_SetUv(spr, 0, 0x24, 0x2C, 0x40);
    HudSprite_Move(spr, 0, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[50];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 3, 0x27, 1, 0x15);
    HudSprite_SetUv(spr, 0, 0x24, 0x2C, 0x40);
    HudSprite_Move(spr, 0x18, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[51];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 3, 0x27, 1, 0x15);
    HudSprite_SetUv(spr, 0, 0x24, 0x2C, 0x40);
    HudSprite_Move(spr, 0x30, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[52];
    HudSprite_InitTex(spr, res, 0xF, 0);
    HudSprite_SetRect(spr, 3, 0x27, 1, 0x15);
    HudSprite_SetUv(spr, 0, 0x24, 0x2C, 0x40);
    HudSprite_Move(spr, 0x48, 0);
    HudSprite_Move(spr, 0x66, 0x18);
    spr = &gHudGauge->spr[53];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0, 0x40, 0, 0x40);
    spr = &gHudGauge->spr[54];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x40, 0x80, 0, 0x40);
    spr = &gHudGauge->spr[55];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x80, 0xC0, 0, 0x40);
    spr = &gHudGauge->spr[56];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0xC0, 0x100, 0, 0x40);
    spr = &gHudGauge->spr[57];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0, 0x40, 0x40, 0x80);
    spr = &gHudGauge->spr[58];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x40, 0x80, 0x40, 0x80);
    spr = &gHudGauge->spr[59];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x80, 0xC0, 0x40, 0x80);
    spr = &gHudGauge->spr[60];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0xC0, 0x100, 0x40, 0x80);
    spr = &gHudGauge->spr[61];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x40, 0x80, 0, 0x40);
    spr = &gHudGauge->spr[62];
    HudSprite_InitTex(spr, res, 0x10, 0);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    HudSprite_SetUv(spr, 0x80, 0xC0, 0, 0x40);
    spr = &gHudGauge->spr[64];
    HudSprite_Show(spr, 1);
    HudSprite_InitPlain(spr, 0x80, 0x80, 0x80, 0x80);
    HudSprite_SetRect(spr, 0, 0x40, 0, 0x40);
    spr = &gHudGauge->spr[65];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x13, 0, 0x16);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[66];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x13, 0, 0x16);
    HudSprite_Move(spr, 8, 0);
    spr = &gHudGauge->spr[67];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x13, 0, 0x16);
    HudSprite_Move(spr, 0x10, 0);
    spr = &gHudGauge->spr[68];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x13, 0, 0x16);
    HudSprite_Move(spr, 0x18, 0);
    spr = &gHudGauge->spr[69];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0, 0x13, 0, 0x16);
    HudSprite_Move(spr, 0x20, 0);
    spr = &gHudGauge->spr[70];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0x20, 0x33, 0, 0x16);
    HudSprite_Move(spr, 0, 0);
    spr = &gHudGauge->spr[71];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0x20, 0x33, 0, 0x16);
    HudSprite_Move(spr, 8, 0);
    spr = &gHudGauge->spr[72];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0x20, 0x33, 0, 0x16);
    HudSprite_Move(spr, 0x10, 0);
    spr = &gHudGauge->spr[73];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0x20, 0x33, 0, 0x16);
    HudSprite_Move(spr, 0x18, 0);
    spr = &gHudGauge->spr[74];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x13, 0, 0x16);
    HudSprite_SetUv(spr, 0x20, 0x33, 0, 0x16);
    HudSprite_Move(spr, 0x20, 0);
    spr = &gHudGauge->spr[75];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x12, 0);
    HudSprite_SetRect(spr, -32, 0, 0, 0x20);
    HudSprite_SetUv(spr, 0, 0x20, 0, 0x20);
    HudSprite_Move(spr, 0xA, -6);
    grp = &gHudGauge->grp[9];
    grp->x = 102;
    grp->y = 24;
    grp->sprCount = 4;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[43];
    grp->sprList[1] = &gHudGauge->spr[44];
    grp->sprList[2] = &gHudGauge->spr[45];
    grp->sprList[3] = &gHudGauge->spr[46];
    grp->update = HudGauge_UpdateStatIcons;
    grp->draw = HudGauge_DrawSprites;
    grp = &gHudGauge->grp[10];
    grp->sprCount = 10;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[53];
    grp->sprList[1] = &gHudGauge->spr[54];
    grp->sprList[2] = &gHudGauge->spr[55];
    grp->sprList[3] = &gHudGauge->spr[56];
    grp->sprList[4] = &gHudGauge->spr[57];
    grp->sprList[5] = &gHudGauge->spr[58];
    grp->sprList[6] = &gHudGauge->spr[59];
    grp->sprList[7] = &gHudGauge->spr[60];
    grp->sprList[8] = &gHudGauge->spr[61];
    grp->sprList[9] = &gHudGauge->spr[62];
    grp->update = HudGauge_UpdateAura;
    grp->draw = HudGauge_DrawAura;
    grp = &gHudGauge->grp[8];
    grp->x = 29;
    grp->y = 46;
    grp->sprCount = 3;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[35];
    grp->sprList[1] = &gHudGauge->spr[38];
    grp->sprList[2] = &gHudGauge->spr[75];
    grp->update = HudGauge_UpdateBlast;
    grp->draw = HudGauge_DrawBlast;
    grp = &gHudGauge->grp[3];
    grp->x = 69;
    grp->y = 9;
    grp->sprCount = 8;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[1];
    grp->sprList[1] = &gHudGauge->spr[2];
    grp->sprList[2] = &gHudGauge->spr[3];
    grp->sprList[3] = &gHudGauge->spr[4];
    grp->sprList[4] = &gHudGauge->spr[5];
    grp->sprList[5] = &gHudGauge->spr[6];
    grp->sprList[6] = &gHudGauge->spr[7];
    grp->sprList[7] = &gHudGauge->spr[8];
    grp->update = HudGauge_UpdateHpTrail;
    grp->draw = HudGauge_DrawHp;
    grp = &gHudGauge->grp[2];
    grp->x = 73;
    grp->y = 2;
    grp->sprCount = 6;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[9];
    grp->sprList[1] = &gHudGauge->spr[10];
    grp->sprList[2] = &gHudGauge->spr[11];
    grp->sprList[3] = &gHudGauge->spr[12];
    grp->sprList[4] = &gHudGauge->spr[13];
    grp->sprList[5] = &gHudGauge->spr[14];
    grp->draw = HudGauge_DrawHpBarCount;
    grp->update = 0;
    grp = &gHudGauge->grp[5];
    grp->x = -3;
    grp->y = -3;
    grp->sprCount = 5;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[65];
    grp->sprList[1] = &gHudGauge->spr[66];
    grp->sprList[2] = &gHudGauge->spr[67];
    grp->sprList[3] = &gHudGauge->spr[68];
    grp->sprList[4] = &gHudGauge->spr[69];
    grp->update = HudGauge_UpdateKiLamps;
    grp->draw = HudGauge_DrawSprites;
    grp = &gHudGauge->grp[7];
    grp->x = -3;
    grp->y = -3;
    grp->sprCount = 5;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[70];
    grp->sprList[1] = &gHudGauge->spr[71];
    grp->sprList[2] = &gHudGauge->spr[72];
    grp->sprList[3] = &gHudGauge->spr[73];
    grp->sprList[4] = &gHudGauge->spr[74];
    grp->update = HudGauge_UpdateMaxPowerLamps;
    grp->draw = HudGauge_DrawSprites;
    grp = &gHudGauge->grp[4];
    grp->sprCount = 15;
    grp->x = 64;
    grp->y = 27;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[15];
    grp->sprList[1] = &gHudGauge->spr[16];
    grp->sprList[2] = &gHudGauge->spr[17];
    grp->sprList[3] = &gHudGauge->spr[18];
    grp->sprList[4] = &gHudGauge->spr[19];
    grp->sprList[5] = &gHudGauge->spr[20];
    grp->sprList[6] = &gHudGauge->spr[21];
    grp->sprList[7] = &gHudGauge->spr[22];
    grp->sprList[8] = &gHudGauge->spr[23];
    grp->sprList[9] = &gHudGauge->spr[24];
    grp->sprList[10] = &gHudGauge->spr[25];
    grp->sprList[11] = &gHudGauge->spr[26];
    grp->sprList[12] = &gHudGauge->spr[27];
    grp->sprList[13] = &gHudGauge->spr[28];
    grp->sprList[14] = &gHudGauge->spr[29];
    grp->childCount = 1;
    grp->childList = Heap_Alloc(grp->childCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->childList, 0, grp->childCount * sizeof(void * __ptr32 __uptr ));
    grp->childList[0] = &gHudGauge->grp[5];
    grp->draw = HudGauge_DrawSprites;
    grp->update = HudGauge_UpdateKi;
    grp = &gHudGauge->grp[6];
    grp->x = 64;
    grp->y = 27;
    grp->sprCount = 5;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[30];
    grp->sprList[1] = &gHudGauge->spr[31];
    grp->sprList[2] = &gHudGauge->spr[32];
    grp->sprList[3] = &gHudGauge->spr[33];
    grp->sprList[4] = &gHudGauge->spr[34];
    grp->childCount = 1;
    grp->childList = Heap_Alloc(grp->childCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->childList, 0, grp->childCount * sizeof(void * __ptr32 __uptr ));
    grp->childList[0] = &gHudGauge->grp[7];
    grp->draw = HudGauge_DrawSprites;
    grp->update = HudGauge_UpdateMaxPower;
    grp = &gHudGauge->grp[11];
    grp->x = 16;
    grp->y = 3;
    grp->sprCount = 1;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[64];
    grp->draw = HudGauge_DrawFace;
    grp->update = 0;
    grp = &gHudGauge->grp[1];
    grp->x = -2;
    grp->sprCount = 6;
    grp->y = 8;
    grp->sprList = Heap_Alloc(grp->sprCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->sprList, 0, grp->sprCount * sizeof(void * __ptr32 __uptr ));
    grp->sprList[0] = &gHudGauge->spr[0];
    grp->sprList[1] = &gHudGauge->spr[36];
    grp->sprList[2] = &gHudGauge->spr[39];
    grp->sprList[3] = &gHudGauge->spr[40];
    grp->sprList[4] = &gHudGauge->spr[41];
    grp->sprList[5] = &gHudGauge->spr[42];
    grp->childCount = 8;
    grp->childList = Heap_Alloc(grp->childCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->childList, 0, grp->childCount * sizeof(void * __ptr32 __uptr ));
    grp->childList[0] = &gHudGauge->grp[10];
    grp->childList[1] = &gHudGauge->grp[2];
    grp->childList[2] = &gHudGauge->grp[3];
    grp->childList[3] = &gHudGauge->grp[4];
    grp->childList[4] = &gHudGauge->grp[6];
    grp->childList[5] = &gHudGauge->grp[8];
    grp->childList[6] = &gHudGauge->grp[9];
    grp->childList[7] = &gHudGauge->grp[11];
    grp->update = HudGauge_UpdatePanel;
    grp->draw = HudGauge_DrawSprites;
    grp = &gHudGauge->grp[0];
    grp->childCount = 1;
    grp->x = 0;
    grp->y = 0;
    grp->childList = Heap_Alloc(grp->childCount * sizeof(void * __ptr32 __uptr ), 0x20, 0, 2);
    memset(grp->childList, 0, grp->childCount * sizeof(void * __ptr32 __uptr ));
    grp->childList[0] = &gHudGauge->grp[1];
    grp->update = HudGauge_UpdateRoot;
    grp->draw = 0;
    *out = gHudGauge->grp;
}
# 1775 "/src/port/build/gen/src/src/battle/hud_b.c"
extern s32 BtlChar_GetCount(void);
extern s32 Port_Team(s32 i);
extern void *BtlChar_FindBySide(s32 side);
extern s32 BtlSide_GetHp(s32 side);
extern s32 BtlSide_GetKi(s32 side);
extern void HudNode_Draw(HudBGroup *node, s32 mirror);
extern int Port_HudTestRows(void);

static s32 sHudExtraShown[16];
static s32 sHudExtraDrain[16];
static s32 sHudExtraFighter;
static s32 sHudExtraPlace;
static HudBGroup sHudExtraNode;


static void HudExtra_Tex(s32 sub, s32 x0, s32 x1, s32 y0, s32 y1, s32 u0, s32 u1, s32 v0, s32 v1, s32 lum) {
    HudBSprite piece;

    memset(&piece, 0, sizeof(piece));
    HudSprite_InitTex(&piece, gHudGauge->res, 8, sub);
    HudSprite_SetRect(&piece, x0, x1, y0, y1);
    HudSprite_SetUv(&piece, u0, u1, v0, v1);
    HudSprite_SetColor(&piece, lum, lum, lum, 0x80);
    HudSprite_Draw(&piece, gHudGauge->res, 0);
}


static void HudExtra_Plain(s32 x0, s32 x1, s32 y0, s32 y1, s32 r, s32 g, s32 b, s32 a) {
    HudBSprite piece;

    memset(&piece, 0, sizeof(piece));
    HudSprite_InitPlain(&piece, r, g, b, a);
    HudSprite_SetRect(&piece, x0, x1, y0, y1);
    HudSprite_Draw(&piece, gHudGauge->res, 0);
}


static s32 HudExtra_HpSub(s32 bars) {
    return bars >= 7 ? 5 : bars >= 2 ? 1 : bars > 0 ? 4 : 3;
}


static s32 HudExtra_HpWidth(s32 rem) {
    s32 w = rem * 80 / 10000;
    return w < 2 && rem != 0 ? 2 : w;
}


static void HudExtra_DrawRow(void) {
    s32 i = sHudExtraFighter;
    s32 hp = BtlSide_GetHp(i);

    s32 ki = BtlSide_GetKi(i);
    s32 dead = hp <= 0 || BtlCtrl_IsActiveDead(i);
    s32 lum = dead ? 0x30 : 0x80;
    s32 shown, rem, bars, rem2, bars2, w, k;
    HudBObj * __ptr32 __uptr obj = BtlCtrl_GetObj(i);

    if (hp < 0) {
        hp = 0;
    }

    if (!(Battle_GetWork()->flags & 0x100)) {
        if (hp < sHudExtraShown[i]) {
            s32 gap = sHudExtraShown[i] - hp;
            s32 drain = gap > 20000 ? 200 : gap > 10000 ? 150 : gap > 5000 ? 120 : 100;
            sHudExtraDrain[i] = ((sHudExtraDrain[i]) < (drain) ? (drain) : (sHudExtraDrain[i]));
            sHudExtraShown[i] -= sHudExtraDrain[i];
            if (sHudExtraShown[i] < hp) {
                sHudExtraShown[i] = hp;
            }
        } else {
            sHudExtraShown[i] = hp;
            sHudExtraDrain[i] = 100;
        }
    }
    shown = sHudExtraShown[i] < hp ? hp : sHudExtraShown[i];
    rem = shown % 10000;
    bars = shown / 10000;
    if (rem == 0 && bars != 0) {
        rem = 10000;
        bars--;
    }
    rem2 = hp % 10000;
    bars2 = hp / 10000;
    if (rem2 == 0 && bars2 != 0) {
        rem2 = 10000;
        bars2--;
    }


    HudExtra_Plain(0, 18 + 80 + 2, 0, 16, 0x08, 0x0C, 0x20, 0x50);

    if (obj != 0 && obj->faceRes != 0) {
        HudBSprite face;

        memset(&face, 0, sizeof(face));
        obj->faceRes->tex[sHudExtraPlace].mark = 0;
        HudSprite_InitTex(&face, obj->faceRes, sHudExtraPlace, 0);
        HudSprite_SetRect(&face, 1, 15, 1, 15);
        HudSprite_SetColor(&face, lum, lum, lum, 0x80);
        HudSprite_SetMirror(&face, sHudExtraPlace);
        HudSprite_DrawAt(&face, obj->faceRes, 0, 0x2C00, 0x2CD0);
    }


    HudExtra_Tex(1, 18, 18 + 80, 1, 9, 0, 160, 0, 16, 0x14);
    if (bars > 0) {
        ({ __auto_type __r2l6 = (lum); __auto_type __r2l7 = (18 + 80); __auto_type __r2l8 = (HudExtra_HpSub(bars - 1)); HudExtra_Tex(__r2l8, 18, __r2l7, 1, 9, 0, 160, 0, 16, __r2l6); });
    }
    if (shown != hp) {
        w = HudExtra_HpWidth(rem);


        HudExtra_Tex(2, 18, 18 + (w < 32 ? w : 32), 5, 9, 0, 2, 8, 16, lum);
        if (w > 32) {
            HudExtra_Tex(2, 18 + 32, 18 + w, 1, 9, 64, w * 2, 0, 16, lum);
        }
    }
    w = bars2 < bars ? 0 : HudExtra_HpWidth(rem2);
    if (w != 0) {
        ({ __auto_type __r2l9 = (lum); __auto_type __r2l10 = (w * 2); __auto_type __r2l11 = (18 + w); __auto_type __r2l12 = (HudExtra_HpSub(bars)); HudExtra_Tex(__r2l12, 18, __r2l11, 1, 9, 0, __r2l10, 0, 16, __r2l9); });
    }

    for (k = 0; k < 5; k++) {
        s32 n = ki >= (k + 1) * 20000 ? 14 : ki <= k * 20000 ? 0 : (ki - k * 20000) * 14 / 20000;

        HudExtra_Tex(0, 18 + k * 5, 18 + 7 + k * 5, 9, 16, 0x10, 0x1E, 0x10, 0x1E, 0x28);
        if (n != 0) {
            HudExtra_Tex(1, 18 + k * 5, 18 + 7 + k * 5, 16 - n / 2, 16, 0x10, 0x1E, 0x1E - n, 0x1E, lum);
        }
    }

    for (k = 0; k < bars && k < 6; k++) {
        HudExtra_Tex(1, 18 + 32 + k * 5, 18 + 40 + k * 5, 9, 16, 0, 0x10, 0x11, 0x1F, lum);
    }
}

static void HudExtra_DrawTargetMark(void);
# 1923 "/src/port/build/gen/src/src/battle/hud_b.c"
typedef f32 HudXMtx[4][4];
extern void Mtx_StoreIdentity(HudXMtx m);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_MulMtx(HudXMtx m);
extern void HudGfx_ClearAlpha(void);
extern void HudNode_Update(HudBGroup *node);
extern s32 BtlSide_GetBlast(s32 side);
extern s32 BtlSide_GetMaxPower(s32 side);
extern s32 BtlSide_GetParamUnk2C(s32 side);
extern s32 BtlSide_TestFlagBE(s32 side);



typedef struct HudMiniSlot {
    HudBShake shake[3];
    s32 hpShown, hp, auraAlpha;
    Ramp lowHpPulse;
    s32 blast, ki, kiShown;
    Ramp kiBarFlash, kiFullPulse;
    s32 maxPower;
    Ramp blastFlash;
    u32 statMask, statPos;
    s32 kiReserve;
    u32 statPrev;
    s32 statTo[4], statFrom[4];
    Ramp statRamp;
    s32 statState;
    Ramp hpBarFade;
    HudBRes * __ptr32 __uptr faceRes;
    HudBObj * __ptr32 __uptr obj;
    s32 switching;
    Ramp slide;
    s32 hpDrain, kiDrain;
    Ramp kiReservePulse;
} HudMiniSlot;
static HudMiniSlot sHudMini[16];
static s32 sHudMiniUsed[16];

static void HudMini_Swap(void *a, void *b, u32 size) {
    u8 t[64];
    u32 n;
    for (n = 0; n < size; n += sizeof(t)) {
        u32 c = size - n < sizeof(t) ? size - n : sizeof(t);
        memcpy(t, (u8 * __ptr32 __uptr )a + n, c);
        memcpy((u8 * __ptr32 __uptr )a + n, (u8 * __ptr32 __uptr )b + n, c);
        memcpy((u8 * __ptr32 __uptr )b + n, t, c);
    }
}


static void HudMini_Copy(void *a, void *b, u32 size) {
    memcpy(a, b, size);
}
static void HudMini_Each(HudMiniSlot *m, s32 k, void (*op)(void *, void *, u32)) {
    HudBWork * __ptr32 __uptr w = gHudGauge;

    ((__typeof__(*(op)) *)(op))(m->shake, w->shake[k], sizeof(m->shake));
    ((__typeof__(*(op)) *)(op))(&m->hpShown, &w->hpShown[k], sizeof(m->hpShown)); ((__typeof__(*(op)) *)(op))(&m->hp, &w->hp[k], sizeof(m->hp)); ((__typeof__(*(op)) *)(op))(&m->auraAlpha, &w->auraAlpha[k], sizeof(m->auraAlpha)); ((__typeof__(*(op)) *)(op))(&m->lowHpPulse, &w->lowHpPulse[k], sizeof(m->lowHpPulse)); ((__typeof__(*(op)) *)(op))(&m->blast, &w->blast[k], sizeof(m->blast)); ((__typeof__(*(op)) *)(op))(&m->ki, &w->ki[k], sizeof(m->ki)); ((__typeof__(*(op)) *)(op))(&m->kiShown, &w->kiShown[k], sizeof(m->kiShown));
    ((__typeof__(*(op)) *)(op))(&m->kiBarFlash, &w->kiBarFlash[k], sizeof(m->kiBarFlash)); ((__typeof__(*(op)) *)(op))(&m->kiFullPulse, &w->kiFullPulse[k], sizeof(m->kiFullPulse)); ((__typeof__(*(op)) *)(op))(&m->maxPower, &w->maxPower[k], sizeof(m->maxPower)); ((__typeof__(*(op)) *)(op))(&m->blastFlash, &w->blastFlash[k], sizeof(m->blastFlash)); ((__typeof__(*(op)) *)(op))(&m->statMask, &w->statMask[k], sizeof(m->statMask)); ((__typeof__(*(op)) *)(op))(&m->statPos, &w->statPos[k], sizeof(m->statPos));
    ((__typeof__(*(op)) *)(op))(&m->kiReserve, &w->kiReserve[k], sizeof(m->kiReserve)); ((__typeof__(*(op)) *)(op))(&m->statPrev, &w->statPrev[k], sizeof(m->statPrev)); ((__typeof__(*(op)) *)(op))(m->statTo, w->statTo[k], sizeof(m->statTo));
    ((__typeof__(*(op)) *)(op))(m->statFrom, w->statFrom[k], sizeof(m->statFrom)); ((__typeof__(*(op)) *)(op))(&m->statRamp, &w->statRamp[k], sizeof(m->statRamp)); ((__typeof__(*(op)) *)(op))(&m->statState, &w->statState[k], sizeof(m->statState));
    ((__typeof__(*(op)) *)(op))(&m->hpBarFade, &w->hpBarFade[k], sizeof(m->hpBarFade)); ((__typeof__(*(op)) *)(op))(&m->faceRes, &w->faceRes[k], sizeof(m->faceRes)); ((__typeof__(*(op)) *)(op))(&m->obj, &w->obj[k], sizeof(m->obj)); ((__typeof__(*(op)) *)(op))(&m->switching, &w->switching[k], sizeof(m->switching)); ((__typeof__(*(op)) *)(op))(&m->slide, &w->slide[k], sizeof(m->slide)); ((__typeof__(*(op)) *)(op))(&m->hpDrain, &w->hpDrain[k], sizeof(m->hpDrain));
    ((__typeof__(*(op)) *)(op))(&m->kiDrain, &w->kiDrain[k], sizeof(m->kiDrain)); ((__typeof__(*(op)) *)(op))(&m->kiReservePulse, &w->kiReservePulse[k], sizeof(m->kiReservePulse));

}




static void HudExtra_DrawGaugeIn(HudMiniSlot *m, s32 *used, s32 i, s32 place, f32 scale, f32 top, f32 dx, s32 anchor) {
    s32 k = ((0) ^ Port_HudSwap()) == place ? 0 : 1;
    s32 was = gHudGauge->side;
    Ramp slideAll = gHudGauge->slideAll;
    HudXMtx mtx;
    s32 hp = BtlSide_GetHp(i);
    HudBSprite savedSprites[76];HudBGroup savedGroups[12];
    memcpy(savedSprites,gHudGauge->spr,sizeof(savedSprites));memcpy(savedGroups,gHudGauge->grp,sizeof(savedGroups));

    if (!*used) {
        *used = 1;
        HudMini_Each(m, k, HudMini_Copy);
        m->hpShown = hp > 0 ? hp : 0;
        m->hp = m->hpShown;
        m->kiShown = BtlSide_GetKi(i);
        m->switching = 0;
        m->slide.value = 0x0p0f;
    }
    HudMini_Each(m, k, HudMini_Swap);
    sHudMiniWho = i;
    HudGauge_SetHp(k, hp);
    ({ __auto_type __r2l13 = (BtlSide_GetKi(i)); __auto_type __r2l14 = (k); HudGauge_SetKi(__r2l14, __r2l13); });
    ({ __auto_type __r2l15 = (BtlSide_TestFlagBE(i) ? BtlSide_GetParamUnk2C(i) : 0); __auto_type __r2l16 = (k); HudGauge_SetKiReserve(__r2l16, __r2l15); });
    ({ __auto_type __r2l17 = (BtlSide_GetBlast(i)); __auto_type __r2l18 = (k); HudGauge_SetBlast(__r2l18, __r2l17); });
    ({ __auto_type __r2l19 = (BtlSide_GetMaxPower(i)); __auto_type __r2l20 = (k); HudGauge_SetMaxPower(__r2l20, __r2l19); });
    ({ __auto_type __r2l21 = (BtlCtrl_GetObj(i)); __auto_type __r2l22 = (k); HudGauge_SetFighter(__r2l22, __r2l21); });
    gHudGauge->switching[k] = 0;
    Vu0Cur_Push();
    Mtx_StoreIdentity(mtx);
    mtx[0][0] = scale;
    mtx[1][1] = scale;

    mtx[3][0] = dx;
    mtx[3][1] = top;
    Vu0Cur_MulMtx(mtx);
    HudGfx_ClearAlpha();
    HudGauge_SelectSide(k);
    Port_GsMarker(anchor);
    {

        extern void Port_GsMarkerForce(int effect);
        Port_GsMarkerForce(anchor == 0x12 ? 0x12 : 0);
        HudNode_Update(gHudGauge->grp);
        HudNode_Draw(gHudGauge->grp, 0);
        Port_GsMarkerForce(0);
    }
    Vu0Cur_Pop();
    sHudMiniWho = -1;
    HudMini_Each(m, k, HudMini_Swap);
    gHudGauge->slideAll = slideAll;
    HudGauge_SelectSide(was);
    memcpy(gHudGauge->spr,savedSprites,sizeof(savedSprites));memcpy(gHudGauge->grp,savedGroups,sizeof(savedGroups));
}
static void HudExtra_DrawGauge(s32 i, s32 place, f32 scale, f32 top, f32 dx) {
    HudExtra_DrawGaugeIn(&sHudMini[i], &sHudMiniUsed[i], i, place, scale, top, dx, place ? 0x11 : 0x10);
}
# 2059 "/src/port/build/gen/src/src/battle/hud_b.c"
static HudMiniSlot sHudPart[8];
static s32 sHudPartUsed[8], sHudPartWho[8];

s32 Port_MultiHud(void) {
    extern s32 Battle_IsSplitScreen(void);
    return BtlChar_GetCount() > 2 && Battle_IsSplitScreen();
}



s32 Port_HudPartCount(void) {
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0)return n;}
    extern s32 Port_QuadMode(void);
    extern s32 Port_QuadThree(void);
    return Port_QuadMode() ? (Port_QuadThree() ? 3 : 4) : 2;
}
extern int FreeViewActor(int);
s32 Port_HudPartFighter(s32 r) {
    {int a=FreeViewActor(r);if(a>=0)return Port_Spectated(a);}
    {extern int Port_FusionViews(int);if(Port_FusionViews(-1)>0)return Port_FusionViews(r);}
    extern s32 Port_QuadMode(void);
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_Spectated(s32 p);
    return Port_Spectated((Port_QuadMode()||(((Port_TagTourActive()&&Port_TagTourViews()==2)||Port_CoopPlayerViews()==2))) ? Port_QuarterFighter(r) : r);
}

static void HudExtra_DrawParts(void) {
    extern s32 Port_QuadMode(void);
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_Spectated(s32 p);
    extern s32 Port_CamTarget(s32 i);
    extern s32 gPortTarget[];
    extern s32 Port_QuadThree(void);
    s32 quad = Port_QuadMode(), n = Port_HudPartCount(), r, role, three = Port_QuadThree();

    for (r = 0; r < n; r++) {
        int freeActor=quad?-1:FreeViewActor(r);
        s32 me = quad ? Port_QuarterFighter(r) : freeActor>=0?freeActor:r;
        s32 w = Port_Spectated(me);
        s32 t = w == me ? Port_CamTarget(me) : gPortTarget[w];
        f32 top = quad && r >= 2 ? 0xe40000p-16f : 0x800000p-22f;
        s32 right = r & 1;
        s32 wide = three && r == 2;

        for (role = 0; role < 2; role++) {
            s32 slot = r * 2 + role, who = role == 0 ? w : t;
            if ((u32)who >= (u32)BtlChar_GetCount() || (role == 1 && who == w)) {
                continue;
            }
            if (sHudPartWho[slot] != who + 1) {
                sHudPartWho[slot] = who + 1;
                sHudPartUsed[slot] = 0;
            }
            if (role == 0) {
                ({ __auto_type __r2l23 = (right ? 0x12 : 0x10); __auto_type __r2l24 = (right ? 0x8c0000p-15f : 0x0p0f); __auto_type __r2l25 = (top); __auto_type __r2l26 = (0x800000p-24f); __auto_type __r2l27 = (((0) ^ Port_HudSwap())); __auto_type __r2l28 = (who); __auto_type __r2l29 = (&sHudPartUsed[slot]); __auto_type __r2l30 = (&sHudPart[slot]); HudExtra_DrawGaugeIn(__r2l30, __r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24, __r2l23); });
            } else {
                ({ __auto_type __r2l31 = (right || wide ? 0x11 : 0x12); __auto_type __r2l32 = (right || wide ? 0x0p0f : 0x8b8000p-15f); __auto_type __r2l33 = (top); __auto_type __r2l34 = (0x800000p-24f); __auto_type __r2l35 = (((1) ^ Port_HudSwap())); __auto_type __r2l36 = (who); __auto_type __r2l37 = (&sHudPartUsed[slot]); __auto_type __r2l38 = (&sHudPart[slot]); HudExtra_DrawGaugeIn(__r2l38, __r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31); });
            }
        }
    }
}

static void HudExtra_DrawMini(s32 i, s32 place, s32 slot) {
    HudExtra_DrawGauge(i, place, 0x800000p-24f, (f32)(74 + slot * 30), 0x800000p-22f);
}


void HudGauge_DrawExtras(void) {
    s32 used[2] = { 0, 0 };
    s32 count;
    s32 i;

    {extern int Port_Setting(const char*,int);int style=Port_Setting("mod_hud_style",1);if(style!=0){ if(style==3)HudExtra_DrawTargetMark();return;}}
    if (BtlChar_FindBySide(0) == 0) {
        return;
    }
    count = BtlChar_GetCount();
    {



        extern s32 Port_QuadMode(void);
        extern s32 Port_QuarterFighter(s32 q);
        extern s32 Port_Spectated(s32 p);
        if (Port_MultiHud()) {
            HudExtra_DrawParts();
            HudExtra_DrawTargetMark();
            Port_GsMarker(((1) ^ Port_HudSwap()) ? 0x11 : 0x10);
            return;
        }
    }
    for (i = 0; i < count && i < 16; i++) {



        s32 team = Port_Team(i);
        extern int BulmaGuest(int),BulmaRotating(void); if(BulmaGuest(i))continue;
        if (count < 3 || i == (sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(0)) || i == (sHudMiniWho >= 0 ? sHudMiniWho : Port_HudFighter(1))) {
            continue;
        }
        if (i >= 2) {
            extern s32 Port_FightConsumed(s32 k);
            if (Port_FightConsumed(i - 2)) {
                continue;
            }
        }
        if(BulmaRotating()) team=team==Port_Team(Port_HudFighter(0))?0:1;
        s32 place = team == 0 ? ((0) ^ Port_HudSwap()) : team == 1 ? ((1) ^ Port_HudSwap()) : used[((1) ^ Port_HudSwap())] <= used[((0) ^ Port_HudSwap())] ? ((1) ^ Port_HudSwap()) : ((0) ^ Port_HudSwap());
        s32 n;


        for (n = Port_HudTestRows(); n > 0 && used[place] < 8; n--) {
            s32 slot = used[place]++;

            {extern void Port_BulmaMini(int,int,int);Port_BulmaMini(i,place,slot);} HudExtra_DrawMini(i, place, slot);
        }
    }
    if (count > 2) {
        HudExtra_DrawTargetMark();
        Port_GsMarker(((1) ^ Port_HudSwap()) ? 0x11 : 0x10);
    }
}





typedef struct { f32 x, y, z, w; } __attribute__((aligned(16))) HudXPoint;
extern s32 Port_TargetMark(s32 p, HudXPoint *head, HudXPoint *feet, s32 *locked);
extern s32 Port_ProjectPoint(HudXPoint *pos, s32 *x, s32 *y);
extern u64 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u64 *end);

static void HudExtra_Triangle(s32 x0, s32 y0, s32 x1, s32 y1, s32 x2, s32 y2, u32 rgba) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    u64 * __ptr32 __uptr tag = p;

    p += 2;
    p[0] = rgba;
    p[1] = 0x43;
    p += 2;
    p[0] = 0;
    p[1] = (u64)(u16)x0 | ((u64)(u16)y0 << 16);
    p += 2;
    p[0] = 0;
    p[1] = (u64)(u16)x1 | ((u64)(u16)y1 << 16);
    p += 2;
    p[0] = 0;
    p[1] = (u64)(u16)x2 | ((u64)(u16)y2 << 16);
    p += 2;
    tag[0] = ((u64)8 << 60) | ((u64)1 << 58) | ((u64)1 << 15) | 1;
    tag[1] = 0x53535301;
    Dma_EndDirect(p);
}

static void HudExtra_DrawTargetMark(void) {
    extern s32 Port_QuadMode(void);
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_QuarterProject(s32 q, HudXPoint *pos, s32 *x, s32 *y);
    HudXPoint head, feet;
    s32 p, locked, ax, ay, fx, fy, h, s, tip;
    s32 quad = Port_QuadMode();

    for (p = 0; p < (quad ? Port_HudPartCount() : 2); p++) {
        if (quad) {
            if (!({ __auto_type __r2l39 = (&locked); __auto_type __r2l40 = (&feet); __auto_type __r2l41 = (&head); __auto_type __r2l42 = (Port_QuarterFighter(p)); Port_TargetMark(__r2l42, __r2l41, __r2l40, __r2l39); }) || !Port_QuarterProject(p, &head, &ax, &ay) ||
                !Port_QuarterProject(p, &feet, &fx, &fy)) {
                continue;
            }
        } else if (!Port_TargetMark(p, &head, &feet, &locked) || !Port_ProjectPoint(&head, &ax, &ay) ||
                   !Port_ProjectPoint(&feet, &fx, &fy)) {
            continue;
        }
        h = fy > ay ? fy - ay : ay - fy;
        s = h / 8;
        s = s < 4 * 16 ? 4 * 16 : s > 9 * 16 ? 9 * 16 : s;
        tip = ay - h / 6 - s;
        Port_GsMarker(0x13);
        HudExtra_Triangle(ax - s - 24, tip - s * 2 - 16, ax + s + 24, tip - s * 2 - 16, ax, tip + 24, 0x80000000);
        HudExtra_Triangle(ax - s, tip - s * 2, ax + s, tip - s * 2, ax, tip,
                          locked ? 0x80202CFF : 0x8030E0FF);
    }
}


void HudGauge_ResetExtras(void) {
    memset(sHudExtraShown, 0, sizeof(sHudExtraShown));
    memset(sHudExtraDrain, 0, sizeof(sHudExtraDrain));
    memset(sHudMiniUsed, 0, sizeof(sHudMiniUsed));
    memset(sHudPartUsed, 0, sizeof(sHudPartUsed));
    memset(sHudPartWho, 0, sizeof(sHudPartWho));
}
