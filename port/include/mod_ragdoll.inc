/*
 * Physical hit reactions ("Euphoria" style), DRAWING ONLY. Included at the end of src/battle/bobj_a.c.
 *
 * Every bone of a fighter follows the animation's pose through a damped spring (a "muscle"). A hit pushes the
 * bones away from the attacker (the torso, the head and the arms the most); the springs bring the pose back. A heavy
 * hit loosens the muscles for a moment, and a KO for a few seconds, so the body flops.
 *
 * Nothing of the game changes: BtlObjDraw_Draw (src/sys/gfxm_d_b.c) calls Port_RagdollFrame, then
 * Port_RagdollApply for each object, draws, and Port_RagdollRestore puts every node's world matrix back. The game's
 * own logic (hit spheres, where blasts start, the camera) only ever sees the animation's pose, so online play,
 * replays and the CPU are untouched. Hits are found by watching each fighter's health from frame to frame.
 * Setting ragdoll_fx (default off; F1 > Video > Effects).
 */
#define RD_ACTORS 16
#define RD_NODES 128
typedef struct RdActor {
    float th[RD_NODES][3], om[RD_NODES][3]; /* offset rotation (axis * angle, parent space) and its velocity */
    float pos[3];                            /* the root's world position last frame */
    float push;                              /* a hit waiting for the next Apply (strength) */
    float axis[3];                           /* world axis of the last hit (tips the body away from the attacker) */
    float dir[3], pct, peak, away, toward;   /* the log of the last hit (bt3: ragdoll ...) */
    int logFrames, hits;
    int health, healthOk, limp, heavy, objA, objB, live, seed, busy;
} RdActor;
static RdActor sRd[RD_ACTORS];
static struct { BobjObj *o; int count; u8 id[RD_NODES]; Mtx44 m[RD_NODES]; } sRdSave[RD_ACTORS];
static int sRdSaves, sRdOn = -1;

extern int Port_Setting(const char *name, int def);
extern int Port_ActiveRagdollsOn(void); /* round 131: the full simulation takes the place of this one */
extern int Port_RagdollFighter(int i, int *objA, int *objB, int *health, int *healthMax);

extern float sqrtf(float), sinf(float), cosf(float);
#include <stdio.h>
#define memcmp __builtin_memcmp
#define memset __builtin_memset
static float rd_len(const float *v) { return sqrtf(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]); }
/* 3x3 inverse of the rotation / scale rows of m (row-vector convention: world = local * m) */
static int rd_inv3(float out[3][3], const Mtx44 *m) {
    const float (*a)[4] = (const float (*)[4])m->m;
    float d = a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1]) - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0]) +
              a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0]);
    if (d > -1e-12f && d < 1e-12f) return 0;
    d = 1.0f / d;
    out[0][0] = (a[1][1] * a[2][2] - a[1][2] * a[2][1]) * d;
    out[0][1] = (a[0][2] * a[2][1] - a[0][1] * a[2][2]) * d;
    out[0][2] = (a[0][1] * a[1][2] - a[0][2] * a[1][1]) * d;
    out[1][0] = (a[1][2] * a[2][0] - a[1][0] * a[2][2]) * d;
    out[1][1] = (a[0][0] * a[2][2] - a[0][2] * a[2][0]) * d;
    out[1][2] = (a[0][2] * a[1][0] - a[0][0] * a[1][2]) * d;
    out[2][0] = (a[1][0] * a[2][1] - a[1][1] * a[2][0]) * d;
    out[2][1] = (a[0][1] * a[2][0] - a[0][0] * a[2][1]) * d;
    out[2][2] = (a[0][0] * a[1][1] - a[0][1] * a[1][0]) * d;
    return 1;
}
/* out = a * b (4x4, row vectors) */
static void rd_mul(Mtx44 *out, const Mtx44 *a, const Mtx44 *b) {
    Mtx44 r;
    int i, j;
    for (i = 0; i < 4; i++)
        for (j = 0; j < 4; j++)
            r.m[i][j] = a->m[i][0] * b->m[0][j] + a->m[i][1] * b->m[1][j] + a->m[i][2] * b->m[2][j] + a->m[i][3] * b->m[3][j];
    *out = r;
}
/* the local matrix: world * inverse(parent) */
static int rd_local(Mtx44 *local, const Mtx44 *world, const Mtx44 *parent) {
    float inv[3][3];
    Mtx44 pi;
    int i, j;
    if (!rd_inv3(inv, parent)) return 0;
    memset(&pi, 0, sizeof(pi));
    for (i = 0; i < 3; i++) for (j = 0; j < 3; j++) pi.m[i][j] = inv[i][j];
    for (j = 0; j < 3; j++) pi.m[3][j] = -(parent->m[3][0] * inv[0][j] + parent->m[3][1] * inv[1][j] + parent->m[3][2] * inv[2][j]);
    pi.m[3][3] = 1.0f;
    rd_mul(local, world, &pi);
    return 1;
}
/* rows 0..2 of m times the rotation by the vector th (axis * angle), in the row-vector form */
static void rd_rotate_rows(Mtx44 *m, const float *th) {
    float a = rd_len(th), x, y, z, c, s, t, R[3][3], r[3];
    int i, j;
    if (a < 1e-5f) return;
    x = th[0] / a; y = th[1] / a; z = th[2] / a;
    c = cosf(a); s = sinf(a); t = 1.0f - c;
    /* the column form's transpose: v * R turns v by +a about the axis */
    R[0][0] = t * x * x + c;     R[1][0] = t * x * y - s * z; R[2][0] = t * x * z + s * y;
    R[0][1] = t * x * y + s * z; R[1][1] = t * y * y + c;     R[2][1] = t * y * z - s * x;
    R[0][2] = t * x * z - s * y; R[1][2] = t * y * z + s * x; R[2][2] = t * z * z + c;
    for (i = 0; i < 3; i++) {
        for (j = 0; j < 3; j++) r[j] = m->m[i][0] * R[0][j] + m->m[i][1] * R[1][j] + m->m[i][2] * R[2][j];
        m->m[i][0] = r[0]; m->m[i][1] = r[1]; m->m[i][2] = r[2];
    }
}
static float rd_noise(int seed, int node, int k) {
    unsigned h = (unsigned)seed * 0x9E3779B1u ^ (unsigned)node * 0x85EBCA6Bu ^ (unsigned)k * 0xC2B2AE35u;
    h ^= h >> 15; h *= 0x2C1B3C6Du; h ^= h >> 12;
    return (float)(h & 0xFFFF) / 65535.0f; /* 0..1 */
}

/* Once a frame, before the objects are drawn: which object is which fighter, and who was hit. */
void Port_RagdollFrame(void) {
    int i;
    static int tick;
    if (sRdOn < 0 || tick++ % 120 == 0) sRdOn = Port_Setting("ragdoll_fx", 0) != 0; /* (a change in F1 shows within 2 s) */
    sRdSaves = 0;
    if (!(sRdOn & 1) || Port_ActiveRagdollsOn()) return;
    for (i = 0; i < RD_ACTORS; i++) {
        RdActor *r = &sRd[i];
        int h, hm, a, b;
        int f = Port_RagdollFighter(i, &a, &b, &h, &hm);
        if (!f) {
            if (r->live) memset(r, 0, sizeof(*r));
            r->objA = r->objB = -1;
            continue;
        }
        if (!r->live || r->objA != a) { /* a new fighter in this slot (a member swap): start calm */
            memset(r, 0, sizeof(*r));
            r->live = 1;
            r->health = h;
        }
        r->objA = a; r->objB = b;
        r->busy = f == 2; /* doing an attack of its own (a super): its animation is left alone */
        if (r->busy) { memset(r->th, 0, sizeof(r->th)); memset(r->om, 0, sizeof(r->om)); r->push = 0.0f; }
        if (h < r->health && hm > 0) {
            float pct = (float)(r->health - h) * 100.0f / (float)hm;
            if (pct >= 0.4f) {
                r->pct = pct;
                float s = 0.25f + pct * 0.09f;
                r->push = s > 1.4f ? 1.4f : s;
                r->seed++;
                if (pct >= 7.0f) r->heavy = 50;
            }
            if (h <= 0 && r->health > 0) { r->limp = 240; r->push = 1.8f; fprintf(stderr, "bt3: ragdoll actor%d KO: limp for 4 s\n", i); }
        } else if (h > 0 && r->health <= 0) {
            r->limp = 0; /* back up (a revival, a story scene) */
        }
        r->health = h;
    }
}

/* Before an object is drawn: its pose with the bones' offsets (saved first, Port_RagdollRestore puts it back). */
void Port_RagdollApply(BobjObj *o) {
    static Mtx44 world[RD_NODES], orig[RD_NODES], par[RD_NODES];
    static int parent[RD_NODES], depth[RD_NODES], ids[RD_NODES];
    BobjBone *bone;
    RdActor *r = NULL;
    int i, n = 0, a, id, k, head = -1;
    float up[3] = {0.0f, 1.0f, 0.0f}, dir[3] = {0.0f, 0.0f, 0.0f}, me[3], axis[3], kSpring, damp, lim;
    const float dt = 1.0f / 60.0f;

    if (!(sRdOn & 1) || Port_ActiveRagdollsOn() || !o || o->type != 0 || !o->mdl.nodes || sRdSaves >= RD_ACTORS) return;
    id = ((s32 *)o)[4];
    for (a = 0; a < RD_ACTORS; a++) if (sRd[a].live && (sRd[a].objA == id || sRd[a].objB == id)) { r = &sRd[a]; break; }
    if (!r || r->busy) return;
    /* the nodes in the model's order, each with its parent (the node whose matrix is its "parent" matrix) */
    bone = o->mdl.nodes;
    while (n < RD_NODES) {
        BobjPart *p = (BobjPart *)BtlObj_GetNode((void *)o, bone->id);
        if (p && bone->id < RD_NODES) {
            ids[n] = bone->id;
            orig[n] = p->mtx;
            par[n] = p->parent;
            parent[n] = -1;
            for (k = n - 1; k >= 0; k--) if (!memcmp(&orig[k], &p->parent, sizeof(Mtx44))) { parent[n] = k; break; }
            depth[n] = parent[n] >= 0 ? depth[parent[n]] + 1 : 0;
            if (bone->id == 0x33) head = n;
            n++;
        }
        if (bone->last) break;
        bone = (BobjBone *)((u8 *)bone + bone->next);
    }
    if (n < 2) return;
    me[0] = orig[0].m[3][0]; me[1] = orig[0].m[3][1]; me[2] = orig[0].m[3][2];
    if (head > 0) { /* "up": root to head */
        float d[3] = {orig[head].m[3][0] - me[0], orig[head].m[3][1] - me[1], orig[head].m[3][2] - me[2]}, l = rd_len(d);
        if (l > 1e-3f) { up[0] = d[0] / l; up[1] = d[1] / l; up[2] = d[2] / l; }
    }
    if (r->push > 0.0f) { /* away from the nearest other fighter */
        float best = 1e30f;
        for (k = 0; k < RD_ACTORS; k++) {
            float d[3], l;
            if (&sRd[k] == r || !sRd[k].live) continue;
            d[0] = me[0] - sRd[k].pos[0]; d[1] = me[1] - sRd[k].pos[1]; d[2] = me[2] - sRd[k].pos[2];
            l = rd_len(d);
            if (l > 1e-3f && l < best) { best = l; dir[0] = d[0]; dir[1] = d[1]; dir[2] = d[2]; }
        }
        /* only its part across "up" */
        { float u = dir[0] * up[0] + dir[1] * up[1] + dir[2] * up[2], l;
          dir[0] -= u * up[0]; dir[1] -= u * up[1]; dir[2] -= u * up[2];
          l = rd_len(dir);
          if (l < 1e-3f) { dir[0] = up[1]; dir[1] = -up[0]; dir[2] = 0.0f; l = rd_len(dir); if (l < 1e-3f) { dir[0] = 1.0f; l = 1.0f; } }
          dir[0] /= l; dir[1] /= l; dir[2] /= l; }
        /* the axis that tips "up" towards dir: up x dir */
        r->dir[0] = dir[0]; r->dir[1] = dir[1]; r->dir[2] = dir[2];
        r->logFrames = 30; r->peak = r->away = r->toward = 0.0f; r->hits++;
        r->axis[0] = up[1] * dir[2] - up[2] * dir[1];
        r->axis[1] = up[2] * dir[0] - up[0] * dir[2];
        r->axis[2] = up[0] * dir[1] - up[1] * dir[0];
    }
    axis[0] = r->axis[0]; axis[1] = r->axis[1]; axis[2] = r->axis[2];
    r->pos[0] = me[0]; r->pos[1] = me[1]; r->pos[2] = me[2];
    kSpring = r->limp ? 9.0f : r->heavy ? 40.0f : 140.0f;
    damp = r->limp ? 4.5f : r->heavy ? 11.0f : 20.0f; /* near critical: no jelly wobble */
    lim = r->limp ? 0.25f : r->heavy ? 0.15f : 0.08f;
    /* the springs, and the hit */
    for (i = 1; i < n; i++) {
        float *th = r->th[ids[i]], *om = r->om[ids[i]], w, inv[3][3], ap[3], l;
        int d = depth[i];
        w = d <= 1 ? 0.3f : d <= 4 ? 0.6f : 0.0f; /* the bends add up along a chain: hands and fingers none */
        if (w == 0.0f) { th[0] = th[1] = th[2] = om[0] = om[1] = om[2] = 0.0f; continue; }
        if (r->push > 0.0f && rd_inv3(inv, &par[i])) {
            float j = 0.7f + 0.6f * rd_noise(r->seed, ids[i], 0), sp = 2.2f * r->push * w * j;
            for (k = 0; k < 3; k++) ap[k] = axis[0] * inv[0][k] + axis[1] * inv[1][k] + axis[2] * inv[2][k];
            l = rd_len(ap);
            if (l > 1e-6f) for (k = 0; k < 3; k++) om[k] += ap[k] / l * sp;
            /* limbs swing a little their own way too */
            if (d > 4) for (k = 0; k < 3; k++) om[k] += (rd_noise(r->seed, ids[i], k + 1) - 0.5f) * 0.8f * r->push;
        }
        if (r->limp && rd_inv3(inv, &par[i])) { /* KO: the body keeps sagging the way it was hit */
            for (k = 0; k < 3; k++) ap[k] = axis[0] * inv[0][k] + axis[1] * inv[1][k] + axis[2] * inv[2][k];
            l = rd_len(ap);
            if (l > 1e-6f) for (k = 0; k < 3; k++) om[k] += ap[k] / l * 2.0f * w * dt * (r->limp / 240.0f);
        }
        for (k = 0; k < 3; k++) {
            om[k] += (-kSpring * th[k] - damp * om[k]) * dt;
            th[k] += om[k] * dt;
        }
        l = rd_len(th);
        if (l > lim) { for (k = 0; k < 3; k++) { th[k] *= lim / l; om[k] *= 0.5f; } }
    }
    r->push = 0.0f;
    if (r->limp > 0) r->limp--;
    if (r->heavy > 0) r->heavy--;
    /* anything to show? */
    for (i = 1, k = 0; i < n && !k; i++) if (rd_len(r->th[ids[i]]) > 0.004f) k = 1;
    if (!k) return;
    /* save, then the pose again with the offsets: world = (local with its offset) * the parent's new world */
    sRdSave[sRdSaves].o = o;
    sRdSave[sRdSaves].count = n;
    for (i = 0; i < n; i++) { sRdSave[sRdSaves].id[i] = (u8)ids[i]; sRdSave[sRdSaves].m[i] = orig[i]; }
    sRdSaves++;
    for (i = 0; i < n; i++) {
        Mtx44 local;
        const Mtx44 *pw = parent[i] >= 0 ? &world[parent[i]] : &par[i];
        if (!rd_local(&local, &orig[i], &par[i])) { world[i] = orig[i]; continue; } /* (a collapsed node) */
        if (i > 0) rd_rotate_rows(&local, r->th[ids[i]]);
        rd_mul(&world[i], &local, pw);
    }
    for (i = 0; i < n; i++) ((BobjPart *)BtlObj_GetNode((void *)o, ids[i]))->mtx = world[i];
    if (r->logFrames > 0) { /* over 30 frames after a hit: how far the head went, and which way */
        int hd = head > 0 ? head : n - 1;
        float d[3] = {world[hd].m[3][0] - orig[hd].m[3][0], world[hd].m[3][1] - orig[hd].m[3][1], world[hd].m[3][2] - orig[hd].m[3][2]};
        float along = d[0] * r->dir[0] + d[1] * r->dir[1] + d[2] * r->dir[2], ang = 0.0f;
        for (i = 1; i < n; i++) { float l = rd_len(r->th[ids[i]]); if (l > ang) ang = l; }
        if (along > r->away) r->away = along;
        if (-along > r->toward) r->toward = -along;
        if (ang > r->peak) r->peak = ang;
        if (--r->logFrames == 0)
            fprintf(stderr, "bt3: ragdoll actor%d hit#%d %.1f%% hp%s%s: max bend %.0f deg, head moved away %.3f / toward %.3f -> %s\n",
                    a, r->hits, r->pct, r->limp ? " KO" : "", r->heavy ? " heavy" : "", r->peak * 57.3f, r->away, r->toward,
                    r->away >= r->toward ? "OK (away from the attacker)" : "CHECK (toward the attacker)");
    }
}

/* After the objects are drawn: the animation's pose back, for everything else the frame does. */
void Port_RagdollRestore(void) {
    int s, i;
    for (s = 0; s < sRdSaves; s++)
        for (i = 0; i < sRdSave[s].count; i++) {
            BobjPart *p = (BobjPart *)BtlObj_GetNode((void *)sRdSave[s].o, sRdSave[s].id[i]);
            if (p) p->mtx = sRdSave[s].m[i];
        }
    sRdSaves = 0;
}
