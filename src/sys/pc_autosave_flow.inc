/* PC profile flow retains the callers' native callbacks and event boundaries. */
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
    if (ok) gMcFlow->flags |= MCFLOW_FLAG_DONE;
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
        if (gPad[0].gamePressed & PADG_TRIANGLE) {
            Snd_PlaySe(1, 2);
            McFlow_PcFinish(0, PC_SAVE_HIDDEN);
        } else if (gPad[0].gamePressed & PADG_CROSS) {
            Snd_PlaySe(1, 1);
            Port_PcSaveSetView(PC_SAVE_WRITING);
            gMcFlow->state = PC_FLOW_COMMIT;
        }
        return;
    }
    if (mode == MCFLOW_MODE_BOOT_LOAD || mode == MCFLOW_MODE_LOAD) {
        int loaded = Port_PcSaveRead(&gMcFlow->saveBuf);
        if (loaded == 1 && McCard_Checksum(&gMcFlow->saveBuf, 0x4000, 0)) loaded = -1;
        sPcProfile = loaded;
        if (loaded == 1) {
            *gSaveData = gMcFlow->saveBuf;
            gProgress->flags |= 8;
            SndOpt_Apply();
            if (mode == MCFLOW_MODE_LOAD) Progress_ClearSession();
        }
        if (loaded < 0 || (mode == MCFLOW_MODE_LOAD && loaded == 0)) {
            McFlow_PcFinish(0, PC_SAVE_READ_FAILED);
        } else if (mode == MCFLOW_MODE_BOOT_LOAD) {
            Port_PcSaveSetView(PC_SAVE_INTRO);
            gMcFlow->state = PC_FLOW_NOTICE;
            gMcFlow->timer = 118; /* One short announcement at the original menu cadence. */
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
        if (mode == MCFLOW_MODE_NEW_SAVE && sPcProfile == 1) {
            Port_PcSaveSetView(PC_SAVE_CONFIRM_RESET);
            gMcFlow->state = PC_FLOW_CONFIRM;
        } else {
            Port_PcSaveSetView(PC_SAVE_WRITING);
            gMcFlow->state = PC_FLOW_COMMIT;
        }
        return;
    }

    if (mode == MCFLOW_MODE_NEW_SAVE) {
        gMcFlow->saveBuf = *gSaveData;
        Save_SetDefaults(gSaveData);
    }
    McCard_Checksum(gSaveData, 0x4000, 1);
    int ok = Port_PcSaveCommit(gSaveData);
    if (ok) {
        sPcProfile = 1;
        gProgress->flags &= ~4;
        if (mode == MCFLOW_MODE_NEW_SAVE) SndOpt_Apply();
    } else if (mode == MCFLOW_MODE_NEW_SAVE) {
        *gSaveData = gMcFlow->saveBuf;
    }
    McFlow_PcFinish(ok, ok ? PC_SAVE_WRITTEN : PC_SAVE_WRITE_FAILED);
}

static int McFlow_PcStart(s32 mode) {
    if (mode < MCFLOW_MODE_SAVE || mode > MCFLOW_MODE_SAVE_ALT || Port_NetFixedStart()) return 0;
    gMcFlow->flags &= ~(MCFLOW_FLAG_DONE | MCFLOW_FLAG_REFUSED);
    gMcFlow->flow = McFlow_PcUpdate;
    gMcFlow->state = PC_FLOW_PREPARE;
    return 1;
}



