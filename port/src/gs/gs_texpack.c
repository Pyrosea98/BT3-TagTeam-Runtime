/*
 * Texture packs: replacement textures in the naming of PCSX2's texture replacement, so packs made for the game
 * under that emulator work as they are.
 *
 * A file is named <texture hash>-<palette hash>-<bits>.dds (or .png) (two parts, without the palette hash, for a texture
 * without a palette), the hashes in hexadecimal without leading zeros:
 *   texture hash   XXH3 (64 bits) over the texture's raw 256-byte blocks of GS memory, block after block in
 *                  row-major block order over the texture's rectangle: the data as it lies in GS memory
 *   palette hash   XXH3 over the palette's 32-bit entries in index order, from the lowest to the highest index
 *                  the texture uses (some files: over the whole palette; both are looked up)
 *   bits           PSM | log2(width) << 6 | log2(height) << 10 | TCC << 14
 * Found by matching a pack against the textures the game uploads (docs/port/README.md). The files are looked for
 * at any depth below the folder `textures` next to the program (or the one BT3_TEXTURES names). A pack's alpha
 * is the GS's own (0x80 = opaque), like the textures it replaces.
 *
 * Read: DDS with DXT1 / DXT3 / DXT5 data or plain 32-bit pixels, with its smaller copies (mip levels), and PNG
 * (the smaller copies are made here). Where a name exists as both, the first one found is used.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <SDL3/SDL.h>
#ifdef _WIN32
#include <windows.h>
#endif
#define XXH_INLINE_ALL
#include "../../third_party/xxhash/xxhash.h"
#include "gs_internal.h"
#include "gs_texpack.h"
#include "hd_recolor.h"

typedef struct Entry {
    uint64_t tex, clut;
    uint32_t bits;
    int pal;
    char *path;
} Entry;

static Entry *sEntries;
static uint32_t sCount, sCap, *sBucket, sBuckets;

static uint32_t bucket_of(uint64_t tex, uint64_t clut, uint32_t bits) {
    uint64_t h = (tex ^ (clut * 0x9E3779B97F4A7C15ull) ^ bits) * 0x9FB21C651E98DF25ull;
    return (uint32_t)(h >> 40);
}

static const char *find(uint64_t tex, uint64_t clut, uint32_t bits, int pal) {
    uint32_t h;
    if (sCount == 0) {
        return NULL; /* dumping with no pack */
    }
    h = bucket_of(tex, clut, bits) & (sBuckets - 1);
    while (sBucket[h] != 0) {
        const Entry *e = &sEntries[sBucket[h] - 1];
        if (e->tex == tex && e->clut == clut && e->bits == bits && e->pal == pal) {
            return e->path;
        }
        h = (h + 1) & (sBuckets - 1);
    }
    return NULL;
}

static char sLastName[64];
/* Round 84 (AutoHD: 129 610 files for 5 751 images, one image in 1 453 palettes): the images (tex, size) that have an
   HD file in some palette. A new palette of such an image is not dumped again (setting hd_dump_variants = 1 restores). */
static uint64_t *sImgKey;
static uint32_t sImgCount;
static int sVariantHave;
static uint64_t img_key(uint64_t tex, uint32_t bits) { return (tex ^ ((uint64_t)(bits & ~(1u << 14)) * 0x9E3779B97F4A7C15ull)) | 1u; }
static int img_cmp(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return x < y ? -1 : x > y;
}
static int img_has(uint64_t tex, uint32_t bits) {
    uint64_t k = img_key(tex, bits);
    uint32_t lo = 0, hi = sImgCount;
    while (lo < hi) {
        uint32_t m = lo + (hi - lo) / 2;
        if (sImgKey[m] < k) lo = m + 1; else hi = m;
    }
    return lo < sImgCount && sImgKey[lo] == k;
}
extern int Port_Setting(const char *name, int def);
int TexPack_Dumping(void) { return getenv("BT3_TEX_DUMP") != NULL || Port_Setting("texture_dump", 0) != 0; }
const char *TexPack_LastName(void) { return sLastName; }
/* Automatic HD for the textures no pack has (the added characters): the fighters' textures without a replacement
   are written to textures_dump/pending while playing; when the game closes they move to textures_dump/work and the
   AI upscaler next to the game (upscaler/realesrgan-ncnn-vulkan.exe, Real-ESRGAN anime model, 4x) is started
   without a window and at low priority, writing textures/AutoHD; the next start loads them as part of the pack.
   Setting texture_hd_auto (default on; it does nothing without the upscaler). */
#define AUTOHD_EXE "upscaler/realesrgan-ncnn-vulkan.exe"
static int sAuto = -1;
static uint64_t sSeen[4096]; /* names already written or found on disk this session (hash, open addressing) */
static int seen_add(const char *name) {
    uint64_t h = XXH3_64bits(name, strlen(name)) | 1;
    uint32_t i = (uint32_t)h & 4095, n;
    for (n = 0; n < 4096; n++, i = (i + 1) & 4095) {
        if (sSeen[i] == h) { return 0; }
        if (sSeen[i] == 0) { sSeen[i] = h; return 1; }
    }
    return 0; /* full: write nothing more this session */
}
static int path_exists(const char *path) {
    SDL_PathInfo info;
    return SDL_GetPathInfo(path, &info);
}
int TexPack_AutoHD(void) {
    if (sAuto < 0) {
        sAuto = Port_Setting("texture_hd_auto", 1) != 0 && path_exists(AUTOHD_EXE);
    }
    return sAuto;
}
/* Round 27an: the PNGs are written by a worker thread, not inside the frame that met the texture (a fight met ~350
   new fighter textures, each one a PNG encode in the middle of a frame). A file is written beside the folder and
   renamed into it, so the upscaler never sees half a file. A full queue (256) writes in place, as before. */
typedef struct {char file[160];uint32_t *px;uint32_t w,h;} TpDumpJob;
#define TP_DUMP_Q 256
static TpDumpJob sDq[TP_DUMP_Q];static int sDqHead,sDqTail,sDqState;static SDL_Mutex *sDqLock;static SDL_Condition *sDqWake;
static SDL_AtomicInt sDqBusy;
static void dump_write(const char *file,uint32_t *px,uint32_t w,uint32_t h){
    char tmp[200];SDL_Surface *surface=SDL_CreateSurfaceFrom((int)w,(int)h,SDL_PIXELFORMAT_RGBA32,(void *)px,(int)w*4);
    if(surface==NULL)return;
    snprintf(tmp,sizeof(tmp),"textures_dump/%s.tmp",file+sizeof("textures_dump/pending/")-1);
    if(SDL_SavePNG(surface,tmp)){if(!SDL_RenamePath(tmp,file))SDL_RemovePath(tmp);}
    SDL_DestroySurface(surface);}
static int SDLCALL dump_worker(void *unused){
    (void)unused;
    for(;;){TpDumpJob j;
        SDL_LockMutex(sDqLock);while(sDqHead==sDqTail)SDL_WaitCondition(sDqWake,sDqLock);
        j=sDq[sDqTail];sDqTail=(sDqTail+1)%TP_DUMP_Q;SDL_UnlockMutex(sDqLock);
        dump_write(j.file,j.px,j.w,j.h);free(j.px);SDL_AddAtomicInt(&sDqBusy,-1);}
    return 0;}
static int dump_queue(const char *file,const uint32_t *rgba,uint32_t w,uint32_t h){
    uint32_t *px;int next;
    if(sDqState==0){sDqLock=SDL_CreateMutex();sDqWake=SDL_CreateCondition();
        sDqState=(sDqLock&&sDqWake&&SDL_CreateThread(dump_worker,"bt3-texdump",NULL))?1:-1;}
    if(sDqState<0)return 0;
    px=malloc((size_t)w*h*4);if(px==NULL)return 0;memcpy(px,rgba,(size_t)w*h*4);
    SDL_LockMutex(sDqLock);next=(sDqHead+1)%TP_DUMP_Q;
    if(next==sDqTail){SDL_UnlockMutex(sDqLock);free(px);return 0;}
    snprintf(sDq[sDqHead].file,sizeof(sDq[sDqHead].file),"%s",file);sDq[sDqHead].px=px;sDq[sDqHead].w=w;sDq[sDqHead].h=h;sDqHead=next;
    SDL_AddAtomicInt(&sDqBusy,1);SDL_SignalCondition(sDqWake);SDL_UnlockMutex(sDqLock);return 1;}
/* At exit, before the files are handed to the upscaler: up to 3 s for the queue to empty. */
static void dump_flush(void){int n;for(n=0;n<300&&sDqState>0&&SDL_GetAtomicInt(&sDqBusy)>0;n++)SDL_Delay(10);}
/* Writes textures_dump/pending/<name>.png once (not when it is waiting or already upscaled). The pixels are the GS's
   own (alpha 0x80 = opaque), the form a pack's replacements take too. */
void TexPack_Dump(const uint32_t *rgba, uint32_t w, uint32_t h) {
    char file[160];
    SDL_Surface *surface;
    if (sLastName[0] == '\0' || rgba == NULL || w < 8 || h < 8) {
        return;
    }
    if (sVariantHave && Port_Setting("hd_dump_variants", 0) == 0) {
        /* Round 95: not upscaled again, but recoloured from the HD it has when the game closes (recolor_run) */
        if (Port_Setting("hd_recolor", 1) && seen_add(sLastName)) {
            snprintf(file, sizeof(file), "textures/AutoHD_recolor/%s.png", sLastName);
            if (path_exists(file)) { return; }
            snprintf(file, sizeof(file), "textures_dump/recolor/%s.png", sLastName);
            if (path_exists(file)) { return; }
            SDL_CreateDirectory("textures_dump/recolor");
            if (dump_queue(file, rgba, w, h)) { return; }
            surface = SDL_CreateSurfaceFrom((int)w, (int)h, SDL_PIXELFORMAT_RGBA32, (void *)rgba, (int)w * 4);
            if (surface != NULL) { SDL_SavePNG(surface, file); SDL_DestroySurface(surface); }
        }
        return; /* Round 84: another palette of this image is in HD already */
    }
    if (!seen_add(sLastName)) {
        return;
    }
    snprintf(file, sizeof(file), "textures/AutoHD/%s.png", sLastName);
    if (path_exists(file)) { return; }
    snprintf(file, sizeof(file), "textures_dump/work/%s.png", sLastName);
    if (path_exists(file)) { return; }
    snprintf(file, sizeof(file), "textures_dump/pending/%s.png", sLastName);
    if (path_exists(file)) { return; }
    SDL_CreateDirectory("textures_dump/pending");
    if (dump_queue(file, rgba, w, h)) { return; }
    surface = SDL_CreateSurfaceFrom((int)w, (int)h, SDL_PIXELFORMAT_RGBA32, (void *)rgba, (int)w * 4);
    if (surface != NULL) {
        SDL_SavePNG(surface, file);
        SDL_DestroySurface(surface);
    }
}
static SDL_EnumerationResult SDLCALL autohd_tidy(void *data, const char *dir, const char *name) {
    char done[300], file[300];
    (void)data;
    (void)dir;
    snprintf(file, sizeof(file), "textures_dump/work/%s", name);
    snprintf(done, sizeof(done), "textures/AutoHD/%s", name);
    if (path_exists(done)) {
        SDL_RemovePath(file); /* upscaled: the source is no longer needed */
    }
    return SDL_ENUM_CONTINUE;
}
static SDL_EnumerationResult SDLCALL autohd_move(void *data, const char *dir, const char *name) {
    char from[300], to[300];
    (void)dir;
    snprintf(from, sizeof(from), "textures_dump/pending/%s", name);
    snprintf(to, sizeof(to), "textures_dump/work/%s", name);
    if (SDL_RenamePath(from, to)) {
        ++*(int *)data;
    }
    return SDL_ENUM_CONTINUE;
}
static SDL_EnumerationResult SDLCALL autohd_count(void *data, const char *dir, const char *name) {
    (void)dir;
    (void)name;
    ++*(int *)data;
    return SDL_ENUM_CONTINUE;
}
static void autohd_run(void) {
    int moved = 0, waiting = 0;
    if (!TexPack_AutoHD()) {
        return;
    }
    dump_flush();
#ifdef _WIN32
    /* The updater script next to the upscaler (scripts/roster_hd/actualizar_hd.ps1) does this and more: it also
       makes HD the textures of game files added or changed since its last run (a new character). */
    if (path_exists("upscaler/actualizar_hd.ps1")) {
        char cmd[300] = "powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden "
                        "-File \"upscaler\\actualizar_hd.ps1\"";
        STARTUPINFOA si;
        PROCESS_INFORMATION pi;
        memset(&si, 0, sizeof(si));
        si.cb = sizeof(si);
        if (CreateProcessA(NULL, cmd, NULL, NULL, FALSE, CREATE_NO_WINDOW | BELOW_NORMAL_PRIORITY_CLASS, NULL, NULL, &si, &pi)) {
            CloseHandle(pi.hThread);
            CloseHandle(pi.hProcess);
            fprintf(stderr, "texpack: HD updater started\n");
            return;
        }
    }
#endif
    SDL_CreateDirectory("textures_dump/work");
    SDL_EnumerateDirectory("textures_dump/pending", autohd_move, &moved);
    SDL_EnumerateDirectory("textures_dump/work", autohd_count, &waiting);
    if (waiting == 0) {
        return;
    }
    SDL_CreateDirectory("textures/AutoHD");
#ifdef _WIN32
    {
        char cmd[512] = "\"upscaler\\realesrgan-ncnn-vulkan.exe\" -i \"textures_dump\\work\" -o \"textures\\AutoHD\" "
                        "-n realesrgan-x4plus-anime -s 4 -f png -m \"upscaler\\models\"";
        STARTUPINFOA si;
        PROCESS_INFORMATION pi;
        memset(&si, 0, sizeof(si));
        si.cb = sizeof(si);
        if (CreateProcessA(NULL, cmd, NULL, NULL, FALSE, CREATE_NO_WINDOW | BELOW_NORMAL_PRIORITY_CLASS, NULL, NULL, &si, &pi)) {
            CloseHandle(pi.hThread);
            CloseHandle(pi.hProcess);
            fprintf(stderr, "texpack: auto HD started for %d new textures (%d moved this session)\n", waiting, moved);
        }
    }
#endif
}
/* Round 95: textures_dump/recolor/<tex>-<pal>-<bits>.png (the SD of a palette whose image has HD in another
   palette) -> textures/AutoHD_recolor/ (hd_recolor.h), at most 4 s and 300 files when the game closes; the rest the
   next time. Loaded with the pack at the next start (textures/ is walked whole). */
typedef struct { int done, failed; Uint64 until; } RecolorRun;
static const Entry *recolor_source(uint64_t tex, uint32_t bits) {
    uint32_t i;
    const Entry *any = NULL;
    for (i = 0; i < sCount; i++) {
        const Entry *e = &sEntries[i];
        if (e->tex != tex || e->bits != bits || !e->pal) continue;
        if (SDL_strcasecmp(e->path + strlen(e->path) - 4, ".png") != 0) continue; /* SDL_LoadPNG */
        if (strstr(e->path, "AutoHD_recolor") != NULL) continue;
        if (strstr(e->path, "AutoHD") != NULL) return e;
        if (any == NULL) any = e;
    }
    return any;
}
static SDL_EnumerationResult SDLCALL recolor_one(void *data, const char *dir, const char *name) {
    RecolorRun *run = (RecolorRun *)data;
    char from[320], to[320];
    char part[3][20];
    int parts = 0, len = 0, ok = 0;
    size_t i, n = strlen(name);
    SDL_Surface *sd = NULL, *hd = NULL, *sdc = NULL, *hdc = NULL, *out = NULL;
    const Entry *src;
    (void)dir;
    if (run->done + run->failed >= 300 || SDL_GetTicks() > run->until) return SDL_ENUM_SUCCESS;
    if (n < 8 || SDL_strcasecmp(name + n - 4, ".png") != 0) return SDL_ENUM_CONTINUE;
    for (i = 0; i < n - 4; i++) {
        char c = name[i];
        if (c == '-') { if (len == 0 || parts == 2) return SDL_ENUM_CONTINUE; part[parts++][len] = 0; len = 0; }
        else if (len < 16) part[parts][len++] = c;
        else return SDL_ENUM_CONTINUE;
    }
    if (parts != 2 || len == 0) return SDL_ENUM_CONTINUE;
    part[2][len] = 0;
    snprintf(from, sizeof(from), "textures_dump/recolor/%s", name);
    snprintf(to, sizeof(to), "textures/AutoHD_recolor/%s", name);
    src = recolor_source(strtoull(part[0], NULL, 16), (uint32_t)strtoul(part[2], NULL, 16));
    if (src == NULL) return SDL_ENUM_CONTINUE; /* its HD is not made yet: kept for a later close */
    sd = SDL_LoadPNG(from);
    hd = SDL_LoadPNG(src->path);
    if (sd) sdc = SDL_ConvertSurface(sd, SDL_PIXELFORMAT_RGBA32);
    if (hd) hdc = SDL_ConvertSurface(hd, SDL_PIXELFORMAT_RGBA32);
    if (sdc && hdc && sdc->w > 0 && hdc->w % sdc->w == 0 && hdc->h % sdc->h == 0 && hdc->w / sdc->w == hdc->h / sdc->h &&
        sdc->pitch == sdc->w * 4 && hdc->pitch == hdc->w * 4) {
        int k = hdc->w / sdc->w;
        uint8_t *grp = (uint8_t *)malloc((size_t)sdc->w * sdc->h);
        out = SDL_CreateSurface(hdc->w, hdc->h, SDL_PIXELFORMAT_RGBA32);
        if (grp && out && out->pitch == out->w * 4 &&
            hd_recolor((const uint32_t *)sdc->pixels, sdc->w, sdc->h, (const uint32_t *)hdc->pixels, k, (uint32_t *)out->pixels, grp) > 0) {
            SDL_CreateDirectory("textures/AutoHD_recolor");
            ok = SDL_SavePNG(out, to);
        }
        free(grp);
    }
    if (out) SDL_DestroySurface(out);
    if (sdc) SDL_DestroySurface(sdc);
    if (hdc) SDL_DestroySurface(hdc);
    if (sd) SDL_DestroySurface(sd);
    if (hd) SDL_DestroySurface(hd);
    if (ok) { SDL_RemovePath(from); run->done++; }
    else { run->failed++; SDL_RemovePath(from); } /* not a palette image or sizes that do not match: not again */
    return SDL_ENUM_CONTINUE;
}
static void recolor_run(void) {
    RecolorRun run;
    if (!Port_Setting("hd_recolor", 1) || sCount == 0) return;
    dump_flush();
    run.done = run.failed = 0;
    run.until = SDL_GetTicks() + 4000;
    SDL_EnumerateDirectory("textures_dump/recolor", recolor_one, &run);
    if (run.done || run.failed) fprintf(stderr, "texpack: HD recolour: %d palettes made from the HD of another palette (%d left out)\n", run.done, run.failed);
}
static void autohd_init(void) {
    if (!TexPack_AutoHD()) {
        return;
    }
    SDL_EnumerateDirectory("textures_dump/work", autohd_tidy, NULL);
    atexit(autohd_run);
}

/* "1dd4c76113969303-56e3d4469d2ad392-00005e54.dds" */
static void add(const char *dir, const char *name) {
    size_t n = strlen(name);
    char part[3][20];
    int parts = 0, len = 0;
    size_t i;
    Entry e;

    if (n < 8 || (SDL_strcasecmp(name + n - 4, ".dds") != 0 && SDL_strcasecmp(name + n - 4, ".png") != 0)) {
        return;
    }
    for (i = 0; i < n - 4; i++) {
        char c = name[i];
        if (c == '-') {
            if (len == 0 || parts == 2) {
                return;
            }
            part[parts++][len] = '\0';
            len = 0;
        } else if (((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F')) && len < 16) {
            part[parts][len++] = c;
        } else {
            return; /* not one of these names */
        }
    }
    if (len == 0 || parts == 0) {
        return;
    }
    part[parts++][len] = '\0';
    e.tex = strtoull(part[0], NULL, 16);
    e.pal = parts == 3;
    e.clut = e.pal ? strtoull(part[1], NULL, 16) : 0;
    e.bits = (uint32_t)strtoul(part[parts - 1], NULL, 16);
    e.path = malloc(strlen(dir) + n + 1);
    strcpy(e.path, dir);
    strcat(e.path, name);
    if (sCount == sCap) {
        sCap = sCap ? sCap * 2 : 4096;
        sEntries = realloc(sEntries, sCap * sizeof(Entry));
    }
    sEntries[sCount++] = e;
}

static SDL_EnumerationResult SDLCALL walk(void *userdata, const char *dir, const char *name) {
    size_t n = strlen(dir) + strlen(name) + 2;
    char *path = malloc(n);
    SDL_PathInfo info;

    (void)userdata;
    /* Round 209: a picture is known by its name: asking the disk about each of a big pack (178 000 files) was most of the
       time before the window had its first picture. */
    if (strlen(name) > 4 && (SDL_strcasecmp(name + strlen(name) - 4, ".png") == 0 || SDL_strcasecmp(name + strlen(name) - 4, ".dds") == 0)) {
        free(path);
        add(dir, name);
        return SDL_ENUM_CONTINUE;
    }
    snprintf(path, n, "%s%s", dir, name);
    if (SDL_GetPathInfo(path, &info) && info.type == SDL_PATHTYPE_DIRECTORY) {
        strcat(path, "/");
        SDL_EnumerateDirectory(path, walk, NULL);
    } else {
        add(dir, name);
    }
    free(path);
    return SDL_ENUM_CONTINUE;
}

void TexPack_Init(void) {
    const char *root = getenv("BT3_TEXTURES") != NULL ? getenv("BT3_TEXTURES") : "textures";
    size_t n = strlen(root);
    char *dir = malloc(n + 2);
    uint32_t i, dup = 0;
    uint64_t t0 = SDL_GetTicks();
    SDL_PathInfo info;

    if (root[0] == '\0' || !SDL_GetPathInfo(root, &info) || info.type != SDL_PATHTYPE_DIRECTORY) {
        free(dir);
        autohd_init(); /* no pack yet: the automatic HD can still make one */
        return;
    }
    strcpy(dir, root);
    if (dir[n - 1] != '/' && dir[n - 1] != '\\') {
        strcat(dir, "/");
    }
    SDL_EnumerateDirectory(dir, walk, NULL);
    free(dir);
    autohd_init();
    if (sCount == 0) {
        return;
    }
    for (sBuckets = 1024; sBuckets < sCount * 2; sBuckets *= 2) {
    }
    sBucket = calloc(sBuckets, sizeof(uint32_t));
    for (i = 0; i < sCount; i++) {
        const Entry *e = &sEntries[i];
        uint32_t h = bucket_of(e->tex, e->clut, e->bits) & (sBuckets - 1);
        if (find(e->tex, e->clut, e->bits, e->pal) != NULL) {
            dup++; /* the same name in two folders of the pack: the first one found is used */
            continue;
        }
        while (sBucket[h] != 0) {
            h = (h + 1) & (sBuckets - 1);
        }
        sBucket[h] = i + 1;
    }
    sImgKey = malloc(sCount * sizeof(uint64_t));
    sImgCount = 0;
    for (i = 0; sImgKey != NULL && i < sCount; i++) {
        if (sEntries[i].pal) sImgKey[sImgCount++] = img_key(sEntries[i].tex, sEntries[i].bits);
    }
    if (sImgCount > 1) qsort(sImgKey, sImgCount, sizeof(uint64_t), img_cmp);
    atexit(recolor_run); /* round 95 (registered after autohd_run: atexit runs it first, before the upscaler starts) */
    fprintf(stderr, "bt3: texture pack: %u replacement textures in %s (%u more with a name already seen), %u ms\n", sCount - dup, root, dup, (unsigned)(SDL_GetTicks() - t0));
}

int TexPack_Count(void) {
    return (int)sCount;
}

const char *TexPack_Lookup(uint32_t tbp, uint32_t tbw, uint32_t psm, uint32_t tw, uint32_t th, uint32_t tcc, uint32_t cbp, uint32_t cpsm, uint32_t *maxAlpha) {
    uint32_t bw, bh, x, y, i, lo = 255, hi = 0, bits, wl = 0, hl = 0;
    XXH3_state_t st;
    uint64_t tex;
    int pal = psm == 0x13 || psm == 0x14;

    *maxAlpha = 255;
    sLastName[0] = '\0';
    sVariantHave = 0;
    if (sCount == 0 && !TexPack_Dumping() && !TexPack_AutoHD()) {
        return NULL;
    }
    if (psm == 0x13) { bw = 16; bh = 16; }
    else if (psm == 0x14) { bw = 32; bh = 16; }
    else if (psm == 0x00) { bw = 8; bh = 8; }
    else { return NULL; }
    if (tw < bw || th < bh) {
        return NULL; /* smaller than a block: hashed another way there, which is not worked out */
    }
    XXH3_64bits_reset(&st);
    for (y = 0; y < th; y += bh) {
        for (x = 0; x < tw; x += bw) {
            const uint8_t *p = Gs_BlockPtr(tbp, tbw, psm, x, y);
            XXH3_64bits_update(&st, p, 256);
            if (psm == 0x13) {
                for (i = 0; i < 256; i++) {
                    if (p[i] < lo) { lo = p[i]; }
                    if (p[i] > hi) { hi = p[i]; }
                }
            } else if (psm == 0x14) {
                for (i = 0; i < 256; i++) {
                    uint32_t a = p[i] & 15, b = p[i] >> 4;
                    if (a < lo) { lo = a; }
                    if (b < lo) { lo = b; }
                    if (a > hi) { hi = a; }
                    if (b > hi) { hi = b; }
                }
            }
        }
    }
    tex = XXH3_64bits_digest(&st);
    while ((1u << wl) < tw) { wl++; }
    while ((1u << hl) < th) { hl++; }
    bits = psm | wl << 6 | hl << 10 | (tcc & 1) << 14;
    if (!pal) {
        snprintf(sLastName, sizeof(sLastName), "%016llx-%08x", (unsigned long long)tex, bits);
        {
            const char *path = find(tex, 0, bits, 0);
            return path != NULL ? path : find(tex, 0, bits | 1u << 14, 0); /* the roster's own: TCC set */
        }
    }
    if (cpsm != 0) {
        return NULL; /* 16-bit palettes are expanded with TEXA there: not seen in this game */
    }
    {
        uint32_t clut[256], count = psm == 0x13 ? 256 : 16;
        const char *path;
        for (i = 0; i < count; i++) {
            /* index order: an 8-bit palette is stored with entries 8..15 and 16..23 of every 32 exchanged */
            uint32_t k = psm == 0x13 ? ((i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1)) : i;
            clut[i] = psm == 0x13 ? Gs_VramRead(cbp, 1, cpsm, k & 15, k >> 4) : Gs_VramRead(cbp, 1, cpsm, i & 7, i >> 3);
        }
        /* the largest alpha the ORIGINAL has (over the palette entries it uses): see the header of this function */
        *maxAlpha = 0;
        for (i = lo; i <= hi; i++) {
            if (clut[i] >> 24 > *maxAlpha) {
                *maxAlpha = clut[i] >> 24;
            }
        }
        snprintf(sLastName, sizeof(sLastName), "%016llx-%016llx-%08x", (unsigned long long)tex,
                 (unsigned long long)XXH3_64bits(&clut[lo], (hi - lo + 1) * 4), bits);
        path = find(tex, XXH3_64bits(&clut[lo], (hi - lo + 1) * 4), bits, 1);
        if (path == NULL) {
            path = find(tex, XXH3_64bits(clut, count * 4), bits, 1);
        }
        if (path == NULL) {
            /* The roster's own HD textures (scripts/make_roster_hd.py) are named with the palette's alpha cleared
               and TCC set: the game gives each fighter's palette an alpha of its own every frame (the dimming
               pass of ObjDraw_AddClutPass), which the files cannot know. */
            uint32_t norm[256];
            for (i = lo; i <= hi; i++) {
                norm[i] = clut[i] & 0xFFFFFFu;
            }
            path = find(tex, XXH3_64bits(&norm[lo], (hi - lo + 1) * 4), bits | 1u << 14, 1);
        }
        sVariantHave = path == NULL && sImgCount != 0 && img_has(tex, bits);
        if (getenv("BT3_TEX_LOG") != NULL) { /* which textures a pack has and which it has not, by the name it would need */
            fprintf(stderr, "texpack: %s %ux%u %u-bit %llx-%llx-%08x%s%s\n", path != NULL ? "found  " : "missing", tw, th, psm == 0x13 ? 8u : 4u,
                    (unsigned long long)tex, (unsigned long long)XXH3_64bits(&clut[lo], (hi - lo + 1) * 4), bits, path != NULL ? " " : "",
                    path != NULL ? path : "");
        }
        return path;
    }
}

/* A PNG: decoded by SDL, and its smaller copies (mip levels) made here, each the average of 2 x 2 pixels of the one
   before. */
static int load_png(const char *path, TexPackImage *img) {
    SDL_Surface *png = SDL_LoadPNG(path), *rgba;
    uint32_t w, h, total = 0, lw, lh, at = 0, x, y, c;
    int level, levels = 0;
    uint8_t *f;

    if (png == NULL) {
        return 0;
    }
    rgba = SDL_ConvertSurface(png, SDL_PIXELFORMAT_RGBA32);
    SDL_DestroySurface(png);
    if (rgba == NULL || rgba->w <= 0 || rgba->h <= 0 || rgba->w > 8192 || rgba->h > 8192) {
        SDL_DestroySurface(rgba);
        return 0;
    }
    w = (uint32_t)rgba->w;
    h = (uint32_t)rgba->h;
    for (lw = w, lh = h; levels < TEXPACK_MAX_LEVELS; lw = lw > 1 ? lw / 2 : 1, lh = lh > 1 ? lh / 2 : 1) {
        total += lw * lh * 4;
        levels++;
        if (lw == 1 && lh == 1) {
            break;
        }
    }
    f = SDL_malloc(total);
    for (y = 0; y < h; y++) {
        memcpy(f + y * w * 4, (const uint8_t *)rgba->pixels + y * (uint32_t)rgba->pitch, w * 4);
    }
    SDL_DestroySurface(rgba);
    img->file = f;
    img->w = w;
    img->h = h;
    img->format = 0;
    img->levels = levels;
    for (level = 0, lw = w, lh = h; level < levels; level++) {
        img->data[level] = f + at;
        img->bytes[level] = lw * lh * 4;
        if (level + 1 < levels) {
            const uint8_t *src = f + at;
            uint32_t nw = lw > 1 ? lw / 2 : 1, nh = lh > 1 ? lh / 2 : 1;
            uint8_t *dst = f + at + lw * lh * 4;
            for (y = 0; y < nh; y++) {
                for (x = 0; x < nw; x++) {
                    uint32_t x0 = x * 2 < lw ? x * 2 : lw - 1, x1 = x * 2 + 1 < lw ? x * 2 + 1 : lw - 1;
                    uint32_t y0 = y * 2 < lh ? y * 2 : lh - 1, y1 = y * 2 + 1 < lh ? y * 2 + 1 : lh - 1;
                    for (c = 0; c < 4; c++) {
                        dst[(y * nw + x) * 4 + c] = (uint8_t)((src[(y0 * lw + x0) * 4 + c] + src[(y0 * lw + x1) * 4 + c] +
                                                               src[(y1 * lw + x0) * 4 + c] + src[(y1 * lw + x1) * 4 + c] + 2) / 4);
                    }
                }
            }
            at += lw * lh * 4;
            lw = nw;
            lh = nh;
        }
    }
    return 1;
}

static int tp_load_disk(const char *path, TexPackImage *img);
/* Round 27aq: replacements over texture_hd_max_size pixels a side (default 512; 0 = no limit) keep only their levels
   from that size down. AutoHD makes every fighter texture 4x (a 256 one: 1024 x 1024, 5.6 MB with its levels),
   which filled the video memory; 2x still looks HD at this game's resolution and takes a quarter of it. */
static void tp_cap(TexPackImage *img){
    static int maxSide=-1;int skip=0,l;uint32_t total=0;uint8_t *f;
    if(maxSide<0){maxSide=Port_Setting("texture_hd_max_size",512);if(maxSide<0)maxSide=0;}
    if(maxSide==0||img->file==NULL)return;
    while(skip+1<img->levels&&((img->w>>skip)>(uint32_t)maxSide||(img->h>>skip)>(uint32_t)maxSide))skip++;
    if(skip==0)return;
    for(l=skip;l<img->levels;l++)total+=img->bytes[l];
    f=SDL_malloc(total?total:1);if(f==NULL)return;
    total=0;for(l=skip;l<img->levels;l++){memcpy(f+total,img->data[l],img->bytes[l]);img->data[l-skip]=f+total;img->bytes[l-skip]=img->bytes[l];total+=img->bytes[l];}
    for(l=img->levels-skip;l<img->levels;l++){img->data[l]=NULL;img->bytes[l]=0;}
    SDL_free(img->file);img->file=f;img->w=img->w>>skip?img->w>>skip:1;img->h=img->h>>skip?img->h>>skip:1;img->levels-=skip;}
/* Round 27an: decoded replacements kept in memory (setting texture_hd_cache_mb, default 1024; 0 = off; the least
   recently used goes first). The renderer's texture cache drops what was not drawn for 2 s, and each return of such
   a texture (a strong hit's sparks, a form's model, a portrait) read and decoded its file again inside that frame:
   the slowdowns on strong hits. A cached image is lent: img->file stays NULL, so TexPack_Free leaves it alone, and
   nothing is dropped from the cache before the renderer has copied it (it copies right after the load). */
#define TP_CACHE_N 4096
typedef struct {uint64_t key;uint8_t *file;size_t size,off[TEXPACK_MAX_LEVELS];uint32_t w,h,bytes[TEXPACK_MAX_LEVELS],last;int format,levels;} TpCache;
#define sClockAge(t) (sTpcClock-(t))
static TpCache sTpc[TP_CACHE_N];static size_t sTpcBytes;static uint32_t sTpcClock;static int sTpcMb=-1;static unsigned sTpcHits,sTpcMiss;
static void tpc_drop(TpCache *e){SDL_free(e->file);sTpcBytes-=e->size;memset(e,0,sizeof(*e));}
static void tpc_lend(TpCache *e,TexPackImage *img){int l;memset(img,0,sizeof(*img));img->w=e->w;img->h=e->h;img->format=e->format;img->levels=e->levels;
    for(l=0;l<e->levels;l++){img->data[l]=e->file+e->off[l];img->bytes[l]=e->bytes[l];}e->last=++sTpcClock;}
int TexPack_Load(const char *path, TexPackImage *img) {
    uint64_t key;size_t sz,cap;int i,slot=-1,l;
    if(sTpcMb<0){int ram=SDL_GetSystemRAM(),def=ram>0?ram/8:1024;if(def>3072)def=3072;if(def<512)def=512; /* Round 27ap: 1 GB filled in one fight */
        sTpcMb=Port_Setting("texture_hd_cache_mb",def);if(sTpcMb<0)sTpcMb=0;if(sTpcMb>8192)sTpcMb=8192;}
    if(sTpcMb==0){if(!tp_load_disk(path,img))return 0;tp_cap(img);return 1;}
    key=XXH3_64bits(path,strlen(path))|1;
    for(i=0;i<TP_CACHE_N;i++)if(sTpc[i].key==key){tpc_lend(&sTpc[i],img);sTpcHits++;return 1;}
    if(!tp_load_disk(path,img))return 0;
    tp_cap(img);
    sTpcMiss++;
    if((sTpcMiss&255)==0)fprintf(stderr,"texpack: memory cache %u MB, %u hits, %u decoded\n",(unsigned)(sTpcBytes>>20),sTpcHits,sTpcMiss);
    if(img->file==NULL||img->levels<=0)return 1;
    sz=(size_t)(img->data[img->levels-1]-img->file)+img->bytes[img->levels-1];cap=(size_t)sTpcMb<<20;
    if(sz>cap/4)return 1;
    for(;;){int lru=-1;uint32_t age=0;
        if(sTpcBytes+sz<=cap){for(i=0;i<TP_CACHE_N&&slot<0;i++)if(!sTpc[i].key)slot=i;if(slot>=0)break;}
        for(i=0;i<TP_CACHE_N;i++)if(sTpc[i].key&&(lru<0||sClockAge(sTpc[i].last)>age)){lru=i;age=sClockAge(sTpc[i].last);}
        if(lru<0)return 1;tpc_drop(&sTpc[lru]);}
    {TpCache *e=&sTpc[slot];e->key=key;e->file=img->file;e->size=sz;e->w=img->w;e->h=img->h;e->format=img->format;e->levels=img->levels;
     for(l=0;l<img->levels;l++){e->off[l]=(size_t)(img->data[l]-img->file);e->bytes[l]=img->bytes[l];}
     sTpcBytes+=sz;tpc_lend(e,img);}
    return 1;
}
/* ---- Round 27ar: decoding replacements on a worker thread ----------------------------------------------------
   A replacement met for the first time was read and decoded inside the frame that drew it (21 ms a slow frame in the
   last log, up to 150 ms for a fighter's set). Now the frame draws the original and a worker decodes the file; the
   finished images are taken into the memory cache on the main thread (TexPack_AsyncGen), so the cache and the images
   it lends are only ever touched there. Setting texture_hd_async (1; 0 = decode in the frame as before). */
#define TP_AQ 256
typedef struct {uint64_t key;char path[520];} TpReq;
typedef struct {uint64_t key;TexPackImage img;int ok;} TpDone;
static TpReq sAqReq[TP_AQ];static TpDone sAqDone[TP_AQ];static int sAqRh,sAqRt,sAqDh,sAqDt,sAqState;
static uint64_t sAqFly[TP_AQ],sAqBad[TP_AQ];static int sAqBadN;static unsigned sAqGen;
static SDL_Mutex *sAqLock;static SDL_Condition *sAqWake;
static void tpc_init(void){if(sTpcMb<0){int ram=SDL_GetSystemRAM(),def=ram>0?ram/8:1024;if(def>3072)def=3072;if(def<512)def=512;
    sTpcMb=Port_Setting("texture_hd_cache_mb",def);if(sTpcMb<0)sTpcMb=0;if(sTpcMb>8192)sTpcMb=8192;}}
/* keeps img (the cache owns its file from now on) or frees it */
static void tpc_put(uint64_t key,TexPackImage *img){size_t sz,cap=(size_t)sTpcMb<<20;int i,slot=-1,l;
    if(img->file==NULL||img->levels<=0){SDL_free(img->file);return;}
    sz=(size_t)(img->data[img->levels-1]-img->file)+img->bytes[img->levels-1];
    if(sz>cap/4){SDL_free(img->file);return;}
    for(;;){int lru=-1;uint32_t age=0;
        if(sTpcBytes+sz<=cap){for(i=0;i<TP_CACHE_N&&slot<0;i++)if(!sTpc[i].key)slot=i;if(slot>=0)break;}
        for(i=0;i<TP_CACHE_N;i++)if(sTpc[i].key&&(lru<0||sClockAge(sTpc[i].last)>age)){lru=i;age=sClockAge(sTpc[i].last);}
        if(lru<0){SDL_free(img->file);return;}tpc_drop(&sTpc[lru]);}
    {TpCache *e=&sTpc[slot];e->key=key;e->file=img->file;e->size=sz;e->w=img->w;e->h=img->h;e->format=img->format;e->levels=img->levels;
     for(l=0;l<img->levels;l++){e->off[l]=(size_t)(img->data[l]-img->file);e->bytes[l]=img->bytes[l];}
     sTpcBytes+=sz;e->last=++sTpcClock;}}
static int tpc_has(uint64_t key){int i;for(i=0;i<TP_CACHE_N;i++)if(sTpc[i].key==key)return 1;return 0;}
static int SDLCALL aq_worker(void *unused){
    (void)unused;
    for(;;){TpReq r;TpDone d;int next;
        SDL_LockMutex(sAqLock);while(sAqRh==sAqRt)SDL_WaitCondition(sAqWake,sAqLock);
        r=sAqReq[sAqRt];sAqRt=(sAqRt+1)%TP_AQ;SDL_UnlockMutex(sAqLock);
        memset(&d,0,sizeof(d));d.key=r.key;d.ok=tp_load_disk(r.path,&d.img);if(d.ok)tp_cap(&d.img);
        for(;;){SDL_LockMutex(sAqLock);next=(sAqDh+1)%TP_AQ;
            if(next!=sAqDt){sAqDone[sAqDh]=d;sAqDh=next;SDL_UnlockMutex(sAqLock);break;}
            SDL_UnlockMutex(sAqLock);SDL_Delay(2);}} /* (the main thread empties it every frame something waits) */
    return 0;}
static void aq_drain(void){int got=0,i;
    if(sAqState<=0)return;
    for(;;){TpDone d;SDL_LockMutex(sAqLock);if(sAqDt==sAqDh){SDL_UnlockMutex(sAqLock);break;}d=sAqDone[sAqDt];sAqDt=(sAqDt+1)%TP_AQ;SDL_UnlockMutex(sAqLock);
        for(i=0;i<TP_AQ;i++)if(sAqFly[i]==d.key){sAqFly[i]=0;break;}
        if(d.ok){sTpcMiss++;tpc_put(d.key,&d.img);}else{sAqBad[sAqBadN++%TP_AQ]=d.key;}
        got=1;}
    if(got)sAqGen++;}
unsigned TexPack_AsyncGen(void){aq_drain();return sAqGen;}
uint64_t TexPack_KeyOf(const char *path){return XXH3_64bits(path,strlen(path))|1;}
int TexPack_Ready(uint64_t key){int i;if(tpc_has(key))return 1;for(i=0;i<TP_AQ;i++)if(sAqBad[i]==key)return 1;return 0;}
int TexPack_LoadAsync(const char *path, TexPackImage *img, uint64_t *pending){
    uint64_t key;int i,free_=-1,next;size_t n=strlen(path);
    *pending=0;tpc_init();
    if(sTpcMb==0||n>=sizeof(sAqReq[0].path))return TexPack_Load(path,img);
    if(sAqState==0){TexPackImage dummy;memset(&dummy,0,sizeof(dummy));tp_cap(&dummy); /* (its setting is read here, not on the worker) */
        if(!Port_Setting("texture_hd_async",1))sAqState=-1;
        else{SDL_Thread *t;sAqLock=SDL_CreateMutex();sAqWake=SDL_CreateCondition();
            t=sAqLock&&sAqWake?SDL_CreateThread(aq_worker,"bt3-texdecode",NULL):NULL;sAqState=t?1:-1;if(t)SDL_DetachThread(t);}}
    if(sAqState<0)return TexPack_Load(path,img);
    aq_drain();
    key=XXH3_64bits(path,n)|1;
    for(i=0;i<TP_CACHE_N;i++)if(sTpc[i].key==key){tpc_lend(&sTpc[i],img);sTpcHits++;return 1;}
    for(i=0;i<TP_AQ;i++)if(sAqBad[i]==key)return 0; /* a file that does not decode: the original, for good */
    for(i=0;i<TP_AQ;i++){if(sAqFly[i]==key){*pending=key;return 0;}if(!sAqFly[i]&&free_<0)free_=i;}
    if(free_<0)return TexPack_Load(path,img);
    SDL_LockMutex(sAqLock);next=(sAqRh+1)%TP_AQ;
    if(next==sAqRt){SDL_UnlockMutex(sAqLock);return TexPack_Load(path,img);}
    sAqReq[sAqRh].key=key;memcpy(sAqReq[sAqRh].path,path,n+1);sAqRh=next;SDL_SignalCondition(sAqWake);SDL_UnlockMutex(sAqLock);
    sAqFly[free_]=key;*pending=key;
    if((sTpcMiss&255)==0&&sTpcMiss)fprintf(stderr,"texpack: memory cache %u MB, %u hits, %u decoded\n",(unsigned)(sTpcBytes>>20),sTpcHits,sTpcMiss);
    return 0;}

static int tp_load_disk(const char *path, TexPackImage *img) {
    size_t size = 0;
    uint8_t *f;
    uint32_t w, h, mips, flags, fourcc, bpp, blk, at = 128, level;

    memset(img, 0, sizeof(*img));
    if (strlen(path) > 4 && SDL_strcasecmp(path + strlen(path) - 4, ".png") == 0) {
        return load_png(path, img);
    }
    f = SDL_LoadFile(path, &size);
    if (f == NULL || size < 128 || memcmp(f, "DDS ", 4) != 0) {
        SDL_free(f);
        return 0;
    }
    memcpy(&h, f + 12, 4);
    memcpy(&w, f + 16, 4);
    memcpy(&mips, f + 28, 4);
    memcpy(&flags, f + 80, 4);
    memcpy(&fourcc, f + 84, 4);
    memcpy(&bpp, f + 88, 4);
    if (w == 0 || h == 0 || w > 8192 || h > 8192) {
        SDL_free(f);
        return 0;
    }
    if (mips == 0) {
        mips = 1;
    }
    if ((flags & 4) && fourcc == 0x31545844) { img->format = 1; blk = 8; }        /* DXT1 */
    else if ((flags & 4) && fourcc == 0x33545844) { img->format = 2; blk = 16; }  /* DXT3 */
    else if ((flags & 4) && fourcc == 0x35545844) { img->format = 3; blk = 16; }  /* DXT5 */
    else if (!(flags & 4) && bpp == 32) { img->format = 0; blk = 0; }
    else {
        SDL_free(f);
        return 0;
    }
    img->file = f;
    img->w = w;
    img->h = h;
    for (level = 0; level < mips && level < TEXPACK_MAX_LEVELS; level++) {
        uint32_t lw = w >> level ? w >> level : 1, lh = h >> level ? h >> level : 1;
        uint32_t bytes = blk ? ((lw + 3) / 4) * ((lh + 3) / 4) * blk : lw * lh * 4;
        if (at + bytes > size) {
            break;
        }
        if (blk == 0) { /* plain pixels: B, G, R, A in the file unless the red mask says otherwise */
            uint32_t rmask, i;
            memcpy(&rmask, f + 92, 4);
            if (rmask != 0x000000FF) {
                for (i = 0; i < lw * lh; i++) {
                    uint8_t t = f[at + i * 4];
                    f[at + i * 4] = f[at + i * 4 + 2];
                    f[at + i * 4 + 2] = t;
                }
            }
        }
        img->data[level] = f + at;
        img->bytes[level] = bytes;
        at += bytes;
        if (lw == 1 && lh == 1) {
            level++;
            break;
        }
    }
    img->levels = (int)level;
    if (img->levels == 0) {
        SDL_free(f);
        img->file = NULL;
        return 0;
    }
    return 1;
}

void TexPack_Free(TexPackImage *img) {
    SDL_free(img->file);
    img->file = NULL;
}
