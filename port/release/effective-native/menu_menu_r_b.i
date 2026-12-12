# 1 "/src/src/menu/menu_r_b.c"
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
# 1 "/src/src/menu/menu_r_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_r_b.c" 2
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
# 3 "/src/src/menu/menu_r_b.c" 2





extern s32 SimEv00(SimDay *day);
extern s32 SimEv01(SimDay *day);
extern s32 SimEv02(SimDay *day);
extern s32 SimEv03(SimDay *day);
extern s32 SimEv04(SimDay *day);
extern s32 SimEv05(SimDay *day);
extern s32 SimEv06(SimDay *day);
extern s32 SimEv07(SimDay *day);
extern s32 SimEv08(SimDay *day);
extern s32 SimEv09(SimDay *day);
extern s32 SimEv10(SimDay *day);
extern s32 SimEv11(SimDay *day);
extern s32 SimEv12(SimDay *day);
extern s32 SimEv13(SimDay *day);
extern s32 SimEv14(SimDay *day);
extern s32 SimEv15(SimDay *day);
extern s32 SimEv16(SimDay *day);
extern s32 SimEv17(SimDay *day);
extern s32 SimEv18(SimDay *day);
extern s32 SimEv19(SimDay *day);
extern s32 SimEv20(SimDay *day);
extern s32 SimEv21(SimDay *day);
extern s32 SimEv22(SimDay *day);
extern s32 SimEv23(SimDay *day);
extern s32 SimEv24(SimDay *day);
extern s32 SimEv25(SimDay *day);
extern s32 SimEv26(SimDay *day);
extern s32 SimEv27(SimDay *day);
extern s32 SimEv28(SimDay *day);
extern s32 SimEv29(SimDay *day);
extern s32 SimEv30(SimDay *day);
extern s32 SimEv31(SimDay *day);
extern s32 SimEv32(SimDay *day);
extern s32 SimEv33(SimDay *day);
extern s32 SimEv34(SimDay *day);
extern s32 SimEv35(SimDay *day);
extern s32 SimEv36(SimDay *day);





s32 (* __ptr32 __uptr gSimEvent[37])(SimDay *day) = {
    SimEv00, SimEv01, SimEv02, SimEv03, SimEv04, SimEv05, SimEv06, SimEv07,
    SimEv08, SimEv09, SimEv10, SimEv11, SimEv12, SimEv13, SimEv14, SimEv15,
    SimEv16, SimEv17, SimEv18, SimEv19, SimEv20, SimEv21, SimEv22, SimEv23,
    SimEv24, SimEv25, SimEv26, SimEv27, SimEv28, SimEv29, SimEv30, SimEv31,
    SimEv32, SimEv33, SimEv34, SimEv35, SimEv36,
};
# 68 "/src/src/menu/menu_r_b.c"
s32 SimEvent_Run(SimDay *day, u32 event) {
    s32 done = 1;

    if (event < 37) {
        done = ((__typeof__(*(gSimEvent[event])) *)(gSimEvent[event]))(day);
    }
    return done;
}
