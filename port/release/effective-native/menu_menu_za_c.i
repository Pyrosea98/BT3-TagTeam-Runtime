# 1 "/src/src/menu/menu_za_c.c"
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
# 1 "/src/src/menu/menu_za_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_za_c.c" 2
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
# 3 "/src/src/menu/menu_za_c.c" 2
# 18 "/src/src/menu/menu_za_c.c"
static inline void *PassChk_Section(u32 *pack, s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[n] >> 2) << 2));
}


void PassChk_Init(u32 *pack) {
    gPassChk = Heap_Alloc(sizeof(PassChk), 0x20, 0, 2);
    memset(gPassChk, 0, sizeof(PassChk));
    gPassChk->oldChara = PassChk_Section(pack, 1, "host:data/ps2/test/main/DC/PWD_INPUT/" "password_chara_ID_Neo_PS2_.dat");
    gPassChk->oldItem = PassChk_Section(pack, 2, "host:data/ps2/test/main/DC/PWD_INPUT/" "password_chara_item_Neo_PS2_.dat");
    gPassChk->preset = PassChk_Section(pack, 3, "host:data/ps2/test/main/DC/PWD_INPUT/" "password_Item_toZs3_PS2_.dat");
    gPassChk->chara = PassChk_Section(pack, 5, "host:data/ps2/test/main/DC/PWD_INPUT/" "progress_chara_param_neo_PS2_.dat");
    gPassChk->item = PassChk_Section(pack, 4, "host:data/ps2/test/main/DC/PWD_INPUT/" "zitem_parameter_neo_PS2_.dat");
}


void PassChk_Term(void) {
    if (gPassChk != 0) {
        Heap_Free(gPassChk);
        gPassChk = 0;
    }
}






ZaChrPass PassChk_ConvertOld(ZaOldPass *old) {
    ZaChrPass out;
    ZaChrEntry * __ptr32 __uptr charaTbl = (ZaChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    u32 level = 0;
    u32 defense = 0;
    u32 attack = 0;
    s32 chara;
    s32 cls;
    s32 type;
    s32 (* __ptr32 __uptr row)[7];
    s32 i;

    memset(&out, 0, sizeof(out));
    chara = gPassChk->oldChara[old->charId];
    out.extraSlots = 7 - charaTbl[chara].slots;
    for (i = 0; i < 7; i++) {
        if ((u32)(old->item[i] - 1) < 0x109) {
            PassOldItem * __ptr32 __uptr item = &gPassChk->oldItem[old->item[i] - 1];

            level += item->level;
            defense += item->defense;
            attack += item->attack;
        }
    }
    if (level == 0) {
        cls = 0;
    } else if (level >= 1 && level <= 7) {
        cls = 1;
    } else if (level >= 8 && level <= 14) {
        cls = 2;
    } else if (level >= 15 && level <= 21) {
        cls = 3;
    } else if (level >= 22 && level <= 28) {
        cls = 4;
    } else if (level >= 29 && level <= 35) {
        cls = 5;
    } else {
        cls = 0;
    }
    row = gPassChk->preset[cls];
    if (attack < defense) {
        type = 0;
    } else if (defense < attack) {
        type = 1;
    } else if (defense == attack) {
        type = 2;
    } else {
        type = 0;
    }
    out.charId = chara;
    for (i = 0; i < 7; i++) {
        if (row[type][i] != 999) {
            out.item[i] = row[type][i] + 1;
        } else {
            out.item[i] = 0;
        }
    }
    return out;
}


s32 PassChk_IsOldValid(ZaOldPass *old) {
    u32 chara = old->charId;
    s32 i;

    if (chara >= 0xCA) {
        return 0;
    }
    if (chara == 0x82 || chara == 0x84) {
        return 0;
    }
    if (chara == 0xC8) {
        chara = 0x82;
    } else if (chara == 0xCA) {
        chara = 0x84;
    }
    if (gPassChk->chara[chara].valid == 0) {
        return 0;
    }
    if ((u32)old->unk20 >= 3) {
        return 0;
    }
    for (i = 0; i < 7; i++) {
        if (old->item[i] != 0) {
            u32 item = old->item[i] - 1;

            if (item >= 0x15F) {
                return 0;
            }
            if (gPassChk->item[item].flags & 1) {
                return 0;
            }
            if (!(gPassChk->item[item].flags & 0x20)) {
                return 0;
            }
            if (item == 0xA2) {
                if (chara >= 0x24 && chara <= 0x26 || chara == 0x53 || chara == 0x76 || chara == 0x77) {
                    return 0;
                }
            }
            if (gPassChk->item[item].group != 0) {
                if (!(gPassChk->chara[chara].mask & (1 << (gPassChk->item[item].group - 1)))) {
                    return 0;
                }
            }
        }
    }
    return 1;
}







s32 PassChk_IsValid(ZaChrPass *pass) {
    s32 fill = 0;
    s32 cost = 0;
    ZaItemEntry * __ptr32 __uptr itemTbl = (ZaItemEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    ZaChrEntry * __ptr32 __uptr charaTbl = (ZaChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    u32 chara = pass->charId;
    s32 extra;
    s32 i;
    s32 j;

    if (chara > 0xA0) {
        return 0;
    }
    extra = pass->extraSlots;
    if (charaTbl[chara].slots + extra > 7) {
        return 0;
    }
    for (i = 0; i < 8; i++) {
        if (pass->item[i] != 0) {
            u32 item = pass->item[i] - 1;

            if (itemTbl[item].type == 3) {
                fill = 1;
            }
            if (item >= 0x15E) {
                return 0;
            }
            for (j = 0; j < 7; j++) {
                u32 other = pass->item[j] - 1;

                if (j != i && item == other) {
                    return 0;
                }
            }
            for (j = i + 1; j < 7; j++) {
                u32 other = pass->item[j] - 1;

                if (other < 0x15E && j != i) {
                    if (itemTbl[item].type == itemTbl[other].type) {
                        if (itemTbl[item].kind == itemTbl[other].kind) {
                            return 0;
                        }
                    }
                }
            }
            if (i == 7) {
                if (itemTbl[item].type != 2) {
                    return 0;
                }
            } else if (itemTbl[item].type == 2) {
                return 0;
            }
            if (itemTbl[item].flags & 5) {
                return 0;
            }
            if ((itemTbl[item].flags & 0x18) != 0x18) {
                if ((charaTbl[chara].flags & 1) && (itemTbl[item].flags & 0x10)) {
                    return 0;
                }
                if ((charaTbl[chara].flags & 2) && (itemTbl[item].flags & 8)) {
                    return 0;
                }
            }
            cost += itemTbl[item].slots;
        } else if (i < 6 && pass->item[i + 1] != 0) {
            return 0;
        }
    }
    if (fill) {
        extra = pass->extraSlots = 7 - charaTbl[chara].slots;
    }
    if (extra + charaTbl[chara].slots < cost) {
        return 0;
    }
    return 1;
}
