static int guidePage[4]={-1,-1,-1,-1};extern int DFGuide(void);
# 1 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c"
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
# 1 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
# 1 "include/battle/hud_0.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_0.h" 2
# 21 "include/battle/hud_0.h"
typedef struct BtlMenu BtlMenu;


typedef struct BtlMenuEvent {
               BtlMenu * __ptr32 __uptr menu;
               s32 id;
               s32 arg;
               s32 first;
               s32 selected;
} BtlMenuEvent;

typedef s32 (* __ptr32 __uptr BtlMenuFunc)(BtlMenuEvent *ev);


enum {
    BTL_MENU_ITEM_VALUE = 0,
    BTL_MENU_ITEM_RESULT = 1,
    BTL_MENU_ITEM_BACK = 2,
    BTL_MENU_ITEM_SKILLS = 3,
    BTL_MENU_ITEM_CONTROLS = 4
};


enum {
    BTL_MENU_MODE_TOGGLE = 0,
    BTL_MENU_MODE_RADIO = 1,
    BTL_MENU_MODE_SINGLE = 2
};


enum {
    BTL_MENU_STATE_OPEN = 0,
    BTL_MENU_STATE_OPENING = 1,
    BTL_MENU_STATE_CLOSE = 2,
    BTL_MENU_STATE_CLOSING = 3,
    BTL_MENU_STATE_ACTIVE = 4
};

typedef struct BtlMenuItem {
               s16 text[2];
               s32 id;
               BtlMenu * __ptr32 __uptr sub;
               BtlMenuFunc func;
               s32 arg;
               s32 type;
               s32 value;
               s32 disabled;
               s32 active;
               s32 called;
               s32 selected;
               s32 picked;
} BtlMenuItem;

struct BtlMenu {
               BtlMenuItem * __ptr32 __uptr items;
               s32 count;
               f32 scale;
               s16 padX;
               s16 padY;
               s32 mode;
               s32 open;
               s32 cursor;
               s32 state;
               f32 w;
               f32 h;
               f32 dw;
               f32 dh;
               s32 frame;
};


typedef struct BtlMenuTex {
               u8 unk0[0x20];
               s32 tbpOfs;
               s32 cbpOfs;
               u8 unk28[8];
               u64 tex0;
               u8 unk38[8];
} BtlMenuTex;


typedef struct BtlMenuTexFile {
               u8 unk0[0x10];
               BtlMenuTex * __ptr32 __uptr ent;
} BtlMenuTexFile;


typedef struct BtlMenuList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlMenuList;


typedef struct BtlMenuWork {
               BtlMenuTexFile * __ptr32 __uptr tex;
               s32 skillList;
               s32 active;
               s32 pad;
               s32 padType;
               BtlMenu * __ptr32 __uptr top;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlMenuList list[2];
} BtlMenuWork;


void BtlGame_Draw(void);
s32 BtlGame_IsFighting(void);
s32 BtlGame_IsReplay(void);
BtlMenu *PauseMenu_GetMenu(s32 which);
s32 PauseMenu_ConfirmFunc(BtlMenuEvent *ev);
s32 PauseMenu_SkillListFunc(BtlMenuEvent *ev);
s32 PauseMenu_CpuLevelFunc(BtlMenuEvent *ev);
void PauseMenu_Reset(void);
void PauseMenu_Init(void);
void PauseMenu_Term(void);
s32 PauseMenu_Update(s32 pad, s32 which);
void PauseMenu_Draw(void);


void BtlMenu_BeginDraw(u64 * __ptr32 __uptr *pkt);
void BtlMenu_EndDraw(u64 * __ptr32 __uptr *pkt);
void BtlMenu_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 tex, s32 clut);
void BtlMenu_PutMirrored(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, u32 color, s32 tex, s32 clut, s32 halves);
u64 BtlMenu_GetTex0(s32 tex, s32 clut);
void BtlMenu_UploadTex(void);
s32 BtlMenu_GetDefaultPadType(void);
s32 BtlMenu_IsSkillList(BtlMenu *menu);
s32 BtlMenu_IsControls(BtlMenu *menu);
u16 *BtlMenu_GetText(s32 n);
u16 *BtlMenu_GetItemText(s32 n);
u16 *BtlMenu_GetControlsText(s32 padType, s32 config);
BtlMenuItem *BtlMenu_FindItem(BtlMenu *menu, s32 id);
BtlMenu *BtlMenu_FindOwner(BtlMenu *menu, s32 id);
s32 BtlMenu_GetWidth(BtlMenu *menu);
s32 BtlMenu_GetHeight(BtlMenu *menu);
s32 BtlMenu_HasOpenSub(BtlMenu *menu);
void BtlMenu_DrawPart(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 w, s32 h, s32 tex, s32 part, s32 centered);
void BtlMenu_DrawFrame(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 kind);
void BtlMenu_DrawPageBar(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 page);
void BtlMenu_DrawPageTab(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 page);
void BtlMenu_Draw(u64 * __ptr32 __uptr *pkt, BtlMenu *menu);
void BtlMenu_CallItem(BtlMenu *menu, s32 idx, s32 leaf);
void BtlMenu_FixCursor(BtlMenu *menu);
void BtlMenu_SetActive(void);
void BtlMenu_ClearActive(void);
void BtlMenu_Init(void);
void BtlMenu_Term(void);
void BtlMenu_DrawAll(void);
BtlMenuWork *BtlMenu_GetWork(void);
void BtlMenu_SetTop(BtlMenu *menu);
s32 BtlMenu_Update(s32 which, BtlMenu *parent, BtlMenu *menu, s32 pad);
s32 BtlMenu_GetValue(BtlMenu *menu, s32 id);
void BtlMenu_SetValue(BtlMenu *menu, s32 id, s32 value);
s32 BtlMenu_GetPicked(BtlMenu *menu, s32 id);
void BtlMenu_SetPicked(BtlMenu *menu, s32 id, s32 picked);
void BtlMenu_SetDisabled(BtlMenu *menu, s32 id, s32 disabled);
void BtlMenu_Reset(BtlMenu *menu);
BtlMenuItem *BtlMenu_FindResult(BtlMenu *top, BtlMenu *menu);
s32 BtlMenu_IsSubOpen(BtlMenu *menu, s32 id);
void BtlMenu_SetScript(u16 *text);
void BtlMenu_SetScript2(u16 *text);
u16 *BtlMenu_GetScript(void);
u16 *BtlMenu_GetScript2(void);
s32 BtlMenu_IsActive(void);


void BtlText_DrawControls(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1);
s32 BtlText_IsOnScreen(s32 x0, s32 y0, s32 x1, s32 y1);
void BtlText_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 part);
u64 BtlText_GetTex0(s32 part);
void BtlText_PutScissor(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1);
s32 BtlText_IsNewline(u16 c);
u16 *BtlText_NextLine(u16 *p);
# 3 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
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
# 4 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 5 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
# 36 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c"
extern BtlMenuWork * __ptr32 __uptr gBtlMenu;
extern void * __ptr32 __uptr gCommonRes;

extern void *memset(void *dst, s32 c, u32 n);
extern u64 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u64 *end);
extern void Gfx_PutDefaultEnv(u64 * __ptr32 __uptr *pkt);
extern void TexFile_UploadAll(BtlMenuTexFile *file, s32 tbp, s32 cbp);
extern void Res_RelocateOffsets(BtlMenuTexFile * __ptr32 __uptr *out, BtlMenuTexFile *base, BtlMenuTexFile *hdr);
extern s32 Battle_GetMode(void);
extern s32 Pad_GetLastStatus(s32 pad);
extern s32 Snd_PlaySe(u32 mask, s32 id);
extern s32 Font_GetCmdCount(void);
extern void Font_Flush(s32 first);
extern s32 Font_GetGlyphHeight(void);
extern s32 Font_GetWidth(u16 *str);
extern void Font_Print(u16 *str);
extern void Font_NewLine(void);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_PushCursor(void);
extern void Font_PopCursor(void);
extern void Font_SetHome(s32 x, s32 y);
extern void Font_SetScale(f32 scale);
extern void Font_SetSpacing(s32 x, s32 y);
extern void Font_SetAlign(s32 align);
extern void Font_SetShadowMode(s32 mode);
extern void Font_SetShadowOffset(s32 x, s32 y);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetShadowColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void FontIcon_SetPadType(s32 type);
extern void FontIcon_ResetAnim(void);
extern void BtlText_DrawList(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
extern void BtlText_DrawScrollBar(u64 * __ptr32 __uptr *pkt, s32 unused, s32 x, s32 y0, s32 y1);
extern void BtlText_CountEntries(void);


# 1 "port/include/esencia_pause_view.h" 1






typedef struct EsenciaSkillPage {
    char category[160];
    char names[7][160];
    char details[5][160];
    int detailCount;
    unsigned disabled;
    int kind[7], cost[7];
    int x, y, width, count, selected, page, pages, scroll, total;
} EsenciaSkillPage;



void Port_EsenciaPausePublish(const char *rows,int count,unsigned disabled,int selected,int root);
void Port_EsenciaPauseClear(void);
void Port_EsenciaSkillPublish(const EsenciaSkillPage *page);
# 74 "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c" 2
extern char *getenv(const char *name);
extern s32 gPauseMenuWhich;
extern s32 Port_Setting(const char *name, s32 fallback);
extern void Font_PrintAsciiAt(s32 x, s32 y, char *text);
static s32 sEsenciaPauseSkin;
extern s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
extern s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
static void BtlText_EsenciaLine(char *out, const u16 *text) {
    extern int PortA11y_Utf8(char *, int, const u16 *);
    u16 buffer[160];
    s32 n = 0;
    while (*text && *text != '\n' && *text != '\r' && n + 1 < 160) {
        if (*text == '<') {
            const u16 * __ptr32 __uptr end = text + 1;
            while (*end && *end != '>' && *end != '\n' && *end != '\r') end++;
            if (*end == '>') {
                text = end + 1;
                continue;
            }
        }
        if (*text >= 0x2190 && *text <= 0x2193) {
            extern int Port_Setting(const char *, int);
            static const char * __ptr32 __uptr const labels[2][4] = {
                {"Left", "Up", "Right", "Down"}, {"Izq.", "Arriba", "Der.", "Abajo"}
            };
            const char * __ptr32 __uptr label = labels[Port_Setting("mod_language",1)==1][*text++ - 0x2190];
            while (*label && n + 1 < 160) buffer[n++] = (u8)*label++;
        } else {
            buffer[n++] = *text++;
        }
    }
    buffer[n] = 0;
    PortA11y_Utf8(out, 160, buffer);
}

static s32 BtlText_PublishEsencia(s32 x, s32 y, s32 width) {
    BtlMenuWork * __ptr32 __uptr work = BtlMenu_GetWork();
    BtlMenuList * __ptr32 __uptr list = &work->list[work->pad];
    u16 * __ptr32 __uptr script = BtlMenu_GetScript();
    EsenciaSkillPage view = {0};
    s32 page = -1, entry = -1;
    u16 * __ptr32 __uptr line;

    if (script == 0 || list->pages <= 0 || (u32)list->page >= 10) return 0;
    view.x = x; view.y = y; view.width = width;
    view.page = list->page; view.pages = list->pages;
    view.scroll = list->scroll[list->page]; view.total = list->count[list->page];
    view.selected = list->cursor[list->page] - view.scroll;
    if((unsigned)work->pad<4&&view.page==guidePage[work->pad]){
      static const char *tips[6][4]={
       {"Primer relevo","<PAD=\342\226\241> varias veces y <PAD=\342\226\263> para rematar.","Al conectar, mant\303\251n <PAD=\357\274\254\357\274\222> y pulsa <PAD=\342\226\241>.","El aliado entra con el primer golpe."},
       {"Continuar el combo","Suelta <PAD=\357\274\254\357\274\222> y sigue pulsando <PAD=\342\226\241>.","Ya controlas al aliado que entr\303\263.","Mant\303\251n el mismo objetivo."},
       {"Relevos en MAX","Tras el golpe de entrada, pulsa <PAD=\357\274\254\357\274\222> + <PAD=\342\226\241>.","Repite al conectar cada nuevo aliado.","Reserva <PAD=\342\226\263> para el remate final."},
       {"Remate MAX","Inicia en MAX y conserva 3000 de reserva.","Con 8 golpes y dos participantes,","pulsa <PAD=\342\226\263> durante el ataque b\303\241sico de <PAD=\342\226\241>."},
       {"Ataque conjunto","Hasta ocho aliados previos pueden apoyar.","Deben estar libres y tener un rayo compatible.","El rival debe seguir aturdido."},
       {"Cambio libre","Pulsa L3 dos veces en movimiento libre.","Sin otros botones y fuera del combo.","Pasas a otro aliado sin moverlo."}};
      __builtin_memcpy(view.category,"Tag Combos",11);
      view.count=view.total=6;view.scroll=0;view.selected=list->cursor[list->page];
      if((unsigned)view.selected>=6)view.selected=0;
      for(int i=0;i<6;i++)__builtin_strcpy(view.names[i],tips[i][0]);
      for(int k=0;k<3;k++)__builtin_strcpy(view.details[k],tips[view.selected][k+1]);
      view.detailCount=3;Port_EsenciaSkillPublish(&view);return 1;
    }
    for (line = script + 1; *line; line = BtlText_NextLine(line)) {
        u16 * __ptr32 __uptr p = line;
        s32 unlocked;
        if (!BtlText_CheckLineMask(&p, work->pad)) continue;
        unlocked = BtlText_CheckUnlock(&p);
        if (*p == '@') break;
        if (*p == '$') {
            page = p[1] - '0';
            entry = -1;
            if (page == view.page) BtlText_EsenciaLine(view.category, p + 2);
            continue;
        }
        if (page != view.page) continue;
        if ((*p == '#' || *p == '%') && entry == list->cursor[list->page] &&
            view.detailCount < 5) {
            extern int PortA11y_Utf8(char *, int, const u16 *);
            const u16 * __ptr32 __uptr start = p + (*p == '#' ? 1 : 2);
            u16 detail[160];
            s32 n = 0;
            while (start[n] && start[n] != '\n' && start[n] != '\r' && n+1 < 160) {
                detail[n] = start[n];
                n++;
            }
            detail[n]=0;
            if (*p == '%') BtlText_EsenciaLine(view.details[view.detailCount],detail);
            else PortA11y_Utf8(view.details[view.detailCount],160,detail);
            if (view.details[view.detailCount][0])
                view.detailCount++;
        }
        if (*p != '*') continue;
        entry++;
        if (entry < view.scroll || view.count >= 7) continue;
        if (!unlocked) view.disabled |= 1u << view.count;
        view.kind[view.count] = p[1] > '0' ? 3 : p[2] > '0' ? 2 : p[3] > '0' ? 1 : 0;
        view.cost[view.count] = (p[3] > '0' ? p[3] : p[2]) - '0';
        BtlText_EsenciaLine(view.names[view.count], p + 4);
        view.count++;
    }
    if (!view.category[0]) return 0;
    Port_EsenciaSkillPublish(&view);
    return 1;
}
extern s32 PortA11y_Utf8(char *out,s32 cap,const u16 *text);


static void BtlMenu_PauseFill(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, u32 color) {
    u64 * __ptr32 __uptr p = *pkt;
    if (x1 <= x0 || y1 <= y0) return;
    p[0] = 0x4400000000008001ull;
    p[1] = 0x5510;
    p[2] = 0x46;
    p[3] = 0x3F80000000000000ull | color;
    p[4] = ((u64)(x0+0x700)<<4) | ((u64)(y0+0x720)<<20) | 0xFFFFFFF000000000ull;
    p[5] = ((u64)(x1+0x700)<<4) | ((u64)(y1+0x720)<<20) | 0xFFFFFFF000000000ull;
    *pkt = p + 6;
}




void BtlMenu_BeginDraw(u64 * __ptr32 __uptr *pkt) {
    *pkt = Dma_BeginDirect();
    Gfx_PutDefaultEnv(pkt);
    (*pkt)[0] = 0x1000000000008002;
    (*pkt)[1] = 0xE;
    *pkt += 2;
    (*pkt)[0] = 0;
    (*pkt)[1] = 0x47;
    *pkt += 2;
    (*pkt)[0] = 0x1310000E0;
    (*pkt)[1] = 0x4E;
    *pkt += 2;
}


void BtlMenu_EndDraw(u64 * __ptr32 __uptr *pkt) {
    Dma_EndDirect(*pkt);
}




void BtlMenu_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 tex, s32 clut) {
    x0 += 0x700;
    y0 += 0x720;
    x1 += 0x700;
    y1 += 0x720;
    (*pkt)[0] = 0x8400000000008001;
    (*pkt)[1] = 0x535316F0;
    *pkt += 2;
    (*pkt)[0] = 0x156;
    (*pkt)[1] = 0;
    *pkt += 2;
    (*pkt)[0] = BtlMenu_GetTex0(tex, clut);
    (*pkt)[1] = (u64)color | 0x3F80000000000000;
    *pkt += 2;
    (*pkt)[0] = ((s64)u0 << 4) | ((s64)v0 << 20);
    (*pkt)[1] = ((s64)x0 << 4) | ((s64)y0 << 20) | 0xFFFFFFF000000000;
    *pkt += 2;
    (*pkt)[0] = ((s64)u1 << 4) | ((s64)v1 << 20);
    (*pkt)[1] = ((s64)x1 << 4) | ((s64)y1 << 20) | 0xFFFFFFF000000000;
    *pkt += 2;
}



void BtlMenu_PutMirrored(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, u32 color, s32 tex, s32 clut, s32 halves) {
    s32 hw = (x1 - x0) / 2;
    s32 hh = (y1 - y0) / 2;
    s32 cx = x0 + hw;
    s32 cy = y0 + hh;
    s32 w;
    s32 h;

    cx += 0x700;
    cy += 0x720;
    (*pkt)[0] = 0x4400000000008001;
    (*pkt)[1] = 0x16F0;
    *pkt += 2;
    (*pkt)[0] = 0x156;
    (*pkt)[1] = 0;
    *pkt += 2;
    (*pkt)[0] = BtlMenu_GetTex0(tex, clut);
    (*pkt)[1] = (u64)color | 0x3F80000000000000;
    *pkt += 2;
    if (halves == 1) {
        (*pkt)[0] = 0x4400000000008002;
        (*pkt)[1] = 0x5353;
        *pkt += 2;
        w = hw * 2;
        h = hh * 2;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx - hw) << 4) | ((s64)(cy - hh) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)(cy + hh) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx + hw) << 4) | ((s64)(cy - hh) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)(cy + hh) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
    } else {
        (*pkt)[0] = 0x4400000000008004;
        (*pkt)[1] = 0x5353;
        *pkt += 2;
        w = hw;
        h = hh;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx - w) << 4) | ((s64)(cy - h) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)cy << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx + w) << 4) | ((s64)(cy - h) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)cy << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx - w) << 4) | ((s64)(cy + h) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)cy << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = 0;
        (*pkt)[1] = ((s64)(cx + w) << 4) | ((s64)(cy + h) << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)w << 4) | ((s64)h << 20);
        (*pkt)[1] = ((s64)cx << 4) | ((s64)cy << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
    }
}


u64 BtlMenu_GetTex0(s32 tex, s32 clut) {
    BtlMenuTex * __ptr32 __uptr c = clut + gBtlMenu->tex->ent;
    BtlMenuTex * __ptr32 __uptr t = tex + gBtlMenu->tex->ent;
    s32 cbp = c->cbpOfs;
    s32 tbp = t->tbpOfs;
    u64 tex0 = t->tex0;

    tex0 |= (u64)(cbp + 0x2A00) << 37;
    tex0 |= tbp + 0x2A40;
    tex0 |= 0x400000000;
    return tex0;
}


void BtlMenu_UploadTex(void) {
    TexFile_UploadAll(gBtlMenu->tex, 0x2A40, 0x2A00);
}


s32 BtlMenu_GetDefaultPadType(void) {
    return 0;
}


s32 BtlMenu_IsSkillList(BtlMenu *menu) {
    return menu->items->type == BTL_MENU_ITEM_SKILLS;
}


s32 BtlMenu_IsControls(BtlMenu *menu) {
    return menu->items->type == BTL_MENU_ITEM_CONTROLS;
}


u16 *BtlMenu_GetText(s32 n) {
    u32 * __ptr32 __uptr file = *(u32 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x28);

    return (u16 * __ptr32 __uptr )(file + file[n] / 4);
}


u16 *BtlMenu_GetItemText(s32 n) {


    static const char from[] = "Return to Character Select";
    static const char to[] = "Back to Budokai Online";
    static u16 line[32];
    extern s32 gPortTboSpar;
    u16 * __ptr32 __uptr s = BtlMenu_GetText(n + 8);

    if (gPortTboSpar) {
        u16 * __ptr32 __uptr t = *s == 0xFEFF ? s + 1 : s;
        s32 i;

        for (i = 0; from[i] != 0 && t[i] == (u8)from[i]; i++) {
        }
        if (from[i] == 0 && t[i] == 0) {
            u16 * __ptr32 __uptr d = line;

            if (*s == 0xFEFF) {
                *d++ = 0xFEFF;
            }
            for (i = 0; to[i] != 0; i++) {
                d[i] = (u8)to[i];
            }
            d[i] = 0;
            return line;
        }
    }
    return s;



}


u16 *BtlMenu_GetControlsText(s32 padType, s32 config) {
    s32 base;

    if (padType == 0) {
        base = 0x26;
    } else if (padType == 1) {
        base = 0x4E;
    } else if (padType == 2) {
        base = 0x76;
    } else {
        base = 0x9E;
    }
    return BtlMenu_GetText(base + config);
}


BtlMenuItem *BtlMenu_FindItem(BtlMenu *menu, s32 id) {
    BtlMenuItem * __ptr32 __uptr found = 0;
    s32 i;

    for (i = 0; i < menu->count; i++) {
        if (id == menu->items[i].id) {
            found = &menu->items[i];
            break;
        }
        if (menu->items[i].sub != 0) {
            found = BtlMenu_FindItem(menu->items[i].sub, id);
            if (found != 0) {
                break;
            }
        }
    }
    return found;
}


BtlMenu *BtlMenu_FindOwner(BtlMenu *menu, s32 id) {
    BtlMenu * __ptr32 __uptr found = 0;
    s32 i;

    for (i = 0; i < menu->count; i++) {
        if (id == menu->items[i].id) {
            found = menu;
            break;
        }
        if (menu->items[i].sub != 0) {
            found = BtlMenu_FindOwner(menu->items[i].sub, id);
            if (found != 0) {
                break;
            }
        }
    }
    return found;
}



s32 BtlMenu_GetWidth(BtlMenu *menu) {
    s32 pad = gBtlMenu->pad;
    s32 w = 0;
    s32 i;

    if (menu == 0) {
        return 0;
    }
    if (BtlMenu_IsSkillList(menu)) {
        w = Font_GetGlyphHeight() * 20;
    } else if (BtlMenu_IsControls(menu)) {
        w = Font_GetGlyphHeight() * 22;
    } else {
        for (i = 0; i < menu->count; i++) {
            s32 n = Font_GetWidth(BtlMenu_GetItemText(menu->items[i].text[pad]));

            if (w < n) {
                w = n;
            }
        }
        if (w < 0x80) {
            w = 0x80;
        }
    }
    return (s32)(w * menu->scale) + menu->padX * 2;
}


s32 BtlMenu_GetHeight(BtlMenu *menu) {
    s32 h;

    if (menu == 0) {
        return 0;
    }
    if (BtlMenu_IsSkillList(menu)) {
        h = Font_GetGlyphHeight() * 18;
    } else if (BtlMenu_IsControls(menu)) {
        h = Font_GetGlyphHeight() * 15;
    } else {
        h = menu->count * 28;
    }
    return (s32)(h * menu->scale) + menu->padY * 2;
}


s32 BtlMenu_HasOpenSub(BtlMenu *menu) {
    s32 found = 0;
    s32 i;

    for (i = 0; i < menu->count; i++) {
        if (menu->items[i].sub != 0 && menu->open == i) {
            found = 1;
            break;
        }
    }
    return found;
}




static const char *BtlMenu_EnglishLabel(s32 index) {
    static const char * __ptr32 __uptr const labels[] = {
        [0]="Yes", [1]="No", [2]="Resume", [3]="Fight again", [4]="Skills",
        [5]="Return to character select", [6]="Return to main menu",
        [7]="Return to versus menu", [8]="Give up", [9]="Controls",
        [10]="Resume training", [12]="CPU level",
        [19]="Reset positions", [20]="Exit battle", [21]="Save replay",
        [22]="View replay", [23]="Resume replay", [24]="Exit replay",
        [25]="Replay again",
    };
    return (u32)index < sizeof(labels)/sizeof(labels[0]) ? labels[index] : 0;
}

static s32 BtlMenu_DrawPauseHd(BtlMenu *menu,s32 pad) {
    char rows[12][160];
    s32 count=0,i,selected=-1;
    u32 disabled=0;
    const BtlMenu * __ptr32 __uptr top=PauseMenu_GetMenu(gPauseMenuWhich);
    extern int Port_StoryActive(void);
    extern s32 gPauseMenuCpuLevelCursor[];
    const s32 english=Port_Setting("mod_language",1)!=1;
    const s32 root=menu==top;
    const s32 cpu=&menu->cursor==gPauseMenuCpuLevelCursor;
    extern int Port_TagTourActive(void),Port_TagTourObserving(void);
    const s32 tournament=Port_TagTourActive();
    const s32 surrender=!root && (Port_StoryActive() || tournament) && top->open>=0 && top->open<top->count &&
        top->items[top->open].id==0x14 && top->items[top->open].sub==menu &&
        menu->count==3 && menu->items[0].disabled;
    const s32 confirmation=!root && (u32)pad<2 && menu->count==3 && menu->items[0].disabled &&
        menu->items[0].text[pad]<0 && menu->items[1].text[pad]>=0 && menu->items[2].text[pad]>=0;
    if ((u32)pad>1 || menu->count<1 || menu->count>12) return 0;
    memset(rows,0,sizeof(rows));
    for(i=0;i<menu->count;i++){
        const s32 text=menu->items[i].text[pad];
        if (text<0) {
            if(i==0&&(root||confirmation||cpu)) continue;
            return 0;
        }
        const char * __ptr32 __uptr label=english ? BtlMenu_EnglishLabel(text) : 0;
        if(tournament && root && gPauseMenuWhich==0){
            if(menu->items[i].type==BTL_MENU_ITEM_BACK)label=english?"Continue":"Continuar";
            else if(menu->items[i].func==PauseMenu_SkillListFunc)label=english?"View skills":"Ver habilidades";
            else if(menu->items[i].id==0x14)label=Port_TagTourObserving()?(english?"Leave tournament":"Salir del torneo"):(english?"Surrender and leave":"Rendirse y salir");
        }
        if (!label && gPauseMenuWhich==1 && root && menu->items[i].id==0x17) {
            label="Guardar repetici\xC3\xB3n";
        }
        if (label) {
            s32 c;
            for (c=0; label[c] && c+1<160; c++) rows[count][c]=label[c];
        } else if (({ __auto_type __r2l1 = (BtlMenu_GetItemText(text)); __auto_type __r2l2 = (rows[count]); PortA11y_Utf8(__r2l2, 160, __r2l1); })<=0) {
            return 0;
        }
        if (menu->cursor==i) selected=count;
        if (menu->items[i].disabled) disabled|=1u<<count;
        count++;
    }
    if (!count) return 0;
    ({ __auto_type __r2l3 = (surrender ? (tournament && Port_TagTourObserving()?6:2) : cpu ? 3 : confirmation ? 4 : gPauseMenuWhich ? 5 : root); __auto_type __r2l4 = (selected); __auto_type __r2l5 = (disabled); __auto_type __r2l6 = (count); __auto_type __r2l7 = (rows[0]); Port_EsenciaPausePublish(__r2l7, __r2l6, __r2l5, __r2l4, __r2l3); });
    return 1;
}




void BtlMenu_DrawPart(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 w, s32 h, s32 tex, s32 part, s32 centered) {
    s32 x0;
    s32 y0;
    s32 x1;
    s32 y1;

    if (!centered) {
        x0 = x;
        y0 = y;
        x1 = x0 + w;
        y1 = y0 + h;
    } else {
        x0 = x - (w >> 1);
        y0 = y - (h >> 1);
        x1 = x + (w >> 1);
        y1 = y + (h >> 1);
    }
    BtlMenu_PutSprite(pkt, x0, y0, x1, y1, 0, h * part, w, (part + 1) * h, 0x80808080, tex, tex);
}


void BtlMenu_DrawFrame(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 kind) {

    if (sEsenciaPauseSkin) {
        BtlMenu_PauseFill(pkt,x0,y0,x1,y1,0x801D0E12);
        BtlMenu_PauseFill(pkt,x0+2,y0+2,x1-2,y1-2,kind?0x8036202A:0x802A1720);
        BtlMenu_PauseFill(pkt,x0+1,y0+1,x1-1,y0+2,0x8078BFE0);
        BtlMenu_PauseFill(pkt,x0+1,y1-2,x1-1,y1-1,0x80654D79);
        BtlMenu_PauseFill(pkt,x0,y0+1,x0+1,y1-1,0x8059466A);
        BtlMenu_PauseFill(pkt,x1-1,y0+1,x1,y1-1,0x8059466A);
        return;
    }

    BtlMenu_PutMirrored(pkt, x0, x1, y0, y1, 0x80808080, kind + 1, kind + 1, 0);
}


void BtlMenu_DrawPageBar(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 page) {
    BtlMenu_PutMirrored(pkt, x0 + 4, x1 - 3, y0, y1, 0x80808080, 4, page + 0x26, 0);
}


void BtlMenu_DrawPageTab(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 page) {
    s32 w = 50;
    s32 ofs = page * w + 20;

    x += ofs;
    BtlMenu_PutMirrored(pkt, x, x + w, y + 6, y + 0x19, 0x80808080, 3, page + 0x26, 1);
}



extern int DFActive(void);
extern int Port_NetActive(void),Port_StoryActive(void),Port_TagTourActive(void),BattleReplay_IsActive(void),BtlSeq_GetState(void);
static int dfTicks,dfClosing;
void DFResultReset(int closing){dfTicks=0;dfClosing=closing;Port_EsenciaPauseClear();}
static int DFCarousel(BtlMenu *m){return gPauseMenuWhich==1&&m==gBtlMenu->top&&m==PauseMenu_GetMenu(1)&&BtlSeq_GetState()==6&&!Port_NetActive()&&!Port_StoryActive()&&!Port_TagTourActive()&&!BattleReplay_IsActive();}
static void DFTint(u64 * __ptr32 __uptr *pkt,int side,int pct){
 for(int j=0;j<64;j++){
   int alpha=side?j*2:((j<32?j:63-j)*5);
   if(alpha>117)alpha=117;alpha=alpha*pct/100;
   int x=side?192+j*5:j*8;
   BtlMenu_PauseFill(pkt,x,side?0:352,x+(side?5:8),side?448:408,((u32)alpha<<24)|0x49203A);
   if(!side)BtlMenu_PauseFill(pkt,x,352,x+8,354,((u32)(alpha/2)<<24)|0x78BFE0);
 }
}
void BtlMenu_Draw(u64 * __ptr32 __uptr *pkt, BtlMenu *menu) {
    s32 pad = gBtlMenu->pad;
    BtlMenuList * __ptr32 __uptr list = &gBtlMenu->list[pad];
    s32 padX = menu->padX;
    s32 padY = menu->padY;
    s32 skills = BtlMenu_IsSkillList(menu);
    s32 i;
    s32 w;
    s32 h;
    s32 x;
    s32 y;

    if(DFCarousel(menu)){
        Port_EsenciaPauseClear();
        if(dfClosing)return;
        if(BtlMenu_HasOpenSub(menu)){for(int q=0;q<menu->count;q++)if(menu->items[q].sub)BtlMenu_Draw(pkt,menu->items[q].sub);return;}
        if(menu->state!=BTL_MENU_STATE_ACTIVE||menu->cursor<0||menu->cursor>=menu->count)return;
        s32 id=menu->items[menu->cursor].text[pad];
        if(id>=0){
          int side=DFActive();
          if(dfTicks<30)dfTicks++;
          float t=side?dfTicks/22.f:1.f;if(t>1)t=1;t=t*t*(3-2*t);
          int alpha=(int)(128*t),slide=(int)((1-t)*63);
          DFTint(pkt,side,(int)(100*t));
          Font_PushStyle();Font_PushCursor();Font_SetAlign(1);
          Font_SetShadowMode(2);Font_SetShadowColorRGBA(0,0,0,alpha*3/4);Font_SetShadowOffset(1,2);
          if(side){
           Font_SetScale(1.03f);Font_SetColorRGBA(248,205,127,alpha);
           Font_PrintAsciiAt(390+slide,80,Port_Setting("mod_language",1)==1?"VICTORIA":"VICTORY");
           BtlMenu_PauseFill(pkt,325+slide,117,455+slide,119,((u32)alpha<<24)|0x78BFE0);
           int row=0;
           for(int n=0;n<menu->count;n++){
            int tid=menu->items[n].text[pad];if(tid<0)continue;
            int y=144+row++*36,on=n==menu->cursor;
            if(on){BtlMenu_PauseFill(pkt,296+slide,y-5,490+slide,y+24,((u32)(alpha*3/4)<<24)|0x583252);BtlMenu_PauseFill(pkt,296+slide,y-5,298+slide,y+24,((u32)alpha<<24)|0x78BFE0);}
            Font_SetScale(on?.77f:.69f);Font_SetColorRGBA(on?255:232,on?213:224,on?139:242,menu->items[n].disabled?alpha/3:alpha);
            Font_SetHome(392+slide,y);Font_Print(BtlMenu_GetItemText(tid));
           }
          }else{
           Font_SetScale(.89f);Font_SetColorRGBA(255,210,135,128);
           Font_PrintAsciiAt(111,367,"<");Font_PrintAsciiAt(401,367,">");
           Font_SetColorRGBA(255,249,232,128);Font_SetHome(256,367);Font_Print(BtlMenu_GetItemText(id));
          }
          Font_PopCursor();Font_PopStyle();return;
        }
    }
    switch (menu->state) {
    case BTL_MENU_STATE_OPEN:
    case BTL_MENU_STATE_OPENING:
    case BTL_MENU_STATE_CLOSE:
    case BTL_MENU_STATE_CLOSING:
        w = menu->w;
        h = menu->h;
        if (w < 4 && h >= 4) {
            w = 4;
        }
        if (h < 4 && w >= 4) {
            h = 4;
        }
        x = (0x200 - w) >> 1;
        y = (0x1C0 - h) >> 1;
        BtlMenu_DrawFrame(pkt, x, x + w, y, y + h, skills != 0);
        return;
    case BTL_MENU_STATE_ACTIVE:
        if (!BtlMenu_HasOpenSub(menu)) {

            if (sEsenciaPauseSkin && skills) {
                Port_EsenciaPauseClear();
            }
            if (sEsenciaPauseSkin && !skills && !BtlMenu_IsControls(menu) && BtlMenu_DrawPauseHd(menu,pad)) {
                return;
            }

            w = BtlMenu_GetWidth(menu);
            h = BtlMenu_GetHeight(menu);
            x = (0x200 - BtlMenu_GetWidth(menu)) >> 1;
            y = (0x1C0 - BtlMenu_GetHeight(menu)) >> 1;

            if (skills && sEsenciaPauseSkin && BtlText_PublishEsencia(x,y,w)) {
                return;
            }

            if (skills) {
                s32 x1 = x + w;


                if (list->pages <= 0) {
                    BtlMenu_DrawFrame(pkt, x, x1, y, y + h, 1);
                    return;
                }
                if (sEsenciaPauseSkin) {
                    BtlMenu_DrawFrame(pkt, x, x1, y, y + h, 0);
                    BtlMenu_PauseFill(pkt, x + 10, y + 0x39, x1 - 10, y + 0x3A, 0x80795285);
                    BtlMenu_PauseFill(pkt, x + 10, y + 0x10C, x1 - 10, y + 0x10D, 0x80795285);
                } else

                {
                    BtlMenu_DrawFrame(pkt, x, x1, y + 0x10C, y + h, 1);
                    BtlMenu_DrawFrame(pkt, x, x1, y, y + 0x111, 1);
                }
                for (i = list->pages - 1; i >= 0; i--) {
                    BtlMenu_DrawPageTab(pkt, x, y, i);
                }

                if (!sEsenciaPauseSkin)

                    BtlMenu_DrawPageBar(pkt, x, x1, y + 0x14, y + 0x39, list->page);
                BtlMenu_DrawPageTab(pkt, x, y, list->page);
            } else {
                BtlMenu_DrawFrame(pkt, x, x + w, y, y + h, 0);
            }
            if (skills) {
                BtlText_DrawList(pkt, x + padX, x - padX + w, y + 0x3E, y + 0x102, 0);
                BtlText_DrawList(pkt, x + padX, x - padX + w, y + 0x11B, y - padY + h, 1);
                BtlText_DrawScrollBar(pkt, x + padX, x - padX + w, y + 0x3E, y + 0x100);
            } else if (BtlMenu_IsControls(menu)) {
                BtlText_DrawControls(pkt, x + padX, x - padX + w, y + padY, y - padY + h);
            } else {
                s32 ty = y + padY;

                extern int Port_StoryActive(void);
                const s32 headOffset=Port_StoryActive()&&menu==PauseMenu_GetMenu(0) ? 14 : 0x2A;
                s32 textRow=0;


                i = 0;
                Font_PushStyle();
                Font_PushCursor();

                Font_SetHome(0x100,ty+headOffset);



                Font_SetScale(menu->scale);
                ({ __auto_type __r2l8 = (0x1C - Font_GetGlyphHeight()); Font_SetSpacing(0, __r2l8); });
                Font_SetAlign(1);
                Font_SetShadowMode(2);
                Font_SetShadowColorRGBA(0, 0, 0, 0x40);
                Font_SetShadowOffset(1, 2);

                if (sEsenciaPauseSkin && menu==PauseMenu_GetMenu(0) && menu->items[0].text[pad]>=0) {
                    Font_PushCursor();
                    Font_SetColorRGBA(240,194,117,128);
                    ({ __auto_type __r2l9 = (Port_Setting("mod_language",1)==1?"PAUSA":"PAUSED"); __auto_type __r2l10 = (y+6); Font_PrintAsciiAt(0x100, __r2l10, __r2l9); });
                    Font_PopCursor();
                }

                for (; i < menu->count; i++) {
                    s32 text;


                    if (sEsenciaPauseSkin) {
                        Font_SetColorRGBA(menu->cursor==i?252:238,menu->cursor==i?211:225,
                                          menu->cursor==i?141:247,0x80);
                        if (menu->cursor==i && menu->items[i].text[pad]>=0) {
                            const s32 row = ty+headOffset-3+(s32)(textRow*28*menu->scale);
                            BtlMenu_PauseFill(pkt,x+7,row,x+w-7,row+(s32)(24*menu->scale),0x8063384A);
                            BtlMenu_PauseFill(pkt,x+8,row+2,x+10,row+(s32)(24*menu->scale)-2,0x8078BFE0);
                        }
                    } else

                    if (menu->cursor == i) {
                        Font_SetColorRGBA(0xF4, 0xFF, 0x3F, 0x80);
                    } else {
                        Font_SetColorRGBA(0x89, 0xC3, 0xE5, 0x80);
                    }
                    text = menu->items[i].text[pad];
                    if (text >= 0) {
                        Font_Print(BtlMenu_GetItemText(text));
                        Font_NewLine();

                        textRow++;

                    } else {

                        if (i==0 && sEsenciaPauseSkin && menu==PauseMenu_GetMenu(0)) {
                            Font_PushCursor();
                            Font_SetColorRGBA(240,194,117,128);
                            ({ __auto_type __r2l11 = (Port_Setting("mod_language",1)==1?"PAUSA":"PAUSED"); __auto_type __r2l12 = (ty+4); Font_PrintAsciiAt(0x100, __r2l12, __r2l11); });
                            Font_PopCursor();
                        } else

                        BtlMenu_DrawPart(pkt, x + w / 2, ty + 0xE, 0x100, 0x20, 0, ~text, 1);
                    }
                }
                Font_PopCursor();
                Font_PopStyle();
            }
            if (!skills && !BtlMenu_IsControls(menu)) {
                FontIcon_ResetAnim();
            }
        }
        for (i = 0; i < menu->count; i++) {
            if (menu->items[i].sub != 0 && menu->open == i) {
                BtlMenu_Draw(pkt, menu->items[i].sub);
            }
        }
        break;
    }
}



void BtlMenu_CallItem(BtlMenu *menu, s32 idx, s32 leaf) {
    BtlMenuItem * __ptr32 __uptr item = &menu->items[idx];
    BtlMenuEvent ev;
    s32 result;

    if (item->active && item->func != 0) {
        ev.menu = menu;
        ev.id = item->id;
        ev.arg = item->arg;
        ev.first = item->called == 0;
        ev.selected = item->selected;
        result = ((__typeof__(*(item->func)) *)(item->func))(&ev);
        if (result != 0) {
            item->active = 0;
        }
        item->selected = 0;
        item->called = 1;
        if (leaf) {
            gBtlMenu->active = result;
        }
    }
}



void BtlMenu_FixCursor(BtlMenu *menu) {
    s32 start = menu->cursor;

    if (!BtlMenu_IsSkillList(menu) && !BtlMenu_IsControls(menu)) {
        s32 c;
        s32 n;

        do {
            c = menu->cursor;
            if (c < 0) {
                n = menu->count - 1;
                menu->cursor = n;
                c = n;
            }
            if (c >= menu->count) {
                n = 0;
                menu->cursor = n;
                c = n;
            }
            if (!menu->items[c].disabled) {
                break;
            }
            n = c + 1;
            menu->cursor = n;
        } while (n != start);
    }
}


void BtlMenu_SetActive(void) {
    gBtlMenu->active = 1;
}


void BtlMenu_ClearActive(void) {
    gBtlMenu->active = 0;
}


void BtlMenu_Init(void) {
    u32 * __ptr32 __uptr file;

    gBtlMenu = Heap_Alloc(0x120, 0x20, 0, 2);
    memset(gBtlMenu, 0, 0x120);
    BtlMenu_SetActive();
    file = *(u32 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x28);
    gBtlMenu->tex = (BtlMenuTexFile * __ptr32 __uptr )(file + file[7] / 4);
    Res_RelocateOffsets(&gBtlMenu->tex, gBtlMenu->tex, gBtlMenu->tex);
}


void BtlMenu_Term(void) {
    Heap_Free(gBtlMenu);
    gBtlMenu = 0;
}


void BtlMenu_DrawAll(void) {
    u64 * __ptr32 __uptr pkt;
    s32 first;

    if (gBtlMenu->active && gBtlMenu->top != 0) {

        sEsenciaPauseSkin = getenv("BT3_ESENCIA_INTERFACE") &&
                            gBtlMenu->top==PauseMenu_GetMenu(gPauseMenuWhich);

        BtlMenu_UploadTex();
        first = Font_GetCmdCount();
        BtlMenu_BeginDraw(&pkt);
        BtlMenu_Draw(&pkt, gBtlMenu->top);
        BtlMenu_EndDraw(&pkt);
        Font_Flush(first);

        sEsenciaPauseSkin = 0;

    }
}


BtlMenuWork *BtlMenu_GetWork(void) {
    return gBtlMenu;
}


void BtlMenu_SetTop(BtlMenu *menu) {
    gBtlMenu->top = menu;
}



s32 BtlMenu_Update(s32 which, BtlMenu *parent, BtlMenu *menu, s32 pad) {
    u32 press;
    s32 sound;
    s32 pw;
    s32 ph;
    s32 w;
    s32 h;

    gBtlMenu->active = 1;
    gBtlMenu->pad = pad;
    if (Battle_GetMode() == 5) {
        gBtlMenu->padType = BtlMenu_GetDefaultPadType();
    } else {
        gBtlMenu->padType = Pad_GetLastStatus(pad);
    }
    FontIcon_SetPadType(gBtlMenu->padType);
    BtlText_CountEntries();
    if((unsigned)pad<4){
      BtlMenuList * __ptr32 __uptr li=&gBtlMenu->list[pad];
      guidePage[pad]=-1;
      if(getenv("BT3_ESENCIA_INTERFACE")&&li->pages>0&&li->pages<10&&DFGuide()){
       guidePage[pad]=li->pages;li->count[li->pages++]=6;
      }
      if(li->page>=li->pages)li->page=0;
    }
    gBtlMenu->skillList = 0;
    BtlMenu_FixCursor(menu);
    if (menu->open >= 0) {
        if (menu->items[menu->open].sub != 0) {
            BtlMenu_CallItem(menu, menu->open, 0);
            if (BtlMenu_Update(which, menu, menu->items[menu->open].sub, pad)) {
                menu->items[menu->open].active = 0;
                menu->open = -1;
            }
            return 0;
        }
        menu->open = -1;
    }
    if (menu->items[menu->cursor].active && menu->items[menu->cursor].func != 0) {
        goto end;
    }
    press = gPad[pad].gamePressed;
    if (BtlMenu_IsSkillList(menu)) {
        gBtlMenu->skillList = 1;
    }
    if (BtlMenu_IsSkillList(menu) || BtlMenu_IsControls(menu)) {
        sound = 0;
    } else {
        sound = 1;
    }
    switch (menu->state) {
    case BTL_MENU_STATE_OPEN:


        Snd_PlaySe(1, parent != 0 ? 1 : 4);



        menu->state = BTL_MENU_STATE_OPENING;
        pw = BtlMenu_GetWidth(parent);
        ph = BtlMenu_GetHeight(parent);
        w = BtlMenu_GetWidth(menu);
        h = BtlMenu_GetHeight(menu);
        menu->frame = 0;
        menu->w = pw;
        menu->h = ph;
        menu->dw = (w - pw) / 0xc00000p-21f;
        menu->dh = (h - ph) / 0xc00000p-21f;

    case BTL_MENU_STATE_OPENING:
        menu->w += menu->dw;
        menu->h += menu->dh;
        menu->frame++;
        if (menu->frame >= 6) {
            menu->w = BtlMenu_GetWidth(menu);
            menu->h = BtlMenu_GetHeight(menu);
            menu->state = BTL_MENU_STATE_ACTIVE;
        }
        break;
    case BTL_MENU_STATE_CLOSE:

        Snd_PlaySe(1, 2);



        menu->state = BTL_MENU_STATE_CLOSING;
        pw = BtlMenu_GetWidth(parent);
        ph = BtlMenu_GetHeight(parent);
        w = BtlMenu_GetWidth(menu);
        h = BtlMenu_GetHeight(menu);
        menu->frame = 0;
        menu->w = w;
        menu->h = h;
        menu->dw = (pw - w) / 0xc00000p-21f;
        menu->dh = (ph - h) / 0xc00000p-21f;

    case BTL_MENU_STATE_CLOSING:
        menu->w += menu->dw;
        menu->h += menu->dh;
        menu->frame++;
        if (menu->frame >= 6) {
            menu->w = BtlMenu_GetWidth(parent);
            menu->h = BtlMenu_GetHeight(parent);
            menu->state = BTL_MENU_STATE_OPEN;
            return 1;
        }
        break;
    case BTL_MENU_STATE_ACTIVE: {
        s32 move;
        s32 old;

        if (pad >= 0) {
            if (gBtlMenu->top != menu) {
                if (press & 0x00000400) {
                    menu->state = BTL_MENU_STATE_CLOSE;
                    break;
                }
            } else if ((press & (0x00001000 | 0x00000400)) && which == 0) {
                menu->state = BTL_MENU_STATE_CLOSE;
                break;
            }
        }
        move = 0;
        old = menu->cursor;if(DFCarousel(menu)){if(press&1)press|=8;if(press&2)press|=4;}
        if (pad >= 0) {
            if (press & 0x00000008) {
                if (sound) {
                    Snd_PlaySe(1, 0);
                }
                move = -1;
            }
            if (press & 0x00000004) {
                if (sound) {
                    Snd_PlaySe(1, 0);
                }
                move = 1;
            }
        }
        if (move != 0) {
            menu->cursor += move;
            for (;;) {
                if (menu->cursor < 0) {
                    menu->cursor = menu->count - 1;
                }
                if (menu->cursor >= menu->count) {
                    menu->cursor = 0;
                }
                if (menu->cursor == old) {
                    break;
                }
                if (!menu->items[menu->cursor].disabled) {
                    break;
                }
                menu->cursor += move;
            }
        } else if (pad >= 0) {
            BtlMenuItem * __ptr32 __uptr item = &menu->items[menu->cursor];

            if (press & 0x00000200) {
                item->picked = 1;
                if (item->sub != 0) {
                    menu->open = menu->cursor;
                    BtlMenu_Update(which, menu, menu->items[menu->open].sub, pad);
                    if (item->func != 0) {
                        item->active = 1;
                        item->selected = 1;
                    }
                } else if (item->func != 0) {
                    item->active = 1;
                    item->selected = 1;
                } else {
                    s32 i;

                    switch (item->type) {
                    case BTL_MENU_ITEM_BACK:
                        menu->state = BTL_MENU_STATE_CLOSE;
                        break;
                    case BTL_MENU_ITEM_VALUE:
                        if (menu->mode == BTL_MENU_MODE_RADIO) {
                            for (i = 0; i < menu->count; i++) {
                                menu->items[i].value = 0;
                            }
                            item->value = 1;
                        } else if (menu->mode == BTL_MENU_MODE_SINGLE) {
                            item->value ^= 1;
                            if (item->value) {
                                for (i = 0; i < menu->count; i++) {
                                    if (i != menu->cursor) {
                                        menu->items[i].value = 0;
                                    }
                                }
                            }
                        } else if (menu->mode == BTL_MENU_MODE_TOGGLE) {
                            item->value ^= 1;
                        }
                        break;
                    }
                }
            }
        }
        break;
    }
    }
end:
    if (menu->items[menu->cursor].sub == 0) {
        BtlMenu_CallItem(menu, menu->cursor, 1);
    }
    return 0;
}


s32 BtlMenu_GetValue(BtlMenu *menu, s32 id) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);

    if (item != 0) {
        return item->value;
    }
    return (s32)item;
}


void BtlMenu_SetValue(BtlMenu *menu, s32 id, s32 value) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);

    if (item != 0) {
        item->value = value;
    }
}


s32 BtlMenu_GetPicked(BtlMenu *menu, s32 id) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);

    if (item != 0) {
        return item->picked;
    }
    return (s32)item;
}


void BtlMenu_SetPicked(BtlMenu *menu, s32 id, s32 picked) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);

    if (item != 0) {
        item->picked = picked;
    }
}


void BtlMenu_SetDisabled(BtlMenu *menu, s32 id, s32 disabled) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);

    if (item != 0) {
        item->disabled = disabled;
    }
}


void BtlMenu_Reset(BtlMenu *menu) {
    s32 i;

    if (menu != 0) {
        menu->open = -1;
        menu->cursor = 0;
        menu->state = BTL_MENU_STATE_OPEN;
        for (i = 0; i < menu->count; i++) {
            menu->items[i].active = 0;
            menu->items[i].value = 0;
            menu->items[i].picked = 0;
            if (menu->items[i].sub != 0) {
                BtlMenu_Reset(menu->items[i].sub);
            }
        }
        gBtlMenu->active = 0;
    }
}



BtlMenuItem *BtlMenu_FindResult(BtlMenu *top, BtlMenu *menu) {
    BtlMenuItem * __ptr32 __uptr found = 0;
    s32 i;

    for (i = 0; i < menu->count; i++) {
        if (menu->items[i].type == BTL_MENU_ITEM_RESULT && menu->items[i].picked) {
            if (top == 0) {
                found = &menu->items[i];
            } else {
                found = &top->items[top->cursor];
            }
            break;
        }
        if (menu->items[i].sub != 0) {
            if (top == 0) {
                top = menu;
            }
            found = BtlMenu_FindResult(top, menu->items[i].sub);
            if (found != 0) {
                break;
            }
        }
    }
    return found;
}


s32 BtlMenu_IsSubOpen(BtlMenu *menu, s32 id) {
    BtlMenuItem * __ptr32 __uptr item = BtlMenu_FindItem(menu, id);
    BtlMenu * __ptr32 __uptr owner;

    if (item == 0) {
        return 0;
    }
    if (item->sub == 0) {
        return 0;
    }
    owner = BtlMenu_FindOwner(menu, id);
    if (owner == 0) {
        return 0;
    }
    return owner->items[owner->open].id == id;
}


void BtlMenu_SetScript(u16 *text) {

    if (gBtlMenu->text != text || text == 0) {
        memset(gBtlMenu->list, 0, sizeof(gBtlMenu->list));
    }

    gBtlMenu->text = text;
}


void BtlMenu_SetScript2(u16 *text) {
    gBtlMenu->text2 = text;
}


u16 *BtlMenu_GetScript(void) {
    return gBtlMenu->text;
}


u16 *BtlMenu_GetScript2(void) {
    return gBtlMenu->text2;
}


s32 BtlMenu_IsActive(void) {
    return gBtlMenu->active;
}
