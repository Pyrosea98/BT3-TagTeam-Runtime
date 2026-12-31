/* The pairs of the combined attacks: every one can be reached, and the names of the roster find the right one.
   With a file of names ("number|name" a line) it also lists how many fighters have a pair. */
#include <stdio.h>
#include <string.h>
#include "../../include/combo_pairs.h"
static int bad;
static void is(const char *a, const char *b, const char *want) {
    int i = as_pair_names(a, b), j = as_pair_names(b, a);
    const char *got = i < 0 ? "" : kAsPairs[i].en;
    if (i != j || strcmp(got, want)) { printf("FAIL %s + %s: \"%s\", not \"%s\"\n", a, b, got, want); bad++; }
}
int main(int argc, char **argv) {
    static char name[2000][96], line[256];
    static int uses[AS_PAIRS + 1];
    int n = 0, i, j, with = 0;
    is("Goku (Medio)[7]", "Gohan (Ni\xC3\xB1o)[3]", "Father-Son Kamehameha");
    is("Bills[160]", "Wiss[160]", "Angelic Destruction");
    is("Beerus (Kakumei)", "Goku (Kakumei)", "Battle of Gods");
    is("Goku (Inicio)", "Krillin", "Turtle School Kamehameha");
    is("Piccoro (Medio) Saga Namek", "Nail", "Namekian Souls");
    is("Black Goku Rose[55]", "Zamas[20]", "Zero Mortals Plan");
    is("Goku Black (What-If)", "Gohan[7]", "His Father's Face");
    is("Buu Gohan Absorbido", "Goku (Fin)", "Earrings at the Last Second");
    is("Gohan (Futuro)[7]", "Trunks[7]", "Master and Pupil of the Future");
    is("Gohan (Futuro)[7]", "Trunks (Ni\xC3\xB1o)[7]", "Half-Saiyan Training");
    is("Rey Vegeta", "Vegeta (Super)[7]", "Royal Saiyan Blood");
    is("Rey Vegeta", "Goku (Fin)", "King and Common Soldier");
    is("Androide #17", "Androide #18", "Infinite Energy Barrage");
    is("Super 17[45]", "Androide #18", "Parted Siblings");
    is("Goku Super Saiyajin Blue[55]", "Androide 8[2]", "The Mountain Friend");
    is("Vegeta (Cell) Dai San Dankai", "Androide #18[7]", "Broken Arm, Broken Pride");
    is("Garlic Jr.[2]", "Cell[15]", "Science and Sorcery");
    is("Iwan (U.1)", "Awamo (U.1)", "Destruction of Universe 1");
    is("guest", "guest", "Guests From Other Worlds");
    is("Androides 17 y 18 (What-If)", "Goku (Fin)", "Two Bodies, One Mind");
    is("Goku y Shin (What-If)", "Vegeta", "The God and the Prince");
    is("Gamma 1", "Gamma 2", "Double Gamma");
    is("Majin Buu", "Mr Satan[1]", "Best of Friends");
    is("Cell Jr.", "Cell (New Hope)", "Perfect Family");
    if (argc > 1) {
        FILE *f = fopen(argv[1], "rb");
        while (f && n < 2000 && fgets(line, sizeof line, f)) { char *p = strchr(line, '|'); if (p) { p[strcspn(p, "\r\n")] = 0; snprintf(name[n++], 96, "%s", p + 1); } }
        static unsigned char A[AS_PAIRS][2000], B[AS_PAIRS][2000];
        int k;
        for (k = 0; k < AS_PAIRS; k++) for (i = 0; i < n; i++) { A[k][i] = (unsigned char)as_is(name[i], kAsPairs[k].a); B[k][i] = (unsigned char)as_is(name[i], kAsPairs[k].b); }
        for (i = 0; i < n; i++) { int any = 0; for (j = 0; j < n; j++) if (i != j) for (k = 0; k < AS_PAIRS; k++) if ((A[k][i] && B[k][j]) || (B[k][i] && A[k][j])) { uses[k]++; any = 1; break; } with += any; }
        printf("%d pairs, %d of %d fighters have a partner\n", AS_PAIRS, with, n);
        for (i = 0; i < AS_PAIRS; i++) if (!uses[i] && strcmp(kAsPairs[i].a, "guest")) { printf("FAIL nobody for %s + %s\n", kAsPairs[i].a, kAsPairs[i].b); bad++; }
    }
    if (!bad) printf("PASS r185: the pairs of the combined attacks\n");
    return bad != 0;
}
