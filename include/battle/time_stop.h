#ifndef BATTLE_TIME_STOP_H
#define BATTLE_TIME_STOP_H
/* Whether the time stands still for this fighter: in the game, for everybody while a model change is served. In a
   fight of more than two only for the fighters of that change's scene (btl_char_ctl_b.c, round 193). */
#ifdef PORT
extern s32 Port_TimeStoppedFor(const void *chr);
#define TIME_STOPPED_FOR(chr) Port_TimeStoppedFor(chr)
#else
#define TIME_STOPPED_FOR(chr) BtlChars_IsTimeStopped()
#endif
#endif
