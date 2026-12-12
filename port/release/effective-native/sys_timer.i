# 1 "/src/src/sys/timer.c"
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
# 1 "/src/src/sys/timer.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/timer.c" 2
# 1 "include/sys/timer.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/timer.h" 2
# 22 "include/sys/timer.h"
void Timer_SetMode(s32 ch, u32 value, u8 op);
u32 Timer_GetMode(s32 ch);
void Timer_SetCompare(s32 ch, u32 value);
void Timer_SetCount(s32 ch, u32 value);
s32 Timer_ReadMicros(s32 ch);
s32 Timer_Stub(void);
void Timer_Init(s32 ch);
void Timer_Start(s32 ch);
void Timer_Stop(s32 ch);
void Timer_Reset(s32 ch);
s32 Timer_GetMicros(s32 ch);
f32 Timer_GetFrames(s32 ch);
# 3 "/src/src/sys/timer.c" 2
# 13 "/src/src/sys/timer.c"
extern u32 gTimerLines[2];


void Timer_SetMode(s32 ch, u32 value, u8 op) {
    switch (ch) {
    case 0:
        switch (op) {
        case '=':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (0) * 0x800)) = value;
            break;
        case '&':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (0) * 0x800)) &= value;
            break;
        case '|':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (0) * 0x800)) |= value;
            break;
        }
        break;
    case 1:
        switch (op) {
        case '=':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (1) * 0x800)) = value;
            break;
        case '&':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (1) * 0x800)) &= value;
            break;
        case '|':
            (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (1) * 0x800)) |= value;
            break;
        }
        break;
    }
}


u32 Timer_GetMode(s32 ch) {
    u32 mode = 0;

    switch (ch) {
    case 0:
        mode = (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (0) * 0x800));
        break;
    case 1:
        mode = (*(volatile u32 * __ptr32 __uptr )(0x10000010 + (1) * 0x800));
        break;
    }
    return mode;
}


void Timer_SetCompare(s32 ch, u32 value) {
    switch (ch) {
    case 0:
        (*(volatile u32 * __ptr32 __uptr )(0x10000020 + (0) * 0x800)) = value;
        break;
    case 1:
        (*(volatile u32 * __ptr32 __uptr )(0x10000020 + (1) * 0x800)) = value;
        break;
    }
}


void Timer_SetCount(s32 ch, u32 value) {
    switch (ch) {
    case 0:
        (*(volatile u32 * __ptr32 __uptr )(0x10000000 + (0) * 0x800)) = value;
        break;
    case 1:
        (*(volatile u32 * __ptr32 __uptr )(0x10000000 + (1) * 0x800)) = value;
        break;
    }
    gTimerLines[ch] = 0;
}


s32 Timer_ReadMicros(s32 ch) {
    u64 lines = 0;

    switch (ch) {
    case 0:
        lines = (*(volatile u32 * __ptr32 __uptr )(0x10000000 + (0) * 0x800));
        break;
    case 1:
        lines = (*(volatile u32 * __ptr32 __uptr )(0x10000000 + (1) * 0x800));
        break;
    }
    if (Timer_GetMode(ch) & 0x400) {
        gTimerLines[ch] += 0xFFFF;
        Timer_SetMode(ch, 0x400, '|');
    }
    lines += gTimerLines[ch];
    return lines * 1000000 / 15734;
}


s32 Timer_Stub(void) {
    return 0;
}


void Timer_Init(s32 ch) {
    ({ __auto_type __r2l1 = ('='); __auto_type __r2l2 = (0x003 | 0x040 | 0x100 | 0x200); __auto_type __r2l3 = (ch); Timer_SetMode(__r2l3, __r2l2, __r2l1); });
    Timer_SetCompare(ch, 0xFFFF);
}


void Timer_Start(s32 ch) {
    Timer_SetMode(ch, 0x080, '|');
    Timer_Reset(ch);
}


void Timer_Stop(s32 ch) {
    Timer_SetMode(ch, ~0x080, '&');
}


void Timer_Reset(s32 ch) {
    Timer_SetCount(ch, 0);
}


s32 Timer_GetMicros(s32 ch) {
    return Timer_ReadMicros(ch);
}


f32 Timer_GetFrames(s32 ch) {
    return (u32)(Timer_GetMicros(ch) * 60) / 0xf42400p-4f;
}
