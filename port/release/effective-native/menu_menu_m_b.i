# 1 "/src/src/menu/menu_m_b.c"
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
# 1 "/src/src/menu/menu_m_b.c" 2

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
# 3 "/src/src/menu/menu_m_b.c" 2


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
# 6 "/src/src/menu/menu_m_b.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/src/src/menu/menu_m_b.c" 2
# 1 "include/menu/menu_m.h" 1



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
# 5 "include/menu/menu_m.h" 2
# 23 "include/menu/menu_m.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern s32 ChrTbl_GetCost(s32 chara);
extern s32 ChrTbl_IsRelated(s32 a, s32 b);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);







typedef struct UbCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} UbCell;
# 52 "include/menu/menu_m.h"
extern void ChrGrid_MoveLeft(UbCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveRight(UbCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveUp(UbCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveDown(UbCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_PrevForm(s32 *forms, s32 *form);
extern void ChrGrid_NextForm(s32 *forms, s32 *form);
extern s32 ChrGrid_IsSelectable(UbCell *cells, s32 index);
extern void ChrGrid_Build(s32 *outCount, UbCell *out, s32 *inCount, UbCell *in, s32 *customCount, UbCell *custom);


typedef struct UbItemSet {
    u16 id[8];
} UbItemSet;


typedef struct UbSaveCustom {
               UbItemSet set[3];
               s32 unk30[2];
} UbSaveCustom;

typedef struct UbSave {
                 u8 unk0[0x1808];
                 UbSaveCustom custom[97];
} UbSave;




typedef struct UbMember {
               s32 col;
               s32 row;
               s32 form;
               s32 recCol;
               s32 recRow;
               s32 plate;
               s32 color;
               s32 chara;
               UbItemSet items;
} UbMember;




typedef struct UbTeam {
    UbMember member[5];
} UbTeam;


typedef struct UbProgress {
                u8 unk0[0x14];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                UbTeam team;
                u8 unk530[0x114];
                s32 teamSize;
                s32 dpRule;
} UbProgress;





extern void ItemPanel_Init(void *data, s32 side);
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
# 157 "include/menu/menu_m.h"
typedef struct UbTeamState {
                UbTeam team;
                s32 chip[2][7];
                s32 flags;
                s32 cur;
                s32 cost;
                s32 memberCount;
                s32 chara;
                s32 step;
                s32 mask;
} UbTeamState;
# 176 "include/menu/menu_m.h"
typedef struct UbTeamSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr faceFile;
                 MTexRes * __ptr32 __uptr faceRes;
                 u32 * __ptr32 __uptr chips;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 void * __ptr32 __uptr msgText;
                 void * __ptr32 __uptr subtitles;
                 MFlash flash[4];
                 void * __ptr32 __uptr bg;
                 u8 * __ptr32 __uptr texA[20];
                 u8 * __ptr32 __uptr texD[11];
                 u8 * __ptr32 __uptr texC[25];
                 u8 * __ptr32 __uptr texB[13];
                 s32 flags;
                 s32 voiceLine;
                 s32 loadState;
                 s32 timer;
                 s32 help;
                 UbTeamState state;
                 UbTeamState * __ptr32 __uptr sel;
                 UbMember backup;
                 s32 gridCount;
                 UbCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 UbCell gridBuf[165];
                 s32 rows;
                 s32 plateCount;
                 s32 colorCount;
                 s32 teamMax;
                 s32 dpLevel;
                 s32 dpMax;
                 f32 faceAlpha;
                 s32 endStep;
                 s32 talker;
                 s32 blink[2];
                 s32 talk[2];
                 MTextBox box[2];
                 void * __ptr32 __uptr items;
} UbTeamSel;
# 235 "include/menu/menu_m.h"
extern UbTeamSel * __ptr32 __uptr gUbTeamSel;

void UbTeamSel_SumCost(s32 skipCur);
s32 UbTeamSel_IsCharaFree(s32 chara);
s32 UbTeamSel_FitsDp(s32 chara);
void UbTeamSel_RemoveMember(s32 idx);
void UbTeamSel_SetChips(void);
void UbTeamSel_SetFormChips(void);
void UbTeamSel_SetTeamTex(void);
void UbTeamSel_UpdateFaceLoad(void);
void UbTeamSel_RequestFace(void);
void UbTeamSel_ClipGoto(s32 movie, s32 kind, char *label);
void UbTeamSel_Init(s32 section);
void UbTeamSel_Term(void);
void UbTeamSel_Draw(void);
void UbTeamSel_Update(void);
void UbTeamSel_Input(s32 *result);
void UbTeamSel_UpdateEnd(void);
s32 UbTeamSel_Run(s32 section);
# 9 "/src/src/menu/menu_m_b.c" 2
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
# 10 "/src/src/menu/menu_m_b.c" 2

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
# 12 "/src/src/menu/menu_m_b.c" 2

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
# 14 "/src/src/menu/menu_m_b.c" 2
# 25 "/src/src/menu/menu_m_b.c"
UbTeamSel * __ptr32 __uptr gUbTeamSel = 0;


typedef struct UbCommonRes {
               void * __ptr32 __uptr boot;
               u32 * __ptr32 __uptr data[3];
} UbCommonRes;
extern UbCommonRes * __ptr32 __uptr gCommonRes;





void UbTeamSel_SumCost(s32 skipCur) {
    s32 i;

    if (gUbTeamSel->flags & 0x20) {
        gUbTeamSel->sel->cost = 0;
        for (i = 0; i < gUbTeamSel->sel->memberCount; i++) {
            if (i != gUbTeamSel->sel->cur || !skipCur) {
                gUbTeamSel->sel->cost += ChrTbl_GetCost(gUbTeamSel->sel->team.member[i].chara);
            }
        }
    }
}


s32 UbTeamSel_IsCharaFree(s32 chara) {
    s32 ok = 1;
    s32 i;

    for (i = 0; i < gUbTeamSel->sel->memberCount; i++) {
        if (i != gUbTeamSel->sel->cur) {
            if (ChrTbl_IsRelated(chara, gUbTeamSel->sel->team.member[i].chara)) {
                ok = 0;
            }
        }
    }
    return ok;
}


s32 UbTeamSel_FitsDp(s32 chara) {
    UbTeamSel * __ptr32 __uptr w = gUbTeamSel;

    if (!(w->flags & 0x20)) {
        return 1;
    }
    if (chara == 0xA1 || chara == 0xA3) {
        return 1;
    }
    return gUbTeamSel->sel->cost + ChrTbl_GetCost(chara) <= w->dpMax;
}


void UbTeamSel_RemoveMember(s32 idx) {
    s32 i;

    memset(&gUbTeamSel->sel->team.member[idx], 0, sizeof(UbMember));
    gUbTeamSel->sel->team.member[idx].chara = -1;
    if (idx < gUbTeamSel->sel->memberCount) {
        for (i = idx; i < gUbTeamSel->sel->memberCount - 1; i++) {
            gUbTeamSel->sel->team.member[i] = gUbTeamSel->sel->team.member[i + 1];
        }
        memset(&gUbTeamSel->sel->team.member[gUbTeamSel->sel->memberCount - 1], 0, sizeof(UbMember));
        gUbTeamSel->sel->team.member[gUbTeamSel->sel->memberCount - 1].chara = -1;
    }
}


void UbTeamSel_SetChips(void) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = gUbTeamSel->grid[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7 + i].id;
        MTexRes * __ptr32 __uptr res;

        gUbTeamSel->sel->chip[1][i] = gUbTeamSel->sel->chip[0][i];
        gUbTeamSel->sel->chip[0][i] = id;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->chips) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->chips))[id + 1] >> 2) << 2));
        gUbTeamSel->texC[18 + i] = gUbTeamSel->texC[slot[i]];
        gUbTeamSel->texC[slot[i]] = res->tex;
    }
}


void UbTeamSel_SetFormChips(void) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id;
        MTexRes * __ptr32 __uptr res;

        if (i < (gUbTeamSel->grid[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7 + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col]).formCount) {
            id = (gUbTeamSel->grid[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7 + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col]).form[i];
        } else {
            id = 0xA4;
        }
        gUbTeamSel->sel->chip[1][i] = gUbTeamSel->sel->chip[0][i];
        gUbTeamSel->sel->chip[0][i] = id;
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->chips) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->chips))[id + 1] >> 2) << 2));
        gUbTeamSel->texC[18 + i] = gUbTeamSel->texC[slot[i]];
        gUbTeamSel->texC[slot[i]] = res->tex;
    }
}





void UbTeamSel_SetTeamTex(void) {
    s32 slot[5] = { 1, 4, 5, 6, 7 };
    s32 i;

    if (gUbTeamSel->flags & 0x20) {
        gUbTeamSel->sel->cost = 0;
    }
    for (i = 0; i < 5; i++) {
        gUbTeamSel->texB[slot[i]] = 0;
        if (i < gUbTeamSel->sel->memberCount) {
            s32 id = gUbTeamSel->sel->team.member[i].chara;
            MTexRes * __ptr32 __uptr res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->chips) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->chips))[id + 1] >> 2) << 2));

            gUbTeamSel->texB[slot[i]] = res->tex;
            if (gUbTeamSel->flags & 0x20) {
                gUbTeamSel->sel->cost += ChrTbl_GetCost(id);
            }
        } else if (i >= gUbTeamSel->teamMax) {
            MTexRes * __ptr32 __uptr res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->chips) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->chips))[0xA4 + 1] >> 2) << 2));

            gUbTeamSel->texB[slot[i]] = res->tex;
        }
    }
}


void UbTeamSel_UpdateFaceLoad(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gUbTeamSel->loadState) {
    case 5:
        gUbTeamSel->loadState = 6;
        break;
    case 6:
        if (gUbTeamSel->sel->flags & 1) {
            gUbTeamSel->sel->flags ^= 1;
        }
        gUbTeamSel->loadState = 1;
        break;
    case 1:
        File_CancelRequests();
        if (gUbTeamSel->sel->chara < 0) {
            gUbTeamSel->sel->flags |= 0x400;
            gUbTeamSel->sel->flags |= 2;
            gUbTeamSel->loadState = 4;
        } else {
            ({ __auto_type __r2l1 = (gUbTeamSel->faceFile); __auto_type __r2l2 = (Port_Beta8PortraitResolve((gUbTeamSel->sel->chara),(0),((gUbTeamSel->sel->chara<=160?gUbTeamSel->sel->chara:0)+0x2F9))); File_Request(__r2l2, __r2l1, 0x20800); });
            gUbTeamSel->loadState = 2;
        }
        break;
    case 2:
        if (File_UpdateRequests()) {
            gUbTeamSel->loadState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gUbTeamSel->faceFile, gUbTeamSel->faceRes, 0);
        res = gUbTeamSel->faceRes;
        Res_RelocateOffsets(&res, res, res);
        gUbTeamSel->texA[17] = ((res)->tex + (0) * 0x40);
        gUbTeamSel->sel->flags |= 2;
        gUbTeamSel->loadState = 4;
        break;
    case 4:
        if (gUbTeamSel->sel->flags & 1) {
            gUbTeamSel->texA[17] = 0;
            gUbTeamSel->loadState = 6;
        }
        break;
    }
}


void UbTeamSel_RequestFace(void) {
    if (gUbTeamSel->sel->flags & 2) {
        gUbTeamSel->sel->flags ^= 2;
    } else {
        gUbTeamSel->loadState = 5;
    }
    if (gUbTeamSel->sel->flags & 0x400) {
        gUbTeamSel->sel->flags ^= 0x400;
    }
    gUbTeamSel->sel->flags |= 1;
}


void UbTeamSel_ClipGoto(s32 movie, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gUbTeamSel->flash[movie];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col);
        break;
    case 1:
        sprintf(name, "mc_chara_chip_%03d", (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form);
        break;
    case 2:
        sprintf(name, "mc_custom_plate_%d", (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate + 1);
        break;
    case 5:
        sprintf(name, "mc_color_plate_%d", (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color + 1);
        break;
    case 6:
        switch (gUbTeamSel->sel->cur) {
        case 5:
            sprintf(name, "mc_menu_plate");
            break;
        default:
            sprintf(name, "mc_team_%d", gUbTeamSel->sel->cur);
            break;
        }
        break;
    case 3:
        return;
    case 4:
    default:

        break;
    }
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}






void UbTeamSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 j;

    gUbTeamSel = Heap_Alloc(sizeof(UbTeamSel), 0x20, 0, 2);
    memset(gUbTeamSel, 0, sizeof(UbTeamSel));
    gUbTeamSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc3) + ((((u32 * __ptr32 __uptr )(gMenuArc3))[section] >> 2) << 2));
    gUbTeamSel->res = Sprite_Unpack(gUbTeamSel->pack, 0, 0);
    switch (((UbProgress * __ptr32 __uptr )gProgress)->dpRule) {
    case 0:
        break;
    case 1:
        gUbTeamSel->flags |= 0x20;
        gUbTeamSel->dpLevel = ((UbProgress * __ptr32 __uptr )gProgress)->dpRule - 1;
        gUbTeamSel->dpMax = 10;
        break;
    case 2:
        gUbTeamSel->flags |= 0x20;
        gUbTeamSel->dpLevel = ((UbProgress * __ptr32 __uptr )gProgress)->dpRule - 1;
        gUbTeamSel->dpMax = 15;
        break;
    case 3:
        gUbTeamSel->flags |= 0x20;
        gUbTeamSel->dpLevel = ((UbProgress * __ptr32 __uptr )gProgress)->dpRule - 1;
        gUbTeamSel->dpMax = 20;
        break;
    }
    gUbTeamSel->teamMax = ((UbProgress * __ptr32 __uptr )gProgress)->teamSize;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[32] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[33] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texA[0] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texA[1] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texA[11] = ((res)->tex + (2) * 0x40);
    gUbTeamSel->texA[12] = ((res)->tex + (3) * 0x40);
    gUbTeamSel->texA[13] = ((res)->tex + (4) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texA[8] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texA[9] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texA[18] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[34] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texA[2] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texA[3] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texA[4] = ((res)->tex + (3) * 0x40);
    gUbTeamSel->texA[14] = ((res)->tex + (5) * 0x40);
    gUbTeamSel->texA[15] = ((res)->tex + (6) * 0x40);
    gUbTeamSel->texA[16] = ((res)->tex + (8) * 0x40);
    if (gUbTeamSel->flags & 0x20) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gUbTeamSel->texA[5] = ((res)->tex + (0) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gUbTeamSel->texA[6] = ((res)->tex + (0) * 0x40);
        gUbTeamSel->texA[7] = ((res)->tex + (1) * 0x40);
    }
    Flash_Create(&gUbTeamSel->flash[0], ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[31] >> 2) << 2)), gUbTeamSel->texA);
    Flash_Play(&gUbTeamSel->flash[0], 1);
    if (gUbTeamSel->flags & 0x20) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gUbTeamSel->texC[9] = ((res)->tex + (2) * 0x40);
        gUbTeamSel->texB[2] = ((res)->tex + (2) * 0x40);
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texC[0] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texC[2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texC[1] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texC[4] = ((res)->tex + (2) * 0x40);
    gUbTeamSel->texC[5] = ((res)->tex + (4) * 0x40);
    gUbTeamSel->texC[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texC[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texC[3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texC[10] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texC[17] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texD[4] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texB[3] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texB[3] = ((res)->tex + (0) * 0x40);
    Flash_Create(&gUbTeamSel->flash[2], ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[11] >> 2) << 2)), gUbTeamSel->texC);
    Flash_Play(&gUbTeamSel->flash[2], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texD[9] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texD[0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texD[7] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texD[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texD[2] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texD[5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texD[6] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texD[8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texD[10] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texD[1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gUbTeamSel->flash[3], ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[17] >> 2) << 2)), gUbTeamSel->texD);
    Flash_Play(&gUbTeamSel->flash[3], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texB[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texB[8] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texB[11] = ((res)->tex + (1) * 0x40);
    gUbTeamSel->texB[10] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texB[9] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->texB[12] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gUbTeamSel->flash[1], ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[21] >> 2) << 2)), gUbTeamSel->texB);
    Flash_Play(&gUbTeamSel->flash[1], 1);
    ItemPanel_Init(((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[22] >> 2) << 2)), 0);
    gUbTeamSel->msgText = ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[25] >> 2) << 2));
    gUbTeamSel->subtitles = ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[26] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[23] >> 2) << 2)), gUbTeamSel->msgText, 1, 0);
    MsgWin_Open();
    ItemHelp_Init(((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[24] >> 2) << 2)));
    gUbTeamSel->items = ((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    gUbTeamSel->nameText = ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[28] >> 2) << 2));
    gUbTeamSel->formText = ((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[29] >> 2) << 2));

    Port_Beta8PatchPowerText(gUbTeamSel->formText);

    gUbTeamSel->chips = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[27] >> 2) << 2));
    for (i = 0; i < 165; i++) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gUbTeamSel->chips) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->chips))[i + 1] >> 2) << 2));
        Res_RelocateOffsets(&res, res, res);
    }
    gUbTeamSel->grid = (UbCell * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gUbTeamSel->res) + ((((u32 * __ptr32 __uptr )(gUbTeamSel->res))[30] >> 2) << 2)) + 0x10);
    gUbTeamSel->gridCount = gUbTeamSel->res[gUbTeamSel->res[30] >> 2];
    ChrGrid_Build(&gUbTeamSel->gridOutCount, gUbTeamSel->gridBuf, &gUbTeamSel->gridCount, gUbTeamSel->grid, 0, 0);
    gUbTeamSel->gridCount = gUbTeamSel->gridOutCount;
    gUbTeamSel->grid = gUbTeamSel->gridBuf;
    {
        s32 cols = 7;
        s32 cols2 = 7;

        gUbTeamSel->rows = gUbTeamSel->gridCount / cols;
        if (gUbTeamSel->gridCount % cols2) {
            gUbTeamSel->rows++;
        }
    }
    gUbTeamSel->faceFile = Heap_Alloc(0x20800, 0x40, 0, 2);
    gUbTeamSel->faceRes = Heap_Alloc(0x20800, 0x20, 0, 2);
    gUbTeamSel->sel = &gUbTeamSel->state;
    gUbTeamSel->sel->team = ((UbProgress * __ptr32 __uptr )gProgress)->team;
    gUbTeamSel->loadState = 4;

    for (j = 0; j < 5; j++) {
        if (!ChrGrid_IsSelectable(gUbTeamSel->grid,
                                  gUbTeamSel->sel->team.member[j].col + gUbTeamSel->sel->team.member[j].row * 7)) {
            memset(&gUbTeamSel->sel->team.member[j], 0, sizeof(UbMember));
            gUbTeamSel->sel->team.member[j].col = 0;
            ((UbProgress * __ptr32 __uptr )gProgress)->team.member[j] = gUbTeamSel->sel->team.member[j];
        }
    }
    UbTeamSel_SetChips();
    gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
    for (j = 0; j < 5; j++) {
        gUbTeamSel->sel->team.member[j].chara = -1;
    }
    for (i = 0; i < 2; i++) {
        gUbTeamSel->blink[i] = Rand_Range(0x20);
    }
    gUbTeamSel->voiceLine = -1;
    ({ __auto_type __r2l3 = (gUbTeamSel->faceFile); __auto_type __r2l4 = (Port_Beta8PortraitResolve((gUbTeamSel->sel->chara),(0),((gUbTeamSel->sel->chara<=160?gUbTeamSel->sel->chara:0)+0x2F9))); File_LoadSync(__r2l4, __r2l3, 0x20800); });
    Sprite_Unpack(gUbTeamSel->faceFile, gUbTeamSel->faceRes, 0);
    res = gUbTeamSel->faceRes;
    Res_RelocateOffsets(&res, res, res);
    gUbTeamSel->texA[17] = ((res)->tex + (0) * 0x40);
    gUbTeamSel->sel->flags |= 2;
    TextBox_Init(&gUbTeamSel->box[0], gUbTeamSel->nameText, 1);
    TextBox_SetUnk80(&gUbTeamSel->box[0], 1);
    TextBox_Init(&gUbTeamSel->box[1], gUbTeamSel->formText, 3);
    TextBox_SetUnk80(&gUbTeamSel->box[1], 1);
}


void UbTeamSel_Term(void) {
    s32 i;

    ItemHelp_Term();
    MsgWin_Term();
    ItemPanel_Term(0);
    for (i = 0; i < 4; i++) {
        Flash_Destroy(&gUbTeamSel->flash[i]);
    }
    if (gUbTeamSel->faceRes != 0) {
        Heap_Free(gUbTeamSel->faceRes);
        gUbTeamSel->faceRes = 0;
    }
    if (gUbTeamSel->faceFile != 0) {
        Heap_Free(gUbTeamSel->faceFile);
        gUbTeamSel->faceFile = 0;
    }
    if (gUbTeamSel->res != 0) {
        Heap_Free(gUbTeamSel->res);
        gUbTeamSel->res = 0;
    }
    if (gUbTeamSel != 0) {
        Heap_Free(gUbTeamSel);
        gUbTeamSel = 0;
    }
}


void UbTeamSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char name2[64];
    s32 i;
    MFlash * __ptr32 __uptr flash;
    s32 chara;
    s32 cost;

    Sprite_DrawPicture(gUbTeamSel->bg, 0, 0, 0x80);
    flash = &gUbTeamSel->flash[0];
    for (i = 0; i < 2; i++) {

        sprintf(name, "mc_guide_%02dgo", i + 17);
        sprintf(name2, "mc_guide_%02dgo_eye", i + 17);
        Flash_FindLabel(flash, name, name2, &ref);
        FlashAnim_Blink(flash, &ref, &gUbTeamSel->blink[i], 0);
        sprintf(name2, "mc_guide_%02dgo_mouth", i + 17);
        Flash_FindLabel(flash, name, name2, &ref);
        if (gUbTeamSel->talker == i) {
            FlashAnim_Talk(flash, &ref, &gUbTeamSel->talk[i], 0);
        } else {
            FlashAnim_ShowNext2(flash, &ref, 0);
        }
    }
    if ((gUbTeamSel->sel->flags & (0x400 | 2)) == 2) {
        gUbTeamSel->faceAlpha += 0x999999p-27f;
        if (gUbTeamSel->faceAlpha >= 0x800000p-23f) {
            gUbTeamSel->faceAlpha = 0x800000p-23f;
        }
    } else {
        gUbTeamSel->faceAlpha = 0x0p0f;
    }
    Flash_FindLabel(flash, 0, "mc_single_chara_l", &ref);
    Flash_ClipSetAlpha(flash, &ref, gUbTeamSel->faceAlpha);
    Flash_FindLabel(flash, 0, "mc_name_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gUbTeamSel->sel->chara, &gUbTeamSel->box[0]);
    Flash_FindLabel(flash, 0, "mc_form_text_l", &ref);
    TextBox_AttachLine(flash, &ref, 0, 0, gUbTeamSel->sel->chara, &gUbTeamSel->box[1]);
    if (gUbTeamSel->flags & 0x20) {
        uv.x0 = (gUbTeamSel->dpLevel % 2) * 0x40;
        uv.y0 = (gUbTeamSel->dpLevel / 2) * 0x20;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x20;
        Flash_FindLabel(flash, 0, "mc_dp_max_l", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Num_Draw(flash, "mc_dp_total_l_%d", 0, 2, gUbTeamSel->sel->cost, 0x20, 0x40, 1);
    }
    flash = &gUbTeamSel->flash[3];
    uv.x0 = 0x20;
    uv.x1 = 0x40;
    uv.y0 = 0;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_yajirusi", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    for (i = 0; i < 4; i++) {

        uv.x0 = 0;
        uv.x1 = 0x100;
        uv.y0 = i * 0x20;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_custom_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetColor(flash, &ref, i < gUbTeamSel->plateCount ? 0x800000p-23f : 0x999999p-25f);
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
        uv.x1 = uv.x0 + 0x40;
        uv.y0 = (i / 2) * 0x20;
        uv.y1 = uv.y0 + 0x20;
        sprintf(name, "mc_color_plate_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        if (i < gUbTeamSel->colorCount) {
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            switch (gUbTeamSel->colorCount) {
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
    flash = &gUbTeamSel->flash[2];
    uv.x0 = 0;
    uv.x1 = 0x40;
    uv.y0 = 0;
    uv.y1 = 0x20;
    Flash_FindLabel(flash, 0, "mc_plate_text", &ref);
    Flash_ClipSetUv(flash, &ref, &uv);
    if (gUbTeamSel->rows >= 2) {
        for (i = 0; i < 2; i++) {
            uv.x0 = i * 0x20;
            uv.y0 = 0x20;
            uv.x1 = uv.x0 + 0x20;
            uv.y1 = 0x40;
            Flash_FindLabel(flash, i ? "mc_yajirusi_down" : "mc_yajirusi_up",
                            i ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, 0, i ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
            if (gUbTeamSel->sel->flags & 0x40) {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
        }
    } else {
        for (i = 0; i < 2; i++) {
            Flash_FindLabel(flash, 0, i ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    Flash_FindLabel(flash, 0, "mc_chara_mask", &ref);
    if (gUbTeamSel->sel->mask != 0) {
        Flash_ClipSetFlags(flash, &ref, 0x102, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 0x102, 0);
    }
    for (i = 0; i < 14; i++) {

        sprintf(name, "mc_chara_chip_%03d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gUbTeamSel->sel->mask);
        {
            s32 cols = 7;

            chara = gUbTeamSel->sel->chip[i / cols][i % cols];
        }
        if (gUbTeamSel->flags & 0x20) {
            if (chara < 0xA1) {
                cost = ChrTbl_GetCost(chara);
            } else {
                cost = 0;
            }
            sprintf(name2, "mc_chara_%03d", i);
            Flash_FindLabel(flash, name, name2, &ref);
            if (gUbTeamSel->sel->cost + cost > gUbTeamSel->dpMax) {
                Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
            } else if (chara < 0xA1) {
                ({ __auto_type __r2l5 = (UbTeamSel_IsCharaFree(chara) ? 0x800000p-23f : 0xccccccp-25f); __auto_type __r2l6 = (&ref); __auto_type __r2l7 = (flash); Flash_ClipSetColor(__r2l7, __r2l6, __r2l5); });
            } else {
                Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
            }
            sprintf(name2, "mc_dp_num_%03d", i);
            Flash_FindLabel(flash, name, name2, &ref);
            if (chara < 0xA1) {
                uv.x0 = (cost % 4) * 0x20;
                uv.x1 = uv.x0 + 0x20;
                uv.y0 = (cost / 4) * 0x20;
                uv.y1 = uv.y0 + 0x20;
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        } else {
            sprintf(name2, "mc_chara_%03d", i);
            Flash_FindLabel(flash, name, name2, &ref);
            if (chara < 0xA1) {
                ({ __auto_type __r2l8 = (UbTeamSel_IsCharaFree(chara) ? 0x800000p-23f : 0xccccccp-25f); __auto_type __r2l9 = (&ref); __auto_type __r2l10 = (flash); Flash_ClipSetColor(__r2l10, __r2l9, __r2l8); });
            } else {
                Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
            }
        }
    }
    flash = &gUbTeamSel->flash[1];
    for (i = 0; i < 5; i++) {

        sprintf(name, "mc_team_%d", i);
        uv.x0 = (i % 4) * 0x40;
        uv.x1 = uv.x0 + 0x40;
        uv.y0 = (i / 4) * 0x48;
        uv.y1 = uv.y0 + 0x48;
        sprintf(name2, "mc_team_plate_%d", i);
        Flash_FindLabel(flash, name, name2, &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        sprintf(name2, "mc_dp_num_%03d", i);
        Flash_FindLabel(flash, name, name2, &ref);
        if (i < gUbTeamSel->sel->memberCount) {
            cost = ChrTbl_GetCost(gUbTeamSel->sel->team.member[i].chara);
            uv.x0 = (cost % 4) * 0x20;
            uv.x1 = uv.x0 + 0x20;
            uv.y0 = (cost / 4) * 0x20;
            uv.y1 = uv.y0 + 0x20;
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }

    for (i = 0; i < 4; i++) Port_CostumeNumberUvs(&gUbTeamSel->flash[i]);

    Flash_Draw(&gUbTeamSel->flash[0]);
    Flash_Draw(&gUbTeamSel->flash[1]);
    Flash_Draw(&gUbTeamSel->flash[2]);
    Font_FlushAll();
    Flash_Draw(&gUbTeamSel->flash[3]);
    MsgWin_Draw(0, 0, gUbTeamSel->voiceLine);
    ItemPanel_Draw(0);
    ItemHelp_Draw(gUbTeamSel->help);
}


void UbTeamSel_Update(void) {
    s32 i;

    for (i = 0; i < 4; i++) {
        Flash_Advance(&gUbTeamSel->flash[i]);
    }
    ItemPanel_Update(0);
    if (gUbTeamSel->sel->mask != 0 && (gUbTeamSel->flash[2].trig & 1)) {
        gUbTeamSel->sel->mask = 0;
    }
}






void UbTeamSel_Input(s32 *result) {
    if (!(gUbTeamSel->flash[0].flags & 2)) {
        return;
    }
    if (!(gUbTeamSel->flags & 2)) {
        UbTeamSel_ClipGoto(2, 0, "fl_on_start");
        gUbTeamSel->flags |= 2;
    }
    switch (gUbTeamSel->sel->step) {
    case 0:
        if (gPad[0].gameRepeat & 1) {
            UbTeamSel_ClipGoto(2, 0, "fl_off_start");
            ChrGrid_MoveLeft(gUbTeamSel->grid, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col, (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row);
            UbTeamSel_ClipGoto(2, 0, "fl_on_start");
            gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
            UbTeamSel_RequestFace();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 2) {
            UbTeamSel_ClipGoto(2, 0, "fl_off_start");
            ChrGrid_MoveRight(gUbTeamSel->grid, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col, (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row);
            UbTeamSel_ClipGoto(2, 0, "fl_on_start");
            gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
            UbTeamSel_RequestFace();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 8) {
            if (gUbTeamSel->rows >= 2) {
                Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_reel_down", 1);
                gUbTeamSel->sel->mask = 1;
                UbTeamSel_ClipGoto(2, 0, "fl_off_start");
                ChrGrid_MoveUp(gUbTeamSel->grid, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row, gUbTeamSel->rows);
                UbTeamSel_ClipGoto(2, 0, "fl_on_start");
                UbTeamSel_SetChips();
                gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
                UbTeamSel_RequestFace();
                Snd_PlaySe(2, 2);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (gUbTeamSel->rows >= 2) {
                Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_reel_up", 1);
                gUbTeamSel->sel->mask = 1;
                UbTeamSel_ClipGoto(2, 0, "fl_off_start");
                ChrGrid_MoveDown(gUbTeamSel->grid, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row, gUbTeamSel->rows);
                UbTeamSel_ClipGoto(2, 0, "fl_on_start");
                UbTeamSel_SetChips();
                gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
                UbTeamSel_RequestFace();
                Snd_PlaySe(2, 1);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            if (UbTeamSel_FitsDp(gUbTeamSel->sel->chara)) {
                if ((gUbTeamSel->grid[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7 + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col]).formCount != 0) {
                    gUbTeamSel->sel->flags |= 0x40;
                    if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form >= (gUbTeamSel->grid[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7 + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col]).formCount) {
                        (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form = 0;
                    }
                    Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_form", 1);
                    gUbTeamSel->sel->mask = 1;
                    UbTeamSel_ClipGoto(2, 0, "fl_off_start");
                    UbTeamSel_ClipGoto(2, 1, "fl_on_start");
                    UbTeamSel_SetFormChips();
                    gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form];
                    UbTeamSel_RequestFace();
                    gUbTeamSel->sel->step = 1;
                    Snd_PlaySe(2, 0x29);
                } else if (UbTeamSel_IsCharaFree(gUbTeamSel->sel->chara)) {
                    Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_custom_in", 1);
                    UbTeamSel_ClipGoto(2, 0, "fl_ok");
                    gUbTeamSel->plateCount = (gUbTeamSel->flags & 0x40) ? 1 : 4;
                    if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate >= gUbTeamSel->plateCount) {
                        (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate = 0;
                    }
                    UbTeamSel_ClipGoto(3, 2, "fl_on_start");
                    gUbTeamSel->colorCount = ChrTbl_WrapCostume(gUbTeamSel->sel->chara, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color);
                    gUbTeamSel->sel->step = 2;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            gUbTeamSel->sel->mask = 0;
            if (gUbTeamSel->sel->memberCount != 0) {

                Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_out", 1);
                Flash_GotoLabel(&gUbTeamSel->flash[1], "fl_in", 1);
                UbTeamSel_ClipGoto(2, 0, "fl_off_start");
                UbTeamSel_ClipGoto(1, 6, "fl_on_start");
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]) = gUbTeamSel->backup;
                gUbTeamSel->sel->chara = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara;
                UbTeamSel_RequestFace();
                UbTeamSel_SumCost(0);
                gUbTeamSel->sel->step = 6;
            } else {
                ColorFade_StartOut(0, 0, 0, 0x14);
                *result = 0;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 1:
        if (gPad[0].gameRepeat & 1) {
            UbTeamSel_ClipGoto(2, 1, "fl_off_start");
            ChrGrid_PrevForm(gUbTeamSel->sel->chip[0], &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form);
            UbTeamSel_ClipGoto(2, 1, "fl_on_start");
            gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form];
            UbTeamSel_RequestFace();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gameRepeat & 2) {
            UbTeamSel_ClipGoto(2, 1, "fl_off_start");
            ChrGrid_NextForm(gUbTeamSel->sel->chip[0], &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form);
            UbTeamSel_ClipGoto(2, 1, "fl_on_start");
            gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form];
            UbTeamSel_RequestFace();
            Snd_PlaySe(2, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            if (UbTeamSel_FitsDp(gUbTeamSel->sel->chara)) {
                if (UbTeamSel_IsCharaFree(gUbTeamSel->sel->chara)) {
                    Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_custom_in", 1);
                    UbTeamSel_ClipGoto(2, 1, "fl_ok");
                    gUbTeamSel->plateCount = (gUbTeamSel->flags & 0x40) ? 1 : 4;
                    if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate >= gUbTeamSel->plateCount) {
                        (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate = 0;
                    }
                    UbTeamSel_ClipGoto(3, 2, "fl_on_start");
                    gUbTeamSel->colorCount = ChrTbl_WrapCostume(gUbTeamSel->sel->chara, &(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color);
                    gUbTeamSel->sel->step = 2;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {
            gUbTeamSel->sel->flags ^= 0x40;
            Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_form", 1);
            gUbTeamSel->sel->mask = 1;
            UbTeamSel_ClipGoto(2, 1, "fl_off_start");
            UbTeamSel_ClipGoto(2, 0, "fl_on_start");
            UbTeamSel_SetChips();
            gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
            UbTeamSel_RequestFace();
            gUbTeamSel->sel->step = 0;
            Snd_PlaySe(2, 0x29);
        }
        break;
    case 2:
        if (gPad[0].gameRepeat & 8) {
            if (gUbTeamSel->plateCount >= 2) {
                UbTeamSel_ClipGoto(3, 2, "fl_off_start");
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate--;
                if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate < 0) {
                    (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate = gUbTeamSel->plateCount - 1;
                }
                UbTeamSel_ClipGoto(3, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gameRepeat & 4) {
            if (gUbTeamSel->plateCount >= 2) {
                UbTeamSel_ClipGoto(3, 2, "fl_off_start");
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate++;
                if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate >= gUbTeamSel->plateCount) {
                    (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate = 0;
                }
                UbTeamSel_ClipGoto(3, 2, "fl_on_start");
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 2) {

            if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate > 0) {
                UbTeamSel_ClipGoto(3, 2, "fl_ok");
                ItemPanel_SetChara(0, gUbTeamSel->sel->chara, (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7, (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate - 1, 0);
                ItemPanel_Show(0);
                gUbTeamSel->sel->flags |= 0x800;
                gUbTeamSel->sel->step = 3;
                Snd_PlaySe(1, 0);
            }
        } else if (gPad[0].gamePressed & 0x200) {
            Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_color_in", 1);
            UbTeamSel_ClipGoto(3, 2, "fl_ok");
            UbTeamSel_ClipGoto(3, 5, "fl_on_start");
            gUbTeamSel->sel->step = 5;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_custom_cansel", 1);
            UbTeamSel_ClipGoto(3, 2, "fl_off_start");
            if (gUbTeamSel->sel->flags & 0x40) {
                UbTeamSel_ClipGoto(2, 1, "fl_on_start");
                gUbTeamSel->sel->step = 1;
            } else {
                UbTeamSel_ClipGoto(2, 0, "fl_on_start");
                gUbTeamSel->sel->step = 0;
            }
            Snd_PlaySe(1, 2);
        }
        break;
    case 3: {
        s32 item = ItemPanel_Input(0, 0);

        if (item > 0) {
            ItemHelp_Open();
            gUbTeamSel->help = item - 1;
            gUbTeamSel->sel->step = 4;
        } else if (item < 0) {
            ItemPanel_Hide(0);
            UbTeamSel_ClipGoto(3, 2, "fl_on_start");
            gUbTeamSel->sel->step = 2;
        }
        break;
    }
    case 4:
        if (gPad[0].gamePressed & 0x600) {
            ItemHelp_Close();
            gUbTeamSel->sel->step = 3;
            Snd_PlaySe(1, 2);
        }
        break;
    case 5:
        if (gPad[0].gameRepeat & 1) {
            UbTeamSel_ClipGoto(3, 5, "fl_off_start");
            (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color--;
            if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color < 0) {
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color = gUbTeamSel->colorCount - 1;
            }
            UbTeamSel_ClipGoto(3, 5, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 2) {
            UbTeamSel_ClipGoto(3, 5, "fl_off_start");
            (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color++;
            if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color >= gUbTeamSel->colorCount) {
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).color = 0;
            }
            UbTeamSel_ClipGoto(3, 5, "fl_on_start");
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {

            gUbTeamSel->sel->mask = 0;
            Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_color_ok", 1);
            Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_out", 1);
            Flash_GotoLabel(&gUbTeamSel->flash[1], "fl_in", 1);
            UbTeamSel_ClipGoto(3, 5, "fl_ok");
            UbTeamSel_ClipGoto(3, 2, "fl_off_start");
            if (gUbTeamSel->sel->flags & 0x40) {
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).form];
                if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate != 0) {
                    (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).items = ((UbSave * __ptr32 __uptr )gSaveData)->custom[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7].set[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate - 1];
                } else {
                    memset(&(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).items, 0, sizeof(UbItemSet));
                }
                UbTeamSel_ClipGoto(2, 1, "fl_off_start");
            } else {
                (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
                if ((gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate != 0) {
                    (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).items = ((UbSave * __ptr32 __uptr )gSaveData)->custom[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col + (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).row * 7].set[(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).plate - 1];
                } else {
                    memset(&(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).items, 0, sizeof(UbItemSet));
                }
                UbTeamSel_ClipGoto(2, 0, "fl_off_start");
            }
            UbTeamSel_ClipGoto(1, 6, "fl_off_start");
            if (gUbTeamSel->sel->cur == gUbTeamSel->sel->memberCount) {

                gUbTeamSel->sel->memberCount = gUbTeamSel->sel->cur + 1;
                gUbTeamSel->sel->cur = gUbTeamSel->sel->memberCount;
                if (gUbTeamSel->sel->cur >= gUbTeamSel->teamMax) {
                    gUbTeamSel->sel->cur = 5;
                }
            }
            UbTeamSel_SetTeamTex();
            UbTeamSel_ClipGoto(1, 6, "fl_on_start");
            if (gUbTeamSel->sel->cur == 5) {
                gUbTeamSel->sel->chara = gUbTeamSel->sel->team.member[0].chara;
                UbTeamSel_RequestFace();
            }
            if (gUbTeamSel->sel->flags & 0x40) {
                gUbTeamSel->sel->flags ^= 0x40;
            }
            if (gUbTeamSel->sel->flags & 0x80) {
                gUbTeamSel->sel->flags ^= 0x80;
            }
            gUbTeamSel->sel->step = 6;
            Snd_PlaySe(1, 1);
        } else if (gPad[0].gamePressed & 0x400) {
            Flash_GotoLabel(&gUbTeamSel->flash[3], "fl_color_cansel", 1);
            UbTeamSel_ClipGoto(3, 5, "fl_off_start");
            UbTeamSel_ClipGoto(3, 2, "fl_on_start");
            gUbTeamSel->sel->step = 2;
            Snd_PlaySe(1, 2);
        }
        break;
    case 6:
        if (gPad[0].gameRepeat & 1) {
            UbTeamSel_ClipGoto(1, 6, "fl_off_start");
            gUbTeamSel->sel->cur--;
            if (gUbTeamSel->sel->cur < 0) {
                gUbTeamSel->sel->cur = 5;
            } else if (gUbTeamSel->sel->cur > gUbTeamSel->sel->memberCount) {
                gUbTeamSel->sel->cur = gUbTeamSel->sel->memberCount;
                if (gUbTeamSel->sel->cur >= gUbTeamSel->teamMax) {
                    gUbTeamSel->sel->cur = gUbTeamSel->teamMax - 1;
                }
            }
            UbTeamSel_ClipGoto(1, 6, "fl_on_start");
            if (gUbTeamSel->sel->cur == 5) {
                gUbTeamSel->sel->chara = gUbTeamSel->sel->team.member[0].chara;
            } else {
                gUbTeamSel->sel->chara = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara;
            }
            UbTeamSel_RequestFace();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gameRepeat & 2) {
            UbTeamSel_ClipGoto(1, 6, "fl_off_start");
            gUbTeamSel->sel->cur++;
            if (gUbTeamSel->sel->cur > 5) {
                gUbTeamSel->sel->cur = 0;
            } else if (gUbTeamSel->sel->cur > gUbTeamSel->sel->memberCount) {
                gUbTeamSel->sel->cur = 5;
            } else if (gUbTeamSel->sel->cur >= gUbTeamSel->teamMax) {
                gUbTeamSel->sel->cur = 5;
            }
            UbTeamSel_ClipGoto(1, 6, "fl_on_start");
            if (gUbTeamSel->sel->cur == 5) {
                gUbTeamSel->sel->chara = gUbTeamSel->sel->team.member[0].chara;
            } else {
                gUbTeamSel->sel->chara = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara;
            }
            UbTeamSel_RequestFace();
            Snd_PlaySe(1, 0);
        } else if (gPad[0].gamePressed & 0x200) {
            if (gUbTeamSel->sel->cur != 5) {

                UbTeamSel_SumCost(1);
                Flash_GotoLabel(&gUbTeamSel->flash[1], "fl_out", 1);
                Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_in", 1);
                UbTeamSel_ClipGoto(1, 6, "fl_ok");
                UbTeamSel_ClipGoto(2, 0, "fl_on_start");
                UbTeamSel_SetChips();
                gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
                UbTeamSel_RequestFace();
                gUbTeamSel->backup = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]);
                gUbTeamSel->sel->step = 0;
                Snd_PlaySe(1, 1);
            } else if (gUbTeamSel->sel->memberCount != 0) {

                Flash_GotoLabel(&gUbTeamSel->flash[1], "fl_out", 1);
                UbTeamSel_ClipGoto(1, 6, "fl_ok");
                gUbTeamSel->endStep = 1;
                Snd_PlaySe(1, 1);
            } else {
                Snd_PlaySe(1, 7);
            }
        } else if (gPad[0].gamePressed & 0x400) {

            if (gUbTeamSel->sel->memberCount == 1) {
                Flash_GotoLabel(&gUbTeamSel->flash[1], "fl_out", 1);
                Flash_GotoLabel(&gUbTeamSel->flash[2], "fl_in", 1);
                UbTeamSel_ClipGoto(1, 6, "fl_ok");
                gUbTeamSel->sel->cur = 0;
                UbTeamSel_ClipGoto(2, 0, "fl_on_start");
                UbTeamSel_SetChips();
                gUbTeamSel->sel->chara = gUbTeamSel->sel->chip[0][(gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).col];
                UbTeamSel_RequestFace();
                gUbTeamSel->sel->step = 0;
            } else if (gUbTeamSel->sel->cur == 5) {
                UbTeamSel_RemoveMember(gUbTeamSel->sel->memberCount - 1);
            } else if (gUbTeamSel->sel->cur == gUbTeamSel->sel->memberCount) {
                UbTeamSel_RemoveMember(gUbTeamSel->sel->cur - 1);
                UbTeamSel_ClipGoto(1, 6, "fl_off_start");
                gUbTeamSel->sel->cur--;
                UbTeamSel_ClipGoto(1, 6, "fl_on_start");
                gUbTeamSel->sel->chara = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara;
                UbTeamSel_RequestFace();
            } else {
                UbTeamSel_RemoveMember(gUbTeamSel->sel->cur);
                gUbTeamSel->sel->chara = (gUbTeamSel->sel->team.member[gUbTeamSel->sel->cur]).chara;
                UbTeamSel_RequestFace();
            }
            gUbTeamSel->sel->memberCount--;
            UbTeamSel_SetTeamTex();
            Snd_PlaySe(1, 2);
        }
        break;
    }
}


void UbTeamSel_UpdateEnd(void) {
    s32 step = gUbTeamSel->endStep;

    if (step == 0) {
        return;
    }
    switch (step) {
    case 1:
        gUbTeamSel->talker = 0;
        gUbTeamSel->voiceLine = 0x37;
        Voice_PlayWithSubtitle(gUbTeamSel->subtitles, 0x8765, gUbTeamSel->voiceLine);
        gUbTeamSel->endStep++;
        break;
    case 2:
        if (Voice_GetStat(0) == 5) {
            gUbTeamSel->endStep++;
        } else if (gPad[0].gamePressed & 0x200) {
            gUbTeamSel->endStep++;
            Snd_PlaySe(1, 1);
        }
        break;
    case 3:
        gUbTeamSel->flags |= 8;
        gUbTeamSel->flags |= 0x10;
        gUbTeamSel->timer = 15;
        gUbTeamSel->endStep = 0;
        break;
    }
}





s32 UbTeamSel_Run(s32 section) {

 MsPick picks[5];int i,j;int n=((UbProgress * __ptr32 __uptr )gProgress)->teamSize;if(n<1)n=1;if(n>5)n=5;int rule=((UbProgress * __ptr32 __uptr )gProgress)->dpRule;int ok=Port_RosterBrowse(7,picks,n,rule>=1&&rule<=3?5+rule*5:0);if(ok){n=ok;memset(&((UbProgress * __ptr32 __uptr )gProgress)->team,0,sizeof(((UbProgress * __ptr32 __uptr )gProgress)->team));for(i=0;i<5;i++)((UbProgress * __ptr32 __uptr )gProgress)->team.member[i].chara=-1;for(i=0;i<n;i++){((UbProgress * __ptr32 __uptr )gProgress)->team.member[i].chara=picks[i].chara;((UbProgress * __ptr32 __uptr )gProgress)->team.member[i].color=picks[i].costume;for(j=0;j<8;j++)((UbProgress * __ptr32 __uptr )gProgress)->team.member[i].items.id[j]=picks[i].items[j];}((UbProgress * __ptr32 __uptr )gProgress)->teamSize=n;}return ok;
# 1197 "/src/src/menu/menu_m_b.c"
}
