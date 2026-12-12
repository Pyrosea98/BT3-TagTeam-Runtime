# 1 "/src/src/menu/menu_c_e.c"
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
# 1 "/src/src/menu/menu_c_e.c" 2
extern void Port_TextPatch(void*,int,const char*);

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
# 4 "/src/src/menu/menu_c_e.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 6 "/src/src/menu/menu_c_e.c" 2
# 1 "include/menu/menu_d.h" 1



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
# 5 "include/menu/menu_d.h" 2
# 14 "include/menu/menu_d.h"
typedef struct MChrCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} MChrCell;
# 35 "include/menu/menu_d.h"
typedef struct CharSelItems {
    u16 id[8];
} CharSelItems;


typedef struct CharSelSaveCustom {
               CharSelItems set[3];
               s32 unk30;
               u16 level;
               u16 unk36;
} CharSelSaveCustom;

typedef struct CharSelSaveRec {
               CharSelItems items;
               u8 unk10[0xC];
} CharSelSaveRec;

typedef struct CharSelSave {
                 u8 unk0[0x1808];
                 CharSelSaveCustom custom[97];
                 CharSelSaveRec rec[14];
} CharSelSave;




typedef struct CharSelSide {
               s32 col;
               s32 row;
               s32 form;
               s32 customCol;
               s32 customRow;
               s32 customPlate;
               s32 colorPlate;
               s32 picked;
               CharSelItems items;
               s32 chip[7];
               s32 prevChip[7];
               s32 flags;
               s32 chara;
               s32 state;
               s32 mask;
               s32 unk78[30];
} CharSelSide;
# 100 "include/menu/menu_d.h"
typedef struct CharSelStage {
               s32 col;
               s32 row;
               s32 chip[2][6];
               s32 unk38;
               s32 stage;
               s32 state;
               s32 mask;
               s32 unk48;
               s32 bgm;
               s32 bgmPlaying;
} CharSelStage;


typedef struct CharSelPick {
    s32 unk0[12];
} CharSelPick;


typedef struct CharSelProgress {
                u8 unk0[0x440];
                struct {
        CharSelPick pick;
        u8 unk30[0xC0];
    } side[2];
                s32 players;
                s32 unk624;
                s32 stage;
                s32 bgm;
} CharSelProgress;
# 144 "include/menu/menu_d.h"
typedef struct CharSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr faceFile[2];
                 MTexRes * __ptr32 __uptr faceRes[2];
                 void * __ptr32 __uptr stageFile;
                 MTexRes * __ptr32 __uptr stageRes[2];
                 u32 * __ptr32 __uptr chipPack;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 u32 * __ptr32 __uptr stagePack;
                 MFlash flash[5];
                 MTexRes * __ptr32 __uptr bg[2];
                 u8 * __ptr32 __uptr tex[49];
                 u8 * __ptr32 __uptr plateTex[2][11];
                 u8 * __ptr32 __uptr sideTex[2][25];
                 s32 flags;
                 s32 faceState;
                 s32 stageState;
                 s32 faceSide;
                 s32 stageBuf;
                 s32 timer;
                 s32 itemInfo;
                 CharSelSide sideData[2];
                 CharSelSide * __ptr32 __uptr side[2];
                 CharSelStage stageData;
                 CharSelStage * __ptr32 __uptr stage;
                 s32 masterCount[2];
                 MChrCell * __ptr32 __uptr cells[2];
                 s32 cellCount[2];
                 MChrCell grid[2][165];
                 s32 customCount[2];
                 MChrCell custom[2][14];
                 s32 rows[2];
                 s32 customRows[2];
                 s32 colorCount[2];
                 s32 stageRows;
                 s32 players;
                 s32 bgAlpha[2];
                 f32 faceAlpha[2];
                 s32 turn;
                 s32 * __ptr32 __uptr stageIds;
                 s32 * __ptr32 __uptr bgmIds;
                 s32 stageCount;
                 s32 bgmCount;
                 s32 faceMask;
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 void * __ptr32 __uptr unk3A48;
} CharSel;
# 234 "include/menu/menu_d.h"
extern CharSel * __ptr32 __uptr gCharSel;

void CharSel_SetStageChips(void);
void CharSel_SetRowChips(s32 side);
void CharSel_SetCellFormChips(s32 side);
void CharSel_SetCustomChips(s32 side);
void CharSel_SetFormChips(s32 side);
void CharSel_UpdateFaceLoad(void);
void CharSel_RequestFace(s32 side);
void CharSel_UpdateStageLoad(void);
void CharSel_RequestStage(void);
void CharSel_ClipGoto(s32 flash, s32 side, s32 kind, char *label);
void CharSel_Init(s32 section);
void CharSel_Term(void);
void CharSel_Draw(void);
void CharSel_Update(void);
void CharSel_Input(s32 *running);
s32 CharSel_Run(s32 section);
# 7 "/src/src/menu/menu_c_e.c" 2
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
# 8 "/src/src/menu/menu_c_e.c" 2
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
# 9 "/src/src/menu/menu_c_e.c" 2

# 1 "port/include/port_costume_numbers.h" 1





static void Port_CostumeNumberUvs(MFlash *movie) {
    s32 n, state;
    char plate[32];
    MFlashRef ref;
    for (n = 0; n < 8; n++) {
        MFlashUv uv = {0};
        sprintf(plate, "mc_color_plate_%d", n + 1);
        Flash_FindLabel(movie, 0, plate, &ref);
        if (ref.id < 0) continue;
        uv.x0 = (n % 2) * 64; uv.y0 = (n / 2) * 32;
        uv.x1 = uv.x0 + 64; uv.y1 = uv.y0 + 32;
        for (state = 0; state < 2; state++) {
            Flash_FindLabel(movie, plate, state ? "mc_color_text_on" : "mc_color_text_off", &ref);
            if (ref.id >= 0) Flash_ClipSetUv(movie, &ref, &uv);
        }
    }
}
# 11 "/src/src/menu/menu_c_e.c" 2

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
# 13 "/src/src/menu/menu_c_e.c" 2

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);
# 1 "include/battle/col_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/col_c.h" 2
# 34 "include/battle/col_c.h"
typedef struct FontGlyph {
               u16 code;
               u16 u;
               u16 v;
} FontGlyph;


typedef struct FontTex {
               s32 pixels;
               s32 clut;
               u8 unk08[0x18];
               s32 tbp;
               s32 cbp;
               u8 unk28[8];
               u64 tex0;
               s32 pixelsPtr;
               s32 clutPtr;
} FontTex;


typedef struct FontData {
               u8 unk00[0xC];
               FontTex * __ptr32 __uptr tex;
               s32 unk10;
               FontGlyph * __ptr32 __uptr glyphs;
               s32 glyphCount;
               s32 unk1C;
               s32 lineHeight;
} FontData;


typedef struct FontSlot {
               FontData * __ptr32 __uptr data;
               u32 tbp;
               s32 cbp;
               s32 unk0C;
               s32 lineHeight;
} FontSlot;


typedef struct FontCursor {
               s32 homeX;
               s32 homeY;
               s32 x;
               s32 y;
} FontCursor;

struct FontCmd;


typedef s32 (* __ptr32 __uptr FontBeginFn)(s32 vramBase);

typedef void (* __ptr32 __uptr FontTagFn)(u64 * __ptr32 __uptr *pkt, struct FontCmd *cmd, struct FontCmd *saved, s32 *x,
                          s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase, s32 draw);


typedef struct FontStyle {
               f32 scaleX;
               f32 scaleY;
               f32 scale;
               u32 color;
               u32 color2;
               s32 spacingX;
               s32 spacingY;
               u32 align;
               s32 flags;
               u32 shadowMode;
               u32 shadowColor;
               u16 shadowDx;
               u16 shadowDy;
               u16 clipX0;
               u16 clipY0;
               u16 clipX1;
               u16 clipY1;
               s32 userFlags;
               FontBeginFn begin;
               FontTagFn tag;
               void * __ptr32 __uptr tagArg;
} FontStyle;


typedef struct FontCmd {
               s32 kind;
               s32 arg;
               s16 x;
               s16 y;
               s16 homeX;
               s16 digits;
               f32 scaleX;
               f32 scaleY;
               u16 spacingX;
               u16 spacingY;
               u32 color;
               u32 color2;
               u32 shadowMode;
               u32 shadowColor;
               u16 shadowDx;
               u16 shadowDy;
               u16 clipX0;
               u16 clipY0;
               u16 clipX1;
               u16 clipY1;
               s32 userFlags;
               u32 align;
               s32 flags;
               FontBeginFn begin;
               FontTagFn tag;
               s32 vramBase;
               void * __ptr32 __uptr tagArg;
} FontCmd;


s32 Font_DrawCharNow(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 *x, s32 *y, u16 ch);
void Font_SetBeginCallback(FontBeginFn fn);
void Font_SetTagCallback(FontTagFn fn, void *arg);
# 157 "include/battle/col_c.h"
typedef struct FontIconName {
               u16 chars[4];
               s32 len;
} FontIconName;


typedef struct FontIconDef {
               u8 tex;
               u8 size;
               u8 advance;
               u8 unk03;
               u16 frameCount;
               s8 frameTime[6];
} FontIconDef;


typedef struct FontIconEntry {
               FontIconName * __ptr32 __uptr name;
               FontIconDef * __ptr32 __uptr icon;
               f32 scale;
} FontIconEntry;


typedef struct FontIconRes {
               u8 unk00[0x10];
               FontTex * __ptr32 __uptr tex;
} FontIconRes;

struct FontTagDef;
typedef void (* __ptr32 __uptr FontTagHandler)(struct FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x,
                               s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase, s32 draw);


typedef struct FontTagDef {
               u16 * __ptr32 __uptr name;
               u16 len;
               FontTagHandler handler;
               s32 hasArg;
} FontTagDef;
# 16 "/src/src/menu/menu_c_e.c" 2
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_Count(void);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 17 "/src/src/menu/menu_c_e.c" 2
# 1 "port/include/plat_songs.h" 1
# 22 "port/include/plat_songs.h"
void PortSongs_Init(void);
int PortSongs_StoryBattleBgm(const char *chapter);
int PortSongs_StoryDurationMs(const char *chapter,int saga,int title);
int PortSongs_StoryBgm(const char *chapter,int saga,int title);
void PortSongs_Refresh(void);
int PortSongs_Count(void);
int PortSongs_Offset(int index);


extern char gPortSongNames[256][64];
extern int gPortSongCount;
extern int gPortSongOffsets[256];


int PortSongs_Alias(const char *rel, char *out, unsigned n);
int PortSongs_IsFile(const char *path);
# 18 "/src/src/menu/menu_c_e.c" 2
# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  struct _iobuf {
    char *_ptr;
    int _cnt;
    char *_base;
    int _flag;
    int _file;
    int _charbuf;
    int _bufsiz;
    char *_tmpfname;
  };
  typedef struct _iobuf FILE;
# 78 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 1 3




  typedef long _off_t;

  typedef long off32_t;





  __extension__ typedef long long _off64_t;

  __extension__ typedef long long off64_t;
# 26 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 3
typedef off32_t off_t;
# 79 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

__attribute__ ((__dllimport__)) FILE *__cdecl __acrt_iob_func(unsigned index);


  __attribute__ ((__dllimport__)) FILE *__cdecl __iob_func(void);
# 102 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __extension__ typedef long long fpos_t;
# 142 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);

extern
  __attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));

extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);

extern
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
# 560 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;

  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;

  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl scanf(const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...) ;






#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vscanf(const char * __restrict__ Format, va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vsscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vscanf (__format, __local_argv);
  }


#pragma GCC diagnostic pop






  __attribute__ ((__dllimport__)) int __cdecl _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _flsbuf(int _Ch,FILE *_File);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);

  void __cdecl clearerr(FILE *_File);
  int __cdecl fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fcloseall(void);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fdopen(int _FileHandle,const char *_Mode);

  int __cdecl feof(FILE *_File);
  int __cdecl ferror(FILE *_File);
  int __cdecl fflush(FILE *_File);
  int __cdecl fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fgetchar(void);
  int __cdecl fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __cdecl fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__cdecl fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fileno(FILE *_File);



  __attribute__ ((__dllimport__)) char *__cdecl _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _flushall(void);
  FILE *__cdecl fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __cdecl fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fputchar(int _Ch);
  int __cdecl fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __cdecl fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__cdecl freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  int __cdecl fsetpos(FILE *_File,const fpos_t *_Pos);
  int __cdecl fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __cdecl fseek(FILE *_File,long _Offset,int _Origin);
  long __cdecl ftell(FILE *_File);



  __attribute__ ((__dllimport__)) int __cdecl _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __cdecl _ftelli64(FILE *_File);
# 684 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int fseeko64(FILE* stream, _off64_t offset, int whence);
  int fseeko(FILE* stream, _off_t offset, int whence);

  _off_t ftello(FILE * stream);
  _off64_t ftello64(FILE * stream);
# 705 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  size_t __cdecl fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __cdecl getc(FILE *_File);
  int __cdecl getchar(void);
  __attribute__ ((__dllimport__)) int __cdecl _getmaxstdio(void);
  char *__cdecl gets(char *_Buffer) ;
  int __cdecl _getw(FILE *_File);


  void __cdecl perror(const char *_ErrMsg);


  __attribute__ ((__dllimport__)) int __cdecl _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__cdecl _popen(const char *_Command,const char *_Mode);





  int __cdecl putc(int _Ch,FILE *_File);
  int __cdecl putchar(int _Ch);
  int __cdecl puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _putw(int _Word,FILE *_File);


  int __cdecl remove(const char *_Filename);
  int __cdecl rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __cdecl _unlink(const char *_Filename);

  int __cdecl unlink(const char *_Filename) ;


  void __cdecl rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _rmtmp(void);
  void __cdecl setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __cdecl _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _get_output_format(void);
  int __cdecl setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
# 765 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scprintf(const char * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;

  FILE *__cdecl tmpfile(void) ;
  char *__cdecl tmpnam(char *_Buffer);
  int __cdecl ungetc(int _Ch,FILE *_File);
# 787 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
# 854 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"






  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_vsnprintf(char * __restrict__ d,size_t n,const char * __restrict__ format,va_list arg)
                                                                         ;

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv)
  {



    return __ms_vsnprintf (__stream, __n, __format, __local_argv);
  }

  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
# 892 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __ms_vsnprintf (__stream, __n, __format, __local_argv);
  __builtin_va_end( __local_argv );
  return __retval;
}
# 947 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic pop




  __attribute__ ((__dllimport__)) int __cdecl _vscprintf(const char * __restrict__ _Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __cdecl _get_printf_count_output(void);




                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);

                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);

                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wscanf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);

                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wprintf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);
# 1239 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl wscanf(const wchar_t * __restrict__ _Format,...) ;

  int __cdecl __ms_vwscanf (const wchar_t * __restrict__ , va_list);
  int __cdecl __ms_vfwscanf (FILE * __restrict__ ,const wchar_t * __restrict__ ,va_list);
  int __cdecl __ms_vswscanf (const wchar_t * __restrict__ ,const wchar_t * __restrict__ ,va_list);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfwscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vswscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (1)))
  int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vwscanf (__format, __local_argv);
  }



  int __cdecl fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __cdecl wprintf(const wchar_t * __restrict__ _Format,...);
  int __cdecl vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __cdecl vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1283 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);


  wint_t __cdecl fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwchar(void);
  wint_t __cdecl fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwchar(wchar_t _Ch);
  wint_t __cdecl getwc(FILE *_File);
  wint_t __cdecl getwchar(void);
  wint_t __cdecl putwc(wchar_t _Ch,FILE *_File);
  wint_t __cdecl putwchar(wchar_t _Ch);
  wint_t __cdecl ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__cdecl fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __cdecl fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __cdecl _putws(const wchar_t *_Str);
# 1365 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1379 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl __ms_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __cdecl __ms_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...)
  {
    int r;
    va_list argp;
    __builtin_va_start (argp, format);
    r = _vsnwprintf (s, n, format, argp);
    __builtin_va_end (argp);
    return r;
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int __cdecl vsnwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg)
  {
    return _vsnwprintf(s,n,format,arg);
  }





  __attribute__ ((__dllimport__)) int __cdecl _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);



# 1 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 2 3
# 25 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vswprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return vsnwprintf( __stream, __count, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int swprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv;

  __builtin_va_start( __local_argv, __format );
  __retval = vswprintf( __stream, __count, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 1407 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1416 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;



  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) FILE *__cdecl _wpopen(const wchar_t *_Command,const wchar_t *_Mode);




  __attribute__ ((__dllimport__)) int __cdecl _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _ungetwc_nolock(wint_t _Ch,FILE *_File);
# 1472 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) void __cdecl _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __cdecl _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __cdecl _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __cdecl _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _ungetc_nolock(int _Ch,FILE *_File);





  char *__cdecl tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __cdecl fcloseall(void) ;
  FILE *__cdecl fdopen(int _FileHandle,const char *_Format) ;
  int __cdecl fgetchar(void) ;
  int __cdecl fileno(FILE *_File) ;
  int __cdecl flushall(void) ;
  int __cdecl fputchar(int _Ch) ;
  int __cdecl getw(FILE *_File) ;
  int __cdecl putw(int _Ch,FILE *_File) ;
  int __cdecl rmtmp(void) ;
# 1514 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
# 1528 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
# 1537 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
void __cdecl __mingw_str_free(void *ptr);






  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
# 1568 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);







#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl clearerr_s(FILE *_File);

  size_t __cdecl fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 494 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fprintf_s(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _fscanf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fscanf_s(FILE *_File, const char *_Format, ...);
  int __cdecl printf_s(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl scanf_s(const char *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _fscanf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_s_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl sscanf_s(const char *_Src,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s(const char *_Src,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  int __cdecl vfprintf_s(FILE *_File,const char *_Format,va_list _ArgList);
  int __cdecl vprintf_s(const char *_Format,va_list _ArgList);

  int __cdecl vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl vsprintf_s(char *_DstBuf,size_t _Size,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl sprintf_s(char *_DstBuf,size_t _DstSize,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p(FILE *_File,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p(const char *_Format,...);
  __declspec(dllimport) int __cdecl _vscprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_l(char *_DstBuf,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_l(char *_DstBuf,const char *_Format,_locale_t,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_s_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *,_locale_t _Locale,va_list _ArgList);
# 568 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);

  __attribute__ ((__dllimport__)) char* __cdecl gets_s(char*,rsize_t);


  __attribute__ ((__dllimport__)) errno_t __cdecl tmpnam_s(char*,rsize_t);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws_s(wchar_t *_Str,size_t _SizeInWords);
# 786 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fwprintf_s(FILE *_File,const wchar_t *_Format,...);
  int __cdecl wprintf_s(const wchar_t *_Format,...);
  int __cdecl vfwprintf_s(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  int __cdecl vwprintf_s(const wchar_t *_Format,va_list _ArgList);

  int __cdecl vswprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,va_list _ArgList);

  int __cdecl swprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,...);


  __attribute__ ((__dllimport__)) int __cdecl _wprintf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_s_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fwscanf_s(FILE *_File, const wchar_t *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_s_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl swscanf_s(const wchar_t *_Src,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl wscanf_s(const wchar_t *_Format, ...);







  __attribute__ ((__dllimport__)) errno_t __cdecl _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);



  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p(FILE *_File,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p(const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vswprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p(const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vscwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl __swprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,...);
  __attribute__ ((__dllimport__)) int __cdecl __vswprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,va_list _Args);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_l(const wchar_t *_Format,_locale_t _Locale,...);





  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 1582 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 19 "/src/src/menu/menu_c_e.c" 2
# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 1 3
# 15 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl _itow_s (int _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ltow_s (long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ultow_s (unsigned long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wgetenv_s(size_t *_ReturnSize,wchar_t *_DstBuf,size_t _DstSizeInWords,const wchar_t *_VarName);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wdupenv_s(wchar_t **_Buffer,size_t *_BufferSizeInWords,const wchar_t *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _i64tow_s(long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64tow_s(unsigned long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wmakepath_s(wchar_t *_PathResult,size_t _SizeInWords,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wputenv_s(const wchar_t *_Name,const wchar_t *_Value);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wsearchenv_s(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath,size_t _SizeInWords);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wsplitpath_s(const wchar_t *_FullPath,wchar_t *_Drive,size_t _DriveSizeInWords,wchar_t *_Dir,size_t _DirSizeInWords,wchar_t *_Filename,size_t _FilenameSizeInWords,wchar_t *_Ext,size_t _ExtSizeInWords);
# 11 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 1 3
# 25 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/limits.h" 1 3





# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 7 "/usr/x86_64-w64-mingw32/include/limits.h" 2 3
# 26 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 2 3
# 12 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 26 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(push,8)
# 50 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef int (__cdecl *_onexit_t)(void);
# 60 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef struct _div_t {
    int quot;
    int rem;
  } div_t;

  typedef struct _ldiv_t {
    long quot;
    long rem;
  } ldiv_t;





#pragma pack(4)
  typedef struct {
    unsigned char ld[10];
  } _LDOUBLE;
#pragma pack()



  typedef struct {
    double x;
  } _CRT_DOUBLE;

  typedef struct {
    float f;
  } _CRT_FLOAT;




  typedef struct {
    long double x;
  } _LONGDOUBLE;



#pragma pack(4)
  typedef struct {
    unsigned char ld12[12];
  } _LDBL12;
#pragma pack()
# 116 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___mb_cur_max;




__attribute__ ((__dllimport__)) int __cdecl ___mb_cur_max_func(void);
# 143 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef void (__cdecl *_purecall_handler)(void);

  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _set_purecall_handler(_purecall_handler _Handler);
  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _get_purecall_handler(void);

  typedef void (__cdecl *_invalid_parameter_handler)(const wchar_t *,const wchar_t *,const wchar_t *,unsigned int,uintptr_t);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _set_invalid_parameter_handler(_invalid_parameter_handler _Handler);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _get_invalid_parameter_handler(void);



  __attribute__ ((__dllimport__)) extern int *__cdecl _errno(void);

  errno_t __cdecl _set_errno(int _Value);
  errno_t __cdecl _get_errno(int *_Value);

  __attribute__ ((__dllimport__)) unsigned long *__cdecl __doserrno(void);

  errno_t __cdecl _set_doserrno(unsigned long _Value);
  errno_t __cdecl _get_doserrno(unsigned long *_Value);
# 173 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern __declspec(dllimport) char *_sys_errlist[1];
  extern __declspec(dllimport) int _sys_nerr;





  __attribute__ ((__dllimport__)) char ***__cdecl __p___argv(void);
  __attribute__ ((__dllimport__)) int *__cdecl __p__fmode(void);
# 191 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  errno_t __cdecl _get_pgmptr(char **_Value);
  errno_t __cdecl _get_wpgmptr(wchar_t **_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_fmode(int _Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_fmode(int *_PMode);
# 282 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___argc;



  extern char *** __imp___argv;



  extern wchar_t *** __imp___wargv;
# 322 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern char *** __imp__environ;




  extern wchar_t *** __imp__wenviron;






  extern char ** __imp__pgmptr;




  extern wchar_t ** __imp__wpgmptr;




  extern unsigned int * __imp__osplatform;




  extern unsigned int * __imp__osver;




  extern unsigned int * __imp__winver;




  extern unsigned int * __imp__winmajor;




  extern unsigned int * __imp__winminor;





  errno_t __cdecl _get_osplatform(unsigned int *_Value);
  errno_t __cdecl _get_osver(unsigned int *_Value);
  errno_t __cdecl _get_winver(unsigned int *_Value);
  errno_t __cdecl _get_winmajor(unsigned int *_Value);
  errno_t __cdecl _get_winminor(unsigned int *_Value);
# 388 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__nothrow__)) exit(int _Code) __attribute__ ((__noreturn__));
  void __cdecl __attribute__ ((__nothrow__)) _exit(int _Code) __attribute__ ((__noreturn__));



  void __cdecl _Exit(int) __attribute__ ((__noreturn__));
# 402 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__noreturn__)) abort(void);




  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_abort_behavior(unsigned int _Flags,unsigned int _Mask);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);


  __extension__ long long __cdecl _abs64(long long);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __cdecl _abs64(long long x) {
    return __builtin_llabs(x);
  }


  int __cdecl atexit(void (__cdecl *)(void));


  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);

  int __cdecl atoi(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoi_l(const char *_Str,_locale_t _Locale);
  long __cdecl atol(const char *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _atol_l(const char *_Str,_locale_t _Locale);


  void *__cdecl bsearch(const void *_Key,const void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));
  void __cdecl qsort(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));

  unsigned short __cdecl _byteswap_ushort(unsigned short _Short);
  unsigned long __cdecl _byteswap_ulong (unsigned long _Long);
  __extension__ unsigned long long __cdecl _byteswap_uint64(unsigned long long _Int64);
  div_t __cdecl div(int _Numerator,int _Denominator);
  char *__cdecl getenv(const char *_VarName) ;
  __attribute__ ((__dllimport__)) char *__cdecl _itoa(int _Value,char *_Dest,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _i64toa(long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _ui64toa(unsigned long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64(const char *_String);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64_l(const char *_String,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  ldiv_t __cdecl ldiv(long _Numerator,long _Denominator);
  __attribute__ ((__dllimport__)) char *__cdecl _ltoa(long _Value,char *_Dest,int _Radix) ;
  int __cdecl mblen(const char *_Ch,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _mblen_l(const char *_Ch,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen(const char *_Str);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen_l(const char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen(const char *_Str,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen_l(const char *_Str,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mbtowc(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes);
  __attribute__ ((__dllimport__)) int __cdecl _mbtowc_l(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes,_locale_t _Locale);
  size_t __cdecl mbstowcs(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstowcs_l(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mkstemp(char *template_name);
  int __cdecl Port_Rand(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_error_mode(int _Mode);
  void __cdecl Port_Srand(unsigned int _Seed);
# 493 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr);
  float __cdecl __attribute__ ((__nothrow__)) strtof(const char * __restrict__ nptr, char ** __restrict__ endptr);

  long double __cdecl __attribute__ ((__nothrow__)) strtold(const char * __restrict__ , char ** __restrict__ );


  extern double __cdecl __attribute__ ((__nothrow__))
  __strtod (const char * __restrict__ , char ** __restrict__);







  float __cdecl __mingw_strtof (const char * __restrict__, char ** __restrict__);
  double __cdecl __mingw_strtod (const char * __restrict__, char ** __restrict__);
  long double __cdecl __mingw_strtold(const char * __restrict__, char ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _strtod_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl strtol(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _strtol_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl strtoul(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _strtoul_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);


  int __cdecl system(const char *_Command);

  __attribute__ ((__dllimport__)) char *__cdecl _ultoa(unsigned long _Value,char *_Dest,int _Radix) ;
  int __cdecl wctomb(char *_MbCh,wchar_t _WCh) ;
  __attribute__ ((__dllimport__)) int __cdecl _wctomb_l(char *_MbCh,wchar_t _WCh,_locale_t _Locale) ;
  size_t __cdecl wcstombs(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) size_t __cdecl _wcstombs_l(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale) ;



  void *__cdecl calloc(size_t _NumOfElements,size_t _SizeOfElements);
  void __cdecl free(void *_Memory);
  void *__cdecl Port_Malloc(size_t _Size);
  void *__cdecl realloc(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) void *__cdecl _recalloc(void *_Memory,size_t _Count,size_t _Size);






  __attribute__ ((__dllimport__)) void __cdecl _aligned_free(void *_Memory);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_malloc(size_t _Size,size_t _Alignment);



  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_malloc(size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_realloc(void *_Memory,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_realloc(void *_Memory,size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment,size_t _Offset);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _itow(int _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ltow(long _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ultow(unsigned long _Value,wchar_t *_Dest,int _Radix) ;

  double __cdecl __mingw_wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl __mingw_wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);
  long double __cdecl __mingw_wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);
# 574 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);


  long double __cdecl wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _wcstod_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl wcstol(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _wcstol_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl wcstoul(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _wcstoul_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wgetenv(const wchar_t *_VarName) ;


  __attribute__ ((__dllimport__)) int __cdecl _wsystem(const wchar_t *_Command);

  __attribute__ ((__dllimport__)) double __cdecl _wtof(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) double __cdecl _wtof_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) long __cdecl _wtol(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _wtol_l(const wchar_t *_Str,_locale_t _Locale);

  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _i64tow(long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _ui64tow(unsigned long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64(const wchar_t *_Str);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64_l(const wchar_t *_Str,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64_l(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64_l(const wchar_t *_Str ,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);


  __attribute__ ((__dllimport__)) int __cdecl _putenv(const char *_EnvString);
  __attribute__ ((__dllimport__)) int __cdecl _wputenv(const wchar_t *_EnvString);



  __attribute__ ((__dllimport__)) char *__cdecl _fullpath(char *_FullPath,const char *_Path,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) char *__cdecl _ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  __attribute__ ((__dllimport__)) int __cdecl _atodbl(_CRT_DOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl(_LDOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt(_CRT_FLOAT *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atodbl_l(_CRT_DOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl_l(_LDOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt_l(_CRT_FLOAT *_Result,char *_Str,_locale_t _Locale);
# 637 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
unsigned long __cdecl _lrotl(unsigned long,int);
unsigned long __cdecl _lrotr(unsigned long,int);





  __attribute__ ((__dllimport__)) void __cdecl _makepath(char *_Path,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  _onexit_t __cdecl _onexit(_onexit_t _Func);
# 655 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  __extension__ unsigned long long __cdecl _rotl64(unsigned long long _Val,int _Shift);
  __extension__ unsigned long long __cdecl _rotr64(unsigned long long Value,int Shift);






  unsigned int __cdecl _rotr(unsigned int _Val,int _Shift);
  unsigned int __cdecl _rotl(unsigned int _Val,int _Shift);


  __extension__ unsigned long long __cdecl _rotr64(unsigned long long _Val,int _Shift);
  __attribute__ ((__dllimport__)) void __cdecl _searchenv(const char *_Filename,const char *_EnvVar,char *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _splitpath(const char *_FullPath,char *_Drive,char *_Dir,char *_Filename,char *_Ext) ;
  __attribute__ ((__dllimport__)) void __cdecl _swab(char *_Buf1,char *_Buf2,int _SizeInBytes);



  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wfullpath(wchar_t *_FullPath,const wchar_t *_Path,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) void __cdecl _wmakepath(wchar_t *_ResultPath,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);




  __attribute__ ((__dllimport__)) void __cdecl _wsearchenv(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _wsplitpath(const wchar_t *_FullPath,wchar_t *_Drive,wchar_t *_Dir,wchar_t *_Filename,wchar_t *_Ext) ;


  __attribute__ ((__dllimport__)) void __cdecl _beep(unsigned _Frequency,unsigned _Duration) __attribute__ ((__deprecated__));

  __attribute__ ((__dllimport__)) void __cdecl _seterrormode(int _Mode) __attribute__ ((__deprecated__));
  __attribute__ ((__dllimport__)) void __cdecl _sleep(unsigned long _Duration) __attribute__ ((__deprecated__));
# 708 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  char *__cdecl ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  char *__cdecl fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  char *__cdecl gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  char *__cdecl itoa(int _Val,char *_DstBuf,int _Radix) ;
  char *__cdecl ltoa(long _Val,char *_DstBuf,int _Radix) ;
  int __cdecl putenv(const char *_EnvString) ;



  void __cdecl swab(char *_Buf1,char *_Buf2,int _SizeInBytes) ;


  char *__cdecl ultoa(unsigned long _Val,char *_Dstbuf,int _Radix) ;
  _onexit_t __cdecl onexit(_onexit_t _Func);





  typedef struct { __extension__ long long quot, rem; } lldiv_t;

  __extension__ lldiv_t __cdecl lldiv(long long, long long);

  __extension__ long long __cdecl llabs(long long);




  __extension__ long long __cdecl strtoll(const char * __restrict__, char ** __restrict, int);
  __extension__ unsigned long long __cdecl strtoull(const char * __restrict__, char ** __restrict__, int);


  __extension__ long long __cdecl atoll (const char *);


  __extension__ long long __cdecl wtoll (const wchar_t *);
  __extension__ char *__cdecl lltoa (long long, char *, int);
  __extension__ char *__cdecl ulltoa (unsigned long long , char *, int);
  __extension__ wchar_t *__cdecl lltow (long long, wchar_t *, int);
  __extension__ wchar_t *__cdecl ulltow (unsigned long long, wchar_t *, int);
# 766 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 2 3





  __attribute__ ((__dllimport__)) errno_t __cdecl _dupenv_s(char **_PBuffer,size_t *_PBufferSizeInBytes,const char *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _itoa_s(int _Value,char *_DstBuf,size_t _Size,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _i64toa_s(long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64toa_s(unsigned long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ltoa_s(long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl mbstowcs_s(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _mbstowcs_s_l(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ultoa_s(unsigned long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wctomb_s_l(int *_SizeConverted,char *_MbCh,size_t _SizeInBytes,wchar_t _WCh,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl wcstombs_s(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcstombs_s_l(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes,_locale_t _Locale);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ecvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDights,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _fcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDec,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _gcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDigits);
  __attribute__ ((__dllimport__)) errno_t __cdecl _makepath_s(char *_PathResult,size_t _Size,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  __attribute__ ((__dllimport__)) errno_t __cdecl _putenv_s(const char *_Name,const char *_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _searchenv_s(const char *_Filename,const char *_EnvVar,char *_ResultPath,size_t _SizeInBytes);

  __attribute__ ((__dllimport__)) errno_t __cdecl _splitpath_s(const char *_FullPath,char *_Drive,size_t _DriveSize,char *_Dir,size_t _DirSize,char *_Filename,size_t _FilenameSize,char *_Ext,size_t _ExtSize);




  __attribute__ ((__dllimport__)) void __cdecl qsort_s(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(void *,const void *,const void *),void *_Context);
# 769 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/malloc.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(push,8)
# 46 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  typedef struct _heapinfo {
    int *_pentry;
    size_t _size;
    int _useflag;
  } _HEAPINFO;


  extern unsigned int _amblksiz;
# 103 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
void * __mingw_aligned_malloc (size_t _Size, size_t _Alignment);
void __mingw_aligned_free (void *_Memory);
void * __mingw_aligned_offset_realloc (void *_Memory, size_t _Size, size_t _Alignment, size_t _Offset);
void * __mingw_aligned_realloc (void *_Memory, size_t _Size, size_t _Offset);




  __attribute__ ((__dllimport__)) int __cdecl _resetstkoflw (void);

  __attribute__ ((__dllimport__)) unsigned long __cdecl _set_malloc_crt_max_wait(unsigned long _NewValue);

  __attribute__ ((__dllimport__)) void *__cdecl _expand(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) size_t __cdecl _msize(void *_Memory);






  __attribute__ ((__dllimport__)) size_t __cdecl _get_sbh_threshold(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_sbh_threshold(size_t _NewValue);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_amblksiz(size_t _Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_amblksiz(size_t *_Value);
  __attribute__ ((__dllimport__)) int __cdecl _heapadd(void *_Memory,size_t _Size);
  __attribute__ ((__dllimport__)) int __cdecl _heapchk(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapmin(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapset(unsigned int _Fill);
  __attribute__ ((__dllimport__)) int __cdecl _heapwalk(_HEAPINFO *_EntryInfo);
  __attribute__ ((__dllimport__)) size_t __cdecl _heapused(size_t *_Used,size_t *_Commit);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _get_heap_handle(void);
# 146 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void *_MarkAllocaS(void *_Ptr,unsigned int _Marker) {
    if(_Ptr) {
      *((unsigned int*)_Ptr) = _Marker;
      _Ptr = (char*)_Ptr + 16;
    }
    return _Ptr;
  }
# 165 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void __cdecl _freea(void *_Memory) {
    unsigned int _Marker;
    if(_Memory) {
      _Memory = (char*)_Memory - 16;
      _Marker = *(unsigned int *)_Memory;
      if(_Marker==0xDDDD) {
 free(_Memory);
      }





    }
  }
# 211 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(pop)
# 770 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 20 "/src/src/menu/menu_c_e.c" 2





static s32 sPortStagesAdded;
static s32 sPortSongsAdded;
static s32 sPortSongNameHidden, sPortStageNameHidden;


extern volatile int gUiNameX, gUiNameY, gUiNameW, gUiNameH;
extern volatile int gUiNameIdx, gUiNameReady;
extern volatile int gUiSongX, gUiSongY, gUiSongW, gUiSongH;
extern volatile int gUiSongIdx, gUiSongReady, gUiSongLit;




static MTexRes * __ptr32 __uptr sCharFace[2];
# 54 "/src/src/menu/menu_c_e.c"
CharSel * __ptr32 __uptr gCharSel = 0;

static int sCharSelFaceChara[2]={-1,-1},sCharSelFaceCostume[2]={-1,-1};
extern void CharSel_RequestFace(s32 side);
static s32 Port_CharSelFaceFile(s32 side){s32 cid=gCharSel->side[side]->chara;return Port_Beta8PortraitResolve(cid,gCharSel->side[side]->colorPlate,(cid>=0&&cid<=160?cid:0)+0x2F9);}



extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void IconWin_SetIcon(s32 icon);
extern s32 ChrGrid_IsSelectable(MChrCell *cells, s32 index);
extern s32 ChrGrid_MoveRight(MChrCell *cells, s32 *col, s32 row);
extern s32 ChrGrid_MoveLeft(MChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveDown(MChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveUp(MChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_NextForm(s32 *forms, s32 *index);
extern void ChrGrid_PrevForm(s32 *forms, s32 *index);
extern s32 ChrGrid_FixCursor(MChrCell *cells, s32 *col, s32 *row, s32 rows);
extern s32 StgGrid_IsSelectable(s32 *ids, s32 index);
extern void StgGrid_MoveRight(s32 *ids, s32 *col, s32 row);
extern void StgGrid_MoveLeft(s32 *ids, s32 *col, s32 row);
extern void StgGrid_MoveDown(s32 *ids, s32 *col, s32 *row, s32 rows);
extern void StgGrid_MoveUp(s32 *ids, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_Build(s32 *outCount, MChrCell *out, s32 *inCount, MChrCell *in, s32 *customCount,
                          MChrCell *custom);
extern void StgGrid_ApplyUnlocks(s32 *count, s32 *ids);
extern void BgmList_ApplyUnlocks(s32 *count, s32 *ids);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);

extern void *memcpy(void *, const void *, u32);
extern void ItemPanel_SetChara(s32 side, s32 chara, s32 index, s32 set, s32 saved);
extern void ItemPanel_Show(s32 side);
extern s32 ItemPanel_Input(s32 side, s32 pad);
extern void ItemPanel_Hide(s32 side);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);


extern void ItemPanel_Init(void *data, s32 side);
extern void ItemPanel_Term(s32 side);
extern void ItemPanel_Draw(s32 side);
extern void ItemPanel_Update(s32 side);
extern void ItemHelp_Init(void *data);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 arg);


void CharSel_SetStageChips(void) {
    s32 slot[6] = { 8, 11, 12, 13, 14, 15 };
    s32 i;

    for (i = 0; i < 6; i++) {
        s32 id = gCharSel->stageIds[i + gCharSel->stage->row * 6];
        MTexRes * __ptr32 __uptr res;

        gCharSel->stage->chip[1][i] = gCharSel->stage->chip[0][i];
        gCharSel->stage->chip[0][i] = id;



        {
            s32 icon;
            if (id == 0x3E) {
                icon = 37;
            } else if (id == 0x3F) {
                icon = 38;
            } else if (id >= 0x24) {
                icon = 1 + (id - 0x24) % 36;
            } else {
                icon = id + 1;
            }
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->stagePack) + ((((u32 * __ptr32 __uptr )(gCharSel->stagePack))[icon] >> 2) << 2));
        }



        gCharSel->tex[41 + i] = gCharSel->tex[slot[i]];
        gCharSel->tex[slot[i]] = res->tex;
    }
}


void CharSel_SetRowChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = gCharSel->cells[side][i + gCharSel->side[side]->row * 7].id;
        MTexRes * __ptr32 __uptr res;

        gCharSel->side[side]->prevChip[i] = gCharSel->side[side]->chip[i];
        gCharSel->side[side]->chip[i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->chipPack) + ((((u32 * __ptr32 __uptr )(gCharSel->chipPack))[id + 1] >> 2) << 2));
        }
        gCharSel->sideTex[side][18 + i] = gCharSel->sideTex[side][slot[i]];
        gCharSel->sideTex[side][slot[i]] = res->tex;
    }
}


void CharSel_SetCellFormChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id;
        MTexRes * __ptr32 __uptr res;

        if (i < gCharSel->cells[side][gCharSel->side[side]->col + gCharSel->side[side]->row * 7].formCount) {
            id = gCharSel->cells[side][gCharSel->side[side]->col + gCharSel->side[side]->row * 7].form[i];
        } else {
            id = 0xA4;
        }
        gCharSel->side[side]->prevChip[i] = gCharSel->side[side]->chip[i];
        gCharSel->side[side]->chip[i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->chipPack) + ((((u32 * __ptr32 __uptr )(gCharSel->chipPack))[id + 1] >> 2) << 2));
        }
        gCharSel->sideTex[side][18 + i] = gCharSel->sideTex[side][slot[i]];
        gCharSel->sideTex[side][slot[i]] = res->tex;
    }
}


void CharSel_SetCustomChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = gCharSel->custom[side][i + gCharSel->side[side]->customRow * 7].id;
        MTexRes * __ptr32 __uptr res;

        gCharSel->side[side]->prevChip[i] = gCharSel->side[side]->chip[i];
        gCharSel->side[side]->chip[i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->chipPack) + ((((u32 * __ptr32 __uptr )(gCharSel->chipPack))[id + 1] >> 2) << 2));
        }
        gCharSel->sideTex[side][18 + i] = gCharSel->sideTex[side][slot[i]];
        gCharSel->sideTex[side][slot[i]] = res->tex;
    }
}


void CharSel_SetFormChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id;
        MTexRes * __ptr32 __uptr res;

        if (i < gCharSel->custom[side][gCharSel->side[side]->customCol + gCharSel->side[side]->customRow * 7].formCount) {
            id = gCharSel->custom[side][gCharSel->side[side]->customCol + gCharSel->side[side]->customRow * 7].form[i];
        } else {
            id = 0xA4;
        }
        gCharSel->side[side]->prevChip[i] = gCharSel->side[side]->chip[i];
        gCharSel->side[side]->chip[i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->chipPack) + ((((u32 * __ptr32 __uptr )(gCharSel->chipPack))[id + 1] >> 2) << 2));
        }
        gCharSel->sideTex[side][18 + i] = gCharSel->sideTex[side][slot[i]];
        gCharSel->sideTex[side][slot[i]] = res->tex;
    }
}


void CharSel_UpdateFaceLoad(void) {

    s32 faceSide;
    for(faceSide=0;faceSide<2;faceSide++){
        s32 side=faceSide,cid=gCharSel->side[side]->chara,cost=gCharSel->side[side]->colorPlate;
        if(gCharSel->side[side]->flags&2){
            if(sCharSelFaceChara[side]==cid&&sCharSelFaceCostume[side]!=cost)CharSel_RequestFace(side);
            sCharSelFaceChara[side]=cid;sCharSelFaceCostume[side]=cost;
        }
    }


    MTexRes * __ptr32 __uptr res;

    switch (gCharSel->faceState) {
    case 5:
        if (gCharSel->side[gCharSel->faceSide ^ 1]->flags & 1) {
            gCharSel->faceSide ^= 1;
        }
        gCharSel->faceState = 6;
        break;
    case 6:
        if (gCharSel->side[gCharSel->faceSide]->flags & 1) {
            gCharSel->side[gCharSel->faceSide]->flags ^= 1;
        }
        gCharSel->faceState = 1;
        break;
    case 1:
        File_CancelRequests();
        {


            s32 fc = gCharSel->side[gCharSel->faceSide]->chara;
            if (fc < 0 || fc > 160) {
                fc = 0;
            }
            ({ __auto_type __r2l1 = (gCharSel->faceFile[gCharSel->faceSide]); __auto_type __r2l2 = (Port_CharSelFaceFile(gCharSel->faceSide)); File_Request(__r2l2, __r2l1, 0x20800); });
        }
        gCharSel->faceState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gCharSel->faceState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gCharSel->faceFile[gCharSel->faceSide], gCharSel->faceRes[gCharSel->faceSide], 0);
        res = gCharSel->faceRes[gCharSel->faceSide];
        Res_RelocateOffsets(&res, res, res);
sCharFace[gCharSel->faceSide] = res;


        if (gCharSel->faceSide == 0) {
            gCharSel->tex[23] = ((res)->tex + (0) * 0x40);
        } else {
            gCharSel->tex[22] = ((res)->tex + (0) * 0x40);
        }
        gCharSel->side[gCharSel->faceSide]->flags |= 2;
        if (gCharSel->side[gCharSel->faceSide ^ 1]->flags & 1) {
            gCharSel->faceSide ^= 1;
            gCharSel->faceState = 6;
        } else {
            gCharSel->faceState = 4;
        }
        break;
    case 4:
        if (gCharSel->stageState != 4) {
            break;
        }
        if (gCharSel->side[0]->flags & 1) {
            gCharSel->tex[23] = 0;
            gCharSel->faceSide = 0;
            gCharSel->faceState = 6;
        } else if (gCharSel->side[1]->flags & 1) {
            gCharSel->tex[22] = 0;
            gCharSel->faceSide = 1;
            gCharSel->faceState = 6;
        }
        break;
    }
}


void CharSel_RequestFace(s32 side) {
    if (gCharSel->side[side]->flags & 2) {
        gCharSel->side[side]->flags ^= 2;
    } else if (gCharSel->faceSide == side) {
        gCharSel->faceState = 5;
    }
    gCharSel->side[side]->flags |= 1;
}


void CharSel_UpdateStageLoad(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gCharSel->stageState) {
    case 5:
        gCharSel->stageState = 6;
        break;
    case 6:
        if (gCharSel->flags & 0x20) {
            gCharSel->flags ^= 0x20;
        }
        gCharSel->stageState = 1;
        break;
    case 1:
        File_CancelRequests();
        ({ __auto_type __r2l3 = (gCharSel->stageFile); __auto_type __r2l4 = ((Port_IsAddedStage(gCharSel->stage->stage) ? 0x39D + ((gCharSel->stage->stage) - 0x2A) : 0x39D + (gCharSel->stage->stage))); File_Request(__r2l4, __r2l3, 0x3B800); });
        gCharSel->stageState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gCharSel->stageState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gCharSel->stageFile, gCharSel->stageRes[gCharSel->stageBuf], 0);
        res = gCharSel->stageRes[gCharSel->stageBuf];
        Res_RelocateOffsets(&res, res, res);
        gCharSel->bg[0] = res;
        gCharSel->stageBuf ^= 1;
        gCharSel->flags |= 0x40;
        gCharSel->stageState = 4;
        break;
    case 4:
        if (gCharSel->faceState != 4) {
            break;
        }
        if (gCharSel->flags & 0x20) {
            gCharSel->stageState = 6;
        }
        break;
    }
}


void CharSel_RequestStage(void) {
    if (gCharSel->flags & 0x40) {
        gCharSel->flags ^= 0x40;
    } else {
        gCharSel->stageState = 5;
    }
    gCharSel->flags |= 0x20;
    gCharSel->bg[0] = gCharSel->stageRes[gCharSel->stageBuf];
    gCharSel->bg[1] = gCharSel->stageRes[gCharSel->stageBuf ^ 1];
}


void CharSel_ClipGoto(s32 flash, s32 side, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr f = &gCharSel->flash[flash];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", gCharSel->side[side]->col);
        break;
    case 1:
        sprintf(name, "mc_chara_chip_%03d", gCharSel->side[side]->form);
        break;
    case 2:
        sprintf(name, "mc_custom_plate_%d", gCharSel->side[side]->customPlate + 1);
        break;
    case 5:
        sprintf(name, "mc_color_plate_%d", gCharSel->side[side]->colorPlate + 1);
        break;
    case 6:
        sprintf(name, "mc_chara_chip_%03d", gCharSel->side[side]->customCol);
        break;
    case 8:
        if (gCharSel->stage->col == 6) {
            sprintf(name, "mc_bgm_now");
        } else {
            sprintf(name, "mc_map_chip_%02d", gCharSel->stage->col);
        }
        break;
    case 3:
    case 7:
    case 9:
        return;
    case 4:
    default:
        break;
    }
    Flash_FindLabel(f, 0, name, &ref);
    Flash_ClipGotoLabel(f, &ref, label);
}
# 428 "/src/src/menu/menu_c_e.c"
void CharSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 cols;
    s32 stageCols;
    s32 stageRows;
    void * __ptr32 __uptr data;

    gCharSel = Heap_Alloc(0x3A4C, 0x20, 0, 2);
    memset(gCharSel, 0, 0x3A4C);
    sCharFace[0] = 0;
    sCharFace[1] = 0;
    if (gProgress->mode == 0x2D) {
        gCharSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc6) + ((((u32 * __ptr32 __uptr )(gMenuArc6))[section] >> 2) << 2));
        gCharSel->res = Sprite_Unpack(gCharSel->pack, 0, 0);
    } else {
        gCharSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc5) + ((((u32 * __ptr32 __uptr )(gMenuArc5))[section] >> 2) << 2));
        gCharSel->res = Sprite_Unpack(gCharSel->pack, 0, 0);
    }
    if (gProgress->mode == 0x2D) {
        ((CharSelProgress * __ptr32 __uptr )gProgress)->players = 0;
    }

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[47] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[17] = ((res)->tex + (0) * 0x40);
    gCharSel->tex[16] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[18] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[20] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[19] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[9] = ((res)->tex + (0) * 0x40);
    gCharSel->tex[40] = ((res)->tex + (1) * 0x40);
    if (((CharSelProgress * __ptr32 __uptr )gProgress)->players == 1) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[50] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gCharSel->tex[10] = ((res)->tex + (0) * 0x40);
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[39] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[38] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[2] = ((res)->tex + (1) * 0x40);
    gCharSel->tex[4] = ((res)->tex + (2) * 0x40);
    gCharSel->tex[5] = ((res)->tex + (4) * 0x40);
    gCharSel->tex[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[3] = ((res)->tex + (1) * 0x40);
    gCharSel->tex[1] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[21] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[24] = ((res)->tex + (0) * 0x40);
    gCharSel->tex[26] = ((res)->tex + (1) * 0x40);
    gCharSel->tex[25] = ((res)->tex + (2) * 0x40);
    gCharSel->tex[27] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->tex[47] = ((res)->tex + (0) * 0x40);
    gCharSel->tex[48] = ((res)->tex + (1) * 0x40);

    {



        extern void Port_NameFontSheets(int stage, int song, int songLit);
        Port_NameFontSheets((int)(u32)gCharSel->tex[39], (int)(u32)gCharSel->tex[19], (int)(u32)gCharSel->tex[20]);
    }

    Flash_Create(&gCharSel->flash[0], ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[15] >> 2) << 2)), gCharSel->tex);
    Flash_Play(&gCharSel->flash[0], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[0][0] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[0][2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[1][0] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[1][2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[0][1] = ((res)->tex + (1) * 0x40);
    gCharSel->sideTex[0][4] = ((res)->tex + (2) * 0x40);
    gCharSel->sideTex[0][5] = ((res)->tex + (4) * 0x40);
    gCharSel->sideTex[0][6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[1][1] = ((res)->tex + (1) * 0x40);
    gCharSel->sideTex[1][4] = ((res)->tex + (2) * 0x40);
    gCharSel->sideTex[1][5] = ((res)->tex + (4) * 0x40);
    gCharSel->sideTex[1][6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[0][7] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[1][7] = ((res)->tex + (0) * 0x40);
    gCharSel->tex[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[0][3] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[1][3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->sideTex[0][10] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[0][17] = ((res)->tex + (1) * 0x40);
    gCharSel->sideTex[1][10] = ((res)->tex + (0) * 0x40);
    gCharSel->sideTex[1][17] = ((res)->tex + (1) * 0x40);
    gCharSel->plateTex[0][4] = ((res)->tex + (1) * 0x40);
    gCharSel->plateTex[1][4] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gCharSel->flash[1], ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[24] >> 2) << 2)), gCharSel->sideTex[0]);
    Flash_Play(&gCharSel->flash[1], 1);
    Flash_Create(&gCharSel->flash[2], ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[25] >> 2) << 2)), gCharSel->sideTex[1]);
    Flash_Play(&gCharSel->flash[2], 1);

    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[48] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[0][9] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[0][0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[49] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[1][9] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[1][0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[0][7] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[0][3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[1][7] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[1][3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[0][2] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[0][5] = ((res)->tex + (1) * 0x40);
    gCharSel->plateTex[1][2] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[1][5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[29] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[0][6] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[0][8] = ((res)->tex + (1) * 0x40);
    gCharSel->plateTex[1][6] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[1][8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[30] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[0][10] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[0][1] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[31] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gCharSel->plateTex[1][10] = ((res)->tex + (0) * 0x40);
    gCharSel->plateTex[1][1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gCharSel->flash[3], ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[32] >> 2) << 2)), gCharSel->plateTex[0]);
    Flash_Play(&gCharSel->flash[3], 1);
    Flash_Create(&gCharSel->flash[4], ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[33] >> 2) << 2)), gCharSel->plateTex[1]);
    Flash_Play(&gCharSel->flash[4], 1);

    data = ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[53] >> 2) << 2));
    ItemPanel_Init(data, 0);
    ItemPanel_Init(data, 1);
    ItemHelp_Init(((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[51] >> 2) << 2)));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[55] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[54] >> 2) << 2)), res);
    gCharSel->unk3A48 = ((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));

    gCharSel->nameText = ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[43] >> 2) << 2));
    gCharSel->formText = ((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[44] >> 2) << 2));

        Port_TextPatch(gCharSel->nameText,213,"Oceanus Shenron");
        Port_TextPatch(gCharSel->nameText,245,"Oceanus Shenron (Dragon)");
        Port_TextPatch(gCharSel->nameText,247,"Gokoro");
        Port_TextPatch(gCharSel->formText,213,"3.5B");
        Port_TextPatch(gCharSel->formText,245,"7B");
    Port_Beta8PatchPowerText(gCharSel->formText);
    Port_Beta8PatchDragonNames(gCharSel->nameText);


    {

        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(gCharSel->nameText, 210, "Spopovich");
        Port_TextPatch(gCharSel->nameText, 212, "Yamu");
        Port_TextPatch(gCharSel->nameText, 214, "Gokhan");
        Port_TextPatch(gCharSel->nameText, 215, "Vegetto GT");
        Port_TextPatch(gCharSel->formText, 210, "180");
        Port_TextPatch(gCharSel->formText, 212, "200");
        Port_TextPatch(gCharSel->formText, 51, "100.000M");
        Port_TextPatch(gCharSel->formText, 214, "120.000M");
        Port_TextPatch(gCharSel->formText, 215, "20B");
        Port_TextPatch(gCharSel->formText, 29, "18K-18K-24K-30K-18K");
        Port_TextPatch(gCharSel->nameText, 216, "Gokhan Super Saiyajin");
        Port_TextPatch(gCharSel->nameText, 218, "Gokhan Super Saiyajin 2");
        Port_TextPatch(gCharSel->nameText, 219, "Gokhan Super Saiyajin 3");
        Port_TextPatch(gCharSel->nameText, 220, "Vegetto GT Super Saiyajin");
        Port_TextPatch(gCharSel->nameText, 221, "Vegetto GT Super Saiyajin 2");
        Port_TextPatch(gCharSel->nameText, 222, "Vegetto GT Super Saiyajin 3");
        Port_TextPatch(gCharSel->nameText, 223, "Vegetto GT Super Saiyajin 4");
        Port_TextPatch(gCharSel->formText, 216, "6B");
        Port_TextPatch(gCharSel->formText, 218, "48B");
        Port_TextPatch(gCharSel->formText, 219, "120B");
        Port_TextPatch(gCharSel->formText, 220, "1.000B");
        Port_TextPatch(gCharSel->formText, 221, "2.000B");
        Port_TextPatch(gCharSel->formText, 222, "8.000B");
        Port_TextPatch(gCharSel->formText, 223, "80.000B");
        Port_TextPatch(gCharSel->nameText, 224, "Gogetto");
        Port_TextPatch(gCharSel->nameText, 225, "Gogetto SSJ");
        Port_TextPatch(gCharSel->nameText, 226, "Gogetto SSJ2");
        Port_TextPatch(gCharSel->nameText, 229, "Gogetto SSJ3");
        Port_TextPatch(gCharSel->nameText, 230, "Gogetto SSJ4");
        Port_TextPatch(gCharSel->nameText, 234, "Gogetto Potara");
        Port_TextPatch(gCharSel->nameText, 235, "Gogetto Potara SSJ");
        Port_TextPatch(gCharSel->nameText, 238, "Gogetto Potara SSJ2");
        Port_TextPatch(gCharSel->nameText, 239, "Gogetto Potara SSJ3");
        Port_TextPatch(gCharSel->nameText, 241, "Gogetto Potara SSJ4");
        Port_TextPatch(gCharSel->nameText, 244, "Vegeta Explorador SSJ4");
        Port_TextPatch(gCharSel->formText, 224, "58B");
        Port_TextPatch(gCharSel->formText, 225, "2.900B");
        Port_TextPatch(gCharSel->formText, 226, "5.800B");
        Port_TextPatch(gCharSel->formText, 229, "23.200B");
        Port_TextPatch(gCharSel->formText, 230, "232.000B");
        Port_TextPatch(gCharSel->formText, 234, "116B");
        Port_TextPatch(gCharSel->formText, 235, "5.800B");
        Port_TextPatch(gCharSel->formText, 238, "11.600B");
        Port_TextPatch(gCharSel->formText, 239, "46.400B");
        Port_TextPatch(gCharSel->formText, 241, "464.000B");
        Port_TextPatch(gCharSel->formText, 244, "320M");
    }

    gCharSel->chipPack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[45] >> 2) << 2));
    {


        s32 n = (s32)gCharSel->chipPack[0];
        if (n < 0 || n > 1024) {
            n = 165;
        }
        for (i = 0; i < n; i++) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->chipPack) + ((((u32 * __ptr32 __uptr )(gCharSel->chipPack))[i + 1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        }
    }
    gCharSel->stagePack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[46] >> 2) << 2));
    {
        s32 n = (s32)gCharSel->stagePack[0];
        if (n < 0 || n > 1024) {
            n = 38;
        }
        for (i = 0; i < n; i++) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gCharSel->stagePack) + ((((u32 * __ptr32 __uptr )(gCharSel->stagePack))[i + 1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        }
    }

    gCharSel->stageIds = (s32 * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[39] >> 2) << 2)) + 0x10);
    gCharSel->stageCount = (((s32 * __ptr32 __uptr )(gCharSel->res))[((u32 * __ptr32 __uptr )(gCharSel->res))[39] >> 2]);
    StgGrid_ApplyUnlocks(&gCharSel->stageCount, gCharSel->stageIds);

    {
# 679 "/src/src/menu/menu_c_e.c"
        extern int gPortStageReplaceCount, gPortReplaceOld[16], gPortReplaceNew[16];



        static s32 sAllIds[192];
        extern int Port_NetSession(void);
        s32 extra = Port_NetSession() ? 0 : gPortExtraStageCount;
        s32 swaps = Port_NetSession() ? 0 : gPortStageReplaceCount;
        s32 n = gCharSel->stageCount, i, rows, r;
        if (n > 128) {
            n = 128;
        }
        for (i = 0; i < n; i++) {
            sAllIds[i] = gCharSel->stageIds[i];
        }
        for (i = 0; i < extra && n < 192; i++) {
            sAllIds[n++] = (s32)gPortExtraStages[i];
        }
        for (r = 0; r < swaps; r++) {
            int k;
            for (k = 0; k < n; k++) {
                if (sAllIds[k] == gPortReplaceOld[r]) {
                    sAllIds[k] = (s32)gPortReplaceNew[r];
                    break;
                }
            }
        }
        sPortStagesAdded = extra > 0 || swaps > 0;
        if (sPortStagesAdded) {
            rows = (n + 6 - 1) / 6;
            for (i = n; i < rows * 6 && i < 192; i++) {
                sAllIds[i] = 0x3F;
            }
            gCharSel->stageIds = sAllIds;
            gCharSel->stageCount = n;
        }
    }


    if (getenv("BT3_STAGES_DEBUG") != 0) {
        s32 dbg;
        ({ __auto_type __r2l5 = ((int)gCharSel->stageCount); __auto_type __r2l6 = ("stages: count %d, ids:"); __auto_type __r2l7 = ((__acrt_iob_func(2))); fprintf(__r2l7, __r2l6, __r2l5); });
        for (dbg = 0; dbg < gCharSel->stageCount; dbg++) {
            ({ __auto_type __r2l8 = ((int)(u32)gCharSel->stageIds[dbg]); __auto_type __r2l9 = (" %02x"); __auto_type __r2l10 = ((__acrt_iob_func(2))); fprintf(__r2l10, __r2l9, __r2l8); });
        }
        ({ __auto_type __r2l11 = ("\n"); __auto_type __r2l12 = ((__acrt_iob_func(2))); fprintf(__r2l12, __r2l11); });
    }

    gCharSel->stageRows = 6;

    if (sPortStagesAdded) {
        gCharSel->stageRows = (gCharSel->stageCount + 6 - 1) / 6;
    }

    gCharSel->bgmIds = (s32 * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[56] >> 2) << 2)) + 0x10);
    gCharSel->bgmCount = (((s32 * __ptr32 __uptr )(gCharSel->res))[((u32 * __ptr32 __uptr )(gCharSel->res))[56] >> 2]);
    BgmList_ApplyUnlocks(&gCharSel->bgmCount, gCharSel->bgmIds);

    if (getenv("BT3_BGM_DEBUG") != 0) {
        s32 dbg;
        ({ __auto_type __r2l13 = ((int)gCharSel->bgmCount); __auto_type __r2l14 = ("bgm raw: count %d, ids:"); __auto_type __r2l15 = ((__acrt_iob_func(2))); fprintf(__r2l15, __r2l14, __r2l13); });
        for (dbg = 0; dbg < gCharSel->bgmCount; dbg++) {
            ({ __auto_type __r2l16 = ((int)(u32)gCharSel->bgmIds[dbg]); __auto_type __r2l17 = (" %02x"); __auto_type __r2l18 = ((__acrt_iob_func(2))); fprintf(__r2l18, __r2l17, __r2l16); });
        }
        ({ __auto_type __r2l19 = ("\n"); __auto_type __r2l20 = ((__acrt_iob_func(2))); fprintf(__r2l20, __r2l19); });
    }

    gCharSel->bgmCount -= 4;
    gCharSel->bgmIds[gCharSel->bgmCount - 1] = 0x18;

    {





        extern int Port_NetSession(void);
        s32 added;
        PortSongs_Refresh();
        added = Port_NetSession() ? 0 : gPortSongCount;
        sPortSongsAdded = 0;
        if (added > 0) {
            static s32 sBgmIds[160];
            s32 n = gCharSel->bgmCount, k, last = gCharSel->bgmIds[n - 1];
            if (n > 128) {
                n = 128;
            }
            if (added > 256) {
                added = 256;
            }
            for (k = 0; k < n - 1; k++) {
                sBgmIds[k] = gCharSel->bgmIds[k];
            }
            for (k = 0; k < added; k++) {
                sBgmIds[n - 1 + k] = gPortSongOffsets[k];
            }
            n = n - 1 + added + 1;
            sBgmIds[n - 1] = last;
            gCharSel->bgmIds = sBgmIds;
            gCharSel->bgmCount = n;
            sPortSongsAdded = 1;
        }
    }


    if (getenv("BT3_BGM_DEBUG") != 0) {
        s32 dbg;
        ({ __auto_type __r2l21 = ((int)gCharSel->bgmCount); __auto_type __r2l22 = ("bgm final(+added): count %d, ids:"); __auto_type __r2l23 = ((__acrt_iob_func(2))); fprintf(__r2l23, __r2l22, __r2l21); });
        for (dbg = 0; dbg < gCharSel->bgmCount; dbg++) {
            ({ __auto_type __r2l24 = ((int)(u32)gCharSel->bgmIds[dbg]); __auto_type __r2l25 = (" %02x"); __auto_type __r2l26 = ((__acrt_iob_func(2))); fprintf(__r2l26, __r2l25, __r2l24); });
        }
        ({ __auto_type __r2l27 = ("\n"); __auto_type __r2l28 = ((__acrt_iob_func(2))); fprintf(__r2l28, __r2l27); });
    }


    gCharSel->cells[0] = (MChrCell * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gCharSel->res) + ((((u32 * __ptr32 __uptr )(gCharSel->res))[42] >> 2) << 2)) + 0x10);
    gCharSel->masterCount[0] = (((s32 * __ptr32 __uptr )(gCharSel->res))[((u32 * __ptr32 __uptr )(gCharSel->res))[42] >> 2]);
    gCharSel->cells[1] = gCharSel->cells[0];
    gCharSel->masterCount[1] = gCharSel->masterCount[0];
    for (i = 0, cols = 7; i < 2; i++) {
        ChrGrid_Build(&gCharSel->cellCount[i], gCharSel->grid[i], &gCharSel->masterCount[i], gCharSel->cells[i],
                      &gCharSel->customCount[i], gCharSel->custom[i]);
        gCharSel->masterCount[i] = gCharSel->cellCount[i];
        gCharSel->cells[i] = gCharSel->grid[i];
        gCharSel->rows[i] = gCharSel->masterCount[i] / cols;
        if (gCharSel->masterCount[i] % cols != 0) {
            gCharSel->rows[i]++;
        }
    }

    gCharSel->faceFile[0] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gCharSel->faceFile[1] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gCharSel->faceRes[0] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gCharSel->faceRes[1] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gCharSel->stageFile = Heap_Alloc(0x3B800, 0x40, 0, 2);
    gCharSel->stageRes[0] = Heap_Alloc(0x43000, 0x20, 0, 2);
    gCharSel->stageRes[1] = Heap_Alloc(0x43000, 0x20, 0, 2);

    gCharSel->side[0] = &gCharSel->sideData[0];
    gCharSel->side[1] = &gCharSel->sideData[1];
    gCharSel->stage = &gCharSel->stageData;
    *(CharSelPick * __ptr32 __uptr )gCharSel->side[0] = ((CharSelProgress * __ptr32 __uptr )gProgress)->side[0].pick;
    *(CharSelPick * __ptr32 __uptr )gCharSel->side[1] = ((CharSelProgress * __ptr32 __uptr )gProgress)->side[1].pick;
    gCharSel->players = ((CharSelProgress * __ptr32 __uptr )gProgress)->players;
    stageCols = 6;
    stageRows = 6;
    gCharSel->stage->col = ((CharSelProgress * __ptr32 __uptr )gProgress)->stage % stageCols;
    gCharSel->stage->row = ((CharSelProgress * __ptr32 __uptr )gProgress)->stage / stageRows;
    for (i = 0; i < gCharSel->bgmCount; i++) {
        if (gCharSel->bgmIds[i] == ((CharSelProgress * __ptr32 __uptr )gProgress)->bgm) {
            gCharSel->stage->bgm = i;
        }
    }
    gCharSel->faceState = 4;
    for (i = 0; i < 2; i++) {
        if (!ChrGrid_IsSelectable(gCharSel->cells[i], gCharSel->side[i]->col + gCharSel->side[i]->row * 7)) {
            memset(gCharSel->side[i], 0, 0x30);
            gCharSel->side[i]->col = i;
            ((CharSelProgress * __ptr32 __uptr )gProgress)->side[i].pick = *(CharSelPick * __ptr32 __uptr )gCharSel->side[i];
        }
    }
    if (!StgGrid_IsSelectable(gCharSel->stageIds, ((CharSelProgress * __ptr32 __uptr )gProgress)->stage)) {
        ((CharSelProgress * __ptr32 __uptr )gProgress)->stage = 0;
        gCharSel->stage->col = 0;
        gCharSel->stage->row = 0;
    }
    CharSel_SetRowChips(0);
    CharSel_SetRowChips(1);
    CharSel_SetStageChips();
    gCharSel->side[0]->chara = gCharSel->side[0]->chip[gCharSel->side[0]->col];
    gCharSel->side[1]->chara = gCharSel->side[1]->chip[gCharSel->side[1]->col];
    gCharSel->stage->stage = gCharSel->stageIds[gCharSel->stage->col + gCharSel->stage->row * 6];
    gCharSel->stage->bgmPlaying = gCharSel->stage->bgm;

    for (i = 0; i < 2; i++) {
        ({ __auto_type __r2l29 = (gCharSel->faceFile[i]); __auto_type __r2l30 = (Port_CharSelFaceFile(i)); File_LoadSync(__r2l30, __r2l29, 0x20800); });
        Sprite_Unpack(gCharSel->faceFile[i], gCharSel->faceRes[i], 0);
        res = gCharSel->faceRes[i];
        Res_RelocateOffsets(&res, res, res);
        gCharSel->tex[i != 0 ? 22 : 23] = ((res)->tex + (0) * 0x40);
        gCharSel->side[i]->flags |= 2;
    }
    ({ __auto_type __r2l31 = (gCharSel->stageFile); __auto_type __r2l32 = ((Port_IsAddedStage(gCharSel->stage->stage) ? 0x39D + ((gCharSel->stage->stage) - 0x2A) : 0x39D + (gCharSel->stage->stage))); File_LoadSync(__r2l32, __r2l31, 0x3B800); });
    Sprite_Unpack(gCharSel->stageFile, gCharSel->stageRes[gCharSel->stageBuf], 0);
    res = gCharSel->stageRes[gCharSel->stageBuf];
    Res_RelocateOffsets(&res, res, res);
    gCharSel->bg[0] = res;
    gCharSel->bg[1] = res;
    gCharSel->stageState = 4;
    gCharSel->flags |= 0x40;
    gCharSel->bgAlpha[0] = 0x80;
    gCharSel->bgAlpha[1] = 0;
    gCharSel->stageBuf = 1;

    if (gCharSel->bgmIds[gCharSel->stage->bgmPlaying] == 0x18) {
        Bgm_Play(0x10B1E + Rand_Range(9));
    } else {
        Bgm_Play(((gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) >= 0x1A && (gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) < 0x1A + 256 ? 0xD48 + 73000 + ((gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) - 0x1A) : 0x10B16 + (gCharSel->bgmIds[gCharSel->stage->bgmPlaying])));
    }
    for (i = 0; i < 2; i++) {
        TextBox_Init(&gCharSel->nameBox[i], gCharSel->nameText, i + 1);
        TextBox_SetUnk80(&gCharSel->nameBox[i], 1);
        TextBox_Init(&gCharSel->formBox[i], gCharSel->formText, i + 3);
        TextBox_SetUnk80(&gCharSel->formBox[i], 1);
    }
}


void CharSel_Term(void) {
    s32 i;


    gUiNameIdx = -1;
    gUiSongIdx = -1;

    IconWin_Term();
    ItemHelp_Term();
    ItemPanel_Term(1);
    ItemPanel_Term(0);
    for (i = 0; i < 5; i++) {
        Flash_Destroy(&gCharSel->flash[i]);
    }
    if (gCharSel->stageRes[1] != 0) {
        Heap_Free(gCharSel->stageRes[1]);
        gCharSel->stageRes[1] = 0;
    }
    if (gCharSel->stageRes[0] != 0) {
        Heap_Free(gCharSel->stageRes[0]);
        gCharSel->stageRes[0] = 0;
    }
    if (gCharSel->stageFile != 0) {
        Heap_Free(gCharSel->stageFile);
        gCharSel->stageFile = 0;
    }
    if (gCharSel->faceRes[1] != 0) {
        Heap_Free(gCharSel->faceRes[1]);
        gCharSel->faceRes[1] = 0;
    }
    if (gCharSel->faceRes[0] != 0) {
        Heap_Free(gCharSel->faceRes[0]);
        gCharSel->faceRes[0] = 0;
    }
    if (gCharSel->faceFile[1] != 0) {
        Heap_Free(gCharSel->faceFile[1]);
        gCharSel->faceFile[1] = 0;
    }
    if (gCharSel->faceFile[0] != 0) {
        Heap_Free(gCharSel->faceFile[0]);
        gCharSel->faceFile[0] = 0;
    }
    if (gCharSel->res != 0) {
        Heap_Free(gCharSel->res);
        gCharSel->res = 0;
    }
    if (gCharSel != 0) {
        Heap_Free(gCharSel);
        gCharSel = 0;
    }
}



void CharSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    s32 i;
    s32 j;
    MFlash * __ptr32 __uptr f;


    gUiNameIdx = -1;
    gUiSongIdx = -1;

    for (i = 0; i < 2; i++) {
        if (gCharSel->flags & 0x40) {
            switch (i) {
            case 0:
                gCharSel->bgAlpha[i] += 5;
                if (gCharSel->bgAlpha[i] >= 0x80) {
                    gCharSel->bgAlpha[i] = 0x80;
                }
                break;
            case 1:
                gCharSel->bgAlpha[i] -= 5;
                if (gCharSel->bgAlpha[i] < 0) {
                    gCharSel->bgAlpha[i] = 0;
                }
                break;
            }
        } else {
            if (i == 0) {
                gCharSel->bgAlpha[0] = 0;
                continue;
            } else if (i == 1) {
                gCharSel->bgAlpha[1] = 0x80;
            }
        }
        Sprite_DrawPicture(gCharSel->bg[i], 0, 0, gCharSel->bgAlpha[i]);
    }

    f = &gCharSel->flash[0];
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(f, 0, i ? "mc_face_mask_r" : "mc_face_mask_l", &ref);
        if (gCharSel->faceMask != 0) {
            Flash_ClipSetFlags(f, &ref, 0x102, 1);
        } else {
            Flash_ClipSetFlags(f, &ref, 0x102, 0);
        }
        if (gCharSel->side[i]->flags & 2) {
            gCharSel->faceAlpha[i] += 0x999999p-27f;
            if (gCharSel->faceAlpha[i] >= 0x800000p-23f) {
                gCharSel->faceAlpha[i] = 0x800000p-23f;
            }
        } else {
            gCharSel->faceAlpha[i] = 0x0p0f;
        }
        Flash_FindLabel(f, 0, i ? "mc_single_chara_r" : "mc_single_chara_l", &ref);
        Flash_ClipSetAlpha(f, &ref, gCharSel->faceAlpha[i]);
        Flash_ClipSetFlags(f, &ref, 0x80, (u8)gCharSel->faceMask);
        Flash_FindLabel(f, 0, i ? "mc_name_text_r" : "mc_name_text_l", &ref);
        TextBox_AttachLine(f, &ref, 0, 0, gCharSel->side[i]->chara, &gCharSel->nameBox[i]);
        Flash_FindLabel(f, 0, i ? "mc_form_text_r" : "mc_form_text_l", &ref);
        TextBox_AttachLine(f, &ref, 0, 0, gCharSel->side[i]->chara, &gCharSel->formBox[i]);
    }

    uv.x0 = 0;
    uv.x1 = 0x200;





    Flash_FindLabel(f, 0, "mc_map_name", &ref);

    {



        extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
        extern void Font_PrintAsciiAt(s32 x, s32 y, char *str);
        extern s32 Font_GetGlyphHeight(void);
        extern FontStyle gFontStyle;
        s32 nameId = gCharSel->stage->stage;

        if (nameId >= 0x24) {
            s32 nx = 0, ny = 0;
            s32 idx = nameId - 0x24;
            Flash_ClipSetFlags(f, &ref, 2, 0);
            sPortStageNameHidden = 1;
            Flash_ClipGetPos(f, &ref, &nx, &ny);



            if (ref.id >= 0 && idx >= 0 && idx < gPortExtraStageCount) {
                if (gUiNameReady) {


                    gUiNameX = nx + 64;
                    gUiNameY = ny + 14;
                    gUiNameW = 0x180;
                    gUiNameH = 0x30;
                    gUiNameIdx = idx;
                } else {


                    FontStyle saved = gFontStyle;
                    gFontStyle.align = 1;
                    gFontStyle.color = 0xFFFFFFFF;
                    gFontStyle.shadowMode = 1;
                    gFontStyle.shadowColor = 0xC0000000;
                    gFontStyle.shadowDx = 1;
                    gFontStyle.shadowDy = 1;
                    ({ __auto_type __r2l33 = (gPortStageNames[idx]); __auto_type __r2l34 = (ny + (0x40 - Font_GetGlyphHeight()) / 2); __auto_type __r2l35 = (nx + 0x100); Font_PrintAsciiAt(__r2l35, __r2l34, __r2l33); });
                    gFontStyle = saved;
                }
            }
        } else {
            uv.y0 = (nameId % 4) * 0x40;
            uv.y1 = uv.y0 + 0x40;
            uv.unk10 = nameId / 4;
            Flash_ClipSetUv(f, &ref, &uv);
            Flash_ClipSetTex(f, &ref, uv.unk10);
            if (sPortStageNameHidden) {
                Flash_ClipSetFlags(f, &ref, 2, 1);
                sPortStageNameHidden = 0;
            }
        }
    }




    Flash_FindLabel(f, 0, "mc_map_mask", &ref);
    if (gCharSel->stage->mask != 0) {
        Flash_ClipSetFlags(f, &ref, 0x102, 1);
    } else {
        Flash_ClipSetFlags(f, &ref, 0x102, 0);
    }
    for (i = 0; i < 12; i++) {
        sprintf(name, "mc_map_chip_%02d", i);
        Flash_FindLabel(f, 0, name, &ref);
        Flash_ClipSetFlags(f, &ref, 0x80, (u8)gCharSel->stage->mask);
    }
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(f, i ? "mc_yajirusi_down" : "mc_yajirusi_up",
                        i ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
        if (gCharSel->stageRows >= 2 || gCharSel->stage->state == 9) {
            uv.x0 = i * 0x20;
            uv.x1 = i * 0x20 + 0x20;
            uv.y0 = 0x20;
            uv.y1 = 0x40;
            Flash_ClipSetUv(f, &ref, &uv);
            Flash_ClipSetFlags(f, &ref, 2, 1);
        } else {
            Flash_ClipSetFlags(f, &ref, 2, 0);
        }
    }

    uv.x0 = 0;
    uv.x1 = 0x200;

    {
        extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
        s32 bgm = gCharSel->bgmIds[gCharSel->stage->bgm];

        if (bgm >= 0x1A) {
            s32 idx = bgm - 0x1A;
            s32 cx, cy, px, py;






            s32 have = 0;
            s32 shown = 0;
            cx = 0;
            cy = 0;
            Flash_FindLabel(f, "mc_bgm_now", "mc_bgm_now_text_off", &ref);
            if (ref.id >= 0) {
                Flash_ClipGetPos(f, &ref, &cx, &cy);
                have = 1;
            }
            Flash_ClipSetFlags(f, &ref, 2, 0);
            Flash_FindLabel(f, "mc_bgm_now", "mc_bgm_now_text_on", &ref);
            if (!have && ref.id >= 0) {
                Flash_ClipGetPos(f, &ref, &cx, &cy);
                shown = 1;
            }
            shown |= have;
            Flash_ClipSetFlags(f, &ref, 2, 0);
            sPortSongNameHidden = 1;
            Flash_FindLabel(f, 0, "mc_bgm_now", &ref);
            Flash_ClipGetPos(f, &ref, &px, &py);
            if (!shown) {

            } else if (gUiSongReady) {

                gUiSongX = px + cx;
                gUiSongY = py + cy;
                gUiSongW = 0x200;
                gUiSongH = 0x20;
                gUiSongLit = !have;
                gUiSongIdx = idx;
                {
                    extern void Port_SongDebug(int state, int idx, int px, int py, int cx, int cy);
                    Port_SongDebug((int)gCharSel->stage->state, (int)idx, (int)px, (int)py, (int)cx, (int)cy);
                }
            } else if (idx >= 0 && idx < gPortSongCount) {

                extern void Font_PrintAsciiAt(s32 x, s32 y, char *str);
                extern s32 Font_GetGlyphHeight(void);
                extern FontStyle gFontStyle;
                FontStyle saved = gFontStyle;
                gFontStyle.align = 0;
                gFontStyle.color = 0xFFFFFFFF;
                gFontStyle.shadowMode = 1;
                gFontStyle.shadowColor = 0xC0000000;
                ({ __auto_type __r2l36 = (gPortSongNames[idx]); __auto_type __r2l37 = (py + cy + (0x20 - Font_GetGlyphHeight()) / 2); __auto_type __r2l38 = (px + cx); Font_PrintAsciiAt(__r2l38, __r2l37, __r2l36); });
                gFontStyle = saved;
            }
        } else {
            uv.y0 = (bgm % 8) * 0x20;
            uv.y1 = uv.y0 + 0x20;
            uv.unk10 = bgm / 8;
            Flash_FindLabel(f, "mc_bgm_now", "mc_bgm_now_text_off", &ref);
            Flash_ClipSetUv(f, &ref, &uv);
            Flash_ClipSetTex(f, &ref, uv.unk10);
            if (sPortSongNameHidden) {



                Flash_ClipSetFlags(f, &ref, 2, 1);
            }
            Flash_FindLabel(f, "mc_bgm_now", "mc_bgm_now_text_on", &ref);
            Flash_ClipSetUv(f, &ref, &uv);
            Flash_ClipSetTex(f, &ref, uv.unk10);
            if (sPortSongNameHidden) {
                Flash_ClipSetFlags(f, &ref, 2, 1);
                sPortSongNameHidden = 0;
            }
        }
    }
# 1195 "/src/src/menu/menu_c_e.c"
    for (i = 0; i < 2; i++) {
        f = &gCharSel->flash[3 + i];
        uv.x0 = (i ^ 1) * 0x20;
        uv.x1 = uv.x0 + 0x20;
        uv.y0 = 0;
        uv.y1 = 0x20;
        Flash_FindLabel(f, 0, "mc_yajirusi", &ref);
        Flash_ClipSetUv(f, &ref, &uv);
        for (j = 0; j < 4; j++) {
            uv.x0 = 0;
            uv.y0 = j * 0x20;
            uv.x1 = 0x100;
            uv.y1 = j * 0x20 + 0x20;
            sprintf(name, "mc_custom_plate_%d", j + 1);
            Flash_FindLabel(f, 0, name, &ref);
            Flash_ClipSetColor(f, &ref, j < gCharSel->customRows[i] ? 0x800000p-23f : 0x999999p-25f);
            Flash_FindLabel(f, name, "mc_custom_text_off", &ref);
            Flash_ClipSetUv(f, &ref, &uv);
            Flash_FindLabel(f, name, "mc_custom_text_on", &ref);
            Flash_ClipSetUv(f, &ref, &uv);
            if (j == 0) {
                Flash_FindLabel(f, name, "mc_yajirusi", &ref);
                Flash_ClipSetFlags(f, &ref, 2, 0);
            } else {
                Flash_FindLabel(f, name, "mc_yajirusi", &ref);
                Flash_ClipSetFlags(f, &ref, 2,
                                   gCharSel->cells[i][gCharSel->side[i]->col + gCharSel->side[i]->row * 7].id != 0xA1);
            }
        }



        MFlashRef layoutRef;
        s32 authoredCarousel;
        s32 plateCount = 4;
        Flash_FindLabel(f, 0, "mc_color_plate_5", &layoutRef);
        authoredCarousel = layoutRef.id >= 0;
        if (authoredCarousel) {
            plateCount = 8;
        }



        for (j = 0; j < plateCount; j++) {
            uv.x0 = (j % 2) * 0x40;
            uv.y0 = (j / 2) * 0x20;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x20;
            sprintf(name, "mc_color_plate_%d", j + 1);
            Flash_FindLabel(f, 0, name, &ref);
            if (j < gCharSel->colorCount[i]) {
                Flash_ClipSetFlags(f, &ref, 2, 1);

                Flash_ClipSetOffset(f, &ref, 0, 0);
                if (!authoredCarousel)

                switch (gCharSel->colorCount[i]) {
                case 2:
                    Flash_ClipSetOffset(f, &ref, 0x2D, 0);
                    break;
                case 3:
                    Flash_ClipSetOffset(f, &ref, 0x16, 0);
                    break;
                }
                Flash_FindLabel(f, name, "mc_color_text_off", &ref);
                Flash_ClipSetUv(f, &ref, &uv);
                Flash_FindLabel(f, name, "mc_color_text_on", &ref);
                Flash_ClipSetUv(f, &ref, &uv);
            } else {
                Flash_ClipSetFlags(f, &ref, 2, 0);
            }
        }
    }

    for (i = 0; i < 2; i++) {
        u32 plate = 0;

        f = &gCharSel->flash[1 + i];
        switch (gCharSel->players) {
        case 0:
            plate = i == 0 ? 0 : 2;
            break;
        case 1:
            plate = i != 0;
            break;
        case 2:
            plate = 2;
            break;
        }
        uv.x0 = (plate - (plate / 2) * 2) * 0x40;
        uv.y1 = (plate / 2) * 0x20 + 0x20;
        uv.x1 = (plate - (plate / 2) * 2) * 0x40 + 0x40;
        uv.y0 = (plate / 2) * 0x20;
        Flash_FindLabel(f, 0, "mc_plate_text", &ref);
        Flash_ClipSetUv(f, &ref, &uv);
        if (gCharSel->rows[i] >= 2) {
            for (j = 0; j < 2; j++) {
                uv.y0 = 0x20;
                uv.x1 = j * 0x20 + 0x20;
                uv.y1 = 0x40;
                uv.x0 = j * 0x20;
                Flash_FindLabel(f, j ? "mc_yajirusi_down" : "mc_yajirusi_up",
                                j ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
                Flash_ClipSetUv(f, &ref, &uv);
                Flash_FindLabel(f, 0, j ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
                if (gCharSel->side[i]->flags & 0x40) {
                    Flash_ClipSetFlags(f, &ref, 2, 0);
                } else if (i == 1 && gCharSel->players != i) {
                    if (gCharSel->side[0]->state != 7) {
                        Flash_ClipSetFlags(f, &ref, 2, 0);
                    } else {
                        Flash_ClipSetFlags(f, &ref, 2, 1);
                    }
                } else {
                    Flash_ClipSetFlags(f, &ref, 2, 1);
                }
            }
        } else {
            for (j = 0; j < 2; j++) {
                Flash_FindLabel(f, 0, j ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
                Flash_ClipSetFlags(f, &ref, 2, 0);
            }
        }
        Flash_FindLabel(f, 0, "mc_chara_mask", &ref);
        if (gCharSel->side[i]->mask != 0) {
            Flash_ClipSetFlags(f, &ref, 0x102, 1);
        } else {
            Flash_ClipSetFlags(f, &ref, 0x102, 0);
        }
        for (j = 0; j < 14; j++) {
            sprintf(name, "mc_chara_chip_%03d", j);
            Flash_FindLabel(f, 0, name, &ref);
            Flash_ClipSetFlags(f, &ref, 0x80, (u8)gCharSel->side[i]->mask);
        }
    }





    for (i = 0; i < 2; i++) {
        MFlash * __ptr32 __uptr costume = &gCharSel->flash[3 + i];
        Flash_FindLabel(costume, "mc_yajirusi_right", "mc_yajirusi_icon_right", &ref);
        Flash_ClipSetFlags(costume, &ref, 4, 1);
        Port_CostumeNumberUvs(costume);
    }

    for (i = 0; i < 5; i++) {
        Flash_Draw(&gCharSel->flash[i]);
    }
    Font_FlushAll();
    IconWin_Draw();
    ItemPanel_Draw(0);
    ItemPanel_Draw(1);
    ItemHelp_Draw(gCharSel->itemInfo);
}


void CharSel_Update(void) {
    s32 i;

    for (i = 0; i < 5; i++) {
        Flash_Advance(&gCharSel->flash[i]);
    }
    ItemPanel_Update(0);
    ItemPanel_Update(1);
    for (i = 0; i < 2; i++) {
        if (gCharSel->side[i]->mask != 0) {
            if ((&gCharSel->flash[1])[i].trig & 1) {
                gCharSel->side[i]->mask = 0;
            }
        }
    }
    if (gCharSel->stage->mask != 0) {
        if (gCharSel->flash[0].trig & 1) {
            gCharSel->stage->mask = 0;
        }
    }
    if (gCharSel->faceMask != 0) {
        if ((s32)gCharSel->flash[0].trig < 0) {
            gCharSel->faceMask = 0;
        }
    }
}
# 1399 "/src/src/menu/menu_c_e.c"
extern int Port_Setting(const char *key, int def);
extern Pad *Port_Pad(s32 pad);


static Pad sCharSelMerged[2];
static Pad *CharSel_InputPad(s32 side) {
    if (Port_Setting("all_controllers_character_select", 0) && gCharSel->players == 1 && side == 0) {
        Pad * __ptr32 __uptr out = &sCharSelMerged[side];
        s32 p;

        *out = *Port_Pad(side);
        for (p = 1; p < 4; p++) {
            out->gameHeld |= Port_Pad(p)->gameHeld;
            out->gamePressed |= Port_Pad(p)->gamePressed;
            out->gameRepeat |= Port_Pad(p)->gameRepeat;
        }
        return out;
    }
    return Port_Pad(side);
}


void CharSel_Input(s32 *running) {
    s32 count = 0;
    s32 i;
    s32 j;
    s32 n;
    s32 id;
    s32 chara;
    s32 r;

    if (!(gCharSel->flash[0].flags & 2)) {
        return;
    }
    switch (gCharSel->players) {
    case 0:
    case 2:
        count = 1;
        break;
    case 1:
        count = 2;
        break;
    }
    if (!(gCharSel->flags & 2)) {
        for (i = 0; i < count; i++) {
            CharSel_ClipGoto(i + 1, i, 0, "fl_on_start");
        }
        gCharSel->flags |= 2;
    }

    if (gCharSel->flags & 4) {
        switch (gCharSel->stage->state) {
        case 8:
            if (gPad[0].gameRepeat & 1) {
                CharSel_ClipGoto(0, 0, 8, "fl_off_start");
                StgGrid_MoveLeft(gCharSel->stageIds, &gCharSel->stage->col, gCharSel->stage->row);
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                if (gCharSel->stage->col != 6) {
                    gCharSel->stage->stage = gCharSel->stageIds[gCharSel->stage->col + gCharSel->stage->row * 6];
                    CharSel_RequestStage();
                }
                Snd_PlaySe(2, 0);
            } else if (gPad[0].gameRepeat & 2) {
                CharSel_ClipGoto(0, 0, 8, "fl_off_start");
                StgGrid_MoveRight(gCharSel->stageIds, &gCharSel->stage->col, gCharSel->stage->row);
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                if (gCharSel->stage->col != 6) {
                    gCharSel->stage->stage = gCharSel->stageIds[gCharSel->stage->col + gCharSel->stage->row * 6];
                    CharSel_RequestStage();
                }
                Snd_PlaySe(2, 0);
            } else if ((gPad[0].gameRepeat & 8) && gCharSel->stage->col != 6) {
                if (gCharSel->stageRows < 2) {
                    return;
                }
                Flash_GotoLabel(&gCharSel->flash[0], "fl_reel_down", 1);
                gCharSel->stage->mask = 1;
                CharSel_ClipGoto(0, 0, 8, "fl_off_start");
                StgGrid_MoveUp(gCharSel->stageIds, &gCharSel->stage->col, &gCharSel->stage->row, gCharSel->stageRows);
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                CharSel_SetStageChips();
                gCharSel->stage->stage = gCharSel->stageIds[gCharSel->stage->col + gCharSel->stage->row * 6];
                CharSel_RequestStage();
                Snd_PlaySe(2, 2);
            } else if ((gPad[0].gameRepeat & 4) && gCharSel->stage->col != 6) {
                if (gCharSel->stageRows < 2) {
                    return;
                }
                Flash_GotoLabel(&gCharSel->flash[0], "fl_reel_up", 1);
                gCharSel->stage->mask = 1;
                CharSel_ClipGoto(0, 0, 8, "fl_off_start");
                StgGrid_MoveDown(gCharSel->stageIds, &gCharSel->stage->col, &gCharSel->stage->row, gCharSel->stageRows);
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                CharSel_SetStageChips();
                gCharSel->stage->stage = gCharSel->stageIds[gCharSel->stage->col + gCharSel->stage->row * 6];
                CharSel_RequestStage();
                Snd_PlaySe(2, 1);
            } else if (gPad[0].gamePressed & 0x200) {
                gCharSel->stage->mask = 0;
                CharSel_ClipGoto(0, 0, 8, "fl_ok");
                if (gCharSel->stage->col == 6) {
                    Flash_GotoLabel(&gCharSel->flash[0], "fl_bgm", 1);
                    IconWin_SetIcon(1);
                    CharSel_ClipGoto(0, 0, 9, "fl_on_start");
                    gCharSel->stage->bgm = gCharSel->stage->bgmPlaying;
                    gCharSel->stage->state = 9;
                } else {
                    Flash_GotoLabel(&gCharSel->flash[0], "fl_vs", 1);
                    IconWin_Close();
                    gCharSel->faceMask = 0;
                    gCharSel->flags |= 8;
                    gCharSel->flags |= 0x10;
                    gCharSel->timer = 60;
                }
                Snd_PlaySe(1, 1);
            } else if (gPad[0].gamePressed & 0x400) {
                gCharSel->stage->mask = 0;
                gCharSel->flags ^= 4;
                Flash_GotoLabel(&gCharSel->flash[0], "fl_map_cansel", 1);
                IconWin_Close();
                CharSel_ClipGoto(0, 0, 8, "fl_off_start");
                if (gCharSel->players != 1) {
                    Flash_GotoLabel(&gCharSel->flash[2], "fl_in", 1);
                    if (gCharSel->side[1]->flags & 0x40) {
                        CharSel_ClipGoto(2, 1, 1, "fl_on_start");
                        gCharSel->side[1]->state = 1;
                    } else if (gCharSel->side[1]->flags & 0x80) {
                        CharSel_ClipGoto(2, 1, 6, "fl_on_start");
                        gCharSel->side[1]->state = 1;
                    } else {
                        CharSel_ClipGoto(2, 1, 0, "fl_on_start");
                        gCharSel->side[1]->state = 0;
                    }
                } else {
                    for (j = 0; j < 2; j++) {
                        Flash_GotoLabel(&gCharSel->flash[1 + j], "fl_in", 1);
                        if (gCharSel->side[j]->flags & 0x40) {
                            CharSel_ClipGoto(j + 1, j, 1, "fl_on_start");
                            gCharSel->side[j]->state = 1;
                        } else if (gCharSel->side[j]->flags & 0x80) {

                            CharSel_ClipGoto(j + 1, j, 6, "fl_on_start");
                            gCharSel->side[j]->state = 1;
                        } else {
                            CharSel_ClipGoto(j + 1, j, 0, "fl_on_start");
                            gCharSel->side[j]->state = 0;
                        }
                    }
                }
                Snd_PlaySe(1, 2);
            }
            break;
        case 9:
            if (gPad[0].gameRepeat & 8) {
                gCharSel->stage->bgm--;
                if (gCharSel->stage->bgm < 0) {
                    gCharSel->stage->bgm = gCharSel->bgmCount - 1;
                }
                Snd_PlaySe(1, 0);
            } else if (gPad[0].gameRepeat & 4) {
                gCharSel->stage->bgm++;
                if (gCharSel->stage->bgm > gCharSel->bgmCount - 1) {
                    gCharSel->stage->bgm = 0;
                }
                Snd_PlaySe(1, 0);
            } else if (gPad[0].gamePressed & 0x200) {
                if (gCharSel->bgmIds[gCharSel->stage->bgm] != 0x19) {
                    Flash_GotoLabel(&gCharSel->flash[0], "fl_bgm_cansel", 1);
                    IconWin_SetIcon(0);
                    CharSel_ClipGoto(0, 0, 9, "fl_off_start");
                    CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                    gCharSel->stage->bgmPlaying = gCharSel->stage->bgm;
                    if (gCharSel->bgmIds[gCharSel->stage->bgmPlaying] != 0x18) {
                        Bgm_Play(((gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) >= 0x1A && (gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) < 0x1A + 256 ? 0xD48 + 73000 + ((gCharSel->bgmIds[gCharSel->stage->bgmPlaying]) - 0x1A) : 0x10B16 + (gCharSel->bgmIds[gCharSel->stage->bgmPlaying])));
                    }
                    gCharSel->stage->state = 8;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
            } else if (gPad[0].gamePressed & 0x400) {
                Flash_GotoLabel(&gCharSel->flash[0], "fl_bgm_cansel", 1);
                IconWin_SetIcon(0);
                CharSel_ClipGoto(0, 0, 9, "fl_off_start");
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                gCharSel->stage->bgm = gCharSel->stage->bgmPlaying;
                gCharSel->stage->state = 8;
                Snd_PlaySe(1, 2);
            }
            break;
        }
    } else {
    for (i = 0; i < count; i++) {
        if (gCharSel->side[(i + gCharSel->turn) ^ 1]->flags & 0x800) {
            continue;
        }
        switch ((gCharSel->side[(i + gCharSel->turn)])->state) {
        case 0:
            if ((*CharSel_InputPad(i)).gameRepeat & 1) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                ChrGrid_MoveLeft(gCharSel->cells[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->col, (gCharSel->side[(i + gCharSel->turn)])->row);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 2) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                ChrGrid_MoveRight(gCharSel->cells[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->col, (gCharSel->side[(i + gCharSel->turn)])->row);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 8) {
                if (gCharSel->rows[(i + gCharSel->turn)] < 2) {
                    continue;
                }
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_reel_down", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                ChrGrid_MoveUp(gCharSel->cells[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->col, &(gCharSel->side[(i + gCharSel->turn)])->row, gCharSel->rows[(i + gCharSel->turn)]);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                CharSel_SetRowChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 2);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 4) {
                if (gCharSel->rows[(i + gCharSel->turn)] < 2) {
                    continue;
                }
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_reel_up", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                ChrGrid_MoveDown(gCharSel->cells[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->col, &(gCharSel->side[(i + gCharSel->turn)])->row, gCharSel->rows[(i + gCharSel->turn)]);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                CharSel_SetRowChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 1);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x200) {
                if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA1) {
                    Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_custom_in", 1);
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_ok");
                    gCharSel->customRows[(i + gCharSel->turn)] = 4;
                    gCharSel->colorCount[(i + gCharSel->turn)] = 2;
                    if (!((gCharSel->side[(i + gCharSel->turn)])->colorPlate < gCharSel->colorCount[(i + gCharSel->turn)])) {
                        (gCharSel->side[(i + gCharSel->turn)])->colorPlate = 0;
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                    (gCharSel->side[(i + gCharSel->turn)])->state = 2;
                    Snd_PlaySe(1, 1);
                } else if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA3) {
                    if (gCharSel->customCount[(i + gCharSel->turn)] != 0) {
                        ChrGrid_FixCursor(gCharSel->custom[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->customCol, &(gCharSel->side[(i + gCharSel->turn)])->customRow, 2);
                        (gCharSel->side[(i + gCharSel->turn)])->flags |= 0x80;
                        Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_form", 1);
                        (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                        CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                        CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                        CharSel_SetCustomChips((i + gCharSel->turn));
                        (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                        CharSel_RequestFace((i + gCharSel->turn));
                        (gCharSel->side[(i + gCharSel->turn)])->state = 6;
                        Snd_PlaySe(2, 0x29);
                    } else {
                        Snd_PlaySe(1, 7);
                    }
                } else if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).formCount != 0) {
                    (gCharSel->side[(i + gCharSel->turn)])->flags |= 0x40;
                    if (!((gCharSel->side[(i + gCharSel->turn)])->form < (gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).formCount)) {
                        (gCharSel->side[(i + gCharSel->turn)])->form = 0;
                    }
                    Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_form", 1);
                    (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                    CharSel_SetCellFormChips((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->form];
                    CharSel_RequestFace((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->state = 1;
                    Snd_PlaySe(2, 0x29);
                } else {
                    Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_custom_in", 1);
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_ok");
                    gCharSel->customRows[(i + gCharSel->turn)] = 4;
                    gCharSel->colorCount[(i + gCharSel->turn)] = ChrTbl_WrapCostume((gCharSel->side[(i + gCharSel->turn)])->chara, &(gCharSel->side[(i + gCharSel->turn)])->colorPlate);
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                    (gCharSel->side[(i + gCharSel->turn)])->state = 2;
                    Snd_PlaySe(1, 1);
                }
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                s32 turn;

                if (gCharSel->players != 1 && (turn = gCharSel->turn) != 0) {
                    if (turn == 1) {
                        CharSel_ClipGoto(i + 2, i + turn, 0, "fl_off_start");
                        gCharSel->turn = 0;
                        Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_in", 1);
                        if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x40) {
                            CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                            (gCharSel->side[(i + gCharSel->turn)])->state = turn;
                        } else if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x80) {
                            CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                            (gCharSel->side[(i + gCharSel->turn)])->state = 6;
                        } else {
                            CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                            (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                        }
                    }
                } else {
                    ColorFade_StartOut(0, 0, 0, 20);
                    *running = 0;
                }
                Snd_PlaySe(1, 2);
            }
            break;

        case 1:
            if ((*CharSel_InputPad(i)).gameRepeat & 1) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_off_start");
                ChrGrid_PrevForm((gCharSel->side[(i + gCharSel->turn)])->chip, &(gCharSel->side[(i + gCharSel->turn)])->form);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->form];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 2) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_off_start");
                ChrGrid_NextForm((gCharSel->side[(i + gCharSel->turn)])->chip, &(gCharSel->side[(i + gCharSel->turn)])->form);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->form];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x200) {
                Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_custom_in", 1);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_ok");
                if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x80) {
                    gCharSel->customRows[(i + gCharSel->turn)] = 2;
                    if (!((gCharSel->side[(i + gCharSel->turn)])->customPlate < gCharSel->customRows[(i + gCharSel->turn)])) {
                        (gCharSel->side[(i + gCharSel->turn)])->customPlate = 0;
                    }
                } else {
                    gCharSel->customRows[(i + gCharSel->turn)] = 4;
                }
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                gCharSel->colorCount[(i + gCharSel->turn)] = ChrTbl_WrapCostume((gCharSel->side[(i + gCharSel->turn)])->chara, &(gCharSel->side[(i + gCharSel->turn)])->colorPlate);
                (gCharSel->side[(i + gCharSel->turn)])->state = 2;
                Snd_PlaySe(1, 1);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                (gCharSel->side[(i + gCharSel->turn)])->flags ^= 0x40;
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_form", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x80) {
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_off_start");
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                    CharSel_SetCustomChips((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                    CharSel_RequestFace((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->state = 6;
                } else {
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_off_start");
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                    CharSel_SetRowChips((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                    CharSel_RequestFace((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                }
                Snd_PlaySe(2, 0x29);
            }
            break;

        case 2:
            if ((*CharSel_InputPad(i)).gameRepeat & 8) {
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_off_start");
                (gCharSel->side[(i + gCharSel->turn)])->customPlate--;
                if ((gCharSel->side[(i + gCharSel->turn)])->customPlate < 0) {
                    (gCharSel->side[(i + gCharSel->turn)])->customPlate = gCharSel->customRows[(i + gCharSel->turn)] - 1;
                }
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 4) {
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_off_start");
                (gCharSel->side[(i + gCharSel->turn)])->customPlate++;
                if (!((gCharSel->side[(i + gCharSel->turn)])->customPlate < gCharSel->customRows[(i + gCharSel->turn)])) {
                    (gCharSel->side[(i + gCharSel->turn)])->customPlate = 0;
                }
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            } else {
                    u32 pressed = (*CharSel_InputPad(i)).gamePressed;

                    if ((i + gCharSel->turn) == 0 ? (pressed & 2) : (pressed & 1)) {

                    if ((gCharSel->side[(i + gCharSel->turn)])->customPlate <= 0) {
                        continue;
                    }
                    if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA1) {
                        continue;
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_ok");
                    if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA3) {
                        ItemPanel_SetChara((i + gCharSel->turn), (gCharSel->side[(i + gCharSel->turn)])->chara, (gCharSel->side[(i + gCharSel->turn)])->customCol + (gCharSel->side[(i + gCharSel->turn)])->customRow * 7, 0, 1);
                    } else {
                        ItemPanel_SetChara((i + gCharSel->turn), (gCharSel->side[(i + gCharSel->turn)])->chara, (gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7, (gCharSel->side[(i + gCharSel->turn)])->customPlate - 1, 0);
                    }
                    ItemPanel_Show((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->flags |= 0x800;
                    (gCharSel->side[(i + gCharSel->turn)])->state = 3;
                } else if ((*CharSel_InputPad(i)).gamePressed & 0x200) {
                    Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_color_in", 1);
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_ok");
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_on_start");
                    (gCharSel->side[(i + gCharSel->turn)])->state = 5;
                    Snd_PlaySe(1, 1);
                } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                    Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_custom_cansel", 1);
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_off_start");
                    if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x40) {
                        CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                        (gCharSel->side[(i + gCharSel->turn)])->state = 1;
                    } else if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x80) {
                        CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                        (gCharSel->side[(i + gCharSel->turn)])->state = 6;
                    } else {
                        CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                        (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                    }
                    Snd_PlaySe(1, 2);
                }
            }
            break;

        case 3:
            r = ItemPanel_Input((i + gCharSel->turn), i);
            if (r > 0) {
                ItemHelp_Open();
                gCharSel->itemInfo = r - 1;
                (gCharSel->side[(i + gCharSel->turn)])->state = 4;
            } else if (r < 0) {
                ItemPanel_Hide((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->flags &= ~0x800;
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->state = 2;
            }
            break;

        case 4:
            if ((*CharSel_InputPad(i)).gamePressed & 0x600) {
                ItemHelp_Close();
                (gCharSel->side[(i + gCharSel->turn)])->state = 3;
                Snd_PlaySe(1, 2);
            }
            break;

        case 5:
            if ((*CharSel_InputPad(i)).gameRepeat & 1) {
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_off_start");
                (gCharSel->side[(i + gCharSel->turn)])->colorPlate--;
                if ((gCharSel->side[(i + gCharSel->turn)])->colorPlate < 0) {
                    (gCharSel->side[(i + gCharSel->turn)])->colorPlate = gCharSel->colorCount[(i + gCharSel->turn)] - 1;
                }
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_on_start");
                Snd_PlaySe(1, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 2) {
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_off_start");
                (gCharSel->side[(i + gCharSel->turn)])->colorPlate++;
                if (!((gCharSel->side[(i + gCharSel->turn)])->colorPlate < gCharSel->colorCount[(i + gCharSel->turn)])) {
                    (gCharSel->side[(i + gCharSel->turn)])->colorPlate = 0;
                }
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_on_start");
                Snd_PlaySe(1, 0);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x200) {
                (gCharSel->side[(i + gCharSel->turn)])->mask = 0;
                Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_color_ok", 1);
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_out", 1);
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_ok");
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_off_start");
                if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x40) {
                    (gCharSel->side[(i + gCharSel->turn)])->picked = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->form];
                    if ((gCharSel->side[(i + gCharSel->turn)])->customPlate != 0) {
                        if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA3) {
                            (gCharSel->side[(i + gCharSel->turn)])->items = ((CharSelSave * __ptr32 __uptr )gSaveData)->rec[(gCharSel->side[(i + gCharSel->turn)])->customCol + (gCharSel->side[(i + gCharSel->turn)])->customRow * 7].items;
                        } else {
                            (gCharSel->side[(i + gCharSel->turn)])->items = ((CharSelSave * __ptr32 __uptr )gSaveData)->custom[(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7].set[(gCharSel->side[(i + gCharSel->turn)])->customPlate - 1];
                        }
                    } else {
                        memset(&(gCharSel->side[(i + gCharSel->turn)])->items, 0, 0x10);
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_off_start");
                } else if ((gCharSel->side[(i + gCharSel->turn)])->flags & 0x80) {
                    (gCharSel->side[(i + gCharSel->turn)])->picked = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                    if ((gCharSel->side[(i + gCharSel->turn)])->customPlate != 0) {
                        (gCharSel->side[(i + gCharSel->turn)])->items = ((CharSelSave * __ptr32 __uptr )gSaveData)->rec[(gCharSel->side[(i + gCharSel->turn)])->customCol + (gCharSel->side[(i + gCharSel->turn)])->customRow * 7].items;
                    } else {
                        memset(&(gCharSel->side[(i + gCharSel->turn)])->items, 0, 0x10);
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                } else {
                    if ((gCharSel->cells[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7]).id == 0xA1) {

                        for (;;) {
                            n = Rand_Range(gCharSel->masterCount[(i + gCharSel->turn)]);
                            id = gCharSel->cells[(i + gCharSel->turn)][n].id;
                            if (id < 0xA1) {
                                chara = id;
                                break;
                            }
                        }
                        if (gCharSel->cells[(i + gCharSel->turn)][n].formCount != 0) {
                            chara = gCharSel->cells[(i + gCharSel->turn)][n].form[Rand_Range(gCharSel->cells[(i + gCharSel->turn)][n].formCount)];
                        }
                        (gCharSel->side[(i + gCharSel->turn)])->picked = chara;
                    } else {
                        (gCharSel->side[(i + gCharSel->turn)])->picked = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                        n = (gCharSel->side[(i + gCharSel->turn)])->col + (gCharSel->side[(i + gCharSel->turn)])->row * 7;
                    }
                    if ((gCharSel->side[(i + gCharSel->turn)])->customPlate != 0) {
                        (gCharSel->side[(i + gCharSel->turn)])->items = ((CharSelSave * __ptr32 __uptr )gSaveData)->custom[n].set[(gCharSel->side[(i + gCharSel->turn)])->customPlate - 1];
                    } else {
                        memset(&(gCharSel->side[(i + gCharSel->turn)])->items, 0, 0x10);
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_off_start");
                }
                (gCharSel->side[(i + gCharSel->turn)])->state = 7;
                if (gCharSel->players != 1 && gCharSel->turn == 0) {

                    gCharSel->turn = 1;
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                    (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                }
                Snd_PlaySe(1, 1);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_color_cansel", 1);
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 5, "fl_off_start");
                CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->state = 2;
                Snd_PlaySe(1, 2);
            }
            break;

        case 6:
            if ((*CharSel_InputPad(i)).gameRepeat & 1) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                ChrGrid_MoveLeft(gCharSel->custom[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->customCol, (gCharSel->side[(i + gCharSel->turn)])->customRow);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 2) {
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                ChrGrid_MoveRight(gCharSel->custom[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->customCol, (gCharSel->side[(i + gCharSel->turn)])->customRow);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 0);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 8) {
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_reel_down", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                ChrGrid_MoveUp(gCharSel->custom[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->customCol, &(gCharSel->side[(i + gCharSel->turn)])->customRow, 2);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                CharSel_SetCustomChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 2);
            } else if ((*CharSel_InputPad(i)).gameRepeat & 4) {
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_reel_up", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                ChrGrid_MoveDown(gCharSel->custom[(i + gCharSel->turn)], &(gCharSel->side[(i + gCharSel->turn)])->customCol, &(gCharSel->side[(i + gCharSel->turn)])->customRow, 2);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_on_start");
                CharSel_SetCustomChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->customCol];
                CharSel_RequestFace((i + gCharSel->turn));
                Snd_PlaySe(2, 1);
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x200) {
                if ((gCharSel->custom[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->customCol + (gCharSel->side[(i + gCharSel->turn)])->customRow * 7]).formCount != 0) {
                    (gCharSel->side[(i + gCharSel->turn)])->flags |= 0x40;
                    if (!((gCharSel->side[(i + gCharSel->turn)])->form < (gCharSel->custom[(i + gCharSel->turn)][(gCharSel->side[(i + gCharSel->turn)])->customCol + (gCharSel->side[(i + gCharSel->turn)])->customRow * 7]).formCount)) {
                        (gCharSel->side[(i + gCharSel->turn)])->form = 0;
                    }
                    Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_form", 1);
                    (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 1, "fl_on_start");
                    CharSel_SetFormChips((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->form];
                    CharSel_RequestFace((i + gCharSel->turn));
                    (gCharSel->side[(i + gCharSel->turn)])->state = 1;
                    Snd_PlaySe(2, 0x29);
                } else {
                    Flash_GotoLabel((&gCharSel->flash[3 + (i + gCharSel->turn)]), "fl_custom_in", 1);
                    CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_ok");
                    gCharSel->customRows[(i + gCharSel->turn)] = 2;
                    if (!((gCharSel->side[(i + gCharSel->turn)])->customPlate < gCharSel->customRows[(i + gCharSel->turn)])) {
                        (gCharSel->side[(i + gCharSel->turn)])->customPlate = 0;
                    }
                    CharSel_ClipGoto((i + gCharSel->turn) + 3, (i + gCharSel->turn), 2, "fl_on_start");
                    gCharSel->colorCount[(i + gCharSel->turn)] = ChrTbl_WrapCostume((gCharSel->side[(i + gCharSel->turn)])->chara, &(gCharSel->side[(i + gCharSel->turn)])->colorPlate);
                    (gCharSel->side[(i + gCharSel->turn)])->state = 2;
                    Snd_PlaySe(1, 1);
                }
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                (gCharSel->side[(i + gCharSel->turn)])->flags ^= 0x80;
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_form", 1);
                (gCharSel->side[(i + gCharSel->turn)])->mask = 1;
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 6, "fl_off_start");
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                CharSel_SetRowChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                Snd_PlaySe(2, 0x29);
            }
            break;

        case 7:
            if (gCharSel->flags & 4) {
                continue;
            }
            if (gCharSel->side[(i + gCharSel->turn) ^ 1]->state == 7) {

                Flash_GotoLabel(&gCharSel->flash[0], "fl_map", 1);
                IconWin_Open();
                CharSel_ClipGoto(0, 0, 8, "fl_on_start");
                gCharSel->flags |= 4;
                gCharSel->stage->state = 8;
                gCharSel->faceMask = 1;
            } else if ((*CharSel_InputPad(i)).gamePressed & 0x400) {
                Flash_GotoLabel((&gCharSel->flash[1 + (i + gCharSel->turn)]), "fl_in", 1);
                CharSel_ClipGoto((i + gCharSel->turn) + 1, (i + gCharSel->turn), 0, "fl_on_start");
                CharSel_SetRowChips((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->chara = (gCharSel->side[(i + gCharSel->turn)])->chip[(gCharSel->side[(i + gCharSel->turn)])->col];
                CharSel_RequestFace((i + gCharSel->turn));
                (gCharSel->side[(i + gCharSel->turn)])->state = 0;
                Snd_PlaySe(1, 2);
            }
            break;
        }
    }
    }
}



extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *bits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  void *items);
extern void BattleSetup_Finish(void);
extern s32 CpuLevel_FromSetting(u32 setting);
# 2060 "/src/src/menu/menu_c_e.c"
s32 CharSel_Run(s32 section) {
    s32 result = 1;
    s32 screenMode;
    s32 bgm;
    s32 timeLimit;
    s32 announcer;
    s32 stage;
    s32 unk10;
    s32 cpuLevel;
    s32 i;

    CharSel_Init(section);
    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        CharSel_UpdateFaceLoad();
        CharSel_UpdateStageLoad();

        {extern void PortInput_KeyboardContext(u32);u32 mask=1;
         if(gCharSel->players==1 && !(gCharSel->flags&4)){
          mask=0;for(i=0;i<2;i++)if(gCharSel->side[i]->state!=7)mask|=1u<<i;
         }
         PortInput_KeyboardContext(mask?mask:1);}

        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            CharSel_Update();
        }
        CharSel_Draw();
        Font_FlushAll();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if (gCharSel->faceState == 4 || gCharSel->stageState == 4) {
                break;
            }
            continue;
        }
        if (gCharSel->flags & 0x10) {
            if (--gCharSel->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                ((CharSelProgress * __ptr32 __uptr )gProgress)->side[0].pick = *(CharSelPick * __ptr32 __uptr )gCharSel->side[0];
                ((CharSelProgress * __ptr32 __uptr )gProgress)->side[1].pick = *(CharSelPick * __ptr32 __uptr )gCharSel->side[1];
                ((CharSelProgress * __ptr32 __uptr )gProgress)->stage = gCharSel->stage->col + gCharSel->stage->row * 6;
                ((CharSelProgress * __ptr32 __uptr )gProgress)->bgm = gCharSel->bgmIds[gCharSel->stage->bgmPlaying];
            }
        } else {
            CharSel_Input(&result);
        }
    }
    if (result != 0) {
        s32 flag[2] = { 1, 1 };
        s32 mode;






        if (gCharSel->stage->stage == 0x23 && sPortStagesAdded) {
            do {
                gCharSel->stage->stage = gCharSel->stageIds[Rand_Range(gCharSel->stageCount)];
            } while (gCharSel->stage->stage == 0x23 || gCharSel->stage->stage >= 0x3E);
        }

        if (gCharSel->stage->stage == 0x23) {
            do {
                gCharSel->stage->stage = gCharSel->stageIds[Rand_Range(gCharSel->stageCount - 1)];
            } while (gCharSel->stage->stage >= 0x23);
        }
        if (gProgress->mode == 0x2D) {
            mode = 6;
            bgm = gCharSel->bgmIds[gCharSel->stage->bgmPlaying];
            screenMode = 0;
            if (bgm == 0x18) {
                bgm = (sPortSongsAdded ? gCharSel->bgmIds[Rand_Range(gCharSel->bgmCount - 1)] : Rand_Range(9) + 8);
            }
            announcer = 1;
            timeLimit = 0;
            unk10 = 0;
            stage = gCharSel->stage->stage;
            cpuLevel = -1;
            flag[0] = 1;
            flag[1] = 1;
        } else {
            mode = 0;
            bgm = gCharSel->bgmIds[gCharSel->stage->bgmPlaying];
            screenMode = gCharSel->players == 1;
            if (bgm == 0x18) {
                bgm = (sPortSongsAdded ? gCharSel->bgmIds[Rand_Range(gCharSel->bgmCount - 1)] : Rand_Range(9) + 8);
            }
            switch (gSaveData->rule[0]) {
            case 0:
                timeLimit = 1;
                break;
            case 1:
                timeLimit = 2;
                break;
            case 2:
                timeLimit = 3;
                break;
            case 3:
                timeLimit = 4;
                break;
            case 4:
                timeLimit = 0;
                break;
            default:
                timeLimit = 5;
                break;
            }
            stage = gCharSel->stage->stage;
            unk10 = gSaveData->rule[5] ^ 1;
            announcer = gSaveData->rule[2];
            cpuLevel = CpuLevel_FromSetting(gSaveData->rule[1]);
            flag[0] = gSaveData->rule[3] ^ 1;
            flag[1] = gSaveData->rule[4] ^ 1;
        }
        Battle_ClearWork();
        BattleSetup_SetRule(screenMode, mode, bgm, timeLimit, announcer, stage, unk10);
        switch (gCharSel->players) {
        case 0:
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, 1, flag[1], 1, 0, 0);
            break;
        case 1:
            BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 0, 1, 1, 1, 1, 0, 0);
            break;
        case 2:
            BattleSetup_SetSide(0, 2, 0, 1, flag[0], 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, 1, flag[1], 1, 0, 0);
            break;
        }
        for (i = 0; i < 2; i++) {
            BattleSetup_SetMember(i, 0, gCharSel->side[i]->picked, gCharSel->side[i]->colorPlate, 0, cpuLevel, 0xc80000p-17f,
                                  gCharSel->side[i]->items.id);
        }
        BattleSetup_Finish();
    }
    CharSel_Term();
    Dma_ResetBuffers();

    {extern void PortInput_KeyboardContext(u32);PortInput_KeyboardContext(0);}

    return result;
}
