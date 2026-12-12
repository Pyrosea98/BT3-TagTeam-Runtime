# 1 "/src/src/menu/port_tbo.c"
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
# 1 "/src/src/menu/port_tbo.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/port_tbo.c" 2
# 1 "include/menu/menu_e.h" 1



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
# 3 "/src/src/menu/port_tbo.c" 2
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
# 4 "/src/src/menu/port_tbo.c" 2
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
# 5 "/src/src/menu/port_tbo.c" 2
# 28 "/src/src/menu/port_tbo.c"
extern void PortTbo_TextMode(int on);
extern int PortTbo_TextRead(void);
extern void PortTbo_Copy(const char *text);
extern void PortTbo_Paste(void);




extern void MsgWin_SetText(void *text);
extern void IconWin_PortHideWords(void);
extern void MsgWin_PortDrawString(u16 *str);
extern s32 MsgWin_PortLineRoom(s32 right);
extern void MsgWin_PortSameTop(void);
extern s32 Font_GetWidth(u16 *str);


static void Port_EscQuit(s32 on) {
    (void)on;
}
static s32 Port_EscTake(void) {
    return 0;
}


static const char * __ptr32 __uptr const sTbNames[] = {
    "Goku (Early)",
    "Goku (Med)",
    "Goku (Med) Super Saiyan",
    "Goku (End)",
    "Goku (End) Super Saiyan",
    "Goku (End) Super Saiyan 2",
    "Goku (End) Super Saiyan 3",
    "Goku (GT)",
    "Goku (GT) Super Saiyan",
    "Goku (GT) Super Saiyan 3",
    "Goku (GT) Super Saiyan 4",
    "Kid Goku",
    "Great Ape",
    "Kid Gohan",
    "Teen Gohan",
    "Teen Gohan Super Saiyan",
    "Teen Gohan Super Saiyan 2",
    "Gohan",
    "Gohan Super Saiyan",
    "Gohan Super Saiyan 2",
    "Great Saiyaman",
    "Ultimate Gohan",
    "Piccolo (Early)",
    "Piccolo (End)",
    "Nail",
    "Krillin",
    "Yamcha",
    "Tien",
    "Chiaotzu",
    "Vegeta (Scouter)",
    "Vegeta (Scouter) Great Ape",
    "Vegeta",
    "Vegeta Super Saiyan",
    "Super Vegeta",
    "Vegeta (2nd Form)",
    "Vegeta (2nd Form) Super Saiyan",
    "Vegeta (2nd Form) Super Saiyan 2",
    "Majin Vegeta",
    "Vegeta (2nd Form) Super Saiyan 4",
    "Trunks (Sword)",
    "Trunks (Sword) Super Saiyan",
    "Trunks",
    "Trunks Super Saiyan",
    "Super Trunks",
    "Kid Trunks",
    "Kid Trunks Super Saiyan",
    "Goten",
    "Goten Super Saiyan",
    "Gotenks",
    "Gotenks Super Saiyan",
    "Gotenks Super Saiyan 3",
    "Vegito",
    "Super Vegito",
    "Super Gogeta",
    "Gogeta Super Saiyan 4",
    "Mr Satan",
    "Videl",
    "Great Saiyaman 2",
    "Supreme Kai",
    "Kibito Kai",
    "Yajirobe",
    "Paikuhan",
    "Tapion",
    "Pan",
    "Uub",
    "Majuub",
    "Master Roshi",
    "Master Roshi Full Power",
    "Grandpa Gohan",
    "Namu",
    "Hatchan",
    "King Vegeta",
    "King Vegeta Great Ape",
    "Bardock",
    "Bardock Great Ape",
    "Celipa",
    "Celipa Great Ape",
    "Raditz",
    "Raditz Great Ape",
    "Saibamen",
    "Nappa",
    "Nappa Great Ape",
    "Zarbon",
    "Zarbon Transformed",
    "Dodoria",
    "Cui",
    "Ginyu",
    "Recoome",
    "Burter",
    "Jeice",
    "Guldo",
    "Frieza 1st Form",
    "Frieza 2nd Form",
    "Frieza 3rd Form",
    "Frieza Final Form",
    "Frieza 100% Power",
    "Mecha Frieza",
    "King Cold",
    "Appule",
    "Frieza Soldier",
    "Android 16",
    "Android 17",
    "Android 18",
    "Android 19",
    "Android 2",
    "Cell 1st Form",
    "Cell 2nd Form",
    "Perfect Cell",
    "Super Perfect Cell",
    "Cell Jr",
    "Babidi",
    "Dabura",
    "Majin Buu",
    "Evil Buu",
    "Super Buu",
    "Super Buu Gotenks Absorbed",
    "Super Buu Gohan Absorbed",
    "Kid Buu",
    "Garlic Jr",
    "Super Garlic Jr",
    "Wheelo",
    "Turles",
    "Turles Great Ape",
    "Slug",
    "Slug Giant",
    "Sauza",
    "Cooler",
    "Cooler Final Form",
    "Metal Cooler",
    "Android 13",
    "Android 13 Fusion",
    "Broly",
    "Broly Super Saiyan",
    "Broly Legendary Super Saiyan",
    "Zangya",
    "Bojack",
    "Bojack 100% Power",
    "Janemba",
    "Super Janemba",
    "Hildegarn",
    "Baby Vegeta",
    "Super Baby 1",
    "Super Baby 2",
    "Super Baby Great Ape",
    "Super 17",
    "Nuova Shenron",
    "Shin Shenron",
    "Omega Shenron",
    "Taopaipai",
    "Cyborg Tao",
    "General Blue",
    "Akuman",
    "Pilaf Machine",
    "Pilaf Machine Fusion",
    "Tambourine",
    "Demon King Piccolo",
    "Arale",
    "Chichi",
    "Spopovich",
    "Future Gohan",
    "Future Gohan Super Saiyan",
};
# 1 "include/menu/tbo_art.h" 1
# 31 "include/menu/tbo_art.h"
enum { TBO_BG, TBO_CREST, TBO_HOSTS_MIC_WAVE, TBO_HOSTS_BINOCULARS, TBO_HOSTS_ARMS_CROSSED, TBO_HOSTS_PUZZLED, TBO_HOSTS_CHEER, TBO_HOSTS_THUMBS_UP, TBO_KIT_SEL, TBO_KIT_BAR, TBO_KIT_DIALOG, TBO_KIT_WINDOW, TBO_KIT_GOLD, TBO_KIT_STEEL, TBO_BTN_CROSS, TBO_BTN_SQUARE, TBO_BTN_TRIANGLE, TBO_BTN_LEFTRIGHT, TBO_BTN_CIRCLE, TBO_BTN_START, TBO_ART_COUNT };
# 216 "/src/src/menu/port_tbo.c" 2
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
# 217 "/src/src/menu/port_tbo.c" 2


extern void Job_Run(void);
extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 arg);
extern void Dma_Flush(void);
extern void Dma_ResetBuffers(void);
extern void File_Stub264D90(void);
extern void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_Update(void);
extern void ColorFade_Draw(void);
extern s32 ColorFade_IsInDone(void);
extern s32 ColorFade_IsOutDone(void);
extern s32 sceGsSyncPath(s32 mode, u16 timeout);


extern void Port_NetOptions(int rollback, int delay);
extern void Port_NetRulesSet(int type, int dp, int time);
extern const char *Port_NetNameGet(void);
extern void Port_NetNameSave(const char *name);
extern int Port_LobbyStartCode(int host, const char *code);
extern int Port_LobbyPoll(void);
extern void Port_LobbyCancel(void);
extern void Port_LobbyLaunch(void);
extern int Port_NetSessionsEnded(void);
extern const char *Port_LobbyCode(void);
extern const char *Port_LobbyError(void);
extern int Port_LobbyOther(void);
extern void Port_LobbyBackground(int on);
extern int Port_LobbyInBackground(void);
extern int Port_RollCan(void);
extern int Port_LobbyStartQuick(int queue);
extern void Port_LobbyQueuesAsk(void);
extern int Port_LobbyQueueWaiting(int queue);
extern void Port_NetSpeedSet(int percent);
extern int Port_NetSpeedStandard(void);
extern void Port_NetNameSet(const char *name);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead, void *unk);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, void *items);
extern void BattleSetup_Finish(void);
extern int Port_DataFingerprint(unsigned long long *out);
extern int Port_DataFingerprintOriginal(void);
extern const char *Port_DataFingerprintText(void);
extern int Port_Setting(const char *name, int def);
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
# 310 "/src/src/menu/port_tbo.c"
typedef struct TboScreen {
    s32 frames;
    s32 mode;
    s32 modeT;
    s32 leaving;
    s32 train;
    s32 note;
    char noteLine[96];
    s32 hubCur;
    f32 hubY;

    s32 battle;
    s32 time;
    s32 delay;
    s32 roll;
    s32 crCur;
    s32 prCur;

    char code[6 + 1];
    s32 codeLen;
    s32 keyCol;
    s32 keyRow;

    s32 host;
    s32 waitFrom;
    s32 found;
    s32 ended;
    s32 waitBack;

    s32 queue;
    s32 qkCur;
    s32 asked;

    s32 spMe;
    s32 spFoe;
    s32 spCur;
    s32 blockBack;
    s32 typing;
    s32 lower;

    char typed[20];
    s32 typedLen;
} TboScreen;

static TboScreen * __ptr32 __uptr sTb;
static s32 sTbBgKind;
static s32 sTbBgQueue;
static s32 sTbBgFrames;
s32 gPortTboSpar;
static char sTbBgCode[6 + 1];
static f32 Tb_Beat(s32 period);

static char * __ptr32 __uptr sTbHubName[9] = {"Quick Match", "Ranked Match", "Create Room", "Join Room", "Friends", "Tournament", "Replays", "Leaderboard", "Profile"};
static const s32 sTbHubReady[9] = {1, 0, 1, 1, 0, 0, 0, 0, 1};
static char * __ptr32 __uptr sTbHubSay[9] = {
    "Fight whoever is searching right now! No time limit, and you can train while you wait.",
    "Fights that move your rank, season by season. That one is coming soon!",
    "Open a room with your own rules, then give your rival its code. No port forwarding needed!",
    "Got a room code from your rival? Type it in and jump right into their room!",
    "Your rivals, who is online, and invites. That one is coming soon!",
    "The Tenkaichi Budokai itself: brackets of 4 to 16 players. That one is coming soon!",
    "Your last matches, saved to watch again. That one is coming soon!",
    "The strongest in the world, among your friends, and with each fighter. Coming soon!",
    "The name your rivals see.",
};
static char * __ptr32 __uptr sTbTime[5] = {"60 SECONDS", "90 SECONDS", "180 SECONDS", "240 SECONDS", "NO LIMIT"};
static char sTbKeys[4][9 + 1] = {"ABCDEFGHI", "JKLMNOPQR", "STUVWXYZ0", "123456789"};


static f32 Tb_Beat(s32 period) {
    s32 k = sTb->frames % period;

    return (f32)(k * 2 < period ? k * 2 : (period - k) * 2) / (f32)period;
}

static f32 Tb_In(s32 delay) {
    f32 t = (f32)(sTb->modeT - delay) / 0x800000p-19f;

    if (t < 0x0p0f) {
        t = 0x0p0f;
    }
    if (t > 0x800000p-23f) {
        t = 0x800000p-23f;
    }
    t = 0x800000p-23f - t;
    return 0x800000p-23f - t * t * t;
}

static void Tb_Note(char *line) {
    Ps_Copy(sTb->noteLine, line, 96);
    sTb->note = 150;
}

static void Tb_SetMode(s32 mode) {
    sTb->typing = mode == 2 || mode == 5;
    PortTbo_TextMode(sTb->typing);
    if (sTb->mode != mode) {
        sTb->modeT = 0;
    }
    sTb->mode = mode;
}

static void Tb_SaveChoices(void) {
    Port_SettingSave("tbo_battle", sTb->battle);
    Port_SettingSave("tbo_time", sTb->time);
    Port_SettingSave("net_delay2", sTb->delay);
    Port_SettingSave("net_rollback2", sTb->roll);
    Port_SettingsWrite();
}

static void Tb_LoadChoices(void) {
    sTb->battle = Port_Setting("tbo_battle", 0);
    sTb->time = Port_Setting("tbo_time", 3);
    sTb->delay = Port_Setting("net_delay2", -1);
    sTb->roll = Port_RollCan() ? Port_Setting("net_rollback2", 8) : 0;
    if (sTb->battle < 0 || sTb->battle > 1) {
        sTb->battle = 0;
    }
    if (sTb->time < 0 || sTb->time > 4) {
        sTb->time = 3;
    }
    if (sTb->delay < -1 || sTb->delay > 6) {
        sTb->delay = -1;
    }
    if (sTb->roll < 0 || sTb->roll > 8) {
        sTb->roll = 8;
    }
    sTb->roll &= ~1;
    sTb->queue = Port_Setting("tbo_queue", 0) == 1;
    sTb->spMe = Port_Setting("tbo_spar_me", 0);
    sTb->spFoe = Port_Setting("tbo_spar_foe", 31);
    if (sTb->spMe < 0 || sTb->spMe >= 161) {
        sTb->spMe = 0;
    }
    if (sTb->spFoe < 0 || sTb->spFoe >= 161) {
        sTb->spFoe = 31;
    }
}

static void Tb_DelayText(char *out, s32 delay) {
    if (delay < 0) {
        sprintf(out, "AUTOMATIC");
    } else {
        sprintf(out, "%d FRAME", (int)delay);
        if (delay != 1) {
            Ps_Cat(out, "S", 32);
        }
    }
}

static void Tb_RollText(char *out, s32 roll) {
    if (!Port_RollCan()) {
        sprintf(out, "NOT ON THIS PC");
    } else if (roll <= 0) {
        sprintf(out, "OFF");
    } else {
        sprintf(out, "UP TO %d FRAMES", (int)roll);
    }
}






static s32 Tb_Vanilla(void) {
    s32 state = Port_DataFingerprint(0);

    if (state == 0) {
        Tb_Note("CHECKING YOUR GAME DATA AGAINST THE DISC... TRY AGAIN IN A MOMENT");
        return 0;
    }
    if (state == 1 && Port_DataFingerprintOriginal() == 1) {
        return 1;
    }
    sTb->blockBack = sTb->mode;
    Snd_PlaySe(1, 2);
    Tb_SetMode(8);
    return 0;
}

static void Tb_BlockUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    Ps_Prompt(0, "Back");
    if (live && (pad->gamePressed & (0x00000200 | 0x00000100 | 0x00000400))) {
        Snd_PlaySe(1, 2);
        Tb_SetMode(sTb->blockBack);
    }
}


static void Tb_BeginSearch(s32 host) {
    s32 state;

    if (!Tb_Vanilla()) {
        return;
    }
    if (host) {
        Port_NetOptions(sTb->roll, sTb->delay < 0 ? -2 : sTb->delay);
        Port_NetRulesSet(sTb->battle, 0, sTb->time);
        Tb_SaveChoices();
    } else {
        Port_NetOptions(-1, -1);
    }
    Port_NetNameGet();
    state = Port_LobbyStartCode(host, host ? "" : sTb->code);
    if (state < 0) {
        Tb_Note("THE NETWORK COULD NOT BE OPENED ON THIS PC");
        return;
    }
    sTb->host = host;
    sTb->waitFrom = sTb->frames;
    sTb->found = 0;
    sTb->waitBack = sTb->mode;
    Tb_SetMode(3);
}



static s32 Tb_SearchNews(void) {
    s32 state;



    if (sTb->found && Port_NetSessionsEnded() != sTb->ended) {
        sTb->found = 0;
        Tb_SetMode(0);
        return 1;
    }
    state = sTb->found ? 2 : Port_LobbyPoll();
    if (state == 2 && !sTb->found) {
        sTb->found = 1;
        sTb->ended = Port_NetSessionsEnded();
        Snd_PlaySe(1, 1);
        Tb_SetMode(3);
        Port_LobbyLaunch();
        return 1;
    }
    if (state <= 0 && !sTb->found) {
        if (state == -3) {
            Tb_Note((char * __ptr32 __uptr )Port_LobbyError());
        } else if (state == -4) {
            Tb_Note("THE TWO GAMES COULD NOT REACH EACH OTHER, EVEN THROUGH THE RELAY");
        } else if (state < 0) {
            Tb_Note("THE ROOM COULD NOT BE OPENED");
        }
        Port_LobbyCancel();
        Tb_SetMode(sTb->waitBack == 3 || sTb->waitBack == 7 ? 0 : sTb->waitBack);
        return 1;
    }
    return sTb->found;
}

static void Tb_WaitUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    if (!sTb->found) {
        if (sTb->host == 1 && Port_LobbyCode()[0] != 0) {
            Ps_Prompt(0, "Copy Code");
        }
        Ps_Prompt(1, "Train While Waiting");
        Ps_Prompt(4, "Cancel");
    }
    if (Tb_SearchNews()) {
        return;
    }
    if (!live || sTb->found) {
        return;
    }
    if ((pad->gamePressed & 0x00000200) && sTb->host == 1 && Port_LobbyCode()[0] != 0) {
        PortTbo_Copy(Port_LobbyCode());
        Snd_PlaySe(1, 1);
        Tb_Note("COPIED: PASTE THE CODE TO YOUR RIVAL");
    } else if (pad->gamePressed & 0x00000800) {
        Snd_PlaySe(1, 1);
        sTb->spCur = 2;
        Tb_SetMode(7);
    } else if (pad->gamePressed & (0x00000100 | 0x00000400)) {
        Snd_PlaySe(1, 2);
        Port_LobbyCancel();
        Tb_SetMode(sTb->waitBack == 3 ? 0 : sTb->waitBack);
    }
}


static char *Tb_Fighter(s32 chara) {
    static char name[161][48];
    static u8 got[161];

    if (chara < 0 || chara >= 161) {
        return "-";
    }
    if (!got[chara]) {

        if (chara < (s32)(sizeof(sTbNames) / sizeof(sTbNames[0]))) {
            Ps_Copy(name[chara], sTbNames[chara], 48);
        } else {
            Ps_Copy(name[chara], "?", 48);
        }
        got[chara] = 1;
    }
    return name[chara];
}

static void Tb_SparUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    s32 * __ptr32 __uptr who;

    Ps_Prompt(3, "Change");
    Ps_Prompt(0, sTb->spCur == 2 ? "Start Training" : "Next");
    Ps_Prompt(2, "Back");
    if (Tb_SearchNews()) {
        return;
    }
    if (!live) {
        return;
    }
    Ps_Move(&sTb->spCur, 3);
    who = sTb->spCur == 0 ? &sTb->spMe : sTb->spCur == 1 ? &sTb->spFoe : 0;
    if (who != 0) {
        s32 step = Ps_Side();

        if (pad->gameRepeat & 0x00010000) {
            step = 10;
        } else if (pad->gameRepeat & 0x00004000) {
            step = -10;
        }
        if (step != 0) {
            *who = (*who + step + 161 * 4) % 161;
            Snd_PlaySe(1, 0);
        }
    }
    if (pad->gamePressed & (0x00000200 | 0x00001000)) {
        if (sTb->spCur == 2 || (pad->gamePressed & 0x00001000)) {
            Snd_PlaySe(1, 1);
            Port_SettingSave("tbo_spar_me", sTb->spMe);
            Port_SettingSave("tbo_spar_foe", sTb->spFoe);
            Port_SettingsWrite();
            Port_LobbyBackground(1);
            sTbBgKind = sTb->host;
            sTbBgQueue = sTb->queue;
            sTbBgFrames = sTb->frames - sTb->waitFrom;
            Ps_Copy(sTbBgCode, sTb->code, 6 + 1);
            sTb->train = 1;
            sTb->leaving = 1;
            ColorFade_StartOut(0, 0, 0, 0x14);
        } else {
            Snd_PlaySe(1, 0);
            sTb->spCur++;
        }
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        Tb_SetMode(3);
    }
}


static void Tb_QuickStart(void) {
    s32 state;

    if (!Tb_Vanilla()) {
        return;
    }
    Port_NetSpeedSet(Port_NetSpeedStandard());
    Port_NetRulesSet(sTb->queue, 0, 4);
    ({ __auto_type __r2l1 = (Port_RollCan() ? 8 : 0); Port_NetOptions(__r2l1, -2); });
    Port_NetNameSet(Port_NetNameGet());
    Port_SettingSave("tbo_queue", sTb->queue);
    Port_SettingsWrite();
    state = Port_LobbyStartQuick(sTb->queue);
    if (state < 0) {
        Tb_Note("THE NETWORK COULD NOT BE OPENED ON THIS PC");
        return;
    }
    sTb->host = 2;
    sTb->waitFrom = sTb->frames;
    sTb->found = 0;
    sTb->waitBack = 6;
    Tb_SetMode(3);
}

static void Tb_QuickUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    Ps_Prompt(3, "Change");
    Ps_Prompt(0, sTb->qkCur == 1 ? "Search" : "Next");
    Ps_Prompt(2, "Back");
    if (sTb->frames - sTb->asked > 1800) {
        sTb->asked = sTb->frames;
        Port_LobbyQueuesAsk();
    }
    if (!live) {
        return;
    }
    Ps_Move(&sTb->qkCur, 2);
    if (sTb->qkCur == 0 && Ps_Side() != 0) {
        sTb->queue = !sTb->queue;
        Snd_PlaySe(1, 0);
    }
    if (pad->gamePressed & (0x00000200 | 0x00001000)) {
        if (sTb->qkCur == 1 || (pad->gamePressed & 0x00001000)) {
            Snd_PlaySe(1, 1);
            Tb_QuickStart();
        } else {
            Snd_PlaySe(1, 0);
            sTb->qkCur = 1;
        }
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        Tb_SetMode(0);
    }
}


static void Tb_HubUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    Ps_Prompt(0, "Enter");
    Ps_Prompt(2, "Back");
    if (!live) {
        return;
    }
    Ps_Move(&sTb->hubCur, 9);
    if (pad->gamePressed & 0x00000200) {
        switch (sTb->hubCur) {
        case 0:
            Snd_PlaySe(1, 1);
            sTb->qkCur = 1;
            sTb->asked = sTb->frames - 100000;
            Tb_SetMode(6);
            break;
        case 2:
            Snd_PlaySe(1, 1);
            sTb->crCur = 4;
            Tb_SetMode(1);
            break;
        case 3:
            Snd_PlaySe(1, 1);
            sTb->code[0] = 0;
            sTb->codeLen = 0;
            sTb->keyCol = 0;
            sTb->keyRow = 0;
            Tb_SetMode(2);
            break;
        case 8:
            Snd_PlaySe(1, 1);
            sTb->prCur = 0;
            Tb_SetMode(4);
            break;
        default:
            Snd_PlaySe(1, 2);
            Tb_Note("NOT OPEN YET: IT NEEDS MORE FROM THE MATCHMAKING SERVICE THAN ROOM CODES");
            break;
        }
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        sTb->leaving = 1;
        ColorFade_StartOut(0, 0, 0, 0x14);
    }
}


static void Tb_CreateUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    s32 side;

    Ps_Prompt(3, "Change");
    Ps_Prompt(0, sTb->crCur == 4 ? "Open Room" : "Next");
    Ps_Prompt(2, "Back");
    if (!live) {
        return;
    }
    Ps_Move(&sTb->crCur, 5);
    side = Ps_Side();
    if (side != 0) {
        switch (sTb->crCur) {
        case 0:
            sTb->battle = !sTb->battle;
            break;
        case 1:
            sTb->time = Ps_Wrap(sTb->time + side, 0, 4);
            break;
        case 2:
            sTb->delay = Ps_Wrap(sTb->delay + side, -1, 6);
            break;
        case 3:
            if (Port_RollCan()) {
                sTb->roll = Ps_Wrap(sTb->roll + side * 2, 0, 8);
            }
            break;
        }
        if (sTb->crCur != 4) {
            Snd_PlaySe(1, 0);
        }
    }
    if (pad->gamePressed & (0x00000200 | 0x00001000)) {
        if (sTb->crCur == 4 || (pad->gamePressed & 0x00001000)) {
            Snd_PlaySe(1, 1);
            Tb_BeginSearch(1);
        } else {
            Snd_PlaySe(1, 0);
            sTb->crCur++;
        }
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        Tb_SaveChoices();
        Tb_SetMode(0);
    }
}




typedef struct TbKeyBtn {
    char * __ptr32 __uptr label;
    s32 c0;
    s32 c1;
    s32 act;
} TbKeyBtn;






static const TbKeyBtn sTbJoinBtn[3] = {{"DELETE", 0, 2, 1}, {"PASTE", 3, 5, 5}, {"JOIN", 6, 8, 2}};
static const TbKeyBtn sTbNameBtn[4] = {{"Aa", 0, 1, 3}, {"SPACE", 2, 4, 4}, {"DELETE", 5, 6, 1}, {"DONE", 7, 8, 2}};

static char sTbNameKeys[2][5][9 + 1] = {{"ABCDEFGHI", "JKLMNOPQR", "STUVWXYZ0", "123456789", "-_.!?#&*+"},
                                                     {"abcdefghi", "jklmnopqr", "stuvwxyz0", "123456789", "-_.!?#&*+"}};

static s32 Tb_BtnAt(const TbKeyBtn *b, s32 nb, s32 col) {
    s32 k;

    for (k = 0; k < nb; k++) {
        if (col >= b[k].c0 && col <= b[k].c1) {
            return k;
        }
    }
    return 0;
}


static s32 Tb_PadUpdate(s32 rows, char (* __ptr32 __uptr keys)[9 + 1], const TbKeyBtn *b, s32 nb) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    if (sTb->keyRow == rows) {
        s32 k = Tb_BtnAt(b, nb, sTb->keyCol);

        if (pad->gameRepeat & (0x00000002 | 0x00400000)) {
            sTb->keyCol = b[(k + 1) % nb].c0;
            Snd_PlaySe(1, 0);
        } else if (pad->gameRepeat & (0x00000001 | 0x00200000)) {
            sTb->keyCol = b[(k + nb - 1) % nb].c0;
            Snd_PlaySe(1, 0);
        }
    } else if (pad->gameRepeat & (0x00000002 | 0x00400000)) {
        sTb->keyCol = (sTb->keyCol + 1) % 9;
        Snd_PlaySe(1, 0);
    } else if (pad->gameRepeat & (0x00000001 | 0x00200000)) {
        sTb->keyCol = (sTb->keyCol + 9 - 1) % 9;
        Snd_PlaySe(1, 0);
    }
    if (pad->gameRepeat & (0x00000004 | 0x00800000)) {
        sTb->keyRow = (sTb->keyRow + 1) % (rows + 1);
        Snd_PlaySe(1, 0);
    } else if (pad->gameRepeat & (0x00000008 | 0x01000000)) {
        sTb->keyRow = (sTb->keyRow + rows) % (rows + 1);
        Snd_PlaySe(1, 0);
    }
    if (sTb->keyRow == rows) {
        sTb->keyCol = b[Tb_BtnAt(b, nb, sTb->keyCol)].c0;
    }
    if (pad->gamePressed & 0x00000200) {
        return sTb->keyRow < rows ? (u8)keys[sTb->keyRow][sTb->keyCol] : -b[Tb_BtnAt(b, nb, sTb->keyCol)].act;
    }
    return 0;
}


static void Tb_Keypad(f32 x, f32 y, s32 rows, char (* __ptr32 __uptr keys)[9 + 1], const TbKeyBtn *b, s32 nb) {
    char one[2] = {0, 0};
    s32 r;
    s32 c;
    s32 k;
    f32 by = y + 0x880000p-18f * (f32)rows + 0x800000p-21f;

    for (r = 0; r < rows; r++) {
        for (c = 0; c < 9; c++) {
            f32 kx = x + 0x900000p-18f * (f32)c;
            f32 ky = y + 0x880000p-18f * (f32)r;
            s32 on = r == sTb->keyRow && c == sTb->keyCol;

            if (on) {
                Ps_Pill(TBO_KIT_SEL, kx - 0x800000p-22f, ky - 0x800000p-22f, kx + 0x880000p-18f, ky + 0xf00000p-19f, 0x80);
            } else {
                Ps_Pill(TBO_KIT_BAR, kx, ky, kx + 0x800000p-18f, ky + 0xe00000p-19f, 0x80);
            }
            one[0] = keys[r][c];
            Ps_Align(1);
            ({ __auto_type __r2l2 = (on ? 1 : 0); __auto_type __r2l3 = (0x0p0f); __auto_type __r2l4 = (0xb851ebp-24f); __auto_type __r2l5 = (one); __auto_type __r2l6 = (Ps_TextTop(ky + 0xe00000p-20f, 0xb851ebp-24f)); __auto_type __r2l7 = (kx + 0x800000p-19f); Ps_Text(__r2l7, __r2l6, __r2l5, __r2l4, __r2l3, __r2l2); });
            Ps_Align(0);
        }
    }
    for (k = 0; k < nb; k++) {
        f32 x0 = x + 0x900000p-18f * (f32)b[k].c0;
        f32 x1 = x + 0x900000p-18f * (f32)b[k].c1 + 0x800000p-18f;
        s32 on = sTb->keyRow == rows && sTb->keyCol >= b[k].c0 && sTb->keyCol <= b[k].c1;


        Ps_Pill(on ? TBO_KIT_SEL : TBO_KIT_BAR, x0, by, x1, by + 0xe00000p-19f, 0x80);
        Ps_Align(1);
        ({ __auto_type __r2l8 = (on ? 1 : 0); __auto_type __r2l9 = (x1 - x0 - 0xc00000p-20f); __auto_type __r2l10 = (0x999999p-24f); __auto_type __r2l11 = (b[k].label); __auto_type __r2l12 = (Ps_TextTop(by + 0xe00000p-20f, 0x999999p-24f)); __auto_type __r2l13 = ((x0 + x1) * 0x800000p-24f); Ps_Text(__r2l13, __r2l12, __r2l11, __r2l10, __r2l9, __r2l8); });
        Ps_Align(0);
    }
}


static void Tb_CodeAdd(s32 c) {
    if (c >= 'a' && c <= 'z') {
        c -= 'a' - 'A';
    }
    if (((c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')) && sTb->codeLen < 6) {
        sTb->code[sTb->codeLen++] = (char)c;
        sTb->code[sTb->codeLen] = 0;
        Snd_PlaySe(1, 0);
    }
}

static void Tb_CodeBack(void) {
    if (sTb->codeLen > 0) {
        sTb->code[--sTb->codeLen] = 0;
        Snd_PlaySe(1, 2);
    }
}

static void Tb_JoinTry(void) {
    if (sTb->codeLen == 6) {
        Snd_PlaySe(1, 1);
        Tb_BeginSearch(0);
    } else {
        Snd_PlaySe(1, 2);
        Tb_Note("A ROOM CODE HAS SIX LETTERS AND NUMBERS");
    }
}

static void Tb_JoinUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    s32 c;

    Ps_Prompt(0, "Enter");
    Ps_Prompt(1, "Delete");
    Ps_Prompt(2, "Back");
    if (!live) {
        return;
    }
    while (sTb->typing && (c = PortTbo_TextRead()) != 0) {
        if (c == 13) {
            Tb_JoinTry();
            return;
        } else if (c == 27) {
            Snd_PlaySe(1, 2);
            Tb_SetMode(0);
            return;
        } else if (c == 8) {
            Tb_CodeBack();
        } else {
            Tb_CodeAdd(c);
            if (sTb->codeLen == 6) {
                sTb->keyRow = 4;
                sTb->keyCol = sTbJoinBtn[2].c0;
            }
        }
    }
    c = Tb_PadUpdate(4, sTbKeys, sTbJoinBtn, 3);
    if (c > 0) {
        Tb_CodeAdd(c);
        if (sTb->codeLen == 6) {
            sTb->keyRow = 4;
            sTb->keyCol = sTbJoinBtn[2].c0;
        }
    } else if (c == -5) {
        sTb->codeLen = 0;
        sTb->code[0] = 0;
        Snd_PlaySe(1, 1);
        PortTbo_Paste();
    } else if (c == -1) {
        Tb_CodeBack();
    } else if (c == -2 || (pad->gamePressed & 0x00001000)) {
        Tb_JoinTry();
    } else if (pad->gamePressed & 0x00000800) {
        Tb_CodeBack();
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        Tb_SetMode(0);
    }
}


static void Tb_ProfileUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];

    Ps_Prompt(0, "Type Name");
    Ps_Prompt(2, "Back");
    if (!live) {
        return;
    }
    Ps_Move(&sTb->prCur, 1);
    if ((pad->gamePressed & 0x00000200) && sTb->prCur == 0) {
        Snd_PlaySe(1, 1);
        ({ __auto_type __r2l14 = (Port_NetNameGet()); __auto_type __r2l15 = (sTb->typed); Ps_Copy(__r2l15, __r2l14, 20); });
        sTb->typedLen = Ps_Len(sTb->typed);
        Tb_SetMode(5);
        sTb->keyRow = 0;
        sTb->keyCol = 0;
    } else if (pad->gamePressed & 0x00000400) {
        Snd_PlaySe(1, 2);
        Tb_SaveChoices();
        Tb_SetMode(0);
    }
}



static s32 Tb_NameKey(s32 c) {
    s32 r;
    s32 k;

    if (c == ' ') {
        return 1;
    }
    for (r = 0; r < 5; r++) {
        for (k = 0; k < 9; k++) {
            if (sTbNameKeys[0][r][k] == c || sTbNameKeys[1][r][k] == c) {
                return 1;
            }
        }
    }
    return 0;
}

static void Tb_NameAdd(s32 c) {
    if (Tb_NameKey(c) && sTb->typedLen < 16) {
        sTb->typed[sTb->typedLen++] = (char)c;
        sTb->typed[sTb->typedLen] = 0;
        Snd_PlaySe(1, 0);
    }
}

static void Tb_NameBack(void) {
    if (sTb->typedLen > 0) {
        sTb->typed[--sTb->typedLen] = 0;
        Snd_PlaySe(1, 2);
    }
}

static void Tb_NameUpdate(s32 live) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    s32 c;
    s32 done = 0;

    Ps_Prompt(0, "Enter");
    Ps_Prompt(1, "Delete");
    Ps_Prompt(2, "Cancel");
    if (!live) {
        return;
    }
    while (sTb->typing && (c = PortTbo_TextRead()) != 0) {
        if (c == 13) {
            done = 1;
        } else if (c == 27) {
            done = -1;
            break;
        } else if (c == 8) {
            Tb_NameBack();
        } else {
            Tb_NameAdd(c);
        }
    }
    if (!done) {
        c = Tb_PadUpdate(5, sTbNameKeys[sTb->lower], sTbNameBtn, 4);
        if (c > 0) {
            Tb_NameAdd(c);
        } else if (c == -4) {
            Tb_NameAdd(' ');
        } else if (c == -3) {
            sTb->lower = !sTb->lower;
            Snd_PlaySe(1, 0);
        } else if (c == -1 || (pad->gamePressed & 0x00000800)) {
            Tb_NameBack();
        } else if (c == -2 || (pad->gamePressed & 0x00001000)) {
            done = 1;
        } else if (pad->gamePressed & 0x00000400) {
            done = -1;
        }
    }
    if (done == 1) {
        while (sTb->typedLen > 0 && sTb->typed[sTb->typedLen - 1] == ' ') {
            sTb->typed[--sTb->typedLen] = 0;
        }
        if (sTb->typedLen > 0) {
            Port_NetNameSave(sTb->typed);
            Tb_Note("SAVED: YOUR RIVALS WILL SEE THIS NAME");
        }
        Snd_PlaySe(1, 1);
        Tb_SetMode(4);
    } else if (done == -1) {
        Snd_PlaySe(1, 2);
        Tb_SetMode(4);
    }
}
# 1130 "/src/src/menu/port_tbo.c"
static f32 Tb_TitleLeft(void) {
    f32 l = Ps_Left() + 0xc00000p-21f;

    return l > (-0xf00000p-19f) ? l : (-0xf00000p-19f);
}


static void Tb_Backdrop(void) {
    f32 aspect = (f32)Port_PageAspectMilli() / 0xfa0000p-14f;
    f32 pic = Ps_PicW(TBO_BG) / Ps_PicH(TBO_BG);
    f32 u = aspect < pic ? aspect / pic : 0x800000p-23f;
    f32 v = aspect < pic ? 0x800000p-23f : pic / aspect;

    Ps_SpriteScreen(TBO_BG, 0x0p0f, 0x0p0f, 0x800000p-14f, 0xe00000p-15f, 0x800000p-24f - u * 0x800000p-24f, 0x800000p-24f - v * 0x800000p-24f, 0x800000p-24f + u * 0x800000p-24f, 0x800000p-24f + v * 0x800000p-24f, 0x808080, 0x80);
}






static void Tb_Hosts(s32 pose, f32 cx, f32 feet, f32 height) {
    if (feet >= 0x960000p-15f) {
        height *= 0x999999p-23f;
        feet = 0xa30000p-15f + height * 0x800000p-24f;
    }
    ({ __auto_type __r2l16 = (height); __auto_type __r2l17 = (feet + 0x800000p-22f * Tb_Beat(90) - 0x800000p-23f); __auto_type __r2l18 = (cx); __auto_type __r2l19 = (pose); Ps_Stand(__r2l19, __r2l18, __r2l17, __r2l16, 0x80); });
}


static void Tb_Radar(f32 cx, f32 cy, f32 r) {
    f32 rx = r * 0xdb645ap-24f;
    f32 sweep = (f32)sTb->frames * 0xf5c28fp-28f;
    s32 k;

    ({ __auto_type __r2l20 = (Ps_Rgba(0x70, 0x78, 0x88, 0x80)); __auto_type __r2l21 = (Ps_Rgba(0xD8, 0xDC, 0xE4, 0x80)); __auto_type __r2l22 = (r + 0xa00000p-20f); __auto_type __r2l23 = (cy); __auto_type __r2l24 = (cx); Ps_Disc(__r2l24, __r2l23, __r2l22, __r2l21, __r2l20); });
    ({ __auto_type __r2l25 = (Ps_Rgba(0x10, 0x18, 0x14, 0x80)); __auto_type __r2l26 = (Ps_Rgba(0x20, 0x30, 0x28, 0x80)); __auto_type __r2l27 = (r + 0xc00000p-22f); __auto_type __r2l28 = (cy); __auto_type __r2l29 = (cx); Ps_Disc(__r2l29, __r2l28, __r2l27, __r2l26, __r2l25); });
    ({ __auto_type __r2l30 = (Ps_Rgba(0x10, 0x60, 0x28, 0x80)); __auto_type __r2l31 = (Ps_Rgba(0x40, 0xC8, 0x60, 0x80)); __auto_type __r2l32 = (r); __auto_type __r2l33 = (cy); __auto_type __r2l34 = (cx); Ps_Disc(__r2l34, __r2l33, __r2l32, __r2l31, __r2l30); });
    for (k = -3; k <= 3; k++) {
        f32 t = (f32)k / 0xe00000p-22f;
        f32 half = Port_sqrtf(0x800000p-23f - t * t);

        ({ __auto_type __r2l35 = (Ps_Rgba(0x90, 0xFF, 0xA0, 0x50)); __auto_type __r2l36 = (Ps_Rgba(0x90, 0xFF, 0xA0, 0x50)); __auto_type __r2l37 = (cy + half * r); __auto_type __r2l38 = (cx + t * rx + 0x999999p-24f); __auto_type __r2l39 = (cy - half * r); __auto_type __r2l40 = (cx + t * rx - 0x999999p-24f); Ps_Rect(__r2l40, __r2l39, __r2l38, __r2l37, __r2l36, __r2l35); });
        ({ __auto_type __r2l41 = (Ps_Rgba(0x90, 0xFF, 0xA0, 0x50)); __auto_type __r2l42 = (Ps_Rgba(0x90, 0xFF, 0xA0, 0x50)); __auto_type __r2l43 = (cy + t * r + 0x999999p-24f); __auto_type __r2l44 = (cx + half * rx); __auto_type __r2l45 = (cy + t * r - 0x999999p-24f); __auto_type __r2l46 = (cx - half * rx); Ps_Rect(__r2l46, __r2l45, __r2l44, __r2l43, __r2l42, __r2l41); });
    }
    for (k = 0; k < 10; k++) {
        f32 a0 = sweep - (f32)(k + 1) * 0x8f5c28p-27f;
        f32 a1 = sweep - (f32)k * 0x8f5c28p-27f;
        s32 al = 0x60 - k * 6;

        ({ __auto_type __r2l47 = (Ps_Rgba(0xD0, 0xFF, 0xC0, al / 2)); __auto_type __r2l48 = (Ps_Rgba(0xD0, 0xFF, 0xC0, al / 2)); __auto_type __r2l49 = (Ps_Rgba(0xD0, 0xFF, 0xC0, al)); __auto_type __r2l50 = (Ps_Rgba(0xD0, 0xFF, 0xC0, al)); __auto_type __r2l51 = (cy + Port_sinf(a1) * r); __auto_type __r2l52 = (cx + Port_cosf(a1) * rx); __auto_type __r2l53 = (cy + Port_sinf(a0) * r); __auto_type __r2l54 = (cx + Port_cosf(a0) * rx); __auto_type __r2l55 = (cy); __auto_type __r2l56 = (cx); __auto_type __r2l57 = (cy); __auto_type __r2l58 = (cx); Ps_Quad(__r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47); });
    }
    {
        static const f32 ball[5][2] = {{0xb33333p-25f, (-0xccccccp-25f)}, {(-0x800000p-24f), 0xccccccp-26f}, {0x999999p-26f, 0x8cccccp-24f}, {(-0xccccccp-26f), (-0xa66666p-24f)}, {0x9eb851p-24f, 0x800000p-25f}};

        for (k = 0; k < 5; k++) {
            f32 bx = cx + ball[k][0] * rx;
            f32 by = cy + ball[k][1] * r;
            s32 al = ((sTb->frames + k * 17) / 20) % 3 == 0 ? 0x40 : 0x80;

            ({ __auto_type __r2l59 = (Ps_Rgba(0xFF, 0xA0, 0x20, al)); __auto_type __r2l60 = (Ps_Rgba(0xFF, 0xF8, 0x80, al)); __auto_type __r2l61 = (0x800000p-21f); __auto_type __r2l62 = (by); __auto_type __r2l63 = (bx); Ps_Disc(__r2l63, __r2l62, __r2l61, __r2l60, __r2l59); });
        }
    }
    ({ __auto_type __r2l64 = (Ps_Rgba(0xA0, 0x10, 0x10, 0x80)); __auto_type __r2l65 = (Ps_Rgba(0xFF, 0x50, 0x40, 0x80)); __auto_type __r2l66 = (0xc00000p-22f); __auto_type __r2l67 = (cy); __auto_type __r2l68 = (cx); Ps_Disc(__r2l68, __r2l67, __r2l66, __r2l65, __r2l64); });
}

static f32 Tb_HubRowY(s32 i) {
    return 0x880000p-17f + 0xdc0000p-19f * (f32)i;
}

static f32 Tb_HubRowEnd(s32 i) {
    return 0x870000p-15f - 0xe00000p-21f * (f32)i;
}

static void Tb_DrawHub(void) {
    s32 i;
    f32 slide = (0x800000p-23f - Tb_In(0)) * (-0xa00000p-16f);
    f32 target = Tb_HubRowY(sTb->hubCur);

    Tb_Hosts(TBO_HOSTS_MIC_WAVE, 0xc60000p-15f - slide * 0x999999p-24f, 0xaf0000p-15f, 0x830000p-15f);
    sTb->hubY += (target - sTb->hubY) * 0xb33333p-25f;
    for (i = 0; i < 9; i++) {
        f32 y = Tb_HubRowY(i);
        f32 x1 = Tb_HubRowEnd(i) + slide;

        if (i != sTb->hubCur) {
            Ps_Pill(TBO_KIT_BAR, (-0xf00000p-19f) + slide, y, x1, y + 0xc00000p-19f, sTbHubReady[i] ? 0x80 : 0x60);
        }
    }
    ({ __auto_type __r2l69 = (sTb->hubY + 0xd80000p-19f); __auto_type __r2l70 = (Tb_HubRowEnd(sTb->hubCur) + 0xb00000p-19f + slide); __auto_type __r2l71 = (sTb->hubY - 0xc00000p-22f); __auto_type __r2l72 = ((-0xf00000p-19f) + slide); __auto_type __r2l73 = (TBO_KIT_SEL); Ps_Pill(__r2l73, __r2l72, __r2l71, __r2l70, __r2l69, 0x80); });
    for (i = 0; i < 9; i++) {
        if (!sTbHubReady[i]) {
            ({ __auto_type __r2l74 = (Tb_HubRowY(i) + 0x980000p-19f); __auto_type __r2l75 = (Tb_HubRowEnd(i) - 0xc00000p-21f + slide + (i == sTb->hubCur ? 0x900000p-19f : 0x0p0f)); __auto_type __r2l76 = (Tb_HubRowY(i) + 0xa00000p-21f); __auto_type __r2l77 = (Tb_HubRowEnd(i) - 0xb80000p-18f + slide + (i == sTb->hubCur ? 0x900000p-19f : 0x0p0f)); __auto_type __r2l78 = (TBO_KIT_STEEL); Ps_Pill(__r2l78, __r2l77, __r2l76, __r2l75, __r2l74, 0x80); });
        }
    }
}

static void Tb_DrawHubText(void) {
    s32 i;
    f32 slide = (0x800000p-23f - Tb_In(0)) * (-0xa00000p-16f);

    for (i = 0; i < 9; i++) {
        f32 y = Tb_HubRowY(i);


        if (i == sTb->hubCur) {
            ({ __auto_type __r2l79 = (0x0p0f); __auto_type __r2l80 = (0xd70a3dp-24f); __auto_type __r2l81 = (sTbHubName[i]); __auto_type __r2l82 = (Ps_TextTop(sTb->hubY + 0xc00000p-20f, 0xd70a3dp-24f)); __auto_type __r2l83 = (0x900000p-18f + slide); Ps_Text(__r2l83, __r2l82, __r2l81, __r2l80, __r2l79, 1); });
        } else {
            ({ __auto_type __r2l84 = (sTbHubReady[i] ? 0 : 4); __auto_type __r2l85 = (0x0p0f); __auto_type __r2l86 = (0xb33333p-24f); __auto_type __r2l87 = (sTbHubName[i]); __auto_type __r2l88 = (Ps_TextTop(y + 0xc00000p-20f, 0xb33333p-24f)); __auto_type __r2l89 = (0x900000p-18f + slide); Ps_Text(__r2l89, __r2l88, __r2l87, __r2l86, __r2l85, __r2l84); });
        }
        if (!sTbHubReady[i]) {
            Ps_Align(1);
            ({ __auto_type __r2l162 = (0x0p0f); __auto_type __r2l163 = (0xd70a3dp-25f); __auto_type __r2l164 = ("SOON"); __auto_type __r2l165 = (({ __auto_type __r2l90 = (0xd70a3dp-25f); __auto_type __r2l91 = (Tb_HubRowY(i) + 0xc00000p-20f); Ps_TextTop(__r2l91, __r2l90); })); __auto_type __r2l166 = (Tb_HubRowEnd(i) - 0xd00000p-19f + slide + (i == sTb->hubCur ? 0x900000p-19f : 0x0p0f)); Ps_Text(__r2l166, __r2l165, __r2l164, __r2l163, __r2l162, 4); });
            Ps_Align(0);
        }
    }
}


static void Tb_DrawRows(s32 count, s32 cur, f32 y0) {
    s32 i;

    Ps_Panel(TBO_KIT_WINDOW, 0xe00000p-20f, y0 - 0xe00000p-20f, 0x960000p-15f, y0 + 0x880000p-18f * (f32)count + 0xc00000p-21f, 0x80);
    for (i = 0; i < count; i++) {
        f32 y = y0 + 0x880000p-18f * (f32)i;

        if (i == cur) {
            Ps_Pill(TBO_KIT_SEL, 0xa00000p-19f, y - 0x800000p-22f, 0x930000p-15f, y + 0xe00000p-19f, 0x80);
            Ps_Button(3, 0x8b0000p-15f, y + 0xd00000p-20f, 0xa00000p-19f);
        } else {
            Ps_Pill(TBO_KIT_BAR, 0xc00000p-19f, y, 0x910000p-15f, y + 0xd00000p-19f, 0x80);
        }
    }
}

static void Tb_DrawCreate(void) {
    Tb_Hosts(TBO_HOSTS_ARMS_CROSSED, 0xcc0000p-15f, 0xaf0000p-15f, 0xfa0000p-16f);
    Tb_DrawRows(5, sTb->crCur, 0xc80000p-17f);
}

static void Tb_DrawCreateText(void) {
    static char value[5][32];
    static char * __ptr32 __uptr label[5] = {"Battle", "Time Limit", "Input Delay", "Rollback", "Open Room"};
    s32 i;

    sprintf(value[0], sTb->battle ? "TEAMS (UP TO 5)" : "ONE ON ONE");
    Ps_Copy(value[1], sTbTime[sTb->time], 32);
    Tb_DelayText(value[2], sTb->delay);
    Tb_RollText(value[3], sTb->roll);
    value[4][0] = 0;
    Ps_Align(1);
    ({ __auto_type __r2l92 = (0x0p0f); __auto_type __r2l93 = (0x8f5c28p-24f); __auto_type __r2l94 = ("ROOM SETTINGS"); __auto_type __r2l95 = (Ps_TextTop(0xa00000p-17f, 0x8f5c28p-24f)); __auto_type __r2l96 = (0x9d0000p-16f); Ps_Text(__r2l96, __r2l95, __r2l94, __r2l93, __r2l92, 2); });
    Ps_Align(0);
    for (i = 0; i < 5; i++) {
        f32 y = 0xc80000p-17f + 0x880000p-18f * (f32)i;

        ({ __auto_type __r2l97 = (i == sTb->crCur ? 1 : 0); __auto_type __r2l98 = (0xf00000p-17f); __auto_type __r2l99 = (0xa8f5c2p-24f); __auto_type __r2l100 = (label[i]); __auto_type __r2l101 = (Ps_TextTop(y + 0xd00000p-20f, 0xa8f5c2p-24f)); __auto_type __r2l102 = (0x900000p-18f); Ps_Text(__r2l102, __r2l101, __r2l100, __r2l99, __r2l98, __r2l97); });
        Ps_Align(2);
        ({ __auto_type __r2l103 = (0x820000p-16f); __auto_type __r2l104 = (0x8a3d70p-24f); __auto_type __r2l105 = (value[i]); __auto_type __r2l106 = (Ps_TextTop(y + 0xd00000p-20f, 0x8a3d70p-24f)); __auto_type __r2l107 = (0x850000p-15f); Ps_Text(__r2l107, __r2l106, __r2l105, __r2l104, __r2l103, 3); });
        Ps_Align(0);
    }
}

static void Tb_DrawJoin(void) {
    s32 c;

    Tb_Hosts(TBO_HOSTS_PUZZLED, 0xd80000p-15f, 0xaf0000p-15f, 0xc80000p-16f);
    for (c = 0; c < 6; c++) {
        f32 x = 0x880000p-18f + 0xc80000p-18f * (f32)c;

        Ps_Pill(c == sTb->codeLen ? TBO_KIT_SEL : TBO_KIT_BAR, x, 0x980000p-17f, x + 0xb00000p-18f, 0xe80000p-17f, 0x80);
    }
    Ps_Panel(TBO_KIT_WINDOW, 0xe00000p-20f, 0xfc0000p-17f, 0xb00000p-15f, 0xa50000p-15f, 0x80);
}

static void Tb_DrawJoinText(void) {
    char one[2] = {0, 0};
    s32 c;

    Ps_Align(1);
    for (c = 0; c < 6; c++) {
        f32 x = 0xe00000p-18f + 0xc80000p-18f * (f32)c;

        one[0] = c < sTb->codeLen ? sTb->code[c] : (c == sTb->codeLen && (sTb->frames / 16) & 1 ? '_' : ' ');
        Ps_Text(x, 0xa20000p-17f, one, 0x800000p-23f, 0x0p0f, c < sTb->codeLen ? 3 : 0);
    }
    Ps_Align(0);
    Tb_Keypad(0xc00000p-19f, 0x8a0000p-16f, 4, sTbKeys, sTbJoinBtn, 3);
}

static void Tb_DrawWait(void) {
    if (sTb->found) {
        Tb_Hosts(TBO_HOSTS_CHEER, 0xd50000p-15f, 0xaf0000p-15f, 0xb40000p-16f);
    } else {
        Tb_Hosts(TBO_HOSTS_BINOCULARS, 0xd90000p-15f, 0xaf0000p-15f, 0xd20000p-16f);
    }
    Tb_Radar(0x840000p-15f, 0xbc0000p-16f, 0xa00000p-17f);
    Ps_Panel(TBO_KIT_WINDOW, 0xa00000p-20f, 0xa80000p-17f, 0xb40000p-16f, 0xf60000p-16f, 0x80);
    Ps_Panel(TBO_KIT_WINDOW, 0xb00000p-16f, 0x920000p-15f, 0xae0000p-15f, 0xa40000p-15f, 0x80);
}

static void Tb_DrawWaitText(void) {
    static char line[96];
    s32 secs = (sTb->frames - sTb->waitFrom) / 60;
    const char * __ptr32 __uptr code = Port_LobbyCode();

    if (sTb->host == 2) {
        s32 n = Port_LobbyQueueWaiting(sTb->queue);

        Ps_Text(0xb00000p-19f, 0xbc0000p-17f, "QUICK MATCH", 0x8f5c28p-24f, 0x0p0f, 0);
        Ps_Align(1);
        Ps_Text(0xbe0000p-17f, 0xf80000p-17f, sTb->queue ? "TEAMS" : "ONE ON ONE", 0xdc28f5p-24f, 0x9c0000p-16f, 1);
        Ps_Align(0);
        Ps_Text(0xb00000p-19f, 0xac0000p-16f, "THE SERVICE PAIRS YOU", 0xeb851ep-25f, 0x960000p-16f, 0);
        Ps_Text(0xb00000p-19f, 0xbe0000p-16f, "WITH THE NEXT RIVAL", 0xeb851ep-25f, 0x960000p-16f, 0);
        if (n > 0) {
            sprintf(line, "%d IN THIS QUEUE", (int)n);
            Ps_Text(0xb00000p-19f, 0xd60000p-16f, line, 0xd70a3dp-25f, 0x960000p-16f, 5);
        }
    } else if (sTb->host) {
        Ps_Text(0xb00000p-19f, 0xbc0000p-17f, "ROOM CODE", 0x8f5c28p-24f, 0x0p0f, 0);
        Ps_Align(1);
        if (code[0] != 0) {
            Ps_Text(0xbe0000p-17f, 0xf00000p-17f, (char * __ptr32 __uptr )code, 0x999999p-23f, 0x9c0000p-16f, 0);
        } else {
            Ps_Text(0xbe0000p-17f, 0x820000p-16f, "GETTING A CODE...", 0x800000p-24f, 0x9c0000p-16f, 0);
        }
        Ps_Align(0);
        Ps_Text(0xb00000p-19f, 0xac0000p-16f, code[0] != 0 ? "GIVE THIS CODE TO" : "ASKING THE", 0xeb851ep-25f, 0x960000p-16f, 0);
        Ps_Text(0xb00000p-19f, 0xbe0000p-16f, code[0] != 0 ? "YOUR RIVAL" : "MATCHMAKING SERVICE", 0xeb851ep-25f, 0x960000p-16f, 0);
        if (Port_LobbyOther()) {
            Ps_Text(0xb00000p-19f, 0xd60000p-16f, "ANOTHER VERSION TRIED", 0xd70a3dp-25f, 0x960000p-16f, 3);
        }
    } else {
        Ps_Text(0xb00000p-19f, 0xbc0000p-17f, "JOINING ROOM", 0x8f5c28p-24f, 0x0p0f, 0);
        Ps_Align(1);
        Ps_Text(0xbe0000p-17f, 0xf00000p-17f, sTb->code, 0x999999p-23f, 0x9c0000p-16f, 0);
        Ps_Align(0);
        Ps_Text(0xb00000p-19f, 0xac0000p-16f, "LOOKING FOR", 0xeb851ep-25f, 0x960000p-16f, 0);
        Ps_Text(0xb00000p-19f, 0xbe0000p-16f, "THE HOST...", 0xeb851ep-25f, 0x960000p-16f, 0);
    }
    Ps_Align(1);
    if (sTb->found) {
        Ps_Text(0x830000p-15f, 0x970000p-15f, "YOUR RIVAL IS HERE!", 0x8f5c28p-24f, 0xa40000p-16f, 5);
    } else {
        sprintf(line, "SEARCHING...  %d:%02d", (int)(secs / 60), (int)(secs % 60));
        Ps_Text(0x830000p-15f, 0x970000p-15f, line, 0x851eb8p-24f, 0xa40000p-16f, 0);
    }
    Ps_Align(0);
}

static void Tb_DrawBlock(void) {
    Ps_Panel(TBO_KIT_WINDOW, 0xf00000p-18f, 0xc00000p-17f, 0xe20000p-15f, 0x9e0000p-15f, 0x80);
    Tb_Hosts(TBO_HOSTS_PUZZLED, 0xca0000p-15f, 0xf00000p-17f, 0xb80000p-17f);
    Ps_Pill(TBO_KIT_GOLD, 0xce0000p-16f, 0x8d0000p-15f, 0x990000p-15f, 0x990000p-15f, 0x80);
}

static void Tb_DrawBlockText(void) {
    static char parts[96];
    const char * __ptr32 __uptr t = Port_DataFingerprintText();
    const char * __ptr32 __uptr m = t;
    s32 n;

    Ps_Heading(0xa00000p-17f, 0xd80000p-17f, "Cannot Go Online", 0xe66666p-24f, 0xfa0000p-16f, 0x80);
    Ps_Msg(0xa00000p-17f, 0x920000p-16f, "Online matches are only between", 0x800000p-23f, 0x80);
    Ps_Msg(0xa00000p-17f, 0xa60000p-16f, "two unmodded games.", 0x800000p-23f, 0x80);
    while (*m != 0 && strncmp(m, "modified:", 9) != 0) {
        m++;
    }
    if (*m != 0) {
        Ps_Copy(parts, "Changed: ", 96);
        Ps_Cat(parts, m + 10, 9 + 81);
    } else if (Port_DataFingerprint(0) == 1) {
        sprintf(parts, "Your game data is not the disc's.");
    } else {
        sprintf(parts, "Your game data could not be checked.");
    }
    for (n = 0; parts[n] != 0; n++) {
        if (parts[n] == ',') {
            parts[n] = ' ';
        }
    }
    Ps_Msg(0xa00000p-17f, 0xc40000p-16f, parts, 0x800000p-23f, 0x80);
    Ps_Msg(0xa00000p-17f, 0xe20000p-16f, "Take out what you added in gamedata/mods.", 0x800000p-23f, 0x80);
    Ps_Msg(0xa00000p-17f, 0xf60000p-16f, "(Fighter mods switch off by themselves online.)", 0x800000p-23f, 0x70);
    Ps_Align(1);
    Ps_Text(0x800000p-15f, 0x8e8000p-15f, "BACK", 0x8f5c28p-24f, 0x0p0f, 1);
    Ps_Align(0);
}


static void Tb_DrawName(void) {
    static char line[40];

    Ps_Panel(TBO_KIT_WINDOW, 0x800000p-17f, 0xf80000p-18f, 0xe00000p-15f, 0xaa0000p-15f, 0x80);
    Ps_Text(0xa80000p-17f, 0x8c0000p-17f, "TYPE YOUR NAME", 0x999999p-24f, 0x0p0f, 2);
    Ps_Pill(TBO_KIT_BAR, 0xa80000p-17f, 0xbc0000p-17f, 0xd60000p-15f, 0xf80000p-17f, 0x80);
    Ps_Copy(line, sTb->typed, 40);
    Ps_Cat(line, (sTb->frames / 16) & 1 ? "_" : " ", 40);
    Ps_Text(0xc80000p-17f, 0xc20000p-17f, line, 0xdc28f5p-24f, 0x9b0000p-15f, 1);
    Tb_Keypad(0xbc0000p-17f, 0x860000p-16f, 5, sTbNameKeys[sTb->lower], sTbNameBtn, 4);
}

static void Tb_DrawSpar(void) {
    Tb_Hosts(TBO_HOSTS_CHEER, 0xcb0000p-15f, 0xaf0000p-15f, 0xc80000p-16f);
    Tb_DrawRows(3, sTb->spCur, 0xdc0000p-17f);
    Ps_Panel(TBO_KIT_WINDOW, 0xe00000p-20f, 0xe60000p-16f, 0x960000p-15f, 0xa30000p-15f, 0x80);
}

static void Tb_DrawSparText(void) {
    static char line[64];
    s32 secs = (sTb->frames - sTb->waitFrom) / 60;

    Ps_Text(0xd00000p-19f, 0x980000p-17f, "SPARRING AT THE TOURNAMENT", 0x999999p-24f, 0x870000p-15f, 2);
    Ps_Text(0x900000p-18f, 0xe60000p-17f, "You", 0xa8f5c2p-24f, 0x8c0000p-17f, sTb->spCur == 0 ? 1 : 0);
    Ps_Text(0x900000p-18f, 0x950000p-16f, "Partner", 0xa8f5c2p-24f, 0xa00000p-17f, sTb->spCur == 1 ? 1 : 0);
    Ps_Text(0x900000p-18f, 0xb70000p-16f, "Start Training", 0xa8f5c2p-24f, 0xc80000p-16f, sTb->spCur == 2 ? 1 : 0);
    Ps_Align(2);
    ({ __auto_type __r2l108 = (0xaa0000p-16f); __auto_type __r2l109 = (0x8a3d70p-24f); __auto_type __r2l110 = (Tb_Fighter(sTb->spMe)); __auto_type __r2l111 = (0xea0000p-17f); __auto_type __r2l112 = (0x850000p-15f); Ps_Text(__r2l112, __r2l111, __r2l110, __r2l109, __r2l108, 3); });
    ({ __auto_type __r2l113 = (0xaa0000p-16f); __auto_type __r2l114 = (0x8a3d70p-24f); __auto_type __r2l115 = (Tb_Fighter(sTb->spFoe)); __auto_type __r2l116 = (0x970000p-16f); __auto_type __r2l117 = (0x850000p-15f); Ps_Text(__r2l117, __r2l116, __r2l115, __r2l114, __r2l113, 3); });
    Ps_Align(0);
    Ps_Text(0xe00000p-19f, 0xf00000p-16f, sTb->host == 2 ? "QUICK MATCH SEARCH" : sTb->host ? "YOUR ROOM IS OPEN" : "JOINING A ROOM", 0x800000p-24f, 0x820000p-15f, 2);
    sprintf(line, "SEARCHING  %d:%02d", (int)(secs / 60), (int)(secs % 60));
    Ps_Text(0xe00000p-19f, 0x840000p-15f, line, 0x851eb8p-24f, 0x820000p-15f, 5);
    Ps_Text(0xe00000p-19f, 0x920000p-15f, "THE MATCH STARTS THE MOMENT", 0xd70a3dp-25f, 0x820000p-15f, 0);
    Ps_Text(0xe00000p-19f, 0x9a0000p-15f, "YOUR RIVAL ARRIVES", 0xd70a3dp-25f, 0x820000p-15f, 0);
}

static void Tb_DrawQuick(void) {
    Tb_Hosts(TBO_HOSTS_MIC_WAVE, 0xca0000p-15f, 0xaf0000p-15f, 0xf00000p-16f);
    Tb_DrawRows(2, sTb->qkCur, 0xdc0000p-17f);
    Ps_Panel(TBO_KIT_WINDOW, 0xe00000p-20f, 0xc40000p-16f, 0x960000p-15f, 0xa50000p-15f, 0x80);
}

static void Tb_DrawQuickText(void) {
    static char line[64];
    s32 q;

    Ps_Text(0xd00000p-19f, 0x980000p-17f, "PICK YOUR BATTLE", 0x9eb851p-24f, 0x0p0f, 2);
    Ps_Text(0x900000p-18f, 0xe60000p-17f, "Battle", 0xa8f5c2p-24f, 0xdc0000p-17f, sTb->qkCur == 0 ? 1 : 0);
    Ps_Align(2);
    Ps_Text(0x850000p-15f, 0xea0000p-17f, sTb->queue ? "TEAMS (UP TO 5)" : "ONE ON ONE", 0x8a3d70p-24f, 0x8c0000p-16f, 3);
    Ps_Align(0);
    Ps_Text(0x900000p-18f, 0x950000p-16f, "Search", 0xa8f5c2p-24f, 0xdc0000p-17f, sTb->qkCur == 1 ? 1 : 0);
    Ps_Text(0xe00000p-19f, 0xce0000p-16f, "WAITING RIGHT NOW", 0x851eb8p-24f, 0x0p0f, 2);
    for (q = 0; q < 2; q++) {
        s32 n = Port_LobbyQueueWaiting(q);

        Ps_Text(0x900000p-18f, 0xea0000p-16f + 0xd00000p-19f * (f32)q, q ? "Teams" : "One on One", 0x8f5c28p-24f, 0xf00000p-17f, q == sTb->queue ? 1 : 0);
        if (n < 0) {
            sprintf(line, "...");
        } else {
            sprintf(line, "%d WAITING", (int)n);
        }
        Ps_Align(2);
        Ps_Text(0x8f0000p-15f, 0xec0000p-16f + 0xd00000p-19f * (f32)q, line, 0x800000p-24f, 0xf00000p-17f, n > 0 ? 5 : 3);
        Ps_Align(0);
    }
    ({ __auto_type __r2l118 = ((int)Port_NetSpeedStandard()); __auto_type __r2l119 = ("NO TIME LIMIT - %d%% SPEED"); __auto_type __r2l120 = (line); sprintf(__r2l120, __r2l119, __r2l118); });
    Ps_Text(0xe00000p-19f, 0x940000p-15f, line, 0xeb851ep-25f, 0x820000p-15f, 3);
}

static void Tb_DrawProfile(void) {
    Tb_Hosts(TBO_HOSTS_THUMBS_UP, 0xcc0000p-15f, 0xaf0000p-15f, 0xfa0000p-16f);
    Tb_DrawRows(1, sTb->prCur, 0xdc0000p-17f);
}

static void Tb_DrawProfileText(void) {
    static char value[1][32];
    static char * __ptr32 __uptr label[1] = {"Name"};
    s32 i;

    ({ __auto_type __r2l121 = (Port_NetNameGet()); __auto_type __r2l122 = (value[0]); Ps_Copy(__r2l122, __r2l121, 32); });
    Ps_Text(0xd00000p-19f, 0x980000p-17f, "PLAYER CARD", 0x9eb851p-24f, 0x0p0f, 2);
    for (i = 0; i < 1; i++) {
        f32 y = 0xdc0000p-17f + 0x880000p-18f * (f32)i;

        ({ __auto_type __r2l123 = (i == sTb->prCur ? 1 : 0); __auto_type __r2l124 = (0xdc0000p-17f); __auto_type __r2l125 = (0xa8f5c2p-24f); __auto_type __r2l126 = (label[i]); __auto_type __r2l127 = (Ps_TextTop(y + 0xd00000p-20f, 0xa8f5c2p-24f)); __auto_type __r2l128 = (0x900000p-18f); Ps_Text(__r2l128, __r2l127, __r2l126, __r2l125, __r2l124, __r2l123); });
        Ps_Align(2);
        ({ __auto_type __r2l129 = (0x8c0000p-16f); __auto_type __r2l130 = (0x8a3d70p-24f); __auto_type __r2l131 = (value[i]); __auto_type __r2l132 = (Ps_TextTop(y + 0xd00000p-20f, 0x8a3d70p-24f)); __auto_type __r2l133 = (0x850000p-15f); Ps_Text(__r2l133, __r2l132, __r2l131, __r2l130, __r2l129, 3); });
        Ps_Align(0);
    }
}


static char *Tb_Help(void) {
    switch (sTb->mode) {
    case 0:
        return sTbHubSay[sTb->hubCur];
    case 1:
        return sTb->crCur == 2 ? "How late your moves come out. Automatic measures the line when the match starts."
               : sTb->crCur == 3 ? "Your moves come out at once and the game corrects itself. More frames cope with a slower line."
               : "Set the rules of your tournament! Then your rival joins with the room code.";
    case 2:
        return "Enter your rival's room code, or Paste the one they sent you! Then Join.";
    case 3:
        return sTb->found ? "Here we go! The match is starting!" : "Looking for a worthy challenger... Warm up in Training meanwhile!";
    case 8:
        return "Sorry! Online fights have to be fair, so only the game straight off the disc can play.";
    case 7:
        return "Warm up at the tournament while we search! Pick yourself and a sparring partner.";
    case 6:
        return "Pick a battle and we'll find you a rival! No time limit, and the game runs a little faster.";
    case 5:
        return "Pick your letters, then Done! Square deletes, Start finishes.";
    case 4:
        return "Show everyone who you are! This is the name your rivals see.";
    }
    return "";
}


static char * __ptr32 __uptr sTbTitle[9] = {"Tenkaichi Budokai Online", "Create Room", "Join Room", "Searching", "Profile", "Profile", "Quick Match",
                            "Train While Waiting", "Tenkaichi Budokai Online"};





extern void PortA11y_Say(const char *text, int flags);



static void Tb_Spell(char *out, const char *code, s32 max) {
    s32 n = 0;
    s32 i;

    for (i = 0; code[i] != 0 && n < max - 3; i++) {
        if (n > 0) {
            out[n++] = ' ';
        }
        out[n++] = code[i];
    }
    out[n] = 0;
}


static void Tb_KeyFocus(char *out, s32 rows, char (* __ptr32 __uptr keys)[9 + 1], const TbKeyBtn *b, s32 nb) {
    s32 k;

    out[0] = 0;
    if (sTb->keyRow < rows) {
        out[0] = keys[sTb->keyRow][sTb->keyCol];
        out[1] = 0;
        return;
    }
    for (k = 0; k < nb; k++) {
        if (sTb->keyCol >= b[k].c0 && sTb->keyCol <= b[k].c1) {
            Ps_Copy(out, b[k].label, 32);
        }
    }
}


static void Tb_Speak(void) {
    static s32 mode = -1;
    static char said[160];
    static char typed[40];
    static s32 noted;
    char focus[160];
    char part[64];
    char now[40];

    if (sTb->frames == 0) {
        mode = -1;
        typed[0] = 0;
    }
    focus[0] = 0;
    now[0] = 0;
    switch (sTb->mode) {
    case 0:
        Ps_Copy(focus, sTbHubName[sTb->hubCur], 160);
        if (!sTbHubReady[sTb->hubCur]) {
            Ps_Cat(focus, ", soon", 160);
        }
        break;
    case 1: {
        static char * __ptr32 __uptr label[5] = {"Battle", "Time Limit", "Input Delay", "Rollback", "Open Room"};

        Ps_Copy(focus, label[sTb->crCur], 160);
        part[0] = 0;
        if (sTb->crCur == 0) {
            Ps_Copy(part, sTb->battle ? "Teams, up to 5" : "One on one", 64);
        } else if (sTb->crCur == 1) {
            Ps_Copy(part, sTbTime[sTb->time], 64);
        } else if (sTb->crCur == 2) {
            Tb_DelayText(part, sTb->delay);
        } else if (sTb->crCur == 3) {
            Tb_RollText(part, sTb->roll);
        }
        if (part[0] != 0) {
            Ps_Cat(focus, ": ", 160);
            Ps_Cat(focus, part, 160);
        }
        break;
    }
    case 2:
        Tb_KeyFocus(focus, 4, sTbKeys, sTbJoinBtn, 3);
        Ps_Copy(now, sTb->code, 40);
        break;
    case 5:
        Tb_KeyFocus(focus, 5, sTbNameKeys[sTb->lower], sTbNameBtn, 4);
        Ps_Copy(now, sTb->typed, 40);
        break;
    case 3:
        if (sTb->found) {
            Ps_Copy(focus, "Your rival is here! The match begins.", 160);
        } else if (sTb->host == 2) {
            Ps_Copy(focus, sTb->queue ? "Quick match, teams: searching" : "Quick match, one on one: searching", 160);
        } else if (sTb->host) {
            if (Port_LobbyCode()[0] != 0) {
                Ps_Copy(focus, "Your room code: ", 160);
                ({ __auto_type __r2l134 = (Port_LobbyCode()); __auto_type __r2l135 = (part); Tb_Spell(__r2l135, __r2l134, 64); });
                Ps_Cat(focus, part, 160);
            } else {
                Ps_Copy(focus, "Getting a room code", 160);
            }
        } else {
            Ps_Copy(focus, "Joining room ", 160);
            Tb_Spell(part, sTb->code, 64);
            Ps_Cat(focus, part, 160);
        }
        break;
    case 6:
        if (sTb->qkCur == 0) {
            Ps_Copy(focus, sTb->queue ? "Battle: teams" : "Battle: one on one", 160);
        } else {
            Ps_Copy(focus, "Search", 160);
        }
        break;
    case 7:
        if (sTb->spCur == 0) {
            Ps_Copy(focus, "You: ", 160);
            ({ __auto_type __r2l136 = (Tb_Fighter(sTb->spMe)); __auto_type __r2l137 = (focus); Ps_Cat(__r2l137, __r2l136, 160); });
        } else if (sTb->spCur == 1) {
            Ps_Copy(focus, "Partner: ", 160);
            ({ __auto_type __r2l138 = (Tb_Fighter(sTb->spFoe)); __auto_type __r2l139 = (focus); Ps_Cat(__r2l139, __r2l138, 160); });
        } else {
            Ps_Copy(focus, "Start training", 160);
        }
        break;
    case 8:
        Ps_Copy(focus, "Cannot go online. Online matches are only between two unmodded games.", 160);
        break;
    default:
        Ps_Copy(focus, "Name: ", 160);
        ({ __auto_type __r2l140 = ((char * __ptr32 __uptr )Port_NetNameGet()); __auto_type __r2l141 = (focus); Ps_Cat(__r2l141, __r2l140, 160); });
        break;
    }
    if (sTb->mode != mode) {
        static char line[224];

        mode = sTb->mode;
        Ps_Copy(line, sTbTitle[mode], 224);
        Ps_Cat(line, ". ", 224);
        Ps_Cat(line, focus, 224);
        PortA11y_Say(line, 1);
        Ps_Copy(said, focus, 160);
        Ps_Copy(typed, now, 40);
    } else {
        static char line[256];
        s32 k;

        line[0] = 0;
        for (k = 0; now[k] == typed[k] && now[k] != 0; k++) {
        }
        if (now[k] != typed[k]) {
            Ps_Copy(typed, now, 40);
            Ps_Copy(line, sTb->mode == 2 ? "Code: " : "Name: ", 256);
            if (sTb->mode == 2) {
                Tb_Spell(part, now, 64);
                Ps_Cat(line, now[0] != 0 ? part : "empty", 256);
            } else {
                Ps_Cat(line, now[0] != 0 ? now : "empty", 256);
            }
        }
        for (k = 0; focus[k] == said[k] && focus[k] != 0; k++) {
        }
        if (focus[k] != said[k]) {
            Ps_Copy(said, focus, 160);
            if (line[0] != 0) {
                Ps_Cat(line, ". ", 256);
            }
            Ps_Cat(line, focus, 256);
        }
        if (line[0] != 0) {
            PortA11y_Say(line, 1);
        }
    }
    if (sTb->note > 0 && !noted) {
        PortA11y_Say(sTb->noteLine, 0);
    }
    noted = sTb->note > 0;
}






static u16 *Tb_BoxLine(void) {
    static u16 buf[2][224];
    static char said[224];
    static s32 cur = -1;
    char * __ptr32 __uptr say = Tb_Help();
    u16 * __ptr32 __uptr out;
    s32 room;
    s32 n;
    s32 start;
    s32 lines;
    s32 at;
    s32 k;

    if (say == 0 || say[0] == 0) {
        return 0;
    }
    for (k = 0; cur >= 0 && say[k] == said[k] && say[k] != 0; k++) {
    }
    if (cur >= 0 && say[k] == said[k]) {
        return buf[cur];
    }
    Ps_Copy(said, say, 224);
    cur = cur == 0 ? 1 : 0;
    out = buf[cur];
    room = MsgWin_PortLineRoom(400);
    out[0] = 0xFEFF;
    n = 1;
    start = 1;
    lines = 1;
    at = 0;
    while (say[at] == ' ') {
        at++;
    }
    while (say[at] != 0 && n < 224 - 2) {
        s32 end = at;
        s32 mark = n;

        while (say[end] != 0 && say[end] != ' ') {
            end++;
        }
        if (n > start) {
            out[n++] = ' ';
        }
        for (k = at; k < end && n < 224 - 1; k++) {
            out[n++] = (u8)say[k];
        }
        out[n] = 0;
        if (mark > start && lines < 3 && Font_GetWidth(out + start) > room) {
            out[mark] = '\n';
            start = mark + 1;
            lines++;
        }
        at = end;
        while (say[at] == ' ') {
            at++;
        }
    }
    out[n] = 0;
    return out;
}




static void Tb_PageIn(s32 on) {
    s32 page = on == 2 || (on == 1 && sTb->mode != 0 && sTb->mode != 8 && sTb->mode != 5);

    Ps_SetShift(page ? (0x800000p-23f - Tb_In(0)) * (-0xa00000p-16f) : 0x0p0f);
}

static void Tb_Draw(void) {
    Tb_PageIn(1);
    switch (sTb->mode) {
    case 0:
        Tb_DrawHub();
        break;
    case 1:
        Tb_DrawCreate();
        break;
    case 2:
        Tb_DrawJoin();
        break;
    case 3:
        Tb_DrawWait();
        break;
    case 6:
        Tb_DrawQuick();
        break;
    case 7:
        Tb_DrawSpar();
        break;
    case 8:
        break;
    default:
        Tb_DrawProfile();
        break;
    }
    Tb_PageIn(0);
    Ps_Panel(TBO_KIT_WINDOW, 0x960000p-15f, 0xa00000p-20f, 0xfc0000p-15f, 0xb00000p-18f, 0x80);
    MsgWin_PortDrawString(Tb_BoxLine());
    if (sTb->mode == 8) {
        Tb_DrawBlock();
    }
}

static void Tb_DrawText(void) {
    char * __ptr32 __uptr * __ptr32 __uptr title = sTbTitle;


    ({ __auto_type __r2l142 = (0xf80000p-16f); __auto_type __r2l143 = (0xa66666p-23f); __auto_type __r2l144 = (title[sTb->mode]); __auto_type __r2l145 = (Ps_TextTop(0x800000p-18f, 0xa66666p-23f)); __auto_type __r2l146 = (Tb_TitleLeft() + 0xb00000p-18f); Ps_Heading(__r2l146, __r2l145, __r2l144, __r2l143, __r2l142, 0x80); });
    Tb_PageIn(1);
    switch (sTb->mode) {
    case 0:
        Tb_DrawHubText();
        break;
    case 1:
        Tb_DrawCreateText();
        break;
    case 2:
        Tb_DrawJoinText();
        break;
    case 3:
        Tb_DrawWaitText();
        break;
    case 6:
        Tb_DrawQuickText();
        break;
    case 7:
        Tb_DrawSparText();
        break;
    case 8:
        break;
    default:
        Tb_DrawProfileText();
        break;
    }
    Tb_PageIn(0);


    ({ __auto_type __r2l147 = (0xa60000p-16f); __auto_type __r2l148 = (0x999999p-24f); __auto_type __r2l149 = ((char * __ptr32 __uptr )Port_NetNameGet()); __auto_type __r2l150 = (Ps_TextTop(0xd80000p-19f, 0x999999p-24f)); __auto_type __r2l151 = (0xa10000p-15f); Ps_Text(__r2l151, __r2l150, __r2l149, __r2l148, __r2l147, 1); });
    if (sTb->mode == 8) {
        Tb_DrawBlockText();
    }
    if (sTb->mode == 5) {
        Tb_PageIn(2);
        Tb_DrawName();
        Tb_PageIn(0);
    }
    if (sTb->note > 0) {
        s32 a = sTb->note > 16 ? 0x80 : sTb->note * 8;

        Ps_Align(1);
        ({ __auto_type __r2l152 = (Ps_Rgba(0x5C, 0x24, 0x08, a)); __auto_type __r2l153 = (Ps_Rgba(0xFF, 0xC8, 0x30, a)); __auto_type __r2l154 = (Ps_Rgba(0xFF, 0xF8, 0xB0, a)); __auto_type __r2l155 = (0xf00000p-15f); __auto_type __r2l156 = (0x851eb8p-24f); __auto_type __r2l157 = (sTb->noteLine); __auto_type __r2l158 = (0xa50000p-15f); __auto_type __r2l159 = (0x800000p-15f); Ps_TextEx(__r2l159, __r2l158, __r2l157, __r2l156, __r2l155, __r2l154, __r2l153, __r2l152); });
        Ps_Align(0);
    }
}





static void * __ptr32 __uptr sTbWinRes;

static void Tb_WinInit(void) {
    void * __ptr32 __uptr icons;

    sTbWinRes = Sprite_Unpack(((u8 * __ptr32 __uptr )(gMenuArc5) + ((((u32 * __ptr32 __uptr )(gMenuArc5))[1] >> 2) << 2)), 0, 0);
    icons = ((u8 * __ptr32 __uptr )(sTbWinRes) + ((((u32 * __ptr32 __uptr )(sTbWinRes))[24] >> 2) << 2));
    Res_RelocateOffsets(&icons, icons, icons);
    IconWin_Init(((u8 * __ptr32 __uptr )(sTbWinRes) + ((((u32 * __ptr32 __uptr )(sTbWinRes))[23] >> 2) << 2)), icons);
    IconWin_PortHideWords();
    IconWin_Open();
    MsgWin_Init(((u8 * __ptr32 __uptr )(sTbWinRes) + ((((u32 * __ptr32 __uptr )(sTbWinRes))[22] >> 2) << 2)), ((u8 * __ptr32 __uptr )(sTbWinRes) + ((((u32 * __ptr32 __uptr )(sTbWinRes))[21] >> 2) << 2)), 1, 0);
    MsgWin_SetText(0);
    MsgWin_PortSameTop();
    MsgWin_Open();
}

static void Tb_WinTerm(void) {
    if (sTbWinRes == 0) {
        return;
    }
    MsgWin_Term();
    IconWin_Term();
    Heap_Free(sTbWinRes);
    sTbWinRes = 0;
}

s32 PortTbo_Run(void) {
    s32 train;

    sTb = Heap_Alloc(sizeof(TboScreen), 0x20, 0, 2);
    memset(sTb, 0, sizeof(TboScreen));
    sTb->hubCur = 2;
    sTb->hubY = Tb_HubRowY(2);
    Tb_LoadChoices();
    Port_NetNameGet();
    gPortTboSpar = 0;
    if (Port_LobbyInBackground()) {
        Port_LobbyBackground(0);
        sTb->host = sTbBgKind;
        sTb->queue = sTbBgQueue;
        Ps_Copy(sTb->code, sTbBgCode, 6 + 1);
        sTb->waitBack = 0;
        Tb_SetMode(3);
    }
    Port_EscQuit(0);
    Tb_WinInit();
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        s32 live;

        Job_Run();
        Gfx_BeginFrame();
        Pad_Update();
        if (Port_EscTake() && !sTb->typing) {
            gPad[0].gamePressed |= 0x00000400;
        }
        Snd_Update();
        ColorFade_Update();
        live = !sTb->leaving && ColorFade_IsInDone();
        Ps_PromptsClear();
        switch (sTb->mode) {
        case 0:
            Tb_HubUpdate(live);
            break;
        case 1:
            Tb_CreateUpdate(live);
            break;
        case 2:
            Tb_JoinUpdate(live);
            break;
        case 3:
            Tb_WaitUpdate(live);
            break;
        case 4:
            Tb_ProfileUpdate(live);
            break;
        case 5:
            Tb_NameUpdate(live);
            break;
        case 6:
            Tb_QuickUpdate(live);
            break;
        case 7:
            Tb_SparUpdate(live);
            break;
        case 8:
            Tb_BlockUpdate(live);
            break;
        }
        Tb_Speak();
        Ps_PageSet();
        Tb_Backdrop();
        IconWin_Draw();
        Tb_Draw();
        Tb_DrawText();
        Ps_PromptsDraw();
        ColorFade_Draw();
        File_Stub264D90();
        Gfx_EndFrame(1);
        Dma_Flush();
        sTb->frames++;
        sTb->modeT++;
        if (sTb->note > 0) {
            sTb->note--;
        }
        if (sTb->leaving && ColorFade_IsOutDone()) {
            break;
        }
    }
    sceGsSyncPath(0, 0);
    Port_EscQuit(1);
    PortTbo_TextMode(0);
    Tb_WinTerm();
    if (!sTb->train && (sTb->mode == 3 || sTb->mode == 7)) {
        Port_LobbyCancel();
    }
    train = sTb->train;
    if (train) {
        static u8 noItems[0x10];
        s32 me = sTb->spMe;
        s32 foe = sTb->spFoe;

        Heap_Free(sTb);
        sTb = 0;
        Dma_ResetBuffers();
        Battle_ClearWork();
        BattleSetup_SetRule(0, 6, 8, 0, 1, 4, 0);
        BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
        BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
        BattleSetup_SetMember(0, 0, me, 0, 0, -1, 0xc80000p-17f, noItems);
        BattleSetup_SetMember(1, 0, foe, 0, 0, -1, 0xc80000p-17f, noItems);
        BattleSetup_Finish();
        gPortTboSpar = 1;
        return 1;
    }
    Heap_Free(sTb);
    sTb = 0;
    Dma_ResetBuffers();
    return train;
}


static s32 sTbSignFrames;

void PortTbo_SparSign(void) {
    static char line[64];
    s32 secs;

    if (!gPortTboSpar || !Port_LobbyInBackground()) {
        return;
    }
    sTbSignFrames++;
    secs = (sTbBgFrames + sTbSignFrames) / 60;
    Ps_PageSet();
    Ps_Panel(TBO_KIT_DIALOG, 0x800000p-16f, 0x840000p-17f, 0xc00000p-15f, 0xf80000p-17f, 0x70);
    sprintf(line, "Searching for a rival...  %d:%02d", (int)(secs / 60), (int)(secs % 60));
    Ps_Msg(0x920000p-16f, 0x900000p-17f, line, 0x800000p-23f, 0x80);
    if (sTbBgKind == 2) {
        Ps_Copy(line, "Quick Match: ", 64);
        Ps_Cat(line, sTbBgQueue ? "Teams" : "One on One", 64);
    } else if (sTbBgKind == 1) {
        Ps_Copy(line, "Your room: ", 64);
        ({ __auto_type __r2l160 = (Port_LobbyCode()); __auto_type __r2l161 = (line); Ps_Cat(__r2l161, __r2l160, 64); });
    } else {
        Ps_Copy(line, "Joining room ", 64);
        Ps_Cat(line, sTbBgCode, 64);
    }
    Ps_Msg(0x920000p-16f, 0xba0000p-17f, line, 0x800000p-23f, 0x80);
}
