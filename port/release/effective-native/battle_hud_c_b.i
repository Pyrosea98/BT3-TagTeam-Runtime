# 1 "/tmp/bt3/src/battle/hud_c_b.c"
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
# 1 "/tmp/bt3/src/battle/hud_c_b.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 2 "/tmp/bt3/src/battle/hud_c_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 3 "/tmp/bt3/src/battle/hud_c_b.c" 2
# 1 "include/battle/hud_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_c.h" 2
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
# 6 "include/battle/hud_c.h" 2
# 16 "include/battle/hud_c.h"
typedef struct HudCSprite {
               union {
        u32 flags;
        struct {
            u32 hidden : 1;
            u32 mirror : 1;
        };
    };
               s16 tex;
               u16 texSub;
               s16 x0;
               s16 x1;
               s16 y0;
               s16 y1;
               s16 u0;
               s16 u1;
               s16 v0;
               s16 v1;
               u8 r;
               u8 g;
               u8 b;
               u8 a;
} HudCSprite;





typedef struct HudCTex {
               u8 unk0[8];
               s32 imageSize;
               s32 clutSize;
               u8 unk10[8];
               s32 imageWidth;
               s32 clutWidth;
               s32 imageBlock;
               s32 clutBlock;
               s32 mark;
               s32 unk2C;
               u64 tex0;
               void * __ptr32 __uptr image;
               void * __ptr32 __uptr clut;
} HudCTex;


typedef struct HudCRes {
               s32 texCount;
               s32 unk4[3];
               HudCTex * __ptr32 __uptr tex;
} HudCRes;


typedef struct HudCNode HudCNode;
struct HudCNode {
               u32 flags;
               f32 rot;
               s32 unk8[2];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 spriteCount;
               HudCSprite * __ptr32 __uptr * __ptr32 __uptr sprites;
               u32 childCount;
               HudCNode * __ptr32 __uptr * __ptr32 __uptr children;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
};






void HudGauge_Term(void);
void HudGauge_Reset(void);


void HudCombo_SelectSide(s32 side);
void HudCombo_SetMessage(s32 side, s32 message);
void HudCombo_SetText(s32 side, s32 text);
void HudCombo_SetDamage(s32 side, s32 damage, s32 isNew);
void HudCombo_SetHits(s32 side, u32 hits);
void HudCombo_SlideOut(f32 seconds);
void HudCombo_SlideIn(f32 seconds);
void HudCombo_DrawText(void);
void HudCombo_Init(HudCNode * __ptr32 __uptr *out, HudCRes *res);
void HudCombo_Term(void);
void HudCombo_Reset(void);


void HudGfx_CallBegin(void (*fn)(s32));
void HudGfx_CallEnd(void (*fn)(s32));
void HudSprite_Show(HudCSprite *spr, s32 show);
void HudSprite_SetMirror(HudCSprite *spr, s32 mirror);
void HudSprite_SetRect(HudCSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
void HudSprite_SetUv(HudCSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
void HudSprite_SetTex(HudCSprite *spr, s32 tex, s32 sub);
void HudSprite_SetColor(HudCSprite *spr, s32 r, s32 g, s32 b, s32 a);
void HudSprite_InitPlain(HudCSprite *spr, u8 r, u8 g, u8 b, u8 a);
void HudSprite_Move(HudCSprite *spr, s32 dx, s32 dy);
void HudSprite_MoveUv(HudCSprite *spr, s32 du, s32 dv);
void HudSprite_FlipU(HudCSprite *spr);
void HudSprite_FlipV(HudCSprite *spr);
void HudSprite_Scale(HudCSprite *spr, f32 sx, f32 sy);
void HudSprite_Center(HudCSprite *spr);
void HudSprite_InitTex(HudCSprite *spr, HudCRes *res, s32 tex, s32 sub);
void HudRes_UploadTex(HudCRes *res, s32 tex, s32 sub, s32 tbp, s32 cbp);
void HudSprite_DrawAlphaClear(HudCSprite *spr);
void HudSprite_DrawAlphaSet(HudCSprite *spr);
void HudGfx_ClearAlpha(void);
void HudGfx_SetEnv(void);
void HudSprite_DrawAt(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 tbp, s32 cbp);
void HudSprite_DrawGradient(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 colorL, s32 colorR);
# 4 "/tmp/bt3/src/battle/hud_c_b.c" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 5 "/tmp/bt3/src/battle/hud_c_b.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 6 "/tmp/bt3/src/battle/hud_c_b.c" 2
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
# 7 "/tmp/bt3/src/battle/hud_c_b.c" 2





extern int Port_HudSwap(void);
# 76 "/tmp/bt3/src/battle/hud_c_b.c"
typedef struct HudCombo {
                HudCRes * __ptr32 __uptr res;
                HudCSprite * __ptr32 __uptr sprites;
                HudCNode * __ptr32 __uptr nodes;
                s32 side;
                s32 msgState[2];
                s32 dmgState[2];
                s32 hitState[2];
                s32 textState[2];
                s32 msg[2];
                s32 damage[2];
                s32 damageFrom[2];
                u32 hits[2];
                s32 hitsRaw[2];
                s32 hitsPrev[2];
                s32 text[2];
                Ramp msgRamp[2];
                Ramp textRamp[2];
                Ramp dmgRamp[2];
                Ramp hitRamp[2];
                Ramp countRamp[2];
                Ramp hide;
                u16 lastDigit[2];
                s32 textPos[2][2];
                f32 textAlpha[2];
} HudCombo;


typedef struct HudCObj {
               u8 unk0[0xBC];
               void * __ptr32 __uptr skillScript;
} HudCObj;


HudCombo * __ptr32 __uptr gHudCombo = 0;

extern void *memset(void *dst, s32 c, u32 n);
extern void Vu0Cur_StoreMtx(f32 (* __ptr32 __uptr m)[4]);
extern HudCObj *BtlCtrl_GetObj(s32 side);
extern void BtlMenu_SetScript2(void *script);
extern void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);


static u16 sTechniqueName[2][160];
extern void BtlText_CopyName(u16 *, s32, const u16 *, s32);
extern void BtlText_DrawName(s32, s32, u16 *, s32, f32);


extern void HudSprite_Draw(HudCSprite *spr, HudCRes *res, s32 ctx2);
extern void HudNode_Show(HudCNode *node, s32 show);
extern void HudNode_SetPos(HudCNode *node, s32 x, s32 y);
extern void HudNode_SetOfs(HudCNode *node, s32 x, s32 y);



static inline void HudCombo_Zero(void *p, u32 size) {
    memset(p, 0, size);
}

void HudCombo_UpdateMessage(HudCNode *node);
void HudCombo_UpdateText(HudCNode *node);
void HudCombo_UpdateDamage(HudCNode *node);
void HudCombo_UpdateHits(HudCNode *node);
void HudCombo_DrawSprites(HudCNode *node);
void HudCombo_StoreTextPos(HudCNode *node);



void HudCombo_UpdateRoot(HudCNode *node) {
    if (!(Battle_GetWork()->flags & 0x100) && gHudCombo->side == 0) {
        Ramp_Step(&gHudCombo->hide);
    }
    if (((gHudCombo->side) ^ Port_HudSwap()) == 0) {
        HudNode_SetPos(node, gHudCombo->hide.value * (-0x800000p-15f), gHudCombo->hide.value * 0x0p0f);
    } else {
        HudNode_SetPos(node, gHudCombo->hide.value * 0x800000p-15f, gHudCombo->hide.value * 0x0p0f);
    }
}



void HudCombo_UpdateMessage(HudCNode *node) {
    f32 pos[2];
    s32 msg = gHudCombo->msg[gHudCombo->side];
    Ramp * __ptr32 __uptr ramp = &gHudCombo->msgRamp[gHudCombo->side];
    HudCSprite * __ptr32 __uptr spr;
    f32 width;
    s32 done;

    HudCombo_Zero(pos, sizeof(pos));
    spr = &gHudCombo->sprites[0];
    switch (msg) {
    case 0:
        HudSprite_InitTex(spr, gHudCombo->res, 3, 0);
        break;
    case 1:
        HudSprite_InitTex(spr, gHudCombo->res, 4, 0);
        break;
    case 2:
        HudSprite_InitTex(spr, gHudCombo->res, 5, 0);
        break;
    case 3:
        HudSprite_InitTex(spr, gHudCombo->res, 6, 0);
        break;
    case 4:
        HudSprite_InitTex(spr, gHudCombo->res, 7, 0);
        break;
    }
    width = -(f32)(spr->u1 - spr->u0);
    HudSprite_Show(spr, 1);
    switch (gHudCombo->msgState[gHudCombo->side]) {
    case 0:
        Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
        gHudCombo->msgState[gHudCombo->side]++;

    case 1:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            Ramp_Start(ramp, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
            gHudCombo->msgState[gHudCombo->side]++;
            pos[0] = 0x0p0f;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 2:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
            gHudCombo->msgState[gHudCombo->side]++;
        }
        break;
    case 3:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            HudSprite_Show(spr, 0);
            gHudCombo->msgState[gHudCombo->side]++;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 4:
    default:
        HudSprite_Show(spr, 0);
        return;
    }
    pos[0] += 0xa00000p-21f;
    if (msg == 4) {
        pos[1] += 0x9b0000p-15f;
    }
    if (((gHudCombo->side) ^ Port_HudSwap()) == 0) {
        HudNode_SetOfs(node, pos[0], pos[1]);
    } else {
        HudNode_SetOfs(node, 372 - (s32)pos[0], pos[1]);
    }
}


void HudCombo_UpdateText(HudCNode *node) {
    f32 pos[2];
    s32 alpha = 0x80;
    Ramp * __ptr32 __uptr ramp = &gHudCombo->textRamp[gHudCombo->side];
    HudCSprite * __ptr32 __uptr spr;
    f32 width;
    s32 done;

    HudCombo_Zero(pos, sizeof(pos));
    spr = &gHudCombo->sprites[1];
    width = -(f32)(spr->u1 - spr->u0);
    HudSprite_Show(spr, 1);
    switch (gHudCombo->textState[gHudCombo->side]) {
    case 0:
        Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        gHudCombo->textState[gHudCombo->side]++;

    case 1:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            Ramp_Start(ramp, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
            alpha = 0x80;
            gHudCombo->textState[gHudCombo->side]++;
            pos[0] = 0x0p0f;
        } else {
            pos[0] = width * ramp->value;
            alpha = (u8)(ramp->value * 0x800000p-16f);
        }
        break;
    case 2:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            gHudCombo->textState[gHudCombo->side]++;
        }
        break;
    case 3:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            HudSprite_Show(spr, 0);
            alpha = 0;
            gHudCombo->textState[gHudCombo->side]++;
        } else {
            pos[0] = width * ramp->value;
            alpha = (u8)(ramp->value * 0x800000p-16f);
        }
        break;
    case 4:
    default:
        HudSprite_Show(spr, 0);
        return;
    }
    HudSprite_SetColor(spr, 0x80, 0x80, 0x80, alpha);
    pos[0] += 0xf00000p-20f;
    if (((gHudCombo->side) ^ Port_HudSwap()) == 0) {
        HudNode_SetOfs(node, pos[0], pos[1]);
    } else {
        HudNode_SetOfs(node, 512 - (s32)pos[0], pos[1]);
    }
}



static s32 HudCombo_ExtraWidth(u32 value,s32 original,s32 step){
 s32 digits=1;while(value>=10){value/=10;digits++;}return digits>original?(digits-original)*step:0;
}


void HudCombo_SetHitDigits(HudCNode *node) {
    u32 Port_pow[7] = {1,10,100,1000,10000,100000,1000000};
    u16 uvs[10][4] = {
        { 0x01, 0x1F, 0x00, 0x20 }, { 0x21, 0x3F, 0x00, 0x20 }, { 0x41, 0x5F, 0x00, 0x20 }, { 0x61, 0x7F, 0x00, 0x20 },
        { 0x01, 0x1F, 0x20, 0x40 }, { 0x21, 0x3F, 0x20, 0x40 }, { 0x41, 0x5F, 0x20, 0x40 }, { 0x61, 0x7F, 0x20, 0x40 },
        { 0x01, 0x1F, 0x40, 0x60 }, { 0x21, 0x3F, 0x40, 0x60 },
    };
    s32 ofs[2];
    u32 hits;
    s32 i;
    HudCSprite * __ptr32 __uptr spr;
    u32 digit;

    HudCombo_Zero(ofs, sizeof(ofs));
    hits = gHudCombo->hits[gHudCombo->side];
    ofs[0] = 36;
    ofs[1] = 0;
    for (i = 0; (u32)i < 6; i++) {
        spr = node->sprites[i + 1];
        HudSprite_InitTex(spr, gHudCombo->res, 0, 0);
        HudSprite_SetRect(spr, 1, 30, -32, 0);
        digit = hits % Port_pow[i + 1] / Port_pow[i];
        HudSprite_Show(spr, 1);
        {
            s32 step = -22;

            HudSprite_Move(spr, step * i + ofs[0], ofs[1]);
        }
        HudSprite_SetUv(spr, uvs[digit][0], uvs[digit][1], uvs[digit][2], uvs[digit][3]);
    }
    i = 6 -1;
    do {
        spr = node->sprites[i + 1];
        i--;
        if (spr->u0 != uvs[0][0] || spr->v0 != uvs[0][2]) {
            break;
        }
        HudSprite_Show(spr, 0);
    } while (i > 0);
}





void HudCombo_SetDamageDigits(HudCNode *node) {
    Ramp * __ptr32 __uptr ramp = &gHudCombo->countRamp[gHudCombo->side];
    u32 Port_pow[10] = {1,10,100,1000,10000,100000,1000000,10000000,100000000,1000000000};
    u16 uvs[10][4] = {
        { 0x00, 0x20, 0x00, 0x20 }, { 0x20, 0x40, 0x00, 0x20 }, { 0x40, 0x60, 0x00, 0x20 }, { 0x60, 0x80, 0x00, 0x20 },
        { 0x00, 0x20, 0x20, 0x40 }, { 0x20, 0x40, 0x20, 0x40 }, { 0x40, 0x60, 0x20, 0x40 }, { 0x60, 0x80, 0x20, 0x40 },
        { 0x00, 0x20, 0x40, 0x60 }, { 0x20, 0x40, 0x40, 0x60 },
    };
    s32 ofs[2];
    u32 value;
    s32 i;
    HudCSprite * __ptr32 __uptr spr;
    u32 digit;

    HudCombo_Zero(ofs, sizeof(ofs));
    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(ramp);
    }
    if (gHudCombo->damage[gHudCombo->side] < 2 || ramp->value == ramp->target) {
        value = gHudCombo->damage[gHudCombo->side];
    } else {
        value = gHudCombo->damageFrom[gHudCombo->side];
        value = (f32)value +
                (f32)(gHudCombo->damage[gHudCombo->side] - gHudCombo->damageFrom[gHudCombo->side]) * ramp->value;
    }
    if (value > 2147483647) {
        value = 2147483647;
    }
    HudSprite_SetRect(node->sprites[0],0,128,0,32);
    ({ __auto_type __r2l1 = (-HudCombo_ExtraWidth(gHudCombo->damage[gHudCombo->side],5,12)); __auto_type __r2l2 = (node->sprites[0]); HudSprite_Move(__r2l2, __r2l1, 0); });
    ofs[0] = 96;
    ofs[1] = 0;
    for (i = 0; (u32)i < 10; i++) {
        spr = node->sprites[i + 1];
        HudSprite_InitTex(spr, gHudCombo->res, 1, 0);
        HudSprite_SetRect(spr, 1, 31, 1, 31);
        digit = value / Port_pow[i] % 10;
        if (!(Battle_GetWork()->flags & 0x100) && i == 0 && value - 100 <= 99898 && ramp->value != ramp->target) {
            do {
                digit = Rand_IntRange(0, 9);
            } while (digit == gHudCombo->lastDigit[gHudCombo->side]);
            gHudCombo->lastDigit[gHudCombo->side] = digit;
        }
        HudSprite_Show(spr, 1);
        {
            s32 step = -12;

            HudSprite_Move(spr, step * i + ofs[0], ofs[1]);
        }
        HudSprite_SetUv(spr, uvs[digit][0] + 1, uvs[digit][1] - 1, uvs[digit][2] + 1, uvs[digit][3] - 1);
    }
    i = 10 -1;
    do {
        spr = node->sprites[i + 1];
        i--;
        if (spr->u0 != 1 || spr->v0 != 1) {
            break;
        }
        HudSprite_Show(spr, 0);
    } while (i > 0);
}



void HudCombo_UpdateDamage(HudCNode *node) {
    f32 pos[2];
    Ramp * __ptr32 __uptr ramp = &gHudCombo->dmgRamp[gHudCombo->side];
    HudCSprite * __ptr32 __uptr spr;
    f32 width;
    s32 done;

    HudCombo_Zero(pos, sizeof(pos));
    spr = &gHudCombo->sprites[2];
    width = -(f32)(spr->u1 - spr->u0 + HudCombo_ExtraWidth(gHudCombo->damage[gHudCombo->side],5,12));
    HudCombo_SetDamageDigits(node);
    HudNode_Show(node, 1);
    switch (gHudCombo->dmgState[gHudCombo->side]) {
    case 0:
        HudNode_Show(node, 1);
        Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
        gHudCombo->dmgState[gHudCombo->side]++;

    case 1:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            gHudCombo->dmgState[gHudCombo->side] = 3;
            pos[0] = 0x0p0f;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 4:
        Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        gHudCombo->dmgState[gHudCombo->side]++;

    case 5:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            if (ramp->value == 0x800000p-23f) {
                Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            } else if (ramp->value == 0x0p0f) {
                gHudCombo->dmgState[gHudCombo->side] = 3;
            }
        }
        pos[0] -= ramp->value * 0xa00000p-20f;
        break;
    case 7:
        Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        gHudCombo->dmgState[gHudCombo->side]++;

    case 8:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            HudNode_Show(node, 0);
            gHudCombo->dmgState[gHudCombo->side] = 10;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 10:
        HudNode_Show(node, 0);
        gHudCombo->damageFrom[gHudCombo->side] = 0;
        gHudCombo->damage[gHudCombo->side] = 0;
        return;
    case 2:
    case 3:
    case 6:
    case 9:
        break;
    }
    pos[0] += 0xa00000p-21f;
    if (((gHudCombo->side) ^ Port_HudSwap()) == 0) {
        ({ __auto_type __r2l3 = (pos[1]); __auto_type __r2l4 = (pos[0]+HudCombo_ExtraWidth(gHudCombo->damage[gHudCombo->side],5,12)); __auto_type __r2l5 = (node); HudNode_SetOfs(__r2l5, __r2l4, __r2l3); });
    } else {
        HudNode_SetOfs(node, 372 - (s32)pos[0], pos[1]);
    }
}



void HudCombo_UpdateHits(HudCNode *node) {
    f32 pos[2];
    f32 scale = 0x800000p-23f;
    Ramp * __ptr32 __uptr ramp = &gHudCombo->hitRamp[gHudCombo->side];
    HudCSprite * __ptr32 __uptr spr;
    f32 width;
    s32 i;
    s32 done;

    HudCombo_Zero(pos, sizeof(pos));
    spr = &gHudCombo->sprites[8];
    width = -(f32)(spr->u1 - spr->u0 + HudCombo_ExtraWidth(gHudCombo->hits[gHudCombo->side],3,22));
    HudCombo_SetHitDigits(node);
    HudNode_Show(node, 1);
    switch (gHudCombo->hitState[gHudCombo->side]) {
    case 0:
        HudNode_Show(node, 1);
        Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
        gHudCombo->hitState[gHudCombo->side]++;

    case 1:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            Ramp_Start(ramp, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
            gHudCombo->hitState[gHudCombo->side] = 3;
            pos[0] = 0x0p0f;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 4:
        Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        gHudCombo->hitState[gHudCombo->side]++;

    case 5:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            if (ramp->value == 0x800000p-23f) {
                Ramp_Start(ramp, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            } else if (ramp->value == 0x0p0f) {
                gHudCombo->hitState[gHudCombo->side] = 3;
            }
        }
        scale = ramp->value * 0x800000p-24f + 0x800000p-23f;
        break;
    case 7:
        Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        gHudCombo->hitState[gHudCombo->side]++;

    case 8:
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(ramp);
        } else {
            done = 0;
        }
        if (done) {
            HudNode_Show(node, 0);
            gHudCombo->hitState[gHudCombo->side] = 10;
        } else {
            pos[0] = width * ramp->value;
        }
        break;
    case 10:
        HudNode_Show(node, 0);
        return;
    case 2:
    case 3:
    case 6:
    case 9:
        break;
    }
    pos[0] += 0xa00000p-21f;
    if (((gHudCombo->side) ^ Port_HudSwap()) == 0) {
        ({ __auto_type __r2l6 = (pos[1]); __auto_type __r2l7 = (pos[0]+HudCombo_ExtraWidth(gHudCombo->hits[gHudCombo->side],3,22)); __auto_type __r2l8 = (node); HudNode_SetOfs(__r2l8, __r2l7, __r2l6); });
    } else {
        HudNode_SetOfs(node, 372 - (s32)pos[0], pos[1]);
    }
    for (i = 0; i < 6; i++) {
        HudSprite_Scale(node->sprites[i + 1], 0x800000p-23f, scale);
    }
}



static s32 sEsenciaComboPart = -1;
static int labels[6];
static int PackAmount(long long v){
 if(v<1000000000)return (int)v;
 long long unit=1000000000;
 for(int i=1;;i++,unit*=1000){
    long long r=(v/(unit/100)+(v%(unit/100)>=unit/200));
    if(r<100000 || i==4)return -(i*1000000+r);
 }
}
void SetWideLabel(int side,int value,int fresh,int who){
 extern long long ComboDisplay64(int,int);
 int slot=sEsenciaComboPart>=0?2+sEsenciaComboPart:side;
 HudCombo_SetDamage(side,value,fresh);
 if((unsigned)slot<6)labels[slot]=PackAmount(ComboDisplay64(who,value));
}

extern char *getenv(const char *name);
extern void Port_EsenciaCombo(s32 slot, s32 kind, s32 value, s32 alpha, s32 pop);

void HudCombo_DrawSprites(HudCNode *node) {
    u32 i;


    if (getenv("BT3_ESENCIA_INTERFACE")) {
        const s32 hits = node == &gHudCombo->nodes[5];
        const s32 side = gHudCombo->side;
        const s32 slot = sEsenciaComboPart >= 0 ? 2+sEsenciaComboPart : !!((side) ^ Port_HudSwap());
        if (node == &gHudCombo->nodes[2] &&
            (gHudCombo->msg[side] == 3 || gHudCombo->msg[side] == 0 || gHudCombo->msg[side] == 4)) {
            const s32 state = gHudCombo->msgState[side];
            const f32 ramp = gHudCombo->msgRamp[side].value;
            const s32 alpha = (state==1 || state==3) ? (s32)((0x800000p-23f-ramp)*0xff0000p-16f) : 255;
            if (state>=0 && state<4) Port_EsenciaCombo(slot,2,gHudCombo->msg[side] == 4 ? 3 : gHudCombo->msg[side] == 0 ? 2 : 1,alpha,0);
            return;
        }
        if (hits || node == &gHudCombo->nodes[4]) {
            const s32 state = hits ? gHudCombo->hitState[side] : gHudCombo->dmgState[side];
            const f32 ramp = hits ? gHudCombo->hitRamp[side].value : gHudCombo->dmgRamp[side].value;
            const s32 alpha = (state == 1 || state == 8) ? (s32)((0x800000p-23f - ramp) * 0xff0000p-16f) : 255;
            const s32 pop = state == 5 ? (s32)(ramp * 0xff0000p-16f) : 0;
            const s32 value = hits ? (s32)gHudCombo->hits[side] : gHudCombo->damage[side];
            if (value > 0 && state != 10 && gHudCombo->hide.value < 0xf851ebp-24f) {
                const s32 shownAlpha = (s32)(alpha * (0x800000p-23f-gHudCombo->hide.value));
                {int idx=sEsenciaComboPart>=0?slot:side;
                Port_EsenciaCombo(slot,hits ? 0 : 1,!hits&&value>=1000000000&&(unsigned)idx<6&&labels[idx]<0?labels[idx]:value,shownAlpha,pop);}

            }
            return;
        }
    }

    for (i = 0; i < node->spriteCount; i++) {
        HudSprite_Draw(node->sprites[i], gHudCombo->res, 0);
    }
}



void HudCombo_StoreTextPos(HudCNode *node) {
    f32 m[4][4];
    HudCSprite * __ptr32 __uptr spr = node->sprites[0];
    f32 alpha = spr->a / 0x800000p-16f;

    if (spr->flags & 1) {
        gHudCombo->textPos[gHudCombo->side][0] = -1;
        gHudCombo->textPos[gHudCombo->side][1] = -1;
    } else {
        Vu0Cur_StoreMtx(m);
        gHudCombo->textAlpha[gHudCombo->side] = alpha;
        gHudCombo->textPos[gHudCombo->side][0] = m[3][0];
        gHudCombo->textPos[gHudCombo->side][1] = m[3][1];
    }
}
# 680 "/tmp/bt3/src/battle/hud_c_b.c"
extern void Port_GsMarker(s32 effect);


void HudCombo_SelectSide(s32 side) {
    gHudCombo->side = side;

    Port_GsMarker(((side) ^ Port_HudSwap()) ? 0x11 : 0x10);

}


void HudCombo_SetMessage(s32 side, s32 message) {
    gHudCombo->msgState[side] = 0;
    gHudCombo->msg[side] = message;
}


void HudCombo_SetText(s32 side, s32 text) {
    gHudCombo->textState[side] = 0;
    gHudCombo->text[side] = text;
}




void Port_HudComboSetTechnique(s32 side, s32 actor, s32 entry) {
    HudCObj * __ptr32 __uptr obj = BtlCtrl_GetObj(actor);
    u16 * __ptr32 __uptr out = sTechniqueName[side];

    BtlText_CopyName(out, 160, obj ? obj->skillScript : 0, entry);
    if (out[0]) {
        HudCombo_SetText(side, entry);
    } else {
        gHudCombo->textState[side] = 4;
    }
}





void HudCombo_SetDamage(s32 side, s32 damage, s32 isNew) {
    HudCombo * __ptr32 __uptr w;
    f32 seconds;

    if (damage > 2147483647) {
        damage = 2147483647;
    }
    w = gHudCombo;
    if (damage < 0) {
        if ((u32)(w->dmgState[side] - 7) < 4) {
            return;
        }
        w->dmgState[side] = 7;
    } else {
        seconds = 0x999999p-24f;
        if (isNew && gHudCombo->hitsRaw[side] <= gHudCombo->hitsPrev[side]) {
            gHudCombo->damageFrom[side] = 0;
        } else if (gHudCombo->countRamp[side].value != gHudCombo->countRamp[side].target) {
            gHudCombo->damageFrom[side] = ({ __auto_type __r2l9 = (MD_FromDouble((double)(gHudCombo->countRamp[side].value *
                                                 (f32)(gHudCombo->damage[side] - gHudCombo->damageFrom[side])))); __auto_type __r2l10 = (gHudCombo->damageFrom[side]); MD_Add(__r2l10, __r2l9); });
        } else {
            gHudCombo->damageFrom[side] = gHudCombo->damage[side];
        }
        gHudCombo->damage[side] = damage;
        if (gHudCombo->damage[side] - gHudCombo->damageFrom[side] > 6000) {
            seconds = (f32)(gHudCombo->damage[side] - gHudCombo->damageFrom[side]) / 0x947000p-10f;
        }
        if (seconds > 0xc00000p-23f) {
            seconds = 0xc00000p-23f;
        }
        Ramp_Start(&gHudCombo->countRamp[side], seconds, 0x0p0f, 0x800000p-23f);
        if ((u32)gHudCombo->dmgState[side] < 6) {
            gHudCombo->dmgState[side] = 4;
        } else {
            gHudCombo->dmgState[side] = 0;
        }
    }
    HudSprite_Show(&gHudCombo->sprites[2], 1);
}



void HudCombo_SetHits(s32 side, u32 hits) {
    gHudCombo->hitsRaw[side] = hits;
    if (hits > 999999) {
        hits = 999999;
    }
    if (hits < 2) {
        if ((u32)(gHudCombo->hitState[side] - 7) < 4) {
            return;
        }
        gHudCombo->hitState[side] = 7;
    } else {
        if (hits < gHudCombo->hits[side]) {
            gHudCombo->hitState[side] = 0;
        } else if ((u32)gHudCombo->hitState[side] < 6) {
            gHudCombo->hitState[side] = 4;
        } else {
            gHudCombo->hitState[side] = 0;
        }
        gHudCombo->hitsPrev[side] = gHudCombo->hits[side];
        gHudCombo->hits[side] = hits;
    }
    HudSprite_Show(&gHudCombo->sprites[8], 1);
}


void HudCombo_SlideOut(f32 seconds) {
    Ramp_Start(&gHudCombo->hide, seconds, 0x0p0f, 0x800000p-23f);
}


void HudCombo_SlideIn(f32 seconds) {
    Ramp_Start(&gHudCombo->hide, seconds, 0x800000p-23f, 0x0p0f);
}



void HudCombo_DrawText(void) {
    s32 side;

    for (side = 0; side < 2; side++) {
        s32 * __ptr32 __uptr pos = gHudCombo->textPos[side];
        f32 alpha = gHudCombo->textAlpha[side];

        if (pos[0] >= 0 && pos[1] >= 0) {




            Port_GsMarker(((side) ^ Port_HudSwap()) ? 0x11 : 0x10);


            if (sTechniqueName[side][0]) {
                ({ __auto_type __r2l11 = (alpha); __auto_type __r2l12 = (((side) ^ Port_HudSwap())); __auto_type __r2l13 = (sTechniqueName[side]); __auto_type __r2l14 = (pos[1]); __auto_type __r2l15 = (pos[0]); BtlText_DrawName(__r2l15, __r2l14, __r2l13, __r2l12, __r2l11); });
            }




        }
    }
}
# 832 "/tmp/bt3/src/battle/hud_c_b.c"
typedef struct HudComboSlot {
    s32 msgState, dmgState, hitState, textState, msg, damage, damageFrom;
    u32 hits;
    s32 hitsRaw, hitsPrev, text;
    Ramp msgRamp, textRamp, dmgRamp, hitRamp, countRamp;
    u16 lastDigit;
    s32 textPos[2];
    f32 textAlpha;
    u16 techniqueName[160];
    s32 who;
} HudComboSlot;
static HudComboSlot sComboPart[4];

static void HudCombo_SwapBytes(void *a, void *b, u32 size) {
    u8 t[64];
    u32 n;
    for (n = 0; n < size; n += sizeof(t)) {
        u32 c = size - n < sizeof(t) ? size - n : sizeof(t);
        memcpy(t, (u8 * __ptr32 __uptr )a + n, c);
        memcpy((u8 * __ptr32 __uptr )a + n, (u8 * __ptr32 __uptr )b + n, c);
        memcpy((u8 * __ptr32 __uptr )b + n, t, c);
    }
}
static void HudCombo_SlotSwap(HudComboSlot *m, s32 k) {
    HudCombo * __ptr32 __uptr w = gHudCombo;

    HudCombo_SwapBytes(&m->msgState, &w->msgState[k], sizeof(m->msgState)); HudCombo_SwapBytes(&m->dmgState, &w->dmgState[k], sizeof(m->dmgState)); HudCombo_SwapBytes(&m->hitState, &w->hitState[k], sizeof(m->hitState)); HudCombo_SwapBytes(&m->textState, &w->textState[k], sizeof(m->textState)); HudCombo_SwapBytes(&m->msg, &w->msg[k], sizeof(m->msg)); HudCombo_SwapBytes(&m->damage, &w->damage[k], sizeof(m->damage)); HudCombo_SwapBytes(&m->damageFrom, &w->damageFrom[k], sizeof(m->damageFrom)); HudCombo_SwapBytes(&m->hits, &w->hits[k], sizeof(m->hits));
    HudCombo_SwapBytes(&m->hitsRaw, &w->hitsRaw[k], sizeof(m->hitsRaw)); HudCombo_SwapBytes(&m->hitsPrev, &w->hitsPrev[k], sizeof(m->hitsPrev)); HudCombo_SwapBytes(&m->text, &w->text[k], sizeof(m->text)); HudCombo_SwapBytes(&m->msgRamp, &w->msgRamp[k], sizeof(m->msgRamp)); HudCombo_SwapBytes(&m->textRamp, &w->textRamp[k], sizeof(m->textRamp)); HudCombo_SwapBytes(&m->dmgRamp, &w->dmgRamp[k], sizeof(m->dmgRamp)); HudCombo_SwapBytes(&m->hitRamp, &w->hitRamp[k], sizeof(m->hitRamp)); HudCombo_SwapBytes(&m->countRamp, &w->countRamp[k], sizeof(m->countRamp));
    HudCombo_SwapBytes(&m->lastDigit, &w->lastDigit[k], sizeof(m->lastDigit)); HudCombo_SwapBytes(&m->textPos, &w->textPos[k], sizeof(m->textPos)); HudCombo_SwapBytes(&m->textAlpha, &w->textAlpha[k], sizeof(m->textAlpha));
    HudCombo_SwapBytes(m->techniqueName, sTechniqueName[k], sizeof(m->techniqueName));

}


static void HudCombo_SlotOff(HudComboSlot *m) {
    memset(m, 0, sizeof(*m));
    m->msgState = 4;
    m->textState = 4;
    m->dmgState = 10;
    m->hitState = 10;
    m->textPos[0] = m->textPos[1] = -1;
}

void HudCombo_ResetParts(void) {
    s32 r;
    for (r = 0; r < 4; r++) {
        HudCombo_SlotOff(&sComboPart[r]);
    }
}


void HudCombo_DrawParts(HudCNode *root) {
    typedef f32 HudCMtx[4][4];
    extern void Mtx_StoreIdentity(HudCMtx m);
    extern void Vu0Cur_Push(void);
    extern void Vu0Cur_Pop(void);
    extern void Vu0Cur_MulMtx(HudCMtx m);
    extern void HudNode_Update(HudCNode *node);
    extern void HudNode_Draw(HudCNode *node, s32 arg);
    extern void Port_GsMarkerForce(int effect);
    extern s32 Port_HudPartCount(void);
    extern s32 Port_HudPartFighter(s32 r);
    extern s32 Port_QuadMode(void);
    extern void Port_HudComboFeed(s32 side, s32 who);
    s32 k = ((0) ^ Port_HudSwap()) == 0 ? 0 : 1;
    s32 was = gHudCombo->side, n = Port_HudPartCount(), quad = Port_QuadMode(), r;
    HudCMtx mtx;

    for (r = 0; r < n; r++) {
        HudComboSlot * __ptr32 __uptr m = &sComboPart[r];
        s32 who = Port_HudPartFighter(r), right = r & 1;
        s32 * __ptr32 __uptr pos;

        if (m->who != who + 1) {
            HudCombo_SlotOff(m);
            m->who = who + 1;
        }
        HudCombo_SlotSwap(m, k);
        sEsenciaComboPart=r; Port_HudComboFeed(k, who);
        Vu0Cur_Push();
        Mtx_StoreIdentity(mtx);
        mtx[0][0] = 0x800000p-24f;
        mtx[1][1] = 0x800000p-24f;
        mtx[3][0] = right ? 0x840000p-15f : 0x0p0f;
        mtx[3][1] = quad && r >= 2 ? 0xf60000p-16f : 0xa00000p-19f;
        Vu0Cur_MulMtx(mtx);
        HudCombo_SelectSide(k);
        if (right) {
            Port_GsMarker(0x12);
            Port_GsMarkerForce(0x12);
        }
        HudNode_Update(root);
        sEsenciaComboPart = r;
        HudNode_Draw(root, 0);
        sEsenciaComboPart = -1;
        Vu0Cur_Pop();
        pos = gHudCombo->textPos[k];
        if (pos[0] >= 0 && pos[1] >= 0) {
            Port_GsMarker(right ? 0x12 : 0x10);
            if (sTechniqueName[k][0]) {
                BtlText_DrawName(pos[0], pos[1], sTechniqueName[k], 0, gHudCombo->textAlpha[k]);
            }
        }
        Port_GsMarkerForce(0);
        HudCombo_SlotSwap(m, k);
    }
    gHudCombo->side = was;
}



void HudCombo_Init(HudCNode * __ptr32 __uptr *out, HudCRes *res) {
    s32 i;
    HudCSprite * __ptr32 __uptr spr;
    HudCNode * __ptr32 __uptr node;

    gHudCombo = Heap_Alloc(sizeof(HudCombo), 0x20, 0, 2);
    memset(gHudCombo, 0, sizeof(HudCombo));
    gHudCombo->sprites = Heap_Alloc(20 * sizeof(HudCSprite), 0x20, 0, 2);
    memset(gHudCombo->sprites, 0, 20 * sizeof(HudCSprite));
    gHudCombo->nodes = Heap_Alloc(6 * sizeof(HudCNode), 0x20, 0, 2);
    memset(gHudCombo->nodes, 0, 6 * sizeof(HudCNode));
    for (i = 0; i < 2; i++) {
        gHudCombo->msg[i] = -1;
        gHudCombo->msgState[i] = -1;
        gHudCombo->textState[i] = -1;
        gHudCombo->dmgState[i] = 10;
        gHudCombo->hitState[i] = 10;
    }
    gHudCombo->res = res;

    spr = &gHudCombo->sprites[0];
    HudSprite_InitTex(spr, res, 2, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[1];
    HudSprite_InitPlain(spr, 0x80, 0x80, 0x80, 0x80);
    HudSprite_SetRect(spr, 0, 128, 0, 32);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[2];
    HudSprite_InitTex(spr, res, 2, 0);
    HudSprite_SetRect(spr, 0, 128, 0, 32);
    HudSprite_SetUv(spr, 0, 128, 32, 64);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[3];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[4];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[5];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[6];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[7];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[8];
    HudSprite_InitTex(spr, res, 2, 0);
    HudSprite_SetRect(spr, 0, 128, -30, 2);
    HudSprite_SetUv(spr, 0, 128, 2, 32);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[9];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[10];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);

    spr = &gHudCombo->sprites[11];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Show(spr, 0);


    for(i=12;i<20;i++){
        spr=&gHudCombo->sprites[i];HudSprite_InitTex(spr,res,0,0);HudSprite_Show(spr,0);
    }


    node = &gHudCombo->nodes[2];
    HudNode_SetPos(node, 0, 16);
    node->spriteCount = 1;
    node->sprites = Heap_Alloc(node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudCombo->sprites[0];
    node->update = HudCombo_UpdateMessage;
    node->draw = HudCombo_DrawSprites;

    node = &gHudCombo->nodes[3];
    HudNode_SetPos(node, 0, 4);
    node->spriteCount = 1;
    node->sprites = Heap_Alloc(node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudCombo->sprites[1];
    node->update = HudCombo_UpdateText;
    node->draw = HudCombo_StoreTextPos;

    node = &gHudCombo->nodes[4];
    HudNode_SetPos(node, 0, 80);
    node->spriteCount = 1+10;
    node->sprites = Heap_Alloc(node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudCombo->sprites[2];
    node->sprites[1] = &gHudCombo->sprites[3];
    node->sprites[2] = &gHudCombo->sprites[4];
    node->sprites[3] = &gHudCombo->sprites[5];
    node->sprites[4] = &gHudCombo->sprites[6];
    node->sprites[5] = &gHudCombo->sprites[7];

    for(i=5;i<10;i++)node->sprites[i+1]=&gHudCombo->sprites[12+i-5];

    node->update = HudCombo_UpdateDamage;
    node->draw = HudCombo_DrawSprites;
    HudNode_Show(node, 0);

    node = &gHudCombo->nodes[5];
    HudNode_SetPos(node, 0, 80);
    node->spriteCount = 1+6;
    node->sprites = Heap_Alloc(node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudCSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudCombo->sprites[8];
    node->sprites[1] = &gHudCombo->sprites[9];
    node->sprites[2] = &gHudCombo->sprites[10];
    node->sprites[3] = &gHudCombo->sprites[11];

    for(i=3;i<6;i++)node->sprites[i+1]=&gHudCombo->sprites[17+i-3];

    node->update = HudCombo_UpdateHits;
    node->draw = HudCombo_DrawSprites;
    HudNode_Show(node, 0);

    node = &gHudCombo->nodes[1];
    HudNode_SetPos(node, 0, 85);
    node->spriteCount = 0;
    node->childCount = 4;
    node->update = 0;
    node->draw = 0;
    node->children = Heap_Alloc(node->childCount * sizeof(HudCNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudCNode * __ptr32 __uptr ));
    node->children[0] = &gHudCombo->nodes[2];
    node->children[1] = &gHudCombo->nodes[3];
    node->children[2] = &gHudCombo->nodes[4];
    node->children[3] = &gHudCombo->nodes[5];

    node = &gHudCombo->nodes[0];
    HudNode_SetPos(node, 0, 0);
    node->spriteCount = 0;
    node->childCount = 1;
    node->update = HudCombo_UpdateRoot;
    node->draw = 0;
    node->children = Heap_Alloc(node->childCount * sizeof(HudCNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudCNode * __ptr32 __uptr ));
    node->children[0] = &gHudCombo->nodes[1];

    *out = gHudCombo->nodes;
}


void HudCombo_Term(void) {
    s32 i;

    if (gHudCombo->sprites != 0) {
        Heap_Free(gHudCombo->sprites);
    }
    for (i = 0; i < 6; i++) {
        if (gHudCombo->nodes[i].sprites != 0) {
            Heap_Free(gHudCombo->nodes[i].sprites);
        }
        if (gHudCombo->nodes[i].children != 0) {
            Heap_Free(gHudCombo->nodes[i].children);
        }
    }
    if (gHudCombo->nodes != 0) {
        Heap_Free(gHudCombo->nodes);
    }
    if (gHudCombo != 0) {
        Heap_Free(gHudCombo);
    }
}


void HudCombo_Reset(void) {
    s32 i;

    memset(sTechniqueName, 0, sizeof(sTechniqueName));


    for (i = 0; i < 2; i++) {
        gHudCombo->msgState[i] = -1;
        gHudCombo->dmgState[i] = 10;
        gHudCombo->hitState[i] = 10;
        gHudCombo->textState[i] = -1;
        gHudCombo->msg[i] = -1;
        gHudCombo->damage[i] = 0;
        gHudCombo->damageFrom[i] = 0;
        gHudCombo->hits[i] = 0;
        gHudCombo->hitsRaw[i] = 0;
        gHudCombo->hitsPrev[i] = 0;
        gHudCombo->text[i] = 0;
        memset(&gHudCombo->msgRamp[i], 0, sizeof(Ramp));
        memset(&gHudCombo->textRamp[i], 0, sizeof(Ramp));
        memset(&gHudCombo->dmgRamp[i], 0, sizeof(Ramp));
        memset(&gHudCombo->hitRamp[i], 0, sizeof(Ramp));
        memset(&gHudCombo->countRamp[i], 0, sizeof(Ramp));
    }
    memset(&gHudCombo->hide, 0, sizeof(Ramp));
}


extern s32 Font_GetCmdCount(void);
extern void Font_Flush(s32 font);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetScale(f32 a);
extern void Font_SetScaleXY(f32 sx, f32 sy);
extern void Font_SetAlign(s32 align);
extern void Font_SetFlags(s32 a);
extern void Font_SetShadowMode(s32 a);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetShadowColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
extern u16 *BtlText_NextLine(u16 *line);
static u16 *BtlText_FindInScript(u16 *script, s32 n) {
    u16 * __ptr32 __uptr p;
    s32 go = 1;
    u16 * __ptr32 __uptr ret = 0;


    p = script;
    if (p == 0 || n < 0) {
        return 0;
    }
    p += 1;
    while (go && *p != 0) {
        p += 2;
        BtlText_CheckUnlock(&p);
        switch (*p) {
        case '*':
            if (n <= 0) {
                ret = p + 4;
                go = 0;
            }
            n--;
            break;
        case '@':
            go = 0;
            break;
        }
        p = BtlText_NextLine(p);
    }
    return ret;
}

void BtlText_DrawName(s32 x, s32 y, u16 *str, s32 align, f32 alpha) {
    if (str != 0) {
        s32 font;
        extern s32 Battle_IsSplitScreen(void);
        extern s32 PortA11y_Utf8(char *, s32, const u16 *);
        extern int Port_EsenciaTechniqueName(int, int, const char *, int);
        char label[128];
        if (!Battle_IsSplitScreen() && (u32)align < 2 && getenv("BT3_ESENCIA_INTERFACE") &&
            PortA11y_Utf8(label, sizeof label, str) > 0 &&
            Port_EsenciaTechniqueName(align, y, label, (s32)(alpha*0xff0000p-16f)))
            return;
        font = Font_GetCmdCount();

        Font_PushStyle();
        Font_SetFlags(1);
        Font_SetScale(0xe66666p-24f);
        Font_SetScaleXY(0xf33333p-24f, 0x800000p-23f);
        Font_SetColorRGBA(0xFF, 0xFF, 0xFF, (u8)(u32)(alpha * 0x800000p-16f));
        Font_SetShadowMode(2);
        Font_SetShadowColorRGBA(0x20, 0x20, 0xFF, (u8)(u32)(alpha * 0x800000p-17f));
        switch (align) {
        case 0:
            Font_SetAlign(0);
            break;
        case 1:
            Font_SetAlign(2);
            break;
        default:
            Font_SetAlign(1);
            break;
        }
        Font_PrintAt(x, y, str);
        Font_PopStyle();
        Font_Flush(font);
    }
}

void BtlText_CopyName(u16 *out, s32 capacity, const u16 *script, s32 entry) {
    u16 * __ptr32 __uptr name = BtlText_FindInScript((u16 * __ptr32 __uptr )script, entry);
    s32 n = 0;

    if (name != 0) {
        while (n + 1 < capacity && name[n] && name[n] != '\n' && name[n] != '\r') {
            out[n] = name[n];
            n++;
        }
    }
    out[n] = 0;
}
