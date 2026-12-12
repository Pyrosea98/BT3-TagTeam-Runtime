# 1 "/src/src/sys/vu1_packet.c"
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
# 1 "/src/src/sys/vu1_packet.c" 2
# 25 "/src/src/sys/vu1_packet.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 26 "/src/src/sys/vu1_packet.c" 2
# 1 "include/sys/vu1_packet.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/vu1_packet.h" 2
# 34 "include/sys/vu1_packet.h"
typedef struct Vu1Node {
               s32 size;
               s32 popCount;
               s32 last;
               s32 hasMesh;
               f32 pos[4];
               f32 rot[4];
               f32 unk30[4];
               f32 unk40[4];
               f32 parent[16];
               f32 world[16];
               f32 unkD0[4];
               f32 unkE0[4];
               u32 vif[1];
} Vu1Node;


typedef struct Vu1Key {
               f32 pos[3];
               u32 frame;
               f32 rot[4];
} Vu1Key;


typedef struct Vu1Track {
               u8 unk00[0xA];
               u16 keyCount;
               u32 unk0C;
               Vu1Key key[1];
} Vu1Track;


extern u8 D_002BF6B0[], D_002BFAB0[], D_002BFEA0[], D_002C01C0[], D_002C04F0[], D_002C1180[], D_002C1F00[], D_002C2D30[],
    D_002C3080[], D_002C3380[];

u32 *Vu1Pkt_CallProg7(u32 chain, f32 w);
u32 *Vu1Pkt_LoadProg7(void);
u32 *Vu1Pkt_CallProg0(u32 chain);
u32 *Vu1Pkt_LoadProg0(void);
u32 *Vu1Pkt_CallProg1(u32 obj);
u32 *Vu1Pkt_LoadProg1(void);
u32 *Vu1Pkt_CallProg2(u32 obj);
u32 *Vu1Pkt_LoadProg2(s32 alt);
void Vu1Pkt_CallProg4(u32 chain);
void Vu1Pkt_LoadProg4(void *mtx);

void Vu1Pkt_LoadProg4Prop(void *mtx, void *prop);

void Vu1Pkt_CallProg5(u32 chain, void *mtx);
void Vu1Pkt_LoadProg5(void *mtx);
void Vu1Node_OrFlags(Vu1Node *node, u32 bits0, u32 bits1);
void Vu1Node_Animate(Vu1Node *node, Vu1Track *track, void *mtx, f32 frame);
void Vu1Node_Draw(Vu1Node *node);
u32 *Vu1Pkt_CallProg8(Vu1Node *node);
u32 *Vu1Pkt_LoadProg8(void);
void Vu1Pkt_CallProg6(u32 chain);
void Vu1Pkt_LoadProg6(u8 *obj, void *mtx, f32 *vec);
# 27 "/src/src/sys/vu1_packet.c" 2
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
# 28 "/src/src/sys/vu1_packet.c" 2

extern void *memset(void *dst, s32 value, u32 size);
extern void Vec4_Set(void *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(void *dst, void *src);
extern void Mtx_StoreIdentity(void *m);
extern void Mtx_Mul(void *dst, void *a, void *b);
extern void Mtx_Copy(void *dst, void *src);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_PopN(s32 count);
extern void Vu0Cur_ResetStack(void);
extern void Vu0Cur_LoadMtx(void *m);
extern void Vu0Cur_StoreMtx(void *m);
extern void Vu0Cur_TranslateLocal(void *vec);
extern void Vu0Cur_RotateYXZ(void *vec);
extern void Vu0Clip_StoreMtx(void *m);
extern void Vu0Screen_StoreMtx(void *m);


u32 *Vu1Pkt_CallProg7(u32 chain, f32 w) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0xF0);

    Vu0Cur_StoreMtx(p + 4);
    Vu0Screen_StoreMtx(p + 0x14);
    Vu0Clip_StoreMtx(p + 0x24);
    ((f32 * __ptr32 __uptr )p)[0x37] = w;
    p[0] = 0x50000000 | 0xE;
    p[1] = chain & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0xD) << 16) | (0));
    p[0x38] = (0x15000000 | (0));
    p[0x39] = (0x03000000 | (0xD));
    p[0x3A] = (0x02000000 | (0x1F9));
    p[0x3B] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_LoadProg7(void) {
    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002C2D30, D_002C3080 - D_002C2D30);
    p = Dma_Alloc(0xF0);
    Vu0Screen_StoreMtx(p + 0x14);
    Vu0Clip_StoreMtx(p + 0x24);
    p[0] = 0x10000000 | 0xE;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0xD) << 16) | (0));
    p[0x38] = 0x00000000;
    p[0x39] = (0x03000000 | (0xD));
    p[0x3A] = (0x02000000 | (0x1F9));
    p[0x3B] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_CallProg0(u32 chain) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0x240);

    p[0] = 0x50000000 | 0x23;
    p[1] = chain & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x22) << 16) | (0));
    p[0x8C] = (0x15000000 | (0));
    p[0x8D] = (0x03000000 | (0x22));
    p[0x8E] = (0x02000000 | (0x1EF));
    p[0x8F] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_LoadProg0(void) {
    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002BF6B0, D_002BFAB0 - D_002BF6B0);
    p = Dma_Alloc(0x240);
    p[0] = 0x10000000 | 0x23;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x22) << 16) | (0));
    p[0x8C] = 0x00000000;
    p[0x8D] = (0x03000000 | (0x22));
    p[0x8E] = (0x02000000 | (0x1EF));
    p[0x8F] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_CallProg1(u32 obj) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0x240);

    p[0] = 0x50000000 | 0x23;
    p[1] = (obj + 0x60) & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x22) << 16) | (0));
    p[0x8C] = (0x15000000 | (0));
    p[0x8D] = (0x03000000 | (0x22));
    p[0x8E] = (0x02000000 | (0x1EF));
    p[0x8F] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_LoadProg1(void) {
    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002BFAB0, D_002BFEA0 - D_002BFAB0);
    p = Dma_Alloc(0x240);
    p[0] = 0x10000000 | 0x23;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x22) << 16) | (0));
    p[0x8C] = 0x00000000;
    p[0x8D] = (0x03000000 | (0x22));
    p[0x8E] = (0x02000000 | (0x1EF));
    p[0x8F] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_CallProg2(u32 obj) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0xD0);

    p[0] = 0x50000000 | 0xC;
    p[1] = (obj + 0x60) & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0xB) << 16) | (0));
    p[0x30] = (0x15000000 | (0));
    p[0x31] = (0x03000000 | (0x13));
    p[0x32] = (0x02000000 | (0x1F6));
    p[0x33] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_LoadProg2(s32 alt) {
    u32 * __ptr32 __uptr p;

    if (alt) {
        Dma_AddRef(D_002C01C0, D_002C04F0 - D_002C01C0);
    } else {
        Dma_AddRef(D_002BFEA0, D_002C01C0 - D_002BFEA0);
    }
    p = Dma_Alloc(0x150);
    p[0] = 0x10000000 | 0x14;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x13) << 16) | (0));
    p[0x50] = 0x00000000;
    p[0x51] = (0x03000000 | (0x13));
    p[0x52] = (0x02000000 | (0x1F6));
    p[0x53] = 0x00000000;
    return p;
}


void Vu1Pkt_CallProg4(u32 chain) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0x20);

    p[0] = 0x50000000 | 1;
    p[1] = chain & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = 0x00000000;
    p[4] = (0x15000000 | (0));
    p[5] = (0x03000000 | (0x8D));
    p[6] = (0x02000000 | (0x1B4));
    p[7] = 0x00000000;
}



static void vu1_prog4_setup(void *mtx, void *prop) {



    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002C04F0, D_002C1180 - D_002C04F0);
    p = Dma_Alloc(0xE0);
    Mtx_Copy(p + 0x24, mtx);
    Vu0Screen_StoreMtx(p + 4);
    Vu0Clip_StoreMtx(p + 0x14);

    if (prop != 0) {
        Mtx_Mul(p + 4, p + 4, prop);
        Mtx_Mul(p + 0x14, p + 0x14, prop);
    }

    p[0] = 0x10000000 | 0xD;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0xC) << 16) | (0));
    p[0x34] = 0x00000000;
    p[0x35] = (0x03000000 | (0x8D));
    p[0x36] = (0x02000000 | (0x1B4));
    p[0x37] = 0x00000000;
}


void Vu1Pkt_LoadProg4(void *mtx) {
    vu1_prog4_setup(mtx, 0);
}

void Vu1Pkt_LoadProg4Prop(void *mtx, void *prop) {
    vu1_prog4_setup(mtx, prop);
}



void Vu1Pkt_CallProg5(u32 chain, void *mtx) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0x60);

    Mtx_Copy(p + 4, mtx);
    p[0] = 0x50000000 | 5;
    p[1] = chain & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((4) << 16) | (0));
    p[0x14] = (0x15000000 | (0));
    p[0x15] = (0x03000000 | (0x8D));
    p[0x16] = (0x02000000 | (0x1B4));
    p[0x17] = 0x00000000;
}


void Vu1Pkt_LoadProg5(void *mtx) {
    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002C1180, D_002C1F00 - D_002C1180);
    p = Dma_Alloc(0x120);
    Mtx_StoreIdentity(p + 4);
    Mtx_Copy(p + 0x34, mtx);
    Vu0Screen_StoreMtx(p + 0x14);
    Vu0Clip_StoreMtx(p + 0x24);
    p[0] = 0x10000000 | 0x11;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x10) << 16) | (0));
    p[0x44] = 0x00000000;
    p[0x45] = (0x03000000 | (0x8D));
    p[0x46] = (0x02000000 | (0x1B4));
    p[0x47] = 0x00000000;
}


void Vu1Node_OrFlags(Vu1Node *node, u32 bits0, u32 bits1) {
    u32 * __ptr32 __uptr p;

    while (1) {
        if (node->hasMesh) {
            for (p = node->vif; *p != 0x70000000; p++) {
                if (*p == 0x6C038000) {
                    p[5] |= bits0;
                    p[6] |= bits1 << 5;
                }
            }
        }
        if (node->last) {
            break;
        }
        node = (Vu1Node * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + node->size);
    }
}






void Vu1Node_Animate(Vu1Node *node, Vu1Track *track, void *mtx, f32 frame) {
    Vu1Key * __ptr32 __uptr next;
    s32 i;
    s32 count;
    f32 t;

    Vu0Cur_ResetStack();
    Vu0Cur_LoadMtx(mtx);
    while (1) {
        Vu0Cur_Push();
        if (track != 0) {
            count = track->keyCount;
            next = track->key;
            for (i = 1; i < count; i++) {
                next++;
                if ((f32)(next - 1)->frame == frame) {
                    Vec4_Set(node->pos, (next - 1)->pos[0], (next - 1)->pos[1], (next - 1)->pos[2], (next - 1)->pos[3]);
                    Vec4_Set(node->rot, (next - 1)->rot[0], (next - 1)->rot[1], (next - 1)->rot[2], (next - 1)->rot[3]);
                    break;
                }
                if ((f32)(next - 1)->frame < frame && frame < (f32)next->frame) {
                    t = (frame - (f32)(next - 1)->frame) / (f32)(next->frame - (next - 1)->frame);
                    node->pos[0] = (next->pos[0] - (next - 1)->pos[0]) * t + (next - 1)->pos[0];
                    node->pos[1] = (next->pos[1] - (next - 1)->pos[1]) * t + (next - 1)->pos[1];
                    node->pos[2] = (next->pos[2] - (next - 1)->pos[2]) * t + (next - 1)->pos[2];
                    node->rot[0] = (next->rot[0] - (next - 1)->rot[0]) * t + (next - 1)->rot[0];
                    node->rot[1] = (next->rot[1] - (next - 1)->rot[1]) * t + (next - 1)->rot[1];
                    node->rot[2] = (next->rot[2] - (next - 1)->rot[2]) * t + (next - 1)->rot[2];
                    break;
                }
                if ((f32)next->frame == frame) {
                    Vec4_Set(node->pos, next->pos[0], next->pos[1], next->pos[2], next->pos[3]);
                    Vec4_Set(node->rot, next->rot[0], next->rot[1], next->rot[2], next->rot[3]);
                    break;
                }
            }
        }
        node->pos[3] = 0x800000p-23f;
        node->rot[3] = 0x800000p-23f;
        Vu0Cur_StoreMtx(node->parent);
        Vu0Cur_TranslateLocal(node->pos);
        Vu0Cur_RotateYXZ(node->rot);
        Vu0Cur_StoreMtx(node->world);
        Vec4_Copy(node->unkD0, node->unk30);
        Vec4_Copy(node->unkE0, node->unk40);
        if (node->popCount) {
            Vu0Cur_PopN(node->popCount);
        }
        if (node->last) {
            break;
        }
        node = (Vu1Node * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + node->size);
        if (track != 0) {
            track = (Vu1Track * __ptr32 __uptr )&track->key[track->keyCount];
        }
    }
}


void Vu1Node_Draw(Vu1Node *node) {
    u32 * __ptr32 __uptr p;

    while (1) {
        if (node->hasMesh) {
            p = Vu1Pkt_CallProg8(node);
            Mtx_Copy(p + 0x14, node->parent);
            Mtx_Copy(p + 4, node->world);
            Vec4_Copy(p + 0x24, node->unkD0);
            Vec4_Copy(p + 0x28, node->unkE0);
        }
        if (node->last) {
            break;
        }
        node = (Vu1Node * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + node->size);
    }
}


u32 *Vu1Pkt_CallProg8(Vu1Node *node) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0xC0);

    p[0] = 0x50000000 | 0xB;
    p[1] = (u32)node->vif & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0xA) << 16) | (0));
    p[0x2C] = (0x15000000 | (0));
    p[0x2D] = (0x03000000 | (0x12));
    p[0x2E] = (0x02000000 | (0x1F7));
    p[0x2F] = 0x00000000;
    return p;
}


u32 *Vu1Pkt_LoadProg8(void) {
    u32 * __ptr32 __uptr p;




    Dma_AddRef(D_002C3080, 0x300 / sizeof(D_002C3080[0]));



    p = Dma_Alloc(0x140);
    p[0] = 0x10000000 | 0x13;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x12) << 16) | (0));
    p[0x4C] = 0x00000000;
    p[0x4D] = (0x03000000 | (0x12));
    p[0x4E] = (0x02000000 | (0x1F7));
    p[0x4F] = 0x00000000;
    return p;
}


void Vu1Pkt_CallProg6(u32 chain) {
    u32 * __ptr32 __uptr p = Dma_Alloc(0x20);

    p[0] = 0x50000000 | 1;
    p[1] = chain & 0xFFFFFFFF;
    p[2] = 0x10000000;
    p[3] = 0x00000000;
    p[4] = (0x15000000 | (0));
    p[5] = (0x03000000 | (0x92));
    p[6] = (0x02000000 | (0x1B2));
    p[7] = 0x00000000;
}


void Vu1Pkt_LoadProg6(u8 *obj, void *mtx, f32 *vec) {
    u32 * __ptr32 __uptr p;

    Dma_AddRef(D_002C1F00, D_002C2D30 - D_002C1F00);
    p = Dma_Alloc(0x130);
    memset(p, 0, 0x130);
    Mtx_Copy(p + 0x24, obj + 0x100);
    Mtx_Mul(p + 4, obj + 0x80, obj + 0x40);
    Mtx_Mul(p + 0x14, obj + 0xC0, obj + 0x40);
    Mtx_Copy(p + 0x34, mtx);
    Vec4_Copy(p + 0x44, vec);
    p[0] = 0x10000000 | 0x12;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = (0x6C000000 | ((0x11) << 16) | (0));
    p[0x48] = 0x00000000;
    p[0x49] = (0x03000000 | (0x92));
    p[0x4A] = (0x02000000 | (0x1B2));
    p[0x4B] = 0x00000000;
}
