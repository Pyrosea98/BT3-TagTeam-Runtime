/* Round 26 roster (ids 624..794, plan in C:\BT3-Native\r26_roster_plan.csv): transformation targets.
 *
 * A form target in the character data is one byte, read against the SOURCE character (sx_resolve(source, target)),
 * so the byte only has to be unique among one character's own targets, not across the whole roster. Round 26
 * characters use the bytes 226..253 (above the SX tokens, which end at 225) and this table says, per source, which
 * character each one means. RULE: a link whose source is an EXISTING character must use a byte that this source does
 * not already use as a raw target (Beta 2.5 ids 165..252 are raw targets for some, e.g. Gas 610/611 -> 229 = Gas
 * Heata, Orange Gigante 609 -> 241/254): check the source's own targets before adding one. No 16-bit change
 * of the data format is needed, and nothing that exists changes: an empty table resolves nothing.
 */
#ifndef MOD_R26_ROSTER_H
#define MOD_R26_ROSTER_H

#define R26_FIRST_ID 624
#define R26_LAST_ID  794
#define R26_TOKEN_FIRST 226
#define R26_TOKEN_LAST  253

typedef struct { unsigned short source; unsigned char token; unsigned short target; } R26FormLink;

/* filled when the characters go in (e.g. { 729, 226, 730 }: Kid Vegeta What If -> SSJ) */
static const R26FormLink kR26FormLinks[] = {
    { 0, 0, 0 } /* end */
};

/* the character a form byte of `source` means, or -1 */
static inline int r26_resolve(int source, int target) {
    int i;
    if (target < R26_TOKEN_FIRST || target > R26_TOKEN_LAST) return -1;
    for (i = 0; kR26FormLinks[i].source; i++)
        if (kR26FormLinks[i].source == source && kR26FormLinks[i].token == target) return kR26FormLinks[i].target;
    return -1;
}
/* the byte that means `target` for `source`, or -1 (to author the data and for the CPU's form search) */
static inline int r26_token(int source, int target) {
    int i;
    for (i = 0; kR26FormLinks[i].source; i++)
        if (kR26FormLinks[i].source == source && kR26FormLinks[i].target == target) return kR26FormLinks[i].token;
    return -1;
}
#endif
