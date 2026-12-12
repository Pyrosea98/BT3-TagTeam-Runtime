# 1 "/src/src/menu/menu_u_g.c"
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
# 1 "/src/src/menu/menu_u_g.c" 2

# 1 "port/include/mod_select.h" 1
# 14 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[302],formDisabled[7];
 int roster[302];
 int forms[7];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
} MsView;
typedef struct MsStageView {int active,music,cursor,count,bgmCursor,bgmCount,preview;int stages[192],songs[160];} MsStageView;
void Port_ModernStagePublish(const MsStageView *view);
int Port_ModernStageActive(void);
void Port_ModSelectPublish(const MsView *view);
int Port_ModSelectActive(void);
int Port_ModSelectRun(void);
int Port_ModSelectTournamentRun(MsPick *out,int count);
void Port_ModSelectClear(void);
void Port_ModSelectPlayers(int n);
int Port_ModSelectPlayerCount(void);
int Port_ModSelectCommit(const MsView *view);
int Port_ModSelectPlan(MsPick *out,int actor);
int Port_ModSelectPlanCount(void);
int Port_ModSelectMulti(void);
void Port_ModSelectResult(int team);
int Port_ModSelectWinnerPad(void);
int Port_ModSelectWinningTeam(void);
int Port_ModSelectPlayerWin(void);
int Port_ModSelectItems(int actor,unsigned short *out);
int Port_ModSelectEnabled(void);
int Port_ModSelectCostumeOk(int chara,int costume);




static int MS_Size(int size){return size<1?1:size>9?9:size;}

static int MS_Resize(MsView *v,int side,int delta){
 int a=v->a,b=v->total-v->a;
 if(side==0)a+=delta;else b+=delta;
 if(a<1||b<1||a+b>10)return 0;
 v->a=a;v->total=a+b;return 1;
}
static int MS_Teams(const MsView*v){return v->mode==4?1:v->mode==2?v->total:v->team_count>2?v->team_count:2;}
static int MS_Count(const MsView*v,int team){int i,n=0;for(i=0;i<v->total;i++)if((v->mode==2?i:v->team_count>2?v->pick[i].team:(i<v->a?0:1))==team)n++;return n;}

static int MS_Layout(MsView*v,const int*sizes,int count){int t,j,i=0,total=0;if(count<2||count>10)return 0;for(t=0;t<count;t++){if(sizes[t]<1)return 0;total+=sizes[t];}if(total>10)return 0;v->team_count=count;v->total=total;v->a=sizes[0];for(t=0;t<count;t++)for(j=0;j<sizes[t];j++)v->pick[i++].team=t;return 1;}
static int MS_Edit(MsView*v,int row,int delta){int sizes[10],n=MS_Teams(v),i,best=0,total=v->total;for(i=0;i<n;i++)sizes[i]=MS_Count(v,i);if(row==0){if(delta>0){if(n==10)return 0;if(total==10){for(i=1;i<n;i++)if(sizes[i]>sizes[best])best=i;if(sizes[best]<=1)return 0;sizes[best]--;}sizes[n++]=1;}else{if(n<=2)return 0;n--;for(i=0;i<4;i++)if(v->human_team[i]>=n)v->human_team[i]=n-1;}}else{if(row<1||row>n||sizes[row-1]+delta<1||total+delta>10)return 0;sizes[row-1]+=delta;}return MS_Layout(v,sizes,n);}
static int MS_Side(const MsView *s,int slot){return s->mode==4?0:s->mode==2?slot:s->team_count>2?s->pick[slot].team:(slot<s->a?0:1);}
static int MS_RootSlot(const MsView *s,int actor){
 if(actor<0||actor>=s->total)return -1;
 if(s->mode==2)return actor;
 if(actor==0)return 0;
 if(actor==1)return s->a;
 return actor-1<s->a?actor-1:actor;
}
static int MS_Valid(const MsView *s){
 int i,j;unsigned seen=0;if(!s||s->mode<1||s->mode>3||s->total<2||s->total>16||s->a<1||s->a>=s->total)return 0;
 if(s->team_count>16||s->team_count==1||s->team_count<0)return 0;
 if(s->team_count>2&&(s->pick[0].team!=0||s->pick[s->a].team!=1))return 0;
 for(i=0;i<s->total;i++){
  if(s->team_count>2&&((i<s->a?s->pick[i].team!=0:s->pick[i].team==0)||(i&&s->pick[i].team<s->pick[i-1].team)))return 0;
  if(s->pick[i].team<0||s->pick[i].team>=(s->team_count>2?s->team_count:s->mode==2?s->total:2))return 0;
  seen|=1u<<s->pick[i].team;
  if(s->pick[i].chara<0||s->pick[i].chara>=330||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=330||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 3 "/src/src/menu/menu_u_g.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/src/src/menu/menu_u_g.c" 2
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
# 6 "/src/src/menu/menu_u_g.c" 2


UEvoZ * __ptr32 __uptr gEvoZ = 0;
# 18 "/src/src/menu/menu_u_g.c"
void EvoZ_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gEvoZ = Heap_Alloc(sizeof(UEvoZ), 0x20, 0, 2);
    memset(gEvoZ, 0, sizeof(UEvoZ));
    EvoZ_Load(gEvoZ, section);
    ChrGrid_Build(&gEvoZ->cellCount, gEvoZ->cells, &gEvoZ->gridCount, gEvoZ->grid, 0, 0);
    gEvoZ->gridCount = gEvoZ->cellCount;
    gEvoZ->grid = gEvoZ->cells;
    gEvoZ->rows = gEvoZ->gridCount / 7;
    if (gEvoZ->gridCount % 7 != 0) {
        gEvoZ->rows++;
    }
    gEvoZ->faceFile = Heap_Alloc(0x20800, 0x40, 0, 2);
    gEvoZ->faceRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    gEvoZ->side = &gEvoZ->sideRec;
    gEvoZ->side->pick = ((UProgress * __ptr32 __uptr )gProgress)->pick;
    if (!ChrGrid_IsSelectable(gEvoZ->grid, gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7)) {
        memset(gEvoZ->side, 0, sizeof(UPick));
        gEvoZ->side->pick.col = 0;
        ((UProgress * __ptr32 __uptr )gProgress)->pick = gEvoZ->side->pick;
    }
    gEvoZ->faceState = 4;
    EvoZ_SetRowChips(gEvoZ);
    gEvoZ->side->chara = gEvoZ->side->chip[gEvoZ->side->pick.col];
    EvoZ_RefreshStatus(gEvoZ);
    for (i = 0; i < 350; i++) {
        if (!(gEvoZ->items[i].flags & 5) && gEvoZ->items[i].type < 3 && (gEvoZ->items[i].flags & 0x40)) {
            if (gEvoZ->items[i].type != 2) {
                gEvoZ->list.ids[0][gEvoZ->list.count[0]] = i;
                gEvoZ->list.count[0]++;
            }
            gEvoZ->list.ids[gEvoZ->items[i].type + 1][gEvoZ->list.count[gEvoZ->items[i].type + 1]] = i;
            gEvoZ->list.count[gEvoZ->items[i].type + 1]++;
        }
    }
    gEvoZ->list.rows = 6;
    gEvoZ->list.rowsF = 0xc51eb8p-21f;
    for (i = 0; i < 4; i++) {
        gEvoZ->list.cur[i] = 0;
        gEvoZ->list.top[i] = gEvoZ->list.cur[i];
        gEvoZ->list.bottom[i] = gEvoZ->list.cur[i] + gEvoZ->list.rows - 1;
    }
    ({ __auto_type __r2l1 = (gEvoZ->faceFile); __auto_type __r2l2 = (Port_Beta8PortraitResolve((gEvoZ->side->chara),(0),((gEvoZ->side->chara<=160?gEvoZ->side->chara:0)+0x2F9))); File_LoadSync(__r2l2, __r2l1, 0x20800); });
    Sprite_Unpack(gEvoZ->faceFile, gEvoZ->faceRes, 0);
    res = gEvoZ->faceRes;
    Res_RelocateOffsets(&res, res, res);
    gEvoZ->tex0[42] = res->tex;
    gEvoZ->side->flags |= 2;
    for (i = 0; i < 18; i++) {
        MTextBox * __ptr32 __uptr box = &gEvoZ->box[i];

        if (i <= 0) {
            TextBox_Init(box, gEvoZ->text[0], 1);
        } else if (i < 2) {
            TextBox_Init(box, gEvoZ->text[1], 3);
        } else if (i < 3) {
            TextBox_Init(box, gEvoZ->text[2], 6);
            TextBox_SetUnk80(box, 1);
        } else if (i < 10) {
            TextBox_Init(box, gEvoZ->text[2], 6);
            TextBox_SetUnk80(box, 1);
            TextBox_SetRect(box, 0, 0x200, 0xC6, 0x198);
        } else {
            TextBox_Init(box, gEvoZ->text[2], 6);
            TextBox_SetUnk80(box, 1);
        }
    }
}


void EvoZ_Term(void) {
    s32 i;

    PassWin_Term();
    Dialog_Term();
    ItemHelp_Term();
    for (i = 0; i < 3; i++) {
        Flash_Destroy(&gEvoZ->flash[i]);
    }
    if (gEvoZ->chipRes != 0) {
        Heap_Free(gEvoZ->chipRes);
        gEvoZ->chipRes = 0;
    }
    if (gEvoZ->chipFile != 0) {
        Heap_Free(gEvoZ->chipFile);
        gEvoZ->chipFile = 0;
    }
    if (gEvoZ->faceRes != 0) {
        Heap_Free(gEvoZ->faceRes);
        gEvoZ->faceRes = 0;
    }
    if (gEvoZ->faceFile != 0) {
        Heap_Free(gEvoZ->faceFile);
        gEvoZ->faceFile = 0;
    }
    if (gEvoZ->res != 0) {
        Heap_Free(gEvoZ->res);
        gEvoZ->res = 0;
    }
    if (gEvoZ != 0) {
        Heap_Free(gEvoZ);
        gEvoZ = 0;
    }
}


void EvoZ_Draw(void) {
    s32 i;

    Sprite_DrawPicture(gEvoZ->bg, 0, 0, 0x80);
    EvoZ_Refresh(gEvoZ);
    for (i = 0; i < 3; i++) {
        if (i != 1 || !(gEvoZ->flags & 0x100)) {
            Flash_Draw(&gEvoZ->flash[i]);
        }
    }
    Font_FlushAll();
    PassWin_Draw();
    ItemHelp_Draw(gEvoZ->helpItem);
}


void EvoZ_Update(void) {
    MFlashRef ref;
    s32 i;

    for (i = 0; i < 3; i++) {
        if (i != 1 || !(gEvoZ->flags & 0x100)) {
            Flash_Advance(&gEvoZ->flash[i]);
        }
    }
    if (gEvoZ->side->mask != 0 && (gEvoZ->flash[1].trig & 1)) {
        gEvoZ->side->mask = 0;
    }
    if ((gEvoZ->flags & 0x80) && (gEvoZ->flash[2].trig & 1)) {
        EvoZ_ToggleList(gEvoZ);
    }
    if (!(gEvoZ->flags & 0x100) && (gEvoZ->flash[1].trig & 2)) {
        gEvoZ->flags |= 0x100;
    }
    if (gEvoZ->flags & 0x20) {
        if (gEvoZ->pay > 33) {
            gEvoZ->pay -= 33;
            gSaveData->money -= 33;
            gSaveData->custom[gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7].exp += 33;
            gEvoZ->exp = gSaveData->custom[gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7].exp;
        } else {
            gSaveData->money -= gEvoZ->pay;
            gSaveData->custom[gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7].exp += gEvoZ->pay;
            gEvoZ->exp = gSaveData->custom[gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7].exp;
            gEvoZ->pay = 0;
            gEvoZ->expLeft = ChrTbl_GetMaxExp(gEvoZ->side->chara) - gEvoZ->exp;
            gEvoZ->flags ^= 0x20;
            gEvoZ->state = 5;
        }
        if (gEvoZ->exp >= gEvoZ->nextExp) {
            Flash_FindLabel(&gEvoZ->flash[0], 0, "mc_ability_limit_up", &ref);
            Flash_ClipGotoLabel(&gEvoZ->flash[0], &ref, "fl_ability_limit_up_in");
            gEvoZ->flags |= 0x40;
            gEvoZ->state = 7;
            gSaveData->custom[gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7].level++;
            EvoZ_RefreshStatus(gEvoZ);
            Snd_PlaySe(2, 0x2F);
        } else {
            s32 base = EvoZ_GetLevelExp(gEvoZ, gEvoZ->side->chara, gEvoZ->side->pick.col + gEvoZ->side->pick.row * 7);

            gEvoZ->expBar = (f32)(gEvoZ->exp - base) / (f32)(gEvoZ->nextExp - base) * 0xd51eb8p-21f;
        }
        if (--gEvoZ->seTimer == -1) {
            Snd_PlaySe(2, 5);
            gEvoZ->seTimer = 10;
        }
    }
    if ((gEvoZ->flags & 0x40) && (gEvoZ->flash[0].flags & 8)) {
        gEvoZ->flags ^= 0x40;
        if (gEvoZ->flags & 0x20) {
            gEvoZ->state = 6;
        } else {
            gEvoZ->state = 5;
        }
    }
}


s32 EvoZ_Run(s32 section) {

 Port_RosterBrowse(6,0,1,0);return 0;
# 253 "/src/src/menu/menu_u_g.c"
}
