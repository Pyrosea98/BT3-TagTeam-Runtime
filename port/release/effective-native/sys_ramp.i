# 1 "/src/src/sys/ramp.c"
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
# 1 "/src/src/sys/ramp.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/ramp.c" 2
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
# 3 "/src/src/sys/ramp.c" 2


void Ramp_Stop(Ramp *ramp) {
    ramp->state = (-1);
}


void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to) {
    ramp->state = 0;
    ramp->frames = seconds * 0xf00000p-19f;
    ramp->value = from;
    ramp->target = to;
    ramp->step = (to - from) / ramp->frames;
}


s32 Ramp_Step(Ramp *ramp) {
    if (ramp->state == (-1)) {
        return 1;
    }
    ramp->frames -= 0x800000p-23f;
    if (ramp->frames <= 0xd1b717p-37f) {
        ramp->value = ramp->target;
        return 1;
    }
    ramp->value += ramp->step;
    if (0x0p0f < ramp->step) {
        if (ramp->target < ramp->value) {
            ramp->value = ramp->target;
        }
    } else {
        if (ramp->value < ramp->target) {
            ramp->value = ramp->target;
        }
    }
    return 0;
}
