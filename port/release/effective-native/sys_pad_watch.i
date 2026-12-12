# 1 "/src/port/build/gen/src/src/sys/pad_watch.c"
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
# 1 "/src/port/build/gen/src/src/sys/pad_watch.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/sys/pad_watch.c" 2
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
# 3 "/src/port/build/gen/src/src/sys/pad_watch.c" 2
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
# 4 "/src/port/build/gen/src/src/sys/pad_watch.c" 2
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
# 5 "/src/port/build/gen/src/src/sys/pad_watch.c" 2
# 1 "include/sys/pad_watch.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad_watch.h" 2
# 37 "include/sys/pad_watch.h"
typedef struct PadWatch {
               s32 state[2];
               s32 raw[2];
               s32 count[2];
               s32 valid[2];
               s32 disabled;
               s32 message;
} PadWatch;

extern PadWatch * __ptr32 __uptr gPadWatch;

s32 PadWatch_IsConnected(s32 port);
void PadWatch_SetEnabled(s32 enable);
s32 PadWatch_GetMissing(s32 *port);
s32 PadWatch_IsPortMissing(s32 port);
void PadWatch_Update(void);
void PadWatch_DrawMessage(void);
void PadWatch_Init(void);
void PadWatch_Draw(void);
void PadWatch_Term(void);
# 6 "/src/port/build/gen/src/src/sys/pad_watch.c" 2

extern void *memset(void *dst, s32 value, u32 size);


typedef struct PadWatchBattleWork {
                 u8 unk0[0x19F8];
                 s32 running;
} PadWatchBattleWork;

typedef struct PadWatchProgress {
                u8 unk0[0x18];
                s32 mode;
                u8 unk1C[0x604];
                s32 unk620;
} PadWatchProgress;

typedef struct PadWatchCommonRes {
               u32 * __ptr32 __uptr boot;
} PadWatchCommonRes;

extern PadWatchProgress * __ptr32 __uptr gProgress;
extern PadWatchCommonRes * __ptr32 __uptr gCommonRes;

extern PadWatchBattleWork *Battle_GetWork(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 Battle_GetMode(void);
extern s32 BtlGame_IsReplay(void);
extern void Gfx_AddDefaultEnv(void);
extern s32 Font_GetCmdCount(void);
extern void Font_Flush(s32 font);
extern s32 Font_GetHeight(u16 *str);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetClip(s32 x0, s32 y0, s32 x1, s32 y1);
extern void Font_SetAlign(s32 align);
extern void Font_SetShadowMode(s32 a);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetShadowColorRGBA(s32 r, s32 g, s32 b, s32 a);


s32 PadWatch_IsConnected(s32 port) {
    return gPad[port].status != 0xFF;
}


void PadWatch_SetEnabled(s32 enable) {
    gPadWatch->disabled = enable == 0;
}
# 75 "/src/port/build/gen/src/src/sys/pad_watch.c"
s32 PadWatch_GetMissing(s32 *port) {
    if ((gPadWatch->valid[0] == 0 && gPadWatch->valid[1] == 0) || gPadWatch->message < 0) {
        return 0;
    }
    if (gPadWatch->valid[0] != 0 || gPadWatch->valid[1] != 0) {
        if (Battle_GetWork()->running != 0
                ? (BtlGame_IsReplay() == 0 && Battle_IsSplitScreen() != 0)
                : ((u32)(gProgress->mode - 0x27) < 2 && gProgress->unk620 == 1)) {
            if (!(gPadWatch->state[0] & 1)) {
                if (!(gPadWatch->state[1] & 1)) {
                    if (port != 0) {
                        *port = 0;
                    }
                } else {
                    if (port != 0) {
                        *port = 0;
                    }
                }
            } else if (!(gPadWatch->state[1] & 1)) {
                if (port != 0) {
                    *port = 1;
                }
            }
        } else {
            if (!(gPadWatch->state[0] & 1)) {
                if (port != 0) {
                    *port = 0;
                }
            }
        }
    }
    return 1;
}

                                                                  ;


s32 PadWatch_IsPortMissing(s32 port) {
    if (gPadWatch->valid[port] == 0 || gPadWatch->message < 0) {
        return 0;
    }
    if (Battle_GetWork()->running != 0
            ? (BtlGame_IsReplay() == 0 && Battle_IsSplitScreen() != 0)
            : ((u32)(gProgress->mode - 0x27) < 2 && gProgress->unk620 == 1)) {
        if (!(gPadWatch->state[port] & 1)) {
            return 1;
        }
    } else {
        if (!(gPadWatch->state[port] & 1)) {
            return 1;
        }
    }
    return 0;
}


void PadWatch_Update(void) {
    s32 now[2];
    s32 i;

    gPadWatch->message = (-1);
    for (i = 0; i < 2; i++) {
        now[i] = PadWatch_IsConnected(i);
        if (gPadWatch->raw[i] == now[i]) {
            if (gPadWatch->count[i] >= 6) {
                gPadWatch->valid[i] = 1;
                gPadWatch->state[i] = gPadWatch->raw[i];
            } else {
                gPadWatch->count[i]++;
            }
        } else {
            gPadWatch->valid[i] = 1;
            gPadWatch->count[i] = 0;
            gPadWatch->raw[i] = now[i];
        }
        now[i] = gPadWatch->state[i];
    }
    if (gPadWatch->disabled == 0 && (gPadWatch->valid[0] != 0 || gPadWatch->valid[1] != 0)) {
        if (Battle_GetWork()->running != 0
                ? (BtlGame_IsReplay() == 0 && Battle_IsSplitScreen() != 0)
                : ((u32)(gProgress->mode - 0x27) < 2 && gProgress->unk620 == 1)) {
            if (!(now[0] & 1)) {
                if (!(now[1] & 1)) {
                    gPadWatch->message = 2;
                } else {
                    gPadWatch->message = 0;
                }
            } else if (!(now[1] & 1)) {
                gPadWatch->message = 1;
            }
        } else {
            if (!(now[0] & 1)) {
                gPadWatch->message = 0;
            }
        }
    }
}


void PadWatch_DrawMessage(void) {
    s32 message = gPadWatch->message;

    if (gPadWatch->disabled == 0 && (Battle_GetWork()->running == 0 || Battle_GetMode() != 7) &&
        (gPadWatch->valid[0] != 0 || gPadWatch->valid[1] != 0) && message >= 0) {
        u32 * __ptr32 __uptr boot = gCommonRes->boot;
        s32 font = Font_GetCmdCount();
        u16 * __ptr32 __uptr text = (u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )boot + ((boot[9 + message] >> 2) << 2));
        s32 height = Font_GetHeight(text);
        s32 * __ptr32 __uptr fontPtr = &font;
        u64 * __ptr32 __uptr p;

        Gfx_AddDefaultEnv();
        p = Dma_BeginDirect();
        p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = 0x44;
        p[1] = 0x42;
        p += 2;
        p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
        p[1] = 0x5510;
        p += 2;
        p[0] = 0x46;
        p[1] = 0x3F80000060000000ULL;
        p += 2;
        p[0] = ((u64)(0x6F00) | ((u64)(0x7100) << 16) | ((u64)(0xFFFFFF) << 32));
        p[1] = ((u64)(0x9100) | ((u64)(0x8F00) << 16) | ((u64)(0xFFFFFF) << 32));
        Dma_EndDirect(p + 2);
        Font_PushStyle();
        Font_SetAlign(1);
        Font_SetShadowMode(1);
        Font_SetClip(0, 0, 0x200, 0x1C0);
        Font_SetColorRGBA(0xFF, 0xFF, 0xFF, 0x80);
        Font_SetShadowColorRGBA(0, 0, 0, 0x80);
        Font_PrintAt(0x100, 0xE0 - height / 2, text);
        Font_PopStyle();
        Font_Flush(*fontPtr);
    }
}


void PadWatch_Init(void) {
    s32 i;

    gPadWatch = Heap_Alloc(sizeof(PadWatch), 0x20, 0, 2);
    memset(gPadWatch, 0, sizeof(PadWatch));
    for (i = 0; i < 2; i++) {
        gPadWatch->raw[i] |= 1;
        gPadWatch->state[i] |= 1;
    }
}


void PadWatch_Draw(void) {
    PadWatch_DrawMessage();
}


void PadWatch_Term(void) {
    Heap_Free(gPadWatch);
    gPadWatch = 0;
}
