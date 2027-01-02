/* Round 160: the frames of the bars over the head. One family (lacquered plate, metal edge, gloss, a medallion with an
   icon at the left) and a silhouette of its own for each mechanic, so each one can be told by its shape and icon and not
   only by its colour. The icon and the edge are left as they are with reduced effects; only movement goes away. */
enum { MH_PLAIN = 0, MH_JAGGED, MH_SPIKED, MH_CONCAVE, MH_EYE, MH_ARROW, MH_SCYTHE, MH_ARMOUR, MH_CAPSULE, MH_STEPS, MH_CLOCK };
enum { MI_NONE = -1, MI_HOUR = 0, MI_CLAWS, MI_HAKAI, MI_VORTEX, MI_EYE, MI_STAR, MI_SCYTHE, MI_SHIELD, MI_CORE, MI_BOLT, MI_CLOCK, MI_FIST, MI_FLAME };
struct MhBarLook { int shape = MH_PLAIN, icon = MI_NONE; ImU32 edge = 0; int key = -1; int slot = 0; int actor = 0; bool effects = false; };
static ImU32 mh_fade(ImU32 c, float a) { return (c & 0x00FFFFFFu) | ((ImU32)(((c >> 24) & 255) * mh_clamp(a)) << 24); }
/* seconds since 'key' last changed for this actor and bar (a step up, a lap, a seal, a phase); large at first */
static float mh_moment(int slot, int actor, int key, float t) {
 static int last[4][FP_ACTORS]; static float at[4][FP_ACTORS]; static bool init;
 if (!init) { init = true; for (int s = 0; s < 4; s++) for (int i = 0; i < FP_ACTORS; i++) { last[s][i] = -1; at[s][i] = -99.f; } }
 if (slot < 0 || slot > 3 || actor < 0 || actor >= FP_ACTORS || key < 0) return 99.f;
 if (key != last[slot][actor]) { if (last[slot][actor] >= 0 && key > last[slot][actor]) at[slot][actor] = t; last[slot][actor] = key; }
 float dt = t - at[slot][actor]; return dt < 0 ? 99.f : dt;
}
static void mh_poly(ImDrawList *d, const ImVec2 *p, int n, ImU32 fill, ImU32 edge, float w) {
 d->AddConcavePolyFilled(p, n, fill); d->AddPolyline(p, n, edge, ImDrawFlags_Closed, w);
}
/* the outline of a plate around lo..hi, 'g' away from it */
static int mh_outline(int shape, ImVec2 lo, ImVec2 hi, float g, float k, ImVec2 *o) {
 const float x0 = lo.x - g, x1 = hi.x + g, y0 = lo.y - g, y1 = hi.y + g, m = (y0 + y1) * .5f, h = y1 - y0, c = h * .42f; int n = 0;
#define P(X, Y) o[n++] = ImVec2(X, Y)
 switch (shape) {
 case MH_JAGGED: P(x0 - 1.2f * k, y0 - 1.3f * k); P(x0 + 5 * k, y0); P(x1 - 5 * k, y0); P(x1 + 2.4f * k, y0 - 1.6f * k); P(x1 + .6f * k, m - .6f * k); P(x1 + 3.4f * k, m + .4f * k); P(x1 + .4f * k, y1 - .9f * k); P(x1 + 1.6f * k, y1 + 1.6f * k); P(x1 - 6 * k, y1); P(x0 + 4 * k, y1); P(x0 - 1.6f * k, y1 + 1.2f * k); P(x0, m); break;
 case MH_SPIKED: P(x0, y0); P((x0 + x1) * .5f - 5 * k, y0); P((x0 + x1) * .5f, y0 - 2.2f * k); P((x0 + x1) * .5f + 5 * k, y0); P(x1, y0); P(x1 + 4.2f * k, m); P(x1, y1); P(x0, y1); P(x0 - 2.5f * k, m); break;
 case MH_CONCAVE: P(x0 + 2.4f * k, y0); P(x1 - 2.4f * k, y0); P(x1 - .7f * k, y0 + 1.1f * k); P(x1 + 1.6f * k, y0 - .6f * k); P(x1 + .7f * k, m); P(x1 + 1.6f * k, y1 + .6f * k); P(x1 - .7f * k, y1 - 1.1f * k); P(x1 - 2.4f * k, y1); P(x0 + 2.4f * k, y1); P(x0, y1 - 1.1f * k); P(x0, y0 + 1.1f * k); break;
 case MH_EYE: P(x0 - 1.4f * k, y0); P((x0 + x1) * .5f - 8 * k, y0); P((x0 + x1) * .5f - 4.5f * k, y0 - 2.4f * k); P((x0 + x1) * .5f + 4.5f * k, y0 - 2.4f * k); P((x0 + x1) * .5f + 8 * k, y0); P(x1 + 2.6f * k, y0); P(x1 - .4f * k, y1); P(x0 + 1.4f * k, y1); break;
 case MH_ARROW: P(x0, y0); P(x1 - .5f * k, y0); P(x1 - .5f * k, y0 - 1.5f * k); P(x1 + 5.2f * k, m); P(x1 - .5f * k, y1 + 1.5f * k); P(x1 - .5f * k, y1); P(x0, y1); break;
 case MH_SCYTHE: P(x0, y0 + .8f * k); P(x1 - 9 * k, y0); P(x1 + 1.5f * k, y0 - 1.2f * k); P(x1 + 6.6f * k, y0 - 3.6f * k); P(x1 + 3.6f * k, y0 + 1.6f * k); P(x1 - .2f * k, y1); P(x0 + 1.2f * k, y1); break;
 case MH_ARMOUR: P(x0, y0 - .8f * k); P(x0 + 7 * k, y0 - .8f * k); P(x0 + 8 * k, y0); P(x1 - 8 * k, y0); P(x1 - 7 * k, y0 - .8f * k); P(x1 + 1.2f * k, y0 - .8f * k); P(x1 + 1.2f * k, y1 - .6f * k); P(x1 - 2 * k, y1 + 1.2f * k); P(x1 - 7 * k, y1 + 1.2f * k); P(x1 - 8 * k, y1); P(x0 + 8 * k, y1); P(x0 + 7 * k, y1 + 1.2f * k); P(x0, y1 + .6f * k); break;
 case MH_CAPSULE: for (int i = 0; i <= 6; i++) { float a = -1.5708f + i * .5236f; P(x1 + cosf(a) * h * .5f, m + sinf(a) * h * .5f); } P(x0, y1); P(x0, y0); break;
 case MH_STEPS: P(x0, y0); P(x1 - 1 * k, y0); P(x1 + 2.6f * k, m); P(x1 - 1 * k, y1); P(x0, y1); break;
 case MH_CLOCK: P(x0, y0); P(x1 - c, y0); P(x1, y0 + c); P(x1, y1 - c); P(x1 - c, y1); P(x0, y1); break;
 default: P(x0 + c, y0); P(x1 - c * .2f, y0); P(x1 + c, m); P(x1 - c * .2f, y1); P(x0 + c, y1); P(x0 - c * .4f, m); break;
 }
#undef P
 return n;
}
static void mh_icon(ImDrawList *d, int icon, ImVec2 c, float r, ImU32 col, float k, float t, float f) {
 const float w = 1.1f * k; const ImU32 dark = IM_COL32(12, 10, 16, 240);
 switch (icon) {
 case MI_HOUR: { /* the hourglass of a form */
  d->AddTriangleFilled(ImVec2(c.x - r * .62f, c.y - r * .74f), ImVec2(c.x + r * .62f, c.y - r * .74f), ImVec2(c.x, c.y), mh_fade(col, .35f + .65f * f));
  d->AddTriangleFilled(ImVec2(c.x, c.y), ImVec2(c.x + r * .62f, c.y + r * .74f), ImVec2(c.x - r * .62f, c.y + r * .74f), mh_fade(col, 1.f - .65f * f));
  d->AddLine(ImVec2(c.x - r * .78f, c.y - r * .80f), ImVec2(c.x + r * .78f, c.y - r * .80f), col, w); d->AddLine(ImVec2(c.x - r * .78f, c.y + r * .80f), ImVec2(c.x + r * .78f, c.y + r * .80f), col, w); break; }
 case MI_CLAWS: for (int i = -1; i <= 1; i++) { float o = i * r * .46f; d->AddTriangleFilled(ImVec2(c.x + o - r * .34f, c.y - r * .84f), ImVec2(c.x + o + r * .16f, c.y - r * .10f), ImVec2(c.x + o + r * .24f, c.y + r * .84f), col); } break;
 case MI_HAKAI: { /* a drop of fire broken by a crack */
  ImVec2 p[6] = { ImVec2(c.x, c.y - r), ImVec2(c.x + r * .62f, c.y - r * .05f), ImVec2(c.x + r * .42f, c.y + r * .66f), ImVec2(c.x, c.y + r * .86f), ImVec2(c.x - r * .42f, c.y + r * .66f), ImVec2(c.x - r * .62f, c.y - r * .05f) };
  d->AddConvexPolyFilled(p, 6, col); d->AddLine(ImVec2(c.x + r * .10f, c.y - r * .62f), ImVec2(c.x - r * .18f, c.y + r * .05f), dark, w); d->AddLine(ImVec2(c.x - r * .18f, c.y + r * .05f), ImVec2(c.x + r * .14f, c.y + r * .62f), dark, w); break; }
 case MI_VORTEX: for (int i = 0; i < 3; i++) { float a = t * 1.6f + i * 2.0944f; mh_arc(d, ImVec2(c.x + cosf(a) * r * .22f, c.y + sinf(a) * r * .22f), r * .62f, a, a + 1.9f, col, w * 1.1f); } d->AddCircleFilled(c, r * .22f, col, 8); break;
 case MI_EYE: { ImVec2 p[6] = { ImVec2(c.x - r * .95f, c.y), ImVec2(c.x - r * .35f, c.y - r * .56f), ImVec2(c.x + r * .35f, c.y - r * .56f), ImVec2(c.x + r * .95f, c.y), ImVec2(c.x + r * .35f, c.y + r * .56f), ImVec2(c.x - r * .35f, c.y + r * .56f) };
  d->AddConvexPolyFilled(p, 6, col); d->AddCircleFilled(c, r * .44f, dark, 12); d->AddRectFilled(ImVec2(c.x - r * (.07f + .12f * f), c.y - r * .36f), ImVec2(c.x + r * (.07f + .12f * f), c.y + r * .36f), col, r * .1f); break; }
 case MI_STAR: for (int i = 0; i < 4; i++) { float a = i * 1.5707963f; d->AddTriangleFilled(ImVec2(c.x + cosf(a) * r * .96f, c.y + sinf(a) * r * .96f), ImVec2(c.x + cosf(a + .7854f) * r * .30f, c.y + sinf(a + .7854f) * r * .30f), ImVec2(c.x + cosf(a - .7854f) * r * .30f, c.y + sinf(a - .7854f) * r * .30f), col); } d->AddCircleFilled(c, r * .34f, col, 10); break;
 case MI_SCYTHE: d->AddLine(ImVec2(c.x - r * .62f, c.y + r * .82f), ImVec2(c.x + r * .38f, c.y - r * .72f), col, w * 1.1f); { ImVec2 p[5] = { ImVec2(c.x + r * .50f, c.y - r * .84f), ImVec2(c.x - r * .30f, c.y - r * .78f), ImVec2(c.x - r * .92f, c.y - r * .10f), ImVec2(c.x - r * .26f, c.y - r * .44f), ImVec2(c.x + r * .30f, c.y - r * .44f) }; d->AddConcavePolyFilled(p, 5, col); } break;
 case MI_SHIELD: { ImVec2 p[5] = { ImVec2(c.x - r * .72f, c.y - r * .70f), ImVec2(c.x + r * .72f, c.y - r * .70f), ImVec2(c.x + r * .66f, c.y + r * .20f), ImVec2(c.x, c.y + r * .92f), ImVec2(c.x - r * .66f, c.y + r * .20f) }; d->AddConvexPolyFilled(p, 5, col); d->AddLine(ImVec2(c.x, c.y - r * .52f), ImVec2(c.x, c.y + r * .56f), dark, w); d->AddLine(ImVec2(c.x - r * .48f, c.y - r * .22f), ImVec2(c.x + r * .48f, c.y - r * .22f), dark, w); break; }
 case MI_CORE: d->AddCircleFilled(c, r * .40f, col, 12); d->AddCircle(c, r * .72f, col, 16, w * .9f); for (int i = 0; i < 3; i++) { float a = t * 1.3f + i * 2.0944f; d->AddCircleFilled(ImVec2(c.x + cosf(a) * r * .72f, c.y + sinf(a) * r * .72f), r * .20f, col, 8); } break;
 case MI_BOLT: { ImVec2 p[6] = { ImVec2(c.x + r * .30f, c.y - r * .96f), ImVec2(c.x - r * .62f, c.y + r * .16f), ImVec2(c.x - r * .06f, c.y + r * .16f), ImVec2(c.x - r * .30f, c.y + r * .96f), ImVec2(c.x + r * .62f, c.y - r * .18f), ImVec2(c.x + r * .06f, c.y - r * .18f) }; d->AddConcavePolyFilled(p, 6, col); break; }
 case MI_CLOCK: d->AddCircle(c, r * .80f, col, 18, w); d->AddLine(c, ImVec2(c.x, c.y - r * .56f), col, w); d->AddLine(c, ImVec2(c.x + sinf(t * 2.f) * r * .52f, c.y - cosf(t * 2.f) * r * .52f), col, w * .8f); break;
 case MI_FLAME: { ImVec2 p[7] = { ImVec2(c.x - r * .10f, c.y - r * .98f), ImVec2(c.x + r * .30f, c.y - r * .30f), ImVec2(c.x + r * .52f, c.y - r * .46f), ImVec2(c.x + r * .60f, c.y + r * .36f), ImVec2(c.x, c.y + r * .88f), ImVec2(c.x - r * .60f, c.y + r * .36f), ImVec2(c.x - r * .46f, c.y - r * .26f) }; d->AddConcavePolyFilled(p, 7, col); d->AddCircleFilled(ImVec2(c.x, c.y + r * .38f), r * .24f, IM_COL32(255, 255, 235, 235), 10); break; }
 case MI_FIST: d->AddRectFilled(ImVec2(c.x - r * .62f, c.y - r * .12f), ImVec2(c.x + r * .60f, c.y + r * .56f), col, r * .2f); for (int i = 0; i < 4; i++) d->AddCircleFilled(ImVec2(c.x + (i - 1.5f) * r * .33f, c.y - r * .22f), r * .23f, col, 8); d->AddLine(ImVec2(c.x - r * .36f, c.y + r * .20f), ImVec2(c.x + r * .20f, c.y + r * .20f), dark, w * .8f); break;
 }
}
/* the round medallion the icon sits on */
static void mh_medal(ImDrawList *d, int icon, ImVec2 c, float r, ImU32 edge, ImU32 col, float k, float t, float f, float a) {
 d->AddCircleFilled(ImVec2(c.x, c.y + .7f * k), r * 1.10f, IM_COL32(0, 0, 0, (int)(110 * a)), 24);
 d->AddCircleFilled(c, r * 1.04f, mh_fade(edge, a), 24); d->AddCircleFilled(c, r * .84f, IM_COL32(16, 13, 22, (int)(250 * a)), 24);
 mh_arc(d, c, r * .94f, 3.5f, 5.0f, IM_COL32(255, 255, 255, (int)(170 * a)), .6f * k);
 mh_icon(d, icon, c, r * .62f, mh_fade(col, a), k * .8f, t, f);
}
/* Round 114, redrawn: a state bar over the head: plate, two-tone fill with gloss and a bright front, quarter marks, a
   white trail of what was just lost, a red breath when critical, and a wave and a flash when its key goes up. */
static void mh_state_bar(ImDrawList *d, float cx, float y, float k, float f, ImU32 c0, ImU32 c1, float *trail, bool crit, float t, float alpha, const MhBarLook &L = MhBarLook()) {
 const float W = 58 * k, H = 4.2f * k; ImVec2 lo(cx - W * .5f, y), hi(cx + W * .5f, y + H), o[16]; const int A = (int)(255 * alpha);
 const ImU32 edge = L.edge ? L.edge : IM_COL32(226, 214, 186, 235); const float dt = mh_moment(L.slot, L.actor, L.key, t);
 f = mh_clamp(f);
 if (trail) { if (*trail < f || *trail > 1.f) *trail = f; else *trail += (f - *trail) * .035f; }
 { int n = mh_outline(L.shape, lo, hi, 1.9f * k, k, o); for (int i = 0; i < n; i++) o[i].y += .9f * k; d->AddConcavePolyFilled(o, n, IM_COL32(0, 0, 0, (int)(A * .36f))); }
 if (crit) { float p = .5f + .5f * sinf(t * 9); int n = mh_outline(L.shape, lo, hi, 2.7f * k, k, o); d->AddPolyline(o, n, IM_COL32(255, 40, 40, (int)(A * (.25f + .5f * p))), ImDrawFlags_Closed, 1.7f * k); }
 { int n = mh_outline(L.shape, lo, hi, 1.4f * k, k, o); mh_poly(d, o, n, IM_COL32(11, 9, 16, (int)(A * .88f)), mh_fade(edge, alpha * (dt < .5f ? 1.f : .92f)), .95f * k); }
 d->AddRectFilledMultiColor(lo, hi, IM_COL32(40, 38, 50, A), IM_COL32(40, 38, 50, A), IM_COL32(20, 18, 27, A), IM_COL32(20, 18, 27, A));
 if (trail && *trail > f + .002f) d->AddRectFilled(ImVec2(lo.x + W * f, lo.y), ImVec2(lo.x + W * *trail, hi.y), IM_COL32(255, 250, 240, (int)(A * .75f)));
 if (f > 0) { ImVec2 fe(lo.x + W * f, hi.y);
  d->AddRectFilledMultiColor(lo, fe, c0, c1, c1, c0);
  d->AddRectFilledMultiColor(lo, ImVec2(fe.x, lo.y + H * .42f), IM_COL32(255, 255, 255, (int)(A * .42f)), IM_COL32(255, 255, 255, (int)(A * .42f)), IM_COL32(255, 255, 255, (int)(A * .08f)), IM_COL32(255, 255, 255, (int)(A * .08f)));
  d->AddRectFilledMultiColor(ImVec2(lo.x, lo.y + H * .62f), fe, IM_COL32(0, 0, 0, 0), IM_COL32(0, 0, 0, 0), IM_COL32(0, 0, 0, (int)(A * .30f)), IM_COL32(0, 0, 0, (int)(A * .30f)));
  if (f < .995f) d->AddRectFilled(ImVec2(fe.x - .9f * k, lo.y - .3f * k), ImVec2(fe.x, fe.y + .3f * k), IM_COL32(255, 255, 255, (int)(A * .92f))); }
 for (int q = 1; q < 8; q++) { float x = lo.x + W * q * .125f; d->AddLine(ImVec2(x, q & 1 ? lo.y + H * .60f : lo.y), ImVec2(x, hi.y), IM_COL32(0, 0, 0, (int)(A * (q & 1 ? .34f : .60f))), .75f * k); }
 if (L.effects && dt < .55f) { float u = dt / .55f, v = 1 - u; int n = mh_outline(L.shape, lo, hi, (1.4f + 7.f * u) * k, k, o); d->AddPolyline(o, n, mh_fade(c1, v), ImDrawFlags_Closed, (.4f + 1.6f * v) * k);
  if (dt < .14f) d->AddRectFilled(lo, hi, IM_COL32(255, 255, 255, (int)(A * .75f * (1 - dt / .14f)))); }
 if (L.icon >= 0) mh_medal(d, L.icon, ImVec2(lo.x - 5.6f * k, y + H * .5f), 5.f * k, edge, c1 | 0xFF000000u, k, L.effects ? t : 0.f, f, alpha);
}
/* a small bar of the same family for charges and countdowns: plate, gloss and front; ready (1): its edge shines */
static void mh_mini_bar(ImDrawList *d, ImVec2 lo, ImVec2 hi, float f, ImU32 col, float k, float t) {
 ImVec2 o[16]; const float H = hi.y - lo.y; f = mh_clamp(f); int n = mh_outline(MH_PLAIN, lo, hi, .9f * k, k, o);
 mh_poly(d, o, n, IM_COL32(11, 14, 22, 225), f >= .999f ? mh_fade(IM_COL32(255, 255, 255, 255), .7f + .3f * sinf(t * 6)) : mh_fade(col, .75f), .7f * k);
 if (f <= 0) return; const float x = lo.x + (hi.x - lo.x) * f;
 d->AddRectFilledMultiColor(lo, ImVec2(x, hi.y), mh_fade(col, .62f), col, col, mh_fade(col, .62f)); d->AddRectFilled(lo, ImVec2(x, lo.y + H * .4f), IM_COL32(255, 255, 255, 70));
 if (f < .995f) d->AddRectFilled(ImVec2(x - .7f * k, lo.y), ImVec2(x, hi.y), IM_COL32(255, 255, 255, 235));
}
/* Round 159: the limiter of 825 / 826 (Port_R120MechHud: val = mech_r159_lim_pack, aux = the way to the next step, pct
   against the rival, style 1 Serious). A steel bar bound by a chain with five seals; each seal that breaks takes its
   piece of chain away, and with the last one the bar burns. His fist at the left shines when the free blow is ready. */
static float mh_limiter_panel(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor, bool es) {
 const int bits = a.mechVal, seals = (bits & 7) > 5 ? 5 : bits & 7, mood = bits >> 3 & 3; const bool ready = bits >> 5 & 1, serious = a.mechStyle == 1, freed = seals >= 5;
 const float f = mh_clamp(a.mechAux / 1000.f), W = 58 * k, H = 5.2f * k, dt = mh_moment(3, actor, seals, t), beat = effects ? .5f + .5f * sinf(t * 6.f) : .8f;
 const ImVec2 lo(cx - W * .5f + 3 * k, y + 10 * k), hi(cx + W * .5f + 3 * k, y + 10 * k + H); ImVec2 o[16];
 const ImU32 steel = IM_COL32(186, 198, 214, 255), gold = IM_COL32(255, 214, 104, 255), red = IM_COL32(232, 44, 48, 255), edge = serious ? red : seals >= 3 ? gold : steel;
 const ImU32 c0 = serious ? IM_COL32(140, 14, 26, 255) : IM_COL32(96, 108, 128, 255), c1 = serious ? IM_COL32(255, 206, 90, 255) : seals >= 3 ? IM_COL32(255, 244, 190, 255) : IM_COL32(248, 251, 255, 255);
 if (freed) { int n = mh_outline(MH_PLAIN, lo, hi, (3.2f + .9f * beat) * k, k, o); d->AddConcavePolyFilled(o, n, serious ? IM_COL32(255, 70, 40, (int)(40 + 50 * beat)) : IM_COL32(255, 220, 120, (int)(40 + 50 * beat))); }
 { int n = mh_outline(MH_PLAIN, lo, hi, 1.6f * k, k, o); for (int i = 0; i < n; i++) o[i].y += k; d->AddConcavePolyFilled(o, n, IM_COL32(0, 0, 0, 100)); for (int i = 0; i < n; i++) o[i].y -= k; mh_poly(d, o, n, IM_COL32(12, 11, 17, 236), edge, 1.1f * k); }
 d->AddRectFilledMultiColor(lo, hi, IM_COL32(46, 48, 58, 255), IM_COL32(46, 48, 58, 255), IM_COL32(24, 24, 31, 255), IM_COL32(24, 24, 31, 255));
 if (f > 0) { const float x = lo.x + W * f; d->AddRectFilledMultiColor(lo, ImVec2(x, hi.y), c0, c1, c1, c0); d->AddRectFilled(lo, ImVec2(x, lo.y + H * .36f), IM_COL32(255, 255, 255, 84)); d->AddRectFilled(ImVec2(x - k, lo.y - .3f * k), ImVec2(x, hi.y + .3f * k), IM_COL32(255, 255, 255, 240)); }
 if (effects && f > 0) mh_bar_fx(d, freed ? 5 : 3, lo, lo.x + W * f, H, k, t, actor, c1, 1.f);
 const float my = (lo.y + hi.y) * .5f;
 for (int s = 0; s < 5; s++) { /* the chain and its seals, from left to right */
  const float x0 = lo.x + W * s / 5.f, xs = x0 + W / 10.f; const bool broken = s < seals;
  if (!broken) for (int j = 0; j < 4; j++) { const float x = x0 + W / 5.f * (j + .5f) / 4.f; if (j & 1) d->AddLine(ImVec2(x - 1.5f * k, my), ImVec2(x + 1.5f * k, my), IM_COL32(40, 42, 50, 255), 2.f * k), d->AddLine(ImVec2(x - 1.5f * k, my - .2f * k), ImVec2(x + 1.5f * k, my - .2f * k), IM_COL32(150, 158, 172, 255), .9f * k); else { d->AddEllipse(ImVec2(x, my), ImVec2(1.9f * k, 1.35f * k), IM_COL32(30, 32, 40, 255), 0, 14, 1.7f * k); d->AddEllipse(ImVec2(x, my), ImVec2(1.9f * k, 1.35f * k), IM_COL32(172, 180, 194, 255), 0, 14, .8f * k); } }
  const float r = 3.f * k; const ImVec2 c(xs, my);
  if (!broken) { /* whole: a hexagonal padlock */
   ImVec2 h[6]; for (int j = 0; j < 6; j++) { float q = j * 1.0472f + .5236f; h[j] = ImVec2(c.x + cosf(q) * r, c.y + sinf(q) * r); }
   d->AddConvexPolyFilled(h, 6, IM_COL32(58, 62, 74, 255)); d->AddPolyline(h, 6, s == seals && f > .8f ? IM_COL32(255, 255, 255, (int)(150 + 100 * beat)) : IM_COL32(196, 204, 218, 255), ImDrawFlags_Closed, .9f * k);
   d->AddCircleFilled(ImVec2(c.x, c.y - r * .16f), r * .26f, IM_COL32(14, 14, 20, 255), 8); d->AddTriangleFilled(ImVec2(c.x - r * .20f, c.y + r * .52f), ImVec2(c.x + r * .20f, c.y + r * .52f), ImVec2(c.x, c.y - r * .20f), IM_COL32(14, 14, 20, 255));
  } else { /* broken: its two halves hang from the edges */
   const bool fresh = effects && s == seals - 1 && dt < .6f; const float u = fresh ? dt / .6f : 1.f, sp = (1.f + 1.6f * (1 - (1 - u) * (1 - u))) * k; const ImU32 q = freed ? edge : IM_COL32(206, 176, 112, 255);
   d->AddTriangleFilled(ImVec2(c.x - 2.4f * k, lo.y - sp), ImVec2(c.x + 1.8f * k, lo.y - sp - .4f * k), ImVec2(c.x - .4f * k, lo.y - sp + 1.9f * k), q); d->AddTriangleFilled(ImVec2(c.x - 1.6f * k, hi.y + sp + .3f * k), ImVec2(c.x + 2.4f * k, hi.y + sp), ImVec2(c.x + .5f * k, hi.y + sp - 1.9f * k), q);
   if (fresh) { for (int j = 0; j < 8; j++) { float g = j * .7854f + .3f, l = (3 + 9 * u) * k; d->AddLine(ImVec2(c.x + cosf(g) * l, c.y + sinf(g) * l), ImVec2(c.x + cosf(g) * (l + 3 * k * (1 - u)), c.y + sinf(g) * (l + 3 * k * (1 - u))), IM_COL32(255, 240, 190, (int)(255 * (1 - u))), 1.1f * k); } d->AddCircle(c, (2 + 9 * u) * k, IM_COL32(255, 255, 255, (int)(230 * (1 - u))), 24, (.4f + 1.4f * (1 - u)) * k); } }
 }
 if (effects && dt < .16f) d->AddRectFilled(lo, hi, IM_COL32(255, 255, 255, (int)(200 * (1 - dt / .16f))));
 { const ImVec2 c(lo.x - 6.6f * k, my); if (ready) { d->AddCircleFilled(c, (7.4f + 1.1f * beat) * k, serious ? IM_COL32(255, 80, 40, (int)(70 + 60 * beat)) : IM_COL32(255, 226, 130, (int)(70 + 60 * beat)), 28); for (int j = 0; j < 8 && effects; j++) { float g = j * .7854f + t * .9f; d->AddLine(ImVec2(c.x + cosf(g) * 7.6f * k, c.y + sinf(g) * 7.6f * k), ImVec2(c.x + cosf(g) * (9.f + beat) * k, c.y + sinf(g) * (9.f + beat) * k), IM_COL32(255, 244, 200, 220), .9f * k); } }
  mh_medal(d, MI_FIST, c, 6.2f * k, edge, ready ? IM_COL32(255, 255, 255, 255) : serious ? IM_COL32(255, 190, 120, 255) : IM_COL32(236, 240, 248, 255), k, t, f, 1.f); }
 { char s[96]; ImU32 col = edge; float z = 6.5f * k;
  if (dt < 1.2f && seals > 0) { snprintf(s, sizeof(s), freed ? (es ? "¡SIN LÍMITES!" : "NO LIMITS!") : (es ? "¡SELLO %d ROTO!" : "SEAL %d BROKEN!"), seals); col = IM_COL32(255, 248, 214, 255); z = (7.1f + (effects && dt < .2f ? 1.8f * (1 - dt / .2f) : 0)) * k; }
  else if (ready) { snprintf(s, sizeof(s), es ? "¡GOLPE LIBERADO!  ·  %d%% DEL RIVAL" : "FREE BLOW READY!  ·  %d%% OF RIVAL", a.mechPct); col = IM_COL32(255, 236, 160, 255); }
  else snprintf(s, sizeof(s), es ? "%s %d/5  ·  %d%% DEL RIVAL" : "%s %d/5  ·  %d%% OF RIVAL", serious ? (es ? "LIMITADOR SERIO" : "SERIOUS LIMITER") : (es ? "LIMITADOR" : "LIMITER"), seals, a.mechPct);
  mh_text(d, ImVec2(cx, y + .6f * k), z, col, s, true, 170 * k);
  if (mood == 0 && !freed && !ready && dt > 1.2f && k > 1.4f) mh_text(d, ImVec2(cx + 3 * k, hi.y + 4.6f * k), 5.2f * k, IM_COL32(176, 184, 198, 215), es ? "Se aburre..." : "Bored...", true); }
 { const HudR129 fr = mh_frame(a); if (fr.host == 1) mh_wear_line(d, a, cx + 3 * k, hi.y + 3.4f * k, k, t); }
 return 24 * k;
}
