# 1 "/src/src/menu/menu_a_d.c"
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
# 1 "/src/src/menu/menu_a_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_a_d.c" 2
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
# 3 "/src/src/menu/menu_a_d.c" 2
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
# 4 "/src/src/menu/menu_a_d.c" 2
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
# 5 "/src/src/menu/menu_a_d.c" 2

ModeMenu * __ptr32 __uptr gModeMenu = 0;
# 15 "/src/src/menu/menu_a_d.c"
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetRect(MTextBox *box, s32 a, s32 b, s32 c, s32 d);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);





s32 ModeMenu_GetLine(s32 menu, s32 item) {
    s32 count[8] = { 3, 4, 7, 5, 16, 5, 4, 4 };
    s32 line = 0;
    s32 i;

    for (i = 0; i < menu; i++) {
        line += count[i];
    }
    line += item;
    switch (line) {
    case 20:
        line = 21;
        break;
    case 21:
        line = 22;
        break;
    case 22:
        line = 23;
        break;
    case 23:
        line = 20;
        break;
    }
    return line;
}


void ModeMenu_UpdateImage(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gModeMenu->loadState) {
    case 5:
        gModeMenu->loadState = 6;
        break;
    case 6:
        if (gModeMenu->flags & 0x40) {
            gModeMenu->flags ^= 0x40;
        }
        gModeMenu->loadState = 1;
        break;
    case 1:
        File_CancelRequests();
        File_Request(gModeMenu->imageBase + gModeMenu->items[gModeMenu->cursor[0]], gModeMenu->imageFile, 0x1C000);
        gModeMenu->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gModeMenu->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gModeMenu->imageFile, gModeMenu->imageRes, 0);
        res = gModeMenu->imageRes;
        Res_RelocateOffsets(&res, res, res);
        gModeMenu->tex[9] = ((res)->tex + (0) * 0x40);
        gModeMenu->flags |= 0x80;
        gModeMenu->loadState = 4;
        break;
    case 4:
        if (gModeMenu->flags & 0x40) {
            gModeMenu->tex[9] = 0;
            gModeMenu->loadState = 6;
        }
        break;
    }
}


void ModeMenu_ChangeImage(void) {
    if (gModeMenu->flags & 0x80) {
        gModeMenu->flags ^= 0x80;
    } else {
        gModeMenu->loadState = 5;
    }
    gModeMenu->flags |= 0x40;
}
# 119 "/src/src/menu/menu_a_d.c"
void ModeMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gModeMenu = Heap_Alloc(0x33C, 0x20, 0, 2);
    memset(gModeMenu, 0, 0x33C);
    gModeMenu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc2) + ((((u32 * __ptr32 __uptr )(gMenuArc2))[section] >> 2) << 2));
    gModeMenu->res = Sprite_Unpack(gModeMenu->pack, 0, 0);
    gModeMenu->file = File_LoadSync(gProgress->baseFile + gProgress->subMenu + 0x10, 0, 0);
    gModeMenu->fileRes = Sprite_Unpack(gModeMenu->file, 0, 0);
    ModeBg_Init(gModeMenu->fileRes);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    switch (gProgress->subMenu) {
    case 0:
        gModeMenu->tex[10] = ((res)->tex + (0) * 0x40); gModeMenu->tex[11] = ((res)->tex + (1) * 0x40); gModeMenu->tex[12] = ((res)->tex + (3) * 0x40);
        break;
    case 1:
        gModeMenu->tex[13] = ((res)->tex + (0) * 0x40); gModeMenu->tex[14] = ((res)->tex + (1) * 0x40); gModeMenu->tex[15] = ((res)->tex + (3) * 0x40);
        break;
    case 2:
        gModeMenu->tex[16] = ((res)->tex + (0) * 0x40); gModeMenu->tex[17] = ((res)->tex + (1) * 0x40); gModeMenu->tex[18] = ((res)->tex + (3) * 0x40);
        break;
    case 3:
        gModeMenu->tex[19] = ((res)->tex + (0) * 0x40); gModeMenu->tex[21] = ((res)->tex + (1) * 0x40); gModeMenu->tex[20] = ((res)->tex + (3) * 0x40);
        break;
    case 4:
        gModeMenu->tex[22] = ((res)->tex + (0) * 0x40); gModeMenu->tex[23] = ((res)->tex + (1) * 0x40); gModeMenu->tex[24] = ((res)->tex + (3) * 0x40);
        break;
    case 5:
        gModeMenu->tex[25] = ((res)->tex + (0) * 0x40); gModeMenu->tex[26] = ((res)->tex + (1) * 0x40); gModeMenu->tex[27] = ((res)->tex + (3) * 0x40);
        break;
    case 6:
        gModeMenu->tex[28] = ((res)->tex + (0) * 0x40); gModeMenu->tex[29] = ((res)->tex + (1) * 0x40); gModeMenu->tex[30] = ((res)->tex + (3) * 0x40);
        break;
    case 7:
        gModeMenu->tex[31] = ((res)->tex + (0) * 0x40); gModeMenu->tex[32] = ((res)->tex + (1) * 0x40); gModeMenu->tex[33] = ((res)->tex + (3) * 0x40);
        break;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gModeMenu->tex[8] = ((res)->tex + (0) * 0x40);
    gModeMenu->tex[7] = ((res)->tex + (1) * 0x40);
    gModeMenu->tex[34] = ((res)->tex + (2) * 0x40);
    gModeMenu->tex[38] = ((res)->tex + (4) * 0x40);
    gModeMenu->tex[0] = ((res)->tex + (5) * 0x40);
    gModeMenu->tex[6] = ((res)->tex + (6) * 0x40);
    gModeMenu->tex[5] = ((res)->tex + (7) * 0x40);
    gModeMenu->tex[3] = ((res)->tex + (8) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gModeMenu->tex[2] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gModeMenu->tex[4] = ((res)->tex + (0) * 0x40);
    gModeMenu->tex[36] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gModeMenu->tex[37] = ((res)->tex + (0) * 0x40);
    gModeMenu->tex[1] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gModeMenu->tex[35] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gModeMenu->flash[0], ((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[3] >> 2) << 2)), gModeMenu->tex);
    Flash_Play(&gModeMenu->flash[0], 1);
    gModeMenu->msgText = ((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[4] >> 2) << 2));
    gModeMenu->subtitles = ((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[5] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[8] >> 2) << 2)), gModeMenu->msgText, 1, 0);
    gModeMenu->text = ((u8 * __ptr32 __uptr )(gModeMenu->res) + ((((u32 * __ptr32 __uptr )(gModeMenu->res))[6] >> 2) << 2));

    switch (gProgress->subMenu) {
    case 0:
        gModeMenu->itemMax = (3); gModeMenu->voiceBase = (0x8537); gModeMenu->lineBase = (0x13); gModeMenu->imageBase = (0x3CE);
        break;
    case 1:
        gModeMenu->itemMax = (4); gModeMenu->voiceBase = (0x8423); gModeMenu->lineBase = (0xC); gModeMenu->imageBase = (0x3D1);
        break;
    case 2:
        gModeMenu->itemMax = (7); gModeMenu->voiceBase = (0x83B4); gModeMenu->lineBase = (0x12); gModeMenu->imageBase = (0x3D5);
        break;
    case 3:
        gModeMenu->itemMax = (5); gModeMenu->voiceBase = (0x83DB); gModeMenu->lineBase = (0x15); gModeMenu->imageBase = (0x3DC);
        break;
    case 4:
        gModeMenu->itemMax = (16); gModeMenu->voiceBase = (0x8484); gModeMenu->lineBase = (0x13); gModeMenu->imageBase = (0x3E1);
        break;
    case 5:
        gModeMenu->itemMax = (5); gModeMenu->voiceBase = (0x8440); gModeMenu->lineBase = (0x14); gModeMenu->imageBase = (0x3F1);
        break;
    case 6:
        gModeMenu->itemMax = (4); gModeMenu->voiceBase = (0x8402); gModeMenu->lineBase = (0x10); gModeMenu->imageBase = (0x3F6);
        break;
    case 7:
        gModeMenu->itemMax = (4); gModeMenu->voiceBase = (0x8466); gModeMenu->lineBase = (0xE); gModeMenu->imageBase = (0x3FA);
        break;
    }

    for (i = 0; i < gModeMenu->itemMax; i++) {
        SaveSlot * __ptr32 __uptr slot = &gSaveData->slot[gProgress->subMenu];

        if (slot->val[0] & (s32)(1U << i)) {
            gModeMenu->items[gModeMenu->itemCount++] = i;
        }
    }
    for (i = gModeMenu->itemCount; i < 3; i++) {
        gModeMenu->items[gModeMenu->itemCount++] = gModeMenu->itemMax;
    }
    gModeMenu->descr = (ModeMenuDescr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gModeMenu->fileRes) + ((((u32 * __ptr32 __uptr )(gModeMenu->fileRes))[6] >> 2) << 2));
    if (gProgress->subMenu == 7) {
        gModeMenu->descr->count = 2;
    }
    if (gProgress->prevMode == 10 || gProgress->prevMode == 8) {
        for (i = 0; i < gModeMenu->itemCount; i++) {
            if (gModeMenu->items[i] == gProgress->subMenuItem) {
                gModeMenu->cursor[0] = i;
                break;
            }
        }
    }
    gModeMenu->top = gModeMenu->cursor[0];
    gModeMenu->bottom = gModeMenu->top + 2;
    while (gModeMenu->bottom >= gModeMenu->itemCount) {
        gModeMenu->top--;
        gModeMenu->bottom--;
    }
    gModeMenu->imageFile = Heap_Alloc(0x1C000, 0x40, 0, 2);
    gModeMenu->imageRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    gModeMenu->loadState = 1;
    gModeMenu->voiceLine = -1;
    gModeMenu->blink = Rand_Range(0x20);
    for (i = 0; i < 3; i++) {
        TextBox_Init(&gModeMenu->box[i], gModeMenu->text, 0);
        TextBox_SetUnk80(&gModeMenu->box[i], 1);
        TextBox_SetUnk50(&gModeMenu->box[i], 1);
        TextBox_SetRect(&gModeMenu->box[i], 0, 0x200, 0, 0x1A1);
    }

    switch (gProgress->subMenu) {
    case 0:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDC);
        break;
    case 1:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDD);
        break;
    case 2:
        Bgm_Play(0x10B1C);
        StreamSe_PlayDefault(0, 0x10BDE);
        break;
    case 3:
    case 4:
        Bgm_Play(0x10B1C);
        break;
    case 5:
        Bgm_Play(0x10B1E);
        break;
    case 6:
        Bgm_Play(0x10B28);
        break;
    case 7:
        Bgm_Play(0x10B1C);
        break;
    }
}
# 286 "/src/src/menu/menu_a_d.c"
void ModeMenu_Term(void) {
    s32 i;

    ModeBg_Term();
    MsgWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gModeMenu->flash[i]);
    }
    if ((gModeMenu->imageRes) != 0) { Heap_Free(gModeMenu->imageRes); (gModeMenu->imageRes) = 0; };
    if ((gModeMenu->imageFile) != 0) { Heap_Free(gModeMenu->imageFile); (gModeMenu->imageFile) = 0; };
    if ((gModeMenu->fileRes) != 0) { Heap_Free(gModeMenu->fileRes); (gModeMenu->fileRes) = 0; };
    if ((gModeMenu->file) != 0) { Heap_Free(gModeMenu->file); (gModeMenu->file) = 0; };
    if ((gModeMenu->res) != 0) { Heap_Free(gModeMenu->res); (gModeMenu->res) = 0; };
    if ((gModeMenu) != 0) { Heap_Free(gModeMenu); (gModeMenu) = 0; };
}





void ModeMenu_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char sub[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;

    ModeBg_Draw();
    flash = &gModeMenu->flash[0];
    sprintf(name, "mc_guide_%02d", gProgress->subMenu);
    sprintf(sub, "mc_guide_%02d_eye", gProgress->subMenu);
    Flash_FindLabel(flash, name, sub, &ref);
    FlashAnim_Blink(flash, &ref, &gModeMenu->blink, 0);
    sprintf(sub, "mc_guide_%02d_mouth", gProgress->subMenu);
    Flash_FindLabel(flash, name, sub, &ref);
    FlashAnim_Talk(flash, &ref, &gModeMenu->talk, 0);

    if (gModeMenu->flags & 0x80) {
        gModeMenu->imageAlpha += 0x999999p-27f;
        if (gModeMenu->imageAlpha >= 0x800000p-23f) {
            gModeMenu->imageAlpha = 0x800000p-23f;
        }
    } else {
        gModeMenu->imageAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, 0, "mc_image_l_1", &ref);
    Flash_ClipSetFlags(flash, &ref, 0x80, 1);
    Flash_FindLabel(flash, 0, "mc_battle_mask", &ref);
    Flash_ClipSetAlpha(flash, &ref, gModeMenu->imageAlpha);
    Flash_ClipSetFlags(flash, &ref, 0x100, 1);

    uv.x0 = 0;
    uv.y0 = (gModeMenu->items[gModeMenu->cursor[0]] % 4) * 0x40;
    uv.x1 = 0x200;
    uv.y1 = uv.y0 + 0x40;
    Flash_FindLabel(flash, 0, "mc_battle_text_1", &ref);
    Flash_ClipSetAlpha(flash, &ref, gModeMenu->imageAlpha);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_ClipSetTex(flash, &ref, gModeMenu->items[gModeMenu->cursor[0]] / 4);

    Flash_FindLabel(flash, 0, "mc_clear", &ref);
    if ((gSaveData->slot[gProgress->subMenu].val[1] & (s32)(1U << (gModeMenu->items[gModeMenu->cursor[0]])))) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetAlpha(flash, &ref, gModeMenu->imageAlpha);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    for (i = 0; i < 2; i++) {
        uv.y0 = 0;
        uv.x0 = i * 0x20;
        uv.x1 = uv.x0 + 0x20;
        uv.y1 = 0x20;
        switch (i) {
        case 0:
            Flash_FindLabel(flash, "mc_yajirusi_left", "mc_yajirusi_icon_left", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, gModeMenu->top != 0);
            break;
        case 1:
            Flash_FindLabel(flash, "mc_yajirusi_right", "mc_yajirusi_icon_right", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, gModeMenu->bottom != gModeMenu->itemCount - 1);
            break;
        }
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_icon_new", &ref);
        if (gModeMenu->items[gModeMenu->top + i] != gModeMenu->itemMax &&
            (gSaveData->slot[gProgress->subMenu].val[2] & (s32)(1U << (gModeMenu->items[gModeMenu->top + i])))) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_image_s", &ref);
        Flash_ClipSetTex(flash, &ref, gModeMenu->items[gModeMenu->top + i]);
    }
    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_menu_plate_%d", i + 4);
        Flash_FindLabel(flash, name, "mc_icon_new", &ref);
        if (gModeMenu->items[gModeMenu->extra] != gModeMenu->itemMax &&
            (gSaveData->slot[gProgress->subMenu].val[2] & (s32)(1U << (gModeMenu->items[gModeMenu->extra])))) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_image_s", &ref);
        Flash_ClipSetTex(flash, &ref, gModeMenu->items[gModeMenu->extra]);
    }

    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_episode_text_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i >= gModeMenu->descr[gModeMenu->items[gModeMenu->cursor[0]]].count) {
            TextBox_AttachLine(flash, &ref, 0, -(s32)gModeMenu->scroll, -1, &gModeMenu->box[i]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, -(s32)gModeMenu->scroll,
                               gModeMenu->descr[gModeMenu->items[gModeMenu->cursor[0]]].line + i, &gModeMenu->box[i]);
        }
    }
    Flash_FindLabel(flash, 0, "mc_episode_next", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, (gModeMenu->flags >> 5) & 1);

    for (i = 0; i < 1; i++) {
        Flash_Draw(&gModeMenu->flash[i]);
    }
    Font_FlushAll();
    MsgWin_Draw(0, 0, gModeMenu->voiceLine);
}






extern void Voice_StopWithLip(void);
extern void StreamSe_FadeOutStep(s32 se);
extern void BattleSetup_Clear(void);
extern void BattleSetup_SetScript(s32 script);




void ModeMenu_Update(void) {
    s32 i;

    if ((gModeMenu->flags & 8) &&
        (gModeMenu->voiceLine == gModeMenu->lineBase || gModeMenu->voiceLine == gModeMenu->lineBase + 3)) {
        if (Voice_GetStat(0) == 5) {
            gModeMenu->voiceLine = ((gModeMenu)->items[(gModeMenu)->cursor[0]]) + gModeMenu->lineBase + 4;
            Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine);
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gModeMenu->flash[i]);
    }
    if (!(gModeMenu->flags & 4) && (gModeMenu->flash[0].trig & 2)) {
        MsgWin_Open();
    }
    if (gModeMenu->flags & 0x10) {
        gModeMenu->scroll += 0xeeeeeep-26f;
        if (gModeMenu->scroll >= gModeMenu->scrollMax) {
            gModeMenu->scroll = gModeMenu->scrollMax;
            gModeMenu->flags &= ~0x10;
            gModeMenu->flags |= 0x20;
        }
    }
}


void ModeMenu_PlateGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gModeMenu->flash[movie];

    if (kind == 0) {
        sprintf(name, "mc_menu_plate_%d", gModeMenu->cursor[0] - gModeMenu->top + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, label);
    }
}
# 482 "/src/src/menu/menu_a_d.c"
void ModeMenu_Input(s32 *result) {
    if (!(gModeMenu->flash[0].flags & 2)) {
        return;
    }
    if (!(gModeMenu->flags & 4)) {
        ModeMenu_PlateGoto(0, 0, "fl_on_start");
        gModeMenu->flags |= 4;
    }
    switch (gModeMenu->focus) {
    case 0:
        if (gPad[0].gameRepeat & 1) {
            gModeMenu->unk124 = 0;
            if (gModeMenu->cursor[gModeMenu->focus] > 0 &&
                gModeMenu->items[gModeMenu->cursor[gModeMenu->focus] - 1] != gModeMenu->itemMax) {
                ModeMenu_PlateGoto(0, 0, "fl_off_start");
                gModeMenu->cursor[gModeMenu->focus]--;
                if (gModeMenu->cursor[gModeMenu->focus] < gModeMenu->top) {
                    Flash_GotoLabel(&gModeMenu->flash[0], "fl_battle_right", 1);
                    gModeMenu->extra = gModeMenu->bottom;
                    gModeMenu->top--;
                    gModeMenu->bottom--;
                }
                ModeMenu_PlateGoto(0, 0, "fl_on_start"); gModeMenu->voiceLine = (((gModeMenu)->items[(gModeMenu)->cursor[0]]) + gModeMenu->lineBase + 4); Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine); ModeMenu_ChangeImage(); Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 2) {
            gModeMenu->unk124 = 0;
            if (gModeMenu->cursor[gModeMenu->focus] < gModeMenu->itemCount - 1 &&
                gModeMenu->items[gModeMenu->cursor[gModeMenu->focus] + 1] != gModeMenu->itemMax) {
                ModeMenu_PlateGoto(0, 0, "fl_off_start");
                gModeMenu->cursor[gModeMenu->focus]++;
                if (gModeMenu->cursor[gModeMenu->focus] > gModeMenu->bottom) {
                    Flash_GotoLabel(&gModeMenu->flash[0], "fl_battle_left", 1);
                    gModeMenu->extra = gModeMenu->top;
                    gModeMenu->top++;
                    gModeMenu->bottom++;
                }
                ModeMenu_PlateGoto(0, 0, "fl_on_start"); gModeMenu->voiceLine = (((gModeMenu)->items[(gModeMenu)->cursor[0]]) + gModeMenu->lineBase + 4); Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine); ModeMenu_ChangeImage(); Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            gModeMenu->unk124 = 0;
            ModeMenu_PlateGoto(0, 0, "fl_ok");
            gModeMenu->step = 1;
            gModeMenu->scroll = 0x0p0f;
            gModeMenu->scrollMax = gModeMenu->descr[((gModeMenu)->items[(gModeMenu)->cursor[0]])].count * 0xa00000p-18f + 0xa00000p-16f;
            gModeMenu->flags &= ~0x20;
            gModeMenu->focus = 1;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gModeMenu->unk124 = 0;
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if (gPad[0].gamePressed & 0x1200) {
            gModeMenu->flags |= 1;
            gModeMenu->flags |= 2;
            gModeMenu->timer = 15;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            ModeMenu_PlateGoto(0, 0, "fl_on_start");
            Flash_GotoLabel(&gModeMenu->flash[0], "fl_battle_cansel", 1);
            MsgWin_Open();
            gModeMenu->voiceLine = (gModeMenu->cursor[0] + gModeMenu->lineBase + 4); Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine);
            gModeMenu->focus = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void ModeMenu_UpdateStep(void) {
    if (gModeMenu->step == 0) {
        return;
    }
    switch (gModeMenu->step) {
    case 1:
        gModeMenu->voiceLine = (gModeMenu->lineBase + 1); Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine);
        gModeMenu->step++;
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            gModeMenu->step++;
        } else if (gPad[0].gamePressed & 0x200) {
            gModeMenu->step++;
            Voice_StopWithLip();
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        Flash_GotoLabel(&gModeMenu->flash[0], "fl_battle_ok", 1);
        MsgWin_Close();
        gModeMenu->step++;
        break;
    case 4:
        gModeMenu->step = 51;
        break;
    case 51:
        gModeMenu->narrWait = 0;
        gModeMenu->narrLine = 0;
        gModeMenu->step++;
        break;
    case 52:
        if (gModeMenu->flash[0].trig & 1) {
            gModeMenu->flags |= 0x10;
            gModeMenu->step++;
        }
        break;
    case 53:
        if (gModeMenu->descr[((gModeMenu)->items[(gModeMenu)->cursor[0]])].delay[gModeMenu->narrLine] <= gModeMenu->narrWait++) {
            Voice_PlayWithSubtitle(0, 0x84B6,
                                   gModeMenu->descr[((gModeMenu)->items[(gModeMenu)->cursor[0]])].line + gModeMenu->narrLine);
            gModeMenu->narrWait = 0;
            gModeMenu->step++;
        }
        break;
    case 54:
        if (Voice_GetStat(0) == 5) {
            if (gModeMenu->descr[((gModeMenu)->items[(gModeMenu)->cursor[0]])].count <= ++gModeMenu->narrLine) {
                gModeMenu->step++;
            } else {
                gModeMenu->step--;
            }
        } else if (gPad[0].gamePressed & 0x1000) {
            gModeMenu->step = 101;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            ModeMenu_PlateGoto(0, 0, "fl_on_start");
            Flash_GotoLabel(&gModeMenu->flash[0], "fl_battle_cansel", 1);
            MsgWin_Open();
            gModeMenu->voiceLine = (gModeMenu->cursor[0] + gModeMenu->lineBase + 4); Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine);
            gModeMenu->narrWait = 0;
            gModeMenu->narrLine = 0;
            gModeMenu->step++;
            gModeMenu->focus = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 55:
        gModeMenu->step = 0;
        break;
    case 101:
        gModeMenu->step = 0;
        gModeMenu->flags |= 1;
        gModeMenu->flags |= 2;
        gModeMenu->timer = 15;
        break;
    }
}


s32 ModeMenu_Run(s32 section) {
    s32 result = 1;

    ModeMenu_Init(section);
    if (gProgress->prevMode == 6) {
        ColorFade_StartIn(0xFF, 0xFF, 0xFF, 0x14);
    } else {
        ColorFade_StartIn(0, 0, 0, 0x14);
    }
    while (1) {
        Gfx_BeginFrame();
        ModeMenu_UpdateImage();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            ModeMenu_Update();
            ModeMenu_UpdateStep();
        }
        ModeMenu_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gModeMenu->flags & 8) && (gModeMenu->flash[0].flags & 2)) {
                gModeMenu->flags |= 8;
                {
                    SaveSlot * __ptr32 __uptr slot = &gSaveData->slot[gProgress->subMenu];

                    if (slot->flags & 0x40) {
                        gModeMenu->voiceLine = gModeMenu->lineBase + 3;
                        slot = gSaveData->slot;
                        slot += gProgress->subMenu;
                        slot->flags &= ~0x40;
                    } else {
                        gModeMenu->voiceLine = gModeMenu->lineBase;
                    }
                }
                Voice_PlayWithSubtitle(gModeMenu->subtitles, gModeMenu->voiceBase, gModeMenu->voiceLine);
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            StreamSe_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if (gModeMenu->loadState != 4) {
                continue;
            }
            break;
        } else if (gModeMenu->flags & 2) {
            if (--gModeMenu->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                gProgress->subMenuItem = ((gModeMenu)->items[(gModeMenu)->cursor[0]]);
            }
        } else if (gModeMenu->step == 0) {
            ModeMenu_Input(&result);
        }
    }
    if (result) {
        gSaveData->slot[gProgress->subMenu].val[2] &= ~(1 << ((gModeMenu)->items[(gModeMenu)->cursor[0]]));
        BattleSetup_Clear();
        BattleSetup_SetScript(ModeMenu_GetLine(gProgress->subMenu, ((gModeMenu)->items[(gModeMenu)->cursor[0]])));
    }
    ModeMenu_Term();
    Dma_ResetBuffers();
    return result;
}
