# 1 "/src/src/menu/menu_y_b.c"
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
# 1 "/src/src/menu/menu_y_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_y_b.c" 2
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
# 3 "/src/src/menu/menu_y_b.c" 2
# 26 "/src/src/menu/menu_y_b.c"
static inline void DcView_SetChildUv(DcView *v, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(v->flash, parent, name, &ref);
    Flash_ClipSetUv(v->flash, &ref, uv);
}


static inline void DcView_ShowChild(DcView *v, char *parent, char *name, s32 on) {
    MFlashRef ref;

    Flash_FindLabel(v->flash, parent, name, &ref);
    Flash_ClipSetFlags(v->flash, &ref, 2, on);
}


static inline void DcUv_SetRow(MFlashUv *uv, s32 row, s32 w, s32 h) {
    uv->x0 = 0;
    uv->y0 = row * h;
    uv->x1 = w;
    uv->y1 = row * h + h;
}


void DcView_InitBlink(DcView *v) {
    v->blink = Rand_Range(0x20);
}


void DcChars_Load(DcChars *c) {
    s32 i;

    c->extra = -1;
    for (i = 0; i < 14; i++) {

        s32 off = i * sizeof(ZSaveRec) + 0x2D40;

        c->rec[i] = *(ZSaveRec * __ptr32 __uptr )((u8 * __ptr32 __uptr )gSaveData + off);
    }
}


void DcStatus_Calc(DcStatus *s, ZItemEntry *table) {
    ItemSet_GetBonus(s->rec.item, table, s->bonus);
}


void DcList_Reset(DcList *d) {
    DcView_InitBlink(&d->view);
    DcChars_Load(&d->chars);
    d->unkE7C = 0x1E;
}


void DcList_UpdateGuide(DcList *d) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = d->view.flash;

    Flash_FindLabel(flash, 0, "mc_guide_blma_eye", &ref);
    FlashAnim_Blink(flash, &ref, &d->view.blink, 0);
    Flash_FindLabel(flash, 0, "mc_guide_blma_mouth", &ref);
    if (Voice_GetStat(0) != 5) {
        FlashAnim_Talk(flash, &ref, &d->view.talk, 0);
    } else {
        FlashAnim_ShowNext2(flash, &ref, 0);
    }
}


void DcList_ScrollCloud(DcList *d) {
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = d->view.flash;

    uv.y0 = 0;
    uv.y1 = 0x40;
    uv.x0 = 0;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_compane_3", &ref);
    FlashAnim_Scroll(flash, &ref, &uv, &d->cloudX, 0, (-0x9c09c0p-26f), 0x0p0f);
}


void DcList_SetListScissor(void) {
    Sprite_SetScissor(0xAF, 0x1FF, 0x6A, 0x139);
}


void DcList_ResetScissor(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void DcView_SetRowCallbacks(DcView *v) {
    MFlashRef ref;
    char name[0x100];
    s32 i;

    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        Flash_FindLabel(v->flash, 0, name, &ref);
        Flash_ClipSetCallbackA(v->flash, &ref, DcList_SetListScissor, 0);
        Flash_ClipSetCallbackB(v->flash, &ref, DcList_ResetScissor, 0);
    }
}


void DcView_HideArrow(DcView *v, s32 up) {
    MFlashRef ref;
    char parent[0x100];
    char name[0x100];

    if (up) {
        strcpy(parent, "mc_yajirusi_up");
        strcpy(name, "mc_yajirusi_icon_up");
    } else {
        strcpy(parent, "mc_yajirusi_down");
        strcpy(name, "mc_yajirusi_icon_down");
    }
    Flash_FindLabel(v->flash, parent, name, &ref);
    Flash_ClipSetFlags(v->flash, &ref, 2, 0);
}


void DcView_SetArrows(DcView *v, DcChars *c) {
    MFlashUv uv;
    s32 top;

    uv.x0 = 0;
    uv.x1 = 0x20;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    DcView_SetChildUv(v, "mc_yajirusi_up", "mc_yajirusi_icon_up", &uv);
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    DcView_SetChildUv(v, "mc_yajirusi_down", "mc_yajirusi_icon_down", &uv);
    top = c->top;
    if (top == 0) {
        DcView_HideArrow(v, 1);
    } else if (top == 11) {
        DcView_HideArrow(v, 0);
    }
}


void DcView_SetScrollBar(DcView *v, DcChars *c) {
    MFlashRef ref;
    s32 n = 14;
    s32 y = c->top * 0xB5 / n;

    Flash_FindLabel(v->flash, 0, "mc_scroll_bar_point", &ref);
    Flash_ClipSetScale(v->flash, &ref, 0x800000p-23f, 0x9b3ee6p-23f);
    Flash_ClipSetOffset(v->flash, &ref, 0, y);
}


void DcView_LightRow(DcView *v, DcChars *c, s32 on) {
    MFlashRef ref;
    char name[0x100];

    sprintf(name, "mc_menu_plate2_%d", c->row + 1);
    Flash_FindLabel(v->flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(v->flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(v->flash, &ref, "fl_off_start");
    }
}


s32 DcChars_ClampTop(DcChars *c) {
    if (c->top < 0) {
        c->top = 0;
        return 0;
    }
    if (c->top > 11) {
        c->top = 11;
        return 0;
    }
    return 1;
}


s32 DcChars_ClampRow(DcChars *c) {
    if (c->row < 0) {
        c->row = 0;
        return 1;
    }
    if (c->row > 3 - 1) {
        c->row = 3 - 1;
        return 1;
    }
    return 0;
}


void DcView_SetRows(DcView *v, DcChars *c) {
    MFlashRef ref;
    char name[0x100];
    s32 i;
    s32 chara;

    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        if (i != 3) {
            chara = c->rec[i + c->top].chara;
        } else {
            chara = c->rec[c->extra].chara;
        }
        if (i == c->row) {
            if (chara == -1) {
                Flash_FindLabel(v->flash, 0, name, &ref);
                Flash_ClipSetAlpha(v->flash, &ref, 0x800000p-23f);
                continue;
            }
        } else if (chara == -1) {
            Flash_FindLabel(v->flash, 0, name, &ref);
            Flash_ClipSetAlpha(v->flash, &ref, 0x800000p-24f);
            continue;
        }
        Flash_FindLabel(v->flash, name, "mc_menu_text1_on", &ref);
        TextBox_AttachLine(v->flash, &ref, 0, 0, chara, &v->nameBox[i]);
        Flash_FindLabel(v->flash, name, "mc_menu_text2_on", &ref);
        TextBox_AttachLine(v->flash, &ref, 0, 0, chara, &v->formBox[i]);
        Flash_FindLabel(v->flash, 0, name, &ref);
        Flash_ClipSetAlpha(v->flash, &ref, 0x800000p-23f);
    }
}


s32 DcChars_GetCursor(DcChars *c) {
    return c->top + c->row;
}


ZSaveRec DcChars_GetRec(DcChars *c) {
    return c->rec[DcChars_GetCursor(c)];
}


void DcList_PickRec(DcList *d) {
    DcStatus * __ptr32 __uptr s = &d->status;
    ZChrEntry * __ptr32 __uptr tbl;

    d->status.rec = DcChars_GetRec(&d->chars);
    DcStatus_Calc(s, d->itemTbl);
    tbl = (ZChrEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    s->attr = (tbl[s->rec.chara].flags ^ 1) & 1;
}


void DcList_RowOk(DcList *d) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash;

    sprintf(name, "mc_menu_plate2_%d", d->chars.row + 1);
    flash = d->view.flash;
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_ok");
}


void DcList_DrawList(DcList *d) {
    DcView * __ptr32 __uptr v = &d->view;
    DcChars * __ptr32 __uptr c = &d->chars;

    DcView_SetRowCallbacks(v);
    DcView_SetArrows(v, c);
    DcView_SetScrollBar(v, c);
    DcView_SetRows(v, c);
}


void DcList_InputList(DcList *d) {
    ZSaveRec rec;

    if (gPad[0].gameRepeat & 8) {
        DcChars * __ptr32 __uptr c = &d->chars;

        if (DcChars_GetCursor(c) != 0) {
            DcView * __ptr32 __uptr v = &d->view;

            DcView_LightRow(v, c, 0);
            d->chars.row--;
            if (DcChars_ClampRow(c)) {
                c->top--;
                if (DcChars_ClampTop(c)) {
                    Flash_GotoLabel(v->flash, "fl_chara_list_down", 1);
                    d->chars.extra = c->top + 3;
                }
            }
            DcView_LightRow(v, c, 1);
            Snd_PlaySe(1, 0);
            return;
        }
    }
    if (gPad[0].gameRepeat & 4) {
        DcChars * __ptr32 __uptr c = &d->chars;

        if (DcChars_GetCursor(c) != 14 - 1) {
            DcView * __ptr32 __uptr v = &d->view;

            DcView_LightRow(v, c, 0);
            d->chars.row++;
            if (DcChars_ClampRow(c)) {
                c->top++;
                if (DcChars_ClampTop(c)) {
                    Flash_GotoLabel(v->flash, "fl_chara_list_up", 1);
                    d->chars.extra = c->top - 1;
                }
            }
            DcView_LightRow(v, c, 1);
            Snd_PlaySe(1, 0);
            return;
        }
    }
    if (gPad[0].gamePressed & 0x200) {
        rec = DcChars_GetRec(&d->chars);
        if (rec.chara >= 0) {
            DcView * __ptr32 __uptr v;

            DcList_RowOk(d);
            v = &d->view;
            Flash_GotoLabel(v->flash, "fl_chara_details_in", 1);
            MsgWin_Close();
            d->state = 1;
            DcView_LightMenu(v, d->menuCursor, 0);
            d->menuCursor = 0;
            DcView_LightMenu(v, 0, 1);
            DcList_PickRec(d);
            d->flags |= 1;
            Snd_PlaySe(1, 1);
        } else {
            Snd_PlaySe(1, 7);
        }
        DcList_RowOk(d);
        return;
    }
    if (gPad[0].gamePressed & 0x400) {
        d->result = 0;
        d->flags |= 0x10;
        Flash_GotoLabel(d->view.flash, "fl_chara_list_cancel", 1);
        MsgWin_Close();
        Snd_PlaySe(1, 2);
        return;
    }
    if (gPad[0].gamePressed & 1) {
        s32 top = d->chars.top;

        if (top + 2 >= 3) {
            DcChars * __ptr32 __uptr c;

            d->chars.top = top - 3;
            c = &d->chars;
            DcChars_ClampTop(c);
            Flash_GotoLabel(d->view.flash, "fl_chara_list_down", 1);
            d->chars.extra = c->top + 3;
            Snd_PlaySe(1, 0);
            return;
        }
    }
    if (gPad[0].gamePressed & 2) {
        s32 top = d->chars.top;

        if (top != 11) {
            DcChars * __ptr32 __uptr c;

            d->chars.top = top + 3;
            c = &d->chars;
            DcChars_ClampTop(c);
            Flash_GotoLabel(d->view.flash, "fl_chara_list_up", 1);
            d->chars.extra = c->top - 1;
            Snd_PlaySe(1, 0);
        }
    }
}


void DcView_SetMenuText(DcView *v) {
    MFlashUv uv;
    char name[0x100];
    s32 i;

    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = i * 0x20 + 0x20;
        sprintf(name, "menu_plate_%d", i + 1);
        DcView_SetChildUv(v, name, "mc_menu_text_on", &uv);
        DcView_SetChildUv(v, name, "mc_menu_text_off", &uv);
    }
}


void DcView_SetStatus(DcView *v, DcStatus *s) {
    MFlashUv uv;
    char slots[0x100];
    char base[0x100];
    char name[0x100];
    s32 i;
    s32 k;
    s32 val;

    sprintf(slots, "mc_status_ability_base%d_%d", 2, 1);
    for (i = s->bonus[0]; i < 7; i++) {
        sprintf(name, "mc_status_ability_plus_%d", i + 4);
        DcView_ShowChild(v, slots, name, 0);
    }
    DcUv_SetRow(&uv, i, 0x80, 0x14);
    sprintf(name, "mc_text_ability_%d", 1);
    DcView_SetChildUv(v, slots, name, &uv);
    for (i = 0; i < 4; i++) {
        val = s->bonus[1 + i];
        sprintf(base, "mc_status_ability_base%d_%d", 1, i + 1);
        for (k = 0; k < 4; k++) {
            sprintf(name, "mc_status_ability_minus_%d", k + 1);
            DcView_ShowChild(v, base, name, 0);
            sprintf(name, "mc_status_ability_plus_%d", k + 1);
            DcView_ShowChild(v, base, name, 0);
            if (val < 0 && val < -k && -k <= 0) {
                sprintf(name, "mc_status_ability_minus_%d", k + 1);
                DcView_ShowChild(v, base, name, 1);
            } else if (val > 0 && k >= 0 && k < val) {
                sprintf(name, "mc_status_ability_plus_%d", k + 1);
                DcView_ShowChild(v, base, name, 1);
            }
        }
        DcUv_SetRow(&uv, i + 1, 0x80, 0x14);
        sprintf(name, "mc_text_ability_%d", 1);
        DcView_SetChildUv(v, base, name, &uv);
    }
    {
        MFlashRef ref;

        Flash_FindLabel(v->flash, 0, "mc_status_attribute", &ref);
        Flash_ClipSetTex(v->flash, &ref, s->attr);
    }
}


void DcView_LightMenu(DcView *v, s32 item, s32 on) {
    MFlashRef ref;
    char name[0x100];

    sprintf(name, "menu_plate_%d", item + 1);
    Flash_FindLabel(v->flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(v->flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(v->flash, &ref, "fl_off_start");
    }
}


void DcList_WrapMenu(s32 *cursor) {
    s32 max = 2;

    if (*cursor < 0) {
        *cursor = max;
    } else if (*cursor > max) {
        *cursor = 0;
    }
}


void DcView_HideNamePlates(DcView *v) {
    MFlashRef ref;

    Flash_FindLabel(v->flash, "mc_name_plate_l", "ch_name_plate", &ref);
    Flash_ClipSetFlags(v->flash, &ref, 2, 0);
    Flash_FindLabel(v->flash, "mc_form_plate_l", "ch_form_plate", &ref);
    Flash_ClipSetFlags(v->flash, &ref, 2, 0);
}


void DcView_SetNameText(DcView *v, s32 line) {
    MFlashRef ref;

    Flash_FindLabel(v->flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(v->flash, &ref, 0, 0, line, &v->nameBoxB);
    Flash_FindLabel(v->flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(v->flash, &ref, 0, 0, line, &v->formBoxB);
}






static inline void DcView_SetPictureAlpha(DcView *v, f32 alpha) {
    MFlashRef ref;

    Flash_FindLabel(v->flash, 0, "mc_single_chara_r", &ref);
    Flash_ClipSetAlpha(v->flash, &ref, alpha);
}


void DcView_MenuOk(DcView *v, s32 item) {
    MFlashRef ref;
    char name[0x100];

    sprintf(name, "menu_plate_%d", item + 1);
    Flash_FindLabel(v->flash, 0, name, &ref);
    Flash_ClipGotoLabel(v->flash, &ref, "fl_ok");
}


s32 DcRec_IsSlotEmpty(u16 *items, s32 slot) {
    s32 empty = 0;

    items += slot;
    if ((u16)(*items - 1) >= 350) {
        empty = slot != 7;
    }
    return empty;
}


void DcView_LightItem(DcView *v, s32 row, s32 on) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash;

    sprintf(name, "mc_list_plate_%d", row + 1);
    flash = &v->flash[1];
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void DcList_InputMenu(DcList *d) {
    ZSaveRec rec;

    if (gPad[0].gamePressed & 0x200) {
        DcView * __ptr32 __uptr v = &d->view;

        DcView_MenuOk(v, d->menuCursor);
        switch (d->menuCursor) {
            case 0:
                d->state = 2;
                Flash_GotoLabel(&d->view.flash[1], "fl_evo_in", 1);
                DcView_LightItem(v, d->itemCursor, 0);
                d->itemCursor = 0;
                while (DcRec_IsSlotEmpty(d->status.rec.item, d->itemCursor)) {
                    d->itemCursor++;
                }
                DcView_LightItem(v, d->itemCursor, 1);
                Snd_PlaySe(1, 1);
                break;
            case 1:
                rec = DcChars_GetRec(&d->chars);
                PassWin_OpenEx(&rec, rec.chara, rec.level);
                d->state = 4;
                Snd_PlaySe(1, 1);
                break;
            case 2:
                d->state = 5;
                Dialog_SetMsg(2);
                Dialog_Start(0);
                Dialog_SetCursor(1);
                Dialog_SetChoices(1);
                Snd_PlaySe(1, 1);
                break;
        }
    } else if (gPad[0].gamePressed & 0x400) {
        Flash_GotoLabel(d->view.flash, "fl_chara_details_out", 1);
        MsgWin_Open();
        d->state = 0;
        Snd_PlaySe(1, 2);
    } else if (gPad[0].gameRepeat & 8) {
        DcView * __ptr32 __uptr v = &d->view;
        s32 * __ptr32 __uptr cursor;

        DcView_LightMenu(v, d->menuCursor, 0);
        d->menuCursor--;
        cursor = &d->menuCursor;
        DcList_WrapMenu(cursor);
        DcView_LightMenu(v, *cursor, 1);
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gameRepeat & 4) {
        DcView * __ptr32 __uptr v = &d->view;
        s32 * __ptr32 __uptr cursor;

        DcView_LightMenu(v, d->menuCursor, 0);
        d->menuCursor++;
        cursor = &d->menuCursor;
        DcList_WrapMenu(cursor);
        DcView_LightMenu(v, *cursor, 1);
        Snd_PlaySe(1, 0);
    }
}




static inline void DcList_Say(DcList *list, s32 line) {
    Voice_PlayWithSubtitle(list->subtitles, 0x8398, line);
    list->voiceLine = line;
}


static inline void DcList_SetUv(MFlash *flash, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


static inline void DcList_SetCell(MFlashUv *uv, s32 col, s32 row, s32 w, s32 h) {
    uv->x0 = col * w;
    uv->y0 = row * h;
    uv->x1 = uv->x0 + w;
    uv->y1 = uv->y0 + h;
}


void DcList_WrapItemCursor(s32 *cursor) {
    s32 max = 8 - 1;

    if (*cursor < 0) {
        *cursor = max;
    } else if (*cursor > max) {
        *cursor = 0;
    }
}


s32 DcList_IsRowSkipped(u16 *items, s32 row) {
    s32 ret = 0;

    items += row;
    if ((u16)(*items - 1) >= 350) {
        ret = row != 8 - 1;
    }
    return ret;
}


void DcList_DrawNames(DcView *view, s32 chara) {
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &view->flash[1];

    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &view->nameBoxL);
    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x100;
    uv.y1 = 0x20;
    DcList_SetUv(flash, 0, "mc_name_plate_l", &uv);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &view->formBoxL);
}


void DcList_LightItemRow(DcView *view, s32 row, s32 on) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash;

    sprintf(name, "mc_list_plate_%d", row + 1);
    flash = &view->flash[1];
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void DcList_DrawItems(DcList *list, s32 cursor) {
    MFlash * __ptr32 __uptr flash = &list->view.flash[1];
    MFlashRef ref;
    MFlashUv uv;
    char name[0x100];
    s32 i;

    for (i = 0; i < 8; i++) {
        u16 item = list->status.rec.item[i];
        s32 slots = list->itemTbl[item - 1].slots;

        sprintf(name, "mc_list_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
        if (item != 0) {
            TextBox_AttachLine(flash, &ref, 0, 0, item - 1, &list->view.itemBox[i]);
        }
        Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
        if (i == cursor) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        uv.x0 = 0x40;
        uv.y0 = 0;
        uv.x1 = 0x80;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (item != 0) {
            if (slots != 0) {
                ({ __auto_type __r2l1 = (ItemTbl_GetClass(item - 1, list->itemTbl)); __auto_type __r2l2 = (list->itemTbl[item - 1].slots - 1); __auto_type __r2l3 = (&uv); DcList_SetCell(__r2l3, __r2l2, __r2l1, 0x20, 0x2A); });
                DcList_SetUv(flash, name, "mc_icon_item_cost", &uv);
                Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            uv.x0 = list->itemTbl[item - 1].type << 6;
            uv.y0 = 0;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = 0x40;
            DcList_SetUv(flash, name, "mc_icon_item_potara", &uv);
            Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            Flash_ClipSetTex(flash, &ref, 1);
            Flash_FindLabel(flash, name, "mc_list_plate_on", &ref);
            Flash_ClipSetTex(flash, &ref, 0);
        } else {
            Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            Flash_ClipSetTex(flash, &ref, 5);
            Flash_FindLabel(flash, name, "mc_list_plate_on", &ref);
            Flash_ClipSetTex(flash, &ref, 3);
        }
        if (i == 8 - 1) {
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            Flash_ClipSetTex(flash, &ref, 4);
            Flash_FindLabel(flash, name, "mc_list_plate_on", &ref);
            Flash_ClipSetTex(flash, &ref, 3);
        }
    }
}


void DcList_DrawLimitNums(DcList *list) {
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &list->view.flash[1];

    DcList_SetCell(&uv, 2, 2, 0x40, 0x40);
    DcList_SetUv(flash, 0, "mc_ability_limit_big_num", &uv);
    DcList_SetCell(&uv, 2, 2, 0x20, 0x20);
    DcList_SetUv(flash, 0, "mc_ability_limit_s_num", &uv);
}


u16 DcList_GetCursorItem(DcList *list) {
    return list->status.rec.item[list->itemCursor];
}


void DcList_FlashItemRow(DcList *list) {
    MFlashRef ref;
    char name[0x100];
    MFlash * __ptr32 __uptr flash;

    sprintf(name, "mc_list_plate_%d", list->itemCursor + 1);
    flash = &list->view.flash[1];
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_ok");
}


void DcList_DrawItemPage(DcList *list) {
    DcList_DrawNames(&list->view, list->status.rec.chara);
    DcList_DrawItems(list, list->itemCursor);
    DcList_DrawLimitNums(list);
}


void DcList_InputItems(DcList *list) {
    if (gPad[0].gamePressed & 0x200) {
        DcList_FlashItemRow(list);
        if (DcList_GetCursorItem(list) != 0) {
            ItemHelp_Open();
            list->state = 3;
            Snd_PlaySe(1, 1);
        } else {
            Snd_PlaySe(1, 7);
        }
    } else if (gPad[0].gamePressed & 0x400) {
        list->state = 1;
        Flash_GotoLabel(&list->view.flash[1], "fl_evo_cansel", 1);
        DcList_LightItemRow(&list->view, list->itemCursor, 0);
        list->itemCursor = 0;
        DcList_LightItemRow(&list->view, list->itemCursor, 1);
        Snd_PlaySe(1, 2);
    } else if (gPad[0].gameRepeat & 8) {
        DcList_LightItemRow(&list->view, list->itemCursor, 0);
        do {
            list->itemCursor--;
            DcList_WrapItemCursor(&list->itemCursor);
        } while (DcList_IsRowSkipped(list->status.rec.item, list->itemCursor));
        DcList_LightItemRow(&list->view, list->itemCursor, 1);
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gameRepeat & 4) {
        DcList_LightItemRow(&list->view, list->itemCursor, 0);
        do {
            list->itemCursor++;
            DcList_WrapItemCursor(&list->itemCursor);
        } while (DcList_IsRowSkipped(list->status.rec.item, list->itemCursor));
        DcList_LightItemRow(&list->view, list->itemCursor, 1);
        Snd_PlaySe(1, 0);
    }
}


void DcList_DrawItemHelp(DcList *list) {
    s32 item = DcList_GetCursorItem(list) - 1;

    if (item < 0) {
        item = 0;
    }
    ItemHelp_Draw(item);
}


void DcList_InputItemHelp(DcList *list) {
    if (DcList_GetCursorItem(list) != 0) {
        if (gPad[0].gamePressed & 0x200) {
            list->state = 2;
            ItemHelp_Close();
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            list->state = 2;
            ItemHelp_Close();
            Snd_PlaySe(1, 2);
        }
    }
}


void DcList_DrawPassword(DcList *list) {
    PassWin_Draw();
}


void DcList_InputPassword(DcList *list) {
    if ((gPad[0].gamePressed & 0x200) || (gPad[0].gamePressed & 0x400)) {
        PassWin_Close();
        list->state = 1;
        Snd_PlaySe(1, 2);
    }
}


void DcList_DeleteRec(DcList *list) {
    s32 idx = DcChars_GetCursor(&list->chars);

    ((ZSave * __ptr32 __uptr )gSaveData)->rec[idx].chara = list->chars.rec[DcChars_GetCursor(&list->chars)].chara = -1;
    ((ZProgress * __ptr32 __uptr )gProgress)->flags |= 1;
}


void DcList_DrawDialog(DcList *list) {
    Dialog_Draw(0);
}


void DcList_InputDialog(DcList *list) {
    s32 result;

    if (Dialog_IsClosed()) {
        list->state = list->nextState;
        if (list->state == 6) {
            Flash_GotoLabel(&list->view.flash[0], "fl_chara_details_out", 1);
            DcList_Say(list, 0x1B);
            MsgWin_Open();
        }
    }
    result = Dialog_Input(0);
    if (result == 1) {
        DcList_DeleteRec(list);
        list->nextState = 6;
        Dialog_Start(1);
        Dialog_SetChoices(0);
    } else if (result == -2) {
        list->nextState = 1;
        Dialog_Start(1);
        Dialog_SetChoices(0);
    }
}


void DcList_InputDeleted(DcList *list) {
    if ((gPad[0].gamePressed & 0x200) || Voice_GetStat(0) == 5) {
        list->state = 0;
        if (gPad[0].gamePressed & 0x200) {
            Snd_PlaySe(1, 1);
        }
        DcList_Say(list, 0x1A);
    }
}


static inline void DcList_RequestFace(DcList *list, DcStatus *status) {
    File_CancelRequests();
    File_Request(status->rec.chara + 0x2F9, list->faceFile, 0x16800);
}


void DcList_UpdateFace(DcList *list) {
    MTexRes * __ptr32 __uptr res;
    s32 flags;

    if (list->flags & 1) {
        list->status.rec = DcChars_GetRec(&list->chars);
        DcList_RequestFace(list, &list->status);
        flags = list->flags;
        list->faceAlpha = 0x0p0f;
        list->flags = (flags ^ 1) | 2;
        if (list->flags & 0x40) {
            list->flags ^= 0x40;
        }
    } else if (list->flags & 2) {
        if (File_UpdateRequests()) {
            res = 0;
            Sprite_Unpack(list->faceFile, list->faceRes, 0);
            res = list->faceRes;
            Res_RelocateOffsets(&res, res, res);
            list->view.tex0[7] = res->tex;
            list->flags = (list->flags ^ 2) | 0x40;
        }
    }
    if (list->flags & 0x40) {
        if (list->faceAlpha < 0x800000p-23f) {
            list->faceAlpha += 0xccccccp-28f;
        }
    }
}


void DcList_Update(DcList *list) {
    s32 i;

    for (i = 0; i < 2; i++) {
        Flash_Advance(&list->view.flash[i]);
    }
}






static inline u8 *DcList_Section(DcList *list, s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(list->res) + ((((u32 * __ptr32 __uptr )(list->res))[n] >> 2) << 2));
}
# 996 "/src/src/menu/menu_y_b.c"
void DcList_Init(DcList *list) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 j;

    list->pack = ((u8 * __ptr32 __uptr )(gMenuArc8) + ((((u32 * __ptr32 __uptr )(gMenuArc8))[list->section] >> 2) << 2));
    list->res = Sprite_Unpack(list->pack, 0, 0);
    list->faceFile = Heap_Alloc(0x16800, 0x40, 0, 2);
    list->faceRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 1, "host:data/ps2/test/main/DC/LIST/" "chara_list_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.bg = res;
    ({ __auto_type __r2l4 = (list->faceFile); __auto_type __r2l5 = (DcChars_GetCursor(&list->chars) + 0x2F9); File_LoadSync(__r2l5, __r2l4, 0x16800); });
    Sprite_Unpack(list->faceFile, list->faceRes, 0);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 19, "host:data/ps2/test/main/DC/LIST/" "dc_compane_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex0[0] = ((res)->tex + (0) * 0x40);
    list->view.tex0[1] = ((res)->tex + (1) * 0x40);
    list->view.tex0[2] = ((res)->tex + (2) * 0x40);
    list->view.tex0[3] = ((res)->tex + (3) * 0x40);
    list->view.tex0[4] = ((res)->tex + (4) * 0x40);
    list->view.tex0[5] = ((res)->tex + (5) * 0x40);
    list->view.tex0[6] = ((res)->tex + (6) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 20, "host:data/ps2/test/main/DC/LIST/" "pwd_imput_ball_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex0[13] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 3, "host:data/ps2/test/main/DC/LIST/" "chara_list_top_tex_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex0[8] = ((res)->tex + (0) * 0x40);
    list->view.tex0[9] = ((res)->tex + (1) * 0x40);
    list->view.tex0[10] = ((res)->tex + (2) * 0x40);
    list->view.tex0[11] = ((res)->tex + (3) * 0x40);
    list->view.tex0[15] = ((res)->tex + (4) * 0x40);
    list->view.tex0[17] = ((res)->tex + (5) * 0x40);
    list->view.tex0[18] = ((res)->tex + (6) * 0x40);
    list->view.tex0[20] = ((res)->tex + (7) * 0x40);
    list->view.tex0[21] = ((res)->tex + (8) * 0x40);
    list->view.tex0[24] = ((res)->tex + (9) * 0x40);
    list->view.tex0[25] = ((res)->tex + (10) * 0x40);
    list->view.tex0[27] = ((res)->tex + (11) * 0x40);
    list->view.tex0[28] = ((res)->tex + (12) * 0x40);
    list->view.tex0[29] = ((res)->tex + (13) * 0x40);
    list->view.tex0[32] = ((res)->tex + (14) * 0x40);
    list->view.tex0[33] = ((res)->tex + (15) * 0x40);
    list->view.tex0[34] = ((res)->tex + (16) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 4, "host:data/ps2/test/main/DC/LIST/" "chara_list_top_text_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex0[12] = ((res)->tex + (0) * 0x40);
    list->view.tex0[14] = ((res)->tex + (1) * 0x40);
    list->view.tex0[16] = ((res)->tex + (2) * 0x40);
    list->view.tex0[19] = ((res)->tex + (3) * 0x40);
    list->view.tex0[26] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 2, "host:data/ps2/test/main/DC/LIST/" "dc_select_guide_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex0[35] = ((res)->tex + (0) * 0x40);
    list->view.tex0[36] = ((res)->tex + (1) * 0x40);
    list->view.tex0[37] = ((res)->tex + (3) * 0x40);
    list->view.tex0[7] = 0;
    list->view.tex0[22] = 0;
    list->view.tex0[23] = 0;
    list->view.tex0[30] = 0;
    list->view.tex0[31] = 0;
    ({ __auto_type __r2l6 = (list->view.tex0); __auto_type __r2l7 = (DcList_Section(list, 5, "host:data/ps2/test/main/DC/LIST/" "chara_list_top_PS2_.fod")); __auto_type __r2l8 = (&list->view.flash[0]); Flash_Create(__r2l8, __r2l7, __r2l6); });
    Flash_Play(&list->view.flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 7, "host:data/ps2/test/main/DC/LIST/" "chara_list_z_item_tex_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex1[0] = ((res)->tex + (0) * 0x40);
    list->view.tex1[1] = ((res)->tex + (1) * 0x40);
    list->view.tex1[2] = ((res)->tex + (2) * 0x40);
    list->view.tex1[4] = ((res)->tex + (3) * 0x40);
    list->view.tex1[5] = ((res)->tex + (4) * 0x40);
    list->view.tex1[6] = ((res)->tex + (5) * 0x40);
    list->view.tex1[10] = ((res)->tex + (6) * 0x40);
    list->view.tex1[11] = ((res)->tex + (7) * 0x40);
    list->view.tex1[12] = ((res)->tex + (8) * 0x40);
    list->view.tex1[13] = ((res)->tex + (9) * 0x40);
    list->view.tex1[14] = ((res)->tex + (10) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 8, "host:data/ps2/test/main/DC/LIST/" "chara_list_z_item_text_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex1[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )DcList_Section(list, 6, "host:data/ps2/test/main/DC/LIST/" "chara_list_z_item_tex_plate_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    list->view.tex1[7] = ((res)->tex + (0) * 0x40);
    list->view.tex1[8] = ((res)->tex + (0) * 0x40);
    list->view.tex1[9] = 0;
    list->view.tex1[15] = 0;
    list->view.tex1[16] = 0;
    ({ __auto_type __r2l9 = (list->view.tex1); __auto_type __r2l10 = (DcList_Section(list, 9, "host:data/ps2/test/main/DC/LIST/" "chara_list_z_item_PS2_.fod")); __auto_type __r2l11 = (&list->view.flash[1]); Flash_Create(__r2l11, __r2l10, __r2l9); });
    Flash_Play(&list->view.flash[1], 1);
    list->nameText = DcList_Section(list, 17, "host:data/ps2/test/main/DC/LIST/" "chara_name_JP_PS2_.pak");
    list->formText = DcList_Section(list, 18, "host:data/ps2/test/main/DC/LIST/" "chara_form_JP_PS2_.pak");
    for (i = 0; i < 4; i++) {
        TextBox_Init(&list->view.nameBox[i], list->nameText, 2);
        TextBox_SetRect(&list->view.nameBox[i], 0xAF, 0x1FF, 0x6A, 0x139);
        TextBox_SetUnk80(&list->view.nameBox[i], 1);
        TextBox_Init(&list->view.formBox[i], list->formText, 4);
        TextBox_SetRect(&list->view.formBox[i], 0xAF, 0x1FF, 0x6A, 0x139);
        TextBox_SetUnk80(&list->view.formBox[i], 1);
    }
    TextBox_Init(&list->view.nameBoxB, list->nameText, 1);
    TextBox_SetUnk80(&list->view.nameBoxB, 1);
    TextBox_Init(&list->view.formBoxB, list->formText, 3);
    TextBox_SetUnk80(&list->view.formBoxB, 1);
    TextBox_Init(&list->view.nameBoxL, list->nameText, 1);
    TextBox_SetUnk80(&list->view.nameBoxL, 1);
    TextBox_Init(&list->view.formBoxL, list->formText, 3);
    TextBox_SetUnk80(&list->view.formBoxL, 1);
    list->itemText = DcList_Section(list, 21, "host:data/ps2/test/main/DC/LIST/" "font_zitem_name_JP_PS2_.pak");
    for (j = 0; j < 8; j++) {
        TextBox_Init(&list->view.itemBox[j], list->itemText, 2);
        TextBox_SetUnk80(&list->view.itemBox[j], 1);
    }
    list->msgText = DcList_Section(list, 13, "host:data/ps2/test/main/DC/LIST/" "dc_msg_JP_PS2_.pak");
    ({ __auto_type __r2l12 = ((s32)list->unkC44); __auto_type __r2l13 = (list->msgText); __auto_type __r2l14 = (DcList_Section(list, 11, "host:data/ps2/test/main/DC/LIST/" "if_msg_window_PS2_.pak")); MsgWin_Init(__r2l14, __r2l13, 0, __r2l12); });
    MsgWin_Open();
    list->voiceLine = -1;
    list->dialogMsg = DcList_Section(list, 22, "host:data/ps2/test/main/DC/LIST/" "font_datacenter_JP_PS2_.pak");
    ({ __auto_type __r2l15 = (list->dialogMsg); __auto_type __r2l16 = (DcList_Section(list, 12, "host:data/ps2/test/main/DC/LIST/" "if_system_window_JP_PS2_.pak")); Dialog_Init(__r2l16, __r2l15, 0); });
    PassWin_Init(DcList_Section(list, 10, "host:data/ps2/test/main/DC/LIST/" "dc_password_window_JP_PS2_.pak"));
    ItemHelp_Init(DcList_Section(list, 16, "host:data/ps2/test/main/DC/LIST/" "ez_item_details_JP_PS2_.pak"));
    list->itemTbl = (ZItemEntry * __ptr32 __uptr )DcList_Section(list, 15, "host:data/ps2/test/main/DC/LIST/" "zitem_parameter_PS2_.dat");
    list->subtitles = DcList_Section(list, 14, "host:data/ps2/test/main/DC/LIST/" "dcenter_lips_PS2_.pak");
}
# 1118 "/src/src/menu/menu_y_b.c"
void DcList_Draw(DcList *list) {
    MFlashRef ref;
    DcView * __ptr32 __uptr view;

    if (!(list->flags & 4)) {
        Flash_GotoLabel(&list->view.flash[0], "fl_chara_list_in", 1);
        list->flags |= 4;
    }
    view = &list->view;
    if (!(list->flags & 8)) {
        if (list->view.flash[0].flags & 2) {
            DcView_LightRow(view, &list->chars, 1);
            DcView_LightMenu(view, list->menuCursor, 1);
            DcList_LightItemRow(view, list->itemCursor, 1);
            DcList_Say(list, 0x1A);
            list->flags |= 8;
        }
    }
    DcList_DrawList(list);
    Flash_FindLabel(&view->flash[0], 0, "mc_single_chara_r", &ref);
    Flash_ClipSetAlpha(&view->flash[0], &ref, list->faceAlpha);
    DcView_HideNamePlates(view);
    DcView_SetMenuText(view);
    DcView_SetStatus(view, &list->status);
    DcView_SetNameText(view, list->status.rec.chara);
    DcList_DrawItemPage(list);
    DcList_UpdateGuide(list);
    DcList_ScrollCloud(list);
    Sprite_DrawPicture(list->view.bg, 0, 0, 0x80);
    Flash_Draw(&view->flash[0]);
    MsgWin_Draw(0, 0, list->voiceLine);
    Flash_Draw(&list->view.flash[1]);
    DcList_DrawDialog(list);
    DcList_DrawPassword(list);
    DcList_DrawItemHelp(list);
}


void DcList_Term(DcList *list) {
    s32 i;

    for (i = 0; i < 2; i++) {
        Flash_Destroy(&list->view.flash[i]);
    }
    if (list->res != 0) {
        Heap_Free(list->res);
        list->res = 0;
    }
    if (list->faceRes != 0) {
        Heap_Free(list->faceRes);
        list->faceRes = 0;
    }
    if (list->faceFile != 0) {
        Heap_Free(list->faceFile);
        list->faceFile = 0;
    }
    PassWin_Term();
    Dialog_Term();
    MsgWin_Term();
    ItemHelp_Term();
}


void DcList_Input(DcList *list) {
    if (!(list->view.flash[0].flags & 2)) {
        return;
    }
    if (list->flags & 0x10) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    switch (list->state) {
    case 0:
        DcList_InputList(list);
        break;
    case 1:
        DcList_InputMenu(list);
        break;
    case 2:
        DcList_InputItems(list);
        break;
    case 3:
        DcList_InputItemHelp(list);
        break;
    case 4:
        DcList_InputPassword(list);
        break;
    case 5:
        DcList_InputDialog(list);
        break;
    case 6:
        DcList_InputDeleted(list);
        break;
    }
}


s32 DcList_CheckLeave(DcList *list) {
    if (list->flags & 0x10) {
        if (!(list->flags & 0x20)) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            list->flags |= 0x20;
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


s32 DcList_Run(s32 section) {
    DcList list;

    memset(&list, 0, sizeof(DcList));
    DcList_Reset(&list);
    list.section = section;
    DcList_Init(&list);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        DcList_Update(&list);
        DcList_Draw(&list);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (DcList_CheckLeave(&list)) {
            break;
        }
        DcList_Input(&list);
        DcList_UpdateFace(&list);
    }
    DcList_Term(&list);
    Dma_ResetBuffers();
    return list.result;
}
