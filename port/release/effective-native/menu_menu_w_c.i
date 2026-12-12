# 1 "/src/src/menu/menu_w_c.c"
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
# 1 "/src/src/menu/menu_w_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_w_c.c" 2
# 1 "include/menu/menu_x.h" 1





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
# 7 "include/menu/menu_x.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 24 "include/menu/menu_x.h"
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void StreamSe_FadeOutStep(s32 se);
extern void Bgm_Stop(void);
extern void Bgm_SetVolume(s32 volume);
extern void SndOpt_Apply(void);
extern void BgmList_ApplyUnlocks(s32 *count, s32 *ids);
# 47 "include/menu/menu_x.h"
extern void DcSave_Init(void *dialogPack);
extern void DcSave_Term(void);
extern void DcSave_Start(void);
extern void DcSave_Update(void);
extern s32 DcSave_GetState(void);
extern s32 DcSave_IsDone(void);
extern s32 DcSave_IsStarted(void);
# 64 "include/menu/menu_x.h"
typedef struct EvoTop {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[13];
               s32 blink;
               s32 talk;
               void * __ptr32 __uptr subtitles;
               void * __ptr32 __uptr msgText;
               u8 unk7C[0x3C];
               s32 cursor;
               s32 voiceLine;
               s32 result;
               s32 timer;
               s32 flags;
               f32 cloud;
} EvoTop;
# 96 "include/menu/menu_x.h"
void EvoTop_PlayVoice(EvoTop *m, s32 line);
s32 EvoTop_Wrap(s32 value, s32 min, s32 max);
void EvoTop_SetPlate(EvoTop *m, s32 on);
void EvoTop_SetPlateText(EvoTop *m);
void EvoTop_Advance(EvoTop *m);
void EvoTop_Init(EvoTop *m, s32 section);







typedef struct Option {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[51];
                s32 cursor;
                s32 state;
                s32 page;
                s32 bgmVolume;
                s32 seVolume;
                s32 bgmCursor;
                s32 bgmTop;
                s32 bgmBottom;
                s32 bgmExtra;
                s32 value;
                s32 voiceLine;
                s32 picker;
                s32 unk134;
                s32 pad;
                s32 fromPage;
                s32 ctrlKind;
                s32 screenX;
                s32 screenY;
                s32 type;
                s32 typePrev;
                s32 blink;
                s32 talk;
                s32 resetStep;
                s32 keyRow;
                s32 markX;
                s32 markY;
                s32 arrowX;
                s32 arrowY;
                s32 keyOld;
                s32 valueOld;
                s32 keyCursor;
                s32 keyEdit;
                s32 keyHeld;
                s32 mcBusy;
                s32 started;
                s32 greeted;
                s32 unk194;
                s32 dirty;
                s32 * __ptr32 __uptr bgmIds;
                s32 bgmCount;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr dialogMsg;
                void * __ptr32 __uptr subtitles;
                u8 unk1B0[0x3C];
                s32 key[2][8];
} Option;
# 192 "include/menu/menu_x.h"
extern Option * __ptr32 __uptr gOption;
# 208 "include/menu/menu_x.h"
void Option_Draw(void);
void Option_PlateGoto(s32 unused, s32 clip, char *label);
s32 Option_SetKeyMark(s32 row);
void Option_UpdateReset(void);
void Option_DimPickers(void);
void Option_OnSaved(void);
void Option_Term(void);

void EvoTop_Term(EvoTop *m);
void EvoTop_Draw(EvoTop *m);
void EvoTop_Input(EvoTop *m);
s32 EvoTop_Leave(EvoTop *m);
s32 EvoTop_Run(s32 section);
s32 OptMode_Main(void);
s32 Option_Init(s32 section);
s32 Option_Run(s32 section);
s32 Option_Input(void);
# 3 "/src/src/menu/menu_w_c.c" 2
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
# 4 "/src/src/menu/menu_w_c.c" 2
# 27 "/src/src/menu/menu_w_c.c"
extern void MsgWin_Init4(void *pack, void *text, s32 side, void *arg) __asm__("MsgWin_Init");


void EvoTop_PlayVoice(EvoTop *menu, s32 line) {
    Voice_PlayWithSubtitle(menu->subtitles, 0x86C9, line);
    menu->voiceLine = line;
}


s32 EvoTop_Wrap(s32 value, s32 min, s32 max) {
    if (value < min) {
        value = max;
    } else if (value > max) {
        value = min;
    }
    return value;
}


static inline void EvoTop_ClipOnOff(MFlash *flash, char *name, s32 on) {
    MFlashRef ref;

    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void EvoTop_SetPlate(EvoTop *menu, s32 on) {
    char name[256];
    MFlash * __ptr32 __uptr flash = &menu->flash[0];

    sprintf(name, "mc_menu_plate_%d", menu->cursor + 1);
    EvoTop_ClipOnOff(flash, name, on);
}


static inline void EvoTop_ClipSetUv(MFlash *flash, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


void EvoTop_SetPlateText(EvoTop *menu) {
    MFlashUv uv;
    char name[256];
    MFlash * __ptr32 __uptr flash = &menu->flash[0];
    s32 i;

    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        EvoTop_ClipSetUv(flash, name, "mc_menu_text_on", &uv);
        EvoTop_ClipSetUv(flash, name, "mc_menu_text_off", &uv);
    }
}



static inline void EvoTop_PlateOk(EvoTop *m) {
    MFlashRef ref;
    char name[0x100];

    sprintf(name, "mc_menu_plate_%d", m->cursor + 1);
    Flash_FindLabel(&m->flash[0], 0, name, &ref);
    Flash_ClipGotoLabel(&m->flash[0], &ref, "fl_ok");
}


void EvoTop_Advance(EvoTop *menu) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&menu->flash[i]);
    }
}






static inline u8 *EvoTop_Section(EvoTop *menu, s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(menu->res) + ((((u32 * __ptr32 __uptr )(menu->res))[n] >> 2) << 2));
}
# 128 "/src/src/menu/menu_w_c.c"
void EvoTop_Init(EvoTop *menu, s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    MFlash * __ptr32 __uptr flash = &menu->flash[0];

    menu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc7) + ((((u32 * __ptr32 __uptr )(gMenuArc7))[section] >> 2) << 2));
    menu->res = Sprite_Unpack(menu->pack, 0, 0);

    res = (MTexRes * __ptr32 __uptr )EvoTop_Section(menu, 4, "host:data/ps2/test/main/evoZ/" "EvoZ_TEX_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->tex[0] = ((res)->tex + (0) * 0x40);
    menu->tex[1] = ((res)->tex + (1) * 0x40);
    menu->tex[2] = ((res)->tex + (2) * 0x40);
    menu->tex[3] = ((res)->tex + (3) * 0x40);
    menu->tex[7] = ((res)->tex + (4) * 0x40);
    menu->tex[9] = ((res)->tex + (5) * 0x40);
    menu->tex[10] = ((res)->tex + (6) * 0x40);
    menu->tex[11] = ((res)->tex + (7) * 0x40);
    res = (MTexRes * __ptr32 __uptr )EvoTop_Section(menu, 2, "host:data/ps2/test/main/evoZ/" "EvoZ_Cririn_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->tex[4] = ((res)->tex + (0) * 0x40);
    menu->tex[5] = ((res)->tex + (1) * 0x40);
    menu->tex[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )EvoTop_Section(menu, 5, "host:data/ps2/test/main/evoZ/" "EvoZ_TEXT_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->tex[8] = ((res)->tex + (0) * 0x40);
    menu->tex[12] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )EvoTop_Section(menu, 1, "host:data/ps2/test/main/evoZ/" "EvoZ_Top_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->bg = res;

    res = (MTexRes * __ptr32 __uptr )EvoTop_Section(menu, 3, "host:data/ps2/test/main/evoZ/" "EvoZ_Title_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    ({ __auto_type __r2l1 = (res); __auto_type __r2l2 = (EvoTop_Section(menu, 9, "host:data/ps2/test/main/evoZ/" "if_title_line_PS2_.pak")); IconWin_Init(__r2l2, __r2l1); });
    IconWin_Open();

    menu->msgText = EvoTop_Section(menu, 7, "host:data/ps2/test/main/evoZ/" "ez_msg_JP_PS2_.pak");
    ({ __auto_type __r2l3 = (menu->unk7C); __auto_type __r2l4 = (menu->msgText); __auto_type __r2l5 = (EvoTop_Section(menu, 8, "host:data/ps2/test/main/evoZ/" "if_msg_window_PS2_.pak")); MsgWin_Init4(__r2l5, __r2l4, 1, __r2l3); });
    MsgWin_Open();

    menu->subtitles = EvoTop_Section(menu, 10, "host:data/ps2/test/main/evoZ/" "evoz_lips_PS2_.pak");
    ({ __auto_type __r2l6 = (menu->tex); __auto_type __r2l7 = (EvoTop_Section(menu, 6, "host:data/ps2/test/main/evoZ/" "evo_z_top_PS2_.fod")); __auto_type __r2l8 = (flash); Flash_Create(__r2l8, __r2l7, __r2l6); });
    Flash_Play(flash, 1);

    DcSave_Init(EvoTop_Section(menu, 11, "host:data/ps2/test/main/evoZ/" "if_system_window_JP_PS2_.pak"));

    menu->blink = Rand_Range(32);
    menu->cursor = (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x7D0));
    menu->voiceLine = -1;
    StreamSe_PlayDefault(0, 0x10BE0);
}


void EvoTop_Term(EvoTop *m) {
    IconWin_Term();
    MsgWin_Term();
    Flash_Destroy(&m->flash[0]);
    if (m->res != 0) {
        Heap_Free(m->res);
        m->res = 0;
    }
    DcSave_Term();
}


void EvoTop_ScissorCloud1(void) {
    Sprite_SetScissor(0, 0x100, 0x12, 0x112);
}


void EvoTop_ScissorCloud2(void) {
    Sprite_SetScissor(0x180, 0x200, 0x12, 0x112);
}


void EvoTop_ScissorOff(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void EvoTop_SetCloudClips(EvoTop *m) {
    MFlashRef ref;

    Flash_FindLabel(&m->flash[0], 0, "mc_bg_cloud_1", &ref);
    Flash_ClipSetCallbackA(&m->flash[0], &ref, EvoTop_ScissorCloud1, 0);
    Flash_ClipSetCallbackB(&m->flash[0], &ref, EvoTop_ScissorOff, 0);
    Flash_FindLabel(&m->flash[0], 0, "mc_bg_cloud_2", &ref);
    Flash_ClipSetCallbackA(&m->flash[0], &ref, EvoTop_ScissorCloud2, 0);
    Flash_ClipSetCallbackB(&m->flash[0], &ref, EvoTop_ScissorOff, 0);
}


void EvoTop_UpdateFace(EvoTop *m) {
    MFlashRef ref;

    Flash_FindLabel(&m->flash[0], 0, "mc_guide_cririn_eye", &ref);
    FlashAnim_Blink(&m->flash[0], &ref, &m->blink, 0);
    Flash_FindLabel(&m->flash[0], 0, "mc_guide_cririn_mouth", &ref);
    if (Voice_GetStat(0) != 5 && !DcSave_IsStarted()) {
        FlashAnim_Talk(&m->flash[0], &ref, &m->talk, 0);
    } else {
        FlashAnim_ShowNext2(&m->flash[0], &ref, 0);
    }
}


void EvoTop_Draw(EvoTop *m) {
    MFlashRef ref;
    MFlashUv uv;
    char name[0x100];
    s32 i;
    MFlash * __ptr32 __uptr flash;

    if (!(m->flags & 4)) {
        Flash_GotoLabel(&m->flash[0], "fl_in", 1);
        m->flags |= 4;
    }
    if (!(m->flags & 8)) {
        if (m->flash[0].flags & 2) {
            switch (m->cursor) {
            case -1:
                m->cursor = 0;
                EvoTop_PlayVoice(m, 0);
                break;
            case 0:
                EvoTop_PlayVoice(m, 1);
                break;
            case 1:
                EvoTop_PlayVoice(m, 2);
                break;
            case 2:
                EvoTop_PlayVoice(m, 3);
                break;
            }
            EvoTop_SetPlate(m, 1);
            m->flags |= 8;
        }
    }
    EvoTop_UpdateFace(m);
    EvoTop_SetPlateText(m);
    EvoTop_SetCloudClips(m);
    flash = &m->flash[0];
    uv.x1 = 0x200;
    uv.y1 = 0x100;
    uv.x0 = 0;
    uv.y0 = 0;
    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_bg_cloud_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        FlashAnim_Scroll(flash, &ref, &uv, &m->cloud, 0, 0x91a2b3p-25f, 0x0p0f);
    }
    Sprite_DrawPicture(m->bg, 0, 0, 0x80);
    for (i = 0; i < 1; i++) {
        Flash_Draw(&m->flash[i]);
    }
    IconWin_Draw();
    MsgWin_Draw(0, 0, m->voiceLine);
    DcSave_Update();
}







void EvoTop_Input(EvoTop *m) {
    if (!(m->flash[0].flags & 2)) {
        return;
    }
    if (m->flags & 1) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (DcSave_GetState()) {
        return;
    }
    if ((gPad[0].gamePressed || Voice_GetStat(0) == 5) && m->voiceLine == 0) {
        EvoTop_PlayVoice(m, m->cursor + 1);
    }
    if (gPad[0].gameRepeat || gPad[0].gamePressed) {
        m->timer = 0;
    }
    if (!(m->flags & 0x20)) {
        if (gPad[0].gameRepeat & 8) {
            EvoTop_SetPlate(m, 0);
            m->cursor--;
            m->cursor = EvoTop_Wrap(m->cursor, 0, 2);
            EvoTop_SetPlate(m, 1);
            Snd_PlaySe(1, 0);
            EvoTop_PlayVoice(m, m->cursor + 1);
        } else if (gPad[0].gameRepeat & 4) {
            EvoTop_SetPlate(m, 0);
            m->cursor++;
            m->cursor = EvoTop_Wrap(m->cursor, 0, 2);
            EvoTop_SetPlate(m, 1);
            Snd_PlaySe(1, 0);
            EvoTop_PlayVoice(m, m->cursor + 1);
        } else if (gPad[0].gamePressed & 0x200) {
            EvoTop_PlateOk(m);
            switch (m->cursor) {
            case 0:
                Flash_GotoLabel(&m->flash[0], "fl_out", 1);
                m->flags |= 1;
                m->result = 1;
                break;
            case 1:
                Flash_GotoLabel(&m->flash[0], "fl_out", 1);
                m->flags |= 1;
                m->result = 2;
                break;
            case 2:
                Flash_GotoLabel(&m->flash[0], "fl_evo_z_ets_in", 1);
                m->flags |= 0x20;
                EvoTop_PlayVoice(m, 4);
                break;
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            m->result = 0;
            m->flags |= 1;
            Snd_PlaySe(1, 2);
            if (gProgress->flags & 1) {
                DcSave_Start();
            }
        }
        m->timer++;
    } else {
        if ((gPad[0].gamePressed & 0x200) || Voice_GetStat(0) == 5) {
            if (m->voiceLine == 3) {
                EvoTop_PlateOk(m);
            }
            if (m->voiceLine == 0x10) {
                m->flags ^= 0x20;
                Flash_GotoLabel(&m->flash[0], "fl_evo_z_ets_out", 1);
                EvoTop_PlayVoice(m, 3);
            } else {
                m->voiceLine++;
                EvoTop_PlayVoice(m, m->voiceLine);
            }
            if (gPad[0].gamePressed & 0x200) {
                Snd_PlaySe(1, 1);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            m->flags ^= 0x20;
            EvoTop_PlayVoice(m, 3);
            Flash_GotoLabel(&m->flash[0], "fl_evo_z_ets_out", 1);
            Snd_PlaySe(1, 2);
        }
    }
    if (m->timer == 0xE10) {
        if (m->flags & 0x20) {
            m->timer = 0;
        } else {
            EvoTop_PlayVoice(m, 0x11);
        }
    }
    if (Voice_GetStat(0) == 5) {
        if (m->voiceLine == 0x11) {
            m->timer = 0;
        }
    }
}






s32 EvoTop_Leave(EvoTop *m) {
    if (m->flags & 1) {
        if (!(m->flags & 2) && DcSave_IsDone()) {
            if (m->result == 0) {
                Flash_GotoLabel(&m->flash[0], "fl_cancel", 1);
            } else {
                Flash_GotoLabel(&m->flash[0], "fl_out", 1);
            }
            ColorFade_StartOut(0, 0, 0, 20);
            MsgWin_Close();
            IconWin_Close();
            m->timer = 30;
            m->flags |= 2;
        }
        if (DcSave_IsStarted()) {
            Voice_FadeOutStep(0);
        }
        if (m->flags & 2) {
            if (ColorFade_IsFadingOut()) {
                Voice_FadeOutStep(0);
                StreamSe_FadeOutStep(0);
                if (m->result == 0) {
                    Bgm_FadeOutStep();
                }
            }
            if (--m->timer == 0) {
                (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x7D0)) = m->cursor;
                return 1;
            }
        } else {
            return 0;
        }
    }
    return 0;
}


s32 EvoTop_Run(s32 section) {
    EvoTop m;

    memset(&m, 0, sizeof(EvoTop));
    EvoTop_Init(&m, section);
    ColorFade_StartIn(0, 0, 0, 20);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        EvoTop_Advance(&m);
        EvoTop_Draw(&m);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (EvoTop_Leave(&m)) {
            break;
        }
        EvoTop_Input(&m);
    }
    EvoTop_Term(&m);
    Dma_ResetBuffers();
    return m.result;
}



static s32 sPortEvoCardResult;
static void Port_EvoCardSaved(void){sPortEvoCardResult=1;}
static void Port_EvoCardCancelled(void){sPortEvoCardResult=0;}
s32 Port_EvoSaveRun(void){EvoTop m;memset(&m,0,sizeof(m));EvoTop_Init(&m,1);sPortEvoCardResult=-1;McFlow_SetDoneCb(0,Port_EvoCardSaved,0);McFlow_SetDoneCb(1,Port_EvoCardCancelled,0);gProgress->flags|=1;DcSave_Start();while(sPortEvoCardResult<0){Gfx_BeginFrame();Pad_Update();Snd_Update();ColorFade_Update();DcSave_Update();ColorFade_Draw();Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();}EvoTop_Term(&m);Dma_ResetBuffers();return sPortEvoCardResult;}
