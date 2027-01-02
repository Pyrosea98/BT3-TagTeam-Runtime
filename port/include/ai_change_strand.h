/* Round 133e: a model change nobody will acknowledge. Pure (integers only), tested by test_strand_r133.c.
   The battle time stands still while a change is being served, and the change ends when its fighter, inside the
   action that asked for it, says "swap now" and "done". A fighter taken out of that action (a dodge that vanishes
   in the middle of the scene of an ultimate, a form given up on the same frame) never says it: the time stayed
   stopped for good and everybody with it (the exam's logs: 319 fights that stood still for 10 s). */
#ifndef AI_CHANGE_STRAND_H
#define AI_CHANGE_STRAND_H
#define AI_STRAND_LEFT 45   /* 1.5 s: its fighter is in an action that has nothing to do with a change */
#define AI_STRAND_SCENE 360 /* 12 s: it still is in a scene, but the scene does not move on */
#define AI_STRAND_STORY 300 /* 10 s in Story (30 s inside a scene): its own scenes are given their time first */
/* The actions that ask for a change and acknowledge it: transformations and swaps, and the big techniques' scenes. */
static inline int ai_change_scene_act(int a) { return (a >= 0xEC && a <= 0xF8) || (a >= 0x104 && a <= 0x13F); }
/* state: 3 the files are in memory, 4 the swap is allowed. asked: the fighter's action when it asked. now: its action.
   ticks: frames (30 a second, none while paused) it has been so. 1 = finish it without its fighter. */
static inline int ai_change_stranded(int state, int asked, int now, int ticks, int story) {
    if (state != 3 && state != 4) return 0;
    if (story) return ticks >= (ai_change_scene_act(now) || now == asked ? AI_STRAND_STORY * 3 : AI_STRAND_STORY);
    return ticks >= (ai_change_scene_act(now) || now == asked ? AI_STRAND_SCENE : AI_STRAND_LEFT);
}
/* Two fighters changing at once: the scene of one holds the other still, whose change it is waiting for. frozen: the
   owner of the change is held. other: another fighter is in its own change of form (0xEC..0xF8). 1 = finish it now. */
#define AI_STRAND_CROSS 60 /* 2 s */
static inline int ai_change_crossed(int state, int frozen, int other, int ticks) {
    return (state == 3 || state == 4) && frozen && other >= 0xEC && other <= 0xF8 && ticks >= AI_STRAND_CROSS;
}
/* Round 193: the time stands still while a change is served, for the two of its scene; in a fight of more than two
   everybody else goes on. act: the action of the change's owner. in_scene: this fighter is the owner, the other one of
   his rush sequence or his target. changing: it has a change of its own. held: what a change of form holds near it.
   1 = the time stands still for this fighter. */
static inline int ai_change_stops(int act, int in_scene, int changing, int held) {
    if (in_scene || changing) return 1;
    return (act >= 0x104 && act <= 0x13F) ? 0 : held != 0;
}
/* 1 = this fighter may vanish out of its action: not in a scene, and no change of its own on its way. */
static inline int ai_change_may_vanish(int act, int pending) { return !pending && act < 0xEC; }
#endif
