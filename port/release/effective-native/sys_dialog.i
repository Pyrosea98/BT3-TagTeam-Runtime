# 1 "/tmp/bt3/src/sys/dialog.c"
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
# 1 "/tmp/bt3/src/sys/dialog.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/sys/dialog.c" 2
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
# 3 "/tmp/bt3/src/sys/dialog.c" 2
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
# 4 "/tmp/bt3/src/sys/dialog.c" 2
# 1 "include/sys/dialog.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/dialog.h" 2
# 20 "include/sys/dialog.h"
typedef struct DialogFlash {
               s32 unk0[2];
               s32 flags;
               s32 unkC[8];
} DialogFlash;


typedef struct DialogFlashRef {
               s32 id;
               s32 unk4;
} DialogFlashRef;


typedef struct DialogFlashRes {
               void * __ptr32 __uptr tex0;
               void * __ptr32 __uptr tex1;
               void * __ptr32 __uptr clut1;
               s32 unkC[3];
               void * __ptr32 __uptr tex2;
               void * __ptr32 __uptr tex3;
               void * __ptr32 __uptr clut2;
               void * __ptr32 __uptr clut3;
               s32 unk28;
} DialogFlashRes;
# 63 "include/sys/dialog.h"
typedef struct Dialog {
               u32 * __ptr32 __uptr titleTbl;
               u32 * __ptr32 __uptr msgTbl;
               DialogFlash flash[1];
               DialogFlashRes res;
               void * __ptr32 __uptr tex0;
               s32 flags;
               s32 cursor;
               s32 msgIdx;
               s32 defCursor;
               s32 size;
               s32 layout;
               s32 titleIdx;
               s32 unk80;
               s32 choices;
               s32 port;
} Dialog;

extern Dialog * __ptr32 __uptr gDialog;

void Dialog_DrawText(void);
void Dialog_DrawTitle(void);
void Dialog_DrawBody(void);
void Dialog_PlayCursorPlate(s32 flash, const char *label);
void Dialog_Init(u32 *file, u32 *msgTbl, s32 size);
void Dialog_Term(void);
void Dialog_Draw(s32 visible);
void Dialog_Start(s32 cmd);
s32 Dialog_Input(s32 allowCancel);
void Dialog_SetChoices(s32 on);
void Dialog_SetPort(s32 port);
void Dialog_SetLayout(s32 layout);
void Dialog_SetMsgTable(u32 *tbl);
void Dialog_SetMsg(s32 idx);
void Dialog_SetTitle(s32 idx);
void Dialog_SetCursor(s32 choice);
s32 Dialog_IsClosed(void);
s32 Dialog_IsOpen(void);
u32 *Dialog_GetTitleTable(void);
# 5 "/tmp/bt3/src/sys/dialog.c" 2

typedef struct DialogProgress {
               u8 unk0[0x14];
               s32 flags;
} DialogProgress;

typedef struct DialogRect {
    s32 x0, y0, x1, y1;
} DialogRect;

typedef struct DialogResHdr {
               u8 unk0[0x10];
               u8 * __ptr32 __uptr data;
} DialogResHdr;

extern DialogProgress * __ptr32 __uptr gProgress;


Dialog * __ptr32 __uptr gDialog = 0;

extern void *memset(void *dst, s32 value, u32 size);
extern s32 sprintf(char *dst, const char *fmt, ...);
extern void Snd_PlaySe(u32 mask, s32 id);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Flash_Create(DialogFlash *obj, void *data, DialogFlashRes *res);
extern void Flash_FindLabel(DialogFlash *obj, char *parent, char *name, DialogFlashRef *out);
extern void Flash_Destroy(DialogFlash *obj);
extern void Flash_Advance(DialogFlash *obj);
extern void Flash_Draw(DialogFlash *obj);
extern void Flash_Play(DialogFlash *obj, s32 a);
extern void Flash_GotoLabel(DialogFlash *obj, char *label, s32 a);
extern void Flash_ClipGotoLabel(DialogFlash *obj, DialogFlashRef *clip, const char *label);
extern void Flash_ClipSetFlags(DialogFlash *obj, DialogFlashRef *clip, s32 a, s32 visible);
extern void Flash_ClipSetUv(DialogFlash *obj, DialogFlashRef *clip, DialogRect *rect);
extern void Flash_ClipGetPos(DialogFlash *obj, DialogFlashRef *clip, s32 *x, s32 *y);
extern f32 Flash_ClipGetAlpha(DialogFlash *obj, DialogFlashRef *clip);
extern void Font_FlushAll(void);
extern s32 Font_GetWidth(u16 *str);
extern s32 Font_CountLines(u16 *str);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetScaleXY(f32 sx, f32 sy);
extern void Font_SetAlign(s32 align);
extern void Font_SetShadowMode(s32 mode);
extern void Font_SetShadowColor(u32 color);
extern void Font_SetShadowOffset(s32 x, s32 y);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);





void Dialog_DrawText(void) {
    DialogFlashRef ref;
    s32 x;
    s32 y;
    DialogFlash * __ptr32 __uptr flash;
    u16 * __ptr32 __uptr str;
    f32 alpha;
    s32 lines;

    if (gDialog->msgTbl == 0) {
        return;
    }
    if (gDialog->msgIdx < 0) {
        return;
    }
    flash = gDialog->flash;
    switch (gDialog->size) {
    case 0:
        Flash_FindLabel(flash, 0, "mc_dummy_text_1", &ref);
        break;
    case 1:
        Flash_FindLabel(flash, 0, "mc_dummy_text_4", &ref);
        break;
    }
    if (ref.id < 0) {
        return;
    }
    Flash_ClipGetPos(flash, &ref, &x, &y);
    alpha = Flash_ClipGetAlpha(flash, &ref);
    str = ((u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDialog->msgTbl) + ((gDialog->msgTbl)[(gDialog->msgIdx) + 1] / 4 * 4)));
    lines = Font_CountLines(str);
    switch (gDialog->size) {
    case 0:
        switch (lines) {
        case 1:
            y += 0x41;
            break;
        case 2:
            y += 0x34;
            break;
        case 3:
            y += 0x27;
            break;
        case 4:
            y += 0x1A;
            break;
        case 5:
            y += 0xD;
            break;
        case 6:
            break;
        }
        break;
    case 1:
        switch (lines) {
        case 6:
            y += 0x1A;
            break;
        case 7:
            y += 0xD;
            break;
        case 8:
            break;
        }
        break;
    }
    Font_PushStyle();
    Font_SetAlign(1);
    Font_SetScaleXY(0x800000p-23f, 0x800000p-23f);
    Font_SetColorRGBA(0xFF, 0xFF, 0xFF, (u8)(u32)(alpha * 0x800000p-16f));
    Font_SetShadowMode(2);
    Font_SetShadowOffset(1, 2);
    Font_SetShadowColor(((u32)(alpha * 0x800000p-17f) << 24) | 0x202020);
    Font_PrintAt(x, y, str);
    Font_PopStyle();
}


void Dialog_DrawTitle(void) {
    DialogFlashRef ref;
    s32 x;
    s32 y;
    DialogFlash * __ptr32 __uptr flash;
    u16 * __ptr32 __uptr str;
    f32 alpha;

    if (gDialog->titleTbl == 0) {
        return;
    }
    if (gDialog->titleIdx < 0) {
        return;
    }
    flash = gDialog->flash;
    Flash_FindLabel(flash, 0, "mc_dummy_text_2", &ref);
    if (ref.id < 0) {
        return;
    }
    Flash_ClipGetPos(flash, &ref, &x, &y);
    alpha = Flash_ClipGetAlpha(flash, &ref);
    str = ((u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDialog->titleTbl) + ((gDialog->titleTbl)[(gDialog->titleIdx) + 1] / 4 * 4)));
    Font_PushStyle();
    Font_SetAlign(1);
    Font_SetScaleXY(0x800000p-23f, 0x800000p-23f);
    Font_SetColorRGBA(0xFF, 0xFF, 0xFF, (u8)(u32)(alpha * 0x800000p-16f));
    Font_SetShadowMode(2);
    Font_SetShadowOffset(1, 2);
    Font_SetShadowColor(((u32)(alpha * 0x800000p-17f) << 24) | 0x202020);
    Font_PrintAt(x, y, str);
    Font_PopStyle();
}


void Dialog_DrawBody(void) {
    DialogFlashRef ref;
    s32 x;
    s32 y;
    DialogFlash * __ptr32 __uptr flash;
    u16 * __ptr32 __uptr str;
    f32 alpha;
    f32 scale;

    if (gDialog->titleTbl == 0) {
        return;
    }
    if (gDialog->msgIdx < 0) {
        return;
    }
    flash = gDialog->flash;
    Flash_FindLabel(flash, 0, "mc_dummy_text_3", &ref);
    if (ref.id < 0) {
        return;
    }
    Flash_ClipGetPos(flash, &ref, &x, &y);
    alpha = Flash_ClipGetAlpha(flash, &ref);
    str = ((u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gDialog->titleTbl) + ((gDialog->titleTbl)[(gDialog->msgIdx) + 1] / 4 * 4)));
    switch (Font_CountLines(str)) {
    case 1:
        y += 0x28;
        break;
    case 2:
        y += 0x20;
        break;
    case 3:
        y += 0x14;
        break;
    case 4:
        y += 0xA;
        break;
    case 5:
        y += 4;
        break;
    case 6:
        break;
    }
    scale = 0x800000p-23f;
    Font_GetWidth(str);
    Font_PushStyle();
    Font_SetAlign(1);
    Font_SetScaleXY(scale, scale);
    Font_SetColorRGBA(0xFF, 0xFF, 0xFF, (u8)(u32)(alpha * 0x800000p-16f));
    Font_SetShadowMode(2);
    Font_SetShadowOffset(1, 2);
    Font_SetShadowColor(((u32)(alpha * 0x800000p-17f) << 24) | 0x202020);
    Font_PrintAt(x, y, str);
    Font_PopStyle();
}


void Dialog_PlayCursorPlate(s32 flash, const char *label) {
    DialogFlashRef ref;
    char name[64];
    DialogFlash * __ptr32 __uptr obj = &gDialog->flash[flash];

    sprintf(name, "mc_menu_plate_%d", gDialog->cursor + 1);
    Flash_FindLabel(obj, 0, name, &ref);
    Flash_ClipGotoLabel(obj, &ref, label);
}


void Dialog_Init(u32 *file, u32 *msgTbl, s32 size) {
    DialogResHdr * __ptr32 __uptr hdr = 0;

    gDialog = Heap_Alloc(sizeof(Dialog), 0x20, 0, 2);
    memset(gDialog, 0, sizeof(Dialog));
    hdr = ((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[1] / 4 * 4)));
    Res_RelocateOffsets(&hdr, hdr, hdr);
    gDialog->res.tex0 = hdr->data;
    gDialog->tex0 = hdr->data;
    hdr = ((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[4] / 4 * 4)));
    Res_RelocateOffsets(&hdr, hdr, hdr);
    gDialog->res.tex1 = hdr->data;
    gDialog->res.clut1 = hdr->data + 0x40;
    hdr = ((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[2] / 4 * 4)));
    Res_RelocateOffsets(&hdr, hdr, hdr);
    gDialog->res.tex2 = hdr->data;
    gDialog->res.clut2 = hdr->data + 0x40;
    hdr = ((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[3] / 4 * 4)));
    Res_RelocateOffsets(&hdr, hdr, hdr);
    gDialog->res.tex3 = hdr->data;
    gDialog->res.clut3 = hdr->data + 0x40;
    Flash_Create(gDialog->flash, ((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[5] / 4 * 4))), &gDialog->res);
    Flash_Play(gDialog->flash, 1);
    gDialog->titleTbl = (u32 * __ptr32 __uptr )((DialogResHdr * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + ((file)[6] / 4 * 4)));
    gDialog->msgTbl = msgTbl;
    gDialog->msgIdx = -1;
    gDialog->titleIdx = -1;
    gDialog->port = 0;
    gDialog->size = size;
}


void Dialog_Term(void) {
    Flash_Destroy(gDialog->flash);
    if (gDialog != 0) {
        Heap_Free(gDialog);
        gDialog = 0;
    }
}




s32 Port_SimDialogCursor(void) { return gDialog->cursor; }


void Dialog_Draw(s32 visible) {
    DialogFlashRef ref;
    DialogRect rect;
    DialogRect unused;
    char name[64];
    DialogFlash * __ptr32 __uptr flash;
    s32 i;

    Flash_Advance(gDialog->flash);
    if ((gDialog->flags & 0x08) && (gDialog->flash[0].flags & 8)) {
        gDialog->flags |= 0x02;
    }
    if (!(gDialog->flags & 0x10) && (gDialog->flash[0].flags & 2)) {
        Dialog_PlayCursorPlate(0, "fl_on_start");
        gDialog->flags |= 0x10;
    }


    if (visible < 0) return;

    flash = gDialog->flash;
    for (i = 0; i < 2; i++) {
        sprintf(name, "mc_menu_plate_%d", i + 1);
        if (gDialog->choices != 0) {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 1);
rect.y0 = i * 0x20;
            rect.x0 = 0;
            rect.x1 = 0x80;
            rect.y1 = i * 0x20 + 0x20;
            Flash_FindLabel(flash, name, "mc_menu_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &rect);
            Flash_FindLabel(flash, name, "mc_menu_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &rect);
        } else {
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 2, 0);
        }
    }
    switch (gDialog->layout) {
    case 0:
        Dialog_DrawText();
        break;
    case 1:
        Dialog_DrawTitle();
        Dialog_DrawBody();
        break;
    }
    gDialog->res.tex0 = visible != 0 ? gDialog->tex0 : 0;
    Flash_Draw(gDialog->flash);
    Font_FlushAll();
}


void Dialog_Start(s32 cmd) {
    switch (cmd) {
    case 0:
        if (gDialog->flags & 0x04) {
            return;
        }
        gDialog->flags = 0x04;
        gDialog->cursor = gDialog->defCursor;
        switch (gDialog->size) {
        case 0:
            Flash_GotoLabel(gDialog->flash, "fl_window_s_in", 1);
            break;
        case 1:
            Flash_GotoLabel(gDialog->flash, "fl_window_l_in", 1);
            break;
        }
        Snd_PlaySe(1, 4);
        return;
    case 1:
        if (gDialog->flags & 0x08) {
            return;
        }
        gDialog->flags |= 0x08;
        gDialog->flags &= ~0x04;
        switch (gDialog->size) {
        case 0:
            Flash_GotoLabel(gDialog->flash, "fl_window_s_out", 1);
            break;
        case 1:
            Flash_GotoLabel(gDialog->flash, "fl_window_l_out", 1);
            break;
        }
        Snd_PlaySe(1, 5);
        return;
    case 2:
        gDialog->flags = 0x04;
        gDialog->cursor = gDialog->defCursor;
        switch (gDialog->size) {
        case 0:
            Flash_GotoLabel(gDialog->flash, "fl_window_s_open", 1);
            return;
        case 1:
            Flash_GotoLabel(gDialog->flash, "fl_window_l_open", 1);
            return;
        }
        return;
    }
}







s32 Dialog_Input(s32 allowCancel) {
    s32 result = 0;

    if (gProgress->flags & 0x100) {
        return 0;
    }
    if (!(gDialog->flash[0].flags & 2)) {
        return 0;
    }
    if (gDialog->choices == 0) {
        return 0;
    }
    if (gPad[gDialog->port].gameRepeat & 1) {
        Dialog_PlayCursorPlate(0, "fl_off_start");
        gDialog->cursor--;
        if (gDialog->cursor < 0) {
            gDialog->cursor = 1;
        }
        Dialog_PlayCursorPlate(0, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (gPad[gDialog->port].gameRepeat & 2) {
        Dialog_PlayCursorPlate(0, "fl_off_start");
        gDialog->cursor++;
        if (gDialog->cursor >= 2) {
            gDialog->cursor = 0;
        }
        Dialog_PlayCursorPlate(0, "fl_on_start");
        Snd_PlaySe(1, 0);
    } else if (gPad[gDialog->port].gamePressed & 0x200) {
        switch (gDialog->cursor) {
        case 0:
            result = 1;
            gDialog->flags |= 0x01;
            break;
        case 1:
            result = (-2);
            gDialog->flags |= 0x01;
            break;
        }
        Dialog_PlayCursorPlate(0, "fl_ok");
        Snd_PlaySe(1, 1);
    } else if (gPad[gDialog->port].gamePressed & 0x400) {
        if (allowCancel != 0) {
            Dialog_PlayCursorPlate(0, "fl_off_start");
            result = (-1);
            Snd_PlaySe(1, 2);
        }
    }
    return result;
}


void Dialog_SetChoices(s32 on) {
    gDialog->choices = on;
}


void Dialog_SetPort(s32 port) {
    gDialog->port = port;
}


void Dialog_SetLayout(s32 layout) {
    gDialog->layout = layout;
}


void Dialog_SetMsgTable(u32 *tbl) {
    gDialog->msgTbl = tbl;
}


void Dialog_SetMsg(s32 idx) {
    gDialog->msgIdx = idx;
}


void Dialog_SetTitle(s32 idx) {
    gDialog->titleIdx = idx;
}
# 485 "/tmp/bt3/src/sys/dialog.c"
void Dialog_SetCursor(s32 choice) {
    s32 old = gDialog->cursor;

    if (old == (choice ^ 1)) {
        Dialog_PlayCursorPlate(0, "fl_off_start");
    } else if (old != gDialog->defCursor) {
        old /= 2;
    }
    gDialog->cursor = gDialog->defCursor = choice;
    Dialog_PlayCursorPlate(0, "fl_on_start");
}


s32 Dialog_IsClosed(void) {
    return (gDialog->flags >> 1) & 1;
}


s32 Dialog_IsOpen(void) {
    return (gDialog->flash[0].flags >> 1) & 1;
}


u32 *Dialog_GetTitleTable(void) {
    return gDialog->titleTbl;
}
