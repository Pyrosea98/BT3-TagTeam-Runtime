# 1 "/src/src/menu/menu_g_c.c"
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
# 1 "/src/src/menu/menu_g_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_g_c.c" 2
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
# 3 "/src/src/menu/menu_g_c.c" 2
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
# 4 "/src/src/menu/menu_g_c.c" 2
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
# 5 "/src/src/menu/menu_g_c.c" 2

DuelMenu * __ptr32 __uptr gDuelMenu = 0;
# 23 "/src/src/menu/menu_g_c.c"
void DuelMenu_Idle(void) {
    gDuelMenu->idle++;
    if (gDuelMenu->idle == 0xE10) {
        gDuelMenu->talker = 1; gDuelMenu->voiceLine = 8; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
        gDuelMenu->idle = 0;
    }
}
# 38 "/src/src/menu/menu_g_c.c"
void DuelMenu_ShowValues(s32 item, s32 show) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char sub[64];
    MFlash * __ptr32 __uptr flash = &gDuelMenu->flash[0];
    s32 i;
    s32 j;

    switch (item) {
    case 0:
        for (i = 0; i < 5; i++) {
            sprintf(name, "mc_set_%d_%d", item + 1, i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
            if (show) {
                uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
                sprintf(sub, "mc_set_%d_off", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                sprintf(sub, "mc_set_%d_on", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
        }
        break;
    case 1:
        for (i = 0; i < 5; i++) {
            sprintf(name, "mc_set_%d_%d", item + 1, i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
            if (show) {
                uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
                sprintf(sub, "mc_set_%d_off", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                sprintf(sub, "mc_set_%d_on", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
        }
        break;
    case 2:
        for (i = 0; i < 7; i++) {
            sprintf(name, "mc_set_%d_%d", item + 1, i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
            if (show) {
                uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
                sprintf(sub, "mc_set_%d_off", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                sprintf(sub, "mc_set_%d_on", item + 1);
                Flash_FindLabel(flash, name, sub, &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
        }
        break;
    case 3:
        Flash_FindLabel(flash, 0, "set_4_1p2p", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 2; j++) {
                sprintf(name, i ? "mc_set_%db_%d" : "mc_set_%da_%d", item + 1, j + 1);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
                if (show) {
                    uv.y0 = (j) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
                    Flash_FindLabel(flash, name, "mc_set_onoff_off", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_FindLabel(flash, name, "mc_set_onoff_on", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                }
            }
        }
        break;
    case 4:
        for (i = 0; i < 2; i++) {
            sprintf(name, "mc_set_%d_%d", item + 1, i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, (u8)show);
            if (show) {
                uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
                Flash_FindLabel(flash, name, "mc_set_onoff_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, name, "mc_set_onoff_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            }
        }
        break;
    }
}


void DuelMenu_SetupValue(void) {
    switch (gDuelMenu->sel[3]) {
    case 0:
        gDuelMenu->rule = 0;
        gDuelMenu->valueCount = 5;
        gDuelMenu->column = 0;
        gDuelMenu->value[0] = gSaveData->rule[gDuelMenu->rule];
        gDuelMenu->value[1] = 0;
        gDuelMenu->tex[47] = ((gDuelMenu->setRes)->tex + (1) * 0x40);
        gDuelMenu->tex[48] = 0;
        break;
    case 1:
        gDuelMenu->rule = 1;
        gDuelMenu->valueCount = 5;
        gDuelMenu->column = 0;
        gDuelMenu->value[0] = gSaveData->rule[gDuelMenu->rule];
        gDuelMenu->value[1] = 0;
        gDuelMenu->tex[47] = ((gDuelMenu->setRes)->tex + (1) * 0x40);
        gDuelMenu->tex[48] = 0;
        break;
    case 2:
        gDuelMenu->rule = 2;
        gDuelMenu->valueCount = 7;
        gDuelMenu->column = 0;
        gDuelMenu->value[0] = gSaveData->rule[gDuelMenu->rule];
        gDuelMenu->value[1] = 0;
        gDuelMenu->tex[47] = ((gDuelMenu->setRes)->tex + (1) * 0x40);
        gDuelMenu->tex[48] = 0;
        break;
    case 3:
        gDuelMenu->rule = 3;
        gDuelMenu->valueCount = 2;
        gDuelMenu->column = 0;
        gDuelMenu->value[0] = gSaveData->rule[gDuelMenu->rule];
        gDuelMenu->value[1] = gSaveData->rule[gDuelMenu->rule + 1];
        gDuelMenu->tex[47] = 0;
        gDuelMenu->tex[48] = ((gDuelMenu->setRes)->tex + (2) * 0x40);
        break;
    case 4:
        gDuelMenu->rule = 5;
        gDuelMenu->valueCount = 2;
        gDuelMenu->column = 0;
        gDuelMenu->value[0] = gSaveData->rule[gDuelMenu->rule];
        gDuelMenu->value[1] = 0;
        gDuelMenu->tex[47] = 0;
        gDuelMenu->tex[48] = ((gDuelMenu->setRes)->tex + (2) * 0x40);
        break;
    }
}







void DuelMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gDuelMenu = Heap_Alloc(0x194, 0x20, 0, 2);
    memset(gDuelMenu, 0, 0x194);
    gDuelMenu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc5) + ((((u32 * __ptr32 __uptr )(gMenuArc5))[section] >> 2) << 2));
    gDuelMenu->res = Sprite_Unpack(gDuelMenu->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[0] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[1] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[8] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[38] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[39] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[40] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[35] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[36] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[37] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[2] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[3] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[4] = ((res)->tex + (2) * 0x40);
    gDuelMenu->tex[5] = ((res)->tex + (3) * 0x40);
    gDuelMenu->tex[6] = ((res)->tex + (4) * 0x40);
    gDuelMenu->tex[7] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[12] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[15] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[14] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[10] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[17] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[13] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[16] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[9] = ((res)->tex + (2) * 0x40);
    gDuelMenu->tex[11] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[41] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[42] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[47] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[48] = ((res)->tex + (2) * 0x40);
    gDuelMenu->setRes = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[46] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[45] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[43] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[18] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[19] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[20] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[21] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[34] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[44] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[22] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[23] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[24] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[25] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[32] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[33] = ((res)->tex + (1) * 0x40);
    gDuelMenu->tex[28] = ((res)->tex + (2) * 0x40);
    gDuelMenu->tex[29] = ((res)->tex + (3) * 0x40);
    gDuelMenu->tex[30] = ((res)->tex + (4) * 0x40);
    gDuelMenu->tex[31] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDuelMenu->tex[26] = ((res)->tex + (0) * 0x40);
    gDuelMenu->tex[27] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gDuelMenu->flash[0], ((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[19] >> 2) << 2)), gDuelMenu->tex);
    Flash_Play(&gDuelMenu->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[23] >> 2) << 2)), res);
    IconWin_Open();
    gDuelMenu->msgText = ((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[21] >> 2) << 2));
    gDuelMenu->subtitles = ((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[26] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[22] >> 2) << 2)), gDuelMenu->msgText, 1, 0);
    MsgWin_Open();
    gDuelMenu->setText = ((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[27] >> 2) << 2));
    Dialog_Init(((u8 * __ptr32 __uptr )(gDuelMenu->res) + ((((u32 * __ptr32 __uptr )(gDuelMenu->res))[25] >> 2) << 2)), gDuelMenu->setText, 0);
    Dialog_SetLayout(0);
    for (i = 0; i < 2; i++) {
        gDuelMenu->blink[i] = Rand_Range(0x20);
    }
    gDuelMenu->voiceLine = -1;
    gDuelMenu->sel[0] = ((DuelProgress * __ptr32 __uptr )gProgress)->versus;
    gDuelMenu->sel[1] = ((DuelProgress * __ptr32 __uptr )gProgress)->battleType;
    gDuelMenu->sel[2] = ((DuelProgress * __ptr32 __uptr )gProgress)->dpLimit;
}


void DuelMenu_Term(void) {
    s32 i;

    Dialog_Term();
    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gDuelMenu->flash[i]);
    }
    if (gDuelMenu->res != 0) {
        Heap_Free(gDuelMenu->res);
        gDuelMenu->res = 0;
    }
    if (gDuelMenu != 0) {
        Heap_Free(gDuelMenu);
        gDuelMenu = 0;
    }
}



typedef struct DuelSave {
                 u8 unk0[0xC28];
                 struct {
        u64 stageBits;
        u32 bgmBits;
        s32 rule[6];
    } s;
} DuelSave;
# 335 "/src/src/menu/menu_g_c.c"
void DuelMenu_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char sub[64];
    char smoke[64];
    s32 i;
    s32 j;
    s32 rule;
    MFlash * __ptr32 __uptr flash;

    Sprite_DrawPicture(gDuelMenu->bg, 0, 0, 0x80);
    flash = &gDuelMenu->flash[0];
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(flash, ((i) ? "mc_guide_nappa" : "mc_guide_bejita"), i ? "mc_guide_nappa_eye" : "mc_guide_bejita_eye", &ref);
        FlashAnim_Blink(flash, &ref, &gDuelMenu->blink[i], 0);
        Flash_FindLabel(flash, ((i) ? "mc_guide_nappa" : "mc_guide_bejita"), i ? "mc_guide_nappa_mouth" : "mc_guide_bejita_mouth", &ref);
        if (gDuelMenu->talker == i) {
            FlashAnim_Talk(flash, &ref, &gDuelMenu->talk[i], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    rule = 0;
    for (i = 0; i < 4; i++) {
        uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x200;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        if (i == 1) {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetColor(flash, &ref, (gDuelMenu->flags & 0x10) ? 0xccccccp-25f : 0x800000p-23f);
        }
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref); Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref); Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 3; i++) {
        uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x200;
        sprintf(name, "mc_mode_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_mode_text_off", &ref); Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_mode_text_on", &ref); Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.y1 = 0x10;
    uv.x1 = 0x40;
    uv.y0 = 0;
    uv.x0 = 0;
    Flash_FindLabel(flash, 0, "mc_menu_plate_anime", &ref);
    FlashAnim_Sheet(flash, &ref, &gDuelMenu->iconTimer, &gDuelMenu->iconFrame, &uv, 1, 4, 4);
    for (i = 0; i < 3; i++) {
        uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
        sprintf(name, "mc_dp_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_dp_value_off", &ref); Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_dp_value_on", &ref); Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 6; i++) {
        uv.y0 = (i) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
        sprintf(name, "mc_battle_set_text_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_battle_set_text_off", &ref); Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_battle_set_text_on", &ref); Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 5; i++) {
        switch (i) {
        case 0:
            rule = 0;
            break;
        case 1:
            rule = 1;
            break;
        case 2:
            rule = 2;
            break;
        case 3:
            rule = 3;
            break;
        case 4:
            rule = 5;
            break;
        }
        switch (i) {
        case 0:
        case 1:
        case 2:
            uv.y0 = (gSaveData->rule[rule]) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
            sprintf(name, "mc_set_%d", i + 1);
            sprintf(sub, "mc_set_%d_off", i + 1);
            Flash_FindLabel(flash, name, sub, &ref); Flash_ClipSetUv(flash, &ref, &uv);
            sprintf(sub, "mc_set_%d_on", i + 1);
            Flash_FindLabel(flash, name, sub, &ref); Flash_ClipSetUv(flash, &ref, &uv);
            break;
        case 4:
            uv.y0 = (gSaveData->rule[rule]) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x100;
            sprintf(name, "mc_set_%d", i + 1);
            Flash_FindLabel(flash, name, "mc_set_onoff_off", &ref); Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_set_onoff_on", &ref); Flash_ClipSetUv(flash, &ref, &uv);
            break;
        case 3:
            for (j = 0; j < 2; j++) {
                uv.y0 = (((DuelSave * __ptr32 __uptr )gSaveData)->s.rule[rule + j]) * 0x20; uv.y1 = uv.y0 + 0x20; uv.x0 = 0; uv.x1 = 0x80;
                sprintf(name, j ? "mc_set_%dbs" : "mc_set_%das", i + 1);
                sprintf(sub, j ? "mc_set_%dbs_off" : "mc_set_%das_off", i + 1);
                Flash_FindLabel(flash, name, sub, &ref); Flash_ClipSetUv(flash, &ref, &uv);
                sprintf(sub, j ? "mc_set_%dbs_on" : "mc_set_%das_on", i + 1);
                Flash_FindLabel(flash, name, sub, &ref); Flash_ClipSetUv(flash, &ref, &uv);
            }
            break;
        }
    }
    for (i = 0; i < 5; i++) {
        DuelMenu_ShowValues(i, i == gDuelMenu->sel[4]);
    }
    uv.y0 = 0;
    uv.y1 = 0x100;
    uv.x0 = 0;
    uv.x1 = 0x200;
    Flash_FindLabel(flash, 0, "mc_kumo", &ref);
    FlashAnim_Scroll(flash, &ref, &uv, &gDuelMenu->cloud, 0, (-0x91a2b3p-25f), 0x0p0f);
    {
        f32 speed[6] = { (-0x9c09c0p-23f), 0xb60b60p-23f, 0xb60b60p-23f, 0xda740dp-23f, 0xb60b60p-23f, 0xb60b60p-23f };

        uv.y1 = 0x100;
        uv.x1 = 0x200;
        uv.y0 = 0;
        uv.x0 = 0;
        for (i = 0; i < 2; i++) {
            sprintf(smoke, "mc_kemuri_%d", i + 1);
            Flash_FindLabel(flash, 0, smoke, &ref);
            FlashAnim_Scroll(flash, &ref, &uv, &gDuelMenu->smoke[i], 0, speed[i], 0x0p0f);
        }
        uv.y1 = 0x200;
        uv.x1 = 0x100;
        uv.y0 = 0;
        uv.x0 = 0;
        for (i = 2; i < 6; i++) {
            sprintf(smoke, "mc_kemuri_%d", i + 1);
            Flash_FindLabel(flash, 0, smoke, &ref);
            FlashAnim_Scroll(flash, &ref, &uv, 0, &gDuelMenu->smoke[i], 0x0p0f, speed[i]);
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gDuelMenu->flash[i]);
    }
    IconWin_Draw();
    MsgWin_Draw(0, 0, gDuelMenu->voiceLine);
}


void DuelMenu_ClipGoto(s32 level, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gDuelMenu->flash[0];
    s32 i;

    switch (level) {
    case 0:
        sprintf(name, "mc_menu_plate_%d", gDuelMenu->sel[level] + 1);
        break;
    case 1:
        sprintf(name, "mc_mode_%d", gDuelMenu->sel[level] + 1);
        break;
    case 2:
        sprintf(name, "mc_dp_%d", gDuelMenu->sel[level] + 1);
        break;
    case 3:
        sprintf(name, "mc_battle_set_text_%d", gDuelMenu->sel[level] + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, label);
        switch (gDuelMenu->sel[level]) {
        case 3:
            for (i = 0; i < 2; i++) {
                sprintf(name, i ? "mc_set_%dbs" : "mc_set_%das", gDuelMenu->sel[level] + 1);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipGotoLabel(flash, &ref, label);
            }
            break;
        case 5:
            break;
        default:
            sprintf(name, "mc_set_%d", gDuelMenu->sel[level] + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipGotoLabel(flash, &ref, label);
            break;
        }
        return;
    case 4:
        switch (gDuelMenu->sel[level]) {
        case 3:
            sprintf(name, gDuelMenu->column ? "mc_set_%db_%d" : "mc_set_%da_%d", gDuelMenu->sel[level] + 1,
                    gDuelMenu->value[gDuelMenu->column] + 1);
            break;
        case 5:
            break;
        default:
            sprintf(name, "mc_set_%d_%d", gDuelMenu->sel[level] + 1, gDuelMenu->value[0] + 1);
            break;
        }
        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}



void DuelMenu_Update(void) {
    s32 i;

    if (gDuelMenu->flags & 0x10) {
        if (gPad[1].status != 0xFF) {
            gDuelMenu->flags ^= 0x10;
        }
    } else {
        if (gPad[1].status == 0xFF) {
            gDuelMenu->flags |= 0x10;
        }
    }
    if ((gDuelMenu->flags & 8) && gDuelMenu->voiceLine == 0) {
        if (Voice_GetStat(0) == 5) {
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[0] + 1; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
        }
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gDuelMenu->flash[i]);
    }
}





void DuelMenu_Input(s32 *result) {
    if (!(gDuelMenu->flash[0].flags & 2)) {
        return;
    }
    if (!(gDuelMenu->flags & 4)) {
        DuelMenu_ClipGoto(0, "fl_on_start");
        gDuelMenu->flags |= 4;
    }
    switch (gDuelMenu->level) {
    case 0:
        if (gPad[0].gameRepeat & 0x00000008) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]--;
            if (gDuelMenu->flags & 0x10) {
                if (gDuelMenu->sel[gDuelMenu->level] == 1) {
                    gDuelMenu->sel[gDuelMenu->level] = 0;
                }
            }
            if (gDuelMenu->sel[gDuelMenu->level] < 0) {
                gDuelMenu->sel[gDuelMenu->level] = 3;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[0] + 1; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]++;
            if (gDuelMenu->flags & 0x10) {
                if (gDuelMenu->sel[gDuelMenu->level] == 1) {
                    gDuelMenu->sel[gDuelMenu->level] = 2;
                }
            }
            if (gDuelMenu->sel[gDuelMenu->level] >= 4) {
                gDuelMenu->sel[gDuelMenu->level] = 0;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[0] + 1; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            gDuelMenu->idle = 0;
            switch (gDuelMenu->sel[gDuelMenu->level]) {
            case 3: {
                char name[64];

                DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
                sprintf(name, "fl_mode_%d", gDuelMenu->sel[gDuelMenu->level] + 1);
                Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
                gDuelMenu->level = 3;
                IconWin_Close();
                MsgWin_SetText(gDuelMenu->setText);
                gDuelMenu->voiceLine = gDuelMenu->sel[3] + 5;
                Voice_StopWithLip();
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
                Snd_PlaySe(1, 1);
                break;
            }
            case 1:
                if (gDuelMenu->flags & 0x10) {
                    Snd_PlaySe(1, 7);
                    break;
                }
            default: {
                char name[64];

                DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
                sprintf(name, "fl_mode_%d", gDuelMenu->sel[gDuelMenu->level] + 1);
                Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
                gDuelMenu->level = 1;
                gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[1] + 5; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
                Snd_PlaySe(1, 1);
                break;
            }
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            gDuelMenu->idle = 0;
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Flash_GotoLabel(&gDuelMenu->flash[0], "fl_exit", 1);
            Snd_PlaySe(1, 2);
        } else {
            DuelMenu_Idle();
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 0x00000008) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]--;
            if (gDuelMenu->sel[gDuelMenu->level] < 0) {
                gDuelMenu->sel[gDuelMenu->level] = 2;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[1] + 5; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]++;
            if (gDuelMenu->sel[gDuelMenu->level] >= 3) {
                gDuelMenu->sel[gDuelMenu->level] = 0;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[1] + 5; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            char name[64];

            gDuelMenu->idle = 0;
            if (gDuelMenu->sel[0] == 1 && (gDuelMenu->flags & 0x10)) {
                Snd_PlaySe(1, 7);
                break;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
            if (gDuelMenu->sel[gDuelMenu->level] == 2) {
                gDuelMenu->level = 2;
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
                sprintf(name, "fl_dp_%d", gDuelMenu->sel[0] + 1);
                Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
            } else {
                gDuelMenu->startState = 1;
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            char name[64];

            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->level = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            sprintf(name, "fl_mode_%d_cansel", gDuelMenu->sel[gDuelMenu->level] + 1);
            Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[0] + 1; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 2);
        } else {
            DuelMenu_Idle();
        }
        break;
    case 2:
        if (gPad[0].gameRepeat & 0x00000008) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]--;
            if (gDuelMenu->sel[gDuelMenu->level] < 0) {
                gDuelMenu->sel[gDuelMenu->level] = 2;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]++;
            if (gDuelMenu->sel[gDuelMenu->level] >= 3) {
                gDuelMenu->sel[gDuelMenu->level] = 0;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            gDuelMenu->idle = 0;
            if (gDuelMenu->sel[0] == 1 && (gDuelMenu->flags & 0x10)) {
                Snd_PlaySe(1, 7);
                break;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
            gDuelMenu->startState = 1;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            char name[64];

            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->level = 1;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            sprintf(name, "fl_dp_%d_cansel", gDuelMenu->sel[0] + 1);
            Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
            Snd_PlaySe(1, 2);
        } else {
            DuelMenu_Idle();
        }
        break;
    case 3:
        if (gPad[0].gameRepeat & 0x00000008) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]--;
            if (gDuelMenu->sel[gDuelMenu->level] < 0) {
                gDuelMenu->sel[gDuelMenu->level] = 5;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->voiceLine = gDuelMenu->sel[3] + 5;
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->sel[gDuelMenu->level]++;
            if (gDuelMenu->sel[gDuelMenu->level] >= 6) {
                gDuelMenu->sel[gDuelMenu->level] = 0;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            gDuelMenu->voiceLine = gDuelMenu->sel[3] + 5;
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
            if (gDuelMenu->sel[gDuelMenu->level] == 5) {
                gDuelMenu->reset.state = 1;
            } else {
                DuelMenu_SetupValue();
                gDuelMenu->level = 4;
                gDuelMenu->sel[gDuelMenu->level] = gDuelMenu->sel[3];
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
                if (gDuelMenu->sel[gDuelMenu->level] == 3) {
                    gDuelMenu->column ^= 1;
                    DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
                    gDuelMenu->column ^= 1;
                }
                Flash_GotoLabel(&gDuelMenu->flash[0], "fl_value", 1);
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            char name[64];

            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->level = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            sprintf(name, "fl_mode_%d_cansel", gDuelMenu->sel[gDuelMenu->level] + 1);
            Flash_GotoLabel(&gDuelMenu->flash[0], name, 1);
            IconWin_Open();
            MsgWin_SetText(gDuelMenu->msgText);
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = gDuelMenu->sel[0] + 1; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            Snd_PlaySe(1, 2);
        }
        break;
    case 4:
        if (gPad[0].gameRepeat & 0x00000008) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->value[gDuelMenu->column]--;
            if (gDuelMenu->value[gDuelMenu->column] < 0) {
                gDuelMenu->value[gDuelMenu->column] = gDuelMenu->valueCount - 1;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            gDuelMenu->value[gDuelMenu->column]++;
            if (gDuelMenu->value[gDuelMenu->column] >= gDuelMenu->valueCount) {
                gDuelMenu->value[gDuelMenu->column] = 0;
            }
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & (0x00000001 | 0x00000002)) {
            gDuelMenu->idle = 0;
            if (gDuelMenu->sel[3] == 3) {
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_ok");
                gDuelMenu->column ^= 1;
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x00000200) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            if (gDuelMenu->sel[gDuelMenu->level] == 3) {
                gDuelMenu->column ^= 1;
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
                gDuelMenu->column ^= 1;
                gSaveData->rule[gDuelMenu->rule + 1] = gDuelMenu->value[1];
            }
            gSaveData->rule[gDuelMenu->rule] = gDuelMenu->value[0];
            gDuelMenu->level = 3;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Flash_GotoLabel(&gDuelMenu->flash[0], "fl_value_cansel", 1);
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            gDuelMenu->idle = 0;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
            if (gDuelMenu->sel[gDuelMenu->level] == 3) {
                gDuelMenu->column ^= 1;
                DuelMenu_ClipGoto(gDuelMenu->level, "fl_off_start");
                gDuelMenu->column ^= 1;
            }
            gDuelMenu->level = 3;
            DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
            Flash_GotoLabel(&gDuelMenu->flash[0], "fl_value_cansel", 1);
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void DuelMenu_UpdateStart(void) {
    if (gDuelMenu->startState == 0) {
        return;
    }
    switch (gDuelMenu->startState) {
    case 1:
        switch (gDuelMenu->level) {
        case 1:
            switch (gDuelMenu->sel[1]) {
            case 0:
                gDuelMenu->talker = 0; gDuelMenu->voiceLine = 9; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
                break;
            case 1:
                gDuelMenu->talker = 1; gDuelMenu->voiceLine = 10; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
                break;
            }
            break;
        case 2:
            gDuelMenu->talker = 0; gDuelMenu->voiceLine = 11; Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            break;
        }
        gDuelMenu->startState++;
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            gDuelMenu->startState++;
        } else if (gPad[0].gamePressed & 0x00000200) {
            gDuelMenu->startState++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        gDuelMenu->flags |= 1;
        gDuelMenu->flags |= 2;
        gDuelMenu->timer = 15;
        gDuelMenu->startState = 0;
        break;
    }
}


void DuelMenu_UpdateReset(void) {
    DuelReset * __ptr32 __uptr r = &gDuelMenu->reset;

    if (r->state == 0) {
        return;
    }
    switch (r->state) {
    case 1:
        r->state = 2;
        Dialog_SetLayout(0);
        Dialog_Start(0);
        Dialog_SetCursor(1);
        r->answer = 0;
    case 2:
        Dialog_SetChoices(1);
        Dialog_Start(0);
        r->msg = 1;
        if (r->answer > 0) {
            r->timer--;
            if (r->timer < 0) {
                Save_ResetRules();
                r->timer = 0x78;
                r->state = 3;
            }
        } else if (r->answer < 0) {
            Dialog_SetCursor(1);
            r->timer = 0x78;
            r->state = 3;
        } else {
            r->answer = Dialog_Input(1);
            r->timer = 12;
        }
        break;
    case 3:
        Dialog_SetChoices(0);
        DuelMenu_ClipGoto(gDuelMenu->level, "fl_on_start");
        Dialog_Start(1);
        Dialog_Input(0);
        r->state = 4;
        break;
    case 4:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            r->state = 0;
        }
        break;
    }
    Dialog_SetMsg(r->msg);
    Dialog_Draw(1);
}
# 956 "/src/src/menu/menu_g_c.c"
s32 DuelMenu_Run(s32 section) {
    s32 result = 1;

    DuelMenu_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            DuelMenu_Update();
            DuelMenu_UpdateStart();
        }
        DuelMenu_Draw();
        DuelMenu_UpdateReset();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gDuelMenu->flags & 8) && (gDuelMenu->flash[0].flags & 2)) {
                gDuelMenu->flags |= 8;
                gDuelMenu->talker = 0;
                gDuelMenu->voiceLine = 0;
                Voice_PlayWithSubtitle(gDuelMenu->subtitles, 0x85C7, gDuelMenu->voiceLine);
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gDuelMenu->flags & 2) {
            if (--gDuelMenu->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                ((DuelProgress * __ptr32 __uptr )gProgress)->versus = gDuelMenu->sel[0];
                ((DuelProgress * __ptr32 __uptr )gProgress)->battleType = gDuelMenu->sel[1];
                ((DuelProgress * __ptr32 __uptr )gProgress)->dpLimit = gDuelMenu->sel[2];
            }
        } else if (gDuelMenu->startState == 0 && gDuelMenu->reset.state == 0) {
            DuelMenu_Input(&result);
        }
    }
    DuelMenu_Term();
    Dma_ResetBuffers();
    return result;
}
