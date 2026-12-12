# 1 "/src/src/menu/menu_g.c"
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
# 1 "/src/src/menu/menu_g.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_g.c" 2
# 1 "include/menu/menu_g.h" 1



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
# 5 "include/menu/menu_g.h" 2
# 17 "include/menu/menu_g.h"
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void MsgWin_SetText(void *text);
extern void Voice_StopWithLip(void);
extern void Save_ResetRules(void);
extern void Dialog_Start(s32 kind);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetLayout(s32 layout);
extern void Dialog_SetCursor(s32 cursor);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsg(s32 idx);
extern s32 Dialog_IsClosed(void);
extern void Dialog_Draw(s32 visible);


typedef struct MItemEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[0x24];
} MItemEntry;

extern s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec);
extern s32 ItemSet_Fit(u16 *ids, MItemEntry *table, s32 capacity, s32 *used);
extern s32 ItemTbl_GetClass(s32 item, MItemEntry *table);


typedef struct MItemSet {
    u16 id[8];
} MItemSet;






typedef struct ItemPanel {
                void * __ptr32 __uptr text[3];
                MFlash flash;
                u8 * __ptr32 __uptr tex[23];
                s32 flags;
                s32 chara;
                s32 set;
                s32 limit;
                s32 used;
                s32 count;
                s32 cursor;
                MItemSet item;
                MTextBox name;
                MTextBox form;
                MTextBox line[9];
                MItemEntry * __ptr32 __uptr items;
} ItemPanel;





extern ItemPanel * __ptr32 __uptr gItemPanel[2];

void ItemPanel_ClipGoto(s32 side, s32 kind, char *label);
void ItemPanel_Init(u32 *pack, s32 side);
void ItemPanel_Term(s32 side);
void ItemPanel_Draw(s32 side);
void ItemPanel_Update(s32 side);
s32 ItemPanel_Input(s32 side, s32 pad);
void ItemPanel_SetChara(s32 side, s32 chara, s32 slot, s32 set, s32 fromRec);
void ItemPanel_Show(s32 side);
void ItemPanel_Hide(s32 side);




typedef struct DuelProgress {
                u8 unk0[0x620];
                s32 versus;
                s32 battleType;
                s32 unk628[2];
                s32 dpLimit;
} DuelProgress;
# 109 "include/menu/menu_g.h"
typedef struct DuelReset {
               s32 state;
               s32 answer;
               s32 timer;
               s32 msg;
} DuelReset;

typedef struct DuelMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr setText;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[49];
                MTexRes * __ptr32 __uptr setRes;
                s32 flags;
                s32 sel[5];
                s32 timer;
                s32 level;
                s32 voiceLine;
                s32 idle;
                s32 rule;
                s32 column;
                s32 value[2];
                s32 valueCount;
                s32 startState;
                s32 talker;
                s32 blink[2];
                s32 talk[2];
                s32 iconTimer;
                s32 iconFrame;
                f32 smoke[6];
                f32 cloud;
                DuelReset reset;
} DuelMenu;
# 159 "include/menu/menu_g.h"
extern DuelMenu * __ptr32 __uptr gDuelMenu;

s32 Duel_Main(void);
s32 Duel_Mode41(s32 arg);
void DuelMenu_Idle(void);
void DuelMenu_ShowValues(s32 item, s32 show);
void DuelMenu_SetupValue(void);
void DuelMenu_Init(s32 section);
void DuelMenu_Term(void);
void DuelMenu_Draw(void);
void DuelMenu_ClipGoto(s32 level, char *label);
void DuelMenu_Update(void);
void DuelMenu_Input(s32 *result);
void DuelMenu_UpdateStart(void);
void DuelMenu_UpdateReset(void);
s32 DuelMenu_Run(s32 section);
# 3 "/src/src/menu/menu_g.c" 2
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
# 4 "/src/src/menu/menu_g.c" 2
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
# 5 "/src/src/menu/menu_g.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 6 "/src/src/menu/menu_g.c" 2

ItemPanel * __ptr32 __uptr gItemPanel[2] = {0, 0};
# 16 "/src/src/menu/menu_g.c"
void ItemPanel_ClipGoto(s32 side, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];
    MFlash * __ptr32 __uptr flash = &p->flash;

    switch (kind) {
    case 0:
        strcpy(name, "mc_select_plate");
        break;
    case 1:
        sprintf(name, "mc_list_plate_%d", p->cursor + 1);
        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}






void ItemPanel_Init(u32 *pack, s32 side) {
    MTexRes * __ptr32 __uptr res = 0;
    ItemPanel * __ptr32 __uptr p;
    s32 i;

    gItemPanel[side] = Heap_Alloc(0x6C8, 0x20, 0, 2);
    memset(gItemPanel[side], 0, 0x6C8);
    p = gItemPanel[side];
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[12] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[19] = ((res)->tex + (side ? 1 : 0) * 0x40);
    p->tex[20] = ((res)->tex + (side ? 3 : 2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[7] = ((res)->tex + (0) * 0x40);
    p->tex[11] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[13] = ((res)->tex + (1) * 0x40);
    p->tex[14] = side ? ((res)->tex + (3) * 0x40) : ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[15] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[16] = ((res)->tex + (1) * 0x40);
    p->tex[17] = ((res)->tex + (2) * 0x40);
    p->tex[18] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[0] = ((res)->tex + (0) * 0x40);
    p->tex[1] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[5] = ((res)->tex + (0) * 0x40);
    p->tex[4] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    p->tex[6] = ((res)->tex + (3) * 0x40);
    p->tex[10] = ((res)->tex + (4) * 0x40);
    Flash_Create(&p->flash, ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[4 + side] >> 2) << 2)), p->tex);
    Flash_Play(&p->flash, 1);
    p->text[0] = ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[13] >> 2) << 2));
    p->text[1] = ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[14] >> 2) << 2));
    p->text[2] = ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[15] >> 2) << 2));
    p->items = (MItemEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    TextBox_Init(&p->name, p->text[0], side ? 2 : 1);
    TextBox_SetUnk80(&p->name, 1);
    TextBox_Init(&p->form, p->text[1], side ? 4 : 3);
    TextBox_SetUnk80(&p->form, 1);
    for (i = 0; i < 8; i++) {
        TextBox_Init(&p->line[i], p->text[2], 6);
        TextBox_SetUnk80(&p->line[i], 1);
    }
}


void ItemPanel_Term(s32 side) {
    Flash_Destroy(&gItemPanel[side]->flash);
    if (gItemPanel[side] != 0) {
        Heap_Free(gItemPanel[side]);
        gItemPanel[side] = 0;
    }
}


void ItemPanel_Draw(s32 side) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];
    MFlash * __ptr32 __uptr flash;
    s32 i;

    if (!(p->flags & 8)) {
        return;
    }
    flash = &p->flash;
    uv.x0 = side * 0x20;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x20;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, "mc_select_plate", side ? "mc_yajirusi_right" : "mc_yajirusi_left", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = 0;
    uv.y0 = p->set * 0x20;
    uv.x1 = 0x100;
    uv.y1 = uv.y0 + 0x20;
    Flash_FindLabel(flash, "mc_select_plate", "mc_select_text_off", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = 0;
    uv.y0 = p->set * 0x20;
    uv.x1 = 0x100;
    uv.y1 = uv.y0 + 0x20;
    Flash_FindLabel(flash, "mc_select_plate", "mc_select_text_on", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, 0, "mc_name_text", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, p->chara, &p->name);
    Flash_FindLabel(flash, 0, "mc_form_text", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, p->chara, &p->form);
    uv.x0 = (p->used % 4) * 0x40;
    uv.y0 = (p->used / 4) * 0x40;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = uv.y0 + 0x40;
    Flash_FindLabel(flash, 0, "mc_ability_limit_big_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = (p->limit % 4) * 0x20;
    uv.y0 = (p->limit / 4) * 0x20;
    uv.x1 = uv.x0 + 0x20;
    uv.y1 = uv.y0 + 0x20;
    Flash_FindLabel(flash, 0, "mc_ability_limit_s_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 8; i++) {
        sprintf(name, "mc_list_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
        if (i < p->count || i == 7) {
            if (p->item.id[i] != 0) {
                Flash_ClipSetTex(flash, &ref, 4);
            } else {
                Flash_ClipSetTex(flash, &ref, 5);
            }
        } else {
            Flash_ClipSetTex(flash, &ref, 7);
        }
        Flash_FindLabel(flash, name, "mc_list_plate_on", &ref);
        if (p->item.id[i] != 0) {
            Flash_ClipSetTex(flash, &ref, 0);
        } else {
            Flash_ClipSetTex(flash, &ref, 1);
        }
        Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
        if (p->cursor == i) {
            uv.x1 = 0x80;
            uv.x0 = 0x40;
            uv.y0 = 0;
            uv.y1 = 0x40;
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
        if (p->item.id[i] != 0) {
            if (p->items[p->item.id[i] - 1].slots != 0) {
                uv.x0 = p->items[p->item.id[i] - 1].slots * 0x20 - 0x20;
                uv.y0 = ItemTbl_GetClass(p->item.id[i] - 1, p->items) * 42;
                uv.x1 = uv.x0 + 0x20;
                uv.y1 = uv.y0 + 42;
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
        if (p->item.id[i] != 0) {
            uv.x0 = p->items[p->item.id[i] - 1].type * 0x40;
            uv.y0 = 0;
            uv.y1 = 0x40;
            uv.x1 = uv.x0 + 0x40;
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        if (p->item.id[i] != 0) {
            Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, p->item.id[i] - 1, &p->line[i]);
        }
    }
    Flash_Draw(flash);
    Font_FlushAll();
}


void ItemPanel_Update(s32 side) {
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];

    if (p->flags & 8) {
        Flash_Advance(&p->flash);
        if (!(p->flags & 4)) {
            ItemPanel_ClipGoto(side, 0, "fl_on_start");
            ItemPanel_ClipGoto(side, 1, "fl_on_start");
            p->flags |= 4;
        }
        if (p->flags & 0x10) {
            if (p->flash.trig & 2) {
                p->flags &= ~8;
                p->flags &= ~0x10;
            }
        }
    }
}



s32 ItemPanel_Input(s32 side, s32 pad) {
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];
    s32 result = 0;

    extern Pad *Port_Pad(s32);
    Pad * __ptr32 __uptr input = Port_Pad(pad);




    if (input->gameRepeat & 0x00000008) {
        ItemPanel_ClipGoto(side, 1, "fl_off_start");
        if (p->cursor == 7) {
            p->cursor = p->count - 1;
        } else {
            p->cursor--;
            if (p->cursor < 0) {
                p->cursor = 7;
            }
        }
        ItemPanel_ClipGoto(side, 1, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (input->gameRepeat & 0x00000004) {
        ItemPanel_ClipGoto(side, 1, "fl_off_start");
        if (p->cursor == 7) {
            p->cursor = 0;
        } else {
            p->cursor++;
            if (p->cursor >= p->count) {
                p->cursor = 7;
            }
        }
        ItemPanel_ClipGoto(side, 1, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (input->gamePressed & 0x00000200) {
        ItemPanel_ClipGoto(side, 1, "fl_ok");
        if (p->item.id[p->cursor] != 0) {
            result = p->item.id[p->cursor];
            Snd_PlaySe(1, 1);
        } else {
            Snd_PlaySe(1, 7);
        }
    } else if ((side == 0 && (input->gamePressed & (0x00000400 | 0x00000001))) ||
               (side != 0 && (input->gamePressed & (0x00000400 | 0x00000002)))) {
        ItemPanel_ClipGoto(side, 1, "fl_off_start");
        ItemPanel_ClipGoto(side, 0, "fl_off_start");
        result = -1;
    }
    return result;
}


typedef struct ItemPanelSave {
                 u8 unk0[0x1808];
                 struct {
        MItemSet set[3];
        s32 unk30;
        u16 level;
        u16 unk36;
    } custom[97];
                 struct {
        MItemSet set;
        u8 unk10[0xC];
    } rec[14];
} ItemPanelSave;




void ItemPanel_SetChara(s32 side, s32 chara, s32 slot, s32 set, s32 fromRec) {
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];

    if (fromRec) {
        p->item = ((ItemPanelSave * __ptr32 __uptr )gSaveData)->rec[slot].set;
    } else {
        p->item = ((ItemPanelSave * __ptr32 __uptr )gSaveData)->custom[slot].set[set];
    }
    p->chara = chara;
    p->set = set + 1;
    p->limit = ChrTbl_GetLevel(chara, slot, fromRec);
    p->used = ItemSet_Fit(p->item.id, p->items, p->limit, &p->count);
    if (fromRec) {
        p->used = 10;
        p->limit = 10;
    }
    p->cursor = 0;
}


void ItemPanel_Show(s32 side) {
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];

    Flash_GotoLabel(&p->flash, "fl_evo_in", 1);
    p->flags |= 8;
    p->flags &= ~0x10;
    if (p->flags & 4) {
        ItemPanel_ClipGoto(side, 0, "fl_on_start");
        ItemPanel_ClipGoto(side, 1, "fl_on_start");
    }
    Snd_PlaySe(2, 4);
}


void ItemPanel_Hide(s32 side) {
    ItemPanel * __ptr32 __uptr p = gItemPanel[side];

    Flash_GotoLabel(&p->flash, "fl_evo_cansel", 1);
    p->flags |= 0x10;
    Snd_PlaySe(2, 4);
}
