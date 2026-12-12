# 1 "/tmp/bt3/src/sys/pad.c"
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
# 1 "/tmp/bt3/src/sys/pad.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/sys/pad.c" 2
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
# 3 "/tmp/bt3/src/sys/pad.c" 2

extern void *memset(void *dst, s32 value, u32 size);
extern f32 Port_sqrtf(f32 x);

extern s32 sceDbcInit(void);
extern s32 scePad2Init(s32 mode);
extern s32 scePad2CreateSocket(Pad2SocketParam *param, void *work);
extern s32 scePad2Read(s32 socket, u8 *data);
extern s32 scePad2GetButtonProfile(s32 socket, void *profile);
extern s32 scePad2GetState(s32 socket);
extern s32 sceVibGetProfile(s32 socket, u8 *profile);
extern s32 sceVibSetActParam(s32 socket, s32 profileSize, u8 *profile, s32 dataSize, void *data);

extern u32 Pad_CalcRepeat(u32 held, u32 pressed, s32 *timer, u32 *last, s32 delay, s32 interval);






Pad gPortPad[2];

Pad *Port_Pad(s32 pad) {
    return pad >= 2 && pad < 2 + 2 ? &gPortPad[pad - 2] : &gPad[pad < 0 ? 0 : pad];
}

u32 Port_PadPressed(s32 pad) {
    return pad >= 0 && pad < 2 + 2 ? Port_Pad(pad)->pressed : 0;
}

static void Port_PadUpdateExtra(void) {
    extern int Port_ExtraPadsOn(void);
    extern void Pad_Update(void);
    static s32 inside;
    static Pad kept[2];
    s32 i;

    if (inside || !Port_ExtraPadsOn()) {
        return;
    }
    if (gPortPad[0].socket != 2 || gPortPad[1].socket != 2 + 1) {
        for (i = 0; i < 2; i++) {
            gPortPad[i].socket = 2 + i;
            if (gPortPad[i].repeatDelay == 0) {
                gPortPad[i].repeatDelay = 20;
                gPortPad[i].repeatInterval = 1;
            }
        }
    }
    inside = 1;
    for (i = 0; i < 2; i++) {
        kept[i] = gPad[i];
        gPad[i] = gPortPad[i];
    }
    Pad_Update();
    for (i = 0; i < 2; i++) {
        gPortPad[i] = gPad[i];
        gPad[i] = kept[i];
    }
    inside = 0;
}

extern void Pad_UpdateGameButtons(s32 pad);


void Pad_Init(void) {
    Pad2SocketParam param;
    s32 i;

    sceDbcInit();
    scePad2Init(0);
    memset(gPad, 0, sizeof(gPad));

    memset(&param, 0, sizeof(param));
    param.option = 2;
    param.slot = 0;
    param.port = 0;
    gPad[0].socket = scePad2CreateSocket(&param, &gPad[0]);

    memset(&param, 0, sizeof(param));
    param.port = 1;
    param.option = 2;
    param.slot = 0;
    gPad[1].socket = scePad2CreateSocket(&param, &gPad[1]);

    for (i = 0; i < 2; i++) {
        gPad[i].repeatDelay = 20;
        gPad[i].repeatInterval = 1;
    }
}


void Pad_Stub0(void) {
}


void Pad_Stub1(void) {
}


void Pad_Stub2(void) {
}


void Pad_Stub3(void) {
}


static u32 privateBlocked[4];
static int privateX[4], privateY[4];
void PrivatePad_Release(void) {
    for (int i=0;i<2;i++) {
        Pad * __ptr32 __uptr p=&gPad[i];
        privateBlocked[i] |= p->held;
        privateX[i] = p->left[0] > 0x800000p-25f || p->left[0] < (-0x800000p-25f);
        privateY[i] = p->left[1] > 0x800000p-25f || p->left[1] < (-0x800000p-25f);
        p->held=p->pressed=p->repeat=p->gameHeld=p->gamePressed=p->gameRepeat=0;
        p->gameLeft[0]=p->gameLeft[1]=0;
    }
}
void Pad_Update(void) {
    s32 i;
    Pad * __ptr32 __uptr pad;
    u32 btn;
    f32 len;
    f32 inv;

    pad = gPad;
    for (i = 0; i < 2; i++, pad++) {
        pad->state = scePad2GetState(pad->socket);
        if (pad->state == 1) {
            pad->status = 0;
            switch (pad->phase) {
            case 0:
                Pad_GetVibProfile(i);

            case 1:
                pad->profileSize = scePad2GetButtonProfile(pad->socket, pad->profile);
                if (pad->profileSize >= 0) {
                    pad->phase++;
                }
                break;
            case 2:
                pad->dataSize = scePad2Read(pad->socket, pad->data);
                btn = ((pad->data[1] << 8) | pad->data[0]) ^ 0xFFFF;
                pad->right[0] = Pad_StickToFloat(pad->data[2], 50);
                pad->right[1] = Pad_StickToFloat(pad->data[3], 50);
                pad->left[0] = Pad_StickToFloat(pad->data[4], 50);
                pad->left[1] = Pad_StickToFloat(pad->data[5], 50);

                len = pad->right[0] * pad->right[0] + pad->right[1] * pad->right[1];
                if (0x800000p-23f < len) {
                    inv = 0x800000p-23f / Port_sqrtf(len);
                    pad->right[0] *= inv;
                    pad->right[1] *= inv;
                }
                len = pad->left[0] * pad->left[0] + pad->left[1] * pad->left[1];
                if (0x800000p-23f < len) {
                    inv = 0x800000p-23f / Port_sqrtf(len);
                    pad->left[0] *= inv;
                    pad->left[1] *= inv;
                }

                if (__builtin_fabsf(pad->left[0]) > __builtin_fabsf(pad->left[1])) {
                    if (0x800000p-24f < pad->left[0]) {
                        btn |= 0x00020000;
                    }
                    if (pad->left[0] < (-0x800000p-24f)) {
                        btn |= 0x00010000;
                    }
                } else {
                    if (0x800000p-24f < pad->left[1]) {
                        btn |= 0x00040000;
                    }
                    if (pad->left[1] < (-0x800000p-24f)) {
                        btn |= 0x00080000;
                    }
                }
                if (__builtin_fabsf(pad->right[0]) > __builtin_fabsf(pad->right[1])) {
                    if (0x800000p-24f < pad->right[0]) {
                        btn |= 0x00200000;
                    }
                    if (pad->right[0] < (-0x800000p-24f)) {
                        btn |= 0x00100000;
                    }
                } else {
                    if (0x800000p-24f < pad->right[1]) {
                        btn |= 0x00400000;
                    }
                    if (pad->right[1] < (-0x800000p-24f)) {
                        btn |= 0x00800000;
                    }
                }

                const int slot=pad->socket >= 0 && pad->socket < 4 ? pad->socket : i;
                privateBlocked[slot] &= btn;
                btn &= ~privateBlocked[slot];
                if (privateX[slot]) {
                    privateX[slot]=__builtin_fabsf(pad->left[0])>0x800000p-25f;
                    pad->left[0]=0;
                }
                if (privateY[slot]) {
                    privateY[slot]=__builtin_fabsf(pad->left[1])>0x800000p-25f;
                    pad->left[1]=0;
                }
                pad->held = btn;
                pad->pressed = btn & ~pad->prev;
                pad->prev = btn;
                pad->repeat = Pad_CalcRepeat(btn, pad->pressed, &pad->repeatTimer, &pad->repeatLast,
                                             pad->repeatDelay, pad->repeatInterval);

                if (Pad_IsDigitalOnly(i)) {
                    Pad_Reset(i);
                }
                Pad_UpdateGameButtons(i);
                break;
            }
        } else {
            pad->phase = 0;
            Pad_Reset(i);
        }
        Pad_SendActuator(i);
    }

    Port_PadUpdateExtra();

}


s32 Pad_IsHeld(s32 pad, u32 mask) {
    return Pad_TestMask(pad, gPad[pad].held, mask);
}


s32 Pad_IsPressed(s32 pad, u32 mask) {
    return Pad_TestMask(pad, gPad[pad].pressed, mask);
}


s32 Pad_IsRepeat(s32 pad, u32 mask) {
    return Pad_TestMask(pad, gPad[pad].repeat, mask);
}


void Pad_GetSticks(s32 pad, f32 *left, f32 *right) {
    left[0] = gPad[pad].left[0];
    left[1] = gPad[pad].left[1];
    right[0] = gPad[pad].right[0];
    right[1] = gPad[pad].right[1];
}


void Pad_AddVibration(s32 pad, s32 small, f32 power) {
    Pad * __ptr32 __uptr p = &gPad[pad];

    p->vibPower += power;
    p->vibSmall |= small != 0;
    if (0x800000p-23f < p->vibPower) {
        p->vibPower = 0x800000p-23f;
    }
}


s32 Pad_GetVibProfile(s32 pad) {
    Pad * __ptr32 __uptr p = &gPad[pad];

    return sceVibGetProfile(p->socket, p->vibProfile);
}


void Pad_SendActuator(s32 pad) {
    Pad * __ptr32 __uptr p = &gPad[pad];
    s32 power = p->vibPower * 0xfe0000p-17f;

    if (power >= 0x80) {
        power = 0x7F;
    }
    if (power < 0) {
        power = 0;
    }
    power <<= 1;
    power |= p->vibSmall;
    p->vibData = power;
    sceVibSetActParam(p->socket, 1, p->vibProfile, 2, &p->vibData);
    p->vibPower = 0x0p0f;
    p->vibSmall = 0;
}


void Pad_Reset(s32 pad) {
    Pad * __ptr32 __uptr p = &gPad[pad];

    gPad[pad].status = 0xFF;
    gPad[pad].gameHeld = 0;
    gPad[pad].gamePressed = 0;
    gPad[pad].gameRepeat = 0;
    gPad[pad].gameRepeatTimer = 0;
    gPad[pad].gameRepeatLast = 0;
    memset(p->data, 0, sizeof(p->data));
    p->data[0] = 0xFF;
    p->data[1] = 0xFF;
    p->data[2] = 0x80;
    p->data[3] = 0x80;
    p->data[4] = 0x80;
    p->data[5] = 0x80;
    p->left[0] = 0x0p0f;
    p->left[1] = 0x0p0f;
    p->right[0] = 0x0p0f;
    p->right[1] = 0x0p0f;
    p->unk140 = 0;
    p->unk144 = 0;
    p->held = 0;
    p->prev = 0;
    p->pressed = 0;
    p->repeat = 0;
    p->repeatTimer = 0;
    p->repeatLast = 0;
}



s32 Pad_IsDigitalOnly(s32 pad) {
    Pad * __ptr32 __uptr p = &gPad[pad];

    return p->profile[0] == 0xF9 && p->profile[1] == 0xFF && p->profile[2] == 0 && p->profile[3] == 0;
}


s32 Pad_TestMask(s32 pad, u32 bits, u32 mask) {
    return (bits & mask) != 0;
}


f32 Pad_StickToFloat(u8 raw, s32 deadzone) {
    f32 value = (f32)raw - 0xff0000p-17f;

    if (0x0p0f < value) {
        value -= (f32)deadzone;
        if (value < 0x0p0f) {
            value = 0x0p0f;
        }
    } else {
        value += (f32)deadzone;
        if (0x0p0f < value) {
            value = 0x0p0f;
        }
    }
    return value / (0xff0000p-17f - (f32)deadzone);
}
