# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c"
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
# 1 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2

# 1 "port/include/grand_individual.h" 1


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
# 4 "port/include/grand_individual.h" 2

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
# 3 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2
# 1 "port/include/tag_tournament_port.h" 1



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
# 4 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2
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
# 5 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2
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
# 6 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2
# 1 "include/menu/menu_l.h" 1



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
# 5 "include/menu/menu_l.h" 2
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
# 6 "include/menu/menu_l.h" 2
# 26 "include/menu/menu_l.h"
extern void *memcpy(void *, const void *, u32);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_SetOffset(MFlash *flash, s32 x, s32 y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern s32 ChrTbl_GetCost(s32 chara);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_Finish(void);


typedef struct LBattleResult {
               u8 unk0[0x2C];
               f32 health[2];
} LBattleResult;

extern LBattleResult *BattleResult_GetPtr(void);


typedef struct LCommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
} LCommonRes;

extern LCommonRes * __ptr32 __uptr gCommonRes;


typedef struct LChrCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} LChrCell;






typedef struct LChrGridList {
               s32 count;
               s32 unk4[3];
               LChrCell cell[1];
} LChrGridList;

extern void ChrGrid_MoveLeft(LChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(LChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(LChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(LChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_PrevForm(s32 *forms, s32 *form);
extern void ChrGrid_NextForm(s32 *forms, s32 *form);
extern s32 ChrGrid_IsSelectable(LChrCell *cells, s32 index);
extern void ChrGrid_Build(s32 *outCount, LChrCell *out, s32 *inCount, LChrCell *in, s32 *customCount,
                          LChrCell *custom);


typedef struct LItemSet {
               u16 id[8];
} LItemSet;


typedef struct LSaveCustom {
               LItemSet set[3];
               s32 unk30;
               u16 level;
               u16 unk36;
} LSaveCustom;





typedef struct LSaveBody {
                 s32 unlockFlags;
                 s32 level;
                 SaveSlot slot[9];
                 u8 unkA0[0xC10 - 0xA0];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 u8 unkC34[0x1808 - 0xC34];
                 LSaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
} LSaveBody;

typedef struct LSave {
               s32 sum[2];
               LSaveBody body;
} LSave;





extern void ItemPanel_Init(u32 *pack, s32 side);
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
# 153 "include/menu/menu_l.h"
typedef struct LTourEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 pos;
               f32 health;
               LItemSet item;
} LTourEntrant;
# 172 "include/menu/menu_l.h"
typedef struct LTourMatch {
               u16 flags;
               u16 ent[2];
               u16 next;
               u16 pos;
               u16 vsAnim;
               u16 view;
               u16 winAnim;
} LTourMatch;
# 191 "include/menu/menu_l.h"
typedef struct LTourProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x68];
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 unk90[2];
                LTourEntrant entrant[17];
} LTourProgress;




typedef struct LTourCpu {
               s32 cpuLevel;
               LItemSet item;
} LTourCpu;




typedef struct LTourPrize {
               s32 unk0[4];
               s32 prize[7][3];
} LTourPrize;
# 229 "include/menu/menu_l.h"
typedef struct LBracketReward {
               s32 kind;
               s32 value;
} LBracketReward;
# 244 "include/menu/menu_l.h"
typedef struct LBracket {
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
                 LChrCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 LChrCell gridBuf[165];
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
                 LTourEntrant entrant[17];
                 LTourMatch match_[16];
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 LTourCpu * __ptr32 __uptr cpu;
                 LTourPrize * __ptr32 __uptr prize;
                 LBracketReward reward[8];
                 s32 rewardCount;
                 s32 rewardIdx;
} LBracket;
# 312 "include/menu/menu_l.h"
extern void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
extern void GetWin_Init(void *pack, s32 lang);

void Bracket_Load(LBracket *b);
void Bracket_PlayCpuMatch(LBracket *b, s32 match);
s32 Bracket_GetViewX(s32 view);
s32 Bracket_GetPosX(s32 pos);
s32 Bracket_GetPosY(s32 pos);
void Bracket_InitMatches(LBracket *b);
s32 Bracket_IsPlayerOut(LBracket *b);
void Bracket_FillEntrants(LBracket *b);
void Bracket_ShuffleEntrants(LBracket *b);
void Bracket_SetChipTex(LBracket *b);
void Bracket_PlayCpuMatches(LBracket *b);
void Bracket_NextMatch(LBracket *b);
void Bracket_ApplyResult(LBracket *b);
void Bracket_StartVs(LBracket *b);
void Bracket_StartWin(LBracket *b);
void Bracket_UpdateImages(LBracket *b);
void Bracket_LoadImages(LBracket *b);
s32 Bracket_PickStage(s32 yamcha);
void Bracket_SetupBattle(LBracket *b);
void Bracket_GivePrizes(LBracket *b, s32 second);
s32 Bracket_DrawDragonBall(s32 tour, s32 level, s32 second);







typedef struct LSelEntry {
               s32 col;
               s32 row;
               s32 form;
               s32 recCol;
               s32 recRow;
               s32 custom;
               s32 costume;
               s32 chara;
               LItemSet items;
} LSelEntry;


typedef struct SoloSelState {
               LSelEntry entry;
               s32 rowChara[7];
               s32 prevRowChara[7];
               s32 flags;
               s32 image;
               s32 step;
               s32 rowAnim;
} SoloSelState;
# 378 "include/menu/menu_l.h"
typedef struct SoloSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile;
                 void * __ptr32 __uptr imageRes;
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 MFlash flash[3];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr texA[20];
                 u8 * __ptr32 __uptr texC[11];
                 u8 * __ptr32 __uptr texB[25];
                 s32 flags;
                 s32 voiceLine;
                 s32 loadState;
                 s32 unk198;
                 s32 timer;
                 s32 helpItem;
                 SoloSelState state;
                 SoloSelState * __ptr32 __uptr sel;
                 s32 gridCount;
                 LChrCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 LChrCell gridBuf[165];
                 s32 rows;
                 s32 customCount;
                 s32 colorCount;
                 f32 imageAlpha;
                 s32 endStep;
                 s32 talker;
                 s32 blink[2];
                 s32 talk[2];
                 MTextBox box[2];
                 void * __ptr32 __uptr items;
} SoloSel;
# 443 "include/menu/menu_l.h"
typedef struct SoloProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                LSelEntry lastEntry;
} SoloProgress;



extern SoloSel * __ptr32 __uptr gSoloSel;

void SoloSel_SwapRowTex(void);
void SoloSel_SetRowTex(void);
void SoloSel_UpdateImage(void);
void SoloSel_ChangeImage(void);
void SoloSel_ClipGoto(s32 movie, s32 kind, char *label);
void SoloSel_Init(s32 section);
void SoloSel_Term(void);
void SoloSel_Draw(void);
void SoloSel_Update(void);
void SoloSel_Input(s32 *result);
void SoloSel_UpdateEnd(void);
s32 SoloSel_Run(s32 section);
# 9 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c" 2
# 29 "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_f.c"
static void * __ptr32 __uptr sBracketPortraitRaw[17];
static MTexRes * __ptr32 __uptr sBracketPortraitRes[17];
static s32 sBracketPortraitChara[17],sBracketPortraitCostume[17];
void Port_BracketFreePortraits(void){
 s32 i;for(i=0;i<17;i++){
  Port_Beta8FreeSmallPortrait(sBracketPortraitRaw[i]);sBracketPortraitRaw[i]=0;sBracketPortraitRes[i]=0;
 }
}
static MTexRes *Port_BracketChip(LBracket *b,s32 entrant){
 s32 i,empty=-1,c=b->entrant[entrant].chara,k=b->entrant[entrant].costume;void * __ptr32 __uptr raw;MTexRes * __ptr32 __uptr res;
 for(i=0;i<17;i++){
  if(sBracketPortraitRaw[i]&&sBracketPortraitChara[i]==c&&sBracketPortraitCostume[i]==k)return sBracketPortraitRes[i];
  if(!sBracketPortraitRaw[i]&&empty<0)empty=i;
 }
 if(empty>=0&&(raw=Port_Beta8LoadSmallPortrait(c,k))!=0){
  res=(MTexRes* __ptr32 __uptr )raw;Res_RelocateOffsets(&res,raw,raw);
  sBracketPortraitRaw[empty]=raw;sBracketPortraitRes[empty]=res;sBracketPortraitChara[empty]=c;sBracketPortraitCostume[empty]=k;return res;
 }
 if(c<0||c>=(s32)b->chips[0])c=0;
 return (MTexRes* __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->chips) + ((((u32 * __ptr32 __uptr )(b->chips))[c+1] >> 2) << 2));
}





void Bracket_Load(LBracket *b) {

    Port_BracketFreePortraits();

    u8 * __ptr32 __uptr bgTex[3];
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    if (b->pack == 0) {
        b->pack = File_LoadSync(gProgress->baseFile + ((LTourProgress * __ptr32 __uptr )gProgress)->tour + 6, 0, 0);
    }
    b->res = Sprite_Unpack(b->pack, 0, 0);


    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[32] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[18] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[34] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[20] = ((res)->tex + (0) * 0x40);
    b->texTitle[22] = ((res)->tex + (1) * 0x40);
    b->texTitle[19] = ((res)->tex + (2) * 0x40);
    b->texTitle[21] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[35] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[17] = ((res)->tex + (0) * 0x40);
    b->texTitle[15] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[37] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[16] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[28] = ((res)->tex + (0) * 0x40);
    b->texTitle[30] = ((res)->tex + (1) * 0x40);
    b->texTitle[27] = ((res)->tex + (2) * 0x40);
    b->texTitle[29] = ((res)->tex + (3) * 0x40);
    b->texTitle[35] = ((res)->tex + (4) * 0x40);
    b->texTitle[34] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[23] = ((res)->tex + (0) * 0x40);
    b->texTitle[24] = ((res)->tex + (1) * 0x40);
    b->texTitle[26] = ((res)->tex + (2) * 0x40);
    b->texTitle[31] = ((res)->tex + (3) * 0x40);
    bgTex[0] = ((res)->tex + (3) * 0x40);
    bgTex[2] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[9] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[37] = ((res)->tex + (0) * 0x40);
    b->texTitle[33] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[36] = ((res)->tex + (0) * 0x40);
    b->texTitle[32] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTitle[2] = ((res)->tex + (0) * 0x40);
    b->texTitle[4] = ((res)->tex + (1) * 0x40);
    b->texTitle[6] = ((res)->tex + (2) * 0x40);
    b->texTitle[8] = ((res)->tex + (3) * 0x40);
    b->texTitle[1] = ((res)->tex + (4) * 0x40);
    b->texTitle[3] = ((res)->tex + (5) * 0x40);
    b->texTitle[5] = ((res)->tex + (6) * 0x40);
    b->texTitle[7] = ((res)->tex + (7) * 0x40);
    b->texTitle[25] = ((res)->tex + (8) * 0x40);
    bgTex[1] = ((res)->tex + (8) * 0x40);
    Flash_Create(&b->flash[5], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[4] >> 2) << 2)), b->texTitle);
    Flash_Play(&b->flash[5], 1);
    if (gProgress->flags & 0x10) {
        Flash_GotoLabel(&b->flash[5], "fl_title_in", 1);
    }


    b->file = File_LoadSync(((LTourProgress * __ptr32 __uptr )gProgress)->tour + 0x3C9, 0, 0);
    TourBg_Init(b->file, ((LTourProgress * __ptr32 __uptr )gProgress)->tour, bgTex);


    switch (((LTourProgress * __ptr32 __uptr )gProgress)->tour) {
    case 1:
    case 2:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[43] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->texGuide[0] = ((res)->tex + (0) * 0x40);
        b->texGuide[2] = ((res)->tex + (1) * 0x40);
        b->texGuide[1] = ((res)->tex + (3) * 0x40);
        b->guideTex[0] = res;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[44] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->guideTex[1] = res;
        Flash_Create(&b->flash[3], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[29] >> 2) << 2)), b->texGuide);
        break;
    case 0:
    case 3:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[43] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->texGuide[0] = ((res)->tex + (0) * 0x40);
        b->texGuide[1] = ((res)->tex + (1) * 0x40);
        Flash_Create(&b->flash[3], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[29] >> 2) << 2)), b->texGuide);
        break;
    case 4:
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[43] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->texGuide[0] = ((res)->tex + (0) * 0x40);
        b->texGuide[2] = ((res)->tex + (1) * 0x40);
        b->texGuide[1] = ((res)->tex + (3) * 0x40);
        b->guideTex[0] = res;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[44] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->guideTex[1] = res;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[45] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        b->texGuide[6] = ((res)->tex + (0) * 0x40);
        b->texGuide[8] = ((res)->tex + (1) * 0x40);
        b->texGuide[7] = ((res)->tex + (3) * 0x40);
        Flash_Create(&b->flash[3], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[29] >> 2) << 2)), b->texGuide);
        break;
    }
    if (!(gProgress->flags & 0x10)) {
        Flash_Play(&b->flash[3], 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_in", 1);
    }


    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTree[25] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTree[7] = ((res)->tex + (0) * 0x40);
    b->texTree[8] = ((res)->tex + (1) * 0x40);
    b->texMoveA[2] = ((res)->tex + (0) * 0x40);
    b->texMoveA[3] = ((res)->tex + (1) * 0x40);
    b->texMoveB[2] = ((res)->tex + (0) * 0x40);
    b->texMoveB[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTree[5] = ((res)->tex + (0) * 0x40);
    b->texTree[4] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[30] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texTree[0] = ((res)->tex + (0) * 0x40);
    b->texTree[1] = ((res)->tex + (1) * 0x40);
    b->texTree[2] = ((res)->tex + (2) * 0x40);
    b->texTree[3] = ((res)->tex + (3) * 0x40);
    Flash_Create(&b->flash[0], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[10] >> 2) << 2)), b->texTree);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texMoveA[0] = ((res)->tex + (0) * 0x40);
    b->texMoveB[0] = ((res)->tex + (0) * 0x40);
    b->texMoveB[5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texMoveA[5] = ((res)->tex + (0) * 0x40);
    Flash_Create(&b->flash[1], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[13] >> 2) << 2)), b->texMoveA);
    Flash_Create(&b->flash[2], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[14] >> 2) << 2)), b->texMoveB);


    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texVs[2] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texVs[7] = ((res)->tex + (0) * 0x40);
    b->texVs[8] = ((res)->tex + (2) * 0x40);
    b->texVs[9] = ((res)->tex + (1) * 0x40);
    b->texVs[10] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texVs[1] = ((res)->tex + (0) * 0x40);
    b->texVs[4] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texVs[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    b->texVs[0] = ((res)->tex + (0) * 0x40);
    b->texVs[11] = ((res)->tex + (1) * 0x40);
    Flash_Create(&b->flash[4], ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[16] >> 2) << 2)), b->texVs);
    if (gProgress->flags & 0x10) {
        Flash_Play(&b->flash[4], 1);
        Flash_GotoLabel(&b->flash[4], "fl_in", 1);
    }


    b->msgText = ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[25] >> 2) << 2));
    b->subtitles = ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[39] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[26] >> 2) << 2)), b->msgText, 0, 0);
    if (!(gProgress->flags & 0x10)) {
        MsgWin_Open();
    }
    Dialog_Init(((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[36] >> 2) << 2)), 0, 0);
    GetWin_Init(((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[42] >> 2) << 2)), 1);
    b->nameText = ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[21] >> 2) << 2));
    b->formText = ((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[22] >> 2) << 2));

    {


        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(b->nameText, 210, "Spopovich");
        Port_TextPatch(b->nameText, 212, "Yamu");
        Port_TextPatch(b->formText, 210, "180");
        Port_TextPatch(b->formText, 212, "200");
    }

    b->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[23] >> 2) << 2));
    for (i = 0; i < (s32)(b->chips[0]>0&&b->chips[0]<=1024?b->chips[0]:165); i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->chips) + ((((u32 * __ptr32 __uptr )(b->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    b->grid = (LChrCell * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[24] >> 2) << 2)) + 0x10);
    b->gridCount = b->res[b->res[24] >> 2];
    b->cpu = (LTourCpu * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[31] >> 2) << 2));
    b->prize = (LTourPrize * __ptr32 __uptr )((u8 * __ptr32 __uptr )(b->res) + ((((u32 * __ptr32 __uptr )(b->res))[41] >> 2) << 2));
}






void Bracket_PlayCpuMatch(LBracket *b, s32 match) {
    s32 win = 0;

    if (b->match_[match].flags & 1) {
        return;
    }
    if (b->entrant[b->match_[match].ent[0]].flags & 1) {
        return;
    }
    if (b->entrant[b->match_[match].ent[1]].flags & 1) {
        return;
    }
    if (b->entrant[b->match_[match].ent[0]].flags & 2) {
        win = 0;
    } else if (b->entrant[b->match_[match].ent[1]].flags & 2) {
        win = 1;
    } else {
        win = Rand_Range(2);
        b->entrant[b->match_[match].ent[win ^ 1]].flags |= 2;
    }
    b->entrant[b->match_[match].ent[win]].pos = b->match_[match].pos;
    if (b->match_[match].flags & 4) {
        b->match_[b->match_[match].next].ent[0] = b->match_[match].ent[win];
    } else if (b->match_[match].flags & 8) {
        b->match_[b->match_[match].next].ent[1] = b->match_[match].ent[win];
    }
    b->match_[match].flags |= 1;
}


s32 Bracket_GetViewX(s32 view) {
    switch (view) {
    case 0:
        return 0;
    case 1:
        return 0x50;
    case 2:
        return 0xC4;
    case 3:
        return 0x138;
    case 4:
        return 0x1AC;
    case 5:
        return 0x200;
    case 6:
        return 0x8A;
    case 7:
        return 0x172;
    case 8:
        return 0x16;
    case 9:
        return 0x1E4;
    case 10:
        return 0x100;
    case 11:
        return 0x32;
    }
    return 0;
}


s32 Bracket_GetPosX(s32 pos) {
    switch (pos) {
    case 0:
        return 0x33;
    case 1:
        return 0x6D;
    case 2:
        return 0xA7;
    case 3:
        return 0xE1;
    case 4:
        return 0x11B;
    case 5:
        return 0x155;
    case 6:
        return 0x18F;
    case 7:
        return 0x1C9;
    case 8:
        return 0x203;
    case 9:
        return 0x23D;
    case 10:
        return 0x277;
    case 11:
        return 0x2B1;
    case 12:
        return 0x2EB;
    case 13:
        return 0x325;
    case 14:
        return 0x35F;
    case 15:
        return 0x399;
    case 16:
        return 0x50;
    case 17:
        return 0xC4;
    case 18:
        return 0x137;
    case 19:
        return 0x1AB;
    case 20:
        return 0x21F;
    case 21:
        return 0x293;
    case 22:
        return 0x306;
    case 23:
        return 0x37A;
    case 24:
        return 0x8A;
    case 25:
        return 0x171;
    case 26:
        return 0x259;
    case 27:
        return 0x340;
    case 28:
        return 0xFD;
    case 29:
        return 0x2CC;
    case 30:
        return 0x54;
    case 31:
        return 0x1E5;
    case 32:
        return 0x11E;
    }
    return 0;
}


s32 Bracket_GetPosY(s32 pos) {
    switch (pos) {
    case 0:
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
    case 11:
    case 12:
    case 13:
    case 14:
    case 15:
        return 0x10D;
    case 16:
    case 17:
    case 18:
    case 19:
    case 20:
    case 21:
    case 22:
    case 23:
        return 0xDC;
    case 24:
    case 25:
    case 26:
    case 27:
        return 0xC9;
    case 28:
    case 29:
        return 0xA7;
    case 30:
    case 31:
        return 0x89;
    case 32:
        return 0x67;
    }
    return 0;
}


void Bracket_InitMatches(LBracket *b) {
    memset(b->match_, 0, sizeof(b->match_));
    b->match_[0].ent[0] = 0;
    b->match_[0].ent[1] = 1;
    b->match_[1].ent[0] = 2;
    b->match_[1].ent[1] = 3;
    b->match_[2].ent[0] = 4;
    b->match_[2].ent[1] = 5;
    b->match_[3].ent[0] = 6;
    b->match_[3].ent[1] = 7;
    b->match_[4].ent[0] = 8;
    b->match_[4].ent[1] = 9;
    b->match_[5].ent[0] = 10;
    b->match_[5].ent[1] = 11;
    b->match_[6].ent[0] = 12;
    b->match_[6].ent[1] = 13;
    b->match_[7].ent[0] = 14;
    b->match_[7].ent[1] = 15;
    b->match_[15].ent[0] = 16;

    b->match_[0].flags = 4;
    b->match_[0].next = 8;
    b->match_[0].pos = 16;
    b->match_[0].vsAnim = 0;
    b->match_[0].view = 0;
    b->match_[0].winAnim = 0;
    b->match_[1].flags = 8;
    b->match_[1].next = 8;
    b->match_[1].pos = 17;
    b->match_[1].vsAnim = 0;
    b->match_[1].view = 0;
    b->match_[1].winAnim = 0;
    b->match_[2].flags = 4;
    b->match_[2].next = 9;
    b->match_[2].pos = 18;
    b->match_[2].vsAnim = 0;
    b->match_[2].view = 1;
    b->match_[2].winAnim = 0;
    b->match_[3].flags = 8;
    b->match_[3].next = 9;
    b->match_[3].pos = 19;
    b->match_[3].vsAnim = 0;
    b->match_[3].view = 2;
    b->match_[3].winAnim = 0;
    b->match_[4].flags = 4;
    b->match_[4].next = 10;
    b->match_[4].pos = 20;
    b->match_[4].vsAnim = 0;
    b->match_[4].view = 3;
    b->match_[4].winAnim = 0;
    b->match_[5].flags = 8;
    b->match_[5].next = 10;
    b->match_[5].pos = 21;
    b->match_[5].vsAnim = 0;
    b->match_[5].view = 4;
    b->match_[5].winAnim = 0;
    b->match_[6].flags = 4;
    b->match_[6].next = 11;
    b->match_[6].pos = 22;
    b->match_[6].vsAnim = 0;
    b->match_[6].view = 5;
    b->match_[6].winAnim = 0;
    b->match_[7].flags = 8 | 2;
    b->match_[7].next = 11;
    b->match_[7].pos = 23;
    b->match_[7].vsAnim = 0;
    b->match_[7].view = 5;
    b->match_[7].winAnim = 0;
    b->match_[8].flags = 4;
    b->match_[8].next = 12;
    b->match_[8].pos = 24;
    b->match_[8].vsAnim = 1;
    b->match_[8].view = 0;
    b->match_[8].winAnim = 1;
    b->match_[9].flags = 8;
    b->match_[9].next = 12;
    b->match_[9].pos = 25;
    b->match_[9].vsAnim = 1;
    b->match_[9].view = 6;
    b->match_[9].winAnim = 1;
    b->match_[10].flags = 4;
    b->match_[10].next = 13;
    b->match_[10].pos = 26;
    b->match_[10].vsAnim = 1;
    b->match_[10].view = 7;
    b->match_[10].winAnim = 1;
    b->match_[11].flags = 8 | 2;
    b->match_[11].next = 13;
    b->match_[11].pos = 27;
    b->match_[11].vsAnim = 1;
    b->match_[11].view = 5;
    b->match_[11].winAnim = 1;
    b->match_[12].flags = 4;
    b->match_[12].next = 14;
    b->match_[12].pos = 28;
    b->match_[12].vsAnim = 2;
    b->match_[12].view = 8;
    b->match_[12].winAnim = 2;
    b->match_[13].flags = 8 | 2;
    b->match_[13].next = 14;
    b->match_[13].pos = 29;
    b->match_[13].vsAnim = 2;
    b->match_[13].view = 9;
    b->match_[13].winAnim = 2;
    b->match_[14].flags = 8 | 2;
    b->match_[14].next = 15;
    b->match_[14].pos = 31;
    b->match_[14].vsAnim = 3;
    b->match_[14].view = 10;
    b->match_[14].winAnim = 3;
    b->match_[15].flags = 0x10 | 2;
    b->match_[15].pos = 32;
    b->match_[15].vsAnim = 4;
    b->match_[15].view = 11;
    b->match_[15].winAnim = 4;
}


s32 Bracket_IsPlayerOut(LBracket *b) {
    s32 i;

    for (i = 0; i < 17; i++) {
        if ((b->entrant[i].flags & 1) && !(b->entrant[i].flags & 2)) {
            break;
        }
    }
    return i == 17;
}







extern unsigned Port_TagTourRandomIndex(unsigned);
extern int Port_TournamentEligible(int,int);
extern void Port_WorldFinalSeed(int team);
extern int Port_TournamentCompose(const int *,int);

void Bracket_FillEntrants(LBracket *b) {
    s32 miss = 0;
    s32 boss = -1;
    s32 i;


    if(Port_TagTourActive()&&Port_TagTourConfig(2)==4){
        int used[17]={0},id;for(i=0;i<((LTourProgress * __ptr32 __uptr )gProgress)->entryNum;i++){memcpy(&b->entrant[i],&((LTourProgress * __ptr32 __uptr )gProgress)->entrant[i],sizeof(LTourEntrant));if((b->entrant[i].unk2&0xFF00)==0x5400)used[b->entrant[i].unk2&255]=1;}
        if(!({ __auto_type __r2l1 = (0x59414d43u+(unsigned)Rand_Range(65536)); Port_TagTourSeed(0, 0, __r2l1); })){Port_TagTourCancel();return;}
        for(i=0;i<17;i++){struct TTTeam team;if(i<((LTourProgress * __ptr32 __uptr )gProgress)->entryNum)id=b->entrant[i].unk2-0x5400;else{for(id=0;id<17&&used[id];id++);if(id>=17){Port_TagTourCancel();return;}used[id]=1;memset(&b->entrant[i],0,sizeof(b->entrant[i]));}
            if(i==16)Port_WorldFinalSeed(id);
            if(!Port_TagTourTeam(id,&team)){Port_TagTourCancel();return;}b->entrant[i].unk2=0x5400+id;b->entrant[i].chara=team.fighter[0].character;b->entrant[i].costume=team.fighter[0].costume;memcpy(b->entrant[i].item.id,team.fighter[0].items,sizeof(team.fighter[0].items));}
        b->entrant[16].pos=30;b->entrant[16].flags|=4;return;
    }

    switch (((LTourProgress * __ptr32 __uptr )gProgress)->tour) {
    case 0:
        boss = Rand_Range(2) ? 0x42 : 0x38;
        break;
    case 1:
        boss = 0x37;
        break;
    case 2:
        boss = Rand_Range(2) ? 0x6B : 0x6C;
        break;
    case 3:
        boss = Rand_Range(2) ? 0x3D : 6;
        break;
    case 4:
        boss = 0x1A;
        break;
    }
    for (i = 0; i < 17; i++) {
        LChrCell * __ptr32 __uptr cell;
        s32 chara;
        s32 j;

        if (i < ((LTourProgress * __ptr32 __uptr )gProgress)->entryNum) {
            memcpy(&b->entrant[i], &((LTourProgress * __ptr32 __uptr )gProgress)->entrant[i], sizeof(LTourEntrant));
        } else {
            for (;;) {

                cell = (LChrCell * __ptr32 __uptr )(Rand_Range(b->gridCount) * sizeof(LChrCell) + (u32)b->grid);
                if (cell->id <= 0xA0

                    || Port_Beta8HasEntry(cell->id)

                ) {
                    chara = cell->id;
                    break;
                }
            }
            if (cell->formCount != 0) {
                chara = cell->form[Rand_Range(cell->formCount)];
            }
            if (((LTourProgress * __ptr32 __uptr )gProgress)->level == 0) {
                if (ChrTbl_GetCost(chara) >= 4 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            } else if (((LTourProgress * __ptr32 __uptr )gProgress)->level == 1) {
                if (ChrTbl_GetCost(chara) >= 8 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            } else {
                if (ChrTbl_GetCost(chara) < 7 && miss < 15) {
                    miss++;
                    i--;
                    continue;
                }
            }
            if (i > 0) {
                for (j = 0; j < i; j++) {
                    if (b->entrant[j].chara == chara) {
                        break;
                    }
                }
                if (j != i) {
                    i--;
                    continue;
                }
            }
            if (boss != -1 && boss == chara) {
                i--;
                continue;
            }
            miss = 0;
            b->entrant[i].chara = chara;
        }
    }

    if(Port_TagTourActive()){
        struct TTFighter roster[17];int used[17]={0},n;
        for(n=0;n<17;n++){memset(&roster[n],0,sizeof(roster[n]));roster[n].character=b->entrant[n].chara;roster[n].costume=b->entrant[n].costume;
            if((b->entrant[n].unk2&0xFF00)==0x5400)used[b->entrant[n].unk2&255]=1;}
        if(Grand_Count()){
            extern int Port_ExtraCharaOk(int,char *,int);
            int catalog[330],usedChara[330]={0},total=0;
            char why[160];
            usedChara[b->entrant[0].chara]=1;
            for(int cell=0;cell<b->gridCount && total<330;cell++){
                LChrCell * __ptr32 __uptr entry=&b->grid[cell];
                for(int form=-1;form<entry->formCount && form<7;form++){
                    int id=form<0?entry->id:entry->form[form];
                    if(id<0||id>=330||usedChara[id]||(id>0xA0&&!Port_Beta8HasEntry(id)))continue;
                    usedChara[id]=1;
                    if(Port_ExtraCharaOk(id,why,sizeof(why)))catalog[total++]=id;
                }
            }
            ({ __auto_type __r2l2 = (1+Port_TagTourRandomIndex(0xfffffffeu)); __auto_type __r2l3 = (total); __auto_type __r2l4 = (catalog); Grand_Seed(__r2l4, __r2l3, __r2l2); });
            if(!Grand_Count()){Port_TagTourCancel();return;}
        }
        if(!({ __auto_type __r2l5 = (1+Port_TagTourRandomIndex(0xfffffffeu)); __auto_type __r2l6 = (roster); Port_TagTourSeed(__r2l6, 17, __r2l5); })){Port_TagTourCancel();return;}
        if(!Grand_Count()){
            extern int Port_ExtraCharaOk(int,char *,int);
            int catalog[330],total=0,seen[330]={0};
            char why[160];
            for(int i=0;i<b->gridCount && total<330;i++){
                LChrCell * __ptr32 __uptr family=&b->grid[i];
                if(family->id<0 || family->id>=330)continue;
                int forms=family->formCount<7?family->formCount:7;
                int first=Port_TagTourRandomIndex(forms+1);
                for(int k=0;k<=forms;k++){
                    int index=(first+k)%(forms+1);
                    int id=index?family->form[index-1]:family->id;
                    if(id<0 || id>=330 || seen[id] || id==boss)continue;
                    if(id>0xA0 && !Port_Beta8HasEntry(id))continue;
                    if(!Port_ExtraCharaOk(id,why,sizeof(why)))continue;
                    seen[id]=1;catalog[total++]=id;
                }
            }
            if(!Port_TournamentCompose(catalog,total)){Port_TagTourCancel();return;}
        }
        for(n=0;n<17;n++){struct TTTeam team;int id;
            if((b->entrant[n].unk2&0xFF00)==0x5400)id=b->entrant[n].unk2&255;
            else{for(id=0;id<17&&used[id];id++);if(id>=17){Port_TagTourCancel();return;}used[id]=1;}
            if(n==16)Port_WorldFinalSeed(id);
            Port_TagTourTeam(id,&team);b->entrant[n].unk2=0x5400+id;b->entrant[n].chara=team.fighter[0].character;b->entrant[n].costume=team.fighter[0].costume;
            memcpy(b->entrant[n].item.id,team.fighter[0].items,sizeof(team.fighter[0].items));
        }
        b->entrant[16].pos=30;b->entrant[16].flags|=4;return;
    }

    if (boss != -1) {
        b->entrant[16].pos = 30;
        b->entrant[16].chara = boss;
        b->entrant[16].flags |= 4;
    }
}


void Bracket_ShuffleEntrants(LBracket *b) {
    LTourEntrant tmp;
    s32 i;

    for (i = 0; i < 16; i++) {
        s32 r = Rand_Range(16);

        tmp = b->entrant[r];
        b->entrant[r] = b->entrant[i];
        b->entrant[i] = tmp;
    }
    for (i = 0; i < 16; i += 2) {
        if (!(b->entrant[i].flags & 1) && (b->entrant[i + 1].flags & 1)) {
            tmp = b->entrant[i + 1];
            b->entrant[i + 1] = b->entrant[i];
            b->entrant[i] = tmp;
        }
    }
    for (i = 0; i < 16; i++) {
        b->entrant[i].pos = i;
    }
}


void Bracket_SetChipTex(LBracket *b) {
    s32 tbl[17] = {6, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24};
    s32 i;

    for (i = 0; i < 17; i++) {
        b->texTree[tbl[i]] = ((Port_BracketChip(b,i))->tex + (0) * 0x40);
    }
}


void Bracket_PlayCpuMatches(LBracket *b) {
    s32 round = 0;
    s32 i;

    for (i = 0; i < 16; i++) {
        if ((b->entrant[b->match_[i].ent[0]].flags & 1) ||
            (b->entrant[b->match_[i].ent[1]].flags & 1)) {
            if (b->match_[i].flags & 2) {
                round++;
                if (b->round < round) {
                    return;
                }
            }
        } else {
            Bracket_PlayCpuMatch(b, i);
            if (b->match_[i].flags & 2) {
                round++;
                if (b->round < round) {
                    return;
                }
            }
        }
    }
}


void Bracket_NextMatch(LBracket *b) {
    do {
        if (b->match_[b->match].flags & 2) {
            gProgress->flags &= ~0x20;
            b->round++;
            if (b->round < 5) {
                b->seq = 0x65;
            }
        }
        b->match++;
        if (b->entrant[b->match_[b->match].ent[0]].flags & 1) {
            break;
        }
    } while (!(b->entrant[b->match_[b->match].ent[1]].flags & 1));
}






void Bracket_ApplyResult(LBracket *b) {
    s32 flags = BattleResult_GetFlags();
    LBattleResult * __ptr32 __uptr res = BattleResult_GetPtr();

    if(Port_TagTourActive()&&(flags&3))Port_TagTourResult((flags&1)?0:1);


    if (flags & 1) {
        if (b->entrant[b->match_[b->match].ent[0]].flags & 1) {
            b->entrant[b->match_[b->match].ent[1]].flags |= 2;
            b->winSide = 0;
            b->flags |= 0x10;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= 0x4000;
            }
            b->entrant[b->match_[b->match].ent[0]].health = res->health[0];
            b->entrant[b->match_[b->match].ent[1]].flags ^= 2;
        } else {
            b->entrant[b->match_[b->match].ent[0]].flags |= 2;
            b->winSide = 1;
            b->flags |= 0x10;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= 0x4000;
            }
            b->entrant[b->match_[b->match].ent[1]].health = res->health[0];
            b->entrant[b->match_[b->match].ent[0]].flags ^= 2;
        }
    } else if (flags & 2) {
        if (b->entrant[b->match_[b->match].ent[0]].flags & 1) {
            b->entrant[b->match_[b->match].ent[0]].flags |= 2;
            b->winSide = 1;
            b->flags |= 0x10;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= 0x4000;
            }
            b->entrant[b->match_[b->match].ent[1]].health = res->health[1];
            b->entrant[b->match_[b->match].ent[0]].flags ^= 2;
        } else {
            b->entrant[b->match_[b->match].ent[1]].flags |= 2;
            b->winSide = 0;
            b->flags |= 0x10;
            if (Bracket_IsPlayerOut(b)) {
                b->flags |= 0x4000;
            }
            b->entrant[b->match_[b->match].ent[0]].health = res->health[1];
            b->entrant[b->match_[b->match].ent[1]].flags ^= 2;
        }
    }
    b->entrant[b->match_[b->match].ent[0]].flags &= ~8;
    b->entrant[b->match_[b->match].ent[1]].flags &= ~8;
    b->match_[b->match].flags |= 1;
}


int Port_TagTourCpuMatch(LBracket *b){
    struct TTTeam a,c;
    int l=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
    int r=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
    return Port_TagTourTeam(l,&a)&&Port_TagTourTeam(r,&c)&&!a.human&&!c.human;
}
void Port_TagTourSkip(LBracket *b){
    int left=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
    int right=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
    int win=Rand_Range(2),lose=b->match_[b->match].ent[1-win];
    if(!Port_TagTourCpuMatch(b)||!Port_TagTourMatch(left,right,0))return;
    Port_TagTourResult(win);b->winSide=win;
    b->entrant[lose].flags|=2;
    if(Bracket_IsPlayerOut(b))b->flags|=0x4000;
    b->entrant[lose].flags&=~2;
    b->match_[b->match].flags|=1;
    Bracket_StartWin(b);
}



void Bracket_StartVs(LBracket *b) {
    char name[64];
    MFlash * __ptr32 __uptr flash = &b->flash[1];
    MTexRes * __ptr32 __uptr res;

    b->loadState = 1;
    b->flags |= 0x40;
    res = Port_BracketChip(b,b->match_[b->match].ent[0]);
    b->texMoveA[1] = ((res)->tex + (0) * 0x40);
    res = Port_BracketChip(b,b->match_[b->match].ent[1]);
    b->texMoveA[4] = ((res)->tex + (0) * 0x40);
    b->scroll = -(f32)Bracket_GetViewX(b->match_[b->match].view);
    Flash_SetOffset(&b->flash[0], b->scroll, 0);
    b->entrant[b->match_[b->match].ent[0]].flags |= 8;
    b->entrant[b->match_[b->match].ent[1]].flags |= 8;
    Flash_Play(flash, 1);
    sprintf(name, "fr_vs_action_%d", b->match_[b->match].vsAnim + 1);
    Flash_GotoLabel(flash, name, 1);
}


void Bracket_StartWin(LBracket *b) {
    char name[64];
    MFlash * __ptr32 __uptr flash = &b->flash[2];
    MTexRes * __ptr32 __uptr res;

    b->flags |= 0x20;
    res = Port_BracketChip(b,b->match_[b->match].ent[0]);
    b->texMoveB[1] = ((res)->tex + (0) * 0x40);
    res = Port_BracketChip(b,b->match_[b->match].ent[1]);
    b->texMoveB[4] = ((res)->tex + (0) * 0x40);
    b->scroll = -(f32)Bracket_GetViewX(b->match_[b->match].view);
    Flash_SetOffset(&b->flash[0], b->scroll, 0);
    b->entrant[b->match_[b->match].ent[0]].flags |= 8;
    b->entrant[b->match_[b->match].ent[1]].flags |= 8;
    Flash_Play(flash, 1);
    sprintf(name, b->winSide != 0 ? "fr_win_action_%dR" : "fr_win_action_%dL", b->match_[b->match].winAnim + 1);
    Flash_GotoLabel(flash, name, 1);
}


void Bracket_UpdateImages(LBracket *b) {
    s32 chara[2];
    MTexRes * __ptr32 __uptr res;
    s32 * __ptr32 __uptr p = chara;

    memset(p, 0, 8);
    switch (b->loadState) {
    case 1:
        b->texVs[6] = 0;
        b->texVs[5] = 0;
        chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
        chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
        File_CancelRequests();
        ({ __auto_type __r2l7 = (b->imageFile[0]); __auto_type __r2l8 = (Port_Beta8PortraitResolve(chara[0],b->entrant[b->match_[b->match].ent[0]].costume,(chara[0]<=160?chara[0]:0)+0x2F9)); File_Request(__r2l8, __r2l7, 0x20800); });
        ({ __auto_type __r2l9 = (b->imageFile[1]); __auto_type __r2l10 = (Port_Beta8PortraitResolve(chara[1],b->entrant[b->match_[b->match].ent[1]].costume,(chara[1]<=160?chara[1]:0)+0x2F9)); File_Request(__r2l10, __r2l9, 0x20800); });
        b->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            b->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(b->imageFile[0], b->imageRes[0], 0);
        Sprite_Unpack(b->imageFile[1], b->imageRes[1], 0);
        res = b->imageRes[0];
        Res_RelocateOffsets(&res, res, res);
        b->texVs[6] = ((res)->tex + (0) * 0x40);
        res = b->imageRes[1];
        Res_RelocateOffsets(&res, res, res);
        b->texVs[5] = ((res)->tex + (0) * 0x40);
        b->flags |= 0x200;
        b->loadState = 0;
        break;
    }
}


void Bracket_LoadImages(LBracket *b) {
    s32 chara[2];
    MTexRes * __ptr32 __uptr res;
    s32 * __ptr32 __uptr p = chara;

    memset(p, 0, 8);
    chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
    chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
    ({ __auto_type __r2l11 = (b->imageFile[0]); __auto_type __r2l12 = (Port_Beta8PortraitResolve(chara[0],b->entrant[b->match_[b->match].ent[0]].costume,(chara[0]<=160?chara[0]:0)+0x2F9)); File_LoadSync(__r2l12, __r2l11, 0x20800); });
    ({ __auto_type __r2l13 = (b->imageFile[1]); __auto_type __r2l14 = (Port_Beta8PortraitResolve(chara[1],b->entrant[b->match_[b->match].ent[1]].costume,(chara[1]<=160?chara[1]:0)+0x2F9)); File_LoadSync(__r2l14, __r2l13, 0x20800); });
    Sprite_Unpack(b->imageFile[0], b->imageRes[0], 0);
    Sprite_Unpack(b->imageFile[1], b->imageRes[1], 0);
    res = b->imageRes[0];
    Res_RelocateOffsets(&res, res, res);
    b->texVs[6] = ((res)->tex + (0) * 0x40);
    res = b->imageRes[1];
    Res_RelocateOffsets(&res, res, res);
    b->texVs[5] = ((res)->tex + (0) * 0x40);
}


s32 Bracket_PickStage(s32 yamcha) {
    s32 list[36];
    s32 count = 0;
    u32 i;

    if (yamcha) {
        s32 tbl[8] = {2, 3, 7, 8, 13, 16, 18, 34};

        for (i = 0; i < 8; i++) {
            if (((&((LSave * __ptr32 __uptr )gSaveData)->body)->stageBits >> tbl[i]) & 1) {
                list[count] = tbl[i];
                count++;
            }
        }
        return list[Rand_Range(count)];
    } else {
        s32 tbl[23] = {0, 1, 5, 9, 10, 11, 12, 14, 15, 17, 19, 20, 21, 22, 23, 24, 25, 26, 29, 30, 31, 32, 33};

        for (i = 0; i < 23; i++) {
            if (((&((LSave * __ptr32 __uptr )gSaveData)->body)->stageBits >> tbl[i]) & 1) {
                list[count] = tbl[i];
                count++;
            }
        }
        return list[Rand_Range(count)];
    }
}






void Bracket_SetupBattle(LBracket *b) {
    s32 chara[2];
    s32 costume[2];
    LItemSet item[2];
    f32 health[2];
    s32 stage = 0;
    s32 bgm = 0;
    s32 announcer = 0;
    s32 screenMode;
    s32 i;

    Battle_ClearWork();

    if(Grand_Count()){
        int arena=PortStages_GrandTournamentIsland();
        ({ __auto_type __r2l15 = (arena>=0?arena:Bracket_PickStage(0)); __auto_type __r2l16 = (Rand_Range(9)+8); BattleSetup_SetRule(0, 4, __r2l16, 0, 5, __r2l15, 1); });
        for(int side=0;side<2;side++){
            struct TTFighter fighter;
            Grand_Fighter(side,&fighter);
            ({ __auto_type __r2l17 = (side); __auto_type __r2l18 = (Grand_Human(side)?0:2); __auto_type __r2l19 = (side); BattleSetup_SetSide(__r2l19, __r2l18, __r2l17, 1, 1, 1, 0, 0); });
            BattleSetup_SetMember(side,0,fighter.character,fighter.costume,0,
                b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level*5 +b->round].cpuLevel,0xc80000p-17f,fighter.items);
        }
        BattleSetup_Finish();return;
    }

    if (b->entrant[b->match_[b->match].ent[0]].flags & 1) {
        if (b->entrant[b->match_[b->match].ent[1]].flags & 1) {
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 0, 1, 1, 1, 1, 0, 0);
            b->flags |= 0x8000;
            chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
            chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
            costume[0] = b->entrant[b->match_[b->match].ent[0]].costume;
            costume[1] = b->entrant[b->match_[b->match].ent[1]].costume;
            item[0] = b->entrant[b->match_[b->match].ent[0]].item;
            item[1] = b->entrant[b->match_[b->match].ent[1]].item;
            screenMode = 1;
            if (((LTourProgress * __ptr32 __uptr )gProgress)->tour == 2) {
                health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[0]].health + 0xa00000p-19f : 0xc80000p-17f;
                health[1] = b->round != 0 ? b->entrant[b->match_[b->match].ent[1]].health + 0xa00000p-19f : 0xc80000p-17f;
                if (health[0] > 0xc80000p-17f) {
                    health[0] = 0xc80000p-17f;
                }
                if (health[1] > 0xc80000p-17f) {
                    health[1] = 0xc80000p-17f;
                }
            } else {
                health[0] = 0xc80000p-17f;
                health[1] = 0xc80000p-17f;
            }
        } else {
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
            b->flags |= 0x10000;
            screenMode = 0;
            chara[0] = b->entrant[b->match_[b->match].ent[0]].chara;
            chara[1] = b->entrant[b->match_[b->match].ent[1]].chara;
            costume[0] = b->entrant[b->match_[b->match].ent[0]].costume;
            costume[1] = b->entrant[b->match_[b->match].ent[1]].costume;
            item[0] = b->entrant[b->match_[b->match].ent[0]].item;
            item[1] = b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level * 5 + b->round].item;
            for (i = 0; i < 8; i++) {
                item[1].id[i]++;
            }
            if (((LTourProgress * __ptr32 __uptr )gProgress)->tour == 2) {
                health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[0]].health + 0xa00000p-19f : 0xc80000p-17f;
                health[1] = 0xc80000p-17f;
                if (health[0] > 0xc80000p-17f) {
                    health[0] = 0xc80000p-17f;
                }
            } else {
                health[0] = 0xc80000p-17f;
                health[1] = 0xc80000p-17f;
            }
        }
    } else {
        BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
        BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
        b->flags |= 0x20000;
        screenMode = 0;
        chara[0] = b->entrant[b->match_[b->match].ent[1]].chara;
        chara[1] = b->entrant[b->match_[b->match].ent[0]].chara;
        costume[0] = b->entrant[b->match_[b->match].ent[1]].costume;
        costume[1] = b->entrant[b->match_[b->match].ent[0]].costume;
        item[0] = b->entrant[b->match_[b->match].ent[1]].item;
        item[1] = b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level * 5 + b->round].item;
        for (i = 0; i < 8; i++) {
            item[1].id[i]++;
        }
        if (((LTourProgress * __ptr32 __uptr )gProgress)->tour == 2) {
            health[0] = b->round != 0 ? b->entrant[b->match_[b->match].ent[1]].health + 0xa00000p-19f : 0xc80000p-17f;
            health[1] = 0xc80000p-17f;
            if (health[0] > 0xc80000p-17f) {
                health[0] = 0xc80000p-17f;
            }
        } else {
            health[0] = 0xc80000p-17f;
            health[1] = 0xc80000p-17f;
        }
    }
    switch (((LTourProgress * __ptr32 __uptr )gProgress)->tour) {
    case 0:
        stage = b->round == 4 ? 0x1B : 4;

        if(Port_TagTourActive()){
            extern int Port_WorldStage(int);
            stage=Port_WorldStage(b->round==4);
            extern void Port_Dbg3(const char*,int,int,int,int);
            Port_Dbg3("World Tournament battle stage/round",stage,b->round,0,0);
        }

        announcer = 4;
        bgm = 0x12;
        break;
    case 1:
        announcer = 5;
        stage = Bracket_PickStage(0);
        bgm = Rand_Range(9) + 8;
        break;
    case 2:
        stage = b->round == 4 ? 6 : 0x1C;
        announcer = 6;
        bgm = Rand_Range(9) + 8;
        break;
    case 3:
        announcer = 2;
        stage = Bracket_PickStage(0);
        bgm = Rand_Range(9) + 8;
        break;
    case 4:
        announcer = 3;
        stage = Bracket_PickStage(1);
        bgm = Rand_Range(9) + 8;
        break;
    }

    if(Port_TagTourActive()){
        struct TTTeam a,c;int humans=0,m;
        if(Port_TagTourTeam(b->entrant[b->match_[b->match].ent[0]].unk2-0x5400,&a)&&Port_TagTourTeam(b->entrant[b->match_[b->match].ent[1]].unk2-0x5400,&c))
            for(m=0;m<5;m++)humans+=(a.owner[m]>=0)+(c.owner[m]>=0);
        screenMode=humans>=2?1:0;
    }


    if(Port_TagTourActive()&&((LTourProgress * __ptr32 __uptr )gProgress)->tour==3){int other=PortStages_Find("Other World Tournament");if(other>=0)stage=other;}


    if (((LTourProgress * __ptr32 __uptr )gProgress)->tour == 1) {
        int island = PortStages_GrandTournamentIsland();
        if (island >= 0)
            stage = island;
    }


    if(Port_TagTourActive() && ((LTourProgress * __ptr32 __uptr )gProgress)->tour==4)stage=19;

    BattleSetup_SetRule(screenMode, 4, bgm, 0, announcer, stage, 1);
    for (i = 0; i < 2; i++) {
        BattleSetup_SetMember(i, 0, chara[i], costume[i], 0,
                              b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level * 5 + b->round].cpuLevel, health[i], item[i].id);
    }

    if(Port_TagTourActive()){
        int left=b->entrant[b->match_[b->match].ent[0]].unk2-0x5400;
        int right=b->entrant[b->match_[b->match].ent[1]].unk2-0x5400;
        int swap=!(b->entrant[b->match_[b->match].ent[0]].flags&1);
        if(Port_TagTourMatch(left,right,swap)){
            extern void Port_Dbg3(const char*,int,int,int,int);
            Port_Dbg3("tournament left/right/swap/views",left,right,swap,Port_TagTourViews());
            Port_Dbg3("tournament socket owners zero-based",Port_TagTourPadRoute(0),Port_TagTourPadRoute(1),Port_TagTourPadRoute(2),Port_TagTourPadRoute(3));
            int side;for(side=0;side<2;side++){struct TTTeam team;int m,id=side==(swap?1:0)?left:right;
                Port_TagTourTeam(id,&team);
                BattleSetup_SetSide(side,team.owner[0]>=0?0:2,side,team.count,1,1,0,0);
                /* Restore the native round loadout for CPU entrants only.
                   Keep player teams and explicitly equipped slots intact. */
                for(m=0;m<team.count;m++){
                    int k;
                    if(!team.human){
                        for(k=0;k<8;k++){
                            if(!team.fighter[m].items[k])
                                team.fighter[m].items[k]=b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level*5 +b->round].item.id[k]+1;
                        }
                    }
                    BattleSetup_SetMember(side,m,team.fighter[m].character,team.fighter[m].costume,0,
                    b->cpu[((LTourProgress * __ptr32 __uptr )gProgress)->level*5 +b->round].cpuLevel,m==0?health[side]:0xc80000p-17f,(void* __ptr32 __uptr )team.fighter[m].items);
                }
            }
        }
    }

    BattleSetup_Finish();
}





void Bracket_GivePrizes(LBracket *b, s32 second) {
    s32 value;
    s32 i;

    memset(b->reward, 0, sizeof(b->reward));
    b->rewardCount = 0;
    for (i = 0; i < 7; i++) {
        value = b->prize[((LTourProgress * __ptr32 __uptr )gProgress)->tour].prize[i][((LTourProgress * __ptr32 __uptr )gProgress)->level];

        if (value < 0) {
            continue;
        }
        if (second == 0) {
            switch (i) {
            case 0:
                b->reward[b->rewardCount].kind = 6;
                b->reward[b->rewardCount].value = value;
                b->rewardCount++;
                Save_AddMoney(value);
                break;
            case 2:
                if (!((&((LSave * __ptr32 __uptr )gSaveData)->body)->item[value] & 1)) {
                    b->reward[b->rewardCount].kind = 2;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    Save_AddItem(value);
                }
                break;
            case 3:
            case 4:
                if (!(s32)(((&((LSave * __ptr32 __uptr )gSaveData)->body)->charaBits[value / 64] >> (value % 64)) & 1)) {
                    b->reward[b->rewardCount].kind = 0;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    (&((LSave * __ptr32 __uptr )gSaveData)->body)->charaBits[value / 64] |= 1LL << (value % 64);
                }
                break;
            case 5:
                if (!(s32)(((&((LSave * __ptr32 __uptr )gSaveData)->body)->stageBits >> value) & 1)) {
                    b->reward[b->rewardCount].kind = 1;
                    b->reward[b->rewardCount].value = value;
                    b->rewardCount++;
                    (&((LSave * __ptr32 __uptr )gSaveData)->body)->stageBits |= 1LL << value;
                }
                break;
            case 1:
            case 6:
                break;
            }
        } else if (i == 1) {
            b->reward[b->rewardCount].kind = 6;
            b->reward[b->rewardCount].value = value;
            b->rewardCount++;
            Save_AddMoney(value);
        }
    }
    value = Bracket_DrawDragonBall(((LTourProgress * __ptr32 __uptr )gProgress)->tour, ((LTourProgress * __ptr32 __uptr )gProgress)->level, second);
    if (value >= 0) {
        b->reward[b->rewardCount].kind = 9;
        b->reward[b->rewardCount].value = value;
        b->rewardCount++;
        (&((LSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags |= 1 << value;
    }
}





s32 Bracket_DrawDragonBall(s32 tour, s32 level, s32 second) {
    s32 list[8];
    s32 count = 0;
    s32 chance[5][2][3] = {
        {{20, 30, 40}, {5, 10, 15}}, {{20, 30, 40}, {5, 10, 15}}, {{20, 30, 40}, {5, 10, 15}},
        {{20, 30, 40}, {5, 10, 15}}, {{40, 50, 60}, {15, 20, 25}},
    };
    s32 i;

    if (((&((LSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags & 0x7F) == 0x7F) {
        return -1;
    }
    if ((s32)Rand_Range(100) >= chance[tour][second][level]) {
        return -1;
    }
    for (i = 0; i < 7; i++) {
        if (!((&((LSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags & (s32)(1U << i))) {
            list[count] = i;
            count++;
        }
    }
    return list[Rand_Range(count)];
}
