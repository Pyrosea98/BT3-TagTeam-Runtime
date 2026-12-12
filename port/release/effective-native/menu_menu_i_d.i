# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c"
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
# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2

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
# 3 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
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
# 4 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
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
# 5 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
# 1 "port/include/tag_tournament_grid.h" 1




struct TTGridCell {int id,count,form[7];};



static int TT_GridCapacity(int masterCount){
 int cells=masterCount<165?165:masterCount;
 return (cells+6)/7*7;
}

static int TT_CompactGrid(struct TTGridCell *grid,int count,int capacity){
 int i,n=0,pad;if(!grid||count<0||count>capacity)return -1;
 for(i=0;i<count;i++)if(grid[i].id>=0&&(grid[i].id<=161||(grid[i].id>=165&&grid[i].id<=250))){if(n!=i)grid[n]=grid[i];n++;}
 if(!n)return 0;
 pad=(n+6)/7*7;if(pad>capacity)return -1;
 for(i=n;i<pad;i++){int j;grid[i].id=164;grid[i].count=0;for(j=0;j<7;j++)grid[i].form[j]=0;}
 return pad;
}
# 6 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
static void * __ptr32 __uptr sPortTournamentGrid;
extern int BattleResult_GetFlags(void);
extern int Port_TagTourLeaveRequested(void);

# 1 "port/include/tournament_series.h" 1


enum SeriesSpeaker { SERIES_ARENA, SERIES_HOST, SERIES_PUAR };



int Port_SeriesKind(void);
void Port_SeriesCue(int line,int role);
void Port_SeriesSay(int line,int role);
# 11 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 12 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2

extern void Port_TournamentDraw(void *flash, const char *selected);
extern void Port_TournamentFrame(int stage,int level,int cursor,int round);
extern int Port_WorldSceneEnabled(void);
extern void Port_WorldAnnounce(int);
extern void Port_BigTournamentVoice(int,const void *);
extern void Port_BigTournamentCue(int,const char *);
extern void Port_WorldSceneReset(void);

# 1 "include/menu/menu_i.h" 1



# 1 "include/menu/menu_a.h" 1



# 1 "include/types.h" 1
# 5 "include/menu/menu_a.h" 2
# 20 "include/menu/menu_a.h"
typedef struct MFlash {
               u8 * __ptr32 __uptr data;
               void * __ptr32 __uptr * __ptr32 __uptr tex;
               u32 flags;
               u32 trig;
               u32 se;
               s32 unk14[6];
} MFlash;




typedef struct MFlashRef {
               s32 id;
               s32 more;
} MFlashRef;


typedef struct MFlashUv {
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
               s32 unk10;
} MFlashUv;


typedef struct MTexRes {
               s32 unk0[4];
               u8 * __ptr32 __uptr tex;
} MTexRes;







typedef struct MenuProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                s32 prevMode;
                s32 unk20;
                s32 unk24;
                s32 demoCount;
                s32 mainMenuItem;
                s32 unk30;
                s32 subMenu;
                s32 subMenuItem;
                u8 unk3C[0x5E8];
                s32 unk624;
                u8 unk628[0x64];
                s32 unk68C;
} MenuProgress;
# 87 "include/menu/menu_a.h"
extern s32 sprintf(char *, const char *, ...);
extern void *memset(void *, s32, u32);
extern void *File_LoadSync(s32 id, void *buf, s32 unused);
extern void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
extern void Heap_Free(void *ptr);
extern void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
extern void Sprite_DrawPicture(void *res, s32 x, s32 y, s32 alpha);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);

extern u32 Rand_Range(u32 n);
extern void Flash_Create(MFlash *flash, void *data, void *tex);
extern void Flash_Destroy(MFlash *flash);
extern void Flash_Advance(MFlash *flash);
extern void Flash_Draw(MFlash *flash);
extern void Flash_Play(MFlash *flash, s32 speed);
extern void Flash_GotoLabel(MFlash *flash, char *label, s32 fromStart);
extern void Flash_FindLabel(MFlash *flash, char *parent, char *name, MFlashRef *out);
extern void Flash_ClipGotoLabel(MFlash *flash, MFlashRef *ref, char *label);
extern void Flash_ClipSetFlags(MFlash *flash, MFlashRef *ref, s32 props, s32 on);
extern void Flash_ClipSetUv(MFlash *flash, MFlashRef *ref, MFlashUv *uv);
extern void Flash_ClipSetTex(MFlash *flash, MFlashRef *ref, s32 tex);
extern void FlashAnim_Blink(MFlash *flash, MFlashRef *ref, s32 *timer, s32 frame);
extern void FlashAnim_Talk(MFlash *flash, MFlashRef *ref, s32 *timer, s32 frame);
extern void FlashAnim_ShowNext2(MFlash *flash, MFlashRef *ref, s32 frame);
extern void FlashAnim_Sheet(MFlash *flash, MFlashRef *ref, s32 *timer, s32 *frame, MFlashUv *uv, s32 cols, s32 rows,
                            s32 period);
extern void FlashAnim_Scroll(MFlash *flash, MFlashRef *ref, MFlashUv *uv, f32 *x, f32 *y, f32 dx, f32 dy);
extern void MsgWin_Init(void *pack, void *text, s32 side, s32 unused);
extern void MsgWin_Term(void);
extern void MsgWin_Draw(s32 unused0, s32 unused1, s32 line);
extern void MsgWin_Open(void);
extern void MsgWin_Close(void);
extern void IconWin_Init(void *pack, void *icons);
extern void IconWin_Open(void);
extern void IconWin_Close(void);
extern void IconWin_Draw(void);
extern void IconWin_Term(void);
extern s32 Voice_GetStat(s32 voice);
extern void Voice_PlayWithSubtitle(void *subtitles, s32 base, s32 line);
extern void Voice_FadeOutStep(s32 voice);
extern void Bgm_FadeOutStep(void);
extern s32 Snd_PlaySe(u32 mask, s32 id);
extern void Snd_Update(void);
extern void Pad_Update(void);
extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 vsyncs);
extern void Dma_Flush(void);
extern void Dma_ResetBuffers(void);
extern void File_Stub264D90(void);
extern s32 sceGsSyncPath(s32 mode, u16 timeout);
extern void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_Update(void);
extern void ColorFade_Draw(void);
extern s32 ColorFade_IsInDone(void);
extern s32 ColorFade_IsOutDone(void);
extern s32 ColorFade_IsFadingOut(void);
extern void Flash_ClipSetAlpha(MFlash *flash, MFlashRef *ref, f32 alpha);
extern void Flash_ClipSetColor(MFlash *flash, MFlashRef *ref, f32 color);
extern void Dialog_Init(void *file, void *msgTbl, s32 size);
extern void Dialog_Term(void);
extern void McFlow_Init(s32 unused);
extern void McFlow_Term(void);
extern void McFlow_Start(s32 mode);
extern s32 McFlow_Update(void);
extern void McFlow_SetDoneCb(s32 idx, void *cb, void *arg);
extern void Demo_SetupBattle(void);
extern void Pad_SetRepeat(s32 delay, s32 interval);
extern void PadWatch_SetEnabled(s32 enable);
extern s32 BattleResult_GetFlags(void);
extern s32 BattleResult_GetReason(void);
extern void Snd_LoadBankFile(u32 mask, s32 fileId);
extern void Snd_UnloadBank(u32 mask);
extern void Movie_PlayOpening(void);
extern void Bgm_Play(s32 id);
extern void Adx_StopAll(void);
extern void StreamSe_PlayDefault(s32 se, s32 id);
extern void File_CancelRequests(void);
extern void *File_Request(s32 id, void *buf, s32 size);
extern s32 File_UpdateRequests(void);
extern void Font_FlushAll(void);
extern void Shen_Main(void);

extern MenuProgress * __ptr32 __uptr gProgress;
# 184 "include/menu/menu_a.h"
typedef struct MainMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[50];
                s32 flags;
                s32 cursor;
                s32 timer;
                s32 voiceLine;
                s32 items[12];
                s32 itemCount;
                s32 top;
                s32 unk14C;
                s32 extra;
                s32 iconTimer;
                s32 iconFrame;
                s32 guide;
                s32 blink[4];
                s32 talk[4];
                f32 cloud[2];
} MainMenu;
# 218 "include/menu/menu_a.h"
typedef struct Title {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 unk8;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[26];
               void * __ptr32 __uptr logo;
               s32 flags;
               s32 cursor;
               s32 timer;
               s32 itemCount;
               s32 state;
               s32 mcState;
               s32 voice;
               s32 idle;
               f32 cloud[2];
} Title;
# 249 "include/menu/menu_a.h"
extern MainMenu * __ptr32 __uptr gMainMenu;
extern void * __ptr32 __uptr gMenuArc0;
extern void * __ptr32 __uptr gMenuArc1;
extern void * __ptr32 __uptr gMenuArc2;
extern void * __ptr32 __uptr gMenuArc3;
extern void * __ptr32 __uptr gMenuArc4;
extern void * __ptr32 __uptr gMenuArc5;
extern void * __ptr32 __uptr gMenuArc6;
extern void * __ptr32 __uptr gMenuArc7;
extern void * __ptr32 __uptr gMenuArc8;
extern void * __ptr32 __uptr gMenuArc9;
extern void * __ptr32 __uptr gMenuArc10;
extern void * __ptr32 __uptr gMenuArc11;
extern void * __ptr32 __uptr gMenuArc12;
extern Title * __ptr32 __uptr gTitle;




typedef struct MTextBox {
    u8 unk0[0x8C];
} MTextBox;
# 291 "include/menu/menu_a.h"
s32 MainMenu_Run(s32 section);
s32 Title_Run(s32 section);
s32 Progress_Main(s32 arg);

# 1 "include/menu/port_screen.h" 1
# 10 "include/menu/port_screen.h"
enum {
    PORT_SCREEN_NONE,
    PORT_SCREEN_TBO,
};

extern s32 gPortScreen;



s32 PortScreen_Main(void);
# 31 "include/menu/port_screen.h"
u32 Ps_Rgba(s32 r, s32 g, s32 b, s32 a);
void Ps_ScreenQuad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3);
void Ps_Copy(char *dst, const char *src, s32 max);
void Ps_Cat(char *dst, const char *src, s32 max);
s32 Ps_Len(const char *s);
s32 Ps_Move(s32 *cur, s32 count);
s32 Ps_Side(void);
s32 Ps_Wrap(s32 v, s32 lo, s32 hi);
void Ps_PageSet(void);
void Ps_SetShift(f32 x);
f32 Ps_X(f32 x);
f32 Ps_Left(void);
f32 Ps_Y(f32 y);
u32 Ps_Uv(f32 t);
void Ps_SpriteScreen(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha);
void Ps_Sprite(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha);
f32 Ps_PicW(s32 id);
f32 Ps_PicH(s32 id);
void Ps_Stand(s32 id, f32 cx, f32 feet, f32 height, s32 alpha);
void Ps_Icon(s32 id, f32 cx, f32 cy, f32 height, s32 alpha);
void Ps_Pill(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha);
void Ps_Panel(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha);
void Ps_Quad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3);
void Ps_Rect(f32 x0, f32 y0, f32 x1, f32 y1, u32 top, u32 bottom);
void Ps_Align(s32 align);
f32 Ps_TextWidth(char *str, f32 scale);
f32 Ps_TextTop(f32 middle, f32 scale);
u32 Ps_Tint(u32 c);
u32 Ps_Mix(u32 a, u32 b, f32 t);
void Ps_Line(s32 id, f32 x, f32 base, f32 cap, f32 fit, u32 top, u32 bottom, u32 line, s32 bands, s32 alpha);
void Ps_TextEx(f32 x, f32 y, char *str, f32 scale, f32 width, u32 top, u32 bottom, u32 line);
void Ps_Heading(f32 x, f32 y, char *str, f32 scale, f32 width, s32 alpha);
f32 Ps_MsgWidth(char *str, f32 scale);
void Ps_Msg(f32 x, f32 y, char *str, f32 scale, s32 alpha);
s32 Ps_ButtonPic(s32 kind);
f32 Ps_ButtonW(s32 kind, f32 size);
void Ps_Button(s32 kind, f32 cx, f32 cy, f32 size);
void Ps_PromptsClear(void);
void Ps_Prompt(s32 kind, char *label);
f32 Ps_PromptX(s32 k);
void Ps_PromptsDraw(void);
void Ps_Text(f32 x, f32 y, char *s, f32 scale, f32 width, s32 style);
void Ps_Disc(f32 cx, f32 cy, f32 r, u32 mid, u32 edge);
# 296 "include/menu/menu_a.h" 2





extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_i.h" 2
# 20 "include/menu/menu_i.h"
extern void MsgWin_SetText(void *text);
extern void MsgWin_SetBoxParam(s32 a, s32 b);
extern void IconWin_SetIcon(s32 icon);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetUnkC(MTextBox *box, s32 a, s32 b);
extern void TextBox_SetMaxSize(MTextBox *box, s32 w, s32 h);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);
extern void FontIcon_SetPadType(s32 type);
extern void FontIcon_ResetAnim(void);
extern void Battle_ClearWork(void);
extern s32 File_LoadPartitionNw(s32 pt);
extern s32 File_IsPartitionLoaded(s32 pt);
extern void File_WaitPartitionTimeout(s32 pt);
extern void Load_InitScreen(void);
extern void Load_UpdateScreen(void);
extern void Load_DrawScreen(void);
extern void Load_ReadInput(void);






extern void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_Finish(void);
# 62 "include/menu/menu_i.h"
typedef struct TrainLesson {
               u16 id;
               u8 pageNum;
               u8 flags;
               s32 firstPage;
               s32 voice;
               u8 stage;
               u8 bgm;
               u8 chara[2];
} TrainLesson;
# 82 "include/menu/menu_i.h"
typedef struct TrainTbl {
               TrainLesson * __ptr32 __uptr lessons;
               s32 * __ptr32 __uptr skip;
               u32 skipNum;
               s32 * __ptr32 __uptr noImage;
               u32 noImageNum;
} TrainTbl;


typedef struct TrainLists {
                 s32 pages[3][15][30];
                 s32 nameLine[3][15];
                 s32 voiceTbl[3][15];
                 s32 pageCount[3][15];
                 s32 count[3];
} TrainLists;



typedef struct TrainGuide {
               s32 unk0[2];
               s32 blink[2];
               s32 talk[2];
} TrainGuide;

typedef struct Train {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 MFlash flash[1];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr tex[48];
                 TrainGuide guide;
                 MTextBox box[5];
                 u8 unk3CC[0x3C];
                 s32 pose[2];
                 void * __ptr32 __uptr msgText[2];
                 void * __ptr32 __uptr subtitlesA;
                 void * __ptr32 __uptr subtitlesB;
                 void * __ptr32 __uptr text;
                 f32 cloud;
                 void * __ptr32 __uptr imageFile;
                 MTexRes * __ptr32 __uptr imageRes;
                 void * __ptr32 __uptr unk430;
                 void * __ptr32 __uptr pageText;
                 s32 result;
                 s32 voiceLine;
                 s32 page;
                 s32 sel[2];
                 s32 saved[3];
                 s32 level;
                 s32 top;
                 s32 row;
                 s32 extra;
                 s32 extra2;
                 s32 unk46C;
                 s32 idle;
                 f32 imageAlpha;
                 s32 flags;
                 s32 pages[3][15][30];
                 s32 nameLine[3][15];
                 s32 voiceTbl[3][15];
                 s32 pageCount[3][15];
                 s32 count[3];
                 TrainTbl tbl;
                 s32 clipX;
                 s32 clipY;
                 s32 pageNum;
                 s32 unk1BDC;
} Train;
# 173 "include/menu/menu_i.h"
typedef struct MenuProgressTrain {
                u8 unk0[0x7D4];
                s32 flags;
                s32 unk7D8;
                s32 cursor[5];
                s32 unk7F0;
                s32 tutorial;
                s32 unk7F8;
} MenuProgressTrain;
# 192 "include/menu/menu_i.h"
typedef struct MSaveTrain {
                u8 unk0[0xE0C];
                s32 trainClear[3];
} MSaveTrain;

struct SaveData;
extern struct SaveData * __ptr32 __uptr gSaveData;


extern Train * __ptr32 __uptr gTrain;


s32 Train_IsCleared(s32 class, s32 lesson);
s32 Train_IsClassCleared(s32 class);
s32 Train_IsAllCleared(void);
void Train_CopyCursor(s32 *dst, s32 *src);
void Train_Plate2Goto(s32 plate, s32 on);
void Train_CursorGoto(s32 on);
void Train_DrawClearIcon(void);
void Train_DrawPlates(void);
void Train_DrawList(void);
void Train_SetClip(void);
void Train_DrawArrows(void);
void Train_NextRow(void);
void Train_MoveCursor(s32 dir);

void Train_RestoreScroll(void);
void Train_SaveCursor(void);
void Train_BuildLists(TrainTbl *tbl, TrainLists *out);
void Train_DrawTitle(void);
void Train_DrawIconWin(void);
void Train_DrawBg(void);
void Train_DrawGuides(void);
void Train_Init(s32 section);
void Train_Term(void);
void Train_Update(void);
void Train_Draw(void);
s32 Train_CheckLeave(void);
void Train_Input(void);
void Train_UpdateImage(void);
void Train_Leave(void);
s32 Train_Run(s32 section);



typedef struct BootCard {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 flags;
               s32 timer;
               s32 mcState;
} BootCard;





extern BootCard * __ptr32 __uptr gBootCard;

void BootCard_OnFlowDone(void);
void BootCard_Init(s32 section);
void BootCard_Term(void);
s32 BootCard_Run(s32 section);



typedef struct Logo {
               void * __ptr32 __uptr pic;
               s32 unk4;
               s32 flags;
               s32 frames;
               s32 timer;
               s32 unk14[4];
} Logo;
# 274 "include/menu/menu_i.h"
extern Logo * __ptr32 __uptr gLogo;

void Logo_Init(u32 *pack, s32 section, s32 frames);
void Logo_Term(void);
void Logo_Show(u32 *pack, s32 section, s32 frames, s32 fade, s32 skip, s32 inBlack, s32 outBlack, s32 fadeFirst);
void Logo_ShowAll(u32 *pack);
void FirstRun_WaitPartition(s32 pt);
s32 FirstRun_Main(void);
s32 FirstRun_WaitPad();




extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern void ItemPanel_Init(u32 *pack, s32 side);
extern void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
extern void ItemHelp_Init(void *pack);



typedef struct MCommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
} MCommonRes;

extern MCommonRes * __ptr32 __uptr gCommonRes;
# 22 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
# 1 "include/menu/menu_j.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_j.h" 2
# 20 "include/menu/menu_j.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode,
                          s32 parentFmt);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern void *memcpy(void *, const void *, u32);
# 34 "include/menu/menu_j.h"
typedef struct ESelCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} ESelCell;






typedef struct ESelGridList {
               s32 count;
               s32 unk4[3];
               ESelCell cell[1];
} ESelGridList;

extern s32 ChrGrid_IsSelectable(ESelCell *cells, s32 index);
extern void ChrGrid_Build(s32 *outCount, ESelCell *out, s32 *inCount, ESelCell *in, s32 *customCount, ESelCell *custom);
extern void ChrGrid_MoveLeft(ESelCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(ESelCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(ESelCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(ESelCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_PrevForm(s32 *forms, s32 *form);
extern void ChrGrid_NextForm(s32 *forms, s32 *form);



extern void ItemPanel_Term(s32 side);
extern void ItemPanel_Draw(s32 side);
extern void ItemPanel_Update(s32 side);
extern s32 ItemPanel_Input(s32 side, s32 pad);
extern void ItemPanel_SetChara(s32 side, s32 chara, s32 slot, s32 set, s32 fromRec);
extern void ItemPanel_Show(s32 side);
extern void ItemPanel_Hide(s32 side);
extern void ItemHelp_Init(void *pack);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);
extern void TourBg_Term(void);
extern void TourBg_Draw(void);
extern s32 Bracket_Run(s32 section);
# 86 "include/menu/menu_j.h"
typedef struct TourItemSet {
    u16 id[8];
} TourItemSet;


typedef struct TourSaveRec {
               TourItemSet items;
               s32 unk10[3];
} TourSaveRec;

typedef struct TourSave {
                 u8 unk0[0x2D40];
                 TourSaveRec rec[14];
} TourSave;




typedef struct ESelEntry {
               s32 col;
               s32 row;
               s32 form;
               s32 recCol;
               s32 recRow;
               s32 custom;
               s32 costume;
               s32 chara;
               TourItemSet items;
} ESelEntry;

typedef struct ESelState {
                ESelEntry entry[8];
                s32 rowChara[7];
                s32 prevRowChara[7];
                s32 flags;
                s32 image;
                s32 cur;
                s32 step;
                s32 rowAnim;
} ESelState;
# 147 "include/menu/menu_j.h"
typedef struct ESel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile;
                 MTexRes * __ptr32 __uptr imageRes;
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr file;
                 MFlash flash[4];
                 u8 * __ptr32 __uptr texA[19];
                 u8 * __ptr32 __uptr texC[11];
                 u8 * __ptr32 __uptr texB[25];
                 u8 * __ptr32 __uptr texD[9];
                 s32 flags;
                 s32 unk1DC;
                 s32 timer;
                 s32 voiceLine;
                 s32 loadState;
                 s32 unk1EC;
                 s32 helpItem;
                 s32 endStep;
                 ESelState state;
                 ESelState * __ptr32 __uptr sel;
                 s32 gridCount;
                 ESelCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 ESelCell gridBuf[165];
                 s32 rows;
                 s32 customCount;
                 s32 colorCount;
                 f32 imageAlpha;
                 s32 talker;
                 s32 blink[2];
                 s32 talk[2];
                 MTextBox box[2];
                 void * __ptr32 __uptr items;
} ESel;
# 200 "include/menu/menu_j.h"
typedef struct TourEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 unk10[2];
               u16 item[8];
} TourEntrant;
# 217 "include/menu/menu_j.h"
typedef struct TourSession {
                s32 unk0;
                s32 entry;
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 round;
                s32 match;
                TourEntrant entrant[17];
                u8 matches[0x100];
} TourSession;


typedef struct TourProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x60];
                TourSession t;
                ESelEntry lastEntry;
} TourProgress;
# 251 "include/menu/menu_j.h"
extern ESel * __ptr32 __uptr gEntrySel;

void EntrySel_SwapRowTex(void);
void EntrySel_SetRowTex(void);
void EntrySel_SetMemberTex(void);
void EntrySel_UpdateImage(void);
void EntrySel_ChangeImage(void);
void EntrySel_ClipGoto(s32 movie, s32 kind, char *label);
void EntrySel_Init(s32 section);
void EntrySel_Term(void);
void EntrySel_Draw(void);
void EntrySel_Update(void);
void EntrySel_Input(s32 *result);
void EntrySel_UpdateEnd(void);
s32 EntrySel_Run(s32 section);
s32 Tour_Main(void);
# 281 "include/menu/menu_j.h"
typedef struct TourInfo {
               s32 unk0[4];
               s32 prize[2][3];
               s32 unk28[15];
} TourInfo;

typedef struct TourMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr imageFile;
                void * __ptr32 __uptr imageRes;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                MFlash flash[2];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[31];
                u8 * __ptr32 __uptr texB[6];
                s32 flags;
                s32 cursor[5];
                s32 leaveTimer;
                s32 iconTimer;
                s32 iconFrame;
                s32 level;
                s32 invite;
                s32 seq;
                s32 voiceLine;
                s32 blink;
                s32 talk;
                TourInfo * __ptr32 __uptr info;
} TourMenu;
# 324 "include/menu/menu_j.h"
extern TourMenu * __ptr32 __uptr gTourMenu;

void TourMenu_CheckInvite(void);
void TourMenu_Init(s32 section);
void TourMenu_Term(void);
void TourMenu_Draw(void);
void TourMenu_ClipGoto(s32 movie, s32 kind, char *label);
void TourMenu_Update(void);
void TourMenu_Input(s32 *result);
void TourMenu_UpdateSeq(void);
s32 TourMenu_Run(s32 section);
# 23 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2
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
# 24 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2

# 1 "port/include/port_costume_numbers.h" 1





static void Port_CostumeNumberUvs(MFlash *movie) {
    s32 n, state;
    char plate[32];
    MFlashRef ref;
    for (n = 0; n < 8; n++) {
        MFlashUv uv = {0};
        sprintf(plate, "mc_color_plate_%d", n + 1);
        Flash_FindLabel(movie, 0, plate, &ref);
        if (ref.id < 0) continue;
        uv.x0 = (n % 2) * 64; uv.y0 = (n / 2) * 32;
        uv.x1 = uv.x0 + 64; uv.y1 = uv.y0 + 32;
        for (state = 0; state < 2; state++) {
            Flash_FindLabel(movie, plate, state ? "mc_color_text_on" : "mc_color_text_off", &ref);
            if (ref.id >= 0) Flash_ClipSetUv(movie, &ref, &uv);
        }
    }
}
# 26 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2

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
# 28 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c" 2

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);


ESel * __ptr32 __uptr gEntrySel = 0;
# 45 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_i_d.c"
void EntrySel_SwapRowTex(void) {
    s32 tbl[7] = {8, 11, 12, 13, 14, 15, 16};
    MTexRes * __ptr32 __uptr res;
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 chara =
            gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + i].id;

        gEntrySel->sel->prevRowChara[i] = gEntrySel->sel->rowChara[i];
        gEntrySel->sel->rowChara[i] = chara;
        res = Port_MenuChip(chara, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->chips) + ((((u32 * __ptr32 __uptr )(gEntrySel->chips))[chara + 1] >> 2) << 2));
        }
        gEntrySel->texB[18 + i] = gEntrySel->texB[tbl[i]];
        gEntrySel->texB[tbl[i]] = ((res)->tex + (0) * 0x40);
    }
}


void EntrySel_SetRowTex(void) {
    s32 tbl[7] = {8, 11, 12, 13, 14, 15, 16};
    MTexRes * __ptr32 __uptr res;
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 chara;

        if (i < (gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).formCount) {
            chara = (gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).form[i];
        } else {
            chara = 0xA4;
        }
        gEntrySel->sel->prevRowChara[i] = gEntrySel->sel->rowChara[i];
        gEntrySel->sel->rowChara[i] = chara;
        res = Port_MenuChip(chara, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->chips) + ((((u32 * __ptr32 __uptr )(gEntrySel->chips))[chara + 1] >> 2) << 2));
        }
        gEntrySel->texB[18 + i] = gEntrySel->texB[tbl[i]];
        gEntrySel->texB[tbl[i]] = ((res)->tex + (0) * 0x40);
    }
}


void EntrySel_SetMemberTex(void) {
    MTexRes * __ptr32 __uptr res;
    s32 i;

    for (i = 0; i < 8; i++) {
        gEntrySel->texA[10 + i] = 0;
    }
    for (i = 0; i < gEntrySel->sel->cur; i++) {
        res = Port_MenuChip(gEntrySel->sel->entry[i].chara, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->chips) + ((((u32 * __ptr32 __uptr )(gEntrySel->chips))[gEntrySel->sel->entry[i].chara + 1] >> 2) << 2));
        }
        gEntrySel->texA[10 + i] = ((res)->tex + (0) * 0x40);
    }
}


void EntrySel_UpdateImage(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gEntrySel->loadState) {
    case 5:
        gEntrySel->loadState = 6;
        break;
    case 6:
        if (gEntrySel->sel->flags & 1) {
            gEntrySel->sel->flags ^= 1;
        }
        gEntrySel->loadState = 1;
        break;
    case 1:
        File_CancelRequests();
        ({ __auto_type __r2l1 = (gEntrySel->imageFile); __auto_type __r2l2 = (Port_Beta8PortraitResolve(gEntrySel->sel->image,(gEntrySel->sel->entry[gEntrySel->sel->cur]).costume,(gEntrySel->sel->image<=160?gEntrySel->sel->image:0)+0x2F9)); File_Request(__r2l2, __r2l1, 0x20800); });
        gEntrySel->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gEntrySel->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gEntrySel->imageFile, gEntrySel->imageRes, 0);
        res = gEntrySel->imageRes;
        Res_RelocateOffsets(&res, res, res);
        gEntrySel->texA[5] = ((res)->tex + (0) * 0x40);
        gEntrySel->sel->flags |= 2;
        gEntrySel->loadState = 4;
        break;
    case 4:
        if (gEntrySel->sel->flags & 1) {
            gEntrySel->texA[5] = 0;
            gEntrySel->loadState = 6;
        }
        break;
    }
}


void EntrySel_ChangeImage(void) {
    if (gEntrySel->sel->flags & 2) {
        gEntrySel->sel->flags ^= 2;
    } else {
        gEntrySel->loadState = 5;
    }
    gEntrySel->sel->flags |= 1;
}


void EntrySel_ClipGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gEntrySel->flash[movie];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", (gEntrySel->sel->entry[gEntrySel->sel->cur]).col);
        break;
    case 1:
        sprintf(name, "mc_chara_chip_%03d", (gEntrySel->sel->entry[gEntrySel->sel->cur]).form);
        break;
    case 2:
        sprintf(name, "mc_custom_plate_%d", (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom + 1);
        break;
    case 5:
        sprintf(name, "mc_color_plate_%d", (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume + 1);
        break;
    case 7:
        sprintf(name, "mc_entry_text_%d", gEntrySel->sel->cur);
        break;
    case 3:
        return;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}






void EntrySel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 movie;
    s32 i;

    gEntrySel = Heap_Alloc(0x1C48, 0x20, 0, 2);
    memset(gEntrySel, 0, 0x1C48);
    gEntrySel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc4) + ((((u32 * __ptr32 __uptr )(gMenuArc4))[section] >> 2) << 2));
    gEntrySel->res = Sprite_Unpack(gEntrySel->pack, 0, 0);
    gEntrySel->file = File_LoadSync(((TourProgress * __ptr32 __uptr )gProgress)->t.tour + 0x3C9, 0, 0);
    TourBg_Init(gEntrySel->file, ((TourProgress * __ptr32 __uptr )gProgress)->t.tour, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texA[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texA[1] = ((res)->tex + (0) * 0x40);
    gEntrySel->texA[3] = ((res)->tex + (1) * 0x40);
    gEntrySel->texA[18] = ((res)->tex + (2) * 0x40);
    gEntrySel->texB[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texA[4] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texA[6] = ((res)->tex + (0) * 0x40);
    gEntrySel->texA[7] = ((res)->tex + (2) * 0x40);
    Flash_Create(&gEntrySel->flash[0], ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[3] >> 2) << 2)), gEntrySel->texA);
    Flash_Play(&gEntrySel->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texB[0] = ((res)->tex + (0) * 0x40);
    gEntrySel->texB[2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texB[1] = ((res)->tex + (1) * 0x40);
    gEntrySel->texB[4] = ((res)->tex + (2) * 0x40);
    gEntrySel->texB[5] = ((res)->tex + (4) * 0x40);
    gEntrySel->texB[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texB[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texB[10] = ((res)->tex + (0) * 0x40);
    gEntrySel->texB[17] = ((res)->tex + (1) * 0x40);
    gEntrySel->texA[2] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[4] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gEntrySel->flash[1], ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[10] >> 2) << 2)), gEntrySel->texB);
    Flash_Play(&gEntrySel->flash[1], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texC[9] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texC[7] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texC[2] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texC[6] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gEntrySel->texC[10] = ((res)->tex + (0) * 0x40);
    gEntrySel->texC[1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gEntrySel->flash[2], ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[16] >> 2) << 2)), gEntrySel->texC);
    Flash_Play(&gEntrySel->flash[2], 1);

    movie = 0;
    switch (((TourProgress * __ptr32 __uptr )gProgress)->t.tour) {
    case 0:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[0] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[1] = ((res)->tex + (1) * 0x40);
        movie = 18;
        break;
    case 1:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[0] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[2] = ((res)->tex + (1) * 0x40);
        gEntrySel->texD[1] = ((res)->tex + (3) * 0x40);
        movie = 20;
        break;
    case 2:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[0] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[2] = ((res)->tex + (1) * 0x40);
        gEntrySel->texD[1] = ((res)->tex + (3) * 0x40);
        movie = 22;
        break;
    case 3:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[0] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[1] = ((res)->tex + (1) * 0x40);
        movie = 24;
        break;
    case 4:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[0] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[2] = ((res)->tex + (1) * 0x40);
        gEntrySel->texD[1] = ((res)->tex + (3) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gEntrySel->texD[6] = ((res)->tex + (0) * 0x40);
        gEntrySel->texD[8] = ((res)->tex + (1) * 0x40);
        gEntrySel->texD[7] = ((res)->tex + (3) * 0x40);
        movie = 25;
        break;
    }
    Flash_Create(&gEntrySel->flash[3], ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[movie] >> 2) << 2)), gEntrySel->texD);
    Flash_Play(&gEntrySel->flash[3], 1);
    Flash_GotoLabel(&gEntrySel->flash[3], "fl_guide_in", 1);
    ItemPanel_Init((u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[39] >> 2) << 2)), 0);
    ItemHelp_Init(((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[35] >> 2) << 2)));
    gEntrySel->msgText = ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[33] >> 2) << 2));
    gEntrySel->subtitles = ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[36] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[34] >> 2) << 2)), gEntrySel->msgText, 0, 0);
    MsgWin_Open();
    gEntrySel->items = ((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    gEntrySel->nameText = ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[30] >> 2) << 2));
    gEntrySel->formText = ((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[31] >> 2) << 2));

    Port_Beta8PatchPowerText(gEntrySel->formText);


    {


        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(gEntrySel->nameText, 210, "Spopovich");
        Port_TextPatch(gEntrySel->nameText, 212, "Yamu");
        Port_TextPatch(gEntrySel->nameText, 214, "Gokhan");
        Port_TextPatch(gEntrySel->nameText, 215, "Vegetto GT");
        Port_TextPatch(gEntrySel->formText, 210, "180");
        Port_TextPatch(gEntrySel->formText, 212, "200");
        Port_TextPatch(gEntrySel->formText, 51, "100.000M");
        Port_TextPatch(gEntrySel->formText, 214, "120.000M");
        Port_TextPatch(gEntrySel->formText, 215, "20B");
        Port_TextPatch(gEntrySel->formText, 29, "18K-18K-24K-30K-18K");
        Port_TextPatch(gEntrySel->nameText, 216, "Gokhan Super Saiyajin");
        Port_TextPatch(gEntrySel->nameText, 218, "Gokhan Super Saiyajin 2");
        Port_TextPatch(gEntrySel->nameText, 219, "Gokhan Super Saiyajin 3");
        Port_TextPatch(gEntrySel->nameText, 220, "Vegetto GT Super Saiyajin");
        Port_TextPatch(gEntrySel->nameText, 221, "Vegetto GT Super Saiyajin 2");
        Port_TextPatch(gEntrySel->nameText, 222, "Vegetto GT Super Saiyajin 3");
        Port_TextPatch(gEntrySel->nameText, 223, "Vegetto GT Super Saiyajin 4");
        Port_TextPatch(gEntrySel->formText, 216, "6B");
        Port_TextPatch(gEntrySel->formText, 218, "48B");
        Port_TextPatch(gEntrySel->formText, 219, "120B");
        Port_TextPatch(gEntrySel->formText, 220, "1.000B");
        Port_TextPatch(gEntrySel->formText, 221, "2.000B");
        Port_TextPatch(gEntrySel->formText, 222, "8.000B");
        Port_TextPatch(gEntrySel->formText, 223, "80.000B");
        Port_TextPatch(gEntrySel->nameText, 224, "Gogetto");
        Port_TextPatch(gEntrySel->nameText, 225, "Gogetto SSJ");
        Port_TextPatch(gEntrySel->nameText, 226, "Gogetto SSJ2");
        Port_TextPatch(gEntrySel->nameText, 229, "Gogetto SSJ3");
        Port_TextPatch(gEntrySel->nameText, 230, "Gogetto SSJ4");
        Port_TextPatch(gEntrySel->nameText, 234, "Gogetto Potara");
        Port_TextPatch(gEntrySel->nameText, 235, "Gogetto Potara SSJ");
        Port_TextPatch(gEntrySel->nameText, 238, "Gogetto Potara SSJ2");
        Port_TextPatch(gEntrySel->nameText, 239, "Gogetto Potara SSJ3");
        Port_TextPatch(gEntrySel->nameText, 241, "Gogetto Potara SSJ4");
        Port_TextPatch(gEntrySel->nameText, 244, "Vegeta Explorador SSJ4");
        Port_TextPatch(gEntrySel->formText, 224, "58B");
        Port_TextPatch(gEntrySel->formText, 225, "2.900B");
        Port_TextPatch(gEntrySel->formText, 226, "5.800B");
        Port_TextPatch(gEntrySel->formText, 229, "23.200B");
        Port_TextPatch(gEntrySel->formText, 230, "232.000B");
        Port_TextPatch(gEntrySel->formText, 234, "116B");
        Port_TextPatch(gEntrySel->formText, 235, "5.800B");
        Port_TextPatch(gEntrySel->formText, 238, "11.600B");
        Port_TextPatch(gEntrySel->formText, 239, "46.400B");
        Port_TextPatch(gEntrySel->formText, 241, "464.000B");
        Port_TextPatch(gEntrySel->formText, 244, "320M");
    }

    gEntrySel->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[32] >> 2) << 2));
    for (i = 0; i < (s32)(gEntrySel->chips[0]>0&&gEntrySel->chips[0]<=1024?gEntrySel->chips[0]:165); i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->chips) + ((((u32 * __ptr32 __uptr )(gEntrySel->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    gEntrySel->grid = ((ESelGridList * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gEntrySel->res) + ((((u32 * __ptr32 __uptr )(gEntrySel->res))[29] >> 2) << 2)))->cell;
    gEntrySel->gridCount = gEntrySel->res[gEntrySel->res[29] >> 2];

    if(gEntrySel->gridCount>0&&gEntrySel->gridCount<=1024){
        int capacity=TT_GridCapacity(gEntrySel->gridCount);
        sPortTournamentGrid=Heap_Alloc(capacity*sizeof(ESelCell),0x20,0,2);
        ChrGrid_Build(&gEntrySel->gridOutCount,sPortTournamentGrid,&gEntrySel->gridCount,gEntrySel->grid,0,0);
        if(Port_TagTourActive())gEntrySel->gridOutCount=TT_CompactGrid(sPortTournamentGrid,gEntrySel->gridOutCount,capacity);
        gEntrySel->grid=sPortTournamentGrid;
    }else

    {
        ChrGrid_Build(&gEntrySel->gridOutCount, gEntrySel->gridBuf, &gEntrySel->gridCount, gEntrySel->grid, 0, 0);
        gEntrySel->grid = gEntrySel->gridBuf;
    }
    gEntrySel->gridCount = gEntrySel->gridOutCount;
    {
        s32 cols = 7;
        s32 cols2 = 7;

        gEntrySel->rows = gEntrySel->gridCount / cols;
        if (gEntrySel->gridCount % cols2) {
            gEntrySel->rows++;
        }
    }
    gEntrySel->imageFile = Heap_Alloc(0x20800, 0x40, 0, 2);
    gEntrySel->imageRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    gEntrySel->sel = &gEntrySel->state;
    gEntrySel->sel->entry[0] = ((TourProgress * __ptr32 __uptr )gProgress)->lastEntry;
    gEntrySel->loadState = 4;
    if (!ChrGrid_IsSelectable(gEntrySel->grid, (gEntrySel->sel->entry[gEntrySel->sel->cur]).col + (gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7)) {
        memset(gEntrySel->sel, 0, sizeof(ESelEntry));
        gEntrySel->sel->entry[0].col = 0;
        ((TourProgress * __ptr32 __uptr )gProgress)->lastEntry = gEntrySel->sel->entry[0];
    }
    switch (((TourProgress * __ptr32 __uptr )gProgress)->t.tour) {
    case 0:
    case 1:
    case 2:
    case 3:
        break;
    case 4:
        memset(gEntrySel->sel, 0, sizeof(ESelEntry));
        for (i = 0; i < ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum; i++) {
            s32 cols = 7;
            s32 n;

            while (1) {
                n = Rand_Range(gEntrySel->gridCount);
                if (gEntrySel->grid[n].id <= 0xA0 || Port_Beta8HasEntry(gEntrySel->grid[n].id)) {
                    gEntrySel->sel->entry[i].col = n % cols;
                    gEntrySel->sel->entry[i].row = n / cols;
                    gEntrySel->sel->entry[i].custom = Rand_Range(4);
                    if (gEntrySel->grid[n].formCount != 0) {
                        gEntrySel->sel->entry[i].form = Rand_Range(gEntrySel->grid[n].formCount);
                    }
                    gEntrySel->sel->entry[i].costume = Rand_Range(ChrTbl_WrapCostume(gEntrySel->grid[n].id, 0));
                    break;
                }
            }
        }
        break;
    }
    EntrySel_SwapRowTex();
    gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
    gEntrySel->voiceLine = -1;
    for (i = 0; i < 2; i++) {
        gEntrySel->blink[i] = Rand_Range(0x20);
    }
    ({ __auto_type __r2l3 = (gEntrySel->imageFile); __auto_type __r2l4 = (Port_Beta8PortraitResolve(gEntrySel->sel->image,(gEntrySel->sel->entry[gEntrySel->sel->cur]).costume,(gEntrySel->sel->image<=160?gEntrySel->sel->image:0)+0x2F9)); File_LoadSync(__r2l4, __r2l3, 0x20800); });
    Sprite_Unpack(gEntrySel->imageFile, gEntrySel->imageRes, 0);
    res = gEntrySel->imageRes;
    Res_RelocateOffsets(&res, res, res);
    gEntrySel->texA[5] = ((res)->tex + (0) * 0x40);
    gEntrySel->sel->flags |= 2;
    memset(((TourProgress * __ptr32 __uptr )gProgress)->t.entrant, 0, 0x2A8);
    TextBox_Init(&gEntrySel->box[0], gEntrySel->nameText, 1);
    TextBox_SetUnk80(&gEntrySel->box[0], 1);
    TextBox_Init(&gEntrySel->box[1], gEntrySel->formText, 3);
    TextBox_SetUnk80(&gEntrySel->box[1], 1);
}







void EntrySel_Term(void) {

    if(sPortTournamentGrid){Heap_Free(sPortTournamentGrid);sPortTournamentGrid=0;}



    Port_TournamentFrame(0,0,0,0);

    s32 i;

    ItemHelp_Term();
    MsgWin_Term();
    ItemPanel_Term(0);
    TourBg_Term();
    for (i = 0; i < 4; i++) {
        Flash_Destroy(&gEntrySel->flash[i]);
    }
    if (gEntrySel->imageFile != 0) {
        Heap_Free(gEntrySel->imageFile);
        gEntrySel->imageFile = 0;
    }
    if (gEntrySel->imageRes != 0) {
        Heap_Free(gEntrySel->imageRes);
        gEntrySel->imageRes = 0;
    }
    if (gEntrySel->file != 0) {
        Heap_Free(gEntrySel->file);
        gEntrySel->file = 0;
    }
    if (gEntrySel->res != 0) {
        Heap_Free(gEntrySel->res);
        gEntrySel->res = 0;
    }
    if (gEntrySel != 0) {
        Heap_Free(gEntrySel);
        gEntrySel = 0;
    }
}


void EntrySel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;


    Port_TournamentFrame(2,0,0,0);

    TourBg_Draw();
    flash = &gEntrySel->flash[0];
    if (gEntrySel->sel->flags & 2) {
        gEntrySel->imageAlpha += 0x999999p-27f;
        if (gEntrySel->imageAlpha >= 0x800000p-23f) {
            gEntrySel->imageAlpha = 0x800000p-23f;
        }
    } else {
        gEntrySel->imageAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, 0, "mc_single_chara_l", &ref);
    Flash_ClipSetAlpha(flash, &ref, gEntrySel->imageAlpha);
    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gEntrySel->sel->image, &gEntrySel->box[0]);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);

    {
        extern int Port_CharaPowerText(int, int, unsigned short *, int);
        extern void TextBox_AttachString(MFlash *, MFlashRef *, s32, s32, u16 *, MTextBox *);
        static u16 power[48];
        s32 entrant = gEntrySel->sel->cur;
        if (entrant == ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum)
            entrant--;
        s32 costume = entrant >= 0 && entrant < 8 ? gEntrySel->sel->entry[entrant].costume : 0;
        if (Port_CharaPowerText(gEntrySel->sel->image, costume, power, 48))
            TextBox_AttachString(flash, &ref, 0, 0, power, &gEntrySel->box[1]);
        else

        TextBox_AttachLine(flash, &ref, 0, 0, gEntrySel->sel->image, &gEntrySel->box[1]);

    }

    for (i = 0; i < 8; i++) {

        sprintf(name, "mc_entry_text_%d", i);
        if (i >= ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum || i < gEntrySel->sel->cur) {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        } else {
            uv.x0 = (i % 2) * 0x40;
            uv.y0 = (i / 2) * 0x20;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x20;
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_entry_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_entry_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
        }
        sprintf(name, "mc_entry_decision_text_%d", i);
        if (i < gEntrySel->sel->cur) {
            uv.x0 = (i % 2) * 0x40;
            uv.y0 = (i / 2) * 0x20;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x20;
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    flash = &gEntrySel->flash[2];
    uv.x0 = 0x20;
    uv.y0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_yajirusi", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 4; i++) {

        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_custom_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetColor(flash, &ref, i < gEntrySel->customCount ? 0x800000p-23f : 0x999999p-25f);
        Flash_FindLabel(flash, name, "mc_custom_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_custom_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (i == 0) {
            Flash_FindLabel(flash, name, "mc_yajirusi", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        } else {
            Flash_FindLabel(flash, name, "mc_yajirusi", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, (gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).id != 0xA1);
        }
    }
    for (i = 0; i < 4; i++) {

        uv.x0 = (i % 2) * 0x40;
        uv.y0 = (i / 2) * 0x20;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_color_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i < gEntrySel->colorCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            switch (gEntrySel->colorCount) {
            case 2:
                Flash_ClipSetOffset(flash, &ref, 0x2D, 0);
                break;
            case 3:
                Flash_ClipSetOffset(flash, &ref, 0x16, 0);
                break;
            }
            Flash_FindLabel(flash, name, "mc_color_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_color_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    flash = &gEntrySel->flash[1];
    if (((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum - 1 < gEntrySel->sel->cur) {
        uv.x0 = ((gEntrySel->sel->cur - 1) % 2) * 0x40;
        uv.y0 = ((gEntrySel->sel->cur - 1) / 2) * 0x20;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x20;
    } else {
        uv.x0 = (gEntrySel->sel->cur % 2) * 0x40;
        uv.y0 = (gEntrySel->sel->cur / 2) * 0x20;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x20;
    }
    Flash_FindLabel(flash, 0, "mc_plate_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gEntrySel->rows >= 2) {
        for (i = 0; i < 2; i++) {
            uv.x0 = i * 0x20;
            uv.y0 = 0x20;
            uv.x1 = uv.x0 + 0x20;
            uv.y1 = 0x40;
            Flash_FindLabel(flash, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up",
                            i != 0 ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if ((gEntrySel->sel->flags & 0x40) || ((TourProgress * __ptr32 __uptr )gProgress)->t.tour == 4) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
        }
    } else {
        for (i = 0; i < 2; i++) {
            Flash_FindLabel(flash, 0, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    Flash_FindLabel(flash, 0, "mc_chara_mask", &ref);
    if (gEntrySel->sel->rowAnim != 0) {
        Flash_ClipSetFlags(flash, &ref, 0x102, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 0x102, 0);
    }
    for (i = 0; i < 14; i++) {
        sprintf(name, "mc_chara_chip_%03d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gEntrySel->sel->rowAnim);
    }
    flash = &gEntrySel->flash[3];
    switch (((TourProgress * __ptr32 __uptr )gProgress)->t.tour) {
    case 0:
        Flash_FindLabel(flash, 0, "mc_guide_tenkaichi_mouth", &ref);
        FlashAnim_Talk(flash, &ref, &gEntrySel->talk[0], 0);
        break;
    case 1:
        Flash_FindLabel(flash, 0, "mc_guide_ceru_01_eye", &ref);
        FlashAnim_Blink(flash, &ref, &gEntrySel->blink[0], 0);
        Flash_FindLabel(flash, 0, "mc_guide_ceru_01_mouth", &ref);
        FlashAnim_Talk(flash, &ref, &gEntrySel->talk[0], 0);
        break;
    case 2:
        Flash_FindLabel(flash, 0, "mc_guide_ceru_01_eye", &ref);
        FlashAnim_Blink(flash, &ref, &gEntrySel->blink[0], 0);
        Flash_FindLabel(flash, 0, "mc_guide_ceru_01_mouth", &ref);
        FlashAnim_Talk(flash, &ref, &gEntrySel->talk[0], 0);
        break;
    case 3:
        Flash_FindLabel(flash, 0, "mc_guide_anoyo_mouth", &ref);
        FlashAnim_Talk(flash, &ref, &gEntrySel->talk[0], 0);
        break;
    case 4:
        for (i = 0; i < 2; i++) {
            Flash_FindLabel(flash, 0, i != 0 ? "mc_guide_puaru_eye01" : "mc_guide_yamucha_eye", &ref);
            FlashAnim_Blink(flash, &ref, &gEntrySel->blink[i], 0);
            Flash_FindLabel(flash, 0, i != 0 ? "mc_guide_puaru_mouth01" : "mc_guide_yamucha_mouth", &ref);
            if (i == gEntrySel->talker) {
                FlashAnim_Talk(flash, &ref, &gEntrySel->talk[i], 0);
            } else {
                FlashAnim_ShowNext2(flash, &ref, 0);
            }
        }
        break;
    }

    for (i = 0; i < 4; i++) Port_CostumeNumberUvs(&gEntrySel->flash[i]);


    Port_TournamentDraw(&gEntrySel->flash[0],0);



    Font_FlushAll();

    Port_TournamentDraw(&gEntrySel->flash[1],0);




    Port_TournamentDraw(&gEntrySel->flash[2],0);



    MsgWin_Draw(0, 0, gEntrySel->voiceLine);

    Port_TournamentDraw(&gEntrySel->flash[3],0);



    ItemPanel_Draw(0);
    ItemHelp_Draw(gEntrySel->helpItem);
}


void EntrySel_Update(void) {
    s32 i;

    for (i = 0; i < 4; i++) {
        Flash_Advance(&gEntrySel->flash[i]);
    }
    ItemPanel_Update(0);
    if (gEntrySel->sel->rowAnim != 0 && (gEntrySel->flash[1].trig & 1)) {
        gEntrySel->sel->rowAnim = 0;
    }
}


void EntrySel_Input(s32 *result) {
    if (!(gEntrySel->flash[0].flags & 2)) {
        return;
    }
    if (!(gEntrySel->flags & 4)) {
        EntrySel_ClipGoto(1, 0, "fl_on_start");
        EntrySel_ClipGoto(0, 7, "fl_loop");
        gEntrySel->flags |= 4;
    }
    switch (gEntrySel->sel->step) {
    case 0:
        if ((gPad[0].gameRepeat & 1) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(1, 0, "fl_off_start");
            ChrGrid_MoveLeft(gEntrySel->grid, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).col, (gEntrySel->sel->entry[gEntrySel->sel->cur]).row);
            EntrySel_ClipGoto(1, 0, "fl_on_start");
            gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
            EntrySel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if ((gPad[0].gameRepeat & 2) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(1, 0, "fl_off_start");
            ChrGrid_MoveRight(gEntrySel->grid, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).col, (gEntrySel->sel->entry[gEntrySel->sel->cur]).row);
            EntrySel_ClipGoto(1, 0, "fl_on_start");
            gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
            EntrySel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if ((gPad[0].gameRepeat & 8) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            if (gEntrySel->rows >= 2) {
                Flash_GotoLabel(&gEntrySel->flash[1], "fl_reel_down", 1);
                gEntrySel->sel->rowAnim = 1;
                EntrySel_ClipGoto(1, 0, "fl_off_start");
                ChrGrid_MoveUp(gEntrySel->grid, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).col, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).row, gEntrySel->rows);
                EntrySel_ClipGoto(1, 0, "fl_on_start");
                EntrySel_SwapRowTex();
                gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
                EntrySel_ChangeImage();
                Snd_PlaySe(2, 2);
            }
        } else if ((gPad[0].gameRepeat & 4) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            if (gEntrySel->rows >= 2) {
                Flash_GotoLabel(&gEntrySel->flash[1], "fl_reel_up", 1);
                gEntrySel->sel->rowAnim = 1;
                EntrySel_ClipGoto(1, 0, "fl_off_start");
                ChrGrid_MoveDown(gEntrySel->grid, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).col, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).row, gEntrySel->rows);
                EntrySel_ClipGoto(1, 0, "fl_on_start");
                EntrySel_SwapRowTex();
                gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
                EntrySel_ChangeImage();
                Snd_PlaySe(2, 1);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            if ((gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).id == 0xA1) {

                Flash_GotoLabel(&gEntrySel->flash[2], "fl_custom_in", 1);
                EntrySel_ClipGoto(1, 0, "fl_ok");
                EntrySel_ClipGoto(2, 2, "fl_on_start");
                gEntrySel->customCount = (gEntrySel->flags & 0x10) ? 1 : 4;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom >= gEntrySel->customCount) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom = 0;
                }
                gEntrySel->colorCount = 2;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).costume >= gEntrySel->colorCount) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume = 0;
                }
                gEntrySel->sel->step = 2;
                Snd_PlaySe(1, 1);
            } else if ((gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).formCount != 0) {
                gEntrySel->sel->flags |= 0x40;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).form >= (gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).formCount) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).form = 0;
                }
                Flash_GotoLabel(&gEntrySel->flash[1], "fl_form", 1);
                gEntrySel->sel->rowAnim = 1;
                EntrySel_ClipGoto(1, 0, "fl_off_start");
                EntrySel_ClipGoto(1, 1, "fl_on_start");
                EntrySel_SetRowTex();
                gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).form];
                EntrySel_ChangeImage();
                gEntrySel->sel->step = 1;
                Snd_PlaySe(2, 0x29);
            } else {
                Flash_GotoLabel(&gEntrySel->flash[2], "fl_custom_in", 1);
                EntrySel_ClipGoto(1, 0, "fl_ok");
                EntrySel_ClipGoto(2, 2, "fl_on_start");
                gEntrySel->customCount = (gEntrySel->flags & 0x10) ? 1 : 4;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom >= gEntrySel->customCount) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom = 0;
                }
                gEntrySel->colorCount = ChrTbl_WrapCostume(gEntrySel->sel->image, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).costume);
                gEntrySel->sel->step = 2;
                Snd_PlaySe(1, 1);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            if (gEntrySel->sel->cur != 0) {

                EntrySel_ClipGoto(1, 0, "fl_off_start");
                EntrySel_ClipGoto(0, 7, "fl_stop");
                gEntrySel->sel->cur--;
                EntrySel_SetMemberTex();
                EntrySel_ClipGoto(1, 0, "fl_on_start");
                EntrySel_ClipGoto(0, 7, "fl_loop");
                EntrySel_SwapRowTex();
                gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
                EntrySel_ChangeImage();
            } else {
                ColorFade_StartOut(0, 0, 0, 0x14);
                *result = 0;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if ((gPad[0].gameRepeat & 1) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(1, 1, "fl_off_start");
            ChrGrid_PrevForm(gEntrySel->sel->rowChara, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).form);
            EntrySel_ClipGoto(1, 1, "fl_on_start");
            gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).form];
            EntrySel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if ((gPad[0].gameRepeat & 2) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(1, 1, "fl_off_start");
            ChrGrid_NextForm(gEntrySel->sel->rowChara, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).form);
            EntrySel_ClipGoto(1, 1, "fl_on_start");
            gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).form];
            EntrySel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gEntrySel->flash[2], "fl_custom_in", 1);
            EntrySel_ClipGoto(1, 1, "fl_ok");
            EntrySel_ClipGoto(2, 2, "fl_on_start");
            gEntrySel->customCount = (gEntrySel->flags & 0x10) ? 1 : 4;
            if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom >= gEntrySel->customCount) {
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom = 0;
            }
            gEntrySel->colorCount = ChrTbl_WrapCostume(gEntrySel->sel->image, &(gEntrySel->sel->entry[gEntrySel->sel->cur]).costume);
            gEntrySel->sel->step = 2;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gEntrySel->sel->flags ^= 0x40;
            Flash_GotoLabel(&gEntrySel->flash[1], "fl_form", 1);
            gEntrySel->sel->rowAnim = 1;
            EntrySel_ClipGoto(1, 1, "fl_off_start");
            EntrySel_ClipGoto(1, 0, "fl_on_start");
            EntrySel_SwapRowTex();
            gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
            EntrySel_ChangeImage();
            gEntrySel->sel->step = 0;
            Snd_PlaySe(2, 0x29);
        }
        break;
    case 2:
        if ((gPad[0].gameRepeat & 8) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            if (gEntrySel->customCount >= 2) {
                EntrySel_ClipGoto(2, 2, "fl_off_start");
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom--;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom < 0) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom = gEntrySel->customCount - 1;
                }
                EntrySel_ClipGoto(2, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if ((gPad[0].gameRepeat & 4) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            if (gEntrySel->customCount >= 2) {
                EntrySel_ClipGoto(2, 2, "fl_off_start");
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom++;
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom >= gEntrySel->customCount) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom = 0;
                }
                EntrySel_ClipGoto(2, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 2) {

            if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom > 0 && (gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).id != 0xA1) {
                EntrySel_ClipGoto(2, 2, "fl_ok");
                ItemPanel_SetChara(0, gEntrySel->sel->image, (gEntrySel->sel->entry[gEntrySel->sel->cur]).col + (gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7, (gEntrySel->sel->entry[gEntrySel->sel->cur]).custom - 1,
                                   0);
                ItemPanel_Show(0);
                Flash_GotoLabel(&gEntrySel->flash[3], "fl_guide_out", 1);
                MsgWin_Close();
                gEntrySel->sel->step = 3;
            }
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gEntrySel->flash[2], "fl_color_in", 1);
            EntrySel_ClipGoto(2, 2, "fl_ok");
            EntrySel_ClipGoto(2, 5, "fl_on_start");
            gEntrySel->sel->step = 5;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gEntrySel->flash[2], "fl_custom_cansel", 1);
            EntrySel_ClipGoto(2, 2, "fl_off_start");
            if (gEntrySel->sel->flags & 0x40) {
                EntrySel_ClipGoto(1, 1, "fl_on_start");
                gEntrySel->sel->step = 1;
            } else {
                EntrySel_ClipGoto(1, 0, "fl_on_start");
                gEntrySel->sel->step = 0;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 3: {
        s32 item = ItemPanel_Input(0, 0);

        if (item > 0) {
            ItemHelp_Open();
            gEntrySel->helpItem = item - 1;
            gEntrySel->sel->step = 4;
        } else if (item < 0) {
            ItemPanel_Hide(0);
            EntrySel_ClipGoto(2, 2, "fl_on_start");
            Flash_GotoLabel(&gEntrySel->flash[3], "fl_guide_in", 1);
            MsgWin_Open();
            gEntrySel->sel->step = 2;
        }
        break;
    }
    case 4:
        if (gPad[0].gamePressed & 0x600) {
            ItemHelp_Close();
            gEntrySel->sel->step = 3;
            Snd_PlaySe(1, 2);
        }
        break;
    case 5:
        if ((gPad[0].gameRepeat & 1) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(2, 5, "fl_off_start");
            (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume--;
            if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).costume < 0) {
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume = gEntrySel->colorCount - 1;
            }
            EntrySel_ClipGoto(2, 5, "fl_on_start");
            EntrySel_ChangeImage();
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gameRepeat & 2) && ((TourProgress * __ptr32 __uptr )gProgress)->t.tour != 4) {
            EntrySel_ClipGoto(2, 5, "fl_off_start");
            (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume++;
            if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).costume >= gEntrySel->colorCount) {
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).costume = 0;
            }
            EntrySel_ClipGoto(2, 5, "fl_on_start");
            EntrySel_ChangeImage();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {

            s32 slot;

            gEntrySel->sel->rowAnim = 0;
            Snd_PlaySe(1, 1);
            Flash_GotoLabel(&gEntrySel->flash[2], "fl_color_ok", 1);
            EntrySel_ClipGoto(2, 5, "fl_ok");
            EntrySel_ClipGoto(0, 7, "fl_stop");
            EntrySel_ClipGoto(2, 2, "fl_off_start");
            if (gEntrySel->sel->flags & 0x40) {
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).chara = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).form];
                if ((gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).id == 0xA3) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).items = ((TourSave * __ptr32 __uptr )gSaveData)->rec[(gEntrySel->sel->entry[gEntrySel->sel->cur]).recCol + (gEntrySel->sel->entry[gEntrySel->sel->cur]).recRow * 7].items;
                } else if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom != 0) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).items =
                        *(TourItemSet * __ptr32 __uptr )gSaveData->custom[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col].item[(gEntrySel->sel->entry[gEntrySel->sel->cur]).custom - 1];
                } else {
                    memset(&(gEntrySel->sel->entry[gEntrySel->sel->cur]).items, 0, 16);
                }
                EntrySel_ClipGoto(1, 1, "fl_off_start");
            } else if (gEntrySel->sel->flags & 0x80) {

                (gEntrySel->sel->entry[gEntrySel->sel->cur]).chara = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).recCol];
                (gEntrySel->sel->entry[gEntrySel->sel->cur]).items = ((TourSave * __ptr32 __uptr )gSaveData)->rec[(gEntrySel->sel->entry[gEntrySel->sel->cur]).recCol + (gEntrySel->sel->entry[gEntrySel->sel->cur]).recRow * 7].items;
                EntrySel_ClipGoto(1, 6, "fl_off_start");
            } else {
                if ((gEntrySel->grid[(gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7 + (gEntrySel->sel->entry[gEntrySel->sel->cur]).col]).id == 0xA1) {
                    ESelCell * __ptr32 __uptr cell;
                    s32 chara;
                    s32 id;

                    do {
                        slot = Rand_Range(gEntrySel->gridCount);
                        id = gEntrySel->grid[slot].id;
                    } while (id >= 0xA1);
                    chara = id;
                    if (gEntrySel->grid[slot].formCount != 0) {
                        cell = &gEntrySel->grid[slot];
                        chara = cell->form[Rand_Range(cell->formCount)];
                    }
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).chara = chara;
                } else {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).chara = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
                    slot = (gEntrySel->sel->entry[gEntrySel->sel->cur]).col + (gEntrySel->sel->entry[gEntrySel->sel->cur]).row * 7;
                }
                if ((gEntrySel->sel->entry[gEntrySel->sel->cur]).custom != 0) {
                    (gEntrySel->sel->entry[gEntrySel->sel->cur]).items = *(TourItemSet * __ptr32 __uptr )gSaveData->custom[slot].item[(gEntrySel->sel->entry[gEntrySel->sel->cur]).custom - 1];
                } else {
                    memset(&(gEntrySel->sel->entry[gEntrySel->sel->cur]).items, 0, 16);
                }
                EntrySel_ClipGoto(1, 0, "fl_off_start");
            }
            if (gEntrySel->sel->flags & 0x40) {
                gEntrySel->sel->flags ^= 0x40;
            }
            if (gEntrySel->sel->flags & 0x80) {
                gEntrySel->sel->flags ^= 0x80;
            }
            gEntrySel->sel->cur++;
            EntrySel_ClipGoto(0, 7, "fl_loop");
            EntrySel_SetMemberTex();
            if (gEntrySel->sel->cur == ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum) {
                Flash_GotoLabel(&gEntrySel->flash[1], "fl_out", 1);
                gEntrySel->endStep = 1;
            } else {
                EntrySel_ClipGoto(1, 0, "fl_on_start");
                EntrySel_SwapRowTex();
                gEntrySel->sel->image = gEntrySel->sel->rowChara[(gEntrySel->sel->entry[gEntrySel->sel->cur]).col];
                EntrySel_ChangeImage();
                gEntrySel->sel->step = 0;
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gEntrySel->flash[2], "fl_color_cansel", 1);
            EntrySel_ClipGoto(2, 5, "fl_off_start");
            EntrySel_ClipGoto(2, 2, "fl_on_start");
            gEntrySel->sel->step = 2;
            Snd_PlaySe(1, 2);
        }
        break;
    case 6:
    case 7:
        break;
    }
}


void EntrySel_UpdateEnd(void) {
    if (gEntrySel->endStep == 0) {
        return;
    }
    switch (gEntrySel->endStep) {
    case 1:
        switch (((TourProgress * __ptr32 __uptr )gProgress)->t.tour) {
        case 0:
            gEntrySel->talker = 0;
            gEntrySel->voiceLine = 0x23;
            break;
        case 1:
            gEntrySel->talker = 0;
            gEntrySel->voiceLine = Rand_Range(2) + 0x7B;
            break;
        case 2:
            gEntrySel->talker = 0;
            gEntrySel->voiceLine = Rand_Range(2) + 0x4E;
            break;
        case 3:
            gEntrySel->talker = 0;
            gEntrySel->voiceLine = 0xA0;
            break;
        case 4:
            gEntrySel->talker = Rand_Range(2);
            gEntrySel->voiceLine = (gEntrySel->talker ^ 1) + 0xCB;
            break;
        }
        gEntrySel->endStep++;
        Voice_PlayWithSubtitle(gEntrySel->subtitles, 0x85D3, gEntrySel->voiceLine);
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            gEntrySel->endStep++;
        } else if (gPad[0].gamePressed & 0x200) {
            gEntrySel->endStep++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        gEntrySel->flags |= 1;
        gEntrySel->flags |= 2;
        gEntrySel->timer = 15;
        gEntrySel->endStep = 0;
        break;
    }
}





s32 EntrySel_Run(s32 section) {
    s32 result = 1;


    if(Port_TagTourActive()){
        MsPick picks[5];s32 n=((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum,i,j,ok;


        EntrySel_Init(section);
        if (Port_WorldSceneEnabled()) Port_WorldAnnounce(0x22);
        else if (((TourProgress * __ptr32 __uptr )gProgress)->t.tour == 1) Port_BigTournamentVoice(0x7A,gEntrySel->msgText);
        else if(Port_SeriesKind()){
            int kind=Port_SeriesKind();
            Port_SeriesSay(kind==2?0x22:kind==3?0x9f:0xca,kind==4?SERIES_HOST:SERIES_ARENA);
        } else Voice_PlayWithSubtitle(gEntrySel->subtitles,0x85D3,((TourProgress * __ptr32 __uptr )gProgress)->t.tour==0?0x22:((TourProgress * __ptr32 __uptr )gProgress)->t.tour==1?0x7A:((TourProgress * __ptr32 __uptr )gProgress)->t.tour==2?0x4D:((TourProgress * __ptr32 __uptr )gProgress)->t.tour==3?0x9F:0xCA);
        ok=Port_ModSelectTournamentRun(picks,n);
        if(ok)for(i=0;i<n;i++){
            TourEntrant * __ptr32 __uptr e=&((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i];memset(e,0,sizeof(*e));
            e->chara=picks[i].chara;e->costume=picks[i].costume;e->player=i;e->flags=1|0x20;
            for(j=0;j<8;j++)e->item[j]=(u16)picks[i].items[j];
        }
        if (Port_WorldSceneEnabled()) Port_WorldSceneReset();
        if (((TourProgress * __ptr32 __uptr )gProgress)->t.tour == 1) Port_BigTournamentCue(0,0);
        if(Port_SeriesKind())Port_SeriesCue(-1,SERIES_ARENA);
        EntrySel_Term();Dma_ResetBuffers();return ok;
    }

    EntrySel_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        EntrySel_UpdateImage();

        if(Port_TagTourActive())Port_TagTourDraftCursor(gEntrySel->sel->cur);

        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            EntrySel_Update();
            EntrySel_UpdateEnd();
        }
        EntrySel_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gEntrySel->flags & 8) && (gEntrySel->flash[0].flags & 2)) {
                gEntrySel->flags |= 8;
                switch (((TourProgress * __ptr32 __uptr )gProgress)->t.tour) {
                case 0:
                    gEntrySel->voiceLine = 0x22;
                    break;
                case 1:
                    gEntrySel->voiceLine = 0x7A;
                    break;
                case 2:
                    gEntrySel->voiceLine = 0x4D;
                    break;
                case 3:
                    gEntrySel->voiceLine = 0x9F;
                    break;
                case 4:
                    gEntrySel->voiceLine = 0xCA;
                    break;
                }
                gEntrySel->talker = 0;
                Voice_PlayWithSubtitle(gEntrySel->subtitles, 0x85D3, gEntrySel->voiceLine);
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {

            if (gEntrySel->loadState != 4) {
                continue;
            }
            break;
        }
        if (gEntrySel->flags & 2) {
            if (--gEntrySel->timer == -1) {
                s32 i;

                ColorFade_StartOut(0, 0, 0, 0x14);

                for (i = 0; i < ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum; i++) {
                    ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].chara = gEntrySel->sel->entry[i].chara;
                    ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].costume = gEntrySel->sel->entry[i].costume;
                    ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].player = i;
                    ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].flags |= 1;
                    if (gEntrySel->sel->entry[i].custom != 0) {
                        ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].flags |= 0x20;
                        *(TourItemSet * __ptr32 __uptr )((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].item = gEntrySel->sel->entry[i].items;
                        if (gEntrySel->grid[gEntrySel->sel->entry[i].row * 7 + gEntrySel->sel->entry[i].col]
                                .id == 0xA3) {
                            ((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[i].flags |= 0x10;
                        }
                    }
                }
            }
        } else if (gEntrySel->endStep == 0) {
            EntrySel_Input(&result);
        }
    }

    Port_TagTourDraftStop();

    EntrySel_Term();
    Dma_ResetBuffers();
    return result;
}






s32 Tour_Main(void) {
    s32 result = 1;
    s32 done = 0;






    s32 load = 1;

    do {
        switch (gProgress->mode) {
        case 33:

            if(Port_TagTourActive()){
                gProgress->flags&=~(0x10|0x20);
                memset(&((TourProgress * __ptr32 __uptr )gProgress)->t,0,sizeof(((TourProgress * __ptr32 __uptr )gProgress)->t));
                ((TourProgress * __ptr32 __uptr )gProgress)->t.entry=1;((TourProgress * __ptr32 __uptr )gProgress)->t.tour=Port_TagTourConfig(2);((TourProgress * __ptr32 __uptr )gProgress)->t.level=Port_TagTourConfig(3);
                ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum=Port_TagTourConfig(1);gProgress->mode=34;break;
            }

            if (gMenuArc4 == 0) {
                if (load) {
                    gMenuArc4 = File_LoadSync(gProgress->baseFile + 2, 0, 0);
                }
            }
            Bgm_Play(0x10B19);
            if (TourMenu_Run(1)) {
                Adx_StopAll();
                gProgress->mode = 34;
            } else {
                Adx_StopAll();
                gProgress->mode = 4;
                result = 0;
                done = 1;
            }
            break;
        case 34:
            if (gMenuArc4 == 0) {
                if (load) {
                    gMenuArc4 = File_LoadSync(gProgress->baseFile + 2, 0, 0);
                }
            }
            Bgm_Play(0x10B1B);
            if (EntrySel_Run(2)) {

                if(Port_TagTourActive()){
                    s32 k,t;
                    for(k=0;k<((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum;k++){
                        TourEntrant * __ptr32 __uptr e=&((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[k];
                        if(k==0 && Grand_Count()==5){e->chara=224;e->costume=0;}
                        if(!Port_TagTourDraftMember(k,e->chara,e->costume,(e->flags&0x20)?e->item:0))break;
                    }
                    if(k!=((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum||!Port_TagTourCommit()){Port_ModMenuReturnFromTournament();Port_TagTourCancel();gProgress->mode=4;result=0;done=1;break;}
                    if(Port_TagTourDraftTeam()>=0)break;
                    memset(((TourProgress * __ptr32 __uptr )gProgress)->t.entrant,0,sizeof(((TourProgress * __ptr32 __uptr )gProgress)->t.entrant));
                    t=0;
                    for(k=0;k<4;k++){struct TTTeam team;if(Port_TagTourTeam(k,&team)&&(team.human||(Port_TagTourConfig(0)==0&&k==0))){
                        TourEntrant * __ptr32 __uptr e=&((TourProgress * __ptr32 __uptr )gProgress)->t.entrant[t++];
                        e->chara=team.fighter[0].character;e->costume=team.fighter[0].costume;e->player=t-1;e->flags=1|0x20;e->unk2=0x5400+k;
                        memcpy(e->item,team.fighter[0].items,sizeof(e->item));
                    }}
                    ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum=t;
                }

                Adx_StopAll();
                gProgress->mode = 35;
                if (gMenuArc4 != 0) {
                    Heap_Free(gMenuArc4);
                    gMenuArc4 = 0;
                }
            } else {
                Adx_StopAll();
                gProgress->mode = 33;

                if(Port_TagTourActive()){Port_ModMenuReturnFromTournament();Port_TagTourCancel();gProgress->mode=4;result=0;done=1;}

            }
            break;
        case 35:


            if(Port_TagTourActive()&&(gProgress->flags&0x10)&&(Port_TagTourLeaveRequested()||!(BattleResult_GetFlags()&3))){
                gProgress->flags&=~(0x10|0x20);
                Port_ModMenuReturnFromTournament();Port_TagTourCancel();gProgress->mode=4;result=0;done=1;break;
            }

            if (Bracket_Run(0)) {
                done = 1;
                Adx_StopAll();
            } else {

                Adx_StopAll();
                gProgress->mode = 33;

                if(Port_TagTourActive()){Port_ModMenuReturnFromTournament();Port_TagTourCancel();gProgress->mode=4;result=0;done=1;}

                gSaveData->unkA0C++;
                if (gSaveData->unkA0C >= 24) {
                    gSaveData->unkA0C = 0;
                }
            }
            break;
        }
        sceGsSyncPath(0, 0);
    } while (!done);
    if (gMenuArc4 != 0) {
        Heap_Free(gMenuArc4);
        gMenuArc4 = 0;
    }
    return result;
}
