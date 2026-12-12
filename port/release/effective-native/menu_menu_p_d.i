# 1 "/src/src/menu/menu_p_d.c"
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
# 1 "/src/src/menu/menu_p_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_p_d.c" 2
# 1 "include/menu/menu_p.h" 1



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
# 3 "/src/src/menu/menu_p_d.c" 2
# 17 "/src/src/menu/menu_p_d.c"
const s32 gUbRewardItems[6] = { 0x7E, 0x57, 0x6B, 0x6A, 0x7F, 0x80 };


const s32 gUbScoreTimeSteps[100] = {
    999, 1999, 2999, 3999, 4999, 5999, 6999, 7999, 8999, 9999, 10999, 11999, 12999, 13999, 14999,
    15999, 16999, 17999, 18999, 19999, 20999, 21999, 22999, 23999, 24999, 25999, 26999, 27999, 28999, 29999,
    30999, 31999, 32999, 33999, 34999, 35999, 36999, 37999, 38999, 39999, 40999, 41999, 42999, 43999, 44999,
    45999, 46999, 47999, 48999, 49999, 50999, 51999, 52999, 53999, 54999, 55999, 56999, 57999, 58999, 59999,
    60999, 61999, 62999, 63999, 64999, 65999, 66999, 67999, 68999, 69999, 70999, 71999, 72999, 73999, 74999,
    75999, 76999, 77999, 78999, 79999, 80999, 81999, 82999, 83999, 84999, 85999, 86999, 87999, 88999, 89999,
    90999, 91999, 92999, 93999, 94999, 95999, 96999, 97999, 98999, 99989,
};





s32 UbScore_Fill(s32 kind, UbScore *score, s32 *pages) {
    s32 outcome = 2;
    PBattleResult * __ptr32 __uptr result = BattleResult_GetPtr();
    s32 i;
    s32 n;
    s32 q;
    s32 m;

    if (result->aborted == 0) {
        if (result->winner & 1) {
            outcome = 0;
        } else {
            outcome = 1;
        }
    }
    memset(score, 0, sizeof(UbScore));
    *pages = 0;
    if (outcome != 2) {
        if (0x0p0f < result->health[0] && result->health[0] < 0x800000p-23f) {
            score->line[0].value = 1;
        } else {
            score->line[0].value = result->health[0];
        }
        score->line[1].value = result->unk24[0];
        score->line[2].value = result->unk1C[0];
        if (kind == 2) {
            score->line[3].value = result->frames;
            score->lineCount = 4;
        } else {
            score->line[3].value = 0;
            score->lineCount = 3;
        }
        if (score->line[1].value > 100) {
            score->line[1].value = 100;
        }
        if (score->line[2].value > 99990) {
            score->line[2].value = 99990;
        }
        for (i = 0; i < 48; i++) {
            if ((result->eventSummary >> i) & 1) {
                score->bonus[score->bonusCount++].value = i;
            }
        }
        n = 3;
        m = 3;
        q = score->bonusCount / n;
        if (score->bonusCount % m) {
            q++;
        }
        *pages = q;
        score->clock = result->clock;
        if (score->clock.hours >= 100) {
            score->clock.hours = 99;
        }
    }
    return outcome;
}


void UbScore_CalcPoints(UbScorePrice *price, UbScore *score) {
    s32 i;
    s32 j;

    for (i = 0; i < 4; i++) {
        if (i != 2) {
            score->line[i].remain = price[score->line[i].value].line[i];
        } else {
            for (j = 0; j < 100; j++) {
                if (!(gUbScoreTimeSteps[j] < score->line[i].value)) {
                    score->line[i].remain = price[j].line[2];
                    break;
                }
                if (j == 100) {

                    score->line[i].remain = price[100].line[2];
                }
            }
        }
        score->line[i].points = score->line[i].remain;
    }
    for (i = 0; i < score->bonusCount; i++) {
        score->bonus[i].remain = price[score->bonus[i].value].bonus;
        score->bonus[i].points = score->bonus[i].remain;
    }
}


s32 UbScore_CalcRank(s32 kind, UbScore *score) {
    s32 limit[2][4] = { { 1599, 2199, 2799, 9999 }, { 2099, 2499, 3199, 9999 } };
    s32 row;
    s32 total;
    s32 i;

    if (kind == 2 || kind == 4) {
        row = 1;
    } else {
        row = 0;
    }
    total = 0;
    score->rank = 0;
    for (i = 0; i < score->lineCount; i++) {
        total += score->line[i].remain;
    }
    for (i = 0; i < score->bonusCount; i++) {
        total += score->bonus[i].remain;
    }
    for (i = 0; i < 4; i++) {
        if (!(limit[row][i] < total)) {
            score->rank = i + 1;
            break;
        }
    }
    return total;
}





s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate) {
    if (*from <= 0) {
        return 1;
    }
    ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(2, 5);
    if (*from >= step) {
        *to += (s32)(step * rate);
        *from -= step;
    } else {
        *to += (s32)(*from * rate);
        *from = 0;
        return 1;
    }
    return 0;
}


s32 UbScore_CountLine(UbScore *score, s32 isBonus, s32 index, s32 step) {
    UbScoreLine * __ptr32 __uptr line = 0;
    s32 done;

    switch (isBonus) {
    case 0:
        line = &score->line[index];
        break;
    case 1:
        line = &score->bonus[index];
        break;
    }
    done = UbScore_Transfer(&line->remain, &score->total, step, 0x800000p-23f);
    if (((PProgress * __ptr32 __uptr )gProgress)->ubCursor == 0) {
        if (score->total > 0xFFFF) {
            score->total = 0xFFFF;
        }
    }
    return done;
}


s32 UbScore_ConvertStep(UbScore *score, s32 step) {
    return UbScore_Transfer(&score->total, &score->convert, step, 0xccccccp-27f);
}


void UbScore_SetPage(UbScore *score, s32 page) {
    s32 i;
    s32 first;

    if (page > 0) {
        first = page * 3 - 3;
        for (i = 0; i < 3 && first + i < score->bonusCount; i++) {
            score->shown[i] = first + i;
        }
    }
}


void UbScore_PlateGoto(MFlash *flash, s32 plate, s32 on) {
    MFlashRef ref;
    char name[64];
    char * __ptr32 __uptr plateFmt = "mc_pt_convert_plate%d";
    char * __ptr32 __uptr arrowFmt = "mc_blue_yajirusi%02d";

    if (on) {
        sprintf(name, plateFmt, plate);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
        sprintf(name, arrowFmt, plate);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_on_loop");
    } else {
        sprintf(name, plateFmt, plate);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
        sprintf(name, arrowFmt, plate);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_stop");
    }
}


void UbScore_AddRanking(s32 score, s32 chara, s32 cleared) {
    UbSaveRank * __ptr32 __uptr rank = (&((UbSave * __ptr32 __uptr )gSaveData)->body)->rank;
    s32 i;
    s32 j;

    for (i = 0; i < 10; i++) {
        if (rank[i].score < score) {
            for (j = 10 - 2; j >= i; j--) {
                rank[j + 1] = rank[j];
            }
            rank[i].score = score;
            rank[i].chara = chara;
            rank[i].cleared = cleared != 0;
            return;
        }
    }
}


s32 UbScore_SaveMissionBest(s32 mission, s32 total, UbScore *score) {
    s32 record = 0;

    if ((&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].total < total) {
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].total = total;
        record = 1;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].rank = score->rank;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].hours = score->clock.hours;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].minutes = score->clock.minutes;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->mission[mission].seconds = score->clock.seconds;
    }
    return record;
}


s32 UbScore_SaveBestB(s32 course, s32 total, UbScore *score) {
    s32 record = 0;

    if ((&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].total < total) {
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].total = total;
        record = 1;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].rank = score->rank;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].hours = score->clock.hours;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].minutes = score->clock.minutes;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].seconds = score->clock.seconds;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestB[course].value = score->line[3].value;
    }
    return record;
}


s32 UbScore_SaveBestC(s32 course, s32 total, UbScore *score) {
    s32 record = 0;

    if ((&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].total < total) {
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].total = total;
        record = 1;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].rank = score->rank;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].hours = score->clock.hours;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].minutes = score->clock.minutes;
        (&((UbSave * __ptr32 __uptr )gSaveData)->body)->bestC[course].seconds = score->clock.seconds;
    }
    return record;
}


s32 UbScore_GetRewardItem(s32 idx) {
    return gUbRewardItems[idx];
}
