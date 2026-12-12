# 1 "/src/port/build/gen/src/src/menu/menu_u_d.c"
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
# 1 "/src/port/build/gen/src/src/menu/menu_u_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/menu/menu_u_d.c" 2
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
# 3 "/src/port/build/gen/src/src/menu/menu_u_d.c" 2
# 12 "/src/port/build/gen/src/src/menu/menu_u_d.c"
                ;

static const s32 sSimPopoX[5] = { 76, 150, 224, 298, 372 };
static const s32 sSimPopoSpeed[3] = { 6, 10, 14 };

static const char sSimPopoClip[] __attribute__((aligned(8))) = "mc_popo%02d";


s32 SimPopo_Swap(USimDay *day, s32 a, s32 b) {
    MFlashRef ref;
    char name[64];
    s32 done = 0;
    s32 d;
    MFlash * __ptr32 __uptr flash;

    switch (gSimPopoState) {
    case 0:
        gSimPopoDy -= sSimPopoSpeed[gSimPopoSpeed];
        if (gSimPopoDy <= -110) {
            gSimPopoState = 1;
            gSimPopoDy = -110;
        }
        break;
    case 1:
        d = sSimPopoX[b] - sSimPopoX[a];
        gSimPopoDx += sSimPopoSpeed[gSimPopoSpeed];
        if (gSimPopoDx >= d) {
            gSimPopoDx = d;
            gSimPopoState = 2;
        }
        break;
    case 2:
        gSimPopoDy += sSimPopoSpeed[gSimPopoSpeed];
        if (gSimPopoDy >= 0) {
            gSimPopoDy = 0;
            gSimPopoState = 3;
        }
        break;
    case 3:
        done = 1;
        gSimPopoState = 0;
        gSimPopoDy = 0;
        gSimPopoDx = 0;
        if (a == gSimPopoTarget) {
            gSimPopoTarget = b;
        } else if (b == gSimPopoTarget) {
            gSimPopoTarget = a;
        }
        break;
    }
    flash = &day->flash[3];
    sprintf(name, sSimPopoClip, a);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipSetOffset(flash, &ref, gSimPopoDx, gSimPopoDy);
    sprintf(name, sSimPopoClip, b);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipSetOffset(flash, &ref, -gSimPopoDx, gSimPopoDy);
    return done;
}


void SimPopo_CursorOn(USimDay *day) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &day->flash[3];

    sprintf(name, sSimPopoClip, day->cur[3]);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_select_loop");
}


void SimPopo_CursorOff(USimDay *day) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &day->flash[3];

    sprintf(name, sSimPopoClip, day->cur[3]);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, "fl_select_off");
}
# 118 "/src/port/build/gen/src/src/menu/menu_u_d.c"
s32 SimEv34(USimDay *day) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 done = 0;
    s32 left = gPad[0].gameRepeat & 1;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 right = gPad[0].gameRepeat & 2;
    MFlash * __ptr32 __uptr flash;
    s32 i;

    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(0x19);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 4;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0xC1;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0xC7;
        SimDay_Cmd(0x11);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        if (day->unkB8C == 0) {
            day->seq = 24;
            day->seqTimer = 0;
        } else {
            gSimPopoRank = day->rank[2];
            gSimPopoTarget = Rand_Range(5);
            gSimPopoCount = 0;
            gSimPopoWon = 0;
            gSimPopoSpeed = gSimTrain2[gSimPopoRank].speed;
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 7:
        day->msgLine = 0xC9;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        StreamSe_PlayDefault(0, 0x10BE1);
        Bgm_Stop();
        day->msgLine = 0xCA;
        SimDay_Cmd(0x2D);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        if (day->flash[3].trig & 1) {
            SimDay_Cmd(0x2E);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 10:
        if (++day->seqTimer > 120) {
            SimDay_Cmd(0x2F);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 11:
        if (++day->seqTimer > 10) {
            SimDay_Cmd(0x30);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 12:
        if (day->flash[3].trig & 0x10) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 13:
        if (++day->seqTimer > 60) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 14:
        if (gSimPopoCount >= gSimTrain2[gSimPopoRank].param) {
            day->seq = 16;
            day->seqTimer = 0;
            SimPopo_CursorOn(day);
        } else {
            if (Rand_Range(0x100) < 0xAA) {
                gSimPopoA = Rand_Range(5);
            } else {
                gSimPopoA = gSimPopoTarget;
            }
            do {
                gSimPopoB = Rand_Range(5);
            } while (gSimPopoA == gSimPopoB || gSimPopoB == gSimPopoTarget);
            if (gSimPopoB < gSimPopoA) {
                s32 tmp = gSimPopoA;

                gSimPopoA = gSimPopoB;
                gSimPopoB = tmp;
            }
            day->seq++;
            day->seqTimer = 0;
            Snd_PlaySe(2, 0x1E);
            gSimPopoCount++;
        }
        break;
    case 15:
        if (SimPopo_Swap(day, gSimPopoA, gSimPopoB)) {
            day->seq = 14;
            day->seqTimer = 0;
        }
        break;
    case 16:
        if (ok) {
            if (day->cur[day->state] == gSimPopoTarget) {
                gSimPopoWon = 1;
            }
            SimDay_Cmd(0x31);
            day->seq++;
            day->seqTimer = 0;
        } else if (left) {
            SimPopo_CursorOff(day);
            day->cur[day->state]--;
            if (day->cur[day->state] < 0) {
                day->cur[day->state] = 4;
            }
            SimPopo_CursorOn(day);
        } else if (right) {
            SimPopo_CursorOff(day);
            day->cur[day->state]++;
            if (day->cur[day->state] >= 5) {
                day->cur[day->state] = 0;
            }
            SimPopo_CursorOn(day);
        }
        break;
    case 17:
        if (day->flash[3].trig & 4) {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 18:
        if (++day->seqTimer > 30) {
            if (gSimPopoWon) {
                SimDay_Cmd(0x32);
                Snd_PlaySe(2, 0x1F);
            } else {
                SimDay_Cmd(0x33);
                Snd_PlaySe(2, 0x20);
            }
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 19:
        if (day->flash[3].trig & 2) {
            StreamSe_Stop(0);
            SimDay_PlayBgm();
            SimDay_Cmd(0x34);
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 20:
        if (day->flash[3].trig & 0x20) {
            SimDay_Cmd(0x35);
            if (gSimPopoWon) {
                day->seq++;
                day->seqTimer = 0;
            } else {
                day->seq = 23;
                day->seqTimer = 0;
            }
        }
        break;
    case 21:
        day->msgLine = 0xCB;
        SimDay_AddChange(1, gSimTrain2[gSimPopoRank].gain);
        SimDay_AddChange(3, gSimTrain2[gSimPopoRank].points);
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 22:
        day->msgLine = 0xCC;
        day->flags |= 0x80;
        day->seq = 27;
        day->seqTimer = 0;
        break;
    case 23:
        day->msgLine = 0xCD;
        SimDay_AddChange(1, gSimTrain2[gSimPopoRank].loss);
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq = 27;
        break;
    case 24:
        day->msgLine = 0xC8;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 25:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 26:
        day->msgLine = 0x63;
        ({ __auto_type __r2l1 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l1); });
        ({ __auto_type __r2l2 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l2); });
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 27:
        done = 1;
        day->msgLine = -1;
        break;
    }

    flash = &day->flash[3];
    Flash_FindLabel(flash, 0, "mc_fukidasi_popo", &ref);
    Flash_ClipSetOffset(flash, &ref, sSimPopoX[gSimPopoTarget], 0);
    uv.y0 = 0x80;
    uv.x1 = 0x200;
    uv.y1 = 0x100;
    uv.x0 = 0;
    Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 5; i++) {
        if (i != gSimPopoTarget) {
            uv.x0 = 0x40;
            uv.y0 = 0;
            uv.x1 = 0x80;
            uv.y1 = 0x40;
        } else {
            uv.x0 = 0;
            uv.y0 = 0;
            uv.x1 = 0x40;
            uv.y1 = 0x40;
        }
        sprintf(name, sSimPopoClip, i);
        Flash_FindLabel(flash, name, "mc_maru_batsu", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (i != gSimPopoTarget) {
            uv.x0 = 0;
            uv.y0 = 0;
            uv.x1 = 0x40;
            uv.y1 = 0x80;
        } else {
            uv.x0 = 0x40;
            uv.y0 = 0;
            uv.x1 = 0x80;
            uv.y1 = 0x80;
        }
        Flash_FindLabel(flash, name, "mc_popo_anime00", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    if (flash->se & 1) {
        Snd_PlaySe(2, 0x3C);
    }
    return done;
}
