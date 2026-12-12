# 1 "/src/src/sys/gfxm_c.c"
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
# 1 "/src/src/sys/gfxm_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_c.c" 2





# 1 "include/sys/gfxm_c.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_c.h" 2
# 1 "include/sys/gfxm_b_c.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_b_c.h" 2


typedef struct FlashHeader {
               u8 magic[4];
               char kind[4];
} FlashHeader;


typedef struct FlashTag {
               u8 code;
               u8 unk01;
               u16 count;
               u32 size;
} FlashTag;


typedef struct FlashMtx {
    f32 m[9];
} FlashMtx;

s32 Flash_CheckHeader(u8 *data);
u8 *Flash_FindTag(u8 *data, u8 code);
u8 *Flash_SkipRecords(u8 *tag, u16 count);
u8 *Flash_GetRecord(u8 *data, u8 code, u16 index);
s32 Flash_GetRecordCount(u8 *data, u8 code);
u8 *Flash_SkipNamed(u8 *p, u32 count);
s32 Flash_FindName(u8 *p, char *name);
void Flash_ReadString(char *dst, u8 *p, s32 *ofs);
u32 Flash_ReadBits(u8 *data, u32 *bitPos, u8 bits);
s32 Flash_ReadSBits(u8 *data, u32 *bitPos, u8 bits);
void Flash_MtxIdentity(FlashMtx *m);
void Flash_ReadMtx(u8 *data, FlashMtx *m, s32 *ofs);
# 6 "include/sys/gfxm_c.h" 2
# 1 "include/sys/gfxm_b_b.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_b_b.h" 2


typedef struct TexChunkHdr {
               u64 tag;
               s32 next;
               s32 size;
} TexChunkHdr;


typedef struct TexChainEnt {
               s32 size;
               u32 * __ptr32 __uptr data;
               u64 tag;
} TexChainEnt;


typedef struct TexChain {
               TexChainEnt * __ptr32 __uptr list;
               u32 * __ptr32 __uptr tags;
               u32 count;
               void * __ptr32 __uptr file;
} TexChain;


typedef struct TexEntry {
               u32 pixOfs;
               u32 clutOfs;
               s32 pixSize;
               s32 clutSize;
               s32 tbpStep;
               s32 cbpStep;
               u32 pixBlt;
               u32 clutBlt;
               s32 tbpOfs;
               s32 cbpOfs;
               u8 unk28[8];
               u64 tex0;
               void * __ptr32 __uptr pix;
               void * __ptr32 __uptr clut;
} TexEntry;


typedef struct TexFile {
               u32 count;
               u32 entOfs;
               u8 unk08[8];
               TexEntry * __ptr32 __uptr ent;
} TexFile;


typedef struct TexBltPacket {
               u32 dmaTag[4];
               u64 gifTag[2];
               u64 bitbltbuf;
               u64 reg;
} TexBltPacket;

extern TexBltPacket gTexBltPacket;

s32 Tex_Log2Size(s32 size);
void Res_RelocateOffsets(TexFile * __ptr32 __uptr *out, u8 *base, TexFile *hdr);
void Tex_UploadPixels(TexEntry *e, s32 tbp);
void Tex_UploadClut(TexEntry *e, s32 cbp);
void TexFile_UploadPacked(TexFile *file, s32 tbp, s32 cbp);
void TexFile_UploadOne(TexFile *file, s32 index, s32 tbp, s32 cbp);
void Tex_Upload(TexEntry *e, s32 tbp, s32 cbp);
void TexFile_UploadRangePacked(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp);
void TexFile_UploadRange(TexFile *file, s32 first, s32 count, s32 tbp, s32 cbp);
void TexFile_UploadAll(TexFile *file, s32 tbp, s32 cbp);
void TexFile_UploadAt(TexFile *file, s32 index, s32 tbp, s32 cbp);
# 7 "include/sys/gfxm_c.h" 2
# 33 "include/sys/gfxm_c.h"
struct Flash;
struct FlashClip;



typedef struct FlashTex {
    TexEntry ent[1];
} FlashTex;


typedef struct FlashCxform {
               f32 mul[4];
               s16 add[4];
} FlashCxform;


typedef struct FlashShape {
               u16 used;
               u16 id;
               FlashMtx mtx;
               FlashCxform cx;
} FlashShape;


typedef struct FlashShapePool {
               FlashShape * __ptr32 __uptr items;
               u32 count;
} FlashShapePool;


typedef struct FlashSlot {
               FlashShape * __ptr32 __uptr shape;
               struct FlashClip * __ptr32 __uptr clip;
} FlashSlot;
# 76 "include/sys/gfxm_c.h"
typedef struct FlashTl {
               struct Flash * __ptr32 __uptr owner;
               FlashSlot * __ptr32 __uptr slots;
               u8 * __ptr32 __uptr frames;
               u32 frame;
               u32 prev;
               u8 unk14;
               u8 state;
               u16 depths;
} FlashTl;
# 104 "include/sys/gfxm_c.h"
typedef struct FlashUv {
               s32 u0;
               s32 v0;
               s32 u1;
               s32 v1;
               s32 tex;
} FlashUv;


typedef struct FlashProp {
               u32 flags;
               f32 x;
               f32 y;
               f32 alpha;
               f32 scaleX;
               f32 scaleY;
               f32 color;
               FlashUv uv;
               FlashMtx mtx;
               FlashCxform cx;
} FlashProp;







typedef struct FlashClip {
               char name[0x40];
               u16 id;
               u16 index;
               u32 flags;
               FlashProp prop;
               void (* __ptr32 __uptr preDraw)(void *arg);
               void (* __ptr32 __uptr postDraw)(void *arg);
               void * __ptr32 __uptr preArg;
               void * __ptr32 __uptr postArg;
               void (* __ptr32 __uptr drawOver)(void *arg, FlashProp *prop);
               void * __ptr32 __uptr overArg;
               FlashTl tl;
} FlashClip;


typedef struct FlashClipList {
               FlashClip * __ptr32 __uptr items;
               u32 count;
               u32 depths;
} FlashClipList;
# 161 "include/sys/gfxm_c.h"
typedef struct Flash {
               u8 * __ptr32 __uptr data;
               FlashTex * __ptr32 __uptr * __ptr32 __uptr tex;
               u32 flags;
               u32 trig;
               u32 se;
               s32 speed;
               s32 ofs[2];
               FlashTl * __ptr32 __uptr root;
               FlashClipList * __ptr32 __uptr clips;
               FlashShapePool * __ptr32 __uptr shapes;
} Flash;


typedef struct FlashRef {
               s32 index;
               s32 more;
} FlashRef;
# 190 "include/sys/gfxm_c.h"
typedef struct FlashQuad {
               u32 flags;
               f32 pt[4][2];
               FlashUv uv;
               s32 rgba[4];
} FlashQuad;


typedef struct FlashShapeQuad {
               s16 image;
               u16 unk02;
               u32 rgba;
               s32 x0;
               s32 x1;
               s32 y0;
               s32 y1;
} FlashShapeQuad;

void Flash_CxformIdentity(FlashCxform *cx);
void Flash_ReadCxform(u8 *data, FlashCxform *cx, s32 *ofs);
void Flash_Create(Flash *flash, u8 *file, FlashTex * __ptr32 __uptr *tex);
void Flash_Destroy(Flash *flash);
void Flash_Advance(Flash *flash);
void Flash_Draw(Flash *flash);
void Flash_Reset(Flash *flash, s32 keepClips);
void Flash_Play(Flash *flash, s32 speed);
void Flash_Stop(Flash *flash);
void Flash_SetOffset(Flash *flash, s32 x, s32 y);
void Flash_SetFlag(Flash *flash, u32 mask, u8 on);
void Flash_GotoLabel(Flash *flash, char *label, u8 fromStart);
void Flash_StepFrames(Flash *flash, s32 step);
void Flash_FindLabel(Flash *flash, char *parent, char *name, FlashRef *out);
void Flash_ClipGotoLabel(Flash *flash, FlashRef *ref, char *label);
void Flash_ClipSetCallbackA(Flash *flash, FlashRef *ref, void *fn, void *arg);
void Flash_ClipSetCallbackB(Flash *flash, FlashRef *ref, void *fn, void *arg);
void Flash_ClipSetCallbackC(Flash *flash, FlashRef *ref, void *fn, void *arg);
s32 Flash_ClipSetFlags(Flash *flash, FlashRef *ref, s32 props, u8 on);
void Flash_ClipSetOffset(Flash *flash, FlashRef *ref, s32 x, s32 y);
void Flash_ClipSetScale(Flash *flash, FlashRef *ref, f32 x, f32 y);
void Flash_ClipSetAlpha(Flash *flash, FlashRef *ref, f32 alpha);
void Flash_ClipSetColor(Flash *flash, FlashRef *ref, f32 color);
void Flash_ClipSetTex(Flash *flash, FlashRef *ref, s32 tex);
void Flash_ClipSetUv(Flash *flash, FlashRef *ref, void *rect);
void Flash_ClipGetPos(Flash *flash, FlashRef *ref, s32 *x, s32 *y);
f32 Flash_ClipGetAlpha(Flash *flash, FlashRef *ref);
# 8 "/src/src/sys/gfxm_c.c" 2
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
# 9 "/src/src/sys/gfxm_c.c" 2
# 1 "include/sys/dma.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/dma.h" 2



typedef struct { u64 lo, hi; } __attribute__((aligned(16))) s128;
typedef struct { u64 lo, hi; } __attribute__((aligned(16))) u128;
# 74 "include/sys/dma.h"
extern volatile u32 *Port_DmaChcr(s32 channel);
# 105 "include/sys/dma.h"
typedef union GsQword {
    u128 q;
    u64 d[2];
    u32 w[4];
} GsQword;


typedef struct SifDmaData {
               void * __ptr32 __uptr data;
               void * __ptr32 __uptr addr;
               s32 size;
               s32 mode;
} SifDmaData;

void Dma_InitBuffers(void);
void Dma_AddData(void *src, s32 size);
void Dma_AddRef(void *addr, s32 size);
void Dma_AddNext(void *addr, u32 *retTag);
void Dma_Flush(void);
void *Dma_Alloc(s32 size);
u64 *Dma_BeginDirect(void);
void Dma_EndDirect(u64 *end);
void Dma_ResetBuffers(void);
s32 Dma_GetBufSize(void);
s32 Dma_GetUsedSize(void);
s32 Dma_GetFreeSize(void);
void Dma_LendBufferTails(u32 *tail0, u32 *tail1, s32 *size);
void Dma_ReclaimBufferTails(void);
void Dma_InitController(void);
void Dma_WaitCond(void);
void Dma_WaitVu1(void);
void Dma_SendVif1(u32 chain);
void Dma_SendVif1Sync(u32 chain);
void Dma_SendVif1Spr(u32 chain);
void Dma_SendVif1SprSync(u32 chain);
void Dma_SendGifChain(u32 chain);
void Dma_SendGifChainSync(u32 chain);
void Dma_SendGifNoWait(u32 addr, u32 qwc);
void Dma_SendGif(u32 addr, u32 qwc);
void Dma_WaitGif(void);
void Dma_SendToIop(void *iopAddr, void *data, s32 size);
void Dma_AddTexFlush(void);
void Dma_AddFrame(s32 fbp, s32 fbw, s32 fbmsk);
void Dma_AddClamp(s32 wms, s32 wmt, s32 minu, s32 maxu, s32 minv, s32 maxv);
void Dma_AddScissor(s32 x0, s32 x1, s32 y0, s32 y1);
void Dma_AddTex0(u64 tex0);
void Dma_AddTex1(u64 tex1);
void Dma_AddColClamp(u64 clamp);
void Dma_AddAlpha(u64 alpha);
void Dma_AddXyOffset(s32 x, s32 y);
void Dma_AddZbuf(s32 zbp, s32 zmsk);
void Dma_AddFba(s32 fba);
s32 Dma_Stub101870(void);
void Dma_AddFillRect(s32 x, s32 y, s32 w, s32 h, u32 rgba);
void Dma_PutTexStrips(GsQword * __ptr32 __uptr *pp, s32 x0, s32 y0, s32 x1, s32 y1, s32 xFrac, s32 yFrac, s32 u0, s32 v0, s32 u1, s32 v1,
                      s32 uFrac, s32 vFrac, u32 rgba, s32 blend);
# 10 "/src/src/sys/gfxm_c.c" 2
# 1 "include/sys/gfx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx.h" 2
# 33 "include/sys/gfx.h"
typedef struct sceGsDispEnv {
               u64 pmode;
               u64 smode2;
               u64 dispfb;
               u64 display;
               u64 bgcolor;
} sceGsDispEnv;

typedef struct sceGsDrawEnv1 {
               u64 frame1;
               u64 frame1addr;
               u64 zbuf1;
               u64 zbuf1addr;
               u64 xyoffset1;
               u64 xyoffset1addr;
               u64 scissor1;
               u64 scissor1addr;
               u64 prmodecont;
               u64 prmodecontaddr;
               u64 colclamp;
               u64 colclampaddr;
               u64 dthe;
               u64 dtheaddr;
               u64 test1;
               u64 test1addr;
} sceGsDrawEnv1;


typedef struct sceGsClear {
               u64 testa;
               u64 testaaddr;
               u64 prim;
               u64 primaddr;
               u64 rgbaq;
               u64 rgbaqaddr;
               u64 xyz2a;
               u64 xyz2aaddr;
               u64 xyz2b;
               u64 xyz2baddr;
               u64 testb;
               u64 testbaddr;
} sceGsClear;


typedef struct sceGsDBuff {
                sceGsDispEnv disp[2];
                u64 giftag0[2];
                sceGsDrawEnv1 draw0;
                sceGsClear clear0;
                u64 giftag1[2];
                sceGsDrawEnv1 draw1;
                sceGsClear clear1;
} sceGsDBuff;


typedef struct Gfx {
                sceGsDBuff db;
                s32 field;

                s32 frame;
                u8 unk238[0x18];
} Gfx;

extern Gfx gGfx;
# 105 "include/sys/gfx.h"
void sceGsResetGraph(s16 mode, s16 inter, s16 omode, s16 ffmode);
void sceGsResetPath(void);
s32 sceGsSetDefDBuff(sceGsDBuff *db, s16 psm, s16 w, s16 h, s16 ztest, s16 zpsm, s16 clear);
void sceGsSwapDBuff(sceGsDBuff *db, s32 id);
s32 sceGsSyncV(s32 mode);
s32 sceGsSyncPath(s32 mode, u16 timeout);
s32 sceGsPutDrawEnv(u64 *giftag);

void Gfx_InitDrawEnv(void);
void Gfx_SyncField(void);
void Gfx_SetDisplayRegs(s32 field, s32 blend);
void Gfx_Init(void);
void Gfx_BeginFrame(void);
void Gfx_EndFrame(s32 vsyncs);
s32 Gfx_Stub102118(void);
void Gfx_ClearScreen(s32 fbmsk, u32 rgba);
void Gfx_AddDefaultEnv(void);
void Gfx_PutDefaultEnv(GsQword * __ptr32 __uptr *pp);
void Gfx_Stub102438(void);
void Gfx_Stub102440(void);
void Gfx_MarkPass(s32 pass);
void Gfx_Stub102450(void);
# 11 "/src/src/sys/gfxm_c.c" 2


extern void *memcpy(void *dst, const void *src, u32 size);
extern void *memset(void *dst, s32 c, u32 n);
extern s32 strcmp(const char *a, const char *b);
extern u32 strlen(const char *s);
extern s32 atoi(const char *s);

void FlashTl_TagPlace(FlashTl *tl, u8 *data, s32 *ofs);
void FlashTl_TagPlace2(FlashTl *tl, u8 *data, s32 *ofs);
void FlashTl_TagRemove(FlashTl *tl, u8 *data, s32 *ofs);
void FlashTl_TagRemove2(FlashTl *tl, u8 *data, s32 *ofs);
void FlashTl_TagActions(FlashTl *tl, u8 *data, s32 *ofs);
void FlashSlot_SetShape(FlashSlot *slot, u16 id, FlashMtx *mtx, FlashCxform *cx, Flash *flash);
void FlashSlot_SetClip(FlashSlot *slot, u16 id, char *name, FlashMtx *mtx, FlashCxform *cx, Flash *flash);
void FlashSlot_Clear(FlashSlot *slot);
void FlashSlot_Move(FlashSlot *slot, FlashMtx *mtx, FlashCxform *cx);
void FlashShape_Free(FlashShape *shape);
void FlashClip_Reset(FlashClip *clip, s32 arg);


void Flash_CxformIdentity(FlashCxform *cx) {
    s32 i;

    for (i = 0; i < 4; i++) {
        cx->mul[i] = 0x800000p-23f;
        cx->add[i] = 0;
    }
}



void Flash_ReadCxform(u8 *data, FlashCxform *cx, s32 *ofs) {
    u32 bitPos = 0;
    u8 flags;
    u8 bits;
    u32 i;

    Flash_CxformIdentity(cx);
    flags = data[*ofs];
    *ofs += 1;
    if (flags != 0) {
        bits = Flash_ReadBits(data + *ofs, &bitPos, 4);
        if (flags & 0xF) {
            for (i = 0; i < 4; i++) {
                if ((flags >> i) & 1) {
                    cx->mul[i] = (s16)Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0x800000p-31f;
                }
            }
        }
        if (flags & 0xF0) {
            for (i = 0; i < 4; i++) {
                if (flags & (0x10U << i)) {
                    cx->add[i] = Flash_ReadSBits(data + *ofs, &bitPos, bits);
                }
            }
        }
    }
    *ofs += bitPos >> 3;
    if (bitPos & 7) {
        *ofs += 1;
    }
}



void FlashTl_RunFrame(FlashTl *tl, u8 *frame) {
    u16 size;
    u16 code;
    s32 ofs;

    ofs = 0;
    size = 0;
    code = 0;
    if (frame == 0) {
        goto end;
    }
    while (frame[ofs++] != 0) {
    }
    memcpy(&size, frame + ofs, 2);
    ofs += 2;
    if (size == 0) {
    end:
        tl->state &= ~0x01;
        if (tl->frame != 0) {
            tl->frame--;
        }
        return;
    }
    do {
        memcpy(&code, frame + ofs, 2);
        ofs += 2;
        switch (code) {
        case 4:
            FlashTl_TagPlace(tl, frame, &ofs);
            break;
        case 26:
            FlashTl_TagPlace2(tl, frame, &ofs);
            break;
        case 5:
            FlashTl_TagRemove(tl, frame, &ofs);
            break;
        case 28:
            FlashTl_TagRemove2(tl, frame, &ofs);
            break;
        case 12:
            FlashTl_TagActions(tl, frame, &ofs);
            break;
        case 1:
            break;
        }
    } while (code != 1);
}


void FlashTl_TagPlace(FlashTl *tl, u8 *data, s32 *ofs) {
    FlashMtx mtx;
    FlashCxform cx;
    u16 depth;
    u16 id;
    u8 kind;

    memcpy(&depth, data + *ofs, 2);
    *ofs += 2;
    kind = data[*ofs];
    *ofs += 1;
    memcpy(&id, data + *ofs, 2);
    *ofs += 2;
    switch (kind) {
    case 4:
        Flash_ReadMtx(data, &mtx, ofs);
        Flash_CxformIdentity(&cx);
        FlashSlot_SetShape(&tl->slots[depth - 1], id, &mtx, &cx, tl->owner);
        break;
    case 6:
        Flash_ReadMtx(data, &mtx, ofs);
        Flash_ReadCxform(data, &cx, ofs);
        FlashSlot_SetClip(&tl->slots[depth - 1], id, 0, &mtx, &cx, tl->owner);
        break;
    }
}



void FlashTl_TagPlace2(FlashTl *tl, u8 *data, s32 *ofs) {
    FlashMtx mtx;
    FlashCxform cx;
    char name[0x40];
    u16 depth;
    u16 id;
    u8 flags;
    u8 kind;
    FlashMtx * __ptr32 __uptr pm;
    FlashCxform * __ptr32 __uptr pc;

    Flash_MtxIdentity(&mtx);
    Flash_CxformIdentity(&cx);
    flags = data[*ofs];
    *ofs += 1;
    memcpy(&depth, data + *ofs, 2);
    *ofs += 2;
    if (flags & 2) {
        kind = data[*ofs];
        *ofs += 1;
        memcpy(&id, data + *ofs, 2);
        *ofs += 2;
        if (flags & 4) {
            Flash_ReadMtx(data, &mtx, ofs);
        }
        if (flags & 8) {
            Flash_ReadCxform(data, &cx, ofs);
        }
        if (flags & 0x20) {
            memset(name, 0, sizeof(name));
            Flash_ReadString(name, data, ofs);
        }
        switch (kind) {
        case 4:
            FlashSlot_SetShape(&tl->slots[depth - 1], id, &mtx, &cx, tl->owner);
            break;
        case 6:
            FlashSlot_SetClip(&tl->slots[depth - 1], id, name, &mtx, &cx, tl->owner);
            break;
        }
    } else {
        pm = 0;
        pc = 0;
        if (flags & 4) {
            Flash_ReadMtx(data, &mtx, ofs);
            pm = &mtx;
        }
        if (flags & 8) {
            Flash_ReadCxform(data, &cx, ofs);
            pc = &cx;
        }
        FlashSlot_Move(&tl->slots[depth - 1], pm, pc);
    }
}


void FlashTl_TagRemove(FlashTl *tl, u8 *data, s32 *ofs) {
    u16 depth;
    u16 id;
    u8 kind;
    FlashSlot * __ptr32 __uptr slot;

    memcpy(&depth, data + *ofs, 2);
    *ofs += 2;
    kind = data[*ofs];
    *ofs += 1;
    memcpy(&id, data + *ofs, 2);
    *ofs += 2;
    slot = &tl->slots[depth - 1];
    switch (kind) {
    case 4:
        if (slot->shape != 0) {
            FlashShape_Free(slot->shape);
            slot->shape = 0;
        }
        break;
    case 6:
        if (slot->clip != 0) {
            FlashClip_Reset(slot->clip, 1);
            slot->clip = 0;
        }
        break;
    }
}


void FlashTl_TagRemove2(FlashTl *tl, u8 *data, s32 *ofs) {
    u16 depth;

    memcpy(&depth, data + *ofs, 2);
    *ofs += 2;
    FlashSlot_Clear(&tl->slots[depth - 1]);
}


void FlashTl_SkipActions(FlashTl *tl, u8 *data, s32 *ofs) {
    char url[0x40];
    char arg[0x40];
    char name[0x40];
    char label[0x100];
    u8 code;

    do {
        code = data[*ofs];
        *ofs += 1;
        switch (code) {
        case 0x81:
            *ofs += 2;
            break;
        case 0x83:
            memset(url, 0, sizeof(url));
            memset(arg, 0, sizeof(arg));
            Flash_ReadString(url, data, ofs);
            Flash_ReadString(arg, data, ofs);
            if (strcmp(url, "pad") == 0) {
                if (strcmp(arg, "true") == 0) {
                    tl->owner->flags |= 2;
                } else if (strcmp(arg, "false") == 0) {
                    tl->owner->flags &= ~2;
                }
            }
            break;
        case 0x8A:
            *ofs += 3;
            break;
        case 0x8B:
            memset(name, 0, sizeof(name));
            Flash_ReadString(name, data, ofs);
            break;
        case 0x8C:
            memset(label, 0, 0xFF);
            Flash_ReadString(label, data, ofs);
            break;
        case 4:
        case 5:
        case 6:
        case 7:
            break;
        }
    } while (code != 0);
}

FlashClip *FlashClipList_FindByName(FlashClipList *list, char *name);



void FlashTl_TagActions(FlashTl *tl, u8 *data, s32 *ofs) {
    FlashTl * __ptr32 __uptr cur;
    u8 code;

    if (tl->state & 0x08) {
        FlashTl_SkipActions(tl, data, ofs);
        return;
    }
    cur = tl;
    do {
        code = data[*ofs];
        *ofs += 1;
        switch (code) {
        case 4:
            cur->frame = cur->frame + 1;
            cur->state |= 0x02;
            break;
        case 5:
            if (cur->frame != 0) {
                cur->frame--;
            }
            cur->state |= 0x02;
            break;
        case 6:
            cur->state |= 0x01;
            break;
        case 7:
            cur->state &= ~0x01;
            break;
        case 0x81: {
            u16 frame;

            memcpy(&frame, data + *ofs, 2);
            *ofs += 2;
            cur->frame = frame - 1;
            cur->state |= 0x04;
            break;
        }
        case 0x83: {
            char url[0x40];
            char arg[0x40];

            memset(url, 0, sizeof(url));
            memset(arg, 0, sizeof(arg));
            Flash_ReadString(url, data, ofs);
            Flash_ReadString(arg, data, ofs);
            if (strcmp(url, "pad") == 0) {
                if (strcmp(arg, "true") == 0) {
                    tl->owner->flags |= 2;
                } else if (strcmp(arg, "false") == 0) {
                    tl->owner->flags &= ~2;
                }
            } else if (strcmp(url, "trig") == 0) {
                tl->owner->trig |= 1 << atoi(arg);
            } else if (strcmp(url, "se") == 0) {
                tl->owner->se |= 1 << atoi(arg);
            } else if (strcmp(url, "trigger") == 0) {
                if (strcmp(arg, "end") == 0) {
                    tl->owner->flags |= 8;
                }
            }
            break;
        }
        case 0x8A:
            *ofs += 3;
            break;
        case 0x8B: {
            char name[0x40];
            FlashClip * __ptr32 __uptr clip;

            memset(name, 0, sizeof(name));
            Flash_ReadString(name, data, ofs);
            if (name[0] == 0) {
                cur = tl;
            } else {
                clip = FlashClipList_FindByName(tl->owner->clips, name);
                cur = clip != 0 ? &clip->tl : tl;
            }
            break;
        }
        case 0x8C: {
            char label[0x100];
            s32 index;

            memset(label, 0, 0xFF);
            Flash_ReadString(label, data, ofs);
            index = Flash_FindName(cur->frames, label);
            if (index >= 0) {
                cur->frame = index;
                cur->state |= 0x04;
            }
            break;
        }
        }
    } while (code != 0);
}


void FlashTl_Init(FlashTl *tl, u8 *record, Flash *owner) {
    FlashTag hdr;

    memset(&hdr, 0, sizeof(hdr));
    memset(tl, 0, sizeof(FlashTl));
    memcpy(&hdr, record, sizeof(hdr));
    record += 8;
    tl->owner = owner;
    tl->depths = hdr.count;
    tl->frames = record;
    if (tl->slots == 0) {
        tl->slots = Heap_Alloc(tl->depths * 8, 0x20, 0, 2);
        memset(tl->slots, 0, tl->depths * 8);
    }
}


void FlashTl_Term(FlashTl *tl) {
    if (tl->slots != 0) {
        Heap_Free(tl->slots);
        tl->slots = 0;
    }
    memset(tl, 0, sizeof(FlashTl));
}


void FlashTl_Rewind(FlashTl *tl, s32 unused) {
    s32 i;

    tl->prev = 0;
    tl->frame = 0;
    tl->unk14 = 0;
    tl->state = 0;
    for (i = 0; i < tl->depths; i++) {
        FlashSlot_Clear(&tl->slots[i]);
    }
}

void FlashSlot_Advance(FlashSlot *slot, u32 count);





void FlashTl_Advance(FlashTl *tl, u32 count, u8 children, u8 force) {
    u32 n;
    u32 i;
    u32 target;
    u32 start;

    for (n = 0; n < count; n++) {
        if (tl->state & (0x01 | 0x04)) {
            if (tl->state & 0x04) {
                target = tl->frame;
                if (tl->state & 0x10) {
                    start = tl->prev;
                } else {
                    FlashTl_Rewind(tl, 1);
                    start = 0;
                }
                tl->state |= 0x01 | 0x08;
                for (i = start; i < target; i++) {
                    ({ __auto_type __r2l1 = (Flash_SkipNamed(tl->frames, i)); __auto_type __r2l2 = (tl); FlashTl_RunFrame(__r2l2, __r2l1); });
                }
                tl->frame = target;
                tl->state &= ~(0x04 | 0x08 | 0x10);
            }
            ({ __auto_type __r2l3 = (Flash_SkipNamed(tl->frames, tl->frame)); __auto_type __r2l4 = (tl); FlashTl_RunFrame(__r2l4, __r2l3); });
            if (!(tl->state & 0x04)) {
                if (!(tl->state & 0x02)) {
                    if ((u8)(tl->state & 0x01)) {
                        tl->frame++;
                    }
                }
            }
            if (children) {
                for (i = 0; i < tl->depths; i++) {
                    FlashSlot_Advance(&tl->slots[i], count);
                }
            }
        } else if (children && force) {
            for (i = 0; i < tl->depths; i++) {
                FlashSlot_Advance(&tl->slots[i], count);
            }
        }
    }
    if (!children) {
        for (i = 0; i < tl->depths; i++) {
            FlashSlot_Advance(&tl->slots[i], count);
        }
    }
}

void FlashSlot_Draw(FlashSlot *slot, FlashProp *prop, Flash *flash);


void FlashTl_Draw(FlashTl *tl, FlashProp *prop) {
    s32 i;

    for (i = 0; i < tl->depths; i++) {
        FlashSlot_Draw(&tl->slots[i], prop, tl->owner);
    }
}


void FlashTl_GotoLabel(FlashTl *tl, char *label, u8 restart) {
    s32 index = Flash_FindName(tl->frames, label);

    if (index >= 0) {
        tl->prev = tl->frame;
        tl->frame = index;
        tl->state |= 0x04;
        if (!restart) {
            tl->state |= 0x10;
        }
    }
}


void FlashTl_StepFrames(FlashTl *tl, s32 step) {
    s32 frame = tl->frame + step;

    if (frame >= 0 && Flash_SkipNamed(tl->frames, frame) != 0) {
        tl->frame = frame;
        tl->state |= 0x01;
        if (step != 1) {
            tl->state |= 0x04;
        }
    }
}

FlashShape *FlashShape_Create(FlashShapePool *pool, u16 id, FlashMtx *mtx, FlashCxform *cx);
FlashClip *FlashClip_Start(FlashClipList *list, u16 id, char *name, FlashMtx *mtx, FlashCxform *cx);
void FlashShape_Set(FlashShape *shape, FlashMtx *mtx, FlashCxform *cx);
void FlashClip_Set(FlashClip *clip, FlashMtx *mtx, FlashCxform *cx);


void FlashSlot_SetShape(FlashSlot *slot, u16 id, FlashMtx *mtx, FlashCxform *cx, Flash *flash) {
    if (slot->shape != 0) {
        FlashShape_Free(slot->shape);
        slot->shape = 0;
    }
    slot->shape = FlashShape_Create(flash->shapes, id, mtx, cx);
}


void FlashSlot_SetClip(FlashSlot *slot, u16 id, char *name, FlashMtx *mtx, FlashCxform *cx, Flash *flash) {
    if (slot->clip != 0) {
        FlashClip_Reset(slot->clip, 1);
        slot->clip = 0;
    }
    slot->clip = FlashClip_Start(flash->clips, id, name, mtx, cx);
}


void FlashSlot_Clear(FlashSlot *slot) {
    if (slot->shape != 0) {
        FlashShape_Free(slot->shape);
        slot->shape = 0;
    }
    if (slot->clip != 0) {
        slot->clip->flags &= ~1;
        slot->clip = 0;
    }
}


void FlashSlot_Move(FlashSlot *slot, FlashMtx *mtx, FlashCxform *cx) {
    if (slot->shape != 0) {
        FlashShape_Set(slot->shape, mtx, cx);
    }
    if (slot->clip != 0) {
        FlashClip_Set(slot->clip, mtx, cx);
    }
}


void FlashSlot_Advance(FlashSlot *slot, u32 count) {
    FlashClip * __ptr32 __uptr clip = slot->clip;

    if (clip != 0) {
        if (clip->flags & 8) {
            FlashTl_Advance(&clip->tl, count, 1, 1);
        } else {
            FlashTl_Advance(&clip->tl, count, 1, 0);
        }
    }
}

void FlashShape_Draw(FlashShape *shape, FlashProp *prop, Flash *flash);

static inline s32 Flash_Clamp255(s32 v) {
    return v < 0 ? 0 : (v > 255 ? 255 : v);
}

static inline s16 Flash_ClampAdd(s32 v) {
    if (v >= 0) {
        if (v > 255) {
            v = 255;
        }
        return v;
    }
    return 0;
}



void FlashSlot_Draw(FlashSlot *slot, FlashProp *parent, Flash *flash) {
    FlashProp prop;
    FlashMtx m;
    FlashClip * __ptr32 __uptr clip = slot->clip;
    s32 i;
    s32 j;

    if (slot->shape != 0) {
        FlashShape_Draw(slot->shape, parent, flash);
    }
    if (clip != 0 && (clip->flags & 2)) {
        prop = clip->prop;
        if (parent != 0) {
            prop.flags |= parent->flags & (0x1000 | 0x2000);
            for (i = 0; i < 3; i++) {
                for (j = 0; j < 3; j++) {
                    m.m[i * 3 + j] = prop.mtx.m[j] * parent->mtx.m[i * 3] + prop.mtx.m[3 + j] * parent->mtx.m[i * 3 + 1] +
                                     prop.mtx.m[6 + j] * parent->mtx.m[i * 3 + 2];
                }
            }
            prop.mtx = m;
            if (parent->flags & 0x0002) {
                prop.mtx.m[2] += parent->x;
                prop.mtx.m[5] += parent->y;
            }
            for (i = 0; i < 4; i++) {
                prop.cx.mul[i] *= parent->cx.mul[i];
                if (i < 3) {
                    if (parent->flags & 0x0020) {
                        prop.cx.mul[i] *= parent->color;
                    }
                } else {
                    if (parent->flags & 0x0008) {
                        prop.cx.mul[i] *= parent->alpha;
                    }
                }
                if (prop.cx.mul[i] > 0x800000p-23f) {
                    prop.cx.mul[i] = 0x800000p-23f;
                } else if (prop.cx.mul[i] < 0x0p0f) {
                    prop.cx.mul[i] = 0x0p0f;
                }

                prop.cx.add[i] = ({ Flash_ClampAdd(prop.cx.add[i] + parent->cx.add[i]); });
            }
        }
        if (clip->preDraw != 0) {
            ((__typeof__(*(clip->preDraw)) *)(clip->preDraw))(clip->preArg);
        }
        FlashTl_Draw(&clip->tl, &prop);
        if (clip->drawOver != 0) {
            ((__typeof__(*(clip->drawOver)) *)(clip->drawOver))(clip->overArg, &prop);
        }
        if (clip->postDraw != 0) {
            ((__typeof__(*(clip->postDraw)) *)(clip->postDraw))(clip->postArg);
        }
    }
}


f32 FlashDraw_AdjustY(f32 y) {
    return y;
}




u64 FlashDraw_UploadTex(FlashTex *tex, s32 index, s32 tbp) {
    TexBltPacket pkt = { { 0x10000002, 0, 0, 0x50000002 }, { 0x1000000000008001, 0xE }, 0, 0x50 };
    TexEntry * __ptr32 __uptr clut = (TexEntry * __ptr32 __uptr )((index << 6) + (u32)tex);
    TexEntry * __ptr32 __uptr pix;
    s64 base = tbp;
    u64 tex0;

    if (clut->pixSize == 0) {
        index = 0;
    }
    pix = (TexEntry * __ptr32 __uptr )((index << 6) + (u32)tex);
    pkt.bitbltbuf = (base << 32) | ((u64)pix->pixBlt << 48);
    Dma_AddData(&pkt, sizeof(pkt));
    Dma_AddRef(pix->pix, pix->pixSize);
    tbp += pix->tbpStep;
    tbp += 0x40;
    pkt.bitbltbuf = ((s64)tbp << 32) | ((u64)clut->clutBlt << 48);
    Dma_AddData(&pkt, sizeof(pkt));
    Dma_AddRef(clut->clut, clut->clutSize);
    tex0 = pix->tex0;
    tex0 |= (s64)tbp << 37;
    tex0 |= base;
    tex0 |= 1LL << 34;
    return tex0;
}







u64 *FlashDraw_PutSprite(u64 *p, FlashQuad *q, u64 tex0) {
    s32 uv[4];
    s32 unused[4];
    s32 oy;
    s32 ox;

    p[0] = 0xC400000000008001;
    p[1] = 0x5353535306E1;
    p += 2;
    p[0] = ((s64)(q)->rgba[0] | ((s64)(q)->rgba[1] << 8) | ((s64)(q)->rgba[2] << 16) | ((s64)(q)->rgba[3] << 24));
    p[1] = 0;
    p += 2;
    p[0] = tex0;
    p[1] = 0x154;
    p += 2;
    uv[0] = q->uv.u0 + 1;
    uv[2] = q->uv.u1 - 1;
    uv[1] = q->uv.v0 + 1;
    uv[3] = q->uv.v1 - 1;
    if (q->flags & 0x01) {
        uv[0] = q->uv.u1;
        uv[2] = q->uv.u0;
    }
    if (q->flags & 0x02) {
        uv[1] = q->uv.v1;
        uv[3] = q->uv.v0;
    }
    oy = 0x7200;
    ox = 0x7000;
    p[0] = (uv[0] << 4) | ((s64)(uv[1] << 4) << 16);
    p[1] = ((s64)((s32)((q->pt[0][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[0][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    p[0] = (uv[2] << 4) | ((s64)(uv[1] << 4) << 16);
    p[1] = ((s64)((s32)((q->pt[1][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[1][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    p[0] = (uv[0] << 4) | ((s64)(uv[3] << 4) << 16);
    p[1] = ((s64)((s32)((q->pt[2][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[2][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    p[0] = (uv[2] << 4) | ((s64)(uv[3] << 4) << 16);
    p[1] = ((s64)((s32)((q->pt[3][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[3][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    return p;
}


void FlashDraw_FlatQuad(FlashQuad *q) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    s32 oy;
    s32 ox;

    p[0] = 0x1000000000008004;
    p[1] = 0xE;
    p += 2;
    p[0] = (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)));
    p[1] = 0x4C;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    if (q->flags & 0x08) {
        p[0] = 0x48;
    } else if (q->flags & 0x10) {
        p[0] = 0x42;
    } else {
        p[0] = 0x44;
    }
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0x6400000000008001;
    p[1] = 0x555510;
    p += 2;
    p[0] = 0x44;
    oy = 0x7200;
    ox = 0x7000;
    p[1] = ((s64)(q)->rgba[0] | ((s64)(q)->rgba[1] << 8) | ((s64)(q)->rgba[2] << 16) | ((s64)(q)->rgba[3] << 24));
    p += 2;
    p[0] = ((s64)((s32)((q->pt[0][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[0][1]) * 0x800000p-19f) + oy) << 16));
    p[1] = ((s64)((s32)((q->pt[1][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[1][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    p[0] = ((s64)((s32)((q->pt[2][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[2][1]) * 0x800000p-19f) + oy) << 16));
    p[1] = ((s64)((s32)((q->pt[3][0]) * 0x800000p-19f) + ox) | ((s64)((s32)(FlashDraw_AdjustY(q->pt[3][1]) * 0x800000p-19f) + oy) << 16));
    p += 2;
    Dma_EndDirect(p);
}



void FlashDraw_MaskQuad(FlashQuad *q, u64 tex0, s32 set) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    u64 frame;
    u64 reg;

    p[0] = 0x1000000000008007;
    p[1] = 0xE;
    p += 2;
    frame = (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)));
    if (set) {
        reg = frame | 0x00FFFFFF00000000;
    } else {
        reg = frame | 0xFF00000000000000;
    }
    p[0] = reg;
    p[1] = 0x4C;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    if (set) {
        p[0] = 0x50000;
    } else {
        p[0] = 0x503CD;
    }
    p[1] = 0x47;
    p += 2;
    if (q->flags & 0x08) {
        p[0] = !set ? 0x58 : 0x48;
    } else if (q->flags & 0x10) {
        p[0] = !set ? 0x52 : 0x42;
    } else {
        p[0] = !set ? 0x54 : 0x44;
    }
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x3F;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    if (q->flags & 0x04) {
        p[0] = 0;
    } else {
        p[0] = 5;
    }
    p[1] = 8;
    p += 2;
    Dma_EndDirect(FlashDraw_PutSprite(p, q, tex0));
}



void FlashDraw_Quad(FlashTex *tex, FlashQuad *q) {
    u64 tex0;
    u64 * __ptr32 __uptr p;

    if (q->rgba[3] == 0) {
        return;
    }
    if (tex != 0) {
        tex0 = FlashDraw_UploadTex(tex, q->uv.tex, 0x3000);
        Dma_AddTexFlush();
    } else {
        FlashDraw_FlatQuad(q);
        return;
    }
    if (q->flags & 0x40) {
        Gfx_ClearScreen(0xFFFFFF, 0);
        FlashDraw_MaskQuad(q, tex0, 1);
        return;
    }
    if (q->flags & 0x20) {
        FlashDraw_MaskQuad(q, tex0, 0);
        return;
    }
    p = Dma_BeginDirect();
    p[0] = 0x1000000000008006;
    p[1] = 0xE;
    p += 2;
    p[0] = (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)));
    p[1] = 0x4C;
    p += 2;
    p[0] = 1;
    p[1] = 0x46;
    p += 2;
    if (q->flags & 0x08) {
        p[0] = 0x48;
    } else if (q->flags & 0x10) {
        p[0] = 0x42;
    } else {
        p[0] = 0x44;
    }
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    if (q->flags & 0x04) {
        p[0] = 0;
    } else {
        p[0] = 5;
    }
    p[1] = 8;
    p += 2;
    Dma_EndDirect(FlashDraw_PutSprite(p, q, tex0));
}




void FlashDraw_TransformQuad(FlashQuad *q, FlashMtx *mtx, FlashCxform *cx, FlashProp *prop, s32 *ofs) {
    s32 i;
    f32 x;
    f32 y;
    f32 sx;
    f32 sy;

    {
        for (i = 0; i < 3; i++) {
            f32 * __ptr32 __uptr xs = &q->pt[0][0];
            f32 * __ptr32 __uptr ys = &q->pt[0][1];
            f32 * __ptr32 __uptr px = &xs[i * 2];
            f32 * __ptr32 __uptr py = &ys[i * 2];

            x = *px;
            y = *py;
            *px = x * mtx->m[0] + y * mtx->m[3] + mtx->m[2];
            *py = x * mtx->m[1] + y * mtx->m[4] + mtx->m[5];
            if (prop == 0) {
                *px += (f32)ofs[0];
                *py += (f32)ofs[1];
            }
        }
    }
    q->pt[3][0] = q->pt[1][0] + q->pt[2][0] - q->pt[0][0];
    q->pt[3][1] = q->pt[1][1] + q->pt[2][1] - q->pt[0][1];
    q->rgba[0] = Flash_Clamp255((s32)((f32)q->rgba[0] * cx->mul[0]) + cx->add[0]);
    q->rgba[1] = Flash_Clamp255((s32)((f32)q->rgba[1] * cx->mul[1]) + cx->add[1]);
    q->rgba[2] = Flash_Clamp255((s32)((f32)q->rgba[2] * cx->mul[2]) + cx->add[2]);
    q->rgba[3] = Flash_Clamp255((s32)((f32)q->rgba[3] * cx->mul[3]) + cx->add[3]);
    if (prop != 0) {
        sx = prop->mtx.m[0];
        sy = prop->mtx.m[4];
        if (prop->flags & 0x0010) {
            sx *= prop->scaleX;
            sy *= prop->scaleY;
        }
        {
            for (i = 0; i < 3; i++) {
                f32 * __ptr32 __uptr xs = &q->pt[0][0];
                f32 * __ptr32 __uptr ys = &q->pt[0][1];
                f32 * __ptr32 __uptr px = &xs[i * 2];
                f32 * __ptr32 __uptr py = &ys[i * 2];

                x = *px;
                y = *py;
                *px = x * sx + y * prop->mtx.m[3] + prop->mtx.m[2];
                *py = x * prop->mtx.m[1] + y * sy + prop->mtx.m[5];
                if (prop->flags & 0x0002) {
                    *px += prop->x;
                    *py += prop->y;
                }
                if (!(prop->flags & 0x0200)) {
                    *px += (f32)ofs[0];
                    *py += (f32)ofs[1];
                }
            }
        }
        q->pt[3][0] = q->pt[1][0] + q->pt[2][0] - q->pt[0][0];
        q->pt[3][1] = q->pt[1][1] + q->pt[2][1] - q->pt[0][1];
        q->rgba[0] = Flash_Clamp255((s32)((f32)q->rgba[0] * prop->cx.mul[0]) + prop->cx.add[0]);
        q->rgba[1] = Flash_Clamp255((s32)((f32)q->rgba[1] * prop->cx.mul[1]) + prop->cx.add[1]);
        q->rgba[2] = Flash_Clamp255((s32)((f32)q->rgba[2] * prop->cx.mul[2]) + prop->cx.add[2]);
        q->rgba[3] = Flash_Clamp255((s32)((f32)q->rgba[3] * prop->cx.mul[3]) + prop->cx.add[3]);
        if (prop->flags & 0x0020) {
            q->rgba[0] = Flash_Clamp255((s32)((f32)q->rgba[0] * prop->color));
            q->rgba[1] = Flash_Clamp255((s32)((f32)q->rgba[1] * prop->color));
            q->rgba[2] = Flash_Clamp255((s32)((f32)q->rgba[2] * prop->color));
        }
        if (prop->flags & 0x0008) {
            q->rgba[3] = Flash_Clamp255((s32)((f32)q->rgba[3] * prop->alpha));
        }
        if (prop->flags & 0x0004) {
            q->uv = prop->uv;
            q->uv.tex = 0;
        }
        if (prop->flags & 0x0001) {
            q->uv.tex = prop->uv.tex;
        }
        if (prop->flags & 0x0040) {
            q->flags |= 0x01;
        }
        if (prop->flags & 0x0080) {
            q->flags |= 0x02;
        }
        if (prop->flags & 0x0100) {
            q->flags |= 0x04;
        }
        if (prop->flags & 0x0400) {
            q->flags |= 0x08;
        }
        if (prop->flags & 0x0800) {
            q->flags |= 0x10;
        }
        if (prop->flags & 0x1000) {
            q->flags |= 0x20;
        }
        if (prop->flags & 0x2000) {
            q->flags |= 0x40;
        }
    }
}

void FlashClipList_Init(FlashClipList *list, Flash *flash);
void FlashClipList_Term(FlashClipList *list);
void FlashClipList_Reset(FlashClipList *list);
void FlashClipList_FindRef(FlashClipList *list, char *parent, char *name, FlashRef *out);
void FlashShapePool_Init(FlashShapePool *pool, u32 count);
void FlashShapePool_Term(FlashShapePool *pool);
void FlashShapePool_Clear(FlashShapePool *pool);



void Flash_Create(Flash *flash, u8 *file, FlashTex * __ptr32 __uptr *tex) {
    Flash_CheckHeader(file);
    memset(flash, 0, sizeof(Flash));
    flash->tex = tex;
    flash->data = file + 8;
    flash->speed = 0;
    flash->ofs[0] = 0;
    flash->ofs[1] = 0;
    if (flash->root == 0) {
        flash->root = Heap_Alloc(sizeof(FlashTl), 0x20, 0, 2);
        memset(flash->root, 0, sizeof(FlashTl));
    }
    ({ __auto_type __r2l5 = (flash); __auto_type __r2l6 = (Flash_FindTag(flash->data, 7) + 8); __auto_type __r2l7 = (flash->root); FlashTl_Init(__r2l7, __r2l6, __r2l5); });
    flash->root->state |= 0x01;
    if (flash->clips == 0) {
        flash->clips = Heap_Alloc(sizeof(FlashClipList), 0x20, 0, 2);
        memset(flash->clips, 0, sizeof(FlashClipList));
    }
    FlashClipList_Init(flash->clips, flash);
    if (flash->shapes == 0) {
        flash->shapes = Heap_Alloc(sizeof(FlashShapePool), 0x20, 0, 2);
        memset(flash->shapes, 0, sizeof(FlashShapePool));
    }
    FlashShapePool_Init(flash->shapes, flash->root->depths + flash->clips->depths);
}


void Flash_Destroy(Flash *flash) {
    if (flash->shapes != 0) {
        FlashShapePool_Term(flash->shapes);
        if (flash->shapes != 0) {
            Heap_Free(flash->shapes);
            flash->shapes = 0;
        }
    }
    if (flash->clips != 0) {
        FlashClipList_Term(flash->clips);
        if (flash->clips != 0) {
            Heap_Free(flash->clips);
            flash->clips = 0;
        }
    }
    if (flash->root != 0) {
        FlashTl_Term(flash->root);
        if (flash->root != 0) {
            Heap_Free(flash->root);
            flash->root = 0;
        }
    }
}
# 1080 "/src/src/sys/gfxm_c.c"
void Flash_Advance(Flash *flash) {
    s32 * __ptr32 __uptr speed = &flash->speed;
    u32 * __ptr32 __uptr flags;

    flash->trig = 0;
    flash->se = 0;
    flash->flags &= ~8;
    flags = &flash->flags;
    if (*flags & 1) {
        FlashTl_Advance(flash->root, *speed, 0, 0);
    }
}


void Flash_Draw(Flash *flash) {
    Gfx_AddDefaultEnv();
    if (!(flash->flags & 4)) {
        FlashTl_Draw(flash->root, 0);
    }
}



void Flash_Reset(Flash *flash, s32 keepClips) {
    flash->flags = 1;
    FlashTl_Rewind(flash->root, keepClips);
    flash->root->state |= 0x01;
    if (!keepClips) {
        FlashClipList_Reset(flash->clips);
        FlashShapePool_Clear(flash->shapes);
    }
}


void Flash_Play(Flash *flash, s32 speed) {
    flash->speed = speed;
    flash->flags |= 1;
}


void Flash_Stop(Flash *flash) {
    flash->flags &= ~1;
}


void Flash_SetOffset(Flash *flash, s32 x, s32 y) {
    flash->ofs[0] = x;
    flash->ofs[1] = y;
}


void Flash_SetFlag(Flash *flash, u32 mask, u8 on) {
    if (on) {
        flash->flags |= mask;
    } else {
        flash->flags &= ~mask;
    }
}


void Flash_GotoLabel(Flash *flash, char *label, u8 restart) {
    FlashTl_GotoLabel(flash->root, label, restart);
}


void Flash_StepFrames(Flash *flash, s32 step) {
    FlashTl_StepFrames(flash->root, step);
}



void Flash_FindLabel(Flash *flash, char *parent, char *name, FlashRef *out) {
    memset(out, 0, sizeof(FlashRef));
    FlashClipList_FindRef(flash->clips, parent, name, out);
}


extern void FlashClipList_GotoLabel(FlashClipList *list, FlashRef *ref, char *label);
extern void FlashClipList_SetPreDraw(FlashClipList *list, FlashRef *ref, void *fn, void *arg);
extern void FlashClipList_SetPostDraw(FlashClipList *list, FlashRef *ref, void *fn, void *arg);
extern void FlashClipList_SetDrawOver(FlashClipList *list, FlashRef *ref, void *fn, void *arg);
extern void FlashClipList_SetFlags(FlashClipList *list, FlashRef *ref, s32 mask, u8 on);
extern void FlashClipList_SetOverride(FlashClipList *list, FlashRef *ref, s32 mask, u8 on);
extern void FlashClipList_SetOffset(FlashClipList *list, FlashRef *ref, s32 x, s32 y);
extern void FlashClipList_SetScale(FlashClipList *list, FlashRef *ref, f32 x, f32 y);
extern void FlashClipList_SetAlpha(FlashClipList *list, FlashRef *ref, f32 alpha);
extern void FlashClipList_SetColor(FlashClipList *list, FlashRef *ref, f32 value);
extern void FlashClipList_SetTex(FlashClipList *list, FlashRef *ref, s32 user);
extern void FlashClipList_SetUv(FlashClipList *list, FlashRef *ref, void *rect);
extern void FlashClipList_GetPos(FlashClipList *list, FlashRef *ref, s32 *x, s32 *y);
extern f32 FlashClipList_GetAlpha(FlashClipList *list, FlashRef *ref);
void FlashClipList_Play(FlashClipList *list, FlashRef *ref);
void FlashClipList_Stop(FlashClipList *list, FlashRef *ref);


void Flash_ClipGotoLabel(Flash *flash, FlashRef *ref, char *label) {
    if (ref->index >= 0) {
        FlashClipList_GotoLabel(flash->clips, ref, label);
    }
}


void Flash_ClipSetCallbackA(Flash *flash, FlashRef *ref, void *fn, void *arg) {
    if (ref->index >= 0) {
        FlashClipList_SetPreDraw(flash->clips, ref, fn, arg);
    }
}


void Flash_ClipSetCallbackB(Flash *flash, FlashRef *ref, void *fn, void *arg) {
    if (ref->index >= 0) {
        FlashClipList_SetPostDraw(flash->clips, ref, fn, arg);
    }
}


void Flash_ClipSetCallbackC(Flash *flash, FlashRef *ref, void *fn, void *arg) {
    if (ref->index >= 0) {
        FlashClipList_SetDrawOver(flash->clips, ref, fn, arg);
    }
}




s32 Flash_ClipSetFlags(Flash *flash, FlashRef *ref, s32 props, u8 on) {
    if (ref->index >= 0) {
        if (props & 1) {
            if (on) {
                FlashClipList_Play(flash->clips, ref);
            } else {
                FlashClipList_Stop(flash->clips, ref);
            }
        }
        if (props & 2) {
            FlashClipList_SetFlags(flash->clips, ref, 2, on);
        }
        if (props & 0x400) {
            FlashClipList_SetFlags(flash->clips, ref, 8, on);
        }
        if (props & 4) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0040, on);
        }
        if (props & 8) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0080, on);
        }
        if (props & 0x10) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0200, on);
        }
        if (props & 0x20) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0400, on);
        }
        if (props & 0x40) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0800, on);
        }
        if (props & 0x80) {
            FlashClipList_SetOverride(flash->clips, ref, 0x1000, on);
        }
        if (props & 0x100) {
            FlashClipList_SetOverride(flash->clips, ref, 0x2000, on);
        }
        if (props & 0x200) {
            FlashClipList_SetOverride(flash->clips, ref, 0x0100, on);
        }
    }
}


void Flash_ClipSetOffset(Flash *flash, FlashRef *ref, s32 x, s32 y) {
    if (ref->index >= 0) {
        FlashClipList_SetOffset(flash->clips, ref, x, y);
    }
}


void Flash_ClipSetScale(Flash *flash, FlashRef *ref, f32 x, f32 y) {
    if (ref->index >= 0 && !(x < 0x0p0f) && !(y < 0x0p0f)) {
        FlashClipList_SetScale(flash->clips, ref, x, y);
    }
}


void Flash_ClipSetAlpha(Flash *flash, FlashRef *ref, f32 alpha) {
    if (ref->index >= 0 && !(alpha < 0x0p0f)) {
        FlashClipList_SetAlpha(flash->clips, ref, alpha);
    }
}


void Flash_ClipSetColor(Flash *flash, FlashRef *ref, f32 color) {
    if (ref->index >= 0 && !(color < 0x0p0f)) {
        FlashClipList_SetColor(flash->clips, ref, color);
    }
}


void Flash_ClipSetTex(Flash *flash, FlashRef *ref, s32 tex) {
    if (ref->index >= 0) {
        FlashClipList_SetTex(flash->clips, ref, tex);
    }
}


void Flash_ClipSetUv(Flash *flash, FlashRef *ref, void *rect) {
    if (ref->index >= 0) {
        FlashClipList_SetUv(flash->clips, ref, rect);
    }
}




void Flash_ClipSetWideNumber(Flash *flash, FlashRef *ref, s32 value, s32 pitch) {
    if (ref->index >= 0 && (u32)ref->index < flash->clips->count) {
        FlashProp * __ptr32 __uptr p=&flash->clips->items[ref->index].prop;
        p->flags &= ~0x4000u;
        if (value>9999999) { p->flags |= 0x4000u; p->uv.tex=value; p->uv.u0=pitch; }
        else if (p->uv.tex>9999999) p->uv.tex=0;
    }
}

static void FlashDraw_WideNumber(FlashTex *tex, FlashQuad *base, s32 value, s32 w, s32 h, s32 pitch) {
    s32 digits=1,n=value,i,j; FlashQuad q;
    f32 right[2],edge[2],fraction,advance;
    while(n>=10){n/=10;digits++;}

    fraction=0xe00000p-21f/digits;
    advance=(f32)pitch/w;
    for(j=0;j<2;j++) {right[j]=base->pt[1][j];edge[j]=base->pt[1][j]-base->pt[0][j];}
    for(i=0;i<digits;i++,value/=10){
        s32 digit=value%10;q=*base;
        q.uv.u0=w*(digit%4);q.uv.u1=q.uv.u0+w;
        q.uv.v0=h*(digit/4);q.uv.v1=q.uv.v0+h;q.uv.tex=0;
        for(j=0;j<2;j++){
            q.pt[1][j]=right[j]-edge[j]*fraction*advance*i;
            q.pt[0][j]=q.pt[1][j]-edge[j]*fraction;
            q.pt[2][j]=q.pt[0][j]+base->pt[2][j]-base->pt[0][j];
            q.pt[3][j]=q.pt[1][j]+base->pt[3][j]-base->pt[1][j];
        }
        FlashDraw_Quad(tex,&q);
    }
}



void Flash_ClipGetPos(Flash *flash, FlashRef *ref, s32 *x, s32 *y) {
    if (ref->index >= 0) {
        FlashClipList_GetPos(flash->clips, ref, x, y);
    }
}


f32 Flash_ClipGetAlpha(Flash *flash, FlashRef *ref) {
    f32 alpha = 0x0p0f;

    if (ref->index < 0) {
        return alpha;
    }
    return FlashClipList_GetAlpha(flash->clips, ref);
}


void FlashShapePool_Init(FlashShapePool *pool, u32 count) {
    pool->count = count;
    if (pool->items == 0) {
        pool->items = Heap_Alloc(count * sizeof(FlashShape), 0x20, 0, 2);
        memset(pool->items, 0, pool->count * sizeof(FlashShape));
    }
}


void FlashShapePool_Term(FlashShapePool *pool) {
    if (pool->items != 0) {
        Heap_Free(pool->items);
        pool->items = 0;
    }
}


void FlashShapePool_Clear(FlashShapePool *pool) {
    if (pool->items != 0) {
        memset(pool->items, 0, pool->count * sizeof(FlashShape));
    }
}


FlashShape *FlashShapePool_Alloc(FlashShapePool *pool) {
    u32 i;
    FlashShape * __ptr32 __uptr shape = pool->items;

    for (i = 0; i < pool->count; i++, shape++) {
        if (shape->used == 0) {
            memset(shape, 0, sizeof(FlashShape));
            return shape;
        }
    }
    return 0;
}


FlashShape *FlashShape_Create(FlashShapePool *pool, u16 id, FlashMtx *mtx, FlashCxform *cx) {
    FlashShape * __ptr32 __uptr shape = FlashShapePool_Alloc(pool);

    if (shape == 0) {
        return 0;
    }
    shape->id = id;
    shape->used = 1;
    if (mtx != 0) {
        shape->mtx = *mtx;
    } else {
        Flash_MtxIdentity(&shape->mtx);
    }
    if (cx != 0) {
        shape->cx = *cx;
    } else {
        Flash_CxformIdentity(&shape->cx);
    }
    return shape;
}


void FlashShape_Free(FlashShape *shape) {
    memset(shape, 0, sizeof(FlashShape));
}


void FlashShape_Set(FlashShape *shape, FlashMtx *mtx, FlashCxform *cx) {
    if (mtx != 0) {
        shape->mtx = *mtx;
    }
    if (cx != 0) {
        shape->cx = *cx;
    }
}



void FlashShape_Draw(FlashShape *shape, FlashProp *prop, Flash *flash) {
    FlashShapeQuad rec;
    FlashQuad quad;
    u16 count;
    u16 w;
    u16 h;
    u8 * __ptr32 __uptr data;
    u8 * __ptr32 __uptr img;
    FlashTex * __ptr32 __uptr tex;
    s32 i;
    FlashQuad * __ptr32 __uptr pq;

    data = Flash_GetRecord(flash->data, 4, shape->id);
    memcpy(&count, data + 8, 2);
    for (i = 0; i < count; i++) {
        FlashQuad * __ptr32 __uptr pm = &quad;

        pq = pm;
        tex = 0;
        memset(pm, 0, sizeof(quad));
        memset(&rec, 0, sizeof(rec));
        memcpy(&rec, data + 10 + i * sizeof(rec), sizeof(rec));
        if (rec.image >= 0) {
            img = Flash_GetRecord(flash->data, 3, rec.image);
            tex = flash->tex[rec.image];
            if (tex == 0) {
                continue;
            }
            quad.uv.v0 = 0;
            quad.uv.u0 = 0;
            quad.uv.tex = 0;
            memcpy(&w, img + 8, 2);
            memcpy(&h, img + 10, 2);
            quad.uv.u1 = w;
            quad.uv.v1 = h;
        }
        quad.pt[2][0] = rec.x0;
        quad.pt[3][0] = rec.x1;
        quad.pt[1][1] = rec.y0;
        quad.pt[3][1] = rec.y1;
        quad.pt[0][0] = rec.x0;
        quad.pt[1][0] = rec.x1;
        quad.pt[0][1] = rec.y0;
        quad.pt[2][1] = rec.y1;
        quad.rgba[0] = rec.rgba >> 24;
        quad.rgba[1] = (rec.rgba >> 16) & 0xFF;
        quad.rgba[2] = (rec.rgba & 0xFF00) >> 8;
        quad.rgba[3] = rec.rgba & 0xFF;

        if (prop && (prop->flags & 0x4000u) && tex) {
            FlashProp regular=*prop;s32 value=prop->uv.tex;
            regular.flags &= ~0x4000u; regular.uv.tex=0;regular.uv.u0=0;
            FlashDraw_TransformQuad(pq, &shape->mtx, &shape->cx, &regular, flash->ofs);
            FlashDraw_WideNumber(tex,pq,value,prop->uv.u1,prop->uv.v1-prop->uv.v0,prop->uv.u0);
            continue;
        }

        FlashDraw_TransformQuad(pq, &shape->mtx, &shape->cx, prop, flash->ofs);
        FlashDraw_Quad(tex, pq);
    }
}


void FlashClipList_Init(FlashClipList *list, Flash *flash) {
    FlashTag hdr;
    u8 * __ptr32 __uptr tag;
    u8 * __ptr32 __uptr rec;
    FlashClip * __ptr32 __uptr clip;
    s32 i;

    memset(&hdr, 0, sizeof(hdr));
    tag = Flash_FindTag(flash->data, 2);
    if (tag == 0) {
        return;
    }
    memcpy(&hdr, tag, sizeof(hdr));
    if (list->items == 0) {
        list->items = Heap_Alloc(hdr.count * sizeof(FlashClip), 0x20, 0, 2);
        memset(list->items, 0, hdr.count * sizeof(FlashClip));
    }
    list->count = hdr.count;
    for (i = 0; i < hdr.count; i++) {
        clip = &list->items[i];
        clip->index = i;
        rec = Flash_SkipRecords(tag, clip->index);
        memcpy(&clip->id, rec + 8, 2);
        clip->flags = 0;
        memset(&clip->prop, 0, sizeof(FlashProp));
        Flash_MtxIdentity(&clip->prop.mtx);
        Flash_CxformIdentity(&clip->prop.cx);
        clip->prop.alpha = 0x800000p-23f;
        ({ __auto_type __r2l8 = (flash); __auto_type __r2l9 = (Flash_GetRecord(flash->data, 6, clip->id)); __auto_type __r2l10 = (&clip->tl); FlashTl_Init(__r2l10, __r2l9, __r2l8); });
        list->depths += clip->tl.depths;
    }
}


void FlashClipList_Term(FlashClipList *list) {
    u32 i;

    for (i = 0; i < list->count; i++) {
        FlashTl_Term(&list->items[i].tl);
    }
    if (list->items != 0) {
        Heap_Free(list->items);
        list->items = 0;
    }
}


void FlashClipList_Advance(FlashClipList *list, u32 count) {
    u32 i;

    for (i = 0; i < list->count; i++) {
        if (list->items[i].flags & 8) {
            FlashTl_Advance(&list->items[i].tl, count, 1, 1);
        } else {
            FlashTl_Advance(&list->items[i].tl, count, 1, 0);
        }
    }
}


void FlashClipList_Reset(FlashClipList *list) {
    u32 i;

    for (i = 0; i < list->count; i++) {
        FlashClip_Reset(&list->items[i], 0);
    }
}


FlashClip *FlashClipList_FindFree(FlashClipList *list, u16 id) {
    u32 i;
    FlashClip * __ptr32 __uptr clip = list->items;

    for (i = 0; i < list->count; i++, clip++) {
        if (!(clip->flags & 1) && clip->id == id) {
            return clip;
        }
    }
    return 0;
}



FlashClip *FlashClip_Start(FlashClipList *list, u16 id, char *name, FlashMtx *mtx, FlashCxform *cx) {
    FlashClip * __ptr32 __uptr clip = FlashClipList_FindFree(list, id);

    if (clip == 0) {
        return 0;
    }
    memset(clip->name, 0, sizeof(clip->name));
    ({ __auto_type __r2l11 = (strlen(name)); __auto_type __r2l12 = (name); __auto_type __r2l13 = (clip->name); memcpy(__r2l13, __r2l12, __r2l11); });
    clip->flags |= 1 | 2;
    memset(&clip->prop, 0, sizeof(FlashProp));
    clip->prop.alpha = 0x800000p-23f;
    if (mtx != 0) {
        clip->prop.mtx = *mtx;
    } else {
        Flash_MtxIdentity(&clip->prop.mtx);
    }
    if (cx != 0) {
        clip->prop.cx = *cx;
    } else {
        Flash_CxformIdentity(&clip->prop.cx);
    }
    clip->preDraw = 0;
    clip->postDraw = 0;
    clip->preArg = 0;
    clip->postArg = 0;
    clip->tl.state |= 0x01;
    if (clip->tl.prev != 0) {
        clip->tl.frame = clip->tl.prev;
        clip->tl.state |= 0x04;
        clip->tl.prev = 0;
    }
    return clip;
}


void FlashClip_Set(FlashClip *clip, FlashMtx *mtx, FlashCxform *cx) {
    if (mtx != 0) {
        clip->prop.mtx = *mtx;
    }
    if (cx != 0) {
        clip->prop.cx = *cx;
    }
}


void FlashClip_Reset(FlashClip *clip, s32 arg) {
    memset(clip->name, 0, sizeof(clip->name));
    clip->flags = 0;
    memset(&clip->prop, 0, sizeof(FlashProp));
    clip->prop.alpha = 0x800000p-23f;
    Flash_MtxIdentity(&clip->prop.mtx);
    Flash_CxformIdentity(&clip->prop.cx);
    clip->preDraw = 0;
    clip->postDraw = 0;
    clip->preArg = 0;
    clip->postArg = 0;
    FlashTl_Rewind(&clip->tl, arg);
}


FlashClip *FlashClipList_FindByName(FlashClipList *list, char *name) {
    u32 i;
    FlashClip * __ptr32 __uptr clip = list->items;

    for (i = 0; i < list->count; i++, clip++) {
        if (strcmp(clip->name, name) == 0) {
            return clip;
        }
    }
    return 0;
}



void FlashClipList_FindRef(FlashClipList *list, char *parent, char *name, FlashRef *out) {
    s32 found = 0;
    u32 i;
    FlashClip * __ptr32 __uptr clip;

    memset(out, 0, sizeof(FlashRef));
    if (parent != 0) {
        clip = list->items;
        for (i = 0; i < list->count; i++, clip++) {
            if (strcmp(clip->name, parent) == 0) {
                FlashSlot * __ptr32 __uptr slot = clip->tl.slots;
                s32 j;

                for (j = 0; j < clip->tl.depths; j++) {
                    FlashClip * __ptr32 __uptr child = slot->clip;

                    slot++;
                    if (child != 0 && strcmp(child->name, name) == 0) {
                        found = 1;
                        out->index = child->index;
                        break;
                    }
                }
                break;
            }
        }
    } else {
        clip = list->items;
        for (i = 0; i < list->count; i++, clip++) {
            if (strcmp(clip->name, name) == 0) {
                if (found) {
                    out->more++;
                } else {
                    out->index = i;
                    found = 1;
                }
            }
        }
    }
    if (!found) {
        out->more = 0;
        out->index = -1;
    }
}


void FlashClipList_Play(FlashClipList *list, FlashRef *ref) {
    FlashClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->tl.state |= 0x01;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].tl.state |= 0x01;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_Stop(FlashClipList *list, FlashRef *ref) {
    FlashClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->tl.state &= ~0x01;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].tl.state &= ~0x01;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}




void Port_ModMenuDrawScene(Flash *flash) {
    static const char * __ptr32 __uptr const names[] = {
        "mc_menu_plate_1", "mc_menu_plate_2", "mc_menu_plate_3", "mc_menu_plate_4",
        "mc_menu_plate_5", "mc_menu_plate_6", "mc_menu_plate_7",
        "mc_menu_yajirusi_up", "mc_menu_yajirusi_down", "mc_menu_title", "mc_title",
        "mc_dragonball", "mc_ch_a_db_1", "mc_ch_a_db_2", "mc_ch_a_db_3",
        "mc_ch_a_db_4", "mc_ch_a_db_5", "mc_ch_a_db_6", "mc_ch_a_db_7"
    };
    FlashClip * __ptr32 __uptr saved[32]; u32 flags[32]; s32 n=0, i, j;
    if (flash->clips != 0) {
        for (i=0; i<(s32)flash->clips->count && n<32; i++) {
            FlashClip * __ptr32 __uptr clip=&flash->clips->items[i];
            for (j=0; j<(s32)(sizeof(names)/sizeof(names[0])); j++) {
                if (strcmp(clip->name,names[j])==0) {
                    saved[n]=clip; flags[n++]=clip->flags;
                    clip->flags &= ~2; break;
                }
            }
        }
    }


    {
        FlashSlot * __ptr32 __uptr slots[64]; FlashShape * __ptr32 __uptr shapes[64]; s32 count=0;
        if (flash->root != 0) {
            for (i=0; i<(s32)flash->root->depths; i++) {
                FlashSlot * __ptr32 __uptr slot=&flash->root->slots[i];
                if (slot->shape != 0 && count<64) {
                    slots[count]=slot; shapes[count++]=slot->shape; slot->shape=0;
                }
            }
        }
        Flash_Draw(flash);
        for (i=0; i<count; i++) slots[i]->shape=shapes[i];
    }
    for (i=0; i<n; i++) saved[i]->flags=flags[i];
}





void Port_TournamentDraw(Flash *flash, const char *selected) {
    FlashShape * __ptr32 __uptr saved[128]; FlashCxform colours[128]; s32 n=0,i,j;
    if (flash->clips != 0) for (i=0;i<(s32)flash->clips->count;i++) {
        FlashClip * __ptr32 __uptr clip=&flash->clips->items[i];
        s32 panel=(strstr(clip->name,"plate")!=0 || strstr(clip->name,"window")!=0 ||
                   strstr(clip->name,"waku")!=0 || strstr(clip->name,"cursor")!=0);
        s32 protect=(strstr(clip->name,"text")!=0 || strstr(clip->name,"icon")!=0 ||
                     strstr(clip->name,"face")!=0 || strstr(clip->name,"guide")!=0);
        s32 on=selected!=0 && strcmp(clip->name,selected)==0;
        if (!panel || protect || clip->tl.slots==0) continue;
        for(j=0;j<(s32)clip->tl.depths && n<128;j++) {
            FlashShape * __ptr32 __uptr shape=clip->tl.slots[j].shape;
            if(shape!=0) {
                saved[n]=shape;colours[n++]=shape->cx;
                shape->cx.mul[0]*=on?0x999999p-24f:0x8cccccp-24f;
                shape->cx.mul[1]*=on?0x8cccccp-24f:0xb33333p-25f;
                shape->cx.mul[2]*=on?0xccccccp-26f:0x800000p-24f;
                shape->cx.mul[3]*=on?0xe147aep-24f:0xc28f5cp-24f;
                shape->cx.add[0]+=on?75:40;shape->cx.add[1]+=on?50:13;shape->cx.add[2]+=on?8:25;
            }
        }
    }
    Flash_Draw(flash);
    for(i=n-1;i>=0;i--) saved[i]->cx=colours[i];
}
