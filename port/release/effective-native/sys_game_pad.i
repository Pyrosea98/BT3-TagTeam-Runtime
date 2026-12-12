# 1 "/src/src/sys/game_pad.c"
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
# 1 "/src/src/sys/game_pad.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/game_pad.c" 2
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
# 3 "/src/src/sys/game_pad.c" 2
# 1 "include/sys/game_pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/game_pad.h" 2
# 86 "include/sys/game_pad.h"
void Pad_UpdateGameButtons(s32 pad);

u32 Pad_CalcRepeat(u32 held, u32 pressed, s32 *timer, u32 *last, s32 delay, s32 interval);

void Pad_SetRepeat(s32 delay, s32 interval);

s32 Pad_GetStatus(s32 pad);

s32 Pad_GetLastStatus(s32 pad);
# 4 "/src/src/sys/game_pad.c" 2


void Pad_UpdateGameButtons(s32 pad) {
    Pad * __ptr32 __uptr p = &gPad[pad];
    u32 btn = 0;

    if (Pad_IsHeld(pad, 0x00000080)) {
        btn |= 0x00000001;
    }
    if (Pad_IsHeld(pad, 0x00000020)) {
        btn |= 0x00000002;
    }
    if (Pad_IsHeld(pad, 0x00000040)) {
        btn |= 0x00000004;
    }
    if (Pad_IsHeld(pad, 0x00000010)) {
        btn |= 0x00000008;
    }
    if (Pad_IsHeld(pad, 0x00100000)) {
        btn |= 0x00000010;
    }
    if (Pad_IsHeld(pad, 0x00200000)) {
        btn |= 0x00000020;
    }
    if (Pad_IsHeld(pad, 0x00400000)) {
        btn |= 0x00000040;
    }
    if (Pad_IsHeld(pad, 0x00800000)) {
        btn |= 0x00000080;
    }
    if (Pad_IsHeld(pad, 0x00002000)) {
        btn |= 0x00000100;
    }
    if (Pad_IsHeld(pad, 0x00004000)) {
        btn |= 0x00000200;
    }
    if (Pad_IsHeld(pad, 0x00001000)) {
        btn |= 0x00000400;
    }
    if (Pad_IsHeld(pad, 0x00008000)) {
        btn |= 0x00000800;
    }
    if (Pad_IsHeld(pad, 0x00000008)) {
        btn |= 0x00001000;
    }
    if (Pad_IsHeld(pad, 0x00000001)) {
        btn |= 0x00002000;
    }
    if (Pad_IsHeld(pad, 0x00000400)) {
        btn |= 0x00004000;
    }
    if (Pad_IsHeld(pad, 0x00000100)) {
        btn |= 0x00008000;
    }
    if (Pad_IsHeld(pad, 0x00000800)) {
        btn |= 0x00010000;
    }
    if (Pad_IsHeld(pad, 0x00000200)) {
        btn |= 0x00020000;
    }
    if (Pad_IsHeld(pad, 0x00000002)) {
        btn |= 0x00040000;
    }
    if (Pad_IsHeld(pad, 0x00000004)) {
        btn |= 0x00080000;
    }
    if (Pad_IsHeld(pad, 0)) {
        btn |= 0x100000;
    }
    if (Pad_IsHeld(pad, 0x00000080)) {
        btn |= 0x00200000;
    }
    if (Pad_IsHeld(pad, 0x00000020)) {
        btn |= 0x00400000;
    }
    if (Pad_IsHeld(pad, 0x00000040)) {
        btn |= 0x00800000;
    }
    if (Pad_IsHeld(pad, 0x00000010)) {
        btn |= 0x01000000;
    }

    p->gamePressed = btn & ~p->gameHeld;
    p->gameHeld = btn;
    gPad[pad].gameRepeat = Pad_CalcRepeat(btn, p->gamePressed, &p->gameRepeatTimer, &p->gameRepeatLast,
                                          p->repeatDelay, p->repeatInterval);
    Pad_GetSticks(pad, p->gameLeft, p->gameRight);
    if (p->status < 4) {
        p->lastStatus = p->status;
    }
}


u32 Pad_CalcRepeat(u32 held, u32 pressed, s32 *timer, u32 *last, s32 delay, s32 interval) {
    u32 result = 0;

    if (held == *last && held != 0) {
        if (--*timer < 0) {
            *timer = interval;
            result = held;
        }
    } else {
        *last = held;
        *timer = delay;
    }
    if (pressed != 0) {
        result = pressed;
    }
    return result;
}


void Pad_SetRepeat(s32 delay, s32 interval) {
    s32 i;


    for (i = 0; i < 2 + 2; i++) {
        Port_Pad(i)->repeatDelay = delay;
        Port_Pad(i)->repeatInterval = interval;
    }






}


s32 Pad_GetStatus(s32 pad) {
    return gPad[pad].status;
}


s32 Pad_GetLastStatus(s32 pad) {
    return gPad[pad].lastStatus;
}
