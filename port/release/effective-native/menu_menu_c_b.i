# 1 "/src/src/menu/menu_c_b.c"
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
# 1 "/src/src/menu/menu_c_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_c_b.c" 2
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
# 3 "/src/src/menu/menu_c_b.c" 2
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
# 4 "/src/src/menu/menu_c_b.c" 2
# 25 "/src/src/menu/menu_c_b.c"
void HistGuide_ClipGoto(HistSel *menu, s32 guide, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &menu->flash[0];

    sprintf(name, "mc_guide_%02d", guide);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}
# 74 "/src/src/menu/menu_c_b.c"
void HistGuide_Update(HistSel *menu, s32 *result) {
    if (menu->script == 0) {
        return;
    }
    switch (menu->script) {
    case 1:
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags |= 0x80;
        menu->guide = 8;
        menu->talker = 0;
        menu->voiceLine = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 3:
    case 5:
    case 7:
    case 9:
        menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 2:
    case 4:
    case 6:
    case 8:
    case 10:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 11:
        menu->script = 0;
        Flash_GotoLabel(&menu->flash[0], "fl_menu_in", 1);
        menu->guide = 8;
        menu->voiceLine = menu->cursor[0] + 5;
        HistSel_PlayVoice();
        Snd_PlaySe(2, 0xE);
        break;
    case 1151:
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->unlockFlags |= 0x100;
        menu->guide = 8;
        menu->voiceLine = 0x2C;
        menu->talker = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 1152:
    case 1154:
    case 1156:
    case 1158:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 1153:
    case 1155:
    case 1157:
        menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1159:
        menu->script = 0;
        Flash_GotoLabel(&menu->flash[0], "fl_menu_in", 1);
        menu->guide = 8;
        menu->voiceLine = menu->cursor[0] + 5;
        HistSel_PlayVoice();
        Snd_PlaySe(2, 0xE);
        break;
    case 51:
        menu->guide = 8;
        menu->voiceLine = 0x2B;
        menu->talker = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 52:
        if (Voice_GetStat(0) == 5) {
            menu->script++;
        } else if (gPad[0].gamePressed & 0x200) {
            menu->script++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            menu->script++;
            Snd_PlaySe(1, 2);
        }
        break;
    case 53:
        ColorFade_StartOut(0, 0, 0, 0x14);
        menu->script = 0;
        break;
    case 101:
        menu->voiceLine = Rand_Range(4) + 0x26;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 102:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 103:
        Flash_GotoLabel(&menu->flash[0], "fl_scenario_ok", 1);
        menu->script++;
        break;
    case 104:
        if (menu->flash[0].trig & (1)) { menu->script++; } break;
    case 105:
        Flash_StepFrames(&menu->flash[0], 1);
        Snd_PlaySe(2, 0xC);
        IconWin_Close();
        MsgWin_Close();
        menu->script++;
        break;
    case 106:
        if (menu->flash[0].trig & (2)) { menu->script++; } break;
    case 107:
        *result = 1;
        menu->flags |= 1;
        menu->flags |= 2;
        menu->timer = 15;
        menu->script = 0;
        break;
    case 151:
        Flash_GotoLabel(&menu->flash[0], "fl_scenario_ok", 1);
        menu->guest = menu->items[menu->cursor[1]];
        HistGuide_ClipGoto(menu, menu->guest, "fl_in");
        menu->guide = menu->items[menu->cursor[1]];
        menu->script++;
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu->items[menu->cursor[1]]].flags |= 8;
        menu->voiceLine = -1;
        break;
    case 152:
        if (menu->flash[0].trig & 4) {
            menu->script = menu->items[menu->cursor[1]] * 50 + 251;
        }
        break;
    case 201:
        Flash_StepFrames(&menu->flash[0], 1);
        Snd_PlaySe(2, 0xC);
        IconWin_Close();
        MsgWin_Close();
        menu->script++;
        break;
    case 202:
        if (menu->flash[0].trig & (2)) { menu->script++; } break;
    case 203:
        *result = 1;
        menu->flags |= 1;
        menu->flags |= 2;
        menu->timer = 15;
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu->items[menu->cursor[1]]].flags &= ~2;
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu->items[menu->cursor[1]]].flags &= ~0x40;
        menu->script = 0;
        break;
    case 251:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 253:
    case 261:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 255:
    case 257:
    case 259:
    case 263:
    case 265:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 252:
    case 254:
    case 256:
    case 258:
    case 260:
    case 262:
    case 264:
    case 266:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 301:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 303:
    case 307:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 305:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 302:
    case 304:
    case 306:
    case 308:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 351:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 353:
    case 357:
    case 361:
    case 365:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 355:
    case 359:
    case 363:
    case 367:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 352:
    case 354:
    case 356:
    case 358:
    case 360:
    case 362:
    case 364:
    case 366:
    case 368:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 401:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 403:
    case 409:
    case 411:
    case 413:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 405:
    case 407:
    case 415:
    case 417:
    case 419:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 402:
    case 404:
    case 406:
    case 408:
    case 410:
    case 412:
    case 414:
    case 416:
    case 418:
    case 420:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 451:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 453:
    case 463:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 455:
    case 457:
    case 459:
    case 461:
    case 465:
    case 467:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 452:
    case 454:
    case 456:
    case 458:
    case 460:
    case 462:
    case 464:
    case 466:
    case 468:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 501:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 503:
    case 511:
    case 519:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 505:
    case 507:
    case 509:
    case 513:
    case 515:
    case 517:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 502:
    case 504:
    case 506:
    case 508:
    case 510:
    case 512:
    case 514:
    case 516:
    case 520:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 518:
        if (Voice_GetStat(0) == 5) {
            HistGuide_ClipGoto(menu, menu->guest, "fl_out");
            menu->script++;
        } else if (gPad[0].gamePressed & 0x200) {
            HistGuide_ClipGoto(menu, menu->guest, "fl_out");
            menu->script++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 551:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 553:
    case 557:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 555:
    case 559:
    case 561:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 552:
    case 554:
    case 556:
    case 558:
    case 560:
    case 562:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 601:
        menu->voiceLine = 0;
        menu->talker = 1;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 603:
    case 609:
    case 615:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 605:
    case 607:
    case 611:
    case 613:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 602:
    case 604:
    case 606:
    case 608:
    case 610:
    case 612:
    case 614:
    case 616:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 267:
    case 309:
    case 369:
    case 421:
    case 469:
    case 521:
    case 563:
    case 617:
        menu->script = 201;
        break;
    case 651:
        menu->guide = menu->guest;
        (&((MSave * __ptr32 __uptr )gSaveData)->body)->slot[menu->guest].flags |= 0x20;
        menu->script = menu->guest * 50 + 751;
        break;
    case 701:
        menu->script = 0;
        Flash_GotoLabel(&menu->flash[0], "fl_menu_in", 1);
        menu->guest = -1;
        menu->guide = 8;
        menu->voiceLine = menu->cursor[0] + 5;
        menu->talker = 0;
        HistSel_PlayVoice();
        Snd_PlaySe(2, 0xE);
        break;
    case 751:
        menu->voiceLine = 0x1A;
        menu->talker = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 761:
    case 763:
    case 771:
    case 773:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 755:
    case 757:
    case 759:
    case 765:
    case 767:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 752:
    case 756:
    case 758:
    case 760:
    case 762:
    case 764:
    case 766:
    case 768:
    case 772:
    case 774:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 753:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 801:
        menu->voiceLine = 0x14;
        menu->talker = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 809:
    case 811:
    case 819:
    case 821:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 805:
    case 807:
    case 813:
    case 815:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 802:
    case 806:
    case 808:
    case 810:
    case 812:
    case 814:
    case 816:
    case 820:
    case 822:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 803:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 851:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 853:
        menu->talker = 1;
        menu->voiceLine = 0x1D;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 855:
    case 859:
    case 861:
    case 865:
    case 873:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 857:
    case 863:
    case 867:
    case 869:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 854:
    case 856:
    case 858:
    case 860:
    case 862:
    case 864:
    case 866:
    case 868:
    case 870:
    case 874:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 901:
        menu->voiceLine = 0x1E;
        menu->talker = 0;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 909:
    case 913:
    case 917:
    case 919:
    case 921:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 905:
    case 907:
    case 911:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 902:
    case 906:
    case 908:
    case 910:
    case 912:
    case 914:
    case 918:
    case 920:
    case 922:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 903:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 951:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 953:
        menu->talker = 1;
        menu->voiceLine = 0x27;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 955:
    case 959:
    case 967:
    case 971:
    case 975:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 957:
    case 961:
    case 963:
    case 965:
    case 969:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 954:
    case 956:
    case 958:
    case 960:
    case 962:
    case 964:
    case 966:
    case 968:
    case 970:
    case 972:
    case 976:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 1001:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 1003:
        menu->talker = 1;
        menu->voiceLine = 0x1D;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 1005:
    case 1007:
    case 1013:
    case 1021:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1009:
    case 1011:
    case 1015:
    case 1017:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1004:
    case 1006:
    case 1008:
    case 1010:
    case 1012:
    case 1014:
    case 1016:
    case 1018:
    case 1022:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 1051:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 1053:
        menu->talker = 1;
        menu->voiceLine = 0x18;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 1055:
    case 1059:
    case 1065:
    case 1067:
    case 1069:
    case 1071:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1057:
    case 1061:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1054:
    case 1056:
    case 1058:
    case 1060:
    case 1062:
    case 1066:
    case 1068:
    case 1070:
    case 1072:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 1101:
        HistGuide_ClipGoto(menu, menu->guest, "fl_in"); menu->script++; break;
    case 1103:
        menu->talker = 1;
        menu->voiceLine = 0x16;
        HistSel_PlayVoice();
        menu->script++;
        break;
    case 1105:
    case 1109:
    case 1111:
    case 1113:
    case 1119:
        menu->talker = (0); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1107:
    case 1115:
        menu->talker = (1); menu->voiceLine++; HistSel_PlayVoice(); menu->script++; break;
    case 1104:
    case 1106:
    case 1108:
    case 1110:
    case 1112:
    case 1114:
    case 1116:
    case 1120:
        if (Voice_GetStat(0) == 5) { menu->script++; } else if (gPad[0].gamePressed & 0x200) { menu->script++; Snd_PlaySe(1, 1); } break;
    case 769:
    case 817:
    case 871:
    case 915:
    case 973:
    case 1019:
    case 1063:
    case 1117:
        HistGuide_ClipGoto(menu, menu->guest, "fl_out"); menu->script++; break;
    case 754:
    case 770:
    case 804:
    case 818:
    case 852:
    case 872:
    case 904:
    case 916:
    case 952:
    case 974:
    case 1002:
    case 1020:
    case 1052:
    case 1064:
    case 1102:
    case 1118:
        if (menu->flash[0].trig & (4)) { menu->script++; } break;
    case 775:
    case 823:
    case 875:
    case 923:
    case 977:
    case 1023:
    case 1073:
    case 1121:
        menu->script = 701;
        break;
    default:
        Voice_FadeOutStep(0);
        break;
    }
}
