# 1 "/src/src/menu/menu_s_d.c"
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
# 1 "/src/src/menu/menu_s_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/menu/menu_s_d.c" 2
# 1 "include/menu/menu_t.h" 1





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
# 7 "include/menu/menu_t.h" 2

extern s32 Snd_PlaySe(u32 mask, s32 id);
# 33 "include/menu/menu_t.h"
extern s32 Port_Rand(void);
extern void *memcpy(void *dst, const void *src, u32 n);
extern void Bgm_Stop(void);
extern void StreamSe_Stop(s32 se);



typedef struct TProgress {
                u8 unk0[0x674];
                s32 turn;
} TProgress;



typedef struct TSave {
                u8 unk0[0x20C];
                s32 unk20C;
} TSave;

extern TSave * __ptr32 __uptr gSaveData;
# 61 "include/menu/menu_t.h"
typedef struct SimTrainTbl {
               s32 weight[3][6];
               s32 hp[6];
               s32 atkMin[6];
               s32 atkMax[6];
               s32 defMin[6];
               s32 defMax[6];
} SimTrainTbl;

typedef struct TSimDay {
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
                u8 unk5A4[0x5B8];
                SimTrainTbl * __ptr32 __uptr train;
                void * __ptr32 __uptr level;
                s32 event;
                s32 seq;
                s32 seqTimer;
                s32 lastEvent;
                s32 repeat;
                s32 faceA;
                s32 faceB;
                s32 rank[3];
                s32 answer;
} TSimDay;
# 119 "include/menu/menu_t.h"
typedef struct TSimTrain {
               s32 param;
               s32 seconds;
               s32 points;
               s32 gain;
               s32 loss;
               s32 turn;
} TSimTrain;

extern TSimTrain gSimTrain0[5];


extern void SimDay_AddChange(s32 stat, s32 amount);
extern s32 SimDay_GetStat(s32 stat, s32 preview);
extern void SimDay_GiveItem(void);
extern void SimDay_PlayBgm(void);
extern void SimDay_Cmd(s32 cmd);





extern s32 gSimCardShown[10];
extern s32 gSimCardOrder[10];
extern s32 gSimCardNext;
extern s32 gSimCardRank;
extern u8 gSimCardPicked;
extern u8 gSimCardWrong;





extern s32 gSimTrainOutcome0;
extern s32 gSimTrainOutcome1;
extern s32 gSimTrainOutcome2;

s32 SimEv00_Roll(TSimDay *day);
s32 SimEv00(TSimDay *day);
s32 SimEv01_Roll(TSimDay *day);
s32 SimEv01(TSimDay *day);
s32 SimEv02_Roll(TSimDay *day);
s32 SimEv02(TSimDay *day);
s32 SimEv03(TSimDay *day);
s32 SimEv04(TSimDay *day);
s32 SimEv05(TSimDay *day);
s32 SimEv06(TSimDay *day);
s32 SimEv07(TSimDay *day);
s32 SimEv08(TSimDay *day);
s32 SimEv09(TSimDay *day);
s32 SimEv10(TSimDay *day);
s32 SimEv11(TSimDay *day);
s32 SimEv12(TSimDay *day);
s32 SimEv13(TSimDay *day);
s32 SimEv14(TSimDay *day);
s32 SimEv15(TSimDay *day);
s32 SimEv16(TSimDay *day);
s32 SimEv17(TSimDay *day);
s32 SimEv18(TSimDay *day);
s32 SimEv19(TSimDay *day);
s32 SimEv20(TSimDay *day);
s32 SimEv21(TSimDay *day);
s32 SimEv22(TSimDay *day);
s32 SimEv23(TSimDay *day);
s32 SimEv24(TSimDay *day);
s32 SimEv25(TSimDay *day);
s32 SimEv26(TSimDay *day);
s32 SimEv27(TSimDay *day);
void SimEv28_SelectCard(TSimDay *day);
void SimEv28_UnselectCard(TSimDay *day);
s32 SimEv28_MoveCursor(TSimDay *day, s32 dir);
void SimEv28_Deal(s32 n);
s32 SimEv28(TSimDay *day);
s32 SimEv29(TSimDay *day);
s32 SimEv30(TSimDay *day);
# 3 "/src/src/menu/menu_s_d.c" 2
# 17 "/src/src/menu/menu_s_d.c"
s32 SimEv00_Roll(TSimDay *day) {
    s32 r = Rand_Range(101);
    s32 sum;
    s32 i;

    if (day->flags & 0x1000) {
        return 5;
    }
    if (day->flags & 0x800) {
        return 0;
    }
    sum = 0;
    for (i = 0; i < 6; i++) {
        sum += day->train[0].weight[day->repeat][i];
        if (r < sum) {
            return i;
        }
    }
    return 5;
}


s32 SimEv00(TSimDay *day) {
    s32 atk[2];
    s32 def[2];
    s32 hp;

    switch (day->seq) {
    case 0:
        gSimTrainOutcome0 = SimEv00_Roll(day);
        day->faceA = 1;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x59;
        if (Rand_Range(2)) {
            Snd_PlaySe(2, 0x15);
        } else {
            Snd_PlaySe(2, 0x16);
        }
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 2:
        day->msgLine = gSimTrainOutcome0 + 0x5A;
        atk[0] = day->train[0].atkMin[gSimTrainOutcome0];
        atk[1] = day->train[0].atkMax[gSimTrainOutcome0];
        def[0] = day->train[0].defMin[gSimTrainOutcome0];
        def[1] = day->train[0].defMax[gSimTrainOutcome0];
        hp = day->train[0].hp[gSimTrainOutcome0];
        if (atk[0] == atk[1]) {
            SimDay_AddChange(0, atk[0]);
        } else {
            ({ __auto_type __r2l1 = (Rand_Range(atk[1] - atk[0] + 1) + atk[0]); SimDay_AddChange(0, __r2l1); });
        }
        if (def[0] == def[1]) {
            SimDay_AddChange(1, def[0]);
        } else {
            ({ __auto_type __r2l2 = (Rand_Range(def[1] - def[0] + 1) + def[0]); SimDay_AddChange(1, __r2l2); });
        }
        SimDay_AddChange(2, hp);
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv01_Roll(TSimDay *day) {
    s32 r = Rand_Range(101);
    s32 sum;
    s32 i;

    if (day->flags & 0x1000) {
        return 5;
    }
    if (day->flags & 0x800) {
        return 0;
    }
    sum = 0;
    for (i = 0; i < 6; i++) {
        sum += day->train[1].weight[day->repeat][i];
        if (r < sum) {
            return i;
        }
    }
    return 5;
}


s32 SimEv01(TSimDay *day) {
    s32 atk[2];
    s32 def[2];
    s32 hp;

    switch (day->seq) {
    case 0:
        gSimTrainOutcome1 = SimEv01_Roll(day);
        day->faceA = 2;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x59;
        if (Rand_Range(2)) {
            Snd_PlaySe(2, 0x15);
        } else {
            Snd_PlaySe(2, 0x16);
        }
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 2:
        day->msgLine = gSimTrainOutcome1 + 0x5A;
        atk[0] = day->train[1].atkMin[gSimTrainOutcome1];
        atk[1] = day->train[1].atkMax[gSimTrainOutcome1];
        def[0] = day->train[1].defMin[gSimTrainOutcome1];
        def[1] = day->train[1].defMax[gSimTrainOutcome1];
        hp = day->train[1].hp[gSimTrainOutcome1];
        if (atk[0] == atk[1]) {
            SimDay_AddChange(0, atk[0]);
        } else {
            ({ __auto_type __r2l3 = (Rand_Range(atk[1] - atk[0] + 1) + atk[0]); SimDay_AddChange(0, __r2l3); });
        }
        if (def[0] == def[1]) {
            SimDay_AddChange(1, def[0]);
        } else {
            ({ __auto_type __r2l4 = (Rand_Range(def[1] - def[0] + 1) + def[0]); SimDay_AddChange(1, __r2l4); });
        }
        SimDay_AddChange(2, hp);
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv02_Roll(TSimDay *day) {
    s32 r = Rand_Range(101);
    s32 sum;
    s32 i;

    if (day->flags & 0x1000) {
        return 5;
    }
    if (day->flags & 0x800) {
        return 0;
    }
    sum = 0;
    for (i = 0; i < 6; i++) {
        sum += day->train[2].weight[day->repeat][i];
        if (r < sum) {
            return i;
        }
    }
    return 5;
}


s32 SimEv02(TSimDay *day) {
    s32 atk[2];
    s32 def[2];
    s32 hp;

    switch (day->seq) {
    case 0:
        gSimTrainOutcome2 = SimEv02_Roll(day);
        day->faceA = 3;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x59;
        if (Rand_Range(2)) {
            Snd_PlaySe(2, 0x15);
        } else {
            Snd_PlaySe(2, 0x16);
        }
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 2:
        day->msgLine = gSimTrainOutcome2 + 0x5A;
        atk[0] = day->train[2].atkMin[gSimTrainOutcome2];
        atk[1] = day->train[2].atkMax[gSimTrainOutcome2];
        def[0] = day->train[2].defMin[gSimTrainOutcome2];
        def[1] = day->train[2].defMax[gSimTrainOutcome2];
        hp = day->train[2].hp[gSimTrainOutcome2];
        if (atk[0] == atk[1]) {
            SimDay_AddChange(0, atk[0]);
        } else {
            ({ __auto_type __r2l5 = (Rand_Range(atk[1] - atk[0] + 1) + atk[0]); SimDay_AddChange(0, __r2l5); });
        }
        if (def[0] == def[1]) {
            SimDay_AddChange(1, def[0]);
        } else {
            ({ __auto_type __r2l6 = (Rand_Range(def[1] - def[0] + 1) + def[0]); SimDay_AddChange(1, __r2l6); });
        }
        SimDay_AddChange(2, hp);
        SimDay_Cmd(0x1A);
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}
# 267 "/src/src/menu/menu_s_d.c"
s32 SimEv03(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 10;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        Snd_PlaySe(2, 0x18);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 2:
        if (++day->seqTimer > 60) {
            day->msgLine = 0x60;
            ({ __auto_type __r2l7 = (SimDay_GetStat(2, 0) / 2 + 5); SimDay_AddChange(2, __r2l7); });
            SimDay_Cmd(26);
            day->flags |= 0x80;
            day->seqTimer = 0;
            day->seq++;
        }
        break;
    case 3:
        day->msgLine = 0x63;
        ({ __auto_type __r2l8 = (~Rand_Range(1)); SimDay_AddChange(0, __r2l8); });
        ({ __auto_type __r2l9 = (~Rand_Range(1)); SimDay_AddChange(1, __r2l9); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 4:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv04(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 10;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x61;
        ({ __auto_type __r2l10 = (100 - SimDay_GetStat(2, 0)); SimDay_AddChange(2, __r2l10); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv05(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = 0x64;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = 0x63;
        ({ __auto_type __r2l11 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l11); });
        ({ __auto_type __r2l12 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l12); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 4:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv06(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->faceA = Rand_Range(12);
        day->faceB = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x65;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x66;
        ({ __auto_type __r2l13 = (Rand_Range(((TProgress * __ptr32 __uptr )gProgress)->turn) * 100 + 100); SimDay_AddChange(3, __r2l13); });
        SimDay_Cmd(26);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->seq++;
        day->seqTimer = 0;
        day->flags |= 0x80;
        break;
    case 7:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = 0x63;
        ({ __auto_type __r2l14 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l14); });
        ({ __auto_type __r2l15 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l15); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 9:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv07(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->faceA = Rand_Range(12);
        day->faceB = 10;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x67;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        SimDay_Cmd(17);
        day->msgLine = 0x68;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            SimDay_Cmd(7);
            day->seq = 8;
            day->seqTimer = 0;
        }
        break;
    case 7:
        SimDay_Cmd(7);
        SimDay_GiveItem();
        day->msgLine = 0x69;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = 0x63;
        ({ __auto_type __r2l16 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l16); });
        ({ __auto_type __r2l17 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l17); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 9:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv08(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        day->faceB = 7;
        day->faceA = 0;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        SimDay_Cmd(6);
        day->msgLine = 0x6A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        day->msgLine = 0x6B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        ({ __auto_type __r2l18 = (SimDay_GetStat(2, 0) / 5); SimDay_AddChange(2, __r2l18); });
        SimDay_Cmd(26);
        day->msgLine = 0x6C;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x6E;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = 0x63;
        ({ __auto_type __r2l19 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l19); });
        ({ __auto_type __r2l20 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l20); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 9:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv09(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        day->faceB = 7;
        day->faceA = 0;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        SimDay_Cmd(6);
        day->msgLine = 0x6A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        day->msgLine = 0x6B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        ({ __auto_type __r2l21 = (SimDay_GetStat(2, 0) / 5); SimDay_AddChange(2, __r2l21); });
        SimDay_Cmd(26);
        day->msgLine = 0x6C;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        ({ __auto_type __r2l22 = (Rand_Range(5) + 1); SimDay_AddChange(0, __r2l22); });
        SimDay_Cmd(26);
        day->msgLine = 0x6D;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0x6E;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv10(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        day->faceB = 7;
        day->faceA = 0;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        SimDay_Cmd(6);
        day->msgLine = 0x6A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        day->msgLine = 0x6B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        ({ __auto_type __r2l23 = (SimDay_GetStat(2, 0) / 5); SimDay_AddChange(2, __r2l23); });
        SimDay_Cmd(26);
        day->msgLine = 0x6C;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        ({ __auto_type __r2l24 = (Rand_Range(5) + 1); SimDay_AddChange(1, __r2l24); });
        SimDay_Cmd(26);
        day->msgLine = 0x6D;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0x6E;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv11(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        day->faceB = 7;
        day->faceA = 0;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        SimDay_Cmd(6);
        day->msgLine = 0x6A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        day->msgLine = 0x6B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        ({ __auto_type __r2l25 = (SimDay_GetStat(2, 0) / 5); SimDay_AddChange(2, __r2l25); });
        SimDay_Cmd(26);
        day->msgLine = 0x6C;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        ({ __auto_type __r2l26 = (Rand_Range(5) + 1); SimDay_AddChange(0, __r2l26); });
        ({ __auto_type __r2l27 = (Rand_Range(5) + 1); SimDay_AddChange(1, __r2l27); });
        SimDay_Cmd(26);
        day->msgLine = 0x6D;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0x6E;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv12(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->faceA = 0;
        day->faceB = 7;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x6A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x6F;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x70;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0x71;
        ({ __auto_type __r2l28 = (-(SimDay_GetStat(2, 0) * (s32)(Rand_Range(16) + 5) / 100)); SimDay_AddChange(2, __r2l28); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 8:
        day->msgLine = 0x66;
        ({ __auto_type __r2l29 = (Rand_Range(4001) + 1000); SimDay_AddChange(3, __r2l29); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 9:
        day->msgLine = 0x72;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x63;
        ({ __auto_type __r2l30 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l30); });
        ({ __auto_type __r2l31 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l31); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 12:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv13(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 4;
        day->faceB = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x73;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x74;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x75;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 14;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 10000) {
            day->seq = 13;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x76;
        SimDay_AddChange(3, -10000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        Snd_PlaySe(2, 0x1D);
        day->msgLine = 0x78;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        Snd_PlaySe(2, 0x22);
        day->msgLine = 0x79;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0x7A;
        day->flags |= 0x80;
        day->seq = 15;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0x77;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        day->msgLine = 0x63;
        ({ __auto_type __r2l32 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l32); });
        ({ __auto_type __r2l33 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l33); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 17:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv14(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 4;
        day->faceB = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x73;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x74;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x75;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 15;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 10000) {
            day->seq = 14;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x76;
        SimDay_AddChange(3, -10000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        Snd_PlaySe(2, 0x1D);
        day->msgLine = 0x78;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x81;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0x66;
        SimDay_AddChange(3, 30000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 13:
        day->msgLine = 0x7D;
        day->flags |= 0x80;
        day->seq = 16;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x77;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 17:
        day->msgLine = 0x63;
        ({ __auto_type __r2l34 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l34); });
        ({ __auto_type __r2l35 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l35); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 18:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv15(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 4;
        day->faceB = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x73;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x74;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x75;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 15;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 10000) {
            day->seq = 14;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x76;
        SimDay_AddChange(3, -10000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        Snd_PlaySe(2, 0x1D);
        day->msgLine = 0x78;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x7E;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0x7F;
        SimDay_AddChange(0, 5);
        SimDay_AddChange(1, 5);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 13:
        day->msgLine = 0x7D;
        day->flags |= 0x80;
        day->seq = 18;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x77;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 17:
        day->msgLine = 0x63;
        ({ __auto_type __r2l36 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l36); });
        ({ __auto_type __r2l37 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l37); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 18:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv16(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 4;
        day->faceB = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x73;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x74;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x75;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 18;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 10000) {
            day->seq = 17;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x76;
        SimDay_AddChange(3, -10000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        Snd_PlaySe(2, 0x1D);
        day->msgLine = 0x78;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x80;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        SimDay_Cmd(17);
        day->msgLine = 0x68;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 13:
        if (day->answer == 0) {
            day->seq = 16;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 14:
        SimDay_GiveItem();
        day->msgLine = 0x69;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
    case 16:
        day->msgLine = 0x7D;
        day->flags |= 0x80;
        day->seq = 19;
        day->seqTimer = 0;
        break;
    case 17:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 18:
        day->msgLine = 0x77;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 19:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 20:
        day->msgLine = 0x63;
        ({ __auto_type __r2l38 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l38); });
        ({ __auto_type __r2l39 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l39); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 21:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv17(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 4;
        day->faceB = 6;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x73;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x74;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x75;
        SimDay_Cmd(17);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = -1;
        if (day->answer == 0) {
            day->seq = 15;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 10000) {
            day->seq = 14;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x76;
        SimDay_AddChange(3, -10000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        Snd_PlaySe(2, 0x1D);
        day->msgLine = 0x78;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x7B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        gSaveData->unk20C++;
        day->msgLine = 0x7C;
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 13:
        day->msgLine = 0x7D;
        day->flags |= 0x80;
        day->seq = 16;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x77;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 16:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 17:
        day->msgLine = 0x63;
        ({ __auto_type __r2l40 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l40); });
        ({ __auto_type __r2l41 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l41); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 18:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv18(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 5;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x82;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x83;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        ({ __auto_type __r2l42 = (100 - SimDay_GetStat(2, 0)); SimDay_AddChange(2, __r2l42); });
        SimDay_Cmd(26);
        day->msgLine = 0x84;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        day->msgLine = 0x85;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv19(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 5;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x82;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x86;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x66;
        SimDay_AddChange(3, 300);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 7:
        day->msgLine = 0x85;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x63;
        ({ __auto_type __r2l43 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l43); });
        ({ __auto_type __r2l44 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l44); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv20(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 5;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x82;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x87;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x66;
        SimDay_AddChange(3, 300);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 7:
        day->msgLine = 0x85;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x63;
        ({ __auto_type __r2l45 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l45); });
        ({ __auto_type __r2l46 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l46); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv21(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 5;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x82;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x88;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x66;
        SimDay_AddChange(3, 300);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 7:
        day->msgLine = 0x85;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x63;
        ({ __auto_type __r2l47 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l47); });
        ({ __auto_type __r2l48 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l48); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv22(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 5;
        day->faceB = 5;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x82;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x89;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        day->msgLine = 0x66;
        SimDay_AddChange(3, 300);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 7:
        day->msgLine = 0x85;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 8:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x63;
        ({ __auto_type __r2l49 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l49); });
        ({ __auto_type __r2l50 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l50); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv23(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 6;
        day->faceB = 8;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x8A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x8B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        SimDay_Cmd(17);
        day->msgLine = 0x8C;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 13;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 20000) {
            day->seq = 12;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x8E;
        SimDay_AddChange(3, -20000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->flags = (day->flags & ~0x800) | 0x1000;
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x8F;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x90;
        day->flags |= 0x80;
        day->seq = 14;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0x8D;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x63;
        ({ __auto_type __r2l51 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l51); });
        ({ __auto_type __r2l52 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l52); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 16:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv24(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 6;
        day->faceB = 8;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x8A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x8B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        SimDay_Cmd(17);
        day->msgLine = 0x8C;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 13;
            day->seqTimer = 0;
        }
        break;
    case 8:
        if (SimDay_GetStat(3, 0) < 20000) {
            day->seq = 12;
            day->seqTimer = 0;
        } else {
            day->seq++;
            day->seqTimer = 0;
        }
        break;
    case 9:
        day->msgLine = 0x8E;
        SimDay_AddChange(3, -20000);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 10:
        day->flags = (day->flags & ~0x1000) | 0x800;
        Snd_PlaySe(2, 0x1F);
        day->msgLine = 0x91;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x90;
        day->flags |= 0x80;
        day->seq = 14;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0xD7;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0x8D;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x63;
        ({ __auto_type __r2l53 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l53); });
        ({ __auto_type __r2l54 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l54); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 16:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv25(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 1;
        day->faceB = 1;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x92;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x93;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        SimDay_Cmd(17);
        day->msgLine = 0x94;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 13;
            day->seqTimer = 0;
        }
        break;
    case 8:
        day->msgLine = 0x96;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x97;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = 0x98;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x99;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 12:
        day->msgLine = 0x9D;
        SimDay_AddChange(3, 500);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq = 14;
        break;
    case 13:
        day->msgLine = 0x95;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x63;
        ({ __auto_type __r2l55 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l55); });
        ({ __auto_type __r2l56 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l56); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 16:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv26(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 1;
        day->faceB = 1;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x92;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x93;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        SimDay_Cmd(17);
        day->msgLine = 0x94;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 12;
            day->seqTimer = 0;
        }
        break;
    case 8:
        day->msgLine = 0x96;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x97;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = 0x9A;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x9D;
        ({ __auto_type __r2l57 = (-(SimDay_GetStat(2, 0) / 2)); SimDay_AddChange(2, __r2l57); });
        SimDay_AddChange(3, 500);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq = 13;
        break;
    case 12:
        day->msgLine = 0x95;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = 0x63;
        ({ __auto_type __r2l58 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l58); });
        ({ __auto_type __r2l59 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l59); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 15:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}


s32 SimEv27(TSimDay *day) {
    switch (day->seq) {
    case 0:
        day->faceA = 11;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 1:
        day->msgLine = 0x62;
        Snd_PlaySe(2, 0x17);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 2:
        day->msgLine = -1;
        SimDay_Cmd(25);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 3:
        day->msgLine = -1;
        day->faceA = 1;
        day->faceB = 1;
        SimDay_Cmd(5);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 4:
        SimDay_Cmd(6);
        day->msgLine = 0x92;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 5:
        day->msgLine = 0x93;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 6:
        SimDay_Cmd(17);
        day->msgLine = 0x94;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 7:
        if (day->answer != 0) {
            day->seq++;
            day->seqTimer = 0;
        } else {
            day->seq = 13;
            day->seqTimer = 0;
        }
        break;
    case 8:
        day->msgLine = 0x96;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 9:
        day->msgLine = 0x97;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 10:
        day->msgLine = 0x9B;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 11:
        day->msgLine = 0x9C;
        SimDay_AddChange(0, 15);
        SimDay_AddChange(1, 15);
        ({ __auto_type __r2l60 = (-(SimDay_GetStat(2, 0) / 2)); SimDay_AddChange(2, __r2l60); });
        SimDay_AddChange(3, 700);
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 12:
        day->msgLine = 0x9D;
        day->flags |= 0x80;
        day->seq = 16;
        day->seqTimer = 0;
        break;
    case 13:
        day->msgLine = 0x95;
        day->flags |= 0x80;
        day->seq++;
        day->seqTimer = 0;
        break;
    case 14:
        day->msgLine = -1;
        SimDay_Cmd(7);
        day->seq++;
        day->seqTimer = 0;
        break;
    case 15:
        day->msgLine = 0x63;
        ({ __auto_type __r2l61 = (-Rand_Range(3)); SimDay_AddChange(0, __r2l61); });
        ({ __auto_type __r2l62 = (-Rand_Range(3)); SimDay_AddChange(1, __r2l62); });
        SimDay_Cmd(26);
        day->flags |= 0x80;
        day->seqTimer = 0;
        day->seq++;
        break;
    case 16:
        day->msgLine = -1;
        return 1;
    }
    return 0;
}
