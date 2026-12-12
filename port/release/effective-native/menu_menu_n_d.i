# 1 "/tmp/bt3/src/menu/menu_n_d.c"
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
# 1 "/tmp/bt3/src/menu/menu_n_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_n_d.c" 2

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
# 4 "/tmp/bt3/src/menu/menu_n_d.c" 2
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
# 5 "/tmp/bt3/src/menu/menu_n_d.c" 2

# 1 "include/menu/menu_o.h" 1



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
# 5 "include/menu/menu_o.h" 2
# 25 "include/menu/menu_o.h"
extern s32 Rand_Libc(void);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetMaxWidth(MTextBox *box, s32 w);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void IconWin_SetIcon(s32 icon);
extern void Save_AddItem(s32 idx);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 cmd);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetCursor(s32 choice);
extern s32 Dialog_IsClosed(void);
extern void Voice_StopWithLip(void);
extern s32 Disc_Identify(void);
extern s32 Disc_GetDriveState(void);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage,
                                s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *bits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  void *items);
extern void BattleSetup_Finish(void);
# 68 "include/menu/menu_o.h"
typedef struct UoMember {
               s32 unk0[6];
               s32 color;
               s32 chara;
               u16 items[8];
} UoMember;

typedef struct UoProgress {
                s32 unk0;
                s32 baseFile;
                s32 unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                UoMember team[5];
                u8 unk530[0x10C];
                s32 missionPage;
                s32 cursor;

                s32 teamSize;
                s32 dpRule;
                u8 unk64C[0x28];
                s32 unk674;
                s32 unk678[3];
                s32 discFlags;

                s32 course;
} UoProgress;
# 104 "include/menu/menu_o.h"
typedef struct UoMissionRec {
              u8 unk0;
              u8 rank;
              u8 time0;

              u8 time1;
              u8 time2;
              u8 unk5[3];
              s32 score;
} UoMissionRec;


typedef struct UoCourseRec {
              u8 cleared;
              u8 rank;
              u8 time[3];
              u8 unk5[3];
              s32 score;
} UoCourseRec;







typedef struct UoSave {
                 u8 unk0[0x208];
                 s32 unk208;
                 s32 missionPages;
                 u8 unk210[0x7C];
                 UoMissionRec mission[100];
                 u8 unk73C[0x40];
                 s32 rank;
                 UoCourseRec course[5];
                 u8 unk7BC[0x286C];
                 s32 money;
} UoSave;

extern UoSave * __ptr32 __uptr gSaveData;
# 156 "include/menu/menu_o.h"
typedef struct UoScoreRow {
              s32 value;
              s32 unk4;
              s32 pt;
} UoScoreRow;

typedef struct UoScore {
                s32 score;
                s32 shown;
                s32 points;
                s32 unkC;
                UoScoreRow base[4];
                UoScoreRow bonus[48];
                s32 row[3];
                s32 baseCount;
                s32 bonusCount;
                s32 unk294;
                s16 time[3];
                s16 unk29E;
                s32 unk2A0;
                s32 rank;
} UoScore;

typedef struct UbResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                s32 unk8;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr itemText;
                MTextBox box[4];
                MTextBox itemBox;
                u8 unk2D4[0x8C];
                void * __ptr32 __uptr bonusTbl;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[47];
                s32 flags;
                s32 unk454[12];
                s32 timer;
                s32 unk488[2];
                s32 step;
                s32 talkStep;
                s32 talkPrev;
                s32 skip;
                s32 voiceLine;
                s32 unk4A4;
                s32 blink;
                s32 talk;
                s32 pageCount;
                s32 page;
                s32 lose;
                s32 newRecord;
                s32 gotItem;
                u8 pageDone;
                u8 unk4C5[3];
                s32 kind;
                s32 course;
                UoScore score;
                s32 counting;
                s32 count;
                s32 ready;
} UbResult;
# 232 "include/menu/menu_o.h"
extern UbResult * __ptr32 __uptr gUbResult;


extern s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate);
extern s32 UbScore_CountLine(UoScore *score, s32 bonus, s32 row, s32 step);
extern s32 UbScore_ConvertStep(UoScore *score, s32 step);
extern void UbScore_SetPage(UoScore *score, s32 page);
extern void UbScore_PlateGoto(MFlash *flash, s32 which, s32 on);
extern s32 UbScore_GetRewardItem(s32 kind);
extern s32 UbScore_Fill(s32 kind, UoScore *score, s32 *pageCount);
extern void UbScore_CalcPoints(void *bonusTbl, UoScore *score);
extern s32 UbScore_CalcRank(s32 kind, UoScore *score);
extern s32 UbScore_SaveBestC(s32 course, s32 rank, UoScore *score);

s32 UbResult_MarkCourseCleared(s32 course);
void UbResult_Init(s32 section);
void UbResult_Term(void);
void UbResult_Draw(void);
void UbResult_Update(void);
void UbResult_UpdateTalk(void);
void UbResult_Input(s32 *result);
s32 UbResult_Run(s32 section);






typedef struct DiscFusion {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr text;
                MFlash flash[2];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr texA[18];
                u8 * __ptr32 __uptr texB[4];
                MTextBox box[2];
                s32 flags;
                s32 cursor[1];
                s32 timer;
                s32 unk1EC[2];
                s32 level;
                s32 talkStep;
                s32 talkPrev;
                s32 skip;
                s32 dlgStep;
                s32 voiceLine;
                s32 unk20C;
                s32 blink[2];
                s32 talk[2];
                u8 unk220[0x3C];
                s32 have[2];
                s32 chosen;
                s32 unk268;
                s32 tries;
                s32 idle;
                s32 toggle;
                s32 wait;
                s32 timeout;
                s32 error;
} DiscFusion;
# 318 "include/menu/menu_o.h"
extern DiscFusion * __ptr32 __uptr gDiscFusion;

void DiscFusion_UpdateHave(void);
s32 DiscFusion_Identify(void);
void DiscFusion_Init(s32 section);
void DiscFusion_Term(void);
void DiscFusion_Draw(void);
void DiscFusion_Update(void);
void DiscFusion_UpdateDisc(void);
void DiscFusion_UpdateTalk(void);
void DiscFusion_Input(s32 *result);
void DiscFusion_PlateGoto(s32 movie, s32 level, char *label);
s32 DiscFusion_Run(s32 section);



void Ub_SetupTeam(void);
void Ub_SetupSolo(void);
void Ub_SetupSolo2(void);
s32 Ub_Main(void);
# 348 "include/menu/menu_o.h"
typedef struct MisSelDef {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 kind;
               s32 dpRule;
               s32 opp[5];
} MisSelDef;


typedef struct MisSelOpp {
               s32 chara;
               s32 costume;
               s32 cpuLevel;
               s32 item7;
               s32 item[7];
} MisSelOpp;

typedef struct MisSel {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr chips;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                MTextBox box[7];
                MisSelDef * __ptr32 __uptr missions;
                MisSelOpp * __ptr32 __uptr opps;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[39];
                s32 flags;
                s32 cursor[4];
                s32 timer;
                s32 unk4D4[2];
                s32 level;
                s32 voiceReq;
                s32 voiceLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk4F0;
                s32 blink;
                s32 talk;
                s32 pageCount;
                s32 page;
                s32 mission;
                s32 idle;
} MisSel;







extern MisSel * __ptr32 __uptr gMisSel;
extern s32 gMisSelFaceTex[5];

void MisSel_SetRank(s32 row, s32 rank);
void MisSel_SetupBattle(void);
void MisSel_Init(s32 section);
void MisSel_Term(void);
void MisSel_Draw(void);
void MisSel_Update(void);
void MisSel_UpdateVoice(void);
void MisSel_Input(s32 *result);
void MisSel_ClipGoto(s32 movie, s32 level, char *label);
s32 MisSel_Run(s32 section);
# 7 "/tmp/bt3/src/menu/menu_n_d.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_n_d.c" 2
# 18 "/tmp/bt3/src/menu/menu_n_d.c"
UbResult * __ptr32 __uptr gUbResult = 0;
# 28 "/tmp/bt3/src/menu/menu_n_d.c"
s32 UbResult_MarkCourseCleared(s32 course) {
    s32 count = 0;
    s32 i;

    gSaveData->course[course].cleared = 1;
    for (i = 0; i < 5; i++) {
        if (gSaveData->course[i].cleared) {
            count++;
        }
    }
    if (count == 5 && !(gSaveData->unk208 & 0x10)) {
        gSaveData->unk208 |= 0x10;
        return 1;
    }
    return 0;
}





void UbResult_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 rank;

    gUbResult = Heap_Alloc(sizeof(UbResult), 0x20, 0, 2);
    memset(gUbResult, 0, sizeof(UbResult));
    gUbResult->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gUbResult->res = Sprite_Unpack(gUbResult->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbResult->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbResult->tex[39] = ((res)->tex + (0) * 0x40);
    gUbResult->tex[40] = ((res)->tex + (1) * 0x40);
    gUbResult->tex[41] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbResult->tex[0] = ((res)->tex + (0) * 0x40);
    gUbResult->tex[1] = ((res)->tex + (3) * 0x40);
    gUbResult->tex[30] = ((res)->tex + (6) * 0x40);
    gUbResult->tex[21] = ((res)->tex + (7) * 0x40);
    gUbResult->tex[18] = ((res)->tex + (8) * 0x40);
    gUbResult->tex[10] = ((res)->tex + (9) * 0x40);
    gUbResult->tex[9] = ((res)->tex + (10) * 0x40);
    gUbResult->tex[38] = ((res)->tex + (12) * 0x40);
    gUbResult->tex[35] = ((res)->tex + (13) * 0x40);
    gUbResult->tex[36] = ((res)->tex + (14) * 0x40);
    gUbResult->tex[33] = ((res)->tex + (15) * 0x40);
    gUbResult->tex[32] = ((res)->tex + (16) * 0x40);
    gUbResult->tex[34] = ((res)->tex + (17) * 0x40);
    gUbResult->tex[23] = ((res)->tex + (18) * 0x40);
    gUbResult->tex[17] = ((res)->tex + (19) * 0x40);
    gUbResult->tex[26] = ((res)->tex + (20) * 0x40);
    gUbResult->tex[27] = ((res)->tex + (21) * 0x40);
    gUbResult->tex[20] = ((res)->tex + (22) * 0x40);
    gUbResult->tex[29] = ((res)->tex + (23) * 0x40);
    gUbResult->tex[16] = ((res)->tex + (25) * 0x40);
    gUbResult->tex[24] = ((res)->tex + (26) * 0x40);
    gUbResult->tex[3] = ((res)->tex + (27) * 0x40);
    gUbResult->tex[2] = ((res)->tex + (28) * 0x40);
    gUbResult->tex[19] = ((res)->tex + (29) * 0x40);
    gUbResult->tex[28] = ((res)->tex + (30) * 0x40);
    gUbResult->tex[4] = ((res)->tex + (31) * 0x40);
    gUbResult->tex[5] = ((res)->tex + (32) * 0x40);
    gUbResult->tex[11] = ((res)->tex + (33) * 0x40);
    gUbResult->tex[15] = ((res)->tex + (34) * 0x40);
    gUbResult->tex[14] = ((res)->tex + (35) * 0x40);
    gUbResult->tex[6] = ((res)->tex + (36) * 0x40);
    gUbResult->tex[8] = ((res)->tex + (37) * 0x40);
    gUbResult->tex[7] = ((res)->tex + (38) * 0x40);
    gUbResult->tex[25] = ((res)->tex + (39) * 0x40);
    gUbResult->tex[31] = ((res)->tex + (43) * 0x40);
    gUbResult->tex[45] = ((res)->tex + (44) * 0x40);
    gUbResult->tex[42] = ((res)->tex + (45) * 0x40);
    gUbResult->tex[43] = ((res)->tex + (46) * 0x40);
    gUbResult->tex[44] = ((res)->tex + (47) * 0x40);
    gUbResult->tex[12] = 0;
    gUbResult->tex[13] = 0;
    gUbResult->tex[22] = 0;
    gUbResult->tex[37] = 0;
    gUbResult->tex[46] = 0;
    Flash_Create(&gUbResult->flash[0], ((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[1] >> 2) << 2)), gUbResult->tex);
    Flash_Play(&gUbResult->flash[0], 1);
    gUbResult->blink = Rand_Libc() % 32;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[9] >> 2) << 2)), res);
    IconWin_Open();
    gUbResult->text = ((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[12] >> 2) << 2));
    gUbResult->subtitles = ((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[11] >> 2) << 2));
    gUbResult->itemText = ((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[14] >> 2) << 2));
    for (i = 0; i < 4; i++) {
        TextBox_Init(&gUbResult->box[i], gUbResult->text, 0);
        TextBox_SetUnk50(&gUbResult->box[i], 0);
    }
    TextBox_Init(&gUbResult->itemBox, gUbResult->itemText, 0);
    TextBox_SetUnk50(&gUbResult->itemBox, 0);
    TextBox_SetLineOffsets(&gUbResult->itemBox, 12, 0, 0, 0, 0);
    gUbResult->bonusTbl = ((u8 * __ptr32 __uptr )(gUbResult->res) + ((((u32 * __ptr32 __uptr )(gUbResult->res))[13] >> 2) << 2));
    gUbResult->voiceLine = -1;
    gUbResult->page = 0;
    gUbResult->timer = 15;
    gUbResult->pageDone = 0;
    gUbResult->counting = 0;
    gUbResult->count = 0;
    gUbResult->gotItem = 0;
    gUbResult->skip = 0;
    gUbResult->kind = ((UoProgress * __ptr32 __uptr )gProgress)->cursor;
    gUbResult->lose = UbScore_Fill(3, &gUbResult->score, &gUbResult->pageCount);
    UbScore_CalcPoints(gUbResult->bonusTbl, &gUbResult->score);
    rank = UbScore_CalcRank(3, &gUbResult->score);
    if (gUbResult->kind == 1) {

        gUbResult->course = ((UoProgress * __ptr32 __uptr )gProgress)->course;
        IconWin_SetIcon(4);
        if (gUbResult->lose == 0) {
            gUbResult->newRecord = UbScore_SaveBestC(gUbResult->course, rank, &gUbResult->score);
            if (UbResult_MarkCourseCleared(gUbResult->course)) {
                Save_AddItem(UbScore_GetRewardItem(5));
                gUbResult->gotItem = 1;
            }
        }
    } else {

        IconWin_SetIcon(3);
        if (gUbResult->lose == 0 && gSaveData->rank == 1 && (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 8)) {
            gUbResult->gotItem = 1;
            Save_AddItem(UbScore_GetRewardItem(4));
        }
    }
}


void UbResult_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gUbResult->flash[i]);
    }
    if (gUbResult->res != 0) {
        Heap_Free(gUbResult->res);
        gUbResult->res = 0;
    }
    if (gUbResult != 0) {
        Heap_Free(gUbResult);
        gUbResult = 0;
    }
}


void UbResult_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 item;

    Sprite_DrawPicture(gUbResult->bg, 0, 0, 0x80);
    flash = &gUbResult->flash[0];
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gUbResult->blink, 0);
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gUbResult->talk, 0);
    if (gUbResult->lose == 0) {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        if (gUbResult->kind == 0 && (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 8)) {
            TextBox_AttachLine(flash, &ref, 0, 0, 0x140, &gUbResult->box[3]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, 0, 0x141, &gUbResult->box[3]);
        }
    } else {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x142, &gUbResult->box[3]);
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
    if (gUbResult->page == 0) {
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
    if (gUbResult->score.bonusCount != 0 && gUbResult->page < gUbResult->pageCount) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    for (i = 0; i < gUbResult->score.baseCount; i++) {
        sprintf(name, "mc_point_plate%02d", i + 1);
        Num_DrawChild(flash, name, "mc_percent_suji%02d", 0, 5, gUbResult->score.base[i].value, 0x20, 0x20, 0, 0);
        Num_DrawChild(flash, name, "mc_pt_suji%02d", 0, 6, gUbResult->score.base[i].pt * 100, 0x20, 0x20, 0, 0);
    }
    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_bonus_plate%02d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (gUbResult->page * 3 + i - 3 >= gUbResult->score.bonusCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_bonus_karisize", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, gUbResult->score.bonus[gUbResult->score.row[i]].value + 0x20,
                               &gUbResult->box[i]);
            sprintf(name, "mc_bonus_plate%02d", i + 1);
            Num_DrawChild(flash, name, "mc_point_suji%02d", 0, 5,
                          gUbResult->score.bonus[gUbResult->score.row[i]].pt * 100, 0x20, 0x20, 0, 0);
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
    Num_Draw(flash, "mc_time_suji%02d", 4, 2, gUbResult->score.time[0], 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 2, 2, gUbResult->score.time[1], 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 0, 2, gUbResult->score.time[2], 0x20, 0x20, 1);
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
    Num_Draw(flash, "mc_henkan_suji%02d", 0, 6, gUbResult->score.points, 0x20, 0x20, 0);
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
    Num_Draw(flash, "mc_score_suji%02d", 0, 9, gUbResult->score.score * 100, 0x20, 0x20, 0);
    uv.x0 = gUbResult->score.rank * 0x40;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_rankmoji_anime", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gUbResult->kind == 0) {
        Flash_FindLabel(flash, 0, "mc_newrecord_text", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    } else {
        Flash_FindLabel(flash, 0, "mc_newrecord_text", &ref);
        if (gUbResult->newRecord) {
            uv.x0 = 0;
            uv.y0 = 0x40;
            uv.x1 = 0x100;
            uv.y1 = 0x80;
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    if (gUbResult->gotItem) {
        if (gUbResult->kind == 0) {
            item = UbScore_GetRewardItem(4);
        } else {
            item = UbScore_GetRewardItem(5);
        }
        Flash_FindLabel(flash, "mc_item_plate00", "mc_item_text_kari", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, item, &gUbResult->itemBox);
    }
    Flash_Draw(&gUbResult->flash[0]);
    IconWin_Draw();
}


void UbResult_Update(void) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &gUbResult->flash[0];

    if (((UoProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gUbResult->timer > 0) {
        gUbResult->timer--;
    }
    Flash_Advance(&gUbResult->flash[0]);




    {
        UbResult * __ptr32 __uptr w;

        w = gUbResult;
        if (w->flash[0].trig & 1) {
            if (w->step == 0) {
                w->ready = 1;
            }
        }
        w = gUbResult;
        if (w->flash[0].trig & 4) {
            if (w->step == 1) {
                w->counting = 1;
                w = gUbResult;
            }
            UbScore_SetPage(&w->score, w->page);
        }
    }
    if (gUbResult->flash[0].trig & 8) {
        switch (gUbResult->step) {
        case 0:
            if (gUbResult->lose == 0) {
                Flash_FindLabel(flash, 0, "mc_win_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
                gUbResult->talkStep = 1;
            } else {
                Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
                gUbResult->talkStep = 6;
            }
            break;
        case 3:
            Flash_GotoLabel(flash, "fl_zpoint_in", 1);
            break;
        case 4:
            Flash_GotoLabel(flash, "fl_itemget_in", 1);
            Snd_PlaySe(2, 6);
            break;
        }
    }
    if (gUbResult->pageDone) {
        if (gUbResult->timer == 0) {
            if (gUbResult->page < gUbResult->pageCount) {
                if (gUbResult->page == 0) {
                    Flash_GotoLabel(flash, "fl_battlebonus_in", 1);
                } else {
                    Flash_GotoLabel(flash, "fl_battlebonus_out_in", 1);
                }
                gUbResult->page++;
            } else {
                if (gUbResult->page == 0) {
                    Flash_GotoLabel(flash, "fl_hyouka_rank_in", 1);
                } else {
                    Flash_GotoLabel(flash, "fl_rank_in", 1);
                }
                Snd_PlaySe(2, 0x13);
                if (gUbResult->gotItem) {
                    gUbResult->talkStep = 15;
                } else if (gUbResult->score.rank == 4) {
                    gUbResult->talkStep = 11;
                } else if (Rand_Range(2)) {
                    gUbResult->talkStep = 12;
                } else {
                    gUbResult->talkStep = 13;
                }
            }
            gUbResult->pageDone = 0;
        }
    }
}


void UbResult_UpdateTalk(void) {
    if (((UoProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gUbResult->skip == 0) {
        if (gUbResult->talkStep == 0) {
            return;
        }
        if (gUbResult->voiceLine != -1 && Voice_GetStat(0) != 5 &&
            gUbResult->talkStep == gUbResult->talkPrev) {
            if (gPad[0].gamePressed & 0x200) {
                Snd_PlaySe(1, 1);
                gUbResult->skip = 1;
            }
            return;
        }
    } else {
        gUbResult->skip = 0;
    }
    switch (gUbResult->talkStep) {
    case 1:
        gUbResult->voiceLine = 0x38;
        gUbResult->talkStep++;
        break;
    case 6:
        gUbResult->voiceLine = 0x39;
        gUbResult->talkStep++;
        break;
    case 2:
    case 7:
        gUbResult->talkStep = 0;
        gUbResult->voiceLine = -1;
        break;
    case 11:
        gUbResult->voiceLine = 0x3A;
        break;
    case 12:
        gUbResult->voiceLine = 0x3B;
        break;
    case 13:
        gUbResult->voiceLine = 0x3C;
        break;
    case 14:
        gUbResult->voiceLine = 0x3D;
        break;
    case 15:
        gUbResult->voiceLine = 0x51;
        break;
    }
    if (gUbResult->talkStep > 10) {
        gUbResult->talkStep = 0;
    }
    if (gUbResult->voiceLine != -1) {
        Voice_PlayWithSubtitle(gUbResult->subtitles, 0x8765, gUbResult->voiceLine);
        gUbResult->talkPrev = gUbResult->talkStep;
    }
}


void UbResult_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 8;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 down = gPad[0].gameRepeat & 4;
    s32 i;
    s32 row;
    s32 bonus;

    if (gUbResult->step == 0 && gUbResult->ready) {
        if (gUbResult->lose == 2) {
            gUbResult->flags |= 1;
            gUbResult->flags |= 2;
            gUbResult->timer = 15;
            gUbResult->step = 5;
        } else {
            Flash_GotoLabel(&gUbResult->flash[0], "fl_hyouka_menu_in", 1);
            gUbResult->step = 1;
        }
        gUbResult->ready = 0;
    }
    if (!(gUbResult->flash[0].flags & 2)) {
        return;
    }
    if (((UoProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (!(gUbResult->flags & 4)) {
        gUbResult->flags |= 4;
    }
    switch (gUbResult->step) {
    case 1:
        if (gUbResult->counting) {
            row = gUbResult->page != 0;
            if (UbScore_CountLine(&gUbResult->score, row, gUbResult->count - row * gUbResult->score.baseCount, 15)) {
                gUbResult->count++;
                if ((row && gUbResult->count % 3 == 0) || (!row && gUbResult->count % gUbResult->score.baseCount == 0) ||
                    gUbResult->count == gUbResult->score.bonusCount + gUbResult->score.baseCount) {
                    gUbResult->counting = 0;
                    gUbResult->pageDone = 1;
                }
            }
        }
        if (ok) {
            for (i = 0; i < gUbResult->score.bonusCount + gUbResult->score.baseCount; i++) {

                row = 0;
                bonus = 0;
                if (i < gUbResult->score.baseCount) {
                    bonus = 0;
                    row = i;
                } else {
                    row = i - gUbResult->score.baseCount;
                    bonus = 1;
                }
                while (!UbScore_CountLine(&gUbResult->score, bonus, row, 9999)) {
                }
            }
            gUbResult->pageDone = 1;
            gUbResult->page = gUbResult->pageCount;
            gUbResult->count = gUbResult->score.bonusCount + gUbResult->score.baseCount;
            gUbResult->page = gUbResult->pageCount;
            UbScore_SetPage(&gUbResult->score, gUbResult->page);
        }
        if (gUbResult->pageDone) {
            if (gUbResult->page < gUbResult->pageCount) {
                if (gUbResult->page == 0) {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_battlebonus_in", 1);
                } else {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_battlebonus_out_in", 1);
                }
                gUbResult->page++;
            } else {
                if (gUbResult->page == 0) {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_hyouka_rank_in", 1);
                } else {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_rank_in", 1);
                }
            }
            gUbResult->pageDone = 0;
        }
        if (gUbResult->count == gUbResult->score.bonusCount + gUbResult->score.baseCount) {
            gUbResult->step = 2;
        }
        break;
    case 2:
        if (up) {
            if (gUbResult->page > 0) {
                gUbResult->page--;
                if (gUbResult->page != 0) {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_battle_cansel_in", 1);
                } else {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_battlebonus_cancel", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (down) {
            if (gUbResult->page < gUbResult->pageCount) {
                gUbResult->page++;
                if (gUbResult->page == 0) {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_hyouka_cansel", 1);
                } else {
                    Flash_GotoLabel(&gUbResult->flash[0], "fl_battle_cansel_in", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (ok) {
            gUbResult->step = 3;
            gUbResult->count = 0;
            gUbResult->timer = 0x3C;
            if (gUbResult->page == 0) {
                Flash_GotoLabel(&gUbResult->flash[0], "fl_hyoukakarazpoint_trig", 1);
            } else {
                Flash_GotoLabel(&gUbResult->flash[0], "fl_zpoint_trig", 1);
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        switch (gUbResult->count) {
        case 0:
            if (gUbResult->timer == 0) {
                gUbResult->count++;
                UbScore_PlateGoto(&gUbResult->flash[0], 0, 1);
                gUbResult->score.shown = gUbResult->score.score;
                gUbResult->talkStep = 14;
            }
            break;
        case 1:
            if (UbScore_ConvertStep(&gUbResult->score, 0x40)) {
                gUbResult->count++;
                gUbResult->timer = 15;
                UbScore_PlateGoto(&gUbResult->flash[0], 0, 0);
                gUbResult->score.points = gUbResult->score.shown;
            }
            break;
        case 2:
            if (gUbResult->timer == 0) {
                gUbResult->count++;
                UbScore_PlateGoto(&gUbResult->flash[0], 1, 1);
            }
            break;
        case 3:
            if (UbScore_Transfer(&gUbResult->score.points, &gSaveData->money, 0x40, 0x800000p-23f)) {
                gUbResult->count++;
                UbScore_PlateGoto(&gUbResult->flash[0], 1, 0);
            }
            if (gSaveData->money > 999999999) {
                gSaveData->money = 999999999;
            }
            break;
        case 4:
            if (ok) {
                Flash_GotoLabel(&gUbResult->flash[0], "fl_zpoint_out", 1);
                if (gUbResult->gotItem) {
                    gUbResult->step = 4;
                } else {
                    gUbResult->flags |= 1;
                    gUbResult->flags |= 2;
                    gUbResult->timer = 15;
                    gUbResult->step = 5;
                }
                Snd_PlaySe(1, 1);
            }
            break;
        }
        if (gUbResult->count >= 1 && gUbResult->count <= 3) {
            if (ok) {
                if (gUbResult->count < 2) {
                    while (!UbScore_ConvertStep(&gUbResult->score, 999999999)) {
                    }
                    gUbResult->score.points = gUbResult->score.shown;
                    while (!UbScore_Transfer(&gUbResult->score.points, &gSaveData->money, 999999999, 0x800000p-23f)) {
                    }
                } else if (gUbResult->count < 4) {
                    while (!UbScore_Transfer(&gUbResult->score.points, &gSaveData->money, 999999999, 0x800000p-23f)) {
                    }
                }
                if (gSaveData->money > 999999999) {
                    gSaveData->money = 999999999;
                }
                UbScore_PlateGoto(&gUbResult->flash[0], 0, 0);
                UbScore_PlateGoto(&gUbResult->flash[0], 1, 0);
                gUbResult->count = 4;
            }
        }
        break;
    case 4:
        if (ok) {
            Flash_GotoLabel(&gUbResult->flash[0], "fl_itemget_out", 1);
            gUbResult->flags |= 1;
            gUbResult->flags |= 2;
            gUbResult->timer = 15;
            gUbResult->step = 5;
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
# 679 "/tmp/bt3/src/menu/menu_n_d.c" 2
static void ultimate_publish_result(void) {
    static const int phases[] = {ULTIMATE_INTRO, ULTIMATE_COUNT, ULTIMATE_PAGES, ULTIMATE_PAY, ULTIMATE_REWARD, ULTIMATE_LEAVE};
    UltimateResultView v = {0};
    s32 i;
    v.phase = phases[gUbResult->step];
    v.outcome = gUbResult->lose;
    v.page = gUbResult->page;
    v.pages = gUbResult->pageCount;
    v.rank = gUbResult->score.rank;
    v.rankVisible = v.phase != ULTIMATE_INTRO && (v.phase != ULTIMATE_COUNT || (gUbResult->pageDone != 0 && gUbResult->page >= gUbResult->pageCount));
    v.record = gUbResult->newRecord;
    v.choice = 0;
    v.place = (gUbResult->kind == 0 ? gSaveData->rank + 1 : 0);
    v.total = gUbResult->score.score * 100;
    v.convert = gUbResult->score.points;
    v.money = gSaveData->money;
    v.time[0] = gUbResult->score.time[0]; v.time[1] = gUbResult->score.time[1]; v.time[2] = gUbResult->score.time[2];
    if (Voice_GetStat(0) != 5) v.speech = 1 + gUbResult->voiceLine;
    if (v.phase == ULTIMATE_REWARD) {
        ({ __auto_type __r2l1 = (UbScore_GetRewardItem(gUbResult->kind ? 5 : 4)); __auto_type __r2l2 = (gUbResult->itemText); __auto_type __r2l3 = (sizeof v.reward); __auto_type __r2l4 = (v.reward); mission100_line(__r2l4, __r2l3, __r2l2, __r2l1); });
    }
    if (v.page == 0) {
        v.count = gUbResult->score.baseCount;
        for (i = 0; i < v.count && i < 4; ++i) {
            v.value[i] = gUbResult->score.base[i].value;
            v.points[i] = gUbResult->score.base[i].pt * 100;
        }
    } else {
        for (i = 0; i < 3 && (v.page - 1) * 3 + i < gUbResult->score.bonusCount; ++i) {

            s32 index = (v.page - 1) * 3 + i;
            mission100_line(v.bonus[i], sizeof v.bonus[i], gUbResult->text, gUbResult->score.bonus[index].value + 0x20);
            v.points[i] = gUbResult->score.bonus[index].pt * 100;
            ++v.count;
        }
    }
    if (gUbResult->kind && v.outcome != 2)
        v.foeCount = Port_UltimatePoolRoster(v.foes, v.costumes, 1);
    else
        ultimate_result_opponents(&v);
    Port_UltimateResult(&v);
}



s32 UbResult_Run(s32 section) {
    s32 result = 1;

    UbResult_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        UbResult_Update();
        UbResult_UpdateTalk();
        UbResult_Draw();
        ColorFade_Draw();

        ultimate_publish_result();
        Port_UltimateDeckPublish(gUbResult->kind == 0 ? ULTIMATE_DISC_RANK_RESULT : ULTIMATE_DISC_COURSE_RESULT, gColorFade.a);

        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gUbResult->flags & 8) && (gUbResult->flash[0].flags & 2)) {
                gUbResult->flags |= 8;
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
        if (gUbResult->flags & 2) {
            if (gUbResult->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gUbResult->talkStep == 0) {
            UbResult_Input(&result);
        }
    }

    Port_UltimateDeckPublish(ULTIMATE_DECK_NONE, 0);
    Port_UltimateResult(0);

    UbResult_Term();
    Dma_ResetBuffers();
    return result;
}
