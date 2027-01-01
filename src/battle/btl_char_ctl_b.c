#include "common.h"
#include "battle/btl_char_ctl.h"

/*
 * Character change requests and the "time stopped" word: 0x1D60A0..0x1D6438.
 *
 * The roster holds a ring of up to 7 requests (roster + 0x138, 0x140 bytes). A fighter that transforms, fuses,
 * switches member or needs an extra object pushes a request (BtlChange_RequestChara / BtlChange_RequestObject,
 * called from the fighter state machine); the battle loader (src/battle/battle_load.c) serves one at a time:
 *
 *   state 0  idle
 *   state 1  BtlChange_Update (end of every frame, also while paused) popped the request: it is now `cur`
 *   state 2  BtlChange_SetTaken   the loader created its job (through BtlChange_NotifyTaken)
 *   state 3  BtlChange_SetLoaded  the files are in memory (through BtlChange_NotifyLoaded); `loaded` = 1
 *   state 4  BtlChange_SetReady   the owning fighter allows the swap (the loader waits for this, BtlChange_IsReady)
 *   state 5  BtlChange_SetDone    the owning fighter is finished; the next BtlChange_Update clears `cur`
 *
 * roster + 0x274 (`timeStop`, BtlChars_IsTimeStopped) is written only by BtlChange_Update and BtlChange_Reset:
 * it is 1 on every frame that ends with an active request and 0 otherwise. A request that finishes and a queued
 * one that starts in the same BtlChange_Update keep it at 1 without a gap.
 */

extern void *memset(void *dst, s32 c, u32 n);

extern BtlCtlRoster *gBtlChars;

#ifdef PORT
/* More than two fighters. The ring holds six requests, and a request that finds it full is dropped without a
   word: the fighter that made it then waits for its model for ever, holding everybody else still. Two fighters
   never have six waiting; ten can (each may ask for a transformation, a partner's body, a damaged costume).
   What does not fit waits here, in its order, and moves into the ring as the ring gets room. */
#define PORT_CHANGE_MORE 32
static BtlChangeReq sPortChangeMore[PORT_CHANGE_MORE];
static s32 sPortChangeMoreCount;

static void Port_ChangeRefill(void) {
    BtlChangeQueue *q = &gBtlChars->change;
    s32 i;

    while (sPortChangeMoreCount > 0 && (q->write + 1) % BTL_CHANGE_RING != q->read) {
        q->req[q->write] = sPortChangeMore[0];
        q->write = (q->write + 1) % BTL_CHANGE_RING;
        sPortChangeMoreCount--;
        for (i = 0; i < sPortChangeMoreCount; i++) {
            sPortChangeMore[i] = sPortChangeMore[i + 1];
        }
    }
}

/* The fighter whose request is the active one, -1 when none is. BtlChars_UpdateFreeze asks: while a request is
   active nobody but its owner holds the others still. The owner has to act for the queue to move on (it says
   when the swap may happen and when it is done), and a fighter that starts a transformation meanwhile stands in
   its action with the hit-stop up, waiting for a turn that never came while the owner was frozen by it (seen
   with ten fighters: one transformed during two others' rush sequence, whose attacker had asked for its
   partner's body; the fight stood still for good). */
s32 Port_ChangeOwner(void) {
    BtlChangeQueue *q = &gBtlChars->change;

    return q->cur != NULL ? q->cur->player : -1;
}
#endif

#ifdef PORT
#include <stdio.h>
#include "battle/battle.h"
#include "ai_change_strand.h"
/* Round 133e: the change of a fighter that is no longer in the action that asked for it (ai_change_strand.h). It is
   finished here, model and all: a request dropped half way leaves the loader's job waiting for ever. */
extern s32 BtlAct_GetCurrent(void *);
extern void *BtlChar_Get(s32);
extern int Port_StoryChapter(void), Port_StorySceneOwns(int), Port_NetActive(void);
static s32 sStrandAsked[16]; /* each fighter's action when it last asked for a change */
static s32 sStrandAct = -1;  /* >= 0: the change being served is finished from here, as this action would */
extern s32 BtlChar_IsFrozen(void *), BtlChar_GetCount(void);
static s32 sStrandCross; /* frames its owner has been held by another fighter's change */
static s32 sStrandTicks, sStrandNow = -1;
static void Port_BystanderTick(void); /* round 193 */
static BtlChangeReq *sStrandCur;

static void Port_StrandAsk(s32 player) {
    void *c = player >= 0 && player < 16 ? BtlChar_Get(player) : NULL;

    if (c != NULL) {
        sStrandAsked[player] = BtlAct_GetCurrent(c);
    }
}

/* BtlChar_OnModelLoaded: the action whose form change is applied, for a change finished from here (-1: its own). */
s32 Port_StrandAction(s32 player, s32 *chara, s32 *costume, s32 *variant) {
    BtlChangeReq *cur = gBtlChars->change.cur;

    if (sStrandAct < 0 || cur == NULL || cur->player != player || cur->kind != BTL_CHANGE_KIND_CHARA) {
        return -1;
    }
    *chara = cur->chara;
    *costume = cur->costume;
    *variant = cur->variant;
    return sStrandAct;
}

/* 1 while this player has a change being served or waiting its turn. */
s32 Port_ChangePending(s32 player) {
    BtlChangeQueue *q = &gBtlChars->change;
    s32 i;

    if (q->cur != NULL && q->state != BTL_CHANGE_DONE && q->cur->player == player) {
        return 1;
    }
    for (i = q->read; i != q->write; i = (i + 1) % BTL_CHANGE_RING) {
        if (q->req[i].player == player) {
            return 1;
        }
    }
    for (i = 0; i < sPortChangeMoreCount; i++) {
        if (sPortChangeMore[i].player == player) {
            return 1;
        }
    }
    return 0;
}

/* Whether a dodge may take this fighter out of its action (r26_mechanics.inc, the Ultra Instinct one). */
int Port_MayVanish(void *chr, int player) {
    if (Port_NetActive()) { /* the other player's copy may be an older one; there a change left behind is only finished */
        return 1;
    }
    return ai_change_may_vanish(BtlAct_GetCurrent(chr), Port_ChangePending(player));
}

static void Port_StrandTick(BtlChangeQueue *q) {
    BtlChangeReq *cur = q->cur;
    void *c = cur != NULL ? BtlChar_Get(cur->player) : NULL;
    s32 now;

    if (cur != sStrandCur || c == NULL) {
        sStrandCur = cur;
        sStrandTicks = sStrandCross = 0;
        sStrandAct = sStrandNow = -1;
        if (c == NULL) {
            return;
        }
    }
    /* Also online and in replays: it only acts where the fight would stand still for good, and counts the fight's own
       frames, the same on both sides. In Story a running scene owns its actors and their changes. */
    if (cur->player >= 16 || (Port_StoryChapter() >= 0 && Port_StorySceneOwns(cur->player)) ||
        !(q->state == BTL_CHANGE_LOADED || q->state == BTL_CHANGE_READY)) {
        sStrandTicks = 0;
        return;
    }
    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    now = BtlAct_GetCurrent(c);
    if (sStrandAct >= 0) { /* the loader has had its time to swap (a fighter's own swap ends in BtlChars_OnModelLoaded) */
        if (++sStrandTicks >= (cur->kind == BTL_CHANGE_KIND_CHARA ? 150 : 10)) {
            q->state = BTL_CHANGE_DONE;
        }
        return;
    }
    if (now != sStrandNow) {
        sStrandNow = now;
        sStrandTicks = 0;
    }
    sStrandTicks++;
    if (Port_StoryChapter() < 0 && BtlChar_IsFrozen(c)) {
        s32 i;

        for (i = 0; i < BtlChar_GetCount(); i++) {
            void *o = BtlChar_Get(i);

            if (o != NULL && i != cur->player && ai_change_crossed(q->state, 1, BtlAct_GetCurrent(o), AI_STRAND_CROSS)) {
                break;
            }
        }
        sStrandCross = i < BtlChar_GetCount() ? sStrandCross + 1 : 0;
    } else {
        sStrandCross = 0;
    }
    if (sStrandCross >= AI_STRAND_CROSS ||
        ai_change_stranded(q->state, sStrandAsked[cur->player], now, sStrandTicks, Port_StoryChapter() >= 0)) {
        fprintf(stderr, "bt3: change left behind: actor%d (action 0x%X, asked in 0x%X) kind %d id %d state %d: finished without it\n",
                (int)cur->player, (unsigned)now, (unsigned)sStrandAsked[cur->player], (int)cur->kind, (int)cur->id, (int)q->state);
        if (q->state == BTL_CHANGE_READY) { /* already swapped: only "done" was missing */
            q->state = BTL_CHANGE_DONE;
            return;
        }
        sStrandAct = sStrandAsked[cur->player];
        sStrandTicks = 0;
        q->state = BTL_CHANGE_READY;
    }
}

/* BtlChars_OnModelLoaded: the swap of a change finished from here is over. */
void Port_StrandLoaded(s32 player) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (sStrandAct >= 0 && q->cur != NULL && q->cur->player == player) {
        q->state = BTL_CHANGE_DONE;
    }
}
#endif

/* Reserves the next slot of the request ring, or returns NULL when it is full. */
BtlChangeReq *BtlChange_Alloc(void) {
    BtlChangeQueue *q = &gBtlChars->change;
    s32 w = q->write;

#ifdef PORT
    if (sPortChangeMoreCount > 0 || (w + 1) % BTL_CHANGE_RING == q->read) {
        return sPortChangeMoreCount < PORT_CHANGE_MORE ? &sPortChangeMore[sPortChangeMoreCount++] : NULL;
    }
#endif
    if ((w + 1) % BTL_CHANGE_RING == q->read) {
        return NULL;
    }
    q->write = (w + 1) % BTL_CHANGE_RING;
    return &q->req[w];
}

/* Takes the oldest request out of the ring, or returns NULL when it is empty. */
BtlChangeReq *BtlChange_Pop(void) {
    BtlChangeQueue *q = &gBtlChars->change;
    s32 r = q->read;

    if (q->write == r) {
        return NULL;
    }
    q->read = (r + 1) % BTL_CHANGE_RING;
    return &q->req[r];
}

/* Empties the request queue and clears the time-stop word. */
void BtlChange_Reset(void) {
    memset(&gBtlChars->change, 0, sizeof(BtlChangeQueue));
#ifdef PORT
    sPortChangeMoreCount = 0;
    {extern void Port_StoryNappaOutfitReset(void);Port_StoryNappaOutfitReset();}
    {extern void Port_BodyChangeReset(void);Port_BodyChangeReset();}
#endif
}

/* Once per frame: retires a finished request, starts the next one, and sets the time-stop word while one is active. */
void BtlChange_Update(void) {
    BtlChangeQueue *q = &gBtlChars->change;
#ifdef PORT
    {extern void Port_BodyChangeQueue(int,int);Port_BodyChangeQueue(q->cur?q->cur->player:-1,q->state);}
#endif

#ifdef PORT
    {extern void Port_FusionChangeLog(int,int,int,int);
     static int state=-1,player=-1,kind=-1,id=-1;
     if(q->cur){if(q->state!=state||q->cur->player!=player||q->cur->kind!=kind||q->cur->id!=id){
      state=q->state;player=q->cur->player;kind=q->cur->kind;id=q->cur->id;Port_FusionChangeLog(player,state,kind,id);
     }}else state=-1;}
#endif
#ifdef PORT
    {
        /* (the experiment's tool, BT3_HEAPCHK: the request in progress, every five seconds) */
        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        static s32 n;
        if (++n % 150 == 0 && q->cur != NULL) {
            Port_Dbg3("change request: state / player / kind / id", q->state, q->cur->player, q->cur->kind, q->cur->id);
        }
    }
#endif

#ifdef PORT
    /* A removed or sidelined Story actor cannot play the action that acknowledges its load.
       Keep the real loader/commit path: grant READY, never discard an active job. */
    {extern s32 Port_StoryRetired(s32),Port_StorySceneParked(s32);
     if(q->cur&&q->state==BTL_CHANGE_LOADED&&(Port_StoryRetired(q->cur->player)||Port_StorySceneParked(q->cur->player)))q->state=BTL_CHANGE_READY;}
    /* Do not strand an ordinary damage load when a Story scene replaces its attack action. */
    {extern int Port_StoryAdoptWardrobeLoad(int,int,int,int);
     if(q->cur&&q->cur->kind==BTL_CHANGE_KIND_CHARA&&q->state==BTL_CHANGE_LOADED)
       Port_StoryAdoptWardrobeLoad(q->cur->player,q->cur->chara,q->cur->costume,q->cur->variant);}
    /* A scripted outfit change has no native attack action to acknowledge it. */
    {extern int Port_StoryNappaOutfitOwns(int,int,int,int);
     if(q->cur&&q->cur->kind==BTL_CHANGE_KIND_CHARA&&q->state==BTL_CHANGE_LOADED&&
        Port_StoryNappaOutfitOwns(q->cur->player,q->cur->chara,q->cur->costume,q->cur->variant))
       q->state=BTL_CHANGE_READY;}
    Port_ChangeRefill();
    /* Round 31c: a quick transformation's request whose action is gone is retired (mod_quick_transform.inc) */
    {extern int Port_QuickTransformOrphan(int,int,int);
     if(q->cur&&q->cur->kind==BTL_CHANGE_KIND_CHARA&&q->state!=BTL_CHANGE_DONE&&
        Port_QuickTransformOrphan(q->cur->player,q->cur->chara,q->state==BTL_CHANGE_LOADED)){
      /* round 133e: finished, not dropped: the loader's job went on waiting and every later change behind it */
      if(q->state==BTL_CHANGE_LOADED&&sStrandAct<0&&q->cur->player>=0&&q->cur->player<16){
       sStrandCur=q->cur;sStrandAct=0xEC;sStrandTicks=0;q->state=BTL_CHANGE_READY;}
      else q->state=BTL_CHANGE_DONE;}}
#endif
#ifdef PORT
    { extern void Port_MotionScan(void); Port_MotionScan(); }
    Port_StrandTick(q);
#endif
    if (q->state == BTL_CHANGE_DONE) {
        q->state = BTL_CHANGE_IDLE;
        q->loaded = 0;
        q->cur = NULL;
    }
    if (q->cur == NULL) {
        q->cur = BtlChange_Pop();
        if (q->cur == NULL) {
            q->timeStop = 0;
        } else {
            q->state = BTL_CHANGE_STARTED;
            q->loaded = 0;
            q->timeStop = 1;
        }
    } else {
        q->timeStop = 1;
    }
#ifdef PORT
    Port_BystanderTick();
#endif
}

#ifdef PORT
/* Frame at which each player's last model change was requested; BtlChar_OnModelLoaded logs the wait of the
   presentation loops toward it (Juan 2026-10-26: the white screen of the damaged clothes swap "lasts too long"). */
static s32 sPortChangeReq[12] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
int Port_ChangeWaited(s32 player){extern s32 BtlChar_FrameMod(s32);return player>=0&&player<12&&sPortChangeReq[player]>=0?BtlChar_FrameMod(0x7fffffff)-sPortChangeReq[player]:-1;}
#endif

/* Queues a character model change (transformation, fusion, member switch) for a player. */
void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara) {
    BtlChangeReq *req;
#ifdef PORT
    extern s32 Port_ChangeAskedTwice(s32, s32, s32);
    if (Port_ChangeAskedTwice(player, chara, costume)) { /* round 193: the same one is waiting already */
        return;
    }
#endif
    req = BtlChange_Alloc();
#ifdef PORT
    if (player >= 0 && player < 12) { extern s32 BtlChar_FrameMod(s32); sPortChangeReq[player] = BtlChar_FrameMod(0x7fffffff); }
    Port_StrandAsk(player);
#endif

    if (req != NULL) {
        req->player = player;
        req->chara = chara;
        req->costume = costume;
        req->variant = variant;
        req->animChara = animChara;
        req->unk18 = unk18;
        req->voiceChara = voiceChara;
        req->kind = BTL_CHANGE_KIND_CHARA;
        req->slot = 0;
    }
}

/* Queues the load of an extra object for a player. */
static void request_object(s32 player, s32 id, s32 costume, s32 variant, s32 slot, s32 nativeObject) {
    BtlChangeReq *req = BtlChange_Alloc();
#ifdef PORT
    Port_StrandAsk(player);
#endif

    if (req != NULL) {
        req->player = player;
        req->kind = BTL_CHANGE_KIND_OBJECT;
        req->id = id;
        req->costume = costume;
        req->variant = variant;
        req->animChara = nativeObject;
        req->unk18 = -1;
        req->voiceChara = -1;
        req->slot = slot;
    }
}

void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot) {
    request_object(player, id, costume, variant, slot, -1);
}

#ifdef PORT
/* The original super table reserves 0x100..0x12B for native props.
 * A smaller value can name a fighter, and keeps roster resolution. */
void Port_ChangeRequestTechniqueObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot,
                                      s32 shortChocolate) {
    s32 nativeObject = (id >= 0x100 && id < 0x12C) ? 1 : -1;
    if (shortChocolate) {
        nativeObject = 2;
    }
    request_object(player, id, costume, variant, slot, nativeObject);
}
#endif

/* The loader has picked up the active request. */
void BtlChange_SetTaken(void) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur != NULL) {
        q->state = BTL_CHANGE_TAKEN;
    }
}

/* The files of the active request are in memory. */
void BtlChange_SetLoaded(void) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur != NULL) {
        q->state = BTL_CHANGE_LOADED;
        q->loaded = 1;
    }
}

/* Tells a player whether the files of its own active request are in memory. */
s32 BtlChange_IsLoadedFor(s32 player) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur == NULL || q->state == BTL_CHANGE_DONE) {
        return 0;
    }
    if (q->cur->player != player) {
        return 0;
    }
    return q->loaded;
}

/* Tells whether the files of the active request are in memory. */
s32 BtlChange_IsLoaded(void) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur != NULL) {
        return q->loaded;
    }
    return 0;
}

/* Returns the time-stop word: non-zero while a change request is active. */
s32 BtlChars_IsTimeStopped(void) {
    return gBtlChars->change.timeStop;
}

#ifdef PORT
/* Round 193: that word stood for everybody, which with two fighters is the two of the scene. With more, a partner's
   rush whose rival's clothes tear (or that brings somebody in) left all the others without their controls until its
   animation was over. The time stops for the scene's own fighters only (ai_change_strand.h). Online, in replays and
   in Story it stops for all, as before. */
extern int Port_Setting(const char *, int), BattleReplay_IsActive(void), Port_StoryActive(void), Port_FormFreezeWants(int, int);
extern s32 gPortTarget[];
extern s32 Port_SequencePartner(s32 i);
extern int Port_FusionPresentationPartner(int); /* (the one who is being fused has no fight of his own) */
s32 Port_TimeGoesOn(void) {
    BtlChangeQueue *q = &gBtlChars->change;

    return q->timeStop != 0 && q->cur != NULL && (u32)q->cur->player < (u32)BtlChar_GetCount() && BtlChar_GetCount() > 2 &&
           Port_Setting("bystanders_go_on", 1) && !Port_NetActive() && !BattleReplay_IsActive() && !Port_StoryActive();
}
s32 Port_TimeStoppedAt(s32 i) {
    s32 owner, act, now;

    if (!gBtlChars->change.timeStop) {
        return 0;
    }
    if (!Port_TimeGoesOn() || (u32)i >= (u32)BtlChar_GetCount()) {
        return 1;
    }
    owner = gBtlChars->change.cur->player;
    act = BtlAct_GetCurrent(BtlChar_Get(owner));
    now = BtlAct_GetCurrent(BtlChar_Get(i));
    return ai_change_stops(act, i == owner || Port_SequencePartner(owner) == i || gPortTarget[owner] == i || Port_FusionPresentationPartner(i),
                           (now >= 0xEC && now <= 0xF8) || Port_ChangePending(i), Port_FormFreezeWants(i, owner));
}
/* (every fighter's first word is its place in the roster) */
s32 Port_TimeStoppedFor(const void *chr) {
    return Port_TimeStoppedAt(*(const s32 *)chr);
}
/* 1 while this fighter's own change waits behind another's, whose scene the others go on through. */
s32 Port_ChangeWaits(s32 i) {
    return Port_TimeGoesOn() && gBtlChars->change.cur->player != i && Port_ChangePending(i);
}
/* A form changed by somebody outside a technique's scene would have to wait for it to end, held in his own change. */
s32 Port_ChangeSceneBusy(s32 i) {
    s32 act;

    if (!Port_TimeGoesOn() || gBtlChars->change.cur->player == i) {
        return 0;
    }
    act = BtlAct_GetCurrent(BtlChar_Get(gBtlChars->change.cur->player));
    return act >= 0x104 && act <= 0x13F;
}
/* 1 when the same model of this fighter is in the queue already, behind another's change. */
static s32 same_model(const BtlChangeReq *r, s32 player, s32 chara, s32 costume) {
    return r->player == player && r->kind == BTL_CHANGE_KIND_CHARA && r->chara == chara && r->costume == costume;
}
s32 Port_ChangeAskedTwice(s32 player, s32 chara, s32 costume) {
    BtlChangeQueue *q = &gBtlChars->change;
    s32 i;

    if (!Port_ChangeWaits(player)) {
        return 0;
    }
    for (i = q->read; i != q->write; i = (i + 1) % BTL_CHANGE_RING) {
        if (same_model(&q->req[i], player, chara, costume)) {
            return 1;
        }
    }
    for (i = 0; i < sPortChangeMoreCount; i++) {
        if (same_model(&sPortChangeMore[i], player, chara, costume)) {
            return 1;
        }
    }
    return 0;
}
/* One line in the log for each scene the others went on through; BT3_BYSTANDER_LOG=1: each of them, too. */
static void Port_BystanderTick(void) {
    static s32 owner = -1, act, frames, most;
    extern char *getenv(const char *);
    s32 i, n = 0;

    if (!Port_TimeGoesOn()) {
        if (owner >= 0 && frames >= 10 && most > 0) {
            fprintf(stderr, "bt3: scene: actor%d's change (action 0x%X) took %d frames, %d others went on\n", (int)owner, (unsigned)act, (int)frames, (int)most);
        }
        owner = -1;
        return;
    }
    if (owner != gBtlChars->change.cur->player) {
        owner = gBtlChars->change.cur->player;
        act = BtlAct_GetCurrent(BtlChar_Get(owner));
        frames = most = 0;
    }
    frames++;
    for (i = 0; i < BtlChar_GetCount(); i++) {
        s32 stopped = Port_TimeStoppedAt(i);

        n += !stopped;
        if (frames % 15 == 0 && getenv("BT3_BYSTANDER_LOG") != NULL) {
            fprintf(stderr, "bt3: bystander: actor%d stopped %d frozen %d action 0x%X (owner %d action 0x%X frame %d)\n", (int)i, (int)stopped,
                    (int)BtlChar_IsFrozen(BtlChar_Get(i)), (unsigned)BtlAct_GetCurrent(BtlChar_Get(i)), (int)owner,
                    (unsigned)BtlAct_GetCurrent(BtlChar_Get(owner)), (int)frames);
        }
    }
    if (n > most) {
        most = n;
    }
}
#endif

/* Returns the player that owns the active request, or -1. */
s32 BtlChange_GetPlayer(void) {
    BtlChangeReq *cur = gBtlChars->change.cur;

    if (cur != NULL) {
        return cur->player;
    }
    return -1;
}

/* The owning fighter is ready for the new model to be swapped in. */
void BtlChange_SetReady(s32 player) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur != NULL && q->cur->player == player && q->state != BTL_CHANGE_DONE) {
        q->state = BTL_CHANGE_READY;
    }
}

/* The owning fighter has finished with the request; BtlChange_Update retires it. */
void BtlChange_SetDone(s32 player) {
    BtlChangeQueue *q = &gBtlChars->change;

    if (q->cur != NULL && q->cur->player == player) {
        q->state = BTL_CHANGE_DONE;
    }
}
