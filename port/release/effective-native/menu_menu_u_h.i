# 1 "/src/src/menu/menu_u_h.c"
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
# 1 "/src/src/menu/menu_u_h.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_u_h.c" 2
# 1 "include/menu/menu_u.h" 1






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

extern u32 Rand_Range_menuA(u32 n);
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
# 8 "include/menu/menu_u.h" 2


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
# 11 "include/menu/menu_u.h" 2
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
# 12 "include/menu/menu_u.h" 2
extern s32 Snd_PlaySe(u32 mask, s32 id);

extern s32 Rand_Range(s32 n);


typedef struct USimDay {
                u8 unk0[0x20];
                MFlash flash[7];
                u8 unk154[0x3FC];
                s32 flags;
                s32 unk554;
                s32 cur[13];
                s32 timer;
                s32 state;
                s32 prevState;
                s32 unk598[2];
                s32 msgLine;
                s32 menuText;
                s32 bgm;
                s32 unk5AC;
                s32 day;
                s32 preview[5];
                u8 unk5C8[0x59C];
                s32 event;
                s32 seq;
                s32 seqTimer;
                s32 lastEvent;
                s32 repeat;
                s32 faceA;
                s32 faceB;
                s32 rank[3];
                s32 unkB8C;
} USimDay;


typedef struct USimTrain {
               s32 param;
               s32 speed;
               s32 points;
               s32 gain;
               s32 loss;
               s32 turn;
} USimTrain;

extern USimTrain gSimTrain1[5];
extern USimTrain gSimTrain2[5];

extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void StreamSe_Stop(s32 se);
extern void Bgm_Stop(void);
extern void SimDay_PlayBgm(void);


extern s32 gSimRockX;
extern s32 gSimRockSpeed;
extern s32 gSimRockLeft;
extern s32 gSimRockHits;
extern u8 gSimRockFlags;
extern s32 gSimRockRank;


extern s32 gSimPopoTarget;
extern s32 gSimPopoState;
extern s32 gSimPopoDx;
extern s32 gSimPopoDy;
extern s32 gSimPopoSpeed;
extern s32 gSimPopoA;
extern s32 gSimPopoB;
extern s32 gSimPopoCount;
extern s32 gSimPopoWon;
extern s32 gSimPopoRank;

extern s32 SimDay_CountItems2(void);
extern void SimDay_TakeItem(void);

s32 SimPopo_Swap(USimDay *day, s32 a, s32 b);
void SimPopo_CursorOn(USimDay *day);
void SimPopo_CursorOff(USimDay *day);

extern void SimDay_AddChange(s32 stat, s32 amount);
extern s32 SimDay_GetStat(s32 stat, s32 preview);
extern void SimDay_GiveItem(void);
extern void SimDay_Cmd(s32 cmd);





extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetRect(MTextBox *box, s32 x0, s32 x1, s32 y0, s32 y1);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void Flash_ClipSetScale(MFlash *flash, MFlashRef *ref, f32 x, f32 y);
extern void Flash_ClipSetCallbackA(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Flash_ClipSetCallbackB(MFlash *flash, MFlashRef *ref, void *fn, void *arg);
extern void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
extern s32 ChrTbl_GetMaxExp(s32 chara);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void PassWin_Term(void);
extern void PassWin_Draw(void);
extern void PassWin_Init(void *pack);
extern void ItemHelp_Init(u32 *pack);
extern void Dialog_SetLayout(s32 layout);


typedef struct UItemEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[0x10];
               s32 flags;
               u8 unk18[0x10];
} UItemEntry;

extern s32 ItemTbl_GetClass(s32 item, UItemEntry *table);


typedef struct UChrCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} UChrCell;

extern void ChrGrid_Build(s32 *outCount, UChrCell *out, s32 *inCount, UChrCell *in, s32 *customCount,
                          UChrCell *custom);
extern s32 ChrGrid_IsSelectable(UChrCell *cells, s32 index);


typedef struct UChrGridList {
               s32 count;
               s32 unk4[3];
               UChrCell cell[1];
} UChrGridList;


typedef struct UPick {
               s32 col;
               s32 row;
               s32 unk8[10];
} UPick;

typedef struct UProgress {
                u8 unk0[0x14];
                s32 flags;
                u8 unk18[0x428];
                UPick pick;
} UProgress;




typedef struct UEvoZSide {
               UPick pick;
               s32 chip[7];
               s32 prevChip[7];
               s32 flags;
               s32 chara;
               s32 mask;
} UEvoZSide;





typedef struct UEvoZList {
                          s32 cur[4];
                          s32 tab;
                          s32 rows;
                          f32 rowsF;
                          s32 extra;
                          s32 count[4];
                          s32 ids[4][350];
                          s32 top[4];
                          s32 bottom[4];
} UEvoZList;




typedef struct UEvoZ {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr faceFile;
                 MTexRes * __ptr32 __uptr faceRes;
                 void * __ptr32 __uptr chipFile;
                 MTexRes * __ptr32 __uptr chipRes;
                 u32 * __ptr32 __uptr chipPack;
                 void * __ptr32 __uptr dialogText;
                 void * __ptr32 __uptr text[3];
                 MFlash flash[3];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr tex0[43];
                 u8 * __ptr32 __uptr tex1[25];
                 u8 * __ptr32 __uptr tex2[26];
                 s32 flags;
                 s32 unk230[2];
                 s32 setCur;
                 s32 slot;
                 s32 unk240;
                 s32 zpDigit;
                 s32 unk248[2];
                 s32 action;
                 s32 unk254[2];
                 s32 leaveTimer;
                 s32 state;
                 s32 faceState;
                 s32 listOpen;
                 s32 helpItem;
                 s32 pay;
                 s32 set;
                 s32 unk278;
                 s32 curItem;
                 s32 used;
                 s32 dialogState;
                 s32 unk288[6];
                 UEvoZSide sideRec;
                 UEvoZSide * __ptr32 __uptr side;
                 s32 gridCount;
                 UChrCell * __ptr32 __uptr grid;
                 s32 cellCount;
                 UChrCell cells[165];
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
                 UEvoZList list;
                 UItemEntry * __ptr32 __uptr items;
                 MTextBox box[18];
                 s32 seTimer;
} UEvoZ;
# 260 "include/menu/menu_u.h"
typedef struct USaveCustom {
               u16 set[3][8];
               s32 exp;
               u16 level;
               u16 unk36;
} USaveCustom;

typedef struct USave {
                 u8 unk0[0x1808];
                 USaveCustom custom[97];
                 u8 unk2D40[0x188];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
} USave;

extern USave * __ptr32 __uptr gSaveData;

extern UEvoZ * __ptr32 __uptr gEvoZ;


void EvoZ_Load(UEvoZ *ez, s32 section);


extern void EvoZ_Input(UEvoZ *ez, s32 *result);
extern void EvoZ_UpdateDialog(UEvoZ *ez);
extern void EvoZ_ToggleList(UEvoZ *ez);
extern s32 EvoZ_GetLevelExp(UEvoZ *ez, s32 chara, s32 cell);
extern void EvoZ_RefreshStatus(UEvoZ *ez);
extern void EvoZ_SetRowChips(UEvoZ *ez);
extern void EvoZ_UpdateFace(UEvoZ *ez);
extern s32 EvoZ_CanEquip(UEvoZ *ez, s32 item);

void EvoZ_Init(s32 section);
void EvoZ_Term(void);
void EvoZ_Draw(void);
void EvoZ_Update(void);
s32 EvoZ_Run(s32 section);
void EvoZ_SetListScissor(void);
void EvoZ_ResetScissor(void);
void EvoZ_Refresh(UEvoZ *ez);
# 3 "/src/src/menu/menu_u_h.c" 2








void EvoZ_SetListScissor(void) {
    Sprite_SetScissor(0, 0x200, 0xC6, 0x19C);
}


void EvoZ_ResetScissor(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void EvoZ_Refresh(UEvoZ *ez) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char sub[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 j;

    flash = &ez->flash[0];
    if (ez->side->flags & 2) {
        ez->faceAlpha += 0x999999p-27f;
        if (ez->faceAlpha >= 0x800000p-23f) {
            ez->faceAlpha = 0x800000p-23f;
        }
    } else {
        ez->faceAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, 0, "mc_single_chara_l", &ref);
    Flash_ClipSetAlpha(flash, &ref, ez->faceAlpha);
    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, ez->side->chara, &ez->box[0]);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, ez->side->chara, &ez->box[1]);


    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 32;
        uv.x1 = 0x100;
        uv.y1 = i * 32 + 32;
        sprintf(name, "menu_plate_%d", i + 1);
        if (i == 2) {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetColor(flash, &ref, ez->nextExp == 0 ? 0xccccccp-25f : 0x800000p-23f);
        }
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }


    for (i = 0; i < 2; i++) {
        uv.x0 = i * 32;
        uv.y0 = 0;
        uv.x1 = i * 32 + 32;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, "mc_select_plate", i != 0 ? "mc_yajirusi_right" : "mc_yajirusi_left", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        uv.x0 = 0;
        uv.y0 = ez->setCur * 32;
        uv.x1 = 0x200;
        uv.y1 = ez->setCur * 32 + 32;
        Flash_FindLabel(flash, "mc_select_plate", i != 0 ? "mc_select_text_off" : "mc_select_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }


    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x100;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_text_power_2", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    sprintf(name, "mc_num_zp_%d", ez->zpDigit);
    for (i = 0; i < 2; i++) {
        uv.x0 = i * 32;
        uv.y0 = 0x20;
        uv.x1 = i * 32 + 32;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, name, i != 0 ? "mc_yajirusi_num_dwn" : "mc_yajirusi_num_up", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    Num_DrawChild(flash, "mc_num_zp_%d", "mc_num_use_zp", 0, 5, ez->pay, 0x20, 0x20, 1, 1);
    Num_DrawChild(flash, "mc_status_base_1", "mc_pay_num_%d", 0, 7, gSaveData->money, 0x20, 0x20, 0, 0);


    Flash_FindLabel(flash, 0, "mc_status_attribute", &ref);
    Flash_ClipSetTex(flash, &ref, ez->kind);
    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_status_ability_base1_%d", i + 1);
        uv.x0 = 0;
        uv.y0 = i * 20 + 20;
        uv.x1 = 0x80;
        uv.y1 = i * 20 + 40;
        Flash_FindLabel(flash, name, "mc_text_ability_1", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        for (j = 0; j < 3; j++) {
            sprintf(sub, "mc_status_ability_plus_%d", j + 1);
            Flash_FindLabel(flash, name, sub, &ref);
            if (j < ez->bonus[i + 1]) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            sprintf(sub, "mc_status_ability_minus_%d", j + 1);
            Flash_FindLabel(flash, name, sub, &ref);
            if (ez->bonus[i + 1] < -j) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
    }
    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x80;
    uv.y1 = 0x14;
    Flash_FindLabel(flash, "mc_status_ability_base2_1", "mc_text_ability_2", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 7; i++) {
        sprintf(sub, "mc_status_ability_plus_%d", i + 4);
        Flash_FindLabel(flash, "mc_status_ability_base2_1", sub, &ref);
        if (i < ez->bonus[0]) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }


    uv.x0 = ez->capacity % 4 * 64;
    uv.y0 = ez->capacity / 4 * 64;
    uv.x1 = ez->capacity % 4 * 64 + 64;
    uv.y1 = ez->capacity / 4 * 64 + 64;
    Flash_FindLabel(flash, 0, "mc_ability_limit_big_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, "mc_ability_limit_up", "mc_ability_limit_big_num_1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = ez->fits % 4 * 32;
    uv.y0 = ez->fits / 4 * 32;
    uv.x1 = ez->fits % 4 * 32 + 32;
    uv.y1 = ez->fits / 4 * 32 + 32;
    Flash_FindLabel(flash, 0, "mc_ability_limit_s_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, "mc_ability_limit_up", "mc_ability_limit_s_num_1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);


    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_text_power_1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Num_DrawChild(flash, "mc_status_power_base", "mc_exp_num_%d", 0, 7, ez->exp, 0x20, 0x20, ez->nextExp != 0 ? 0 : 2,
                  0);
    Num_DrawChild(flash, "mc_status_power_base", "mc_next_num_%d", 0, 7, ez->nextExp, 0x20, 0x20,
                  ez->nextExp != 0 ? 0 : 2, 0);
    Flash_FindLabel(flash, 0, "mc_exp_bar_point", &ref);
    Flash_ClipSetScale(flash, &ref, ez->nextExp != 0 ? ez->expBar : 0xd51eb8p-21f, 0x800000p-23f);


    flash = &ez->flash[2];
    for (i = 0; i < 2; i++) {
        uv.x0 = i * 32;
        uv.y0 = 0;
        uv.x1 = i * 32 + 32;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, "mc_custom_yajirusi", i != 0 ? "mc_yajirusi_right" : "mc_yajirusi_left", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.x0 = 0;
    uv.y0 = ez->action * 64;
    uv.x1 = 0x100;
    uv.y1 = ez->action * 64 + 64;
    Flash_FindLabel(flash, "mc_custom_yajirusi", "mc_text_custm", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = ez->capacity % 4 * 32;
    uv.y0 = ez->capacity / 4 * 32;
    uv.x1 = ez->capacity % 4 * 32 + 32;
    uv.y1 = ez->capacity / 4 * 32 + 32;
    Flash_FindLabel(flash, 0, "mc_ability_limit_s_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    uv.x0 = ez->fits % 4 * 64;
    uv.y0 = ez->fits / 4 * 64;
    uv.x1 = ez->fits % 4 * 64 + 64;
    uv.y1 = ez->fits / 4 * 64 + 64;
    Flash_FindLabel(flash, 0, "mc_ability_limit_big_num", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);

    if (ez->listOpen == 0) {

        for (i = 0; i < 8; i++) {
            sprintf(name, "mc_list_plate_%d", i + 1);
            Flash_FindLabel(flash, name, "mc_font_new", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            if (i < ez->used || i == 7) {
                if (gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] != 0) {
                    Flash_ClipSetTex(flash, &ref, 4);
                } else {
                    Flash_ClipSetTex(flash, &ref, 5);
                }
            } else {
                Flash_ClipSetTex(flash, &ref, 7);
            }
            Flash_FindLabel(flash, name, "mc_list_plate_on", &ref);
            if (gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] != 0) {
                Flash_ClipSetTex(flash, &ref, 0);
            } else {
                Flash_ClipSetTex(flash, &ref, 1);
            }
            Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
            if (ez->action == 3 || ez->slot == i) {
                uv.x0 = ez->action * 64;
                uv.y0 = 0;
                uv.x1 = ez->action * 64 + 64;
                uv.y1 = 0x40;
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
            if (gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] != 0 && ez->items[gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] - 1].slots != 0) {
                uv.x0 = ez->items[gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] - 1].slots * 32 - 32;
                uv.y0 = ItemTbl_GetClass(gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] - 1, ez->items) * 42;
                uv.x1 = uv.x0 + 32;
                uv.y1 = uv.y0 + 42;
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
            if (gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] != 0) {
                uv.x0 = ez->items[gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] - 1].type * 64;
                uv.y0 = 0;
                uv.x1 = uv.x0 + 64;
                uv.y1 = 0x40;
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
            if (gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] != 0) {
                TextBox_AttachLine(flash, &ref, 0, 0, gSaveData->custom[ez->side->pick.col + ez->side->pick.row * 7].set[ez->set][i] - 1, &ez->box[10 + i]);
            } else {
                TextBox_AttachLine(flash, &ref, 0, 0, -1, &ez->box[10 + i]);
            }
        }
    } else {

        sprintf(name, "mc_list_plate_%d", 1);
        Flash_FindLabel(flash, name, "mc_font_new", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
        Flash_ClipSetTex(flash, &ref, 4);
        Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
        if (ez->curItem != 0) {
            Flash_ClipSetTex(flash, &ref, 4);
        } else {
            Flash_ClipSetTex(flash, &ref, 5);
        }
        Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
        if (ez->curItem != 0 && ez->items[ez->curItem - 1].slots != 0) {
            uv.x0 = ez->items[ez->curItem - 1].slots * 32 - 32;
            uv.y0 = ItemTbl_GetClass(ez->curItem - 1, ez->items) * 42;
            uv.x1 = uv.x0 + 32;
            uv.y1 = uv.y0 + 42;
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
        if (ez->curItem != 0) {
            uv.x0 = ez->items[ez->curItem - 1].type * 64;
            uv.y0 = 0;
            uv.x1 = uv.x0 + 64;
            uv.y1 = 0x40;
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
        if (ez->curItem != 0) {
            TextBox_AttachLine(flash, &ref, 0, 0, ez->curItem - 1, &ez->box[2]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, 0, -1, &ez->box[2]);
        }
        for (i = 0; i < 6; i++) {
            sprintf(name, "mc_list_plate_%d", i + 2);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 0x400, 1);
            if (i == 0 || i == ez->list.rows - 1) {
                Flash_ClipSetCallbackA(flash, &ref, EvoZ_SetListScissor, 0);
                Flash_ClipSetCallbackB(flash, &ref, EvoZ_ResetScissor, 0);
            }
            if (EvoZ_CanEquip(ez, ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]) || !(gSaveData->item[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]] & 1)) {
                Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
            } else {
                Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
            }
            Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
            if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]] & 1) {
                Flash_ClipSetTex(flash, &ref, 2);
            } else {
                Flash_ClipSetTex(flash, &ref, 6);
            }
            Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
            uv.x0 = ez->items[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]].type * 64;
            uv.y0 = 0;
            uv.x1 = uv.x0 + 64;
            uv.y1 = 0x40;
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
            if (ez->items[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]].slots != 0 && (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]] & 1)) {
                uv.x0 = ez->items[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]].slots * 32 - 32;
                uv.y0 = ItemTbl_GetClass(ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i], ez->items) * 42;
                uv.x1 = uv.x0 + 32;
                uv.y1 = uv.y0 + 42;
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, name, "mc_font_new", &ref);
            if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]] & 2) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
            if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i]] & 1) {
                TextBox_AttachLine(flash, &ref, 0, 0, ez->list.ids[ez->list.tab][ez->list.top[ez->list.tab] + i], &ez->box[3 + i]);
            } else {
                TextBox_AttachLine(flash, &ref, 0, 0, 350, &ez->box[3 + i]);
            }
        }
        sprintf(name, "mc_list_plate_%d", 8);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x400, 1);
        Flash_ClipSetCallbackA(flash, &ref, EvoZ_SetListScissor, 0);
        Flash_ClipSetCallbackB(flash, &ref, EvoZ_ResetScissor, 0);
        if (EvoZ_CanEquip(ez, ez->list.ids[ez->list.tab][ez->list.extra]) || !(gSaveData->item[ez->list.ids[ez->list.tab][ez->list.extra]] & 1)) {
            Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
        } else {
            Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
        }
        Flash_FindLabel(flash, name, "mc_icon_custom", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
        Flash_FindLabel(flash, name, "mc_list_plate_off", &ref);
        if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.extra]] & 1) {
            Flash_ClipSetTex(flash, &ref, 2);
        } else {
            Flash_ClipSetTex(flash, &ref, 6);
        }
        Flash_FindLabel(flash, name, "mc_icon_item_potara", &ref);
        uv.x0 = ez->items[ez->list.ids[ez->list.tab][ez->list.extra]].type * 64;
        uv.y0 = 0;
        uv.x1 = uv.x0 + 64;
        uv.y1 = 0x40;
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_FindLabel(flash, name, "mc_icon_item_cost", &ref);
        if (ez->items[ez->list.ids[ez->list.tab][ez->list.extra]].slots != 0 && (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.extra]] & 1)) {
            uv.x0 = ez->items[ez->list.ids[ez->list.tab][ez->list.extra]].slots * 32 - 32;
            uv.y0 = ItemTbl_GetClass(ez->list.ids[ez->list.tab][ez->list.extra], ez->items) * 42;
            uv.x1 = uv.x0 + 32;
            uv.y1 = uv.y0 + 42;
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_font_new", &ref);
        if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.extra]] & 2) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
        if (gSaveData->item[ez->list.ids[ez->list.tab][ez->list.extra]] & 1) {
            TextBox_AttachLine(flash, &ref, 0, 0, ez->list.ids[ez->list.tab][ez->list.extra], &ez->box[9]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, 0, 350, &ez->box[9]);
        }


        for (i = 0; i < 4; i++) {
            uv.x0 = i * 64;
            uv.y0 = 0;
            uv.x1 = i * 64 + 64;
            uv.y1 = 0x40;
            sprintf(name, "mc_tab_btn_%d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            if (ez->list.tab == 3) {
                if (i == 3) {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                } else {
                    Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
                }
            } else {
                if (i != 3) {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                } else {
                    Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
                }
            }
            Flash_FindLabel(flash, name, "mc_icon_tab_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_icon_tab_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_font_new_tab", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
        uv.x0 = 0;
        uv.y0 = ez->list.tab * 32;
        uv.x1 = 0x100;
        uv.y1 = ez->list.tab * 32 + 32;
        Flash_FindLabel(flash, 0, "mc_tab_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        for (i = 0; i < 2; i++) {
            uv.x0 = i * 32;
            uv.y0 = 0x20;
            uv.x1 = i * 32 + 32;
            uv.y1 = 0x40;
            Flash_FindLabel(flash, "mc_menu_yajirusi", i != 0 ? "mc_menu_yajirusi_down" : "mc_menu_yajirusi_up", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if (i == 0) {
                Flash_ClipSetFlags(flash, &ref, 2, ez->list.top[ez->list.tab] != 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, ez->list.bottom[ez->list.tab] != ez->list.count[ez->list.tab] - 1);
            }
        }
        {
            f32 scale = (f32)ez->list.rows / (f32)ez->list.count[ez->list.tab] * ez->list.rowsF;
            s32 y = ez->list.rowsF * 0x800000p-18f * (f32)ez->list.top[ez->list.tab] / (f32)ez->list.count[ez->list.tab];

            Flash_FindLabel(flash, 0, "mc_scroll_bar_point", &ref);
            Flash_ClipSetScale(flash, &ref, 0x800000p-23f, scale);
            Flash_ClipSetOffset(flash, &ref, 0, y);
        }
        if (ez->list.rows >= ez->list.count[ez->list.tab]) {
            Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
        } else {
            Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
        }
    }


    if (!(ez->flags & 0x100)) {
        flash = &ez->flash[1];
        uv.x0 = 0;
        uv.y0 = 0;
        uv.x1 = 0x40;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, 0, "mc_plate_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (ez->rows >= 2) {
            for (i = 0; i < 2; i++) {
                char * __ptr32 __uptr arrow;

                uv.x0 = i * 32;
                uv.y0 = 0x20;
                uv.x1 = i * 32 + 32;
                uv.y1 = 0x40;
                if (i != 0) {
                    arrow = "mc_yajirusi_down";
                } else {
                    arrow = "mc_yajirusi_up";
                }
                Flash_FindLabel(flash, arrow, i != 0 ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, 0, arrow, &ref);
            }
        } else {
            for (i = 0; i < 2; i++) {
                Flash_FindLabel(flash, 0, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
        Flash_FindLabel(flash, 0, "mc_chara_mask", &ref);
        if (ez->side->mask != 0) {
            Flash_ClipSetFlags(flash, &ref, 0x102, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 0x102, 0);
        }
        for (i = 0; i < 14; i++) {
            sprintf(name, "mc_chara_chip_%03d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 0x80, (u8)ez->side->mask);
        }
    }
}
# 537 "/src/src/menu/menu_u_h.c"
void EvoZ_Load(UEvoZ *ez, s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    ez->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc7) + ((((u32 * __ptr32 __uptr )(gMenuArc7))[section] >> 2) << 2));
    ez->res = Sprite_Unpack(ez->pack, 0, 0);
    ez->chipFile = File_LoadSync(0x3C0, 0, 0);
    ez->chipRes = Sprite_Unpack(ez->chipFile, 0, 0);
    res = ez->chipRes;
    Res_RelocateOffsets(&res, res, res);
    ez->bg = res;

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[17] = ((res)->tex + (0) * 0x40);
    ez->tex0[20] = ((res)->tex + (1) * 0x40);
    ez->tex0[19] = ((res)->tex + (2) * 0x40);
    ez->tex0[22] = ((res)->tex + (3) * 0x40);
    ez->tex0[25] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[18] = ((res)->tex + (0) * 0x40);
    ez->tex0[21] = ((res)->tex + (1) * 0x40);
    ez->tex0[23] = ((res)->tex + (2) * 0x40);
    ez->tex0[26] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[1] = ((res)->tex + (0) * 0x40);
    ez->tex0[2] = ((res)->tex + (1) * 0x40);
    ez->tex0[3] = ((res)->tex + (2) * 0x40);
    ez->tex0[5] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[4] = ((res)->tex + (0) * 0x40);
    ez->tex0[6] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[7] = ((res)->tex + (0) * 0x40);
    ez->tex0[8] = ((res)->tex + (1) * 0x40);
    ez->tex0[9] = ((res)->tex + (2) * 0x40);
    ez->tex0[12] = ((res)->tex + (3) * 0x40);
    ez->tex0[11] = ((res)->tex + (4) * 0x40);
    ez->tex0[13] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[27] = ((res)->tex + (0) * 0x40);
    ez->tex0[28] = ((res)->tex + (1) * 0x40);
    ez->tex0[29] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[14] = ((res)->tex + (0) * 0x40);
    ez->tex0[15] = ((res)->tex + (1) * 0x40);
    ez->tex0[16] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[34] = ((res)->tex + (0) * 0x40);
    ez->tex0[36] = ((res)->tex + (1) * 0x40);
    ez->tex0[37] = ((res)->tex + (2) * 0x40);
    ez->tex0[38] = ((res)->tex + (3) * 0x40);
    ez->tex0[39] = ((res)->tex + (4) * 0x40);
    ez->tex2[3] = ((res)->tex + (1) * 0x40);
    ez->tex2[4] = ((res)->tex + (2) * 0x40);
    ez->tex2[5] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[35] = ((res)->tex + (0) * 0x40);
    ez->tex0[40] = ((res)->tex + (1) * 0x40);
    ez->tex0[10] = ((res)->tex + (2) * 0x40);
    ez->tex2[2] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[41] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex0[30] = ((res)->tex + (0) * 0x40);
    ez->tex0[31] = ((res)->tex + (2) * 0x40);
    Flash_Create(&ez->flash[0], ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[13] >> 2) << 2)), ez->tex0);
    Flash_Play(&ez->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex1[0] = ((res)->tex + (0) * 0x40);
    ez->tex1[2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex1[1] = ((res)->tex + (1) * 0x40);
    ez->tex1[4] = ((res)->tex + (2) * 0x40);
    ez->tex1[5] = ((res)->tex + (4) * 0x40);
    ez->tex1[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex1[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex1[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex1[10] = ((res)->tex + (0) * 0x40);
    ez->tex1[17] = ((res)->tex + (1) * 0x40);
    ez->tex0[24] = ((res)->tex + (1) * 0x40);
    Flash_Create(&ez->flash[1], ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[23] >> 2) << 2)), ez->tex1);
    Flash_Play(&ez->flash[1], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[24] = ((res)->tex + (0) * 0x40);
    ez->tex2[23] = ((res)->tex + (1) * 0x40);
    ez->tex2[25] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[25] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[19] = ((res)->tex + (0) * 0x40);
    ez->tex2[21] = ((res)->tex + (1) * 0x40);
    ez->tex2[20] = ((res)->tex + (2) * 0x40);
    ez->tex2[22] = ((res)->tex + (3) * 0x40);
    ez->tex2[10] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[11] = ((res)->tex + (0) * 0x40);
    ez->tex2[18] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[17] = ((res)->tex + (0) * 0x40);
    ez->tex2[16] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[12] = ((res)->tex + (0) * 0x40);
    ez->tex2[13] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[1] = ((res)->tex + (0) * 0x40);
    ez->tex2[0] = ((res)->tex + (1) * 0x40);
    ez->tex2[6] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[9] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[29] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[15] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[30] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    ez->tex2[7] = ((res)->tex + (0) * 0x40);
    Flash_Create(&ez->flash[2], ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[31] >> 2) << 2)), ez->tex2);
    Flash_Play(&ez->flash[2], 1);

    ItemHelp_Init((u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[2] >> 2) << 2)));
    PassWin_Init(((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[38] >> 2) << 2)));
    ez->dialogText = ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[39] >> 2) << 2));
    Dialog_Init(((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[32] >> 2) << 2)), ez->dialogText, 0);
    Dialog_SetLayout(0);

    ez->items = (UItemEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    ez->text[0] = ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[34] >> 2) << 2));
    ez->text[1] = ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[35] >> 2) << 2));
    ez->text[2] = ((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[37] >> 2) << 2));
    ez->chipPack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[36] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->chipPack) + ((((u32 * __ptr32 __uptr )(ez->chipPack))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    ez->grid = ((UChrGridList * __ptr32 __uptr )((u8 * __ptr32 __uptr )(ez->res) + ((((u32 * __ptr32 __uptr )(ez->res))[33] >> 2) << 2)))->cell;
    ez->gridCount = ez->res[ez->res[33] >> 2];
}
