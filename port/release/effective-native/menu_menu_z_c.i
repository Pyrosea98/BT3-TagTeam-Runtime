# 1 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c"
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
# 1 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c" 2
# 1 "include/menu/menu_z.h" 1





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
# 7 "include/menu/menu_z.h" 2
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
# 8 "include/menu/menu_z.h" 2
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
# 9 "include/menu/menu_z.h" 2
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
# 10 "include/menu/menu_z.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 30 "include/menu/menu_z.h"
extern s32 atoi(const char *);
extern char *strcpy(char *, const char *);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern u32 strlen(const char *);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetRect(MTextBox *box, s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern s32 Dialog_Input(s32 allowCancel);
extern s32 Dialog_IsClosed(void);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 kind);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetCursor(s32 choice);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetLayout(s32 layout);
extern void Voice_StopWithLip(void);
extern void McFlow_SetModeCb(s32 mode, s32 idx, void *cb, s32 arg);
extern void McFlow_SetSlot(s32 slot);
extern s32 McFlow_PollCard(void);
extern void Progress_ClearTeams(void);
extern double Port_pow(double, double);
# 71 "include/menu/menu_z.h"
typedef struct ZItemEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[0x24];
} ZItemEntry;

extern s32 ItemTbl_GetClass(s32 item, ZItemEntry *table);


typedef struct ZSaveRec {
               u16 item[8];
               s32 unk10;
               u16 level;
               u16 unk16;
               s32 chara;
} ZSaveRec;


typedef struct ZStatus {
               s32 chara;
               s32 val[5];
               s32 attr;
               ZSaveRec rec;
} ZStatus;

extern void ItemSet_GetBonus(u16 *items, ZItemEntry *table, s32 *out);


typedef struct ZProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x690 - 0x1C];
                s32 dcVisits;
                s32 dcCursor;
                s32 unk698;
} ZProgress;





typedef struct ZSave {
                 u8 unk0[0x1208];
                 s32 dcFlags;
                 u8 unk120C[0x2D40 - 0x120C];
                 ZSaveRec rec[14];
} ZSave;
# 133 "include/menu/menu_z.h"
typedef struct DcChars {
                s32 top;
                s32 row;
                s32 extra;
                ZSaveRec rec[14];
} DcChars;





typedef struct DcStatus {
               s32 bonus[5];
               s32 unk14;
               s32 attr;
               ZSaveRec rec;
} DcStatus;


typedef struct DcView {
                MFlash flash[2];

                MTexRes * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex0[38];
                u8 * __ptr32 __uptr tex1[17];
                s32 blink;
                s32 talk;
                MTextBox nameBox[4];
                MTextBox formBox[4];
                MTextBox nameBoxB;
                MTextBox formBoxB;
                MTextBox nameBoxL;
                MTextBox formBoxL;
                MTextBox itemBox[8];
} DcView;

typedef struct DcList {
                void * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr faceFile;
                MTexRes * __ptr32 __uptr faceRes;
                s32 section;
                DcView view;
                u8 unkC44[0x3C];
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr dialogMsg;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr nameText;
                void * __ptr32 __uptr formText;
                void * __ptr32 __uptr itemText;
                f32 cloudX;
                s32 result;
                s32 voiceLine;
                s32 state;
                s32 menuCursor;
                s32 itemCursor;
                DcChars chars;
                DcStatus status;
                s32 unkE7C;
                ZItemEntry * __ptr32 __uptr itemTbl;
                s32 flags;
                s32 nextState;
                f32 faceAlpha;
} DcList;
# 223 "include/menu/menu_z.h"
typedef struct DcMenuView {
               MFlash flash;
               MTexRes * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[16];
               s32 blink;
               s32 talk;
} DcMenuView;

typedef struct DcMenu {
               void * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               DcMenuView view;
               void * __ptr32 __uptr msgText;
               void * __ptr32 __uptr subtitles;
               u8 unk88[0x3C];
               f32 scroll;
               s32 cursor;
               s32 result;
               s32 voiceLine;
               s32 unkD4;
               s32 visits;
               s32 flags;
} DcMenu;
# 290 "include/menu/menu_z.h"
typedef struct DcKeyPos {
               s32 page;
               s32 row;
               s32 col;
} DcKeyPos;


typedef struct DcPassText {
               char text[0x22 + 1];
               char pass[0x25];
               s32 cursor;
               s32 len;
               s32 unk50;
               s32 unk54;
               s32 unk58;
} DcPassText;


typedef struct DcPassList {
               s32 top;
               s32 cursor;
               s32 extra;
               s32 chara[14];
} DcPassList;


typedef struct DcGridCell {
               s32 id;
               s32 unk4[8];
} DcGridCell;


typedef struct ZChrEntry {
               u8 unk0[8];
               u16 flags;
               u8 unkA[0x32];
} ZChrEntry;


typedef struct DcPassView {
                MFlash flash[2];

                MTexRes * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex0[30];
                u8 * __ptr32 __uptr tex1[37];
                s32 blink;
                s32 talk;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr dialogMsg;
                void * __ptr32 __uptr subtitles;
                u8 unk17C[0x3C];
                MTextBox nameBox[3];
                MTextBox formBox[3];
                MTextBox nameBoxB;
                MTextBox formBoxB;
                MTextBox nameBoxL;
                MTextBox formBoxL;
                MTextBox nameBoxR;
                MTextBox formBoxR;
                void * __ptr32 __uptr nameText;
                void * __ptr32 __uptr formText;
                f32 scroll;
} DcPassView;

typedef struct DcPass {
                void * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr faceFile;
                MTexRes * __ptr32 __uptr faceRes;
                s32 section;
                DcPassView view;
                DcPassText text;
                s32 result;
                s32 voiceLine;
                s32 movie;
                u32 state;
                DcKeyPos keyPos;
                DcPassList list;
                ZStatus status;
                s32 timer;
                s32 unk960;
                s32 flags;
                ZItemEntry * __ptr32 __uptr itemTbl;
                DcGridCell * __ptr32 __uptr grid;
                s32 gridCount;
                u32 nextState;
                f32 faceAlpha;
} DcPass;
# 395 "include/menu/menu_z.h"
extern void PassWin_OpenEx(ZSaveRec *rec, s32 chara, s32 level);
void DcView_InitBlink(DcView *v);
void DcChars_Load(DcChars *c);
void DcStatus_Calc(DcStatus *s, ZItemEntry *table);
void DcList_Reset(DcList *d);
void DcList_UpdateGuide(DcList *d);
void DcList_ScrollCloud(DcList *d);
void DcList_SetListScissor(void);
void DcList_ResetScissor(void);
void DcView_SetRowCallbacks(DcView *v);
void DcView_HideArrow(DcView *v, s32 up);
void DcView_SetArrows(DcView *v, DcChars *c);
void DcView_SetScrollBar(DcView *v, DcChars *c);
void DcView_LightRow(DcView *v, DcChars *c, s32 on);
s32 DcChars_ClampTop(DcChars *c);
s32 DcChars_ClampRow(DcChars *c);
void DcView_SetRows(DcView *v, DcChars *c);
s32 DcChars_GetCursor(DcChars *c);
ZSaveRec DcChars_GetRec(DcChars *c);
void DcList_PickRec(DcList *d);
void DcList_RowOk(DcList *d);
void DcList_DrawList(DcList *d);
void DcList_InputList(DcList *d);
void DcView_SetMenuText(DcView *v);
void DcView_SetStatus(DcView *v, DcStatus *s);
void DcView_LightMenu(DcView *v, s32 item, s32 on);
void DcList_WrapMenu(s32 *cursor);
void DcView_HideNamePlates(DcView *v);
void DcView_SetNameText(DcView *v, s32 line);
void DcView_MenuOk(DcView *v, s32 item);
s32 DcRec_IsSlotEmpty(u16 *items, s32 slot);
void DcView_LightItem(DcView *v, s32 row, s32 on);
void DcList_InputMenu(DcList *d);


extern void ItemHelp_Init(void *pack);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);


extern s32 DcPass_Run(s32 section);
extern void PassWin_Init(void *pack);
extern void PassWin_Term(void);
extern void PassWin_Draw(void);
extern void PassWin_Close(void);
extern void PassChk_Init(u32 *pack);
extern void PassChk_Term(void);
extern void PassChk_ConvertOld(void *out, void *old);
extern s32 PassChk_IsOldValid(void *old);
extern s32 PassChk_IsValid(void *data);
extern s32 ReplayMenu_Run(s32 section);
extern void DcSave_Init(void *pack);
extern void DcSave_Term(void);
extern void DcSave_Start(void);
extern void DcSave_Update(void);
extern s32 DcSave_GetState(void);
extern s32 DcSave_IsDone(void);
extern s32 DcSave_IsStarted(void);

s32 DcList_Run(s32 section);
s32 Dc_Main(void);
s32 DcMenu_Run(s32 section);
# 3 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c" 2
# 12 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c"
static inline void DcMenu_SetUv(MFlash *flash, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


static inline void DcMenu_Say(DcMenu *menu, s32 line) {
    Voice_PlayWithSubtitle(menu->subtitles, 0x8398, line);
    menu->voiceLine = line;
}


static inline s32 DcMenu_VoiceEnded(void) {
    return Voice_GetStat(0) == 5;
}


s32 DcMenu_Wrap(s32 value, s32 lo, s32 hi) {
    if (value < lo) {
        value = hi;
    } else if (value > hi) {
        value = lo;
    }
    return value;
}


void DcMenu_AnimGuide(DcMenu *menu) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &menu->view.flash;

    Flash_FindLabel(flash, 0, "mc_guide_blma_eye", &ref);
    FlashAnim_Blink(flash, &ref, &menu->view.blink, 0);
    Flash_FindLabel(flash, 0, "mc_guide_blma_mouth", &ref);
    if (Voice_GetStat(0) != 5 && !DcSave_IsStarted()) {
        FlashAnim_Talk(flash, &ref, &menu->view.talk, 0);
    } else {
        FlashAnim_ShowNext2(flash, &ref, 0);
    }
}


void DcMenu_AnimBg(DcMenu *menu) {
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &menu->view.flash;

    uv.y0 = 0;
    uv.y1 = 0x40;
    uv.x0 = 0;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_compane_3", &ref);
    FlashAnim_Scroll(flash, &ref, &uv, &menu->scroll, 0, (-0x9c09c0p-26f), 0x0p0f);
}



void DcMenu_DrawPlates(MFlash *flash) {
    MFlashUv uv;
    char name[0x100];
    s32 i;

    for (i = 0; i < 3; i++) {
        if (i == 1) {
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y0 = 0x40;
            uv.y1 = 0x60;
        } else if (i == 2) {
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y0 = 0x20;
            uv.y1 = 0x40;
        } else {
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y0 = i << 5;
            uv.y1 = (i << 5) + 0x20;
        }
        sprintf(name, "mc_menu_plate_%d", i + 1);
        DcMenu_SetUv(flash, name, "mc_menu_text_on", &uv);
        DcMenu_SetUv(flash, name, "mc_menu_text_off", &uv);
    }
}



static inline void DcMenu_LightClip(MFlash *flash, char *name, s32 on) {
    MFlashRef ref;

    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}



static inline void DcMenu_FlashPlate(DcMenu *menu) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash;

    sprintf(name, "mc_menu_plate_%d", menu->cursor + 1);
    flash = &menu->view.flash;
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_ok");
    Flash_ClipGotoLabel(flash, &ref, "fl_on_loop");
}


void DcMenu_LightPlate(DcMenu *menu, s32 on) {
    char name[0x100];
    MFlash * __ptr32 __uptr flash = &menu->view.flash;

    menu->cursor = DcMenu_Wrap(menu->cursor, 0, 3 - 1);
    sprintf(name, "mc_menu_plate_%d", menu->cursor + 1);
    DcMenu_LightClip(flash, name, on);
}


void DcMenu_ResetBlink(DcMenuView *view) {
    view->blink = Rand_Range(0x20);
}





void DcMenu_Start(DcMenu *menu, s32 visits) {
    DcMenu_ResetBlink(&menu->view);
    if (!(((ZSave * __ptr32 __uptr )gSaveData)->dcFlags & 1)) {
        menu->voiceLine = 0;
        ((ZSave * __ptr32 __uptr )gSaveData)->dcFlags |= 1;
    } else {
        menu->voiceLine = 5;
    }
    menu->visits = visits;
    menu->unkD4 = 0x1E;
    menu->cursor = ((ZProgress * __ptr32 __uptr )gProgress)->dcCursor;
    switch (menu->cursor) {
    case -1:
        menu->cursor = 0;
        break;
    case 0:
        menu->voiceLine = 11;
        break;
    case 1:
        menu->voiceLine = 22;
        break;
    case 2:
        menu->voiceLine = 15;
        break;
    }
}


void DcMenu_Update(DcMenu *menu) {
    Flash_Advance(&menu->view.flash);
    if (!(menu->flags & 4)) {
        DcMenu_Start(menu, ((ZProgress * __ptr32 __uptr )gProgress)->dcVisits);
        menu->flags |= 4;
    }
    if (!(menu->flags & 8)) {
        if (menu->view.flash.flags & 2) {
            DcMenu_LightPlate(menu, 1);
            DcMenu_Say(menu, menu->voiceLine);
            menu->flags |= 8;
        }
    }
    if (!(menu->flags & 0x10)) {
        if (menu->voiceLine == 11 || menu->voiceLine == 15 ||
            menu->voiceLine == 22) {
            menu->flags |= 0x10;
        }
    }
}



static inline u8 *DcMenu_Section(DcMenu *menu, s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(menu->res) + ((((u32 * __ptr32 __uptr )(menu->res))[n] >> 2) << 2));
}
# 207 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c"
void DcMenu_Init(DcMenu *menu, s32 section) {
    MTexRes * __ptr32 __uptr res = 0;

    menu->pack = ((u8 * __ptr32 __uptr )(gMenuArc8) + ((((u32 * __ptr32 __uptr )(gMenuArc8))[section] >> 2) << 2));
    menu->res = Sprite_Unpack(menu->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 6, "host:data/ps2/test/main/DC/" "dc_select_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->view.bg = res;
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 11, "host:data/ps2/test/main/DC/" "dc_compane_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->view.tex[0] = ((res)->tex + (0) * 0x40);
    menu->view.tex[1] = ((res)->tex + (1) * 0x40);
    menu->view.tex[2] = ((res)->tex + (2) * 0x40);
    menu->view.tex[3] = ((res)->tex + (3) * 0x40);
    menu->view.tex[4] = ((res)->tex + (4) * 0x40);
    menu->view.tex[5] = ((res)->tex + (5) * 0x40);
    menu->view.tex[6] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 7, "host:data/ps2/test/main/DC/" "dc_select_guide_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->view.tex[7] = ((res)->tex + (0) * 0x40);
    menu->view.tex[8] = ((res)->tex + (1) * 0x40);
    menu->view.tex[9] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 10, "host:data/ps2/test/main/DC/" "dc_select_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->view.tex[10] = ((res)->tex + (0) * 0x40);
    menu->view.tex[12] = ((res)->tex + (1) * 0x40);
    menu->view.tex[13] = ((res)->tex + (2) * 0x40);
    menu->view.tex[14] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 8, "host:data/ps2/test/main/DC/" "dc_select_text_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    menu->view.tex[11] = ((res)->tex + (0) * 0x40);
    menu->view.tex[15] = ((res)->tex + (1) * 0x40);
    ({ __auto_type __r2l1 = (menu->view.tex); __auto_type __r2l2 = (DcMenu_Section(menu, 5, "host:data/ps2/test/main/DC/" "data_center_top_PS2_.fod")); __auto_type __r2l3 = (&menu->view.flash); Flash_Create(__r2l3, __r2l2, __r2l1); });
    Flash_Play(&menu->view.flash, 1);
    menu->subtitles = DcMenu_Section(menu, 1, "host:data/ps2/test/main/DC/" "dcenter_lips_PS2_.pak");
    res = (MTexRes * __ptr32 __uptr )DcMenu_Section(menu, 9, "host:data/ps2/test/main/DC/" "dc_select_title_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    ({ __auto_type __r2l4 = (res); __auto_type __r2l5 = (DcMenu_Section(menu, 3, "host:data/ps2/test/main/DC/" "if_title_line_PS2_.pak")); IconWin_Init(__r2l5, __r2l4); });
    IconWin_Open();
    menu->msgText = DcMenu_Section(menu, 4, "host:data/ps2/test/main/DC/" "dc_msg_JP_PS2_.pak");
    ({ __auto_type __r2l6 = ((s32)menu->unk88); __auto_type __r2l7 = (menu->msgText); __auto_type __r2l8 = (DcMenu_Section(menu, 2, "host:data/ps2/test/main/DC/" "if_msg_window_PS2_.pak")); MsgWin_Init(__r2l8, __r2l7, 0, __r2l6); });
    MsgWin_Open();
    menu->voiceLine = -1;
    DcSave_Init(DcMenu_Section(menu, 12, "host:data/ps2/test/main/DC/" "if_system_window_JP_PS2_.pak"));
}


void DcMenu_Term(DcMenu *menu) {
    MsgWin_Term();
    IconWin_Term();
    Flash_Destroy(&menu->view.flash);
    DcSave_Term();
    if (menu->res != 0) {
        Heap_Free(menu->res);
        menu->res = 0;
    }
}


void DcMenu_Draw(DcMenu *menu) {
    MFlash * __ptr32 __uptr flash = &menu->view.flash;

    DcMenu_AnimGuide(menu);
    DcMenu_AnimBg(menu);
    DcMenu_DrawPlates(flash);
    Sprite_DrawPicture(menu->view.bg, 0, 0, 0x80);
    IconWin_Draw();
    Flash_Draw(flash);
    MsgWin_Draw(0, 0, menu->voiceLine);
    DcSave_Update();
}
# 280 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c"
void DcMenu_UpdateVoice(DcMenu *menu) {
    switch (menu->voiceLine) {
    case 0:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 1);
        }
        break;
    case 1:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 2);
        }
        break;
    case 2:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 3);
        }
        break;
    case 3:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 4);
        }
        break;
    case 4:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 10);
        }
        break;
    case 5:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            if (menu->visits < 6) {
                DcMenu_Say(menu, 6);
            } else {
                s32 n = menu->visits - 5;

                if (n >= 4) {
                    n = 3;
                }
                n = Rand_Range(n + 1);
                switch (n) {
                case 0:
                    DcMenu_Say(menu, 6);
                    break;
                case 1:
                    DcMenu_Say(menu, 7);
                    break;
                case 2:
                    DcMenu_Say(menu, 8);
                    break;
                case 3:
                    DcMenu_Say(menu, 9);
                    break;
                }
            }
        }
        break;
    case 6:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 10);
        }
        break;
    case 7:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 10);
        }
        break;
    case 8:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 10);
        }
        break;
    case 9:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            DcMenu_Say(menu, 10);
        }
        break;
    case 10:
        if ((DcMenu_VoiceEnded() || (gPad[0].gamePressed & 0x200))) {
            if (gPad[0].gamePressed & 0x200) { Snd_PlaySe(1, 1); };
            if (menu->cursor == 0) {
                DcMenu_Say(menu, 11);
            } else if (menu->cursor == 1) {
                DcMenu_Say(menu, 22);
            } else if (menu->cursor == 2) {
                DcMenu_Say(menu, 15);
            }
        }
        break;
    case 11:
        if (DcMenu_VoiceEnded()) {
            switch ((s32)Rand_Range(3)) {
            case 0:
                DcMenu_Say(menu, 12);
                break;
            case 1:
                DcMenu_Say(menu, 13);
                break;
            case 2:
                DcMenu_Say(menu, 14);
                break;
            }
        }
        break;
    case 12:
    case 13:
    case 14:
        break;
    case 15:
        if (DcMenu_VoiceEnded()) {
            switch ((s32)Rand_Range(3)) {
            case 0:
                DcMenu_Say(menu, 16);
                break;
            case 1:
                DcMenu_Say(menu, 17);
                break;
            case 2:
                DcMenu_Say(menu, 18);
                break;
            }
        }
        break;
    case 16:
    case 17:
    case 18:
    case 19:
    case 20:
    case 21:
        break;
    case 22:
        if (DcMenu_VoiceEnded()) {
            switch ((s32)Rand_Range(3)) {
            case 0:
                DcMenu_Say(menu, 23);
                break;
            case 1:
                DcMenu_Say(menu, 24);
                break;
            case 2:
                DcMenu_Say(menu, 25);
                break;
            }
        }
        break;
    case 23:
    case 24:
    case 25:
        break;
    }
}


static inline void DcMenu_SayPlate(DcMenu *menu) {
    if (menu->cursor == 0) {
        DcMenu_Say(menu, 11);
    } else if (menu->cursor == 1) {
        DcMenu_Say(menu, 22);
    } else {
        DcMenu_Say(menu, 15);
    }
}


void DcMenu_Input(DcMenu *menu) {
    if (!(menu->view.flash.flags & 2)) {
        return;
    }
    if (menu->flags & 1) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (DcSave_GetState()) {
        return;
    }
    if (gPad[0].gameRepeat & 8) {
        DcMenu_LightPlate(menu, 0);
        menu->cursor--;
        DcMenu_LightPlate(menu, 1);
        DcMenu_SayPlate(menu);
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gameRepeat & 4) {
        DcMenu_LightPlate(menu, 0);
        menu->cursor++;
        DcMenu_LightPlate(menu, 1);
        DcMenu_SayPlate(menu);
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gamePressed & 0x200) {
        DcMenu_FlashPlate(menu);
        menu->flags |= 1;
        if (menu->cursor == 0) {
            menu->result = 54;
        } else if (menu->cursor == 1) {
            menu->result = 55;
        } else {
            menu->result = 56;
        }
        Snd_PlaySe(1, 1);
        MsgWin_Close();
    } else if (gPad[0].gamePressed & 0x400) {
        menu->result = 0;
        menu->flags |= 1;
        Snd_PlaySe(1, 2);
        if (gProgress->flags & 1) {
            DcSave_Start();
        }
    }
    DcMenu_UpdateVoice(menu);
}


s32 DcMenu_CheckLeave(DcMenu *menu) {
    if (menu->flags & 1) {
        if (!(menu->flags & 2)) {
            if (DcSave_IsDone()) {
                if (menu->result == 0) {
                    ColorFade_StartOut(0, 0, 0, 0x14);
                }
                menu->flags |= 2;
                Flash_GotoLabel(&menu->view.flash, "fl_out", 1);
                IconWin_Close();
                MsgWin_Close();
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        }
        if (DcSave_IsStarted()) {
            Voice_FadeOutStep(0);
        }
        if (menu->flags & 2) {
            if (ColorFade_IsFadingOut()) {
                Voice_FadeOutStep(0);
                Bgm_FadeOutStep();
            } else {
                return 1;
            }
        } else {
            return 0;
        }
    }
    return 0;
}


# 1 "/tmp/bt3-navegacion-bulma-20261207/src/menu/character_ref_menu.inc" 1

extern void Port_RefBegin(void), Port_RefDraw(void), Port_RefEnd(void);
extern void Port_RefPanel(int cursor);


extern int Port_Setting(const char *, int), Port_SettingsFlush(void), Port_GameSpeed(void);
extern void Port_SettingSave(const char *, int), Port_GameSpeedSet(int), Port_AudioRefresh(void);
extern void Port_RefCodeView(int page, int row, int known, unsigned sequence, int count, int notice, int active);

extern int Port_WishCodeMask(void);
enum { REF_ARCHIVE, REF_CHEATS, REF_ENTRY, REF_LIST, REF_DRAGON };
enum { REF_NONE, REF_NEW, REF_KNOWN, REF_INVALID, REF_SAVE_FAILED };
typedef struct {
    int page, row, known, count, notice, clues, fromDragon, clueRow;
    unsigned sequence;
} RefCodes;


static const char * __ptr32 __uptr const refCombinations[] = {"0011232345", "3300221154", "0043231157", "6372617354"};
static const unsigned refButtons[] = {0x00000008, 0x00000004, 0x00000001, 0x00000002,
                                      0x00000800, 0x00000200, 0x00004000, 0x00010000};
static int refIndex(int known, int row) {
    for (int i = 0; i < 4; ++i)
        if ((known & (1 << i)) && row-- == 0) return i;
    return -1;
}

static void refEnterButton(RefCodes *s, unsigned pressed) {
    int key = -1;
    for (int button = 0; button < 8; ++button) {
        if (!(pressed & refButtons[button])) continue;
        if (key >= 0) return;
        key = button;
    }
    if (key < 0) return;
    if(s->count==10){s->count=0;s->sequence=0;}
    s->notice = REF_NONE;
    s->sequence = (s->sequence << 3) | (unsigned)key;
    if (++s->count < 10) return;
    s->notice = REF_INVALID;
    for (int i = 0; i < 4; ++i) {
        unsigned expected = 0;
        for (int j = 0; j < 10; ++j) expected = (expected << 3) | (refCombinations[i][j] - '0');
        if (s->sequence != expected) continue;
        int mask = s->known | (1 << i);
        s->notice = mask == s->known ? REF_KNOWN : REF_NEW;
        Port_SettingSave("bulma_codes", mask);
        if (Port_SettingsFlush()) s->known = mask;
        else {
            Port_SettingSave("bulma_codes", s->known);
            s->notice = REF_SAVE_FAILED;
        }
        break;
    }
}

static int refActive(void) {
    int speed = Port_GameSpeed();
    return (speed == 75) | ((speed == 150) << 1) | ((Port_Setting("bulma_rules",0)&3)<<2);
}
static void refCodesInput(RefCodes *s, unsigned press, unsigned repeat) {
    if (press & 0x00000400) {
        if (s->page == REF_CHEATS) s->page = REF_ARCHIVE;
        else {
            if(s->page==REF_ENTRY && s->fromDragon){
                s->page=REF_DRAGON;s->row=s->clueRow;s->fromDragon=0;
            }else{
                s->row=s->page==REF_DRAGON?2:s->page==REF_LIST;
                s->page=REF_CHEATS;
            }
        }
        s->count = s->sequence = s->notice = 0;
        Snd_PlaySe(1, 2);
        return;
    }
    if (s->page == REF_ENTRY) {
        if (press) refEnterButton(s, press);
        return;
    }
    int mask=s->page==REF_DRAGON?s->clues:s->known;
    int rows=s->page==REF_CHEATS?2+(s->clues!=0):((mask&1)!=0)+((mask&2)!=0)+((mask&4)!=0)+((mask&8)!=0);
    if (!rows) return;
    if (press & 0x00000200) {
        Snd_PlaySe(1, 1);
        if (s->page == REF_CHEATS) {
            s->page=s->row==2?REF_DRAGON:s->row?REF_LIST:REF_ENTRY;
            s->row = 0;
        } else if(s->page==REF_DRAGON){
            s->clueRow=s->row;s->fromDragon=1;s->page=REF_ENTRY;
            s->count=s->sequence=s->notice=0;
        } else {
            int id = refIndex(s->known, s->row);
            if (id < 0) return;
            if (id>=2) {
                int oldRules=Port_Setting("bulma_rules",0);
                Port_SettingSave("bulma_rules",oldRules^(1<<(id-2)));
                s->notice=REF_NONE;
                if (!Port_SettingsFlush()) {
                    Port_SettingSave("bulma_rules",oldRules);
                    s->notice=REF_SAVE_FAILED;
                }
                return;
            }
            int speed = Port_GameSpeed();
            int target = id == 0 ? 75 : 150;
            Port_GameSpeedSet(speed == target ? 100 : target);
            Port_AudioRefresh();
            s->notice = REF_NONE;
            if (!Port_SettingsFlush()) {
                Port_GameSpeedSet(speed);
                Port_AudioRefresh();
                s->notice = REF_SAVE_FAILED;
            }
        }
    } else if (repeat & (0x00000008 | 0x00000004)) {
        s->row = (s->row + ((repeat & 0x00000008) ? rows - 1 : 1)) % rows;
        Snd_PlaySe(1, 0);
    }
}


static s32 RefMenu_Run(s32 section) {
    DcMenu menu = {0};
    int cursor = ((ZProgress * __ptr32 __uptr )gProgress)->dcCursor;
    int result = -1, leaving = 0, frames = 0;
    if (cursor < 0 || cursor > 1) cursor = 0;
    RefCodes codes = {0};
    codes.clues=Port_WishCodeMask();
    codes.known = Port_Setting("bulma_codes", 0) & 15;
    menu.pack = ((u8 * __ptr32 __uptr )(gMenuArc8) + ((((u32 * __ptr32 __uptr )(gMenuArc8))[section] >> 2) << 2));
    menu.res = Sprite_Unpack(menu.pack, 0, 0);
    DcSave_Init(DcMenu_Section(&menu, 12, ""));
    Port_RefBegin();
    ColorFade_StartIn(0, 0, 0, 12);
    for (;;) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        extern void Port_RefSpeaking(int,int,int);
        Port_RefSpeaking(codes.page,codes.row,codes.notice);
        Port_RefDraw();
        ({ __auto_type __r2l9 = (codes.page == REF_LIST ? refActive() : codes.clues); __auto_type __r2l10 = (codes.notice); __auto_type __r2l11 = (codes.count); __auto_type __r2l12 = (codes.sequence); __auto_type __r2l13 = (codes.known); __auto_type __r2l14 = (codes.row); __auto_type __r2l15 = (codes.page); Port_RefCodeView(__r2l15, __r2l14, __r2l13, __r2l12, __r2l11, __r2l10, __r2l9); });
        Port_RefPanel(DcSave_IsStarted() || leaving ? -1 : cursor);
        DcSave_Update();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (leaving && !ColorFade_IsFadingOut()) break;
        if (result >= 0 && !leaving && DcSave_IsDone()) {
            ColorFade_StartOut(0, 0, 0, 12);
            leaving = 1;
        }
        if (result >= 0 || ++frames < 12 || (gProgress->flags & 0x100)) continue;
        if (codes.page) {
            refCodesInput(&codes,gPad[0].gamePressed,gPad[0].gameRepeat);
            continue;
        }
        if (gPad[0].gamePressed & 0x400) {
            result = 0;
            Snd_PlaySe(1, 2);
            if (gProgress->flags & 1) DcSave_Start();
        } else if (gPad[0].gamePressed & 0x200) {
            Snd_PlaySe(1, 1);
            if (cursor == 0) { codes.page = REF_CHEATS; codes.row = 0; }
            else result = 56;
        } else if (gPad[0].gameRepeat & (8 | 4)) {
            cursor = 1 - cursor;
            Snd_PlaySe(1, 0);
        }
    }
    Port_RefPanel(-1);
    Port_RefEnd();
    ((ZProgress * __ptr32 __uptr )gProgress)->dcCursor = cursor;
    DcSave_Term();
    Heap_Free(menu.res);
    Dma_ResetBuffers();
    return result;
}
# 534 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c" 2

s32 DcMenu_Run(s32 section) {

    return RefMenu_Run(section);

    DcMenu menu;

    memset(&menu, 0, sizeof(DcMenu));
    DcMenu_Init(&menu, section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        DcMenu_Update(&menu);
        DcMenu_Draw(&menu);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (DcMenu_CheckLeave(&menu)) {
            break;
        }
        DcMenu_Input(&menu);
    }
    ((ZProgress * __ptr32 __uptr )gProgress)->dcCursor = menu.cursor;
    DcMenu_Term(&menu);
    Dma_ResetBuffers();
    return menu.result;
}
