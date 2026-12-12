# 1 "/tmp/bt3/src/menu/menu_s_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_s_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_s_c.c" 2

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
# 4 "/tmp/bt3/src/menu/menu_s_c.c" 2
# 1 "include/sys/color_fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/color_fade.h" 2
# 21 "include/sys/color_fade.h"
typedef struct ColorFade {
               s32 flags;
               u8 r;
               u8 g;
               u8 b;
               u8 a;
               s32 alpha;
               s32 step;
} ColorFade;

extern ColorFade gColorFade;

void ColorFade_Draw(void);
void ColorFade_Update(void);
void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
s32 ColorFade_IsInDone(void);
s32 ColorFade_IsOutDone(void);
s32 ColorFade_IsFadingIn(void);
s32 ColorFade_IsFadingOut(void);
# 5 "/tmp/bt3/src/menu/menu_s_c.c" 2

# 1 "include/menu/menu_s.h" 1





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
extern s32 Snd_PlaySe_menuA(u32 mask, s32 id);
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
# 7 "include/menu/menu_s.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 31 "include/menu/menu_s.h"
extern s32 Rand_Libc(void);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void IconWin_SetIcon(s32 icon);
extern void Voice_StopWithLip(void);
extern void Save_AddItem(s32 idx);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage,
                                s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *bits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  void *items);
extern void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                      f32 health, void *items);
# 62 "include/menu/menu_s.h"
typedef struct SProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x624];
                s32 cursor;
                s32 teamSize;
                s32 dpRule;
} SProgress;




typedef struct SSaveSurv {
               s32 defeated;
               s32 score;
               u8 rank;
               u8 hours;
               u8 minutes;
               u8 seconds;
} SSaveSurv;







typedef struct SSave {
                 u8 unk0[0x208];
                 s32 ubFlags;
                 u8 unk20C[0x530];
                 SSaveSurv surv[5];
                 u8 unk778[0x28B0];
                 s32 money;
} SSave;

extern SSave * __ptr32 __uptr gSaveData;






typedef struct SScoreLine {
               s32 value;
               s32 remain;
               s32 points;
} SScoreLine;

typedef struct SScore {
                s32 total;
                s32 count;
                s32 convert;
                s32 unkC;
                SScoreLine line[4];
                SScoreLine bonus[48];
                s32 shown[3];
                s32 lineCount;
                s32 bonusCount;
                u32 ticks;
                s16 hours;
                s16 minutes;
                s16 seconds;
                s16 unk29E[3];
                s32 rank;
} SScore;

extern s32 UbScore_Fill(s32 kind, SScore *score, s32 *pages);
extern void UbScore_CalcPoints(void *price, SScore *score);
extern s32 UbScore_CalcRank(s32 kind, SScore *score);
extern s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate);
extern s32 UbScore_CountLine(SScore *score, s32 isBonus, s32 index, s32 step);
extern s32 UbScore_ConvertStep(SScore *score, s32 step);
extern void UbScore_SetPage(SScore *score, s32 page);
extern void UbScore_PlateGoto(MFlash *flash, s32 kind, s32 on);
extern s32 UbScore_SaveBestB(s32 course, s32 total, SScore *score);
extern s32 UbScore_GetRewardItem(s32 idx);
# 155 "include/menu/menu_s.h"
typedef struct SurvCourse {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 opp[50];
} SurvCourse;


typedef struct SurvOpp {
               s32 chara;
               s32 costume;
               s32 cpuLevel;
               s32 item7;
               s32 item[7];
} SurvOpp;

typedef struct SurvSel {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                MTextBox box[4];
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[29];
                SurvCourse * __ptr32 __uptr courses;
                s32 * __ptr32 __uptr randomChara;
                SurvOpp * __ptr32 __uptr opps;
                s32 flags;
                s32 cur[2];
                s32 timer;
                s32 unk300[2];
                s32 level;
                s32 voiceReq;
                s32 voiceLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk31C;
                s32 blink;
                s32 talk;
                s32 idle;
} SurvSel;






extern SurvSel * __ptr32 __uptr gSurvSel;

void SurvSel_SetupBattle(void);
void SurvSel_Init(s32 section);
void SurvSel_Term(void);
void SurvSel_Draw(void);
void SurvSel_Update(void);
void SurvSel_UpdateVoice(void);
void SurvSel_Input(s32 *result);
void SurvSel_ClipGoto(s32 movie, s32 level, char *label);
s32 SurvSel_Run(s32 section);





typedef struct SurvResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                s32 unk8;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr itemText;
                MTextBox box[6];
                MTextBox itemBox;
                void * __ptr32 __uptr price;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[43];
                s32 flags;
                s32 unk4D0[12];
                s32 timer;
                s32 unk504[2];
                s32 state;
                s32 talk;
                s32 talkLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk520;
                s32 blink;
                s32 mouth;
                s32 pages;
                s32 page;
                s32 outcome;
                s32 newRecord;
                s32 gotItem;
                u8 pageDone;
                u8 unk541[3];
                SScore score;
                s32 counting;
                s32 step;
                s32 started;
} SurvResult;
# 272 "include/menu/menu_s.h"
extern SurvResult * __ptr32 __uptr gSurvResult;

void SurvResult_Init(s32 section);
void SurvResult_Term(void);
void SurvResult_Draw(void);
void SurvResult_Update(void);
void SurvResult_UpdateVoice(void);
void SurvResult_Input(s32 *result);
s32 SurvResult_Run(s32 section);
# 7 "/tmp/bt3/src/menu/menu_s_c.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_s_c.c" 2


SurvResult * __ptr32 __uptr gSurvResult = 0;
# 27 "/tmp/bt3/src/menu/menu_s_c.c"
void SurvResult_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gSurvResult = Heap_Alloc(sizeof(SurvResult), 0x20, 0, 2);
    memset(gSurvResult, 0, sizeof(SurvResult));
    gSurvResult->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gSurvResult->res = Sprite_Unpack(gSurvResult->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSurvResult->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSurvResult->tex[37] = ((res)->tex + (0) * 0x40);
    gSurvResult->tex[38] = ((res)->tex + (1) * 0x40);
    gSurvResult->tex[39] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSurvResult->tex[0] = ((res)->tex + (0) * 0x40);
    gSurvResult->tex[1] = ((res)->tex + (3) * 0x40);
    gSurvResult->tex[28] = ((res)->tex + (6) * 0x40);
    gSurvResult->tex[19] = ((res)->tex + (7) * 0x40);
    gSurvResult->tex[16] = ((res)->tex + (8) * 0x40);
    gSurvResult->tex[36] = ((res)->tex + (12) * 0x40);
    gSurvResult->tex[33] = ((res)->tex + (13) * 0x40);
    gSurvResult->tex[34] = ((res)->tex + (14) * 0x40);
    gSurvResult->tex[31] = ((res)->tex + (15) * 0x40);
    gSurvResult->tex[30] = ((res)->tex + (16) * 0x40);
    gSurvResult->tex[32] = ((res)->tex + (17) * 0x40);
    gSurvResult->tex[21] = ((res)->tex + (18) * 0x40);
    gSurvResult->tex[15] = ((res)->tex + (19) * 0x40);
    gSurvResult->tex[24] = ((res)->tex + (20) * 0x40);
    gSurvResult->tex[25] = ((res)->tex + (21) * 0x40);
    gSurvResult->tex[18] = ((res)->tex + (22) * 0x40);
    gSurvResult->tex[27] = ((res)->tex + (23) * 0x40);
    gSurvResult->tex[14] = ((res)->tex + (25) * 0x40);
    gSurvResult->tex[22] = ((res)->tex + (26) * 0x40);
    gSurvResult->tex[3] = ((res)->tex + (27) * 0x40);
    gSurvResult->tex[2] = ((res)->tex + (28) * 0x40);
    gSurvResult->tex[17] = ((res)->tex + (29) * 0x40);
    gSurvResult->tex[26] = ((res)->tex + (30) * 0x40);
    gSurvResult->tex[4] = ((res)->tex + (31) * 0x40);
    gSurvResult->tex[5] = ((res)->tex + (32) * 0x40);
    gSurvResult->tex[9] = ((res)->tex + (33) * 0x40);
    gSurvResult->tex[13] = ((res)->tex + (34) * 0x40);
    gSurvResult->tex[12] = ((res)->tex + (35) * 0x40);
    gSurvResult->tex[6] = ((res)->tex + (36) * 0x40);
    gSurvResult->tex[8] = ((res)->tex + (37) * 0x40);
    gSurvResult->tex[7] = ((res)->tex + (38) * 0x40);
    gSurvResult->tex[23] = ((res)->tex + (39) * 0x40);
    gSurvResult->tex[29] = ((res)->tex + (43) * 0x40);
    gSurvResult->tex[40] = ((res)->tex + (45) * 0x40);
    gSurvResult->tex[41] = ((res)->tex + (46) * 0x40);
    gSurvResult->tex[42] = ((res)->tex + (47) * 0x40);
    gSurvResult->tex[10] = 0;
    gSurvResult->tex[11] = 0;
    gSurvResult->tex[20] = 0;
    gSurvResult->tex[35] = 0;
    Flash_Create(&gSurvResult->flash[0], ((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[2] >> 2) << 2)), gSurvResult->tex);
    Flash_Play(&gSurvResult->flash[0], 1);
    gSurvResult->blink = Rand_Libc() % 32;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[9] >> 2) << 2)), res);
    IconWin_Open();
    IconWin_SetIcon(2);
    gSurvResult->text = ((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[12] >> 2) << 2));
    gSurvResult->subtitles = ((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[11] >> 2) << 2));
    gSurvResult->itemText = ((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[14] >> 2) << 2));
    for (i = 0; i < 6; i++) {
        TextBox_Init(&gSurvResult->box[i], gSurvResult->text, 0);
        if (i == 5) {
            TextBox_SetUnk50(&gSurvResult->box[5], 1);
        } else {
            TextBox_SetUnk50(&gSurvResult->box[i], 0);
        }
    }
    TextBox_Init(&gSurvResult->itemBox, gSurvResult->itemText, 0);
    TextBox_SetUnk50(&gSurvResult->itemBox, 0);
    TextBox_SetLineOffsets(&gSurvResult->itemBox, 0xC, 0, 0, 0, 0);
    gSurvResult->price = ((u8 * __ptr32 __uptr )(gSurvResult->res) + ((((u32 * __ptr32 __uptr )(gSurvResult->res))[13] >> 2) << 2));
    gSurvResult->voiceLine = -1;
    gSurvResult->page = 0;
    gSurvResult->timer = 15;
    gSurvResult->pageDone = 0;
    gSurvResult->counting = 0;
    gSurvResult->step = 0;
    gSurvResult->gotItem = 0;
    gSurvResult->outcome = UbScore_Fill(2, &gSurvResult->score, &gSurvResult->pages);
    UbScore_CalcPoints(gSurvResult->price, &gSurvResult->score);
    gSurvResult->newRecord =
        ({ __auto_type __r2l1 = (&gSurvResult->score); __auto_type __r2l2 = (UbScore_CalcRank(2, &gSurvResult->score)); __auto_type __r2l3 = (((SProgress * __ptr32 __uptr )gProgress)->cursor); UbScore_SaveBestB(__r2l3, __r2l2, __r2l1); });
    if (gSurvResult->score.line[3].value >= 10 && !(gSaveData->ubFlags & 8)) {
        gSaveData->ubFlags |= 8;
        gSurvResult->gotItem = 1;
        Save_AddItem(UbScore_GetRewardItem(3));
    }
    gSurvResult->voiceSkip = 0;
}


void SurvResult_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gSurvResult->flash[i]);
    }
    if (gSurvResult->res != 0) {
        Heap_Free(gSurvResult->res);
        gSurvResult->res = 0;
    }
    if (gSurvResult != 0) {
        Heap_Free(gSurvResult);
        gSurvResult = 0;
    }
}


void SurvResult_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;

    Sprite_DrawPicture(gSurvResult->bg, 0, 0, 0x80);
    flash = &gSurvResult->flash[0];
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gSurvResult->blink, 0);
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gSurvResult->mouth, 0);
    if (gSurvResult->outcome == 0) {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x141, &gSurvResult->box[3]);
    } else {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x142, &gSurvResult->box[3]);
    }
    uv.x0 = 0;
    uv.y0 = 0x40;
    uv.x1 = 0x200;
    uv.y1 = 0x80;
    Flash_FindLabel(flash, 0, "mc_win_text02", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, 0, "mc_win_text03", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x20;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_yajirusi_icon_up", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gSurvResult->page == 0) {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    }
    uv.x0 = 0x20;
    uv.y0 = 0x20;
    uv.x1 = 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_yajirusi_icon_down", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gSurvResult->score.bonusCount != 0 && gSurvResult->page < gSurvResult->pages) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    for (i = 0; i < gSurvResult->score.lineCount; i++) {
        sprintf(name, "mc_point_plate%02d", i + 1);
        Num_DrawChild(flash, name, "mc_percent_suji%02d", 0, 5, gSurvResult->score.line[i].value, 0x20, 0x20, 0, 0);
        Num_DrawChild(flash, name, "mc_pt_suji%02d", 0, 6, gSurvResult->score.line[i].points * 100, 0x20, 0x20, 0, 0);
    }
    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_bonus_plate%02d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (gSurvResult->page * 3 + i - 3 >= gSurvResult->score.bonusCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_bonus_karisize", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0,
                               gSurvResult->score.bonus[gSurvResult->score.shown[i]].value + 0x20,
                               &gSurvResult->box[i]);
            sprintf(name, "mc_bonus_plate%02d", i + 1);
            Num_DrawChild(flash, name, "mc_point_suji%02d", 0, 5,
                          gSurvResult->score.bonus[gSurvResult->score.shown[i]].points * 100, 0x20, 0x20, 0, 0);
        }
    }
    for (i = 1; i < 4; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_point_plate%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_bonus_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_pt_percent", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    Num_Draw(flash, "mc_time_suji%02d", 4, 2, gSurvResult->score.hours, 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 2, 2, gSurvResult->score.minutes, 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 0, 2, gSurvResult->score.seconds, 0x20, 0x20, 1);
    uv.x0 = 0;
    uv.y0 = 0x80;
    uv.x1 = 0x100;
    uv.y1 = 0xA0;
    Flash_FindLabel(flash, 0, "mc_bonus_title", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = 0;
    uv.y0 = 0x80;
    uv.x1 = 0x200;
    uv.y1 = 0xC0;
    Flash_FindLabel(flash, 0, "mc_win_text04", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_Draw(flash, "mc_henkan_suji%02d", 0, 6, gSurvResult->score.convert, 0x20, 0x20, 0);
    uv.x0 = 0;
    uv.y0 = 0x40;
    uv.x1 = 0x100;
    uv.y1 = 0x60;
    Flash_FindLabel(flash, 0, "mc_time_text03", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_Draw(flash, "mc_zpoint_suji%02d", 0, 9, gSaveData->money, 0x20, 0x20, 0);
    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_time_text02", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_Draw(flash, "mc_score_suji%02d", 0, 9, gSurvResult->score.total * 100, 0x20, 0x20, 0);
    uv.x0 = gSurvResult->score.rank * 0x40;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_rankmoji_anime", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, 0, "mc_newrecord_text", &ref);
    if (gSurvResult->newRecord) {
        uv.x0 = 0;
        uv.y0 = 0x40;
        uv.x1 = 0x100;
        uv.y1 = 0x80;
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    if (gSurvResult->gotItem) {
        s32 item = UbScore_GetRewardItem(3);

        Flash_FindLabel(flash, "mc_item_plate00", "mc_item_text_kari", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, item, &gSurvResult->itemBox);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gSurvResult->flash[i]);
    }
    IconWin_Draw();
}


void SurvResult_Update(void) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &gSurvResult->flash[0];
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (gSurvResult->timer > 0) {
        gSurvResult->timer--;
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gSurvResult->flash[i]);
    }
    if (gSurvResult->flash[0].trig & 1) {
        if (gSurvResult->state == 0) {
            gSurvResult->started = 1;
        }
    }
    if (gSurvResult->flash[0].trig & 4) {
        if (gSurvResult->state == 1) {
            gSurvResult->counting = 1;
        }
        UbScore_SetPage(&gSurvResult->score, gSurvResult->page);
    }
    if (gSurvResult->flash[0].trig & 8) {
        switch (gSurvResult->state) {
        case 0:
            if (gSurvResult->outcome == 0) {
                Flash_FindLabel(flash, 0, "mc_win_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
                gSurvResult->talk = 1;
            } else {
                Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
                gSurvResult->talk = 6;
            }
            break;
        case 3:
            Flash_GotoLabel(flash, "fl_zpoint_in", 1);
            break;
        case 4:
            Flash_GotoLabel(flash, "fl_itemget_in", 1);
            break;
        }
    }
    if (gSurvResult->pageDone && gSurvResult->timer == 0) {
        if (gSurvResult->page < gSurvResult->pages) {
            if (gSurvResult->page == 0) {
                Flash_GotoLabel(flash, "fl_battlebonus_in", 1);
            } else {
                Flash_GotoLabel(flash, "fl_battlebonus_out_in", 1);
            }
            gSurvResult->page++;
        } else {
            if (gSurvResult->page == 0) {
                Flash_GotoLabel(flash, "fl_hyouka_rank_in", 1);
            } else {
                Flash_GotoLabel(flash, "fl_rank_in", 1);
            }
            Snd_PlaySe(2, 0x13);
            if (gSurvResult->score.rank == 4) {
                gSurvResult->talk = 11;
            } else if (Rand_Range(2)) {
                gSurvResult->talk = 12;
            } else {
                gSurvResult->talk = 13;
            }
        }
        gSurvResult->pageDone = 0;
    }
}


void SurvResult_UpdateVoice(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gSurvResult->voiceSkip == 0) {
        if (gSurvResult->talk == 0) {
            return;
        }
        if (gSurvResult->voiceLine != -1 && Voice_GetStat(0) != 5 &&
            gSurvResult->talk == gSurvResult->talkLast) {
            if (gPad[0].gamePressed & 0x00000200) {
                Snd_PlaySe(1, 1);
                gSurvResult->voiceSkip = 1;
            }
            return;
        }
    } else {
        gSurvResult->voiceSkip = 0;
    }
    switch (gSurvResult->talk) {
    case 1:
        gSurvResult->voiceLine = 0x38;
        gSurvResult->talk++;
        break;
    case 2:
        gSurvResult->talk = 0;
        gSurvResult->voiceLine = -1;
        break;
    case 6:
        gSurvResult->voiceLine = 0x39;
        gSurvResult->talk++;
        break;
    case 7:
        gSurvResult->talk = 0;
        gSurvResult->voiceLine = -1;
        break;
    case 11:
        gSurvResult->voiceLine = 0x3A;
        break;
    case 12:
        gSurvResult->voiceLine = 0x3B;
        break;
    case 13:
        gSurvResult->voiceLine = 0x3C;
        break;
    case 14:
        gSurvResult->voiceLine = 0x3D;
        break;
    case 15:
        gSurvResult->voiceLine = 0x3F;
        break;
    }
    if (gSurvResult->talk >= 11) {
        gSurvResult->talk = 0;
    }
    if (gSurvResult->voiceLine == -1) {
        return;
    }
    Voice_PlayWithSubtitle(gSurvResult->subtitles, 0x8765, gSurvResult->voiceLine);
    gSurvResult->talkLast = gSurvResult->talk;
}





void SurvResult_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 0x00000008;
    s32 down = gPad[0].gameRepeat & 0x00000004;
    s32 confirm = gPad[0].gamePressed & 0x00000200;

    if (gSurvResult->state == 0 && gSurvResult->started) {
        if (gSurvResult->outcome == 2) {
            gSurvResult->flags |= 1;
            gSurvResult->flags |= 2;
            gSurvResult->timer = 15;
            gSurvResult->state = 5;
        } else {
            Flash_GotoLabel(&gSurvResult->flash[0], "fl_hyouka_menu_in", 1);
            gSurvResult->state = 1;
        }
        gSurvResult->started = 0;
    }
    if (!(gSurvResult->flash[0].flags & 2)) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (!(gSurvResult->flags & 4)) {
        gSurvResult->flags |= 4;
    }
    switch (gSurvResult->state) {
    case 1:
        if (gSurvResult->counting) {
            s32 isBonus = gSurvResult->page != 0;
            s32 idx = gSurvResult->step - isBonus * gSurvResult->score.lineCount;

            if (UbScore_CountLine(&gSurvResult->score, isBonus, idx, 15)) {
                gSurvResult->step++;
                if ((isBonus && (idx + 1) % 3 == 0) || (!isBonus && gSurvResult->step == gSurvResult->score.lineCount) ||
                    gSurvResult->step == gSurvResult->score.bonusCount + gSurvResult->score.lineCount) {
                    gSurvResult->counting = 0;
                    gSurvResult->pageDone = 1;
                }
            }
        }
        if (confirm) {
            s32 i;

            for (i = 0; i < gSurvResult->score.bonusCount + gSurvResult->score.lineCount; i++) {
                s32 idx = 0;
                s32 isBonus = 0;

                if (i < gSurvResult->score.lineCount) {
                    isBonus = 0;
                    idx = i;
                } else {
                    idx = i - gSurvResult->score.lineCount;
                    isBonus = 1;
                }
                while (!UbScore_CountLine(&gSurvResult->score, isBonus, idx, 9999)) {
                }
            }
            gSurvResult->pageDone = 1;
            gSurvResult->page = gSurvResult->pages;
            gSurvResult->step = gSurvResult->score.bonusCount + gSurvResult->score.lineCount;
            gSurvResult->page = gSurvResult->pages;
            UbScore_SetPage(&gSurvResult->score, gSurvResult->page);
        }
        if (gSurvResult->pageDone) {
            if (gSurvResult->page < gSurvResult->pages) {
                if (gSurvResult->page == 0) {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_battlebonus_in", 1);
                } else {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_battlebonus_out_in", 1);
                }
                gSurvResult->page++;
            } else {
                if (gSurvResult->page == 0) {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_hyouka_rank_in", 1);
                } else {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_rank_in", 1);
                }
                if (gSurvResult->score.line[3].value >= 50) {
                    gSurvResult->talk = 15;
                } else if (gSurvResult->score.rank == 4) {
                    gSurvResult->talk = 11;
                } else if (Rand_Range(2)) {
                    gSurvResult->talk = 12;
                } else {
                    gSurvResult->talk = 13;
                }
            }
            gSurvResult->pageDone = 0;
        }
        if (gSurvResult->step == gSurvResult->score.bonusCount + gSurvResult->score.lineCount) {
            gSurvResult->state = 2;
        }
        break;
    case 2:
        if (up) {
            if (gSurvResult->page > 0) {
                gSurvResult->page--;
                if (gSurvResult->page != 0) {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_battle_cansel_in", 1);
                } else {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_battlebonus_cancel", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (down) {
            if (gSurvResult->page < gSurvResult->pages) {
                gSurvResult->page++;
                if (gSurvResult->page == 0) {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_hyouka_cansel", 1);
                } else {
                    Flash_GotoLabel(&gSurvResult->flash[0], "fl_battle_cansel_in", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (confirm) {
            gSurvResult->state = 3;
            gSurvResult->step = 0;
            gSurvResult->timer = 60;
            if (gSurvResult->page == 0) {
                Flash_GotoLabel(&gSurvResult->flash[0], "fl_hyoukakarazpoint_trig", 1);
            } else {
                Flash_GotoLabel(&gSurvResult->flash[0], "fl_zpoint_trig", 1);
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        switch (gSurvResult->step) {
        case 0:
            if (gSurvResult->timer == 0) {
                gSurvResult->step++;
                UbScore_PlateGoto(&gSurvResult->flash[0], 0, 1);
                gSurvResult->score.count = gSurvResult->score.total;
                gSurvResult->talk = 14;
            }
            break;
        case 1:
            if (UbScore_ConvertStep(&gSurvResult->score, 0x40)) {
                gSurvResult->step++;
                gSurvResult->timer = 15;
                UbScore_PlateGoto(&gSurvResult->flash[0], 0, 0);
                gSurvResult->score.convert = gSurvResult->score.count;
            }
            break;
        case 2:
            if (gSurvResult->timer == 0) {
                gSurvResult->step++;
                UbScore_PlateGoto(&gSurvResult->flash[0], 1, 1);
            }
            break;
        case 3:
            if (UbScore_Transfer(&gSurvResult->score.convert, &gSaveData->money, 0x40, 0x800000p-23f)) {
                gSurvResult->step++;
                UbScore_PlateGoto(&gSurvResult->flash[0], 1, 0);
            }
            if (gSaveData->money > 999999999) {
                gSaveData->money = 999999999;
            }
            break;
        case 4:
            if (confirm) {
                Flash_GotoLabel(&gSurvResult->flash[0], "fl_zpoint_out", 1);
                if (gSurvResult->gotItem) {
                    gSurvResult->state = 4;
                    Snd_PlaySe(2, 6);
                } else {
                    gSurvResult->flags |= 1;
                    gSurvResult->flags |= 2;
                    gSurvResult->timer = 15;
                    Snd_PlaySe(1, 1);
                    gSurvResult->state = 5;
                }
            }
            break;
        }
        if (gSurvResult->step >= 1 && gSurvResult->step <= 3 && confirm) {
            if (gSurvResult->step < 2) {
                while (!UbScore_ConvertStep(&gSurvResult->score, 999999999)) {
                }
                gSurvResult->score.convert = gSurvResult->score.count;
                while (!UbScore_Transfer(&gSurvResult->score.convert, &gSaveData->money, 999999999, 0x800000p-23f)) {
                }
            } else if (gSurvResult->step < 4) {
                while (!UbScore_Transfer(&gSurvResult->score.convert, &gSaveData->money, 999999999, 0x800000p-23f)) {
                }
            }
            if (gSaveData->money > 999999999) {
                gSaveData->money = 999999999;
            }
            UbScore_PlateGoto(&gSurvResult->flash[0], 0, 0);
            UbScore_PlateGoto(&gSurvResult->flash[0], 1, 0);
            gSurvResult->step = 4;
        }
        break;
    case 4:
        if (confirm) {
            Flash_GotoLabel(&gSurvResult->flash[0], "fl_itemget_out", 1);
            gSurvResult->flags |= 1;
            gSurvResult->flags |= 2;
            gSurvResult->timer = 15;
            gSurvResult->state = 5;
            Snd_PlaySe(1, 1);
        }
        break;
    case 5:
        break;
    }
}


# 1 "port/include/ultimate_result_publish.inc" 1
# 1 "port/include/ultimate_text.inc" 1
# 1 "port/include/mission100_view.h" 1


typedef struct {
    int speech;
    int speaker, screen, locked, page, pages, row, detail, cleared[5], rank[5], opponents[5], costumes[5], count;
    int score, time[3];
    char help[1800], names[5][160], team[192], rule[192];
} Mission100View;



void Port_Mission100Publish(const Mission100View *view);
# 2 "port/include/ultimate_text.inc" 2
extern int PortA11y_Utf8(char *,int,const u16 *);
static void mission100_line(char *out,int capacity,void *table,int line){
    u32 *entries=(u32*)table;
    if(!table||line<0||(unsigned)(line+1)>=entries[1]/4)return;
    const u16 *source=(const u16*)((u8 *)(entries) + ((((u32 *)(entries))[line+1] >> 2) << 2));
    if(*source==0xfeff)PortA11y_Utf8(out,capacity,source);
}
# 2 "port/include/ultimate_result_publish.inc" 2

extern s32 BattleSide_GetMemberCount(s32 side);
extern s32 BattleSide_GetMemberChara(s32 side, s32 member);
extern s32 BattleSide_GetMemberCostume(s32 side, s32 member);

static void ultimate_result_opponents(UltimateResultView *v) {
    s32 i;
    if (v->outcome == 2)
        return;
    for (i = 0; i < BattleSide_GetMemberCount(1) && i < 5; ++i) {
        s32 chara = BattleSide_GetMemberChara(1, i);
        if (chara >= 0 && chara != 255) {
            v->foes[v->foeCount] = chara;
            v->costumes[v->foeCount++] = BattleSide_GetMemberCostume(1, i);
        }
    }
}
# 636 "/tmp/bt3/src/menu/menu_s_c.c" 2
static void ultimate_publish_result(void) {
    static const int phases[] = {ULTIMATE_INTRO, ULTIMATE_COUNT, ULTIMATE_PAGES, ULTIMATE_PAY, ULTIMATE_REWARD, ULTIMATE_LEAVE};
    UltimateResultView v = {0};
    s32 i;
    v.phase = phases[gSurvResult->state];
    v.outcome = gSurvResult->outcome;
    v.page = gSurvResult->page;
    v.pages = gSurvResult->pages;
    v.rank = gSurvResult->score.rank;
    v.rankVisible = v.phase != ULTIMATE_INTRO && (v.phase != ULTIMATE_COUNT || 0);
    v.record = gSurvResult->newRecord;
    v.choice = 0;
    v.place = 0;
    v.total = gSurvResult->score.total * 100;
    v.convert = gSurvResult->score.convert;
    v.money = gSaveData->money;
    v.time[0] = gSurvResult->score.hours; v.time[1] = gSurvResult->score.minutes; v.time[2] = gSurvResult->score.seconds;
    if (Voice_GetStat(0) != 5) v.speech = 1 + gSurvResult->voiceLine;
    if (v.phase == ULTIMATE_REWARD) {
        ({ __auto_type __r2l4 = (UbScore_GetRewardItem(3)); __auto_type __r2l5 = (gSurvResult->itemText); __auto_type __r2l6 = (sizeof v.reward); __auto_type __r2l7 = (v.reward); mission100_line(__r2l7, __r2l6, __r2l5, __r2l4); });
    }
    if (v.page == 0) {
        v.count = gSurvResult->score.lineCount;
        for (i = 0; i < v.count && i < 4; ++i) {
            v.value[i] = gSurvResult->score.line[i].value;
            v.points[i] = gSurvResult->score.line[i].points * 100;
        }
    } else {
        for (i = 0; i < 3 && (v.page - 1) * 3 + i < gSurvResult->score.bonusCount; ++i) {

            s32 index = (v.page - 1) * 3 + i;
            mission100_line(v.bonus[i], sizeof v.bonus[i], gSurvResult->text, gSurvResult->score.bonus[index].value + 0x20);
            v.points[i] = gSurvResult->score.bonus[index].points * 100;
            ++v.count;
        }
    }
    ultimate_result_opponents(&v);
    Port_UltimateResult(&v);
}



s32 SurvResult_Run(s32 section) {
    s32 result = 1;

    SurvResult_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        SurvResult_Update();
        SurvResult_UpdateVoice();
        SurvResult_Draw();
        ColorFade_Draw();

        ultimate_publish_result();
        Port_UltimateDeckPublish(ULTIMATE_SURVIVAL, gColorFade.a);

        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gSurvResult->flags & 8) && (gSurvResult->flash[0].flags & 2)) {
                gSurvResult->flags |= 8;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            Voice_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gSurvResult->flags & 2) {
            if (gSurvResult->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gSurvResult->talk == 0) {
            SurvResult_Input(&result);
        }
    }

    Port_UltimateDeckPublish(ULTIMATE_DECK_NONE, 0);
    Port_UltimateResult(0);

    SurvResult_Term();
    Dma_ResetBuffers();
    return result;
}
