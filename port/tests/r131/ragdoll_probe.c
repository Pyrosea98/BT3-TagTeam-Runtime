/* Round 131: a console program (Windows) that drives port/physics' library as the game does: ten standing fighters, blows,
   launches, a low one, and broken numbers. Checks that every bone stays finite and near its fighter, and the time a step takes. */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>
#include "../../physics/game/iface.h"
static LabState S;
/* id, parent id, offset from the parent (left, down, back), standing */
static const struct { int id, up; float x, y, z; } B[] = {
    {0,-1,0,0,0},{1,0,0,0,0},{2,1,0,0,0},{3,2,0,-9.6f,0},{8,3,.9f,0,0},{9,8,.3f,.3f,0},{10,9,0,4.4f,0},{11,10,0,4.4f,0},{12,3,-.9f,0,0},{13,12,-.3f,.3f,0},{14,13,0,4.4f,0},{15,14,0,4.4f,0},
    {16,3,0,-1.4f,0},{17,16,0,-2.f,0},{18,17,.7f,-2.2f,0},{19,18,1.4f,0,0},{20,19,2.8f,0,0},{21,20,2.6f,0,0},{32,17,-.7f,-2.2f,0},{33,32,-1.4f,0,0},{34,33,-2.8f,0,0},{35,34,-2.6f,0,0},{46,17,0,-2.8f,0},{47,46,0,-1.f,0} };
#define NB (int)(sizeof B / sizeof *B)
static void stand(int i, float x, float z, float yaw) {
    LabActor *a = &S.a[i]; int j, k; float c = cosf(yaw), s = sinf(yaw);
    a->id = i; a->number = NB; a->valid = 1; a->scale = 1; a->p[0] = x; a->p[1] = 0; a->p[2] = z; a->p[3] = 1; a->rot[1] = yaw;
    memcpy(a->ground, a->p, 16); a->normal[1] = -1; memset(&a->model, 0, 64); a->model.m[0][0] = c; a->model.m[0][2] = -s; a->model.m[1][1] = 1; a->model.m[2][0] = s; a->model.m[2][2] = c; a->model.m[3][0] = x; a->model.m[3][2] = z; a->model.m[3][3] = 1;
    for (j = 0; j < NB; j++) { LabJoint *b = &a->joint[j]; float *o, *p; b->id = B[j].id; b->parent = -1; for (k = 0; k < j; k++) if (B[k].id == B[j].up) b->parent = k;
        b->offset[0] = B[j].x; b->offset[1] = B[j].y; b->offset[2] = B[j].z; b->offset[3] = 1; o = b->bind; for (k = 0; k < 3; k++) o[k] = b->offset[k] + (b->parent >= 0 ? a->joint[b->parent].bind[k] : 0); o[3] = 1;
        b->world = a->model; p = b->world.m[3]; p[0] = x + o[0] * c + o[2] * s; p[1] = o[1]; p[2] = z - o[0] * s + o[2] * c; }
}
int main(int argc, char **argv) {
    char path[MAX_PATH]; HMODULE dep, lib; RagdollStepFn step; LARGE_INTEGER f, t0, t1; int t, i, j, k, moved = 0, bad = 0, far_ = 0, tips = 0, applied = 0, rejected = 0, n = argc > 2 ? atoi(argv[2]) : 10; double worst = 0, sum = 0; int steps = 0;
    snprintf(path, sizeof path, "%s\\mujoco.dll", argv[1]); dep = LoadLibraryA(path); snprintf(path, sizeof path, "%s\\ImpactPhysics.dll", argv[1]); lib = LoadLibraryA(path);
    if (!dep || !lib || !(step = (RagdollStepFn)(void *)GetProcAddress(lib, "ActiveRagdollStep"))) { printf("FAIL library %lu\n", GetLastError()); return 1; }
    QueryPerformanceFrequency(&f); S.version = LAB_VERSION; S.count = n;
    for (t = 1; t <= 1500; t++) { double ms; S.tick = t;
        for (i = 0; i < n; i++) { LabActor *a = &S.a[i]; int hurt = t % 90, victim = i & 1, hp = 40000 - (t / 90) * 1500; stand(i, (i / 2) * 200.f + (victim ? 14 : 0), 0, victim ? -1.5708f : 1.5708f);
            a->maxHp = 40000; a->hp = victim ? (hp < 6000 ? 6000 : hp) : 40000; a->opponent = i ^ 1; if (a->opponent >= n) a->opponent = 0; a->act = victim && hurt < 45 && t > 90 ? (hurt < 25 ? 0xD5 : 0xDB) : 11; a->next = -1; a->anim = a->act; a->clock = (float)hurt; a->react = victim && t > 90 && hurt < 45 ? 10 : 1; a->enemy = i ^ 1; a->node = -1; a->flags = LAB_FLOOR | (a->hp < 12000 ? LAB_EXHAUSTED : 0);
            a->v[0] = victim && hurt < 25 && t > 90 ? 6.f : 0; if (victim && t > 90 && hurt < 25) { a->p[1] = -(hurt * (25 - hurt)) * .15f; a->flags &= ~LAB_FLOOR; }
            a->hit[0] = a->p[0]; a->hit[1] = -13; a->hit[3] = 1; a->direction = 1.5708f; a->launch = 6; a->apply = a->motion = a->tip = a->status = a->impulse = 0; memset(a->carry, 0, 16); a->rescue = 0;
            if (t > 1300 && i == 1) { a->v[0] = NAN; if (t > 1400) a->joint[5].world.m[3][0] = INFINITY; } }
        QueryPerformanceCounter(&t0); if (!step(&S, sizeof S)) { printf("FAIL step %d\n", t); return 1; } QueryPerformanceCounter(&t1);
        ms = (double)(t1.QuadPart - t0.QuadPart) * 1000 / (double)f.QuadPart; if (t > 120) { sum += ms; steps++; if (ms > worst) worst = ms; }
        for (i = 0; i < n; i++) { LabActor *a = &S.a[i]; if (a->status < 0) rejected++; if (!a->apply) continue; applied++; if (a->motion) moved++; if (a->tip) tips++; for (j = 0; j < a->number; j++) for (k = 0; k < 3; k++) { float v = a->joint[j].world.m[3][k]; if (!isfinite(v)) bad++; else if (fabsf(v - a->p[k]) > 120) far_++; } } }
    printf("%d fighters, 1500 ticks: applied %d, moving %d, tips %d, rejected %d, not finite %d, far %d; %.2f ms a tick, worst %.2f\n", n, applied, moved, tips, rejected, bad, far_, sum / steps, worst);
    puts(!bad && !far_ && moved ? "PASS 131P" : "FAIL 131P"); return bad || far_ || !moved;
}
