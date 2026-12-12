# 1 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c"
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
# 1 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2
# 1 "include/menu/menu_h.h" 1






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
# 8 "include/menu/menu_h.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 23 "include/menu/menu_h.h"
extern s32 Port_Rand(void);
extern char *strcpy(char *, const char *);
extern s32 Job_Run(void);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern s32 Font_GetHeight(u16 *str);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetRect(MTextBox *box, s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void MsgWin_SetSide(s32 side);
extern void Voice_Stop(s32 voice);
extern void Voice_StopWithLip(void);
extern void Voice_PlayChara(s32 voice, s32 chara, s32 line);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern void ChrView_Init(void);
extern void ChrView_Update(void);
extern void ChrView_Term(void);
extern s32 ChrView_Show(s32 chara, s32 costume, s32 damaged);
extern s32 ChrView_Hide(void);
extern s32 ChrView_IsVisible(void);





typedef struct MCommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
} MCommonRes;

typedef struct MChrTblEntry {
               s32 unk0[2];
               u16 flags;
               u8 unkA[0x32];
} MChrTblEntry;

extern MCommonRes * __ptr32 __uptr gCommonRes;
# 74 "include/menu/menu_h.h"
typedef struct CharRefEntry {
               struct CharRefEntry * __ptr32 __uptr prev;
               struct CharRefEntry * __ptr32 __uptr next;
               s32 chara;
               s32 commentLine;
               s32 commentNum;
} CharRefEntry;
# 91 "include/menu/menu_h.h"
typedef struct CharRef {
                 u32 * __ptr32 __uptr pack;
                 void * __ptr32 __uptr imageFile;
                 MTexRes * __ptr32 __uptr imageRes;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr text[4];
                 void * __ptr32 __uptr nameText[9];
                 void * __ptr32 __uptr formText[9];
                 MFlash flash[1];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr tex[44];
                 u8 unk150[0x3C];
                 CharRefEntry * __ptr32 __uptr head;
                 CharRefEntry entry[161];
                 s32 * __ptr32 __uptr charaTbl;
                 s32 * __ptr32 __uptr commentTbl;
                 s32 * __ptr32 __uptr commentNumTbl;
                 s32 * __ptr32 __uptr poseTbl;
                 MTextBox box[14];
                 s32 cursor;
                 s32 count;
                 s32 total;
                 s32 costume;
                 s32 loadState;
                 s32 blink;
                 s32 talk;
                 s32 voiceLine;
                 s32 menuCursor;
                 s32 row;
                 s32 idle;
                 s32 comment;
                 s32 scroll;
                 s32 textHeight;
                 s32 pageDir;
                 s32 commentBase;
                 s32 pose;
                 s32 scrollDir;
                 s32 lastLine;
                 s32 state;
                 s32 prevState;
                 s32 flags;
                 f32 imageAlpha;
} CharRef;
# 162 "include/menu/menu_h.h"
extern CharRef * __ptr32 __uptr gCharRef;
extern void (* __ptr32 __uptr gCharRefState[9])(void);
# 173 "include/menu/menu_h.h"
typedef struct TrainCursor {
               s32 sel[2];
               s32 saved[3];
} TrainCursor;







s32 CharRef_Run(s32 section);
s32 CharRefMode_Main(void);
s32 TrainMode_Main(void);

s32 Train_IsCleared(s32 class, s32 lesson);
s32 Train_IsClassCleared(s32 class);
s32 Train_IsAllCleared(void);
void Train_CopyCursor(s32 *dst, s32 *src);
void Train_PlateGoto(s32 plate, s32 on);
void Train_Plate2Goto(s32 plate, s32 on);
void Train_CursorGoto(s32 on);
void Train_DrawClearIcon(void);
void Train_DrawPlates(void);
void Train_DrawList(void);
void Train_SetClip(void);
void Train_HideArrow(s32 up);
void Train_DrawArrows(void);
s32 Train_MoveRow(s32 dir);
void Train_NextRow(void);
void Train_MoveCursor(s32 dir);
# 3 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2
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
# 4 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2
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
# 5 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2

# 1 "port/include/mod_power_display.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 84 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_header_macro.h" 1 3
# 85 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 3
typedef long long int ptrdiff_t;
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 3
typedef long long unsigned int size_t;
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_null.h" 1 3
# 109 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 5 "port/include/mod_power_display.h" 2




const char *Port_CharaPower(int chara, int costume);
int Port_CharaPowerText(int chara, int costume, unsigned short *out, int cap);
void Port_FormatPowerInteger(long long value, char *out, size_t cap);
# 7 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2


CharRef * __ptr32 __uptr gCharRef = ((void* __ptr32 __uptr )0);







void CharRef_StateIntro(void);
void CharRef_StateList(void);
void CharRef_StateDetails(void);
void CharRef_StateProfile(void);
void CharRef_StateVoice(void);
void CharRef_StateComment(void);
void CharRef_StateCostume(void);
void CharRef_StateView(void);
void CharRef_StateViewWait(void);
void CharRef_ClipGoto(s32 unused, s32 kind, char *label);
void CharRef_BuildList(void);
void CharRef_MeasureText(void);
void CharRef_UpdateImage(void);
void CharRef_ChangeImage(void);
void CharRef_ScissorOn(void);
void CharRef_ScissorOff(void);
void CharRef_Term(void);
void CharRef_Draw(void);
# 44 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c"
void CharRef_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = ((void* __ptr32 __uptr )0);
    s32 * __ptr32 __uptr table;
    s32 i;

    gCharRef = Heap_Alloc(0x1638, 0x20, 0, 2);
    memset(gCharRef, 0, 0x1638);
    gCharRef->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc9) + ((((u32 * __ptr32 __uptr )(gMenuArc9))[section] >> 2) << 2));
    gCharRef->res = Sprite_Unpack(gCharRef->pack, ((void* __ptr32 __uptr )0), ((void* __ptr32 __uptr )0));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[3] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[4] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[5] = ((res)->tex + (2) * 0x40);
    gCharRef->tex[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[0] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[14] = ((res)->tex + (3) * 0x40);
    gCharRef->tex[15] = ((res)->tex + (2) * 0x40);
    gCharRef->tex[26] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[39] = ((res)->tex + (4) * 0x40);
    gCharRef->tex[1] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[32] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[42] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[43] = ((res)->tex + (5) * 0x40);
    gCharRef->tex[33] = ((res)->tex + (6) * 0x40);
    gCharRef->tex[34] = ((res)->tex + (8) * 0x40);
    gCharRef->tex[35] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[36] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[7] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[10] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[16] = ((res)->tex + (2) * 0x40);
    gCharRef->tex[20] = ((res)->tex + (3) * 0x40);
    gCharRef->tex[9] = ((res)->tex + (5) * 0x40);
    gCharRef->tex[19] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[28] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[29] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[30] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[22] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[23] = ((res)->tex + (1) * 0x40);
    gCharRef->tex[21] = ((res)->tex + (2) * 0x40);
    gCharRef->tex[24] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[40] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[8] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[12] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[37] = ((res)->tex + (0) * 0x40);
    gCharRef->tex[38] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[11] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[41] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[25] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[13] = ((res)->tex + (0) * 0x40);



    table = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[26] >> 2) << 2));
    gCharRef->commentTbl = table;
    table = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[28] >> 2) << 2));
    gCharRef->commentNumTbl = table;
    table = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[27] >> 2) << 2));
    gCharRef->poseTbl = table;
    table = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[17] >> 2) << 2));
    gCharRef->total = 161;
    gCharRef->charaTbl = table;
    gCharRef->imageFile = Heap_Alloc(0x20800, 0x40, 0, 2);
    gCharRef->imageRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    File_LoadSync(0x2F9, gCharRef->imageFile, 0x20800);
    Sprite_Unpack(gCharRef->imageFile, gCharRef->imageRes, ((void* __ptr32 __uptr )0));
    res = gCharRef->imageRes;
    Res_RelocateOffsets(&res, res, res);
    gCharRef->tex[2] = ((res)->tex + (0) * 0x40);
    for (i = 0; i < 5; i++) {
        gCharRef->nameText[i] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[22] >> 2) << 2));
        gCharRef->formText[i] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[23] >> 2) << 2));
    }
    gCharRef->text[0] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[22] >> 2) << 2));
    gCharRef->text[1] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[23] >> 2) << 2));
    gCharRef->text[2] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[25] >> 2) << 2));
    gCharRef->text[3] = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[25] >> 2) << 2));
    TextBox_Init(&gCharRef->box[0], gCharRef->text[0], 2);
    TextBox_Init(&gCharRef->box[1], gCharRef->text[1], 4);
    TextBox_Init(&gCharRef->box[2], gCharRef->text[2], 2);
    TextBox_Init(&gCharRef->box[3], gCharRef->text[3], 0);
    TextBox_SetRect(&gCharRef->box[3], 0, 0x200, 0x128, 0x198);
    for (i = 0; i < 5; i++) {
        TextBox_Init(&gCharRef->box[4 + i], gCharRef->nameText[i], 2);
        TextBox_SetRect(&gCharRef->box[4 + i], 0, 0x200, 0x49, 0x135);
        TextBox_Init(&gCharRef->box[9 + i], gCharRef->formText[i], 4);
        TextBox_SetRect(&gCharRef->box[9 + i], 0, 0x200, 0x49, 0x135);
    }
    for (i = 0; i < 14; i++) {
        TextBox_SetUnk80(&gCharRef->box[i], 1);
    }
    gCharRef->subtitles = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[20] >> 2) << 2));
    Flash_Create(&gCharRef->flash[0], ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[1] >> 2) << 2)), gCharRef->tex);
    Flash_Play(&gCharRef->flash[0], 1);
    Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_list_in", 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[19] >> 2) << 2)), res);
    IconWin_Open();
    gCharRef->msgText = ((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[21] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gCharRef->res) + ((((u32 * __ptr32 __uptr )(gCharRef->res))[18] >> 2) << 2)), gCharRef->msgText, 0, (s32)gCharRef->unk150);
    MsgWin_Open();
    ChrView_Init();
    gCharRef->state = 0;
    gCharRef->loadState = 4;
    gCharRef->imageAlpha = 0x800000p-23f;
    gCharRef->commentBase = 9;
    gCharRef->voiceLine = -1;
    gCharRefState[0] = CharRef_StateIntro;
    gCharRefState[1] = CharRef_StateList;
    gCharRefState[2] = CharRef_StateDetails;
    gCharRefState[3] = CharRef_StateProfile;
    gCharRefState[4] = CharRef_StateVoice;
    gCharRefState[5] = CharRef_StateComment;
    gCharRefState[6] = CharRef_StateCostume;
    gCharRefState[7] = CharRef_StateView;
    gCharRefState[8] = CharRef_StateViewWait;
    CharRef_BuildList();
}


extern void Port_MenuScene3D(int on);



s32 CharRef_Run(s32 section) {
    CharRef_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        CharRef_UpdateImage();
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();



        Port_MenuScene3D(gCharRef->state == 7);

        if (gCharRef->state == 7) {
            ChrView_Update();
        } else {
            CharRef_Draw();
        }
        File_Stub264D90();
        Gfx_EndFrame(1);
        Dma_Flush();
        switch (gCharRef->state) {
        case 9:
            if (ColorFade_IsFadingOut()) {
                Voice_FadeOutStep(0);
                Bgm_FadeOutStep();
            } else if (ColorFade_IsOutDone()) {
                if (gCharRef->loadState == 4) {
                    goto done;
                }
                CharRef_UpdateImage();
            }
            break;
        default:
            if (!(gProgress->flags & 0x100)) {
                ((__typeof__(*(gCharRefState[gCharRef->state])) *)(gCharRefState[gCharRef->state]))();
            }
            break;
        }
    }
done:

    Port_MenuScene3D(0);

    Dma_ResetBuffers();
    CharRef_Term();
    return 0;
}





static void CharRef_AttachPower(MFlash *flash, MFlashRef *ref, s32 chara, s32 costume,
                                u16 power[48], MTextBox *box) {
    extern void TextBox_AttachString(MFlash *, MFlashRef *, s32, s32, u16 *, MTextBox *);
    if (Port_CharaPowerText(chara, costume, power, 48))
        TextBox_AttachString(flash, ref, 0, 0, power, box);
    else
        TextBox_AttachLine(flash, ref, 0, 0, chara, box);
}



void CharRef_Draw(void) {
    MFlashRef ref;
    MFlashRef refEye;
    MFlashRef refMouth;
    char name[64];
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &gCharRef->flash[0];
    s32 state = gCharRef->state;

    static u16 detailPower[48], listPower[5][48];
    s32 costume = state >= 6 && state <= 8
        ? gCharRef->costume : 0;

    s32 pose = gCharRef->pose;
    s32 chara = gCharRef->entry[gCharRef->cursor].chara;
    s32 line;
    s32 next;
    s32 c;
    s32 i;
    s32 n;
    s32 y;
    s16 tex;
    f32 scale;
    MChrTblEntry * __ptr32 __uptr tbl;

    Job_Run();
    Sprite_DrawPicture(gCharRef->bg, 0, 0, 0x80);
    Flash_Advance(&gCharRef->flash[0]);
    if (pose) {
        gCharRef->tex[32] = gCharRef->tex[43];
    } else {
        gCharRef->tex[32] = gCharRef->tex[42];
    }
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), pose ? "mc_guide_b_chichi_eye" : "mc_guide_a_chichi_eye", &refEye);
    FlashAnim_Blink(flash, &refEye, &gCharRef->blink, 0);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), pose ? "mc_guide_b_chichi_mouth" : "mc_guide_a_chichi_mouth", &refMouth);
    FlashAnim_Talk(flash, &refMouth, &gCharRef->talk, 0);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), !pose ? "mc_guide_b_chichi_mouth" : "mc_guide_a_chichi_mouth", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, 0);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), !pose ? "mc_guide_b_chichi_eye" : "mc_guide_a_chichi_eye", &ref);
    Flash_ClipSetFlags(flash, &ref, 2, 0);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_name_text_1", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, chara, &gCharRef->box[0]);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_form_text_1", &ref);

    CharRef_AttachPower(flash, &ref, chara, costume, detailPower, &gCharRef->box[1]);



    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_voice_text_1", &ref);
    line = chara * 2;
    TextBox_AttachLine(flash, &ref, 0, 0, line, &gCharRef->box[2]);
    sprintf(name, "mc_menu_plate2_%d", 1);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), name, &ref);
    Flash_ClipSetCallbackA(flash, &ref, state == 1 ? CharRef_ScissorOn : ((void* __ptr32 __uptr )0), ((void* __ptr32 __uptr )0));
    Flash_ClipSetCallbackB(flash, &ref, CharRef_ScissorOff, ((void* __ptr32 __uptr )0));
    sprintf(name, "mc_menu_plate2_%d", 4);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), name, &ref);
    Flash_ClipSetCallbackA(flash, &ref, state == 1 ? CharRef_ScissorOn : ((void* __ptr32 __uptr )0), ((void* __ptr32 __uptr )0));
    Flash_ClipSetCallbackB(flash, &ref, CharRef_ScissorOff, ((void* __ptr32 __uptr )0));
    sprintf(name, "mc_menu_plate2_%d", 5);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), name, &ref);
    Flash_ClipSetCallbackA(flash, &ref, state == 1 ? CharRef_ScissorOn : ((void* __ptr32 __uptr )0), ((void* __ptr32 __uptr )0));
    Flash_ClipSetCallbackB(flash, &ref, CharRef_ScissorOff, ((void* __ptr32 __uptr )0));
    for (i = 0; i < 5; i++) {
        n = gCharRef->cursor - gCharRef->row + i;
        if (n > gCharRef->count - 1) {
            n -= gCharRef->count;
        } else {
            n += (n < 0) * gCharRef->count;
        }
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_name_text", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, gCharRef->entry[n].chara, &gCharRef->box[4 + i]);
        sprintf(name, "mc_menu_plate2_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_form_text", &ref);

        CharRef_AttachPower(flash, &ref, gCharRef->entry[n].chara, 0, listPower[i], &gCharRef->box[9 + i]);



    }
    if (gCharRef->scrollDir == 4) {
        n = gCharRef->cursor - gCharRef->row - 1;
        if (gCharRef->cursor < 3) {
            n = gCharRef->count + gCharRef->cursor - 4;
        }
        sprintf(name, "mc_menu_plate2_%d", i);
        Flash_FindLabel(flash, name, "mc_name_text", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, gCharRef->entry[n].chara, &gCharRef->box[4 + 4]);
        sprintf(name, "mc_menu_plate2_%d", i);
        Flash_FindLabel(flash, name, "mc_form_text", &ref);

        CharRef_AttachPower(flash, &ref, gCharRef->entry[n].chara, 0, listPower[4], &gCharRef->box[9 + 4]);



    }
    uv.x0 = 0;
    uv.x1 = 0x100;
    for (i = 0; i < 5; i++) {
        uv.y0 = i * 0x20;
        uv.y1 = i * 0x20 + 0x20;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    if (gCharRef->flags & 2) {
        gCharRef->imageAlpha += 0x999999p-27f;
        if (gCharRef->imageAlpha >= 0x800000p-23f) {
            gCharRef->imageAlpha = 0x800000p-23f;
        }
    } else {
        gCharRef->imageAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_single_chara_l", &ref);
    Flash_ClipSetAlpha(flash, &ref, gCharRef->imageAlpha);
    uv.y0 = 0;
    uv.x0 = 0x20;
    uv.y1 = 0x20;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_yajirusi_icon_right", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_yajirusi_icon_down", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = 0;
    uv.x1 = 0x20;
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_yajirusi_icon_up", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    scale = 0x800000p-21f / (f32)gCharRef->count * 0xe00000p-21f;
    y = (gCharRef->cursor - gCharRef->row) * 0xE0 / gCharRef->count;
    if (y < 0) {
        y = 0;
    } else if (y > 0xDA) {
        y = 0xDA;
    }
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_scroll_bar_point", &ref);
    Flash_ClipSetScale(flash, &ref, 0x800000p-23f, scale);
    Flash_ClipSetOffset(flash, &ref, 0, y);
    c = gCharRef->costume + 1;
    switch (c) {
    case 0:
        uv.y0 = 0;
        uv.y1 = c + 0x20;
        uv.x0 = 0;
        uv.x1 = c + 0x20;
        break;
    case 1:
        uv.y0 = 0;
        uv.y1 = 0x20;
        uv.x0 = 0x20;
        uv.x1 = 0x40;
        break;
    case 2:
        uv.y0 = 0;
        uv.y1 = 0x20;
        uv.x0 = 0x40;
        uv.x1 = 0x60;
        break;
    case 3:
        uv.y0 = 0;
        uv.y1 = 0x20;
        uv.x0 = 0x60;
        uv.x1 = 0x80;
        break;
    }
    sprintf(name, "mc_menu_plate_%d", 5);
    Flash_FindLabel(flash, name, "mc_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    tbl = (MChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[1] >> 2) << 2));
    tex = (tbl[gCharRef->entry[gCharRef->cursor].chara].flags ^ 1) & 1;
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_ch_base_1", &ref);
    Flash_ClipSetTex(flash, &ref, tex);
    if (gCharRef->pageDir) {
        y = gCharRef->cursor - 1;
    } else {
        y = gCharRef->cursor + 1;
    }
    next = gCharRef->entry[y].chara;
    if (y >= gCharRef->count) {
        next = gCharRef->entry[0].chara;
    } else if (y < 0) {
        next = gCharRef->entry[gCharRef->count - 1].chara;
    }
    tex = (tbl[next].flags ^ 1) & 1;
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_ch_base_2", &ref);
    Flash_ClipSetTex(flash, &ref, tex);
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_ch_base_3", &ref);
    Flash_ClipSetTex(flash, &ref, tex);
    if (state == 3) {
        Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_yajirusi_icon_up", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, gCharRef->scroll > 0);
        Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_yajirusi_icon_down", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, gCharRef->scroll < gCharRef->textHeight - 0x6E);
    }
    for (i = 0; i < 1; i++) {
        Flash_Draw(&gCharRef->flash[i]);
    }
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), "mc_dammy_text", &ref);
    TextBox_AttachLine(flash, &ref, 0, -gCharRef->scroll, line + 1, &gCharRef->box[3]);
    IconWin_Draw();
    if (state == 0 || state == 1 || state == 9) {
        MsgWin_Draw(0, 0, gCharRef->voiceLine);
    } else if (state == 2) {
        if (gCharRef->prevState == 1) {
            MsgWin_Draw(0, 0, gCharRef->voiceLine);
        } else {
            MsgWin_Draw(0, 0, gCharRef->voiceLine + gCharRef->commentBase + gCharRef->comment);
        }
    } else {
        MsgWin_Draw(0, 0, gCharRef->voiceLine + gCharRef->commentBase + gCharRef->comment);
    }
    ColorFade_Draw();
}


void CharRef_StateIntro(void) {
    if (gCharRef->flash[0].flags & 2) {
        CharRef_ClipGoto(0, 0, "fl_on_start");
        gCharRef->state = 1;
        gCharRef->voiceLine = 0;
        Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7, gCharRef->voiceLine);
    }
}


void CharRef_StateList(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gameRepeat & 0x00000008) {
        CharRef_ClipGoto(0, 0, "fl_off_start");
        if (--gCharRef->row < 0) {
            gCharRef->row = 0;
            gCharRef->scrollDir = 8;
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_list_down", 1);
        }
        if (--gCharRef->cursor < 0) {
            gCharRef->cursor = gCharRef->count - 1;
        }
        CharRef_ClipGoto(0, 0, "fl_on_start");
        Snd_PlaySe(1, 0);
        gCharRef->idle = 0;
    } else if (gPad[0].gameRepeat & 0x00000004) {
        CharRef_ClipGoto(0, 0, "fl_off_start");
        if (++gCharRef->row >= 4) {
            gCharRef->row = 4 - 1;
            gCharRef->scrollDir = 4;
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_list_up", 1);
        }
        if (++gCharRef->cursor > gCharRef->count - 1) {
            gCharRef->cursor = 0;
        }
        CharRef_ClipGoto(0, 0, "fl_on_start");
        Snd_PlaySe(1, 0);
        gCharRef->idle = 0;
    } else if (gPad[0].gameRepeat & 0x00000001) {
        gCharRef->cursor -= 4;
        if (gCharRef->cursor < 0) {
            gCharRef->cursor = gCharRef->count - 1;
        }
        Snd_PlaySe(1, 0);
        gCharRef->idle = 0;
    } else if (gPad[0].gameRepeat & 0x00000002) {
        gCharRef->cursor += 4;
        if (gCharRef->cursor > gCharRef->count - 1) {
            gCharRef->cursor = 0;
        }
        Snd_PlaySe(1, 0);
        gCharRef->idle = 0;
    } else if (gPad[0].gamePressed & 0x00000200) {
        CharRef_ClipGoto(0, 0, "fl_ok");
        gCharRef->prevState = gCharRef->state;
        gCharRef->state = 2;
        MsgWin_Close();
        IconWin_Close();
        CharRef_ClipGoto(0, 1, "fl_on_start");
        CharRef_ChangeImage();
        Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_details_in", 1);
        gCharRef->idle = 0;
        Snd_PlaySe(1, 1);
        if (Voice_GetStat(0) != 5) {
            Voice_StopWithLip();
        }
    } else if (gPad[0].gamePressed & 0x00000400) {
        ColorFade_StartOut(0, 0, 0, 0x14);
        gCharRef->state = 9;
        gCharRef->idle = 0;
        Snd_PlaySe(1, 2);
    } else if (Voice_GetStat(0) == 5) {
        gCharRef->idle++;
        if (gCharRef->idle > 300) {
            gCharRef->idle = 0;
            while (1) {
                gCharRef->voiceLine = Rand_Range(7) + 2;
                if (gCharRef->voiceLine != gCharRef->lastLine) {
                    gCharRef->lastLine = gCharRef->voiceLine;
                    break;
                }
            }
            Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7, gCharRef->voiceLine);
        }
    }
}
# 562 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c"
void CharRef_StateDetails(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gameRepeat & 0x00000008) {
        CharRef_ClipGoto(0, 1, "fl_off_start");
        if (--gCharRef->menuCursor < 0) {
            gCharRef->menuCursor = 3;
        }
        CharRef_ClipGoto(0, 1, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gameRepeat & 0x00000004) {
        CharRef_ClipGoto(0, 1, "fl_off_start");
        if (++gCharRef->menuCursor >= 4) {
            gCharRef->menuCursor = 0;
        }
        CharRef_ClipGoto(0, 1, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gameRepeat & 0x00000001) {
        if (--gCharRef->cursor < 0) {
            gCharRef->cursor = gCharRef->count - 1;
        }
        gCharRef->pageDir = 0;
        Snd_PlaySe(1, 0);
        Flash_GotoLabel(&gCharRef->flash[0], "fl_page_down", 1);
        CharRef_ChangeImage();
    } else if (gPad[0].gameRepeat & 0x00000002) {
        if (++gCharRef->cursor > gCharRef->count - 1) {
            gCharRef->cursor = 0;
        }
        gCharRef->pageDir = 1;
        Snd_PlaySe(1, 0);
        Flash_GotoLabel(&gCharRef->flash[0], "fl_page_up", 1);
        CharRef_ChangeImage();
    } else if (gPad[0].gamePressed & 0x00000200) {
        CharRef_ClipGoto(0, 1, "fl_ok");
        if (gCharRef->menuCursor == 0) {
            gCharRef->scroll = 0;
            CharRef_MeasureText();
            gCharRef->state = 3;
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_1_in", 1);
        } else if (gCharRef->menuCursor == 1) {
            ({ __auto_type __r2l1 = (Port_Rand() % 2); __auto_type __r2l2 = (gCharRef->entry[gCharRef->cursor].chara); Voice_PlayChara(0, __r2l2, __r2l1); });
            gCharRef->state = 4;
            Flash_GotoLabel(&gCharRef->flash[0], "fl_voise_in", 1);
        } else if (gCharRef->menuCursor == 2) {
            gCharRef->voiceLine = 0;
            gCharRef->commentBase = 9;
            gCharRef->commentBase += gCharRef->entry[gCharRef->cursor].commentLine;
            gCharRef->comment = 0;
            gCharRef->state = 5;
            MsgWin_SetSide(1);
            MsgWin_Open();
            gCharRef->pose = gCharRef->poseTbl[gCharRef->commentBase + gCharRef->comment - 9]; Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7, gCharRef->voiceLine + gCharRef->commentBase + gCharRef->comment);
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chichi_comment_in", 1);
        } else {
            gCharRef->costume = 0;
            gCharRef->menuCursor = 5;
            CharRef_ClipGoto(0, 1, "fl_off_start");
            CharRef_ClipGoto(0, 2, "fl_on_start");
            gCharRef->state = 6;
            Flash_GotoLabel(&gCharRef->flash[0], "fl_model_view_in", 1);
        }
        Snd_PlaySe(1, 1);
    } else if (gPad[0].gamePressed & 0x00000400) {
        MsgWin_SetSide(0);
        Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_details_cancel", 1);
        CharRef_ClipGoto(0, 1, "fl_off_start");
        gCharRef->menuCursor = 0;
        MsgWin_Open();
        IconWin_Open();
        gCharRef->state = 1;
        gCharRef->pose = 0;
        Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7, 1);
        Snd_PlaySe(1, 2);
        gCharRef->voiceLine = 1;
    }
}


void CharRef_StateProfile(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gameHeld & 0x00000008) {
        if (gCharRef->scroll > 0) {
            gCharRef->scroll -= 2;
        }
    } else if (gPad[0].gameHeld & 0x00000004) {
        if (!(gCharRef->textHeight - 0x6E < gCharRef->scroll)) {
            gCharRef->scroll += 2;
        }
    } else if (gPad[0].gamePressed & 0x00000400) {
        Flash_GotoLabel(&gCharRef->flash[0], "fl_chara_1_out", 1);
        CharRef_ClipGoto(0, 1, "fl_on_start");
        gCharRef->state = 2;
        Snd_PlaySe(1, 2);
    }
}


void CharRef_StateVoice(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gamePressed & 0x00000200) {
        Voice_Stop(0);
        ({ __auto_type __r2l3 = (Port_Rand() % 2); __auto_type __r2l4 = (gCharRef->entry[gCharRef->cursor].chara); Voice_PlayChara(0, __r2l4, __r2l3); });
    }
    if (gPad[0].gamePressed & 0x00000400) {
        Flash_GotoLabel(&gCharRef->flash[0], "fl_voise_out", 1);
        CharRef_ClipGoto(0, 1, "fl_on_start");
        gCharRef->state = 2;
        Snd_PlaySe(1, 2);
        Voice_Stop(0);
    }
}


void CharRef_StateComment(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (Voice_GetStat(0) == 5) {
        if (gCharRef->comment < gCharRef->entry[gCharRef->cursor].commentNum - 1) {
            gCharRef->comment++;
            gCharRef->pose = gCharRef->poseTbl[gCharRef->commentBase + gCharRef->comment - 9]; Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7, gCharRef->voiceLine + gCharRef->commentBase + gCharRef->comment);
        } else {
            MsgWin_Close();
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chichi_comment_out", 1);
            CharRef_ClipGoto(0, 1, "fl_on_start");
            gCharRef->prevState = gCharRef->state;
            gCharRef->state = 2;
            Snd_PlaySe(1, 2);
        }
    } else if (gPad[0].gamePressed & 0x00000200) {
        if (gCharRef->comment < gCharRef->entry[gCharRef->cursor].commentNum - 1) {
            gCharRef->comment++;
            gCharRef->pose = gCharRef->poseTbl[gCharRef->commentBase + gCharRef->comment - 9];
            Snd_PlaySe(1, 1);
            Voice_PlayWithSubtitle(gCharRef->subtitles, 0x82B7,
                                   gCharRef->voiceLine + gCharRef->commentBase + gCharRef->comment);
        } else {
            MsgWin_Close();
            Flash_GotoLabel(&gCharRef->flash[0], "fl_chichi_comment_out", 1);
            CharRef_ClipGoto(0, 1, "fl_on_start");
            gCharRef->prevState = gCharRef->state;
            gCharRef->state = 2;
            Snd_PlaySe(1, 1);
            Voice_StopWithLip();
        }
    } else if (gPad[0].gamePressed & 0x00000400) {
        MsgWin_Close();
        Flash_GotoLabel(&gCharRef->flash[0], "fl_chichi_comment_out", 1);
        CharRef_ClipGoto(0, 1, "fl_on_start");
        gCharRef->prevState = gCharRef->state;
        gCharRef->state = 2;
        Voice_StopWithLip();
        Snd_PlaySe(1, 2);
    }
}


void CharRef_StateCostume(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gamePressed & 0x00000008) {
        if (--gCharRef->costume < 0) {
            gCharRef->costume = ChrTbl_WrapCostume(gCharRef->entry[gCharRef->cursor].chara, ((void* __ptr32 __uptr )0)) - 1;
        }
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gamePressed & 0x00000004) {
        if (++gCharRef->costume > ChrTbl_WrapCostume(gCharRef->entry[gCharRef->cursor].chara, ((void* __ptr32 __uptr )0)) - 1) {
            gCharRef->costume = 0;
        }
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gamePressed & 0x00000200) {
        CharRef_ClipGoto(0, 2, "fl_ok");
        gCharRef->state = 8;
        ChrView_Show(gCharRef->entry[gCharRef->cursor].chara, gCharRef->costume, 0);
        Snd_PlaySe(1, 1);
    } else if (gPad[0].gamePressed & 0x00000400) {
        CharRef_ClipGoto(0, 2, "fl_off_start");
        gCharRef->menuCursor = 3;
        Flash_GotoLabel(&gCharRef->flash[0], "fl_model_view_out", 1);
        CharRef_ClipGoto(0, 1, "fl_on_start");
        gCharRef->state = 2;
        Snd_PlaySe(1, 2);
    }
}


void CharRef_StateView(void) {
    if (!(gCharRef->flash[0].flags & 2)) {
        return;
    }
    if (gPad[0].gamePressed & 0x00000400) {
        ChrView_Hide();
        CharRef_ClipGoto(0, 2, "fl_on_start");
        gCharRef->state = 6;
        Snd_PlaySe(1, 2);
    }
}


void CharRef_StateViewWait(void) {
    if (gCharRef->flash[0].flags & 2) {
        if (ChrView_IsVisible()) {
            gCharRef->state = 7;
        }
    }
}


void CharRef_ClipGoto(s32 unused, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gCharRef->flash[0];

    switch (kind) {
    case 1:
        sprintf(name, "mc_menu_plate_%d", gCharRef->menuCursor + 1);
        break;
    case 0:
        sprintf(name, "mc_menu_plate2_%d", gCharRef->row + 1);
        break;
    case 2:
        sprintf(name, "mc_menu_plate_%d", 5);
        break;
    }
    Flash_FindLabel(flash, ((void* __ptr32 __uptr )0), name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void CharRef_BuildList(void) {
    CharRefEntry * __ptr32 __uptr prev = ((void* __ptr32 __uptr )0);
    s32 i = 0;
    s32 n;
    s32 chara;
    s32 line;
    s32 num;
    s32 page;

    gCharRef->count = 0;
    gCharRef->head = ((void* __ptr32 __uptr )0);
    memset(gCharRef->entry, 0, sizeof(gCharRef->entry));
    n = 0;
    for (; i < gCharRef->total; i++) {
        chara = gCharRef->charaTbl[i];
        line = gCharRef->commentTbl[i];
        num = gCharRef->commentNumTbl[i];
        if (chara < 0) {
            continue;
        }


        if (!(s32)((gSaveData->charaBits[chara >> 6] >> (chara - ((chara >> 6) << 6))) & 1)) {
            s32 perPage = 3;

            page = i / perPage;
            continue;
        }
        {
            s32 perPage = 3;

            page = i / perPage;
        }
        if (gCharRef->head == ((void* __ptr32 __uptr )0)) {
            gCharRef->head = &gCharRef->entry[n];
        }
        gCharRef->entry[n].prev = prev;
        gCharRef->entry[n].chara = chara;
        gCharRef->entry[n].commentLine = line;
        gCharRef->entry[n].commentNum = num;
        gCharRef->count++;
        if (prev != ((void* __ptr32 __uptr )0)) {
            prev->next = &gCharRef->entry[n];
        }
        prev = &gCharRef->entry[n];
        n++;
    }
}


void CharRef_MeasureText(void) {
    CharRefEntry * __ptr32 __uptr e = gCharRef->head;
    s32 i;

    for (i = 0; i < gCharRef->cursor; i++) {
        e = e->next;
    }
    gCharRef->textHeight = Font_GetHeight((u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->text[3]) + ((((u32 * __ptr32 __uptr )(gCharRef->text[3]))[e->chara * 2 + 2] >> 2) << 2))) + 4;
}


void CharRef_UpdateImage(void) {
    MTexRes * __ptr32 __uptr res;
    CharRefEntry * __ptr32 __uptr e;
    s32 i;

    switch (gCharRef->loadState) {
    case 4:
        if (gCharRef->flags & 1) {
            gCharRef->loadState = 6;
        }
        break;
    case 6:
        if (gCharRef->flags & 1) {
            gCharRef->flags ^= 1;
        }
        gCharRef->loadState = 1;
        break;
    case 1:
        e = gCharRef->head;
        for (i = 0; i < gCharRef->cursor; i++) {
            e = e->next;
        }
        File_CancelRequests();
        File_Request(e->chara + 0x2F9, gCharRef->imageFile, 0x20800);
        gCharRef->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gCharRef->loadState = 3;
        }
        break;
    case 3:
        res = ((void* __ptr32 __uptr )0);
        Sprite_Unpack(gCharRef->imageFile, gCharRef->imageRes, ((void* __ptr32 __uptr )0));
        res = gCharRef->imageRes;
        Res_RelocateOffsets(&res, res, res);
        gCharRef->tex[2] = ((res)->tex + (0) * 0x40);
        gCharRef->flags |= 2;
        gCharRef->loadState = 4;
        break;
    case 5:
        gCharRef->loadState = 6;
        break;
    }
}


void CharRef_ChangeImage(void) {
    if (gCharRef->flags & 2) {
        gCharRef->flags ^= 2;
    } else {
        gCharRef->loadState = 5;
    }
    gCharRef->flags |= 1;
}


void CharRef_ScissorOn(void) {
    Sprite_SetScissor(0, 0x200, 0x49, 0x135);
}


void CharRef_ScissorOff(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void CharRef_Term(void) {
    s32 i;

    ChrView_Term();
    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gCharRef->flash[i]);
    }
    if (gCharRef->imageFile != ((void* __ptr32 __uptr )0)) {
        Heap_Free(gCharRef->imageFile);
        gCharRef->imageFile = ((void* __ptr32 __uptr )0);
    }
    if (gCharRef->imageRes != ((void* __ptr32 __uptr )0)) {
        Heap_Free(gCharRef->imageRes);
        gCharRef->imageRes = ((void* __ptr32 __uptr )0);
    }
    if (gCharRef->res != ((void* __ptr32 __uptr )0)) {
        Heap_Free(gCharRef->res);
        gCharRef->res = ((void* __ptr32 __uptr )0);
    }
    if (gCharRef != ((void* __ptr32 __uptr )0)) {
        Heap_Free(gCharRef);
        gCharRef = ((void* __ptr32 __uptr )0);
    }
}



extern int PortA11y_Utf8(char*,int,const u16*);
extern void Port_RosterReferenceText(int,const char*,const char*);
extern void Port_RosterReferenceState(int,int,int);
extern void LipSync_Update(void);extern s32 LipSync_IsOpen(void);
static int sPortRefCid;
static int sPortRefEntry=-1,sPortRefLine=-1,sPortRefMode,sPortRefIdle,sPortRefOwn;
static char sPortRefProfile[4096],sPortRefComment[2048];
static void Port_RefText(void){Port_RosterReferenceText(sPortRefCid,sPortRefProfile,sPortRefComment);}
void Port_ReferenceBegin(void){sPortRefOwn=gMenuArc9==((void* __ptr32 __uptr )0);if(sPortRefOwn)gMenuArc9=File_LoadSync(gProgress->baseFile+15,((void* __ptr32 __uptr )0),0);CharRef_Init(1);sPortRefEntry=sPortRefLine=-1;sPortRefMode=sPortRefIdle=0;sPortRefProfile[0]=sPortRefComment[0]=0;Port_RefText();}
void Port_ReferenceSelect(s32 chara){int i;sPortRefCid=chara;Voice_StopWithLip();sPortRefEntry=-1;sPortRefLine=-1;sPortRefMode=sPortRefIdle=0;sPortRefProfile[0]=sPortRefComment[0]=0;for(i=0;i<gCharRef->count;i++)if(gCharRef->entry[i].chara==chara){sPortRefEntry=i;break;}if(sPortRefEntry>=0&&chara>=0&&chara<=160)PortA11y_Utf8(sPortRefProfile,sizeof(sPortRefProfile),(u16* __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->text[3]) + ((((u32 * __ptr32 __uptr )(gCharRef->text[3]))[chara*2+2] >> 2) << 2)));Port_RefText();}
static void Port_ReferenceSay(int line){PortA11y_Utf8(sPortRefComment,sizeof(sPortRefComment),(u16* __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharRef->msgText) + ((((u32 * __ptr32 __uptr )(gCharRef->msgText))[line+1] >> 2) << 2)));Voice_PlayWithSubtitle(gCharRef->subtitles,0x82B7,line);Port_RefText();}
extern void Adx_PlayFilePaused(s32, char *, s32, s32);
extern void Voice_Resume(s32);
enum { MILK_VOICE_CHANNEL = 4 };
# 1 "/tmp/bt3-milk-roster-20261207/src/menu/milk_lips.inc" 1
static const unsigned milkLip0[] = {0,0,18,0,0,65540,12,65552,24,65564,68,65608,136,65676,156,65732,228,65768,256,65796,320,328};
static const unsigned milkLip1[] = {0,0,26,0,0,65540,56,65596,80,65620,88,65632,108,65660,152,65696,216,65756,224,65764,232,65772,248,65836,312,65852,340,65880,380,388};
static const unsigned milkLip2[] = {0,0,20,0,0,65540,24,65564,36,65580,52,65632,136,65676,172,65712,192,65740,224,65764,240,65780,252,260};
static const unsigned milkLip3[] = {0,0,26,0,0,65544,44,65596,68,65608,76,65616,88,65628,104,65644,128,65696,168,65708,188,65732,252,65792,264,65812,312,65856,336,344};
static const unsigned milkLip4[] = {0,0,30,0,0,65544,16,65556,48,65588,68,65608,104,65644,116,65656,124,65664,152,65692,168,65708,180,65752,228,65768,240,65780,256,65796,264,65804,324,332};
static const unsigned milkLip5[] = {0,0,20,0,0,65540,8,65548,44,65584,92,65632,104,65644,116,65692,184,65724,208,65748,252,65792,272,280};
static const unsigned milkLip6[] = {0,0,18,0,0,65540,64,65624,96,65636,132,65672,156,65696,168,65708,212,65772,284,65824,296,304};
static const unsigned milkLip7[] = {0,0,21,0,65536,20,65560,40,65580,56,65596,68,65612,88,65668,212,65752,240,65780,264,65804,280,65820,320,328};
static const unsigned milkLip8[] = {0,0,24,0,0,65540,24,65568,36,65576,56,65596,72,65612,96,65636,108,65648,144,65704,232,65772,244,65784,268,65808,296,300};
static const unsigned milkLip9[] = {0,0,16,0,0,65556,32,65572,72,65616,100,65656,128,65668,140,65680,148,65688,220,224};
static const unsigned milkLip10[] = {0,0,20,0,0,65544,44,65584,64,65608,84,65624,108,65704,212,65756,232,65772,260,65800,288,65828,308,316};
static const unsigned milkLip11[] = {0,0,19,0,65536,36,65580,56,65596,104,65644,128,65668,148,65688,180,65736,240,65780,280,65820,304,316};
static const unsigned milkLip12[] = {0,0,14,0,0,65540,96,65636,112,65660,184,65756,236,65776,252,65792,312,320};
static const unsigned milkLip13[] = {0,0,22,0,0,65540,64,65608,96,65636,108,65660,148,65692,188,65728,216,65780,268,65808,288,65828,300,65840,328,340};
static const unsigned milkLip14[] = {0,0,24,0,0,65544,48,65588,56,65596,84,65624,116,65656,156,65724,204,65744,244,65788,260,65800,288,65828,308,65848,324,332};
static const unsigned milkLip15[] = {0,0,22,0,0,65544,48,65588,76,65616,108,65648,124,65664,152,65696,176,65748,284,65832,316,65856,340,65888,376,384};
static const unsigned milkLip16[] = {0,0,12,0,0,65540,136,65700,248,65788,256,65796,288,65828,308,320};
static const unsigned milkLip17[] = {0,0,32,0,0,65540,28,65568,84,65648,124,65664,132,65672,148,65688,160,65700,188,65728,208,65748,216,65768,244,65784,260,65800,288,65832,304,65844,316,65860,336,344};
static const unsigned milkLip18[] = {0,0,22,0,0,65540,28,65568,48,65588,76,65620,92,65632,128,65672,156,65696,172,65712,212,65756,264,65804,292,304};
static const unsigned milkLip19[] = {0,0,22,0,0,65544,40,65588,72,65632,120,65672,152,65692,192,65732,220,65772,240,65780,264,65808,284,65824,324,336};
static const unsigned milkLip20[] = {0,0,32,0,0,65540,16,65556,36,65576,52,65592,68,65648,116,65656,128,65668,136,65676,216,65756,224,65764,256,65796,264,65808,280,65832,304,65844,332,65876,356,364};
static const unsigned milkLip21[] = {0,0,12,0,0,65544,28,65568,124,65664,148,65712,248,65792,268,280};
static const unsigned milkLip22[] = {0,0,22,0,0,65544,68,65608,92,65632,116,65656,128,65672,144,65716,212,65752,276,65816,292,65832,308,65848,324,328};
static const unsigned milkLip23[] = {0,0,16,0,0,65552,108,65648,136,65712,200,65744,212,65752,248,65796,280,65824,312,320};
static const unsigned milkLip24[] = {0,0,18,0,0,65544,24,65564,60,65600,80,65620,116,65660,148,65716,236,65776,256,65800,296,304};
static const unsigned milkLip25[] = {0,0,26,0,0,65544,32,65576,92,65632,136,65704,176,65716,196,65736,208,65748,228,65768,240,65792,268,65808,296,65836,308,65848,324,332};
static const unsigned milkLip26[] = {0,0,26,0,0,65544,24,65564,36,65576,52,65592,72,65612,88,65628,100,65640,108,65648,116,65668,172,65712,200,65756,272,65812,300,308};
static const unsigned milkLip27[] = {0,0,20,0,0,65544,40,65580,52,65608,160,65736,208,65748,260,65800,276,65816,288,65828,304,65844,336,344};
static const unsigned milkLip28[] = {0,0,12,0,0,65544,24,65564,68,65640,160,65700,172,65712,296,304};
static const unsigned milkLip29[] = {0,0,24,0,0,65540,24,65564,48,65596,88,65628,112,65684,156,65696,168,65708,188,65736,212,65752,224,65784,260,65808,304,312};
static const unsigned milkLip30[] = {0,0,24,0,0,65540,36,65576,84,65624,104,65644,120,65660,132,65672,148,65736,220,65760,264,65804,288,65852,332,65872,340,348};
static const unsigned milkLip31[] = {0,0,22,0,0,65544,28,65568,92,65636,108,65648,124,65664,152,65716,200,65740,228,65776,272,65812,280,65828,320,328};
static const unsigned milkLip32[] = {0,0,24,0,0,65540,44,65584,56,65596,64,65608,84,65688,172,65716,212,65752,228,65788,272,65812,312,65852,348,65892,380,392};
static const unsigned milkLip33[] = {0,0,26,0,0,65540,24,65564,36,65588,72,65612,108,65648,128,65668,172,65712,188,65756,240,65780,252,65792,260,65800,268,65808,316,324};
static const unsigned milkLip34[] = {0,0,26,0,0,65540,8,65548,32,65572,52,65596,68,65608,88,65628,120,65688,168,65708,192,65732,204,65744,256,65800,288,65828,300,308};
static const unsigned milkLip35[] = {0,0,18,0,0,65544,52,65600,116,65684,156,65696,168,65712,224,65764,244,65784,260,65800,284,288};
static const unsigned milkLip36[] = {0,0,26,0,0,65540,32,65572,40,65580,52,65592,60,65600,76,65616,84,65624,96,65640,108,65648,132,65684,172,65712,184,65724,268,276};
static const unsigned milkLip37[] = {0,0,20,0,0,65540,56,65596,84,65628,96,65636,128,65668,156,65748,220,65760,312,65852,332,65872,364,372};
static const unsigned milkLip38[] = {0,0,22,0,0,65544,28,65568,84,65632,104,65660,144,65684,160,65700,168,65708,224,65764,248,65788,272,65812,288,296};
static const unsigned milkLip39[] = {0,0,28,0,0,65544,36,65576,44,65584,64,65608,92,65672,144,65684,172,65720,208,65748,220,65760,248,65788,256,65796,268,65824,296,65836,356,364};
static const unsigned milkLip40[] = {0,0,26,0,0,65540,32,65572,40,65580,80,65620,88,65628,152,65696,164,65704,180,65720,192,65732,208,65772,260,65800,280,65824,296,304};
static const unsigned milkLip41[] = {0,0,26,0,0,65540,16,65556,56,65596,80,65620,100,65640,116,65656,128,65696,192,65760,304,65844,320,65872,340,65880,348,65888,372,380};
static const unsigned milkLip42[] = {0,0,22,0,0,65544,24,65564,44,65584,76,65616,88,65632,100,65640,136,65708,208,65752,224,65776,300,65844,340,344};
static const unsigned milkLip43[] = {0,0,16,0,0,65540,68,65608,100,65672,216,65756,228,65768,244,65784,272,65812,284,296};
static const unsigned milkLip44[] = {0,0,26,0,0,65540,24,65568,44,65584,76,65616,124,65664,136,65676,148,65688,164,65704,180,65732,216,65756,240,65780,280,65820,304,316};
static const unsigned milkLip45[] = {0,0,32,0,0,65540,24,65564,36,65576,76,65616,84,65628,120,65696,176,65716,200,65740,212,65752,220,65760,248,65788,276,65820,304,65844,316,65856,336,65876,360,368};
static const unsigned milkLip46[] = {0,0,24,0,0,65540,12,65552,36,65576,52,65592,72,65644,152,65692,160,65700,212,65784,252,65792,264,65804,284,65840,344,352};
static const unsigned milkLip47[] = {0,0,35,0,65536,16,65556,24,65564,44,65584,56,65596,72,65620,92,65632,112,65652,132,65672,152,65692,176,65744,216,65760,236,65776,244,65784,252,65792,284,65824,312,65852,332,340};
static const unsigned milkLip48[] = {0,0,26,0,0,65544,16,65556,32,65572,52,65596,68,65644,132,65676,144,65684,164,65704,172,65712,188,65732,204,65760,232,65772,360,364};
static const unsigned milkLip49[] = {0,0,22,0,0,65540,36,65576,56,65608,100,65644,152,65692,164,65704,188,65764,244,65784,264,65804,292,65832,324,332};
static const unsigned milkLip50[] = {0,0,26,0,0,65544,40,65580,64,65604,72,65612,92,65632,112,65672,160,65700,192,65732,208,65748,228,65812,308,65848,340,65880,364,376};
static const unsigned milkLip51[] = {0,0,20,0,0,65544,80,65620,108,65676,180,65720,196,65740,232,65772,240,65780,268,65808,276,65816,292,300};
static const unsigned milkLip52[] = {0,0,30,0,0,65540,16,65556,48,65592,60,65600,100,65640,116,65656,132,65672,160,65700,176,65744,232,65772,244,65808,288,65828,304,65844,340,65880,368,376};
static const unsigned milkLip53[] = {0,0,28,0,0,65540,12,65552,36,65576,72,65612,84,65624,92,65632,136,65676,168,65728,200,65740,216,65756,236,65776,244,65784,260,65800,316,320};
static const unsigned milkLip54[] = {0,0,16,0,0,65552,36,65576,56,65600,96,65648,124,65664,140,65680,172,65760,340,352};
static const unsigned milkLip55[] = {0,0,28,0,0,65544,12,65552,28,65568,40,65580,72,65612,104,65644,112,65652,140,65708,176,65716,192,65732,224,65764,240,65780,272,65816,312,320};
static const unsigned milkLip56[] = {0,0,30,0,0,65544,48,65588,84,65624,104,65676,160,65700,168,65708,188,65728,196,65736,204,65744,216,65756,224,65764,232,65788,292,65832,308,65860,340,348};
static const unsigned milkLip57[] = {0,0,26,0,0,65540,32,65572,40,65580,56,65596,84,65624,100,65644,116,65656,164,65740,212,65752,224,65764,248,65788,320,65860,332,340};
static const unsigned milkLip58[] = {0,0,24,0,0,65544,36,65576,52,65592,68,65612,104,65648,136,65676,168,65732,212,65752,236,65776,260,65800,268,65808,312,320};
static const unsigned milkLip59[] = {0,0,26,0,0,65540,20,65560,56,65596,72,65616,104,65680,156,65696,172,65712,184,65724,196,65736,224,65788,320,65860,328,65868,356,364};
static const unsigned milkLip60[] = {0,0,20,0,0,65544,24,65564,44,65608,140,65712,188,65728,220,65760,232,65772,300,65840,308,65848,332,340};
static const unsigned milkLip61[] = {0,0,26,0,0,65540,40,65580,52,65592,104,65672,144,65684,156,65696,172,65712,224,65764,240,65780,260,65804,288,65828,300,65840,324,332};
static const unsigned milkLip62[] = {0,0,24,0,0,65540,12,65552,32,65584,60,65604,112,65692,172,65716,192,65732,220,65760,248,65796,280,65820,292,65832,320,328};
static const unsigned milkLip63[] = {0,0,26,0,0,65540,20,65564,40,65580,104,65680,180,65720,216,65756,256,65812,304,65844,312,65852,320,65860,332,65876,360,65900,376,388};
static const unsigned milkLip64[] = {0,0,32,0,0,65544,56,65596,72,65612,92,65632,100,65640,124,65664,144,65684,160,65704,176,65732,212,65752,224,65772,252,65792,264,65828,316,65856,372,65912,400,408};
static const unsigned milkLip65[] = {0,0,22,0,0,65544,20,65560,36,65580,60,65604,80,65620,140,65680,180,65720,208,65784,268,65836,352,65892,380,388};
static const unsigned milkLip66[] = {0,0,30,0,0,65548,64,65612,92,65632,104,65644,116,65656,148,65688,156,65696,172,65712,184,65728,212,65772,268,65812,280,65824,292,65836,336,65876,348,356};
static const unsigned milkLip67[] = {0,0,28,0,0,65540,12,65552,24,65564,40,65580,68,65608,84,65624,96,65636,112,65688,180,65720,208,65760,236,65776,268,65808,284,65824,320,328};
static const unsigned milkLip68[] = {0,0,26,0,0,65540,12,65552,28,65568,44,65584,64,65604,88,65628,104,65644,124,65696,192,65732,208,65760,240,65792,316,65856,344,352};
static const unsigned milkLip69[] = {0,0,26,0,0,65544,20,65560,56,65596,68,65608,128,65668,152,65700,180,65748,220,65764,248,65788,268,65812,284,65824,292,65832,308,316};
static const unsigned milkLip70[] = {0,0,32,0,0,65544,12,65556,40,65580,56,65596,72,65612,112,65676,168,65708,180,65720,188,65728,212,65764,236,65776,284,65824,316,65856,324,65864,340,65880,360,368};
static const unsigned milkLip71[] = {0,0,20,0,0,65540,40,65580,68,65608,80,65664,180,65724,196,65736,268,65812,288,65828,300,65840,332,340};
static const unsigned milkLip72[] = {0,0,22,0,0,65540,56,65596,76,65620,108,65672,180,65720,188,65728,200,65756,232,65772,248,65788,276,65816,312,316};
static const unsigned milkLip73[] = {0,0,30,0,0,65544,36,65580,52,65592,64,65604,72,65612,84,65624,132,65696,176,65716,188,65728,200,65740,264,65804,276,65816,288,65832,324,65864,348,356};
static const unsigned milkLip74[] = {0,0,18,0,0,65544,24,65568,44,65584,68,65608,108,65664,200,65740,216,65776,280,65828,356,364};
static const unsigned milkLip75[] = {0,0,20,0,0,65548,20,65560,56,65596,112,65652,136,65692,256,65796,268,65816,284,65824,304,65844,332,340};
static const unsigned milkLip76[] = {0,0,20,0,0,65540,12,65552,28,65568,36,65576,52,65592,100,65640,140,65712,272,65812,292,65832,308,316};
static const unsigned milkLip77[] = {0,0,20,0,0,65540,12,65552,24,65564,48,65588,68,65608,80,65620,132,65672,148,65688,160,65700,216,224};
static const unsigned milkLip78[] = {0,0,26,0,0,65548,36,65584,64,65604,84,65624,108,65652,124,65664,152,65708,196,65748,224,65764,240,65788,260,65800,276,65816,316,324};
static const unsigned milkLip79[] = {0,0,22,0,0,65544,28,65568,40,65580,56,65596,108,65676,148,65688,224,65768,244,65788,292,65832,304,65844,316,328};
static const unsigned milkLip80[] = {0,0,24,0,0,65548,36,65576,60,65600,76,65616,88,65632,108,65648,120,65664,136,65720,196,65736,232,65772,264,65804,300,308};
static const unsigned milkLip81[] = {0,0,24,0,0,65540,12,65552,28,65568,92,65632,108,65648,120,65704,232,65772,244,65784,252,65796,288,65828,296,65836,328,340};
static const unsigned milkLip82[] = {0,0,22,0,0,65540,28,65568,92,65632,104,65652,120,65660,128,65668,148,65688,172,65712,184,65724,208,65748,224,232};
static const unsigned milkLip83[] = {0,0,20,0,0,65544,24,65564,32,65572,72,65612,136,65676,156,65724,232,65788,256,65796,300,65844,332,340};
static const unsigned milkLip84[] = {0,0,28,0,0,65540,48,65588,64,65604,76,65616,100,65640,160,65704,208,65752,232,65776,248,65788,264,65812,296,65836,316,65860,328,65868,340,348};
static const unsigned milkLip85[] = {0,0,18,0,0,65544,120,65664,132,65676,168,65720,192,65732,216,65756,236,65780,264,65804,324,332};
static const unsigned milkLip86[] = {0,0,22,0,0,65540,36,65576,48,65588,64,65604,88,65628,104,65644,116,65684,188,65732,208,65748,292,65832,332,336};
static const unsigned milkLip87[] = {0,0,28,0,0,65540,12,65552,52,65592,64,65604,88,65628,116,65656,200,65764,232,65772,240,65780,272,65812,288,65828,312,65856,332,65872,348,356};
static const unsigned milkLip88[] = {0,0,22,0,0,65540,16,65556,36,65576,76,65616,104,65648,140,65724,224,65764,232,65772,256,65800,288,65828,332,340};
static const unsigned milkLip89[] = {0,0,24,0,0,65544,20,65560,28,65588,64,65604,84,65624,92,65632,132,65680,148,65688,188,65728,212,65752,224,65764,264,272};
static const unsigned milkLip90[] = {0,0,28,0,0,65540,12,65552,28,65568,48,65588,124,65692,184,65724,220,65764,232,65772,248,65800,272,65812,300,65840,316,65856,332,65872,356,364};
static const unsigned milkLip91[] = {0,0,20,0,0,65540,32,65580,64,65604,112,65668,152,65692,168,65708,180,65720,204,65744,252,65792,280,288};
static const unsigned milkLip92[] = {0,0,26,0,0,65544,32,65572,76,65616,88,65628,96,65636,128,65716,200,65740,236,65776,256,65800,272,65812,280,65824,312,65860,352,360};
static const unsigned milkLip93[] = {0,0,18,0,0,65540,8,65548,40,65580,60,65600,124,65712,212,65752,240,65780,268,65808,296,304};
static const unsigned milkLip94[] = {0,0,20,0,0,65544,28,65572,68,65608,96,65636,132,65692,176,65716,204,65744,240,65780,252,65792,288,296};
static const unsigned milkLip95[] = {0,0,18,0,0,65540,24,65564,64,65604,136,65680,168,65716,240,65780,268,65812,292,65832,304,308};
static const unsigned milkLip96[] = {0,0,28,0,0,65544,36,65576,60,65600,80,65624,96,65656,136,65676,152,65696,176,65716,192,65732,204,65792,280,65844,336,65876,364,65904,396,404};
static const unsigned milkLip97[] = {0,0,22,0,0,65540,24,65564,56,65596,68,65608,84,65624,96,65660,160,65720,228,65768,252,65792,272,65812,332,344};
static const unsigned milkLip98[] = {0,0,24,0,0,65540,12,65552,48,65588,96,65636,116,65656,144,65692,160,65700,208,65748,236,65776,248,65788,264,65804,292,300};
static const unsigned milkLip99[] = {0,0,24,0,0,65540,32,65572,48,65588,60,65608,80,65620,96,65640,112,65656,172,65716,192,65732,232,65772,240,65780,272,280};
static const unsigned milkLip100[] = {0,0,26,0,0,65544,24,65564,56,65596,100,65668,144,65684,160,65700,184,65744,220,65760,228,65768,244,65784,268,65812,288,65828,320,328};
static const unsigned milkLip101[] = {0,0,24,0,0,65544,48,65588,60,65600,76,65616,116,65656,124,65664,140,65684,176,65752,308,65848,320,65860,348,65888,380,392};
static const unsigned milkLip102[] = {0,0,26,0,0,65544,24,65564,44,65596,92,65632,112,65652,132,65680,176,65716,200,65768,268,65808,276,65816,296,65836,320,65860,356,368};
static const unsigned milkLip103[] = {0,0,20,0,0,65544,16,65556,72,65612,88,65628,116,65680,156,65712,188,65728,252,65792,276,65820,296,308};
static const unsigned milkLip104[] = {0,0,20,0,0,65540,12,65556,48,65608,104,65644,136,65676,160,65708,216,65756,252,65796,272,65812,300,308};
static const unsigned milkLip105[] = {0,0,21,0,65536,16,65556,40,65580,60,65600,76,65616,108,65648,144,65740,228,65768,236,65776,292,65832,360,368};
static const unsigned milkLip106[] = {0,0,30,0,0,65540,44,65584,68,65608,96,65636,116,65672,172,65712,188,65728,208,65748,236,65788,264,65804,280,65820,292,65832,304,65844,316,65856,340,348};
static const unsigned milkLip107[] = {0,0,22,0,0,65544,64,65604,112,65692,192,65736,216,65756,296,65836,308,65848,320,65860,352,65892,360,65900,380,388};
static const unsigned milkLip108[] = {0,0,24,0,0,65540,12,65552,44,65584,52,65592,76,65616,112,65652,120,65664,156,65712,188,65728,240,65780,296,65836,332,340};
static const unsigned milkLip109[] = {0,0,22,0,0,65540,56,65596,68,65608,100,65640,116,65656,192,65760,236,65776,280,65820,332,65872,348,65892,372,380};
static const unsigned milkLip110[] = {0,0,22,0,0,65540,32,65572,68,65608,88,65656,132,65672,144,65684,172,65724,196,65736,284,65824,296,65836,332,336};
static const unsigned milkLip111[] = {0,0,22,0,0,65540,32,65596,76,65616,104,65644,136,65676,152,65704,172,65712,196,65736,224,65764,312,65852,340,344};
static const unsigned milkLip112[] = {0,0,20,0,0,65544,68,65608,92,65636,108,65648,132,65700,200,65740,232,65780,248,65788,296,65836,328,332};
static const unsigned milkLip113[] = {0,0,20,0,0,65540,80,65620,88,65628,116,65684,160,65704,228,65768,256,65796,276,65820,300,65840,320,332};
static const unsigned milkLip114[] = {0,0,26,0,0,65548,24,65564,48,65588,60,65600,96,65636,112,65680,156,65696,168,65708,176,65716,228,65772,256,65796,280,65820,312,320};
static const unsigned milkLip115[] = {0,0,24,0,0,65544,104,65656,132,65708,188,65728,208,65748,216,65756,228,65768,240,65780,256,65812,304,65844,316,65856,348,352};
static const unsigned milkLip116[] = {0,0,23,0,65536,12,65552,32,65572,76,65652,136,65684,156,65696,188,65732,208,65748,228,65768,236,65776,268,65808,284,292};
static const unsigned milkLip117[] = {0,0,20,0,0,65544,20,65564,36,65576,132,65672,148,65688,160,65700,180,65720,208,65768,272,65812,328,336};
static const unsigned milkLip118[] = {0,0,26,0,0,65544,24,65568,36,65576,48,65588,100,65640,108,65648,116,65656,168,65708,196,65764,240,65780,316,65856,356,65896,372,380};
static const unsigned milkLip119[] = {0,0,26,0,0,65548,48,65592,104,65644,124,65668,140,65716,204,65744,216,65756,232,65772,244,65784,280,65820,288,65828,308,65848,340,348};
static const unsigned milkLip120[] = {0,0,26,0,0,65540,12,65556,52,65604,92,65632,152,65696,184,65756,228,65768,240,65780,256,65796,288,65836,312,65852,328,65868,364,376};
static const unsigned milkLip121[] = {0,0,22,0,0,65544,24,65564,88,65628,120,65660,152,65728,260,65804,296,65836,304,65844,316,65856,336,65876,368,380};
static const unsigned milkLip122[] = {0,0,24,0,0,65540,24,65564,48,65588,88,65628,100,65640,112,65652,124,65664,136,65708,236,65792,276,65816,300,65844,352,364};
static const unsigned milkLip123[] = {0,0,22,0,0,65544,36,65592,84,65628,104,65644,160,65704,176,65716,192,65756,252,65792,268,65808,300,65840,316,320};
static const unsigned milkLip124[] = {0,0,24,0,0,65544,20,65564,52,65592,104,65668,144,65684,192,65732,208,65748,232,65772,248,65800,272,65812,344,65884,356,364};
static const unsigned milkLip125[] = {0,0,20,0,0,65540,32,65572,48,65592,64,65604,84,65624,92,65636,148,65720,192,65732,232,65772,276,284};
static const unsigned milkLip126[] = {0,0,30,0,0,65544,56,65596,68,65608,92,65632,108,65652,136,65700,196,65736,208,65748,228,65772,248,65788,288,65828,304,65868,340,65884,356,65896,384,392};
static const unsigned milkLip127[] = {0,0,26,0,0,65544,44,65584,72,65616,92,65632,100,65640,112,65652,140,65716,208,65748,224,65764,240,65780,268,65808,284,65828,312,320};
static const unsigned milkLip128[] = {0,0,26,0,0,65544,36,65576,56,65596,68,65608,88,65628,120,65664,156,65740,260,65800,276,65816,308,65852,320,65864,336,65876,368,376};
static const unsigned milkLip129[] = {0,0,24,0,0,65544,20,65560,72,65612,88,65628,104,65644,128,65668,156,65696,172,65736,224,65764,240,65780,272,65812,340,348};
static const unsigned milkLip130[] = {0,0,26,0,0,65540,12,65552,60,65600,88,65628,112,65652,124,65664,140,65728,212,65752,236,65776,256,65796,280,65820,304,65844,356,364};
static const unsigned milkLip131[] = {0,0,24,0,0,65544,52,65592,60,65600,80,65620,112,65684,200,65740,212,65752,232,65772,240,65780,264,65804,272,65812,308,316};
static const unsigned milkLip132[] = {0,0,20,0,0,65544,60,65600,80,65624,120,65696,168,65716,208,65752,248,65788,256,65796,276,65820,304,312};
static const unsigned milkLip133[] = {0,0,22,0,0,65544,20,65564,76,65616,88,65628,104,65644,124,65692,176,65716,196,65748,268,65812,280,65824,316,320};
static const unsigned milkLip134[] = {0,0,16,0,0,65540,36,65576,68,65608,96,65636,140,65684,160,65716,196,65740,252,260};
static const unsigned milkLip135[] = {0,0,20,0,0,65540,24,65564,40,65580,52,65592,68,65608,80,65620,128,65668,152,65692,216,65756,232,236};
static const unsigned milkLip136[] = {0,0,20,0,0,65540,64,65604,80,65624,104,65648,120,65684,152,65692,176,65716,228,65768,248,65788,288,296};
static const unsigned milkLip137[] = {0,0,20,0,0,65540,48,65588,80,65620,136,65696,196,65736,256,65808,296,65836,340,65880,352,65892,384,392};
static const unsigned milkLip138[] = {0,0,24,0,0,65540,12,65556,60,65600,88,65636,124,65664,160,65704,176,65716,188,65768,236,65780,260,65808,280,65820,356,364};
static const unsigned milkLip139[] = {0,0,22,0,0,65540,12,65552,36,65592,68,65608,168,65708,192,65732,208,65768,240,65780,288,65828,312,65852,344,352};
static const unsigned milkLip140[] = {0,0,22,0,0,65544,28,65572,56,65596,72,65612,120,65660,148,65712,192,65732,208,65760,248,65788,276,65820,356,364};
static const unsigned milkLip141[] = {0,0,14,0,0,65540,80,65620,152,65704,180,65724,220,65788,288,65828,320,328};
static const unsigned milkLip142[] = {0,0,26,0,0,65540,32,65572,84,65632,128,65668,140,65680,160,65700,196,65760,240,65784,268,65808,276,65816,304,65876,368,65908,408,412};
static const unsigned milkLip143[] = {0,0,30,0,0,65544,32,65572,52,65592,72,65616,116,65656,128,65668,144,65712,204,65744,220,65764,232,65784,256,65796,268,65808,284,65824,292,65836,380,388};
static const unsigned milkLip144[] = {0,0,26,0,0,65544,52,65596,80,65620,112,65652,140,65712,192,65732,236,65776,272,65812,296,65836,304,65848,320,65860,340,65880,384,392};
static const unsigned milkLip145[] = {0,0,26,0,0,65544,32,65572,56,65620,104,65644,132,65676,152,65692,184,65724,216,65804,280,65824,332,65872,360,65912,388,65932,412,420};
static const unsigned milkLip146[] = {0,0,24,0,0,65540,12,65552,24,65564,32,65572,52,65604,140,65680,152,65724,236,65776,272,65812,284,65824,324,65864,356,364};
static const unsigned milkLip147[] = {0,0,18,0,0,65540,20,65564,88,65628,132,65704,176,65716,200,65740,212,65760,244,65784,308,312};
static const unsigned milkLip148[] = {0,0,26,0,0,65540,24,65564,52,65592,88,65628,100,65640,112,65652,128,65672,152,65696,172,65732,224,65764,248,65788,276,65816,336,344};
static const unsigned milkLip149[] = {0,0,20,0,0,65544,48,65588,76,65636,144,65684,196,65736,204,65744,224,65776,276,65820,300,65840,332,340};
static const unsigned milkLip150[] = {0,0,24,0,0,65540,20,65560,44,65588,72,65612,92,65636,112,65652,168,65732,228,65772,272,65812,284,65824,312,65852,332,340};
static const unsigned milkLip151[] = {0,0,28,0,0,65540,12,65552,48,65588,80,65620,116,65660,132,65700,172,65712,184,65724,212,65752,240,65784,260,65800,284,65824,300,65840,328,336};
static const unsigned milkLip152[] = {0,0,34,0,0,65544,24,65564,40,65580,56,65596,64,65604,72,65620,112,65652,140,65684,156,65704,188,65732,220,65760,236,65812,288,65828,344,65884,356,65896,364,65904,396,408};
static const unsigned milkLip153[] = {0,0,20,0,0,65544,12,65556,32,65576,44,65584,96,65636,104,65644,116,65656,136,65696,260,65800,276,284};
static const unsigned milkLip154[] = {0,0,24,0,0,65544,36,65576,76,65616,100,65640,124,65664,136,65676,148,65724,256,65796,272,65812,284,65824,304,65844,316,320};
static const unsigned milkLip155[] = {0,0,34,0,0,65540,36,65576,44,65584,56,65596,68,65608,76,65616,84,65624,96,65648,120,65660,164,65704,192,65732,212,65800,308,65848,336,65876,376,65916,408,65948,440,452};
static const unsigned milkLip156[] = {0,0,28,0,0,65544,56,65596,96,65668,140,65680,152,65692,164,65708,176,65716,188,65728,204,65768,256,65796,288,65832,328,65872,340,65880,356,364};
static const unsigned milkLip157[] = {0,0,22,0,0,65544,64,65636,112,65652,128,65668,144,65684,160,65700,188,65728,204,65744,232,65796,288,65828,344,352};
static const unsigned milkLip158[] = {0,0,32,0,0,65540,88,65628,108,65648,124,65692,160,65700,180,65720,224,65764,232,65772,240,65792,268,65808,292,65836,312,65852,336,65876,348,65888,364,65904,384,392};
static const unsigned milkLip159[] = {0,0,20,0,0,65540,60,65600,68,65608,148,65688,176,65744,212,65752,236,65780,260,65800,276,65816,320,328};
static const unsigned milkLip160[] = {0,0,30,0,0,65544,20,65560,48,65604,88,65632,172,65752,228,65768,268,65808,276,65816,308,65848,316,65856,328,65868,336,65876,356,65900,380,65920,424,432};
static const unsigned milkLip161[] = {0,0,24,0,0,65544,12,65556,28,65568,44,65584,84,65628,108,65648,124,65664,152,65716,208,65748,216,65756,240,65804,348,356};
static const unsigned milkLip163[] = {0,0,18,0,0,65544,24,65568,76,65616,112,65676,220,65772,248,65788,260,65800,268,65808,304,324};
static const unsigned milkLip164[] = {0,0,22,0,0,65544,44,65596,88,65628,148,65724,216,65756,224,65764,232,65772,264,65816,308,65848,316,65856,344,352};
static const unsigned milkLip165[] = {0,0,16,0,0,65540,12,65556,128,65696,168,65708,180,65720,228,65768,292,65832,336,340};
static const unsigned milkLip166[] = {0,0,18,0,0,65540,20,65564,76,65616,112,65656,124,65664,148,65696,188,65756,236,65776,304,316};
static const unsigned milkLip167[] = {0,0,24,0,0,65556,48,65588,68,65608,112,65652,160,65700,188,65760,232,65772,244,65788,288,65828,296,65840,324,65864,368,380};
static const unsigned milkLip168[] = {0,0,26,0,0,65544,24,65564,36,65600,76,65620,100,65640,132,65672,148,65688,184,65752,228,65768,276,65816,284,65824,292,65832,332,340};
static const unsigned milkLip169[] = {0,0,24,0,0,65540,20,65564,56,65596,76,65628,104,65644,164,65764,236,65776,248,65788,276,65816,348,65888,356,65896,404,412};
static const unsigned milkLip170[] = {0,0,22,0,0,65540,48,65592,72,65612,88,65628,104,65644,120,65660,136,65716,200,65740,240,65780,264,65804,320,328};
static const unsigned milkLip171[] = {0,0,24,0,0,65540,16,65556,56,65600,104,65644,112,65652,128,65668,164,65712,204,65748,244,65784,256,65796,264,65804,292,300};
static const unsigned milkLip172[] = {0,0,28,0,0,65544,28,65568,36,65576,72,65612,100,65656,132,65672,164,65704,172,65712,192,65732,244,65820,296,65840,328,65876,344,65884,372,380};
static const unsigned milkLip173[] = {0,0,26,0,0,65540,24,65564,40,65580,68,65608,76,65616,128,65668,180,65724,220,65764,232,65772,248,65788,260,65800,284,65824,324,332};
static const unsigned milkLip174[] = {0,0,22,0,0,65548,44,65584,72,65612,88,65628,112,65656,140,65680,172,65736,232,65772,272,65812,296,65836,336,344};
static const unsigned milkLip175[] = {0,0,20,0,0,65540,36,65580,104,65644,132,65688,180,65724,196,65736,204,65752,228,65768,288,65828,332,340};
static const unsigned milkLip176[] = {0,0,26,0,0,65544,16,65556,116,65656,132,65672,148,65736,212,65752,228,65768,260,65800,272,65812,300,65848,320,65860,348,65888,384,392};
static const unsigned milkLip177[] = {0,0,28,0,0,65544,32,65572,40,65580,80,65620,92,65632,104,65644,116,65656,132,65696,216,65756,228,65768,252,65792,284,65824,296,65836,320,332};
static const unsigned milkLip178[] = {0,0,24,0,0,65544,24,65564,60,65600,80,65620,92,65632,100,65640,112,65656,124,65688,188,65728,200,65740,224,65768,272,280};
static const unsigned milkLip179[] = {0,0,16,0,0,65540,20,65560,48,65588,120,65660,156,65728,224,65764,272,65824,304,312};
static const unsigned milkLip180[] = {0,0,22,0,0,65544,16,65556,36,65584,64,65604,72,65612,88,65636,120,65660,136,65676,152,65700,224,65764,240,244};
static const unsigned milkLip181[] = {0,0,22,0,0,65540,80,65620,88,65628,120,65664,152,65720,212,65752,236,65784,256,65796,272,65812,288,65828,320,328};
static const unsigned milkLip182[] = {0,0,20,0,0,65540,28,65568,44,65584,88,65628,120,65676,148,65688,164,65724,244,65784,252,65792,284,292};
static const unsigned milkLip183[] = {0,0,20,0,0,65540,12,65556,36,65580,56,65608,104,65644,164,65712,180,65720,216,65756,232,65772,272,284};
static const unsigned milkLip184[] = {0,0,24,0,0,65540,36,65576,68,65624,136,65684,152,65692,172,65712,204,65784,252,65792,268,65808,312,65852,324,65864,348,356};
static const unsigned milkLip185[] = {0,0,22,0,0,65548,16,65556,84,65624,96,65660,144,65684,152,65692,164,65704,196,65736,224,65768,332,65872,348,356};
static const unsigned milkLip186[] = {0,0,24,0,0,65544,24,65564,44,65584,68,65612,84,65624,100,65640,164,65704,184,65728,224,65764,232,65772,240,65784,272,280};
static const unsigned milkLip187[] = {0,0,18,0,0,65544,12,65552,128,65668,148,65720,236,65776,264,65812,292,65836,304,65848,360,368};
static const unsigned milkLip188[] = {0,0,30,0,0,65540,24,65568,40,65600,80,65620,108,65648,128,65672,144,65688,160,65700,176,65716,196,65736,236,65780,284,65824,300,65840,320,65860,332,340};
static const unsigned milkLip189[] = {0,0,29,0,65536,8,65548,20,65560,48,65592,68,65608,116,65664,160,65700,180,65720,200,65792,272,65812,320,65860,344,65884,356,65896,380,65920,396,404};
static const unsigned milkLip190[] = {0,0,26,0,0,65540,48,65592,88,65628,96,65636,104,65644,128,65676,164,65704,228,65768,244,65784,252,65792,276,65816,284,65824,300,308};
static const unsigned milkLip191[] = {0,0,22,0,0,65544,44,65584,64,65616,96,65636,152,65752,244,65784,288,65832,300,65840,324,65864,360,65900,372,380};
static const unsigned milkLip192[] = {0,0,32,0,0,65544,60,65600,76,65616,92,65632,120,65660,132,65672,144,65684,164,65704,172,65712,180,65720,192,65732,216,65756,224,65764,236,65776,244,65784,264,272};
static const unsigned milkLip193[] = {0,0,24,0,0,65544,24,65568,40,65592,64,65604,168,65724,196,65736,232,65780,256,65800,280,65820,292,65832,312,65856,352,364};
static const unsigned milkLip194[] = {0,0,26,0,0,65544,68,65608,96,65640,136,65708,192,65732,208,65748,252,65792,272,65812,296,65840,308,65848,316,65856,324,65864,340,348};
static const unsigned milkLip195[] = {0,0,18,0,0,65544,32,65576,100,65640,108,65660,152,65696,188,65728,200,65744,220,65764,256,264};
static const unsigned milkLip196[] = {0,0,26,0,0,65544,24,65564,36,65592,64,65604,100,65640,120,65660,144,65684,180,65764,232,65776,260,65804,292,65832,312,65860,356,364};
static const unsigned milkLip197[] = {0,0,26,0,0,65544,12,65552,24,65568,48,65592,96,65636,140,65712,188,65728,204,65748,224,65764,260,65800,272,65812,296,65836,308,316};
static const unsigned milkLip198[] = {0,0,18,0,0,65540,32,65588,60,65600,120,65660,156,65696,188,65732,204,65744,240,65784,276,284};
static const unsigned milkLip199[] = {0,0,24,0,0,65540,28,65576,64,65604,80,65624,120,65660,152,65692,164,65704,196,65760,252,65792,272,65812,288,65828,336,344};
static const unsigned milkLip200[] = {0,0,28,0,0,65544,16,65556,28,65568,36,65576,68,65608,80,65620,108,65648,124,65684,164,65704,172,65712,228,65768,240,65784,260,65800,296,308};
static const unsigned milkLip201[] = {0,0,22,0,0,65544,16,65556,72,65616,92,65632,144,65716,184,65724,220,65764,268,65808,280,65820,308,65848,340,348};
static const unsigned milkLip202[] = {0,0,22,0,0,65544,24,65564,32,65592,84,65624,124,65664,152,65692,168,65740,236,65776,244,65784,296,65836,348,356};
static const unsigned milkLip203[] = {0,0,20,0,0,65540,36,65576,92,65640,136,65712,204,65744,232,65772,300,65840,312,65860,340,65880,348,356};
static const unsigned milkLip204[] = {0,0,20,0,0,65544,36,65576,100,65640,116,65656,152,65692,188,65752,240,65780,272,65812,280,65820,304,312};
static const unsigned milkLip205[] = {0,0,18,0,0,65540,28,65576,56,65596,88,65628,152,65692,184,65748,228,65768,244,65788,284,296};
static const unsigned milkLip206[] = {0,0,20,0,0,65544,32,65588,100,65644,128,65668,144,65716,264,65804,276,65816,296,65844,320,65860,364,368};
static const unsigned milkLip207[] = {0,0,22,0,0,65540,20,65560,32,65576,100,65644,148,65716,184,65724,200,65740,212,65752,240,65780,264,65808,296,304};
static const unsigned milkLip208[] = {0,0,34,0,0,65548,28,65568,36,65576,76,65628,100,65640,156,65696,184,65728,200,65764,252,65792,272,65828,304,65844,324,65864,340,65884,360,65900,372,65912,384,65924,412,420};
static const unsigned milkLip209[] = {0,0,24,0,0,65540,32,65572,68,65608,80,65620,88,65628,104,65676,152,65692,168,65708,176,65716,188,65728,196,65736,284,292};
static const unsigned milkLip210[] = {0,0,26,0,0,65548,16,65556,36,65576,112,65652,140,65688,160,65704,220,65760,248,65788,260,65828,316,65856,344,65884,356,65896,372,376};
static const unsigned milkLip211[] = {0,0,16,0,0,65540,28,65568,52,65592,80,65620,100,65640,116,65672,256,65796,308,316};
static const unsigned milkLip212[] = {0,0,22,0,0,65540,24,65576,52,65596,124,65668,144,65712,204,65744,216,65756,228,65768,268,65812,300,65840,336,344};
static const unsigned milkLip213[] = {0,0,30,0,0,65540,32,65572,48,65588,72,65612,104,65644,124,65664,132,65676,152,65692,188,65748,220,65760,268,65808,276,65816,304,65852,348,65892,412,420};
static const unsigned milkLip214[] = {0,0,20,0,0,65540,12,65552,32,65572,92,65632,124,65684,240,65784,260,65800,272,65828,316,65864,372,376};
static const unsigned milkLip215[] = {0,0,24,0,0,65540,24,65564,68,65608,84,65644,120,65660,180,65720,216,65756,240,65780,248,65788,256,65796,264,65808,300,308};
static const unsigned milkLip216[] = {0,0,25,0,65536,8,65552,60,65600,72,65624,140,65680,164,65704,208,65780,252,65796,268,65812,336,65876,344,65884,352,65896,376,388};
static const unsigned milkLip217[] = {0,0,20,0,0,65540,32,65576,72,65612,84,65624,96,65660,144,65688,180,65732,200,65752,244,65784,300,308};
static const unsigned milkLip218[] = {0,0,30,0,0,65540,20,65560,96,65672,144,65684,200,65740,208,65748,232,65772,248,65788,260,65800,268,65808,280,65820,296,65840,312,65852,324,65868,356,368};
static const unsigned milkLip219[] = {0,0,26,0,0,65544,40,65580,56,65596,68,65608,100,65640,108,65648,120,65660,140,65696,172,65712,192,65732,212,65752,240,65780,296,308};
static const unsigned milkLip220[] = {0,0,22,0,0,65540,24,65564,32,65572,56,65596,116,65688,160,65700,228,65780,264,65804,292,65832,304,65844,348,356};
static const unsigned milkLip221[] = {0,0,22,0,0,65544,24,65568,40,65592,92,65632,116,65656,128,65668,156,65720,268,65808,280,65820,288,65828,316,324};
static const unsigned milkLip222[] = {0,0,24,0,0,65540,24,65564,32,65572,68,65608,144,65684,156,65696,172,65728,196,65736,220,65760,260,65800,292,65832,340,348};
static const unsigned milkLip223[] = {0,0,20,0,0,65540,44,65584,64,65604,72,65620,140,65680,164,65704,240,65804,284,65824,320,65864,348,356};
static const unsigned milkLip224[] = {0,0,16,0,0,65540,28,65568,72,65612,84,65632,108,65688,188,65736,232,65776,288,296};
static const unsigned milkLip225[] = {0,0,18,0,0,65540,40,65580,52,65592,64,65604,92,65636,132,65672,160,65740,256,65804,336,344};
static const unsigned milkLip226[] = {0,0,24,0,0,65540,32,65576,64,65604,80,65620,116,65672,144,65684,156,65696,180,65720,216,65756,232,65792,284,65828,316,324};
static const unsigned milkLip227[] = {0,0,28,0,0,65544,24,65564,40,65604,100,65640,116,65656,124,65664,132,65672,168,65708,180,65720,212,65780,296,65836,304,65844,340,65880,380,388};
static const unsigned milkLip228[] = {0,0,24,0,0,65540,16,65556,100,65640,116,65692,160,65700,184,65724,212,65752,236,65776,260,65800,268,65808,300,65840,352,364};
static const unsigned milkLip229[] = {0,0,22,0,0,65540,40,65580,80,65628,108,65648,120,65664,172,65752,228,65768,256,65796,292,65832,300,65840,312,320};
static const unsigned milkLip230[] = {0,0,22,0,0,65540,36,65584,64,65604,92,65632,104,65644,132,65704,192,65732,232,65788,272,65816,332,65872,368,380};
static const unsigned milkLip231[] = {0,0,28,0,0,65540,12,65552,28,65568,68,65608,96,65636,152,65732,212,65752,220,65760,244,65784,264,65804,272,65812,288,65828,304,65856,376,380};
static const unsigned milkLip232[] = {0,0,30,0,0,65540,12,65552,44,65588,60,65620,92,65632,104,65644,140,65680,156,65696,168,65708,192,65744,212,65752,268,65808,288,65828,300,65840,312,320};
static const unsigned milkLip233[] = {0,0,26,0,0,65540,32,65572,60,65600,68,65608,80,65620,120,65664,148,65688,168,65740,208,65752,224,65764,236,65780,260,65800,324,332};
static const unsigned milkLip234[] = {0,0,24,0,0,65540,12,65552,36,65576,44,65584,64,65604,76,65640,196,65740,216,65756,228,65780,276,65816,296,65836,332,340};
static const unsigned milkLip235[] = {0,0,22,0,0,65544,40,65580,64,65604,76,65616,104,65660,132,65672,184,65724,192,65736,212,65752,244,65784,284,288};
static const unsigned milkLip236[] = {0,0,36,0,0,65540,24,65564,48,65588,76,65632,188,65768,256,65796,292,65840,320,65864,332,65872,348,65904,376,65916,388,65928,400,65940,408,65948,424,65964,440,65980,476,66016,488,496};
static const unsigned milkLip237[] = {0,0,28,0,0,65544,28,65568,36,65592,68,65608,108,65648,148,65688,164,65744,224,65768,248,65804,360,65900,368,65912,380,65920,392,65932,420,428};
static const unsigned milkLip238[] = {0,0,16,0,0,65544,36,65576,108,65648,132,65672,148,65712,224,65764,248,65788,276,280};
static const unsigned milkLip239[] = {0,0,26,0,0,65540,24,65564,56,65596,76,65616,88,65632,108,65648,136,65676,172,65712,180,65720,196,65788,272,65816,324,65864,360,368};
static const unsigned milkLip240[] = {0,0,24,0,0,65540,64,65604,88,65628,104,65656,148,65688,172,65712,184,65724,220,65812,300,65840,312,65852,328,65872,404,412};
static const unsigned milkLip241[] = {0,0,22,0,0,65540,88,65628,100,65640,128,65712,224,65784,264,65804,280,65820,304,65844,328,65872,356,65896,372,384};
static const unsigned milkLip242[] = {0,0,24,0,0,65548,72,65612,88,65628,116,65684,156,65700,168,65708,180,65720,220,65780,248,65788,272,65812,284,65824,340,352};
static const unsigned milkLip243[] = {0,0,24,0,0,65540,12,65552,56,65596,116,65656,128,65668,136,65676,180,65732,224,65764,236,65776,268,65808,300,65840,352,360};
static const unsigned milkLip244[] = {0,0,28,0,0,65540,36,65576,56,65596,72,65616,104,65664,140,65680,168,65708,200,65776,272,65816,304,65844,324,65864,332,65872,352,65892,380,388};
static const unsigned milkLip245[] = {0,0,26,0,0,65544,84,65624,100,65640,116,65656,136,65680,152,65692,164,65760,232,65772,260,65800,304,65844,320,65860,328,65868,352,364};
static const unsigned milkLip246[] = {0,0,18,0,0,65540,24,65564,52,65592,80,65648,196,65736,252,65796,272,65812,280,65820,292,304};
static const unsigned milkLip247[] = {0,0,30,0,0,65540,16,65560,44,65584,56,65608,128,65672,148,65752,232,65784,264,65804,272,65812,312,65852,324,65876,368,65912,392,65936,408,65948,436,444};
static const unsigned milkLip248[] = {0,0,20,0,0,65544,28,65588,84,65624,164,65732,216,65756,256,65804,276,65816,288,65828,296,65840,336,344};
static const unsigned milkLip249[] = {0,0,16,0,0,65540,28,65568,64,65616,96,65636,124,65692,172,65712,268,65808,328,332};
static const unsigned milkLip250[] = {0,0,22,0,0,65544,32,65572,72,65612,92,65632,148,65688,176,65744,216,65756,244,65788,272,65812,280,65820,296,308};
static const unsigned milkLip251[] = {0,0,30,0,0,65540,32,65572,52,65592,68,65608,92,65652,144,65684,184,65724,220,65760,236,65800,284,65824,304,65844,320,65864,332,65872,344,65884,368,376};
static const unsigned milkLip252[] = {0,0,12,0,0,65544,44,65596,156,65696,176,65716,204,65744,240,248};
static const unsigned milkLip253[] = {0,0,18,0,0,65544,36,65576,148,65716,204,65752,220,65760,260,65812,304,65844,312,65852,332,344};
static const unsigned milkLip254[] = {0,0,30,0,0,65540,28,65568,48,65588,76,65616,92,65672,144,65684,168,65708,188,65728,196,65736,212,65752,252,65792,288,65828,296,65836,344,65884,356,364};
static const unsigned milkLip255[] = {0,0,20,0,0,65540,24,65572,56,65596,68,65608,76,65620,96,65652,148,65692,208,65748,244,65784,288,296};
static const unsigned milkLip256[] = {0,0,24,0,0,65544,16,65596,76,65616,112,65652,140,65680,156,65700,184,65728,208,65748,224,65792,292,65832,316,65856,380,388};
static const unsigned milkLip257[] = {0,0,22,0,0,65544,16,65556,48,65592,68,65608,88,65628,104,65648,128,65676,168,65712,208,65780,280,65820,340,352};
static const unsigned milkLip258[] = {0,0,32,0,0,65544,32,65572,64,65616,112,65652,120,65660,132,65672,148,65708,180,65720,192,65732,212,65752,232,65772,240,65780,248,65788,256,65796,292,65832,320,324};
static const unsigned milkLip259[] = {0,0,22,0,0,65544,28,65568,40,65580,52,65592,80,65620,104,65672,152,65692,172,65716,184,65728,244,65784,284,292};
static const unsigned milkLip260[] = {0,0,20,0,0,65540,56,65596,72,65612,84,65624,144,65684,156,65696,164,65708,180,65720,220,65760,252,256};
static const unsigned milkLip261[] = {0,0,24,0,0,65544,12,65556,32,65572,68,65624,104,65644,168,65732,204,65744,220,65760,264,65804,272,65812,288,65828,348,352};
static const unsigned milkLip262[] = {0,0,24,0,0,65540,12,65556,36,65576,68,65608,112,65688,172,65712,184,65724,212,65752,224,65776,284,65824,316,65856,344,348};
static const unsigned milkLip263[] = {0,0,26,0,0,65540,12,65552,24,65564,44,65584,60,65600,80,65620,92,65672,168,65708,200,65744,212,65772,256,65796,292,65832,348,352};
static const unsigned milkLip264[] = {0,0,30,0,0,65540,8,65548,32,65572,52,65596,64,65604,76,65648,128,65668,156,65696,188,65732,208,65748,220,65760,236,65776,252,65792,276,65816,308,316};
static const unsigned milkLip265[] = {0,0,26,0,0,65540,28,65568,80,65620,96,65636,112,65652,144,65704,176,65716,208,65748,224,65772,252,65792,260,65800,288,65828,316,324};
static const unsigned milkLip266[] = {0,0,18,0,0,65544,32,65580,64,65604,104,65696,172,65716,232,65772,268,65808,276,65816,292,300};
static const unsigned milkLip267[] = {0,0,26,0,0,65540,20,65560,36,65576,64,65612,128,65672,160,65744,248,65788,260,65800,268,65808,284,65824,320,65860,340,65880,412,424};
static const unsigned milkLip268[] = {0,0,24,0,0,65544,24,65588,56,65596,72,65612,88,65628,148,65688,168,65708,188,65732,248,65816,288,65832,312,65852,380,388};
static const unsigned milkLip269[] = {0,0,30,0,0,65540,48,65592,72,65612,92,65632,104,65644,156,65732,204,65744,220,65760,240,65780,252,65808,276,65816,292,65832,300,65840,320,65864,360,368};
static const unsigned milkLip270[] = {0,0,25,0,65536,40,65580,80,65624,104,65644,124,65664,176,65716,192,65732,200,65740,236,65812,308,65848,336,65876,356,65896,384,392};
static const unsigned milkLip271[] = {0,0,26,0,0,65544,32,65572,44,65608,76,65616,96,65636,144,65684,168,65708,200,65776,264,65804,292,65832,344,65884,368,65908,408,416};
static const unsigned milkLip272[] = {0,0,22,0,0,65544,24,65572,44,65584,72,65612,116,65660,136,65692,168,65708,176,65720,308,65848,332,65872,344,352};
static const unsigned milkLip273[] = {0,0,24,0,0,65540,20,65584,80,65620,132,65672,148,65700,200,65744,216,65756,224,65764,232,65772,252,65792,328,65868,344,352};
static const unsigned milkLip274[] = {0,0,12,0,0,65540,64,65604,112,65652,136,65684,188,65752,308,320};
static const unsigned milkLip275[] = {0,0,25,0,65536,4,65552,28,65568,40,65600,88,65628,148,65748,220,65760,264,65804,300,65840,328,65880,348,65888,356,65896,388,392};
static const unsigned milkLip276[] = {0,0,18,0,0,65540,20,65560,36,65576,72,65624,164,65732,208,65748,220,65760,248,65792,332,336};
static const unsigned milkLip277[] = {0,0,22,0,0,65540,12,65556,40,65580,92,65632,104,65644,132,65684,212,65752,232,65772,252,65792,268,65812,284,292};
static const unsigned milkLip278[] = {0,0,30,0,0,65544,44,65600,68,65608,76,65616,100,65640,116,65656,132,65672,156,65696,184,65728,212,65752,252,65824,292,65832,324,65864,332,65880,372,380};
static const unsigned milkLip279[] = {0,0,22,0,0,65544,64,65604,100,65660,136,65676,164,65704,180,65724,196,65736,204,65744,228,65768,240,65792,320,328};
static const unsigned milkLip280[] = {0,0,30,0,0,65544,40,65600,100,65640,168,65708,184,65756,252,65792,260,65800,288,65828,300,65840,316,65856,348,65888,396,65936,408,65948,424,65964,436,444};
static const unsigned milkLip281[] = {0,0,30,0,0,65544,44,65584,96,65656,132,65676,168,65708,180,65720,212,65792,272,65812,280,65820,320,65860,336,65876,372,65912,380,65920,388,65928,404,412};
static const unsigned milkLip282[] = {0,0,24,0,0,65544,24,65564,32,65572,76,65616,116,65656,148,65688,176,65740,212,65752,236,65776,252,65796,276,65816,296,304};
static const unsigned milkLip283[] = {0,0,24,0,0,65548,24,65568,36,65576,72,65612,100,65656,144,65684,208,65748,216,65756,248,65812,332,65872,348,65888,360,368};
static const unsigned milkLip284[] = {0,0,26,0,0,65540,28,65568,56,65596,92,65632,116,65660,132,65700,180,65720,192,65732,252,65808,300,65840,316,65856,336,65876,344,352};
static const unsigned milkLip285[] = {0,0,18,0,0,65544,32,65596,184,65724,192,65732,212,65792,296,65836,304,65844,416,65956,436,448};
static const unsigned milkLip286[] = {0,0,24,0,0,65544,28,65568,44,65584,68,65608,164,65704,176,65752,220,65760,236,65776,268,65808,292,65832,320,65860,336,344};
static const unsigned milkLip287[] = {0,0,28,0,0,65540,52,65592,60,65600,84,65624,104,65652,124,65668,136,65676,160,65700,168,65708,212,65792,272,65820,312,65852,324,65864,392,404};
static const unsigned milkLip288[] = {0,0,26,0,0,65540,44,65584,112,65652,140,65708,184,65724,200,65740,212,65752,240,65788,264,65804,272,65812,288,65832,308,65852,340,352};
static const unsigned milkLip289[] = {0,0,14,0,0,65540,48,65588,72,65612,124,65672,196,65736,232,65772,252,260};
static const unsigned milkLip290[] = {0,0,18,0,0,65544,28,65588,136,65676,156,65700,180,65720,188,65728,220,65760,240,65788,280,292};
static const unsigned milkLip291[] = {0,0,22,0,0,65540,16,65568,44,65584,68,65608,92,65632,124,65664,160,65720,236,65776,264,65804,296,65836,360,368};
static const unsigned milkLip292[] = {0,0,20,0,0,65540,20,65572,92,65632,128,65668,152,65712,216,65756,228,65768,252,65792,264,65804,288,296};
static const unsigned milkLip293[] = {0,0,36,0,0,65540,12,65552,24,65564,36,65580,60,65600,88,65664,140,65680,160,65700,176,65716,208,65748,228,65784,260,65800,272,65812,280,65820,292,65832,316,65856,328,65868,364,368};
static const unsigned milkLip294[] = {0,0,22,0,0,65540,24,65568,52,65592,60,65604,88,65628,104,65644,116,65656,148,65692,164,65704,176,65716,260,272};
static const unsigned milkLip295[] = {0,0,32,0,0,65540,28,65568,52,65592,68,65612,92,65632,112,65656,144,65724,212,65752,220,65760,244,65784,252,65792,280,65820,288,65828,308,65848,324,65868,368,376};
static const unsigned milkLip296[] = {0,0,26,0,0,65544,48,65600,88,65628,116,65656,156,65720,192,65732,220,65760,228,65768,244,65788,284,65824,292,65832,308,65848,332,344};
static const unsigned milkLip297[] = {0,0,22,0,0,65540,28,65568,44,65608,84,65624,96,65636,160,65700,188,65728,204,65744,228,65768,248,65792,300,304};
static const unsigned milkLip298[] = {0,0,28,0,0,65540,48,65588,108,65648,120,65660,140,65680,156,65744,220,65764,236,65776,288,65840,344,65884,356,65896,364,65912,384,65928,416,428};
static const unsigned milkLip299[] = {0,0,30,0,0,65540,48,65596,72,65616,92,65632,100,65640,116,65656,124,65664,140,65680,152,65692,160,65700,220,65784,284,65824,296,65844,324,65864,372,376};
static const unsigned milkLip300[] = {0,0,22,0,0,65540,16,65564,124,65664,156,65724,196,65736,204,65744,224,65764,252,65792,284,65824,304,65844,336,340};
static const unsigned milkLip301[] = {0,0,26,0,0,65540,36,65576,56,65596,100,65644,112,65652,132,65672,148,65712,188,65728,208,65764,284,65824,296,65836,312,65852,360,368};
static const unsigned milkLip302[] = {0,0,26,0,0,65540,12,65552,36,65576,52,65592,100,65644,124,65664,136,65676,156,65696,204,65768,272,65812,308,65848,316,65856,340,352};
static const unsigned milkLip303[] = {0,0,28,0,0,65540,12,65552,36,65576,56,65596,72,65612,88,65628,104,65644,148,65696,204,65768,236,65776,272,65812,284,65824,296,65840,328,336};
static const unsigned milkLip304[] = {0,0,20,0,0,65544,12,65556,36,65576,104,65664,132,65672,164,65704,196,65736,204,65744,244,65784,296,304};
static const unsigned milkLip305[] = {0,0,30,0,0,65540,12,65552,52,65596,84,65624,96,65640,132,65708,192,65736,208,65748,220,65760,236,65776,248,65788,264,65804,276,65816,284,65828,368,376};
static const unsigned milkLip306[] = {0,0,26,0,0,65540,32,65572,64,65604,88,65628,132,65672,160,65700,172,65720,204,65744,236,65776,260,65836,328,65868,380,65924,404,412};
static const unsigned milkLip307[] = {0,0,20,0,0,65540,24,65564,36,65584,144,65684,160,65732,204,65744,228,65768,300,65840,328,65868,344,352};
static const unsigned milkLip308[] = {0,0,20,0,0,65540,24,65564,56,65600,72,65612,104,65656,152,65692,188,65728,228,65788,284,65832,348,356};
static const unsigned milkLip309[] = {0,0,18,0,0,65540,24,65564,36,65584,60,65600,160,65704,176,65716,192,65752,284,65828,300,308};
static const unsigned milkLip310[] = {0,0,32,0,0,65540,24,65564,36,65576,96,65636,112,65652,128,65672,148,65688,160,65700,168,65708,184,65744,212,65756,228,65768,256,65796,280,65820,288,65832,324,332};
static const unsigned milkLip311[] = {0,0,26,0,0,65540,60,65600,76,65616,100,65640,108,65648,120,65660,132,65692,168,65708,192,65732,204,65752,220,65760,232,65788,308,316};
static const unsigned milkLip312[] = {0,0,28,0,0,65540,24,65568,72,65612,112,65652,132,65672,140,65684,156,65696,172,65712,216,65780,268,65808,284,65824,304,65856,324,65864,380,388};
static const unsigned milkLip313[] = {0,0,28,0,0,65540,24,65568,40,65584,72,65612,116,65656,148,65688,180,65720,192,65760,232,65772,248,65788,256,65796,276,65828,336,65876,372,380};
static const unsigned milkLip314[] = {0,0,32,0,0,65540,24,65564,32,65572,84,65624,92,65632,120,65688,172,65712,192,65732,200,65740,208,65748,228,65768,260,65808,288,65828,304,65844,316,65856,360,368};
static const unsigned milkLip315[] = {0,0,26,0,0,65544,28,65568,36,65576,120,65660,132,65676,148,65688,184,65724,220,65788,272,65816,288,65828,308,65848,388,65928,404,412};
static const unsigned milkLip316[] = {0,0,20,0,0,65544,40,65584,124,65664,140,65680,156,65724,248,65788,268,65808,280,65824,320,65860,332,340};
static const unsigned milkLip317[] = {0,0,32,0,0,65544,28,65568,72,65612,92,65632,108,65648,128,65688,160,65700,180,65736,224,65764,252,65792,260,65800,272,65812,296,65836,312,65852,324,65864,360,368};
static const unsigned milkLip318[] = {0,0,24,0,0,65540,24,65564,36,65576,72,65612,88,65628,128,65672,148,65688,176,65716,188,65728,204,65744,220,65772,300,312};
static const unsigned milkLip319[] = {0,0,10,0,0,65544,116,65676,180,65720,196,65736,220,232};
static const unsigned milkLip320[] = {0,0,28,0,0,65544,32,65572,56,65596,92,65632,132,65676,148,65716,192,65732,268,65808,288,65828,304,65844,316,65872,348,65888,364,65904,384,392};
static const unsigned milkLip321[] = {0,0,18,0,0,65544,44,65592,148,65688,164,65728,208,65748,260,65800,280,65820,292,65832,332,344};
static const unsigned milkLip322[] = {0,0,26,0,0,65544,20,65564,40,65584,96,65636,108,65680,192,65732,232,65772,244,65800,280,65820,304,65844,316,65856,344,65884,368,380};
static const unsigned milkLip323[] = {0,0,21,0,65536,12,65552,76,65616,92,65648,140,65680,192,65732,248,65788,264,65832,304,65844,320,65860,368,380};
static const unsigned milkLip324[] = {0,0,16,0,0,65544,20,65560,48,65600,84,65624,140,65704,224,65764,248,65792,296,304};
static const unsigned milkLip325[] = {0,0,20,0,0,65540,24,65564,48,65592,64,65604,80,65620,168,65728,196,65736,212,65752,248,65788,288,296};
static const unsigned milkLip326[] = {0,0,20,0,0,65544,100,65656,136,65676,144,65684,172,65712,196,65752,244,65784,252,65792,268,65808,312,316};
static const unsigned milkLip327[] = {0,0,24,0,0,65544,20,65564,68,65624,144,65684,180,65768,260,65800,280,65824,316,65856,336,65884,356,65896,364,65904,380,388};
static const unsigned milkLip328[] = {0,0,22,0,0,65544,48,65588,84,65624,136,65716,204,65744,220,65764,248,65800,268,65808,320,65860,340,65880,380,388};
static const unsigned milkLip329[] = {0,0,34,0,0,65540,24,65564,36,65592,76,65616,88,65632,120,65664,156,65696,180,65748,240,65780,252,65792,264,65804,284,65824,296,65836,340,65880,352,65896,392,65932,412,420};
static const unsigned * __ptr32 __uptr const milkLips[] = {
milkLip0,
milkLip1,
milkLip2,
milkLip3,
milkLip4,
milkLip5,
milkLip6,
milkLip7,
milkLip8,
milkLip9,
milkLip10,
milkLip11,
milkLip12,
milkLip13,
milkLip14,
milkLip15,
milkLip16,
milkLip17,
milkLip18,
milkLip19,
milkLip20,
milkLip21,
milkLip22,
milkLip23,
milkLip24,
milkLip25,
milkLip26,
milkLip27,
milkLip28,
milkLip29,
milkLip30,
milkLip31,
milkLip32,
milkLip33,
milkLip34,
milkLip35,
milkLip36,
milkLip37,
milkLip38,
milkLip39,
milkLip40,
milkLip41,
milkLip42,
milkLip43,
milkLip44,
milkLip45,
milkLip46,
milkLip47,
milkLip48,
milkLip49,
milkLip50,
milkLip51,
milkLip52,
milkLip53,
milkLip54,
milkLip55,
milkLip56,
milkLip57,
milkLip58,
milkLip59,
milkLip60,
milkLip61,
milkLip62,
milkLip63,
milkLip64,
milkLip65,
milkLip66,
milkLip67,
milkLip68,
milkLip69,
milkLip70,
milkLip71,
milkLip72,
milkLip73,
milkLip74,
milkLip75,
milkLip76,
milkLip77,
milkLip78,
milkLip79,
milkLip80,
milkLip81,
milkLip82,
milkLip83,
milkLip84,
milkLip85,
milkLip86,
milkLip87,
milkLip88,
milkLip89,
milkLip90,
milkLip91,
milkLip92,
milkLip93,
milkLip94,
milkLip95,
milkLip96,
milkLip97,
milkLip98,
milkLip99,
milkLip100,
milkLip101,
milkLip102,
milkLip103,
milkLip104,
milkLip105,
milkLip106,
milkLip107,
milkLip108,
milkLip109,
milkLip110,
milkLip111,
milkLip112,
milkLip113,
milkLip114,
milkLip115,
milkLip116,
milkLip117,
milkLip118,
milkLip119,
milkLip120,
milkLip121,
milkLip122,
milkLip123,
milkLip124,
milkLip125,
milkLip126,
milkLip127,
milkLip128,
milkLip129,
milkLip130,
milkLip131,
milkLip132,
milkLip133,
milkLip134,
milkLip135,
milkLip136,
milkLip137,
milkLip138,
milkLip139,
milkLip140,
milkLip141,
milkLip142,
milkLip143,
milkLip144,
milkLip145,
milkLip146,
milkLip147,
milkLip148,
milkLip149,
milkLip150,
milkLip151,
milkLip152,
milkLip153,
milkLip154,
milkLip155,
milkLip156,
milkLip157,
milkLip158,
milkLip159,
milkLip160,
milkLip161,
0,
milkLip163,
milkLip164,
milkLip165,
milkLip166,
milkLip167,
milkLip168,
milkLip169,
milkLip170,
milkLip171,
milkLip172,
milkLip173,
milkLip174,
milkLip175,
milkLip176,
milkLip177,
milkLip178,
milkLip179,
milkLip180,
milkLip181,
milkLip182,
milkLip183,
milkLip184,
milkLip185,
milkLip186,
milkLip187,
milkLip188,
milkLip189,
milkLip190,
milkLip191,
milkLip192,
milkLip193,
milkLip194,
milkLip195,
milkLip196,
milkLip197,
milkLip198,
milkLip199,
milkLip200,
milkLip201,
milkLip202,
milkLip203,
milkLip204,
milkLip205,
milkLip206,
milkLip207,
milkLip208,
milkLip209,
milkLip210,
milkLip211,
milkLip212,
milkLip213,
milkLip214,
milkLip215,
milkLip216,
milkLip217,
milkLip218,
milkLip219,
milkLip220,
milkLip221,
milkLip222,
milkLip223,
milkLip224,
milkLip225,
milkLip226,
milkLip227,
milkLip228,
milkLip229,
milkLip230,
milkLip231,
milkLip232,
milkLip233,
milkLip234,
milkLip235,
milkLip236,
milkLip237,
milkLip238,
milkLip239,
milkLip240,
milkLip241,
milkLip242,
milkLip243,
milkLip244,
milkLip245,
milkLip246,
milkLip247,
milkLip248,
milkLip249,
milkLip250,
milkLip251,
milkLip252,
milkLip253,
milkLip254,
milkLip255,
milkLip256,
milkLip257,
milkLip258,
milkLip259,
milkLip260,
milkLip261,
milkLip262,
milkLip263,
milkLip264,
milkLip265,
milkLip266,
milkLip267,
milkLip268,
milkLip269,
milkLip270,
milkLip271,
milkLip272,
milkLip273,
milkLip274,
milkLip275,
milkLip276,
milkLip277,
milkLip278,
milkLip279,
milkLip280,
milkLip281,
milkLip282,
milkLip283,
milkLip284,
milkLip285,
milkLip286,
milkLip287,
milkLip288,
milkLip289,
milkLip290,
milkLip291,
milkLip292,
milkLip293,
milkLip294,
milkLip295,
milkLip296,
milkLip297,
milkLip298,
milkLip299,
milkLip300,
milkLip301,
milkLip302,
milkLip303,
milkLip304,
milkLip305,
milkLip306,
milkLip307,
milkLip308,
milkLip309,
milkLip310,
milkLip311,
milkLip312,
milkLip313,
milkLip314,
milkLip315,
milkLip316,
milkLip317,
milkLip318,
milkLip319,
milkLip320,
milkLip321,
milkLip322,
milkLip323,
milkLip324,
milkLip325,
milkLip326,
milkLip327,
milkLip328,
milkLip329
};
# 970 "/tmp/bt3-milk-roster-20261207/src/menu/menu_h_b.c" 2
extern void LipSync_Start(u8 *);

static void Port_ReferenceMilk(int id) {
    char filename[32];
    if (id < 0 || id >= (int)(sizeof(milkLips)/sizeof(milkLips[0])) || !milkLips[id]) return;
    sprintf(filename, "MILK/%03d.ADX", id);
    Adx_PlayFilePaused(MILK_VOICE_CHANNEL, filename, 0x80, 0);
    LipSync_Start((u8 * __ptr32 __uptr )milkLips[id]);
    Voice_Resume(0);
}

void Port_ReferenceAction(int action, int chara) {
    sPortRefComment[0]=0;
    sPortRefLine=-1;
    Port_RefText();
    sPortRefIdle=0;
    sPortRefMode=action;
    Voice_StopWithLip();
    if (action==1) ({ __auto_type __r2l5 = (Rand_Range(2)); __auto_type __r2l6 = (chara); Voice_PlayChara(0, __r2l6, __r2l5); });
    else if (action==4) Port_ReferenceMilk(chara);
}

void Port_ReferenceTick(void) {
    LipSync_Update();
    if (sPortRefMode!=4 && Voice_GetStat(0)==5 && ++sPortRefIdle>720) {
        sPortRefIdle=0;
        Port_ReferenceSay(2+Rand_Range(7));
    }
    ({ __auto_type __r2l7 = (Voice_GetStat(0)!=5 && LipSync_IsOpen()); __auto_type __r2l8 = (sPortRefMode); Port_RosterReferenceState(__r2l8, __r2l7, 0); });
}
void Port_ReferenceEnd(void){Voice_StopWithLip();CharRef_Term();if(sPortRefOwn){Heap_Free(gMenuArc9);gMenuArc9=((void* __ptr32 __uptr )0);}sPortRefEntry=-1;}
