# 1 "/src/port/build/gen/src/src/menu/menu_z_d.c"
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
# 1 "/src/port/build/gen/src/src/menu/menu_z_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/menu/menu_z_d.c" 2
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
# 3 "/src/port/build/gen/src/src/menu/menu_z_d.c" 2
# 1 "include/sys/misc_a.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/misc_a.h" 2
# 22 "include/sys/misc_a.h"
typedef struct OldPassChar {
               s32 charId;
               s32 item[7];
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
} OldPassChar;


typedef struct OldPassShort {
               s32 charId;
               s32 unk04;
               s32 amount;
               s32 unk0C;
               s32 unk10;
               s32 unk14;
               s32 unk18;
} OldPassShort;

void OldPass_MtSeed(u32 seed);
void OldPass_MtSeedByArray(u32 *key, s32 keyLen);
u32 OldPass_MtNext(void);
void OldPass_ClearBits(void);
void OldPass_PutBits(u32 value, s32 pos, s32 count);
s32 OldPass_GetBit(s32 pos);
u32 OldPass_GetBits(s32 pos, s32 count);
void OldPass_BitsToText(s32 bitCount);
void OldPass_TextToBits(char *text);
void OldPass_Nop(void);
s32 OldPass_DecodeChar(OldPassChar *out, char *text);
s32 OldPass_DecodeShort(OldPassShort *out, char *text);
s32 OldPass_EncodeChar(OldPassChar *in);
s32 OldPass_EncodeShort(OldPassShort *in);
char *OldPass_GetText(void);
void OldPass_RandomChar(OldPassChar *out);
void OldPass_RandomShort(OldPassShort *out);
char *OldPass_GetDebugTextA(void);
char *OldPass_GetDebugTextB(void);




typedef struct ChrPassData {
               s32 charId;
               s32 item[8];
               s32 extraSlots;
               s32 unk28;
} ChrPassData;

void ChrPass_MtSeed(u32 seed);
void ChrPass_MtSeedByArray(u32 *key, s32 keyLen);
u32 ChrPass_MtNext(void);
void ChrPass_ClearBits(void);
void ChrPass_PutBits(u32 value, s32 pos, s32 count);
s32 ChrPass_GetBit(s32 pos);
u32 ChrPass_GetBits(s32 pos, s32 count);
void ChrPass_BitsToText(s32 bitCount);
void ChrPass_TextToBits(char *text);
void ChrPass_Nop(void);
s32 ChrPass_Decode(ChrPassData *out, char *text);
s32 ChrPass_Encode(ChrPassData *in);
char *ChrPass_GetText(void);
void ChrPass_Nop2(void);
void ChrPass_Random(ChrPassData *out);
char *ChrPass_GetDebugText(void);
# 4 "/src/port/build/gen/src/src/menu/menu_z_d.c" 2
# 27 "/src/port/build/gen/src/src/menu/menu_z_d.c"
char gDcPassKeys[2][5][14] = {
    {
        { 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N' },
        { 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 5, 6 },
        { '#', '$', '%', '&', '@', '!', '?', '-', '+', '*', '(', ')', 5, 6 },
        { 4, 4, '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 3, 3 },
        { 0, 0, 0, 0, 1, 1, 1,
          1, 1, 1, 2, 2, 2, 2 },
    },
    {
        { 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n' },
        { 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 5, 6 },
        { '#', '$', '%', '&', '@', '!', '?', '-', '+', '*', '(', ')', 5, 6 },
        { 4, 4, '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 3, 3 },
        { 0, 0, 0, 0, 1, 1, 1,
          1, 1, 1, 2, 2, 2, 2 },
    },
};


static inline s32 DcPass_Wrap(s32 value, s32 lo, s32 hi) {
    if (value < lo) {
        return hi;
    }
    if (value > hi) {
        return lo;
    }
    return value;
}


static inline void DcPass_SetUv(MFlash *flash, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


static inline void DcPass_SetCell(MFlashUv *uv, s32 col, s32 row, s32 w, s32 h) {
    uv->x0 = col * w;
    uv->y0 = row * h;
    uv->x1 = uv->x0 + w;
    uv->y1 = uv->y0 + h;
}


s32 DcPass_Wrap3(s32 value) {
    return DcPass_Wrap(value, 0, 2);
}


char DcPass_GetKey(DcKeyPos *pos) {
    char key = gDcPassKeys[pos->page][pos->row][pos->col];

    if (key == 4) {
        key = '0';
    }
    return key;
}
# 108 "/src/port/build/gen/src/src/menu/menu_z_d.c"
void DcPass_WrapPos(DcKeyPos *pos) {
    pos->page = DcPass_Wrap(pos->page, 0, 2 - 1);
    pos->row = DcPass_Wrap(pos->row, 0, 5 - 1);
    pos->col = DcPass_Wrap(pos->col, 0, 14 - 1);
}





void DcPass_GotoButton(s32 button, DcKeyPos *pos) {
    switch (button) {
    case 2:
        pos->row = 5 - 1;
        pos->col = 12;
        break;
    case 1:
        pos->row = 5 - 1;
        pos->col = 6;
        break;
    }
}


s32 DcPass_IsSameKeyCol(DcKeyPos *pos, s32 col) {
    DcKeyPos other = *pos;

    other.col = col;
    return DcPass_GetKey(pos) == DcPass_GetKey(&other);
}


s32 DcPass_IsSameKeyRow(DcKeyPos *pos, s32 row) {
    DcKeyPos other = *pos;

    other.row = row;
    return DcPass_GetKey(pos) == DcPass_GetKey(&other);
}


void DcPass_GetClipPos(DcKeyPos *pos, DcKeyPos *out) {
    *out = *pos;
    if (pos->row == 1) {
        if (pos->col >= 12) {
            out->row++;
        }
    } else if (pos->row == 3) {
        out->col -= 2;
        if (out->col < 0) {
            out->col = 0;
        }
        if (pos->col >= 12) {
            out->col = 10;
        }
    } else if (pos->row == 4) {
        out->col = DcPass_GetKey(pos);
    }
}


DcKeyPos DcPass_FindKey(char c) {
    DcKeyPos pos;
    char digit[2];

    if (c >= '0' && c <= '9') {
        digit[0] = c;
        digit[1] = 0;
        pos.page = 0;
        pos.row = 3;
        pos.col = atoi(digit);
        return pos;
    }
    for (pos.page = 0; pos.page < 2; pos.page++) {
        for (pos.row = 0; pos.row < 5; pos.row++) {
            for (pos.col = 0; pos.col < 14; pos.col++) {
                if (c == DcPass_GetKey(&pos)) {
                    return pos;
                }
            }
        }
    }
    return pos;
}





void DcPass_DrawKeys(MFlash *flash, DcKeyPos *cur) {
    DcKeyPos out;
    DcKeyPos pos;
    MFlashUv uv;
    char name[0x100];
    char key;
    s32 shift;

    pos.page = cur->page;
    for (pos.row = 0; pos.row < 5 - 1; pos.row++) {
        for (pos.col = 0; pos.col < 14; pos.col++) {
            key = DcPass_GetKey(cur);
            DcPass_GetClipPos(&pos, &out);
            shift = (key >= 'a' && key <= 'z') ? 4 : 0;
            DcPass_SetCell(&uv, out.col, out.row + shift, 0x20, 0x28);
            sprintf(name, "mc_input_code_%d_%02d", out.row + 1, out.col + 1);

            if (key == 5 || key == 6)
                DcPass_SetUv(flash, name, "mc_text_input_code_d_on", &uv);
            else if (key == 3)
                DcPass_SetUv(flash, name, "mc_text_input_code_e_on", &uv);
            else
                DcPass_SetUv(flash, name, "mc_text_input_code_a_on", &uv);
        }
    }
}


void DcPass_DrawButtons(MFlash *flash, s32 page) {
    char name[0x100];
    MFlashUv uv;

    DcPass_SetCell(&uv, 0, 1, 0x100, 0x40);
    sprintf(name, "mc_input_code_5_%02d", 1);
    DcPass_SetUv(flash, name, "mc_text_input_code_b_on", &uv);
    DcPass_SetUv(flash, name, "mc_text_input_code_b_off", &uv);
    if (page == 0) {
        DcPass_SetCell(&uv, 0, 3, 0x100, 0x40);
    } else {
        uv.x0 = 0;
        uv.x1 = 0x100;
        uv.y0 = 0x80;
        uv.y1 = 0xC0;
    }
    sprintf(name, "mc_input_code_5_%02d", 2);
    DcPass_SetUv(flash, name, "mc_text_input_code_c_on", &uv);
    DcPass_SetUv(flash, name, "mc_text_input_code_c_off", &uv);
    DcPass_SetCell(&uv, 0, 0, 0x100, 0x40);
    sprintf(name, "mc_input_code_5_%02d", 3);
    DcPass_SetUv(flash, name, "mc_text_input_code_b_on", &uv);
    DcPass_SetUv(flash, name, "mc_text_input_code_b_off", &uv);
    uv.x0 = 0;
    uv.x1 = 0x200;
    uv.y0 = page << 7;
    uv.y1 = (page << 7) + 0x80;
    DcPass_SetUv(flash, 0, "mc_text_keyboard", &uv);
}


void DcPass_LightKey(MFlash *flash, DcKeyPos *pos, s32 on) {
    MFlashRef ref;
    DcKeyPos out;
    char name[0x100];

    DcPass_WrapPos(pos);
    DcPass_GetClipPos(pos, &out);
    sprintf(name, "mc_input_code_%d_%02d", out.row + 1, out.col + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void DcPass_FlashKey(MFlash *flash, DcKeyPos *pos) {
    MFlashRef ref;
    DcKeyPos out;
    char name[0x100];

    DcPass_GetClipPos(pos, &out);
    sprintf(name, "mc_input_code_%d_%02d", out.row + 1, out.col + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_ok");
}


void DcPass_DrawKeyboard(DcPass *pass) {
    MFlash * __ptr32 __uptr flash = &pass->view.flash[0];
    DcKeyPos * __ptr32 __uptr pos = &pass->keyPos;

    DcPass_DrawKeys(flash, pos);
    DcPass_DrawButtons(flash, pos->page);
}


void DcPassText_Clear(DcPassText *text) {
    s32 i;

    for (i = 0; i < 0x22; i++) {
        text->text[i] = ' ';
    }
    text->text[0x22] = 0;
}


void DcPassText_Put(DcKeyPos *pos, DcPassText *text) {
    text->text[text->cursor] = DcPass_GetKey(pos);
    if (text->cursor < 0x22 - 1) {
        text->cursor++;
    }
}


s32 DcPassText_Delete(DcPassText *text) {
    if (text->cursor == 0) {
        if (text->text[0] == ' ') {
            return 1;
        }
    } else if (text->text[text->cursor] == ' ') {
        text->cursor--;
        text->text[text->cursor] = ' ';
        goto done;
    }
    text->text[text->cursor--] = ' ';
done:
    if (text->cursor < 0) {
        text->cursor = 0;
    }
    return 0;
}


s32 DcPassText_IsFull(DcPassText *text) {
    s32 i;

    for (i = 0; i < 0x22; i++) {
        if (text->text[i] == ' ') {
            return 0;
        }
    }
    return 1;
}


void DcPass_DrawText(MFlash *flash, char *text) {
    MFlashUv uv;
    char name[0x100];
    DcKeyPos pos;
    s32 i;

    for (i = 0; i < 0x22 + 1; i++) {
        char c = text[i];

        pos = DcPass_FindKey(c);
        if (c >= 'a' && c <= 'z') {
            DcPass_SetCell(&uv, pos.col, pos.row + 4, 0x20, 0x28);
        } else {
            DcPass_SetCell(&uv, pos.col, pos.row, 0x20, 0x28);
        }
        if (i < 17) {
            sprintf(name, "mc_input_pass_%d_%02d", 1, i + 1);
        } else {
            sprintf(name, "mc_input_pass_%d_%02d", 2, i - 16);
        }
        DcPass_SetUv(flash, 0, name, &uv);
    }
}


void DcPass_DrawCursor(MFlash *flash, DcPassText *text) {
    char name[0x100];
    MFlashRef ref;
    s32 x;
    s32 y;
    s32 cx;
    s32 cy;

    if (text->cursor < 17) {
        sprintf(name, "mc_input_pass_%d_%02d", 1, text->cursor + 1);
    } else {
        sprintf(name, "mc_input_pass_%d_%02d", 2, text->cursor - 16);
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGetPos(flash, &ref, &x, &y);
    Flash_FindLabel(flash, 0, "mc_input_cursor", &ref);
    Flash_ClipSetOffset(flash, &ref, 0, 0);
    Flash_ClipGetPos(flash, &ref, &cx, &cy);
    x -= cx;
    y -= cy;
    Flash_FindLabel(flash, 0, "mc_input_cursor", &ref);
    Flash_ClipSetOffset(flash, &ref, x, y + 10);
}





s32 DcPassText_Pack(DcPassText *text) {
    s32 i;

    for (i = 0; text->text[i] != 0; i++) {
        text->pass[i] = text->text[i];
        if (text->text[i] == ' ' && i < 0x20) {
            return 1;
        }
    }
    text->pass[i] = 0;
    if (text->pass[0x20] == ' ') {
        if (text->pass[0x21] == ' ') {
            text->pass[0x20] = 0;
        } else {
            return 1;
        }
    }
    text->len = strlen(text->pass);
    return 0;
}


void DcPassList_Refresh(DcPassList *list) {
    s32 i;

    for (i = 0; i < 14; i++) {
        list->chara[i] = ((ZSave * __ptr32 __uptr )gSaveData)->rec[i].chara;
    }
}


void DcPass_StoreRec(ZStatus *status, DcPassList *list) {
    s32 idx = list->top + list->cursor;

    list->chara[idx] = status->chara;
    ((ZSave * __ptr32 __uptr )gSaveData)->rec[idx] = status->rec;
    ((ZProgress * __ptr32 __uptr )gProgress)->flags |= 1;
}


static inline s32 DcPass_IsListed(DcPass *pass, s32 chara) {
    s32 i;

    for (i = 0; i < pass->gridCount; i++) {
        if (pass->grid[i].id == chara) {
            return 1;
        }
    }
    return 0;
}
# 464 "/src/port/build/gen/src/src/menu/menu_z_d.c"
s32 DcPass_Decode(DcPass *pass) {
    ChrPassData data;
    OldPassChar old;
    ZChrEntry * __ptr32 __uptr chrTbl;
    u16 attr;
    s32 i;

    memset(&data, 0, sizeof(ChrPassData));
    if (DcPassText_Pack(&pass->text) != 0) {
        return 0;
    }
    do {
        if (pass->text.len == 32) {
            memset(&old, 0, sizeof(OldPassChar));
            if (OldPass_DecodeChar(&old, pass->text.pass) != 1) {
                return 0;
            }
            if (!PassChk_IsOldValid(&old)) {
                return 0;
            }
            PassChk_ConvertOld(&data, &old);
        } else if (pass->text.len == 34) {
            if (ChrPass_Decode(&data, pass->text.pass) == 1) {
                if (!PassChk_IsValid(&data)) {
                    return 0;
                }
            } else {
                return 0;
            }
        } else {
            return 0;
        }
        if (!DcPass_IsListed(pass, data.charId)) {
            return 0;
        }
    } while (0);
    pass->status.rec.chara = data.charId;
    pass->status.chara = data.charId;
    for (i = 0; i < 8; i++) {
        pass->status.rec.item[i] = data.item[i];
    }
    pass->status.rec.level = data.extraSlots;
    ItemSet_GetBonus(pass->status.rec.item, pass->itemTbl, &pass->status.val[0]);
    chrTbl = (ZChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    attr = chrTbl[pass->status.chara].flags;
    pass->flags |= 8;
    pass->status.attr = (attr ^ 1) & 1;
    DcPassList_Refresh(&pass->list);
    return 1;
}







void DcPass_UpdateFace(DcPass *pass) {
    MTexRes * __ptr32 __uptr res;

    if (pass->flags & 8) {
        File_CancelRequests();
        File_Request(pass->status.chara + 0x2F9, pass->faceFile, 0x16800);
        if ((pass->flags) & (8)) { (pass->flags) ^= (8); };
        pass->flags |= 0x10;
        pass->faceAlpha = 0x0p0f;
        if ((pass->flags) & (0x20)) { (pass->flags) ^= (0x20); };
    }
    if (pass->flags & 0x10) {
        if (File_UpdateRequests()) {
            res = 0;
            Sprite_Unpack(pass->faceFile, pass->faceRes, 0);
            res = pass->faceRes;
            Res_RelocateOffsets(&res, res, res);
            pass->view.tex1[7] = res->tex;
            if ((pass->flags) & (0x10)) { (pass->flags) ^= (0x10); };
            pass->flags |= 0x20;
        }
    }
    if (pass->flags & 0x20) {
        if (pass->faceAlpha < 0x800000p-23f) {
            pass->faceAlpha += 0xccccccp-28f;
        }
    }
}


void DcPass_DrawTextLine(DcPass *pass) {
    MFlash * __ptr32 __uptr flash = &pass->view.flash[0];
    DcPassText * __ptr32 __uptr text = &pass->text;

    DcPass_DrawText(flash, text->text);
    DcPass_DrawCursor(flash, text);
}


static inline void DcPass_SetVisible(MFlash *flash, char *parent, char *name, s32 on) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetFlags(flash, &ref, 2, on);
}


static inline void DcPass_SetTex(MFlash *flash, char *parent, char *name, s32 tex) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetTex(flash, &ref, tex);
}
# 594 "/src/port/build/gen/src/src/menu/menu_z_d.c"
void DcPass_DrawStatus(DcPassView *view, ZStatus *status) {
    char name[0x100];
    char sub[0x100];
    MFlashUv uv;
    s32 i;
    s32 j;

    for (i = status->val[0]; i < 7; i++) {
        sprintf(name, "mc_status_ability_plus_%d", i + 4);
        DcPass_SetVisible(&view->flash[1], "mc_status_ability_base2_1", name, 0);
    }
    DcPass_SetCell(&uv, 0, i, 0x80, 0x14);
    DcPass_SetUv(&view->flash[1], "mc_status_ability_base2_1", "mc_text_ability_&d", &uv);
    for (i = 0; i < 4; i++) {
        s32 value = status->val[i + 1];

        sprintf(name, "mc_status_ability_base1_%d", i + 1);
        for (j = 0; j < 4; j++) {
            sprintf(sub, "mc_status_ability_minus_%d", j + 1);
            DcPass_SetVisible(&view->flash[1], name, sub, 0);
            sprintf(sub, "mc_status_ability_plus_%d", j + 1);
            DcPass_SetVisible(&view->flash[1], name, sub, 0);
            if (value < 0 && value < -j && -j <= 0) {
                sprintf(sub, "mc_status_ability_minus_%d", j + 1);
                DcPass_SetVisible(&view->flash[1], name, sub, 1);
            } else if (value > 0 && j >= 0 && j < value) {
                sprintf(sub, "mc_status_ability_plus_%d", j + 1);
                DcPass_SetVisible(&view->flash[1], name, sub, 1);
            }
        }
        DcPass_SetCell(&uv, 0, i, 0x80, 0x14);
        sprintf(name, "mc_status_ability_base1_%d", i);
        DcPass_SetUv(&view->flash[1], name, "mc_text_ability_1", &uv);
    }
    {
        MFlashRef ref;

        Flash_FindLabel(&view->flash[1], 0, "mc_status_attribute", &ref);
        Flash_ClipSetTex(&view->flash[1], &ref, status->attr);
    }
    DcPass_SetCell(&uv, 0, i, 0x80, 0x14);
    sprintf(name, "mc_status_ability_base1_%d", i);
    DcPass_SetUv(&view->flash[1], name, "mc_text_ability_1", &uv);
}
# 647 "/src/port/build/gen/src/src/menu/menu_z_d.c"
static inline void DcPass_SetFaceAlpha(DcPass *pass) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &pass->view.flash[1];

    Flash_FindLabel(flash, 0, "mc_single_chara_r", &ref);
    Flash_ClipSetAlpha(flash, &ref, pass->faceAlpha);
}



void DcPass_ClipBegin(void);
void DcPass_ClipEnd(void);


static inline void DcPass_Say(DcPass *pass, s32 line) {
    Voice_PlayWithSubtitle(pass->view.subtitles, 0x8398, line);
    pass->voiceLine = line;
}






static inline void DcPass_SetCellB(MFlashUv *uv, s32 col, s32 row, s32 w, s32 h) {
    uv->x0 = col * w;
    uv->x1 = uv->x0 + w;
    uv->y0 = row * h;
    uv->y1 = uv->y0 + h;
}


void DcPass_SetListClip(DcPassView *view) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash = &view->flash[1];
    s32 i;

    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetCallbackA(flash, &ref, DcPass_ClipBegin, 0);
        Flash_ClipSetCallbackB(flash, &ref, DcPass_ClipEnd, 0);
    }
}


void DcPass_HideArrow(DcPassView *view, s32 up) {
    MFlashRef ref;
    char parent[0x100];
    char name[0x100];
    MFlash * __ptr32 __uptr flash = &view->flash[1];

    if (up) {
        strcpy(parent, "mc_yajirusi_up");
        strcpy(name, "mc_yajirusi_icon_up");
    } else {
        strcpy(parent, "mc_yajirusi_down");
        strcpy(name, "mc_yajirusi_icon_down");
    }
    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetFlags(flash, &ref, 2, 0);
}


void DcPass_DrawArrows(DcPassView *view, DcPassList *list) {
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &view->flash[1];
    s32 top;

    DcPass_SetCellB(&uv, 0, 1, 0x20, 0x20);
    DcPass_SetUv(flash, "mc_yajirusi_up", "mc_yajirusi_icon_up", &uv);
    DcPass_SetCellB(&uv, 1, 1, 0x20, 0x20);
    DcPass_SetUv(flash, "mc_yajirusi_down", "mc_yajirusi_icon_down", &uv);
    top = list->top;
    if (top == 0) {
        DcPass_HideArrow(view, 1);
    } else if (top == 14 - 3) {
        DcPass_HideArrow(view, 0);
    }
}


void DcPass_DrawScrollBar(DcPassView *view, DcPassList *list) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &view->flash[1];
    s32 range = 0xB5;
    s32 num = 14;
    s32 y = list->top * range / num;

    Flash_FindLabel(flash, 0, "mc_scroll_bar_point", &ref);
    Flash_ClipSetScale(flash, &ref, 0x800000p-23f, 0x9b3ee6p-23f);
    Flash_ClipSetOffset(flash, &ref, 0, y);
}


void DcPass_LightRow(DcPassView *view, DcPassList *list, s32 on) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash = &view->flash[1];

    sprintf(name, "mc_menu_plate2_%d", list->cursor + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


s32 DcPass_ClampTop(DcPassList *list) {
    if (list->top < 0) {
        list->top = 0;
        return 0;
    }
    if (list->top > 14 - 3) {
        list->top = 14 - 3;
        return 0;
    }
    return 1;
}
# 786 "/src/port/build/gen/src/src/menu/menu_z_d.c"
void DcPass_DrawRows(DcPassView *view, DcPassList *list) {
    MFlashRef ref;
    char name[0x100];
    s32 i;
    s32 chara;
    char * __ptr32 __uptr buf = name;

    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        if (i != 3) {
            chara = list->chara[i + list->top];
            if (i == list->cursor) {
                if (chara == -1) {
                    buf = name;
                    Flash_FindLabel(&view->flash[1], 0, name, &ref);
                    Flash_ClipSetAlpha(&view->flash[1], &ref, 0x800000p-23f);
                    continue;
                }
            } else if (chara == -1) {
                goto empty;
            }
            Flash_FindLabel(&view->flash[1], name, "mc_menu_text1_on", &ref);
            TextBox_AttachLine(&view->flash[1], &ref, 0, 0, chara, &view->nameBox[i]);
            Flash_FindLabel(&view->flash[1], buf, "mc_menu_text2_on", &ref);
            TextBox_AttachLine(&view->flash[1], &ref, 0, 0, chara, &view->formBox[i]);
            Flash_FindLabel(&view->flash[1], 0, name, &ref);
            Flash_ClipSetAlpha(&view->flash[1], &ref, 0x800000p-23f);
        } else {
            chara = list->chara[list->extra];
            if (chara == -1) {
            empty:
                Flash_FindLabel(&view->flash[1], 0, name, &ref);
                Flash_ClipSetAlpha(&view->flash[1], &ref, 0x800000p-24f);
                continue;
            }
            Flash_FindLabel(&view->flash[1], name, "mc_menu_text1_on", &ref);
            TextBox_AttachLine(&view->flash[1], &ref, 0, 0, chara, &view->nameBoxB);
            Flash_FindLabel(&view->flash[1], name, "mc_menu_text2_on", &ref);
            TextBox_AttachLine(&view->flash[1], &ref, 0, 0, chara, &view->formBoxB);
            Flash_FindLabel(&view->flash[1], 0, name, &ref);
            Flash_ClipSetAlpha(&view->flash[1], &ref, 0x800000p-23f);
        }
    }
}


void DcPass_DrawList(DcPass *pass) {
    DcPass_SetListClip(&pass->view);
    DcPass_DrawArrows(&pass->view, &pass->list);
    DcPass_DrawScrollBar(&pass->view, &pass->list);
    DcPass_DrawRows(&pass->view, &pass->list);
}


void DcPass_AnimGuide(DcPass *pass) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &pass->view.flash[pass->movie];

    Flash_FindLabel(flash, 0, "mc_guide_blma_eye", &ref);
    FlashAnim_Blink(flash, &ref, &pass->view.blink, 0);
    Flash_FindLabel(flash, 0, "mc_guide_blma_mouth", &ref);
    if (Voice_GetStat(0) != 5) {
        FlashAnim_Talk(flash, &ref, &pass->view.talk, 0);
    } else {
        FlashAnim_ShowNext2(flash, &ref, 0);
    }
}


void DcPass_AnimBg(DcPass *pass) {
    MFlashRef ref;
    MFlashUv uv;
    s32 i;

    uv.y0 = 0;
    uv.y1 = 0x40;
    uv.x0 = 0;
    uv.x1 = 0x40;
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(&pass->view.flash[i], 0, "mc_compane_3", &ref);
        FlashAnim_Scroll(&pass->view.flash[i], &ref, &uv, &pass->view.scroll, 0, (-0x9c09c0p-26f), 0x0p0f);
    }
}


void DcPass_DrawNames(DcPass *pass) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &pass->view.flash[1];
    s32 chara = pass->status.chara;

    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &pass->view.nameBoxL);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &pass->view.formBoxL);
    Flash_FindLabel(flash, 0, "mc_name_text_r", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &pass->view.nameBoxR);
    Flash_FindLabel(flash, 0, "mc_form_text_r", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &pass->view.formBoxR);
}


s32 DcPass_IsPrevPressed(void) {
    if (gPad[0].status == 0 && (*(u64 * __ptr32 __uptr )&gPad[0].gameRepeat & (0x00004000 | 0x00008000))) {
        return 1;
    }
    return 0;
}


s32 DcPass_IsNextPressed(void) {
    if (gPad[0].status == 0 && (*(u64 * __ptr32 __uptr )&gPad[0].gameRepeat & (0x00010000 | 0x00020000))) {
        return 1;
    }
    return 0;
}


void DcPass_ResetBlink(DcPassView *view) {
    view->blink = Rand_Range(0x20);
}


void DcPass_ResetText(DcPassText *text) {
    text->unk50 = -100;
    text->unk58 = 1;
    text->unk54 = -100;
    DcPassText_Clear(text);
}


void DcPass_Start(DcPass *pass) {
    DcPass_ResetBlink(&pass->view);
    DcPass_ResetText(&pass->text);
    pass->state = 0;
    pass->timer = 30;
}


void DcPass_Update(DcPass *pass) {
    s32 i;

    for (i = 0; i < 2; i++) {
        Flash_Advance(&pass->view.flash[i]);
    }
}





static inline u8 *DcPass_Section(DcPass *pass, s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(pass->res) + ((((u32 * __ptr32 __uptr )(pass->res))[n] >> 2) << 2));
}
# 947 "/src/port/build/gen/src/src/menu/menu_z_d.c"
void DcPass_Init(DcPass *pass, s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    pass->pack = ((u8 * __ptr32 __uptr )(gMenuArc8) + ((((u32 * __ptr32 __uptr )(gMenuArc8))[section] >> 2) << 2));
    pass->res = Sprite_Unpack(pass->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 10, "host:data/ps2/test/datacenter/password_input/" "dc_select_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.bg = res;
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 15, "host:data/ps2/test/datacenter/password_input/" "dc_compane_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex0[0] = ((res)->tex + (0) * 0x40);
    pass->view.tex0[1] = ((res)->tex + (1) * 0x40);
    pass->view.tex0[2] = ((res)->tex + (2) * 0x40);
    pass->view.tex0[3] = ((res)->tex + (3) * 0x40);
    pass->view.tex0[4] = ((res)->tex + (4) * 0x40);
    pass->view.tex0[5] = ((res)->tex + (5) * 0x40);
    pass->view.tex0[6] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 15, "host:data/ps2/test/datacenter/password_input/" "dc_compane_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[0] = ((res)->tex + (0) * 0x40);
    pass->view.tex1[1] = ((res)->tex + (1) * 0x40);
    pass->view.tex1[2] = ((res)->tex + (2) * 0x40);
    pass->view.tex1[3] = ((res)->tex + (3) * 0x40);
    pass->view.tex1[4] = ((res)->tex + (4) * 0x40);
    pass->view.tex1[5] = ((res)->tex + (5) * 0x40);
    pass->view.tex1[6] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 16, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_EFFECT_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex0[24] = ((res)->tex + (0) * 0x40);
    pass->view.tex0[25] = ((res)->tex + (1) * 0x40);
    pass->view.tex0[26] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 16, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_EFFECT_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[30] = ((res)->tex + (0) * 0x40);
    pass->view.tex1[31] = ((res)->tex + (1) * 0x40);
    pass->view.tex1[32] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 11, "host:data/ps2/test/datacenter/password_input/" "dc_select_guide_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex0[27] = ((res)->tex + (0) * 0x40);
    pass->view.tex0[28] = ((res)->tex + (1) * 0x40);
    pass->view.tex0[29] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 11, "host:data/ps2/test/datacenter/password_input/" "dc_select_guide_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[34] = ((res)->tex + (0) * 0x40);
    pass->view.tex1[35] = ((res)->tex + (1) * 0x40);
    pass->view.tex1[36] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 1, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_1_TEX_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex0[7] = ((res)->tex + (0) * 0x40);
    pass->view.tex0[10] = ((res)->tex + (1) * 0x40);
    pass->view.tex0[12] = ((res)->tex + (2) * 0x40);
    pass->view.tex0[14] = ((res)->tex + (3) * 0x40);
    pass->view.tex0[15] = ((res)->tex + (4) * 0x40);
    pass->view.tex0[16] = ((res)->tex + (5) * 0x40);
    pass->view.tex0[18] = ((res)->tex + (6) * 0x40);
    pass->view.tex0[19] = ((res)->tex + (7) * 0x40);
    pass->view.tex0[20] = ((res)->tex + (8) * 0x40);
    pass->view.tex0[22] = ((res)->tex + (9) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 2, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_1_TEXT_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex0[8] = ((res)->tex + (0) * 0x40);
    pass->view.tex0[9] = ((res)->tex + (1) * 0x40);
    pass->view.tex0[11] = ((res)->tex + (2) * 0x40);
    pass->view.tex0[13] = ((res)->tex + (3) * 0x40);
    pass->view.tex0[17] = ((res)->tex + (4) * 0x40);
    pass->view.tex0[21] = ((res)->tex + (5) * 0x40);
    pass->view.tex0[23] = ((res)->tex + (6) * 0x40);
    ({ __auto_type __r2l1 = (pass->view.tex0); __auto_type __r2l2 = (DcPass_Section(pass, 17, "host:data/ps2/test/datacenter/password_input/" "password_input_1_PS2_.fod")); __auto_type __r2l3 = (&pass->view.flash[0]); Flash_Create(__r2l3, __r2l2, __r2l1); });
    Flash_Play(&pass->view.flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 3, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_2_TEX_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[8] = ((res)->tex + (0) * 0x40);
    pass->view.tex1[9] = ((res)->tex + (1) * 0x40);
    pass->view.tex1[10] = ((res)->tex + (2) * 0x40);
    pass->view.tex1[11] = ((res)->tex + (3) * 0x40);
    pass->view.tex1[15] = ((res)->tex + (4) * 0x40);
    pass->view.tex1[16] = ((res)->tex + (5) * 0x40);
    pass->view.tex1[19] = ((res)->tex + (6) * 0x40);
    pass->view.tex1[20] = ((res)->tex + (7) * 0x40);
    pass->view.tex1[22] = ((res)->tex + (8) * 0x40);
    pass->view.tex1[23] = ((res)->tex + (9) * 0x40);
    pass->view.tex1[24] = ((res)->tex + (10) * 0x40);
    pass->view.tex1[25] = ((res)->tex + (11) * 0x40);
    pass->view.tex1[26] = ((res)->tex + (12) * 0x40);
    pass->view.tex1[29] = ((res)->tex + (13) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 5, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_ball_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[13] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcPass_Section(pass, 4, "host:data/ps2/test/datacenter/password_input/" "pwd_imput_2_TEXT_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    pass->view.tex1[12] = ((res)->tex + (0) * 0x40);
    pass->view.tex1[14] = ((res)->tex + (1) * 0x40);
    pass->view.tex1[21] = ((res)->tex + (2) * 0x40);
    pass->view.tex1[33] = ((res)->tex + (3) * 0x40);
    pass->view.tex1[7] = 0;
    pass->view.tex1[17] = 0;
    pass->view.tex1[18] = 0;
    pass->view.tex1[27] = 0;
    pass->view.tex1[28] = 0;
    ({ __auto_type __r2l4 = (pass->view.tex1); __auto_type __r2l5 = (DcPass_Section(pass, 18, "host:data/ps2/test/datacenter/password_input/" "password_input_2_PS2_.fod")); __auto_type __r2l6 = (&pass->view.flash[1]); Flash_Create(__r2l6, __r2l5, __r2l4); });
    Flash_Play(&pass->view.flash[1], 1);
    pass->view.nameText = DcPass_Section(pass, 13, "host:data/ps2/test/datacenter/password_input/" "chara_name_JP_PS2_.pak");
    pass->view.formText = DcPass_Section(pass, 14, "host:data/ps2/test/datacenter/password_input/" "chara_form_JP_PS2_.pak");
    for (i = 0; i < 3; i++) {
        TextBox_Init(&pass->view.nameBox[i], pass->view.nameText, 2);
        TextBox_SetRect(&pass->view.nameBox[i], 0xAF, 0x1FF, 0x6A, 0x132);
        TextBox_SetUnk80(&pass->view.nameBox[i], 1);
        TextBox_Init(&pass->view.formBox[i], pass->view.formText, 4);
        TextBox_SetRect(&pass->view.formBox[i], 0xAF, 0x1FF, 0x6A, 0x132);
        TextBox_SetUnk80(&pass->view.formBox[i], 1);
    }
    TextBox_Init(&pass->view.nameBoxB, pass->view.nameText, 2);
    TextBox_SetRect(&pass->view.nameBoxB, 0xAF, 0x1FF, 0x6A, 0x132);
    TextBox_SetUnk80(&pass->view.nameBoxB, 1);
    TextBox_Init(&pass->view.formBoxB, pass->view.formText, 4);
    TextBox_SetRect(&pass->view.formBoxB, 0xAF, 0x1FF, 0x6A, 0x132);
    TextBox_SetUnk80(&pass->view.formBoxB, 1);
    TextBox_Init(&pass->view.nameBoxL, pass->view.nameText, 1);
    TextBox_Init(&pass->view.formBoxL, pass->view.formText, 1);
    TextBox_Init(&pass->view.nameBoxR, pass->view.nameText, 2);
    TextBox_Init(&pass->view.formBoxR, pass->view.formText, 2);
    pass->faceFile = Heap_Alloc(0x16800, 0x40, 0, 2);
    pass->faceRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    File_LoadSync(pass->status.chara + 0x2F9, pass->faceFile, 0x16800);
    pass->view.subtitles = DcPass_Section(pass, 9, "host:data/ps2/test/datacenter/password_input/" "dcenter_lips_PS2_.pak");
    pass->view.msgText = DcPass_Section(pass, 8, "host:data/ps2/test/datacenter/password_input/" "dc_msg_JP_PS2_.pak");
    ({ __auto_type __r2l7 = ((s32)pass->view.unk17C); __auto_type __r2l8 = (pass->view.msgText); __auto_type __r2l9 = (DcPass_Section(pass, 6, "host:data/ps2/test/datacenter/password_input/" "if_msg_window_PS2_.pak")); MsgWin_Init(__r2l9, __r2l8, 0, __r2l7); });
    pass->view.dialogMsg = DcPass_Section(pass, 21, "host:data/ps2/test/datacenter/password_input/" "font_datacenter_JP_PS2_.pak");
    ({ __auto_type __r2l10 = (pass->view.dialogMsg); __auto_type __r2l11 = (DcPass_Section(pass, 7, "host:data/ps2/test/datacenter/password_input/" "if_system_window_JP_PS2_.pak")); Dialog_Init(__r2l11, __r2l10, 0); });
    pass->itemTbl = (ZItemEntry * __ptr32 __uptr )DcPass_Section(pass, 12, "host:data/ps2/test/datacenter/password_input/" "zitem_parameter_PS2_.dat");
    PassChk_Init((u32 * __ptr32 __uptr )DcPass_Section(pass, 19, "host:data/ps2/test/datacenter/password_input/" "zitem_parameter_PS2_.pak"));
    pass->grid = (DcGridCell * __ptr32 __uptr )(DcPass_Section(pass, 20, "host:data/ps2/test/datacenter/password_input/" "character_select_order_PS2_.dat") + 0x10);
    pass->gridCount = *(s32 * __ptr32 __uptr )DcPass_Section(pass, 20, "host:data/ps2/test/datacenter/password_input/" "character_select_order_PS2_.dat");
}


void DcPass_Term(DcPass *pass) {
    s32 i;

    MsgWin_Term();
    Dialog_Term();
    PassChk_Term();
    for (i = 0; i < 2; i++) {
        Flash_Destroy(&pass->view.flash[i]);
    }
    if (pass->res != 0) {
        Heap_Free(pass->res);
        pass->res = 0;
    }
    if (pass->faceFile != 0) {
        Heap_Free(pass->faceFile);
        pass->faceFile = 0;
    }
    if (pass->faceRes != 0) {
        Heap_Free(pass->faceRes);
        pass->faceRes = 0;
    }
}


void DcPass_Draw(DcPass *pass) {
    MFlash * __ptr32 __uptr flash0 = &pass->view.flash[0];

    if (!(pass->flags & 4)) {
        DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
        DcPass_LightRow(&pass->view, &pass->list, 1);
        Flash_GotoLabel(flash0, "fl_input_in", 1);
        pass->flags |= 4;
    }
    DcPass_DrawKeyboard(pass);
    DcPass_DrawTextLine(pass);
    DcPass_SetFaceAlpha(pass);
    DcPass_DrawStatus(&pass->view, &pass->status);
    DcPass_DrawList(pass);
    DcPass_DrawNames(pass);
    DcPass_AnimGuide(pass);
    DcPass_AnimBg(pass);
    Sprite_DrawPicture(pass->view.bg, 0, 0, 0x80);
    Flash_Draw(&pass->view.flash[pass->movie]);
    MsgWin_Draw(0, 0, pass->voiceLine);
    Dialog_Draw(0);
}


void DcPass_ConfirmRow(DcPass *pass) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash = &pass->view.flash[1];

    sprintf(name, "mc_menu_plate2_%d", pass->list.cursor + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_ok");
}


static inline s32 DcPass_ClampCursor(DcPassList *list) {
    if (list->cursor < 0) {
        list->cursor = 0;
        return 1;
    }
    if (list->cursor > 3 - 1) {
        list->cursor = 3 - 1;
        return 1;
    }
    return 0;
}


static inline s32 DcPass_GetSlot(DcPassList *list) {
    return list->top + list->cursor;
}


static inline void DcPass_SwitchMovie(DcPass *pass) {
    if (pass->view.flash[0].trig & 1) {
        pass->movie = 1;
        Flash_GotoLabel(&pass->view.flash[1], "fl_new_character", 1);
    } else if (pass->view.flash[1].trig & 1) {
        pass->movie = 0;
        Flash_GotoLabel(&pass->view.flash[0], "fl_input_in", 1);
    }
}


static inline void DcPass_Leave(DcPass *pass) {
    pass->result = 0;
    pass->flags |= 1;
    Flash_GotoLabel(&pass->view.flash[0], "fl_input_out", 1);
}


void DcPass_Input(DcPass *pass) {
    s32 ret;

    if (!(pass->view.flash[0].flags & 2)) {
        return;
    }
    if (pass->flags & 1) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    DcPass_SwitchMovie(pass);
    switch (pass->state) {
    case 0:
        if (pass->movie == 1) {
            break;
        }
        if (DcPass_IsPrevPressed()) {
            if (pass->text.cursor > 0) {
                pass->text.cursor--;
                Snd_PlaySe(1, 0);
            }
        } else if (DcPass_IsNextPressed()) {
            if (pass->text.cursor < 0x21) {
                pass->text.cursor++;
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].status == 1 && (gPad[0].gameHeld & 0x00000800)) {
            break;
        } else if (gPad[0].gameRepeat & 0x00000001) {
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
            do {
                pass->keyPos.col--;
            } while (DcPass_IsSameKeyCol(&pass->keyPos, pass->keyPos.col + 1));
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000002) {
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
            do {
                pass->keyPos.col++;
            } while (DcPass_IsSameKeyCol(&pass->keyPos, pass->keyPos.col - 1));
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000008) {
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
            do {
                pass->keyPos.row--;
            } while (DcPass_IsSameKeyRow(&pass->keyPos, pass->keyPos.row + 1));
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
            do {
                pass->keyPos.row++;
            } while (DcPass_IsSameKeyRow(&pass->keyPos, pass->keyPos.row - 1));
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000100) {
            pass->keyPos.page++;
            DcPass_WrapPos(&pass->keyPos);
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00001000) {
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
            DcPass_GotoButton(2, &pass->keyPos);
            DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            DcPass_FlashKey(pass->view.flash, &pass->keyPos);
            switch (DcPass_GetKey(&pass->keyPos)) {
            case 1:
                pass->keyPos.page++;
                DcPass_WrapPos(&pass->keyPos);
                break;
            case 2:
                if (DcPass_Decode(pass)) {
                    pass->state = 2;
                    Flash_GotoLabel(&pass->view.flash[0], "fl_new_character", 1);
                } else {
                    DcPass_Say(pass, 0x13);
                    pass->state = 1;
                    Flash_GotoLabel(&pass->view.flash[0], "fl_failure_in", 1);
                    MsgWin_Open();
                }
                break;
            case 3:
                if (DcPassText_Delete(&pass->text)) {
                case 0:
                    DcPass_Leave(pass);
                }
                break;
            case 5:
                if (pass->text.cursor > 0) {
                    pass->text.cursor--;
                }
                break;
            case 6:
                if (pass->text.cursor < 0x21) {
                    pass->text.cursor++;
                }
                break;
            default:
                if (pass->text.cursor == 0x21) {
                    DcPassText_Put(&pass->keyPos, &pass->text);
                    if (DcPassText_IsFull(&pass->text)) {
                        DcPass_LightKey(pass->view.flash, &pass->keyPos, 0);
                        DcPass_GotoButton(2, &pass->keyPos);
                        DcPass_LightKey(pass->view.flash, &pass->keyPos, 1);
                    }
                } else {
                    DcPassText_Put(&pass->keyPos, &pass->text);
                }
                break;
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            if (DcPassText_Delete(&pass->text)) {
                DcPass_Leave(pass);
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if ((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) {
            pass->state = 0;
            Flash_GotoLabel(&pass->view.flash[0], "fl_failure_out", 1);
            MsgWin_Close();
            if (gPad[0].gamePressed & 0x00000200) {
                Snd_PlaySe(1, 1);
                Voice_StopWithLip();
            }
        }
        break;
    case 2:
        if (gPad[0].gamePressed & 0x00000200) {
            if (pass->movie == 1) {
                pass->state = 3;
                Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_in", 1);
                DcPass_Say(pass, 0x14);
                MsgWin_Open();
                if (gPad[0].gamePressed & 0x00000200) {
                    Snd_PlaySe(1, 1);
                }
            }
        }
        break;
    case 3:
        if ((gPad[0].gameRepeat & 0x00000008) && DcPass_GetSlot(&pass->list) != 0) {
            DcPass_LightRow(&pass->view, &pass->list, 0);
            pass->list.cursor--;
            if (DcPass_ClampCursor(&pass->list)) {
                pass->list.top--;
                if (DcPass_ClampTop(&pass->list)) {
                    Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_down", 1);
                    pass->list.extra = pass->list.top + 3;
                }
            }
            DcPass_LightRow(&pass->view, &pass->list, 1);
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gameRepeat & 0x00000004) && DcPass_GetSlot(&pass->list) != 14 - 1) {
            DcPass_LightRow(&pass->view, &pass->list, 0);
            pass->list.cursor++;
            if (DcPass_ClampCursor(&pass->list)) {
                pass->list.top++;
                if (DcPass_ClampTop(&pass->list)) {
                    Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_up", 1);
                    pass->list.extra = pass->list.top - 1;
                }
            }
            DcPass_LightRow(&pass->view, &pass->list, 1);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x00000400) {
            pass->state = 4;
            Dialog_SetMsg(1);
            Dialog_Start(0);
            Dialog_SetCursor(1);
            Dialog_SetChoices(1);
            Voice_StopWithLip();
        } else if ((gPad[0].gamePressed & 0x00000001) && pass->list.top + 2 >= 3) {
            pass->list.top -= 3;
            DcPass_ClampTop(&pass->list);
            Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_down", 1);
            pass->list.extra = pass->list.top + 3;
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gamePressed & 0x00000002) && pass->list.top != 14 - 3) {
            pass->list.top += 3;
            DcPass_ClampTop(&pass->list);
            Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_up", 1);
            pass->list.extra = pass->list.top - 1;
            Snd_PlaySe(1, 0);
        }
        if (gPad[0].gamePressed & 0x00000200) {
            DcPass_ConfirmRow(pass);
            if ((&pass->list)->chara[DcPass_GetSlot(&pass->list)] == -1) {
                pass->state = 6;
                DcPass_StoreRec(&pass->status, &pass->list);
                DcPass_Say(pass, 0x15);
                Snd_PlaySe(1, 1);
            } else {
                pass->state = 5;
                Dialog_SetMsg(0);
                Dialog_Start(0);
                Dialog_SetCursor(1);
                Dialog_SetChoices(1);
            }
        }
        break;
    case 4:
        if (Dialog_IsClosed()) {
            pass->state = pass->nextState;
            if (pass->state == 0) {
                Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_out", 1);
                Flash_GotoLabel(&pass->view.flash[1], "fl_input_in", 1);
                MsgWin_Close();
            }
        }
        ret = Dialog_Input(0);
        if (ret == 1) {
            pass->nextState = 0;
            Dialog_Start(1);
            Dialog_SetChoices(0);
        } else if (ret == -2) {
            pass->nextState = 3;
            Dialog_Start(1);
            Dialog_SetChoices(0);
        }
        break;
    case 5:
        if (Dialog_IsClosed()) {
            pass->state = pass->nextState;
            if (pass->state == 6) {
                DcPass_Say(pass, 0x15);
            }
        }
        ret = Dialog_Input(0);
        if (ret == 1) {
            pass->nextState = 6;
            Dialog_Start(1);
            Dialog_SetChoices(0);
            DcPass_StoreRec(&pass->status, &pass->list);
        } else if (ret == -2) {
            pass->nextState = 3;
            Dialog_Start(1);
            Dialog_SetChoices(0);
        }
        break;
    case 6:
        if ((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) {
            if (!(pass->flags & 1)) {
                MsgWin_Close();
                Flash_GotoLabel(&pass->view.flash[1], "fl_chara_list_out", 1);
                if (gPad[0].gamePressed & 0x00000200) {
                    Snd_PlaySe(1, 1);
                }
            }
            pass->result = 0;
            pass->flags |= 1;
        }
        break;
    }
}


s32 DcPass_CheckLeave(DcPass *pass) {
    if (pass->flags & 1) {
        if (!(pass->flags & 2)) {
            pass->flags |= 2;
            ColorFade_StartOut(0, 0, 0, 20);
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
        } else {
            return 1;
        }
    }
    return 0;
}


s32 DcPass_Run(s32 section) {
    DcPass pass;

    memset(&pass, 0, sizeof(pass));
    DcPass_Start(&pass);
    DcPass_Init(&pass, section);
    ColorFade_StartIn(0, 0, 0, 20);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        DcPass_Update(&pass);
        DcPass_Draw(&pass);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (DcPass_CheckLeave(&pass)) {
            break;
        }
        DcPass_Input(&pass);
        DcPass_UpdateFace(&pass);
    }
    DcPass_Term(&pass);
    Dma_ResetBuffers();
    return pass.result;
}


void DcPass_ClipBegin(void) {
    Sprite_SetScissor(0xAF, 0x1FF, 0x6A, 0x132);
}


void DcPass_ClipEnd(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}
