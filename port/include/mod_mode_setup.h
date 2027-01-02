/* Round 209: what is asked before the tower, the waves and Royal Rumble. Pure: no pointers, no settings; the menu
   (mod_menu_ui.inc) keeps each answer under MO_KeyName. Modes: 1 tower, 2 waves, 3 Royal Rumble. */
#ifndef MOD_MODE_SETUP_H
#define MOD_MODE_SETUP_H
#include "mod_sagas.h"
enum { MO_WHO, MO_PLAYERS, MO_LENGTH, MO_STAGE, MO_HEAL, MO_SAGA, MO_START, MO_N };
struct ModeSetup { int mode, cursor, v[MO_N]; };
/* the rows of each mode, in order; the number of players is not asked when the CPU plays */
static inline int MO_Row(const struct ModeSetup *s, int row) {
    int k, n = 0;
    for (k = 0; k < MO_N; k++) {
        if (k == MO_PLAYERS && (s->mode != 3 || s->v[MO_WHO])) continue;
        if (k == MO_STAGE && s->mode != 3) continue;
        if (k == MO_HEAL && s->mode == 3) continue;
        if (n++ == row) return k;
    }
    return -1;
}
static inline int MO_Rows(const struct ModeSetup *s) { int n = 0; while (MO_Row(s, n) >= 0) n++; return n; }
static inline int MO_Choices(int mode, int key, const short **out) {
    static const short who[] = {0, 1}, players[] = {1, 2, 3, 4}, floors[] = {5, 10, 15, 20, 30}, waves[] = {0, 10, 20, 30}, entrants[] = {10, 20, 30, 40, 50}, stage[] = {4, 6, 8, 10}, heal[] = {0, 1, 2};
    switch (key) {
    case MO_WHO: *out = who; return 2;
    case MO_PLAYERS: *out = players; return 4;
    case MO_LENGTH: *out = mode == 1 ? floors : mode == 2 ? waves : entrants; return mode == 2 ? 4 : 5;
    case MO_STAGE: *out = stage; return 4;
    case MO_HEAL: *out = heal; return 3;
    }
    *out = who; return 0;
}
static inline int MO_Default(int mode, int key) {
    return key == MO_PLAYERS ? 1 : key == MO_LENGTH ? (mode == 1 ? 10 : mode == 2 ? 0 : 20) : key == MO_STAGE ? 10 : 0;
}
/* the nearest of the choices (an older settings file may hold any number) */
static inline int MO_Fix(int mode, int key, int value) {
    const short *c; int n = MO_Choices(mode, key, &c), i, best = 0;
    if (key == MO_SAGA) return value < 0 || value >= SG_COUNT ? 0 : value;
    if (!n) return 0;
    for (i = 1; i < n; i++) { int a = c[i] - value, b = c[best] - value; if ((a < 0 ? -a : a) < (b < 0 ? -b : b)) best = i; }
    return c[best];
}
static inline int MO_Move(int mode, int key, int value, int dir) {
    const short *c; int n = MO_Choices(mode, key, &c), i;
    if (key == MO_SAGA) return (MO_Fix(mode, key, value) + dir + SG_COUNT) % SG_COUNT;
    if (!n) return value;
    value = MO_Fix(mode, key, value);
    for (i = 0; i < n; i++) if (c[i] == value) return c[(i + dir + n) % n];
    return c[0];
}
static inline const char *MO_KeyName(int mode, int key) {
    static const char *const n[3][MO_START] = {{"tower_who", "", "tower_floors", "", "tower_heal", "tower_saga"}, {"waves_who", "", "waves_limit", "", "waves_heal", "waves_saga"}, {"rumble_who", "rumble_players", "rumble_entrants", "rumble_stage", "", "rumble_saga"}};
    return mode >= 1 && mode <= 3 && key >= 0 && key < MO_START ? n[mode - 1][key] : "";
}
/* 1: go; -1: back; 0: still here */
static inline int MO_Step(struct ModeSetup *s, unsigned pressed, unsigned repeat) {
    int n, key;
    if (s->mode < 1 || s->mode > 3) return -1;
    if (pressed & (0x400 | 0x100)) return -1;
    n = MO_Rows(s);
    if (s->cursor < 0 || s->cursor >= n) s->cursor = n - 1;
    if (repeat & 8) { s->cursor = (s->cursor + n - 1) % n; return 0; }
    if (repeat & 4) { s->cursor = (s->cursor + 1) % n; return 0; }
    key = MO_Row(s, s->cursor);
    if (key != MO_START && (repeat & 3)) { s->v[key] = MO_Move(s->mode, key, s->v[key], repeat & 2 ? 1 : -1); return 0; }
    return pressed & 0x200 ? 1 : 0; /* from any row: the help says so */
}
#endif
