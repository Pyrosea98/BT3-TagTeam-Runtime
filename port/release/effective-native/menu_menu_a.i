# 1 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c"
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
# 1 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2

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
# 3 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2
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
# 6 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2

extern void Port_NetMenuOpen(void);
extern void PrivateSession_Start(int mode,int idle); extern int PrivateSession_Tick(unsigned held,unsigned pressed);
extern void Port_ModMenuDrawScene(MFlash *flash);
extern int Port_ModMenuActive(void);
extern void Voice_PlayDefault(s32 voice, s32 id);
extern s32 Port_BardockAtHome(void);
extern s32 Port_BardockMenuRoll(s32 choices);
extern void Port_BardockCaption(s32 line);
extern s32 Voice_IsStopped(s32);
extern void Voice_Stop(s32);
static s32 sBardockSpeaking, sBardockWait, sBardockUsed, sBardockLast=-1;

static void Bardock_MenuVoice(s32 visible) {
    static const s32 lines[]={1,4,40,42};
    s32 choices[4], count=0, i, pick;
    if (!visible) {
        if (sBardockSpeaking) {
            Voice_Stop(0);
            Port_BardockCaption(-1);
            sBardockSpeaking=0;
        }
        sBardockWait=24;
        return;
    }
    if (sBardockSpeaking) {
        if (Voice_IsStopped(0)) {
            Port_BardockCaption(-1);
            sBardockSpeaking=0;
            sBardockWait=720+Rand_Range(360);
        }
        return;
    }
    if (sBardockWait>0) { --sBardockWait; return; }
    if (!Voice_IsStopped(0)) return;
    if (sBardockUsed==15) sBardockUsed=0;
    for (i=0;i<4;++i)
        if (!(sBardockUsed&(1<<i)) && (sBardockUsed || i!=sBardockLast))
            choices[count++]=i;
    pick=choices[Port_BardockMenuRoll(count)];
    sBardockUsed|=1<<pick;
    sBardockLast=pick;
    Voice_PlayDefault(0,0x8D4E+73*100+lines[pick]);
    Port_BardockCaption(lines[pick]);
    sBardockSpeaking=1;
}
extern void Port_ModMenuReset(void);
extern void Port_ModMenuEnterMain(void);
extern void Port_ModMenuSetBalls(unsigned);
extern void Port_ModMenuNativeStay(void);
static s32 sPortQuitToTitle;
extern int Port_ModMenuStep(unsigned pressed, unsigned repeat, int *players, int *sound);
extern int Port_NetMenuListed(void);
extern int Port_NetSession(void);
extern void Port_NetLeave(void);
extern int Port_ModesMenu(void);
extern void Port_ModesSheets(int off, int on);
extern void Port_ModesShow(const int *rows);
extern void Port_ModesCursor(int entry);
extern int Port_ModesChoose(int entry);
extern int Port_ModesLeave(void);
extern void Port_ModesShowPlayers(const int *rows);
extern int Port_ModesChoosePlayers(int entry, int n);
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
# 70 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2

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
# 72 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2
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
# 81 "include/sys/save.h"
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
# 73 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2

# 1 "port/include/mod_native_options.inc" 1

extern int Port_Setting(const char*,int);
extern void Port_NativeOptionPublish(int,int);
static int nf_bound(int v,int lo,int hi){return v<lo?lo:v>hi?hi:v;}
void Port_NativeRulesApply(void){
 static const char*keys[]={"match_time_rule","match_cpu_level","match_commentary","match_handicap_a","match_handicap_b","match_stage_destruction"};
 static const int max[]={4,4,6,1,1,1};int i,v;
 if(!gSaveData)return;
 for(i=0;i<6;i++){v=nf_bound(Port_Setting(keys[i],gSaveData->rule[i]^(i==5)),0,max[i]);gSaveData->rule[i]=v^(i==5);Port_NativeOptionPublish(i,v);}
}
static void Port_NativeOptionsTick(void){
 int voice,sound,bgm,se,camera,assist,x,y;
 extern void SndOpt_Apply(void);
 if(!gSaveData)return;Port_NativeRulesApply();
 camera=nf_bound(Port_Setting("game_camera_type",gSaveData->unk1694),0,2);
 assist=nf_bound(Port_Setting("game_camera_assist",gSaveData->unk1698),0,1);
 voice=nf_bound(Port_Setting("game_voice_bank",(gSaveData->flags&1)?0:1),0,1);
 sound=nf_bound(Port_Setting("game_sound_mode",gSaveData->soundMode),0,1);
 bgm=nf_bound(Port_Setting("game_music_volume",gSaveData->bgmVolume),0,9);
 se=nf_bound(Port_Setting("game_effect_volume",gSaveData->seVolume),0,9);
 x=nf_bound(Port_Setting("game_screen_x",gSaveData->screenX),-32,32);y=nf_bound(Port_Setting("game_screen_y",gSaveData->screenY),-32,32);
 gSaveData->unk1694=camera;gSaveData->unk1698=assist;gSaveData->screenX=x;gSaveData->screenY=y;
 if(voice)gSaveData->flags&=~1;else gSaveData->flags|=1;
 if(sound!=gSaveData->soundMode||bgm!=gSaveData->bgmVolume||se!=gSaveData->seVolume){gSaveData->soundMode=sound;gSaveData->bgmVolume=bgm;gSaveData->seVolume=se;SndOpt_Apply();}
 Port_NativeOptionPublish(6,camera);Port_NativeOptionPublish(7,assist);Port_NativeOptionPublish(8,voice);Port_NativeOptionPublish(9,sound);Port_NativeOptionPublish(10,bgm);Port_NativeOptionPublish(11,se);Port_NativeOptionPublish(12,x);Port_NativeOptionPublish(13,y);
}
# 75 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2



MainMenu * __ptr32 __uptr gMainMenu = 0;
# 98 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c"
static const s32 sPortModesItem[3] = { 3, 2, 6 };
static char * __ptr32 __uptr const sPortModesHelp[3] = {
    "Teams of up to five fighters,\nall in the fight at the same time.",
    "Fill both lists with fighters.\nEvery one fights for itself.",
    "Training, with the extra fighter\nset up in the settings (F1).",
};





static const s32 sPortPlayersItem[4] = { 3, 2, 6, 1 };
static char * __ptr32 __uptr const sPortPlayersHelp[4] = {
    "One player against the computer.",
    "Two players, the screen split in two.",
    "Three players, the screen in quarters:\ncontroller 3 plays team 1's second fighter.",
    "Four players, the screen in quarters:\ncontrollers 3 and 4 play the second fighters.",
};
static s32 sPortModesPick;
static s32 sPortModes;


static struct {
    s32 items[12];
    s32 itemCount;
    s32 top;
    s32 cursor;
    s32 extra;
} sPortModesOwn;
static s32 sPortModesDuel[2];
# 139 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c"
# 1 "port/include/port_tbo_label.h" 1


typedef struct PortLabelRun { u8 y; u8 len; u8 x; u8 v; } PortLabelRun;
static const PortLabelRun sPortTboOff[2115] = {
    {0, 255, 0, 0}, {0, 1, 255, 0}, {1, 255, 0, 0}, {1, 1, 255, 0}, {2, 255, 0, 0}, {2, 1, 255, 0}, {3, 255, 0, 0}, {3, 1, 255, 0},
    {4, 255, 0, 0}, {4, 1, 255, 0}, {5, 255, 0, 0}, {5, 1, 255, 0}, {6, 39, 0, 0}, {6, 6, 39, 215}, {6, 1, 45, 213}, {6, 13, 46, 0},
    {6, 1, 59, 209}, {6, 6, 60, 215}, {6, 1, 66, 212}, {6, 7, 67, 0}, {6, 6, 74, 215}, {6, 1, 80, 213}, {6, 4, 81, 0}, {6, 6, 85, 215},
    {6, 1, 91, 214}, {6, 31, 92, 0}, {6, 1, 123, 210}, {6, 6, 124, 215}, {6, 1, 130, 210}, {6, 8, 131, 0}, {6, 1, 139, 211}, {6, 6, 140, 215},
    {6, 1, 146, 208}, {6, 13, 147, 0}, {6, 1, 160, 214}, {6, 6, 161, 215}, {6, 27, 167, 0}, {6, 1, 194, 208}, {6, 11, 195, 215}, {6, 1, 206, 214},
    {6, 49, 207, 0}, {7, 6, 0, 0}, {7, 14, 6, 228}, {7, 1, 20, 219}, {7, 17, 21, 0}, {7, 1, 38, 210}, {7, 6, 39, 238}, {7, 1, 45, 231},
    {7, 13, 46, 0}, {7, 1, 59, 220}, {7, 6, 60, 238}, {7, 1, 66, 186}, {7, 6, 67, 0}, {7, 1, 73, 210}, {7, 6, 74, 238}, {7, 1, 80, 231},
    {7, 3, 81, 0}, {7, 1, 84, 213}, {7, 6, 85, 238}, {7, 1, 91, 234}, {7, 3, 92, 0}, {7, 1, 95, 191}, {7, 8, 96, 228}, {7, 1, 104, 192},
    {7, 1, 105, 227}, {7, 1, 106, 220}, {7, 16, 107, 0}, {7, 1, 123, 221}, {7, 6, 124, 238}, {7, 1, 130, 221}, {7, 8, 131, 0}, {7, 1, 139, 225},
    {7, 6, 140, 238}, {7, 1, 146, 217}, {7, 13, 147, 0}, {7, 1, 160, 236}, {7, 6, 161, 238}, {7, 1, 167, 211}, {7, 4, 168, 0}, {7, 1, 172, 211},
    {7, 1, 173, 224}, {7, 1, 174, 232}, {7, 1, 175, 203}, {7, 4, 176, 238}, {7, 1, 180, 236}, {7, 1, 181, 231}, {7, 1, 182, 222}, {7, 11, 183, 0},
    {7, 1, 194, 218}, {7, 11, 195, 238}, {7, 1, 206, 234}, {7, 49, 207, 0}, {8, 6, 0, 0}, {8, 14, 6, 238}, {8, 1, 20, 223}, {8, 17, 21, 0},
    {8, 1, 38, 210}, {8, 2, 39, 238}, {8, 2, 41, 242}, {8, 1, 43, 241}, {8, 1, 44, 238}, {8, 1, 45, 231}, {8, 13, 46, 0}, {8, 1, 59, 220},
    {8, 1, 60, 238}, {8, 1, 61, 240}, {8, 2, 62, 242}, {8, 1, 64, 240}, {8, 1, 65, 238}, {8, 1, 66, 186}, {8, 6, 67, 0}, {8, 1, 73, 210},
    {8, 2, 74, 238}, {8, 2, 76, 242}, {8, 1, 78, 241}, {8, 1, 79, 238}, {8, 1, 80, 231}, {8, 3, 81, 0}, {8, 1, 84, 213}, {8, 1, 85, 238},
    {8, 1, 86, 239}, {8, 2, 87, 242}, {8, 1, 89, 241}, {8, 1, 90, 238}, {8, 1, 91, 234}, {8, 3, 92, 0}, {8, 1, 95, 200}, {8, 11, 96, 238},
    {8, 1, 107, 232}, {8, 15, 108, 0}, {8, 1, 123, 221}, {8, 1, 124, 238}, {8, 1, 125, 240}, {8, 2, 126, 242}, {8, 1, 128, 240}, {8, 1, 129, 238},
    {8, 1, 130, 221}, {8, 8, 131, 0}, {8, 1, 139, 225}, {8, 1, 140, 238}, {8, 1, 141, 240}, {8, 2, 142, 242}, {8, 1, 144, 239}, {8, 1, 145, 238},
    {8, 1, 146, 217}, {8, 13, 147, 0}, {8, 1, 160, 236}, {8, 1, 161, 238}, {8, 3, 162, 242}, {8, 1, 165, 239}, {8, 1, 166, 238}, {8, 1, 167, 211},
    {8, 3, 168, 0}, {8, 1, 171, 217}, {8, 1, 172, 236}, {8, 10, 173, 238}, {8, 1, 183, 233}, {8, 1, 184, 212}, {8, 9, 185, 0}, {8, 1, 194, 218},
    {8, 1, 195, 238}, {8, 1, 196, 239}, {8, 2, 197, 242}, {8, 1, 199, 240}, {8, 1, 200, 238}, {8, 1, 201, 239}, {8, 2, 202, 242}, {8, 1, 204, 241},
    {8, 1, 205, 238}, {8, 1, 206, 234}, {8, 49, 207, 0}, {9, 6, 0, 0}, {9, 2, 6, 238}, {9, 10, 8, 249}, {9, 1, 18, 244}, {9, 1, 19, 238},
    {9, 1, 20, 223}, {9, 17, 21, 0}, {9, 1, 38, 210}, {9, 1, 39, 238}, {9, 1, 40, 240}, {9, 2, 41, 254}, {9, 1, 43, 250}, {9, 1, 44, 238},
    {9, 1, 45, 231}, {9, 13, 46, 0}, {9, 1, 59, 220}, {9, 1, 60, 238}, {9, 1, 61, 245}, {9, 2, 62, 254}, {9, 1, 64, 248}, {9, 1, 65, 238},
    {9, 1, 66, 186}, {9, 6, 67, 0}, {9, 1, 73, 210}, {9, 1, 74, 238}, {9, 1, 75, 240}, {9, 2, 76, 254}, {9, 1, 78, 250}, {9, 1, 79, 238},
    {9, 1, 80, 231}, {9, 3, 81, 0}, {9, 1, 84, 213}, {9, 1, 85, 238}, {9, 1, 86, 241}, {9, 2, 87, 254}, {9, 1, 89, 252}, {9, 1, 90, 238},
    {9, 1, 91, 234}, {9, 3, 92, 0}, {9, 1, 95, 200}, {9, 1, 96, 238}, {9, 1, 97, 246}, {9, 5, 98, 249}, {9, 1, 103, 248}, {9, 1, 104, 245},
    {9, 1, 105, 239}, {9, 2, 106, 238}, {9, 1, 108, 190}, {9, 14, 109, 0}, {9, 1, 123, 221}, {9, 1, 124, 238}, {9, 1, 125, 245}, {9, 2, 126, 254},
    {9, 1, 128, 245}, {9, 1, 129, 238}, {9, 1, 130, 221}, {9, 8, 131, 0}, {9, 1, 139, 225}, {9, 1, 140, 238}, {9, 1, 141, 247}, {9, 2, 142, 254},
    {9, 1, 144, 243}, {9, 1, 145, 238}, {9, 1, 146, 217}, {9, 13, 147, 0}, {9, 1, 160, 236}, {9, 1, 161, 238}, {9, 1, 162, 252}, {9, 2, 163, 254},
    {9, 1, 165, 240}, {9, 1, 166, 238}, {9, 1, 167, 211}, {9, 2, 168, 0}, {9, 1, 170, 212}, {9, 1, 171, 237}, {9, 2, 172, 238}, {9, 1, 174, 240},
    {9, 1, 175, 247}, {9, 1, 176, 251}, {9, 1, 177, 254}, {9, 1, 178, 252}, {9, 1, 179, 250}, {9, 1, 180, 246}, {9, 1, 181, 239}, {9, 2, 182, 238},
    {9, 1, 184, 232}, {9, 9, 185, 0}, {9, 1, 194, 218}, {9, 1, 195, 238}, {9, 1, 196, 244}, {9, 2, 197, 254}, {9, 1, 199, 247}, {9, 1, 200, 238},
    {9, 1, 201, 241}, {9, 2, 202, 254}, {9, 1, 204, 252}, {9, 1, 205, 238}, {9, 1, 206, 234}, {9, 49, 207, 0}, {10, 6, 0, 0}, {10, 2, 6, 238},
    {10, 10, 8, 254}, {10, 1, 18, 246}, {10, 1, 19, 238}, {10, 1, 20, 202}, {10, 1, 21, 237}, {10, 4, 22, 238}, {10, 1, 26, 237}, {10, 1, 27, 230},
    {10, 4, 28, 228}, {10, 1, 32, 230}, {10, 1, 33, 237}, {10, 4, 34, 238}, {10, 1, 38, 198}, {10, 1, 39, 238}, {10, 1, 40, 240}, {10, 2, 41, 254},
    {10, 1, 43, 250}, {10, 1, 44, 238}, {10, 1, 45, 236}, {10, 4, 46, 228}, {10, 1, 50, 229}, {10, 1, 51, 234}, {10, 1, 52, 203}, {10, 4, 53, 238},
    {10, 1, 57, 203}, {10, 1, 58, 201}, {10, 1, 59, 231}, {10, 1, 60, 238}, {10, 1, 61, 245}, {10, 2, 62, 254}, {10, 1, 64, 248}, {10, 1, 65, 238},
    {10, 1, 66, 230}, {10, 1, 67, 192}, {10, 1, 68, 235}, {10, 6, 69, 238}, {10, 1, 75, 240}, {10, 2, 76, 254}, {10, 1, 78, 250}, {10, 5, 79, 238},
    {10, 1, 84, 202}, {10, 1, 85, 238}, {10, 1, 86, 241}, {10, 2, 87, 254}, {10, 1, 89, 252}, {10, 1, 90, 238}, {10, 1, 91, 234}, {10, 3, 92, 0},
    {10, 1, 95, 200}, {10, 1, 96, 238}, {10, 1, 97, 249}, {10, 7, 98, 254}, {10, 1, 105, 251}, {10, 1, 106, 239}, {10, 1, 107, 238}, {10, 1, 108, 232},
    {10, 10, 109, 228}, {10, 1, 119, 192}, {10, 1, 120, 234}, {10, 4, 121, 238}, {10, 1, 125, 245}, {10, 2, 126, 254}, {10, 1, 128, 245}, {10, 1, 129, 238},
    {10, 1, 130, 230}, {10, 1, 131, 232}, {10, 1, 132, 203}, {10, 4, 133, 238}, {10, 1, 137, 236}, {10, 1, 138, 229}, {10, 1, 139, 230}, {10, 1, 140, 238},
    {10, 1, 141, 247}, {10, 2, 142, 254}, {10, 1, 144, 243}, {10, 1, 145, 238}, {10, 1, 146, 231}, {10, 4, 147, 228}, {10, 1, 151, 231}, {10, 1, 152, 236},
    {10, 5, 153, 238}, {10, 1, 158, 202}, {10, 1, 159, 229}, {10, 1, 160, 203}, {10, 1, 161, 238}, {10, 1, 162, 252}, {10, 2, 163, 254}, {10, 1, 165, 240},
    {10, 1, 166, 238}, {10, 1, 167, 211}, {10, 2, 168, 0}, {10, 1, 170, 199}, {10, 2, 171, 238}, {10, 1, 173, 243}, {10, 1, 174, 252}, {10, 6, 175, 254},
    {10, 1, 181, 251}, {10, 1, 182, 241}, {10, 2, 183, 238}, {10, 1, 185, 231}, {10, 2, 186, 228}, {10, 1, 188, 204}, {10, 5, 189, 238}, {10, 1, 194, 235},
    {10, 1, 195, 238}, {10, 1, 196, 244}, {10, 2, 197, 254}, {10, 1, 199, 247}, {10, 1, 200, 238}, {10, 1, 201, 241}, {10, 2, 202, 254}, {10, 1, 204, 252},
    {10, 1, 205, 238}, {10, 1, 206, 203}, {10, 2, 207, 228}, {10, 1, 209, 229}, {10, 1, 210, 202}, {10, 4, 211, 238}, {10, 1, 215, 202}, {10, 1, 216, 225},
    {10, 1, 217, 215}, {10, 1, 218, 227}, {10, 1, 219, 235}, {10, 5, 220, 238}, {10, 1, 225, 198}, {10, 1, 226, 199}, {10, 1, 227, 210}, {10, 28, 228, 0},
    {11, 6, 0, 0}, {11, 2, 6, 238}, {11, 3, 8, 245}, {11, 1, 11, 248}, {11, 2, 12, 254}, {11, 1, 14, 252}, {11, 3, 15, 245}, {11, 1, 18, 242},
    {11, 21, 19, 238}, {11, 1, 40, 240}, {11, 2, 41, 254}, {11, 1, 43, 250}, {11, 31, 44, 238}, {11, 1, 75, 240}, {11, 2, 76, 254}, {11, 1, 78, 250},
    {11, 12, 79, 238}, {11, 1, 91, 234}, {11, 3, 92, 0}, {11, 1, 95, 200}, {11, 1, 96, 238}, {11, 1, 97, 249}, {11, 2, 98, 254}, {11, 1, 100, 249},
    {11, 1, 101, 246}, {11, 1, 102, 248}, {11, 3, 103, 254}, {11, 1, 106, 244}, {11, 18, 107, 238}, {11, 1, 125, 245}, {11, 2, 126, 254}, {11, 1, 128, 245},
    {11, 12, 129, 238}, {11, 1, 141, 247}, {11, 2, 142, 254}, {11, 1, 144, 243}, {11, 22, 145, 238}, {11, 1, 167, 211}, {11, 2, 168, 0}, {11, 1, 170, 236},
    {11, 1, 171, 238}, {11, 1, 172, 240}, {11, 1, 173, 252}, {11, 2, 174, 254}, {11, 1, 176, 248}, {11, 1, 177, 242}, {11, 1, 178, 243}, {11, 1, 179, 250},
    {11, 2, 180, 254}, {11, 1, 182, 251}, {11, 1, 183, 239}, {11, 12, 184, 238}, {11, 1, 196, 244}, {11, 2, 197, 254}, {11, 1, 199, 247}, {11, 27, 200, 238},
    {11, 1, 227, 198}, {11, 1, 228, 209}, {11, 27, 229, 0}, {12, 6, 0, 0}, {12, 5, 6, 238}, {12, 1, 11, 242}, {12, 2, 12, 254}, {12, 1, 14, 251},
    {12, 6, 15, 238}, {12, 1, 21, 245}, {12, 1, 22, 250}, {12, 2, 23, 254}, {12, 1, 25, 250}, {12, 1, 26, 244}, {12, 2, 27, 238}, {12, 1, 29, 239},
    {12, 2, 30, 249}, {12, 1, 32, 247}, {12, 1, 33, 241}, {12, 1, 34, 249}, {12, 1, 35, 254}, {12, 1, 36, 252}, {12, 1, 37, 245}, {12, 2, 38, 238},
    {12, 1, 40, 240}, {12, 2, 41, 254}, {12, 1, 43, 250}, {12, 2, 44, 238}, {12, 1, 46, 245}, {12, 2, 47, 249}, {12, 1, 49, 247}, {12, 1, 50, 238},
    {12, 1, 51, 243}, {12, 1, 52, 249}, {12, 1, 53, 252}, {12, 2, 54, 254}, {12, 1, 56, 251}, {12, 1, 57, 247}, {12, 1, 58, 240}, {12, 2, 59, 238},
    {12, 1, 61, 242}, {12, 2, 62, 249}, {12, 1, 64, 244}, {12, 3, 65, 238}, {12, 1, 68, 243}, {12, 1, 69, 249}, {12, 1, 70, 252}, {12, 1, 71, 254},
    {12, 1, 72, 251}, {12, 1, 73, 248}, {12, 1, 74, 241}, {12, 1, 75, 240}, {12, 2, 76, 254}, {12, 1, 78, 250}, {12, 1, 79, 241}, {12, 1, 80, 249},
    {12, 1, 81, 254}, {12, 1, 82, 252}, {12, 1, 83, 245}, {12, 2, 84, 238}, {12, 1, 86, 239}, {12, 2, 87, 249}, {12, 1, 89, 247}, {12, 1, 90, 238},
    {12, 1, 91, 234}, {12, 3, 92, 0}, {12, 1, 95, 200}, {12, 1, 96, 238}, {12, 1, 97, 249}, {12, 2, 98, 254}, {12, 1, 100, 244}, {12, 2, 101, 238},
    {12, 1, 103, 250}, {12, 2, 104, 254}, {12, 1, 106, 245}, {12, 1, 107, 238}, {12, 1, 108, 240}, {12, 2, 109, 249}, {12, 1, 111, 247}, {12, 2, 112, 238},
    {12, 1, 114, 241}, {12, 2, 115, 249}, {12, 1, 117, 245}, {12, 3, 118, 238}, {12, 1, 121, 246}, {12, 1, 122, 252}, {12, 1, 123, 254}, {12, 1, 124, 250},
    {12, 1, 125, 249}, {12, 2, 126, 254}, {12, 1, 128, 245}, {12, 2, 129, 238}, {12, 1, 131, 239}, {12, 1, 132, 246}, {12, 1, 133, 251}, {12, 1, 134, 254},
    {12, 1, 135, 252}, {12, 1, 136, 250}, {12, 1, 137, 243}, {12, 3, 138, 238}, {12, 1, 141, 247}, {12, 2, 142, 254}, {12, 1, 144, 243}, {12, 1, 145, 238},
    {12, 1, 146, 240}, {12, 3, 147, 249}, {12, 1, 150, 241}, {12, 1, 151, 238}, {12, 1, 152, 248}, {12, 1, 153, 251}, {12, 1, 154, 252}, {12, 1, 155, 254},
    {12, 1, 156, 252}, {12, 1, 157, 250}, {12, 1, 158, 244}, {12, 3, 159, 238}, {12, 1, 162, 248}, {12, 2, 163, 249}, {12, 1, 165, 239}, {12, 1, 166, 238},
    {12, 1, 167, 211}, {12, 1, 168, 0}, {12, 1, 169, 210}, {12, 2, 170, 238}, {12, 1, 172, 248}, {12, 2, 173, 254}, {12, 1, 175, 249}, {12, 3, 176, 238},
    {12, 1, 179, 239}, {12, 1, 180, 252}, {12, 2, 181, 254}, {12, 1, 183, 245}, {12, 1, 184, 238}, {12, 1, 185, 242}, {12, 2, 186, 249}, {12, 1, 188, 244},
    {12, 1, 189, 243}, {12, 1, 190, 251}, {12, 1, 191, 254}, {12, 1, 192, 251}, {12, 1, 193, 242}, {12, 2, 194, 238}, {12, 1, 196, 244}, {12, 2, 197, 254},
    {12, 1, 199, 247}, {12, 1, 200, 238}, {12, 1, 201, 239}, {12, 2, 202, 249}, {12, 1, 204, 247}, {12, 2, 205, 238}, {12, 1, 207, 248}, {12, 2, 208, 249},
    {12, 1, 210, 240}, {12, 1, 211, 248}, {12, 2, 212, 252}, {12, 1, 214, 247}, {12, 1, 215, 239}, {12, 3, 216, 238}, {12, 1, 219, 241}, {12, 1, 220, 248},
    {12, 1, 221, 252}, {12, 1, 222, 254}, {12, 1, 223, 252}, {12, 1, 224, 248}, {12, 1, 225, 240}, {12, 2, 226, 238}, {12, 1, 228, 223}, {12, 27, 229, 0},
    {13, 6, 0, 0}, {13, 3, 6, 222}, {13, 1, 9, 199}, {13, 1, 10, 238}, {13, 1, 11, 242}, {13, 2, 12, 254}, {13, 1, 14, 251}, {13, 1, 15, 238},
    {13, 1, 16, 235}, {13, 1, 17, 236}, {13, 1, 18, 238}, {13, 1, 19, 239}, {13, 1, 20, 250}, {13, 6, 21, 254}, {13, 1, 27, 246}, {13, 1, 28, 238},
    {13, 1, 29, 240}, {13, 2, 30, 254}, {13, 1, 32, 252}, {13, 5, 33, 254}, {13, 1, 38, 243}, {13, 1, 39, 238}, {13, 1, 40, 240}, {13, 2, 41, 254},
    {13, 1, 43, 250}, {13, 1, 44, 238}, {13, 1, 45, 243}, {13, 2, 46, 254}, {13, 1, 48, 252}, {13, 1, 49, 240}, {13, 1, 50, 238}, {13, 1, 51, 246},
    {13, 6, 52, 254}, {13, 1, 58, 252}, {13, 1, 59, 239}, {13, 1, 60, 238}, {13, 1, 61, 244}, {13, 2, 62, 254}, {13, 1, 64, 247}, {13, 2, 65, 238},
    {13, 1, 67, 246}, {13, 6, 68, 254}, {13, 1, 74, 247}, {13, 1, 75, 240}, {13, 2, 76, 254}, {13, 1, 78, 252}, {13, 5, 79, 254}, {13, 1, 84, 243},
    {13, 1, 85, 238}, {13, 1, 86, 240}, {13, 2, 87, 254}, {13, 1, 89, 250}, {13, 1, 90, 238}, {13, 1, 91, 231}, {13, 3, 92, 0}, {13, 1, 95, 200},
    {13, 1, 96, 238}, {13, 1, 97, 249}, {13, 2, 98, 254}, {13, 1, 100, 244}, {13, 2, 101, 238}, {13, 1, 103, 251}, {13, 2, 104, 254}, {13, 1, 106, 241},
    {13, 1, 107, 238}, {13, 1, 108, 241}, {13, 2, 109, 254}, {13, 1, 111, 250}, {13, 2, 112, 238}, {13, 1, 114, 242}, {13, 2, 115, 254}, {13, 1, 117, 248},
    {13, 2, 118, 238}, {13, 1, 120, 248}, {13, 7, 121, 254}, {13, 1, 128, 245}, {13, 1, 129, 238}, {13, 1, 130, 239}, {13, 1, 131, 251}, {13, 6, 132, 254},
    {13, 1, 138, 246}, {13, 2, 139, 238}, {13, 1, 141, 247}, {13, 2, 142, 254}, {13, 1, 144, 243}, {13, 1, 145, 238}, {13, 1, 146, 250}, {13, 2, 147, 254},
    {13, 1, 149, 247}, {13, 2, 150, 238}, {13, 7, 152, 254}, {13, 1, 159, 246}, {13, 2, 160, 238}, {13, 1, 162, 251}, {13, 2, 163, 254}, {13, 1, 165, 239},
    {13, 1, 166, 238}, {13, 1, 167, 208}, {13, 1, 168, 0}, {13, 1, 169, 212}, {13, 2, 170, 238}, {13, 1, 172, 252}, {13, 2, 173, 254}, {13, 1, 175, 243},
    {13, 4, 176, 238}, {13, 1, 180, 246}, {13, 2, 181, 254}, {13, 1, 183, 249}, {13, 1, 184, 238}, {13, 1, 185, 244}, {13, 2, 186, 254}, {13, 1, 188, 252},
    {13, 4, 189, 254}, {13, 1, 193, 252}, {13, 1, 194, 239}, {13, 1, 195, 238}, {13, 1, 196, 244}, {13, 2, 197, 254}, {13, 1, 199, 247}, {13, 1, 200, 238},
    {13, 1, 201, 240}, {13, 2, 202, 254}, {13, 1, 204, 250}, {13, 2, 205, 238}, {13, 1, 207, 251}, {13, 2, 208, 254}, {13, 1, 210, 252}, {13, 4, 211, 254},
    {13, 1, 215, 246}, {13, 2, 216, 238}, {13, 1, 218, 243}, {13, 6, 219, 254}, {13, 1, 225, 252}, {13, 1, 226, 240}, {13, 1, 227, 238}, {13, 1, 228, 187},
    {13, 27, 229, 0}, {14, 9, 0, 0}, {14, 1, 9, 216}, {14, 1, 10, 238}, {14, 1, 11, 242}, {14, 2, 12, 254}, {14, 1, 14, 251}, {14, 1, 15, 238},
    {14, 1, 16, 232}, {14, 2, 17, 238}, {14, 1, 19, 245}, {14, 2, 20, 254}, {14, 1, 22, 245}, {14, 1, 23, 238}, {14, 1, 24, 240}, {14, 1, 25, 251},
    {14, 2, 26, 254}, {14, 1, 28, 239}, {14, 1, 29, 240}, {14, 3, 30, 254}, {14, 1, 33, 249}, {14, 1, 34, 246}, {14, 1, 35, 251}, {14, 2, 36, 254},
    {14, 1, 38, 247}, {14, 1, 39, 238}, {14, 1, 40, 240}, {14, 2, 41, 254}, {14, 1, 43, 250}, {14, 1, 44, 240}, {14, 1, 45, 252}, {14, 2, 46, 254},
    {14, 1, 48, 242}, {14, 2, 49, 238}, {14, 2, 51, 244}, {14, 1, 53, 240}, {14, 1, 54, 238}, {14, 1, 55, 240}, {14, 1, 56, 249}, {14, 2, 57, 254},
    {14, 1, 59, 244}, {14, 1, 60, 238}, {14, 1, 61, 244}, {14, 2, 62, 254}, {14, 1, 64, 247}, {14, 1, 65, 238}, {14, 1, 66, 242}, {14, 2, 67, 254},
    {14, 1, 69, 252}, {14, 1, 70, 242}, {14, 1, 71, 238}, {14, 1, 72, 240}, {14, 1, 73, 248}, {14, 1, 74, 247}, {14, 1, 75, 240}, {14, 3, 76, 254},
    {14, 1, 79, 249}, {14, 1, 80, 246}, {14, 1, 81, 251}, {14, 2, 82, 254}, {14, 1, 84, 247}, {14, 1, 85, 238}, {14, 1, 86, 240}, {14, 2, 87, 254},
    {14, 1, 89, 250}, {14, 1, 90, 238}, {14, 1, 91, 231}, {14, 3, 92, 0}, {14, 1, 95, 200}, {14, 1, 96, 238}, {14, 1, 97, 249}, {14, 2, 98, 254},
    {14, 1, 100, 251}, {14, 1, 101, 249}, {14, 1, 102, 251}, {14, 1, 103, 254}, {14, 1, 104, 252}, {14, 1, 105, 245}, {14, 2, 106, 238}, {14, 1, 108, 241},
    {14, 2, 109, 254}, {14, 1, 111, 250}, {14, 2, 112, 238}, {14, 1, 114, 242}, {14, 2, 115, 254}, {14, 1, 117, 248}, {14, 1, 118, 238}, {14, 1, 119, 242},
    {14, 2, 120, 254}, {14, 1, 122, 252}, {14, 1, 123, 245}, {14, 1, 124, 242}, {14, 1, 125, 248}, {14, 2, 126, 254}, {14, 1, 128, 245}, {14, 1, 129, 238},
    {14, 1, 130, 246}, {14, 2, 131, 254}, {14, 1, 133, 248}, {14, 1, 134, 239}, {14, 1, 135, 240}, {14, 1, 136, 251}, {14, 2, 137, 254}, {14, 1, 139, 241},
    {14, 1, 140, 238}, {14, 1, 141, 247}, {14, 2, 142, 254}, {14, 1, 144, 243}, {14, 1, 145, 246}, {14, 2, 146, 254}, {14, 1, 148, 249}, {14, 3, 149, 238},
    {14, 1, 152, 247}, {14, 1, 153, 242}, {14, 1, 154, 238}, {14, 1, 155, 239}, {14, 1, 156, 243}, {14, 2, 157, 254}, {14, 1, 159, 252}, {14, 2, 160, 238},
    {14, 1, 162, 251}, {14, 2, 163, 254}, {14, 1, 165, 239}, {14, 1, 166, 238}, {14, 1, 167, 208}, {14, 1, 168, 0}, {14, 1, 169, 212}, {14, 1, 170, 238},
    {14, 1, 171, 240}, {14, 3, 172, 254}, {14, 1, 175, 240}, {14, 1, 176, 238}, {14, 1, 177, 228}, {14, 1, 178, 234}, {14, 1, 179, 238}, {14, 1, 180, 243},
    {14, 2, 181, 254}, {14, 1, 183, 252}, {14, 1, 184, 238}, {14, 1, 185, 244}, {14, 2, 186, 254}, {14, 1, 188, 252}, {14, 1, 189, 247}, {14, 1, 190, 246},
    {14, 1, 191, 252}, {14, 2, 192, 254}, {14, 1, 194, 244}, {14, 1, 195, 238}, {14, 1, 196, 244}, {14, 2, 197, 254}, {14, 1, 199, 247}, {14, 1, 200, 238},
    {14, 1, 201, 240}, {14, 2, 202, 254}, {14, 1, 204, 250}, {14, 2, 205, 238}, {14, 1, 207, 251}, {14, 2, 208, 254}, {14, 1, 210, 250}, {14, 1, 211, 246},
    {14, 1, 212, 250}, {14, 2, 213, 254}, {14, 1, 215, 251}, {14, 1, 216, 238}, {14, 1, 217, 239}, {14, 1, 218, 252}, {14, 1, 219, 254}, {14, 1, 220, 251},
    {14, 1, 221, 240}, {14, 1, 222, 238}, {14, 1, 223, 246}, {14, 2, 224, 254}, {14, 1, 226, 246}, {14, 1, 227, 238}, {14, 1, 228, 232}, {14, 27, 229, 0},
    {15, 9, 0, 0}, {15, 1, 9, 216}, {15, 1, 10, 238}, {15, 1, 11, 242}, {15, 2, 12, 254}, {15, 1, 14, 251}, {15, 1, 15, 238}, {15, 1, 16, 232},
    {15, 2, 17, 238}, {15, 1, 19, 251}, {15, 1, 20, 254}, {15, 1, 21, 252}, {15, 3, 22, 242}, {15, 1, 25, 248}, {15, 2, 26, 254}, {15, 1, 28, 242},
    {15, 1, 29, 240}, {15, 2, 30, 254}, {15, 1, 32, 250}, {15, 2, 33, 238}, {15, 1, 35, 243}, {15, 2, 36, 254}, {15, 1, 38, 249}, {15, 1, 39, 238},
    {15, 1, 40, 240}, {15, 2, 41, 254}, {15, 1, 43, 251}, {15, 1, 44, 250}, {15, 2, 45, 254}, {15, 1, 47, 245}, {15, 5, 48, 238}, {15, 1, 53, 240},
    {15, 1, 54, 242}, {15, 1, 55, 244}, {15, 1, 56, 248}, {15, 2, 57, 254}, {15, 1, 59, 246}, {15, 1, 60, 238}, {15, 1, 61, 244}, {15, 2, 62, 254},
    {15, 1, 64, 247}, {15, 1, 65, 238}, {15, 1, 66, 247}, {15, 2, 67, 254}, {15, 1, 69, 245}, {15, 4, 70, 238}, {15, 2, 74, 240}, {15, 2, 76, 254},
    {15, 1, 78, 250}, {15, 2, 79, 238}, {15, 1, 81, 243}, {15, 2, 82, 254}, {15, 1, 84, 249}, {15, 1, 85, 238}, {15, 1, 86, 240}, {15, 2, 87, 254},
    {15, 1, 89, 250}, {15, 1, 90, 238}, {15, 1, 91, 231}, {15, 3, 92, 0}, {15, 1, 95, 200}, {15, 1, 96, 238}, {15, 1, 97, 249}, {15, 7, 98, 254},
    {15, 1, 105, 249}, {15, 1, 106, 241}, {15, 1, 107, 238}, {15, 1, 108, 241}, {15, 2, 109, 254}, {15, 1, 111, 250}, {15, 2, 112, 238}, {15, 1, 114, 242},
    {15, 2, 115, 254}, {15, 1, 117, 248}, {15, 1, 118, 238}, {15, 1, 119, 247}, {15, 2, 120, 254}, {15, 1, 122, 246}, {15, 2, 123, 238}, {15, 1, 125, 245},
    {15, 2, 126, 254}, {15, 1, 128, 245}, {15, 1, 129, 238}, {15, 1, 130, 251}, {15, 2, 131, 254}, {15, 1, 133, 240}, {15, 2, 134, 238}, {15, 1, 136, 245},
    {15, 2, 137, 254}, {15, 1, 139, 246}, {15, 1, 140, 238}, {15, 1, 141, 247}, {15, 2, 142, 254}, {15, 1, 144, 248}, {15, 2, 145, 254}, {15, 1, 147, 251},
    {15, 1, 148, 239}, {15, 5, 149, 238}, {15, 1, 154, 241}, {15, 1, 155, 243}, {15, 1, 156, 245}, {15, 1, 157, 252}, {15, 2, 158, 254}, {15, 2, 160, 238},
    {15, 1, 162, 251}, {15, 2, 163, 254}, {15, 1, 165, 239}, {15, 1, 166, 238}, {15, 1, 167, 208}, {15, 1, 168, 0}, {15, 1, 169, 212}, {15, 1, 170, 238},
    {15, 1, 171, 241}, {15, 3, 172, 254}, {15, 1, 175, 239}, {15, 1, 176, 238}, {15, 1, 177, 190}, {15, 1, 178, 224}, {15, 1, 179, 238}, {15, 1, 180, 242},
    {15, 2, 181, 254}, {15, 1, 183, 252}, {15, 1, 184, 238}, {15, 1, 185, 244}, {15, 2, 186, 254}, {15, 1, 188, 247}, {15, 2, 189, 238}, {15, 1, 191, 247},
    {15, 2, 192, 254}, {15, 1, 194, 245}, {15, 1, 195, 238}, {15, 1, 196, 244}, {15, 2, 197, 254}, {15, 1, 199, 247}, {15, 1, 200, 238}, {15, 1, 201, 240},
    {15, 2, 202, 254}, {15, 1, 204, 250}, {15, 2, 205, 238}, {15, 1, 207, 251}, {15, 2, 208, 254}, {15, 1, 210, 239}, {15, 1, 211, 238}, {15, 1, 212, 239},
    {15, 3, 213, 254}, {15, 1, 216, 238}, {15, 1, 217, 244}, {15, 2, 218, 254}, {15, 1, 220, 247}, {15, 2, 221, 242}, {15, 1, 223, 243}, {15, 2, 224, 254},
    {15, 1, 226, 250}, {15, 1, 227, 238}, {15, 1, 228, 232}, {15, 27, 229, 0}, {16, 9, 0, 0}, {16, 1, 9, 216}, {16, 1, 10, 238}, {16, 1, 11, 242},
    {16, 2, 12, 254}, {16, 1, 14, 251}, {16, 1, 15, 238}, {16, 1, 16, 232}, {16, 2, 17, 238}, {16, 9, 19, 254}, {16, 1, 28, 243}, {16, 1, 29, 240},
    {16, 2, 30, 254}, {16, 1, 32, 250}, {16, 2, 33, 238}, {16, 1, 35, 242}, {16, 2, 36, 254}, {16, 1, 38, 249}, {16, 1, 39, 238}, {16, 1, 40, 240},
    {16, 5, 41, 254}, {16, 1, 46, 252}, {16, 1, 47, 239}, {16, 3, 48, 238}, {16, 1, 51, 241}, {16, 1, 52, 250}, {16, 6, 53, 254}, {16, 1, 59, 246},
    {16, 1, 60, 238}, {16, 1, 61, 244}, {16, 2, 62, 254}, {16, 1, 64, 247}, {16, 1, 65, 238}, {16, 1, 66, 250}, {16, 2, 67, 254}, {16, 1, 69, 242},
    {16, 5, 70, 238}, {16, 1, 75, 240}, {16, 2, 76, 254}, {16, 1, 78, 250}, {16, 2, 79, 238}, {16, 1, 81, 242}, {16, 2, 82, 254}, {16, 1, 84, 249},
    {16, 1, 85, 238}, {16, 1, 86, 240}, {16, 2, 87, 254}, {16, 1, 89, 250}, {16, 1, 90, 238}, {16, 1, 91, 231}, {16, 3, 92, 0}, {16, 1, 95, 200},
    {16, 1, 96, 238}, {16, 1, 97, 249}, {16, 2, 98, 254}, {16, 1, 100, 249}, {16, 1, 101, 245}, {16, 1, 102, 246}, {16, 1, 103, 250}, {16, 2, 104, 254},
    {16, 1, 106, 252}, {16, 1, 107, 239}, {16, 1, 108, 241}, {16, 2, 109, 254}, {16, 1, 111, 250}, {16, 2, 112, 238}, {16, 1, 114, 242}, {16, 2, 115, 254},
    {16, 1, 117, 248}, {16, 1, 118, 238}, {16, 1, 119, 250}, {16, 2, 120, 254}, {16, 1, 122, 242}, {16, 2, 123, 238}, {16, 1, 125, 245}, {16, 2, 126, 254},
    {16, 1, 128, 245}, {16, 1, 129, 239}, {16, 3, 130, 254}, {16, 3, 133, 238}, {16, 1, 136, 243}, {16, 2, 137, 254}, {16, 1, 139, 248}, {16, 1, 140, 238},
    {16, 1, 141, 247}, {16, 5, 142, 254}, {16, 1, 147, 245}, {16, 4, 148, 238}, {16, 1, 152, 246}, {16, 1, 153, 252}, {16, 6, 154, 254}, {16, 2, 160, 238},
    {16, 1, 162, 251}, {16, 2, 163, 254}, {16, 1, 165, 239}, {16, 1, 166, 238}, {16, 1, 167, 208}, {16, 1, 168, 0}, {16, 1, 169, 212}, {16, 1, 170, 238},
    {16, 1, 171, 240}, {16, 3, 172, 254}, {16, 1, 175, 240}, {16, 1, 176, 238}, {16, 1, 177, 228}, {16, 1, 178, 198}, {16, 1, 179, 238}, {16, 1, 180, 243},
    {16, 2, 181, 254}, {16, 1, 183, 252}, {16, 1, 184, 238}, {16, 1, 185, 244}, {16, 2, 186, 254}, {16, 1, 188, 247}, {16, 2, 189, 238}, {16, 1, 191, 245},
    {16, 2, 192, 254}, {16, 1, 194, 245}, {16, 1, 195, 238}, {16, 1, 196, 244}, {16, 2, 197, 254}, {16, 1, 199, 247}, {16, 1, 200, 238}, {16, 1, 201, 240},
    {16, 2, 202, 254}, {16, 1, 204, 250}, {16, 2, 205, 238}, {16, 1, 207, 251}, {16, 2, 208, 254}, {16, 1, 210, 239}, {16, 2, 211, 238}, {16, 3, 213, 254},
    {16, 1, 216, 238}, {16, 1, 217, 246}, {16, 8, 218, 254}, {16, 1, 226, 251}, {16, 1, 227, 238}, {16, 1, 228, 232}, {16, 27, 229, 0}, {17, 9, 0, 0},
    {17, 1, 9, 216}, {17, 1, 10, 238}, {17, 1, 11, 242}, {17, 2, 12, 254}, {17, 1, 14, 251}, {17, 1, 15, 238}, {17, 1, 16, 232}, {17, 1, 17, 238},
    {17, 1, 18, 239}, {17, 2, 19, 254}, {17, 1, 21, 252}, {17, 6, 22, 245}, {17, 1, 28, 241}, {17, 1, 29, 240}, {17, 2, 30, 254}, {17, 1, 32, 250},
    {17, 2, 33, 238}, {17, 1, 35, 241}, {17, 2, 36, 254}, {17, 1, 38, 249}, {17, 1, 39, 238}, {17, 1, 40, 240}, {17, 3, 41, 254}, {17, 1, 44, 251},
    {17, 2, 45, 254}, {17, 1, 47, 246}, {17, 2, 48, 238}, {17, 1, 50, 239}, {17, 1, 51, 252}, {17, 2, 52, 254}, {17, 1, 54, 247}, {17, 1, 55, 244},
    {17, 1, 56, 247}, {17, 2, 57, 254}, {17, 1, 59, 246}, {17, 1, 60, 238}, {17, 1, 61, 244}, {17, 2, 62, 254}, {17, 1, 64, 247}, {17, 1, 65, 238},
    {17, 1, 66, 250}, {17, 2, 67, 254}, {17, 1, 69, 242}, {17, 1, 70, 238}, {17, 1, 71, 237}, {17, 3, 72, 238}, {17, 1, 75, 240}, {17, 2, 76, 254},
    {17, 1, 78, 250}, {17, 2, 79, 238}, {17, 1, 81, 241}, {17, 2, 82, 254}, {17, 1, 84, 249}, {17, 1, 85, 238}, {17, 1, 86, 240}, {17, 2, 87, 254},
    {17, 1, 89, 250}, {17, 1, 90, 238}, {17, 1, 91, 231}, {17, 3, 92, 0}, {17, 1, 95, 200}, {17, 1, 96, 238}, {17, 1, 97, 249}, {17, 2, 98, 254},
    {17, 1, 100, 244}, {17, 2, 101, 238}, {17, 1, 103, 239}, {17, 1, 104, 252}, {17, 2, 105, 254}, {17, 1, 107, 242}, {17, 1, 108, 241}, {17, 2, 109, 254},
    {17, 1, 111, 250}, {17, 2, 112, 238}, {17, 1, 114, 242}, {17, 2, 115, 254}, {17, 1, 117, 248}, {17, 1, 118, 238}, {17, 1, 119, 250}, {17, 2, 120, 254},
    {17, 1, 122, 242}, {17, 2, 123, 238}, {17, 1, 125, 245}, {17, 2, 126, 254}, {17, 1, 128, 245}, {17, 1, 129, 239}, {17, 3, 130, 254}, {17, 3, 133, 238},
    {17, 1, 136, 243}, {17, 2, 137, 254}, {17, 1, 139, 248}, {17, 1, 140, 238}, {17, 1, 141, 247}, {17, 2, 142, 254}, {17, 1, 144, 251}, {17, 2, 145, 254},
    {17, 1, 147, 252}, {17, 1, 148, 240}, {17, 2, 149, 238}, {17, 1, 151, 245}, {17, 2, 152, 254}, {17, 1, 154, 251}, {17, 1, 155, 245}, {17, 1, 156, 243},
    {17, 1, 157, 252}, {17, 2, 158, 254}, {17, 2, 160, 238}, {17, 1, 162, 251}, {17, 2, 163, 254}, {17, 1, 165, 239}, {17, 1, 166, 238}, {17, 1, 167, 208},
    {17, 1, 168, 0}, {17, 1, 169, 212}, {17, 2, 170, 238}, {17, 1, 172, 252}, {17, 2, 173, 254}, {17, 1, 175, 243}, {17, 4, 176, 238}, {17, 1, 180, 246},
    {17, 2, 181, 254}, {17, 1, 183, 249}, {17, 1, 184, 238}, {17, 1, 185, 244}, {17, 2, 186, 254}, {17, 1, 188, 247}, {17, 2, 189, 238}, {17, 1, 191, 245},
    {17, 2, 192, 254}, {17, 1, 194, 245}, {17, 1, 195, 238}, {17, 1, 196, 244}, {17, 2, 197, 254}, {17, 1, 199, 247}, {17, 1, 200, 238}, {17, 1, 201, 240},
    {17, 2, 202, 254}, {17, 1, 204, 250}, {17, 2, 205, 238}, {17, 1, 207, 251}, {17, 2, 208, 254}, {17, 1, 210, 239}, {17, 2, 211, 238}, {17, 3, 213, 254},
    {17, 1, 216, 238}, {17, 1, 217, 246}, {17, 2, 218, 254}, {17, 1, 220, 249}, {17, 5, 221, 245}, {17, 1, 226, 244}, {17, 1, 227, 238}, {17, 1, 228, 232},
    {17, 27, 229, 0}, {18, 9, 0, 0}, {18, 1, 9, 216}, {18, 1, 10, 238}, {18, 1, 11, 242}, {18, 2, 12, 254}, {18, 1, 14, 251}, {18, 1, 15, 238},
    {18, 1, 16, 232}, {18, 2, 17, 238}, {18, 1, 19, 251}, {18, 2, 20, 254}, {18, 1, 22, 240}, {18, 4, 23, 238}, {18, 2, 27, 239}, {18, 1, 29, 240},
    {18, 2, 30, 254}, {18, 1, 32, 250}, {18, 2, 33, 238}, {18, 1, 35, 241}, {18, 2, 36, 254}, {18, 1, 38, 249}, {18, 1, 39, 238}, {18, 1, 40, 240},
    {18, 2, 41, 254}, {18, 1, 43, 251}, {18, 1, 44, 241}, {18, 3, 45, 254}, {18, 1, 48, 241}, {18, 1, 49, 238}, {18, 1, 50, 242}, {18, 2, 51, 254},
    {18, 1, 53, 249}, {18, 2, 54, 238}, {18, 1, 56, 244}, {18, 2, 57, 254}, {18, 1, 59, 246}, {18, 1, 60, 238}, {18, 1, 61, 244}, {18, 2, 62, 254},
    {18, 1, 64, 247}, {18, 1, 65, 238}, {18, 1, 66, 248}, {18, 2, 67, 254}, {18, 1, 69, 245}, {18, 4, 70, 238}, {18, 2, 74, 240}, {18, 2, 76, 254},
    {18, 1, 78, 250}, {18, 2, 79, 238}, {18, 1, 81, 241}, {18, 2, 82, 254}, {18, 1, 84, 249}, {18, 1, 85, 238}, {18, 1, 86, 240}, {18, 2, 87, 254},
    {18, 1, 89, 250}, {18, 1, 90, 238}, {18, 1, 91, 231}, {18, 3, 92, 0}, {18, 1, 95, 200}, {18, 1, 96, 238}, {18, 1, 97, 249}, {18, 2, 98, 254},
    {18, 1, 100, 244}, {18, 2, 101, 238}, {18, 1, 103, 239}, {18, 3, 104, 254}, {18, 1, 107, 242}, {18, 1, 108, 241}, {18, 2, 109, 254}, {18, 1, 111, 251},
    {18, 2, 112, 238}, {18, 1, 114, 242}, {18, 2, 115, 254}, {18, 1, 117, 248}, {18, 1, 118, 238}, {18, 1, 119, 248}, {18, 2, 120, 254}, {18, 1, 122, 244},
    {18, 2, 123, 238}, {18, 1, 125, 245}, {18, 2, 126, 254}, {18, 1, 128, 245}, {18, 1, 129, 238}, {18, 1, 130, 251}, {18, 2, 131, 254}, {18, 1, 133, 240},
    {18, 2, 134, 238}, {18, 1, 136, 245}, {18, 2, 137, 254}, {18, 1, 139, 246}, {18, 1, 140, 238}, {18, 1, 141, 247}, {18, 2, 142, 254}, {18, 1, 144, 243},
    {18, 1, 145, 248}, {18, 2, 146, 254}, {18, 1, 148, 249}, {18, 2, 149, 238}, {18, 1, 151, 250}, {18, 2, 152, 254}, {18, 1, 154, 241}, {18, 2, 155, 238},
    {18, 1, 157, 252}, {18, 2, 158, 254}, {18, 2, 160, 238}, {18, 1, 162, 251}, {18, 2, 163, 254}, {18, 1, 165, 239}, {18, 1, 166, 238}, {18, 1, 167, 208},
    {18, 1, 168, 0}, {18, 1, 169, 210}, {18, 2, 170, 238}, {18, 1, 172, 248}, {18, 2, 173, 254}, {18, 1, 175, 249}, {18, 3, 176, 238}, {18, 1, 179, 239},
    {18, 1, 180, 252}, {18, 2, 181, 254}, {18, 1, 183, 245}, {18, 1, 184, 238}, {18, 1, 185, 244}, {18, 2, 186, 254}, {18, 1, 188, 247}, {18, 2, 189, 238},
    {18, 1, 191, 245}, {18, 2, 192, 254}, {18, 1, 194, 245}, {18, 1, 195, 238}, {18, 1, 196, 244}, {18, 2, 197, 254}, {18, 1, 199, 247}, {18, 1, 200, 238},
    {18, 1, 201, 240}, {18, 2, 202, 254}, {18, 1, 204, 250}, {18, 2, 205, 238}, {18, 1, 207, 251}, {18, 2, 208, 254}, {18, 1, 210, 239}, {18, 2, 211, 238},
    {18, 3, 213, 254}, {18, 1, 216, 238}, {18, 1, 217, 244}, {18, 2, 218, 254}, {18, 1, 220, 247}, {18, 5, 221, 238}, {18, 1, 226, 240}, {18, 1, 227, 238},
    {18, 1, 228, 232}, {18, 27, 229, 0}, {19, 9, 0, 0}, {19, 1, 9, 216}, {19, 1, 10, 238}, {19, 1, 11, 242}, {19, 2, 12, 254}, {19, 1, 14, 251},
    {19, 1, 15, 238}, {19, 1, 16, 232}, {19, 2, 17, 238}, {19, 1, 19, 246}, {19, 2, 20, 254}, {19, 1, 22, 250}, {19, 1, 23, 241}, {19, 1, 24, 238},
    {19, 1, 25, 239}, {19, 1, 26, 244}, {19, 1, 27, 251}, {19, 1, 28, 241}, {19, 1, 29, 240}, {19, 2, 30, 254}, {19, 1, 32, 250}, {19, 2, 33, 238},
    {19, 1, 35, 241}, {19, 2, 36, 254}, {19, 1, 38, 249}, {19, 1, 39, 238}, {19, 1, 40, 240}, {19, 2, 41, 254}, {19, 1, 43, 250}, {19, 1, 44, 238},
    {19, 1, 45, 246}, {19, 2, 46, 254}, {19, 1, 48, 251}, {19, 1, 49, 238}, {19, 1, 50, 242}, {19, 2, 51, 254}, {19, 1, 53, 250}, {19, 2, 54, 239},
    {19, 1, 56, 248}, {19, 2, 57, 254}, {19, 1, 59, 246}, {19, 1, 60, 238}, {19, 1, 61, 244}, {19, 2, 62, 254}, {19, 1, 64, 247}, {19, 1, 65, 238},
    {19, 1, 66, 242}, {19, 2, 67, 254}, {19, 1, 69, 252}, {19, 1, 70, 242}, {19, 1, 71, 238}, {19, 1, 72, 240}, {19, 2, 73, 247}, {19, 1, 75, 240},
    {19, 2, 76, 254}, {19, 1, 78, 250}, {19, 2, 79, 238}, {19, 1, 81, 241}, {19, 2, 82, 254}, {19, 1, 84, 249}, {19, 1, 85, 238}, {19, 1, 86, 240},
    {19, 2, 87, 254}, {19, 1, 89, 250}, {19, 1, 90, 238}, {19, 1, 91, 231}, {19, 3, 92, 0}, {19, 1, 95, 200}, {19, 1, 96, 238}, {19, 1, 97, 249},
    {19, 2, 98, 254}, {19, 1, 100, 249}, {19, 1, 101, 245}, {19, 1, 102, 246}, {19, 1, 103, 251}, {19, 2, 104, 254}, {19, 1, 106, 252}, {19, 2, 107, 239},
    {19, 3, 109, 254}, {19, 1, 112, 248}, {19, 1, 113, 246}, {19, 1, 114, 251}, {19, 2, 115, 254}, {19, 1, 117, 248}, {19, 1, 118, 238}, {19, 1, 119, 244},
    {19, 2, 120, 254}, {19, 1, 122, 251}, {19, 2, 123, 243}, {19, 1, 125, 250}, {19, 2, 126, 254}, {19, 1, 128, 245}, {19, 1, 129, 238}, {19, 1, 130, 246},
    {19, 2, 131, 254}, {19, 1, 133, 248}, {19, 1, 134, 239}, {19, 1, 135, 240}, {19, 1, 136, 251}, {19, 2, 137, 254}, {19, 1, 139, 241}, {19, 1, 140, 238},
    {19, 1, 141, 247}, {19, 2, 142, 254}, {19, 1, 144, 243}, {19, 1, 145, 240}, {19, 1, 146, 252}, {19, 2, 147, 254}, {19, 1, 149, 243}, {19, 1, 150, 238},
    {19, 1, 151, 250}, {19, 2, 152, 254}, {19, 1, 154, 244}, {19, 1, 155, 238}, {19, 1, 156, 242}, {19, 1, 157, 252}, {19, 2, 158, 254}, {19, 2, 160, 238},
    {19, 1, 162, 251}, {19, 2, 163, 254}, {19, 1, 165, 239}, {19, 1, 166, 238}, {19, 1, 167, 208}, {19, 2, 168, 0}, {19, 1, 170, 202}, {19, 1, 171, 238},
    {19, 1, 172, 240}, {19, 1, 173, 252}, {19, 2, 174, 254}, {19, 1, 176, 248}, {19, 2, 177, 243}, {19, 1, 179, 250}, {19, 2, 180, 254}, {19, 1, 182, 251},
    {19, 1, 183, 239}, {19, 1, 184, 238}, {19, 1, 185, 244}, {19, 2, 186, 254}, {19, 1, 188, 247}, {19, 2, 189, 238}, {19, 1, 191, 245}, {19, 2, 192, 254},
    {19, 1, 194, 245}, {19, 1, 195, 238}, {19, 1, 196, 244}, {19, 2, 197, 254}, {19, 1, 199, 247}, {19, 1, 200, 238}, {19, 1, 201, 240}, {19, 2, 202, 254},
    {19, 1, 204, 250}, {19, 2, 205, 238}, {19, 1, 207, 251}, {19, 2, 208, 254}, {19, 1, 210, 239}, {19, 2, 211, 238}, {19, 3, 213, 254}, {19, 1, 216, 238},
    {19, 1, 217, 239}, {19, 1, 218, 252}, {19, 2, 219, 254}, {19, 1, 221, 245}, {19, 1, 222, 239}, {19, 1, 223, 238}, {19, 1, 224, 241}, {19, 2, 225, 248},
    {19, 1, 227, 238}, {19, 1, 228, 229}, {19, 27, 229, 0}, {20, 9, 0, 0}, {20, 1, 9, 216}, {20, 1, 10, 238}, {20, 1, 11, 242}, {20, 2, 12, 254},
    {20, 1, 14, 251}, {20, 1, 15, 238}, {20, 1, 16, 232}, {20, 1, 17, 234}, {20, 1, 18, 238}, {20, 1, 19, 239}, {20, 1, 20, 250}, {20, 7, 21, 254},
    {20, 1, 28, 241}, {20, 1, 29, 240}, {20, 2, 30, 254}, {20, 1, 32, 250}, {20, 2, 33, 238}, {20, 1, 35, 241}, {20, 2, 36, 254}, {20, 1, 38, 249},
    {20, 1, 39, 238}, {20, 1, 40, 240}, {20, 2, 41, 254}, {20, 1, 43, 250}, {20, 1, 44, 238}, {20, 1, 45, 239}, {20, 1, 46, 251}, {20, 2, 47, 254},
    {20, 1, 49, 246}, {20, 1, 50, 239}, {20, 1, 51, 252}, {20, 4, 52, 254}, {20, 1, 56, 252}, {20, 2, 57, 254}, {20, 1, 59, 246}, {20, 1, 60, 238},
    {20, 1, 61, 244}, {20, 2, 62, 254}, {20, 1, 64, 247}, {20, 2, 65, 238}, {20, 1, 67, 247}, {20, 6, 68, 254}, {20, 1, 74, 247}, {20, 1, 75, 240},
    {20, 2, 76, 254}, {20, 1, 78, 250}, {20, 2, 79, 238}, {20, 1, 81, 241}, {20, 2, 82, 254}, {20, 1, 84, 249}, {20, 1, 85, 238}, {20, 1, 86, 240},
    {20, 2, 87, 254}, {20, 1, 89, 250}, {20, 1, 90, 238}, {20, 1, 91, 231}, {20, 3, 92, 0}, {20, 1, 95, 200}, {20, 1, 96, 238}, {20, 1, 97, 249},
    {20, 7, 98, 254}, {20, 1, 105, 252}, {20, 1, 106, 242}, {20, 2, 107, 238}, {20, 1, 109, 250}, {20, 4, 110, 254}, {20, 1, 114, 252}, {20, 2, 115, 254},
    {20, 1, 117, 248}, {20, 1, 118, 238}, {20, 1, 119, 239}, {20, 1, 120, 251}, {20, 4, 121, 254}, {20, 1, 125, 252}, {20, 2, 126, 254}, {20, 1, 128, 245},
    {20, 1, 129, 238}, {20, 1, 130, 239}, {20, 1, 131, 251}, {20, 6, 132, 254}, {20, 1, 138, 246}, {20, 2, 139, 238}, {20, 1, 141, 247}, {20, 2, 142, 254},
    {20, 1, 144, 243}, {20, 1, 145, 238}, {20, 1, 146, 244}, {20, 2, 147, 254}, {20, 1, 149, 252}, {20, 1, 150, 239}, {20, 1, 151, 245}, {20, 8, 152, 254},
    {20, 2, 160, 238}, {20, 1, 162, 251}, {20, 2, 163, 254}, {20, 1, 165, 239}, {20, 1, 166, 238}, {20, 1, 167, 208}, {20, 2, 168, 0}, {20, 1, 170, 199},
    {20, 2, 171, 238}, {20, 1, 173, 243}, {20, 1, 174, 252}, {20, 6, 175, 254}, {20, 1, 181, 251}, {20, 1, 182, 241}, {20, 2, 183, 238}, {20, 1, 185, 244},
    {20, 2, 186, 254}, {20, 1, 188, 247}, {20, 2, 189, 238}, {20, 1, 191, 245}, {20, 2, 192, 254}, {20, 1, 194, 245}, {20, 1, 195, 238}, {20, 1, 196, 244},
    {20, 2, 197, 254}, {20, 1, 199, 247}, {20, 1, 200, 238}, {20, 1, 201, 240}, {20, 2, 202, 254}, {20, 1, 204, 250}, {20, 2, 205, 238}, {20, 1, 207, 251},
    {20, 2, 208, 254}, {20, 1, 210, 239}, {20, 2, 211, 238}, {20, 3, 213, 254}, {20, 2, 216, 238}, {20, 1, 218, 243}, {20, 7, 219, 254}, {20, 1, 226, 248},
    {20, 1, 227, 238}, {20, 1, 228, 227}, {20, 27, 229, 0}, {21, 9, 0, 0}, {21, 1, 9, 216}, {21, 1, 10, 238}, {21, 1, 11, 241}, {21, 2, 12, 249},
    {21, 1, 14, 248}, {21, 1, 15, 238}, {21, 1, 16, 232}, {21, 1, 17, 223}, {21, 3, 18, 238}, {21, 1, 21, 245}, {21, 1, 22, 250}, {21, 1, 23, 252},
    {21, 1, 24, 254}, {21, 1, 25, 252}, {21, 1, 26, 249}, {21, 1, 27, 245}, {21, 2, 28, 239}, {21, 2, 30, 249}, {21, 1, 32, 247}, {21, 2, 33, 238},
    {21, 1, 35, 240}, {21, 2, 36, 249}, {21, 1, 38, 246}, {21, 1, 39, 238}, {21, 1, 40, 239}, {21, 2, 41, 249}, {21, 1, 43, 247}, {21, 2, 44, 238},
    {21, 1, 46, 242}, {21, 3, 47, 249}, {21, 1, 50, 239}, {21, 1, 51, 241}, {21, 1, 52, 250}, {21, 1, 53, 254}, {21, 1, 54, 252}, {21, 1, 55, 246},
    {21, 1, 56, 243}, {21, 2, 57, 249}, {21, 1, 59, 244}, {21, 1, 60, 238}, {21, 1, 61, 242}, {21, 2, 62, 249}, {21, 1, 64, 244}, {21, 3, 65, 238},
    {21, 1, 68, 243}, {21, 1, 69, 249}, {21, 1, 70, 252}, {21, 1, 71, 254}, {21, 1, 72, 252}, {21, 1, 73, 248}, {21, 1, 74, 241}, {21, 1, 75, 239},
    {21, 2, 76, 249}, {21, 1, 78, 247}, {21, 2, 79, 238}, {21, 1, 81, 240}, {21, 2, 82, 249}, {21, 1, 84, 246}, {21, 1, 85, 238}, {21, 1, 86, 239},
    {21, 2, 87, 249}, {21, 1, 89, 247}, {21, 1, 90, 238}, {21, 1, 91, 231}, {21, 3, 92, 0}, {21, 1, 95, 200}, {21, 1, 96, 238}, {21, 1, 97, 246},
    {21, 5, 98, 249}, {21, 1, 103, 248}, {21, 1, 104, 245}, {21, 1, 105, 240}, {21, 3, 106, 238}, {21, 1, 109, 240}, {21, 1, 110, 249}, {21, 2, 111, 252},
    {21, 1, 113, 246}, {21, 1, 114, 242}, {21, 2, 115, 249}, {21, 1, 117, 245}, {21, 2, 118, 238}, {21, 1, 120, 240}, {21, 1, 121, 249}, {21, 1, 122, 254},
    {21, 1, 123, 252}, {21, 1, 124, 246}, {21, 1, 125, 244}, {21, 2, 126, 249}, {21, 1, 128, 243}, {21, 2, 129, 238}, {21, 1, 131, 239}, {21, 1, 132, 246},
    {21, 1, 133, 251}, {21, 1, 134, 254}, {21, 1, 135, 252}, {21, 1, 136, 250}, {21, 1, 137, 243}, {21, 3, 138, 238}, {21, 1, 141, 245}, {21, 2, 142, 249},
    {21, 1, 144, 242}, {21, 2, 145, 238}, {21, 1, 147, 248}, {21, 2, 148, 249}, {21, 1, 150, 245}, {21, 1, 151, 238}, {21, 1, 152, 246}, {21, 1, 153, 252},
    {21, 1, 154, 254}, {21, 1, 155, 250}, {21, 1, 156, 241}, {21, 1, 157, 248}, {21, 2, 158, 249}, {21, 2, 160, 238}, {21, 1, 162, 248}, {21, 2, 163, 249},
    {21, 1, 165, 239}, {21, 1, 166, 238}, {21, 1, 167, 208}, {21, 2, 168, 0}, {21, 1, 170, 211}, {21, 1, 171, 237}, {21, 2, 172, 238}, {21, 1, 174, 240},
    {21, 1, 175, 247}, {21, 1, 176, 251}, {21, 1, 177, 254}, {21, 1, 178, 252}, {21, 1, 179, 250}, {21, 1, 180, 246}, {21, 1, 181, 239}, {21, 3, 182, 238},
    {21, 1, 185, 242}, {21, 2, 186, 249}, {21, 1, 188, 244}, {21, 2, 189, 238}, {21, 1, 191, 243}, {21, 2, 192, 249}, {21, 1, 194, 243}, {21, 1, 195, 238},
    {21, 1, 196, 242}, {21, 2, 197, 249}, {21, 1, 199, 244}, {21, 1, 200, 238}, {21, 1, 201, 239}, {21, 2, 202, 249}, {21, 1, 204, 247}, {21, 2, 205, 238},
    {21, 1, 207, 248}, {21, 2, 208, 249}, {21, 1, 210, 239}, {21, 2, 211, 238}, {21, 3, 213, 249}, {21, 3, 216, 238}, {21, 1, 219, 241}, {21, 1, 220, 247},
    {21, 1, 221, 251}, {21, 2, 222, 254}, {21, 1, 224, 251}, {21, 1, 225, 248}, {21, 1, 226, 241}, {21, 1, 227, 238}, {21, 1, 228, 227}, {21, 27, 229, 0},
    {22, 9, 0, 0}, {22, 1, 9, 216}, {22, 6, 10, 238}, {22, 1, 16, 232}, {22, 1, 17, 0}, {22, 1, 18, 187}, {22, 72, 19, 238}, {22, 1, 91, 231},
    {22, 3, 92, 0}, {22, 1, 95, 200}, {22, 71, 96, 238}, {22, 1, 167, 208}, {22, 3, 168, 0}, {22, 1, 171, 217}, {22, 1, 172, 236}, {22, 10, 173, 238},
    {22, 1, 183, 237}, {22, 44, 184, 238}, {22, 1, 228, 227}, {22, 27, 229, 0}, {23, 9, 0, 0}, {23, 1, 9, 213}, {23, 6, 10, 228}, {23, 1, 16, 199},
    {23, 2, 17, 0}, {23, 1, 19, 220}, {23, 1, 20, 229}, {23, 1, 21, 202}, {23, 5, 22, 238}, {23, 1, 27, 202}, {23, 1, 28, 187}, {23, 21, 29, 228},
    {23, 1, 50, 230}, {23, 5, 51, 238}, {23, 1, 56, 198}, {23, 9, 57, 228}, {23, 1, 66, 225}, {23, 1, 67, 192}, {23, 1, 68, 235}, {23, 5, 69, 238},
    {23, 1, 74, 235}, {23, 16, 75, 228}, {23, 1, 91, 225}, {23, 3, 92, 0}, {23, 1, 95, 191}, {23, 9, 96, 228}, {23, 1, 105, 227}, {23, 1, 106, 221},
    {23, 1, 107, 214}, {23, 1, 108, 192}, {23, 1, 109, 237}, {23, 4, 110, 238}, {23, 1, 114, 235}, {23, 4, 115, 228}, {23, 1, 119, 230}, {23, 1, 120, 203},
    {23, 4, 121, 238}, {23, 1, 125, 234}, {23, 4, 126, 228}, {23, 1, 130, 227}, {23, 1, 131, 232}, {23, 5, 132, 238}, {23, 1, 137, 236}, {23, 1, 138, 229},
    {23, 1, 139, 186}, {23, 11, 140, 228}, {23, 1, 151, 235}, {23, 4, 152, 238}, {23, 1, 156, 203}, {23, 1, 157, 230}, {23, 9, 158, 228}, {23, 5, 167, 0},
    {23, 1, 172, 211}, {23, 1, 173, 224}, {23, 1, 174, 232}, {23, 1, 175, 203}, {23, 4, 176, 238}, {23, 1, 180, 237}, {23, 1, 181, 231}, {23, 1, 182, 222},
    {23, 1, 183, 217}, {23, 34, 184, 228}, {23, 1, 218, 226}, {23, 1, 219, 201}, {23, 1, 220, 203}, {23, 4, 221, 238}, {23, 1, 225, 203}, {23, 1, 226, 232},
    {23, 1, 227, 199}, {23, 1, 228, 214}, {23, 27, 229, 0}, {24, 255, 0, 0}, {24, 1, 255, 0}, {25, 255, 0, 0}, {25, 1, 255, 0}, {26, 255, 0, 0},
    {26, 1, 255, 0}, {27, 255, 0, 0}, {27, 1, 255, 0}, {28, 255, 0, 0}, {28, 1, 255, 0}, {29, 255, 0, 0}, {29, 1, 255, 0}, {30, 255, 0, 0},
    {30, 1, 255, 0}, {31, 255, 0, 0}, {31, 1, 255, 0},
};
static const PortLabelRun sPortTboOn[2741] = {
    {0, 255, 0, 0}, {0, 1, 255, 0}, {1, 255, 0, 0}, {1, 1, 255, 0}, {2, 255, 0, 0}, {2, 1, 255, 0}, {3, 42, 0, 0}, {3, 1, 42, 104},
    {3, 6, 43, 95}, {3, 1, 49, 104}, {3, 14, 50, 0}, {3, 1, 64, 103}, {3, 6, 65, 95}, {3, 1, 71, 108}, {3, 8, 72, 0}, {3, 7, 80, 95},
    {3, 4, 87, 0}, {3, 1, 91, 102}, {3, 6, 92, 95}, {3, 1, 98, 94}, {3, 34, 99, 0}, {3, 1, 133, 106}, {3, 6, 134, 95}, {3, 1, 140, 103},
    {3, 9, 141, 0}, {3, 1, 150, 106}, {3, 6, 151, 95}, {3, 1, 157, 103}, {3, 14, 158, 0}, {3, 1, 172, 105}, {3, 6, 173, 95}, {3, 1, 179, 106},
    {3, 29, 180, 0}, {3, 1, 209, 102}, {3, 12, 210, 95}, {3, 1, 222, 103}, {3, 33, 223, 0}, {4, 7, 0, 0}, {4, 15, 7, 112}, {4, 1, 22, 93},
    {4, 19, 23, 0}, {4, 1, 42, 109}, {4, 6, 43, 116}, {4, 1, 49, 109}, {4, 14, 50, 0}, {4, 1, 64, 94}, {4, 6, 65, 116}, {4, 1, 71, 114},
    {4, 8, 72, 0}, {4, 7, 80, 116}, {4, 1, 87, 102}, {4, 3, 88, 0}, {4, 1, 91, 105}, {4, 7, 92, 116}, {4, 4, 99, 0}, {4, 1, 103, 111},
    {4, 7, 104, 112}, {4, 2, 111, 111}, {4, 1, 113, 89}, {4, 1, 114, 108}, {4, 18, 115, 0}, {4, 1, 133, 110}, {4, 6, 134, 116}, {4, 1, 140, 94},
    {4, 9, 141, 0}, {4, 1, 150, 110}, {4, 6, 151, 116}, {4, 1, 157, 108}, {4, 14, 158, 0}, {4, 1, 172, 96}, {4, 6, 173, 116}, {4, 1, 179, 111},
    {4, 6, 180, 0}, {4, 1, 186, 105}, {4, 1, 187, 111}, {4, 1, 188, 115}, {4, 5, 189, 116}, {4, 1, 194, 98}, {4, 1, 195, 89}, {4, 1, 196, 103},
    {4, 12, 197, 0}, {4, 1, 209, 107}, {4, 12, 210, 116}, {4, 1, 222, 108}, {4, 33, 223, 0}, {5, 7, 0, 0}, {5, 15, 7, 116}, {5, 1, 22, 105},
    {5, 19, 23, 0}, {5, 1, 42, 109}, {5, 1, 43, 116}, {5, 1, 44, 140}, {5, 2, 45, 171}, {5, 1, 47, 140}, {5, 1, 48, 116}, {5, 1, 49, 109},
    {5, 14, 50, 0}, {5, 1, 64, 94}, {5, 1, 65, 116}, {5, 1, 66, 135}, {5, 2, 67, 171}, {5, 1, 69, 162}, {5, 1, 70, 116}, {5, 1, 71, 114},
    {5, 8, 72, 0}, {5, 2, 80, 116}, {5, 1, 82, 168}, {5, 1, 83, 171}, {5, 1, 84, 168}, {5, 1, 85, 118}, {5, 1, 86, 116}, {5, 1, 87, 102},
    {5, 3, 88, 0}, {5, 1, 91, 105}, {5, 1, 92, 116}, {5, 1, 93, 126}, {5, 2, 94, 171}, {5, 1, 96, 168}, {5, 1, 97, 117}, {5, 1, 98, 116},
    {5, 4, 99, 0}, {5, 12, 103, 116}, {5, 1, 115, 114}, {5, 1, 116, 101}, {5, 16, 117, 0}, {5, 1, 133, 110}, {5, 1, 134, 116}, {5, 1, 135, 151},
    {5, 2, 136, 171}, {5, 1, 138, 135}, {5, 1, 139, 116}, {5, 1, 140, 94}, {5, 9, 141, 0}, {5, 1, 150, 110}, {5, 1, 151, 116}, {5, 1, 152, 151},
    {5, 2, 153, 171}, {5, 1, 155, 135}, {5, 1, 156, 116}, {5, 1, 157, 108}, {5, 14, 158, 0}, {5, 1, 172, 96}, {5, 1, 173, 116}, {5, 1, 174, 144},
    {5, 2, 175, 171}, {5, 1, 177, 151}, {5, 1, 178, 116}, {5, 1, 179, 111}, {5, 5, 180, 0}, {5, 1, 185, 89}, {5, 11, 186, 116}, {5, 1, 197, 108},
    {5, 11, 198, 0}, {5, 1, 209, 107}, {5, 1, 210, 116}, {5, 1, 211, 133}, {5, 2, 212, 171}, {5, 1, 214, 151}, {5, 2, 215, 116}, {5, 1, 217, 162},
    {5, 2, 218, 171}, {5, 1, 220, 135}, {5, 1, 221, 116}, {5, 1, 222, 108}, {5, 33, 223, 0}, {6, 7, 0, 0}, {6, 2, 7, 116}, {6, 11, 9, 218},
    {6, 1, 20, 135}, {6, 1, 21, 116}, {6, 1, 22, 105}, {6, 19, 23, 0}, {6, 1, 42, 109}, {6, 1, 43, 116}, {6, 1, 44, 184}, {6, 2, 45, 248},
    {6, 1, 47, 184}, {6, 1, 48, 116}, {6, 1, 49, 109}, {6, 14, 50, 0}, {6, 1, 64, 94}, {6, 1, 65, 116}, {6, 1, 66, 168}, {6, 2, 67, 248},
    {6, 1, 69, 233}, {6, 1, 70, 116}, {6, 1, 71, 114}, {6, 8, 72, 0}, {6, 1, 80, 116}, {6, 1, 81, 117}, {6, 1, 82, 246}, {6, 1, 83, 248},
    {6, 1, 84, 246}, {6, 1, 85, 124}, {6, 1, 86, 116}, {6, 1, 87, 102}, {6, 3, 88, 0}, {6, 1, 91, 105}, {6, 1, 92, 116}, {6, 1, 93, 144},
    {6, 2, 94, 248}, {6, 1, 96, 245}, {6, 1, 97, 118}, {6, 1, 98, 116}, {6, 4, 99, 0}, {6, 1, 103, 116}, {6, 1, 104, 117}, {6, 6, 105, 218},
    {6, 1, 111, 206}, {6, 1, 112, 162}, {6, 1, 113, 118}, {6, 2, 114, 116}, {6, 1, 116, 109}, {6, 16, 117, 0}, {6, 1, 133, 110}, {6, 1, 134, 116},
    {6, 1, 135, 206}, {6, 2, 136, 248}, {6, 1, 138, 162}, {6, 1, 139, 116}, {6, 1, 140, 94}, {6, 9, 141, 0}, {6, 1, 150, 110}, {6, 1, 151, 116},
    {6, 1, 152, 211}, {6, 2, 153, 248}, {6, 1, 155, 162}, {6, 1, 156, 116}, {6, 1, 157, 108}, {6, 14, 158, 0}, {6, 1, 172, 96}, {6, 1, 173, 116},
    {6, 1, 174, 196}, {6, 2, 175, 248}, {6, 1, 177, 211}, {6, 1, 178, 116}, {6, 1, 179, 111}, {6, 4, 180, 0}, {6, 1, 184, 109}, {6, 3, 185, 116},
    {6, 1, 188, 144}, {6, 1, 189, 218}, {6, 1, 190, 243}, {6, 1, 191, 246}, {6, 1, 192, 235}, {6, 1, 193, 196}, {6, 1, 194, 133}, {6, 3, 195, 116},
    {6, 1, 198, 104}, {6, 10, 199, 0}, {6, 1, 209, 107}, {6, 1, 210, 116}, {6, 1, 211, 151}, {6, 1, 212, 246}, {6, 1, 213, 248}, {6, 1, 214, 218},
    {6, 2, 215, 116}, {6, 1, 217, 235}, {6, 2, 218, 248}, {6, 1, 220, 162}, {6, 1, 221, 116}, {6, 1, 222, 108}, {6, 33, 223, 0}, {7, 7, 0, 0},
    {7, 2, 7, 116}, {7, 11, 9, 245}, {7, 1, 20, 144}, {7, 1, 21, 116}, {7, 1, 22, 106}, {7, 1, 23, 102}, {7, 5, 24, 93}, {7, 1, 29, 101},
    {7, 6, 30, 0}, {7, 1, 36, 103}, {7, 4, 37, 93}, {7, 1, 41, 102}, {7, 1, 42, 109}, {7, 1, 43, 116}, {7, 1, 44, 184}, {7, 2, 45, 245},
    {7, 1, 47, 184}, {7, 1, 48, 116}, {7, 1, 49, 109}, {7, 6, 50, 0}, {7, 1, 56, 103}, {7, 5, 57, 93}, {7, 1, 62, 102}, {7, 1, 63, 0},
    {7, 1, 64, 94}, {7, 1, 65, 116}, {7, 1, 66, 162}, {7, 2, 67, 245}, {7, 1, 69, 230}, {7, 1, 70, 116}, {7, 1, 71, 114}, {7, 2, 72, 0},
    {7, 1, 74, 103}, {7, 5, 75, 93}, {7, 1, 80, 116}, {7, 1, 81, 117}, {7, 3, 82, 245}, {7, 1, 85, 124}, {7, 1, 86, 116}, {7, 1, 87, 106},
    {7, 2, 88, 93}, {7, 1, 90, 103}, {7, 1, 91, 106}, {7, 1, 92, 116}, {7, 1, 93, 144}, {7, 2, 94, 245}, {7, 1, 96, 242}, {7, 1, 97, 118},
    {7, 1, 98, 116}, {7, 4, 99, 0}, {7, 1, 103, 116}, {7, 1, 104, 118}, {7, 1, 105, 242}, {7, 7, 106, 245}, {7, 1, 113, 230}, {7, 1, 114, 120},
    {7, 1, 115, 116}, {7, 1, 116, 92}, {7, 13, 117, 0}, {7, 1, 130, 103}, {7, 2, 131, 93}, {7, 1, 133, 92}, {7, 1, 134, 116}, {7, 1, 135, 206},
    {7, 2, 136, 245}, {7, 1, 138, 162}, {7, 1, 139, 116}, {7, 1, 140, 94}, {7, 1, 141, 0}, {7, 1, 142, 102}, {7, 5, 143, 93}, {7, 1, 148, 102},
    {7, 1, 149, 0}, {7, 1, 150, 110}, {7, 1, 151, 116}, {7, 1, 152, 206}, {7, 2, 153, 245}, {7, 1, 155, 162}, {7, 1, 156, 116}, {7, 1, 157, 108},
    {7, 5, 158, 0}, {7, 1, 163, 101}, {7, 1, 164, 103}, {7, 5, 165, 93}, {7, 1, 170, 102}, {7, 1, 171, 0}, {7, 1, 172, 96}, {7, 1, 173, 116},
    {7, 1, 174, 196}, {7, 2, 175, 245}, {7, 1, 177, 211}, {7, 1, 178, 116}, {7, 1, 179, 111}, {7, 3, 180, 0}, {7, 1, 183, 102}, {7, 3, 184, 116},
    {7, 1, 187, 196}, {7, 7, 188, 245}, {7, 1, 195, 154}, {7, 2, 196, 116}, {7, 1, 198, 114}, {7, 4, 199, 0}, {7, 1, 203, 102}, {7, 4, 204, 93},
    {7, 1, 208, 103}, {7, 1, 209, 87}, {7, 1, 210, 116}, {7, 1, 211, 151}, {7, 2, 212, 245}, {7, 1, 214, 218}, {7, 2, 215, 116}, {7, 1, 217, 233},
    {7, 2, 218, 245}, {7, 1, 220, 162}, {7, 1, 221, 116}, {7, 1, 222, 108}, {7, 3, 223, 0}, {7, 1, 226, 102}, {7, 4, 227, 93}, {7, 1, 231, 103},
    {7, 4, 232, 0}, {7, 1, 236, 102}, {7, 5, 237, 93}, {7, 1, 242, 101}, {7, 13, 243, 0}, {8, 7, 0, 0}, {8, 2, 7, 116}, {8, 11, 9, 242},
    {8, 1, 20, 144}, {8, 9, 21, 116}, {8, 1, 30, 91}, {8, 4, 31, 112}, {8, 1, 35, 98}, {8, 6, 36, 116}, {8, 1, 42, 90}, {8, 1, 43, 116},
    {8, 1, 44, 178}, {8, 2, 45, 242}, {8, 1, 47, 184}, {8, 1, 48, 116}, {8, 1, 49, 98}, {8, 4, 50, 112}, {8, 1, 54, 114}, {8, 8, 55, 116},
    {8, 1, 63, 90}, {8, 1, 64, 113}, {8, 1, 65, 116}, {8, 1, 66, 135}, {8, 2, 67, 168}, {8, 1, 69, 162}, {8, 1, 70, 116}, {8, 1, 71, 98},
    {8, 1, 72, 89}, {8, 8, 73, 116}, {8, 1, 81, 117}, {8, 3, 82, 242}, {8, 1, 85, 124}, {8, 7, 86, 116}, {8, 1, 93, 126}, {8, 3, 94, 168},
    {8, 1, 97, 117}, {8, 1, 98, 116}, {8, 4, 99, 0}, {8, 1, 103, 116}, {8, 1, 104, 117}, {8, 9, 105, 242}, {8, 1, 114, 171}, {8, 1, 115, 116},
    {8, 1, 116, 115}, {8, 11, 117, 112}, {8, 1, 128, 110}, {8, 1, 129, 98}, {8, 5, 130, 116}, {8, 1, 135, 206}, {8, 2, 136, 242}, {8, 1, 138, 162},
    {8, 1, 139, 116}, {8, 1, 140, 112}, {8, 1, 141, 115}, {8, 7, 142, 116}, {8, 2, 149, 113}, {8, 1, 151, 116}, {8, 1, 152, 206}, {8, 2, 153, 242},
    {8, 1, 155, 162}, {8, 1, 156, 116}, {8, 1, 157, 114}, {8, 4, 158, 112}, {8, 1, 162, 98}, {8, 8, 163, 116}, {8, 1, 171, 115}, {8, 1, 172, 114},
    {8, 1, 173, 116}, {8, 1, 174, 144}, {8, 2, 175, 168}, {8, 1, 177, 151}, {8, 1, 178, 116}, {8, 1, 179, 111}, {8, 3, 180, 0}, {8, 1, 183, 109},
    {8, 2, 184, 116}, {8, 1, 186, 171}, {8, 9, 187, 242}, {8, 1, 196, 140}, {8, 2, 197, 116}, {8, 1, 199, 97}, {8, 2, 200, 112}, {8, 1, 202, 113},
    {8, 6, 203, 116}, {8, 1, 209, 90}, {8, 1, 210, 116}, {8, 1, 211, 151}, {8, 2, 212, 242}, {8, 1, 214, 214}, {8, 2, 215, 116}, {8, 1, 217, 162},
    {8, 2, 218, 168}, {8, 1, 220, 133}, {8, 1, 221, 116}, {8, 1, 222, 114}, {8, 2, 223, 112}, {8, 1, 225, 113}, {8, 6, 226, 116}, {8, 1, 232, 114},
    {8, 1, 233, 102}, {8, 1, 234, 95}, {8, 1, 235, 115}, {8, 7, 236, 116}, {8, 1, 243, 92}, {8, 1, 244, 102}, {8, 11, 245, 0}, {9, 7, 0, 0},
    {9, 2, 7, 116}, {9, 3, 9, 135}, {9, 1, 12, 140}, {9, 1, 13, 240}, {9, 2, 14, 242}, {9, 1, 16, 168}, {9, 3, 17, 135}, {9, 1, 20, 118},
    {9, 3, 21, 116}, {9, 1, 24, 117}, {9, 1, 25, 131}, {9, 1, 26, 135}, {9, 1, 27, 122}, {9, 10, 28, 116}, {9, 1, 38, 133}, {9, 1, 39, 128},
    {9, 4, 40, 116}, {9, 1, 44, 178}, {9, 2, 45, 242}, {9, 1, 47, 178}, {9, 9, 48, 116}, {9, 1, 57, 118}, {9, 1, 58, 131}, {9, 1, 59, 135},
    {9, 1, 60, 128}, {9, 1, 61, 117}, {9, 13, 62, 116}, {9, 1, 75, 118}, {9, 2, 76, 133}, {9, 1, 78, 118}, {9, 2, 79, 116}, {9, 1, 81, 117},
    {9, 1, 82, 240}, {9, 1, 83, 242}, {9, 1, 84, 240}, {9, 1, 85, 124}, {9, 1, 86, 116}, {9, 1, 87, 124}, {9, 1, 88, 133}, {9, 1, 89, 117},
    {9, 9, 90, 116}, {9, 4, 99, 0}, {9, 1, 103, 116}, {9, 1, 104, 117}, {9, 1, 105, 240}, {9, 1, 106, 242}, {9, 1, 107, 240}, {9, 1, 108, 168},
    {9, 1, 109, 138}, {9, 1, 110, 154}, {9, 1, 111, 239}, {9, 2, 112, 242}, {9, 1, 114, 211}, {9, 16, 115, 116}, {9, 1, 131, 117}, {9, 1, 132, 133},
    {9, 1, 133, 131}, {9, 1, 134, 116}, {9, 1, 135, 196}, {9, 1, 136, 242}, {9, 1, 137, 240}, {9, 1, 138, 162}, {9, 5, 139, 116}, {9, 1, 144, 128},
    {9, 1, 145, 135}, {9, 1, 146, 124}, {9, 5, 147, 116}, {9, 1, 152, 206}, {9, 1, 153, 242}, {9, 1, 154, 240}, {9, 1, 155, 162}, {9, 9, 156, 116},
    {9, 1, 165, 121}, {9, 1, 166, 133}, {9, 1, 167, 135}, {9, 1, 168, 126}, {9, 10, 169, 116}, {9, 1, 179, 111}, {9, 3, 180, 0}, {9, 1, 183, 113},
    {9, 1, 184, 116}, {9, 1, 185, 126}, {9, 1, 186, 239}, {9, 2, 187, 242}, {9, 1, 189, 223}, {9, 1, 190, 131}, {9, 1, 191, 116}, {9, 1, 192, 144},
    {9, 1, 193, 237}, {9, 2, 194, 242}, {9, 1, 196, 223}, {9, 8, 197, 116}, {9, 1, 205, 128}, {9, 1, 206, 133}, {9, 4, 207, 116}, {9, 1, 211, 151},
    {9, 1, 212, 240}, {9, 1, 213, 242}, {9, 1, 214, 211}, {9, 13, 215, 116}, {9, 1, 228, 128}, {9, 1, 229, 133}, {9, 3, 230, 116}, {9, 1, 233, 115},
    {9, 3, 234, 116}, {9, 1, 237, 117}, {9, 1, 238, 131}, {9, 1, 239, 135}, {9, 1, 240, 122}, {9, 3, 241, 116}, {9, 1, 244, 114}, {9, 11, 245, 0},
    {10, 7, 0, 0}, {10, 5, 7, 116}, {10, 1, 12, 117}, {10, 3, 13, 239}, {10, 1, 16, 144}, {10, 6, 17, 116}, {10, 1, 23, 162}, {10, 1, 24, 232},
    {10, 3, 25, 239}, {10, 1, 28, 211}, {10, 1, 29, 124}, {10, 2, 30, 116}, {10, 1, 32, 138}, {10, 2, 33, 206}, {10, 1, 35, 178}, {10, 1, 36, 135},
    {10, 1, 37, 223}, {10, 2, 38, 239}, {10, 1, 40, 211}, {10, 1, 41, 118}, {10, 2, 42, 116}, {10, 1, 44, 171}, {10, 2, 45, 239}, {10, 1, 47, 178},
    {10, 2, 48, 116}, {10, 1, 50, 162}, {10, 3, 51, 206}, {10, 1, 54, 118}, {10, 1, 55, 131}, {10, 1, 56, 223}, {10, 4, 57, 239}, {10, 1, 61, 236},
    {10, 1, 62, 184}, {10, 1, 63, 118}, {10, 2, 64, 116}, {10, 1, 66, 138}, {10, 2, 67, 206}, {10, 1, 69, 178}, {10, 3, 70, 116}, {10, 1, 73, 122},
    {10, 1, 74, 196}, {10, 1, 75, 237}, {10, 2, 76, 239}, {10, 1, 78, 237}, {10, 1, 79, 206}, {10, 1, 80, 128}, {10, 1, 81, 117}, {10, 1, 82, 237},
    {10, 1, 83, 239}, {10, 1, 84, 237}, {10, 1, 85, 131}, {10, 1, 86, 196}, {10, 2, 87, 239}, {10, 1, 89, 232}, {10, 1, 90, 138}, {10, 2, 91, 116},
    {10, 1, 93, 124}, {10, 3, 94, 206}, {10, 1, 97, 116}, {10, 1, 98, 90}, {10, 4, 99, 0}, {10, 1, 103, 116}, {10, 1, 104, 117}, {10, 1, 105, 237},
    {10, 2, 106, 239}, {10, 1, 108, 144}, {10, 2, 109, 116}, {10, 1, 111, 196}, {10, 2, 112, 239}, {10, 1, 114, 211}, {10, 2, 115, 116}, {10, 1, 117, 162},
    {10, 2, 118, 206}, {10, 1, 120, 151}, {10, 2, 121, 116}, {10, 1, 123, 133}, {10, 2, 124, 206}, {10, 1, 126, 184}, {10, 3, 127, 116}, {10, 1, 130, 138},
    {10, 1, 131, 229}, {10, 2, 132, 239}, {10, 1, 134, 223}, {10, 1, 135, 220}, {10, 2, 136, 239}, {10, 1, 138, 154}, {10, 3, 139, 116}, {10, 1, 142, 151},
    {10, 1, 143, 229}, {10, 3, 144, 239}, {10, 1, 147, 214}, {10, 1, 148, 133}, {10, 3, 149, 116}, {10, 1, 152, 196}, {10, 2, 153, 239}, {10, 1, 155, 154},
    {10, 2, 156, 116}, {10, 1, 158, 184}, {10, 2, 159, 206}, {10, 1, 161, 196}, {10, 1, 162, 116}, {10, 1, 163, 140}, {10, 1, 164, 229}, {10, 4, 165, 239},
    {10, 1, 169, 232}, {10, 1, 170, 171}, {10, 3, 171, 116}, {10, 1, 174, 151}, {10, 2, 175, 206}, {10, 1, 177, 162}, {10, 1, 178, 116}, {10, 1, 179, 110},
    {10, 3, 180, 0}, {10, 1, 183, 90}, {10, 1, 184, 116}, {10, 1, 185, 171}, {10, 2, 186, 239}, {10, 1, 188, 237}, {10, 1, 189, 126}, {10, 3, 190, 116},
    {10, 1, 193, 151}, {10, 3, 194, 239}, {10, 1, 197, 138}, {10, 1, 198, 116}, {10, 1, 199, 126}, {10, 2, 200, 206}, {10, 1, 202, 197}, {10, 1, 203, 126},
    {10, 1, 204, 214}, {10, 2, 205, 239}, {10, 1, 207, 223}, {10, 1, 208, 124}, {10, 2, 209, 116}, {10, 1, 211, 151}, {10, 1, 212, 237}, {10, 1, 213, 239},
    {10, 1, 214, 211}, {10, 2, 215, 116}, {10, 1, 217, 184}, {10, 2, 218, 206}, {10, 1, 220, 138}, {10, 1, 221, 116}, {10, 1, 222, 124}, {10, 3, 223, 206},
    {10, 1, 226, 124}, {10, 1, 227, 214}, {10, 2, 228, 239}, {10, 1, 230, 223}, {10, 1, 231, 126}, {10, 4, 232, 116}, {10, 1, 236, 162}, {10, 1, 237, 232},
    {10, 3, 238, 239}, {10, 1, 241, 211}, {10, 1, 242, 124}, {10, 2, 243, 116}, {10, 1, 245, 94}, {10, 10, 246, 0}, {11, 7, 0, 0}, {11, 3, 7, 93},
    {11, 1, 10, 104}, {11, 1, 11, 116}, {11, 1, 12, 117}, {11, 3, 13, 236}, {11, 1, 16, 144}, {11, 1, 17, 116}, {11, 1, 18, 95}, {11, 1, 19, 91},
    {11, 2, 20, 116}, {11, 1, 22, 184}, {11, 6, 23, 236}, {11, 1, 29, 220}, {11, 1, 30, 118}, {11, 1, 31, 116}, {11, 1, 32, 151}, {11, 2, 33, 236},
    {11, 1, 35, 229}, {11, 1, 36, 232}, {11, 4, 37, 236}, {11, 1, 41, 171}, {11, 2, 42, 116}, {11, 1, 44, 171}, {11, 2, 45, 236}, {11, 1, 47, 178},
    {11, 1, 48, 116}, {11, 1, 49, 131}, {11, 3, 50, 236}, {11, 1, 53, 154}, {11, 1, 54, 116}, {11, 1, 55, 138}, {11, 7, 56, 236}, {11, 1, 63, 196},
    {11, 2, 64, 116}, {11, 1, 66, 144}, {11, 2, 67, 236}, {11, 1, 69, 211}, {11, 2, 70, 116}, {11, 1, 72, 122}, {11, 1, 73, 223}, {11, 6, 74, 236},
    {11, 1, 80, 154}, {11, 1, 81, 117}, {11, 3, 82, 236}, {11, 1, 85, 223}, {11, 4, 86, 236}, {11, 1, 90, 223}, {11, 1, 91, 117}, {11, 1, 92, 116},
    {11, 1, 93, 131}, {11, 2, 94, 236}, {11, 1, 96, 232}, {11, 1, 97, 116}, {11, 1, 98, 115}, {11, 4, 99, 0}, {11, 1, 103, 116}, {11, 1, 104, 117},
    {11, 3, 105, 236}, {11, 1, 108, 144}, {11, 2, 109, 116}, {11, 1, 111, 196}, {11, 2, 112, 236}, {11, 1, 114, 178}, {11, 2, 115, 116}, {11, 1, 117, 184},
    {11, 2, 118, 236}, {11, 1, 120, 171}, {11, 2, 121, 116}, {11, 1, 123, 140}, {11, 2, 124, 236}, {11, 1, 126, 214}, {11, 2, 127, 116}, {11, 1, 129, 128},
    {11, 1, 130, 232}, {11, 7, 131, 236}, {11, 1, 138, 154}, {11, 2, 139, 116}, {11, 1, 141, 154}, {11, 6, 142, 236}, {11, 1, 148, 232}, {11, 1, 149, 131},
    {11, 2, 150, 116}, {11, 1, 152, 196}, {11, 2, 153, 236}, {11, 1, 155, 154}, {11, 1, 156, 116}, {11, 1, 157, 144}, {11, 3, 158, 236}, {11, 1, 161, 140},
    {11, 1, 162, 116}, {11, 1, 163, 151}, {11, 7, 164, 236}, {11, 1, 171, 171}, {11, 2, 172, 116}, {11, 1, 174, 171}, {11, 2, 175, 236}, {11, 1, 177, 184},
    {11, 1, 178, 116}, {11, 1, 179, 96}, {11, 2, 180, 0}, {11, 1, 182, 101}, {11, 2, 183, 116}, {11, 1, 185, 214}, {11, 2, 186, 236}, {11, 1, 188, 202},
    {11, 4, 189, 116}, {11, 1, 193, 117}, {11, 1, 194, 232}, {11, 2, 195, 236}, {11, 1, 197, 171}, {11, 1, 198, 116}, {11, 1, 199, 131}, {11, 2, 200, 236},
    {11, 1, 202, 234}, {11, 1, 203, 229}, {11, 4, 204, 236}, {11, 1, 208, 206}, {11, 2, 209, 116}, {11, 1, 211, 151}, {11, 2, 212, 236}, {11, 1, 214, 206},
    {11, 2, 215, 116}, {11, 1, 217, 211}, {11, 2, 218, 236}, {11, 1, 220, 144}, {11, 1, 221, 116}, {11, 1, 222, 128}, {11, 3, 223, 236}, {11, 1, 226, 223},
    {11, 4, 227, 236}, {11, 1, 231, 206}, {11, 3, 232, 116}, {11, 1, 235, 184}, {11, 6, 236, 236}, {11, 1, 242, 223}, {11, 1, 243, 118}, {11, 1, 244, 116},
    {11, 1, 245, 112}, {11, 10, 246, 0}, {12, 11, 0, 0}, {12, 1, 11, 116}, {12, 1, 12, 117}, {12, 3, 13, 234}, {12, 1, 16, 144}, {12, 1, 17, 116},
    {12, 1, 18, 106}, {12, 1, 19, 115}, {12, 1, 20, 116}, {12, 1, 21, 138}, {12, 2, 22, 234}, {12, 1, 24, 220}, {12, 1, 25, 144}, {12, 1, 26, 140},
    {12, 1, 27, 220}, {12, 2, 28, 234}, {12, 1, 30, 154}, {12, 1, 31, 116}, {12, 1, 32, 144}, {12, 8, 33, 234}, {12, 1, 41, 220}, {12, 2, 42, 116},
    {12, 1, 44, 171}, {12, 2, 45, 234}, {12, 1, 47, 171}, {12, 1, 48, 116}, {12, 1, 49, 211}, {12, 2, 50, 234}, {12, 1, 52, 206}, {12, 2, 53, 116},
    {12, 1, 55, 138}, {12, 1, 56, 231}, {12, 1, 57, 197}, {12, 1, 58, 165}, {12, 1, 59, 171}, {12, 1, 60, 216}, {12, 3, 61, 234}, {12, 1, 64, 124},
    {12, 1, 65, 116}, {12, 1, 66, 144}, {12, 2, 67, 234}, {12, 1, 69, 206}, {12, 2, 70, 116}, {12, 1, 72, 191}, {12, 3, 73, 234}, {12, 1, 76, 184},
    {12, 1, 77, 165}, {12, 1, 78, 211}, {12, 1, 79, 234}, {12, 1, 80, 154}, {12, 1, 81, 117}, {12, 9, 82, 234}, {12, 1, 91, 135}, {12, 1, 92, 116},
    {12, 1, 93, 128}, {12, 2, 94, 234}, {12, 1, 96, 229}, {12, 1, 97, 116}, {12, 1, 98, 115}, {12, 4, 99, 0}, {12, 1, 103, 116}, {12, 1, 104, 117},
    {12, 1, 105, 231}, {12, 2, 106, 234}, {12, 1, 108, 162}, {12, 1, 109, 135}, {12, 1, 110, 154}, {12, 1, 111, 231}, {12, 1, 112, 234}, {12, 1, 113, 229},
    {12, 1, 114, 126}, {12, 2, 115, 116}, {12, 1, 117, 184}, {12, 2, 118, 234}, {12, 1, 120, 171}, {12, 2, 121, 116}, {12, 1, 123, 140}, {12, 2, 124, 234},
    {12, 1, 126, 214}, {12, 2, 127, 116}, {12, 1, 129, 197}, {12, 2, 130, 234}, {12, 1, 132, 231}, {12, 1, 133, 178}, {12, 1, 134, 171}, {12, 1, 135, 229},
    {12, 2, 136, 234}, {12, 1, 138, 154}, {12, 1, 139, 116}, {12, 1, 140, 122}, {12, 1, 141, 231}, {12, 2, 142, 234}, {12, 1, 144, 206}, {12, 1, 145, 171},
    {12, 1, 146, 220}, {12, 2, 147, 234}, {12, 1, 149, 211}, {12, 2, 150, 116}, {12, 1, 152, 191}, {12, 2, 153, 234}, {12, 1, 155, 154}, {12, 1, 156, 118},
    {12, 1, 157, 223}, {12, 2, 158, 234}, {12, 1, 160, 184}, {12, 2, 161, 116}, {12, 1, 163, 151}, {12, 1, 164, 229}, {12, 1, 165, 191}, {12, 1, 166, 162},
    {12, 1, 167, 178}, {12, 1, 168, 223}, {12, 2, 169, 234}, {12, 1, 171, 229}, {12, 1, 172, 117}, {12, 1, 173, 116}, {12, 1, 174, 162}, {12, 2, 175, 234},
    {12, 1, 177, 184}, {12, 1, 178, 116}, {12, 1, 179, 96}, {12, 2, 180, 0}, {12, 1, 182, 102}, {12, 1, 183, 116}, {12, 1, 184, 117}, {12, 1, 185, 229},
    {12, 2, 186, 234}, {12, 1, 188, 162}, {12, 2, 189, 116}, {12, 1, 191, 109}, {12, 2, 192, 116}, {12, 1, 194, 206}, {12, 2, 195, 234}, {12, 1, 197, 202},
    {12, 1, 198, 116}, {12, 1, 199, 131}, {12, 8, 200, 234}, {12, 1, 208, 231}, {12, 1, 209, 120}, {12, 1, 210, 116}, {12, 1, 211, 144}, {12, 2, 212, 234},
    {12, 1, 214, 206}, {12, 2, 215, 116}, {12, 1, 217, 211}, {12, 2, 218, 234}, {12, 1, 220, 144}, {12, 1, 221, 116}, {12, 1, 222, 128}, {12, 9, 223, 234},
    {12, 1, 232, 121}, {12, 1, 233, 116}, {12, 1, 234, 138}, {12, 2, 235, 234}, {12, 1, 237, 220}, {12, 1, 238, 144}, {12, 1, 239, 140}, {12, 1, 240, 220},
    {12, 2, 241, 234}, {12, 1, 243, 154}, {12, 1, 244, 116}, {12, 1, 245, 98}, {12, 10, 246, 0}, {13, 11, 0, 0}, {13, 1, 11, 116}, {13, 1, 12, 117},
    {13, 3, 13, 231}, {13, 1, 16, 140}, {13, 1, 17, 116}, {13, 1, 18, 108}, {13, 2, 19, 116}, {13, 1, 21, 191}, {13, 2, 22, 231}, {13, 1, 24, 138},
    {13, 2, 25, 116}, {13, 1, 27, 144}, {13, 2, 28, 231}, {13, 1, 30, 197}, {13, 1, 31, 116}, {13, 1, 32, 144}, {13, 2, 33, 231}, {13, 1, 35, 224},
    {13, 1, 36, 135}, {13, 1, 37, 117}, {13, 1, 38, 165}, {13, 3, 39, 231}, {13, 1, 42, 118}, {13, 1, 43, 116}, {13, 1, 44, 169}, {13, 2, 45, 231},
    {13, 1, 47, 169}, {13, 1, 48, 154}, {13, 2, 49, 231}, {13, 1, 51, 229}, {13, 1, 52, 126}, {13, 2, 53, 116}, {13, 2, 55, 118}, {13, 3, 57, 116},
    {13, 1, 60, 117}, {13, 1, 61, 224}, {13, 2, 62, 231}, {13, 1, 64, 140}, {13, 1, 65, 116}, {13, 1, 66, 144}, {13, 2, 67, 231}, {13, 1, 69, 202},
    {13, 1, 70, 116}, {13, 1, 71, 122}, {13, 3, 72, 231}, {13, 1, 75, 151}, {13, 3, 76, 116}, {13, 2, 79, 154}, {13, 1, 81, 117}, {13, 3, 82, 231},
    {13, 1, 85, 162}, {13, 1, 86, 117}, {13, 1, 87, 131}, {13, 1, 88, 228}, {13, 2, 89, 231}, {13, 1, 91, 148}, {13, 1, 92, 116}, {13, 1, 93, 128},
    {13, 2, 94, 231}, {13, 1, 96, 224}, {13, 1, 97, 116}, {13, 1, 98, 115}, {13, 4, 99, 0}, {13, 1, 103, 116}, {13, 1, 104, 117}, {13, 8, 105, 231},
    {13, 1, 113, 144}, {13, 3, 114, 116}, {13, 1, 117, 182}, {13, 2, 118, 231}, {13, 1, 120, 165}, {13, 2, 121, 116}, {13, 1, 123, 140}, {13, 2, 124, 231},
    {13, 1, 126, 212}, {13, 1, 127, 116}, {13, 1, 128, 120}, {13, 1, 129, 228}, {13, 2, 130, 231}, {13, 1, 132, 144}, {13, 2, 133, 116}, {13, 1, 135, 191},
    {13, 2, 136, 231}, {13, 1, 138, 154}, {13, 1, 139, 116}, {13, 1, 140, 154}, {13, 2, 141, 231}, {13, 1, 143, 216}, {13, 2, 144, 116}, {13, 1, 146, 126},
    {13, 3, 147, 231}, {13, 1, 150, 131}, {13, 1, 151, 116}, {13, 1, 152, 191}, {13, 2, 153, 231}, {13, 1, 155, 154}, {13, 1, 156, 175}, {13, 2, 157, 231},
    {13, 1, 159, 220}, {13, 1, 160, 118}, {13, 2, 161, 116}, {13, 1, 163, 121}, {13, 1, 164, 117}, {13, 3, 165, 116}, {13, 1, 168, 122}, {13, 3, 169, 231},
    {13, 1, 172, 126}, {13, 1, 173, 116}, {13, 1, 174, 162}, {13, 2, 175, 231}, {13, 1, 177, 178}, {13, 1, 178, 116}, {13, 1, 179, 96}, {13, 2, 180, 0},
    {13, 1, 182, 102}, {13, 1, 183, 116}, {13, 1, 184, 121}, {13, 3, 185, 231}, {13, 1, 188, 148}, {13, 1, 189, 116}, {13, 1, 190, 111}, {13, 1, 191, 0},
    {13, 1, 192, 90}, {13, 1, 193, 116}, {13, 1, 194, 178}, {13, 2, 195, 231}, {13, 1, 197, 212}, {13, 1, 198, 116}, {13, 1, 199, 131}, {13, 3, 200, 231},
    {13, 1, 203, 144}, {13, 1, 204, 117}, {13, 1, 205, 144}, {13, 3, 206, 231}, {13, 1, 209, 131}, {13, 1, 210, 116}, {13, 1, 211, 144}, {13, 2, 212, 231},
    {13, 1, 214, 202}, {13, 2, 215, 116}, {13, 1, 217, 206}, {13, 2, 218, 231}, {13, 1, 220, 144}, {13, 1, 221, 116}, {13, 1, 222, 128}, {13, 3, 223, 231},
    {13, 1, 226, 144}, {13, 1, 227, 117}, {13, 1, 228, 144}, {13, 3, 229, 231}, {13, 1, 232, 133}, {13, 1, 233, 116}, {13, 1, 234, 191}, {13, 2, 235, 231},
    {13, 1, 237, 140}, {13, 2, 238, 116}, {13, 1, 240, 144}, {13, 2, 241, 231}, {13, 1, 243, 202}, {13, 1, 244, 116}, {13, 1, 245, 90}, {13, 10, 246, 0},
    {14, 11, 0, 0}, {14, 1, 11, 116}, {14, 1, 12, 117}, {14, 3, 13, 228}, {14, 1, 16, 140}, {14, 1, 17, 116}, {14, 1, 18, 94}, {14, 2, 19, 116},
    {14, 1, 21, 224}, {14, 2, 22, 228}, {14, 1, 24, 138}, {14, 2, 25, 132}, {14, 1, 27, 145}, {14, 2, 28, 228}, {14, 1, 30, 216}, {14, 1, 31, 116},
    {14, 1, 32, 145}, {14, 2, 33, 228}, {14, 1, 35, 202}, {14, 2, 36, 116}, {14, 1, 38, 126}, {14, 3, 39, 228}, {14, 1, 42, 120}, {14, 1, 43, 116},
    {14, 1, 44, 165}, {14, 2, 45, 228}, {14, 1, 47, 191}, {14, 1, 48, 224}, {14, 2, 49, 228}, {14, 1, 51, 151}, {14, 6, 52, 116}, {14, 1, 58, 124},
    {14, 1, 59, 138}, {14, 1, 60, 148}, {14, 1, 61, 216}, {14, 2, 62, 228}, {14, 1, 64, 144}, {14, 1, 65, 116}, {14, 1, 66, 144}, {14, 2, 67, 228},
    {14, 1, 69, 202}, {14, 1, 70, 116}, {14, 1, 71, 144}, {14, 2, 72, 228}, {14, 1, 74, 224}, {14, 1, 75, 117}, {14, 5, 76, 116}, {14, 1, 81, 117},
    {14, 3, 82, 228}, {14, 1, 85, 122}, {14, 2, 86, 116}, {14, 1, 88, 202}, {14, 2, 89, 228}, {14, 1, 91, 151}, {14, 1, 92, 116}, {14, 1, 93, 128},
    {14, 2, 94, 228}, {14, 1, 96, 224}, {14, 1, 97, 116}, {14, 1, 98, 115}, {14, 4, 99, 0}, {14, 1, 103, 116}, {14, 1, 104, 117}, {14, 9, 105, 228},
    {14, 1, 114, 154}, {14, 2, 115, 116}, {14, 1, 117, 175}, {14, 2, 118, 228}, {14, 1, 120, 165}, {14, 2, 121, 116}, {14, 1, 123, 138}, {14, 2, 124, 228},
    {14, 1, 126, 210}, {14, 1, 127, 116}, {14, 1, 128, 138}, {14, 2, 129, 228}, {14, 1, 131, 224}, {14, 1, 132, 117}, {14, 2, 133, 116}, {14, 1, 135, 191},
    {14, 2, 136, 228}, {14, 1, 138, 154}, {14, 1, 139, 116}, {14, 1, 140, 191}, {14, 2, 141, 228}, {14, 1, 143, 165}, {14, 3, 144, 116}, {14, 1, 147, 202},
    {14, 2, 148, 228}, {14, 1, 150, 148}, {14, 1, 151, 116}, {14, 1, 152, 191}, {14, 2, 153, 228}, {14, 1, 155, 182}, {14, 3, 156, 228}, {14, 1, 159, 138},
    {14, 6, 160, 116}, {14, 1, 166, 128}, {14, 1, 167, 140}, {14, 1, 168, 148}, {14, 1, 169, 224}, {14, 2, 170, 228}, {14, 1, 172, 128}, {14, 1, 173, 116},
    {14, 1, 174, 162}, {14, 2, 175, 228}, {14, 1, 177, 175}, {14, 1, 178, 116}, {14, 1, 179, 96}, {14, 2, 180, 0}, {14, 1, 182, 102}, {14, 1, 183, 116},
    {14, 1, 184, 122}, {14, 3, 185, 228}, {14, 1, 188, 144}, {14, 1, 189, 116}, {14, 1, 190, 109}, {14, 1, 191, 0}, {14, 1, 192, 97}, {14, 1, 193, 116},
    {14, 1, 194, 169}, {14, 2, 195, 228}, {14, 1, 197, 216}, {14, 1, 198, 116}, {14, 1, 199, 128}, {14, 2, 200, 228}, {14, 1, 202, 224}, {14, 2, 203, 116},
    {14, 1, 205, 117}, {14, 1, 206, 226}, {14, 2, 207, 228}, {14, 1, 209, 135}, {14, 1, 210, 116}, {14, 1, 211, 145}, {14, 2, 212, 228}, {14, 1, 214, 197},
    {14, 2, 215, 116}, {14, 1, 217, 202}, {14, 2, 218, 228}, {14, 1, 220, 144}, {14, 1, 221, 116}, {14, 1, 222, 128}, {14, 2, 223, 228}, {14, 1, 225, 224},
    {14, 3, 226, 116}, {14, 1, 229, 224}, {14, 2, 230, 228}, {14, 1, 232, 138}, {14, 1, 233, 116}, {14, 1, 234, 224}, {14, 2, 235, 228}, {14, 1, 237, 140},
    {14, 2, 238, 132}, {14, 1, 240, 145}, {14, 2, 241, 228}, {14, 1, 243, 219}, {14, 1, 244, 116}, {14, 1, 245, 90}, {14, 10, 246, 0}, {15, 11, 0, 0},
    {15, 1, 11, 116}, {15, 1, 12, 117}, {15, 3, 13, 226}, {15, 1, 16, 140}, {15, 1, 17, 116}, {15, 1, 18, 94}, {15, 1, 19, 116}, {15, 1, 20, 120},
    {15, 9, 21, 226}, {15, 1, 30, 219}, {15, 1, 31, 116}, {15, 1, 32, 145}, {15, 2, 33, 226}, {15, 1, 35, 197}, {15, 2, 36, 116}, {15, 1, 38, 121},
    {15, 3, 39, 226}, {15, 1, 42, 120}, {15, 1, 43, 116}, {15, 1, 44, 165}, {15, 5, 45, 226}, {15, 1, 50, 216}, {15, 5, 51, 116}, {15, 1, 56, 145},
    {15, 1, 57, 212}, {15, 6, 58, 226}, {15, 1, 64, 144}, {15, 1, 65, 116}, {15, 1, 66, 144}, {15, 2, 67, 226}, {15, 1, 69, 202}, {15, 1, 70, 116},
    {15, 1, 71, 154}, {15, 2, 72, 226}, {15, 1, 74, 202}, {15, 2, 75, 116}, {15, 1, 77, 110}, {15, 3, 78, 116}, {15, 1, 81, 117}, {15, 3, 82, 226},
    {15, 1, 85, 122}, {15, 2, 86, 116}, {15, 1, 88, 197}, {15, 2, 89, 226}, {15, 1, 91, 148}, {15, 1, 92, 116}, {15, 1, 93, 128}, {15, 2, 94, 226},
    {15, 1, 96, 219}, {15, 1, 97, 116}, {15, 1, 98, 115}, {15, 4, 99, 0}, {15, 1, 103, 116}, {15, 1, 104, 117}, {15, 1, 105, 225}, {15, 2, 106, 226},
    {15, 1, 108, 182}, {15, 1, 109, 154}, {15, 1, 110, 162}, {15, 1, 111, 205}, {15, 3, 112, 226}, {15, 1, 115, 135}, {15, 1, 116, 116}, {15, 1, 117, 175},
    {15, 2, 118, 226}, {15, 1, 120, 163}, {15, 2, 121, 116}, {15, 1, 123, 138}, {15, 2, 124, 226}, {15, 1, 126, 205}, {15, 1, 127, 116}, {15, 1, 128, 148},
    {15, 2, 129, 226}, {15, 1, 131, 202}, {15, 3, 132, 116}, {15, 1, 135, 182}, {15, 2, 136, 226}, {15, 1, 138, 148}, {15, 1, 139, 116}, {15, 1, 140, 205},
    {15, 2, 141, 226}, {15, 1, 143, 148}, {15, 3, 144, 116}, {15, 1, 147, 182}, {15, 2, 148, 226}, {15, 1, 150, 165}, {15, 1, 151, 116}, {15, 1, 152, 182},
    {15, 5, 153, 226}, {15, 1, 158, 197}, {15, 5, 159, 116}, {15, 1, 164, 154}, {15, 1, 165, 216}, {15, 6, 166, 226}, {15, 1, 172, 128}, {15, 1, 173, 116},
    {15, 1, 174, 155}, {15, 2, 175, 226}, {15, 1, 177, 175}, {15, 1, 178, 116}, {15, 1, 179, 96}, {15, 2, 180, 0}, {15, 1, 182, 102}, {15, 1, 183, 116},
    {15, 1, 184, 120}, {15, 3, 185, 226}, {15, 1, 188, 145}, {15, 1, 189, 116}, {15, 1, 190, 111}, {15, 1, 191, 0}, {15, 1, 192, 90}, {15, 1, 193, 116},
    {15, 1, 194, 175}, {15, 2, 195, 226}, {15, 1, 197, 210}, {15, 1, 198, 116}, {15, 1, 199, 128}, {15, 2, 200, 226}, {15, 1, 202, 219}, {15, 3, 203, 116},
    {15, 1, 206, 219}, {15, 2, 207, 226}, {15, 1, 209, 135}, {15, 1, 210, 116}, {15, 1, 211, 145}, {15, 2, 212, 226}, {15, 1, 214, 197}, {15, 2, 215, 116},
    {15, 1, 217, 202}, {15, 2, 218, 226}, {15, 1, 220, 144}, {15, 1, 221, 116}, {15, 1, 222, 128}, {15, 2, 223, 226}, {15, 1, 225, 219}, {15, 3, 226, 116},
    {15, 1, 229, 219}, {15, 2, 230, 226}, {15, 1, 232, 138}, {15, 1, 233, 118}, {15, 9, 234, 226}, {15, 1, 243, 219}, {15, 1, 244, 116}, {15, 1, 245, 90},
    {15, 10, 246, 0}, {16, 11, 0, 0}, {16, 1, 11, 116}, {16, 1, 12, 117}, {16, 3, 13, 225}, {16, 1, 16, 140}, {16, 1, 17, 116}, {16, 1, 18, 94},
    {16, 1, 19, 116}, {16, 1, 20, 122}, {16, 9, 21, 225}, {16, 1, 30, 219}, {16, 1, 31, 116}, {16, 1, 32, 145}, {16, 2, 33, 225}, {16, 1, 35, 197},
    {16, 2, 36, 116}, {16, 1, 38, 120}, {16, 3, 39, 225}, {16, 1, 42, 120}, {16, 1, 43, 116}, {16, 1, 44, 163}, {16, 6, 45, 225}, {16, 1, 51, 135},
    {16, 3, 52, 116}, {16, 1, 55, 145}, {16, 3, 56, 225}, {16, 1, 59, 222}, {16, 1, 60, 205}, {16, 1, 61, 219}, {16, 2, 62, 225}, {16, 1, 64, 141},
    {16, 1, 65, 116}, {16, 1, 66, 145}, {16, 2, 67, 225}, {16, 1, 69, 197}, {16, 1, 70, 116}, {16, 1, 71, 155}, {16, 2, 72, 225}, {16, 1, 74, 185},
    {16, 2, 75, 116}, {16, 1, 77, 93}, {16, 2, 78, 95}, {16, 1, 80, 116}, {16, 1, 81, 117}, {16, 1, 82, 222}, {16, 1, 83, 225}, {16, 1, 84, 222},
    {16, 1, 85, 122}, {16, 2, 86, 116}, {16, 1, 88, 185}, {16, 2, 89, 225}, {16, 1, 91, 148}, {16, 1, 92, 116}, {16, 1, 93, 128}, {16, 2, 94, 225},
    {16, 1, 96, 219}, {16, 1, 97, 116}, {16, 1, 98, 115}, {16, 4, 99, 0}, {16, 1, 103, 116}, {16, 1, 104, 117}, {16, 1, 105, 222}, {16, 2, 106, 225},
    {16, 1, 108, 138}, {16, 2, 109, 116}, {16, 1, 111, 117}, {16, 1, 112, 212}, {16, 2, 113, 225}, {16, 1, 115, 165}, {16, 1, 116, 116}, {16, 1, 117, 175},
    {16, 2, 118, 225}, {16, 1, 120, 158}, {16, 2, 121, 116}, {16, 1, 123, 138}, {16, 2, 124, 225}, {16, 1, 126, 205}, {16, 1, 127, 116}, {16, 1, 128, 148},
    {16, 2, 129, 225}, {16, 1, 131, 197}, {16, 3, 132, 116}, {16, 1, 135, 182}, {16, 2, 136, 225}, {16, 1, 138, 148}, {16, 1, 139, 116}, {16, 1, 140, 210},
    {16, 2, 141, 225}, {16, 1, 143, 145}, {16, 3, 144, 116}, {16, 1, 147, 175}, {16, 2, 148, 225}, {16, 1, 150, 165}, {16, 1, 151, 116}, {16, 1, 152, 182},
    {16, 5, 153, 225}, {16, 1, 158, 221}, {16, 1, 159, 124}, {16, 3, 160, 116}, {16, 1, 163, 163}, {16, 3, 164, 225}, {16, 1, 167, 219}, {16, 1, 168, 205},
    {16, 1, 169, 221}, {16, 2, 170, 225}, {16, 1, 172, 128}, {16, 1, 173, 116}, {16, 1, 174, 155}, {16, 2, 175, 225}, {16, 1, 177, 169}, {16, 1, 178, 116},
    {16, 1, 179, 96}, {16, 2, 180, 0}, {16, 1, 182, 102}, {16, 1, 183, 116}, {16, 1, 184, 117}, {16, 1, 185, 219}, {16, 2, 186, 225}, {16, 1, 188, 154},
    {16, 2, 189, 116}, {16, 1, 191, 109}, {16, 2, 192, 116}, {16, 1, 194, 191}, {16, 2, 195, 225}, {16, 1, 197, 185}, {16, 1, 198, 116}, {16, 1, 199, 128},
    {16, 2, 200, 225}, {16, 1, 202, 219}, {16, 3, 203, 116}, {16, 1, 206, 212}, {16, 2, 207, 225}, {16, 1, 209, 135}, {16, 1, 210, 116}, {16, 1, 211, 145},
    {16, 2, 212, 225}, {16, 1, 214, 197}, {16, 2, 215, 116}, {16, 1, 217, 202}, {16, 1, 218, 225}, {16, 1, 219, 222}, {16, 1, 220, 141}, {16, 1, 221, 116},
    {16, 1, 222, 128}, {16, 2, 223, 225}, {16, 1, 225, 219}, {16, 3, 226, 116}, {16, 1, 229, 212}, {16, 2, 230, 225}, {16, 1, 232, 138}, {16, 1, 233, 121},
    {16, 9, 234, 225}, {16, 1, 243, 219}, {16, 1, 244, 116}, {16, 1, 245, 90}, {16, 10, 246, 0}, {17, 11, 0, 0}, {17, 1, 11, 116}, {17, 1, 12, 117},
    {17, 3, 13, 221}, {17, 1, 16, 138}, {17, 1, 17, 116}, {17, 1, 18, 94}, {17, 1, 19, 116}, {17, 1, 20, 118}, {17, 3, 21, 221}, {17, 1, 24, 120},
    {17, 7, 25, 116}, {17, 1, 32, 145}, {17, 2, 33, 221}, {17, 1, 35, 185}, {17, 2, 36, 116}, {17, 1, 38, 119}, {17, 3, 39, 221}, {17, 1, 42, 120},
    {17, 1, 43, 116}, {17, 1, 44, 163}, {17, 2, 45, 221}, {17, 1, 47, 199}, {17, 1, 48, 185}, {17, 2, 49, 221}, {17, 1, 51, 193}, {17, 3, 52, 116},
    {17, 1, 55, 210}, {17, 2, 56, 221}, {17, 1, 58, 163}, {17, 1, 59, 117}, {17, 1, 60, 116}, {17, 1, 61, 193}, {17, 2, 62, 221}, {17, 1, 64, 141},
    {17, 1, 65, 116}, {17, 1, 66, 141}, {17, 2, 67, 221}, {17, 1, 69, 193}, {17, 1, 70, 116}, {17, 1, 71, 148}, {17, 2, 72, 221}, {17, 1, 74, 199},
    {17, 6, 75, 116}, {17, 1, 81, 117}, {17, 3, 82, 221}, {17, 1, 85, 121}, {17, 2, 86, 116}, {17, 1, 88, 185}, {17, 2, 89, 221}, {17, 1, 91, 148},
    {17, 1, 92, 116}, {17, 1, 93, 128}, {17, 2, 94, 221}, {17, 1, 96, 215}, {17, 1, 97, 116}, {17, 1, 98, 115}, {17, 4, 99, 0}, {17, 1, 103, 116},
    {17, 1, 104, 117}, {17, 3, 105, 221}, {17, 1, 108, 138}, {17, 3, 109, 116}, {17, 1, 112, 197}, {17, 2, 113, 221}, {17, 1, 115, 182}, {17, 1, 116, 116},
    {17, 1, 117, 169}, {17, 2, 118, 221}, {17, 1, 120, 163}, {17, 2, 121, 116}, {17, 1, 123, 138}, {17, 2, 124, 221}, {17, 1, 126, 199}, {17, 1, 127, 116},
    {17, 1, 128, 145}, {17, 2, 129, 221}, {17, 1, 131, 193}, {17, 3, 132, 116}, {17, 1, 135, 182}, {17, 2, 136, 221}, {17, 1, 138, 148}, {17, 1, 139, 116},
    {17, 1, 140, 193}, {17, 2, 141, 221}, {17, 1, 143, 145}, {17, 3, 144, 116}, {17, 1, 147, 182}, {17, 2, 148, 221}, {17, 1, 150, 155}, {17, 1, 151, 116},
    {17, 1, 152, 182}, {17, 2, 153, 221}, {17, 1, 155, 185}, {17, 1, 156, 205}, {17, 2, 157, 221}, {17, 1, 159, 182}, {17, 2, 160, 116}, {17, 1, 162, 118},
    {17, 1, 163, 217}, {17, 2, 164, 221}, {17, 1, 166, 148}, {17, 2, 167, 116}, {17, 1, 169, 209}, {17, 2, 170, 221}, {17, 1, 172, 128}, {17, 1, 173, 116},
    {17, 1, 174, 155}, {17, 2, 175, 221}, {17, 1, 177, 169}, {17, 1, 178, 116}, {17, 1, 179, 96}, {17, 2, 180, 0}, {17, 1, 182, 101}, {17, 2, 183, 116},
    {17, 1, 185, 199}, {17, 2, 186, 221}, {17, 1, 188, 185}, {17, 4, 189, 116}, {17, 1, 193, 117}, {17, 1, 194, 215}, {17, 2, 195, 221}, {17, 1, 197, 163},
    {17, 1, 198, 116}, {17, 1, 199, 128}, {17, 2, 200, 221}, {17, 1, 202, 215}, {17, 3, 203, 116}, {17, 1, 206, 210}, {17, 2, 207, 221}, {17, 1, 209, 132},
    {17, 1, 210, 116}, {17, 1, 211, 145}, {17, 2, 212, 221}, {17, 1, 214, 185}, {17, 2, 215, 116}, {17, 1, 217, 193}, {17, 2, 218, 221}, {17, 1, 220, 141},
    {17, 1, 221, 116}, {17, 1, 222, 125}, {17, 2, 223, 221}, {17, 1, 225, 217}, {17, 3, 226, 116}, {17, 1, 229, 210}, {17, 2, 230, 221}, {17, 1, 232, 135},
    {17, 1, 233, 118}, {17, 3, 234, 221}, {17, 1, 237, 121}, {17, 7, 238, 116}, {17, 1, 245, 90}, {17, 10, 246, 0}, {18, 11, 0, 0}, {18, 1, 11, 116},
    {18, 1, 12, 117}, {18, 3, 13, 217}, {18, 1, 16, 138}, {18, 1, 17, 116}, {18, 1, 18, 94}, {18, 2, 19, 116}, {18, 1, 21, 205}, {18, 2, 22, 217},
    {18, 1, 24, 145}, {18, 5, 25, 116}, {18, 1, 30, 135}, {18, 1, 31, 116}, {18, 1, 32, 141}, {18, 2, 33, 217}, {18, 1, 35, 185}, {18, 2, 36, 116},
    {18, 1, 38, 119}, {18, 3, 39, 217}, {18, 1, 42, 119}, {18, 1, 43, 116}, {18, 1, 44, 158}, {18, 2, 45, 217}, {18, 1, 47, 158}, {18, 1, 48, 132},
    {18, 3, 49, 217}, {18, 1, 52, 141}, {18, 1, 53, 116}, {18, 1, 54, 120}, {18, 3, 55, 217}, {18, 1, 58, 120}, {18, 2, 59, 116}, {18, 1, 61, 193},
    {18, 2, 62, 217}, {18, 1, 64, 141}, {18, 1, 65, 116}, {18, 1, 66, 141}, {18, 2, 67, 217}, {18, 1, 69, 185}, {18, 1, 70, 116}, {18, 1, 71, 132},
    {18, 2, 72, 217}, {18, 1, 74, 215}, {18, 1, 75, 121}, {18, 3, 76, 116}, {18, 1, 79, 118}, {18, 1, 80, 128}, {18, 1, 81, 117}, {18, 3, 82, 217},
    {18, 1, 85, 121}, {18, 2, 86, 116}, {18, 1, 88, 176}, {18, 2, 89, 217}, {18, 1, 91, 148}, {18, 1, 92, 116}, {18, 1, 93, 128}, {18, 2, 94, 217},
    {18, 1, 96, 209}, {18, 1, 97, 116}, {18, 1, 98, 115}, {18, 4, 99, 0}, {18, 1, 103, 116}, {18, 1, 104, 117}, {18, 1, 105, 215}, {18, 2, 106, 217},
    {18, 1, 108, 138}, {18, 2, 109, 116}, {18, 1, 111, 118}, {18, 1, 112, 209}, {18, 2, 113, 217}, {18, 1, 115, 165}, {18, 1, 116, 116}, {18, 1, 117, 165},
    {18, 2, 118, 217}, {18, 1, 120, 172}, {18, 2, 121, 116}, {18, 1, 123, 135}, {18, 2, 124, 217}, {18, 1, 126, 193}, {18, 1, 127, 116}, {18, 1, 128, 138},
    {18, 2, 129, 217}, {18, 1, 131, 215}, {18, 1, 132, 117}, {18, 2, 133, 116}, {18, 1, 135, 172}, {18, 2, 136, 217}, {18, 1, 138, 148}, {18, 1, 139, 116},
    {18, 1, 140, 172}, {18, 2, 141, 217}, {18, 1, 143, 163}, {18, 3, 144, 116}, {18, 1, 147, 199}, {18, 2, 148, 217}, {18, 1, 150, 145}, {18, 1, 151, 116},
    {18, 1, 152, 176}, {18, 2, 153, 217}, {18, 1, 155, 148}, {18, 1, 156, 141}, {18, 3, 157, 217}, {18, 1, 160, 131}, {18, 1, 161, 116}, {18, 1, 162, 132},
    {18, 2, 163, 217}, {18, 1, 165, 209}, {18, 3, 166, 116}, {18, 1, 169, 209}, {18, 2, 170, 217}, {18, 1, 172, 128}, {18, 1, 173, 116}, {18, 1, 174, 155},
    {18, 2, 175, 217}, {18, 1, 177, 165}, {18, 1, 178, 116}, {18, 1, 179, 96}, {18, 3, 180, 0}, {18, 1, 183, 90}, {18, 1, 184, 116}, {18, 1, 185, 155},
    {18, 2, 186, 217}, {18, 1, 188, 215}, {18, 1, 189, 122}, {18, 3, 190, 116}, {18, 1, 193, 145}, {18, 3, 194, 217}, {18, 1, 197, 135}, {18, 1, 198, 116},
    {18, 1, 199, 128}, {18, 2, 200, 217}, {18, 1, 202, 209}, {18, 3, 203, 116}, {18, 1, 206, 209}, {18, 2, 207, 217}, {18, 1, 209, 132}, {18, 1, 210, 116},
    {18, 1, 211, 141}, {18, 2, 212, 217}, {18, 1, 214, 185}, {18, 2, 215, 116}, {18, 1, 217, 193}, {18, 2, 218, 217}, {18, 1, 220, 141}, {18, 1, 221, 116},
    {18, 1, 222, 125}, {18, 2, 223, 217}, {18, 1, 225, 215}, {18, 3, 226, 116}, {18, 1, 229, 205}, {18, 2, 230, 217}, {18, 1, 232, 135}, {18, 1, 233, 116},
    {18, 1, 234, 199}, {18, 2, 235, 217}, {18, 1, 237, 145}, {18, 5, 238, 116}, {18, 1, 243, 135}, {18, 1, 244, 116}, {18, 1, 245, 90}, {18, 10, 246, 0},
    {19, 11, 0, 0}, {19, 1, 11, 116}, {19, 1, 12, 117}, {19, 3, 13, 215}, {19, 1, 16, 138}, {19, 1, 17, 116}, {19, 1, 18, 87}, {19, 2, 19, 116},
    {19, 1, 21, 158}, {19, 2, 22, 215}, {19, 1, 24, 209}, {19, 1, 25, 137}, {19, 2, 26, 117}, {19, 1, 28, 132}, {19, 2, 29, 185}, {19, 1, 31, 116},
    {19, 1, 32, 141}, {19, 2, 33, 215}, {19, 1, 35, 185}, {19, 2, 36, 116}, {19, 1, 38, 118}, {19, 3, 39, 215}, {19, 1, 42, 119}, {19, 1, 43, 116},
    {19, 1, 44, 155}, {19, 2, 45, 215}, {19, 1, 47, 158}, {19, 1, 48, 116}, {19, 1, 49, 176}, {19, 2, 50, 215}, {19, 1, 52, 199}, {19, 1, 53, 117},
    {19, 1, 54, 120}, {19, 3, 55, 215}, {19, 1, 58, 128}, {19, 1, 59, 116}, {19, 1, 60, 120}, {19, 1, 61, 204}, {19, 2, 62, 215}, {19, 1, 64, 141},
    {19, 1, 65, 116}, {19, 1, 66, 141}, {19, 2, 67, 215}, {19, 1, 69, 185}, {19, 1, 70, 116}, {19, 1, 71, 117}, {19, 1, 72, 204}, {19, 2, 73, 215},
    {19, 1, 75, 185}, {19, 1, 76, 122}, {19, 1, 77, 116}, {19, 1, 78, 129}, {19, 1, 79, 193}, {19, 1, 80, 146}, {19, 1, 81, 117}, {19, 3, 82, 215},
    {19, 1, 85, 121}, {19, 2, 86, 116}, {19, 1, 88, 176}, {19, 2, 89, 215}, {19, 1, 91, 146}, {19, 1, 92, 116}, {19, 1, 93, 125}, {19, 2, 94, 215},
    {19, 1, 96, 209}, {19, 1, 97, 116}, {19, 1, 98, 115}, {19, 4, 99, 0}, {19, 1, 103, 116}, {19, 1, 104, 117}, {19, 1, 105, 213}, {19, 2, 106, 215},
    {19, 1, 108, 172}, {19, 1, 109, 148}, {19, 1, 110, 155}, {19, 1, 111, 199}, {19, 3, 112, 215}, {19, 1, 115, 141}, {19, 1, 116, 116}, {19, 1, 117, 158},
    {19, 2, 118, 215}, {19, 1, 120, 209}, {19, 1, 121, 141}, {19, 1, 122, 138}, {19, 1, 123, 193}, {19, 2, 124, 215}, {19, 1, 126, 193}, {19, 1, 127, 116},
    {19, 1, 128, 121}, {19, 1, 129, 213}, {19, 2, 130, 215}, {19, 1, 132, 155}, {19, 1, 133, 117}, {19, 1, 134, 128}, {19, 1, 135, 199}, {19, 2, 136, 215},
    {19, 1, 138, 146}, {19, 1, 139, 116}, {19, 1, 140, 141}, {19, 2, 141, 215}, {19, 1, 143, 204}, {19, 1, 144, 119}, {19, 1, 145, 116}, {19, 1, 146, 132},
    {19, 3, 147, 215}, {19, 1, 150, 121}, {19, 1, 151, 116}, {19, 1, 152, 172}, {19, 2, 153, 215}, {19, 1, 155, 145}, {19, 1, 156, 116}, {19, 1, 157, 193},
    {19, 2, 158, 215}, {19, 1, 160, 185}, {19, 1, 161, 116}, {19, 1, 162, 132}, {19, 2, 163, 215}, {19, 1, 165, 213}, {19, 1, 166, 118}, {19, 1, 167, 116},
    {19, 1, 168, 125}, {19, 1, 169, 209}, {19, 2, 170, 215}, {19, 1, 172, 128}, {19, 1, 173, 116}, {19, 1, 174, 155}, {19, 2, 175, 215}, {19, 1, 177, 163},
    {19, 1, 178, 116}, {19, 1, 179, 96}, {19, 3, 180, 0}, {19, 1, 183, 91}, {19, 1, 184, 116}, {19, 1, 185, 122}, {19, 1, 186, 213}, {19, 2, 187, 215},
    {19, 1, 189, 193}, {19, 1, 190, 125}, {19, 1, 191, 116}, {19, 1, 192, 138}, {19, 1, 193, 209}, {19, 2, 194, 215}, {19, 1, 196, 193}, {19, 2, 197, 116},
    {19, 1, 199, 128}, {19, 2, 200, 215}, {19, 1, 202, 209}, {19, 3, 203, 116}, {19, 1, 206, 204}, {19, 2, 207, 215}, {19, 1, 209, 132}, {19, 1, 210, 116},
    {19, 1, 211, 141}, {19, 2, 212, 215}, {19, 1, 214, 185}, {19, 2, 215, 116}, {19, 1, 217, 185}, {19, 2, 218, 215}, {19, 1, 220, 141}, {19, 1, 221, 116},
    {19, 1, 222, 125}, {19, 2, 223, 215}, {19, 1, 225, 209}, {19, 3, 226, 116}, {19, 1, 229, 199}, {19, 2, 230, 215}, {19, 1, 232, 135}, {19, 1, 233, 116},
    {19, 1, 234, 155}, {19, 2, 235, 215}, {19, 1, 237, 209}, {19, 1, 238, 141}, {19, 2, 239, 117}, {19, 1, 241, 132}, {19, 2, 242, 185}, {19, 1, 244, 116},
    {19, 1, 245, 97}, {19, 10, 246, 0}, {20, 11, 0, 0}, {20, 1, 11, 116}, {20, 1, 12, 117}, {20, 3, 13, 213}, {20, 1, 16, 138}, {20, 1, 17, 116},
    {20, 1, 18, 106}, {20, 1, 19, 98}, {20, 1, 20, 116}, {20, 1, 21, 120}, {20, 1, 22, 204}, {20, 7, 23, 213}, {20, 1, 30, 185}, {20, 1, 31, 116},
    {20, 1, 32, 141}, {20, 2, 33, 213}, {20, 1, 35, 176}, {20, 2, 36, 116}, {20, 1, 38, 118}, {20, 3, 39, 213}, {20, 1, 42, 119}, {20, 1, 43, 116},
    {20, 1, 44, 155}, {20, 2, 45, 213}, {20, 1, 47, 156}, {20, 1, 48, 116}, {20, 1, 49, 128}, {20, 3, 50, 213}, {20, 1, 53, 146}, {20, 1, 54, 116},
    {20, 1, 55, 204}, {20, 2, 56, 213}, {20, 1, 58, 204}, {20, 1, 59, 176}, {20, 1, 60, 204}, {20, 3, 61, 213}, {20, 1, 64, 137}, {20, 1, 65, 116},
    {20, 1, 66, 137}, {20, 2, 67, 213}, {20, 1, 69, 185}, {20, 2, 70, 116}, {20, 1, 72, 145}, {20, 7, 73, 213}, {20, 1, 80, 146}, {20, 1, 81, 117},
    {20, 3, 82, 213}, {20, 1, 85, 121}, {20, 2, 86, 116}, {20, 1, 88, 172}, {20, 2, 89, 213}, {20, 1, 91, 146}, {20, 1, 92, 116}, {20, 1, 93, 125},
    {20, 2, 94, 213}, {20, 1, 96, 204}, {20, 1, 97, 116}, {20, 1, 98, 115}, {20, 4, 99, 0}, {20, 1, 103, 116}, {20, 1, 104, 117}, {20, 9, 105, 213},
    {20, 1, 114, 188}, {20, 1, 115, 117}, {20, 1, 116, 116}, {20, 1, 117, 141}, {20, 8, 118, 213}, {20, 1, 126, 188}, {20, 2, 127, 116}, {20, 1, 129, 185},
    {20, 8, 130, 213}, {20, 1, 138, 146}, {20, 1, 139, 116}, {20, 1, 140, 117}, {20, 1, 141, 199}, {20, 2, 142, 213}, {20, 1, 144, 204}, {20, 1, 145, 185},
    {20, 3, 146, 213}, {20, 1, 149, 172}, {20, 2, 150, 116}, {20, 1, 152, 172}, {20, 2, 153, 213}, {20, 1, 155, 145}, {20, 1, 156, 116}, {20, 1, 157, 137},
    {20, 3, 158, 213}, {20, 1, 161, 138}, {20, 1, 162, 118}, {20, 1, 163, 208}, {20, 2, 164, 213}, {20, 1, 166, 204}, {20, 1, 167, 185}, {20, 1, 168, 208},
    {20, 3, 169, 213}, {20, 1, 172, 125}, {20, 1, 173, 116}, {20, 1, 174, 155}, {20, 2, 175, 213}, {20, 1, 177, 163}, {20, 1, 178, 116}, {20, 1, 179, 96},
    {20, 3, 180, 0}, {20, 1, 183, 109}, {20, 2, 184, 116}, {20, 1, 186, 155}, {20, 9, 187, 213}, {20, 1, 196, 132}, {20, 2, 197, 116}, {20, 1, 199, 125},
    {20, 2, 200, 213}, {20, 1, 202, 204}, {20, 3, 203, 116}, {20, 1, 206, 199}, {20, 2, 207, 213}, {20, 1, 209, 132}, {20, 1, 210, 116}, {20, 1, 211, 141},
    {20, 2, 212, 213}, {20, 1, 214, 176}, {20, 2, 215, 116}, {20, 1, 217, 185}, {20, 2, 218, 213}, {20, 1, 220, 137}, {20, 1, 221, 116}, {20, 1, 222, 125},
    {20, 2, 223, 213}, {20, 1, 225, 209}, {20, 3, 226, 116}, {20, 1, 229, 199}, {20, 2, 230, 213}, {20, 1, 232, 132}, {20, 1, 233, 116}, {20, 1, 234, 119},
    {20, 1, 235, 204}, {20, 7, 236, 213}, {20, 1, 243, 185}, {20, 1, 244, 116}, {20, 1, 245, 97}, {20, 10, 246, 0}, {21, 11, 0, 0}, {21, 1, 11, 116},
    {21, 1, 12, 117}, {21, 3, 13, 208}, {21, 1, 16, 137}, {21, 1, 17, 116}, {21, 1, 18, 106}, {21, 1, 19, 109}, {21, 2, 20, 116}, {21, 1, 22, 128},
    {21, 1, 23, 193}, {21, 6, 24, 208}, {21, 1, 30, 167}, {21, 1, 31, 116}, {21, 1, 32, 141}, {21, 2, 33, 208}, {21, 1, 35, 176}, {21, 2, 36, 116},
    {21, 1, 38, 118}, {21, 3, 39, 208}, {21, 1, 42, 119}, {21, 1, 43, 116}, {21, 1, 44, 153}, {21, 2, 45, 208}, {21, 1, 47, 156}, {21, 2, 48, 116},
    {21, 1, 50, 172}, {21, 2, 51, 208}, {21, 1, 53, 204}, {21, 1, 54, 118}, {21, 1, 55, 146}, {21, 4, 56, 208}, {21, 2, 60, 188}, {21, 2, 62, 208},
    {21, 1, 64, 137}, {21, 1, 65, 116}, {21, 1, 66, 137}, {21, 2, 67, 208}, {21, 1, 69, 176}, {21, 3, 70, 116}, {21, 1, 73, 155}, {21, 6, 74, 208},
    {21, 1, 80, 141}, {21, 1, 81, 117}, {21, 3, 82, 208}, {21, 1, 85, 121}, {21, 2, 86, 116}, {21, 1, 88, 172}, {21, 2, 89, 208}, {21, 1, 91, 146},
    {21, 1, 92, 116}, {21, 1, 93, 125}, {21, 2, 94, 208}, {21, 1, 96, 204}, {21, 1, 97, 116}, {21, 1, 98, 115}, {21, 4, 99, 0}, {21, 1, 103, 116},
    {21, 1, 104, 117}, {21, 1, 105, 207}, {21, 7, 106, 208}, {21, 1, 113, 176}, {21, 1, 114, 120}, {21, 2, 115, 116}, {21, 1, 117, 117}, {21, 1, 118, 199},
    {21, 4, 119, 208}, {21, 1, 123, 176}, {21, 2, 124, 208}, {21, 1, 126, 188}, {21, 2, 127, 116}, {21, 1, 129, 132}, {21, 1, 130, 207}, {21, 3, 131, 208},
    {21, 1, 134, 193}, {21, 1, 135, 183}, {21, 2, 136, 208}, {21, 1, 138, 146}, {21, 2, 139, 116}, {21, 1, 141, 132}, {21, 1, 142, 204}, {21, 5, 143, 208},
    {21, 1, 148, 188}, {21, 1, 149, 119}, {21, 2, 150, 116}, {21, 1, 152, 167}, {21, 2, 153, 208}, {21, 1, 155, 142}, {21, 2, 156, 116}, {21, 1, 158, 188},
    {21, 2, 159, 208}, {21, 1, 161, 188}, {21, 1, 162, 116}, {21, 1, 163, 163}, {21, 4, 164, 208}, {21, 1, 168, 176}, {21, 1, 169, 204}, {21, 2, 170, 208},
    {21, 1, 172, 125}, {21, 1, 173, 116}, {21, 1, 174, 146}, {21, 2, 175, 208}, {21, 1, 177, 158}, {21, 1, 178, 116}, {21, 1, 179, 96}, {21, 3, 180, 0},
    {21, 1, 183, 102}, {21, 3, 184, 116}, {21, 1, 187, 163}, {21, 6, 188, 208}, {21, 1, 194, 207}, {21, 1, 195, 141}, {21, 3, 196, 116}, {21, 1, 199, 125},
    {21, 2, 200, 208}, {21, 1, 202, 204}, {21, 3, 203, 116}, {21, 1, 206, 192}, {21, 2, 207, 208}, {21, 1, 209, 132}, {21, 1, 210, 116}, {21, 1, 211, 141},
    {21, 2, 212, 208}, {21, 1, 214, 176}, {21, 2, 215, 116}, {21, 1, 217, 183}, {21, 2, 218, 208}, {21, 1, 220, 137}, {21, 1, 221, 116}, {21, 1, 222, 125},
    {21, 2, 223, 208}, {21, 1, 225, 204}, {21, 3, 226, 116}, {21, 1, 229, 193}, {21, 2, 230, 208}, {21, 1, 232, 132}, {21, 2, 233, 116}, {21, 1, 235, 128},
    {21, 1, 236, 193}, {21, 6, 237, 208}, {21, 1, 243, 172}, {21, 1, 244, 116}, {21, 1, 245, 97}, {21, 10, 246, 0}, {22, 11, 0, 0}, {22, 2, 11, 116},
    {22, 3, 13, 146}, {22, 1, 16, 122}, {22, 1, 17, 116}, {22, 1, 18, 106}, {22, 1, 19, 101}, {22, 1, 20, 115}, {22, 2, 21, 116}, {22, 1, 23, 117},
    {22, 1, 24, 141}, {22, 1, 25, 159}, {22, 1, 26, 172}, {22, 1, 27, 167}, {22, 1, 28, 153}, {22, 1, 29, 132}, {22, 2, 30, 116}, {22, 1, 32, 125},
    {22, 2, 33, 146}, {22, 1, 35, 137}, {22, 2, 36, 116}, {22, 1, 38, 117}, {22, 3, 39, 146}, {22, 1, 42, 117}, {22, 1, 43, 116}, {22, 1, 44, 132},
    {22, 2, 45, 146}, {22, 1, 47, 132}, {22, 2, 48, 116}, {22, 1, 50, 121}, {22, 3, 51, 146}, {22, 1, 54, 125}, {22, 1, 55, 116}, {22, 1, 56, 152},
    {22, 1, 57, 192}, {22, 1, 58, 201}, {22, 1, 59, 153}, {22, 1, 60, 117}, {22, 1, 61, 141}, {22, 2, 62, 146}, {22, 1, 64, 123}, {22, 1, 65, 116},
    {22, 1, 66, 125}, {22, 2, 67, 146}, {22, 1, 69, 137}, {22, 4, 70, 116}, {22, 1, 74, 125}, {22, 1, 75, 152}, {22, 1, 76, 167}, {22, 1, 77, 172},
    {22, 1, 78, 156}, {22, 1, 79, 132}, {22, 2, 80, 116}, {22, 3, 82, 146}, {22, 1, 85, 117}, {22, 2, 86, 116}, {22, 1, 88, 137}, {22, 2, 89, 146},
    {22, 1, 91, 128}, {22, 1, 92, 116}, {22, 1, 93, 118}, {22, 3, 94, 146}, {22, 1, 97, 116}, {22, 1, 98, 115}, {22, 4, 99, 0}, {22, 2, 103, 116},
    {22, 6, 105, 146}, {22, 1, 111, 141}, {22, 1, 112, 128}, {22, 5, 113, 116}, {22, 1, 118, 125}, {22, 1, 119, 183}, {22, 1, 120, 203}, {22, 1, 121, 188},
    {22, 1, 122, 134}, {22, 1, 123, 121}, {22, 2, 124, 146}, {22, 1, 126, 141}, {22, 3, 127, 116}, {22, 1, 130, 137}, {22, 1, 131, 188}, {22, 1, 132, 203},
    {22, 1, 133, 159}, {22, 1, 134, 118}, {22, 1, 135, 137}, {22, 2, 136, 146}, {22, 1, 138, 128}, {22, 3, 139, 116}, {22, 1, 142, 125}, {22, 1, 143, 167},
    {22, 1, 144, 192}, {22, 1, 145, 203}, {22, 1, 146, 188}, {22, 1, 147, 153}, {22, 1, 148, 118}, {22, 3, 149, 116}, {22, 1, 152, 137}, {22, 2, 153, 146},
    {22, 1, 155, 128}, {22, 2, 156, 116}, {22, 1, 158, 128}, {22, 3, 159, 146}, {22, 1, 162, 121}, {22, 1, 163, 117}, {22, 1, 164, 158}, {22, 1, 165, 201},
    {22, 1, 166, 192}, {22, 1, 167, 146}, {22, 1, 168, 116}, {22, 1, 169, 142}, {22, 2, 170, 146}, {22, 1, 172, 118}, {22, 1, 173, 116}, {22, 1, 174, 129},
    {22, 2, 175, 146}, {22, 1, 177, 132}, {22, 1, 178, 116}, {22, 1, 179, 96}, {22, 4, 180, 0}, {22, 1, 184, 109}, {22, 3, 185, 116}, {22, 1, 188, 132},
    {22, 1, 189, 167}, {22, 1, 190, 192}, {22, 1, 191, 203}, {22, 1, 192, 192}, {22, 1, 193, 159}, {22, 1, 194, 125}, {22, 4, 195, 116}, {22, 1, 199, 118},
    {22, 3, 200, 146}, {22, 3, 203, 116}, {22, 1, 206, 142}, {22, 2, 207, 146}, {22, 1, 209, 121}, {22, 1, 210, 116}, {22, 1, 211, 125}, {22, 2, 212, 146},
    {22, 1, 214, 137}, {22, 2, 215, 116}, {22, 1, 217, 141}, {22, 2, 218, 146}, {22, 1, 220, 123}, {22, 1, 221, 116}, {22, 1, 222, 118}, {22, 3, 223, 146},
    {22, 3, 226, 116}, {22, 1, 229, 142}, {22, 2, 230, 146}, {22, 1, 232, 121}, {22, 3, 233, 116}, {22, 1, 236, 117}, {22, 1, 237, 141}, {22, 1, 238, 159},
    {22, 2, 239, 167}, {22, 1, 241, 153}, {22, 1, 242, 132}, {22, 2, 243, 116}, {22, 1, 245, 97}, {22, 10, 246, 0}, {23, 11, 0, 0}, {23, 7, 11, 116},
    {23, 1, 18, 106}, {23, 1, 19, 0}, {23, 1, 20, 103}, {23, 1, 21, 98}, {23, 49, 22, 116}, {23, 1, 71, 90}, {23, 26, 72, 116}, {23, 1, 98, 115},
    {23, 4, 99, 0}, {23, 12, 103, 116}, {23, 1, 115, 92}, {23, 1, 116, 115}, {23, 62, 117, 116}, {23, 1, 179, 96}, {23, 5, 180, 0}, {23, 1, 185, 96},
    {23, 11, 186, 116}, {23, 1, 197, 88}, {23, 36, 198, 116}, {23, 1, 234, 90}, {23, 10, 235, 116}, {23, 1, 245, 110}, {23, 10, 246, 0}, {24, 11, 0, 0},
    {24, 7, 11, 95}, {24, 1, 18, 102}, {24, 3, 19, 0}, {24, 1, 22, 87}, {24, 1, 23, 96}, {24, 6, 24, 111}, {24, 1, 30, 109}, {24, 23, 31, 95},
    {24, 1, 54, 88}, {24, 1, 55, 115}, {24, 4, 56, 116}, {24, 1, 60, 90}, {24, 1, 61, 96}, {24, 9, 62, 95}, {24, 1, 71, 107}, {24, 1, 72, 102},
    {24, 1, 73, 109}, {24, 1, 74, 110}, {24, 5, 75, 111}, {24, 1, 80, 88}, {24, 17, 81, 95}, {24, 1, 98, 94}, {24, 4, 99, 0}, {24, 1, 103, 94},
    {24, 9, 104, 95}, {24, 1, 113, 108}, {24, 1, 114, 103}, {24, 1, 115, 0}, {24, 1, 116, 103}, {24, 1, 117, 91}, {24, 5, 118, 116}, {24, 1, 123, 113},
    {24, 4, 124, 95}, {24, 1, 128, 109}, {24, 1, 129, 114}, {24, 4, 130, 116}, {24, 1, 134, 90}, {24, 1, 135, 89}, {24, 4, 136, 95}, {24, 1, 140, 107},
    {24, 1, 141, 89}, {24, 1, 142, 115}, {24, 5, 143, 116}, {24, 1, 148, 98}, {24, 1, 149, 109}, {24, 1, 150, 87}, {24, 11, 151, 95}, {24, 1, 162, 89},
    {24, 1, 163, 90}, {24, 4, 164, 116}, {24, 1, 168, 115}, {24, 1, 169, 109}, {24, 9, 170, 95}, {24, 1, 179, 105}, {24, 6, 180, 0}, {24, 1, 186, 105},
    {24, 1, 187, 111}, {24, 1, 188, 115}, {24, 5, 189, 116}, {24, 1, 194, 98}, {24, 1, 195, 89}, {24, 1, 196, 103}, {24, 1, 197, 101}, {24, 36, 198, 95},
    {24, 1, 234, 103}, {24, 1, 235, 87}, {24, 1, 236, 96}, {24, 6, 237, 111}, {24, 1, 243, 109}, {24, 1, 244, 104}, {24, 11, 245, 0}, {25, 255, 0, 0},
    {25, 1, 255, 0}, {26, 255, 0, 0}, {26, 1, 255, 0}, {27, 255, 0, 0}, {27, 1, 255, 0}, {28, 255, 0, 0}, {28, 1, 255, 0}, {29, 255, 0, 0},
    {29, 1, 255, 0}, {30, 255, 0, 0}, {30, 1, 255, 0}, {31, 255, 0, 0}, {31, 1, 255, 0},
};
# 140 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c" 2





static s32 PortMainMenu_PixelAt(s32 x, s32 y) {
    s32 block = (y & ~0xF) * 512 + (x & ~0xF) * 2;
    s32 swap = (((y + 2) >> 2) & 1) * 4;
    s32 line = (((y & ~3) >> 1) + (y & 1)) & 7;

    return block + line * 512 * 2 + ((x + swap) & 7) * 4 + ((y >> 1) & 1) + ((x >> 2) & 2);
}


static void PortMainMenu_WriteRuns(u8 *tex, s32 row, const PortLabelRun *run, s32 count) {
    u8 * __ptr32 __uptr px = *(u8 * __ptr32 __uptr * __ptr32 __uptr )(tex + 0x38) + 0x60;
    s32 i;
    s32 k;



    for (i = 0; i < 0x20; i++) {
        for (k = 0; k < 512; k++) px[PortMainMenu_PixelAt(k, row * 0x20 + i)] = 0;
    }
    for (i = 0; i < count; i++) {
        for (k = 0; k < run[i].len; k++) {
            px[PortMainMenu_PixelAt(run[i].x + k, row * 0x20 + run[i].y)] = run[i].v;
        }
    }
}


static s32 PortMainMenu_WriteDisc(u8 *tex, s32 row, s32 lit) {
    extern s32 Port_MainItemLabel(s32 entry, s32 lit, s32 out);
    static u8 index[512 * 0x20];
    u8 * __ptr32 __uptr px = *(u8 * __ptr32 __uptr * __ptr32 __uptr )(tex + 0x38) + 0x60;
    s32 x;
    s32 y;

    if (!Port_MainItemLabel((s32)(u32)tex, lit, (s32)(u32)index)) {
        return 0;
    }
    for (y = 0; y < 0x20; y++) {
        for (x = 0; x < 512; x++) {
            px[PortMainMenu_PixelAt(x, row * 0x20 + y)] = index[y * 512 + x];
        }
    }
    return 1;
}







void MainMenu_StartBallLoops(void) {
    MFlashRef ref;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash = &gMainMenu->flash[0];

    for (i = 0; i < 7; i++) {
        sprintf(name, "mc_ch_a_db_%d", i + 1);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipGotoLabel(flash, &ref, "fl_loop");
    }
}






void MainMenu_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;

    if (gMenuArc1 == 0) {
        gMenuArc1 = File_LoadSync(gProgress->baseFile + 1, 0, 0);
    }

    gMainMenu = Heap_Alloc(sizeof(MainMenu), 0x20, 0, 2);
    memset(gMainMenu, 0, sizeof(MainMenu));




    gMainMenu->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc1) + ((((u32 * __ptr32 __uptr )(gMenuArc1))[section] >> 2) << 2));
    gMainMenu->res = Sprite_Unpack(gMainMenu->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[0] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[1] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[5] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[4] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[2] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[8] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[12] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[7] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[11] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[6] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[10] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[9] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[41] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[43] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[42] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[44] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[45] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[46] = ((res)->tex + (2) * 0x40);
    gMainMenu->tex[47] = ((res)->tex + (3) * 0x40);
    gMainMenu->tex[48] = ((res)->tex + (4) * 0x40);
    gMainMenu->tex[49] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[22] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[27] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[28] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[29] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[15] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[30] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[13] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[14] = ((res)->tex + (2) * 0x40);
    gMainMenu->tex[15] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[31] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[32] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[33] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[24] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[38] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[39] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[40] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[25] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[19] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[20] = ((res)->tex + (1) * 0x40);
    gMainMenu->tex[21] = ((res)->tex + (2) * 0x40);
    gMainMenu->tex[16] = ((res)->tex + (3) * 0x40);
    gMainMenu->tex[17] = ((res)->tex + (4) * 0x40);
    gMainMenu->tex[18] = ((res)->tex + (5) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[23] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[24] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[25] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[26] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[35] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[34] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gMainMenu->tex[37] = ((res)->tex + (0) * 0x40);
    gMainMenu->tex[36] = ((res)->tex + (2) * 0x40);
    Flash_Create(&gMainMenu->flash[0], ((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[20] >> 2) << 2)), gMainMenu->tex);
    Flash_Play(&gMainMenu->flash[0], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[22] >> 2) << 2)), res);
    IconWin_Open();
    gMainMenu->msgText = ((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[28] >> 2) << 2));
    gMainMenu->subtitles = ((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[27] >> 2) << 2));
    MsgWin_Init(((u8 * __ptr32 __uptr )(gMainMenu->res) + ((((u32 * __ptr32 __uptr )(gMainMenu->res))[21] >> 2) << 2)), gMainMenu->msgText, 1, 0);
    MsgWin_Open();

    for (i = 0; i < 12; i++) {





        if (i == 4) {
            continue;
        }
        if (i == 11) {
            continue;
        }





        if (i == 10 && (gSaveData->unlockFlags & 0x7F) != 0x7F) {
            continue;
        }
        gMainMenu->items[gMainMenu->itemCount++] = i;

        if (i == 3) {
            gMainMenu->items[gMainMenu->itemCount++] = 11;
        }

    }


    if (!PortMainMenu_WriteDisc(gMainMenu->tex[8] + 0x40, 3, 0) || !PortMainMenu_WriteDisc(gMainMenu->tex[12] + 0x40, 3, 1)) {
        PortMainMenu_WriteRuns(gMainMenu->tex[8] + 0x40, 3, sPortTboOff, sizeof(sPortTboOff) / sizeof(sPortTboOff[0]));
        PortMainMenu_WriteRuns(gMainMenu->tex[12] + 0x40, 3, sPortTboOn, sizeof(sPortTboOn) / sizeof(sPortTboOn[0]));
    }

    gMainMenu->top = gMainMenu->itemCount - 1;
    for (i = 0; i < gMainMenu->itemCount; i++) {
        if (gMainMenu->items[i] == gProgress->mainMenuItem) {
            gMainMenu->top = i - 1;
            if (gMainMenu->top < 0) {
                gMainMenu->top += gMainMenu->itemCount;
            }
            break;
        }
    }
    gMainMenu->voiceLine = -1;
    for (i = 0; i < 4; i++) {
        gMainMenu->blink[i] = Rand_Range(0x20);
    }



    sPortModes = 0;
    Port_ModesSheets((s32)(u32)gMainMenu->tex[8], (s32)(u32)gMainMenu->tex[12]);

}






void MainMenu_Term(void) {
    s32 i;

    MsgWin_Term();
    IconWin_Term();
    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gMainMenu->flash[i]);
    }
    if (gMainMenu->res != 0) {
        Heap_Free(gMainMenu->res);
        gMainMenu->res = 0;
    }
    if (gMainMenu != 0) {
        Heap_Free(gMainMenu);
        gMainMenu = 0;
    }
}





static void MainMenu_PortModesPlates(s32 show) {
    static const s32 plates[4] = { 1, 5, 6, 7 };
    MFlashRef ref;
    char name[64];
    s32 i;
    MFlash * __ptr32 __uptr flash = &gMainMenu->flash[0];

    for (i = 0; i < 4; i++) {
        sprintf(name, "mc_menu_plate_%d", plates[i]);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 2, show || (sPortModes == 3 && plates[i] == 5));
    }
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(flash, 0, i ? "mc_menu_yajirusi_down" : "mc_menu_yajirusi_up", &ref);
        Flash_ClipSetFlags(flash, &ref, 2, show);
    }
}



static void MainMenu_PortModesHelp(void) {
    extern void Font_PrintAsciiAt(s32 x, s32 y, char *str);
    extern FontStyle gFontStyle;
    FontStyle saved = gFontStyle;

    gFontStyle.align = 0;
    gFontStyle.color = 0x80FFFFFF;
    gFontStyle.shadowMode = 1;
    gFontStyle.shadowColor = 0x80000000;
    gFontStyle.shadowDx = 1;
    gFontStyle.shadowDy = 1;
    Font_PrintAsciiAt(25, 369, sPortModes == 3 ? sPortPlayersHelp[gMainMenu->cursor] : sPortModesHelp[gMainMenu->cursor]);
    gFontStyle = saved;
}



void MainMenu_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    MFlashRef eye;
    MFlashRef mouth;
    s32 i;
    s32 item;
    MFlash * __ptr32 __uptr flash;

    Sprite_DrawPicture(gMainMenu->bg, 0, 0, 0x80);
    flash = &gMainMenu->flash[0];
    for (i = 0; i < 4; i++) {
        switch (i) {
        case 0:
            Flash_FindLabel(flash, 0, "mc_guide_gohan_eye", &eye);
            Flash_FindLabel(flash, 0, "mc_guide_gohan_mouth", &mouth);
            break;
        case 1:
            Flash_FindLabel(flash, 0, "mc_guide_bidel_eye", &eye);
            Flash_FindLabel(flash, 0, "mc_guide_bidel_mouth", &mouth);
            break;
        case 3:
            Flash_FindLabel(flash, 0, "mc_guide_torankusu_eye", &eye);
            Flash_FindLabel(flash, 0, "mc_guide_torankusu_mouth", &mouth);
            break;
        case 2:
            Flash_FindLabel(flash, 0, "mc_guide_goten_eye", &eye);
            Flash_FindLabel(flash, 0, "mc_guide_goten_mouth", &mouth);
            break;
        }
        FlashAnim_Blink(flash, &eye, &gMainMenu->blink[i], 0);
        if (gMainMenu->guide == i) {
            FlashAnim_Talk(flash, &mouth, &gMainMenu->talk[i], 0);
        } else {
            FlashAnim_ShowNext2(flash, &mouth, 0);
        }
    }

    {

        s32 cols[12] = { 4, 4, 4, 5, 5, 5, 5, 4, 5, 5, 4 };

        for (i = 0; i < 6; i++) {
            item = gMainMenu->items[(gMainMenu->top + i) % gMainMenu->itemCount];
            uv.x0 = 0;
            uv.x1 = 0x200;
            uv.y0 = (item % 8) * 0x20;
            uv.y1 = uv.y0 + 0x20;
            sprintf(name, "mc_menu_plate_%d", i + 1);
            Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, item / 8);
            Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, item / 8);
            uv.x0 = (((item) == 11 ? 4 : (item)) % 4) * 0x40;
            uv.y0 = (((item) == 11 ? 4 : (item)) / 4) * 0x40;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x40;
            Flash_FindLabel(flash, name, "mc_icon_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            uv.x0 = 0;
            uv.y0 = (((item) == 11 ? 4 : (item)) % 10) * 0x30;
            uv.x1 = 0x30;
            uv.y1 = uv.y0 + 0x30;
            Flash_FindLabel(flash, name, "mc_icon_play", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, ((item) == 11 ? 4 : (item)) / 10);
            if (item == ((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) {
                FlashAnim_Sheet(flash, &ref, &gMainMenu->iconTimer, &gMainMenu->iconFrame, &uv,
                                cols[((((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) == 11 ? 4 : (((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])))], 1, ((((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) == 11 ? 4 : (((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount]))) == 3 ? 3 : 6);
            }
        }
    }

    {
        item = gMainMenu->items[gMainMenu->extra];
        uv.x1 = 0x200;
        uv.x0 = 0;
        uv.y0 = (item % 8) * 0x20;
        uv.y1 = uv.y0 + 0x20;
        Flash_FindLabel(flash, "mc_menu_plate_7", "mc_menu_text_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetTex(flash, &ref, item / 8);
        Flash_FindLabel(flash, "mc_menu_plate_7", "mc_menu_text_on", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetTex(flash, &ref, item / 8);
        uv.x0 = (((item) == 11 ? 4 : (item)) % 4) * 0x40;
        uv.y0 = (((item) == 11 ? 4 : (item)) / 4) * 0x40;
        uv.x1 = uv.x0 + 0x40;
        uv.y1 = uv.y0 + 0x40;
        Flash_FindLabel(flash, "mc_menu_plate_7", "mc_icon_off", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        uv.x0 = 0;
        uv.y0 = (((item) == 11 ? 4 : (item)) % 10) * 0x30;
        uv.x1 = 0x30;
        uv.y1 = uv.y0 + 0x30;
        Flash_FindLabel(flash, "mc_menu_plate_7", "mc_icon_play", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        Flash_ClipSetTex(flash, &ref, ((item) == 11 ? 4 : (item)) / 10);
    }

    for (i = 0; i < 2; i++) {
        uv.x0 = i * 0x20;
        uv.y0 = 0x20;
        uv.x1 = uv.x0 + 0x20;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, 0, i ? "mc_menu_yajirusi_down" : "mc_menu_yajirusi_up", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }

    for (i = 0; i < 7; i++) {
        sprintf(name, "mc_ch_a_db_%d", i + 1);
        if (gSaveData->unlockFlags & (s32)(1U << i)) {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
            uv.x0 = (i % 4) * 0x40;
            uv.y0 = (i / 4) * 0x40;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x40;
            Flash_FindLabel(flash, name, "mc_dragonball", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
        } else {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }

    for (i = 0; i < 2; i++) {
        uv.y0 = 0;
        uv.y1 = 0x100;
        uv.x0 = 0;
        uv.x1 = 0x200;
        Flash_FindLabel(flash, 0, i ? "mc_bg_cloud" : "mc_bg_cloud_a", &ref);
        FlashAnim_Scroll(flash, &ref, &uv, &gMainMenu->cloud[i], 0, i ? (-0xc22e45p-26f) : (-0xb60b60p-25f), 0x0p0f);
    }


    if (sPortModes != 0) {
        MainMenu_PortModesPlates(sPortModes == 2);
        if (sPortModes == 2) {
            sPortModes = 0;
        }
    }

    for (i = 0; i < 1; i++) {

        if (Port_ModMenuActive()) Port_ModMenuDrawScene(&gMainMenu->flash[i]);
        else

        Flash_Draw(&gMainMenu->flash[i]);
    }

    if (Port_ModMenuActive()) return;

    IconWin_Draw();

    if ((sPortModes == 1 || sPortModes == 3) && (gMainMenu->flash[0].flags & 2)) {
        MainMenu_PortModesHelp();
    }

    MsgWin_Draw(0, 0, gMainMenu->voiceLine);
}


void MainMenu_PlateGoto(s32 idx, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr flash = &gMainMenu->flash[idx];

    sprintf(name, "mc_menu_plate_%d", gMainMenu->cursor + 2);
    Flash_FindLabel(flash, 0, name, &ref);
    Flash_ClipGotoLabel(flash, &ref, label);
}


void MainMenu_Update(void) {
    s32 i;

    if (gMainMenu->flags & 8) {
        if (gMainMenu->voiceLine == gMainMenu->guide + 0xC || gMainMenu->voiceLine == gMainMenu->guide + 0x3C) {
            if (Voice_GetStat(0) == 5) {
                gMainMenu->guide = Rand_Range(4);
                if (((((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) < 11)) {
                    gMainMenu->voiceLine = ((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount]) * 4 + gMainMenu->guide + 0x10;
                    Voice_PlayWithSubtitle(gMainMenu->subtitles, 0x86F9, gMainMenu->voiceLine);
                } else {
                    gMainMenu->voiceLine = -1;
                }
            }
        }
    }

    {Pad saved;int owned=Port_ModMenuActive();if(owned){saved=gPad[0];memset(&gPad[0],0,sizeof(gPad[0]));}

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gMainMenu->flash[i]);
    }

    if(owned)gPad[0]=saved;}

}
# 653 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c"
void MainMenu_Input(s32 *result) {

    if(Port_ModMenuActive())return;

    if (!(gMainMenu->flash[0].flags & 2)) {
        return;
    }
    if (!(gMainMenu->flags & 4)) {
        MainMenu_PlateGoto(0, "fl_on_start");
        if ((gSaveData->unlockFlags & 0x7F) == 0x7F) {
            MainMenu_StartBallLoops();
        }
        gMainMenu->flags |= 4;
    }
    if (gPad[0].gameRepeat & 8) {
        MainMenu_PlateGoto(0, "fl_off_start");
        gMainMenu->iconTimer = 0;
        gMainMenu->iconFrame = 0;
        gMainMenu->cursor--;
        if (gMainMenu->cursor < 0) {
            gMainMenu->cursor = 0;
            Flash_GotoLabel(&gMainMenu->flash[0], "fl_menu_down", 1);
            gMainMenu->top--;
            if (gMainMenu->top < 0) {
                gMainMenu->top += gMainMenu->itemCount;
            }
            gMainMenu->extra = (gMainMenu->top + 6) % gMainMenu->itemCount;
        }
        goto moved;
    } else if (gPad[0].gameRepeat & 4) {
        MainMenu_PlateGoto(0, "fl_off_start");
        gMainMenu->iconTimer = 0;
        gMainMenu->iconFrame = 0;
        gMainMenu->cursor++;
        if (gMainMenu->cursor >= 4) {
            gMainMenu->cursor = 4 - 1;
            Flash_GotoLabel(&gMainMenu->flash[0], "fl_menu_up", 1);
            gMainMenu->extra = gMainMenu->top;
            gMainMenu->top++;
            if (gMainMenu->top >= gMainMenu->itemCount) {
                gMainMenu->top -= gMainMenu->itemCount;
            }
        }
    moved:
        MainMenu_PlateGoto(0, "fl_on_start");
        gMainMenu->guide = Rand_Range(4);
        if (((((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) < 11)) {
            gMainMenu->voiceLine = ((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount]) * 4 + gMainMenu->guide + 0x10;
            Voice_PlayWithSubtitle(gMainMenu->subtitles, 0x86F9, gMainMenu->voiceLine);
        } else {
            gMainMenu->voiceLine = -1;
        }
        Snd_PlaySe(1, 0);
    } else if (gPad[0].gamePressed & 0x200) {
        switch (((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount])) {
        case 0:
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (6); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            break;
        case 1:
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (13); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            break;
        case 2:
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (33); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            break;
        case 3:
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (38); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            break;
        case 4:

            Port_NetMenuOpen();

            break;
        case 5:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (48); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;
        case 6:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (44); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;
        case 7:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (53); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;
        case 8:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (60); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;
        case 9:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (62); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;
        case 10:
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (70); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;

        case 11:
            gPortScreen = PORT_SCREEN_TBO;
            gSaveData->unkA0C++; if (gSaveData->unkA0C >= 24) { gSaveData->unkA0C = 0; };
            gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (80); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);
            break;

        }
        MainMenu_PlateGoto(0, "fl_ok");
        Snd_PlaySe(1, 1);
    } else if (gPad[0].gamePressed & 0x400) {
        Flash_GotoLabel(&gMainMenu->flash[0], "fl_cancel", 1);
        IconWin_Close();
        MsgWin_Close();
        ColorFade_StartOut(0, 0, 0, 0x14);
        *result = 0;
        Snd_PlaySe(1, 2);
    }
}




static void MainMenu_PortModesSwitch(s32 on) {
    extern void Voice_StopWithLip(void);
    s32 i;

    MainMenu_PlateGoto(0, "fl_off_start");
    gMainMenu->iconTimer = 0;
    gMainMenu->iconFrame = 0;
    if (on) {
        for (i = 0; i < 12; i++) {
            sPortModesOwn.items[i] = gMainMenu->items[i];
        }
        sPortModesOwn.itemCount = gMainMenu->itemCount;
        sPortModesOwn.top = gMainMenu->top;
        sPortModesOwn.cursor = gMainMenu->cursor;
        sPortModesOwn.extra = gMainMenu->extra;
        for (i = 0; i < 3; i++) {
            gMainMenu->items[i] = sPortModesItem[i];
        }
        gMainMenu->itemCount = 3;
        gMainMenu->top = 3 - 1;
        gMainMenu->cursor = 0;
        gMainMenu->extra = 0;

        Voice_StopWithLip();
        gMainMenu->voiceLine = -1;
        sPortModes = 1;
        Port_ModesShow(sPortModesItem);
        Snd_PlaySe(1, 1);
    } else {
        for (i = 0; i < 12; i++) {
            gMainMenu->items[i] = sPortModesOwn.items[i];
        }
        gMainMenu->itemCount = sPortModesOwn.itemCount;
        gMainMenu->top = sPortModesOwn.top;
        gMainMenu->cursor = sPortModesOwn.cursor;
        gMainMenu->extra = sPortModesOwn.extra;

        gMainMenu->guide = Rand_Range(4);
        gMainMenu->voiceLine = ((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount]) * 4 + gMainMenu->guide + 0x10;
        Voice_PlayWithSubtitle(gMainMenu->subtitles, 0x86F9, gMainMenu->voiceLine);
        sPortModes = 2;
        Port_ModesShow(0);
        Snd_PlaySe(1, 2);
    }
    MainMenu_PlateGoto(0, "fl_on_start");
}


static void MainMenu_PortPlayersSwitch(s32 players, s32 pick) {
    s32 i;

    MainMenu_PlateGoto(0, "fl_off_start");
    gMainMenu->iconTimer = 0;
    gMainMenu->iconFrame = 0;
    if (players) {
        sPortModesPick = pick;
        for (i = 0; i < 4; i++) {
            gMainMenu->items[i] = sPortPlayersItem[i];
        }
        gMainMenu->itemCount = 4;
        gMainMenu->top = 4 - 1;
        gMainMenu->cursor = 0;
        sPortModes = 3;
        Port_ModesShowPlayers(sPortPlayersItem);
        Snd_PlaySe(1, 1);
    } else {
        for (i = 0; i < 3; i++) {
            gMainMenu->items[i] = sPortModesItem[i];
        }
        gMainMenu->itemCount = 3;
        gMainMenu->top = 3 - 1;
        gMainMenu->cursor = sPortModesPick;
        sPortModes = 1;
        Port_ModesShow(sPortModesItem);
        Port_ModesCursor(sPortModesPick);
        Snd_PlaySe(1, 2);
    }

    MainMenu_PlateGoto(0, "fl_on_start");
}
# 865 "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_a.c"
static s32 sPortSceneAudio,sPortSceneRetry;
static void MainMenu_PortSceneAudio(s32 leaving) {
    extern s32 Port_ModMenuAtmosphere(void);
    extern void StreamSe_Play(s32,s32,s32,s32),StreamSe_Stop(s32);
    extern s32 StreamSe_IsStopped(s32);
    s32 scene=leaving?0:Port_ModMenuAtmosphere();
    s32 storyScene=scene==1||scene==3;
    if(scene!=sPortSceneAudio){
        if(sPortSceneAudio)StreamSe_Stop(0);
        if(scene){Bgm_Play(scene==3?0xD48+65211:scene==1?0x10B18:0x10B1C);StreamSe_Play(0,storyScene?0x10BDB:0x10BDD,0x28,0);}
        else if(!leaving&&sPortSceneAudio)Bgm_Play(0x10B16);
        sPortSceneAudio=scene;sPortSceneRetry=0;
    }
    if(scene&&++sPortSceneRetry>=120){sPortSceneRetry=0;if(StreamSe_IsStopped(0))StreamSe_Play(0,storyScene?0x10BDB:0x10BDD,0x28,0);}
}

static s32 MainMenu_PortModes(void) {
    s32 next, players = 1, sound = -1, result, was;


    if (!Port_ModMenuActive() && (!(gMainMenu->flash[0].flags & 2) || !(gMainMenu->flags & 4))) return 0;
    if (Port_NetSession()) { MainMenu_PortSceneAudio(1);Port_ModMenuReset(); return 0; }
    if(PrivateSession_Tick(gPad[0].held,gPad[0].pressed))return 1;
    Port_NativeOptionsTick();
    Port_ModMenuSetBalls(gSaveData->unlockFlags & 127);
    was = Port_ModMenuActive();
    result = Port_ModMenuStep(gPad[0].gamePressed, gPad[0].gameRepeat, &players, &sound);
    MainMenu_PortSceneAudio(result>0);
    if (sound >= 0) Snd_PlaySe(1, sound);
    if (!was && Port_ModMenuActive()) {
        extern void Voice_StopWithLip(void);
        Voice_StopWithLip(); gMainMenu->voiceLine = -1;
    }
    if(result>=220 && result<226){PrivateSession_Start(result-220,0);return 1;}
    if(result>=200){
        switch(result){
        case 200:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (49); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 201:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (60); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 202:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (70); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 203:Port_NetMenuOpen();Port_ModMenuNativeStay();break;
        case 204:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (13); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 205:gPortScreen=PORT_SCREEN_TBO;gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (80); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 206:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (53); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 207:gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (50); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1);break;
        case 210:sPortQuitToTitle=1;ColorFade_StartOut(0,0,0,0x14);break;
        }return 1;
    }
    if (result == 30) { gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (33); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1); return 1; }
    if (result > 0) {
        next = Port_ModesChoosePlayers(result - 1, players);
        if (next == 40) {
            sPortModesDuel[0] = *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x620);
            sPortModesDuel[1] = *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x624);
            *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x620) = players==0 ? 2 : Port_CoopActive() ? (Port_CoopLeader(0)>=0 && Port_CoopLeader(1)>=0 ? 1 : 0) : (players >= 2 ? 1 : 0);
            *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x624) = 1;
        } else if (next == 45) {
            *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x7D4) |= 0x10;
        }
        if (next > 0) { gMainMenu->flags |= 1; gMainMenu->flags |= 2; gMainMenu->timer = 15; gProgress->mode = (next); Flash_GotoLabel(&gMainMenu->flash[0], "fl_out", 1); }
        return 1;
    }
    return was || Port_ModMenuActive() || result < 0;
}



s32 MainMenu_Run(s32 section) {
    s32 result = 1;


    if (Port_NetSession()) {
        Port_NetLeave();
    }


    if (Port_ModesLeave() == 40) {
        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x620) = sPortModesDuel[0];
        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gProgress + 0x624) = sPortModesDuel[1];
    }


    Bardock_MenuVoice(0);
    sPortQuitToTitle=0;Port_ModMenuEnterMain();

    MainMenu_Init(section);

    {extern int Port_Setting(const char*,int),Port_UnlockContentAll(void);if(Port_Setting("content_unlock_all",0))Port_UnlockContentAll();}
    if(getenv("BT3_TEST_BALLS"))gSaveData->unlockFlags|=127;
    Port_ModMenuSetBalls(gSaveData->unlockFlags & 127);
    MainMenu_PortSceneAudio(0);

    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            MainMenu_Update();
        }
        MainMenu_Draw();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsInDone()) {
            if (!(gMainMenu->flags & 8) && (gMainMenu->flash[0].flags & 2)) {
                gMainMenu->flags |= 8;

                if (Port_ModMenuActive() && getenv("BT3_ESENCIA_INTERFACE")) {

                    gMainMenu->voiceLine = -1;

                } else

                {
                    gMainMenu->guide = Rand_Range(4);
                    if ((gSaveData->unlockFlags & 0x7F) == 0x7F) {
                        gMainMenu->voiceLine = gMainMenu->guide + 0x3C;
                    } else {
                        gMainMenu->voiceLine = gMainMenu->guide + 0xC;
                    }
                    Voice_PlayWithSubtitle(gMainMenu->subtitles, 0x86F9, gMainMenu->voiceLine);
                }
            }
        }

        Bardock_MenuVoice((gMainMenu->flags & 8) &&
                          !(gMainMenu->flags & 2) &&
                          !ColorFade_IsFadingOut() && !ColorFade_IsOutDone() &&
                          Port_BardockAtHome());

        if (ColorFade_IsFadingOut()) {
            Voice_FadeOutStep(0);
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            break;
        }
        if (gMainMenu->flags & 2) {
            if (--gMainMenu->timer == -1) {
                ColorFade_StartOut(0, 0, 0, 0x14);
                gProgress->mainMenuItem = ((gMainMenu)->items[((gMainMenu)->top + (gMainMenu)->cursor + 1) % (gMainMenu)->itemCount]);
            }
        } else {

            if (MainMenu_PortModes()) {
                continue;
            }

            MainMenu_Input(&result);
        }
    }
    sceGsSyncPath(0, 0);

    if (sPortModes == 1) {

        gProgress->mainMenuItem = sPortModesOwn.items[(sPortModesOwn.top + sPortModesOwn.cursor + 1) % sPortModesOwn.itemCount];
        Port_ModesShow(0);
    }
    sPortModes = 0;
    Bardock_MenuVoice(0);
    MainMenu_PortSceneAudio(1);
    Port_ModMenuReset();

    MainMenu_Term();
    Dma_ResetBuffers();

    if(sPortQuitToTitle)return 0;

    return result;
}
