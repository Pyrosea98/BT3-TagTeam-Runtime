# 1 "/tmp/bt3/src/menu/menu_o_b.c"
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
# 1 "/tmp/bt3/src/menu/menu_o_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_o_b.c" 2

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
# 4 "/tmp/bt3/src/menu/menu_o_b.c" 2
# 1 "port/include/ultimate_text.inc" 1
# 1 "port/include/mission100_view.h" 1


typedef struct {
    int speech;
    int speaker, screen, locked, page, pages, row, detail, cleared[5], rank[5], opponents[5], costumes[5], count;
    int score, time[3];
    char help[1800], names[5][160], team[192], rule[192];
} Mission100View;



void Port_Mission100Publish(const Mission100View *view);
# 2 "port/include/ultimate_text.inc" 2
extern int PortA11y_Utf8(char *,int,const u16 *);
static void mission100_line(char *out,int capacity,void *table,int line){
    u32 *entries=(u32*)table;
    if(!table||line<0||(unsigned)(line+1)>=entries[1]/4)return;
    const u16 *source=(const u16*)((u8 *)(entries) + ((((u32 *)(entries))[line+1] >> 2) << 2));
    if(*source==0xfeff)PortA11y_Utf8(out,capacity,source);
}
# 5 "/tmp/bt3/src/menu/menu_o_b.c" 2

# 1 "include/menu/menu_o.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_o.h" 2
# 25 "include/menu/menu_o.h"
extern s32 Rand_Libc(void);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_SetMaxWidth(MTextBox *box, s32 w);
extern void TextBox_SetLineOffsets(MTextBox *box, s32 a, s32 b, s32 c, s32 d, s32 e);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void IconWin_SetIcon(s32 icon);
extern void Save_AddItem(s32 idx);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 cmd);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetCursor(s32 choice);
extern s32 Dialog_IsClosed(void);
extern void Voice_StopWithLip(void);
extern s32 Disc_Identify(void);
extern s32 Disc_GetDriveState(void);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage,
                                s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *bits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  void *items);
extern void BattleSetup_Finish(void);
# 68 "include/menu/menu_o.h"
typedef struct UoMember {
               s32 unk0[6];
               s32 color;
               s32 chara;
               u16 items[8];
} UoMember;

typedef struct UoProgress {
                s32 unk0;
                s32 baseFile;
                s32 unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                UoMember team[5];
                u8 unk530[0x10C];
                s32 missionPage;
                s32 cursor;

                s32 teamSize;
                s32 dpRule;
                u8 unk64C[0x28];
                s32 unk674;
                s32 unk678[3];
                s32 discFlags;

                s32 course;
} UoProgress;
# 104 "include/menu/menu_o.h"
typedef struct UoMissionRec {
              u8 unk0;
              u8 rank;
              u8 time0;

              u8 time1;
              u8 time2;
              u8 unk5[3];
              s32 score;
} UoMissionRec;


typedef struct UoCourseRec {
              u8 cleared;
              u8 rank;
              u8 time[3];
              u8 unk5[3];
              s32 score;
} UoCourseRec;







typedef struct UoSave {
                 u8 unk0[0x208];
                 s32 unk208;
                 s32 missionPages;
                 u8 unk210[0x7C];
                 UoMissionRec mission[100];
                 u8 unk73C[0x40];
                 s32 rank;
                 UoCourseRec course[5];
                 u8 unk7BC[0x286C];
                 s32 money;
} UoSave;

extern UoSave * __ptr32 __uptr gSaveData;
# 156 "include/menu/menu_o.h"
typedef struct UoScoreRow {
              s32 value;
              s32 unk4;
              s32 pt;
} UoScoreRow;

typedef struct UoScore {
                s32 score;
                s32 shown;
                s32 points;
                s32 unkC;
                UoScoreRow base[4];
                UoScoreRow bonus[48];
                s32 row[3];
                s32 baseCount;
                s32 bonusCount;
                s32 unk294;
                s16 time[3];
                s16 unk29E;
                s32 unk2A0;
                s32 rank;
} UoScore;

typedef struct UbResult {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                s32 unk8;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr itemText;
                MTextBox box[4];
                MTextBox itemBox;
                u8 unk2D4[0x8C];
                void * __ptr32 __uptr bonusTbl;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[47];
                s32 flags;
                s32 unk454[12];
                s32 timer;
                s32 unk488[2];
                s32 step;
                s32 talkStep;
                s32 talkPrev;
                s32 skip;
                s32 voiceLine;
                s32 unk4A4;
                s32 blink;
                s32 talk;
                s32 pageCount;
                s32 page;
                s32 lose;
                s32 newRecord;
                s32 gotItem;
                u8 pageDone;
                u8 unk4C5[3];
                s32 kind;
                s32 course;
                UoScore score;
                s32 counting;
                s32 count;
                s32 ready;
} UbResult;
# 232 "include/menu/menu_o.h"
extern UbResult * __ptr32 __uptr gUbResult;


extern s32 UbScore_Transfer(s32 *from, s32 *to, s32 step, f32 rate);
extern s32 UbScore_CountLine(UoScore *score, s32 bonus, s32 row, s32 step);
extern s32 UbScore_ConvertStep(UoScore *score, s32 step);
extern void UbScore_SetPage(UoScore *score, s32 page);
extern void UbScore_PlateGoto(MFlash *flash, s32 which, s32 on);
extern s32 UbScore_GetRewardItem(s32 kind);
extern s32 UbScore_Fill(s32 kind, UoScore *score, s32 *pageCount);
extern void UbScore_CalcPoints(void *bonusTbl, UoScore *score);
extern s32 UbScore_CalcRank(s32 kind, UoScore *score);
extern s32 UbScore_SaveBestC(s32 course, s32 rank, UoScore *score);

s32 UbResult_MarkCourseCleared(s32 course);
void UbResult_Init(s32 section);
void UbResult_Term(void);
void UbResult_Draw(void);
void UbResult_Update(void);
void UbResult_UpdateTalk(void);
void UbResult_Input(s32 *result);
s32 UbResult_Run(s32 section);






typedef struct DiscFusion {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                void * __ptr32 __uptr text;
                MFlash flash[2];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr texA[18];
                u8 * __ptr32 __uptr texB[4];
                MTextBox box[2];
                s32 flags;
                s32 cursor[1];
                s32 timer;
                s32 unk1EC[2];
                s32 level;
                s32 talkStep;
                s32 talkPrev;
                s32 skip;
                s32 dlgStep;
                s32 voiceLine;
                s32 unk20C;
                s32 blink[2];
                s32 talk[2];
                u8 unk220[0x3C];
                s32 have[2];
                s32 chosen;
                s32 unk268;
                s32 tries;
                s32 idle;
                s32 toggle;
                s32 wait;
                s32 timeout;
                s32 error;
} DiscFusion;
# 318 "include/menu/menu_o.h"
extern DiscFusion * __ptr32 __uptr gDiscFusion;

void DiscFusion_UpdateHave(void);
s32 DiscFusion_Identify(void);
void DiscFusion_Init(s32 section);
void DiscFusion_Term(void);
void DiscFusion_Draw(void);
void DiscFusion_Update(void);
void DiscFusion_UpdateDisc(void);
void DiscFusion_UpdateTalk(void);
void DiscFusion_Input(s32 *result);
void DiscFusion_PlateGoto(s32 movie, s32 level, char *label);
s32 DiscFusion_Run(s32 section);



void Ub_SetupTeam(void);
void Ub_SetupSolo(void);
void Ub_SetupSolo2(void);
s32 Ub_Main(void);
# 348 "include/menu/menu_o.h"
typedef struct MisSelDef {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 kind;
               s32 dpRule;
               s32 opp[5];
} MisSelDef;


typedef struct MisSelOpp {
               s32 chara;
               s32 costume;
               s32 cpuLevel;
               s32 item7;
               s32 item[7];
} MisSelOpp;

typedef struct MisSel {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                u32 * __ptr32 __uptr chips;
                void * __ptr32 __uptr text;
                void * __ptr32 __uptr subtitles;
                MTextBox box[7];
                MisSelDef * __ptr32 __uptr missions;
                MisSelOpp * __ptr32 __uptr opps;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[39];
                s32 flags;
                s32 cursor[4];
                s32 timer;
                s32 unk4D4[2];
                s32 level;
                s32 voiceReq;
                s32 voiceLast;
                s32 voiceSkip;
                s32 voiceLine;
                s32 unk4F0;
                s32 blink;
                s32 talk;
                s32 pageCount;
                s32 page;
                s32 mission;
                s32 idle;
} MisSel;







extern MisSel * __ptr32 __uptr gMisSel;
extern s32 gMisSelFaceTex[5];

void MisSel_SetRank(s32 row, s32 rank);
void MisSel_SetupBattle(void);
void MisSel_Init(s32 section);
void MisSel_Term(void);
void MisSel_Draw(void);
void MisSel_Update(void);
void MisSel_UpdateVoice(void);
void MisSel_Input(s32 *result);
void MisSel_ClipGoto(s32 movie, s32 level, char *label);
s32 MisSel_Run(s32 section);
# 7 "/tmp/bt3/src/menu/menu_o_b.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_o_b.c" 2







DiscFusion * __ptr32 __uptr gDiscFusion = 0;


void DiscFusion_UpdateHave(void) {



    ((UoProgress * __ptr32 __uptr )gProgress)->discFlags |= 1 | 2;

    if (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 1) {
        gDiscFusion->have[0] = 1;
    } else {
        gDiscFusion->have[0] = 0;
    }
    if (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 2) {
        gDiscFusion->have[1] = 1;
    } else {
        gDiscFusion->have[1] = 0;
    }
}


s32 DiscFusion_Identify(void) {
    s32 result;

    switch (Disc_Identify()) {
    case 0:
        result = 0;
        break;
    case 1:
        result = 1;
        break;
    case 2:
        result = 2;
        break;
    case -2:
        result = 0x63;
        break;
    default:
        result = -1;
        break;
    }
    return result;
}






void DiscFusion_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gDiscFusion = Heap_Alloc(sizeof(DiscFusion), 0x20, 0, 2);
    memset(gDiscFusion, 0, sizeof(DiscFusion));
    gDiscFusion->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gDiscFusion->res = Sprite_Unpack(gDiscFusion->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDiscFusion->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDiscFusion->texA[12] = ((res)->tex + (0) * 0x40);
    gDiscFusion->texA[13] = ((res)->tex + (1) * 0x40);
    gDiscFusion->texA[14] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gDiscFusion->texA[0] = ((res)->tex + (0) * 0x40);
    gDiscFusion->texA[1] = ((res)->tex + (1) * 0x40);
    gDiscFusion->texA[11] = ((res)->tex + (6) * 0x40);
    gDiscFusion->texA[3] = ((res)->tex + (7) * 0x40);
    gDiscFusion->texA[2] = ((res)->tex + (8) * 0x40);
    gDiscFusion->texA[7] = ((res)->tex + (9) * 0x40);
    gDiscFusion->texA[10] = ((res)->tex + (10) * 0x40);
    gDiscFusion->texA[9] = ((res)->tex + (11) * 0x40);
    gDiscFusion->texA[4] = ((res)->tex + (13) * 0x40);
    gDiscFusion->texA[5] = ((res)->tex + (14) * 0x40);
    gDiscFusion->texA[6] = ((res)->tex + (15) * 0x40);
    gDiscFusion->texA[15] = ((res)->tex + (16) * 0x40);
    gDiscFusion->texA[16] = ((res)->tex + (17) * 0x40);
    gDiscFusion->texA[17] = ((res)->tex + (18) * 0x40);
    gDiscFusion->texA[8] = 0;
    gDiscFusion->texB[3] = ((res)->tex + (2) * 0x40);
    gDiscFusion->texB[1] = ((res)->tex + (3) * 0x40);
    gDiscFusion->texB[2] = ((res)->tex + (4) * 0x40);
    gDiscFusion->texB[0] = ((res)->tex + (5) * 0x40);
    Flash_Create(&gDiscFusion->flash[0], ((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[1] >> 2) << 2)), gDiscFusion->texA);
    Flash_Play(&gDiscFusion->flash[0], 1);
    Flash_Create(&gDiscFusion->flash[1], ((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[2] >> 2) << 2)), gDiscFusion->texB);
    Flash_Play(&gDiscFusion->flash[1], 1);
    for (i = 0; i < 2; i++) {
        gDiscFusion->blink[i] = Rand_Libc() % 32;
    }
    gDiscFusion->msgText = ((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[10] >> 2) << 2));
    gDiscFusion->subtitles = ((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[11] >> 2) << 2));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[6] >> 2) << 2)), res);
    IconWin_Open();
    MsgWin_Init(((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[7] >> 2) << 2)), gDiscFusion->msgText, 0, (s32)gDiscFusion->unk220);
    MsgWin_Open();
    gDiscFusion->text = ((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[12] >> 2) << 2));
    Dialog_Init(((u8 * __ptr32 __uptr )(gDiscFusion->res) + ((((u32 * __ptr32 __uptr )(gDiscFusion->res))[5] >> 2) << 2)), gDiscFusion->text, 0);
    for (i = 0; i < 2; i++) {
        TextBox_Init(&gDiscFusion->box[i], gDiscFusion->text, 0);
        TextBox_SetUnk50(&gDiscFusion->box[i], 0);
    }
    DiscFusion_UpdateHave();
    gDiscFusion->voiceLine = -1;
    gDiscFusion->unk268 = 0;
    gDiscFusion->skip = 0;
}


void DiscFusion_Term(void) {
    s32 i;

    MsgWin_Term();
    IconWin_Term();
    Dialog_Term();
    for (i = 0; i < 2; i++) {
        Flash_Destroy(&gDiscFusion->flash[i]);
    }
    if (gDiscFusion->res != 0) {
        Heap_Free(gDiscFusion->res);
        gDiscFusion->res = 0;
    }
    if (gDiscFusion != 0) {
        Heap_Free(gDiscFusion);
        gDiscFusion = 0;
    }
}


void DiscFusion_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 x;
    s32 y;

    Sprite_DrawPicture(gDiscFusion->bg, 0, 0, 0x80);
    flash = &gDiscFusion->flash[0];
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gDiscFusion->blink[0], 0);
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gDiscFusion->talk[0], 0);
    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_disk_plate%02d", i);
        Flash_FindLabel(flash, name, "mc_disk_text", &ref);
        if (gDiscFusion->have[i]) {
            TextBox_AttachLine(flash, &ref, 0, 0, i + 0x15C, &gDiscFusion->box[i]);
        } else {
            TextBox_AttachLine(flash, &ref, 0, 0, i + 0x15A, &gDiscFusion->box[i]);
        }
    }
    x = 0;
    y = 0;
    switch (gDiscFusion->cursor[gDiscFusion->level]) {
    case 0:
        if (gDiscFusion->have[0]) {
            x = 0;
            y = 0x40;
        } else {
            x = 0;
            x = gDiscFusion->toggle * 0x40;
        }
        break;
    case 1:
        if (gDiscFusion->have[1]) {
            x = 0;
            y = 0x80;
        } else {
            x = 0;
            x = gDiscFusion->toggle * 0x40;
        }
        break;
    }
    uv.x0 = x;
    uv.y0 = y;
    uv.x1 = x + 0x40;
    uv.y1 = y + 0x40;
    Flash_FindLabel(flash, 0, "mc_icon_play1", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    gDiscFusion->toggle ^= 1;
    Flash_Draw(&gDiscFusion->flash[0]);
    IconWin_Draw();
    MsgWin_Draw(0, 0, gDiscFusion->voiceLine);
    Dialog_Draw(1);
    Flash_Draw(&gDiscFusion->flash[1]);
}


void DiscFusion_Update(void) {
    s32 i;

    if (((UoProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gDiscFusion->timer > 0) {
        gDiscFusion->timer--;
    }
    if (gDiscFusion->flags & 8) {
        if (gDiscFusion->dlgStep == 0 && (gDiscFusion->voiceLine == 0x40 || gDiscFusion->voiceLine == 0x41)) {
            if (Voice_GetStat(0) == 5) {
                gDiscFusion->talkStep = gDiscFusion->cursor[gDiscFusion->level] + 3;
            }
        }
    }
    for (i = 0; i < 2; i++) {
        Flash_Advance(&gDiscFusion->flash[i]);
    }
}


void DiscFusion_UpdateDisc(void) {
    s32 state;
    s32 paused;
    s32 open;
    s32 noType;
    s32 stopped;
    s32 answer;

    if (gDiscFusion->dlgStep == 0) {
        return;
    }
    state = Disc_GetDriveState();
    stopped = state == 0;
    open = state == 1;
    paused = state == 4;
    noType = state == 7;
    switch (gDiscFusion->dlgStep) {
    case 1:
        Dialog_SetChoices(1);
        Dialog_SetCursor(1);
        Dialog_Start(0);
        gDiscFusion->dlgStep = 2;
        Voice_FadeOutStep(0);
        Bgm_FadeOutStep();
        break;
    case 2:
        Dialog_SetMsg(gDiscFusion->chosen + 0x14);
        answer = Dialog_Input(0);
        if (answer < 0) {
            gDiscFusion->dlgStep = 14;
            Dialog_Start(1);
        } else if (answer > 0) {
            Dialog_SetChoices(0);
            gDiscFusion->dlgStep = 3;
        }
        break;
    case 3:
        Dialog_SetMsg(0x16);
        if (open) {
            gDiscFusion->dlgStep = 4;
        }
        break;
    case 4:
        Dialog_SetMsg(gDiscFusion->chosen + 0x17);
        if (stopped) {
            gDiscFusion->dlgStep = 5;
            Dialog_SetMsg(0x19);
            gDiscFusion->tries = 0;
            gDiscFusion->timeout = 0xF0;
        }
        break;
    case 5:
        if (paused) {
            if (gDiscFusion->wait == 0) {
                s32 r = DiscFusion_Identify();

                if (r == 0x63) {
                    break;
                }
                if (gDiscFusion->chosen == r) {
                    gDiscFusion->dlgStep = 6;
                    Dialog_Start(1);
                    break;
                }
                if (gDiscFusion->tries == 0x40) {
                    Dialog_SetChoices(1);
                    Dialog_SetCursor(1);
                    gDiscFusion->dlgStep = 11;
                    gDiscFusion->error = 0;
                    break;
                }
                gDiscFusion->tries++;
                gDiscFusion->wait = 3;
            } else {
                gDiscFusion->wait--;
            }
        }
        if (open) {
            gDiscFusion->dlgStep = 4;
        } else if (noType) {
            if (gDiscFusion->timeout == 0) {
                Dialog_SetChoices(1);
                Dialog_SetCursor(1);
                gDiscFusion->dlgStep = 11;
                gDiscFusion->error = 1;
            } else {
                gDiscFusion->timeout--;
            }
        }
        break;
    case 6:
        if (gDiscFusion->chosen == 0) {
            ((UoProgress * __ptr32 __uptr )gProgress)->discFlags |= 1;
        } else {
            ((UoProgress * __ptr32 __uptr )gProgress)->discFlags |= 2;
        }
        DiscFusion_UpdateHave();
        Flash_GotoLabel(&gDiscFusion->flash[1], "fl_start", 1);
        gDiscFusion->dlgStep = 7;
        break;
    case 7:
        if (gDiscFusion->flash[1].flags & 2) {
            Dialog_Start(0);
            Dialog_SetMsg(0x1B);
            gDiscFusion->dlgStep = 8;
        }
        break;
    case 8:
        if (open) {
            gDiscFusion->dlgStep = 9;
        }
        break;
    case 9:
        Dialog_SetMsg(0x1C);
        if (stopped) {
            gDiscFusion->dlgStep = 10;
            gDiscFusion->tries = 0;
            gDiscFusion->timeout = 0xF0;
        }
        break;
    case 10:
        Dialog_SetMsg(0x19);
        if (paused) {
            if (gDiscFusion->wait == 0) {
                s32 r = DiscFusion_Identify();

                if (r == 0x63) {
                    break;
                }
                if (r == 2) {
                    gDiscFusion->dlgStep = 14;
                    Dialog_Start(1);
                    break;
                }
                if (gDiscFusion->tries == 0x40) {
                    gDiscFusion->dlgStep = 13;
                    gDiscFusion->error = 0;
                    break;
                }
                gDiscFusion->tries++;
                gDiscFusion->wait = 3;
            } else {
                gDiscFusion->wait--;
            }
        }
        if (open) {
            gDiscFusion->dlgStep = 9;
        } else if (noType) {
            if (gDiscFusion->timeout == 0) {
                gDiscFusion->dlgStep = 13;
                gDiscFusion->error = 1;
            } else {
                gDiscFusion->timeout--;
            }
        }
        break;
    case 11:
        if (gDiscFusion->error) {
            Dialog_SetMsg(0x1E);
        } else {
            Dialog_SetMsg(0x1A);
        }
        answer = Dialog_Input(0);
        if (answer < 0) {
            gDiscFusion->dlgStep = 3;
            Dialog_SetChoices(0);
        } else if (answer > 0) {
            Dialog_SetChoices(0);
            gDiscFusion->dlgStep = 12;
        }
        break;
    case 12:
        Dialog_SetMsg(0x16);
        if (open) {
            gDiscFusion->dlgStep = 9;
        }
        break;
    case 13:
        if (gDiscFusion->error) {
            Dialog_SetMsg(0x1F);
        } else {
            Dialog_SetMsg(0x1D);
        }
        if (open) {
            gDiscFusion->dlgStep = 9;
        }
        break;
    case 14:
        if (Dialog_IsClosed()) {
            Adx_StopAll();
            Bgm_Play(0x10B1B);
            gDiscFusion->dlgStep = 0;
            if (gDiscFusion->chosen == 0) {
                if (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 1) {
                    gDiscFusion->talkStep = 6;
                } else {
                    gDiscFusion->talkStep = 7;
                }
            } else {
                if (((UoProgress * __ptr32 __uptr )gProgress)->discFlags & 2) {
                    gDiscFusion->talkStep = 6;
                } else {
                    gDiscFusion->talkStep = 7;
                }
            }
        }
        break;
    }
}


void DiscFusion_UpdateTalk(void) {
    if (((UoProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gDiscFusion->skip == 0) {
        if (gDiscFusion->talkStep == 0) {
            return;
        }
        if (gDiscFusion->voiceLine != -1 && Voice_GetStat(0) != 5 &&
            gDiscFusion->talkStep == gDiscFusion->talkPrev) {
            if (gPad[0].gamePressed & 0x200) {
                Snd_PlaySe(1, 1);
                gDiscFusion->skip = 1;
            }
            return;
        }
    } else {
        gDiscFusion->skip = 0;
    }
    switch (gDiscFusion->talkStep) {
    case 1:
        gDiscFusion->voiceLine = 0x40;
        break;
    case 2:
        gDiscFusion->voiceLine = 0x41;
        break;
    case 3:
        if (gDiscFusion->have[0]) {
            gDiscFusion->voiceLine = 0x52;
        } else {
            gDiscFusion->voiceLine = 0x42;
        }
        break;
    case 4:
        if (gDiscFusion->have[1]) {
            gDiscFusion->voiceLine = 0x53;
        } else {
            gDiscFusion->voiceLine = 0x43;
        }
        break;
    case 5:
        gDiscFusion->voiceLine = 0x46;
        break;
    case 6:
        gDiscFusion->voiceLine = 0x47;
        break;
    case 7:
        gDiscFusion->voiceLine = 0x48;
        break;
    }
    if (gDiscFusion->talkStep == 6) {
        gDiscFusion->talkStep = gDiscFusion->cursor[gDiscFusion->level] + 3;
    } else {
        gDiscFusion->talkStep = 0;
    }
    Voice_PlayWithSubtitle(gDiscFusion->subtitles, 0x8765, gDiscFusion->voiceLine);
    gDiscFusion->talkPrev = gDiscFusion->talkStep;
}






extern s32 Snd_PlaySe_ret(u32 mask, s32 id) __asm__("Snd_PlaySe");


void DiscFusion_Input(s32 *result) {
    s32 up = gPad[0].gameRepeat & 8;
    s32 down = gPad[0].gameRepeat & 4;
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 cancel = gPad[0].gamePressed & 0x400;

    if (!(gDiscFusion->flash[0].flags & 2)) {
        return;
    }
    if (!(gDiscFusion->flags & 4)) {
        if (gDiscFusion->have[0] && gDiscFusion->have[1]) {
            gDiscFusion->talkStep = 2;
        } else {
            gDiscFusion->talkStep = 1;
        }
        DiscFusion_PlateGoto(0, 0, "fl_on_start");
        gDiscFusion->flags |= 4;
    }
    switch (gDiscFusion->level) {
    case 0:
        if (up) {
            DiscFusion_PlateGoto(0, 0, "fl_off_start");
            if (--gDiscFusion->cursor[gDiscFusion->level] < 0) {
                gDiscFusion->cursor[gDiscFusion->level] = 1;
            }
            DiscFusion_PlateGoto(0, 0, "fl_on_start");
            Snd_PlaySe_ret(1, 0);
            gDiscFusion->idle = 0;
            gDiscFusion->talkStep = gDiscFusion->cursor[gDiscFusion->level] + 3;
        } else if (down) {
            DiscFusion_PlateGoto(0, 0, "fl_off_start");
            if (++gDiscFusion->cursor[gDiscFusion->level] >= 2) {
                gDiscFusion->cursor[gDiscFusion->level] = 0;
            }
            DiscFusion_PlateGoto(0, 0, "fl_on_start");
            Snd_PlaySe_ret(1, 0);
            gDiscFusion->idle = 0;
            gDiscFusion->talkStep = gDiscFusion->cursor[gDiscFusion->level] + 3;
        } else if (ok) {
            if (gDiscFusion->have[gDiscFusion->cursor[0]]) {
                gDiscFusion->flags |= 1;
                gDiscFusion->flags |= 2;
                gDiscFusion->timer = 15;
            } else {
                gDiscFusion->chosen = gDiscFusion->cursor[0];
                gDiscFusion->dlgStep = 1;
                Voice_StopWithLip();
            }
            Snd_PlaySe_ret(1, 1);
            gDiscFusion->idle = 0;
        } else if (cancel) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Flash_GotoLabel(&gDiscFusion->flash[0], "fl_window_out", 1);
            Snd_PlaySe_ret(1, 2);
            gDiscFusion->idle = 0;
        } else {
            gDiscFusion->idle++;
            if (gDiscFusion->idle == 0x708) {
                gDiscFusion->talkStep = 5;
                gDiscFusion->idle = 0;
            }
        }
        break;
    }
}


void DiscFusion_PlateGoto(s32 movie, s32 level, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gDiscFusion->flash[movie];

    sprintf(name, "mc_disk_plate%02d", gDiscFusion->cursor[level]);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}





s32 DiscFusion_Run(s32 section) {
    s32 result = 1;

    DiscFusion_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        DiscFusion_Update();
        DiscFusion_UpdateDisc();
        DiscFusion_UpdateTalk();
        DiscFusion_Draw();

        {
            Mission100View v={0};
            v.screen=4;v.pages=!gDiscFusion->dlgStep;v.count=2;v.row=gDiscFusion->cursor[0];
            for(int i=0;i<2;i++)mission100_line(v.names[i],sizeof v.names[i],gDiscFusion->text,(gDiscFusion->have[i]?0x15c:0x15a)+i);
            if(Voice_GetStat(0)!=5)
                v.speech=1+gDiscFusion->voiceLine;
            Port_Mission100Publish(&v);
        }

        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gDiscFusion->flags & 8) && (gDiscFusion->flash[0].flags & 2)) {
                gDiscFusion->flags |= 8;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gDiscFusion->flags & 2) {
            if (gDiscFusion->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                ((UoProgress * __ptr32 __uptr )gProgress)->cursor = gDiscFusion->cursor[0];
            }
        } else if (gDiscFusion->dlgStep == 0 && gDiscFusion->talkStep == 0) {
            DiscFusion_Input(&result);
        }
    }

    Port_Mission100Publish(0);

    DiscFusion_Term();
    Dma_ResetBuffers();
    return result;
}
