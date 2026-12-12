# 1 "/src/src/battle/hud_0_c.c"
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
# 1 "/src/src/battle/hud_0_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_0_c.c" 2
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
# 3 "/src/src/battle/hud_0_c.c" 2
# 15 "/src/src/battle/hud_0_c.c"
typedef struct BtlTextProgress {
                u8 unk0[0x7F4];
                s32 controlType;
} BtlTextProgress;

extern BtlTextProgress * __ptr32 __uptr gProgress;

extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetScale(f32 scale);
extern void Font_SetSpacing(s32 x, s32 y);
extern void Font_SetShadowMode(s32 mode);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetShadowColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);



void BtlText_DrawControls(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1) {
    s32 config = gProgress->controlType;
    s32 padType = BtlMenu_GetDefaultPadType();

    Font_PushStyle();
    Font_SetShadowMode(2);
    Font_SetSpacing(1, 4);
    BtlMenu_DrawPart(pkt, x0 + (x1 - x0) / 2, y0 + 0xE, 0x100, 0x20, 0, 4, 1);
    Font_SetScale(0x800000p-23f);
    Font_SetColorRGBA(0xFF, 0xFF, 0xFF, 0x80);
    Font_SetShadowColorRGBA(0, 0x10, 0x10, 0x40);
    ({ __auto_type __r2l1 = (BtlMenu_GetControlsText(padType, config)); __auto_type __r2l2 = (y0 + 0x2A); __auto_type __r2l3 = (x0 + 0x10); Font_PrintAt(__r2l3, __r2l2, __r2l1); });
    Font_PopStyle();
}


s32 BtlText_IsOnScreen(s32 x0, s32 y0, s32 x1, s32 y1) {
    s32 result = 0;

    if (x0 > 0 && x1 < 0x1000 && y0 > 0 && y1 < 0x1000) {
        result = 1;
    }
    return result;
}
# 80 "/src/src/battle/hud_0_c.c"
void BtlText_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 part) {
    x0 += 0x700;
    x1 += 0x700;
    y0 += 0x720;
    y1 += 0x720;
    if (BtlText_IsOnScreen(x0, y0, x1, y1)) {
        (*pkt)[0] = 0x8400000000008001;
        (*pkt)[1] = 0x535316F0;
        y0++;
        y0--;
        *pkt += 2;
        (*pkt)[0] = 0x156;
        (*pkt)[1] = 0;
        *pkt += 2;
        (*pkt)[0] = BtlText_GetTex0(part);
        (*pkt)[1] = (u64)color | 0x3F80000000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)u0 << 4) | ((s64)v0 << 20);
        (*pkt)[1] = ((s64)x0 << 4) | ((s64)y0 << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
        (*pkt)[0] = ((s64)u1 << 4) | ((s64)v1 << 20);
        (*pkt)[1] = ((s64)x1 << 4) | ((s64)y1 << 20) | 0xFFFFFFF000000000;
        *pkt += 2;
    }
}


u64 BtlText_GetTex0(s32 part) {
    BtlMenuTex * __ptr32 __uptr t = &BtlMenu_GetWork()->tex->ent[part];
    s32 cbp = t->cbpOfs;
    s32 tbp = t->tbpOfs;
    u64 tex0 = t->tex0;

    tex0 |= (u64)(cbp + 0x2A00) << 37;
    tex0 |= tbp + 0x2A40;
    tex0 |= 0x400000000;
    return tex0;
}


void BtlText_PutScissor(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1) {
    (*pkt)[0] = 0x1000000000008001;
    (*pkt)[1] = 0xE;
    *pkt += 2;
    (*pkt)[0] = (((s64)x0 | ((s64)x1 << 16)) | ((s64)y0 << 32)) | ((s64)y1 << 48);
    (*pkt)[1] = 0x40;
    *pkt += 2;
}


s32 BtlText_IsNewline(u16 c) {
    s32 result = 0;

    if (c == 10 || c == 13) {
        result = 1;
    }
    return result;
}


u16 *BtlText_NextLine(u16 *p) {
    while (*p != 0) {
        if (BtlText_IsNewline(*p)) {
            p++;
            break;
        }
        p++;
    }
    return p;
}
