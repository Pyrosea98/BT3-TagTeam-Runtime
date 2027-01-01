/*
 * Headless stand-ins: sound, the GS, pads, movies. Everything here does nothing and reports "idle / done", which
 * is what the first milestone (the fight simulation without picture or sound) needs. Each group gets a real
 * implementation later and then moves to its own file. Arguments are ignored (the callers clean the stack).
 */
#include <stdint.h>
#include "port_host.h"
#include <stdio.h>
#include <string.h>
#ifdef _WIN32
#include <windows.h>
#include <mmsystem.h>
#endif
#include <stdlib.h>
#include <time.h>
#include <time.h>
#include "port_addr.h"
#include "port_fighters.h"
extern void Port_StateTouch(void *p, unsigned long n); /* gs/state.c */

/* ---- second processor (IOP): heap and remote calls ---- */
int sceSifInitIopHeap() { return 0; }
extern void *Port_LowAlloc(size_t size); /* plat_mem.c: the game keeps these addresses in 4 bytes */
extern void Port_LowFree(void *addr);
void *sceSifAllocIopHeap(int size) { return Port_LowAlloc((size_t)size); } /* "IOP memory": ordinary memory */
int sceSifFreeIopHeap(void *addr) { Port_LowFree(addr); return 0; }
int sceSifQueryTotalFreeMemSize() { return 0x100000; }
int sceSifQueryMaxFreeMemSize() { return 0x100000; }
/* The bind is answered at once: sceSifClientData.serve (offset 0x24) becomes non-NULL. */
int sceSifBindRpc(void *client, int id, int mode) { (void)id; (void)mode; *(uint32_t *)((uint8_t *)client + 0x24) = Port_Addr(client); /* a 4-byte pointer field of the game */ return 0; }
int func_002B4AF0() { return 0; }      /* sceSifCheckStatRpc: never busy */
/* sceSifCallRpc, sceSifSetDma, sceSdRemote: the sound effects, port/src/gs/snd_se.c */
int sceSifDmaStat() { return -1; }     /* transfer finished */

/* ---- sound driver ---- */
int sceSdRemoteInit() { return 0; }
int func_00296B48() { return 0; }      /* sceSdRemoteCallbackInit */

/* ---- CRI ADXT stream players ---- */
/* ---- CRI ADXT (streamed music and voices): port/src/gs/snd_adx.c ---- */

/* ---- GS ---- */
static int (*sVsyncHandler)(int);
void sceGsResetGraph() {}
void sceGsResetPath() {}
/* Reading pixels back from the GS (the screen cross-fade of the fight's scenes reads the frame being shown: stg_b.c).
   SetDef says what: the place in GS memory (in 64-pixel units), the size; Exec delivers it, 3 bytes a pixel. */
static int sStoreBp, sStoreW, sStoreH;
int sceGsSetDefStoreImage(void *si, int sbp, int sbw, int spsm, int x, int y, int w, int h) {
    (void)si; (void)sbw; (void)spsm; (void)x; (void)y;
    sStoreBp = sbp & 0xFFFF;
    sStoreW = w & 0xFFFF;
    sStoreH = h & 0xFFFF;
    return 0;
}
int sceGsExecStoreImage(void *si, void *dst) {
    extern void Gs_StoreImage(unsigned bp, unsigned w, unsigned h, unsigned char *rgb); /* gs/gs_core.c */
    (void)si;
    Gs_StoreImage((unsigned)sStoreBp, (unsigned)sStoreW, (unsigned)sStoreH, (unsigned char *)dst);
    return 0;
}
int sceGsSyncPath() { return 0; }
void *sceGsSyncVCallback(int (*handler)(int)) { void *old = (void *)sVsyncHandler; sVsyncHandler = handler; return old; }
/* One vertical blank: runs the game's VBlank handler, as the interrupt would. */
extern void Port_Trace(unsigned vblanks);
unsigned gPortVBlanks; /* vertical blanks since start: the headless build's clock */
/* With a window, a vertical blank is also the clock: one every 1/59.94 s. The game waits for one per frame in
   the menus (60 frames per second) and two in a battle (30), as on the console. Headless runs do not wait. */
extern int GsGpu_Enabled(void);
/* Round 27aq: where the game's own part of a slow frame went (gs_core.c prints it): 0 file reads, 1 the CPU tactics
   tick, 2 the CPU input overlays, 3 Raichi's ghosts. */
PORT_HOST unsigned long long gPortProfNs[4];
PORT_HOST unsigned gPortProfN[4];
PORT_HOST unsigned long long gPortIoBytes, gPortIoBigNs;
PORT_HOST char gPortIoBig[96];
void Port_ProfAdd(int slot, unsigned long long ns) { if (slot >= 0 && slot < 4) { gPortProfNs[slot] += ns; gPortProfN[slot]++; } }
PORT_HOST unsigned long long gPortSleptNs = 0; /* time spent waiting here (the renderer's frame timing subtracts it) */

static unsigned long long now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (unsigned long long)ts.tv_sec * 1000000000ull + (unsigned long long)ts.tv_nsec;
}
unsigned long long Port_NowNs(void) { return now_ns(); }

/* (real time, not game state: PORT_HOST) */
PORT_HOST static unsigned long long sPacePrev = 0, sPaceMin = ~0ull, sPaceMax = 0;
PORT_HOST static unsigned sPaceCount = 0, sPaceOff = 0, sPaceLate = 0, sPaceReset = 0;

/* Online play (gs/net.c): this copy runs ahead of the other one; the coming blanks are to come this much later
   in all (the grid moves, once). */
PORT_HOST unsigned gPortPaceShiftNs = 0;
/* Vertical blanks the game has really gone through (not the ones run again after a rollback): host data. */
PORT_HOST unsigned gPortLiveBlanks = 0;

PORT_HOST static unsigned long long sPaceNext = 0; /* when the coming vertical blank is due */
#define next sPaceNext
/* How long until the coming vertical blank, in microseconds (0: it is due or past, or there is no grid yet). For
   what wants to do something before it without making it late (gs/gs_draw.c: in-between pictures). */
int Port_VBlankUsLeft(void) {
    unsigned long long t = now_ns();
    return sPaceNext > t && sPaceNext - t < 100000000ull ? (int)((sPaceNext - t) / 1000ull) : 0;
}

/* How far behind its grid the game is, in microseconds: the coming vertical blank was due that long ago (0: it
   is not due yet, or there is no grid). For gs/gs_draw.c, which leaves pictures out when the machine is behind. */
int Port_PaceBehindUs(void) {
    unsigned long long t = now_ns();
    return sPaceNext != 0 && t > sPaceNext && t - sPaceNext < 100000000ull ? (int)((t - sPaceNext) / 1000ull) : 0;
}

/* The game's pace, 1000 = its own. Online it is the match's and nothing else (gs/net.c: 1000 or 1200, the same on
   both copies); otherwise the player's own "Game speed" of the Cheats tab (setting game_speed, percent, 50..200),
   which an online match never reads. Like the match's speed it is the vertical blanks' pace and the pitch of what
   is heard: every step of the game is computed as always. (PORT_HOST: not the game's state.) */
extern int Port_NetSpeedMilli(void);
extern int Port_NetSession(void);
extern int Port_NetActive(void);
extern int Port_Setting(const char *name, int def); /* plat_settings.c */
extern void Port_SettingSave(const char *name, int value);
PORT_HOST static int sSpeedPercent = -1;
int Port_GameSpeed(void) {
    if (sSpeedPercent < 0) {
        int v = Port_Setting("game_speed", 100);
        sSpeedPercent = v < 50 ? 50 : v > 200 ? 200 : v;
    }
    return sSpeedPercent;
}
void Port_GameSpeedSet(int percent) {
    percent = percent < 50 ? 50 : percent > 200 ? 200 : percent;
    if (percent != Port_GameSpeed()) {
        sSpeedPercent = percent;
        Port_SettingSave("game_speed", percent);
    }
}
int Port_SpeedMilli(void) {
    return Port_NetSession() || Port_NetActive() ? Port_NetSpeedMilli() : Port_GameSpeed() * 10;
}
/* BT3_LAG_LOG=1: when things happen in a tick, in microseconds since the start: V a vertical blank (after its wait),
   R a pad read, E the window's events taken (which is when a controller's state is renewed), S a picture handed to
   the window. For measuring how old the input is that the game reads, and how long until its picture is shown. */
void Port_LagMark(int what) {
    PORT_HOST static int on = -1;
    PORT_HOST static unsigned long long first = 0;
    unsigned long long t;
    if (on < 0) {
        on = getenv("BT3_LAG_LOG") != NULL;
    }
    if (!on) {
        return;
    }
    t = now_ns();
    if (first == 0) {
        first = t;
    }
    {
        extern unsigned gGsFrame; /* gs/gs_draw.c: the pictures so far */
        fprintf(stderr, "lag %c %u %u\n", what, (unsigned)((t - first) / 1000ull), gGsFrame);
    }
}

int Port_LateInput(void);

/* A vertical blank's length: 16.68 ms at the game's own pace. */
#define BLANK_NS (16683350ull * 1000ull / (unsigned long long)Port_SpeedMilli())
unsigned long long Port_BlankNs(void) { return BLANK_NS; }

static void vblank_wait(void) {
    struct timespec ts;
    unsigned long long t = now_ns(), after;

    if (gPortPaceShiftNs != 0) {
        if (next != 0) {
            next += gPortPaceShiftNs;
        }
        gPortPaceShiftNs = 0;
    }

    if (next != 0 && t >= next && t - next < 100000000ull) {
        /* Late, but not hopelessly: this blank has passed already, so do not wait, and keep the grid. A fight
           frame waits for two blanks; when its work takes longer than one period (16.7 ms) but less than two, the
           first wait is skipped here and the second one ends on time, so the frame still lasts 33.4 ms. (Starting
           a new grid instead, as this did before, added a full period to every such frame: a machine that needed
           20 ms per frame ran the fight at 27 frames per second and unevenly, though it was within the budget.) */
        after = t;
        next += BLANK_NS;
        sPaceLate++;
    } else if (next > t && next - t < 100000000ull) {
#ifdef _WIN32
        /* Windows' sleep is only good to about a millisecond, and only once the timer resolution has been asked
           for: sleep to within a millisecond and a half of the moment, then give the rest away in small slices. */
        static int asked;
        if (!asked) {
            asked = 1;
            timeBeginPeriod(1);
        }
        if (next - t > 1500000ull) {
            Sleep((DWORD)((next - t - 1500000ull) / 1000000ull));
        }
        while (now_ns() < next) {
            Sleep(0);
        }
#else
        ts.tv_sec = 0;
        ts.tv_nsec = (long)(next - t);
        nanosleep(&ts, NULL);
#endif
        after = now_ns();
        gPortSleptNs += after - t; /* the time really spent waiting (a sleep can return early or late) */
        next += BLANK_NS;
    } else {
        after = t;
        next = t + BLANK_NS; /* the first one, or more than a tenth of a second behind: a new grid from now */
        sPaceReset++;
    }
    /* BT3_GS_VERBOSE: once a second, how evenly the vertical blanks came (they should be 16.68 ms apart) */
    if (sPacePrev != 0) {
        unsigned long long d = after - sPacePrev;
        if (d < sPaceMin) { sPaceMin = d; }
        if (d > sPaceMax) { sPaceMax = d; }
        if (d > 18000000ull || d < 15400000ull) { sPaceOff++; }
    }
    sPacePrev = after;
    if (++sPaceCount == 60) {
        if (getenv("BT3_GS_VERBOSE") != NULL) {
            /* (whole numbers: this file is built with the game's software float, which has no 64-bit conversions) */
            fprintf(stderr, "pace: 60 vertical blanks: %u.%02u to %u.%02u ms apart, %u reached late (not waited for), %u new grids\n",
                    (unsigned)(sPaceMin / 1000000ull), (unsigned)(sPaceMin / 10000ull % 100), (unsigned)(sPaceMax / 1000000ull),
                    (unsigned)(sPaceMax / 10000ull % 100), sPaceLate, sPaceReset);
        }
        sPaceCount = sPaceOff = sPaceLate = sPaceReset = 0;
        sPaceMin = ~0ull;
        sPaceMax = 0;
    }
}

#undef next
static unsigned char sPadLast[4][18]; /* (defined with the pads below) */

/* ---- "Low input lag" (setting late_input, F1 > Video; BT3_LATE_INPUT=0/1) ------------------------------------
 * The game reads the pads, computes the tick, and THEN waits for its vertical blanks (two in a fight) before the
 * picture is shown: what is seen is 33 ms old in a fight although computing and drawing it took a few (measured
 * with BT3_LAG_LOG: 1 ms and 2 ms on a fast machine). With this on, a blank the game asks for is not waited for
 * there but owed, and waited for when the game next reads the pads: the tick's length is the same, the pads are
 * read at its end instead of its start, and the picture follows the read by the time the work takes.
 * Nothing of the game's state changes: the same reads, the same blanks, in the same order (a recording replays
 * the same). Not in an online session and not with in-between pictures, which keep the original order.
 * (PORT_HOST: real time, not the game's state.) */
PORT_HOST static int sLateOwed = 0, sLateOn = -1;

int Port_LateInput(void) {
    if (sLateOn < 0) {
        sLateOn = getenv("BT3_LATE_INPUT") != NULL ? atoi(getenv("BT3_LATE_INPUT")) != 0 : Port_Setting("late_input", 0) != 0;
    }
    return sLateOn;
}

void Port_LateInputSet(int on) {
    extern void Port_SettingSave(const char *name, int value);
    sLateOn = on != 0;
    Port_SettingSave("late_input", sLateOn);
}

/* The blanks owed are waited for now: called before the first pad is read. */
static void late_wait(void) {
    extern void PortInput_Fresh(void); /* gs/gs_input.c */
    if (sLateOwed == 0) {
        return;
    }
    while (sLateOwed > 0) {
        sLateOwed--;
        vblank_wait();
    }
    Port_LagMark('L');
    if (GsGpu_Enabled()) {
        PortInput_Fresh(); /* the controllers and keys as they are now, not as they were when the last picture was shown */
    }
}
void Port_VBlank(void) {
    { extern void Port_HangBeat(int); Port_HangBeat(0); } /* round 43: plat_crash.c, the hang watch */
    Port_LagMark('W'); /* (the game has come to wait for a blank) */
    {
        extern void Port_SessionPoll(void); /* gs/state.c: the state at the first blank is kept; an online session
                                               begins or ends here */
        Port_SessionPoll();
    }
    {
        extern void Port_LobbyAuto(void); /* gs/net.c: BT3_LOBBY, the room-code lobby without its window (tests) */
        Port_LobbyAuto();
    }
    /* BT3_PACED=1: real-time pacing without a window too (sound tests) */
    {
        extern int Port_NetSession(void), Port_NetWarp(void); /* gs/net.c */
        extern int gPortResim;                                /* gs/state.c: no picture, no sound */
        int warp = Port_NetWarp();
        extern int Port_NetResim(void); /* blanks being run again after a rollback: not shown, not timed either */
        int again = Port_NetResim();
        static int sTurboOn = 0;
        static unsigned sTurboN = 0;
        if (Port_NetSession() || again) {
            gPortResim = warp || again; /* an online session's start-up up to the versus menu is not shown and not timed */
        } else {
            /* Round 96: turbo auto battles. A fight of the auto battles shows 1 blank in N and waits for none: the
               others run like the online rollback's re-run blanks (gPortResim: the same logic, no picture, no sound),
               so the result is the one the fight would have had at normal speed. Setting auto_battles_turbo (0 off,
               2..64), only in a fight of the auto battles. */
            extern int Port_AutoBattleRunning(void), BtlSeq_GetState(void), Port_BtlSeqLive(void);
            int tf = Port_Setting("auto_battles_turbo", 0);
            if (tf > 64) tf = 64;
            int bs = BtlSeq_GetState(); /* Round 99: the stage fly-over, the talk, the finish and the winner scene too */
            if (tf >= 2 && (Port_AutoBattleRunning() || getenv("BT3_TOWER_CPU") != NULL) && Port_BtlSeqLive() && bs >= 0 && bs <= 5) {
                gPortResim = (++sTurboN % (unsigned)tf) != 0;
                if (!sTurboOn) fprintf(stderr, "bt3: turbo: the fight runs %dx, showing 1 picture in %d\n", tf, tf);
                sTurboOn = 1;
            } else if (sTurboOn) {
                gPortResim = 0;
                sTurboOn = 0;
            }
        }
        warp = warp || sTurboOn; /* (turbo: never timed) */
        {
            /* gs/gs_draw.c: the pictures of the tick that follow its first (in-between pictures and the real one):
               those due before this blank now, those due at it after the wait */
            extern void GsGpu_InterpPump(int ahead_ms, int all);
            extern int gsInterp; /* gs/gs_draw.c: in-between pictures (their timing counts from the blanks) */
            int timed = (GsGpu_Enabled() || getenv("BT3_PACED") != NULL) && getenv("BT3_UNCAPPED") == NULL && !warp && !again;
            /* (not while blanks are run again after a rollback or run ahead for an online session: those are
               not shown and not timed, and waiting for a picture here would slow the catching up) */
            if (timed && Port_LateInput() && !Port_NetSession() && gsInterp <= 0 && sLateOwed < 2) {
                /* "Low input lag": the wait is owed and made before the next pad read instead (scePad2Read), so
                   that the tick is computed and shown right after its input was read, not a tick's wait later.
                   At most two blanks are owed (a fight's tick has two); where the game reads no pad (loading)
                   the blanks are waited for here as always. */
                sLateOwed++;
            } else {
            if (GsGpu_Enabled() && !warp && !again) {
                GsGpu_InterpPump(-1, 0); /* (-1: what can be finished before the blank) */
            }
            if (timed) {
                vblank_wait();
            }
            }
            if (GsGpu_Enabled() && !warp && !again) {
                GsGpu_InterpPump(6, 0);
            }
        }
    }
    {
        extern void PortA11y_GameTick(void); /* a11y_game.c: what the screen reader says (off without its library) */
        PortA11y_GameTick();
    }
    {
        extern void PortPanels_GameTick(void); /* fight_panels.c: what the side bars show of a fight */
        { static int enabled=-1;static unsigned samples;static uint64_t total,peak;
          extern uint64_t SDL_GetTicksNS(void);uint64_t start=0,elapsed;
          if(enabled<0)enabled=getenv("BT3_HUD_PROFILE")!=NULL;
          if(enabled)start=SDL_GetTicksNS();
          PortPanels_GameTick();
          if(enabled){elapsed=SDL_GetTicksNS()-start;total+=elapsed;if(elapsed>peak)peak=elapsed;
           if(++samples==240){fprintf(stderr,"bt3: hud-profile snapshot avg_us=%llu peak_us=%llu samples=%u (CPU only)\n",(unsigned long long)(total/samples/1000),(unsigned long long)(peak/1000),samples);samples=0;total=peak=0;}}
        }
    }
    {   /* BT3_PAD_TABLE=<file>: what each pad read during the blank that ends here, 36 bytes per blank (the input
           of a session by blank and by pad: gs/net.c plays one player's column of it for its tests) */
        PORT_HOST static FILE *table = NULL;
        PORT_HOST static int tried = 0;
        if (!tried) {
            tried = 1;
            table = getenv("BT3_PAD_TABLE") != NULL ? fopen(getenv("BT3_PAD_TABLE"), "wb") : NULL;
        }
        if (table != NULL) {
            fwrite(sPadLast, 1, sizeof(sPadLast), table);
            fflush(table);
        }
    }
    Port_LagMark('V');
    gPortVBlanks++;
    {
        extern int gPortResim;
        if (!gPortResim) {
            gPortLiveBlanks++; /* (the meter: the game's speed is this per second, of 60) */
        }
    }
    {
        extern void Port_NetBeginTick(unsigned tick); /* gs/net.c: online play */
        Port_NetBeginTick(gPortVBlanks);
    }
    {
        extern void Port_SyncTest(unsigned vblank); /* gs/state.c: BT3_SYNCTEST */
        extern void Port_AdxTick(void);             /* plat_sndstate.c */
        Port_AdxTick();
        Port_SyncTest(gPortVBlanks);
    }
    Port_Trace(gPortVBlanks);
    if (sVsyncHandler != NULL) {
        sVsyncHandler(0);
    }
}
int sceGsSyncV() { Port_VBlank(); return 0; }

/* ---- pads ---- */
int sceDbcInit() { return 1; }
int scePad2Init() { return 1; }
static int sPadSockets;
int scePad2CreateSocket() { return sPadSockets++; }
int scePad2GetState() { return 1; }            /* connected and ready */
/* A DualShock 2's button profile: every digital button, both sticks, every pressure-sensitive button. */
int scePad2GetButtonProfile(int socket, unsigned char *profile) {
    (void)socket;
    profile[0] = 0xFF; profile[1] = 0xFF; profile[2] = 0xFF; profile[3] = 0x03;
    return 4;
}
/* With a window: keyboard and gamepads (port/src/gs/gs_input.c). Headless: nobody touches the pad. Buttons are
   active-low; the sticks rest at 0x80. */
extern int Port_PadRead(int socket, unsigned char *data);

/* Recording and playing back a whole session's controller input:
       BT3_PAD_REC=<file>    every pad read of this run is appended to the file (18 bytes per read, both ports)
       BT3_PAD_PLAY=<file>   the reads are answered from the file instead; after its end the pads are idle
   The game reads the pads a fixed number of times per vertical blank and everything else is deterministic, so a
   recording made from the title screen replays the same menus and the same fight, with or without a window
   (given the same save folder to start from). For reproducing what a player saw. */
PORT_HOST static FILE *sPadRec = NULL, *sPadPlay = NULL; /* (the position in the playback file IS restored: Port_PadPlaySeek) */
PORT_HOST static int sPadFilesTried = 0;

/* Where the playback of a pad recording stands, and going back there (the state save / restore test re-runs
   frames: they have to get the same input again). */
long Port_PadPlayPos(void) { return sPadPlay != NULL ? ftell(sPadPlay) : -1; }
/* (a position of -1 was taken before the file was open: its start) */
void Port_PadPlaySeek(long pos) { if (sPadPlay != NULL) { fseek(sPadPlay, pos >= 0 ? pos : 0, SEEK_SET); } }

/* The pads as the game last read them (for BT3_PAD_TABLE, below). */
static unsigned char sPadLast[4][18] = {{0xFF, 0xFF, 0x80, 0x80, 0x80, 0x80}, {0xFF, 0xFF, 0x80, 0x80, 0x80, 0x80},
                                        {0xFF, 0xFF, 0x80, 0x80, 0x80, 0x80}, {0xFF, 0xFF, 0x80, 0x80, 0x80, 0x80}};
static int pad_read(int socket, unsigned char *data);

/* plat_story.c: is cross held on the first pad (the buttons are 0 when held; cross is bit 6 of the second byte) */
int Port_PadCross(void) { return (sPadLast[0][1] & 0x40) == 0; }

int scePad2Read(int socket, unsigned char *data) {
    extern int Port_NetActive(void);                       /* gs/net.c: online play */
    extern void Port_NetInput(int player, unsigned char *data);
    int n;

    if (socket == 0) {
        late_wait();
        Port_LagMark('R');
    }
    if (Port_NetActive()) {
        Port_NetInput(socket, data); /* both pads come from the exchange with the other player */
        n = 18;
    } else {
        extern void Port_ModesPad(int socket); /* plat_modes.c */
        n = pad_read(socket, data);
        Port_ModesPad(socket); /* (counts the reads: the main menu's hint of the extra modes goes when the reads are not the menu's) */
    }
    if (socket >= 0 && socket < 4) {
        memcpy(sPadLast[socket], data, 18);
    }
    return n;
}

/* (the tests, round 207) BT3_PAD_TEST=<controller 1..4>[,<r3>]: that controller charges and asks for the ultimate
   (L2, then down and Triangle) again and again; with a second number it also taps R3 after it. */
static int pad_test(int socket, unsigned char *data) {
    static int at = -2, r3, t;
    int i, k;

    if (at == -2) {
        const char *e = getenv("BT3_PAD_TEST");
        at = e != NULL ? atoi(e) - 1 : -1;
        r3 = e != NULL && strchr(e, ',') != NULL;
    }
    if (at < 0 || socket != at) { return 0; }
    k = t++ % 120;
    data[0] = data[1] = 0xFF;
    for (i = 2; i < 6; i++) { data[i] = 0x80; }
    for (i = 6; i < 18; i++) { data[i] = 0; }
    if (k < 50) { data[1] &= ~0x01; }
    if (k >= 38 && k < 50) { data[0] &= ~0x40; }
    if (k >= 42 && k < 48) { data[1] &= ~0x10; }
    if (r3 && k >= 60 && k % 20 < 3) { data[0] &= ~0x04; }
    return 1;
}

static int pad_read(int socket, unsigned char *data) {
    int i;

    if (pad_test(socket, data)) { return 18; }

    if (!sPadFilesTried) {
        sPadFilesTried = 1;
        if (getenv("BT3_PAD_PLAY") != NULL) {
            sPadPlay = fopen(getenv("BT3_PAD_PLAY"), "rb");
        } else if (getenv("BT3_PAD_REC") != NULL) {
            sPadRec = fopen(getenv("BT3_PAD_REC"), "wb");
        }
    }
    if (sPadPlay != NULL) {
        /* After the recording's end the pads are idle (below), for the rest of the run: the keyboard and the
           controllers are not read. (They used to be, from the end on: two runs of one recording then differed
           by whatever a controller happened to report, which looked like the game not repeating itself.) The
           file stays open: a state restored to before the end reads the recording's last part again. */
        PORT_HOST static int said = 0;
        Port_StateTouch(data, 18);
        if (fread(data, 1, 18, sPadPlay) == 18) {
            return 18;
        }
        if (!said) {
            said = 1;
            fprintf(stderr, "bt3: the recorded input has ended\n");
        }
    } else if (Port_PadRead(socket, data)) {
        if (sPadRec != NULL) {
            fwrite(data, 1, 18, sPadRec);
            fflush(sPadRec);
        }
        return 18;
    }
    data[0] = 0xFF; data[1] = 0xFF;
    for (i = 2; i < 6; i++) { data[i] = 0x80; }
    for (i = 6; i < 18; i++) { data[i] = 0; }
    if (sPadRec != NULL) {
        fwrite(data, 1, 18, sPadRec);
        fflush(sPadRec);
    }
    return 18;
}
int sceVibGetProfile() { return 0; }
/* The game's motor command for a port, sent every frame (Pad_SendActuator, src/sys/pad.c): two bytes, bit 0 = the
   small motor, bits 1..7 = the large motor's power. To the player's controller (gs/gs_input.c). Only read here:
   nothing of it goes back into the game. */
int sceVibSetActParam(int socket, int profileSize, unsigned char *profile, int dataSize, unsigned char *data) {
    extern void Port_PadVibrate(int socket, int small, int large);
    (void)profileSize; (void)profile;
    if (dataSize >= 1 && data != NULL) {
        Port_PadVibrate(socket, data[0] & 1, data[0] >> 1);
    }
    return 0;
}

/* ---- MPEG movies: port/src/plat_movie.c ---- */

/* ---- widescreen ----
   The picture's shape, as width over height times 1000 (1333 = 4:3, the console's). Wider shapes keep the height
   of view and add to the sides:
       BT3_ASPECT=21:9 (or 16:9, 32:9, ...)    the shape asked for
       BT3_WIDE=1                               16:9          (BT3_WIDE=0: 4:3 whatever else is said)
       BT3_WINDOW=3440x1440                     a window wider than 3:2 asks for its own shape
   The game's projection, culling and effect proportions take Port_WideFactor() (src/battle/btl_cam.c, stg_a.c,
   eft_*.c, all #ifdef PORT); the renderer keeps 2D art in proportion and shows the picture at this shape
   (port/src/gs/gs_gpu.c). */
/* (PORT_HOST: the player's setting, not the game's state. Without it the shape was saved and put back with the
   game: a session starts by going back to the state of the program's first moments, so a shape chosen in the
   settings window during the run went back to what it was at start, 4:3 on a first run. Reported as "joining a
   match resets the screen to 4:3".) */
PORT_HOST static int sAspectMilli = -1;
extern int Port_Setting(const char *name, int def); /* plat_settings.c */
int Port_AspectMilli(void) {
    if (sAspectMilli < 0) {
        int a = 0, b = 0, w = 0, h = 0;
        sAspectMilli = Port_Setting("aspect_milli", 1333); /* the saved choice; the variables below win */
        if (getenv("BT3_WIDE") != NULL && atoi(getenv("BT3_WIDE")) == 0) {
            sAspectMilli = 1333; /* 4:3 */
        } else if (getenv("BT3_ASPECT") != NULL && sscanf(getenv("BT3_ASPECT"), "%d:%d", &a, &b) == 2 && a > 0 && b > 0) {
            sAspectMilli = a * 1000 / b;
        } else if (getenv("BT3_WIDE") != NULL) {
            sAspectMilli = 1778;
        } else if (getenv("BT3_WINDOW") != NULL && sscanf(getenv("BT3_WINDOW"), "%dx%d", &w, &h) == 2 && h > 0 && w * 2 > h * 3) {
            sAspectMilli = w * 1000 / h;
        }
        if (sAspectMilli < 1333) { sAspectMilli = 1333; }
        if (sAspectMilli > 4000) { sAspectMilli = 4000; }
    }
    {
        /* BT3_ASPECT_AT=<frame>:<w>:<h> (testing): from that frame on the shape is w:h, as if it had been changed in
           the settings window at that moment (a run without a window can then show a change made during a fight). */
        static int at = -2, to;
        extern unsigned gGsFrame; /* gs_core.c */
        if (at == -2) {
            int f = 0, w = 0, h = 0;
            const char *e = getenv("BT3_ASPECT_AT");
            at = -1;
            if (e != NULL && sscanf(e, "%d:%d:%d", &f, &w, &h) == 3 && w > 0 && h > 0) {
                at = f;
                to = w * 1000 / h;
            }
        }
        if (at >= 0 && (int)gGsFrame >= at) {
            return to < 1333 ? 1333 : to > 4000 ? 4000 : to;
        }
    }
    return sAspectMilli;
}
/* The settings overlay changes the shape while the game runs: the game asks every frame. */
void Port_SetAspectMilli(int milli) {
    sAspectMilli = milli < 1333 ? 1333 : milli > 4000 ? 4000 : milli;
}
/* BT3_THIRD=<character id> (an experiment, src/battle/btl_char_fx_c.c): a third body in a fight. -1 = not asked. */
int Port_ThirdChara(void) {
    static int id = -2;
    if (id == -2) {
        id = getenv("BT3_THIRD") != NULL ? atoi(getenv("BT3_THIRD")) : -1;
        if (id > 160) { id = -1; }
    }
    return id;
}
/* The experiment of a third fighter of its own beside player 2's (src/battle: battle.c, battle_load.c,
   battle_work.c, btl_char_mgr.c). Who it is and whether a fight has it (BT3_THIRD_FIGHTER=<character id>, or the
   settings): plat_fighters.c. Now any number of them (port/include/port_fighters.h): gPortExtraSlot[k] /
   gPortExtraObj[k] are extra fighter k's resource slot and battle object, set by the loader, and gPortExtraObjs
   says how many have an object. */
int gPortExtraSlot[PORT_EXTRA_MAX] = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1}, gPortExtraObj[PORT_EXTRA_MAX] = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};
int gPortExtraObjs;
/* (the experiment's tool) Walks the game's heap and says where its chain of blocks first breaks: the block before
   the break is the one that was written past its end. Called with a label from points of a fight's set-up and
   frame (BT3_HEAPCHK=1); says each fault once. */
typedef struct { uint32_t magic; int32_t used, fromTail; uint32_t align; int32_t size; uint32_t data; int32_t dataSize, unk1C; } PortHeapBlock;
extern uint32_t gHeapStart[], gHeapEnd[]; /* (the game's pointers are 32 bits wide) */
void Port_Dbg2(const char *what, int a, int b) {
    static int count;
    if (getenv("BT3_HEAPCHK") != NULL && count++ < 12) {
        fprintf(stderr, "bt3: dbg: %s %d %d\n", what, a, b);
    }
}
/* Experimental ground-effect trace. Call sites are bounded and opt-in; no heap debugger required. */
void Port_GroundTrace(const char*stage,int a,int b,int c,int d){fprintf(stderr,"bt3: ground-charge %s %d %d %d %d\n",stage,a,b,c,d);}
void Port_Dbg3(const char *what, int a, int b, int c, int d) {
    if (getenv("BT3_HEAPCHK") != NULL) {
        fprintf(stderr, "bt3: dbg: %s: %d %#x %#x %d\n", what, a, b, c, d);
    }
}
/* An arena of the effect scene was asked for more than it holds (src/battle/btl_pool.c): what is written there
   lands in the arena behind it. Always said: it is a fault, not a measurement. */
void Port_PoolFull(int slot, int size, int used) {
    fprintf(stderr, "bt3: EFFECT ARENA %d IS FULL: %d bytes, %d asked for\n", slot, size, used);
}
/* The effect scene asked for more textures in one frame than it has room for (src/battle/eft_ae.c): `what` 0 the
   list, 1 VRAM. The texture is left out for the frame. */
void Port_VramFull(int what, int asked, int room) {
    fprintf(stderr, "bt3: effect textures: more than fit in one frame (%s: %d of %d)\n", what == 0 ? "textures in the list" : "the images end at VRAM block", asked, room);
}
int Port_HeapCheck(const char *where) {
    static int on = -1, said;
    PortHeapBlock *b, *prev = NULL;
    if (on < 0) { on = getenv("BT3_HEAPCHK") != NULL; }
    if (!on || said) { return 1; }
    for (b = (PortHeapBlock *)(uintptr_t)gHeapStart[0]; b != NULL && (uintptr_t)b != gHeapEnd[0]; b = (PortHeapBlock *)((char *)b + b->size)) {
        if (b->magic != ((PortHeapBlock *)(uintptr_t)gHeapStart[0])->magic) { break; }
        if (b->size < 0x20 || (uintptr_t)b + (uintptr_t)b->size > gHeapEnd[0] || *(int32_t *)((char *)b + b->size - 4) != b->size) { break; }
        prev = b;
    }
    if ((uintptr_t)b == gHeapEnd[0] || b == NULL) { return 1; }
    said = 1;
    fprintf(stderr, "bt3: HEAP BROKEN at \"%s\": the block at %p is not a block", where, (void *)b);
    if (prev != NULL) {
        fprintf(stderr, "; the one before it: data %#x, %d bytes asked (block %d), used %d\n", prev->data, prev->dataSize, prev->size, prev->used);
    } else {
        fprintf(stderr, " (the first)\n");
    }
    return 0;
}
int Port_TestHp(int i) { /* BT3_TEST_HP=<a>,<b>,<c>: starting health of fighters 0..2 (0 = as it is) */
    const char *p = getenv("BT3_TEST_HP");
    int v = 0;
    for (; p != NULL && i >= 0; i--) {
        v = atoi(p);
        p = strchr(p, ',');
        p = p != NULL ? p + 1 : NULL;
        if (p == NULL && i > 0) { v = 0; }
    }
    return v;
}
/* (the experiment's tool) How much of the game's heap is free, and the largest free block (what one allocation can
   still get). The loader asks before it reads a fighter's new files into the heap; BT3_HEAPCHK prints it. */
int Port_HeapFree(int *largest) {
    PortHeapBlock *b;
    int h, total = 0, big = 0;
    for (h = 0; h < 2; h++) {
        if (gHeapStart[h] == 0) { continue; }
        for (b = (PortHeapBlock *)(uintptr_t)gHeapStart[h]; (uintptr_t)b != gHeapEnd[h]; b = (PortHeapBlock *)((char *)b + b->size)) {
            if (b->magic != ((PortHeapBlock *)(uintptr_t)gHeapStart[h])->magic || b->size < 0x20) { break; }
            if (!b->used) {
                total += b->size;
                if (b->size > big) { big = b->size; }
            }
        }
    }
    if (largest != NULL) { *largest = big; }
    return total;
}
/* (the experiment's tool) BT3_THIRD_TRANSFORM=<frame>[,<frame>...]: the third fighter is made to transform at each
   of these frames of the fight (src/battle/btl_act_j.c: at the first moment from then on at which the game would
   take the button for it), without its cost. For showing a model change in a run without a window.
   Port_ThirdTransformDue: 1 while a frame of the list has come and its transformation has not been started;
   Port_ThirdTransformTaken: it has. */
static int third_transform_next(int take) {
    static const char *p;
    static int at = -2;
    int was = at;
    if (at == -2 || take) {
        if (at == -2) { p = getenv("BT3_THIRD_TRANSFORM"); }
        at = p != NULL && *p != 0 ? atoi(p) : -1;
        if (p != NULL) {
            p = strchr(p, ',');
            p = p != NULL ? p + 1 : NULL;
        }
        if (was == -2) { was = at; }
    }
    return take ? was : at;
}
int Port_ThirdTransformDue(int frame) {
    int at = third_transform_next(0);
    return at >= 0 && frame >= at;
}
void Port_ThirdTransformTaken(int frame, int index, int chara) {
    extern unsigned gGsFrame; /* gs_core.c (the number BT3_SHOT_FROM / BT3_SHOT_TO go by) */
    third_transform_next(1);
    fprintf(stderr, "bt3: the third fighter is made to transform at frame %d (picture %u): transformation %d, into character %d\n", frame, gGsFrame, index, chara);
}
/* (the experiment's tool) BT3_THIRD_DAMAGED=<frame>: src/battle/btl_char_mgr.c, BtlChars_UpdateMain. */
int Port_DamagedWho(void) { const char *e = getenv("BT3_DAMAGED_WHO"); return e ? atoi(e) : 2; }
int Port_ThirdDamagedDue(int frame) {
    static int at = -2;
    extern unsigned gGsFrame;
    if (at == -2) { at = getenv("BT3_THIRD_DAMAGED") != NULL ? atoi(getenv("BT3_THIRD_DAMAGED")) : -1; }
    if (at < 0 || frame < at) { return 0; }
    at = -1;
    fprintf(stderr, "bt3: the third fighter is told it was hit by a finishing technique at frame %d (picture %u)\n", frame, gGsFrame);
    return 1;
}
/* BT3_DEMO_HUD=1 (testing): the attract demo draws the fight HUD instead of its caption (src/battle/hud_a.c). */
int Port_DemoHud(void) {
    static int on = -1;
    if (on < 0) { on = getenv("BT3_DEMO_HUD") != NULL && atoi(getenv("BT3_DEMO_HUD")) != 0; }
    return on;
}
/* BT3_HUD_ROWS=<n> (testing): the row of each fighter past the two sides is drawn n times (src/battle/hud_b.c),
   to see how a full stack of them lies under a side. */
int Port_HudTestRows(void) {
    static int n = -1;
    if (n < 0) {
        n = getenv("BT3_HUD_ROWS") != NULL ? atoi(getenv("BT3_HUD_ROWS")) : 1;
        if (n < 1 || n > 8) { n = 1; }
    }
    return n;
}
int Port_ThirdAi(void) {
    return !(getenv("BT3_THIRD_AI") != NULL && atoi(getenv("BT3_THIRD_AI")) == 0);
}
int Port_IsWide(void) {
    return Port_AspectMilli() > 1340;
}
/* The picture's width over the console's 4:3 width (1 = not wide). */
/* In the menus it is 1: their pages are composed for 4:3 (backdrops, scrolling scenery, 2D and 3D placed against
   each other), so they are shown as they are, stretched to the picture's width (the user's choice). */
extern int gPortMenuMode; /* headless.c */
float Port_WideFactor(void) {
    return Port_IsWide() && !gPortMenuMode ? (float)Port_AspectMilli() * 3.0f / 4000.0f : 1.0f;
}
/* "Menus in 4:3" (F1, UI; setting menus_43): the menus' pages are shown at the shape they were composed for, in the
   middle with black at the sides, instead of stretched to the picture's width. A fight is not changed.
   Port_PageAspectMilli is the shape of the page being shown now: what the present step and the loading screens
   go by. (PORT_HOST: the player's setting, not the game's state.) */
PORT_HOST static int sMenus43 = -1;
int Port_Menus43(void) {
    if (sMenus43 < 0) {
        sMenus43 = Port_Setting("menus_43", 0) != 0;
    }
    return sMenus43;
}
void Port_Menus43Set(int on) {
    sMenus43 = on != 0;
}
int Port_PageAspectMilli(void) {
    return gPortMenuMode && Port_Menus43() ? 1333 : Port_AspectMilli();
}

/* (the third-fighter experiment's tool) BT3_FREEZE_LOG=1: once every 120 updates, each fighter's freeze level
   (2 or 1: it holds the others still), its action and whether it is frozen itself. */
/* (the third-fighter experiment's tools, for clashes: btl_char_flag_clash.c)
   BT3_CLASH_PAIR_LOG=1: a line when a clash starts, is decided and is over: which two fighters (roster indices),
   their two counts, who won, and the number of the picture.
   BT3_FORCE_CLASH=n,a,b[,kind]: from the n-th update of the clash code on, fighters a and b are put into a clash
   the next time they are near each other and none runs, and again n updates after that (kind 1, the default:
   trading blows; 2: the vanishing exchange; 3: the struggle, whenever both are in a technique that can
   struggle). */
void Port_ClashPairLog(const char *what, int a, int b, int countA, int countB, int winner) {
    extern unsigned gGsFrame; /* gs_core.c: the number of the picture (BT3_SHOT names its files by it) */
    static int on = -1;
    if (on < 0) { on = getenv("BT3_CLASH_PAIR_LOG") != NULL; }
    if (!on) { return; }
    if (winner >= 0) {
        fprintf(stderr, "bt3: clash: frame %u: %s: fighters %d and %d, counts %d and %d, fighter %d wins\n", gGsFrame, what, a, b, countA, countB, winner);
    } else {
        fprintf(stderr, "bt3: clash: frame %u: %s: fighters %d and %d\n", gGsFrame, what, a, b);
    }
}
static int sForceClashCalls, sForceClashNext;
void Port_ForceClashDone(void) {
    sForceClashNext = sForceClashCalls;
}
int Port_ForceClash(int *a, int *b) {
    static int every = -1, fa, fb, kind = 1;
    if (every < 0) {
        const char *e = getenv("BT3_FORCE_CLASH");
        every = 0;
        if (e != NULL && sscanf(e, "%d,%d,%d,%d", &every, &fa, &fb, &kind) < 3) { every = 0; }
        if (every < 0) { every = 0; }
    }
    if (every == 0) { return 0; }
    sForceClashCalls++;
    if (sForceClashCalls < sForceClashNext + every) { return 0; }
    *a = fa;
    *b = fb;
    return kind == 2 || kind == 3 ? kind : 1;
}

/* BT3_CAM_LOG=1: each time a fighter's whole-screen camera (a throw's, a rush's, an ultimate's) is let onto the
   screen or kept off it, with more than two fighters (btl_char_api.c, Port_CutShown): one line per change. */
void Port_CamLog(int fighter, int target, int shown) {
    static int on = -1;
    static int last[16];
    int v = 1 + target * 2 + (shown != 0);

    if (on < 0) {
        const char *e = getenv("BT3_CAM_LOG");
        on = e != NULL && e[0] == '1';
    }
    if (!on || fighter < 0 || fighter >= 16 || last[fighter] == v) {
        return;
    }
    last[fighter] = v;
    fprintf(stderr, "bt3: camera: fighter %d's cut (target %d) %s\n", fighter, target,
            shown ? "takes the screen" : "kept off the screen");
}

/* BT3_CAM_LOG=1, too: a technique not about a player holding only its target still (btl_char_mgr.c), one line
   each time the one held or the level changes, and a count of the frames. */
void Port_HoldLog(int fighter, int target, int level) {
    static int on = -1, frames;
    static int last[16];
    int v = 1 + target * 3 + level;

    if (on < 0) {
        const char *e = getenv("BT3_CAM_LOG");
        on = e != NULL && e[0] == '1';
    }
    if (!on || fighter < 0 || fighter >= 16) {
        return;
    }
    frames++;
    if (last[fighter] == v) {
        return;
    }
    last[fighter] = v;
    fprintf(stderr, "bt3: camera: fighter %d's hold (level %d) on fighter %d only (%d frames held so far)\n",
            fighter, level, target, frames);
}

/* BT3_TARGET_FLICK=<n> (testing, btl_char_flag_opp.c): fighter 0 counts as a player for the choice of target and
   flicks the right stick to the right every n frames by itself (asked with -1: whether the switch is on). */
int Port_TargetTestFlick(int i) {
    static int period = -1, frames;

    if (period < 0) {
        const char *e = getenv("BT3_TARGET_FLICK");
        period = e != NULL ? atoi(e) : 0;
    }
    if (i < 0 || period <= 0) {
        return period > 0;
    }
    if (i != 0) {
        return 0;
    }
    return ++frames % period == 0 ? 1 : 0;
}

/* BT3_CAM_LOG=1, too: what the player's camera looks at and the game's target, at each change of either. */
void Port_CamFollowLog(int i, int cam, int game, int action) {
    static int on = -1;

    if (on < 0) {
        const char *e = getenv("BT3_CAM_LOG");
        on = e != NULL && e[0] == '1';
    }
    if (on) {
        fprintf(stderr, "bt3: target: fighter %d's camera on %d, the game's target %d (action 0x%X)\n", i, cam, game, action);
    }
}

/* BT3_CAM_LOG=1, too: the player's choice of target. */
void Port_TargetLog(int i, int target, int x, int locked) {
    static int on = -1;

    if (on < 0) {
        const char *e = getenv("BT3_CAM_LOG");
        on = e != NULL && e[0] == '1';
    }
    if (on) {
        if (locked) {
            fprintf(stderr, "bt3: target: fighter %d chooses fighter %d (screen x %d)\n", i, target, (x - 0x7000) / 16);
        } else {
            fprintf(stderr, "bt3: target: fighter %d's choice %d is down: the nearest again\n", i, target);
        }
    }
}

/* (the experiment's tool) BT3_SPECTATE_LOG=1: player p's fighter is down and p watches another (why: 0 the first,
   1 the one watched went down, 2 R3) */
void Port_SpectateLog(int p, int fighter, int why) {
    static int on = -1;
    if (on < 0) { on = getenv("BT3_SPECTATE_LOG") != NULL; }
    if (on) {
        fprintf(stderr, "bt3: player %d watches fighter %d (%s)\n", p + 1, fighter,
                why == 0 ? "its fighter is down" : why == 1 ? "the one watched went down" : "R3");
    }
}

/* (the experiment's tool) BT3_BEAM_LOG=1: a technique's beam hits an enemy besides its own victim (eft_det_a.c) */
void Port_BeamLog(int owner, int victim, int primary) {
    static int on = -1;
    if (on < 0) { on = getenv("BT3_BEAM_LOG") != NULL; }
    if (on) {
        fprintf(stderr, "bt3: beam of fighter %d also hits fighter %d (its own victim: %d)\n", owner, victim, primary);
    }
}

void Port_DmaOverflow(long used, long size) {
    fprintf(stderr, "bt3: the frame's display list took %ld bytes, past its buffer of %ld: stopped\n", used, size);
    abort();
}

void Port_B1Log(int fighter) {
    static int on = -1;
    static unsigned n[16];
    if (on < 0) { on = getenv("BT3_B1_LOG") != NULL; }
    if (!on || fighter < 0 || fighter >= 16) { return; }
    if (n[fighter]++ % 300 == 0) {
        fprintf(stderr, "bt3: fighter %d stands with its input dropped for 'the opponent is down' (%u frames)\n", fighter, n[fighter]);
    }
}

void Port_FreezeCount(int held, int count) {
    static int on = -1, frame;
    if (on < 0) { on = getenv("BT3_FREEZE_COUNT") != NULL; }
    if (!on) { return; }
    frame++;
    if (held >= 3) {
        fprintf(stderr, "bt3: held %d of %d fighters (frame %d)\n", held, count, frame);
    }
}

void Port_FreezeLog(int i, int level, int action, int frozen, int count) {
    static int on = -1, calls;
    if (on < 0) { on = getenv("BT3_FREEZE_LOG") != NULL; }
    if (!on) { return; }
    if (i == 0) { calls++; }
    if (calls % 120 == 0) {
        fprintf(stderr, "bt3: freeze %d: fighter %d of %d: level %d, action 0x%X, %s\n", calls, i, count, level, action, frozen ? "frozen" : "moving");
    }
}
