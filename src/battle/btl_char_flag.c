#include "common.h"
#include "battle/btl_char_flag.h"
#include "battle/battle_setup.h"

/*
 * Fighter flags: 0x1DA8B8..0x1DB048. The layout and the stage mechanism are described in the header.
 */

extern BtlFlagChr *BtlChar_Get(s32 i);
extern f32 BtlChar_GetSpacing(BtlFlagChr *chr, s32 arg);          /* lock-on range */
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);   /* world position of a model node */
extern void ColSeg_Set(void *seg, Vec4 *a, Vec4 *b);      /* builds a segment from two points */
extern s32 StgCol_TraceSegment(void *seg);                         /* segment against the stage */

/* Promotes every flag last written in the given stage: previous := current, plain flag cleared. */
void BtlChar_PromoteFlags(BtlFlagChr *chr, u8 stage) {
    s32 n;

    for (n = 0; n < BTL_FLAG_COUNT; n++) {
        if (chr->stamp[n] == stage) {
            s32 i = n >> 3;
            u8 m = 1 << (n & 7);

            chr->prevHeld[i] &= ~m;
            chr->prevHeld[i] |= chr->held[i] & m;
            chr->prevPulse[i] &= ~m;
            chr->prevPulse[i] |= chr->pulse[i] & m;
            chr->pulse[i] &= ~m;
        }
    }
}

/* Enters a stage of the frame: promotes the flags written in that stage a frame ago (and stage 1's when the frame wraps). */
void BtlChar_SetStage(BtlFlagChr *chr, u8 stage) {
    if (stage < chr->stage) {
        BtlChar_PromoteFlags(chr, 1);
    }
    BtlChar_PromoteFlags(chr, stage);
    chr->stage = stage;
}

/* Current stage of the frame. */
u32 BtlChar_GetStage(BtlFlagChr *chr) {
    return chr->stage;
}

/* Raises a held flag: it stays up until BtlChar_ClearFlag. */
void BtlChar_SetHeldFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] |= m;
    chr->stamp[n] = chr->stage;
}

/* Drops a flag of either kind. */
void BtlChar_ClearFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] &= ~m;
    chr->pulse[i] &= ~m;
    chr->stamp[n] = chr->stage;
}

/* Drops flags a..b inclusive (in either order). */
void BtlChar_ClearFlagRange(BtlFlagChr *chr, u32 a, u32 b) {
    u32 n;

    if (b < a) {
        u32 t = a;
        a = b;
        b = t;
    }
    for (n = a; n <= b; n++) {
        BtlChar_ClearFlag(chr, n);
    }
}

/* Inverts a held flag. */
void BtlChar_ToggleHeldFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevHeld[i] &= ~m;
        chr->prevHeld[i] |= chr->held[i] & m;
    }
    chr->held[i] ^= m;
    chr->stamp[n] = chr->stage;
}

/* Raises a plain flag: it drops by itself when the stage it was raised in comes round again. */
void BtlChar_SetFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    if (chr->stage < chr->stamp[n]) {
        chr->prevPulse[i] &= ~m;
        chr->prevPulse[i] |= chr->pulse[i] & m;
        chr->pulse[i] &= ~m;
    }
    chr->pulse[i] |= m;
    chr->stamp[n] = chr->stage;
}

/* 1 when the flag is up (held or plain). */
s32 BtlChar_TestFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);
    u8 cur = chr->held[i] | chr->pulse[i];

    return (cur & m) != 0;
}

/* 1 when the flag was up a frame ago. */
s32 BtlChar_TestPrevFlag(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);
    u8 prev = chr->prevHeld[i] | chr->prevPulse[i];

    return (prev & m) != 0;
}

/* 1 when the flag is up and was not a frame ago. */
s32 BtlChar_IsFlagRaised(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    return ((chr->held[i] | chr->pulse[i]) & ~(chr->prevHeld[i] | chr->prevPulse[i]) & m) != 0;
}

/* 1 when the flag was up a frame ago and is not now. */
s32 BtlChar_IsFlagDropped(BtlFlagChr *chr, u32 n) {
    u32 i = n >> 3;
    u8 m = 1 << (n & 7);

    u8 cur = chr->held[i] | chr->pulse[i];
    u8 prev = chr->prevHeld[i] | chr->prevPulse[i];

    return (prev & ~cur & m) != 0;
}

#ifdef PORT
/* Round 180: a player lets go of the rival, and takes hold again, by holding the lock-on button (L1). The idea and the
   places it has to be asked in are ZENKAI Power's (github.com/ZenkaiPower/ZenkaiPower-Project, AGPL-3.0). */
#define LOCK_HOLD 24
extern s32 BtlInput_IsHeld(void *chr, u32 mask);
extern s32 BtlInput_GetHeldFrames(void *chr, s32 bit);
static u8 sFreeLook[16], sFreeLatch[16];
s32 Port_LockFree(void *fighter) {
    s32 who = ((BtlFlagChr *)fighter)->player;

    return (u32)who < 16 && sFreeLook[who];
}
static s32 lock_free_tick(BtlFlagChr *chr) {
    extern int Port_TargetHuman(int), Port_Setting(const char *key, int def), Port_NetActive(void);
    extern void Port_UiNotice(const char *text);
    s32 who = chr->player, held = BtlInput_IsHeld(chr, 0x4000);

    if ((u32)who >= 16) {
        return 0;
    }
    if (!Port_TargetHuman(who) || Port_NetActive() || BattleReplay_IsActive() || !Port_Setting("manual_lock", 1) || !BtlChar_TestFlag(chr, 3)) {
        sFreeLook[who] = 0;
        sFreeLatch[who] = held != 0;
        return 0;
    }
    if (!held) {
        sFreeLatch[who] = 0;
    } else if (!sFreeLatch[who] && BtlInput_GetHeldFrames(chr, 14) >= LOCK_HOLD) {
        s32 es = Port_Setting("mod_language", 1) == 1;
        sFreeLatch[who] = 1;
        if (sFreeLook[who]) {
            sFreeLook[who] = 0;
            Port_UiNotice(es ? "Rival fijado" : "Locked on");
        } else if (BtlChar_TestFlag(chr, 5)) {
            sFreeLook[who] = 1;
            Port_UiNotice(es ? "Rival soltado: manten L1 para volver a fijarlo" : "Lock-on released: hold L1 to lock on again");
        }
    }
    return sFreeLook[who];
}
#endif

/* Lock-on: drops flag 5 on flags 0x93 / 0xB2, and raises 0x13 and 5 when the opponent is within range. */
void BtlChar_UpdateLockOn(BtlFlagChr *chr) {
    f32 range;

#ifdef PORT
    if (lock_free_tick(chr)) {
        BtlChar_ClearFlag(chr, 5);
        BtlChar_ClearFlag(chr, 0x13);
        return;
    }
#endif

    if (BtlChar_TestFlag(chr, 0x93)) {
        BtlChar_ClearFlag(chr, 5);
    }
    if (BtlChar_TestFlag(chr, 0xB2)) {
        BtlChar_ClearFlag(chr, 5);
    }
    BtlChar_ClearFlag(chr, 0x13);
    if (!BtlChar_TestFlag(chr, 0x1B) && !BtlChar_TestFlag(chr, 0x93) && chr->unkFB0 < 3 &&
        !BtlChar_TestFlag(chr, 0xB2)) {
        range = BtlChar_GetSpacing(chr, 0);
        if (BtlOpp_GetDistance(chr) < range) {
            BtlChar_SetHeldFlag(chr, 0x13);
            BtlChar_SetHeldFlag(chr, 5);
        }
    }
}

/* Raises held flag 0xBA on both fighters when the segment between their nodes 0x2F hits the stage. */
void BtlChars_UpdateSightFlag(void) {
    u8 seg[0x20];
    Vec4 a;
    Vec4 b;
    BtlFlagChr *chr0 = BtlChar_Get(0);
    BtlFlagChr *chr1 = BtlChar_Get(1);

#ifdef PORT
    {
        /* The third-fighter experiment. This is the line of sight between THE two fighters: scenery between them
           marks both, and a marked fighter's punches are void (BtlHit_IsVoid). With a third fighter player 1 was
           marked whenever a cliff stood between it and fighter 2, wherever the one it was punching stood ("cannot
           punch him near cliffs", seen by the user). Player 1's line is to its opponent of the moment; the other
           fighter of side 2 has a line of its own to player 1. */
        extern s32 BtlChar_GetCount(void);
        extern s32 gPortTarget[]; /* btl_char_flag_opp.c */
        if (BtlChar_GetCount() >= 3) {
            /* (Teams: each fighter's line is to its own target.) */
            s32 k;
            for (k = 0; k < BtlChar_GetCount(); k++) {
                BtlFlagChr *c = BtlChar_Get(k);
                BtlChar_ClearFlag(c, 0xBA);
                BtlCharApi_GetNodePos(c->objId, 0x2F, &a);
                BtlCharApi_GetNodePos(BtlChar_Get(gPortTarget[k])->objId, 0x2F, &b);
                ColSeg_Set(seg, &a, &b);
                if (StgCol_TraceSegment(seg)) {
                    BtlChar_SetHeldFlag(c, 0xBA);
                }
            }
            return;
        }
    }
#endif
    BtlChar_ClearFlag(chr0, 0xBA);
    BtlChar_ClearFlag(chr1, 0xBA);
    BtlCharApi_GetNodePos(chr0->objId, 0x2F, &a);
    BtlCharApi_GetNodePos(chr1->objId, 0x2F, &b);
    ColSeg_Set(seg, &a, &b);
    if (StgCol_TraceSegment(seg)) {
        BtlChar_SetHeldFlag(chr0, 0xBA);
        BtlChar_SetHeldFlag(chr1, 0xBA);
    }
}

/* Sets bit n of the fighter's set-once bits. */
void BtlChar_SetOnceBit(BtlFlagChr *chr, s32 n) {
    chr->bits.once[n >> 3] |= 1 << (n & 7);
}

/* 1 when bit n of the set-once bits is set. */
s32 BtlChar_TestOnceBit(BtlFlagChr *chr, s32 n) {
    u8 m = 1 << (n & 7);

    return (chr->bits.once[n >> 3] & m) != 0;
}

/* Adds bits to the per-frame bit set. */
void BtlChar_SetFrameBits(BtlFlagChr *chr, u64 bits) {
    chr->bits.frame |= bits;
}

/* The first clash won in a battle (by either side): set-once bit 0, flag 0xE3 and battle event 0x3C for this fighter. */
void BtlChar_RaiseFirstClash(BtlFlagChr *chr) {
#ifdef PORT
    {
        /* (The third-fighter experiment: "first" is asked of every fighter. With the two below alone, each clash
           a third fighter won was the battle's first again until one of the two won one.) */
        extern s32 BtlChar_GetCount(void);
        s32 i;

        for (i = 0; i < BtlChar_GetCount(); i++) {
            if (BtlChar_TestOnceBit(BtlChar_Get(i), 0)) {
                return;
            }
        }
    }
#endif
    if (!BtlChar_TestOnceBit(BtlChar_Get(0), 0) && !BtlChar_TestOnceBit(BtlChar_Get(1), 0)) {
        BtlChar_SetOnceBit(chr, 0);
        BtlChar_SetFlag(chr, 0xE3);
        BtlEvent_Raise(chr->player, 0x3C);
    }
}
