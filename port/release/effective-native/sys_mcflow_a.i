# 1 "/tmp/bt3/src/sys/mcflow_a.c"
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
# 1 "/tmp/bt3/src/sys/mcflow_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/sys/mcflow_a.c" 2






# 1 "include/sys/mcflow_a.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mcflow_a.h" 2
# 44 "include/sys/mcflow_a.h"
typedef struct McFlowHeader {
               u32 sum[2];
               u32 hdrSum[2];
               s32 chara[2][5];
} McFlowHeader;


typedef struct McFlowReq {
                u8 * __ptr32 __uptr icon;
                s32 unk004[2];
                s32 iconSize;
                u8 unk010[0x308];
                union {
        char text[0x100];
        u64 align;
    } title;
                s32 unk418;
                s32 titleBreak;
} McFlowReq;


typedef struct McFlowSave {
                 u64 unk0[0x4000 / 8];
} McFlowSave;


typedef struct McFlowReplayMember {
               s32 chara;
               u8 unk04[0x60];
} McFlowReplayMember;

typedef struct McFlowReplayTeam {
                u32 count;
                McFlowReplayMember member[5];
                u8 unk1F8[0x78];
} McFlowReplayTeam;

typedef struct McFlowReplay {
                  u64 unk0[0xC0 / 8];
                  McFlowReplayTeam team[2];
                  u8 unk5A0[0x1ABA8 - 0x5A0];
} McFlowReplay;


typedef struct McFlowReplayFile {
                  McFlowHeader hdr;
                  McFlowReplay data;
                  u8 unk1ABE0[0x20];
} McFlowReplayFile;

typedef void (* __ptr32 __uptr McFlowCb)(s32 arg);

typedef struct McFlow {
                  void * __ptr32 __uptr pack;
                  u32 * __ptr32 __uptr res;
                  s32 unk08;
                  s32 flags;
                  s32 unk10;
                  s32 cardGone;
                  s32 unk18;
                  s32 next;
                  s32 mode;
                  s32 state;
                  s32 choice;
                  s32 timer;
                  s32 msg;
                  s32 unk34;
                  McFlowSave saveBuf;
                  McFlowReplayFile repSave;
                  McFlowReplayFile repLoad;
                  McFlowHeader slotHdr[7];
                  McFlowReq req;
                  void (* __ptr32 __uptr flow)(void);
                  McFlowCb doneCb[4];
                  s32 doneArg[4];
                  McFlowCb modeCb[12][4];
                  s32 modeArg[12][4];
                  s32 unk39F84;
                  s32 slot;
                  s32 index;
} McFlow;

extern McFlow * __ptr32 __uptr gMcFlow;

void McFlow_ClearSlotInfo(s32 kind, s32 slot);
void McFlow_CopySlotInfo(s32 kind, s32 slot);
void McFlow_SetupRequest(s32 kind, s32 slot);
void McFlow_CallDone(void);
void McFlow_CallModeDone(void);
void McFlow_CallModeRemoved(void);
void McFlow_UpdateSave(void);
void McFlow_UpdateLoad(void);
void McFlow_UpdateBootLoad(void);
void McFlow_UpdateNewSave(void);
void McFlow_UpdateReplayScan(void);
void McFlow_UpdateReplaySave(void);
void McFlow_UpdateReplayLoad(void);
void McFlow_UpdateReplayAsk(void);
void McFlow_Init(void);
void McFlow_Term(void);
void McFlow_Start(s32 mode);
void McFlow_SetDoneCb(s32 idx, McFlowCb cb, s32 arg);
void McFlow_SetModeCb(s32 mode, s32 idx, McFlowCb cb, s32 arg);
void McFlow_SetSlot(s32 slot);
s32 McFlow_PollCard(void);
s32 McFlow_Update(void);
# 9 "/tmp/bt3/src/sys/mcflow_a.c" 2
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
# 10 "/tmp/bt3/src/sys/mcflow_a.c" 2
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
# 11 "/tmp/bt3/src/sys/mcflow_a.c" 2


typedef struct McFlowSlotInfo {
               s32 flags;
               s32 chara[2][5];
} McFlowSlotInfo;


typedef struct McFlowProgress {
                s32 unk0;
                s32 fileBase;
                s32 unk8[3];
                s32 flags;
                u8 unk18[0x674];
                s32 unk68C;
                s32 unk690[3];
                McFlowSlotInfo slot[8];
} McFlowProgress;


typedef struct McCardInfo {
               s32 unk0;
               s32 callResult;
               s32 result;
               s32 type;
               s32 free;
               s32 formatted;
               s32 unk18;
               s32 need;
               s32 unk20;
} McCardInfo;

extern McFlowProgress * __ptr32 __uptr gProgress;
extern McFlowSave * __ptr32 __uptr gSaveData;
extern McCardInfo gMcCardPort[2];



extern void McCard_ResetStep(void);
extern s32 McCard_GetInfo(s32 port);
extern void McCard_Probe(s32 port);
extern s32 McCard_Format(s32 port);
extern s32 McCard_CreateSave(s32 port, McFlowReq *req);
extern s32 McCard_WriteSave(s32 port, void *buf, s32 size, McFlowReq *req);
extern s32 McCard_ReadFile(s32 port, void *buf, s32 size, McFlowReq *req);
extern s32 McCard_CheckFiles(s32 port, McFlowReq *req);
extern void McCardFile_SetNames(McFlowReq *req, char *dir, s32 slot, s32 a3, s32 kind);
extern s32 McCard_IsFatalError(s32 code);
extern s32 McCard_FindSystemSave(s32 port);
extern s32 McCard_FindSave(s32 port, McFlowReq *req);
extern s32 McCard_Checksum(void *buf, s32 size, s32 write);
extern s32 McCard_CalcNeed(s32 port, McFlowReq *req, s32 kind);

extern void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
extern void *File_LoadSync(s32 id, void *buf, s32 unused);
extern McFlowReplay *BattleReplay_GetBuffer(s32 *size);
extern s32 BattleReplay_Load(McFlowReplay *buf, s32 size);
extern void Battle_ClearWork(void);
extern void *memset(void *dst, s32 c, u32 n);
extern void SndOpt_Apply(void);
extern void Progress_ClearTeams(void);
extern void Progress_ClearSession(void);
extern void Save_SetDefaults(McFlowSave *save);
extern s32 Snd_PlaySe(u32 mask, s32 id);

extern void Dialog_Draw(s32 visible);
extern void Dialog_Start(s32 cmd);
extern s32 Dialog_Input(s32 allowCancel);
extern void Dialog_SetChoices(s32 on);
extern void Dialog_SetLayout(s32 layout);
extern void Dialog_SetMsg(s32 idx);
extern void Dialog_SetTitle(s32 idx);
extern void Dialog_SetCursor(s32 choice);
extern s32 Dialog_IsClosed(void);
extern s32 Dialog_IsOpen(void);
# 112 "/tmp/bt3/src/sys/mcflow_a.c"
McFlow * __ptr32 __uptr gMcFlow = 0;



void McFlow_ClearSlotInfo(s32 kind, s32 slot) {
    s32 i, j;

    if (kind == 0) {
        gProgress->slot[slot].flags |= 1;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 5; j++) {
                gProgress->slot[slot].chara[i][j] = 0xA4;
            }
        }
    } else if (kind == 1) {
        gProgress->slot[slot].flags |= 1;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 5; j++) {
                gProgress->slot[slot].chara[i][j] = 0xA4;
            }
        }
    }
}


void McFlow_CopySlotInfo(s32 kind, s32 slot) {
    s32 i, j;

    if (kind == 0) {
        gProgress->slot[slot].flags |= 1;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 5; j++) {
                gProgress->slot[slot].chara[i][j] = gMcFlow->repSave.hdr.chara[i][j];
            }
        }
    } else if (kind == 1) {
        gProgress->slot[slot].flags |= 1;
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 5; j++) {
                gProgress->slot[slot].chara[i][j] = gMcFlow->slotHdr[slot].chara[i][j];
            }
        }
    }
}


void McFlow_SetupRequest(s32 kind, s32 slot) {
    if (kind == 0) {
        gMcFlow->req.icon = (u8 * __ptr32 __uptr )gMcFlow->res + (gMcFlow->res[1] / 4 * 4);
        gMcFlow->req.iconSize = 0x9C9A;
        strcpy((char * __ptr32 __uptr )&gMcFlow->req.title, "\x82\x63\x82\x61\x82\x79\x81\x7C\x82\x61\x82\x74\x82\x63\x82\x6E\x82\x6A\x82\x60\x82\x68\x81\x7C\x82\x73\x82\x64\x82\x6D\x82\x6A\x82\x60\x82\x68\x82\x62\x82\x67\x82\x68\x82\x52");
        gMcFlow->req.titleBreak = 0x18;
        McCardFile_SetNames(&gMcFlow->req, "DBZT3", -1, -1, 0);
    } else {
        gMcFlow->req.icon = (u8 * __ptr32 __uptr )gMcFlow->res + (gMcFlow->res[2] / 4 * 4);
        gMcFlow->req.iconSize = 0xBE8A;
        strcpy((char * __ptr32 __uptr )&gMcFlow->req.title, "\x82\x63\x82\x61\x82\x79\x81\x7C\x82\x73\x82\x64\x82\x6D\x82\x6A\x82\x60\x82\x68\x82\x62\x82\x67\x82\x68\x82\x52\x81\x7C\x82\x71\x82\x64\x82\x6F\x82\x6B\x82\x60\x82\x78\x81\x7C\x82\x4F");
        gMcFlow->req.titleBreak = 0x1E;
        gMcFlow->req.title.text[0x2D] += slot + 1;
        McCardFile_SetNames(&gMcFlow->req, "DBZT3R", slot, -1, 1);
    }
}


void McFlow_CallDone(void) {
    s32 arg;
    McFlowCb cb;

    if (gMcFlow->flags & 8) {
        cb = gMcFlow->doneCb[0];
        arg = gMcFlow->doneArg[0];
    } else if (gMcFlow->flags & 0x100) {
        cb = gMcFlow->doneCb[2];
        arg = gMcFlow->doneArg[2];
        gMcFlow->flags ^= 0x100;
    } else {
        cb = gMcFlow->doneCb[1];
        arg = gMcFlow->doneArg[1];
    }
    if (cb != 0) {
        ((__typeof__(*(cb)) *)(cb))(arg);
    }
    gMcFlow->flags &= ~8;
    gMcFlow->flags &= ~0x100;
}


void McFlow_CallModeDone(void) {
    s32 arg;
    McFlowCb cb;

    if (gMcFlow->flags & 8) {
        cb = gMcFlow->modeCb[gMcFlow->mode][0];
        arg = gMcFlow->modeArg[gMcFlow->mode][0];
    } else if (gMcFlow->flags & 0x100) {
        cb = gMcFlow->modeCb[gMcFlow->mode][2];
        arg = gMcFlow->modeArg[gMcFlow->mode][2];
    } else {
        cb = gMcFlow->modeCb[gMcFlow->mode][1];
        arg = gMcFlow->modeArg[gMcFlow->mode][1];
    }
    if (cb != 0) {
        ((__typeof__(*(cb)) *)(cb))(arg);
    }
    gMcFlow->flags &= ~8;
    gMcFlow->flags &= ~0x100;
}


void McFlow_CallModeRemoved(void) {
    McFlowCb cb = gMcFlow->modeCb[gMcFlow->mode][3];
    s32 arg = gMcFlow->modeArg[gMcFlow->mode][3];

    if (cb != 0) {
        ((__typeof__(*(cb)) *)(cb))(arg);
    }
}



void McFlow_UpdateSave(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        gMcFlow->state = gMcFlow->next;
        break;
    case 0x20:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x20;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 3;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0xC:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xD;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 3;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 3:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result != 0) {
                if (gProgress->flags & 4) {
                    gProgress->flags ^= 4;
                    break;
                }
                McCard_Probe(0);
                if (McCard_IsFatalError(gMcCardPort[0].result)) {
                    gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                    break;
                }
                gMcFlow->state = 0xE;
                Dialog_SetCursor(1);
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            if (gMcCardPort[0].free < 0x3D) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = 6;
        } else {
            McCard_ResetStep();
            gMcFlow->state = 0x1F;
        }
        break;
    case 0xE:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xF;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 3;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_Probe(0);
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x17:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x18;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x18;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x18:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x19;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_Format(0) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = (0x19); gMcFlow->timer = 0x78;
        }
        break;
    case 0xD:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xE;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0xF;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0xB:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0xA;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = 0xF;
        }
        break;
    case 0xF:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x10;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_WriteSave(0, gSaveData, 0x4000, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = (0x10); gMcFlow->timer = 0x78;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_FindSystemSave(0) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        }
        break;
    case 0x1E:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1F;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x10:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x11;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->flags |= 8;
                gMcFlow->state = 0x25;
                break;
            }
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->flags |= 8;
        gMcFlow->state = 0x25;
        break;
    case 0x11:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x12;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x19:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1A;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        break;
    case 0x1A:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1B;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x12:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x13;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = gMcFlow->next;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x1F:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_CalcNeed(0, &gMcFlow->req, 0) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].need > 0) {
            if (gMcCardPort[0].free < gMcCardPort[0].need) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = (0x21); gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->state = (0xD); gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        }
        break;
    case 0x21:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xE;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x22;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x12;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x22:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x10;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = 0xF;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            gMcFlow->state = 0;
            McFlow_CallDone();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateLoad(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        gMcFlow->state = 2;
        break;
    case 2:
        Dialog_SetChoices(1);
        gMcFlow->msg = 4;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 4;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            Dialog_SetCursor(1);
            gMcFlow->state = 0x16;
            gMcFlow->choice = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 4:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            gMcFlow->state = 6;
        } else {
            gMcFlow->state = (0x13); gMcFlow->timer = 0x78;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_FindSystemSave(0) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->state = (0x1C); gMcFlow->timer = 0x78;
        }
        break;
    case 0x13:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x14;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_ReadFile(0, &gMcFlow->saveBuf, 0x4000, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
        } else {
            if (gMcCardPort[0].unk0 & 1) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_Checksum(&gMcFlow->saveBuf, 0x4000, 0) != 0) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            *gSaveData = gMcFlow->saveBuf;
            SndOpt_Apply();
            Progress_ClearSession();
            gMcFlow->state = (0x14); gMcFlow->timer = 0x78;
        }
        break;
    case 0x14:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x15;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->flags |= 8;
                gMcFlow->state = 0x25;
                break;
            }
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->flags |= 8;
        gMcFlow->state = 0x25;
        break;
    case 0x15:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x16;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x1D:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1E;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x1C:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1D;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x16:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x17;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = 2;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            gMcFlow->state = 0;
            McFlow_CallDone();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateBootLoad(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->timer = 0x78;
        gMcFlow->choice = 0;
        gMcFlow->state = 5;
        break;
    case 5:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (gMcCardPort[0].formatted == 0) {
            gMcFlow->state = 0x25;
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            gMcFlow->state = 6;
        } else {
            gMcFlow->state = (0x13); gMcFlow->timer = 0x78;
        }
        break;
    case 4:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) {
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            gMcFlow->state = 6;
        } else {
            gMcFlow->state = (0x13); gMcFlow->timer = 0x78;
        }
        break;
    case 7:
        Dialog_SetChoices(1);
        gMcFlow->msg = 6;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gProgress->flags |= 4;
            break;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        if (McCard_GetInfo(0) == 0) {
            break;
        }
        McCard_ResetStep();
        if (gMcCardPort[0].type == 2) {
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x25;
                break;
            }
            if (gMcCardPort[0].result != -1) {
                break;
            }
            gMcFlow->state = (4); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->cardGone = 1;
            gMcCardPort[0].type = 0;
            gMcCardPort[0].free = 0;
        }
        break;
    case 8:
        Dialog_SetChoices(1);
        gMcFlow->msg = 7;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            break;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        if (McCard_GetInfo(0) == 0) {
            break;
        }
        McCard_ResetStep();
        if (gMcFlow->cardGone == 1) {
            gMcFlow->state = 7;
            Dialog_SetCursor(1);
            break;
        }
        if (gMcCardPort[0].type == 2) {
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x25;
                break;
            }
            if (gMcCardPort[0].result != -1) {
                break;
            }
            gMcFlow->state = (4); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->cardGone = 1;
            gMcCardPort[0].type = 0;
            gMcCardPort[0].free = 0;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_FindSystemSave(0) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 7;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
            if (gMcCardPort[0].free < 0x3D) {
                gMcFlow->cardGone = 4;
                gMcFlow->state = 8;
                Dialog_SetCursor(1);
            }
        } else {
            gMcFlow->state = 7;
            if (gMcCardPort[0].free >= 0x3D) {
                gMcFlow->state = 0x25;
            } else {
                gMcFlow->cardGone = 4;
                gMcFlow->state = 8;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x13:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x14;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) {
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_ReadFile(0, &gMcFlow->saveBuf, 0x4000, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
        } else {
            if (gMcCardPort[0].unk0 & 1) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_Checksum(&gMcFlow->saveBuf, 0x4000, 0) != 0) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            *gSaveData = gMcFlow->saveBuf;
            SndOpt_Apply();
            gMcFlow->state = (0x14); gMcFlow->timer = 0x78;
        }
        break;
    case 0x14:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x15;
        gProgress->flags |= 8;
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->state = 0x25;
        break;
    case 0x15:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x16;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = (5); gMcFlow->timer = 0x78;
            }
        }
        break;
    case 0x1D:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1E;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x16:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x17;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = 5;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            gMcFlow->state = 0;
            gMcFlow->flags |= 8;
            McFlow_CallDone();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateNewSave(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        if (gProgress->flags & 8) {
            gMcFlow->state = 1;
        } else {
            gMcFlow->state = 0xA;
        }
        break;
    case 1:
        Dialog_SetChoices(1);
        gMcFlow->msg = 3;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0xA;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 9:
        Dialog_SetChoices(1);
        gMcFlow->msg = 8;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            gMcFlow->flags |= 8;
            Save_SetDefaults(gSaveData);
            McCard_Checksum(gSaveData, 0x4000, 1);
            SndOpt_Apply();
            Progress_ClearSession();
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0xA:
        Dialog_SetChoices(1);
        gMcFlow->msg = 9;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 3;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 9;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 3:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            if (gMcCardPort[0].free < 0x3D) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = 6;
        } else {
            McCard_ResetStep();
            gMcFlow->state = 0x1F;
        }
        break;
    case 0x17:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x18;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x18;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            Dialog_SetCursor(1);
            gMcFlow->state = 9;
            gMcFlow->choice = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x18:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x19;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_Format(0) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = (0x19); gMcFlow->timer = 0x78;
        }
        break;
    case 0x19:
        Dialog_SetChoices(0);
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            break;
        }
        if (--gMcFlow->timer >= 0) {
            gMcFlow->msg = 0x1A;
            break;
        }
        gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        break;
    case 0x1A:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1B;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 9;
                gMcFlow->choice = 0;
            }
        }
        break;
    case 0xD:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xE;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0xF;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Save_SetDefaults(gSaveData);
            McCard_Checksum(gSaveData, 0x4000, 1);
            SndOpt_Apply();
            Progress_ClearSession();
        } else if (gMcFlow->choice < 0) {
            Dialog_SetCursor(1);
            gMcFlow->state = 9;
            gMcFlow->choice = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0xB:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0xA;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            Save_SetDefaults(gSaveData);
            McCard_Checksum(gSaveData, 0x4000, 1);
            SndOpt_Apply();
            Progress_ClearSession();
            gMcFlow->state = 0xF;
        }
        break;
    case 0xF:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x10;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_WriteSave(0, gSaveData, 0x4000, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = (0x10); gMcFlow->timer = 0x78;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_FindSystemSave(0) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        }
        break;
    case 0x10:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x11;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
            }
        }
        if (--gMcFlow->timer <= 0 || ((gPad[0].gamePressed & 0x200) && Dialog_IsOpen())) {
            gMcFlow->state = 0x25;
            gMcFlow->flags |= 8;
        }
        break;
    case 0x11:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x12;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 9;
                gMcFlow->choice = 0;
            }
        }
        break;
    case 0x1E:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1F;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 9;
                gMcFlow->choice = 0;
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 9;
                gMcFlow->choice = 0;
            }
        }
        break;
    case 0x1F:
        Dialog_SetChoices(0);
        gMcFlow->msg = 5;
        if (McCard_CalcNeed(0, &gMcFlow->req, 0) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].need > 0) {
            if (gMcCardPort[0].free < gMcCardPort[0].need) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = 0x21;
            gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->state = 0xD;
            gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        }
        break;
    case 0x21:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0xE;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x22;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 9;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x22:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x10;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            Save_SetDefaults(gSaveData);
            McCard_Checksum(gSaveData, 0x4000, 1);
            SndOpt_Apply();
            Progress_ClearSession();
            gMcFlow->state = 0xF;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (Dialog_IsClosed()) {
            gMcFlow->state = 0;
            McFlow_CallDone();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateReplayScan(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        gMcFlow->index = 0;
        gMcFlow->state = gMcFlow->next;
        break;
    case 0x24:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(2);
        gMcFlow->choice = 0;
        gMcFlow->index = 0;
        gMcFlow->state = gMcFlow->next;
        break;
    case 0x28:
        gMcFlow->index++;
        if (gMcFlow->index >= 7) {
            gMcFlow->flags |= 8;
            gMcFlow->state = 0x25;
            break;
        }
        gMcFlow->state = 0x27;

    case 0x27:
        if (gMcFlow->index == 0) {
            gMcFlow->flags &= ~0x70;
        }
        McFlow_SetupRequest(1, gMcFlow->index);
        gMcFlow->state = 4;
        gMcFlow->timer = gMcFlow->index != 0 ? 0xC : 0x78;
        gMcFlow->choice = 0;
        McCard_ResetStep();

    case 4:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            gMcFlow->state = 6;
        } else {
            gMcFlow->state = 0x13;
            gMcFlow->timer = 0xC;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (McCard_FindSave(0, &gMcFlow->req) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            McFlow_ClearSlotInfo(1, gMcFlow->index);
            gMcFlow->flags |= 0x20;
            gMcFlow->state = 0x28;
        } else {
            gMcFlow->flags |= 0x40;
            gMcFlow->state = 0x28;
        }
        break;
    case 0x13:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = 0x28;
            }
            break;
        }
        if (McCard_ReadFile(0, &gMcFlow->slotHdr[gMcFlow->index], 0x38, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = 0x28;
            }
        } else {
            if (gMcCardPort[0].unk0 & 1) {
                McFlow_ClearSlotInfo(1, gMcFlow->index);
                gMcFlow->flags |= 0x20;
                gMcFlow->state = 0x28;
                break;
            }
            if (McCard_Checksum(&gMcFlow->slotHdr[gMcFlow->index].hdrSum, 0x30, 0) != 0) {
                McFlow_ClearSlotInfo(1, gMcFlow->index);
                gMcFlow->flags |= 0x20;
                gMcFlow->state = 0x28;
                break;
            }
            gMcFlow->flags |= 0x10;
            McFlow_CopySlotInfo(1, gMcFlow->index);
            gMcFlow->state = 0x28;
        }
        break;
    case 0x1D:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x3B;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = (gProgress->unk68C & 1) ? 0x12 : 0x16;
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if (gMcFlow->timer > 0) {
            gMcFlow->timer--;
            break;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = (gProgress->unk68C & 1) ? 0x12 : 0x16;
            }
        }
        break;
    case 0x1C:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x3A;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = (gProgress->unk68C & 1) ? 0x12 : 0x16;
            }
        }
        break;
    case 0x12:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x13;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = 0x27;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
            gMcFlow->index = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x16:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x17;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->state = 0x27;
            gMcFlow->timer = 0xC;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
            gMcFlow->index = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (gMcFlow->flags & 8) {
            McCard_Probe(0);
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->flags |= 0x80;
                gMcFlow->flags ^= 8;
                McFlow_CallModeRemoved();
                break;
            }
        }
        if (Dialog_IsClosed()) {
            if (gMcFlow->flags & 0x80) {
                gMcFlow->state = 0x23;
                gMcFlow->next = 0x1B;
                gMcFlow->flags ^= 0x80;
            } else {
                gMcFlow->state = 0;
                McFlow_CallModeDone();
            }
            McCard_ResetStep();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateReplaySave(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        McCard_ResetStep();
        gMcFlow->state = 0xC;
        break;
    case 0xC:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x2F;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x3;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 3:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            if (gMcCardPort[0].free < 0xA0) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = 6;
        } else {
            McCard_ResetStep();
            gMcFlow->state = 0x1F;
        }
        break;
    case 0x17:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x18;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x18;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x18:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x19;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_Format(0) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x1A); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = (0x19); gMcFlow->timer = 0x78;
        }
        break;
    case 0xD:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x30;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0xF;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0xB:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x2C;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = 0xF;
        }
        break;
    case 0xF:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x32;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_WriteSave(0, &gMcFlow->repSave.hdr, 0x1AC00, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            McFlow_CopySlotInfo(0, gMcFlow->slot);
            gMcFlow->state = (0x10); gMcFlow->timer = 0x78;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (McCard_FindSave(0, &gMcFlow->req) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        }
        break;
    case 0x1E:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x3C;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x10:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x33;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->flags |= 8;
                gMcFlow->state = 0x25;
                break;
            }
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->flags |= 8;
        gMcFlow->state = 0x25;
        break;
    case 0x11:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x34;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x19:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1A;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->state = (0xB); gMcFlow->timer = 0x78;
        break;
    case 0x1A:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1B;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if (!(gMcFlow->flags & 0x80)) {
            McFlow_CallModeRemoved();
            gMcFlow->flags |= 0x80;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
                gMcFlow->flags &= ~0x80;
            }
        }
        break;
    case 0x12:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x13;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->mode = 7;
            gMcFlow->flow = McFlow_UpdateReplayScan;
            gMcFlow->state = 0x27;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
            gMcFlow->index = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x1F:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (McCard_CalcNeed(0, &gMcFlow->req, 1) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].formatted == 0) {
                gMcFlow->state = 0x17;
                Dialog_SetCursor(1);
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].need > 0) {
            if (gMcCardPort[0].free < gMcCardPort[0].need) {
                gMcFlow->state = (0x1E); gMcFlow->timer = 0x78;
                break;
            }
            gMcFlow->state = 0x21;
            gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        } else {
            gMcFlow->state = 0xD;
            gMcFlow->timer = 0x78;
            Dialog_SetCursor(1);
        }
        break;
    case 0x21:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x30;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x22;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x22:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x32;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CreateSave(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x11); gMcFlow->timer = 0x78;
            }
        } else {
            gMcFlow->state = 0xF;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (gMcFlow->flags & 0x100) {
            McCard_Probe(0);
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->flags |= 0x80;
                gMcFlow->flags ^= 0x100;
                McFlow_CallModeRemoved();
                break;
            }
        }
        if (Dialog_IsClosed()) {
            if (gMcFlow->flags & 0x80) {
                gMcFlow->mode = 7;
                gMcFlow->flow = McFlow_UpdateReplayScan;
                gMcFlow->state = 0x23;
                gMcFlow->next = 0x1B;
                gMcFlow->flags ^= 0x80;
            } else {
                gMcFlow->state = 0;
                McFlow_CallModeDone();
            }
            McCard_ResetStep();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateReplayLoad(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        McCard_ResetStep();
        gMcFlow->state = 2;

    case 2:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x36;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 4;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
        } else if (gMcFlow->choice < 0) {
            Dialog_SetCursor(1);
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 4:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_CheckFiles(0, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].type != 2) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result >= 0) {
                break;
            }
            gMcFlow->state = 6;
        } else {
            gMcFlow->state = (0x13); gMcFlow->timer = 0x78;
        }
        break;
    case 6:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x28;
        if (McCard_FindSave(0, &gMcFlow->req) == 0) {
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x1B); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (gMcCardPort[0].result == 1) {
            gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
        } else {
            gMcFlow->state = (0x1C); gMcFlow->timer = 0x78;
        }
        break;
    case 0x13:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x37;
        if (--gMcFlow->timer >= 0) {
            if (McCard_GetInfo(0) == 0) { break; } if (gMcFlow->timer > 0) { break; };
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
            break;
        }
        if (McCard_ReadFile(0, &gMcFlow->repLoad, 0x1AC00, &gMcFlow->req) == 0) {
            if (gMcCardPort[0].result == -3) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            if (gMcCardPort[0].result < 0) {
                gMcFlow->state = (0x15); gMcFlow->timer = 0x78;
            }
        } else {
            if (gMcCardPort[0].unk0 & 1) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            if (McCard_Checksum(&gMcFlow->repLoad, 0x1AC00, 0) != 0) {
                gMcFlow->state = (0x1D); gMcFlow->timer = 0x78;
                break;
            }
            Battle_ClearWork();
            BattleReplay_Load(&gMcFlow->repLoad.data, 0x1ABA8);
            gMcFlow->state = (0x14); gMcFlow->timer = 0x78;
        }
        break;
    case 0x14:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x38;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->flags |= 8;
                gMcFlow->state = 0x25;
                break;
            }
        }
        if (--gMcFlow->timer >= 0) {
            break;
        }
        gMcFlow->flags |= 8;
        gMcFlow->state = 0x25;
        break;
    case 0x15:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x39;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x1D:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x3B;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if (!(gMcFlow->flags & 0x80)) {
            McFlow_CallModeRemoved();
            gMcFlow->flags |= 0x80;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
                gMcFlow->flags &= ~0x80;
            }
        }
        break;
    case 0x1C:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x3A;
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                Dialog_SetCursor(1);
                gMcFlow->state = 0x16;
            }
        }
        break;
    case 0x16:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x17;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->mode = 7;
            gMcFlow->flow = McFlow_UpdateReplayScan;
            gMcFlow->state = 0x27;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
            gMcFlow->index = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (gMcFlow->flags & 0x100) {
            McCard_Probe(0);
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->flags |= 0x80;
                gMcFlow->flags ^= 0x100;
                McFlow_CallModeRemoved();
                break;
            }
        }
        if (Dialog_IsClosed()) {
            if (gMcFlow->flags & 0x80) {
                gMcFlow->mode = 7;
                gMcFlow->flow = McFlow_UpdateReplayScan;
                gMcFlow->state = 0x23;
                gMcFlow->next = 0x1B;
                gMcFlow->flags ^= 0x80;
            } else {
                gMcFlow->state = 0;
                McFlow_CallModeDone();
            }
            McCard_ResetStep();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_UpdateReplayAsk(void) {
    if (gMcFlow->state == 0) {
        return;
    }
    switch (gMcFlow->state) {
    case 0x23:
        Dialog_SetLayout(1);
        Dialog_SetCursor(1);
        Dialog_SetTitle(0);
        Dialog_Start(0);
        gMcFlow->choice = 0;
        McCard_ResetStep();
        gMcFlow->state = 0x29;

    case 0x29:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x3D;
        McCard_Probe(0);
        if (McCard_IsFatalError(gMcCardPort[0].result)) {
            Dialog_SetChoices(0);
            gMcFlow->msg = 0x1C;
            gMcFlow->state = 0x1B;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            break;
        }
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            McCard_ResetStep();
            gMcFlow->flags |= 8;
        } else if (gMcFlow->choice < 0) {
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            gMcFlow->flags |= 0x100;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x1B:
        Dialog_SetChoices(0);
        gMcFlow->msg = 0x1C;
        if (!(gMcFlow->flags & 0x80)) {
            McFlow_CallModeRemoved();
            gMcFlow->flags |= 0x80;
        }
        if ((gPad[0].gamePressed & 0x200)) {
            if (Dialog_IsOpen()) {
                Snd_PlaySe(1, 1);
                gMcFlow->state = 0x12;
                gMcFlow->choice = 0;
                Dialog_SetCursor(1);
                gMcFlow->flags &= ~0x80;
            }
        }
        break;
    case 0x12:
        Dialog_SetChoices(1);
        gMcFlow->msg = 0x13;
        if (gMcFlow->choice > 0) {
            if (--gMcFlow->timer >= 0) {
                break;
            }
            gMcFlow->state = 0x25;
            gMcFlow->choice = 0;
            gMcFlow->flags |= 8;
        } else if (gMcFlow->choice < -1) {
            gMcFlow->mode = 7;
            gMcFlow->flow = McFlow_UpdateReplayScan;
            gMcFlow->state = 0x27;
            gMcFlow->timer = 0x78;
            gMcFlow->choice = 0;
            Dialog_SetCursor(1);
            McCard_ResetStep();
            gMcFlow->index = 0;
        } else {
            gMcFlow->choice = Dialog_Input(0); gMcFlow->timer = 0xC;
        }
        break;
    case 0x25:
        Dialog_SetChoices(0);
        Dialog_Start(1);
        gMcFlow->state = 0x26;

    case 0x26:
        Dialog_Input(0);
        if (gMcFlow->flags & 0x100) {
            McCard_Probe(0);
            if (McCard_IsFatalError(gMcCardPort[0].result)) {
                gMcFlow->flags |= 0x80;
                gMcFlow->flags ^= 0x100;
                McFlow_CallModeRemoved();
                break;
            }
        }
        if (Dialog_IsClosed()) {
            if (gMcFlow->flags & 0x80) {
                gMcFlow->mode = 7;
                gMcFlow->flow = McFlow_UpdateReplayScan;
                gMcFlow->state = 0x23;
                gMcFlow->next = 0x1B;
                gMcFlow->flags ^= 0x80;
            } else {
                gMcFlow->state = 0;
                McFlow_CallModeDone();
            }
            McCard_ResetStep();
        }
        break;
    }
    Dialog_SetMsg(gMcFlow->msg);
    Dialog_Draw(1);
}


void McFlow_Init(void) {
    McFlow * __ptr32 __uptr work;
    McFlowHeader * __ptr32 __uptr hdr;
    McFlowReplay * __ptr32 __uptr rep;
    s32 i, j;

    gMcFlow = Heap_Alloc(0x39F90, 0x20, 0, 2);
    memset(gMcFlow, 0, 0x39F90);
    gMcFlow->pack = File_LoadSync(gProgress->fileBase + 0x1D, 0, 0);
    gMcFlow->res = Sprite_Unpack(gMcFlow->pack, 0, 0);
    work = gMcFlow;
    rep = BattleReplay_GetBuffer(0);
    hdr = &work->repSave.hdr;
    work->repSave.data = *rep;
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 5; j++) {
            if (j < rep->team[i].count) {
                hdr->chara[i][j] = rep->team[i].member[j].chara;
            } else {
                hdr->chara[i][j] = 0xA4;
            }
        }
    }
    McCard_Checksum(&hdr->hdrSum, 0x30, 1);
    McCard_Checksum(hdr, 0x1AC00, 1);
}


void McFlow_Term(void) {
    if (gMcFlow->res != 0) {
        Heap_Free(gMcFlow->res);
        gMcFlow->res = 0;
    }
    if (gMcFlow->pack != 0) {
        Heap_Free(gMcFlow->pack);
        gMcFlow->pack = 0;
    }
    if (gMcFlow != 0) {
        Heap_Free(gMcFlow);
        gMcFlow = 0;
    }
}


# 1 "/tmp/bt3/src/sys/pc_autosave_flow.inc" 1

extern int Port_NetFixedStart(void);
extern int Port_PcSaveRead(void *out), Port_PcSaveCommit(const void *data);
extern void Port_PcSaveSetView(int state);
extern int gPortOverlayOpen;

enum { PC_SAVE_HIDDEN, PC_SAVE_INTRO, PC_SAVE_WRITING, PC_SAVE_WRITE_FAILED,
       PC_SAVE_READ_FAILED, PC_SAVE_CONFIRM_RESET, PC_SAVE_WRITTEN };
enum { PC_FLOW_PREPARE = 0x100, PC_FLOW_COMMIT, PC_FLOW_NOTICE, PC_FLOW_CONFIRM };

static int sPcProfile = -1;

static void McFlow_PcFinish(int ok, int view) {
    gMcFlow->state = 0;
    if (ok) gMcFlow->flags |= 0x008;
    Port_PcSaveSetView(view);
    McFlow_CallDone();
}

static void McFlow_PcUpdate(void) {
    s32 mode = gMcFlow->mode;
    if (gMcFlow->state == PC_FLOW_NOTICE) {
        if (--gMcFlow->timer <= 0 || (!gPortOverlayOpen && (gPad[0].gamePressed & 0x1000)))
            McFlow_PcFinish(1, PC_SAVE_HIDDEN);
        return;
    }
    if (gMcFlow->state == PC_FLOW_CONFIRM) {
        if (gPortOverlayOpen) return;
        if (gPad[0].gamePressed & 0x00000400) {
            Snd_PlaySe(1, 2);
            McFlow_PcFinish(0, PC_SAVE_HIDDEN);
        } else if (gPad[0].gamePressed & 0x00000200) {
            Snd_PlaySe(1, 1);
            Port_PcSaveSetView(PC_SAVE_WRITING);
            gMcFlow->state = PC_FLOW_COMMIT;
        }
        return;
    }
    if (mode == 2 || mode == 1) {
        int loaded = Port_PcSaveRead(&gMcFlow->saveBuf);
        if (loaded == 1 && McCard_Checksum(&gMcFlow->saveBuf, 0x4000, 0)) loaded = -1;
        sPcProfile = loaded;
        if (loaded == 1) {
            *gSaveData = gMcFlow->saveBuf;
            gProgress->flags |= 8;
            SndOpt_Apply();
            if (mode == 1) Progress_ClearSession();
        }
        if (loaded < 0 || (mode == 1 && loaded == 0)) {
            McFlow_PcFinish(0, PC_SAVE_READ_FAILED);
        } else if (mode == 2) {
            Port_PcSaveSetView(PC_SAVE_INTRO);
            gMcFlow->state = PC_FLOW_NOTICE;
            gMcFlow->timer = 118;
        } else {
            McFlow_PcFinish(1, PC_SAVE_HIDDEN);
        }
        return;
    }
    if (sPcProfile < 0) {
        McFlow_PcFinish(0, PC_SAVE_WRITE_FAILED);
        return;
    }
    if (gMcFlow->state == PC_FLOW_PREPARE) {
        if (mode == 3 && sPcProfile == 1) {
            Port_PcSaveSetView(PC_SAVE_CONFIRM_RESET);
            gMcFlow->state = PC_FLOW_CONFIRM;
        } else {
            Port_PcSaveSetView(PC_SAVE_WRITING);
            gMcFlow->state = PC_FLOW_COMMIT;
        }
        return;
    }

    if (mode == 3) {
        gMcFlow->saveBuf = *gSaveData;
        Save_SetDefaults(gSaveData);
    }
    McCard_Checksum(gSaveData, 0x4000, 1);
    int ok = Port_PcSaveCommit(gSaveData);
    if (ok) {
        sPcProfile = 1;
        gProgress->flags &= ~4;
        if (mode == 3) SndOpt_Apply();
    } else if (mode == 3) {
        *gSaveData = gMcFlow->saveBuf;
    }
    McFlow_PcFinish(ok, ok ? PC_SAVE_WRITTEN : PC_SAVE_WRITE_FAILED);
}

static int McFlow_PcStart(s32 mode) {
    if (mode < 0 || mode > 4 || Port_NetFixedStart()) return 0;
    gMcFlow->flags &= ~(0x008 | 0x100);
    gMcFlow->flow = McFlow_PcUpdate;
    gMcFlow->state = PC_FLOW_PREPARE;
    return 1;
}
# 2672 "/tmp/bt3/src/sys/mcflow_a.c" 2



void McFlow_Start(s32 mode) {
    gMcFlow->mode = mode;

    if (McFlow_PcStart(mode)) return;

    switch (mode) {
    case 0:
        gMcFlow->flow = McFlow_UpdateSave;
        gMcFlow->state = 0x23;
        gMcFlow->next = 0xC;
        McFlow_SetupRequest(0, 0);
        McCard_Checksum(gSaveData, 0x4000, 1);
        break;
    case 1:
        gMcFlow->flow = McFlow_UpdateLoad;
        gMcFlow->state = 0x23;
        gMcFlow->next = 2;
        McFlow_SetupRequest(0, 0);
        break;
    case 2:
        gMcFlow->flow = McFlow_UpdateBootLoad;
        gMcFlow->state = 0x23;
        McFlow_SetupRequest(0, 0);
        break;
    case 3:
        gMcFlow->flow = McFlow_UpdateNewSave;
        gMcFlow->state = 0x23;
        McFlow_SetupRequest(0, 0);
        break;
    case 4:
        gMcFlow->flow = McFlow_UpdateSave;
        gMcFlow->state = 0x23;
        gMcFlow->next = 0x20;
        McFlow_SetupRequest(0, 0);
        McCard_Checksum(gSaveData, 0x4000, 1);
        break;
    case 5:
        gMcFlow->flow = McFlow_UpdateReplaySave;
        gMcFlow->state = 0x23;
        McFlow_SetupRequest(1, gMcFlow->slot);
        break;
    case 6:
        gMcFlow->flow = McFlow_UpdateReplayLoad;
        gMcFlow->state = 0x23;
        McFlow_SetupRequest(1, gMcFlow->slot);
        break;
    case 7:
        gMcFlow->flow = McFlow_UpdateReplayScan;
        gMcFlow->state = 0x23;
        gMcFlow->next = 0x27;
        gMcFlow->flags &= ~0x70;
        Progress_ClearTeams();
        break;
    case 8:
        gMcFlow->flow = McFlow_UpdateReplayAsk;
        gMcFlow->state = 0x23;
        break;
    case 9:
        gMcFlow->flow = McFlow_UpdateReplayScan;
        gMcFlow->state = 0x23;
        gMcFlow->next = 0x1B;
        break;
    }
}


void McFlow_SetDoneCb(s32 idx, McFlowCb cb, s32 arg) {
    gMcFlow->doneCb[idx] = cb;
    gMcFlow->doneArg[idx] = arg;
}


void McFlow_SetModeCb(s32 mode, s32 idx, McFlowCb cb, s32 arg) {
    gMcFlow->modeCb[mode][idx] = cb;
    gMcFlow->modeArg[mode][idx] = arg;
}


void McFlow_SetSlot(s32 slot) {
    gMcFlow->slot = slot;
}


s32 McFlow_PollCard(void) {
    if (McCard_GetInfo(0) == 0) {
        return 0;
    }
    if (gMcCardPort[0].type != 2 || McCard_IsFatalError(gMcCardPort[0].result) != 0) {
        McCard_ResetStep();
        return 2;
    }
    McCard_ResetStep();
    return 1;
}


s32 McFlow_Update(void) {
    if (gMcFlow == 0) {
        return 0;
    }
    if (gMcFlow->state == 0) {
        return 0;
    }
    if (gMcFlow->flow != 0) {
        ((__typeof__(*(gMcFlow->flow)) *)(gMcFlow->flow))();
    }
    return gMcFlow->state;
}
