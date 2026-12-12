# 1 "/tmp/bt3/src/menu/menu_o_c.c"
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
# 1 "/tmp/bt3/src/menu/menu_o_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_o_c.c" 2
# 1 "include/menu/menu_o.h" 1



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
# 3 "/tmp/bt3/src/menu/menu_o_c.c" 2








extern s32 SoloSel_Run(s32 section);
extern s32 UbTeamSel_Run(s32 section);
extern s32 UbzSel_Run(s32 section);
extern s32 UbRank_Run(s32 section);
extern s32 MisSel_Run(s32 section);
extern s32 MisResult_Run(s32 section);
extern s32 UbMenu_Run(s32 section);
extern s32 SimDay_Run(s32 section);
extern s32 SimResult_Run(s32 section);
extern s32 SimTop_Run(s32 section);
extern s32 SurvSel_Run(s32 section);
extern s32 SurvResult_Run(s32 section);





void Ub_SetupTeam(void) {
    s32 i;
    s32 count = ((UoProgress * __ptr32 __uptr )gProgress)->teamSize;

    BattleSetup_SetSide(0, 0, 0, count, 1, 1, 0, 0);
    for (i = 0; i < count; i++) {
        BattleSetup_SetMember(0, i, ((UoProgress * __ptr32 __uptr )gProgress)->team[i].chara, ((UoProgress * __ptr32 __uptr )gProgress)->team[i].color, 0, 0, 0xc80000p-17f,
                              ((UoProgress * __ptr32 __uptr )gProgress)->team[i].items);
    }
    BattleSetup_Finish();
}


void Ub_SetupSolo(void) {
    BattleSetup_SetMember(0, 0, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].chara, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].color, 0, 0, 0xc80000p-17f, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].items);
    BattleSetup_Finish();
}


void Ub_SetupSolo2(void) {
    BattleSetup_SetMember(0, 0, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].chara, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].color, 0, 0, 0xc80000p-17f, ((UoProgress * __ptr32 __uptr )gProgress)->team[0].items);
    BattleSetup_Finish();
}





s32 Ub_Main(void) {
    s32 done = 0;
    s32 result = 1;
    s32 r;

    do {
        if (gMenuArc3 == 0) {
            gMenuArc3 = File_LoadSync(((UoProgress * __ptr32 __uptr )gProgress)->baseFile + 3, 0, 0);
        }
        switch (((UoProgress * __ptr32 __uptr )gProgress)->mode) {
        case 13:
            Bgm_Play(0x10B1B);
            r = UbMenu_Run(1);
            if (r) {
                switch (r) {
                case 1:
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 20;
                    break;
                case 2:
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 14;
                    break;
                case 3:
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 17;
                    break;
                case 4:
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 24;
                    break;
                }
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 4;
                result = 0;
                done = 1;
            }
            Adx_StopAll();
            break;
        case 14:
            Bgm_Play(0x10B1B);
            if (MisSel_Run(2)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 15;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 13;
            }
            Adx_StopAll();
            break;
        case 15:
            Bgm_Play(0x10B1B);
            if (((UoProgress * __ptr32 __uptr )gProgress)->teamSize >= 2) {
                r = UbTeamSel_Run(4);
            } else {
                r = SoloSel_Run(4);
            }
            if (r) {
                Ub_SetupTeam();
                done = 1;
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 16;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 14;
            }
            Adx_StopAll();
            break;
        case 16:
            Bgm_Play(0x10B1B);
            MisResult_Run(3);
            ((UoProgress * __ptr32 __uptr )gProgress)->mode = 14;
            Adx_StopAll();
            break;
        case 17:
            Bgm_Play(0x10B1B);
            if (SurvSel_Run(2)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 18;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 13;
            }
            Adx_StopAll();
            break;
        case 18:
            Bgm_Play(0x10B1B);
            if (SoloSel_Run(4)) {
                Ub_SetupSolo();
                done = 1;
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 19;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 17;
            }
            Adx_StopAll();
            break;
        case 19:
            Bgm_Play(0x10B1B);
            SurvResult_Run(3);
            ((UoProgress * __ptr32 __uptr )gProgress)->mode = 17;
            Adx_StopAll();
            break;
        case 20:
            Bgm_Play(0x10B1B);
            r = SimTop_Run(5);
            if (r) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = r==2 ? 22 : 21;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 13;
            }
            Adx_StopAll();
            break;
        case 21:
            Bgm_Play(0x10B1B);
            if (SoloSel_Run(4)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 22;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 20;
            }
            Adx_StopAll();
            break;
        case 22:
            if (SimDay_Run(0)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 23;
                done = 1;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 13;
            }
            Adx_StopAll();
            break;
        case 23:
            if (SimResult_Run(3)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 20;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 22;
                ((UoProgress * __ptr32 __uptr )gProgress)->unk674++;
            }
            Adx_StopAll();
            break;
        case 24:
            Bgm_Play(0x10B1B);
            if (DiscFusion_Run(6)) {
                if (((UoProgress * __ptr32 __uptr )gProgress)->cursor == 0) {
                    ((UoProgress * __ptr32 __uptr )gProgress)->teamSize = 1;
                    ((UoProgress * __ptr32 __uptr )gProgress)->dpRule = 0;
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 25;
                } else {
                    ((UoProgress * __ptr32 __uptr )gProgress)->mode = 28;
                }
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 13;
            }
            Adx_StopAll();
            break;
        case 25:
            Bgm_Play(0x10B1B);
            if (SoloSel_Run(4)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 26;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 24;
            }
            Adx_StopAll();
            break;
        case 26:
            Bgm_Play(0x10B1B);
            if (UbRank_Run(0)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 27;
                done = 1;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 24;
            }
            Adx_StopAll();
            break;
        case 27:
            Bgm_Play(0x10B1B);
            UbResult_Run(3);
            ((UoProgress * __ptr32 __uptr )gProgress)->mode = 26;
            Adx_StopAll();
            break;
        case 28:
            Bgm_Play(0x10B1B);
            if (UbzSel_Run(0)) {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 29;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 24;
            }
            Adx_StopAll();
            break;
        case 29:
            Bgm_Play(0x10B1B);
            if (SoloSel_Run(4)) {
                Ub_SetupSolo2();
                done = 1;
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 30;
            } else {
                ((UoProgress * __ptr32 __uptr )gProgress)->mode = 28;
            }
            Adx_StopAll();
            break;
        case 30:
            Bgm_Play(0x10B1B);
            UbResult_Run(3);
            ((UoProgress * __ptr32 __uptr )gProgress)->mode = 28;
            Adx_StopAll();
            break;
        }
        sceGsSyncPath(0, 0);
    } while (!done);
    if (gMenuArc3 != 0) {
        Heap_Free(gMenuArc3);
        gMenuArc3 = 0;
    }
    return result;
}
