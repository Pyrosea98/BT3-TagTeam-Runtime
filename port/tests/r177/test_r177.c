/* Round 177: the beam with the long wind-up, the texture budget and smooth motion's yield. */
#include <stdio.h>
#include "mod_r177_beam.h"
#include "mod_r177_perf.h"
static int fails;
#define OK(c) do { if (!(c)) { fails++; printf("FAIL %d: %s\n", __LINE__, #c); } } while (0)
int main(void) {
    int i, b; R177Smooth s = {2, 0};
    OK(r177_long_beam(344, 4) && !r177_long_beam(344, 2) && !r177_long_beam(344, 3) && !r177_long_beam(363, 4) && !r177_long_beam(418, 4));
    OK(r177_tex_budget(0) == 1536 && r177_tex_budget(12288) == 2048 && r177_tex_budget(6144) == 1024 && r177_tex_budget(8192) == 1365);
    OK(r177_tex_budget(2048) == 512 && r177_tex_budget(512) == 256);
    OK(r177_tex_choked(2048, 633) == 474 && r177_tex_choked(2048, 300) == 2048 && r177_tex_choked(400, 900) == 400 && r177_tex_choked(0, 900) == 675);
    for (b = 256, i = 0; b < 2048 && i < 100; i++) b = r177_tex_recover(b, 2048);
    OK(b == 2048 && i > 3 && i < 12); OK(r177_tex_recover(256, 0) == 0);
    /* a full fight: 48 ms, of them 14 a picture: down at once, and not back while it would not fit */
    r177_smooth(&s, 48000, 14000, 33366); OK(s.cap == 1);
    for (i = 0; i < 1000; i++) r177_smooth(&s, 34000, 14000, 33366);
    OK(s.cap == 1);
    for (i = 0; i < 89; i++) r177_smooth(&s, 12000, 5000, 33366);
    OK(s.cap == 1); r177_smooth(&s, 12000, 5000, 33366); OK(s.cap == 2);
    /* a duel stays as it is */
    s.cap = 2; for (i = 0; i < 1000; i++) r177_smooth(&s, 24000, 7000, 33366);
    OK(s.cap == 2);
    /* one that just does not fit does not go back and forth */
    s.cap = 1; s.calm = 0; for (i = 0; i < 1000; i++) r177_smooth(&s, 21000, 9000, 33366);
    OK(s.cap == 1);
    /* one long tick in a duel does not yield, three do */
    { int a = 20000, k; a = r177_smooth_avg(a, 140000, 33366); OK(a < 33366 * 96 / 100); a = r177_smooth_avg(a, 20000, 33366); OK(a < 27000);
      for (a = 20000, k = 0; a <= 33366 * 96 / 100 && k < 20; k++) a = r177_smooth_avg(a, 48000, 33366);
      OK(k >= 2 && k <= 4); }
    printf(fails ? "R177 %d fallos\n" : "R177 ok\n", fails);
    return fails != 0;
}
