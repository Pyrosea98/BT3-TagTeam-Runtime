# 1 "/src/src/menu/port_screen.c"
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
# 1 "/src/src/menu/port_screen.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/port_screen.c" 2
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
# 3 "/src/src/menu/port_screen.c" 2
# 1 "include/menu/menu_e.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_e.h" 2
# 24 "include/menu/menu_e.h"
typedef struct TsCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} TsCell;
# 46 "include/menu/menu_e.h"
typedef struct TsItemSet {
    u16 id[8];
} TsItemSet;


typedef struct TsMember {
               s32 col;
               s32 row;
               s32 form;
               s32 customCol;
               s32 customRow;
               s32 plate;
               s32 color;
               s32 chara;
               TsItemSet items;
} TsMember;



typedef struct TsTeam {
    TsMember member[5];
} TsTeam;


typedef struct TsProgress {
                u8 unk0[0x14];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                TsTeam team[2];
                s32 players;
                s32 battleType;
                s32 stageCell;
                s32 bgm;
                s32 dpLevel;
} TsProgress;
# 91 "include/menu/menu_e.h"
typedef struct TeamSelSide {
                TsMember member[5];
                s32 chip[2][7];
                s32 flags;
                s32 cur;
                s32 cost;
                s32 memberCount;
                s32 chara;
                s32 state;
                s32 mask;
                s32 unk144[81];
} TeamSelSide;







typedef struct TeamSelStage {
               s32 col;
               s32 row;
               s32 chip[2][6];
               s32 unk38;
               s32 stage;
               s32 state;
               s32 mask;
               s32 unk48;
               s32 bgmCursor;
               s32 bgm;
} TeamSelStage;

typedef struct TeamSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr faceFile[2];
                 MTexRes * __ptr32 __uptr faceRes[2];
                 void * __ptr32 __uptr stageFile;
                 MTexRes * __ptr32 __uptr stageRes[2];
                 u32 * __ptr32 __uptr chipPack;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 u32 * __ptr32 __uptr stagePack;
                 MFlash flash[7];
                 MTexRes * __ptr32 __uptr bg[2];
                 u8 * __ptr32 __uptr tex[49];
                 u8 * __ptr32 __uptr plateTex[2][11];
                 u8 * __ptr32 __uptr sideTex[2][25];
                 u8 * __ptr32 __uptr teamTex[2][13];
                 s32 flags;
                 s32 faceState;
                 s32 stageState;
                 s32 faceSide;
                 s32 stageBuf;
                 s32 timer;
                 s32 help;
                 TeamSelSide sideData[2];
                 TeamSelSide * __ptr32 __uptr side[2];
                 TsMember backup[2];
                 TeamSelStage stageData;
                 TeamSelStage * __ptr32 __uptr stage;
                 s32 masterCount[2];
                 TsCell * __ptr32 __uptr cells[2];
                 s32 cellCount[2];
                 TsCell grid[2][165];
                 s32 customCount[2];
                 TsCell custom[2][14];
                 s32 rows[2];
                 s32 plateCount[2];
                 s32 colorCount[2];
                 s32 players;
                 s32 battleType;
                 s32 dpLevel;
                 s32 dpMax;
                 s32 bgAlpha[2];
                 f32 faceAlpha[2];
                 s32 base;
                 s32 * __ptr32 __uptr stageIds;
                 s32 * __ptr32 __uptr bgmIds;
                 s32 stageCount;
                 s32 bgmCount;
                 s32 faceMask;
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 void * __ptr32 __uptr unk3EA0;
} TeamSel;
# 199 "include/menu/menu_e.h"
extern TeamSel * __ptr32 __uptr gTeamSel;

void TeamSel_SumCost(s32 side, s32 skipCur);
s32 TeamSel_IsCharaFree(s32 side, s32 chara);
s32 TeamSel_FitsDp(s32 side, s32 chara);
void TeamSel_RemoveMember(s32 side, s32 idx);
void TeamSel_SetStageChips(void);
void TeamSel_SetChips(s32 side);
void TeamSel_SetGridFormChips(s32 side);
void TeamSel_SetCustomChips(s32 side);
void TeamSel_SetFormChips(s32 side);
void TeamSel_SetTeamTex(s32 side);
void TeamSel_UpdateFaceLoad(void);
void TeamSel_RequestFace(s32 side);
void TeamSel_UpdateStageLoad(void);
void TeamSel_RequestStage(void);
void TeamSel_ClipGoto(s32 flash, s32 side, s32 kind, char *label);
void TeamSel_Init(s32 section);
void TeamSel_Term(void);
void TeamSel_Draw(void);
# 4 "/src/src/menu/port_screen.c" 2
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
# 5 "/src/src/menu/port_screen.c" 2
# 15 "/src/src/menu/port_screen.c"
extern s32 PortTbo_Run(void);

s32 gPortScreen;





# 1 "include/menu/tbo_art.h" 1
# 31 "include/menu/tbo_art.h"
enum { TBO_BG, TBO_CREST, TBO_HOSTS_MIC_WAVE, TBO_HOSTS_BINOCULARS, TBO_HOSTS_ARMS_CROSSED, TBO_HOSTS_PUZZLED, TBO_HOSTS_CHEER, TBO_HOSTS_THUMBS_UP, TBO_KIT_SEL, TBO_KIT_BAR, TBO_KIT_DIALOG, TBO_KIT_WINDOW, TBO_KIT_GOLD, TBO_KIT_STEEL, TBO_BTN_CROSS, TBO_BTN_SQUARE, TBO_BTN_TRIANGLE, TBO_BTN_LEFTRIGHT, TBO_BTN_CIRCLE, TBO_BTN_START, TBO_ART_COUNT };
# 24 "/src/src/menu/port_screen.c" 2
# 1 "include/menu/tbo_sizes.h" 1





static const u16 sTboSize[TBO_ART_COUNT][3] = {
    {1280, 720, 0},
    {722, 728, 0},
    {727, 710, 0},
    {630, 709, 0},
    {511, 655, 0},
    {636, 698, 0},
    {693, 637, 0},
    {684, 711, 0},
    {1280, 107, 54},
    {1273, 100, 50},
    {1273, 204, 73},
    {465, 224, 49},
    {306, 81, 40},
    {306, 75, 38},
    {256, 256, 0},
    {256, 256, 0},
    {256, 256, 0},
    {422, 256, 0},
    {256, 256, 0},
    {289, 120, 0},
};
# 25 "/src/src/menu/port_screen.c" 2

extern f32 Port_cosf(f32 x);
extern f32 Port_sinf(f32 x);

extern u64 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u64 *end);


u32 Ps_Rgba(s32 r, s32 g, s32 b, s32 a) {
    return (u32)r | ((u32)g << 8) | ((u32)b << 16) | ((u32)a << 24);
}



void Ps_ScreenQuad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();

    p[0] = 4 | (1ULL << 15) | (1ULL << 60);
    p[1] = 0xE;
    p += 2;
    p[0] = 0x01BF000001FF0000ULL;
    p[1] = 0x40;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x4C;
    p[1] = 0x00;
    p += 2;
    p[0] = 4 | (1ULL << 15) | (1ULL << 58) | (2ULL << 60);
    p[1] = 0x51;
    p += 2;
    p[0] = (u64)c0 | (0x3F800000ULL << 32);
    p[1] = (u64)((s32)(x0 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y0 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    p[0] = (u64)c1 | (0x3F800000ULL << 32);
    p[1] = (u64)((s32)(x1 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y1 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    p[0] = (u64)c2 | (0x3F800000ULL << 32);
    p[1] = (u64)((s32)(x2 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y2 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    p[0] = (u64)c3 | (0x3F800000ULL << 32);
    p[1] = (u64)((s32)(x3 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y3 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    Dma_EndDirect(p);
}

void Ps_Copy(char *dst, const char *src, s32 max) {
    s32 i;

    for (i = 0; i < max - 1 && src[i] != 0; i++) {
        dst[i] = src[i];
    }
    dst[i] = 0;
}



void Ps_Cat(char *dst, const char *src, s32 max) {
    s32 n = 0;

    while (n < max - 1 && dst[n] != 0) {
        n++;
    }
    Ps_Copy(dst + n, src, max - n);
}

s32 Ps_Len(const char *s) {
    s32 n = 0;

    while (s[n] != 0) {
        n++;
    }
    return n;
}

s32 Ps_Move(s32 *cur, s32 count) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    s32 was = *cur;

    if (pad->gameRepeat & (0x00000004 | 0x00800000)) {
        *cur = (*cur + 1) % count;
    } else if (pad->gameRepeat & (0x00000008 | 0x01000000)) {
        *cur = (*cur + count - 1) % count;
    }
    if (*cur != was) {
        Snd_PlaySe(1, 0);
    }
    return *cur != was;
}

s32 Ps_Side(void) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    if (pad->gameRepeat & (0x00000002 | 0x00400000)) {
        return 1;
    }
    if (pad->gameRepeat & (0x00000001 | 0x00200000)) {
        return -1;
    }
    return 0;
}

s32 Ps_Wrap(s32 v, s32 lo, s32 hi) {
    return v < lo ? hi : v > hi ? lo : v;
}






extern int Port_PageAspectMilli(void);

static f32 sPsPx, sPsPy, sPsPw = 0x800000p-14f, sPsPh = 0xe00000p-15f;
static s32 sPsAlign;

void Ps_PageSet(void) {
    f32 aspect = (f32)Port_PageAspectMilli() / 0xfa0000p-14f;
    f32 page = 0xaaaaaap-23f;

    if (aspect >= page) {
        sPsPh = 0xe00000p-15f;
        sPsPw = 0x800000p-14f * page / aspect;
    } else {
        sPsPw = 0x800000p-14f;
        sPsPh = 0xe00000p-15f * aspect / page;
    }
    sPsPx = (0x800000p-14f - sPsPw) * 0x800000p-24f;
    sPsPy = (0xe00000p-15f - sPsPh) * 0x800000p-24f;
}


static f32 sPsShift;

void Ps_SetShift(f32 x) {
    sPsShift = x;
}

f32 Ps_X(f32 x) {
    return sPsPx + (x + sPsShift) * sPsPw / 0x800000p-14f;
}



f32 Ps_Left(void) {
    return -sPsPx * 0x800000p-14f / sPsPw;
}

f32 Ps_Y(f32 y) {
    return sPsPy + y * sPsPh / 0xe00000p-15f;
}


u32 Ps_Uv(f32 t) {
    s32 v = (s32)(t * 0x800000p-13f * 0x800000p-19f);

    return v < 0 ? 0 : v > 0x3FFF ? 0x3FFF : (u32)v;
}


void Ps_SpriteScreen(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha) {
    u64 * __ptr32 __uptr p;

    if (alpha <= 0 || x1 <= x0 || y1 <= y0) {
        return;
    }
    if (alpha > 0x80) {
        alpha = 0x80;
    }
    p = Dma_BeginDirect();
    p[0] = 4 | (1ULL << 15) | (1ULL << 60);
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 5;
    p[1] = 0x08;
    p += 2;
    p[0] = 1 | (1ULL << 15) | (1ULL << 58) | (8ULL << 60);
    p[1] = 0x535306E1;
    p += 2;
    p[0] = (u64)(tint & 0xFFFFFF) | ((u64)alpha << 24);
    p[1] = 0;
    p += 2;


    p[0] = 1ULL | (1ULL << 14) | ((u64)0x05 << 20) | (10ULL << 26) | (10ULL << 30) | (1ULL << 34) | ((u64)(id & 0x3FFF) << 37);
    p[1] = 0x156;
    p += 2;
    p[0] = (u64)Ps_Uv(u0) | ((u64)Ps_Uv(v0) << 16);
    p[1] = (u64)((s32)(x0 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y0 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    p[0] = (u64)Ps_Uv(u1) | ((u64)Ps_Uv(v1) << 16);
    p[1] = (u64)((s32)(x1 * 0x800000p-19f) + 0x7000) | ((u64)((s32)(y1 * 0x800000p-19f) + 0x7200) << 16);
    p += 2;
    Dma_EndDirect(p);
}


void Ps_Sprite(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha) {
    ({ __auto_type __r2l1 = (alpha); __auto_type __r2l2 = (tint); __auto_type __r2l3 = (v1); __auto_type __r2l4 = (u1); __auto_type __r2l5 = (v0); __auto_type __r2l6 = (u0); __auto_type __r2l7 = (Ps_Y(y1)); __auto_type __r2l8 = (Ps_X(x1)); __auto_type __r2l9 = (Ps_Y(y0)); __auto_type __r2l10 = (Ps_X(x0)); __auto_type __r2l11 = (id); Ps_SpriteScreen(__r2l11, __r2l10, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
}


f32 Ps_PicW(s32 id) {
    return (f32)sTboSize[id][0];
}

f32 Ps_PicH(s32 id) {
    return (f32)sTboSize[id][1];
}



void Ps_Stand(s32 id, f32 cx, f32 feet, f32 height, s32 alpha) {
    f32 w = height * Ps_PicW(id) / Ps_PicH(id) * 0xdb645ap-24f;

    Ps_Sprite(id, cx - w * 0x800000p-24f, feet - height, cx + w * 0x800000p-24f, feet, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x808080, alpha);
}


void Ps_Icon(s32 id, f32 cx, f32 cy, f32 height, s32 alpha) {
    Ps_Stand(id, cx, cy + height * 0x800000p-24f, height, alpha);
}



void Ps_Pill(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha) {
    f32 w = Ps_PicW(id);
    f32 h = Ps_PicH(id);
    f32 c = (f32)sTboSize[id][2];
    f32 cap = c * (y1 - y0) / h * 0xdb645ap-24f;
    f32 cu = c / w;

    if (cap * 0x800000p-22f > x1 - x0) {
        cap = (x1 - x0) * 0x800000p-24f;
    }
    Ps_Sprite(id, x0, y0, x0 + cap, y1, 0x0p0f, 0x0p0f, cu, 0x800000p-23f, 0x808080, alpha);
    Ps_Sprite(id, x0 + cap, y0, x1 - cap, y1, cu, 0x0p0f, 0x800000p-23f - cu, 0x800000p-23f, 0x808080, alpha);
    Ps_Sprite(id, x1 - cap, y0, x1, y1, 0x800000p-23f - cu, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x808080, alpha);
}




void Ps_Panel(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha) {
    f32 w = Ps_PicW(id);
    f32 h = Ps_PicH(id);
    f32 c = (f32)sTboSize[id][2];
    f32 cy = c * 0xe147aep-26f;
    f32 cx;
    f32 us[4];
    f32 vs[4];
    f32 xs[4];
    f32 ys[4];
    s32 i;
    s32 j;

    if (cy > (y1 - y0) * 0xae147ap-25f) {
        cy = (y1 - y0) * 0xae147ap-25f;
    }
    cx = cy * 0xdb645ap-24f;
    us[0] = 0x0p0f;
    us[1] = c / w;
    us[2] = 0x800000p-23f - c / w;
    us[3] = 0x800000p-23f;
    vs[0] = 0x0p0f;
    vs[1] = c / h;
    vs[2] = 0x800000p-23f - c / h;
    vs[3] = 0x800000p-23f;
    xs[0] = x0;
    xs[1] = x0 + cx;
    xs[2] = x1 - cx;
    xs[3] = x1;
    ys[0] = y0;
    ys[1] = y0 + cy;
    ys[2] = y1 - cy;
    ys[3] = y1;
    for (j = 0; j < 3; j++) {
        for (i = 0; i < 3; i++) {
            Ps_Sprite(id, xs[i], ys[j], xs[i + 1], ys[j + 1], us[i], vs[j], us[i + 1], vs[j + 1], 0x808080, alpha);
        }
    }
}


void Ps_Quad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3) {
    ({ __auto_type __r2l12 = (c3); __auto_type __r2l13 = (c2); __auto_type __r2l14 = (c1); __auto_type __r2l15 = (c0); __auto_type __r2l16 = (Ps_Y(y3)); __auto_type __r2l17 = (Ps_X(x3)); __auto_type __r2l18 = (Ps_Y(y2)); __auto_type __r2l19 = (Ps_X(x2)); __auto_type __r2l20 = (Ps_Y(y1)); __auto_type __r2l21 = (Ps_X(x1)); __auto_type __r2l22 = (Ps_Y(y0)); __auto_type __r2l23 = (Ps_X(x0)); Ps_ScreenQuad(__r2l23, __r2l22, __r2l21, __r2l20, __r2l19, __r2l18, __r2l17, __r2l16, __r2l15, __r2l14, __r2l13, __r2l12); });
}

void Ps_Rect(f32 x0, f32 y0, f32 x1, f32 y1, u32 top, u32 bottom) {
    Ps_Quad(x0, y0, x1, y0, x0, y1, x1, y1, top, top, bottom, bottom);
}




extern int PortTbo_TextId(const char *text, int kind);
extern int PortTbo_TextInfo(int id, int what);
extern int PortTbo_TextMeasure(const char *text, int kind);

void Ps_Align(s32 align) {
    sPsAlign = align;
}


f32 Ps_TextWidth(char *str, f32 scale) {
    return (f32)PortTbo_TextMeasure(str, 0) / 0xfa0000p-14f * 0xdc0000p-19f * scale * 0xfae147p-25f * 0xdb645ap-24f;
}


f32 Ps_TextTop(f32 middle, f32 scale) {
    f32 cell = 0xdc0000p-19f * scale;

    return middle - cell * 0xff7cecp-25f;
}


u32 Ps_Tint(u32 c) {
    return ((c & 0xFF) >> 1) | ((((c >> 8) & 0xFF) >> 1) << 8) | ((((c >> 16) & 0xFF) >> 1) << 16);
}

u32 Ps_Mix(u32 a, u32 b, f32 t) {
    s32 k;
    u32 out = 0;

    for (k = 0; k < 24; k += 8) {
        f32 ca = (f32)((a >> k) & 0xFF);
        f32 cb = (f32)((b >> k) & 0xFF);

        out |= (u32)(ca + (cb - ca) * t) << k;
    }
    return out;
}




void Ps_Line(s32 id, f32 x, f32 base, f32 cap, f32 fit, u32 top, u32 bottom, u32 line, s32 bands, s32 alpha) {
    f32 ky = cap / 0xfa0000p-14f;
    f32 kx = ky * fit * 0xdb645ap-24f;
    f32 x0 = x - (f32)PortTbo_TextInfo(id, 4) * kx;
    f32 x1 = x0 + (f32)PortTbo_TextInfo(id, 1) * kx;
    f32 y0 = base - (f32)PortTbo_TextInfo(id, 3) * ky;
    f32 h = (f32)PortTbo_TextInfo(id, 2) * ky;
    s32 band;

    if (bands == 0) {
        ({ __auto_type __r2l24 = (alpha); __auto_type __r2l25 = (Ps_Tint(line)); __auto_type __r2l26 = (0x800000p-23f); __auto_type __r2l27 = (0x800000p-23f); __auto_type __r2l28 = (0x800000p-24f); __auto_type __r2l29 = (0x0p0f); __auto_type __r2l30 = (y0 + h); __auto_type __r2l31 = (x1); __auto_type __r2l32 = (y0); __auto_type __r2l33 = (x0); __auto_type __r2l34 = (id); Ps_Sprite(__r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24); });
        return;
    }
    for (band = 0; band < bands; band++) {
        f32 t0 = (f32)band / (f32)bands;
        f32 t1 = (f32)(band + 1) / (f32)bands;

        ({ __auto_type __r2l35 = (alpha); __auto_type __r2l36 = (Ps_Tint(Ps_Mix(top, bottom, ((f32)band + 0x800000p-24f) / (f32)bands))); __auto_type __r2l37 = (t1 * 0x800000p-24f); __auto_type __r2l38 = (0x800000p-23f); __auto_type __r2l39 = (t0 * 0x800000p-24f); __auto_type __r2l40 = (0x0p0f); __auto_type __r2l41 = (y0 + h * t1); __auto_type __r2l42 = (x1); __auto_type __r2l43 = (y0 + h * t0); __auto_type __r2l44 = (x0); __auto_type __r2l45 = (id); Ps_Sprite(__r2l45, __r2l44, __r2l43, __r2l42, __r2l41, __r2l40, __r2l39, __r2l38, __r2l37, __r2l36, __r2l35); });
    }
}



void Ps_TextEx(f32 x, f32 y, char *str, f32 scale, f32 width, u32 top, u32 bottom, u32 line) {
    f32 cell = 0xdc0000p-19f * scale;
    f32 cap = cell * 0xfae147p-25f;
    f32 fit = 0x800000p-23f;
    f32 w;
    s32 alpha = (s32)((top >> 24) & 0xFF);
    s32 id;

    if (str[0] == 0 || (id = PortTbo_TextId(str, 0)) < 0) {
        return;
    }
    w = (f32)PortTbo_TextInfo(id, 0) / 0xfa0000p-14f * cap * 0xdb645ap-24f;
    if (width > 0x0p0f && w > width) {
        fit = width / w;
        if (fit < 0x999999p-24f) {
            fit = 0x999999p-24f;
        }
        w *= fit;
    }
    if (sPsAlign == 1) {
        x -= w * 0x800000p-24f;
    } else if (sPsAlign == 2) {
        x -= w;
    }
    Ps_Line(id, x, y + cell * 0xbe76c8p-24f, cap, fit, top, bottom, line, 0, alpha);
    Ps_Line(id, x, y + cell * 0xbe76c8p-24f, cap, fit, top, bottom, line, 3, alpha);
}



void Ps_Heading(f32 x, f32 y, char *str, f32 scale, f32 width, s32 alpha) {
    f32 cell = 0xdc0000p-19f * scale;
    f32 cap = cell * 0xfae147p-25f;
    f32 ky = cap / 0xfa0000p-14f;
    f32 kx;
    f32 fit = 0x800000p-23f;
    f32 w;
    f32 x0;
    f32 y0;
    s32 id;

    if (str[0] == 0 || (id = PortTbo_TextId(str, 2)) < 0) {
        return;
    }
    w = (f32)PortTbo_TextInfo(id, 0) / 0xfa0000p-14f * cap * 0xdb645ap-24f;
    if (width > 0x0p0f && w > width) {
        fit = width / w;
        if (fit < 0x999999p-24f) {
            fit = 0x999999p-24f;
        }
        w *= fit;
    }
    if (sPsAlign == 1) {
        x -= w * 0x800000p-24f;
    } else if (sPsAlign == 2) {
        x -= w;
    }
    kx = ky * fit * 0xdb645ap-24f;
    x0 = x - (f32)PortTbo_TextInfo(id, 4) * kx;
    y0 = y + cell * 0xbe76c8p-24f - (f32)PortTbo_TextInfo(id, 3) * ky;
    ({ __auto_type __r2l46 = (alpha); __auto_type __r2l47 = (Ps_Tint(0xFFFFFF)); __auto_type __r2l48 = (0x800000p-23f); __auto_type __r2l49 = (0x800000p-23f); __auto_type __r2l50 = (0x0p0f); __auto_type __r2l51 = (0x0p0f); __auto_type __r2l52 = (y0 + (f32)PortTbo_TextInfo(id, 2) * ky); __auto_type __r2l53 = (x0 + (f32)PortTbo_TextInfo(id, 1) * kx); __auto_type __r2l54 = (y0); __auto_type __r2l55 = (x0); __auto_type __r2l56 = (id); Ps_Sprite(__r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47, __r2l46); });
}




f32 Ps_MsgWidth(char *str, f32 scale) {
    return (f32)PortTbo_TextMeasure(str, 1) / 0xfa0000p-14f * 0xb80000p-20f * scale * 0xdb645ap-24f;
}

void Ps_Msg(f32 x, f32 y, char *str, f32 scale, s32 alpha) {
    s32 id;

    if (str[0] == 0 || (id = PortTbo_TextId(str, 1)) < 0) {
        return;
    }
    ({ __auto_type __r2l57 = (alpha); __auto_type __r2l58 = (Ps_Rgba(16, 20, 40, 255)); __auto_type __r2l59 = (0x800000p-23f); __auto_type __r2l60 = (0xb80000p-20f * scale); __auto_type __r2l61 = (y + 0x920000p-19f * scale); __auto_type __r2l62 = (x); __auto_type __r2l63 = (id); Ps_Line(__r2l63, __r2l62, __r2l61, __r2l60, __r2l59, 0, 0, __r2l58, 0, __r2l57); });
    ({ __auto_type __r2l64 = (alpha); __auto_type __r2l65 = (Ps_Rgba(255, 255, 255, 255)); __auto_type __r2l66 = (Ps_Rgba(255, 255, 255, 255)); __auto_type __r2l67 = (0x800000p-23f); __auto_type __r2l68 = (0xb80000p-20f * scale); __auto_type __r2l69 = (y + 0x920000p-19f * scale); __auto_type __r2l70 = (x); __auto_type __r2l71 = (id); Ps_Line(__r2l71, __r2l70, __r2l69, __r2l68, __r2l67, __r2l66, __r2l65, 0, 1, __r2l64); });
}



s32 Ps_ButtonPic(s32 kind) {
    switch (kind) {
    case 1:
        return TBO_BTN_SQUARE;
    case 2:
        return TBO_BTN_TRIANGLE;
    case 3:
        return TBO_BTN_LEFTRIGHT;
    case 4:
        return TBO_BTN_CIRCLE;
    case 7:
        return TBO_BTN_START;
    }
    return TBO_BTN_CROSS;
}

f32 Ps_ButtonW(s32 kind, f32 size) {
    s32 id = Ps_ButtonPic(kind);

    return size * Ps_PicW(id) / Ps_PicH(id) * 0xdb645ap-24f;
}

void Ps_Button(s32 kind, f32 cx, f32 cy, f32 size) {
    ({ __auto_type __r2l72 = (size); __auto_type __r2l73 = (cy); __auto_type __r2l74 = (cx); __auto_type __r2l75 = (Ps_ButtonPic(kind)); Ps_Icon(__r2l75, __r2l74, __r2l73, __r2l72, 0x80); });
}



static s32 sPsPromptKind[6];
static char * __ptr32 __uptr sPsPromptLabel[6];
static s32 sPsPromptCount;

void Ps_PromptsClear(void) {
    sPsPromptCount = 0;
}

void Ps_Prompt(s32 kind, char *label) {
    if (sPsPromptCount < 6) {
        sPsPromptKind[sPsPromptCount] = kind;
        sPsPromptLabel[sPsPromptCount++] = label;
    }
}

f32 Ps_PromptX(s32 k) {
    f32 x = 0xeb0000p-15f;
    s32 i;

    for (i = sPsPromptCount - 1; i >= k; i--) {
        x -= Ps_MsgWidth(sPsPromptLabel[i], 0x800000p-23f) + Ps_ButtonW(sPsPromptKind[i], 0x980000p-19f) + 0x800000p-19f;
    }
    return x;
}

void Ps_PromptsDraw(void) {
    s32 k;

    for (k = 0; k < sPsPromptCount; k++) {
        f32 bw = Ps_ButtonW(sPsPromptKind[k], 0x980000p-19f);
        f32 x = Ps_PromptX(k);

        Ps_Button(sPsPromptKind[k], x + bw * 0x800000p-24f, 0xd48000p-15f, 0x980000p-19f);
        Ps_Msg(x + bw + 0xa00000p-21f, 0xce4000p-15f, sPsPromptLabel[k], 0x800000p-23f, 0x80);
    }
}

void Ps_Text(f32 x, f32 y, char *s, f32 scale, f32 width, s32 style) {
    switch (style) {
    case 1:
        ({ __auto_type __r2l76 = (Ps_Rgba(0x5C, 0x24, 0x08, 0x80)); __auto_type __r2l77 = (Ps_Rgba(0xFF, 0x94, 0x30, 0x80)); __auto_type __r2l78 = (Ps_Rgba(0xFF, 0xEC, 0xB8, 0x80)); __auto_type __r2l79 = (width); __auto_type __r2l80 = (scale); __auto_type __r2l81 = (s); __auto_type __r2l82 = (y); __auto_type __r2l83 = (x); Ps_TextEx(__r2l83, __r2l82, __r2l81, __r2l80, __r2l79, __r2l78, __r2l77, __r2l76); });
        break;
    case 2:
        ({ __auto_type __r2l84 = (Ps_Rgba(0x40, 0x14, 0x64, 0x80)); __auto_type __r2l85 = (Ps_Rgba(0xE4, 0xD8, 0xFF, 0x80)); __auto_type __r2l86 = (Ps_Rgba(0xFF, 0xFF, 0xFF, 0x80)); __auto_type __r2l87 = (width); __auto_type __r2l88 = (scale); __auto_type __r2l89 = (s); __auto_type __r2l90 = (y); __auto_type __r2l91 = (x); Ps_TextEx(__r2l91, __r2l90, __r2l89, __r2l88, __r2l87, __r2l86, __r2l85, __r2l84); });
        break;
    case 3:
        ({ __auto_type __r2l92 = (Ps_Rgba(0x08, 0x28, 0x50, 0x80)); __auto_type __r2l93 = (Ps_Rgba(0x70, 0xE0, 0xFF, 0x80)); __auto_type __r2l94 = (Ps_Rgba(0xD0, 0xFC, 0xFF, 0x80)); __auto_type __r2l95 = (width); __auto_type __r2l96 = (scale); __auto_type __r2l97 = (s); __auto_type __r2l98 = (y); __auto_type __r2l99 = (x); Ps_TextEx(__r2l99, __r2l98, __r2l97, __r2l96, __r2l95, __r2l94, __r2l93, __r2l92); });
        break;
    case 4:
        ({ __auto_type __r2l100 = (Ps_Rgba(0x30, 0x30, 0x44, 0x80)); __auto_type __r2l101 = (Ps_Rgba(0x98, 0x98, 0xAC, 0x80)); __auto_type __r2l102 = (Ps_Rgba(0xC8, 0xC8, 0xD4, 0x80)); __auto_type __r2l103 = (width); __auto_type __r2l104 = (scale); __auto_type __r2l105 = (s); __auto_type __r2l106 = (y); __auto_type __r2l107 = (x); Ps_TextEx(__r2l107, __r2l106, __r2l105, __r2l104, __r2l103, __r2l102, __r2l101, __r2l100); });
        break;
    case 5:
        ({ __auto_type __r2l108 = (Ps_Rgba(0x08, 0x40, 0x10, 0x80)); __auto_type __r2l109 = (Ps_Rgba(0x60, 0xE8, 0x50, 0x80)); __auto_type __r2l110 = (Ps_Rgba(0xD8, 0xFF, 0xC0, 0x80)); __auto_type __r2l111 = (width); __auto_type __r2l112 = (scale); __auto_type __r2l113 = (s); __auto_type __r2l114 = (y); __auto_type __r2l115 = (x); Ps_TextEx(__r2l115, __r2l114, __r2l113, __r2l112, __r2l111, __r2l110, __r2l109, __r2l108); });
        break;
    default:
        ({ __auto_type __r2l116 = (Ps_Rgba(0x40, 0x14, 0x64, 0x80)); __auto_type __r2l117 = (Ps_Rgba(0xE4, 0xD8, 0xFF, 0x80)); __auto_type __r2l118 = (Ps_Rgba(0xFF, 0xFF, 0xFF, 0x80)); __auto_type __r2l119 = (width); __auto_type __r2l120 = (scale); __auto_type __r2l121 = (s); __auto_type __r2l122 = (y); __auto_type __r2l123 = (x); Ps_TextEx(__r2l123, __r2l122, __r2l121, __r2l120, __r2l119, __r2l118, __r2l117, __r2l116); });
        break;
    }
}


void Ps_Disc(f32 cx, f32 cy, f32 r, u32 mid, u32 edge) {
    s32 k;
    f32 rx = r * 0xdb645ap-24f;

    for (k = 0; k < 32; k++) {
        f32 a0 = (f32)k * 0xc90fdap-21f / 0x800000p-18f;
        f32 a1 = (f32)(k + 1) * 0xc90fdap-21f / 0x800000p-18f;

        ({ __auto_type __r2l124 = (edge); __auto_type __r2l125 = (edge); __auto_type __r2l126 = (mid); __auto_type __r2l127 = (mid); __auto_type __r2l128 = (cy + Port_sinf(a1) * r); __auto_type __r2l129 = (cx + Port_cosf(a1) * rx); __auto_type __r2l130 = (cy + Port_sinf(a0) * r); __auto_type __r2l131 = (cx + Port_cosf(a0) * rx); __auto_type __r2l132 = (cy); __auto_type __r2l133 = (cx); __auto_type __r2l134 = (cy); __auto_type __r2l135 = (cx); Ps_Quad(__r2l135, __r2l134, __r2l133, __r2l132, __r2l131, __r2l130, __r2l129, __r2l128, __r2l127, __r2l126, __r2l125, __r2l124); });
    }
}



s32 PortScreen_Main(void) {
    s32 screen = gPortScreen;
    s32 result = 0;

    gPortScreen = PORT_SCREEN_NONE;
    if (gMenuArc5 == 0) {
        gMenuArc5 = File_LoadSync(gProgress->baseFile, 0, 0);
    }
    switch (screen) {
    case PORT_SCREEN_TBO:
        Bgm_Play(0x10B16 + 2);
        result = PortTbo_Run();
        Adx_StopAll();
        gProgress->mode = result ? 45 : 4;
        break;
    default:
        gProgress->mode = 4;
        break;
    }
    return result;
}
