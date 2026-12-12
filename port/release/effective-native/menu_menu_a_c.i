# 1 "/tmp/bt3/src/menu/menu_a_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_a_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_a_c.c" 2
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
# 3 "/tmp/bt3/src/menu/menu_a_c.c" 2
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
# 4 "/tmp/bt3/src/menu/menu_a_c.c" 2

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
# 6 "/tmp/bt3/src/menu/menu_a_c.c" 2
extern void Port_EsenciaTitle(int state,int cursor,int count,int fade);
extern int Port_EsenciaTitleReady(void);



Title * __ptr32 __uptr gTitle = 0;
# 22 "/tmp/bt3/src/menu/menu_a_c.c"
extern int gPortOverlayOpen;
extern int Ui_QuitAsk(void);
# 33 "/tmp/bt3/src/menu/menu_a_c.c"
extern void PrivateSession_Start(int mode,int idle); extern int PrivateSession_Tick(unsigned held,unsigned pressed);
void Title_Idle(s32 *result) {
    if (++gTitle->idle > 0x708) {
        gTitle->idle = 0;
        PrivateSession_Start(-1,1);
        return;
        gTitle->flags |= 1; gTitle->flags |= 2; gTitle->timer = 15;
        switch (gProgress->demoCount) {
        case 0:
        case 1:
            Demo_SetupBattle();
            *result = 1;
            gProgress->demoCount++;
            break;
        default:
            *result = 2;
            gProgress->demoCount = 0;
            break;
        }
    }
}






void Title_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;

    if (gMenuArc1 == 0) {
        gMenuArc1 = File_LoadSync(gProgress->baseFile + 1, 0, 0);
    }
    gTitle = Heap_Alloc(0xD0, 0x20, 0, 2);
    memset(gTitle, 0, 0xD0);
    gTitle->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc1) + ((((u32 * __ptr32 __uptr )(gMenuArc1))[section] >> 2) << 2));
    gTitle->res = Sprite_Unpack(gTitle->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[18] = ((res)->tex + (0) * 0x40);
    gTitle->tex[20] = ((res)->tex + (1) * 0x40);
    gTitle->tex[22] = ((res)->tex + (2) * 0x40);
    gTitle->tex[21] = ((res)->tex + (3) * 0x40);
    gTitle->tex[17] = ((res)->tex + (4) * 0x40);
    gTitle->tex[19] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[10] = ((res)->tex + (0) * 0x40);
    gTitle->tex[11] = ((res)->tex + (1) * 0x40);
    gTitle->tex[12] = ((res)->tex + (2) * 0x40);
    gTitle->tex[13] = ((res)->tex + (3) * 0x40);
    gTitle->tex[14] = ((res)->tex + (4) * 0x40);
    gTitle->tex[15] = ((res)->tex + (5) * 0x40);
    gTitle->tex[16] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->logo = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[23] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[4] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[6] = ((res)->tex + (0) * 0x40);
    gTitle->tex[9] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[5] = ((res)->tex + (0) * 0x40);
    gTitle->tex[8] = ((res)->tex + (1) * 0x40);
    gTitle->tex[7] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTitle->tex[0] = ((res)->tex + (0) * 0x40);
    gTitle->tex[1] = ((res)->tex + (1) * 0x40);
    gTitle->tex[2] = ((res)->tex + (2) * 0x40);
    Flash_Create(&gTitle->flash[0], ((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[11] >> 2) << 2)), gTitle->tex);
    Flash_Play(&gTitle->flash[0], 1);
    Dialog_Init(((u8 * __ptr32 __uptr )(gTitle->res) + ((((u32 * __ptr32 __uptr )(gTitle->res))[12] >> 2) << 2)), 0, 0);
    McFlow_Init(1);
    if (gProgress->flags & 8) {
        gTitle->itemCount = 2;
        gTitle->cursor = 1;
    } else {
        gTitle->itemCount = 1;
        gTitle->cursor = 0;
    }
    gTitle->voice = Rand_Range(6);
}


void Title_Term(void) {
    s32 i;

    Dialog_Term();
    McFlow_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gTitle->flash[i]);
    }
    if (gTitle->res != 0) {
        Heap_Free(gTitle->res);
        gTitle->res = 0;
    }
    if (gTitle != 0) {
        Heap_Free(gTitle);
        gTitle = 0;
    }
}


void Title_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;


    Port_EsenciaTitle(gTitle->state,gTitle->cursor,gTitle->itemCount,gColorFade.alpha);
    if (Port_EsenciaTitleReady()) {
        s32 alpha = gColorFade.alpha;
        gColorFade.alpha = 0x80;
        ColorFade_Draw();
        gColorFade.alpha = alpha;
        return;
    }

    Sprite_DrawPicture(gTitle->bg, 0, 0, 0x80);
    flash = &gTitle->flash[0];
    for (i = 0; i < 2; i++) {
        uv.y0 = 0;
        uv.y1 = 0x100;
        uv.x0 = 0;
        uv.x1 = 0x200;
        sprintf(name, "mc_kumo_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        FlashAnim_Scroll(flash, &ref, &uv, &gTitle->cloud[i], 0, i ? (-0x888888p-23f) : (-0xb60b60p-24f), 0x0p0f);
    }
    for (i = 0; i < 2; i++) {
        uv.y0 = i * 0x20;
        uv.y1 = uv.y0 + 0x20;
        uv.x0 = 0;
        uv.x1 = 0x200;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetColor(flash, &ref, i < gTitle->itemCount ? 0x800000p-23f : 0x800000p-24f);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gTitle->flash[i]);
    }
}


void Title_ClipGoto(s32 idx, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gTitle->flash[idx];

    switch (kind) {
    case 1:
        sprintf(name, "mc_press_start_plate");
        break;
    case 2:
        sprintf(name, "mc_menu_plate_%d", gTitle->cursor + 1);
        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void Title_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gTitle->flash[i]);
    }
    if (gTitle->flash[0].se & 1) {
        Snd_PlaySe(2, 0x37);
    }
}


void Title_OnCardDone(s32 *result) {
    if (result != 0) {
        *result = 0;
    }
    gTitle->flags |= 1; gTitle->flags |= 2; gTitle->timer = 15;
}


void Title_OnCardCancel(void) {
    Title_ClipGoto(0, 2, "fl_on_start");
}


void Title_Input(s32 *result) {
    if(PrivateSession_Tick(gPad[0].held,gPad[0].pressed))return;

    if (gPortOverlayOpen) {
        return;
    }

    if (gTitle->state == 0) {
        if (gPad[0].gamePressed & 0x1000) {
            Flash_GotoLabel(&gTitle->flash[0], "fl_skip", 1);
            gTitle->state = 1;
            Snd_PlaySe(1, 1);
            return;
        }
    }
    if (!(gTitle->flash[0].flags & 2)) {
        return;
    }
    if (!(gTitle->flags & 4)) {
        Title_ClipGoto(0, 1, "fl_on_start");
        gTitle->state = 1;
        gTitle->flags |= 4;
        if (Rand_Range(7) != 0) {
            Voice_PlayWithSubtitle(0, 0x86F9, gTitle->voice);
        } else {
            Voice_PlayWithSubtitle(0, 0x86F9, 0x40);
        }
    }
    switch (gTitle->state) {
    case 1:
        if (gPad[0].gamePressed & 0x1000) {
            gTitle->idle = 0;
            Flash_GotoLabel(&gTitle->flash[0], "fl_menu_in", 1);
            Title_ClipGoto(0, 1, "fl_ok");
            Title_ClipGoto(0, 2, "fl_on_start");
            gTitle->state = 2;
            Voice_PlayWithSubtitle(0, 0x86F9, gTitle->voice + 6);
            Snd_PlaySe(2, 0x38);
        } else {
            Title_Idle(result);
        }
        break;
    case 2:

        if (gPad[0].gamePressed & 0x00000400) {
            gTitle->idle = 0;
            Ui_QuitAsk();
            break;
        }

        if (gPad[0].gameRepeat & 8) {
            gTitle->idle = 0;
            if (gTitle->itemCount >= 2) {
                Title_ClipGoto(0, 2, "fl_off_start");
                gTitle->cursor--;
                if (gTitle->cursor < 0) {
                    gTitle->cursor = gTitle->itemCount - 1;
                }
                Title_ClipGoto(0, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 4) {
            gTitle->idle = 0;
            if (gTitle->itemCount >= 2) {
                Title_ClipGoto(0, 2, "fl_off_start");
                gTitle->cursor++;
                if (gTitle->cursor >= gTitle->itemCount) {
                    gTitle->cursor = 0;
                }
                Title_ClipGoto(0, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            gTitle->idle = 0;
            Title_ClipGoto(0, 2, "fl_ok");
            switch (gTitle->cursor) {
            case 0:
                McFlow_Start(3);
                McFlow_SetDoneCb(0, Title_OnCardDone, result);
                McFlow_SetDoneCb(1, Title_OnCardCancel, 0);
                break;
            case 1:
                *result = 0;
                gTitle->flags |= 1; gTitle->flags |= 2; gTitle->timer = 15;
                break;
            }
            Snd_PlaySe(1, 1);
        } else {
            Title_Idle(result);
        }
        break;
    }
}


extern int Port_Setting(const char *name, int def);
extern int Port_NetFixedStart(void);




s32 Title_Run(s32 section) {
    s32 result = 1;
    s32 wait = 0;

    Title_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);




    while (Port_NetFixedStart() || !Port_Setting("skip_copyright", 0)) {



        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        Sprite_DrawPicture(gTitle->logo, 0, 0, 0x80);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            gTitle->flags |= 8;
        }
        if (ColorFade_IsFadingOut()) {
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gTitle->flags & 8) {
            wait++;
            if (wait > 300) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        }
    }
    ColorFade_StartIn(0, 0, 0, 0x14);
    for (;;) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            Title_Update();
        }
        Title_Draw();
        gTitle->mcState = McFlow_Update();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gTitle->flags & 2) {
            if (--gTitle->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gTitle->mcState == 0) {
            Title_Input(&result);
        }
    }
    if (result == 0) {
        gProgress->flags |= 8;
    }
    sceGsSyncPath(0, 0);

    Port_EsenciaTitle(-1,0,0,0);

    Title_Term();
    Dma_ResetBuffers();
    return result;
}
