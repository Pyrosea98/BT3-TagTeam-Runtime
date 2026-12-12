# 1 "/tmp/bt3/src/menu/menu_n_b.c"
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
# 1 "/tmp/bt3/src/menu/menu_n_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_n_b.c" 2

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
# 4 "/tmp/bt3/src/menu/menu_n_b.c" 2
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
# 5 "/tmp/bt3/src/menu/menu_n_b.c" 2

# 1 "include/menu/menu_n.h" 1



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
# 5 "include/menu/menu_n.h" 2
# 27 "include/menu/menu_n.h"
extern s32 Rand_Libc(void);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void Flash_SetOffset(MFlash *flash, s32 x, s32 y);
extern void Flash_SetFlag(MFlash *flash, u32 mask, u8 on);
extern void IconWin_SetIcon(s32 icon);
extern void Save_AddItem(s32 idx);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                      f32 health, u16 *items);
extern void BattleSetup_Finish(void);
# 60 "include/menu/menu_n.h"
typedef struct NProgress {
                s32 unk0;
                s32 baseFile;
                u8 unk8[0xC];
                s32 flags;
                s32 mode;
                u8 unk1C[0x43C];
                s32 color;
                s32 chara;
                u16 items[8];
                u8 unk470[0x1D0];
                s32 ubKind;
                s32 teamSize;
                s32 dpRule;
                u8 unk64C[0x38];
                s32 ubFlags;
                s32 ubChoice;
} NProgress;
# 88 "include/menu/menu_n.h"
typedef struct NCourseRec {
              u8 cleared;
              u8 rank;
              u8 time[3];
              u8 unk5[3];
              s32 score;
} NCourseRec;



typedef struct NSave {
                u8 unk0[0x208];
                s32 unk208;
                u8 unk20C[0x570];
                s32 rank;
                NCourseRec course[5];
} NSave;

extern NSave * __ptr32 __uptr gSaveData;




typedef struct NFoe {
               s32 chara;
               s32 color;
               s32 cpuLevel;
               s32 lastItem;
               s32 item[7];
} NFoe;


typedef struct NCourse {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 foe[8];
} NCourse;


typedef struct NRankRule {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 foe;
} NRankRule;






typedef struct UbzSel {
                void * __ptr32 __uptr file;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr chips;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[38];
                MTextBox box[6];
                s32 flags;
                s32 cursor[4];
                s32 timer;
                s32 unk43C[2];
                s32 step;
                s32 voiceReq;
                s32 voicePrev;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk458;
                s32 blink;
                s32 talk;
                s32 idle;
                NCourse * __ptr32 __uptr course;
                NFoe * __ptr32 __uptr foe;
} UbzSel;






extern UbzSel * __ptr32 __uptr gUbzSel;
# 187 "include/menu/menu_n.h"
typedef struct UbRank {
                void * __ptr32 __uptr file;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr chips;
                void * __ptr32 __uptr faceFile[2];
                MTexRes * __ptr32 __uptr faceRes[2];
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                NRankRule * __ptr32 __uptr rule;
                NRankRule * __ptr32 __uptr intruderRule;
                NFoe * __ptr32 __uptr foe;
                NFoe * __ptr32 __uptr intruderFoe;
                s32 * __ptr32 __uptr stageList;
                s32 * __ptr32 __uptr bgmList;
                MFlash flash[3];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[37];
                u8 * __ptr32 __uptr texB[6];
                u8 * __ptr32 __uptr texC[13];
                u8 * __ptr32 __uptr playerChip;
                MTextBox box[6];
                s32 flags;
                s32 cursor[14];
                s32 timer;
                s32 unk530[2];
                s32 state;
                s32 voiceReq;
                s32 voicePrev;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk54C;
                s32 blink;
                s32 talk;
                s32 idle;
                s32 extra;
                s32 loadState;
                s32 top;
                s32 unk568;
                NRankRule * __ptr32 __uptr curRule;
                NFoe * __ptr32 __uptr curFoe;
                s32 isIntruder;
                s32 won;
                s32 climb;
                s32 wait;
} UbRank;
# 256 "include/menu/menu_n.h"
extern UbRank * __ptr32 __uptr gUbRank;

void UbzSel_SetupBattle(void);
void UbzSel_Init(void);
void UbzSel_Term(void);
void UbzSel_Draw(void);
void UbzSel_Update(void);
void UbzSel_UpdateVoice(void);
void UbzSel_Input(s32 *result);
void UbzSel_ClipGoto(s32 movie, s32 step, char *label);
s32 UbzSel_Run(void);
void UbRank_SetupBattle(void);
s32 UbRank_PlaceToRule(s32 place);
void UbRank_SetFoe(s32 idx, s32 intruder);
s32 UbRank_PickFoe(s32 place);
s32 UbRank_ScrollUp(void);
void UbRank_Init(void);
void UbRank_Term(void);
void UbRank_Draw(void);
void UbRank_Update(void);
void UbRank_UpdateVoice(void);
void UbRank_Input(s32 *result);
void UbRank_ClipGoto(s32 movie, s32 state, char *label);
void UbRank_UpdateFaceLoad(void);
s32 UbRank_Run(void);
# 7 "/tmp/bt3/src/menu/menu_n_b.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_n_b.c" 2







UbzSel * __ptr32 __uptr gUbzSel = 0;
# 24 "/tmp/bt3/src/menu/menu_n_b.c"
static const s32 sUbzFoeTex[8] = { 15, 18, 19, 20, 21, 22, 23, 24 };
# 34 "/tmp/bt3/src/menu/menu_n_b.c"
void UbzSel_SetupBattle(void) {
    u16 items[8];
    NCourse * __ptr32 __uptr course = &gUbzSel->course[gUbzSel->cursor[0]];
    s32 unk4 = course->unk4 != 0;
    s32 unk14 = course->unk14 != 0;
    s32 announcer = course->announcer;
    s32 timeLimit = course->timeLimit;
    s32 stage = course->stage;
    s32 bgm = course->bgm;
    s32 count;
    s32 i;

    if (announcer == 998) {
        announcer = Rand_Range(8);
    }
    if (stage == 998) {
        stage = Rand_Range(0x23);
    }
    if (bgm == 998) {
        bgm = 0x18;
    }
    count = 0;
    for (i = 0; i < 8; i++) {
        if (gUbzSel->foe[course->foe[i]].chara != 999) {
            count++;
        } else {
            break;
        }
    }
    Battle_ClearWork();
    BattleSetup_SetRule(0, 3, bgm, timeLimit, announcer, stage, unk4);
    BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
    BattleSetup_SetSide(1, 2, 1, 1, unk14, 1, 0, 0);
    BattleSetup_SetMember(1, 0, gUbzSel->foe[course->foe[0]].chara, 0, 0, gUbzSel->foe[course->foe[0]].cpuLevel, 0xc80000p-17f,
                          0);
    for (i = 0; i < count; i++) {
        NFoe * __ptr32 __uptr foe = &gUbzSel->foe[course->foe[i]];
        u16 * __ptr32 __uptr dst;
        s32 j;

        memset(items, 0, sizeof(items));
        dst = items;
        for (j = 0; j < 7; j++) {
            s32 item = foe->item[j];

            if (item != 999) {
                *dst++ = item + 1;
            }
        }
        if (foe->lastItem == 999) {
            items[7] = 0;
        } else {
            items[7] = foe->lastItem + 1;
        }
        BattleSetup_SetPoolMember(count, i, foe->chara, foe->color, 0, foe->cpuLevel, 0xc80000p-17f, items);
    }
    ((NProgress * __ptr32 __uptr )gProgress)->teamSize = 1;
    ((NProgress * __ptr32 __uptr )gProgress)->dpRule = 0;
}


void UbzSel_Init(void) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gUbzSel = Heap_Alloc(sizeof(UbzSel), 0x20, 0, 2);
    memset(gUbzSel, 0, sizeof(UbzSel));
    gUbzSel->file = File_LoadSync(gProgress->baseFile + 0x1C, 0, 0);
    gUbzSel->res = Sprite_Unpack(gUbzSel->file, 0, 0);
    gUbzSel->course = (NCourse * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[8] >> 2) << 2));
    gUbzSel->foe = (NFoe * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[9] >> 2) << 2));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbzSel->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbzSel->tex[32] = ((res)->tex + (0) * 0x40);
    gUbzSel->tex[33] = ((res)->tex + (1) * 0x40);
    gUbzSel->tex[34] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbzSel->tex[0] = ((res)->tex + (0) * 0x40);
    gUbzSel->tex[1] = ((res)->tex + (1) * 0x40);
    gUbzSel->tex[16] = ((res)->tex + (2) * 0x40);
    gUbzSel->tex[17] = ((res)->tex + (3) * 0x40);
    gUbzSel->tex[13] = ((res)->tex + (4) * 0x40);
    gUbzSel->tex[12] = ((res)->tex + (5) * 0x40);
    gUbzSel->tex[14] = ((res)->tex + (6) * 0x40);
    gUbzSel->tex[30] = ((res)->tex + (7) * 0x40);
    gUbzSel->tex[29] = ((res)->tex + (8) * 0x40);
    gUbzSel->tex[8] = ((res)->tex + (9) * 0x40);
    gUbzSel->tex[31] = ((res)->tex + (10) * 0x40);
    gUbzSel->tex[25] = ((res)->tex + (11) * 0x40);
    gUbzSel->tex[3] = ((res)->tex + (12) * 0x40);
    gUbzSel->tex[2] = ((res)->tex + (13) * 0x40);
    gUbzSel->tex[28] = ((res)->tex + (14) * 0x40);
    gUbzSel->tex[27] = ((res)->tex + (15) * 0x40);
    gUbzSel->tex[4] = ((res)->tex + (16) * 0x40);
    gUbzSel->tex[5] = ((res)->tex + (17) * 0x40);
    gUbzSel->tex[7] = ((res)->tex + (18) * 0x40);
    gUbzSel->tex[11] = ((res)->tex + (19) * 0x40);
    gUbzSel->tex[10] = ((res)->tex + (20) * 0x40);
    gUbzSel->tex[6] = ((res)->tex + (21) * 0x40);
    gUbzSel->tex[35] = ((res)->tex + (22) * 0x40);
    gUbzSel->tex[36] = ((res)->tex + (23) * 0x40);
    gUbzSel->tex[37] = ((res)->tex + (24) * 0x40);
    gUbzSel->tex[26] = 0;
    gUbzSel->tex[9] = 0;
    gUbzSel->tex[15] = 0;
    gUbzSel->tex[18] = 0;
    gUbzSel->tex[19] = 0;
    gUbzSel->tex[20] = 0;
    gUbzSel->tex[21] = 0;
    gUbzSel->tex[22] = 0;
    gUbzSel->tex[23] = 0;
    gUbzSel->tex[24] = 0;
    gUbzSel->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[6] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->chips) + ((((u32 * __ptr32 __uptr )(gUbzSel->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    Flash_Create(&gUbzSel->flash[0], ((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[1] >> 2) << 2)), gUbzSel->tex);
    Flash_Play(&gUbzSel->flash[0], 1);
    gUbzSel->blink = Rand_Libc() % 32;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[7] >> 2) << 2)), res);
    IconWin_Open();
    gUbzSel->text = ((u8 * __ptr32 __uptr )(gUbzSel->res) + ((((u32 * __ptr32 __uptr )(gUbzSel->res))[10] >> 2) << 2));
    for (i = 0; i < 6; i++) {
        TextBox_Init(&gUbzSel->box[i], gUbzSel->text, 0);
        TextBox_SetUnk50(&gUbzSel->box[i], 0);
    }
    gUbzSel->voiceLine = -1;
    gUbzSel->voiceSkip = 0;
}


void UbzSel_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gUbzSel->flash[i]);
    }
    if (gUbzSel->res != 0) {
        Heap_Free(gUbzSel->res);
        gUbzSel->res = 0;
    }
    if (gUbzSel->file != 0) {
        Heap_Free(gUbzSel->file);
        gUbzSel->file = 0;
    }
    if (gUbzSel != 0) {
        Heap_Free(gUbzSel);
        gUbzSel = 0;
    }
}


void UbzSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;

    Sprite_DrawPicture(gUbzSel->bg, 0, 0, 0x80);
    flash = &gUbzSel->flash[0];
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gUbzSel->blink, 0);
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gUbzSel->talk, 0);
    for (i = 0; i < 5; i++) {
        sprintf(name, "mc_window_plate%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, i + 0x143, &gUbzSel->box[i]);
        uv.x0 = gSaveData->course[i].rank * 0x20;
        uv.y0 = 0;
        uv.x1 = uv.x0 + 0x20;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, name, "mc_rankmoji", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, "mc_mission_plate01", "mc_mission_plate_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 8; i++) {
        MTexRes * __ptr32 __uptr res;
        s32 chara = gUbzSel->foe[gUbzSel->course[gUbzSel->cursor[0]].foe[i]].chara;

        if (chara == 999) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->chips) + ((((u32 * __ptr32 __uptr )(gUbzSel->chips))[165] >> 2) << 2));
        } else {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbzSel->chips) + ((((u32 * __ptr32 __uptr )(gUbzSel->chips))[chara + 1] >> 2) << 2));
        }
        gUbzSel->tex[sUbzFoeTex[i]] = ((res)->tex + (0) * 0x40);
    }
    uv.x0 = gSaveData->course[gUbzSel->cursor[0]].rank * 0x40;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_rank", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_Draw(flash, "mc_time_suji%02d", 4, 2, gSaveData->course[gUbzSel->cursor[0]].time[0], 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 2, 2, gSaveData->course[gUbzSel->cursor[0]].time[1], 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 0, 2, gSaveData->course[gUbzSel->cursor[0]].time[2], 0x20, 0x20, 1);
    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_time_text02", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_Draw(flash, "mc_score_suji%02d", 0, 9, gSaveData->course[gUbzSel->cursor[0]].score * 100, 0x20, 0x20, 0);
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gUbzSel->flash[i]);
    }
    IconWin_Draw();
}


void UbzSel_Update(void) {
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (gUbzSel->timer > 0) {
        gUbzSel->timer--;
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gUbzSel->flash[i]);
    }
}


void UbzSel_UpdateVoice(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (!gUbzSel->voiceSkip) {
        if (gUbzSel->voiceReq == 0) {
            return;
        }
        if (gUbzSel->voiceLine != -1 && Voice_GetStat(0) != 5 && gUbzSel->voiceReq == gUbzSel->voicePrev) {
            if (gPad[0].gamePressed & 0x200) {
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
                gUbzSel->voiceSkip = 1;
            }
            return;
        }
    } else {
        gUbzSel->voiceSkip = 0;
    }
    switch (gUbzSel->voiceReq) {
    case 1:
        gUbzSel->voiceLine = 0x33;
        break;
    case 2:
        gUbzSel->voiceLine = 0x35;
        break;
    }
    gUbzSel->voiceReq = 0;
    Voice_PlayWithSubtitle(gUbzSel->subtitles, 0x8765, gUbzSel->voiceLine);
    gUbzSel->voicePrev = gUbzSel->voiceReq;
}


void UbzSel_Input(s32 *result) {
    char name[64];
    s32 up = gPad[0].gameRepeat & 8;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 cancel = gPad[0].gamePressed & 0x400;
    s32 down = gPad[0].gameRepeat & 4;

    if (gUbzSel->flash[0].flags & 2) {
        if (!(gUbzSel->flags & 4)) {
            UbzSel_ClipGoto(0, 0, "fl_on_start");
            gUbzSel->flags |= 4;
        }
        switch (gUbzSel->step) {
        case 0:
            if (up) {
                UbzSel_ClipGoto(0, 0, "fl_off_start");
                if (--gUbzSel->cursor[gUbzSel->step] < 0) {
                    gUbzSel->cursor[gUbzSel->step] = 5 - 1;
                }
                UbzSel_ClipGoto(0, 0, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
                gUbzSel->idle = 0;
            } else if (down) {
                UbzSel_ClipGoto(0, 0, "fl_off_start");
                if (++gUbzSel->cursor[gUbzSel->step] >= 5) {
                    gUbzSel->cursor[gUbzSel->step] = 0;
                }
                UbzSel_ClipGoto(0, 0, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
                gUbzSel->idle = 0;
            } else if (ok) {
                UbzSel_ClipGoto(0, 0, "fl_rank_out");
                sprintf(name, "fl_menu%d_in", gUbzSel->cursor[gUbzSel->step]);
                Flash_GotoLabel(&gUbzSel->flash[0], name, 1);
                gUbzSel->step = 1;
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
                gUbzSel->idle = 0;
            } else if (cancel) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                *result = 0;
                Flash_GotoLabel(&gUbzSel->flash[0], "fl_menu_cansel", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
                gUbzSel->idle = 0;
            } else {
                gUbzSel->idle++;
                if (gUbzSel->idle == 0x708) {
                    gUbzSel->voiceReq = 2;
                    gUbzSel->idle = 0;
                }
            }
            break;
        case 1:
            if (ok) {
                gUbzSel->flags |= 1;
                gUbzSel->flags |= 2;
                gUbzSel->timer = 15;
                ((NProgress * __ptr32 __uptr )gProgress)->ubChoice = gUbzSel->cursor[0];
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (cancel) {
                gUbzSel->step = 0;
                UbzSel_ClipGoto(0, 0, "fl_rank_in");
                sprintf(name, "fl_menu%d_cansel", gUbzSel->cursor[gUbzSel->step]);
                Flash_GotoLabel(&gUbzSel->flash[0], name, 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            }
            break;
        }
    }
}


void UbzSel_ClipGoto(s32 movie, s32 step, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gUbzSel->flash[movie];

    sprintf(name, "mc_window_plate%02d", gUbzSel->cursor[step] + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}





s32 UbzSel_Run(void) {
    s32 result = 1;

    UbzSel_Init();
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        UbzSel_Update();
        UbzSel_UpdateVoice();
        UbzSel_Draw();
        ColorFade_Draw();

        UltimateDeckList list = {0};
        s32 row;

        list.active = gUbzSel->step == 0;
        list.selection = gUbzSel->cursor[0];
        list.playerPlace = 0;
        for (row = 0; row < 5; ++row) {
            list.item[row] = gSaveData->course[row].cleared;
            list.detail[row] = gSaveData->course[row].score * 100;
        }
        list.phase = gUbzSel->step;
        if (Voice_GetStat(0) != 5) list.speech = 1 + gUbzSel->voiceLine;
        if (!list.active) {
            NCourse * __ptr32 __uptr course = &gUbzSel->course[list.selection];
            list.bestRank = gSaveData->course[list.selection].rank;
            for (row = 0; row < 3; ++row) list.time[row] = gSaveData->course[list.selection].time[row];
            for (row = 0; row < 8; ++row) {
                NFoe * __ptr32 __uptr foe = &gUbzSel->foe[course->foe[row]];
                if (foe->chara == 999) break;
                list.foes[list.foeCount] = foe->chara;
                list.foeCostumes[list.foeCount++] = foe->color;
            }
        }
        Port_UltimateDeckList(&list);
        Port_UltimateDeckPublish(ULTIMATE_DISC_COURSES, gColorFade.a);

        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gUbzSel->flags & 8) && (gUbzSel->flash[0].flags & 2)) {
                gUbzSel->flags |= 8;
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
        if (gUbzSel->flags & 2) {
            if (gUbzSel->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gUbzSel->voiceReq == 0) {
            UbzSel_Input(&result);
        }
    }
    if (result) {
        UbzSel_SetupBattle();
    }

    Port_UltimateDeckPublish(ULTIMATE_DECK_NONE, 0);
    Port_UltimateDeckList(0);

    UbzSel_Term();
    Dma_ResetBuffers();
    return result;
}
