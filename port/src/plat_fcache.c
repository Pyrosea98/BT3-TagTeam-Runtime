/*
 * The host's open files behind the game's file handles (plat_file.c).
 *
 * A handle the game holds says only which file it is and where its read position is: things that can be saved and
 * restored with the game's state. The operating system's file objects are kept here, outside that state, found by
 * the file's relative path and opened when first needed; a read always says where in the file it reads. So a frame
 * that is run again after a restore (online play rewinds and replays frames) opens and reads the same files and
 * gets the same data, and nothing is opened or closed twice. A few dozen files stay open; the one unused longest
 * is closed when another is needed.
 * (Its variables must NOT be part of the saved state: port/tools/make_state.py leaves this file out.)
 */
#include <errno.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
extern void Port_StateTouch(void *p, unsigned long n); /* gs/state.c */

extern const char *Port_FileRoot(void); /* plat_file.c: BT3_DATA or "gamedata" */

enum { SLOTS = 256 };
static struct { char rel[128]; FILE *fp; long size; unsigned long used; } sSlot[SLOTS];
static unsigned long sClock;
static volatile int sLock;

static pthread_once_t sMapProfileOnce = PTHREAD_ONCE_INIT;
static const char *sMapProfileRoot;
static const char *sMapProfile;

static void map_profile_init(void) {
    extern int Port_Setting(const char *, int);
    static const char *profiles[] = {"base", "1x", "2x", "4x"};
    const char *root = getenv("BT3_MAP_PROFILES");
    if (root != NULL && *root != '\0') {
        int selected = Port_Setting("map_scale_profile", 0);
        sMapProfileRoot = root;
        if (selected < 0 || selected >= (int)(sizeof(profiles) / sizeof(profiles[0]))) selected = 0;
        sMapProfile = profiles[selected];
    }
}

int Port_MapProfilesAvailable(void) {
    pthread_once(&sMapProfileOnce, map_profile_init);
    return sMapProfileRoot != NULL;
}

const char *Port_MapProfileActive(void) {
    Port_MapProfilesAvailable();
    return sMapProfile;
}

static FILE *map_profile_open(const char *rel, const char *stage, char *path, size_t n) {
    const char *leaf;
    int id, length = 0, written;

    if (!Port_MapProfilesAvailable() || sMapProfile == NULL) return NULL;
    if (stage != NULL) {
        if (strcmp(sMapProfile, "base") == 0) return NULL;
        leaf = strrchr(stage, '/');
        leaf = leaf == NULL ? stage : leaf + 1;
        const char *backslash = strrchr(leaf, '\\');
        if (backslash != NULL) leaf = backslash + 1;
        written = snprintf(path, n, "%s/%s/stages/%s", sMapProfileRoot, sMapProfile, leaf);
    } else {
        if (strncmp(rel, "pak3us1/", 8) != 0 && strncmp(rel, "pzs3us1/", 8) != 0) return NULL;
        leaf = rel + 8;
        if (strlen(leaf) != 9 || sscanf(leaf, "%5d.bin%n", &id, &length) != 1 || length != 9) return NULL;
        if (!((id >= 1141 && id <= 1175) || (id >= 1180 && id <= 1182) ||
              (id >= 1203 && id <= 1237) || (id >= 1242 && id <= 1244))) return NULL;
        written = snprintf(path, n, "%s/%s/mods/pak3us1/%s", sMapProfileRoot, sMapProfile, leaf);
    }
    return written >= 0 && (size_t)written < n ? fopen(path, "rb") : NULL;
}

/* Opens the host file the game gets for `rel` (its path under the data root) and says which it is: a stage or a
   song added from outside the disc (the stage / song list names the file), else the file under mods/, else the
   original. NULL if there is none; `path` then holds the last place looked at. This is the ONE place that
   decides which file is loaded: the gameplay fingerprint (plat_fprint.c) hashes what this opens. */
FILE *Port_FileOpenHost(const char *rel, char *path, size_t n) {
    extern int PortStages_Alias(const char *rel, char *out, unsigned n); /* plat_stages.c */
    extern int PortSongs_Alias(const char *rel, char *out, unsigned n);  /* plat_songs.c: the same for a song */
    char target[256];
    int external_stage = PortStages_Alias(rel, target, (unsigned)sizeof(target));
    FILE *fp = map_profile_open(rel, external_stage ? target : NULL, path, n);
    if (fp != NULL) return fp;
    /* Round 119: "Auras brillantes" (Kinnikuchu's Auras Flashy): 1 = halfway (00002_soft), 2 = the mod as it is.
       Only the aura textures and colours (reside): not in the gameplay fingerprint, read when the game loads it. */
    if (strcmp(rel, "pzs3us1/00002.bin") == 0) {
        extern int Port_Setting(const char *name, int def);
        int ab = Port_Setting("auras_bright", 0);
        if (ab == 1 || ab == 2) {
            snprintf(path, n, "%s/mods/aura-bright/00002_%s_r135.bin", Port_FileRoot(), ab == 2 ? "full" : "soft");
            fp = fopen(path, "rb");
            if (fp != NULL) return fp;
        }
    }

    /* a stage added from outside the disc: the game asks for a file id past the disc's own, and the file is
       the one the stage list names (plat_stages.c), under the data folder */
    if (external_stage || PortSongs_Alias(rel, target, (unsigned)sizeof(target))) {
        snprintf(path, n, "%s", target); /* as it is (the stages / songs folder), or in the data */
        fp = fopen(path, "rb");
        if (fp == NULL) {
            snprintf(path, n, "%s/%s", Port_FileRoot(), target);
            fp = fopen(path, "rb");
        }
    }
    if (fp == NULL && strncmp(rel, "pak3us2/1", 9) == 0 && strlen(rel) == 18) {
        /* round 184: a file of BT2's story (100000 and on), under the name of the disc's own folder on Beta8 data too */
        snprintf(path, n, "%s/mods/pzs3us2/%s", Port_FileRoot(), rel + 8);
        fp = fopen(path, "rb");
    }
    if (fp == NULL) { /* a file under mods/ wins over the original */
        snprintf(path, n, "%s/mods/%s", Port_FileRoot(), rel);
        fp = fopen(path, "rb");
    }
    if (fp == NULL) {
        snprintf(path, n, "%s/%s", Port_FileRoot(), rel);
        fp = fopen(path, "rb");
    }
    if (fp == NULL && strncmp(rel, "pak3us4/", 8) == 0) {
        snprintf(path, n, "%s/dlc/%s", Port_FileRoot(), rel + 8);
        fp = fopen(path, "rb");
    }
    if (fp == NULL && strncmp(rel, "dlc/", 4) == 0) {
        snprintf(path, n, "%s/pak3us4/%s", Port_FileRoot(), rel + 4);
        fp = fopen(path, "rb");
    }
    return fp;
}

/* Round 195 (Pyrosea98's nightly of 31-12-2026). With sLock held: only this cache owns these streams, the game keeps the
   name and the position, and a file closed here is opened again at its next read. */
static int discard_idle_files(unsigned long recent) {
    int i, closed = 0;
    for (i = 0; i < SLOTS; i++) {
        if (sSlot[i].fp == NULL || sClock - sSlot[i].used < recent) { continue; }
        fclose(sSlot[i].fp);
        sSlot[i].fp = NULL;
        closed++;
    }
    return closed;
}
/* A battle is over: all but the 32 reads of last. */
void Port_FileCacheBattleEnd(void) {
    int closed;
    while (__sync_lock_test_and_set(&sLock, 1)) {
    }
    closed = discard_idle_files(32);
    __sync_lock_release(&sLock);
    if (getenv("BT3_HEAPCHK") != NULL) { fprintf(stderr, "bt3: file cache: %d closed after the battle\n", closed); }
}

static int slot_of(const char *rel) {
    char path[512];
    int i, old = 0;
    FILE *fp;

    for (i = 0; i < SLOTS; i++) {
        if (sSlot[i].fp != NULL && strcmp(sSlot[i].rel, rel) == 0) {
            sSlot[i].used = ++sClock;
            return i;
        }
    }
    fp = Port_FileOpenHost(rel, path, sizeof(path));
    if (fp == NULL && errno == EMFILE && discard_idle_files(0)) { /* too many open at once */
        fp = Port_FileOpenHost(rel, path, sizeof(path));
    }
    if (fp == NULL) {
        fprintf(stderr, "bt3: file not found: %s\n", path);
        return -1;
    }
    for (i = 0; i < SLOTS; i++) {
        if (sSlot[i].fp == NULL) {
            old = i;
            break;
        }
        if (sSlot[i].used < sSlot[old].used) {
            old = i;
        }
    }
    if (sSlot[old].fp != NULL) {
        fclose(sSlot[old].fp);
    }
    snprintf(sSlot[old].rel, sizeof(sSlot[old].rel), "%s", rel);
    sSlot[old].fp = fp;
    fseek(fp, 0, SEEK_END);
    sSlot[old].size = ftell(fp);
    {
        extern int Port_StageFits(const char *rel, long size); /* plat_stages.c */
        extern int Port_StageBufSize(void);
        if (!Port_StageFits(rel, sSlot[old].size)) {
            fprintf(stderr, "bt3: the stage file %s is %ld bytes; the game has room for %d. It cannot be loaded.\n", path, sSlot[old].size,
                    Port_StageBufSize());
            exit(2);
        }
    }
    sSlot[old].used = ++sClock;
    return old;
}

/* The file's size in bytes, or -1 if there is no such file. */
long Port_FileSize(const char *rel) {
    long size;
    int i;
    while (__sync_lock_test_and_set(&sLock, 1)) {
    }
    i = slot_of(rel);
    size = i < 0 ? -1 : sSlot[i].size;
    __sync_lock_release(&sLock);
    return size;
}

/* Reads `bytes` bytes at `offset`; returns how many there were. */
size_t Port_FileReadAt(const char *rel, long offset, void *buf, size_t bytes) {
    size_t got = 0;
    int i;
    while (__sync_lock_test_and_set(&sLock, 1)) {
    }
    i = slot_of(rel);
    if (i >= 0 && fseek(sSlot[i].fp, offset, SEEK_SET) == 0) {
        Port_StateTouch(buf, bytes); /* (gs/state.c: file data straight into watched memory) */
        got = fread(buf, 1, bytes, sSlot[i].fp);
    }
    __sync_lock_release(&sLock);
    return got;
}
