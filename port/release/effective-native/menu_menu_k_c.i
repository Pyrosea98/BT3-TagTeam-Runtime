# 1 "/tmp/bt3/src/menu/menu_k_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_k_c.c" 2
# 1 "port/include/grand_host_voice.h" 1


static inline int Grand_HostLine(int line){


    static const int hostBeforeFight[]={
        0x93,0x94,0x92,0x93,0x95,0x97,0x98,0x99,0x9B,0x9A,0x9C,0x9D,
        0x94,0x97,0x93,0x94,0x96,0x97,0x99
    };
    return line>=0x7E && line<=0x90?hostBeforeFight[line-0x7E]:line;
}
# 2 "/tmp/bt3/src/menu/menu_k_c.c" 2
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
# 3 "/tmp/bt3/src/menu/menu_k_c.c" 2
# 1 "port/include/tournament_series.h" 1


enum SeriesSpeaker { SERIES_ARENA, SERIES_HOST, SERIES_PUAR };



int Port_SeriesKind(void);
void Port_SeriesCue(int line,int role);
void Port_SeriesSay(int line,int role);
# 4 "/tmp/bt3/src/menu/menu_k_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/tmp/bt3/src/menu/menu_k_c.c" 2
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
# 6 "/tmp/bt3/src/menu/menu_k_c.c" 2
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
# 7 "/tmp/bt3/src/menu/menu_k_c.c" 2








extern int Port_TagTourActive(void);
extern int Port_TagTourConfig(int);
extern void Port_Dbg3(const char*,int,int,int,int);
extern int Port_WorldSceneEnabled(void);
extern int Port_WorldAncient(void);
extern void Voice_Play(s32,s32,s32,s32);
static int sWorldSpeaker;
static int sWorldSaidRound=-1;
static int sWorldQuiet;
extern void Port_WorldSpeaker(int);
void Port_WorldSceneReset(void) {
    sWorldSpeaker=0;
    sWorldSaidRound=-1;
    sWorldQuiet=0;
    Port_WorldSpeaker(0);
    Port_SeriesCue(-1,SERIES_ARENA);
}
void Port_WorldAnnounce(int line) {
    Voice_Play(0,0x85D3 +line,0x80,0);
    sWorldSpeaker=line+1;
    sWorldQuiet=0;
    Port_WorldSpeaker(sWorldSpeaker);
}
extern void Port_BigTournamentCue(int,const char *);
extern int PortA11y_Utf8(char *,int,const u16 *);
void Port_BigTournamentVoice(int line,const void *subtitles) {
    const int nativeLine=line;
    line=Grand_HostLine(line);
    char text[512]={0};
    if(subtitles && line>=0){
        const u32 * __ptr32 __uptr offsets=subtitles;
        const u16 * __ptr32 __uptr native=(const u16 * __ptr32 __uptr )((const u8 * __ptr32 __uptr )subtitles+(offsets[line+1]&~3u));
        PortA11y_Utf8(text,sizeof(text),native);
    }
    Voice_Play(0, 0x85D3 + line, 0x80, 0);
    Port_BigTournamentCue(nativeLine,text);
}
void Port_SeriesSay(int line,int role){
    Voice_Play(0,0x85D3 +line,0x80,0);
    Port_SeriesCue(line,role);
}
static void Bracket_Say(Bracket *b) {
    if (Port_TagTourActive()) Port_Dbg3("tournament announcer round/match/sequence/line",b->round,b->match,b->seq,b->voiceLine);
    const int kind=Port_SeriesKind();
    if(kind){
        int role=kind==3?SERIES_ARENA:SERIES_HOST;
        if(kind==4){
            Bracket_SetTalker(b,b->voiceLine);

            int line=b->voiceLine;
            role=(line==0xca || line==0xcc || line==0xd1 || line==0xd7)?SERIES_HOST:SERIES_PUAR;
        }
        Port_SeriesSay(b->voiceLine,role);
    } else if (Port_WorldSceneEnabled()) {
        Port_WorldAnnounce(b->voiceLine);
    } else if (Port_TagTourActive() && Port_TagTourConfig(2) == 1) {
        Port_BigTournamentVoice(b->voiceLine,b->msgText);
    } else {
        Voice_PlayWithSubtitle(b->subtitles, 0x85D3,b->voiceLine);
    }
}
int Port_WorldSceneDialogue(void *bracket) {
    Bracket * __ptr32 __uptr b=bracket;
    if(Port_SeriesKind()==3){
        int state=Voice_GetStat(0);
        if((state==0 || state==5) && (b->flags&4) && b->round!=sWorldSaidRound){
            if(++sWorldQuiet>=40){
                int file=b->round%2?38875:38874;
                Voice_Play(0,file+0xD48,0x80,0);
                Port_SeriesCue(file,SERIES_HOST);
                sWorldSaidRound=b->round;
            }
        } else sWorldQuiet=0;
        return 0;
    }
    if (!Port_WorldSceneEnabled()) return 0;
    int voiceStat=Voice_GetStat(0);
    if (voiceStat==0||voiceStat==5) {
        sWorldSpeaker=0;
        if ((b->flags&4)&&b->round!=sWorldSaidRound) {
            if (++sWorldQuiet==30) {
                int line=Port_WorldAncient()?(b->round==0?39378:39414):38605;
                Voice_Play(0,line+0xD48,0x80,0);
                sWorldSaidRound=b->round;
                sWorldSpeaker=Port_WorldAncient()?(b->round==0?-1:-2):-3;
            }
        } else sWorldQuiet=0;
    } else sWorldQuiet=0;
    Port_WorldSpeaker(sWorldSpeaker);
    return sWorldSpeaker==0x25 || sWorldSpeaker==0x34;
}
# 122 "/tmp/bt3/src/menu/menu_k_c.c"
void Bracket_SetTalker(Bracket *b, s32 line) {
    switch (line) {

    case 0x4D:
    case 0x4E:
    case 0x4F:
    case 0x50:
    case 0x51:
    case 0x52:
    case 0x53:
    case 0x54:
    case 0x56:
    case 0x57:
    case 0x58:
    case 0x59:
    case 0x5A:
    case 0x5B:
    case 0x5C:
    case 0x5F:
    case 0x60:
    case 0x61:
    case 0x62:
    case 0x63:
    case 0x64:
    case 0x65:
    case 0x66:
    case 0x67:
    case 0x68:
    case 0x69:
    case 0x6A:
    case 0x6B:
    case 0x6C:
    case 0x6D:
    case 0x6E:
    case 0x6F:
    case 0x70:
    case 0x71:
    case 0x72:
    case 0x73:
    case 0x74:
    case 0x75:
    case 0x76:
    case 0x77:
    case 0x78:
    case 0x79:
        b->pose = 0;
        b->texGuide[0] = ((b->guideTex[0])->tex + (0) * 0x40);
        b->texGuide[2] = ((b->guideTex[0])->tex + (1) * 0x40);
        b->texGuide[1] = ((b->guideTex[0])->tex + (3) * 0x40);
        b->texGuide[3] = 0;
        b->texGuide[5] = 0;
        b->texGuide[4] = 0;
        break;
    case 0x55:
    case 0x5D:
    case 0x5E:
        b->pose = 1;
        b->texGuide[0] = 0;
        b->texGuide[2] = 0;
        b->texGuide[1] = 0;
        b->texGuide[3] = ((b->guideTex[1])->tex + (0) * 0x40);
        b->texGuide[5] = ((b->guideTex[1])->tex + (1) * 0x40);
        b->texGuide[4] = ((b->guideTex[1])->tex + (3) * 0x40);
        break;

    case 0x7D:
    case 0x91:
    case 0x92:
    case 0x93:
    case 0x94:
    case 0x95:
    case 0x96:
    case 0x97:
    case 0x98:
    case 0x9B:
    case 0x9D:
    case 0x9E:
        b->pose = 0;
        b->texGuide[0] = ((b->guideTex[0])->tex + (0) * 0x40);
        b->texGuide[2] = ((b->guideTex[0])->tex + (1) * 0x40);
        b->texGuide[1] = ((b->guideTex[0])->tex + (3) * 0x40);
        b->texGuide[3] = 0;
        b->texGuide[5] = 0;
        b->texGuide[4] = 0;
        break;
    case 0x99:
    case 0x9A:
    case 0x9C:
        b->pose = 1;
        b->texGuide[0] = 0;
        b->texGuide[2] = 0;
        b->texGuide[1] = 0;
        b->texGuide[3] = ((b->guideTex[1])->tex + (0) * 0x40);
        b->texGuide[5] = ((b->guideTex[1])->tex + (1) * 0x40);
        b->texGuide[4] = ((b->guideTex[1])->tex + (3) * 0x40);
        break;

    case 0xD1:
    case 0xD7:
        b->talker = 0;
        break;
    case 0xCD:
    case 0xCE:
    case 0xCF:
    case 0xD2:
    case 0xD3:
    case 0xD5:
    case 0xD6:
    case 0xD8:
    case 0xD9:
    case 0xDA:
    case 0xDB:
    case 0xDC:
    case 0xDD:
    case 0xDE:
    case 0xDF:
    case 0xE0:
    case 0xE1:
    case 0xE2:
    case 0xE3:
    case 0xE4:
    case 0xE5:
    case 0xE6:
        b->pose = 0;
        b->talker = 1;
        b->texGuide[0] = ((b->guideTex[0])->tex + (0) * 0x40);
        b->texGuide[2] = ((b->guideTex[0])->tex + (1) * 0x40);
        b->texGuide[1] = ((b->guideTex[0])->tex + (3) * 0x40);
        b->texGuide[3] = 0;
        b->texGuide[5] = 0;
        b->texGuide[4] = 0;
        break;
    case 0xD0:
    case 0xD4:
    case 0xF5:
        b->talker = 1;
        b->pose = 1;
        b->texGuide[0] = 0;
        b->texGuide[2] = 0;
        b->texGuide[1] = 0;
        b->texGuide[3] = ((b->guideTex[1])->tex + (0) * 0x40);
        b->texGuide[5] = ((b->guideTex[1])->tex + (1) * 0x40);
        b->texGuide[4] = ((b->guideTex[1])->tex + (3) * 0x40);
        break;
    }
}


static int Bracket_CompanionTurn(Bracket *b){
    int series=Port_SeriesKind(),file;
    if(sWorldSaidRound==b->round)return 0;
    if(series==3){
        file=b->round%2?38875:38874;
        Voice_Play(0,file+0xD48,0x80,0);Port_SeriesCue(file,1);
    }else if(Port_WorldSceneEnabled()){
        int old=Port_WorldAncient();
        file=old?(b->round==0?39378:39414):38605;
        Voice_Play(0,file+0xD48,0x80,0);
        sWorldSpeaker=old?(b->round==0?-1:-2):-3;Port_WorldSpeaker(sWorldSpeaker);
    }else return 0;
    sWorldSaidRound=b->round;sWorldQuiet=0;
    return 1;
}

void Bracket_UpdateSeq(Bracket *b) {
    if (b->seq == 0) {
        return;
    }
    switch (b->seq) {

    case 1:
        b->flags |= 8;
        if (gProgress->flags & 0x20) {
            b->seq = 9;
            break;
        }
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = b->round * 2 + 0x32;
            break;
        case 1:
            b->voiceLine = b->round * 2 + 0x7E;
            break;
        case 2:
            b->voiceLine = b->round * 2 + 0x5F;
            break;
        case 3:
            b->voiceLine = b->round * 2 + 0xAF;
            break;
        case 4:
            b->voiceLine = b->round * 2 + 0xDB;
            break;
        }
        Bracket_Say(b);
        b->seq++;
        Bracket_SetTalker(b, b->voiceLine);
        if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 3:
        b->voiceLine++;
        Bracket_Say(b);
        Bracket_SetTalker(b, b->voiceLine);
        b->seq++;
        if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 4:
        if (Voice_GetStat(0) == 5) {
            if (b->round == 4) {
                b->seq++;
            } else {
                b->seq += 5;
            }
        } else if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 5:
        b->voiceLine++;
        Bracket_Say(b);
        Bracket_SetTalker(b, b->voiceLine);
        b->seq++;
        if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 6:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 7:
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = 0x3D;
            break;
        case 1:
            b->voiceLine = 0x89;
            break;
        case 2:
            b->voiceLine = 0x6A;
            break;
        case 3:
            b->voiceLine = 0xBA;
            break;
        case 4:
            b->voiceLine = 0xE6;
            break;
        }
        Bracket_Say(b);
        Bracket_SetTalker(b, b->voiceLine);
        b->seq++;
        if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 8:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 9:

        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = Rand_Range(14) + 0x3E;
            break;
        case 1:
            b->voiceLine = Rand_Range(7) + 0x8A;
            break;
        case 2:
            b->voiceLine = Rand_Range(14) + 0x6B;
            break;
        case 3:
            b->voiceLine = Rand_Range(14) + 0xBB;
            break;
        case 4:
            b->voiceLine = Rand_Range(14) + 0xE7;
            break;
        }
        Bracket_Say(b);
        Bracket_SetTalker(b, b->voiceLine);
        b->seq++;
        break;
    case 0xA:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if ((gPad[0].gamePressed & 0x200) && ((b)->flags & 0x200)) { (b)->seq = 0xB; Snd_PlaySe(1, 1); };
        break;
    case 0x1B0:
        if(Voice_GetStat(0)==5 || Voice_GetStat(0)==0 || (gPad[0].gamePressed&0x200)){
            Voice_StopWithLip();sWorldSpeaker=0;Port_WorldSpeaker(0);b->seq=0xB;
        }
        break;
    case 0xB:
        if(!(gPad[0].gamePressed&0x200) && Bracket_CompanionTurn(b)){b->seq=0x1B0;break;}
        /* leave for the battle */

        b->timer = 0xC;
        b->voiceLine = -1;
        b->flags &= ~8;
        b->flags |= 2;
        b->seq = 0;
        gProgress->flags |= 0x20;
        break;

    case 0x33:
        b->seq++;
    case 0x34:
        if (b->flash[5].flags & 2) {
            b->seq++;
        }
        break;
    case 0x35:
        b->flags &= ~8;
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = 0x24;
            b->seq = 0x38;
            break;
        case 1:
            b->voiceLine = 0x7D;
            b->seq = 0x38;
            break;
        case 2:
            b->voiceLine = 0x50;
            b->seq++;
            break;
        case 3:
            b->voiceLine = 0xA1;
            b->seq = 0x38;
            break;
        case 4:
            b->voiceLine = 0xCD;
            b->seq = 0x38;
            break;
        }
        Bracket_Say(b);
        Bracket_SetTalker(b, b->voiceLine);
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x39;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x36:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        }
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x39;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x37:
        b->voiceLine++;
        Bracket_Say(b);
        b->seq++;
        Bracket_SetTalker(b, b->voiceLine);
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x39;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x38:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        }
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x39;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x39:
        Flash_GotoLabel(&b->flash[5], "fl_direct_out", 1);
        Flash_Play(&b->flash[0], 1);
        b->seq = 0x65;
        break;

    case 0x65:
        b->flags &= ~8;
        b->flags |= 0x100;
        if (b->round == 0) {
            switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
            case 0:



                b->voiceLine = Port_TagTourActive()?0x33:0x25;



                break;
            case 1:
                b->voiceLine = 0x91;
                break;
            case 2:
                b->voiceLine = 0x52;
                break;
            case 3:
                b->voiceLine = 0xA2;
                break;
            case 4:
                b->voiceLine = 0xCE;
                break;
            }
            Bracket_Say(b);
            Bracket_SetTalker(b, b->voiceLine);
        } else {
            switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
            case 0:
                b->voiceLine = b->round * 3 + 0x23;
                break;
            case 1:
                b->voiceLine = b->round * 3 + 0x8F;
                break;
            case 2:
                b->voiceLine = b->round * 3 + 0x50;
                break;
            case 3:
                b->voiceLine = b->round * 3 + 0xA0;
                break;
            case 4:
                b->voiceLine = b->round * 3 + 0xCC;
                break;
            }
            Bracket_Say(b);
            Bracket_SetTalker(b, b->voiceLine);
        }
        b->seq++;
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x67;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x66:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x67:
        if (b->round != 0) {

            b->voiceLine = b->voiceLine + (Port_Rand() & 1) + 1;
            Bracket_Say(b);
            b->seq++;
            Bracket_SetTalker(b, b->voiceLine);
        } else {
            b->seq = 0x69;
        }
        break;
    case 0x68:
        if (Voice_GetStat(0) == 5) {
            b->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x69:
        b->seq = 0;
        b->flags &= ~0x100;
        Voice_StopWithLip();
        b->voiceLine = -1;
        break;

    case 0x97:
        b->seq++;
        b->flags |= 8;
        break;
    case 0x98:
        if (gPad[0].gamePressed & 0x200) {
            b->seq = 0x99;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x99:

        if(Grand_Count()){
            int outcome=Grand_Advance();
            b->voiceLine=-1;
            if(outcome!=0){
                b->flags|=0x80;
                b->seq=outcome<0?0xC9:(((TourProgress2 * __ptr32 __uptr )gProgress)->entry==0 || (Port_TagTourActive() && Port_TagTourConfig(0)>0))?0xFB:0x12D;
            }else {
                b->round=Grand_Round();
                b->seq=0x65;
            }
            break;
        }

        b->voiceLine = -1;
        b->flags &= ~8;
        if (b->flags & 0x10) {
            b->flags ^= 0x10;
        }
        b->seq = 0;
        Flash_GotoLabel(&b->flash[4], "fl_out", 1);
        Flash_Play(&b->flash[0], 1);
        Flash_Play(&b->flash[3], 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_in", 1);
        MsgWin_Open();
        break;

    case 0xFB: {
        s32 frames;

        Flash_GotoLabel(&b->flash[5], "fl_yusyo_in", 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_out", 1);
        MsgWin_Close();
        b->flags |= 0x400;
        frames = 30;
        b->scrollSpeed = (0x200 - (s32)b->scroll) / frames;
        b->seq++;
        break;
    }
    case 0xFC:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0xFD:
        b->flags &= ~8;
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = 0x4C;
            break;
        case 1:
            b->voiceLine = 0x9E;
            break;
        case 2:
            b->voiceLine = 0x79;
            break;
        case 3:
            b->voiceLine = 0xC9;
            break;
        case 4:
            b->voiceLine = 0xF5;
            break;
        }
        Bracket_Say(b);
        b->seq++;
        Bracket_SetTalker(b, b->voiceLine);
        b->flags |= 0x40000;
        Flash_GotoLabel(&b->flash[3], "fl_guide_in", 1);
        MsgWin_Open();
        break;
    case 0xFE:
        if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0xFF:
        Flash_GotoLabel(&b->flash[3], "fl_guide_out", 1);
        MsgWin_Close();
        Flash_GotoLabel(&b->flash[5], "fl_yusyo_out", 1);
        Bracket_GivePrizes(b, 0);
        b->rewardIdx = 0;
        b->seq++;
        break;
    case 0x100:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0x101:
        GetWin_Setup(b->reward[b->rewardIdx].kind, b->reward[b->rewardIdx].value);
        if (b->rewardIdx != 0) {
            GetWin_Next();
        } else {
            GetWin_Open();
        }
        b->rewardIdx++;
        b->seq++;
        break;
    case 0x102:
        if (GetWin_IsAnimating()) {
            b->seq++;
        }
        break;
    case 0x103:
        if (gPad[0].gamePressed & 0x200) {
            if (b->rewardIdx == b->rewardCount) {
                b->seq++;
            } else {
                b->seq = 0x101;
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x104:
        b->seq++;
        GetWin_Close();
        break;
    case 0x105:
        if (GetWin_IsAnimating()) {
            b->seq++;
        }
        break;
    case 0x106:
        b->seq = 0;
        McFlow_Start(0);
        break;

    case 0x12D: {
        s32 frames;

        Flash_GotoLabel(&b->flash[5], "fl_yusyo_in", 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_out", 1);
        MsgWin_Close();
        b->flags |= 0x400;
        frames = 30;
        b->scrollSpeed = (0x200 - (s32)b->scroll) / frames;
        b->seq++;
        break;
    }
    case 0x12E:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0x12F:
        b->flags &= ~8;
        switch (((TourProgress2 * __ptr32 __uptr )gProgress)->tour) {
        case 0:
            b->voiceLine = 0x4C;
            break;
        case 1:
            b->voiceLine = 0x9E;
            break;
        case 2:
            b->voiceLine = 0x79;
            break;
        case 3:
            b->voiceLine = 0xC9;
            break;
        case 4:
            b->voiceLine = 0xF5;
            break;
        }
        Bracket_Say(b);
        b->seq++;
        Bracket_SetTalker(b, b->voiceLine);
        b->flags |= 0x40000;
        Flash_GotoLabel(&b->flash[3], "fl_guide_in", 1);
        MsgWin_Open();
        break;
    case 0x130:
        if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x131:
        b->seq = 0;
        b->flags |= 1;
        b->flags |= 2;
        b->timer = 0xF;
        b->result = 0;
        break;

    case 0x15F: {
        s32 frames;

        Flash_GotoLabel(&b->flash[5], "fl_haiboku_in", 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_out", 1);
        MsgWin_Close();
        b->flags |= 0x400;
        frames = 30;
        b->scrollSpeed = (0x200 - (s32)b->scroll) / frames;
        b->seq++;
        break;
    }
    case 0x160:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0x161:
        if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x162:
        Flash_GotoLabel(&b->flash[5], "fl_jyunyusyo_in", 1);
        Bracket_GivePrizes(b, 1);
        b->rewardIdx = 0;
        b->seq++;
        break;
    case 0x163:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0x164:
        GetWin_Setup(b->reward[b->rewardIdx].kind, b->reward[b->rewardIdx].value);
        if (b->rewardIdx != 0) {
            GetWin_Next();
        } else {
            GetWin_Open();
        }
        b->rewardIdx++;
        b->seq++;
        break;
    case 0x165:
        if (GetWin_IsAnimating()) {
            b->seq++;
        }
        break;
    case 0x166:
        if (gPad[0].gamePressed & 0x200) {
            if (b->rewardIdx == b->rewardCount) {
                b->seq++;
            } else {
                b->seq = 0x164;
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x167:
        b->seq++;
        GetWin_Close();
        break;
    case 0x168:
        if (GetWin_IsAnimating()) {
            b->seq++;
        }
        break;
    case 0x169:
        b->seq = 0;
        McFlow_Start(0);
        break;

    case 0xC9: {
        s32 frames;

        Flash_GotoLabel(&b->flash[5], "fl_haiboku_in", 1);
        Flash_GotoLabel(&b->flash[3], "fl_guide_out", 1);
        MsgWin_Close();
        b->flags |= 0x400;
        frames = 30;
        b->scrollSpeed = (0x200 - (s32)b->scroll) / frames;
        b->seq++;
        break;
    }
    case 0xCA:
        if (b->flash[5].flags & 8) {
            b->seq++;
        }
        break;
    case 0xCB:
        if (gPad[0].gamePressed & 0x200) {
            b->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0xCC:
        b->seq = 0;
        b->flags |= 1;
        b->flags |= 2;
        b->timer = 0xF;
        b->result = 0;
        break;
    default:
        Voice_FadeOutStep(0);
        break;
    }
}
