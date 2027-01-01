/* Round 193: the great pairs, trios and squads (combo_moves.h): who forms which, with whom missing, in any order.
   With a file of names ("number|name" a line) every slot of every move has to have somebody of the roster. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../../include/combo_moves.h"
static int bad;
static void is(const char *want, int count, int n, const char *const *who) {
    static unsigned char mask[AM_WHO][AS_MOVES];
    const unsigned char *w[AM_WHO];
    signed char slot[AM_WHO];
    int i, r, m, c;
    for (i = 0; i < n; i++) as_move_mask(who[i], mask[i]);
    for (r = 0; r < n; r++) { /* whoever casts it */
        for (i = 0; i < n; i++) w[i] = mask[(i + r) % n];
        m = as_move_pick(w, n, slot, &c);
        if (strcmp(m < 0 ? "" : kAsMoves[m].en, want) || (m >= 0 && c != count)) {
            if (m >= 0 && slot[0] >= 0 && count < n) continue; /* the one left out casts something else */
            if (m < 0 && count < n) continue;
            printf("FAIL %s first of %d: \"%s\" %d, not \"%s\" %d\n", who[r], n, m < 0 ? "" : kAsMoves[m].en, c, want, count);
            bad++;
        }
        if (m >= 0) { int used = 0, k = 0; for (i = 0; i < n; i++) if (slot[i] >= 0) { if (used & (1 << slot[i])) { puts("FAIL a slot twice"); bad++; } used |= 1 << slot[i]; k++; } if (k != c || slot[0] < 0) { puts("FAIL the count"); bad++; } }
    }
}
#define IS(want, count, ...) do { const char *const w_[] = {__VA_ARGS__}; is(want, count, (int)(sizeof(w_) / sizeof(w_[0])), w_); } while (0)
/* Round 201: the whole table holds together, and the quick mask says what asking key by key says. */
static void table(void) {
    static const char *const who[] = {"Goku (Fin)", "Vegeta Ultra Ego", "Androide #17", "Gohan (Futuro)", "Basil (U.9)", "Majin Buu", "guest"};
    static unsigned char mask[AS_MOVES];
    int m, s, i;
    for (m = 0; m < AS_MOVES; m++) {
        const ComboMove *q = &kAsMoves[m];
        const int n = as_move_size(q);
        if (n < 2 || q->min < 2 || q->min > n || q->must < 0 || q->must > n || strlen(q->es) > 64 || strlen(q->en) > 64) { printf("FAIL row %d %s\n", m, q->en); bad++; }
    }
    for (i = 0; i < (int)(sizeof(who) / sizeof(who[0])); i++) {
        const unsigned o = as_others(who[i]);
        as_move_mask(who[i], mask);
        for (m = 0; m < AS_MOVES; m++) for (s = 0; s < as_move_size(&kAsMoves[m]); s++)
            if (((mask[m] >> s) & 1) != as_alt(who[i], kAsMoves[m].s[s].key, o)) { printf("FAIL mask %s %s\n", who[i], kAsMoves[m].en); bad++; }
    }
}
int main(int argc, char **argv) {
    table();
    IS("Father-Son Kamehameha", 2, "Goku (Super)", "Gohan Super Saiyajin 2");
    IS("Final Flash Kamehameha", 2, "Goku (Fin)", "Vegeta Super Saiyajin 2");
    IS("Blue Radiance", 2, "Goku Super Saiyajin Blue", "Vegeta Blue Evolution");
    IS("Rivals' Sacrifice", 2, "Goku (Inicio)", "Piccoro (Inicio)");
    IS("Legacy of the Future", 2, "Gohan (Futuro)", "Trunks (Espada)");
    IS("Accel Dance", 2, "Androide #17", "Androide #18");
    IS("Double Saiyan Mischief", 2, "Goten", "Trunks (Ni\xC3\xB1o)");
    IS("Cold Clan Supernova", 2, "Golden Freezer", "Metal Cooler");
    IS("Father-Son Galick Gun", 2, "Vegeta (Super)", "Trunks (DBS)");
    IS("Master and Pupil Special Beam Cannon", 2, "Gohan Bestia", "Piccolo (Super) Orange");
    IS("Zero Mortals Judgment", 2, "Black Goku Rose", "Zamas");
    IS("Universe 6 Sisters' Cannon", 2, "Caulifla Super Saiyajin", "Kale Saiyajin Legendario");
    IS("Stereo Justice", 2, "Gamma 1", "Gamma 2");
    IS("Family Kamehameha", 3, "Goku (Fin)", "Gohan", "Goten");
    IS("The Three Super Saiyans", 3, "Goku (Fin) Super Saiyajin", "Vegeta Super Saiyajin", "Trunks Super Saiyajin");
    IS("Universe 7 Final Stand", 3, "Goku (Super)", "Golden Freezer", "Androide 17 (Super)");
    IS("Cold Dynasty Sentence", 3, "Freezer 1\xC2\xAA Forma", "Cooler Forma Final", "King Cold");
    IS("Ginyu Force Special Formation", 5, "Captain Ginyu", "Recoome", "Burter", "Jeice", "Guldo");
    IS("Ginyu Force Special Formation", 4, "Captain Ginyu", "Recoome", "Burter", "Jeice");
    IS("Ginyu Force Special Formation", 3, "Recoome (U.8)", "Burter (U.8)", "Jeice (U.8)");
    IS("Z-Fighters All-Out Assault", 5, "Goku (Fin)", "Gohan", "Krillin", "Tenshinhan", "Piccoro (Fin)");
    IS("Will of Universe 7", 5, "Goku (Super)", "Vegeta (Super)", "Gohan (DBS) Definitivo", "Golden Freezer", "Androide 17 (Super)");
    IS("Low-Class Saiyan Raid", 5, "Bardock", "Toma", "Fasha", "Pumbukin", "Tottepo");
    IS("Father-Son Kamehameha", 2, "Goku (Super)", "Gohan", "Hit"); /* the third one is in none */
    IS("Stolen Identity", 2, "Goku Black", "Vegeta"); /* not that Goku */
    IS("Father-Son Kamehameha", 2, "Goku (Ni\xC3\xB1o)", "Gohan");
    IS("Alliance Between Universes", 2, "Nappa", "Hit");
    /* round 201 */
    IS("Saiyan Vanguard", 2, "Nappa", "Raditz");
    IS("Purple Comet Attack", 2, "Burter", "Jeice");
    IS("Lifelong Friends", 2, "Goku (Fin)", "Krillin");
    IS("Saiyan Revolution", 2, "Goku (Kakumei)", "Vegeta (Kakumei)");
    IS("Destroyer and Angel", 2, "Bills", "Wiss");
    IS("Gods Among Mortals", 2, "Goku Instinto Dominado", "Vegeta Ultra Ego");
    IS("Student of the Grand Tour", 2, "Goku (GT)", "Majuub");
    IS("Rebel Androids", 3, "Androide #16", "Androide #17", "Androide #18");
    IS("Saiyan Invaders", 3, "Raditz", "Nappa", "Vegeta (Explorador)");
    IS("The Son Family", 3, "Goku (Fin)", "Milk", "Gohan");
    IS("Court of the Demon King", 3, "Majin Kuu", "Majin Duu", "Gomah");
    IS("Empire of the Cold Demons", 5, "King Cold", "Frost (U.6)", "Metal Cooler", "Cooler", "Golden Freezer");
    IS("Assassins of Universe 9", 4, "Sorrel (U.9)", "Basil (U.9)", "Lavender (U.9)", "Bergamo (U.9)");
    if (argc > 1) {
        static unsigned char mask[AS_MOVES];
        static int have[AS_MOVES][AM_SLOTS];
        char line[256], *p;
        FILE *f = fopen(argv[1], "r");
        int m, s;
        while (f && fgets(line, sizeof(line), f)) if ((p = strchr(line, '|'))) {
            p[strcspn(p, "\r\n")] = 0;
            as_move_mask(p + 1, mask);
            for (m = 0; m < AS_MOVES; m++) for (s = 0; s < AM_SLOTS; s++) if (mask[m] & (1 << s)) { have[m][s]++; if (argc > 2 && atoi(argv[2]) == m) printf("  %d %s\n", s, p + 1); }
        }
        if (f) fclose(f);
        for (m = 0; m < AS_MOVES; m++) { printf("%2d %-38s", m, kAsMoves[m].en); for (s = 0; s < as_move_size(&kAsMoves[m]); s++) { printf(" %d", have[m][s]); if (!have[m][s]) { printf("(NOBODY)"); bad++; } } puts(""); }
    }
    (void)as_is; (void)as_pair_names;
    puts(bad ? "FAIL r193 moves" : "PASS r193: the great pairs, trios and squads");
    return bad != 0;
}
