# 1 "/src/src/menu/menu_c_c.c"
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
# 1 "/src/src/menu/menu_c_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_c_c.c" 2
# 1 "include/menu/menu_c.h" 1



# 1 "include/types.h" 1
# 5 "include/menu/menu_c.h" 2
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
# 6 "include/menu/menu_c.h" 2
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
# 7 "include/menu/menu_c.h" 2
# 25 "include/menu/menu_c.h"
typedef struct HistReward {
               s32 points[3];
               s32 item[3];
               s32 chara[3];
               s32 stage[3];
               s32 episode[3];
} HistReward;

typedef struct HistProgress {
               s32 unk0;
               s32 baseFile;
               void * __ptr32 __uptr unk8[3];
               s32 flags;
               s32 mode;
               s32 prevMode;
               s32 unk20[5];
               s32 subMenu;
               s32 subMenuItem;
               s32 level;
               HistReward reward;
} HistProgress;
# 55 "include/menu/menu_c.h"
typedef struct MSaveBody {
                 s32 unlockFlags;
                 s32 level;
                 SaveSlot slot[9];
                 u8 unkA0[0xC10 - 0xA0];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 u8 unkC34[0x2EC8 - 0xC34];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
} MSaveBody;

typedef struct MSave {
               s32 sum[2];
               MSaveBody body;
} MSave;
# 89 "include/menu/menu_c.h"
typedef struct MBattleResult {
               u8 unk0[0x44];
               s32 unk44;
} MBattleResult;

typedef struct HistResultReward {
               s32 kind;
               s32 id;
} HistResultReward;




typedef struct HistResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr file;
                u32 * __ptr32 __uptr fileRes;
                void * __ptr32 __uptr bgFile;
                void * __ptr32 __uptr bgRes;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[14];
                s32 flags;
                s32 unk84;
                s32 timer;
                s32 unk8C;
                s32 state;
                s32 points;
                s32 pointsTotal;
                s32 seState;
                f32 scroll[4];
                HistResultReward reward[17];
                s32 rewardCount;
                s32 rewardIdx;
} HistResult;
# 140 "include/menu/menu_c.h"
typedef struct HistSel {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText[9];
                void * __ptr32 __uptr subtitles[9];
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[83];
                s32 flags;
                s32 cursor[3];
                s32 timer;
                s32 voiceLine;
                s32 guide;
                s32 idle;
                s32 focus;
                s32 script;
                s32 items[9];
                s32 itemCount;
                s32 top;
                s32 extra;
                s32 prev;
                s32 percent;
                s32 guest;
                s32 talker;
                s32 blink[2];
                s32 talk[2];
                f32 scroll[3];
                s32 seTimer;
} HistSel;
# 178 "include/menu/menu_c.h"
extern HistSel * __ptr32 __uptr gHistSel;

typedef struct HistSave {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 flags;
               s32 timer;
               s32 mcState;
} HistSave;

extern HistResult * __ptr32 __uptr gHistResult;
extern HistSave * __ptr32 __uptr gHistSave;

extern MBattleResult *BattleResult_GetPtr(void);
extern void Save_AddItem(s32 idx);
extern void Save_AddMoney(s32 amount);
extern void GetWin_Init(void *pack, s32 lang);
extern void GetWin_Term(void);
extern void GetWin_Draw(void);
extern void GetWin_Open(void);
extern void GetWin_Close(void);
extern void GetWin_Next(void);
extern s32 GetWin_IsAnimating(void);
extern void GetWin_Setup(s32 kind, s32 value);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void StreamSe_PlayPausedDefault(s32 se, s32 id);
extern void StreamSe_Resume(s32 se);
extern s32 StreamSe_GetStat(s32 se);
extern void StreamSe_FadeOutStep(s32 se);

extern void Flash_StepFrames(MFlash *flash, s32 step);
extern void MsgWin_SetText(void *text);


extern void HistSel_PlayVoice(void);
extern void HistSel_Idle(void);
extern void HistSel_SayItem(void);
extern void HistSel_RollEvent(void);
extern void HistSel_Init(s32 section);

void HistGuide_Update(HistSel *menu, s32 *result);
s32 HistSel_Run(s32 section);
s32 HistResult_Run(s32 section);
s32 HistSave_Run(s32 section);
# 3 "/src/src/menu/menu_c_c.c" 2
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
# 4 "/src/src/menu/menu_c_c.c" 2


HistResult * __ptr32 __uptr gHistResult = 0;



extern int Port_StoryActive(void), Port_StoryLastOutcome(int *, int *);
extern int Port_StoryBalanceBefore(void), Port_StoryBalanceAfter(void);
extern int Port_StoryGrantedBall(void), Port_StoryUnlockedChapter(void);
static s32 sPortHistoryOutcome, sPortHistoryZeni;
# 30 "/src/src/menu/menu_c_c.c"
void HistResult_SplitEpisode(s32 id, s32 *menu, s32 *item) {
    s32 count[8] = { 3, 4, 7, 5, 16, 5, 4, 4 };
    s32 i;

    switch (id) {
    case 20:
        id = 23;
        break;
    case 21:
        id = 20;
        break;
    case 22:
        id = 21;
        break;
    case 23:
        id = 22;
        break;
    }
    *menu = 0;
    *item = 0;
    for (i = 0; i < 8; i++) {
        if (id < count[i]) {
            break;
        }
        (*menu)++;
        id -= count[i];
    }
    *item = id;
}
# 68 "/src/src/menu/menu_c_c.c"
void HistResult_BuildRewards(void) {
    s32 unlock[3];
    s32 menu;
    s32 item;
    HistProgress * __ptr32 __uptr prog = ((HistProgress * __ptr32 __uptr )gProgress);
    HistReward * __ptr32 __uptr rw = &prog->reward;
    s32 i;
    s32 j;
    s32 id;

    memset(gHistResult->reward, 0, 0x88);
    gHistResult->rewardCount = 0;

    if (sPortHistoryOutcome) {
        gHistResult->pointsTotal = sPortHistoryZeni;
        id = Port_StoryGrantedBall();
        if (id >= 0) {
            gHistResult->reward[gHistResult->rewardCount].kind = (9); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
        }
        id = Port_StoryUnlockedChapter();
        if (id >= 0) { gHistResult->reward[gHistResult->rewardCount].kind = (8); gHistResult->reward[gHistResult->rewardCount].id = (0x100 + id); gHistResult->rewardCount++; }
        return;
    }





    unlock[0] = unlock[1] = unlock[2] = -1;

    for (i = 0; i < 3; i++) {
        unlock[i] = -1;
        id = prog->reward.episode[i];
        if (id >= 0) {
            HistResult_SplitEpisode(id, &menu, &item);
            if (!((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu].flags & 1)) {
                for (j = 0; j < 3; j++) {
                    if (unlock[j] == menu) {
                        break;
                    }
                }
                if (j == 3) {
                    unlock[i] = menu;
                }
            }
        }
    }
    if ((&((MSave * __ptr32 __uptr )gSaveData)->body)->item[0x88] & 1) {
        gHistResult->pointsTotal = rw->points[((HistProgress * __ptr32 __uptr )gProgress)->level] * 2;
    } else {
        gHistResult->pointsTotal = rw->points[((HistProgress * __ptr32 __uptr )gProgress)->level];
    }
    for (i = 0; i < 3; i++) {
        id = rw->item[i];
        if (id >= 0 && !((&((MSave * __ptr32 __uptr )gSaveData)->body)->item[id] & 1)) {
            gHistResult->reward[gHistResult->rewardCount].kind = (2); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
            Save_AddItem(id);
        }
    }
    for (i = 0; i < 3; i++) {
        id = rw->chara[i];
        if (id >= 0 && !(s32)(((&((MSave * __ptr32 __uptr )gSaveData)->body)->charaBits[id >> 6] >> (id - ((id >> 6) << 6))) & 1)) {
            gHistResult->reward[gHistResult->rewardCount].kind = (0); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->charaBits[id >> 6] |= 1LL << (id - ((id >> 6) << 6));
        }
    }
    for (i = 0; i < 3; i++) {
        id = rw->stage[i];
        if (id >= 0 && !(s32)(((&((MSave * __ptr32 __uptr )gSaveData)->body)->stageBits >> id) & 1)) {
            gHistResult->reward[gHistResult->rewardCount].kind = (1); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->stageBits |= 1LL << id;
        }
    }
    for (i = 0; i < 3; i++) {
        id = unlock[i];
        if (id >= 0 && !((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[id].flags & 1)) {
            gHistResult->reward[gHistResult->rewardCount].kind = (7); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[id].flags |= 1;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[id].flags |= 2;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags |= 0x200;
        }
    }
    for (i = 0; i < 3; i++) {
        id = rw->episode[i];
        if (id >= 0) {
            HistResult_SplitEpisode(id, &menu, &item);
            if (!((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu].val[0] & (s32)(1U << item))) {
                gHistResult->reward[gHistResult->rewardCount].kind = (8); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
                (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu].val[0] |= (s32)(1U << item);
                (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu].val[2] |= (s32)(1U << item);
                (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu].flags |= 0x40;
            }
        }
    }
    id = BattleResult_GetPtr()->unk44 - 1;
    if (id >= 0) {
        gHistResult->reward[gHistResult->rewardCount].kind = (9); gHistResult->reward[gHistResult->rewardCount].id = (id); gHistResult->rewardCount++;
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags |= (s32)(1U << id);
    }
}


s32 HistResult_IsMenuCleared(void) {
    s32 count[8] = { 3, 4, 7, 5, 16, 5, 4, 4 };
    s32 result = 1;
    s32 i;

    for (i = 0; i < count[gProgress->subMenu]; i++) {
        if (!((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gProgress->subMenu].val[1] & (s32)(1U << i))) {
            result = 0;
            break;
        }
    }
    return result;
}






void HistResult_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 flags;
    s32 bg;

    flags = BattleResult_GetFlags();

    sPortHistoryOutcome = Port_StoryActive() ? Port_StoryLastOutcome(0, &sPortHistoryZeni) : 0;
    if (sPortHistoryOutcome) flags = sPortHistoryOutcome == 1 || sPortHistoryOutcome == 2 ? 1 : 0;

    gHistResult = Heap_Alloc(0x140, 0x20, 0, 2);
    memset(gHistResult, 0, 0x140);
    gHistResult->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc2) + ((((u32 * __ptr32 __uptr )(gMenuArc2))[section] >> 2) << 2));
    gHistResult->res = Sprite_Unpack(gHistResult->pack, 0, 0);
    gHistResult->file = File_LoadSync(gProgress->baseFile + gProgress->subMenu + 0x10, 0, 0);
    gHistResult->fileRes = Sprite_Unpack(gHistResult->file, 0, 0);
    if (flags & 1) {
        bg = Rand_Range(3);

        if (!sPortHistoryOutcome)

        (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gProgress->subMenu].val[1] |= (s32)(1U << gProgress->subMenuItem);
    } else {
        bg = 3;
        gHistResult->flags |= 0x20;
    }
    gHistResult->bgFile = File_LoadSync(bg + 0x3FE, 0, 0);
    gHistResult->bgRes = Sprite_Unpack(gHistResult->bgFile, 0, 0);
    res = gHistResult->bgRes;
    Res_RelocateOffsets(&res, res, res);
    switch (bg) {
    case 0:
        gHistResult->tex[10] = ((res)->tex + (0) * 0x40);
        gHistResult->tex[9] = ((res)->tex + (1) * 0x40);
        break;
    case 1:
        gHistResult->tex[11] = ((res)->tex + (0) * 0x40);
        break;
    case 2:
        gHistResult->tex[12] = ((res)->tex + (0) * 0x40);
        break;
    case 3:
        gHistResult->tex[13] = ((res)->tex + (0) * 0x40);
        break;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistResult->res) + ((((u32 * __ptr32 __uptr )(gHistResult->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistResult->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistResult->fileRes) + ((((u32 * __ptr32 __uptr )(gHistResult->fileRes))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistResult->tex[4] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistResult->res) + ((((u32 * __ptr32 __uptr )(gHistResult->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistResult->tex[3] = ((res)->tex + (0) * 0x40);
    gHistResult->tex[0] = ((res)->tex + (1) * 0x40);
    gHistResult->tex[1] = ((res)->tex + (2) * 0x40);
    gHistResult->tex[8] = ((res)->tex + (3) * 0x40);
    gHistResult->tex[5] = ((res)->tex + (4) * 0x40);
    gHistResult->tex[7] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistResult->res) + ((((u32 * __ptr32 __uptr )(gHistResult->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistResult->tex[6] = ((res)->tex + (0) * 0x40);
    gHistResult->tex[2] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gHistResult->flash[0], ((u8 * __ptr32 __uptr )(gHistResult->res) + ((((u32 * __ptr32 __uptr )(gHistResult->res))[4] >> 2) << 2)), gHistResult->tex);
    Flash_Play(&gHistResult->flash[0], 1);
    GetWin_Init(((u8 * __ptr32 __uptr )(gHistResult->res) + ((((u32 * __ptr32 __uptr )(gHistResult->res))[5] >> 2) << 2)), 1);
    if (gHistResult->flags & 0x20) {
        gHistResult->pointsTotal = 0;
        StreamSe_PlayPausedDefault(0, 0x10BC8);
    } else {
        if (

            !sPortHistoryOutcome &&

            HistResult_IsMenuCleared() && !((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gProgress->subMenu].flags & 4)) {
            StreamSe_PlayPausedDefault(0, 0x10BC9);
        } else {
            StreamSe_PlayPausedDefault(0, 0x10BC7);
        }
        HistResult_BuildRewards();
    }
}
# 275 "/src/src/menu/menu_c_c.c"
void HistResult_Term(void) {
    s32 i;

    GetWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gHistResult->flash[i]);
    }
    if ((gHistResult->bgRes) != 0) { Heap_Free(gHistResult->bgRes); (gHistResult->bgRes) = 0; };
    if ((gHistResult->bgFile) != 0) { Heap_Free(gHistResult->bgFile); (gHistResult->bgFile) = 0; };
    if ((gHistResult->fileRes) != 0) { Heap_Free(gHistResult->fileRes); (gHistResult->fileRes) = 0; };
    if ((gHistResult->file) != 0) { Heap_Free(gHistResult->file); (gHistResult->file) = 0; };
    if ((gHistResult->res) != 0) { Heap_Free(gHistResult->res); (gHistResult->res) = 0; };
    if ((gHistResult) != 0) { Heap_Free(gHistResult); (gHistResult) = 0; };
}


void HistResult_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;

    Sprite_DrawPicture(gHistResult->bg, 0, 0, 0x80);
    flash = &gHistResult->flash[0];
    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_result_text_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i == 0) {
            if (gHistResult->flags & 0x20) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                uv.x0 = 0;
                uv.y0 = 0;
                uv.x1 = 0x200;
                uv.y1 = 0x80;
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
        } else {
            if (gHistResult->flags & 0x20) {
                uv.x0 = 0;
                uv.y0 = 0x80;
                uv.x1 = 0x200;
                uv.y1 = 0x100;
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
    }
    for (i = 0; i < 2; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_point_text_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    Num_Draw(flash, "mc_get_point_%d", 0, 4, gHistResult->points, 0x40, 0x40, 0);
    ({ __auto_type __r2l1 = (sPortHistoryOutcome ? Port_StoryBalanceAfter() :

        (&((MSave * __ptr32 __uptr )gSaveData)->body)->money); __auto_type __r2l2 = ("mc_total_point_%d"); __auto_type __r2l3 = (flash); Num_Draw(__r2l3, __r2l2, 0, 7, __r2l1, 0x40, 0x40, 0); });
    {
        f32 speed[4] = { 0x888888p-19f, 0x888888p-19f, 0x888888p-20f, 0x888888p-20f };

        uv.x0 = 0;
        uv.y0 = 0;
        uv.x1 = 0x200;
        uv.y1 = 0x100;
        for (i = 0; i < 4; i++) {
            sprintf(name, "mc_line_%d", i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 0x20, 1);
            FlashAnim_Scroll(flash, &ref, &uv, &gHistResult->scroll[i], 0, -speed[i], 0x0p0f);
        }
    }
    uv.x0 = 0;
    uv.y0 = (gProgress->subMenuItem % 4) * 0x40;
    uv.x1 = 0x200;
    uv.y1 = uv.y0 + 0x40;
    Flash_FindLabel(flash, 0, "mc_battle_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_ClipSetTex(flash, &ref, gProgress->subMenuItem / 4);


    if (sPortHistoryOutcome) Flash_ClipSetFlags(flash, &ref, 2, 0);

    for (i = 0; i < 1; i++) {
        Flash_Draw(&gHistResult->flash[i]);
    }
    GetWin_Draw();
}


void HistResult_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gHistResult->flash[i]);
    }
    if (gHistResult->flags & 0x40) {
        if (gHistResult->flash[0].trig & 1) {
            gHistResult->flags |= 1;
            gHistResult->flags |= 2;
            gHistResult->timer = 1;
            gHistResult->flags ^= 0x40;
        }
    }
}


void HistResult_Input(s32 *result) {
    if (!(gHistResult->flash[0].flags & 2)) {
        return;
    }
    if (!(gHistResult->flags & 4)) {
        gHistResult->flags |= 4;
        if (!(gHistResult->flags & 0x20)) {
            gHistResult->state = 1;
            return;
        }
    }
    if (gHistResult->unk8C != 0) {
        return;
    }
    if (gPad[0].gamePressed & 0x200) {

        if (sPortHistoryOutcome) {
            *result = 1;
        } else

        if (gHistResult->flags & 0x20) {
            *result = 0;
        } else if (HistResult_IsMenuCleared()) {
            if ((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gProgress->subMenu].flags & 4) {
                *result = 1;
            } else {
                *result = 2;
            }
        } else {
            *result = 1;
        }
        gHistResult->state = 0x33;
        Snd_PlaySe(1, 1);
    }
}


void HistResult_UpdateState(void) {
    if (gHistResult->state == 0) {
        return;
    }
    if (gHistResult->seState != 0) {
        return;
    }
    switch (gHistResult->state) {
    case 1:
        gHistResult->state++;
        break;
    case 2:
        if (gPad[0].gamePressed & 0x200) {
            gHistResult->points = gHistResult->pointsTotal;
            gHistResult->state++;
            Snd_PlaySe(1, 1);
        } else {
            gHistResult->points += 0x21;
            if (gHistResult->points >= gHistResult->pointsTotal) {
                gHistResult->points = gHistResult->pointsTotal;
                gHistResult->state++;
            }
        }
        break;
    case 4:

        if (sPortHistoryOutcome) {

            if (gPad[0].gamePressed & 0x200 || gHistResult->points <= 0x20) {
                gHistResult->points = 0;
                gHistResult->state++;
                if (gPad[0].gamePressed & 0x200) Snd_PlaySe(1, 1);
            } else gHistResult->points -= 0x21;
            break;
        }

        if (gPad[0].gamePressed & 0x200) {
            Save_AddMoney(gHistResult->points);
            gHistResult->points = 0;
            gHistResult->state++;
            Snd_PlaySe(1, 1);
        } else if (gHistResult->points <= 0x20) {
            Save_AddMoney(gHistResult->points);
            gHistResult->points = 0;
            gHistResult->state++;
        } else {
            gHistResult->points -= 0x21;
            Save_AddMoney(0x21);
        }
        break;
    case 3:
        if (gPad[0].gamePressed & 0x200) {
            gHistResult->state++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 5:
        gHistResult->state = 0;
        break;
    case 51:
        if (gHistResult->rewardCount == 0) {
            gHistResult->state = 57;
        } else {
            gHistResult->state++;
            gHistResult->rewardIdx = 0;
        }
        break;
    case 52:
        GetWin_Setup(gHistResult->reward[gHistResult->rewardIdx].kind, gHistResult->reward[gHistResult->rewardIdx].id);
        if (gHistResult->rewardIdx != 0) {
            GetWin_Next();
        } else {
            GetWin_Open();
        }
        gHistResult->rewardIdx++;
        gHistResult->state++;
        break;
    case 53:
    case 56:
        if (GetWin_IsAnimating()) {
            gHistResult->state++;
        }
        break;
    case 54:
        if (gPad[0].gamePressed & 0x200) {
            if (gHistResult->rewardIdx == gHistResult->rewardCount) {
                gHistResult->state++;
            } else {
                gHistResult->state = 52;
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 55:
        gHistResult->state++;
        GetWin_Close();
        break;
    case 57:
        gHistResult->state = 0;
        gHistResult->flags |= 0x40;
        Flash_GotoLabel(&gHistResult->flash[0], "fl_out", 1);
        break;
    }
}


void HistResult_UpdateSe(void) {
    if (gHistResult->seState == 0) {
        return;
    }
    switch (gHistResult->seState) {
    case 1:
        gHistResult->seState = 2;
        break;
    case 2:
        if (StreamSe_GetStat(0) == 5

            || StreamSe_GetStat(0) == 0

        ) {
            gHistResult->seState++;
        }
        break;
    case 3:
        Bgm_Play(0x10B18);
        gHistResult->seState = 0;
        break;
    }
}


s32 HistResult_Run(s32 section) {
    s32 result = 1;

    HistResult_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            HistResult_Update();
            HistResult_UpdateSe();
            HistResult_UpdateState();
        }
        HistResult_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gHistResult->flags & 8)) {
                gHistResult->flags |= 8;
                gHistResult->seState = 1;
                StreamSe_Resume(0);
            }
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gHistResult->flags & 2) {
            if (--gHistResult->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gHistResult->seState == 0 && gHistResult->state == 0 && !(gHistResult->flags & 0x40)) {
            HistResult_Input(&result);
        }
    }
    HistResult_Term();
    Dma_ResetBuffers();
    return result;
}
