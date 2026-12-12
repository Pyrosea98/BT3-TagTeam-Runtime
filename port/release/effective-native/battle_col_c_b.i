# 1 "/src/src/battle/col_c_b.c"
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
# 1 "/src/src/battle/col_c_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/col_c_b.c" 2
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
# 3 "/src/src/battle/col_c_b.c" 2








typedef struct FontIconCommonRes {
               u32 * __ptr32 __uptr boot;
} FontIconCommonRes;

extern FontIconCommonRes * __ptr32 __uptr gCommonRes;

extern void Res_RelocateOffsets(void *out, void *res, void *base);
extern void TexFile_UploadAll(FontIconRes *res, s32 tbp, s32 cbp);

extern FontIconRes * __ptr32 __uptr gFontIconRes;
extern s32 gFontIconUploaded;
extern s32 gFontIconPadType;
extern s32 gFontIconFrame;
extern s32 gFontIconTick;
extern FontIconEntry * __ptr32 __uptr gFontIconTables[4];
extern FontTagDef gFontTags[4];
extern u16 D_002C6428[];
extern FontIconDef D_002C6838[];

s32 FontIcon_IsOnScreen(s32 x0, s32 y0, s32 x1, s32 y1);
FontIconEntry *FontIcon_Find(u16 *str, s32 padType);
s32 FontTag_Match(u16 *str, u16 *name, s32 len);
void FontTag_Handle(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase,
                    s32 draw);


s32 FontIcon_Stub23C310(void) {
    return 1;
}


void FontIcon_Stub23C318(void) {
}


void FontIcon_Stub23C320(void) {
}


void FontIcon_Upload(s32 vramBase) {
    TexFile_UploadAll(gFontIconRes, vramBase + 0x40, vramBase);
}


s32 FontIcon_IsOnScreen(s32 x0, s32 y0, s32 x1, s32 y1) {
    s32 result = 0;

    if (x0 > 0 && x1 < 0x1000 && y0 > 0 && y1 < 0x1000) {
        result = 1;
    }
    return result;
}
# 76 "/src/src/battle/col_c_b.c"
void FontIcon_PutSprite(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontIconDef *icon, s32 frame, s32 x, s32 y, f32 scale,
                        u32 color, s32 vramBase) {
    FontTex * __ptr32 __uptr tex;
    s32 size;
    u64 tex0;
    u64 reg;
    s32 tbp;
    s32 cbp;
    s32 drawn;
    s32 perRow;
    s32 x0;
    s32 y0;
    s32 x1;
    s32 y1;
    s32 tu0;
    s32 tv0;
    s32 tu1;
    s32 tv1;

    tex = &gFontIconRes->tex[icon->tex];
    size = icon->size;
    tex0 = tex->tex0;
    drawn = (s32)((f32)size * scale);
    perRow = (1 << ((tex0 >> 26) & 0xF)) / size;
    tbp = tex->tbp + vramBase + 0x40;
    cbp = tex->cbp + vramBase;
    tex0 |= (u64)cbp << 37;
    reg = tex0 | tbp | 0x400000000;
    x0 = x + 0x700;
    y0 = y + 0x720;
    x1 = x + drawn + 0x700;
    y1 = y + drawn + 0x720;
    if (FontIcon_IsOnScreen(x0, y0, x1, y1)) {
        tu0 = size * (frame % perRow);
        tv0 = size * (frame / perRow);
        tu1 = (frame % perRow + 1) * size;
        tv1 = (frame / perRow + 1) * size;
        (*pkt)[0] = reg;
        (*pkt)[1] = (u64)color | ((u64)0x3F800000 << 32);
        *pkt += 2;
        (*pkt)[0] = ((u64)tu0 << 4) | ((u64)tv0 << 20);
        (*pkt)[1] = ((u64)x0 << 4) | ((u64)y0 << 20) | ((u64)0xFFFFFFF0 << 32);
        *pkt += 2;
        (*pkt)[0] = ((u64)tu1 << 4) | ((u64)tv1 << 20);
        (*pkt)[1] = ((u64)x1 << 4) | ((u64)y1 << 20) | ((u64)0xFFFFFFF0 << 32);
        *pkt += 2;
    }
}


s32 FontIcon_GetAnimLength(FontIconEntry *entry) {
    s32 total = 0;
    s32 i;

    for (i = 0; i < entry->icon->frameCount; i++) {
        total += entry->icon->frameTime[i];
    }
    return total;
}


s32 FontIcon_GetTotalLength(u16 *str, s32 padType) {
    s32 total = 0;
    FontIconEntry * __ptr32 __uptr entry;

    do {
        if (*str == 0) {
            break;
        }
        entry = FontIcon_Find(str, padType);
        if (entry == 0) {
            break;
        }
        total += FontIcon_GetAnimLength(entry);
        str += entry->name->len;
    } while (1);
    return total;
}


s32 FontIcon_GetMaxSize(u16 *str, s32 padType) {
    s32 max = 0;
    FontIconEntry * __ptr32 __uptr entry;

    while (*str != 0) {
        entry = FontIcon_Find(str, padType);
        if (entry != 0) {
            if (max < entry->icon->size) {
                max = entry->icon->size;
            }
            str += entry->name->len;
        } else {
            break;
        }
    }
    return max;
}


s32 FontIcon_GetFrame(FontIconEntry *entry, FontIconDef *icon, s32 length, s32 start) {
    s32 frame = 0;
    s32 t;
    s32 sum;
    s32 i;
    s32 n;

    if (icon->frameCount >= 2) {
        t = gFontIconFrame % length - start;
        if (t > 0) {
            sum = 0;
            n = icon->frameCount;
            frame = n - 1;
            for (i = 0; i < n; i++) {
                if (t < sum + icon->frameTime[i]) {
                    frame = i;
                    break;
                }
                sum += icon->frameTime[i];
            }
        }
    }
    return frame;
}


FontIconEntry *FontIcon_Find(u16 *str, s32 padType) {
    FontIconEntry * __ptr32 __uptr entry = gFontIconTables[padType];
    FontIconEntry * __ptr32 __uptr best = 0;
    FontIconName * __ptr32 __uptr name;

    while (entry->name != 0) {
        name = entry->name;
        if (FontTag_Match(str, name->chars, name->len)) {
            if (best == 0 || best->name->len < name->len) {
                best = entry;
            }
        }
        entry++;
    }
    return best;
}


s32 FontTag_Match(u16 *str, u16 *name, s32 len) {
    s32 result = 1;
    s32 i;

    for (i = 0; i < len; i++) {
        if (*str == 0 || *str++ != *name++) {
            result = 0;
            break;
        }
    }
    return result;
}


s32 FontTag_CopyArg(u16 * __ptr32 __uptr *src, u16 *dst, s32 max, u16 stop) {
    u16 * __ptr32 __uptr p = *src;
    s32 i;

    for (i = 0; i < max; i++) {
        if (*p == stop) {
            break;
        }
        *dst++ = *p++;
    }
    *dst = 0;
    *src = p;
    return i == max;
}


void FontTag_ToAscii(u16 *src, char *dst, s32 max) {
    s32 i;

    for (i = 0; i < max; i++) {
        if (*src == 0) {
            break;
        }
        *dst++ = *(u8 * __ptr32 __uptr )src;
        src++;
    }
}


s32 FontIcon_Begin(s32 vramBase) {
    if (!gFontIconUploaded) {
        FontIcon_Upload(vramBase);
        gFontIconUploaded = 1;
    }
    return 0;
}


void FontTag_Handle(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase,
                    s32 draw) {
    char name[16];
    u16 * __ptr32 __uptr p = *str;
    FontTagDef * __ptr32 __uptr def;
    u32 i;
    u16 ch;

    gFontIconUploaded = 0;
    if (*p == '<') {
        def = gFontTags;
        for (i = 0; i < 4; i++, def++) {
            if (!FontTag_Match(p + 1, def->name, def->len)) {
                continue;
            }
            ch = p[def->len + 1];
            if (def->hasArg == 1) {
                if (ch != '=') {
                    FontTag_ToAscii(p, name, def->len);
                    break;
                }
            } else if (ch != '>') {
                FontTag_ToAscii(p, name, def->len);
                break;
            }
            ((__typeof__(*(def->handler)) *)(def->handler))(def, pkt, cmd, saved, x, y, str, vramBase, draw);
            ch = **str;
                if (ch != '>') {
                FontTag_ToAscii(p, name, def->len);
                break;
            }
            *str += 1;
            FontTag_Handle(pkt, cmd, saved, x, y, str, vramBase, draw);
            break;
        }
    }
}


void FontTag_Pad(FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y, u16 * __ptr32 __uptr *str,
                 s32 vramBase, s32 draw) {
    u16 arg[32];
    u16 * __ptr32 __uptr p;
    s32 * __ptr32 __uptr padTypePtr;
    s32 padType;
    s32 max;
    u16 * __ptr32 __uptr s;
    FontIconEntry * __ptr32 __uptr entry;
    FontIconDef * __ptr32 __uptr icon;
    FontIconName * __ptr32 __uptr name;
    s32 frame;
    s32 dy;

    p = *str + def->len + 2;
    padTypePtr = cmd->tagArg;
    FontTag_CopyArg(&p, arg, 0x1F, '>');
    padType = *padTypePtr;
    FontIcon_GetTotalLength(arg, padType);
    max = FontIcon_GetMaxSize(arg, padType);
    for (s = arg; *s != 0; s += name->len) {
        entry = FontIcon_Find(s, padType);
        if (entry != 0) {
            icon = entry->icon;
            name = entry->name;
            frame = ({ __auto_type __r2l1 = (FontIcon_GetAnimLength(entry)); __auto_type __r2l2 = (icon); __auto_type __r2l3 = (entry); FontIcon_GetFrame(__r2l3, __r2l2, __r2l1, 0); });
            switch (icon->size) {
            case 0x20:
                dy = (max - 0x20) / 2 - 6;
                break;
            case 0x40:
                dy = (max - 0x40) / 2;
                break;
            case 0x80:
                dy = (max - 0x80) / 2 - 6;
                break;
            default:
                dy = (max - icon->size) / 2 - 6;
                break;
            }
            if (draw) {
                FontIcon_PutSprite(pkt, cmd, icon, frame, *x, *y + dy, entry->scale, cmd->color2, vramBase);
            }
            *x += (s32)((f32)icon->advance * entry->scale) + cmd->spacingX;
        } else {
            break;
        }
    }
    *str = p;
}


void FontTag_PadSequence(FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y,
                         u16 * __ptr32 __uptr *str, s32 vramBase, s32 draw) {
    u16 arg[4][32];
    u16 * __ptr32 __uptr p;
    s32 * __ptr32 __uptr padTypePtr;
    s32 padType;
    s32 total;
    s32 start;
    s32 max;
    u16 * __ptr32 __uptr s;
    FontIconEntry * __ptr32 __uptr entry;
    FontIconDef * __ptr32 __uptr icon;
    FontIconName * __ptr32 __uptr name;
    s32 frame;
    s32 dy;

    p = *str + def->len + 2;
    start = 0;
    padTypePtr = cmd->tagArg;
    FontTag_CopyArg(&p, arg[0], 0x1F, ',');
    p++;
    FontTag_CopyArg(&p, arg[1], 0x1F, ',');
    p++;
    FontTag_CopyArg(&p, arg[2], 0x1F, ',');
    p++;
    FontTag_CopyArg(&p, arg[3], 0x1F, '>');
    padType = *padTypePtr;
    total = FontIcon_GetTotalLength(arg[padType], padType);
    max = FontIcon_GetMaxSize(arg[padType], padType);
    for (s = arg[padType]; *s != 0; s += name->len) {
        entry = FontIcon_Find(s, padType);
        if (entry != 0) {
            icon = entry->icon;
            name = entry->name;
            frame = FontIcon_GetFrame(entry, icon, total, start);
            start += FontIcon_GetAnimLength(entry);
            switch (icon->size) {
            case 0x20:
                dy = (max - 0x20) / 2 - 6;
                break;
            case 0x40:
                dy = (max - 0x40) / 2;
                break;
            case 0x80:
                dy = (max - 0x80) / 2 - 6;
                break;
            default:
                dy = (max - icon->size) / 2 - 6;
                break;
            }
            if (draw) {
                FontIcon_PutSprite(pkt, cmd, icon, frame, *x, *y + dy, entry->scale, cmd->color2, vramBase);
            }
            *x += (s32)((f32)icon->advance * entry->scale) + cmd->spacingX;
        } else {
            break;
        }
    }
    *str = p;
}


void FontTag_Color(FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y, u16 * __ptr32 __uptr *str,
                   s32 vramBase, s32 draw) {
    u16 * __ptr32 __uptr p = *str + def->len;
    u16 * __ptr32 __uptr s = p + 2;
    u32 color;
    u32 hex;
    s32 i;
    u16 ch;

    if (FontTag_Match(s, D_002C6428, 3)) {
        color = saved->color;
        s = p + 5;
    } else {
        hex = 0;
        for (i = 7; i >= 0; i--) {
            ch = *s++;
            if ((u16)(ch - '0') < 10) {
                hex |= (ch - '0') << (i * 4);
            } else if ((u16)(ch - 'A') < 6) {
                hex |= (ch - 'A' + 10) << (i * 4);
            } else {
                return;
            }
        }
        color = (((hex >> 16) & 0xFF) | ((hex & 0xFF) << 16)) | (((hex >> 24) << 24) | (hex & 0xFF00));
    }
    if (draw) {
        cmd->color = color;
    }
    *str = s;
}


void FontTag_Ub0(FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x, s32 *y, u16 * __ptr32 __uptr *str,
                 s32 vramBase, s32 draw) {
    u16 * __ptr32 __uptr p = *str + def->len + 1;

    if (draw) {
        Font_DrawCharNow(pkt, cmd, x, y, 0xFF10);
    }
    *str = p;
}


void FontIcon_Init(void) {
    u32 * __ptr32 __uptr boot = gCommonRes->boot;

    gFontIconRes = (FontIconRes * __ptr32 __uptr )(boot + (boot[8] >> 2));
    Res_RelocateOffsets(&gFontIconRes, gFontIconRes, gFontIconRes);
    Font_SetBeginCallback(FontIcon_Begin);
    Font_SetTagCallback(FontTag_Handle, &gFontIconPadType);
}


void FontIcon_SetPadType(s32 padType) {
    gFontIconPadType = padType;
}


FontIconRes *FontIcon_GetRes(void) {
    return gFontIconRes;
}


FontIconDef *FontIcon_GetDefs(void) {
    return D_002C6838;
}


void FontIcon_ResetAnim(void) {
    gFontIconFrame = 0;
}


void FontIcon_Tick(s32 vsyncs) {
    if (vsyncs == 1) {
        if (!(gFontIconTick & 1)) {
            gFontIconFrame++;
        }
        gFontIconTick++;
    } else {
        gFontIconFrame++;
    }
}


s32 FontIcon_GetPadTagSize(u16 *str) {
    u16 arg[32];
    u16 * __ptr32 __uptr p;

    p = str + 5;
    FontTag_CopyArg(&p, arg, 0x1F, '>');
    return FontIcon_GetMaxSize(arg, gFontIconPadType);
}


void FontIcon_Stub23D1E0(void) {
}
