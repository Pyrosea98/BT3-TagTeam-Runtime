/* What src/battle/bt2_story.c (BT2's story) needs of the host. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* include/sys/pad.h's gPad is the game's; the pads as last read are the port's own (plat_stub.c). */
extern int Port_PadCross(void);

/* A switch for tests, looked up once: some are asked for with every point of light, and getenv goes through the whole environment. */
#define TEST_SWITCH(name) ({ static const char *sFound; static int sLooked; if (!sLooked) { const char *e_ = getenv(name); sFound = e_ != NULL ? strdup(e_) : NULL; sLooked = 1; } sFound; })

int Port_Bt2Button(void) {
    static int was;
    int now = Port_PadCross(), hit = now && !was;
    was = now;
    return hit;
}

/* The language BT2's story and menu speak: 1 = English. The setting "bt2_voice" (the Audio tab): 0 = as the game's own
   voice option (`game`), 1 = English, 2 = Japanese (the default, round 207). Read at every line, so a change is heard at the next one. */
extern int Port_Setting(const char *name, int def);
int Port_Bt2English(int game) {
    const char *test = TEST_SWITCH("BT2_VOICE");
    int v = test != NULL ? atoi(test) : Port_Setting("bt2_voice", 2);
    return v == 1 ? 1 : v == 2 ? 0 : game != 0;
}

void Port_Bt2Log(const char *what, int a, int b) {
    if (TEST_SWITCH("BT2_STORY_LOG") != NULL) {
        fprintf(stderr, "bt2 story: %s %d, %d\n", what, a, b);
    }
}

/* Round 194: what the player's log must always tell (a scene that ended early, and why). */
void Port_Bt2Say(const char *what, int a, int b) { fprintf(stderr, "bt3: bt2 story: %s %d, %d\n", what, a, b); }
void Port_Bt2SkipHint(void) {
    extern void Port_UiNotice(const char *text);
    Port_UiNotice(Port_Setting("mod_language", 1) == 1 ? "Mantén START para saltar la escena" : "Hold START to skip the scene");
}

/* BT2_ATTACK1 / BT2_ATTACK2=fighter,slot,size,seconds,speed,node,target,hold (testing): another attack for an event's first or
   second one (bt2_story.c kAttack). Returns how many numbers there are. */
unsigned long long Port_Bt2Skip(int which, unsigned long long skip) {
    const char *e = which == 1 ? TEST_SWITCH("BT2_SKIP1") : which == 2 ? TEST_SWITCH("BT2_SKIP2") : which == 3 ? TEST_SWITCH("BT2_SKIP3") : which == 4 ? TEST_SWITCH("BT2_SKIP4") : TEST_SWITCH("BT2_SKIP5");
    return e == NULL ? skip : strtoull(e, NULL, 0);
}
int Port_Bt2Attack(int which, float *v) {
    const char *e = which == 1 ? TEST_SWITCH("BT2_ATTACK1") : which == 2 ? TEST_SWITCH("BT2_ATTACK2") : which == 3 ? TEST_SWITCH("BT2_ATTACK3") : which == 4 ? TEST_SWITCH("BT2_CLASH") : which == 5 ? TEST_SWITCH("BT2_DUST") : TEST_SWITCH("BT2_SMOKE");
    return e == NULL ? 0 : sscanf(e, "%f,%f,%f,%f,%f,%f,%f,%f,%f,%f,%f,%f,%f", &v[0], &v[1], &v[2], &v[3], &v[4], &v[5], &v[6], &v[7], &v[8], &v[9], &v[10], &v[11], &v[12]);
}

/* BT2_STORY_TEST=win|lose (testing): ten seconds into the fight one side is knocked out. */
int Port_Bt2Test(void) {
    const char *e = TEST_SWITCH("BT2_STORY_TEST");
    return e == NULL ? 0 : e[0] == 'w' ? 1 : 2;
}

/* BT2_STORY_FAST=1 (testing): a line of a scene lasts 40 frames, whatever its voice. */
int Port_Bt2Fast(void) { return TEST_SWITCH("BT2_STORY_FAST") != NULL; }

/* A chapter started by BT2_STORY has no save loaded: it is written only where a test keeps its own saves. */
int Port_Bt2MaySave(void) { return getenv("BT2_STORY") == NULL || getenv("BT3_SAVES") != NULL; }

/* BT2_STORY_SKIP=<frames> (testing): START that long into every scene; -1 = never. */
/* testing: BT2_BEAMS=shot:first,second,clash;... instead of bt2_story.c's kBeams */
int Port_Bt2Beams(int cut, float v[3]) {
    static struct { int key; float v[3]; } set[64];
    static int count = -1;
    int i;
    if (count < 0) { /* once */
        const char *e = getenv("BT2_BEAMS");
        int n;
        count = 0;
        while (e != NULL && count < 64 && sscanf(e, "%d@%f,%f,%f%n", &set[count].key, &set[count].v[0], &set[count].v[1], &set[count].v[2], &n) == 4) {
            count++;
            e += n;
            if (*e++ != ';') { break; }
        }
    }
    for (i = 0; i < count; i++) {
        if (cut < 1000 ? set[i].key <= cut : set[i].key == cut) { memcpy(v, set[i].v, sizeof(set[i].v)); }
    }
    return 0;
}
/* Whether file n of BT2's first archive is there: one that a newer version uses is missing until tools/story.py has run again,
   and the game would wait for it for ever. */
int Port_Bt2HasFile(int n) {
    extern FILE *Port_FileOpenHost(const char *rel, char *path, size_t n);
    char rel[64], path[512];
    FILE *f;
    snprintf(rel, sizeof(rel), "pzs3us2/%d.bin", 100000 + n);
    f = Port_FileOpenHost(rel, path, sizeof(path));
    if (f == NULL) { return 0; }
    fseek(f, 0, SEEK_END); /* (BT2 itself left the seven chapters of one saga empty: a script of 192 bytes that does nothing) */
    n = ftell(f) > 192;
    fclose(f);
    return n;
}
/* BT2_STORY_AGAIN=<times>: plays the scene again that often, in the same session. */
int Port_Bt2Again(void) {
    static int left = -1;
    const char *v = getenv("BT2_STORY_AGAIN");
    if (left < 0) { left = v != NULL ? atoi(v) : 0; }
    return left > 0 ? left-- : 0;
}
int Port_Bt2ShotFrom(void) { const char *e = TEST_SWITCH("BT2_SHOT_FROM"); return e != NULL ? atoi(e) : 0; } /* testing: an event begins at this shot */
int Port_Bt2SkipAt(void) { const char *e = TEST_SWITCH("BT2_STORY_SKIP"); return e != NULL ? atoi(e) : -1; }

/* Testing: BT2_TOWER_TEST=1 chooses the tower's first course and a fighter without a controller. */
int Port_Bt2Pick(void) { return TEST_SWITCH("BT2_TOWER_TEST") != NULL; }
/* Testing: BT2_TOWER_AT=<course>,<level>,<battle>[,1 = as if won with an Ultimate Blast] (all from 0). */
int Port_Bt2TowerAt(int *at) {
    const char *e = getenv("BT2_TOWER_AT");
    return e != NULL && sscanf(e, "%d,%d,%d,%d", &at[0], &at[1], &at[2], &at[3]) >= 3;
}

/* What has been cleared in BT2's story and tower: a small file of its own beside the memory cards, so the game's own
   save stays as it is. It starts with a mark and the size (an older file is shorter); anything else is taken as "nothing cleared yet". */
static const char *progress_path(void) {
    static char path[600];
    snprintf(path, sizeof(path), "%s/bt2_progress.bin", getenv("BT3_SAVES") != NULL ? getenv("BT3_SAVES") : "saves");
    return path;
}
void Port_Bt2Load(void *data, int size) {
    int head[2];
    FILE *f = fopen(progress_path(), "rb");
    if (f == NULL) { return; }
    if (fread(head, 1, 8, f) != 8 || head[0] != 0x50325442 || head[1] <= 0 || head[1] > size || fread(data, 1, head[1], f) != (size_t)head[1]) {
        memset(data, 0, size);
    }
    fclose(f);
}
/* Written beside the old file and then put in its place, so a crash never leaves half a file. */
void Port_Bt2Save(const void *data, int size) {
    char part[620];
    int head[2] = {0x50325442, size}, ok;
    FILE *f;
    snprintf(part, sizeof(part), "%s.new", progress_path());
    f = fopen(part, "wb");
    if (f == NULL) { return; }
    ok = fwrite(head, 1, 8, f) == 8 && fwrite(data, 1, size, f) == (size_t)size;
    if (fclose(f) != 0 || !ok) { remove(part); return; }
    remove(progress_path());
    rename(part, progress_path());
}


/* Round 184: what this build does without: the in-between pictures already know a cut by the camera's jump
   (gs_interp), and a scene's files are read when they are asked for. */
void Port_Bt2Cut(void) {}
void Port_Bt2Stand(void) {}
void Port_Bt2Light(void) {}
void Port_Preload(int key) { (void)key; }
void Port_PreloadNote(int key) { (void)key; }
void Port_PreloadLog(void) {}

/* Round 206: the story's text in Spanish: asked for (bt2_text: 0 Spanish, 1 English) and there (tools/bt2/translate.py). */
int Port_Bt2Spanish(int n) {
    extern FILE *Port_FileOpenHost(const char *rel, char *path, size_t size);
    char rel[40], path[512];
    FILE *f;
    if (Port_Setting("bt2_text", 0) != 0) { return 0; }
    snprintf(rel, sizeof(rel), "pzs3us2/%d.bin", 190000 + n);
    f = Port_FileOpenHost(rel, path, sizeof(path));
    if (f != NULL) { fclose(f); }
    return f != NULL;
}

/* The chapters' names, read from the player's own disc (tools/bt2/names.py writes pzs3us2/bt2_chapters.txt, one name a
   line): NULL when they are not there. Kept for good; the settings window asks for them every picture. */
const char *Port_Bt2PartName(int part) {
    extern FILE *Port_FileOpenHost(const char *rel, char *path, size_t n);
    static char names[2][207][64];
    static int counts[2] = { -1, -1 };
    extern int Port_Setting(const char *name, int def);
    int es = Port_Setting("bt2_text", 0) == 0;
    char (*name)[64];
    int count;
again:
    name = names[es];
    count = counts[es];
    if (count < 0) {
        char path[512];
        FILE *f = Port_FileOpenHost(es ? "pzs3us2/bt2_chapters_es.txt" : "pzs3us2/bt2_chapters.txt", path, sizeof(path));
        count = 0;
        while (f != NULL && count < 207 && fgets(name[count], sizeof(name[0]), f) != NULL) {
            name[count][strcspn(name[count], "\r\n")] = 0;
            count++;
        }
        if (f != NULL) { fclose(f); }
        counts[es] = count;
    }
    if (es && count == 0) { es = 0; goto again; } /* no translation: the disc's own */
    return part >= 0 && part < count ? name[part] : NULL;
}
