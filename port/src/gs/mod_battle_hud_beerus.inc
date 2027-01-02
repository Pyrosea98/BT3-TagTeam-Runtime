/* Round 214: Beerus by percentages (Port_MechHud kind 13): an Egyptian collar of five plates, one for each ten times from
   0.001 % to 100 %, and a cat's eye for its pendant that opens as he takes an interest. Under 0.001 % the plates stay dark
   and a thin thread of gold tells how far he is from the first. a.mechVal: the scale of mech_r214.h; mechMax: how far this
   Traje goes; mechAux: 1 through a door, 2 startled, 4 rising, 8 enjoying himself, 16 bored (round 216: the eye drawn anew).
   Round 218: 32 the game is over, 64 the Destroyer, 128 he lost interest, 256 life comes back, >> 9 what is left of 32, %. */
static const unsigned char kMhEnamel[5][6] = { /* dark, bright: lapis, turquoise, carnelian, amber, Hakai */
 { 18, 44, 128, 92, 150, 255 }, { 6, 92, 96, 84, 240, 222 }, { 128, 30, 18, 255, 122, 84 }, { 140, 84, 8, 255, 216, 96 }, { 74, 18, 128, 214, 120, 255 } };
static const unsigned char kMhOver[6] = { 24, 6, 52, 150, 64, 236 }, kMhLast[6] = { 78, 24, 158, 176, 104, 255 }; /* round 218 */
static ImVec2 mh_collar_at(float cx, float y, float k, float u, float h) { const float W = 35.f + h * .20f; return ImVec2(cx + u * W * k, y + (7.4f + 6.2f * (1.f - u * u) + h * (1.f - .10f * u * u)) * k); }
static void mh_collar_piece(ImDrawList *d, float cx, float y, float k, float u0, float u1, float h0, float h1, ImU32 top, ImU32 low) {
 for (int j = 0; j < 4; j++) { const float a = u0 + (u1 - u0) * j / 4.f, b = u0 + (u1 - u0) * (j + 1) / 4.f, hm = (h0 + h1) * .5f;
  d->AddQuadFilled(mh_collar_at(cx, y, k, a, h0), mh_collar_at(cx, y, k, b, h0), mh_collar_at(cx, y, k, b, hm), mh_collar_at(cx, y, k, a, hm), top);
  d->AddQuadFilled(mh_collar_at(cx, y, k, a, hm), mh_collar_at(cx, y, k, b, hm), mh_collar_at(cx, y, k, b, h1), mh_collar_at(cx, y, k, a, h1), low); }
}
static void mh_collar_line(ImDrawList *d, float cx, float y, float k, float u0, float u1, float h, ImU32 c, float w) { ImVec2 p[17]; for (int j = 0; j < 17; j++) p[j] = mh_collar_at(cx, y, k, u0 + (u1 - u0) * j / 16.f, h); d->AddPolyline(p, 17, c, 0, w * k); }
/* an almond of half width w, up and low high, cut by an ellipse at ex (erx 0: whole); all in units of k. Always convex. */
static void mh_lens(ImDrawList *d, ImVec2 c, float k, float w, float up, float low, float ex, float erx, float ery, ImU32 col) {
 ImVec2 p[40]; int n = 0; float x0 = -w, x1 = w; if (erx > 0) { if (ex - erx > x0) x0 = ex - erx; if (ex + erx < x1) x1 = ex + erx; } if (x1 - x0 < .05f) return;
 for (int j = 0; j < 40; j++) { const bool under = j > 20; const int m = under ? 40 - j : j; const float x = x0 + (x1 - x0) * (.5f - .5f * cosf(3.14159f * m / 20.f)), q = 1.f - (x / w) * (x / w);
  float a = -up * q, b = low * q; if (erx > 0) { const float v = (x - ex) / erx, e = ery * sqrtf(fmaxf(0.f, 1.f - v * v)); if (a < -e) a = -e; if (b > e) b = e; } if (b < a) a = b = (a + b) * .5f;
  p[n++] = ImVec2(c.x + x * k, c.y + (under ? b : a) * k); }
 d->AddConvexPolyFilled(p, n, col);
}
static void mh_lid(ImDrawList *d, ImVec2 c, float k, float w, float h, ImU32 col, float thick, float from = -1.f, float to = 1.f) {
 ImVec2 p[21]; for (int j = 0; j < 21; j++) { const float u = from + (to - from) * j / 20.f; p[j] = ImVec2(c.x + u * w * k, c.y + h * (1.f - u * u) * k); } d->AddPolyline(p, 21, col, 0, thick * k);
}
static void mh_star(ImDrawList *d, ImVec2 c, float r, ImU32 col) { /* a glint of four points */
 for (int j = 0; j < 2; j++) { const ImVec2 a = j ? ImVec2(0, r) : ImVec2(r, 0), b = j ? ImVec2(r * .16f, 0) : ImVec2(0, r * .16f); d->AddQuadFilled(ImVec2(c.x - a.x, c.y - a.y), ImVec2(c.x + b.x, c.y - b.y), ImVec2(c.x + a.x, c.y + a.y), ImVec2(c.x - b.x, c.y + b.y), col); }
}
/* the cat's eye of Beerus: gold rim, violet lids, amber iris and a slit that widens when he enjoys himself.
   o how open (0..1), mood 0 usual, 1 enjoying, 2 bored, 3 startled, 4 the game is over, 5 the Destroyer */
static void mh_serious_eye(ImDrawList *d, ImVec2 c, float k, float o, float look, int mood, float t, float age, float beat, bool effects, float w, float up, float low) {
 const float px = look * 2.2f, R = 5.5f; const bool last = mood == 5; const ImU32 ink = IM_COL32(6, 3, 12, 255);
 if (!last) { /* a needle of white light in the dark */
  mh_lens(d, c, k, w, up, low, 0, 0, 0, IM_COL32(18, 8, 32, 255)); mh_lens(d, c, k, w * .9f, up * .84f, low * .84f, 0, 0, 0, IM_COL32(9, 4, 18, 255));
  static const unsigned char q[4][3] = { { 64, 18, 120 }, { 40, 10, 84 }, { 24, 6, 54 }, { 12, 3, 28 } }; static const float rr[4] = { 1.f, .84f, .62f, .38f };
  for (int j = 0; j < 4; j++) mh_lens(d, c, k, w, up, low, px, R * rr[j], R * 1.06f * rr[j], IM_COL32(q[j][0], q[j][1], q[j][2], 255));
  for (int j = 0; j < 14; j++) { const float a = j * .4488f - t * .9f, r0 = R * (.52f + .1f * sinf(t * 3.f + j)), r1 = R * .95f; const float x = px + cosf(a) * r1, yy = sinf(a) * r1, u = 1 - (x / w) * (x / w); if (yy < -up * u + .3f || yy > low * u - .3f) continue;
   d->AddLine(ImVec2(c.x + (px + cosf(a) * r0) * k, c.y + sinf(a) * r0 * k), ImVec2(c.x + x * k, c.y + yy * k), IM_COL32(176, 84, 255, 150), .5f * k); }
  if (effects) for (int j = 3; j > 0; j--) mh_lens(d, c, k, w, up, low, px, .5f + j * (.55f + .25f * beat), R * .96f, IM_COL32(200, 120, 255, 46));
  mh_lens(d, c, k, w, up, low, px, .46f, R * .95f, IM_COL32(255, 255, 255, 255));
 } else { /* white gold, still; a cross of light turns in it as it opens */
  mh_lens(d, c, k, w, up, low, 0, 0, 0, IM_COL32(74, 34, 132, 255)); mh_lens(d, c, k, w * .93f, up * .9f, low * .88f, 0, 0, 0, IM_COL32(44, 16, 92, 255));
  static const unsigned char q[5][3] = { { 150, 96, 20 }, { 255, 206, 84 }, { 255, 230, 146 }, { 255, 246, 200 }, { 255, 255, 240 } }; static const float rr[5] = { 1.f, .9f, .74f, .56f, .36f };
  for (int j = 0; j < 5; j++) mh_lens(d, c, k, w, up, low, px, R * rr[j], R * 1.06f * rr[j], IM_COL32(q[j][0], q[j][1], q[j][2], 255));
  for (int j = 0; j < 24; j++) { const float a = j * .2618f, r0 = R * .6f, r1 = R * (j & 1 ? .88f : .76f); const float x = px + cosf(a) * r1, yy = sinf(a) * r1, u = 1 - (x / w) * (x / w); if (yy < -up * u + .3f || yy > low * u - .3f) continue;
   d->AddLine(ImVec2(c.x + (px + cosf(a) * r0) * k, c.y + sinf(a) * r0 * k), ImVec2(c.x + x * k, c.y + yy * k), IM_COL32(176, 112, 24, 150), .4f * k); }
  mh_lens(d, c, k, w, up, low, px, .8f, R * .86f, ink); mh_lens(d, c, k, w, up, low, px, .26f, R * .6f, IM_COL32(206, 130, 255, 255));
 }
 mh_lid(d, ImVec2(c.x, c.y + .8f * k), k, w * .96f, -up, IM_COL32(20, 4, 36, 130), 1.5f);
 d->AddCircleFilled(ImVec2(c.x + (px - 2.3f) * k, c.y - up * .5f * k), (last ? 1.1f : .7f) * k, IM_COL32(255, 255, 255, 245), 14);
 if (last) { const float u = mh_clamp(age / .7f), a = (1 - u) * 2.4f, r = (effects ? 4.2f + .9f * beat + 7.f * (1 - u) : 4.2f) * k; const ImVec2 g(c.x + (px - 2.3f) * k, c.y - up * .5f * k); /* the glint settles */
  for (int j = 0; j < 4; j++) { const float b = a + j * 1.5708f; d->AddTriangleFilled(ImVec2(g.x + cosf(b) * r, g.y + sinf(b) * r), ImVec2(g.x + cosf(b + 1.5708f) * r * .13f, g.y + sinf(b + 1.5708f) * r * .13f), ImVec2(g.x - cosf(b + 1.5708f) * r * .13f, g.y - sinf(b + 1.5708f) * r * .13f), IM_COL32(255, 255, 255, 235)); } }
 mh_lid(d, c, k, w, -up, ink, 1.6f); mh_lid(d, c, k, w, low, ink, .9f); (void)o;
}
static void mh_cat_eye(ImDrawList *d, ImVec2 c, float k, float o, float look, float wide, int stage, int mood, float t, float beat, bool effects, float spin) {
 const float W = 10.4f, U = 6.6f, L = 5.4f; const bool hakai = stage >= 6 && mood < 4, over = mood == 4, last = mood == 5;
 const ImU32 gold = over ? IM_COL32(200, 100, 255, 255) : last ? IM_COL32(255, 232, 150, 255) : IM_COL32(246, 196, 74, 255), pale = IM_COL32(255, 244, 196, 255), ink = IM_COL32(14, 8, 20, 255);
 if (over) for (int j = 4; j > 0; j--) mh_lens(d, c, k, W + 2.2f + j * 1.5f, U + 1.8f + j * (1.2f + .9f * beat), L + 1.8f + j * (1.2f + .9f * beat), 0, 0, 0, IM_COL32(74, 16, 140, 60));
 if (last) { for (int j = 4; j > 0; j--) mh_lens(d, c, k, W + 2.2f + j * 1.5f, U + 1.8f + j * (1.3f + .4f * beat), L + 1.8f + j * (1.3f + .4f * beat), 0, 0, 0, IM_COL32(255, 226, 130, 40));
  if (effects) for (int j = 0; j < 16; j++) { const float a = -t * .25f + j * .3927f, r0 = 9.4f * k, r1 = (14.5f + (j & 1 ? 0.f : 3.6f) + .9f * beat) * k, v = .05f; d->AddTriangleFilled(ImVec2(c.x + cosf(a - v) * r0 * 1.3f, c.y + sinf(a - v) * r0), ImVec2(c.x + cosf(a) * r1 * 1.3f, c.y + sinf(a) * r1), ImVec2(c.x + cosf(a + v) * r0 * 1.3f, c.y + sinf(a + v) * r0), j & 1 ? IM_COL32(206, 130, 255, 190) : IM_COL32(255, 240, 176, 210)); } }
 if (effects && mood == 1) for (int j = 0; j < 12; j++) { const float a = t * .5f + j * .5236f, r0 = 9.f * k, r1 = (13.f + (j & 1 ? 2.6f : 0.f) + 1.6f * beat) * k, w = .055f;
  d->AddTriangleFilled(ImVec2(c.x + cosf(a - w) * r0 * 1.25f, c.y + sinf(a - w) * r0), ImVec2(c.x + cosf(a) * r1 * 1.25f, c.y + sinf(a) * r1), ImVec2(c.x + cosf(a + w) * r0 * 1.25f, c.y + sinf(a + w) * r0), IM_COL32(255, 226, 110, 170)); }
 if (hakai || mood == 1) for (int j = 3; j > 0; j--) mh_lens(d, c, k, W + 2.2f + j * 1.3f, U + 1.8f + j * (1.1f + .5f * beat), L + 1.8f + j * (1.1f + .5f * beat), 0, 0, 0, hakai ? IM_COL32(190, 84, 255, stage == 7 ? 52 : 34) : IM_COL32(255, 206, 80, 34));
 /* the kohl: a tail at each corner, and the drop that hangs under it */
 for (int j = -1; j < 2; j += 2) { ImVec2 p[6]; for (int m = 0; m < 6; m++) { const float u = m / 5.f; p[m] = ImVec2(c.x + j * (W + .6f + 5.6f * u) * k, c.y + (-.2f - 3.4f * u * u) * k); } d->AddPolyline(p, 6, ink, 0, 2.5f * k); d->AddPolyline(p, 6, gold, 0, 1.1f * k); d->AddCircleFilled(p[5], 1.1f * k, gold, 12); }
 { const ImVec2 g(c.x, c.y + (L + 4.0f) * k); const ImU32 gem = hakai || over || last ? IM_COL32(214, 120, 255, 255) : mood == 1 ? IM_COL32(255, 232, 130, 255) : IM_COL32(84, 240, 222, 255);
  ImVec2 q[4] = { ImVec2(g.x, g.y - 2.6f * k), ImVec2(g.x + 2.1f * k, g.y), ImVec2(g.x, g.y + 2.9f * k), ImVec2(g.x - 2.1f * k, g.y) }; if (effects) d->AddCircleFilled(g, (3.f + beat) * k, mh_fade(gem, .22f), 20); d->AddConvexPolyFilled(q, 4, gold);
  for (int m = 0; m < 4; m++) q[m] = ImVec2(g.x + (q[m].x - g.x) * .66f, g.y + (q[m].y - g.y) * .66f); d->AddConvexPolyFilled(q, 4, gem); d->AddTriangleFilled(q[0], q[3], g, IM_COL32(255, 255, 255, 120)); }
 mh_lens(d, c, k, W + 2.4f, U + 1.7f, L + 1.7f, 0, 0, 0, ink); mh_lens(d, c, k, W + 1.8f, U + 1.2f, L + 1.2f, 0, 0, 0, gold); mh_lid(d, c, k, W + 1.8f, -U - .9f, pale, .45f, -.7f, .7f); mh_lens(d, c, k, W + .7f, U + .35f, L + .35f, 0, 0, 0, ink);
 mh_lens(d, c, k, W, U, L, 0, 0, 0, IM_COL32(92, 62, 142, 255)); mh_lens(d, ImVec2(c.x, c.y - .5f * k), k, W * .86f, U * .80f, L * .5f, 0, 0, 0, IM_COL32(126, 90, 182, 255)); /* his skin: the lids */
 const float up = U * (1.16f * o - .16f), low = L * (.42f + .50f * o);
 if (o < .14f) { /* asleep: a quiet line and its lashes */
  mh_lens(d, ImVec2(c.x + look * 2.4f * k, c.y - .3f * k), k, 4.2f, 3.1f, 1.9f, 0, 0, 0, IM_COL32(150, 114, 204, 255)); /* the ball moves under the skin */
  mh_lid(d, c, k, W * .84f, 2.2f, ink, 1.3f); mh_lid(d, c, k, W * .70f, -3.0f, IM_COL32(70, 44, 112, 255), .5f);
  for (int j = -2; j < 3; j++) { const float u = j * .36f, x = u * W * .84f, yy = 2.2f * (1 - u * u); d->AddLine(ImVec2(c.x + x * k, c.y + yy * k), ImVec2(c.x + (x + j * .7f) * k, c.y + (yy + 1.7f) * k), ink, .7f * k); }
  return; }
 if (mood >= 4) { mh_serious_eye(d, c, k, o, look, mood, t, spin, beat, effects, W * .95f, up, low); return; }
 const float w = W * .95f, R = 5.5f, px = look * 2.2f; const bool sc = mood == 3;
 mh_lens(d, c, k, w, up, low, 0, 0, 0, sc ? IM_COL32(255, 255, 255, 255) : IM_COL32(222, 152, 40, 255)); mh_lens(d, c, k, w * .93f, up * .90f, low * .88f, 0, 0, 0, sc ? IM_COL32(255, 252, 226, 255) : IM_COL32(255, 222, 112, 255));
 static const unsigned char iris[3][4][3] = { { { 112, 52, 6 }, { 236, 134, 14 }, { 255, 186, 36 }, { 255, 232, 120 } }, { { 62, 8, 112 }, { 166, 60, 240 }, { 206, 112, 255 }, { 246, 196, 255 } }, { { 120, 96, 40 }, { 250, 214, 96 }, { 255, 238, 160 }, { 255, 255, 236 } } };
 const unsigned char (*e)[3] = iris[sc ? 2 : hakai ? 1 : 0]; static const float rr[4] = { 1.f, .88f, .68f, .44f }; const float rs = sc ? .72f : 1.f;
 for (int j = 0; j < 4; j++) mh_lens(d, c, k, w, up, low, px, R * rr[j] * rs, R * 1.06f * rr[j] * rs, IM_COL32(e[j][0], e[j][1], e[j][2], 255));
 for (int j = 0; j < 20; j++) { const float a = j * .31416f + .1f + spin, r0 = R * .46f * rs, r1 = R * (j & 1 ? .84f : .72f) * rs; const float x = px + cosf(a) * r1, yy = sinf(a) * r1, q = 1 - (x / w) * (x / w); if (yy < -up * q + .3f || yy > low * q - .3f) continue; /* the fibres */
  d->AddLine(ImVec2(c.x + (px + cosf(a) * r0) * k, c.y + sinf(a) * r0 * k), ImVec2(c.x + x * k, c.y + yy * k), IM_COL32(e[0][0], e[0][1], e[0][2], 120), .35f * k); }
 mh_lens(d, c, k, w, up, low, px, sc ? .55f : .95f + 2.1f * wide, sc ? 2.6f : R * (.96f - .24f * wide), ink); /* the slit */
 if (up > 1.f) { mh_lid(d, ImVec2(c.x, c.y + .8f * k), k, w * .96f, -up, IM_COL32(40, 12, 40, 110), 1.5f); /* the shade of the lid */
  const float hy = -up * .52f; d->AddCircleFilled(ImVec2(c.x + (px - 1.9f) * k, c.y + hy * k), (.85f + .4f * o) * k, IM_COL32(255, 255, 255, 245), 14); d->AddCircleFilled(ImVec2(c.x + (px + 2.2f) * k, c.y + low * .42f * k), .6f * k, IM_COL32(255, 255, 255, 170), 10);
  if (mood == 1) mh_star(d, ImVec2(c.x + (px - 1.9f) * k, c.y + hy * k), (2.6f + .8f * beat) * k, IM_COL32(255, 255, 255, 235)); }
 mh_lid(d, c, k, w, -up, ink, 1.35f); mh_lid(d, c, k, w, low, ink, .8f);
}
/* round 216: each state lives in its own way. open: how wide the eye is; look: where it looks; wide: the pupil; spin: the iris */
static void mh_beerus_mood(int stage, int mood, float t, float ph, float *open, float *look, float *wide, float *spin) {
 const float T = t + ph * 1.7f; float c; *spin = 0; *look = 0;
 if (mood == 3) { *open = 1.f; *wide = 0; return; }
 if (mood == 4) { *open = .82f; *look = .12f * sinf(T * 31.f) * (sinf(T * 1.7f) > .6f ? 1.f : .25f); *wide = 0; return; } /* he does not blink; now and then it trembles */
 if (mood == 5) { *open = .92f; *look = .22f * sinf(T * .7f); *wide = 0; return; } /* calm, and that is the worst of it */
 if (mood == 1) { *open = .97f; *look = .5f * sinf(T * 2.6f); *wide = .78f + .22f * sinf(T * 8.f); *spin = T * .8f; return; }
 if (mood == 2) { c = fmodf(T, 3.2f); *open = c < .7f ? .34f * fabsf(1.f - 2.f * c / .7f) : .34f; *look = .95f * sinf(T * .45f); *wide = .30f; return; } /* heavy blinks, looking away */
 switch (stage) {
 case 0: *open = .02f; *look = sinf(T * 1.9f) * (sinf(T * .5f) > 0 ? 1.f : .15f); *wide = .2f; break; /* dreaming: it moves under the lid */
 case 1: c = fmodf(T, 4.4f); *open = c < 1.9f ? .34f * sinf(c / 1.9f * 3.14159f) : .04f; *look = .8f * sinf(c * 2.4f); *wide = .25f; break; /* he peeps, and goes back to sleep */
 case 2: c = fmodf(T, 3.8f) / 3.8f; *open = c < .78f ? .48f - .34f * c / .78f : c < .84f ? .14f + .44f * (c - .78f) / .06f : .58f - .10f * (c - .84f) / .16f; *look = -.3f; *wide = .35f; break; /* he nods off and starts awake */
 case 3: c = fmodf(T, 4.2f); *open = c < .5f ? .50f * fabsf(1.f - 2.f * c / .5f) : .50f; *look = .8f * sinf(T * .6f); *wide = .28f; break;
 case 4: c = fmodf(T, 3.6f); *open = c < .14f || (c > .26f && c < .40f) ? .08f : .68f; c = fmodf(T, 2.2f); *look = c < .7f ? -.9f : c < 1.4f ? .9f : 0.f; *wide = .42f + .10f * sinf(T * 3.f); break; /* a cat after a mouse: darts and winks twice */
 case 5: c = fmodf(T, 4.8f); *open = c < .14f ? .1f : .80f; *look = .35f * sinf(T * .8f); *wide = .22f + .30f * (.5f + .5f * sinf(T * 1.8f)); break; /* he takes aim: the pupil opens and closes */
 case 6: c = fmodf(T, 5.2f); *open = c < .14f ? .1f : .90f; *look = .5f * sinf(T * 1.3f); *wide = .72f + .16f * sinf(T * 4.f); *spin = T * .5f; break; /* wide with delight */
 default: *open = 1.f; *look = .10f * sinf(T * 37.f); *wide = .05f + .05f * sinf(T * 9.f); *spin = -T * 1.5f; break; /* a needle that trembles; he does not blink */
 }
}
static float mh_beerus_panel(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor, bool es) {
 static float shown[FP_ACTORS], open[FP_ACTORS], burst[FP_ACTORS], moodAt[FP_ACTORS]; static int who[FP_ACTORS], lastStage[FP_ACTORS], lastMood[FP_ACTORS];
 const int i = actor >= 0 && actor < FP_ACTORS ? actor : 0, stage = a.mechStyle < 0 ? 0 : a.mechStyle > 7 ? 7 : a.mechStyle;
 const bool door = a.mechAux & 1, scared = a.mechAux & 2, rising = a.mechAux & 4, over = a.mechAux & 32, last = a.mechAux & 64, tired = (a.mechAux & 128) && !over && !last, heals = a.mechAux & 256, joy = (a.mechAux & 8) && !scared && !over && !last, bored = ((a.mechAux & 16) || tired) && !scared && !over && !last, whole = a.mechVal >= 11000;
 const bool fresh = who[i] != a.chara || fabsf(shown[i] - a.mechVal) > 4000.f; if (fresh) { shown[i] = (float)a.mechVal; who[i] = a.chara; lastStage[i] = stage; burst[i] = -99.f; lastMood[i] = 0; }
 if (stage != lastStage[i]) { if (stage > lastStage[i]) burst[i] = t; lastStage[i] = stage; } /* (round 214 asked mh_moment for a place it has not: the ring never showed) */
 const float left = mh_clamp((a.mechAux >> 9 & 127) / 100.f); const int mood = last ? 5 : over ? 4 : scared ? 3 : joy ? 1 : bored ? 2 : 0; if (mood != lastMood[i]) { lastMood[i] = mood; moodAt[i] = t; } const float mt = t - moodAt[i];
 shown[i] += (a.mechVal - shown[i]) * .18f;
 const float pos = shown[i], dt = t - burst[i], dim = bored ? .55f : 1.f, beat = effects ? .5f + .5f * sinf(t * (whole ? 9.f : joy ? 8.f : rising ? 6.f : bored ? 1.2f : 3.f)) : .7f;
 const ImU32 gold = over ? IM_COL32(200, 100, 255, 255) : last ? IM_COL32(255, 232, 150, 255) : tired ? IM_COL32(138, 124, 108, 255) : IM_COL32(246, 196, 74, 255), pale = IM_COL32(255, 244, 196, 255), bronze = over ? IM_COL32(84, 40, 128, 255) : IM_COL32(118, 88, 40, 255), ink = IM_COL32(10, 7, 16, 235), hakai = IM_COL32(190, 84, 255, 255);
 y -= 8.f * k; if (effects && scared) { cx += sinf(t * 71.f) * .9f * k; y += sinf(t * 53.f) * .6f * k; } else if (effects && stage == 7) cx += sinf(t * 47.f) * .25f * k;
 if (effects && over) for (int j = 0; j < 26; j++) { const float v = fmodf(t * (.5f + .05f * (j % 5)) + j * .273f, 1.f), u = -1.02f + 2.04f * fmodf(j * .618f, 1.f); ImVec2 q = mh_collar_at(cx, y, k, u, 8.f); q.y += v * 15.f * k; q.x += sinf(t * 2.f + j) * 1.4f * k; const float r = (2.1f - 1.6f * v) * k; /* black ashes fall: what he looks at comes apart */
  d->AddQuadFilled(ImVec2(q.x, q.y - r * 1.5f), ImVec2(q.x + r * 1.5f, q.y), ImVec2(q.x, q.y + r * 1.5f), ImVec2(q.x - r * 1.5f, q.y), mh_fade(IM_COL32(184, 88, 255, 255), .5f * (1 - v))); d->AddQuadFilled(ImVec2(q.x, q.y - r), ImVec2(q.x + r, q.y), ImVec2(q.x, q.y + r), ImVec2(q.x - r, q.y), mh_fade(IM_COL32(12, 4, 24, 255), 1 - v * .7f)); }
 if (effects && last) for (int j = 0; j < 9; j++) { const float u = -.96f + j * .24f, h = (5.f + 4.f * (.5f + .5f * sinf(t * 1.6f + j * 1.3f))) * (1.f - .35f * fabsf(u)); ImVec2 a0 = mh_collar_at(cx, y, k, u - .075f, -1.2f), b0 = mh_collar_at(cx, y, k, u + .075f, -1.2f), p0 = mh_collar_at(cx, y, k, u, -1.2f); p0.y -= h * k; /* a crown of slow light */
  d->AddTriangleFilled(a0, p0, b0, IM_COL32(255, 226, 130, 120)); p0.y += h * .4f * k; d->AddTriangleFilled(a0, p0, b0, IM_COL32(255, 250, 220, 190)); }
 /* the leather under it, gold above and below */
 mh_collar_piece(d, cx, y, k, -1.05f, 1.05f, -1.6f, 8.8f, IM_COL32(30, 18, 44, 235), ink);
 for (int j = 0; j < 5; j++) {
  const float u0 = -1.f + j * .4f + .022f, u1 = u0 + .4f - .044f, f = mh_clamp((pos - 6000.f - j * 1000.f) / 1000.f); const unsigned char *e = over ? kMhOver : last ? kMhLast : kMhEnamel[j]; const bool shut = 6000 + j * 1000 >= a.mechMax;
  mh_collar_piece(d, cx, y, k, u0, u1, .2f, 6.8f, shut ? IM_COL32(30, 27, 30, 255) : IM_COL32(58, 50, 40, 255), shut ? IM_COL32(18, 16, 20, 255) : IM_COL32(34, 28, 26, 255));
  if (f > .01f) { const float um = u0 + (u1 - u0) * f; const ImU32 hi = IM_COL32((int)(e[3] * dim), (int)(e[4] * dim), (int)(e[5] * dim), 255), lo = IM_COL32((int)(e[0] * dim), (int)(e[1] * dim), (int)(e[2] * dim), 255);
   if (effects && !bored && f >= .999f) mh_collar_piece(d, cx, y, k, u0 - .02f, um + .02f, -.5f, 7.5f, mh_fade(hi, .22f + .16f * beat), mh_fade(hi, .22f + .16f * beat));
   mh_collar_piece(d, cx, y, k, u0, um, .2f, 6.8f, hi, lo); mh_collar_piece(d, cx, y, k, u0, um, .7f, 2.1f, IM_COL32(255, 255, 255, 120), IM_COL32(255, 255, 255, 30));
   if (effects && !bored) { /* a gleam that runs along what is lit, and sparks that rise from it */
    const float span = mh_clamp((pos - 6000.f) / 5000.f) * 2.f, g = -1.f + span * fmodf(t * (joy ? 1.1f : rising ? .8f : .36f), 1.f), a0 = fmaxf(u0, g - .09f), a1 = fminf(um, g + .09f);
    if (a1 > a0) mh_collar_piece(d, cx, y, k, a0, a1, .3f, 6.7f, IM_COL32(255, 255, 255, 190), IM_COL32(255, 255, 255, 90));
    for (int m = 0; m < (joy || whole ? 4 : 2); m++) { const float v = fmodf(t * (.45f + .09f * m) + j * .37f + m * .29f, 1.f), q = u0 + (um - u0) * fmodf(j * .61f + m * .43f + floorf(t * (.45f + .09f * m) + j * .37f + m * .29f) * .37f, 1.f); ImVec2 z = mh_collar_at(cx, y, k, q, .5f); z.x += sinf(t * 2.3f + m * 2.f + j) * 1.2f * k; z.y -= v * (joy ? 9.f : 6.f) * k;
     if (joy) mh_star(d, z, 1.9f * (1 - v) * k, IM_COL32(255, 244, 170, (int)(235 * (1 - v)))); else { d->AddCircleFilled(z, 1.3f * (1 - v) * k, mh_fade(hi, .35f * (1 - v)), 10); d->AddCircleFilled(z, .6f * (1 - v * .6f) * k, mh_fade(IM_COL32(255, 255, 255, 255), 1 - v), 8); } } }
   if (f < .999f && effects && rising) d->AddCircleFilled(mh_collar_at(cx, y, k, um, 3.5f), (2.6f + 1.6f * beat) * k, mh_fade(hi, .45f), 18);
   if (f < .999f) d->AddLine(mh_collar_at(cx, y, k, um, -.2f), mh_collar_at(cx, y, k, um, 7.2f), IM_COL32(255, 255, 255, 245), .9f * k); }
  { const ImU32 c = shut ? IM_COL32(84, 78, 84, 255) : f > .01f ? gold : bronze; ImVec2 q[4] = { mh_collar_at(cx, y, k, u0, .2f), mh_collar_at(cx, y, k, u1, .2f), mh_collar_at(cx, y, k, u1, 6.8f), mh_collar_at(cx, y, k, u0, 6.8f) };
   mh_collar_line(d, cx, y, k, u0, u1, .2f, c, .7f); mh_collar_line(d, cx, y, k, u0, u1, 6.8f, c, .7f); d->AddLine(q[1], q[2], c, .7f * k); d->AddLine(q[3], q[0], c, .7f * k); }
 }
 if (effects && mood == 0 && !tired) { /* the collar lives too, each state its own way */
  const ImU32 white = IM_COL32(255, 255, 255, 255);
  if (stage == 0) for (int j = 0; j < 5; j++) { const float u0 = -1.f + j * .4f + .022f; const ImU32 q = mh_fade(IM_COL32(120, 132, 255, 255), .05f + .26f * (.5f + .5f * sinf(t * 1.5f - j * .8f))); mh_collar_piece(d, cx, y, k, u0, u0 + .356f, .5f, 6.5f, q, mh_fade(q, .06f)); /* a breath of night, and stars */
   const float tw = .5f + .5f * sinf(t * 2.2f + j * 2.4f); mh_star(d, mh_collar_at(cx, y, k, u0 + .08f + .05f * (j % 3), 2.f + (j * 2) % 4), (.6f + 1.3f * tw) * k, mh_fade(IM_COL32(224, 228, 255, 255), tw)); }
  else if (stage == 1) { const float c = fmodf(t, 1.6f) / 1.6f; const int j = (int)fmodf(floorf(t / 1.6f) * 2.f, 5.f); const ImVec2 q = mh_collar_at(cx, y, k, -.8f + j * .4f, 3.5f); /* a finger taps a plate */
   d->AddCircleFilled(q, 1.6f * (1 - c) * k, mh_fade(IM_COL32(255, 236, 160, 255), 1 - c), 14); d->AddCircle(q, (1.f + 5.5f * c) * k, mh_fade(gold, 1 - c), 22, .7f * k); }
  else if (stage == 2) { const float on = sinf(t * 1.65f) > .2f ? .22f + .10f * sinf(t * 23.f) * sinf(t * 7.f) : .07f; for (int j = 0; j < 5; j++) { const float u0 = -1.f + j * .4f + .022f; mh_collar_piece(d, cx, y, k, u0, u0 + .356f, .5f, 6.5f, mh_fade(IM_COL32(255, 196, 96, 255), on), mh_fade(IM_COL32(255, 160, 60, 255), on * .5f)); } } /* a lamp about to go out */
  else if (stage == 4) { const int j = (int)fmodf(t * 5.f, 8.f), at = j > 4 ? 8 - j : j; if (pos >= 6000.f + at * 1000.f) { const float u0 = -1.f + at * .4f + .022f, u1 = fminf(u0 + .356f, -1.f + (pos - 6000.f) / 2500.f); if (u1 > u0) mh_collar_piece(d, cx, y, k, u0, u1, .3f, 6.7f, mh_fade(white, .42f), mh_fade(white, .18f)); } } /* the light bounces from one to another */
  else if (stage == 5) for (int j = 0; j < 2; j++) { const float v = fmodf(t * .9f + j * .5f, 1.f), q = (1 - v) * .98f; for (int m = -1; m < 2; m += 2) d->AddLine(mh_collar_at(cx, y, k, m * q, .3f), mh_collar_at(cx, y, k, m * q, 6.7f), mh_fade(white, .55f * v), 1.1f * k); } /* it closes on the eye */
  else if (stage >= 6) for (int j = 0; j < 28; j++) { const float u = -.97f + j * .0718f, h = (stage == 7 ? 5.2f : 2.4f) * (.45f + .55f * fabsf(sinf(t * 5.3f + j * 1.9f))) * (.7f + .3f * sinf(t * 11.f + j)); ImVec2 a = mh_collar_at(cx, y, k, u - .055f, -1.1f), b = mh_collar_at(cx, y, k, u + .055f, -1.1f), p = mh_collar_at(cx, y, k, u, -1.1f); p.y -= h * k; p.x += sinf(t * 4.f + j) * .8f * k; /* violet fire */
   if (pos < 6000.f + (u + 1.f) * 2500.f) continue; d->AddTriangleFilled(a, p, b, mh_fade(hakai, .75f)); p.y += h * .45f * k; d->AddTriangleFilled(a, p, b, IM_COL32(250, 214, 255, 190)); }
 }
 mh_collar_line(d, cx, y, k, -1.04f, 1.04f, -1.3f, gold, 1.1f); mh_collar_line(d, cx, y, k, -1.04f, 1.04f, 8.4f, gold, 1.1f);
 if (over) { /* what is left of it: the rim goes out from both ends to the eye, and blinks in the end */
  const float on = left * 1.04f, al = left < .2f && effects ? .45f + .55f * (sinf(t * 12.6f) > 0) : 1.f; mh_collar_line(d, cx, y, k, -1.04f, 1.04f, -1.3f, IM_COL32(40, 16, 66, 255), 1.5f);
  if (on > .02f) { mh_collar_line(d, cx, y, k, -on, on, -1.3f, mh_fade(IM_COL32(200, 100, 255, 255), .4f * al), 3.6f); mh_collar_line(d, cx, y, k, -on, on, -1.3f, mh_fade(IM_COL32(246, 224, 255, 255), al), 1.2f); for (int m = -1; m < 2; m += 2) mh_star(d, mh_collar_at(cx, y, k, m * on, -1.3f), (2.2f + beat) * k, mh_fade(IM_COL32(255, 255, 255, 255), al)); } }
 if (heals && effects && (over || last)) { const float v = fmodf(t * 1.1f, 1.f), q = -1.f + 2.24f * v; const ImU32 h = last ? IM_COL32(255, 236, 150, 255) : IM_COL32(214, 130, 255, 255); mh_collar_piece(d, cx, y, k, fmaxf(-1.f, q - .24f), fminf(1.f, q), .3f, 6.7f, mh_fade(h, .7f), mh_fade(h, .3f)); /* life comes back */
  for (int j = 0; j < 6; j++) { const float w = fmodf(t * .8f + j * .167f, 1.f); ImVec2 z = mh_collar_at(cx, y, k, -.85f + j * .34f, 4.f); z.y -= 11.f * w * k; const float r = 1.5f * k; const ImU32 f = mh_fade(h, 1 - w); d->AddRectFilled(ImVec2(z.x - r, z.y - r * .32f), ImVec2(z.x + r, z.y + r * .32f), f); d->AddRectFilled(ImVec2(z.x - r * .32f, z.y - r), ImVec2(z.x + r * .32f, z.y + r), f); } }
 for (int j = 0; j < 15; j++) { const float u = -.93f + j * .1329f; if (fabsf(u) < .36f) continue; /* beads of gold hang from it, lit with their plate */
  const int m = (int)((u + 1.f) * 2.5f); const bool on = pos >= 6000.f + (u + 1.f) * 2500.f; const unsigned char *e = kMhEnamel[m > 4 ? 4 : m]; ImVec2 q = mh_collar_at(cx, y, k, u, 10.4f); if (effects) q.x += sinf(t * 2.1f + j * .7f) * .35f * k;
  d->AddLine(mh_collar_at(cx, y, k, u, 8.4f), q, gold, .5f * k); d->AddCircleFilled(q, 1.25f * k, on ? gold : bronze, 12); d->AddCircleFilled(q, .75f * k, on ? IM_COL32((int)(e[3] * dim), (int)(e[4] * dim), (int)(e[5] * dim), 255) : IM_COL32(40, 32, 30, 255), 10); }
 for (int j = 0; j < 2; j++) { const ImVec2 q = mh_collar_at(cx, y, k, j ? 1.05f : -1.05f, 3.5f); d->AddCircleFilled(q, 3.1f * k, gold, 18); d->AddCircleFilled(q, 2.f * k, IM_COL32(30, 70, 190, 255), 16); d->AddCircleFilled(ImVec2(q.x - .6f * k, q.y - .6f * k), .7f * k, pale, 8); }
 if (pos < 6000.f) mh_collar_line(d, cx, y, k, -1.f, -1.f + 2.f * mh_clamp(pos / 6000.f), 8.4f, IM_COL32(255, 255, 255, 235), .8f); /* how far the first plate is */
 { /* the eye */
  float want, look, wide, spin; mh_beerus_mood(stage, mood, effects ? t : 2.5f, (float)i, &want, &look, &wide, &spin); if (!effects) { look = 0; if (mood == 0) { static const float calm[8] = { .02f, .25f, .40f, .50f, .68f, .80f, .90f, 1.f }; want = calm[stage]; } } if (door && mood != 2) want = 1.f;
  open[i] = fresh ? want : open[i] + (want - open[i]) * .34f;
  const ImVec2 c(cx, y + (26.0f + (effects && stage < 3 && !scared ? .5f * sinf(t * 1.5f) : 0.f)) * k); /* asleep, he breathes */
  if (mood >= 4) spin = effects ? mt : 9.f; /* (how long ago it began) */
  mh_cat_eye(d, c, k, open[i], look, wide, stage, mood, t, beat, effects, spin);
  if (effects && mood >= 4 && mt < 1.1f) { const float u = mt / 1.1f; const ImU32 q = last ? IM_COL32(255, 236, 160, 255) : IM_COL32(200, 100, 255, 255); /* the blow of light as it begins */
   for (int j = 0; j < 3; j++) { const float v = mh_clamp(u * 1.5f - j * .22f); if (v > 0 && v < 1) d->AddEllipse(c, ImVec2((14.f + 34.f * v) * k, (10.f + 15.f * v) * k), mh_fade(j == 1 ? IM_COL32(255, 255, 255, 255) : q, 1 - v), 0, 56, (2.4f - 1.6f * v) * k); }
   for (int j = 0; j < 14; j++) { const float a = j * .4488f + .2f; mh_star(d, ImVec2(c.x + cosf(a) * (14.f + 30.f * u) * k, c.y + sinf(a) * (10.f + 16.f * u) * k), 3.2f * (1 - u) * k, q); } }
  if (effects && last) for (int j = 0; j < 8; j++) { const float a = t * .55f + j * .7854f, n = sinf(a); const ImVec2 q(c.x + cosf(a) * 19.f * k, c.y + n * 11.5f * k); mh_star(d, q, (1.7f + .5f * n) * k, j & 1 ? IM_COL32(214, 140, 255, 255) : IM_COL32(255, 244, 190, 255)); } /* a slow crown */
  if (effects && over) for (int j = 0; j < 7; j++) { const float v = fmodf(t * .9f + j * .143f, 1.f), a = j * .8976f + t * .7f, r = 1 - v; const ImVec2 q(c.x + cosf(a) * (13.f + 12.f * r) * k, c.y + sinf(a) * (8.f + 9.f * r) * k); d->AddCircleFilled(q, 1.5f * v * k, IM_COL32(190, 84, 255, 130), 10); d->AddCircleFilled(q, .8f * v * k, IM_COL32(250, 230, 255, 255), 8); } /* everything falls into it */
  if (effects && stage >= 6 && !bored && mood < 4) for (int j = 0; j < (whole ? 9 : 5); j++) { const float a = t * (1.5f + .17f * j) + j * 1.257f; const ImVec2 q(c.x + cosf(a) * (14.5f + j % 3) * k, c.y + sinf(a) * (8.6f + j % 2) * k); d->AddCircleFilled(q, 1.5f * k, mh_fade(hakai, .4f), 12); d->AddCircleFilled(q, .7f * k, IM_COL32(248, 220, 255, 255), 8); } /* the sparks of Hakai go round it */
  if (effects && !joy && !scared && (bored || stage == 0 || (stage < 3 && open[i] < .2f))) for (int j = 0; j < (stage == 0 ? 3 : 2); j++) { const float v = fmodf(t * .38f + j * .3333f, 1.f), r = (1.1f + 1.5f * v) * k; const ImVec2 q(c.x + (15.f + 7.f * v + sinf(t * 1.6f + j * 2.f)) * k, c.y - (1.f + 11.f * v) * k); const ImVec2 z[4] = { ImVec2(q.x - r, q.y - r), ImVec2(q.x + r, q.y - r), ImVec2(q.x - r, q.y + r), ImVec2(q.x + r, q.y + r) }; const float al = v < .15f ? v / .15f : 1.f - v;
   d->AddPolyline(z, 4, mh_fade(IM_COL32(12, 8, 24, 255), al), 0, 1.5f * k); d->AddPolyline(z, 4, mh_fade(IM_COL32(206, 196, 255, 255), al), 0, .75f * k); } /* z z z */
  if (effects && dt >= 0.f && dt < .8f) { const float u = dt / .8f; const unsigned char *e = kMhEnamel[stage > 2 ? stage - 3 : 0]; const ImU32 q = IM_COL32(e[3], e[4], e[5], (int)(255 * (1 - u)));
   d->AddCircle(c, (14.f + 17.f * u) * k, q, 44, (.4f + 1.2f * (1 - u)) * k); d->AddCircle(c, (12.f + 9.f * u) * k, IM_COL32(255, 255, 255, (int)(190 * (1 - u))), 40, .8f * k);
   for (int j = 0; j < 10; j++) { const float a = j * .6283f + .3f; mh_star(d, ImVec2(c.x + cosf(a) * (15.f + 17.f * u) * k, c.y + sinf(a) * (12.f + 11.f * u) * k), 2.2f * (1 - u) * k, q); } }
 }
 char s[96], n[24]; const float pc = powf(10.f, (a.mechVal - 11000) / 1000.f) * 100.f;
 static const char *const word[8][2] = { { "DREAMING", "SOÑANDO" }, { "ONE FINGER", "UN DEDO" }, { "HALF ASLEEP", "MEDIO DORMIDO" }, { "LISTLESS", "DESGANADO" }, { "PLAYING", "JUGANDO" }, { "INTERESTED", "INTERESADO" }, { "ENTERTAINED", "ENTRETENIDO" }, { "DESTROYER", "DESTRUCTOR" } };
 const char *const name = joy ? (es ? "CONTENTO" : "ENJOYING IT") : bored ? (es ? "ABURRIDO" : "BORED") : word[stage][es];
 snprintf(n, sizeof n, pc < .01f ? "%.4f" : pc < 1.f ? "%.2f" : pc < 10.f ? "%.1f" : "%.0f", pc); if (es) for (char *q = n; *q; q++) if (*q == '.') *q = ',';
 if (over && mt < 3.f) snprintf(s, sizeof s, es ? "¡SE ACABÓ EL JUEGO!" : "PLAYTIME IS OVER!");
 else if (last && mt < 3.5f) snprintf(s, sizeof s, es ? "HAS DESPERTADO AL DESTRUCTOR" : "YOU WOKE THE DESTROYER");
 else if (over || last) snprintf(s, sizeof s, a.mechVal < 6000 ? es ? "%s  ·  <0,001 %%" : "%s  ·  <0.001 %%" : "%s  ·  %s %%", over ? es ? "SE ACABÓ EL JUEGO" : "PLAYTIME IS OVER" : es ? "DESTRUCTOR" : "DESTROYER", n);
 else if (tired) snprintf(s, sizeof s, es ? "BAH, YA ME HE CANSADO..." : "BAH, I LOST INTEREST...");
 else if (scared) snprintf(s, sizeof s, es ? "¡LE HAS SORPRENDIDO!" : "YOU STARTLED HIM!");
 else if (joy && mt < 3.5f) snprintf(s, sizeof s, es ? "¡ESTO SE PONE INTERESANTE!" : "NOW THIS IS FUN!");
 else if (bored && mt < 4.5f) snprintf(s, sizeof s, es ? "QUÉ ABURRIMIENTO..." : "HOW BORING...");
 else if (whole) snprintf(s, sizeof s, es ? "¡DIOS DE LA DESTRUCCIÓN AL 100 %%!" : "GOD OF DESTRUCTION AT 100 %%!");
 else if (a.mechVal < 6000) snprintf(s, sizeof s, es ? "MENOS DEL 0,001 %%  ·  %s" : "UNDER 0.001 %%  ·  %s", name);
 else snprintf(s, sizeof s, "%s %%  ·  %s", n, name);
 const ImU32 tc = over ? IM_COL32(222, 150, 255, 255) : last ? IM_COL32(255, 238, 168, 255) : scared ? IM_COL32(255, 255, 255, 255) : joy ? IM_COL32(255, 232, 120, 255) : bored ? IM_COL32(176, 168, 206, 255) : stage < 3 ? IM_COL32(214, 184, 128, 255) : IM_COL32(kMhEnamel[stage - 3][3], kMhEnamel[stage - 3][4], kMhEnamel[stage - 3][5], 255);
 mh_text(d, ImVec2(cx, y - 2.6f * k), 6.6f * k, tc, s, true, 170 * k);
 return 32 * k;
}
