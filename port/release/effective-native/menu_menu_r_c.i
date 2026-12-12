# 1 "/tmp/bt3/src/menu/menu_r_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_r_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_r_c.c" 2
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
# 3 "/tmp/bt3/src/menu/menu_r_c.c" 2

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
# 5 "/tmp/bt3/src/menu/menu_r_c.c" 2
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
# 6 "/tmp/bt3/src/menu/menu_r_c.c" 2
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
# 7 "/tmp/bt3/src/menu/menu_r_c.c" 2


SimResult * __ptr32 __uptr gSimResult = 0;
# 19 "/tmp/bt3/src/menu/menu_r_c.c"
void SimResult_YesNoGoto(char *label) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = &gSimResult->flash[0];

    sprintf(name, "mc_yes_no_text%02d", gSimResult->pick[4] + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}






void SimResult_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gSimResult = Heap_Alloc(sizeof(SimResult), 0x20, 0, 2);
    memset(gSimResult, 0, sizeof(SimResult));
    gSimResult->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gSimResult->res = Sprite_Unpack(gSimResult->pack, 0, 0);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[6] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimResult->bg = res;

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[7] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimResult->tex[46] = ((res)->tex + (5) * 0x40);
    gSimResult->tex[47] = ((res)->tex + (6) * 0x40);
    gSimResult->tex[48] = ((res)->tex + (8) * 0x40);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[4] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gSimResult->tex[0] = ((res)->tex + (1) * 0x40);
    gSimResult->tex[3] = ((res)->tex + (2) * 0x40);
    gSimResult->tex[2] = ((res)->tex + (4) * 0x40);
    gSimResult->tex[1] = ((res)->tex + (5) * 0x40);
    gSimResult->tex[29] = ((res)->tex + (6) * 0x40);
    gSimResult->tex[21] = ((res)->tex + (7) * 0x40);
    gSimResult->tex[18] = ((res)->tex + (8) * 0x40);
    gSimResult->tex[39] = ((res)->tex + (9) * 0x40);
    gSimResult->tex[38] = ((res)->tex + (10) * 0x40);
    gSimResult->tex[40] = ((res)->tex + (11) * 0x40);
    gSimResult->tex[37] = ((res)->tex + (12) * 0x40);
    gSimResult->tex[34] = ((res)->tex + (13) * 0x40);
    gSimResult->tex[35] = ((res)->tex + (14) * 0x40);
    gSimResult->tex[32] = ((res)->tex + (15) * 0x40);
    gSimResult->tex[31] = ((res)->tex + (16) * 0x40);
    gSimResult->tex[33] = ((res)->tex + (17) * 0x40);
    gSimResult->tex[17] = ((res)->tex + (19) * 0x40);
    gSimResult->tex[25] = ((res)->tex + (20) * 0x40);
    gSimResult->tex[26] = ((res)->tex + (21) * 0x40);
    gSimResult->tex[20] = ((res)->tex + (22) * 0x40);
    gSimResult->tex[28] = ((res)->tex + (23) * 0x40);
    gSimResult->tex[16] = ((res)->tex + (25) * 0x40);
    gSimResult->tex[23] = ((res)->tex + (26) * 0x40);
    gSimResult->tex[5] = ((res)->tex + (27) * 0x40);
    gSimResult->tex[4] = ((res)->tex + (28) * 0x40);
    gSimResult->tex[19] = ((res)->tex + (29) * 0x40);
    gSimResult->tex[27] = ((res)->tex + (30) * 0x40);
    gSimResult->tex[6] = ((res)->tex + (31) * 0x40);
    gSimResult->tex[7] = ((res)->tex + (32) * 0x40);
    gSimResult->tex[11] = ((res)->tex + (33) * 0x40);
    gSimResult->tex[15] = ((res)->tex + (34) * 0x40);
    gSimResult->tex[14] = ((res)->tex + (35) * 0x40);
    gSimResult->tex[8] = ((res)->tex + (36) * 0x40);
    gSimResult->tex[10] = ((res)->tex + (37) * 0x40);
    gSimResult->tex[9] = ((res)->tex + (38) * 0x40);
    gSimResult->tex[24] = ((res)->tex + (39) * 0x40);
    gSimResult->tex[43] = ((res)->tex + (40) * 0x40);
    gSimResult->tex[44] = ((res)->tex + (41) * 0x40);
    gSimResult->tex[45] = ((res)->tex + (42) * 0x40);
    gSimResult->tex[30] = ((res)->tex + (43) * 0x40);
    gSimResult->tex[12] = 0;
    gSimResult->tex[13] = 0;
    gSimResult->tex[22] = 0;
    gSimResult->tex[36] = 0;
    gSimResult->tex[41] = 0;
    gSimResult->tex[42] = 0;

    Flash_Create(&gSimResult->flash[0], ((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[3] >> 2) << 2)), gSimResult->tex);
    Flash_Play(&gSimResult->flash[0], 1);
    gSimResult->blink = Rand_Libc() % 32;

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[8] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[9] >> 2) << 2)), res);
    IconWin_Open();
    IconWin_SetIcon(0);

    gSimResult->text = ((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[12] >> 2) << 2));
    gSimResult->subtitles = ((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[11] >> 2) << 2));
    gSimResult->itemText = ((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[14] >> 2) << 2));
    for (i = 0; i < 6; i++) {
        TextBox_Init(&gSimResult->box[i], gSimResult->text, 0);
        TextBox_SetUnk50(&gSimResult->box[i], 0);
    }
    TextBox_Init(&gSimResult->itemBox, gSimResult->itemText, 0);
    TextBox_SetUnk50(&gSimResult->itemBox, 0);
    TextBox_SetLineOffsets(&gSimResult->itemBox, 12, 0, 0, 0, 0);
    gSimResult->bonusTbl = ((u8 * __ptr32 __uptr )(gSimResult->res) + ((((u32 * __ptr32 __uptr )(gSimResult->res))[13] >> 2) << 2));

    gSimResult->voiceLine = -1;
    gSimResult->page = 0;
    gSimResult->timer = 15;
    gSimResult->pageShown = 0;
    gSimResult->counting = 0;
    gSimResult->step = 0;
    gSimResult->skip = 0;
    gSimResult->gotItem = 0;
    gSimResult->outcome = UbScore_Fill(0, &gSimResult->score, &gSimResult->pageMax);
    UbScore_CalcPoints(gSimResult->bonusTbl, &gSimResult->score);
    UbScore_CalcRank(0, &gSimResult->score);
    int campaign=Port_DragonLevel();
    extern void Port_DragonEndFight(void);
    Port_DragonEndFight();
    if (campaign && gSimResult->outcome == 0) {
        SimScore earned = gSimResult->score;
        earned.total = ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[3];
        for (int row = 0; row < earned.lineCount; ++row)
            while (!UbScore_CountLine(&earned, 0, row, 9999)) {}
        for (int bonus = 0; bonus < earned.bonusCount; ++bonus)
            while (!UbScore_CountLine(&earned, 1, bonus, 9999)) {}
        Port_DragonBattleResult(1, campaign == 100, earned.total);
    }
    if (campaign ? (campaign==100 && gSimResult->outcome==0) : ((SimProgress * __ptr32 __uptr )gProgress)->run.turn >= 0x45) {
        gSimResult->cleared = 1;
        if (!campaign && !((SimSave * __ptr32 __uptr )gSaveData)->simCleared) {
            ((SimSave * __ptr32 __uptr )gSaveData)->simCleared = 1;
            gSimResult->gotItem = 1;
            Save_AddItem(UbScore_GetRewardItem(0));
        }
    } else {
        gSimResult->cleared = 0;
    }
    gSimResult->score.total = ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[3];
    {
        s32 bgm[7] = { 4, 1, 2, 0, 6, 4, 8 };
        s32 span = 10;

        Bgm_Play(bgm[((SimProgress * __ptr32 __uptr )gProgress)->run.turn / span] + 0x10B16);
    }
}


void SimResult_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gSimResult->flash[i]);
    }
    if (gSimResult->res != 0) {
        Heap_Free(gSimResult->res);
        gSimResult->res = 0;
    }
    if (gSimResult != 0) {
        Heap_Free(gSimResult);
        gSimResult = 0;
    }
}


void SimResult_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[0x40];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 x;

    Sprite_DrawPicture(gSimResult->bg, 0, 0, 0x80);
    flash = &gSimResult->flash[0];
    Flash_FindLabel(flash, "mc_guide_18go", "mc_guide_18go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gSimResult->blink, 0);
    Flash_FindLabel(flash, "mc_guide_18go", "mc_guide_18go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gSimResult->mouth, 0);

    if (gSimResult->outcome == 0) {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x141, &gSimResult->box[3]);
        Flash_FindLabel(flash, 0, "mc_day_text_kari", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x141, &gSimResult->box[4]);
    } else {
        Flash_FindLabel(flash, "mc_window_plate01", "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x142, &gSimResult->box[3]);
        Flash_FindLabel(flash, 0, "mc_day_text_kari", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, 0x142, &gSimResult->box[4]);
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
    if (gSimResult->page == 0) {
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
    if (gSimResult->score.bonusCount != 0 && gSimResult->page < gSimResult->pageMax) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    for (i = 0; i < gSimResult->score.lineCount; i++) {
        sprintf(name, "mc_point_plate%02d", i + 1);
        Num_DrawChild(flash, name, "mc_percent_suji%02d", 0, 5, gSimResult->score.line[i].value, 0x20, 0x20, 0, 0);
        Num_DrawChild(flash, name, "mc_pt_suji%02d", 0, 6, gSimResult->score.line[i].points * 100, 0x20, 0x20, 0, 0);
    }

    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_bonus_plate%02d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (gSimResult->page * 3 + i - 3 >= gSimResult->score.bonusCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_bonus_karisize", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, gSimResult->score.bonus[gSimResult->score.shown[i]].value + 0x20,
                               &gSimResult->box[i]);
            sprintf(name, "mc_bonus_plate%02d", i + 1);
            Num_DrawChild(flash, name, "mc_point_suji%02d", 0, 5,
                          gSimResult->score.bonus[gSimResult->score.shown[i]].points * 100, 0x20, 0x20, 0, 0);
        }
    }

    for (i = 1; i < 4; i++) {
        uv.x0 = 0;
        uv.y0 = i << 5;
        uv.x1 = 0x100;
        uv.y1 = (i << 5) + 0x20;
        sprintf(name, "mc_point_plate%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_bonus_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_pt_percent", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    Num_Draw(flash, "mc_time_suji%02d", 4, 2, gSimResult->score.hours, 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 2, 2, gSimResult->score.minutes, 0x20, 0x20, 1);
    Num_Draw(flash, "mc_time_suji%02d", 0, 2, gSimResult->score.seconds, 0x20, 0x20, 1);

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

    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    sprintf(name, "mc_yes_no_text%02d", 2);
    Flash_FindLabel(flash, name, "mc_yes_no_text_on", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, name, "mc_yes_no_text_off", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Flash_FindLabel(flash, 0, "mc_sim_text_kari", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, 0xF, &gSimResult->box[5]);

    uv.x0 = 0;
    uv.y0 = 0x40;
    uv.x1 = 0x200;
    uv.y1 = 0x80;
    Flash_FindLabel(flash, 0, "mc_clear_text01", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    uv.x0 = 0;
    uv.y0 = 0x80;
    uv.x1 = 0x200;
    uv.y1 = 0xC0;
    Flash_FindLabel(flash, 0, "mc_clear_text02", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    uv.x0 = 0;
    uv.y0 = 0x40;
    uv.x1 = 0x200;
    uv.y1 = 0x80;
    Flash_FindLabel(flash, 0, "mc_clear_text01", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Num_Draw(flash, "mc_henkan_suji%02d", 0, 6, gSimResult->score.convert, 0x20, 0x20, 0);

    uv.x0 = 0;
    uv.y0 = 0x40;
    uv.x1 = 0x100;
    uv.y1 = 0x60;
    Flash_FindLabel(flash, 0, "mc_time_text03", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Num_Draw(flash, "mc_zpoint_suji%02d", 0, 9, ((SimSave * __ptr32 __uptr )gSaveData)->money, 0x20, 0x20, 0);

    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_time_text02", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Num_Draw(flash, "mc_score_suji%02d", 0, 9, gSimResult->score.total * 100, 0x20, 0x20, 0);

    x = gSimResult->score.rank << 6;
    uv.x0 = x;
    uv.y0 = 0;
    uv.x1 = x + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_rankmoji_anime", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    if (gSimResult->gotItem) {
        s32 line = UbScore_GetRewardItem(0);

        Flash_FindLabel(flash, "mc_item_plate00", "mc_item_text_kari", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, line, &gSimResult->itemBox);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gSimResult->flash[i]);
    }
    IconWin_Draw();
}


void SimResult_Update(void) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash;
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    flash = &gSimResult->flash[0];
    if (gSimResult->timer > 0) {
        gSimResult->timer--;
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gSimResult->flash[i]);
    }
    if (gSimResult->flash[0].trig & 1) {
        if (gSimResult->outcome == 2) {
            gSimResult->flags |= 1;
            gSimResult->flags |= 2;
            gSimResult->timer = 15;
            gSimResult->state = 9;
        } else if (gSimResult->state == 0) {
            Flash_GotoLabel(flash, "fl_hyouka_menu_in", 1);
            gSimResult->state = 1;
        }
    }
    if (gSimResult->flash[0].trig & 4) {
        if (gSimResult->state == 1) {
            gSimResult->counting = 1;
        }
        UbScore_SetPage(&gSimResult->score, gSimResult->page);
    }
    if (gSimResult->flash[0].trig & 8) {
        switch (gSimResult->state) {
        case 0:
            if (gSimResult->outcome == 0) {
                Flash_FindLabel(flash, 0, "mc_win_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
            } else {
                Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_start");
            }
            break;
        case 4:
            Flash_GotoLabel(flash, "fl_zokkou_in", 1);
            SimResult_YesNoGoto("fl_on_start");
            break;
        case 3:
            Flash_GotoLabel(flash, "fl_gameover_in", 1);
            gSimResult->score.total = 0;
            break;
        case 5:
            Flash_GotoLabel(flash, "fl_syugyo_in", 1);
            break;
        case 7:
            Flash_GotoLabel(flash, "fl_zpoint_in", 1);
            break;
        case 6:
            Flash_GotoLabel(flash, "fl_gameclear_in", 1);
            break;
        case 8:
            Flash_GotoLabel(flash, "fl_itemget_in", 1);
            if (((SimProgress * __ptr32 __uptr )gProgress)->chara == 0x66) {
                gSimResult->talk = 0x15;
            } else {
                gSimResult->talk = 0x14;
            }
            break;
        case 1:
        case 2:
            break;
        }
    }
    if (gSimResult->pageShown && gSimResult->timer == 0) {
        if (gSimResult->page < gSimResult->pageMax) {
            if (gSimResult->page == 0) {
                Flash_GotoLabel(flash, "fl_battlebonus_in", 1);
            } else {
                Flash_GotoLabel(flash, "fl_battlebonus_out_in", 1);
            }
            gSimResult->page++;
        } else {
            if (gSimResult->page == 0) {
                Flash_GotoLabel(flash, "fl_hyouka_rank_in", 1);
            } else {
                Flash_GotoLabel(flash, "fl_rank_in", 1);
            }
            Snd_PlaySe(2, 0x13);
        }
        gSimResult->pageShown = 0;
    }
}


void SimResult_UpdateTalk(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gSimResult->skip == 0) {
        if (gSimResult->talk == 0) {
            return;
        }
        if (gSimResult->voiceLine != -1 && Voice_GetStat(0) != 5 &&
            gSimResult->talk == gSimResult->talkLast) {
            if (gPad[0].gamePressed & 0x200) {
                Snd_PlaySe(1, 1);
                gSimResult->skip = 1;
            }
            return;
        }
    } else {
        gSimResult->skip = 0;
    }
    switch (gSimResult->talk) {
    case 1:
        gSimResult->voiceLine = 0x1F;
        break;
    case 2:
        gSimResult->voiceLine = 0x20;
        break;
    case 3:
        gSimResult->voiceLine = 0x21;
        break;
    case 4:
        gSimResult->voiceLine = 0x22;
        break;
    case 5:
        gSimResult->voiceLine = 0x23;
        break;
    case 6:
        gSimResult->voiceLine = 0x24;
        break;
    case 7:
        gSimResult->voiceLine = 0x25;
        break;
    case 8:
        gSimResult->voiceLine = 0x26;
        break;
    case 9:
        gSimResult->voiceLine = 0x27;
        break;
    case 10:
        gSimResult->voiceLine = 0x28;
        break;
    case 11:
        gSimResult->voiceLine = 0x29;
        break;
    case 12:
        gSimResult->voiceLine = 0x2A;
        gSimResult->talk = 14;
        break;
    case 13:
        gSimResult->voiceLine = 0x2B;
        gSimResult->talk = 14;
        break;
    case 14:
        ColorFade_StartOut(0, 0, 0, 0x14);
        gSimResult->talk = 0;
        return;
    case 15:
        gSimResult->voiceLine = 0x2C;
        break;
    case 16:
        gSimResult->voiceLine = 0x2D;
        break;
    case 17:
        gSimResult->voiceLine = 0x2E;
        break;
    case 18:
        gSimResult->voiceLine = 0x2F;
        break;
    case 19:
        gSimResult->voiceLine = 0x30;
        break;
    case 20:
        gSimResult->voiceLine = 0x31;
        break;
    case 21:
        gSimResult->voiceLine = 0x32;
        break;
    }
    if (gSimResult->talk != 14) {
        gSimResult->talk = 0;
    }
    Voice_PlayWithSubtitle(gSimResult->subtitles, 0x8765, gSimResult->voiceLine);
    gSimResult->talkLast = gSimResult->talk;
}





void SimResult_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 8;
    s32 down = gPad[0].gameRepeat & 4;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 i;
    s32 idx;
    s32 kind;
    s32 rows;

    if (!(gSimResult->flash[0].flags & 2)) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (!(gSimResult->flags & 4)) {
        gSimResult->flags |= 4;
    }
    switch (gSimResult->state) {
    case 1:
        if (gSimResult->counting) {
            idx = gSimResult->page != 0;
            if (UbScore_CountLine(&gSimResult->score, idx, gSimResult->step - idx * gSimResult->score.lineCount, 15)) {
                gSimResult->step++;
                if ((idx && (rows = 3, gSimResult->step % rows == 0)) ||
                    (!idx && gSimResult->step % gSimResult->score.lineCount == 0) ||
                    gSimResult->step == gSimResult->score.bonusCount + gSimResult->score.lineCount) {
                    gSimResult->counting = 0;
                    gSimResult->pageShown = 1;
                }
            }
        }
        if (ok) {
            for (i = 0; i < gSimResult->score.bonusCount + gSimResult->score.lineCount; i++) {
                idx = 0;
                kind = 0;
                if (i < gSimResult->score.lineCount) {
                    kind = 0;
                    idx = i;
                } else {
                    kind = 1;
                    idx = i - gSimResult->score.lineCount;
                }
                while (!UbScore_CountLine(&gSimResult->score, kind, idx, 9999)) {
                }
            }
            gSimResult->pageShown = 1;
            gSimResult->page = gSimResult->pageMax;
            gSimResult->step = gSimResult->score.bonusCount + gSimResult->score.lineCount;
            gSimResult->page = gSimResult->pageMax;
            UbScore_SetPage(&gSimResult->score, gSimResult->page);
        }
        if (gSimResult->pageShown) {
            if (gSimResult->page < gSimResult->pageMax) {
                if (gSimResult->page == 0) {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_battlebonus_in", 1);
                } else {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_battlebonus_out_in", 1);
                }
                gSimResult->page++;
            } else {
                if (gSimResult->page == 0) {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_hyouka_rank_in", 1);
                } else {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_rank_in", 1);
                }
                if (gSimResult->outcome == 0) {
                    if (((SimProgress * __ptr32 __uptr )gProgress)->chara == 0x66) {
                        gSimResult->talk = 4;
                    } else if (gSimResult->score.rank == 4) {
                        gSimResult->talk = 1;
                    } else {
                        gSimResult->talk = Rand_Libc() % 2 + 2;
                    }
                } else {
                    if (((SimProgress * __ptr32 __uptr )gProgress)->chara == 0x66) {
                        gSimResult->talk = 7;
                    } else {
                        gSimResult->talk = Rand_Libc() % 2 + 5;
                    }
                }
            }
            gSimResult->pageShown = 0;
        }
        if (gSimResult->step == gSimResult->score.bonusCount + gSimResult->score.lineCount) {
            gSimResult->state = 2;
        }
        break;
    case 2:
        if (up) {
            if (gSimResult->page > 0) {
                gSimResult->page--;
                if (gSimResult->page != 0) {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_battle_cansel_in", 1);
                } else {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_battlebonus_cancel", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (down) {
            if (gSimResult->page < gSimResult->pageMax) {
                gSimResult->page++;
                if (gSimResult->page == 0) {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_hyouka_cansel", 1);
                } else {
                    Flash_GotoLabel(&gSimResult->flash[0], "fl_battle_cansel_in", 1);
                }
                Snd_PlaySe(1, 0);
            }
        } else if (ok) {
            if (gSimResult->outcome == 0) {
                if (gSimResult->cleared) {
                    gSimResult->state = 6;
                    if (((SimProgress * __ptr32 __uptr )gProgress)->chara == 0x66) {
                        gSimResult->talk = 0x13;
                    } else {
                        gSimResult->talk = Rand_Range(2) + 0x11;
                    }
                } else {
                    gSimResult->state = 4;
                    if (((SimProgress * __ptr32 __uptr )gProgress)->chara == 0x66) {
                        gSimResult->talk = 11;
                    } else {
                        gSimResult->talk = Rand_Range(3) + 8;
                    }
                }
            } else {
                gSimResult->state = 3;
            }
            if (gSimResult->page == 0) {
                Flash_GotoLabel(&gSimResult->flash[0], "fl_hyoukakarazpoint_trig", 1);
            } else {
                Flash_GotoLabel(&gSimResult->flash[0], "fl_zpoint_trig", 1);
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        if (ok) {
            Flash_GotoLabel(&gSimResult->flash[0], "fl_gameover_out", 1);
            gSimResult->flags |= 1;
            gSimResult->flags |= 2;
            gSimResult->timer = 15;
            Snd_PlaySe(1, 1);
        }
        break;
    case 4:
        if (up) {
            if (gSimResult->pick[gSimResult->state] != 0) {
                SimResult_YesNoGoto("fl_off_start");
                gSimResult->pick[gSimResult->state] = 0;
                SimResult_YesNoGoto("fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (down) {
            if (gSimResult->pick[gSimResult->state] == 0) {
                SimResult_YesNoGoto("fl_off_start");
                gSimResult->pick[gSimResult->state] = 1;
                SimResult_YesNoGoto("fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (ok) {
            if (gSimResult->pick[gSimResult->state] == 0) {
                *result = 0;
                gSimResult->talk = Rand_Range(2) + 12;
                ((SimProgress * __ptr32 __uptr )gProgress)->run.stat[3] = gSimResult->score.total;
            } else {
                Flash_GotoLabel(&gSimResult->flash[0], "fl_zokkou_out", 1);
                gSimResult->state = 5;
                gSimResult->talk = Rand_Range(2) + 15;
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 5:
        if (ok) {
            Flash_GotoLabel(&gSimResult->flash[0], "fl_syugyo_out", 1);
            gSimResult->state = 7;
            gSimResult->step = 0;
            gSimResult->timer = 60;
            Snd_PlaySe(1, 1);
        }
        break;
    case 6:
        if (ok) {
            Flash_GotoLabel(&gSimResult->flash[0], "fl_gameclear_out", 1);
            gSimResult->state = 7;
            gSimResult->step = 0;
            gSimResult->timer = 60;
            Snd_PlaySe(1, 1);
        }
        break;
    case 7:
        switch (gSimResult->step) {
        case 0:
            if (gSimResult->timer == 0) {
                gSimResult->step++;
                UbScore_PlateGoto(&gSimResult->flash[0], 0, 1);
                gSimResult->score.count = gSimResult->score.total;
                UbScore_AddRanking(gSimResult->score.count, ((SimProgress * __ptr32 __uptr )gProgress)->chara, gSimResult->cleared);
            }
            break;
        case 1:
            if (UbScore_ConvertStep(&gSimResult->score, 0x3F)) {
                gSimResult->step++;
                gSimResult->timer = 15;
                UbScore_PlateGoto(&gSimResult->flash[0], 0, 0);
                gSimResult->score.convert = gSimResult->score.count;
            }
            break;
        case 2:
            if (gSimResult->timer == 0) {
                gSimResult->step++;
                UbScore_PlateGoto(&gSimResult->flash[0], 1, 1);
            }
            break;
        case 3:
            if (UbScore_Transfer(&gSimResult->score.convert, &((SimSave * __ptr32 __uptr )gSaveData)->money, 0x3F, 0x800000p-23f)) {
                gSimResult->step++;
                UbScore_PlateGoto(&gSimResult->flash[0], 1, 0);
            }
            if (((SimSave * __ptr32 __uptr )gSaveData)->money > 999999999) {
                ((SimSave * __ptr32 __uptr )gSaveData)->money = 999999999;
            }
            break;
        case 4:
            if (ok) {
                Flash_GotoLabel(&gSimResult->flash[0], "fl_zpoint_out", 1);
                if (gSimResult->gotItem == 0) {
                    gSimResult->flags |= 1;
                    gSimResult->flags |= 2;
                    gSimResult->timer = 15;
                    gSimResult->state = 9;
                } else {
                    gSimResult->state = 8;
                    Snd_PlaySe(2, 6);
                }
                Snd_PlaySe(1, 1);
            }
            break;
        }
        if (gSimResult->step >= 1 && gSimResult->step <= 3 && ok) {
            if (gSimResult->step < 2) {
                while (!UbScore_ConvertStep(&gSimResult->score, 999999999)) {
                }
                gSimResult->score.convert = gSimResult->score.count;
                while (!UbScore_Transfer(&gSimResult->score.convert, &((SimSave * __ptr32 __uptr )gSaveData)->money, 999999999, 0x800000p-23f)) {
                }
            } else if (gSimResult->step < 4) {
                while (!UbScore_Transfer(&gSimResult->score.convert, &((SimSave * __ptr32 __uptr )gSaveData)->money, 999999999, 0x800000p-23f)) {
                }
            }
            if (((SimSave * __ptr32 __uptr )gSaveData)->money > 999999999) {
                ((SimSave * __ptr32 __uptr )gSaveData)->money = 999999999;
            }
            UbScore_PlateGoto(&gSimResult->flash[0], 0, 0);
            UbScore_PlateGoto(&gSimResult->flash[0], 1, 0);
            gSimResult->step = 4;
        }
        break;
    case 8:
        if (ok) {
            Flash_GotoLabel(&gSimResult->flash[0], "fl_itemget_out", 1);
            gSimResult->flags |= 1;
            gSimResult->flags |= 2;
            gSimResult->timer = 15;
            gSimResult->state = 9;
            Snd_PlaySe(1, 1);
        }
        break;
    case 9:
        break;
    }
}





static void SimResult_Publish(int round,int campaign){
    SimDragonView v={0};
    SimResult * __ptr32 __uptr res=gSimResult;
    v.screen=SIM_DRAGON_RESULT;v.fighter=((SimProgress * __ptr32 __uptr )gProgress)->chara;v.round=round;v.campaign=campaign;
    v.selected=res->pick[4];v.points=res->score.total*100;
    v.result.state=res->state;v.result.outcome=res->outcome;
    v.result.page=res->page;v.result.pages=res->pageMax;
    v.result.rank=res->score.rank;v.result.money=((SimSave * __ptr32 __uptr )gSaveData)->money;v.result.convert=res->score.convert;
    v.result.seconds=res->score.hours*3600+res->score.minutes*60+res->score.seconds;
    if(Voice_GetStat(0)!=5 && res->voiceLine>=0)v.result.speech=res->voiceLine+1;
    for(int i=0;i<3;i++){
        if(res->page==0){
            if(i>=res->score.lineCount)break;
            v.result.values[i]=res->score.line[i].value;
            v.result.points[i]=res->score.line[i].points*100;
        }else{
            int n=(res->page-1)*3+i;
            if(n>=res->score.bonusCount)break;
            v.result.bonusId[i]=res->score.bonus[n].value;
            mission100_line(v.result.names[i],sizeof(v.result.names[i]),res->text,0x20+res->score.bonus[n].value);
            v.result.points[i]=res->score.bonus[n].points*100;
        }
        v.result.rows++;
    }
    if(res->gotItem)({ __auto_type __r2l1 = (UbScore_GetRewardItem(0)); __auto_type __r2l2 = (res->itemText); __auto_type __r2l3 = (sizeof(v.result.item)); __auto_type __r2l4 = (v.result.item); mission100_line(__r2l4, __r2l3, __r2l2, __r2l1); });
    Port_SimDragonPublish(&v);
}

s32 SimResult_Run(s32 section) {
    s32 result = 1;

    int campaign=Port_DragonLevel();
    int round=campaign?campaign:((SimProgress * __ptr32 __uptr )gProgress)->run.turn/10+1;
    SimResult_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        SimResult_Update();
        SimResult_UpdateTalk();
        SimResult_Draw();
        SimResult_Publish(round,campaign);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gSimResult->flags & 8) && (gSimResult->flash[0].flags & 2)) {
                gSimResult->flags |= 8;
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
        if (gSimResult->flags & 2) {
            if (gSimResult->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gSimResult->talk == 0) {
            SimResult_Input(&result);
        }
    }
    Port_SimDragonPublish(0);
    SimResult_Term();
    Dma_ResetBuffers();
    return result;
}
