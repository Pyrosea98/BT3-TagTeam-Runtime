# 1 "/tmp/bt3/src/menu/menu_v_d.c"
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
# 1 "/tmp/bt3/src/menu/menu_v_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_v_d.c" 2
# 1 "include/menu/menu_w.h" 1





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
# 7 "include/menu/menu_w.h" 2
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
# 8 "include/menu/menu_w.h" 2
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
# 9 "include/menu/menu_w.h" 2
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
# 81 "include/sys/save.h"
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
# 10 "include/menu/menu_w.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 29 "include/menu/menu_w.h"
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Save_AddItem(s32 idx);
extern void GetWin_Init(void *pack, s32 lang);
# 45 "include/menu/menu_w.h"
typedef struct WItemEntry {
               u8 type;
               u8 unk1;
               u8 picture;
               u8 slots;
               s32 price;
               u32 stockLevel;
               u8 unkC[8];
               s32 flags;
               u8 unk18[0x10];
} WItemEntry;






extern s32 ItemTbl_GetClass(s32 item, WItemEntry *table);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetRect(MTextBox *box, s32 a, s32 b, s32 c, s32 d);
# 86 "include/menu/menu_w.h"
typedef struct ShopList {
                 s32 cur[4];
                 s32 tab;
                 s32 rows;
                 f32 rowsF;
                 s32 extra;
                 s32 count[4];
                 s32 ids[4][350];
                 s32 top[4];
                 s32 bottom[4];
} ShopList;
# 107 "include/menu/menu_w.h"
typedef struct Shop {
                 void * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr itemText;
                 MFlash flash[6];
                 MTexRes * __ptr32 __uptr bg;
                 MTexRes * __ptr32 __uptr guideRes[2];
                 u8 * __ptr32 __uptr tex0[15];
                 u8 * __ptr32 __uptr tex3[5];
                 u8 * __ptr32 __uptr tex1[21];
                 u8 * __ptr32 __uptr tex2[18];
                 u8 * __ptr32 __uptr tex4[6];
                 u8 * __ptr32 __uptr tex5[1];
                 s32 flags;
                 s32 cursor[6];

                 s32 timer;
                 s32 level;
                 s32 seq;
                 s32 voiceLine;
                 s32 guide;
                 s32 blink;
                 s32 talk;
                 s32 idle;
                 s32 helpItem;
                 s32 item;
                 s32 total;
                 s32 owned;
                 s32 percent;
                 f32 cloud;
                 ShopList list[2];
                 WItemEntry * __ptr32 __uptr items;
                 MTextBox box[14];
} Shop;
# 168 "include/menu/menu_w.h"
extern Shop * __ptr32 __uptr gShop;


extern void ItemHelp_Init(u32 *pack);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);


void Shop_CheckStockLevel(void);
s32 Shop_IsSoldOut(void);
s32 Shop_CanBuy(s32 item, WItemEntry *table);
void Shop_PlayVoice(void);
void Shop_SetListScissor(void);
void Shop_SetWindowScissor(void);
void Shop_ResetScissor(void);
void Shop_SwapGuide(void);
void Shop_Init(s32 section);
void Shop_Term(void);
void Shop_Draw(void);
void Shop_SetPlate(s32 flash, s32 level, s32 tab, char *label);
void Shop_Update(void);
void Shop_Input(s32 *result);
void Shop_UpdateSeq(void);
s32 Shop_Run(s32 section);

s32 EvoMode_Main(void);
# 3 "/tmp/bt3/src/menu/menu_v_d.c" 2


Shop * __ptr32 __uptr gShop = 0;







void Shop_CheckStockLevel(void) {
    s32 total = 0;
    s32 owned = 0;
    s32 i;
    s32 flags;

    if (!(gSaveData->unk1008 & 2)) {
        for (i = 0; i < 350; i++) {
            flags = gShop->items[i].flags;
            if (flags & 5) {
                continue;
            }
            if (!(flags & 0x40)) {
                continue;
            }
            if (flags & 0x100) {
                continue;
            }
            total++;
            owned += gSaveData->item[i] & 1;
        }
        if (owned == total - 1) {
            gSaveData->unk100C++;
            if ((u32)gSaveData->unk100C >= 6) {
                gSaveData->unk100C = 5;
            }
            gSaveData->unk1008 |= 1;
            gSaveData->unk1008 |= 2;
        }
    }
}


s32 Shop_IsSoldOut(void) {
    s32 ret = 1;
    s32 i;

    for (i = 0; i < gShop->list[0].count[0]; i++) {
        if (!(u8)(gSaveData->item[gShop->list[0].ids[0][i]] & 1)) {
            ret = 0;
            break;
        }
    }
    return ret;
}


s32 Shop_CanBuy(s32 item, WItemEntry *table) {
    s32 ret = 0;

    if (!(u8)(gSaveData->item[item] & 1)) {
        if (!(table[item].flags & 5)) {
            if (table[item].flags & 0x20) {
                ret = 1;
            }
        }
    }
    return ret;
}


void Shop_PlayVoice(void) {
    switch (gShop->cursor[0]) {
    case 0:
        gShop->voiceLine = gShop->guide * 15 + 1;
        break;
    case 1:
        gShop->voiceLine = gShop->guide * 15 + 3;
        break;
    }
    Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
}


void Shop_SetListScissor(void) {
    switch (gShop->cursor[0]) {
    case 0:
        Sprite_SetScissor(0, 0x200, 0x86, 0x116);
        break;
    case 1:
        Sprite_SetScissor(0, 0x200, 0x86, 0x17F);
        break;
    }
}


void Shop_SetWindowScissor(void) {
    Sprite_SetScissor(0xA4, 0x1C1, 0x3D, 0x12D);
}


void Shop_ResetScissor(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void Shop_SwapGuide(void) {
    MTexRes * __ptr32 __uptr res;

    gShop->guide ^= 1;
    res = gShop->guideRes[gShop->guide];
    switch (gShop->guide) {
    case 0:
        gShop->tex3[0] = ((res)->tex + (0) * 0x40);
        gShop->tex3[3] = ((res)->tex + (1) * 0x40);
        gShop->tex3[4] = ((res)->tex + (3) * 0x40);
        gShop->tex3[1] = 0;
        gShop->tex3[2] = 0;
        break;
    case 1:
        gShop->tex3[0] = ((res)->tex + (0) * 0x40);
        gShop->tex3[1] = ((res)->tex + (1) * 0x40);
        gShop->tex3[2] = ((res)->tex + (3) * 0x40);
        gShop->tex3[3] = 0;
        gShop->tex3[4] = 0;
        break;
    }
}






void Shop_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 k = 0;
    s32 i;
    s32 flags;

    gShop = Heap_Alloc(sizeof(Shop), 0x20, 0, 2);
    memset(gShop, 0, sizeof(Shop));
    gShop->pack = ((u8 * __ptr32 __uptr )(gMenuArc7) + ((((u32 * __ptr32 __uptr )(gMenuArc7))[section] >> 2) << 2));
    gShop->res = Sprite_Unpack(gShop->pack, 0, 0);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->bg = res;

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[31] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex0[0] = ((res)->tex + (0) * 0x40);
    gShop->tex0[2] = ((res)->tex + (1) * 0x40);
    gShop->tex0[1] = ((res)->tex + (2) * 0x40);
    gShop->tex0[3] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex0[4] = ((res)->tex + (0) * 0x40);
    gShop->tex0[7] = ((res)->tex + (1) * 0x40);
    gShop->tex0[6] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex0[5] = ((res)->tex + (0) * 0x40);
    gShop->tex0[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex0[9] = ((res)->tex + (0) * 0x40);
    gShop->tex0[13] = ((res)->tex + (1) * 0x40);
    gShop->tex0[14] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex0[10] = ((res)->tex + (0) * 0x40);
    gShop->tex0[12] = ((res)->tex + (1) * 0x40);
    gShop->tex0[11] = ((res)->tex + (2) * 0x40);
    Flash_Create(&gShop->flash[0], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[6] >> 2) << 2)), gShop->tex0);
    Flash_Play(&gShop->flash[0], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->guideRes[0] = res;
    gShop->tex3[0] = ((res)->tex + (0) * 0x40);
    gShop->tex3[3] = ((res)->tex + (1) * 0x40);
    gShop->tex3[4] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->guideRes[1] = res;
    Flash_Create(&gShop->flash[3], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[9] >> 2) << 2)), gShop->tex3);
    Flash_Play(&gShop->flash[3], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[1] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[2] = ((res)->tex + (0) * 0x40);
    gShop->tex1[3] = ((res)->tex + (1) * 0x40);
    gShop->tex1[4] = ((res)->tex + (2) * 0x40);
    gShop->tex2[14] = ((res)->tex + (0) * 0x40);
    gShop->tex2[15] = ((res)->tex + (1) * 0x40);
    gShop->tex2[16] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[5] = ((res)->tex + (0) * 0x40);
    gShop->tex1[6] = ((res)->tex + (1) * 0x40);
    gShop->tex1[18] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[7] = ((res)->tex + (0) * 0x40);
    gShop->tex1[10] = ((res)->tex + (1) * 0x40);
    gShop->tex1[8] = ((res)->tex + (2) * 0x40);
    gShop->tex1[11] = ((res)->tex + (3) * 0x40);
    gShop->tex1[0] = ((res)->tex + (4) * 0x40);
    gShop->tex2[3] = ((res)->tex + (0) * 0x40);
    gShop->tex2[6] = ((res)->tex + (1) * 0x40);
    gShop->tex2[4] = ((res)->tex + (2) * 0x40);
    gShop->tex2[7] = ((res)->tex + (3) * 0x40);
    gShop->tex2[0] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[12] = ((res)->tex + (0) * 0x40);
    gShop->tex1[9] = ((res)->tex + (1) * 0x40);
    gShop->tex1[19] = ((res)->tex + (2) * 0x40);
    gShop->tex2[8] = ((res)->tex + (0) * 0x40);
    gShop->tex2[5] = ((res)->tex + (1) * 0x40);
    gShop->tex5[0] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[17] = ((res)->tex + (0) * 0x40);
    gShop->tex1[16] = ((res)->tex + (1) * 0x40);
    gShop->tex2[13] = ((res)->tex + (0) * 0x40);
    gShop->tex2[12] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[13] = ((res)->tex + (0) * 0x40);
    gShop->tex1[14] = ((res)->tex + (0) * 0x40);
    gShop->tex2[9] = ((res)->tex + (0) * 0x40);
    gShop->tex2[10] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex1[20] = ((res)->tex + (1) * 0x40);
    gShop->tex2[17] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gShop->flash[1], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[17] >> 2) << 2)), gShop->tex1);
    Flash_Play(&gShop->flash[1], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex2[2] = ((res)->tex + (0) * 0x40);
    gShop->tex2[1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gShop->flash[2], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[19] >> 2) << 2)), gShop->tex2);
    Flash_Play(&gShop->flash[2], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex4[0] = ((res)->tex + (0) * 0x40);
    gShop->tex4[2] = ((res)->tex + (1) * 0x40);
    gShop->tex4[4] = ((res)->tex + (2) * 0x40);
    gShop->tex4[1] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gShop->tex4[3] = ((res)->tex + (0) * 0x40);
    gShop->tex4[5] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gShop->flash[4], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[29] >> 2) << 2)), gShop->tex4);
    Flash_Play(&gShop->flash[4], 1);

    Flash_Create(&gShop->flash[5], ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[33] >> 2) << 2)), gShop->tex5);
    Flash_Play(&gShop->flash[5], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[22] >> 2) << 2)), res);
    IconWin_Open();

    gShop->msgText = ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[32] >> 2) << 2));
    gShop->subtitles = ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[26] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[21] >> 2) << 2)), gShop->msgText, 1, 0);
    MsgWin_Open();

    ItemHelp_Init((u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[25] >> 2) << 2)));

    gShop->itemText = ((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[30] >> 2) << 2));
    gShop->items = (WItemEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));

    Shop_CheckStockLevel();

    for (; k < 2; k++) {
        for (i = 0; i < 350; i++) {
            flags = gShop->items[i].flags;
            if (flags & 5) {
                continue;
            }
            if (gShop->items[i].type >= 3) {
                continue;
            }
            if (!(flags & 0x40)) {
                continue;
            }
            if (k == 0) {
                if (!(flags & 0x20)) {
                    continue;
                }
                if ((u32)gSaveData->unk100C < gShop->items[i].stockLevel) {
                    continue;
                }
            }
            gShop->list[k].ids[0][gShop->list[k].count[0]] = i;
            gShop->list[k].count[0]++;
            gShop->list[k].ids[gShop->items[i].type + 1][gShop->list[k].count[gShop->items[i].type + 1]] = i;
            gShop->list[k].count[gShop->items[i].type + 1]++;
            switch (k) {
            case 0:
                break;
            case 1:
                if (!(gShop->items[i].flags & 0x100)) {
                    gShop->total++;
                    if ((u8)(gSaveData->item[i] & 1)) {
                        gShop->owned++;
                    }
                }
                break;
            }
        }
        gShop->list[k].rows = k != 0 ? 7 : 4;
        gShop->list[k].rowsF = k != 0 ? 0xe8f5c2p-21f : 0x800000p-21f;
        for (i = 0; i < 4; i++) {
            gShop->list[k].cur[i] = 0;
            gShop->list[k].top[i] = gShop->list[k].cur[i];
            gShop->list[k].bottom[i] = gShop->list[k].cur[i] + gShop->list[k].rows - 1;
        }
    }

    gShop->percent = (f32)gShop->owned / (f32)gShop->total * 0xc80000p-17f;
    if (gShop->owned != 0 && gShop->percent == 0) {
        gShop->percent = 1;
    }

    gShop->guide = Rand_Range(2);
    Shop_SwapGuide();
    gShop->voiceLine = -1;

    for (k = 0; k < 14; k++) {
        TextBox_Init(&gShop->box[k], gShop->itemText, 6);
        TextBox_SetUnk80(&gShop->box[k], 1);
        if (k < 8) {
            TextBox_SetRect(&gShop->box[k], 0, 0x200, 0x86, 0x17F);
        } else if (k < 13) {
            TextBox_SetRect(&gShop->box[k], 0, 0x200, 0x86, 0x116);
        }
    }
}
# 364 "/tmp/bt3/src/menu/menu_v_d.c"
void Shop_Term(void) {
    s32 i;

    ItemHelp_Term();
    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 6; i++) {
        Flash_Destroy(&gShop->flash[i]);
    }
    if (gShop->res != 0) {
        Heap_Free(gShop->res);
        gShop->res = 0;
    }
    if (gShop != 0) {
        Heap_Free(gShop);
        gShop = 0;
    }
}
# 400 "/tmp/bt3/src/menu/menu_v_d.c"
void Shop_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 k;
    s32 count;
    s32 rows;
    s32 pos;
    f32 scale;

    Sprite_DrawPicture(gShop->bg, 0, 0, 0x80);

    flash = &gShop->flash[0];
    for (i = 0; i < 2; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    Num_Draw(flash, "mc_pay_num_%d", 0, 7, gSaveData->money, 0x20, 0x20, 0);
    Num_Draw(flash, "mc_item_num_%d", 0, 3, gShop->percent, 0x20, 0x20, 0);

    Flash_FindLabel(flash, 0, "mc_bg_cloud", &ref);
    Flash_ClipSetCallbackA(flash, &ref, Shop_SetWindowScissor, 0);
    Flash_ClipSetCallbackB(flash, &ref, Shop_ResetScissor, 0);
    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x200;
    uv.y1 = 0x80;
    FlashAnim_Scroll(flash, &ref, &uv, &gShop->cloud, 0, (-0x91a2b3p-26f), 0x0p0f);
    Flash_FindLabel(flash, 0, "mc_ch_uron", &ref);
    Flash_ClipSetCallbackA(flash, &ref, Shop_SetWindowScissor, 0);
    Flash_ClipSetCallbackB(flash, &ref, Shop_ResetScissor, 0);

    flash = &gShop->flash[3];
    Flash_FindLabel(flash, "mc_guide_ranchi", gShop->guide != 0 ? "mc_guide_b_rnh_eye" : "mc_guide_rnh_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gShop->blink, 0);
    Flash_FindLabel(flash, "mc_guide_ranchi", gShop->guide != 0 ? "mc_guide_b_rnh_mouth" : "mc_guide_a_rnh_mouth",
                    &ref);
    FlashAnim_Talk(flash, &ref, &gShop->talk, 0);

    for (k = 0; k < 2; k++) {
        if (!(gShop->flags & (0x10 << k))) {
            continue;
        }
        flash = k != 0 ? &gShop->flash[2] : &gShop->flash[1];

        for (i = 0; i < 4; i++) {
            uv.x0 = i * 0x40;
            uv.y0 = 0;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = 0x40;
            sprintf(name, "mc_tab_btn_%d", i);
            Flash_FindLabel(flash, name, "mc_icon_tab_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_icon_tab_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_font_new_tab", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        uv.x0 = 0;
        uv.y0 = gShop->list[k].tab * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        Flash_FindLabel(flash, 0, "mc_tab_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);

        if (k == 0) {

            Flash_FindLabel(flash, "mc_list_plate_6", "mc_list_plate_off", &ref);
            Flash_ClipSetTex(flash, &ref, 2);
            uv.x0 = gShop->items[gShop->item].type * 0x40; uv.y0 = 0; uv.x1 = uv.x0 + 0x40; uv.y1 = 0x40;
            Flash_FindLabel(flash, "mc_list_plate_6", "mc_icon_item_potara", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, "mc_list_plate_6", "mc_icon_item_cost", &ref);
            if (gShop->items[gShop->item].slots != 0) {
                uv.x0 = gShop->items[gShop->item].slots * 0x20 - 0x20; uv.y0 = ItemTbl_GetClass(gShop->item, gShop->items) * 0x2A; uv.x1 = uv.x0 + 0x20; uv.y1 = uv.y0 + 0x2A; Flash_ClipSetUv(flash, &ref, &uv); Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, "mc_list_plate_6", "mc_font_new", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, "mc_list_plate_6", "mc_dammy_text", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, gShop->item, &gShop->box[13]);
        }

        for (i = 0; i < gShop->list[k].rows; i++) {
            sprintf(name, "mc_list_plate_%d", i + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 0x400, k != 0);
            if (i == 0 || i == gShop->list[k].rows - 1) {
                Flash_ClipSetCallbackA(flash, &ref, Shop_SetListScissor, 0);
                Flash_ClipSetCallbackB(flash, &ref, Shop_ResetScissor, 0);
            }
            switch (k) {
            case 0:
                if (gShop->list[k].top[gShop->list[k].tab] + i >= gShop->list[k].count[gShop->list[k].tab]) {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                    Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
                    Flash_ClipSetTex(flash, &ref, 7);
                    Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                    Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                    TextBox_AttachLine(flash, &ref, 0, 0, -1, &gShop->box[8 + i]);
                    Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                } else {
                    if (Shop_CanBuy(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)], gShop->items)) {
                        Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                    } else {
                        Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
                    }
                    Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
                    Flash_ClipSetTex(flash, &ref, 2);
                    Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
                    if (gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].slots != 0) {
                        uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].slots * 0x20 - 0x20; uv.y0 = ItemTbl_GetClass(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)], gShop->items) * 0x2A; uv.x1 = uv.x0 + 0x20; uv.y1 = uv.y0 + 0x2A; Flash_ClipSetUv(flash, &ref, &uv); Flash_ClipSetFlags(flash, &ref, 2, 1);
                    } else {
                        Flash_ClipSetFlags(flash, &ref, 2, 0);
                    }
                    Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                    TextBox_AttachLine(flash, &ref, 0, 0, gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)], &gShop->box[8 + i]);
                    uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].type * 0x40; uv.y0 = 0; uv.x1 = uv.x0 + 0x40; uv.y1 = 0x40;
                    Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetFlags(flash, &ref, 2, 1);
                }
                break;
            case 1:
                Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
                if ((u8)(gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]] & 1)) {
                    Flash_ClipSetTex(flash, &ref, 2);
                    Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                    TextBox_AttachLine(flash, &ref, 0, 0, gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)], &gShop->box[i]);
                } else {
                    Flash_ClipSetTex(flash, &ref, 7);
                    Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                    TextBox_AttachLine(flash, &ref, 0, 0, 350, &gShop->box[i]);
                }
                Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
                if (gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].slots != 0 &&
                    (u8)(gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]] & 1)) {
                    uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].slots * 0x20 - 0x20; uv.y0 = ItemTbl_GetClass(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)], gShop->items) * 0x2A; uv.x1 = uv.x0 + 0x20; uv.y1 = uv.y0 + 0x2A; Flash_ClipSetUv(flash, &ref, &uv); Flash_ClipSetFlags(flash, &ref, 2, 1);
                } else {
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                }
                uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]].type * 0x40; uv.y0 = 0; uv.x1 = uv.x0 + 0x40; uv.y1 = 0x40;
                Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                break;
            }
            Flash_FindLabel(flash, name, "mc_font_new", &ref);
            if (k != 0) {
                if (gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].top[gShop->list[k].tab] + (i)]] & 2) {
                    Flash_ClipSetFlags(flash, &ref, 2, 1);
                } else {
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                }
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }


        sprintf(name, "mc_list_plate_%d", gShop->list[k].rows + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x400, k != 0);
        Flash_ClipSetCallbackA(flash, &ref, Shop_SetListScissor, 0);
        Flash_ClipSetCallbackB(flash, &ref, Shop_ResetScissor, 0);
        switch (k) {
        case 0:
            if (gShop->list[k].extra >= gShop->list[k].count[gShop->list[k].tab]) {
                Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
                Flash_ClipSetTex(flash, &ref, 7);
            } else {
                if (Shop_CanBuy(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra], gShop->items)) {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                } else {
                    Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
                }
                Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
                Flash_ClipSetTex(flash, &ref, 2);
            }
            Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra], &gShop->box[8 + gShop->list[k].rows]);
            Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
            if (gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]].slots != 0) {
                uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]].slots * 0x20 - 0x20; uv.y0 = ItemTbl_GetClass(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra], gShop->items) * 0x2A; uv.x1 = uv.x0 + 0x20; uv.y1 = uv.y0 + 0x2A; Flash_ClipSetUv(flash, &ref, &uv); Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            break;
        case 1:
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            if ((u8)(gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]] & 1)) {
                Flash_ClipSetTex(flash, &ref, 2);
                Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                TextBox_AttachLine(flash, &ref, 0, 0, gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra], &gShop->box[gShop->list[k].rows]);
            } else {
                Flash_ClipSetTex(flash, &ref, 7);
                Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
                TextBox_AttachLine(flash, &ref, 0, 0, 350, &gShop->box[gShop->list[k].rows]);
            }
            Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
            if (gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]].slots != 0 &&
                (u8)(gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]] & 1)) {
                uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]].slots * 0x20 - 0x20; uv.y0 = ItemTbl_GetClass(gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra], gShop->items) * 0x2A; uv.x1 = uv.x0 + 0x20; uv.y1 = uv.y0 + 0x2A; Flash_ClipSetUv(flash, &ref, &uv); Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            break;
        }
        uv.x0 = gShop->items[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]].type * 0x40; uv.y0 = 0; uv.x1 = uv.x0 + 0x40; uv.y1 = 0x40;
        Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_font_new", &ref);
        if (k != 0) {
            if (gSaveData->item[gShop->list[k].ids[gShop->list[k].tab][gShop->list[k].extra]] & 2) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }


        Num_Draw(flash, "mc_shop_num_%d", 0, 7, gShop->items[gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]]].price, 0x20, 0x20, 0);


        for (i = 0; i < 2; i++) {
            uv.x0 = i * 0x20;
            uv.y0 = 0x20;
            uv.x1 = uv.x0 + 0x20;
            uv.y1 = 0x40;
            Flash_FindLabel(flash, "mc_menu_yajirusi", i != 0 ? "mc_menu_yajirusi_down" : "mc_menu_yajirusi_up", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if (i == 0) {
                Flash_ClipSetFlags(flash, &ref, 2, gShop->list[k].top[gShop->list[k].tab] != 0);
            } else if (gShop->list[k].count[gShop->list[k].tab] < gShop->list[k].rows ||
                       gShop->list[k].bottom[gShop->list[k].tab] == gShop->list[k].count[gShop->list[k].tab] - 1) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
        }


        rows = gShop->list[k].rows;
        count = gShop->list[k].count[gShop->list[k].tab];
        if (count < rows) {
            count = rows;
        }
        pos = gShop->list[k].rowsF * 0x800000p-18f * gShop->list[k].top[gShop->list[k].tab] / count;
        scale = (f32)rows / count * gShop->list[k].rowsF;
        Flash_FindLabel(flash, 0, "mc_scroll_bar_point", &ref);
        Flash_ClipSetScale(flash, &ref, 0x800000p-23f, scale);
        Flash_ClipSetOffset(flash, &ref, 0, pos);
    }

    flash = &gShop->flash[4];
    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_reconfir_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_reconfir_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_reconfir_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    IconWin_Draw();
    if (gShop->flags & 0x80) {
        MsgWin_Draw(0, 0, gShop->voiceLine);
        Flash_Draw(&gShop->flash[0]);
        Flash_Draw(&gShop->flash[2]);
        Flash_Draw(&gShop->flash[1]);
        Flash_Draw(&gShop->flash[3]);
    } else {
        Flash_Draw(&gShop->flash[0]);
        Flash_Draw(&gShop->flash[2]);
        Flash_Draw(&gShop->flash[1]);
        Flash_Draw(&gShop->flash[3]);
        MsgWin_Draw(0, 0, gShop->voiceLine);
    }
    Font_FlushAll();
    Flash_Draw(&gShop->flash[4]);
    Flash_Draw(&gShop->flash[5]);
    ItemHelp_Draw(gShop->helpItem);
}





void Shop_SetPlate(s32 flash, s32 level, s32 tab, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr fl = &gShop->flash[flash];

    switch (level) {
    case 0:
        sprintf(name, "menu_plate_%d", gShop->cursor[0] + 1);
        break;
    case 1:
        if (tab != 0) {
            sprintf(name, "mc_tab_btn_%d", gShop->list[0].tab);
        } else {
            sprintf(name, "mc_list_plate_%d", gShop->list[0].cur[gShop->list[0].tab] - gShop->list[0].top[gShop->list[0].tab] + 1);
        }
        break;
    case 2:
        if (tab != 0) {
            sprintf(name, "mc_tab_btn_%d", gShop->list[1].tab);
        } else {
            sprintf(name, "mc_list_plate_%d", gShop->list[1].cur[gShop->list[1].tab] - gShop->list[1].top[gShop->list[1].tab] + 1);
        }
        break;
    case 4:
        sprintf(name, "mc_reconfir_plate_%d", gShop->cursor[4] + 1);
        break;
    }
    Flash_FindLabel(fl, 0, name, &ref);
    Flash_ClipGotoLabel(fl, &ref, label);
}


void Shop_Update(void) {
    s32 i;

    if (gShop->seq == 0 && (gShop->flags & 8)) {
        if (gShop->voiceLine == gShop->guide * 15 + 0 ||
            gShop->voiceLine == gShop->guide * 15 + 2) {
            if (Voice_GetStat(0) == 5) {
                Shop_PlayVoice();
            }
        }
    }
    for (i = 0; i < 6; i++) {
        Flash_Advance(&gShop->flash[i]);
    }
}
# 762 "/tmp/bt3/src/menu/menu_v_d.c"
static int shopNotice;
static int shop_commit(int);

void Shop_Input(s32 *result) {
    if (!(gShop->flash[0].flags & 2)) {
        return;
    }
    if (!(gShop->flags & 4)) {
        Shop_SetPlate(0, 0, 0, "fl_on_start");
        gShop->flags |= 4;
    }
    switch (gShop->level) {
    case 0:
        if (gPad[0].gameRepeat & 0x00000008) {
            gShop->idle = 0;
            Shop_SetPlate(0, 0, 0, "fl_off_start");
            gShop->cursor[gShop->level]--;
            if (gShop->cursor[gShop->level] < 0) {
                gShop->cursor[gShop->level] = 1;
            }
            Shop_SetPlate(0, 0, 0, "fl_on_start");
            Shop_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            gShop->idle = 0;
            Shop_SetPlate(0, 0, 0, "fl_off_start");
            gShop->cursor[gShop->level]++;
            if (gShop->cursor[gShop->level] >= 2) {
                gShop->cursor[gShop->level] = 0;
            }
            Shop_SetPlate(0, 0, 0, "fl_on_start");
            Shop_PlayVoice();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            gShop->idle = 0;
            Shop_SetPlate(0, 0, 0, "fl_ok");
            switch (gShop->cursor[gShop->level]) {
            case 0:
                if (gShop->percent == 100) {
                    gShop->voiceLine = gShop->guide * 15 + (12); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                    Snd_PlaySe(1, 7);
                } else if (Shop_IsSoldOut()) {
                    gShop->voiceLine = gShop->guide * 15 + (10); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                    Snd_PlaySe(1, 7);
                } else {
                    Flash_GotoLabel(&gShop->flash[0], "fl_list_in", 1);
                    Flash_GotoLabel(&gShop->flash[1], "fl_list_in", 1);
                    Flash_GotoLabel(&gShop->flash[3], "fl_list_in", 1);
                    gShop->seq = 151;
                    Shop_SetPlate(1, 1, 0, "fl_on_start");
                    Shop_SetPlate(1, 1, 1, "fl_on_start");
                    gShop->flags |= 0x10;
                    gShop->flags &= ~0x20;
                    gShop->voiceLine = gShop->guide * 15 + (5); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                    gShop->level = 1;
                    Snd_PlaySe(1, 1);
                }
                break;
            case 1:
                Flash_GotoLabel(&gShop->flash[0], "fl_list_in", 1);
                Flash_GotoLabel(&gShop->flash[2], "fl_list_in", 1);
                MsgWin_Close();
                Flash_GotoLabel(&gShop->flash[3], "fl_out", 1);
                gShop->flags |= 0x20;
                gShop->flags &= ~0x10;
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Shop_SetPlate(2, 2, 1, "fl_on_start");
                gShop->level = 2;
                Snd_PlaySe(1, 1);
                break;
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            gShop->idle = 0;
            gShop->seq = 51;
            *result = 0;
            Snd_PlaySe(1, 2);
        } else {
            gShop->idle++;
            if (gShop->idle == 3600) {
                gShop->seq = 1;
                gShop->idle = 0;
            }
        }
        break;

    case 1:
        if ((gPad[0].status != 1 ? (gPad[0].gameRepeat & 0x00004000) : ((gPad[0].gameRepeat & 0x00000008) && (gPad[0].gameHeld & 0x00000800)))) {
            if (gShop->list[0].cur[gShop->list[0].tab] > 0) {
                Shop_SetPlate(1, 1, 0, "fl_off_start");
                gShop->list[0].cur[gShop->list[0].tab] -= 4;
                if (gShop->list[0].cur[gShop->list[0].tab] < gShop->list[0].top[gShop->list[0].tab]) {
                    if (gShop->list[0].cur[gShop->list[0].tab] < 4) {
                        gShop->list[0].extra = gShop->list[0].top[gShop->list[0].tab];
                        gShop->list[0].cur[gShop->list[0].tab] = 0;
                        gShop->list[0].top[gShop->list[0].tab] = 0;
                        gShop->list[0].bottom[gShop->list[0].tab] = 3;
                    } else {

                        gShop->list[0].extra = gShop->list[1].top[gShop->list[1].tab];
                        gShop->list[0].top[gShop->list[0].tab] -= 4;
                        gShop->list[0].bottom[gShop->list[0].tab] -= 4;
                    }
                }
                Shop_SetPlate(1, 1, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if ((gPad[0].status != 1 ? (gPad[0].gameRepeat & 0x00010000) : ((gPad[0].gameRepeat & 0x00000004) && (gPad[0].gameHeld & 0x00000800)))) {
            if (gShop->list[0].cur[gShop->list[0].tab] < gShop->list[0].count[gShop->list[0].tab] - 1) {
                Shop_SetPlate(1, 1, 0, "fl_off_start");
                gShop->list[0].cur[gShop->list[0].tab] += 4;
                if (gShop->list[0].cur[gShop->list[0].tab] > gShop->list[0].count[gShop->list[0].tab] - 1) {
                    gShop->list[0].cur[gShop->list[0].tab] = gShop->list[0].count[gShop->list[0].tab] - 1;
                }
                if (gShop->list[0].bottom[gShop->list[0].tab] < gShop->list[0].cur[gShop->list[0].tab]) {
                    if (gShop->list[0].cur[gShop->list[0].tab] > gShop->list[0].count[gShop->list[0].tab] - 5) {
                        gShop->list[0].cur[gShop->list[0].tab] = gShop->list[0].count[gShop->list[0].tab] - 1;
                        gShop->list[0].extra = gShop->list[0].bottom[gShop->list[0].tab];
                        gShop->list[0].top[gShop->list[0].tab] = gShop->list[0].count[gShop->list[0].tab] - 4;
                        gShop->list[0].bottom[gShop->list[0].tab] = gShop->list[0].count[gShop->list[0].tab] - 1;
                    } else {
                        gShop->list[0].extra = gShop->list[0].bottom[gShop->list[0].tab];
                        gShop->list[0].top[gShop->list[0].tab] += 4;
                        gShop->list[0].bottom[gShop->list[0].tab] += 4;
                    }
                }
                Shop_SetPlate(1, 1, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000008) {
            if (gShop->list[0].cur[gShop->list[0].tab] > 0) {
                Shop_SetPlate(1, 1, 0, "fl_off_start");
                gShop->list[0].cur[gShop->list[0].tab]--;
                if (gShop->list[0].cur[gShop->list[0].tab] < gShop->list[0].top[gShop->list[0].tab]) {
                    Flash_GotoLabel(&gShop->flash[1], "fl_list_down", 1);
                    gShop->list[0].extra = gShop->list[0].bottom[gShop->list[0].tab];
                    gShop->list[0].top[gShop->list[0].tab]--;
                    gShop->list[0].bottom[gShop->list[0].tab]--;
                }
                Shop_SetPlate(1, 1, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gShop->list[0].cur[gShop->list[0].tab] < gShop->list[0].count[gShop->list[0].tab] - 1) {
                Shop_SetPlate(1, 1, 0, "fl_off_start");
                gShop->list[0].cur[gShop->list[0].tab]++;
                if (gShop->list[0].cur[gShop->list[0].tab] > gShop->list[0].bottom[gShop->list[0].tab]) {
                    Flash_GotoLabel(&gShop->flash[1], "fl_list_up", 1);
                    gShop->list[0].extra = gShop->list[0].top[gShop->list[0].tab];
                    gShop->list[0].top[gShop->list[0].tab]++;
                    gShop->list[0].bottom[gShop->list[0].tab]++;
                }
                Shop_SetPlate(1, 1, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000001) {
            Shop_SetPlate(1, 1, 0, "fl_off_start");
            Shop_SetPlate(1, 1, 1, "fl_off_start");
            gShop->list[0].tab--;
            if (gShop->list[0].tab < 0) {
                gShop->list[0].tab = 4 - 1;
            }
            Shop_SetPlate(1, 1, 0, "fl_on_start");
            Shop_SetPlate(1, 1, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000002) {
            Shop_SetPlate(1, 1, 0, "fl_off_start");
            Shop_SetPlate(1, 1, 1, "fl_off_start");
            gShop->list[0].tab++;
            if (gShop->list[0].tab >= 4) {
                gShop->list[0].tab = 0;
            }
            Shop_SetPlate(1, 1, 0, "fl_on_start");
            Shop_SetPlate(1, 1, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Shop_SetPlate(1, 1, 0, "fl_ok");
            if (Shop_CanBuy(gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]], gShop->items)) {

                shopNotice=0;

                gShop->cursor[4] = 1;
                Shop_SetPlate(4, 4, 0, "fl_on_start");
                Flash_GotoLabel(&gShop->flash[4], "fl_window_in", 1);
                gShop->voiceLine = gShop->guide * 15 + (6); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                gShop->level = 4;
                Snd_PlaySe(1, 1);
            } else {
                gShop->voiceLine = gShop->guide * 15 + (11); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            Flash_GotoLabel(&gShop->flash[1], "fl_list_out", 1);
            Flash_GotoLabel(&gShop->flash[3], "fl_list_out", 1);
            Flash_GotoLabel(&gShop->flash[0], "fl_list_out", 1);
            gShop->seq = 151;
            Shop_SetPlate(1, 1, 0, "fl_off_start");
            Shop_SetPlate(1, 1, 1, "fl_off_start");
            gShop->voiceLine = gShop->guide * 15 + (4); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            gShop->level = 0;
            Snd_PlaySe(1, 2);
        }
        break;

    case 2:
        if ((gPad[0].status != 1 ? (gPad[0].gameRepeat & 0x00004000) : ((gPad[0].gameRepeat & 0x00000008) && (gPad[0].gameHeld & 0x00000800)))) {
            if (gShop->list[1].cur[gShop->list[1].tab] > 0) {
                Shop_SetPlate(2, 2, 0, "fl_off_start");
                gShop->list[1].cur[gShop->list[1].tab] -= 7;
                if (gShop->list[1].cur[gShop->list[1].tab] < gShop->list[1].top[gShop->list[1].tab]) {
                    if (gShop->list[1].cur[gShop->list[1].tab] < 7) {
                        gShop->list[1].extra = gShop->list[1].top[gShop->list[1].tab];
                        gShop->list[1].cur[gShop->list[1].tab] = 0;
                        gShop->list[1].top[gShop->list[1].tab] = 0;
                        gShop->list[1].bottom[gShop->list[1].tab] = 6;
                    } else {
                        gShop->list[1].extra = gShop->list[1].top[gShop->list[1].tab];
                        gShop->list[1].top[gShop->list[1].tab] -= 7;
                        gShop->list[1].bottom[gShop->list[1].tab] -= 7;
                    }
                }
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if ((gPad[0].status != 1 ? (gPad[0].gameRepeat & 0x00010000) : ((gPad[0].gameRepeat & 0x00000004) && (gPad[0].gameHeld & 0x00000800)))) {
            if (gShop->list[1].cur[gShop->list[1].tab] < gShop->list[1].count[gShop->list[1].tab] - 1) {
                Shop_SetPlate(2, 2, 0, "fl_off_start");
                gShop->list[1].cur[gShop->list[1].tab] += 7;
                if (gShop->list[1].bottom[gShop->list[1].tab] < gShop->list[1].cur[gShop->list[1].tab]) {
                    if (gShop->list[1].cur[gShop->list[1].tab] > gShop->list[1].count[gShop->list[1].tab] - 8) {
                        gShop->list[1].cur[gShop->list[1].tab] = gShop->list[1].count[gShop->list[1].tab] - 1;
                        gShop->list[1].extra = gShop->list[1].bottom[gShop->list[1].tab];
                        gShop->list[1].top[gShop->list[1].tab] = gShop->list[1].count[gShop->list[1].tab] - 7;
                        gShop->list[1].bottom[gShop->list[1].tab] = gShop->list[1].count[gShop->list[1].tab] - 1;
                    } else {
                        gShop->list[1].extra = gShop->list[1].bottom[gShop->list[1].tab];
                        gShop->list[1].top[gShop->list[1].tab] += 7;
                        gShop->list[1].bottom[gShop->list[1].tab] += 7;
                    }
                }
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000008) {
            if (gShop->list[1].cur[gShop->list[1].tab] > 0) {
                Shop_SetPlate(2, 2, 0, "fl_off_start");
                gShop->list[1].cur[gShop->list[1].tab]--;
                if (gShop->list[1].cur[gShop->list[1].tab] < gShop->list[1].top[gShop->list[1].tab]) {
                    Flash_GotoLabel(&gShop->flash[2], "fl_list_down", 1);
                    gShop->list[1].extra = gShop->list[1].bottom[gShop->list[1].tab];
                    gShop->list[1].top[gShop->list[1].tab]--;
                    gShop->list[1].bottom[gShop->list[1].tab]--;
                }
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000004) {
            if (gShop->list[1].cur[gShop->list[1].tab] < gShop->list[1].count[gShop->list[1].tab] - 1) {
                Shop_SetPlate(2, 2, 0, "fl_off_start");
                gShop->list[1].cur[gShop->list[1].tab]++;
                if (gShop->list[1].cur[gShop->list[1].tab] > gShop->list[1].bottom[gShop->list[1].tab]) {
                    Flash_GotoLabel(&gShop->flash[2], "fl_list_up", 1);
                    gShop->list[1].extra = gShop->list[1].top[gShop->list[1].tab];
                    gShop->list[1].top[gShop->list[1].tab]++;
                    gShop->list[1].bottom[gShop->list[1].tab]++;
                }
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 0x00000001) {
            Shop_SetPlate(2, 2, 0, "fl_off_start");
            Shop_SetPlate(2, 2, 1, "fl_off_start");
            gShop->list[1].tab--;
            if (gShop->list[1].tab < 0) {
                gShop->list[1].tab = 4 - 1;
            }
            Shop_SetPlate(2, 2, 0, "fl_on_start");
            Shop_SetPlate(2, 2, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000002) {
            Shop_SetPlate(2, 2, 0, "fl_off_start");
            Shop_SetPlate(2, 2, 1, "fl_off_start");
            gShop->list[1].tab++;
            if (gShop->list[1].tab >= 4) {
                gShop->list[1].tab = 0;
            }
            Shop_SetPlate(2, 2, 0, "fl_on_start");
            Shop_SetPlate(2, 2, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Shop_SetPlate(2, 2, 0, "fl_ok");
            if ((u8)(gSaveData->item[gShop->list[1].ids[gShop->list[1].tab][gShop->list[1].cur[gShop->list[1].tab]]] & 1)) {
                ItemHelp_Open();
                gShop->cursor[3] = gShop->level;
                gShop->helpItem = gShop->list[1].ids[gShop->list[1].tab][gShop->list[1].cur[gShop->list[1].tab]];
                gSaveData->item[gShop->helpItem] &= ~2;
                gShop->level = 3;
                Snd_PlaySe(1, 1);
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            Flash_GotoLabel(&gShop->flash[2], "fl_list_out", 1);
            MsgWin_Open();
            Flash_GotoLabel(&gShop->flash[3], "fl_in", 1);
            Flash_GotoLabel(&gShop->flash[0], "fl_list_out", 1);
            Shop_SetPlate(2, 2, 0, "fl_off_start");
            Shop_SetPlate(2, 2, 1, "fl_off_start");
            gShop->voiceLine = gShop->guide * 15 + (4); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            gShop->level = 0;
            Snd_PlaySe(1, 2);
        }
        break;

    case 3:
        if (gPad[0].gamePressed & (0x00000200 | 0x00000400)) {
            ItemHelp_Close();
            switch (gShop->cursor[3]) {
            case 2:
                Shop_SetPlate(2, 2, 0, "fl_on_start");
                Shop_SetPlate(2, 2, 1, "fl_on_start");
                break;
            case 4:
                Shop_SetPlate(4, 4, 0, "fl_on_start");
                break;
            }
            gShop->level = gShop->cursor[3];
            Snd_PlaySe(1, 2);
        }
        break;

    case 4:
        if (gPad[0].gameRepeat & 0x00000008) {
            Shop_SetPlate(4, 4, 0, "fl_off_start");
            gShop->cursor[gShop->level]--;
            if (gShop->cursor[gShop->level] < 0) {
                gShop->cursor[gShop->level] = 2;
            }
            Shop_SetPlate(4, 4, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            Shop_SetPlate(4, 4, 0, "fl_off_start");
            gShop->cursor[gShop->level]++;
            if (gShop->cursor[gShop->level] >= 3) {
                gShop->cursor[gShop->level] = 0;
            }
            Shop_SetPlate(4, 4, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000200) {
            switch (gShop->cursor[gShop->level]) {
            case 0:
                if ((u32)gSaveData->money < (u32)gShop->items[gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]]].price) {

                    shopNotice=2;

                    gShop->voiceLine = gShop->guide * 15 + (8); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
                    Snd_PlaySe(1, 7);
                } else {

                    if(!shop_commit(gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]])){Snd_PlaySe(1,7);break;}

                    Shop_SetPlate(4, 4, 0, "fl_ok");
                    Flash_GotoLabel(&gShop->flash[1], "fl_get_in", 1);
                    Flash_GotoLabel(&gShop->flash[4], "fl_window_out", 1);
                    gShop->item = gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]];




                    gShop->owned++;
                    gShop->percent = (f32)gShop->owned / (f32)gShop->total * 0xc80000p-17f;
                    if (gShop->owned != 0 && gShop->percent == 0) {
                        gShop->percent = 1;
                    }

                    gProgress->flags &= ~1;



                    gShop->level = 5;
                    Snd_PlaySe(1, 1);
                }
                break;
            case 1:
                Flash_GotoLabel(&gShop->flash[4], "fl_window_out", 1);
                Shop_SetPlate(4, 4, 0, "fl_ok");
                gShop->level = 1;
                Snd_PlaySe(1, 2);
                break;
            case 2:
                Shop_SetPlate(4, 4, 0, "fl_ok");
                ItemHelp_Open();
                gShop->cursor[3] = gShop->level;
                gShop->helpItem = gShop->list[0].ids[gShop->list[0].tab][gShop->list[0].cur[gShop->list[0].tab]];
                gShop->level = 3;
                Snd_PlaySe(1, 1);
                break;
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            Flash_GotoLabel(&gShop->flash[4], "fl_window_out", 1);
            Shop_SetPlate(4, 4, 0, "fl_off_start");
            gShop->level = 1;
            Snd_PlaySe(1, 2);
        }
        break;

    case 5:
        if (gPad[0].gamePressed & 0x00000200) {
            if (gShop->percent == 100) {
                gShop->seq = 101;
            } else {
                gShop->voiceLine = gShop->guide * 15 + (7); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            }
            Flash_GotoLabel(&gShop->flash[1], "fl_get_out", 1);
            gShop->level = 1;
            Snd_PlaySe(1, 1);
        }
        break;
    }
}






void Shop_UpdateSeq(void) {
    if (gShop->seq == 0) {
        return;
    }
    switch (gShop->seq) {
    case 1:
        Flash_GotoLabel(&gShop->flash[3], "fl_out", 1);
        gShop->seq++;
        break;
    case 2:
        if (gShop->flash[3].trig & 1) {
            gShop->seq++;
        }
        break;
    case 3:
        gShop->voiceLine = gShop->guide * 15 + (13); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
        gShop->seq++;
        break;
    case 4:
        if (Voice_GetStat(0) == 5) {
            Snd_PlaySe(2, 0x23);
            Shop_SwapGuide();
            gShop->seq++;
        }
        break;
    case 5:
        Flash_GotoLabel(&gShop->flash[3], "fl_in", 1);
        gShop->seq++;
        break;
    case 6:
        if (gShop->flash[3].trig & 1) {
            gShop->voiceLine = gShop->guide * 15 + (0); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            gShop->seq++;
        }
        break;
    case 7:
        gShop->seq = 0;
        break;

    case 51:
        gShop->voiceLine = gShop->guide * 15 + (14); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
        gShop->seq++;
        break;
    case 52:
        if (Voice_GetStat(0) == 5) {
            gShop->seq++;
        } else if (gPad[0].gamePressed & 0x00000200) {
            gShop->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            gShop->seq++;
            Snd_PlaySe(1, 2);
        }
        break;
    case 53:
        ColorFade_StartOut(0, 0, 0, 0x14);
        Flash_GotoLabel(&gShop->flash[0], "fl_out", 1);
        gShop->seq = 0;
        break;

    case 101:
        gShop->seq++;

    case 102:
        if (gShop->flash[1].trig & 1) {
            Flash_GotoLabel(&gShop->flash[5], "fl_font_complete_in", 1);
            gShop->seq++;
        }
        break;
    case 103:
        if (gShop->flash[5].trig & 2) {
            gShop->voiceLine = gShop->guide * 15 + (9); Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            gShop->seq++;
        }
        break;
    case 104:
        if (gPad[0].gamePressed & 0x00000200) {
            Flash_GotoLabel(&gShop->flash[5], "fl_font_complete_out", 1);
            gShop->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 105:
        if (gShop->flash[5].trig & 2) {
            gShop->seq++;
        }
        break;
    case 106:
        Flash_GotoLabel(&gShop->flash[1], "fl_list_out", 1);
        Flash_GotoLabel(&gShop->flash[3], "fl_list_out", 1);
        Flash_GotoLabel(&gShop->flash[0], "fl_list_out", 1);
        Shop_SetPlate(1, 1, 0, "fl_off_start");
        Shop_SetPlate(1, 1, 1, "fl_off_start");
        gShop->level = 0;
        gShop->seq = 0;
        break;

    case 151:
        gShop->seq++;

    case 152:
        if (gShop->flash[3].trig & 2) {
            gShop->seq++;
        }
        break;
    case 153:
        gShop->seq = 0;
        if (gShop->flags & 0x80) {
            gShop->flags ^= 0x80;
        } else {
            gShop->flags |= 0x80;
        }
        break;
    }
}


# 1 "port/include/shop_view.h" 1


typedef struct {
    int voice;
    char speech[512];
    int active,level,guide,menu,choice,tab,count,first,selected,rows,money,owned,total,status,price,pageWithSquare;
    char labels[7][192],detail[768],item[192];
    int prices[7],has[7];
} ShopView;



void Port_ShopPublish(const ShopView *view);
# 1305 "/tmp/bt3/src/menu/menu_v_d.c" 2
extern int PortA11y_Utf8(char *,int,const u16 *);
extern int Port_PcSaveCommit(const void *);
extern void Port_PcSaveSetView(int);
extern s32 McCard_Checksum(u32 *,s32,s32);
static int shopNotice;
static int shop_commit(int id) {
    SaveData next;
    if (!Shop_CanBuy(id,gShop->items) || gShop->items[id].price<0 ||
        gSaveData->money<gShop->items[id].price) return 0;
    next=*gSaveData;
    next.item[id]|=1|2;
    next.money-=gShop->items[id].price;
    McCard_Checksum((u32 * __ptr32 __uptr )&next,0x4000,1);
    if (!Port_PcSaveCommit(&next)) { shopNotice=3; Port_PcSaveSetView(3); return 0; }
    *gSaveData=next;
    shopNotice=0;
    Port_PcSaveSetView(6);
    return 1;
}
static void shop_string(char *dst,int cap,u32 *pack,int index) {
    if(pack && index>=0 && index+1<(int)(pack[1]>>2)) {
        const u16 * __ptr32 __uptr line=(const u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[index+1] >> 2) << 2));
        if(line && *line==0xfeff) PortA11y_Utf8(dst,cap,line);
    }
}
static void shop_publish(void) {
    ShopView v={0};
    int collection=gShop->level==2 || (gShop->level==3 && gShop->cursor[3]==2);
    ShopList * __ptr32 __uptr list=&gShop->list[collection];
    int tab=list->tab,i,id=-1;
    v.voice=-1;
    if ((unsigned)gShop->voiceLine<2*15 && Voice_GetStat(0)!=5) {
        v.voice=gShop->voiceLine;
        shop_string(v.speech,sizeof v.speech,gShop->msgText,v.voice);
        for(char * __ptr32 __uptr p=v.speech;*p;p++)if(*p=='\n'||*p=='\r')*p=' ';
    }
    v.active=1;v.guide=gShop->guide;v.level=gShop->level;v.menu=gShop->cursor[0];v.choice=gShop->cursor[4];
    v.pageWithSquare=(gPad[0].status==1); v.money=gSaveData->money;v.owned=gShop->owned;v.total=gShop->total;v.status=shopNotice;
    if (tab>=0 && tab<4) {
        v.tab=tab; v.count=list->count[tab];v.first=list->top[tab];v.selected=list->cur[tab];
        for(i=v.first;i>=0 && i<v.count && i<v.first+list->rows && v.rows<7;i++){
            int item=list->ids[tab][i],row=v.rows++;
            v.has[row]=(gSaveData->item[item]&1)!=0;
            shop_string(v.labels[row],sizeof(v.labels[row]),gShop->itemText,collection&&!v.has[row]?350:item);
            v.prices[row]=gShop->items[item].price;
        }
        if(v.selected>=0 && v.selected<v.count) id=list->ids[tab][v.selected];
    }
    if(v.level==3)id=gShop->helpItem;
    if(v.level==5)id=gShop->item;
    if(id>=0 && id<350 && (!collection || (gSaveData->item[id]&1))){
        u32 * __ptr32 __uptr help=(u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gShop->res) + ((((u32 * __ptr32 __uptr )(gShop->res))[25] >> 2) << 2));
        shop_string(v.item,sizeof(v.item),gShop->itemText,id);
        shop_string(v.detail,sizeof(v.detail),(u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(help) + ((((u32 * __ptr32 __uptr )(help))[5] >> 2) << 2)),id);
        v.price=gShop->items[id].price;
    }
    Port_ShopPublish(&v);
}



s32 Shop_Run(s32 section) {
    s32 result = 1;

    Shop_Init(section);

    shopNotice=0; Bgm_Play(0xD48+65219);

    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            Shop_Update();
            Shop_UpdateSeq();
        }
        Shop_Draw();

        shop_publish();

        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gShop->flags & 8) && (gShop->flash[0].flags & 2)) {
                gShop->flags |= 8;
                if (gSaveData->unk1008 & 1) {
                    gShop->voiceLine = gShop->guide * 15 + 2;
                    gSaveData->unk1008 &= ~1;
                } else {
                    gShop->voiceLine = gShop->guide * 15 + 0;
                }
                Voice_PlayWithSubtitle(gShop->subtitles, 0x86DB, gShop->voiceLine);
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gShop->flags & 2) {
            if (--gShop->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gShop->seq == 0) {
            Shop_Input(&result);
        }
    }

    Port_ShopPublish(0);

    Shop_Term();
    Dma_ResetBuffers();
    return result;
}
