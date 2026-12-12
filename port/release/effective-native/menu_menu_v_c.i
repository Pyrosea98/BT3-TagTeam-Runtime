# 1 "/src/src/menu/menu_v_c.c"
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
# 1 "/src/src/menu/menu_v_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_v_c.c" 2
# 1 "include/menu/menu_v.h" 1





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
# 7 "include/menu/menu_v.h" 2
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
# 8 "include/menu/menu_v.h" 2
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
# 9 "include/menu/menu_v.h" 2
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
# 10 "include/menu/menu_v.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 30 "include/menu/menu_v.h"
typedef struct VItemEntry {
               u8 type;
               u8 group;
               u8 picture;
               u8 slots;
               u8 unk4[4];
               u32 stockLevel;
               u8 unkC[8];
               s32 flags;
               u8 unk18[0x10];
} VItemEntry;






extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern s32 ItemTbl_GetClass(s32 item, VItemEntry *table);





typedef struct VItemList {
                 s32 cur[4];
                 s32 tab;
                 s32 rows;
                 f32 rowsF;
                 s32 edge;
                 s32 count[4];
                 s32 ids[4][350];
                 s32 top[4];
                 s32 bottom[4];
} VItemList;





typedef struct VChrEntry {
               s32 unk0[2];
               u16 flags;
               u16 costumes;
               u16 cost;
               u16 baseLevel;
               s32 exp[7];
               u8 unk2C[0x10];
} VChrEntry;


typedef struct VChrCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} VChrCell;


typedef struct VChrGridList {
               s32 count;
               s32 unk4[3];
               VChrCell cell[1];
} VChrGridList;


typedef struct VItemSet {
    u16 id[8];
} VItemSet;


typedef struct VSaveCustom {
               VItemSet set[3];
               s32 exp;
               u16 level;
               u16 unk36;
} VSaveCustom;

typedef struct VSaveBody {
                 u8 unk8[0x1800];
                 VSaveCustom custom[97];
                 u8 unk2D40[0x188];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
} VSaveBody;

typedef struct VSave {
               s32 sum[2];
               VSaveBody body;
} VSave;




typedef struct EvoZSide {
               s32 col;
               s32 row;
               s32 unk8[10];
               s32 chip[7];
               s32 prevChip[7];
               s32 flags;
               s32 chara;
               s32 mask;
} EvoZSide;





typedef struct EvoZDialog {
               s32 state;
               s32 answer;
               s32 timer;
               s32 msg;
} EvoZDialog;



typedef struct EvoZ {
                 u32 * __ptr32 __uptr  pack;
                 u32 * __ptr32 __uptr  res;
                 void * __ptr32 __uptr  faceFile;
                 MTexRes * __ptr32 __uptr  faceRes;
                 void * __ptr32 __uptr  chipFile;
                 MTexRes * __ptr32 __uptr  chipRes;
                 u32 * __ptr32 __uptr  chipPack;
                 void * __ptr32 __uptr  dialogText;
                 void * __ptr32 __uptr  text[3];
                 MFlash flash[3];
                 MTexRes * __ptr32 __uptr  chipTex;
                 u8 * __ptr32 __uptr  tex0[43];
                 u8 * __ptr32 __uptr  tex1[25];
                 u8 * __ptr32 __uptr  tex2[26];
                 s32 flags;
                 s32 cur[11];
                 s32 leaveTimer;
                 s32 state;
                 s32 faceState;
                 s32 listSide;
                 s32 helpItem;
                 s32 zp;
                 s32 set;
                 s32 lastTab;
                 s32 curItem;
                 s32 rowsUsed;
                 EvoZDialog dialog;
                 s32 unk294[3];
                 EvoZSide sideRec;
                 EvoZSide * __ptr32 __uptr  side;
                 s32 gridCount;
                 VChrCell * __ptr32 __uptr  grid;
                 s32 cellCount;
                 VChrCell cells[165];
                 s32 rows;
                 f32 faceAlpha;
                 s32 capacity;
                 s32 fits;
                 s32 kind;
                 s32 exp;
                 s32 nextExp;
                 s32 expLeft;
                 s32 bonus[5];
                 f32 expBar;
                 s32 unk1A90[2];
                 VItemList list;
                 VItemEntry * __ptr32 __uptr  items;
                 MTextBox box[18];
                 s32 seTimer;
} EvoZ;
# 230 "include/menu/menu_v.h"
extern void PassWin_Init(void *pack);
extern void PassWin_OpenEx(u16 *ids, s32 chara, s32 level);
extern void PassWin_Close(void);
extern void ChrGrid_MoveLeft(VChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(VChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(VChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(VChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void Dialog_Start(s32 kind);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetLayout(s32 layout);
extern void Dialog_SetCursor(s32 cursor);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsg(s32 idx);
extern s32 Dialog_IsClosed(void);
extern void Dialog_Draw(s32 visible);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec);
extern s32 ChrTbl_GetExp(s32 chara, s32 slot);
extern s32 ChrTbl_GetMaxExp(s32 chara);
extern s32 ItemSet_Fit(u16 *ids, VItemEntry *table, s32 capacity, s32 *used);
extern void ItemSet_GetBonus(u16 *ids, VItemEntry *table, s32 *out);
extern s32 ItemTbl_CanEquip(s32 item, s32 chara, VItemEntry *table);

void EvoZ_Load(EvoZ *ez, s32 section);
void EvoZ_ClipGoto(EvoZ *ez, s32 flash, s32 kind, s32 sub, char *label);
void EvoZ_Input(EvoZ *ez, s32 *result);
void EvoZ_UpdateDialog(EvoZ *ez);
void EvoZ_ToggleList(EvoZ *ez);
s32 EvoZ_Pow(s32 base, s32 exp);
s32 EvoZ_GetLevelExp(EvoZ *ez, s32 chara, s32 cell);
void EvoZ_RefreshStatus(EvoZ *ez);
void EvoZ_SetRowChips(EvoZ *ez);
void EvoZ_UpdateFace(EvoZ *ez);
void EvoZ_RequestFace(EvoZ *ez);
s32 EvoZ_CanEquip(EvoZ *ez, s32 item);
void EvoZ_RemoveItem(EvoZ *ez);
void EvoZ_RemoveAllItems(EvoZ *ez);





typedef struct ItemHelp {
                void * __ptr32 __uptr nameText;
                void * __ptr32 __uptr descText;
                MFlash flash[1];
                u8 * __ptr32 __uptr tex[12];
                VItemEntry * __ptr32 __uptr items;
                MTextBox name;
                MTextBox desc;
} ItemHelp;

extern ItemHelp * __ptr32 __uptr gItemHelp;

void ItemHelp_Init(u32 *pack);
void ItemHelp_Term(void);
void ItemHelp_Draw(s32 item);
void ItemHelp_Open(void);
void ItemHelp_Close(void);




extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_SetRect(MTextBox *box, s32 a, s32 b, s32 c, s32 d);
# 3 "/src/src/menu/menu_v_c.c" 2


ItemHelp * __ptr32 __uptr gItemHelp = 0;
# 14 "/src/src/menu/menu_v_c.c"
void ItemHelp_Init(u32 *pack) {
    MTexRes * __ptr32 __uptr res = 0;
    MTextBox * __ptr32 __uptr box;

    gItemHelp = Heap_Alloc(sizeof(ItemHelp), 0x20, 0, 2);
    memset(gItemHelp, 0, sizeof(ItemHelp));

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[1] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gItemHelp->tex[1] = ((res)->tex + (0) * 0x40);
    gItemHelp->tex[2] = ((res)->tex + (4) * 0x40);
    gItemHelp->tex[3] = ((res)->tex + (8) * 0x40);
    gItemHelp->tex[0] = ((res)->tex + (9) * 0x40);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[3] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gItemHelp->tex[6] = ((res)->tex + (0) * 0x40);
    gItemHelp->tex[5] = ((res)->tex + (1) * 0x40);

    Flash_Create(&gItemHelp->flash[0], ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[2] >> 2) << 2)), gItemHelp->tex);
    Flash_Play(&gItemHelp->flash[0], 1);

    gItemHelp->items = (VItemEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    gItemHelp->nameText = ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[6] >> 2) << 2));
    gItemHelp->descText = ((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[5] >> 2) << 2));

    box = &gItemHelp->name;
    TextBox_Init(box, gItemHelp->nameText, 6);
    TextBox_SetUnk80(box, 1);

    box = &gItemHelp->desc;
    TextBox_Init(box, gItemHelp->descText, 0);
    TextBox_SetUnk50(box, 0);
    TextBox_SetUnk80(box, 1);
}


void ItemHelp_Term(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gItemHelp->flash[i]);
    }
    if (gItemHelp != 0) {
        Heap_Free(gItemHelp);
        gItemHelp = 0;
    }
}


void ItemHelp_Draw(s32 item) {
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash;
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gItemHelp->flash[i]);
    }
    flash = &gItemHelp->flash[0];

    Flash_FindLabel(flash, 0, "mc_dammy_text_1", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, item, &gItemHelp->name);
    Flash_FindLabel(flash, 0, "mc_dammy_text_2", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, item, &gItemHelp->desc);

    uv.x0 = gItemHelp->items[item].type * 0x40;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_icon_item_potara", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Flash_FindLabel(flash, 0, "mc_icon_item_cost", &ref);
    if (gItemHelp->items[item].slots != 0) {
        uv.x0 = gItemHelp->items[item].slots * 0x20 - 0x20;
        uv.y0 = ItemTbl_GetClass(item, gItemHelp->items) * 0x2A;
        uv.x1 = uv.x0 + 0x20;
        uv.y1 = uv.y0 + 0x2A;
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }

    uv.x0 = (gItemHelp->items[item].picture & 1) * 0x40;
    uv.y0 = (gItemHelp->items[item].picture >> 1) * 0x40;
    uv.x1 = uv.x0 + 0x40;
    uv.y1 = uv.y0 + 0x40;
    Flash_FindLabel(flash, 0, "mc_item_details_icon", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    Flash_FindLabel(flash, 0, "mc_item_details", &ref);
    Flash_ClipSetTex(flash, &ref, gItemHelp->items[item].picture);

    Flash_Draw(&gItemHelp->flash[0]);
    Font_FlushAll();
}


void ItemHelp_Open(void) {
    Flash_GotoLabel(&gItemHelp->flash[0], "fl_details_in", 1);
}


void ItemHelp_Close(void) {
    Flash_GotoLabel(&gItemHelp->flash[0], "fl_details_out", 1);
}
