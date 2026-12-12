# 1 "/src/src/menu/menu_l_b.c"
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
# 1 "/src/src/menu/menu_l_b.c" 2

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
# 3 "/src/src/menu/menu_l_b.c" 2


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
# 6 "/src/src/menu/menu_l_b.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/src/src/menu/menu_l_b.c" 2
# 1 "include/menu/menu_l.h" 1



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
# 5 "include/menu/menu_l.h" 2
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
# 6 "include/menu/menu_l.h" 2
# 26 "include/menu/menu_l.h"
extern void *memcpy(void *, const void *, u32);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Flash_SetOffset(MFlash *flash, s32 x, s32 y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern s32 ChrTbl_GetCost(s32 chara);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *charaBits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  u16 *items);
extern void BattleSetup_Finish(void);


typedef struct LBattleResult {
               u8 unk0[0x2C];
               f32 health[2];
} LBattleResult;

extern LBattleResult *BattleResult_GetPtr(void);


typedef struct LCommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
} LCommonRes;

extern LCommonRes * __ptr32 __uptr gCommonRes;


typedef struct LChrCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} LChrCell;






typedef struct LChrGridList {
               s32 count;
               s32 unk4[3];
               LChrCell cell[1];
} LChrGridList;

extern void ChrGrid_MoveLeft(LChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(LChrCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(LChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(LChrCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_PrevForm(s32 *forms, s32 *form);
extern void ChrGrid_NextForm(s32 *forms, s32 *form);
extern s32 ChrGrid_IsSelectable(LChrCell *cells, s32 index);
extern void ChrGrid_Build(s32 *outCount, LChrCell *out, s32 *inCount, LChrCell *in, s32 *customCount,
                          LChrCell *custom);


typedef struct LItemSet {
               u16 id[8];
} LItemSet;


typedef struct LSaveCustom {
               LItemSet set[3];
               s32 unk30;
               u16 level;
               u16 unk36;
} LSaveCustom;





typedef struct LSaveBody {
                 s32 unlockFlags;
                 s32 level;
                 SaveSlot slot[9];
                 u8 unkA0[0xC10 - 0xA0];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 u8 unkC34[0x1808 - 0xC34];
                 LSaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
} LSaveBody;

typedef struct LSave {
               s32 sum[2];
               LSaveBody body;
} LSave;





extern void ItemPanel_Init(u32 *pack, s32 side);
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
# 153 "include/menu/menu_l.h"
typedef struct LTourEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 pos;
               f32 health;
               LItemSet item;
} LTourEntrant;
# 172 "include/menu/menu_l.h"
typedef struct LTourMatch {
               u16 flags;
               u16 ent[2];
               u16 next;
               u16 pos;
               u16 vsAnim;
               u16 view;
               u16 winAnim;
} LTourMatch;
# 191 "include/menu/menu_l.h"
typedef struct LTourProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x68];
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 unk90[2];
                LTourEntrant entrant[17];
} LTourProgress;




typedef struct LTourCpu {
               s32 cpuLevel;
               LItemSet item;
} LTourCpu;




typedef struct LTourPrize {
               s32 unk0[4];
               s32 prize[7][3];
} LTourPrize;
# 229 "include/menu/menu_l.h"
typedef struct LBracketReward {
               s32 kind;
               s32 value;
} LBracketReward;
# 244 "include/menu/menu_l.h"
typedef struct LBracket {
                 void * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile[2];
                 void * __ptr32 __uptr imageRes[2];
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr subtitles;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr file;
                 MFlash flash[6];
                 s32 unk138;
                 MTexRes * __ptr32 __uptr guideTex[2];
                 s32 unk144;
                 u8 * __ptr32 __uptr texTree[26];
                 u8 * __ptr32 __uptr texTitle[38];
                 u8 * __ptr32 __uptr texGuide[9];
                 u8 * __ptr32 __uptr texMoveA[6];
                 u8 * __ptr32 __uptr texMoveB[6];
                 u8 * __ptr32 __uptr texVs[16];
                 s32 flags;
                 s32 voiceLine;
                 s32 winSide;
                 s32 result;
                 s32 pose;
                 s32 talker;
                 s32 gridCount;
                 LChrCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 LChrCell gridBuf[165];
                 s32 timer;
                 s32 started;
                 s32 seq;
                 s32 loadState;
                 s32 round;
                 s32 match;
                 s32 mcState;
                 s32 scrollSpeed;
                 f32 scroll;
                 s32 blink[2];
                 s32 talk[2];
                 LTourEntrant entrant[17];
                 LTourMatch match_[16];
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 LTourCpu * __ptr32 __uptr cpu;
                 LTourPrize * __ptr32 __uptr prize;
                 LBracketReward reward[8];
                 s32 rewardCount;
                 s32 rewardIdx;
} LBracket;
# 312 "include/menu/menu_l.h"
extern void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
extern void GetWin_Init(void *pack, s32 lang);

void Bracket_Load(LBracket *b);
void Bracket_PlayCpuMatch(LBracket *b, s32 match);
s32 Bracket_GetViewX(s32 view);
s32 Bracket_GetPosX(s32 pos);
s32 Bracket_GetPosY(s32 pos);
void Bracket_InitMatches(LBracket *b);
s32 Bracket_IsPlayerOut(LBracket *b);
void Bracket_FillEntrants(LBracket *b);
void Bracket_ShuffleEntrants(LBracket *b);
void Bracket_SetChipTex(LBracket *b);
void Bracket_PlayCpuMatches(LBracket *b);
void Bracket_NextMatch(LBracket *b);
void Bracket_ApplyResult(LBracket *b);
void Bracket_StartVs(LBracket *b);
void Bracket_StartWin(LBracket *b);
void Bracket_UpdateImages(LBracket *b);
void Bracket_LoadImages(LBracket *b);
s32 Bracket_PickStage(s32 yamcha);
void Bracket_SetupBattle(LBracket *b);
void Bracket_GivePrizes(LBracket *b, s32 second);
s32 Bracket_DrawDragonBall(s32 tour, s32 level, s32 second);







typedef struct LSelEntry {
               s32 col;
               s32 row;
               s32 form;
               s32 recCol;
               s32 recRow;
               s32 custom;
               s32 costume;
               s32 chara;
               LItemSet items;
} LSelEntry;


typedef struct SoloSelState {
               LSelEntry entry;
               s32 rowChara[7];
               s32 prevRowChara[7];
               s32 flags;
               s32 image;
               s32 step;
               s32 rowAnim;
} SoloSelState;
# 378 "include/menu/menu_l.h"
typedef struct SoloSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr imageFile;
                 void * __ptr32 __uptr imageRes;
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 MFlash flash[3];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr texA[20];
                 u8 * __ptr32 __uptr texC[11];
                 u8 * __ptr32 __uptr texB[25];
                 s32 flags;
                 s32 voiceLine;
                 s32 loadState;
                 s32 unk198;
                 s32 timer;
                 s32 helpItem;
                 SoloSelState state;
                 SoloSelState * __ptr32 __uptr sel;
                 s32 gridCount;
                 LChrCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 LChrCell gridBuf[165];
                 s32 rows;
                 s32 customCount;
                 s32 colorCount;
                 f32 imageAlpha;
                 s32 endStep;
                 s32 talker;
                 s32 blink[2];
                 s32 talk[2];
                 MTextBox box[2];
                 void * __ptr32 __uptr items;
} SoloSel;
# 443 "include/menu/menu_l.h"
typedef struct SoloProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                LSelEntry lastEntry;
} SoloProgress;



extern SoloSel * __ptr32 __uptr gSoloSel;

void SoloSel_SwapRowTex(void);
void SoloSel_SetRowTex(void);
void SoloSel_UpdateImage(void);
void SoloSel_ChangeImage(void);
void SoloSel_ClipGoto(s32 movie, s32 kind, char *label);
void SoloSel_Init(s32 section);
void SoloSel_Term(void);
void SoloSel_Draw(void);
void SoloSel_Update(void);
void SoloSel_Input(s32 *result);
void SoloSel_UpdateEnd(void);
s32 SoloSel_Run(s32 section);
# 9 "/src/src/menu/menu_l_b.c" 2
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
# 10 "/src/src/menu/menu_l_b.c" 2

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
# 12 "/src/src/menu/menu_l_b.c" 2


extern MTexRes *Port_MenuChip(s32 chara, s32 costume);
# 26 "/src/src/menu/menu_l_b.c"
SoloSel * __ptr32 __uptr gSoloSel = 0;





void SoloSel_SwapRowTex(void) {
    s32 tbl[7] = {8, 11, 12, 13, 14, 15, 16};
    MTexRes * __ptr32 __uptr res;
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 chara = gSoloSel->grid[(gSoloSel->sel->entry).row * 7 + i].id;

        gSoloSel->sel->prevRowChara[i] = gSoloSel->sel->rowChara[i];
        gSoloSel->sel->rowChara[i] = chara;
        res = Port_MenuChip(chara, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->chips) + ((((u32 * __ptr32 __uptr )(gSoloSel->chips))[chara + 1] >> 2) << 2));
        }
        gSoloSel->texB[18 + i] = gSoloSel->texB[tbl[i]];
        gSoloSel->texB[tbl[i]] = ((res)->tex + (0) * 0x40);
    }
}


void SoloSel_SetRowTex(void) {
    s32 tbl[7] = {8, 11, 12, 13, 14, 15, 16};
    MTexRes * __ptr32 __uptr res;
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 chara;

        if (i < (gSoloSel->grid[(gSoloSel->sel->entry).row * 7 + (gSoloSel->sel->entry).col]).formCount) {
            chara = (gSoloSel->grid[(gSoloSel->sel->entry).row * 7 + (gSoloSel->sel->entry).col]).form[i];
        } else {
            chara = 0xA4;
        }
        gSoloSel->sel->prevRowChara[i] = gSoloSel->sel->rowChara[i];
        gSoloSel->sel->rowChara[i] = chara;
        res = Port_MenuChip(chara, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->chips) + ((((u32 * __ptr32 __uptr )(gSoloSel->chips))[chara + 1] >> 2) << 2));
        }
        gSoloSel->texB[18 + i] = gSoloSel->texB[tbl[i]];
        gSoloSel->texB[tbl[i]] = ((res)->tex + (0) * 0x40);
    }
}


void SoloSel_UpdateImage(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gSoloSel->loadState) {
    case 5:
        gSoloSel->loadState = 6;
        break;
    case 6:
        if (gSoloSel->sel->flags & 1) {
            gSoloSel->sel->flags ^= 1;
        }
        gSoloSel->loadState = 1;
        break;
    case 1:
        File_CancelRequests();
        ({ __auto_type __r2l1 = (gSoloSel->imageFile); __auto_type __r2l2 = (Port_Beta8PortraitResolve((gSoloSel->sel->image),((gSoloSel->sel->entry).costume),((gSoloSel->sel->image<=160?gSoloSel->sel->image:0)+0x2F9))); File_Request(__r2l2, __r2l1, 0x20800); });
        gSoloSel->loadState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gSoloSel->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gSoloSel->imageFile, gSoloSel->imageRes, 0);
        res = gSoloSel->imageRes;
        Res_RelocateOffsets(&res, res, res);
        gSoloSel->texA[17] = ((res)->tex + (0) * 0x40);
        gSoloSel->sel->flags |= 2;
        gSoloSel->loadState = 4;
        break;
    case 4:
        if (gSoloSel->sel->flags & 1) {
            gSoloSel->texA[17] = 0;
            gSoloSel->loadState = 6;
        }
        break;
    }
}


void SoloSel_ChangeImage(void) {
    if (gSoloSel->sel->flags & 2) {
        gSoloSel->sel->flags ^= 2;
    } else {
        gSoloSel->loadState = 5;
    }
    gSoloSel->sel->flags |= 1;
}


void SoloSel_ClipGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gSoloSel->flash[movie];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", (gSoloSel->sel->entry).col);
        break;
    case 1:
        sprintf(name, "mc_chara_chip_%03d", (gSoloSel->sel->entry).form);
        break;
    case 2:
        sprintf(name, "mc_custom_plate_%d", (gSoloSel->sel->entry).custom + 1);
        break;
    case 5:
        sprintf(name, "mc_color_plate_%d", (gSoloSel->sel->entry).costume + 1);
        break;
    case 3:
    case 6:
        return;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}






void SoloSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    gSoloSel = Heap_Alloc(0x1AA4, 0x20, 0, 2);
    memset(gSoloSel, 0, 0x1AA4);
    gSoloSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gSoloSel->res = Sprite_Unpack(gSoloSel->pack, 0, 0);
    if (gProgress->mode == 21) {
        gSoloSel->flags |= 0x40;
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[32] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[33] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texA[0] = ((res)->tex + (0) * 0x40);
    gSoloSel->texA[1] = ((res)->tex + (1) * 0x40);
    gSoloSel->texA[11] = ((res)->tex + (2) * 0x40);
    gSoloSel->texA[12] = ((res)->tex + (3) * 0x40);
    gSoloSel->texA[13] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texA[8] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texA[9] = ((res)->tex + (0) * 0x40);
    gSoloSel->texA[18] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[34] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texA[2] = ((res)->tex + (0) * 0x40);
    gSoloSel->texA[3] = ((res)->tex + (1) * 0x40);
    gSoloSel->texA[4] = ((res)->tex + (3) * 0x40);
    gSoloSel->texA[14] = ((res)->tex + (5) * 0x40);
    gSoloSel->texA[15] = ((res)->tex + (6) * 0x40);
    gSoloSel->texA[16] = ((res)->tex + (8) * 0x40);
    Flash_Create(&gSoloSel->flash[0], ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[31] >> 2) << 2)), gSoloSel->texA);
    Flash_Play(&gSoloSel->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texB[0] = ((res)->tex + (0) * 0x40);
    gSoloSel->texB[2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texB[1] = ((res)->tex + (1) * 0x40);
    gSoloSel->texB[4] = ((res)->tex + (2) * 0x40);
    gSoloSel->texB[5] = ((res)->tex + (4) * 0x40);
    gSoloSel->texB[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texB[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texB[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texB[10] = ((res)->tex + (0) * 0x40);
    gSoloSel->texB[17] = ((res)->tex + (1) * 0x40);
    gSoloSel->texC[4] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gSoloSel->flash[1], ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[11] >> 2) << 2)), gSoloSel->texB);
    Flash_Play(&gSoloSel->flash[1], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texC[9] = ((res)->tex + (0) * 0x40);
    gSoloSel->texC[0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texC[7] = ((res)->tex + (0) * 0x40);
    gSoloSel->texC[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texC[2] = ((res)->tex + (0) * 0x40);
    gSoloSel->texC[5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texC[6] = ((res)->tex + (0) * 0x40);
    gSoloSel->texC[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gSoloSel->texC[10] = ((res)->tex + (0) * 0x40);
    gSoloSel->texC[1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gSoloSel->flash[2], ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[17] >> 2) << 2)), gSoloSel->texC);
    Flash_Play(&gSoloSel->flash[2], 1);
    ItemPanel_Init((u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[22] >> 2) << 2)), 0);
    gSoloSel->msgText = ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[25] >> 2) << 2));
    gSoloSel->subtitles = ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[26] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[23] >> 2) << 2)), gSoloSel->msgText, 1, 0);
    MsgWin_Open();
    ItemHelp_Init(((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[24] >> 2) << 2)));
    gSoloSel->items = ((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    gSoloSel->nameText = ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[28] >> 2) << 2));
    gSoloSel->formText = ((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[29] >> 2) << 2));

    Port_Beta8PatchPowerText(gSoloSel->formText);


    {

        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(gSoloSel->nameText, 210, "Spopovich");
        Port_TextPatch(gSoloSel->nameText, 212, "Yamu");
        Port_TextPatch(gSoloSel->nameText, 214, "Gokhan");
        Port_TextPatch(gSoloSel->nameText, 215, "Vegetto GT");
        Port_TextPatch(gSoloSel->formText, 210, "180");
        Port_TextPatch(gSoloSel->formText, 212, "200");
        Port_TextPatch(gSoloSel->formText, 51, "100.000M");
        Port_TextPatch(gSoloSel->formText, 214, "120.000M");
        Port_TextPatch(gSoloSel->formText, 215, "20B");
        Port_TextPatch(gSoloSel->formText, 29, "18K-18K-24K-30K-18K");
        Port_TextPatch(gSoloSel->nameText, 216, "Gokhan Super Saiyajin");
        Port_TextPatch(gSoloSel->nameText, 218, "Gokhan Super Saiyajin 2");
        Port_TextPatch(gSoloSel->nameText, 219, "Gokhan Super Saiyajin 3");
        Port_TextPatch(gSoloSel->nameText, 220, "Vegetto GT Super Saiyajin");
        Port_TextPatch(gSoloSel->nameText, 221, "Vegetto GT Super Saiyajin 2");
        Port_TextPatch(gSoloSel->nameText, 222, "Vegetto GT Super Saiyajin 3");
        Port_TextPatch(gSoloSel->nameText, 223, "Vegetto GT Super Saiyajin 4");
        Port_TextPatch(gSoloSel->formText, 216, "6B");
        Port_TextPatch(gSoloSel->formText, 218, "48B");
        Port_TextPatch(gSoloSel->formText, 219, "120B");
        Port_TextPatch(gSoloSel->formText, 220, "1.000B");
        Port_TextPatch(gSoloSel->formText, 221, "2.000B");
        Port_TextPatch(gSoloSel->formText, 222, "8.000B");
        Port_TextPatch(gSoloSel->formText, 223, "80.000B");
        Port_TextPatch(gSoloSel->nameText, 224, "Gogetto");
        Port_TextPatch(gSoloSel->nameText, 225, "Gogetto SSJ");
        Port_TextPatch(gSoloSel->nameText, 226, "Gogetto SSJ2");
        Port_TextPatch(gSoloSel->nameText, 229, "Gogetto SSJ3");
        Port_TextPatch(gSoloSel->nameText, 230, "Gogetto SSJ4");
        Port_TextPatch(gSoloSel->nameText, 234, "Gogetto Potara");
        Port_TextPatch(gSoloSel->nameText, 235, "Gogetto Potara SSJ");
        Port_TextPatch(gSoloSel->nameText, 238, "Gogetto Potara SSJ2");
        Port_TextPatch(gSoloSel->nameText, 239, "Gogetto Potara SSJ3");
        Port_TextPatch(gSoloSel->nameText, 241, "Gogetto Potara SSJ4");
        Port_TextPatch(gSoloSel->nameText, 244, "Vegeta Explorador SSJ4");
        Port_TextPatch(gSoloSel->formText, 224, "58B");
        Port_TextPatch(gSoloSel->formText, 225, "2.900B");
        Port_TextPatch(gSoloSel->formText, 226, "5.800B");
        Port_TextPatch(gSoloSel->formText, 229, "23.200B");
        Port_TextPatch(gSoloSel->formText, 230, "232.000B");
        Port_TextPatch(gSoloSel->formText, 234, "116B");
        Port_TextPatch(gSoloSel->formText, 235, "5.800B");
        Port_TextPatch(gSoloSel->formText, 238, "11.600B");
        Port_TextPatch(gSoloSel->formText, 239, "46.400B");
        Port_TextPatch(gSoloSel->formText, 241, "464.000B");
        Port_TextPatch(gSoloSel->formText, 244, "320M");
    }


    gSoloSel->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[27] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->chips) + ((((u32 * __ptr32 __uptr )(gSoloSel->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    gSoloSel->grid = ((LChrGridList * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gSoloSel->res) + ((((u32 * __ptr32 __uptr )(gSoloSel->res))[30] >> 2) << 2)))->cell;
    gSoloSel->gridCount = gSoloSel->res[gSoloSel->res[30] >> 2];
    ChrGrid_Build(&gSoloSel->gridOutCount, gSoloSel->gridBuf, &gSoloSel->gridCount, gSoloSel->grid, 0, 0);
    gSoloSel->gridCount = gSoloSel->gridOutCount;
    gSoloSel->grid = gSoloSel->gridBuf;
    {
        s32 cols = 7;
        s32 cols2 = 7;

        gSoloSel->rows = gSoloSel->gridCount / cols;
        if (gSoloSel->gridCount % cols2) {
            gSoloSel->rows++;
        }
    }
    gSoloSel->imageFile = Heap_Alloc(0x20800, 0x40, 0, 2);
    gSoloSel->imageRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    gSoloSel->sel = &gSoloSel->state;
    gSoloSel->sel->entry = ((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry;
    gSoloSel->loadState = 4;
    if (!ChrGrid_IsSelectable(gSoloSel->grid, (gSoloSel->sel->entry).col + (gSoloSel->sel->entry).row * 7)) {
        memset(gSoloSel->sel, 0, sizeof(LSelEntry));
        gSoloSel->sel->entry.col = 0;
        ((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry = gSoloSel->sel->entry;
    }
    SoloSel_SwapRowTex();
    gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
    for (i = 0; i < 2; i++) {
        gSoloSel->blink[i] = Rand_Range(0x20);
    }
    gSoloSel->voiceLine = -1;
    ({ __auto_type __r2l3 = (gSoloSel->imageFile); __auto_type __r2l4 = (Port_Beta8PortraitResolve((gSoloSel->sel->image),((gSoloSel->sel->entry).costume),((gSoloSel->sel->image<=160?gSoloSel->sel->image:0)+0x2F9))); File_LoadSync(__r2l4, __r2l3, 0x20800); });
    Sprite_Unpack(gSoloSel->imageFile, gSoloSel->imageRes, 0);
    res = gSoloSel->imageRes;
    Res_RelocateOffsets(&res, res, res);
    gSoloSel->texA[17] = ((res)->tex + (0) * 0x40);
    gSoloSel->sel->flags |= 2;
    TextBox_Init(&gSoloSel->box[0], gSoloSel->nameText, 1);
    TextBox_SetUnk80(&gSoloSel->box[0], 1);
    TextBox_Init(&gSoloSel->box[1], gSoloSel->formText, 3);
    TextBox_SetUnk80(&gSoloSel->box[1], 1);
}


void SoloSel_Term(void) {
    s32 i;

    ItemHelp_Term();
    MsgWin_Term();
    ItemPanel_Term(0);
    for (i = 0; i < 3; i++) {
        Flash_Destroy(&gSoloSel->flash[i]);
    }
    if (gSoloSel->imageRes != 0) {
        Heap_Free(gSoloSel->imageRes);
        gSoloSel->imageRes = 0;
    }
    if (gSoloSel->imageFile != 0) {
        Heap_Free(gSoloSel->imageFile);
        gSoloSel->imageFile = 0;
    }
    if (gSoloSel->res != 0) {
        Heap_Free(gSoloSel->res);
        gSoloSel->res = 0;
    }
    if (gSoloSel != 0) {
        Heap_Free(gSoloSel);
        gSoloSel = 0;
    }
}


void SoloSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char part[64];
    s32 i;
    s32 k;
    MFlash * __ptr32 __uptr flash;

    Sprite_DrawPicture(gSoloSel->bg, 0, 0, 0x80);
    flash = &gSoloSel->flash[0];
    for (k = 0; k < 2; k++) {

        sprintf(name, "mc_guide_%02dgo", k + 17);
        sprintf(part, "mc_guide_%02dgo_eye", k + 17);
        Flash_FindLabel(flash, name, part, &ref);
        FlashAnim_Blink(flash, &ref, &gSoloSel->blink[k], 0);
        sprintf(part, "mc_guide_%02dgo_mouth", k + 17);
        Flash_FindLabel(flash, name, part, &ref);
        if (gSoloSel->talker == k) {
            FlashAnim_Talk(flash, &ref, &gSoloSel->talk[k], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    if (gSoloSel->sel->flags & 2) {
        gSoloSel->imageAlpha += 0x999999p-27f;
        if (gSoloSel->imageAlpha >= 0x800000p-23f) {
            gSoloSel->imageAlpha = 0x800000p-23f;
        }
    } else {
        gSoloSel->imageAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, 0, "mc_single_chara_l", &ref);
    Flash_ClipSetAlpha(flash, &ref, gSoloSel->imageAlpha);
    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gSoloSel->sel->image, &gSoloSel->box[0]);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gSoloSel->sel->image, &gSoloSel->box[1]);
    flash = &gSoloSel->flash[2];
    uv.x0 = 0x20;
    uv.y0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_yajirusi", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 4; i++) {

        uv.x0 = 0;
        uv.y0 = i * 0x20;
        uv.x1 = 0x100;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_custom_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetColor(flash, &ref, i < gSoloSel->customCount ? 0x800000p-23f : 0x999999p-25f);
        Flash_FindLabel(flash, name, "mc_custom_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_FindLabel(flash, name, "mc_custom_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (i == 0) {
            Flash_FindLabel(flash, name, "mc_yajirusi", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    for (i = 0; i < 4; i++) {

        uv.x0 = (i % 2) * 0x40;
        uv.y0 = (i / 2) * 0x20;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_color_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i < gSoloSel->colorCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            switch (gSoloSel->colorCount) {
            case 2:
                Flash_ClipSetOffset(flash, &ref, 0x2D, 0);
                break;
            case 3:
                Flash_ClipSetOffset(flash, &ref, 0x16, 0);
                break;
            }
            Flash_FindLabel(flash, name, "mc_color_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_color_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    flash = &gSoloSel->flash[1];
    uv.x0 = 0;
    uv.y0 = 0;
    uv.x1 = 0x40;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_plate_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gSoloSel->rows >= 2) {
        for (i = 0; i < 2; i++) {
            uv.x0 = i * 0x20;
            uv.y0 = 0x20;
            uv.x1 = uv.x0 + 0x20;
            uv.y1 = 0x40;
            Flash_FindLabel(flash, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up",
                            i != 0 ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, 0, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
            if (gSoloSel->sel->flags & 0x40) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
        }
    } else {
        for (i = 0; i < 2; i++) {
            Flash_FindLabel(flash, 0, i != 0 ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    Flash_FindLabel(flash, 0, "mc_chara_mask", &ref);
    if (gSoloSel->sel->rowAnim != 0) {
        Flash_ClipSetFlags(flash, &ref, 0x102, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 0x102, 0);
    }
    for (i = 0; i < 14; i++) {
        sprintf(name, "mc_chara_chip_%03d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gSoloSel->sel->rowAnim);
    }

    for (i = 0; i < 3; i++) Port_CostumeNumberUvs(&gSoloSel->flash[i]);

    Flash_Draw(&gSoloSel->flash[0]);
    Flash_Draw(&gSoloSel->flash[1]);
    Font_FlushAll();
    Flash_Draw(&gSoloSel->flash[2]);
    MsgWin_Draw(0, 0, gSoloSel->voiceLine);
    ItemPanel_Draw(0);
    ItemHelp_Draw(gSoloSel->helpItem);
}


void SoloSel_Update(void) {
    s32 i;

    for (i = 0; i < 3; i++) {
        Flash_Advance(&gSoloSel->flash[i]);
    }
    ItemPanel_Update(0);
    if (gSoloSel->sel->rowAnim != 0 && (gSoloSel->flash[1].trig & 1)) {
        gSoloSel->sel->rowAnim = 0;
    }
}


void SoloSel_Input(s32 *result) {
    if (!(gSoloSel->flash[0].flags & 2)) {
        return;
    }
    if (!(gSoloSel->flags & 2)) {
        SoloSel_ClipGoto(1, 0, "fl_on_start");
        gSoloSel->flags |= 2;
    }
    switch (gSoloSel->sel->step) {
    case 0:
        if (gPad[0].gameRepeat & 1) {
            SoloSel_ClipGoto(1, 0, "fl_off_start");
            ChrGrid_MoveLeft(gSoloSel->grid, &(gSoloSel->sel->entry).col, (gSoloSel->sel->entry).row);
            SoloSel_ClipGoto(1, 0, "fl_on_start");
            gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
            SoloSel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 2) {
            SoloSel_ClipGoto(1, 0, "fl_off_start");
            ChrGrid_MoveRight(gSoloSel->grid, &(gSoloSel->sel->entry).col, (gSoloSel->sel->entry).row);
            SoloSel_ClipGoto(1, 0, "fl_on_start");
            gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
            SoloSel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 8) {
            if (gSoloSel->rows >= 2) {
                Flash_GotoLabel(&gSoloSel->flash[1], "fl_reel_down", 1);
                gSoloSel->sel->rowAnim = 1;
                SoloSel_ClipGoto(1, 0, "fl_off_start");
                ChrGrid_MoveUp(gSoloSel->grid, &(gSoloSel->sel->entry).col, &(gSoloSel->sel->entry).row, gSoloSel->rows);
                SoloSel_ClipGoto(1, 0, "fl_on_start");
                SoloSel_SwapRowTex();
                gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
                SoloSel_ChangeImage();
                Snd_PlaySe(2, 2);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (gSoloSel->rows >= 2) {
                Flash_GotoLabel(&gSoloSel->flash[1], "fl_reel_up", 1);
                gSoloSel->sel->rowAnim = 1;
                SoloSel_ClipGoto(1, 0, "fl_off_start");
                ChrGrid_MoveDown(gSoloSel->grid, &(gSoloSel->sel->entry).col, &(gSoloSel->sel->entry).row, gSoloSel->rows);
                SoloSel_ClipGoto(1, 0, "fl_on_start");
                SoloSel_SwapRowTex();
                gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
                SoloSel_ChangeImage();
                Snd_PlaySe(2, 1);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            if ((gSoloSel->grid[(gSoloSel->sel->entry).row * 7 + (gSoloSel->sel->entry).col]).formCount != 0) {
                gSoloSel->sel->flags |= 0x40;
                if ((gSoloSel->sel->entry).form >= (gSoloSel->grid[(gSoloSel->sel->entry).row * 7 + (gSoloSel->sel->entry).col]).formCount) {
                    (gSoloSel->sel->entry).form = 0;
                }
                Flash_GotoLabel(&gSoloSel->flash[1], "fl_form", 1);
                gSoloSel->sel->rowAnim = 1;
                SoloSel_ClipGoto(1, 0, "fl_off_start");
                SoloSel_ClipGoto(1, 1, "fl_on_start");
                SoloSel_SetRowTex();
                gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).form];
                SoloSel_ChangeImage();
                gSoloSel->sel->step = 1;
                Snd_PlaySe(2, 0x29);
            } else {
                Flash_GotoLabel(&gSoloSel->flash[2], "fl_custom_in", 1);
                SoloSel_ClipGoto(1, 0, "fl_ok");
                gSoloSel->customCount = (gSoloSel->flags & 0x40) ? 1 : 4;
                if ((gSoloSel->sel->entry).custom >= gSoloSel->customCount) {
                    (gSoloSel->sel->entry).custom = 0;
                }
                gSoloSel->colorCount = ChrTbl_WrapCostume(gSoloSel->sel->image, &(gSoloSel->sel->entry).costume);
                SoloSel_ClipGoto(2, 2, "fl_on_start");
                gSoloSel->sel->step = 2;
                Snd_PlaySe(1, 1);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            ColorFade_StartOut(0, 0, 0, 0x14);
            *result = 0;
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 1) {
            SoloSel_ClipGoto(1, 1, "fl_off_start");
            ChrGrid_PrevForm(gSoloSel->sel->rowChara, &(gSoloSel->sel->entry).form);
            SoloSel_ClipGoto(1, 1, "fl_on_start");
            gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).form];
            SoloSel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 2) {
            SoloSel_ClipGoto(1, 1, "fl_off_start");
            ChrGrid_NextForm(gSoloSel->sel->rowChara, &(gSoloSel->sel->entry).form);
            SoloSel_ClipGoto(1, 1, "fl_on_start");
            gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).form];
            SoloSel_ChangeImage();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gSoloSel->flash[2], "fl_custom_in", 1);
            SoloSel_ClipGoto(1, 1, "fl_ok");
            gSoloSel->customCount = (gSoloSel->flags & 0x40) ? 1 : 4;
            if ((gSoloSel->sel->entry).custom >= gSoloSel->customCount) {
                (gSoloSel->sel->entry).custom = 0;
            }
            SoloSel_ClipGoto(2, 2, "fl_on_start");
            gSoloSel->colorCount = ChrTbl_WrapCostume(gSoloSel->sel->image, &(gSoloSel->sel->entry).costume);
            gSoloSel->sel->step = 2;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            gSoloSel->sel->flags ^= 0x40;
            Flash_GotoLabel(&gSoloSel->flash[1], "fl_form", 1);
            gSoloSel->sel->rowAnim = 1;
            SoloSel_ClipGoto(1, 1, "fl_off_start");
            SoloSel_ClipGoto(1, 0, "fl_on_start");
            SoloSel_SwapRowTex();
            gSoloSel->sel->image = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
            SoloSel_ChangeImage();
            gSoloSel->sel->step = 0;
            Snd_PlaySe(2, 0x29);
        }
        break;
    case 2:
        if (gPad[0].gameRepeat & 8) {
            if (gSoloSel->customCount >= 2) {
                SoloSel_ClipGoto(2, 2, "fl_off_start");
                (gSoloSel->sel->entry).custom--;
                if ((gSoloSel->sel->entry).custom < 0) {
                    (gSoloSel->sel->entry).custom = gSoloSel->customCount - 1;
                }
                SoloSel_ClipGoto(2, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (gSoloSel->customCount >= 2) {
                SoloSel_ClipGoto(2, 2, "fl_off_start");
                (gSoloSel->sel->entry).custom++;
                if ((gSoloSel->sel->entry).custom >= gSoloSel->customCount) {
                    (gSoloSel->sel->entry).custom = 0;
                }
                SoloSel_ClipGoto(2, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 2) {

            if ((gSoloSel->sel->entry).custom > 0) {
                SoloSel_ClipGoto(2, 2, "fl_ok");
                ItemPanel_SetChara(0, gSoloSel->sel->image, (gSoloSel->sel->entry).col + (gSoloSel->sel->entry).row * 7, (gSoloSel->sel->entry).custom - 1,
                                   0);
                ItemPanel_Show(0);
                gSoloSel->sel->flags |= 0x800;
                gSoloSel->sel->step = 3;
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gSoloSel->flash[2], "fl_color_in", 1);
            SoloSel_ClipGoto(2, 2, "fl_ok");
            SoloSel_ClipGoto(2, 5, "fl_on_start");
            gSoloSel->sel->step = 5;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gSoloSel->flash[2], "fl_custom_cansel", 1);
            SoloSel_ClipGoto(2, 2, "fl_off_start");
            if (gSoloSel->sel->flags & 0x40) {
                SoloSel_ClipGoto(1, 1, "fl_on_start");
                gSoloSel->sel->step = 1;
            } else {
                SoloSel_ClipGoto(1, 0, "fl_on_start");
                gSoloSel->sel->step = 0;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 3: {
        s32 item = ItemPanel_Input(0, 0);

        if (item > 0) {
            ItemHelp_Open();
            gSoloSel->helpItem = item - 1;
            gSoloSel->sel->step = 4;
        } else if (item < 0) {
            ItemPanel_Hide(0);
            SoloSel_ClipGoto(2, 2, "fl_on_start");
            gSoloSel->sel->step = 2;
        }
        break;
    }
    case 4:
        if (gPad[0].gamePressed & 0x600) {
            ItemHelp_Close();
            gSoloSel->sel->step = 3;
            Snd_PlaySe(1, 2);
        }
        break;
    case 5:
        if (gPad[0].gameRepeat & 1) {
            SoloSel_ClipGoto(2, 5, "fl_off_start");
            (gSoloSel->sel->entry).costume--;
            if ((gSoloSel->sel->entry).costume < 0) {
                (gSoloSel->sel->entry).costume = gSoloSel->colorCount - 1;
            }
            SoloSel_ClipGoto(2, 5, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 2) {
            SoloSel_ClipGoto(2, 5, "fl_off_start");
            (gSoloSel->sel->entry).costume++;
            if ((gSoloSel->sel->entry).costume >= gSoloSel->colorCount) {
                (gSoloSel->sel->entry).costume = 0;
            }
            SoloSel_ClipGoto(2, 5, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {

            gSoloSel->sel->rowAnim = 0;
            Flash_GotoLabel(&gSoloSel->flash[2], "fl_color_ok", 1);
            Flash_GotoLabel(&gSoloSel->flash[1], "fl_out", 1);
            SoloSel_ClipGoto(2, 5, "fl_ok");
            SoloSel_ClipGoto(2, 2, "fl_off_start");
            if (gSoloSel->sel->flags & 0x40) {
                (gSoloSel->sel->entry).chara = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).form];
                if ((gSoloSel->sel->entry).custom != 0) {
                    (gSoloSel->sel->entry).items = (&((LSave * __ptr32 __uptr )gSaveData)->body)->custom[(gSoloSel->sel->entry).col + (gSoloSel->sel->entry).row * 7].set[(gSoloSel->sel->entry).custom - 1];
                } else {
                    memset(&(gSoloSel->sel->entry).items, 0, sizeof(LItemSet));
                }
                SoloSel_ClipGoto(1, 1, "fl_off_start");
            } else {
                (gSoloSel->sel->entry).chara = gSoloSel->sel->rowChara[(gSoloSel->sel->entry).col];
                if ((gSoloSel->sel->entry).custom != 0) {
                    (gSoloSel->sel->entry).items = (&((LSave * __ptr32 __uptr )gSaveData)->body)->custom[(gSoloSel->sel->entry).col + (gSoloSel->sel->entry).row * 7].set[(gSoloSel->sel->entry).custom - 1];
                } else {
                    memset(&(gSoloSel->sel->entry).items, 0, sizeof(LItemSet));
                }
                SoloSel_ClipGoto(1, 0, "fl_off_start");
            }
            gSoloSel->endStep = 1;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gSoloSel->flash[2], "fl_color_cansel", 1);
            SoloSel_ClipGoto(2, 5, "fl_off_start");
            SoloSel_ClipGoto(2, 2, "fl_on_start");
            gSoloSel->sel->step = 2;
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void SoloSel_UpdateEnd(void) {
    s32 step = gSoloSel->endStep;

    if (step == 0) {
        return;
    }
    switch (step) {
    case 1:
        if (gProgress->mode == 21) {
            gSoloSel->talker = 1;
            gSoloSel->voiceLine = 0x17;
            if (gSoloSel->sel->image == 0x66) {
                gSoloSel->voiceLine++;
            }
        } else {
            gSoloSel->talker = 0;
            gSoloSel->voiceLine = 0x37;
        }
        Voice_PlayWithSubtitle(gSoloSel->subtitles, 0x8765, gSoloSel->voiceLine);
        gSoloSel->endStep++;
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            gSoloSel->endStep++;
        } else if (gPad[0].gamePressed & 0x200) {
            gSoloSel->endStep++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        gSoloSel->flags |= 8;
        gSoloSel->flags |= 0x10;
        gSoloSel->timer = 15;
        gSoloSel->endStep = 0;
        break;
    }
}





s32 SoloSel_Run(s32 section) {

 MsPick p;int ok=Port_RosterBrowse(7,&p,1,0);if(ok){memset(&((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry,0,sizeof(((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry));((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry.chara=p.chara;((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry.costume=p.costume;for(int j=0;j<8;j++)((SoloProgress * __ptr32 __uptr )gProgress)->lastEntry.items.id[j]=p.items[j];}return ok;
# 880 "/src/src/menu/menu_l_b.c"
}
