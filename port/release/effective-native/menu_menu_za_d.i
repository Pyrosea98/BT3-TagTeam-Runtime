# 1 "/src/src/menu/menu_za_d.c"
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
# 1 "/src/src/menu/menu_za_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_za_d.c" 2
# 1 "include/menu/menu_za.h" 1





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
# 7 "include/menu/menu_za.h" 2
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
# 8 "include/menu/menu_za.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 27 "include/menu/menu_za.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetRect(MTextBox *box, s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern s32 Dialog_Input(s32 allowCancel);
extern s32 Dialog_IsClosed(void);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 kind);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetCursor(s32 choice);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetLayout(s32 layout);
extern void Voice_StopWithLip(void);
extern void McFlow_SetModeCb(s32 mode, s32 idx, void *cb, s32 arg);
extern void McFlow_SetSlot(s32 slot);
extern s32 McFlow_PollCard(void);
extern void Progress_ClearTeams(void);
extern double Port_pow(double, double);
# 58 "include/menu/menu_za.h"
typedef struct ZaOldPass {
               s32 charId;
               s32 item[7];
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
} ZaOldPass;

typedef struct ZaChrPass {
               s32 charId;
               s32 item[8];
               s32 extraSlots;
               s32 unk28;
} ZaChrPass;

extern s32 ChrPass_Encode(ZaChrPass *in);
extern char *ChrPass_GetText(void);





typedef struct PassWin {
               MFlash flash[1];
               u8 * __ptr32 __uptr tex[4];
} PassWin;

extern PassWin * __ptr32 __uptr gPassWin;




typedef struct ZaChrEntry {
               u8 unk0[8];
               u16 flags;
               u8 unkA[4];
               u16 slots;
               u8 unk10[0x2C];
} ZaChrEntry;


typedef struct ZaItemEntry {
               u8 type;
               u8 kind;
               u8 unk2;
               u8 slots;
               u8 unk4[0x10];
               u32 flags;
               u8 unk18[0x10];
} ZaItemEntry;


typedef struct ZaCommonRes {
               void * __ptr32 __uptr unk0;
               u32 * __ptr32 __uptr data[3];
} ZaCommonRes;

extern ZaCommonRes * __ptr32 __uptr gCommonRes;


typedef struct PassOldItem {
               u8 unk0;
               u8 level;
               u8 defense;
               u8 attack;
} PassOldItem;


typedef struct PassChara {
               u16 mask;
               u16 valid;
} PassChara;


typedef struct PassItem {
               u8 flags;
               u8 group;
} PassItem;


typedef struct PassChk {
               PassOldItem * __ptr32 __uptr oldItem;
               s32 * __ptr32 __uptr oldChara;
               s32 (* __ptr32 __uptr preset)[3][7];
               PassChara * __ptr32 __uptr chara;
               PassItem * __ptr32 __uptr item;
} PassChk;

extern PassChk * __ptr32 __uptr gPassChk;
# 156 "include/menu/menu_za.h"
typedef struct ReplaySlot {
               s32 flags;
               s32 chara[2 * 5];
} ReplaySlot;


typedef struct ZaProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x624 - 0x1C];
                s32 battleType;
                u8 unk628[0x68C - 0x628];
                s32 replayFlags;
                s32 dcVisits;
                s32 dcCursor;
                s32 replayCursor;
                ReplaySlot replay[7];
} ZaProgress;






typedef struct ReplayMenu {
                void * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr chips;
                MFlash flash[1];
                MTexRes * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[20];
                u8 * __ptr32 __uptr chip[2][5];
                u8 * __ptr32 __uptr texB[9];
                void * __ptr32 __uptr font;
                s32 unkDC;
                s32 result;
                s32 unkE4;
                s32 busy;
                s32 unkEC;
                s32 cursor;
                s32 timer;
                s32 flags;
                s32 unkFC;
                s32 mcState;
} ReplayMenu;
# 222 "include/menu/menu_za.h"
extern ReplayMenu * __ptr32 __uptr gReplayMenu;



typedef struct DcSave {
               s32 flags;
               s32 state;
} DcSave;




extern DcSave * __ptr32 __uptr gDcSave;

s32 DcPass_Run(s32 section);
void PassWin_Init(u32 *pack);
void PassWin_Term(void);
void PassWin_Draw(void);
void PassWin_Open(u16 *items, s32 chara);
void PassWin_OpenEx(u16 *items, s32 chara, s32 extraSlots);
void PassWin_Close(void);
void PassChk_Init(u32 *pack);
void PassChk_Term(void);
ZaChrPass PassChk_ConvertOld(ZaOldPass *old);
s32 PassChk_IsOldValid(ZaOldPass *old);
s32 PassChk_IsValid(ZaChrPass *pass);
s32 ReplayMenu_Run(s32 section);
void DcSave_Init(void *pack);
void DcSave_Term(void);
void DcSave_Start(void);
void DcSave_Update(void);
s32 DcSave_GetState(void);
s32 DcSave_IsDone(void);
s32 DcSave_IsStarted(void);
# 3 "/src/src/menu/menu_za_d.c" 2


ReplayMenu * __ptr32 __uptr gReplayMenu = 0;
# 24 "/src/src/menu/menu_za_d.c"
void ReplayMenu_SetPlayable(s32 on);




void ReplayMenu_PlayNoData(char *label) {
    MFlashRef ref;

    Flash_FindLabel(&gReplayMenu->flash[0], 0, "mc_no_data", &ref);
    Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, label);
}


void ReplayMenu_DrawChips(void) {
    MFlashRef ref;
    char name[0x100];
    s32 team;
    s32 i;

    for (team = 0; team < 2; team++) {
        for (i = 0; i < 5; i++) {
            s32 chara = ((ZaProgress * __ptr32 __uptr )gProgress)->replay[gReplayMenu->cursor].chara[team * 5 + i];
            MTexRes * __ptr32 __uptr res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gReplayMenu->chips) + ((((u32 * __ptr32 __uptr )(gReplayMenu->chips))[chara + 1] >> 2) << 2));
            s32 slot = i + team * 5;

            gReplayMenu->chip[team][i] = res->tex;
            sprintf(name, "mc_chara_base_%d", slot);
            Flash_FindLabel(&gReplayMenu->flash[0], 0, name, &ref);
            Flash_ClipSetTex(&gReplayMenu->flash[0], &ref, ((ZaProgress * __ptr32 __uptr )gProgress)->replay[gReplayMenu->cursor].flags & 1);
        }
    }
}


void ReplayMenu_ConfirmPlate(void) {
    MFlashRef ref;

    Flash_FindLabel(&gReplayMenu->flash[0], 0, "mc_menu_play_plate", &ref);
    Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, "fl_ok");
}


void ReplayMenu_LightPlate(s32 on) {
    MFlashRef ref;

    Flash_FindLabel(&gReplayMenu->flash[0], 0, "mc_menu_play_plate", &ref);
    if (on) {
        Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, "fl_off_start");
    }
}


void ReplayMenu_SetPlayable(s32 on) {
    MFlashRef ref;

    Flash_FindLabel(&gReplayMenu->flash[0], 0, "mc_menu_play_plate", &ref);
    if (on) {
        gReplayMenu->flags |= 0x10;
        if (!(((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1)) {
            Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, "fl_on_start");
        }
    } else {
        if (gReplayMenu->flags & 0x10) {
            gReplayMenu->flags ^= 0x10;
        }
        if (!(((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1)) {
            Flash_ClipGotoLabel(&gReplayMenu->flash[0], &ref, "fl_off_start");
        }
    }
}


static inline s32 ReplayMenu_HasData(s32 slot) {
    if (((ZaProgress * __ptr32 __uptr )gProgress)->replay[slot].flags & 1) {
        return 1;
    }
    return 0;
}


void ReplayMenu_RefreshSlot(void) {
    s32 has = ReplayMenu_HasData(gReplayMenu->cursor);

    if (!(gReplayMenu->flags & 0x10) && !has) {
        ReplayMenu_PlayNoData("fl_no_data_out_in");
        return;
    } else if ((gReplayMenu->flags & 0x10) && has) {
        return;
    } else if (!(gReplayMenu->flags & 0x10) && has) {
        ReplayMenu_PlayNoData("fl_no_data_out");
    } else if ((gReplayMenu->flags & 0x10) && !has) {
        ReplayMenu_PlayNoData("fl_no_data_in");
    }
    ReplayMenu_SetPlayable(has);
}


static inline void ReplayMenu_Leave(void) {
    gReplayMenu->flags |= 1;
    if (((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1) {
        gReplayMenu->result = ((ZaProgress * __ptr32 __uptr )gProgress)->battleType != 0 ? 40 : 39;
    } else {
        gReplayMenu->result = 0;
    }
}


void ReplayMenu_OnLoadDone(void) {
    gReplayMenu->unkEC = 0;
    gReplayMenu->result = 1;
    gReplayMenu->flags |= 1;
}


void ReplayMenu_OnLoadFailed(void) {
    gReplayMenu->busy = 0;
    Progress_ClearTeams();
    ReplayMenu_RefreshSlot();
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnLoadRefused(void) {
    gReplayMenu->busy = 0;
}


void ReplayMenu_OnSaveDone(void) {
    gReplayMenu->unkEC = 0;
    gReplayMenu->result = ((ZaProgress * __ptr32 __uptr )gProgress)->battleType != 0 ? 40 : 39;
    gReplayMenu->flags |= 1;
}


void ReplayMenu_OnSaveFailed(void) {
    gReplayMenu->busy = 0;
    Progress_ClearTeams();
    ReplayMenu_RefreshSlot();
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnSaveRefused(void) {
    gReplayMenu->busy = 0;
}


void ReplayMenu_OnScanDone(void) {
    gReplayMenu->busy = 0;
    gReplayMenu->unkEC = 0;
    gReplayMenu->flags |= 8;
    ReplayMenu_RefreshSlot();
}


void ReplayMenu_OnScanFailed(void) {
    Progress_ClearTeams();
    ReplayMenu_RefreshSlot();
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnScanRefused(void) {
}


void ReplayMenu_OnAskYes(void) {
    gReplayMenu->busy = 0;
    ReplayMenu_RefreshSlot();
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnAskFailed(void) {
    gReplayMenu->busy = 0;
    ReplayMenu_RefreshSlot();
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnAskNo(void) {
    gReplayMenu->busy = 0;
}


void ReplayMenu_OnRemovedDone(void) {
    gReplayMenu->busy = 0;
    ReplayMenu_RefreshSlot();
}


void ReplayMenu_OnRemovedFailed(void) {
    gReplayMenu->busy = 0;
    ReplayMenu_Leave();
}


void ReplayMenu_OnRemovedRefused(void) {
}


void ReplayMenu_OnCardRemoved(void) {
    Progress_ClearTeams();
    ReplayMenu_RefreshSlot();
}


static inline u8 *ReplayMenu_Section(s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(gReplayMenu->res) + ((((u32 * __ptr32 __uptr )(gReplayMenu->res))[n] >> 2) << 2));
}






void ReplayMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gReplayMenu = Heap_Alloc(sizeof(ReplayMenu), 0x20, 0, 2);
    memset(gReplayMenu, 0, sizeof(ReplayMenu));
    gReplayMenu->pack = ((u8 * __ptr32 __uptr )(gMenuArc8) + ((((u32 * __ptr32 __uptr )(gMenuArc8))[section] >> 2) << 2));
    gReplayMenu->res = Sprite_Unpack(gReplayMenu->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )ReplayMenu_Section(6, "host:data/ps2/test/main/DC/Replay/" "dc_select_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gReplayMenu->bg = res;
    res = (MTexRes * __ptr32 __uptr )ReplayMenu_Section(7, "host:data/ps2/test/main/DC/Replay/" "dc_compane_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gReplayMenu->tex[0] = ((res)->tex + (0) * 0x40);
    gReplayMenu->tex[1] = ((res)->tex + (1) * 0x40);
    gReplayMenu->tex[2] = ((res)->tex + (2) * 0x40);
    gReplayMenu->tex[3] = ((res)->tex + (3) * 0x40);
    gReplayMenu->tex[4] = ((res)->tex + (4) * 0x40);
    gReplayMenu->tex[5] = ((res)->tex + (5) * 0x40);
    gReplayMenu->tex[6] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )ReplayMenu_Section(3, "host:data/ps2/test/main/DC/Replay/" "dc_replay_tex_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gReplayMenu->tex[7] = ((res)->tex + (0) * 0x40);
    gReplayMenu->tex[8] = ((res)->tex + (1) * 0x40);
    gReplayMenu->tex[11] = ((res)->tex + (2) * 0x40);
    gReplayMenu->tex[12] = ((res)->tex + (3) * 0x40);
    gReplayMenu->tex[13] = ((res)->tex + (4) * 0x40);
    gReplayMenu->tex[15] = ((res)->tex + (5) * 0x40);
    gReplayMenu->tex[16] = ((res)->tex + (6) * 0x40);
    gReplayMenu->tex[17] = ((res)->tex + (7) * 0x40);
    gReplayMenu->texB[1] = ((res)->tex + (8) * 0x40);
    gReplayMenu->texB[2] = ((res)->tex + (9) * 0x40);
    gReplayMenu->texB[4] = ((res)->tex + (10) * 0x40);
    gReplayMenu->texB[6] = ((res)->tex + (11) * 0x40);
    gReplayMenu->texB[7] = ((res)->tex + (12) * 0x40);
    gReplayMenu->texB[8] = ((res)->tex + (13) * 0x40);
    res = (MTexRes * __ptr32 __uptr )ReplayMenu_Section(4, "host:data/ps2/test/main/DC/Replay/" "dc_replay_text_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gReplayMenu->tex[9] = ((res)->tex + (0) * 0x40);
    gReplayMenu->tex[10] = ((res)->tex + (1) * 0x40);
    gReplayMenu->tex[14] = ((res)->tex + (2) * 0x40);
    gReplayMenu->tex[18] = ((res)->tex + (3) * 0x40);
    gReplayMenu->texB[0] = ((res)->tex + (4) * 0x40);
    gReplayMenu->texB[3] = ((res)->tex + (5) * 0x40);
    gReplayMenu->texB[5] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )ReplayMenu_Section(2, "host:data/ps2/test/main/DC/Replay/" "dc_replay_tex_plate_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gReplayMenu->tex[19] = ((res)->tex + (0) * 0x40);
    gReplayMenu->chips = (u32 * __ptr32 __uptr )ReplayMenu_Section(8, "host:data/ps2/test/main/DC/Replay/" "chara_chip_PS2_.pak");
    for (i = 0; i < 0xA5; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gReplayMenu->chips) + ((((u32 * __ptr32 __uptr )(gReplayMenu->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    ({ __auto_type __r2l1 = (gReplayMenu->tex); __auto_type __r2l2 = (ReplayMenu_Section(1, "host:data/ps2/test/main/DC/Replay/" "replay_data_PS2_.fod")); __auto_type __r2l3 = (&gReplayMenu->flash[0]); Flash_Create(__r2l3, __r2l2, __r2l1); });
    Flash_Play(&gReplayMenu->flash[0], 1);
    gReplayMenu->font = ReplayMenu_Section(9, "host:data/ps2/test/main/DC/Replay/" "font_datacenter_PS2_.pak");
    ({ __auto_type __r2l4 = (ReplayMenu_Section(5, "host:data/ps2/test/main/DC/Replay/" "if_system_window_JP_PS2_.pak")); Dialog_Init(__r2l4, 0, 0); });
    McFlow_Init(1);
    McFlow_SetModeCb(7, 0, ReplayMenu_OnScanDone, 0);
    McFlow_SetModeCb(7, 1, ReplayMenu_OnScanFailed, 0);
    McFlow_SetModeCb(7, 2, ReplayMenu_OnScanRefused, 0);
    McFlow_SetModeCb(7, 3, ReplayMenu_OnCardRemoved, 0);
    McFlow_SetModeCb(8, 0, ReplayMenu_OnAskYes, 0);
    McFlow_SetModeCb(8, 1, ReplayMenu_OnAskFailed, 0);
    McFlow_SetModeCb(8, 2, ReplayMenu_OnAskNo, 0);
    McFlow_SetModeCb(8, 3, ReplayMenu_OnCardRemoved, 0);
    McFlow_SetModeCb(9, 0, ReplayMenu_OnRemovedDone, 0);
    McFlow_SetModeCb(9, 1, ReplayMenu_OnRemovedFailed, 0);
    McFlow_SetModeCb(9, 2, ReplayMenu_OnRemovedRefused, 0);
    McFlow_SetModeCb(9, 3, ReplayMenu_OnCardRemoved, 0);
    McFlow_SetModeCb(6, 0, ReplayMenu_OnLoadDone, 0);
    McFlow_SetModeCb(6, 1, ReplayMenu_OnLoadFailed, 0);
    McFlow_SetModeCb(6, 2, ReplayMenu_OnLoadRefused, 0);
    McFlow_SetModeCb(6, 3, ReplayMenu_OnCardRemoved, 0);
    McFlow_SetModeCb(5, 0, ReplayMenu_OnSaveDone, 0);
    McFlow_SetModeCb(5, 1, ReplayMenu_OnSaveFailed, 0);
    McFlow_SetModeCb(5, 2, ReplayMenu_OnSaveRefused, 0);
    McFlow_SetModeCb(5, 3, ReplayMenu_OnCardRemoved, 0);
    Progress_ClearTeams();
    gReplayMenu->timer = 30;
    gReplayMenu->cursor = ((ZaProgress * __ptr32 __uptr )gProgress)->replayCursor;
}


void ReplayMenu_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gReplayMenu->flash[i]);
    }
    if (!(gReplayMenu->flags & 4)) {
        Progress_ClearTeams();
        ReplayMenu_PlayNoData("fl_no_data_in");
        ReplayMenu_LightPlate(((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1);
        gReplayMenu->busy = 1;
        Dialog_SetLayout(1);
        McFlow_Start(7);
        gReplayMenu->flags |= 4;
    }
}


void ReplayMenu_Term(void) {
    s32 i;

    Dialog_Term();
    McFlow_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gReplayMenu->flash[i]);
    }
    if (gReplayMenu->res != 0) {
        Heap_Free(gReplayMenu->res);
        gReplayMenu->res = 0;
    }
    if (gReplayMenu != 0) {
        Heap_Free(gReplayMenu);
        gReplayMenu = 0;
    }
}


static inline void ReplayMenu_SetUv(char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(&gReplayMenu->flash[0], parent, name, &ref);
    Flash_ClipSetUv(&gReplayMenu->flash[0], &ref, uv);
}


static inline void ReplayMenu_SetCell(MFlashUv *uv, s32 col, s32 row, s32 w, s32 h) {
    uv->x0 = col * w;
    uv->x1 = uv->x0 + w;
    uv->y0 = row * h;
    uv->y1 = uv->y0 + h;
}


void ReplayMenu_Draw(void) {
    MFlashRef ref;
    char parent[0x100];
    char name[0x100];
    MFlashUv uv;
    s32 num;
    s32 i;

    {
        ReplayMenu_SetCell(&uv, 0, 1, 0x20, 0x20);
        ReplayMenu_SetUv("mc_yajirusi_up", "mc_yajirusi_icon_up", &uv);
        ReplayMenu_SetCell(&uv, 1, 1, 0x20, 0x20);
        ReplayMenu_SetUv("mc_yajirusi_down", "mc_yajirusi_icon_down", &uv);
    }

    if (gReplayMenu->cursor == 0) {
        strcpy(parent, "mc_yajirusi_up");
        strcpy(name, "mc_yajirusi_icon_up");
    } else if (gReplayMenu->cursor == 7 - 1) {
        strcpy(parent, "mc_yajirusi_down");
        strcpy(name, "mc_yajirusi_icon_down");
    }
    Flash_FindLabel(&gReplayMenu->flash[0], parent, name, &ref);
    Flash_ClipSetFlags(&gReplayMenu->flash[0], &ref, 2, 0);

    num = gReplayMenu->cursor + 1;
    for (i = 1; i >= 0; i--) {
        s32 digit;

        sprintf(parent, "mc_list_num_%d", i);
        digit = num / (s32)Port_pow(0x14000000000000p-49, i);
        num -= digit * (s32)Port_pow(0x14000000000000p-49, i);
        ReplayMenu_SetCell(&uv, digit % 4, digit / 4, 0x20, 0x20);
        ReplayMenu_SetUv(0, parent, &uv);
    }

    {
        ReplayMenu_SetCell(&uv, 0, ((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1, 0x100, 0x20);
        ReplayMenu_SetUv("mc_menu_play_plate", "mc_menu_text1_on", &uv);
        ReplayMenu_SetCell(&uv, 0, ((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1, 0x100, 0x20);
        ReplayMenu_SetUv("mc_menu_play_plate", "mc_menu_text1_off", &uv);
    }
    ReplayMenu_DrawChips();
    Sprite_DrawPicture(gReplayMenu->bg, 0, 0, 0x80);
    Flash_Draw(&gReplayMenu->flash[0]);
    gReplayMenu->mcState = McFlow_Update();
}


void ReplayMenu_WatchCard(void) {
    s32 ret;

    if (gReplayMenu->busy == 1 || gReplayMenu->busy == 2) {
        return;
    }
    if (gReplayMenu->busy == 4) {
        return;
    }
    if (gReplayMenu->busy == 3) {
        return;
    }
    if (gReplayMenu->flags & 1) {
        return;
    }
    if (gReplayMenu->mcState != 0) {
        return;
    }
    ret = McFlow_PollCard();
    if (ret == 0) {
        return;
    }
    switch (ret) {
    case 2:
        if (gReplayMenu->flags & 8) {
            Progress_ClearTeams();
            ReplayMenu_RefreshSlot();
            gReplayMenu->busy = 4;
            Dialog_SetLayout(1);
            McFlow_Start(9);
        }
        break;
    case 1:
        if (!(gReplayMenu->flags & 8) && gReplayMenu->busy != 3) {
            gReplayMenu->flags |= 8;
            gReplayMenu->busy = ret;
            Dialog_SetLayout(1);
            McFlow_Start(7);
        }
        break;
    }
}


static inline s32 ReplayMenu_ClampCursor(s32 *cursor) {
    s32 max = 7 - 1;

    if (*cursor < 0) {
        *cursor = 0;
        return 0;
    }
    if (*cursor > max) {
        *cursor = max;
        return 0;
    }
    return 1;
}


void ReplayMenu_Input(void) {
    if (gReplayMenu->busy == 3 && Dialog_IsClosed()) {
        gReplayMenu->busy = 0;
    }
    if (!(gReplayMenu->flash[0].flags & 2)) {
        return;
    }
    if (gReplayMenu->flags & 1) {
        return;
    }
    if (((ZaProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gReplayMenu->mcState != 0) {
        return;
    }
    if (gReplayMenu->busy != 0) {
        return;
    }
    if (gPad[0].gameRepeat & 0x00000008) {
        gReplayMenu->cursor--;
        if (ReplayMenu_ClampCursor(&gReplayMenu->cursor)) {
            Snd_PlaySe(1, 0);
            ReplayMenu_RefreshSlot();
            Flash_GotoLabel(&gReplayMenu->flash[0], "fl_next_file", 1);
        }
    } else if (gPad[0].gameRepeat & 0x00000004) {
        gReplayMenu->cursor++;
        if (ReplayMenu_ClampCursor(&gReplayMenu->cursor)) {
            Snd_PlaySe(1, 0);
            ReplayMenu_RefreshSlot();
            Flash_GotoLabel(&gReplayMenu->flash[0], "fl_next_file", 1);
        }
    } else if (gPad[0].gamePressed & 0x00000200) {
        if (((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1) {

            gReplayMenu->busy = 2;
            Dialog_SetLayout(1);
            McFlow_SetSlot(gReplayMenu->cursor);
            McFlow_Start(5);
            ReplayMenu_ConfirmPlate();
            Snd_PlaySe(1, 1);
        } else if (((ZaProgress * __ptr32 __uptr )gProgress)->replay[gReplayMenu->cursor].flags & 1) {

            gReplayMenu->busy = 2;
            Dialog_SetLayout(1);
            McFlow_SetSlot(gReplayMenu->cursor);
            McFlow_Start(6);
            ReplayMenu_ConfirmPlate();
            Snd_PlaySe(1, 1);
        } else {
            Snd_PlaySe(1, 7);
        }
    } else if (gPad[0].gamePressed & 0x00000400) {
        if (((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1) {
            gReplayMenu->busy = 3;
            Dialog_SetLayout(1);
            McFlow_Start(8);
        } else {
            gReplayMenu->flags |= 1;
            gReplayMenu->result = 0;
        }
        Snd_PlaySe(1, 2);
    }
}


s32 ReplayMenu_CheckLeave(s32 *result) {
    if ((gReplayMenu->flags & 1) && gReplayMenu->busy != 3) {
        if (!(gReplayMenu->flags & 2)) {
            gReplayMenu->flags |= 2;
            Flash_GotoLabel(&gReplayMenu->flash[0], "fl_list_out", 1);
            ColorFade_StartOut(0, 0, 0, 20);
        }
        if (--gReplayMenu->timer == 0) {
            *result = gReplayMenu->result;
            ((ZaProgress * __ptr32 __uptr )gProgress)->replayCursor = gReplayMenu->cursor;
            return 1;
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
        }
    }
    return 0;
}






s32 ReplayMenu_Run(s32 section) {
    s32 result;

    ReplayMenu_Init(section);
    ColorFade_StartIn(0, 0, 0, 20);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        ReplayMenu_Update();
        ReplayMenu_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ReplayMenu_CheckLeave(&result)) {
            break;
        }
        ReplayMenu_Input();
        ReplayMenu_WatchCard();
    }
    ReplayMenu_Term();
    Dma_ResetBuffers();
    if (((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags & 1) {
        ((ZaProgress * __ptr32 __uptr )gProgress)->replayFlags ^= 1;
    }
    return result;
}
