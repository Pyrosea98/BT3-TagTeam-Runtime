# 1 "/src/src/menu/menu_t_b.c"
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
# 1 "/src/src/menu/menu_t_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_t_b.c" 2
# 1 "include/menu/menu_t.h" 1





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
# 7 "include/menu/menu_t.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 33 "include/menu/menu_t.h"
extern s32 Port_Rand(void);
extern void *memcpy(void *dst, const void *src, u32 n);
extern void Bgm_Stop(void);
extern void StreamSe_Stop(s32 se);



typedef struct TProgress {
                u8 unk0[0x674];
                s32 turn;
} TProgress;



typedef struct TSave {
                u8 unk0[0x20C];
                s32 unk20C;
} TSave;

extern TSave * __ptr32 __uptr gSaveData;
# 61 "include/menu/menu_t.h"
typedef struct SimTrainTbl {
               s32 weight[3][6];
               s32 hp[6];
               s32 atkMin[6];
               s32 atkMax[6];
               s32 defMin[6];
               s32 defMax[6];
} SimTrainTbl;

typedef struct TSimDay {
                u8 unk0[0x20];
                MFlash flash[7];
                u8 unk154[0x3FC];
                s32 flags;
                s32 unk554;
                s32 cur[13];
                s32 timer;
                s32 state;
                s32 prevState;
                s32 unk598[2];
                s32 msgLine;
                u8 unk5A4[0x5B8];
                SimTrainTbl * __ptr32 __uptr train;
                void * __ptr32 __uptr level;
                s32 event;
                s32 seq;
                s32 seqTimer;
                s32 lastEvent;
                s32 repeat;
                s32 faceA;
                s32 faceB;
                s32 rank[3];
                s32 answer;
} TSimDay;
# 119 "include/menu/menu_t.h"
typedef struct TSimTrain {
               s32 param;
               s32 seconds;
               s32 points;
               s32 gain;
               s32 loss;
               s32 turn;
} TSimTrain;

extern TSimTrain gSimTrain0[5];


extern void SimDay_AddChange(s32 stat, s32 amount);
extern s32 SimDay_GetStat(s32 stat, s32 preview);
extern void SimDay_GiveItem(void);
extern void SimDay_PlayBgm(void);
extern void SimDay_Cmd(s32 cmd);





extern s32 gSimCardShown[10];
extern s32 gSimCardOrder[10];
extern s32 gSimCardNext;
extern s32 gSimCardRank;
extern u8 gSimCardPicked;
extern u8 gSimCardWrong;





extern s32 gSimTrainOutcome0;
extern s32 gSimTrainOutcome1;
extern s32 gSimTrainOutcome2;

s32 SimEv00_Roll(TSimDay *day);
s32 SimEv00(TSimDay *day);
s32 SimEv01_Roll(TSimDay *day);
s32 SimEv01(TSimDay *day);
s32 SimEv02_Roll(TSimDay *day);
s32 SimEv02(TSimDay *day);
s32 SimEv03(TSimDay *day);
s32 SimEv04(TSimDay *day);
s32 SimEv05(TSimDay *day);
s32 SimEv06(TSimDay *day);
s32 SimEv07(TSimDay *day);
s32 SimEv08(TSimDay *day);
s32 SimEv09(TSimDay *day);
s32 SimEv10(TSimDay *day);
s32 SimEv11(TSimDay *day);
s32 SimEv12(TSimDay *day);
s32 SimEv13(TSimDay *day);
s32 SimEv14(TSimDay *day);
s32 SimEv15(TSimDay *day);
s32 SimEv16(TSimDay *day);
s32 SimEv17(TSimDay *day);
s32 SimEv18(TSimDay *day);
s32 SimEv19(TSimDay *day);
s32 SimEv20(TSimDay *day);
s32 SimEv21(TSimDay *day);
s32 SimEv22(TSimDay *day);
s32 SimEv23(TSimDay *day);
s32 SimEv24(TSimDay *day);
s32 SimEv25(TSimDay *day);
s32 SimEv26(TSimDay *day);
s32 SimEv27(TSimDay *day);
void SimEv28_SelectCard(TSimDay *day);
void SimEv28_UnselectCard(TSimDay *day);
s32 SimEv28_MoveCursor(TSimDay *day, s32 dir);
void SimEv28_Deal(s32 n);
s32 SimEv28(TSimDay *day);
s32 SimEv29(TSimDay *day);
s32 SimEv30(TSimDay *day);
# 3 "/src/src/menu/menu_t_b.c" 2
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
# 4 "/src/src/menu/menu_t_b.c" 2
# 16 "/src/src/menu/menu_t_b.c"
void SimEv28_SelectCard(TSimDay *day) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = &day->flash[2];

    sprintf(name, "mc_card_anime%02d", day->cur[3]);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_select_in");
}


void SimEv28_UnselectCard(TSimDay *day) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = &day->flash[2];

    sprintf(name, "mc_card_anime%02d", day->cur[3]);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_off");
}


s32 SimEv28_MoveCursor(TSimDay *day, s32 dir) {
    s32 n = gSimTrain0[gSimCardRank].param - 1;
    s32 cur = day->cur[day->state];
    s32 i;

    for (i = 0; i < n; i++) {
        if (dir != 0) {
            cur++;
            if (cur > n) {
                cur = 0;
            }
        } else {
            cur--;
            if (cur < 0) {
                cur = n;
            }
        }
        if (!((gSimCardPicked >> cur) & 1)) {
            return cur;
        }
    }
    return -1;
}


void SimEv28_Deal(s32 n) {
    s32 i, j, r, t;

    for (i = 9; i >= 0; i--) {
        gSimCardOrder[i] = i;
    }
    for (i = 0; i < 10; i++) {
        r = Port_Rand() % 10;
        t = gSimCardOrder[i];
        gSimCardOrder[i] = gSimCardOrder[r];
        gSimCardOrder[r] = t;
    }
    memcpy(gSimCardShown, gSimCardOrder, n * 4);
    for (i = 0; i < n; i++) {
        for (j = n - 1; j > i; j--) {
            if (gSimCardOrder[j] < gSimCardOrder[j - 1]) {
                t = gSimCardOrder[j];
                gSimCardOrder[j] = gSimCardOrder[j - 1];
                gSimCardOrder[j - 1] = t;
            }
        }
    }
    for (i = 0; i < n; i++) {
    }
    gSimCardNext = 0;
    gSimCardPicked = 0;
    gSimCardWrong = 0;
}
# 105 "/src/src/menu/menu_t_b.c"
s32 SimEv28(TSimDay *day) {
    char name[0x40];
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 cur;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 left = gPad[0].gameRepeat & 1;
    s32 right = gPad[0].gameRepeat & 2;

    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 1;
        day->faceB = 1;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x92;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x9E;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 23;
            day->seqTimer = 0;
        } else {
            gSimCardRank = day->rank[0];
            day->seqTimer = 0;
            day->seq++;
        }
        break;
    case 7:
        day->msgLine = 0xA0;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        StreamSe_PlayDefault(0, 0x10BE1);
        Bgm_Stop();
        SimEv28_Deal(gSimTrain0[gSimCardRank].param);
        day->msgLine = 0xA1;
        SimDay_Cmd(0x24);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        if (day->flash[2].trig & 1) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 10:
        SimDay_Cmd(0x25);
        Snd_PlaySe(2, 4);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        if (day->flash[2].trig & 8) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 12:
        if (++day->seqTimer > gSimTrain0[gSimCardRank].seconds * 60) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 13:
        SimDay_Cmd(0x26);
        Snd_PlaySe(2, 4);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        if (day->flash[2].trig & 0x10) {
            SimEv28_SelectCard(day);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 15:
        if (gSimCardNext == gSimTrain0[gSimCardRank].param || gSimCardNext == -1) {
            if (++day->seqTimer > 60) {
                day->seq = 17;
                day->seqTimer = 0;
            }
        } else if (ok) {
            gSimCardPicked |= 1 << day->cur[day->state];
            SimDay_Cmd(0x27);
            Snd_PlaySe(2, 4);
            if (gSimCardShown[day->cur[day->state]] == gSimCardOrder[gSimCardNext]) {
                gSimCardNext++;
            } else {
                gSimCardNext = -1;
                gSimCardWrong |= 1 << day->cur[day->state];
            }
            day->seq++;
            day->seqTimer = 0;
        } else if (left) {
            cur = SimEv28_MoveCursor(day, 0);
            if (cur >= 0) {
                SimEv28_UnselectCard(day);
                day->cur[day->state] = cur;
                SimEv28_SelectCard(day);
            }
        } else if (right) {
            cur = SimEv28_MoveCursor(day, 1);
            if (cur >= 0) {
                SimEv28_UnselectCard(day);
                day->cur[day->state] = cur;
                SimEv28_SelectCard(day);
            }
        }
        break;
    case 16:
        if (day->flash[2].trig & 4) {
            if (gSimCardNext != -1) {
                s32 place = SimEv28_MoveCursor(day, 1);

                if (place >= 0) {
                    day->cur[day->state] = place;
                    SimEv28_SelectCard(day);
                }
            }
            day->seq = 15;
            day->seqTimer = 0;
        }
        break;
    case 17:
        if (gSimCardWrong != 0) {
            SimDay_Cmd(0x29);
            Snd_PlaySe(2, 0x20);
        } else {
            SimDay_Cmd(0x28);
            Snd_PlaySe(2, 0x1F);
        }
        day->seq++;
        day->seqTimer = 0;
        break;
    case 18:
        if (day->flash[2].trig & 2) {
            StreamSe_Stop(0);
            SimDay_PlayBgm();
            SimDay_Cmd(0x2A);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 19:
        if (day->flash[2].trig & 0x20) {
            SimDay_Cmd(0x2B);
            if (gSimCardWrong != 0) {
                day->seq = 21;
                day->seqTimer = 0;
            } else {
                day->seq++;
                day->seqTimer = 0;
            }
        }
        break;
    case 20:
        day->msgLine = 0xA2;
        SimDay_AddChange(3, gSimTrain0[gSimCardRank].points);
        SimDay_AddChange(0, gSimTrain0[gSimCardRank].gain);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq = 22;
        break;
    case 21:
        day->msgLine = 0xA3;
        SimDay_AddChange(0, gSimTrain0[gSimCardRank].loss);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 22:
        day->msgLine = 0x9D;
        day->flags |= 0x80;
        day->seq = 26;
        day->seqTimer = 0;
        break;
    case 23:
        day->msgLine = 0x9F;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 24:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 25:
        day->msgLine = 0x63;
        ({ __auto_type __r2l1 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l1); });
        ({ __auto_type __r2l2 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l2); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 26:
        day->msgLine = -1;
        return 1;
    }
    flash = &day->flash[2];
    for (i = 0; i < gSimTrain0[gSimCardRank].param; i++) {
        s32 x;
        s32 y;

        sprintf(name, "mc_card_anime%02d", i);
        x = gSimCardShown[i] % 4;
        y = gSimCardShown[i] / 4;
        x *= 64;
        y *= 64;
        uv.x0 = x;
        uv.y0 = y;
        uv.x1 = x + 64;
        uv.y1 = y + 64;
        Flash_FindLabel(flash, name, "mc_card_num", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if ((gSimCardWrong >> i) & 1) {
            uv.x0 = 64;
            uv.y0 = 0;
            uv.x1 = 128;
            uv.y1 = 64;
            Flash_FindLabel(flash, name, "mc_maru_batsu", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
        }
    }
    uv.x0 = 0;
    uv.y0 = 0x80;
    uv.x1 = 0x200;
    uv.y1 = 0x100;
    Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (flash->se & 1) {
        Snd_PlaySe(2, 0x3C);
    }
    return 0;
}


s32 SimEv29(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 8;
        day->faceB = 9;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0xA4;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0xA5;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0xA6;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0xA7;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 18;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0xA9;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = 0xAA;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0xAB;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0x98;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0x98;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0xAC;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0xAD;
        day->flags |= 0x200 | 0x400;
        SimDay_AddChange(0, 15);
        SimDay_AddChange(1, 15);
        SimDay_Cmd(26);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        SimDay_Cmd(33);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 17:
        day->msgLine = 0xAE;
        day->flags |= 0x80;
        day->seq = 21;
        day->seqTimer = 0;
        break;
    case 18:
        day->msgLine = 0xA8;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 19:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 20:
        day->msgLine = 0x63;
        ({ __auto_type __r2l3 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l3); });
        ({ __auto_type __r2l4 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l4); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 21:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv30(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceB = 3;
        day->faceA = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0xAF;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0xB0;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = -1;
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 13;
            day->seqTimer = 0;
        }
        break;
    case 7:
        day->msgLine = 0xB1;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->faceB = 2;
        SimDay_Cmd(6);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = 0xB2;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0xB3;
        SimDay_AddChange(1, -5);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 12:
        day->msgLine = 0xB4;
        day->flags |= 0x80;
        day->seq = 17;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0xB5;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0xB6;
        SimDay_AddChange(3, 1000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 15:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        day->msgLine = 0x63;
        ({ __auto_type __r2l5 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l5); });
        ({ __auto_type __r2l6 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l6); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 17:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}
