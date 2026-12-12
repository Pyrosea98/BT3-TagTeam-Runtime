# 1 "/src/src/menu/menu_j_b.c"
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
# 1 "/src/src/menu/menu_j_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_j_b.c" 2

extern void Port_TournamentDraw(void *flash, const char *selected);
extern void Port_TournamentFrame(int stage,int level,int cursor,int round);
extern int Port_TournamentInvitationLoad(int invite,void *buffer);

# 1 "include/menu/menu_j.h" 1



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
# 5 "include/menu/menu_j.h" 2
# 20 "include/menu/menu_j.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode,
                          s32 parentFmt);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern void *memcpy(void *, const void *, u32);
# 34 "include/menu/menu_j.h"
typedef struct ESelCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} ESelCell;






typedef struct ESelGridList {
               s32 count;
               s32 unk4[3];
               ESelCell cell[1];
} ESelGridList;

extern s32 ChrGrid_IsSelectable(ESelCell *cells, s32 index);
extern void ChrGrid_Build(s32 *outCount, ESelCell *out, s32 *inCount, ESelCell *in, s32 *customCount, ESelCell *custom);
extern void ChrGrid_MoveLeft(ESelCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(ESelCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(ESelCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(ESelCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_PrevForm(s32 *forms, s32 *form);
extern void ChrGrid_NextForm(s32 *forms, s32 *form);



extern void ItemPanel_Term(s32 side);
extern void ItemPanel_Draw(s32 side);
extern void ItemPanel_Update(s32 side);
extern s32 ItemPanel_Input(s32 side, s32 pad);
extern void ItemPanel_SetChara(s32 side, s32 chara, s32 slot, s32 set, s32 fromRec);
extern void ItemPanel_Show(s32 side);
extern void ItemPanel_Hide(s32 side);
extern void ItemHelp_Init(void *pack);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 item);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);
extern void TourBg_Term(void);
extern void TourBg_Draw(void);
extern s32 Bracket_Run(s32 section);
# 86 "include/menu/menu_j.h"
typedef struct TourItemSet {
    u16 id[8];
} TourItemSet;


typedef struct TourSaveRec {
               TourItemSet items;
               s32 unk10[3];
} TourSaveRec;

typedef struct TourSave {
                 u8 unk0[0x2D40];
                 TourSaveRec rec[14];
} TourSave;




typedef struct ESelEntry {
               s32 col;
               s32 row;
               s32 form;
               s32 recCol;
               s32 recRow;
               s32 custom;
               s32 costume;
               s32 chara;
               TourItemSet items;
} ESelEntry;

typedef struct ESelState {
                ESelEntry entry[8];
                s32 rowChara[7];
                s32 prevRowChara[7];
                s32 flags;
                s32 image;
                s32 cur;
                s32 step;
                s32 rowAnim;
} ESelState;
# 147 "include/menu/menu_j.h"
typedef struct ESel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile;
                 MTexRes * __ptr32 __uptr imageRes;
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr file;
                 MFlash flash[4];
                 u8 * __ptr32 __uptr texA[19];
                 u8 * __ptr32 __uptr texC[11];
                 u8 * __ptr32 __uptr texB[25];
                 u8 * __ptr32 __uptr texD[9];
                 s32 flags;
                 s32 unk1DC;
                 s32 timer;
                 s32 voiceLine;
                 s32 loadState;
                 s32 unk1EC;
                 s32 helpItem;
                 s32 endStep;
                 ESelState state;
                 ESelState * __ptr32 __uptr sel;
                 s32 gridCount;
                 ESelCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 ESelCell gridBuf[165];
                 s32 rows;
                 s32 customCount;
                 s32 colorCount;
                 f32 imageAlpha;
                 s32 talker;
                 s32 blink[2];
                 s32 talk[2];
                 MTextBox box[2];
                 void * __ptr32 __uptr items;
} ESel;
# 200 "include/menu/menu_j.h"
typedef struct TourEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 unk10[2];
               u16 item[8];
} TourEntrant;
# 217 "include/menu/menu_j.h"
typedef struct TourSession {
                s32 unk0;
                s32 entry;
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 round;
                s32 match;
                TourEntrant entrant[17];
                u8 matches[0x100];
} TourSession;


typedef struct TourProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x60];
                TourSession t;
                ESelEntry lastEntry;
} TourProgress;
# 251 "include/menu/menu_j.h"
extern ESel * __ptr32 __uptr gEntrySel;

void EntrySel_SwapRowTex(void);
void EntrySel_SetRowTex(void);
void EntrySel_SetMemberTex(void);
void EntrySel_UpdateImage(void);
void EntrySel_ChangeImage(void);
void EntrySel_ClipGoto(s32 movie, s32 kind, char *label);
void EntrySel_Init(s32 section);
void EntrySel_Term(void);
void EntrySel_Draw(void);
void EntrySel_Update(void);
void EntrySel_Input(s32 *result);
void EntrySel_UpdateEnd(void);
s32 EntrySel_Run(s32 section);
s32 Tour_Main(void);
# 281 "include/menu/menu_j.h"
typedef struct TourInfo {
               s32 unk0[4];
               s32 prize[2][3];
               s32 unk28[15];
} TourInfo;

typedef struct TourMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr imageFile;
                void * __ptr32 __uptr imageRes;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                MFlash flash[2];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[31];
                u8 * __ptr32 __uptr texB[6];
                s32 flags;
                s32 cursor[5];
                s32 leaveTimer;
                s32 iconTimer;
                s32 iconFrame;
                s32 level;
                s32 invite;
                s32 seq;
                s32 voiceLine;
                s32 blink;
                s32 talk;
                TourInfo * __ptr32 __uptr info;
} TourMenu;
# 324 "include/menu/menu_j.h"
extern TourMenu * __ptr32 __uptr gTourMenu;

void TourMenu_CheckInvite(void);
void TourMenu_Init(s32 section);
void TourMenu_Term(void);
void TourMenu_Draw(void);
void TourMenu_ClipGoto(s32 movie, s32 kind, char *label);
void TourMenu_Update(void);
void TourMenu_Input(s32 *result);
void TourMenu_UpdateSeq(void);
s32 TourMenu_Run(s32 section);
# 8 "/src/src/menu/menu_j_b.c" 2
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
# 9 "/src/src/menu/menu_j_b.c" 2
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
# 10 "/src/src/menu/menu_j_b.c" 2
# 19 "/src/src/menu/menu_j_b.c"
TourMenu * __ptr32 __uptr gTourMenu = 0;

extern void IconWin_SetIcon(s32 icon);
extern char *strcpy(char *, const char *);
extern void Voice_StopWithLip(void);
extern void StreamSe_FadeOutStep(s32 se);
# 37 "/src/src/menu/menu_j_b.c"
void TourMenu_CheckInvite(void) {
    s32 hour = gSaveData->unkA0C;

    if (hour >= 7 && hour <= 12) {
        if (!(gSaveData->unkA08 & (1 << (0)))) { gTourMenu->flags |= 0x10; gTourMenu->invite = (0); gSaveData->unkA08 &= ~0x1F; gSaveData->unkA08 |= 1 << (0); gSaveData->unkA10 = Rand_Range(3); };
    } else if (hour >= 13 && hour <= 18) {
        if (!(gSaveData->unkA08 & (1 << (1)))) { gTourMenu->flags |= 0x10; gTourMenu->invite = (1); gSaveData->unkA08 &= ~0x1F; gSaveData->unkA08 |= 1 << (1); gSaveData->unkA10 = Rand_Range(3); };
    } else if (hour >= 19 && hour <= 23) {
        if (!(gSaveData->unkA08 & (1 << (2)))) { gTourMenu->flags |= 0x10; gTourMenu->invite = (2); gSaveData->unkA08 &= ~0x1F; gSaveData->unkA08 |= 1 << (2); gSaveData->unkA10 = Rand_Range(3); };
    } else if (hour >= 0 && hour <= 4) {
        if (!(gSaveData->unkA08 & (1 << (3)))) { gTourMenu->flags |= 0x10; gTourMenu->invite = (3); gSaveData->unkA08 &= ~0x1F; gSaveData->unkA08 |= 1 << (3); gSaveData->unkA10 = Rand_Range(3); };
    } else if (hour >= 5 && hour <= 6) {
        if (!(gSaveData->unkA08 & (1 << (4)))) { gTourMenu->flags |= 0x10; gTourMenu->invite = (4); gSaveData->unkA08 &= ~0x1F; gSaveData->unkA08 |= 1 << (4); gSaveData->unkA10 = Rand_Range(3); };
    }
}






void TourMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;

    gTourMenu = Heap_Alloc(sizeof(TourMenu), 0x20, 0, 2);
    memset(gTourMenu, 0, sizeof(TourMenu));
    gTourMenu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc4) + ((((u32 * __ptr32 __uptr )(gMenuArc4))[section] >> 2) << 2));
    gTourMenu->res = Sprite_Unpack(gTourMenu->pack, 0, 0);
    if (!(gSaveData->unkA08 & 0x20)) {
        gSaveData->unkA0C = 7;
    }
    TourMenu_CheckInvite();
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[3] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[0] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[1] = ((res)->tex + (2) * 0x40);
    gTourMenu->tex[2] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[4] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[6] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[5] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[7] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[10] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[9] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[8] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[11] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[27] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[25] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[22] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[23] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[24] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[18] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[17] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[20] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[12] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[16] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[21] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[28] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[26] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[25] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[14] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[13] = ((res)->tex + (1) * 0x40);
    gTourMenu->tex[15] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourMenu->tex[30] = ((res)->tex + (0) * 0x40);
    gTourMenu->tex[29] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gTourMenu->flash[0], ((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[15] >> 2) << 2)), gTourMenu->tex);
    Flash_Play(&gTourMenu->flash[0], 1);
    gTourMenu->imageFile = Heap_Alloc(0xF000, 0x40, 0, 2);
    gTourMenu->imageRes = Heap_Alloc(0x41000, 0x20, 0, 2);

    if ((gTourMenu->flags & 0x10) &&
        !Port_TournamentInvitationLoad(gTourMenu->invite,gTourMenu->imageFile)) {
        gTourMenu->flags &= ~0x10;
    }

    if (gTourMenu->flags & 0x10) {



        Sprite_Unpack(gTourMenu->imageFile, gTourMenu->imageRes, 0);
        res = gTourMenu->imageRes;
        Res_RelocateOffsets(&res, res, res);
        gTourMenu->texB[4] = ((res)->tex + (0) * 0x40);
        gTourMenu->texB[3] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTourMenu->texB[2] = ((res)->tex + (0) * 0x40);
        gTourMenu->texB[5] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTourMenu->texB[1] = ((res)->tex + (0) * 0x40);
        gTourMenu->texB[0] = ((res)->tex + (1) * 0x40);
    }
    Flash_Create(&gTourMenu->flash[1], ((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[18] >> 2) << 2)), gTourMenu->texB);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[21] >> 2) << 2)), res);
    IconWin_Open();
    gTourMenu->msgText = ((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[19] >> 2) << 2));
    gTourMenu->subtitles = ((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[23] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[20] >> 2) << 2)), gTourMenu->msgText, 0, 0);
    MsgWin_Open();
    gTourMenu->info = (TourInfo * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourMenu->res) + ((((u32 * __ptr32 __uptr )(gTourMenu->res))[27] >> 2) << 2));
    gTourMenu->voiceLine = -1;
    StreamSe_PlayDefault(0, 0x10BDF);
}


void TourMenu_Term(void) {

    Port_TournamentFrame(0,0,0,0);

    s32 i;

    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 2; i++) {
        Flash_Destroy(&gTourMenu->flash[i]);
    }
    if (gTourMenu->imageRes != 0) {
        Heap_Free(gTourMenu->imageRes);
        gTourMenu->imageRes = 0;
    }
    if (gTourMenu->imageFile != 0) {
        Heap_Free(gTourMenu->imageFile);
        gTourMenu->imageFile = 0;
    }
    if (gTourMenu->res != 0) {
        Heap_Free(gTourMenu->res);
        gTourMenu->res = 0;
    }
    if (gTourMenu != 0) {
        Heap_Free(gTourMenu);
        gTourMenu = 0;
    }
}


void TourMenu_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;


    char selected[64];
    selected[0]=0;
    if(gTourMenu->level==0) sprintf(selected,"mc_menu_plate_%02d",gTourMenu->cursor[0]+1);
    else if(gTourMenu->level==1) sprintf(selected,"mc_taikai_plate_%02d",gTourMenu->cursor[1]+1);
    Port_TournamentFrame(1,gTourMenu->level,gTourMenu->cursor[gTourMenu->level],0);

    Sprite_DrawPicture(gTourMenu->bg, 0, 0, 0x80);
    flash = &gTourMenu->flash[0];
    Flash_FindLabel(flash, 0, "mc_guide_satan_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gTourMenu->blink, 0);
    Flash_FindLabel(flash, 0, "mc_guide_satan_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gTourMenu->talk, 0);

    Num_DrawChild(flash, "mc_timer", "mc_timer_num%02d", 2, 2, gSaveData->unkA0C, 0x40, 0x40, 1, 0);
    for (i = 0; i < 2; i++) {

        sprintf(name, "mc_menu_text_zenny%d", i);
        Num_DrawChild(flash, name, "menu_text_num%d", 0, 7,
                      gTourMenu->info[gTourMenu->cursor[1]].prize[i][gSaveData->unkA10], 0x20, 0x20,
                      gTourMenu->cursor[0] == 1 ? 2 : 0, 0);
    }
    for (i = 0; i < 2; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x200;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_menu_plate_%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.y0 = 0;
    uv.x0 = 0;
    uv.y1 = 0x40;
    uv.x1 = 0x40;
    Flash_FindLabel(flash, 0, "mc_icon_ship", &ref);
    FlashAnim_Sheet(flash, &ref, &gTourMenu->iconTimer, &gTourMenu->iconFrame, &uv, 4, 1, 4);
    for (i = 0; i < 5; i++) {

        uv.x0 = 0;
        uv.y0 = i * 0x20 + 0x40;
        uv.y1 = i * 0x20 + 0x60;
        uv.x1 = 0x200;
        sprintf(name, "mc_taikai_plate_%02d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (gTourMenu->cursor[0] != 1 && !(gSaveData->unkA08 & (s32)(1U << i))) {
            Flash_ClipSetColor(flash, &ref, 0x800000p-24f);
        } else {
            Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
        }
        Flash_FindLabel(flash, name, "mc_taikai_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_taikai_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        uv.y0 = 0;
        uv.y1 = 0x40;
        uv.x0 = i * 0x40;
        uv.x1 = uv.x0 + 0x40;
        Flash_FindLabel(flash, name, "mc_taikai_icon_s", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.y0 = (gTourMenu->cursor[1] % 4) * 0x40;
    uv.x0 = 0;
    uv.x1 = 0x200;
    uv.y1 = uv.y0 + 0x40;
    Flash_FindLabel(flash, "mc_taikaititle_plate", "mc_taikaititle_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_ClipSetTex(flash, &ref, gTourMenu->cursor[1] / 4);
    uv.y0 = (gTourMenu->cursor[1] / 4) * 0x40;
    uv.y1 = uv.y0 + 0x40;
    uv.x0 = (gTourMenu->cursor[1] % 4) * 0x40;
    uv.x1 = uv.x0 + 0x40;
    Flash_FindLabel(flash, "mc_taikaititle_plate", "mc_plate_icon_mark", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    Flash_FindLabel(flash, 0, "mc_taikai_icon", &ref);
    Flash_ClipSetTex(flash, &ref, gTourMenu->cursor[1]);
    for (i = 0; i < 2; i++) {

        uv.y0 = 0;
        uv.y1 = 0x40;
        uv.x0 = i * 0x40;
        uv.x1 = uv.x0 + 0x40;
        Flash_FindLabel(flash, "mc_yajirusi_u_l", i != 0 ? "mc_yajirusi_l" : "mc_yajirusi_r", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetFlags(flash, &ref, 2, gTourMenu->cursor[0] == 1);
    }
    for (i = 0; i < 3; i++) {

        uv.x0 = i * 0x40;
        uv.x1 = uv.x0 + 0x40;
        uv.y0 = 0;
        uv.y1 = 0x40;
        sprintf(name, "mc_dragonball_off_%02d", i + 1);
        Flash_FindLabel(flash, name, "mc_dragonball_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_dragonball_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    uv.y0 = ((gTourMenu->cursor[4] + 1) / 4) * 0x40;
    uv.y1 = uv.y0 + 0x40;
    uv.x0 = ((gTourMenu->cursor[4] + 1) % 4) * 0x40;
    uv.x1 = uv.x0 + 0x40;
    Flash_FindLabel(flash, 0, "mc_suji_01", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 2; i++) {
        uv.y0 = (i ^ 1) * 0x20;
        uv.x0 = 0;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_plate_text_01_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 1; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_menu_text_01_%d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    for (i = 0; i < 2; i++) {

        Port_TournamentDraw(&gTourMenu->flash[i],i==0?selected:0);



    }
    IconWin_Draw();
    MsgWin_Draw(0, 0, gTourMenu->voiceLine);
}


void TourMenu_ClipGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gTourMenu->flash[movie];

    switch (kind) {
    case 0:
        sprintf(name, "mc_menu_plate_%02d", gTourMenu->cursor[kind] + 1);
        break;
    case 1:
        sprintf(name, "mc_taikai_plate_%02d", gTourMenu->cursor[kind] + 1);
        break;
    case 2:
        strcpy(name, "mc_taikaititle_plate");
        break;
    case 3:
        sprintf(name, "mc_dragonball_off_%02d", gTourMenu->cursor[kind] + 1);
        break;
    case 4:
        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void TourMenu_Update(void) {
    s32 i;

    if ((gTourMenu->flags & 8) && gTourMenu->voiceLine == 3 && Voice_GetStat(0) == 5) {
        gTourMenu->voiceLine = gTourMenu->cursor[0] + 0xE;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
    }
    for (i = 0; i < 2; i++) {
        Flash_Advance(&gTourMenu->flash[i]);
    }
}




void TourMenu_Input(s32 *result) {
    if (!(gTourMenu->flash[0].flags & 2)) {
        return;
    }
    if (!(gTourMenu->flags & 4)) {
        gTourMenu->flags |= 4;
    }
    switch (gTourMenu->level) {
    case 0:
        if (gPad[0].gameRepeat & 8) {
            TourMenu_ClipGoto(0, 0, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])--;
            if ((gTourMenu->cursor[gTourMenu->level]) < 0) {
                (gTourMenu->cursor[gTourMenu->level]) = 1;
            }
            TourMenu_ClipGoto(0, 0, "fl_on_start");
            gTourMenu->voiceLine = (gTourMenu->cursor[gTourMenu->level]) + 0xE;
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            TourMenu_ClipGoto(0, 0, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])++;
            if ((gTourMenu->cursor[gTourMenu->level]) >= 2) {
                (gTourMenu->cursor[gTourMenu->level]) = 0;
            }
            TourMenu_ClipGoto(0, 0, "fl_on_start");
            gTourMenu->voiceLine = (gTourMenu->cursor[gTourMenu->level]) + 0xE;
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikaisentaku_in", 1);
            TourMenu_ClipGoto(0, 0, "fl_ok");
            TourMenu_ClipGoto(0, 1, "fl_on_start");
            if ((gTourMenu->cursor[gTourMenu->level]) == 0) {
                gTourMenu->voiceLine = 0x11;
                Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            }
            gTourMenu->level = 1;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_menu_cansel", 1);
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 8) {
            TourMenu_ClipGoto(0, 1, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])--;
            if ((gTourMenu->cursor[gTourMenu->level]) < 0) {
                (gTourMenu->cursor[gTourMenu->level]) = 5 - 1;
            }
            TourMenu_ClipGoto(0, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 4) {
            TourMenu_ClipGoto(0, 1, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])++;
            if ((gTourMenu->cursor[gTourMenu->level]) >= 5) {
                (gTourMenu->cursor[gTourMenu->level]) = 0;
            }
            TourMenu_ClipGoto(0, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            switch (gTourMenu->cursor[0]) {
            case 0:

                if (gSaveData->unkA08 & (s32)(1U << gTourMenu->cursor[1])) {
                    Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikai_setumei_in", 1);
                    TourMenu_ClipGoto(0, 1, "fl_ok");
                    TourMenu_ClipGoto(0, 2, "fl_on_start");
                    gTourMenu->seq = gTourMenu->cursor[1] * 50 + 151;
                    gTourMenu->level = 2;
                    Snd_PlaySe(1, 1);
                } else {
                    gTourMenu->voiceLine = 0x1C;
                    Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
                    Snd_PlaySe(1, 7);
                }
                break;
            case 1:
                Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikai_setumei_in", 1);
                TourMenu_ClipGoto(0, 1, "fl_ok");
                TourMenu_ClipGoto(0, 2, "fl_on_start");
                gTourMenu->seq = gTourMenu->cursor[1] * 50 + 151;
                gTourMenu->level = 2;
                Snd_PlaySe(1, 1);
                break;
            }
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikaisentaku_cancel", 1);
            TourMenu_ClipGoto(0, 1, "fl_off_start");
            TourMenu_ClipGoto(0, 0, "fl_on_start");
            gTourMenu->level = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 2:
        if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_nanidoi_in", 1);
            gTourMenu->voiceLine = 0x1D;
            if (gTourMenu->cursor[0] != 1) {

                gTourMenu->voiceLine++;
                gTourMenu->cursor[3] = gSaveData->unkA10;
            }
            TourMenu_ClipGoto(0, 3, "fl_on_start");
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            gTourMenu->level = 3;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikai_setumei_cancel", 1);
            TourMenu_ClipGoto(0, 2, "fl_off_start");
            gTourMenu->level = 1;
            Snd_PlaySe(1, 2);
        }
        break;
    case 3:
        if ((gPad[0].gameRepeat & 1) && gTourMenu->cursor[0] == 1) {
            TourMenu_ClipGoto(0, 3, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])--;
            if ((gTourMenu->cursor[gTourMenu->level]) < 0) {
                (gTourMenu->cursor[gTourMenu->level]) = 2;
            }
            TourMenu_ClipGoto(0, 3, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gameRepeat & 2) && gTourMenu->cursor[0] == 1) {
            TourMenu_ClipGoto(0, 3, "fl_off_start");
            (gTourMenu->cursor[gTourMenu->level])++;
            if ((gTourMenu->cursor[gTourMenu->level]) >= 3) {
                (gTourMenu->cursor[gTourMenu->level]) = 0;
            }
            TourMenu_ClipGoto(0, 3, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_ninzu_in", 1);
            gTourMenu->voiceLine = 0x1F;
            if (gTourMenu->cursor[0] != 1) {

                gTourMenu->voiceLine++;
                gTourMenu->cursor[4] = 0;
            }
            TourMenu_ClipGoto(0, 3, "fl_ok");
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            gTourMenu->level = 4;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_nanidoi_cancel", 1);
            TourMenu_ClipGoto(0, 3, "fl_off_start");
            gTourMenu->seq = gTourMenu->cursor[1] * 50 + 151;
            gTourMenu->level = 2;
            Snd_PlaySe(1, 2);
        }
        break;
    case 4:
        if ((gPad[0].gameRepeat & 1) && gTourMenu->cursor[0] == 1) {
            (gTourMenu->cursor[gTourMenu->level])--;
            if ((gTourMenu->cursor[gTourMenu->level]) < 0) {
                (gTourMenu->cursor[gTourMenu->level]) = 8 - 1;
            }
            Snd_PlaySe(1, 0);
        } else if ((gPad[0].gameRepeat & 2) && gTourMenu->cursor[0] == 1) {
            (gTourMenu->cursor[gTourMenu->level])++;
            if ((gTourMenu->cursor[gTourMenu->level]) >= 8) {
                (gTourMenu->cursor[gTourMenu->level]) = 0;
            }
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq = 451;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_ninzu_cancel", 1);
            gTourMenu->voiceLine = 0x1D;
            if (gTourMenu->cursor[0] != 1) {
                gTourMenu->voiceLine++;
            }
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            gTourMenu->level = 3;
            Snd_PlaySe(1, 2);
        }
        break;
    }
}




void TourMenu_UpdateSeq(void) {
    if (gTourMenu->seq == 0) {
        return;
    }
    switch (gTourMenu->seq) {

    case 1:
        gTourMenu->voiceLine = 0;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 3:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 5:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 7:
        gSaveData->unkA08 |= 0x20;
        if (gTourMenu->flags & 0x10) {
            gTourMenu->voiceLine = -1;
            Voice_StopWithLip();
            gTourMenu->seq = 0x33;
        } else {
            gTourMenu->voiceLine = 3;
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_menu_in", 1);
            TourMenu_ClipGoto(0, 0, "fl_on_start");
            gTourMenu->seq = 0;
        }
        break;
    case 2:
    case 4:
    case 6:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        }
        break;

    case 0x33:
        Flash_Play(&gTourMenu->flash[1], 1);
        Flash_GotoLabel(&gTourMenu->flash[1], "fl_taikai_syotai_in", 1);
        gTourMenu->seq++;
        break;
    case 0x34:
        if (gTourMenu->flash[1].trig & 1) {
            gTourMenu->seq = 0x35;
        }
        break;
    case 0x35:
        gTourMenu->voiceLine = 4;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x36:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x37:
        Flash_GotoLabel(&gTourMenu->flash[1], "fl_taikai_syotai_out", 1);
        gTourMenu->seq++;
        break;
    case 0x38:
        if (gTourMenu->flash[1].trig & 1) {
            gTourMenu->seq++;
        }
        break;
    case 0x39:
        if (!(gSaveData->unkA08 & 0x40)) {
            gTourMenu->seq = 0x65;
        } else {
            gTourMenu->voiceLine = 3;
            Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
            Flash_GotoLabel(&gTourMenu->flash[0], "fl_menu_in", 1);
            TourMenu_ClipGoto(0, 0, "fl_on_start");
            gTourMenu->seq = 0;
        }
        break;

    case 0x65:
        gTourMenu->voiceLine = 5;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x67:
        gTourMenu->voiceLine = 9;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x66:
    case 0x68:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x69:
        gSaveData->unkA08 |= 0x40;
        gTourMenu->voiceLine = 3;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        Flash_GotoLabel(&gTourMenu->flash[0], "fl_menu_in", 1);
        TourMenu_ClipGoto(0, 0, "fl_on_start");
        gTourMenu->seq = 0;
        break;

    case 0x97:
        gTourMenu->voiceLine = 0x12;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x98:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gTourMenu->seq = 0x191;
            Snd_PlaySe(1, 2);
        }
        break;
    case 0x99:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq = 0;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0xC9:
        gTourMenu->voiceLine = 0x14;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0xCA:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gTourMenu->seq = 0x191;
            Snd_PlaySe(1, 2);
        }
        break;
    case 0xCB:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq = 0;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0xFB:
        gTourMenu->voiceLine = 0x16;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0xFC:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gTourMenu->seq = 0x191;
            Snd_PlaySe(1, 2);
        }
        break;
    case 0xFD:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq = 0;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x12D:
        gTourMenu->voiceLine = 0x18;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x12E:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gTourMenu->seq = 0x191;
            Snd_PlaySe(1, 2);
        }
        break;
    case 0x12F:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq = 0;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x15F:
        gTourMenu->voiceLine = 0x1A;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x160:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gTourMenu->seq = 0x191;
            Snd_PlaySe(1, 2);
        }
        break;
    case 0x161:
        gTourMenu->voiceLine = gTourMenu->voiceLine + 1;
        gTourMenu->seq = 0;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;

    case 0x191:
        gTourMenu->seq = 0;
        gTourMenu->voiceLine = -1;
        Voice_StopWithLip();
        Flash_GotoLabel(&gTourMenu->flash[0], "fl_taikai_setumei_cancel", 1);
        TourMenu_ClipGoto(0, 2, "fl_off_start");
        gTourMenu->level = 1;
        break;

    case 0x1C3:
        gTourMenu->voiceLine = 0x21;
        gTourMenu->seq++;
        Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
        break;
    case 0x1C4:
        if (Voice_GetStat(0) == 5) {
            gTourMenu->seq++;
        } else if (gPad[0].gamePressed & 0x200) {
            gTourMenu->seq++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 0x1C5:
        gTourMenu->seq = 0;
        gTourMenu->flags |= 1;
        gTourMenu->flags |= 2;
        gTourMenu->leaveTimer = 0xF;
        break;
    }
}



s32 TourMenu_Run(s32 section) {
    s32 result = 1;

    TourMenu_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            TourMenu_Update();
            TourMenu_UpdateSeq();
        }
        TourMenu_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (!(gTourMenu->flags & 8) && (gTourMenu->flash[0].flags & 2)) {
            gTourMenu->flags |= 8;
            if (!(gSaveData->unkA08 & 0x20)) {
                gTourMenu->seq = 1;
            } else if (gTourMenu->flags & 0x10) {
                gTourMenu->seq = 0x33;
            } else {
                gTourMenu->voiceLine = 3;
                Voice_PlayWithSubtitle(gTourMenu->subtitles, 0x85D3, gTourMenu->voiceLine);
                Flash_GotoLabel(&gTourMenu->flash[0], "fl_menu_in", 1);
                TourMenu_ClipGoto(0, 0, "fl_on_start");
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            StreamSe_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gTourMenu->flags & 2) {
            if (--gTourMenu->leaveTimer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                ((TourProgress * __ptr32 __uptr )gProgress)->t.entry = gTourMenu->cursor[0];
                ((TourProgress * __ptr32 __uptr )gProgress)->t.tour = gTourMenu->cursor[1];
                ((TourProgress * __ptr32 __uptr )gProgress)->t.level = gTourMenu->cursor[3];
                ((TourProgress * __ptr32 __uptr )gProgress)->t.entryNum = gTourMenu->cursor[4] + 1;
            }
        } else if (gTourMenu->seq == 0) {
            TourMenu_Input(&result);
        }
    }
    TourMenu_Term();
    Dma_ResetBuffers();
    return result;
}
