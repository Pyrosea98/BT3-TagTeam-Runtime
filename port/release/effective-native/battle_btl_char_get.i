# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c" 2
# 1 "include/battle/btl_char_get.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_get.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/btl_char_get.h" 2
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
# 7 "include/battle/btl_char_get.h" 2
# 16 "include/battle/btl_char_get.h"
typedef struct BtlCharVib {
               s32 enabled;
               f32 power;
               s32 time;
               s32 smallTime;
               s32 phase;
               s32 toggle;
} BtlCharVib;


typedef struct BtlCharVoice {
               s32 last[57];
               s32 timer[57];
} BtlCharVoice;


typedef struct BtlVoiceEntry {
              s16 first;
              s16 count;
              f32 interval;
} BtlVoiceEntry;


typedef struct BtlCharGetVitals {
               s32 hp;
               u8 unk4[0x30 - 0x4];
               s32 unk30;
} BtlCharGetVitals;


typedef struct BtlCharGetChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 Vec4 pos;
                 u8 unk20[0xFE0 - 0x20];
                 s32 unkFE0;
                 u8 unkFE4[0x1278 - 0xFE4];
                 s32 injectOn;
                 u8 unk127C[0x1320 - 0x127C];
                 s32 freeze;
                 u8 unk1324[0x1370 - 0x1324];
                 BtlCharVoice voice;
                 u8 unk1538[0x15D0 - 0x1538];
                 BtlCharVib vib;
                 u8 unk15E8[0x1600 - 0x15E8];
} BtlCharGetChr;


typedef struct BtlCharGetRoster {
               s32 count;
               BtlCharGetChr * __ptr32 __uptr chars;
               u8 unk8[0x14 - 0x8];
               s32 frame;
               u32 randState;
               s32 stageTimer;
               u8 unk20[0x28 - 0x20];
               BtlVoiceEntry * __ptr32 __uptr voiceTbl;
} BtlCharGetRoster;

f32 BtlUtil_WrapAngle(f32 a);
void BtlUtil_WrapAngles(Vec4 *dst, Vec4 *src);
f32 BtlUtil_LengthXZ(Vec4 *v);
f32 BtlUtil_ApproachF(f32 cur, f32 target, f32 step);
s32 BtlUtil_Approach(s32 cur, s32 target, s32 step);
f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
f32 BtlUtil_MinF(f32 a, f32 b);
f32 BtlUtil_MaxF(f32 a, f32 b);
s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
s32 BtlUtil_Min(s32 a, s32 b);
s32 BtlUtil_Max(s32 a, s32 b);
s32 BtlUtil_RoundUp(s32 n, s32 unit);
s32 BtlUtil_AngleToSector(f32 a);
s32 BtlChar_GetCount(void);
BtlCharGetChr *BtlChar_Get(s32 i);
BtlCharGetChr *BtlChar_FindByObjId(s32 objId);
BtlCharGetChr *BtlChar_FindBySide(s32 side);
void *BtlChar_GetObj(BtlCharGetChr *chr);
Vec4 *BtlChar_GetPos(BtlCharGetChr *chr);
Pad *BtlChar_GetPad(BtlCharGetChr *chr);
s32 BtlChar_IsFrozen(BtlCharGetChr *chr);
s32 BtlChar_IsFree(BtlCharGetChr *chr);
s32 BtlChar_IsDead(BtlCharGetChr *chr);
s32 BtlChar_TestMemberUnk70(BtlCharGetChr *chr);
s32 BtlChar_GetFrame(void);
s32 BtlChar_FrameMod(s32 n);
s32 BtlChar_Rand(void);
f32 BtlChar_RandF(void);
s32 BtlChar_IsStage4Or27(void);
f32 BtlChar_RingOutHeight(void);
f32 BtlChar_RingOutFallLimit(f32 groundY, s32 groundFlags);
f32 BtlChar_RingOutIntroHalfWidth(void);
void BtlChar_AddStageTimer(f32 seconds);
void BtlChar_SetVibration(BtlCharGetChr *chr, f32 power, f32 seconds);
void BtlChar_SetSmallVibration(BtlCharGetChr *chr, f32 seconds);
void BtlChar_Vibrate(BtlCharGetChr *chr, f32 power, f32 seconds);
void BtlChar_UpdateVibration(BtlCharGetChr *chr);
BtlVoiceEntry *BtlChar_GetVoiceEntry(s32 kind);
void BtlChar_PlayVoice(BtlCharGetChr *chr, s32 kind);
void BtlChar_StopVoiceOnFlag(BtlCharGetChr *chr);
void BtlChar_TickVoiceTimers(BtlCharGetChr *chr);
void BtlChar_PlayVoiceSingle(BtlCharGetChr *chr, s32 kind);
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c" 2

# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_ImportedArena(int stage);
int PortStages_Count(void);
const char *PortStages_File(int stage);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);
int PortStages_IsOtherWorldTournament(int id);
int PortStages_GrandTournamentIsland(void);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c" 2
extern f32 BtlStage_GetBottom(void);
extern f32 BtlStage_GetRadius(void);
# 16 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c"
extern f32 Port_sqrtf(f32 x);
extern f32 Port_sinf(f32 x);
extern void *BtlObj_Get(s32 id);
extern void BtlObj_SetSubState(void *obj, s32 state, s32 arg);
extern s32 BtlChar_TestFlag(BtlCharGetChr *chr, s32 bit);
extern s32 BattleReplay_IsActive(void);

extern s32 Port_RumbleTest(void);

extern s32 Battle_GetStage(void);
extern s32 Battle_GetMode(void);
extern s32 Voice_IsStopped(s32 voice);
extern void Voice_Stop(s32 voice);
extern BtlCharGetVitals *BtlMember_GetActiveGauge(BtlCharGetChr *chr);
extern s32 BtlChars_IsTimeStopped(void);
extern void BtlCharSnd_PlayOwn(BtlCharGetChr *chr, s32 line);
extern void BtlCharSnd_PlayVoice(BtlCharGetChr *chr, s32 line);
extern void BtlCharSnd_StopOwn(BtlCharGetChr *chr, s32 line);
extern s32 BtlScript_IsTextShown(void);

extern BtlCharGetRoster * __ptr32 __uptr gBtlChars;


f32 BtlUtil_WrapAngle(f32 a) {
    if (a < (-0xc90fdap-22f)) {
        a += 0xc90fdap-21f;
    }
    if (a > 0xc90fdap-22f) {
        a -= 0xc90fdap-21f;
    }
    return a;
}


void BtlUtil_WrapAngles(Vec4 *dst, Vec4 *src) {
    dst->x = BtlUtil_WrapAngle(src->x);
    dst->y = BtlUtil_WrapAngle(src->y);
    dst->z = BtlUtil_WrapAngle(src->z);
    dst->w = src->w;
}


f32 BtlUtil_LengthXZ(Vec4 *v) {
    return Port_sqrtf(v->x * v->x + v->z * v->z);
}


f32 BtlUtil_ApproachF(f32 cur, f32 target, f32 step) {
    step = __builtin_fabsf(step);
    if (cur + step < target) {
        cur += step;
    } else {
        cur -= step;
        if (!(target < cur)) {
            cur = target;
        }
    }
    return cur;
}


s32 BtlUtil_Approach(s32 cur, s32 target, s32 step) {
    step = __builtin_abs(step);
    if (cur + step < target) {
        cur += step;
    } else if (target < cur - step) {
        cur -= step;
    } else {
        cur = target;
    }
    return cur;
}


f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi) {
    if (v < lo) {
        v = lo;
    }
    if (hi < v) {
        v = hi;
    }
    return v;
}


f32 BtlUtil_MinF(f32 a, f32 b) {
    if (b < a) {
        a = b;
    }
    return a;
}


f32 BtlUtil_MaxF(f32 a, f32 b) {
    if (a < b) {
        a = b;
    }
    return a;
}


s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi) {
    if (v < lo) {
        v = lo;
    }
    if (hi < v) {
        v = hi;
    }
    return v;
}


s32 BtlUtil_Min(s32 a, s32 b) {
    return b < a ? b : a;
}


s32 BtlUtil_Max(s32 a, s32 b) {
    return a < b ? b : a;
}


s32 BtlUtil_RoundUp(s32 n, s32 unit) {
    s32 r = n % unit;

    if (r != 0) {
        n += unit - r;
    }
    return n;
}


s32 BtlUtil_AngleToSector(f32 a) {
    if (a < (-0x96cbe3p-22f)) {
        return 1;
    }
    if (a < (-0xc90fdap-24f)) {
        return 2;
    }
    if (a < 0xc90fdap-24f) {
        return 0;
    }
    if (a < 0x96cbe3p-22f) {
        return 3;
    }
    return 1;
}


s32 BtlChar_GetCount(void) {


    if(gBtlChars==0)return 0;

    return gBtlChars->count;
}


BtlCharGetChr *BtlChar_Get(s32 i) {
    return &gBtlChars->chars[i];
}


BtlCharGetChr *BtlChar_FindByObjId(s32 objId) {
    s32 i;

    if (gBtlChars == 0) {
        return 0;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlCharGetChr * __ptr32 __uptr chr = BtlChar_Get(i);

        if (chr->objId == objId) {
            return chr;
        }
    }
    return 0;
}


BtlCharGetChr *BtlChar_FindBySide(s32 side) {
    s32 i;

    if (gBtlChars == 0) {
        return 0;
    }





    if (side >= 2) {
        return side < BtlChar_GetCount() ? BtlChar_Get(side) : 0;
    }

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlCharGetChr * __ptr32 __uptr chr = BtlChar_Get(i);

        if (chr->side == side) {
            return chr;
        }
    }
    return 0;
}


void *BtlChar_GetObj(BtlCharGetChr *chr) {
    return BtlObj_Get(chr->objId);
}


Vec4 *BtlChar_GetPos(BtlCharGetChr *chr) {
    return &chr->pos;
}


Pad *BtlChar_GetPad(BtlCharGetChr *chr) {

    return Port_Pad(chr->pad);



}


s32 BtlChar_IsFrozen(BtlCharGetChr *chr) {
 {extern int TimeHeldActor(int);if(TimeHeldActor(chr->player))return 1;}

    {extern int Port_FusionConsumedActor(int);if(Port_FusionConsumedActor(chr->player))return 1;}


    return chr->freeze > 0;
}


s32 BtlChar_IsFree(BtlCharGetChr *chr) {
    if (BtlChar_IsDead(chr) || BtlChar_TestFlag(chr, 0xBE)) {
        return 0;
    }
    return chr->unkFE0 <= 0;
}


s32 BtlChar_IsDead(BtlCharGetChr *chr) {
    return BtlMember_GetActiveGauge(chr)->hp <= 0;
}


s32 BtlChar_TestMemberUnk70(BtlCharGetChr *chr) {
    return BtlMember_GetActiveGauge(chr)->unk30 != 0;
}


s32 BtlChar_GetFrame(void) {
    return gBtlChars->frame;
}


s32 BtlChar_FrameMod(s32 n) {
    if (n <= 0) {
        n = 1;
    }
    return gBtlChars->frame % n;
}


s32 BtlChar_Rand(void) {
    u64 state = gBtlChars->randState;
    s32 next = (state * 714025 + 4096) % 150889;

    if (!BtlChars_IsTimeStopped()) {
        gBtlChars->randState = next;
    }
    return next;
}


f32 BtlChar_RandF(void) {
    return (f32)(u32)BtlChar_Rand() / 0x935a40p-6f;
}


s32 BtlChar_IsStage4Or27(void) {
    s32 stage = Battle_GetStage();

    if (stage == 4 || stage == 27) {
        return 1;
    }

    return PortStages_IsOtherWorldTournament(stage) || PortStages_ImportedArena(stage) == 1;



}



f32 BtlChar_RingOutHeight(void) {

    if (PortStages_IsOtherWorldTournament(Battle_GetStage())) {
        return BtlStage_GetRadius() * 0xaaaaaap-31f;
    }


    if (PortStages_ImportedArena(Battle_GetStage()) == 1)
        return BtlStage_GetRadius() * 0xc77517p-30f;

    return (-0xa00000p-20f);
}



f32 BtlChar_RingOutFallLimit(f32 groundY, s32 groundFlags) {
    f32 limit = BtlChar_RingOutHeight();

    if (PortStages_IsOtherWorldTournament(Battle_GetStage()) &&
        groundY > limit &&
        groundY < BtlStage_GetBottom()) {
        return groundY + 0x800000p-23f;
    }



    if (PortStages_ImportedArena(Battle_GetStage()) == 1 && groundY > limit &&
        groundY < BtlStage_GetBottom())
        return groundY + 0x800000p-23f;

    return limit;
}

f32 BtlChar_RingOutIntroHalfWidth(void) {

    if (PortStages_IsOtherWorldTournament(Battle_GetStage())) {
        return BtlStage_GetRadius() * 0xbaaaaap-25f;
    }

    return 0xb90000p-16f;
}


void BtlChar_AddStageTimer(f32 seconds) {
    s32 frames = seconds * 0xf00000p-19f;

    if (BtlChar_IsStage4Or27() && gBtlChars != 0) {
        gBtlChars->stageTimer = BtlUtil_Min(gBtlChars->stageTimer + frames, 150);
    }
}


void BtlChar_SetVibration(BtlCharGetChr *chr, f32 power, f32 seconds) {
    BtlCharVib * __ptr32 __uptr vib = &chr->vib;

    if (power > 0x800000p-23f) {
        power = 0x800000p-23f;
    }
    if (vib->time <= 0 || vib->power < power) {
        vib->power = power;
        vib->time = seconds * 0xf00000p-19f;
    }
}


void BtlChar_SetSmallVibration(BtlCharGetChr *chr, f32 seconds) {
    BtlCharVib * __ptr32 __uptr vib = &chr->vib;
    s32 frames = seconds * 0xf00000p-19f;

    if (vib->smallTime < frames) {
        vib->smallTime = frames;
    }
}


void BtlChar_Vibrate(BtlCharGetChr *chr, f32 power, f32 seconds) {
    BtlChar_SetVibration(chr, power, seconds);
    BtlChar_SetSmallVibration(chr, seconds);
}


void BtlChar_UpdateVibration(BtlCharGetChr *chr) {
    BtlCharVib * __ptr32 __uptr vib = &chr->vib;





    if ((BattleReplay_IsActive() && !Port_RumbleTest()) || chr->injectOn) {



        vib->time = 0;
        vib->smallTime = 0;
    } else {
        s32 pad = chr->pad;
        s32 small = 0;
        f32 power = 0x0p0f;
        s32 t;
        s32 st;

        if (vib->time > 0) {
            f32 half = 0x800000p-24f;

            power = vib->power * ((Port_sinf((f32)vib->phase * 0x96cbe3p-18f / 0xf00000p-19f) * half + half) * half + half);
            vib->phase++;
        } else {
            vib->phase = 0;
        }
        if (vib->smallTime > 0) {
            small = (u32)vib->toggle % 2 == 0;
            vib->toggle++;
        } else {
            vib->toggle = 0;
        }
        Pad_AddVibration(pad, small, power);
        t = vib->time - 1;
        st = vib->smallTime - 1;
        if (t < 0) {
            t = 0;
        }
        if (st < 0) {
            st = 0;
        }
        vib->time = t;
        vib->smallTime = st;
    }
}


BtlVoiceEntry *BtlChar_GetVoiceEntry(s32 kind) {
    return &gBtlChars->voiceTbl[kind];
}


void BtlChar_PlayVoice(BtlCharGetChr *chr, s32 kind) {
    void * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlVoiceEntry * __ptr32 __uptr ent;
    s32 line;

    if (BtlChar_IsDead(chr)) {
        return;
    }
    if (chr->voice.timer[kind] > 0) {
        return;
    }
    if (Battle_GetMode() == 1 && kind >= 14) {
        if (kind < 17) {
            return;
        }
        if (kind == 34) {
            return;
        }
    }
    ent = BtlChar_GetVoiceEntry(kind);
    if (ent->count >= 2) {
        line = ent->first + BtlChar_FrameMod(ent->count - 1);
        if (line >= chr->voice.last[kind]) {
            line++;
        }
    } else {
        line = ent->first;
    }
    if (kind < 15) {
        BtlCharSnd_PlayOwn(chr, line);
        BtlObj_SetSubState(obj, 4, 0);
    } else {
        BtlCharSnd_PlayVoice(chr, line);
        BtlObj_SetSubState(obj, 2, line);
    }
    chr->voice.last[kind] = line;
    chr->voice.timer[kind] = ent->interval * 0xf00000p-19f;
}


void BtlChar_StopVoiceOnFlag(BtlCharGetChr *chr) {
    if (Battle_GetMode() == 1) {
        if (BtlScript_IsTextShown()) {
            return;
        }
    }
    if (BtlChar_TestFlag(chr, 0x129) && !Voice_IsStopped(chr->player)) {
        Voice_Stop(chr->player);
    }
}


void BtlChar_TickVoiceTimers(BtlCharGetChr *chr) {
    s32 i;

    for (i = 0; i < 57; i++) {
        if (chr->voice.timer[i] > 0) {
            chr->voice.timer[i]--;
        }
    }
}


void BtlChar_PlayVoiceSingle(BtlCharGetChr *chr, s32 kind) {
    BtlVoiceEntry * __ptr32 __uptr ent = BtlChar_GetVoiceEntry(kind);

    if (ent->count < 2) {
        BtlCharSnd_StopOwn(chr, ent->first);
    }
}


s32 Port_FusionRosterReady(void){return gBtlChars!=0;}
