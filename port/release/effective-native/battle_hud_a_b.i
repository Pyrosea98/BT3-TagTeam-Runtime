# 1 "/src/src/battle/hud_a_b.c"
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
# 1 "/src/src/battle/hud_a_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_a_b.c" 2
# 1 "include/battle/hud_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_a.h" 2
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
# 6 "include/battle/hud_a.h" 2
# 21 "include/battle/hud_a.h"
typedef struct HudRect {
               s16 x0;
               s16 x1;
               s16 y0;
               s16 y1;
} HudRect;


typedef struct HudSprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               HudRect pos;

               HudRect uv;
               u8 r, g, b, a;
} HudSprite;


typedef struct HudTex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudTex;


typedef struct HudRes {
               s32 texCount;
               s32 unk4[3];
               HudTex * __ptr32 __uptr tex;
} HudRes;

typedef struct HudNode HudNode;
struct HudNode {
               u32 flags;
               f32 rot;
               s32 unk8[2];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 spriteCount;
               HudSprite * __ptr32 __uptr * __ptr32 __uptr sprites;
               u32 childCount;
               HudNode * __ptr32 __uptr * __ptr32 __uptr children;
               void (* __ptr32 __uptr update)();

               void (* __ptr32 __uptr draw)(HudNode *node);
};
# 83 "include/battle/hud_a.h"
typedef struct Hud {
               HudNode * __ptr32 __uptr gauge;
               HudNode * __ptr32 __uptr timer;
               HudNode * __ptr32 __uptr team;
               HudNode * __ptr32 __uptr notice;
               HudNode * __ptr32 __uptr combo;
               HudNode * __ptr32 __uptr prompt;
               HudNode * __ptr32 __uptr caption;
               HudRes * __ptr32 __uptr res[5];
               union {
        u32 flags;
        struct {
            u32 showGauges : 1;
            u32 showTimer : 1;
            u32 showNotice : 1;
            u32 showCombo : 1;
            u32 showPrompt : 1;
        };
    };
               s32 replayMode;
} Hud;


typedef struct HudTeamHp {
               s32 cur[2];
               s32 max[2];
} HudTeamHp;




typedef struct HudTeam {
                HudRes * __ptr32 __uptr res;
                HudSprite * __ptr32 __uptr sprites;
                HudNode * __ptr32 __uptr nodes;
                s32 side;
                HudTeamHp hp;
                struct {
        s32 gauge[2];
        s32 reserve[2];
    } sw;
                HudRes * __ptr32 __uptr faceRes[2];
                Ramp flash[2];
                s32 shown[2];
                Ramp slide[2];
                s32 switching[2];
                Ramp flipA[2];
                Ramp flipB[2];
                s32 flipDone[2];
                struct {
        s32 cur[2];
        s32 prev[2];
    } target;
                HudTeamHp prevHp;
                Ramp hide;
} HudTeam;






typedef struct HudCaption {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               HudNode * __ptr32 __uptr nodes;
               Ramp pulse;
} HudCaption;



typedef struct HudGauge {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               u8 unk8[0x1C];
               s32 side;
               s32 hpShown[2];
               struct {
        s32 hp[2];
    } cur;
} HudGauge;



extern Hud * __ptr32 __uptr gHud;
extern HudTeam * __ptr32 __uptr gHudTeam;
extern HudCaption * __ptr32 __uptr gHudCaption;
extern HudGauge * __ptr32 __uptr gHudGauge;


void Hud_ClearTexMarks(void);
void HudNode_Update(HudNode *node);
void HudNode_Draw(HudNode *node, s32 mirror);
void Hud_SetReplayMode(s32 mode);
void Hud_ShowAll(s32 on);
void Hud_ShowGauges(s32 on);
void Hud_ShowTimer(s32 on);
void Hud_ShowNotice(s32 on);
void Hud_ShowCombo(s32 on);
void Hud_ShowPrompt(s32 on);
void Hud_Init(void);
void Hud_Term(void);
void Hud_PreUpdate(void);
void Hud_Reset(void);
void Hud_SlideOut(f32 seconds);
void Hud_SlideIn(f32 seconds);
void Hud_Draw(void);


void HudTeam_SelectSide(s32 side);
void HudTeam_SetTargetHp(s32 side, s32 hp);
void HudTeam_SetTargetHpMax(s32 side, s32 hpMax);
void HudTeam_SetSwitchGauge(s32 side, s32 gauge);
void HudTeam_SetTarget(s32 side, s32 member);
void HudTeam_SetReserveCount(s32 side, s32 count);
void HudTeam_SlideOut(f32 seconds);
void HudTeam_SlideIn(f32 seconds);
void HudTeam_SetSwitching(s32 side, s32 on);
void HudTeam_StartFlipNext(s32 side);
void HudTeam_StartFlipPrev(s32 side);
void HudTeam_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudTeam_Term(void);
void HudTeam_Reset(void);


void HudCaption_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudCaption_Term(void);
void HudCaption_Reset(void);
# 3 "/src/src/battle/hud_a_b.c" 2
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
# 4 "/src/src/battle/hud_a_b.c" 2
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
# 5 "/src/src/battle/hud_a_b.c" 2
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
# 6 "/src/src/battle/hud_a_b.c" 2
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
# 7 "/src/src/battle/hud_a_b.c" 2
# 30 "/src/src/battle/hud_a_b.c"
typedef struct HudTeamMember {
               u8 unk0[0x58];
               HudRes * __ptr32 __uptr faceRes;
} HudTeamMember;

extern void *memset(void *dst, s32 c, u32 n);
extern HudTeamMember *BattleSide_GetMember(s32 side, s32 idx);


HudTeam * __ptr32 __uptr gHudTeam = 0;


extern void HudGfx_CallBegin(void (*gsBegin)(void));
extern void HudGfx_CallEnd(void (*gsEnd)(void));
extern void HudSprite_Show(HudSprite *spr, s32 show);




extern int Port_HudSwap(void);




extern void HudSprite_SetMirror(HudSprite *spr, s32 mirror);
extern void HudSprite_SetRect(HudSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
extern void HudSprite_SetUv(HudSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
extern void HudSprite_SetColor(HudSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_InitPlain(HudSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudSprite *spr, s32 dx, s32 dy);
extern void HudSprite_InitTex(HudSprite *spr, HudRes *res, s32 tex, s32 sub);
extern void HudSprite_DrawAlphaClear(HudSprite *spr);
extern void HudSprite_DrawAt(HudSprite *spr, HudRes *res, s32 additive, s32 tbp, s32 cbp);
extern void HudSprite_Draw(HudSprite *spr, HudRes *res, s32 additive);
extern void HudNode_Show(HudNode *node, s32 show);
extern void HudNode_SetPos(HudNode *node, s32 x, s32 y);



void HudTeam_GsBeginMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x34000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4D, 0,
        1, 0, 0x4B, 0,
        0x3000F, 0, 0x48, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudTeam_GsEndMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x30000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        0, 0, 0x4B, 0,
        0x30000, 0, 0x48, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void HudTeam_UpdateRoot(HudNode *node) {
    Ramp * __ptr32 __uptr slide = &gHudTeam->slide[gHudTeam->side];
    Ramp * __ptr32 __uptr flipA = &gHudTeam->flipA[gHudTeam->side];
    Ramp * __ptr32 __uptr flipB = &gHudTeam->flipB[gHudTeam->side];
    HudNode * __ptr32 __uptr group;
    f32 x;
    f32 y;

    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(slide);
        if (gHudTeam->side == 0) {
            Ramp_Step(&gHudTeam->hide);
        }
    }
    HudNode_SetPos(node, (s32)(slide->value * (-0x800000p-15f)) + (s32)(gHudTeam->hide.value * (-0x800000p-15f)) + 12,
                  (s32)(slide->value * (-0xe00000p-16f)) + (s32)(gHudTeam->hide.value * (-0xe00000p-16f)) + 66);
    if (!(Battle_GetWork()->flags & 0x100)) {
        if (Ramp_Step(flipA)) {
            Ramp_Stop(flipA);
        }
        if (Ramp_Step(flipB)) {
            Ramp_Stop(flipB);
            gHudTeam->flipDone[gHudTeam->side] = 1;
        } else {
            gHudTeam->flipDone[gHudTeam->side] = 0;
        }
    }
    if (0x0p0f < flipA->value) {
        x = -flipA->value;
        y = flipA->value;
    } else if (flipA->value < 0x0p0f) {
        y = flipA->value;
        x = flipA->value;
    } else {
        y = 0x0p0f;
        x = 0x0p0f;
    }
    x *= 0x800000p-16f;
    y *= 0x800000p-18f;
    HudNode_SetPos(&gHudTeam->nodes[1], (s32)x, (s32)y);
    if (0x0p0f < flipB->value) {
        x = -flipB->value;
        y = flipB->value;
    } else if (flipB->value < 0x0p0f) {
        y = flipB->value;
        x = flipB->value;
    } else {
        y = 0x0p0f;
        x = 0x0p0f;
    }
    group = &gHudTeam->nodes[2];
    x *= 0x800000p-16f;
    y *= 0x800000p-18f;
    HudNode_SetPos(group, (s32)x, (s32)y);
    if (gHudTeam->flipDone[gHudTeam->side]) {
        HudNode_Show(group, 0);
    } else {
        HudNode_Show(group, 1);
    }
}


void HudTeam_UpdateFaceA(void) {
    if (gHudTeam->sw.reserve[gHudTeam->side] >= 2) {
        HudNode_SetPos(&gHudTeam->nodes[3], 14, 0);
        HudNode_Show(&gHudTeam->nodes[8], 1);
    } else {
        HudNode_SetPos(&gHudTeam->nodes[3], 0, 0);
        HudNode_Show(&gHudTeam->nodes[8], 0);
        gHudTeam->faceRes[gHudTeam->side] = 0;
    }
}


void HudTeam_UpdateFaceB(void) {
    if (gHudTeam->sw.reserve[gHudTeam->side] >= 2) {
        HudNode_SetPos(&gHudTeam->nodes[4], 14, 0);
        HudNode_Show(&gHudTeam->nodes[8], 1);
    } else {
        HudNode_SetPos(&gHudTeam->nodes[4], 0, 0);
        HudNode_Show(&gHudTeam->nodes[8], 0);
        gHudTeam->faceRes[gHudTeam->side] = 0;
    }
}


void HudTeam_UpdateHpA(void) {
    HudSprite * __ptr32 __uptr spr = &gHudTeam->sprites[1];
    f32 rate = (f32)gHudTeam->hp.cur[gHudTeam->side] / (f32)gHudTeam->hp.max[gHudTeam->side];

    HudSprite_SetRect(spr, 0, 32, 0, 16);
    HudSprite_Move(spr, (s32)(rate * 0xf00000p-19f), 0);
}


void HudTeam_UpdateHpB(void) {
    HudSprite * __ptr32 __uptr spr = &gHudTeam->sprites[2];
    f32 rate = (f32)gHudTeam->prevHp.cur[gHudTeam->side] / (f32)gHudTeam->prevHp.max[gHudTeam->side];

    HudSprite_SetRect(spr, 0, 32, 0, 16);
    HudSprite_Move(spr, (s32)(rate * 0xf00000p-19f), 0);
}


void HudTeam_DrawHpA(void) {
    HudSprite_DrawAlphaClear(&gHudTeam->sprites[3]);
    HudGfx_CallBegin(HudTeam_GsBeginMask);
    HudSprite_Draw(&gHudTeam->sprites[1], gHudTeam->res, 1);
    HudSprite_Draw(&gHudTeam->sprites[3], gHudTeam->res, 0);
    HudGfx_CallEnd(HudTeam_GsEndMask);
}


void HudTeam_DrawHpB(void) {
    HudSprite_DrawAlphaClear(&gHudTeam->sprites[4]);
    HudGfx_CallBegin(HudTeam_GsBeginMask);
    HudSprite_Draw(&gHudTeam->sprites[2], gHudTeam->res, 1);
    HudSprite_Draw(&gHudTeam->sprites[4], gHudTeam->res, 0);
    HudGfx_CallEnd(HudTeam_GsEndMask);
}



void HudTeam_UpdateGauge(void) {
    s32 full = 100000;
    s32 gauge = gHudTeam->sw.gauge[gHudTeam->side];
    HudSprite * __ptr32 __uptr spr = &gHudTeam->sprites[5];
    Ramp * __ptr32 __uptr flash = &gHudTeam->flash[gHudTeam->side];
    f32 rate = (f32)gauge / (f32)full;

    HudSprite_SetRect(spr, 0, 32, 0, 16);
    HudSprite_Move(spr, (s32)(rate * 0xf00000p-19f), 0);
    spr = &gHudTeam->sprites[7];
    if (gauge == full) {
        s32 done;

        HudSprite_Show(spr, 1);
        if (!(Battle_GetWork()->flags & 0x100)) {
            done = Ramp_Step(flash);
        } else {
            done = 0;
        }
        if (done) {
            if (flash->value == 0x0p0f) {
                Ramp_Start(flash, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
            } else {
                Ramp_Start(flash, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
            }
        }
        HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)(flash->value * 0x800000p-16f));
    } else {
        HudSprite_Show(spr, 0);
        HudSprite_SetColor(spr, 0x80, 0x80, 0x80, 0x80);
    }
}


void HudTeam_DrawGauge(void) {
    HudSprite_DrawAlphaClear(&gHudTeam->sprites[6]);
    HudGfx_CallBegin(HudTeam_GsBeginMask);
    HudSprite_Draw(&gHudTeam->sprites[5], gHudTeam->res, 1);
    HudSprite_Draw(&gHudTeam->sprites[6], gHudTeam->res, 0);
    HudGfx_CallEnd(HudTeam_GsEndMask);
    HudSprite_Draw(&gHudTeam->sprites[7], gHudTeam->res, 0);
}


void HudTeam_DrawSprites(HudNode *node) {
    u32 i;

    for (i = 0; i < node->spriteCount; i++) {
        HudSprite_Draw(node->sprites[i], gHudTeam->res, 0);
    }
}


void HudTeam_ClearFaceTexMark(s32 side) {
    if (gHudTeam->faceRes[side] != 0) {
        HudTex * __ptr32 __uptr tex = gHudTeam->faceRes[side]->tex;

        if (tex != 0) {
            tex->mark = 0;
        }
    }
}



s32 HudTeam_DrawFaceA(void) {
    HudSprite * __ptr32 __uptr spr;

    HudSprite_Draw(&gHudTeam->sprites[0], gHudTeam->res, 0);
    if (gHudTeam->target.cur[gHudTeam->side] >= 0) {
        gHudTeam->faceRes[gHudTeam->side] =
            BattleSide_GetMember(gHudTeam->side, gHudTeam->target.cur[gHudTeam->side])->faceRes;
        if (gHudTeam->faceRes[gHudTeam->side] != 0) {
            HudTeam_ClearFaceTexMark(gHudTeam->side);
            spr = &gHudTeam->sprites[8];
            HudSprite_InitTex(spr, gHudTeam->faceRes[gHudTeam->side], 0, 0);
            HudSprite_Move(spr, -10, -11);
            HudSprite_DrawAt(spr, gHudTeam->faceRes[gHudTeam->side], 0, 0x2C00, 0x2CD0);
        }
    }
}


s32 HudTeam_DrawFaceB(void) {
    HudSprite * __ptr32 __uptr spr;

    HudSprite_Draw(&gHudTeam->sprites[0], gHudTeam->res, 0);
    if (gHudTeam->target.prev[gHudTeam->side] >= 0) {
        gHudTeam->faceRes[gHudTeam->side] =
            BattleSide_GetMember(gHudTeam->side, gHudTeam->target.prev[gHudTeam->side])->faceRes;
        if (gHudTeam->faceRes[gHudTeam->side] != 0) {
            HudTeam_ClearFaceTexMark(gHudTeam->side);
            spr = &gHudTeam->sprites[9];
            HudSprite_InitTex(spr, gHudTeam->faceRes[gHudTeam->side], 0, 0);
            HudSprite_Move(spr, -10, -11);
            HudSprite_DrawAt(spr, gHudTeam->faceRes[gHudTeam->side], 0, 0x2C00, 0x2CD0);
        }
    }
}
# 329 "/src/src/battle/hud_a_b.c"
extern void Port_GsMarker(s32 effect);


void HudTeam_SelectSide(s32 side) {
    s32 mirror = ((side) ^ Port_HudSwap()) != 0;

    gHudTeam->side = side;

    Port_GsMarker(((side) ^ Port_HudSwap()) ? 0x11 : 0x10);

    gHudTeam->nodes[0].flags = (gHudTeam->nodes[0].flags & ~2) | (mirror << 1);
    HudSprite_SetMirror(&gHudTeam->sprites[8], mirror);
    HudSprite_SetMirror(&gHudTeam->sprites[9], mirror);
    HudNode_Show(&gHudTeam->nodes[0], gHudTeam->shown[side]);
}


void HudTeam_SetTargetHp(s32 side, s32 hp) {
    gHudTeam->hp.cur[side] = hp;
}


void HudTeam_SetTargetHpMax(s32 side, s32 hpMax) {
    gHudTeam->hp.max[side] = hpMax;
}


void HudTeam_SetSwitchGauge(s32 side, s32 gauge) {
    if (gHudTeam->sw.gauge[side] != 100000 && gauge == 100000) {
        Ramp_Start(&gHudTeam->flash[side], 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    }
    gHudTeam->sw.gauge[side] = gauge;
}


void HudTeam_SetTarget(s32 side, s32 member) {
    gHudTeam->target.cur[side] = member;
}


void HudTeam_SetReserveCount(s32 side, s32 count) {
    gHudTeam->sw.reserve[side] = count;
    gHudTeam->shown[side] = count != 0;
}


void HudTeam_SlideOut(f32 seconds) {
    Ramp_Start(&gHudTeam->hide, seconds, 0x0p0f, 0x800000p-23f);
}


void HudTeam_SlideIn(f32 seconds) {
    Ramp_Start(&gHudTeam->hide, seconds, 0x800000p-23f, 0x0p0f);
}


void HudTeam_SetSwitching(s32 side, s32 on) {
    if (gHudTeam->switching[side] != on) {
        if (on) {
            Ramp_Start(&gHudTeam->slide[side], 0x999999p-25f, 0x0p0f, 0x800000p-23f);
        } else {
            Ramp_Start(&gHudTeam->slide[side], 0x999999p-25f, 0x800000p-23f, 0x0p0f);
        }
    }
    gHudTeam->switching[side] = on;
}



void HudTeam_StartFlipNext(s32 side) {
    Ramp * __ptr32 __uptr flipA = &gHudTeam->flipA[side];
    Ramp * __ptr32 __uptr flipB = &gHudTeam->flipB[side];

    Ramp_Start(flipA, 0x800000p-25f, 0x800000p-23f, 0x0p0f);
    Ramp_Start(flipB, 0x800000p-25f, 0x0p0f, (-0x800000p-23f));
    gHudTeam->target.prev[side] = gHudTeam->target.cur[side];
    gHudTeam->prevHp.cur[side] = gHudTeam->hp.cur[side];
    gHudTeam->prevHp.max[side] = gHudTeam->hp.max[side];
    gHudTeam->flipDone[side] = 0;
}


void HudTeam_StartFlipPrev(s32 side) {
    Ramp * __ptr32 __uptr flipA = &gHudTeam->flipA[side];
    Ramp * __ptr32 __uptr flipB = &gHudTeam->flipB[side];

    Ramp_Start(flipA, 0x800000p-25f, (-0x800000p-23f), 0x0p0f);
    Ramp_Start(flipB, 0x800000p-25f, 0x0p0f, 0x800000p-23f);
    gHudTeam->target.prev[side] = gHudTeam->target.cur[side];
    gHudTeam->prevHp.cur[side] = gHudTeam->hp.cur[side];
    gHudTeam->prevHp.max[side] = gHudTeam->hp.max[side];
    gHudTeam->flipDone[side] = 0;
}


void HudTeam_Init(HudNode * __ptr32 __uptr *out, HudRes *res) {
    HudSprite * __ptr32 __uptr spr;
    HudNode * __ptr32 __uptr node;

    gHudTeam = Heap_Alloc(sizeof(HudTeam), 0x20, 0, 2);
    memset(gHudTeam, 0, sizeof(HudTeam));
    gHudTeam->sprites = Heap_Alloc(12 * sizeof(HudSprite), 0x20, 0, 2);
    memset(gHudTeam->sprites, 0, 12 * sizeof(HudSprite));
    gHudTeam->nodes = Heap_Alloc(9 * sizeof(HudNode), 0x20, 0, 2);
    memset(gHudTeam->nodes, 0, 9 * sizeof(HudNode));
    gHudTeam->res = res;

    spr = &gHudTeam->sprites[0];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x17, 0);
    HudSprite_SetRect(spr, 0, 0x5E, 0, 0x14);
    HudSprite_SetUv(spr, 0, 0x5E, 0, 0x14);

    spr = &gHudTeam->sprites[8];
    HudSprite_Show(spr, 1);
    HudSprite_InitPlain(spr, 0x80, 0x80, 0x80, 0x80);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x20);

    spr = &gHudTeam->sprites[9];
    HudSprite_Show(spr, 1);
    HudSprite_InitPlain(spr, 0x80, 0x80, 0x80, 0x80);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x20);

    spr = &gHudTeam->sprites[1];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x20, 0x10, 0x20);

    spr = &gHudTeam->sprites[3];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x20, 0, 0x10);

    spr = &gHudTeam->sprites[2];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x20, 0x10, 0x20);

    spr = &gHudTeam->sprites[4];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x20, 0, 0x10);

    spr = &gHudTeam->sprites[5];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x20, 0x10, 0x20);

    spr = &gHudTeam->sprites[6];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x20, 0, 0x10);
    HudSprite_SetUv(spr, 0x40, 0x60, 0, 0x10);

    spr = &gHudTeam->sprites[7];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 0x11, 0);
    HudSprite_SetRect(spr, 0, 0x30, 0, 0x10);
    HudSprite_SetUv(spr, 0, 0x30, 0x20, 0x30);
    HudSprite_Move(spr, -3, -3);

    spr = &gHudTeam->sprites[10];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x17, 0);
    HudSprite_SetRect(spr, 0, 0x1E, 0, 0x14);
    HudSprite_SetUv(spr, 0x60, 0x7E, 0, 0x14);

    spr = &gHudTeam->sprites[11];
    HudSprite_Show(spr, 1);
    HudSprite_InitTex(spr, res, 0x18, 0);
    HudSprite_SetRect(spr, 0, 0x10, 0, 0x10);
    HudSprite_SetUv(spr, 0x40, 0x50, 0x10, 0x20);
    HudSprite_Move(spr, -1, 3);

    node = &gHudTeam->nodes[5];
    node->x = 0x2E;
    node->y = 4;
    node->spriteCount = 2;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[1];
    node->sprites[1] = &gHudTeam->sprites[3];
    node->update = HudTeam_UpdateHpA;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudTeam_DrawHpA;

    node = &gHudTeam->nodes[6];
    node->x = 0x2E;
    node->y = 4;
    node->spriteCount = 2;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[2];
    node->sprites[1] = &gHudTeam->sprites[4];
    node->update = HudTeam_UpdateHpB;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudTeam_DrawHpB;

    node = &gHudTeam->nodes[7];
    node->x = 0x29;
    node->spriteCount = 3;
    node->y = 12;
    node->sprites = Heap_Alloc(3 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[5];
    node->sprites[1] = &gHudTeam->sprites[6];
    node->sprites[2] = &gHudTeam->sprites[7];
    node->update = HudTeam_UpdateGauge;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudTeam_DrawGauge;

    node = &gHudTeam->nodes[8];
    node->spriteCount = 2;
    node->x = 0;
    node->y = 0;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[10];
    node->sprites[1] = &gHudTeam->sprites[11];
    node->draw = HudTeam_DrawSprites;
    node->update = 0;

    node = &gHudTeam->nodes[3];
    node->x = 14;
    node->spriteCount = 2;
    node->y = 0;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[0];
    node->sprites[1] = &gHudTeam->sprites[8];
    node->childCount = 2;
    node->children = Heap_Alloc(2 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudTeam->nodes[5];
    node->children[1] = &gHudTeam->nodes[7];
    node->update = HudTeam_UpdateFaceA;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudTeam_DrawFaceA;

    node = &gHudTeam->nodes[4];
    node->x = 14;
    node->spriteCount = 2;
    node->y = 0;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudTeam->sprites[0];
    node->sprites[1] = &gHudTeam->sprites[9];
    node->childCount = 2;
    node->children = Heap_Alloc(2 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudTeam->nodes[6];
    node->children[1] = &gHudTeam->nodes[7];
    node->update = HudTeam_UpdateFaceB;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudTeam_DrawFaceB;

    node = &gHudTeam->nodes[1];
    node->childCount = 2;
    node->x = 0;
    node->y = 0;
    node->children = Heap_Alloc(2 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudTeam->nodes[3];
    node->children[1] = &gHudTeam->nodes[8];
    node->draw = HudTeam_DrawSprites;
    node->update = 0;

    node = &gHudTeam->nodes[2];
    node->childCount = 2;
    node->x = 0;
    node->y = 0;
    node->children = Heap_Alloc(2 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudTeam->nodes[4];
    node->children[1] = &gHudTeam->nodes[8];
    node->draw = HudTeam_DrawSprites;
    node->update = 0;

    node = &gHudTeam->nodes[0];
    node->y = 66;
    node->x = 12;
    node->childCount = 2;
    node->children = Heap_Alloc(2 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudTeam->nodes[1];
    node->children[1] = &gHudTeam->nodes[2];
    node->draw = HudTeam_DrawSprites;
    node->update = HudTeam_UpdateRoot;

    *out = gHudTeam->nodes;
}


void HudTeam_Term(void) {
    s32 i;

    if (gHudTeam->sprites != 0) {
        Heap_Free(gHudTeam->sprites);
    }
    for (i = 0; i < 9; i++) {
        if (gHudTeam->nodes[i].sprites != 0) {
            Heap_Free(gHudTeam->nodes[i].sprites);
        }
        if (gHudTeam->nodes[i].children != 0) {
            Heap_Free(gHudTeam->nodes[i].children);
        }
    }
    if (gHudTeam->nodes != 0) {
        Heap_Free(gHudTeam->nodes);
    }
    if (gHudTeam != 0) {
        Heap_Free(gHudTeam);
    }
}


void HudTeam_Reset(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gHudTeam->hp.cur[i] = 0;
        gHudTeam->hp.max[i] = 0;
        gHudTeam->sw.gauge[i] = 0;
        gHudTeam->sw.reserve[i] = 0;
        gHudTeam->shown[i] = 0;
        gHudTeam->switching[i] = 0;
        gHudTeam->flipDone[i] = 0;
        gHudTeam->target.cur[i] = 0;
        gHudTeam->target.prev[i] = 0;
        gHudTeam->prevHp.cur[i] = 0;
        gHudTeam->prevHp.max[i] = 0;
        memset(&gHudTeam->flash[i], 0, sizeof(Ramp));
        memset(&gHudTeam->slide[i], 0, sizeof(Ramp));
        memset(&gHudTeam->flipA[i], 0, sizeof(Ramp));
        memset(&gHudTeam->flipB[i], 0, sizeof(Ramp));
    }
    memset(&gHudTeam->hide, 0, sizeof(Ramp));
}
