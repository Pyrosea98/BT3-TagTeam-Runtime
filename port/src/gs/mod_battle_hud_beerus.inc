/* Round 214: Beerus by percentages (Port_MechHud kind 13): an Egyptian collar of five plates, one for each ten times from
   0.001 % to 100 %, and a cat's eye for its pendant that opens as he takes an interest. Under 0.001 % the plates stay dark
   and a thin thread of gold tells how far he is from the first. a.mechVal: the scale of mech_r214.h; mechMax: how far this
   Traje goes; mechAux: 1 through a door, 2 startled, 4 rising. */
static const unsigned char kMhEnamel[5][6] = { /* dark, bright: lapis, turquoise, carnelian, amber, Hakai */
 { 18, 44, 128, 92, 150, 255 }, { 6, 92, 96, 84, 240, 222 }, { 128, 30, 18, 255, 122, 84 }, { 140, 84, 8, 255, 216, 96 }, { 74, 18, 128, 214, 120, 255 } };
static ImVec2 mh_collar_at(float cx, float y, float k, float u, float h) { const float W = 35.f + h * .20f; return ImVec2(cx + u * W * k, y + (7.4f + 6.2f * (1.f - u * u) + h * (1.f - .10f * u * u)) * k); }
static void mh_collar_piece(ImDrawList *d, float cx, float y, float k, float u0, float u1, float h0, float h1, ImU32 top, ImU32 low) {
 for (int j = 0; j < 4; j++) { const float a = u0 + (u1 - u0) * j / 4.f, b = u0 + (u1 - u0) * (j + 1) / 4.f, hm = (h0 + h1) * .5f;
  d->AddQuadFilled(mh_collar_at(cx, y, k, a, h0), mh_collar_at(cx, y, k, b, h0), mh_collar_at(cx, y, k, b, hm), mh_collar_at(cx, y, k, a, hm), top);
  d->AddQuadFilled(mh_collar_at(cx, y, k, a, hm), mh_collar_at(cx, y, k, b, hm), mh_collar_at(cx, y, k, b, h1), mh_collar_at(cx, y, k, a, h1), low); }
}
static void mh_collar_line(ImDrawList *d, float cx, float y, float k, float u0, float u1, float h, ImU32 c, float w) { ImVec2 p[17]; for (int j = 0; j < 17; j++) p[j] = mh_collar_at(cx, y, k, u0 + (u1 - u0) * j / 16.f, h); d->AddPolyline(p, 17, c, 0, w * k); }
static float mh_beerus_panel(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor, bool es) {
 static float shown[FP_ACTORS], open[FP_ACTORS]; static int who[FP_ACTORS];
 const int i = actor >= 0 && actor < FP_ACTORS ? actor : 0, stage = a.mechStyle < 0 ? 0 : a.mechStyle > 7 ? 7 : a.mechStyle;
 const bool door = a.mechAux & 1, scared = a.mechAux & 2, rising = a.mechAux & 4, whole = a.mechVal >= 11000;
 const bool fresh = who[i] != a.chara || fabsf(shown[i] - a.mechVal) > 4000.f; if (fresh) { shown[i] = (float)a.mechVal; who[i] = a.chara; }
 shown[i] += (a.mechVal - shown[i]) * .18f;
 const float pos = shown[i], dt = mh_moment(5, actor, stage, t), beat = effects ? .5f + .5f * sinf(t * (whole ? 9.f : rising ? 6.f : 3.f)) : .7f;
 const ImU32 gold = IM_COL32(246, 196, 74, 255), pale = IM_COL32(255, 244, 196, 255), bronze = IM_COL32(118, 88, 40, 255), ink = IM_COL32(10, 7, 16, 235), hakai = IM_COL32(190, 84, 255, 255);
 y -= 8.f * k;
 /* the leather under it, gold above and below */
 mh_collar_piece(d, cx, y, k, -1.05f, 1.05f, -1.6f, 8.8f, IM_COL32(30, 18, 44, 235), ink);
 for (int j = 0; j < 5; j++) {
  const float u0 = -1.f + j * .4f + .022f, u1 = u0 + .4f - .044f, f = mh_clamp((pos - 6000.f - j * 1000.f) / 1000.f); const unsigned char *e = kMhEnamel[j]; const bool shut = 6000 + j * 1000 >= a.mechMax;
  mh_collar_piece(d, cx, y, k, u0, u1, .2f, 6.8f, shut ? IM_COL32(30, 27, 30, 255) : IM_COL32(58, 50, 40, 255), shut ? IM_COL32(18, 16, 20, 255) : IM_COL32(34, 28, 26, 255));
  if (f > .01f) { const float um = u0 + (u1 - u0) * f; const ImU32 hi = IM_COL32(e[3], e[4], e[5], 255), lo = IM_COL32(e[0], e[1], e[2], 255);
   if (effects && f >= .999f) mh_collar_piece(d, cx, y, k, u0 - .02f, um + .02f, -.5f, 7.5f, mh_fade(hi, .22f + .16f * beat), mh_fade(hi, .22f + .16f * beat));
   mh_collar_piece(d, cx, y, k, u0, um, .2f, 6.8f, hi, lo); mh_collar_piece(d, cx, y, k, u0, um, .7f, 2.1f, IM_COL32(255, 255, 255, 120), IM_COL32(255, 255, 255, 30));
   if (f < .999f) d->AddLine(mh_collar_at(cx, y, k, um, -.2f), mh_collar_at(cx, y, k, um, 7.2f), IM_COL32(255, 255, 255, 245), .9f * k); }
  { const ImU32 c = shut ? IM_COL32(84, 78, 84, 255) : f > .01f ? gold : bronze; ImVec2 q[4] = { mh_collar_at(cx, y, k, u0, .2f), mh_collar_at(cx, y, k, u1, .2f), mh_collar_at(cx, y, k, u1, 6.8f), mh_collar_at(cx, y, k, u0, 6.8f) };
   mh_collar_line(d, cx, y, k, u0, u1, .2f, c, .7f); mh_collar_line(d, cx, y, k, u0, u1, 6.8f, c, .7f); d->AddLine(q[1], q[2], c, .7f * k); d->AddLine(q[3], q[0], c, .7f * k); }
 }
 mh_collar_line(d, cx, y, k, -1.04f, 1.04f, -1.3f, gold, 1.1f); mh_collar_line(d, cx, y, k, -1.04f, 1.04f, 8.4f, gold, 1.1f);
 for (int j = 0; j < 2; j++) { const ImVec2 q = mh_collar_at(cx, y, k, j ? 1.05f : -1.05f, 3.5f); d->AddCircleFilled(q, 3.1f * k, gold, 18); d->AddCircleFilled(q, 2.f * k, IM_COL32(30, 70, 190, 255), 16); d->AddCircleFilled(ImVec2(q.x - .6f * k, q.y - .6f * k), .7f * k, pale, 8); }
 if (pos < 6000.f) mh_collar_line(d, cx, y, k, -1.f, -1.f + 2.f * mh_clamp(pos / 6000.f), 8.4f, IM_COL32(255, 255, 255, 235), .8f); /* how far the first plate is */
 { /* the eye */
  const float want = door || scared ? 1.f : pos < 3000.f ? .05f : pos < 6000.f ? .10f + .12f * (pos - 3000.f) / 3000.f : .30f + .62f * mh_clamp((pos - 6000.f) / 5000.f);
  open[i] = fresh ? want : open[i] + (want - open[i]) * .16f;
  const ImVec2 c(cx, y + 23.4f * k); const float rx = 6.2f * k, ry = 4.9f * k * open[i], blink = effects && fmodf(t + i * 1.7f, 4.6f) < .12f ? .12f : 1.f;
  if (stage >= 6) for (int j = 3; j > 0; j--) d->AddCircleFilled(c, (6.4f + j * (1.4f + .7f * beat)) * k, mh_fade(hakai, stage == 7 ? .20f : .11f), 30); /* the sphere of Hakai */
  d->AddCircleFilled(c, 7.3f * k, gold, 32); d->AddCircleFilled(c, 6.3f * k, stage >= 6 ? IM_COL32(62, 18, 104, 255) : IM_COL32(58, 40, 88, 255), 32);
  d->AddEllipseFilled(c, ImVec2(rx, ry * blink + .5f * k), IM_COL32(20, 10, 24, 255), 0, 28);
  if (ry * blink > .6f * k) { d->AddEllipseFilled(c, ImVec2(rx * .90f, ry * blink), scared ? IM_COL32(255, 255, 255, 255) : IM_COL32(255, 206, 52, 255), 0, 28); d->AddEllipseFilled(c, ImVec2(rx * .52f, ry * blink * .92f), stage >= 6 ? IM_COL32(220, 120, 255, 255) : IM_COL32(246, 150, 20, 255), 0, 24);
   d->AddEllipseFilled(c, ImVec2((scared ? .7f : 1.5f - .5f * open[i]) * k, ry * blink * .94f), IM_COL32(16, 6, 20, 255), 0, 18); d->AddCircleFilled(ImVec2(c.x - 1.9f * k, c.y - ry * blink * .42f), .8f * k, IM_COL32(255, 255, 255, 235), 10); }
  else d->AddLine(ImVec2(c.x - rx * .9f, c.y), ImVec2(c.x + rx * .9f, c.y), IM_COL32(214, 168, 90, 255), .9f * k);
 }
 if (effects && dt < .6f) { const float u = dt / .6f; const unsigned char *e = kMhEnamel[stage > 2 ? stage - 3 : 0]; d->AddCircle(ImVec2(cx, y + 23.4f * k), (8.f + 16.f * u) * k, IM_COL32(e[3], e[4], e[5], (int)(255 * (1 - u))), 40, (.5f + 2.2f * (1 - u)) * k); }
 char s[96], n[24]; const float pc = powf(10.f, (a.mechVal - 11000) / 1000.f) * 100.f;
 static const char *const word[8][2] = { { "DREAMING", "SOÑANDO" }, { "ONE FINGER", "UN DEDO" }, { "HALF ASLEEP", "MEDIO DORMIDO" }, { "BORED", "ABURRIDO" }, { "PLAYING", "JUGANDO" }, { "INTERESTED", "INTERESADO" }, { "ENTERTAINED", "ENTRETENIDO" }, { "DESTROYER", "DESTRUCTOR" } };
 snprintf(n, sizeof n, pc < .01f ? "%.4f" : pc < 1.f ? "%.2f" : pc < 10.f ? "%.1f" : "%.0f", pc); if (es) for (char *q = n; *q; q++) if (*q == '.') *q = ',';
 if (scared) snprintf(s, sizeof s, es ? "¡LE HAS SORPRENDIDO!" : "YOU STARTLED HIM!");
 else if (whole) snprintf(s, sizeof s, es ? "¡DIOS DE LA DESTRUCCIÓN AL 100 %%!" : "GOD OF DESTRUCTION AT 100 %%!");
 else if (a.mechVal < 6000) snprintf(s, sizeof s, es ? "MENOS DEL 0,001 %%  ·  %s" : "UNDER 0.001 %%  ·  %s", word[stage][es]);
 else snprintf(s, sizeof s, "%s %%  ·  %s", n, word[stage][es]);
 const ImU32 tc = scared ? IM_COL32(255, 255, 255, 255) : stage < 3 ? IM_COL32(214, 184, 128, 255) : IM_COL32(kMhEnamel[stage - 3][3], kMhEnamel[stage - 3][4], kMhEnamel[stage - 3][5], 255);
 mh_text(d, ImVec2(cx, y - 2.6f * k), 6.6f * k, tc, s, true, 170 * k);
 return 30 * k;
}
