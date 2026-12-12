# 1 "/src/src/menu/menu_x_c.c"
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
# 1 "/src/src/menu/menu_x_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_x_c.c" 2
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
# 3 "/src/src/menu/menu_x_c.c" 2
# 1 "include/menu/menu_y.h" 1



# 1 "include/types.h" 1
# 5 "include/menu/menu_y.h" 2
# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 6 "include/menu/menu_y.h" 2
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
# 7 "include/menu/menu_y.h" 2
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
# 8 "include/menu/menu_y.h" 2
# 22 "include/menu/menu_y.h"
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void IconWin_SetIcon(s32 icon);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 kind);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsgTable(void *table);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetCursor(s32 cursor);
extern s32 Dialog_IsClosed(void);
extern void SndOpt_Apply(void);
extern void Dialog_Init(void *file, void *msgTbl, s32 size);
extern void Dialog_Term(void);
# 82 "include/menu/menu_y.h"
void Option_Draw(void);
void Option_PlateGoto(s32 unused, s32 clip, char *label);
s32 Option_SetKeyMark(s32 row);
void Option_UpdateReset(void);
void Option_SetBottomText(MFlash *flash, MFlashRef *ref, char *name, MFlashUv uv);
void Option_SetMenuText(MFlash *flash, MFlashRef *ref, char *name, MFlashUv uv);
void Option_DimPickers(void);
void Option_SetBgmScissor(void);
void Option_ResetScissor(void);
void Option_OnSaved(void);
void Option_Term(void);
# 4 "/src/src/menu/menu_x_c.c" 2



Option * __ptr32 __uptr gOption = 0;
# 30 "/src/src/menu/menu_x_c.c"
s32 Option_Init(s32 section) {
    MFlashRef ref;
    char name[0x40];
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gOption = Heap_Alloc(sizeof(Option), 0x20, 0, 2);
    memset(gOption, 0, sizeof(Option));
    gOption->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc10) + ((((u32 * __ptr32 __uptr )(gMenuArc10))[section] >> 2) << 2));
    gOption->res = Sprite_Unpack(gOption->pack, 0, 0);






    do {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[30] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        i = 0;
        gOption->bg = res;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[22] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[27] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[21] = ((res)->tex + (0) * 0x40);
        gOption->tex[24] = ((res)->tex + (1) * 0x40);
        gOption->tex[23] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[32] = ((res)->tex + (0) * 0x40);
        gOption->tex[31] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[33] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[25] = ((res)->tex + (0) * 0x40);
        gOption->tex[26] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[16] = ((res)->tex + (0) * 0x40);
        gOption->tex[19] = ((res)->tex + (1) * 0x40);
        gOption->tex[18] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[15] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[17] = ((res)->tex + (0) * 0x40);
        gOption->tex[20] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[37] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[36] = ((res)->tex + (0) * 0x40);
        gOption->tex[38] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[46] = ((res)->tex + (0) * 0x40);
        gOption->tex[47] = ((res)->tex + (1) * 0x40);
        gOption->tex[48] = ((res)->tex + (2) * 0x40);
        gOption->tex[50] = ((res)->tex + (3) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[49] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[28] = ((res)->tex + (0) * 0x40);
        gOption->tex[29] = ((res)->tex + (1) * 0x40);
        gOption->tex[30] = ((res)->tex + (3) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[34] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[1] = ((res)->tex + (0) * 0x40);
        gOption->tex[0] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[2] = ((res)->tex + (0) * 0x40);
        gOption->tex[5] = ((res)->tex + (1) * 0x40);
        gOption->tex[4] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[3] = ((res)->tex + (0) * 0x40);
        gOption->tex[7] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[10] = ((res)->tex + (0) * 0x40);
        gOption->tex[13] = ((res)->tex + (1) * 0x40);
        gOption->tex[12] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[11] = ((res)->tex + (0) * 0x40);
        gOption->tex[14] = ((res)->tex + (2) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[40] = ((res)->tex + (0) * 0x40);
        gOption->tex[39] = ((res)->tex + (1) * 0x40);
        gOption->tex[42] = ((res)->tex + (6) * 0x40);
        gOption->tex[41] = ((res)->tex + (9) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[25] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[45] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[43] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[44] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[34] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[8] = ((res)->tex + (0) * 0x40);
        gOption->tex[9] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[35] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[29] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gOption->tex[6] = ((res)->tex + (0) * 0x40);
        gOption->bgmIds = (s32 * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[37] >> 2) << 2)) + 0x10);
        gOption->bgmCount = gOption->res[gOption->res[37] >> 2];
        gOption->bgmCount--;
        gOption->bgmCount -= 4;
        BgmList_ApplyUnlocks(&gOption->bgmCount, gOption->bgmIds);
        Flash_Create(&gOption->flash[0], ((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[8] >> 2) << 2)), gOption->tex);
        Flash_Play(&gOption->flash[0], 1);

        Flash_FindLabel(&gOption->flash[0], 0, name, &ref);
        Dialog_Init(((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[35] >> 2) << 2)), 0, 0);
        gOption->dialogMsg = ((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[38] >> 2) << 2));
        McFlow_Init(1);
        McFlow_SetDoneCb(0, Option_OnSaved, 0);
        gOption->subtitles = ((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[36] >> 2) << 2));
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        IconWin_Init(((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[32] >> 2) << 2)), res);
        IconWin_Open();
        gOption->msgText = ((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[33] >> 2) << 2));
        MsgWin_Init(((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[31] >> 2) << 2)), gOption->msgText, 0, (s32)gOption->unk1B0);
        MsgWin_Open();
        gOption->cursor = 1;
        gOption->state = (-1);
        gOption->bgmVolume = gSaveData->bgmVolume;
        gOption->seVolume = gSaveData->seVolume;
        gOption->voiceLine = 0;
        gOption->picker = 0;
        gOption->page = 0;
        gOption->unk134 = 0;
        gOption->bgmBottom = 6;
        gOption->keyOld = -1;
        gOption->keyRow = 5;
        for (; i < 2; i++) {
            gOption->key[i][0] = 2;
            gOption->key[i][1] = 1;
            gOption->key[i][2] = 0;
            gOption->key[i][3] = 3;
            gOption->key[i][4] = 4;
            gOption->key[i][5] = 5;
            gOption->key[i][6] = 6;
            gOption->key[i][7] = 7;
        }
    } while (0);
    return 1;
}


s32 Option_Run(s32 section) {
    Option_Init(section);
    ColorFade_StartIn(0, 0, 0, 20);
    while (gOption->mcBusy || Option_Input()) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        Option_Draw();
        File_Stub264D90();
        Gfx_EndFrame(1);
        Dma_Flush();
    }
    Option_Term();
    Dma_ResetBuffers();
    return 0;
}
# 210 "/src/src/menu/menu_x_c.c"
s32 Option_Input(void) {
    s32 ret = 1;
    s32 i;

    if (!(gOption->flash[0].flags & 2)) {
        return 1;
    }
    switch (gOption->state) {
    case (-1):
        if (gOption->started == 0) {
            Option_PlateGoto(0, 0, "fl_on_start");
            gOption->started = 1;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            gOption->state = 0;
        }
        break;
    case 0:
        if (gOption->greeted == 0) {
            if (Voice_GetStat(0) == 5) {
                gOption->voiceLine = 1;
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, 1);
                gOption->greeted = 1;
            }
        }
        if (gPad[0].gameRepeat & 0x00000008) {
            if (gOption->cursor == 5) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 0, "fl_off_start");
            }
            gOption->cursor--;
            if (gOption->cursor <= 0) {
                gOption->cursor = 5;
            }
            if (gOption->cursor == 5) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 0, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            gOption->voiceLine = gOption->cursor;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            gOption->greeted = 1;
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gOption->cursor == 5) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 0, "fl_off_start");
            }
            gOption->cursor++;
            if (gOption->cursor > 5) {
                gOption->cursor = 1;
            }
            if (gOption->cursor == 5) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 0, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            gOption->voiceLine = gOption->cursor;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            gOption->greeted = 1;
        } else if (gPad[0].gamePressed & 0x00000200) {

            if (gOption->state != 5) {
                Option_PlateGoto(0, 0, "fl_ok");
            }
            gOption->state = gOption->cursor;
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            if (gOption->state == 1) {
                if (gOption->greeted == 0) {
                    gOption->voiceLine = 1;
                    Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, 1);
                    gOption->greeted = 1;
                }
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                gOption->value = 1;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = 0;
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->picker = 0;
            } else if (gOption->state == 2) {
                Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
                Option_PlateGoto(0, 0, "fl_off_start");
                gOption->cursor = 7;
                gOption->voiceLine = gOption->cursor;
                Option_PlateGoto(0, 1, "fl_on_start");
                gOption->fromPage = 0;
                gOption->page = 1;
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
            } else if (gOption->state == 3) {
                Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
                Option_PlateGoto(0, 0, "fl_off_start");
                gOption->cursor = 12;
                gOption->voiceLine = 11;
                Option_PlateGoto(0, 2, "fl_on_start");
                gOption->fromPage = 0;
                gOption->page = 2;
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            } else if (gOption->state == 4) {
                Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
                Option_PlateGoto(0, 0, "fl_off_start");
                gOption->cursor = 17;
                gOption->voiceLine = 23;
                Option_PlateGoto(0, 10, "fl_on_start");
                gOption->fromPage = 0;
                gOption->page = 3;
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            }
            gOption->greeted = 1;
        } else if (gPad[0].gamePressed & 0x00000400) {
            if (gOption->cursor == 5) {
                if (gOption->dirty != 0) {
                    gOption->unk194 = 1;
                    gOption->state = (-2);
                    McFlow_Start(4);
                    gOption->mcBusy = 1;
                    ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
                    break;
                }
                ColorFade_StartOut(0, 0, 0, 20);
                gOption->state = 5;
            } else {
                Option_PlateGoto(0, 0, "fl_off_start");
                gOption->cursor = 5;
                gOption->voiceLine = gOption->cursor;
                Option_PlateGoto(0, 3, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
        }
        break;
    case 2:
        if (gPad[0].gameRepeat & 0x00000008) {
            if (gOption->cursor == 10) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 1, "fl_off_start");
            }
            gOption->cursor--;
            if (gOption->cursor < 7) {
                gOption->cursor = 10;
            }
            if (gOption->cursor == 10) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 1, "fl_on_start");
            }
            gOption->voiceLine = gOption->cursor;
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gOption->cursor == 10) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 1, "fl_off_start");
            }
            gOption->cursor++;
            if (gOption->cursor > 10) {
                gOption->cursor = 7;
            }
            if (gOption->cursor == 10) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 1, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            gOption->voiceLine = gOption->cursor;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000200) {
            s32 cur = gOption->cursor;

            if (cur == 7) {
                Option_PlateGoto(0, 1, "fl_ok");
                gOption->state = gOption->cursor;
                gOption->type = gSaveData->unk1694;
                gOption->valueOld = gOption->type;
                Flash_GotoLabel(&gOption->flash[0], "fl_type_in", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (cur == 8) {
                gOption->value = 0;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = 1;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = gSaveData->unk1698;
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->valueOld = gOption->value;
                Option_PlateGoto(0, 1, "fl_ok");
                gOption->state = gOption->cursor;
                gOption->picker = 4;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (cur == 9) {
                gOption->screenX = gSaveData->screenX;
                gOption->screenY = gSaveData->screenY;
                Option_PlateGoto(0, 1, "fl_ok");
                IconWin_Close();
                MsgWin_Close();
                gOption->state = gOption->cursor;
                Flash_GotoLabel(&gOption->flash[0], "fl_layout_in", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (cur == 10) {
                Option_PlateGoto(0, 3, "fl_ok");
                gOption->state = cur;
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            Option_PlateGoto(0, 1, "fl_off_start");
            Option_PlateGoto(0, 3, "fl_off_start");
            gOption->state = 0;
            gOption->cursor = 2;
            gOption->voiceLine = gOption->cursor;
            gOption->page = 0;
            gOption->fromPage = 1;
            Option_PlateGoto(0, 0, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
        }
        break;
    case 7:
        if (gPad[0].gamePressed & 0x00000001) {
            gOption->typePrev = gOption->type;
            gOption->type--;
            if (gOption->type < 0) {
                gOption->type = 2;
            }
            Flash_GotoLabel(&gOption->flash[0], "fl_type_right", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000002) {
            gOption->typePrev = gOption->type;
            gOption->type++;
            if (gOption->type > 2) {
                gOption->type = 0;
            }
            Flash_GotoLabel(&gOption->flash[0], "fl_type_left", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            if (gOption->valueOld != gOption->type) {
                gOption->dirty = 1;
            }
            gSaveData->unk1694 = gOption->type;
            gOption->state = 2;
            Option_PlateGoto(0, 1, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_type_out", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            gOption->state = 2;
            Option_PlateGoto(0, 1, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_type_out", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
        }
        break;
    case 9:
        if ((gPad[0].gameRepeat & 0x00000001) && gSaveData->screenX > -16) {
            gSaveData->screenX--;
        } else if ((gPad[0].gameRepeat & 0x00000002) && gSaveData->screenX < 16) {
            gSaveData->screenX++;
        } else if ((gPad[0].gameRepeat & 0x00000008) && gSaveData->screenY > -16) {
            gSaveData->screenY--;
        } else if ((gPad[0].gameRepeat & 0x00000004) && gSaveData->screenY < 16) {
            gSaveData->screenY++;
        } else if (gPad[0].gamePressed & 0x00001000) {
            gOption->state = 11;
        } else if (gPad[0].gamePressed & 0x00000200) {

            if (gSaveData->screenX != gOption->screenX && gSaveData->screenY != gOption->screenY) {
                gOption->dirty = 1;
            }
            Option_PlateGoto(0, 1, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_layout_out", 1);
            gOption->state = 2;
            IconWin_Open();
            MsgWin_Open();
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            Flash_GotoLabel(&gOption->flash[0], "fl_layout_out", 1);
            gSaveData->screenX = gOption->screenX;
            gSaveData->screenY = gOption->screenY;
            gOption->state = 2;
            MsgWin_Open();
            IconWin_Open();
            Option_PlateGoto(0, 1, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
        }
        break;
    case 3:
        if (gPad[0].gameRepeat & 0x00000008) {
            if (gOption->cursor >= 16) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 2, "fl_off_start");
            }
            gOption->cursor--;
            if (gOption->cursor < 12) {
                gOption->cursor = 16;
            }
            if (gOption->cursor >= 16) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 2, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->cursor == 12) {
                gOption->voiceLine = 11;
            } else if (gOption->cursor == 13) {
                gOption->voiceLine = gOption->cursor;
            } else if (gOption->cursor == 14) {
                gOption->voiceLine = 17;
            } else if (gOption->cursor == 16) {
                gOption->voiceLine = 10;
            } else {
                gOption->voiceLine = 18;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gOption->cursor >= 16) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 2, "fl_off_start");
            }
            gOption->cursor++;
            if (gOption->cursor > 16) {
                gOption->cursor = 12;
            }
            if (gOption->cursor >= 16) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 2, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->cursor == 12) {
                gOption->voiceLine = 11;
            } else if (gOption->cursor == 13) {
                gOption->voiceLine = gOption->cursor;
            } else if (gOption->cursor == 14) {
                gOption->voiceLine = 17;
            } else if (gOption->cursor == 16) {
                gOption->voiceLine = 10;
            } else {
                gOption->voiceLine = 18;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000200) {
            if (gOption->cursor == 12) {
                gOption->value = 0;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = 1;
                Option_PlateGoto(0, 4, "fl_off_start");
                Option_PlateGoto(0, 2, "fl_ok");
                gOption->value = gSaveData->soundMode;
                gOption->valueOld = gOption->value;
                gOption->picker = 3;
                gOption->state = gOption->cursor;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                Option_PlateGoto(0, 4, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (gOption->cursor == 13) {
                Option_PlateGoto(0, 2, "fl_ok");
                gOption->value = 0;
                gOption->picker = 7;
                gOption->bgmVolume = gSaveData->bgmVolume;
                gOption->seVolume = gSaveData->seVolume;
                Option_PlateGoto(0, 8, "fl_on_start");
                Option_PlateGoto(0, 9, "fl_off_start");
                gOption->state = gOption->cursor;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (gOption->cursor == 14) {
                Option_PlateGoto(0, 2, "fl_ok");
                MsgWin_Close();
                gOption->state = gOption->cursor;
                Flash_GotoLabel(&gOption->flash[0], "fl_bgm_in", 1);
                Option_PlateGoto(0, 7, "fl_on_start");
                Bgm_Stop();
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (gOption->cursor == 15) {
                Option_PlateGoto(0, 2, "fl_ok");
                gOption->value = 0;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = 1;
                Option_PlateGoto(0, 4, "fl_off_start");
                gOption->value = (gSaveData->flags ^ 1) & 1;
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->state = gOption->cursor;
                gOption->picker = 6;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (gOption->cursor == 16) {
                Option_PlateGoto(0, 3, "fl_ok");
                gOption->state = gOption->cursor;
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            if (gOption->cursor != 16) {
                Option_PlateGoto(0, 2, "fl_off_start");
            } else {
                Option_PlateGoto(0, 3, "fl_off_start");
            }
            gOption->state = 0;
            gOption->cursor = 3;
            gOption->voiceLine = gOption->cursor;
            gOption->page = 0;
            gOption->fromPage = 2;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            gOption->fromPage = 3;
            Option_PlateGoto(0, 0, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        break;
    case 13:
        if ((gPad[0].gamePressed & 0x00000008) && gOption->value != 0) {
            gOption->value = 0;
            Option_PlateGoto(0, 8, "fl_on_start");
            Option_PlateGoto(0, 9, "fl_off_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000004) && gOption->value != 1) {
            gOption->value = 1;
            Option_PlateGoto(0, 8, "fl_off_start");
            Option_PlateGoto(0, 9, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000400) {
            Option_PlateGoto(0, 8, "fl_off_start");
            Option_PlateGoto(0, 9, "fl_off_start");
            Option_PlateGoto(0, 2, "fl_on_start");
            gSaveData->bgmVolume = gOption->bgmVolume;
            gSaveData->seVolume = gOption->seVolume;
            Bgm_SetVolume(0x40);
            gOption->state = 3;
            Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
        } else if (gOption->value == 0) {
            if (gPad[0].gameRepeat & 0x00000001) {
                Option_PlateGoto(0, 8, "fl_off_start");
                if (--gSaveData->bgmVolume < 0) {
                    gSaveData->bgmVolume = 9;
                }
                Option_PlateGoto(0, 8, "fl_on_start");
                Bgm_SetVolume(0x40);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            } else if (gPad[0].gameRepeat & 0x00000002) {
                Option_PlateGoto(0, 8, "fl_off_start");
                if (++gSaveData->bgmVolume > 9) {
                    gSaveData->bgmVolume = 0;
                }
                Option_PlateGoto(0, 8, "fl_on_start");
                Bgm_SetVolume(0x40);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            } else if (gPad[0].gamePressed & 0x00000200) {
                if (gOption->bgmVolume != gSaveData->bgmVolume) {
                    gOption->dirty = 1;
                }
                gOption->bgmVolume = gSaveData->bgmVolume;
                Option_PlateGoto(0, 8, "fl_ok");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            }
        } else {
            if (gPad[0].gameRepeat & 0x00000001) {
                Option_PlateGoto(0, 9, "fl_off_start");
                if (--gSaveData->seVolume < 0) {
                    gSaveData->seVolume = 9;
                }
                Option_PlateGoto(0, 9, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            } else if (gPad[0].gameRepeat & 0x00000002) {
                Option_PlateGoto(0, 9, "fl_off_start");
                if (++gSaveData->seVolume > 9) {
                    gSaveData->seVolume = 0;
                }
                Option_PlateGoto(0, 9, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            } else if (gPad[0].gamePressed & 0x00000200) {
                if (gOption->seVolume != gSaveData->seVolume) {
                    gOption->dirty = 1;
                }
                gOption->seVolume = gSaveData->seVolume;
                Option_PlateGoto(0, 9, "fl_ok");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            }
        }
        break;
    case 14:
        if (gPad[0].gameRepeat & 0x00000008) {
            if (gOption->bgmCursor > 0) {
                Option_PlateGoto(0, 7, "fl_off_start");
                gOption->bgmCursor--;
                if (gOption->bgmTop > gOption->bgmCursor) {
                    gOption->bgmExtra = gOption->bgmBottom - 1;
                    gOption->bgmTop--;
                    gOption->bgmBottom--;
                    Flash_GotoLabel(&gOption->flash[0], "fl_bgm_down", 1);
                }
                Option_PlateGoto(0, 7, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gOption->bgmCursor < gOption->bgmCount - 1) {
                Option_PlateGoto(0, 7, "fl_off_start");
                gOption->bgmCursor++;
                if (gOption->bgmBottom <= gOption->bgmCursor) {
                    gOption->bgmExtra = gOption->bgmTop;
                    gOption->bgmTop++;
                    gOption->bgmBottom++;
                    Flash_GotoLabel(&gOption->flash[0], "fl_bgm_up", 1);
                }
                Option_PlateGoto(0, 7, "fl_on_start");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x00000200) {
            Option_PlateGoto(0, 7, "fl_ok");
            if (gOption->bgmIds[gOption->bgmCursor] != 0x19) {
                Bgm_Play(gOption->bgmIds[gOption->bgmCursor] + 0x10B16);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else {
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            MsgWin_Open();
            gOption->state = 3;
            gOption->cursor = 14;
            Flash_GotoLabel(&gOption->flash[0], "fl_bgm_cansel", 1);
            Option_PlateGoto(0, 2, "fl_on_start");
            Bgm_Play(0x10B18);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, 17);
        }
        break;
    case 4:
        if (gPad[0].gameRepeat & 0x00000008) {
            if (gOption->cursor == 19) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 10, "fl_off_start");
            }
            gOption->cursor--;
            if (gOption->cursor < 17) {
                gOption->cursor = 19;
            }
            if (gOption->cursor == 19) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 10, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->cursor == 17) {
                gOption->voiceLine = 23;
            } else if (gOption->cursor == 18) {
                gOption->voiceLine = 24;
            } else {
                gOption->voiceLine = 10;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gOption->cursor == 19) {
                Option_PlateGoto(0, 3, "fl_off_start");
            } else {
                Option_PlateGoto(0, 10, "fl_off_start");
            }
            gOption->cursor++;
            if (gOption->cursor > 19) {
                gOption->cursor = 17;
            }
            if (gOption->cursor == 19) {
                Option_PlateGoto(0, 3, "fl_on_start");
            } else {
                Option_PlateGoto(0, 10, "fl_on_start");
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->cursor == 17) {
                gOption->voiceLine = 23;
            } else if (gOption->cursor == 18) {
                gOption->voiceLine = 24;
            } else {
                gOption->voiceLine = 10;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000200) {
            gOption->state = gOption->cursor;
            gOption->value = 0;
            gOption->pad = 0;
            Option_DimPickers();
            if (gOption->state == 18) {
                Option_PlateGoto(0, 10, "fl_ok");
                gOption->ctrlKind = 0;
                gOption->picker = 2;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_in", 1);
                Option_PlateGoto(0, 4, "fl_on_start");
                Option_PlateGoto(0, 5, "fl_ok");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else if (gOption->state == 17) {
                Option_PlateGoto(0, 10, "fl_ok");
                gOption->ctrlKind = 1;
                gOption->picker = 2;
                Flash_GotoLabel(&gOption->flash[0], "fl_ctrl_in", 1);
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->pad = 0;
                Option_PlateGoto(0, 6, "fl_ok");
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            } else {
                Option_PlateGoto(0, 3, "fl_ok");
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            gOption->fromPage = 4;
            Option_PlateGoto(0, 10, "fl_off_start");
            Option_PlateGoto(0, 3, "fl_off_start");
            gOption->state = 0;
            gOption->cursor = 4;
            gOption->voiceLine = gOption->cursor;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            gOption->page = 0;
            Option_PlateGoto(0, 0, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_menu_change", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        break;
    case 17:
        if ((gPad[0].gamePressed & 0x00000001) || (gPad[0].gamePressed & 0x00000002)) {
            Option_PlateGoto(0, 6, "fl_off_start");
            Option_PlateGoto(0, 4, "fl_off_start");
            gOption->pad = gOption->value = gOption->value ^ 1;
            Option_PlateGoto(0, 4, "fl_on_start");
            Option_PlateGoto(0, 6, "fl_ok");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000004) {
            Option_PlateGoto(0, 4, "fl_ok");
            Option_PlateGoto(0, 6, "fl_on_start");
            gOption->pad = gOption->value;
            if (gOption->pad == 0) {
                if (gSaveData->flags & (8 << (0))) {
                    gOption->value = 1;
                } else {
                    gOption->value = 0;
                }
                gOption->valueOld = gOption->value;
            } else {
                if (gSaveData->flags & (8 << (1))) {
                    gOption->value = 1;
                } else {
                    gOption->value = 0;
                }
                gOption->valueOld = gOption->value;
            }
            gOption->state = 21;
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            {

                Option * __ptr32 __uptr o = gOption;

                if (o->value != 0) {
                    o->voiceLine = 31;
                } else {
                    o->voiceLine = 30;
                }
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000400) {
            gOption->state = 4;
            gOption->cursor = 17;
            gOption->voiceLine = 23;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            Option_PlateGoto(0, 10, "fl_on_start");
            Flash_GotoLabel(&gOption->flash[0], "fl_ctrl_out", 1);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        break;
    case 21:
        if (((gPad[0].gamePressed & 0x00000001) || (gPad[0].gamePressed & 0x00000002)) && gOption->keyEdit == 0) {
            Option_PlateGoto(0, 6, "fl_off_start");
            gOption->value ^= 1;
            if (gOption->pad == 0) {
                if (gSaveData->flags & (8 << (0))) {
                    gSaveData->flags &= ~(8 << (0));
                } else {
                    gSaveData->flags |= (8 << (0));
                }
            } else {
                if (gSaveData->flags & (8 << (1))) {
                    gSaveData->flags &= ~(8 << (1));
                } else {
                    gSaveData->flags |= (8 << (1));
                }
            }
            Option_PlateGoto(0, 6, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->value != 0) {
                gOption->voiceLine = 31;
            } else {
                gOption->voiceLine = 30;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000008) {

            if (gSaveData->key[gOption->pad] != gSaveData->keyEdit[gOption->pad]) {
                gOption->dirty = 1;
            }
            if (gOption->value == 0) {
                gSaveData->key[gOption->pad][0] = 2;
                gSaveData->key[gOption->pad][1] = 1;
                gSaveData->key[gOption->pad][2] = 0;
                gSaveData->key[gOption->pad][3] = 3;
                gSaveData->key[gOption->pad][4] = 4;
                gSaveData->key[gOption->pad][5] = 5;
                gSaveData->key[gOption->pad][6] = 6;
                gSaveData->key[gOption->pad][7] = 7;
            } else {
                for (i = 0; i < 8; i++) {
                    gSaveData->key[0][gOption->pad * 8 + i] = gSaveData->keyEdit[0][gOption->pad * 8 + i];
                }
            }
            Option_PlateGoto(0, 6, "fl_ok");
            gOption->value = gOption->pad;
            gOption->state = 17;
            Option_PlateGoto(0, 4, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        } else if ((gSaveData->flags & (8 << (0))) || (gSaveData->flags & (8 << (1)))) {
            if ((gPad[0].gamePressed & 0x00000200) && gOption->value != 0) {
                Option_PlateGoto(0, 6, "fl_ok");
                gOption->state = 22;
                gOption->keyEdit = 1;
                gOption->keyRow = 3;
                gOption->keyCursor = 2;
                Option_SetKeyMark(gOption->keyRow);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            }
        }
        break;
    case 22:
        gOption->keyHeld = 0;
        if ((gPad[0].gamePressed & 0x00000001) && gOption->keyOld < 0) {
            gOption->keyCursor -= 4;
            if (gOption->keyCursor < 0) {
                gOption->keyCursor += 8;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000002) && gOption->keyOld < 0) {
            gOption->keyCursor += 4;
            if (gOption->keyCursor > 7) {
                gOption->keyCursor -= 8;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000008) && gOption->keyOld < 0) {
            if (gOption->keyCursor == 2 || gOption->keyCursor == 6) {
                gOption->keyCursor++;
            } else {
                gOption->keyCursor--;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000004) && gOption->keyOld < 0) {
            if (gOption->keyCursor == 3 || gOption->keyCursor == 7) {
                gOption->keyCursor--;
            } else {
                gOption->keyCursor++;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000400) && gOption->keyOld < 0) {

            if (gOption->key[0] != gSaveData->keyEdit[0] || gOption->key[1] != gSaveData->keyEdit[1]) {
                gOption->dirty = 1;
            }
            gOption->keyEdit = 0;
            gOption->state = 21;
            Option_PlateGoto(0, 6, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        if (gPad[0].gamePressed != 0) {
            switch (gOption->keyCursor) {
            case 0:
                gOption->keyRow = 5;
                break;
            case 1:
                gOption->keyRow = 4;
                break;
            case 2:
                gOption->keyRow = 3;
                break;
            case 3:
                gOption->keyRow = 2;
                break;
            case 4:
                gOption->keyRow = 7;
                break;
            case 5:
                gOption->keyRow = 6;
                break;
            case 6:
                gOption->keyRow = 0;
                break;
            case 7:
                gOption->keyRow = 1;
                break;
            }
            Option_SetKeyMark(gOption->keyRow);
        }
        if (gPad[0].gameHeld & 0x00000200) {
            gOption->keyHeld = 1;
            if (gOption->keyOld < 0) {
                gOption->keyOld = gSaveData->keyEdit[gOption->pad][gOption->keyRow];
            }
        }
        if ((gPad[0].gameHeld & 0x00000200) && (gPad[0].gamePressed & 0x00000001)) {
            if (--gSaveData->keyEdit[gOption->pad][gOption->keyRow] < 0) {
                gSaveData->keyEdit[gOption->pad][gOption->keyRow] = 3;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if ((gPad[0].gameHeld & 0x00000200) && (gPad[0].gamePressed & 0x00000002)) {
            if (++gSaveData->keyEdit[gOption->pad][gOption->keyRow] > 3) {
                gSaveData->keyEdit[gOption->pad][gOption->keyRow] = 0;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        }
        if (gOption->keyHeld == 0) {
            if (gOption->keyOld >= 0) {
                if (gOption->keyOld != gSaveData->keyEdit[gOption->pad][gOption->keyRow]) {
                    for (i = 0; i < 8; i++) {
                        if (i != gOption->keyRow) {
                            if (gSaveData->keyEdit[gOption->pad][gOption->keyRow] ==
                                gSaveData->keyEdit[gOption->pad][i]) {
                                gSaveData->keyEdit[gOption->pad][i] = gOption->keyOld;
                                break;
                            }
                        }
                    }
                }
                gOption->keyOld = -1;
            }
        }
        break;
    case 18:
        if ((gPad[0].gamePressed & 0x00000001) || (gPad[0].gamePressed & 0x00000002)) {
            Option_PlateGoto(0, 5, "fl_off_start");
            Option_PlateGoto(0, 4, "fl_off_start");
            gOption->pad = gOption->value = gOption->value ^ 1;
            Option_PlateGoto(0, 4, "fl_on_start");
            Option_PlateGoto(0, 5, "fl_ok");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000004) {
            Option_PlateGoto(0, 4, "fl_ok");
            Option_PlateGoto(0, 5, "fl_on_start");
            gOption->pad = gOption->value;
            gOption->state = 20;
            if (gOption->pad == 0) {
                if (gSaveData->flags & (2 << (0))) {
                    gOption->value = 1;
                } else {
                    gOption->value = 0;
                }
                gOption->valueOld = gOption->value;
            } else {
                if (gSaveData->flags & (2 << (1))) {
                    gOption->value = 1;
                } else {
                    gOption->value = 0;
                }
                gOption->valueOld = gOption->value;
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            if (gOption->value != 0) {
                gOption->voiceLine = 39;
            } else {
                gOption->voiceLine = 40;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000400) {
            gOption->state = 4;
            gOption->cursor = 18;
            Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
            Option_PlateGoto(0, 10, "fl_on_start");
            gOption->voiceLine = 24;
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        break;
    case 20:
        if ((gPad[0].gamePressed & 0x00000001) || (gPad[0].gamePressed & 0x00000002)) {
            Option_PlateGoto(0, 5, "fl_off_start");
            gOption->value ^= 1;
            if (gOption->pad == 0) {
                if (gSaveData->flags & (2 << (0))) {
                    gSaveData->flags &= ~(2 << (0));
                } else {
                    gSaveData->flags |= (2 << (0));
                }
            } else {
                if (gSaveData->flags & (2 << (1))) {
                    gSaveData->flags &= ~(2 << (1));
                } else {
                    gSaveData->flags |= (2 << (1));
                }
            }
            Option_PlateGoto(0, 5, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
            if (gOption->value != 0) {
                gOption->voiceLine = 39;
            } else {
                gOption->voiceLine = 40;
            }
            Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
        } else if (gPad[0].gamePressed & 0x00000008) {
            if (gOption->valueOld != gOption->value) {
                gOption->dirty = 1;
            }
            Option_PlateGoto(0, 5, "fl_ok");
            gOption->state = 18;
            gOption->value = gOption->pad;
            Option_PlateGoto(0, 4, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
        }
        break;
    case 1:
    case 8:
    case 12:
    case 15:
        if ((gPad[0].gamePressed & 0x00000001) || (gPad[0].gamePressed & 0x00000002)) {
            Option_PlateGoto(0, 4, "fl_off_start");
            gOption->value ^= 1;
            Option_PlateGoto(0, 4, "fl_on_start");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Option_PlateGoto(0, 4, "fl_ok");
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 1);
            if (gOption->state == 12) {
                if (gOption->valueOld != gOption->value) {
                    gOption->dirty = 1;
                }
                gOption->state = 3;
                gSaveData->soundMode = gOption->value;
                SndOpt_Apply();
                Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
                Option_PlateGoto(0, 2, "fl_on_start");
            } else if (gOption->state == 8) {
                if (gOption->valueOld != gOption->value) {
                    gOption->dirty = 1;
                }
                gSaveData->unk1698 = gOption->value;
                gOption->state = 2;
                gOption->cursor = 8;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
                Option_PlateGoto(0, 1, "fl_on_start");
            } else if (gOption->state == 1) {
                if (gOption->value == 0) {
                    McFlow_Start(0);
                    gOption->mcBusy = 1;
                } else {
                    McFlow_Start(1);
                    gOption->mcBusy = 1;
                }
            } else if (gOption->state == 15) {
                gOption->dirty = 1;
                gOption->state = 3;
                Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
                Option_PlateGoto(0, 2, "fl_on_start");
                if (gOption->value != 0) {
                    gSaveData->flags &= ~1;
                } else {
                    gSaveData->flags |= 1;
                }
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe))) *)(((s32 (* __ptr32 __uptr )(u32, s32))Snd_PlaySe)))(1, 2);
            Option_PlateGoto(0, 4, "fl_off_start");
            if (gOption->state == 12) {
                gOption->value = gSaveData->soundMode;
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->state = 3;
                Option_PlateGoto(0, 2, "fl_on_start");
                gOption->voiceLine = 11;
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->voiceLine);
            } else if (gOption->state == 8) {
                gOption->value = gSaveData->unk1698;
                Option_PlateGoto(0, 4, "fl_on_start");
                gOption->state = 2;
                Option_PlateGoto(0, 1, "fl_on_start");
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
            } else if (gOption->state == 1) {
                gOption->state = 0;
                gOption->cursor = 1;
                Option_PlateGoto(0, 0, "fl_on_start");
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, gOption->cursor);
            } else if (gOption->state == 15) {
                gOption->state = 3;
                gOption->cursor = 15;
                Option_PlateGoto(0, 2, "fl_on_start");
                Voice_PlayWithSubtitle(gOption->subtitles, 0x873A, 18);
            }
            Flash_GotoLabel(&gOption->flash[0], "fl_value_out", 1);
        }
        break;
    case 10:
    case 11:
    case 16:
    case 19:
        Option_UpdateReset();
        break;
    case 5:
        if (gOption->dirty != 0) {
            gOption->state = (-2);
            McFlow_Start(4);
            gOption->mcBusy = 1;
        } else {
            ColorFade_StartOut(0, 0, 0, 20);
            gOption->state = 6;
        }
        break;
    case (-2):
        ColorFade_StartOut(0, 0, 0, 20);
        gOption->state = 6;
        break;
    case 6:
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
        }
        if (ColorFade_IsOutDone()) {
            ret = 0;
        }
        break;
    }
    return ret;
}
# 1306 "/src/src/menu/menu_x_c.c"
void Option_Draw(void) {
    MFlashRef ref;
    MFlashRef eye;
    MFlashRef mouth;
    char name[0x40];
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 text = 0;
    s32 num = 0;
    s32 y;
    s32 rows4;
    s32 typeY;
    s32 prevY;
    s32 bgmY;
    s32 baseY;
    s32 ctrlY;
    s32 row;
    s32 col;
    s32 id;
    f32 scale;
    f32 fy;
    f32 rows;
    f32 len;

    flash = gOption->flash;
    Sprite_DrawPicture(gOption->bg, 0, 0, 0x80);
    Flash_Advance(gOption->flash);
    Flash_FindLabel(flash, 0, "mc_dende_eye", &eye);
    Flash_FindLabel(flash, 0, "mc_dende_mouth", &mouth);
    FlashAnim_Blink(flash, &eye, &gOption->blink, 0);
    FlashAnim_Talk(flash, &mouth, &gOption->talk, 0);


    if (gOption->state == 2 || (gOption->state >= 7 && gOption->state <= 11)) {
        IconWin_SetIcon(1);
    } else if (gOption->state == 3 ||
               (gOption->state >= 12 && gOption->state <= 16 && gOption->state != 14)) {
        IconWin_SetIcon(2);
    } else if (gOption->state == 14) {
        IconWin_SetIcon(3);
    } else if (gOption->state == 4 || gOption->state >= 17) {
        IconWin_SetIcon(4);
    } else {
        IconWin_SetIcon(0);
    }

    switch (gOption->page) {
        case 0:
            rows4 = 4;
            for (i = 0; i < rows4; i++) {
                uv.x0 = 0;
                uv.y0 = i * 0x20;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x20;
                sprintf(name, "mc_menu_plate_%d", i + 1);
                Option_SetMenuText(flash, &ref, name, uv);
            }
            if (gOption->fromPage == 1) {
                for (i = 0; i < 3; i++) {



                    baseY = rows4 << 5;
                    uv.x0 = 0;
                    uv.y0 = i * 0x20 + baseY;
                    uv.x1 = 0x200;
                    uv.y1 = i * 0x20 + 0xA0;
                    sprintf(name, "mc_menu_plate_%d", i + 5);
                    Option_SetMenuText(flash, &ref, name, uv);
                }
                sprintf(name, "mc_menu_plate_%d", 8);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else if (gOption->fromPage == 2 || gOption->fromPage == 3) {
                uv.x0 = 0;
                uv.y0 = 0xE0;
                uv.y1 = 0x100;
                uv.x1 = 0x200;
                sprintf(name, "mc_menu_plate_%d", 5);
                Option_SetMenuText(flash, &ref, name, uv);
                for (i = 0; i < 3; i++) {
                    uv.x0 = 0;
                    uv.y0 = i * 0x20;
                    uv.x1 = 0x200;
                    uv.y1 = i * 0x20 + 0x20;
                    sprintf(name, "mc_menu_plate_%d", i + 6);
                    Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetTex(flash, &ref, 1);
                    Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetTex(flash, &ref, 1);
                }
                if (gOption->fromPage == 2) {
                    sprintf(name, "mc_menu_plate_%d", 8);
                    Flash_FindLabel(flash, 0, name, &ref);
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                }
            } else {
                for (i = 0; i < 2; i++) {
                    uv.x0 = 0;
                    uv.y0 = i * 0x20 + 0x60;
                    uv.x1 = 0x200;
                    uv.y1 = i * 0x20 + 0x80;
                    sprintf(name, "mc_menu_plate_%d", i + 5);
                    Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetTex(flash, &ref, 1);
                    Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetTex(flash, &ref, 1);
                }
                sprintf(name, "mc_menu_plate_%d", 7);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
                sprintf(name, "mc_menu_plate_%d", 8);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            uv.y0 = 0;
            uv.y1 = 0x20;
            uv.x0 = 0;
            uv.x1 = 0x100;
            sprintf(name, "mc_bottom_plate_%d", 1);
            Flash_FindLabel(flash, name, "mc_bottom_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_bottom_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            uv.x0 = 0;
            uv.y0 = 0x20;
            uv.y1 = 0x40;
            uv.x1 = 0x100;
            sprintf(name, "mc_bottom_plate_%d", 2);
            Option_SetBottomText(flash, &ref, name, uv);
            break;
        case 1:
            for (i = 0; i < 3; i++) {
                uv.x0 = 0;
                uv.y0 = i * 0x20 + 0x80;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0xA0;
                sprintf(name, "mc_menu_plate_%d", i + 1);
                Option_SetMenuText(flash, &ref, name, uv);
            }
            sprintf(name, "mc_menu_plate_%d", 4);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            for (i = 0; i < 4; i++) {
                uv.x0 = 0;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x20;
                uv.y0 = i * 0x20;
                sprintf(name, "mc_menu_plate_%d", i + 5);
                Option_SetMenuText(flash, &ref, name, uv);
            }
            Flash_FindLabel(flash, 0, "mc_layout_bg", &ref);
            Flash_ClipSetTex(flash, &ref, gSaveData->unk1694 * 2);
            Flash_FindLabel(flash, 0, "mc_layout_window", &ref);
            Flash_ClipSetTex(flash, &ref, 0);
            uv.x0 = 0;
            uv.y0 = 0x20;
            uv.x1 = 0x100;
            uv.y1 = 0x40;
            sprintf(name, "mc_bottom_plate_%d", 1);
            Option_SetBottomText(flash, &ref, name, uv);
            uv.y0 = 0;
            uv.x0 = 0;
            uv.x1 = 0x100;
            uv.y1 = 0x20;
            sprintf(name, "mc_bottom_plate_%d", 2);
            Option_SetBottomText(flash, &ref, name, uv);
            uv.y0 = 0;
            uv.y1 = 0x100;
            uv.x0 = 0;
            uv.x1 = 0x100;
            sprintf(name, "mc_type_image_%d", 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            typeY = gOption->type * 0x28;
            uv.y0 = typeY;
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y1 = typeY + 0x28;
            sprintf(name, "mc_type_text_%d", 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            prevY = gOption->typePrev * 0x28;
            uv.y0 = prevY;
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y1 = prevY + 0x28;
            sprintf(name, "mc_type_text_%d", 2);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            uv.y0 = 0;
            uv.y1 = 0x100;
            uv.x1 = 0x100;
            uv.x0 = 0;
            sprintf(name, "mc_type_image_%d", 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, gOption->type);
            sprintf(name, "mc_type_image_%d", 2);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, gOption->typePrev);
            break;
        case 2:
            uv.x0 = 0;
            uv.y0 = 0xE0;
            uv.y1 = 0x100;
            uv.x1 = 0x200;
            sprintf(name, "mc_menu_plate_%d", 1);
            Option_SetMenuText(flash, &ref, name, uv);
            for (i = 0; i < 3; i++) {
                uv.x0 = 0;
                uv.y0 = i * 0x20;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x20;
                sprintf(name, "mc_menu_plate_%d", i + 2);
                Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetTex(flash, &ref, 1);
                Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetTex(flash, &ref, 1);
            }
            for (i = 0; i < 4; i++) {
                uv.x0 = 0;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x20;
                uv.y0 = i * 0x20;
                sprintf(name, "mc_menu_plate_%d", i + 5);
                Option_SetMenuText(flash, &ref, name, uv);
                Flash_ClipSetTex(flash, &ref, 0);
            }
            uv.y0 = 0x20;
            uv.x0 = 0;
            uv.x1 = 0x100;
            uv.y1 = 0x40;
            sprintf(name, "mc_bottom_plate_%d", 1);
            Option_SetBottomText(flash, &ref, name, uv);
            uv.y0 = 0;
            uv.x0 = 0;
            uv.y1 = 0x20;
            uv.x1 = 0x100;
            sprintf(name, "mc_bottom_plate_%d", 2);
            Option_SetBottomText(flash, &ref, name, uv);
            break;
        case 3:
            for (i = 0; i < 2; i++) {
                uv.x0 = 0;
                uv.y0 = i * 0x20 + 0x60;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x80;
                sprintf(name, "mc_menu_plate_%d", i + 1);
                Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetTex(flash, &ref, 1);
                Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetTex(flash, &ref, 1);
            }
            for (i = 0; i < 4; i++) {
                uv.x0 = 0;
                uv.x1 = 0x200;
                uv.y1 = i * 0x20 + 0x20;
                uv.y0 = i * 0x20;
                sprintf(name, "mc_menu_plate_%d", i + 5);
                Option_SetMenuText(flash, &ref, name, uv);
            }
            sprintf(name, "mc_menu_plate_%d", 3);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            sprintf(name, "mc_menu_plate_%d", 4);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            uv.y0 = 0x20;
            uv.x0 = 0;
            uv.x1 = 0x100;
            uv.y1 = 0x40;
            sprintf(name, "mc_bottom_plate_%d", 1);
            Flash_FindLabel(flash, name, "mc_bottom_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_bottom_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            uv.y0 = 0;
            uv.y1 = 0x20;
            uv.x0 = 0;
            uv.x1 = 0x100;
            sprintf(name, "mc_bottom_plate_%d", 2);
            Flash_FindLabel(flash, name, "mc_bottom_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_bottom_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);


            uv.y0 = 0;
            uv.y1 = 0xA0;
            uv.x0 = 0x30;
            uv.x1 = 0x60;
            Flash_FindLabel(flash, 0, "mc_button_mark_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            for (i = 0; i < 8; i++) {
                uv.y0 = 0;
                uv.x0 = 0;
                switch (gSaveData->keyEdit[gOption->pad][i]) {
                    case 2:
                        uv.y0 = 0x50;
                        uv.x0 = 0x80;
                        break;
                    case 1:
                        uv.y0 = 0x78;
                        uv.x0 = 0x80;
                        break;
                    case 0:
                        uv.y0 = 0x28;
                        uv.x0 = 0x80;
                        break;
                    case 3:
                        uv.y0 = 0;
                        uv.x0 = 0x80;
                        break;
                    case 4:
                        break;
                    case 5:
                        uv.y0 = 0x28;
                        break;
                    case 6:
                        uv.x0 = 0;
                        uv.y0 = 0x50;
                        break;
                    case 7:
                        uv.x0 = 0;
                        uv.y0 = 0x78;
                        break;
                }
                switch (i) {
                    case 0:
                        text = 6;
                        break;
                    case 1:
                        text = 7;
                        break;
                    case 2:
                        text = 5;
                        break;
                    case 3:
                        text = 4;
                        break;
                    case 4:
                        text = 1;
                        break;
                    case 5:
                        text = 0;
                        break;
                    case 6:
                        text = 3;
                        break;
                    case 7:
                        text = 2;
                        break;
                }
                uv.y1 = uv.y0 + 0x28;
                uv.x1 = uv.x0 + 0x80;
                sprintf(name, "mc_button_text_%d", text);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }


            if (gOption->state == 17 || gOption->state == 21 || gOption->state == 4) {
                do {
                    if (gOption->state == 17 || gOption->state == 4) {
                        if (gOption->value == 0) {
                            if (gSaveData->flags & 8) {
                                break;
                            }
                        } else if (gSaveData->flags & 0x10) {
                            break;
                        }
                    }
                    if (gOption->state == 21) {
                        if (gOption->value != 0) {
                            break;
                        }
                    }
                    for (i = 0; i < 8; i++) { uv.y0 = 0; uv.x0 = 0; switch (gOption->key[gOption->pad][i]) { case 2: uv.y0 = 0x50; uv.x0 = 0x80; break; case 1: uv.y0 = 0x78; uv.x0 = 0x80; break; case 0: uv.y0 = 0x28; uv.x0 = 0x80; break; case 3: uv.y0 = 0; uv.x0 = 0x80; break; case 4: break; case 5: uv.y0 = 0x28; break; case 6: uv.x0 = 0; uv.y0 = 0x50; break; case 7: uv.x0 = 0; uv.y0 = 0x78; break; } switch (i) { case 5: text = 0; break; case 4: text = 1; break; case 7: text = 2; break; case 6: text = 3; break; case 3: text = 4; break; case 2: text = 5; break; case 0: text = 6; break; case 1: text = 7; break; } uv.y1 = uv.y0 + 0x28; uv.x1 = uv.x0 + 0x80; sprintf(name, "mc_button_text_%d", text); Flash_FindLabel(flash, 0, name, &ref); Flash_ClipSetUv(flash, &ref, &uv); };
                } while (0);
            }


            if (gOption->keyEdit) {
                switch (gOption->keyRow) {
                    case 0:
                        uv.y0 = 0x50;
                        uv.x0 = 0x30;
                        break;
                    case 1:
                        uv.y0 = 0x78;
                        uv.x0 = 0x30;
                        break;
                    case 2:
                        uv.x0 = 0;
                        uv.y0 = 0x78;
                        break;
                    case 3:
                        uv.x0 = 0;
                        uv.y0 = 0x50;
                        break;
                    case 4:
                        uv.x0 = 0;
                        uv.y0 = 0x28;
                        break;
                    case 5:
                        uv.y0 = 0;
                        uv.x0 = 0;
                        break;
                    case 6:
                        uv.y0 = 0x28;
                        uv.x0 = 0x30;
                        break;
                    case 7:
                        uv.y0 = 0;
                        uv.x0 = 0x30;
                        break;
                }
                uv.y1 = uv.y0 + 0x28;
                uv.x1 = uv.x0 + 0x30;
                Flash_FindLabel(flash, 0, "mc_button_mark_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetOffset(flash, &ref, gOption->markX, gOption->markY);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_FindLabel(flash, 0, "mc_button_mark_on", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            break;
    }


    if (gOption->picker == 4 || gOption->picker == 2) {
        baseY = 0;
    } else if (gOption->picker == 0) {
        baseY = 0x40;
    } else if (gOption->picker == 3) {
        baseY = 0x80;
    } else {
        baseY = 0xC0;
    }
    for (i = 0; i < 2; i++) {
        uv.x0 = 0;
        uv.y1 = baseY + i * 0x20 + 0x20;
        uv.x1 = 0x100;
        uv.y0 = baseY + i * 0x20;
        sprintf(name, "mc_select_plate_%d", i + 1);
        if (gOption->picker < 7) {
            Flash_FindLabel(flash, name, "mc_select_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if (gOption->picker == 2) {
                Flash_ClipSetTex(flash, &ref, 1);
            }
            Flash_FindLabel(flash, name, "mc_select_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if (gOption->picker == 2) {
                Flash_ClipSetTex(flash, &ref, 1);
            }
        } else {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    ctrlY = 0;
    if (gOption->ctrlKind) {
        ctrlY = 0x40;
    }
    for (i = 0; i < 2; i++) {
        uv.y0 = ctrlY + i * 0x20;
        uv.y1 = ctrlY + i * 0x20 + 0x20;
        uv.x1 = 0x100;
        uv.x0 = 0;
        sprintf(name, "mc_select_plate_%d", i + 3);
        if (gOption->picker != 3 && gOption->picker != 4 && gOption->picker != 0 && gOption->picker != 6 &&
            gOption->picker < 7) {
            Flash_FindLabel(flash, name, "mc_select_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, gOption->ctrlKind != 0);
            Flash_FindLabel(flash, name, "mc_select_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, gOption->ctrlKind != 0);
        } else {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }


    for (i = 0; i < 3; i++) {
        for (col = 0; col < 4; col++) {
            uv.y0 = i * 0x20;
            uv.x0 = col * 0x20;
            uv.x1 = col * 0x20 + 0x20;
            uv.y1 = i * 0x20 + 0x20;
            sprintf(name, "mc_vol_plate_bgm_%d", num);
            if (gOption->picker < 7) {
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_FindLabel(flash, name, "mc_vol_num_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, name, "mc_vol_num_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
            sprintf(name, "mc_vol_plate_se_%d", num);
            if (gOption->picker < 7) {
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_FindLabel(flash, name, "mc_vol_num_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, name, "mc_vol_num_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
            num++;
            if (num >= 10) {
                break;
            }
        }
    }
    if (gOption->picker < 7) {
        Flash_FindLabel(flash, 0, "mc_vol_now_bgm", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, 0, "mc_vol_now_se", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, 0, "mc_vol_window", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }


    if (gOption->state == 14) {
        for (i = 0; i < 6; i++) {
            sprintf(name, "mc_bgm_plate_%d", i + 1);
            if (i == 0 || i == 5) {
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetCallbackA(flash, &ref, Option_SetBgmScissor, 0);
                Flash_ClipSetCallbackB(flash, &ref, Option_ResetScissor, 0);
            }
            bgmY = gOption->bgmIds[gOption->bgmTop + i] % 8 * 0x20;
            uv.y0 = bgmY;
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y1 = bgmY + 0x20;
            uv.unk10 = gOption->bgmIds[gOption->bgmTop + i] / 8;
            sprintf(name, "mc_bgm_plate_%d", i + 1);
            Flash_FindLabel(flash, name, "mc_bgm_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, uv.unk10);
            Flash_FindLabel(flash, name, "mc_bgm_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, uv.unk10);
        }
        Flash_FindLabel(flash, 0, "mc_bgm_plate_7", &ref);
        Flash_ClipSetCallbackA(flash, &ref, Option_SetBgmScissor, 0);
        Flash_ClipSetCallbackB(flash, &ref, Option_ResetScissor, 0);
        rows = 0xc00000p-21f;
        bgmY = gOption->bgmIds[gOption->bgmExtra] % 8 * 0x20;
        uv.y1 = bgmY + 0x20;
        uv.x1 = 0x200;
        uv.y0 = bgmY;
        uv.x0 = 0;
        uv.unk10 = gOption->bgmIds[gOption->bgmExtra] / 8;
        Flash_FindLabel(flash, "mc_bgm_plate_7", "mc_bgm_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetTex(flash, &ref, uv.unk10);
        Flash_FindLabel(flash, "mc_bgm_plate_7", "mc_bgm_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetTex(flash, &ref, uv.unk10);
        len = 0xe99999p-21f;
        y = 0xff7fffp-16f / gOption->bgmCount * gOption->bgmTop;
        scale = rows / gOption->bgmCount * len;
        Flash_FindLabel(flash, 0, "mc_bgm_scroll_bar", &ref);
        Flash_ClipSetScale(flash, &ref, 0x800000p-23f, scale);
        Flash_ClipSetOffset(flash, &ref, 0, y);
    }


    uv.y0 = 0;
    uv.x0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x80;
    Flash_FindLabel(flash, 0, "mc_vol_now_bgm", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_ClipSetOffset(flash, &ref, gOption->bgmVolume * 0x23, 0);
    Flash_FindLabel(flash, 0, "mc_vol_now_se", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_ClipSetOffset(flash, &ref, gOption->seVolume * 0x23, 0);
    Flash_FindLabel(flash, "mc_yajirusi_up", "mc_yajirusi_icon_up", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, gOption->bgmTop != 0);
    Flash_FindLabel(flash, "mc_yajirusi_down", "mc_yajirusi_icon_down", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, gOption->bgmBottom < gOption->bgmCount);
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    uv.x0 = 0;
    uv.x1 = 0x20;
    Flash_FindLabel(flash, "mc_yajirusi_up", "mc_yajirusi_icon_up", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, "mc_yajirusi_down", "mc_yajirusi_icon_down", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.y0 = 0;
    uv.y1 = 0x20;
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, "mc_yajirusi_right", "mc_yajirusi_icon_right", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gOption->state == 13 && gOption->value == 1) {
        Flash_ClipSetOffset(flash, &ref, 0, 0x70);
        Flash_FindLabel(flash, 0, "mc_yajirusi_left", &ref);
        Flash_ClipSetOffset(flash, &ref, 0, 0x70);
    } else if (gOption->state == 22 && gOption->keyHeld) {
        Flash_FindLabel(flash, 0, "mc_yajirusi_right", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetOffset(flash, &ref, gOption->markX, gOption->markY);
        Flash_FindLabel(flash, 0, "mc_yajirusi_left", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_ClipSetOffset(flash, &ref, gOption->markX, gOption->markY);
    } else {
        Flash_ClipSetOffset(flash, &ref, 0, 0);
        Flash_FindLabel(flash, 0, "mc_yajirusi_left", &ref);
        Flash_ClipSetOffset(flash, &ref, 0, 0);
    }
    if (gOption->state != 13 && gOption->state != 7 && !gOption->keyHeld) {
        Flash_FindLabel(flash, 0, "mc_yajirusi_left", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, 0, "mc_yajirusi_right", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    for (i = 0; i < 1; i++) {
        Flash_Draw(&gOption->flash[i]);
    }
    IconWin_Draw();
    MsgWin_Draw(0, 0, gOption->voiceLine);
    ColorFade_Draw();
    if (gOption->mcBusy) {
        gOption->mcBusy = McFlow_Update();
        if (!gOption->mcBusy) {
            Option_PlateGoto(0, 4, "fl_on_start");
        }
    } else {
        Dialog_Draw(1);
    }
}


void Option_PlateGoto(s32 unused, s32 clip, char *label) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = gOption->flash;

    switch (clip) {
        case 0:
            sprintf(name, "mc_menu_plate_%d", gOption->cursor);
            break;
        case 1:
            sprintf(name, "mc_menu_plate_%d", gOption->cursor - 6);
            break;
        case 2:
            sprintf(name, "mc_menu_plate_%d", gOption->cursor - 11);
            break;
        case 3:
            sprintf(name, "mc_bottom_plate_%d", 1);
            break;
        case 4:
            sprintf(name, "mc_select_plate_%d", gOption->value + 1);
            break;
        case 5:
            sprintf(name, "mc_select_plate_%d",
                    gOption->pad == 0 ? ((gSaveData->flags & 2) ? 3 : 4) : ((gSaveData->flags & 4) ? 3 : 4));
            break;
        case 6:
            sprintf(name, "mc_select_plate_%d",
                    gOption->pad == 0 ? ((gSaveData->flags & 8) ? 4 : 3) : ((gSaveData->flags & 0x10) ? 4 : 3));
            break;
        case 7:
            sprintf(name, "mc_bgm_plate_%d", gOption->bgmCursor - gOption->bgmTop + 1);
            break;
        case 8:
            sprintf(name, "mc_vol_plate_bgm_%d", gSaveData->bgmVolume);
            break;
        case 9:
            sprintf(name, "mc_vol_plate_se_%d", gSaveData->seVolume);
            break;
        case 10:
            sprintf(name, "mc_menu_plate_%d", gOption->cursor - 16);
            break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


s32 Option_SetKeyMark(s32 row) {
    s32 ret = 0;

    switch (row) {
        case 0:
            ret = 0;
            gOption->markX = 0xB4;
            gOption->markY = 0x50;
            gOption->arrowX = 0xB4;
            gOption->arrowY = 0x50;
            break;
        case 1:
            ret = 1;
            gOption->markX = 0xB4;
            gOption->markY = 0x78;
            gOption->arrowX = 0xB4;
            gOption->arrowY = 0x78;
            break;
        case 2:
            ret = 2;
            gOption->markX = 0;
            gOption->markY = 0x78;
            gOption->arrowX = 0;
            gOption->arrowY = 0x78;
            break;
        case 3:
            ret = 3;
            gOption->markX = 0;
            gOption->markY = 0x50;
            gOption->arrowX = 0;
            gOption->arrowY = 0x50;
            break;
        case 4:
            ret = 4;
            gOption->markX = 0;
            gOption->markY = 0x28;
            gOption->arrowX = -0xB4;
            gOption->arrowY = 0;
            break;
        case 5:
            ret = 5;
            gOption->markX = 0;
            gOption->markY = 0;
            gOption->arrowX = -0xB4;
            gOption->arrowY = -0x28;
            break;
        case 6:
            ret = 6;
            gOption->markX = 0xB4;
            gOption->markY = 0x28;
            gOption->arrowX = 0;
            gOption->arrowY = 0;
            break;
        case 7:
            ret = 7;
            gOption->markX = 0xB4;
            gOption->markY = 0;
            gOption->arrowX = 0;
            gOption->arrowY = -0x28;
            break;
    }
    return ret;
}


void Option_UpdateReset(void) {
    s32 answer;
    s32 i;

    switch (gOption->resetStep) {
        case 0:
            Dialog_Init(((u8 * __ptr32 __uptr )(gOption->res) + ((((u32 * __ptr32 __uptr )(gOption->res))[35] >> 2) << 2)), 0, 0);
            Dialog_SetCursor(1);
            Dialog_SetMsgTable(gOption->dialogMsg);
            Dialog_SetMsg(0);
            Dialog_SetChoices(1);
            Dialog_Start(0);
            gOption->resetStep = 1;
            break;
        case 1:
            answer = Dialog_Input(1);
            if (answer < 0) {
                gOption->resetStep = 3;
            } else if (answer > 0) {
                gOption->resetStep = 2;
            }
            break;
        case 2:
            if (gOption->state == 10) {
                if (gSaveData->screenX != 0 || gSaveData->screenY != 0 || gSaveData->unk1694 != 0 ||
                    gSaveData->unk1698 != 0) {
                    gOption->dirty = 1;
                }
                gSaveData->screenX = gSaveData->screenY = 0;
                gSaveData->unk1694 = 0;
                gSaveData->unk1698 = 0;
            } else if (gOption->state == 11) {
                if (gSaveData->screenX != 0 || gSaveData->screenY != 0) {
                    gOption->dirty = 1;
                }
                gSaveData->screenX = gSaveData->screenY = 0;
            } else if (gOption->state == 16) {
                if (gSaveData->soundMode != 0 || gSaveData->bgmVolume != 9 || gSaveData->seVolume != 9 ||
                    !(gSaveData->flags & 1)) {
                    gOption->dirty = 1;
                }
                gSaveData->soundMode = 0;
                gSaveData->bgmVolume = 9;
                gSaveData->seVolume = 9;
                gSaveData->flags |= 1;
                SndOpt_Apply();
            } else if (gOption->state == 19) {
                if (gSaveData->flags & 8) {
                    gSaveData->flags &= ~8;
                }
                if (gSaveData->flags & 0x10) {
                    gSaveData->flags &= ~0x10;
                }
                if (!(gSaveData->flags & 2)) {
                    gSaveData->flags |= 2;
                }
                if (!(gSaveData->flags & 4)) {
                    gSaveData->flags |= 4;
                }
                for (i = 0; i < 2; i++) {
                    gSaveData->keyEdit[i][0] = 2;
                    gSaveData->keyEdit[i][1] = 1;
                    gSaveData->keyEdit[i][2] = 0;
                    gSaveData->keyEdit[i][3] = 3;
                    gSaveData->keyEdit[i][4] = 4;
                    gSaveData->keyEdit[i][5] = 5;
                    gSaveData->keyEdit[i][6] = 6;
                    gSaveData->keyEdit[i][7] = 7;
                }
            }
            gOption->resetStep = 3;
            break;
        case 3:
            Dialog_SetChoices(0);
            Dialog_Start(1);
            gOption->resetStep = 4;
            break;
        case 4:
            if (Dialog_IsClosed()) {
                if (gOption->state == 10) {
                    gOption->state = 2;
                } else if (gOption->state == 11) {
                    gOption->state = 9;
                } else if (gOption->state == 16) {
                    gOption->state = 3;
                } else {
                    gOption->state = 4;
                }
                if (gOption->state != 9) {
                    Option_PlateGoto(0, 3, "fl_on_start");
                }
                gOption->resetStep = 0;
            }
            break;
    }
}


void Option_SetBottomText(MFlash *flash, MFlashRef *ref, char *name, MFlashUv uv) {
    Flash_FindLabel(flash, name, "mc_bottom_text_off", ref);
    Flash_ClipSetUv(flash, ref, &uv);
    Flash_ClipSetTex(flash, ref, 0);
    Flash_FindLabel(flash, name, "mc_bottom_text_on", ref);
    Flash_ClipSetUv(flash, ref, &uv);
    Flash_ClipSetTex(flash, ref, 0);
}


void Option_SetMenuText(MFlash *flash, MFlashRef *ref, char *name, MFlashUv uv) {
    Flash_FindLabel(flash, name, "mc_menu_text_off", ref);
    Flash_ClipSetUv(flash, ref, &uv);
    Flash_ClipSetTex(flash, ref, 0);
    Flash_FindLabel(flash, name, "mc_menu_text_on", ref);
    Flash_ClipSetUv(flash, ref, &uv);
    Flash_ClipSetTex(flash, ref, 0);
}


void Option_DimPickers(void) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = gOption->flash;

    sprintf(name, "mc_select_plate_%d", 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    sprintf(name, "mc_select_plate_%d", 2);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    sprintf(name, "mc_select_plate_%d", 3);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    sprintf(name, "mc_select_plate_%d", 4);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
}


void Option_SetBgmScissor(void) {
    Sprite_SetScissor(0, 0x200, 0x45, 0x174);
}


void Option_ResetScissor(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void Option_OnSaved(void) {
    gOption->unk194 = 0;
    gOption->dirty = 0;
}


void Option_Term(void) {
    s32 i;

    Dialog_Term();
    MsgWin_Term();
    IconWin_Term();
    McFlow_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gOption->flash[i]);
    }
    if (gOption->res != 0) {
        Heap_Free(gOption->res);
        gOption->res = 0;
    }
    if (gOption != 0) {
        Heap_Free(gOption);
        gOption = 0;
    }
}
