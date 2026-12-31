/* Round 186: the light of the place: what the table's stages do to a fighter at every strength. */
#include <stdio.h>
#include <string.h>
#include "../../include/stage_light.h"
static int bad;
#define CHECK(c, ...) do { if (!(c)) { printf("FAIL "); printf(__VA_ARGS__); puts(""); bad++; } } while (0)
int main(void) {
    static const int rim[3] = {255, 236, 214};
    StageLight o, half;
    int i, k, j;
    CHECK(stage_light_make(0, 100, rim, &o) == 0 && o.lit[0] == 256 && o.shade[2] == 256 && o.rim[1] == 236, "no stage, no light");
    CHECK(!stage_light_row(-1, "") && !stage_light_row(0, "Nobody.unk"), "a stage that is not here");
    for (i = 0; i < STAGE_LIGHTS; i++) {
        const StageLightRow *r = &kStageLight[i];
        const char *n = r->file ? r->file : "";
        int hi = 0, loud;
        CHECK(stage_light_row(r->id, n) == r, "row %d %s is hidden by another", r->id, n);
        CHECK(!stage_light_make(r, 0, rim, &o) && o.lit[0] == 256 && o.rim[0] == 255, "%d %s at 0", r->id, n);
        stage_light_make(r, 50, rim, &half);
        stage_light_make(r, 100, rim, &o);
        for (k = 0; k < 3; k++) {
            CHECK(o.lit[k] >= 226 && o.lit[k] <= 256, "%d %s lit %d = %d", r->id, n, k, o.lit[k]);
            CHECK(o.shade[k] >= 150 && o.shade[k] <= 256, "%d %s shade %d = %d", r->id, n, k, o.shade[k]);
            CHECK(o.rim[k] >= 0 && o.rim[k] <= 255, "%d %s rim %d = %d", r->id, n, k, o.rim[k]);
            CHECK(half.lit[k] >= o.lit[k], "%d %s: half is more than all", r->id, n);
            if (o.lit[k] > hi) { hi = o.lit[k]; }
        }
        /* skin stays skin: red over green over blue after the light, for a fair and a dark one */
        for (j = 0; j < 2; j++) {
            int skin[2][3] = {{250, 200, 160}, {150, 100, 70}}, c[3];
            for (k = 0; k < 3; k++) { c[k] = skin[j][k] * o.lit[k] / 256; }
            CHECK(c[0] > c[1] && c[1] > c[2], "%d %s: skin turned %d %d %d", r->id, n, c[0], c[1], c[2]);
        }
        loud = hi;
        CHECK(loud >= 226, "%d %s is too dark: %d", r->id, n, loud);
    }
    if (!bad) { printf("%d places\nPASS r186: the light of the place\n", STAGE_LIGHTS); }
    return bad != 0;
}
