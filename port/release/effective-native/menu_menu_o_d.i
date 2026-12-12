# 1 "/tmp/bt3/src/menu/menu_o_d.c"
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
# 1 "/tmp/bt3/src/menu/menu_o_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_o_d.c" 2

# 1 "port/include/plat_beta8.h" 1






int Port_Beta8CostumeSelectable(int,int);
int Port_Beta8NextCostume(int,int,int,int);
int Port_Beta8CostumeCount(int chara,int *costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind);

int Port_Beta8VoiceFileId(int chara,int language);
int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id);
int Port_Beta8CharacterForModel(int file_id);
int Port_Beta8PortraitFileId(int chara,int costume);
int Port_Beta8PortraitResolve(int chara,int costume,int legacy_id);
int Port_Beta8HasCharacter(int chara);
int Port_Beta8HasEntry(int chara);
int Port_Beta8SizeClass(int chara,int costume);
int Port_Beta8HasParam(int chara);
int Port_Beta8IsTransform(int source, int target);
int Port_Beta8IsAnyTransform(int target);
int Port_Beta8MemberFileId(int chara,int side);
void *Port_Beta8LoadSmallPortrait(int chara,int costume);
void Port_Beta8FreeSmallPortrait(void *data);
void *Port_Beta8LoadChipBundle(int chara);
void Port_Beta8FreeChipBundle(void *data);
int Port_Beta8StockAlias(int chara);
void Port_Beta8PowerIdentity(int *chara,int *costume);
int Port_Beta8FormAllowed(int base,int costume,int target);
int Port_Beta8FormList(int id, int *out, int max);
int Port_Beta8PatchFormParam(int chara, void *param);
int Port_Beta8FormTarget(int source, int target);
int Port_Beta8FormSlotTarget(int source, int slot, int target);
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity);
void Port_Beta8PatchPowerText(void *section);
void Port_Beta8ApplyMemberStats(void *rows,int count);
int Port_Beta8UsesMemberStats(int chara);
int Port_Beta8EffectTier(int chara);
float Port_Beta8AuraMultiplier(int chara);
void Port_Beta8ChargeReset(void);
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging);
float Port_Beta8ChargeScale(int obj);
int Port_Beta8Ssj4Object(int obj);
void Port_Beta8Ssj4Load(int obj,int chara,void*param);
void Port_Beta8Ssj4TraceAura(int obj,int flags);
int Port_Beta8CostumeIdentity(int,int);
int Port_Beta8SelectFormOwner(int);
int Port_Beta8HasFormPolicy(int,int);
void Port_Beta8PatchCostumeFormParam(int,int,void*);
int Port_Beta8CostumeFormTarget(int,int,int);
int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
int Port_Beta8TransformCostume(int,int,int);

const char *Port_Beta8DragonName(int);
void Port_Beta8PatchDragonNames(void*);
int Port_Beta8ExtraFormField(int,int,int,int);
# 4 "/tmp/bt3/src/menu/menu_o_d.c" 2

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
# 6 "/tmp/bt3/src/menu/menu_o_d.c" 2

extern MTexRes *Port_MenuChip(s32,s32);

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
# 10 "/tmp/bt3/src/menu/menu_o_d.c" 2
# 19 "/tmp/bt3/src/menu/menu_o_d.c"
MisSel * __ptr32 __uptr gMisSel = 0;





s32 gMisSelFaceTex[5] = { 19, 22, 23, 24, 25 };


# 1 "port/include/mission100_publish.inc" 1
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
# 2 "port/include/mission100_publish.inc" 2
static void mission100_publish(void){
    int i,index; Mission100View view={0};
    view.page=gMisSel->page;view.pages=gMisSel->pageCount;view.row=gMisSel->cursor[0];
    view.detail=gMisSel->level;
    if(Voice_GetStat(0)!=5)view.speech=1+gMisSel->voiceLine;
    if((unsigned)view.page>=20||(unsigned)view.row>=5){Port_Mission100Publish(0);return;}
    for(i=0;i<5;i++){
        index=view.page*5+i;
        mission100_line(view.names[i],sizeof(view.names[i]),gMisSel->text,0xd8+index);
        view.cleared[i]=gSaveData->mission[index].unk0;
        view.rank[i]=gSaveData->mission[index].rank;
    }
    index=view.page*5+view.row;
    const MisSelDef *mission=&gMisSel->missions[index];
    const UoMissionRec *record=&gSaveData->mission[index];
    mission100_line(view.team,sizeof(view.team),gMisSel->text,0x148+mission->kind);
    if(mission->dpRule)mission100_line(view.rule,sizeof(view.rule),gMisSel->text,0x156+mission->dpRule);
    for(i=0;i<5&&(unsigned)mission->opp[i]<1024;i++){
        int cid=gMisSel->opps[mission->opp[i]].chara;
        if(cid==0x3E7)break;
        view.costumes[view.count]=gMisSel->opps[mission->opp[i]].costume;
        view.opponents[view.count++]=cid;
    }
    view.score=record->score*100;
    view.time[0]=record->time0;view.time[1]=record->time1;view.time[2]=record->time2;
    Port_Mission100Publish(&view);
}
# 29 "/tmp/bt3/src/menu/menu_o_d.c" 2


void MisSel_SetRank(s32 row, s32 rank) {
    MFlashRef ref;
    char name[64];
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash = &gMisSel->flash[0];

    uv.x0 = rank * 0x20;
    uv.y0 = 0;
    uv.x1 = uv.x0 + 0x20;
    uv.y1 = 0x20;
    sprintf(name, "mc_window_plate%02d", row + 1);
    Flash_FindLabel(flash, name, "mc_rankmoji", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (row == gMisSel->cursor[0]) {
        uv.x0 = rank * 0x40;
        uv.y0 = 0;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, 0, "mc_rank", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
}






void MisSel_SetupBattle(void) {
    u16 items[8];
    s32 unk1FC;
    s32 unk10;
    MisSelDef * __ptr32 __uptr def = &gMisSel->missions[gMisSel->mission];
    s32 announcer;
    s32 timeLimit;
    s32 stage;
    s32 bgm;
    s32 teamSize;
    u32 count;
    s32 i;
    s32 j;
    MisSelOpp * __ptr32 __uptr opp;
    u16 * __ptr32 __uptr item;

    unk10 = def->unk4 != 0;
    unk1FC = def->unk14 != 0;
    announcer = def->announcer;
    timeLimit = def->timeLimit;
    stage = def->stage;
    bgm = def->bgm;
    if (announcer == 0x3E6) {
        announcer = Rand_Range(8);
    }
    if (stage == 0x3E6) {
        stage = Rand_Range(0x23);
    }
    if (bgm == 0x3E6) {
        bgm = 0x18;
    }
    teamSize = 0;
    switch (def->kind) {
    case 0:
        teamSize = 1;
        break;
    case 1:
        teamSize = 2;
        break;
    case 2:
        teamSize = 3;
        break;
    case 3:
        teamSize = 4;
        break;
    case 6:
    case 7:
    case 10:
        teamSize = 5;
        break;
    }
    count = 0;
    for (i = 0; i < 5; i++) {
        if (gMisSel->opps[def->opp[i]].chara != 0x3E7) {
            count++;
        } else {
            break;
        }
    }
    Battle_ClearWork();
    BattleSetup_SetRule(0, 2, bgm, timeLimit, announcer, stage, unk10);
    BattleSetup_SetSide(1, 2, 1, count, unk1FC, 1, 0, 0);
    for (i = 0; i < count; i++) {
        opp = &gMisSel->opps[def->opp[i]];
        memset(items, 0, sizeof(items));
        item = items;
        for (j = 0; j < 7; j++) {
            s32 id = opp->item[j];

            if (id != 0x3E7) {
                *item++ = id + 1;
            }
        }
        if (opp->item7 == 0x3E7) {
            items[7] = 0;
        } else {
            items[7] = opp->item7 + 1;
        }
        BattleSetup_SetMember(1, i, opp->chara, opp->costume, 0, opp->cpuLevel, 0xc80000p-17f, items);
    }
    ((UoProgress * __ptr32 __uptr )gProgress)->teamSize = teamSize;
    ((UoProgress * __ptr32 __uptr )gProgress)->dpRule = def->dpRule;
}






void MisSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gMisSel = Heap_Alloc(sizeof(MisSel), 0x20, 0, 2);
    memset(gMisSel, 0, sizeof(MisSel));
    gMisSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gMisSel->res = Sprite_Unpack(gMisSel->pack, 0, 0);
    gMisSel->missions = (MisSelDef * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[10] >> 2) << 2));
    gMisSel->opps = (MisSelOpp * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[11] >> 2) << 2));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMisSel->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMisSel->tex[33] = ((res)->tex + (0) * 0x40);
    gMisSel->tex[34] = ((res)->tex + (1) * 0x40);
    gMisSel->tex[35] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMisSel->tex[0] = ((res)->tex + (0) * 0x40);
    gMisSel->tex[1] = ((res)->tex + (1) * 0x40);
    gMisSel->tex[13] = ((res)->tex + (2) * 0x40);
    gMisSel->tex[20] = ((res)->tex + (3) * 0x40);
    gMisSel->tex[21] = ((res)->tex + (4) * 0x40);
    gMisSel->tex[17] = ((res)->tex + (5) * 0x40);
    gMisSel->tex[16] = ((res)->tex + (6) * 0x40);
    gMisSel->tex[18] = ((res)->tex + (7) * 0x40);
    gMisSel->tex[31] = ((res)->tex + (8) * 0x40);
    gMisSel->tex[15] = ((res)->tex + (9) * 0x40);
    gMisSel->tex[30] = ((res)->tex + (10) * 0x40);
    gMisSel->tex[8] = ((res)->tex + (11) * 0x40);
    gMisSel->tex[32] = ((res)->tex + (12) * 0x40);
    gMisSel->tex[26] = ((res)->tex + (13) * 0x40);
    gMisSel->tex[3] = ((res)->tex + (14) * 0x40);
    gMisSel->tex[2] = ((res)->tex + (15) * 0x40);
    gMisSel->tex[14] = ((res)->tex + (16) * 0x40);
    gMisSel->tex[29] = ((res)->tex + (17) * 0x40);
    gMisSel->tex[4] = ((res)->tex + (18) * 0x40);
    gMisSel->tex[5] = ((res)->tex + (19) * 0x40);
    gMisSel->tex[7] = ((res)->tex + (20) * 0x40);
    gMisSel->tex[12] = ((res)->tex + (21) * 0x40);
    gMisSel->tex[11] = ((res)->tex + (22) * 0x40);
    gMisSel->tex[6] = ((res)->tex + (23) * 0x40);
    gMisSel->tex[28] = ((res)->tex + (24) * 0x40);
    gMisSel->tex[36] = ((res)->tex + (25) * 0x40);
    gMisSel->tex[37] = ((res)->tex + (26) * 0x40);
    gMisSel->tex[38] = ((res)->tex + (27) * 0x40);
    gMisSel->tex[10] = 0;
    gMisSel->tex[19] = 0;
    gMisSel->tex[22] = 0;
    gMisSel->tex[23] = 0;
    gMisSel->tex[24] = 0;
    gMisSel->tex[25] = 0;
    gMisSel->tex[27] = 0;
    gMisSel->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[15] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->chips) + ((((u32 * __ptr32 __uptr )(gMisSel->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    Flash_Create(&gMisSel->flash[0], ((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[1] >> 2) << 2)), gMisSel->tex);
    Flash_Play(&gMisSel->flash[0], 1);
    gMisSel->blink = Rand_Libc() % 32;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[7] >> 2) << 2)), res);
    IconWin_Open();
    gMisSel->text = ((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[18] >> 2) << 2));
    gMisSel->subtitles = ((u8 * __ptr32 __uptr )(gMisSel->res) + ((((u32 * __ptr32 __uptr )(gMisSel->res))[17] >> 2) << 2));
    for (i = 0; i < 7; i++) {
        TextBox_Init(&gMisSel->box[i], gMisSel->text, 0);
        TextBox_SetUnk50(&gMisSel->box[i], 0);
        if (i < 5) {
            TextBox_SetMaxWidth(&gMisSel->box[i], 0xEB);
            TextBox_SetLineOffsets(&gMisSel->box[i], 0, -10, 0, 0, 0);
        }
    }
    gMisSel->voiceLine = -1;
    gMisSel->page = ((UoProgress * __ptr32 __uptr )gProgress)->missionPage;
    gMisSel->cursor[0] = ((UoProgress * __ptr32 __uptr )gProgress)->cursor;
    gMisSel->voiceSkip = 0;
    gMisSel->pageCount = gSaveData->missionPages;
}


void MisSel_Term(void) {
    s32 i;

    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gMisSel->flash[i]);
    }
    if (gMisSel->res != 0) {
        Heap_Free(gMisSel->res);
        gMisSel->res = 0;
    }
    if (gMisSel != 0) {
        Heap_Free(gMisSel);
        gMisSel = 0;
    }
}


void MisSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 i;
    s32 cur;
    MTexRes * __ptr32 __uptr chip;

    Sprite_DrawPicture(gMisSel->bg, 0, 0, 0x80);
    flash = &gMisSel->flash[0];
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_eye", &ref);
    FlashAnim_Blink(flash, &ref, &gMisSel->blink, 0);
    Flash_FindLabel(flash, "mc_guide_17go", "mc_guide_17go_mouth", &ref);
    FlashAnim_Talk(flash, &ref, &gMisSel->talk, 0);
    Num_Draw(flash, "mc_pt_suji%02d", 0, 2, gMisSel->pageCount, 0x20, 0x20, 1);
    Num_Draw(flash, "mc_pt_suji%02d", 2, 2, gMisSel->page + 1, 0x20, 0x20, 1);
    uv.x0 = 0x20;
    uv.y0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_yajirusi_r", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gMisSel->page == 0) {
        Flash_FindLabel(flash, 0, "mc_yajirusi_l", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    if (gMisSel->page == gMisSel->pageCount - 1) {
        Flash_FindLabel(flash, 0, "mc_yajirusi_r", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, 0);
    }
    for (i = 0; i < 5; i++) {
        s32 n = gMisSel->page * 5 + i;
        s32 rank = gSaveData->mission[n].rank;

        sprintf(name, "mc_window_plate%02d", i + 1);
        Num_DrawChild(flash, name, "mc_window_text_off%d", 0, 3, n + 1, 0x20, 0x20, 1, 0);
        Flash_FindLabel(flash, name, "mc_window_text1_0", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, n + 0xD8, &gMisSel->box[i]);
        MisSel_SetRank(i, rank);
    }
    cur = gMisSel->mission;
    Flash_FindLabel(flash, 0, "mc_missionkari01", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gMisSel->missions[cur].kind + 0x148, &gMisSel->box[5]);
    Flash_FindLabel(flash, 0, "mc_missionkari02", &ref);
    if (gMisSel->missions[cur].dpRule != 0) {
        TextBox_AttachLine(flash, &ref, 0, 0, gMisSel->missions[cur].dpRule + 0x156, &gMisSel->box[6]);
    }
    for (i = 0; i < 5; i++) {
        if (gMisSel->opps[gMisSel->missions[cur].opp[i]].chara == 0x3E7) {
            chip = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->chips) + ((((u32 * __ptr32 __uptr )(gMisSel->chips))[165] >> 2) << 2));
        } else {

            {s32 c=gMisSel->opps[gMisSel->missions[cur].opp[i]].chara;chip=Port_MenuChip(c,gMisSel->opps[gMisSel->missions[cur].opp[i]].costume);if(!chip){s32 donor=Port_Beta8StockAlias(c);if(donor<0||donor>160)donor=0;chip=(MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMisSel->chips) + ((((u32 * __ptr32 __uptr )(gMisSel->chips))[donor+1] >> 2) << 2));}}



        }
        gMisSel->tex[gMisSelFaceTex[i]] = chip->tex;
    }
    uv.x0 = 0;
    uv.y0 = 0x20;
    uv.x1 = 0x100;
    uv.y1 = 0x40;
    Flash_FindLabel(flash, "mc_mission_plate01", "mc_misson_plate_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    {
        s32 m = gSaveData->mission[cur].time1;
        s32 h = gSaveData->mission[cur].time0;
        s32 sec = gSaveData->mission[cur].time2;
        s32 score;

        Num_Draw(flash, "mc_time_suji%02d", 4, 2, h, 0x20, 0x20, 1);
        Num_Draw(flash, "mc_time_suji%02d", 2, 2, m, 0x20, 0x20, 1);
        Num_Draw(flash, "mc_time_suji%02d", 0, 2, sec, 0x20, 0x20, 1);
        score = gSaveData->mission[cur].score * 100;
        uv.x0 = 0;
        uv.y0 = 0x20;
        uv.x1 = 0x100;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, 0, "mc_time_text02", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Num_Draw(flash, "mc_score_suji%02d", 0, 9, score, 0x20, 0x20, 0);
    }
    Flash_Draw(&gMisSel->flash[0]);
    IconWin_Draw();
}


void MisSel_Update(void) {
    s32 i;

    if (gProgress->flags & 0x100) {
        return;
    }
    if (gMisSel->timer > 0) {
        gMisSel->timer--;
    }
    for (i = 0; i < 1; i++) {
        Flash_Advance(&gMisSel->flash[i]);
    }
}


void MisSel_UpdateVoice(void) {
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gMisSel->voiceSkip == 0) {
        if (gMisSel->voiceReq == 0) {
            return;
        }
        if (gMisSel->voiceLine != -1 && Voice_GetStat(0) != 5 && gMisSel->voiceReq == gMisSel->voiceLast) {
            if (gPad[0].gamePressed & 0x00000200) {
                Snd_PlaySe(1, 1);
                gMisSel->voiceSkip = 1;
            }
            return;
        }
    } else {
        gMisSel->voiceSkip = 0;
    }
    switch (gMisSel->voiceReq) {
    case 1:
        gMisSel->voiceLine = 0x33;
        break;
    case 2:
        gMisSel->voiceLine = 0x35;
        break;
    }
    gMisSel->voiceReq = 0;
    Voice_PlayWithSubtitle(gMisSel->subtitles, 0x8765, gMisSel->voiceLine);
    gMisSel->voiceLast = gMisSel->voiceReq;
}


void MisSel_Input(s32 *result) {
    char name[64];
    s32 up = gPad[0].gameRepeat & 0x00000008;
    s32 down = gPad[0].gameRepeat & 0x00000004;
    s32 left = gPad[0].gameRepeat & 0x00000001;
    s32 right = gPad[0].gameRepeat & 0x00000002;
    s32 confirm = gPad[0].gamePressed & 0x00000200;
    s32 cancel = gPad[0].gamePressed & 0x00000400;

    if (!(gMisSel->flash[0].flags & 2)) {
        return;
    }
    if (!(gMisSel->flags & 4)) {
        gMisSel->voiceReq = 1;
        MisSel_ClipGoto(0, 0, "fl_on_start");
        gMisSel->flags |= 4;
    }
    switch (gMisSel->level) {
    case 0:
        if (up) {
            MisSel_ClipGoto(0, 0, "fl_off_start");
            if (--gMisSel->cursor[gMisSel->level] < 0) {
                gMisSel->cursor[gMisSel->level] = 5 - 1;
            }
            MisSel_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gMisSel->idle = 0;
        } else if (down) {
            MisSel_ClipGoto(0, 0, "fl_off_start");
            if (++gMisSel->cursor[gMisSel->level] >= 5) {
                gMisSel->cursor[gMisSel->level] = 0;
            }
            MisSel_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gMisSel->idle = 0;
        } else if (left) {
            if (gMisSel->page != 0) {
                gMisSel->page--;
                Snd_PlaySe(1, 0);
                gMisSel->idle = 0;
            }
        } else if (right) {
            if ((u32)gMisSel->page < (u32)(gMisSel->pageCount - 1)) {
                gMisSel->page++;
                Snd_PlaySe(1, 0);
                gMisSel->idle = 0;
            }
        } else if (confirm) {
            gMisSel->mission = gMisSel->page * 5 + gMisSel->cursor[0];
            MisSel_ClipGoto(0, 0, "fl_rank_out");
            sprintf(name, "fl_mission_%02d_in", gMisSel->cursor[gMisSel->level] + 1);
            Flash_GotoLabel(&gMisSel->flash[0], name, 1);
            gMisSel->level = 1;
            Snd_PlaySe(1, 1);
            gMisSel->idle = 0;
        } else if (cancel) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Flash_GotoLabel(&gMisSel->flash[0], "fl_mission100_menu_cansel", 1);
            Snd_PlaySe(1, 2);
            gMisSel->idle = 0;
        } else {
            gMisSel->idle++;
            if (gMisSel->idle == 0x708) {
                gMisSel->voiceReq = 2;
                gMisSel->idle = 0;
            }
        }
        break;
    case 1:
        if (confirm) {
            gMisSel->flags |= 1;
            gMisSel->flags |= 2;
            gMisSel->timer = 15;
            ((UoProgress * __ptr32 __uptr )gProgress)->missionPage = gMisSel->page;
            ((UoProgress * __ptr32 __uptr )gProgress)->cursor = gMisSel->cursor[0];
            Snd_PlaySe(1, 1);
        } else if (cancel) {
            gMisSel->level = 0;
            MisSel_ClipGoto(0, 0, "fl_rank_in");
            sprintf(name, "fl_mission_%02d_cansel", gMisSel->cursor[gMisSel->level] + 1);
            Flash_GotoLabel(&gMisSel->flash[0], name, 1);
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void MisSel_ClipGoto(s32 movie, s32 level, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gMisSel->flash[movie];

    sprintf(name, "mc_window_plate%02d", gMisSel->cursor[level] + 1);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}





s32 MisSel_Run(s32 section) {
    s32 result = 1;

    MisSel_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        MisSel_Update();
        MisSel_UpdateVoice();
        MisSel_Draw();

        mission100_publish();

        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gMisSel->flags & 8) && (gMisSel->flash[0].flags & 2)) {
                gMisSel->flags |= 8;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            Voice_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gMisSel->flags & 2) {
            if (gMisSel->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gMisSel->voiceReq == 0) {
            MisSel_Input(&result);
        }
    }
    if (result) {
        MisSel_SetupBattle();
    }

    Port_Mission100Publish(0);

    MisSel_Term();
    Dma_ResetBuffers();
    return result;
}
