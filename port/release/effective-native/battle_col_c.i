# 1 "/src/src/battle/col_c.c"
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
# 1 "/src/src/battle/col_c.c" 2
# 10 "/src/src/battle/col_c.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 11 "/src/src/battle/col_c.c" 2
# 1 "include/battle/col_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/col_b.h" 2
# 29 "include/battle/col_b.h"
typedef struct CpVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) CpVec;


typedef struct CpVecA {
              f32 v[4];
} __attribute__((aligned(16))) CpVecA;


typedef struct CpBox {
               f32 min[3];
               f32 max[3];
} CpBox;


typedef struct CpSphere {
               CpVec pos;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} CpSphere;


typedef struct CpSeg {
               CpVec a;
               CpVec b;
} CpSeg;


typedef struct CpRay {
               CpVec origin;
               CpVec dir;
} CpRay;


typedef struct CpCapsule {
               CpVec a;
               CpVec b;
               f32 radius;
               f32 unk24[3];
} CpCapsule;




typedef struct CpTri {
               CpVec v[3];
               CpVec nrm;
} CpTri;


typedef struct CpSweep {
               CpCapsule cap;
               CpSphere sphere;
               CpVec delta;
               CpVec dir;
               f32 length;
} CpSweep;


typedef struct CpObb {
                CpVec center;
                CpVec half;
                CpVec axis[3];
                f32 mtx[4][4];
                CpVec local[8];
                CpVec world[8];
} CpObb;




typedef struct CbFontOut {
              u64 * __ptr32 __uptr p;
} CbFontOut;


typedef struct CbFontClip {
               u8 unk0[0x30];
               u16 x0;
               u16 y0;
               u16 x1;
               u16 y1;
} CbFontClip;


s32 ColLine2_Intersect(f32 *p, f32 *q, f32 *r, f32 *s, f32 *t);
s32 ColSweep_TestTri(CpSweep *sw, CpTri *tri, CpVec *pos, f32 *dist);
s32 ColSeg_TestTri(CpSeg *seg, CpTri *tri, CpVec *pos, f32 *dist);
s32 ColSphere_ContactObb(CpSphere *sph, CpObb *obb, CpVec *nrm, CpVec *pos, f32 *depth);
s32 ColSphere_TestObb(CpSphere *sph, CpObb *obb);
s32 ColSphere_TestRay(CpSphere *sph, CpRay *ray, f32 *t, CpVec *pos);
s32 ColSphere_TestLine(CpSphere *sph, CpVec *a, CpVec *b, s32 *count, f32 *t0, f32 *t1);
s32 ColSphere_TestSphere(CpSphere *a, CpSphere *b);
s32 ColSphere_ContactSphere(CpSphere *a, CpSphere *b, CpVec *nrm, CpVec *pos, f32 *depth);
s32 ColSphere_SweepSphere(CpSphere *a, CpSphere *b, CpVec *moveA, CpVec *moveB, f32 *t);
s32 ColSphere_SeparateSphere(CpSphere *a, CpSphere *b, CpVec *posA, CpVec *posB, CpVec *nrm);
f32 ColTri_DistSqPoint(CpVec *pt, CpTri *tri, f32 *s, f32 *t);
void ColTri_GetPoint(CpVec *out, CpTri *tri, f32 s, f32 t);
s32 ColSphere_TestTri(CpVec *pos, CpSphere *sph, CpTri *tri);
void ColBounds_OfCapsule(CpBox *box, CpCapsule *cap);
void ColBounds_OfSphere(CpBox *box, CpSphere *sph);
void ColRay_FromSeg(CpRay *ray, CpSeg *seg);
void ColBounds_AddSphere(CpBox *box, CpSphere *sph);
void ColBounds_OfObb(CpBox *box, CpObb *obb);
void ColBounds_OfSeg(CpBox *box, CpSeg *seg);
void ColCapsule_GetLongSeg(CpSeg *out, CpCapsule *cap);
void ColCapsule_GetLongSegDir(CpSeg *out, CpVec *dir, CpCapsule *cap);
void ColCapsule_GetBoundSphere(CpSphere *out, CpCapsule *cap);
s32 ColSeg_ClosestToSeg(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB);
f32 ColLine_DistSqPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out);
f32 ColLine_DistPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out);
void ColSeg_NearestOnLine(CpVec *a, CpVec *l, CpVec *b, s32 infinite, f32 epsSq, CpVec *out, f32 *param);
void ColSeg_NearestParallel(CpSeg *a, CpVec *la, CpSeg *b, CpVec *lb, s32 infinite, f32 epsSq, CpVec *onA,
                            CpVec *onB);
void ColSeg_AdjustNearest(CpVec *a, CpVec *la, CpVec *b, CpVec *lb, f32 epsSq, f32 s, f32 t, CpVec *onA,
                          CpVec *onB);
s32 ColSeg_Nearest(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB);
void ColCapsule_Set(CpCapsule *cap, CpVec *a, CpVec *b, f32 radius);
void ColSeg_GetMidpoint3(CpVec *out, CpSeg *seg);
void ColSweep_FromCapsule(CpSweep *sw, CpCapsule *cap);
void ColPlane_FromPoints(CpVec *plane, CpVec *a, CpVec *b, CpVec *c);
void ColPlane_ProjectPoint(CpVec *out, CpVec *plane, CpVec *pt);
f32 ColPlane_DistPoint(CpVec *plane, CpVec *pt);
void ColSeg_Set2(CpSeg *seg, CpVec *a, CpVec *b);
void ColSeg_Set(CpSeg *seg, CpVec *a, CpVec *b);
void ColSeg_GetMidpoint(CpSeg *seg, CpVec *out);
void ColSphere_Set(CpSphere *sph, CpVec *pos, f32 radius);
void ColTri_Set(CpTri *tri, CpVec *a, CpVec *b, CpVec *c, CpVec *nrm);
s32 ColTri_ContainsPoint(CpTri *tri, CpVec *pt);


s32 Font_IsInGsRange(s32 x0, s32 y0, s32 x1, s32 y1);
s32 Font_IsInClip(CbFontClip *clip, s32 x0, s32 y0, s32 x1, s32 y1);
void Font_BeginPacket(CbFontOut *out);
void Font_EndPacket(CbFontOut *out);
void Font_PutSprite(CbFontOut *out, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 rgba,
                    u64 tex0);
# 12 "/src/src/battle/col_c.c" 2

extern u64 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u64 *end);
extern void Gfx_PutDefaultEnv(CbFontOut *out);


s32 Font_IsInGsRange(s32 x0, s32 y0, s32 x1, s32 y1) {
    return x0 > 0 && x1 < 0x1000 && y0 > 0 && y1 < 0x1000;
}


s32 Font_IsInClip(CbFontClip *clip, s32 x0, s32 y0, s32 x1, s32 y1) {
    return clip->x0 < x1 && x0 < clip->x1 && clip->y0 < y1 && y0 < clip->y1;
}



void Font_BeginPacket(CbFontOut *out) {
    out->p = Dma_BeginDirect();
    Gfx_PutDefaultEnv(out);
    out->p[0] = 0x1000000000008005;
    out->p[1] = 0xE;
    out->p += 2;
    out->p[0] = 0;
    out->p[1] = 8;
    out->p += 2;
    out->p[0] = 0;
    out->p[1] = 0x47;
    out->p += 2;
    out->p[0] = 0x0000008000008080;
    out->p[1] = 0x3B;
    out->p += 2;
    out->p[0] = 0x00000001310000E0;
    out->p[1] = 0x4E;
    out->p += 2;
    out->p[0] = 0x156;
    out->p[1] = 0;
    out->p += 2;
}


void Font_EndPacket(CbFontOut *out) {
    Dma_EndDirect(out->p);
}



void Font_PutSprite(CbFontOut *out, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 rgba,
                    u64 tex0) {
    x0 += 0x700;
    x1 += 0x700;
    y0 += 0x720;
    y1 += 0x720;
    if (Font_IsInGsRange(x0, y0, x1, y1)) {
        out->p[0] = tex0;
        out->p[1] = (u64)rgba | ((u64)0x3F800000 << 32);
        out->p += 2;
        out->p[0] = (u64)(u0 * 16 + 8) | ((u64)(v0 * 16 + 8) << 16);
        out->p[1] = ((u64)x0 << 4) | ((u64)y0 << 20) | ((u64)0xFFFFFF0 << 32);
        out->p += 2;
        out->p[0] = (u64)(u1 * 16 + 8) | ((u64)(v1 * 16 + 8) << 16);
        out->p[1] = ((u64)x1 << 4) | ((u64)y1 << 20) | ((u64)0xFFFFFF0 << 32);
        out->p += 2;
    }
}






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
# 84 "/src/src/battle/col_c.c" 2
# 94 "/src/src/battle/col_c.c"
typedef struct FontCommonRes {
               u32 * __ptr32 __uptr boot;
} FontCommonRes;

extern FontCommonRes * __ptr32 __uptr gCommonRes;

extern void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
extern void Heap_Free(void *ptr);
extern void *memset(void *dst, s32 value, u32 size);
extern void Tex_Upload(FontTex *tex, u32 tbp, s32 cbp);
extern void TexFile_UploadAll(void *res, void *tex, void *tex2);







extern FontCursor gFontCursor;
extern FontStyle gFontStyle;
extern s32 gFontReady;
extern s32 gFontEnabled;
extern s32 gFontGlyphGap;
extern s32 gFontLineHeight;
extern FontSlot * __ptr32 __uptr gFontSlots;
extern FontCursor * __ptr32 __uptr gFontCursorStack;
extern FontStyle * __ptr32 __uptr gFontStyleStack;
extern FontCmd * __ptr32 __uptr gFontCmds;
extern s32 gFontCursorDepth;
extern s32 gFontStyleDepth;
extern s32 gFontCmdCount;
extern s32 gFontCmdMax;

void Font_InitEx(s32 unused, s32 maxCmds);
void Font_Flush(s32 first);
s32 Font_MeasureWidthEx(void *str, s32 kind, f32 scale);
s32 Font_CountLinesEx(void *str, s32 kind);
s32 Font_GetGlyphHeight(void);
void Font_AddCmd(s32 arg, s32 digits, s32 kind);
FontCmd *Font_AddCmdAt(s32 x, s32 y, s32 arg, s32 digits, s32 kind);
void Font_Home(void);
void Font_DrawCmd(u64 * __ptr32 __uptr *pkt, FontCmd *cmd);
s32 Font_DrawChar(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 *x, s32 *y, u16 ch, void *next);
s32 Font_AlignLine(FontCmd *cmd, s32 x, void *str);
s32 Font_MeasureLine(FontCmd *cmd, void *str);
s32 Font_MeasureChar(FontCmd *cmd, s32 *width, u16 ch);
void Font_AdvanceCursor(FontCmd *cmd);
s32 Font_AdvanceChar(FontCmd *cmd, s32 *x, s32 *y, u16 ch);
s32 Font_CharSize(s32 kind);
u16 Font_ReadChar(s32 kind, void *p);
s32 Font_IsNewline(u16 ch);
s32 Font_CountDigits(s32 value);
s32 Font_Pow10(s32 digits);
FontGlyph *Font_FindGlyph(u16 ch, FontSlot * __ptr32 __uptr *slotOut);
FontGlyph *Font_SearchGlyph(FontSlot *slot, u16 ch);
FontCmd *Font_AllocCmd(void);
void Font_SetCmdCount(s32 count);
FontCmd *Font_NewCmd(s32 arg, s32 digits, s32 x, s32 y, s32 homeX, s32 kind);
void Font_SetFont(s32 slot, FontData *data);
s32 Font_DrawGlyph(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 x, s32 y, u16 ch);


void Font_PutScissor(u64 * __ptr32 __uptr *pkt, FontCmd *cmd) {
    s32 x0 = cmd->clipX0;
    s32 y0 = cmd->clipY0;
    s32 x1 = cmd->clipX1 - 1;
    s32 y1 = cmd->clipY1 - 1;

    (*pkt)[0] = 0x1000000000008001;
    (*pkt)[1] = 0xE;
    *pkt += 2;
    (*pkt)[0] = (u64)x0 | ((u64)x1 << 16) | ((u64)y0 << 32) | ((u64)y1 << 48);
    (*pkt)[1] = 0x40;
    *pkt += 2;
}


void Font_OpenSpriteTag(u64 * __ptr32 __uptr *pkt, u64 * __ptr32 __uptr *tag) {
    *tag = *pkt;
    (*pkt)[0] = 0x6400000000008000;
    (*pkt)[1] = 0x535316;
    *pkt += 2;
}


void Font_CloseSpriteTag(u64 * __ptr32 __uptr *pkt, u64 * __ptr32 __uptr *tag) {
    *(u16 * __ptr32 __uptr )*tag = ((*pkt - *tag) - 2) / 6;
}


u64 Font_MakeTex0(FontSlot *slot, s32 clut) {
    u64 tex0 = slot->data->tex->tex0;

    tex0 |= (u64)(slot->cbp + clut) << 37;
    tex0 |= slot->tbp;
    return tex0 | 0x400000000;
}


void Font_UploadTexture(FontSlot *slot) {

    {


        extern void MenuText_RegisterGlyphs(int tbp, int cbp, const void *glyphs, int count, int lineHeight);
        MenuText_RegisterGlyphs(slot->tbp, slot->cbp, slot->data->glyphs, slot->data->glyphCount, slot->lineHeight);
    }

    Tex_Upload(slot->data->tex, slot->tbp, slot->cbp);
}


void Font_Init(s32 unused) {
    Font_InitEx(unused, 0x78);
}


void Font_InitEx(s32 unused, s32 maxCmds) {
    u32 * __ptr32 __uptr boot;

    gFontReady = 1;
    gFontEnabled = 1;
    gFontCursor.homeX = 16;
    gFontCursor.homeY = 16;
    gFontCursor.x = 16;
    gFontCursor.y = 16;
    gFontStyle.scaleX = 0x800000p-23f;
    gFontStyle.scaleY = 0x800000p-23f;
    gFontStyle.scale = 0x800000p-23f;
    gFontStyle.color = 0x80FFFFFF;
    gFontStyle.color2 = 0x80808080;
    gFontStyle.spacingX = 0;
    gFontStyle.spacingY = 0;
    gFontStyle.align = 0;
    gFontStyle.flags = 0;
    gFontStyle.shadowMode = 0;
    gFontStyle.shadowColor = 0x80808080;
    gFontStyle.shadowDx = 1;
    gFontStyle.shadowDy = 2;
    gFontStyle.clipX0 = 0;
    gFontStyle.clipY0 = 0;
    gFontStyle.clipX1 = 0x1FF;
    gFontStyle.clipY1 = 0x1BF;
    gFontStyle.userFlags = 0;
    gFontStyle.begin = 0;
    gFontStyle.tag = 0;
    gFontStyle.tagArg = 0;
    gFontSlots = Heap_Alloc(7 * sizeof(FontSlot), 0x20, 0, 2);
    gFontCursorStack = Heap_Alloc(5 * sizeof(FontCursor), 0x20, 0, 2);
    gFontStyleStack = Heap_Alloc(5 * sizeof(FontStyle), 0x20, 0, 2);
    gFontCmds = Heap_Alloc(maxCmds * sizeof(FontCmd), 0x20, 0, 2);
    gFontCursorDepth = 0;
    gFontCmdMax = maxCmds;
    gFontStyleDepth = 0;
    gFontCmdCount = 0;
    memset(gFontSlots, 0, 7 * sizeof(FontSlot));
    boot = gCommonRes->boot;
    Font_SetFont(0, (FontData * __ptr32 __uptr )(boot + (boot[1] >> 2)));
    Font_SetFont(1, (FontData * __ptr32 __uptr )(boot + (boot[2] >> 2)));
}


void Font_Term(void) {
    if (gFontSlots != 0) {
        Heap_Free(gFontSlots);
        gFontSlots = 0;
    }
    if (gFontCursorStack != 0) {
        Heap_Free(gFontCursorStack);
        gFontCursorStack = 0;
    }
    if (gFontStyleStack != 0) {
        Heap_Free(gFontStyleStack);
        gFontStyleStack = 0;
    }
    if (gFontCmds != 0) {
        Heap_Free(gFontCmds);
        gFontCmds = 0;
    }
    gFontReady = 0;
    gFontEnabled = 0;
}





s32 Font_DrawCharNow(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 *x, s32 *y, u16 ch) {
    if (ch != 0 && !Font_IsNewline(ch)) {
        return Font_DrawChar(pkt, cmd, x, y, ch, 0);
    }
}


void Font_FlushAll(void) {
    Font_Flush(0);
}




void Font_Flush(s32 first) {
    u64 * __ptr32 __uptr pkt;
    u64 * __ptr32 __uptr tag;
    s32 vram = 0x3838;
    FontSlot * __ptr32 __uptr slot;
    FontCmd * __ptr32 __uptr cmd;
    s32 i;

    if (gFontReady && gFontEnabled && first < gFontCmdCount) {
        slot = gFontSlots;
        for (i = 0; i < 7; i++, slot++) {
            if (slot->data != 0) {
                Font_UploadTexture(slot);
            }
        }
        cmd = &gFontCmds[first];
        for (i = first; i < gFontCmdCount; i++, cmd++) {
            if (cmd->begin != 0) {
                cmd->vramBase = vram;
                vram += ((__typeof__(*(cmd->begin)) *)(cmd->begin))(vram);
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt))Font_BeginPacket))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt))Font_BeginPacket)))(&pkt);
        cmd = &gFontCmds[first];
        for (i = first; i < gFontCmdCount; i++, cmd++) {
            Font_PutScissor(&pkt, cmd);
            Font_OpenSpriteTag(&pkt, &tag);
            Font_DrawCmd(&pkt, cmd);
            Font_CloseSpriteTag(&pkt, &tag);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt))Font_EndPacket))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt))Font_EndPacket)))(&pkt);
        Font_Home();
        Font_SetCmdCount(first);
    }
}


s32 Font_GetCmdCount(void) {
    return gFontCmdCount;
}


void Font_SetEnabled(s32 enabled) {
    if (gFontReady) {
        gFontEnabled = enabled;
    }
}


s32 Font_IsEnabled(void) {
    return gFontEnabled;
}


s32 Font_GetLineHeight(void) {
    return gFontLineHeight;
}


s32 Font_GetGlyphHeight(void) {
    return gFontLineHeight;
}


s32 Font_MeasureWidthEx(void *str, s32 kind, f32 scale) {
    FontStyle * __ptr32 __uptr style = &gFontStyle;
    s32 max = 0;
    s32 width = 0;
    s32 gap = gFontGlyphGap + style->spacingX;
    u16 ch;
    FontGlyph * __ptr32 __uptr glyph;

    while (1) {
        ch = Font_ReadChar(kind, str);
        str = (u8 * __ptr32 __uptr )str + Font_CharSize(kind);
        if (ch == 0) {
            break;
        }
        if (Font_IsNewline(ch)) {
            if (style->flags & 1) {
                break;
            }
            width = 0;
        } else {
            glyph = Font_FindGlyph(ch, 0);
            if (glyph != 0) {
                width += (s32)((f32)((glyph->u >> 10) & 0x1F) * style->scaleX * scale * style->scale) + gap;
                if (max < width) {
                    max = width;
                }
            }
        }
    }
    return max - gap;
}


s32 Font_GetWidth(u16 *str) {
    return Font_MeasureWidthEx(str, 0, 0x800000p-23f);
}


s32 Font_GetWidthAscii(char *str) {
    return Font_MeasureWidthEx(str, 1, 0x800000p-23f);
}


f32 Font_FitScale(u16 *str, s32 width) {
    f32 step = 0xa3d70ap-30f;
    f32 scale = 0x800000p-23f;

    while (step < scale) {
        if (Font_MeasureWidthEx(str, 0, scale) < width) {
            break;
        }
        scale -= step;
    }
    return scale;
}


s32 Font_CountLinesEx(void *str, s32 kind) {
    s32 lines = 1;
    u16 ch;

    for (;;) {
        ch = Font_ReadChar(kind, str);
        str = (u8 * __ptr32 __uptr )str + Font_CharSize(kind);
        if (ch == 0) {
            break;
        }
        if (Font_IsNewline(ch)) {
            lines++;
        }
    }
    return lines;
}


s32 Font_GetHeight(u16 *str) {
    FontStyle * __ptr32 __uptr style = &gFontStyle;
    s32 lines = Font_CountLinesEx(str, 0);

    return lines * ((s32)((f32)Font_GetGlyphHeight() * style->scaleY * style->scale) + style->spacingY) -
           style->spacingY;
}


s32 Font_GetHeightAscii(char *str) {
    s32 lines = Font_CountLinesEx(str, 1);

    return lines * Font_GetGlyphHeight();
}


s32 Font_CountLines(u16 *str) {
    return Font_CountLinesEx(str, 0);
}


s32 Font_CountLinesAscii(char *str) {
    return Font_CountLinesEx(str, 1);
}


void Font_AddCmd(s32 arg, s32 digits, s32 kind) {
    Font_AdvanceCursor(Font_NewCmd(arg, digits, gFontCursor.x, gFontCursor.y, gFontCursor.homeX, kind));
}


FontCmd *Font_AddCmdAt(s32 x, s32 y, s32 arg, s32 digits, s32 kind) {
    return Font_NewCmd(arg, digits, x, y, x, kind);
}


void Font_Print(u16 *str) {
    Font_AddCmd((s32)str, 0, 0);
}


void Font_PrintAt(s32 x, s32 y, u16 *str) {
    Font_AddCmdAt(x, y, (s32)str, 0, 0);
}


void Font_PutChar(u16 ch) {
    Font_AddCmd(ch, 0, 2);
}


void Font_PutCharAt(s32 x, s32 y, u16 ch) {
    Font_AddCmdAt(x, y, ch, 0, 2);
}


void Font_PrintAscii(char *str) {
    Font_AddCmd((s32)str, 0, 1);
}


void Font_PrintAsciiAt(s32 x, s32 y, char *str) {
    Font_AddCmdAt(x, y, (s32)str, 0, 1);
}


void Font_PutAsciiChar(s8 ch) {
    Font_AddCmd(ch, 0, 3);
}


void Font_PutAsciiCharAt(s32 x, s32 y, s8 ch) {
    Font_AddCmdAt(x, y, ch, 0, 3);
}


void Font_PrintNum(s32 value, s32 digits) {
    if (digits == 0) {
        digits = Font_CountDigits(value);
    }
    Font_AddCmd(value, digits, 4);
}


void Font_PrintNumAt(s32 x, s32 y, s32 value, s32 digits) {
    if (digits == 0) {
        digits = Font_CountDigits(value);
    }
    Font_AddCmdAt(x, y, value, digits, 4);
}


void Font_SetCursorState(FontCursor *cursor) {
    gFontCursor = *cursor;
}


void Font_PushCursor(void) {
    gFontCursorStack[gFontCursorDepth] = gFontCursor;
    gFontCursorDepth++;
}


void Font_PopCursor(void) {
    gFontCursorDepth--;
    gFontCursor = gFontCursorStack[gFontCursorDepth];
}


void Font_SetHome(s32 x, s32 y) {
    gFontCursor.homeX = x;
    gFontCursor.homeY = y;
    Font_Home();
}


void Font_GetHome(s32 *x, s32 *y) {
    *x = gFontCursor.homeX;
    *y = gFontCursor.homeY;
}


void Font_SetCursor(s32 x, s32 y) {
    gFontCursor.x = x;
    gFontCursor.y = y;
}


void Font_GetCursor(s32 *x, s32 *y) {
    *x = gFontCursor.x;
    *y = gFontCursor.y;
}


void Font_Home(void) {
    gFontCursor.x = gFontCursor.homeX;
    gFontCursor.y = gFontCursor.homeY;
}


void Font_NewLine(void) {
    gFontCursor.x = gFontCursor.homeX;
    gFontCursor.y += (s32)((f32)(gFontLineHeight + gFontStyle.spacingY) * (gFontStyle.scaleY * gFontStyle.scale));
}


void Font_SetStyle(FontStyle *style) {
    gFontStyle = *style;
}


FontStyle *Font_GetStyle(void) {
    return &gFontStyle;
}


void Font_PushStyle(void) {
    gFontStyleStack[gFontStyleDepth] = gFontStyle;
    gFontStyleDepth++;
}


void Font_PopStyle(void) {
    gFontStyleDepth--;
    gFontStyle = gFontStyleStack[gFontStyleDepth];
}


void Font_SetColor(u32 color) {
    gFontStyle.color = color;
}

u32 Font_GetColor(void) {
    return gFontStyle.color;
}


void Font_SetScale(f32 scale) {
    gFontStyle.scale = scale;
}

f32 Font_GetScale(void) {
    return gFontStyle.scale;
}


void Font_SetScaleXY(f32 x, f32 y) {
    gFontStyle.scaleX = x;
    gFontStyle.scaleY = y;
}

void Font_GetScaleXY(f32 *x, f32 *y) {
    *x = gFontStyle.scaleX;
    *y = gFontStyle.scaleY;
}


void Font_SetSpacing(s32 x, s32 y) {
    gFontStyle.spacingX = x;
    gFontStyle.spacingY = y;
}

void Font_GetSpacing(s32 *x, s32 *y) {
    *x = gFontStyle.spacingX;
    *y = gFontStyle.spacingY;
}


void Font_SetClip(s32 x0, s32 y0, s32 x1, s32 y1) {
    gFontStyle.clipX0 = x0;
    gFontStyle.clipY0 = y0;
    gFontStyle.clipX1 = x1;
    gFontStyle.clipY1 = y1;
}

void Font_GetClip(s32 *x0, s32 *y0, s32 *x1, s32 *y1) {
    *x0 = gFontStyle.clipX0;
    *y0 = gFontStyle.clipY0;
    *x1 = gFontStyle.clipX1;
    *y1 = gFontStyle.clipY1;
}


void Font_SetAlign(s32 align) {
    gFontStyle.align = align;
}

s32 Font_GetAlign(void) {
    return gFontStyle.align;
}


void Font_SetFlags(s32 flags) {
    gFontStyle.flags = flags;
}

s32 Font_GetFlags(void) {
    return gFontStyle.flags;
}


void Font_SetShadowMode(s32 mode) {
    gFontStyle.shadowMode = mode;
}

s32 Font_GetShadowMode(void) {
    return gFontStyle.shadowMode;
}


void Font_SetShadowColor(u32 color) {
    gFontStyle.shadowColor = color;
}

u32 Font_GetShadowColor(void) {
    return gFontStyle.shadowColor;
}


void Font_SetShadowOffset(s32 dx, s32 dy) {
    gFontStyle.shadowDx = dx;
    gFontStyle.shadowDy = dy;
}

void Font_GetShadowOffset(s32 *dx, s32 *dy) {
    *dx = gFontStyle.shadowDx;
    *dy = gFontStyle.shadowDy;
}


void Font_SetColorRGBA(u8 r, u8 g, u8 b, s32 a) {
    gFontStyle.color = (r | (a << 24)) | ((b << 16) | (g << 8));
}


void Font_SetColor2RGBA(u8 r, u8 g, u8 b, s32 a) {
    gFontStyle.color2 = (r | (a << 24)) | ((b << 16) | (g << 8));
}


void Font_SetShadowColorRGBA(u8 r, u8 g, u8 b, s32 a) {
    gFontStyle.shadowColor = (r | (a << 24)) | ((b << 16) | (g << 8));
}


void Font_SetBeginCallback(FontBeginFn fn) {
    gFontStyle.begin = fn;
}


void Font_SetTagCallback(FontTagFn fn, void *arg) {
    gFontStyle.tag = fn;
    gFontStyle.tagArg = arg;
}


void Font_ChangeUserFlags(s32 mask, s32 set) {
    gFontStyle.userFlags = (gFontStyle.userFlags & mask) | set;
}

s32 Font_GetUserFlags(void) {
    return gFontStyle.userFlags;
}


void Font_DrawCmd(u64 * __ptr32 __uptr *pkt, FontCmd *cmd) {
    FontCmd saved;
    s32 x;
    s32 y;
    void * __ptr32 __uptr str;
    s32 kind;
    s32 vram;
    u16 ch;
    s32 div;
    s32 i;

    x = cmd->x;
    y = cmd->y;
    kind = cmd->kind;
    vram = cmd->vramBase;
    if (pkt != 0) {
        saved = *cmd;
        switch (kind) {
        case 0:
        case 1:
            str = (void * __ptr32 __uptr )cmd->arg;
            x = Font_AlignLine(cmd, x, str);
            do {
                if (kind == 0 && cmd->tag != 0) {
                    ((__typeof__(*(cmd->tag)) *)(cmd->tag))(pkt, cmd, &saved, &x, &y, (u16 * __ptr32 __uptr * __ptr32 __uptr )&str, vram, 1);
                }
                ch = Font_ReadChar(kind, str);
                str = (u8 * __ptr32 __uptr )str + Font_CharSize(kind);
            } while (!Font_DrawChar(pkt, cmd, &x, &y, ch, str));
            break;
        case 2:
        case 3:
            ch = cmd->arg;
            x = Font_AlignLine(cmd, x, 0);
            Font_DrawChar(pkt, cmd, &x, &y, ch, 0);
            break;
        case 4:
            x = Font_AlignLine(cmd, x, 0);
            div = Font_Pow10(cmd->digits);
            for (i = 0; i < cmd->digits; i++) {
                Font_DrawChar(pkt, cmd, &x, &y, (cmd->arg / div) % 10 + '0', 0);
                div /= 10;
            }
            break;
        }
    }
}


s32 Font_DrawChar(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 *x, s32 *y, u16 ch, void *next) {
    s32 done = 0;

    if (ch == 0) {
        done = 1;
    } else if (Font_IsNewline(ch)) {
        *x = Font_AlignLine(cmd, cmd->homeX, next);
        *y += (s32)((f32)(gFontLineHeight + cmd->spacingY) * cmd->scaleY);
        if (cmd->flags & 1) {
            done = 1;
        }
    } else {
        *x += Font_DrawGlyph(pkt, cmd, *x, *y, ch);
    }
    return done;
}


s32 Font_AlignLine(FontCmd *cmd, s32 x, void *str) {
    switch (cmd->align) {
    case 1:
        x -= Font_MeasureLine(cmd, str) / 2;
        break;
    case 0:
        break;
    case 2:
        x -= Font_MeasureLine(cmd, str);
        break;
    }
    return x;
}


s32 Font_MeasureLine(FontCmd *cmd, void *str) {
    s32 width;
    s32 kind;
    u16 ch;
    s32 div;
    s32 i;

    kind = cmd->kind;
    width = 0;
    switch (kind) {
    case 0:
    case 1:
        do {
            ch = Font_ReadChar(kind, str);
            str = (u8 * __ptr32 __uptr )str + Font_CharSize(kind);
        } while (!Font_MeasureChar(cmd, &width, ch));
        break;
    case 2:
    case 3:
        Font_MeasureChar(cmd, &width, cmd->arg);
        break;
    case 4:
        div = Font_Pow10(cmd->digits);
        for (i = 0; i < cmd->digits; i++) {
            Font_MeasureChar(cmd, &width, (cmd->arg / div) % 10 + '0');
            div /= 10;
        }
        break;
    }
    return width;
}


s32 Font_MeasureChar(FontCmd *cmd, s32 *width, u16 ch) {
    s32 done = 0;
    FontGlyph * __ptr32 __uptr glyph;

    if (ch == 0) {
        done = 1;
    } else if (Font_IsNewline(ch)) {
        done = 1;
    } else {
        glyph = Font_FindGlyph(ch, 0);
        if (glyph != 0) {
            *width += (s32)((f32)((glyph->u >> 10) & 0x1F) * cmd->scaleX) + (cmd->spacingX + gFontGlyphGap);
        }
    }
    return done;
}


void Font_AdvanceCursor(FontCmd *cmd) {
    s32 x;
    s32 y;
    s32 kind;
    void * __ptr32 __uptr str;
    u16 ch;
    s32 div;
    s32 i;

    kind = cmd->kind;
    x = gFontCursor.x;
    y = gFontCursor.y;
    switch (kind) {
    case 0:
    case 1:
        str = (void * __ptr32 __uptr )cmd->arg;
        do {
            ch = Font_ReadChar(kind, str);
            str = (u8 * __ptr32 __uptr )str + Font_CharSize(kind);
        } while (!Font_AdvanceChar(cmd, &x, &y, ch));
        break;
    case 2:
    case 3:
        Font_AdvanceChar(cmd, &x, &y, cmd->arg);
        break;
    case 4:
        div = Font_Pow10(cmd->digits);
        for (i = 0; i < cmd->digits; i++) {
            Font_AdvanceChar(cmd, &x, &y, (cmd->arg / div) % 10 + '0');
            div /= 10;
        }
        break;
    }
    gFontCursor.x = x;
    gFontCursor.y = y;
}


s32 Font_AdvanceChar(FontCmd *cmd, s32 *x, s32 *y, u16 ch) {
    s32 done = 0;
    FontGlyph * __ptr32 __uptr glyph;

    if (ch == 0) {
        done = 1;
    } else if (Font_IsNewline(ch)) {
        *x = gFontCursor.homeX;
        *y += (s32)((f32)(gFontLineHeight + cmd->spacingY) * cmd->scaleY);
        if (cmd->flags & 1) {
            done = 1;
        }
    } else {
        glyph = Font_FindGlyph(ch, 0);
        if (glyph != 0) {
            *x += (s32)((f32)((glyph->u >> 10) & 0x1F) * cmd->scaleX) + (cmd->spacingX + gFontGlyphGap);
        }
    }
    return done;
}


s32 Font_CharSize(s32 kind) {
    s32 size;

    switch (kind) {
    case 0:
        size = 2;
        break;
    case 1:
        size = 1;
        break;
    default:
        size = 2;
        break;
    }
    return size;
}


u16 Font_ReadChar(s32 kind, void *p) {
    switch (kind) {
    case 0:
        return *(u16 * __ptr32 __uptr )p;
    case 1:
        return *(s8 * __ptr32 __uptr )p;
    default:
        return *(u16 * __ptr32 __uptr )p;
    }
}


s32 Font_IsNewline(u16 ch) {
    s32 result = 0;

    if (ch == '\n' || ch == '\r') {
        result = 1;
    }
    return result;
}


s32 Font_CountDigits(s32 value) {
    s32 limit = 10;
    s32 n;

    for (n = 1; n < 10; n++) {
        if (value < limit) {
            break;
        }
        limit *= 10;
    }
    return n;
}


s32 Font_Pow10(s32 digits) {
    s32 result = 1;
    s32 i;

    for (i = 1; i < digits; i++) {
        result *= 10;
    }
    return result;
}


FontGlyph *Font_FindGlyph(u16 ch, FontSlot * __ptr32 __uptr *slotOut) {
    FontGlyph * __ptr32 __uptr glyph = 0;
    FontSlot * __ptr32 __uptr slot = gFontSlots;
    s32 i;

    for (i = 0; i < 7; i++, slot++) {
        if (slot->data != 0) {
            glyph = Font_SearchGlyph(slot, ch);
            if (glyph != 0) {
                if (slotOut != 0) {
                    *slotOut = slot;
                }
                break;
            }
        }
    }
    if (glyph == 0 && ch == 0xA0) {
        glyph = Font_FindGlyph(' ', slotOut);
    }
    return glyph;
}


FontGlyph *Font_SearchGlyph(FontSlot *slot, u16 ch) {
    s32 lo = 0;
    s32 hi = slot->data->glyphCount - 1;
    FontGlyph * __ptr32 __uptr glyphs = slot->data->glyphs;
    FontGlyph * __ptr32 __uptr glyph;
    s32 mid;

    while (lo <= hi) {
        mid = lo + (hi - lo) / 2;
        glyph = (FontGlyph * __ptr32 __uptr )(mid * sizeof(FontGlyph) + (u32)glyphs);
        if (glyph->code < ch) {
            lo = mid + 1;
        } else if (ch < glyph->code) {
            hi = mid - 1;
        } else if (glyph->code == ch) {
            return glyph;
        }
    }
    return 0;
}


FontCmd *Font_AllocCmd(void) {
    return &gFontCmds[gFontCmdCount++];
}


void Font_SetCmdCount(s32 count) {
    gFontCmdCount = count;
}


FontCmd *Font_NewCmd(s32 arg, s32 digits, s32 x, s32 y, s32 homeX, s32 kind) {
    FontCmd * __ptr32 __uptr cmd = Font_AllocCmd();

    cmd->arg = arg;
    cmd->x = x;
    cmd->y = y;
    cmd->digits = digits;
    cmd->homeX = homeX;
    cmd->kind = kind;
    cmd->scaleX = gFontStyle.scaleX * gFontStyle.scale;
    cmd->scaleY = gFontStyle.scaleY * gFontStyle.scale;
    cmd->spacingX = gFontStyle.spacingX;
    cmd->spacingY = gFontStyle.spacingY;
    cmd->color = gFontStyle.color;
    cmd->color2 = gFontStyle.color2;
    cmd->align = gFontStyle.align;
    cmd->flags = gFontStyle.flags;
    cmd->clipX0 = gFontStyle.clipX0;
    cmd->clipY0 = gFontStyle.clipY0;
    cmd->clipX1 = gFontStyle.clipX1;
    cmd->clipY1 = gFontStyle.clipY1;
    cmd->userFlags = gFontStyle.userFlags;
    cmd->shadowMode = gFontStyle.shadowMode;
    cmd->shadowColor = gFontStyle.shadowColor;
    cmd->shadowDx = gFontStyle.shadowDx;
    cmd->shadowDy = gFontStyle.shadowDy;
    cmd->begin = gFontStyle.begin;
    cmd->tag = gFontStyle.tag;
    cmd->tagArg = gFontStyle.tagArg;
    cmd->vramBase = -1;

    {
        extern void PortA11y_FontText(s32 kind, s32 arg, s32 flags);
        PortA11y_FontText(kind, arg, cmd->flags);
    }

    return cmd;
}


void Font_SetFont(s32 slot, FontData *data) {
    FontTex * __ptr32 __uptr tex;
    FontSlot * __ptr32 __uptr s;

    if ((u32)data->tex < (u32)data) {
        tex = (FontTex * __ptr32 __uptr )((u32)data->tex + (u32)data);
        data->tex = tex;
        data->glyphs = (FontGlyph * __ptr32 __uptr )((u32)data->glyphs + (u32)data);
        tex->pixelsPtr = tex->pixels + (s32)data;
        tex->clutPtr = tex->clut + (s32)data;
    }
    s = &gFontSlots[slot];
    s->cbp = slot * 0x208 + 0x2A00;
    s->tbp = slot * 0x208 + 0x2A08;
    s->data = data;
    s->unk0C = data->unk1C;
    s->lineHeight = data->lineHeight;
    gFontGlyphGap = 0;
    gFontLineHeight = data->lineHeight;
}


s32 Font_DrawGlyph(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 x, s32 y, u16 ch) {
    FontSlot * __ptr32 __uptr slot;
    u32 color;
    u32 shadowColor;
    FontGlyph * __ptr32 __uptr glyph;
    u64 tex0;
    s32 u0;
    s32 v0;
    s32 u1;
    s32 v1;
    s32 w;
    s32 h;
    s32 x1;
    s32 y1;
    s32 sx0;
    s32 sy0;
    s32 sx1;
    s32 sy1;
    s32 dx;
    s32 dy;
    s32 i;

    color = cmd->color;
    shadowColor = cmd->shadowColor;
    glyph = Font_FindGlyph(ch, &slot);
    if (glyph == 0) {
        return 0;
    }
    sx0 = 0;
    sy0 = 0;
    w = (glyph->u >> 10) & 0x1F;
    h = (glyph->v >> 10) & 0x1F;
    u0 = glyph->u & 0x3FF;
    v0 = glyph->v & 0x3FF;
    x1 = x + (s32)((f32)w * cmd->scaleX);
    y1 = y + (s32)((f32)h * cmd->scaleY);
    u1 = u0 + w;
    v1 = v0 + h;
    sx1 = 0;
    sy1 = 0;
    tex0 = Font_MakeTex0(slot, ((glyph->v >> 15) << 1) + (glyph->u >> 15));
    dx = cmd->shadowDx;
    dy = cmd->shadowDy;
    switch (cmd->shadowMode) {
    case 1:
        sx0 = x + dx;
        sy0 = y + dy;
        sx1 = x1 + dx;
        sy1 = y1 + dy;
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip))) *)(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip)))(cmd, sx0, sy0, sx1, sy1)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite)))(pkt, sx0, sy0, sx1, sy1, u0, v0, u1, v1, shadowColor, tex0);
        }
        break;
    case 2:
        for (i = 0; i < 8; i++) {
            switch (i) {
            case 0:
                sx0 = x + dx;
                sy0 = y + dy;
                sx1 = x1 + dx;
                sy1 = y1 + dy;
                break;
            case 1:
                sx0 = x - dx;
                sy0 = y + dy;
                sx1 = x1 - dx;
                sy1 = y1 + dy;
                break;
            case 2:
                sx0 = x + dx;
                sy0 = y - dy;
                sx1 = x1 + dx;
                sy1 = y1 - dy;
                break;
            case 3:
                sx0 = x - dx;
                sy0 = y - dy;
                sx1 = x1 - dx;
                sy1 = y1 - dy;
                break;
            case 4:
                sx0 = x + dx;
                sy0 = y;
                sx1 = x1 + dx;
                sy1 = y1;
                break;
            case 5:
                sx0 = x - dx;
                sy0 = y;
                sx1 = x1 - dx;
                sy1 = y1;
                break;
            case 6:
                sx0 = x;
                sy0 = y + dy;
                sx1 = x1;
                sy1 = y1 + dy;
                break;
            case 7:
                sx0 = x;
                sy0 = y - dy;
                sx1 = x1;
                sy1 = y1 - dy;
                break;
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip))) *)(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip)))(cmd, sx0, sy0, sx1, sy1)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite)))(pkt, sx0, sy0, sx1, sy1, u0, v0, u1, v1, shadowColor, tex0);
            }
        }
        break;
    case 3:
        for (i = 0; i < 4; i++) {
            switch (i) {
            case 0:
                sx0 = x - dx;
                sy0 = y - dy;
                sx1 = x1 - dx;
                sy1 = y1 + dy;
                break;
            case 1:
                sx0 = x + dx;
                sy0 = y - dy;
                sx1 = x1 + dx;
                sy1 = y1 + dy;
                break;
            case 2:
                sx0 = x - dx;
                sy0 = y - dy;
                sx1 = x1 + dx;
                sy1 = y1 - dy;
                break;
            case 3:
                sx0 = x - dx;
                sy0 = y + dy;
                sx1 = x1 + dx;
                sy1 = y1 + dy;
                break;
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip))) *)(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip)))(cmd, sx0, sy0, sx1, sy1)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite)))(pkt, sx0, sy0, sx1, sy1, u0, v0, u1, v1, shadowColor, tex0);
            }
        }
        break;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip))) *)(((s32 (* __ptr32 __uptr )(FontCmd *cmd, s32 x0, s32 y0, s32 x1, s32 y1))Font_IsInClip)))(cmd, x, y, x1, y1)) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite))) *)(((void (* __ptr32 __uptr )(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color, u64 tex0))Font_PutSprite)))(pkt, x, y, x1, y1, u0, v0, u1, v1, color, tex0);
    }
    return (s32)((f32)((glyph->u >> 10) & 0x1F) * cmd->scaleX) + gFontGlyphGap + cmd->spacingX;
}
