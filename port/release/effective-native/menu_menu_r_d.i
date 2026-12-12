# 1 "/tmp/bt3/src/menu/menu_r_d.c"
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
# 1 "/tmp/bt3/src/menu/menu_r_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_r_d.c" 2
# 1 "include/menu/menu_r.h" 1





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
# 7 "include/menu/menu_r.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 32 "include/menu/menu_r.h"
extern s32 Rand_Libc(void);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
extern void TextBox_SetSpacing(MTextBox *box, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void IconWin_SetIcon(s32 icon);
extern void Voice_StopWithLip(void);
extern void Dialog_SetMsg(s32 idx);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_Start(s32 kind);
extern s32 Dialog_IsClosed(void);
extern void Save_AddItem(s32 idx);
# 77 "include/menu/menu_r.h"
typedef struct SimRun {
                       s32 level;
                       s32 stat[4];
                       s32 unk14;
                       s32 item[3];
                       s32 itemHead;
                       s32 turn;

                       s32 unk2C;
                       s32 wait;
                       s32 off;
} SimRun;


typedef struct SimProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x440];
                s32 chara;
                u8 unk460[0x1E4];
                s32 teamSize;
                s32 dpRule;
                SimRun run;
} SimProgress;




typedef struct SimRankRec {
               s32 chara;
               s32 score;
               u8 cleared;
               u8 unk9[3];
} SimRankRec;

typedef struct SimSave {
                 u8 unk0[0x210];
                 SimRankRec rank[10];
                 u8 simCleared;
                 u8 unk289[0x3028 - 0x289];
                 s32 money;
} SimSave;


extern void * __ptr32 __uptr gSaveData;




typedef struct SimDay SimDay;

extern SimDay * __ptr32 __uptr gSimDay;
extern s32 (* __ptr32 __uptr gSimEvent[37])(SimDay *day);


extern s32 UbScore_Fill(s32 kind, void *score, s32 *pages);
extern void UbScore_CalcPoints(void *price, void *score);
extern s32 UbScore_CalcRank(s32 kind, void *score);
extern s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate);
extern s32 UbScore_CountLine(void *score, s32 isBonus, s32 index, s32 step);
extern s32 UbScore_ConvertStep(void *score, s32 step);
extern void UbScore_SetPage(void *score, s32 page);
extern void UbScore_PlateGoto(MFlash *flash, s32 plate, s32 on);
extern void UbScore_AddRanking(s32 score, s32 chara, s32 cleared);
extern s32 UbScore_GetRewardItem(s32 idx);

s32 SimEvent_Run(SimDay *day, u32 event);



typedef struct SimScoreLine {
               s32 value;
               s32 remain;
               s32 points;
} SimScoreLine;


typedef struct SimScore {
                s32 total;
                s32 count;
                s32 convert;
                s32 unkC;
                SimScoreLine line[4];
                SimScoreLine bonus[48];
                s32 shown[3];
                s32 lineCount;
                s32 bonusCount;
                u32 ticks;
                s16 hours;
                s16 minutes;
                s16 seconds;
                s16 unk29E[3];
                s32 rank;
} SimScore;




typedef struct SimResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                s32 unk8;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr itemText;
                MTextBox box[6];
                MTextBox itemBox;
                void * __ptr32 __uptr bonusTbl;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[49];
                s32 flags;
                s32 pick[20];
                s32 timer;
                s32 unk53C[2];
                s32 state;
                s32 talk;
                s32 talkLast;
                s32 skip;
                s32 voiceLine;
                s32 unk558;
                s32 blink;
                s32 mouth;
                s32 pageMax;
                s32 page;
                s32 outcome;
                s32 cleared;
                s32 gotItem;
                u8 pageShown;
                u8 unk579[3];
                SimScore score;
                s32 counting;
                s32 step;
} SimResult;
# 231 "include/menu/menu_r.h"
extern SimResult * __ptr32 __uptr gSimResult;

void SimResult_YesNoGoto(char *label);
void SimResult_Init(s32 section);
void SimResult_Term(void);
void SimResult_Draw(void);
void SimResult_Update(void);
void SimResult_UpdateTalk(void);
void SimResult_Input(s32 *result);
s32 SimResult_Run(s32 section);
# 252 "include/menu/menu_r.h"
typedef struct SimTop {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr faces;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                MTextBox box;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[40];
                s32 flags;
                s32 cur[6];
                s32 timer;
                s32 level;
                s32 voiceReq;
                s32 voiceLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 blink;
                s32 mouth;
                s32 idle;
                s32 starTimer;
                s32 starFrame;
                s32 top;
                s32 cursor;
                s32 page;
                s32 iconFrame;
} SimTop;
# 290 "include/menu/menu_r.h"
extern SimTop * __ptr32 __uptr gSimTop;
extern s32 gSimTopFaceTex[5];
extern const s32 gSimTopPlateVoice[3];
extern const s32 gSimTopIdleVoice[2];

void SimTop_ShowStar(char *parent, s32 on);
void SimTop_Init(s32 section);
void SimTop_Term(void);
void SimTop_Draw(void);
void SimTop_Update(void);
void SimTop_UpdateVoice(void);
void SimTop_Input(s32 *result);
void SimTop_ClipGoto(s32 movie, s32 level, char *label);
s32 SimTop_Run(s32 section);
# 3 "/tmp/bt3/src/menu/menu_r_d.c" 2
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
# 4 "/tmp/bt3/src/menu/menu_r_d.c" 2
# 1 "port/include/sim_dragon_view.h" 1



enum SimDragonScreen {
    SIM_DRAGON_HIDDEN,
    SIM_DRAGON_BOARD,
    SIM_DRAGON_TRAINING,
    SIM_DRAGON_EVENT,
    SIM_DRAGON_MENU,
    SIM_DRAGON_ITEMS,
    SIM_DRAGON_CONFIRM,
    SIM_DRAGON_HUB,
    SIM_DRAGON_RESULT,
    SIM_DRAGON_ROUND
};

typedef struct SimDragonView {
    int screen;
    int selected;
    unsigned disabled;
    int fighter;
    int costume;
    int round;
    int day;
    int daysPerRound, campaign;
    int health;
    int attack;
    int defense;
    int points;
    int items;
    int line, choice, waitKey, face, hasFace, guest3d, levelUp;
    char message[512];
    char carried[3][96];
    int opponent;
    int limit, changeKind, changeAmount;
    int healthPreview;
    int minHealthChange;
    int maxHealthChange;
    struct {
        int state,outcome,page,pages,rank,seconds,rows,values[3],bonusId[3],points[3],money,convert,speech;
        char names[3][112],item[112];
    } result;
} SimDragonView;




void Port_DragonHub(int);
int Port_DragonHasSave(void), Port_DragonLevel(void), Port_DragonOpponent(void);
void Port_DragonMode(int), Port_DragonEnter(void*,void*);
int Port_DragonTrain(int,int*);
void Port_DragonBattleResult(int,int,int);
void Port_SimDragonPublish(const SimDragonView *view);
# 5 "/tmp/bt3/src/menu/menu_r_d.c" 2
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
# 6 "/tmp/bt3/src/menu/menu_r_d.c" 2
# 19 "/tmp/bt3/src/menu/menu_r_d.c"
SimTop * __ptr32 __uptr gSimTop = 0;


s32 gSimTopFaceTex[5] = { 20, 22, 23, 24, 25 };


const s32 gSimTopUnused[1] = { 26 };

const s32 gSimTopPlateVoice[3] = { 1, 2, 3 };

const s32 gSimTopIdleVoice[2] = { 4, 5 };


void SimTop_ShowStar(char *parent, s32 on) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &gSimTop->flash[0];

    Flash_FindLabel(flash, parent, "mc_icon_star", &ref);
    if (on) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
}





void SimTop_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gSimTop = Heap_Alloc(sizeof(SimTop), 0x20, 0, 2);
    memset(gSimTop, 0, sizeof(SimTop));
    gSimTop->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gSimTop->res = Sprite_Unpack(gSimTop->pack, 0, 0);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[4] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimTop->bg = res;

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[5] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimTop->tex[32] = ((res)->tex + (5) * 0x40);
    gSimTop->tex[33] = ((res)->tex + (6) * 0x40);
    gSimTop->tex[34] = ((res)->tex + (8) * 0x40);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[2] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimTop->tex[20] = 0;
    gSimTop->tex[22] = 0;
    gSimTop->tex[23] = 0;
    gSimTop->tex[24] = 0;
    gSimTop->tex[25] = 0;
    gSimTop->tex[26] = 0;
    gSimTop->tex[31] = 0;
    gSimTop->tex[0] = ((res)->tex + (0) * 0x40);
    gSimTop->tex[1] = ((res)->tex + (1) * 0x40);
    gSimTop->tex[11] = ((res)->tex + (2) * 0x40);
    gSimTop->tex[18] = ((res)->tex + (3) * 0x40);
    gSimTop->tex[16] = ((res)->tex + (4) * 0x40);
    gSimTop->tex[15] = ((res)->tex + (5) * 0x40);
    gSimTop->tex[28] = ((res)->tex + (6) * 0x40);
    gSimTop->tex[27] = ((res)->tex + (7) * 0x40);
    gSimTop->tex[30] = ((res)->tex + (8) * 0x40);
    gSimTop->tex[19] = ((res)->tex + (9) * 0x40);
    gSimTop->tex[21] = ((res)->tex + (10) * 0x40);
    gSimTop->tex[13] = ((res)->tex + (11) * 0x40);
    gSimTop->tex[14] = ((res)->tex + (12) * 0x40);
    gSimTop->tex[3] = ((res)->tex + (13) * 0x40);
    gSimTop->tex[2] = ((res)->tex + (14) * 0x40);
    gSimTop->tex[7] = ((res)->tex + (15) * 0x40);
    gSimTop->tex[10] = ((res)->tex + (16) * 0x40);
    gSimTop->tex[9] = ((res)->tex + (17) * 0x40);
    gSimTop->tex[8] = ((res)->tex + (18) * 0x40);
    gSimTop->tex[12] = ((res)->tex + (19) * 0x40);
    gSimTop->tex[17] = ((res)->tex + (20) * 0x40);
    gSimTop->tex[4] = ((res)->tex + (21) * 0x40);
    gSimTop->tex[5] = ((res)->tex + (22) * 0x40);
    gSimTop->tex[6] = ((res)->tex + (23) * 0x40);
    gSimTop->tex[29] = ((res)->tex + (24) * 0x40);
    gSimTop->tex[35] = ((res)->tex + (25) * 0x40);
    gSimTop->tex[36] = ((res)->tex + (26) * 0x40);
    gSimTop->tex[37] = ((res)->tex + (27) * 0x40);
    gSimTop->tex[38] = ((res)->tex + (28) * 0x40);
    gSimTop->tex[39] = ((res)->tex + (29) * 0x40);

    gSimTop->faces = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[7] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->faces) + ((((u32 * __ptr32 __uptr )(gSimTop->faces))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }

    Flash_Create(&gSimTop->flash[0], ((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[1] >> 2) << 2)), gSimTop->tex);
    Flash_Play(&gSimTop->flash[0], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[3] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[6] >> 2) << 2)), res);
    IconWin_Open();

    gSimTop->text = ((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[8] >> 2) << 2));
    gSimTop->subtitles = ((u8 * __ptr32 __uptr )(gSimTop->res) + ((((u32 * __ptr32 __uptr )(gSimTop->res))[9] >> 2) << 2));
    TextBox_Init(&gSimTop->box, gSimTop->text, 0);
    TextBox_SetUnk50(&gSimTop->box, 0);
    TextBox_SetSpacing(&gSimTop->box, 0, 4);

    gSimTop->voiceLine = -1;
    gSimTop->top = 0;
    gSimTop->cursor = 0;
    gSimTop->voiceSkip = 0;

    ((SimProgress * __ptr32 __uptr )gProgress)->run.turn = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.level = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[0] = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[1] = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[2] = 100;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[3] = 0;
    for (i = 0; i < 3; i++) {
        ((SimProgress * __ptr32 __uptr )gProgress)->run.item[i] = -1;
    }
    ((SimProgress * __ptr32 __uptr )gProgress)->run.itemHead = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.wait = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->run.off = 0;
    ((SimProgress * __ptr32 __uptr )gProgress)->teamSize = 1;
    ((SimProgress * __ptr32 __uptr )gProgress)->dpRule = 0;
}


void SimTop_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gSimTop->flash[i]);
    }
    if (gSimTop->res != 0) {
        Heap_Free(gSimTop->res);
        gSimTop->res = 0;
    }
    if (gSimTop != 0) {
        Heap_Free(gSimTop);
        gSimTop = 0;
    }
}


void SimTop_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[0x40];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 x;
    s32 n;
    s32 score;
    s32 star;
    s32 chara;
    MTexRes * __ptr32 __uptr face;

    Sprite_DrawPicture(gSimTop->bg, 0, 0, 0x80);
    flash = &gSimTop->flash[0];
    Flash_FindLabel(flash, "mc_guide_18go", "mc_guide_18go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gSimTop->blink, 0);
    Flash_FindLabel(flash, "mc_guide_18go", "mc_guide_18go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gSimTop->mouth, 0);

    x = gSimTop->iconFrame << 6;
    uv.x0 = x;
    uv.y0 = 0;
    uv.x1 = x + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_icon_play1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    gSimTop->iconFrame ^= 1;

    for (i = 1; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i << 5;
        uv.x1 = 0x200;
        uv.y1 = (i << 5) + 0x20;
        sprintf(name, "mc_sim_plate%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_friend_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_friend_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x20;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_menu_yajirusi_up", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gSimTop->top == 0) {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    }

    uv.x0 = 0x20;
    uv.y0 = 0x20;
    uv.x1 = 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_menu_yajirusi_down", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gSimTop->top == 5) {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    }

    for (i = 0; i < 6; i++) {
        sprintf(name, "mc_senreki_plate%02d", i);
        if (i != 5) {
            n = gSimTop->top + i + 1;
        } else {
            n = gSimTop->cursor + 1;
        }
        uv.x0 = (n % 4) << 6;
        uv.y0 = (n / 4) << 6;
        uv.x1 = ((n % 4) << 6) + 0x40;
        uv.y1 = ((n / 4) << 6) + 0x40;
        Flash_FindLabel(flash, name, "mc_jyuni_suji", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_jyuni_suji_ef", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);

        if (i != 5) {
            chara = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->top + i].chara;
            face = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->faces) + ((((u32 * __ptr32 __uptr )(gSimTop->faces))[chara + 1] >> 2) << 2));
            gSimTop->tex[gSimTopFaceTex[i]] = face->tex;
        } else {
            chara = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->cursor].chara;
            face = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimTop->faces) + ((((u32 * __ptr32 __uptr )(gSimTop->faces))[chara + 1] >> 2) << 2));
            gSimTop->tex[26] = face->tex;
        }
        if (i != 5) {
            score = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->top + i].score;
        } else {
            score = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->cursor].score;
        }
        Num_DrawChild(flash, name, "mc_pt_suji%02d", 0, 9, score * 100, 0x20, 0x20, 0, 0);
        if (i != 5) {
            star = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->top + i].cleared;
        } else {
            star = ((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->cursor].cleared;
        }
        SimTop_ShowStar(name, star);

        uv.x0 = 0;
        uv.y0 = 0;
        uv.x1 = 0x20;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, name, "mc_icon_star", &ref);
        FlashAnim_Sheet(flash, &ref, &gSimTop->starTimer, &gSimTop->starFrame, &uv, 2, 2, 0x80);
    }

    Flash_FindLabel(flash, 0, "mc_setumeikari", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gSimTop->page, &gSimTop->box);
    Flash_FindLabel(flash, 0, "mc_episode_next_2", &ref);
    if (gSimTop->page >= 10) {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    }
    Flash_FindLabel(flash, 0, "mc_episode_next", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, 0);

    for (i = 0; i < 1; i++) {
        Flash_Draw(&gSimTop->flash[i]);
    }
    IconWin_Draw();
}
# 303 "/tmp/bt3/src/menu/menu_r_d.c"
void SimTop_Update(void) {
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (gSimTop->timer > 0) {
        gSimTop->timer--;
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gSimTop->flash[i]);
    }
}


void SimTop_UpdateVoice(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gSimTop->voiceSkip == 0) {
        if (gSimTop->voiceReq == 0) {
            return;
        }
        if (gSimTop->voiceLine != -1 && Voice_GetStat(0) != 5 && gSimTop->voiceReq == gSimTop->voiceLast) {
            if (gPad[0].gamePressed & 0x00000200) {
                Snd_PlaySe(1, 1);
                gSimTop->voiceSkip = 1;
            }
            return;
        }
    } else {
        gSimTop->voiceSkip = 0;
    }
    switch (gSimTop->voiceReq) {
    case 1:
        gSimTop->voiceLine = 0x11;
        break;
    case 2:
        gSimTop->voiceLine = 0x12;
        break;
    case 3:
        gSimTop->voiceLine = 0x13;
        break;
    case 4:
        gSimTop->voiceLine = 0x14;
        break;
    case 5:
        gSimTop->voiceLine = 0x15;
        break;
    }
    gSimTop->voiceReq = 0;
    Voice_PlayWithSubtitle(gSimTop->subtitles, 0x8765, gSimTop->voiceLine);
    gSimTop->voiceLast = gSimTop->voiceReq;
}





static int SimTop_RecordCount(void){
    int n=0;
    while(n<10 && ((SimSave * __ptr32 __uptr )gSaveData)->rank[n].score>0)++n;
    return n;
}

void SimTop_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 0x00000008;
    s32 down = gPad[0].gameRepeat & 0x00000004;
    s32 right = gPad[0].gameRepeat & 0x00000002;
    s32 confirm = gPad[0].gamePressed & 0x00000200;
    s32 cancel = gPad[0].gamePressed & 0x00000400;

    if (!(gSimTop->flash[0].flags & 2)) {
        return;
    }
    if (!(gSimTop->flags & 4)) {
        SimTop_ClipGoto(0, 0, "fl_on_start");
        gSimTop->voiceReq = 1;
        gSimTop->flags |= 4;
    }
    switch (gSimTop->level) {
    case 0:
        if (up) {
            SimTop_ClipGoto(0, 0, "fl_off_start");
            if (--gSimTop->cur[gSimTop->level] < 0) {
                gSimTop->cur[gSimTop->level] = 3 - 1;
            }
            SimTop_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimTop->voiceReq = gSimTopPlateVoice[gSimTop->cur[gSimTop->level]];
            gSimTop->idle = 0;
        } else if (down) {
            SimTop_ClipGoto(0, 0, "fl_off_start");
            if (++gSimTop->cur[gSimTop->level] >= 3) {
                gSimTop->cur[gSimTop->level] = 0;
            }
            SimTop_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimTop->voiceReq = gSimTopPlateVoice[gSimTop->cur[gSimTop->level]];
            gSimTop->idle = 0;
        } else if (confirm) {
            switch (gSimTop->cur[0]) {
            case 0:
                gSimTop->flags |= 1;
                gSimTop->flags |= 2;
                gSimTop->timer = 15;
                break;
            case 1:
                gSimTop->level = 1;
                Flash_GotoLabel(&gSimTop->flash[0], "fl_senreki_plate_in", 1);
                break;
            case 2:
                gSimTop->level = 2;
                gSimTop->page = 0;
                Flash_GotoLabel(&gSimTop->flash[0], "fl_asobikata_plate_in", 1);
                break;
            }
            Voice_StopWithLip();
            Snd_PlaySe(1, 1);
            gSimTop->idle = 0;
        } else if (cancel) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Flash_GotoLabel(&gSimTop->flash[0], "fl_sim_plate_cansel", 1);
            Snd_PlaySe(1, 2);
        } else {
            gSimTop->idle++;
            if (gSimTop->idle == 0xE10) {
                gSimTop->idle = 0;
                gSimTop->voiceReq = gSimTopIdleVoice[Rand_Range(2)];
            }
        }
        break;
    case 1:
        if (up && gSimTop->top != 0) {
            Flash_GotoLabel(&gSimTop->flash[0], "fl_senreki_plate_down", 1);
            gSimTop->top--;
            gSimTop->cursor = gSimTop->top + 5;
            Snd_PlaySe(1, 0);
        } else if (down && gSimTop->top+5 < SimTop_RecordCount()) {
            Flash_GotoLabel(&gSimTop->flash[0], "fl_senreki_plate_up", 1);
            gSimTop->top++;
            gSimTop->cursor = gSimTop->top - 1;
            Snd_PlaySe(1, 0);
        } else if (cancel) {
            gSimTop->level = 0;
            Flash_GotoLabel(&gSimTop->flash[0], "fl_senreki_plate_cansel", 1);
            Snd_PlaySe(1, 2);
        }
        break;
    case 2:
        if (confirm || right) {
            if (gSimTop->page < 10) {
                gSimTop->page++;
            } else {
                gSimTop->level = 0;
                Flash_GotoLabel(&gSimTop->flash[0], "fl_asobikata_plate_cansel", 1);
            }
            Snd_PlaySe(1, 1);
        } else if (cancel) {
            gSimTop->level = 0;
            Flash_GotoLabel(&gSimTop->flash[0], "fl_asobikata_plate_cansel", 1);
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void SimTop_ClipGoto(s32 movie, s32 level, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gSimTop->flash[movie];

    sprintf(name, "mc_sim_plate%02d", gSimTop->cur[level] + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}





s32 SimTop_Run(s32 section) {
    s32 result = 1;

    SimTop_Init(section);
    Port_DragonHub(((SimSave * __ptr32 __uptr )gSaveData)->simCleared);
    int cursor=Port_DragonHasSave()?0:1, page=0, scroll=0, classic=0, release=1;

    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if(!classic){
            SimDragonView view={0};view.screen=SIM_DRAGON_HUB;view.day=page;view.selected=page==2?scroll:cursor;
            Port_SimDragonPublish(&view);
            Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();
            if(release){if(!(gPad[0].gamePressed & 0x00000200))release=0;continue;}
            int keys=gPad[0].gamePressed, repeat=gPad[0].gameRepeat;
            int delta=(repeat&0x00000008)?-1:(repeat&0x00000004)?1:0;
            if(page==0 && delta){Snd_PlaySe(1,0);cursor=(cursor+delta+5)%5;if(cursor==0&&!Port_DragonHasSave())cursor=(cursor+delta+5)%5;}
            if(page==2 && delta){scroll+=delta;if(scroll<0)scroll=0;extern int Port_DragonLastRow(void);if(scroll>Port_DragonLastRow())scroll=Port_DragonLastRow();}
            if(keys&0x00000400){Snd_PlaySe(1,2);if(page){page=0;continue;}result=0;break;}
            if(!(keys&0x00000200))continue;
            if(page==1 || page==2)continue;
            Snd_PlaySe(1,1);
            if(!page && cursor>=3){page=cursor-2;scroll=0;continue;}
            if(!page && cursor==2){classic=1;Port_DragonMode(0);Port_SimDragonPublish(0);continue;}
            if(!page && cursor==1 && Port_DragonHasSave()){page=3;continue;}
            Port_DragonMode(cursor==0?2:1);result=cursor==0?2:1;break;
        }
        SimTop_Update();
        SimTop_UpdateVoice();
        SimTop_Draw();
        {
            Mission100View v={0};
            v.speaker=1;
            if(Voice_GetStat(0)!=5)v.speech=1+gSimTop->voiceLine;
            v.screen=2;v.pages=1;v.count=3;v.row=gSimTop->cur[0];
            v.detail=gSimTop->level;
            if(v.detail==1){
                int available=SimTop_RecordCount()-gSimTop->top;
                v.count=available<5?available:5;v.page=gSimTop->top;v.pages=available>5?2:1;
                for(int i=0;i<v.count;i++){
                    SimRankRec * __ptr32 __uptr rec=&((SimSave * __ptr32 __uptr )gSaveData)->rank[gSimTop->top+i];
                    v.opponents[i]=rec->chara;v.rank[i]=rec->score*100;v.cleared[i]=rec->cleared;
                }
            }else if(v.detail==2){
                v.count=0;v.page=gSimTop->page;
                mission100_line(v.help,sizeof v.help,gSimTop->text,gSimTop->page);
            }
            Port_Mission100Publish(&v);
        }
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gSimTop->flags & 8) && (gSimTop->flash[0].flags & 2)) {
                gSimTop->flags |= 8;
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
        if (gSimTop->flags & 2) {
            if (gSimTop->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gSimTop->voiceReq == 0) {
            SimTop_Input(&result);
        }
    }
    Port_SimDragonPublish(0);
    Port_Mission100Publish(0);
    SimTop_Term();
    Dma_ResetBuffers();
    return result;
}
