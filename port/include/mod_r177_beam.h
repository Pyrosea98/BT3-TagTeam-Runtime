/* Round 177: beams with a wind-up out of proportion. Pure, for the test. */
#ifndef MOD_R177_BEAM_H
#define MOD_R177_BEAM_H
#define R177_BEAM_RATE_PCT 300 /* the wind-up's animation: 158 frames of it to 53 */
#define R177_BEAM_HOLD 12      /* frames of the held pose before the shot, at most */
#define R177_BEAM_LONG 200     /* an animation of so many steps (2 a frame) is the long one: it has 316, the others 10 to 40 */
/* moves: whose moves they are (Port_R135Moves: Goku (Super) Blue's are his own and those of every Blue made from
   him). cls: 2 and 3 the Blast 2, 4 the ultimate */
static inline int r177_long_beam(int moves, int cls) { return cls == 4 && moves == 344; }
#endif
