# 1 "/src/src/menu/menu_v_b.c"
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
# 1 "/src/src/menu/menu_v_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_v_b.c" 2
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
# 3 "/src/src/menu/menu_v_b.c" 2

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);
# 16 "/src/src/menu/menu_v_b.c"
void EvoZ_ClipGoto(EvoZ *ez, s32 flash, s32 kind, s32 sub, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr f = &ez->flash[flash];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", ez->side->col);
        break;
    case 1:
        sprintf(name, "menu_plate_%d", ez->cur[1] + 1);
        break;
    case 2:
        strcpy(name, "mc_select_plate");
        break;
    case 3:
        sprintf(name, "mc_list_plate_%d", ez->cur[3] + 1);
        break;
    case 5:
        sprintf(name, "mc_num_zp_%d", ez->cur[5]);
        break;
    case 10:
        if (sub == 0) {
            sprintf(name, "mc_list_plate_%d", ez->list.cur[ez->list.tab] - ez->list.top[ez->list.tab] + 2);
        } else {
            sprintf(name, "mc_tab_btn_%d", ez->list.tab);
        }
        break;
    default:
        return;
    }
    Flash_FindLabel(f, 0, name, &ref);
    Flash_ClipGotoLabel(f, &ref, label);
}
# 61 "/src/src/menu/menu_v_b.c"
void EvoZ_Input(EvoZ *ez, s32 *result) {
    MFlashRef ref;

    if (!(ez->flash[0].flags & 2)) {
        return;
    }
    if (!(ez->flags & 4)) {
        EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
        ez->flags |= 4;
    }
    switch (ez->state) {
    case 0:
        if (gPad[0].gameRepeat & 1) {
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_off_start");
            ChrGrid_MoveLeft(ez->grid, &ez->side->col, ez->side->row);
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
            ez->side->chara = ez->side->chip[ez->side->col];
            EvoZ_RefreshStatus(ez);
            EvoZ_RequestFace(ez);
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 2) {
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_off_start");
            ChrGrid_MoveRight(ez->grid, &ez->side->col, ez->side->row);
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
            ez->side->chara = ez->side->chip[ez->side->col];
            EvoZ_RefreshStatus(ez);
            EvoZ_RequestFace(ez);
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 8) {
            if (ez->rows >= 2) {
                Flash_GotoLabel(&ez->flash[1], "fl_reel_down", 1);
                ez->side->mask = 1;
                EvoZ_ClipGoto(ez, 1, 0, 0, "fl_off_start");
                ChrGrid_MoveUp(ez->grid, &ez->side->col, &ez->side->row, ez->rows);
                EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
                EvoZ_SetRowChips(ez);
                ez->side->chara = ez->side->chip[ez->side->col];
                EvoZ_RefreshStatus(ez);
                EvoZ_RequestFace(ez);
                Snd_PlaySe(2, 2);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (ez->rows >= 2) {
                Flash_GotoLabel(&ez->flash[1], "fl_reel_up", 1);
                ez->side->mask = 1;
                EvoZ_ClipGoto(ez, 1, 0, 0, "fl_off_start");
                ChrGrid_MoveDown(ez->grid, &ez->side->col, &ez->side->row, ez->rows);
                EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
                EvoZ_SetRowChips(ez);
                ez->side->chara = ez->side->chip[ez->side->col];
                EvoZ_RefreshStatus(ez);
                EvoZ_RequestFace(ez);
                Snd_PlaySe(2, 1);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&ez->flash[0], "fl_menu_in", 1);
            Flash_GotoLabel(&ez->flash[1], "fl_out", 1);
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_ok");
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 0, 2, 0, "fl_on_start");
            ez->cur[3] = 0;
            ez->state = 1;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_off_start");
            Flash_GotoLabel(&ez->flash[0], "fl_chara_sele_cansel", 1);
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 8) {
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_off_start");
            ez->cur[1]--;
            if (ez->cur[1] < 0) {
                ez->cur[1] = 2;
            }
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_off_start");
            ez->cur[1]++;
            if (ez->cur[1] >= 3) {
                ez->cur[1] = 0;
            }
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 1) {
            ez->cur[2]--;
            if (ez->cur[2] < 0) {
                ez->cur[2] = 2;
            }
            ez->cur[3] = 0;
            ez->set = ez->cur[2];
            EvoZ_RefreshStatus(ez);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 2) {
            ez->cur[2]++;
            if (ez->cur[2] >= 3) {
                ez->cur[2] = 0;
            }
            ez->cur[3] = 0;
            ez->set = ez->cur[2];
            EvoZ_RefreshStatus(ez);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            switch (ez->cur[1]) {
            case 0:
                EvoZ_ClipGoto(ez, 0, 1, 0, "fl_ok");
                EvoZ_ClipGoto(ez, 0, 2, 0, "fl_off_start");
                Flash_GotoLabel(&ez->flash[0], "fl_custom_list_in", 1);
                Flash_GotoLabel(&ez->flash[2], "fl_costum_list_in", 1);
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
                ez->state = 3;
                Snd_PlaySe(1, 1);
                break;
            case 1:
                EvoZ_ClipGoto(ez, 0, 1, 0, "fl_ok");
                EvoZ_ClipGoto(ez, 0, 2, 0, "fl_off_start");
                PassWin_OpenEx(((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id, ez->side->chara, (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].level);
                ez->state = 4;
                Snd_PlaySe(1, 1);
                break;
            case 2:
                if (ez->nextExp != 0) {
                    EvoZ_ClipGoto(ez, 0, 1, 0, "fl_ok");
                    EvoZ_ClipGoto(ez, 0, 2, 0, "fl_off_start");
                    Flash_GotoLabel(&ez->flash[0], "fl_zp_in", 1);
                    EvoZ_ClipGoto(ez, 0, 5, 0, "fl_on_loop");
                    ez->zp = 0;
                    ez->cur[2] = 3;
                    ez->state = 5;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
                break;
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&ez->flash[0], "fl_menu_cansel", 1);
            ez->flags &= ~0x100;
            Flash_GotoLabel(&ez->flash[1], "fl_in", 1);
            EvoZ_ClipGoto(ez, 1, 0, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_off_start");
            EvoZ_ClipGoto(ez, 0, 2, 0, "fl_off_start");
            ez->state = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 3:
        if (gPad[0].gameRepeat & 8) {
            EvoZ_ClipGoto(ez, 2, 3, 0, "fl_off_start");
            if (ez->cur[3] == 7) {
                while (ez->cur[3] >= ez->rowsUsed) {
                    ez->cur[3]--;
                }
                if (((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] == 0) {
                    do {
                        ez->cur[3]--;
                        if (((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] != 0) {
                            ez->cur[3]++;
                            break;
                        }
                    } while (ez->cur[3] != 0);
                }
            } else {
                ez->cur[3]--;
                if (ez->cur[3] < 0) {
                    ez->cur[3] = 7;
                }
            }
            EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            EvoZ_ClipGoto(ez, 2, 3, 0, "fl_off_start");
            if (ez->cur[3] == 7) {
                ez->cur[3] = 0;
            } else if (((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] == 0 || ++ez->cur[3] >= ez->rowsUsed) {
                ez->cur[3] = 7;
            }
            EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 1) {
            ez->cur[8]--;
            if (ez->cur[8] < 0) {
                ez->cur[8] = 3;
            }
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 2) {
            ez->cur[8]++;
            if (ez->cur[8] >= 4) {
                ez->cur[8] = 0;
            }
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            switch (ez->cur[8]) {
            case 0:
                if (ez->cur[3] == 7) {
                    (ez->list.tab) = 3;
                } else {
                    (ez->list.tab) = ez->lastTab;
                }
                Flash_GotoLabel(&ez->flash[2], "fl_list_in", 1);
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_ok");
                ez->flags |= 0x80;
                EvoZ_ClipGoto(ez, 2, 10, 1, "fl_on_start");
                ez->curItem = ((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]];
                ez->state = 10;
                Snd_PlaySe(1, 1);
                break;
            case 1:
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_ok");
                if (((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] != 0) {
                    s32 id;

                    ItemHelp_Open();
                    id = ((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]];
                    ez->flags |= 8;
                    ez->helpItem = id - 1;
                    gSaveData->item[id - 1] &= ~2;
                    ez->state = 9;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
                break;
            case 2:
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_ok");
                if (((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] != 0) {
                    gProgress->flags |= 1;
                    EvoZ_RemoveItem(ez);
                    EvoZ_RefreshStatus(ez);
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
                break;
            case 3:
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_ok");
                if (ez->fits != 0 || ((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[7] != 0) {
                    ez->dialog.state = 1;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
                break;
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&ez->flash[0], "fl_custom_list_cansel", 1);
            Flash_GotoLabel(&ez->flash[2], "fl_costum_list_cansel", 1);
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 0, 2, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 2, 3, 0, "fl_off_start");
            ez->state = 1;
            Snd_PlaySe(1, 2);
        }
        break;
    case 4:
        if (gPad[0].gamePressed & 0x400) {
            PassWin_Close();
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 0, 2, 0, "fl_on_start");
            ez->state = 1;
            Snd_PlaySe(1, 2);
        }
        break;
    case 5:
        if (gPad[0].gameRepeat & 8) {
            if (ez->zp < (&((VSave * __ptr32 __uptr )gSaveData)->body)->money && ez->zp < ez->expLeft) {
                if (ez->cur[ez->state] != 0) {
                    ez->zp += EvoZ_Pow(10, ez->cur[ez->state]);
                } else {
                    ez->zp++;
                }
                if ((&((VSave * __ptr32 __uptr )gSaveData)->body)->money < ez->zp) {
                    ez->zp = (&((VSave * __ptr32 __uptr )gSaveData)->body)->money;
                }
                if (ez->expLeft < ez->zp) {
                    ez->zp = ez->expLeft;
                }
                Snd_PlaySe(2, 0x2B);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (ez->zp > 0) {
                if (ez->cur[ez->state] != 0) {
                    ez->zp -= EvoZ_Pow(10, ez->cur[ez->state]);
                } else {
                    ez->zp--;
                }
                if (ez->zp < 0) {
                    ez->zp = 0;
                }
                Snd_PlaySe(2, 0x2B);
            }
        } else if (gPad[0].gameRepeat & 1) {
            EvoZ_ClipGoto(ez, 0, 5, 0, "fl_off");
            ez->cur[ez->state]++;
            if (ez->cur[ez->state] >= 5) {
                ez->cur[ez->state] = 0;
            }
            EvoZ_ClipGoto(ez, 0, 5, 0, "fl_on_loop");
            Snd_PlaySe(2, 0x2C);
        } else if (gPad[0].gameRepeat & 2) {
            EvoZ_ClipGoto(ez, 0, 5, 0, "fl_off");
            ez->cur[ez->state]--;
            if (ez->cur[ez->state] < 0) {
                ez->cur[ez->state] = 4;
            }
            EvoZ_ClipGoto(ez, 0, 5, 0, "fl_on_loop");
            Snd_PlaySe(2, 0x2C);
        } else if (gPad[0].gamePressed & 0x200) {
            if (ez->zp != 0) {
                ez->dialog.state = 5;
                Snd_PlaySe(2, 0x2D);
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&ez->flash[0], "fl_zp_cansel", 1);
            EvoZ_ClipGoto(ez, 0, 5, 0, "fl_off");
            EvoZ_ClipGoto(ez, 0, 1, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 0, 2, 0, "fl_on_start");
            ez->cur[2] = ez->set;
            ez->state = 1;
            Snd_PlaySe(1, 2);
        }
        break;
    case 6:
        if (gPad[0].gamePressed & 0x200) {
            (&((VSave * __ptr32 __uptr )gSaveData)->body)->money -= ez->zp;
            (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].exp += ez->zp;
            ez->exp = (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].exp;
            ez->flags ^= 0x20;
            ez->zp = 0;
            if (ez->exp >= ez->nextExp) {
                MFlash * __ptr32 __uptr f = &ez->flash[0];

                Flash_FindLabel(f, 0, "mc_ability_limit_up", &ref);
                Flash_ClipGotoLabel(f, &ref, "fl_ability_limit_up_in");
                ez->flags |= 0x40;
                do {
                    gSaveData->custom[(ez->side->col + ez->side->row * 7)].level++;
                    ez->nextExp = ChrTbl_GetExp(ez->side->chara, (ez->side->col + ez->side->row * 7));
                } while (ez->exp >= ez->nextExp && ez->nextExp != 0);
                ez->state = 7;
                Snd_PlaySe(2, 0x2F);
            } else {
                ez->state = 5;
                Snd_PlaySe(1, 1);
            }
            EvoZ_RefreshStatus(ez);
        }
        break;
    case 9:
        if (gPad[0].gamePressed & 0x200) {
            if (ez->flags & 8) {
                ez->flags ^= 8;
                ItemHelp_Close();
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
                ez->state = 3;
                Snd_PlaySe(1, 2);
            } else if (EvoZ_CanEquip(ez, ez->helpItem)) {
                ((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]] = (ez->list).ids[(ez->list.tab)][(ez->list).cur[(ez->list.tab)]] + 1;
                ez->curItem = ((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set]).id[ez->cur[3]];
                gProgress->flags |= 1;
                EvoZ_RefreshStatus(ez);
                ItemHelp_Close();
                Flash_GotoLabel(&ez->flash[2], "fl_list_out", 1);
                ez->flags |= 0x80;
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
                EvoZ_ClipGoto(ez, 2, 10, 1, "fl_off_start");
                ez->state = 3;
                Snd_PlaySe(1, 1);
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            ItemHelp_Close();
            if (ez->flags & 8) {
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
                ez->flags ^= 8;
                ez->state = 3;
            } else {
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
                ez->state = 10;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 10:
        if ((gPad[0].status != 1 ? gPad[0].gameRepeat & (0x4000) : (gPad[0].gameRepeat & (8)) && (gPad[0].gameHeld & 0x800))) {
            if ((ez->list).cur[(ez->list.tab)] > 0) {
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
                (ez->list).cur[(ez->list.tab)] -= 6;
                if ((ez->list).cur[(ez->list.tab)] < (ez->list).top[(ez->list.tab)]) {
                    if ((ez->list).cur[(ez->list.tab)] < 6) {
                        (ez->list).edge = (ez->list).top[(ez->list.tab)];
                        (ez->list).cur[(ez->list.tab)] = 0;
                        (ez->list).top[(ez->list.tab)] = 0;
                        (ez->list).bottom[(ez->list.tab)] = 5;
                    } else {
                        (ez->list).edge = (ez->list).top[(ez->list.tab)];
                        (ez->list).top[(ez->list.tab)] -= 6;
                        (ez->list).bottom[(ez->list.tab)] -= 6;
                    }
                }
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if ((gPad[0].status != 1 ? gPad[0].gameRepeat & (0x10000) : (gPad[0].gameRepeat & (4)) && (gPad[0].gameHeld & 0x800))) {
            if ((ez->list).cur[(ez->list.tab)] < (ez->list).count[(ez->list.tab)] - 1) {
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
                (ez->list).cur[(ez->list.tab)] += 6;
                if ((ez->list).bottom[(ez->list.tab)] < (ez->list).cur[(ez->list.tab)]) {
                    if ((ez->list).count[(ez->list.tab)] - 6 < (ez->list).cur[(ez->list.tab)]) {
                        (ez->list).cur[(ez->list.tab)] = (ez->list).count[(ez->list.tab)] - 1;
                        (ez->list).edge = (ez->list).bottom[(ez->list.tab)];
                        (ez->list).top[(ez->list.tab)] = (ez->list).count[(ez->list.tab)] - 6;
                        (ez->list).bottom[(ez->list.tab)] = (ez->list).count[(ez->list.tab)] - 1;
                    } else {
                        (ez->list).edge = (ez->list).bottom[(ez->list.tab)];
                        (ez->list).top[(ez->list.tab)] += 6;
                        (ez->list).bottom[(ez->list.tab)] += 6;
                    }
                }
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 8) {
            if ((ez->list).cur[(ez->list.tab)] > 0) {
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
                (ez->list).cur[(ez->list.tab)]--;
                if ((ez->list).cur[(ez->list.tab)] < (ez->list).top[(ez->list.tab)]) {
                    Flash_GotoLabel(&ez->flash[2], "fl_list_down", 1);
                    (ez->list).edge = (ez->list).bottom[(ez->list.tab)];
                    (ez->list).top[(ez->list.tab)]--;
                    (ez->list).bottom[(ez->list.tab)]--;
                }
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if ((ez->list).cur[(ez->list.tab)] < (ez->list).count[(ez->list.tab)] - 1) {
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
                (ez->list).cur[(ez->list.tab)]++;
                if ((ez->list).cur[(ez->list.tab)] > (ez->list).bottom[(ez->list.tab)]) {
                    Flash_GotoLabel(&ez->flash[2], "fl_list_up", 1);
                    (ez->list).edge = (ez->list).top[(ez->list.tab)];
                    (ez->list).top[(ez->list.tab)]++;
                    (ez->list).bottom[(ez->list.tab)]++;
                }
                EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if ((gPad[0].gameRepeat & 1) && (ez->list.tab) != 3) {
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
            EvoZ_ClipGoto(ez, 2, 10, 1, "fl_off_start");
            (ez->list.tab)--;
            if ((ez->list.tab) < 0) {
                (ez->list.tab) = 2;
            }
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 2, 10, 1, "fl_on_start");
            ez->lastTab = (ez->list.tab);
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gameRepeat & 2) && (ez->list.tab) != 3) {
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
            EvoZ_ClipGoto(ez, 2, 10, 1, "fl_off_start");
            (ez->list.tab)++;
            if ((ez->list.tab) >= 3) {
                (ez->list.tab) = 0;
            }
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
            EvoZ_ClipGoto(ez, 2, 10, 1, "fl_on_start");
            ez->lastTab = (ez->list.tab);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_ok");
            if ((u8)((&((VSave * __ptr32 __uptr )gSaveData)->body)->item[(ez->list).ids[(ez->list.tab)][(ez->list).cur[(ez->list.tab)]]] & 1)) {
                s32 id;

                ItemHelp_Open();
                id = (ez->list).ids[(ez->list.tab)][(ez->list).cur[(ez->list.tab)]];
                ez->helpItem = id;
                gSaveData->item[id] &= ~2;
                ez->state = 9;
                Snd_PlaySe(1, 1);
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&ez->flash[2], "fl_list_out", 1);
            ez->flags |= 0x80;
            EvoZ_ClipGoto(ez, 2, 10, 0, "fl_off_start");
            EvoZ_ClipGoto(ez, 2, 10, 1, "fl_off_start");
            ez->state = 3;
            Snd_PlaySe(1, 2);
        }
        break;
    }
}



void EvoZ_UpdateDialog(EvoZ *ez) {
    EvoZDialog * __ptr32 __uptr d = &ez->dialog;

    if (d->state == 0) {
        return;
    }
    switch (d->state) {
    case 1:
        d->state = 2;
        Dialog_SetLayout(0);
        Dialog_Start(0);
        Dialog_SetCursor(1);
        d->answer = 0;
    case 2:
        Dialog_SetChoices(1);
        Dialog_Start(0);
        d->msg = 1;
        if (d->answer > 0) {
            d->timer--;
            if (d->timer < 0) {
                gProgress->flags |= 1;
                EvoZ_RemoveAllItems(ez);
                EvoZ_RefreshStatus(ez);
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_off_start");
                ez->cur[3] = 0;
                EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
                d->timer = 0x78;
                d->state = 3;
            }
        } else if (d->answer < 0) {
            Dialog_SetCursor(1);
            d->timer = 0x78;
            d->state = 3;
        } else {
            d->answer = Dialog_Input(1);
            d->timer = 12;
        }
        break;
    case 3:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        Dialog_Input(0);
        d->state = 4;
        break;
    case 5:
        d->state = 6;
        Dialog_SetLayout(0);
        Dialog_Start(0);
        Dialog_SetCursor(1);
        d->answer = 0;
    case 6:
        Dialog_SetChoices(1);
        Dialog_Start(0);
        d->msg = 0;
        if (d->answer > 0) {
            d->timer--;
            if (d->timer < 0) {
                gProgress->flags |= 1;
                ez->state = 6;
                ez->flags |= 0x20;
                d->timer = 0x78;
                d->state = 7;
            }
        } else if (d->answer < 0) {
            Dialog_SetCursor(1);
            d->timer = 0x78;
            d->state = 7;
        } else {
            d->answer = Dialog_Input(1);
            d->timer = 12;
        }
        break;
    case 7:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        Dialog_Input(0);
        d->state = 8;
        break;
    case 4:
    case 8:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            d->state = 0;
        }
        break;
    }
    Dialog_SetMsg(d->msg);
    Dialog_Draw(1);
}


void EvoZ_ToggleList(EvoZ *ez) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr f = &ez->flash[2];
    s32 i;

    ez->listSide ^= 1;
    ez->flags &= ~0x80;
    if (ez->listSide == 0) {
        EvoZ_ClipGoto(ez, 2, 3, 0, "fl_on_start");
        for (i = 0; i < 8; i++) {
            sprintf(name, "mc_list_plate_%d", i + 1);
            Flash_FindLabel(f, 0, name, &ref);
            Flash_ClipSetCallbackA(f, &ref, 0, 0);
            Flash_ClipSetCallbackB(f, &ref, 0, 0);
            Flash_ClipSetColor(f, &ref, 0x800000p-23f);
        }
    } else {
        EvoZ_ClipGoto(ez, 2, 3, 0, "fl_off_start");
        EvoZ_ClipGoto(ez, 2, 10, 0, "fl_on_start");
    }
}


s32 EvoZ_Pow(s32 base, s32 exp) {
    s32 ret = base;
    s32 i;

    for (i = 1; i < exp; i++) {
        ret *= base;
    }
    return ret;
}


s32 EvoZ_GetLevelExp(EvoZ *ez, s32 chara, s32 cell) {
    VChrEntry * __ptr32 __uptr tbl = (VChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    s32 ret;

    if (gSaveData->custom[cell].level != 0) {
        ret = tbl[chara].exp[gSaveData->custom[cell].level - 1];
    } else {
        ret = 0;
    }
    return ret;
}



void EvoZ_RefreshStatus(EvoZ *ez) {
    s32 base;

    ez->kind = (((VChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2)))[ez->side->chara].flags ^ 1) & 1;
    ez->capacity = ChrTbl_GetLevel(ez->side->chara, (ez->side->col + ez->side->row * 7), 0);
    ez->fits = ItemSet_Fit((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id, ez->items, ez->capacity, &ez->rowsUsed);
    ez->exp = (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].exp;
    ez->nextExp = ChrTbl_GetExp(ez->side->chara, (ez->side->col + ez->side->row * 7));
    ez->expLeft = ChrTbl_GetMaxExp(ez->side->chara) - ez->exp;
    ItemSet_GetBonus((&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id, ez->items, ez->bonus);
    base = EvoZ_GetLevelExp(ez, ez->side->chara, (ez->side->col + ez->side->row * 7));
    ez->expBar = (f32)(ez->exp - base) / (f32)(ez->nextExp - base) * 0xd51eb8p-21f;
}


void EvoZ_SetRowChips(EvoZ *ez) {
    s32 order[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = ez->grid[i + ez->side->row * 7].id;
        MTexRes * __ptr32 __uptr res;

        ez->side->prevChip[i] = ez->side->chip[i];
        ez->side->chip[i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->chipPack) + ((((u32 * __ptr32 __uptr )(ez->chipPack))[id + 1] >> 2) << 2));
        }
        ez->tex1[18 + i] = ez->tex1[order[i]];
        ez->tex1[order[i]] = res->tex;
    }
}


void EvoZ_UpdateFace(EvoZ *ez) {
    MTexRes * __ptr32 __uptr res;

    switch (ez->faceState) {
    case 5:
        ez->faceState = 6;
        break;
    case 6:
        if (ez->side->flags & 1) {
            ez->side->flags ^= 1;
        }
        ez->faceState = 1;
        break;
    case 1:
        File_CancelRequests();
        ({ __auto_type __r2l1 = (ez->faceFile); __auto_type __r2l2 = (Port_Beta8PortraitResolve((ez->side->chara),(0),((ez->side->chara<=160?ez->side->chara:0)+0x2F9))); File_Request(__r2l2, __r2l1, 0x20800); });
        ez->faceState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            ez->faceState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(ez->faceFile, ez->faceRes, 0);
        res = ez->faceRes;
        Res_RelocateOffsets(&res, res, res);
        ez->tex0[42] = ((res)->tex + (0) * 0x40);
        ez->side->flags |= 2;
        ez->faceState = 4;
        break;
    case 4:
        if (ez->side->flags & 1) {
            ez->tex0[42] = 0;
            ez->faceState = 6;
        }
        break;
    }
}


void EvoZ_RequestFace(EvoZ *ez) {
    if (ez->side->flags & 2) {
        ez->side->flags ^= 2;
    } else {
        ez->faceState = 5;
    }
    ez->side->flags |= 1;
}



s32 EvoZ_CanEquip(EvoZ *ez, s32 item) {
    s32 ret = 1;
    u16 * __ptr32 __uptr ids;
    s32 used;
    s32 i;

    if (!(u8)((&((VSave * __ptr32 __uptr )gSaveData)->body)->item[item] & 1)) {
        return 0;
    }
    ids = (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id;
    if (!ItemTbl_CanEquip(item, ez->side->chara, ez->items)) {
        ret = 0;
    } else {
        if (ez->curItem != 0) {
            used = ez->fits - ez->items[ez->curItem - 1].slots;
        } else {
            used = ez->fits;
        }
        if (ez->capacity >= used + ez->items[item].slots) {
            for (i = 0; i < 7; i++) {
                if (i != ez->cur[3] && ids[i] != 0) {
                    if (ez->items[item].type == ez->items[ids[i] - 1].type) {
                        if (ez->items[item].group == ez->items[ids[i] - 1].group) {
                            ret = 0;
                            break;
                        }
                    }
                }
            }
        } else {
            ret = 0;
        }
    }
    return ret;
}


void EvoZ_RemoveItem(EvoZ *ez) {
    s32 i;

    (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id[ez->cur[3]] = 0;
    if (ez->cur[3] != 7) {
        for (i = ez->cur[3]; i < 6; i++) {
            (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id[i] = (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id[i + 1];
        }
        (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id[6] = 0;
    }
}


void EvoZ_RemoveAllItems(EvoZ *ez) {
    s32 i;

    for (i = 0; i < 8; i++) {
        (&((VSave * __ptr32 __uptr )gSaveData)->body)->custom[(ez->side->col + ez->side->row * 7)].set[ez->set].id[i] = 0;
    }
}
