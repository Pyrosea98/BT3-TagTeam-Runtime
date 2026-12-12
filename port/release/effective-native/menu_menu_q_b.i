# 1 "/tmp/bt3/src/menu/menu_q_b.c"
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
# 1 "/tmp/bt3/src/menu/menu_q_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_q_b.c" 2
# 1 "include/menu/menu_q.h" 1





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
# 7 "include/menu/menu_q.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 31 "include/menu/menu_q.h"
extern void Flash_Reset(MFlash *flash, s32 keepClips);
extern void Flash_Stop(MFlash *flash);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk50(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern void Num_DrawChild(MFlash *flash, char *parent, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h,
                          s32 mode, s32 parentFmt);
extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 cmd);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetMsg(s32 idx);
extern s32 Dialog_Input(s32 allowCancel);
extern s32 Dialog_IsClosed(void);
extern void Voice_StopWithLip(void);
extern void Dialog_SetCursor(s32 choice);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_FinishEx(s32 wide);


typedef struct QBattleResult {
               u8 unk0[0x2C];
               f32 health[2];
} QBattleResult;

extern QBattleResult *BattleResult_GetPtr(void);




typedef struct QSaveRank {
               s32 chara;
               s32 score;
               u8 cleared;
} QSaveRank;




typedef struct QSaveBest {
               u8 cleared;
               u8 rank;
               u8 hours;
               u8 minutes;
               u8 seconds;
               s32 total;
} QSaveBest;


typedef struct QSaveBestB {
               s32 value;
               s32 total;
               u8 rank;
               u8 hours;
               u8 minutes;
               u8 seconds;
} QSaveBestB;


typedef struct QSaveBody {
                 u8 unk8[0x200];
                 s32 ubFlags;
                 s32 unk20C;
                 QSaveRank rank[10];
                 s32 unk288;
                 QSaveBest mission[100];
                 QSaveBestB bestB[5];
                 s32 unk778[2];
                 QSaveBest bestC[54];
                 u8 unkA08[0x2EC8 - 0xA08];
                 u8 item[0x15E];
} QSaveBody;

typedef struct QSave {
               s32 sum[2];
               QSaveBody body;
} QSave;

extern QSave * __ptr32 __uptr gSaveData;







typedef struct QMember {
               s32 unk0[6];
               s32 color;
               s32 chara;
               u16 items[8];
} QMember;
# 140 "include/menu/menu_q.h"
typedef struct SimState {
                       s32 level;
                       s32 stat[4];
                       s32 unk14;
                       s32 item[3];
                       s32 itemHead;
                       s32 turn;
                       s32 unk2C;
                       s32 wait;
                       s32 off;
} SimState;

typedef struct QProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                QMember member;
                u8 unk470[0x1DC];
                SimState sim;
} QProgress;






typedef struct SimTrain {
               s32 param;
               s32 unk4;
               s32 points;
               s32 gain;
               s32 loss;
               s32 turn;
} SimTrain;





typedef struct SimRound {
               s32 announcer;
               s32 unk4;
               s32 timeLimit;
               s32 stage;
               s32 bgm;
               s32 unk14;
               s32 enemy;
} SimRound;


typedef struct SimEnemy {
               s32 chara;
               s32 color;
               s32 cpuLevel;
               s32 lastItem;
               s32 item[7];
} SimEnemy;


typedef struct SimPool {
    s32 chara[16];
} SimPool;


typedef struct SimLevel {
               s32 max;
               s32 need;
} SimLevel;





typedef struct SimEventRow {
    s32 weight[5];
} SimEventRow;
# 235 "include/menu/menu_q.h"
typedef struct SimChange {
                       s32 mask;
                       s32 applying;
                       s32 delta[4];
                       s32 stat;
                       s32 shown;
                       s32 mark;
} SimChange;
# 253 "include/menu/menu_q.h"
typedef struct SimDay {
                void * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr faceFile[2];
                void * __ptr32 __uptr faceRes[2];
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr text;
                MFlash flash[7];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex0[63];
                u8 * __ptr32 __uptr tex5[6];
                u8 * __ptr32 __uptr tex1[11];
                u8 * __ptr32 __uptr tex2[16];
                u8 * __ptr32 __uptr tex3[15];
                u8 * __ptr32 __uptr tex4[18];
                u8 * __ptr32 __uptr tex6[16];
                MTexRes * __ptr32 __uptr numRes;
                MTexRes * __ptr32 __uptr faceResA;
                MTexRes * __ptr32 __uptr faceResB;
                u8 * __ptr32 __uptr faceDefault;
                MTextBox box[3];
                s32 flags;
                s32 loadState;
                s32 cur[13];
                s32 timer;
                s32 state;
                s32 prevState;
                s32 talk[2];
                s32 msgLine;
                s32 menuText;
                s32 bgm;
                s32 wait;
                s32 day;
                s32 preview[5];
                s32 own[0x15E];
                s32 ownCount;
                s32 eventSet;
                SimEventRow * __ptr32 __uptr eventTbl;
                SimRound * __ptr32 __uptr round;
                SimPool * __ptr32 __uptr pool;
                SimEnemy * __ptr32 __uptr enemy;
                s32 enemyChara;
                void * __ptr32 __uptr unkB5C;
                SimLevel * __ptr32 __uptr level;
                s32 event;
                s32 unkB68[2];
                s32 lastEvent;
                s32 repeat;
                s32 faceA;
                s32 faceB;
                s32 rank[3];
                s32 unkB8C;
                SimChange chg;
                s32 potara;
                s32 levelUp;
} SimDay;
# 343 "include/menu/menu_q.h"
extern SimDay * __ptr32 __uptr gSimDay;

extern s32 SimEvent_Run(SimDay *day, u32 event);

s32 SimDay_GetTrainRank(s32 kind);
void SimDay_SetFaceA(s32 n);
void SimDay_SetFaceB(s32 n);
void SimDay_SetupBattle(void);
s32 SimDay_IsEventItem(s32 item);
void SimDay_ListItems(void);
void SimDay_AddChange(s32 stat, s32 amount);
s32 SimDay_GetStat(s32 stat, s32 preview);
void SimDay_GiveItem(void);
void SimDay_TakeItem(void);
s32 SimDay_CountItems(void);
s32 SimDay_CountItems2(void);
void SimDay_SetButton(s32 on, s32 button);
void SimDay_PassWait(s32 turns);
s32 SimDay_NextChange(void);
void SimDay_ShowChange(void);
void SimDay_SetMenuAlpha(s32 text);
void SimDay_PlayBgm(void);
void SimDay_Cmd(s32 cmd);
void SimDay_PickEvent(s32 unused);
void SimDay_RefreshBoard(void);
void SimDay_Init(s32 section);
void SimDay_Term(void);
void SimDay_Draw(void);
void SimDay_Update(void);
void SimDay_UpdateTalk(void);
void SimDay_Input(s32 *result);
void SimDay_ClipGoto(s32 movie, s32 kind, char *label);
void SimDay_UpdateFaceLoad(void);
s32 SimDay_Run(s32 section);
# 3 "/tmp/bt3/src/menu/menu_q_b.c" 2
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
# 4 "/tmp/bt3/src/menu/menu_q_b.c" 2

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
# 6 "/tmp/bt3/src/menu/menu_q_b.c" 2
# 1 "port/include/sim_dragon_view.h" 1



enum SimDragonScreen {
    SIM_DRAGON_HIDDEN,
    SIM_DRAGON_BOARD,
    SIM_DRAGON_TRAINING,
    SIM_DRAGON_EVENT,
    SIM_DRAGON_MENU,
    SIM_DRAGON_ITEMS,
    SIM_DRAGON_CONFIRM,
    SIM_DRAGON_HUB,
    SIM_DRAGON_RESULT,
    SIM_DRAGON_ROUND
};

typedef struct SimDragonView {
    int screen;
    int selected;
    unsigned disabled;
    int fighter;
    int costume;
    int round;
    int day;
    int daysPerRound, campaign;
    int health;
    int attack;
    int defense;
    int points;
    int items;
    int line, choice, waitKey, face, hasFace, guest3d, levelUp;
    char message[512];
    char carried[3][96];
    int opponent;
    int limit, changeKind, changeAmount;
    int healthPreview;
    int minHealthChange;
    int maxHealthChange;
    struct {
        int state,outcome,page,pages,rank,seconds,rows,values[3],bonusId[3],points[3],money,convert,speech;
        char names[3][112],item[112];
    } result;
} SimDragonView;




void Port_DragonHub(int);
int Port_DragonHasSave(void), Port_DragonLevel(void), Port_DragonOpponent(void);
void Port_DragonMode(int), Port_DragonEnter(void*,void*);
int Port_DragonTrain(int,int*);
void Port_DragonBattleResult(int,int,int);
void Port_SimDragonPublish(const SimDragonView *view);
# 7 "/tmp/bt3/src/menu/menu_q_b.c" 2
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
# 8 "/tmp/bt3/src/menu/menu_q_b.c" 2
extern int Port_SimPaozBegin(int,int);
extern int Port_SimGuestVisible(void);
extern void Port_SimPaozDraw(int,int,int), Port_SimPaozEnd(void);
extern int Port_SimDialogCursor(void);
static int sPaozReady;
static int sChangeLine = -1, sChangeKind, sChangeAmount;
# 1 "include/menu/sim_train_table.h" 1






typedef struct SimTrainTbl {
               s32 weight[3][6];
               s32 hp[6];
               s32 atkMin[6];
               s32 atkMax[6];
               s32 defMin[6];
               s32 defMax[6];
} SimTrainTbl;
# 15 "/tmp/bt3/src/menu/menu_q_b.c" 2
extern MTexRes *Port_MenuChip(s32,s32);



SimDay * __ptr32 __uptr gSimDay = 0;
# 33 "/tmp/bt3/src/menu/menu_q_b.c"
const SimTrain gSimTrain0[5] = {
    { 5, 3, 1000, 5, -5, 0 }, { 6, 3, 3000, 5, -5, 11 }, { 7, 3, 5000, 5, -5, 21 }, { 7, 2, 8000, 5, -5, 31 },
    { 7, 2, 10000, 5, -5, 41 },
};
const SimTrain gSimTrain1[5] = {
    { 1, 0, 1000, 5, -5, 0 }, { 2, 0, 3000, 5, -5, 7 }, { 3, 1, 5000, 5, -5, 14 }, { 4, 1, 8000, 5, -5, 21 },
    { 4, 2, 10000, 5, -5, 28 },
};
const SimTrain gSimTrain2[5] = {
    { 5, 0, 1000, 5, -5, 0 }, { 5, 1, 3000, 5, -5, 7 }, { 8, 1, 5000, 5, -5, 14 }, { 8, 2, 8000, 5, -5, 21 },
    { 10, 2, 10000, 5, -5, 28 },
};


const s32 gSimBgm[8] = { 4, 1, 2, 0, 6, 4, 8, 0 };


const s32 gSimEventItems[42] = {
    0x22, 0x23, 0x26, 0x28, 0x2A, 0x2D, 0x2E, 0x30, 0x32, 0x33, 0x35, 0x37, 0x3A, 0x3E,
    0x3F, 0x44, 0x45, 0x49, 0x4B, 0x4C, 0x4D, 0x4E, 0x50, 0x53, 0x54, 0x57, 0x58, 0x5B,
    0x5D, 0x5E, 0x60, 0x64, 0x65, 0x66, 0x68, 0x6A, 0x6B, 0x6C, 0x6D, 0x6E, 0x6F, 0x70,
};


s32 SimDay_GetTrainRank(s32 kind) {
    s32 turn = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn;
    s32 i;
    s32 last;

    for (i = 0; i < 4; i++) {
        switch (kind) {
        case 0:
            last = gSimTrain0[i + 1].turn - 1;
            if (turn < last) {
                return i;
            }
            break;
        case 1:
            last = gSimTrain1[i + 1].turn - 1;
            if (turn < last) {
                return i;
            }
            break;
        case 2:
            last = gSimTrain2[i + 1].turn - 1;
            if (turn < last) {
                return i;
            }
            break;
        }
    }
    return 4;
}


void SimDay_SetFaceA(s32 n) {
    if (n == 12) {
        gSimDay->tex0[32] = gSimDay->faceDefault;
    } else {
        gSimDay->tex0[32] = ((gSimDay->faceResA)->tex + (n) * 0x40);
    }
}


void SimDay_SetFaceB(s32 n) {
    gSimDay->tex0[33] = ((gSimDay->faceResB)->tex + (n) * 0x40);
}





void Port_DragonBattleResult(int won,int final,int points){
    SimState saved=((QProgress * __ptr32 __uptr )gProgress)->sim; saved.stat[3]=points;
    extern void Port_DragonResult(int,int,void*,void*,int);
    ({ __auto_type __r2l1 = ((int)BattleResult_GetPtr()->health[0]); __auto_type __r2l2 = (&saved); __auto_type __r2l3 = (&((QProgress * __ptr32 __uptr )gProgress)->member); __auto_type __r2l4 = (final); __auto_type __r2l5 = (won); Port_DragonResult(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
}
void SimDay_SetupBattle(void) {
    u16 items[8];
    u16 enemyItems[8];
    s32 round = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn / 10;
    SimRound * __ptr32 __uptr rd = &gSimDay->round[round];
    s32 announcer = rd->announcer;
    s32 unk4 = rd->unk4 != 0;
    s32 timeLimit = rd->timeLimit;
    s32 stage = rd->stage;
    s32 bgm = rd->bgm;
    s32 unk14 = rd->unk14 != 0;
    SimEnemy * __ptr32 __uptr en = &gSimDay->enemy[rd->enemy];
    s32 i;
    s32 n;
    s32 color;

    if (announcer == 998) {
        announcer = Rand_Range(8);
    }
    if (stage == 998) {
        stage = Rand_Range(0x23);
    }
    if (bgm == 998) {
        bgm = 0x18;
    }
    Battle_ClearWork();
    BattleSetup_SetRule(0, 2, bgm, timeLimit, announcer, stage, unk4);
    if (en->chara == 998) {
        s32 pool;

        n = 0;
        pool = 0;
        switch (round) {
        case 0:
            break;
        case 3:
            pool = 1;
            break;
        case 5:
            pool = 2;
            break;
        }
        for (i = 0; i < 16; i++) {
            if (gSimDay->pool[pool].chara[i] == 999) {
                break;
            }
            n++;
        }
        gSimDay->enemyChara = gSimDay->pool[pool].chara[Rand_Range(n)];
    } else {
        gSimDay->enemyChara = en->chara;
    }
    memset(items, 0, sizeof(items));
    items[0] = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0] + 0xC4;
    items[1] = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1] + 0x110;
    if(Port_DragonLevel()){
        extern void Port_DragonPrepareFight(void);
        int bonus=Port_DragonTrain(gSimDay->event,((QProgress * __ptr32 __uptr )gProgress)->sim.stat);
        int attack=((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0]+bonus, defense=((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1]+bonus;
        items[0]=0xC4+(attack>30?30:attack);
        items[1]=0x110+(defense>30?30:defense);
        gSimDay->enemyChara=Port_DragonOpponent();
        Port_DragonPrepareFight();
        unk14=1;
    }
    for (i = 0; i < 3; i++) {
        s32 slot = (((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead + i) % 3;

        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot] != -1) {
            items[2 + i] = ((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot] + 1;
        }
    }
    memset(enemyItems, 0, sizeof(enemyItems));
    n = 0;
    for (i = 0; i < 7; i++) {
        s32 id = en->item[i];

        if (id != 999) {
            enemyItems[n++] = id + 1;
        }
    }
    if (en->lastItem == 999) {
        enemyItems[7] = 0;
    } else {
        enemyItems[7] = en->lastItem + 1;
    }
    BattleSetup_SetSide(0, 0, 0, 1, 1, 1, 0, 0);
    BattleSetup_SetSide(1, 2, 1, 1, unk14, 1, 0, 0);
    BattleSetup_SetMember(0, 0, ((QProgress * __ptr32 __uptr )gProgress)->member.chara, ((QProgress * __ptr32 __uptr )gProgress)->member.color, 0, 0, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2], items);
    color = Port_DragonLevel()?0:en->color;
    if (gSimDay->enemyChara == ((QProgress * __ptr32 __uptr )gProgress)->member.chara) {
        if (((QProgress * __ptr32 __uptr )gProgress)->member.color == color) {
            color = color == 0;
        }
    }
    ({ __auto_type __r2l6 = (enemyItems); __auto_type __r2l7 = (0xc80000p-17f); __auto_type __r2l8 = (Port_DragonLevel()? 5+(Port_DragonLevel()-1)*19/99 : en->cpuLevel); __auto_type __r2l9 = (color); __auto_type __r2l10 = (gSimDay->enemyChara); BattleSetup_SetMember(1, 0, __r2l10, __r2l9, 0, __r2l8, __r2l7, __r2l6); });
    BattleSetup_FinishEx(1);
}


s32 SimDay_IsEventItem(s32 item) {
    u32 i;

    for (i = 0; i < 42; i++) {
        if (gSimEventItems[i] == item) {
            return 1;
        }
    }
    return 0;
}


void SimDay_ListItems(void) {
    s32 any = 0;
    s32 i;
    s32 all;

    gSimDay->ownCount = 0;
    for (i = 0; i < 0x15E; i++) {
        if ((u8)((&gSaveData->body)->item[i] & 1) && SimDay_IsEventItem(i)) {
            any = 1;
            gSimDay->own[gSimDay->ownCount] = i;
            gSimDay->ownCount++;
        }
    }
    i = (&gSaveData->body)->unk20C;
    all = i == 20;
    if (!all) {
        if (!any) {
            gSimDay->eventSet = 0;
        } else {
            gSimDay->eventSet = 1;
        }
    } else {
        if (!any) {
            gSimDay->eventSet = 2;
        } else {
            gSimDay->eventSet = 3;
        }
    }
}


void SimDay_AddChange(s32 stat, s32 amount) {
    gSimDay->chg.mask |= 1 << stat;
    if (stat == 3) {
        gSimDay->chg.delta[3] = amount / 100;
    } else {
        gSimDay->chg.delta[stat] = amount;
    }
}


s32 SimDay_GetStat(s32 stat, s32 preview) {
    if (preview) {
        return gSimDay->preview[stat];
    }
    if (stat == 3) {
        return ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3] * 100;
    }
    return ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat];
}


void SimDay_GiveItem(void) {
    s32 n = Rand_Range(gSimDay->ownCount);

    ((QProgress * __ptr32 __uptr )gProgress)->sim.item[((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead] = gSimDay->own[n];
    ((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead = (((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead + 1) % 3;
    SimDay_Cmd(2);
}


void SimDay_TakeItem(void) {
    s32 i;

    for (i = 0; i < 3; i++) {
        s32 slot = (((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead + i) % 3;

        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot] != -1) {
            ((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot] = -1;
            SimDay_Cmd(3);
            return;
        }
    }
}


s32 SimDay_CountItems(void) {
    s32 n = 0;
    s32 i;

    for (i = 0; i < 3; i++) {
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[i] != -1) {
            n++;
        }
    }
    return n;
}


s32 SimDay_CountItems2(void) {
    s32 n = 0;
    s32 i;

    for (i = 0; i < 3; i++) {
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[i] != -1) {
            n++;
        }
    }
    return n;
}


void SimDay_SetButton(s32 on, s32 button) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gSimDay->flash[0];

    sprintf(name, "mc_sim_botan%02d", button);
    Flash_FindLabel(flash, 0, name, &ref);
    if (on) {
        if ((((QProgress * __ptr32 __uptr )gProgress)->sim.off >> button) & 1) {
            Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
            ((QProgress * __ptr32 __uptr )gProgress)->sim.off &= ~(1 << button);
        }
    } else {
        if (!((((QProgress * __ptr32 __uptr )gProgress)->sim.off >> button) & 1)) {
            Flash_ClipGotoLabel(flash, &ref, "fl_no_select");
            ((QProgress * __ptr32 __uptr )gProgress)->sim.off |= 1 << button;
        }
    }
}


void SimDay_PassWait(s32 turns) {
    if (((QProgress * __ptr32 __uptr )gProgress)->sim.wait != 0) {
        ((QProgress * __ptr32 __uptr )gProgress)->sim.wait -= turns;
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.wait < 0) {
            ((QProgress * __ptr32 __uptr )gProgress)->sim.wait = 0;
        }
    }
}


s32 SimDay_NextChange(void) {
    s32 i;

    for (i = 0; i < 4; i++) {
        if ((gSimDay->chg.mask >> i) & 1) {
            return i;
        }
    }
    return -1;
}





void SimDay_ShowChange(void) {
    s32 stat = SimDay_NextChange();

    if (stat == -1) {
        return;
    }
    gSimDay->chg.stat = stat;
    switch (stat) {
    case 0:
    case 1: {
        s32 step = Rand_Range(2) + 1;

        if (gSimDay->chg.delta[stat] != 0) {
            if (gSimDay->chg.delta[stat] > 0) {
                if (gSimDay->chg.delta[stat] < step) {
                    step = gSimDay->chg.delta[stat];
                }
                gSimDay->chg.delta[stat] -= step;
            } else {
                s32 neg = -step;

                if (neg < gSimDay->chg.delta[stat]) {
                    step = -gSimDay->chg.delta[stat];
                    neg = gSimDay->chg.delta[stat];
                }
                gSimDay->chg.delta[stat] += step;
                step = neg;
            }
            gSimDay->chg.shown = step + 2;
        } else {
            gSimDay->chg.shown = 2;
            gSimDay->chg.delta[stat] = 0;
        }
        gSimDay->chg.mark = Rand_Range(3);
        if (gSimDay->chg.delta[stat] == 0) {
            gSimDay->chg.mask &= ~(1 << stat);
        }
        SimDay_Cmd(0x1B);
        break;
    }
    case 2:
        gSimDay->chg.shown = gSimDay->chg.delta[2];
        SimDay_Cmd(0x1D);
        gSimDay->chg.mask &= ~4;
        break;
    case 3:
        gSimDay->chg.shown = gSimDay->chg.delta[3];
        SimDay_Cmd(0x1F);
        gSimDay->chg.mask &= ~8;
        break;
    }
}


void SimDay_SetMenuAlpha(s32 text) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gSimDay->flash[5];
    f32 nameAlpha;
    f32 plateAlpha;
    s32 i;

    if (text) {
        nameAlpha = 0x800000p-23f;
        plateAlpha = 0x0p0f;
    } else {
        nameAlpha = 0x0p0f;
        plateAlpha = 0x800000p-23f;
    }
    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_item_name_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetAlpha(flash, &ref, nameAlpha);
    }
    for (i = 0; i < 3; i++) {
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetAlpha(flash, &ref, plateAlpha);
    }
}


void SimDay_PlayBgm(void) {
    Bgm_Play(gSimDay->bgm + 0x10B16);
}





void SimDay_Cmd(s32 cmd) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash;
    s32 day;
    s32 i;


    if (cmd == 27 || cmd == 29 || cmd == 31) {
        int stat = gSimDay->chg.stat;
        sChangeLine = gSimDay->msgLine;
        sChangeKind = stat+1;
        sChangeAmount = gSimDay->chg.shown;
        if (stat <= 1) sChangeAmount -= 2;
        if (stat == 3) sChangeAmount *= 100;
    }

    flash = &gSimDay->flash[4];
    day = gSimDay->day;
    if (cmd < 0x36) {
        flash = &gSimDay->flash[3];
        if (cmd < 0x2C) {
            flash = &gSimDay->flash[2];
            if (cmd < 0x23) {
                flash = &gSimDay->flash[1];
                if (cmd < 0x18) {
                    if (cmd >= 0x13) {
                        flash = &gSimDay->flash[5];
                    } else {
                        flash = &gSimDay->flash[0];
                    }
                }
            }
        }
    }
    switch (cmd) {
    case 0:

        for (i = 0; i <= ((QProgress * __ptr32 __uptr )gProgress)->sim.level; i++) {
            sprintf(name, "mc_star_anime%02d", 6 - i);
            Flash_FindLabel(flash, "mc_chara_pt_plate", name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
        }
        break;
    case 1:
        for (i = 0; i <= ((QProgress * __ptr32 __uptr )gProgress)->sim.level; i++) {
            sprintf(name, "mc_star_anime%02d", 6 - i);
            Flash_FindLabel(flash, "mc_chara_pt_plate", name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_on_loop");
        }
        break;
    case 2:

        for (i = 0; i < 3; i++) {
            if (!((gSimDay->potara >> i) & 1)) {
                sprintf(name, "mc_plate_potara%d", i);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
                gSimDay->potara |= 1 << i;
                break;
            }
        }
        break;
    case 3:

        for (i = 3 - 1; i >= 0; i--) {
            if ((gSimDay->potara >> i) & 1) {
                sprintf(name, "mc_plate_potara%d", i);
                Flash_FindLabel(flash, 0, name, &ref);
                Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
                gSimDay->potara &= ~(1 << i);
                break;
            }
        }
        break;
    case 4:
        Flash_FindLabel(flash, 0, "mc_sim_monita", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 5:
        Flash_FindLabel(flash, 0, "mc_sim_monita", &ref);
        if (gSimDay->flags & 0x20) {
            gSimDay->flags &= ~0x20;
            Flash_ClipGotoLabel(flash, &ref, "fl_chara_out");
        } else {
            Flash_ClipGotoLabel(flash, &ref, "fl_monita_off");
        }
        gSimDay->flags |= 0x40;
        break;
    case 6:
        SimDay_SetFaceB(gSimDay->faceB);
        Flash_FindLabel(flash, 0, "mc_sim_monita", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_chara_in");
        gSimDay->flags |= 0x20;
        break;
    case 7:
        Flash_FindLabel(flash, 0, "mc_sim_monita", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_chara_only_out");
        gSimDay->flags &= ~0x20;
        break;
    case 8:
        Flash_FindLabel(flash, 0, "mc_icon_timer", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        Flash_FindLabel(flash, "mc_icon_timer", "mc_icon_dragon_00", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_turn_on");
        break;
    case 9:

        for (i = 0; i <= day; i++) {
            sprintf(name, "mc_turn_lamp%02d", i);
            Flash_FindLabel(flash, "mc_icon_timer", name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
        }
        break;
    case 10:
        if (day == 10 - 1) {
            Flash_FindLabel(flash, 0, "mc_icon_timer", &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_enemy_on");
        }
        break;
    case 11:
        for (i = 0; i <= day; i++) {
            sprintf(name, "mc_turn_lamp%02d", i);
            Flash_FindLabel(flash, "mc_icon_timer", name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_red_on");
        }
        Flash_FindLabel(flash, "mc_icon_timer", "mc_icon_dragon_00", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_enemy_on");
        break;
    case 12:
        Flash_GotoLabel(flash, "fl_botan_in", 1);
        break;
    case 13:
        Flash_GotoLabel(flash, "fl_botan_out", 1);
        break;
    case 14:
        Flash_GotoLabel(flash, "fl_syugyo_botan_in", 1);
        SimDay_ClipGoto(0, 1, "fl_off_start");
        gSimDay->cur[gSimDay->state] = 0;
        SimDay_ClipGoto(0, 1, "fl_on_start");
        break;
    case 15:
        Flash_GotoLabel(flash, "fl_syugyo_botan_out", 1);
        break;
    case 16:
        Flash_GotoLabel(flash, "fl_syugyo_cancel", 1);
        gSimDay->state = 0;
        break;
    case 17:
        gSimDay->state = 2;
        Flash_GotoLabel(flash, "fl_select_in", 1);
        SimDay_ClipGoto(0, 2, "fl_off_start");
        gSimDay->cur[gSimDay->state] = 0;
        SimDay_ClipGoto(0, 2, "fl_on_start");
        break;
    case 18:
        Flash_GotoLabel(flash, "fl_select_out", 1);
        gSimDay->state = 3;
        break;
    case 19:
        break;
    case 20: {
        s32 cur;


        if (gSimDay->state != 9) {
            gSimDay->prevState = gSimDay->state;
        }
        gSimDay->state = 6;
        Flash_GotoLabel(flash, "fl_window_in", 1);
        cur = gSimDay->cur[gSimDay->state];
        for (i = 0; i < 3; i++) {
            gSimDay->cur[gSimDay->state] = i;
            if (i == cur) {
                SimDay_ClipGoto(5, 6, "fl_on_start");
            } else {
                SimDay_ClipGoto(5, 6, "fl_off_start");
            }
        }
        gSimDay->cur[gSimDay->state] = cur;
        gSimDay->flags |= 0x2000;
        Snd_PlaySe(1, 4);
        gSimDay->menuText = 0;
        break;
    }
    case 21:
        Flash_GotoLabel(flash, "fl_window_out", 1);
        Snd_PlaySe(1, 5);
        break;
    case 22:
        Flash_GotoLabel(flash, "fl_wide", 1);
        Snd_PlaySe(1, 4);
        break;
    case 23:
        Flash_GotoLabel(flash, "fl_normal", 1);
        Snd_PlaySe(1, 5);
        break;
    case 24:
        break;
    case 25:
        Flash_FindLabel(flash, 0, "mc_surprise_icon", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        gSimDay->state = 4;
        Snd_PlaySe(2, 0x19);
        break;
    case 26:
        SimDay_ShowChange();
        gSimDay->state = 4;
        break;
    case 27:
        Flash_GotoLabel(flash, "fl_at_df_in", 1);
        break;
    case 28:
        for (i = 0; i < 3; i++) {
            sprintf(name, "mc_mark%02d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_start");
        }
        break;
    case 29:
        Flash_FindLabel(flash, 0, "mc_pt_up_down", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 30:
        Flash_FindLabel(flash, 0, "mc_pt_up_down", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_out");
        break;
    case 31:
        Flash_FindLabel(flash, 0, "mc_score_up_down", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 32:
        Flash_FindLabel(flash, 0, "mc_score_up_down", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_out");
        break;
    case 33:

        if (((QProgress * __ptr32 __uptr )gProgress)->sim.level == 6) {
            gSimDay->flags &= ~0x400;
        } else {
            i = ((QProgress * __ptr32 __uptr )gProgress)->sim.level + 1;
            do {
                ((QProgress * __ptr32 __uptr )gProgress)->sim.level++;
                i++;
            } while (((QProgress * __ptr32 __uptr )gProgress)->sim.level < 6 && gSimDay->level[i].need < ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3]);
            gSimDay->chg.mask |= 0x10;
            Flash_FindLabel(flash, 0, "mc_level_up", &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_start");
            gSimDay->msgLine = 0x57;
            gSimDay->state = 4;
            gSimDay->flags |= 0x400;
        }
        break;
    case 34:
        break;
    case 35:
        break;
    case 36:
        Flash_Play(flash, 1);
        break;
    case 37:
        for (i = 0; i < gSimTrain0[gSimDay->rank[0]].param; i++) {
            sprintf(name, "mc_card_anime%02d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_on_start");
        }
        break;
    case 38:
        for (i = 0; i < gSimTrain0[gSimDay->rank[0]].param; i++) {
            sprintf(name, "mc_card_anime%02d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
        }
        break;
    case 39:
        sprintf(name, "mc_card_anime%02d", gSimDay->cur[3]);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_on_maru_batsu");
        break;
    case 40:
        Flash_FindLabel(flash, 0, "mc_win_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 41:
        Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 42:
        Flash_GotoLabel(flash, "fl_card_out", 1);
        break;
    case 43:
        Flash_Reset(flash, 0);
        Flash_Stop(flash);
        break;
    case 44:
        break;
    case 45:
        Flash_Play(flash, 1);
        break;
    case 46:
        Flash_FindLabel(flash, 0, "mc_fukidasi_popo", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_on");
        break;
    case 47:
        Flash_FindLabel(flash, 0, "mc_fukidasi_popo", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_end");
        break;
    case 48:
        for (i = 0; i < 5; i++) {
            sprintf(name, "mc_popo%02d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipGotoLabel(flash, &ref, "fl_off_start");
        }
        break;
    case 49:
        sprintf(name, "mc_popo%02d", gSimDay->cur[gSimDay->state]);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_on_stop");
        break;
    case 50:
        Flash_FindLabel(flash, 0, "mc_win_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 51:
        Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 52:
        Flash_GotoLabel(flash, "fl_game_out", 1);
        break;
    case 53:
        Flash_Reset(flash, 0);
        Flash_Stop(flash);
        break;
    case 54:
        break;
    case 55:
        Flash_Play(flash, 1);
        break;
    case 56:
        Flash_FindLabel(flash, 0, "mc_shot", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_shot_fait");
        break;
    case 57:
        Flash_FindLabel(flash, 0, "mc_shot", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_shot_hit");
        Flash_FindLabel(flash, 0, "mc_rock00", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_bom_start");
        break;
    case 58:
        Flash_FindLabel(flash, 0, "mc_shot", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_off");
        Flash_FindLabel(flash, 0, "mc_rock00", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_off");
        break;
    case 59:
        Flash_FindLabel(flash, 0, "mc_win_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 60:
        Flash_FindLabel(flash, 0, "mc_lose_text", &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_start");
        break;
    case 61:
        Flash_GotoLabel(flash, "fl_game_out", 1);
        break;
    case 62:
        Flash_Reset(flash, 0);
        Flash_Stop(flash);
        break;
    }
}







void SimDay_PickEvent(s32 unused) {
    s32 r = Rand_Range(256);
    s32 sum;
    s32 i;
    s32 w;

    gSimDay->unkB68[0] = 0;
    gSimDay->unkB68[1] = 0;
    switch (gSimDay->cur[0]) {
    case 0:
        gSimDay->event = gSimDay->cur[1];
        break;
    case 1:
        sum = 0;
        for (i = 0; i < 32; i++) {
            w = gSimDay->eventTbl[i].weight[gSimDay->eventSet];
            if (w == 0) {
                continue;
            }
            sum += w;
            if (r < sum) {
                break;
            }
        }
        gSimDay->event = i + 5;
        break;
    case 2:
        gSimDay->event = 3;
        break;
    case 3:
        gSimDay->event = 4;
        break;
    }
    gSimDay->unkB8C = 0;
    if (gSimDay->event == gSimDay->lastEvent) {
        gSimDay->repeat++;
        if (gSimDay->repeat >= 3) {
            gSimDay->repeat = 2;
        }
    } else {
        gSimDay->repeat = 0;
    }
    gSimDay->lastEvent = gSimDay->event;
    gSimDay->cur[3] = 0;
    gSimDay->msgLine = -1;
}


void SimDay_RefreshBoard(void) {
    s32 i;

    SimDay_Cmd(0);
    SimDay_Cmd(8);
    for (i = 0; i < 3; i++) {
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[i] != -1) {
            SimDay_Cmd(2);
        }
    }
    gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
    if (((QProgress * __ptr32 __uptr )gProgress)->sim.level < 6) {
        if (gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level + 1].need < ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3]) {
            gSimDay->levelUp = 1;
            SimDay_Cmd(0x21);
        }
    }
}
# 915 "/tmp/bt3/src/menu/menu_q_b.c"
void SimDay_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    void * __ptr32 __uptr check;

    if (gMenuArc3 != 0) {
        Heap_Free(gMenuArc3);
        gMenuArc3 = 0;
    }
    gSimDay = Heap_Alloc(sizeof(SimDay), 0x20, 0, 2);
    memset(gSimDay, 0, sizeof(SimDay));
    for (i = 0; i < 3; i++) {
        gSimDay->rank[i] = SimDay_GetTrainRank(i);
    }






    gSimDay->pack = File_LoadSync(((QProgress * __ptr32 __uptr )gProgress)->baseFile + 0x1A, 0, 0);
    check = gSimDay->pack;

    extern unsigned Port_GameBigAlloc(int);
    void * __ptr32 __uptr decoded = (void * __ptr32 __uptr )Port_GameBigAlloc(*(u32 * __ptr32 __uptr )gSimDay->pack);
    gSimDay->res = Sprite_Unpack(gSimDay->pack, decoded, 0);



    check = gSimDay->res;
    gSimDay->faceFile[0] = Heap_Alloc(0x16800, 0x40, 0, 2);
    gSimDay->faceFile[1] = Heap_Alloc(0x16800, 0x40, 0, 2);
    gSimDay->faceRes[0] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gSimDay->faceRes[1] = Heap_Alloc(0x20800, 0x20, 0, 2);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex0[55] = ((res)->tex + (0) * 0x40);
    gSimDay->tex0[0] = ((res)->tex + (1) * 0x40);
    gSimDay->tex0[3] = ((res)->tex + (2) * 0x40);
    gSimDay->tex0[2] = ((res)->tex + (3) * 0x40);
    gSimDay->tex0[1] = ((res)->tex + (4) * 0x40);
    gSimDay->tex0[6] = ((res)->tex + (5) * 0x40);
    gSimDay->tex0[49] = ((res)->tex + (6) * 0x40);
    gSimDay->tex0[51] = ((res)->tex + (7) * 0x40);
    gSimDay->tex0[50] = ((res)->tex + (8) * 0x40);
    gSimDay->tex0[57] = ((res)->tex + (9) * 0x40);
    gSimDay->tex0[45] = ((res)->tex + (10) * 0x40);
    gSimDay->tex0[44] = ((res)->tex + (11) * 0x40);
    gSimDay->tex0[46] = ((res)->tex + (12) * 0x40);
    gSimDay->tex0[56] = ((res)->tex + (13) * 0x40);
    gSimDay->tex0[58] = ((res)->tex + (14) * 0x40);
    gSimDay->tex0[59] = ((res)->tex + (15) * 0x40);
    gSimDay->tex0[60] = ((res)->tex + (16) * 0x40);
    gSimDay->tex0[62] = ((res)->tex + (17) * 0x40);
    gSimDay->tex0[61] = ((res)->tex + (18) * 0x40);
    gSimDay->tex0[54] = ((res)->tex + (19) * 0x40);
    gSimDay->tex0[19] = ((res)->tex + (20) * 0x40);
    gSimDay->tex0[20] = ((res)->tex + (21) * 0x40);
    gSimDay->tex0[8] = ((res)->tex + (22) * 0x40);
    gSimDay->tex0[9] = ((res)->tex + (23) * 0x40);
    gSimDay->tex0[18] = ((res)->tex + (24) * 0x40);
    gSimDay->tex0[11] = ((res)->tex + (25) * 0x40);
    gSimDay->tex0[21] = ((res)->tex + (26) * 0x40);
    gSimDay->tex0[22] = ((res)->tex + (27) * 0x40);
    gSimDay->tex0[10] = ((res)->tex + (28) * 0x40);
    gSimDay->tex0[27] = ((res)->tex + (29) * 0x40);
    gSimDay->tex0[28] = ((res)->tex + (30) * 0x40);
    gSimDay->tex0[16] = ((res)->tex + (31) * 0x40);
    gSimDay->tex0[17] = ((res)->tex + (32) * 0x40);
    gSimDay->tex0[14] = ((res)->tex + (33) * 0x40);
    gSimDay->tex0[15] = ((res)->tex + (34) * 0x40);
    gSimDay->tex0[12] = ((res)->tex + (35) * 0x40);
    gSimDay->tex0[13] = ((res)->tex + (36) * 0x40);
    gSimDay->tex0[7] = ((res)->tex + (37) * 0x40);
    gSimDay->tex0[23] = ((res)->tex + (38) * 0x40);
    gSimDay->tex0[24] = ((res)->tex + (39) * 0x40);
    gSimDay->tex0[25] = ((res)->tex + (40) * 0x40);
    gSimDay->tex0[26] = ((res)->tex + (41) * 0x40);
    gSimDay->tex0[29] = ((res)->tex + (42) * 0x40);
    gSimDay->tex0[30] = ((res)->tex + (43) * 0x40);
    gSimDay->tex0[35] = ((res)->tex + (44) * 0x40);
    gSimDay->tex0[34] = ((res)->tex + (45) * 0x40);
    gSimDay->tex0[38] = ((res)->tex + (46) * 0x40);
    gSimDay->tex0[31] = ((res)->tex + (47) * 0x40);
    gSimDay->tex0[37] = ((res)->tex + (48) * 0x40);
    gSimDay->tex0[36] = ((res)->tex + (49) * 0x40);
    gSimDay->tex0[47] = ((res)->tex + (50) * 0x40);
    gSimDay->tex0[48] = ((res)->tex + (51) * 0x40);
    gSimDay->tex0[52] = ((res)->tex + (52) * 0x40);
    gSimDay->tex0[4] = ((res)->tex + (53) * 0x40);
    gSimDay->tex0[40] = ((res)->tex + (54) * 0x40);
    gSimDay->tex0[41] = ((res)->tex + (55) * 0x40);
    gSimDay->tex0[43] = ((res)->tex + (56) * 0x40);
    gSimDay->tex0[42] = ((res)->tex + (57) * 0x40);
    gSimDay->tex0[39] = ((res)->tex + (58) * 0x40);
    gSimDay->tex0[5] = 0;
    gSimDay->tex0[32] = 0;
    gSimDay->faceDefault = ((res)->tex + (59) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[31] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex0[5] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);

    {MTexRes * __ptr32 __uptr chip=Port_MenuChip(((QProgress * __ptr32 __uptr )gProgress)->member.chara,((QProgress * __ptr32 __uptr )gProgress)->member.color);s32 donor=Port_Beta8StockAlias(((QProgress * __ptr32 __uptr )gProgress)->member.chara);if(donor<0||donor>160)donor=0;gSimDay->tex0[53]=chip?((chip)->tex + (0) * 0x40):((res)->tex + (donor) * 0x40);}



    gSimDay->faceResA = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[6] >> 2) << 2));
    Res_RelocateOffsets(&gSimDay->faceResA, gSimDay->faceResA, gSimDay->faceResA);
    SimDay_SetFaceA(0);
    gSimDay->faceResB = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[7] >> 2) << 2));
    Res_RelocateOffsets(&gSimDay->faceResB, gSimDay->faceResB, gSimDay->faceResB);
    SimDay_SetFaceB(0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex5[3] = ((res)->tex + (0) * 0x40);
    gSimDay->tex5[0] = ((res)->tex + (1) * 0x40);
    gSimDay->tex5[1] = ((res)->tex + (2) * 0x40);
    gSimDay->tex5[4] = ((res)->tex + (3) * 0x40);
    gSimDay->tex5[5] = ((res)->tex + (4) * 0x40);
    gSimDay->tex5[2] = 0;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex1[9] = ((res)->tex + (0) * 0x40);
    gSimDay->tex1[10] = ((res)->tex + (1) * 0x40);
    gSimDay->tex1[4] = ((res)->tex + (2) * 0x40);
    gSimDay->tex1[6] = ((res)->tex + (3) * 0x40);
    gSimDay->tex1[5] = ((res)->tex + (4) * 0x40);
    gSimDay->tex1[8] = ((res)->tex + (5) * 0x40);
    gSimDay->tex1[1] = ((res)->tex + (6) * 0x40);
    gSimDay->tex1[0] = ((res)->tex + (7) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex1[2] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex1[3] = ((res)->tex + (0) * 0x40);
    gSimDay->numRes = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[22] >> 2) << 2));
    Res_RelocateOffsets(&gSimDay->numRes, gSimDay->numRes, gSimDay->numRes);
    gSimDay->tex1[7] = ((gSimDay->numRes)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex2[0] = ((res)->tex + (2) * 0x40);
    gSimDay->tex2[7] = ((res)->tex + (5) * 0x40);
    gSimDay->tex2[8] = ((res)->tex + (6) * 0x40);
    gSimDay->tex2[10] = ((res)->tex + (7) * 0x40);
    gSimDay->tex2[9] = ((res)->tex + (8) * 0x40);
    gSimDay->tex2[11] = ((res)->tex + (9) * 0x40);
    gSimDay->tex2[6] = ((res)->tex + (10) * 0x40);
    gSimDay->tex2[3] = ((res)->tex + (12) * 0x40);
    gSimDay->tex2[1] = ((res)->tex + (13) * 0x40);
    gSimDay->tex2[12] = ((res)->tex + (14) * 0x40);
    gSimDay->tex2[13] = ((res)->tex + (19) * 0x40);
    gSimDay->tex2[15] = ((res)->tex + (27) * 0x40);
    gSimDay->tex3[6] = ((res)->tex + (1) * 0x40);
    gSimDay->tex3[0] = ((res)->tex + (2) * 0x40);
    gSimDay->tex3[3] = ((res)->tex + (12) * 0x40);
    gSimDay->tex3[1] = ((res)->tex + (13) * 0x40);
    gSimDay->tex3[11] = ((res)->tex + (14) * 0x40);
    gSimDay->tex3[13] = ((res)->tex + (19) * 0x40);
    gSimDay->tex3[12] = ((res)->tex + (22) * 0x40);
    gSimDay->tex3[7] = ((res)->tex + (23) * 0x40);
    gSimDay->tex3[8] = ((res)->tex + (24) * 0x40);
    gSimDay->tex3[9] = ((res)->tex + (25) * 0x40);
    gSimDay->tex3[10] = ((res)->tex + (26) * 0x40);
    gSimDay->tex4[6] = ((res)->tex + (0) * 0x40);


    if (sPaozReady) {
        gSimDay->tex2[15] = 0;
        gSimDay->tex3[6] = 0;
        gSimDay->tex4[6] = 0;
    }

    gSimDay->tex4[0] = ((res)->tex + (2) * 0x40);
    gSimDay->tex4[9] = ((res)->tex + (4) * 0x40);
    gSimDay->tex4[12] = ((res)->tex + (11) * 0x40);
    gSimDay->tex4[3] = ((res)->tex + (12) * 0x40);
    gSimDay->tex4[1] = ((res)->tex + (13) * 0x40);
    gSimDay->tex4[8] = ((res)->tex + (15) * 0x40);
    gSimDay->tex4[7] = ((res)->tex + (16) * 0x40);
    gSimDay->tex4[13] = ((res)->tex + (17) * 0x40);
    gSimDay->tex4[11] = ((res)->tex + (18) * 0x40);
    gSimDay->tex4[14] = ((res)->tex + (19) * 0x40);
    gSimDay->tex4[16] = ((res)->tex + (20) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex2[2] = ((res)->tex + (0) * 0x40);
    gSimDay->tex2[5] = ((res)->tex + (1) * 0x40);
    gSimDay->tex2[4] = ((res)->tex + (2) * 0x40);
    gSimDay->tex2[14] = ((res)->tex + (3) * 0x40);
    gSimDay->tex3[2] = ((res)->tex + (0) * 0x40);
    gSimDay->tex3[5] = ((res)->tex + (1) * 0x40);
    gSimDay->tex3[4] = ((res)->tex + (2) * 0x40);
    gSimDay->tex3[14] = ((res)->tex + (3) * 0x40);
    gSimDay->tex4[2] = ((res)->tex + (0) * 0x40);
    gSimDay->tex4[5] = ((res)->tex + (1) * 0x40);
    gSimDay->tex4[4] = ((res)->tex + (2) * 0x40);
    gSimDay->tex4[15] = ((res)->tex + (3) * 0x40);
    gSimDay->tex4[10] = ((res)->tex + (4) * 0x40);
    gSimDay->tex4[17] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSimDay->tex6[9] = ((res)->tex + (0) * 0x40);
    gSimDay->tex6[10] = ((res)->tex + (1) * 0x40);
    gSimDay->tex6[0] = ((res)->tex + (2) * 0x40);
    gSimDay->tex6[1] = ((res)->tex + (3) * 0x40);
    gSimDay->tex6[2] = ((res)->tex + (4) * 0x40);
    gSimDay->tex6[3] = ((res)->tex + (5) * 0x40);
    gSimDay->tex6[4] = ((res)->tex + (6) * 0x40);
    gSimDay->tex6[5] = ((res)->tex + (7) * 0x40);
    gSimDay->tex6[6] = ((res)->tex + (8) * 0x40);
    gSimDay->tex6[7] = ((res)->tex + (9) * 0x40);
    gSimDay->tex6[11] = ((res)->tex + (10) * 0x40);
    gSimDay->tex6[12] = ((res)->tex + (11) * 0x40);
    gSimDay->tex6[8] = ((res)->tex + (12) * 0x40);
    gSimDay->tex6[15] = ((res)->tex + (13) * 0x40);
    Flash_Create(&gSimDay->flash[0], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[1] >> 2) << 2)), gSimDay->tex0);
    Flash_Play(&gSimDay->flash[0], 1);
    Flash_Advance(&gSimDay->flash[0]);
    Flash_Create(&gSimDay->flash[5], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[15] >> 2) << 2)), gSimDay->tex5);
    Flash_Play(&gSimDay->flash[5], 1);
    Flash_Create(&gSimDay->flash[6], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[2] >> 2) << 2)), gSimDay->tex6);
    Flash_Create(&gSimDay->flash[1], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[18] >> 2) << 2)), gSimDay->tex1);
    Flash_Play(&gSimDay->flash[1], 1);

    Flash_Create(&gSimDay->flash[2], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[gSimTrain0[gSimDay->rank[0]].param + 5] >> 2) << 2)),
                 gSimDay->tex2);
    Flash_Create(&gSimDay->flash[3], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[13] >> 2) << 2)), gSimDay->tex3);
    Flash_Create(&gSimDay->flash[4], ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[14] >> 2) << 2)), gSimDay->tex4);
    gSimDay->msgText = ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[24] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[9] >> 2) << 2)), gSimDay->msgText, 1, 0);
    MsgWin_Open();
    gSimDay->text = ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[32] >> 2) << 2));
    for (i = 0; i < 3; i++) {
        TextBox_Init(&gSimDay->box[i], gSimDay->text, 0);
        TextBox_SetUnk50(&gSimDay->box[i], 1);
    }
    Dialog_Init(((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[33] >> 2) << 2)), gSimDay->msgText, 0);
    gSimDay->eventTbl = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[28] >> 2) << 2));
    gSimDay->round = (SimRound * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[25] >> 2) << 2));
    gSimDay->pool = (SimPool * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[27] >> 2) << 2));
    gSimDay->enemy = (SimEnemy * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[26] >> 2) << 2));
    gSimDay->unkB5C = ((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[29] >> 2) << 2));
    gSimDay->level = (SimLevel * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSimDay->res) + ((((u32 * __ptr32 __uptr )(gSimDay->res))[30] >> 2) << 2));
    gSimDay->msgLine = -1;
    gSimDay->lastEvent = -1;
    gSimDay->menuText = 0;
    if (((QProgress * __ptr32 __uptr )gProgress)->sim.turn != 0 || Port_DragonLevel()) {
        s32 hp = Port_DragonLevel()? ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2] : BattleResult_GetPtr()->health[0];

        if (hp == 0) {
            hp = 1;
        }
        ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2] = hp;
        if(Port_DragonLevel()){
            extern void Port_DragonHistory(int*,int*);
            Port_DragonHistory(&gSimDay->lastEvent,&gSimDay->repeat);
        }
        gSimDay->day = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn % 10;
        if(!Port_DragonLevel())SimDay_PassWait(1);
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.wait != 0) {
            SimDay_SetButton(0, 3);
        } else {
            SimDay_SetButton(1, 3);
        }
        if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2] < 21) {
            SimDay_SetButton(0, 0);
            SimDay_SetButton(0, 1);
            gSimDay->cur[gSimDay->state] = 2;
        }
    }
    SimDay_ClipGoto(0, 0, "fl_on_start");
    SimDay_ListItems();
    gSimDay->bgm = gSimBgm[((QProgress * __ptr32 __uptr )gProgress)->sim.turn / 10];
    SimDay_PlayBgm();
}


void SimDay_Term(void) {
    s32 i;

    MsgWin_Term();
    Dialog_Term();
    for (i = 0; i < 7; i++) {
        Flash_Destroy(&gSimDay->flash[i]);
    }
    if (gSimDay->faceFile[0] != 0) {
        Heap_Free(gSimDay->faceFile[0]);
        gSimDay->faceFile[0] = 0;
    }
    if (gSimDay->faceFile[1] != 0) {
        Heap_Free(gSimDay->faceFile[1]);
        gSimDay->faceFile[1] = 0;
    }
    if (gSimDay->faceRes[0] != 0) {
        Heap_Free(gSimDay->faceRes[0]);
        gSimDay->faceRes[0] = 0;
    }
    if (gSimDay->faceRes[1] != 0) {
        Heap_Free(gSimDay->faceRes[1]);
        gSimDay->faceRes[1] = 0;
    }
    if (gSimDay->res != 0) {
        Heap_Free(gSimDay->res);
        gSimDay->res = 0;
    }
    if (gSimDay->pack != 0) {
        Heap_Free(gSimDay->pack);
        gSimDay->pack = 0;
    }
    if (gSimDay != 0) {
        Heap_Free(gSimDay);
        gSimDay = 0;
    }
}


void SimDay_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlashUv uvB;
    MFlashUv uvC;
    MFlash * __ptr32 __uptr flash;
    s32 i = 0;
    s32 n;
    s32 done;


    if (sPaozReady) {
        int state = gSimDay->state, action = -1;
        if (state == 3 || state == 4 || state == 2)
            action = gSimDay->event <= 2 ? gSimDay->event : gSimDay->event == 3 ? 4 : gSimDay->event == 4 ? 5 : 3;

        int face = -1, ev = gSimDay->event;
        if (action == 3 && ev >= 8 && ev <= 36 && gSimDay->unkB68[0] >= 4) {
            if (ev <= 12) face = 7;
            else if (ev <= 17) face = 6;
            else if (ev <= 22) face = 5;
            else if (ev <= 24) face = 8;
            else if (ev <= 28) face = 1;
            else if (ev == 29) face = 9;
            else if (ev == 32) face = 0;
            else if (ev == 33 || ev == 34) face = 4;
            else face = gSimDay->faceB == 2 || ev == 35 ? 2 : 3;
        }
        Port_SimPaozDraw(action,face,ev);
    } else

    Sprite_DrawPicture(gSimDay->bg, 0, 0, 0x80);
    flash = &gSimDay->flash[0];
    Flash_FindLabel(flash, 0, "mc_icon_timer", &ref);
    Flash_ClipSetFlags(flash, &ref, 0x400, 1);
    sprintf(name, "mc_turn_lamp%02d", 0);
    Flash_FindLabel(flash, "mc_icon_timer", name, &ref);
    Flash_FindLabel(flash, 0, "mc_chara_pt_plate", &ref);
    Flash_ClipSetFlags(flash, &ref, 0x400, 1);
    Num_DrawChild(flash, "mc_icon_timer", "mc_sim_time_num%02d", 0, 3, ((QProgress * __ptr32 __uptr )gProgress)->sim.turn + 1, 0x20, 0x20, 1, 0);
    Flash_FindLabel(flash, "mc_chara_pt_plate", "mc_gauge_green", &ref);
    Flash_ClipSetFlags(flash, &ref, 0x80, 1);
    Flash_FindLabel(flash, "mc_chara_pt_plate", "mc_gauge_red", &ref);
    Flash_ClipSetFlags(flash, &ref, 0x100, 1);
    Flash_ClipSetOffset(flash, &ref, (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2] - 100) * 0xc66666p-23f, 0);
    Num_DrawChild(flash, "mc_chara_pt_plate", "mc_status_num%02d", 0, 3, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2], 0x20, 0x20, 1,
                  0);

    if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0] >= 0) {
        for (i = 0; i < 2; i++) {
            sprintf(name, "mc_at_num%02d", i + 2);
            Flash_FindLabel(flash, "mc_at_plate", name, &ref);
            Flash_ClipSetTex(flash, &ref, 0);
        }
        Num_DrawChild(flash, "mc_at_plate", "mc_at_num%02d", 2, 2, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0], 0x20, 0x20, 1, 0);
    } else {
        for (i = 0; i < 2; i++) {
            sprintf(name, "mc_at_num%02d", i + 2);
            Flash_FindLabel(flash, "mc_at_plate", name, &ref);
            Flash_ClipSetTex(flash, &ref, 1);
        }
        Num_DrawChild(flash, "mc_at_plate", "mc_at_num%02d", 2, 2, -((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0], 0x20, 0x20, 1, 0);
    }
    Num_DrawChild(flash, "mc_at_plate", "mc_at_num%02d", 0, 2, gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level].max, 0x20, 0x20, 1,
                  0);

    if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1] >= 0) {
        for (i = 0; i < 2; i++) {
            sprintf(name, "mc_df_num%02d", i + 2);
            Flash_FindLabel(flash, "mc_df_plate", name, &ref);
            Flash_ClipSetTex(flash, &ref, 0);
        }
        Num_DrawChild(flash, "mc_df_plate", "mc_df_num%02d", 2, 2, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1], 0x20, 0x20, 1, 0);
    } else {
        for (i = 0; i < 2; i++) {
            sprintf(name, "mc_df_num%02d", i + 2);
            Flash_FindLabel(flash, "mc_df_plate", name, &ref);
            Flash_ClipSetTex(flash, &ref, 1);
        }
        Num_DrawChild(flash, "mc_df_plate", "mc_df_num%02d", 2, 2, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1], 0x20, 0x20, 1, 0);
    }
    Num_DrawChild(flash, "mc_df_plate", "mc_df_num%02d", 0, 2, gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level].max, 0x20, 0x20, 1,
                  0);
    Num_DrawChild(flash, "mc_point_plate", "mc_score_num%02d", 2, 7, ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3], 0x20, 0x20, 1,
                  0);

    flash = &gSimDay->flash[5];
    SimDay_SetMenuAlpha(gSimDay->menuText);
    for (i = 0; i < 3; i++) {
        uv.x0 = 0;
        uv.y0 = i << 5;
        uv.x1 = 0x200;
        uv.y1 = (i << 5) + 0x20;
        sprintf(name, "mc_menu_plate_%d", i + 1);
        Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (i == 1 && SimDay_CountItems() == 0) {
            Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
        }
        Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (i == 1 && SimDay_CountItems() == 0) {
            Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
        }
    }

    n = 0;
    for (i = 0; i < 3; i++) {
        s32 slot = (((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead + i) % 3;

        if (((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot] != -1) {
            sprintf(name, "mc_item_name_%d", n + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            TextBox_AttachLine(flash, &ref, 0, 0, ((QProgress * __ptr32 __uptr )gProgress)->sim.item[slot], &gSimDay->box[n]);
            n++;
        }
    }

    flash = &gSimDay->flash[1];
    switch (gSimDay->chg.stat) {
    case 0:
    case 1:
        for (i = 0; i < 3; i++) {
            sprintf(name, "mc_mark%02d", i);
            Flash_FindLabel(flash, 0, name, &ref);
            if (gSimDay->chg.mark == i) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_FindLabel(&gSimDay->flash[1], 0, name, &ref);
                Flash_ClipSetTex(&gSimDay->flash[1], &ref, gSimDay->chg.stat);
                Flash_FindLabel(&gSimDay->flash[1], name, "mc_pt_obj", &ref);
                Flash_ClipSetTex(&gSimDay->flash[1], &ref, gSimDay->chg.shown);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
        break;
    case 2:
        Flash_FindLabel(flash, 0, "mc_pt_up_down", &ref);
        Flash_ClipSetFlags(flash, &ref, 0x400, 1);
        Num_DrawChild(flash, "mc_pt_up_down", "mc_pt_num%02d", 0, 5, gSimDay->chg.shown, 0x20, 0x20, 0, 0);
        if (gSimDay->chg.shown < 0) {
            uvB.x0 = 0x20;
            uvB.y0 = 0;
            uvB.x1 = 0x40;
            uvB.y1 = 0x20;
            Flash_FindLabel(flash, "mc_pt_up_down", "mc_pt_yajirusi", &ref);
            Flash_ClipSetUv(flash, &ref, &uvB);
            uvB.x0 = 0x20;
            uvB.y0 = 0;
            uvB.x1 = 0x40;
            uvB.y1 = 0x20;
            Flash_FindLabel(flash, "mc_pt_up_down", "mc_plus_minus", &ref);
            Flash_ClipSetUv(flash, &ref, &uvB);
            gSimDay->tex1[7] = ((gSimDay->numRes)->tex + (0) * 0x40);
        } else {
            gSimDay->tex1[7] = ((gSimDay->numRes)->tex + (1) * 0x40);
        }
        break;
    case 3:
        Flash_FindLabel(flash, 0, "mc_score_up_down", &ref);
        Flash_ClipSetFlags(flash, &ref, 0x400, 1);
        Num_DrawChild(flash, "mc_score_up_down", "mc_score_num%02d", 0, 9, gSimDay->chg.shown * 100, 0x20, 0x20, 0, 0);
        if (gSimDay->chg.shown < 0) {
            uvC.x0 = 0x20;
            uvC.y0 = 0;
            uvC.x1 = 0x40;
            uvC.y1 = 0x20;
            Flash_FindLabel(flash, "mc_score_up_down", "mc_score_yajirusi", &ref);
            Flash_ClipSetUv(flash, &ref, &uvC);
            uvC.x0 = 0x20;
            uvC.y0 = 0;
            uvC.x1 = 0x40;
            uvC.y1 = 0x20;
            Flash_FindLabel(flash, "mc_score_up_down", "mc_score_plus_minus", &ref);
            Flash_ClipSetUv(flash, &ref, &uvC);
            gSimDay->tex1[7] = ((gSimDay->numRes)->tex + (0) * 0x40);
        } else {
            gSimDay->tex1[7] = ((gSimDay->numRes)->tex + (1) * 0x40);
        }
        break;
    }
    if (gSimDay->state == 10) {
        Num_Draw(&gSimDay->flash[6], "mc_round_num%02d", 0, 2, ((QProgress * __ptr32 __uptr )gProgress)->sim.turn / 10 + 1, 0x40,
                 0x40, 1);
    }

    done = 0;
    for (i = 0; i < 7; i++) {

        if (sPaozReady && i == 0) continue;


        if (sPaozReady && i == 1 && sChangeLine >= 87 &&
            sChangeLine == gSimDay->msgLine && gSimDay->state == 4) continue;
        if (sPaozReady && i == 6 &&
            (gSimDay->state == 10 || gSimDay->state == 11)) continue;
        if (sPaozReady && i == 5 &&
            (gSimDay->state == 6 || gSimDay->state == 7)) continue;

        Flash_Draw(&gSimDay->flash[i]);
        if (i == 4 && !done) {
            done = 1;

            if (!sPaozReady ||
                (gSimDay->msgLine >= 0 && (gSimDay->msgLine < 80 || gSimDay->msgLine > 215)))

            MsgWin_Draw(0, 0, gSimDay->msgLine);
        }
    }

    Dialog_Draw(sPaozReady && gSimDay->state == 8 ? -1 : 1);



}





void SimDay_Update(void) {
    s32 i;
    s32 stat;

    if (((QProgress * __ptr32 __uptr )gProgress)->flags & 0x100) {
        return;
    }
    if (gSimDay->timer > 0) {
        gSimDay->timer--;
    }
    if (gSimDay->flash[0].trig & 0x20) {
        SimDay_Cmd(4);
    }
    if (gSimDay->flash[0].trig & 1) {
        switch (gSimDay->state) {
        case 0:

            if (((QProgress * __ptr32 __uptr )gProgress)->sim.wait == 30) {
                SimDay_SetButton(0, 3);
            }
            int previousTurn=((QProgress * __ptr32 __uptr )gProgress)->sim.turn;
            if (gSimDay->flags & 0x100) {
                gSimDay->flags &= ~0x100;
            } else if (gSimDay->flags & 0x200) {

                gSimDay->flags &= ~0x200;
                if (gSimDay->day >= 5) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.turn = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn - gSimDay->day + 9;
                } else {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.turn += 5;
                }
                SimDay_PassWait(5);
            } else {
                ((QProgress * __ptr32 __uptr )gProgress)->sim.turn++;
                SimDay_PassWait(1);
            }
            if(Port_DragonLevel() && previousTurn!=((QProgress * __ptr32 __uptr )gProgress)->sim.turn){
                extern void Port_DragonDay(void*,void*,int,int);
                Port_DragonTrain(gSimDay->event,((QProgress * __ptr32 __uptr )gProgress)->sim.stat);
                Port_DragonDay(&((QProgress * __ptr32 __uptr )gProgress)->member,&((QProgress * __ptr32 __uptr )gProgress)->sim,gSimDay->lastEvent,gSimDay->repeat);
            }
            gSimDay->day = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn % 10;
            SimDay_Cmd(8);
            SimDay_Cmd(12);
            SimDay_SetFaceA(0);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
            for (i = 0; i < 3; i++) {
                gSimDay->rank[i] = SimDay_GetTrainRank(i);
            }
            break;
        case 3:
            SimDay_SetFaceA(gSimDay->faceA);
            SimDay_SetFaceB(gSimDay->faceB);
            break;
        case 5:
            SimDay_SetFaceA(12);
            SimDay_Cmd(10);
            gSimDay->msgLine = 0x58;
            break;
        }
        Snd_PlaySe(2, 0x12);
    }
    if (gSimDay->flash[0].trig & 4) {
        gSimDay->flags &= ~0x40;
    }
    if (gSimDay->flash[0].trig & 8) {
        SimDay_Cmd(9);
    }
    if (gSimDay->flash[0].trig & 2) {
        SimDay_Cmd(11);
    }
    if (gSimDay->flash[1].trig & 2) {
        switch (gSimDay->chg.stat) {
        case 0:
        case 1:

            SimDay_Cmd(0x1C);
            ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[gSimDay->chg.stat] += gSimDay->chg.shown - 2;
            if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[gSimDay->chg.stat] < 0) {
                ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[gSimDay->chg.stat] = 0;
            }
            if (gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level].max < ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[gSimDay->chg.stat]) {
                ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[gSimDay->chg.stat] = gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level].max;
            }
            if (gSimDay->chg.shown - 2 < 0) {
                Snd_PlaySe(2, 0x25);
            } else {
                Snd_PlaySe(2, 0x24);
            }
            break;
        case 2:
            if (gSimDay->chg.delta[2] < 0) {
                Snd_PlaySe(2, 0x1B);
            } else {
                Snd_PlaySe(2, 0x1A);
            }
            gSimDay->chg.applying = 1;
            break;
        case 3:
            Snd_PlaySe(2, 0x1C);
            gSimDay->chg.applying = 1;
            break;
        }
    }
    if (gSimDay->flash[1].trig & 1) {
        if (SimDay_NextChange() == -1) {
            gSimDay->state = 3;
        } else {
            SimDay_Cmd(0x1A);
        }
    }
    if (gSimDay->flash[1].trig & 4) {
        gSimDay->state = 3;
    }
    if (gSimDay->flash[1].trig & 8) {

        gSimDay->chg.mask &= ~0x10;
        SimDay_Cmd(0);
        if (gSimDay->flags & 0x400) {
            if (gSimDay->levelUp) {
                gSimDay->state = 0;
                gSimDay->levelUp = 0;
                gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
            } else {
                gSimDay->state = 3;
            }
            gSimDay->flags &= ~0x400;
        }
    }
    if (gSimDay->flash[5].trig & 1) {
        if (gSimDay->state == 6) {
            gSimDay->menuText = 0;
        } else {
            gSimDay->menuText = 1;
        }
    }
    if (gSimDay->flash[5].flags & 8) {

        if (gSimDay->cur[gSimDay->state] == 2) {
            gSimDay->state = 8;
            Dialog_SetChoices(1);
            Dialog_SetCursor(1);
            Dialog_Start(0);
        } else {
            gSimDay->state = gSimDay->prevState;
            gSimDay->flags &= ~0x2000;
        }
    }
    if (gSimDay->chg.applying) {

        stat = gSimDay->chg.stat;
        if (gSimDay->chg.delta[stat] > 0) {
            switch (stat) {
            case 2:
                if (gSimDay->chg.delta[stat] >= 2) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat]++;
                    gSimDay->chg.delta[stat]--;
                } else {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] += gSimDay->chg.delta[stat];
                    gSimDay->chg.delta[stat] = 0;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] > 100) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] = 100;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] > 20) {

                    if (((QProgress * __ptr32 __uptr )gProgress)->sim.off & 1) {
                        SimDay_SetButton(1, 0);
                    }
                    if (((QProgress * __ptr32 __uptr )gProgress)->sim.off & 2) {
                        SimDay_SetButton(1, 1);
                    }
                    if ((u32)gSimDay->cur[0] < 2) {
                        SimDay_ClipGoto(0, 0, "fl_on_start");
                    }
                }
                break;
            case 3:
                if (gSimDay->chg.delta[stat] >= 8) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] += 7;
                    gSimDay->chg.delta[stat] -= 7;
                } else {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] += gSimDay->chg.delta[stat];
                    gSimDay->chg.delta[stat] = 0;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] > 0xFFFF) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] = 0xFFFF;
                }
                break;
            }
            if (stat == 3) {
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.level < 6) {
                    if (gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level + 1].need < ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3]) {
                        SimDay_Cmd(0x21);
                    }
                }
            }
        } else if (gSimDay->chg.delta[stat] < 0) {
            switch (stat) {
            case 2:
                if (gSimDay->chg.delta[stat] < -1) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat]--;
                    gSimDay->chg.delta[stat]++;
                } else {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] += gSimDay->chg.delta[stat];
                    gSimDay->chg.delta[stat] = 0;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] <= 0) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] = 1;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] < 20) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] = 20;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] < 21) {

                    s32 moved = 0;

                    if (!(((QProgress * __ptr32 __uptr )gProgress)->sim.off & 1)) {
                        SimDay_SetButton(0, 0);
                        moved = 1;
                    }
                    if (!(((QProgress * __ptr32 __uptr )gProgress)->sim.off & 2)) {
                        SimDay_SetButton(0, 1);
                        moved = 1;
                    }
                    if (moved) {
                        gSimDay->cur[0] = 2;
                        SimDay_ClipGoto(0, 0, "fl_on_start");
                    }
                }
                break;
            case 3:
                if (gSimDay->chg.delta[stat] < -7) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] -= 7;
                    gSimDay->chg.delta[stat] += 7;
                } else {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] += gSimDay->chg.delta[stat];
                    gSimDay->chg.delta[stat] = 0;
                }
                if (((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] < 0) {
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[stat] = 0;
                }
                break;
            }
        }
        if (gSimDay->chg.delta[stat] == 0 && !(gSimDay->chg.mask & 0x10)) {
            switch (stat) {
            case 2:
                SimDay_Cmd(0x1E);
                break;
            case 3:
                SimDay_Cmd(0x20);
                break;
            }
            gSimDay->chg.applying = 0;
        }
    }

    for (i = 0; i < 7; i++) {
        if (!(gSimDay->flags & 0x2000) || i == 5) {
            Flash_Advance(&gSimDay->flash[i]);
        }
    }
}
# 1724 "/tmp/bt3/src/menu/menu_q_b.c"
void SimDay_UpdateTalk(void) {
    if (gSimDay->talk[0] == 0) {
        return;
    }
    if (gProgress->flags & 0x100) {
        return;
    }
    if (gPad[0].gamePressed & 0x200) {
        gSimDay->talk[0]++;
        Snd_PlaySe(1, 1);
    } else if (gPad[0].gamePressed & 0x400) {
        gSimDay->talk[0]++;
        Snd_PlaySe(1, 2);
    } else if (gSimDay->msgLine != -1 && Voice_GetStat(0) != 5 && gSimDay->talk[0] == gSimDay->talk[1]) {
        return;
    }
    switch (gSimDay->talk[0]) {
    case 1:
        gSimDay->msgLine = 0x19;
        break;
    case 2:
        gSimDay->msgLine = 0x1A;
        break;
    case 3:
        gSimDay->msgLine = 0x1B;
        break;
    case 4:
        gSimDay->msgLine = 0x1C;
        break;
    case 5:
        gSimDay->msgLine = 0x1D;
        break;
    }
    Voice_PlayWithSubtitle(0, 0x8765, gSimDay->msgLine);
    gSimDay->talk[0] = 0;
    gSimDay->msgLine = -1;
    gSimDay->talk[1] = gSimDay->talk[0];
}







void SimDay_Input(s32 *result) {
    s32 ok = gPad[0].gamePressed & 0x200;
    s32 cancel = gPad[0].gamePressed & 0x400;
    s32 up = gPad[0].gameRepeat & 8;
    s32 down = gPad[0].gameRepeat & 4;
    s32 start = gPad[0].gamePressed & 0x1000;

    if (!(gSimDay->flash[0].flags & 2)) {
        return;
    }
    if (gSimDay->state == 6 || gSimDay->state == 7) {
        if (!(gSimDay->flash[5].flags & 2)) {
            return;
        }
    }
    if (gSimDay->flags & 0x40) {
        return;
    }
    if (!(gSimDay->flags & 4)) {
        SimDay_RefreshBoard();
        gSimDay->flags |= 4;
    }
    if (gSimDay->state == 0) {
        if (start) {
            SimDay_Cmd(0x14);
            return;
        }
    }
    switch (gSimDay->state) {
    case 0:
        if (up) {
            SimDay_ClipGoto(0, 0, "fl_off_start");
            do {
                gSimDay->cur[gSimDay->state]--;
                if (gSimDay->cur[gSimDay->state] < 0) {
                    gSimDay->cur[gSimDay->state] = 3;
                }
            } while ((((QProgress * __ptr32 __uptr )gProgress)->sim.off >> gSimDay->cur[gSimDay->state]) & 1);
            SimDay_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
        } else if (down) {
            SimDay_ClipGoto(0, 0, "fl_off_start");
            do {
                gSimDay->cur[gSimDay->state]++;
                if (gSimDay->cur[gSimDay->state] >= 4) {
                    gSimDay->cur[gSimDay->state] = 0;
                }
            } while ((((QProgress * __ptr32 __uptr )gProgress)->sim.off >> gSimDay->cur[gSimDay->state]) & 1);
            SimDay_ClipGoto(0, 0, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
        } else if (ok) {
            if (gSimDay->cur[gSimDay->state] != 0) {
                switch (gSimDay->cur[gSimDay->state]) {
                case 1:
                    SimDay_PickEvent(0);
                    break;
                case 2:
                    SimDay_PickEvent(0);
                    break;
                case 3:
                    ((QProgress * __ptr32 __uptr )gProgress)->sim.wait = 0x1E;
                    SimDay_PickEvent(0);
                    gSimDay->cur[gSimDay->state] = 0;
                    SimDay_ClipGoto(0, 0, "fl_on_start");
                    break;
                }
                SimDay_Cmd(0xD);
                gSimDay->state = 3;
            } else {
                gSimDay->state = 1;
                SimDay_Cmd(0xE);
                gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x54;
            }
            Snd_PlaySe(1, 1);
        }
        break;
    case 1:
        if (up) {
            SimDay_ClipGoto(0, 1, "fl_off_start");
            if (--gSimDay->cur[gSimDay->state] < 0) {
                gSimDay->cur[gSimDay->state] = 2;
            }
            SimDay_ClipGoto(0, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x54;
        } else if (down) {
            SimDay_ClipGoto(0, 1, "fl_off_start");
            if (++gSimDay->cur[gSimDay->state] >= 3) {
                gSimDay->cur[gSimDay->state] = 0;
            }
            SimDay_ClipGoto(0, 1, "fl_on_start");
            Snd_PlaySe(1, 0);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x54;
        } else if (ok) {
            gSimDay->state = 3;
            SimDay_Cmd(0xF);
            SimDay_PickEvent(1);
            Snd_PlaySe(1, 1);
        } else if (cancel) {
            SimDay_Cmd(0x10);
            Snd_PlaySe(1, 2);
            gSimDay->msgLine = gSimDay->cur[gSimDay->state] + 0x50;
        }
        break;
    case 6:
        if (up) {
            SimDay_ClipGoto(5, 6, "fl_off_start");
            if (--gSimDay->cur[gSimDay->state] < 0) {
                gSimDay->cur[gSimDay->state] = 2;
            }
            if (gSimDay->cur[gSimDay->state] == 1 && !SimDay_CountItems()) {
                gSimDay->cur[gSimDay->state]--;
            }
            SimDay_ClipGoto(5, 6, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (down) {
            SimDay_ClipGoto(5, 6, "fl_off_start");
            if (++gSimDay->cur[gSimDay->state] >= 3) {
                gSimDay->cur[gSimDay->state] = 0;
            }
            if (gSimDay->cur[gSimDay->state] == 1 && !SimDay_CountItems()) {
                gSimDay->cur[gSimDay->state]++;
            }
            SimDay_ClipGoto(5, 6, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (ok) {
            s32 row = gSimDay->cur[gSimDay->state];

            if (row == 1) {
                if (SimDay_CountItems()) {
                    SimDay_Cmd(0x16);
                    gSimDay->state = 7;
                    gSimDay->menuText = row;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
            } else {
                SimDay_Cmd(0x15);
                Snd_PlaySe(1, 1);
            }
        } else if (start) {
            gSimDay->cur[gSimDay->state] = 0;
            SimDay_Cmd(0x15);
        }
        break;
    case 7:
        if (ok) {
            gSimDay->menuText = 0;
            SimDay_Cmd(0x17);
            gSimDay->state = 6;
        }
        break;
    case 8: {
        s32 answer;

        Dialog_SetMsg(0xE);
        answer = Dialog_Input(0);
        if (answer > 0) {
            gSimDay->state = 12;
            Dialog_SetChoices(0);
            Dialog_Start(1);
        } else if (answer < 0) {
            gSimDay->state = 9;
            Dialog_SetChoices(0);
            Dialog_Start(1);
        }
        break;
    }
    case 9:
        if (Dialog_IsClosed()) {
            SimDay_Cmd(0x14);
        }
        break;
    case 2:
        if (up) {
            SimDay_ClipGoto(0, 2, "fl_off_start");
            if (--gSimDay->cur[gSimDay->state] < 0) {
                gSimDay->cur[gSimDay->state] = 1;
            }
            SimDay_ClipGoto(0, 2, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (down) {
            SimDay_ClipGoto(0, 2, "fl_off_start");
            if (++gSimDay->cur[gSimDay->state] >= 2) {
                gSimDay->cur[gSimDay->state] = 0;
            }
            SimDay_ClipGoto(0, 2, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (ok) {
            if (gSimDay->cur[gSimDay->state] == 0) {
                gSimDay->unkB8C = 1;
            } else {
                gSimDay->unkB8C = 0;
            }
            SimDay_Cmd(0x12);
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        if (gSimDay->flags & 0x80) {
            if (ok) {
                gSimDay->flags &= ~0x80;
                Snd_PlaySe(1, 1);
            }
        } else if (SimEvent_Run(gSimDay, gSimDay->event)) {
            if (gSimDay->day == 10 - 1) {
                gSimDay->state = 5;
                SimDay_SetupBattle();
                gSimDay->loadState = 1;
            } else {
                gSimDay->state = 0;
            }
            SimDay_ListItems();
            SimDay_Cmd(5);
        }
        break;
    case 5:
        if (!(gSimDay->flags & 0x10)) {
            return;
        }
        if (ok) {
            Flash_Play(&gSimDay->flash[6], 1);
            Snd_PlaySe(2, 0x14);
            gSimDay->state = 10;
            Snd_PlaySe(1, 1);
            if (((QProgress * __ptr32 __uptr )gProgress)->sim.turn == 0x45) {
                gSimDay->talk[0] = 5;
            } else if (((QProgress * __ptr32 __uptr )gProgress)->member.chara == 0x66) {
                gSimDay->talk[0] = 4;
            } else {
                gSimDay->talk[0] = Rand_Range(3) + 1;
            }
        }
        break;
    case 10:
        gSimDay->state = 11;
        gSimDay->wait = 300;
        break;
    case 11:
        gSimDay->wait--;
        if (ok || gSimDay->wait == 0) {
            Bgm_FadeOutStep();
            Voice_StopWithLip();
            gSimDay->flags |= 1;
            gSimDay->flags |= 2;
            gSimDay->timer = 15;
            if (ok) {
                Snd_PlaySe(1, 1);
            }
        }
        break;
    case 12:
        ColorFade_StartOut(0, 0, 0, 0x14);
        *result = 0;
        break;
    }
}


void SimDay_ClipGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[0x40];
    MFlash * __ptr32 __uptr flash = &gSimDay->flash[movie];

    switch (kind) {
    case 0:
        sprintf(name, "mc_sim_botan%02d", gSimDay->cur[0]);
        break;
    case 6:
        sprintf(name, "mc_menu_plate_%d", gSimDay->cur[6] + 1);
        break;
    case 1:
        sprintf(name, "mc_sim_botan%02d", gSimDay->cur[1] + 6);
        break;
    case 2:
        sprintf(name, "mc_sim_botan%02d", gSimDay->cur[2] + 4);
        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void SimDay_UpdateFaceLoad(void) {
    s32 chara[2] = { 0 };
    MTexRes * __ptr32 __uptr res;

    switch (gSimDay->loadState) {
    case 1:
        gSimDay->tex6[14] = 0;
        gSimDay->tex6[13] = 0;
        chara[0] = ((QProgress * __ptr32 __uptr )gProgress)->member.chara;
        chara[1] = gSimDay->enemyChara;
        File_CancelRequests();
        ({ __auto_type __r2l11 = (gSimDay->faceFile[0]); __auto_type __r2l12 = (Port_Beta8PortraitResolve((chara[0]),(((QProgress * __ptr32 __uptr )gProgress)->member.color),((chara[0]<=160?chara[0]:0)+0x2F9))); File_Request(__r2l12, __r2l11, 0x16800); });
        ({ __auto_type __r2l13 = (gSimDay->faceFile[1]); __auto_type __r2l14 = (Port_Beta8PortraitResolve((chara[1]),(0),((chara[1]<=160?chara[1]:0)+0x2F9))); File_Request(__r2l14, __r2l13, 0x16800); });
        gSimDay->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gSimDay->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gSimDay->faceFile[0], gSimDay->faceRes[0], 0);
        Sprite_Unpack(gSimDay->faceFile[1], gSimDay->faceRes[1], 0);
        res = gSimDay->faceRes[0];
        Res_RelocateOffsets(&res, res, res);
        gSimDay->tex6[14] = res->tex;
        res = gSimDay->faceRes[1];
        Res_RelocateOffsets(&res, res, res);
        gSimDay->tex6[13] = res->tex;
        gSimDay->flags |= 0x10;
        gSimDay->loadState = 0;
        break;
    }
}






static void SimDay_PublishBoard(void) {
    SimDragonView view = {0};
    const s32 state = gSimDay->state;
    if (sPaozReady && (state == 0 || state == 1) &&
        (gSimDay->flags & 4) &&
        !(gSimDay->flags & (0x40 | 2 | 0x400)) &&
        !gSimDay->talk[0] && ColorFade_IsInDone() && !ColorFade_IsFadingOut() &&
        (gSimDay->flash[0].flags & 2)) {
        view.screen = state == 1 ? SIM_DRAGON_TRAINING : SIM_DRAGON_BOARD;
        view.selected = gSimDay->cur[state];
        view.disabled = ((QProgress * __ptr32 __uptr )gProgress)->sim.off;
        view.fighter = ((QProgress * __ptr32 __uptr )gProgress)->member.chara;
        view.costume = ((QProgress * __ptr32 __uptr )gProgress)->member.color;
        view.round = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn / 10 + 1;
        view.day = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn % 10 + 1;
        view.daysPerRound = 10;
        view.limit = gSimDay->level[((QProgress * __ptr32 __uptr )gProgress)->sim.level].max;
        view.health = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[2];
        view.attack = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[0];
        view.defense = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[1];
        view.points = ((QProgress * __ptr32 __uptr )gProgress)->sim.stat[3] * 100;
        view.items = SimDay_CountItems();
        if (view.screen == SIM_DRAGON_TRAINING && gSimDay->unkB5C &&
            view.selected >= 0 && view.selected < 3) {
            const SimTrainTbl * __ptr32 __uptr training = gSimDay->unkB5C;
            const s32 * __ptr32 __uptr change = training[view.selected].hp;
            view.healthPreview = 1;
            view.minHealthChange = change[0];
            view.maxHealthChange = change[0];
            for (s32 outcome = 1; outcome < 6; ++outcome) {
                if (change[outcome] < view.minHealthChange) view.minHealthChange = change[outcome];
                if (change[outcome] > view.maxHealthChange) view.maxHealthChange = change[outcome];
            }
        }
    }
    if (sPaozReady && !view.screen && gSimDay->msgLine >= 87 && gSimDay->msgLine <= 215 &&
        (state == 3 || state == 4 || state == 2 ||
         state == 5 || state == 0)) {
        view.screen = SIM_DRAGON_EVENT;
        view.line = gSimDay->msgLine;
        if (state == 4 && sChangeLine == view.line) {
            view.changeKind = sChangeKind;
            view.changeAmount = sChangeAmount;
        }
        view.hasFace = !!(gSimDay->flags & 0x20);
        view.face = gSimDay->faceB;
        view.guest3d = Port_SimGuestVisible();
        view.levelUp = !!(gSimDay->flags & 0x400);
        view.waitKey = !!(gSimDay->flags & 0x80);
        view.choice = state == 2 ? 1 + gSimDay->cur[state] : 0;
        mission100_line(view.message,sizeof(view.message),gSimDay->msgText,view.line);
    }
    if (sPaozReady && (state == 6 || state == 7)) {
        view.screen = state == 6 ? SIM_DRAGON_MENU : SIM_DRAGON_ITEMS;
        view.selected = gSimDay->cur[6];
        for (int i = 0; i < 3; ++i) {
            int id = ((QProgress * __ptr32 __uptr )gProgress)->sim.item[(((QProgress * __ptr32 __uptr )gProgress)->sim.itemHead+i)%3];
            if (id >= 0 && view.items < 3) {
                mission100_line(view.carried[view.items], sizeof(view.carried[0]), gSimDay->text, id);
                view.items++;
            }
        }
    }
    if (sPaozReady && state == 8) {
        view.screen = SIM_DRAGON_CONFIRM;
        view.choice = 1 + Port_SimDialogCursor();
    }
    if (sPaozReady && (state == 10 || state == 11)) {
        view.screen = SIM_DRAGON_ROUND;
        view.round = ((QProgress * __ptr32 __uptr )gProgress)->sim.turn / 10 + 1;
        view.opponent = gSimDay->enemyChara;
        view.fighter = ((QProgress * __ptr32 __uptr )gProgress)->member.chara;
    }
    if(Port_DragonLevel()){
        view.campaign=1;view.opponent=Port_DragonOpponent();view.round=Port_DragonLevel();view.day=gSimDay->day+1;view.daysPerRound=10;
    }
    Port_SimDragonPublish(&view);
}


s32 SimDay_Run(s32 section) {
    s32 result = 1;


    Port_DragonEnter(&((QProgress * __ptr32 __uptr )gProgress)->member,&((QProgress * __ptr32 __uptr )gProgress)->sim);
    sPaozReady = Port_SimPaozBegin(((QProgress * __ptr32 __uptr )gProgress)->member.chara,((QProgress * __ptr32 __uptr )gProgress)->member.color);

    SimDay_Init(section);

    sChangeLine = -1;

    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        SimDay_UpdateFaceLoad();
        SimDay_Update();
        SimDay_UpdateTalk();
        SimDay_Draw();

        SimDay_PublishBoard();

        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (ColorFade_IsInDone()) {
            if (!(gSimDay->flags & 8) && (gSimDay->flash[0].flags & 2)) {
                gSimDay->flags |= 8;
            }
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            Voice_FadeOutStep(0);
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if (gSimDay->loadState != 0) {
                continue;
            }
            break;
        }
        if (gSimDay->flags & 2) {
            if (gSimDay->timer == 0) {
                ColorFade_StartOut(0, 0, 0, 0x14);
            }
        } else if (gSimDay->talk[0] == 0) {
            SimDay_Input(&result);
        }
    }

    Port_SimDragonPublish(0);

    ((QProgress * __ptr32 __uptr )gProgress)->sim.off = 0;
    SimDay_Term();

    if (sPaozReady) Port_SimPaozEnd();
    sPaozReady = 0;

    Dma_ResetBuffers();
    return result;
}
