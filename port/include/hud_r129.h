/*
 * hud_r129.h -- Round 129: one frame over the head of a fighter with a mechanic and a form that wears: the mechanic (or
 * the Kaioken) is the thick bar that fills, the form's stamina the thin line under it that empties, and one text.
 * After Neon's resolver and Gemini's layout. Pure.
 */
#ifndef HUD_R129_H
#define HUD_R129_H
enum { HUD_R129_OWN = 0, HUD_R129_WEAR_LOW, HUD_R129_WEAR_CRIT };
typedef struct { int host; int text; } HudR129; /* host: 0 the wear bar on its own (as before), 1 under the mechanic, 2 under the Kaioken */
static inline HudR129 hud_r129(int on, int mech, int kaioken, int kk_locked, int kk_tension, int wear, int warn) {
    HudR129 o = { 0, HUD_R129_OWN };
    if (!on || wear < 0) return o;
    if (kaioken > 1) o.host = 2; else if (mech) o.host = 1; else return o;
    /* what matters most, in this order: locked Kaioken, form giving way, strain at its limit, form low, the usual */
    if (kk_locked) return o;
    if (warn >= 2) o.text = HUD_R129_WEAR_CRIT;
    else if (warn == 1 && !(kaioken > 1 && kk_tension >= 900)) o.text = HUD_R129_WEAR_LOW;
    return o;
}
#endif
