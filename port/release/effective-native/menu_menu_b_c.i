# 1 "/src/src/menu/menu_b_c.c"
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
# 1 "/src/src/menu/menu_b_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_b_c.c" 2
# 1 "include/menu/menu_b.h" 1
# 16 "include/menu/menu_b.h"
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
# 17 "include/menu/menu_b.h" 2




typedef struct ModeMenuDescr {
               s32 count;
               s32 line;
               s32 delay[6];
} ModeMenuDescr;

typedef struct ModeMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr file;
                u32 * __ptr32 __uptr fileRes;
                void * __ptr32 __uptr imageFile;
                MTexRes * __ptr32 __uptr imageRes;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr text;
                MFlash flash[1];
                u8 * __ptr32 __uptr tex[41];
                s32 flags;
                s32 cursor[2];
                s32 timer;
                s32 focus;
                s32 voiceBase;
                s32 lineBase;
                s32 imageBase;
                s32 step;
                s32 voiceLine;
                s32 blink;
                s32 talk;
                s32 unk124;
                s32 items[16];
                s32 itemCount;
                s32 top;
                s32 bottom;
                s32 extra;
                s32 itemMax;
                f32 scroll;
                f32 scrollMax;
                s32 narrWait;
                s32 narrLine;
                s32 loadState;
                f32 imageAlpha;
                MTextBox box[3];
                ModeMenuDescr * __ptr32 __uptr descr;
} ModeMenu;
# 86 "include/menu/menu_b.h"
extern ModeMenu * __ptr32 __uptr gModeMenu;

void ModeMenu_UpdateImage(void);
void ModeMenu_ChangeImage(void);
void ModeMenu_Init(s32 section);
void ModeMenu_Term(void);
void ModeMenu_Draw(void);
s32 ModeMenu_GetLine(s32 menu, s32 item);
s32 ModeMenu_Run(s32 section);



typedef struct ModeBg {
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[14];
               f32 scrollX[2];
               f32 scrollY[2];
} ModeBg;

extern ModeBg * __ptr32 __uptr gModeBg;

void ModeBg_Init(u32 *pack);
void ModeBg_Term(void);
void ModeBg_Draw(void);





typedef struct HistOutro {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr file;
                u32 * __ptr32 __uptr fileRes;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr text;
                MFlash flash[1];
                u8 * __ptr32 __uptr tex[32];
                s32 flags;
                s32 unkCC;
                s32 timer;
                s32 focus;
                s32 voiceBase;
                s32 lineBase;
                s32 step;
                s32 voiceLine;
                s32 partner;
                s32 speaker;
                s32 blink[2];
                s32 talk[2];
                s32 unk100;
                s32 itemMax;
                f32 scroll;
                f32 scrollMax;
                s32 narrWait;
                s32 narrLine;
                MTextBox box[3];
                ModeMenuDescr * __ptr32 __uptr descr;
} HistOutro;
# 163 "include/menu/menu_b.h"
extern HistOutro * __ptr32 __uptr gHistOutro;

void HistOutro_GuideGoto(s32 movie, s32 side, s32 out);
s32 HistOutro_Run(s32 section);
s32 Hist_Main(void);
# 3 "/src/src/menu/menu_b_c.c" 2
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
# 4 "/src/src/menu/menu_b_c.c" 2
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
# 5 "/src/src/menu/menu_b_c.c" 2

HistOutro * __ptr32 __uptr gHistOutro = 0;
# 15 "/src/src/menu/menu_b_c.c"
extern char *strcpy(char *, const char *);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Flash_StepFrames(MFlash *flash, s32 step);
extern void Voice_StopWithLip(void);
extern void StreamSe_FadeOutStep(s32 se);
extern void Movie_PlayEnding(void);
extern s32 HistSel_Run(s32 section);
extern s32 HistResult_Run(s32 section);
extern s32 HistSave_Run(s32 section);


void HistOutro_GuideGoto(s32 movie, s32 side, s32 out) {
    MFlashRef ref;
    char name[64];
    char label[64];
    MFlash * __ptr32 __uptr flash = &gHistOutro->flash[movie];

    if (side == 0) {
        sprintf(name, "mc_guide_%02d", gProgress->subMenu);
        strcpy(label, out ? "fl_right_out" : "fl_right_in");
    } else {
        sprintf(name, "mc_guide_%02d", gHistOutro->partner);
        strcpy(label, out ? "fl_left_out" : "fl_left_in");
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}
# 71 "/src/src/menu/menu_b_c.c"
void HistOutro_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    SaveSlot * __ptr32 __uptr slot;

    gHistOutro = Heap_Alloc(0x2C0, 0x20, 0, 2);
    memset(gHistOutro, 0, 0x2C0);
    gHistOutro->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc2) + ((((u32 * __ptr32 __uptr )(gMenuArc2))[section] >> 2) << 2));
    gHistOutro->res = Sprite_Unpack(gHistOutro->pack, 0, 0);
    switch (gProgress->subMenu) {
    case 0:
        gHistOutro->itemMax = (3); gHistOutro->voiceBase = (0x8537); gHistOutro->lineBase = (8); gHistOutro->partner = (1);
        break;
    case 1:
        gHistOutro->itemMax = (4); gHistOutro->voiceBase = (0x8423); gHistOutro->lineBase = (4); gHistOutro->partner = (2);
        break;
    case 2:
        gHistOutro->itemMax = (7); gHistOutro->voiceBase = (0x83B4); gHistOutro->lineBase = (9); gHistOutro->partner = (3);
        break;
    case 3:
        gHistOutro->itemMax = (5); gHistOutro->voiceBase = (0x83DB); gHistOutro->lineBase = (10); gHistOutro->partner = (5);
        break;
    case 4:
        gHistOutro->itemMax = (16); gHistOutro->voiceBase = (0x8484); gHistOutro->lineBase = (9); gHistOutro->partner = (8);
        break;
    case 5:
        gHistOutro->itemMax = (5); gHistOutro->voiceBase = (0x8440); gHistOutro->lineBase = (10); gHistOutro->partner = (6);
        break;
    case 6:
        gHistOutro->itemMax = (4); gHistOutro->voiceBase = (0x8402); gHistOutro->lineBase = (6); gHistOutro->partner = (8);
        break;
    case 7:
        gHistOutro->itemMax = (4); gHistOutro->voiceBase = (0x8466); gHistOutro->lineBase = (8); gHistOutro->partner = (8);
        break;
    }
    gHistOutro->file = File_LoadSync(gProgress->baseFile + gProgress->subMenu + 0x10, 0, 0);
    gHistOutro->fileRes = Sprite_Unpack(gHistOutro->file, 0, 0);
    ModeBg_Init(gHistOutro->fileRes);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    switch (gProgress->subMenu) {
    case 0:
        gHistOutro->tex[1] = ((res)->tex + (0) * 0x40); gHistOutro->tex[2] = ((res)->tex + (1) * 0x40); gHistOutro->tex[3] = ((res)->tex + (3) * 0x40);
        break;
    case 1:
        gHistOutro->tex[4] = ((res)->tex + (0) * 0x40); gHistOutro->tex[5] = ((res)->tex + (1) * 0x40); gHistOutro->tex[6] = ((res)->tex + (3) * 0x40);
        break;
    case 2:
        gHistOutro->tex[7] = ((res)->tex + (0) * 0x40); gHistOutro->tex[8] = ((res)->tex + (1) * 0x40); gHistOutro->tex[9] = ((res)->tex + (3) * 0x40);
        break;
    case 3:
        gHistOutro->tex[10] = ((res)->tex + (0) * 0x40); gHistOutro->tex[12] = ((res)->tex + (1) * 0x40); gHistOutro->tex[11] = ((res)->tex + (3) * 0x40);
        break;
    case 4:
        gHistOutro->tex[13] = ((res)->tex + (0) * 0x40); gHistOutro->tex[14] = ((res)->tex + (1) * 0x40); gHistOutro->tex[15] = ((res)->tex + (3) * 0x40);
        break;
    case 5:
        gHistOutro->tex[16] = ((res)->tex + (0) * 0x40); gHistOutro->tex[17] = ((res)->tex + (1) * 0x40); gHistOutro->tex[18] = ((res)->tex + (3) * 0x40);
        break;
    case 6:
        gHistOutro->tex[19] = ((res)->tex + (0) * 0x40); gHistOutro->tex[20] = ((res)->tex + (1) * 0x40); gHistOutro->tex[21] = ((res)->tex + (3) * 0x40);
        break;
    case 7:
        gHistOutro->tex[22] = ((res)->tex + (0) * 0x40); gHistOutro->tex[23] = ((res)->tex + (1) * 0x40); gHistOutro->tex[24] = ((res)->tex + (3) * 0x40);
        break;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    switch (gHistOutro->partner) {
    case 0:
        gHistOutro->tex[1] = ((res)->tex + (0) * 0x40); gHistOutro->tex[2] = ((res)->tex + (1) * 0x40); gHistOutro->tex[3] = ((res)->tex + (3) * 0x40);
        break;
    case 1:
        gHistOutro->tex[4] = ((res)->tex + (0) * 0x40); gHistOutro->tex[5] = ((res)->tex + (1) * 0x40); gHistOutro->tex[6] = ((res)->tex + (3) * 0x40);
        break;
    case 2:
        gHistOutro->tex[7] = ((res)->tex + (0) * 0x40); gHistOutro->tex[8] = ((res)->tex + (1) * 0x40); gHistOutro->tex[9] = ((res)->tex + (3) * 0x40);
        break;
    case 3:
        gHistOutro->tex[10] = ((res)->tex + (0) * 0x40); gHistOutro->tex[12] = ((res)->tex + (1) * 0x40); gHistOutro->tex[11] = ((res)->tex + (3) * 0x40);
        break;
    case 4:
        gHistOutro->tex[13] = ((res)->tex + (0) * 0x40); gHistOutro->tex[14] = ((res)->tex + (1) * 0x40); gHistOutro->tex[15] = ((res)->tex + (3) * 0x40);
        break;
    case 5:
        gHistOutro->tex[16] = ((res)->tex + (0) * 0x40); gHistOutro->tex[17] = ((res)->tex + (1) * 0x40); gHistOutro->tex[18] = ((res)->tex + (3) * 0x40);
        break;
    case 6:
        gHistOutro->tex[19] = ((res)->tex + (0) * 0x40); gHistOutro->tex[20] = ((res)->tex + (1) * 0x40); gHistOutro->tex[21] = ((res)->tex + (3) * 0x40);
        break;
    case 7:
        gHistOutro->tex[22] = ((res)->tex + (0) * 0x40); gHistOutro->tex[23] = ((res)->tex + (1) * 0x40); gHistOutro->tex[24] = ((res)->tex + (3) * 0x40);
        break;
    case 8:
        gHistOutro->tex[25] = ((res)->tex + (0) * 0x40); gHistOutro->tex[26] = ((res)->tex + (1) * 0x40); gHistOutro->tex[27] = ((res)->tex + (3) * 0x40);
        break;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->res) + ((((u32 * __ptr32 __uptr )(gHistOutro->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistOutro->tex[29] = ((res)->tex + (7) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistOutro->tex[30] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistOutro->tex[28] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->res) + ((((u32 * __ptr32 __uptr )(gHistOutro->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistOutro->tex[0] = ((res)->tex + (0) * 0x40);
    Flash_Create(&gHistOutro->flash[0], ((u8 * __ptr32 __uptr )(gHistOutro->res) + ((((u32 * __ptr32 __uptr )(gHistOutro->res))[5] >> 2) << 2)), gHistOutro->tex);
    Flash_Play(&gHistOutro->flash[0], 1);
    gHistOutro->msgText = ((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[4] >> 2) << 2));
    gHistOutro->subtitles = ((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[5] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gHistOutro->res) + ((((u32 * __ptr32 __uptr )(gHistOutro->res))[8] >> 2) << 2)), gHistOutro->msgText, 1, 0);
    gHistOutro->text = ((u8 * __ptr32 __uptr )(gHistOutro->res) + ((((u32 * __ptr32 __uptr )(gHistOutro->res))[6] >> 2) << 2));
    gHistOutro->descr = (ModeMenuDescr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistOutro->fileRes) + ((((u32 * __ptr32 __uptr )(gHistOutro->fileRes))[6] >> 2) << 2));
    gHistOutro->voiceLine = -1;
    for (i = 0; i < 2; i++) {
        gHistOutro->blink[i] = Rand_Range(0x20);
    }
    for (i = 0; i < 3; i++) {
        TextBox_Init(&gHistOutro->box[i], gHistOutro->text, 0);
        TextBox_SetUnk80(&gHistOutro->box[i], 1);
        TextBox_SetUnk50(&gHistOutro->box[i], 1);
    }

    switch (gProgress->subMenu) {
    case 0:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDC);
        break;
    case 1:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDD);
        if (!(gSaveData->slot[1].flags & 4)) { gSaveData->unk100C++; gSaveData->unk1008 |= 1; };
        break;
    case 2:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDE);
        break;
    case 3:
        Bgm_Play(0x10B1C);
        break;
    case 4:
        Bgm_Play(0x10B1C);
        if (!(gSaveData->slot[4].flags & 4)) { gSaveData->unk100C++; gSaveData->unk1008 |= 1; };
        break;
    case 5:
        Bgm_Play(0x10B1E);
        if (!(gSaveData->slot[5].flags & 4)) { gSaveData->unk100C++; gSaveData->unk1008 |= 1; };
        break;
    case 6:
        Bgm_Play(0x10B28);
        break;
    case 7:
        Bgm_Play(0x10B1C);
        if (!(gSaveData->slot[7].flags & 4)) { gSaveData->unk100C++; gSaveData->unk1008 |= 1; };
        break;
    }
    slot = gSaveData->slot;
    slot += gProgress->subMenu;
    slot->flags |= 4;
}
# 236 "/src/src/menu/menu_b_c.c"
void HistOutro_Term(void) {
    s32 i;

    ModeBg_Term();
    MsgWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gHistOutro->flash[i]);
    }
    if ((gHistOutro->fileRes) != 0) { Heap_Free(gHistOutro->fileRes); (gHistOutro->fileRes) = 0; };
    if ((gHistOutro->file) != 0) { Heap_Free(gHistOutro->file); (gHistOutro->file) = 0; };
    if ((gHistOutro->res) != 0) { Heap_Free(gHistOutro->res); (gHistOutro->res) = 0; };
    if ((gHistOutro) != 0) { Heap_Free(gHistOutro); (gHistOutro) = 0; };
}


void HistOutro_Draw(void) {
    MFlashRef ref;
    char name[64];
    char sub[64];
    s32 i;
    s32 guide;
    MFlash * __ptr32 __uptr flash;

    ModeBg_Draw();
    flash = &gHistOutro->flash[0];
    for (i = 0; i < 2; i++) {
        if (i != 0) {
            guide = gHistOutro->partner;
        } else {
            guide = gProgress->subMenu;
        }
        sprintf(name, "mc_guide_%02d", guide);
        sprintf(sub, "mc_guide_%02d_eye", guide);
        Flash_FindLabel(flash, name, sub, &ref);
        FlashAnim_Blink(flash, &ref, &gHistOutro->blink[i], 0);
        sprintf(sub, "mc_guide_%02d_mouth", guide);
        Flash_FindLabel(flash, name, sub, &ref);
        if (gHistOutro->speaker == i) {
            FlashAnim_Talk(flash, &ref, &gHistOutro->talk[i], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_episode_text_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i >= gHistOutro->descr[gHistOutro->itemMax].count) {
            TextBox_AttachLine(flash, &ref, 0, -(s32)gHistOutro->scroll, -1, &gHistOutro->box[i]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, -(s32)gHistOutro->scroll,
                               gHistOutro->descr[gHistOutro->itemMax].line + i, &gHistOutro->box[i]);
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gHistOutro->flash[i]);
    }
    Font_FlushAll();
    MsgWin_Draw(0, 0, gHistOutro->voiceLine);
}


void HistOutro_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gHistOutro->flash[i]);
    }
    if (!(gHistOutro->flags & 4) && (gHistOutro->flash[0].trig & 2)) {
        MsgWin_Open();
        switch (gProgress->subMenu) {
        case 4:
            HistOutro_GuideGoto(0, 0, 0);
        case 7:
            HistOutro_GuideGoto(0, 1, 0);
            break;
        default:
            HistOutro_GuideGoto(0, 0, 0);
            break;
        }
    }
    if (gHistOutro->flags & 0x10) {
        gHistOutro->scroll += 0x955555p-25f;
        if (gHistOutro->scroll >= gHistOutro->scrollMax) {
            gHistOutro->scroll = gHistOutro->scrollMax;
            gHistOutro->flags &= ~0x10;
        }
    }
}


void HistOutro_Input(s32 *result) {
    if (!(gHistOutro->flash[0].flags & 2)) {
        return;
    }
    if (!(gHistOutro->flags & 4)) {
        gHistOutro->flags |= 4;
    }
    if (gHistOutro->focus != 0) {
        return;
    }
    if (gPad[0].gamePressed & 0x200) {
        if (gHistOutro->flags & 0x10) {
            Voice_StopWithLip();
            gHistOutro->scroll = gHistOutro->scrollMax;
            gHistOutro->flags &= ~0x10;
        } else {
            gHistOutro->flags |= 1;
            gHistOutro->flags |= 2;
            gHistOutro->timer = 15;
        }
        Snd_PlaySe(1, 1);
    } else if (gPad[0].gamePressed & 0x1000) {
        gHistOutro->flags |= 1;
        gHistOutro->flags |= 2;
        gHistOutro->timer = 15;
        Snd_PlaySe(1, 1);
    }
}
# 393 "/src/src/menu/menu_b_c.c"
void HistOutro_UpdateStep(void) {
    SaveSlot * __ptr32 __uptr slot;

    if (gHistOutro->step == 0) {
        return;
    }
    switch (gHistOutro->step) {
    case 1:
        slot = gSaveData->slot;
        slot += gProgress->subMenu;
        slot->flags |= 0x10;
        gHistOutro->step++;
        gHistOutro->voiceLine = -1;
        break;
    case 2:
        gHistOutro->step = gProgress->subMenu * 50 + 101;
        break;
    case 51:
        Flash_StepFrames(&gHistOutro->flash[0], 1);
        MsgWin_Close();
        gHistOutro->step = 501;
        break;

    case 101:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 103:
    case 109:
    case 115:
    case 117:
    case 119:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 107:
    case 111:
    case 113:
    case 121:
    case 123:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 102:
    case 104:
    case 108:
    case 110:
    case 112:
    case 114:
    case 116:
    case 118:
    case 120:
    case 122:
    case 124:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 105:
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;

    case 151:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 153:
    case 155:
    case 159:
    case 163:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 161:
    case 167:
    case 169:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 152:
    case 154:
    case 156:
    case 160:
    case 162:
    case 164:
    case 168:
    case 170:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 165:
        HistOutro_GuideGoto(0, 0, 1);
        gHistOutro->step++;
        break;
    case 157:
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;

    case 201:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 207:
    case 213:
    case 221:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 205:
    case 209:
    case 211:
    case 215:
    case 217:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 202:
    case 206:
    case 208:
    case 210:
    case 212:
    case 214:
    case 216:
    case 218:
    case 222:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 203:
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;
    case 219:
        HistOutro_GuideGoto(0, 1, 1);
        gHistOutro->step++;
        break;
    case 223:
        HistOutro_GuideGoto(0, 0, 1);
        gHistOutro->step = 51;
        break;

    case 251:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 253:
    case 255:
    case 261:
    case 275:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 259:
    case 263:
    case 265:
    case 267:
    case 269:
    case 271:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 252:
    case 254:
    case 256:
    case 260:
    case 262:
    case 264:
    case 266:
    case 268:
    case 270:
    case 272:
    case 276:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 257:
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;
    case 273:
        HistOutro_GuideGoto(0, 1, 1);
        gHistOutro->step++;
        break;
    case 277:
        HistOutro_GuideGoto(0, 0, 1);
        gHistOutro->step = 51;
        break;

    case 301:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 305:
    case 307:
    case 311:
    case 313:
    case 315:
    case 319:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 303:
    case 309:
    case 317:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 302:
    case 304:
    case 306:
    case 308:
    case 310:
    case 312:
    case 314:
    case 316:
    case 318:
    case 320:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;

    case 351:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 357:
    case 373:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 355:
        gHistOutro->voiceLine++; gHistOutro->step++; gHistOutro->step++;
        break;
    case 359:
    case 361:
    case 363:
    case 365:
    case 367:
    case 369:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 352:
    case 356:
    case 358:
    case 360:
    case 362:
    case 364:
    case 366:
    case 368:
    case 370:
    case 374:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 353:
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;
    case 371:
        HistOutro_GuideGoto(0, 1, 1);
        gHistOutro->step++;
        break;
    case 375:
        HistOutro_GuideGoto(0, 0, 1);
        gHistOutro->step = 51;
        break;

    case 401:
        gHistOutro->speaker = (0); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 403:
    case 405:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 409:
    case 411:
    case 413:
    case 415:
    case 417:
    case 419:
    case 421:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 402:
    case 404:
    case 406:
    case 410:
    case 412:
    case 414:
    case 416:
    case 418:
    case 420:
    case 422:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 407:
        HistOutro_GuideGoto(0, 0, 1);
        HistOutro_GuideGoto(0, 1, 0);
        gHistOutro->step++;
        break;

    case 451:
        gHistOutro->speaker = (1); gHistOutro->voiceLine = gHistOutro->lineBase; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 455:
    case 461:
        gHistOutro->speaker = (0); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 457:
    case 459:
    case 463:
        gHistOutro->speaker = (1); gHistOutro->voiceLine++; Voice_PlayWithSubtitle(gHistOutro->subtitles, gHistOutro->voiceBase, gHistOutro->voiceLine); gHistOutro->step++;
        break;
    case 452:
    case 456:
    case 458:
    case 460:
    case 462:
    case 464:
        if (Voice_GetStat(0) == 5) { gHistOutro->step++; } else if (gPad[0].gamePressed & 0x200) { gHistOutro->step++; Snd_PlaySe(1, 1); };
        break;
    case 453:
        HistOutro_GuideGoto(0, 0, 0);
        gHistOutro->step++;
        break;

    case 106:
    case 158:
    case 166:
    case 204:
    case 220:
    case 258:
    case 274:
    case 354:
    case 372:
    case 408:
    case 454:
        if (gHistOutro->flash[0].trig & 4) { gHistOutro->step++; };
        break;
    case 125:
    case 321:
    case 465:
        HistOutro_GuideGoto(0, 0, 1);

    case 171:
    case 423:
        HistOutro_GuideGoto(0, 1, 1);
        gHistOutro->step = 51;
        break;
    case 501:
        gHistOutro->scroll = 0x0p0f;
        gHistOutro->scrollMax = gHistOutro->descr[gHistOutro->itemMax].count * 0xa00000p-18f + 0xe60000p-16f;
        gHistOutro->narrWait = 0;
        gHistOutro->narrLine = 0;
        gHistOutro->step++;
        break;
    case 502:
        if (gHistOutro->flash[0].trig & 1) {
            gHistOutro->flags |= 0x10;
            gHistOutro->step++;
        }
        break;
    case 503:
        if (gHistOutro->descr[gHistOutro->itemMax].delay[gHistOutro->narrLine] <= gHistOutro->narrWait++) {
            Voice_PlayWithSubtitle(0, 0x84B6,
                                   gHistOutro->descr[gHistOutro->itemMax].line + gHistOutro->narrLine);
            gHistOutro->narrWait = 0;
            gHistOutro->step++;
        }
        break;
    case 504:
        if (Voice_GetStat(0) == 5) {
            if (gHistOutro->descr[gHistOutro->itemMax].count <= ++gHistOutro->narrLine) {
                gHistOutro->step++;
            } else {
                gHistOutro->step--;
            }
        } else if (gPad[0].gamePressed & 0x1000) {
            gHistOutro->step = 551;
            Snd_PlaySe(1, 1);
        }
        break;
    case 505:
        gHistOutro->step = 0;
        break;
    case 551:
        gHistOutro->step = 0;
        gHistOutro->flags |= 1;
        gHistOutro->flags |= 2;
        gHistOutro->timer = 15;
        break;
    }
}


s32 HistOutro_Run(s32 section) {
    s32 result = 1;

    HistOutro_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            HistOutro_Update();
            HistOutro_UpdateStep();
        }
        HistOutro_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gHistOutro->flags & 8) && (gHistOutro->flash[0].flags & 2)) {
                gHistOutro->flags |= 8;
                gHistOutro->step = 1;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            StreamSe_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gHistOutro->flags & 2) {
            if (--gHistOutro->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gHistOutro->step == 0) {
            HistOutro_Input(&result);
        }
    }
    if (gProgress->subMenu == 6 && !(gSaveData->slot[8].flags & 1)) {
        result = 1;
    } else {
        result = 0;
    }
    HistOutro_Term();
    Dma_ResetBuffers();
    return result;
}
# 832 "/src/src/menu/menu_b_c.c"
s32 Hist_Main(void) {
    s32 done = 0;
    s32 result = 1;
    s32 r;
    s32 played;

    if (gMenuArc2 == 0) { gMenuArc2 = File_LoadSync(gProgress->baseFile + 0xC, 0, 0); };
    do {
        switch (gProgress->mode) {
        case 6:
            Bgm_Play(0x10B18);
            r = HistSel_Run(1);
            Adx_StopAll();
            gProgress->prevMode = gProgress->mode;
            switch (r) {
            case 0:
                gProgress->mode = 4;
                result = 0;
                done = 1;
                break;
            case 1:
                gProgress->mode = 7;
                break;
            case 2:
                gProgress->mode = 3;
                break;
            }
            break;
        case 7:
            if (ModeMenu_Run(2)) {
                Adx_StopAll();
                gProgress->mode = 8;
                done = 1;
            } else {
                Adx_StopAll();
                gProgress->mode = 6;
            }
            break;
        case 8:
            played = 1;
            r = HistResult_Run(3);
            if (r) {
                Adx_StopAll();
                gProgress->prevMode = gProgress->mode;
                switch (r) {
                case 1:
                    gProgress->mode = 10;
                    break;
                case 2:
                    gProgress->mode = 9;
                    break;
                }
            } else {
                Adx_StopAll();
                gProgress->prevMode = gProgress->mode; gProgress->mode = (7);
            }
            break;
        case 9:
            played = 1;
            r = HistOutro_Run(2);
            Adx_StopAll();
            gProgress->prevMode = gProgress->mode;
            switch (r) {
            case 0:
                gProgress->mode = 10;
                break;
            case 1:
                gProgress->mode = 3;
                break;
            }
            break;
        case 10:
            played = 1;
            r = HistSave_Run(4);
            Adx_StopAll();
            gProgress->prevMode = gProgress->mode;
            switch (r) {
            case 0:
                gProgress->mode = 6;
                break;
            case 1:
                gProgress->mode = 7;
                break;
            }
            break;
        case 3:
            if ((gMenuArc2) != 0) { Heap_Free(gMenuArc2); (gMenuArc2) = 0; };
            PadWatch_SetEnabled(0);
            Movie_PlayEnding();
            PadWatch_SetEnabled(1);
            Adx_StopAll();
            gSaveData->slot[8].flags |= 1;
            gSaveData->bgmBits |= 0x80;
            switch (gProgress->prevMode) {
            case 6:
                gProgress->prevMode = gProgress->mode; gProgress->mode = (6);
                break;
            case 9:
                gSaveData->slot[8].flags |= 2;
                gProgress->prevMode = gProgress->mode; gProgress->mode = (10);
                break;
            }
            if (gMenuArc2 == 0) { gMenuArc2 = File_LoadSync(gProgress->baseFile + 0xC, 0, 0); };
            break;
        }
        sceGsSyncPath(0, 0);
    } while (!done);
    if ((gMenuArc2) != 0) { Heap_Free(gMenuArc2); (gMenuArc2) = 0; };
    return result;
}
