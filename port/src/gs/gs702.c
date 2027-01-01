/*
 * Graphics Synthesizer, the capture side of the GPU back ends (gs_gpu.c: Vulkan, gs_gl.c: OpenGL).
 *
 * gs_core.c still decodes what the game sends and keeps GS memory; this file takes over at "a primitive with
 * the current GS registers": it records every primitive of the frame as a GsDraw (what to draw, where, with
 * which texture and which pipeline), decodes GS memory into ordinary RGBA textures and keeps them cached.
 * The back end replays the list at the end of the frame.
 *   render targets   one per GS frame-buffer address in use, GS_W x GS_H GS pixels at SCALE times the PS2's
 *                    resolution; the shared table holds the GS state, each back end its attachments
 *   textures         GS memory decoded to ordinary RGBA textures, cached by TEX0 / TEXA and the upload
 *                    generation of the pages they occupy; a frame buffer used as a texture is sampled directly
 *   blending         the GS equation ((A - B) * C >> 7) + D mapped onto blend factors, as a key of pure GS
 *                    state bits the back end turns into its own blend state
 *   alpha            1.0 = 0x80, so that "source alpha" blending needs no extra scaling
 * Not handled yet: a target sampled while it is being drawn to, region clamp / repeat, destination-alpha tests,
 * frame-buffer masks, 16-bit targets' precision.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <SDL3/SDL.h>   /* the one window both back ends share */
#include "game_icon_rgba.inc"
#include "gs_internal.h"
#include "gs_draw.h"
#define PC_PROFILE_LANE 1
#include "mod_terrain_bridge.h"
#include "mod_terrain_cache.h"
static TdCache sTerrainCache;
#include "mod_ground_materials.h"
#include "ui.h"         /* PortVideo and the window helpers */
#include "gs_texpack.h" /* texture packs (replacement textures) */
#include "menu_text.h"  /* editable labels in the original menu texture slots */
#include <math.h>

/* Stage-name overlay: defined here (C) so both the renderer (gs_gpu.c) and the game's menu (menu_c_e.c) can
   reach them without C++ name mangling. Where they mean is in ui.h. */
volatile int gUiPresentX, gUiPresentY, gUiPresentW, gUiPresentH;
volatile int gUiNameX, gUiNameY, gUiNameW, gUiNameH;
volatile int gUiNameIdx = -1;
volatile int gUiNameReady;
volatile int gUiSongX, gUiSongY, gUiSongW, gUiSongH;
volatile int gUiSongIdx = -1;
volatile int gUiSongReady;
volatile int gUiSongLit; /* the added song's name is the one of the open music list (the game's second name style) */

extern int Port_Setting(const char *name, int def); /* plat_settings.c: the saved settings */
extern void Port_SettingSave(const char *name, int value);
extern int Port_IsWide(void);   /* plat_stub.c */
extern unsigned long long Port_BlankNs(void); /* plat_stub.c: 16.68 ms, less in an online session at 120% */
extern int Port_AspectMilli(void);
extern void Port_SetAspectMilli(int milli), Port_AudioRefresh(void), Port_SettingsWrite(void);
extern int gPortMenuMode;       /* headless.c: the menus are running */
extern int Port_PageAspectMilli(void); /* plat_stub.c: the shape of the page shown now (4:3 in the menus if asked for) */
extern int gPortMusicPercent, gPortSePercent, gPortVoicePercent, gPortStagePercent;

static GsBackend *sBackend;
static int sSmooth2d = 1; /* the setting "2D filtering" (smooth_2d; BT3_2D_SMOOTH=0/1 wins): 1 smooth */
static int sWholeFrame; /* the draw being set up shows a frame the game read back (the cross-fade) */

/* The one window both back ends share: shape (aspect), full screen and display are the renderer's, not a
   back end's, so the settings window and F11 work the same whichever back end is running. */
static SDL_Window *sWindow;
/* Called once a frame by the back ends: when the check of the game data (plat_verify.c) has found it modified, the
   window's title says so from then on, so that a screenshot of the window carries it. */
void GsGpu_TitlePoll(void) {
    extern int Port_DataState(void);
    static int done;
    if (!done && sWindow != NULL && Port_DataState() == 2) {
        SDL_SetWindowTitle(sWindow, "Tenkaichi3Decomp [modified game data]");
        done = 1;
    }
}
static int sFullscreen;
static float sWantAspect;
static int sDisplaySetting;

int gsScale = 2;
int gsPendingScale;
GsTex gsWhite;
GsDraw *gsDraws;
uint32_t gsDrawCount;
Vtx *gsVerts;
uint32_t gsVertCount;
float *gsVuVerts;
uint32_t gsVuVertCount;
uint32_t *gsVuIdx;
uint32_t gsVuIdxCount;
Vu0Uniform *gsVuUni;
uint32_t gsVuUniCount;
GsTarget gsTargets[MAX_TARGETS];
int gsTargetCount;
int gsTexCount;
unsigned gsFxOff;
int gsGlowPercent = GLOW_DEFAULT;
static int sTexPackOn = 0; /* the setting: use the texture pack (if one was found) */
int gsAnchor;
/* A fight's HUD in a picture wider than 4:3 (setting hud_layout, BT3_HUD=<n> for a test):
     0  the side panels at the screen's edges (as since widescreen)
     1  the same, with the health bars drawn longer, up to the timer (hud_b.c, pull request #28)
     2  everything about the middle of the screen: the 4:3 layout as it is, with the scene wider around it */
static int sHudLayout;
static unsigned sHudFrame;
static int sHudSeen;
/* 1 = the HUD's side panels were drawn within the last few frames (a few: frames left out by frame skipping). */
int GsDraw_HudShown(void) {
    return sHudSeen && gGsFrame - sHudFrame <= 6;
}
int Port_HudLayout(void) {
    return sHudLayout;
}
int gsDepthByteIsFog;
unsigned gsNative;
unsigned gsSkipped;
unsigned gGpuNewTex, gGpuNewTexPixels, gGpuNewPipes; /* created since the front end last cleared them (slow-frame report) */
unsigned gGpuTexReplaced; /* textures taken from a texture pack so far */
uint64_t gGpuTexNs, gGpuPipeNs, gGpuEndNs; /* time spent decoding textures, creating pipelines, in GsGpu_FrameEnd */

static uint64_t gpu_now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000000000u + (uint64_t)ts.tv_nsec;
}

/* GS memory -> an RGBA texture, cached by TEX0 / TEXA and the content of the pages it occupies. */
typedef struct Tex {
    uint64_t tex0, texa;
    uint32_t gen;
    GsTex tex;
    unsigned last; /* frame last used */
    int replaced;  /* 1: texture pack, 2: vector menu labels, 3: packed shared glyphs */
    int battleText; /* the source texture has Battle font artwork, even with Original selected */
    uint32_t ow, oh, rw, rh; /* then: the original's size and the replacement's */
    uint32_t amax;           /* and the largest alpha byte of the original */
} Tex;
static Tex sTex[MAX_TEX];
static uint16_t sTexBucket[TEX_BUCKETS]; /* index + 1 of a cache entry, 0 = empty (open addressing) */
static Tex *sLast; /* the entry the previous lookup returned */
static int sBloodActor=-1,sBloodPart=-1;
#include "surface702.inc"
void GsGpu_BloodPart(uint64_t value) {
    if((uint32_t)(value>>32)!=0x424C4F44u){sBloodActor=sBloodPart=-1;return;}
    sBloodActor=((int)value&255)-1;sBloodPart=(((int)value>>8)&511)-1;
}

/* The 256-colour tables as textures, by hash of the palette entries they use (64 slots). */
static struct { uint32_t hash, last; GsTex tex; } sCluts[MAX_CLUTS];

static uint32_t tex_bucket(uint64_t t0, uint64_t texa, uint32_t gen) {
    uint64_t h = (t0 ^ (texa * 0x9E3779B97F4A7C15ull) ^ ((uint64_t)gen << 17)) * 0xD6E8FEB86659FD93ull;
    return (uint32_t)(h >> 40) & (TEX_BUCKETS - 1);
}

/* A hash of the palette entries a texture uses (16 or 256 at `cbp`), remembered until one of the palette's pages is
   written again. The page hashes are too coarse here: a page holds up to 32 palettes, and the game rewrites some
   of them every frame (lit palettes, the fighters' palettes painted for the see-through pass), which made every
   texture with a palette in the same page count as new and be decoded again, hundreds per frame on some stages. */
static uint32_t clut_hash(uint32_t cbp, uint32_t cpsm, uint32_t count) {
    static struct { uint32_t key, gen0, gen1, hash; } memo[1024];
    uint32_t key = cbp << 5 | cpsm << 1 | (count == 256), slot = (key * 2654435761u) >> 22, h = 2166136261u, i;
    uint32_t g0 = gGsPageGen[(cbp / 32) & 511], g1 = gGsPageGen[(cbp / 32 + 1) & 511];

    if (memo[slot].key == key + 1 && memo[slot].gen0 == g0 && memo[slot].gen1 == g1) {
        return memo[slot].hash;
    }
    for (i = 0; i < count; i++) {
        h = (h ^ Gs_VramRead(cbp, 1, cpsm, i & 15, i >> 4)) * 16777619u;
    }
    memo[slot].key = key + 1;
    memo[slot].gen0 = g0;
    memo[slot].gen1 = g1;
    memo[slot].hash = h;
    return h;
}

/* Tenkaichi Budokai Online: its pictures (include/menu/tbo_art.h). The game draws one as a sprite whose TEX0 has the
   reserved format TBO_PSM and the picture's number in CBP (src/menu/port_tbo.c); it is read from tbo/ui/<name>.png
   next to the program the first time and kept, at the PNG's own size, so it is drawn at full resolution and in the
   game's own order. */
#include "../../../include/menu/tbo_art.h"
#define TBO_NAME(id, name) name,
static const char *const kTboNames[TBO_ART_COUNT] = {TBO_ART_LIST(TBO_NAME)};
#undef TBO_NAME
static GsTex sTboTex[TBO_ART_COUNT];
static unsigned char sTboMissing[TBO_ART_COUNT]; /* not found or not readable: not looked for again */

/* Makes a texture of RGBA pixels (the GS's alpha) with its smaller copies, each half the one before, averaged by
   2 x 2: these pictures are mostly shown smaller than they are (letters, the crest), and one sample of the full
   picture per pixel shimmers. Takes `px`; 0 if no texture could be had. */
static GsTex tbo_upload(uint32_t *px, uint32_t w, uint32_t h) {
    uint32_t *lv[12];
    uint32_t lw[12], lh[12], x, y;
    int levels = 1, k;
    GsTex tex;

    lv[0] = px;
    lw[0] = w;
    lh[0] = h;
    while (px != NULL && levels < 12 && (lw[levels - 1] > 1 || lh[levels - 1] > 1)) {
        uint32_t pw = lw[levels - 1], ph = lh[levels - 1], nw = pw > 1 ? pw / 2 : 1, nh = ph > 1 ? ph / 2 : 1;
        uint32_t *src = lv[levels - 1], *dst = malloc((size_t)nw * nh * 4);
        if (dst == NULL) {
            break;
        }
        for (y = 0; y < nh; y++) {
            for (x = 0; x < nw; x++) {
                uint32_t x0 = x * 2 < pw ? x * 2 : pw - 1, x1 = x * 2 + 1 < pw ? x * 2 + 1 : pw - 1;
                uint32_t y0 = y * 2 < ph ? y * 2 : ph - 1, y1 = y * 2 + 1 < ph ? y * 2 + 1 : ph - 1;
                uint32_t c[4] = {src[y0 * pw + x0], src[y0 * pw + x1], src[y1 * pw + x0], src[y1 * pw + x1]}, out = 0, ch;
                uint32_t aw = 0;
                for (k = 0; k < 4; k++) {
                    aw += c[k] >> 24;
                }
                for (ch = 0; ch < 24; ch += 8) { /* colour weighted by alpha: no dark rims round what is cut out */
                    uint32_t sum = 0;
                    for (k = 0; k < 4; k++) {
                        sum += ((c[k] >> ch) & 0xFF) * ((c[k] >> 24) + (aw == 0 ? 1 : 0));
                    }
                    out |= (aw != 0 ? sum / aw : sum / 4) << ch;
                }
                dst[y * nw + x] = out | ((aw + 2) / 4) << 24;
            }
        }
        lv[levels] = dst;
        lw[levels] = nw;
        lh[levels] = nh;
        levels++;
    }
    if (px != NULL && sBackend->texSlotsLeft() < levels) {
        for (k = 1; k < levels; k++) {
            free(lv[k]);
        }
        levels = 1;
    }
    tex = px != NULL ? sBackend->texCreate(w, h, GS_TEXFMT_RGBA8, levels) : 0;
    if (tex == 0) {
        for (k = 0; k < levels; k++) {
            free(lv[k]);
        }
        return 0;
    }
    for (k = 0; k < levels; k++) {
        sBackend->texUpload(tex, k, lw[k], lh[k], GS_TEXFMT_RGBA8, lv[k], lw[k] * lh[k] * 4);
    }
    return tex;
}

/* The lines of letters (gs/tbo_text.c): each place's texture and what it shows; a texture drawn in this frame is
   kept until the next (the line changed under it: the old one is shown once more). */
extern uint32_t TboText_Version(uint32_t id);
extern uint32_t *TboText_Pixels(uint32_t id, uint32_t *version, uint32_t *w, uint32_t *h);
static struct {
    GsTex tex;
    uint32_t version, frame;
} sTboText[TBO_TEXT_SLOTS];

static GsTex tbo_text_texture(uint32_t id) {
    uint32_t slot = id - TBO_TEXT_BASE, version = TboText_Version(id), w, h, *px;
    GsTex tex;

    if (sTboText[slot].tex != 0 && (sTboText[slot].version == version || sTboText[slot].frame == gGsFrame)) {
        sTboText[slot].frame = gGsFrame;
        return sTboText[slot].tex;
    }
    if (sBackend->texSlotsLeft() <= 0) {
        return sTboText[slot].tex != 0 ? sTboText[slot].tex : gsWhite;
    }
    px = TboText_Pixels(id, &version, &w, &h);
    tex = px != NULL ? tbo_upload(px, w, h) : 0;
    if (tex == 0) {
        return sTboText[slot].tex != 0 ? sTboText[slot].tex : gsWhite;
    }
    if (sTboText[slot].tex != 0) {
        sBackend->texDestroy(sTboText[slot].tex);
    }
    sTboText[slot].tex = tex;
    sTboText[slot].version = version;
    sTboText[slot].frame = gGsFrame;
    return tex;
}

static GsTex tbo_texture(uint32_t id) {
    char path[1024];
    SDL_Surface *png, *rgba;
    uint32_t *px, w, h, x, y;
    GsTex tex;
    const char *base;

    if (id >= TBO_TEXT_BASE && id < TBO_TEXT_BASE + TBO_TEXT_SLOTS) {
        return tbo_text_texture(id);
    }
    if (id >= TBO_ART_COUNT || sTboMissing[id]) {
        return gsWhite;
    }
    if (sTboTex[id] != 0) {
        return sTboTex[id];
    }
    if (sBackend->texSlotsLeft() <= 0) {
        return gsWhite; /* (no room this frame: the next one tries again) */
    }
    base = SDL_GetBasePath();
    snprintf(path, sizeof(path), "%stbo/ui/%s.png", base != NULL ? base : "", kTboNames[id]);
    png = SDL_LoadPNG(path);
    if (png == NULL) {
        snprintf(path, sizeof(path), "tbo/ui/%s.png", kTboNames[id]);
        png = SDL_LoadPNG(path);
    }
    if (png == NULL) { /* a source checkout: the pictures where they are kept (port/tbo/ui) */
        snprintf(path, sizeof(path), "port/tbo/ui/%s.png", kTboNames[id]);
        png = SDL_LoadPNG(path);
    }
    rgba = png != NULL ? SDL_ConvertSurface(png, SDL_PIXELFORMAT_RGBA32) : NULL;
    if (png != NULL) {
        SDL_DestroySurface(png);
    }
    if (rgba == NULL) {
        fprintf(stderr, "bt3: tbo: cannot read %s\n", path);
        sTboMissing[id] = 1;
        return gsWhite;
    }
    w = (uint32_t)rgba->w;
    h = (uint32_t)rgba->h;
    px = malloc((size_t)w * h * 4);
    for (y = 0; px != NULL && y < h; y++) {
        const uint8_t *row = (const uint8_t *)rgba->pixels + (size_t)y * rgba->pitch;
        for (x = 0; x < w; x++) {
            const uint8_t *c = row + x * 4;
            uint32_t a = ((uint32_t)c[3] * 128 + 127) / 255; /* the GS's alpha: 0x80 is opaque */
            px[y * w + x] = (uint32_t)c[0] | ((uint32_t)c[1] << 8) | ((uint32_t)c[2] << 16) | (a << 24);
            /* the window: its inside is bands of two teals, which fall anywhere under the lines at the sizes it is
               drawn (src/menu/port_tbo.c, Tb_Panel). Every teal pixel is the darker one; the frame (grey, nearly
               black) is not teal and stays, its round corners with it. */
            if (id == TBO_KIT_WINDOW && c[3] == 255 && c[0] < 60 && c[1] >= 60 && c[1] <= 125 && c[2] + 10 >= c[1] && c[2] <= c[1] + 15) {
                px[y * w + x] = 27u | (86u << 8) | (92u << 16) | (a << 24);
            }
        }
    }
    SDL_DestroySurface(rgba);
    tex = tbo_upload(px, w, h);
    if (tex == 0) {
        return gsWhite;
    }
    sTboTex[id] = tex;
    fprintf(stderr, "bt3: tbo: %s (%ux%u)\n", kTboNames[id], (unsigned)w, (unsigned)h);
    return tex;
}

/* GS memory -> an RGBA texture for the current TEX0 (alpha as stored: 0x80 is opaque). The back end makes
   the texture and takes the decoded pixels (freed after it has uploaded them). */
extern unsigned Port_Beta8TraceEpoch(void);
extern void Port_Beta8TraceTexture(unsigned,unsigned long long,unsigned,const void*,unsigned,int);
static const uint8_t offset8[16][16]={
{0,4,16,20,32,36,48,52,2,6,18,22,34,38,50,54},
{8,12,24,28,40,44,56,60,10,14,26,30,42,46,58,62},
{33,37,49,53,1,5,17,21,35,39,51,55,3,7,19,23},
{41,45,57,61,9,13,25,29,43,47,59,63,11,15,27,31},
{96,100,112,116,64,68,80,84,98,102,114,118,66,70,82,86},
{104,108,120,124,72,76,88,92,106,110,122,126,74,78,90,94},
{65,69,81,85,97,101,113,117,67,71,83,87,99,103,115,119},
{73,77,89,93,105,109,121,125,75,79,91,95,107,111,123,127},
{128,132,144,148,160,164,176,180,130,134,146,150,162,166,178,182},
{136,140,152,156,168,172,184,188,138,142,154,158,170,174,186,190},
{161,165,177,181,129,133,145,149,163,167,179,183,131,135,147,151},
{169,173,185,189,137,141,153,157,171,175,187,191,139,143,155,159},
{224,228,240,244,192,196,208,212,226,230,242,246,194,198,210,214},
{232,236,248,252,200,204,216,220,234,238,250,254,202,206,218,222},
{193,197,209,213,225,229,241,245,195,199,211,215,227,231,243,247},
{201,205,217,221,233,237,249,253,203,207,219,223,235,239,251,255}};
static const uint16_t offset4[16][32]={
{0,8,32,40,64,72,96,104,2,10,34,42,66,74,98,106,4,12,36,44,68,76,100,108,6,14,38,46,70,78,102,110},
{16,24,48,56,80,88,112,120,18,26,50,58,82,90,114,122,20,28,52,60,84,92,116,124,22,30,54,62,86,94,118,126},
{65,73,97,105,1,9,33,41,67,75,99,107,3,11,35,43,69,77,101,109,5,13,37,45,71,79,103,111,7,15,39,47},
{81,89,113,121,17,25,49,57,83,91,115,123,19,27,51,59,85,93,117,125,21,29,53,61,87,95,119,127,23,31,55,63},
{192,200,224,232,128,136,160,168,194,202,226,234,130,138,162,170,196,204,228,236,132,140,164,172,198,206,230,238,134,142,166,174},
{208,216,240,248,144,152,176,184,210,218,242,250,146,154,178,186,212,220,244,252,148,156,180,188,214,222,246,254,150,158,182,190},
{129,137,161,169,193,201,225,233,131,139,163,171,195,203,227,235,133,141,165,173,197,205,229,237,135,143,167,175,199,207,231,239},
{145,153,177,185,209,217,241,249,147,155,179,187,211,219,243,251,149,157,181,189,213,221,245,253,151,159,183,191,215,223,247,255},
{256,264,288,296,320,328,352,360,258,266,290,298,322,330,354,362,260,268,292,300,324,332,356,364,262,270,294,302,326,334,358,366},
{272,280,304,312,336,344,368,376,274,282,306,314,338,346,370,378,276,284,308,316,340,348,372,380,278,286,310,318,342,350,374,382},
{321,329,353,361,257,265,289,297,323,331,355,363,259,267,291,299,325,333,357,365,261,269,293,301,327,335,359,367,263,271,295,303},
{337,345,369,377,273,281,305,313,339,347,371,379,275,283,307,315,341,349,373,381,277,285,309,317,343,351,375,383,279,287,311,319},
{448,456,480,488,384,392,416,424,450,458,482,490,386,394,418,426,452,460,484,492,388,396,420,428,454,462,486,494,390,398,422,430},
{464,472,496,504,400,408,432,440,466,474,498,506,402,410,434,442,468,476,500,508,404,412,436,444,470,478,502,510,406,414,438,446},
{385,393,417,425,449,457,481,489,387,395,419,427,451,459,483,491,389,397,421,429,453,461,485,493,391,399,423,431,455,463,487,495},
{401,409,433,441,465,473,497,505,403,411,435,443,467,475,499,507,405,413,437,445,469,477,501,509,407,415,439,447,471,479,503,511}};

/* Preserve native PS2 layout and palette. One address translation per
   256-byte GS block. For narrow/short textures visit only valid texels. */
static void indexed_blocks(uint32_t *px, const uint32_t *pal, unsigned bp, unsigned bw,
                           unsigned psm, unsigned w, unsigned h) {
    const unsigned step=psm==0x13?16:32;
    for(unsigned y=0;y<h;y+=16) for(unsigned x=0;x<w;x+=step){
        const uint8_t *block=Gs_BlockPtr(bp,bw,psm,x,y);
        unsigned cols=w-x<step?w-x:step, rows=h-y<16?h-y:16;
        for(unsigned r=0;r<rows;r++) {
            uint32_t *dst=px+(y+r)*w+x;
            if(psm==0x13){
                for(unsigned c=0;c<cols;c++) dst[c]=pal[block[offset8[r][c]]];
            }else{
                for(unsigned c=0;c<cols;c++){
                    unsigned a=offset4[r][c];
                    dst[c]=pal[(block[a>>1]>>((a&1)*4))&15];
                }
            }
        }
    }
    static int check=-1;
    if(check<0)check=getenv("BT3_CHECK_INDEXED")!=NULL;
    if(check){
        static unsigned counted[2];
        for(unsigned y=0;y<h;y++)for(unsigned x=0;x<w;x++)
            if(px[y*w+x]!=pal[Gs_VramRead(bp,bw,psm,x,y)]){
                fprintf(stderr,"texdiag mismatch %u %u %u %u %u\n",psm,w,h,x,y);abort();
            }
        if((++counted[psm-19]%256)==1)
            fprintf(stderr,"texdiag verified format=%u count=%u\n",psm,counted[psm-19]);
    }
}
static GsTex texture_get(int ctx) {
    extern unsigned long long Port_Fx_GetSurfaceState(int);
    unsigned long long bloodState=ctx==0?Port_Fx_GetSurfaceState(sBloodActor):0;
    uint64_t t0 = gGs.tex0[ctx] & 0x1FFFFFFFFFFFFFFFull, texa = gGs.texa;
    uint32_t tbp = t0 & 0x3FFF, tbw = (t0 >> 14) & 0x3F, psm = (t0 >> 20) & 0x3F, tw = 1u << ((t0 >> 26) & 15), th = 1u << ((t0 >> 30) & 15);
    uint32_t cbp = (t0 >> 37) & 0x3FFF, cpsm = (t0 >> 51) & 15;
    uint32_t bits = (uint32_t)Gs_PsmBits(psm), gen = 0, pages, i, x, y, *px;
    unsigned traceEpoch=Port_Beta8TraceEpoch();
    Tex *t;
    uint64_t tex_t0;
    TexPackImage pack;
    uint32_t packMaxAlpha = 255, rw = tw, rh = th;
    int packFormat = GS_TEXFMT_RGBA8, replaced = 0, menuText = 0, sharedText = 0, battleText = 0;

    if (tw > 1024) { tw = 1024; }
    if (th > 1024) { th = 1024; }
    rw = tw; rh = th;
    pages = ((tbw ? tbw : 1) * 64 * th * (bits == 24 ? 32 : bits) / 8 + 8191) / 8192;
    /* `gen` identifies the CONTENT: a hash over the pages the texture and its palette occupy */
    static struct PageRun {uint32_t frame,base,n,hash,stamp[65];} runs[64];
    uint32_t page0=tbp/32;
    struct PageRun *run=&runs[page0&63];
    int fit=pages>=2 && pages<65 && page0+pages<512;
    if(fit && run->frame==gGsFrame && run->base==page0 && run->n==pages &&
       !memcmp(run->stamp,gGsPageGen+page0,(pages+1)*4))gen=run->hash;
    else {
    for (i = 0; i <= pages; i++) {
        gen = (gen ^ Gs_PageHash(tbp / 32 + i)) * 16777619u + i;
    }
     if(fit){
      run->frame=gGsFrame;run->base=page0;run->n=pages;run->hash=gen;
      memcpy(run->stamp,gGsPageGen+page0,(pages+1)*4);
     }
    }
    if (bits <= 8) {
        gen = (gen ^ clut_hash(cbp, cpsm, bits == 8 ? 256 : 16)) * 16777619u;
    }
    /* Font replacements follow their settings and resolution. A new label catalog also refreshes cached Battle
       texture identities when the artwork is still on "Original". */
    gen ^= MenuText_TexKey((int)tw, (int)th, bits <= 8, (int)tbp, (int)cbp, MenuText_RasterScale(SCALE));
    if (sTexPackOn && TexPack_Count() != 0) {
        gen ^= 0x5BD1E995u; /* with the pack and without it are different textures: switching it takes effect at once */
    }
    /* Review identity isolation also forces an uncached decode for each
     * actor/part so its actual UV sheet can be inspected independently. */
    if(sBloodActor>=0&&sBloodActor<16&&sBloodPart>=0) {
        static int inspectPieces=-1;
        if(inspectPieces<0) inspectPieces=getenv("BT3_TEX_DUMP")!=NULL || getenv("BT3_BLOOD_SURFACE_DUMP")!=NULL;
        unsigned piece=sBloodPart+1;
        if(!inspectPieces && !traceEpoch && sBloodActor<10) {
            int profile=(bloodState>>8)&255;
            if(ctx==0 && bits==4 && (!profile || !(bloodState&3) ||
                (!blood_family_face_sheet(sBloodPart,tw,th) && !blood_recipe_hash(profile,sBloodPart,tw,th))))
                piece=514;
            else if(ctx==1 && !bloodState)
                piece=513;
        }
        gen^=(uint32_t)(sBloodActor+1)*0x9E3779B9u^piece*0x85EBCA6Bu;
    }
    gen^=(uint32_t)bloodState*0x27D4EB2Du^(uint32_t)(bloodState>>32)*0x165667B1u;
    if (sLast != NULL && sLast->tex0 == t0 && sLast->texa == texa && sLast->gen == gen) {
        sLast->last = gGsFrame;
        if(traceEpoch)Port_Beta8TraceTexture(traceEpoch,t0,gen,NULL,0,1);
        return sLast->tex; /* the common case: the same texture as the previous primitive */
    }
    {
        uint32_t h = tex_bucket(t0, texa, gen);
        while (sTexBucket[h] != 0) {
            Tex *c = &sTex[sTexBucket[h] - 1];
            if (c->tex0 == t0 && c->texa == texa && c->gen == gen) {
                c->last = gGsFrame;
                sLast = c;
                if(traceEpoch)Port_Beta8TraceTexture(traceEpoch,t0,gen,NULL,0,1);
                return c->tex;
            }
            h = (h + 1) & (TEX_BUCKETS - 1);
        }
    }
    if (sBackend->texSlotsLeft() <= 0) {
        return gsWhite;
    }
    if (gsTexCount == MAX_TEX) {
        /* full: drop everything not used for two seconds (or, failing that, not used this frame) in one sweep */
        unsigned keep = gGsFrame > 120 ? gGsFrame - 120 : 0;
        int pass, n;
        for (pass = 0; pass < 2 && gsTexCount == MAX_TEX; pass++, keep = gGsFrame) {
            for (n = 0, i = 0; i < (uint32_t)gsTexCount; i++) {
                if (sTex[i].last >= keep) {
                    sTex[n++] = sTex[i];
                } else {
                    sBackend->texDestroy(sTex[i].tex);
                }
            }
            gsTexCount = n;
        }
        sLast = NULL;
        memset(sTexBucket, 0, sizeof(sTexBucket));
        for (i = 0; i < (uint32_t)gsTexCount; i++) {
            uint32_t h = tex_bucket(sTex[i].tex0, sTex[i].texa, sTex[i].gen);
            while (sTexBucket[h] != 0) {
                h = (h + 1) & (TEX_BUCKETS - 1);
            }
            sTexBucket[h] = (uint16_t)(i + 1);
        }
        if (gsTexCount == MAX_TEX) {
            return gsWhite; /* this one frame uses more textures than the cache holds */
        }
    }
    tex_t0 = gpu_now();
    /* a texture pack's replacement for this texture, if there is one (gs_texpack.c) */
    if ((sTexPackOn && TexPack_Count() != 0) || TexPack_Dumping() || (TexPack_AutoHD() && sBloodActor >= 0)) {
        const char *path = TexPack_Lookup(tbp, tbw, psm, tw, th, (uint32_t)((t0 >> 34) & 1), cbp, cpsm, &packMaxAlpha);
        if (!sTexPackOn) { path = NULL; } /* dumping only */
        if (path != NULL && TexPack_Load(path, &pack)) {
            packFormat = pack.format & 3;
            if (sBackend->texSlotsLeft() >= pack.levels) {
                replaced = 1;
                gGpuTexReplaced++;
                rw = pack.w;
                rh = pack.h;
            } else {
                TexPack_Free(&pack);
            }
        }
    }
    /* A texture pack still uses the game's source pixels to identify Battle text for widescreen geometry. */
    px = !replaced || MenuText_MayHaveBattleTexture((int)tw, (int)th, bits <= 8) ?
         malloc((size_t)tw * th * 4) : NULL;
    if (!replaced && px == NULL) { return gsWhite; }
    if (px && (bits==8 || bits==4)) {
        uint32_t palette[256];
        unsigned entries=bits==8 ? 256 : 16;
        for (unsigned index=0; index<entries; ++index) {
            unsigned n=bits==8 ? (index&0xe7)|((index&8)<<1)|((index&16)>>1) : index;
            unsigned col=bits==8 ? n&15 : n&7, row=bits==8 ? n>>4 : n>>3;
            palette[index]=Gs_Expand(Gs_VramRead(cbp,1,cpsm,col,row),cpsm);
        }
        if (!replaced && ctx==1 && tbp==0x3d40 && tbw==4 && psm==0x13 && tw==256 && th==256) {
            static uint8_t raw[65536], indices[65536];
            static int valid;
            const uint8_t *src=Gs_BlockPtr(tbp,tbw,psm,0,0);
            if(!valid || memcmp(raw,src,sizeof(raw))) {
                memcpy(raw,src,sizeof(raw));
                for(y=0;y<th;y++) for(x=0;x<tw;x++) indices[y*tw+x]=Gs_VramRead(tbp,tbw,psm,x,y);
                valid=1;
            }
            for(i=0;i<65536;i++) px[i]=palette[indices[i]];
        } else if(psm==0x13 || psm==0x14) {
            indexed_blocks(px,palette,tbp,tbw,psm,tw,th);
        } else {
            for(y=0;y<th;y++) for(x=0;x<tw;x++) px[y*tw+x]=palette[Gs_VramRead(tbp,tbw,psm,x,y)];
        }
    } else if (px) {
        for(y=0;y<th;y++) for(x=0;x<tw;x++) px[y*tw+x]=Gs_Expand(Gs_VramRead(tbp,tbw,psm,x,y),psm);
    }
    if(traceEpoch)Port_Beta8TraceTexture(traceEpoch,t0,gen,px,px?tw*th*4:0,0);
    if(px&&!replaced&&(TexPack_Dumping()||(TexPack_AutoHD()&&sBloodActor>=0)))TexPack_Dump(px,tw,th); /* texture dump / automatic HD of the fighters (gs_texpack.h) */
    if(px&&!replaced&&sBloodActor>=0&&sBloodActor<16&&sBloodPart>=0&&sBloodPart<64) {
        const char *dir=getenv("BT3_BLOOD_SURFACE_DUMP");
        static uint64_t seen[16];uint64_t bit=UINT64_C(1)<<sBloodPart;
        if(dir&&!(seen[sBloodActor]&bit)&&tw>16&&th>16){
            char file[640];SDL_Surface *surface;
            seen[sBloodActor]|=bit;
            snprintf(file,sizeof(file),"%s/actor%d-part%d-%ux%u.png",dir,sBloodActor,sBloodPart,tw,th);
            surface=SDL_CreateSurfaceFrom(tw,th,SDL_PIXELFORMAT_RGBA32,px,tw*4);
            if(surface){SDL_SavePNG(surface,file);SDL_DestroySurface(surface);}
            fprintf(stderr,"bt3: blood surface actor%d part%d ctx%d tex%llx %ux%u\n",sBloodActor,sBloodPart,ctx,(unsigned long long)t0,tw,th);
        }
    }
    if(px&&!replaced&&bloodState){
        int painted=blood_surface_apply(px,tw,th,bloodState,sBloodPart);
        static unsigned logged[16][64];unsigned level=bloodState&3;
        if(painted&&sBloodActor>=0&&sBloodActor<16&&sBloodPart>=0&&sBloodPart<64&&!(logged[sBloodActor][sBloodPart]&(1u<<level))){
            logged[sBloodActor][sBloodPart]|=1u<<level;
            fprintf(stderr,"bt3: blood surface painted actor%d part%d level%u pixels%d\n",sBloodActor,sBloodPart,level,painted);
        }
    }
    if (px != NULL) {
        battleText = MenuText_IsBattleTexture((const uint8_t *)px, (int)tw, (int)th, bits <= 8);
    }
    if (replaced) {
        free(px);
        px = NULL;
    }
    if (!replaced && px != NULL) {
        int mw, mh;
        uint64_t font_t0 = gpu_now();
        int textScale = MenuText_RasterScale(SCALE);
        uint8_t *text = MenuText_RenderGlyphs((uint8_t *)px, (int)tw, (int)th, (int)tbp, (int)cbp, textScale, &mw, &mh);
        sharedText = text != NULL;
        if (text == NULL) { text = MenuText_Render((uint8_t *)px, (int)tw, (int)th, bits <= 8, textScale, &mw, &mh); }
        if (text != NULL) {
            free(px);
            px = (uint32_t *)text;
            rw = (uint32_t)mw; rh = (uint32_t)mh;
            menuText = 1;
        }
        if (getenv("BT3_FONT_LOG") != NULL) { /* what a font setting costs: every decoded texture, and the time the text took */
            fprintf(stderr, "font: frame %u: %ux%u %s %.3f ms\n", gGsFrame, (unsigned)tw, (unsigned)th, text != NULL ? "drawn" : "left",
                    (double)(gpu_now() - font_t0) / 1e6);
        }
    }
    gGpuTexNs += gpu_now() - tex_t0;
    t = &sTex[gsTexCount];
    t->tex = replaced ? sBackend->texCreate(rw, rh, packFormat, pack.levels) : sBackend->texCreate(rw, rh, GS_TEXFMT_RGBA8, 1);
    if (t->tex == 0) {
        free(px);
        if (replaced) {
            TexPack_Free(&pack);
        }
        return gsWhite;
    }
    if (replaced) {
        int level;
        for (level = 0; level < pack.levels; level++) {
            uint32_t lw = pack.w >> level ? pack.w >> level : 1, lh = pack.h >> level ? pack.h >> level : 1;
            void *buf = malloc(pack.bytes[level]);
            memcpy(buf, pack.data[level], pack.bytes[level]);
            sBackend->texUpload(t->tex, level, lw, lh, packFormat, buf, pack.bytes[level]);
        }
        TexPack_Free(&pack);
    } else {
        if (getenv("BT3_TEX_DUMP") != NULL) { /* every texture as it is decoded, raw RGBA with a small header (looking at the game's art) */
            static unsigned n;
            char name[600];
            FILE *df;
            snprintf(name, sizeof(name), "%s/tex_%05u_f%06u_%ux%u.rgba", getenv("BT3_TEX_DUMP"), n++, gGsFrame, (unsigned)rw, (unsigned)rh);
            df = fopen(name, "wb");
            if (df != NULL) {
                fwrite(px, 1, (size_t)rw * rh * 4, df);
                fclose(df);
            }
        }
        sBackend->texUpload(t->tex, 0, rw, rh, GS_TEXFMT_RGBA8, px, rw * rh * 4);
    }
    gsTexCount++;
    {
        uint32_t h = tex_bucket(t0, texa, gen);
        while (sTexBucket[h] != 0) {
            h = (h + 1) & (TEX_BUCKETS - 1);
        }
        sTexBucket[h] = (uint16_t)gsTexCount;
    }
    gGpuNewTex++;
    gGpuNewTexPixels += rw * rh;
    sLast = t;
    t->tex0 = t0;
    t->texa = texa;
    t->gen = gen;
    t->last = gGsFrame;
    t->replaced = replaced ? 1 : sharedText ? 3 : menuText ? 2 : 0;
    t->battleText = battleText;
    t->ow = tw;
    t->oh = th;
    t->rw = rw;
    t->rh = rh;
    t->amax = replaced ? packMaxAlpha : 255u;
    return t->tex;
}

/* A 256-colour table at `cbp` (32-bit, the GS's index order undone) as a 256 x 1 texture; alpha as stored. */
static GsTex clut_texture(uint32_t cbp) {
    uint32_t px[256], hash = 2166136261u, i;
    GsTex tex;
    uint32_t *upload;
    int k, old = 0;

    for (i = 0; i < 256; i++) {
        uint32_t n = (i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1);
        px[i] = Gs_VramRead(cbp, 1, 0, n & 15, n >> 4);
        hash = (hash ^ px[i]) * 16777619u;
    }
    for (k = 0; k < MAX_CLUTS; k++) {
        if (sCluts[k].tex != 0 && sCluts[k].hash == hash) {
            sCluts[k].last = gGsFrame;
            return sCluts[k].tex;
        }
        if (sCluts[k].tex == 0 || sCluts[k].last < sCluts[old].last) {
            old = sCluts[k].tex == 0 && sCluts[old].tex == 0 ? old : k;
        }
    }
    if (sBackend->texSlotsLeft() <= 0 || (sCluts[old].tex != 0 && sCluts[old].last == gGsFrame)) {
        return 0;
    }
    if (sCluts[old].tex != 0) {
        sBackend->texDestroy(sCluts[old].tex);
    }
    upload = malloc(sizeof(px));
    memcpy(upload, px, sizeof(px));
    tex = sBackend->texCreate(256, 1, GS_TEXFMT_RGBA8, 1);
    if (tex == 0) {
        free(upload);
        return 0;
    }
    sBackend->texUpload(tex, 0, 256, 1, GS_TEXFMT_RGBA8, upload, sizeof(px));
    sCluts[old].tex = tex;
    sCluts[old].hash = hash;
    sCluts[old].last = gGsFrame;
    return tex;
}

/* ((A - B) * C >> 7) + D as the pipeline key's blend bits: ks * Cs + kd * Cd with ks, kd from
   {0, 1, C, -C, 1 - C, 1 + C}. Each of A, B, D is source, destination or zero, so bit i of A/B decides
   which side is scaled. Returns the key of pure GS state (bits 0..8); the back end turns it back into
   blend factors. k[i]: 0 nothing, 1 one, 2 C, 3 -C, 4 1 - C, 5 1 + C; i = 0 source, 1 destination. */
static uint32_t blend_key(uint64_t alpha, int abe) {
    int A = alpha & 3, B = (alpha >> 2) & 3, C = (alpha >> 4) & 3, D = (alpha >> 6) & 3, k[2], i;

    if (!abe) {
        return 0;
    }
    for (i = 0; i < 2; i++) {
        int c = (A == i) - (B == i), one = D == i;
        k[i] = c == 0 ? one : c > 0 ? (one ? 5 : 2) : (one ? 4 : 3);
    }
    return 1u | (uint32_t)k[0] << 1 | (uint32_t)k[1] << 4 | (uint32_t)C << 7;
}

/* The pipeline a draw uses: everything a pipeline depends on is in the key (the back end makes and caches
   one pipeline per key, so this is pure GS state -> an index):
   bits 0..8 blend, 10..11 depth test, 12 depth write, 13..14 topology, 16..19 colour write mask,
   20..21 vertices: 0 GS vertices, 1 program 0, 2 program 4, 3 program 6, 22 full-screen table pass,
   23 the fragment shader without its own depth output, 24 flat-shadow stencil mask. */
static int pipeline_get(int ctx, int topo, int vu, int shadow) {
    uint64_t test = gGs.test[ctx], zb = gGs.zbuf[ctx];
    int zte = (test >> 16) & 1, ztst = (test >> 17) & 3, zwrite = !((zb >> 32) & 1);
    uint32_t bkey, key, wmask, m = (uint32_t)(gGs.frame[ctx] >> 32);

    bkey = blend_key(gGs.alpha[ctx], (int)((gGs.prim >> 6) & 1));
    if (!zte) {
        ztst = 1;
    }
    /* FRAME.FBMSK, in the whole-channel forms ordinary drawing uses (alpha only, everything but alpha, ...):
       a channel whose eight mask bits are all set is not written. Partial masks are not representable. */
    wmask = ((m & 0xFF) != 0xFF ? GS_CC_R : 0) | ((m & 0xFF00) != 0xFF00 ? GS_CC_G : 0) |
            ((m & 0xFF0000) != 0xFF0000 ? GS_CC_B : 0) | ((m & 0xFF000000u) != 0xFF000000u ? GS_CC_A : 0);
    key = bkey | (uint32_t)ztst << 10 | (uint32_t)zwrite << 12 | (uint32_t)topo << 13 | wmask << 16 | (uint32_t)vu << 20 |
          (uint32_t)shadow << 24;
    {   /* Bit 23: the fragment shader without its own depth output (gsnz.frag; see the end of gs.frag for why
           writing depth in the shader costs). Taken where it changes nothing: a draw that does not write depth
           and tests with "greater or equal" (or not at all). What is in the depth buffer was written through
           the other shader, so it is whole numbers; and z >= N is the same as floor(z) >= N for a whole N.
           ("Greater" is not the same: N + 0.5 > N but floor(N + 0.5) > N is not. Those keep the full shader, and
           so does everything that writes depth.) Measured on an integrated chip at 2x in a fight: 112 pictures a
           second before the depth output existed (0.1.24), 82 with it on every draw (0.1.25 to 0.1.30), and
           with this rule see docs/port/README.md. BT3_NZ=0: every draw with the full shader again (to compare). */
        static int nz = -1;
        if (nz < 0) { nz = getenv("BT3_NZ") != NULL ? atoi(getenv("BT3_NZ")) : 1; }
        if (nz && !zwrite && ztst != 3 && vu != 4) {
            key |= 1u << 23;
        }
    }
    if (vu == 4) { /* asked for by depth_clut: the table pass, which only depends on blending and the write mask */
        key = bkey | wmask << 16 | 1u << 22;
    }
    {
        /* The back end finds a pipeline by going through all it has made (some hundreds) and is asked once for
           every primitive: 6% of a fight frame's processor time in a profile. The answer is remembered here by
           key. A pipeline keeps its number for the whole run (they are only ever added), so nothing goes stale. */
        static struct { uint32_t key; int idx; } cache[4096]; /* idx + 1; 0 = empty */
        uint32_t h = (key * 2654435761u) >> 20;
        int i;
        if (cache[h].idx != 0 && cache[h].key == key) {
            return cache[h].idx - 1;
        }
        i = sBackend->pipeGet(key);
        if (i >= 0) {
            cache[h].key = key;
            cache[h].idx = i + 1;
        }
        return i;
    }
}

/* The shared target table's entry for a frame-buffer address. The attachments are the back end's: a new
   slot asks it to make them (GsBackend.targetEnsure), an evicted one to release them (targetDrop). */
int GsDraw_TargetGet(uint32_t fbp, int create) {
    int i, slot;

    for (i = 0; i < gsTargetCount; i++) {
        if (gsTargets[i].fbp == fbp) {
            gsTargets[i].last = gGsFrame;
            return i;
        }
    }
    if (!create) {
        return -1;
    }
    slot = gsTargetCount;
    if (gsTargetCount == MAX_TARGETS) {
        /* Every buffer address the game has ever drawn to holds three large textures. The menus and each stage
           use their own set, so one that has not been touched for two seconds gives its slot to the new one. */
        slot = -1;
        for (i = 0; i < gsTargetCount; i++) {
            if (gsTargets[i].last + 120 < gGsFrame && (slot < 0 || gsTargets[i].last < gsTargets[slot].last)) {
                slot = i;
            }
        }
        if (slot < 0) {
            return -1;
        }
        sBackend->targetDrop(slot);
    }
    sBackend->targetEnsure(slot);
    gsTargets[slot].fbp = fbp;
    gsTargets[slot].cleared = 0;
    gsTargets[slot].draws = 0;
    gsTargets[slot].stale = 0;
    gsTargets[slot].gen = 0;
    gsTargets[slot].last = gGsFrame;
    if (slot == gsTargetCount) {
        gsTargetCount++;
    }
    return slot;
}

static int pipeline_get(int ctx, int topo, int vu, int shadow);

/* GfxPost_DrawDepthClut as one full-screen pass (the game sends 16 strips; they become one draw). */
static void depth_clut(int ctx) {
    uint64_t sc = gGs.scissor[ctx];
    uint32_t wm = (uint32_t)(gGs.frame[ctx] >> 32);
    GsDraw d, *last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;

    if (gsDrawCount == MAX_DRAWS) {
        return;
    }
    memset(&d, 0, sizeof(d));
    d.native = 3;
    d.src = gsDepthByteIsFog ? 0 : 1;
    d.target = GsDraw_TargetGet((uint32_t)(gGs.frame[ctx] & 0x1FF), 0);
    /* switched off by the user: the passes that colour the picture (the ones that only write alpha feed the glow) */
    if (d.target < 0 || ((gsFxOff & 4) && d.src == 0 && wm != 0x00FFFFFFu)) {
        return;
    }
    {
        uint32_t cbp = (uint32_t)((gGs.tex0[ctx] >> 37) & 0x3FFF);
        if (cbp == 0x3E8C) {
            return; /* the outline's own passes: the outline is drawn natively at its marker (outline.frag) */
        }
        if (cbp == 0x3E94 && (gsFxOff & 2)) {
            return; /* the see-through tint, switched off */
        }
    }
    d.tex = clut_texture((uint32_t)((gGs.tex0[ctx] >> 37) & 0x3FFF));
    if (d.tex == 0) {
        return;
    }
    d.pipeline = pipeline_get(ctx, 0, 4, 0);
    d.blendc = (float)((gGs.alpha[ctx] >> 32) & 0xFF) / 128.0f;
    d.misc[0] = ((gGs.zbuf[ctx] >> 24) & 15) == 0 ? 4294967295.0f : ((gGs.zbuf[ctx] >> 24) & 15) == 1 ? 16777215.0f : 65535.0f;
    d.scissor[0] = (int)(sc & 0x7FF) * SCALE;
    d.scissor[1] = (int)((sc >> 32) & 0x7FF) * SCALE;
    d.scissor[2] = ((int)((sc >> 16) & 0x7FF) + 1) * SCALE - d.scissor[0];
    d.scissor[3] = ((int)((sc >> 48) & 0x7FF) + 1) * SCALE - d.scissor[1];
    if (last != NULL && last->native == 3 && last->tex == d.tex && last->target == d.target && last->pipeline == d.pipeline && last->src == d.src) {
        return; /* the next strip of the same pass */
    }
    gsDraws[gsDrawCount++] = d;
}

static int draw_state(int ctx, int topo, int sprite, int vu, GsDraw *d, float *us, float *vs) {
    uint64_t prim = gGs.prim, t0 = gGs.tex0[ctx], test = gGs.test[ctx], cl = gGs.clamp[ctx], sc = gGs.scissor[ctx];
    int tme = (prim >> 4) & 1, src;
    float tw = (float)(1u << ((t0 >> 26) & 15)), th = (float)(1u << ((t0 >> 30) & 15));

    *us = *vs = 1.0f;
    /* Passes that only make sense on the PS2's memory layout are not drawn here: they belong to full-screen
       effects that get native versions (see docs/port/README.md). Dropped:
         - drawing through a 16-bit view of the frame buffer (the "channel shuffle" between halves of a pixel),
         - drawing INTO the depth buffer's memory as if it were a picture,
         - sampling the depth buffer's memory, or the top byte of a buffer as an 8-bit index (PSMT8H / T4HL / T4HH). */
    {
        uint32_t fpsm = (uint32_t)((gGs.frame[ctx] >> 24) & 0x3F), fbp = (uint32_t)(gGs.frame[ctx] & 0x1FF), zbp = (uint32_t)(gGs.zbuf[ctx] & 0x1FF);
        uint32_t tpsm = (uint32_t)((t0 >> 20) & 0x3F), tbp = (uint32_t)(t0 & 0x3FFF);
        sWholeFrame = tme && tpsm == 1 && sprite && tbp / 32 == zbp; /* the cross-fade's picture (below) */
        if (Gs_PsmBits(fpsm) != 16 && fbp == zbp && tme) {
            /* The two passes that fill the depth page's spare byte: from the frame's top byte through the fog
               ramp (GfxDepthFog_Draw), or a plain copy of the frame's alpha (GfxPost_CopyAlphaToDepth). */
            gsDepthByteIsFog = tpsm == 0x1B;
            if (tpsm != 0x1B) { /* the copy of the ids: taken now, read by the passes that follow */
                GsDraw c, *last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
                memset(&c, 0, sizeof(c));
                c.native = 4;
                c.target = GsDraw_TargetGet(tbp / 32, 0);
                if (c.target >= 0 && gsDrawCount < MAX_DRAWS && !(last != NULL && last->native == 4)) {
                    gsDraws[gsDrawCount++] = c;
                }
            }
        }
        if (Gs_PsmBits(fpsm) == 16 || fbp == zbp) {
            if (fbp != zbp && fbp != (uint32_t)gGsMainFbp) {
                /* A work buffer drawn through a 16-bit view (the outline's edge image): not drawable here, but
                   the game has now written the buffer, so whatever samples it next means this buffer and not the
                   stage textures that share its address. Without this the outline's later passes read those
                   textures as its mask whenever nothing else had drawn into the buffer since the last upload
                   (split screen: blocks of noise over the picture). */
                int t = GsDraw_TargetGet(fbp, 1);
                if (t >= 0) {
                    gsTargets[t].stale = 1;
                    gsTargets[t].cleared = 1;
                    gsTargets[t].gen = gGsPageGen[fbp & 511];
                }
            }
            gsSkipped++;
            return 0;
        }
        if (tme && sprite && tpsm == 0x1B && tbp / 32 == zbp) {
            depth_clut(ctx); /* that byte through a table over the screen: a native pass */
            gsSkipped++;
            return 0;
        }
        /* (Not the cross-fade of a fight's scenes: the frame the game read back is uploaded over the depth page as a
           24-bit picture and drawn from there over the new shot, stg_b.c ScrXfade_Draw. That is a picture like any
           other, taken from GS memory; the passes dropped here read the page as depth or as one of its bytes.) */
        if (tme && tpsm != TBO_PSM && !(tpsm == 1 && sprite && tbp / 32 == zbp) &&
            ((tpsm & 0x30) == 0x30 || tbp / 32 == zbp || tpsm == 0x1B || tpsm == 0x24 || tpsm == 0x2C)) {
            int t = GsDraw_TargetGet(fbp, 0);
            if (t >= 0 && fbp != (uint32_t)gGsMainFbp) {
                gsTargets[t].stale = 1; /* a work buffer missed a pass */
            }
            gsSkipped++;
            return 0;
        }
    }
    memset(d, 0, sizeof(*d));
    d->target = GsDraw_TargetGet((uint32_t)(gGs.frame[ctx] & 0x1FF), 1);
    if (d->target < 0) {
        return 0;
    }
    d->tex = gsWhite;
    if (!tme && sprite) {
        gsTargets[d->target].stale = 0; /* cleared by the game: what is drawn into it from here on is real */
    }
    if (tme && ((t0 >> 20) & 0x3F) == TBO_PSM) {
        d->tex = tbo_texture((uint32_t)((t0 >> 37) & 0x3FFF)); /* a Tenkaichi Budokai Online picture (above texture_get) */
    } else if (tme) {
        int kept = 0;
        src = GsDraw_TargetGet((uint32_t)((t0 & 0x3FFF) / 32), 0);
        if (sWholeFrame) { /* the cross-fade's picture: the frame kept on the card (GsGpu_Snapshot), if there is one */
            int sn = GsDraw_TargetGet(0x1FF, 0);
            if (sn >= 0 && gsTargets[sn].cleared && sn != d->target) {
                src = sn;
                kept = 1;
            }
        }
        /* a frame buffer used as a texture: only if nothing was uploaded over it since it was drawn */
        if (src >= 0 && (kept || ((t0 & 0x1F) == 0 && gsTargets[src].cleared && gsTargets[src].gen == gGsPageGen[gsTargets[src].fbp & 511]))) {
            uint32_t tp = (uint32_t)((t0 >> 20) & 0x3F);
            if (gsTargets[src].stale) {
                /* The buffer was meant to hold a copy or a step of an effect that was dropped; what it holds now
                   is whatever was drawn there before (seen as blocks of noise over the picture). */
                gsSkipped++;
                return 0;
            }
            /* One buffer drawn into another is how the game builds its screen effects: the glare and the object
               glow (the picture shrunk by its alpha into the 256 x 256 work buffer, down to 64 x 64, blurred
               between two buffers, added back), the blur by depth, the pan blur, the haze. They are ordinary
               textured sprites and strips and are drawn as such. Not drawable: a buffer sampled while it is the
               target, and a buffer read in another pixel format than it was drawn in (the 16-bit views). */
            /* The user's switches act on the pass that puts a work buffer back over the picture: added (the
               glare and the object glow, blend "source + destination") or mixed in by the destination's alpha
               (the blur of distant things). */
            if (sprite && (uint32_t)(gGs.frame[ctx] & 0x1FF) == (uint32_t)gGsMainFbp && ((prim >> 6) & 1) &&
                ((((gGs.alpha[ctx] & 0xFF) == 0x68) && (gsFxOff & 8)) || (((gGs.alpha[ctx] & 0xFF) == 0x54) && (gsFxOff & 16)))) {
                gsSkipped++;
                return 0;
            }
            if (src == d->target || tp > 1) {
                if (d->target != src && (uint32_t)(gGs.frame[ctx] & 0x1FF) != (uint32_t)gGsMainFbp) {
                    gsTargets[d->target].stale = 1; /* a work buffer missed a pass */
                }
                gsSkipped++;
                return 0;
            }
            d->tex = sBackend->targetColor(src);
            d->tex_is_target = 1;
            {
                /* The buffer is a corner of a larger texture here, so the GS's own edge handling has to be done
                   by hand: CLAMP gives the texel range per axis (0 repeat and 1 clamp: the texture's size; 2 and
                   3: the region MINU..MAXU). Sampling is held inside it, or the blur steps pull in whatever lies
                   next to the buffer (seen as a box with an edge in the glare). */
                int wms = (int)(cl & 3), wmt = (int)((cl >> 2) & 3);
                float u0 = 0.0f, u1 = tw - 1.0f, v0 = 0.0f, v1 = th - 1.0f;
                if (wms >= 2) { u0 = (float)((cl >> 4) & 0x3FF); u1 = (float)((cl >> 14) & 0x3FF); }
                if (wmt >= 2) { v0 = (float)((cl >> 24) & 0x3FF); v1 = (float)((cl >> 34) & 0x3FF); }
                d->rect[0] = (u0 + 0.5f) / (float)GS_W;
                d->rect[1] = (v0 + 0.5f) / (float)GS_H;
                d->rect[2] = (u1 + 0.5f) / (float)GS_W;
                d->rect[3] = (v1 + 0.5f) / (float)GS_H;
            }
            *us = tw / (float)GS_W;
            *vs = th / (float)GS_H;
        } else {
            d->tex = texture_get(ctx);
        }
    }
    d->sampler = (int)((gGs.tex1[ctx] >> 5) & 1) | ((cl & 3) ? 2 : 0) | (((cl >> 2) & 3) ? 4 : 0);
    /* A replacement is several times the original's size: with the nearest-texel sampling the game asks for on
       its text and 2D art (right for a texture drawn 1:1) it is shown smaller than it is, and its edges come out
       jagged. Replacements are always sampled with filtering. */
    if (d->tex != 0 && sLast != NULL && sLast->tex == d->tex && sLast->replaced) {
        d->sampler |= 1 | 8; /* (GsGpu_Draw takes the 8 off again for 2D art) */
    }
    d->pipeline = pipeline_get(ctx, topo, vu, 0);
    d->mode[0] = !tme ? 0 : d->tex_is_target ? 2 : 1; /* 2: a frame buffer as texture, its alpha is already rescaled */
    /* (BT3_TEX_ALPHA=0 switches the replacement's alpha treatment off, for telling which one a fault comes from) */
    if (d->mode[0] == 1 && sLast != NULL && sLast->tex == d->tex && sLast->replaced == 1 &&
        !(getenv("BT3_TEX_ALPHA") != NULL && atoi(getenv("BT3_TEX_ALPHA")) == 0)) {
        d->mode[0] = 3; /* a texture pack's replacement: the alpha test allows for its filtered, compressed alpha (gs.frag) */
        d->orig[2] = (float)sLast->amax / 128.0f; /* its alpha is kept at or below the original's largest (1.0 = 0x80) */
    }
    d->mode[1] = (int32_t)((t0 >> 35) & 3);
    d->mode[2] = (int32_t)((t0 >> 34) & 1);
    d->mode[3] = (test & 1) && ((test >> 12) & 3) == 0 ? (int32_t)((test >> 1) & 7) + 1 : 0;
    d->misc[0] = (float)((test >> 4) & 0xFF);
    d->misc[1] = ((test >> 14) & 1) ? (float)(1 + (int)((test >> 15) & 1)) : 0.0f; /* DATE, DATM */
    d->misc[2] = (float)(gGs.fba[ctx] & 1);
    d->blendc = (float)((gGs.alpha[ctx] >> 32) & 0xFF) / 128.0f;
    d->scissor[0] = (int)(sc & 0x7FF) * SCALE;
    d->scissor[1] = (int)((sc >> 32) & 0x7FF) * SCALE;
    d->scissor[2] = ((int)((sc >> 16) & 0x7FF) + 1) * SCALE - d->scissor[0];
    d->scissor[3] = ((int)((sc >> 48) & 0x7FF) + 1) * SCALE - d->scissor[1];
    return 1;
}

#define GS_Z_LEAD 2.0 /* depth steps: see put() */
/* BT3_DEPTH_FRAC=1: depth as before the whole-number rule (fractions kept, nothing rounded), to compare. */
static int depth_frac(void) {
    static int v = -1;
    if (v < 0) { v = getenv("BT3_DEPTH_FRAC") != NULL; }
    return v;
}

float gsZMax = 16777215.0f; /* the depth buffer's largest value, as the frame's draws had it (the fragment shader rounds with it) */

static void put(const GsVertex *v, float x, float y, float s, float t, float q, uint8_t r, uint8_t g, uint8_t b, uint8_t a, float zmax) {
    Vtx *o = &gsVerts[gsVertCount++];
    o->x = x;
    o->y = y;
    /* The whole number plus a half (see gs.frag; the vertex programs do the same), and GS_Z_LEAD steps towards the
       eye. What the game transforms itself and lays onto scenery of a vertex program (a waterfall on its rock) is
       in front of it by less than a step: on the console both come out as the same whole number, or the fall's
       one higher. Here the rock's number is computed by the GPU and can come out one higher than the console's,
       this pixel and not that one, differently every picture while the camera moves: found by the user as the
       fall blinking sideways in motion (the part it had been missing came and went). With the lead the fall
       wins wherever the two are within those steps. (Not past the nearest depth there is.) */
    o->z = (float)(((double)v->z + (depth_frac() ? 0.0 : 0.5 + ((double)v->z + GS_Z_LEAD < (double)zmax ? GS_Z_LEAD : 0.0))) / zmax);
    gsZMax = depth_frac() ? 0.0f : zmax;
    o->r = r; o->g = g; o->b = b; o->a = a;
    o->s = s; o->t = t; o->q = q;
}

/* ---- the wall at the edge of the map, as the game hands it over (see interp_wall) ---- */
typedef struct WallMesh {
    const void *key;      /* the game's mesh (one per fighter and kind) */
    int second, culled, nq;
    float S[16], cam[3];  /* the view's world-to-screen matrix and camera position of the tick */
    float v[24][16];      /* EftBoundVtx: position (4), -, s t (4), colour (4) */
    int idx[15][4];
} WallMesh;
#define WALL_MAX 8
/* The last patches handed over, oldest overwritten. Not "this tick's and the one before's": the game hands them
   over while it builds its list, a vertical blank before that list is shown, so a tick's patches come in before
   the previous tick's real picture is out. Which are a picture's is told by the view's matrix (interp_wall). */
#define WALL_RING 32
static WallMesh sWallRing[WALL_RING];
static uint32_t sWallSeq; /* patches handed over so far */
static uint64_t sWallTex0; /* TEX0 of the wall's texture: the triangles drawn with it are the wall's */
static float sWallUs = 1.0f, sWallVs = 1.0f;
extern int gsInterp;

/* From the game (src/battle/eft_g.c, EftBound_DrawMesh / EftBound_DrawMeshCulled), each time it draws a wall mesh:
   the 24 points before anything is cut off, the quads, the view's matrix. */
void Port_WallMesh(const void *key, int second, int culled, const float *screen, const float *cam, const float *vtx, int quadCount,
                   const void *quads, unsigned long long tex0) {
    WallMesh *m;
    int i;

    if (GS_NO_PICTURE || gsInterp <= 0 || quadCount <= 0 || quadCount > 15) {
        return;
    }
    if (getenv("BT3_INTERP_WALLLOG") != NULL && atoi(getenv("BT3_INTERP_WALLLOG")) > 2) {
        extern unsigned gPortVBlanks;
        fprintf(stderr, "wall: hook at frame %u blank %u: key %p second %d culled %d m0 %.4f (have %d)\n", gGsFrame, gPortVBlanks, key, second, culled, screen[0], (int)sWallSeq);
    }
    sWallTex0 = tex0;
    m = &sWallRing[sWallSeq++ % WALL_RING];
    m->key = key;
    m->second = second != 0;
    m->culled = culled;
    m->nq = quadCount;
    memcpy(m->S, screen, sizeof(m->S));
    memcpy(m->cam, cam, sizeof(m->cam));
    memcpy(m->v, vtx, sizeof(m->v));
    for (i = 0; i < quadCount; i++) {
        memcpy(m->idx[i], (const uint8_t *)quads + i * 0x20, sizeof(m->idx[i])); /* EftBoundQuad: four vertex numbers, a normal */
    }
}

/* Two draws can be merged into one call when everything they need is the same. `scissor` is compared as
   four ints (the scissor a draw has recorded). */
static int same_state(const GsDraw *a, const GsDraw *b) {
    return !a->native && a->vu == b->vu && a->wall == b->wall && a->target == b->target && a->tex == b->tex && a->sampler == b->sampler && a->pipeline == b->pipeline &&
           memcmp(a->mode, b->mode, sizeof(a->mode)) == 0 && a->misc[0] == b->misc[0] && a->misc[1] == b->misc[1] &&
           a->misc[2] == b->misc[2] && a->misc[3] == b->misc[3] && a->blendc == b->blendc &&
           memcmp(a->rect, b->rect, sizeof(a->rect)) == 0 && memcmp(a->orig, b->orig, sizeof(a->orig)) == 0 &&
           memcmp(a->scissor, b->scissor, sizeof(a->scissor)) == 0;
}

/* A draw that tests the alpha already in the frame buffer (TEST.DATE: the fill of a HUD bar cut to length by a
   mask, a word shown through a band, and also some of the stage's own layers): at the start of a run of such
   draws, a copy of the alpha bytes is taken for them to read. Called by every way a primitive can be recorded;
   left out of the vertex-program paths at first, the stage's layers tested against the copy the HUD had made the
   frame before, and showed a strip of different-looking scenery where an announcement's band had been. */
static void date_snapshot(const GsDraw *d) {
    GsDraw *prev = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
    GsDraw c;

    if (d->misc[1] == 0.0f || (prev != NULL && !prev->native && prev->misc[1] != 0.0f && prev->target == d->target)) {
        return;
    }
    memset(&c, 0, sizeof(c));
    c.native = 5;
    c.target = d->target;
    if (gsDrawCount + 1 < MAX_DRAWS) {
        gsDraws[gsDrawCount++] = c;
    }
}

/* The part of the buffer the draws after snapshot `k` (a native 5) read the copied alpha in: the box around the run
   of alpha-testing draws that follows it, in the buffer's own pixels, a little wider. A back end copies only that.
   (The whole buffer was copied each time: nine times a frame for a fight's HUD, whose pieces are small. On an
   integrated graphics chip at 3x those copies were a quarter of the frame's time: 45 pictures a second with them,
   62 without. Measured 2026-10-12.) A run with a draw whose place is worked out by a vertex program is not known
   here: then the whole buffer, as before. Returns 0 when there is nothing to copy. */
int GsDraw_DateRegion(uint32_t k, int *rx, int *ry, int *rw, int *rh) {
    const GsDraw *c = &gsDraws[k];
    float x0 = 1e9f, y0 = 1e9f, x1 = -1e9f, y1 = -1e9f;
    int W = GS_W * SCALE, H = GS_H * SCALE, ix0, iy0, ix1, iy1, whole = 0, any = 0;
    uint32_t i, j;

    for (i = k + 1; i < gsDrawCount; i++) {
        const GsDraw *d = &gsDraws[i];
        if (d->native || d->misc[1] == 0.0f || d->target != c->target) {
            break;
        }
        any = 1;
        if (d->vu || d->wall) {
            whole = 1;
            break;
        }
        for (j = 0; j < d->count; j++) {
            const Vtx *v = &gsVerts[d->first + j];
            if (!(v->x == v->x) || !(v->y == v->y)) { /* not a number: do not trust the box */
                whole = 1;
                break;
            }
            if (v->x < x0) { x0 = v->x; }
            if (v->x > x1) { x1 = v->x; }
            if (v->y < y0) { y0 = v->y; }
            if (v->y > y1) { y1 = v->y; }
        }
    }
    if (!any) {
        return 0;
    }
    {
        static int all = -1; /* BT3_DATE_WHOLE=1: the whole buffer every time, as it was (to compare pictures) */
        if (all < 0) {
            all = getenv("BT3_DATE_WHOLE") != NULL;
        }
        whole = whole || all;
    }
    if (whole || x1 < x0 || y1 < y0) {
        *rx = 0, *ry = 0, *rw = W, *rh = H;
        return 1;
    }
    x0 = (x0 - 2.0f) * (float)SCALE, y0 = (y0 - 2.0f) * (float)SCALE;
    x1 = (x1 + 2.0f) * (float)SCALE, y1 = (y1 + 2.0f) * (float)SCALE;
    ix0 = x0 < 0.0f ? 0 : x0 > (float)W ? W : (int)x0;
    iy0 = y0 < 0.0f ? 0 : y0 > (float)H ? H : (int)y0;
    ix1 = x1 < 0.0f ? 0 : x1 > (float)W ? W : (int)x1 + 1;
    iy1 = y1 < 0.0f ? 0 : y1 > (float)H ? H : (int)y1 + 1;
    if (ix1 > W) { ix1 = W; }
    if (iy1 > H) { iy1 = H; }
    if (ix1 <= ix0 || iy1 <= iy0) {
        return 0; /* the run is off the buffer: nothing reads the copy */
    }
    *rx = ix0, *ry = iy0, *rw = ix1 - ix0, *rh = iy1 - iy0;
    return 1;
}

/* Gs_StateBack (gs_core.c) moved every page's upload generation on by `delta`, so that nothing decoded from the
   pages in between is taken for them. The buffers the game draws into keep their standing: one that was drawn
   since the last upload over it still is. */
void GsGpu_PagesMoved(uint32_t delta) {
    int i;
    for (i = 0; i < gsTargetCount; i++) {
        if (gsTargets[i].gen != 0) { /* (0: its page was never uploaded to, and stays 0) */
            gsTargets[i].gen += delta;
        }
    }
}

void GsGpu_Draw(int type, int ctx, const GsVertex *v) {
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    uint64_t prim = gGs.prim, t0 = gGs.tex0[ctx];
    int fst = (prim >> 8) & 1, gouraud = (prim >> 3) & 1, n = type == 6 ? 2 : type == 3 ? 3 : type == 1 ? 2 : 1;
    float tw = (float)(1u << ((t0 >> 26) & 15)), th = (float)(1u << ((t0 >> 30) & 15)), us, vs;
    float zmax = ((gGs.zbuf[ctx] >> 24) & 15) == 0 ? 4294967295.0f : ((gGs.zbuf[ctx] >> 24) & 15) == 1 ? 16777215.0f : 65535.0f;
    float s[3], t[3], q[3];
    const GsVertex *flat = &v[n - 1];
    GsDraw d, *last;
    int i, packed2d = 0;

    if (gsVertCount + 6 > MAX_VERTS || gsDrawCount == MAX_DRAWS) {
        return;
    }
    if (!draw_state(ctx, type == 1 ? 1 : type == 0 ? 2 : 0, type == 6, 0, &d, &us, &vs)) {
        return;
    }
    int battleText = !d.tex_is_target && sLast != NULL && sLast->tex == d.tex && sLast->battleText;
    int tbo = (prim >> 4) & 1 && ((t0 >> 20) & 0x3F) == TBO_PSM; /* a Tenkaichi Budokai Online picture */
    if (type == 6 || fst) {
        d.sampler &= 7; /* 2D art: never the smaller copies of a replacement */
    }
    if (tbo) {
        d.sampler |= 1 | 8; /* filtered, with its smaller copies, sampled per output pixel (not per GS pixel) */
    }
    if ((type == 6 || fst) && !d.tex_is_target && !tbo) {
        /* 2D art: sprites, and triangles with whole-texel coordinates (the logo, HUD pieces drawn as quads):
           texture coordinates per GS pixel (gs.frag). Not for a texture pack's replacement: that has several
           texels per GS pixel, and sampling it once per GS pixel would show it at the original's resolution. */
        /* The setting "2D filtering" (sSmooth2d): the game's own 2D art is sampled at every output pixel too, inside
           the piece's rectangle of its sheet (gs.frag has the rule for it, another than the replacement's). Off,
           a GS pixel of 2D art is one block of output pixels, as on the console. */
        if ((sSmooth2d && d.tex != gsWhite) ||
            (sLast != NULL && sLast->tex == d.tex && sLast->replaced && !(getenv("BT3_TEX_2D") != NULL && atoi(getenv("BT3_TEX_2D")) == 0))) {
            packed2d = 1; /* its rectangle is worked out below, from the vertices */
        } else {
            d.misc[3] = (float)SCALE;
        }
    }
    date_snapshot(&d);
    for (i = 0; i < n; i++) {
        if (fst) {
            s[i] = (float)v[i].u / 16.0f / tw * us;
            t[i] = (float)v[i].v / 16.0f / th * vs;
            q[i] = 1.0f;
        } else {
            s[i] = v[i].s * us;
            t[i] = v[i].t * vs;
            q[i] = v[i].q != 0.0f ? v[i].q : 1.0f;
        }
    }
    if (packed2d) {
        /* A texture pack's replacement as 2D art: sampled per output pixel (it has several texels per original
           texel), but only inside the rectangle of the sheet this piece shows on the console: the original texels
           from the one its first GS pixel takes to the one its last GS pixel takes. Without the limit the
           filtering reaches the neighbouring picture of the sheet (lines along HUD panels). */
        int lo[2] = {0, 0}, hi[2] = {0, 0}, k, axis;
        for (axis = 0; axis < 2; axis++) {
            float size = axis ? th : tw, pmin = 0, pmax = 0, cmin = 0, cmax = 0, cAtMin = 0, cAtMax = 0, step, first, lastc;
            for (k = 0; k < n; k++) {
                /* (a sprite's coordinates are both divided by the SECOND vertex's Q, as below) */
                float pos = axis ? v[k].y : v[k].x, c = (axis ? t[k] : s[k]) / (type == 6 ? q[1] : q[k]) * size;
                if (k == 0 || pos < pmin) { pmin = pos; cAtMin = c; }
                if (k == 0 || pos > pmax) { pmax = pos; cAtMax = c; }
                if (k == 0 || c < cmin) { cmin = c; }
                if (k == 0 || c > cmax) { cmax = c; }
            }
            step = pmax > pmin ? (cmax - cmin) / (pmax - pmin) : 0.0f; /* texels per GS pixel */
            first = cAtMax >= cAtMin ? cmin : cmin + step;             /* lowest coordinate a GS pixel takes */
            lastc = cAtMax >= cAtMin ? cmax - step : cmax;             /* highest */
            lo[axis] = (int)floorf(first + 1.0f / 64.0f);
            /* A mirrored piece (coordinates falling along the screen) starts exactly ON the boundary to the next
               picture of the sheet (16.0 down to 8.0): one GS pixel's worth on the console, but the filtered
               replacement blends that neighbour in over a visible stretch when the piece is drawn enlarged
               (a strip of the yellow layer at the end of the second player's health bar). The boundary itself
               does not count as inside. */
            hi[axis] = (int)floorf(lastc + (cAtMax >= cAtMin ? 1.0f / 64.0f : -1.0f / 64.0f)) + 1;
            if (hi[axis] <= lo[axis]) {
                hi[axis] = lo[axis] + 1;
            }
        }
        d.misc[3] = -(float)SCALE;
        d.rect[0] = (float)lo[0] / tw;
        d.rect[1] = (float)lo[1] / th;
        d.rect[2] = (float)hi[0] / tw;
        d.rect[3] = (float)hi[1] / th;
        d.orig[0] = tw;
        d.orig[1] = th;
        /* A replacement follows its piece smoothly whatever "2D filtering" says: sharp means the game's own art as
           blocks of a GS pixel, which a replacement of several texels per GS pixel is not; held to the GS's grid
           its letters stepped one after the other while a piece glided (BT3_TEX_GRID=1: the grid rule, to compare). */
        d.orig[3] = getenv("BT3_TEX_GRID") != NULL && atoi(getenv("BT3_TEX_GRID")) != 0 ? 0.0f : 1.0f;
    }
    if (type == 3 && sWallTex0 != 0 && t0 == sWallTex0) { /* the wall at the edge of the map (Port_WallMesh) */
        d.wall = 1;
        sWallUs = us;
        sWallVs = vs;
    }
    d.first = gsVertCount;
    if (type == 6) { /* sprite: two corners, flat colour and depth of the second vertex */
        const GsVertex *a = &v[0], *b = &v[1];
        put(b, a->x, a->y, s[0], t[0], 1.0f, b->r, b->g, b->b, b->a, zmax);
        put(b, b->x, a->y, s[1], t[0], 1.0f, b->r, b->g, b->b, b->a, zmax);
        put(b, a->x, b->y, s[0], t[1], 1.0f, b->r, b->g, b->b, b->a, zmax);
        put(b, b->x, a->y, s[1], t[0], 1.0f, b->r, b->g, b->b, b->a, zmax);
        put(b, b->x, b->y, s[1], t[1], 1.0f, b->r, b->g, b->b, b->a, zmax);
        put(b, a->x, b->y, s[0], t[1], 1.0f, b->r, b->g, b->b, b->a, zmax);
        if (!fst) { /* a sprite's texture coordinates are not divided by Q per pixel: do it here */
            for (i = 0; i < 6; i++) {
                gsVerts[d.first + i].s /= q[1];
                gsVerts[d.first + i].t /= q[1];
            }
        }
        if (fst && !d.tex_is_target && sLast != NULL && sLast->tex == d.tex && sLast->replaced == 3) {
            float rect[8];
            int tbp = (int)(t0 & 0x3FFF), cbp = (int)((t0 >> 37) & 0x3FFF);
            if (MenuText_MapGlyph(tbp, cbp, (int)tw, (int)th,
                                  v[0].u/16.0f, v[0].v/16.0f, v[1].u/16.0f, v[1].v/16.0f, rect)) {
                float originalHeight = (v[1].v-v[0].v)/16.0f;
                float yScale = (v[1].y-v[0].y)/originalHeight;
                float y0 = v[0].y - rect[4]*yScale, y1 = v[1].y + rect[5]*yScale;
                int k;
                /* The extra space changes only the drawn quad. Font_DrawGlyph still returns the original
                   advance, so wrapping, alignment and the following character's position are unchanged. */
                for (k = 0; k < 6; k++) {
                    Vtx *o = &gsVerts[d.first+k];
                    int right = k == 1 || k == 3 || k == 4, bottom = k == 2 || k == 4 || k == 5;
                    o->y = bottom ? y1 : y0;
                    o->s = (rect[0]+0.5f+(right ? rect[2] : 0))/rect[6];
                    o->t = (rect[1]+0.5f+(bottom ? rect[3] : 0))/rect[7];
                }
                d.rect[0]=rect[0]/rect[6]; d.rect[1]=rect[1]/rect[7];
                d.rect[2]=(rect[0]+rect[2])/rect[6]; d.rect[3]=(rect[1]+rect[3])/rect[7];
                d.orig[0]=rect[6]; d.orig[1]=rect[7]; d.orig[3]=1.0f; d.misc[3]=-(float)SCALE;
            }
        }
    } else {
        for (i = 0; i < n; i++) {
            const GsVertex *c = gouraud ? &v[i] : flat;
            put(&v[i], v[i].x, v[i].y, s[i], t[i], q[i], c->r, c->g, c->b, c->a, zmax);
        }
    }
    if (d.tex_is_target && type == 6 && v[1].x != v[0].x && v[1].y != v[0].y) {
        /* The GS evaluates texture coordinates at whole pixel positions, a GPU at pixel centres, half a pixel
           later. For one buffer drawn into another that half pixel is not cosmetic: the blur steps of the glow
           chain sample one texel apart on purpose (each step should average two texels and move the picture
           back and forth by half a texel); evaluated at pixel centres they do not blur and move it a whole texel
           every round, which showed as a displaced copy of the scenery in the sky. The coordinates are taken
           half a pixel back instead. (Moving the sprite itself left its first row and column undrawn: a line
           of the wrong brightness along the top of the picture.) */
        float ds = 0.5f * (gsVerts[d.first + 1].s - gsVerts[d.first].s) / (v[1].x - v[0].x);
        float dt = 0.5f * (gsVerts[d.first + 2].t - gsVerts[d.first].t) / (v[1].y - v[0].y);
        uint32_t k;
        for (k = d.first; k < gsVertCount; k++) {
            gsVerts[k].s -= ds;
            gsVerts[k].t -= dt;
        }
        /* the user's strength for the glare and the glow: the pass that adds the blurred buffer to the picture */
        if (gsGlowPercent != 100 && (uint32_t)(gGs.frame[ctx] & 0x1FF) == (uint32_t)gGsMainFbp && ((gGs.prim >> 6) & 1) &&
            (gGs.alpha[ctx] & 0xFF) == 0x68) {
            for (k = d.first; k < gsVertCount; k++) {
                gsVerts[k].r = (uint8_t)(gsVerts[k].r * gsGlowPercent / 100 > 255 ? 255 : gsVerts[k].r * gsGlowPercent / 100);
                gsVerts[k].g = (uint8_t)(gsVerts[k].g * gsGlowPercent / 100 > 255 ? 255 : gsVerts[k].g * gsGlowPercent / 100);
                gsVerts[k].b = (uint8_t)(gsVerts[k].b * gsGlowPercent / 100 > 255 ? 255 : gsVerts[k].b * gsGlowPercent / 100);
            }
        }
    }
    /* A piece of a side panel of the HUD (a health bar, a portrait) that can be seen was drawn: the frame it was
       in. What the overlay shows with the HUD (the players' names of an online fight, ui.cpp) asks through
       GsDraw_HudShown, and is not there in an intro or wherever else the game leaves the HUD out. */
    if ((gsAnchor == 1 || gsAnchor == 2 || gsAnchor == 5 || gsAnchor == 6) && (type == 6 || fst) && v[type == 6 ? 1 : 0].a != 0) {
        if (gGsFrame - sHudFrame > 6 || !sHudSeen) { /* BT3_HUD_LOG (testing): when the HUD comes back */
            static int log = -1;
            if (log < 0) { log = getenv("BT3_HUD_LOG") != NULL; }
            if (log) { fprintf(stderr, "hud: drawn from frame %u (last at %u)\n", gGsFrame, sHudSeen ? sHudFrame : 0); }
        }
        sHudFrame = gGsFrame;
        sHudSeen = 1;
    }
    /* (Not the cross-fade's picture: it is the whole frame as it was shown, wide view and all, drawn back over the
       whole frame in strips. Each strip is narrower than the screen, so the rule below took it for a piece of 2D
       art and the old shot was drawn at three quarters of the width over the new one: seen by the user.) */
    if (Port_IsWide() && (!gPortMenuMode || (gsAnchor == 7 && Port_PageAspectMilli() > 1340) ||
                          (battleText && Port_PageAspectMilli() > 1340)) &&
        !sWholeFrame && !d.tex_is_target && !tbo && (type == 6 || fst || battleText || gsAnchor == 8) &&
        gsTargets[d.target].fbp == (uint32_t)gGsMainFbp) {
        /* Widescreen. The 3D scene is projected for a 16:9 picture by the game itself; 2D art is laid out for
           4:3 and would come out a third too wide. Each 2D piece is narrowed to 3/4 about a fixed point:
             (not in the menus: their pages are shown whole, stretched to the width; see Port_WideFactor)
             - in a fight, the left edge, the right edge or the middle for the HUD's left panel, right panel and
               centre parts (markers from the HUD code), so the panels sit at the screen's edges;
             - any other 2D piece, the middle of the screen (see below).
           Only what is drawn into the picture itself: the work buffers of the effects and of the shadow are
           filled with 2D rectangles too, and narrowing those left unfilled bands and stripes in them.
           Left alone: full-screen fills and fades (untextured, full height), and in a fight sprites as wide as
           the screen (flashes, speed lines) and 2D triangles outside the HUD. Battle text is kept in proportion
           even when its atlas piece is almost as wide as the screen. The announcement's mask, streak and rotated
           pieces use the same scale as its word, so their alpha and additive passes remain aligned. */
        float x0 = gsVerts[d.first].x, x1 = x0, y0 = gsVerts[d.first].y, y1 = y0, pivot = -1.0f;
        uint32_t k;
        for (k = d.first; k < gsVertCount; k++) {
            if (gsVerts[k].x < x0) { x0 = gsVerts[k].x; }
            if (gsVerts[k].x > x1) { x1 = gsVerts[k].x; }
            if (gsVerts[k].y < y0) { y0 = gsVerts[k].y; }
            if (gsVerts[k].y > y1) { y1 = gsVerts[k].y; }
        }
        if (type == 6 && !d.mode[0] && y1 - y0 >= 400.0f && !battleText) {
            pivot = -1.0f;
        } else if (x1 - x0 >= 480.0f && gsAnchor != 5 && gsAnchor != 6 && gsAnchor != 8 && !battleText) {
            /* Other screen-wide flashes and speed lines still reach the edges. Announcement bands and streaks
               follow their word's width so the mask and additive layers stay together. */
            pivot = -1.0f;
        } else if (gsAnchor == 7) {
            /* Loading animations keep their left margin and sprite proportions, even in menu mode.
               Scattered items already have their positions spread over the wider page by loading.c. */
            pivot = 0.0f;
        } else if (gsAnchor != 0) {
            pivot = (gsAnchor == 1 || gsAnchor == 5) ? 0.0f : (gsAnchor == 2 || gsAnchor == 6) ? 512.0f : 256.0f;
            if (sHudLayout == 2) {
                pivot = 256.0f;
            } else
            if (gsAnchor == 4) { /* a part without a fixed side (captions: technique names): the side it is on */
                float cx = (x0 + x1) * 0.5f;
                pivot = x1 <= 300.0f || cx < 180.0f ? 0.0f : x0 >= 212.0f || cx > 332.0f ? 512.0f : 256.0f;
            }
        } else {
            /* 2D outside the HUD (the pause menu, messages): one page about the middle of the screen. (Narrowing
               each piece about its own middle pulled panels apart and spread the letters of the text.) A marker
               the game places over a fighter is pulled a little towards the middle by this: known, not handled.
               Sprites as wide as the screen (flashes, speed lines) are left alone. */
            pivot = 256.0f;
        }
        if (pivot >= 0.0f) {
            float narrow = 1333.333f / (float)Port_AspectMilli(); /* 3/4 at 16:9, 9/16 at 21:9 */
            for (k = d.first; k < gsVertCount; k++) {
                gsVerts[k].x = pivot + (gsVerts[k].x - pivot) * narrow;
            }
        }
    }
    d.count = gsVertCount - d.first;
    gsTargets[d.target].draws++;
    gsTargets[d.target].gen = gGsPageGen[gsTargets[d.target].fbp & 511];
    last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
    if (last != NULL && same_state(last, &d)) {
        last->count += d.count; /* same state as the previous primitive: one draw call */
    } else {
        gsDraws[gsDrawCount++] = d;
    }
}

/* Vertex program 6 as a shader: one strip of the ground under a fighter, textured with the shadow page (see
   shaders/vu6.vert). Vertices: four quadwords each (position with an integer "no draw" flag in w, normal, colour
   as floats, a slot the original fills with s, t). A flagged vertex means: the triangle that ends here is not
   drawn (it only joins two real triangles of the strip). */
static int pit_stage;
static int pit_deep_seen;
void GsGpu_DrawVu6(int ctx, const float *vertices, uint32_t count, const float *consts) {
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    Vu0Uniform u;
    GsDraw d, *last;
    float us, vs;
    uint32_t i, k, flag;

    if (count < 3 || gsVuVertCount + count > MAX_VU_VERTS || gsVuIdxCount + (count - 2) * 3 > MAX_VU_IDX || gsDrawCount == MAX_DRAWS ||
        gsVuUniCount == MAX_VU_UNIFORMS) {
        return;
    }
    if (!draw_state(ctx, 0, 0, 3, &d, &us, &vs)) {
        return;
    }
    date_snapshot(&d);
    memset(&u, 0, sizeof(u));
    memcpy(u.boneA, &consts[0x0C * 4], 64);  /* world -> shadow camera */
    u.pivotA[0] = consts[0x10 * 4];          /* texture scale */
    u.pivotB[0] = us;
    u.pivotB[1] = vs;
    memcpy(u.screen, &consts[0], 64);
    u.misc[0] = (float)(gGs.xyoffset[ctx] & 0xFFFF) / 16.0f;
    u.misc[1] = (float)((gGs.xyoffset[ctx] >> 32) & 0xFFFF) / 16.0f;
    u.misc[2] = ((gGs.zbuf[ctx] >> 24) & 15) == 0 ? 4294967295.0f : ((gGs.zbuf[ctx] >> 24) & 15) == 1 ? 16777215.0f : 65535.0f;
    if (depth_frac()) { u.misc[2] = -u.misc[2]; }
    d.vu = 3;
    d.first = gsVuIdxCount;
    for (i = 0; i + 2 < count; i++) { /* strip -> triangles, without the flagged ones */
        memcpy(&flag, &vertices[(i + 2) * 16 + 3], 4);
        if (flag & 0xFFFF) {
            continue;
        }
        for (k = 0; k < 3; k++) {
            gsVuIdx[gsVuIdxCount++] = gsVuVertCount + i + k;
        }
    }
    d.count = gsVuIdxCount - d.first;
    if (d.count == 0) {
        return;
    }
    for (i = 0; i < count; i++) {
        float *o = &gsVuVerts[gsVuVertCount++ * 12];
        memcpy(o, &vertices[i * 16], 16);          /* position */
        memcpy(o + 4, &vertices[i * 16 + 8], 16);
        if(pit_stage==42 && o[4]==0.f && o[5]==64.f && o[6]==0.f){
            o[4]=o[5]=o[6]=40.f;
            o[7]*=.65f;
        }  /* colour */
        memset(o + 8, 0, 16);
    }
    gsTargets[d.target].draws++;
    gsTargets[d.target].gen = gGsPageGen[gsTargets[d.target].fbp & 511];
    last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
    if (last != NULL && same_state(last, &d) && memcmp(&gsVuUni[last->uniform], &u, sizeof(u)) == 0) {
        last->count += d.count;
        return;
    }
    d.uniform = (int)gsVuUniCount;
    gsVuUni[gsVuUniCount++] = u;
    gsDraws[gsDrawCount++] = d;
}

/* Vertex program 4 as a shader: one strip of stage geometry (see shaders/vu4.vert). Vertices: position, colour
   (0..255 floats), texture coordinates, 48 bytes; the screen matrix is VU memory 0..3. */
/* Owned renderer texture, RGBA alpha follows the native GS 0x80 convention. */
static GsTex sTerrainSoilTex,sTerrainMaterialTex[62];static int sTerrainSoilMissing,sTerrainSoilPass,sTerrainMaterial;
static uint64_t sTerrainMaterialMissing;
static int sTerrainSoilStage = -1,localGround;
static int tile_at(int stage,float x,float y,float z){
 if(stage==43){
  float k=roundf(y/3.1701f);
  if(k>=1 && k<=10 && fabsf(y-3.1701f*k)<.04f && fabsf(x+2.55f*k)<331.f*k && fabsf(z-9.9f*k)<331.f*k)return 59;
  k=roundf(y/2.8f);
  if(k>=1 && k<=10 && fabsf(y-2.8f*k)<.083f && fabsf(x)<389*k && fabsf(z)<390*k)return 60;
 }
 if(stage==50){
  float k=roundf(y/-229.4f);
  if(k>=1 && k<=10 && fabsf(y+229.4f*k)<.21f && fabsf(x+24*k)<122*k && fabsf(z-32*k)<122*k)return 61;
 }
 return 0;
}
/* The renderer sees original world vertices (before the remesh) and native ST.
 * Resolve support from this pass, then freeze it for the life of the scar.
 * No framebuffer readback and no changing colours as the view moves. */
typedef struct { TdScar key; float cost,rgb[3],dy; int ready,probes,turf;unsigned sig; unsigned frame; } Contact;
static Contact ground[TD_MAX];
static int groundN,groundStage=-1,probing,paintRim=-1,loadedSoil;
static float soilAvg[62][3];
static void support_begin(const TdState*t){
 int reset=groundStage!=t->stage||groundN>t->count;
 groundStage=t->stage;groundN=t->count;probing=0;
 for(int i=0;i<t->count;i++){
  Contact *a=ground+i;const TdScar*c=t->scars+i;
  if(reset || memcmp(&a->key,c,sizeof(*c))){
   *a=(Contact){.key=*c,.cost=1e25f,.frame=gGsFrame};
  }
  if(!a->ready && a->frame!=gGsFrame && a->probes){
   a->ready=1;
   if(getenv("BT3_TERRAIN_PROFILE"))fprintf(stderr,"support stage=%d y=%.3f mesh=%.3f delta=%.3f lateral2=%.3f\n",t->stage,c->ay,c->ay+a->dy,a->dy,a->cost-16*a->dy*a->dy);
   if(getenv("BT3_TERRAIN_PROFILE"))fprintf(stderr,"bt3: contacto stage=%d scar=%d rgb=%d,%d,%d score=%.3f samples=%d turf=%d sig=%u tile=%d\n",t->stage,i,(int)a->rgb[0],(int)a->rgb[1],(int)a->rgb[2],a->cost,a->probes,a->turf,a->sig,tile_at(t->stage,c->ax,c->ay,c->az));
  }
  if(!a->ready && gGsFrame-a->frame<90)probing=1;
 }
}
static int closest_site(const float*v){
 int best=0;float minD=1e30f;
 if(groundN<=1)return 0;
 for(int i=groundN-1;i>=0;i--){
  const TdScar*c=&ground[i].key;
  float dy=v[1]-c->ay-c->sx*(v[0]-c->ax)-c->sz*(v[2]-c->az);
  float d=td_dist2(c,v[0],v[2])+dy*dy;
  if(d<minD){minD=d;best=i;}
 }
 return best;
}
static inline uint32_t ground_pixel(uint64_t t,unsigned tb,unsigned bw,unsigned ps,unsigned bits,unsigned x,unsigned y){
  uint32_t q=Gs_VramRead(tb,bw,ps,x,y);
  if(bits==4||bits==8){
   unsigned k=bits==8?(q&0xe7)|((q&8)<<1)|((q&16)>>1):q&15;
   unsigned cpsm=(t>>51)&15,cbp=(t>>37)&16383;
   q=Gs_Expand(Gs_VramRead(cbp,1,cpsm,bits==8?k&15:k&7,bits==8?k>>4:k>>3),cpsm);
  }else q=Gs_Expand(q,ps);
 return q&0xffffff;
}
static const unsigned char bed[51][3]={
 [0]={118,96,58},
 [1]={151,96,64},
 [2]={164,120,79},
 [4]={164,127,77},
 [5]={124,123,122},
 [6]={177,125,79},
 [7]={160,146,107},
 [9]={124,105,77},
 [10]={107,71,42},
 [11]={123,88,57},
 [12]={197,169,129},
 [17]={220,201,141},
 [19]={129,93,58},
 [20]={164,147,101},
 [22]={153,129,112},
 [23]={118,96,58},
 [24]={143,118,81},
 [25]={139,92,65},
 [26]={103,67,45},
 [27]={148,118,96},
 [28]={174,141,92},
 [30]={124,105,77},
 [31]={129,98,68},
 [32]={134,104,82},
 [35]={150,135,106},
 [36]={164,120,79},
 [38]={105,88,68},
 [40]={200,165,110},
 [42]={102,77,60},
 [45]={164,127,77},
 [47]={164,127,77},
 [50]={123,88,57},
};
static int native_turf(int ctx,Contact *p,const float *tex){
 if((unsigned)groundStage>=51 || !bed[groundStage][0])return 0;
 uint64_t t=gGs.tex0[ctx];unsigned tb=t&16383,bw=(t>>14)&63,ps=(t>>20)&63;
 unsigned w=1u<<((t>>26)&15),h=1u<<((t>>30)&15),bits=Gs_PsmBits(ps);
 unsigned sig=ground_pixel(t,tb,bw,ps,bits,3*w/16,5*h/16);
 sig=sig*16777619u^ground_pixel(t,tb,bw,ps,bits,11*w/16,13*h/16);
 sig=sig*16777619u^ground_pixel(t,tb,bw,ps,bits,7*w/16,h/16);
 p->sig=sig;
 /* Only use grassy parts of composite rock/sand textures. */
 if(groundStage!=2 && groundStage!=36 && !(tex[1]>tex[0]*1.015f && tex[1]>tex[2]*1.07f))return 0;
 switch(groundStage){
 case 0: return sig==592353982u||sig==874475956u||sig==1059583297u||sig==1161285031u||sig==1238373491u||sig==1406049542u||sig==1449099223u||sig==1560688950u||sig==1790637613u||sig==1829772385u||sig==2000964870u||sig==2704605637u||sig==2716278707u||sig==3175665989u||sig==3353484728u||sig==3359444087u||sig==3370654260u||sig==3621390128u||sig==3802970356u||sig==4116813012u||sig==4221649206u;
 case 1: return sig==884755016u||sig==937115378u||sig==1303336529u||sig==2916926315u;
 case 2: return sig==64222381u||sig==615254081u||sig==1469038775u||sig==2457022863u||sig==3196109508u;
 case 4: return sig==779268781u||sig==956192053u||sig==1351882624u||sig==1434883188u||sig==1646957709u||sig==2481058039u||sig==3418892144u||sig==4009548869u;
 case 5: return sig==661593450u||sig==4181061408u;
 case 6: return sig==228518373u||sig==362411304u||sig==621271602u||sig==665173497u||sig==676434330u||sig==792386861u||sig==891282587u||sig==1822764914u||sig==1854584447u||sig==1968073238u||sig==2222283871u||sig==2332706325u||sig==3569096723u||sig==3728080844u||sig==3996342636u||sig==4119428116u;
 case 7: return sig==79740025u||sig==443859196u||sig==599295695u||sig==644202256u||sig==1735810129u||sig==1911706288u||sig==1979348996u||sig==2261781377u||sig==2359562351u||sig==2712451366u||sig==2720549474u||sig==2749315363u||sig==3374462943u||sig==3550005557u||sig==3882952305u||sig==4044997496u||sig==4176318472u;
 case 9: return sig==380688260u||sig==634978979u||sig==4257731286u;
 case 10: return sig==114889445u||sig==1252617703u||sig==1812161278u||sig==1846025002u||sig==1985707368u||sig==2012149159u||sig==2041474166u||sig==2135246503u||sig==2233525225u||sig==2317290088u||sig==2688046626u||sig==2852106542u||sig==2951657713u||sig==3245657051u||sig==3502280185u||sig==3840751578u||sig==3938708277u||sig==3962545616u||sig==4136638919u;
 case 11: return sig==257710148u||sig==392276154u||sig==456300022u||sig==1444602090u||sig==1633251468u||sig==2340571491u||sig==2489283909u||sig==4202798715u;
 case 12: return sig==1104357785u||sig==1969582782u||sig==2314940051u||sig==3765599811u||sig==3939822996u;
 case 17: return sig==950668464u||sig==1645228128u||sig==2013619863u||sig==2291451189u||sig==3418644816u||sig==3852037909u||sig==3891984119u||sig==4055770748u||sig==4135139824u||sig==4165029286u;
 case 19: return sig==721939076u||sig==785728705u||sig==1482308861u||sig==1719063738u||sig==3665802394u||sig==3998181375u;
 case 20: return sig==266050491u||sig==1872950120u||sig==2090860869u||sig==2099922334u||sig==2675756973u||sig==3325840508u||sig==3937469679u;
 case 22: return sig==114544853u||sig==124941137u||sig==178596274u||sig==262229481u||sig==1180775760u||sig==3119760768u||sig==3963669884u;
 case 23: return sig==614942897u||sig==975962750u||sig==1175730542u||sig==1233137670u||sig==1346471857u||sig==1530040946u||sig==1781229515u||sig==1885211134u||sig==2000964870u||sig==2046469516u||sig==2183297114u||sig==2640515369u||sig==2801772117u||sig==2804288799u||sig==2891014226u||sig==3168688114u||sig==3302610417u||sig==3505205305u||sig==3600697163u||sig==3713632060u||sig==3738730246u||sig==3833414776u||sig==4066139559u||sig==4116813012u||sig==4221649206u;
 case 24: return sig==68089615u||sig==201510531u||sig==771922597u||sig==1175730542u||sig==1240090788u||sig==1346471857u||sig==1663317810u||sig==1721457381u||sig==1781229515u||sig==1917484967u||sig==2197775517u||sig==2257837226u||sig==2272031668u||sig==2586056266u||sig==2634020233u||sig==2672657712u||sig==2726039883u||sig==2965544073u||sig==3302610417u||sig==3505205305u||sig==3738730246u||sig==4085813588u||sig==4221649206u;
 case 25: return sig==884755016u||sig==937115378u||sig==1303336529u||sig==2916926315u;
 case 26: return sig==884755016u||sig==937115378u||sig==1303336529u||sig==2916926315u;
 case 27: return sig==27019907u||sig==176032784u||sig==853224862u||sig==2392103417u||sig==3484155409u||sig==3680006790u||sig==3720581346u;
 case 28: return sig==430238820u||sig==588268759u||sig==665173497u||sig==700221281u||sig==805666507u||sig==931382493u||sig==1470554265u||sig==1541157718u||sig==1627568385u||sig==1714626099u||sig==2597635626u||sig==2791328502u||sig==2835181815u||sig==2876888743u||sig==3415857109u||sig==3460415538u||sig==3650611257u||sig==3728080844u;
 case 30: return sig==380688260u||sig==634978979u;
 case 31: return sig==1547717588u||sig==1719063738u||sig==1766988030u||sig==3605906661u||sig==3880743893u;
 case 32: return sig==721939076u||sig==785728705u||sig==1330890530u||sig==1482308861u||sig==1719063738u||sig==3998181375u;
 case 35: return sig==822611107u||sig==862342283u||sig==3177551655u||sig==3600697163u;
 case 36: return sig==64222381u||sig==1469038775u;
 case 38: return sig==2897542530u;
 case 40: return sig==3500252773u;
 case 42: return sig==1712521975u;
 case 45: return sig==1434883188u||sig==2510154187u||sig==3387777854u;
 case 47: return sig==1434883188u||sig==2510154187u||sig==3387777854u;
 case 50: return sig==956192053u||sig==1434883188u||sig==1444602090u||sig==1633251468u||sig==2340571491u||sig==2481058039u||sig==3418892144u;
 default:return 0;
 }
}
static int support_texel(int ctx,float u,float v,float *out){
 uint64_t t=gGs.tex0[ctx];unsigned tb=t&16383,bw=(t>>14)&63,ps=(t>>20)&63;
 unsigned w=1u<<((t>>26)&15),h=1u<<((t>>30)&15),bits=Gs_PsmBits(ps);
 if(!bw||w>1024||h>1024||!bits||!isfinite(u)||!isfinite(v)||fabsf(u)>4096||fabsf(v)>4096)return 0;
 int n=0;float sum[3]={0};
 for(int j=-1;j<=1;j++)for(int i=-1;i<=1;i++){
  int x=(int)floorf(u*w)+i*(int)(w/48+1),y=(int)floorf(v*h)+j*(int)(h/48+1);
  uint32_t q=ground_pixel(t,tb,bw,ps,bits,x&(w-1),y&(h-1));
  if(!(q&0xffffff))continue;
  for(int z=0;z<3;z++)sum[z]+=(q>>(8*z))&255;
  n++;
 }
 if(!n)return 0;
 for(int z=0;z<3;z++)out[z]=sum[z]/n;
 return 1;
}
/* Cell's layered shader may return no texel. Match only overlapping grass
   layers in the shipped mesh, once per contact. Both use the same world triangle. */
static int cell_grass(const float *a,const float*b,const float*c){
 static const unsigned evening[]={6821544u,7007525u,7007752u,8067237u,11072523u,11793694u,11867016u,12448365u,13114200u,13114600u,13115400u,13115800u,13165136u,13165936u,13166336u,13167136u,13168736u,13170536u,14019842u,14553609u,19994235u,20114952u,20519222u,21827305u,25555765u,25627976u,26219600u,26219956u,26221200u,26222000u,26222400u,26223200u,26272536u,26272936u,26273736u,26274136u,26275536u,26276136u,26277336u,26277936u,26544280u,26806824u,27127069u,28905393u,28905793u,32442320u,32770800u,32771200u,32970586u,34335982u,38007294u,45225820u,46405155u,49285872u,52431000u,52433800u,52434669u,52435800u,52436200u,52487536u,52487936u,52488536u,52489736u,52490536u,52491136u,52491536u,52492136u,53538066u,59512199u,62778511u,62854894u,65538000u,65541200u,65595336u,65597136u,65597536u,65598136u,65598936u,65599536u,70063728u,72750547u,77982703u,85923179u,90379126u,91752600u,91752975u,91811336u,91811936u,91812536u,91813336u,91813936u,94956457u,97457222u,103606865u,104859600u,104918136u,104918736u,104919336u,104919936u,104920336u,104920936u,114616698u,120122940u,122350700u,122350979u,122351681u,124448485u,124513640u,129887313u,131072395u,131073000u,131073400u,131074200u,131134136u,131134736u,131135336u,131136136u,131136536u,131137129u,131985516u,132180289u,135195704u,135457979u,138931183u,139716661u,142404428u,143847655u,144179696u,144180000u,144180800u,144181200u,144239136u,144241536u,144242136u,144242736u,144243136u,144243936u,144244223u,147321219u,151906299u,157351023u,159837071u,160499732u,161089051u,164104015u,164693734u,165021815u,168560822u,168751411u,169280949u,170387474u,170393975u,170394600u,170453336u,170455736u,170456536u,170456936u,170457536u,170458336u,170458689u,174779179u,175899998u,177146140u,178778528u,178779908u,180815100u,183102351u,183103951u,183363683u,183501278u,183501600u,183560736u,183563136u,183563536u,183564336u,183564936u,183565223u,183565336u,183565802u,188156129u,194376023u,194702231u,195233086u,195823846u,196672623u,201591009u,202303587u,202500440u,203880431u,204274148u,206370967u,208336380u,209715533u,209716200u,209777336u,209779736u,209780248u,210961650u,211810179u,212267431u,212593459u,212727973u,213186825u,213453088u,215607666u,215745876u,216005214u,216332064u,217968954u,219605911u,221444866u,221513915u,222168473u,222295478u,222822854u,222823200u,222882362u,222884736u,222886936u,222887136u,222887382u,223737035u,224586758u,224850167u,225969875u,226363254u,227740400u,228847461u,228913311u,229305745u,230426111u,230681706u,230682362u,230885426u,232714339u,234614276u,234614476u,236911269u,239144044u,241497376u,242092764u,242809512u,244321239u,249037076u,249037800u,249038200u,249039000u,249096588u,249097336u,249097636u,249097836u,249098536u,249098936u,249101336u,249101782u,253623045u,253752477u,254020254u,260901355u,262144422u,262144800u,262145600u,262146000u,262203961u,262204336u,262205136u,262205536u,262206336u,262208336u,262208736u,263779318u,265091738u,265483503u,278130156u,279382629u,286718539u,286784229u,286979225u,288358622u,288359400u,288359800u,288360600u,288418161u,288418936u,288419336u,288420136u,288420536u,288422936u,288552208u,289536502u,293075374u,293734874u,294319482u,297399991u,298121367u,299693856u,301267013u,301466000u,301466400u,301467200u,301467600u,301525536u,301525936u,301526736u,301527136u,301527936u,301530336u,305002918u,305269331u,305853900u,308148164u,316672567u,317781464u,317781864u,317977472u,321123600u,325978601u,326764681u,326824215u,327680200u,327681000u,327681400u,327739736u,327740536u,327740936u,327744136u,327744536u,329578560u,330166951u,334432635u,339540432u,339871681u,339931215u,340787600u,340788000u,340788800u,340847136u,340847536u,340848336u,340851900u,340852699u,358811753u,365754974u,366145676u,366733725u,367001800u,367002600u,367003000u,367062136u,367062536u,367066100u,367067099u,371984489u,379258816u,379841125u,380109200u,380109600u,380110400u,380169136u,380169936u,380170197u,380173077u,380173407u,380174228u,396232809u,404883483u,405989982u,406323400u,406324200u,406324600u,406383736u,406384136u,406384597u,406387426u,406387642u,406388665u,414189502u,419425193u,419430800u,419431200u,419432000u,419491536u,419491854u,419494685u,419494910u,419495753u,419497811u,435416956u,438241186u,438496291u,445509124u,445645000u,445645800u,445646200u,445706193u,445709085u,445709204u,445710224u,449120122u,451538158u,456066815u,458229268u,458616524u,458752400u,458752800u,458816439u,458817263u,459796620u,459864692u,476579244u,483847861u,484966600u,484967400u,485030771u,485031776u,486011162u,486079143u,488834404u,496105551u,496169642u,496698628u,497086536u,498074000u,498074400u,498138776u,499186143u,500297133u,505279760u,508163544u,508163944u,508359552u,523301136u,524285400u,524285800u,524288200u,524350136u,524352079u,524353336u,525397631u,536014899u,537392400u,537393200u,537457536u,537459079u,537460108u,537460336u,539946510u,546826776u,561834762u,562163435u,563278098u,563607000u,563607400u,563671736u,563673573u,574877755u,576779136u,576779536u,576780336u,576780630u,596897091u,600241170u,600241570u,603712150u,605354063u,605354358u,615708497u,617865726u,620818454u,632681031u,640478655u,646702829u,651360216u,673900910u,677769872u,680981929u,725084470u,726332870u,738258600u,768144499u,783282286u,837480504u,3117616227u,3173256057u,3188854433u,3250525704u,3259895215u,3262062433u,3273270502u,3280347487u,3291418832u,3313835009u,3327268990u,3339263750u,3354797431u,3370127195u,3387436064u,3395098121u,3396997663u,3401785498u,3426429067u,3430362806u,3459330239u,3475704480u,3477276379u,3487431028u,3488483558u,3493928473u,3499560467u,3501983020u,3506965542u,3507548215u,3510105283u,3514512624u,3517450271u,3519940053u,3521318818u,3528339748u,3531405311u,3538946167u,3540512426u,3541306052u,3544524675u,3548001150u,3550744471u,3553555276u,3567132688u,3568437997u,3573414340u,3575188838u,3577622406u,3580896094u,3592826313u,3594135896u,3596561208u,3597610187u,3605851832u,3614772544u,3632462065u,3633902628u,3635153581u,3639807835u,3651596360u,3667522196u,3667720846u,3667721246u,3669947851u,3669948251u,3670739497u,3680571255u,3687706319u,3690205958u,3691121481u,3691121881u,3691122281u,3694072182u,3713864584u,3716738955u,3716739755u,3717730808u,3718250696u,3718251496u,3718253096u,3718253896u,3718254296u,3718313432u,3718313832u,3718314632u,3718315032u,3718315832u,3718382971u,3718383771u,3727496272u,3729846555u,3731358096u,3731358496u,3731360496u,3731360896u,3731361696u,3731362096u,3731420032u,3731420432u,3731421232u,3731421632u,3731422432u,3731422832u,3731490371u,3731490771u,3757572296u,3757573096u,3757573496u,3757574296u,3757574696u,3757575496u,3757575896u,3757576696u,3757577096u,3757633832u,3757634232u,3757635032u,3757635432u,3757636232u,3757636632u,3757637432u,3770679696u,3770680096u,3770680896u,3770681296u,3770682096u,3770682496u,3770683296u,3770683696u,3770684496u,3770740832u,3770741632u,3770742032u,3770742832u,3770743232u,3770744032u,3770744432u,3796893896u,3796894696u,3796895096u,3796895896u,3796896296u,3796897096u,3796897496u,3796898296u,3796898696u,3796955332u,3796955832u,3796956632u,3796957032u,3796957832u,3796958232u,3796959032u,3810001296u,3810001696u,3810002496u,3810002896u,3810003696u,3810004096u,3810004896u,3810005296u,3810006096u,3810062732u,3810063232u,3810063632u,3810064432u,3810064832u,3810065632u,3810066032u,3816418909u,3823038254u,3825724839u,3835887816u,3835952952u,3836145029u,3836216296u,3836216696u,3836217496u,3836217896u,3836218696u,3836219096u,3836219896u,3836220296u,3836277132u,3836277432u,3836278232u,3836278632u,3836279432u,3836279832u,3847876083u,3848995216u,3849191024u,3849254968u,3849255368u,3849323296u,3849324096u,3849324496u,3849325296u,3849325696u,3849326496u,3849326896u,3849327696u,3849384832u,3849385232u,3849518304u,3851546540u,3858100364u,3860918000u,3868653498u,3868721443u,3871010495u,3875273360u,3875535896u,3875537896u,3875538296u,3875539096u,3875539496u,3875540296u,3875540696u,3875541496u,3875541896u,3875599032u,3875599832u,3876385231u,3876847416u,3878746176u,3879469201u,3881430828u,3882348701u,3883003253u,3883792075u,3884057106u,3884972205u,3887398965u,3887856055u,3888119008u,3888644896u,3888645696u,3888646096u,3888646896u,3888647296u,3888648096u,3888648496u,3888649296u,3888649696u,3888706432u,3888706832u,3889032472u,3889623354u,3889757808u,3890343882u,3894734327u,3896899369u,3896902061u,3904829896u,3907776759u,3910729485u,3913153083u,3913870784u,3914596851u,3914859496u,3914859896u,3914860696u,3914861096u,3914861896u,3914862296u,3914863096u,3914863496u,3914864296u,3914918994u,3914920632u,3914921432u,3914921727u,3915512948u,3916372019u,3916623498u,3918067603u,3918396092u,3920163127u,3920953686u,3922459426u,3922460304u,3923176330u,3925471182u,3927437723u,3927439356u,3927899052u,3927966496u,3927967296u,3927967596u,3927967796u,3927968496u,3927968896u,3927969696u,3927970096u,3927970896u,3927971296u,3928026232u,3928028032u,3928028432u,3929472499u,3929479419u,3930717500u,3930779347u,3933595395u,3934322931u,3934513696u,3936612378u,3937400880u,3937532217u,3939362760u,3939363160u,3942844381u,3942844581u,3945400239u,3945465406u,3945722274u,3946377920u,3946645723u,3947956027u,3950315821u,3950381645u,3953264167u,3953779313u,3954180296u,3954181096u,3954183496u,3954183896u,3954184696u,3954185096u,3954185896u,3954186296u,3954238832u,3954239232u,3954240032u,3954240432u,3954241032u,3954243032u,3954243432u,3954374969u,3955093479u,3955094306u,3955820928u,3956210107u,3959227858u,3960733596u,3961715266u,3962892456u,3963810742u,3964536098u,3966372508u,3967287696u,3967288096u,3967290496u,3967291296u,3967291696u,3967292496u,3967292896u,3967293696u,3967294096u,3967345832u,3967346632u,3967347032u,3967347832u,3967348432u,3967350032u,3967350832u,3967542076u,3967810473u,3968136220u,3968925196u,3970173759u,3970366777u,3971674667u,3972987528u,3973840596u,3973968161u,3975281777u,3977643381u,3982881330u,3984128648u,3984262480u,3986158244u,3986748672u,3987534860u,3992318048u,3993297623u,3993373406u,3993502696u,3993505096u,3993505496u,3993506296u,3993506696u,3993507496u,3993507896u,3993508496u,3993560432u,3993560832u,3993561632u,3993562032u,3993562632u,3996316407u,3997369596u,3998282024u,3999200558u,4000979794u,4003531607u,4006010951u,4006016518u,4006208379u,4006609443u,4006609696u,4006612096u,4006612896u,4006613296u,4006614096u,4006614496u,4006615296u,4006667432u,4006668232u,4006668632u,4006669432u,4006670032u,4006672180u,4007391876u,4008641874u,4012634408u,4014086994u,4014863184u,4018998016u,4021552453u,4023250572u,4025021820u,4025282629u,4025871497u,4026790790u,4027510284u,4028755769u,4030066073u,4030259316u,4032684811u,4032826696u,4032827096u,4032827896u,4032828296u,4032829096u,4032829496u,4032830096u,4032882032u,4032882432u,4032883232u,4035185506u,4035374213u,4036292732u,4036429038u,4038784534u,4039570106u,4041083628u,4041337904u,4043834719u,4043895136u,4044942188u,4045933696u,4045934496u,4045934896u,4045935696u,4045936096u,4045936896u,4045937371u,4045989032u,4045989832u,4045990232u,4046250864u,4048423607u,4048750039u,4050377588u,4052088239u,4052289331u,4052677487u,4052874338u,4053928330u,4054452250u,4054517295u,4054638630u,4054976658u,4055632485u,4056876969u,4057336041u,4061589754u,4063620043u,4065713705u,4065719128u,4066243680u,4066375120u,4072145938u,4072146296u,4072146996u,4072147196u,4072147496u,4072148296u,4072148696u,4072149496u,4072149896u,4072150696u,4072151096u,4072203632u,4072204032u,4072204832u,4072600629u,4073579185u,4075483452u,4077644720u,4078826148u,4079285816u,4079294720u,4083937697u,4085181265u,4085252978u,4085253696u,4085254096u,4085254896u,4085255296u,4085256096u,4085256496u,4085257296u,4085257696u,4085310632u,4085311432u,4085311832u,4085642305u,4086489890u,4091868156u,4091933499u,4092401920u,4093179316u,4101108062u,4102877989u,4103662499u,4103992337u,4104904323u,4106220936u,4108448751u,4111135500u,4111467896u,4111468696u,4111469096u,4111469896u,4111470296u,4111471096u,4111471496u,4111472296u,4111472696u,4111474394u,4111474794u,4111475096u,4111525232u,4111525632u,4111526432u,4111867454u,4112704090u,4115591597u,4116700277u,4116771797u,4116835129u,4118541836u,4119851630u,4122932183u,4123193673u,4123531530u,4124575296u,4124575696u,4124576496u,4124576896u,4124577696u,4124578096u,4124578896u,4124579296u,4124581794u,4124582496u,4124631832u,4124632232u,4124633032u,4124633432u,4124974496u,4125614359u,4125944765u,4129948179u,4129948448u,4130533652u,4130860085u,4131189594u,4131321153u,4133745339u,4134399377u,4134923386u,4136038463u,4136038663u,4141740602u,4142861565u,4143061205u,4143116388u,4143116588u,4143652114u,4145417945u,4146261705u,4146327962u,4146584992u,4146720577u,4146916932u,4148431605u,4148825177u,4150523349u,4150648973u,4150788627u,4150789096u,4150789496u,4150790296u,4150792696u,4150793096u,4150793896u,4150796296u,4150796696u,4150846032u,4150846832u,4150847232u,4150848032u,4150848432u,4150851432u,4150988189u,4152750074u,4153544169u,4154258401u,4154461152u,4154654851u,4156759272u,4156954696u,4157804299u,4158118782u,4160290616u,4160621257u,4160744950u,4161204839u,4162980348u,4163178450u,4163630349u,4163639221u,4163895627u,4163896096u,4163896896u,4163897296u,4163899696u,4163900496u,4163900896u,4163902896u,4163903296u,4163904096u,4163952904u,4163953432u,4163953832u,4163954632u,4163955032u,4163958832u,4164217977u,4166447557u,4167693084u,4170521564u,4172869866u,4177857159u,4180152142u,4182382482u,4182644357u,4184075299u,4185918058u,4188462374u,4190111896u,4190114296u,4190114696u,4190117096u,4190117896u,4190118296u,4190167632u,4190168432u,4190168832u,4190169632u,4190171232u,4190171832u,4190172632u,4190173032u,4190837724u,4192015887u,4193914851u,4193971954u,4195801888u,4196461480u,4197255647u,4199486826u,4200730442u,4202240783u,4202425878u,4202818358u,4203218896u,4203221296u,4203222096u,4203224496u,4203224896u,4203225696u,4203275032u,4203275432u,4203276232u,4203276632u,4203278632u,4203279232u,4203279632u,4203280432u,4206890811u,4211018323u,4211666168u,4211731956u,4214624072u,4217828165u,4218418488u,4218942477u,4219597937u,4221439807u,4222348156u,4222751250u,4222751650u,4222880354u,4223069395u,4223333754u,4223726270u,4224114021u,4227200461u,4229433496u,4229439496u,4229439896u,4229489232u,4229490032u,4229490432u,4229491232u,4229492432u,4229492832u,4229494632u,4230935142u,4230994770u,4231460390u,4232974765u,4233240105u,4234088371u,4235266543u,4235914030u,4236176646u,4237423181u,4238669426u,4239596926u,4239986390u,4240576691u,4241879577u,4242540496u,4242546496u,4242547296u,4242596632u,4242597032u,4242597832u,4242598232u,4242599432u,4242600232u,4242602032u,4243066316u,4244310713u,4246477857u,4246867301u,4248177670u,4248890196u,4248902917u,4249218228u,4249423531u,4251585266u,4252113829u,4252241100u,4255184425u,4258520396u,4259646792u,4260630208u,4262004888u,4262005288u,4265020544u,4267379440u,4267645889u,4268093977u,4268681998u,4268747988u,4268760296u,4268761096u,4268761496u,4268810832u,4268811632u,4268812032u,4268812832u,4268814032u,4268814432u,4268816232u,4268885968u,4269677344u,4270846541u,4272158295u,4277334641u,4278262453u,4279236068u,4281789270u,4281867696u,4281868096u,4281868896u,4281918232u,4281918632u,4281919432u,4281919832u,4281920805u,4281921032u,4281921832u,4281923632u,4284151182u,4284215949u,4286387263u,4286650734u,4287632848u,4288869703u,4289337998u,4290835133u,4293007584u};
 static const unsigned day[]={6821544u,7007525u,7007752u,8067237u,11072523u,11793694u,11867016u,12448365u,13114200u,13114600u,13115400u,13115800u,13165136u,13165936u,13166336u,13167136u,13168736u,13170536u,14019842u,14553609u,19994235u,20114952u,20519222u,21827305u,25555765u,25627976u,26219600u,26219956u,26221200u,26222000u,26222400u,26223200u,26272536u,26272936u,26273736u,26274136u,26275536u,26276136u,26277336u,26277936u,26544280u,26806824u,27127069u,28905393u,28905793u,32442320u,32770800u,32771200u,32970586u,34335982u,38007294u,45225820u,46405155u,49285872u,52431000u,52433800u,52434669u,52435800u,52436200u,52487536u,52487936u,52488536u,52489736u,52490536u,52491136u,52491536u,52492136u,53538066u,59512199u,62778511u,62854894u,65538000u,65541200u,65595336u,65597136u,65597536u,65598136u,65598936u,65599536u,70063728u,72750547u,77982703u,85923179u,90379126u,91752600u,91752975u,91811336u,91811936u,91812536u,91813336u,91813936u,94956457u,97457222u,103606865u,104859600u,104918136u,104918736u,104919336u,104919936u,104920336u,104920936u,114616698u,120122940u,122350700u,122350979u,122351681u,124448485u,124513640u,129887313u,131072395u,131073000u,131073400u,131074200u,131134136u,131134736u,131135336u,131136136u,131136536u,131137129u,131985516u,132180289u,135195704u,135457979u,138931183u,139716661u,142404428u,143847655u,144179696u,144180000u,144180800u,144181200u,144239136u,144241536u,144242136u,144242736u,144243136u,144243936u,144244223u,147321219u,151906299u,157351023u,159837071u,160499732u,161089051u,164104015u,164693734u,165021815u,168560822u,168751411u,169280949u,170387474u,170393975u,170394600u,170453336u,170455736u,170456536u,170456936u,170457536u,170458336u,170458689u,174779179u,175899998u,177146140u,178778528u,178779908u,180815100u,183102351u,183103951u,183363683u,183501278u,183501600u,183560736u,183563136u,183563536u,183564336u,183564936u,183565223u,183565336u,183565802u,188156129u,194376023u,194702231u,195233086u,195823846u,196672623u,201591009u,202303587u,202500440u,203880431u,204274148u,206370967u,208336380u,209715533u,209716200u,209777336u,209779736u,209780248u,210961650u,211810179u,212267431u,212593459u,212727973u,213186825u,213453088u,215607666u,215745876u,216005214u,216332064u,217968954u,219605911u,221444866u,221513915u,222168473u,222295478u,222822854u,222823200u,222882362u,222884736u,222886936u,222887136u,222887382u,223737035u,224586758u,224850167u,225969875u,226363254u,227740400u,228847461u,228913311u,229305745u,230426111u,230681706u,230682362u,230885426u,232714339u,234614276u,234614476u,236911269u,239144044u,241497376u,242092764u,242809512u,244321239u,249037076u,249037800u,249038200u,249039000u,249096588u,249097336u,249097636u,249097836u,249098536u,249098936u,249101336u,249101782u,253623045u,253752477u,254020254u,260901355u,262144422u,262144800u,262145600u,262146000u,262203961u,262204336u,262205136u,262205536u,262206336u,262208336u,262208736u,263779318u,265091738u,265483503u,278130156u,279382629u,286718539u,286784229u,286979225u,288358622u,288359400u,288359800u,288360600u,288418161u,288418936u,288419336u,288420136u,288420536u,288422936u,288552208u,289536502u,293075374u,293734874u,294319482u,297399991u,298121367u,299693856u,301267013u,301466000u,301466400u,301467200u,301467600u,301525536u,301525936u,301526736u,301527136u,301527936u,301530336u,305002918u,305269331u,305853900u,308148164u,316672567u,317781464u,317781864u,317977472u,321123600u,325978601u,326764681u,326824215u,327680200u,327681000u,327681400u,327739736u,327740536u,327740936u,327744136u,327744536u,329578560u,330166951u,334432635u,339540432u,339871681u,339931215u,340787600u,340788000u,340788800u,340847136u,340847536u,340848336u,340851900u,340852699u,358811753u,365754974u,366145676u,366733725u,367001800u,367002600u,367003000u,367062136u,367062536u,367066100u,367067099u,371984489u,379258816u,379841125u,380109200u,380109600u,380110400u,380169136u,380169936u,380170197u,380173077u,380173407u,380174228u,396232809u,404883483u,405989982u,406323400u,406324200u,406324600u,406383736u,406384136u,406384597u,406387426u,406387642u,406388665u,414189502u,419425193u,419430800u,419431200u,419432000u,419491536u,419491854u,419494685u,419494910u,419495753u,419497811u,435416956u,438241186u,438496291u,445509124u,445645000u,445645800u,445646200u,445706193u,445709085u,445709204u,445710224u,449120122u,451538158u,456066815u,458229268u,458616524u,458752400u,458752800u,458816439u,458817263u,459796620u,459864692u,476579244u,483847861u,484966600u,484967400u,485030771u,485031776u,486011162u,486079143u,488834404u,496105551u,496169642u,496698628u,497086536u,498074000u,498074400u,498138776u,499186143u,500297133u,505279760u,508163544u,508163944u,508359552u,523301136u,524285400u,524285800u,524288200u,524350136u,524352079u,524353336u,525397631u,536014899u,537392400u,537393200u,537457536u,537459079u,537460108u,537460336u,539946510u,546826776u,561834762u,562163435u,563278098u,563607000u,563607400u,563671736u,563673573u,574877755u,576779136u,576779536u,576780336u,576780630u,596897091u,600241170u,600241570u,603712150u,605354063u,605354358u,615708497u,617865726u,620818454u,632681031u,640478655u,646702829u,651360216u,673900910u,677769872u,680981929u,725084470u,726332870u,738258600u,768144499u,783282286u,837480504u,3117616227u,3173256057u,3188854433u,3250525704u,3259895215u,3262062433u,3273270502u,3280347487u,3291418832u,3313835009u,3327268990u,3339263750u,3354797431u,3370127195u,3387436064u,3395098121u,3396997663u,3401785498u,3426429067u,3430362806u,3459330239u,3475704480u,3477276379u,3487431028u,3488483558u,3493928473u,3499560467u,3501983020u,3506965542u,3507548215u,3510105283u,3514512624u,3517450271u,3519940053u,3521318818u,3528339748u,3531405311u,3538946167u,3540512426u,3541306052u,3544524675u,3548001150u,3550744471u,3553555276u,3567132688u,3568437997u,3573414340u,3575188838u,3577622406u,3580896094u,3592826313u,3594135896u,3596561208u,3597610187u,3605851832u,3614772544u,3632462065u,3633902628u,3635153581u,3639807835u,3651596360u,3667522196u,3667720846u,3667721246u,3669947851u,3669948251u,3670739497u,3680571255u,3687706319u,3690205958u,3691121481u,3691121881u,3691122281u,3694072182u,3713864584u,3716738955u,3716739755u,3717730808u,3718250696u,3718251496u,3718253096u,3718253896u,3718254296u,3718313432u,3718313832u,3718314632u,3718315032u,3718315832u,3718382971u,3718383771u,3727496272u,3729846555u,3731358096u,3731358496u,3731360496u,3731360896u,3731361696u,3731362096u,3731420032u,3731420432u,3731421232u,3731421632u,3731422432u,3731422832u,3731490371u,3731490771u,3757572296u,3757573096u,3757573496u,3757574296u,3757574696u,3757575496u,3757575896u,3757576696u,3757577096u,3757633832u,3757634232u,3757635032u,3757635432u,3757636232u,3757636632u,3757637432u,3770679696u,3770680096u,3770680896u,3770681296u,3770682096u,3770682496u,3770683296u,3770683696u,3770684496u,3770740832u,3770741632u,3770742032u,3770742832u,3770743232u,3770744032u,3770744432u,3796893896u,3796894696u,3796895096u,3796895896u,3796896296u,3796897096u,3796897496u,3796898296u,3796898696u,3796955332u,3796955832u,3796956632u,3796957032u,3796957832u,3796958232u,3796959032u,3810001296u,3810001696u,3810002496u,3810002896u,3810003696u,3810004096u,3810004896u,3810005296u,3810006096u,3810062732u,3810063232u,3810063632u,3810064432u,3810064832u,3810065632u,3810066032u,3816418909u,3823038254u,3825724839u,3835887816u,3835952952u,3836145029u,3836216296u,3836216696u,3836217496u,3836217896u,3836218696u,3836219096u,3836219896u,3836220296u,3836277132u,3836277432u,3836278232u,3836278632u,3836279432u,3836279832u,3847876083u,3848995216u,3849191024u,3849254968u,3849255368u,3849323296u,3849324096u,3849324496u,3849325296u,3849325696u,3849326496u,3849326896u,3849327696u,3849384832u,3849385232u,3849518304u,3851546540u,3858100364u,3860918000u,3868653498u,3868721443u,3871010495u,3875273360u,3875535896u,3875537896u,3875538296u,3875539096u,3875539496u,3875540296u,3875540696u,3875541496u,3875541896u,3875599032u,3875599832u,3876385231u,3876847416u,3878746176u,3879469201u,3881430828u,3882348701u,3883003253u,3883792075u,3884057106u,3884972205u,3887398965u,3887856055u,3888119008u,3888644896u,3888645696u,3888646096u,3888646896u,3888647296u,3888648096u,3888648496u,3888649296u,3888649696u,3888706432u,3888706832u,3889032472u,3889623354u,3889757808u,3890343882u,3894734327u,3896899369u,3896902061u,3904829896u,3907776759u,3910729485u,3913153083u,3913870784u,3914596851u,3914859496u,3914859896u,3914860696u,3914861096u,3914861896u,3914862296u,3914863096u,3914863496u,3914864296u,3914918994u,3914920632u,3914921432u,3914921727u,3915512948u,3916372019u,3916623498u,3918067603u,3918396092u,3920163127u,3920953686u,3922459426u,3922460304u,3923176330u,3925471182u,3927437723u,3927439356u,3927899052u,3927966496u,3927967296u,3927967596u,3927967796u,3927968496u,3927968896u,3927969696u,3927970096u,3927970896u,3927971296u,3928026232u,3928028032u,3928028432u,3929472499u,3929479419u,3930717500u,3930779347u,3933595395u,3934322931u,3934513696u,3936612378u,3937400880u,3937532217u,3939362760u,3939363160u,3942844381u,3942844581u,3945400239u,3945465406u,3945722274u,3946377920u,3946645723u,3947956027u,3950315821u,3950381645u,3953264167u,3953779313u,3954180296u,3954181096u,3954183496u,3954183896u,3954184696u,3954185096u,3954185896u,3954186296u,3954238832u,3954239232u,3954240032u,3954240432u,3954241032u,3954243032u,3954243432u,3954374969u,3955093479u,3955094306u,3955820928u,3956210107u,3959227858u,3960733596u,3961715266u,3962892456u,3963810742u,3964536098u,3966372508u,3967287696u,3967288096u,3967290496u,3967291296u,3967291696u,3967292496u,3967292896u,3967293696u,3967294096u,3967345832u,3967346632u,3967347032u,3967347832u,3967348432u,3967350032u,3967350832u,3967542076u,3967810473u,3968136220u,3968925196u,3970173759u,3970366777u,3971674667u,3972987528u,3973840596u,3973968161u,3975281777u,3977643381u,3982881330u,3984128648u,3984262480u,3986158244u,3986748672u,3987534860u,3992318048u,3993297623u,3993373406u,3993502696u,3993505096u,3993505496u,3993506296u,3993506696u,3993507496u,3993507896u,3993508496u,3993560432u,3993560832u,3993561632u,3993562032u,3993562632u,3996316407u,3997369596u,3998282024u,3999200558u,4000979794u,4003531607u,4006010951u,4006016518u,4006208379u,4006609443u,4006609696u,4006612096u,4006612896u,4006613296u,4006614096u,4006614496u,4006615296u,4006667432u,4006668232u,4006668632u,4006669432u,4006670032u,4006672180u,4007391876u,4008641874u,4012634408u,4014086994u,4014863184u,4018998016u,4021552453u,4023250572u,4025021820u,4025282629u,4025871497u,4026790790u,4027510284u,4028755769u,4030066073u,4030259316u,4032684811u,4032826696u,4032827096u,4032827896u,4032828296u,4032829096u,4032829496u,4032830096u,4032882032u,4032882432u,4032883232u,4035185506u,4035374213u,4036292732u,4036429038u,4038784534u,4039570106u,4041083628u,4041337904u,4043834719u,4043895136u,4044942188u,4045933696u,4045934496u,4045934896u,4045935696u,4045936096u,4045936896u,4045937371u,4045989032u,4045989832u,4045990232u,4046250864u,4048423607u,4048750039u,4050377588u,4052088239u,4052289331u,4052677487u,4052874338u,4053928330u,4054452250u,4054517295u,4054638630u,4054976658u,4055632485u,4056876969u,4057336041u,4061589754u,4063620043u,4065713705u,4065719128u,4066243680u,4066375120u,4072145938u,4072146296u,4072146996u,4072147196u,4072147496u,4072148296u,4072148696u,4072149496u,4072149896u,4072150696u,4072151096u,4072203632u,4072204032u,4072204832u,4072600629u,4073579185u,4075483452u,4077644720u,4078826148u,4079285816u,4079294720u,4083937697u,4085181265u,4085252978u,4085253696u,4085254096u,4085254896u,4085255296u,4085256096u,4085256496u,4085257296u,4085257696u,4085310632u,4085311432u,4085311832u,4085642305u,4086489890u,4091868156u,4091933499u,4092401920u,4093179316u,4101108062u,4102877989u,4103662499u,4103992337u,4104904323u,4106220936u,4108448751u,4111135500u,4111467896u,4111468696u,4111469096u,4111469896u,4111470296u,4111471096u,4111471496u,4111472296u,4111472696u,4111474394u,4111474794u,4111475096u,4111525232u,4111525632u,4111526432u,4111867454u,4112704090u,4115591597u,4116700277u,4116771797u,4116835129u,4118541836u,4119851630u,4122932183u,4123193673u,4123531530u,4124575296u,4124575696u,4124576496u,4124576896u,4124577696u,4124578096u,4124578896u,4124579296u,4124581794u,4124582496u,4124631832u,4124632232u,4124633032u,4124633432u,4124974496u,4125614359u,4125944765u,4129948179u,4129948448u,4130533652u,4130860085u,4131189594u,4131321153u,4133745339u,4134399377u,4134923386u,4136038463u,4136038663u,4141740602u,4142861565u,4143061205u,4143116388u,4143116588u,4143652114u,4145417945u,4146261705u,4146327962u,4146584992u,4146720577u,4146916932u,4148431605u,4148825177u,4150523349u,4150648973u,4150788627u,4150789096u,4150789496u,4150790296u,4150792696u,4150793096u,4150793896u,4150796296u,4150796696u,4150846032u,4150846832u,4150847232u,4150848032u,4150848432u,4150851432u,4150988189u,4152750074u,4153544169u,4154258401u,4154461152u,4154654851u,4156759272u,4156954696u,4157804299u,4158118782u,4160290616u,4160621257u,4160744950u,4161204839u,4162980348u,4163178450u,4163630349u,4163639221u,4163895627u,4163896096u,4163896896u,4163897296u,4163899696u,4163900496u,4163900896u,4163902896u,4163903296u,4163904096u,4163952904u,4163953432u,4163953832u,4163954632u,4163955032u,4163958832u,4164217977u,4166447557u,4167693084u,4170521564u,4172869866u,4177857159u,4180152142u,4182382482u,4182644357u,4184075299u,4185918058u,4188462374u,4190111896u,4190114296u,4190114696u,4190117096u,4190117896u,4190118296u,4190167632u,4190168432u,4190168832u,4190169632u,4190171232u,4190171832u,4190172632u,4190173032u,4190837724u,4192015887u,4193914851u,4193971954u,4195801888u,4196461480u,4197255647u,4199486826u,4200730442u,4202240783u,4202425878u,4202818358u,4203218896u,4203221296u,4203222096u,4203224496u,4203224896u,4203225696u,4203275032u,4203275432u,4203276232u,4203276632u,4203278632u,4203279232u,4203279632u,4203280432u,4206890811u,4211018323u,4211666168u,4211731956u,4214624072u,4217828165u,4218418488u,4218942477u,4219597937u,4221439807u,4222348156u,4222751250u,4222751650u,4222880354u,4223069395u,4223333754u,4223726270u,4224114021u,4227200461u,4229433496u,4229439496u,4229439896u,4229489232u,4229490032u,4229490432u,4229491232u,4229492432u,4229492832u,4229494632u,4230935142u,4230994770u,4231460390u,4232974765u,4233240105u,4234088371u,4235266543u,4235914030u,4236176646u,4237423181u,4238669426u,4239596926u,4239986390u,4240576691u,4241879577u,4242540496u,4242546496u,4242547296u,4242596632u,4242597032u,4242597832u,4242598232u,4242599432u,4242600232u,4242602032u,4243066316u,4244310713u,4246477857u,4246867301u,4248177670u,4248890196u,4248902917u,4249218228u,4249423531u,4251585266u,4252113829u,4252241100u,4255184425u,4258520396u,4259646792u,4260630208u,4262004888u,4262005288u,4265020544u,4267379440u,4267645889u,4268093977u,4268681998u,4268747988u,4268760296u,4268761096u,4268761496u,4268810832u,4268811632u,4268812032u,4268812832u,4268814032u,4268814432u,4268816232u,4268885968u,4269677344u,4270846541u,4272158295u,4277334641u,4278262453u,4279236068u,4281789270u,4281867696u,4281868096u,4281868896u,4281918232u,4281918632u,4281919432u,4281919832u,4281920805u,4281921032u,4281921832u,4281923632u,4284151182u,4284215949u,4286387263u,4286650734u,4287632848u,4288869703u,4289337998u,4290835133u,4293007584u};
 int scale=Port_Setting("map_scale_profile",0);
 float factor=scale==2?1.f:scale==3?.5f:2.f;
 float x=(a[0]+b[0]+c[0])*factor,z=(a[2]+b[2]+c[2])*factor;
 if(!(fabsf(x)<32000 && fabsf(z)<32000))return 0;
 unsigned key=((unsigned)(int)nearbyintf(x)<<16)|((unsigned)(int)nearbyintf(z)&65535);
 const unsigned *keys=groundStage==6?evening:day;
 int lo=0,hi=groundStage==6?sizeof(evening)/sizeof(*evening):sizeof(day)/sizeof(*day);
 while(lo<hi){int m=(lo+hi)/2;if(keys[m]==key)return 1;if(keys[m]<key)lo=m+1;else hi=m;}
 return 0;
}
static void support_probe(int ctx,const float*v,const TcEntry*e,int opaque){
 for(unsigned j=0;j+2<e->count;j++){
  if(!e->changed[j])continue;
  const float*a=v+12*j,*b=a+12,*c=b+12;
  float x=b[0]-a[0],z=b[2]-a[2],X=c[0]-a[0],Z=c[2]-a[2],det=x*Z-z*X;
  if(!isfinite(det)||fabsf(det)<.00001f)continue;
  for(int t=0;t<groundN;t++){
   Contact*p=ground+t;if(p->ready||p->probes>=48)continue;
   const TdScar*f=&p->key;
   float dx=f->ax-a[0],dz=f->az-a[2];
   float r=(dx*Z-dz*X)/det,s=(x*dz-z*dx)/det;
   if(!isfinite(r)||!isfinite(s))continue;
   r=td_max(0,r);s=td_max(0,s);if(r+s>1){float q=1/(r+s);r*=q;s*=q;}
   float h=1-r-s,dy=h*a[1]+r*b[1]+s*c[1]-f->ay;
   dx-=r*x+s*X;dz-=r*z+s*Z;
   float cost=dx*dx+dz*dz+dy*dy*16+(opaque?0:.001f);
   int retry=(groundStage==6||groundStage==28)&&p->probes&&!p->sig&&cost<=p->cost+.002f;
   if((!retry&&!(cost<p->cost))||cost>f->r*f->r)continue;
   float tex[3];int sampled=support_texel(ctx,h*a[8]+r*b[8]+s*c[8],h*a[9]+r*b[9]+s*c[9],tex);if(retry&&!sampled&&cost>=p->cost)continue;
   for(int k=0;k<3;k++){
    float shade=h*a[4+k]+r*b[4+k]+s*c[4+k];
    if(!isfinite(shade))shade=128;
    p->rgb[k]=td_clamp(sampled?tex[k]*td_clamp(shade/128,.55f,1.4f):shade,0,255);
   }
   p->sig=0;
   p->turf=sampled && native_turf(ctx,p,tex);
   if((groundStage==6||groundStage==28)&&!p->sig&&cost<.01f&&cell_grass(a,b,c)){
    p->turf=1;

   }p->probes++;p->cost=cost;p->dy=dy;
  }
 }
}
static void support_paint(float*v,size_t n,int index){
 if(!groundN||loadedSoil<0||loadedSoil>=62)return;
 const float*base=soilAvg[loadedSoil];
 if(base[0]+base[1]+base[2]<5)return;
 int prev=-1;float gain[3]={1,1,1};
 for(size_t j=0;j<n;j+=3,v+=36){
  int i=index>=0?index:closest_site(v);
  Contact*p=ground+i;
  if(!p->ready)continue;
  if(prev!=i){
   prev=i;
   // Keep the broken rock grain. Stronger substrate contribution on bare paving.
   float mix=groundStage==16||groundStage==44?.24f:.56f;
   if(loadedSoil>=59)mix=.16f;
   for(int k=0;k<3;k++){
    /* Retain the native granular texture but expose the soil below green turf.
       The existing soil alpha already blends the lip back into the grass. */
    if(p->turf){
     float light=td_clamp((p->rgb[0]+p->rgb[1]+p->rgb[2])/250.f,.82f,1.18f);
     float earth=bed[groundStage][k];
     gain[k]=td_clamp(light*earth/(base[k]+.01f),.55f,2.05f);
     continue;
    }
    float target=td_clamp(.8f*p->rgb[k],28,212);
    gain[k]=td_clamp(1+mix*(target/(base[k]+.01f)-1),.61f,1.76f);
   }
  }
  for(int j2=0;j2<36;j2+=12)for(int k=0;k<3;k++)v[j2+4+k]=td_min(255,v[j2+4+k]*gain[k]);
 }
}

/* Keep the native grain. Correct the centre tint only where the underlying
    triangle carries a different colour. Never use a framebuffer sample. */
static void local_seams(int ctx,const float*src,TcEntry*e){
 if(groundStage==16||groundStage==44||!groundN)return;
 unsigned from=0,altered=0;
 for(unsigned j=0;j+2<e->count;j++){
  if(!e->changed[j])continue;
  unsigned end=e->end[j];if(end<=from)continue;
  const float*a=src+j*12,*b=a+12,*c=b+12;
  float tex[3];
  if(support_texel(ctx,(a[8]+b[8]+c[8])/3,(a[9]+b[9]+c[9])/3,tex)){
   for(int k=0;k<3;k++)tex[k]=td_clamp(tex[k]*td_clamp((a[4+k]+b[4+k]+c[4+k])/384,.55f,1.4f),0,255);
   int last=-1;float gain[3][3];
   float ex=b[0]-a[0],ez=b[2]-a[2],fx=c[0]-a[0],fz=c[2]-a[2],det=ex*fz-ez*fx;
   float colours[3][3];
   for(int u=0;u<3;u++){
    const float *at=a+u*12;
    if(!support_texel(ctx,at[8],at[9],colours[u]))memcpy(colours[u],tex,sizeof(tex));
    else for(int k=0;k<3;k++)colours[u][k]=td_clamp(colours[u][k]*td_clamp(at[4+k]/128,.55f,1.4f),0,255);
   }
   int varied=0;
   for(unsigned n=from;n<end;n++){
    float*v=e->soil.v+n*36;
    int i=closest_site(v);Contact*p=ground+i;
    if(!p->ready)continue;
    if(groundStage==43||groundStage==50){
     int tile=tile_at(groundStage,p->key.ax,p->key.ay,p->key.az);
     int zone=tile_at(groundStage,v[0],(a[1]+b[1]+c[1])/3,v[2]);
     if(tile && (!zone || zone==tile))continue;
    }
    if(last!=i){
     last=i;varied=0;
     for(int u=0;u<3;u++)for(int k=0;k<3;k++){
      float diff=colours[u][k]-p->rgb[k];
      float excess=td_max(0,fabsf(diff)-20);
      gain[u][k]=1+td_clamp(copysignf(excess,diff)*.0022f,-.23f,.23f);
      varied|=excess>0;
     }
    }
    if(!varied)continue;
    altered++;
    for(int l=0;l<36;l+=12){
     float dx=v[l]-a[0],dz=v[l+2]-a[2],r=1.f/3,s=1.f/3;
     if(fabsf(det)>.00001f){
      r=td_clamp((dx*fz-dz*fx)/det,0,1);
      s=td_clamp((ex*dz-ez*dx)/det,0,1-r);
     }
     for(int k=0;k<3;k++)v[l+4+k]=td_min(255,v[l+4+k]*((1-r-s)*gain[0][k]+r*gain[1][k]+s*gain[2][k]));
    }
   }
  }
  from=end;
 }
 if(altered&&getenv("BT3_TERRAIN_PROFILE")){
  static unsigned logged;
  if(logged++<12)fprintf(stderr,"seam stage=%d adjusted=%u total=%u\n",groundStage,altered,(unsigned)e->soil.n);
 }
}
static int terrain_soil_variant(int stage){
 switch(stage){
  case 23: return 9;
  case 4: return 20;
  case 5: return 21;
  case 6: return 22;
  case 7: return 23;
  case 8: return 24;
  case 9: return 25;
  case 10: return 26;
  case 11: return 27;
  case 12: return 28;
  case 13: return 29;
  case 15: return 30;
  case 16: return 31;
  case 17: return 32;
  case 18: return 33;
  case 20: return 34;
  case 21: return 35;
  case 22: return 36;
  case 27: return 37;
  case 28: return 38;
  case 29: return 39;
  case 30: return 40;
  case 33: return 41;
  case 34: return 42;
  case 35: return 43;
  case 36: return 44;
  case 38: return 45;
  case 39: return 46;
  case 40: return 47;
  case 42: return 48;
  case 43: return localGround?localGround:49;
  case 44: return 50;
  case 45: return 51;
  case 46: return 52;
  case 47: return 53;
  case 48: return 54;
  case 49: return 55;
  case 50: return localGround==61?61:sTerrainMaterial==7?58:sTerrainMaterial==3?57:56;
  case 0: return 9;
  case 24: return 10;
  case 1: return 11;
  case 2: return 12;
  case 3: return 13;
  case 14: return 14;
  case 19: return 15;
  case 25: return 16;
  case 26: return 17;
  case 31: return 18;
  case 32: return 19;
  default: return -1;
 }
}
static GsTex terrain_load_soil(int m){
 static const char*names[]={"soil","soil","urban","rock","ice","soil","alien","desert","soil","wasteland","wasteland_night","rocky","namek","namek_dying","glacier","canyon","rocky_evening","rocky_night","canyon_evening","canyon_night","map4","map5","map6","map7","map8","map9","map10","map11","map12","map13","map15","map16","map17","map18","map20","map21","map22","map27","map28","map29","map30","map33","map34","map35","map36","map38","map39","map40","map42","map43","map44","map45","map46","map47","map48","map49","map50","map51","map52","map43","map43","map50"};
 unsigned char *p;FILE*f;size_t n;char path[2048];const char*base;
 if(m<0||m>=62)m=0;if(m==1||m==8)m=0; /* preserve accepted grass and Buu */
 loadedSoil=m;sTerrainSoilTex=sTerrainMaterialTex[m];if(sTerrainSoilTex||(sTerrainMaterialMissing&(1ULL<<m)))return sTerrainSoilTex;
 if(!sBackend||sBackend->texSlotsLeft()<=0)return 0;
 base=SDL_GetBasePath();snprintf(path,sizeof(path),"%sassets/terrain/crater_%s.rgba",base?base:"",names[m]);f=fopen(path,"rb");
 if(!f){sTerrainMaterialMissing|=1ULL<<m;fprintf(stderr,"bt3: terrain material unavailable: %s\n",path);return 0;}
 p=malloc(256*256*4);if(!p){fclose(f);return 0;}n=fread(p,1,256*256*4,f);if(n!=256*256*4||fgetc(f)!=EOF){free(p);fclose(f);sTerrainMaterialMissing|=1ULL<<m;return 0;}fclose(f);
 if(m>=59){
  // Retain fracture detail. Match exposed stone to the measured native palette.
  static const int base[3][3]={{189,196,202},{142,88,96},{204,161,85}};
  for(n=0;n<256*256*4;n+=4){
   int l=(p[n]+2*p[n+1]+p[n+2])/4;
   int v=(l-(m==61?132:56))*3/2;
   for(int k=0;k<3;k++){int c=base[m-59][k]+v;p[n+k]=c<0?0:c>255?255:c;}
  }
  if(getenv("BT3_TERRAIN_PROFILE"))fprintf(stderr,"terrain material local=%d stage=%d\n",m,sTerrainSoilStage);
 }
 for(n=3;n<256*256*4;n+=4)p[n]=(p[n]+1)/2;
 for(int k=0;k<3;k++){
   unsigned sum=0;for(int j=k;j<256*256*4;j+=4)sum+=p[j];soilAvg[m][k]=sum/65536.f;
 }
 sTerrainSoilTex=tbo_upload((uint32_t*)p,256,256);sTerrainMaterialTex[m]=sTerrainSoilTex;
 if(getenv("BT3_TERRAIN_PROFILE"))fprintf(stderr,"bt3: terrain material stage=%d name=%s gpu=%d\n",sTerrainSoilStage,names[m],!!sTerrainSoilTex);return sTerrainSoilTex;
}
static GsTex terrain_soil_texture(void){
 int variant=terrain_soil_variant(sTerrainSoilStage);
 if(variant>=0 && terrain_load_soil(variant))return sTerrainSoilTex;
 return terrain_load_soil(sTerrainMaterial);
}
static void terrain_soil_tint(int stage,float*rgb){int mat=0,i;
 int variant=terrain_soil_variant(stage);
 if(variant>=0 && terrain_load_soil(variant)){
  rgb[0]=rgb[1]=rgb[2]=128.f;
  if(stage==14){rgb[0]=107.5f;rgb[1]=116.5f;rgb[2]=123.f;}
  return;
 }
 rgb[0]=117.5f;rgb[1]=83.75f;rgb[2]=52.5f;
 mat=Port_TerrainGetMaterial(stage);if(mat<0)for(i=0;i<(int)(sizeof(sGcGroundProfiles)/sizeof(*sGcGroundProfiles));i++)if(sGcGroundProfiles[i].stage==stage){mat=sGcGroundProfiles[i].material;break;}
 if(mat!=1&&mat!=8&&mat!=0){rgb[0]=rgb[1]=rgb[2]=128;return;}
 switch(mat){case 3:rgb[0]=161.25f;rgb[1]=123.75f;rgb[2]=77.5f;break;case 4:rgb[0]=200;rgb[1]=230;rgb[2]=255;break;case 6:rgb[0]=103.75f;rgb[1]=63.75f;rgb[2]=56.25f;break;case 7:rgb[0]=157.5f;rgb[1]=135;rgb[2]=105;break;case 8:rgb[0]=148.75f;rgb[1]=80;rgb[2]=91.25f;break;}
}
static int sLiquidDrawing,pit_stage,sTerrainStagePass;
static int tournament_outside(int ctx,const float*v,unsigned count,const float*m){
 const float sx=(float)(gGs.xyoffset[ctx]&65535)/16.f;
 const float sy=(float)((gGs.xyoffset[ctx]>>32)&65535)/16.f;
 unsigned sides=31;
 for(unsigned i=0;i<count && sides;i++,v+=12){
  float w=m[3]*v[0]+m[7]*v[1]+m[11]*v[2]+m[15]*v[3];
  float x=m[0]*v[0]+m[4]*v[1]+m[8]*v[2]+m[12]*v[3]-sx*w;
  float y=m[1]*v[0]+m[5]*v[1]+m[9]*v[2]+m[13]*v[3]-sy*w;
  float pad=4.f+fabsf(w)*32.f;
  sides&=(w < -1.f?16:0)|(x < -pad?1:0)|(x > 1024.f*w+pad?2:0)|
          (y < -pad?4:0)|(y > 1024.f*w+pad?8:0);
 }
 return sides!=0;
}
static unsigned gravelDraw[64],gravelCount;
static void order_gravel(void){
 // Move the original draw only. Its texture, indices, projection, depth test and blend stay intact.
 while(gravelCount){
  unsigned i=gravelDraw[--gravelCount],end=i;
  if(i>=gsDrawCount)continue;
  GsDraw saved=gsDraws[i];
  if(saved.vu!=2||(unsigned)saved.uniform>=gsVuUniCount)continue;
  const Vu0Uniform *u=&gsVuUni[saved.uniform];
  for(unsigned j=i+1;j<gsDrawCount;j++){
   GsDraw *d=gsDraws+j;
   if(d->target!=saved.target || d->native)break;
   if(d->vu!=2 || (unsigned)d->uniform>=gsVuUniCount)continue;
   const Vu0Uniform *v=&gsVuUni[d->uniform];
   if(!memcmp(u->screen,v->screen,64) && !memcmp(u->misc,v->misc,8))end=j;
  }
  if(end>i){
   memmove(gsDraws+i,gsDraws+i+1,(end-i)*sizeof(saved));gsDraws[end]=saved;
  }
 }
}
static void gs_draw_vu4_raw_mode(int ctx, const float *vertices, uint32_t count, const float *consts, int triangleList) {
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    Vu0Uniform u;
    GsDraw d, *last;
    float us, vs;
    uint32_t i, k;

    if (count < 3 || gsVuVertCount + count > MAX_VU_VERTS || gsVuIdxCount + (triangleList ? count : (count - 2) * 3) > MAX_VU_IDX || gsDrawCount == MAX_DRAWS ||
        gsVuUniCount == MAX_VU_UNIFORMS) {
        return;
    }
    if (!draw_state(ctx, 0, 0, 2, &d, &us, &vs)) {
        return;
    }
    if(sLiquidDrawing)d.sampler=1; /* repeat native liquid tiles over the extended sheet */
    if(sTerrainSoilPass){
        uint32_t m=(uint32_t)(gGs.frame[ctx]>>32),wmask=((m&255)!=255?GS_CC_R:0)|((m&0xFF00)!=0xFF00?GS_CC_G:0)|((m&0xFF0000)!=0xFF0000?GS_CC_B:0)|((m&0xFF000000u)!=0xFF000000u?GS_CC_A:0);
        d.tex=sTerrainSoilTex;d.tex_is_target=0;d.sampler=1;
        d.pipeline=sBackend->pipeGet(blend_key(0x44,1)|(2u<<10)|(wmask<<16)|(2u<<20)|(sTerrainSoilPass>=2?(1u<<12):(1u<<23)));if(d.pipeline<0)return;
        d.mode[0]=1;d.mode[1]=0;d.mode[2]=sTerrainSoilPass==3?0:1;d.mode[3]=0;d.misc[0]=d.misc[1]=d.misc[2]=0;d.blendc=0;
        memset(d.rect,0,sizeof(d.rect));memset(d.orig,0,sizeof(d.orig));
    }
    date_snapshot(&d);
    memset(&u, 0, sizeof(u));
    memcpy(u.screen, &consts[0], 64);
    u.misc[0] = (float)(gGs.xyoffset[ctx] & 0xFFFF) / 16.0f;
    u.misc[1] = (float)((gGs.xyoffset[ctx] >> 32) & 0xFFFF) / 16.0f;
    u.misc[2] = ((gGs.zbuf[ctx] >> 24) & 15) == 0 ? 4294967295.0f : ((gGs.zbuf[ctx] >> 24) & 15) == 1 ? 16777215.0f : 65535.0f;
    if (depth_frac()) { u.misc[2] = -u.misc[2]; }
    d.vu = 2;
    d.first = gsVuIdxCount;
    for (i = 0; i + 2 < count; i += triangleList ? 3 : 1) { /* terrain lists keep one index per vertex; native strips retain their order */
        for (k = 0; k < 3; k++) {
            gsVuIdx[gsVuIdxCount++] = gsVuVertCount + i + k;
        }
    }
    d.count = gsVuIdxCount - d.first; 
    memcpy(&gsVuVerts[gsVuVertCount * 12], vertices, count * 48);
    if(sTerrainSoilPass>=2) support_paint(&gsVuVerts[gsVuVertCount*12],count,paintRim);
    gsVuVertCount += count;
    gsTargets[d.target].draws++;
    gsTargets[d.target].gen = gGsPageGen[gsTargets[d.target].fbp & 511];
    last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
    if (last != NULL && same_state(last, &d) && memcmp(&gsVuUni[last->uniform], &u, sizeof(u)) == 0) {
        last->count += d.count;
        return;
    }
    d.uniform = (int)gsVuUniCount;
    gsVuUni[gsVuUniCount++] = u;
    if(sTerrainSoilPass==3 && gravelCount<64)gravelDraw[gravelCount++]=gsDrawCount;
    gsDraws[gsDrawCount++] = d;
}

static void gs_draw_vu4_raw(int ctx,const float *v,uint32_t n,const float *c){
 if(sTerrainStagePass && pit_stage>=0 && !sLiquidDrawing && !sTerrainSoilPass && n>=3 && n<=128 && tournament_outside(ctx,v,n,c))return;
 gs_draw_vu4_raw_mode(ctx,v,n,c,0);
}

/* One shared CPU remesh feeds both Vulkan and OpenGL; GPU never mutates simulation terrain. */
static int sTerrainWallsViews,sPassValid,sPassActive;
#include "mod_liquid_surface.h"
static int sLiquidPass,sLiquidEnabled,sLiquidViews;static float sLiquidY,sLiquidMatrices[8][16];static int sLiquidCtx[8];static uint64_t sLiquidScissor[8],sLiquidOffset[8];
static float sTerrainWallsMatrix[8][16];
typedef struct {int ctx,n;const float*constants;} TerrainGpuEmit;
static float sTerrainGpuVertices[8190*12];
// Use the stage update clock, not render passes or wall time.
extern int Port_TerrainProfOn(void);
extern struct {char pad[0x19f0]; unsigned long long flags;} gBattleWork;
extern void __real_BtlStage_UpdateObjs(void);

static unsigned rubbleClock;
void __wrap_BtlStage_UpdateObjs(void){
 if(!(gBattleWork.flags&0x100))__atomic_add_fetch(&rubbleClock,2u,__ATOMIC_RELAXED);
 __real_BtlStage_UpdateObjs();
}
static int rubbleReset=1;
// Stable per crater. Do not touch simulation RNG or vary across views.
static float rim_rand(unsigned x){
 x^=x>>16;x*=0x7feb352du;x^=x>>15;x*=0x846ca68bu;x^=x>>16;
 return (x&65535u)/65536.f;
}
typedef struct {
 unsigned born;
 int base,seed,scar;
 float x,y,z,r,dx,dz,range,tri[10][36];
} RimPiece;
static int sRimViews;static float sRimMatrix[8][16];
// Static debris on the raised lip. Share world vertices across cameras.
static int island_support(unsigned,float,float,float,float);
static void crater_rim(const TdState*t,TerrainGpuEmit*emit,int islandScale){
 TdState visual;
 if(t->stage==6||t->stage==28){
  visual=*t;
  for(int i=0;i<t->count;i++){
   Contact *a=ground+i;
   if(a->ready && fabsf(a->dy)>0.01f && a->cost-16*a->dy*a->dy<.05f &&
      fabsf(a->dy)<=.25f*t->scars[i].r && fabsf(a->dy)<=fabsf(t->scars[i].ay)+.01f)
      visual.scars[i].ay+=a->dy;
  }
  t=&visual;
 }
 static TdState key;
 static unsigned born[TD_MAX],posed;
 static RimPiece pieces[60];
 static float moving[600][36];
 static int start[TD_MAX],end[TD_MAX],movingN;
 static int np;
 static float mesh[2432][36];static int first[TD_MAX],last[TD_MAX];
 static int size;
 if(t->stage==16 || !t->count)return;
 unsigned now=__atomic_load_n(&rubbleClock,__ATOMIC_RELAXED);
 int reset=rubbleReset||key.stage!=t->stage||key.count>t->count;
 rubbleReset=0;
 int expired=0;
 if(np && now!=posed)for(int k=0;k<np;k++)if(now-pieces[k].born>=360){expired=1;break;}
 if(reset || expired || key.stage!=t->stage || key.count!=t->count || key.serial!=t->serial ||
    memcmp(key.scars,t->scars,t->count*sizeof(TdScar))){
  for(int i=0;i<t->count;i++){
    if(reset||i>=key.count||t->scars[i].level!=key.scars[i].level)born[i]=now;
  }
  np=movingN=0;posed=now-1;
  key=*t;size=0;memset(last,0,sizeof(last));
  for(int i=t->count-1;i>=0 && size<2400;i--){
   const TdScar*s=t->scars+i;
   if(s->r<9.f || s->depth<2.f)continue;
    float lx=s->bx-s->ax,lz=s->bz-s->az;
    float length=s->kind?hypotf(lx,lz):0.f;
    int line=length>1.f;
    float ux=line?lx/length:0,uz=line?lz/length:0;
    // The two skirts overlap the deformed surface. All samples are in world space.
    first[i]=size;int seg=i>=t->count-3?40:16;
    int cap=seg/4,rail=seg/4;
    if(line){
     rail+=(int)fminf(24.f,length/(s->r*1.6f));
     seg=2*(cap+rail);
    }
    if(size+seg*6+10*np>2400)break;
    float prev[4][12],row[4][12];
    for(int j=0;j<=seg;j++){
      float a=(j%seg)*6.283185307f/seg,dx=cosf(a),dz=sinf(a);
      float ph=s->ax*.37f+s->az*.61f,b=5.3f/s->r;
      float ox=s->ax,oz=s->az;
      if(line){
       int h=(j%seg)%(rail+cap);float sign=(j%seg)<rail+cap?1.f:-1.f;
       float along=fminf(1.f,(float)h/rail);if(sign<0)along=1-along;
       ox+=along*lx;oz+=along*lz;
       float theta=3.14159265f*fmaxf(0.f,(float)(h-rail)/cap);
       float sn=sinf(theta),cs=cosf(theta);
       dx=sign*(uz*cs+ux*sn);dz=sign*(-ux*cs+uz*sn);
      }
      float crest=.81f;
      for(int k=0;k<5;k++){
        float noise=.5f*sinf((ox+crest*s->r*dx)*b+ph)+.5f*sinf((oz+crest*s->r*dz)*b*1.31f+1.7f*ph);
        crest=.9f/(1.12f+.1f*noise);
      }
      float mass=fminf(s->depth*.185f,s->r*.055f)*(.84f+.22f*sinf(a*5+ph)+.16f*cosf(a*13-ph));
      for(int k=0;k<4;k++){
        const float dist[4]={-.138f,-.046f,.04f,.154f};
        const float height[4]={-.22f,1.f,.72f,-.2f};
        const float shade[4]={72,142,120,86};
        float radius=s->r*(crest+dist[k]+.009f*sinf(a*7+k)),x=ox+radius*dx,z=oz+radius*dz;
        float y=s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)+TD_Depth(s,x,z)-height[k]*mass;
        float light=shade[k]*(.94f+.15f*cosf(3*a)+.075f*sinf(17*a+ph));
        float v[12]={x,y,z,1,light,light,light,128,(x-.38f*y)/40.f,(z+.42f*y)/40.f,1,0};
        memcpy(row[k],v,48);
      }
      if(j)for(int k=0;k<3;k++){
        float*tri=mesh[size++];memcpy(tri,prev[k],48);memcpy(tri+12,row[k],48);memcpy(tri+24,row[k+1],48);
        tri=mesh[size++];memcpy(tri,prev[k],48);memcpy(tri+12,row[k+1],48);memcpy(tri+24,prev[k+1],48);
      }
      memcpy(prev,row,sizeof(row));
    }
   int groups=t->stage==44?0:i<t->count-3?1:(s->r>65?15:10);
   for(int j=0;j<groups && size<2400;j++){
    unsigned salt=199u*j+7919u*i+31u*t->stage+(unsigned)(fabsf(s->az)*71.f);
    float a=6.2831853f*(j+.88f*(rim_rand(salt)-.5f))/groups+s->ax*.01f;
    float cluster=.65f+.58f*rim_rand(salt+1);
    if(j && rim_rand(salt+2)<.14f)cluster*=.58f;
    float dx=cosf(a),dz=sinf(a),q=.84f,ox=s->ax,oz=s->az;
    if(line){
     float side=j%2?1.f:-1.f;
     float along=(j/2+.18f+.64f*rim_rand(salt+2))/((groups+1)/2);
     ox+=lx*along;oz+=lz*along;dx=uz*side;dz=-ux*side;
     a=atan2f(dz,dx);
    }
    for(int k=0;k<5;k++){
     float ph=s->ax*.37f+s->az*.61f,b=5.3f/s->r;
     float n=.5f*sinf((ox+q*s->r*dx)*b+ph)+.5f*sinf((oz+q*s->r*dz)*b*1.31f+1.7f*ph);
     q=.9f/(1.12f+.1f*n);
    }
    float base=fminf(s->r*.058f,12.f)*cluster;
    const int chunks=3+(rim_rand(salt+5)>.48f);
    for(int part=0;part<chunks;part++){
     if(size+10*np+10>2400)break;
     if(part && (np>=60 || now-born[i]>=360 || i<t->count-3))break;
     unsigned seed=salt+part*37u+11u;
     float r=base*(part?.39f+.55f*rim_rand(seed):1.f);
     float shift=part==0?0.f:part==3?(.64f*rim_rand(seed+1)-.32f)*base:
          (part==1?1.f:-1.f)*(base*.73f+r*.91f);
     float radial=base*(rim_rand(seed+2)-.5f)*(part?1.45f:.63f);
     float x=ox+(q*s->r+radial)*dx-shift*dz,z=oz+(q*s->r+radial)*dz+shift*dx;
     float y=s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)+TD_Depth(s,x,z);
     y-=fminf(s->depth*.16f,s->r*.044f)+r*(part?.27f:-.07f);
     if(part==3)y-=base*.57f;
     // A closed fractured slab, with independent aspect, rake and broken corners.
     float v[7][12]={{0}},yaw=a+rim_rand(seed+3)*3.14f;
     float ca=cosf(yaw),sa=sinf(yaw),w=r*(1.05f+.41f*rim_rand(seed+4));
     float thick=r*(.50f+.41f*rim_rand(seed+5)),tilt=.56f*(rim_rand(seed+6)-.5f);
     const float shape[7][3]={{-1,.65f,-.63f},{.64f,.66f,-1},{1,.62f,.55f},{-.55f,.67f,1},
                             {-.81f,-.55f,-.39f},{.71f,-.69f,-.63f},{.24f,-.73f,.76f}};
     for(int k=0;k<7;k++){
      float u=shape[k][0]*w, v0=shape[k][2]*r;
      float h=(shape[k][1]+.22f*(rim_rand(seed+7+k)-.5f))*thick+tilt*u;
      v[k][0]=x+ca*u-sa*v0;v[k][1]=y+h;v[k][2]=z+sa*u+ca*v0;
      v[k][3]=1;v[k][7]=128;
      v[k][8]=x/40.f+.29f*shape[k][0];v[k][9]=z/40.f+.24f*shape[k][2]-.21f*shape[k][1];v[k][10]=1;
     }
     static const int faces[10][3]={{0,2,1},{0,3,2},{0,1,4},{4,1,5},{1,2,5},{5,2,6},{2,3,6},{6,3,4},{3,0,4},{4,5,6}};
     float (*out)[36]=part?pieces[np].tri:mesh+size;
     for(int k=0;k<10;k++){
      float light=(k==9?149.f:k<2?69.f:99.f+24.f*cosf(yaw+k*.89f))*(.9f+.16f*rim_rand(seed+15));
      for(int h=0;h<3;h++){
       int id=faces[k][h];float *dst=out[k]+h*12;memcpy(dst,v[id],48);
       dst[4]=dst[5]=dst[6]=light*(id>=4?1.f:.72f);
      }
     }
     if(!part){size+=10;continue;}
     RimPiece *p=pieces+np++;
     p->born=born[i];p->seed=seed;p->scar=i;
     p->x=x;p->y=y;p->z=z;p->r=r;
     float dir=a+.8f*(rim_rand(seed+16)-.5f);
     p->dx=cosf(dir);p->dz=sinf(dir);
     p->range=fminf(s->r*.39f,base*(4+5*rim_rand(seed+17)));
    }
   }
   last[i]=size;
  }
  if(size && getenv("BT3_TERRAIN_PROFILE"))fprintf(stderr,"bt3: terrain material rim stage=%d triangles=%d\n",t->stage,size+np*10);
 }
 if(!size)return;
 if(np && posed!=now){
  posed=now;movingN=0;
  memset(start,0,sizeof(start));memset(end,0,sizeof(end));
  for(int i=0;i<np;i++){
   RimPiece *p=pieces+i;
   unsigned age=now-p->born,seed=p->seed;
   // Fragments leave at full size. Two showers overlap the native flash and dust.
   float delay=rim_rand(seed+20)<.46f?14*rim_rand(seed+21):116+38*rim_rand(seed+21);
   float flight=78+24*rim_rand(seed+22);
   float elapsed=age-delay;
   float life=346+14*rim_rand(seed+23);
   if(elapsed<0 || age>=life)continue;
   float u=fminf(1,elapsed/flight),bounce=.20f+.095f*rim_rand(seed+24);
   float b=fminf(1,fmaxf(0,(elapsed-flight)/(flight*bounce)));
   float off=-p->range*(.89f*(1-u)+.11f*(1-b));
   float lift=(4*u*(1-u)+4*b*(1-b)*bounce*bounce)*p->range*(.74f+.51f*rim_rand(seed+25));
   float rot=((1-u)+.135f*(1-b))*(seed%2?1.f:-1.f)*(3.5f+4*rim_rand(seed+26));
   float a=cosf(rot),c=sinf(rot),tilt=(1-u)*2.37f;
   float co=cosf(tilt),si=sinf(tilt);
   float x=p->x+off*p->dx,y=p->y-lift,z=p->z+off*p->dz;
   // Same 0..128 GS alpha as StgModel_FadeDebris. Fade only after landing.
   float opacity=fminf(1.f,(life-age)/56.f);
   int alpha=(int)(128.f*opacity);
   if(!alpha)continue;
   if(!end[p->scar])start[p->scar]=movingN;
   for(int f=0;f<10;f++)for(int h=0;h<36;h+=12){
    float *v=p->tri[f]+h,*dst=moving[movingN+f]+h;
    float rx=v[0]-p->x,ry=v[1]-p->y,rz=v[2]-p->z;
    float tx=a*rx-c*ry;
    dst[0]=x+co*tx-si*rz;dst[1]=y+c*rx+a*ry;dst[2]=z+si*tx+co*rz;
    memcpy(dst+3,v+3,9*sizeof(float));dst[7]=(float)alpha;
   }
   if(i==0 && Port_TerrainProfOn() && (age%20==0 || (age>=260 && age%4==0))){
    float *v=moving[movingN],ex=v[0]-v[12],ey=v[1]-v[13],ez=v[2]-v[14];
    fprintf(stderr,"bt3: gravel stage=%d age=%u pieces=%d alpha=%d edge=%.5f gs=%u\n",t->stage,age,np,alpha,sqrtf(ex*ex+ey*ey+ez*ez),gGsFrame);
   }
   movingN+=10;end[p->scar]=movingN;
  }
 }
 int old=sTerrainMaterial,pass=sTerrainSoilPass,saveGround=localGround;
 if(!islandScale)islandScale=-1;
 // Group fragments by material. One extra draw for ordinary arenas, none after expiry.
 for(int i=islandScale?t->count-1:0;i>=0;i--){
  if(islandScale){
   if(last[i]<=first[i])continue;
   const TdScar*c=t->scars+i;
   localGround=tile_at(t->stage,c->ax,c->ay,c->az);
   if(islandScale>0)sTerrainMaterial=island_support(i,c->ax,c->ay,c->az,(float)islandScale);
   if(!terrain_soil_texture())continue;
  }
  paintRim=i;int j=islandScale?first[i]:0,n=islandScale?last[i]-j:size;
  sTerrainSoilPass=2;
  gs_draw_vu4_raw_mode(emit->ctx,mesh[j],n*3,emit->constants,1);
  if(np && movingN){
   j=islandScale?start[i]:0;n=islandScale?end[i]-j:movingN;
   sTerrainSoilPass=3;
   if(n>0)gs_draw_vu4_raw_mode(emit->ctx,moving[j],n*3,emit->constants,1);
  }
 }
 paintRim=-1;sTerrainSoilPass=pass;
 if(islandScale){localGround=saveGround;sTerrainMaterial=old;terrain_soil_texture();}
}



static void terrain_gpu_flush(TerrainGpuEmit*e){if(e->n){gs_draw_vu4_raw_mode(e->ctx,sTerrainGpuVertices,e->n,e->constants,1);e->n=0;}}
static void terrain_gpu_emit(const float*v,void*user){TerrainGpuEmit*e=user;int j;if(e->n+3>8190)terrain_gpu_flush(e);for(j=0;j<3;j++){memcpy(sTerrainGpuVertices+e->n*12,v+j*12,48);e->n++;}}
#include "island_craters.h"
/* BT3_TERRAIN_PROFILE=1 (default off): one line per second in terrain-profile.log beside the game.
   Slots: 0 stage draw, 2 collision walk, 3 crater wall query, 4 scar commit, 5 structures, 6 lock spin, 7 leaves.
   Int/pointer ABI only: the simulation side calls these too. */
#define TP_SLOTS 10
static unsigned sTpUs[TP_SLOTS],sTpN[TP_SLOTS],sTpMax[TP_SLOTS];static int sTpOn=-1;
int Port_TerrainProfOn(void){if(sTpOn<0){const char*e=getenv("BT3_TERRAIN_PROFILE");sTpOn=e&&atoi(e)!=0;}return sTpOn;}
unsigned Port_TerrainProfNow(void){return Port_TerrainProfOn()>0?(unsigned)(SDL_GetTicksNS()/1000u):0u;}
void Port_TerrainProfAdd(int slot,unsigned t0){unsigned d;if(sTpOn<=0||slot<0||slot>=TP_SLOTS)return;d=(unsigned)(SDL_GetTicksNS()/1000u)-t0;
 __atomic_fetch_add(&sTpUs[slot],d,__ATOMIC_RELAXED);__atomic_fetch_add(&sTpN[slot],1u,__ATOMIC_RELAXED);if(d>sTpMax[slot])sTpMax[slot]=d;}
void Port_TerrainProfValue(int slot,unsigned v){if(sTpOn>0&&slot>=0&&slot<TP_SLOTS&&v>sTpMax[slot])sTpMax[slot]=v;}
void Port_TerrainProfCount(int slot){if(sTpOn>0&&slot>=0&&slot<TP_SLOTS)__atomic_fetch_add(&sTpN[slot],1u,__ATOMIC_RELAXED);}
extern int Port_TerrainProfInfo(int);
static void terrain_prof_frame(void){
 static FILE*f;static unsigned start,last,frames,worst,tb,th;static uint64_t rb,rf;unsigned now,d,i;
 if(Port_TerrainProfOn()<=0)return;now=Port_TerrainProfNow();
 if(!start){start=last=now?now:1;rb=sTerrainCache.builds;rf=sTerrainCache.failures;tb=Port_TerrainProfInfo(0);th=Port_TerrainProfInfo(1);return;}
 d=now-last;last=now;frames++;if(d>worst)worst=d;
 if(now-start<1000000u)return;
 if(!f){const char*b=SDL_GetBasePath();char path[2048];snprintf(path,sizeof(path),"%sterrain-profile.log",b?b:"");f=fopen(path,"a");if(!f){sTpOn=0;return;}
  fprintf(f,"# fps | frame avg/worst ms | per second ms(calls,worst ms): draw=stage draw, walk=collision walks, wallq=crater wall queries, commit=scar rebuilds, struct=structure updates, spin=lock waits | leaves | render cache builds/fallbacks/MiB | collision cache builds/hits | scars, biggest radius, wall tris\n");}
 {static const char*names[7]={"draw","leafremesh","walk","wallq","commit","struct","spin"};unsigned span=now-start;
  fprintf(f,"%3u fps | %6.2f / %7.2f ms |",frames*1000000u/span,span/1000.0/frames,worst/1000.0);
  for(i=0;i<7;i++)fprintf(f," %s %.1f(%u,%.1f)",names[i],sTpUs[i]/1000.0,sTpN[i],sTpMax[i]/1000.0);
  fprintf(f," cb %.1f(%u,%.1f) boxmax %u",sTpUs[8]/1000.0,sTpN[8],sTpMax[8]/1000.0,sTpMax[9]);
  fprintf(f," | leaves %u | rc %u/%u/%.1f | cc %d/%d | scars %d r%d walls %d\n",sTpN[7],(unsigned)(sTerrainCache.builds-rb),(unsigned)(sTerrainCache.failures-rf),sTerrainCache.bytes/1048576.0,
   Port_TerrainProfInfo(0)-(int)tb,Port_TerrainProfInfo(1)-(int)th,Port_TerrainProfInfo(2),Port_TerrainProfInfo(3),Port_TerrainProfInfo(4));fflush(f);}
 for(i=0;i<TP_SLOTS;i++){__atomic_store_n(&sTpUs[i],0u,__ATOMIC_RELAXED);__atomic_store_n(&sTpN[i],0u,__ATOMIC_RELAXED);sTpMax[i]=0;}
 start=now;frames=0;worst=0;rb=sTerrainCache.builds;rf=sTerrainCache.failures;tb=Port_TerrainProfInfo(0);th=Port_TerrainProfInfo(1);
}
static void gs_draw_vu4_stage(int ctx,const float*vertices,uint32_t count,const float*consts);
void GsGpu_DrawVu4(int ctx,const float*vertices,uint32_t count,const float*consts){unsigned t0;
 if(!sTerrainStagePass||Port_TerrainProfOn()<=0){gs_draw_vu4_stage(ctx,vertices,count,consts);return;}
 t0=Port_TerrainProfNow();gs_draw_vu4_stage(ctx,vertices,count,consts);Port_TerrainProfAdd(0,t0);
}
static void gs_draw_vu4_stage(int ctx,const float*vertices,uint32_t count,const float*consts){
 static TdState terrain;static int passMaterial,passIsland;static float passRGB[3];static float box[TD_MAX][4],extent[4];TerrainGpuEmit emit={ctx,0,consts};uint32_t i;
 if(GS_NO_PICTURE)return;
 if(sLiquidPass&&sLiquidEnabled){float plane[48];if(LS_Quad(vertices,count,sLiquidY,0,0,1,1,plane)){
  int view;gs_draw_vu4_raw(ctx,vertices,count,consts);
  if(pit_stage==12){
   float col[3]={0};
   int ok=support_texel(ctx,.5f,.5f,col);
   int sea=ok && col[2]>col[0]+15 && col[1]>col[0]+6;
   if(getenv("BT3_TERRAIN_PROFILE")){
    static unsigned traced;static uint64_t texids[128];
    unsigned m=0;while(m<traced&&texids[m]!=(gGs.tex0[ctx]^(uint64_t)sea))m++;
    if(m==traced&&m<128){texids[traced++]=gGs.tex0[ctx]^(uint64_t)sea;
     fprintf(stderr,"liquid-probe id=%d level=%.3f tex=%llx rgb=%.0f,%.0f,%.0f water=%d uv=%.3f,%.3f xz=%.2f,%.2f count=%u\n",pit_stage,sLiquidY,(unsigned long long)gGs.tex0[ctx],col[0],col[1],col[2],sea,vertices[8],vertices[9],vertices[0],vertices[2],count);}
   }
   if(!sea)return;
  }
  for(view=0;view<sLiquidViews;view++)if(sLiquidCtx[view]==ctx&&sLiquidScissor[view]==gGs.scissor[ctx]&&sLiquidOffset[view]==gGs.xyoffset[ctx]&&!memcmp(sLiquidMatrices[view],consts,64))break;
  if(view==sLiquidViews&&view<8&&(sPassValid=0,Port_TerrainSnapshot(&terrain))){
   int j,emitted=0;uint64_t keys[8192];unsigned char used[8192]={0};sLiquidCtx[sLiquidViews]=ctx;sLiquidScissor[sLiquidViews]=gGs.scissor[ctx];sLiquidOffset[sLiquidViews]=gGs.xyoffset[ctx];memcpy(sLiquidMatrices[sLiquidViews++],consts,64);sLiquidDrawing=1;
   for(j=0;j<terrain.count;j++){TdScar*scar=terrain.scars+j;float bb[4],x,z;if(scar->ay+scar->depth<sLiquidY)continue;
    if(getenv("BT3_TERRAIN_PROFILE")){static unsigned n;if(n++<3)fprintf(stderr,"native-tile stage=%d level=%.3f tex=%llx depth=%.3f radius=%.3f\n",terrain.stage,sLiquidY,(unsigned long long)gGs.tex0[ctx],scar->depth,scar->r);}td_bounds(scar,bb);
    /* Tile only newly exposed liquid; keep the original sheet unchanged.
       Small quads avoid the depth precision cracks of a map-wide quad. */
    for(x=floorf(bb[0]/256.f)*256.f;x<bb[2];x+=256.f)for(z=floorf(bb[1]/256.f)*256.f;z<bb[3];z+=256.f){
     int ix=(int)(x/256.f),iz=(int)(z/256.f);uint64_t key=((uint64_t)(uint32_t)ix<<32)|(uint32_t)iz;unsigned slot=((uint32_t)ix*73856093u^(uint32_t)iz*19349663u)&8191u;
     if(emitted>=4096)continue;while(used[slot]&&keys[slot]!=key)slot=(slot+1)&8191u;if(used[slot])continue;used[slot]=1;keys[slot]=key;emitted++;
     if (LS_Quad(vertices,count,sLiquidY,x,z,x+256.f,z+256.f,plane)) {
         /* A horizon sheet spans thousands of units per repeat. Newly exposed
            liquid is viewed at fighter distance and needs a local tile scale. */
         if (terrain.stage == 3) {
             for (int corner = 0; corner < 4; ++corner) {
                 float *v = plane + corner * 12;
                 v[8] = v[0] / 96.f;
                 v[9] = v[2] / 96.f;
                 v[4] = v[5] = v[6] = 128.f;
             }
         }
         gs_draw_vu4_raw(ctx,plane,4,consts);
     }
    }
   }sLiquidDrawing=0;
  }return;
 }}
 if(sTerrainStagePass&&!sPassValid){sPassActive=Port_TerrainSnapshot(&terrain);if(!sPassActive){rubbleReset=1;groundStage=-1;groundN=0;}else support_begin(&terrain);
 if(sPassActive){passMaterial=Port_TerrainGetMaterial(terrain.stage);
 localGround=0;sTerrainSoilStage=terrain.stage;passIsland=PortStages_ImportedArena(terrain.stage)==5;
 if(!passIsland)terrain_soil_tint(terrain.stage,passRGB);
 for(int j=0;j<terrain.count;j++){
     td_bounds(terrain.scars+j,box[j]);
     if(!j)memcpy(extent,box[j],sizeof extent);
     else for(int axis=0;axis<2;axis++){
       extent[axis]=td_min(extent[axis],box[j][axis]);
       extent[axis+2]=td_max(extent[axis+2],box[j][axis+2]);
     }
   }}
 sPassValid=1;}if(!sTerrainStagePass||!sPassActive){gs_draw_vu4_raw(ctx,vertices,count,consts);return;}
 sTerrainSoilStage=terrain.stage;
 sTerrainMaterial=passMaterial;if(sTerrainMaterial<0){int k;sTerrainMaterial=0;for(k=0;k<(int)(sizeof(sGcGroundProfiles)/sizeof(*sGcGroundProfiles));k++)if(sGcGroundProfiles[k].stage==terrain.stage){sTerrainMaterial=sGcGroundProfiles[k].material;break;}}
 extern int PortStages_ImportedArena(int);
 int island=passIsland;
 
 int code=island && count ? -(int)vertices[11] : 0;
 int material=code/10,scale=code%10;
 if(island && (material!=2 && material!=3 && material!=7)) {material=2;scale=1;}
 if(!scale)scale=1;
 /* Draw each view's shared closure once; camera matrices are never baked. */
 {int view;for(view=0;view<sTerrainWallsViews;view++)if(!memcmp(sTerrainWallsMatrix[view],consts,64))break;
 if(view==sTerrainWallsViews&&view<8) localGround=terrain.count?tile_at(terrain.stage,terrain.scars[0].ax,terrain.scars[0].ay,terrain.scars[0].az):0;
 if(view==sTerrainWallsViews&&view<8&&terrain_soil_texture()){
 memcpy(sTerrainWallsMatrix[sTerrainWallsViews++],consts,64);sTerrainSoilPass=2;
 if(island){
     IslandWallPass pass={&emit,&terrain,{0}};
     for(int i=0;i<terrain.count;i++){const TdScar *s=terrain.scars+i;pass.material[i]=island_support(i,s->ax,s->ay,s->az,(float)scale);}
     Port_TerrainWalls(&terrain,0,island_wall,&pass);
 }else Port_TerrainWalls(&terrain,0,terrain_gpu_emit,&emit);
 terrain_gpu_flush(&emit);
 if((terrain.stage==33||terrain.stage==43) && sRimViews<8){
  memcpy(sRimMatrix[sRimViews++],consts,64);
  crater_rim(&terrain,&emit,0);
 }
 sTerrainSoilPass=0;}}

 {typedef float BBox4 __attribute__((vector_size(16)));
   BBox4 lo={1.e9f,1.e9f,1.e9f,1.e9f},hi=-lo;
   int k,hit=0;
   for(i=0;i<count;i++){
     BBox4 v;memcpy(&v,vertices+i*12,16);
     lo=__builtin_ia32_minps(lo,v);hi=__builtin_ia32_maxps(hi,v);
   }
   float x0=lo[0],y0=lo[1],z0=lo[2],x1=hi[0],y1=hi[1],z1=hi[2];
   if(terrain.count && x0<extent[2] && x1>extent[0] && z0<extent[3] && z1>extent[1])
   for(k=0;k<terrain.count;k++){const float*b=box[k];TdScar*c=terrain.scars+k;if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]&&y0<c->ay+(fabsf(c->sx)+fabsf(c->sz))*(c->r+td_max(x1-x0,z1-z0))+1.2f*c->r+c->depth+8&&y1>c->ay-(fabsf(c->sx)+fabsf(c->sz))*(c->r+td_max(x1-x0,z1-z0))-1.2f*c->r-c->depth-8){hit=1;break;}}if(!hit){gs_draw_vu4_raw(ctx,vertices,count,consts);return;}}
 {float rgb[3];TcEntry*cached;uint64_t test=gGs.test[ctx];int opaque=!((gGs.zbuf[ctx]>>32)&1)&&(!((gGs.prim>>6)&1)||((test&1)&&((test>>4)&255)>=127&&(((test>>1)&7)==5||((test>>1)&7)==6)));
 
 if(island){sTerrainMaterial=material;rgb[0]=rgb[1]=rgb[2]=128;}else memcpy(rgb,passRGB,sizeof(rgb));
 cached=TC_Get(&sTerrainCache,&terrain,vertices,count,rgb,gGs.tex0[ctx]);
 for(i=0;opaque&&i<count;i++)if(vertices[i*12+7]<127)opaque=0;
 if(cached){
  unsigned start=0;/* Untouched runs remain in their original strips, no baked copies. */
  while(start+2<count){unsigned end=start;if(cached->changed[start]){start++;continue;}while(end+2<count&&!cached->changed[end])end++;gs_draw_vu4_raw(ctx,vertices+start*12,end-start+2,consts);start=end;}
  for(i=0;i<cached->base.n;i+=2730){int n=cached->base.n-i;if(n>2730)n=2730;gs_draw_vu4_raw_mode(emit.ctx,cached->base.v+i*36,n*3,emit.constants,1);}
  if(!opaque && (terrain.stage==33||terrain.stage==43) && cached->soil.n){
   opaque=1;
   for(unsigned j=0;j<count;j++)if(fabsf(vertices[12*j+1]-terrain.scars[0].ay)>.12f){opaque=0;break;}
  }
  if(cached->soil.n){
   if(probing)support_probe(ctx,vertices,cached,opaque);
   if(terrain.stage==43||terrain.stage==50){
    const TdScar *hit=&terrain.scars[closest_site(cached->soil.v)];
    localGround=tile_at(terrain.stage,hit->ax,hit->ay,hit->az);
   }
  }
  if(opaque&&cached->soil.n&&terrain_soil_texture()){if(island && getenv("BT3_ISLA_TRAZA")){static unsigned seen;if(!(seen&(1u<<material))){seen|=1u<<material;fprintf(stderr,"isla crater dibujado: material=%d escala=%d\n",material,scale);}}if(sRimViews<8){
  int j;for(j=0;j<sRimViews;j++)if(!memcmp(sRimMatrix[j],consts,64))break;
  if(j==sRimViews){memcpy(sRimMatrix[sRimViews++],consts,64);sTerrainSoilPass=2;crater_rim(&terrain,&emit,island?scale:0);}
 }
  if(!probing&&!cached->painted){
   support_paint(cached->soil.v,3*cached->soil.n,-1);
   local_seams(ctx,vertices,cached);cached->painted=1;
  }
  sTerrainSoilPass=1;for(i=0;i<cached->soil.n;i+=2730){int n=cached->soil.n-i;if(n>2730)n=2730;gs_draw_vu4_raw_mode(emit.ctx,cached->soil.v+i*36,n*3,emit.constants,1);}sTerrainSoilPass=0;}
 }else{
  /* Allocation/budget failure keeps the exact dynamic path, never a stale or flat collision surface. */
  for(i=0;i+2<count;i++){const float*v=vertices+i*12;if(!Port_TerrainRemesh(&terrain,v,terrain_gpu_emit,&emit))terrain_gpu_emit(v,&emit);}terrain_gpu_flush(&emit);
  if(opaque&&terrain_soil_texture()){sTerrainSoilPass=1;for(i=0;i+2<count;i++)TD_Soil(&terrain,vertices+i*12,rgb,terrain_gpu_emit,&emit);terrain_gpu_flush(&emit);sTerrainSoilPass=0;}
 }
 }

}

/* Vertex program 0 as a shader: one strip of the fighters' models (see shaders/vu0.vert and gs_vu1.c). The strip
   becomes a triangle list of the program's own 48-byte vertices; the constants go into a uniform block. */
void GsGpu_DrawVu0(int layer, int ctx, const float *vertices, uint32_t count, const float *consts) {
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    Vu0Uniform u;
    GsDraw d, *last;
    float us, vs;
    uint32_t i, k;

    if (count < 3 || gsVuVertCount + count > MAX_VU_VERTS || gsVuIdxCount + (count - 2) * 3 > MAX_VU_IDX || gsDrawCount == MAX_DRAWS ||
        gsVuUniCount == MAX_VU_UNIFORMS) {
        return;
    }
    if (!draw_state(ctx, 0, 0, 1, &d, &us, &vs)) {
        return;
    }
    if (layer == 2 && d.misc[1] == 1.0f && d.misc[2] != 0.0f) {
        /* TEST.DATE rejects pixels marked by FBA. Stencil also rejects overlap within this
           draw run, which a single snapshot of the alpha buffer cannot see. */
        d.pipeline = pipeline_get(ctx, 0, 1, 1);
    }
    date_snapshot(&d);
    memcpy(u.boneA, &consts[0], 64);
    memcpy(u.boneB, &consts[16], 64);
    memcpy(u.pivotA, &consts[32], 16);
    memcpy(u.pivotB, &consts[36], 16);
    memcpy(u.screen, &consts[56], 64);
    u.light[0] = consts[40]; u.light[1] = consts[44]; u.light[2] = consts[48]; u.light[3] = consts[52];
    memcpy(u.color0, &consts[88], 16);
    memcpy(u.color1, &consts[92], 16);
    u.misc[0] = (float)(gGs.xyoffset[ctx] & 0xFFFF) / 16.0f;
    u.misc[1] = (float)((gGs.xyoffset[ctx] >> 32) & 0xFFFF) / 16.0f;
    u.misc[2] = ((gGs.zbuf[ctx] >> 24) & 15) == 0 ? 4294967295.0f : ((gGs.zbuf[ctx] >> 24) & 15) == 1 ? 16777215.0f : 65535.0f;
    if (depth_frac()) { u.misc[2] = -u.misc[2]; }
    u.misc[3] = (float)layer;
    u.light2[0] = consts[41]; u.light2[1] = consts[45]; u.light2[2] = consts[49]; u.light2[3] = consts[53];
    d.vu = 1;
    last=gsDrawCount ? &gsDraws[gsDrawCount-1] : NULL;
    if(layer==1 && last && !last->native && last->vu==1 &&
       gsVuUni[last->uniform].misc[3]==0 && last->count==(count-2)*3 &&
       last->first+last->count==gsVuIdxCount && gsVuVertCount>=count &&
       gsVuIdx[last->first]+count==gsVuVertCount && gsVuIdx[gsVuIdxCount-1]==gsVuVertCount-1 &&
       !memcmp(&gsVuVerts[(gsVuVertCount-count)*12],vertices,count*48)) {
        d.first=last->first;
        d.count=last->count;
    } else {
        d.first = gsVuIdxCount;
        for (i = 0; i + 2 < count; i++) { /* strip -> triangles */
            if (layer == 4) { /* debris: a flagged vertex does not complete a triangle */
                uint32_t flag;
                memcpy(&flag, &vertices[(i + 2) * 12 + 3], 4);
                if (flag & 0xFFFF) {
                    continue;
                }
            }
            for (k = 0; k < 3; k++) {
                gsVuIdx[gsVuIdxCount++] = gsVuVertCount + i + k;
            }
        }
        d.count = gsVuIdxCount - d.first;
        memcpy(&gsVuVerts[gsVuVertCount * 12], vertices, count * 48);
        gsVuVertCount += count;
    }
    /* Only xyz of pivotA is consumed by vu0.vert. The fourth lane carries
       the actor, node and signed dodge phase with the submitted draw. */
    int tag17=u.pivotA[3]>=65536.f && u.pivotA[3]<116736.f ? (int)u.pivotA[3]-65536 : -1;
    int actor17=(tag17>>7)&15,part17=tag17&127;
    if(tag17>=0 && layer==0 && actor17<12 && part17<96){
        typedef struct {float bones[32],prev[32];unsigned frame;int sign;} Echo;
        static Echo poses[12][96];
        Echo *e=&poses[actor17][part17];
        int age=(tag17>>11)-12,sign=(age>0)-(age<0);
        if(age<0)age=-age;
        int valid=e->frame && gGsFrame-e->frame<4;
        if(sign!=e->sign || !valid){
            memcpy(e->bones,e->prev,sizeof e->prev);
            e->sign=sign;
        }
        memcpy(e->prev,u.boneA,64);memcpy(e->prev+16,u.boneB,64);
        e->frame=gGsFrame;
        if(age && valid && gsVuUniCount+1<MAX_VU_UNIFORMS && gsDrawCount+1<MAX_DRAWS && d.count){
            Vu0Uniform old=u;
            GsDraw ghost=d;
            memcpy(old.boneA,e->bones,64);memcpy(old.boneB,e->bones+16,64);
            uint64_t prim=gGs.prim,z=gGs.zbuf[ctx],alpha=gGs.alpha[ctx],frame=gGs.frame[ctx];
            gGs.prim|=64;gGs.zbuf[ctx]|=1ull<<32;gGs.alpha[ctx]=0x64; /* (source - background) * opacity + background */
            gGs.frame[ctx]|=0xff00000000000000ull;
            ghost.pipeline=pipeline_get(ctx,0,1,0);
            gGs.prim=prim;gGs.zbuf[ctx]=z;gGs.alpha[ctx]=alpha;gGs.frame[ctx]=frame;
            ghost.blendc=.028f*age;
            ghost.uniform=gsVuUniCount;gsVuUni[gsVuUniCount++]=old;
            gsDraws[gsDrawCount++]=ghost;
            if(part17==17&&getenv("BT3_UI17"))fprintf(stderr,"echo17 actor%d age%d frame%d\n",actor17,age,gGsFrame);
        }
    }

    gsTargets[d.target].draws++;
    gsTargets[d.target].gen = gGsPageGen[gsTargets[d.target].fbp & 511];
    last = gsDrawCount ? &gsDraws[gsDrawCount - 1] : NULL;
    if (last != NULL && last->first+last->count==d.first && same_state(last, &d) && memcmp(&gsVuUni[last->uniform], &u, sizeof(u)) == 0) {
        last->count += d.count;
        return;
    }
    d.uniform = (int)gsVuUniCount;
    gsVuUni[gsVuUniCount++] = u;
    gsDraws[gsDrawCount++] = d;
}

/* The game uploaded pixels straight into a display buffer (a movie frame). Remembers the place in the frame's
   draw order; the pixels are taken from GS memory at the end of the frame (frame_end). */
/* The frame the game reads back for its cross-fade, kept on the card at the resolution it was drawn in: a target of
   its own (an address no frame buffer of the game has), which the cross-fade's draws then take as their texture
   (draw_state). Read back and uploaded again as the game does it, the old shot came out at the PS2's 512 x 448,
   blocky over the new one (seen by the user as pixelated outlines in an intro). 0 = not kept (the game's own
   way is used). */
#define SNAP_FBP 0x1FF
int GsGpu_Snapshot(uint32_t fbp) {
    int src = GsDraw_TargetGet(fbp, 0), dst;
    if (src < 0 || !gsTargets[src].cleared) {
        src = gGsMainFbp >= 0 ? GsDraw_TargetGet((uint32_t)gGsMainFbp, 0) : -1;
    }
    if (sBackend == NULL || sBackend->targetCopy == NULL || src < 0 || !gsTargets[src].cleared) {
        return 0;
    }
    dst = GsDraw_TargetGet(SNAP_FBP, 1);
    if (dst < 0 || dst == src) {
        return 0;
    }
    sBackend->targetCopy(src, dst);
    gsTargets[dst].cleared = 1;
    gsTargets[dst].stale = 0;
    gsTargets[dst].gen = gGsPageGen[SNAP_FBP & 511];
    return 1;
}

/* The picture of the frame buffer at `fbp` as the GS has it, 512 x 448 RGBA (the game reads the shown frame back
   for its cross-fade: Gs_StoreImage in gs_core.c). The buffer asked for, or else the frame's own. */
int GsGpu_ReadFrame(uint32_t fbp, uint8_t *rgba) {
    int t = GsDraw_TargetGet(fbp, 0);
    if (t < 0 || !gsTargets[t].cleared) {
        t = gGsMainFbp >= 0 ? GsDraw_TargetGet((uint32_t)gGsMainFbp, 0) : -1;
    }
    if (sBackend == NULL || sBackend->targetRead == NULL || t < 0 || !gsTargets[t].cleared) {
        return 0;
    }
    return sBackend->targetRead(t, rgba);
}

void GsGpu_FbUpload(int second) {
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    GsDraw d;

    if (gsDrawCount == MAX_DRAWS) {
        return;
    }
    memset(&d, 0, sizeof(d));
    d.native = 100 + (second != 0);
    d.target = GsDraw_TargetGet(second ? 0x70 : 0, 1);
    if (d.target >= 0) {
        gsDraws[gsDrawCount++] = d;
    }
}

void GsGpu_Native(int effect) {
    if(((unsigned)effect&0xf0000000u)==0x60000000u){int y=effect&0x0fffffff;if(y&0x08000000)y|=(int)0xf0000000u;sLiquidY=y*.01f;sLiquidEnabled=1;return;}
    if(effect==0x7D02||effect==0x7D03){sLiquidPass=effect==0x7D02;return;}
    if(effect==0x7D04){sLiquidEnabled=sLiquidPass=0;return;}

    if(effect==0x7D00||effect==0x7D01){sPassValid=0;sTerrainStagePass=effect==0x7D00;return;}
    if (GS_NO_PICTURE) { /* a frame that is only being re-run, or one that is skipped: nothing is drawn */
        return;
    }
    uint64_t sc = gGs.scissor[0];
    GsDraw d;

    /* 1 = outline. 2 (the see-through tint) is drawn by the generic table pass now (depth_clut), from the game's
       own table. */
    if (effect >= 0x15 && effect <= 0x18) {
        /* 5/6: extended life bar; 7: loading page; 8: an announcement and all its effect layers. */
        gsAnchor = effect - 0x10;
        return;
    }
    if (effect >= 0x10 && effect <= 0x14) {
        gsAnchor = effect == 0x13 ? 0 : effect == 0x14 ? 4 : effect - 0x0F; /* 1 left, 2 right, 3 centre, 4 by position */
        return;
    }
    if (effect != 1 || gsDrawCount == MAX_DRAWS || (gsFxOff & 1)) {
        return;
    }
    gsNative++;
    memset(&d, 0, sizeof(d));
    d.native = effect;
    d.target = GsDraw_TargetGet((uint32_t)(gGs.frame[0] & 0x1FF), 0);
    if (d.target < 0) {
        return;
    }
    d.scissor[0] = (int)(sc & 0x7FF) * SCALE;
    d.scissor[1] = (int)((sc >> 32) & 0x7FF) * SCALE;
    d.scissor[2] = ((int)((sc >> 16) & 0x7FF) + 1) * SCALE - d.scissor[0];
    d.scissor[3] = ((int)((sc >> 48) & 0x7FF) + 1) * SCALE - d.scissor[1];
    gsDraws[gsDrawCount++] = d;
}

/* A new resolution multiplier: every render target is dropped and made again at the new size when the game next
   draws to it. Buffers that carry something over from the previous frame start empty for one frame. */
static void scale_apply(void) {
    if (gsPendingScale == 0 || gsPendingScale == gsScale) {
        gsPendingScale = 0;
        return;
    }
    gsScale = gsPendingScale; /* the back end's attachments and copies are rebuilt to this size */
    gsPendingScale = 0;
    sBackend->scaleChanged();
    gsTargetCount = 0;
    fprintf(stderr, "bt3: internal resolution %dx (%d x %d)\n", gsScale, 512 * gsScale, 448 * gsScale);
}

/* The list of menu labels is made in a thread at start when it is not there (menu_labels.c, menu_text.c). What it
   made is taken into use here, between two frames: the settings window and the texture cache see the fonts for the
   menus appear at no other moment. Not under an online session: it waits until that is over. */
static void menu_labels_apply(void) {
    extern int Port_NetSession(void); /* net.c */
    if (!Port_NetSession()) {
        MenuText_Poll();
    }
}

/* ------------------------------------------------------------------------------------------- the one window */
/* Created (with SDL's video subsystem) before the device / the GL context: everything the user can choose
   about it (BT3_WINDOW, BT3_DISPLAY, BT3_FULLSCREEN, the saved settings, the aspect ratio) is decided here,
   so both back ends show the same window. `opengl` requests a window a GL context can be made current on. */
SDL_Window *GsDraw_WindowCreate(int opengl) {
    extern int Port_AspectMilli(void);
    float want = (float)Port_AspectMilli() / 1000.0f;
    int h = 896, w = (int)((float)h * want + 0.5f), count = 0, pick = 0;
    SDL_DisplayID *displays;
    SDL_PropertiesID props;

    if (!SDL_Init(SDL_INIT_VIDEO)) {
        fprintf(stderr, "bt3: SDL_Init: %s\n", SDL_GetError());
        return NULL;
    }
    displays = SDL_GetDisplays(&count);
    props = SDL_CreateProperties();
    /* The window has the picture's shape: 896 lines high, 4:3 or 16:9 wide (1195 x 896 or 1593 x 896), and
       keeps that shape when it is resized. BT3_WINDOW=WxH gives another start size. */
    if (getenv("BT3_WINDOW") != NULL) {
        sscanf(getenv("BT3_WINDOW"), "%dx%d", &w, &h);
    }
    /* BT3_DISPLAY=n: the n-th display (1 = first) for the window or the full screen; without it the desktop
       places the window. Some desktops (Wayland) ignore a window's position but honour the display of a
       full-screen window. BT3_FULLSCREEN=1 starts in borderless full screen; F11 switches. */
    for (pick = 0; pick < count; pick++) {
        SDL_Rect r;
        SDL_GetDisplayBounds(displays[pick], &r);
        fprintf(stderr, "bt3: display %d: %s, %d x %d\n", pick + 1, SDL_GetDisplayName(displays[pick]), r.w, r.h);
    }
    sDisplaySetting = Port_Setting("display", 0);
    pick = getenv("BT3_DISPLAY") != NULL ? atoi(getenv("BT3_DISPLAY")) : sDisplaySetting;
    sFullscreen = (getenv("BT3_FULLSCREEN") != NULL ? atoi(getenv("BT3_FULLSCREEN")) : Port_Setting("fullscreen", 0)) != 0;
    sWantAspect = want;
    SDL_SetStringProperty(props, SDL_PROP_WINDOW_CREATE_TITLE_STRING, "Tenkaichi3Decomp");
    SDL_SetNumberProperty(props, SDL_PROP_WINDOW_CREATE_WIDTH_NUMBER, w);
    SDL_SetNumberProperty(props, SDL_PROP_WINDOW_CREATE_HEIGHT_NUMBER, h);
    SDL_SetBooleanProperty(props, SDL_PROP_WINDOW_CREATE_RESIZABLE_BOOLEAN, true);
    if (opengl) {
        SDL_SetBooleanProperty(props, SDL_PROP_WINDOW_CREATE_OPENGL_BOOLEAN, true);
    }
    if (pick >= 1 && pick <= count) {
        SDL_SetNumberProperty(props, SDL_PROP_WINDOW_CREATE_X_NUMBER, SDL_WINDOWPOS_CENTERED_DISPLAY(displays[pick - 1]));
        SDL_SetNumberProperty(props, SDL_PROP_WINDOW_CREATE_Y_NUMBER, SDL_WINDOWPOS_CENTERED_DISPLAY(displays[pick - 1]));
    } else if (pick != 0) {
        fprintf(stderr, "bt3: BT3_DISPLAY=%d: there are %d displays\n", pick, count);
    }
    SDL_SetBooleanProperty(props, SDL_PROP_WINDOW_CREATE_FULLSCREEN_BOOLEAN, sFullscreen);
    sWindow = SDL_CreateWindowWithProperties(props);
    if (sWindow != NULL) {
        SDL_Surface *icon = SDL_CreateSurfaceFrom(128, 128, SDL_PIXELFORMAT_RGBA32,
                                                (void *)sBt3WindowIconRgba, 128 * 4);
        if (icon != NULL) {
            if (SDL_SetWindowIcon(sWindow, icon))
                fprintf(stderr, "bt3: game window icon installed\n");
            SDL_DestroySurface(icon);
        }
    }
    SDL_DestroyProperties(props);
    SDL_free(displays);
    if (sWindow != NULL && !sFullscreen) {
        SDL_SetWindowSize(sWindow, (int)((float)896 * want + 0.5f), 896);
    }
    fprintf(stderr, "bt3: internal resolution %dx (%d x %d)\n", gsScale, 512 * gsScale, 448 * gsScale);
    return sWindow;
}

SDL_Window *GsDraw_Window(void) { return sWindow; }

void GsDraw_WindowShape(void) {
    float want = (float)Port_AspectMilli() / 1000.0f;
    int w, h;
    sWantAspect = want;
    if (!sFullscreen && sWindow != NULL) {
        SDL_GetWindowSize(sWindow, &w, &h);
        SDL_SetWindowSize(sWindow, (int)((float)h * want + 0.5f), h);
    }
}

void GsDraw_FullscreenSet(int on) {
    if (sWindow == NULL) {
        return;
    }
    sFullscreen = on;
    SDL_SetWindowFullscreen(sWindow, on);
}

void GsDraw_FullscreenToggle(void) {
    GsDraw_FullscreenSet(!sFullscreen);
    Port_SettingSave("fullscreen", sFullscreen);
    Port_SettingsWrite();
}

/* ------------------------------------------------------------------------------------------- the settings window
   F1 opens it (ui.cpp, Dear ImGui). What the user changes there reaches the renderer through these two: the
   scale, the effects switched off and the glow are shared state; the shape, the full screen and the display
   are the window's. */
/* For the game's code: whether an effect of the settings window is switched off (the bits of fx_off). Asked by the
   one effect that is left out where the game draws it and not here: the blur while the view turns (32,
   src/sys/gfxm_a.c StgPanBlur_Draw), which is several passes through work buffers. */
int Port_FxOff(int bit) {
    return (gsFxOff & (unsigned)bit) != 0;
}

void GsGpu_GetSettings(PortVideo *v) {
    v->scale = gsPendingScale ? gsPendingScale : gsScale;
    v->aspectMilli = Port_AspectMilli();
    v->fullscreen = sFullscreen;
    v->fxOff = (int)gsFxOff;
    v->glow = gsGlowPercent;
    v->music = gPortMusicPercent;
    v->effects = gPortSePercent;
    v->voices = gPortVoicePercent;
    v->stage = gPortStagePercent;
    v->display = sDisplaySetting;
    v->texPack = sTexPackOn;
    v->texPackCount = TexPack_Count();
    v->menuFont = MenuText_GetFont();
    v->battleFont = MenuText_GetBattleFont();
    v->textFont = MenuText_GetSharedFont();
    v->smooth2d = sSmooth2d;
    v->vsync = Port_Setting("vsync", 0) != 0;
    v->frameSkip = GsDraw_FrameSkip();
    v->hudLayout = sHudLayout;
}

/* Applies what differs from the current state, all of it at once, and keeps it for the next run. */
void GsGpu_SetSettings(const PortVideo *v) {
    PortVideo now;
    GsGpu_GetSettings(&now);
    if (v->scale != now.scale) {
        gsPendingScale = v->scale < 1 ? 1 : v->scale > 8 ? 8 : v->scale; /* applied between two frames */
    }
    if (v->aspectMilli != now.aspectMilli) {
        Port_SetAspectMilli(v->aspectMilli);
        GsDraw_WindowShape();
    }
    if (v->fullscreen != now.fullscreen) {
        GsDraw_FullscreenSet(v->fullscreen);
    }
    gsFxOff = (unsigned)v->fxOff & 63;
    gsGlowPercent = v->glow;
    if (v->music != now.music || v->effects != now.effects || v->voices != now.voices || v->stage != now.stage) { /* (the streams that are playing follow at once) */
        gPortMusicPercent = v->music;
        gPortSePercent = v->effects;
        gPortVoicePercent = v->voices;
        gPortStagePercent = v->stage;
        Port_AudioRefresh();
    }
    if (v->hudLayout != now.hudLayout) {
        sHudLayout = v->hudLayout < 0 || v->hudLayout > 2 ? 0 : v->hudLayout;
    }
    if (v->frameSkip != now.frameSkip) {
        GsDraw_FrameSkipSet(v->frameSkip);
    }
    if (v->vsync != now.vsync) { /* (whichever back end draws) */
        GsGpu_Vsync(v->vsync);
        GsGl_Vsync(v->vsync);
        Port_SettingSave("vsync", v->vsync);
    }
    sDisplaySetting = v->display;
    sTexPackOn = v->texPack != 0;
    MenuText_SetFont(v->menuFont);
    MenuText_SetBattleFont(v->battleFont);
    MenuText_SetSharedFont(v->textFont);
    Port_SettingSave("battle_font_id", MenuText_BattleFontIdToSave());
    Port_SettingSave("text_font_id", MenuText_FontId(MenuText_GetSharedFont()));
    Port_SettingSave("menu_font_id", MenuText_FontIdToSave());
    sSmooth2d = v->smooth2d != 0;
    Port_SettingSave("smooth_2d", sSmooth2d);
    Port_SettingSave("mega_hd_textures", sTexPackOn);
    Port_SettingSave("scale", gsPendingScale ? gsPendingScale : gsScale);
    Port_SettingSave("aspect_milli", Port_AspectMilli());
    Port_SettingSave("fullscreen", sFullscreen);
    Port_SettingSave("fx_off", (int)gsFxOff);
    Port_SettingSave("glow", gsGlowPercent);
    Port_SettingSave("music", gPortMusicPercent);
    Port_SettingSave("effects", gPortSePercent);
    Port_SettingSave("voices", gPortVoicePercent);
    Port_SettingSave("hud_layout", sHudLayout);
    Port_SettingSave("stage_sounds", gPortStagePercent);
    Port_SettingSave("display", sDisplaySetting);
    Port_SettingsWrite();
}

int GsGpu_Init(void) {
    const char *api = getenv("BT3_GPU_API");
    GsBackend *sb;

    gsScale = getenv("BT3_SCALE") != NULL ? atoi(getenv("BT3_SCALE")) : Port_Setting("scale", 2);
    gsScale = gsScale < 1 ? 1 : gsScale > 8 ? 8 : gsScale;
    gsPendingScale = 0;
    gsVerts = malloc(MAX_VERTS * sizeof(Vtx));
    gsVuVerts = malloc(MAX_VU_VERTS * 48);
    gsVuIdx = malloc(MAX_VU_IDX * sizeof(uint32_t));
    gsVuUni = malloc(MAX_VU_UNIFORMS * sizeof(Vu0Uniform));
    gsDraws = malloc(MAX_DRAWS * sizeof(GsDraw));
    /* BT3_GPU_API=vulkan|gl|auto picks the back end. Both are complete renderers of the same list, so a
       picture from either should be the same (see the frame-by-frame compare in the port's docs). */
    if (api == NULL || strcmp(api, "auto") == 0) {
        /* the settings window's choice (Renderer; Vulkan unless OpenGL was picked there) */
        sb = Port_Setting("gpu_api", 0) == 1 ? &sGlBackend : &sVulkanBackend;
        api = NULL;
    } else if (strcmp(api, "vk") == 0 || strcmp(api, "vulkan") == 0) {
        sb = &sVulkanBackend;
    } else if (strcmp(api, "gl") == 0 || strcmp(api, "opengl") == 0) {
        sb = &sGlBackend;
    } else {
        fprintf(stderr, "bt3: unknown BT3_GPU_API=%s (try vulkan, gl or auto)\n", api);
        return 0;
    }
    sBackend = sb;
    if (!sb->init()) {
        /* The chosen renderer cannot start (no Vulkan driver, an old graphics card): the other one is tried,
           unless one was asked for by name. */
        GsBackend *other = sb == &sVulkanBackend ? &sGlBackend : &sVulkanBackend;
        sBackend = NULL;
        if (api != NULL) {
            return 0;
        }
        fprintf(stderr, "bt3: the %s renderer could not start; trying %s\n", sb == &sVulkanBackend ? "Vulkan" : "OpenGL",
                other == &sVulkanBackend ? "Vulkan" : "OpenGL");
        sb = other;
        sBackend = sb;
        if (!sb->init()) {
            sBackend = NULL;
            return 0;
        }
    }
    TC_Clear(&sTerrainCache);
    sTerrainSoilTex=0;memset(sTerrainMaterialTex,0,sizeof(sTerrainMaterialTex));sTerrainMaterialMissing=0;sTerrainMaterial=0;sTerrainSoilStage=-1;sTerrainSoilMissing=sTerrainSoilPass=sTerrainStagePass=0;
    gsWhite = sb->whiteTex();
    gsFxOff = (unsigned)(getenv("BT3_FX_OFF") != NULL ? atoi(getenv("BT3_FX_OFF")) : Port_Setting("fx_off", 0)) & 63;
    gsGlowPercent = getenv("BT3_GLOW") != NULL ? atoi(getenv("BT3_GLOW")) : Port_Setting("glow", GLOW_DEFAULT);
    MenuText_SetFontId(Port_Setting("menu_font_id", 0));
    MenuText_SetBattleFontId(Port_Setting("battle_font_id", 0));
    MenuText_SetSharedFontId(Port_Setting("text_font_id", 0));
    sTexPackOn = Port_Setting("mega_hd_textures", 0) != 0;
    sSmooth2d = getenv("BT3_2D_SMOOTH") != NULL ? atoi(getenv("BT3_2D_SMOOTH")) != 0 : Port_Setting("smooth_2d", 1) != 0;
    gPortMusicPercent = Port_Setting("music", 100);
    gPortSePercent = Port_Setting("effects", 100);

    sHudLayout = getenv("BT3_HUD") != NULL ? atoi(getenv("BT3_HUD")) : Port_Setting("hud_layout", 0);
    sHudLayout = sHudLayout < 0 || sHudLayout > 2 ? 0 : sHudLayout;
    gPortVoicePercent = Port_Setting("voices", gPortSePercent); /* (one slider before 0.1.30: what it was set to) */
    gPortStagePercent = Port_Setting("stage_sounds", gPortSePercent);
    TexPack_Init();
    return 1;
}

/* ---------------------------------------------------------------------------------- in-between pictures
 * The game computes 30 pictures a second (every loop waits for two vertical blanks). With BT3_INTERP=1 (setting
 * "interp") the renderer shows one more between each two: when the game has finished picture n, the list of n is
 * first replayed with the vertex programs' matrices (bones, pivots, the screen matrix: Vu0Uniform) half way from
 * those of n - 1, and the real n follows one vertical blank later (GsGpu_InterpFlush, from Port_VBlank). The
 * game itself is untouched: same simulation, same inputs, same online play. The cost is that picture n is seen
 * one vertical blank (16.7 ms) later than without.
 *
 * PROTOTYPE. Blended: what the vertex programs draw (fighters, stage, shadows, debris). Not blended: what the
 * game transforms itself (effects, HUD, 2D), which stays that of picture n. A draw of n is paired with the draw
 * of n - 1 at the same place in the list if it is the same kind of draw (signature below); a pair whose model
 * would jump far on screen (a camera cut, a teleport) is not blended, and when most are like that no in-between
 * picture is shown at all. */
int gsInterp = -1;
static uint32_t sInterpBlkView[MAX_VU_UNIFORMS], sInterpPrevBlkView[MAX_VU_UNIFORMS]; /* the view each block is drawn in (a number made of its draws' scissor rectangle) */
static float sInterpPrevRep[MAX_VU_UNIFORMS][3];
static uint8_t sInterpFollow[MAX_VU_UNIFORMS]; /* the block is scenery that goes with the camera (the far backdrop) */
static double sInterpCamNow[3], sInterpCamWas[3]; /* where the camera stands, this picture and the previous one */
static double sInterpSceneWas[16];                /* the scenery's screen matrix of the previous picture */
static int sInterpHaveCam;
static uint16_t sInterpKind[MAX_VU_UNIFORMS], sInterpPrevKind[MAX_VU_UNIFORMS]; /* which vertex program and layer each block is drawn with */
static uint16_t sInterpBucket2[4096], sInterpChain2[MAX_VU_UNIFORMS];
static float sInterpCamMove; /* GS pixels the camera alone moved the scenery in view this tick (the middle value) */
static float sInterpRep[MAX_VU_UNIFORMS][3]; /* the first vertex of each block's mesh (model space) */
/* The camera's change of this picture (interp_build): previous clip position = sInterpD * this clip position, for
   anything that stands still in the world; and the numbers that turn GS pixels into that clip space. */
static float sInterpD[16], sInterpOffX, sInterpOffY, sInterpZMax;
static int sInterpHaveD;
static Vu0Uniform *sInterpPrev, *sInterpBlend;
static uint32_t *sInterpPrevSig, *sInterpSig;
static uint32_t sInterpPrevCount;
static int sInterpNext;  /* the tick's next picture still to be shown (2..sInterpSteps), 0 = none */
static int sInterpSteps = 2;
static unsigned sInterpLastBlank;
static uint64_t lastMidpoint, lateCredit, recoverNs;
static uint64_t sInterpTickNs = 33366700ull; /* how long the tick being shown lasts */
static unsigned gInterpTicks;
static uint64_t sInterpBlendShown, sInterpBlendTook; /* when the in-between picture was handed to the screen; how long replaying its list took */
static struct { uint32_t verts, vuVerts, vuIdx, vuUni, draws; int anchor; unsigned skipped, native; unsigned tdraws[MAX_TARGETS]; } sInterpSaved;
unsigned gInterpShown, gInterpSkipped; /* in-between pictures shown / left out since the start */
static unsigned gInterpCuts, gInterpStatic, gInterpNotMutual;
static unsigned gInterpFollowed, gInterpThrough; /* ticks left without in-between pictures because the camera's way crossed the scenery */
static unsigned gInterpPaired, gInterpUnpaired, gInterpCamera; /* blocks blended / without a partner / of those, moved by the camera's change (BT3_INTERP_LOG) */

#define INTERP_SCISSOR_ID(d) ((((uint32_t)(d)->scissor[0] * 73856093u) ^ ((uint32_t)(d)->scissor[1] * 19349663u) ^ ((uint32_t)(d)->scissor[2] * 83492791u) ^ ((uint32_t)(d)->scissor[3] * 2971215073u)) | 1u)
/* What a uniform block draws, as a number that is the same in the next picture: the kind of each of its draws and
   the first vertices of each (they are in model space: the same mesh has the same numbers every frame, wherever it
   stands in the list; the stage's pieces come and go with what the camera sees, so the place in the list is no
   identity). */
static void interp_signatures(uint32_t *sig) {
    uint32_t n, k, j;

    memset(sig, 0, gsVuUniCount * sizeof(uint32_t));
    for (n = 0; n < gsDrawCount; n++) {
        const GsDraw *d = &gsDraws[n];
        if (d->vu != 0 && d->uniform >= 0 && (uint32_t)d->uniform < gsVuUniCount) {
            uint32_t h = d->count * 2654435761u ^ (uint32_t)d->vu << 28; /* (not its texture or pipeline: a layer's texture can change every frame) */
            if (sig[d->uniform] == 0 && d->count != 0 && gsVuIdx[d->first] < gsVuVertCount) {
                memcpy(sInterpRep[d->uniform], &gsVuVerts[gsVuIdx[d->first] * 12], 3 * sizeof(float)); /* a point of the mesh */
            }
            for (k = 0; k < 4 && k < d->count; k++) {
                uint32_t v = gsVuIdx[d->first + k];
                if (v < gsVuVertCount) {
                    const uint32_t *w = (const uint32_t *)&gsVuVerts[v * 12];
                    for (j = 0; j < 12; j++) {
                        h = (h ^ w[j]) * 16777619u;
                    }
                }
            }
            sig[d->uniform] = (sig[d->uniform] * 31u + h) | 1u;
            sInterpKind[d->uniform] = (uint16_t)(d->vu * 64 + ((int)gsVuUni[d->uniform].misc[3] & 63));
            sInterpBlkView[d->uniform] = INTERP_SCISSOR_ID(d);
            if (d->vu == 3) {
                /* The ground under a fighter that carries its shadow (vertex program 6): its vertices are the piece
                   of ground the fighter stands over, new numbers every picture, so the vertices are no identity.
                   All of them count as the same kind; which fighter's it is, the nearest matrices decide. */
                sig[d->uniform] = 0x53484457u;
            }
        }
    }
}

/* Where the model's pivot lands on the GS screen (pixels), 0 if behind the eye. */
static int interp_screen_pos(const Vu0Uniform *u, float *x, float *y) {
    float p[4], s[4];
    int i;

    for (i = 0; i < 4; i++) { /* boneA * (0 - pivotA, 1) */
        p[i] = -(u->boneA[i] * u->pivotA[0] + u->boneA[4 + i] * u->pivotA[1] + u->boneA[8 + i] * u->pivotA[2]) + u->boneA[12 + i];
    }
    for (i = 0; i < 4; i++) {
        s[i] = u->screen[i] * p[0] + u->screen[4 + i] * p[1] + u->screen[8 + i] * p[2] + u->screen[12 + i];
    }
    if (!(s[3] > 0.0001f) && !(s[3] < -0.0001f)) {
        return 0;
    }
    *x = s[0] / s[3];
    *y = s[1] / s[3];
    return s[3] > 0.0f ? 1 : -1;
}

/* The camera's change, the part for the picture being built, applied to a screen matrix: in double precision. */
static void interp_camera_screen(const float *screen, float *o);

/* 4x4 matrices as the uniform block has them (columns). */
static void interp_mul(const float *a, const float *b, float *o) {
    int c, r;

    for (c = 0; c < 4; c++) {
        for (r = 0; r < 4; r++) {
            o[c * 4 + r] = a[r] * b[c * 4] + a[4 + r] * b[c * 4 + 1] + a[8 + r] * b[c * 4 + 2] + a[12 + r] * b[c * 4 + 3];
        }
    }
}

static int interp_inverse(const float *m, float *o) {
    double a[4][8];
    int i, j, k;

    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            a[i][j] = m[j * 4 + i];
            a[i][4 + j] = i == j;
        }
    }
    for (i = 0; i < 4; i++) {
        int piv = i;
        double d;
        for (k = i + 1; k < 4; k++) {
            if (fabs(a[k][i]) > fabs(a[piv][i])) { piv = k; }
        }
        if (fabs(a[piv][i]) < 1e-12) {
            return 0;
        }
        if (piv != i) {
            for (j = 0; j < 8; j++) { double x = a[i][j]; a[i][j] = a[piv][j]; a[piv][j] = x; }
        }
        d = a[i][i];
        for (j = 0; j < 8; j++) { a[i][j] /= d; }
        for (k = 0; k < 4; k++) {
            if (k != i) {
                d = a[k][i];
                for (j = 0; j < 8; j++) { a[k][j] -= d * a[i][j]; }
            }
        }
    }
    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            o[j * 4 + i] = (float)a[i][4 + j];
        }
    }
    return 1;
}

/* Fills sInterpBlend for the frame just recorded; 0 = no in-between picture for this one.
   Each block of this picture is paired with the block of the previous picture that draws the same mesh; of several
   that do (a piece of scenery used more than once) the one whose matrices are nearest. */
static uint16_t sInterpBucket[4096];
static uint16_t sInterpChain[MAX_VU_UNIFORMS];
static uint8_t sInterpUsed[MAX_VU_UNIFORMS];
static int16_t sInterpPair[MAX_VU_UNIFORMS]; /* the previous picture's block each of this picture's was paired with, -1 none */

/* A point of the block's mesh (model space) in clip space: screen matrix * bone * (point - pivot). (A real point of
   the mesh, not the pivot or the origin: for scenery and for the sky's dome those can be beside or behind the eye,
   where a position on the screen means nothing.) */
static void interp_clip_pos(const Vu0Uniform *u, const float *v, float *s) {
    float p[4], m[3];
    int i;

    for (i = 0; i < 3; i++) {
        m[i] = v[i] - u->pivotA[i];
    }
    for (i = 0; i < 4; i++) {
        p[i] = u->boneA[i] * m[0] + u->boneA[4 + i] * m[1] + u->boneA[8 + i] * m[2] + u->boneA[12 + i];
    }
    for (i = 0; i < 4; i++) {
        s[i] = u->screen[i] * p[0] + u->screen[4 + i] * p[1] + u->screen[8 + i] * p[2] + u->screen[12 + i];
    }
}

/* The camera's change in parts: sInterpRoot[0] = its square root (half of the move), [1] = a quarter, [2] = an eighth.
   The picture a fraction of a tick before this one is then (the product of some of these) * this picture's screen
   matrix: the camera half way along its turn. (Half way between the two MATRICES is something else: a camera that
   turned by a good angle in one tick gives a picture that is too small half way, the average of two rotations
   being shorter than either. The scenery shrank in the in-between pictures of every fast turn; the sky came away
   from the edge of the screen and the cleared picture showed as a grey veil.) */
static double sInterpRoot[3][16];
static int sInterpRoots; /* they could be worked out */
static double sInterpDd[16], sInterpDtD[16]; /* the camera's change, and the part of it used for the picture being built, in double precision */
static float sInterpDt[16]; /* the camera's change over the part of the tick still to come at the picture being built */
static int sInterpHaveDt;

static int interp_inverse_d(const double *m, double *o) {
    double a[4][8];
    int i, j, k;

    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            a[i][j] = m[j * 4 + i];
            a[i][4 + j] = i == j;
        }
    }
    for (i = 0; i < 4; i++) {
        int piv = i;
        double d;
        for (k = i + 1; k < 4; k++) {
            if (fabs(a[k][i]) > fabs(a[piv][i])) { piv = k; }
        }
        if (fabs(a[piv][i]) < 1e-300) {
            return 0;
        }
        if (piv != i) {
            for (j = 0; j < 8; j++) { double x = a[i][j]; a[i][j] = a[piv][j]; a[piv][j] = x; }
        }
        d = a[i][i];
        for (j = 0; j < 8; j++) { a[i][j] /= d; }
        for (k = 0; k < 4; k++) {
            if (k != i) {
                d = a[k][i];
                for (j = 0; j < 8; j++) { a[k][j] -= d * a[i][j]; }
            }
        }
    }
    for (i = 0; i < 4; i++) {
        for (j = 0; j < 4; j++) {
            o[j * 4 + i] = a[i][4 + j];
        }
    }
    return 1;
}

static void interp_mul_d(const double *a, const double *b, double *o) {
    int c, r;

    for (c = 0; c < 4; c++) {
        for (r = 0; r < 4; r++) {
            o[c * 4 + r] = a[r] * b[c * 4] + a[4 + r] * b[c * 4 + 1] + a[8 + r] * b[c * 4 + 2] + a[12 + r] * b[c * 4 + 3];
        }
    }
}

/* The square root of a matrix (Denman and Beavers' iteration): the matrix that, applied twice, is `a`. For the
   camera's change that is half of the camera's move. 0 = it did not settle (a turn of half a circle has none). */
static int interp_sqrt_d(const double *a, double *out) {
    double y[16], z[16], yi[16], zi[16], chk[16], err = 0.0, mag = 0.0;
    int i, it;

    memcpy(y, a, sizeof(y));
    for (i = 0; i < 16; i++) {
        z[i] = i % 5 == 0;
    }
    for (it = 0; it < 24; it++) {
        if (!interp_inverse_d(y, yi) || !interp_inverse_d(z, zi)) {
            return 0;
        }
        for (i = 0; i < 16; i++) {
            y[i] = 0.5 * (y[i] + zi[i]);
            z[i] = 0.5 * (z[i] + yi[i]);
        }
    }
    interp_mul_d(y, y, chk);
    for (i = 0; i < 16; i++) {
        err += fabs(chk[i] - a[i]);
        mag += fabs(a[i]);
        if (!(y[i] == y[i])) {
            return 0;
        }
    }
    if (!(err <= mag * 1e-6)) {
        return 0;
    }
    memcpy(out, y, sizeof(y));
    return 1;
}

static void interp_camera_screen(const float *screen, float *o) {
    double sc[16], r[16];
    int k;

    for (k = 0; k < 16; k++) {
        sc[k] = screen[k];
    }
    interp_mul_d(sInterpDtD, sc, r);
    for (k = 0; k < 16; k++) {
        o[k] = (float)r[k];
    }
}

/* Where the camera of a screen matrix stands in the world: the one point that it sends to "at the eye" (no x, no y,
   no w). 0 = it cannot be said. */
static int interp_camera_centre(const double *screen, double *c) {
    double inv[16];

    if (!interp_inverse_d(screen, inv) || fabs(inv[11]) < 1e-300) {
        return 0;
    }
    c[0] = inv[8] / inv[11];
    c[1] = inv[9] / inv[11];
    c[2] = inv[10] / inv[11];
    return c[0] == c[0] && c[1] == c[1] && c[2] == c[2];
}

/* A bone half way: the average of the two matrices, with each axis given back its length (the average of two
   directions is shorter than either), and, for a bone that holds the place as seen from the camera, the place
   moved around the camera and not through the chord. */
static void interp_bone(const float *p, const float *c, float t, int around, float *o) {
    int col, k;

    for (k = 0; k < 16; k++) {
        o[k] = p[k] + (c[k] - p[k]) * t;
    }
    for (col = 0; col < (around ? 4 : 3); col++) {
        const float *a = &p[col * 4], *b = &c[col * 4];
        float *m = &o[col * 4];
        float la = sqrtf(a[0] * a[0] + a[1] * a[1] + a[2] * a[2]), lb = sqrtf(b[0] * b[0] + b[1] * b[1] + b[2] * b[2]);
        float lm = sqrtf(m[0] * m[0] + m[1] * m[1] + m[2] * m[2]), want = la + (lb - la) * t;
        if (lm > 1e-12f && la > 1e-12f && lb > 1e-12f && lm > 0.3f * want) {
            float f = want / lm;
            m[0] *= f;
            m[1] *= f;
            m[2] *= f;
        }
    }
}

/* (of the view being worked on: interp_build_view) */
static uint32_t jumped, nscreens;
static float D[16];
static const float *screens[16];
static int agreed, bonesInView;
static uint32_t sInterpView; /* the view being worked on: the scissor id of its draws */
static int sInterpWasCut;
#define INTERP_CUT 300.0f /* GS pixels the scenery may move in a tick by the camera alone; more is a cut */

static int interp_build_view(float t, int first) {
    static uint16_t kindHead[256],kindNext[MAX_VU_UNIFORMS];
    const char *one=getenv("BT3_INTERP_ONE"), *skipKind=getenv("BT3_INTERP_SKIP"), *jumps=getenv("BT3_INTERP_JUMPS");
    uint32_t i, paired = 0;
    float inv[16], chk[16];

    if (!first) {
        goto blend; /* (who goes with whom and how the camera moved was worked out for the tick's first picture) */
    }
    jumped = 0;
    agreed = 0;
    memset(sInterpBucket, 0xFF, sizeof(sInterpBucket));
    memset(sInterpUsed, 0, sInterpPrevCount);
    memset(kindHead,0xff,sizeof kindHead);
    for (i = sInterpPrevCount; i-- > 0;) { /* (backwards: each chain lists its blocks in the order of the list) */
        uint32_t b = sInterpPrevSig[i] * 2654435761u >> 20;
        uint32_t k0=sInterpPrevKind[i]&255;
        kindNext[i]=kindHead[k0];kindHead[k0]=(uint16_t)i;
        sInterpChain[i] = sInterpBucket[b];
        sInterpBucket[b] = (uint16_t)i;
    }
    int lastShadow=-1;
    /* 1. Each block's partner: the block of the previous picture that draws the same mesh. */
    for (i = 0; i < gsVuUniCount; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
        const Vu0Uniform *c = &gsVuUni[i];
        const float *cf = (const float *)c;
        float bestDist = 0.0f, bestDist2 = 0.0f;
        int k, best = -1;
        uint16_t j;

        sInterpBlend[i] = *c;
        sInterpPair[i] = -1;
        if (sInterpSig[i] == 0) {
            continue;
        }
        if(sInterpSig[i]==0x53484457u){
            if(lastShadow>=0 && !memcmp(c,&gsVuUni[lastShadow],56*sizeof(float))){
                sInterpPair[i]=sInterpPair[lastShadow];
                continue;
            }
            lastShadow=(int)i;
        }
        uint16_t *link=&sInterpBucket[sInterpSig[i]*2654435761u>>20],*chosen=NULL;
        for (j=*link;j!=0xffff;link=&sInterpChain[j],j=*link) {
            /* (a shadow's strips are several blocks with one fighter's matrices, and their number changes with
               the ground: each takes the nearest of the previous picture, used before or not) */
            if (sInterpPrevSig[j] == sInterpSig[i] && sInterpPrevBlkView[j] == sInterpView && (!sInterpUsed[j] || sInterpSig[i] == 0x53484457u)) {
                /* Nearest first by where the mesh stands (bones and pivots), and only among equals by the screen
                   matrix. One sum over both let the camera decide: the sky is the same slice of a dome many times
                   over, and while the camera turned, the slice NEXT to a slice had the nearer screen matrix. */
                const float *pf = (const float *)&sInterpPrev[j];
                float dist = 0.0f, dist2 = 0.0f;
                if((sInterpKind[i]>>6)!=2 || (sInterpPrevKind[j]>>6)!=2)
                for (k = 0; k < 40; k++) { /* bones, pivots */
                    {dist += fabsf(pf[k]-cf[k]);if((k&7)==7 && best>=0 && dist>bestDist)break;}
                }
                if(best>=0 && dist>bestDist)continue;
                for (k = 40; k < 56; k++) { /* screen matrix */
                    dist2 += fabsf(pf[k]-cf[k]);
                    if(k==47 && best>=0 && dist==bestDist && dist2>=bestDist2)break;
                }
                if (best < 0 || dist < bestDist || (dist == bestDist && dist2 < bestDist2)) {
                    best = j;chosen=link;
                    bestDist = dist;
                    bestDist2 = dist2;
                    if(dist==0 && dist2==0)break;
                }
            }
        }
        if (best >= 0) {
            if(chosen && sInterpSig[i]!=0x53484457u)*chosen=sInterpChain[best];
            sInterpUsed[best] = 1;
            sInterpPair[i] = (int16_t)best;
        }
    }
    /* 1b. A second chance for a block without a partner. What a piece of scenery draws changes with what the camera
       sees of it (its strips are culled one by one), and then its vertices do not name it. Where it stands does: the
       block of the previous picture with the same program, layer and the very same bones is the same piece, or one
       that stands exactly like it, which blends to the same thing. For what stands nearly as before (the dome of
       the sky follows the camera) the nearest such block. (Left without partners, the backdrop was placed by the
       camera's change, which does not fit what follows the camera: it slid aside and the cleared picture showed
       through as a grey veil.) */
    {
        memset(sInterpBucket2, 0xFF, sizeof(sInterpBucket2));
        for (i = sInterpPrevCount; i-- > 0;) {
            if((sInterpPrevKind[i]>>6)==2)continue;
            const uint32_t *w = (const uint32_t *)sInterpPrev[i].boneA;
            uint32_t h = sInterpPrevKind[i], k2;
            for (k2 = 0; k2 < 40; k2+=5) {
                h = (h ^ w[k2]) * 16777619u;
            }
            h = h * 2654435761u >> 20;
            sInterpChain2[i] = sInterpBucket2[h];
            sInterpBucket2[h] = (uint16_t)i;
        }
        for (i = 0; i < gsVuUniCount; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
            const Vu0Uniform *c = &gsVuUni[i];
            const uint32_t *w = (const uint32_t *)c->boneA;
            const float *cf = (const float *)c;
            uint32_t h = sInterpKind[i], k2, j2;
            uint16_t j;
            float bestDist = 0.0f, mag = 0.0f;
            int best = -1;

            /* (not the scenery's program: it has no bones, so "stands the same" says nothing there; see 1c) */
            if (sInterpPair[i] >= 0 || sInterpSig[i] == 0 || sInterpSig[i] == 0x53484457u || (sInterpKind[i] >> 6) == 2) {
                continue;
            }
            for (k2 = 0; k2 < 40; k2+=5) {
                h = (h ^ w[k2]) * 16777619u;
            }
            for (j = sInterpBucket2[h * 2654435761u >> 20]; j != 0xFFFF; j = sInterpChain2[j]) {
                if (sInterpPrevKind[j] == sInterpKind[i] && sInterpPrevBlkView[j] == sInterpView && memcmp(sInterpPrev[j].boneA, c->boneA, 40 * sizeof(float)) == 0) {
                    best = j;
                    break;
                }
            }
            if (best < 0) {
                for (k2 = 0; k2 < 40; k2++) {
                    mag += fabsf(cf[k2]);
                }
                for (j2=kindHead[sInterpKind[i]&255]; j2!=0xffff; j2=kindNext[j2]) {
                    const float *pf = (const float *)&sInterpPrev[j2];
                    float dist = 0.0f;
                    if (sInterpUsed[j2] || sInterpPrevKind[j2] != sInterpKind[i] || sInterpPrevBlkView[j2] != sInterpView) {
                        continue;
                    }
                    for (k2 = 0; k2 < 40 && dist <= mag * 0.05f && (best<0||dist<bestDist); k2++) {
                        dist += fabsf(pf[k2] - cf[k2]);
                    }
                    if (dist <= mag * 0.05f && (best < 0 || dist < bestDist)) {
                        best = (int)j2;
                        bestDist = dist;
                    }
                }
            }
            if (first && best < 0 && i < 14 && jumps != NULL && (int)gGsFrame == atoi(jumps)) {
                float nd = 1e30f; int nj = -1, same = 0;
                for (j2=kindHead[sInterpKind[i]&255]; j2!=0xffff; j2=kindNext[j2]) {
                    const float *pf = (const float *)&sInterpPrev[j2]; float dist = 0.0f;
                    if (sInterpPrevKind[j2] != sInterpKind[i]) { continue; }
                    same++;
                    for (k2 = 0; k2 < 40; k2++) { dist += fabsf(pf[k2] - cf[k2]); }
                    if (dist < nd) { nd = dist; nj = (int)j2; }
                }
                fprintf(stderr, "no partner for block %u: kind %u, %d of that kind before, nearest %d at distance %.3f (size %.3f), used %d; bone row3 %.2f %.2f %.2f; before %.2f %.2f %.2f\n", i, sInterpKind[i], same, nj, nd, mag,
                        nj >= 0 ? sInterpUsed[nj] : -1, c->boneA[12], c->boneA[13], c->boneA[14], nj >= 0 ? sInterpPrev[nj].boneA[12] : 0.0f, nj >= 0 ? sInterpPrev[nj].boneA[13] : 0.0f, nj >= 0 ? sInterpPrev[nj].boneA[14] : 0.0f);
            }
            if (best >= 0) {
                sInterpUsed[best] = 1;
                sInterpPair[i] = (int16_t)best;
            }
        }
    }
    /* 2. The camera's change. For an object standing still, screen matrix = camera * model, so (previous screen) =
       D * (this screen) with one D for all of them: D = previous * inverse(this) of any still object (a pair whose
       bones did not change). Taken from one such pair and accepted when another agrees; a few are tried. */
    {
        int tries = 0;
        uint32_t a, b;

        for (a = 0; a < gsVuUniCount && !agreed && tries < 8; a++) {
        if (sInterpBlkView[a] != sInterpView) { continue; } /* (one view at a time) */
            const Vu0Uniform *c = &gsVuUni[a], *q;
            if (sInterpPair[a] < 0) {
                continue;
            }
            q = &sInterpPrev[sInterpPair[a]];
            if (memcmp(c->boneA, q->boneA, 40 * sizeof(float)) != 0 || !interp_inverse(c->screen, inv)) {
                continue;
            }
            interp_mul(q->screen, inv, D);
            tries++;
            for (b = a + 1; b < gsVuUniCount; b++) {
        if (sInterpBlkView[b] != sInterpView) { continue; } /* (one view at a time) */
                const Vu0Uniform *c2 = &gsVuUni[b], *q2;
                float err = 0.0f, mag = 0.0f;
                int k;
                if (sInterpPair[b] < 0) {
                    continue;
                }
                q2 = &sInterpPrev[sInterpPair[b]];
                if (memcmp(c2->boneA, q2->boneA, 40 * sizeof(float)) != 0) {
                    continue;
                }
                interp_mul(D, c2->screen, chk);
                for (k = 0; k < 16; k++) {
                    err += fabsf(chk[k] - q2->screen[k]);
                    mag += fabsf(q2->screen[k]);
                }
                if (err <= mag * 0.002f) {
                    agreed = 1;
                    {
                        /* The same once more in double precision, and that is the one used. A screen matrix is badly
                           conditioned (a projection), and its inverse in single precision is good to a part in a
                           thousand at best: enough to tell that two pieces share a camera, not enough to draw with.
                           (Scenery placed with it had corners near the eye on the wrong side of it: sheets over the
                           whole screen, a grey veil.) */
                        double sc[16], sp[16], si[16], dd[16];
                        int k3;
                        for (k3 = 0; k3 < 16; k3++) {
                            sc[k3] = c->screen[k3];
                            sp[k3] = q->screen[k3];
                        }
                        memcpy(sInterpSceneWas, sp, sizeof(sp));
                        sInterpHaveCam = interp_camera_centre(sc, sInterpCamNow) && interp_camera_centre(sp, sInterpCamWas);
                        if (interp_inverse_d(sc, si)) {
                            interp_mul_d(sp, si, dd);
                            for (k3 = 0; k3 < 16; k3++) {
                                sInterpDd[k3] = dd[k3];
                                D[k3] = (float)dd[k3];
                            }
                        } else {
                            for (k3 = 0; k3 < 16; k3++) {
                                sInterpDd[k3] = D[k3];
                            }
                        }
                    }
                    memcpy(sInterpD, D, sizeof(D));
                    sInterpOffX = c->misc[0];
                    sInterpOffY = c->misc[1];
                    sInterpZMax = c->misc[2];
                }
                break; /* (one witness per candidate) */
            }
        }
        sInterpHaveD = agreed && sInterpZMax > 0.0f;
        sInterpRoots = 0;
        if (agreed) {
            sInterpRoots = interp_sqrt_d(sInterpDd, sInterpRoot[0]) && interp_sqrt_d(sInterpRoot[0], sInterpRoot[1]) && interp_sqrt_d(sInterpRoot[1], sInterpRoot[2]);
        }
    }
    /* 2b. Scenery that goes with the camera. The far backdrop is drawn with the scenery's own screen matrix, but its
       vertices are made anew in every picture, around where the camera stands: it has no partner by its vertices,
       and the camera's change, which is right for what stands still, moves it out from around the camera (the
       camera looked at it from outside: a dark sheet over the whole picture, seen whenever it was "placed by the
       camera"). It is known by this: the previous picture has a block of the same kind whose first vertex is this
       one's, less the way the camera went. */
    memset(sInterpFollow, 0, gsVuUniCount);
    if (agreed && sInterpHaveCam) {
        float d[3], dl;
        d[0] = (float)(sInterpCamNow[0] - sInterpCamWas[0]);
        d[1] = (float)(sInterpCamNow[1] - sInterpCamWas[1]);
        d[2] = (float)(sInterpCamNow[2] - sInterpCamWas[2]);
        dl = fabsf(d[0]) + fabsf(d[1]) + fabsf(d[2]);
        for (i = 0; i < gsVuUniCount && dl > 1e-4f; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
            uint32_t j2;
            const float *r = sInterpRep[i];
            if (sInterpPair[i] >= 0 || sInterpSig[i] == 0 || (sInterpKind[i] >> 6) != 2) {
                continue;
            }
            if (i < 30 && jumps != NULL && (int)gGsFrame == atoi(jumps)) {
                float be = 1e30f; int bj = -1, cand = 0;
                for (j2=kindHead[sInterpKind[i]&255]; j2!=0xffff; j2=kindNext[j2]) {
                    const float *q = sInterpPrevRep[j2]; float e;
                    if (sInterpPrevKind[j2] != sInterpKind[i]) { continue; }
                    cand += !sInterpUsed[j2];
                    e = fabsf(r[0] - q[0] - d[0]) + fabsf(r[1] - q[1] - d[1]) + fabsf(r[2] - q[2] - d[2]);
                    if (e < be) { be = e; bj = (int)j2; }
                }
                fprintf(stderr, "follow? block %u first vertex %.3f %.3f %.3f; camera went %.4f %.4f %.4f; %d free blocks of the kind before; nearest (any) %d off by %.4f, its vertex %.3f %.3f %.3f, used %d\n", i, r[0], r[1], r[2], d[0], d[1], d[2], cand, bj, be,
                        bj >= 0 ? sInterpPrevRep[bj][0] : 0.0f, bj >= 0 ? sInterpPrevRep[bj][1] : 0.0f, bj >= 0 ? sInterpPrevRep[bj][2] : 0.0f, bj >= 0 ? sInterpUsed[bj] : -1);
            }
            for (j2=kindHead[sInterpKind[i]&255]; j2!=0xffff; j2=kindNext[j2]) {
                const float *q = sInterpPrevRep[j2];
                float e;
                if (sInterpUsed[j2] || sInterpPrevKind[j2] != sInterpKind[i] || sInterpPrevBlkView[j2] != sInterpView) {
                    continue;
                }
                e = fabsf(r[0] - q[0] - d[0]) + fabsf(r[1] - q[1] - d[1]) + fabsf(r[2] - q[2] - d[2]);
                if (e < 0.02f * dl + 1e-3f * (fabsf(r[0]) + fabsf(r[1]) + fabsf(r[2])) && e < 0.5f * dl) {
                    sInterpFollow[i] = 1;
                    break;
                }
            }
        }
    }
    /* 3. What moved too far to be the same thing a tick later. With the camera's change known, "far" is measured
       after taking the camera out: where the block's pivot would have been if only the camera had moved, against
       where its partner really was. (Measured on the screen as it is, a fast turn of the camera made everything
       "jump": nothing was blended while spinning, which showed as hitches and as things out of step.) A camera that
       itself moved the scenery by most of the screen is a cut: no in-between pictures for this tick. */
    {
        uint32_t still = 0, far = 0, nmove = 0, movN = 0, movBig = 0;
        static float move[256];
        float cam = 0.0f;

        /* how far the camera alone moved the scenery on the screen, typically: the middle of what the still blocks
           in view moved */
        for (i = 0; agreed && i < gsVuUniCount && nmove < 256; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
            const Vu0Uniform *c = &gsVuUni[i], *q;
            float sc[4], sp[4];
            if (sInterpPair[i] < 0) {
                continue;
            }
            q = &sInterpPrev[sInterpPair[i]];
            if (memcmp(c->boneA, q->boneA, 40 * sizeof(float)) != 0) {
                continue;
            }
            interp_clip_pos(c, sInterpRep[i], sc);
            interp_clip_pos(q, sInterpRep[i], sp);
            if (sc[3] > 1.0f && sp[3] > 1.0f && fabsf(sc[0] / sc[3]) < 4096.0f && fabsf(sc[1] / sc[3]) < 4096.0f) {
                float dx = fabsf(sc[0] / sc[3] - sp[0] / sp[3]), dy = fabsf(sc[1] / sc[3] - sp[1] / sp[3]);
                move[nmove++] = dx > dy ? dx : dy;
            }
        }
        /* The same from the scenery's own vertices: a few hundred of them, those in view now, and where the camera's
           change says they were. (The first vertex of each piece, as above, is seldom in view: with nothing to go
           by, the fighters were asked whether a tick is a cut, and one that dashed past the camera said yes.) */
        if (agreed) {
            uint32_t n2, total = 0, stepV;
            for (n2 = 0; n2 < gsDrawCount; n2++) {
                total += gsDraws[n2].vu == 2 && gsDraws[n2].uniform >= 0 && (uint32_t)gsDraws[n2].uniform < gsVuUniCount && sInterpBlkView[gsDraws[n2].uniform] == sInterpView ? gsDraws[n2].count : 0;
            }
            stepV = total / 400 ? total / 400 : 1;
            nmove = 0;
            for (n2 = 0; n2 < gsDrawCount; n2++) {
                const GsDraw *d = &gsDraws[n2];
                const Vu0Uniform *c;
                uint32_t k2;
                if (d->vu != 2 || d->uniform < 0 || (uint32_t)d->uniform >= gsVuUniCount || sInterpBlkView[d->uniform] != sInterpView) {
                    continue;
                }
                c = &gsVuUni[d->uniform];
                for (k2 = (n2 * 7) % stepV; k2 < d->count; k2 += stepV) {
                    const float *v = &gsVuVerts[gsVuIdx[d->first + k2] * 12];
                    float sc[4], sp[4], x, y;
                    int k3;
                    for (k3 = 0; k3 < 4; k3++) {
                        sc[k3] = c->screen[k3] * v[0] + c->screen[4 + k3] * v[1] + c->screen[8 + k3] * v[2] + c->screen[12 + k3];
                    }
                    if (!(sc[3] > 1.0f)) {
                        continue;
                    }
                    x = sc[0] / sc[3] - c->misc[0];
                    y = sc[1] / sc[3] - c->misc[1];
                    if (x < 0.0f || x > 640.0f || y < 0.0f || y > 448.0f) {
                        continue;
                    }
                    for (k3 = 0; k3 < 4; k3++) {
                        sp[k3] = D[k3] * sc[0] + D[4 + k3] * sc[1] + D[8 + k3] * sc[2] + D[12 + k3] * sc[3];
                    }
                    still++;
                    if (!(sp[3] > 1.0f)) {
                        far++;
                    } else {
                        float dx = fabsf(sc[0] / sc[3] - sp[0] / sp[3]), dy = fabsf(sc[1] / sc[3] - sp[1] / sp[3]);
                        far += dx > INTERP_CUT || dy > INTERP_CUT;
                        if (nmove < 256) {
                            move[nmove++] = dx > dy ? dx : dy;
                        }
                    }
                }
            }
        }
        if (nmove != 0) {
            uint32_t a2, b2;
            for (a2 = 1; a2 < nmove; a2++) { /* (insertion sort: at most 256) */
                float v = move[a2];
                for (b2 = a2; b2 > 0 && move[b2 - 1] > v; b2--) { move[b2] = move[b2 - 1]; }
                move[b2] = v;
            }
            cam = move[nmove / 2];
        }
        sInterpCamMove = cam;

        for (i = 0; i < gsVuUniCount; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
            const Vu0Uniform *c = &gsVuUni[i], *q;
            float sc[4], sp[4], pr[4];
            int k, bad = 0;

            if (sInterpPair[i] < 0) {
                continue;
            }
            q = &sInterpPrev[sInterpPair[i]];
            interp_clip_pos(c, sInterpRep[i], sc);
            interp_clip_pos(q, sInterpRep[i], sp);
            /* (The camera's change D cannot be applied to a fighter's position: the fighters are drawn through
               another projection than the scenery, and D is in the scenery's. Tried: it put them far away.) What
               moves on its own is judged on the screen as it is, with room for what the camera does to the picture:
               a fighter the camera swings past moves as far as the scenery behind it. */
            memcpy(pr, sc, sizeof(pr));
            (void)k;
            if (memcmp(c->boneA, q->boneA, 40 * sizeof(float)) == 0) {
                /* It stands where it stood: it did not jump, whatever the numbers say (the origin of a piece of
                   scenery can be anywhere, also beside or behind the eye, where a position on the screen is a
                   quotient of two small numbers). Those in view now tell how far the camera moved the scenery: one
                   that was behind the eye a tick ago, or most of a screen away, speaks for a cut. */

            } else if (sInterpSig[i] != 0x53484457u && c->misc[3] <= 1.0f && sc[3] > 1.0f) {
                /* a part of a fighter: did it go far, or to quite another distance? */
                movN++;
                movBig += !(sp[3] > 1.0f) || fabsf(sc[0] / sc[3] - sp[0] / sp[3]) > 160.0f || fabsf(sc[1] / sc[3] - sp[1] / sp[3]) > 120.0f || sc[3] > sp[3] * 1.7f || sp[3] > sc[3] * 1.7f;
            }
            if (memcmp(c->boneA, q->boneA, 40 * sizeof(float)) == 0) {
            } else if (sp[3] > 1.0f && pr[3] > 1.0f && sc[3] > 1.0f && sInterpSig[i] != 0x53484457u) {
                /* (a point behind the eye in either picture is not judged: what is there is not seen) */
                /* Most of the screen in one tick. (It was a third of it: a fighter close to the camera that dashes
                   off moves further than that, was taken for a jump with all its parts, and, being half of all
                   blocks, made the whole tick go without in-between pictures: a hitch of everything at each such
                   moment. A short teleport is now blended, as one picture half way.) */
                bad = fabsf(sp[0] / sp[3] - pr[0] / pr[3]) > 350.0f + 1.5f * cam || fabsf(sp[1] / sp[3] - pr[1] / pr[3]) > 300.0f + 1.5f * cam;
            }
            if (bad && first && jumps != NULL && (int)gGsFrame == atoi(jumps)) {
                fprintf(stderr, "jump block %u layer %.0f now %.0f,%.0f w %.1f; was %.0f,%.0f w %.1f; by the camera alone %.0f,%.0f w %.1f; pivot %.1f %.1f %.1f point %.1f %.1f %.1f\n", i, c->misc[3],
                        sc[0] / sc[3], sc[1] / sc[3], sc[3], sp[0] / sp[3], sp[1] / sp[3], sp[3], pr[0] / pr[3], pr[1] / pr[3], pr[3], c->pivotA[0], c->pivotA[1], c->pivotA[2],
                        sInterpRep[i][0], sInterpRep[i][1], sInterpRep[i][2]);
            }
            if (bad) {
                sInterpPair[i] = -1;
                jumped++;
            }
        }
        /* A cut: the scenery in view says so; where there is none to ask (a transformation's or an ultimate's own
           scenes before a backdrop), the fighters do. (With scenery in view the fighters are not asked: one that
           dashes past the camera goes far and to another distance in one tick, and that is no cut.) */
        if (getenv("BT3_INTERP_CUTLOG") != NULL) {
            fprintf(stderr, "cut? frame %u: agreed %d, still in view %u, far %u, camera move %.0f; fighter parts %u, big %u; blocks %u, paired %u\n", gGsFrame, agreed, still, far, cam, movN, movBig, gsVuUniCount,
                    (unsigned)0);
        }
        /* (also: the scenery as a whole went by more than a third of the screen, which no turn of the camera does
           in a thirtieth of a second, the pieces in view or not; and nearly every part of the fighters went far
           while the scenery is no witness or moved a good deal too: the shots of a transformation or an ultimate
           with a little scenery in a corner) */
        if ((still >= 8 ? far * 2 > still || cam > 250.0f : movN >= 6 && movBig * 2 > movN) ||
            (movN >= 6 && movBig * 10 >= movN * 9 && cam > 120.0f)) {
            gInterpCuts++;
            sInterpWasCut = 1;
            return 0;
        }
    }
    /* Do the bones of what moves hold places as seen from the camera (the fighters' do: their screen matrix is the
       same in every picture, the camera is in their bones)? Then a place half way is taken around the camera. */
    bonesInView = 0;
    {
        uint32_t same = 0, other = 0;
        for (i = 0; agreed && i < gsVuUniCount; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
            const Vu0Uniform *c = &gsVuUni[i], *q;
            if (sInterpPair[i] < 0 || sInterpSig[i] == 0x53484457u || c->misc[3] > 1.0f) {
                continue;
            }
            q = &sInterpPrev[sInterpPair[i]];
            if (memcmp(c->boneA, q->boneA, 16 * sizeof(float)) != 0) {
                if (memcmp(c->screen, q->screen, 64) == 0) { same++; } else { other++; }
            }
        }
        bonesInView = same > 8 && same > other * 4 && sInterpCamMove > 0.5f;
    }
    /* The screen matrices the standing scenery is drawn with (a stage uses one or a few for all its pieces): what
       the camera's change may be applied to. */
    nscreens = 0;
    for (i = 0; agreed && i < gsVuUniCount && nscreens < 16; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
        const Vu0Uniform *c = &gsVuUni[i];
        uint32_t k2;
        if (sInterpPair[i] < 0 || memcmp(c->boneA, sInterpPrev[sInterpPair[i]].boneA, 40 * sizeof(float)) != 0) {
            continue;
        }
        for (k2 = 0; k2 < nscreens && memcmp(screens[k2], c->screen, 64) != 0; k2++) {
        }
        if (k2 == nscreens) {
            screens[nscreens++] = c->screen;
        }
    }
    /* 3b. Does the camera go THROUGH the scenery between the two pictures? Its two places are both good, but the
       straight way between them need not be: over a rise of the ground, or past the corner of a rock, the camera of
       an in-between picture stands inside the ground and looks at it from below, a dark sheet over the whole picture
       (seen in a low fly-by: the pictures a quarter and nine tenths of the way were right, those between were not).
       So: if the way from the previous place to this one crosses a triangle of the scenery, the tick gets no
       in-between pictures. */
    if (agreed && sInterpHaveCam && getenv("BT3_INTERP_THROUGH") == NULL) {
        float a0[3], d0[3], lo3[3], hi3[3], len;
        uint32_t n2;
        int k3, hit = 0;

        for (k3 = 0; k3 < 3; k3++) {
            a0[k3] = (float)sInterpCamWas[k3];
            d0[k3] = (float)(sInterpCamNow[k3] - sInterpCamWas[k3]);
            lo3[k3] = (a0[k3] < a0[k3] + d0[k3] ? a0[k3] : a0[k3] + d0[k3]) - 0.01f;
            hi3[k3] = (a0[k3] > a0[k3] + d0[k3] ? a0[k3] : a0[k3] + d0[k3]) + 0.01f;
        }
        len = fabsf(d0[0]) + fabsf(d0[1]) + fabsf(d0[2]);
        for (n2 = 0; len > 0.05f && n2 < gsDrawCount && !hit; n2++) {
            const GsDraw *d = &gsDraws[n2];
            uint32_t k2, tri;
            if (d->vu != 2 || d->uniform < 0 || (uint32_t)d->uniform >= gsVuUniCount || sInterpBlkView[d->uniform] != sInterpView) {
                continue;
            }
            for (k2 = 0; k2 < nscreens && memcmp(screens[k2], gsVuUni[d->uniform].screen, 64) != 0; k2++) {
            }
            if (k2 == nscreens) {
                continue;
            }
            for (tri = 0; tri + 3 <= d->count && !hit; tri += 3) {
                const float *v0 = &gsVuVerts[gsVuIdx[d->first + tri] * 12], *v1 = &gsVuVerts[gsVuIdx[d->first + tri + 1] * 12],
                            *v2 = &gsVuVerts[gsVuIdx[d->first + tri + 2] * 12];
                float e1[3], e2[3], pv[3], tv[3], qv[3], det, u, v, tt;
                int out = 0;
                for (k3 = 0; k3 < 3 && !out; k3++) { /* the triangle's box against the way's box */
                    out = (v0[k3] < lo3[k3] && v1[k3] < lo3[k3] && v2[k3] < lo3[k3]) || (v0[k3] > hi3[k3] && v1[k3] > hi3[k3] && v2[k3] > hi3[k3]);
                }
                if (out) {
                    continue;
                }
                for (k3 = 0; k3 < 3; k3++) {
                    e1[k3] = v1[k3] - v0[k3];
                    e2[k3] = v2[k3] - v0[k3];
                    tv[k3] = a0[k3] - v0[k3];
                }
                pv[0] = d0[1] * e2[2] - d0[2] * e2[1];
                pv[1] = d0[2] * e2[0] - d0[0] * e2[2];
                pv[2] = d0[0] * e2[1] - d0[1] * e2[0];
                det = e1[0] * pv[0] + e1[1] * pv[1] + e1[2] * pv[2];
                if (fabsf(det) < 1e-12f) {
                    continue;
                }
                u = (tv[0] * pv[0] + tv[1] * pv[1] + tv[2] * pv[2]) / det;
                if (u < 0.0f || u > 1.0f) {
                    continue;
                }
                qv[0] = tv[1] * e1[2] - tv[2] * e1[1];
                qv[1] = tv[2] * e1[0] - tv[0] * e1[2];
                qv[2] = tv[0] * e1[1] - tv[1] * e1[0];
                v = (d0[0] * qv[0] + d0[1] * qv[1] + d0[2] * qv[2]) / det;
                if (v < 0.0f || u + v > 1.0f) {
                    continue;
                }
                tt = (e2[0] * qv[0] + e2[1] * qv[1] + e2[2] * qv[2]) / det;
                hit = tt > 0.0f && tt < 1.0f;
            }
        }
        if (hit) {
            gInterpThrough++;
            sInterpWasCut = 1;
            return 0;
        }
    }
    /* 4. The blend. */
blend:
    sInterpHaveDt = 0;
    if (agreed && sInterpRoots && getenv("BT3_INTERP_LINEAR") == NULL) {
        /* the camera's change over the rest of the tick, 1 - t of it, from its halves, quarters and eighths */
        float left = (1.0f - t) * 8.0f;
        int m = (int)(left + 0.5f), bit;
        if (m >= 1 && m <= 7 && fabsf(left - (float)m) < 0.01f) {
            double acc[16], tmp[16];
            int k, have = 0;
            for (bit = 0; bit < 3; bit++) {
                if (m & (4 >> bit)) {
                    if (!have) {
                        memcpy(acc, sInterpRoot[bit], sizeof(acc));
                        have = 1;
                    } else {
                        interp_mul_d(acc, sInterpRoot[bit], tmp);
                        memcpy(acc, tmp, sizeof(acc));
                    }
                }
            }
            for (k = 0; k < 16; k++) {
                sInterpDt[k] = (float)acc[k];
                sInterpDtD[k] = acc[k];
            }
            sInterpHaveDt = 1;
        }
    }
    for (i = 0; i < gsVuUniCount; i++) {
        if (sInterpBlkView[i] != sInterpView) { continue; } /* (one view at a time) */
        const Vu0Uniform *c = &gsVuUni[i];
        Vu0Uniform *o = &sInterpBlend[i];
        int k, scenery = 0, part = 0;

        if (agreed) {
            uint32_t k2;
            for (k2 = 0; k2 < nscreens && memcmp(screens[k2], c->screen, 64) != 0; k2++) {
            }
            scenery = k2 < nscreens;
        }

        if (first && i >= 10 && i <= 42 && jumps != NULL && (int)gGsFrame == atoi(jumps)) {
            const Vu0Uniform *q = sInterpPair[i] >= 0 ? &sInterpPrev[sInterpPair[i]] : NULL;
            float sc[4], sp[4] = {0, 0, 0, 0};
            uint32_t n2, tris = 0; int pipe = -1, target = -1;
            for (n2 = 0; n2 < gsDrawCount; n2++) {
                if (gsDraws[n2].vu != 0 && (uint32_t)gsDraws[n2].uniform == i) { tris += gsDraws[n2].count / 3; pipe = gsDraws[n2].pipeline; target = gsDraws[n2].target; }
            }
            interp_clip_pos(c, sInterpRep[i], sc);
            if (q != NULL) { interp_clip_pos(q, sInterpRep[i], sp); }
            for (n2 = 0; n2 < gsDrawCount; n2++) {
                if (gsDraws[n2].vu != 0 && (uint32_t)gsDraws[n2].uniform == i) {
                    const float *v0 = &gsVuVerts[gsVuIdx[gsDraws[n2].first] * 12], *v1 = &gsVuVerts[gsVuIdx[gsDraws[n2].first + gsDraws[n2].count - 1] * 12];
                    fprintf(stderr, "  block %u draw %u: %u indices, tex %lx target-tex %d sampler %d mode %d %d %d %d misc %.1f %.1f %.1f %.1f blendc %.2f | v0 %.2f %.2f %.2f %.3f col %.0f %.0f %.0f %.0f | vlast %.2f %.2f %.2f %.3f\n", i, n2, gsDraws[n2].count,
                            (unsigned long)gsDraws[n2].tex, gsDraws[n2].tex_is_target, gsDraws[n2].sampler, gsDraws[n2].mode[0], gsDraws[n2].mode[1], gsDraws[n2].mode[2], gsDraws[n2].mode[3],
                            gsDraws[n2].misc[0], gsDraws[n2].misc[1], gsDraws[n2].misc[2], gsDraws[n2].misc[3], gsDraws[n2].blendc, v0[0], v0[1], v0[2], v0[3], v0[4], v0[5], v0[6], v0[7], v1[0], v1[1], v1[2], v1[3]);
                    break;
                }
            }
            fprintf(stderr, "block %u kind %u sig %08x pair %d scenery %d tris %u pipe %d target %d | now %.0f,%.0f w %.2f | was %.0f,%.0f w %.2f | colour %.0f %.0f %.0f %.0f\n", i, sInterpKind[i], sInterpSig[i], sInterpPair[i], scenery, tris, pipe, target,
                    sc[0] / sc[3], sc[1] / sc[3], sc[3], q ? sp[0] / sp[3] : 0.0f, q ? sp[1] / sp[3] : 0.0f, sp[3], c->color0[0], c->color0[1], c->color0[2], c->color0[3]);
        }
        if (one != NULL) { /* testing: leave the blocks from..to as picture n has them */
            int lo2 = 0, hi2 = -1;
            sscanf(one, "%d-%d", &lo2, &hi2);
            if ((int)i >= lo2 && (int)i <= hi2 && getenv("BT3_INTERP_PART") == NULL) {
                continue;
            }
            part = (int)i >= lo2 && (int)i <= hi2 ? atoi(getenv("BT3_INTERP_PART")) : 0;
        }
        if (skipKind != NULL) { /* testing: leave a kind of block as picture n has it */
            int what = atoi(skipKind);
            if ((what == 1 && sInterpSig[i] == 0x53484457u) || (what == 2 && c->misc[3] == 2.0f) || (what == 3 && c->misc[3] <= 1.0f && sInterpSig[i] != 0x53484457u) ||
                (what == 4 && c->misc[3] >= 3.0f)) {
                continue;
            }
            if ((what == 5 || what == 6) && sInterpPair[i] >= 0 && c->misc[3] <= 1.0f && sInterpSig[i] != 0x53484457u &&
                (what == 6) == (memcmp(c->boneA, sInterpPrev[sInterpPair[i]].boneA, 40 * sizeof(float)) == 0)) {
                continue;
            }
            if (what == 7 && sInterpPair[i] < 0) {
                continue;
            }
        }
        if (sInterpFollow[i]) {
            /* with the camera: the scenery's matrix of this in-between picture, and the piece moved to where that
               picture's camera stands */
            double m[16], ct[3], dd3[3], col[4];
            int ok;
            if (sInterpHaveDt) {
                double sc[16];
                for (k = 0; k < 16; k++) { sc[k] = c->screen[k]; }
                interp_mul_d(sInterpDtD, sc, m);
            } else {
                for (k = 0; k < 16; k++) { m[k] = sInterpSceneWas[k] + ((double)c->screen[k] - sInterpSceneWas[k]) * t; }
            }
            ok = interp_camera_centre(m, ct);
            if (ok) {
                dd3[0] = ct[0] - sInterpCamNow[0];
                dd3[1] = ct[1] - sInterpCamNow[1];
                dd3[2] = ct[2] - sInterpCamNow[2];
                for (k = 0; k < 4; k++) {
                    col[k] = m[k] * dd3[0] + m[4 + k] * dd3[1] + m[8 + k] * dd3[2] + m[12 + k];
                }
                for (k = 0; k < 12; k++) { o->screen[k] = (float)m[k]; }
                for (k = 0; k < 4; k++) { o->screen[12 + k] = (float)col[k]; }
                gInterpFollowed++;
            }
            continue;
        }
        if (sInterpPair[i] >= 0) {
            const Vu0Uniform *q = &sInterpPrev[sInterpPair[i]];
            const float *pf = (const float *)q, *cf = (const float *)c;
            float *of = (float *)o;
            /* boneA, boneB, pivotA, pivotB, screen: the first 56 floats; colours and misc stay picture n's. The four
               after them are a fighter's light direction, which turns with it, and for the scenery's program
               something else: how bright the piece is drawn. A piece of scenery paired with another one that stands
               like it (the second chance above) got the average of two brightnesses: the grey veil over a whole
               in-between picture, whenever the pieces on screen changed. */
            int blendEnd=((sInterpKind[i] >> 6) == 1 && c->misc[3] <= 1.0f ? 60 : 56);
            for (k = 0; k < blendEnd; k++) {
                of[k] = pf[k] + (cf[k] - pf[k]) * t;
            }
            if (memcmp(c->boneA, q->boneA, 40 * sizeof(float)) == 0) {
                /* it stands as it stood: its bones are this picture's to the last bit (pieces of scenery laid over
                   each other must come out at exactly the same depth) */
                memcpy(o->boneA, c->boneA, 40 * sizeof(float));
            } else if (sInterpSig[i] != 0x53484457u && (c->misc[3] <= 1.0f || c->misc[3] == 5.0f)) { /* (a model's two bones: not the shadow's and other programs' use of these slots) */
                /* Layer 5 is the reflection of a shiny model (program 1's second texture), drawn over the same
                   triangles as its layer 0. With the plain average of the matrices above, its triangles were a
                   little smaller and elsewhere than the layer's under it, in the in-between pictures only: the
                   two fought for the depth and the shine came and went with every picture (Perfect Cell's black
                   parts; seen by the user, reproduced from a recording). Both go the same way now. */
                int around = bonesInView && !scenery && memcmp(c->screen, q->screen, 64) == 0;
                interp_bone(q->boneA, c->boneA, t, around, o->boneA);
                interp_bone(q->boneB, c->boneB, t, around, o->boneB);
            }
            if (scenery && sInterpHaveDt) {
                interp_camera_screen(c->screen, o->screen); /* the camera part of the way, not the matrices' average */
            }
            paired++;
        } else if (agreed && sInterpSig[i] != 0) {
            /* No partner (a piece of scenery that came into view, a mesh whose strips changed, something that
               jumped): it would stand ahead of its blended neighbours, a seam. What moved for it is at least the
               camera. Only for what is drawn with the scenery's own screen matrix: the camera's change is in that
               projection, and a block in another one (a fighter's, an effect's) comes out anywhere. (Seen: a grey
               veil over a whole in-between picture as a fighter flew past the camera.) */
            if (!scenery) {
                continue;
            }
            if (first && jumps != NULL && (int)gGsFrame == atoi(jumps)) {
                uint32_t n2, tris = 0, draws = 0;
                int vu = 0, pipe = 0;
                for (n2 = 0; n2 < gsDrawCount; n2++) {
                    if (gsDraws[n2].vu != 0 && (uint32_t)gsDraws[n2].uniform == i) { tris += gsDraws[n2].count / 3; draws++; vu = gsDraws[n2].vu; pipe = gsDraws[n2].pipeline; }
                }
                fprintf(stderr, "camera-placed block %u: program kind %d, layer %.0f, %u draws, %u triangles, pipeline %d, colour %.0f %.0f %.0f %.0f, bone moves %d\n", i, vu, c->misc[3], draws, tris, pipe,
                        c->color0[0], c->color0[1], c->color0[2], c->color0[3], c->boneA[12] != 0.0f || c->boneA[13] != 0.0f);
            }
            if (one != NULL && (int)i == atoi(one)) {
                continue;
            }
            if (sInterpHaveDt) {
                interp_camera_screen(c->screen, o->screen);
            } else {
                interp_mul(D, c->screen, chk);
                for (k = 0; k < 16; k++) {
                    o->screen[k] = chk[k] + (c->screen[k] - chk[k]) * t;
                }
            }
            gInterpCamera++;
        }
        if (part == 1) { /* testing: only the screen matrix of these blocks is blended */
            memcpy(o->boneA, c->boneA, 40 * sizeof(float));
            memcpy(o->light, c->light, 16);
        } else if (part == 2) { /* only bones and pivots */
            memcpy(o->screen, c->screen, 64);
            memcpy(o->light, c->light, 16);
        } else if (part == 3) { /* only the four after the screen matrix */
            memcpy(o->boneA, c->boneA, 40 * sizeof(float));
            memcpy(o->screen, c->screen, 64);
        }
    }
    if (first && getenv("BT3_INTERP_FRAMES") != NULL) { /* testing: one line per picture */
        static FILE *fp;
        extern unsigned gPortVBlanks;
        if (fp == NULL) { fp = fopen(getenv("BT3_INTERP_FRAMES"), "w"); }
        if (fp != NULL) {
            fprintf(fp, "%u %u blocks %u paired %u jumped %u previous %u camera %d\n", gPortVBlanks, gGsFrame, gsVuUniCount, paired, jumped, sInterpPrevCount, agreed * 100 + (int)nscreens);
            { uint32_t f2 = 0, i2; for (i2 = 0; i2 < gsVuUniCount; i2++) { f2 += sInterpFollow[i2]; } fprintf(fp, "  follow %u\n", f2); }
        }
    }
    gInterpPaired += paired;
    gInterpUnpaired += gsVuUniCount - paired;
    /* (Whether the tick is a cut was decided from the still scenery above. Only where there is none, a fighter alone
       before a backdrop, do many jumps mean one.) */
    return paired != 0 && (agreed || jumped * 2 <= paired);
}

/* The views of the picture: split screen has two, each with its own camera, and the rendering of a fighter's shadow
   is one of its own. A view is told by the scissor rectangle its draws are made with. Everything above is done for
   one view at a time (sInterpView), with what it found about that view's camera kept from the tick's first picture
   to its later ones. (Done for the picture as a whole, the second view of a split screen was given the first
   view's camera: none of what depends on the camera worked in it.) */
#define INTERP_MAX_VIEWS 8
typedef struct InterpViewState {
    uint32_t id;
    int ok, cut, scenery;
    float D[16], offX, offY, zMax, Dt[16], camMove;
    double root[3][16], Dd[16], DtD[16], camNow[3], camWas[3], sceneWas[16];
    int haveD, roots, haveDt, haveCam, agreed, bonesInView;
    uint32_t jumped, nscreens;
    const float *screens[16];
} InterpViewState;
static InterpViewState sInterpViews[INTERP_MAX_VIEWS];
static int sInterpViewCount, sInterpViewLoaded = -1;

static void interp_view_save(InterpViewState *v) {
    memcpy(v->D, D, sizeof(D));
    v->offX = sInterpOffX; v->offY = sInterpOffY; v->zMax = sInterpZMax; v->camMove = sInterpCamMove;
    memcpy(v->Dt, sInterpDt, sizeof(v->Dt));
    memcpy(v->root, sInterpRoot, sizeof(v->root));
    memcpy(v->Dd, sInterpDd, sizeof(v->Dd));
    memcpy(v->DtD, sInterpDtD, sizeof(v->DtD));
    memcpy(v->camNow, sInterpCamNow, sizeof(v->camNow));
    memcpy(v->camWas, sInterpCamWas, sizeof(v->camWas));
    memcpy(v->sceneWas, sInterpSceneWas, sizeof(v->sceneWas));
    v->haveD = sInterpHaveD; v->roots = sInterpRoots; v->haveDt = sInterpHaveDt; v->haveCam = sInterpHaveCam;
    v->agreed = agreed; v->bonesInView = bonesInView; v->jumped = jumped; v->nscreens = nscreens;
    memcpy(v->screens, screens, sizeof(v->screens));
}

static void interp_view_load(const InterpViewState *v) {
    memcpy(D, v->D, sizeof(D));
    memcpy(sInterpD, v->D, sizeof(sInterpD));
    sInterpOffX = v->offX; sInterpOffY = v->offY; sInterpZMax = v->zMax; sInterpCamMove = v->camMove;
    memcpy(sInterpDt, v->Dt, sizeof(v->Dt));
    memcpy(sInterpRoot, v->root, sizeof(v->root));
    memcpy(sInterpDd, v->Dd, sizeof(v->Dd));
    memcpy(sInterpDtD, v->DtD, sizeof(v->DtD));
    memcpy(sInterpCamNow, v->camNow, sizeof(v->camNow));
    memcpy(sInterpCamWas, v->camWas, sizeof(v->camWas));
    memcpy(sInterpSceneWas, v->sceneWas, sizeof(v->sceneWas));
    sInterpHaveD = v->haveD; sInterpRoots = v->roots; sInterpHaveDt = v->haveDt; sInterpHaveCam = v->haveCam;
    agreed = v->agreed; bonesInView = v->bonesInView; jumped = v->jumped; nscreens = v->nscreens;
    memcpy(screens, v->screens, sizeof(v->screens));
}

/* For the pieces (interp_build_verts): what is known of the camera of view `id`. 0 = the view has no in-between
   picture this tick (a cut in it): its pieces stay this picture's. */
static int interp_view_select(uint32_t id) {
    int k;

    if (sInterpViewLoaded >= 0 && sInterpViews[sInterpViewLoaded].id == id) {
        return !sInterpViews[sInterpViewLoaded].cut;
    }
    for (k = 0; k < sInterpViewCount; k++) {
        if (sInterpViews[k].id == id) {
            interp_view_load(&sInterpViews[k]);
            sInterpViewLoaded = k;
            return !sInterpViews[k].cut;
        }
    }
    /* a view without any block of a vertex program (the HUD's rectangle): no camera */
    sInterpHaveD = sInterpHaveDt = sInterpRoots = sInterpHaveCam = 0;
    sInterpCamMove = 0.0f;
    sInterpViewLoaded = -1;
    return 1;
}

static int interp_build(float t, int first) {
    uint32_t i;
    int k, okAny = 0, cutAny = 0, okScenery = 0;

    if (gsVuUniCount == 0 || sInterpPrevCount == 0) {
        return 0;
    }
    memcpy(sInterpBlend, gsVuUni, gsVuUniCount * sizeof(Vu0Uniform));
    if (first) {
        sInterpViewCount = 0;
        for (i = 0; i < gsVuUniCount; i++) {
            if (sInterpSig[i] == 0) {
                continue;
            }
            for (k = 0; k < sInterpViewCount && sInterpViews[k].id != sInterpBlkView[i]; k++) {
            }
            if (k == sInterpViewCount) {
                if (sInterpViewCount == INTERP_MAX_VIEWS) {
                    sInterpBlkView[i] = sInterpViews[0].id; /* (more views than there is room for: with the first) */
                    k = 0;
                } else {
                    memset(&sInterpViews[k], 0, sizeof(sInterpViews[k]));
                    sInterpViews[k].id = sInterpBlkView[i];
                    sInterpViewCount++;
                }
            }
            sInterpViews[k].scenery |= (sInterpKind[i] >> 6) == 2;
        }
    }
    for (k = 0; k < sInterpViewCount; k++) {
        InterpViewState *v = &sInterpViews[k];
        sInterpView = v->id;
        if (first) {
            sInterpWasCut = 0;
            sInterpHaveD = sInterpHaveDt = sInterpRoots = sInterpHaveCam = 0;
            sInterpCamMove = 0.0f;
            v->ok = interp_build_view(t, 1);
            v->cut = sInterpWasCut;
            interp_view_save(v);
        } else if (v->ok) {
            interp_view_load(v);
            interp_build_view(t, 0);
            interp_view_save(v);
        }
        okAny |= v->ok;
        cutAny |= v->cut;
        okScenery |= v->ok && v->scenery;
    }
    sInterpViewLoaded = -1;
    /* a cut where no view with scenery goes on: no in-between picture at all (the shots of a transformation) */
    return okAny && !(cutAny && !okScenery);
}

/* ---- the primitives the game transformed itself (effects, beams, dust, the HUD): Vtx in GS pixels ----
 * They have no matrix to blend, so their vertices are: each triangle of this picture is paired with a triangle of
 * the previous picture that is drawn the same way (texture, pipeline, target) and lies nearest, looked for around
 * the same place in the run of such triangles (particles keep their order while others are born and die). A
 * triangle whose nearest partner is far away keeps this picture's position (a beam's tip, a new spark, a cut).
 * 2D art (sprites with whole-texel coordinates: HUD, text) must also show the same piece of its texture, or a
 * changing text would slide from the old letters' places. */
typedef struct InterpPrim {
    uint32_t sig, first; /* first: index of its first vertex */
    uint32_t kind;       /* sig without the number of triangles: how it is drawn */
    uint32_t base;       /* kind without the texture (interp_kinds_follow) */
    uint32_t view;       /* the view it is drawn in (INTERP_SCISSOR_ID) */
    uint8_t flat2d, tris; /* tris: how many triangles the piece has (a quad: 2) */
} InterpPrim;
#define INTERP_PIECE_MAX 16 /* triangles of one piece (a longer strip is cut into several) */
#define INTERP_MAX_PRIMS (MAX_VERTS / 3)
#define INTERP_WINDOW 48      /* triangles before and after the same place in the run */
#define INTERP_FAR 90.0f      /* GS pixels a vertex may move in a tick and still be blended */
#define INTERP_FAR_2D 5.0f    /* the same for 2D art (HUD, text) */
static Vtx *sInterpPrevVerts, *sInterpBlendVerts;
static InterpPrim *sInterpPrevPrims, *sInterpPrims;
static uint32_t sInterpPrevPrimCount, sInterpPrimCount, sInterpPrevVertCount;
static uint8_t *sInterpPrimUsed;
static unsigned gInterpTris, gInterpTrisBlended, gInterpTrisCamera;

/* Where a vertex the game transformed itself was one picture earlier if the thing it belongs to stood still: back to
   clip space (its q is 1 / w), through the camera's change, and to pixels again. 0 = it cannot be said. */
static int interp_reproject_with(const float *D, const Vtx *v, float *x, float *y, float *z) {
    float w, c[4], p[4], zs, zadd;
    int i;

    if (!(v->q > 1e-20f) || !(v->q < 1e20f)) {
        return 0;
    }
    /* The depth the game gave the corner: what put() stored is that plus a half and the lead (GS_Z_LEAD). Taken as
       it is, a far corner (depth about 1000 of 16 million, where one step is a long way) was put back in the world
       well in front of where it is, and the camera's sideways movement then moved it too far: a distant waterfall
       jumped sideways in every in-between picture (found by the user). */
    zadd = depth_frac() ? 0.0f : 0.5f;
    zs = v->z * sInterpZMax - zadd;
    if (getenv("BT3_INTERP_ZRAW") != NULL) { /* (testing: the stored depth as it is, the fault this corrects) */
        zs += zadd;
        zadd = 0.0f;
    } else if (!depth_frac() && zs < sInterpZMax - (float)GS_Z_LEAD) {
        zs -= (float)GS_Z_LEAD;
        zadd += (float)GS_Z_LEAD;
    }
    w = 1.0f / v->q;
    c[0] = (v->x + sInterpOffX) * w;
    c[1] = (v->y + sInterpOffY) * w;
    c[2] = zs * w;
    c[3] = w;
    for (i = 0; i < 4; i++) {
        p[i] = D[i] * c[0] + D[4 + i] * c[1] + D[8 + i] * c[2] + D[12 + i] * c[3];
    }
    if (!(p[3] > w * 0.05f)) { /* behind the eye then, or nearly */
        return 0;
    }
    *x = p[0] / p[3] - sInterpOffX;
    *y = p[1] / p[3] - sInterpOffY;
    *z = (p[2] / p[3] + zadd) / sInterpZMax; /* (stored the way put() stores it) */
    return 1;
}

static int interp_reproject(const Vtx *v, float *x, float *y, float *z) {
    return interp_reproject_with(sInterpD, v, x, y, z);
}

static int sInterpTrust; /* the piece is of a kind known to stand still in the world: no further questions */
/* Moves a piece by the camera's change. 0 = not possible (it keeps this picture's place). */
static int interp_piece_camera(const InterpPrim *c, float t) {
    const Vtx *cv = &gsVerts[c->first];
    Vtx *ov = &sInterpBlendVerts[c->first];
    float x[INTERP_PIECE_MAX * 3], y[INTERP_PIECE_MAX * 3], z[INTERP_PIECE_MAX * 3];
    int k, nv = c->tris * 3;

    if (!sInterpTrust) {   /* Not what faces the screen flat (every corner at the same depth: a banner, a flash, a sprite of the HUD
           drawn with perspective numbers): that is laid onto the screen, not standing in the world. (The "Fight!"
           banner slid down with the camera.) */
        float q0 = cv[0].q, q1 = q0;
        for (k = 1; k < nv; k++) {
            if (cv[k].q < q0) { q0 = cv[k].q; }
            if (cv[k].q > q1) { q1 = cv[k].q; }
        }
        if (!(q1 - q0 > q1 * 1e-4f)) {
            return 0;
        }
    }
    for (k = 0; k < nv; k++) {
        if (!interp_reproject(&cv[k], &x[k], &y[k], &z[k]) || fabsf(x[k] - cv[k].x) > 40.0f + 3.0f * sInterpCamMove || fabsf(y[k] - cv[k].y) > 40.0f + 3.0f * sInterpCamMove) {
            return 0;
        }
    }
    if (!sInterpTrust) {
        /* Is that where such a thing was? The camera's change is in the scenery's projection; a piece drawn through
           another one (what belongs to a fighter: its dust, its aura, the dark sheet of a close-up) comes out
           anywhere, also over the whole screen (seen: a grey veil over one in-between picture). So the previous
           picture must have had a piece drawn the same way roughly where this one is said to have been. (Roughly:
           the sky's panels are cut off at the screen's edge differently in every picture.) */
        float x0 = x[0], x1 = x0, y0 = y[0], y1 = y0, area;
        uint32_t j;
        int found = 0;

        for (k = 1; k < nv; k++) {
            if (x[k] < x0) { x0 = x[k]; } if (x[k] > x1) { x1 = x[k]; }
            if (y[k] < y0) { y0 = y[k]; } if (y[k] > y1) { y1 = y[k]; }
        }
        area = (x1 - x0) * (y1 - y0);
        for (j = 0; j < sInterpPrevPrimCount && !found; j++) {
            const InterpPrim *q = &sInterpPrevPrims[j];
            const Vtx *pv;
            float a0, a1, b0, b1, ix, iy, parea;
            int n2, m;
            if (q->kind != c->kind) {
                continue;
            }
            pv = &sInterpPrevVerts[q->first];
            n2 = q->tris * 3;
            a0 = a1 = pv[0].x;
            b0 = b1 = pv[0].y;
            for (m = 1; m < n2; m++) {
                if (pv[m].x < a0) { a0 = pv[m].x; } if (pv[m].x > a1) { a1 = pv[m].x; }
                if (pv[m].y < b0) { b0 = pv[m].y; } if (pv[m].y > b1) { b1 = pv[m].y; }
            }
            ix = (x1 < a1 ? x1 : a1) - (x0 > a0 ? x0 : a0);
            iy = (y1 < b1 ? y1 : b1) - (y0 > b0 ? y0 : b0);
            parea = (a1 - a0) * (b1 - b0);
            /* the two cover much the same part of the screen (a sheet of dust near the camera overlaps anything) */
            found = ix > 0.0f && iy > 0.0f && ix * iy > 0.35f * (area > parea ? area : parea);
        }
        if (!found) {
            return 0;
        }
    }
    for (k = 0; k < nv; k++) {
        float xt, yt, zt;
        if (sInterpHaveDt && interp_reproject_with(sInterpDt, &cv[k], &xt, &yt, &zt)) {
            ov[k].x = xt; /* where the camera, part of its way, sees the corner */
            ov[k].y = yt;
            ov[k].z = zt;
        } else {
            ov[k].x = x[k] + (cv[k].x - x[k]) * t;
            ov[k].y = y[k] + (cv[k].y - y[k]) * t;
            ov[k].z = z[k] + (cv[k].z - z[k]) * t;
        }
    }
    return 1;
}
static unsigned gInterpWhy[5]; /* no like-drawn triangle before; all too far; 2D with another piece of texture; standing still; (spare) */

static int interp_prim_cmp(const void *a, const void *b) {
    const InterpPrim *x = a, *y = b;
    return x->sig != y->sig ? (x->sig < y->sig ? -1 : 1) : x->first < y->first ? -1 : x->first > y->first;
}

/* The triangles of the recorded frame's own-transformed draws, sorted by how they are drawn and then by order. */
static uint32_t interp_prims(InterpPrim *out) {
    uint32_t n, k, count = 0;

    for (n = 0; n < gsDrawCount; n++) {
        const GsDraw *d = &gsDraws[n];
        uint32_t role;

        /* Not the passes that draw one buffer into another (the glow's and the explosions' smaller copies, the
           blur): their rectangles are in the coordinates of whichever buffer they fill, and a rectangle of one pass
           blended with that of another is a square of garbage. They stay this picture's. */
        if (d->vu != 0 || d->native != 0 || d->count % 3 != 0 || d->tex_is_target) {
            continue;
        }
        /* Which buffer it draws into, in a way that is the same next picture: the game shows its two frame buffers
           in turn, so "the picture's own buffer" is one role; any other buffer is itself. */
        role = d->target >= 0 && d->target < gsTargetCount && gGsMainFbp >= 0 && gsTargets[d->target].fbp == (uint32_t)gGsMainFbp
                   ? 0u : 1u + (d->target >= 0 && d->target < gsTargetCount ? gsTargets[d->target].fbp : 0x3FFu);
        /* The unit that is paired and moved is a PIECE: triangles that follow each other and share an edge (the two
           halves of a sprite or of a puff of smoke, a strip). Paired one triangle at a time, the halves of a quad
           found different partners and the quad came apart into wedges (seen in every explosion). */
        for (k = 0; k + 3 <= d->count && count < INTERP_MAX_PRIMS;) {
            uint32_t tris = 1;
            while (k + (tris + 1) * 3 <= d->count && tris < INTERP_PIECE_MAX) {
                const Vtx *a = &gsVerts[d->first + k + (tris - 1) * 3], *b = a + 3;
                int shared = 0, x, y;
                for (x = 0; x < 3; x++) {
                    for (y = 0; y < 3; y++) {
                        if (a[x].x == b[y].x && a[x].y == b[y].y) {
                            shared++;
                            break;
                        }
                    }
                }
                if (shared < 2) {
                    break;
                }
                tris++;
            }
            out[count].view = INTERP_SCISSOR_ID(d);
            out[count].sig = ((uint32_t)d->tex * 2654435761u) ^ ((uint32_t)d->pipeline * 40503u) ^ (role * 0x9E3779B1u) ^ (tris * 0x85EBCA6Bu) ^ (out[count].view * 0xC2B2AE35u);
            out[count].kind = ((uint32_t)d->tex * 2654435761u) ^ ((uint32_t)d->pipeline * 40503u) ^ (role * 0x9E3779B1u) ^ (out[count].view * 0xC2B2AE35u);
            out[count].base = ((uint32_t)d->pipeline * 40503u) ^ (role * 0x9E3779B1u) ^ (out[count].view * 0xC2B2AE35u);
            out[count].first = d->first + k;
            out[count].flat2d = d->misc[3] != 0.0f;
            out[count].tris = (uint8_t)tris;
            count++;
            k += tris * 3;
        }
    }
    qsort(out, count, sizeof(InterpPrim), interp_prim_cmp);
    return count;
}

/* Which kinds of piece stand still in the world, asked corner by corner and once a tick: a kind does if most of a
   sample of its corners, taken back by the camera's change, lie on corners of the same kind in the previous picture.
   (Asked piece by piece it missed what is cut into pieces differently in every picture: the sheets of a waterfall,
   long strips that are cut at the screen's edge. Their pieces were paired by nearness with other parts of the
   sheet and the fall was pinched or grew a wedge in the in-between pictures.) */
#define INTERP_MAX_KINDS 512
static struct { uint32_t kind, count, seen, tested, landed; uint8_t flat, isStatic; } sInterpKinds[INTERP_MAX_KINDS];
static uint32_t sInterpKindCount;
static uint32_t *sInterpPrevByKind;

static int interp_bykind_cmp(const void *a, const void *b) {
    uint32_t x = sInterpPrevPrims[*(const uint32_t *)a].kind, y = sInterpPrevPrims[*(const uint32_t *)b].kind;
    return x < y ? -1 : x > y;
}

static int interp_kind_find(uint32_t kind, int add) {
    uint32_t k;

    for (k = 0; k < sInterpKindCount; k++) {
        if (sInterpKinds[k].kind == kind) {
            return (int)k;
        }
    }
    if (!add || sInterpKindCount == INTERP_MAX_KINDS) {
        return -1;
    }
    memset(&sInterpKinds[sInterpKindCount], 0, sizeof(sInterpKinds[0]));
    sInterpKinds[sInterpKindCount].kind = kind;
    return (int)sInterpKindCount++;
}

/* A surface whose texture is another one this tick (a waterfall's water is a few pictures shown in turn; a texture
   put into GS memory again) is a kind that was not there a tick ago, and the kind it was is gone. Nothing of it was
   found in the previous picture then, so all of it stayed where this tick has it while the scenery around it was
   drawn part of the way: a distant waterfall a camera's step to the side for one in-between picture in about
   twenty-five (found by the user, on a video of his screen). The previous picture's pieces of the kind that is
   gone are given the new kind's name, where the two are drawn the same way but for the texture. */
static void interp_kinds_follow(void) {
    enum { MAXK = 512 };
    static uint32_t ck[MAXK], cb[MAXK], pk[MAXK], pb[MAXK];
    uint32_t nc = 0, np = 0, i, j, changed = 0;

    for (i = 0; i < sInterpPrimCount; i++) {
        for (j = 0; j < nc && ck[j] != sInterpPrims[i].kind; j++) {
        }
        if (j == nc && nc < MAXK) {
            ck[nc] = sInterpPrims[i].kind;
            cb[nc++] = sInterpPrims[i].base;
        }
    }
    for (i = 0; i < sInterpPrevPrimCount; i++) {
        for (j = 0; j < np && pk[j] != sInterpPrevPrims[i].kind; j++) {
        }
        if (j == np && np < MAXK) {
            pk[np] = sInterpPrevPrims[i].kind;
            pb[np++] = sInterpPrevPrims[i].base;
        }
    }
    for (i = 0; i < nc; i++) {
        uint32_t take = np, a;
        for (j = 0; j < np && pk[j] != ck[i]; j++) {
        }
        if (j < np) {
            continue; /* it was there */
        }
        for (j = 0; j < np; j++) { /* one that is gone, drawn the same way; only if there is exactly one such */
            if (pb[j] != cb[i]) {
                continue;
            }
            for (a = 0; a < nc && ck[a] != pk[j]; a++) {
            }
            if (a < nc) {
                continue; /* (still there) */
            }
            if (take != np) {
                take = np + 1;
                break;
            }
            take = j;
        }
        if (take < np) {
            for (a = 0; a < sInterpPrevPrimCount; a++) {
                if (sInterpPrevPrims[a].kind == pk[take]) {
                    sInterpPrevPrims[a].kind = ck[i];
                    sInterpPrevPrims[a].sig = ck[i] ^ ((uint32_t)sInterpPrevPrims[a].tris * 0x85EBCA6Bu);
                }
            }
            pk[take] = ck[i];
            changed = 1;
        }
    }
    if (changed) {
        qsort(sInterpPrevPrims, sInterpPrevPrimCount, sizeof(InterpPrim), interp_prim_cmp);
    }
}

static void interp_static_kinds(void) {
    uint32_t i, j;

    sInterpKindCount = 0;
    if (sInterpPrevPrimCount == 0) {
        return;
    }
    if (sInterpPrevByKind == NULL) {
        sInterpPrevByKind = malloc(INTERP_MAX_PRIMS * sizeof(uint32_t));
    }
    for (i = 0; i < sInterpPrevPrimCount; i++) {
        sInterpPrevByKind[i] = i;
    }
    qsort(sInterpPrevByKind, sInterpPrevPrimCount, sizeof(uint32_t), interp_bykind_cmp);
    for (i = 0; i < sInterpPrimCount; i++) {
        int e = interp_kind_find(sInterpPrims[i].kind, 1);
        if (e >= 0) {
            sInterpKinds[e].count++;
            sInterpKinds[e].flat |= sInterpPrims[i].flat2d;
        }
    }
    for (i = 0; i < sInterpPrimCount; i++) {
        const InterpPrim *c = &sInterpPrims[i];
        int e = interp_kind_find(c->kind, 0), k, nv = c->tris * 3;
        uint32_t stride, a, b;
        if (e < 0 || sInterpKinds[e].flat) {
            continue;
        }
        if (!interp_view_select(c->view) || !sInterpHaveD) { /* (its view's camera; none, or a cut there: not asked) */
            continue;
        }
        stride = sInterpKinds[e].count / 16 + 1;
        if (sInterpKinds[e].seen++ % stride != 0) {
            continue;
        }
        /* the previous picture's pieces of the kind: a range of the list sorted by kind */
        a = 0;
        b = sInterpPrevPrimCount;
        while (a < b) {
            uint32_t m = (a + b) / 2;
            if (sInterpPrevPrims[sInterpPrevByKind[m]].kind < c->kind) { a = m + 1; } else { b = m; }
        }
        for (k = 0; k < nv; k += 2) { /* (every other corner) */
            const Vtx *cv = &gsVerts[c->first + k];
            float px, py, pz;
            int found = 0;
            if (!interp_reproject(cv, &px, &py, &pz)) {
                continue;
            }
            sInterpKinds[e].tested++;
            for (j = a; j < sInterpPrevPrimCount && !found; j++) {
                const InterpPrim *q = &sInterpPrevPrims[sInterpPrevByKind[j]];
                const Vtx *pv = &sInterpPrevVerts[q->first];
                int m, n2 = q->tris * 3;
                if (q->kind != c->kind) {
                    break;
                }
                for (m = 0; m < n2; m++) {
                    if (fabsf(pv[m].x - px) <= 1.0f && fabsf(pv[m].y - py) <= 1.0f) {
                        found = 1;
                        break;
                    }
                }
            }
            sInterpKinds[e].landed += found;
        }
    }
    for (i = 0; i < sInterpKindCount; i++) {
        sInterpKinds[i].isStatic = sInterpKinds[i].tested >= 2 && sInterpKinds[i].landed * 10 >= sInterpKinds[i].tested * 6;
    }
}

/* ---- the wall at the edge of the map in an in-between picture ------------------------------------------------
 * The wall is not scenery: the game builds it anew every tick as a patch of 6 x 4 points on the map's cylinder,
 * centred on the fighter's bearing and height (EftBound_BuildWall), with a texture that is laid out in the world
 * and scrolls, and cuts its triangles off at the edges of the view before the GS gets them. As pieces moved by the
 * camera's change it tore: the patch travels with the fighter, and its cut pieces are different ones every tick
 * (two attempts on the pieces, "none moves if one cannot" and "all move if most can", both looked worse). So the
 * game hands over the patch itself (Port_WallMesh), and an in-between picture gets the patch part of the way
 * between the two ticks' (points, texture coordinates, colours), seen by the camera part of its way: the tick's
 * own wall triangles are taken out of that picture and these put in their place.
 * The points go through the tick's own world-to-screen matrix and then the camera's change for the part of the
 * way (sInterpDt), which is how every other piece of scenery gets there. Only the plane in front of the eye is
 * cut here; the screen's edges are the GPU's. */
static struct { uint32_t draw, first, count; } sWallPatch[WALL_MAX];
static int sWallPatches;

typedef struct WallPt { float p[4], s, t, col[4]; } WallPt;

static void wall_lerp_pt(WallPt *o, const WallPt *a, const WallPt *b, float k) {
    int i;
    for (i = 0; i < 4; i++) {
        o->p[i] = a->p[i] + (b->p[i] - a->p[i]) * k;
        o->col[i] = a->col[i] + (b->col[i] - a->col[i]) * k;
    }
    o->s = a->s + (b->s - a->s) * k;
    o->t = a->t + (b->t - a->t) * k;
}

/* One triangle of the patch (already at its part of the way, in the world): through the matrices, cut at the eye's
   plane, written as up to two triangles. Returns the vertices written. */
static uint32_t wall_tri(Vtx *out, uint32_t room, const WallMesh *m, const WallPt *w3, float wNear, const float *Dt, float zBias) {
    WallPt in[3], poly[9];
    int i, k, n = 0;
    uint32_t made = 0;
    float fs = (float)(int)w3[0].s, ft = (float)(int)w3[0].t; /* (the game takes the first corner's whole repeats off all three) */

    for (i = 0; i < 3; i++) {
        float c[4];
        in[i] = w3[i];
        in[i].s -= fs;
        in[i].t -= ft;
        for (k = 0; k < 4; k++) {
            c[k] = m->S[k] * w3[i].p[0] + m->S[4 + k] * w3[i].p[1] + m->S[8 + k] * w3[i].p[2] + m->S[12 + k];
        }
        for (k = 0; k < 4; k++) {
            in[i].p[k] = Dt[k] * c[0] + Dt[4 + k] * c[1] + Dt[8 + k] * c[2] + Dt[12 + k] * c[3];
        }
    }
    /* Cut as the game cuts it (EftGfx_DrawPolyScaledZ: five planes, before the division): at the eye's plane and
       at the edges of the view with its margin (seen in what reaches the GS: x from -29.69 to 541.69, y from -26
       to 474). Not only for the eye's plane: the GS shades a triangle straight across the screen, so where the
       corners are decides the colours in between. Left whole, with corners far outside, the wall came out a
       little brighter towards the top than the game's own (the test BT3_INTERP_WALLTEST showed it). */
    n = 3;
    memcpy(poly, in, sizeof(in));
    for (k = 0; k < 5 && n >= 3; k++) {
        WallPt next[9];
        float dist[9];
        int m2 = 0;
        for (i = 0; i < n; i++) {
            const float *q = poly[i].p;
            dist[i] = k == 0 ? q[3] - wNear :
                      k == 1 ? q[0] - (sInterpOffX - 29.69f) * q[3] :
                      k == 2 ? (sInterpOffX + 541.69f) * q[3] - q[0] :
                      k == 3 ? q[1] - (sInterpOffY - 26.0f) * q[3] : (sInterpOffY + 474.0f) * q[3] - q[1];
        }
        for (i = 0; i < n; i++) {
            int j = (i + 1) % n;
            if (dist[i] >= 0.0f) {
                next[m2++] = poly[i];
            }
            if ((dist[i] >= 0.0f) != (dist[j] >= 0.0f)) {
                wall_lerp_pt(&next[m2++], &poly[i], &poly[j], dist[i] / (dist[i] - dist[j]));
            }
        }
        n = m2;
        memcpy(poly, next, sizeof(WallPt) * (size_t)n);
    }
    for (i = 2; i < n && made + 3 <= room; i++) {
        const WallPt *tri[3] = {&poly[0], &poly[i - 1], &poly[i]};
        for (k = 0; k < 3; k++) {
            const WallPt *v = tri[k];
            Vtx *o = &out[made++];
            float q = 1.0f / v->p[3], z = v->p[2] * q;
            int ch;
            uint8_t bytes[4];
            z += zBias + (float)GS_Z_LEAD; /* (the lead every piece the game transforms itself has: put()) */
            z = z < 0.0f ? 0.0f : z > sInterpZMax - 1.0f ? sInterpZMax - 1.0f : z;
            for (ch = 0; ch < 4; ch++) {
                float cc = v->col[ch] < 0.0f ? 0.0f : v->col[ch] > 255.0f ? 255.0f : v->col[ch];
                bytes[ch] = (uint8_t)cc;
            }
            o->x = v->p[0] * q - sInterpOffX;
            o->y = v->p[1] * q - sInterpOffY;
            o->z = (floorf(z) + 0.5f) / sInterpZMax;
            o->s = v->s * q * sWallUs;
            o->t = v->t * q * sWallVs;
            o->q = q;
            o->r = bytes[0]; o->g = bytes[1]; o->b = bytes[2]; o->a = bytes[3];
        }
    }
    return made;
}

static void interp_wall_restore(void) {
    while (sWallPatches > 0) {
        sWallPatches--;
        gsDraws[sWallPatch[sWallPatches].draw].first = sWallPatch[sWallPatches].first;
        gsDraws[sWallPatch[sWallPatches].draw].count = sWallPatch[sWallPatches].count;
    }
    /* (not the vertex count: the back end has emptied the lists, and the tick's own counts are put back for its
       real picture by interp_counts_restore; a count left here read as "the game has drawn already" and the tick's
       real picture and its being remembered were dropped) */
}

static void interp_wall_into(float t, Vtx *buf, int test);

static void interp_wall(float t) {
    interp_wall_into(t, sInterpBlendVerts, getenv("BT3_INTERP_WALLTEST") != NULL);
}

/* The tick's real picture, while in-between pictures are shown: its wall drawn the same way, at the tick itself. */
static void interp_wall_real(void) {
    if (getenv("BT3_INTERP_WALLGAME") == NULL) { /* (the switch: the game's own triangles in the real picture, to compare) */
        interp_wall_into(1.0f, gsVerts, 1);
    }
}

static void interp_wall_into(float t, Vtx *buf, int test) {
    static const float kSame[16] = {1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1};
    /* BT3_INTERP_WALLTEST=1 (with BT3_INTERP_ONLY): the patch as it is at the tick itself, seen by the tick's own
       camera. The picture must then be the game's own picture of the tick: the test that what is drawn here is
       what the game draws. */
    const float *Dt = test ? kSame : sInterpDt;
    uint32_t ids[4], n;
    int idx0[4], nids = 0, k, i;

    if (test) {
        t = 1.0f;
    }

    sWallPatches = 0;
    if (getenv("BT3_INTERP_WALLLOG") != NULL && sWallSeq != 0) {
        uint32_t wd = 0, wv = 0;
        for (n = 0; n < gsDrawCount; n++) {
            if (gsDraws[n].wall) { wd++; wv += gsDraws[n].count; }
        }
        fprintf(stderr, "wall: frame %u: %d patches handed over so far, %u draws with %u vertices are the wall's (tex0 %llx)\n", gGsFrame, (int)sWallSeq, wd, wv, (unsigned long long)sWallTex0);
    }
    if (sWallSeq == 0 || getenv("BT3_INTERP_NOWALL") != NULL) {
        return;
    }
    for (n = 0; n < gsDrawCount; n++) { /* the views the wall is drawn in, the left one first */
        const GsDraw *d = &gsDraws[n];
        uint32_t id;
        if (!d->wall || d->vu || d->native || d->count < 3) {
            continue;
        }
        id = INTERP_SCISSOR_ID(d);
        for (k = 0; k < nids && ids[k] != id; k++) {
        }
        if (k == nids && nids < 4) {
            for (i = nids; i > 0 && gsDraws[idx0[i - 1]].scissor[0] > d->scissor[0]; i--) {
                ids[i] = ids[i - 1];
                idx0[i] = idx0[i - 1];
            }
            ids[i] = id;
            idx0[i] = (int)n;
            nids++;
        }
    }
    for (k = 0; k < nids; k++) {
        Vtx *out = &buf[gsVertCount];
        uint32_t room = MAX_VERTS - gsVertCount, made = 0;
        float wNear = 0.0f;
        int mi, first = -1, used = 0;

        if (!interp_view_select(ids[k]) || (!sInterpHaveDt && !test)) {
            continue; /* a cut, or no camera known: the wall stays this tick's */
        }
        for (n = 0; n < gsDrawCount; n++) { /* how near the game lets it come to the eye: the nearest corner it drew */
            const GsDraw *d = &gsDraws[n];
            uint32_t j;
            if (d->wall && !d->vu && !d->native && INTERP_SCISSOR_ID(d) == ids[k]) {
                for (j = 0; j < d->count; j++) {
                    float w = gsVerts[d->first + j].q > 0.0f ? 1.0f / gsVerts[d->first + j].q : 0.0f;
                    if (w > 0.0f && (wNear == 0.0f || w < wNear)) {
                        wNear = w;
                    }
                }
            }
        }
        if (!(wNear > 0.0f)) {
            continue;
        }
        for (mi = 0; mi < WALL_RING && mi < (int)sWallSeq; mi++) { /* from the newest back */
            const WallMesh *m = &sWallRing[(sWallSeq - 1 - (uint32_t)mi) % WALL_RING], *p = m;
            float cam[3];
            int q, c, pi;
            /* The game hands the patch over once per camera it draws for (both, in a two-player battle, also when
               only one view is shown): this picture's are those with the matrix its scenery is drawn with. Each
               once (the newest). */
            for (pi = 0; pi < (int)nscreens && memcmp(screens[pi], m->S, sizeof(m->S)) != 0; pi++) {
            }
            if (pi == (int)nscreens) {
                continue;
            }
            for (pi = 0; pi < mi; pi++) {
                const WallMesh *o = &sWallRing[(sWallSeq - 1 - (uint32_t)pi) % WALL_RING];
                if (o->key == m->key && o->culled == m->culled && memcmp(o->S, m->S, sizeof(m->S)) == 0) {
                    break;
                }
            }
            if (pi < mi) {
                continue;
            }
            used++;
            /* the same patch a tick before: the one handed over last before this one for the same camera */
            for (pi = mi + 1; pi < WALL_RING && pi < (int)sWallSeq; pi++) {
                const WallMesh *o = &sWallRing[(sWallSeq - 1 - (uint32_t)pi) % WALL_RING];
                if (o->key == m->key && o->second == m->second && o->culled == m->culled) {
                    p = o;
                    break;
                }
            }
            for (c = 0; c < 3; c++) {
                cam[c] = p->cam[c] + (m->cam[c] - p->cam[c]) * t;
            }
            for (q = 0; q < m->nq; q++) {
                WallPt w[4];
                int j;
                for (j = 0; j < 4; j++) {
                    int vi = m->idx[q][j];
                    const float *a, *b;
                    float as, at;
                    if (vi < 0 || vi >= 24) {
                        break;
                    }
                    a = p->v[vi];
                    b = m->v[vi];
                    as = a[8];
                    at = a[9];
                    /* (the texture's scroll starts again at a whole repeat: the same place, one further) */
                    if (b[8] - as > 0.5f) { as += 1.0f; } else if (b[8] - as < -0.5f) { as -= 1.0f; }
                    if (b[9] - at > 0.5f) { at += 1.0f; } else if (b[9] - at < -0.5f) { at -= 1.0f; }
                    for (c = 0; c < 3; c++) {
                        w[j].p[c] = a[c] + (b[c] - a[c]) * t;
                    }
                    w[j].p[3] = 1.0f;
                    w[j].s = as + (b[8] - as) * t;
                    w[j].t = at + (b[9] - at) * t;
                    for (c = 0; c < 4; c++) {
                        w[j].col[c] = a[12 + c] + (b[12 + c] - a[12 + c]) * t;
                    }
                }
                if (j < 4) {
                    continue;
                }
                if (m->culled) { /* only the quads that face the camera, as the game decides it */
                    float e1[3], e2[3], nrm[3], dv[3];
                    for (c = 0; c < 3; c++) {
                        e1[c] = w[1].p[c] - w[0].p[c];
                        e2[c] = w[2].p[c] - w[1].p[c];
                        dv[c] = w[1].p[c] - cam[c];
                    }
                    nrm[0] = e2[1] * e1[2] - e2[2] * e1[1];
                    nrm[1] = e2[2] * e1[0] - e2[0] * e1[2];
                    nrm[2] = e2[0] * e1[1] - e2[1] * e1[0];
                    if (!(nrm[0] * dv[0] + nrm[1] * dv[1] + nrm[2] * dv[2] < 0.0f)) {
                        continue;
                    }
                }
                {
                    WallPt ta[3] = {w[0], w[1], w[2]}, tb[3] = {w[2], w[1], w[3]};
                    /* Two fighters at the same stretch of the wall: two patches in one surface. In the game, which
                       of them a pixel shows over the other falls to the last bit of its depth, triangle by triangle;
                       drawn here the bits fall differently and the wall changed its shade in triangles from the real
                       picture to the in-between one. So each patch is drawn a few depth steps in front of the one
                       before it (every later one is then drawn over the earlier, everywhere), and the tick's real
                       picture gets the wall drawn this way too (interp_wall_real), so that the pictures agree. */
                    made += wall_tri(out + made, room - made, m, ta, wNear, Dt, 4.0f * (float)(WALL_RING - mi));
                    made += wall_tri(out + made, room - made, m, tb, wNear, Dt, 4.0f * (float)(WALL_RING - mi));
                }
            }
        }
        if (getenv("BT3_INTERP_WALLLOG") != NULL) {
            fprintf(stderr, "wall: frame %u view %d of %d: %d patches are this view's, %u vertices made, nearest w %.2f\n", gGsFrame, k, nids, used, made, wNear);
        }
        if (used == 0) {
            continue; /* none of the patches is this view's: its wall stays this tick's */
        }
        /* the tick's own wall triangles of this view give way: the first of its draws takes the new ones, the
           others (and the first, if there is nothing to show) are drawn as nothing */
        for (n = 0; n < gsDrawCount; n++) {
            GsDraw *d = &gsDraws[n];
            uint32_t j;
            if (!d->wall || d->vu || d->native || d->count < 3 || INTERP_SCISSOR_ID(d) != ids[k]) {
                continue;
            }
            if (first < 0 && made > 0 && sWallPatches < WALL_MAX) {
                first = (int)n;
                sWallPatch[sWallPatches].draw = n;
                sWallPatch[sWallPatches].first = d->first;
                sWallPatch[sWallPatches].count = d->count;
                sWallPatches++;
                d->first = gsVertCount;
                d->count = made;
                gsVertCount += made;
                continue;
            }
            for (j = 1; j < d->count; j++) {
                buf[d->first + j] = buf[d->first];
            }
        }
    }
}

static void interp_build_verts(float t) {
    const char *dumpAt=getenv("BT3_INTERP_DUMP");
    uint32_t i, lo = 0;
    int staticKind = 0;
    static unsigned forFrame = ~0u;

    if (forFrame != gGsFrame) {
        forFrame = gGsFrame;
        interp_kinds_follow();
        interp_static_kinds();
    }

    memcpy(sInterpBlendVerts, gsVerts, gsVertCount * sizeof(Vtx));
    memset(sInterpPrimUsed, 0, sInterpPrevPrimCount);
    for (i = 0; i < sInterpPrimCount;) {
        uint32_t sig = sInterpPrims[i].sig, end = i, pEnd, r;

        while (end < sInterpPrimCount && sInterpPrims[end].sig == sig) { end++; }
        while (lo < sInterpPrevPrimCount && sInterpPrevPrims[lo].sig < sig) { lo++; }
        pEnd = lo;
        while (pEnd < sInterpPrevPrimCount && sInterpPrevPrims[pEnd].sig == sig) { pEnd++; }
        if (!interp_view_select(sInterpPrims[i].view)) { /* a cut in this piece's view: it stays this picture's */
            i = end;
            lo = pEnd;
            continue;
        }
        gInterpTris += end - i;
        /* Is this kind of piece something that stands still in the world (the translucent wall at the edge of the
           map, drawn as a grid of like tiles; marks on the ground)? Then every piece of it goes by the camera's
           change, exactly. (Paired by nearness, a tile of the wall found its neighbour, and as the tiles shown
           change with where the fighters are, parts of the wall stood a tile off in the in-between pictures: a break
           across it that came and went.) It is known by this: taken back by the camera's change, the pieces land
           on pieces of the previous picture, corner for corner. Only asked while the camera moves: when it stands,
           everything would pass. */
        staticKind = 0;
        if (pEnd > lo && !sInterpPrims[i].flat2d && sInterpHaveD) { /* (also while the camera stands: what lands then did not move) */
            uint32_t stepS = (end - i) / 24 ? (end - i) / 24 : 1, tested = 0, okS = 0, rs, j;
            for (rs = 0; rs < end - i; rs += stepS) {
                const InterpPrim *c = &sInterpPrims[i + rs];
                const Vtx *cv = &gsVerts[c->first];
                float px[INTERP_PIECE_MAX * 3], py[INTERP_PIECE_MAX * 3], pz;
                int k, nv = c->tris * 3, can = 1, found = 0;
                for (k = 0; k < nv && can; k++) {
                    can = interp_reproject(&cv[k], &px[k], &py[k], &pz);
                }
                if (!can) {
                    continue;
                }
                tested++;
                for (j = lo; j < pEnd && !found; j++) {
                    const Vtx *pv = &sInterpPrevVerts[sInterpPrevPrims[j].first];
                    for (k = 0; k < nv; k++) {
                        if (fabsf(pv[k].x - px[k]) > 1.0f || fabsf(pv[k].y - py[k]) > 1.0f) {
                            break;
                        }
                    }
                    found = k == nv;
                }
                okS += found;
            }
            /* (half of them is enough: the tiles of the wall that are shown change from picture to picture, and
               the new ones have nothing to land on) */
            staticKind = okS >= 1 && okS * 2 >= tested;
            if (dumpAt != NULL && (int)gGsFrame == atoi(dumpAt)) {
                const InterpPrim *c = &sInterpPrims[i];
                const Vtx *cv = &gsVerts[c->first];
                float bx = 0.0f, by = 0.0f, bz = 0.0f, bd = 1e9f;
                int can = interp_reproject(&cv[0], &bx, &by, &bz);
                for (j = lo; j < pEnd; j++) {
                    const Vtx *pv = &sInterpPrevVerts[sInterpPrevPrims[j].first];
                    float dd = fabsf(pv[0].x - bx) + fabsf(pv[0].y - by);
                    if (dd < bd) { bd = dd; }
                }
                fprintf(stderr, "kind %08x tris %d: %u now, %u before; tested %u, landed %u; first corner %.1f,%.1f q %.5f -> by the camera %.1f,%.1f (%d), nearest first corner before %.1f away\n", c->kind, c->tris, end - i, pEnd - lo, tested, okS,
                        cv[0].x, cv[0].y, cv[0].q, bx, by, can, bd);
            }
        }
        {
            int e = interp_kind_find(sInterpPrims[i].kind, 0);
            int byCorners = e >= 0 && sInterpKinds[e].isStatic;
            if (dumpAt != NULL && (int)gGsFrame == atoi(dumpAt) && e >= 0) {
                fprintf(stderr, "  kind %08x by corners: %u pieces, %u corners tested, %u landed -> %d (by pieces %d)\n", sInterpPrims[i].kind, sInterpKinds[e].count, sInterpKinds[e].tested, sInterpKinds[e].landed, byCorners, staticKind);
            }
            if (byCorners && !staticKind) {
                /* all of them, also those with nothing like them before */
                uint32_t r3;
                sInterpTrust = 1;
                for (r3 = 0; r3 < end - i; r3++) {
                    if (interp_piece_camera(&sInterpPrims[i + r3], t)) {
                        gInterpTrisCamera++;
                        gInterpStatic++;
                    }
                }
                sInterpTrust = 0;
                i = end;
                lo = pEnd;
                continue;
            }
        }
        if (pEnd == lo) {
            gInterpWhy[0] += end - i;
            for (r = 0; sInterpHaveD && r < end - i; r++) {
                if (!sInterpPrims[i + r].flat2d && interp_piece_camera(&sInterpPrims[i + r], t)) {
                    gInterpTrisCamera++;
                }
            }
        }
        for (r = 0; pEnd > lo && r < end - i; r++) {
            const InterpPrim *c = &sInterpPrims[i + r];
            const Vtx *cv = &gsVerts[c->first];
            /* the same place in the previous run, counted from the nearer end (births and deaths happen at one) */
            uint32_t n = end - i, m = pEnd - lo;
            uint32_t at = r < n / 2 || n > m + r ? (r < m ? r : m - 1) : m - (n - r);
            uint32_t from = at > INTERP_WINDOW ? at - INTERP_WINDOW : 0, to = at + INTERP_WINDOW + 1 < m ? at + INTERP_WINDOW + 1 : m, j;
            int best = -1, k, sawFar = 0, sawUv = 0, nv = c->tris * 3, big = 0;
            float bestD = 0.0f, ex[INTERP_PIECE_MAX * 3], ey[INTERP_PIECE_MAX * 3];

            if (staticKind) {
                sInterpTrust = 1;
                if (interp_piece_camera(c, t)) {
                    gInterpTrisCamera++;
                    gInterpStatic++;
                }
                sInterpTrust = 0;
                continue;
            }

            /* Big pieces and pieces cut off at the edge of the screen are scenery the game transforms itself (the
               sky's panels): cut differently every picture, so "the nearest like piece" is another panel or another
               cut of it, and panels blended towards different partners leave streaks between them. They stand still
               in the world: the camera's change says exactly where each of their corners was. */
            if (!c->flat2d && sInterpHaveD) {
                float x0 = cv[0].x, x1 = x0, y0 = cv[0].y, y1 = y0;
                for (k = 1; k < nv; k++) {
                    if (cv[k].x < x0) { x0 = cv[k].x; } if (cv[k].x > x1) { x1 = cv[k].x; }
                    if (cv[k].y < y0) { y0 = cv[k].y; } if (cv[k].y > y1) { y1 = cv[k].y; }
                }
                if (x0 < -8.0f || y0 < -8.0f || x1 > 520.0f || y1 > 456.0f || (x1 - x0) * (y1 - y0) > 6000.0f) {
                    int okc = interp_piece_camera(c, t);
                    if (dumpAt != NULL && (int)gGsFrame == atoi(dumpAt)) {
                        fprintf(stderr, "big piece kind %08x tris %d at %.0f,%.0f..%.0f,%.0f q %.5f..%.5f: by the camera %d\n", c->kind, c->tris, x0, y0, x1, y1, cv[0].q, cv[nv - 1].q, okc);
                    }
                    if (okc) {
                        gInterpTrisCamera++;
                        continue;
                    }
                }
            }

            /* How far a partner may be: with room for what the camera does to the picture (while it turns fast,
               everything is far on the screen, and nothing was blended). Not by taking the camera's change out of
               each corner: effects that belong to a fighter are in the fighters' projection, which that change does
               not fit. */
            {
                float bx0 = cv[0].x, bx1 = bx0, by0 = cv[0].y, by1 = by0;
                for (k = 0; k < nv; k++) {
                    ex[k] = cv[k].x;
                    ey[k] = cv[k].y;
                    if (cv[k].x < bx0) { bx0 = cv[k].x; } if (cv[k].x > bx1) { bx1 = cv[k].x; }
                    if (cv[k].y < by0) { by0 = cv[k].y; } if (cv[k].y > by1) { by1 = cv[k].y; }
                }
                big = (bx1 - bx0) * (by1 - by0) > 25000.0f;
            }
            for (j = from; j < to; j++) {
                const Vtx *pv;
                float d = 0.0f, far = 0.0f;
                if (sInterpPrimUsed[lo + j]) {
                    continue;
                }
                pv = &sInterpPrevVerts[sInterpPrevPrims[lo + j].first];
                if (!big) { /* (or the partner is such a sheet) */
                    float bx0 = pv[0].x, bx1 = bx0, by0 = pv[0].y, by1 = by0;
                    for (k = 1; k < nv; k++) {
                        if (pv[k].x < bx0) { bx0 = pv[k].x; } if (pv[k].x > bx1) { bx1 = pv[k].x; }
                        if (pv[k].y < by0) { by0 = pv[k].y; } if (pv[k].y > by1) { by1 = pv[k].y; }
                    }
                    if ((bx1 - bx0) * (by1 - by0) > 25000.0f) {
                        continue;
                    }
                }
                for (k = 0; k < nv; k++) {
                    float dx = fabsf(pv[k].x - ex[k]), dy = fabsf(pv[k].y - ey[k]);
                    d += dx + dy;
                    if (dx > far) { far = dx; }
                    if (dy > far) { far = dy; }
                }
                /* 2D art moves only a little or not at all: the digits of a number that changes are the same few
                   glyphs in new places, and the nearest "same glyph" is a different digit of the old number (the
                   damage counter lost digits in the in-between pictures) */
                /* A piece that covers a large part of the screen (a sheet of dust or a flash near the camera) is
                   blended only if it hardly moved: half way between two such sheets is a veil over everything. */
                if (far > (c->flat2d ? INTERP_FAR_2D : big ? 12.0f : INTERP_FAR + 1.5f * sInterpCamMove)) {
                    sawFar = 1;
                    continue;
                }
                if (c->flat2d && (fabsf(pv[0].s - cv[0].s) > 0.01f || fabsf(pv[0].t - cv[0].t) > 0.01f || fabsf(pv[2].s - cv[2].s) > 0.01f ||
                                  fabsf(pv[2].t - cv[2].t) > 0.01f)) {
                    sawUv = 1;
                    continue;
                }
                if (best < 0 || d < bestD) {
                    best = (int)j;
                    bestD = d;

                }
            }
            if (best >= 0 && bestD > 4.0f * (float)nv) {
                /* The partner must want this piece too: if another piece of this picture lies clearly nearer to it,
                   it is that one's, and this piece has none (a tile of the sea that came into view, or one cut off
                   at the screen's edge into another number of triangles: paired with a tile some way off, it stood
                   half way to it for one picture, a blue square on the beach). */
                const Vtx *pv = &sInterpPrevVerts[sInterpPrevPrims[lo + best].first];
                uint32_t n = end - i, r0 = r > INTERP_WINDOW ? r - INTERP_WINDOW : 0, r1 = r + INTERP_WINDOW + 1 < n ? r + INTERP_WINDOW + 1 : n, r2;
                for (r2 = r0; r2 < r1; r2++) {
                    const Vtx *ov2 = &gsVerts[sInterpPrims[i + r2].first];
                    float d2 = 0.0f;
                    if (r2 == r) {
                        continue;
                    }
                    for (k = 0; k < nv && d2 < bestD * 0.6f; k++) {
                        d2 += fabsf(pv[k].x - ov2[k].x) + fabsf(pv[k].y - ov2[k].y);
                    }
                    if (d2 < bestD * 0.6f) {
                        best = -1;
                        gInterpNotMutual++;
                        break;
                    }
                }
            }
            if (best >= 0) {
                const Vtx *pv = &sInterpPrevVerts[sInterpPrevPrims[lo + best].first];
                Vtx *ov = &sInterpBlendVerts[c->first];
                sInterpPrimUsed[lo + best] = 1;
                if (bestD != 0.0f && dumpAt != NULL && (int)gGsFrame == atoi(dumpAt)) {
                    float x0 = 1e9f, x1 = -1e9f, y0 = 1e9f, y1 = -1e9f, px0 = 1e9f, px1 = -1e9f, py0 = 1e9f, py1 = -1e9f;
                    for (k = 0; k < nv; k++) {
                        if (cv[k].x < x0) { x0 = cv[k].x; } if (cv[k].x > x1) { x1 = cv[k].x; }
                        if (cv[k].y < y0) { y0 = cv[k].y; } if (cv[k].y > y1) { y1 = cv[k].y; }
                        if (pv[k].x < px0) { px0 = pv[k].x; } if (pv[k].x > px1) { px1 = pv[k].x; }
                        if (pv[k].y < py0) { py0 = pv[k].y; } if (pv[k].y > py1) { py1 = pv[k].y; }
                    }
                    fprintf(stderr, "piece sig %08x tris %d flat %d rank %u/%u<-%u/%u now %.0f,%.0f..%.0f,%.0f before %.0f,%.0f..%.0f,%.0f d %.0f\n", c->sig, c->tris, c->flat2d,
                            r, end - i, (unsigned)best, pEnd - lo, x0, y0, x1, y1, px0, py0, px1, py1, bestD);
                }
                bestD = 0.0f;
                for (k = 0; k < nv; k++) {
                    bestD += fabsf(pv[k].x - cv[k].x) + fabsf(pv[k].y - cv[k].y);
                }
                if (bestD != 0.0f) {
                    for (k = 0; k < nv; k++) {
                        ov[k].x = pv[k].x + (cv[k].x - pv[k].x) * t;
                        ov[k].y = pv[k].y + (cv[k].y - pv[k].y) * t;
                        ov[k].z = pv[k].z + (cv[k].z - pv[k].z) * t;
                        /* (the texture coordinates stay this picture's: a puff of an explosion shows another cell of
                           its animated texture every picture, and half way between two cells is a square of both) */
                    }
                    gInterpTrisBlended++;
                } else {
                    gInterpWhy[3]++;
                }
            } else {
                gInterpWhy[sawUv ? 2 : sawFar ? 1 : 4]++;
                /* no partner (new, or too fast): at least the camera's change is known */
                if (!c->flat2d && sInterpHaveD && interp_piece_camera(c, t)) {
                    gInterpTrisCamera++;
                }
            }
        }
        i = end;
        lo = pEnd;
    }
}

static void interp_remember(void) {
    {
        InterpPrim *swap = sInterpPrevPrims;
        sInterpPrevPrims = sInterpPrims;
        sInterpPrims = swap;
        sInterpPrevPrimCount = sInterpPrimCount;
        memcpy(sInterpPrevVerts, gsVerts, gsVertCount * sizeof(Vtx));
        sInterpPrevVertCount = gsVertCount;
    }
    memcpy(sInterpPrev, gsVuUni, gsVuUniCount * sizeof(Vu0Uniform));
    memcpy(sInterpPrevSig, sInterpSig, gsVuUniCount * sizeof(uint32_t));
    memcpy(sInterpPrevKind, sInterpKind, gsVuUniCount * sizeof(uint16_t));
    memcpy(sInterpPrevBlkView, sInterpBlkView, gsVuUniCount * sizeof(uint32_t));
    memcpy(sInterpPrevRep, sInterpRep, gsVuUniCount * sizeof(sInterpRep[0]));
    sInterpPrevCount = gsVuUniCount;
}

/* BT3_PRESENT_LOG=<file>: one line per picture shown: time in microseconds, kind (B in-between, R the real one
   after it, S a picture shown alone), the vertical blank count. For measuring how evenly the pictures come. */
static void interp_present_log(char kind) {
    static FILE *fp;
    static int tried;
    extern unsigned gPortVBlanks;

    if (!tried) {
        tried = 1;
        fp = getenv("BT3_PRESENT_LOG") != NULL ? fopen(getenv("BT3_PRESENT_LOG"), "w") : NULL;
    }
    if (fp != NULL) {
        fprintf(fp, "%llu %c %u\n", (unsigned long long)(gpu_now() / 1000ull), kind, gPortVBlanks);
    }
}

/* How many pictures a tick is shown as: 1 = the game's own (30 a second), 2 = one in-between picture (60), 4 = three
   (120), 8 = seven (240). The setting "interp" is 0..3. */
static int interp_steps(void) {
    return gsInterp <= 0 ? 1 : gsInterp == 1 ? 2 : gsInterp == 2 ? 4 : 8;
}

static void interp_counts_restore(void) {
    int i;

    gsVertCount = sInterpSaved.verts;
    gsVuVertCount = sInterpSaved.vuVerts;
    gsVuIdxCount = sInterpSaved.vuIdx;
    gsVuUniCount = sInterpSaved.vuUni;
    gsDrawCount = sInterpSaved.draws;
    gsAnchor = sInterpSaved.anchor;
    gsSkipped = sInterpSaved.skipped;
    gsNative = sInterpSaved.native;
    for (i = 0; i < gsTargetCount && i < MAX_TARGETS; i++) {
        gsTargets[i].draws = sInterpSaved.tdraws[i];
    }
}

/* A machine that cannot show the asked number of pictures in the time of a tick gets fewer of them, or none: each
   in-between picture costs what a real one does, so asking for more than fit made the whole game run slowly (on
   an integrated GPU at 8x and "240": a picture every 186 ms, the fight at an eighth of its speed), and every
   in-between picture, its faults included, then stood for that long. sInterpCostNs: what showing one picture
   takes, smoothed; sInterpCap: the most pictures a 33 ms tick may have now (8, 4, 2 or 1). */
static uint64_t sInterpCostNs;
static int sInterpCap = 8;

static void interp_cost(uint64_t ns) {
    static int said;
    int was = sInterpCap;

    {   /* Not the first pictures of a run: they create the pipelines and load what the first screens need, and
           took long enough on any machine to switch the in-between pictures off for a moment and say so (seen in
           the user's log on a fast graphics card: "shows a picture in 12.0 ms" at the logos). */
        static unsigned seen;
        if (seen < 300) {
            seen++;
            return;
        }
    }
    if (ns > 100000000ull) { /* (one long pause, a load or a stall, does not count for more than this) */
        ns = 100000000ull;
    }
    sInterpCostNs = sInterpCostNs == 0 ? ns : (sInterpCostNs * 7 + ns) / 8;
    if (getenv("BT3_INTERP_NOCAP") != NULL) {
        return;
    }
    /* down when the pictures take more than 70% of the tick (the rest is the game's own work), up again when one
       step more would take less than half of it */
    while (sInterpCap > 1 && sInterpCostNs * (uint64_t)sInterpCap > 33366700ull * 7 / 10) {
        sInterpCap /= 2;
    }
    if (sInterpCap == was && sInterpCap < 8 && sInterpCostNs * (uint64_t)sInterpCap * 2 < 33366700ull / 2) {
        sInterpCap *= 2;
    }
    if (sInterpCap < was && sInterpCap < interp_steps() && !said) {
        said = 1;
        fprintf(stderr, "bt3: smooth motion: this machine shows a picture in %.1f ms; fewer in-between pictures are shown while that lasts\n",
                (double)sInterpCostNs / 1000000.0);
    }
}

/* Shows picture `step` of the tick's sInterpSteps: the list replayed `step / steps` of the way from the previous
   tick; the last one is the tick itself. The recorded list has to be in place (interp_counts_restore). */

// Keep the original lists for animation matching. Evaluate the final matrices
// independently for each presentation, after interpolation and before replay.
typedef float View4 __attribute__((vector_size(16)));
static inline View4 view4(const float*v){View4 a; memcpy(&a,v,16);return a;}
static inline View4 point4(const float*m,float x,float y,float z){
 return view4(m)*x+view4(m+4)*y+view4(m+8)*z+view4(m+12);
}
static int pair_outside(const GsDraw*d,const GsDraw*e){
 if(e->vu!=1 || d->native || e->native || d->first!=e->first || d->count!=e->count ||
    d->target!=e->target || d->tex_is_target || e->tex_is_target ||
    d->misc[1]!=0 || e->misc[1]!=0 || d->count<3 || d->count>384 ||
    (unsigned)d->uniform>=gsVuUniCount || (unsigned)e->uniform>=gsVuUniCount ||
    d->first+d->count>gsVuIdxCount)return 0;
 const Vu0Uniform *u=gsVuUni+d->uniform,*b=gsVuUni+e->uniform;
 if(u->misc[3]!=0 || b->misc[3]!=1 || memcmp(u,b,56*4) ||
    u->misc[0]!=b->misc[0]||u->misc[1]!=b->misc[1])return 0;
 unsigned sides=31,seen=0;
 for(unsigned i=0;i<d->count;i++){
  unsigned id=gsVuIdx[d->first+i];
  if(id>=gsVuVertCount)return 0;
  if(i && id==seen)continue;
  if(i>=3 && i%3!=2 && id==gsVuIdx[d->first+i-2])continue;
  seen=id;
  const float*v=gsVuVerts+id*12;
  View4 a=point4(u->boneA,v[0]-u->pivotA[0],v[1]-u->pivotA[1],v[2]-u->pivotA[2]);
  View4 c=point4(u->boneB,v[0]-u->pivotB[0],v[1]-u->pivotB[1],v[2]-u->pivotB[2]);
  View4 p=c*(1.f-v[3])+a*v[3];
  View4 q=point4(u->screen,p[0],p[1],p[2]);
  float w=q[3],x=q[0]-u->misc[0]*w,y=q[1]-u->misc[1]*w;
  float pad=16.f+fabsf(w)*48.f;
  sides&=(w< -2?16:0)|(x< -pad?1:0)|(x>1024.f*w+pad?2:0)|
         (y< -pad?4:0)|(y>1024.f*w+pad?8:0);
  if(!sides)return 0;
 }
 return sides!=0;
}
static void show_visible(void){
 static GsDraw*visible;
 GsDraw*original=gsDraws;
 unsigned count=gsDrawCount,start=0,n=0;
 if(count>=1300){
  if(!visible)visible=malloc(MAX_DRAWS*sizeof(*visible));
  if(visible)for(unsigned j=0;j+1<count;j++){
   if(original[j].vu!=1 || !pair_outside(original+j,original+j+1))continue;
   if(j>start){memcpy(visible+n,original+start,(j-start)*sizeof(*visible));n+=j-start;}
   j++;start=j+1;
  }
  if(start){
   if(count>start)memcpy(visible+n,original+start,(count-start)*sizeof(*visible));
   gsDrawCount=n+count-start;
   gsDraws=visible;
   if(Port_TerrainProfOn() && gGsFrame%60==0)
    fprintf(stderr,"bt3: visible frame=%u draws=%u omitted=%u\n",gGsFrame,count,count-gsDrawCount);
  }
 }
 sBackend->frameEnd();
 gsDraws=original;
}
static void interp_show(int step) {
    if (step < sInterpSteps) {
        Vu0Uniform *real = gsVuUni;
        Vtx *realVerts = gsVerts;
        float t = getenv("BT3_INTERP_T") != NULL ? (float)atof(getenv("BT3_INTERP_T")) : (float)step / (float)sInterpSteps;

        if (step > 1) {
            interp_build(t, 0); /* (the first was built to decide whether the tick can be blended at all) */
        }
        if (getenv("BT3_INTERP_STEPLOG") != NULL) {
            fprintf(stderr, "step %d of %d, t %.3f, frame %u\n", step, sInterpSteps, t, gGsFrame);
        }
        if (getenv("BT3_INTERP_3D") == NULL) { /* (BT3_INTERP_3D=1: the vertex programs' draws only, as the first prototype) */
            interp_build_verts(t);
            interp_wall(t);
            gsVerts = sInterpBlendVerts;
        }
        gsVuUni = sInterpBlend;
        if (getenv("BT3_INTERP_REALONLY") == NULL) { /* (testing: only the ticks' real pictures are shown, numbered as without in-between pictures) */
            uint64_t t0 = gpu_now();
            show_visible();
            interp_cost(gpu_now() - t0);
        } else {
            gsVertCount = gsVuVertCount = gsVuIdxCount = gsVuUniCount = gsDrawCount = 0; /* (as the back end leaves them) */
        }
        interp_wall_restore();
        gsVuUni = real;
        gsVerts = realVerts;
        interp_present_log('B');
        gInterpShown++;
    } else {
        interp_remember(); /* (only now: the in-between pictures were built from the previous tick's copy) */
        interp_wall_real();
        {
            uint64_t t0 = gpu_now();
            show_visible();
            interp_cost(gpu_now() - t0);
        }
        interp_wall_restore();
        interp_present_log('R');
        scale_apply();
        menu_labels_apply();
    }
}

/* The tick's pictures after the first. They are due at even distances over the tick (33.4 ms / steps), counted from
   when the first was shown: that is when the game had finished computing the tick, a millisecond or two after a
   vertical blank, so "at the next blank" came too early (measured with one in-between picture: 15 ms after it, then
   18 ms to the next). Called from Port_VBlank before it waits for the blank (`ahead` = what may be waited for here:
   the pictures that fall before the blank) and after (those at it).
   all = 1: the game is back with a new tick: what is left is dropped, except the tick's real picture. */
void GsGpu_InterpPump(int ahead_ms, int all) {
    if (sInterpNext == 0 || sBackend == NULL) {
        return;
    }
    if (gsDrawCount != 0 || gsVertCount != 0 || gsVuUniCount != 0) {
        /* the game drew before the tick's pictures were shown: its new draws would be mixed into the kept list */
        static int said;
        if (!said) {
            said = 1;
            fprintf(stderr, "bt3: interp: draws recorded before the tick's pictures were shown; they are dropped\n");
        }
        sInterpNext = 0;
        return;
    }
    while (sInterpNext != 0) {
        uint64_t due = sInterpBlendShown + (uint64_t)(sInterpNext - 1) * (sInterpTickNs / (uint64_t)sInterpSteps), now = gpu_now();

        if(due>lateCredit)due-=lateCredit;
        if(!all && sInterpSteps==2 && gsInterp==1 && due>recoverNs)due-=recoverNs;
        if(!all && ahead_ms==6 && gsInterp==1 && sInterpSteps==2 && sInterpSaved.draws>2000){
            extern int Port_PaceBehindUs(void);
            int behindUs=Port_PaceBehindUs();
            uint64_t advance=behindUs>4000?4000000ull:(uint64_t)behindUs*1000ull;
            if(due>advance)due-=advance;
        }
        due = due > sInterpBlendTook ? due - sInterpBlendTook : 0; /* (replaying the list takes that long again) */
        if (all) {
            sInterpNext = sInterpSteps;
        } else if (getenv("BT3_UNCAPPED") == NULL) {
            if (ahead_ms < 0) {
                /* before a vertical blank: only a picture that is shown and done with before the blank is due,
                   so that the blank (the game's clock: input, sound) is never made late */
                extern int Port_VBlankUsLeft(void);
                uint64_t left = (uint64_t)Port_VBlankUsLeft() * 1000ull, wait = now < due ? due - now : 0;
                if (wait + sInterpBlendTook + 700000ull > left) {
                    return;
                }
            } else if (now < due && due - now > (uint64_t)ahead_ms * 1000000ull) {
                return; /* not yet: at the next blank */
            }
            if (now < due) {
                SDL_DelayPrecise(due - now);
            }
        }
        if (sInterpNext == sInterpSteps && getenv("BT3_INTERP_ONLY") != NULL) {
            sInterpNext = 0; /* testing: only in-between pictures are shown (so a screenshot holds one) */
            interp_counts_restore();
            interp_remember();
            gsVertCount = gsVuVertCount = gsVuIdxCount = gsVuUniCount = gsDrawCount = 0;
            return;
        }
        interp_counts_restore();
        {
            int step = sInterpNext;
            sInterpNext = step == sInterpSteps ? 0 : step + 1;
            interp_show(step);
        }
    }
}

void GsGpu_InterpFlush(void) { /* (the name Port_VBlank knew it by) */
    GsGpu_InterpPump(6, 0);
}

/* ---- frame skipping ------------------------------------------------------------------------------------------
 * The game advances one step per picture and knows no other clock, so a machine that needs longer than a tick
 * to show a picture ran the game itself slowly. When the game is more than a vertical blank behind its grid as a
 * picture is finished, the NEXT tick is computed without being drawn (its drawing is left out the way a re-run
 * frame's is: GS_NO_PICTURE) and nothing is shown for it; the grid (plat_stub.c: a blank that is already due is
 * not waited for) then catches up. At most kSkipMax ticks in a row, so that something is shown at least every
 * fifth tick; a machine too slow for that slows down as before. Setting "frame_skip" (F1, Video), on by default.
 * Only helps where the showing is what takes the time (a weak graphics chip), not the computing. */
int gsSkipFrame;
static int sSkipOn = -1, sSkipRun;
static unsigned sSkipped; /* (BT3_GS_VERBOSE) */

int GsDraw_FrameSkip(void) {
    if (sSkipOn < 0) {
        sSkipOn = getenv("BT3_FRAME_SKIP") != NULL ? atoi(getenv("BT3_FRAME_SKIP")) != 0 : Port_Setting("frame_skip", 1) != 0;
    }
    return sSkipOn;
}

void GsDraw_FrameSkipSet(int on) {
    sSkipOn = on != 0;
    Port_SettingSave("frame_skip", sSkipOn);
}

static void skip_decide(void) {
    extern int Port_PaceBehindUs(void);        /* plat_stub.c */
    extern volatile int gPortNetWindowClose;   /* (any picture the settings or online window waits for is shown) */
    extern int gPortOverlayOpen;
    int behind = Port_PaceBehindUs();
    int limit=(int)(Port_BlankNs()/1000ull);
    recoverNs=0;
    if(gsInterp==1 && sInterpSteps==2 && sInterpNext==2 && sInterpSaved.draws>2000 &&
       sInterpCostNs<10000000ull && !sSkipRun){
      /* Recover by shortening only the wait, retaining both pictures. */
      int late=behind>0?behind:0;
      recoverNs=late>6000?3000000ull:(uint64_t)late*500ull;
      if(behind>limit) recoverNs=8500000ull;
      limit+=limit;
      if(sInterpCostNs<8500000ull)limit+=limit/4;
    }
    int skip = GsDraw_FrameSkip() && getenv("BT3_UNCAPPED") == NULL && getenv("BT3_SHOT") == NULL && !gPortOverlayOpen &&
               behind > limit && sSkipRun < 4;

    if (getenv("BT3_SKIP_FORCE") != NULL) { /* testing: every other tick is left out, whatever the clock says */
        skip = sSkipRun == 0;
    }

    (void)gPortNetWindowClose;
    sSkipRun = skip ? sSkipRun + 1 : 0;
    sSkipped += (unsigned)skip;
    gsSkipFrame = skip;
    if (getenv("BT3_GS_VERBOSE") != NULL && gGsFrame % 120 == 0 && sSkipped != 0) {
        fprintf(stderr, "skip: %u ticks were not shown in the last 120 pictures (the game was %d.%d ms behind just now)\n", sSkipped, behind / 1000, behind / 100 % 10);
        sSkipped = 0;
    }
}

/* Reclaim cold textures gradually even if the table never fills. The original
   full-table path remains the emergency fallback for a single busy frame. */
static void trim_idle_textures(unsigned frame) {
    static unsigned checked;
    /* Drain large backlogs in smaller intervals without evicting younger textures. */
    unsigned interval=gsTexCount>1024?6u:30u;
    if (frame - checked < interval) return;
    checked = frame;
    int kept = 0, dropped = 0;
    uint64_t pixels = 0;
    for (int i = 0; i < gsTexCount; i++) {
        Tex *t = &sTex[i];
        unsigned age = frame - t->last;
        /* Ignore future stamps after a rewind. Never retire an in-flight draw. */
        if (dropped < 64 && age > 300u && age < 0x80000000u) {
            pixels += (uint64_t)t->rw * t->rh;
            sBackend->texDestroy(t->tex);
            dropped++;
        } else {
            if (kept != i) sTex[kept] = *t;
            kept++;
        }
    }
    if (!dropped) return;
    gsTexCount = kept;
    sLast = NULL;
    memset(sTexBucket, 0, sizeof(sTexBucket));
    for (int i = 0; i < kept; i++) {
        uint32_t h = tex_bucket(sTex[i].tex0, sTex[i].texa, sTex[i].gen);
        while (sTexBucket[h]) h = (h + 1) & (TEX_BUCKETS - 1);
        sTexBucket[h] = (uint16_t)(i + 1);
    }
    if (getenv("BT3_HEAPCHK"))
        fprintf(stderr,"bt3: trim frame=%u retired=%d pixels=%llu live=%d\n",
                frame,dropped,(unsigned long long)pixels,kept);
}

void GsGpu_FrameEnd(void) {
    terrain_prof_frame();
    if(gravelCount)order_gravel();sPassValid=0;sRimViews=0;sTerrainWallsViews=0;sLiquidViews=0;sLiquidPass=0;
    if(sTerrainCache.valid){TdState t;if(!Port_TerrainSnapshot(&t))TC_Clear(&sTerrainCache);}
    if (gPortResim) { /* a frame that is only being re-run: nothing was recorded, nothing is shown */
        return;
    }
    if (gsSkipFrame) {
        /* A skipped tick: nothing was recorded. The tick before's last pictures, if any are still waiting, are
           shown now (its real one); nothing can be blended over the gap, so the next tick has no in-between
           picture. */
        if (sInterpNext != 0) {
            GsGpu_InterpPump(0, 1);
        }
        sInterpPrevCount = 0;
        sInterpPrevPrimCount = 0;
        gsVertCount = gsVuVertCount = gsVuIdxCount = gsVuUniCount = gsDrawCount = 0;
        skip_decide();
        return;
    }
    uint64_t t0 = gpu_now();
    if (sBackend != NULL) {
        int i;

        if (sInterpNext != 0) { /* (pictures still waiting: the game did not reach its vertical blanks in between) */
            uint32_t verts = gsVertCount, vuVerts = gsVuVertCount, vuIdx = gsVuIdxCount, vuUni = gsVuUniCount, draws = gsDrawCount;
            /* cannot happen in the order the game works in (the list of the new tick is complete here); if it does,
               the old tick's pictures are gone with its list */
            if (verts != 0 || vuVerts != 0 || vuIdx != 0 || vuUni != 0 || draws != 0) {
                sInterpNext = 0;
            }
        }
        if (gsInterp < 0) {
            gsInterp = getenv("BT3_INTERP") != NULL ? atoi(getenv("BT3_INTERP")) : Port_Setting("interp", 0);
            gsInterp = gsInterp < 0 ? 0 : gsInterp > 3 ? 3 : gsInterp;
            sInterpPrev = malloc(MAX_VU_UNIFORMS * sizeof(Vu0Uniform));
            sInterpBlend = malloc(MAX_VU_UNIFORMS * sizeof(Vu0Uniform));
            sInterpPrevSig = malloc(MAX_VU_UNIFORMS * sizeof(uint32_t));
            sInterpSig = malloc(MAX_VU_UNIFORMS * sizeof(uint32_t));
            sInterpPrevVerts = malloc(MAX_VERTS * sizeof(Vtx));
            sInterpBlendVerts = malloc(MAX_VERTS * sizeof(Vtx));
            sInterpPrevPrims = malloc(INTERP_MAX_PRIMS * sizeof(InterpPrim));
            sInterpPrims = malloc(INTERP_MAX_PRIMS * sizeof(InterpPrim));
            sInterpPrimUsed = malloc(INTERP_MAX_PRIMS);
        }
        {
            /* A scene the game shows at 60 a second (one vertical blank per picture: menus, the character select) has
               half the time per tick and needs half the pictures: none at "60", one at "120". How many blanks this
               tick will last is taken from the last one. */
            extern unsigned gPortVBlanks;
            unsigned blanks = gPortVBlanks - sInterpLastBlank;
            sInterpLastBlank = gPortVBlanks;
            blanks = blanks < 1 ? 1 : blanks > 2 ? 2 : blanks;
            sInterpSteps = (interp_steps() < sInterpCap ? interp_steps() : sInterpCap) * (int)blanks / 2;
            sInterpTickNs = (uint64_t)blanks * Port_BlankNs();
        }
        if (gsInterp > 0) {
            interp_signatures(sInterpSig);
            sInterpPrimCount = interp_prims(sInterpPrims);
        }
        if (gsInterp > 0 && sInterpSteps > 1 && interp_build(getenv("BT3_INTERP_T") != NULL ? (float)atof(getenv("BT3_INTERP_T")) : 1.0f / (float)sInterpSteps, 1)) {
            uint64_t before;

            sInterpSaved.verts = gsVertCount;
            sInterpSaved.vuVerts = gsVuVertCount;
            sInterpSaved.vuIdx = gsVuIdxCount;
            sInterpSaved.vuUni = gsVuUniCount;
            sInterpSaved.draws = gsDrawCount;
            sInterpSaved.anchor = gsAnchor;
            sInterpSaved.skipped = gsSkipped;
            sInterpSaved.native = gsNative;
            for (i = 0; i < gsTargetCount && i < MAX_TARGETS; i++) {
                sInterpSaved.tdraws[i] = gsTargets[i].draws;
            }
            before = gpu_now();
            interp_show(1); /* the first in-between picture; the others and the real one follow (GsGpu_InterpPump) */
            sInterpBlendShown = gpu_now();
            lateCredit=0;
            if(sInterpSteps==2 && gsInterp==1 && sInterpSaved.draws>2000 && lastMidpoint &&
               sInterpBlendShown>lastMidpoint+sInterpTickNs && sInterpBlendShown<lastMidpoint+2*sInterpTickNs){
                uint64_t debt=sInterpBlendShown-lastMidpoint-sInterpTickNs;
                lateCredit=debt>4000000ull?2000000ull:debt/2;
            }
            lastMidpoint=sInterpBlendShown;
            sInterpBlendTook = sInterpBlendShown - before;
            if(sInterpSteps==2 && gsInterp==1 && sInterpSaved.draws>2000){
                uint64_t estimate=(sInterpCostNs*3+sInterpBlendTook)/4;
                sInterpBlendTook=estimate>7000000ull?7000000ull:estimate;
            }else if(sInterpBlendTook>4000000ull)sInterpBlendTook=4000000ull;
            sInterpNext = 2;
            if (getenv("BT3_INTERP_LOG") != NULL && (gInterpTicks++ % 300) == 299) {
                fprintf(stderr, "interp: %u in-between pictures shown, %u ticks without; blocks: %u blended, %u not\n", gInterpShown, gInterpSkipped, gInterpPaired, gInterpUnpaired);
                fprintf(stderr, "interp:   of those without a partner, %u moved with the camera\n", gInterpCamera);
                fprintf(stderr, "interp:   effects and 2D: %u triangles, %u moved, %u still; not paired: %u new kind, %u too far, %u other texture piece, %u none free\n",
                        gInterpTris, gInterpTrisBlended, gInterpWhy[3], gInterpWhy[0], gInterpWhy[1], gInterpWhy[2], gInterpWhy[4]);
                fprintf(stderr, "interp:   pieces moved by the camera's change: %u, of them of kinds that stand still: %u\n", gInterpTrisCamera, gInterpStatic);
                gInterpStatic = 0;
                fprintf(stderr, "interp:   ticks where the camera's way went through the scenery: %u; cuts: %u\n", gInterpThrough, gInterpCuts);
                gInterpTrisCamera = 0;
                memset(gInterpWhy, 0, sizeof(gInterpWhy));
                gInterpPaired = gInterpUnpaired = gInterpCamera = gInterpTris = gInterpTrisBlended = 0;
            }
        } else {
            uint64_t t1;
            if (gsInterp > 0) {
                interp_remember();
                gInterpSkipped++;
            }
            t1 = gpu_now();
            show_visible();
            interp_cost(gpu_now() - t1);
            lastMidpoint=0;interp_present_log('S');
            scale_apply();
            menu_labels_apply();
        }
    }
    if (sBackend) trim_idle_textures(gGsFrame);
    gGpuEndNs += gpu_now() - t0;
    skip_decide();
}

extern void __real_Port_TerrainConfigure(int,int);
extern int __real_Port_TerrainImpact(void*);
extern int __real_Port_TerrainCharge(void*,int);

void __wrap_Port_TerrainConfigure(int stage,int enabled){
 if(stage!=pit_stage || !enabled)pit_deep_seen=0;
 pit_stage=stage;
 if(stage==8||stage==39)enabled=0;
 __real_Port_TerrainConfigure(stage,enabled && Port_Setting("match_craters",1));
}
/* Limit at event creation, before both the collision and drawing snapshots.
   Enlarging the stage does not enlarge a fighter or the follow camera. */
static float pit_limit(TdEvent *e,int impact){
 int stage=pit_stage,mat=Port_TerrainGetMaterial(stage);
 if(mat<0)for(int i=0;i<(int)(sizeof(sGcGroundProfiles)/sizeof(*sGcGroundProfiles));i++)
  if(sGcGroundProfiles[i].stage==stage){mat=sGcGroundProfiles[i].material;break;}
 float cap=mat==2?5.f:mat==4?5.5f:(mat==6||mat==8)?6.f:mat==3?7.f:8.f;
 switch(stage){
  case 12:e->r=fminf(e->r,Port_Setting("map_scale_profile",0)==2?68.f:44.f);cap=7.f;break;
  case 50:e->r=fminf(e->r,34.f);cap=3.f;break;
  case 43:e->r=fminf(e->r,82.f);cap=4.5f;break;
  case 16:cap=2.25f;break;
  case 48:e->r=fminf(e->r,20.f);cap=3.2f;break;
  case 35:case 36:case 38:e->r=fminf(e->r,stage==38?42.f:112.f);cap=stage==38?4.f:7.f;break;
  case 45:case 47:
   /* Native hard paving imposes a minimum of 0.26 times radius. */
   if(!e->kind && fabsf(e->ay)<5.f)e->r=fminf(e->r,19.f);
   cap=5.f;break;
  case 4:case 27:cap=4.f;break;
 }
 /* The technique already supplies its physical depth. Preserve the
    envelope on supported terrain, without amplifying weak hits or charge. */
 if(impact)switch(stage){
 case 0:case 1:case 2:case 6:case 7:case 9:case 11:case 13:
 case 14:case 17:case 18:case 19:case 20:case 21:case 22:case 23:case 24:
 case 25:case 26:case 28:case 29:case 30:case 31:case 32:case 34:
 case 35:case 36:case 40:case 44:case 46:case 49:
    cap=fmaxf(cap,fminf(e->kind?60.f:240.f,e->r*(e->kind?.5f:.4f)));
    break;
 }
 e->depth=fminf(e->depth,cap);
 return cap;
}
int __wrap_Port_TerrainImpact(void*event){
 TdEvent e=*(TdEvent*)event;
 if(!isfinite(e.depth)||!isfinite(e.r)||e.depth<=0||e.r<3)return 0;
 if(pit_stage==16){
  if(e.kind || fabsf(e.ay)>3.f)return 0;
  e.r=fminf(e.r,fminf(84.f,112.f-hypotf(e.ax,e.az)));
  if(e.r<5.f)return 0;
  e.depth=fminf(e.depth,e.r*.047f);
 }
 if(!e.kind && (pit_stage==35||pit_stage==36||pit_stage==38||pit_stage==48))
  e.depth=fminf(e.depth,e.r*(pit_stage==48?.16f:.23f));
 float cap=pit_limit(&e,1);
 if(!e.kind){
  TdState t;
  if(Port_TerrainSnapshot(&t))for(int i=0;i<t.count;i++){
   const TdScar *c=t.scars+i;
   float y=c->ay+c->sx*(e.ax-c->ax)+c->sz*(e.az-c->az);
   if(td_dist2(c,e.ax,e.az)<.8f*c->r*c->r && e.ay>=y-4 && e.ay<=y+c->depth+8){
    float budget=(cap-c->depth)/.35f;
    if(budget<=.01f)return 0;
    e.depth=fminf(e.depth,budget);
    if((pit_stage==45||pit_stage==47)&&fabsf(e.ay)<5 && e.r*.26f>budget)return 0;
    break;
   }
  }
 }
 int accepted=__real_Port_TerrainImpact(&e);
 if(accepted && e.depth>8.f)pit_deep_seen=1;
 return accepted;
}
int __wrap_Port_TerrainCharge(void*event,int step){
 if(pit_stage==16)return 0;
 TdEvent e=*(TdEvent*)event;
 if(!isfinite(e.depth)||!isfinite(e.r))return 0;
 pit_limit(&e,0);
 if(step==1 && e.r==20.f)e.r=0x1.400002p+4f;
 return __real_Port_TerrainCharge(&e,step);

}



/* This query gates only the old flat stamp in Port_GroundChargeDraw.
 * A disabled crater must not be replaced by a flat imitation. */
extern int __real_Port_TerrainHasScar(void*);
int __wrap_Port_TerrainHasScar(void*point){
 if(pit_stage==8 || pit_stage==39 || !Port_Setting("match_craters",1))return 1;
 return __real_Port_TerrainHasScar(point);
}

/* Eye and target copied to a local buffer, no edits to the chase integrator. */
void Port_PitEye(float *v){
 TdState t;
 if(!pit_deep_seen || !Port_TerrainSnapshot(&t))return;
 float tx=v[3],ty=v[4],tz=v[5],dx=v[0]-tx,dy=v[1]-ty,dz=v[2]-tz;
 float len=sqrtf(dx*dx+dz*dz),lift=0.f;
 if(!(len>2.f))return;
 for(int i=0;i<t.count;i++){
  const TdScar *c=t.scars+i;
  if(c->depth<=8.f)continue;
  float range=c->r+len;
  float dist2=td_dist2(c,tx,tz);
  if(dist2>range*range)continue;
  int inside=dist2<=c->r*c->r;
  float base=c->ay+c->sx*(tx-c->ax)+c->sz*(tz-c->az);
  float slope=dy-c->sx*dx-c->sz*dz;
  float rel=ty-base;
  if(rel+fmaxf(slope,0.f)<-c->depth*.15f-2.f || rel>c->depth+3.f)continue;
  int steps=(int)fminf(24.f,6.f+len*10.f/c->r);
  for(int j=1;j<=steps;j++){
   float u=(float)j/steps,px=tx+u*dx,pz=tz+u*dz;
   if(!inside && td_dist2(c,px,pz)>c->r*c->r)continue;
   float need=rel+(slope-lift)*u+2.f+3.f*u;
   if(need < -.14f*c->depth)continue;
   float depth=TD_Depth(c,px,pz);
   if(depth<0.f)need+=fminf(4.f,-depth)*u;
   need-=depth;
   if(need>0.f)lift+=need/u;
  }
 }
 if(lift>0.f){
  lift=fminf(lift,len*1.5f);
  v[6]=atan2f(dy-lift,len)-atan2f(dy,len);
  v[1]-=lift;

 }
}
int Port_PitAnchor(float *pt){
 TdState t;
 if(!pit_deep_seen || !Port_TerrainSnapshot(&t))return 0;
 for(int i=0;i<t.count;i++){
  const TdScar *c=t.scars+i;
  if(c->depth<=8.f || td_dist2(c,pt[0],pt[2])>=c->r*c->r)continue;
  float delta=pt[1]-(c->ay+c->sx*(pt[0]-c->ax)+c->sz*(pt[2]-c->az));
  if(delta>0.f && delta<=c->depth+5.f)return 1;
 }
 return 0;
}
/* Resolve only the six visual charge sites. The engine object identifies the
   loaded model, which may belong to a different entry. Use the same active
   member as BtlCharApi_GetCostume, including after a swap or transformation. */
extern int BtlCharApi_GetChara(int);
extern unsigned BtlChar_FindByObjId(int);
extern unsigned BtlMember_GetActive(void*);
extern long long Port_CharaPowerValue(int,int);
extern int Port_ModSelectCostumeOk(int,int),Port_Beta8ResolveFile(int,int,int,int,int),Port_Beta8CharacterForModel(int);
static void ki_audit(void){
 for(int i=0;i<1024;i++)for(int s=0;s<8;s++)if(Port_ModSelectCostumeOk(i,s)){
  for(int m=0;m<2;m++){
   int f=Port_Beta8ResolveFile(i,s,m,0,0x590+i*10+s+m*4);
   int model=Port_Beta8CharacterForModel(f);
   if(model<0)model=(f-0x590)/10;
   fprintf(stderr,"ki-slot %d %d %d %d %lld %lld\n",i,s,m,model,model>=0&&model<1024?Port_CharaPowerValue(model,s):0LL,Port_CharaPowerValue(i,s));
  }
 }
}
int Port_KiVisualChara(int obj){
 unsigned chr=BtlChar_FindByObjId(obj);
 unsigned member=chr?BtlMember_GetActive((void*)(uintptr_t)chr):0;
 int id;
 if(!member)return BtlCharApi_GetChara(obj);
 memcpy(&id,(void*)(uintptr_t)member,sizeof(id));
 if(id<0)return BtlCharApi_GetChara(obj);
 static int audit=-1;
 if(audit<0){const char *v=getenv("BT3_KI_AUDIT");audit=v?atoi(v):0;if(audit==2)ki_audit();}
 if(audit && (unsigned)obj<12){
  static int seen[12],last[12],cost[12];
  int suit;memcpy(&suit,(void*)(uintptr_t)(member+4),4);
  if(!seen[obj]||last[obj]!=id||cost[obj]!=suit){
   int model=BtlCharApi_GetChara(obj);
   fprintf(stderr,"ki-id obj=%d id=%d suit=%d model=%d before=%lld now=%lld\n",obj,id,suit,model,Port_CharaPowerValue(model,suit),Port_CharaPowerValue(id,suit));
   seen[obj]=1;last[obj]=id;cost[obj]=suit;
  }
 }
 return id;
}
