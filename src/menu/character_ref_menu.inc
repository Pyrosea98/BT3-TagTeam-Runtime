#ifdef PORT
extern void Port_RefBegin(void), Port_RefDraw(void), Port_RefEnd(void);
extern void Port_RefPanel(int cursor);
#include "sys/pad.h"

extern int Port_Setting(const char *, int), Port_SettingsFlush(void), Port_GameSpeed(void);
extern void Port_SettingSave(const char *, int), Port_GameSpeedSet(int), Port_AudioRefresh(void);
extern void Port_RefCodeView(int page, int row, int known, unsigned sequence, int count, int notice, int active);

extern int Port_WishCodeMask(void);
enum { REF_ARCHIVE, REF_CHEATS, REF_ENTRY, REF_LIST, REF_DRAGON };
enum { REF_NONE, REF_NEW, REF_KNOWN, REF_INVALID, REF_SAVE_FAILED };
typedef struct {
    int page, row, known, count, notice, clues, fromDragon, clueRow;
    unsigned sequence;
} RefCodes;

/* Each digit is a single press. Stable indices double as discovery bits. */
static const char *const refCombinations[] = {"0011232345", "3300221154", "0043231157", "6372617354"};
static const unsigned refButtons[] = {PADG_UP, PADG_DOWN, PADG_LEFT, PADG_RIGHT,
                                      PADG_SQUARE, PADG_CROSS, PADG_L1, PADG_R1};
static int refIndex(int known, int row) {
    for (int i = 0; i < 4; ++i)
        if ((known & (1 << i)) && row-- == 0) return i;
    return -1;
}

static void refEnterButton(RefCodes *s, unsigned pressed) {
    int key = -1;
    for (int button = 0; button < 8; ++button) {
        if (!(pressed & refButtons[button])) continue;
        if (key >= 0) return;
        key = button;
    }
    if (key < 0) return;
    if(s->count==10){s->count=0;s->sequence=0;}
    s->notice = REF_NONE;
    s->sequence = (s->sequence << 3) | (unsigned)key;
    if (++s->count < 10) return;
    s->notice = REF_INVALID;
    for (int i = 0; i < 4; ++i) {
        unsigned expected = 0;
        for (int j = 0; j < 10; ++j) expected = (expected << 3) | (refCombinations[i][j] - '0');
        if (s->sequence != expected) continue;
        int mask = s->known | (1 << i);
        s->notice = mask == s->known ? REF_KNOWN : REF_NEW;
        Port_SettingSave("bulma_codes", mask);
        if (Port_SettingsFlush()) s->known = mask;
        else {
            Port_SettingSave("bulma_codes", s->known);
            s->notice = REF_SAVE_FAILED;
        }
        break;
    }
}

static int refActive(void) {
    int speed = Port_GameSpeed();
    return (speed == 75) | ((speed == 150) << 1) | ((Port_Setting("bulma_rules",0)&3)<<2);
}
static void refCodesInput(RefCodes *s, unsigned press, unsigned repeat) {
    if (press & PADG_TRIANGLE) {
        if (s->page == REF_CHEATS) s->page = REF_ARCHIVE;
        else {
            if(s->page==REF_ENTRY && s->fromDragon){
                s->page=REF_DRAGON;s->row=s->clueRow;s->fromDragon=0;
            }else{
                s->row=s->page==REF_DRAGON?2:s->page==REF_LIST;
                s->page=REF_CHEATS;
            }
        }
        s->count = s->sequence = s->notice = 0;
        Snd_PlaySe(1, 2);
        return;
    }
    if (s->page == REF_ENTRY) {
        if (press) refEnterButton(s, press);
        return;
    }
    int mask=s->page==REF_DRAGON?s->clues:s->known;
    int rows=s->page==REF_CHEATS?2+(s->clues!=0):((mask&1)!=0)+((mask&2)!=0)+((mask&4)!=0)+((mask&8)!=0);
    if (!rows) return;
    if (press & PADG_CROSS) {
        Snd_PlaySe(1, 1);
        if (s->page == REF_CHEATS) {
            s->page=s->row==2?REF_DRAGON:s->row?REF_LIST:REF_ENTRY;
            s->row = 0;
        } else if(s->page==REF_DRAGON){
            s->clueRow=s->row;s->fromDragon=1;s->page=REF_ENTRY;
            s->count=s->sequence=s->notice=0;
        } else {
            int id = refIndex(s->known, s->row);
            if (id < 0) return;
            if (id>=2) {
                int oldRules=Port_Setting("bulma_rules",0);
                Port_SettingSave("bulma_rules",oldRules^(1<<(id-2)));
                s->notice=REF_NONE;
                if (!Port_SettingsFlush()) {
                    Port_SettingSave("bulma_rules",oldRules);
                    s->notice=REF_SAVE_FAILED;
                }
                return;
            }
            int speed = Port_GameSpeed();
            int target = id == 0 ? 75 : 150;
            Port_GameSpeedSet(speed == target ? 100 : target);
            Port_AudioRefresh();
            s->notice = REF_NONE;
            if (!Port_SettingsFlush()) {
                Port_GameSpeedSet(speed);
                Port_AudioRefresh();
                s->notice = REF_SAVE_FAILED;
            }
        }
    } else if (repeat & (PADG_UP | PADG_DOWN)) {
        s->row = (s->row + ((repeat & PADG_UP) ? rows - 1 : 1)) % rows;
        Snd_PlaySe(1, 0);
    }
}


static s32 RefMenu_Run(s32 section) {
    DcMenu menu = {0};
    int cursor = ZPROG->dcCursor;
    int result = -1, leaving = 0, frames = 0;
    if (cursor < 0 || cursor > 1) cursor = 0;
    RefCodes codes = {0};
    codes.clues=Port_WishCodeMask();
    codes.known = Port_Setting("bulma_codes", 0) & 15;
    menu.pack = MPACK_AT(gMenuArc8, section);
    menu.res = Sprite_Unpack(menu.pack, NULL, NULL);
    DcSave_Init(DcMenu_Section(&menu, 12, ""));
    Port_RefBegin();
    ColorFade_StartIn(0, 0, 0, 12);
    for (;;) {
        Gfx_BeginFrame();
        Pad_Update();
        ColorFade_Update();
        Snd_Update();
        extern void Port_RefSpeaking(int,int,int);
        Port_RefSpeaking(codes.page,codes.row,codes.notice);
        Port_RefDraw();
        Port_RefCodeView(codes.page,codes.row,codes.known,codes.sequence,codes.count,codes.notice,codes.page == REF_LIST ? refActive() : codes.clues);
        Port_RefPanel(DcSave_IsStarted() || leaving ? -1 : cursor);
        DcSave_Update();
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (leaving && !ColorFade_IsFadingOut()) break;
        if (result >= 0 && !leaving && DcSave_IsDone()) {
            ColorFade_StartOut(0, 0, 0, 12);
            leaving = 1;
        }
        if (result >= 0 || ++frames < 12 || (gProgress->flags & MPROG_FREEZE)) continue;
        if (codes.page) {
            refCodesInput(&codes,gPad[0].gamePressed,gPad[0].gameRepeat);
            continue;
        }
        if (gPad[0].gamePressed & ZPAD_CANCEL) {
            result = 0;
            Snd_PlaySe(1, 2);
            if (gProgress->flags & ZPROG_DIRTY) DcSave_Start();
        } else if (gPad[0].gamePressed & ZPAD_OK) {
            Snd_PlaySe(1, 1);
            if (cursor == 0) { codes.page = REF_CHEATS; codes.row = 0; }
            else result = 56;
        } else if (gPad[0].gameRepeat & (ZPAD_UP | ZPAD_DOWN)) {
            cursor = 1 - cursor;
            Snd_PlaySe(1, 0);
        }
    }
    Port_RefPanel(-1);
    Port_RefEnd();
    ZPROG->dcCursor = cursor;
    DcSave_Term();
    Heap_Free(menu.res);
    Dma_ResetBuffers();
    return result;
}
#endif
