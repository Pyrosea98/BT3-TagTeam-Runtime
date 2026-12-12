# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c"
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
# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2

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
# 3 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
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
# 4 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
# 1 "port/include/tag_tournament_view.h" 1



# 1 "port/include/grand_individual.h" 1




struct GrandGroupView {
    int count, group, round, winner, eliminated;
    struct TTFighter fighter[10];
};



void Grand_Configure(int rivals);
int Grand_Count(void);
int Grand_IsFinal(void);
int Grand_Round(void);
void Grand_Seed(const int *catalog,int count,unsigned seed);
int Grand_Human(int slot);
int Grand_Fighter(int slot,struct TTFighter *out);
int Grand_CheckAlive(int alive_mask);
int Grand_Advance(void);
int Grand_Eliminated(void);
void Grand_View(struct GrandGroupView *out);
# 5 "port/include/tag_tournament_view.h" 2
struct TTBracketView {
 int active,round,match,flags,win_side;
 int sequence;
 struct GrandGroupView individual;
 int team[17],entry_flags[17],count[17],human[17];
 int character[17][5],costume[17][5];
 int match_flags[16],entrant[16][2],next[16];
};

static int TT_BracketModern(int flags){(void)flags;return 1;}
static int TT_BracketIntro(int sequence){return sequence>=0x33&&sequence<=0x39;}
static int TT_BracketWinner(const struct TTBracketView*v,int m){
 int e,n,side;if(!v||m<0||m>=16||!(v->match_flags[m]&1))return -1;
 if(m==v->match){if(v->win_side<0||v->win_side>1)return -1;e=v->entrant[m][v->win_side];}
 else{n=v->next[m];if(n<0||n>=16||n==m)return -1;side=(v->match_flags[m]&4)?0:1;e=v->entrant[n][side];}
 return e>=0&&e<17?e:-1;
}



void Port_TagTourBracketPublish(const struct TTBracketView*view);
# 5 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
static void * __ptr32 __uptr sPortBracketGrid;
extern int Port_TagTourCpuMatch(void *bracket);
extern void Port_TagTourSkip(void *bracket);

# 1 "port/include/tournament_series.h" 1


enum SeriesSpeaker { SERIES_ARENA, SERIES_HOST, SERIES_PUAR };



int Port_SeriesKind(void);
void Port_SeriesCue(int line,int role);
void Port_SeriesSay(int line,int role);
# 10 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 11 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2

extern void Port_TournamentDraw(void *flash, const char *selected);
extern void Port_TournamentFrame(int stage,int level,int cursor,int round);
extern int Port_WorldSceneDialogue(void *);
extern int Port_WorldSceneEnabled(void);
extern void Port_WorldSceneReset(void);
extern void Port_WorldBracketContext(int,int,int,int);

# 1 "include/menu/menu_k.h" 1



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
# 5 "include/menu/menu_k.h" 2
# 30 "include/menu/menu_k.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);

extern s32 Port_Rand(void);
extern void Voice_StopWithLip(void);
extern s32 StreamSe_GetStat(s32 se);
extern void StreamSe_FadeOutStep(s32 se);
extern void GetWin_Init(void *pack, s32 lang);
extern void GetWin_Term(void);
extern void GetWin_Draw(void);
extern void GetWin_Open(void);
extern void GetWin_Close(void);
extern void GetWin_Next(void);
extern s32 GetWin_IsAnimating(void);
extern void GetWin_Setup(s32 kind, s32 value);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void Flash_Reset(MFlash *flash, s32 keepClips);
extern void Flash_SetOffset(MFlash *flash, s32 x, s32 y);
extern void Flash_SetFlag(MFlash *flash, u32 mask, u8 on);
# 57 "include/menu/menu_k.h"
typedef struct BrkCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} BrkCell;



extern void ChrGrid_Build(s32 *outCount, BrkCell *out, s32 *inCount, BrkCell *in, s32 *customCount, BrkCell *custom);
# 80 "include/menu/menu_k.h"
typedef struct BrkEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 pos;
               f32 health;
               u16 item[8];
} BrkEntrant;
# 101 "include/menu/menu_k.h"
typedef struct TourMatch {
               u16 flags;
               u16 ent[2];
               u16 next;
               u16 pos;
               u16 vsAnim;
               u16 view;
               u16 winAnim;
} TourMatch;
# 120 "include/menu/menu_k.h"
typedef struct TourEntrants {
    BrkEntrant e[17];
} TourEntrants;

typedef struct TourMatches {
    TourMatch m[16];
} TourMatches;

typedef struct TourProgress2 {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x64];
                s32 entry;
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 round;
                s32 match;
                TourEntrants ents;
                TourMatches matches;
} TourProgress2;
# 172 "include/menu/menu_k.h"
typedef struct BracketReward {
               s32 kind;
               s32 value;
} BracketReward;

typedef struct Bracket {
                 void * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile[2];
                 void * __ptr32 __uptr imageRes[2];
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr file;
                 MFlash flash[6];
                 s32 unk138;
                 MTexRes * __ptr32 __uptr guideTex[2];
                 s32 unk144;
                 u8 * __ptr32 __uptr texTree[26];
                 u8 * __ptr32 __uptr texTitle[38];
                 u8 * __ptr32 __uptr texGuide[9];
                 u8 * __ptr32 __uptr texMoveA[6];
                 u8 * __ptr32 __uptr texMoveB[6];
                 u8 * __ptr32 __uptr texVs[16];
                 s32 flags;
                 s32 voiceLine;
                 s32 winSide;
                 s32 result;
                 s32 pose;
                 s32 talker;
                 s32 gridCount;
                 BrkCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 BrkCell gridBuf[165];
                 s32 timer;
                 s32 started;
                 s32 seq;
                 s32 loadState;
                 s32 round;
                 s32 match;
                 s32 mcState;
                 s32 scrollSpeed;
                 f32 scroll;
                 s32 blink[2];
                 s32 talk[2];
                 TourEntrants ents;
                 TourMatches matches;
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 void * __ptr32 __uptr cpu;
                 void * __ptr32 __uptr prize;
                 BracketReward reward[8];
                 s32 rewardCount;
                 s32 rewardIdx;
} Bracket;
# 251 "include/menu/menu_k.h"
extern Bracket * __ptr32 __uptr gBracket;


extern s32 Bracket_GetPosX(s32 pos);
extern s32 Bracket_GetPosY(s32 pos);
extern void Bracket_InitMatches(Bracket *b);
extern void Bracket_FillEntrants(Bracket *b);
extern void Bracket_ShuffleEntrants(Bracket *b);
extern void Bracket_SetChipTex(Bracket *b);
extern void Bracket_PlayCpuMatches(Bracket *b);
extern void Bracket_NextMatch(Bracket *b);
extern void Bracket_ApplyResult(Bracket *b);
extern void Bracket_StartVs(Bracket *b);
extern void Bracket_StartWin(Bracket *b);
extern void Bracket_UpdateImages(Bracket *b);
extern void Bracket_LoadImages(Bracket *b);
extern void Bracket_SetupBattle(Bracket *b);
extern void Bracket_GivePrizes(Bracket *b, s32 second);

void Bracket_OnSaveDone(void);
void Bracket_Init(void);
void Bracket_Term(void);
void Bracket_Draw(void);
void Bracket_Update(void);
void Bracket_Input(s32 *result);
s32 Bracket_Run(void);
void Bracket_SetTalker(Bracket *b, s32 line);
void Bracket_UpdateSeq(Bracket *b);
void Bracket_SetupDraw(Bracket *b);
void Bracket_Load(Bracket *b);



typedef struct TourBg {
               u32 * __ptr32 __uptr res;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[11];
               s32 kind;
               f32 scroll;
} TourBg;

extern TourBg * __ptr32 __uptr gTourBg;

void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
void TourBg_Term(void);
void TourBg_Draw(void);
# 20 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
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
# 21 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2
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
# 22 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c" 2







Bracket * __ptr32 __uptr gBracket = 0;





void Bracket_OnSaveDone(void) {
    gBracket->flags |= 1;
    gBracket->flags |= 2;
    gBracket->timer = 0xF;
    gBracket->result = 0;
}


void Bracket_Init(void) {
    s32 i;

    gBracket = Heap_Alloc(sizeof(Bracket), 0x20, 0, 2);
    memset(gBracket, 0, sizeof(Bracket));
    Bracket_Load(gBracket);
    McFlow_Init(1);
    McFlow_SetDoneCb(0, Bracket_OnSaveDone, 0);
    McFlow_SetDoneCb(1, Bracket_OnSaveDone, 0);

    if(gBracket->gridCount>0&&gBracket->gridCount<=1024){
        s32 capacity=TT_GridCapacity(gBracket->gridCount);
        sPortBracketGrid=Heap_Alloc(capacity*sizeof(gBracket->gridBuf[0]),0x20,0,2);
        ChrGrid_Build(&gBracket->gridOutCount,sPortBracketGrid,&gBracket->gridCount,gBracket->grid,0,0);
        gBracket->grid=sPortBracketGrid;
    }else

    {
        ChrGrid_Build(&gBracket->gridOutCount,gBracket->gridBuf,&gBracket->gridCount,gBracket->grid,0,0);
        gBracket->grid=gBracket->gridBuf;
    }
    gBracket->gridCount=gBracket->gridOutCount;
    gBracket->imageFile[0] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gBracket->imageFile[1] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gBracket->imageRes[0] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gBracket->imageRes[1] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gBracket->ents = ((TourProgress2 * __ptr32 __uptr )gProgress)->ents;
    if (!(gProgress->flags & 0x10)) {

        memset(&((TourProgress2 * __ptr32 __uptr )gProgress)->matches, 0, sizeof(TourMatches));
        ((TourProgress2 * __ptr32 __uptr )gProgress)->round = 0;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->match = 0;
        Bracket_FillEntrants(gBracket);
        Bracket_ShuffleEntrants(gBracket);
        Bracket_InitMatches(gBracket);
        StreamSe_PlayDefault(0, 0x10BCA);
        gBracket->flags |= 0x80000;
    }
    if (gProgress->flags & 0x10) {

        gBracket->round = ((TourProgress2 * __ptr32 __uptr )gProgress)->round;
        gBracket->match = ((TourProgress2 * __ptr32 __uptr )gProgress)->match;
        gBracket->matches = ((TourProgress2 * __ptr32 __uptr )gProgress)->matches;
        if(!Grand_Count()){
            Bracket_LoadImages(gBracket);
            Bracket_ApplyResult(gBracket);
            Bracket_PlayCpuMatches(gBracket);
        }
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            Bgm_Play(0x10B29);
            break;
        case 2:
            Bgm_Play(0x10B24);
            break;
        case 1:
        case 3:
            Bgm_Play(0x10B18);
            break;
        case 4:
            Bgm_Play(0x10B18);
            break;
        }
    }

    while (1) {
        if (((gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[0]]).flags & 1) || ((gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[1]]).flags & 1)) {
            break;
        }
        gBracket->match++;
    }
    Bracket_SetChipTex(gBracket);
    gBracket->voiceLine = -1;
    for (i = 0; i < 2; i++) {
        TextBox_Init(&gBracket->nameBox[i], gBracket->nameText, i + 1);
        TextBox_Init(&gBracket->formBox[i], gBracket->formText, i + 3);
    }
}


void Bracket_Term(void) {

    if(sPortBracketGrid){Heap_Free(sPortBracketGrid);sPortBracketGrid=0;}
    {struct TTBracketView v={0};Port_TagTourBracketPublish(&v);}
    Port_WorldSceneReset();
    Port_WorldBracketContext(0,0,0,0);
    Port_TournamentFrame(0,0,0,0);

    s32 i;

    GetWin_Term();
    Dialog_Term();
    MsgWin_Term();
    McFlow_Term();
    TourBg_Term();
    for (i = 0; i < 6; i++) {
        Flash_Destroy(&gBracket->flash[i]);
    }

    { extern void Port_BracketFreePortraits(void); Port_BracketFreePortraits(); }

    if (gBracket->imageFile[0] != 0) {
        Heap_Free(gBracket->imageFile[0]);
        gBracket->imageFile[0] = 0;
    }
    if (gBracket->imageFile[1] != 0) {
        Heap_Free(gBracket->imageFile[1]);
        gBracket->imageFile[1] = 0;
    }
    if (gBracket->imageRes[0] != 0) {
        Heap_Free(gBracket->imageRes[0]);
        gBracket->imageRes[0] = 0;
    }
    if (gBracket->imageRes[1] != 0) {
        Heap_Free(gBracket->imageRes[1]);
        gBracket->imageRes[1] = 0;
    }
    if (gBracket->res != 0) {
        Heap_Free(gBracket->res);
        gBracket->res = 0;
    }
    if (gBracket->file != 0) {
        Heap_Free(gBracket->file);
        gBracket->file = 0;
    }
    if (gBracket->pack != 0) {
        Heap_Free(gBracket->pack);
        gBracket->pack = 0;
    }
    if (gBracket != 0) {
        Heap_Free(gBracket);
        gBracket = 0;
    }
}



extern int Port_BigTournamentHostEnabled(void);
extern void Port_BigTournamentVoiceState(int);
extern int Port_BigTournamentUsesCaption(int);
extern s32 Voice_GetStat(s32);

void Bracket_Draw(void) {

    int modern=Port_TagTourActive()&&TT_BracketModern(gBracket->flags);
    int series=Port_SeriesKind();
    int bigScene=Port_BigTournamentHostEnabled() || series;
    if(bigScene) Port_BigTournamentVoiceState(Voice_GetStat(0));
    int customCaption=Port_WorldSceneDialogue(gBracket) || series || (bigScene && Port_BigTournamentUsesCaption(gBracket->voiceLine));
    int worldScene=Port_WorldSceneEnabled();
    if (worldScene || bigScene) {
        int stick=(gPad[0].pressed&0x00200000)!=0;
        stick-=(gPad[0].pressed&0x00100000)!=0;
        Port_WorldBracketContext(gBracket->started,(gBracket->flags&4)!=0,stick,gBracket->seq);
    }


    Port_TournamentFrame(3,0,0,gBracket->round);
    ({ __auto_type __r2l1 = (Port_TagTourActive()&&(gBracket->flags&4)&&Port_TagTourCpuMatch(gBracket)); Port_TagTourHudState(-1, -1, -1, __r2l1); });


    {struct TTBracketView v;int i,j;memset(&v,0,sizeof(v));
     v.active=modern;v.round=gBracket->round;v.match=gBracket->match;v.flags=gBracket->flags;v.win_side=gBracket->winSide;v.sequence=gBracket->seq;
     if(v.active){
      if(v.match>=0 && v.match<16){
       int left=gBracket->matches.m[v.match].ent[0],right=gBracket->matches.m[v.match].ent[1];
       extern void Port_TourPair(int,int);
       if(left>=0 && left<17 && right>=0 && right<17)
        Port_TourPair(gBracket->ents.e[left].unk2-0x5400,gBracket->ents.e[right].unk2-0x5400);
      }
      for(i=0;i<17;i++){struct TTTeam team;int id=gBracket->ents.e[i].unk2-0x5400;v.team[i]=id;v.entry_flags[i]=gBracket->ents.e[i].flags;
       if(Port_TagTourTeam(id,&team)){v.count[i]=team.count;v.human[i]=team.human;for(j=0;j<team.count&&j<5;j++){v.character[i][j]=team.fighter[j].character;v.costume[i][j]=team.fighter[j].costume;}}
      }
      for(i=0;i<16;i++){v.match_flags[i]=gBracket->matches.m[i].flags;v.entrant[i][0]=gBracket->matches.m[i].ent[0];v.entrant[i][1]=gBracket->matches.m[i].ent[1];v.next[i]=gBracket->matches.m[i].next;}
     }Grand_View(&v.individual);Port_TagTourBracketPublish(&v);
    }

    TourBg_Draw();
    Bracket_SetupDraw(gBracket);

    if(!modern)Port_TournamentDraw(&gBracket->flash[0],0);




    if(!modern)Port_TournamentDraw(&gBracket->flash[1],0);




    if(!modern)Port_TournamentDraw(&gBracket->flash[2],0);



    if (gBracket->flags & 0x40000) {

        if(!modern)Port_TournamentDraw(&gBracket->flash[4],0);




        if (!bigScene)
            Port_TournamentDraw(&gBracket->flash[5],0);




        if (!customCaption)

        MsgWin_Draw(0, 0, (gBracket->flags & 8) ? -1 : gBracket->voiceLine);

        if (!Port_WorldSceneEnabled() && !bigScene)
            Port_TournamentDraw(&gBracket->flash[3],0);



    } else {

        if (!customCaption)

        MsgWin_Draw(0, 0, (gBracket->flags & 8) ? -1 : gBracket->voiceLine);

        if (!Port_WorldSceneEnabled() && !bigScene)
            Port_TournamentDraw(&gBracket->flash[3],0);




        if(!modern)Port_TournamentDraw(&gBracket->flash[4],0);




        if (!bigScene)
            Port_TournamentDraw(&gBracket->flash[5],0);



    }
    GetWin_Draw();
}


void Bracket_Update(void) {
    s32 i;

    for (i = 0; i < 6; i++) {
        Flash_Advance(&gBracket->flash[i]);

        if(i==0&&(Port_WorldSceneEnabled() || Port_SeriesKind())&&
           (gBracket->flash[i].flags&1)&&!(gBracket->flash[i].flags&8)){
            for(int step=0;step<3&&!(gBracket->flash[i].flags&8);step++)Flash_Advance(&gBracket->flash[i]);
        }

    }
    if (gBracket->flags & 0x80000) {
        if (StreamSe_GetStat(0) == 5) {
            switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
            case 0:
                Bgm_Play(0x10B29);
                break;
            case 2:
                Bgm_Play(0x10B24);
                break;
            case 1:
            case 3:
                Bgm_Play(0x10B18);
                break;
            case 4:
                Bgm_Play(0x10B18);
                break;
            }
            gBracket->flags &= ~0x80000;
        }
    }
    if (gBracket->flags & 0x400) {
        gBracket->scroll += gBracket->scrollSpeed;
        if ((s32)gBracket->scroll >= 0x200) {
            gBracket->scroll = 0x800000p-14f;
            gBracket->flags ^= 0x400;
        }
    }
    if(Grand_Count()){
        if(gBracket->started && !gBracket->seq && !(gBracket->flags&(0x80|2)))gBracket->flags|=4;
        return;
    }
    if (gBracket->flags & 0x80) {
        return;
    }
    if (!(gBracket->flags & (4 | 0x20))) {
        if (gBracket->flash[0].flags & 1) {
            if (gBracket->flash[0].flags & 8) {
                if (gProgress->flags & 0x10) {
                    Bracket_StartWin(gBracket);
                } else {
                    gBracket->flags |= 4;
                }
            }
        }
    }
    if (gBracket->flags & 0x40) {
        if (gBracket->flash[1].flags & 1) {
            if (gBracket->flash[1].se & 1) {
                Snd_PlaySe(2, 0x3A);
            }
            if (gBracket->flash[1].flags & 8) {
                s32 frames;

                gBracket->flags ^= 0x40;
                gBracket->seq = 1;
                Flash_Reset(&gBracket->flash[4], 1);
                Flash_Play(&gBracket->flash[4], 1);
                Flash_GotoLabel(&gBracket->flash[3], "fl_guide_out", 1);
                MsgWin_Close();
                gBracket->flags |= 0x400;
                frames = 30;
                gBracket->scrollSpeed = (0x200 - (s32)gBracket->scroll) / frames;
            }
        }
    }
    if (gBracket->flags & 0x20) {
        if (gBracket->flash[2].flags & 8) {
            gBracket->flags ^= 0x20;
            gBracket->flags |= 4;
            (gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[gBracket->winSide ^ 1]]).flags |= 2;
            (gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[0]]).flags &= ~8;
            (gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[1]]).flags &= ~8;
            Flash_SetFlag(&gBracket->flash[2], 4, 1);
            (gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[gBracket->winSide]]).pos = (gBracket->matches.m[gBracket->match]).pos;
            if (gBracket->flags & 0x4000) {
                gBracket->flags |= 0x80;
                gBracket->flags ^= 4;
                if (((TourProgress2 * __ptr32 __uptr )gProgress)->entry == 0 && ((gBracket->matches.m[gBracket->match]).flags & 0x10)) {
                    gBracket->flags |= 0x1000;
                    gBracket->seq = 0x15F;
                } else {
                    gBracket->seq = 0xC9;
                }
            } else {
                if ((gBracket->matches.m[gBracket->match]).flags & 0x10) {
                    if ((gBracket->ents.e[(gBracket->matches.m[gBracket->match]).ent[gBracket->winSide]]).flags & 1) {
                        gBracket->flags ^= 4;
                        if (((TourProgress2 * __ptr32 __uptr )gProgress)->entry == 0 || (Port_TagTourActive() && Port_TagTourConfig(0)>0)) {
                            gBracket->seq = 0xFB;
                        } else {
                            gBracket->seq = 0x12D;
                        }
                        gBracket->flags |= 0x80;
                        return;
                    }
                } else if ((gBracket->matches.m[gBracket->match]).flags & 4) {
                    gBracket->matches.m[(gBracket->matches.m[gBracket->match]).next].ent[0] = (gBracket->matches.m[gBracket->match]).ent[gBracket->winSide];
                } else if ((gBracket->matches.m[gBracket->match]).flags & 8) {
                    gBracket->matches.m[(gBracket->matches.m[gBracket->match]).next].ent[1] = (gBracket->matches.m[gBracket->match]).ent[gBracket->winSide];
                }
                Bracket_NextMatch(gBracket);
            }
        }
    }
}



static int sPortTournamentConfirm;
extern void PortInput_KeyboardContext(unsigned);

void Bracket_Input(s32 *result) {

    if(Grand_Count()){
        if(!gBracket->seq && (gBracket->flags&4)){
            if(gPad[0].gamePressed&0x400){Bracket_OnSaveDone();return;}
            if(gPad[0].gamePressed&0x200){
                gBracket->flags&=~4;gBracket->seq=1;Snd_PlaySe(1,1);
            }
        }
        return;
    }


    if(Port_TagTourActive()&&(gPad[0].pressed&0x00004000))sPortTournamentConfirm=1;

    if (gBracket->flags & 4) {

        if(Port_TagTourActive()&&(gPad[0].gamePressed&0x400)){
            gBracket->flags|=2|0x80;gBracket->flags&=~4;gBracket->result=0;gBracket->timer=0xF;return;
        }
        if(Port_TagTourActive()&&Port_TagTourCpuMatch(gBracket)&&(gPad[0].gamePressed&0x800)){
            gBracket->flags&=~4;Port_TagTourSkip(gBracket);Snd_PlaySe(1,1);return;
        }

        if (gPad[0].gameHeld & 1) {
            if (gBracket->scroll < 0x0p0f) {
                gBracket->scroll += 0xc00000p-22f;
                if (gBracket->scroll > 0x0p0f) {
                    gBracket->scroll = 0x0p0f;
                }
            }
        } else if (gPad[0].gameHeld & 2) {
            if (gBracket->scroll > (-0x800000p-14f)) {
                gBracket->scroll -= 0xc00000p-22f;
                if (gBracket->scroll < (-0x800000p-14f)) {
                    gBracket->scroll = (-0x800000p-14f);
                }
            }
        } else if ((gPad[0].gamePressed & 0x200)

                   ||(Port_TagTourActive()&&sPortTournamentConfirm)

        ) {

            sPortTournamentConfirm=0;

            Bracket_StartVs(gBracket);
            gBracket->flags ^= 4;
            Snd_PlaySe(1, 1);
        }
    }
}





s32 Bracket_Run(void) {
    s32 result = 1;

    Bracket_Init();

    sPortTournamentConfirm=0;PortInput_KeyboardContext(1);

    gBracket->result = result;
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Bracket_UpdateImages(gBracket);
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            Bracket_UpdateSeq(gBracket);
            Bracket_Update();
        }
        Bracket_Draw();
        gBracket->mcState = McFlow_Update();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gProgress->flags & 0x10)) {
                if (gBracket->started == 0) {
                    gBracket->started = 1;
                    gBracket->seq = 0x33;
                }
            } else if (gBracket->started == 0) {
                gBracket->started = 1;
                if(Grand_Count() && Grand_Eliminated()){
                    gBracket->flags|=0x80;gBracket->seq=0xC9;
                }else gBracket->seq = 0x97;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if (gBracket->loadState != 0) {
                continue;
            }
            break;
        }
        if (gBracket->flags & 2) {
            if (--gBracket->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gBracket->mcState == 0) {
            Bracket_Input(&gBracket->result);
        }
    }
    if (gBracket->result != 0) {
        gProgress->flags |= 0x10;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->round = gBracket->round;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->match = gBracket->match;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->ents = gBracket->ents;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->matches = gBracket->matches;
        Bracket_SetupBattle(gBracket);
    } else {
        ((TourProgress2 * __ptr32 __uptr )gProgress)->round = 0;
        ((TourProgress2 * __ptr32 __uptr )gProgress)->match = 0;
        memset(&((TourProgress2 * __ptr32 __uptr )gProgress)->ents, 0, sizeof(TourEntrants));
        memset(&((TourProgress2 * __ptr32 __uptr )gProgress)->matches, 0, sizeof(TourMatches));
        gProgress->flags &= ~0x10;
        gProgress->flags &= ~0x20;
    }
    result = gBracket->result;
    Bracket_Term();
    Dma_ResetBuffers();
    return result;
}
