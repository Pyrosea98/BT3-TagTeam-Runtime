# 1 "/src/port/build/gen/src/src/menu/menu_h_d.c"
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
# 1 "/src/port/build/gen/src/src/menu/menu_h_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/menu/menu_h_d.c" 2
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
# 3 "/src/port/build/gen/src/src/menu/menu_h_d.c" 2
# 1 "include/menu/menu_i.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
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
# 4 "/src/port/build/gen/src/src/menu/menu_h_d.c" 2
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
# 5 "/src/port/build/gen/src/src/menu/menu_h_d.c" 2

Train * __ptr32 __uptr gTrain = 0;
# 16 "/src/port/build/gen/src/src/menu/menu_h_d.c"
s32 Train_IsCleared(s32 class, s32 lesson) {
    return ((MSaveTrain * __ptr32 __uptr )gSaveData)->trainClear[class] & (1 << lesson);
}


s32 Train_IsClassCleared(s32 class) {
    s32 n;
    s32 i;

    if (class == 0) {
        n = gTrain->count[0];
    } else if (class == 1) {
        n = gTrain->count[1];
    } else if (class == 2) {
        n = gTrain->count[2];
    } else {
        n = 0;
    }
    for (i = 0; i < n; i++) {
        if (!Train_IsCleared(class, i)) {
            return 0;
        }
    }
    return 1;
}


s32 Train_IsAllCleared(void) {
    if (Train_IsClassCleared(0) && Train_IsClassCleared(1) && Train_IsClassCleared(2)) {
        return 1;
    }
    return 0;
}


void Train_CopyCursor(s32 *dst, s32 *src) {
    s32 i;

    for (i = 0; i < 5; i++) {
        dst[i] = src[i];
    }
}


static inline void Train_ClipGoto(char *fmt, s32 n, s32 on) {
    MFlashRef ref;
    char name[256];
    MFlash * __ptr32 __uptr flash = &gTrain->flash[0];

    sprintf(name, fmt, n + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
    } else {
        Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
    }
}


void Train_PlateGoto(s32 plate, s32 on) {
    Train_ClipGoto("mc_menu_plate_%d", plate, on);
}


void Train_Plate2Goto(s32 plate, s32 on) {
    Train_ClipGoto("mc_menu_plate_2_%d", plate, on);
}


void Train_CursorGoto(s32 on) {
    switch (gTrain->level) {
    case 0:
    case 1:
        Train_PlateGoto(gTrain->sel[gTrain->level], on);
        break;
    case 2:
        Train_Plate2Goto(gTrain->saved[gTrain->sel[1]], on);
        break;
    case 3:
    case 4:
    case 5:
        break;
    }
}


void Train_DrawClearIcon(void) {
    MFlashRef ref;
    MFlash * __ptr32 __uptr flash = &gTrain->flash[0];

    if (gTrain->level == 3 || gTrain->level == 4) {
        if (Train_IsCleared(gTrain->sel[1], gTrain->row + gTrain->top)) {
            Flash_FindLabel(flash, 0, "mc_icon_training_clear_in", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, "mc_menu_plate_2_5", "mc_icon_training_clear", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
        } else {
            Flash_FindLabel(flash, 0, "mc_icon_training_clear_in", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, "mc_menu_plate_2_5", "mc_icon_training_clear", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    } else if (gTrain->level == 5 || gTrain->level == 2) {
        Flash_FindLabel(flash, 0, "mc_icon_training_clear_in", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 1);
        Flash_FindLabel(flash, "mc_menu_plate_2_5", "mc_icon_training_clear", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
}


static inline void Train_SetUv(MFlash *flash, char *parent, char *name, MFlashUv *uv) {
    MFlashRef ref;

    Flash_FindLabel(flash, parent, name, &ref);
    Flash_ClipSetUv(flash, &ref, uv);
}


void Train_DrawPlates(void) {
    MFlashRef ref;
    char name[256];
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &gTrain->flash[0];
    s32 tex;
    s32 i;

    switch (gTrain->level) {
    case 0:
        tex = 0;
        break;
    case 1:
        tex = gTrain->level * 2;
        break;
    default:
        tex = 0;
        break;
    }
    for (i = 0; i < 6; i++) {
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetTex(flash, &ref, tex);
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetTex(flash, &ref, tex);
        uv.x0 = 0;
        uv.x1 = 0x200;
        uv.y0 = i * 0x20;
        uv.y1 = i * 0x20 + 0x20;
        Train_SetUv(flash, name, "mc_menu_text_on", &uv);
        Train_SetUv(flash, name, "mc_menu_text_off", &uv);
        Flash_FindLabel(flash, name, "mc_icon_wii_style", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
}


void Train_DrawList(void) {
    MFlashRef ref;
    char name[256];
    MFlash * __ptr32 __uptr flash = &gTrain->flash[0];
    s32 i;
    s32 lesson;
    s32 line;

    for (i = 0; i < 5; i++) {
        sprintf(name, "mc_menu_plate_2_%d", i + 1);
        if (i == 3) {
            lesson = gTrain->extra;
        } else if (i == 4) {
            lesson = gTrain->extra2;
        } else {
            lesson = gTrain->top + i;
        }
        line = gTrain->nameLine[gTrain->sel[1]][lesson];
        Flash_FindLabel(flash, name, "mc_dammy_text", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, line, &gTrain->box[i]);
        Flash_FindLabel(flash, name, "mc_icon_training_clear", &ref);
        if (i != 4) {
            if (Train_IsCleared(gTrain->sel[1], lesson)) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
    }
}


void Train_ScissorOn(void) {
    Sprite_SetScissor(0, 0x200, 0x4F, 0x12F);
}


void Train_ScissorOff(void) {
    Sprite_SetScissor(0, 0x1FF, 0, 0x1BF);
}


void Train_SetClip(void) {
    MFlashRef ref;

    Flash_FindLabel(&gTrain->flash[0], 0, "mc_ss_speace", &ref);
    Flash_ClipGetPos(&gTrain->flash[0], &ref, &gTrain->clipX, &gTrain->clipY);
    Flash_ClipSetCallbackA(&gTrain->flash[0], &ref, Train_ScissorOn, 0);
    Flash_ClipSetCallbackB(&gTrain->flash[0], &ref, Train_ScissorOff, 0);
    Flash_FindLabel(&gTrain->flash[0], 0, "mc_ss_dammy", &ref);
    Flash_ClipGetPos(&gTrain->flash[0], &ref, &gTrain->clipX, &gTrain->clipY);
    Flash_ClipSetCallbackA(&gTrain->flash[0], &ref, Train_ScissorOn, 0);
    Flash_ClipSetCallbackB(&gTrain->flash[0], &ref, Train_ScissorOff, 0);
}


void Train_HideArrow(s32 up) {
    MFlashRef ref;
    char parent[256];
    char name[256];

    if (up) {
        strcpy(parent, "mc_yajirusi_up");
        strcpy(name, "mc_yajirusi_icon_up");
    } else {
        strcpy(parent, "mc_yajirusi_down");
        strcpy(name, "mc_yajirusi_icon_down");
    }
    Flash_FindLabel(&gTrain->flash[0], parent, name, &ref);
    Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 0);
}


void Train_DrawArrows(void) {
    MFlashUv uv;

    uv.x0 = 0;
    uv.x1 = 0x20;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    Train_SetUv(&gTrain->flash[0], "mc_yajirusi_up", "mc_yajirusi_icon_up", &uv);
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    uv.y0 = 0x20;
    uv.y1 = 0x40;
    Train_SetUv(&gTrain->flash[0], "mc_yajirusi_down", "mc_yajirusi_icon_down", &uv);
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    uv.y0 = 0;
    uv.y1 = 0x20;
    Train_SetUv(&gTrain->flash[0], "mc_yajirusi_right", "mc_yajirusi_icon_right", &uv);
    if (gTrain->top == 0) {
        Train_HideArrow(1);
    } else if (gTrain->top == gTrain->count[gTrain->sel[1]] - 3) {
        Train_HideArrow(0);
    }
    {
        MFlashRef ref;

        Flash_FindLabel(&gTrain->flash[0], 0, "mc_ss_next_2", &ref);
        if (gTrain->page >= gTrain->pageNum - 1) {
            Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 0);
        } else {
            Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 1);
        }
        Flash_FindLabel(&gTrain->flash[0], 0, "mc_ss_next", &ref);
        Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 0);
    }
}


static inline s32 Train_Clamp(s32 *v, s32 lo, s32 hi) {
    if (*v < lo) {
        *v = lo;
        return 1;
    }
    if (*v > hi) {
        *v = hi;
        return 1;
    }
    return 0;
}


static inline s32 Train_IsOutside(s32 *v, s32 lo, s32 hi) {
    if (*v < lo) {
        return 1;
    }
    if (*v > hi) {
        return 1;
    }
    return 0;
}


static inline void Train_Wrap(s32 *v, s32 lo, s32 hi) {
    if (*v < lo) {
        *v = hi;
    } else if (*v > hi) {
        *v = lo;
    }
}
# 325 "/src/port/build/gen/src/src/menu/menu_h_d.c"
s32 Train_MoveRow(s32 dir) {
    char name[256];
    s32 line;
    s32 lesson;
    s32 hi;

    hi = gTrain->count[gTrain->sel[1]] - 1;
    lesson = gTrain->row + gTrain->top + dir;
    if (Train_IsOutside(&lesson, 0, hi)) {
        return 0;
    }
    Train_Plate2Goto(gTrain->row, 0);
    gTrain->row += dir;
    if (Train_Clamp(&gTrain->row, 0, 3 - 1)) {
        gTrain->top += dir;
        if (!Train_Clamp(&gTrain->top, 0, gTrain->count[gTrain->sel[1]] - 3)) {
            switch (dir) {
            case 1:
                Flash_GotoLabel(&gTrain->flash[0], "fl_class_menu_up", 1);
                gTrain->extra = gTrain->top - 1;
                break;
            case -1:
                Flash_GotoLabel(&gTrain->flash[0], "fl_class_menu_down", 1);
                gTrain->extra = gTrain->top + 3;
                break;
            }
        }
    }
    sprintf(name, "mc_menu_plate_2_%d", gTrain->row + 1);
    Train_Plate2Goto(gTrain->row, 1);
    Snd_PlaySe(1, 0);
    line = gTrain->voiceTbl[gTrain->sel[1]][gTrain->row + gTrain->top];
    if (gTrain->level == 0) { Voice_PlayWithSubtitle(gTrain->subtitlesA, 0x87BD, line); } else { Voice_PlayWithSubtitle(gTrain->subtitlesB, 0x8278, line); } gTrain->voiceLine = line;
    return 1;
}


void Train_NextRow(void) {
    char name[256];
    s32 line;

    Train_Plate2Goto(gTrain->row, 0);
    gTrain->row++;
    if (Train_Clamp(&gTrain->row, 0, 3 - 1)) {
        gTrain->top++;
    }
    if (!Train_Clamp(&gTrain->top, 0, gTrain->count[gTrain->sel[1]] - 3)) {
        gTrain->extra = gTrain->top - 1;
    }
    sprintf(name, "mc_menu_plate_2_%d", gTrain->row + 1);
    Train_Plate2Goto(gTrain->row, 1);
    line = gTrain->voiceTbl[gTrain->sel[1]][gTrain->row + gTrain->top];
    if (gTrain->level == 0) { Voice_PlayWithSubtitle(gTrain->subtitlesA, 0x87BD, line); } else { Voice_PlayWithSubtitle(gTrain->subtitlesB, 0x8278, line); } gTrain->voiceLine = line;
}


void Train_MoveCursor(s32 dir) {
    s32 d = 0;
    s32 line;

    switch (dir) {
    case 0:
        d = -1;
        break;
    case 1:
        d = 1;
        break;
    }
    switch (gTrain->level) {
    case 0:
        Train_CursorGoto(0);
        gTrain->sel[gTrain->level] += d;
        Train_Wrap(&gTrain->sel[gTrain->level], 0, 1);
        Train_CursorGoto(1);
        Snd_PlaySe(1, 0);
        line = gTrain->sel[0] + 2;
        if (gTrain->level == 0) { Voice_PlayWithSubtitle(gTrain->subtitlesA, 0x87BD, line); } else { Voice_PlayWithSubtitle(gTrain->subtitlesB, 0x8278, line); } gTrain->voiceLine = line;
        break;
    case 1:
        Train_CursorGoto(0);
        gTrain->sel[gTrain->level] += d;
        Train_Wrap(&gTrain->sel[gTrain->level], 0, 2);
        Train_CursorGoto(1);
        Snd_PlaySe(1, 0);
        line = gTrain->sel[1] + 1;
        if (gTrain->level == 0) { Voice_PlayWithSubtitle(gTrain->subtitlesA, 0x87BD, line); } else { Voice_PlayWithSubtitle(gTrain->subtitlesB, 0x8278, line); } gTrain->voiceLine = line;
        break;
    case 2:
        Train_MoveRow(d);
        break;
    case 3:
    case 4:
    case 5:
        break;
    }
}
# 435 "/src/port/build/gen/src/src/menu/menu_h_d.c"
static inline void Train_Say(s32 line) {
    if (gTrain->level == 0) {
        Voice_PlayWithSubtitle(gTrain->subtitlesA, 0x87BD, line);
    } else {
        Voice_PlayWithSubtitle(gTrain->subtitlesB, 0x8278, line);
    }
    gTrain->voiceLine = line;
}





void Train_RestoreScroll(void) {
    s32 * __ptr32 __uptr scroll = &gTrain->top;
    s32 top;

    scroll[0] = gTrain->saved[gTrain->sel[1]];
    top = gTrain->count[gTrain->sel[1]] - 3;
    if (top < gTrain->saved[gTrain->sel[1]]) {
        scroll[0] = top;
        scroll[1] = 3 - (gTrain->count[gTrain->sel[1]] - gTrain->saved[gTrain->sel[1]]);
    } else {
        scroll[1] = 0;
    }
}


void Train_SaveCursor(void) {
    gTrain->saved[gTrain->sel[1]] = gTrain->row + gTrain->top;
}
# 492 "/src/port/build/gen/src/src/menu/menu_h_d.c"
static inline TrainLesson *Train_ClassLessons(TrainTbl *tbl, s32 class) {
    TrainLesson * __ptr32 __uptr p = 0;

    switch (class) {
    case 0:
        p = tbl->lessons;
        break;
    case 1:
        p = tbl->lessons + 13;
        break;
    case 2:
        p = tbl->lessons + 13 + 11;
        break;
    }
    return p;
}


static inline s32 Train_IsSkipped(TrainTbl *tbl, u32 page) {
    s32 found = 0;
    u32 i;

    for (i = 0; i < tbl->skipNum; i++) {
        if (tbl->skip[i] == page) {
            found = 1;
        }
    }
    return found;
}


void Train_BuildLists(TrainTbl *tbl, TrainLists *out) {
    s32 class;

    for (class = 0; class < 3; class++) {
        TrainLesson * __ptr32 __uptr p = Train_ClassLessons(tbl, class);
        s32 count = 0;

        while (1) {
            s32 n = 0;
            u32 page;

            for (page = p->firstPage; page < p->pageNum + p->firstPage; page++) {
                if (!Train_IsSkipped(tbl, page)) {
                    out->pages[class][count][n] = page;
                    n++;
                }
            }
            if (n != 0) {
                out->pageCount[class][count] = n;
                out->nameLine[class][count] = p->id;
                out->voiceTbl[class][count] = p->voice;
                count++;
            }
            if (p->flags & 4) {
                break;
            }
            p++;
        }
        out->count[class] = count;
    }
}

                                                               ;


void Train_DrawTitle(void) {
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &gTrain->flash[0];

    uv.y0 = gTrain->sel[1] * 0x40;
    uv.y1 = uv.y0 + 0x40;
    uv.x0 = 0;
    uv.x1 = 0x100;
    Train_SetUv(flash, 0, "mc_title_class", &uv);
}


void Train_DrawIconWin(void) {
    if (gTrain->level == 1) {
        IconWin_SetIcon(2);
    } else {
        IconWin_SetIcon(0);
    }
    IconWin_Draw();
}


void Train_DrawBg(void) {
    MFlashRef ref;
    MFlashUv uv;

    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x200;
    uv.y1 = 0x80;
    Flash_FindLabel(&gTrain->flash[0], 0, "mc_bg_cloud", &ref);
    FlashAnim_Scroll(&gTrain->flash[0], &ref, &uv, &gTrain->cloud, 0, 0xc22e44p-28f, 0x0p0f);
    Sprite_DrawPicture(gTrain->bg, 0, 0, 0x80);
}


void Train_DrawGuides(void) {
    MFlashRef ref;
    char guide[2][0x100] = {"mc_guide_saiyaman", "mc_guide_bidel"};
    char eye[2][0x100] = {"", "mc_guide_%c_bidel_eye"};
    char mouth[2][0x100] = {"mc_guide_%c_saiyaman_mouth", "mc_guide_%c_bidel_mouth"};
    char name[0x100];
    s32 who;
    s32 i;

    who = gTrain->level != 0;
    for (i = 0; i < 2; i++) {
        sprintf(name, eye[i], gTrain->pose[i] == 0 ? 'b' : 'a');
        Flash_FindLabel(&gTrain->flash[0], 0, name, &ref);
        Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 0);
        sprintf(name, eye[i], gTrain->pose[i] + 'a');
        if (who == i) {
            Flash_FindLabel(&gTrain->flash[0], 0, name, &ref);
            FlashAnim_Blink(&gTrain->flash[0], &ref, &gTrain->guide.blink[i], 0);
            sprintf(name, mouth[i], gTrain->pose[i] == 0 ? 'b' : 'a');
            Flash_FindLabel(&gTrain->flash[0], 0, name, &ref);
            Flash_ClipSetFlags(&gTrain->flash[0], &ref, 2, 0);
            sprintf(name, mouth[i], gTrain->pose[i] + 'a');
            Flash_FindLabel(&gTrain->flash[0], 0, name, &ref);
            if (Voice_GetStat(0) == 3) {
                FlashAnim_Talk(&gTrain->flash[0], &ref, &gTrain->guide.talk[i], 0);
            } else {
                FlashAnim_ShowNext2(&gTrain->flash[0], &ref, 0);
            }
        }
        Flash_FindLabel(&gTrain->flash[0], 0, guide[i], &ref);
        Flash_ClipSetTex(&gTrain->flash[0], &ref, gTrain->pose[i]);
    }
}





static inline u8 *Train_Section(s32 n, const char *host) {
    return ((u8 * __ptr32 __uptr )(gTrain->res) + ((((u32 * __ptr32 __uptr )(gTrain->res))[n] >> 2) << 2));
}
# 643 "/src/port/build/gen/src/src/menu/menu_h_d.c"
void Train_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gTrain = Heap_Alloc(0x1BE0, 0x20, 0, 2);
    memset(gTrain, 0, 0x1BE0);
    gTrain->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc6) + ((((u32 * __ptr32 __uptr )(gMenuArc6))[section] >> 2) << 2));
    gTrain->res = Sprite_Unpack(gTrain->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )Train_Section(2, "host:data/test/ut/" "ut_bg_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->bg = res;
    res = (MTexRes * __ptr32 __uptr )Train_Section(7, "host:data/test/ut/" "ut_select_tex_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[0] = ((res)->tex + (0) * 0x40);
    gTrain->tex[5] = ((res)->tex + (1) * 0x40);
    gTrain->tex[6] = ((res)->tex + (2) * 0x40);
    gTrain->tex[7] = ((res)->tex + (3) * 0x40);
    gTrain->tex[18] = ((res)->tex + (4) * 0x40);
    gTrain->tex[19] = ((res)->tex + (5) * 0x40);
    gTrain->tex[21] = ((res)->tex + (6) * 0x40);
    gTrain->tex[22] = ((res)->tex + (7) * 0x40);
    gTrain->tex[23] = ((res)->tex + (8) * 0x40);
    gTrain->tex[24] = ((res)->tex + (9) * 0x40);
    gTrain->tex[27] = ((res)->tex + (10) * 0x40);
    gTrain->tex[28] = ((res)->tex + (11) * 0x40);
    gTrain->tex[29] = ((res)->tex + (12) * 0x40);
    gTrain->tex[30] = ((res)->tex + (13) * 0x40);
    gTrain->tex[32] = ((res)->tex + (14) * 0x40);
    gTrain->tex[33] = ((res)->tex + (15) * 0x40);
    res = (MTexRes * __ptr32 __uptr )Train_Section(6, "host:data/test/ut/" "UT/ut_select_tex_chara_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[1] = ((res)->tex + (0) * 0x40);
    gTrain->tex[2] = ((res)->tex + (1) * 0x40);
    gTrain->tex[3] = ((res)->tex + (2) * 0x40);
    gTrain->tex[4] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )Train_Section(9, "host:data/test/ut/" "ut_select_text_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[25] = ((res)->tex + (0) * 0x40);
    gTrain->tex[26] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )Train_Section(8, "host:data/test/ut/" "ut_select_text_class_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[31] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )Train_Section(4, "host:data/test/ut/" "ut_guide_saiyaman_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[10] = ((res)->tex + (0) * 0x40);
    gTrain->tex[12] = ((res)->tex + (2) * 0x40);
    gTrain->tex[11] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )Train_Section(3, "host:data/test/ut/" "ut_guide_bidel_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    gTrain->tex[13] = ((res)->tex + (0) * 0x40);
    gTrain->tex[16] = ((res)->tex + (2) * 0x40);
    gTrain->tex[14] = ((res)->tex + (4) * 0x40);
    gTrain->tex[17] = ((res)->tex + (6) * 0x40);
    gTrain->tex[15] = ((res)->tex + (8) * 0x40);
    gTrain->tex[20] = 0;
    ({ __auto_type __r2l1 = (gTrain->tex); __auto_type __r2l2 = (Train_Section(1, "host:data/test/ut/" "UltimateTraining_top_PS2_.fod")); __auto_type __r2l3 = (&gTrain->flash[0]); Flash_Create(__r2l3, __r2l2, __r2l1); });
    Flash_Play(&gTrain->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )Train_Section(5, "host:data/test/ut/" "ut_title_JP_PS2_.dbt"); Res_RelocateOffsets(&res, res, res);
    ({ __auto_type __r2l4 = (res); __auto_type __r2l5 = (Train_Section(10, "host:data/test/ut/" "if_title_line_PS2_.pak")); IconWin_Init(__r2l5, __r2l4); });
    gTrain->msgText[0] = Train_Section(14, "host:data/test/ut/" "ut_msg_JP_PS2_.pak");
    gTrain->msgText[1] = Train_Section(15, "host:data/test/ut/" "bt_msg_JP_PS2_.pak");
    ({ __auto_type __r2l6 = ((s32)gTrain->unk3CC); __auto_type __r2l7 = (gTrain->msgText[0]); __auto_type __r2l8 = (Train_Section(11, "host:data/test/ut/" "if_msg_window_PS2_.pak")); MsgWin_Init(__r2l8, __r2l7, 0, __r2l6); });
    gTrain->subtitlesA = Train_Section(12, "host:data/test/ut/" "utraining_lips_PS2_.pak");
    gTrain->subtitlesB = Train_Section(13, "host:data/test/ut/" "btutorial_lips_PS2_.pak");
    gTrain->text = Train_Section(16, "host:data/test/ut/" "font_Training_JP_PS2_.pak");
    for (i = 0; i < 5; i++) {
        TextBox_Init(&gTrain->box[i], gTrain->text, 2);
        TextBox_SetLineOffsets(&gTrain->box[i], 9, 0, 0, 0, 0);
        TextBox_SetMaxSize(&gTrain->box[i], 0x100, 0x40);
        TextBox_SetUnkC(&gTrain->box[i], 0xA, 4);
    }
    gTrain->pageText = Train_Section(17, "host:data/test/ut/" "font_BattleTutorial_JP_PS2_.dat");
    gTrain->tbl.lessons = (TrainLesson * __ptr32 __uptr )Train_Section(22, "host:data/test/ut/" "ut_normal_index_data_PS2_.dat");
    gTrain->tbl.skip = (s32 * __ptr32 __uptr )(Train_Section(24, "host:data/test/ut/" "tu_noraml_botu_PS2_.dat") + 0x10);
    gTrain->tbl.skipNum = *(u32 * __ptr32 __uptr )Train_Section(24, "host:data/test/ut/" "tu_noraml_botu_PS2_.dat");
    gTrain->tbl.noImage = (s32 * __ptr32 __uptr )(Train_Section(26, "host:data/test/ut/" "tu_noraml_notexture_PS2_.dat") + 0x10);
    gTrain->tbl.noImageNum = *(u32 * __ptr32 __uptr )Train_Section(26, "host:data/test/ut/" "tu_noraml_notexture_PS2_.dat");
    gTrain->imageFile = Heap_Alloc(0xE000, 0x40, 0, 2);
    gTrain->imageRes = Heap_Alloc(0x10800, 0x20, 0, 2);
    gTrain->unk430 = Heap_Alloc(0x10800, 0x20, 0, 2);
    for (i = 0; i < 2; i++) {
        gTrain->guide.blink[i] = Rand_Range(0x20);
    }
    gTrain->unk46C = 0x1E;
    gTrain->voiceLine = -1;
    Train_BuildLists(&gTrain->tbl, (TrainLists * __ptr32 __uptr )gTrain->pages);
}


void Train_Term(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gTrain->flash[i]);
    }
    if (gTrain->imageFile != 0) {
        Heap_Free(gTrain->imageFile);
        gTrain->imageFile = 0;
    }
    if (gTrain->imageRes != 0) {
        Heap_Free(gTrain->imageRes);
        gTrain->imageRes = 0;
    }
    if (gTrain->unk430 != 0) {
        Heap_Free(gTrain->unk430);
        gTrain->unk430 = 0;
    }
    MsgWin_Term();
    IconWin_Term();
    if (gTrain->res != 0) {
        Heap_Free(gTrain->res);
        gTrain->res = 0;
    }
    if (gTrain != 0) {
        Heap_Free(gTrain);
        gTrain = 0;
    }
}






void Train_Update(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gTrain->flash[i]);
    }
    if (!(gTrain->flags & 0x20)) {
        gTrain->flags |= 0x20;
        Train_Plate2Goto(4, 1);
        if (((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags & 4) {
            Train_CopyCursor(gTrain->sel, ((MenuProgressTrain * __ptr32 __uptr )gProgress)->cursor);
            Train_RestoreScroll();
            MsgWin_SetText(gTrain->msgText[1]);
            Flash_GotoLabel(&gTrain->flash[0], "fl_clear_in", 1);
            gTrain->level = 5;
            gTrain->extra2 = (gTrain->row + gTrain->top);
            MsgWin_Open();
        } else if (((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags & 8) {
            Train_CopyCursor(gTrain->sel, ((MenuProgressTrain * __ptr32 __uptr )gProgress)->cursor);
            Train_RestoreScroll();
            MsgWin_SetText(gTrain->msgText[1]);
            Flash_GotoLabel(&gTrain->flash[0], "fl_clear_in_2", 1);
            gTrain->level = 2;
            Train_RestoreScroll();
            Train_NextRow();
            MsgWin_Open();
        } else {
            MsgWin_Open();
            IconWin_Open();
            Flash_GotoLabel(&gTrain->flash[0], "fl_in_1", 1);
            MsgWin_SetText(gTrain->msgText[0]);
            gTrain->level = 0;
        }
    } else if (gTrain->flash[0].flags & 2) {
        if (!(gTrain->flags & 0x40)) {
            gTrain->flags |= 0x40;
            if (((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags & 0x10) {
                Train_Say(gTrain->sel[0] + 2);
                Train_CursorGoto(1);
            } else if (((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags & 8) {
                Train_Say(gTrain->voiceTbl[gTrain->sel[1]][(gTrain->row + gTrain->top)]);
            } else if (((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags & 4) {
                Train_Say(0x39);
            } else {
                Train_Say(0);
                Train_CursorGoto(1);
            }
            ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags = 0;
        }
    }
}


void Train_Draw(void) {
    MFlashRef ref;
    s32 i = 0;

    Flash_FindLabel(&gTrain->flash[0], 0, "mc_ss_speace", &ref);
    Flash_ClipSetAlpha(&gTrain->flash[0], &ref, gTrain->imageAlpha);
    Train_DrawPlates();
    Train_DrawArrows();
    Train_DrawList();
    Train_DrawClearIcon();
    if (!(gTrain->flags & 8)) {
        Train_SetClip();
    }
    Train_DrawGuides();
    Train_DrawBg();
    Train_DrawTitle();
    for (; i < 1; i++) {
        Flash_Draw(&gTrain->flash[i]);
    }
    Train_DrawIconWin();
    MsgWin_Draw(0, 0, gTrain->voiceLine);
}





s32 Train_CheckLeave(void) {
    if (gTrain->flags & 8) {
        if (!(gTrain->flags & 0x10)) {
            if (gTrain->voiceLine != 6) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                gTrain->flags |= 0x10;
            } else if (Voice_GetStat(0) == 5 || (gPad[0].gamePressed & 0x00000200) ||
                       (gPad[0].gamePressed & 0x00000400)) {
                if (gPad[0].gamePressed & 0x00000200) {
                    Snd_PlaySe(1, 1);
                } else if (gPad[0].gamePressed & 0x00000400) {
                    Snd_PlaySe(1, 2);
                }
                ColorFade_StartOut(0, 0, 0, 0x14);
                gTrain->flags |= 0x10;
            }
        }
        if (gTrain->flags & 0x10) {
            if (ColorFade_IsFadingOut()) {
                Voice_FadeOutStep(0);
                if (gTrain->result == 0) {
                    Bgm_FadeOutStep();
                }
            } else {
                return 1;
            }
        }
    }
    return 0;
}


static inline TrainLesson *Train_FindLesson(void) {
    TrainLesson * __ptr32 __uptr p = 0;
    s32 num = 0;
    s32 i;

    switch (gTrain->sel[1]) {
    case 0:
        p = gTrain->tbl.lessons;
        num = 13;
        break;
    case 1:
        num = 11;
        p = gTrain->tbl.lessons + 13;
        break;
    case 2:
        num = 14;
        p = gTrain->tbl.lessons + 13 + 11;
        break;
    }
    for (i = 0; i < num; i++) {
        if (p[i].id == gTrain->nameLine[gTrain->sel[1]][(gTrain->row + gTrain->top)]) {
            return &p[i];
        }
    }
    return 0;
}


static inline s32 Train_FindLessonIndex(void) {
    TrainLesson * __ptr32 __uptr p = 0;
    s32 num = 0;
    s32 i;

    switch (gTrain->sel[1]) {
    case 0:
        p = gTrain->tbl.lessons;
        num = 13;
        break;
    case 1:
        num = 11;
        p = gTrain->tbl.lessons + 13;
        break;
    case 2:
        num = 14;
        p = gTrain->tbl.lessons + 13 + 11;
        break;
    }
    for (i = 0; i < num; i++) {
        if (p[i].id == gTrain->nameLine[gTrain->sel[1]][(gTrain->row + gTrain->top)]) {
            break;
        }
    }
    return i;
}


static inline s32 Train_PageHasImage(void) {
    u32 i;

    for (i = 0; i < gTrain->tbl.noImageNum; i++) {
        if (gTrain->voiceLine == gTrain->tbl.noImage[i]) {
            return 0;
        }
    }
    return 1;
}





void Train_Input(void) {
    s32 done;

    if (!(gTrain->flash[0].flags & 2)) {
        return;
    }
    if (gTrain->flags & 8) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    switch (gTrain->level) {
    case 0:
        if (Voice_GetStat(0) == 5 && gTrain->voiceLine == 0) {
            Train_Say(1);
        } else if (Voice_GetStat(0) == 5 && gTrain->voiceLine == 1) {
            Train_Say(gTrain->sel[0] + 2);
        }
        if (gPad[0].gameRepeat & 0x00000008) {
            Train_MoveCursor(0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            Train_MoveCursor(1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            switch (gTrain->sel[gTrain->level]) {
            case 0:
                gTrain->result = 0x2D;
                gTrain->flags |= 8;
                Train_CopyCursor(((MenuProgressTrain * __ptr32 __uptr )gProgress)->cursor, gTrain->sel);
                Flash_GotoLabel(&gTrain->flash[0], "fl_cancel_1", 1);
                ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags |= 0x10;
                break;
            case 1:
                Train_CursorGoto(0);
                gTrain->level = 1;
                Flash_GotoLabel(&gTrain->flash[0], "fl_class_in", 1);
                Train_CursorGoto(1);
                Train_Say(0);
                MsgWin_SetText(gTrain->msgText[1]);
                break;
            }
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            Flash_GotoLabel(&gTrain->flash[0], "fl_cancel_1", 1);
            gTrain->flags |= 8;
            gTrain->result = 0;
            Snd_PlaySe(1, 2);
            Train_Say(6);
        }
        break;
    case 1:
        if (Voice_GetStat(0) == 5 && gTrain->voiceLine == 0) {
            Train_Say(gTrain->sel[1] + 1);
        }
        if (gPad[0].gameRepeat & 0x00000008) {
            Train_MoveCursor(0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            Train_MoveCursor(1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Train_CursorGoto(0);
            Train_RestoreScroll();
            gTrain->level = 2;
            Flash_GotoLabel(&gTrain->flash[0], "fl_class_menu_in", 1);
            IconWin_Close();
            Train_Plate2Goto(gTrain->row, 1);
            Train_Say(9);
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x00000400) {
            Train_CursorGoto(0);
            gTrain->level = 0;
            Flash_GotoLabel(&gTrain->flash[0], "fl_class_cancel", 1);
            Train_CursorGoto(1);
            Train_Say(gTrain->sel[0] + 2);
            MsgWin_SetText(gTrain->msgText[0]);
            Snd_PlaySe(1, 2);
        }
        break;
    case 2:
        if (Voice_GetStat(0) == 5 && gTrain->voiceLine == 9) {
            Train_Say(gTrain->voiceTbl[gTrain->sel[1]][(gTrain->row + gTrain->top)]);
        }
        if (gPad[0].gameRepeat & 0x00000008) {
            Train_MoveCursor(0);
        } else if (gPad[0].gameRepeat & 0x00000004) {
            Train_MoveCursor(1);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Train_Plate2Goto(gTrain->row, 0);
            gTrain->level = 3;
            Flash_GotoLabel(&gTrain->flash[0], "fl_class_menu_2", 1);
            Snd_PlaySe(1, 1);
            Train_Say(Rand_Range(4) + 0x35);
            gTrain->pose[1] = 1;
            gTrain->extra2 = (gTrain->row + gTrain->top);
        }
        if (gPad[0].gamePressed & 0x00000400) {
            Train_Plate2Goto(gTrain->row, 0);
            gTrain->level = 1;
            Flash_GotoLabel(&gTrain->flash[0], "fl_class_menu_out", 1);
            Train_CursorGoto(1);
            Train_SaveCursor();
            IconWin_Open();
            Snd_PlaySe(1, 2);
            Train_Say(gTrain->sel[1] + 1);
        }
        break;
    case 3:
        if ((((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x35)) || (((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x36)) || (((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x37)) || (((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x38))) {
            if (gPad[0].gamePressed & 0x00000200) {
                Snd_PlaySe(1, 1);
            }
            gTrain->level = 4;
            Flash_GotoLabel(&gTrain->flash[0], "fl_ss_view_in", 1);
            gTrain->page = 0;
            MsgWin_SetBoxParam(0, 5);
            FontIcon_SetPadType(0);
            MsgWin_SetText(gTrain->pageText);
            gTrain->voiceLine = gTrain->pages[gTrain->sel[1]][(gTrain->row + gTrain->top)][gTrain->page];
            gTrain->pageNum = gTrain->pageCount[gTrain->sel[1]][(gTrain->row + gTrain->top)];
            FontIcon_ResetAnim();
            gTrain->flags |= 1;
        }
        break;
    case 4:
        if (gPad[0].gamePressed & 0x00000200) {
            gTrain->page++;
            gTrain->pose[1] = 0;
            if (gTrain->page < gTrain->pageNum) {
                gTrain->voiceLine = gTrain->pages[gTrain->sel[1]][(gTrain->row + gTrain->top)][gTrain->page];
                if (Train_PageHasImage()) {
                    gTrain->flags |= 1;
                    Flash_GotoLabel(&gTrain->flash[0], "fl_ss_view", 1);
                }
                FontIcon_ResetAnim();
                Snd_PlaySe(2, 0x29);
            } else {
                u8 flags = Train_FindLesson()->flags;

                Snd_PlaySe(1, 1);
                if ((((u8)((flags) & 1)) || (flags & 2)) && gTrain->voiceLine == 0x28) {
                    gTrain->result = 1;
                    Train_SaveCursor();
                    Train_CopyCursor(((MenuProgressTrain * __ptr32 __uptr )gProgress)->cursor, gTrain->sel);
                    gTrain->flags |= 8;
                    if (Train_IsCleared(gTrain->sel[1], (gTrain->row + gTrain->top))) {
                        ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags |= 8;
                    } else {
                        ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags |= 4;
                    }
                } else if (((u8)((flags) & 1)) || (flags & 2)) {
                    gTrain->voiceLine = 0x28;
                    MsgWin_SetText(gTrain->text);
                } else {
                    gTrain->voiceLine = -1;
                    MsgWin_SetBoxParam(0, 0);
                    MsgWin_SetText(gTrain->msgText[1]);
                    if (Train_IsCleared(gTrain->sel[1], (gTrain->row + gTrain->top))) {
                        gTrain->level = 2;
                        Flash_GotoLabel(&gTrain->flash[0], "fl_ss_view_out", 1);
                        Train_NextRow();
                        Train_Say(gTrain->voiceTbl[gTrain->sel[1]][(gTrain->row + gTrain->top)]);
                    } else {
                        gTrain->level = 5;
                        Flash_GotoLabel(&gTrain->flash[0], "fl_clear_in_1", 1);
                        Train_Say(0x39);
                    }
                }
            }
        } else if (gPad[0].gamePressed & 0x00000400) {
            gTrain->pose[1] = 0;
            gTrain->level = 2;
            Flash_GotoLabel(&gTrain->flash[0], "fl_ss_view_out", 1);
            Train_Plate2Goto(gTrain->row, 1);
            Snd_PlaySe(1, 2);
            MsgWin_SetBoxParam(0, 0);
            MsgWin_SetText(gTrain->msgText[1]);
            Train_Say(gTrain->voiceTbl[gTrain->sel[1]][(gTrain->row + gTrain->top)]);
        }
        break;
    case 5:
        if (!(gTrain->flags & 0x200)) {
            ((MSaveTrain * __ptr32 __uptr )gSaveData)->trainClear[gTrain->sel[1]] |= 1 << (gTrain->row + gTrain->top);
            gTrain->flags |= 0x200;
        }
        done = 0;
        if ((((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x39))) {
            if (Train_IsClassCleared(gTrain->sel[1])) {
                Train_Say(gTrain->sel[1] + 0x3A);
            } else {
                done = 1;
            }
        } else if ((((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (gTrain->sel[1] + 0x3A))) {
            if (Train_IsAllCleared()) {
                Train_Say(0x3D);
            } else {
                done = 1;
            }
        } else if ((((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x3D))) {
            if (Train_IsAllCleared()) {
                Train_Say(0x3E);
            } else {
                done = 1;
            }
        } else if ((((gPad[0].gamePressed & 0x00000200) || Voice_GetStat(0) == 5) && gTrain->voiceLine == (0x3E))) {
            done = 1;
        }
        if (gPad[0].gamePressed & 0x00000200) {
            Snd_PlaySe(1, 1);
        }
        if (done) {
            gTrain->level = 2;
            Flash_GotoLabel(&gTrain->flash[0], "fl_clear_out", 1);
            if (gTrain->flags & 0x200) {
                gTrain->flags ^= 0x200;
            }
            Train_NextRow();
            Train_Say(gTrain->voiceTbl[gTrain->sel[1]][(gTrain->row + gTrain->top)]);
        }
        break;
    }
    if (gPad[0].gamePressed != 0 || gPad[0].gameRepeat != 0) {
        gTrain->idle = 0;
    }
    if (gTrain->idle > 0xE10) {
        gTrain->idle = 0;
        gTrain->flags |= 0x80;
        if (gTrain->level == 0) {
            Train_Say(Rand_Range(2) + 4);
            if (gTrain->pose[0] != 0) {
                gTrain->pose[0] = 0;
            } else {
                gTrain->pose[0] = 1;
            }
        } else if (gTrain->level < 3) {
            Train_Say(Rand_Range(2) + 4);
        }
    } else {
        gTrain->idle++;
    }
    if (gTrain->flags & 0x80) {
        if (gTrain->level == 0) {
            if (Voice_GetStat(0) == 5) {

                if (gTrain->voiceLine == Rand_Range(2) + 4) {
                    Snd_PlaySe(2, 0x28);
                    if (gTrain->flags & 0x80) {
                        gTrain->flags ^= 0x80;
                    }
                }
            }
        }
    }
}


void Train_UpdateImage(void) {
    MTexRes * __ptr32 __uptr res;

    if (gTrain->flags & 1) {
        gTrain->imageAlpha = 0x0p0f;
        if (gTrain->flags & 1) {
            gTrain->flags ^= 1;
        }
        gTrain->flags |= 2;
        File_CancelRequests();
        File_Request(gTrain->voiceLine + 0x402, gTrain->imageFile, 0xE000);
    }
    if (gTrain->flags & 2) {
        if (File_UpdateRequests()) {
            res = 0;
            if (gTrain->flags & 2) {
                gTrain->flags ^= 2;
            }
            Sprite_Unpack(gTrain->imageFile, gTrain->imageRes, 0);
            res = gTrain->imageRes;
            Res_RelocateOffsets(&res, res, res);
            gTrain->tex[9] = ((res)->tex + (0) * 0x40);
        }
    } else {
        gTrain->imageAlpha += 0xccccccp-28f;
        if (gTrain->imageAlpha > 0x800000p-23f) {
            gTrain->imageAlpha = 0x800000p-23f;
        }
    }
}
# 1237 "/src/port/build/gen/src/src/menu/menu_h_d.c"
void Train_Leave(void) {
    u8 flags;
    s32 i;

    if (gTrain->result != 1) {
        return;
    }
    flags = Train_FindLesson()->flags;
    if (flags & 2) {
        s32 tbl[8][3] = {
            {7, -1, 0x89}, {0x11, 0xF, 0x99}, {0x15, -1, 0x89}, {0x16, -1, 0x89},
            {0x19, 0xF, 0x99}, {0x1A, -1, 0x89}, {0x1B, 0xF, 0x9A}, {0x1C, -1, 0x89},
        };
        TrainLesson * __ptr32 __uptr rec = Train_FindLesson();
        u16 items[8];
        s32 stats[8];
        s32 ability[4];
        s32 bgm = rec->bgm;
        s32 stage = rec->stage;
        s32 cpuLevel;

        i = 0;
        memset(items, 0, sizeof(items));
        Battle_ClearWork();
        cpuLevel = -999;
        for (;; i++) {
            if (i >= 8) {
                break;
            }
            if (tbl[i][0] == rec->id) {
                cpuLevel = tbl[i][1];
                items[7] = tbl[i][2];
                break;
            }
        }
        if (cpuLevel != -999) {
            ItemSet_GetStats(items, stats, ability, 0x72);
        }
        BattleSetup_SetRule(0, 5, bgm, 0, 7, stage, 0);
        BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
        BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
        {
            u8 * __ptr32 __uptr chara = rec->chara;

            for (i = 0; i < 2; i++) {
                ({ __auto_type __r2l9 = (items); __auto_type __r2l10 = (0xc80000p-17f); __auto_type __r2l11 = (cpuLevel); __auto_type __r2l12 = (*chara++); __auto_type __r2l13 = (i); BattleSetup_SetMember(__r2l13, 0, __r2l12, 0, 0, __r2l11, __r2l10, __r2l9); });
            }
        }
        BattleSetup_Finish();
        ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags |= 2;
    }
    if (((u8)((flags) & 1))) {
        s32 index = Train_FindLessonIndex();

        switch (gTrain->sel[1]) {
        case 0:
            ((MenuProgressTrain * __ptr32 __uptr )gProgress)->tutorial = index;
            break;
        case 1:
            ((MenuProgressTrain * __ptr32 __uptr )gProgress)->tutorial = index + 13;
            break;
        case 2:
            ((MenuProgressTrain * __ptr32 __uptr )gProgress)->tutorial = index + 13 + 11;
            break;
        }
        ((MenuProgressTrain * __ptr32 __uptr )gProgress)->unk7F8 = 0;
        ((MenuProgressTrain * __ptr32 __uptr )gProgress)->flags |= 1;
    }
}


s32 Train_Run(s32 section) {
    s32 result;

    Train_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        Train_Update();
        Train_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (Train_CheckLeave()) {
            break;
        }
        Train_Input();
        Train_UpdateImage();
    }
    result = gTrain->result;
    Train_Leave();
    Train_Term();
    Dma_ResetBuffers();
    return result;
}
