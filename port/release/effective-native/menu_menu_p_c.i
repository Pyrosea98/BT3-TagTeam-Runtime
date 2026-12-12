# 1 "/tmp/bt3/src/menu/menu_p_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_p_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_p_c.c" 2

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
# 4 "/tmp/bt3/src/menu/menu_p_c.c" 2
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
# 5 "/tmp/bt3/src/menu/menu_p_c.c" 2

# 1 "include/menu/menu_p.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_p.h" 2
# 23 "include/menu/menu_p.h"
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetMaxWidth(MTextBox *box, s32 w);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void IconWin_SetIcon(s32 icon);
extern void Voice_StopWithLip(void);
extern s32 Rand_Libc(void);
extern void Save_AddItem(s32 idx);
# 51 "include/menu/menu_p.h"
typedef struct PClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} PClock;

typedef struct PBattleResult {
               s32 winner;
               s32 reason;
               s32 aborted;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               PClock clock;
               s32 unk44;
} PBattleResult;

extern PBattleResult *BattleResult_GetPtr(void);


typedef struct PSaveMission {
               u8 cleared;
               u8 rank;
               u8 time[3];
               u8 unk5[3];
               s32 best;
} PSaveMission;







typedef struct PSaveUb {
                u8 unk0[0xC];
                PSaveMission mission[100];
} PSaveUb;

typedef struct PSave {
                 u8 unk0[0x208];
                 s32 ubFlags;
                 u8 unk20C[0x74];
                 PSaveUb ub;
                 u8 unk73C[0x28EC];
                 s32 money;
} PSave;

extern void * __ptr32 __uptr gSaveData;
# 119 "include/menu/menu_p.h"
typedef struct PProgress {
                u8 unk0[0x14];
                s32 flags;
                s32 mode;
                u8 unk1C[0x61C];
                s32 ubCursor;
                s32 misRank;
                s32 misRow;
} PProgress;






typedef struct UbScoreLine {
               s32 value;
               s32 remain;
               s32 points;
} UbScoreLine;





typedef struct UbScore {
                s32 total;
                s32 saved;
                s32 convert;
                s32 unkC;
                UbScoreLine line[4];
                UbScoreLine bonus[48];
                s32 shown[3];
                s32 lineCount;
                s32 bonusCount;
                PClock clock;
                s32 rank;
} UbScore;


typedef struct UbScorePrice {
               s32 line[4];
               s32 bonus;
               s32 unk14;
} UbScorePrice;

s32 UbScore_Fill(s32 kind, UbScore *score, s32 *pages);
void UbScore_CalcPoints(UbScorePrice *price, UbScore *score);
s32 UbScore_CalcRank(s32 kind, UbScore *score);
s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate);
s32 UbScore_CountLine(UbScore *score, s32 isBonus, s32 index, s32 step);

s32 UbScore_ConvertStep(UbScore *score, s32 step);
void UbScore_SetPage(UbScore *score, s32 page);
void UbScore_PlateGoto(MFlash *flash, s32 plate, s32 on);
void UbScore_AddRanking(s32 score, s32 chara, s32 cleared);
s32 UbScore_SaveMissionBest(s32 mission, s32 total, UbScore *score);
s32 UbScore_SaveBestB(s32 course, s32 total, UbScore *score);
s32 UbScore_SaveBestC(s32 course, s32 total, UbScore *score);
s32 UbScore_GetRewardItem(s32 idx);







typedef struct UbSaveRank {
               s32 chara;
               s32 score;
               u8 cleared;
} UbSaveRank;




typedef struct UbSaveBest {
               u8 cleared;
               u8 rank;
               u8 hours;
               u8 minutes;
               u8 seconds;
               s32 total;
} UbSaveBest;


typedef struct UbSaveBestB {
               s32 value;
               s32 total;
               u8 rank;
               u8 hours;
               u8 minutes;
               u8 seconds;
} UbSaveBestB;

typedef struct UbSaveBody {
                 u8 unk8[0x200];
                 s32 ubFlags;
                 s32 unk20C;
                 UbSaveRank rank[10];
                 s32 unk288;
                 UbSaveBest mission[100];
                 UbSaveBestB bestB[5];
                 s32 unk778[2];
                 UbSaveBest bestC[54];
} UbSaveBody;

typedef struct UbSave {
               s32 sum[2];
               UbSaveBody body;
} UbSave;
# 241 "include/menu/menu_p.h"
typedef struct MisResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                s32 unk8;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr itemText;
                MTextBox box[6];
                MTextBox itemBox;
                UbScorePrice * __ptr32 __uptr price;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[47];
                s32 flags;
                u8 unk4E0[0x38];
                s32 timer;
                s32 unk51C[2];
                s32 state;
                s32 voiceReq;
                s32 voiceLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk538;
                s32 blink;
                s32 talk;
                s32 pages;
                s32 page;
                s32 outcome;
                s32 complete;
                s32 newRecord;
                s32 cleared;
                s32 reward;
                s32 rewardItem;
                u8 pageDone;
                u8 unk565[3];
                s32 mission;
                UbScore score;
                s32 counting;
                s32 step;
                s32 started;
} MisResult;
# 296 "include/menu/menu_p.h"
extern MisResult * __ptr32 __uptr gMisResult;

s32 MisResult_Run(s32 section);






typedef struct UbMenu {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               void * __ptr32 __uptr text;
               void * __ptr32 __uptr subtitles;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[17];
               s32 flags;
               s32 cur[1];
               s32 timer;
               s32 unk90[2];
               s32 level;
               s32 script;
               s32 scriptLast;
               s32 voiceSkip;
               s32 voiceLine;
               s32 talker;
               s32 blink[2];
               s32 talk[2];
               s32 idle;
               s32 iconFrame;
} UbMenu;






extern UbMenu * __ptr32 __uptr gUbMenu;
extern s32 gUbMenuPlate3Open;

s32 UbMenu_Run(s32 section);
# 7 "/tmp/bt3/src/menu/menu_p_c.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_p_c.c" 2


UbMenu * __ptr32 __uptr gUbMenu = 0;
# 20 "/tmp/bt3/src/menu/menu_p_c.c"
static const s32 sUbMenuIdleScript[3] = { 21, 41, 61 };
static const s32 sUbMenuLeaveScript[3] = { 81, 101, 121 };
# 50 "/tmp/bt3/src/menu/menu_p_c.c"
void UbMenu_ClipGoto(s32 movie, s32 level, char *label);


void UbMenu_CursorUp(void) {
    if (--gUbMenu->cur[gUbMenu->level] < 0) {
        gUbMenu->cur[gUbMenu->level] = 4 - 1;
    }
}


void UbMenu_CursorDown(void) {
    if (++gUbMenu->cur[gUbMenu->level] >= 4) {
        gUbMenu->cur[gUbMenu->level] = 0;
    }
}


void UbMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gUbMenu = Heap_Alloc(sizeof(UbMenu), 0x20, 0, 2);
    memset(gUbMenu, 0, sizeof(UbMenu));
    gUbMenu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gUbMenu->res = Sprite_Unpack(gUbMenu->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbMenu->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbMenu->tex[8] = ((res)->tex + (0) * 0x40);
    gUbMenu->tex[9] = ((res)->tex + (1) * 0x40);
    gUbMenu->tex[10] = ((res)->tex + (3) * 0x40);
    gUbMenu->tex[11] = ((res)->tex + (5) * 0x40);
    gUbMenu->tex[12] = ((res)->tex + (6) * 0x40);
    gUbMenu->tex[13] = ((res)->tex + (8) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbMenu->tex[0] = ((res)->tex + (0) * 0x40);
    gUbMenu->tex[1] = ((res)->tex + (1) * 0x40);
    gUbMenu->tex[6] = ((res)->tex + (2) * 0x40);
    gUbMenu->tex[2] = ((res)->tex + (3) * 0x40);
    gUbMenu->tex[5] = ((res)->tex + (4) * 0x40);
    gUbMenu->tex[4] = ((res)->tex + (5) * 0x40);
    gUbMenu->tex[3] = ((res)->tex + (6) * 0x40);
    gUbMenu->tex[7] = ((res)->tex + (7) * 0x40);
    gUbMenu->tex[14] = ((res)->tex + (8) * 0x40);
    gUbMenu->tex[15] = ((res)->tex + (9) * 0x40);
    gUbMenu->tex[16] = ((res)->tex + (10) * 0x40);
    Flash_Create(&gUbMenu->flash[0], ((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[1] >> 2) << 2)), gUbMenu->tex);
    Flash_Play(&gUbMenu->flash[0], 1);
    for (i = 0; i < 2; i++) {
        gUbMenu->blink[i] = Rand_Libc() % 32;
    }
    gUbMenu->text = ((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[8] >> 2) << 2));
    gUbMenu->subtitles = ((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[9] >> 2) << 2));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[7] >> 2) << 2)), res);
    IconWin_Open();
    MsgWin_Init(((u8 * __ptr32 __uptr )(gUbMenu->res) + ((((u32 * __ptr32 __uptr )(gUbMenu->res))[6] >> 2) << 2)), gUbMenu->text, 0, 0);
    MsgWin_Open();
    gUbMenu->voiceLine = -1;
    gUbMenuPlate3Open = ((PSave * __ptr32 __uptr )gSaveData)->ubFlags & 1;
    gUbMenu->cur[0] = ((PProgress * __ptr32 __uptr )gProgress)->ubCursor;
    gUbMenu->voiceSkip = 0;
}


void UbMenu_Term(void) {
    s32 i;

    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gUbMenu->flash[i]);
    }
    if (gUbMenu->res != 0) {
        Heap_Free(gUbMenu->res);
        gUbMenu->res = 0;
    }
    if (gUbMenu != 0) {
        Heap_Free(gUbMenu);
        gUbMenu = 0;
    }
}


void UbMenu_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;

    Sprite_DrawPicture(gUbMenu->bg, 0, 0, 0x80);
    flash = &gUbMenu->flash[0];
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(flash, ((i) != 0 ? "mc_guide_18go" : "mc_guide_17go"), i != 0 ? "mc_guide_18go_eye" : "mc_guide_17go_eye", &ref);
        FlashAnim_Blink(flash, &ref, &gUbMenu->blink[i], 0);
        Flash_FindLabel(flash, ((i) != 0 ? "mc_guide_18go" : "mc_guide_17go"), i != 0 ? "mc_guide_18go_mouth" : "mc_guide_17go_mouth", &ref);
        if (gUbMenu->talker == i) {
            FlashAnim_Talk(flash, &ref, &gUbMenu->talk[i], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    uv.x0 = gUbMenu->iconFrame << 6;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_icon_play1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    gUbMenu->iconFrame ^= 1;
    for (i = 0; i < 4; i++) {
        uv.x0 = 0; uv.y0 = (i) << 5; uv.x1 = 0x200; uv.y1 = uv.y0 + 0x20;
        if (i == 2 && gUbMenuPlate3Open == 0) {

            uv.x0 = 0; uv.y0 = (4) << 5; uv.x1 = 0x200; uv.y1 = uv.y0 + 0x20;
        }
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gUbMenu->flash[i]);
    }
    IconWin_Draw();
    MsgWin_Draw(0, 0, gUbMenu->voiceLine);
}


void UbMenu_Update(void) {
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (gUbMenu->timer > 0) {
        gUbMenu->timer--;
    }
    if ((gUbMenu->flags & 8) && (u32)gUbMenu->voiceLine < 2) {
        if (Voice_GetStat(0) == 5) {
            gUbMenu->voiceLine = gUbMenu->cur[gUbMenu->level] + 2; if (gUbMenu->cur[gUbMenu->level] == 1 || gUbMenu->cur[gUbMenu->level] == 3) { gUbMenu->talker = 0; } else { gUbMenu->talker = 1; } Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gUbMenu->flash[i]);
    }
}
# 214 "/tmp/bt3/src/menu/menu_p_c.c"
void UbMenu_UpdateVoice(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gUbMenu->voiceSkip == 0) {
        if (gUbMenu->script == 0) {
            return;
        }
        if (gUbMenu->voiceLine != -1 && Voice_GetStat(0) != 5 &&
            gUbMenu->script == gUbMenu->scriptLast) {
            if (gPad[0].gamePressed & 0x00000200) {
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
                gUbMenu->voiceSkip = 1;
            }
            return;
        }
    } else {
        gUbMenu->voiceSkip = 0;
    }
    switch (gUbMenu->script) {
    case 1:
        gUbMenu->voiceLine = (0); gUbMenu->talker = (0);
        gUbMenu->script = 0;
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        break;
    case 11:
        gUbMenu->voiceLine = (1); gUbMenu->talker = (1);
        gUbMenu->script = 0;
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        break;
    case 21:
        gUbMenu->voiceLine = (7); gUbMenu->talker = (0);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 22:
        gUbMenu->voiceLine = (8); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script = 0;
        break;
    case 41:
        gUbMenu->voiceLine = (9); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 42:
        gUbMenu->voiceLine = (10); gUbMenu->talker = (0);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 43:
        gUbMenu->voiceLine = (11); gUbMenu->talker = (0);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 44:
        gUbMenu->voiceLine = (12); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script = 0;
        break;
    case 61:
        gUbMenu->voiceLine = (13); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script = 0;
        break;
    case 81:
        gUbMenu->voiceLine = (14); gUbMenu->talker = (0);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 101:
        gUbMenu->voiceLine = (15); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 121:
        gUbMenu->voiceLine = (16); gUbMenu->talker = (1);
        Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
        gUbMenu->script++;
        break;
    case 82:
    case 102:
    case 122:
        ColorFade_StartOut(0, 0, 0, 0x14);
        gUbMenu->script = 0;
        break;
    }
    gUbMenu->scriptLast = gUbMenu->script;
}


void UbMenu_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 0x00000008;
    s32 down = gPad[0].gameRepeat & 0x00000004;
    s32 confirm = gPad[0].gamePressed & 0x00000200;
    s32 cancel = gPad[0].gamePressed & 0x00000400;

    if (!(gUbMenu->flash[0].flags & 2)) {
        return;
    }
    if (!(gUbMenu->flags & 4)) {
        UbMenu_ClipGoto(0, 0, "fl_on_start");
        if (Rand_Range(2) != 0) {
            gUbMenu->script = 1;
        } else {
            gUbMenu->script = 11;
        }
        gUbMenu->flags |= 4;
    }
    switch (gUbMenu->level) {
    case 0:
        if (up) {
            UbMenu_ClipGoto(0, 0, "fl_off_start");
            UbMenu_CursorUp();
            if (gUbMenu->cur[gUbMenu->level] == 2 && gUbMenuPlate3Open == 0) {
                UbMenu_CursorUp();
            }
            UbMenu_ClipGoto(0, 0, "fl_on_start");
            gUbMenu->voiceLine = gUbMenu->cur[gUbMenu->level] + 2; if (gUbMenu->cur[gUbMenu->level] == 1 || gUbMenu->cur[gUbMenu->level] == 3) { gUbMenu->talker = 0; } else { gUbMenu->talker = 1; } Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            gUbMenu->idle = 0;
        } else if (down) {
            UbMenu_ClipGoto(0, 0, "fl_off_start");
            UbMenu_CursorDown();
            if (gUbMenu->cur[gUbMenu->level] == 2 && gUbMenuPlate3Open == 0) {
                UbMenu_CursorDown();
            }
            UbMenu_ClipGoto(0, 0, "fl_on_start");
            gUbMenu->voiceLine = gUbMenu->cur[gUbMenu->level] + 2; if (gUbMenu->cur[gUbMenu->level] == 1 || gUbMenu->cur[gUbMenu->level] == 3) { gUbMenu->talker = 0; } else { gUbMenu->talker = 1; } Voice_PlayWithSubtitle(gUbMenu->subtitles, 0x8765, gUbMenu->voiceLine);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            gUbMenu->idle = 0;
        } else if (confirm) {
            gUbMenu->flags |= 1;
            gUbMenu->flags |= 2;
            gUbMenu->timer = 15;
            *result = gUbMenu->cur[gUbMenu->level] + 1;
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            gUbMenu->idle = 0;
            Voice_StopWithLip();
        } else if (cancel) {
            *result = 0;
            gUbMenu->script = sUbMenuLeaveScript[Rand_Range(3)];
            Flash_GotoLabel(&gUbMenu->flash[0], "fl_menu_cancel", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            gUbMenu->idle = 0;
        } else {
            gUbMenu->idle++;
            if (gUbMenu->idle == 0x708) {
                gUbMenu->script = sUbMenuIdleScript[Rand_Range(3)];
                gUbMenu->idle = 0;
            }
        }
        break;
    }
}


void UbMenu_ClipGoto(s32 movie, s32 level, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gUbMenu->flash[movie];

    sprintf(name, "mc_menu_plate_%d", gUbMenu->cur[level] + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}





s32 UbMenu_Run(s32 section) {
    s32 result = 1;

    UbMenu_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        UbMenu_Update();
        UbMenu_UpdateVoice();
        UbMenu_Draw();

        {
            Mission100View v={0};
            v.screen=1;v.pages=1;v.count=4;v.row=gUbMenu->cur[0];
            v.locked=!gUbMenuPlate3Open;
            v.speaker=gUbMenu->talker;
            if(Voice_GetStat(0)!=5)v.speech=1+gUbMenu->voiceLine;
            Port_Mission100Publish(&v);
        }

        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gUbMenu->flags & 8) && (gUbMenu->flash[0].flags & 2)) {
                gUbMenu->flags |= 8;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gUbMenu->flags & 2) {
            if (gUbMenu->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                ((PProgress * __ptr32 __uptr )gProgress)->ubCursor = gUbMenu->cur[0];
            }
        } else if (gUbMenu->script == 0) {
            UbMenu_Input(&result);
        }
    }

    Port_Mission100Publish(0);

    UbMenu_Term();
    Dma_ResetBuffers();
    return result;
}
