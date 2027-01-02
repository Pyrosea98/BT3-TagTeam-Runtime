/* Round 124: the adaptation wheel over the head (mech_r124_wheel.h; design and first code by Neon, fitted to this
   HUD): a dharma wheel of 8 spokes lit one by one as the adaptation fills; on a turn it snaps 1/8 round (anticipation,
   overshoot, settle), with a shock ring, a gold-white flash, metal sparks off the rim and the heal rising ("+10%");
   turns as I..V (V: a steady aura); cracked (Hildegarn): cracks, a short shake, dim. Shaggy: a percentage dial that
   rolls like an odometer. Moro / Broly / Ego: the bar breathes when full and sends a wave at each quarter.
   Everything follows t and the event counter (o[6]), so a skipped HUD frame never loses or repeats a turn; no
   allocation, no texture; with reduced effects the state still reads (shapes and thickness, not colour alone).
   Included in mod_battle_hud.inc before mh_mech_bar. */
struct WheelView {
 int kind, style, fillPm, turns, eventSeq, eventType, lastHealPct, residuePct;
 bool broken, hasWheel;
};
struct WheelHudAnim { int kind; unsigned char initialized, lastSeq, lastType, lastHealPct; int prevPhase, lastTurns; float eventT; };
static WheelHudAnim g_mh_wheel_anim[FP_ACTORS];

static inline ImU32 mh_col_rgba(unsigned int rgb, float a01) {
 int a = (int)(a01 * 255.0f + 0.5f); if (a < 0) a = 0; if (a > 255) a = 255;
 return IM_COL32((rgb >> 16) & 0xFFu, (rgb >> 8) & 0xFFu, rgb & 0xFFu, a);
}
static inline WheelView mh_wheel_view_from_actor(const FpActor &a) {
 WheelView v{}; unsigned int p6 = (unsigned int)a.mechWheelPack, p7 = (unsigned int)a.mechWheelFill;
 v.kind = a.mechKind; v.style = a.mechStyle;
 v.turns = (int)(p6 & 0xFFu); v.eventSeq = (int)((p6 >> 8) & 0xFFu); v.eventType = (int)((p6 >> 16) & 0x07u);
 v.broken = ((p6 >> 19) & 1u) != 0u; v.lastHealPct = (int)((p6 >> 20) & 0x7Fu); v.hasWheel = ((p6 >> 27) & 1u) != 0u;
 v.fillPm = (int)(p7 & 0x3FFu); v.residuePct = (int)((p7 >> 10) & 0x7Fu);
 return v;
}
/* A new event (the counter moved) starts its animation now; a new fighter in the slot or no event yet: settled. */
static inline void mh_wheel_sync_anim(WheelHudAnim &st, const WheelView &v, float t) {
 unsigned char seq = (unsigned char)(v.eventSeq & 0xFF);
 if (!st.initialized || t < st.eventT || st.kind != v.kind || v.eventType == 0) {
  st.initialized = 1; st.kind = v.kind; st.lastSeq = seq; st.lastType = (unsigned char)v.eventType;
  st.lastHealPct = (unsigned char)v.lastHealPct; st.prevPhase = v.turns; st.lastTurns = v.turns; st.eventT = t - 10.0f; return;
 }
 if (seq != st.lastSeq) {
  st.prevPhase = st.lastTurns;
  st.lastSeq = seq; st.lastType = (unsigned char)v.eventType; st.lastHealPct = (unsigned char)v.lastHealPct; st.eventT = t;
 }
 st.lastTurns = v.turns;
}
/* Anticipation (-0.14), a fast snap past the mark (+1.12), a mechanical settle (1.0). */
static inline float mh_wheel_ease_turn(float u) {
 if (u <= 0.0f) return 0.0f; if (u >= 1.0f) return 1.0f;
 if (u < 0.16f) { float p = u / 0.16f; return -0.14f * sinf(p * 1.5707963f); }
 if (u < 0.62f) { float p = (u - 0.16f) / 0.46f; float e = 1.0f - (1.0f - p) * (1.0f - p) * (1.0f - p); return -0.14f + 1.26f * e; }
 { float p = (u - 0.62f) / 0.38f; return 1.12f - 0.12f * (p * p * (3.0f - 2.0f * p)); }
}
struct WheelPalette { unsigned int rim, lit, glow, dim, heal; };
static inline WheelPalette mh_wheel_palette(int kind, int style) {
 if (kind == 5) { if (style == 1) return { 0xFFD27Au, 0xFF3B30u, 0xFFF4D6u, 0x5A2E2Bu, 0xFFE27Au }; /* Saitama, Serious */
                  return { 0xF2B830u, 0xFFF5D6u, 0xFFE38Au, 0x5B4E33u, 0x7CFF9Bu }; }                 /* Saitama */
 if (kind == 2) return { 0x9B4DFFu, 0xE6CCFFu, 0xC68BFFu, 0x3D2959u, 0x8EFFC1u };                     /* Gomah */
 if (kind == 7) return { 0x9F5CFFu, 0x39E59Au, 0xB8FFE0u, 0x3A3549u, 0x6BFFB8u };                     /* Hildegarn */
 return { 0xE0B850u, 0xFFFFFFu, 0xFFEAA0u, 0x4A4A55u, 0x7CFF9Bu };
}
static inline const char *mh_wheel_roman(int turns) {
 static const char *const r[6] = { "", "I", "II", "III", "IV", "V" };
 return r[turns < 0 ? 0 : turns > 5 ? 5 : turns];
}

/* k: the line scale (the HUD's k x 0.6 for a wheel of about 7 HUD units). */
static void mh_wheel(ImDrawList *d, ImVec2 center, float r, const WheelView &v, float t, bool effects, int actor, float k) {
 const float kPi = 3.14159265f, kTwoPi = 6.28318530f, kEighth = kTwoPi / 8.0f;
 if (!d || r < 4.0f) return;
 WheelHudAnim &anim = g_mh_wheel_anim[actor >= 0 && actor < FP_ACTORS ? actor : 0];
 mh_wheel_sync_anim(anim, v, t);
 WheelPalette pal = mh_wheel_palette(v.kind, v.style);
 float dt = t - anim.eventT; if (dt < 0.0f) dt = 10.0f;
 bool isTurn = anim.lastType == 1 || anim.lastType == 3, isBreak = anim.lastType == 2;
 ImVec2 c = center;
 if (effects && isBreak && dt < 0.30f) c.x += sinf(dt * 85.0f) * (2.6f * k) * (1.0f - dt / 0.30f);
 float baseAngle = (float)v.turns * kEighth;
 if (isTurn && dt < 0.28f && effects) baseAngle = ((float)(v.turns - 1) + mh_wheel_ease_turn(dt / 0.28f)) * kEighth;
 if (v.turns >= 5 && !v.broken) { /* the steady aura of V */
  if (effects) {
   float spin = t * 1.4f, pulse = 0.55f + 0.35f * sinf(t * 5.0f);
   d->AddCircleFilled(c, r * 1.38f, mh_col_rgba(pal.rim, 0.16f * pulse), 24);
   mh_arc(d, c, r * 1.24f, spin, spin + 1.85f, mh_col_rgba(pal.glow, 0.72f * pulse), 1.6f * k);
   mh_arc(d, c, r * 1.24f, spin + kPi, spin + kPi + 1.85f, mh_col_rgba(pal.rim, 0.78f * pulse), 1.6f * k);
  } else d->AddCircle(c, r * 1.22f, mh_col_rgba(pal.glow, 0.85f), 24, 1.4f * k);
 }
 d->AddCircleFilled(ImVec2(c.x, c.y + 1.2f * k), r * 1.12f, IM_COL32(0, 0, 0, 150), 24);
 d->AddCircleFilled(c, r * 1.04f, IM_COL32(16, 18, 26, 205), 24);
 float rimThick = (r >= 22.0f ? 2.2f : 1.7f) * k;
 d->AddCircle(c, r, mh_col_rgba(v.broken ? pal.dim : pal.rim, v.broken ? 0.45f : 0.92f), 28, rimThick);
 d->AddCircle(c, r * 0.84f, mh_col_rgba(pal.dim, v.broken ? 0.30f : 0.65f), 24, 1.0f * k);
 float units = v.broken ? 0.0f : (float)v.fillPm / 125.0f; int full = (int)units; float frac = units - (float)full;
 float hubR = r * 0.28f, finR = r * 0.14f > 1.5f ? r * 0.14f : 1.5f;
 for (int i = 0; i < 8; i++) {
  float ang = baseAngle - kPi * 0.5f + (float)i * kEighth, ca = cosf(ang), sa = sinf(ang);
  ImVec2 p0(c.x + ca * hubR, c.y + sa * hubR), p1(c.x + ca * r, c.y + sa * r), pf(c.x + ca * (r + finR * 0.65f), c.y + sa * (r + finR * 0.65f));
  bool lit = !v.broken && i < full, active = !v.broken && i == full && frac > 0.01f;
  d->AddLine(p0, p1, mh_col_rgba(pal.dim, v.broken ? 0.35f : 0.72f), 1.1f * k);
  d->AddCircleFilled(pf, finR, IM_COL32(20, 22, 30, 220), 10);
  d->AddCircle(pf, finR, mh_col_rgba(pal.dim, v.broken ? 0.40f : 0.85f), 10, 1.1f * k);
  if (lit) {
   d->AddLine(p0, p1, mh_col_rgba(pal.lit, 0.98f), 1.9f * k);
   mh_arc(d, c, r, ang, ang + kEighth, mh_col_rgba(pal.lit, 0.96f), rimThick + 0.6f * k);
   d->AddCircleFilled(pf, finR * 1.05f, mh_col_rgba(pal.lit, 0.98f), 10);
   d->AddCircleFilled(pf, finR * 0.42f, IM_COL32(255, 255, 255, 235), 8);
  } else if (active) {
   float gp = effects ? 0.75f + 0.25f * sinf(t * 10.0f) : 0.90f, cr = hubR + (r - hubR) * frac;
   ImVec2 pm(c.x + ca * cr, c.y + sa * cr);
   d->AddLine(p0, pm, mh_col_rgba(pal.glow, gp), 1.8f * k);
   mh_arc(d, c, r, ang, ang + kEighth * frac, mh_col_rgba(pal.glow, gp), rimThick + 0.4f * k);
   d->AddCircleFilled(pm, 1.6f * k, IM_COL32(255, 255, 255, 220), 8);
  }
 }
 d->AddCircleFilled(c, hubR, IM_COL32(18, 20, 28, 240), 16);
 d->AddCircle(c, hubR, mh_col_rgba(v.broken ? pal.dim : pal.lit, 0.95f), 16, 1.5f * k);
 d->AddCircleFilled(c, hubR * 0.52f, mh_col_rgba(pal.glow, v.broken ? 0.15f : 0.35f + 0.65f * ((float)v.fillPm / 1000.0f)), 12);
 if (v.broken) { /* the cracks */
  static const float kCracks[4][4] = { { -0.95f, -0.35f, -0.15f, 0.10f }, { -0.15f, 0.10f, 0.85f, -0.45f },
                                       { 0.20f, -0.90f, -0.05f, 0.05f }, { -0.05f, 0.05f, 0.55f, 0.85f } };
  for (int i = 0; i < 4; i++) {
   ImVec2 a0(c.x + kCracks[i][0] * r, c.y + kCracks[i][1] * r), a1(c.x + kCracks[i][2] * r, c.y + kCracks[i][3] * r);
   d->AddLine(a0, a1, IM_COL32(10, 8, 16, 230), 2.4f * k);
   d->AddLine(a0, a1, IM_COL32(235, 195, 255, 215), 1.1f * k);
  }
 }
 if (isTurn && dt < 0.42f && effects) { /* shock ring, flash, sparks */
  float u = dt / 0.42f, inv = 1.0f - u;
  d->AddCircle(c, r * (0.95f + 1.25f * (1.0f - inv * inv)), mh_col_rgba(pal.glow, 0.85f * inv), 28, (2.4f * inv + 0.6f) * k);
  if (dt < 0.16f) { float fu = 1.0f - dt / 0.16f; d->AddCircleFilled(c, r * (0.75f + 0.45f * (1.0f - fu)), IM_COL32(255, 248, 220, (int)(180.0f * fu)), 20); }
  for (int i = 0; i < 10; i++) {
   float seed = (float)(anim.lastSeq * 31 + i * 17);
   float a0 = mh_hash(seed) * kTwoPi, spd = 0.75f + mh_hash(seed + 0.5f);
   float dist = r * (1.02f + 1.15f * spd * u), tang = a0 + 0.35f * u, back = dist - 3.5f * k * inv;
   d->AddLine(ImVec2(c.x + cosf(tang) * dist, c.y + sinf(tang) * dist), ImVec2(c.x + cosf(tang - 0.12f) * back, c.y + sinf(tang - 0.12f) * back),
              mh_col_rgba((i & 1) ? 0xFFFFFFu : pal.rim, 0.95f * inv), 1.4f * k);
  }
 }
 if (isTurn && anim.lastHealPct > 0 && dt < 0.95f) { /* the heal rising */
  float hu = dt / 0.95f, alpha = hu < 0.70f ? 1.0f : 1.0f - (hu - 0.70f) / 0.30f;
  float rise = effects ? 16.0f * k * (1.0f - (1.0f - hu) * (1.0f - hu)) : 4.0f * k;
  char hb[16]; snprintf(hb, sizeof(hb), "+%u%%", (unsigned)anim.lastHealPct);
  mh_text(d, ImVec2(c.x, c.y - r - 12.0f * k - rise), 10.0f * k, mh_col_rgba(pal.heal, alpha), hb, true, 0.0f);
 }
 const char *rom = mh_wheel_roman(v.turns);
 if (rom[0]) { /* the turns, left of the wheel */
  float bw = 7.5f * k, bh = 5.5f * k; ImVec2 b(c.x - r - finR - bw - 2.0f * k, c.y);
  d->AddRectFilled(ImVec2(b.x - bw, b.y - bh), ImVec2(b.x + bw, b.y + bh), v.turns >= 5 ? mh_col_rgba(pal.rim, 0.35f) : IM_COL32(14, 16, 24, 200), 2.5f * k);
  d->AddRect(ImVec2(b.x - bw, b.y - bh), ImVec2(b.x + bw, b.y + bh), mh_col_rgba(v.turns >= 5 ? pal.glow : pal.rim, 0.90f), 2.5f * k, 0, 1.1f * k);
  mh_text(d, ImVec2(b.x, b.y - 4.4f * k), 8.5f * k, mh_col_rgba(v.turns >= 5 ? 0xFFFFFFu : pal.lit, 0.98f), rom, true, bw * 2.0f);
 }
}

/* Shaggy: 1% -> 3% -> 10% -> 50% -> 100%, the number rolling like an odometer. */
static void mh_shaggy_dial(ImDrawList *d, ImVec2 center, float r, const WheelView &v, float t, bool effects, int actor, float k) {
 static const int kPhases[5] = { 1, 3, 10, 50, 100 };
 if (!d || r < 4.0f) return;
 WheelHudAnim &anim = g_mh_wheel_anim[actor >= 0 && actor < FP_ACTORS ? actor : 0];
 mh_wheel_sync_anim(anim, v, t);
 int cur = v.turns < 0 ? 0 : v.turns > 4 ? 4 : v.turns, prev = anim.prevPhase < 0 ? 0 : anim.prevPhase > 4 ? 4 : anim.prevPhase;
 float dt = t - anim.eventT; bool rolling = effects && anim.lastType == 4 && dt >= 0.0f && dt < 0.26f;
 unsigned int accent = cur >= 4 ? 0xFFE36Eu : cur >= 2 ? 0x9EEBFFu : 0x8AFFC1u;
 const float kStart = 2.3561945f, kSweep = 4.7123890f;
 d->AddCircleFilled(center, r * 1.06f, IM_COL32(14, 18, 28, 220), 24);
 d->AddCircle(center, r, mh_col_rgba(accent, 0.45f), 24, 1.5f * k);
 mh_arc(d, center, r, kStart, kStart + kSweep * (cur >= 4 ? 1.0f : (float)v.fillPm / 1000.0f), mh_col_rgba(accent, 0.96f), 2.3f * k);
 if (cur >= 4 && effects) { float p = 0.55f + 0.45f * sinf(t * 6.0f); d->AddCircle(center, r * 1.22f, mh_col_rgba(accent, 0.6f * p), 24, 1.2f * k); }
 float sz = r * 0.78f; char ct[12]; snprintf(ct, sizeof(ct), "%d%%", kPhases[cur]);
 if (rolling) {
  float u = dt / 0.26f, e = 1.0f - (1.0f - u) * (1.0f - u), shift = r * 0.8f; char pt[12];
  snprintf(pt, sizeof(pt), "%d%%", kPhases[prev]);
  d->AddCircle(center, r * (1.0f + 0.7f * u), mh_col_rgba(accent, 0.85f * (1.0f - u)), 24, 1.8f * k);
  mh_text(d, ImVec2(center.x, center.y - sz * 0.5f - shift * e), sz, mh_col_rgba(accent, 1.0f - e), pt, true, r * 1.8f);
  mh_text(d, ImVec2(center.x, center.y - sz * 0.5f + shift * (1.0f - e)), sz, IM_COL32(255, 255, 255, (int)(255.0f * e)), ct, true, r * 1.8f);
 } else mh_text(d, ImVec2(center.x, center.y - sz * 0.5f), sz, IM_COL32(255, 255, 255, 245), ct, true, r * 1.8f);
}

/* Moro / Broly / Ego: the bar breathes when full; a wave at each quarter. */
static void mh_mech_pulse(ImDrawList *d, ImVec2 bc, float barW, float barH, const WheelView &v, float t, bool effects, int actor, float k) {
 if (!d) return;
 WheelHudAnim &anim = g_mh_wheel_anim[actor >= 0 && actor < FP_ACTORS ? actor : 0];
 mh_wheel_sync_anim(anim, v, t);
 unsigned int col = v.kind == 1 ? 0x5CE1E6u : v.kind == 3 ? 0x5BFF6Eu : 0xC65CFFu;
 float hw = barW * 0.5f, hh = barH * 0.5f;
 if (v.fillPm >= 980) {
  float p = effects ? 0.55f + 0.45f * sinf(t * 7.5f) : 0.85f;
  d->AddRect(ImVec2(bc.x - hw - 1.5f * k, bc.y - hh - 1.5f * k), ImVec2(bc.x + hw + 1.5f * k, bc.y + hh + 1.5f * k), mh_col_rgba(col, p), 2.5f * k, 0, 1.6f * k);
 }
 float dt = t - anim.eventT;
 if (effects && anim.lastType == 5 && dt >= 0.0f && dt < 0.35f) {
  float u = dt / 0.35f, pad = (2.0f + 7.0f * u) * k;
  d->AddRect(ImVec2(bc.x - hw - pad, bc.y - hh - pad), ImVec2(bc.x + hw + pad, bc.y + hh + pad), mh_col_rgba(col, 0.85f * (1.0f - u)), 3.0f * k, 0, 1.5f * k);
 }
}

/* Round 149: the panel of the guest with the wheel (mech_r149_pack): his golden wheel, turned as far as the one over his
   head, inside a ring that fills on the way to the next turn; an ornate bar with the same progress; and five medallions,
   one per kind of blow, with an icon and three marks (I, II, III). What it is learning now beats; what it has just learnt
   flashes and is named. With reduced effects nothing moves but everything still reads. */
static const unsigned int kMhAdaptCol[5] = { 0xFF8A3Cu, 0x58C8FFu, 0xFFD94Au, 0xFF5C7Au, 0xC58BFFu };
static void mh_adapt_icon(ImDrawList *d, int kind, ImVec2 c, float r, ImU32 col, float k) {
 const float w = 1.0f * k;
 switch (kind) {
 case 0: /* a fist: four knuckles and the thumb */
  d->AddRectFilled(ImVec2(c.x - r * .62f, c.y - r * .10f), ImVec2(c.x + r * .62f, c.y + r * .52f), col, r * .18f);
  for (int i = 0; i < 4; i++) d->AddCircleFilled(ImVec2(c.x + (i - 1.5f) * r * .34f, c.y - r * .20f), r * .22f, col, 8);
  d->AddLine(ImVec2(c.x - r * .34f, c.y + r * .20f), ImVec2(c.x + r * .22f, c.y + r * .20f), IM_COL32(16, 12, 8, 215), w * .8f);
  break;
 case 1: /* a ball of ki with its rays */
  d->AddCircleFilled(c, r * .36f, col, 12);
  for (int i = 0; i < 6; i++) { float a = i * 1.0471976f + .52f; d->AddLine(ImVec2(c.x + cosf(a) * r * .52f, c.y + sinf(a) * r * .52f), ImVec2(c.x + cosf(a) * r * .80f, c.y + sinf(a) * r * .80f), col, w * .8f); }
  break;
 case 2: /* a beam: a wide head and its trail */
  d->AddTriangleFilled(ImVec2(c.x - r * .82f, c.y), ImVec2(c.x + r * .25f, c.y - r * .30f), ImVec2(c.x + r * .25f, c.y + r * .30f), col);
  d->AddCircleFilled(ImVec2(c.x + r * .34f, c.y), r * .42f, col, 12);
  break;
 case 3: /* a cut: two crossed slashes */
  d->AddTriangleFilled(ImVec2(c.x - r * .72f, c.y + r * .66f), ImVec2(c.x + r * .10f, c.y - r * .16f), ImVec2(c.x + r * .76f, c.y - r * .72f), col);
  d->AddTriangleFilled(ImVec2(c.x - r * .72f, c.y + r * .66f), ImVec2(c.x + r * .76f, c.y - r * .72f), ImVec2(c.x + r * .22f, c.y + r * .12f), col);
  d->AddLine(ImVec2(c.x - r * .58f, c.y - r * .48f), ImVec2(c.x + r * .54f, c.y + r * .56f), col, w * .8f);
  break;
 default: { /* an ultimate: a four-pointed star */
  const float in = r * .24f, out = r * .86f;
  for (int i = 0; i < 4; i++) { float a = i * 1.5707963f;
   d->AddTriangleFilled(ImVec2(c.x + cosf(a) * out, c.y + sinf(a) * out), ImVec2(c.x + cosf(a + .7853982f) * in, c.y + sinf(a + .7853982f) * in), ImVec2(c.x + cosf(a - .7853982f) * in, c.y + sinf(a - .7853982f) * in), col); }
  d->AddCircleFilled(c, r * .30f, col, 10); }
 }
}
static float mh_adapt_panel(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor, bool es) {
 static const char *const nm[5][2] = { { "MELEE", "GOLPES" }, { "KI", "KI" }, { "BEAMS", "ENERGÍA" }, { "CUTS", "CORTES" }, { "ULTIMATES", "DEFINITIVOS" } };
 static const char *const lv[4] = { "", "I", "II", "III" };
 const float kPi = 3.14159265f, kEighth = kPi * .25f;
 const int bits = a.mechAux, taught = (bits >> 10 & 7) - 1, learning = (bits >> 13 & 7) - 1;
 const bool alight = a.mechStyle == 1, stand = (bits >> 24 & 1) == 0;
 const float f = a.mechMax > 0 ? mh_clamp((float)a.mechVal / a.mechMax) : 0;
 WheelView v = mh_wheel_view_from_actor(a); v.kind = 11;
 WheelHudAnim &an = g_mh_wheel_anim[actor >= 0 && actor < FP_ACTORS ? actor : 0];
 mh_wheel_sync_anim(an, v, t);
 float dt = t - an.eventT; if (dt < 0 || v.eventType == 0) dt = 10.f;
 const float beat = effects ? .5f + .5f * sinf(t * 7.f) : .8f;
 y -= 3.f * k;
 /* the plate behind everything: dark lacquer, a gold thread and two diamonds */
 const ImVec2 lo(cx - 33.f * k, y + 7.6f * k), hi(cx + 47.f * k, y + 26.4f * k), w(cx - 38.f * k, y + 16.f * k);
 const float R = 12.2f * k;
 d->AddRectFilledMultiColor(lo, hi, IM_COL32(34, 24, 12, 214), IM_COL32(14, 11, 10, 196), IM_COL32(8, 7, 9, 196), IM_COL32(22, 16, 10, 214));
 d->AddLine(ImVec2(lo.x + 6 * k, lo.y), ImVec2(hi.x, lo.y), IM_COL32(226, 178, 84, 225), .9f * k);
 d->AddLine(ImVec2(lo.x + 6 * k, hi.y), ImVec2(hi.x, hi.y), IM_COL32(226, 178, 84, 225), .9f * k);
 d->AddLine(ImVec2(lo.x + 6 * k, lo.y + 1.4f * k), ImVec2(hi.x - 1.2f * k, lo.y + 1.4f * k), IM_COL32(120, 84, 34, 150), .5f * k);
 for (int e = 0; e < 2; e++) { ImVec2 q(hi.x, e ? hi.y : lo.y); d->AddQuadFilled(ImVec2(q.x - 2 * k, q.y), ImVec2(q.x, q.y - 2 * k), ImVec2(q.x + 2 * k, q.y), ImVec2(q.x, q.y + 2 * k), IM_COL32(255, 220, 130, 245)); }
 d->AddLine(ImVec2(hi.x, lo.y + 2 * k), ImVec2(hi.x, hi.y - 2 * k), IM_COL32(226, 178, 84, 200), .9f * k);
 /* the wheel */
 if (alight) d->AddCircleFilled(w, R * (1.34f + .06f * beat), IM_COL32(255, 196, 72, (int)(26 + 34 * beat)), 32);
 d->AddCircleFilled(ImVec2(w.x, w.y + k), R * 1.16f, IM_COL32(0, 0, 0, 130), 32);
 d->AddCircleFilled(w, R * 1.10f, IM_COL32(20, 15, 10, 235), 32);
 d->AddCircle(w, R * 1.06f, IM_COL32(88, 64, 28, 230), 40, 2.1f * k); /* the ring on the way to the next turn */
 if (f > .004f) {
  mh_arc(d, w, R * 1.06f, -kPi * .5f, -kPi * .5f + 2 * kPi * f, IM_COL32(255, 206, 92, 255), 2.1f * k);
  mh_arc(d, w, R * 1.06f, -kPi * .5f, -kPi * .5f + 2 * kPi * f, IM_COL32(255, 246, 206, 190), .8f * k);
  float ea = -kPi * .5f + 2 * kPi * f; d->AddCircleFilled(ImVec2(w.x + cosf(ea) * R * 1.06f, w.y + sinf(ea) * R * 1.06f), (1.5f + .4f * beat) * k, IM_COL32(255, 255, 255, 250), 10);
 }
 { float ang = (float)(bits >> 16 & 255) / 256.f * 2 * kPi, rr = R * .70f;
  if (dt < .28f && effects) ang += (mh_wheel_ease_turn(dt / .28f) - 1.f) * kEighth * .4f;
  const ImU32 dark = IM_COL32(96, 62, 18, 255), gold = alight ? IM_COL32(255, 232, 150, 255) : IM_COL32(230, 176, 70, 255), light = IM_COL32(255, 244, 204, 235);
  for (int i = 0; i < 8; i++) { /* spokes with their knob, a step brighter on the turns already given */
   float q = ang - kPi * .5f + i * kEighth, ca = cosf(q), sa = sinf(q); bool on = i < (v.turns > 8 ? 8 : v.turns);
   ImVec2 in(w.x + ca * R * .20f, w.y + sa * R * .20f), out(w.x + ca * rr * 1.18f, w.y + sa * rr * 1.18f);
   d->AddLine(in, out, dark, 2.3f * k); d->AddLine(in, out, on ? light : gold, 1.2f * k);
   d->AddCircleFilled(out, 1.75f * k, dark, 10); d->AddCircleFilled(out, 1.30f * k, on ? light : gold, 10);
  }
  d->AddCircle(w, rr, dark, 32, 2.7f * k); d->AddCircle(w, rr, gold, 32, 1.6f * k);
  mh_arc(d, w, rr, kPi * 1.10f, kPi * 1.62f, light, .7f * k); /* the light on the metal */
  d->AddCircleFilled(w, R * .27f, dark, 16); d->AddCircleFilled(w, R * .21f, gold, 16);
  d->AddCircleFilled(w, R * .11f, stand ? IM_COL32(255, 255, 255, 255) : IM_COL32(170, 40, 40, 255), 10); /* red once he has stood up from death */
 }
 { char n[12]; snprintf(n, sizeof(n), "%d", v.turns > 99 ? 99 : v.turns); /* the turns, on a seal under the wheel */
  ImVec2 s(w.x, w.y + R * 1.14f); d->AddCircleFilled(s, 3.9f * k, IM_COL32(226, 178, 84, 255), 16); d->AddCircleFilled(s, 3.1f * k, IM_COL32(40, 18, 10, 255), 16);
  mh_text(d, ImVec2(s.x, s.y - 2.8f * k), 5.6f * k, IM_COL32(255, 240, 200, 255), n, true, 6.4f * k); }
 /* the bar */
 { const float x0 = cx - 23.f * k, x1 = cx + 42.f * k, yb = y + 10.4f * k, H = 4.2f * k, m = yb + H * .5f, c0 = 2.1f * k;
  ImVec2 o[6] = { ImVec2(x0 - c0, m), ImVec2(x0, yb - .9f * k), ImVec2(x1, yb - .9f * k), ImVec2(x1 + c0 + .9f * k, m), ImVec2(x1, yb + H + .9f * k), ImVec2(x0, yb + H + .9f * k) };
  d->AddConvexPolyFilled(o, 6, IM_COL32(10, 8, 8, 240));
  const float xf = x0 + (x1 - x0) * f, half = x0 + (xf - x0) * .55f;
  if (f > .004f) {
   d->AddRectFilledMultiColor(ImVec2(x0, yb), ImVec2(half, yb + H), IM_COL32(120, 66, 18, 255), IM_COL32(216, 140, 36, 255), IM_COL32(190, 112, 24, 255), IM_COL32(92, 46, 12, 255));
   d->AddRectFilledMultiColor(ImVec2(half, yb), ImVec2(xf, yb + H), IM_COL32(216, 140, 36, 255), IM_COL32(255, 238, 168, 255), IM_COL32(255, 206, 90, 255), IM_COL32(190, 112, 24, 255));
   d->AddRectFilled(ImVec2(x0, yb + .3f * k), ImVec2(xf, yb + H * .36f), IM_COL32(255, 255, 255, 58));
   if (effects) { float g = fmodf(t * .55f, 1.4f), gx = x0 + (x1 - x0) * g, gw = 5.f * k; /* a gleam that crosses the metal */
    float a0 = gx < x0 ? x0 : gx, a1 = gx + gw > xf ? xf : gx + gw; if (a1 > a0) d->AddRectFilledMultiColor(ImVec2(a0, yb), ImVec2(a1, yb + H), IM_COL32(255, 255, 255, 0), IM_COL32(255, 255, 255, 130), IM_COL32(255, 255, 255, 130), IM_COL32(255, 255, 255, 0)); }
   d->AddLine(ImVec2(xf, yb - .4f * k), ImVec2(xf, yb + H + .4f * k), IM_COL32(255, 255, 255, (int)(170 + 80 * beat)), 1.f * k);
  }
  for (int i = 1; i < 8; i++) { float x = x0 + (x1 - x0) * i / 8.f; d->AddLine(ImVec2(x, yb + (i & 1 ? H * .55f : 0)), ImVec2(x, yb + H), IM_COL32(0, 0, 0, i & 1 ? 100 : 165), .7f * k); }
  d->AddPolyline(o, 6, f > .97f ? IM_COL32(255, 255, 255, (int)(150 + 100 * beat)) : IM_COL32(238, 194, 100, 240), ImDrawFlags_Closed, .9f * k);
 }
 /* the five medallions */
 for (int i = 0; i < 5; i++) {
  const int l = bits >> (2 * i) & 3; const unsigned int rgb = kMhAdaptCol[i]; const ImVec2 c(cx - 17.f * k + i * 13.4f * k, y + 20.2f * k); const float r = 3.9f * k;
  const bool now = i == learning && l < 3, fresh = i == taught && dt < 1.6f; const float pop = fresh ? 1.f - dt / 1.6f : 0;
  if (now) d->AddCircle(c, r + (.7f + .5f * beat) * k, mh_col_rgba(rgb, .35f + .55f * beat), 20, .9f * k);
  if (fresh) d->AddCircleFilled(c, r * (1.25f + .9f * pop), mh_col_rgba(rgb, .55f * pop), 20);
  d->AddCircleFilled(c, r, l ? mh_col_rgba(rgb, .20f + .16f * l) : IM_COL32(26, 24, 26, 235), 20);
  d->AddCircle(c, r, l >= 3 ? IM_COL32(255, 236, 170, 255) : l ? mh_col_rgba(rgb, .95f) : IM_COL32(112, 100, 84, 220), 20, (l >= 3 ? 1.1f : .8f) * k);
  mh_adapt_icon(d, i, c, r * .80f, l ? IM_COL32(255, 255, 255, 250) : IM_COL32(140, 130, 118, 225), k);
  for (int j = 0; j < 3; j++) { /* I, II, III */
   ImVec2 q(c.x + 6.7f * k, c.y + (1 - j) * 2.7f * k); const float s = 1.15f * k; const bool on = j < l;
   d->AddQuadFilled(ImVec2(q.x - s, q.y), ImVec2(q.x, q.y - s), ImVec2(q.x + s, q.y), ImVec2(q.x, q.y + s), on ? mh_col_rgba(rgb, 1.f) : IM_COL32(54, 48, 44, 235));
   if (on) d->AddCircleFilled(q, .42f * k, IM_COL32(255, 255, 255, 220), 6);
  }
 }
 /* the turn: a shock ring, sparks, the heal, and what he has learnt instead of the title */
 if (effects && dt < .5f) { float u = dt / .5f, inv = 1 - u;
  d->AddCircle(w, R * (1.1f + 1.0f * (1 - inv * inv)), IM_COL32(255, 232, 160, (int)(225 * inv)), 36, (.5f + 1.8f * inv) * k);
  if (dt < .16f) d->AddCircleFilled(w, R, IM_COL32(255, 248, 220, (int)(190 * (1 - dt / .16f))), 28);
  for (int i = 0; i < 12; i++) { float sd = (float)(an.lastSeq * 31 + i * 17), q = mh_hash(sd) * 2 * kPi, ds = R * (1.1f + (.7f + mh_hash(sd + .5f)) * u);
   d->AddLine(ImVec2(w.x + cosf(q) * ds, w.y + sinf(q) * ds), ImVec2(w.x + cosf(q) * (ds - 3 * k * inv), w.y + sinf(q) * (ds - 3 * k * inv)), i & 1 ? IM_COL32(255, 255, 255, (int)(240 * inv)) : IM_COL32(255, 200, 90, (int)(240 * inv)), .9f * k); }
 }
 if (an.lastHealPct > 0 && dt < 1.1f) { char hb[16]; float u = dt / 1.1f; snprintf(hb, sizeof(hb), "+%u%%", (unsigned)an.lastHealPct);
  mh_text(d, ImVec2(w.x, w.y - R * 1.2f - 7 * k - (effects ? 6.f * k * u : 0)), 7.f * k, IM_COL32(130, 255, 160, (int)(255 * (1 - u * u))), hb, true); }
 { char s[96]; ImU32 col; float size = 6.4f * k;
  if (taught >= 0 && dt < 1.6f) { int l = bits >> (2 * taught) & 3; snprintf(s, sizeof(s), es ? "¡ADAPTADO!  %s %s" : "ADAPTED!  %s %s", nm[taught][es], lv[l]); col = mh_col_rgba(kMhAdaptCol[taught], 1.f); size = (6.9f + (dt < .2f && effects ? 1.6f * (1 - dt / .2f) : 0)) * k; }
  else if (alight) { snprintf(s, sizeof(s), es ? "ADAPTACIÓN TOTAL  ·  %d%% DEL RIVAL" : "FULLY ADAPTED  ·  %d%% OF RIVAL", a.mechPct); col = IM_COL32(255, 244, (int)(170 + 70 * beat), 255); }
  else { snprintf(s, sizeof(s), es ? "ADAPTACIÓN  ·  %d%% DEL RIVAL" : "ADAPTATION  ·  %d%% OF RIVAL", a.mechPct); col = IM_COL32(255, 226, 152, 250); }
  mh_text(d, ImVec2(cx + 9.f * k, y + .2f * k), size, col, s, true, 96 * k); }
 for (int h = 0; h < 2; h++) { const int l = bits >> (26 + 2 * h) & 3; if (!l) continue; /* round 158: the habits he has read in the rival, on the plate's right end */
  const ImVec2 c(cx + 52.2f * k, y + (12.6f + 9.f * h) * k); mh_medal(d, h ? MI_BOLT : MI_SHIELD, c, 3.7f * k, IM_COL32(226, 178, 84, 255), IM_COL32(255, 244, 204, 255), k, t, 1.f, 1.f);
  for (int j = 0; j < l; j++) d->AddCircleFilled(ImVec2(c.x + (j - (l - 1) * .5f) * 2.2f * k, c.y + 4.9f * k), .8f * k, IM_COL32(255, 220, 130, 255), 6); }
 { const HudR129 fr = mh_frame(a); if (fr.host == 1) mh_wear_line(d, a, cx + 9.f * k, y + 28.2f * k, k, t); }
 return 26 * k;
}
/* Round 176: the panel of the guest with the cape (mech_r176_pack): a sun with its rays, lit one by one, and a black moon
   that slides over it as his shadow grows until it hides it; at its right two bars, the sun's and the shadow's. The two
   halves of a broken ring under it: whether he may still stand up from death. Reduced effects: nothing moves. */
static float mh_sun_panel(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor, bool es) {
 const int bits = a.mechAux, secs = bits >> 10 & 127, costume = bits >> 20 & 7, phase = bits >> 23 & 3; const bool mayRise = bits >> 17 & 1, risen = bits >> 18 & 1, rising = bits >> 19 & 1, spent = bits >> 25 & 1, calm = bits >> 26 & 1;
 const float sun = mh_clamp(a.mechVal / 1000.f), sh = mh_clamp((bits & 1023) / 1000.f), kPi = 3.14159265f;
 const bool other = phase == 2, dark = other || costume == 4, tamed = costume == 5, frost = costume == 7, full = sun >= .999f, high = !dark && !tamed && phase == 1 && sh >= .7f;
 const int state = spent ? 5 : rising ? 6 : other ? 4 : full ? 3 : phase; const float dt = mh_moment(4, actor, state, t), beat = effects ? .5f + .5f * sinf(t * (high ? 11.f : 5.f)) : .8f;
 const ImU32 gold = frost ? IM_COL32(104, 208, 255, 255) : tamed ? IM_COL32(255, 92, 60, 255) : IM_COL32(255, 200, 64, 255), pale = frost ? IM_COL32(226, 248, 255, 255) : IM_COL32(255, 246, 206, 255), violet = IM_COL32(150, 74, 236, 255), night = IM_COL32(12, 6, 24, 255);
 const ImU32 edge = spent ? IM_COL32(128, 124, 136, 255) : dark ? violet : gold;
 y -= 3.f * k;
 const ImVec2 w(cx - 38.f * k, y + 16.f * k); const float R = 8.2f * k;
 const ImVec2 lo(cx - 33.f * k, y + 7.6f * k), hi(cx + 47.f * k, y + 25.2f * k);
 d->AddRectFilledMultiColor(lo, hi, dark ? IM_COL32(30, 12, 52, 220) : IM_COL32(16, 26, 58, 220), IM_COL32(10, 11, 22, 200), IM_COL32(7, 7, 14, 200), dark ? IM_COL32(16, 6, 30, 220) : IM_COL32(10, 16, 38, 220));
 for (int e = 0; e < 2; e++) { const float ly = e ? hi.y : lo.y; d->AddLine(ImVec2(lo.x + 6 * k, ly), ImVec2(hi.x, ly), edge, .9f * k); d->AddQuadFilled(ImVec2(hi.x - 2 * k, ly), ImVec2(hi.x, ly - 2 * k), ImVec2(hi.x + 2 * k, ly), ImVec2(hi.x, ly + 2 * k), pale); }
 d->AddLine(ImVec2(hi.x, lo.y + 2 * k), ImVec2(hi.x, hi.y - 2 * k), edge, .9f * k);
 /* the sun: its light, sixteen rays that are lit as it fills, the disc */
 d->AddCircleFilled(ImVec2(w.x, w.y + k), R * 1.74f, IM_COL32(0, 0, 0, 120), 36);
 d->AddCircleFilled(w, R * 1.70f, dark ? IM_COL32(20, 8, 38, 240) : IM_COL32(14, 20, 44, 240), 36); d->AddCircle(w, R * 1.70f, edge, 40, 1.f * k);
 if (!spent) for (int j = 3; j > 0; j--) d->AddCircleFilled(w, R * (1.f + .22f * j), mh_fade(dark ? violet : gold, (full || other ? .16f : .05f + .09f * sun) * (.7f + .3f * beat)), 32);
 for (int j = 0; j < 16; j++) { const float q = -kPi * .5f + j * kPi / 8.f + (effects && full && !spent ? t * .35f : 0), ca = cosf(q), sa = sinf(q), l = (j & 1 ? 1.36f : 1.58f) * R, b = R * .15f; const bool on = !spent && j < (int)(sun * 16.f + .5f);
  d->AddTriangleFilled(ImVec2(w.x + ca * l, w.y + sa * l), ImVec2(w.x + ca * R * 1.05f - sa * b, w.y + sa * R * 1.05f + ca * b), ImVec2(w.x + ca * R * 1.05f + sa * b, w.y + sa * R * 1.05f - ca * b), on ? (dark ? IM_COL32(196, 128, 255, 255) : j & 1 ? gold : pale) : IM_COL32(74, 72, 90, 200)); }
 d->AddCircleFilled(w, R, spent ? IM_COL32(92, 90, 100, 255) : gold, 32); d->AddCircleFilled(ImVec2(w.x - R * .16f, w.y - R * .18f), R * .70f, spent ? IM_COL32(120, 118, 128, 255) : mh_fade(pale, .60f), 28); d->AddCircleFilled(ImVec2(w.x - R * .24f, w.y - R * .28f), R * .36f, spent ? IM_COL32(140, 138, 148, 255) : mh_fade(IM_COL32(255, 255, 255, 255), .80f), 20);
 { /* the moon: from the upper right, over it when the shadow is whole */
  const float s = other ? 1.f : sh, off = (1.f - s) * R * 2.05f; const ImVec2 m(w.x + off * .52f, w.y - off * .72f);
  if (s > .03f) { const float mr = R * (.62f + .36f * s); d->AddCircleFilled(m, mr * 1.10f, mh_fade(violet, .30f + (high ? .4f * beat : .1f)), 30); d->AddCircleFilled(m, mr, night, 30); mh_arc(d, m, mr * .97f, kPi * .62f, kPi * 1.40f, mh_fade(violet, .95f), .9f * k);
   if (s > .97f) { d->AddCircle(w, R * 1.02f, tamed ? pale : IM_COL32(214, 170, 255, 255), 36, 1.f * k); const float g = -kPi * .25f; const ImVec2 q(w.x + cosf(g) * R * 1.02f, w.y + sinf(g) * R * 1.02f); d->AddCircleFilled(q, (1.5f + .5f * beat) * k, IM_COL32(255, 255, 255, 255), 12); /* the diamond of an eclipse */
    if (dark) for (int e = 0; e < 2; e++) d->AddTriangleFilled(ImVec2(w.x + (e ? 1 : -1) * R * .16f, w.y - R * .02f), ImVec2(w.x + (e ? 1 : -1) * R * .56f, w.y - R * .30f), ImVec2(w.x + (e ? 1 : -1) * R * .50f, w.y + R * .06f), IM_COL32(255, 255, 255, (int)(190 + 60 * beat))); } } } /* two eyes in it */
 if (mayRise || risen) { const ImU32 c = rising ? IM_COL32(255, 255, 255, 255) : risen ? IM_COL32(170, 46, 60, 255) : pale; const float g = risen ? .34f : .10f; mh_arc(d, w, R * 1.90f, kPi * .5f + g, kPi * .92f, c, 1.3f * k); mh_arc(d, w, R * 1.90f, kPi * .08f, kPi * .5f - g, c, 1.3f * k); }
 /* the two bars: the sun over the shadow */
 const float x0 = cx - 21.f * k, x1 = cx + 42.f * k, W = x1 - x0;
 for (int b = 0; b < 2; b++) { const float yb = y + (b ? 18.4f : 10.6f) * k, H = (b ? 3.f : 4.4f) * k, f = b ? (other ? mh_clamp(secs / (costume == 3 ? 40.f : 30.f)) : sh) : sun, m = yb + H * .5f, xf = x0 + W * f; ImVec2 o[6] = { ImVec2(x0 - 2.4f * k, m), ImVec2(x0, yb - .8f * k), ImVec2(x1, yb - .8f * k), ImVec2(x1 + 2.4f * k, m), ImVec2(x1, yb + H + .8f * k), ImVec2(x0, yb + H + .8f * k) };
  d->AddConvexPolyFilled(o, 6, IM_COL32(8, 8, 14, 245));
  if (f > .004f) { const ImU32 c0 = spent ? IM_COL32(70, 68, 78, 255) : b ? IM_COL32(52, 16, 96, 255) : frost ? IM_COL32(20, 84, 150, 255) : tamed ? IM_COL32(140, 20, 24, 255) : IM_COL32(176, 96, 10, 255), c1 = spent ? IM_COL32(130, 128, 138, 255) : b ? (high ? IM_COL32(255, 92, 200, 255) : IM_COL32(178, 104, 255, 255)) : pale;
   d->AddRectFilledMultiColor(ImVec2(x0, yb), ImVec2(xf, yb + H), c0, c1, c1, c0); d->AddRectFilled(ImVec2(x0, yb), ImVec2(xf, yb + H * .38f), IM_COL32(255, 255, 255, 64));
   if (effects && !b && !spent) { const float gx = x0 + W * fmodf(t * .5f, 1.5f), a0 = gx, a1 = gx + 6 * k > xf ? xf : gx + 6 * k; if (a1 > a0) d->AddRectFilledMultiColor(ImVec2(a0, yb), ImVec2(a1, yb + H), IM_COL32(255, 255, 255, 0), IM_COL32(255, 255, 255, 150), IM_COL32(255, 255, 255, 150), IM_COL32(255, 255, 255, 0)); }
   d->AddRectFilled(ImVec2(xf - .8f * k, yb - .3f * k), ImVec2(xf, yb + H + .3f * k), IM_COL32(255, 255, 255, 235)); }
  if (!b) { const float xh = x0 + W * .5f; d->AddTriangleFilled(ImVec2(xh - 1.7f * k, yb - 2.f * k), ImVec2(xh + 1.7f * k, yb - 2.f * k), ImVec2(xh, yb + .8f * k), sun >= .5f ? pale : IM_COL32(120, 116, 130, 255)); d->AddLine(ImVec2(xh, yb), ImVec2(xh, yb + H), IM_COL32(0, 0, 0, 170), .8f * k); } /* half a sun: his form */
  else if (!dark) { const float xh = x0 + W * .7f; d->AddLine(ImVec2(xh, yb - .4f * k), ImVec2(xh, yb + H + .4f * k), IM_COL32(255, 120, 210, 230), .8f * k); }
  d->AddPolyline(o, 6, b ? (high ? IM_COL32(255, 110, 210, (int)(130 + 120 * beat)) : IM_COL32(140, 92, 200, 230)) : full && !spent ? IM_COL32(255, 255, 255, (int)(150 + 100 * beat)) : edge, ImDrawFlags_Closed, .8f * k); }
 if (effects && dt < .55f) { const float u = dt / .55f, v = 1 - u; const ImU32 c = other ? violet : spent ? IM_COL32(170, 168, 180, 255) : pale; d->AddCircle(w, R * (1.7f + 1.5f * u), mh_fade(c, v), 40, (.5f + 2.f * v) * k); for (int j = 0; j < 12; j++) { const float q = j * .5236f + .2f, l = R * (1.8f + 1.3f * u); d->AddLine(ImVec2(w.x + cosf(q) * l, w.y + sinf(q) * l), ImVec2(w.x + cosf(q) * (l + 4 * k * v), w.y + sinf(q) * (l + 4 * k * v)), mh_fade(c, v), 1.1f * k); } }
 { char s[96]; ImU32 col = edge; float z = 6.4f * k; const int soles = a.mechVal * 1000;
  if (spent) { snprintf(s, sizeof(s), es ? "AGOTADO  ·  %d s" : "SPENT  ·  %d s", secs); col = IM_COL32(206, 204, 214, 255); }
  else if (rising) { snprintf(s, sizeof(s), "%s", es ? "¡SE LEVANTA!" : "HE STANDS UP!"); col = IM_COL32(255, 255, 255, 255); }
  else if (other) { snprintf(s, sizeof(s), es ? "EL VACÍO  ·  %d s" : "THE VOID  ·  %d s", secs); col = IM_COL32(214, 164, 255, 255); }
  else if (calm) { snprintf(s, sizeof(s), "%s", es ? "CALMA" : "CALM"); col = IM_COL32(190, 236, 255, 255); }
  else if (high) { snprintf(s, sizeof(s), es ? "¡LA SOMBRA CRECE!  ·  %d%%" : "THE SHADOW GROWS!  ·  %d%%", (int)(sh * 100)); col = IM_COL32(255, 130, 214, (int)(180 + 70 * beat)); }
  else if (full) { snprintf(s, sizeof(s), es ? "¡UN MILLÓN DE SOLES!" : "A MILLION SUNS!"); col = pale; z = (6.8f + (effects && dt < .2f ? 1.6f * (1 - dt / .2f) : 0)) * k; }
  else if (dark) { snprintf(s, sizeof(s), es ? "SOMBRA %d%%  ·  +%d%%" : "SHADOW %d%%  ·  +%d%%", (int)(sh * 100), a.mechPct > 100 ? a.mechPct - 100 : 0); col = IM_COL32(204, 156, 255, 255); }
  else if (!phase && sun >= .5f) { snprintf(s, sizeof(s), es ? "%d.000 SOLES  ·  FORMA LISTA" : "%d,000 SUNS  ·  FORM READY", soles / 1000); }
  else if (phase == 1 && a.mechPct > 100) snprintf(s, sizeof(s), es ? "%d.000 SOLES  ·  +%d%%" : "%d,000 SUNS  ·  +%d%%", soles / 1000, a.mechPct - 100);
  else snprintf(s, sizeof(s), es ? "%d.000 SOLES" : "%d,000 SUNS", soles / 1000);
  mh_text(d, ImVec2(cx + 9.f * k, y + .2f * k), z, col, s, true, 96 * k); }
 { const HudR129 fr = mh_frame(a); if (fr.host == 1) mh_wear_line(d, a, cx + 9.f * k, y + 27.2f * k, k, t); }
 return 26 * k;
}
/* In mh_mech_bar, after the bar: the wheel / the dial left of the bar, or the pulse around it. */
static void mh_mech_bar_wheel_hook(ImDrawList *d, const FpActor &a, float cx, float y, float k, float t, bool effects, int actor) {
 if ((!a.mechWheelPack && !a.mechWheelFill) || a.mechKind == 5) return; /* the wheel option off, or nothing yet */
 WheelView wv = mh_wheel_view_from_actor(a);
 float barW = 58.0f * k, barH = 4.2f * k, r = 7.0f * k;
 if (r < 9.0f) r = 9.0f;
 ImVec2 side(cx - barW * 0.5f - r - 5.0f * k, y + 12.0f * k);
 if (wv.hasWheel) mh_wheel(d, side, r, wv, t, effects, actor, k * 0.6f);
 else if (wv.kind == 6) mh_shaggy_dial(d, side, r, wv, t, effects, actor, k * 0.6f);
 else if (wv.kind == 1 || wv.kind == 3 || wv.kind == 4) mh_mech_pulse(d, ImVec2(cx, y + 10.0f * k + barH * 0.5f), barW, barH, wv, t, effects, actor, k);
}
