# 1 "/src/src/menu/menu_k_d.c"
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
# 1 "/src/src/menu/menu_k_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_k_d.c" 2
# 1 "include/menu/menu_k.h" 1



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
# 5 "include/menu/menu_k.h" 2
# 30 "include/menu/menu_k.h"
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);

extern s32 Port_Rand(void);
extern void Voice_StopWithLip(void);
extern s32 StreamSe_GetStat(s32 se);
extern void StreamSe_FadeOutStep(s32 se);
extern void GetWin_Init(void *pack, s32 lang);
extern void GetWin_Term(void);
extern void GetWin_Draw(void);
extern void GetWin_Open(void);
extern void GetWin_Close(void);
extern void GetWin_Next(void);
extern s32 GetWin_IsAnimating(void);
extern void GetWin_Setup(s32 kind, s32 value);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void Flash_Reset(MFlash *flash, s32 keepClips);
extern void Flash_SetOffset(MFlash *flash, s32 x, s32 y);
extern void Flash_SetFlag(MFlash *flash, u32 mask, u8 on);
# 57 "include/menu/menu_k.h"
typedef struct BrkCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} BrkCell;



extern void ChrGrid_Build(s32 *outCount, BrkCell *out, s32 *inCount, BrkCell *in, s32 *customCount, BrkCell *custom);
# 80 "include/menu/menu_k.h"
typedef struct BrkEntrant {
               u16 flags;
               u16 unk2;
               s32 chara;
               s32 costume;
               s32 player;
               s32 pos;
               f32 health;
               u16 item[8];
} BrkEntrant;
# 101 "include/menu/menu_k.h"
typedef struct TourMatch {
               u16 flags;
               u16 ent[2];
               u16 next;
               u16 pos;
               u16 vsAnim;
               u16 view;
               u16 winAnim;
} TourMatch;
# 120 "include/menu/menu_k.h"
typedef struct TourEntrants {
    BrkEntrant e[17];
} TourEntrants;

typedef struct TourMatches {
    TourMatch m[16];
} TourMatches;

typedef struct TourProgress2 {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                u8 unk1C[0x64];
                s32 entry;
                s32 tour;
                s32 level;
                s32 entryNum;
                s32 round;
                s32 match;
                TourEntrants ents;
                TourMatches matches;
} TourProgress2;
# 172 "include/menu/menu_k.h"
typedef struct BracketReward {
               s32 kind;
               s32 value;
} BracketReward;

typedef struct Bracket {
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
                 BrkCell * __ptr32 __uptr grid;
                 s32 gridOutCount;
                 BrkCell gridBuf[165];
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
                 TourEntrants ents;
                 TourMatches matches;
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 void * __ptr32 __uptr cpu;
                 void * __ptr32 __uptr prize;
                 BracketReward reward[8];
                 s32 rewardCount;
                 s32 rewardIdx;
} Bracket;
# 251 "include/menu/menu_k.h"
extern Bracket * __ptr32 __uptr gBracket;


extern s32 Bracket_GetPosX(s32 pos);
extern s32 Bracket_GetPosY(s32 pos);
extern void Bracket_InitMatches(Bracket *b);
extern void Bracket_FillEntrants(Bracket *b);
extern void Bracket_ShuffleEntrants(Bracket *b);
extern void Bracket_SetChipTex(Bracket *b);
extern void Bracket_PlayCpuMatches(Bracket *b);
extern void Bracket_NextMatch(Bracket *b);
extern void Bracket_ApplyResult(Bracket *b);
extern void Bracket_StartVs(Bracket *b);
extern void Bracket_StartWin(Bracket *b);
extern void Bracket_UpdateImages(Bracket *b);
extern void Bracket_LoadImages(Bracket *b);
extern void Bracket_SetupBattle(Bracket *b);
extern void Bracket_GivePrizes(Bracket *b, s32 second);

void Bracket_OnSaveDone(void);
void Bracket_Init(void);
void Bracket_Term(void);
void Bracket_Draw(void);
void Bracket_Update(void);
void Bracket_Input(s32 *result);
s32 Bracket_Run(void);
void Bracket_SetTalker(Bracket *b, s32 line);
void Bracket_UpdateSeq(Bracket *b);
void Bracket_SetupDraw(Bracket *b);
void Bracket_Load(Bracket *b);



typedef struct TourBg {
               u32 * __ptr32 __uptr res;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[11];
               s32 kind;
               f32 scroll;
} TourBg;

extern TourBg * __ptr32 __uptr gTourBg;

void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex);
void TourBg_Term(void);
void TourBg_Draw(void);
# 3 "/src/src/menu/menu_k_d.c" 2






TourBg * __ptr32 __uptr gTourBg = 0;
# 19 "/src/src/menu/menu_k_d.c"
void TourBg_Init(void *file, u32 kind, u8 * __ptr32 __uptr *tex) {
    MTexRes * __ptr32 __uptr res = 0;

    gTourBg = Heap_Alloc(sizeof(TourBg), 0x20, 0, 2);
    memset(gTourBg, 0, sizeof(TourBg));
    gTourBg->res = Sprite_Unpack(file, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourBg->res) + ((((u32 * __ptr32 __uptr )(gTourBg->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTourBg->bg = res;
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTourBg->res) + ((((u32 * __ptr32 __uptr )(gTourBg->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    switch (kind) {
    case 0:
    case 2:
    case 4:
        gTourBg->tex[0] = ((res)->tex + (0) * 0x40);
        gTourBg->tex[2] = ((res)->tex + (1) * 0x40);
        gTourBg->tex[1] = ((res)->tex + (2) * 0x40);
        break;
    case 1:
        gTourBg->tex[0] = ((res)->tex + (0) * 0x40);
        gTourBg->tex[4] = ((res)->tex + (1) * 0x40);
        gTourBg->tex[3] = ((res)->tex + (2) * 0x40);
        gTourBg->tex[2] = ((res)->tex + (3) * 0x40);
        gTourBg->tex[1] = ((res)->tex + (4) * 0x40);
        gTourBg->tex[6] = ((res)->tex + (5) * 0x40);
        gTourBg->tex[5] = ((res)->tex + (6) * 0x40);
        break;
    case 3:
        gTourBg->tex[0] = ((res)->tex + (0) * 0x40);
        gTourBg->tex[1] = ((res)->tex + (1) * 0x40);
        gTourBg->tex[2] = ((res)->tex + (2) * 0x40);
        break;
    }
    if (tex != 0) {
        switch (kind) {
        case 1:
            gTourBg->tex[7] = tex[0];
            gTourBg->tex[8] = tex[1];
            gTourBg->tex[9] = tex[2];
            break;
        case 0:
            gTourBg->tex[3] = tex[0];
            gTourBg->tex[4] = tex[1];
            gTourBg->tex[5] = tex[2];
            break;
        case 2:
            gTourBg->tex[3] = tex[0];
            gTourBg->tex[4] = tex[1];
            gTourBg->tex[5] = tex[2];
            break;
        case 3:
            gTourBg->tex[3] = tex[0];
            gTourBg->tex[4] = tex[1];
            gTourBg->tex[5] = tex[2];
            break;
        case 4:
            gTourBg->tex[3] = tex[0];
            gTourBg->tex[4] = tex[1];
            gTourBg->tex[5] = tex[2];
            break;
        }
    }
    Flash_Create(&gTourBg->flash[0], ((u8 * __ptr32 __uptr )(gTourBg->res) + ((((u32 * __ptr32 __uptr )(gTourBg->res))[3] >> 2) << 2)), gTourBg->tex);
    Flash_Play(&gTourBg->flash[0], 1);
    gTourBg->kind = kind;
}


void TourBg_Term(void) {
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Destroy(&gTourBg->flash[i]);
    }
    if (gTourBg->res != 0) {
        Heap_Free(gTourBg->res);
        gTourBg->res = 0;
    }
    if (gTourBg != 0) {
        Heap_Free(gTourBg);
        gTourBg = 0;
    }
}


void TourBg_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    MFlash * __ptr32 __uptr flash;
    s32 i;

    for (i = 0; i < 1; i++) {
        Flash_Advance(&gTourBg->flash[i]);
    }
    Sprite_DrawPicture(gTourBg->bg, 0, 0, 0x80);
    flash = &gTourBg->flash[0];
    uv.y1 = 0x100;
    uv.x1 = 0x200;
    uv.y0 = 0;
    uv.x0 = 0;
    Flash_FindLabel(flash, 0, "mc_bg_move_obj_kumo", &ref);
    switch (gTourBg->kind) {
    case 0:
        FlashAnim_Scroll(flash, &ref, &uv, &gTourBg->scroll, 0, (-0x91a2b3p-26f), 0x0p0f);
        break;
    case 2:
        FlashAnim_Scroll(flash, &ref, &uv, &gTourBg->scroll, 0, (-0xaec33ep-26f), 0x0p0f);
        break;
    case 4:
        FlashAnim_Scroll(flash, &ref, &uv, &gTourBg->scroll, 0, 0x9ee009p-26f, 0x0p0f);
        break;
    }
    Flash_Draw(&gTourBg->flash[0]);
}
