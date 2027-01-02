/*
 * Budokai Tenkaichi 2's story in this engine (Ultimate Budokai Tenkaichi; not part of the decompilation).
 *
 * BT2's scene files use the same script container as this game's battle scripts, with commands of their own. They
 * are read as they are, from the player's own BT2 disc (tools/story.py puts them where this module looks), and this
 * file is the table of those commands, carried out with this engine's fighters, camera, text and fades.
 *
 * A story part = one scene file, chosen with BattleSetup_SetScript(BT2_SCRIPT(file)): its action 1001 holds the fight
 * (command 1010) and the lines (13002), its main action is the cutscene. When that ends, the fight starts.
 */
#ifdef PORT
#include <string.h>
#include "battle/stg_a.h"
#include "common.h"
#include "battle/btl_script_cmd.h"
#include "battle/btl_script.h"
#include "sys/gsc.h"
#include "battle/battle_setup.h"
#include "battle/battle_work.h"
#include "battle/btl_facade.h"
#include "sys/adx.h"
#include "sys/fade.h"
#include "sys/snd.h"

#define BT2_FILE(n) (0xD48 + 100000 + (n)) /* file n of BT2's first archive */
#define BT2_TEXT_ES(n) (0xD48 + 190000 + (n)) /* text file n in Spanish (tools/bt2/translate.py) */
#define BT2_VOICE_EN 5110                  /* the English voice of a line = the Japanese one's number + this */
#define BT2_CHARA_FIRST 44219              /* BT2's file number of fighter 0, costume 0; nine files per fighter */
#define BT2_CHARA_COUNT 130
#define BT2_LINE_MAX 64

extern BtlScriptWork gBtlScript;
extern void Port_Bt2Cut(void); /* no in-between picture from the shot before */
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void BtlFacade_PlayCharMotion(s32 side, s32 type, s32 mode, f32 value);
#define BtlFacade_StartCharMoveF(side, type, value, mode) BtlFacade_PlayCharMotion(side, type, mode, value)
#define DEG2RAD(d) ((d) * 3.14159265f / 180.0f)
extern BtlScriptCmdWindow *Font_GetStyle(void);
extern void *File_Request(s32 id, void *buf);
extern void Heap_Free(void *p);
extern void Port_Bt2Say(const char *what, s32 a, s32 b);
extern void Port_Bt2SkipHint(void);
extern s32 BtlPause_StartHeld(void); /* hud_e_d.c */
extern s32 Port_Bt2Button(void); /* port/src/plat_story.c: cross pressed on pad 1 */
extern s32 Port_Bt2English(s32 game); /* the voices: 1 = English */
extern s32 Port_Bt2ShotFrom(void);
extern s32 Port_Bt2SkipAt(void); /* testing: skip each scene at this frame, -1 = no */
extern s32 BtlCtrl_GetActiveMember(s32 side);
extern s32 Port_Bt2Again(void);  /* testing: the scene once more in the same session */
extern s32 Port_Bt2Test(void);   /* testing: 1 = win the fight, 2 = lose it */
extern void BtlCtrl_LowerHp(s32 side, s32 member, f32 percent);
extern void Port_Bt2Log(const char *what, int a, int b);
extern int Port_Bt2Song(int n); /* port/src/plat_songs.c */
extern void Bgm_Play(s32 id);
extern void Bgm_Stop(void);
#include "plat_songs.h"
extern s32 Bt2Cast_CreateFile(s32 file, s32 *obj, s32 *res);
extern s32 Bt2Cast_Create(s32 chara, s32 costume, s32 damaged, s32 *obj, s32 *res); /* bt2_cast.c */
extern void Bt2Cast_Remove(s32 *obj, s32 *res);
extern void Bt2Cast_Show(s32 id, s32 on);
extern void Bt2Cast_Hide(s32 id, s32 on);
extern void Bt2Cast_Place(s32 id, Vec4 *pos, Vec4 *rot);
static f32 sSpread; /* Gohan against Cell: how much further out than in BT2 each side stands */
extern void Bt2Cast_Play(s32 id, void *data, s32 loop);
extern f32 Bt2Cast_Frame(s32 id);
extern s32 Bt2Cast_IsPlaying(s32 id);
extern void Bt2Cast_Shadow(s32 id, s32 on);
extern void Bt2Cast_Halo(s32 id);
extern void Bt2Cast_Follow(s32 id, s32 other);
#define DAMAGED_LATER 56 /* the one scene in which somebody is battle-damaged in the middle of it (command 8008) */

/* BT2's fighter -> this game's (matched by model and animation data, OUTLINE.md) */
static const u8 kChara[BT2_CHARA_COUNT] = {
    3, 4, 5, 6, 13, 14, 15, 16, 23, 25, 26, 27, 28, 77, 79, 80, 31, 32, 33, 82,
    83, 84, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 39, 40, 43, 100, 101, 102, 103,
    104, 105, 106, 107, 108, 109, 55, 17, 18, 19, 20, 21, 46, 47, 44, 45, 48, 49, 50, 56,
    111, 112, 113, 114, 117, 51, 52, 36, 53, 12, 30, 133, 136, 127, 138, 10, 38, 54, 73, 29,
    37, 41, 42, 144, 142, 11, 115, 116, 66, 148, 118, 119, 63, 126, 128, 67, 123, 124, 156, 134,
    125, 131, 132, 135, 137, 141, 143, 78, 81, 74, 57, 85, 61, 60, 64, 65, 146, 147, 129, 130,
    121, 122, 58, 59, 139, 62, 68, 34, 35, 140,
};

/* The outfits BT2's scenes use besides a fighter's first one, and the same outfit in this game. BT2's Goku wears some
   that belong to this game's earlier Gokus. Matched by the model files' data (OUTLINE.md). */
static const struct { u8 fighter, outfit, chara, costume, damaged; } kOutfit[] = {
    { 0, 1, 0, 2, 0 },   { 0, 2, 0, 1, 0 },   { 0, 3, 1, 0, 0 },    { 0, 4, 3, 0, 1 },   { 0, 5, 0, 1, 1 },
    { 1, 5, 2, 2, 0 },   { 3, 4, 6, 0, 1 },   { 4, 1, 13, 2, 0 },   { 4, 2, 13, 1, 0 },  { 5, 1, 14, 0, 1 },
    { 8, 1, 23, 1, 0 },  { 9, 1, 25, 2, 0 },  { 9, 2, 25, 3, 0 },   { 10, 1, 26, 1, 0 }, { 15, 1, 80, 1, 0 },
    { 33, 1, 39, 1, 0 }, { 34, 1, 40, 1, 0 }, { 38, 1, 102, 1, 0 }, { 47, 1, 17, 2, 0 }, { 50, 1, 20, 1, 0 },
    { 51, 0, 21, 3, 0 }, /* Ultimate Gohan against Buu: Goku's orange, not the purple of his first outfit here */
    { 78, 1, 73, 1, 0 }, { 79, 1, 29, 2, 0 }, { 111, 1, 85, 1, 0 },
};

/* Round 187: outfits of BT2 that the disc of this game does not have: the model of BT2's own disc, converted by
   port/tools/bt2/story.py (OWN_BODIES). Trunks without his jacket, Android 18 and Krillin in the Buu story. */
static const struct { u8 fighter, outfit, chara, costume; } kOwnBody[] = {
    { 9, 2, 25, 3 }, { 33, 1, 39, 1 }, { 34, 1, 40, 1 }, { 38, 1, 102, 1 },
};
extern int Port_Bt2HasFile(int n);

/* A model file of BT2 -> character, costume and damaged model of this game. */
static void find_outfit(s32 n, s32 *chara, s32 *costume, s32 *damaged) {
    u32 i;
    *chara = kChara[n / 9];
    *costume = *damaged = 0;
    for (i = 0; i < sizeof(kOutfit) / sizeof(kOutfit[0]); i++) {
        if (kOutfit[i].fighter == n / 9 && kOutfit[i].outfit == n % 9) {
            *chara = kOutfit[i].chara;
            *costume = kOutfit[i].costume;
            *damaged = kOutfit[i].damaged;
        }
    }
}

/* Round 185: the outfits a fight shows as the disc has them, like the scenes: the first one of all its fighters and those above. */
extern int (*gPortStockBody)(int chara, int costume);
s32 Bt2Story_Active(void);
s32 Bt2Story_Knows(s32 chara);
static int stock_body(int chara, int costume) {
    u32 i;
    if (!Bt2Story_Active() || chara > 160 || !Bt2Story_Knows(chara)) { return 0; }
    for (i = 0; i < sizeof(kOwnBody) / sizeof(kOwnBody[0]); i++) {
        s32 file = BT2_CHARA_FIRST + kOwnBody[i].fighter * 9 + kOwnBody[i].outfit;
        if (kOwnBody[i].chara == chara && kOwnBody[i].costume == costume && Port_Bt2HasFile(file)) { return BT2_FILE(file); }
    }
    if (costume == 0) { return 1; }
    for (i = 0; i < sizeof(kOutfit) / sizeof(kOutfit[0]); i++) {
        if (kOutfit[i].chara == chara && kOutfit[i].costume == costume) { return 1; }
    }
    return 0;
}

typedef struct Bt2Line { s32 speaker, mouth, who, voice; } Bt2Line; /* who: the character whose mouth moves, -1 = nobody's */

#define CAST_MAX 10 /* characters on the stage; with the two hidden fighters BTL_OBJ_MAX has room for no more */
#define SLOT_MAX 8  /* models a scene loads; several characters may share one (four Saibamen) */
#define SPOTS 32 /* tools/story.py */
extern f32 Stg_CalcYaw(f32 x, f32 z, f32 targetX, f32 targetZ);
static struct {
    s32 active, started, line, count;
    s32 fight, map;          /* the scene file sets up a fight; its map file (command 4002) */
    s32 enemy;               /* side 1's fighter, the same way as the next */
    s32 player;              /* side 0's fighter as BT2's file number (command 4001, slot 0) */
    Bt2Line lines[BT2_LINE_MAX];
    s32 slotModel[SLOT_MAX]; /* command 4001: model file and animations of each slot */
    u32 *slotMoves[SLOT_MAX];
    s32 slot[CAST_MAX];      /* command 8002: the slot each scene character is made from, -1 = nobody */
    s32 mine, foe;           /* model files of the two who begin the fight */
    u32 *moves[CAST_MAX];    /* each scene character's BT2 animations: a count, offsets, the animations */
    s32 model[CAST_MAX];     /* and its model file, -1 = none */
    s32 obj[CAST_MAX], res[CAST_MAX]; /* each one's object and model (bt2_cast.c), else -1 */
    s32 extras;              /* they have been made */
    s32 song;                /* the scene's song now playing, BT2's number; -1 = none yet */
    s32 cast[2];             /* which of them is side 0's fighter (the player's) and side 1's; -1 = not in the scene */
    s32 firstMove[CAST_MAX], firstLoop[CAST_MAX];
    s32 spot[CAST_MAX];      /* the numbered spot of the stage where each one starts (command 8002 -P), -1 = none */
    s32 placed[CAST_MAX];    /* the scene has placed this one itself */
    s32 hidden[CAST_MAX];    /* the scene has hidden this one: placing does not bring it back */
    s32 begun;               /* everybody has been put on their spot */
    s32 event;               /* the scene is a narrated event: its number, else 0 */
    u32 *camera;             /* its camera moves: a count, offsets, the moves */
    s32 stepMove[CAST_MAX];  /* the animation each one plays, for its sound (move_sounds); -1 = its sound has been played */
    s32 cues[12];             /* how many cries, fades to white, fades from white, eyes, faces, sounds, effects begun and
                                effects ended of the shot are done */
    s32 glancePics[CAST_MAX], glance[CAST_MAX], glanceTo[CAST_MAX]; /* the eyes gliding to the side: first picture, frames, wanted */
    s32 cut;                 /* the shot has just begun */
    s32 otherEyes[CAST_MAX]; /* the picture a shot has set that is no glance (shut, surprised), 0 = none */
    s32 damaged[CAST_MAX];   /* the scene begins with this one battle-damaged (command 8002 -t) */
    s32 noShadow[CAST_MAX];  /* no shadow on the ground (8002 -s, 8006) */
    s32 swapWho, swapObj, swapRes; /* who gets damaged in the middle of the scene (8008), and the model for it; -1 = nobody */
    f32 at[CAST_MAX][3];     /* command 8004: the place, used with the angle that follows (8005) */
    s32 noBlink[CAST_MAX];   /* the model's first eye picture is a glance, not shut eyes: it is shown by the shots only */
    f32 (*spots)[4];         /* BT2's spots of this stage: x, z, then the point looked at */
} sStory;

/* The story part being played: its before-fight scene, the fight and the after-fight scene (kept between battles). */
enum { PART_NONE, PART_FIGHT, PART_AFTER, PART_RESULT, PART_EVENT };
/* Eight parts also have a narrated event (command 1003 of their map script): kind 1 comes before the after-fight
   scene, kind 2 behind it. */
#define EVENT_FIRST 654
#define EVENT_LAST 663
#define IS_EVENT(scene) ((scene) >= EVENT_FIRST && (scene) <= EVENT_LAST)
static struct {
    s32 state, scene;        /* scene = BT2's file number of the before-fight scene; the after-fight one is the next */
    s32 money, rule, bgm, stage;
    s32 elsewhere; /* the scene before the fight has a stage of its own: 1 = it plays there, 2 = that is done */
    s32 mates, team[7];      /* the fighters BT2 gives the player for this part: how many, model files */
    s32 event, eventKind;    /* its narrated event: BT2's file number, or -1 */
} sPart;

/* The Story of Trunks (scene files 216 to 224): BT2 has the grown Gohan of the Buu story there, this game has Future Gohan. */
#define TRUNKS_FIRST 216
#define TRUNKS_LAST 224
/* The numbers the Mega Roster gave to somebody else, and where BT2's fighter lives now (-1: he was never in BT2). */
static const struct { s16 was, chara, costume; } kMoved[] = {
    { 20, 17, 2 }, /* Great Saiyaman: Gohan's outfit */
    { 57, 56, 2 }, /* Great Saiyaman 2: Videl's outfit */
    { 59, 171, 0 }, /* Kibito Kai */
    { 60, 301, 0 }, /* Yajirobe */
    { 110, -1, 0 }, { 149, -1, 0 },
};
/* Whether a fighter of this game is one BT2 could show: no form of the mod in its story. */
s32 Bt2Story_Knows(s32 chara) {
    u32 i;
    if (chara == 171 || chara == 301) { return 1; }
    if (chara < 0 || chara > 160) { return 0; }
    for (i = 0; i < sizeof(kMoved) / sizeof(kMoved[0]); i++) { if (kMoved[i].was == chara) { return 0; } }
    return 1;
}
static void find_story_outfit(s32 n, s32 *chara, s32 *costume, s32 *damaged) {
    u32 i;
    find_outfit(n, chara, costume, damaged);
    for (i = 0; i < sizeof(kMoved) / sizeof(kMoved[0]); i++) {
        if (kMoved[i].was == *chara && kMoved[i].chara >= 0) { *chara = kMoved[i].chara; *costume = kMoved[i].costume; return; }
    }
    if (sPart.scene < TRUNKS_FIRST || sPart.scene > TRUNKS_LAST || (n / 9 != 47 && n / 9 != 48)) { return; }
    *chara = n / 9 == 47 ? 159 : 160; /* Super Saiyan wherever BT2 has him as one */
    *costume = *damaged = 0;
}

#define RULE_TIME_WINS 1 /* lasting until the time is over wins the fight */
#define RULE_ALONE 2     /* no changing with a team member */
#define RULE_LOSS_GOES_ON 3 /* a lost fight carries the story on as well */

#define BEGIN(p) ((p) == GSC_PHASE_BEGIN || (p) == GSC_PHASE_BEGIN_ABORT)
/* The scene is being skipped: all that is left of it runs in one frame. Nobody is moved and the camera stays, or the
   last places and poses are seen all at once, characters inside each other, while the picture fades out. */
#define SKIPPED(p) if ((p) == GSC_PHASE_BEGIN_ABORT) { return 1; }
static s32 Cmd_Map(s32 phase, void *w) {
    if (BEGIN(phase)) { sStory.map = Gsc_GetInt(); }
    return 1;
}

/* The stage of a scene is BT2's own map, converted (tools/story.py): the cameras and the places people stand on are made
   for it. BT3's stage of the same place is another one: there Goku met Vegeta inside a rock. The fights use BT3's. */
#define EVENT_MAP 2488 /* .. 2497: made for the events, see tools/stage.py */
static s32 map_stage(s32 map) {
    static const s16 kOwn[] = {2467, 2468, 2469, 2470, 2471, 2472, 2475, 2476, 2477, 2478, 2479, 2480, 2481, 2482, 2483, 2484, 2485, 2498, 2501, 2502, 2504, 2505};
    s32 i;
    if (map >= EVENT_MAP && map < EVENT_MAP + 10) { return 0x340 + map - EVENT_MAP; } /* battle_load.c, BT2_EVENT_STAGE */
    if (map == 2499 || map == 2500) { map = 2498; } /* the same place again */
    if (map == 2503) { map = 2502; }
    if (map == 2506 || map == 2507) { map = 2505; }
    for (i = 0; i < (s32)(sizeof(kOwn) / sizeof(kOwn[0])); i++) { if (kOwn[i] == map) { return 0x34A + i; } } /* battle_load.c, BT2_OWN_STAGE */
    return sPart.stage;
}
static GscCommand sTable[48];

/*
 * Everybody in a scene is a plain model (bt2_cast.c), the two who fight as well: this game moves its fighters by the
 * rules of a fight (pushed apart, carried along by their animation, a frame late), BT2 puts everybody exactly where the
 * scene says. The real fighters are hidden until the fight starts.
 */
extern int Port_Bt2Fast(void);
extern void Port_Preload(int key); /* plat_fcache.c: a chapter's files are read ahead by a thread of their own */
extern void Port_PreloadNote(int key);
extern void Port_PreloadLog(void);

s32 Bt2Story_IsScript(s32 file) { return file >= BT2_FILE(0) && file < BT2_FILE(13234); }

static s32 Cmd_Nop(s32 phase, void *w) { return 1; }

static s32 Cmd_Wait(s32 phase, void *w) {
    return phase == GSC_PHASE_BEGIN_ABORT || (phase == GSC_PHASE_UPDATE && (f32)Gsc_GetCurrentTime() >= Gsc_GetFloat() * 300.0f);
}

static s32 Cmd_LoadText(s32 phase, void *w) {
    if (BEGIN(phase)) { extern int Port_Bt2Spanish(int n); s32 n = Gsc_GetInt(); BtlScript_RequestTextFile(Port_Bt2Spanish(n) ? BT2_TEXT_ES(n) : BT2_FILE(n)); }
    return 1;
}

static s32 Cmd_LoadChara(s32 phase, void *w) {
    s32 who, model;
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        model = Gsc_GetInt();
        if (who == 0) { sStory.player = model; }
        if (who == 1) { sStory.enemy = model; }
        if (who >= 0 && who < SLOT_MAX && sStory.slotMoves[who] == NULL) {
            sStory.slotModel[who] = model;
            sStory.slotMoves[who] = File_Request(BT2_FILE(Gsc_GetInt()), NULL);
        }
    }
    return 1;
}

/* The object of a scene character on the stage, else -1 */
static s32 extra(s32 who) { return who >= 0 && who < CAST_MAX ? sStory.obj[who] : -1; }
static s32 sNewMove; /* somebody began a new animation */
static s32 sJumped; /* bit n: character n is somewhere else, or in another pose, from one picture to the next */
static void play_extra(s32 who, s32 move, s32 loop) {
    u32 *file = sStory.moves[who];
    if (file != NULL && move >= 0 && move < (s32)file[0] && file[move + 2] - file[move + 1] >= 0x94) {
        Bt2Cast_Play(sStory.obj[who], (u8 *)file + file[move + 1], loop);
        sStory.stepMove[who] = move;
        sNewMove = 1;
        sJumped |= 1 << who;
    }
}
/* The game places its effects before it works out the poses, one picture behind the body: an aura or lightning would hang
   where somebody stood in the shot before. In the events only when a new animation begins (their marks measure how fast
   the joints move). */
static void poses_ahead(void) {
    extern void Bt2Cast_PoseAhead(s32 id); /* bobj_a.c */
    extern void EftAura_Jumped(s32 objId); /* eft_n.c */
    s32 i;
    for (i = 0; i < CAST_MAX; i++) {
        if (extra(i) >= 0 && (sNewMove || !sStory.event)) { Bt2Cast_PoseAhead(extra(i)); }
        if (extra(i) >= 0 && (sJumped & 1 << i)) { EftAura_Jumped(extra(i)); }
    }
    sNewMove = sJumped = 0;
}

/* The banks of battle_load.c: BT2's numbers are the same in this game's fight and stage banks. (1 is the menu's.) */
#define BANK_FIGHT 4
#define BANK_STAGE 8
/* BT2's scene program itself plays a sound with two of the animations every fighter has, once each time one is started. */
static void move_sounds(void) {
    static const struct { s32 move; f32 frame; s32 sound; } kSound[2] = { { 27, 26.0f, 24 }, { 29, 24.0f, 48 } };
    s32 i, k;
    for (i = 0; i < CAST_MAX; i++) {
        for (k = 0; k < 2; k++) {
            if (extra(i) < 0 || sStory.event || Port_Bt2Fast() || sStory.stepMove[i] != kSound[k].move || Bt2Cast_Frame(extra(i)) < kSound[k].frame) { continue; }
            sStory.stepMove[i] = -1;
            Port_Bt2Log("animation sound: who, sound", i, kSound[k].sound);
            Snd_PlaySe(BANK_FIGHT, kSound[k].sound);
        }
    }
}

/* who slot -P spot -m move loop -t -s -e: how the character stands when the scene begins; -t = battle-damaged,
   -s = without a shadow, -e = never blinks (build/eyecheck.py
   looks at every model: this one has a glance for shut eyes too, but no -e) */
#define GLANCING 15466
static s32 Cmd_Setup(s32 phase, void *w) {
    s32 who, slot;
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        slot = Gsc_GetInt();
        if (who >= 0 && who < CAST_MAX && slot >= 0 && slot < SLOT_MAX) { sStory.slot[who] = slot; }
        if (who >= 0 && who < CAST_MAX && (Gsc_FindOption('e') || (slot >= 0 && slot < SLOT_MAX && sStory.slotModel[slot] == GLANCING))) { sStory.noBlink[who] = 1; }
        if (who >= 0 && who < CAST_MAX) {
            sStory.damaged[who] = Gsc_FindOption('t') != 0;
            sStory.noShadow[who] = Gsc_FindOption('s') != 0;
        }
        if (who >= 0 && who < CAST_MAX && Gsc_FindOption('P')) { sStory.spot[who] = Gsc_GetInt(); }
        if (who >= 0 && who < CAST_MAX && Gsc_FindOption('m')) {
            sStory.firstMove[who] = Gsc_GetInt();
            sStory.firstLoop[who] = Gsc_GetInt();
        }
    }
    return 1;
}

/* -d line speaker ? ? ? voice mouth who: one group per line, in the order they are said. who = whose mouth moves (the
   third value is not always the same one), -1 = nobody's; mouth: 4 = held open, else it talks (in an event it is the shot's number). */
static s32 Cmd_Lines(s32 phase, void *w) {
    s32 i, n;
    if (BEGIN(phase)) {
        for (i = 0; i < BT2_LINE_MAX && Gsc_FindOptionN('d', i); i++) {
            n = Gsc_GetInt();
            if (n < 0 || n >= BT2_LINE_MAX) { continue; }
            sStory.lines[n].speaker = Gsc_GetInt();
            Gsc_GetInt(); Gsc_GetInt(); Gsc_GetInt();
            sStory.lines[n].voice = Gsc_GetInt();
            sStory.lines[n].mouth = Gsc_GetInt();
            sStory.lines[n].who = Gsc_GetInt();
            if (n >= sStory.count) { sStory.count = n + 1; }
        }
    }
    return 1;
}

/* Characters BT2 has no fighter of (King Kai and others): their models come from its disc, see tools/cast.py. */
static s32 is_scene_only(s32 file) {
    return (file >= 15416 && file <= 15510 && file % 2 == 0) || file == 15837; /* the events' own, then the others */
}
static s32 sLead[4]; /* round 184: character and costume of either side's first fighter (mod_battle_scale.inc) */
static void set_member(s32 side, s32 slot, s32 file, s32 cpuLevel) {
    BtlScriptCmdItems items;
    s32 n = file - BT2_CHARA_FIRST, k, chara, costume, damaged;
    for (k = 0; k < 8; k++) { items.id[k] = -1; } /* (the items: once BT2's numbers are matched to this game's) */
    if (n < 0 || n / 9 >= BT2_CHARA_COUNT) {
        /* a scene-only character is never the one who fights: anybody can hold the place */
        if (!is_scene_only(file)) { Port_Bt2Log("unknown fighter file", file, side); }
        n = 0;
    }
    find_story_outfit(n, &chara, &costume, &damaged);
    Port_Bt2Log(side ? "opponent, costume" : "player, costume", chara, costume);
    if (slot == 0) { sLead[side * 2] = chara; sLead[side * 2 + 1] = costume; }
    BattleSetup_SetMemberByItemIds(side, slot, chara, costume, damaged, cpuLevel, 100, (u32 *)&items);
}

/*
 * The player's side of a fight: `n` of the part's team (tools/story.py has the list from BT2's map and scene scripts).
 * The one seen in the scene leads, then the others seen in it. Without a list: the scene's first fighter alone.
 */
static s32 pick_team(s32 n, s32 *pick) {
    s32 i, k, rank, count = 0;
    for (rank = 0; rank < 3; rank++) {
        for (i = 0; i < sPart.mates && count < n; i++) {
            k = sPart.team[i] == sStory.player ? 0 : sPart.team[i] == sStory.enemy ? 1 : 2;
            if (k == rank) { pick[count++] = sPart.team[i]; }
        }
    }
    if (count == 0) { pick[count++] = sStory.player; }
    return count;
}

/* Gives every scene character its model, then finds the two fighters among them; after a fight, the first two. */
static void find_cast(void) {
    s32 i, mine = sStory.mine, foe = sStory.foe;
    sStory.cast[0] = sStory.cast[1] = -1;
    for (i = 0; i < CAST_MAX; i++) {
        if (sStory.slot[i] < 0) { continue; }
        sStory.model[i] = sStory.slotModel[sStory.slot[i]];
        sStory.moves[i] = sStory.slotMoves[sStory.slot[i]];
        if (!sStory.fight) {
            if (sStory.cast[0] < 0) { sStory.cast[0] = i; } else if (sStory.cast[1] < 0) { sStory.cast[1] = i; }
        }
    }
    if (!sStory.fight) { return; }
    for (i = CAST_MAX - 1; i >= 0; i--) {
        if (sStory.model[i] == foe) { sStory.cast[1] = i; }
    }
    for (i = CAST_MAX - 1; i >= 0; i--) {
        if (sStory.model[i] == mine && i != sStory.cast[1]) { sStory.cast[0] = i; }
    }
    Port_Bt2Log("scene characters: player's, opponent's", sStory.cast[0], sStory.cast[1]);
}

/* BT2's song n as this game's music number: its own songs are added ones (tools/songs.py); without them, one of this
   game's. */
static s32 song(s32 n) {
    s32 own = Port_Bt2Song(n);
    return own >= 0 ? own : n % 20;
}
/* -e stage music time rule team -i zeni item item -c file ? ? (level, seven items) x 3 difficulties */
static s32 sLevel; /* the game level chosen in the story menu, 0..2 */
void Bt2Story_SetLevel(s32 level) { sLevel = level; }
/* BT2 rates its opponents 0..4 for each game level (all 4 at the third); this game's computer has 30 levels, its own
   settings are 0, 6, 13, 21 and 29. The rating of the first game level says who is stronger than whom, and each game
   level adds a step: 0..12, 5..17, 10..22. BT2's own third level would be 29 for everybody. */
/* Round 189: the level chosen for the story is one of the port's own (ct_band): Normal 13 to 17, Hard 21 to 23, Very
   hard 29; BT2's rating of the fighter (0 to 4) moves it inside its level only. */
s32 Bt2Story_CpuLevel(s32 rating, s32 level) {
    rating = rating < 0 ? 0 : rating > 4 ? 4 : rating;
    return level >= 2 ? 29 : level == 1 ? 21 + rating / 2 : 13 + rating;
}
static s32 Cmd_Fight(s32 phase, void *w) {
    s32 stage, bgm, time, i, n, rule, mates;
    s32 file[5], level[5], mine[5];
    if (!BEGIN(phase)) { return 1; }
    Gsc_FindOption('e');
    stage = Gsc_GetInt();
    bgm = Gsc_GetInt();
    time = Gsc_GetInt();
    rule = Gsc_GetInt();
    mates = Gsc_GetInt();
    mates = pick_team(mates < 1 ? 1 : mates > 5 ? 5 : mates, mine);
    Gsc_FindOption('i'); /* the money; the two items behind it are BT2's and are not given (OUTLINE.md) */
    sPart.money = Gsc_GetInt();
    if (sPart.money > 9999) { sPart.money = 9999; } /* (the result screen has four digits; 21 parts pay up to 21000 in BT2) */
    sPart.rule = rule;
    sPart.bgm = song(bgm);
    sPart.stage = stage;
    sStory.fight = 1;
    for (n = 0; n < 5 && Gsc_FindOptionN('c', n); n++) {
        file[n] = Gsc_GetInt();
        Gsc_GetInt(); Gsc_GetInt();
        level[n] = Bt2Story_CpuLevel(Gsc_GetInt(), sLevel); /* (then seven items, and both again for the other game levels) */
        Port_Bt2Log("game level, computer level", sLevel, level[n]);
    }
    Battle_ClearWork();
    BattleSetup_SetRule(0, 1, sPart.bgm, time, 3, stage, 0);
    /* Round 194: the fifth number lets a side transform, fuse and change fighter. With 0 the player could do none of
       it, while the computer went by its own rule (Port_CpuTransformOverride) and did. Bt2Story_FormInTime says which. */
    BattleSetup_SetSide(0, 0, 0, mates, 1, 0, 0, 0);
    BattleSetup_SetSide(1, 2, 0, n, 1, 0, 0, 0);
    for (i = 0; i < mates; i++) { set_member(0, i, mine[i], 0); }
    for (i = 0; i < n; i++) { set_member(1, i, file[i], level[i]); }
    sStory.mine = mine[0];
    sStory.foe = file[0];
    Port_Bt2Log("fight: stage, opponents", stage, n);
    return 1;
}

static void place(s32 who, Vec4 *pos, Vec4 *rot) {
    sJumped |= 1 << who;
    if (extra(who) >= 0) { Bt2Cast_Place(extra(who), pos, rot); Bt2Cast_Show(extra(who), !sStory.hidden[who]); }
}
/* Everybody the scene has not placed itself by its first frame stands on their spot. */
static void begin_scene(void) {
    Vec4 pos, rot;
    f32 *spot;
    s32 i;
    if (sStory.event) { /* its animations say where on the stage everybody is; a model at rest looks the other way */
        Vec4 zero = {0.0f, 0.0f, 0.0f, 1.0f}, turned = {0.0f, 3.14159265f, 0.0f, 0.0f};
        for (i = 0; i < CAST_MAX; i++) { if (sStory.obj[i] >= 0) { zero.z = i > 2 ? 0.0f : i == 1 ? -sSpread : sSpread; Bt2Cast_Place(sStory.obj[i], &zero, &turned); } }
        return;
    }
    for (i = 0; i < CAST_MAX; i++) {
        if (sStory.model[i] < 0 || sStory.placed[i] || sStory.spots == NULL || sStory.spot[i] < 0 || sStory.spot[i] >= SPOTS) { continue; }
        spot = sStory.spots[sStory.spot[i]];
        pos.x = spot[0]; pos.y = 0.0f; pos.z = spot[1]; pos.w = 1.0f;
        rot.x = rot.z = 0.0f; rot.y = Stg_CalcYaw(spot[0], spot[1], spot[2], spot[3]); rot.w = 1.0f;
        Port_Bt2Log("scene character on a spot: who, spot", i, sStory.spot[i]);
        place(i, &pos, &rot);
    }
}
static s32 Cmd_Place(s32 phase, void *w) {
    Vec4 pos, rot;
    s32 who;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        pos.x = Gsc_GetFloat(); pos.y = Gsc_GetFloat(); pos.z = Gsc_GetFloat(); pos.w = 1.0f;
        rot.x = DEG2RAD(Gsc_GetFloat()); rot.y = DEG2RAD(Gsc_GetFloat()); rot.z = DEG2RAD(Gsc_GetFloat()); rot.w = 1.0f;
        if (who < 0 || who >= CAST_MAX) { return 1; }
        sStory.placed[who] = 1;
        place(who, &pos, &rot);
    }
    return 1;
}

/* who x y z, then who rx ry rz: the same in two commands, always one right after the other */
static s32 Cmd_PlaceAt(s32 phase, void *w) {
    s32 who, i;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        for (i = 0; i < 3 && who >= 0 && who < CAST_MAX; i++) { sStory.at[who][i] = Gsc_GetFloat(); }
    }
    return 1;
}
static s32 Cmd_Turn(s32 phase, void *w) {
    Vec4 pos, rot;
    s32 who;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        if (who < 0 || who >= CAST_MAX) { return 1; }
        pos.x = sStory.at[who][0]; pos.y = sStory.at[who][1]; pos.z = sStory.at[who][2]; pos.w = 1.0f;
        rot.x = DEG2RAD(Gsc_GetFloat()); rot.y = DEG2RAD(Gsc_GetFloat()); rot.z = DEG2RAD(Gsc_GetFloat()); rot.w = 1.0f;
        sStory.placed[who] = 1;
        place(who, &pos, &rot);
    }
    return 1;
}
/* who on: the shadow on the ground */
static s32 Cmd_Shadow(s32 phase, void *w) {
    s32 who;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        if (extra(who) >= 0) { Bt2Cast_Shadow(extra(who), Gsc_GetInt()); }
    }
    return 1;
}
/* who: the halo of the dead */
static s32 Cmd_Halo(s32 phase, void *w) {
    s32 who;
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        if (extra(who) >= 0) { Bt2Cast_Halo(extra(who)); }
    }
    return 1;
}
/* who on: battle-damaged from here on. This game has a model of its own for that: made with the others, it takes the
   first one's place. */
static s32 Cmd_Damage(s32 phase, void *w) {
    s32 who, obj, res;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        if (Gsc_GetInt() == 0 || who != sStory.swapWho || sStory.swapObj < 0 || extra(who) < 0) { return 1; }
        obj = sStory.obj[who]; res = sStory.res[who];
        Bt2Cast_Follow(sStory.swapObj, obj);
        sStory.obj[who] = sStory.swapObj; sStory.res[who] = sStory.swapRes;
        Bt2Cast_Remove(&obj, &res);
        sStory.swapObj = sStory.swapRes = -1;
    }
    return 1;
}
/* file: a cry of BT2's, not waited for */
static s32 Cmd_Cry(s32 phase, void *w) {
    SKIPPED(phase)
    if (BEGIN(phase)) { Voice_PlayDefault(1, BT2_FILE(Gsc_GetInt())); }
    return 1;
}

static s32 Cmd_Show(s32 phase, void *w) {
    s32 who, on;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        on = Gsc_GetInt();
        if (who >= 0 && who < CAST_MAX) {
            sStory.hidden[who] = !on;
        }
        if (extra(who) >= 0) { Bt2Cast_Show(extra(who), on); }
    }
    return 1;
}

static s32 Cmd_Move(s32 phase, void *w) {
    s32 *work = w, who, type, loop;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        who = Gsc_GetInt();
        type = Gsc_GetInt();
        loop = Gsc_FindOption('l') != 0;
        work[0] = extra(who);
        if (work[0] < 0) { return 1; }
        if (sStory.hidden[who]) { /* (as in BT2: a move brings a hidden character back) */
            sStory.hidden[who] = 0;
        }
        Bt2Cast_Show(work[0], 1);
        play_extra(who, type, loop);
        return loop || !Gsc_FindOption('w');
    }
    return phase == GSC_PHASE_UPDATE && !Bt2Cast_IsPlaying(work[0]);
}

/* x y z rx ry rz [-l seconds [-w]]: the camera at once, or moving there */
static s32 Cmd_Camera(s32 phase, void *w) {
    BtlScriptCam *cam = &gBtlScript.cam;
    Vec4 pos, rot, from, fromRot;
    s32 i;
    SKIPPED(phase)
    if (BEGIN(phase)) {
        cam->active = 0; cam->time = 0; cam->index = 0;
        pos.x = Gsc_GetFloat(); pos.y = Gsc_GetFloat(); pos.z = Gsc_GetFloat(); pos.w = 1.0f;
        rot.x = DEG2RAD(Gsc_GetFloat()); rot.y = DEG2RAD(Gsc_GetFloat()); rot.z = DEG2RAD(Gsc_GetFloat()); rot.w = 1.0f;
        if (!Gsc_FindOption('l')) {
            Port_Bt2Cut();
            BtlFacade_SetFixedCamera(&pos, &rot);
            return 1;
        }
        for (i = 8; i >= 0; i--) { cam->key[i].flags = 0; }
        BtlFacade_GetFixedCamera(&from, &fromRot);
        Vec4_Copy(&cam->key[0].pos, &from);
        Vec4_Copy(&cam->key[0].rot, &fromRot);
        cam->key[0].time = 0.0f;
        cam->key[0].flags = 1;
        cam->key[1].time = Gsc_GetFloat();
        Vec4_Copy(&cam->key[1].pos, &pos);
        Vec4_Copy(&cam->key[1].rot, &rot);
        cam->key[1].flags = 1;
        cam->active = 1;
        return !Gsc_FindOption('w');
    }
    return phase == GSC_PHASE_UPDATE && !cam->active;
}

static s32 Cmd_Shake(s32 phase, void *w) {
    if (BEGIN(phase)) { BtlFacade_ShakeCamera(phase == GSC_PHASE_BEGIN_ABORT ? 0.0f : Gsc_GetFloat()); }
    return 1;
}

static s32 Cmd_Song(s32 phase, void *w) {
    s32 n;
    if (BEGIN(phase)) {
        n = Gsc_GetInt();
        Port_Bt2Log("scene song: BT2's, ours", n, song(n));
        if (sStory.song != n) { Bgm_Play(PORT_BGM_FILE(song(n))); }
        sStory.song = n;
    }
    return 1;
}
static s32 Cmd_Sound(s32 phase, void *w) {
    if (phase == GSC_PHASE_BEGIN) { Snd_PlaySe(BANK_FIGHT, Gsc_GetInt()); }
    return 1;
}

/* The effects on a character, this game's own ones: BT2's program calls the same modules. */
extern s32 EftAura_Command(s32 objId, s32 cmd);
extern s32 EftAura_IsVisible(s32 objId);
extern void Port_Bt2Stand(void); /* the auras go by the camera alone in the in-between pictures */
extern void Port_Bt2Light(void); /* the light stays in one piece in the in-between pictures */
extern s32 EftShotFx_Start(s32 objId, u8 kind);
extern s32 EftTransform_Start(void *req);
extern s32 EftTransform_Flash(void);
extern s32 EftTransform_End(void);
enum { FX_AURA, FX_LIGHTNING, FX_VANISH, FX_FUSION, FX_TRANSFORM, FX_LANDING, FX_RAYS = 7, FX_DUST }; /* BT2's numbers in an event's shots */
typedef struct RayArg { Vec4 pos; s32 color[4]; f32 life, length, width, inner, jitter; s32 mode, count, id, blend, space, delay, fade, kill, unk[3]; } RayArg; /* eft_t.h EftRayArg */
extern void *EftRay_Create(void *arg);
extern s32 EftRay_Kill(void *task);
extern void EftGndDust_SpawnLanding(s32 id, Vec4 *pos, Vec4 *normal, f32 bright);
static s32 sRing, sRingOf; /* a ring of dust is due in so many frames (the pose it belongs to comes after the shot's cut), under whom */
extern void BtlCharApi_GetNodePos(s32 id, s32 node, Vec4 *out);
static void *sRays;
extern s32 EftBolt_Enable(s32 id);
extern s32 EftBolt_Disable(s32 id);
static s32 sPowerAge;
static s32 sPower; /* Cell gathers his strength: frames since then */
static s32 sOrbAt[2]; /* the age at which the ball begins in Gohan's and in Cell's hand, 0: not yet */
static s32 sGather; /* Gohan does, for his beam */
static f32 sGatherLight; /* how bright it is around him, 0 to 1 */
extern s32 EftCharge_Scene(s32 objId, s32 side, s32 on); /* eft_r.c: this game's own charge-up */
static void power(s32 on) {
    if (on && sPower == 0) { sPower = 1; if (extra(1) >= 0) { float v[3] = { 1.0f, 1.0f, 0.0f }; Port_Bt2Beams(1029, v); if (v[0] > 0.0f) { Port_Bt2Log("charge-up: started, with", EftCharge_Scene(extra(1), (s32)v[1], 1), extra(1)); } } }
    if (!on && sPower != 0) { sPower = 0; EftCharge_Scene(0, 0, 0); }
}
static void effect(s32 kind, s32 who, s32 mode, s32 on) {
    static const RayArg kRays = { { 256.0f, 224.0f, 0.0f, 1.0f }, { 192, 192, 192, 112 }, 10.0f, 600.0f, 7.0f, 40.0f, 0.3f, 1, 36, 0, 1, 1, 0, 0, 0, { 0, 0, 0 } };
    RayArg rays;
    Vec4 pos, foot;
    s32 req[2];
    s32 id = extra(who);
    if (id < 0 || Port_Bt2Fast()) { return; }
    Port_Bt2Log(on ? "effect on: kind, who" : "effect off: kind, who", kind, who);
    if (sStory.event == 659 && who == 1 && (kind == FX_AURA || kind == FX_LIGHTNING) && !(kind == FX_LIGHTNING && on)) { power(on && mode == 1); }
    switch (kind) {
    case FX_AURA:
        EftAura_Command(id, on ? 0 : 7);
        if (on && mode == 1) { EftAura_Command(id, 2); } /* a burst */
        if (on && mode == 2) { EftAura_Command(id, 4); } /* at its peak at once */
        break;
    case FX_LIGHTNING:
        if (sStory.event == 659 && who <= 1) { break; } /* body_lightning */
        if (on) { EftBolt_Enable(id); } else { EftBolt_Disable(id); }
        break;
    case FX_VANISH:
        EftShotFx_Start(id, on ? 0 : 1);
        break;
    case FX_LANDING: /* dust around somebody who comes down */
        BtlCharApi_GetNodePos(id, 0xB, &pos);
        foot.x = foot.y = foot.z = 0.0f;
        foot.w = 1.0f;
        if (on) { EftGndDust_SpawnLanding(id, &pos, &foot, 1.0f); }
        break;
    case FX_DUST: /* a low ring of small dust clouds from between the feet; the stage's own puff is so large that it stood across the picture */
        if (on) { sRing = 4; sRingOf = id; }
        break;
    case FX_RAYS: /* rays from the edges of the picture, as with a hard blow */
        rays = kRays;
        if (sRays != NULL) { EftRay_Kill(sRays); }
        sRays = on ? EftRay_Create(&rays) : NULL;
        break;
    case FX_FUSION:
    case FX_TRANSFORM:
        req[0] = id;
        req[1] = kind == FX_FUSION ? 2 : 0;
        if (on) { EftTransform_Start(req); } else { EftTransform_Flash(); EftTransform_End(); }
        break;
    }
}
/* -a who mode, -t who, -T who: aura, vanishing, transformation */
static s32 Cmd_EffectOn(s32 phase, void *w) {
    s32 who;
    if (phase != GSC_PHASE_BEGIN) { return 1; }
    if (Gsc_FindOption('a')) { who = Gsc_GetInt(); effect(FX_AURA, who, Gsc_GetInt(), 1); }
    if (Gsc_FindOption('t')) { effect(FX_VANISH, Gsc_GetInt(), 0, 1); }
    if (Gsc_FindOption('T')) { effect(FX_TRANSFORM, Gsc_GetInt(), 0, 1); }
    return 1;
}
static s32 Cmd_EffectOff(s32 phase, void *w) {
    if (phase != GSC_PHASE_BEGIN) { return 1; }
    if (Gsc_FindOption('a')) { effect(FX_AURA, Gsc_GetInt(), 0, 0); }
    if (Gsc_FindOption('t')) { effect(FX_VANISH, Gsc_GetInt(), 0, 0); }
    if (Gsc_FindOption('T')) { effect(FX_TRANSFORM, Gsc_GetInt(), 0, 0); }
    return 1;
}
/* The attacks of the narrated events: effects -1 and -2 of a shot. BT2's program has a routine for each, which puts an
   attack from the event's own file (command 4007) in the place of a fighter's and starts it: the player's place, whom it
   aims at, how large, how many seconds, how fast, the node it is held at. The animations say when it begins, is fired and
   ends. Here the attack is this game's own with the number BT2's file names (fighter, slot). Goku's Kaioken, the first of
   654 and 655, is an aura and no attack (tools/cast.py). */
/* hold: how far from its target's middle it stops and stays (below 0: that part of the way, where two meet); 0: it flies on. */
extern int Port_Bt2Attack(int which, float *v);
extern unsigned long long Port_Bt2Skip(int which, unsigned long long skip);
extern s32 BtlObjAnim_TestEvent(void *obj, u64 mark);
extern void *BtlObj_Get(s32 id);
/* start: frames (30 a second) from the script's command to its first light, 0: with the animation's mark; stay: frames from
   the throw until all its light is gone, 0: as long as this game's attack lasts; skip: bit n leaves out the n-th piece of its
   light, one BT2's attack does not have; fire: frames from the command to the throw, 0: with the animation's mark; rise: how
   far above its target it flies; wide: its size in the shots from afar, 0: the same. */
typedef struct Bt2Attack { s32 event, kind, player, chara, slot, target; f32 size, time, speed; s32 node; f32 hold; s32 start, stay; u64 skip; s32 fire; f32 rise, wide; } Bt2Attack;
static const Bt2Attack kAttack[] = {
    { 655, -2, 1,  31, 3,  0, 1.0f,  10.0f,  0.4f, 31, 0.0f, 158 },
    { 656, -1, 0,  37, 3,  1, 0.9f, 100.0f, 14.0f, 31, 60.0f, 146, 33, 0x570, 333, 60.0f, 0.65f },
    { 656, -2, 1,  91, 4,  0, 3.0f, 100.0f,  2.0f, 3, 60.0f },
    { 657, -1, 0,  94, 2,  1, 0.15f,   1.0f, 40.0f, 23 },
    { 658, -1, 0,  51, 2,  1, 1.0f,   1.9f,  8.0f, 45, 0.0f, 768 },
    { 659, -1, 1, 108, 4,  0, 0.3f, 100.0f, 10.0f, 31, -0.5f, 100, 0, 0x14ffc302 }, /* Solar Kamehameha; without what it is charged with (they have a charge-up), and 14, which comes out behind the dome */
    { 659, -2, 0,  16, 4,  1, 0.3f, 100.0f, 10.0f, 31, -0.5f, 15, 0, 0x4516fff822 }, /* (piece 2 of both: a flare at the palm in every second picture) */
    { 661, -1, 0,   3, 4,  1, 0.9f, 300.0f,  3.0f, 3, 90.0f },
};
static struct { const Bt2Attack *attack; u32 *pack; u8 data[2][0x400]; s32 who, flying, near, age, fired, seen, seenNode, there; f32 eye; Vec4 head; } sAttack[3]; /* by player; 2: the light where two beams meet (659) */
#define DOME 2
#define DOME_CHR 1
#define DOME_SLOT 3 /* what Cell does not use; it is filled with the Spirit Bomb: slot 4 of Goku's files */
#define DOME_FILE 3
#define DOME_FROM 4
static struct { u32 *pack; u8 data[0x400]; s32 building; } sBomb;
#define DOME_SKIP 0x3dff7fff6ULL /* only its skin and its lightning: the rest of it has purple halos, which the ground cuts */
static s32 dice(s32 n);
static void *sClash; /* below */
static s32 sBurst;
static s32 sSee[3];
static s32 sShotNo; /* counts the camera's shots */
static s32 sShotIs; /* the event's number of the one that plays */
extern f32 DemoCam_GetLength(void);
extern void DemoCam_EvalAnim(void *pose, f32 time);
extern f32 DemoCam_GetTime(void);
extern f32 DemoCam_GetLength(void);
#define CUT_HIT 17 /* Cell is hit */
#define CUT_OVER 19 /* he is gone */
static s32 sHaze; /* what is drawn now is over everything */
static s32 sOnGround; /* what is drawn now may go under the ground: rings, the light on the ground */
static s32 sCut; /* counts what is seen in an event: the camera's shots and the cuts inside them, from its first attack on */
extern f32 sqrtf(f32 x);
static s32 sCutAt; /* the first attack's frame at the last cut */
/* Cell and Gohan stand further apart than in BT2 as long as both beams are there: Gohan, and Goku behind him, back one way,
   Cell the other; each shot's camera goes with whom it shows, and further away where it shows both. */
static s32 sSpreadNew;
extern void DemoCam_UpdateNow(void);
#define BLAST_LANDS 90 /* the frame of Cell's shot in which BT2's animation has him jerk forward; then he looks round */
#define BLAST_FLY 9
extern f32 atan2f(f32 y, f32 x);
static void spread_out(void) {
    float v[3] = { 30.0f, 0.0f, 0.0f };
    f32 want;
    s32 i;
    Port_Bt2Beams(1013, v);
    want = sStory.event == 659 && sAttack[0].attack != NULL && sAttack[0].who >= 0 && sCut < 13 ? v[0] : 0.0f;
    if (want == sSpread) { return; }
    sSpread = want;
    sSpreadNew = 1;
    for (i = 0; i < 3; i++) {
        Vec4 at = { 0.0f, 0.0f, 0.0f, 1.0f }, turned = { 0.0f, 3.14159265f, 0.0f, 0.0f };
        at.z = i == 1 ? -want : want;
        if (extra(i) >= 0) { Bt2Cast_Place(extra(i), &at, &turned); }
    }
}
void Bt2Story_Camera(f32 *v) { /* btl_demo_cam.c: x, y, z, then the angles */
    f32 k;
    if (!sStory.active || sStory.event != 659) { return; }
    if (sSpread == 0.0f || sCut > 12) { return; }
    switch (sCut) {
    case 5: case 10: v[2] -= sSpread; break;
    case 4: k = v[2] / 45.0f; v[2] += sSpread * (k > 1.0f ? 1.0f : k < -1.0f ? -1.0f : k); break;
    case 8: case 11: k = 1.0f + 0.6f * sSpread / 75.0f; v[0] *= k; v[2] *= k; v[1] *= sCut == 8 ? k : 1.0f + 0.3f * sSpread / 75.0f; break;
    default: v[2] += sSpread; break;
    }
}
static void find_cuts(void) {
    static f32 was[6], last;
    f32 cam[8], go = 0.0f;
    s32 i;
    if (sAttack[0].attack == NULL || sAttack[0].who < 0 || sAttack[0].age == 0 || DemoCam_GetLength() <= 0.0f) { /* (loaded long before anyone attacks) */
        sCut = 0;
        last = 0.0f;
        was[0] = 1.0e6f; /* the next picture is a new one */
        return;
    }
    DemoCam_EvalAnim(cam, DemoCam_GetTime());
    for (i = 0; i < 3; i++) { go += (cam[i] - was[i]) * (cam[i] - was[i]); was[i] = cam[i]; }
    go = sqrtf(go);
    if (go - last > 4.0f && last < 4.0f) { sCut++; sCutAt = sAttack[0].age; Port_Bt2Log("camera cut, attack's frame", sCut, sAttack[0].age); }
    last = go;
}
/* Cell against Gohan: how big each one's light and the clash between them are from each cut of the camera on (0: gone), so
   that the beams fill the shots from afar and the two are still seen in the near ones. */
extern int Port_Bt2Beams(int cut, float v[3]);
static const struct { s32 cut; f32 size[2], clash; } kBeams[] = { /* size: Cell's, Gohan's */
    { 0, { 0.095f, 0.055f }, 0.0f }, /* (larger, they fill the screen where they pass the camera) */
    { 7, { 0.045f, 0.025f }, 0.0f }, /* (as wide in the picture as in 12) */
    { 8, { 0.58f, 0.36f }, 0.16f },
    { 9, { 0.095f, 0.06f }, 0.0f },
    { 11, { 0.56f, 0.32f }, 0.16f },
    { 12, { 0.052f, 0.04f }, 0.0f },
    { 13, { 0.1f, 0.065f }, 0.0f },
    { 14, { 0.03f, 0.03f }, 0.0f },
    { 15, { 0.05f, 0.058f }, 0.0f },
    { 16, { 0.0005f, 0.14f }, 0.0f },
    { CUT_HIT, { 0.0f, 0.0f }, 0.0f }, /* both beams are gone: Bt2Clash_Swallow */
};
static f32 beam_size(s32 what) { /* 0 Cell's, 1 Gohan's, 2 the clash */
    float v[3] = { 0.3f, 0.3f, 0.3f };
    s32 i;
    for (i = 0; i < (s32)(sizeof(kBeams) / sizeof(kBeams[0])); i++) {
        if (kBeams[i].cut <= sCut) { v[0] = kBeams[i].size[0]; v[1] = kBeams[i].size[1]; v[2] = kBeams[i].clash; }
    }
    Port_Bt2Beams(sCut, v);
    return v[what];
}
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *out, Vec4 *v, f32 scale);
/* Krillin's end (657): BT2 has an attack for it which this game has not, so it is a hit and then a blast of a fight. */
typedef struct BlastArg { Vec4 pos, dir; s32 id, obj, unk[2]; } BlastArg; /* eft_v.h EftImpactArg */
extern s32 EftImpact_SpawnBlast(BlastArg *arg, f32 scale, f32 rise);
static void krillin(void) {
    BlastArg arg;
    float v[13] = { 1.0f, 1.0f, 0.4f, 0.4f };
    s32 id = extra(1);
    void *obj;
    if (sStory.event != 657 || id < 0 || (obj = BtlObj_Get(id)) == NULL) { return; }
    Port_Bt2Attack(3, v);
    memset(&arg, 0, sizeof(arg));
    BtlCharApi_GetNodePos(id, 3, &arg.pos);
    arg.dir.y = -1.0f;
    arg.dir.w = 1.0f;
    arg.obj = id;
    if (BtlObjAnim_TestEvent(obj, 0x200)) { arg.id = (s32)v[0]; EftImpact_SpawnBlast(&arg, v[2], 0.0f); }
    if (BtlObjAnim_TestEvent(obj, 0x400)) { sBurst = 1; arg.id = (s32)v[1]; EftImpact_SpawnBlast(&arg, v[3], 0.0f); }
}
extern void EftShot_DestroyChar(s32 chr);
extern void EftShot_CreateChar(s32 chr);
extern void EftShot_Start(void *arg);
extern void *gEftShot;
extern void *File_LoadSync(s32 id, void *buf, s32 arg);
/* 659: the light in BT2's own effect file for this event (its command 4007). Its pictures are packed as this game's are; the
   rest of it has another format, so Bt2Clash_Flare (eft_n.c) puts them together. Without the file the old streaks are drawn. */
#define FLARE_FILE 2143
typedef struct FlareTex { u64 tex0; void *image; s32 unkC; } FlareTex; /* eft_ae.h EftAeTex */
typedef struct FlareSet { FlareTex tex[4]; s32 count, pad; } FlareSet; /* EftAeTexSet4 */
extern void EftTexSet_Load4(FlareSet *set, void *pack);
extern u64 EftVram_AddTex(FlareTex *tex, s32 tcc, s32 tfx);
extern void Bt2Clash_Textures(const u64 *tex);
extern int Port_Bt2HasFile(int n);
static struct { u32 *file; FlareSet set[4]; } sFlare;
extern void Bt2Clash_Swell(f32 much, f32 fast, s32 age, f32 front);
static void load_flare(void) {
    static const u8 kSection[4] = { 4, 17, 18, 32 }; /* the sections with the pictures that are used */
    u32 *part;
    s32 i;
    if (sFlare.file != NULL || !Port_Bt2HasFile(FLARE_FILE) || (sFlare.file = File_LoadSync(BT2_FILE(FLARE_FILE), NULL, 0)) == NULL) { return; }
    part = (u32 *)((u8 *)sFlare.file + sFlare.file[1]);
    part = (u32 *)((u8 *)part + part[1]); /* the first of its two attacks: both have the same */
    for (i = 0; i < 4; i++) { EftTexSet_Load4(&sFlare.set[i], (u8 *)part + part[1 + kSection[i]]); }
    Port_Bt2Log("flare ready: pictures", sFlare.set[2].count, sFlare.set[3].count);
}
static void flare_pictures(void) { /* they have to be asked for before every picture that is drawn */
    static const u8 kWhich[6][2] = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 2, 1 }, { 3, 0 }, { 3, 3 } }; /* FL_* of eft_n.c: set, number */
    u64 tex[6];
    s32 i;
    if (sFlare.file == NULL || sStory.event != 659 || sCut < 1 || sCut > CUT_OVER) { Bt2Clash_Textures(NULL); return; }
    for (i = 0; i < 6; i++) { tex[i] = EftVram_AddTex(&sFlare.set[kWhich[i][0]].tex[kWhich[i][1]], 1, 0); }
    Bt2Clash_Textures(tex);
}
static void copy_entry(void *to, u32 *file, s32 n) { memcpy(to, (u8 *)file + file[n], file[n + 1] - file[n] < 0x400 ? file[n + 1] - file[n] : 0x400); }
static void load_attacks(void) {
    static Bt2Attack mine[2];
    Bt2Attack *a;
    float v[13];
    u32 *model;
    s32 i, p, n;
    for (i = 0; i < (s32)(sizeof(kAttack) / sizeof(kAttack[0])); i++) {
        p = kAttack[i].player;
        if (kAttack[i].event != sStory.event || gEftShot == NULL || sAttack[p].attack != NULL) { continue; }
        a = &mine[p];
        *a = kAttack[i];
        n = Port_Bt2Attack(-a->kind, v);
        a->skip = Port_Bt2Skip(-a->kind, a->skip);
        if (n > 0) { a->chara = (s32)v[0]; }
        if (n > 1) { a->slot = (s32)v[1]; }
        if (n > 2) { a->size = v[2]; }
        if (n > 3) { a->time = v[3]; }
        if (n > 4) { a->speed = v[4]; }
        if (n > 5) { a->node = (s32)v[5]; }
        if (n > 6) { a->target = (s32)v[6]; }
        if (n > 7) { a->hold = v[7]; }
        if (n > 8) { a->start = (s32)v[8]; }
        if (n > 9) { a->stay = (s32)v[9]; }
        if (n > 10) { a->fire = (s32)v[10]; }
        if (n > 11) { a->rise = v[11]; }
        if (n > 12) { a->wide = v[12]; }
        model = File_LoadSync(0x590 + a->chara * 10, NULL, 0);
        if (model == NULL) { continue; }
        copy_entry(sAttack[p].data[0], model, 0x18); /* its techniques, then its skills */
        copy_entry(sAttack[p].data[1], model, 0x19);
        Heap_Free(model);
        sAttack[p].pack = File_LoadSync(0x599 + a->chara * 10, NULL, 0);
        if (sAttack[p].pack == NULL) { continue; }
        if (sStory.event == 659 && p == DOME_CHR && sBomb.pack == NULL && (model = File_LoadSync(0x590 + DOME_FILE * 10, NULL, 0)) != NULL) {
            copy_entry(sBomb.data, model, 0x18);
            Heap_Free(model);
            sBomb.pack = File_LoadSync(0x599 + DOME_FILE * 10, NULL, 0);
        }
        if (sStory.event == 659) { load_flare(); }
        sAttack[p].who = -1;
        sAttack[p].attack = a;
        EftShot_DestroyChar(p);
        EftShot_CreateChar(p);
        Port_Bt2Log("attack ready: kind, fighter", a->kind, a->chara);
    }
}
static void free_attacks(void) {
    s32 p;
    sSpread = 0.0f;
    Bt2Clash_Textures(NULL);
    if (sFlare.file != NULL) { Heap_Free(sFlare.file); }
    sFlare.file = NULL;
    if (sBomb.pack != NULL) { Heap_Free(sBomb.pack); }
    sBomb.pack = NULL;
    for (p = 0; p < 2; p++) {
        if (sAttack[p].pack != NULL) { Heap_Free(sAttack[p].pack); }
        sAttack[p].pack = NULL;
    }
    /* Nothing of it is left for the next time: an old throw would turn the sky blue from the start, and an old dome would take the
       place of Gohan's attack in this game's list of two, who then never fired. */
    memset(sAttack, 0, sizeof(sAttack));
    sAttack[0].who = sAttack[1].who = sAttack[DOME].who = -1;
    sClash = NULL;
    sBurst = sCut = sCutAt = sSee[2] = 0;
}
static void start_attack(s32 kind, s32 who) {
    struct { s32 chr, slot, unk8, unkC; f32 time, speed, turn; } arg;
    const Bt2Attack *a;
    s32 p;
    for (p = 0; p < 2; p++) {
        a = sAttack[p].attack;
        if (a == NULL || a->kind != kind || extra(who) < 0) { continue; }
        sAttack[p].who = who;
        sAttack[p].flying = sAttack[p].near = sAttack[p].age = sAttack[p].fired = sAttack[p].there = 0;
        sAttack[p].eye = 0.0f;
        arg.chr = p;
        arg.slot = a->slot;
        arg.unk8 = arg.unkC = 0;
        arg.time = a->time;
        arg.speed = a->speed;
        arg.turn = 0.0f;
        EftShot_Start(&arg);
    }
}
/* The technique effects (eft_g.c, eft_h.c, eft_k.c, btl_capi_a.c) ask here. */
s32 Bt2Story_AttackPack(s32 player, s32 slot, void **pack) {
    if (player < 0 || player > 1 || sAttack[player].attack == NULL) { return 0; }
    if (sStory.event == 659 && player == DOME_CHR && slot == DOME_SLOT) { *pack = sBomb.pack != NULL ? (u8 *)sBomb.pack + sBomb.pack[DOME_FROM + 1] : NULL; return 1; }
    *pack = slot == sAttack[player].attack->slot ? (u8 *)sAttack[player].pack + sAttack[player].pack[slot + 1] : NULL;
    return 1;
}
/* eft_g.c: the slot whose data a slot is made with */
s32 Bt2Story_SlotData(s32 player, s32 slot, s32 begins) {
    sBomb.building = begins && sStory.event == 659 && player == DOME_CHR && slot == DOME_SLOT && sBomb.pack != NULL && sAttack[player].attack != NULL;
    return sBomb.building ? DOME_FROM : slot;
}
void *Bt2Story_AttackData(s32 player, s32 skill) {
    if (sBomb.building && skill == 0) { return sBomb.data; }
    return player >= 0 && player < 2 && sAttack[player].attack != NULL ? sAttack[player].data[skill] : NULL;
}
void Bt2Story_AttackSetup(s32 player, void *def) { /* EftShotParam, eft_h.h */
    s8 *node = (s8 *)def + 0x0E;
    s16 *frame = (s16 *)((u8 *)def + 0x16);
    s32 i;
    if (Bt2Story_AttackData(player, 0) == NULL) { return; }
    *(f32 *)((u8 *)def + 0x30) = sAttack[player].attack->size;
    for (i = 0; i < 6; i++) {
        frame[i] = -1; /* the animation has the times */
        node[i] = sAttack[player].attack->node;
    }
}
static s32 attack_of(s32 objId) { /* its attack, -1: none */
    s32 p;
    for (p = 0; p < 3; p++) {
        if (sAttack[p].attack != NULL && objId >= 0 && extra(sAttack[p].who) == objId) { return p; }
    }
    return -1;
}
s32 Bt2Story_PlayerOf(s32 objId) { /* whose file its attack is from */
    s32 p;
    if (objId < 2) { return objId; }
    p = attack_of(objId);
    return p < 0 ? 0 : p == DOME ? DOME_CHR : p;
}
static s32 sShooter; /* 1: the dome is being started */
s32 Bt2Story_ShooterOf(s32 player) {
    if (sShooter) { return extra(sAttack[DOME].who); }
    return Bt2Story_AttackData(player, 0) != NULL && extra(sAttack[player].who) >= 0 ? extra(sAttack[player].who) : player;
}
s32 Bt2Story_Attacking(s32 objId) { return attack_of(objId) >= 0; }
s32 Bt2Story_Calm(s32 objId) { /* eft_u_b.c: the light of the beams' struggle does not flicker */
    float v[3] = { 1.0f, 0.0f, 0.0f };
    if (sStory.event == 659 && sPower != 0 && objId >= 0 && objId == extra(1)) { return 2; } /* his charge-up */
    if (sStory.event == 659 && sGather != 0 && objId >= 0 && objId == extra(0)) { return sCut == 6 ? 4 : 3; } /* (before the blue sky gold is muddy) */
    if (sStory.event != 659 || !Bt2Story_Attacking(objId)) { return 0; }
    if ((objId == extra(1) && !sAttack[1].fired) || (objId == extra(0) && !sAttack[0].fired)) { return 4; } /* what they charge their beams with (Gohan's: until his aura is there, sGather) */
    Port_Bt2Beams(1023, v);
    return v[0] > 0.0f;
}
s32 Bt2Story_TargetOf(s32 objId) {
    return Bt2Story_Attacking(objId) ? extra(sAttack[attack_of(objId)].attack->target) : -1;
}

/* An attack that waits at its target ends with the event, not with the move of the one who threw it. */
s32 Bt2Story_Holds(s32 objId) {
    return Bt2Story_Attacking(objId) && sAttack[attack_of(objId)].attack->hold > 0.0f;
}
extern f32 DemoCam_GetLength(void);
extern void DemoCam_EvalAnim(void *pose, f32 time);
extern f32 DemoCam_GetTime(void);
/* The events of an attack (eft_k.h EFT_TECH_EVT_*) with the scene's own times. */
s32 Bt2Story_AttackEvents(s32 objId, s32 events) {
    s32 p;
    if (!Bt2Story_Attacking(objId)) { return events; }
    p = attack_of(objId);
    if (p == DOME && sAttack[p].fired) { return 0; }
    if (sAttack[p].attack->hold > 0.0f) { events &= 2 | 4; } /* it lasts though the one who threw it is done */
    if ((events & 6) && sAttack[p].seen != sAttack[p].age) {
        sAttack[p].seen = sAttack[p].age;
        Port_Bt2Log("attack: event, frame", events, sAttack[p].age);
    }
    if (sAttack[p].attack->start > 0) {
        s32 start = sAttack[p].attack->start;
        events &= ~2;
        if (sStory.event == 659 && p == 1) { start = sCut < 5 ? 0x7FFF : sCut == 5 ? sCutAt + 1 : 0; } /* as his own shot begins: its rays and the ball that grows were over before he was seen */
        if (sStory.event == 659 && p == 0) { start = sOrbAt[0] > 0 ? sOrbAt[0] : 0x7FFF; } /* once his hand is back at his hip */
        if (sAttack[p].age >= start && sAttack[p].age < start + 3) { events |= 2; Port_Bt2Log("attack: started, frame", sAttack[p].who, sAttack[p].age); }
    }
    if (sAttack[p].attack->fire > 0) {
        events &= ~4;
        if (sAttack[p].age >= sAttack[p].attack->fire && sAttack[p].age < sAttack[p].attack->fire + 3) { events |= 4; }
    }
    if (sStory.event == 659 && sAttack[p].fired && beam_size(p == 0) <= 0.0f) { events |= 0x400; } /* its light is over */
    if ((events & 4) && sAttack[p].fired == 0) { sAttack[p].fired = sAttack[p].age; }
    if (sAttack[p].attack->stay > 0 && sAttack[p].fired && sAttack[p].age >= sAttack[p].fired + sAttack[p].attack->stay) { events |= 0x400; }
    return events;
}
/* The node an attack is held at: the animation's mark has it, unless the scene begins it without one. */
s32 Bt2Story_AttackNode(s32 objId, s32 mark, s32 node) {
    s32 p;
    if (!(mark & 0x600) || !Bt2Story_Attacking(objId)) { return node; }
    p = attack_of(objId);
    if (node != 0 && sAttack[p].seenNode != node) {
        sAttack[p].seenNode = node;
        Port_Bt2Log("attack: held at node, frame", node, sAttack[p].age);
    }
    return sAttack[p].attack->start > 0 ? sAttack[p].attack->node : node;
}
#define CELL_RAYS 1 /* the piece of his charge that is the rays out of his ball */
#define CHARGE_SKIP_CELL 0x670000ULL /* pieces of this game's light for a charge that are left out; Cell's: glows and balls that turned white, gold and violet in his hand (he has draw_charge's blue one) */
#define CHARGE_SKIP_GOHAN 0x3000ULL /* a golden glow: his Kamehameha began yellow */
/* eft_h.c asks it of every piece n of an attack's light */
s32 Bt2Story_SkipsPart(s32 objId, s32 n, s32 kind, s32 phase, s32 begins) {
    s32 p;
    if (!Bt2Story_Attacking(objId)) { return 0; }
    p = attack_of(objId);
    if (begins) { Port_Bt2Log("attack: light piece, kind and phase", n, kind * 10 + phase); }
    if (sStory.event == 659 && p != DOME && !sAttack[p].fired) { /* what it is charged with; it ends as the beam is fired */
        if (p == 0 && kind >= 9 && (n == 5 || n == 12 || n == 13)) { return 1; } /* (of his charge-up, EftCharge_Scene: it goes by the same numbers) */
        if (p == 1 && sCut == 5 && sAttack[1].age >= 287 && n != CELL_RAYS) { return 1; } /* he thrusts his hands forward, and this follows them a frame late: only the ball and its rays go with them */
        return n < 64 && (Port_Bt2Skip(4 + (p == 0), p == 0 ? CHARGE_SKIP_GOHAN : CHARGE_SKIP_CELL) >> n) & 1;
    }
    return n < 64 && (sAttack[p].attack->skip >> n) & 1;
}
/* The size of one light piece: in a fight these attacks fill the whole picture, here both fighters and the dome are to be seen. */
static const struct { s32 p; u64 parts; f32 near, far; } kPieces[] = { /* far: the shots of the whole dome, 8 and 11 */
    { 1, 0x4ULL, 0.7f, 0.15f },      /* the Solar Kamehameha's flare: rays all around his palm; from afar it would cover him */
    { 1, 0x20ULL, 0.3f, 0.05f },     /* the glow behind it */
    { 1, 0x2400ULL, 1.0f, 0.0f },    /* the glow at the beam's end: the dome is there */
    { 0, 0x4ULL, 1.0f, 0.6f },       /* the Father-Son Kamehameha's flare: a fan of rays */
    { 0, 0x1000000ULL, 0.6f, 0.5f }, /* its lightning */
};
f32 Bt2Story_PartSize(s32 objId, s32 n) { /* eft_i.c */
    s32 i, p;
    f32 size = 1.0f;
    if (sStory.event != 659 || n >= 64 || !Bt2Story_Attacking(objId)) { return 1.0f; }
    p = attack_of(objId);
    if (p != DOME && !sAttack[p].fired) { /* of what it is charged with; Gohan's: the ring of fire around him, his ball */
        float v[3] = { 0.6f, 0.7f, 1.0f };
        Port_Bt2Beams(1084, v);
        if (p != 0) {
            float r[3] = { n == CELL_RAYS ? 1.7f : 1.0f, 0.0f, 0.0f }; /* the rays: about as long as Gohan's */
            Port_Bt2Beams(1200 + n, r);
            return sCut == 5 && sAttack[1].age >= 288 && n != CELL_RAYS ? 0.001f : r[0];
        }
        { f32 t = sOrbAt[0] > 0 ? (sAttack[0].age - sOrbAt[0]) / 36.0f : 0.0f; /* it grows with his ball: it began with a white blast all over the picture */
          t = t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t * t * (3.0f - 2.0f * t);
          return (n == 23 ? v[0] : n == 26 || n == 28 ? v[1] : v[2]) * (0.02f + 0.98f * t); }
    }
    for (i = 0; i < (s32)(sizeof(kPieces) / sizeof(kPieces[0])); i++) {
        float v[3] = { kPieces[i].near, kPieces[i].far, 0.0f };
        u64 parts = kPieces[i].parts;
        if (kPieces[i].p != p) { continue; }
        Port_Bt2Beams(1060 + i, v);
        if ((parts >> n) & 1) { size *= v[sCut == 8 || sCut == 11]; }
    }
    return size > 0.001f ? size : 0.001f;
}
/* All of an attack hangs on one node here, the hand. What belongs elsewhere: the ring of fire of Gohan's charge lies on the ground around his feet. */
static void cell_ball(Vec4 *pos, f32 *size);
s32 Bt2Story_BlueRays(s32 objId, Vec4 *pos) { /* eft_o.c: as they are drawn, where his ball is in this very picture */
    f32 size;
    if (!sStory.active || sStory.event != 659 || objId < 0 || objId != extra(1) || sAttack[1].attack == NULL || sCut < 4 || (sAttack[1].fired && sAttack[1].age - sAttack[1].fired > 15)) { return 0; } /* (the last of them fade as he fires) */
    if (pos != NULL && !sAttack[1].fired) { cell_ball(pos, &size); }
    return 1;
}
s32 Bt2Story_PartPlace(s32 objId, s32 n, Vec4 *pos) { /* eft_i.c */
    if (sStory.event == 659 && n == CELL_RAYS && objId >= 0 && objId == extra(1) && sAttack[1].attack != NULL && !sAttack[1].fired && sCut >= 4) { /* out of his ball, which is not between his palms */
        f32 size;
        cell_ball(pos, &size);
        return 1;
    }
    if (sStory.event != 659 || !Bt2Story_Attacking(objId) || objId != extra(0) || sAttack[0].fired || n != 23) { return 0; }
    BtlCharApi_GetNodePos(objId, 0, pos);
    pos->y -= 0.5f;
    pos->w = 1.0f;
    return 1;
}
/* The node its first light comes from, -1: as the animation says. */
s32 Bt2Story_StartNode(s32 objId) {
    s32 p;
    if (!Bt2Story_Attacking(objId)) { return -1; }
    p = attack_of(objId);
    return sAttack[p].attack->start > 0 ? sAttack[p].attack->node : -1;
}
extern f32 Bt2Clash_Push(s32 age);
extern f32 Bt2Clash_Jolt(s32 age);
extern f32 sinf(f32 x);
static void *sClash;
extern Vec4 *Bt2Clash_Eye(void);
static void palms(s32 id, Vec4 *out);
/* BT2 has the arms of those two tremble, the same three pictures over and over. All of a beam's light hangs on the hand, and
   so near the camera it would blink with it: for the light the hands (and the chests, which it aims by) are where they are on
   average over three pictures. */
static void steady(s32 objId, s32 node, Vec4 *pos) {
    static struct { Vec4 at[3]; s32 age; } was[2][3];
    s32 p, k = node == 31 ? 0 : node == 45 ? 1 : node == 3 ? 2 : -1, age;
    f32 x, y, z, d;
    if (k < 0 || !sStory.active || sStory.event != 659 || sCut < 5 || sCut > 16) { return; }
    p = objId == extra(0) ? 0 : objId == extra(1) ? 1 : -1;
    if (p < 0 || (p == 0 && !sAttack[0].fired)) { return; } /* (while Gohan thrusts his hand forward his ball has to keep up with it) */
    age = sAttack[0].age;
    { Vec4 *at = was[p][k].at;
      x = pos->x - at[0].x; y = pos->y - at[0].y; z = pos->z - at[0].z;
      d = x * x + y * y + z * z;
      if (d > 2.0f || age < was[p][k].age || age > was[p][k].age + 8) { at[0] = at[1] = at[2] = *pos; was[p][k].age = age; return; } /* another shot, or he moves */
      if (d > 0.0f || age > was[p][k].age + 1) { at[2] = at[1]; at[1] = at[0]; at[0] = *pos; was[p][k].age = age; }
      x = (at[1].x + at[2].x - 2.0f * at[0].x) * 0.3333333f; y = (at[1].y + at[2].y - 2.0f * at[0].y) * 0.3333333f; z = (at[1].z + at[2].z - 2.0f * at[0].z) * 0.3333333f; }
    d = sqrtf(x * x + y * y + z * z);
    if (d > 0.4f) { d = 0.4f / d; x *= d; y *= d; z *= d; }
    pos->x += x; pos->y += y; pos->z += z;
}
/* ... and what is fired leaves the palm of the hand that is bent up, not the wrist */
void Bt2Story_Steady(s32 objId, s32 node, Vec4 *pos) { /* btl_capi_a.c */
    steady(objId, node, pos);
    if (node == 31 && sStory.active && sStory.event == 659 && sCut >= 5 && sCut <= 16) {
        float v[3] = { 0.25f, 0.25f, 0.0f }; /* Gohan's, Cell's */
        s32 p = objId == extra(0) ? 0 : objId == extra(1) ? 1 : -1;
        if (p < 0 || !sAttack[p].fired) { return; }
        Port_Bt2Beams(1041, v);
        pos->y -= v[p];
    }
}
static void wave_to(s32 p, Vec4 *to);
static f32 eye_to_palms(s32 p) {
    Vec4 hand;
    palms(extra(sAttack[p].who), &hand);
    Vec3_Sub(&hand, &hand, Bt2Clash_Eye());
    return Vec3_Length(&hand);
}
#define DOME_BALL 20.0f /* the radius of the Spirit Bomb at size 1 */
static f32 dome_r(void) {
    s32 age = sAttack[DOME].age;
    float v[3] = { 0.0f, 0.0f, 0.0f };
    Port_Bt2Beams(1000, v); /* (a test's size) */
    return (v[0] > 0.0f ? v[0] : sCut == 8 ? 48.0f : 57.0f) * (1.0f + 0.025f * sinf(sAttack[0].age * 0.12f) + 0.05f * Bt2Clash_Jolt(sAttack[0].age)) * (age < 10 ? age * 0.1f : 1.0f);
}
static f32 surge(void) { /* the last push: 0 as the shot starts, 1 once the beam fills the picture */
    float v[3] = { 20.0f, 8.0f, 0.0f };
    f32 t;
    Port_Bt2Beams(1010, v);
    t = (sAttack[0].age - sCutAt - v[0]) / v[1];
    return t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t * t * (3.0f - 2.0f * t);
}
f32 Bt2Story_SizeOf(s32 objId) { /* eft_i.c */
    s32 p;
    if (!Bt2Story_Attacking(objId)) { return 1.0f; }
    p = attack_of(objId);
    if (sStory.event == 659) {
        f32 size, jolt = Bt2Clash_Jolt(sAttack[0].age), push = Bt2Clash_Push(sAttack[0].age);
        s32 since = sAttack[p].age - sAttack[p].fired;
        if (p == DOME) {
            if (sCut != 8 && sCut != 11) { return 0.001f; }
            return dome_r() / DOME_BALL * 0.85f; /* its own edge lies within the light around it (Bt2Clash_Dome) */
        }
        if (!sAttack[p].fired) { /* this game's own light for the charge: rings, golden streaks, thin lightning. In a fight (1) it whites out the scene, which is not darkened here (asked for 2026-12-25) */
            float v[3] = { 0.18f, 0.16f, 0.1f }; /* Cell's, Gohan's, both from afar */
            Port_Bt2Beams(1080, v);
            return v[sCut == 4 ? 2 : p == 0] / sAttack[p].attack->size;
        }
        size = beam_size(p == 0) / sAttack[p].attack->size;
        if (sCut == 15 && sAttack[p].age - sCutAt < 2) { return size * 0.02f; } /* he has just been put here: it still points where he was */
        size *= since < 5 ? 0.7f + since * 0.13f : since < 11 ? 1.35f - (since - 5) * 0.058f : 1.0f; /* it bursts out */
        if (p == 0 && sCut == 16) { /* the last push: it grows, but not over his face */
            f32 t = surge(), k = sAttack[0].age - sCutAt - 22;
            float v[3] = { 0.62f, 0.0f, 0.0f };
            Port_Bt2Beams(1007, v);
            v[1] = 0.12f;
            size = (v[1] + (v[0] - v[1]) * t + (k > 0.0f ? 0.0014f * k : 0.0f)) / sAttack[p].attack->size;
        }
        { f32 calm = sCut == 16 ? 0.25f : 1.0f; /* so near it fills the picture, which would blink */
          size *= 1.0f + calm * (0.025f * sinf(sAttack[p].age * 0.33f) + 0.015f * sinf(sAttack[p].age * 0.57f + 1.0f));
          if (sClash != NULL) { size *= 1.0f + calm * (0.09f * jolt + (p == 0 ? 0.14f : -0.14f) * push); } }
        return size;
    }
    return sAttack[p].attack->wide > 0.0f && sAttack[p].eye > 110.0f ? sAttack[p].attack->wide / sAttack[p].attack->size : 1.0f;
}
/* Where two beams meet (659): the light of this game's own beam struggle (eft_r.c), which is BT2's too. */
typedef struct SparkArg { Vec4 pos, dir; s32 kind; f32 scale; s32 obj, unk; } __attribute__((aligned(16))) SparkArg; /* EftClashSparkArg */
extern void *EftClashSpark_Create(SparkArg arg);
extern s32 EftClashSpark_SetPos(void *task, Vec4 *pos);
static Vec4 sClashPos;
extern void *gEftClashSparkList;
static void *sClash;
static void clash(void) {
    SparkArg arg;
    if (sAttack[0].attack == NULL || sAttack[1].attack == NULL || !sAttack[0].flying || !sAttack[1].flying || gEftClashSparkList == NULL) { return; }
    if (sAttack[0].attack->hold >= 0.0f || !sAttack[0].there || !sAttack[1].there) { return; }
    memset(&arg, 0, sizeof(arg));
    arg.pos.x = (sAttack[0].head.x + sAttack[1].head.x) * 0.5f;
    arg.pos.y = (sAttack[0].head.y + sAttack[1].head.y) * 0.5f;
    arg.pos.z = (sAttack[0].head.z + sAttack[1].head.z) * 0.5f;
    arg.pos.w = 1.0f;
    arg.scale = 1.0f;
    sClashPos = arg.pos;
    if (sClash == NULL) {
        BtlCharApi_GetNodePos(extra(sAttack[1].who), 3, &arg.dir);
        Vec3_Sub(&arg.dir, &arg.dir, &arg.pos);
        arg.obj = extra(sAttack[0].who);
        sClash = EftClashSpark_Create(arg);
        if (sStory.event == 659 && extra(6) >= 0) { /* the dome; Vegeta, who has no part in it, stands for its thrower */
static Bt2Attack dome = { 659, 0, DOME_CHR, 3, DOME_SLOT, 0, 0.3f, 300.0f, 10.0f, 3, 90.0f, 2, 0, 0, 5 };
            struct { s32 chr, slot, unk8, unkC; f32 time, speed, turn; } go = { DOME_CHR, DOME_SLOT, 0, 0, 300.0f, 10.0f, 0.0f };
            memset(&sAttack[DOME], 0, sizeof(sAttack[DOME]));
            dome.skip = Port_Bt2Skip(3, DOME_SKIP);
            sAttack[DOME].attack = &dome;
            sAttack[DOME].who = 6;
            sShooter = 1;
            EftShot_Start(&go);
            sShooter = 0;
        }
        Port_Bt2Log("beams meet: frames", sAttack[0].age, sAttack[1].age);
        return;
    }
    EftClashSpark_SetPos(sClash, &arg.pos);
}
extern void Bt2Clash_Draw(Vec4 *pos, s32 age, f32 core, f32 disc, f32 ribbons, f32 radius); /* eft_n.c */
/* core, disc, ribbons, radius; the core in the shots from nearby; this game's own clash light: from afar, from nearby */
static void clash_look(float v[13]) {
    static const float look[7] = { 0.0f, 0.5f, 1.3f, 85.0f, 0.0f, 0.5f, 0.3f };
    memcpy(v, look, sizeof(look));
    Port_Bt2Attack(4, v);
}
s32 Bt2Story_ClashIsOwn(void) { return sClash != NULL; }
f32 Bt2Story_SparkSize(void) {
    float v[13];
    clash_look(v);
    if (sStory.event == 659) { return beam_size(2); }
    return sAttack[0].eye > 110.0f ? v[5] : v[6];
}
extern Vec4 *Bt2Clash_Eye(void);
extern f32 Bt2Clash_Push(s32 age);
extern f32 Bt2Clash_Jolt(s32 age);
extern void Bt2Clash_Stream(Vec4 *from, Vec4 *way, s32 age, f32 len, f32 r0, f32 r1);
extern void Bt2Clash_Ground(Vec4 *pos, f32 ground, f32 r);
extern void Bt2Clash_Swallow(Vec4 *to, s32 age, f32 strong, f32 pale, f32 open, s32 close);
extern void Bt2Clash_Wisps(s32 id, Vec4 *way, s32 age, f32 strong);
extern void Bt2Clash_Dome(Vec4 *pos, Vec4 *along, s32 age, f32 r, f32 q, f32 strong, f32 dense, f32 shell, f32 ground);
extern void Bt2Clash_Halo(Vec4 *from, Vec4 *to, s32 age, f32 w, s32 near);
extern void Bt2Clash_Glow(Vec4 *pos, s32 age, f32 r, f32 strong);
extern void Bt2Clash_Rays(Vec4 *pos, s32 age, f32 len, f32 strong);
extern void Bt2Clash_Spill(Vec4 *pos, s32 age, f32 r, f32 strong);
extern void Bt2Clash_Cover(Vec4 *from, Vec4 *to, s32 age, f32 w);
extern void Bt2Clash_Veil(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, f32 along, f32 low, f32 high);
extern void Bt2Clash_Skirt(Vec4 *from, Vec4 *way, f32 d, f32 w, f32 up);
extern void Bt2Clash_Burst(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, s32 behind);
extern s32 Bt2Clash_HasFlare(void);
extern void Bt2Clash_Flare(Vec4 *pos, Vec4 *way, s32 age, f32 r, f32 strong, f32 reach, f32 heart, s32 behind);
extern void Bt2Clash_BodyLight(Vec4 *at, f32 r, f32 strong);
extern void Bt2Clash_Core(Vec4 *pos, s32 age, f32 r, f32 strong);
extern void Bt2Clash_Haze(Vec4 *at, f32 wide, f32 high, Vec4 *color, f32 strong);
static s32 sHaze;
extern void Bt2Clash_Ball(Vec4 *pos, s32 age, f32 r);
extern void Bt2Clash_Arcs(Vec4 *pos, s32 age, f32 r, f32 ground, f32 strong);
extern void Bt2Clash_Power(s32 id, s32 age, f32 ground, f32 glow, f32 veil, s32 pale);
static void dome_at(Vec4 *pos, Vec4 *along) { /* the dome's middle: on the ground, shoved by whoever pushes; along: from Gohan to Cell */
    Vec4 a, b;
    f32 push = Bt2Clash_Push(sAttack[0].age) * 8.0f;
    BtlCharApi_GetNodePos(extra(sAttack[0].who), 3, &a);
    BtlCharApi_GetNodePos(extra(sAttack[1].who), 3, &b);
    Vec3_Sub(along, &b, &a);
    along->w = along->y = 0.0f;
    Vec3_Normalize(along, along);
    pos->x = (a.x + b.x) * 0.5f + along->x * push;
    pos->z = (a.z + b.z) * 0.5f + along->z * push;
    BtlCharApi_GetNodePos(extra(sAttack[0].who), 0, &a);
    pos->y = a.y - 3.0f;
    pos->w = 1.0f;
}
static void palms(s32 id, Vec4 *out) { /* between the hands, or the one that is held out */
    Vec4 other, way;
    BtlCharApi_GetNodePos(id, 31, out);
    BtlCharApi_GetNodePos(id, 45, &other);
    Vec3_Sub(&way, &other, out);
    if (Vec3_Length(&way) < 5.0f || (id == extra(1) && !sAttack[1].fired)) { /* (Cell keeps his ball between them as he thrusts them forward) */ out->x += way.x * 0.5f; out->y += way.y * 0.5f; out->z += way.z * 0.5f; }
    out->w = 1.0f;
}
extern void Bt2Clash_OnScreen(Vec4 *pos, s32 *out);
extern void Bt2Clash_Across(Vec4 *pos, Vec4 *n, Vec4 *x, Vec4 *y);
static s32 sSeeAt, sSee[3]; /* where Gohan's palms are in the picture (1/16 pixels), and how long ten units are there */
static f32 sSeeWay[2]; /* and which way his beam goes from there */
static void see_through(Vec4 *hand, Vec4 *way) {
    s32 at[4], up[4], to[4];
    f32 x, y, d;
    Vec4 pos = *hand;
    pos.w = 1.0f;
    Bt2Clash_OnScreen(&pos, at);
    pos.y -= 10.0f;
    Bt2Clash_OnScreen(&pos, up);
    pos.x = hand->x + way->x * 10.0f; pos.y = hand->y + way->y * 10.0f; pos.z = hand->z + way->z * 10.0f;
    Bt2Clash_OnScreen(&pos, to);
    x = to[0] - at[0]; y = to[1] - at[1];
    d = sqrtf(x * x + y * y);
    if (d < 1.0f) { return; }
    sSeeWay[0] = x / d; sSeeWay[1] = y / d;
    sSee[0] = at[0]; sSee[1] = at[1];
    sSee[2] = at[1] > up[1] ? at[1] - up[1] : up[1] - at[1];
    sSeeAt = sAttack[0].age;
}
/* eft_a.c, eft_b.c: how strong light is at a place in the picture. The last push fills it: from his palms on it is
   all there, over Gohan himself it fades. */
/* While they charge the light gets weaker from the chest of who is seen down to the ground: there it lay on it as a white patch. */
static s32 sPlain, sOwnLight; /* sOwnLight: the scene draws, with the places of this very picture */
void Bt2Story_Plain(s32 on) { sPlain = on; } /* eft_z.c: what is drawn now is dust, not light */
static f32 charge_low(s32 y) {
    static s32 age = -1, chest, foot;
    float v[3] = { 0.12f, 0.05f, 0.9f }; /* at the ground; from where to where: 0 the chest, 1 the ground */
    s32 p = sCut == 5;
    f32 t;
    if (sPlain || !sStory.active || sStory.event != 659 || sCut < 1 || sCut > 6 || sCut == 4 || sAttack[p].attack == NULL || sAttack[p].fired || extra(p) < 0) { return 1.0f; }
    if (age != sAttack[0].age) {
        Vec4 at, low;
        s32 a[4], b[4];
        age = sAttack[0].age;
        BtlCharApi_GetNodePos(extra(p), 3, &at);
        BtlCharApi_GetNodePos(extra(p), 0, &low);
        at.w = 1.0f;
        t = low.y - at.y; /* (his feet can be behind the camera) */
        low = at;
        low.y += 1.0f;
        Bt2Clash_OnScreen(&at, a);
        Bt2Clash_OnScreen(&low, b);
        chest = a[1];
        foot = a[1] + (s32)((b[1] - a[1]) * t);
    }
    if (foot <= chest) { return 1.0f; }
    Port_Bt2Beams(1083, v);
    t = ((f32)(y - chest) / (foot - chest) - v[1]) / (v[2] - v[1]);
    t = t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t * t * (3.0f - 2.0f * t);
    return 1.0f - (1.0f - v[0]) * t;
}
f32 Bt2Story_LightAt(s32 x, s32 y, s32 whole) { /* whole: a round light around that place, not a corner of a shape */
    float v[3] = { 0.1f, 0.0f, 10.0f }, w[3] = { 0.3f, 0.35f, 0.3f };
    f32 q, t, far;
    if (sCut >= 1 && sCut <= 6) {
        t = sCut <= 3 && !sOwnLight && !sPlain && sStory.active && sStory.event == 659 && sOrbAt[0] > 0 ? (sAttack[0].age - sOrbAt[0]) / 20.0f : 1.0f; /* the light of his charge comes up with his ball, not at once */
        return charge_low(y) * (t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t);
    }
    if (!sStory.active || sStory.event != 659 || sCut != 16 || sAttack[0].attack == NULL || sSee[2] <= 0 || sAttack[0].age - sSeeAt > 2) { return 1.0f; }
    Port_Bt2Beams(1008, v);
    Port_Bt2Beams(1011, w);
    q = ((x - sSee[0]) * sSeeWay[0] + (y - sSee[1]) * sSeeWay[1]) * 10.0f / sSee[2]; /* units past the palms */
    far = 2460.0f / sSee[2]; /* 1 once the camera has moved away; up close it is all there sooner, or no beam would be seen */
    far = far > 1.0f ? 1.0f : far;
    t = q > 0.0f ? (q > 1.5f ? 1.0f : q / 1.5f) : 0.0f; /* past his palms it is never less than this */
    q = (q - v[1]) / (v[2] * (w[1] + (1.0f - w[1]) * far));
    q = q < 0.0f ? 0.0f : q > 1.0f ? 1.0f : q * q * (3.0f - 2.0f * q);
    q = v[0] + (1.0f - v[0]) * q;
    if (q < w[2] * t) { q = w[2] * t; }
    if (whole && q < 1.0f) { q *= w[0]; }
    t = surge() * 3.0f; /* thin at first: then it does not cover him */
    t = t > 1.0f ? 1.0f : t;
    return 0.6f + (q - 0.6f) * t;
}
extern void Bt2Clash_Layer(Vec4 *pos, f32 k);
extern void Bt2Clash_Body(Vec4 *from, Vec4 *to, s32 age, f32 w);
static void dome_at(Vec4 *at, Vec4 *along);
static void draw_stream_in(s32 p);
extern void Bt2Clash_Axis(f32 y);
static void draw_stream(s32 p) {
    if (sClash != NULL && (sCut == 8 || sCut == 11)) { /* over the dome's glow, under its near side, which begins softly */
        Vec4 at, along;
        dome_at(&at, &along);
        Bt2Clash_Layer(&at, 1.25f);
    }
    draw_stream_in(p);
    Bt2Clash_Layer(NULL, 0.0f);
}
#define FACE_NODE 51
/* The light on whoever charges or throws a beam, drawn as soon as the fighters are there (btl_obj.c), before their outlines. */
static void light_body(Vec4 *at, Vec4 *face, f32 r, f32 strong) { /* r: for the way from there to his face as it is seen: a hand can be much closer to the eye than he is */
    Vec4 to, look, *eye = Bt2Clash_Eye();
    f32 d, on, far;
    Vec3_Sub(&look, at, eye);
    Vec3_Sub(&to, face, eye);
    d = Vec3_Length(&look);
    on = (look.x * to.x + look.y * to.y + look.z * to.z) / d;
    if (d < 0.5f || on < 0.5f) { return; }
    on = d / on;
    to.x = to.x * on - look.x; to.y = to.y * on - look.y; to.z = to.z * on - look.z;
    far = Vec3_Length(&to);
    far = far < d * 0.06f ? d * 0.06f : far > d * 0.3f ? d * 0.3f : far;
    r *= far;
    Bt2Clash_BodyLight(at, r, strong);
}
static void cell_ball(Vec4 *pos, f32 *size);
static f32 orb_grown(s32 p) { /* 0 to 1 */
    f32 t = sAttack[p].attack != NULL && sOrbAt[p] > 0 ? (sAttack[p].age - sOrbAt[p] + 1) / 50.0f : 0.0f;
    return t < 0.0f ? 0.0f : t > 1.0f ? 1.0f : t;
}
static f32 beam_up(s32 p, s32 since) { return (since < 8 ? since / 8.0f : 1.0f) * (1.0f + 0.04f * sinf(sAttack[p].age * 0.31f)); }
/* Strong at the hands, less over arms and chest, a rim on the head and the legs. The sky behind them stays as it is. It has to be
   found out here and not with the scene's other light: that comes later, and the first picture of every shot would go without it, dark. */
void Bt2Story_DrawBodyLight(void) {
    s32 p;
    if (!sStory.active || sStory.event != 659 || sCut < 5 || sCut >= CUT_HIT || DemoCam_GetLength() <= 0.0f) { return; }
    for (p = 0; p < 2; p++) {
        s32 id = sAttack[p].attack != NULL ? extra(sAttack[p].who) : -1;
        Vec4 at, face;
        if (id < 0 || BtlCharApi_IsHidden(id)) { continue; }
        BtlCharApi_GetNodePos(id, FACE_NODE, &face);
        if (!sAttack[p].fired) { /* the ball's, on his face, his arms and his chest */
            float f[3] = { 3.5f, 1.0f, 0.5f }; /* how wide, for the way from the ball to his face; how strong: Cell's, Gohan's */
            f32 grown = orb_grown(p), size;
            if (sCut != (p == 1 ? 5 : 6) || grown <= 0.0f) { continue; }
            if (p == 1) { cell_ball(&at, &size); } else { palms(id, &at); }
            Port_Bt2Beams(1214, f);
            light_body(&at, &face, f[0], (p == 1 ? f[1] : f[2]) * (grown > 1.0f ? 1.0f : grown) * (1.0f + 0.05f * sinf(sAttack[p].age * 0.35f)));
        } else { /* the beam's */
            float v[3] = { 2.2f, 0.22f, 0.7f }, w[3] = { 3.1f, 0.95f, 0.0f }; /* Gohan's, Cell's: how wide, for the way from his hands to his head; how strong; in 9, so much of it */
            if (extra(sAttack[p].attack->target) < 0 || beam_size(p == 0) < 0.01f || !(p == 1 ? sCut == 5 || sCut == 10 || sCut == 13 : sCut == 9 || ((sCut == 7 || sCut == 12) && !Bt2Clash_HasFlare()))) { continue; } /* (7, 12: the beam's light itself lies over them) */
            palms(id, &at);
            Port_Bt2Beams(1222, v);
            Port_Bt2Beams(1223, w);
            if (p == 1) { v[0] = w[0]; v[1] = w[1]; }
            light_body(&at, &face, v[0], v[1] * beam_up(p, sAttack[p].age - sAttack[p].fired) * (sCut == 9 ? v[2] : 1.0f));
        }
    }
}
static void cell_haze(s32 p, f32 d, s32 since) { /* violet, low behind him */
    float h[3] = { 0.55f, 0.13f, 0.28f }; /* how wide, how high, how strong */
    Vec4 violet = { 74.0f, 66.0f, 128.0f, 0.0f }, from, off;
    Port_Bt2Beams(1224, h);
    BtlCharApi_GetNodePos(extra(sAttack[p].who), 3, &off);
    Vec3_Sub(&from, &off, Bt2Clash_Eye());
    from.w = 0.0f;
    Vec3_Normalize(&from, &from);
    off.x += from.x * 9.0f; off.y += from.y * 9.0f; off.z += from.z * 9.0f; off.w = 1.0f;
    Bt2Clash_Haze(&off, d * h[0], d * h[1], &violet, h[2] * beam_up(p, since));
}
static void draw_stream_in(s32 p) { /* what stays at the palm once it is fired: the wave, up to where the game's beam is */
    Vec4 hand, way;
    f32 d, r;
    s32 id = extra(sAttack[p].who), since = sAttack[p].age - sAttack[p].fired;
    if (sAttack[p].attack == NULL || !sAttack[p].fired || id < 0 || beam_size(p == 0) < 0.01f || BtlCharApi_IsHidden(id) || sCut >= CUT_HIT || extra(sAttack[p].attack->target) < 0) { return; }
    palms(id, &hand);
    wave_to(p, &way);
    Vec3_Sub(&way, &way, &hand);
    way.w = 0.0f;
    Vec3_Normalize(&way, &way);
    { Vec4 far;
      Vec3_Sub(&far, &hand, Bt2Clash_Eye());
      d = Vec3_Length(&far); }
    r = beam_size(p == 0) * 22.0f;
    if (r > d * (p == 1 ? 0.2f : 0.15f)) { r = d * (p == 1 ? 0.2f : 0.15f); }
    r *= since < 5 ? 0.5f + since * 0.2f : 1.0f + 0.12f * Bt2Clash_Jolt(sAttack[0].age);
    sHaze = sCut == 8 || sCut == 16; /* (from afar the ground would cut a piece off) */
    { Vec4 end = sAttack[p].head;
      if (p == 0 && (sCut == 7 || sCut == 12) && sAttack[0].age - sCutAt <= 1) { wave_to(0, &end); } /* the first picture: its end is still the one of the shot before, and the beam forked */
      else
      if (!sAttack[p].flying) { end.x = hand.x + way.x * r * 9.0f; end.y = hand.y + way.y * r * 9.0f; end.z = hand.z + way.z * r * 9.0f; }
      if (sCut != 16) { Bt2Clash_Halo(&hand, &end, sAttack[p].age, r * (sCut == 12 ? 1.2f : p == 1 && (sCut == 8 || sCut == 11) ? 1.6f : 2.6f), p == 0 && (sCut == 7 || sCut == 12)); }
      if (sClash != NULL && (sCut == 8 || sCut == 11)) {
          float u[3] = { 0.62f, 0.62f, 0.0f }; /* Gohan's, Cell's: as wide as the white of the game's own beam */
          Port_Bt2Beams(1048, u);
          Bt2Clash_Body(&hand, &end, sAttack[p].age, r * u[p]);
      }
      if (p == 0 && (sCut == 7 || sCut == 12)) {
          float u[3] = { 0.75f, 0.034f, 0.0f };
          Port_Bt2Beams(1043, u);
          Bt2Clash_Cover(&hand, &end, sAttack[p].age, r * u[0]);
          { float swell[3] = { 0.32f, 0.1f, 0.85f }; /* its outline: how rough it is, how fast that runs, after how far it is open */
            Port_Bt2Beams(1251, swell);
            Bt2Clash_Swell(swell[0], swell[1], sAttack[p].age, swell[2]); }
          { float up[3] = { 1.15f, 0.0f, 0.0f }; /* the upper half: as much of the lower one */
            Port_Bt2Beams(1057, up);
            Bt2Clash_Skirt(&hand, &way, d, d * u[1], 0.0f);
            Bt2Clash_Skirt(&hand, &way, d, d * u[1], up[0]); }
      } }
    { /* size for the distance, strength, how far ahead of the palm; of Gohan's and of Cell's */
        float v[3] = { 0.39f, 1.0f, 0.5f }, w[3] = { 0.3f, 0.7f, 0.35f }, q[3] = { 0.3f, 0.85f, 0.75f }; /* (before them: Gohan's, Cell's; how large) */
        f32 k = p == 0 ? (sCut == 12 || sCut == 7 ? 0.8f : sCut == 9 ? 0.75f : sCut == 15 ? 0.6f : 0.0f) : (sCut == 5 || sCut == 13 ? 1.0f : sCut == 10 ? 0.9f : 0.0f);
        if (sCut == 7 || sCut == 12) { v[0] = 0.28f; v[1] = 0.4f; } /* its start lies in this light, and Goku stays clear */
        Port_Bt2Beams(1038, v);
        Port_Bt2Beams(1039, w);
        Port_Bt2Beams(1040, q);
        if (p == 1) { v[0] = w[0]; v[1] = w[1]; v[2] = w[2]; }
        k *= v[0] * d * (since < 6 ? 0.4f + since * 0.1f : 1.0f + 0.05f * Bt2Clash_Jolt(sAttack[0].age));
        if (k > 0.0f) {
            Vec4 mid = hand;
            mid.x += way.x * k * v[2]; mid.y += way.y * k * v[2]; mid.z += way.z * k * v[2];
            if (p == 1) { cell_haze(p, d, since); }
            {
            s32 both = p == 0 && (sCut == 7 || sCut == 12) && Bt2Clash_HasFlare(); /* Goku and Gohan: they are behind the light; a glow behind them was a halo around their heads */
            float soft[3] = { 0.18f, 0.065f, 0.0f }; /* the soft light of those two shots: behind them, before them; the flare's part behind them */
            Port_Bt2Beams(1226, soft);
            Bt2Clash_Burst(&mid, &way, sAttack[p].age, k, both ? soft[0] : v[1], Bt2Clash_HasFlare() ? 2 : 1);
            { /* as messy as BT2's, and with its own pictures */
                float f[3] = { 0.7f, 1.8f, 1.4f }, g[3] = { 0.5f, 1.3f, 1.6f }, over[3] = { 0.4f, 0.35f, 0.8f }, heart; /* Gohan's, Cell's: how large, how strong, how far; how much of it lies before them (third: before Goku and Gohan) */
                Port_Bt2Beams(1210, f);
                Port_Bt2Beams(1211, g);
                Port_Bt2Beams(1212, over);
                if (p == 1) { f[0] = g[0]; f[1] = g[1]; f[2] = g[2]; }
                heart = sCut == 9 ? 0.12f : both ? 0.115f : 0.45f; /* (both: Goku's face stays clear) */ /* (9: his fist is close to the eye, and it looked like a beam as thick as the picture) */
                if (sCut == 9) { f[0] *= 0.5f; }
                if (both) { over[0] = over[2]; }
                Bt2Clash_Flare(&mid, &way, sAttack[p].age, k * f[0], both ? f[1] * soft[2] : f[1], f[2], heart, 1);
                Bt2Clash_Flare(&mid, &way, sAttack[p].age, k * f[0], f[1] * over[p] * (sCut == 15 ? 0.0f : 1.0f), f[2], heart, both ? -1 : 0); /* (15: nothing lies over Goku's hand) */
            }
            Bt2Clash_Burst(&mid, &way, sAttack[p].age, k * q[2], both ? soft[1] : v[1] * q[p] * (p == 0 && sCut == 15 ? 0.3f : 1.0f), 0); /* (15: Goku's hand stays clear) */
            }
            if (p == 1) { /* it spills over his hand and his arm, as in BT2 */
                float u[3] = { 0.15f, 0.62f, 0.55f }; /* size for the distance; how strong; on along the beam */
                Port_Bt2Beams(1088, u);
                Bt2Clash_Veil(&hand, &way, sAttack[p].age, u[0] * d * (since < 6 ? 0.4f + since * 0.1f : 1.0f), u[1], u[2], 0.05f, 1.1f);
            }
            if (p == 0 && (sCut == 7 || sCut == 12)) { /* (15: Goku's open hand is beside the beam, nothing lies over it) */
                float u[3] = { 0.11f, 0.3f, 0.0f }; /* (the beam, the hand and Goku's lower hand melt into one light) size for the distance; on, low: its middle lies on the beam's, or the beam looks bent; Goku's face stays clear */
                float high[3] = { 1.5f, 2.2f, 0.0f }; /* up over Goku's upper hand: 12, 7 */
                Port_Bt2Beams(1042, u);
                Port_Bt2Beams(1055, high);
                Bt2Clash_Veil(&hand, &way, sAttack[p].age, u[0] * d * (sCut == 12 ? 1.0f : 0.8f) * (since < 6 ? 0.4f + since * 0.1f : 1.0f), 1.0f, u[1], u[2], high[sCut == 7]);
                if (extra(2) >= 0 && !BtlCharApi_IsHidden(extra(2))) { /* Goku's lower hand is not seen */
                    Vec4 a, b, none = { 0.0f, 0.0f, 0.0f, 0.0f };
                    s32 at[4], bt[4];
                    BtlCharApi_GetNodePos(extra(2), 31, &a);
                    BtlCharApi_GetNodePos(extra(2), 45, &b);
                    a.w = b.w = 1.0f;
                    Bt2Clash_OnScreen(&a, at);
                    Bt2Clash_OnScreen(&b, bt);
                    {
                        float m[3] = { 0.12f, 0.3f, 0.7f }; /* size, lower than the wrist, how much */
                        Vec4 under = bt[1] < at[1] ? a : b, off;
                        Port_Bt2Beams(1051, m);
                        under.y += m[1];
                        Vec3_Sub(&off, &under, Bt2Clash_Eye());
                        Bt2Clash_Veil(&under, &none, sAttack[p].age, m[0] * Vec3_Length(&off), m[2], 0.0f, 0.0f, 0.0f);
                    }
                }
            }
        }
    }
    if (sCut == 6) { /* where it leaves the palm */
        Vec4 mid = hand;
        mid.x += way.x * r * 1.8f; mid.y += way.y * r * 1.8f; mid.z += way.z * r * 1.8f;
        Bt2Clash_Glow(&mid, sAttack[p].age, r * 1.7f, 0.8f);
    }
    if (sCut == 16) { sHaze = 0; see_through(&hand, &way); return; } /* the game's own beam fills the picture */
    Bt2Clash_Stream(&hand, &way, sAttack[p].age, since < 8 ? r * (1.0f + since) : r * 9.0f, r * (p == 1 ? 1.0f : 0.75f), r * 1.25f);
    sHaze = 0;
}
f32 Bt2Story_Shake(void) { /* btl_demo_cam.c: the ground trembles while they push, radians */
    s32 age = sAttack[0].age;
    if (!sStory.active || sStory.event != 659 || !sAttack[0].flying || !sAttack[1].flying || sCut < 7 || sCut >= CUT_OVER || sCut == 14) { return 0.0f; }
    return (0.0005f + 0.0014f * Bt2Clash_Jolt(age)) * sinf(age * 0.9f);
}
extern void Bt2Clash_GroundGlow(Vec4 *pos, f32 ground, f32 r, f32 strong);
static f32 light_now(void);
static void ground_light(void) { /* the ground shines blue below the beams */
    float v[3] = { 1.0f, 1.0f, 0.0f };
    f32 k = light_now();
    Vec4 hand, way, foot;
    s32 p, id;
    if (k <= 0.01f || sCut >= CUT_HIT) { return; }
    Port_Bt2Beams(1015, v);
    for (p = 0; p < 2; p++) {
        id = sAttack[p].attack != NULL && sAttack[p].fired ? extra(sAttack[p].who) : -1;
        if (id < 0 || BtlCharApi_IsHidden(id)) { continue; }
        palms(id, &hand);
        wave_to(p, &way);
        Vec3_Sub(&way, &way, &hand);
        way.w = 0.0f;
        Vec3_Normalize(&way, &way);
        BtlCharApi_GetNodePos(id, 0, &foot);
        hand.x += way.x * 16.0f; hand.z += way.z * 16.0f;
        Bt2Clash_GroundGlow(&hand, foot.y, (sCut == 8 || sCut == 11 ? 70.0f : 46.0f) * v[1], (k > 1.0f ? 1.0f : k) * v[0]);
    }
}
extern void Bt2Clash_Round(Vec4 *pos);
static f32 ball_size(s32 p, f32 d) { /* as big in every shot, but never huge from afar (4: both of them from afar) */
    float v[3] = { 0.7f, 0.7f, 0.0f }; /* Cell's, Gohan's */
    f32 size = d * (p == 0 ? 0.18f : 0.15f);
    Port_Bt2Beams(1081, v);
    size *= v[p == 0];
    return sCut == 4 && size > 5.5f ? 5.5f : size > 10.0f ? 10.0f : size;
}
static void cell_ball(Vec4 *pos, f32 *size) { /* a little out of his palms and to the camera: his fingers cut it in pieces */
    float u[3] = { 0.45f, 1.5f, 0.0f };
    Vec4 chest, out, far;
    f32 on, d, near;
    s32 id = extra(sAttack[1].who);
    Port_Bt2Beams(1092, u);
    palms(id, pos);
    Vec3_Sub(&far, pos, Bt2Clash_Eye());
    d = Vec3_Length(&far);
    *size = ball_size(1, d);
    BtlCharApi_GetNodePos(id, 3, &chest);
    Vec3_Sub(&out, pos, &chest);
    out.y = out.w = 0.0f;
    on = Vec3_Length(&out);
    on = on > 0.1f ? *size * u[0] / on : 0.0f;
    pos->x += out.x * on; pos->z += out.z * on;
    near = *size * u[1];
    if (near > d * 0.45f) { near = d * 0.45f; }
    pos->x -= far.x * near / d; pos->y -= far.y * near / d; pos->z -= far.z * near / d;
    pos->w = 1.0f;
    *size *= (d - near) / d; /* as large as it was */
}
static void draw_charge(s32 p) {
    Vec4 pos;
    f32 grown, size;
    s32 objId = extra(sAttack[p].who);
    grown = orb_grown(p);
    if (sAttack[p].attack == NULL || sAttack[p].fired || grown <= 0.0f || objId < 0 || BtlCharApi_IsHidden(objId)) { return; }
    if (grown > 1.0f) { grown = 1.0f; }
    if (p == 0) {
        Vec4 far;
        palms(objId, &pos);
        Vec3_Sub(&far, &pos, Bt2Clash_Eye());
        size = ball_size(0, Vec3_Length(&far)) * grown;
    } else { /* blue under the light: on the yellow sky light alone turns white */
        float v[3] = { 0.8f, 0.95f, 0.9f }; /* how large, how strong; the light in it */
        Port_Bt2Beams(1089, v);
        cell_ball(&pos, &size);
        size *= grown;
        Bt2Clash_Round(&pos);
        if (sCut == 5 && Bt2Clash_HasFlare()) { v[1] *= 0.4f; } /* (up close it is white-hot: Bt2Clash_Core; the blue was a ring around that) */
        Bt2Clash_Glow(&pos, sAttack[p].age, size * v[0] * 1.5f, v[1] * 0.3f); /* (its edge fades out) */
        Bt2Clash_Glow(&pos, sAttack[p].age, size * v[0], v[1]);
        size *= v[2];
    }
    if (sCut != 4) { /* (from afar it is only a dot) */
        static const Vec4 none = { 0.0f, 0.0f, 0.0f, 0.0f };
        float f[3] = { 1.2f, 2.4f, 1.9f }; /* how large, how strong, how far */
        Vec4 still = none;
        Port_Bt2Beams(1213, f);
        Bt2Clash_Flare(&pos, &still, sAttack[p].age, size * f[0], f[1] * grown * (p == 0 ? 0.6f : 1.0f), f[2], 0.0f, 1);
    }
    Bt2Clash_Round(&pos);
    Bt2Clash_Ball(&pos, sAttack[p].age, size);
    if (sCut == 5 && p == 1) {
        float f[3] = { 1.15f, 0.9f, 0.0f }; /* how large, how strong */
        Port_Bt2Beams(1225, f);
        Bt2Clash_Core(&pos, sAttack[p].age, size * f[0], f[1] * grown);
    }
    if (sCut != 4) { /* its light on the hands and on him */
        float v[3] = { 4.2f, 0.26f, 0.0f }, w[3] = { 4.6f, 0.28f, 0.0f }; /* how wide, how strong: Gohan's, Cell's */
        Port_Bt2Beams(1096, v);
        Port_Bt2Beams(1097, w);
        if (p == 0) { Bt2Clash_Spill(&pos, sAttack[p].age, size * v[0], v[1] * grown); } else { Bt2Clash_Spill(&pos, sAttack[p].age, size * w[0], w[1] * grown); }
    }
    Bt2Clash_Round(NULL);
}
s32 Bt2Story_SoftRays(s32 objId, f32 *wide) { /* eft_o.c: the rays of what they charge with: 0: as in a fight; -1: none; else how strong * 256, and the haze around each: how wide, how strong */
    float v[3] = { 0.78f, 2.5f, 0.19f }, gone = 0.0f;
    s32 p = objId < 0 ? -1 : objId == extra(0) ? 0 : objId == extra(1) ? 1 : -1;
    if (!sStory.active || sStory.event != 659 || p < 0 || sAttack[p].attack == NULL || (p == 0 && sAttack[p].fired)) { return 0; }
    if (sAttack[p].fired) { /* Cell's: gone as soon as the beam is there */
        gone = (sAttack[p].age - sAttack[p].fired + 1) / 4.0f;
        if (gone >= 1.0f) { return -1; }
    }
    Port_Bt2Beams(1098, v);
    wide[0] = v[1]; wide[1] = v[2] * (1.0f - gone);
    return (s32)(v[0] * 256.0f * (1.0f - gone)) + 1;
}
/* As in BT2, the first shot with Goku begins in white light and he comes out of it. Under the subtitles (battle.c). */
void Bt2Story_DrawOpening(void) {
    float v[3] = { 16.0f, 40.0f, 0.0f }; /* until that frame, over at that one */
    f32 t = (f32)(sAttack[0].age - sCutAt);
    Fade white;
    if (!sStory.active || sStory.event != 659 || sAttack[0].attack == NULL || (sCut != 7 && sCut != 15)) { return; }
    if (sCut == 15) { v[0] = 1.0f; v[1] = 9.0f; } /* a flash, as BT2 has it there; the beam comes out of it */
    else { Port_Bt2Beams(1049, v); }
    if (t < 0.0f || t >= v[1]) { return; }
    t = t <= v[0] ? 1.0f : (v[1] - t) / (v[1] - v[0]);
    memset(&white, 0, sizeof(white));
    white.color[0] = white.color[1] = white.color[2] = 255.0f;
    white.color[3] = 128.0f * t * t * (3.0f - 2.0f * t);
    Fade_DrawRect(&white);
}
s32 Bt2Story_Tint(void) { /* fade.c: the pale light that Cell goes out in, 0 to 128 */
    s32 since = sAttack[0].age - sCutAt - 88;
    if (!sStory.active || sStory.event != 659 || sAttack[1].attack == NULL || sCut != CUT_HIT + 1 || since < 0) { return 0; }
    return since < 26 ? since * 128 / 26 : 128;
}
f32 Bt2Story_TintWhite(void) { /* and on to plain white: the next shot begins with that */
    f32 k = (sAttack[0].age - sCutAt - 106) / 13.0f;
    return k < 0.0f ? 0.0f : k > 1.0f ? 1.0f : k;
}
/* The light of the two beams on the scene: 0 to 1, more when they shove and in the last push. */
static f32 light_now(void) {
    s32 since;
    f32 k;
    if (!sStory.active || sStory.event != 659 || DemoCam_GetLength() <= 0.0f || sAttack[1].attack == NULL || !sAttack[1].fired || sCut >= CUT_OVER) { return 0.0f; }
    since = sAttack[1].age - sAttack[1].fired;
    k = (since < 14 ? since / 14.0f : 1.0f) * (0.9f + 0.02f * sinf(sAttack[1].age * 0.2f) + 0.12f * Bt2Clash_Jolt(sAttack[0].age));
    if (sCut == 16) { since = sAttack[0].age - sCutAt; k += since < 40 ? since * 0.01f : 0.4f; }
    { float v[3] = { 1.0f, 0.0f, 0.0f }; Port_Bt2Beams(1002, v); k *= v[0]; }
    return k;
}
/* Where the blue in the distance begins: so many steps on the ground that no border shows there, few among the hills and at the sky. */
#define BACK_STEPS 17
static f32 back_far(s32 n) {
    static const f32 kLast[3] = { 460.0f, 760.0f, 1500.0f };
    return n < BACK_STEPS - 3 ? 64.0f * powf(5.15f, n / (f32)(BACK_STEPS - 4)) : kLast[n - (BACK_STEPS - 3)]; /* 64 to 330 */
}
static f32 back_part(f32 far) { /* how much of it there is at that distance: all of it at the sky */
    static const f32 kFar[7] = { 60.0f, 90.0f, 130.0f, 200.0f, 330.0f, 600.0f, 1500.0f }, kAll[7] = { 0.0f, 0.08f, 0.18f, 0.3f, 0.45f, 0.65f, 1.0f };
    s32 i;
    for (i = 1; i < 6 && far > kFar[i]; i++) { }
    far = (far - kFar[i - 1]) / (kFar[i] - kFar[i - 1]);
    return kAll[i - 1] + (kAll[i] - kAll[i - 1]) * (far < 0.0f ? 0.0f : far > 1.0f ? 1.0f : far);
}
s32 Bt2Story_BackLight(s32 i, Vec4 *color, s32 *z) { /* stg_c.c: behind the fighters; further away the sky and the ground turn blue: first the orange goes, then blue comes, in every other step */
    f32 k = light_now(), more, less;
    float v[6] = { 175.0f, 88.0f, 0.0f, 0.0f, 14.0f, 62.0f };
    s32 blue, n, a, near = sCut == 8, steps = near ? 1 : BACK_STEPS, blues = near ? 1 : (BACK_STEPS + 1) / 2; /* as many in every picture of a shot: the smooth motion goes by that */
    f32 *out = &color->x;
    if (k <= 0.01f || i > steps + blues) { return 0; }
    color->w = 128.0f;
    if (i == steps + blues) { /* and the sky itself gets darker */
        float d[3] = { 26.0f, 30.0f, 26.0f };
        Port_Bt2Beams(1014, d);
        if (k > 1.0f) { k = 1.0f; }
        color->x = d[0] * k; color->y = d[1] * k; color->z = d[2] * k;
        *z = (s32)(12746.0f * 256.0f / 1500.0f);
        return 0x42;
    }
    Port_Bt2Beams(1003, v); Port_Bt2Beams(1004, v + 3);
    blue = i >= steps;
    n = blue ? (i - steps) * 2 : i;
    more = near ? 0.3f : back_part(back_far(n)); /* (8, from above: a border would lie across the ground as a band) */
    less = n == 0 ? 0.0f : back_part(back_far(n - (blue ? 2 : 1)));
    for (a = 0; a < 3; a++) { f32 q = v[blue * 3 + a] * k; out[a] = (f32)((s32)(q * more + 0.5f) - (s32)(q * less + 0.5f)); } /* whole levels, so that nothing is lost between the steps */
    *z = (s32)(12746.0f * 256.0f / (near ? 20.0f : back_far(n)));
    return blue ? 0x48 : 0x42;
}
void Bt2Story_ObjLight(Vec4 *at, Vec4 *dir, Vec4 *color) { /* btl_obj.c, gfxm_d_c.c: the light on a fighter who is there */
    f32 k = light_now(), best = 1.0e9f;
    s32 p;
    if (k <= 0.01f) { return; }
    if (color != NULL) {
        float v[3] = { 0.04f, 0.13f, 0.5f };
        Port_Bt2Beams(1005, v);
        color->x *= 1.0f + v[0] * k; color->y *= 1.0f + v[1] * k; color->z *= 1.0f + v[2] * k;
        if (color->x > 255.0f) { color->x = 255.0f; }
        if (color->y > 255.0f) { color->y = 255.0f; }
        if (color->z > 255.0f) { color->z = 255.0f; }
    }
    if (dir == NULL) { return; }
    for (p = 0; p < 2; p++) {
        Vec4 hand, way, to;
        f32 t, d;
        s32 id = sAttack[p].attack != NULL && sAttack[p].fired ? extra(sAttack[p].who) : -1;
        if (id < 0 || BtlCharApi_IsHidden(id)) { continue; }
        palms(id, &hand);
        wave_to(p, &way);
        Vec3_Sub(&way, &way, &hand);
        way.w = 0.0f;
        Vec3_Normalize(&way, &way);
        t = (at->x - hand.x) * way.x + (at->y - hand.y) * way.y + (at->z - hand.z) * way.z; /* the nearest place of the beam */
        t = t < 5.0f ? 5.0f : t > 60.0f ? 60.0f : t;
        to.x = hand.x + way.x * t - at->x; to.y = hand.y + way.y * t - at->y; to.z = hand.z + way.z * t - at->z; to.w = 0.0f;
        d = Vec3_Length(&to);
        if (d < best && d > 0.01f) {
            f32 q = k > 1.0f ? 0.85f : 0.85f * k;
            best = d;
            way = *dir;
            dir->x = way.x * (1.0f - q) + to.x / d * q; dir->y = way.y * (1.0f - q) + to.y / d * q; dir->z = way.z * (1.0f - q) + to.z / d * q;
        }
    }
    Vec3_Normalize(dir, dir);
    dir->w = 1.0f;
}
static void draw_clash(void) {
    float v[13];
    Vec4 pos;
    if (sAttack[0].attack == NULL) { return; }
    if (sStory.event == 659 && DemoCam_GetLength() > 0.0f) {
        if (sCut >= CUT_HIT && sCut < CUT_OVER && extra(sAttack[1].who) >= 0) { /* Gohan's beam swallows Cell */
            Vec4 way;
            s32 since = sAttack[0].age - sCutAt;
            f32 pale = 0.0f, d, open;
            BtlCharApi_GetNodePos(extra(sAttack[1].who), 3, &pos);
            { Vec4 far; /* first all light, then he shows in it; as wide as he is in the picture */
              Vec3_Sub(&far, &pos, Bt2Clash_Eye());
              d = Vec3_Length(&far);
              open = sCut == CUT_HIT ? 0.22f + 15.5f / d : 0.04f + 12.0f / d;
              if (since < (sCut == CUT_HIT ? 2 : 8)) { open = -1.0f; } /* closed (0 left a dark hole in the middle); he is so near that only his chest would be seen */
              else if (since < 14) { f32 k = sCut == CUT_HIT ? since * 0.1f - 0.1f : (since - 7) * 0.15f; open *= k > 1.0f ? 1.0f : k; } }
            BtlCharApi_GetNodePos(extra(sAttack[0].who), 3, &way);
            Vec3_Sub(&way, &pos, &way);
            way.w = 0.0f;
            Vec3_Normalize(&way, &way);
            if (sCut > CUT_HIT) { /* he stays whole and goes over into the light as he is carried away: horns, wings and feet first */
                float g[3] = { 62.0f, 108.0f, 0.25f }; /* from when to when; how far the light closes in on him */
                Port_Bt2Beams(1233, g);
                pale = (since - g[0]) / (g[1] - g[0]);
                pale = pale < 0.0f ? 0.0f : pale > 1.0f ? 1.0f : pale;
                open -= g[2] * pale;
                pale = pale * pale * (3.0f - 2.0f * pale);
            }
            Bt2Clash_Swallow(&pos, sAttack[1].age, 1.0f, pale, open, sCut > CUT_HIT && since < 16);
            Bt2Clash_Wisps(extra(sAttack[1].who), &way, sAttack[1].age, (sCut == CUT_HIT ? since / 30.0f : 1.0f) * (1.0f - pale));
        }
        if (beam_size(2) <= 0.0f) { return; }
    }
    if (sClash == NULL) { return; }
    clash_look(v);
    if (sStory.event == 659) {
        Vec4 at, along, foot;
        f32 r = dome_r(), q = 0.08f + 0.45f * Bt2Clash_Push(sAttack[0].age);
        float dense[3] = { 1.35f, 0.93f, 0.0f }; /* how strong: its glow beyond the rim, itself */
        Port_Bt2Beams(1024, dense);
        dome_at(&at, &along);
        BtlCharApi_GetNodePos(extra(sAttack[0].who), 0, &foot);
        sHaze = 1;
        Bt2Clash_Ground(&at, foot.y, r);
        sHaze = 0;
        { float c[3] = { 0.62f, 0.5f, 0.6f }; /* a ragged light behind it: size, strength; lightning over it */
          Vec4 none = { 0.0f, 0.0f, 0.0f, 0.0f }, mid = at;
          Port_Bt2Beams(1087, c);
          mid.y -= r * 0.25f;
          if (c[1] > 0.0f) { Bt2Clash_Burst(&mid, &none, sAttack[0].age, r * c[0], c[1], 1); }
          if (c[2] > 0.0f) { Bt2Clash_Arcs(&at, sAttack[0].age, r, foot.y, c[2]); } }
        Bt2Clash_Axis(sClashPos.y);
        Bt2Clash_Dome(&at, &along, sAttack[0].age, r, q, 1.0f, dense[0], dense[1], foot.y);
        at.x += along.x * q * r * 0.8f; at.z += along.z * q * r * 0.8f; at.y = sClashPos.y;
        sClashPos = at; /* the core sits in the seam */
        v[2] *= 0.95f;
        v[1] = 0.0f;
    }
    Bt2Clash_Draw(&sClashPos, sAttack[0].age, sAttack[0].eye > 110.0f ? v[0] : v[4], v[1], v[2], v[3]);
}
static void blast_spot(Vec4 *out);
extern void Bt2Clash_Gold(s32 on);
static void draw_blast(void) {
    Vec4 at, to, back = { 0.15f, -0.62f, -0.77f, 0.0f }; /* from above, over the picture's edge */
    s32 age = sAttack[0].age, t = age - sCutAt - BLAST_LANDS;
    f32 q;
    if (sCut != 13 || t < -BLAST_FLY || t >= 16 || extra(1) < 0) { return; }
    blast_spot(&to);
    Bt2Clash_Gold(1);
    sHaze = 1;
    if (t < 0) {
        q = -t * 1.5f;
        at.x = to.x + back.x * q; at.y = to.y + back.y * q; at.z = to.z + back.z * q; at.w = 1.0f;
        Bt2Clash_Stream(&at, &back, age, 7.0f, 0.5f, 0.1f);
        Bt2Clash_Ball(&at, age, 1.4f);
    } else {
        q = 1.0f - t / 16.0f;
        Bt2Clash_Glow(&to, age, 1.6f + 2.4f * (1.0f - q * q), 0.8f * q * q);
        if (t < 5) { Bt2Clash_Ball(&to, age, (2.0f + t * 0.3f) * (t < 2 ? 1.0f : (5 - t) * 0.33f)); }
    }
    sHaze = 0;
    Bt2Clash_Gold(0);
}
f32 Bt2Story_AuraSize(s32 objId) { /* eft_n.c: BT2's golden aura fills the picture around Cell */
    float v[3] = { 1.0f, 2.0f, 1.0f };
    if (!sStory.active || sStory.event != 659) { return 1.0f; }
    Port_Bt2Beams(1026, v);
    if (objId == extra(0) && sGather != 0) { return 1.45f; }
    return objId == extra(1) ? (sPower != 0 ? v[1] : v[0]) : v[2];
}
static void gather_light(void) { /* Gohan's, as Cell's, a little weaker */
    float v[3] = { 0.12f, 0.02f, 0.4f };
    Vec4 foot;
    s32 id = extra(0);
    if (id < 0 || sGatherLight <= 0.0f || BtlCharApi_IsHidden(id) || !Bt2Cast_Shown(id)) { return; }
    Port_Bt2Beams(1031, v); /* behind him, over him, lightning */
    BtlCharApi_GetNodePos(id, 0, &foot);
    Bt2Clash_Power(id, sAttack[0].age, foot.y + 1.0f, v[0] * sGatherLight, v[1] * sGatherLight, 1);
}
static void draw_power(void) {
    float v[3] = { 0.08f, 0.9f, 0.25f }, w[2] = { 1.0f, 0.2f };
    f32 k;
    Vec4 foot;
    s32 id = extra(1), beam = sAttack[1].attack != NULL && !sAttack[1].fired && (sCut == 4 || sCut == 5);
    if (id < 0 || BtlCharApi_IsHidden(id) || !Bt2Cast_Shown(id) || !EftAura_IsVisible(id)) { return; }
    Port_Bt2Beams(1027, v); /* the light behind him: in his aura, when he gathers his strength; over him */
    BtlCharApi_GetNodePos(id, 0, &foot);
    k = sPower != 0 ? (sPower < 20 ? sPower / 20.0f : 1.0f) : beam ? w[1] : 0.0f; /* w: his lightning; how much of all this before his beam */
    Bt2Clash_Power(id, sPowerAge++, foot.y + 1.0f, v[0] + (v[1] - v[0]) * k, v[2] * k, 0);
}
extern f32 BtlCharApi_GetHeight(s32 objId);
/* The last push tears at the picture: this game's own zoom blur, streaming away from Gohan, who stays sharp. BT2 has it there too. */
static void push_blur(void) {
    extern void StgBlur_SetPasses(s32 view, s32 passes);
    extern void StgBlur_SetScale(s32 view, f32 scale, f32 shiftX, f32 shiftY);
    extern void StgBlur_SetCenter(s32 view, Vec4 *center, s32 screenSpace);
    extern void StgBlur_SetColor0(s32 view, u32 rgba);
    extern void StgBlur_SetColor1(s32 view, u32 rgba);
    extern void StgBlur_SetColor2(s32 view, u32 rgba);
    extern void StgBlur_SetColor3(s32 view, u32 rgba);
    static s32 was;
    float v[3] = { 3.4f, 3.0f, 0.0f }, w[3] = { 14.0f, 90.0f, 126.0f }; /* how far; how strong: at him, half way, at the edges */
    f32 k = sStory.active && sStory.event == 659 && sCut == 16 && sAttack[0].attack != NULL ? surge() : 0.0f;
    s32 who = 0, dome = 0, warm = 0;
    s32 at[4];
    Vec4 pos;
    if (sStory.active && sStory.event == 659 && sCut >= 5 && sCut <= 15 && sCut != 14 && sAttack[0].attack != NULL && sAttack[1].attack != NULL) {
        /* as long as they push the picture is a little soft towards its edges, as in BT2, and jerks as a beam is fired */
        static const f32 kSoft[11] = { 1.0f, 1.0f, 1.0f, 0.8f, 1.0f, 1.0f, 0.8f, 0.7f, 0.8f, 0.0f, 0.8f };
        float s[3] = { 2.0f, 3.0f, 1.3f }, t[3] = { 0.0f, 26.0f, 74.0f }; /* how far, passes, how much more as it is fired; how strong: at him, half way, at the edges */
        s32 p = sCut == 5 || sCut == 10 || sCut == 13, since = sAttack[p].age - sAttack[p].fired;
        Port_Bt2Beams(1085, s);
        Port_Bt2Beams(1086, t);
        if (sAttack[p].fired) {
            who = sAttack[p].who;
            dome = sCut == 8 || sCut == 11;
            k = kSoft[sCut - 5] * (since < 5 ? since * 0.2f : 1.0f);
            if ((sCut == 5 || sCut == 6) && since < 16) { t[1] *= 1.0f + s[2] * (16 - since) / 16.0f; t[2] *= 1.0f + 0.6f * s[2] * (16 - since) / 16.0f; }
            v[0] = s[0]; v[1] = s[1];
            w[0] = t[0]; w[1] = t[1]; w[2] = t[2] > 126.0f ? 126.0f : t[2];
        }
    }
    if (k <= 0.0f && sStory.active && sStory.event == 659 && sCut >= 1 && sCut <= 6 && sCut != 4 && sAttack[sCut == 5].attack != NULL && extra(sAttack[sCut == 5].who) >= 0) {
        /* and a slight one already while they gather it, as in BT2: whoever does is sharp */
        float s[3] = { 1.7f, 3.0f, 1.0f }, t[3] = { 0.0f, 20.0f, 62.0f };
        Port_Bt2Beams(1218, s);
        Port_Bt2Beams(1219, t);
        who = sAttack[sCut == 5].who;
        k = s[2];
        v[0] = s[0]; v[1] = s[1];
        w[0] = t[0]; w[1] = t[1]; w[2] = t[2];
    }
    if (k <= 0.0f && sStory.active && sStory.event == 659 && sCut < CUT_OVER && extra(0) >= 0) { /* far too faint to be seen: the first picture it is drawn in has a grey square, as strong as the blur is. So it runs from the scene's beginning on, or that is seen as Gohan starts to charge */
        k = 1.0f;
        v[0] = 0.0f; v[1] = 1.0f;
        w[0] = w[1] = 0.0f; w[2] = 1.0f;
        warm = 1;
    }
    if (sStory.active && sStory.event == 659 && sCut == CUT_HIT + 1 && extra(sAttack[1].who) >= 0) { /* his outline softens in the light that carries him away */
        float s[3] = { 3.8f, 3.0f, 1.0f }, t[3] = { 84.0f, 90.0f, 96.0f };
        f32 on = (sAttack[0].age - sCutAt - 56) / 36.0f; /* (as he begins to go over into the light, and not before: BT2 shows him clearly all the way) */
        Port_Bt2Beams(1229, s);
        Port_Bt2Beams(1230, t);
        if (on > 0.0f && s[2] > 0.0f) {
            who = sAttack[1].who;
            k = s[2] * (on > 1.0f ? 1.0f : on);
            warm = 0;
            v[0] = s[0]; v[1] = s[1];
            w[0] = t[0]; w[1] = t[1]; w[2] = t[2];
        }
    }
    if (k <= 0.0f || extra(who) < 0) {
        if (was) { StgBlur_SetColor0(0, 0x808080); StgBlur_SetColor1(0, 0x808080); StgBlur_SetColor2(0, 0x808080); StgBlur_SetColor3(0, 0x808080); StgBlur_SetScale(0, 2.0f, 2.0f, 2.0f); StgBlur_SetPasses(0, 3); }
        was = 0;
        return;
    }
    was = 1;
    if (sCut == 16 && !warm) { Port_Bt2Beams(1036, v); Port_Bt2Beams(1037, w); }
    BtlCharApi_GetNodePos(extra(who), 3, &pos);
    if (dome) { Vec4 along; dome_at(&pos, &along); pos.y -= 12.0f; }
    pos.w = 1.0f;
    Bt2Clash_OnScreen(&pos, at);
    pos.x = (at[0] - 0x7000) / 4096.0f - 1.0f;
    pos.y = (at[1] - 0x7200) / 3584.0f - 1.0f;
    pos.x = pos.x < -0.7f ? -0.7f : pos.x > 0.7f ? 0.7f : pos.x;
    pos.y = pos.y < -0.6f ? -0.6f : pos.y > 0.6f ? 0.6f : pos.y;
    pos.z = sqrtf(1.0f - pos.x * pos.x - pos.y * pos.y);
    pos.w = 0.0f;
    StgBlur_SetPasses(0, (s32)v[1]);
    StgBlur_SetScale(0, v[0], v[0], v[0]);
    StgBlur_SetCenter(0, &pos, 1);
    StgBlur_SetColor0(0, (u32)(w[0] * k) << 24 | 0x808080);
    StgBlur_SetColor1(0, (u32)(w[1] * k) << 24 | 0x808080);
    StgBlur_SetColor2(0, (u32)(w[2] * k) << 24 | 0x808080);
    StgBlur_SetColor3(0, sCut == 16 ? 0x40808080 : (u32)(w[1] * k) << 24 | 0x808080);
}
void Bt2Story_DrawScene(void) { /* btl_scene.c: after the battle's own effects */
    s32 p;
    push_blur();
    if (sStory.active) { if (sStory.event != 0) { Port_Bt2Light(); } if (sStory.event != 659) { Port_Bt2Stand(); } }
    if (sStory.active && sStory.event) { /* nothing in between where the camera jumps, within a shot too */
        s32 since = sAttack[0].age - sCutAt;
        static Vec4 was;
        static f32 before;
        Vec4 *eye = Bt2Clash_Eye(), by;
        f32 far;
        s32 jump;
        Vec3_Sub(&by, eye, &was);
        by.w = 0.0f;
        far = Vec3_Length(&by);
        jump = far > 3.0f && far > before * 4.0f;
        was = *eye;
        before = far;
        if (jump || (sStory.event == 659 && ((sCut == 4 && since < 22) || ((sCut == CUT_HIT || sCut == CUT_HIT + 1) && since < 8)))) { Port_Bt2Cut(); } /* Gohan vs Cell: it flies past him, or through him */
    }
    if (!sStory.active || sStory.event != 659 || DemoCam_GetLength() <= 0.0f) { return; }
    sOwnLight = 1;
    gather_light();
    draw_power();
    sOnGround = 1;
    ground_light();
    sOnGround = 0;
    for (p = 0; p < 2; p++) { draw_charge(p); draw_stream(p); }
    sOnGround = 1;
    draw_clash();
    sOnGround = 0;
    draw_blast();
    sOwnLight = 0;
}
/* Dust and smoke of BT2's attacks, out of the puffs of this game's ground dust (eft_z.c): four at a time, `near` to `far` from pos. */
typedef struct PuffArg {
    Vec4 pos, dir, accel;
    u8 first[4], last[4];
    s8 obj, pool, blend, tex;
    s16 size, life, fade, spin, near, far;
    f32 grow, bright, speed, more, drag, pull, scale;
} __attribute__((aligned(16))) PuffArg; /* EftGndDustArg */
extern void *EftGndDust_Create(PuffArg *arg, s32 kind);
extern void *gEftGndDust;
static void puffs(Vec4 *pos, u32 first, u32 last, f32 size, f32 grow, s32 near, s32 far, f32 speed, s32 life, s32 fade, s32 blend, s32 pool, s32 tex) { /* colours: 0xRRGGBBAA, 0x80 = the picture's own */
    PuffArg arg;
    s32 i;
    if (gEftGndDust == NULL || Port_Bt2Fast()) { return; }
    memset(&arg, 0, sizeof(arg));
    arg.pos = *pos;
    arg.pos.w = arg.dir.w = arg.accel.w = 1.0f;
    arg.dir.y = -1.0f;
    arg.accel.y = 1.0f;
    for (i = 0; i < 4; i++) { arg.first[i] = first >> (24 - i * 8); arg.last[i] = last >> (24 - i * 8); }
    arg.obj = -1;
    arg.pool = pool;
    arg.tex = tex;
    arg.blend = blend;
    arg.size = (s16)size;
    arg.life = life;
    arg.fade = fade;
    arg.spin = 5;
    arg.near = near;
    arg.far = far;
    arg.grow = grow;
    arg.bright = arg.scale = 1.0f;
    arg.speed = speed;
    arg.drag = 0.94f;
    EftGndDust_Create(&arg, 0);
}
static u32 shade(u32 rgb, f32 bright, f32 alpha) {
    u32 r = (u32)((rgb >> 16 & 0xFF) * bright), g = (u32)((rgb >> 8 & 0xFF) * bright), b = (u32)((rgb & 0xFF) * bright);
    return (r > 255 ? 255 : r) << 24 | (g > 255 ? 255 : g) << 16 | (b > 255 ? 255 : b) << 8 | (u32)alpha;
}
/* 661: the ground the Spirit Bomb digs into */
static void bomb_dust(void) {
    float v[13] = { 380.0f, 0.01f, 60.0f, 25.0f, 0.35f, 60.0f, 28.0f, 0.0f, 6.0f, 0.62f, 80.0f, 2.0f }; /* size, growth, ring, spread, speed, life, fade, blend, every, bright, alpha, texture */
    Vec4 pos, foot;
    f32 x, z, d;
    if (sStory.event != 661 || sAttack[0].attack == NULL || !sAttack[0].there || extra(sAttack[0].attack->target) < 0) { return; }
    Port_Bt2Attack(5, v);
    if (sAttack[0].age % (s32)v[8] != 0) { return; }
    BtlCharApi_GetNodePos(extra(sAttack[0].attack->target), 0xB, &foot);
    x = (f32)dice(201) - 100.0f;
    z = (f32)dice(201) - 100.0f;
    d = x * x + z * z;
    if (d < 1.0f) { return; }
    pos = sAttack[0].head;
    pos.w = 0.0f;
    foot.y -= pos.y; /* from the bomb's middle to the ground */
    { Vec4 r = { x, 0.0f, z, 0.0f }; d = v[2] / Vec3_Length(&r); }
    pos.x += x * d;
    pos.z += z * d;
    pos.y += foot.y;
    puffs(&pos, shade(0x968664, v[9], v[10]), shade(0x8C7D5F, v[9], v[10] * 0.7f), v[0], v[1], 0, (s32)v[3], v[4], (s32)v[5], (s32)v[6], (s32)v[7], (sAttack[0].age / (s32)v[8]) & 1, (s32)v[11]);
}
/* 657: Krillin bursts, white at first, then fire in smoke */
static s32 sBurst;
static void burst_smoke(void) {
    float v[13] = { 100.0f, 0.05f, 12.0f, 3.0f, 34.0f, 0.0f, 3.0f, 1.0f, 0.6f, 80.0f }; /* size, growth, spread, speed, life, the fire's blend, texture, bright: fire, smoke, alpha */
    Vec4 pos;
    s32 id = extra(1), t = sBurst - 1;
    if (sBurst == 0 || id < 0) { return; }
    sBurst = sBurst < 60 ? sBurst + 1 : 0;
    if (t >= 8) { return; } /* (this game has 16 of these at a time) */
    Port_Bt2Attack(6, v);
    BtlCharApi_GetNodePos(id, 3, &pos);
    puffs(&pos, shade(0xF0DCA0, v[8] * 1.6f, v[9] * 0.5f), shade(0x6E5A3C, v[8], v[9]), v[0], v[1], (s32)(v[2] * 0.6f), (s32)(v[2] * 1.5f), v[3] * (0.7f + 0.09f * t), (s32)v[4], 12, 0, 1, (s32)v[6]);
    puffs(&pos, shade(0xFFFFE6, v[7], v[9]), shade(0xF09C3C, v[7], v[9] * 0.8f), v[0], v[1], 0, (s32)v[2], v[3] * (0.2f + 0.08f * t), (s32)v[4], 12, (s32)v[5], 0, (s32)v[6]);
}
/* The struggle of Cell and Gohan is heard as long as it is seen. BT2 plays its own recordings, one at a time (streamed voice
   1), and is silent before the last push and in it; these fill that, on the two streamed effects no scene uses. */
#define SND_RUMBLE BT2_FILE(2080) /* 18 seconds of beams against each other */
#define SND_BURST BT2_FILE(2081)  /* a beam breaks out */
#define SND_CLASH 0x8D30          /* this game's own struggle of beams (btl_char_flag_clash.c), 5 seconds */
#define SND_LOST 0x8D31           /* and its end */
static void scene_sound(s32 sound, s32 volume);
#define HUM 0x3F /* energy being gathered, 5 seconds */
static void kamehameha_sounds(s32 on) { /* gathering it and throwing it, as in a fight */
    static s32 hum, shot[2], cut;
    s32 p;
    if (!on || sStory.event != 659 || sAttack[0].attack == NULL || sAttack[0].who < 0) {
        if (hum) { Snd_StopSe(BANK_FIGHT, HUM); }
        hum = shot[0] = shot[1] = cut = 0;
        return;
    }
    if (!sAttack[0].fired || !sAttack[1].fired) {
        if (!hum && sOrbAt[0] > 0) { hum = 1; /* as his ball begins */ scene_sound(0x2E, 0x30); scene_sound(HUM, 0x20); }
        if (cut != sCut && sCut == 5) { Snd_StopSe(BANK_FIGHT, HUM); scene_sound(0x2E, 0x1E); scene_sound(HUM, 0x17); } /* (Cell's: a little quieter than Gohan's) */
        if (cut != sCut && sCut == 6) { scene_sound(HUM, 0x24); }
    }
    cut = sCut;
    for (p = 0; p < 2; p++) {
        if (shot[p] || !sAttack[p].fired) { continue; }
        shot[p] = 1;
        Snd_StopSe(BANK_FIGHT, HUM);
        scene_sound(0x0F, 0x38);
        scene_sound(0x2F, 0x34);
    }
    if (shot[0] && shot[1]) { hum = 0; }
}
/* Cell's charge-up long before the beams: a fighter's own sounds for it, quiet under the voices, and quieter while Gohan is
   in the picture. BT2 has none there (asked for 2026-12-24). */
#define CHARGE_START 0x15
#define CHARGE_LOOP 0x16
static void charge_sounds(s32 on) {
    extern s32 Bt2Clash_Ahead(Vec4 *pos);
    static s32 was, held;
    s32 now = 0;
    if (on && sStory.event == 659 && sPower != 0 && extra(1) >= 0) {
        Vec4 pos;
        BtlCharApi_GetNodePos(extra(1), 3, &pos);
        now = Bt2Clash_Ahead(&pos) ? 2 : 1;
    }
    held = now == was ? held + 1 : 0;
    if (now != was || (now && held % 20 == 0 && !Snd_IsLoopSe(BANK_FIGHT, CHARGE_LOOP))) {
        float v[3] = { 32.0f, 20.0f, 5.0f };
        Port_Bt2Beams(1032, v); /* start, loop, loop when he is not seen */
        if (was) { Snd_StopSe(BANK_FIGHT, CHARGE_LOOP); }
        if (now && !was) { scene_sound(CHARGE_START, (s32)v[0]); }
        if (now) { scene_sound(CHARGE_LOOP, (s32)v[now == 2 ? 1 : 2]); }
        Port_Bt2Log("charge-up sound: how loud, it loops", now, Snd_IsLoopSe(BANK_FIGHT, CHARGE_LOOP));
    }
    was = now;
}
static void struggle_sounds(s32 on) {
    static s32 playing, cut, alone;
    static f32 loud;
    f32 want = 0.0f;
    s32 since = sAttack[0].age - sCutAt;
    if (!on || sStory.event != 659 || sAttack[0].attack == NULL || sAttack[0].who < 0 || sCut >= CUT_OVER) {
        if (playing) { Adx_Stop(ADX_CH_SE0); if (sCut < CUT_OVER) { Adx_Stop(ADX_CH_SE1); } }
        playing = cut = alone = 0;
        loud = 0.0f;
        return;
    }
    if (!playing && !(sAttack[0].flying && sAttack[1].flying && sClash != NULL)) { return; } /* not before they meet */
    if (!playing) { playing = 1; cut = sCut; Adx_Play(ADX_CH_SE1, SND_BURST, 58, 0); }
    if (sCut >= 13 && Adx_IsStopped(ADX_CH_VOICE1)) { alone = 1; } /* BT2's own rumble is over */
    if (sCut < 8) { want = 0.6f; }
    if (sCut >= 13 && alone) { want = sCut == 14 ? 0.7f : 0.55f; }
    if (sCut == 16 && since >= 14) { want = 1.0f; }
    if (sCut == CUT_HIT) { want = 1.0f; }
    if (sCut == CUT_HIT + 1) { want = 1.0f - since / 110.0f; }
    if (want < 0.0f) { want = 0.0f; }
    if (cut != sCut && (sCut == 8 || sCut == 11)) { Adx_Play(ADX_CH_SE1, SND_CLASH, 50, 0); } /* where the dome is seen */
    if (cut != sCut && sCut == 12) { Adx_Stop(ADX_CH_SE1); } /* they talk */
    if (sCut == 16 && since == 15) { Adx_Play(ADX_CH_SE1, SND_BURST, 80, 0); }
    if (sCut == CUT_HIT && cut != CUT_HIT) { Adx_Play(ADX_CH_SE1, SND_LOST, 80, 0); }
    cut = sCut;
    loud += want > loud + 0.08f ? 0.08f : want < loud - 0.05f ? -0.05f : want - loud;
    if (loud > 0.02f) {
        if (Adx_IsStopped(ADX_CH_SE0)) { Adx_Play(ADX_CH_SE0, SND_RUMBLE, (s32)(loud * 78.0f), 0); }
        Adx_SetVolume(ADX_CH_SE0, (s32)(loud * 78.0f));
    } else if (!Adx_IsStopped(ADX_CH_SE0)) { Adx_Stop(ADX_CH_SE0); }
}
static void scene_sound(s32 sound, s32 volume) { if (!Port_Bt2Fast()) { Snd_PlaySeEx(BANK_FIGHT, sound, volume, 0, 0); } }
/* Vegeta's blast: it hits Cell at the moment in which BT2's animation has him jerk; he looks round, and there stands
   Vegeta, his arm still out, just as BT2 has him. */
static void blast_spot(Vec4 *out) { /* his back, between the wings: in this shot he faces +z */
    float v[3] = { 0.6f, -5.2f, -3.0f };
    Port_Bt2Beams(1022, v);
    BtlCharApi_GetNodePos(extra(1), 3, out);
    out->x += v[0]; out->y += v[1]; out->z += v[2]; out->w = 1.0f;
}
static void blast_time(void) {
    static s32 seen;
    s32 since = sAttack[0].age - sCutAt;
    float v[3] = { 0.0f, 0.4f, 0.0f };
    BlastArg arg;
    if (sStory.event != 659 || sCut != 13 || extra(1) < 0 || sAttack[0].age == seen) { return; }
    seen = sAttack[0].age;
    if (since == BLAST_LANDS - BLAST_FLY) { scene_sound(0x0F, 0x28); }
    if (since != BLAST_LANDS) { return; }
    Port_Bt2Beams(1021, v);
    memset(&arg, 0, sizeof(arg));
    blast_spot(&arg.pos);
    arg.dir.y = -1.0f; arg.dir.w = 1.0f;
    arg.id = (s32)v[0]; arg.obj = extra(1);
    EftImpact_SpawnBlast(&arg, v[1], 0.05f); /* what this game's ki blasts leave where they hit, and its sound */
    scene_sound(0x11, 0x48);
    puffs(&arg.pos, 0xC8BEAA60, 0x6E645400, 14.0f, 0.03f, 0, 1, 0.12f, 38, 28, 0, 0, 0);
    BtlFacade_ShakeCamera(0.25f);
}
/* Cell gathers his strength with his whole body: his aura flares, lightning runs over him. */
static void cell_charges(void) {
    static s32 on;
    s32 id = extra(1), want = sStory.event == 659 && sAttack[1].attack != NULL && sAttack[1].who >= 0 && !sAttack[1].fired && (sCut == 4 || sCut == 5);
    if (id < 0) { on = 0; return; }
    if (want && !on) { EftAura_Command(id, 0); EftAura_Command(id, 2); }
    if (!want && on) { EftAura_Command(id, 7); }
    on = want;
}
/* Gohan, from when the ball in his hand begins until he fires: his aura, this game's own charge-up and light around him. */
/* Gohan's ball begins once his hand is back at his hip and not while his arm still swings, as in BT2; Cell's with the shot after that.
   By the shots: the attacks' age is not the same at every start. */
#define HAND_BACK 40 /* frames into the second shot */
static void orbs(void) {
    if (sStory.event != 659 || sCut < 1) { sOrbAt[0] = sOrbAt[1] = 0; return; }
    if (sOrbAt[0] == 0 && (sCut > 2 || (sCut == 2 && sAttack[0].age - sCutAt >= HAND_BACK))) { sOrbAt[0] = sAttack[0].age; }
    if (sOrbAt[1] == 0 && sCut > 2) { sOrbAt[1] = sAttack[1].age; }
}
static void hand_ahead(void) { /* Gohan's joints of the picture being made, before the light is placed on them: his ball and all its pieces stay in his hand while it moves, also where his pose changes for the next shot one picture before the camera does */
    extern void Bt2Cast_PoseAhead(s32 id); /* bobj_a.c */
    if (sStory.event == 659 && sOrbAt[0] > 0 && sCut >= 1 && sCut <= 6 && extra(0) >= 0) { Bt2Cast_PoseAhead(extra(0)); }
}
static void gohan_charges(void) {
    static s32 lit; /* the game's own charge-up is there: its light is in his hand */
    s32 id = extra(0), want = sStory.event == 659 && sAttack[0].attack != NULL && sAttack[0].who >= 0 && !sAttack[0].fired && sAttack[0].age >= 34 && sCut >= 1 && sCut <= 6; /* (the attack is loaded, and its age counts, long before) */
    if (id < 0) { sGather = lit = 0; sGatherLight = 0.0f; return; }
    if (sGather == 0) { lit = 0; }
    if (want && sGather == 0) { EftAura_Command(id, 0); EftAura_Command(id, 2); }
    if (want && !lit && sOrbAt[0] > 0) { lit = 1; Port_Bt2Log("charge-up: started, with", EftCharge_Scene(id, 1, 1), id); }
    if (!want && sGather != 0) { EftAura_Command(id, 7); if (lit) { EftCharge_Scene(0, 0, -1); } lit = 0; }
    sGather = want ? sGather + 1 : 0;
    sGatherLight += want ? 0.017f : -0.1f;
    sGatherLight = sGatherLight < 0.0f ? 0.0f : sGatherLight > 1.0f ? 1.0f : sGatherLight;
}
/* A slight haze of dust at the sides of the picture as long as the beams push, as in BT2: low over the ground and behind the
   fighters, never in the middle. */
extern void EftGndDust_Haze(Vec4 *at, s32 n, Vec4 *way, f32 speed, s32 size, f32 grow, s32 life, s32 fade, s32 warm, u8 *rgba);
extern s32 Bt2Clash_Ahead(Vec4 *pos);
/* How much of a cloud of dust or smoke is seen: it stays at the sides of the picture and leaves the fighters, their beams and the
   dome alone. half: its size, in sixteenths. (-1 in shot 13: the smoke of Vegeta's blast.) */
f32 Bt2Story_DustAt(Vec4 *pos, f32 half, s32 who) { /* eft_z.c, eft_g.c */
    float v[3] = { 0.42f, 0.34f, 0.45f }; /* from where, over how much (1 = half the picture); how much of its size counts */
    s32 at[4];
    f32 x, d;
    Vec4 far;
    if (!sStory.active || sStory.event != 659 || sCut < 1 || sCut >= CUT_HIT || (who == -1 && sCut == 13)) { return 1.0f; }
    if (!Bt2Clash_Ahead(pos)) { return 0.0f; }
    Port_Bt2Beams(1093, v);
    Vec3_Sub(&far, pos, Bt2Clash_Eye());
    far.w = 0.0f;
    d = Vec3_Length(&far);
    Bt2Clash_OnScreen(pos, at);
    x = (at[0] - 0x7000) / 4096.0f - 1.0f;
    x = (x < 0.0f ? -x : x) - half * 433.0f / (d > 1.0f ? d : 1.0f) / 4096.0f * v[2];
    x = (x - v[0]) / v[1];
    return x < 0.0f ? 0.0f : x > 1.0f ? 1.0f : x * x * (3.0f - 2.0f * x);
}
static s32 haze_places(Vec4 *foot, Vec4 *at, s32 n) { /* on the ground, at a side of the picture, further away than the fighter */
    s32 tries, got = 0, on[4];
    f32 near;
    Vec4 way;
    Vec3_Sub(&way, foot, Bt2Clash_Eye());
    near = Vec3_Length(&way);
    for (tries = 0; tries < 80 && got < n; tries++) {
        Vec4 p = *foot;
        f32 x, y;
        p.x += dice(361) - 180.0f; p.z += dice(361) - 180.0f; p.y -= 2.0f + dice(60) * 0.1f; p.w = 1.0f;
        Vec3_Sub(&way, &p, Bt2Clash_Eye());
        if (Vec3_Length(&way) < near * 1.1f + 6.0f || !Bt2Clash_Ahead(&p)) { continue; }
        Bt2Clash_OnScreen(&p, on);
        x = (on[0] - 0x7000) / 4096.0f - 1.0f; y = (on[1] - 0x7200) / 3584.0f - 1.0f;
        if (sCut == 16 && x < 0.0f) { continue; } /* (his beam is there) */
        if ((x < 0.0f ? -x : x) < 0.7f || (x < 0.0f ? -x : x) > 1.25f || y > 1.1f) { continue; }
        at[got++] = p;
    }
    return got;
}
static void side_haze(void) {
    float v[3] = { 135.0f, 0.016f, 0.5f }, w[3] = { sCut == 8 || sCut == 11 ? 58.0f : 72.0f, 7.0f, 0.0f }, q[3] = { 164.0f, 126.0f, 98.0f }; /* size, growth, speed; alpha, every; colour */
    static s32 cut;
    s32 p = sCut == 5 || sCut == 8 || sCut == 10 || sCut == 11 || sCut == 13, id, i, fresh;
    Vec4 foot, way, at[4];
    u8 rgba[4];
    if (sStory.event != 659 || Port_Bt2Fast() || sCut < 5 || sCut >= CUT_HIT || sCut == 14 || sAttack[p].attack == NULL || sAttack[p].who < 0 || !sAttack[p].fired) { return; }
    id = extra(sAttack[p].who);
    if (id < 0) { return; }
    Port_Bt2Beams(1033, v);
    Port_Bt2Beams(1034, w);
    Port_Bt2Beams(1035, q);
    fresh = cut != sCut;
    if (w[0] <= 0.0f || (!fresh && sAttack[0].age % (s32)w[1] != 0)) { return; }
    if (sAttack[0].age - sCutAt < 1) { return; } /* (the camera of the new shot comes a frame later) */
    cut = sCut;
    wave_to(p, &way);
    BtlCharApi_GetNodePos(id, 0xB, &foot);
    Vec3_Sub(&way, &foot, &way);
    way.y = way.w = 0.0f;
    if (Vec3_Length(&way) < 1.0f) { return; }
    Vec3_Normalize(&way, &way);
    rgba[0] = (u8)q[0]; rgba[1] = (u8)q[1]; rgba[2] = (u8)q[2]; rgba[3] = (u8)w[0];
    for (i = 0; i < (fresh ? 5 : 1); i++) { EftGndDust_Haze(at, haze_places(&foot, at, 4), &way, v[2], (s32)v[0], v[1], 24, 50, fresh, rgba); }
}
/* Small dust clouds that fly out to all sides from under somebody and are gone at once. */
static void dust_ring(void) {
    u8 rgba[4] = { 132, 108, 84, 44 };
    f32 turn = dice(79) * 0.01f;
    Vec4 at, foot, from;
    s32 i;
    if (sRing <= 0 || --sRing > 0) { return; }
    BtlCharApi_GetNodePos(sRingOf, 0xB, &at);
    BtlCharApi_GetNodePos(sRingOf, 0xF, &foot);
    at.x = (at.x + foot.x) * 0.5f;
    at.y = at.y > foot.y ? at.y : foot.y; /* the lower one: down is up here */
    at.z = (at.z + foot.z) * 0.5f;
    for (i = 0; i < 8; i++, turn += 0.785f) {
        Vec4 way = { 0.0f, 0.0f, 0.0f, 0.0f };
        way.x = sinf(turn);
        way.z = cosf(turn);
        from = at;
        from.x += way.x * 7.0f; from.z += way.z * 7.0f;
        EftGndDust_Haze(&from, 1, &way, 1.8f, 70, 0.08f, 2, 14, 2, rgba);
    }
}
/* Slight dust that rises behind who charges. */
extern f32 BtlCharApi_GetHeight(s32 objId);
static void charge_dust(void) {
    float v[3] = { 66.0f, 0.022f, 0.2f }, w[3] = { 30.0f, 5.0f, 0.35f }, q[3] = { 150.0f, 126.0f, 98.0f }; /* size, growth, speed; alpha, every, how high; colour */
    static s32 cut;
    s32 p, i, k;
    if (sStory.event != 659 || Port_Bt2Fast() || sCut < 1 || sCut > 6) { cut = 0; return; }
    Port_Bt2Beams(1045, v);
    Port_Bt2Beams(1046, w);
    Port_Bt2Beams(1047, q);
    if (sAttack[0].age - sCutAt < 1 || w[0] <= 0.0f) { return; }
    for (p = 0; p < 2; p++) {
        s32 id = extra(p), fresh = cut != sCut;
        Vec4 foot, away, at[4];
        f32 tall;
        u8 rgba[4];
        if (id < 0 || BtlCharApi_IsHidden(id) || !Bt2Cast_Shown(id) || !(p == 0 ? sGather != 0 : sPower != 0 || (sAttack[1].attack != NULL && !sAttack[1].fired && (sCut == 4 || sCut == 5)))) { continue; }
        if (!fresh && sAttack[0].age % (s32)w[1] != 0) { continue; }
        BtlCharApi_GetNodePos(id, 0, &foot);
        tall = BtlCharApi_GetHeight(id);
        Vec3_Sub(&away, &foot, Bt2Clash_Eye());
        away.y = away.w = 0.0f;
        if (Vec3_Length(&away) < 1.0f) { continue; }
        Vec3_Normalize(&away, &away);
        rgba[0] = (u8)q[0]; rgba[1] = (u8)q[1]; rgba[2] = (u8)q[2]; rgba[3] = (u8)w[0];
        for (k = 0; k < (fresh ? 4 : 1); k++) {
            f32 side = k & 1 ? 1.0f : -1.0f;
            Vec4 way;
            if (!fresh && (sAttack[0].age / (s32)w[1]) & 1) { side = -side; }
            for (i = 0; i < 4; i++) {
                f32 far = tall * (0.7f + dice(100) * 0.01f), off = side * tall * (0.35f + dice(100) * 0.012f);
                at[i].x = foot.x + away.x * far - away.z * off;
                at[i].z = foot.z + away.z * far + away.x * off;
                at[i].y = foot.y - tall * (0.22f + w[2] * dice(100) * 0.01f); /* (not into the ground, which would cut it off in a line) */
                at[i].w = 1.0f;
            }
            way.x = -away.z * side; way.y = 0.0f; way.z = away.x * side; way.w = 0.0f;
            EftGndDust_Haze(at, 4, &way, v[2], (s32)v[0], v[1], 10, 34, fresh ? 3 : 2, rgba);
        }
    }
    cut = sCut;
}
/* Dust that is blown away: from the feet of who fires. */
s32 Bt2Story_FromAbove(void) { return sStory.event == 659 && sCut == 8; } /* eft_z.c: the ground is seen from above */
static void blown_dust(void) {
    float v[3] = { 90.0f, 0.03f, 0.9f }, w[3] = { 64.0f, 2.0f, 12.0f }, q[3] = { 166.0f, 138.0f, 116.0f }; /* size, growth, speed; alpha, every, how long; colour */
    s32 p, i;
    Vec4 at[4], way;
    u8 rgba[4];
    if (sStory.event != 659 || Port_Bt2Fast() || sCut < 5 || sCut > 11 || sAttack[0].attack == NULL) { return; }
    Port_Bt2Beams(1070, v);
    Port_Bt2Beams(1071, w);
    Port_Bt2Beams(1072, q);
    rgba[0] = (u8)q[0]; rgba[1] = (u8)q[1]; rgba[2] = (u8)q[2]; rgba[3] = (u8)w[0];
    for (p = 0; p < 2; p++) {
        s32 id = extra(sAttack[p].who), since = sAttack[p].age - sAttack[p].fired;
        Vec4 foot, on;
        f32 tall;
        if (sAttack[p].attack == NULL || !sAttack[p].fired || since > (s32)w[2] || since % (s32)w[1] != 0 || id < 0 || BtlCharApi_IsHidden(id)) { continue; }
        BtlCharApi_GetNodePos(id, 0, &foot);
        tall = BtlCharApi_GetHeight(id);
        wave_to(p, &on);
        Vec3_Sub(&on, &foot, &on); /* back, away from the beam, to both sides */
        on.y = on.w = 0.0f;
        if (Vec3_Length(&on) < 1.0f) { continue; }
        Vec3_Normalize(&on, &on);
        { f32 side = (since / (s32)w[1]) & 1 ? 1.0f : -1.0f;
          way.x = on.x * 0.75f - on.z * side * 0.66f; way.y = 0.0f; way.z = on.z * 0.75f + on.x * side * 0.66f; way.w = 0.0f; }
        for (i = 0; i < 4; i++) {
            f32 far = tall * (0.35f + dice(100) * 0.009f);
            at[i].x = foot.x + way.x * far; at[i].z = foot.z + way.z * far; at[i].y = foot.y - tall * (0.12f + dice(100) * 0.003f); at[i].w = 1.0f;
        }
        EftGndDust_Haze(at, 4, &way, v[2], (s32)v[0], v[1], 8, 30, 2, rgba);
    }
}
static void attack_time(void) {
    s32 p;
    for (p = 0; p < 3; p++) { if (sAttack[p].attack != NULL) { sAttack[p].age++; } }
    if (sPower != 0) { sPower++; }
    flare_pictures();
    clash();
    bomb_dust();
    burst_smoke();
    blast_time();
    side_haze();
    cell_charges();
    orbs();
    hand_ahead();
    gohan_charges();
    charge_dust();
    blown_dust();
}
/* It is seen too while the one who threw it is out of the shot; but not in
   a picture of its target taken from between the two, which would be all light. */
s32 Bt2Story_ShowsAttack(s32 objId) {
    return Bt2Story_Holds(objId) && !sAttack[attack_of(objId)].near;
}
/* One step of a flying attack. With a new shot of the camera, or a cut in one, it is where it has got to meanwhile: at its target. */
static void palms(s32 id, Vec4 *out);
/* Where the target of an attack is. A shot can leave the target behind the one who fires (BT2 puts the ones it does not show anywhere): then
   it goes straight on, the way he faced before. */
/* Gohan's beam comes past the camera in the two shots with Goku. The camera moves in the first of them: the beam passes it at the
   same side and height all the time, or it would swing through the picture. */
static s32 past_camera(Vec4 *hand, Vec4 *to) {
    float v[3] = { 0.087f, -0.007f, 1.0f }; /* across, down: for the distance; higher up, beam and glow made a bend at the hands */
    Vec4 n, x, y, eye = *Bt2Clash_Eye(), way;
    f32 d;
    Port_Bt2Beams(1045, v);
    if (v[2] <= 0.0f || (sCut != 7 && sCut != 12)) { return 0; }
    Bt2Clash_Across(hand, &n, &x, &y);
    Vec3_Sub(&way, &eye, hand);
    way.w = 0.0f;
    d = Vec3_Length(&way);
    way.x += (x.x * v[0] + y.x * v[1]) * d; way.y += (x.y * v[0] + y.y * v[1]) * d; way.z += (x.z * v[0] + y.z * v[1]) * d;
    Vec3_Normalize(&way, &way);
    to->x = hand->x + way.x * 140.0f; to->y = hand->y + way.y * 140.0f; to->z = hand->z + way.z * 140.0f;
    return 1;
}
static void wave_to(s32 p, Vec4 *to) {
    static Vec4 ahead[3];
    Vec4 hand, chest, way;
    s32 id = extra(sAttack[p].who);
    BtlCharApi_GetNodePos(extra(sAttack[p].attack->target), 3, to);
    if (sStory.event != 659 || id < 0) { return; }
    palms(id, &hand);
    if (p == 0 && past_camera(&hand, to)) { return; }
    BtlCharApi_GetNodePos(id, 3, &chest);
    Vec3_Sub(&way, to, &chest);
    way.y = way.w = 0.0f;
    if (way.x * (hand.x - chest.x) + way.z * (hand.z - chest.z) > 0.0f && Vec3_Length(&way) > 25.0f) {
        Vec3_Normalize(&ahead[p], &way);
        return;
    }
    if (ahead[p].x * ahead[p].x + ahead[p].z * ahead[p].z < 0.5f) { return; }
    to->x = chest.x + ahead[p].x * 140.0f; to->y = chest.y; to->z = chest.z + ahead[p].z * 140.0f;
}
void Bt2Story_Steer(s32 objId, Vec4 *pos, Vec4 *vel) {
    static s32 seen[3];
    static Vec4 last[3];
    const Bt2Attack *a;
    Vec4 to, from;
    f32 dist, hold, go;
    s32 p = attack_of(objId);
    if (p < 0) { return; }
    if (p == DOME) { /* it is where the beams meet, whoever pushes */
        Vec4 along;
        dome_at(&to, &along);
        Vec3_Sub(vel, &to, pos);
        return;
    }
    if ((a = sAttack[p].attack)->hold == 0.0f || extra(a->target) < 0) { return; }
    if (p == 0 && sStory.event == 659 && extra(sAttack[p].who) >= 0) { /* on the line past the camera at once: the camera moves */
        Vec4 hand;
        palms(extra(sAttack[p].who), &hand);
        if (past_camera(&hand, &to)) {
            f32 far;
            Vec3_Sub(&from, pos, &hand);
            far = Vec3_Length(&from) + a->speed;
            if (far > 90.0f) { far = 90.0f; }
            Vec3_Sub(&to, &to, &hand);
            Vec3_Normalize(&to, &to);
            vel->x = hand.x + to.x * far - pos->x; vel->y = hand.y + to.y * far - pos->y; vel->z = hand.z + to.z * far - pos->z;
            sAttack[p].flying = 1;
            sAttack[p].head = *pos;
            sAttack[p].there = far >= 90.0f;
            sAttack[p].near = 1;
            Vec3_Sub(&from, pos, Bt2Clash_Eye());
            sAttack[p].eye = Vec3_Length(&from);
            seen[p] = sShotNo;
            return;
        }
    }
    wave_to(p, &to);
    to.y -= a->rise;
    BtlCharApi_GetNodePos(objId, 3, &from);
    hold = a->hold;
    if (hold < 0.0f) {
        Vec3_Sub(&from, &to, &from);
        hold = -hold * Vec3_Length(&from);
    }
    Vec3_Sub(&last[p], &to, &last[p]);
    if (sAttack[p].flying && Vec3_Length(&last[p]) > 100.0f) { seen[p] = sShotNo - 1; } /* a cut inside a shot: the target is elsewhere at once */
    last[p] = to;
    Vec3_Sub(&to, &to, pos);
    dist = Vec3_Length(&to);
    go = dist - hold;
    if (seen[p] == sShotNo && go > a->speed) { go = a->speed; }
    if (sAttack[p].flying == 0) { sAttack[p].flying = 1; if (go > a->speed) { go = a->speed; } }
    seen[p] = sShotNo;
    if (go < 0.0f || dist < 0.001f) { go = 0.0f; }
    Vec3_Scale(vel, &to, dist < 0.001f ? 0.0f : go / dist);
    sAttack[p].head = *pos;
    sAttack[p].there = go < a->speed;
    if (DemoCam_GetLength() > 0.0f) { /* the camera nearer to it than its target is */
        f32 cam[8];
        Vec4 eye, at;
        s32 was = sAttack[p].near;
        Vec3_Scale(&at, vel, 1.0f);
        at.x += pos->x; at.y += pos->y; at.z += pos->z;
        DemoCam_EvalAnim(cam, DemoCam_GetTime());
        eye.x = cam[0] - at.x; eye.y = cam[1] - at.y; eye.z = cam[2] - at.z; eye.w = 0.0f;
        sAttack[p].near = Vec3_Length(&eye) < dist - go;
        sAttack[p].eye = Vec3_Length(&eye);
        if (was != sAttack[p].near) { Port_Bt2Log("attack: camera's, target's distance", (s32)Vec3_Length(&eye), (s32)(dist - go)); }
    }
}

/* effect who mode, of an event's shot */
static void shot_effect(s32 on) {
    s32 kind = Gsc_GetInt(), who = Gsc_GetInt();
    s32 mode = Gsc_GetInt();
    if (kind < 0 && on && !Port_Bt2Fast()) {
        Port_Bt2Log("effect on: kind, who", kind, who);
        start_attack(kind, who);
        return;
    }
    effect(kind, who, mode, on);
}

/* The next line: its text and voice. Over 60 frames after the voice, as this game's own lines, or on cross. */
extern void *BtlObj_Get(s32 id);
extern s32 BattleSide_GetObjId(s32 side);
extern void BtlObj_SetSubState(void *obj, s32 mode, s32 arg);
extern void BtlObj_SetEyeFrame(void *obj, u32 frame);
extern u32 *Bt2Cast_Eyes(s32 id);
extern s32 Port_AdxPosition(void *player); /* 60ths of a second, port/src/gs/snd_adx.c */
extern void Bt2Cast_Mouth(s32 id, s32 open);
extern AdxPlayer gAdxPlayerTbl[];

#define LIP_MAX 3600
static struct { u8 open[LIP_MAX]; s32 count, time, first, last; } sLip; /* first, last: where the words begin and end */
static void move_mouth_of(s32 who, s32 on);
static void move_mouth(s32 line, s32 on) {
    if (line < 0 || line >= sStory.count) { return; }
    move_mouth_of(sStory.lines[line].who, on > 0 && !sStory.event && sStory.lines[line].mouth == 4 ? 3 : on);
}
static void move_mouth_of(s32 who, s32 on) {
    static s32 open[CAST_MAX];
    if (who < 0 || who >= CAST_MAX || extra(who) < 0 || open[who] == on) { return; }
    open[who] = on;
    Port_Bt2Log("mouth, time", on, sLip.time);
    Port_Bt2Log("mouth of", who, sStory.line - 1);
    Bt2Cast_Mouth(extra(who), on);
}

/* How far the mouth is open in a voice, 60 steps a second: 0 = closed, 1..3 = wider. This game's own lines play a random
   loop while somebody talks; here it follows the sound. An ADX voice says how loud each of its blocks of samples is.
   Loudness is taken against the voice's own loud parts, then against what is just before and after: the syllables show
   in a steady loud stretch too. Each opening is kept for LIP_HOLD steps, as in this game's loop: shorter is a flicker. */
#define LIP_HOLD 6
#define LIP_NEAR 18
extern void *File_LoadSync(s32 id, void *buf, s32 arg);
static void read_lips(s32 file) {
    static f32 sum[LIP_MAX];
    static u16 blocksIn[LIP_MAX], bins[0x2000];
    static f32 mean[LIP_MAX];
    u8 *d = File_LoadSync(file, NULL, 0), *b;
    s32 i, k, size, rate, samples, per, blocks, scale, limit, left, now, since;
    f32 high, low, part;
    sLip.count = 0;
    if (d == NULL) { return; }
    if (d[0] == 0x80 && d[1] == 0 && d[5] > 2 && d[7] > 0) {
        size = d[5] * d[7];
        per = (d[5] - 2) * 2;
        rate = d[8] << 24 | d[9] << 16 | d[10] << 8 | d[11];
        samples = d[12] << 24 | d[13] << 16 | d[14] << 8 | d[15];
        blocks = (samples + per - 1) / per;
        b = d + (d[2] << 8 | d[3]) + 4;
        memset(sum, 0, sizeof(sum));
        memset(blocksIn, 0, sizeof(blocksIn));
        memset(bins, 0, sizeof(bins));
        for (i = 0; i < blocks && rate > 0; i++) {
            k = (s32)((f32)i * per * 60.0f / rate);
            if (k >= LIP_MAX) { break; }
            scale = (b[i * size] << 8 | b[i * size + 1]) & 0x1FFF;
            sum[k] += scale;
            blocksIn[k]++;
            sLip.count = k + 1;
        }
        for (i = 0; i < sLip.count; i++) {
            if (blocksIn[i] != 0) { sum[i] /= blocksIn[i]; }
            bins[(s32)sum[i]]++;
        }
        for (limit = 0x1FFF, left = sLip.count / 20; limit > 1 && (left -= bins[limit]) >= 0; limit--) {}
        for (i = 0; i < sLip.count; i++) {
            mean[i] = 0.0f;
            for (k = i; k < i + LIP_HOLD && k < sLip.count; k++) { mean[i] += sum[k] / LIP_HOLD / limit; }
        }
        now = 0;
        since = LIP_HOLD;
        for (i = 0; i < sLip.count; i++, since++) {
            if (since >= LIP_HOLD) {
                high = low = mean[i];
                for (k = i < LIP_NEAR ? 0 : i - LIP_NEAR; k <= i + LIP_NEAR && k < sLip.count; k++) {
                    if (mean[k] > high) { high = mean[k]; }
                    if (mean[k] < low) { low = mean[k]; }
                }
                part = (mean[i] - low) / (high - low < 0.08f ? 0.08f : high - low);
                k = (high < 0.25f ? 1 : high < 0.45f ? 2 : 3) - (part < 0.25f ? 2 : part < 0.6f ? 1 : 0);
                if (k < 1) { k = 1; }
                if (mean[i] < 0.04f) { k = 0; }
                if (k != now && (k == 0 || i + LIP_HOLD <= sLip.count)) { now = k; since = 0; }
            }
            sLip.open[i] = now;
        }
    }
    sLip.first = sLip.last = 0;
    for (i = 0; i < sLip.count; i++) { if (sLip.open[i]) { if (sLip.last == 0) { sLip.first = i; } sLip.last = i + 1; } }
    Heap_Free(d);
}
/* The opening now, by where the voice is in its file; none before it is heard or after it ends. */
static s32 lip_step(void) {
    static s32 now, since;
    s32 open;
    if (Voice_IsStopped(0) || Voice_GetStat(0) != 3) { return now = 0; }
    sLip.time = Port_AdxPosition(gAdxPlayerTbl[ADX_CH_VOICE0].adxt);
    open = sLip.time >= 0 && sLip.time < sLip.count ? sLip.open[sLip.time] : 0;
    if (++since >= LIP_HOLD / 2 && open != now) { now = open; since = 0; } /* (30 a second; the sound's place is not as even) */
    return now;
}

/* BT2 breaks its lines for narrow speech boxes; here they are laid out again as wide, even lines, in place. */
#define TEXT_WIDTH 46 /* letters: nearly the width of the picture */
/* A word BT2 broke at the end of a line: 1 = the hyphen belongs to it ("low-class"), 2 = it does not ("train-ing"). */
static s32 broken_word(const u16 *out, s32 len, const u16 *next) {
    static const char *whole[3][2] = {{"every", "one"}, {"battle", "field"}, {"train", "ing"}};
    s32 i, k, n;
    if (len < 2 || out[len - 1] != '-' || out[len - 2] == '-' || out[len - 2] == ' ') { return 0; }
    for (i = 0; i < 3; i++) {
        n = strlen(whole[i][0]);
        if (len - 1 < n) { continue; }
        for (k = 0; k < n && out[len - 1 - n + k] == whole[i][0][k]; k++) {}
        if (k < n) { continue; }
        for (k = 0; whole[i][1][k] != 0 && next[k] == whole[i][1][k]; k++) {}
        if (whole[i][1][k] == 0) { return 2; }
    }
    return 1;
}
/* Breaks t into lines of at most width letters; returns how many. Only counts them unless write is set. */
static s32 break_lines(u16 *t, s32 len, s32 width, s32 write) {
    s32 i, start = 0, space = -1, rows = 1;
    for (i = 0; i <= len; i++) {
        if (i - start > width && space > start) {
            if (write) { t[space] = '\n'; }
            start = space + 1;
            rows++;
        }
        if (i < len && t[i] == ' ') { space = i; }
    }
    return rows;
}
void Bt2Text_Wrap(u16 *t, s32 most) { /* (at most that many letters a line; the menus' bands too, bt2_menu.c) */
    s32 len = 0, i, width, rows;
    if (t[0] == 0xFEFF) { t++; }
    for (i = 0; t[i] != 0; i++) { /* one space between words: most of BT2's lines end in one before the break */
        u16 ch = t[i] == '\n' || t[i] == 0x3000 ? ' ' : t[i];
        if (t[i] == '\n') {
            s32 broken = broken_word(t, len, &t[i + 1]);
            if (broken != 0) { len -= broken - 1; continue; }
        }
        if (ch == ' ' && len >= 2 && t[len - 1] == '-' && t[len - 2] != '-' && t[len - 2] != ' ' && (len == 2 || t[len - 3] == ' ')) { continue; } /* a stutter: "Y- you" */
        if (ch != ' ' || (len > 0 && t[len - 1] != ' ')) { t[len++] = ch; }
    }
    if (len > 0 && t[len - 1] == ' ') { len--; }
    t[len] = 0;
    if (len <= most) { return; }
    rows = break_lines(t, len, most, 0);
    for (width = len / rows; width < most && break_lines(t, len, width, 0) > rows; width++) {} /* lines of like length */
    break_lines(t, len, width, 1);
}

/* The picture stays black after the last fade of an after-fight scene, until the results. */
static s32 sBlack;
s32 Bt2Story_Black(void) { s32 b = sBlack; sBlack = 0; return b; } /* (asked once: the next battle fades as usual) */

static s32 Cmd_FadeOut(s32 phase, void *w) {
    if (phase == GSC_PHASE_END && !sStory.fight && *(s32 *)w == 0) {
        sBlack = 1;
        return 0;
    }
    return BtlScriptCmd_FadeOut(phase, w);
}

static s32 Cmd_FadeIn(s32 phase, void *w) {
    if (phase == GSC_PHASE_BEGIN || phase == GSC_PHASE_BEGIN_ABORT) { sBlack = 0; }
    return BtlScriptCmd_FadeIn(phase, w);
}

static s32 sReadFrames; /* the least time the line on screen stays; without a voice a second and 20 letters a second */

#define AFTER_VOICE 150
#define SHORT_LINE 27 /* the frames a line of an event is on at least: some are one short word */
#define TEXT_AFTER 15 /* 60ths of a second its text stays after the last word */
/* A camera glide under a line ends with the line: many of BT2's shots start at the feet and end on the face, and take far
   longer than the words. Up to three times as fast; what is still left then may hold the line for PAN_HOLD frames. */
#define PAN_HOLD 25
static s32 sPanHeld;
static f32 sPanFitted; /* the glide's length as it was left here: another one is a new glide */
static void fit_camera(f32 seconds) {
    BtlScriptCam *cam = &gBtlScript.cam;
    f32 total = cam->key[1].time, done, left;
    if (!cam->active || cam->index != 0 || total <= 0.0f || total == sPanFitted) { return; }
    sPanHeld = 0;
    sPanFitted = total;
    done = (f32)cam->time / (total * 300.0f);
    left = total * (1.0f - done);
    if (done >= 1.0f || left <= seconds) { return; }
    if (seconds < left / 3.0f) { seconds = left / 3.0f; }
    cam->key[1].time = sPanFitted = seconds / (1.0f - done);
    cam->time = (s32)(done * cam->key[1].time * 300.0f);
    Port_Bt2Log("camera glide shortened, tenths: from, to", (s32)(left * 10.0f), (s32)(seconds * 10.0f));
}
static s32 Cmd_Say(s32 phase, void *w) {
    s32 *work = w, voice;
    if (phase == GSC_PHASE_BEGIN) {
        work[0] = sStory.line++;
        if (work[0] == 0) { Port_PreloadLog(); }
        /* On by itself (BT2 waits for a button): half a second after the voice, 300 units a second; a line without one
           stays for as long as it takes to read. */
        voice = work[0] < sStory.count ? sStory.lines[work[0]].voice : -1;
        work[1] = voice >= 0 ? AFTER_VOICE : 450;
        work[2] = 0;
        Bt2Text_Wrap((u16 *)BtlScript_GetText(work[0]), TEXT_WIDTH); /* (the file is still loading when the scene is set up) */
        work[4] = voice < 0 || !sStory.event || Port_Bt2Fast();
        if (work[4]) { BtlScript_SetText(0, work[0]); } /* in an event with the voice's first word, below */
        {
            u16 *t = (u16 *)BtlScript_GetText(work[0]);
            s32 len = 0;
            while (t[len] != 0) { len++; }
            sReadFrames = voice >= 0 ? 20 + len : 30 + len * 3 / 2;
            if (voice >= 0 && sStory.event && sReadFrames > SHORT_LINE) { sReadFrames = SHORT_LINE; } /* there it is on as long as it is heard */
        }
        if (voice >= 0) {
            s32 file = BT2_FILE(voice) + (Port_Bt2English(BtlScript_GetVoiceFile(0) - BtlScript_GetStory() * 300 >= 0x47E0) ? BT2_VOICE_EN : 0);
            read_lips(file);
            Voice_PlayDefault(0, file);
        }
        work[3] = voice >= 0 && sLip.count > 0 && sLip.count / 2 > sReadFrames ? sLip.count / 2 : sReadFrames; /* how long the line lasts */
        sPanHeld = 0;
        sPanFitted = 0.0f;
        Port_Bt2Log("line, voice", work[0], voice);
        Port_Bt2Log("line, least frames", work[0], sReadFrames);
        return 0;
    }
    if (phase == GSC_PHASE_UPDATE) {
        s32 cross = Port_Bt2Button(); /* (round 201: asked every frame, or a cross held since the menu counted as a new one) */
        if (++work[2] > 15 && cross) { Port_Bt2Say("line cut short by cross: line, frame", work[0], work[2]); return 1; }
        if (Port_Bt2Fast() && work[2] > 40 && !gBtlScript.cam.active) { Voice_Stop(0); return 1; }
        move_mouth(work[0], lip_step());
        if (sStory.event && work[0] < sStory.count && sStory.lines[work[0]].voice >= 0) { /* the text goes by the voice, also when pictures come late */
            s32 at = Voice_IsStopped(0) || Voice_GetStat(0) != 3 ? -1 : Port_AdxPosition(gAdxPlayerTbl[ADX_CH_VOICE0].adxt);
            if (work[4] == 0 && (at >= sLip.first - 2 || work[2] > 30)) { work[4] = 1; BtlScript_SetText(0, work[0]); Port_Bt2Log("text on: line, voice's 60ths", work[0], at); }
            if (work[4] == 1 && work[2] >= sReadFrames && (Voice_IsStopped(0) || (sLip.last > 0 && at > sLip.last + TEXT_AFTER))) { work[4] = 2; BtlScript_ClearText(work[0]); Port_Bt2Log("text off: line, voice's 60ths", work[0], at); }
        }
        fit_camera(work[3] > work[2] + 10 ? (work[3] - work[2]) / 30.0f : 0.33f); /* (a glide often starts just after its line) */
        if (Voice_IsStopped(0)) { work[1] -= 10; }
        if (work[1] > 0 || work[2] < sReadFrames) { return 0; }
        return !gBtlScript.cam.active || ++sPanHeld > PAN_HOLD;
    }
    if (phase == GSC_PHASE_END || phase == GSC_PHASE_BEGIN_ABORT) {
        move_mouth(work[0], 0);
        if (!Voice_IsStopped(0)) { Voice_Stop(0); }
        BtlScript_ClearText(work[0]);
    }
    return 1;
}

/* A shot of a narrated event. -m: a line begins at that frame. BT2's event stages, camera flights and effects are
   not read yet: the view goes slowly round over the part's own stage instead. */
extern void DemoCam_ClearFixed(void);
extern void *gDemoCam;
extern s32 Bt2Cast_Present(s32 id);
extern void Fade_Start(s32 slot, s32 in, f32 seconds); /* slot 1 is white */
extern void Fade_Reset(s32 slot);
extern void DemoCam_SetAnim(void *anim);
extern void DemoCam_SetTime(f32 time);
extern void DemoCam_Start(void);
extern void DemoCam_Reset(void);
extern f32 DemoCam_GetLength(void);
extern void *File_LoadSync(s32 id, void *buf, s32 arg);
static s32 Cmd_LoadCamera(s32 phase, void *w) { /* an event's camera moves, one for each shot */
    if (BEGIN(phase) && sStory.camera == NULL) { sStory.camera = File_LoadSync(BT2_FILE(Gsc_GetInt()), NULL, 0); }
    return 1;
}
/* The next one of a shot's cues when its frame has come: the option's values can be read then. */
static s32 cue(s32 which, s32 option, s32 early) {
    if (!Gsc_FindOptionN(option, sStory.cues[which]) || Gsc_GetCurrentTime() < (Gsc_GetInt() - early) * 10) { return 0; }
    sStory.cues[which]++;
    return 1;
}
static void show_present(void) {
    s32 i, present;
    for (i = 0; i < CAST_MAX; i++) {
        present = sStory.obj[i] >= 0 ? Bt2Cast_Present(sStory.obj[i]) : -1;
        if (present >= 0) { Bt2Cast_Hide(sStory.obj[i], !present); }
    }
}
/* A glance: tools/eyes.py gave the model pictures of eyes moving a little to the side. The eyes glide through them, and
   are there at once only when the camera cuts. */
#define GLANCE_FRAMES 5 /* 60 a second, for each picture */
static void glide_eyes(s32 cut) {
    s32 i, at;
    for (i = 0; i < CAST_MAX; i++) {
        if (sStory.glancePics[i] == 0 || extra(i) < 0) { continue; }
        if (cut) { sStory.glance[i] = sStory.glanceTo[i]; }
        else if (sStory.glance[i] < sStory.glanceTo[i]) { sStory.glance[i]++; }
        else if (sStory.glance[i] > sStory.glanceTo[i]) { sStory.glance[i]--; }
        else { continue; }
        at = (sStory.glance[i] + GLANCE_FRAMES - 1) / GLANCE_FRAMES;
        BtlObj_SetEyeFrame(BtlObj_Get(extra(i)), at ? sStory.glancePics[i] + at - 1 : 0);
    }
}
/* who picture: the eyes (0 = the model's own); who mode: the mouth (BOBJ_MOUTH_*, bobj_b.h). */
static void shot_face(s32 mouth) {
    s32 who = Gsc_GetInt(), n = Gsc_GetInt();
    if (extra(who) < 0) { return; }
    Port_Bt2Log(mouth ? "face: who, mouth" : "face: who, eyes", who, n);
    if (mouth && sStory.event == 659 && who == 0 && (n == 3 || n == 4)) { n = 0; } /* BT2's talk loops without a word, the last one endless: Gohan's mouth moves with his voice alone */
    if (mouth) {
        BtlObj_SetSubState(BtlObj_Get(extra(who)), 0, 0);
        BtlObj_SetSubState(BtlObj_Get(extra(who)), n, 0);
    } else {
        u32 *eyes = Bt2Cast_Eyes(extra(who)); /* [4] the glance's first picture, [5] how many, [6] BT2's own one */
        if (eyes != NULL && eyes[5] != 0 && (n == (s32)eyes[6] || (n == 0 && sStory.otherEyes[who] == 0))) {
            sStory.otherEyes[who] = 0;
            sStory.glancePics[who] = eyes[4];
            sStory.glanceTo[who] = n ? (s32)eyes[5] * GLANCE_FRAMES : 0;
            return;
        }
        sStory.otherEyes[who] = n;
        sStory.glance[who] = sStory.glanceTo[who] = 0;
        BtlObj_SetEyeFrame(BtlObj_Get(extra(who)), n);
    }
}
/* What BT2 does with the marks inside the animations of its narrated events (its code at 0x2A8EF0..0x2A9750, run in
   those only): hits with a flash, streaks behind arms and legs, vanishing, and 19 sounds. The numbers of the sounds are
   the same in both games, and so are the samples. Louder the closer the character is to the camera. */
typedef struct MarkHit { Vec4 pos, dir; s32 kind, id, unk28, unk2C; } MarkHit; /* btl_char_fx.h FxPosArg */
extern s32 BtlObjAnim_TestEvent(void *obj, u64 mask);
extern u32 BtlObjAnim_GetEventArg(void *obj, u64 mask);
extern s32 BtlObjAnim_MaskToNode(u32 mask);
extern void BtlCharApi_GetNodePos(s32 id, s32 node, Vec4 *out);
extern void BtlCharSnd_CalcVolPan(Vec4 *pos, s32 *vol, s32 *pan, f32 near, f32 far);
extern void BtlFxObj_HandleFlagEvents(void *obj);
extern void Bt2Cast_NodeVelocity(s32 id, s32 node, Vec4 *out);
extern void Bt2Cast_Facing(s32 id, Vec4 *out);
extern s32 EftSpdLine_SpawnPartStreaks(s32 id, Vec4 *dir, s32 part);
extern s32 EftImpact_SpawnHit(void *arg);
static s32 dice(s32 n) {
    static u32 seed = 1;
    seed = seed * 1103515245u + 12345u;
    return (s32)((seed >> 16) % (u32)n);
}
static void mark_sound(Vec4 *pos, s32 bank, s32 sound) {
    s32 vol, pan;
    BtlCharSnd_CalcVolPan(pos, &vol, &pan, 200.0f, 1500.0f);
    Port_Bt2Log("mark sound: sound, volume", bank == BANK_FIGHT ? sound : 1000 + sound, vol);
    if (vol > 0x7F) { vol = 0x7F; }
    if (pan > 0x3F) { pan = 0x3F; }
    Snd_PlaySeEx(bank, sound, vol, pan, 0);
}
static void mark_hit(s32 id, void *obj, u64 mark, s32 kind, s32 sound) {
    MarkHit hit;
    memset(&hit, 0, sizeof(hit));
    BtlCharApi_GetNodePos(id, BtlObjAnim_MaskToNode(BtlObjAnim_GetEventArg(obj, mark)), &hit.pos);
    hit.pos.w = 1.0f;
    Bt2Cast_Facing(id, &hit.dir);
    hit.kind = kind;
    hit.id = id;
    EftImpact_SpawnHit(&hit);
    mark_sound(&hit.pos, BANK_FIGHT, sound);
}
/* Whoever has the lightning of a Super Saiyan 2 or 3 in a fight has it in the scenes too. */
extern s32 EftBolt_Ready(void);
static s32 cell_close(s32 objId) { return sStory.active && sStory.event == 659 && objId >= 0 && objId == extra(1) && (sCut == 5 || sCut == 10 || sCut == 13); }
f32 Bt2Story_BoltSize(s32 objId) { /* eft_n.c: small ones in Cell's close-ups */
    float v[3] = { 0.8f, 0.0f, 0.0f };
    Port_Bt2Beams(1096, v);
    return cell_close(objId) ? v[0] : 1.0f;
}
s32 Bt2Story_BoltPace(s32 objId) { /* eft_n.c: how many at once * 256 + how rare; 0: as in a fight */
    static const u8 kGohan[][3] = { { 6, 2, 8 }, { 7, 2, 6 }, { 10, 3, 6 }, { 16, 3, 4 }, { 17, 1, 16 } }; /* from which shot of the beams on, how many, how rare */
    s32 p = objId < 0 ? -1 : objId == extra(0) ? 0 : objId == extra(1) ? 1 : -1, i;
    float v[3] = { 2.0f, 12.0f, 0.0f };
    if (!sStory.active || sStory.event != 659 || p < 0) { return 0; }
    if (p == 1 && sCut >= CUT_HIT) { return 1; } /* none in the light that carries him away */
    if (cell_close(objId)) { /* on time: soon after the cut, then in uneven beats */
        static const u8 beat[5] = { 5, 23, 36, 60, 74 };
        s32 since = (sAttack[0].age - sCutAt) % 90;
        for (i = 0; i < 5; i++) { if (since >= beat[i] && since < beat[i] + 5) { return (i & 1 ? 2 : 3) << 8 | 1; } }
        return 1; /* none now */
    }
    if (p == 0) { /* Gohan's grows: hardly any as they talk, the most in his last push */
        if (sCut < 1) { i = sStory.line < 10 ? sStory.line : 10; v[0] = i < 7 ? 1.0f : 2.0f; v[1] = 36.0f - i * 1.8f; }
        for (i = 0; i < (s32)(sizeof(kGohan) / sizeof(kGohan[0])); i++) { if (sCut >= kGohan[i][0]) { v[0] = kGohan[i][1]; v[1] = kGohan[i][2]; } }
    } else if (sPower != 0) { v[0] = 3.0f; v[1] = 2.0f; } /* Cell has his from the start, the most as he gathers his strength */
    else { v[1] = sCut < 1 ? 4.0f : 2.0f; if (sCut >= 1) { v[0] = 3.0f; } }
    Port_Bt2Beams(1094 + p, v);
    return (s32)v[0] << 8 | (v[1] < 1.0f ? 1 : (s32)v[1]);
}
s32 Bt2Story_FirstPicture(void) { return sStory.active && sStory.event == 659 && sCut >= 1 && sAttack[0].age - sCutAt <= 1; } /* eft_o.c */
extern s32 BtlCharApi_ObjGetParamFlags0(s32 id);
static void body_lightning(void) {
    s32 i;
    if (!EftBolt_Ready() || Port_Bt2Fast()) { return; }
    for (i = 0; i < CAST_MAX; i++) {
        if (sStory.event == 659 && i == 1) { /* Cell has some of it until he is hit */
            if (extra(1) >= 0) { if (sCut < CUT_HIT) { EftBolt_Enable(extra(1)); } else { EftBolt_Disable(extra(1)); } }
            continue;
        }
        if (extra(i) >= 0 && (BtlCharApi_ObjGetParamFlags0(extra(i)) & 0xC)) { EftBolt_Enable(extra(i)); }
    }
}
static void event_marks(void) {
    static const struct { u8 bit, sound, some; } kSound[] = { /* `some` numbers from `sound` on, one of them by chance */
        { 4, 40, 3 }, { 28, 30, 1 }, { 29, 0, 2 }, { 30, 6, 3 }, { 35, 32, 1 }, { 36, 77, 1 }, { 37, 37, 1 }, { 38, 51, 1 },
        { 40, 48, 1 }, { 47, 72, 1 }, { 48, 18, 1 }, { 49, 24, 1 }, { 50, 44, 1 }, { 51, 31, 1 }, { 52, 49, 1 }, { 53, 4, 2 } };
    static const u8 kHit[4] = { 0, 1, 2, 4 };
    static f32 last[CAST_MAX];
    Vec4 pos;
    void *obj;
    f32 frame;
    u32 parts;
    s32 i, k, id;
    if (!sStory.event || Port_Bt2Fast()) { return; }
    for (i = 0; i < CAST_MAX; i++) {
        if ((id = extra(i)) < 0 || (obj = BtlObj_Get(id)) == NULL) { continue; }
        frame = Bt2Cast_Frame(id);
        if (frame == last[i]) { continue; } /* it stands still: its last mark would come again and again */
        last[i] = frame;
        BtlFxObj_HandleFlagEvents(obj);
        if (i == 1) { krillin(); }
        if (BtlObjAnim_TestEvent(obj, 8)) {
            parts = BtlObjAnim_GetEventArg(obj, 8);
            for (k = 0; k < 19; k++) {
                if (parts & (1U << k)) {
                    Bt2Cast_NodeVelocity(id, BtlObjAnim_MaskToNode(1U << k), &pos);
                    EftSpdLine_SpawnPartStreaks(id, &pos, BtlObjAnim_MaskToNode(1U << k));
                }
            }
        }
        if (BtlObjAnim_TestEvent(obj, 0x80)) { mark_hit(id, obj, 0x80, 6, 9 + dice(2)); }
        if (BtlObjAnim_TestEvent(obj, 0x100)) { mark_hit(id, obj, 0x100, kHit[dice(4)], 2 + dice(2)); }
        BtlCharApi_GetNodePos(id, 3, &pos);
        for (k = 0; k < (s32)(sizeof(kSound) / sizeof(kSound[0])); k++) {
            if (BtlObjAnim_TestEvent(obj, (u64)1 << kSound[k].bit)) { mark_sound(&pos, BANK_FIGHT, kSound[k].sound + dice(kSound[k].some)); }
        }
        if (BtlObjAnim_TestEvent(obj, 0x80000000u)) { mark_sound(&pos, BANK_STAGE, dice(2)); }
    }
}
/* who colour: the Kaio-ken's red body (0) and back to the character's own colours (6) */
extern void BtlObj_SetColorMode(void *obj, s32 bit, s32 on);
static void shot_colour(void) {
    s32 who = Gsc_GetInt(), n = Gsc_GetInt();
    if (extra(who) < 0) { return; }
    Port_Bt2Log("colour: who, which", who, n);
    BtlObj_SetColorMode(BtlObj_Get(extra(who)), 2, n == 0);
}
static s32 Cmd_Shot(s32 phase, void *w) {
    s32 *work = w; /* 0..3: the line being said, as Cmd_Say has it; 5: lines begun; 6: one is being said */
    f32 time;
    s32 shot, due;
    if (phase == GSC_PHASE_BEGIN) {
        work[5] = work[6] = 0;
        shot = Gsc_GetInt();
        memset(sStory.cues, 0, sizeof(sStory.cues));
        sStory.cut = 1;
        Port_Bt2Cut();
        show_present();
        if (sStory.camera != NULL && shot >= 0 && shot < (s32)sStory.camera[0]
            && sStory.camera[shot + 2] > sStory.camera[shot + 1]) {
            DemoCam_ClearFixed();
            sShotNo++;
            sShotIs = shot;

            DemoCam_SetAnim((u8 *)sStory.camera + sStory.camera[shot + 1]);
            DemoCam_SetTime(0.0f);
            DemoCam_Start(); /* its time is the script's, set below */
        }
        return 0;
    }
    if (phase == GSC_PHASE_UPDATE) {
        if (Gsc_GetInt() < Port_Bt2ShotFrom()) { return 1; }
        time = (f32)Gsc_GetCurrentTime() * 0.2f; /* 60 a second */
        if (sStory.event) { time = (f32)(s32)(time + 0.01f); } /* (between two frames a cut would show a place between its two shots) */
        shot = time >= DemoCam_GetLength();
        DemoCam_SetTime(shot ? DemoCam_GetLength() : time);
        show_present();
        while (cue(0, 'v', 10)) { Voice_PlayDefault(1, BT2_FILE(Gsc_GetInt())); }
        while (cue(3, 'y', 0)) { shot_face(0); }
        sSpreadNew = 0;
        find_cuts();
        spread_out();
        if (sStory.event && !sStory.cut && !sSpreadNew) { DemoCam_UpdateNow(); }
        glide_eyes(sStory.cut);
        sStory.cut = 0;
        while (cue(4, 'z', 0)) { shot_face(1); }
        while (cue(6, 'e', 0)) { shot_effect(1); }
        spread_out();
        while (cue(7, 'E', 0)) { shot_effect(0); }
        dust_ring();
        if (sStory.event == 661 && sShotIs == 0 && time >= 365.0f && time <= 368.0f) { Port_Bt2Cut(); } /* he throws himself through the light of the ball: half way, it lay across his chest */
        while (cue(5, 'x', 0)) { Snd_PlaySe(BANK_FIGHT, Gsc_GetInt()); }
        while (cue(8, 's', 0)) { shot_colour(); }
        while (cue(9, 'c', 0)) { due = Gsc_GetInt(); if (extra(due) >= 0) { Bt2Cast_Hide(extra(due), Gsc_GetInt() == 0); } }
        while (cue(10, 'V', 0)) { Bgm_Stop(); }
        while (cue(11, 'j', 0)) { BtlFacade_ShakeCamera(Gsc_GetFloat()); }
        if (cue(1, 'F', 0)) { Fade_Start(1, 0, Gsc_GetFloat()); }
        if (cue(2, 'f', 0)) { Fade_Start(1, 1, Gsc_GetFloat()); }
        if (work[6]) { /* the next line is due: this one makes room once its voice is over */
            due = work[2] > 5 && Voice_IsStopped(0) && Gsc_FindOptionN('m', work[5]) && Gsc_GetCurrentTime() >= Gsc_GetInt() * 10;
            if (!Cmd_Say(phase, w) && !due) { return 0; }
            Cmd_Say(GSC_PHASE_END, w);
            work[6] = 0;
        }
        if (!Gsc_FindOptionN('m', work[5])) { return shot || Port_Bt2Fast(); }
        if (Port_Bt2Fast() || (due = Gsc_GetCurrentTime() - Gsc_GetInt() * 10) >= 0) { /* (30 frames, 300 units a second) */
            if (!Port_Bt2Fast()) { Port_Bt2Log("event line, frames late", sStory.line, due / 10); }
            work[5]++;
            work[6] = 1;
            Cmd_Say(GSC_PHASE_BEGIN, w);
            work[1] = 60; /* the next line has its own time */
        }
        return 0;
    }
    if (work[6]) { Cmd_Say(GSC_PHASE_END, w); work[6] = 0; }
    return 1;
}

static void add(s32 id, GscHandler handler) {
    s32 i;
    for (i = 0; sTable[i].handler != 0; i++) { }
    sTable[i].id = id;
    sTable[i].handler = handler;
}

/* Before a battle is loaded: BT2's commands instead of this game's when the battle's script is a BT2 scene. */
s32 Bt2Story_Begin(s32 script) {
    static const s16 kNop[] = {1003, 1005, 1006, 1007, 1009, 4005, 4006, 4008, 10007,
                               10001, 11001, 12001, 12005, 4007, 13001, 13007};
    s32 i;
    sStory.active = script >= 0 && Bt2Story_IsScript(script + 0x1FF);
    gPortStockBody = stock_body;
    if (!sStory.active) { Port_PreloadNote(0); return 0; }
    Port_PreloadNote(script + 0x1FF - BT2_FILE(0));
    Port_Preload(script + 0x1FF - BT2_FILE(0));
    sStory.event = script + 0x1FF - BT2_FILE(0);
    if (!IS_EVENT(sStory.event)) { sStory.event = 0; }
    sStory.started = sStory.line = sStory.count = sStory.fight = 0;
    sStory.cast[0] = sStory.cast[1] = sStory.mine = sStory.foe = -1;
    for (i = 0; i < SLOT_MAX; i++) { sStory.slotModel[i] = -1; sStory.slotMoves[i] = NULL; }
    sStory.player = sStory.enemy = sStory.map = -1;
    sStory.extras = 0;
    sStory.swapWho = script + 0x1FF - BT2_FILE(0) == DAMAGED_LATER ? 0 : -1;
    sStory.swapObj = sStory.swapRes = -1;
    sStory.song = -1;
    sRays = NULL;
    sPower = sGather = 0;
    sGatherLight = 0.0f;
    sBlack = 0;
    for (i = 0; i < CAST_MAX; i++) {
        sStory.moves[i] = NULL;
        sStory.slot[i] = -1;
        sStory.spot[i] = sStory.model[i] = sStory.obj[i] = sStory.res[i] = -1;
        sStory.firstMove[i] = 0;
        sStory.noBlink[i] = sStory.damaged[i] = sStory.noShadow[i] = 0;
        sStory.at[i][0] = sStory.at[i][1] = sStory.at[i][2] = 0.0f;
        sStory.glancePics[i] = sStory.glance[i] = sStory.glanceTo[i] = sStory.otherEyes[i] = 0;
        sStory.firstLoop[i] = 1;
    }
    for (i = 0; i < 48; i++) { sTable[i].handler = 0; }
    for (i = 0; i < (s32)(sizeof(kNop) / sizeof(kNop[0])); i++) { add(kNop[i], Cmd_Nop); }
    add(1, Cmd_Wait);
    add(1010, Cmd_Fight);
    add(4001, Cmd_LoadChara);
    add(4002, Cmd_Map);
    add(4003, Cmd_LoadCamera);
    add(4004, Cmd_LoadText);
    add(8002, Cmd_Setup);
    add(8003, Cmd_Show);
    add(8004, Cmd_PlaceAt);
    add(8005, Cmd_Turn);
    add(8006, Cmd_Shadow);
    add(8008, Cmd_Damage);
    add(8009, Cmd_Halo);
    add(8010, Cmd_Place);
    add(16002, Cmd_Cry);
    add(9001, Cmd_Move);
    add(10004, (GscHandler)Cmd_FadeIn);
    add(10006, (GscHandler)Cmd_FadeOut);
    add(10009, Cmd_EffectOn);
    add(10010, Cmd_EffectOff);
    add(12004, Cmd_Camera);
    add(12002, Cmd_Shot);
    add(12008, Cmd_Shake);
    add(13002, Cmd_Lines);
    add(13004, Cmd_Say);
    add(15001, Cmd_Song);
    add(16001, Cmd_Sound);
    Gsc_InitDefault(sTable);
    return 1;
}

/* After the script's action 1000 (its files): action 1001, the fight and the lines. */
void Bt2Story_Setup(s32 script) {
    BtlScriptCmdWindow *win;
    s32 i;
    if (!sStory.active) { return; }
    Gsc_RunAction(script, 1001);
    find_cast();
    if (sStory.spots != NULL) { Heap_Free(sStory.spots); }
    sStory.spots = sStory.map >= 0 && !sStory.event ? File_LoadSync(BT2_FILE(sStory.map), NULL, 0) : NULL;
    if (sPart.state == PART_FIGHT && sStory.fight && !sStory.event && sPart.elsewhere == 0 && map_stage(sStory.map) != sPart.stage) {
        sPart.elsewhere = 1; /* the scene first, in its own place; then the fight */
        sStory.fight = 0;
        Port_Bt2Log("the scene is elsewhere: stage, the fight's", map_stage(sStory.map), sPart.stage);
    }
    if (!sStory.fight) { /* an after-fight scene: only its two characters and its stage */
        Battle_ClearWork();
        BattleSetup_SetRule(0, 1, sPart.bgm, 0, 3, map_stage(sStory.map), 0);
        BattleSetup_SetSide(0, 0, 0, 1, 0, 0, 0, 0);
        BattleSetup_SetSide(1, 2, 0, 1, 0, 0, 0, 0);
        set_member(0, 0, sStory.cast[0] >= 0 ? sStory.model[sStory.cast[0]] : BT2_CHARA_FIRST, 0);
        set_member(1, 0, sStory.cast[1] >= 0 ? sStory.model[sStory.cast[1]] : BT2_CHARA_FIRST, 0);
        if (sPart.elsewhere != 1) { Port_Bt2Log("after-fight scene: stage, map", map_stage(sStory.map), sStory.map); }
    }
    for (i = 0; i < 2; i++) { /* the text windows as this game's own story scripts set them */
        win = (BtlScriptCmdWindow *)BtlScript_GetWindow(i);
        *win = *Font_GetStyle();
        win->scaleX = win->scaleY = 0.85f;
        win->unk8 = 1.0f;
        win->color = 0x80FFFFFF;
        win->unk14 = 2; win->unk18 = 9; win->unk1C = 1; win->unk24 = 2;
        win->unk2C = 1; win->unk2E = 1;
        win->color28 = 0x80000000;
        win->x = 256; win->y = 408;
    }
}

/* A round starts: the scene from its beginning. */
/* btl_obj.c: a scene is playing. In a fight a fighter close to the camera turns see-through; in a close-up nobody does. */
/* eft_b.c: from afar the light of two beams is not cut off where it meets the ground */
s32 Bt2Story_LightInFront(void) { return sStory.active && sStory.event == 659 && (sHaze || (sAttack[0].attack != NULL && (sCut == 8 || sCut == 16))); }
/* eft_a.c, eft_b.c: the same for a light at that place in the picture. In the side view everything past Cell's palm: the
   uneven ground would cut pieces off the beam and the dome; he himself stays before the light. */
s32 Bt2Story_LightFrontAt(s32 x, s32 margin) { /* margin: so far before his palm it may begin, 1/16 pixels */
    static s32 age = -1, palm, way;
    if (Bt2Story_LightInFront()) { return 1; }
    if (sOnGround || !sStory.active || sStory.event != 659 || sCut != 11 || sAttack[1].attack == NULL || extra(1) < 0) { return 0; }
    if (age != sAttack[0].age) {
        Vec4 hand, to;
        s32 a[4], b[4];
        age = sAttack[0].age;
        palms(extra(1), &hand);
        wave_to(1, &to);
        hand.w = to.w = 1.0f;
        Bt2Clash_OnScreen(&hand, a);
        Bt2Clash_OnScreen(&to, b);
        palm = a[0];
        way = b[0] < a[0] ? -1 : 1;
    }
    return (x - palm) * way > -margin;
}
/* eft_r.c: Gohan's own charge is smaller, or the ground at his feet would cut its glow off in a line. */
f32 Bt2Story_ChargeSize(s32 objId) {
    float v[3] = { 0.75f, 0.0f, 0.0f };
    Port_Bt2Beams(1091, v);
    return sStory.active && sStory.event == 659 && objId == extra(0) ? v[0] : 1.0f;
}
s32 Bt2Story_NoSmoke(void) { return sStory.active && sStory.event == 659; } /* eft_c.c: its stage has no columns of smoke in BT2 */
s32 Bt2Story_NoVoice(s32 line) { /* btl_char_flag_snd.c: BT2's own lines only, never what an attack is shouted with */
    if (!sStory.active || sStory.event != 659) { return 0; }
    Port_Bt2Log("a fighter's own line, not spoken: line, event", line, sStory.event);
    return 1;
}
s32 Bt2Story_Active(void) { return sStory.active; }
s32 Bt2Story_InScene(void) { return sStory.active && (!sStory.started || !sStory.fight); }

static void remove_extras(void) {
    s32 i;
    for (i = 0; i < CAST_MAX; i++) { Bt2Cast_Remove(&sStory.obj[i], &sStory.res[i]); }
    Bt2Cast_Remove(&sStory.swapObj, &sStory.swapRes);
}
static void make_extras(void) {
    s32 i, n, chara, costume, damaged;
    if (sStory.extras) { return; }
    sStory.extras = 1;
    for (i = 0; i < CAST_MAX; i++) {
        n = sStory.model[i] - BT2_CHARA_FIRST;
        if (sStory.model[i] < 0) { continue; }
        if (is_scene_only(sStory.model[i])) {
            chara = sStory.model[i];
            damaged = Bt2Cast_CreateFile(BT2_FILE(chara), &sStory.obj[i], &sStory.res[i]);
        } else if (n < 0 || n / 9 >= BT2_CHARA_COUNT) {
            continue;
        } else {
            find_story_outfit(n, &chara, &costume, &damaged);
            damaged = Bt2Cast_Create(chara, costume, damaged | sStory.damaged[i], &sStory.obj[i], &sStory.res[i]);
            if (i == sStory.swapWho) { Bt2Cast_Create(chara, costume, 1, &sStory.swapObj, &sStory.swapRes); }
        }
        if (!damaged) { Port_Bt2Log("no room for a scene character", i, chara); continue; }
        Port_Bt2Log("scene character: who, character", i, chara);
        if (sStory.noShadow[i]) { Bt2Cast_Shadow(sStory.obj[i], 0); }
        if (sStory.noBlink[i]) { BtlObj_SetEyeFrame(BtlObj_Get(sStory.obj[i]), 0); }
        play_extra(i, sStory.firstMove[i], sStory.firstLoop[i]);
    }
}
extern s32 BtlPool_Left(void);
void Bt2Story_Reset(void) {
    s32 i;
    if (!sStory.active) { return; }
    sStory.started = 0;
    sStory.line = 0;
    sStory.begun = 0;
    for (i = 0; i < CAST_MAX; i++) {
        sStory.placed[i] = sStory.hidden[i] = 0;
        sStory.glance[i] = sStory.glanceTo[i] = sStory.otherEyes[i] = 0;
    }
    make_extras();
    load_attacks();
    Port_Bt2Log("battle memory left, scene", BtlPool_Left(), sPart.scene);
}

/* The battle is over: the animation files. */
void Bt2Story_Free(void) {
    s32 i;
    Port_PreloadNote(0);
    if (sStory.active && sStory.spots != NULL) { Heap_Free(sStory.spots); }
    sStory.spots = NULL;
    if (sStory.active && sStory.camera != NULL) { if (gDemoCam != NULL) { DemoCam_Reset(); } Heap_Free(sStory.camera); Fade_Reset(1); } /* (when a battle ends, its camera is gone first) */
    sStory.camera = NULL;
    for (i = 0; i < SLOT_MAX; i++) {
        if (sStory.active && sStory.slotMoves[i] != NULL) { Heap_Free(sStory.slotMoves[i]); }
        sStory.slotMoves[i] = NULL;
    }
    free_attacks();
    kamehameha_sounds(0);
    charge_sounds(0);
    struggle_sounds(0);
    sStory.active = 0;
}

/* btl_seq.c: in the fight of a story part this game's own win check applies (its story scripts do without). */
s32 Bt2Story_Fighting(void) { return sStory.active && sStory.started && sStory.fight; }
/* The time is over and that wins this fight. */
s32 Bt2Story_TimeWins(void) { return Bt2Story_Fighting() && sPart.rule == RULE_TIME_WINS; }
/* btl_act_j.c, btl_capi_b.c: the gauge for it stays empty */
s32 Bt2Story_NoSwitch(void) { return Bt2Story_Fighting() && sPart.rule == RULE_ALONE; }
/* A scene without a fight is over: the battle ends. */
s32 Bt2Story_SceneOver(void) { return sStory.active && !sStory.fight && sStory.started; }
/* START during a scene: its commands are ended one after the other (their abort phases). Round 194: one tap took the
   whole scene away without a word; now a tap says how, and START held for two thirds of a second does it. */
static s32 sSkipHeld, sSkipFree; /* round 201: sSkipFree: START has been seen up in this scene (one held since the menu is no order) */
static void skip_scene(void) {
    sSkipHeld = 0;
    Port_Bt2Say("scene skipped (START held): line, frame", sStory.line, sStory.begun);
    Gsc_AbortTask(Battle_GetEventWork()->unk4);
}
s32 Bt2Story_Skip(void) {
    if (!sStory.active || sStory.started) { return 0; }
    if (sSkipHeld == 0 && sSkipFree) { sSkipHeld = 1; Port_Bt2SkipHint(); }
    return 1;
}

/* menu_c_c.c: the result screen is that of a part of BT2's story: money and nothing else. -1 = it is not. */
s32 Bt2Story_Money(void) { return sPart.state == PART_RESULT ? sPart.money : -1; }

extern s32 HistResult_Run(s32 section);
typedef struct Bt2Progress { s32 unk0, baseFile, unk8[11], subMenu, subMenuItem; } Bt2Progress; /* the head of include/menu/menu_c.h's HistProgress */
extern Bt2Progress *gProgress;
extern void *gMenuArc2;
extern void *File_LoadSync(s32 id, void *buf, s32 arg);

/* The money and all else go to the memory card, as after a story fight of this game (it asks nothing by itself). */
extern s32 HistSave_Run(s32 section);
extern s32 Port_Bt2MaySave(void);
void Bt2Story_SaveGame(void) {
    s32 own = gMenuArc2 == NULL;
    if (!Port_Bt2MaySave()) { return; }
    if (own) { gMenuArc2 = File_LoadSync(gProgress->baseFile + 0xC, NULL, 0); }
    HistSave_Run(4);
    if (own) { Heap_Free(gMenuArc2); gMenuArc2 = NULL; }
    Port_Bt2Log("saved to the memory card", 0, 0);
}
static void start_scene(s32 scene) {
    Battle_ClearWork();
    BattleSetup_SetScript(BT2_FILE(scene) - 0x1FF);
}

static s32 sWon; /* the last part was carried through */
s32 Bt2Story_Won(void) { return sWon; }
static void show_result(s32 won) {
    sWon = won;
    sPart.state = PART_RESULT;
    BattleResult_Set(won ? 1 : 2, 1);
    if (gMenuArc2 == NULL) { gMenuArc2 = File_LoadSync(gProgress->baseFile + 0xC, NULL, 0); }
    Port_Bt2Log("result: won, money", won, sPart.money);
    HistResult_Run(3);
    if (won) { Bt2Story_SaveGame(); }
    Heap_Free(gMenuArc2);
    gMenuArc2 = NULL;
    sPart.state = PART_NONE;
}

/* The part's team list lies in the place of BT2's map script, which this game does not use: a count, then up to seven. */
/* The part's narrated event, when it is of that kind; once. */
static s32 start_event(s32 kind) {
    s32 event = sPart.event;
    if (event < 0 || sPart.eventKind != kind) { return 0; }
    sPart.event = -1;
    if (kind == 1) { sPart.state = PART_EVENT; }
    Port_Bt2Log("narrated event: file, kind", event, kind);
    start_scene(event);
    return 1;
}
static void load_team(s32 scene) {
    s32 *file = File_LoadSync(BT2_FILE(scene - 1), NULL, 0), i;
    sPart.mates = 0;
    sPart.event = -1;
    if (file == NULL) { return; }
    sPart.eventKind = file[8];
    if (IS_EVENT(file[9])) { sPart.event = file[9]; }
    for (i = 0; i < file[0] && i < 7; i++) { sPart.team[sPart.mates++] = file[i + 1]; }
    Heap_Free(file);
}

/* Starts a part with its before-fight scene. */
void Bt2Story_StartPart(s32 scene) {
    sWon = 0;
    sPart.state = PART_FIGHT;
    sPart.elsewhere = 0;
    sPart.scene = scene;
    load_team(scene);
    start_scene(scene);
}

/* A battle has ended: 1 = the next battle of the part is set up, 0 = the part is over (after its result screen). */
s32 Bt2Story_Next(void) {
    s32 flags = BattleResult_GetFlags();
    if (Port_Bt2Again()) { Port_Bt2Log("test: the same scene again", sPart.scene, 0); start_scene(sPart.scene); return 1; }
    if (sPart.state == PART_FIGHT) {
        Port_Bt2Log("fight over: result", flags, sPart.rule);
        if (flags & 8) { sPart.state = PART_NONE; return 0; } /* left through the pause menu */
        if (sPart.elsewhere == 1) { sPart.elsewhere = 2; start_scene(sPart.scene); return 1; }
        if ((flags & 1) || sPart.rule == RULE_LOSS_GOES_ON) {
            sPart.state = PART_AFTER;
            if (!start_event(1)) { start_scene(sPart.scene + 1); }
            return 1;
        }
        show_result(0);
    } else if (sPart.state == PART_EVENT) { /* it came first: now the scene after the fight */
        sPart.state = PART_AFTER;
        start_scene(sPart.scene + 1);
        return 1;
    } else if (sPart.state == PART_AFTER) {
        if (start_event(2)) { return 1; }
        show_result(1);
    }
    return 0;
}

/* A fight of BT2's tower: the player's fighters (BT2's numbers, this game's costumes) against model files of BT2. */
static s32 sTower;
s32 Bt2Story_CharaOf(s32 n) { return kChara[n]; }
void Bt2Tower_Fight(s32 *mine, s32 *costume, s32 mines, s32 *foe, s32 *outfit, s32 *cpu, s32 foes, s32 stage, s32 bgm) {
    BtlScriptCmdItems items;
    s32 i;
    memset(&sPart, 0, sizeof(sPart));
    sTower = 1;
    sWon = 0;
    Battle_ClearWork();
    BattleSetup_SetRule(0, 2, song(bgm), 0, 3, stage, 0);
    BattleSetup_SetSide(0, 0, 0, mines, 1, 0, 0, NULL);
    BattleSetup_SetSide(1, 2, 1, foes, 1, 0, 0, NULL);
    for (i = 0; i < 8; i++) { items.id[i] = -1; }
    for (i = 0; i < mines; i++) { BattleSetup_SetMemberByItemIds(0, i, kChara[mine[i]], costume[i], 0, 0, 100, (u32 *)&items); }
    for (i = 0; i < foes; i++) { set_member(1, i, BT2_CHARA_FIRST + 9 * foe[i] + outfit[i], cpu[i]); }
    BattleSetup_Finish();
    Port_Bt2Log("tower fight: stage, opponents", stage, foes);
}
/* 1 = won, 0 = lost, -1 = left through the pause menu. */
s32 Bt2Tower_Over(void) {
    s32 flags = BattleResult_GetFlags();
    sTower = 0;
    Port_Bt2Log("tower fight over: result", flags, 0);
    return flags & 8 ? -1 : flags & 1;
}
/* The two real fighters are not drawn while a scene plays (this game's own hiding works in scripted moves only). */
static void show_fighters(s32 on) {
    Bt2Cast_Show(BattleSide_GetObjId(0), on);
    Bt2Cast_Show(BattleSide_GetObjId(1), on);
}
/* Every unpaused frame: once the scene's main action is over, the fight starts. */
s32 Bt2Story_SceneShown(void) { return sStory.active && sStory.fight && !sStory.event && sPart.state == PART_FIGHT && sPart.elsewhere == 2; }
void Bt2Story_Update(s32 task) {
    extern int Port_TowerFloor(void);
    static s32 frames;
    s32 side, member;
    if ((Bt2Story_Fighting() || sTower || Port_TowerFloor() > 0) && (side = 2 - Port_Bt2Test()) < 2 && ++frames >= 300) {
        frames = 0;
        member = BtlCtrl_GetActiveMember(side); /* only who is fighting: the next one has to come in by itself */
        BtlCtrl_LowerHp(side, member, 0.0f);
        Port_Bt2Log("test: knocked out: side, member", side, member);
    }
    kamehameha_sounds(Bt2Story_InScene());
    charge_sounds(Bt2Story_InScene());
    struggle_sounds(Bt2Story_InScene());
    if (Bt2Story_InScene()) { show_fighters(0); move_sounds(); poses_ahead(); attack_time(); body_lightning(); event_marks(); }
    if (sStory.active && !sStory.begun && !sStory.started) { sStory.begun = 1; sSkipHeld = sSkipFree = 0; begin_scene(); }
    if (sStory.active && !sStory.started && sStory.begun++ == Port_Bt2SkipAt()) { Port_Bt2Log("skipped at line", sStory.line, 0); skip_scene(); }
    if (!BtlPause_StartHeld()) { sSkipFree = 1; }
    if (sSkipHeld > 0) {
        if (!sStory.active || sStory.started || !BtlPause_StartHeld()) { sSkipHeld = 0; } else if (++sSkipHeld > 20) { skip_scene(); }
    }
    if (!sStory.active || sStory.started || Gsc_IsTaskAlive(task)) { return; }
    sStory.started = 1;
    BtlFacade_ShakeCamera(0.0f);
    if (!sStory.fight) { return; } /* the picture stays as the scene left it: Bt2Story_SceneOver ends the battle */
    show_fighters(1);
    remove_extras();
    BtlFacade_BeginWait();
    BtlFacade_CallSeqExtra();
    gBtlScript.cam.active = 0; /* a glide the scene did not wait for would hold the camera in the fight */
    Port_Bt2Cut();
    BtlFacade_ClearFixedCamera();
    Bgm_Play(PORT_BGM_FILE(sPart.bgm));
    Port_Bt2Say("scene over, the fight starts: lines, frames", sStory.line, sStory.begun);
    { extern void Port_Bt2FormsLog(void); Port_Bt2FormsLog(); }
}
#endif

/* Round 184: the roster's powers in a fight of BT2's story (port/include/mod_battle_scale.inc). */
int Port_Bt2FightLeads(int *who) {
    s32 i;
    if (!sStory.active || !sStory.fight) { return 0; }
    for (i = 0; i < 4; i++) { who[i] = sLead[i]; }
    return 1;
}

/* Round 184: the chapters, chosen in the settings window (F1, Match) while the main menu is open, as this build has menus
   of its own: BT2's are not in it. A chapter is three files: its map script, the scene before the fight and the one after. */
#define BT2_PARTS 207
static const s16 kEpisodeStart[] = {0, 17, 20, 23, 26, 46, 49, 54, 61, 64, 88, 93, 100, 103, 111, 132, 138, 149,
                                    156, 161, 167, 173, 182, 191, 198, BT2_PARTS};
static struct { u8 part[BT2_PARTS + 1]; } sDone; /* 0, or the level it was won at + 1 */
static s32 sDoneRead, sPlayingPart = -1;
extern int Port_Setting(const char *name, int def);
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
extern void Port_Bt2Load(void *data, int size);
extern void Port_Bt2Save(const void *data, int size);
int Port_Bt2PartDone(int part) {
    if (!sDoneRead) { sDoneRead = 1; Port_Bt2Load(&sDone, sizeof(sDone)); }
    return part >= 0 && part < BT2_PARTS ? sDone.part[part] : 0;
}
static void start_part(s32 part) {
    s32 level = Port_Setting("bt2_level", 0);
    sPlayingPart = part;
    Bt2Story_SetLevel(level < 0 ? 0 : level > 2 ? 2 : level);
    Bt2Story_StartPart(34 + 3 * part);
}
/* Round 194: a form belongs to the story from some chapter on, for the player and for the computer alike. A chapter is
   counted from 0 in its own order; the what-ifs at the end go back in time and have their own lines. */
s32 Bt2Story_FormInTime(s32 form) {
    static const struct { s16 form, from; } kFrom[] = {
        {30, 11}, {124, 21}, {92, 38}, {93, 40}, {94, 41}, {95, 43}, {127, 53}, {106, 75}, {33, 77}, {42, 77}, {43, 80},
        {107, 79}, {108, 86}, {130, 91}, {132, 93}, {133, 94}, {136, 109}, {48, 123}, {49, 123}, {50, 124}, {6, 121},
        {113, 118}, {114, 122}, {115, 126}, {116, 127}, {117, 130}, {51, 127}, {52, 127}, {149, 127}, {53, 147}, {138, 144},
        {9, 156}, {141, 156}, {142, 157}, {143, 159}, {10, 158}, {38, 170},
    };
    s32 part = sPlayingPart, now = part;
    u32 i;
    if (part < 0) { return 1; }
    if (part >= 17 && part <= 25) { now = part == 22 ? 44 : 21; }       /* Turles, Slug, Bardock: before Namek */
    else if (part >= 49 && part <= 52) { now = 48; }                    /* Cooler: Goku changes in the last one */
    else if (part >= 173 && part <= 181) { now = 16; }                  /* what if: Goku and Raditz */
    else if (part >= 182 && part <= 190) { now = part >= 188 ? 43 : 36; } /* what if: Zarbon */
    else if (part >= 191 && part <= 197) { now = part == 197 ? 87 : part >= 195 ? 85 : 78; } /* what if: Yamcha */
    else if (part >= 198) { now = 130; }                                /* what if: Goku and Vegeta, Buu's days */
    for (i = 0; i < sizeof(kFrom) / sizeof(kFrom[0]); i++) { if (kFrom[i].form == form) { return now >= kFrom[i].from; } }
    switch (form) {
    case 2: case 4: case 15: case 18: case 32: case 35: case 40: case 45: case 47: /* Super Saiyan */
        return now >= 44 && now != 48;
    case 5: case 16: case 19: case 36: /* Super Saiyan 2 */
        return (now >= 85 && now <= 87) || now == 109 || now == 110 || now >= 111;
    }
    return 1;
}
/* Progress_Main's mode 71: 1 = its first battle is set up. */
s32 Bt2Story_Launch(void) {
    s32 part = Port_Setting("bt2_part", 0);
    if (part < 0 || part >= BT2_PARTS || !Port_Bt2HasFile(34 + 3 * part)) { return 0; }
    { extern int Port_ModesLeave(void); Port_ModesLeave(); } /* round 194: nothing of a tower or a team match picked before */
    start_part(part);
    return 1;
}
/* After every battle: 0 = not BT2's, 1 = the next one is set up, 2 = back to the main menu. */
s32 Bt2Story_AfterBattle(void) {
    s32 part = sPlayingPart, i, menu, item, more;
    if (part < 0) { return 0; }
    menu = gProgress->subMenu; item = gProgress->subMenuItem;
    gProgress->subMenu = gProgress->subMenuItem = 0; /* (the result screen shows this game's titles by them) */
    more = Bt2Story_Next();
    gProgress->subMenu = menu; gProgress->subMenuItem = item;
    if (more) { return 1; }
    sPlayingPart = -1;
    if (sWon) {
        i = Port_Setting("bt2_level", 0);
        Port_Bt2PartDone(part);
        if (sDone.part[part] < i + 1) { sDone.part[part] = i + 1; Port_Bt2Save(&sDone, sizeof(sDone)); }
        if (part + 1 < BT2_PARTS) {
            for (i = part + 1; i < BT2_PARTS && !Port_Bt2HasFile(34 + 3 * i); i++) {} /* (over the empty chapters) */
            Port_SettingSave("bt2_part", i < BT2_PARTS ? i : part);
            Port_SettingsWrite();
            for (i = 0; kEpisodeStart[i] < BT2_PARTS && kEpisodeStart[i] != part + 1; i++) {}
            if (kEpisodeStart[i] != part + 1 && Port_Setting("bt2_go_on", 1) && Bt2Story_Launch()) { return 1; }
        }
    }
    return 2;
}
