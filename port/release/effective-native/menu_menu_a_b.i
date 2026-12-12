# 1 "/tmp/bt3/src/menu/menu_a_b.c"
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
# 1 "/tmp/bt3/src/menu/menu_a_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/menu/menu_a_b.c" 2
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
# 3 "/tmp/bt3/src/menu/menu_a_b.c" 2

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
# 5 "/tmp/bt3/src/menu/menu_a_b.c" 2
# 1 "port/include/coop_selection.h" 1


struct CoopSetup {int players,team[4],cursor;};
static void CS_Init(struct CoopSetup *s,int n){int i;s->players=n<2?2:n>4?4:n;s->cursor=0;for(i=0;i<4;i++)s->team[i]=i<2?0:1;}
static int CS_Leader(const struct CoopSetup *s,int side){int i;for(i=0;i<s->players;i++)if(s->team[i]==side)return i;return -1;}
static int CS_Member(const struct CoopSetup *s,int side,int member){int i,k=0;for(i=0;i<s->players;i++)if(s->team[i]==side){if(k++==member)return i;}return -1;}
static int CS_Step(struct CoopSetup *s,unsigned p,unsigned repeat){
 if(p&(0x400|0x100))return -1;
 if(repeat&8)s->cursor=(s->cursor+s->players)%(s->players+1);
 else if(repeat&4)s->cursor=(s->cursor+1)%(s->players+1);
 else if((repeat&3)&&s->cursor<s->players)s->team[s->cursor]^=1;
 if((p&0x200)&&s->cursor==s->players)return 1;
 return 0;
}



int Port_CoopActive(void);
void Port_CoopConfigure(int players,int t0,int t1,int t2,int t3,int training);
void Port_CoopReset(void);
int Port_CoopLeader(int side);
int Port_CoopMemberPad(int side,int member);
int Port_CoopSelectionPad(int side,int member,int selecting);
int Port_CoopTraining(void);
int Port_CoopPlayerViews(void);
# 6 "/tmp/bt3/src/menu/menu_a_b.c" 2





static void * __ptr32 __uptr sMenuChipRaw[512];
static MTexRes * __ptr32 __uptr sMenuChipTex[512];
static s32 sMenuChipChara[512], sMenuChipCostume[512], sMenuChipCount;

MTexRes *Port_MenuChip(s32 chara, s32 costume) {
    s32 i, empty = -1;
    void * __ptr32 __uptr raw;
    MTexRes * __ptr32 __uptr res;

    if (chara < 0xA1 || chara > 0x122) {
        return 0;
    }
    for (i = 0; i < sMenuChipCount; i++) {
        if (sMenuChipRaw[i] != 0 && sMenuChipChara[i] == chara && sMenuChipCostume[i] == costume) {
            return sMenuChipTex[i];
        }
        if (sMenuChipRaw[i] == 0 && empty < 0) {
            empty = i;
        }
    }
    if (empty < 0 && sMenuChipCount < (s32)(sizeof(sMenuChipRaw) / sizeof(sMenuChipRaw[0]))) {
        empty = sMenuChipCount++;
    }
    if (empty < 0 || (raw = Port_Beta8LoadChipBundle(chara)) == 0) {
        return 0;
    }
    res = (MTexRes * __ptr32 __uptr )raw;
    Res_RelocateOffsets(&res, raw, raw);
    sMenuChipRaw[empty] = raw;
    sMenuChipTex[empty] = res;
    sMenuChipChara[empty] = chara;
    sMenuChipCostume[empty] = costume;
    return res;
}



void * __ptr32 __uptr gMenuArc0 = 0;
void * __ptr32 __uptr gMenuArc1 = 0;
void * __ptr32 __uptr gMenuArc2 = 0;
void * __ptr32 __uptr gMenuArc3 = 0;
void * __ptr32 __uptr gMenuArc4 = 0;
void * __ptr32 __uptr gMenuArc5 = 0;
void * __ptr32 __uptr gMenuArc6 = 0;
void * __ptr32 __uptr gMenuArc7 = 0;
void * __ptr32 __uptr gMenuArc8 = 0;
void * __ptr32 __uptr gMenuArc9 = 0;
void * __ptr32 __uptr gMenuArc10 = 0;
void * __ptr32 __uptr gMenuArc11 = 0;
void * __ptr32 __uptr gMenuArc12 = 0;
# 84 "/tmp/bt3/src/menu/menu_a_b.c"
extern void FirstRun_Main(void);
extern s32 Hist_Main(void);
extern s32 Ub_Main(void);
extern s32 Tour_Main(void);
extern s32 Duel_Main(void);
extern s32 TrainMode_Main(void);
extern void EvoMode_Main(void);
extern s32 Dc_Main(void);
extern void CharRefMode_Main(void);
extern void OptMode_Main(void);
# 104 "/tmp/bt3/src/menu/menu_a_b.c"
s32 Progress_Main(s32 arg) {
    s32 done = 0;
    s32 flags;
    s32 reason;
    s32 ret;

    Pad_SetRepeat(0x28, 3);

    {extern char*getenv(const char*);extern int atoi(const char*),Port_ModesChoosePlayers(int,int);extern void Port_StoryChoose(int);static int probed;
     char* __ptr32 __uptr p=getenv("BT3_STORY_PROBE");if(p&&!probed){probed=1;gProgress->flags&=~0x40;if(getenv("BT3_STORY_CHAIN_PROBE")){extern void Port_StoryFightStarted(void);extern unsigned Port_StoryResult(int,int,int);Port_StoryChoose(4);Port_StoryFightStarted();Port_StoryResult(0,1,1);}else Port_StoryChoose(atoi(p));gProgress->mode=Port_ModesChoosePlayers(0,1);*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )gProgress+0x620)=0;*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )gProgress+0x624)=1;}}


    {extern char*getenv(const char*);extern void Port_StoryWishScene(void);static int done;if(getenv("BT3_STORY_WISH_PROBE")&&!done){done=1;gProgress->flags&=~0x40;Port_StoryWishScene();}}

    if (gProgress->flags & 0x40) {
        FirstRun_Main();
        gProgress->flags &= ~0x40;
    }
    flags = BattleResult_GetFlags();
    reason = BattleResult_GetReason();

    { extern int Port_StoryInterludeAdvance(void),Port_ModesChoosePlayers(int,int);
      for(;;){
        extern int Port_StoryWishPending(void);extern void Port_StoryWishScene(void);
        if(Port_StoryWishPending())Port_StoryWishScene();
        if(!Port_StoryInterludeAdvance())break;
        gProgress->mode=Port_ModesChoosePlayers(0,1);*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )gProgress+0x620)=0;*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )gProgress+0x624)=1;
        if(Duel_Main())return 0;
      }
    }
    {extern int Port_StoryWishPending(void);extern void Port_StoryWishScene(void);if(Port_StoryWishPending())Port_StoryWishScene();}
    { extern int Port_StoryTakeReturn(void);
      extern void Port_ModMenuReturnFromStory(void);
      if(Port_StoryTakeReturn()){
          {extern void Port_StoryMusicEnd(void);Port_StoryMusicEnd();}
          gProgress->mode=4;
          Port_ModMenuReturnFromStory();

          { extern s32 HistSave_Run(s32 section);
            if(gMenuArc2==0)gMenuArc2=File_LoadSync(gProgress->baseFile+0xC,0,0);
            if(gMenuArc2!=0){
                extern s32 HistResult_Run(s32 section);
                s32 oldSaga=gProgress->subMenu,oldEpisode=gProgress->subMenuItem;


                gProgress->subMenu=0;gProgress->subMenuItem=0;
                HistResult_Run(3);
                gProgress->prevMode=8;HistSave_Run(4);
                gProgress->subMenu=oldSaga;gProgress->subMenuItem=oldEpisode;
                if ((gMenuArc2) != 0) { Heap_Free(gMenuArc2); (gMenuArc2) = 0; };
            }
          }
          flags=0;
      }
    }

    if (flags & 8) {
        if (reason & 8) {
            gProgress->flags &= ~0x10;
            gProgress->flags &= ~0x20;
            gProgress->mode = 4;
        } else if (reason & 0x10) {
            if (gProgress->mode >= 38 && gProgress->mode <= 41) {
                if (gProgress->unk624 != 0) {
                    gProgress->mode = 40;
                } else {
                    gProgress->mode = 39;
                }
            } else if (gProgress->mode >= 44 && gProgress->mode <= 45) {
                gProgress->mode = 45;
            }
        } else if (reason & 0x80) {
            gProgress->mode = 38;
        } else if (reason & 0x800) {
            gProgress->mode = 6;
        } else if (reason & 0x1000) {
            gProgress->mode = 56;
            gProgress->unk68C |= 1;
        }

        {

            extern s32 gPortTboSpar;

            if (gPortTboSpar && (reason & 0x10)) {
                gPortScreen = PORT_SCREEN_TBO;
                gProgress->mode = 80;
            }
            gPortTboSpar = 0;
        }

    }
    if (gProgress->mode == 1 || gProgress->mode == 4) {
        if (gMenuArc1 == 0) {
            gMenuArc1 = File_LoadSync(gProgress->baseFile + 1, 0, 0);
        }
    }
    Snd_LoadBankFile(2, 0x14C);

    do {

        if (Port_CoopTraining() && gProgress->mode == 45) gProgress->mode = 40;

        switch (gProgress->mode) {
        case 2:
            PadWatch_SetEnabled(0);
            Movie_PlayOpening();
            PadWatch_SetEnabled(1);
            gProgress->mode = 1;
            break;
        case 1:

            {
                extern int Port_EsenciaTitleMusic(void);
                if (!Port_EsenciaTitleMusic()) Bgm_Play(0x10B16);
            }



            ret = Title_Run(1);
            Adx_StopAll();
            switch (ret) {
            case 1:
                done = 1;
                break;
            default:
                gProgress->mode = 4;
                break;
            case 2:
                gProgress->mode = ret;
                if ((gMenuArc1) != 0) { Heap_Free(gMenuArc1); (gMenuArc1) = 0; };
                break;
            }
            break;
        case 4:
            Bgm_Play(0x10B16);
            if (MainMenu_Run(2)) {
                Adx_StopAll();
                if ((gMenuArc1) != 0) { Heap_Free(gMenuArc1); (gMenuArc1) = 0; };
            } else {
                Adx_StopAll();
                gProgress->mode = 1;
            }
            break;
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
            if (Hist_Main()) {
                done = 1;
            }
            break;
        case 13:
        case 14:
        case 15:
        case 16:
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
        case 22:
        case 23:
        case 24:
        case 25:
        case 26:
        case 27:
        case 28:
        case 29:
        case 30:
            if (Ub_Main()) {
                done = 1;
            }
            break;
        case 33:
        case 34:
        case 35:
            if (Tour_Main()) {
                done = 1;
            }
            break;
        case 38:
        case 39:
        case 40:
        case 41:
            if (Duel_Main()) {
                done = 1;
            }
            break;
        case 44:
        case 45:
            if (TrainMode_Main()) {
                done = 1;
            }
            break;
        case 48:
        case 49:
        case 50:
            EvoMode_Main();
            break;
        case 53:
        case 54:
        case 55:
        case 56:
            if (Dc_Main()) {
                done = 1;
            }
            break;
        case 60:
            CharRefMode_Main();
            break;
        case 62:
            OptMode_Main();
            break;
        case 70:
            Shen_Main();
            break;

        case 80:
            if (PortScreen_Main()) {
                done = 1;
            }
            break;

        }
    } while (!done);


    {

        extern void Port_ModesFightLog(void);
        Port_ModesFightLog();
    }

    Pad_SetRepeat(0x14, 1);
    Snd_UnloadBank(2);
    if ((gMenuArc0) != 0) { Heap_Free(gMenuArc0); (gMenuArc0) = 0; };
    if ((gMenuArc1) != 0) { Heap_Free(gMenuArc1); (gMenuArc1) = 0; };
    if ((gMenuArc2) != 0) { Heap_Free(gMenuArc2); (gMenuArc2) = 0; };
    if ((gMenuArc3) != 0) { Heap_Free(gMenuArc3); (gMenuArc3) = 0; };
    if ((gMenuArc4) != 0) { Heap_Free(gMenuArc4); (gMenuArc4) = 0; };
    if ((gMenuArc5) != 0) { Heap_Free(gMenuArc5); (gMenuArc5) = 0; };
    if ((gMenuArc6) != 0) { Heap_Free(gMenuArc6); (gMenuArc6) = 0; };
    if ((gMenuArc7) != 0) { Heap_Free(gMenuArc7); (gMenuArc7) = 0; };
    if ((gMenuArc8) != 0) { Heap_Free(gMenuArc8); (gMenuArc8) = 0; };
    if ((gMenuArc9) != 0) { Heap_Free(gMenuArc9); (gMenuArc9) = 0; };
    if ((gMenuArc10) != 0) { Heap_Free(gMenuArc10); (gMenuArc10) = 0; };
    if ((gMenuArc11) != 0) { Heap_Free(gMenuArc11); (gMenuArc11) = 0; };
    return 0;
}
