# 1 "/src/src/menu/menu_i_c.c"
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
# 1 "/src/src/menu/menu_i_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_i_c.c" 2
# 1 "include/menu/menu_i.h" 1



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
# 5 "include/menu/menu_i.h" 2
# 20 "include/menu/menu_i.h"
extern void MsgWin_SetText(void *text);
extern void MsgWin_SetBoxParam(s32 a, s32 b);
extern void IconWin_SetIcon(s32 icon);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_SetUnkC(MTextBox *box, s32 a, s32 b);
extern void TextBox_SetMaxSize(MTextBox *box, s32 w, s32 h);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);
extern void FontIcon_SetPadType(s32 type);
extern void FontIcon_ResetAnim(void);
extern void Battle_ClearWork(void);
extern s32 File_LoadPartitionNw(s32 pt);
extern s32 File_IsPartitionLoaded(s32 pt);
extern void File_WaitPartitionTimeout(s32 pt);
extern void Load_InitScreen(void);
extern void Load_UpdateScreen(void);
extern void Load_DrawScreen(void);
extern void Load_ReadInput(void);






extern void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_Finish(void);
# 62 "include/menu/menu_i.h"
typedef struct TrainLesson {
               u16 id;
               u8 pageNum;
               u8 flags;
               s32 firstPage;
               s32 voice;
               u8 stage;
               u8 bgm;
               u8 chara[2];
} TrainLesson;
# 82 "include/menu/menu_i.h"
typedef struct TrainTbl {
               TrainLesson * __ptr32 __uptr lessons;
               s32 * __ptr32 __uptr skip;
               u32 skipNum;
               s32 * __ptr32 __uptr noImage;
               u32 noImageNum;
} TrainTbl;


typedef struct TrainLists {
                 s32 pages[3][15][30];
                 s32 nameLine[3][15];
                 s32 voiceTbl[3][15];
                 s32 pageCount[3][15];
                 s32 count[3];
} TrainLists;



typedef struct TrainGuide {
               s32 unk0[2];
               s32 blink[2];
               s32 talk[2];
} TrainGuide;

typedef struct Train {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 MFlash flash[1];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr tex[48];
                 TrainGuide guide;
                 MTextBox box[5];
                 u8 unk3CC[0x3C];
                 s32 pose[2];
                 void * __ptr32 __uptr msgText[2];
                 void * __ptr32 __uptr subtitlesA;
                 void * __ptr32 __uptr subtitlesB;
                 void * __ptr32 __uptr text;
                 f32 cloud;
                 void * __ptr32 __uptr imageFile;
                 MTexRes * __ptr32 __uptr imageRes;
                 void * __ptr32 __uptr unk430;
                 void * __ptr32 __uptr pageText;
                 s32 result;
                 s32 voiceLine;
                 s32 page;
                 s32 sel[2];
                 s32 saved[3];
                 s32 level;
                 s32 top;
                 s32 row;
                 s32 extra;
                 s32 extra2;
                 s32 unk46C;
                 s32 idle;
                 f32 imageAlpha;
                 s32 flags;
                 s32 pages[3][15][30];
                 s32 nameLine[3][15];
                 s32 voiceTbl[3][15];
                 s32 pageCount[3][15];
                 s32 count[3];
                 TrainTbl tbl;
                 s32 clipX;
                 s32 clipY;
                 s32 pageNum;
                 s32 unk1BDC;
} Train;
# 173 "include/menu/menu_i.h"
typedef struct MenuProgressTrain {
                u8 unk0[0x7D4];
                s32 flags;
                s32 unk7D8;
                s32 cursor[5];
                s32 unk7F0;
                s32 tutorial;
                s32 unk7F8;
} MenuProgressTrain;
# 192 "include/menu/menu_i.h"
typedef struct MSaveTrain {
                u8 unk0[0xE0C];
                s32 trainClear[3];
} MSaveTrain;

struct SaveData;
extern struct SaveData * __ptr32 __uptr gSaveData;


extern Train * __ptr32 __uptr gTrain;


s32 Train_IsCleared(s32 class, s32 lesson);
s32 Train_IsClassCleared(s32 class);
s32 Train_IsAllCleared(void);
void Train_CopyCursor(s32 *dst, s32 *src);
void Train_Plate2Goto(s32 plate, s32 on);
void Train_CursorGoto(s32 on);
void Train_DrawClearIcon(void);
void Train_DrawPlates(void);
void Train_DrawList(void);
void Train_SetClip(void);
void Train_DrawArrows(void);
void Train_NextRow(void);
void Train_MoveCursor(s32 dir);

void Train_RestoreScroll(void);
void Train_SaveCursor(void);
void Train_BuildLists(TrainTbl *tbl, TrainLists *out);
void Train_DrawTitle(void);
void Train_DrawIconWin(void);
void Train_DrawBg(void);
void Train_DrawGuides(void);
void Train_Init(s32 section);
void Train_Term(void);
void Train_Update(void);
void Train_Draw(void);
s32 Train_CheckLeave(void);
void Train_Input(void);
void Train_UpdateImage(void);
void Train_Leave(void);
s32 Train_Run(s32 section);



typedef struct BootCard {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 flags;
               s32 timer;
               s32 mcState;
} BootCard;





extern BootCard * __ptr32 __uptr gBootCard;

void BootCard_OnFlowDone(void);
void BootCard_Init(s32 section);
void BootCard_Term(void);
s32 BootCard_Run(s32 section);



typedef struct Logo {
               void * __ptr32 __uptr pic;
               s32 unk4;
               s32 flags;
               s32 frames;
               s32 timer;
               s32 unk14[4];
} Logo;
# 274 "include/menu/menu_i.h"
extern Logo * __ptr32 __uptr gLogo;

void Logo_Init(u32 *pack, s32 section, s32 frames);
void Logo_Term(void);
void Logo_Show(u32 *pack, s32 section, s32 frames, s32 fade, s32 skip, s32 inBlack, s32 outBlack, s32 fadeFirst);
void Logo_ShowAll(u32 *pack);
void FirstRun_WaitPartition(s32 pt);
s32 FirstRun_Main(void);
s32 FirstRun_WaitPad();




extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern void ItemPanel_Init(u32 *pack, s32 side);
extern void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
extern void ItemHelp_Init(void *pack);



typedef struct MCommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
} MCommonRes;

extern MCommonRes * __ptr32 __uptr gCommonRes;
# 3 "/src/src/menu/menu_i_c.c" 2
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
# 4 "/src/src/menu/menu_i_c.c" 2

Logo * __ptr32 __uptr gLogo = 0;
# 15 "/src/src/menu/menu_i_c.c"
void Logo_Init(u32 *pack, s32 section, s32 frames) {
    MTexRes * __ptr32 __uptr res = 0;

    gLogo = Heap_Alloc(0x24, 0x20, 0, 2);
    memset(gLogo, 0, 0x24);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(pack) + ((((u32 * __ptr32 __uptr )(pack))[section] >> 2) << 2));
    Res_RelocateOffsets(&res, res, res);
    gLogo->pic = res;
    gLogo->frames = frames;
}


void Logo_Term(void) {
    if (gLogo != 0) {
        Heap_Free(gLogo);
        gLogo = 0;
    }
}
# 45 "/src/src/menu/menu_i_c.c"
void Logo_Show(u32 *pack, s32 section, s32 frames, s32 fade, s32 skip, s32 inBlack, s32 outBlack, s32 fadeFirst) {

    extern void Port_ModStartupLog(int section);
    Port_ModStartupLog(section);

    Logo_Init(pack, section, frames);
    if (fadeFirst) {
        if (inBlack) { ColorFade_StartOut(0, 0, 0, fade); } else { ColorFade_StartOut(0xFF, 0xFF, 0xFF, fade); };
        do {
            do {
                Gfx_BeginFrame();
                Pad_Update();
                ColorFade_Update();
                File_WaitPartitionTimeout(2);
                ColorFade_Draw();
                Gfx_EndFrame(1);
                Dma_Flush();
                File_Stub264D90();
            } while (ColorFade_IsFadingOut());
        } while (!ColorFade_IsOutDone());
    }
    if (inBlack) {
        ColorFade_StartIn(0, 0, 0, fade);
    } else {
        ColorFade_StartIn(0xFF, 0xFF, 0xFF, fade);
    }
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Sprite_DrawPicture(gLogo->pic, 0, 0, 0x80);
        File_WaitPartitionTimeout(2);
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            gLogo->flags |= 1;
        }
        if (ColorFade_IsFadingOut()) {
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gLogo->flags & 1) {
            gLogo->timer++;
            if (gLogo->timer >= gLogo->frames + 2) {
                if (outBlack) { ColorFade_StartOut(0, 0, 0, fade); } else { ColorFade_StartOut(0xFF, 0xFF, 0xFF, fade); };
            }
        }
        switch (skip) {
        case 1:
            if (gPad[0].gamePressed & (0x00001000 | 0x00000200)) {
                if (outBlack) { ColorFade_StartOut(0, 0, 0, fade / 2); } else { ColorFade_StartOut(0xFF, 0xFF, 0xFF, fade / 2); };
            }
            break;
        case 2:
            if (gLogo->timer >= 60) {
                if (gPad[0].gamePressed & (0x00001000 | 0x00000200)) {
                    if (outBlack) { ColorFade_StartOut(0, 0, 0, fade); } else { ColorFade_StartOut(0xFF, 0xFF, 0xFF, fade); };
                }
            }
            break;
        }
    }
    sceGsSyncPath(0, 0);
    Logo_Term();
    Dma_ResetBuffers();
}


void Logo_ShowAll(u32 *pack) {



    if (pack[0] >= 10) {
        Logo_Show(pack, 9, 0x78, 0x3C, 1, 1, 0, 0);
        Logo_Show(pack, 10, 0x78, 0x3C, 1, 0, 0, 0);
    }

    Logo_Show(pack, 6, 0x78, 0x3C, 1, 1, 0, 0);
    Logo_Show(pack, 7, 0x78, 0x3C, 1, 0, 0, 0);
    Logo_Show(pack, 8, 0x78, 0x3C, 1, 0, 0, 0);
    Logo_Show(pack, 3, 0x78, 0x3C, 1, 0, 0, 0);
    Logo_Show(pack, 4, 0x78, 0x3C, 1, 0, 0, 0);
    Logo_Show(pack, 5, 0x78, 0x3C, 0, 0, 1, 0);
}


void FirstRun_WaitPartition(s32 pt) {
    s32 flags = 0;

    if (File_IsPartitionLoaded(pt)) {
        return;
    }
    Dma_ResetBuffers();
    Load_InitScreen();
    ColorFade_StartIn(0, 0, 0, 0xF);
    while (1) {
        Snd_Update();
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        File_WaitPartitionTimeout(pt);
        if (File_IsPartitionLoaded(pt)) {
            if (flags & 1) {
                if (!(flags & 2)) {
                    ColorFade_StartOut(0, 0, 0, 0xF);
                    flags |= 2;
                }
            }
        }
        Load_UpdateScreen();
        Load_DrawScreen();
        ColorFade_Draw();
        Gfx_EndFrame(2);
        Dma_Flush();
        if (ColorFade_IsInDone()) {
            flags |= 1;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        Load_ReadInput();
    }
    Dma_ResetBuffers();
}
# 182 "/src/src/menu/menu_i_c.c"
extern int Port_Setting(const char *name, int def);
extern int Port_NetFixedStart(void);






s32 FirstRun_Main(void) {
    u32 * __ptr32 __uptr res;

    File_LoadPartitionNw(2);
    FirstRun_WaitPad(0, 0);
    PadWatch_SetEnabled(0);
    if (gMenuArc0 == 0) {
        gMenuArc0 = File_LoadSync(gProgress->baseFile + 0x19, 0, 0);
    }
    BootCard_Run(2);
    res = Sprite_Unpack(((u8 * __ptr32 __uptr )(gMenuArc0) + ((((u32 * __ptr32 __uptr )(gMenuArc0))[3] >> 2) << 2)), 0, 0);
    if ((Port_NetFixedStart() || !Port_Setting("skip_logos", 0))) {
        Logo_ShowAll(res);
    }


    if (!Port_NetFixedStart() && Port_Setting("show_credits_at_startup", 1)) {
        extern void Port_StartupCreditsFrame(int frame);
        s32 frame;
        for (frame = 1; frame <= 240; frame++) {
            Port_StartupCreditsFrame(frame);
            Gfx_BeginFrame();
            Pad_Update();
            File_WaitPartitionTimeout(2);
            ColorFade_Draw();
            Gfx_EndFrame(1);
            Dma_Flush();
            File_Stub264D90();
        }
        Port_StartupCreditsFrame(0);
        Dma_ResetBuffers();
    }

    if (res != 0) {
        Heap_Free(res);
    }
    if (gMenuArc0 != 0) {
        Heap_Free(gMenuArc0);
        gMenuArc0 = 0;
    }
    FirstRun_WaitPartition(2);
    if ((Port_NetFixedStart() || !Port_Setting("skip_intro", 0))) {
        Movie_PlayOpening();
    }
    PadWatch_SetEnabled(1);
    return 1;
}


s32 FirstRun_WaitPad() {
    Pad_Update();
    if (gPad[0].status == 0xFF) {
        do {
            Gfx_BeginFrame();
            Pad_Update();
            File_WaitPartitionTimeout(2);
            ColorFade_Draw();
            Gfx_EndFrame(1);
            Dma_Flush();
            File_Stub264D90();
        } while (gPad[0].status == 0xFF);
        Dma_ResetBuffers();
    }
    sceGsSyncPath(0, 0);
    return 1;
}
