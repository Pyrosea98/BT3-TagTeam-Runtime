# 1 "/src/src/sys/fade.c"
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
# 1 "/src/src/sys/fade.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/fade.c" 2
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
# 3 "/src/src/sys/fade.c" 2
# 1 "include/sys/fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/fade.h" 2
# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 6 "include/sys/fade.h" 2
# 47 "include/sys/fade.h"
typedef Ramp FadeRamp;


typedef struct Fade {
               f32 color[4];
               f32 from[4];
               f32 to[4];
               f32 delta[4];
               FadeRamp ramp;
               s32 flags;
               s32 unk5C;
} Fade;


typedef struct FadeColors {
               f32 clear[4];
               f32 opaque[4];
} FadeColors;

extern Fade gFade[3];
extern FadeColors gFadeColors[3];

void Fade_DrawRect(Fade *fade);
void FadeSlot_Reset(Fade *fade);
void FadeSlot_SetPause(Fade *fade, s32 pause);
void FadeSlot_CalcColor(Fade *fade);
s32 FadeSlot_IsPaused(Fade *fade);
s32 FadeSlot_IsActive(Fade *fade);
s32 FadeSlot_IsDone(Fade *fade);
void FadeSlot_Update(Fade *fade);
void FadeSlot_Draw(Fade *fade);
void Fade_Init(void);
void Fade_Term(void);
void Fade_ResetAll(void);
void Fade_Reset(s32 idx);
void Fade_PauseAll(s32 pause);
void Fade_Pause(s32 idx, s32 pause);
s32 Fade_IsPaused(s32 idx);
s32 Fade_IsActive(s32 idx);
s32 Fade_IsDone(s32 idx);
void Fade_Start(s32 idx, s32 dir, f32 seconds);
void Fade_UpdateAll(void);
void Fade_DrawScreen(void);
void Fade_DrawSlot2(void);
# 4 "/src/src/sys/fade.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Copy(f32 *dst, f32 *src);
extern void Vec4_Add(f32 *dst, f32 *a, f32 *b);
extern void Vec4_Sub(f32 *dst, f32 *a, f32 *b);
extern void Vec4_Scale(f32 *dst, f32 *src, f32 scale);
extern void Gfx_PutDefaultEnv(u64 * __ptr32 __uptr *pp);
# 19 "/src/src/sys/fade.c"
void Fade_DrawRect(Fade *fade) {
    u64 * __ptr32 __uptr p;
    u32 rgba;
    s32 i;

    p = Dma_BeginDirect();
    Gfx_PutDefaultEnv(&p);
    rgba = ((u32)fade->color[0] & 0xFF) | (((u32)fade->color[1] & 0xFF) << 8) | (((u32)fade->color[2] & 0xFF) << 16) |
           ((u32)fade->color[3] << 24);
    p[0] = ((u64)(4) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = (u64)rgba | (0x3F800000ULL << 32);
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    p[1] = 0x5 | (0x5 << 4);
    p += 2;
    for (i = 0; i < 16; i++) {
        p[0] = ((i * 32 + 1792) << 4) | ((1824 << 4) << 16);
        p[1] = ((u64)((i * 32 + 1792 + 32) << 4) | ((u64)((1824 + 448) << 4) << 16) | ((u64)(0) << 32));
        p += 2;
    }
    Dma_EndDirect(p);
}


void FadeSlot_Reset(Fade *fade) {
    fade->flags = 0;
    Ramp_Stop(&fade->ramp);
}


void FadeSlot_SetPause(Fade *fade, s32 pause) {
    if (FadeSlot_IsActive(fade)) {
        if (pause) {
            fade->flags |= 8;
        } else {
            fade->flags &= ~8;
        }
    }
}


void FadeSlot_CalcColor(Fade *fade) {
    Vec4_Scale(fade->color, fade->delta, fade->ramp.value);
    Vec4_Add(fade->color, fade->color, fade->from);
}


s32 FadeSlot_IsPaused(Fade *fade) {
    return (fade->flags >> 3) & 1;
}


s32 FadeSlot_IsActive(Fade *fade) {
    return fade->flags != 0;
}


s32 FadeSlot_IsDone(Fade *fade) {
    s32 done = 0;

    if (fade->flags & 4 || fade->flags == 0) {
        done = 1;
    }
    return done;
}


void FadeSlot_Update(Fade *fade) {
    if (FadeSlot_IsActive(fade) && !FadeSlot_IsPaused(fade)) {
        FadeSlot_CalcColor(fade);
        if (fade->flags & 4) {
            if ((s32)fade->color[3] == 0) {
                FadeSlot_Reset(fade);
            }
        } else if (Ramp_Step(&fade->ramp)) {
            fade->flags |= 4;
        }
        do {
        } while (0);
    }
}


void FadeSlot_Draw(Fade *fade) {
    if (FadeSlot_IsActive(fade)) {
        Fade_DrawRect(fade);
    }
}


void Fade_Init(void) {
    memset(gFade, 0, sizeof(Fade));
    Fade_ResetAll();
}


void Fade_Term(void) {
}


void Fade_ResetAll(void) {
    s32 i;

    for (i = 0; i < 3; i++) {
        FadeSlot_Reset(&gFade[i]);
    }
}


void Fade_Reset(s32 idx) {
    FadeSlot_Reset(&gFade[idx]);
}


void Fade_PauseAll(s32 pause) {
    s32 i;

    for (i = 0; i < 3; i++) {
        FadeSlot_SetPause(&gFade[i], pause);
    }
}


void Fade_Pause(s32 idx, s32 pause) {
    FadeSlot_SetPause(&gFade[idx], pause);
}


s32 Fade_IsPaused(s32 idx) {
    return FadeSlot_IsPaused(&gFade[idx]);
}


s32 Fade_IsActive(s32 idx) {
    return FadeSlot_IsActive(&gFade[idx]);
}


s32 Fade_IsDone(s32 idx) {
    return FadeSlot_IsDone(&gFade[idx]);
}


void Fade_Start(s32 idx, s32 dir, f32 seconds) {
    Fade * __ptr32 __uptr fade = &gFade[idx];

    switch (dir) {
    case 0:
        fade->flags = 1;
        Vec4_Copy(fade->from, gFadeColors[idx].clear);
        Vec4_Copy(fade->to, gFadeColors[idx].opaque);
        break;
    case 1:
        fade->flags = 2;
        Vec4_Copy(fade->from, gFadeColors[idx].opaque);
        Vec4_Copy(fade->to, gFadeColors[idx].clear);
        break;
    }
    Vec4_Sub(fade->delta, fade->to, fade->from);
    Ramp_Start(&fade->ramp, seconds, 0x0p0f, 0x800000p-23f);
    FadeSlot_Update(fade);
}


void Fade_UpdateAll(void) {
    s32 i;

    for (i = 0; i < 3; i++) {
        FadeSlot_Update(&gFade[i]);
    }
}


void Fade_DrawScreen(void) {
    Fade * __ptr32 __uptr fade = gFade;

    FadeSlot_Draw(fade);
    fade++;
    FadeSlot_Draw(fade);
    fade++;
}


void Fade_DrawSlot2(void) {
    FadeSlot_Draw(&gFade[2]);
}
static u64 timeXY(int x,int y){
 return ((u64)(1792+x)<<4)|((u64)(1824+y)<<20);
}
void TimeTint(int form,int age,int ki){
 int hit=form==428,flash=age<5?5-age:0;
 int pulse=(!hit&&ki<18000)?(age%6<3?age%6:6-age%6)*4:0;
 u64 * __ptr32 __uptr p=Dma_BeginDirect();
 Gfx_PutDefaultEnv(&p);
 u64 * __ptr32 __uptr tag=p;p+=2;
 do{*p++=(0x30000);*p++=(0x47);}while(0);
 do{*p++=(0xe0ULL|(0x31ULL<<24)|(1ULL<<32));*p++=(0x4e);}while(0);
 do{*p++=(0x46);*p++=(0);}while(0);
 do{*p++=((u64)(hit?0x922614:0x246799)|((u64)((hit?39:30)+pulse)<<24)|(0x3F800000ULL<<32));*p++=(1);}while(0);
 do{*p++=(timeXY(0,0));*p++=(5);}while(0);do{*p++=(timeXY(512,448));*p++=(5);}while(0);
 if(flash){
  do{*p++=(0x46);*p++=(0);}while(0);do{*p++=((u64)(hit?0xffe5cc:0xdbfaff)|((u64)(flash*7)<<24)|(0x3F800000ULL<<32));*p++=(1);}while(0);do{*p++=(timeXY(0,0));*p++=(5);}while(0);do{*p++=(timeXY(512,448));*p++=(5);}while(0);
 }
 tag[0]=(u64)((p-tag-2)/2)|0x8000ULL|(1ULL<<60);tag[1]=14;
 Dma_EndDirect(p);
}
