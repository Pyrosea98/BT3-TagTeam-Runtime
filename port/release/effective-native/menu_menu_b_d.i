# 1 "/src/src/menu/menu_b_d.c"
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
# 1 "/src/src/menu/menu_b_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_b_d.c" 2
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
# 3 "/src/src/menu/menu_b_d.c" 2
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
# 4 "/src/src/menu/menu_b_d.c" 2


HistSel * __ptr32 __uptr gHistSel = 0;







extern void Voice_StopWithLip(void);


void HistSel_PlayVoice(void) {
    switch (gHistSel->guide) {
    case 0:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8537, gHistSel->voiceLine);
        break;
    case 1:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8423, gHistSel->voiceLine);
        break;
    case 2:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x83B4, gHistSel->voiceLine);
        break;
    case 3:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x83DB, gHistSel->voiceLine);
        break;
    case 4:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8484, gHistSel->voiceLine);
        break;
    case 5:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8440, gHistSel->voiceLine);
        break;
    case 6:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8402, gHistSel->voiceLine);
        break;
    case 7:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x8466, gHistSel->voiceLine);
        break;
    case 8:
        Voice_PlayWithSubtitle(gHistSel->subtitles[gHistSel->guide], 0x855B, gHistSel->voiceLine);
        break;
    }
}


void HistSel_Idle(void) {
    gHistSel->idle++;
    if (gHistSel->idle == 3600) {
        gHistSel->guide = 8;
        gHistSel->talker = 0;
        gHistSel->voiceLine = Rand_Range(4) + 10;
        HistSel_PlayVoice();
        gHistSel->idle = 0;
    }
}


void HistSel_SayItem(void) {
    switch (gHistSel->items[gHistSel->cursor[1]]) {
    case 0:
        gHistSel->voiceLine = Rand_Range(2) + 0x16;
        HistSel_PlayVoice();
        break;
    case 1:
        gHistSel->voiceLine = Rand_Range(2) + 0x18;
        HistSel_PlayVoice();
        break;
    case 2:
        gHistSel->voiceLine = Rand_Range(2) + 0x1A;
        HistSel_PlayVoice();
        break;
    case 3:
        gHistSel->voiceLine = Rand_Range(2) + 0x1C;
        HistSel_PlayVoice();
        break;
    case 4:
        gHistSel->voiceLine = Rand_Range(2) + 0x20;
        HistSel_PlayVoice();
        break;
    case 5:
        gHistSel->voiceLine = Rand_Range(2) + 0x1E;
        HistSel_PlayVoice();
        break;
    case 6:
        gHistSel->voiceLine = Rand_Range(2) + 0x22;
        HistSel_PlayVoice();
        break;
    case 7:
        gHistSel->voiceLine = Rand_Range(2) + 0x24;
        HistSel_PlayVoice();
        break;
    case 8:
        gHistSel->voiceLine = 0x2F;
        HistSel_PlayVoice();
        break;
    default:
        gHistSel->voiceLine = -1;
        Voice_StopWithLip();
        break;
    }
}



void HistSel_RollEvent(void) {
    s32 i;

    for (i = 0; i < 8; i++) {
        SaveSlot * __ptr32 __uptr slot = &gSaveData->slot[i];
        s32 flags = slot->flags;
        s32 done = flags & 0x20;

        flags &= 4;
        if (flags && !done && (s32)Rand_Range(100) < 4) {
            gHistSel->guest = i;
            return;
        }
    }
}
# 138 "/src/src/menu/menu_b_d.c"
void HistSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 j;
    s32 cleared;

    gHistSel = Heap_Alloc(0x254, 0x20, 0, 2);
    memset(gHistSel, 0, 0x254);
    gHistSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc2) + ((((u32 * __ptr32 __uptr )(gMenuArc2))[section] >> 2) << 2));
    gHistSel->res = Sprite_Unpack(gHistSel->pack, 0, 0);
    StreamSe_PlayDefault(0, 0x10BDB);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[30] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[29] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[22] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[0] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[1] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[2] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[3] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[4] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[23] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[24] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[25] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[26] = ((res)->tex + (3) * 0x40);
    gHistSel->tex[27] = ((res)->tex + (4) * 0x40);
    gHistSel->tex[28] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[74] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[75] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[5] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[71] = ((res)->tex + (3) * 0x40);
    gHistSel->tex[70] = ((res)->tex + (4) * 0x40);
    gHistSel->tex[73] = ((res)->tex + (5) * 0x40);
    gHistSel->tex[72] = ((res)->tex + (6) * 0x40);
    for (i = 0; i < 16; i++) {
        gHistSel->tex[6 + i] = ((res)->tex + (i) * 0x40) + 7 * 0x40;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[31] = ((res)->tex + (0) * 0x40); gHistSel->tex[32] = ((res)->tex + (1) * 0x40); gHistSel->tex[33] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[36] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[44] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[40] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[43] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[42] = ((res)->tex + (3) * 0x40);
    gHistSel->tex[37] = ((res)->tex + (4) * 0x40);
    gHistSel->tex[76] = ((res)->tex + (5) * 0x40);
    gHistSel->tex[79] = ((res)->tex + (6) * 0x40);
    gHistSel->tex[78] = ((res)->tex + (7) * 0x40);
    gHistSel->tex[81] = ((res)->tex + (8) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[39] = ((res)->tex + (0) * 0x40);
    gHistSel->tex[82] = ((res)->tex + (1) * 0x40);
    gHistSel->tex[34] = ((res)->tex + (2) * 0x40);
    gHistSel->tex[35] = ((res)->tex + (3) * 0x40);
    gHistSel->tex[41] = ((res)->tex + (4) * 0x40);
    gHistSel->tex[45] = ((res)->tex + (5) * 0x40);
    gHistSel->tex[38] = ((res)->tex + (6) * 0x40);
    gHistSel->tex[77] = ((res)->tex + (8) * 0x40);
    for (i = 0; i < 8; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[33 + i] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        switch (i) {
        case 0:
            gHistSel->tex[46] = ((res)->tex + (0) * 0x40); gHistSel->tex[47] = ((res)->tex + (1) * 0x40); gHistSel->tex[48] = ((res)->tex + (3) * 0x40);
            break;
        case 1:
            gHistSel->tex[49] = ((res)->tex + (0) * 0x40); gHistSel->tex[50] = ((res)->tex + (1) * 0x40); gHistSel->tex[51] = ((res)->tex + (3) * 0x40);
            break;
        case 2:
            gHistSel->tex[52] = ((res)->tex + (0) * 0x40); gHistSel->tex[53] = ((res)->tex + (1) * 0x40); gHistSel->tex[54] = ((res)->tex + (3) * 0x40);
            break;
        case 3:
            gHistSel->tex[55] = ((res)->tex + (0) * 0x40); gHistSel->tex[57] = ((res)->tex + (1) * 0x40); gHistSel->tex[56] = ((res)->tex + (3) * 0x40);
            break;
        case 4:
            gHistSel->tex[58] = ((res)->tex + (0) * 0x40); gHistSel->tex[59] = ((res)->tex + (1) * 0x40); gHistSel->tex[60] = ((res)->tex + (3) * 0x40);
            break;
        case 5:
            gHistSel->tex[61] = ((res)->tex + (0) * 0x40); gHistSel->tex[62] = ((res)->tex + (1) * 0x40); gHistSel->tex[63] = ((res)->tex + (3) * 0x40);
            break;
        case 6:
            gHistSel->tex[64] = ((res)->tex + (0) * 0x40); gHistSel->tex[65] = ((res)->tex + (1) * 0x40); gHistSel->tex[66] = ((res)->tex + (3) * 0x40);
            break;
        case 7:
            gHistSel->tex[67] = ((res)->tex + (0) * 0x40); gHistSel->tex[68] = ((res)->tex + (1) * 0x40); gHistSel->tex[69] = ((res)->tex + (3) * 0x40);
            break;
        }
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gHistSel->tex[80] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gHistSel->flash[0], ((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[10] >> 2) << 2)), gHistSel->tex);
    Flash_Play(&gHistSel->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[13] >> 2) << 2)), res);
    IconWin_Open();
    for (i = 0; i < 9; i++) {
        if (i == 8) {
            gHistSel->msgText[i] = ((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[15] >> 2) << 2));
            gHistSel->subtitles[i] = ((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[24] >> 2) << 2));
        } else {
            gHistSel->msgText[i] = ((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[16 + i] >> 2) << 2));
            gHistSel->subtitles[i] = ((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[25 + i] >> 2) << 2));
        }
    }
    MsgWin_Init(((u8 * __ptr32 __uptr )(gHistSel->res) + ((((u32 * __ptr32 __uptr )(gHistSel->res))[14] >> 2) << 2)), 0, 1, 0);
    MsgWin_Open();
    {
        s32 count[8] = { 3, 4, 7, 5, 16, 5, 4, 4 };

        gHistSel->itemCount = 0;
        cleared = 0;



        for (i = 0; i < 8; i++) {
            if (gSaveData->slot[i].val[0] != 0 && !(gSaveData->slot[i].flags & 1)) {
                gSaveData->slot[i].flags |= 1 | 2;
                gSaveData->unlockFlags |= 0x200;
            }
        }

        for (i = 0; i < 9; i++) {
            SaveSlot * __ptr32 __uptr slot = &gSaveData->slot[i];

            if (slot->flags & 1) {
                gHistSel->items[gHistSel->itemCount++] = i;
            }
            if (i < 8) {
                for (j = 0; j < count[i]; j++) {
                    if (gSaveData->slot[i].val[1] & (s32)(1U << j)) {
                        cleared++;
                    }
                }
            }
        }
    }
    for (i = gHistSel->itemCount; i < 3; i++) {
        gHistSel->items[i] = 9;
        gHistSel->itemCount++;
    }
    gHistSel->percent = (f32)cleared / 0xc00000p-18f * 0xc80000p-17f;
    if (cleared != 0 && gHistSel->percent == 0) {
        gHistSel->percent = 1;
    }
    if (gHistSel->percent == 100 && !(gSaveData->unlockFlags & 0x100)) {
        gHistSel->flags |= 0x40;
    }
    for (i = 0; i < gHistSel->itemCount; i++) {
        if (gHistSel->items[i] == gProgress->subMenu) {
            gHistSel->cursor[1] = i;
            break;
        }
    }
    gHistSel->top = gHistSel->cursor[1] - 1;
    if (gHistSel->top < 0) {
        gHistSel->top += gHistSel->itemCount;
    }
    gHistSel->voiceLine = -1;
    gHistSel->guide = 8;
    gHistSel->guest = -1;
    for (i = 0; i < 2; i++) {
        gHistSel->blink[i] = Rand_Range(0x20);
    }
    if (gSaveData->unlockFlags & 0x80) {
        HistSel_RollEvent();
        if (gHistSel->guest >= 0) {
            gHistSel->flags |= 0x20;
        }
    } else {
        gHistSel->flags |= 0x10;
    }
    gHistSel->seTimer = Rand_Range(10) * 60 + 300;
}
# 336 "/src/src/menu/menu_b_d.c"
void HistSel_Term(void) {
    s32 i;

    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gHistSel->flash[i]);
    }
    if ((gHistSel->res) != 0) { Heap_Free(gHistSel->res); (gHistSel->res) = 0; };
    if ((gHistSel) != 0) { Heap_Free(gHistSel); (gHistSel) = 0; };
}


void HistSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char sub[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;

    Sprite_DrawPicture(gHistSel->bg, 0, 0, 0x80);
    flash = &gHistSel->flash[0];
    Flash_FindLabel(flash, "mc_guide_gokuu", "mc_guide_gokuu_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gHistSel->blink[0], 0);
    Flash_FindLabel(flash, "mc_guide_gokuu", "mc_guide_gokuu_mouth", &ref);
    if (gHistSel->talker == 0) {
        FlashAnim_Talk(flash, &ref, &gHistSel->talk[0], 0);
    } else {
        FlashAnim_ShowNext2(flash, &ref, 0);
    }
    if (gHistSel->guest >= 0) {
        sprintf(name, "mc_guide_%02d", gHistSel->guest);
        sprintf(sub, "mc_guide_%02d_eye", gHistSel->guest);
        Flash_FindLabel(flash, name, sub, &ref);
        FlashAnim_Blink(flash, &ref, &gHistSel->blink[1], 0);
        sprintf(sub, "mc_guide_%02d_mouth", gHistSel->guest);
        Flash_FindLabel(flash, name, sub, &ref);
        if (gHistSel->talker == 1) {
            FlashAnim_Talk(flash, &ref, &gHistSel->talk[1], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    Num_Draw(flash, "mc_tassei_num_%d", 0, 3, gHistSel->percent, 0x20, 0x20, 0);

    for (i = 0; i < 2; i++) {
        uv.x0 = i * 0x20;
        uv.y0 = 0;
        uv.x1 = uv.x0 + 0x20;
        uv.y1 = 0x20;
        switch (i) {
        case 0:
            Flash_FindLabel(flash, "mc_yajirusi_left", "mc_yajirusi_icon_left", &ref);
            if (gHistSel->items[gHistSel->top] == 9) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
            break;
        case 1:
            Flash_FindLabel(flash, "mc_yajirusi_right", "mc_yajirusi_icon_right", &ref);
            if (gHistSel->items[(gHistSel->cursor[1] + 1) % gHistSel->itemCount] == 9) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
            break;
        }
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    for (i = 0; i < 2; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_level_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_level_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_level_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_scenario_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetTex(flash, &ref, gHistSel->items[(gHistSel->top + i) % gHistSel->itemCount]);
    }
    Flash_FindLabel(flash, 0, "mc_scenario_4", &ref);
    Flash_ClipSetTex(flash, &ref, gHistSel->items[gHistSel->extra]);

    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_scenario_text_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i != 0) {
            uv.x0 = 0;
            uv.y0 = (gHistSel->items[gHistSel->prev] % 8) * 0x20;
            uv.x1 = 0x200;
            uv.y1 = uv.y0 + 0x20;
            Flash_ClipSetTex(flash, &ref, gHistSel->items[gHistSel->prev] / 8);
        } else {
            uv.x0 = 0;
            uv.y0 = (gHistSel->items[gHistSel->cursor[1]] % 8) * 0x20;
            uv.x1 = 0x200;
            uv.y1 = uv.y0 + 0x20;
            Flash_ClipSetTex(flash, &ref, gHistSel->items[gHistSel->cursor[1]] / 8);
        }
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    Flash_FindLabel(flash, 0, "mc_icon_new", &ref);
    if ((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gHistSel->items[gHistSel->cursor[1]]].flags & 2) {
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    {
        f32 speed[3] = { 0xb60b60p-25f, 0xb60b60p-25f, 0x888888p-24f };

        uv.x0 = 0;
        uv.y0 = 0;
        uv.x1 = 0x40;
        uv.y1 = 0x40;
        for (i = 0; i < 3; i++) {
            sprintf(name, "mc_yuragi_%d", i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            FlashAnim_Scroll(flash, &ref, &uv, 0, &gHistSel->scroll[i], 0x0p0f, speed[i]);
        }
    }

    for (i = 0; i < 1; i++) {
        Flash_Draw(&gHistSel->flash[i]);
    }
    IconWin_Draw();
    MsgWin_SetText(gHistSel->msgText[gHistSel->guide]);
    MsgWin_Draw(0, 0, gHistSel->voiceLine);
}


void HistSel_PlateGoto(s32 idx, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gHistSel->flash[idx];

    switch (kind) {
    case 0:
        sprintf(name, "mc_menu_plate_%d", gHistSel->cursor[0] + 1);
        break;
    case 2:
        sprintf(name, "mc_level_plate_%d", gHistSel->cursor[2] + 1);
        break;
    default:
        return;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void HistSel_Update(void) {
    s32 i;

    if (gHistSel->flags & 8) {
        if (gHistSel->voiceLine >= 14 && gHistSel->voiceLine <= 19) {
            if (Voice_GetStat(0) == 5) {
                gHistSel->talker = 0;
                gHistSel->voiceLine = gHistSel->cursor[gHistSel->focus] + 5;
                HistSel_PlayVoice();
            }
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gHistSel->flash[i]);
    }
    if (gHistSel->flash[0].se & 1) {
        Snd_PlaySe(2, 0xF);
    }
    if (--gHistSel->seTimer == -1) {
        Snd_PlaySe(2, 0xD);
        gHistSel->seTimer = Rand_Range(10) * 60 + 300;
    }
}


void HistSel_Input(s32 *result) {
    if (!(gHistSel->flash[0].flags & 2)) {
        return;
    }
    if (!(gHistSel->flags & 4)) {
        HistSel_PlateGoto(0, 0, "fl_on_start");
        gHistSel->flags |= 4;
    }
    switch (gHistSel->focus) {
    case 0:
        if (gPad[0].gameRepeat & 8) {
            gHistSel->idle = 0;
            HistSel_PlateGoto(0, 0, "fl_off_start");
            gHistSel->cursor[gHistSel->focus]--;
            if (gHistSel->cursor[gHistSel->focus] < 0) {
                gHistSel->cursor[gHistSel->focus] = 1;
            }
            HistSel_PlateGoto(0, 0, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[gHistSel->focus] + 5;
            HistSel_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            gHistSel->idle = 0;
            HistSel_PlateGoto(0, 0, "fl_off_start");
            gHistSel->cursor[gHistSel->focus]++;
            if (gHistSel->cursor[gHistSel->focus] >= 2) {
                gHistSel->cursor[gHistSel->focus] = 0;
            }
            HistSel_PlateGoto(0, 0, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[gHistSel->focus] + 5;
            HistSel_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            gHistSel->idle = 0;
            HistSel_PlateGoto(0, 0, "fl_ok");
            switch (gHistSel->cursor[gHistSel->focus]) {
            case 0:
                Flash_GotoLabel(&gHistSel->flash[0], "fl_scenario_in", 1);
                if ((&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags & 0x200) {
                    (&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags &= ~0x200;
                    gHistSel->voiceLine = 0x2A;
                } else {
                    gHistSel->voiceLine = Rand_Range(3) + 0x13;
                }
                HistSel_PlayVoice();
                gHistSel->focus = 1;
                break;
            case 1:
                Flash_GotoLabel(&gHistSel->flash[0], "fl_level_in", 1);
                gHistSel->cursor[2] = (&((MSave * __ptr32 __uptr )gSaveData)->body)->level;
                HistSel_PlateGoto(0, 2, "fl_on_start");
                gHistSel->voiceLine = gHistSel->cursor[2] + 7;
                HistSel_PlayVoice();
                gHistSel->focus = 2;
                break;
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gHistSel->idle = 0;
            gHistSel->script = 0x33;
            *result = 0;
            Snd_PlaySe(1, 2);
        } else {
            HistSel_Idle();
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 1) {
            gHistSel->idle = 0;
            if (gHistSel->items[gHistSel->top] == 9) {
                return;
            }
            Flash_GotoLabel(&gHistSel->flash[0], "fl_scenario_right", 1);
            gHistSel->extra = (gHistSel->cursor[gHistSel->focus] + 1) % gHistSel->itemCount;
            gHistSel->prev = gHistSel->cursor[gHistSel->focus];
            gHistSel->cursor[gHistSel->focus]--;
            if (gHistSel->cursor[gHistSel->focus] < 0) {
                gHistSel->cursor[gHistSel->focus] = gHistSel->itemCount - 1;
            }
            gHistSel->top = gHistSel->cursor[gHistSel->focus] - 1;
            if (gHistSel->top < 0) {
                gHistSel->top += gHistSel->itemCount;
            }
            HistSel_SayItem();
            Snd_PlaySe(2, 0xA);
        } else if (gPad[0].gameRepeat & 2) {
            gHistSel->idle = 0;
            if (gHistSel->items[(gHistSel->cursor[gHistSel->focus] + 1) % gHistSel->itemCount] == 9) {
                return;
            }
            Flash_GotoLabel(&gHistSel->flash[0], "fl_scenario_left", 1);
            gHistSel->extra = gHistSel->top;
            gHistSel->prev = gHistSel->cursor[gHistSel->focus];
            gHistSel->cursor[gHistSel->focus]++;
            if (gHistSel->cursor[gHistSel->focus] >= gHistSel->itemCount) {
                gHistSel->cursor[gHistSel->focus] = 0;
            }
            gHistSel->top = gHistSel->cursor[gHistSel->focus] - 1;
            if (gHistSel->top < 0) {
                gHistSel->top += gHistSel->itemCount;
            }
            HistSel_SayItem();
            Snd_PlaySe(2, 0xA);
        } else if (gPad[0].gamePressed & 0x200) {
            gHistSel->idle = 0;
            switch (gHistSel->items[gHistSel->cursor[1]]) {
            case 9:
                Snd_PlaySe(1, 7);
                break;
            case 8:
                (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[8].flags &= ~2;
                *result = 2;
                gHistSel->flags |= 1;
                gHistSel->flags |= 2;
                gHistSel->timer = 15;
                Snd_PlaySe(2, 0xB);
                break;
            default:
                if ((&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[gHistSel->items[gHistSel->cursor[1]]].flags & 8) {
                    gHistSel->script = 0x65;
                } else {
                    gHistSel->script = 0x97;
                }
                Snd_PlaySe(2, 0xB);
                break;
            }
        } else if (gPad[0].gamePressed & 0x400) {
            gHistSel->idle = 0;
            Flash_GotoLabel(&gHistSel->flash[0], "fl_scenario_cansel", 1);
            HistSel_PlateGoto(0, 0, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[0] + 5;
            HistSel_PlayVoice();
            gHistSel->focus = 0;
            Snd_PlaySe(1, 2);
        } else {
            HistSel_Idle();
        }
        break;
    case 2:
        if (gPad[0].gameRepeat & 8) {
            gHistSel->idle = 0;
            HistSel_PlateGoto(0, 2, "fl_off_start");
            gHistSel->cursor[gHistSel->focus]--;
            if (gHistSel->cursor[gHistSel->focus] < 0) {
                gHistSel->cursor[gHistSel->focus] = 2;
            }
            HistSel_PlateGoto(0, 2, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[gHistSel->focus] + 7;
            HistSel_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            gHistSel->idle = 0;
            HistSel_PlateGoto(0, 2, "fl_off_start");
            gHistSel->cursor[gHistSel->focus]++;
            if (gHistSel->cursor[gHistSel->focus] >= 3) {
                gHistSel->cursor[gHistSel->focus] = 0;
            }
            HistSel_PlateGoto(0, 2, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[gHistSel->focus] + 7;
            HistSel_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            gHistSel->idle = 0;
            (&((MSave * __ptr32 __uptr )gSaveData)->body)->level = gHistSel->cursor[gHistSel->focus];
            Flash_GotoLabel(&gHistSel->flash[0], "fl_level_out", 1);
            HistSel_PlateGoto(0, 2, "fl_ok");
            HistSel_PlateGoto(0, 0, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[0] + 5;
            HistSel_PlayVoice();
            gHistSel->focus = 0;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gHistSel->idle = 0;
            Flash_GotoLabel(&gHistSel->flash[0], "fl_level_out", 1);
            HistSel_PlateGoto(0, 2, "fl_off_start");
            HistSel_PlateGoto(0, 0, "fl_on_start");
            gHistSel->voiceLine = gHistSel->cursor[0] + 5;
            HistSel_PlayVoice();
            gHistSel->focus = 0;
            Snd_PlaySe(1, 2);
        } else {
            HistSel_Idle();
        }
        break;
    }
}



s32 HistSel_Run(s32 section) {
    s32 result = 1;

    HistSel_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            HistSel_Update();
            HistGuide_Update(gHistSel, &result);
        }
        HistSel_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gHistSel->flags & 8) && (gHistSel->flash[0].flags & 2)) {
                gHistSel->flags |= 8;
                if (gHistSel->flags & 0x40) {
                    gHistSel->script = 1151;
                } else if (gHistSel->flags & 0x10) {
                    gHistSel->script = 1;
                } else if (gHistSel->flags & 0x20) {
                    gHistSel->script = 651;
                } else {
                    Flash_GotoLabel(&gHistSel->flash[0], "fl_menu_in", 1);
                    gHistSel->guide = 8;
                    gHistSel->talker = 0;
                    gHistSel->voiceLine = Rand_Range(5) + 14;
                    HistSel_PlayVoice();
                    Snd_PlaySe(2, 0xE);
                }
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
        if (gHistSel->flags & 2) {
            if (--gHistSel->timer == -1) {
                if (result != 1) {
                    ColorFade_StartOut(0, 0, 0, 0x14);
                } else {
                    ColorFade_StartOut(0xFF, 0xFF, 0xFF, 0x14);
                }
                gProgress->subMenu = gHistSel->items[gHistSel->cursor[1]];
                ((HistProgress * __ptr32 __uptr )gProgress)->level = (&((MSave * __ptr32 __uptr )gSaveData)->body)->level;
            }
        } else if (gHistSel->script == 0) {
            HistSel_Input(&result);
        }
    }
    HistSel_Term();
    Dma_ResetBuffers();
    return result;
}
