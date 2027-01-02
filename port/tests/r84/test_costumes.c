/* Round 84b/88: costume data checks without the game (gcc -std=c99 -I port/include). */
#include <stdio.h>
#include <string.h>
#include "mod_costume_variants.h"
#include "mod_super_exp.h"
#include "mod_costume_r88.h"
#include "hd_recolor.h"
static int total, fails;
#define CHECK(c, m) do { total++; if (!(c)) { fails++; printf("FAIL %s\n", m); } } while (0)
int main(void) {
    const SuperExpCharInfo *d = sx_find(561);
    CHECK(d != NULL && d->costumes == 6, "T84B_561_SIX_COSTUMES");
    CHECK(sx_file_id(561, 5, 0, 0) == sx_file_id(561, 4, 0, 0), "T84B_561_T6_MODEL_EQ_T5");
    CHECK(cv_hp_override(159, 5) == cv_hp_override(159, 4) && cv_hp_override(159, 4) == 150000, "T84B_159_T6_HP");
    CHECK(cv_power_override(159, 5) != NULL && strcmp(cv_power_override(159, 5), "85M") == 0, "T84B_159_T6_POWER");
    CHECK(cv_hp_override(281, 5) == cv_hp_override(281, 4), "T84B_281_T6_EQ_T5");
    /* Round 88 */
    CHECK(r88_stat_costume(14, 4) == 3 && r88_stat_costume(15, 4) == 3 && r88_stat_costume(14, 3) == 3 && r88_stat_costume(14, 2) == 2, "T88_GOHAN_T5_EQ_T4");
    CHECK(r88_stat_costume(41, 5) == 0 && r88_stat_costume(42, 5) == 0 && r88_stat_costume(41, 4) == 4 && r88_stat_costume(40, 5) == 5, "T88_TRUNKS_T6_EQ_T1");
    CHECK(!r88_form_allowed(14, 4, 16) && !r88_form_allowed(15, 4, 16) && r88_form_allowed(14, 4, 15) && r88_form_allowed(14, 3, 16), "T88_GOHAN_T5_UP_TO_SSJ");
    CHECK(!r88_form_allowed(41, 5, 43) && !r88_form_allowed(42, 5, 43) && r88_form_allowed(41, 5, 42) && r88_form_allowed(41, 0, 43), "T88_TRUNKS_T6_UP_TO_DAI_NI");
    CHECK(r88_costume_count(14) == 5 && r88_costume_count(43) == 6 && r88_costume_count(40) == -1, "T88_COUNTS");
    /* Round 90: Cell Traje 5 (1a forma only) and Traje 6 (1a <-> 2a) */
    CHECK(r88_costume_count(105) == 6 && r88_costume_count(106) == 6 && r88_costume_count(107) == -1, "T90_CELL_COUNTS");
    CHECK(r88_stat_costume(105, 4) == 0 && r88_stat_costume(105, 5) == 0 && r88_stat_costume(106, 5) == 0 && r88_stat_costume(105, 3) == 3, "T90_CELL_COPY_T1");
    CHECK(r88_costume_count(428) == 4 && r88_stat_costume(428, 2) == 0 && r88_stat_costume(428, 3) == 1 && r88_stat_costume(428, 1) == 1 && r93_is_hit_anime(428, 3) && !r93_is_hit_anime(428, 1) && !r88_form_allowed(428, 2, 59) && r88_form_allowed(428, 0, 428), "T93_HIT_ANIME_T5");
    CHECK(r88_costume_count(544) == 3 && r88_stat_costume(544, 2) == 0 && r88_stat_costume(544, 1) == 1 && r94_is_dyspo_light(544, 2), "T94_DYSPO_T3");
    CHECK(!r88_form_allowed(105, 4, 106) && r88_form_allowed(105, 5, 106) && !r88_form_allowed(106, 5, 107) && r88_form_allowed(106, 5, 105) && r88_form_allowed(106, 0, 107), "T90_CELL_FORMS");
    { /* Round 95: a 2x2 image, two colours; HD 2x; palette B swaps red for blue */
      uint32_t sd[4] = { 0x800000FFu, 0x800000FFu, 0x80FFFFFFu, 0x80FFFFFFu }, sdB[4], hd[16], out[16]; uint8_t grp[4]; int q, n;
      for (q = 0; q < 16; q++) { int y = q / 4; hd[q] = y < 2 ? (q % 2 ? 0x800000F0u : 0x80000010u + 0xF0u - 0x10u) : 0x80FFFFFFu; }
      for (q = 0; q < 4; q++) sdB[q] = sd[q] == 0x800000FFu ? 0x80FF0000u : sd[q];
      n = hd_recolor(sdB, 2, 2, hd, 2, out, grp);
      CHECK(n == 2 && (out[0] & 0xFF) == 0 && ((out[0] >> 16) & 0xFF) >= 0xF0 && out[15] == 0x80FFFFFFu, "T95_RECOLOR_SWAPS_COLOUR");
      CHECK(hd_recolor(sdB, 2, 2, hd, 0, out, grp) == -1 && hd_recolor(sdB, 2, 2, hd, 2, out, 0) == -1, "T95_RECOLOR_GUARDS"); }
    printf("%s: %d of %d checks passed\n", fails ? "FAILED" : "PASS costumes", total - fails, total);
    return fails != 0;
}
