#include "ultimate_deck.h"
/*
 * Graphics Synthesizer, Vulkan back end (SDL3 GPU API: Vulkan on Linux and Android, Direct3D 12 / Metal elsewhere).
 *
 * gs_draw.c still records the frame (every primitive as a GsDraw, the vertices, the decoded textures); this
 * file owns the GPU objects and at the end of the frame uploads what is new, replays the recorded list on
 * the GPU, presents it, draws the settings window over it and writes the screenshots.
 *   render targets   one per GS frame-buffer address in use, GS_W x GS_H GS pixels at SCALE times the PS2's
 *                    resolution, each with its own depth buffer; the colour / aux / depth attachments of
 *                    gsTargets[i] live in sTgCol / sTgAux / sTgDep[i]
 *   textures         made from what gs_draw.c decoded, uploaded in the copy pass of the frame that needed them
 *   blending         the key gs_draw.c built out of the GS alpha register (bits 0..8) back into SDL blend
 *                    factors; the rest of the key (depth, topology, write mask, vertices) is in the same
 *                    pipeline creation call
 *   alpha            1.0 = 0x80, so that "source alpha" blending needs no extra scaling
 * Not handled yet: a target sampled while it is being drawn to, region clamp / repeat, destination-alpha tests,
 * frame-buffer masks, 16-bit targets' precision.
 */
#include <SDL3/SDL.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "gs_internal.h"
#include "gs_draw.h"
#include "shaders.h" /* generated: kGsVertSpv, kGsFragSpv */
#include "ui.h"

extern int Port_Setting(const char *name, int def); /* plat_settings.c: the saved settings */
extern int Port_AspectMilli(void);

static SDL_Window *sWindow; /* the shared window (GsDraw_WindowCreate) */
/* BT3_GPU_OFFSCREEN=1 (testing): the card draws, no window is ever shown: the picture goes to a texture of our own.
   Runs the whole back end, the interface on it included, with SDL_VIDEODRIVER=dummy. */
static SDL_GPUTexture *sOffTex;
static int gpu_offscreen(void) { return getenv("BT3_GPU_OFFSCREEN") != NULL; }
SDL_GPUTextureFormat GsGpu_ScreenFormat(SDL_GPUDevice *dev, SDL_Window *w) {
    return gpu_offscreen() ? SDL_GPU_TEXTUREFORMAT_B8G8R8A8_UNORM : SDL_GetGPUSwapchainTextureFormat(dev, w);
}
static SDL_GPUDevice *sDev;
static unsigned txNew,txDrop,txFail,reads,uploadBytes,peakGeometry,frameTicks;
static Uint32 capacity[3];
static int traceGPU;
static bool reserve_upload(SDL_GPUTransferBuffer **slot,int stream,Uint32 need,Uint32 ceiling) {
    if(need>ceiling)return false;
    if(need<=capacity[stream])return true;
    Uint32 size=262144;
    while(size<need)size*=2;
    SDL_GPUTransferBufferCreateInfo info;
    SDL_zero(info);
    info.usage=SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD;
    info.size=size<ceiling?size:ceiling;
    SDL_GPUTransferBuffer *next=SDL_CreateGPUTransferBuffer(sDev,&info);
    if(!next)return false;
    if(*slot)SDL_ReleaseGPUTransferBuffer(sDev,*slot);
    *slot=next;
    capacity[stream]=info.size;
    return true;
}
static SDL_GPUTextureFormat sDepthFormat = SDL_GPU_TEXTUREFORMAT_D32_FLOAT;
static int sShadowStencil;
static SDL_GPUShader *sVs, *sFs, *sFsNz; /* (Nz: gs.frag without its depth output, key bit 23) */
static SDL_GPUBuffer *sVbuf;
static SDL_GPUTransferBuffer *sVxfer;
static SDL_GPUSampler *sSamplers[16]; /* bit 0 filtered, bit 1 / 2 clamped in u / v, bit 3 with the smaller copies (mip levels) */
static SDL_GPUTexture *sWhite;
static SDL_GPUGraphicsPipeline *sOutlinePipe, *sKeyPipe;
/* The modern look pass (native effect 6, shaders/grade.frag; gs_draw.c grade_add): its pipeline and the copy of
   the picture it reads, and the scene's average colour followed slowly (avg.frag) for its colour balance. */
static SDL_GPUGraphicsPipeline *sGradePipe, *sAvgPipe;
static SDL_GPUTexture *sGradeCopy, *sBalance; /* (the copy has mipmaps; sBalance: 1 x 1) */
static SDL_GPUSampler *sGradeSampler;         /* linear, between mipmaps too */
static Uint32 sGradeW, sGradeH, sGradeLevels;
static int sBalanceFresh = 1;
static SDL_GPUTexture *sFbTex[2]; /* pictures uploaded into the two display buffers (movies) */
static SDL_GPUShader *sFxVs, *sDclutFs;
static SDL_GPUTexture *sDateCopy; /* the alpha bytes as they were before a run of draws that test them (TEST.DATE) */
static SDL_GPUTexture *sAuxCopy;  /* the alpha bytes, copied so that a pass can read them while it writes them */
/* The attachments of gsTargets[i]: what the shared table holds is GS state only, this is the GPU side of it. */
static SDL_GPUTexture *sTgCol[MAX_TARGETS], *sTgAux[MAX_TARGETS], *sTgDep[MAX_TARGETS];
static SDL_GPUBuffer *sVuVbuf;
static SDL_GPUTransferBuffer *sVuXfer;
static SDL_GPUBuffer *sVuIbuf;          /* gsVuIdx */
static SDL_GPUTransferBuffer *sVuIXfer;
static SDL_GPUShader *sVu0Vs, *sVu4Vs, *sVu6Vs;

typedef struct Pipe {
    uint32_t key;
    SDL_GPUGraphicsPipeline *p;
} Pipe;
static Pipe sPipes[1024];
static int sPipeCount;

/* textures created this frame, to upload in the copy pass */
#define MAX_PENDING 4096
static struct { SDL_GPUTexture *tex; uint32_t w, h; uint32_t *px; uint32_t bytes, level; /* bytes 0: w * h * 4 */ } sPending[MAX_PENDING];
static int sPendingCount;

static uint64_t gpu_now(void) { return SDL_GetTicksNS(); }

#ifdef __APPLE__ /* Metal: the shaders as MSL (undefined.py translates the SPIR-V with spirv-cross, entry point main0) */
#define SHADER_FORMAT SDL_GPU_SHADERFORMAT_MSL
#define SHADER_ENTRY "main0"
#define SHADER_CODE(name) name##Msl, sizeof(name##Msl) - 1
#else
#define SHADER_FORMAT SDL_GPU_SHADERFORMAT_SPIRV
#define SHADER_ENTRY "main"
#define SHADER_CODE(name) name##Spv, sizeof(name##Spv)
#endif
static SDL_GPUShader *shader(const unsigned char *code, size_t size, SDL_GPUShaderStage stage, int samplers, int ubos) {
    SDL_GPUShaderCreateInfo ci;
    SDL_zero(ci);
    ci.code = code;
    ci.code_size = size;
    ci.entrypoint = SHADER_ENTRY;
    ci.format = SHADER_FORMAT;
    ci.stage = stage;
    ci.num_samplers = (Uint32)samplers;
    ci.num_uniform_buffers = (Uint32)ubos;
    return SDL_CreateGPUShader(sDev, &ci);
}

static void pipelines_preload(void);

/* The two helper textures of the alpha bytes, as large as a render target. */
static void copies_create(void) {
    SDL_GPUTextureCreateInfo ci;
    SDL_zero(ci);
    ci.type = SDL_GPU_TEXTURETYPE_2D;
    ci.format = SDL_GPU_TEXTUREFORMAT_R8_UNORM;
    ci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET;
    ci.width = GS_W * SCALE;
    ci.height = GS_H * SCALE;
    ci.layer_count_or_depth = 1;
    ci.num_levels = 1;
    sAuxCopy = SDL_CreateGPUTexture(sDev, &ci);
    sDateCopy = SDL_CreateGPUTexture(sDev, &ci);
}

/* --- the attachments of the shared targets ------------------------------------------------------------ */

static void target_ensure(int i) {
    SDL_GPUTextureCreateInfo ci;
    SDL_zero(ci);
    ci.type = SDL_GPU_TEXTURETYPE_2D;
    ci.format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
    ci.usage = SDL_GPU_TEXTUREUSAGE_COLOR_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER;
    ci.width = GS_W * SCALE;
    ci.height = GS_H * SCALE;
    ci.layer_count_or_depth = 1;
    ci.num_levels = 1;
    sTgCol[i] = SDL_CreateGPUTexture(sDev, &ci);
    ci.format = SDL_GPU_TEXTUREFORMAT_R8_UNORM;
    sTgAux[i] = SDL_CreateGPUTexture(sDev, &ci);
    sTgDep[i] = NULL;
}

/* A target kept solely for a cross-fade is copied and sampled in color.
   Defer its full-size depth/stencil until the first draw or depth read. */
static SDL_GPUTexture *ensure_depth(int i) {
    SDL_GPUTextureCreateInfo ci;
    if (sTgDep[i]) return sTgDep[i];
    SDL_zero(ci);
    ci.type = SDL_GPU_TEXTURETYPE_2D;
    ci.width = GS_W * SCALE;
    ci.height = GS_H * SCALE;
    ci.layer_count_or_depth = 1;
    ci.num_levels = 1;
    ci.format = sDepthFormat;
    ci.usage = SDL_GPU_TEXTUREUSAGE_DEPTH_STENCIL_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER; /* the depth effects read it */
    sTgDep[i] = SDL_CreateGPUTexture(sDev, &ci);
    if (getenv("BT3_HEAPCHK")) fprintf(stderr, "bt3: depth slot=%d page=%u ok=%d\n", i, gsTargets[i].fbp, sTgDep[i]!=NULL);
    return sTgDep[i];
}

static void target_drop(int i) {
    SDL_ReleaseGPUTexture(sDev, sTgCol[i]);
    SDL_ReleaseGPUTexture(sDev, sTgAux[i]);
    if (sTgDep[i]) SDL_ReleaseGPUTexture(sDev, sTgDep[i]);
    sTgCol[i] = sTgAux[i] = sTgDep[i] = NULL;
}

static GsTex target_color(int i) { return (GsTex)(uintptr_t)sTgCol[i]; }
static GsTex target_aux(int i) { return (GsTex)(uintptr_t)sTgAux[i]; }
static GsTex target_depth(int i) { return (GsTex)(uintptr_t)ensure_depth(i); }

/* --- textures ------------------------------------------------------------------- */

/* The format a texture pack's replacement can be in (gs_draw.h's GS_TEXFMT_*), as SDL GPU wants it. */
static const SDL_GPUTextureFormat kTexFormat[4] = {SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM, SDL_GPU_TEXTUREFORMAT_BC1_RGBA_UNORM,
                                                   SDL_GPU_TEXTUREFORMAT_BC2_RGBA_UNORM, SDL_GPU_TEXTUREFORMAT_BC3_RGBA_UNORM};

/* Makes a texture object; the levels' pixels come with tex_upload (the copy pass uploads them). 0 = unsupported. */
static GsTex tex_create(uint32_t w, uint32_t h, int format, int levels) {
    SDL_GPUTextureCreateInfo ci;
    SDL_GPUTexture *tex;

    if (!SDL_GPUTextureSupportsFormat(sDev, kTexFormat[format & 3], SDL_GPU_TEXTURETYPE_2D, SDL_GPU_TEXTUREUSAGE_SAMPLER)) {
        return 0;
    }
    SDL_zero(ci);
    ci.type = SDL_GPU_TEXTURETYPE_2D;
    ci.format = kTexFormat[format & 3];
    ci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER;
    ci.width = w;
    ci.height = h;
    ci.layer_count_or_depth = 1;
    ci.num_levels = (Uint32)(levels < 1 ? 1 : levels);
    tex = SDL_CreateGPUTexture(sDev, &ci);
    if(tex)txNew++;else txFail++;
    return (GsTex)(uintptr_t)tex;
}

/* Queues a level's pixels for the copy pass (which frees them). Takes ownership of `px`; 0 = dropped. */
static int tex_upload(GsTex handle, int level, uint32_t w, uint32_t h, int format, const void *px, uint32_t bytes) {
    (void)format; /* a Vulkan texture is made with its format; the pixels arrive as they are */
    if (!handle || !px || sPendingCount == MAX_PENDING) {
        free((void *)px);
        return 0;
    }
    sPending[sPendingCount].tex = (SDL_GPUTexture *)(uintptr_t)handle;
    sPending[sPendingCount].w = w;
    sPending[sPendingCount].h = h;
    sPending[sPendingCount].px = (uint32_t *)px;
    sPending[sPendingCount].bytes = bytes;
    sPending[sPendingCount].level = (uint32_t)level;
    if(traceGPU)uploadBytes+=bytes?bytes:w*h*4;
    sPendingCount++;
    return 1;
}

static void tex_destroy(GsTex tex) {
    /* Round 105 (crash 21-12 17:04 in SDL_UploadToGPUTexture from upload_pending_group, reading 0xFFFF...): a texture
       let go while its pixels still waited for the copy pass was then written to. With turbo auto battles the
       frames without a picture let the queue live longer, so a texture was made and dropped before its upload.
       Its waiting uploads go with it. */
    int i, n = 0;
    if (!tex) return;
    for (i = 0; i < sPendingCount; i++) {
        if (sPending[i].tex == (SDL_GPUTexture *)(uintptr_t)tex) { free(sPending[i].px); continue; }
        if (n != i) sPending[n] = sPending[i];
        n++;
    }
    sPendingCount = n;
    txDrop++;
    SDL_ReleaseGPUTexture(sDev, (SDL_GPUTexture *)(uintptr_t)tex);
}

static int tex_slots_left(void) { return MAX_PENDING - sPendingCount; }

static GsTex white_tex(void) { return (GsTex)(uintptr_t)sWhite; }

/* gsScale just changed: the shared table is emptied after this returns; every attachment and helper sized
   to the old resolution is dropped here and the helpers are made again at the new size. */
static void scale_changed(void) {
    int i;
    SDL_WaitForGPUIdle(sDev);
    for (i = 0; i < gsTargetCount; i++) {
        target_drop(i);
    }
    SDL_ReleaseGPUTexture(sDev, sAuxCopy);
    SDL_ReleaseGPUTexture(sDev, sDateCopy);
    copies_create();
}

/* The settings window (F1, ui.cpp) and the shared window it lives in are gs_draw.c's: what the user changes
   there reaches this back end through gsScale, gsFxOff and gsGlowPercent. */

/* --- pipelines ---------------------------------------------------------------------------------- */

/* Where the keys of the pipelines the game has used are remembered between runs. Creating a pipeline takes the
   driver 2 to 10 ms (measured: 46 ms for the ten of the first stage frame), so the known ones are made at start. */
static const char *pipeline_file(void) {
    return getenv("BT3_PIPELINES") != NULL ? getenv("BT3_PIPELINES") : "bt3_pipelines.txt";
}

/* The blend state of a key made by gs_draw.c's blend_key (bits 0..8: enabled, k source, k destination, C). */
static void blend_from_key(uint32_t bkey, SDL_GPUColorTargetBlendState *b) {
    int k[2] = {(int)((bkey >> 1) & 7), (int)((bkey >> 4) & 7)}, C = (int)((bkey >> 7) & 3), i;
    SDL_GPUBlendFactor fc = C == 0 ? SDL_GPU_BLENDFACTOR_SRC_ALPHA : C == 1 ? SDL_GPU_BLENDFACTOR_DST_ALPHA : SDL_GPU_BLENDFACTOR_CONSTANT_COLOR;
    SDL_GPUBlendFactor fi = C == 0 ? SDL_GPU_BLENDFACTOR_ONE_MINUS_SRC_ALPHA : C == 1 ? SDL_GPU_BLENDFACTOR_ONE_MINUS_DST_ALPHA : SDL_GPU_BLENDFACTOR_ONE_MINUS_CONSTANT_COLOR;
    SDL_GPUBlendFactor f[2];

    SDL_zerop(b);
    if (!(bkey & 1)) {
        return;
    }
    for (i = 0; i < 2; i++) {
        f[i] = k[i] == 0 ? SDL_GPU_BLENDFACTOR_ZERO : k[i] == 1 || k[i] == 5 ? SDL_GPU_BLENDFACTOR_ONE : k[i] == 4 ? fi : fc;
    }
    b->enable_blend = true;
    b->src_color_blendfactor = f[0];
    b->dst_color_blendfactor = f[1];
    b->color_blend_op = k[0] == 3 ? SDL_GPU_BLENDOP_REVERSE_SUBTRACT : k[1] == 3 ? SDL_GPU_BLENDOP_SUBTRACT : SDL_GPU_BLENDOP_ADD;
    b->src_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ONE; /* the frame buffer keeps the source alpha */
    b->dst_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ZERO;
    b->alpha_blend_op = SDL_GPU_BLENDOP_ADD;
}

/* Creates the pipeline of a key (everything a pipeline depends on is in the key):
   bits 0..8 blend, 10..11 depth test, 12 depth write, 13..14 topology, 16..19 colour write mask,
   20..21 vertices: 0 GS vertices, 1 program 0, 2 program 4, 3 program 6, 23 gs.frag without its depth output,
   24 the flat-shadow stencil test. */
static int pipeline_create(uint32_t key, int remember) {
    int ztst = (int)((key >> 10) & 3), zwrite = (int)((key >> 12) & 1), topo = (int)((key >> 13) & 3), vu = (int)((key >> 20) & 3);
    int fx = (int)((key >> 22) & 1); /* a full-screen table pass (dclut.frag): no vertices, no depth attachment */
    uint32_t wmask = (key >> 16) & 15;
    SDL_GPUColorTargetDescription cds[2];
    SDL_GPUGraphicsPipelineCreateInfo ci;
    SDL_GPUVertexBufferDescription vb;
    SDL_GPUVertexAttribute at[3];
    uint64_t t0;

    if (sPipeCount == 1024) {
        return 0;
    }
    SDL_zero(ci);
    SDL_zero(vb);
    SDL_zero(at);
    SDL_zero(cds);
    cds[0].format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
    blend_from_key(key & 0x1FF, &cds[0].blend_state);
    cds[0].blend_state.color_write_mask = (SDL_GPUColorComponentFlags)wmask;
    cds[0].blend_state.enable_color_write_mask = true;
    vb.slot = 0;
    vb.pitch = sizeof(Vtx);
    vb.input_rate = SDL_GPU_VERTEXINPUTRATE_VERTEX;
    at[0].location = 0; at[0].format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3; at[0].offset = 0;
    at[1].location = 1; at[1].format = SDL_GPU_VERTEXELEMENTFORMAT_UBYTE4_NORM; at[1].offset = 12;
    at[2].location = 2; at[2].format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT3; at[2].offset = 16;
    if (vu) { /* the vertex program's own vertices: three float quadwords */
        vb.pitch = 48;
        at[0].format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4; at[0].offset = 0;
        at[1].format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4; at[1].offset = 16;
        at[2].format = SDL_GPU_VERTEXELEMENTFORMAT_FLOAT4; at[2].offset = 32;
    }
    ci.vertex_shader = vu == 3 ? sVu6Vs : vu == 2 ? sVu4Vs : vu ? sVu0Vs : sVs;
    ci.fragment_shader = (key >> 23) & 1 ? sFsNz : sFs;
    ci.vertex_input_state.vertex_buffer_descriptions = &vb;
    ci.vertex_input_state.num_vertex_buffers = 1;
    ci.vertex_input_state.vertex_attributes = at;
    ci.vertex_input_state.num_vertex_attributes = 3;
    ci.primitive_type = topo == 0 ? SDL_GPU_PRIMITIVETYPE_TRIANGLELIST : topo == 1 ? SDL_GPU_PRIMITIVETYPE_LINELIST : SDL_GPU_PRIMITIVETYPE_POINTLIST;
    ci.rasterizer_state.fill_mode = SDL_GPU_FILLMODE_FILL;
    ci.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_NONE;
    ci.depth_stencil_state.enable_depth_test = true;
    ci.depth_stencil_state.enable_depth_write = zwrite;
    ci.depth_stencil_state.compare_op = ztst == 0 ? SDL_GPU_COMPAREOP_NEVER : ztst == 1 ? SDL_GPU_COMPAREOP_ALWAYS :
                                        ztst == 2 ? SDL_GPU_COMPAREOP_GREATER_OR_EQUAL : SDL_GPU_COMPAREOP_GREATER;
    if (key & (1u << 24)) {
        SDL_GPUStencilOpState op;
        SDL_zero(op);
        op.fail_op = SDL_GPU_STENCILOP_KEEP;
        op.depth_fail_op = SDL_GPU_STENCILOP_KEEP;
        op.pass_op = SDL_GPU_STENCILOP_INCREMENT_AND_CLAMP;
        op.compare_op = SDL_GPU_COMPAREOP_EQUAL;
        ci.depth_stencil_state.front_stencil_state = op;
        ci.depth_stencil_state.back_stencil_state = op;
        ci.depth_stencil_state.compare_mask = 0xff;
        ci.depth_stencil_state.write_mask = 0xff;
        ci.depth_stencil_state.enable_stencil_test = true;
    }
    if (key & (3u << 27)) {
        /* (part vegito16, group_layers) bit 27: the strip's first layer writes its number wherever it is drawn; bit 28:
           its second layer is drawn only where that number still is (where the first layer was the last one drawn) */
        SDL_GPUStencilOpState op;
        SDL_zero(op);
        op.fail_op = SDL_GPU_STENCILOP_KEEP;
        op.depth_fail_op = SDL_GPU_STENCILOP_KEEP;
        op.pass_op = (key & (1u << 27)) ? SDL_GPU_STENCILOP_REPLACE : SDL_GPU_STENCILOP_KEEP;
        op.compare_op = (key & (1u << 27)) ? SDL_GPU_COMPAREOP_ALWAYS : SDL_GPU_COMPAREOP_EQUAL;
        ci.depth_stencil_state.front_stencil_state = op;
        ci.depth_stencil_state.back_stencil_state = op;
        ci.depth_stencil_state.compare_mask = 0xff;
        ci.depth_stencil_state.write_mask = (key & (1u << 27)) ? 0xff : 0;
        ci.depth_stencil_state.enable_stencil_test = true;
    }
    /* the exact alpha byte: never blended, written whenever the frame's alpha is writable */
    cds[1].format = SDL_GPU_TEXTUREFORMAT_R8_UNORM;
    cds[1].blend_state.color_write_mask = (wmask & SDL_GPU_COLORCOMPONENT_A) ? SDL_GPU_COLORCOMPONENT_R : 0;
    cds[1].blend_state.enable_color_write_mask = true;
    ci.target_info.color_target_descriptions = cds;
    ci.target_info.num_color_targets = 2;
    ci.target_info.depth_stencil_format = sDepthFormat;
    ci.target_info.has_depth_stencil_target = true;
    if (fx) {
        ci.vertex_shader = sFxVs;
        ci.fragment_shader = sDclutFs;
        ci.vertex_input_state.num_vertex_buffers = 0;
        ci.vertex_input_state.num_vertex_attributes = 0;
        ci.primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST;
        ci.depth_stencil_state.enable_depth_test = false;
        ci.depth_stencil_state.enable_depth_write = false;
        ci.target_info.has_depth_stencil_target = false;
    }
    sPipes[sPipeCount].key = key;
    t0 = gpu_now();
    sPipes[sPipeCount].p = SDL_CreateGPUGraphicsPipeline(sDev, &ci);
    gGpuPipeNs += gpu_now() - t0;
    if (sPipes[sPipeCount].p == NULL) {
        fprintf(stderr, "bt3: pipeline %08x: %s\n", key, SDL_GetError());
        return 0;
    }
    if (remember) { /* first seen in this run: known from the next start on */
        FILE *f = fopen(pipeline_file(), "a");
        if (f != NULL) {
            fprintf(f, "%08x\n", key);
            fclose(f);
        }
        gGpuNewPipes++;
    }
    return sPipeCount++;
}

/* Creates every pipeline an earlier run used. */
static void pipelines_preload(void) {
    FILE *f = fopen(pipeline_file(), "r");
    unsigned key;
    int i, n = 0;
    uint64_t t0 = gpu_now();

    if (f == NULL) {
        return;
    }
    while (fscanf(f, "%x", &key) == 1) {
        if (!sShadowStencil) { key &= ~((1u << 24) | (3u << 27)); }
        for (i = 0; i < sPipeCount && sPipes[i].key != key; i++) {
        }
        if (i == sPipeCount && (key & ~0x1FFF7FFFu) == 0) {
            pipeline_create(key, 0);
            n++;
        }
    }
    fclose(f);
    fprintf(stderr, "bt3: %d pipelines of earlier runs created in %.0f ms (%s)\n", n, (double)(gpu_now() - t0) / 1e6, pipeline_file());
}

/* The pipeline of a key gs_draw.c derived from GS state: cached here, created on first sight. */
static int pipe_get(uint32_t key) {
    int i;
    if (!sShadowStencil) { key &= ~((1u << 24) | (3u << 27)); }
    for (i = 0; i < sPipeCount; i++) {
        if (sPipes[i].key == key) {
            return i;
        }
    }
    return pipeline_create(key, 1);
}

/* How a finished picture reaches the display. on = 0: without waiting for it (MAILBOX: no tearing, no wait; else
   IMMEDIATE); on = 1: at its refresh (VSYNC, the settings window's "V-sync"). */
static int sVsyncPending = -1; /* asked for from the settings window: -1 nothing, else 0 / 1 */

static void vsync_apply(int on);

/* From the settings window, which is drawn inside a frame: the swapchain's picture of that frame is already taken,
   and changing how it presents then made the driver crash in the window's own drawing (found by the user: ticking
   "V-sync" closed the game). Kept until the next frame starts (frame_end, before anything of it is acquired). */
void GsGpu_Vsync(int on) {
    sVsyncPending = on != 0;
}

static void vsync_apply(int on) {
    SDL_GPUPresentMode mode = SDL_GPU_PRESENTMODE_VSYNC;
    if (sDev == NULL || sWindow == NULL || gpu_offscreen()) {
        return;
    }
    SDL_WaitForGPUIdle(sDev); /* (nothing of an earlier frame still on its way to the old swapchain) */
    if (!on && SDL_WindowSupportsGPUPresentMode(sDev, sWindow, SDL_GPU_PRESENTMODE_MAILBOX)) {
        mode = SDL_GPU_PRESENTMODE_MAILBOX;
    } else if (!on && SDL_WindowSupportsGPUPresentMode(sDev, sWindow, SDL_GPU_PRESENTMODE_IMMEDIATE)) {
        mode = SDL_GPU_PRESENTMODE_IMMEDIATE;
    }
    SDL_SetGPUSwapchainParameters(sDev, sWindow, SDL_GPU_SWAPCHAINCOMPOSITION_SDR, mode);
    fprintf(stderr, "bt3: present mode %s\n", mode == SDL_GPU_PRESENTMODE_MAILBOX ? "mailbox" : mode == SDL_GPU_PRESENTMODE_IMMEDIATE ? "immediate" : "vsync");
}

/* --- init --------------------------------------------------------------------------------------- */

static int vk_init(void) {
    SDL_GPUBufferCreateInfo bi;
    static uint32_t white = 0xFFFFFFFFu;
    const char *gpuName = NULL;
    int i;

    if (!SDL_Init(SDL_INIT_VIDEO)) {
        fprintf(stderr, "bt3: SDL_Init: %s\n", SDL_GetError());
        return 0;
    }
    sDev = SDL_CreateGPUDevice(SHADER_FORMAT, getenv("BT3_GPU_DEBUG") != NULL, NULL);
    sShadowStencil = sDev != NULL && SDL_GPUTextureSupportsFormat(sDev, SDL_GPU_TEXTUREFORMAT_D32_FLOAT_S8_UINT,
        SDL_GPU_TEXTURETYPE_2D, SDL_GPU_TEXTUREUSAGE_DEPTH_STENCIL_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER);
    sDepthFormat = sShadowStencil ? SDL_GPU_TEXTUREFORMAT_D32_FLOAT_S8_UINT : SDL_GPU_TEXTUREFORMAT_D32_FLOAT;
    if (sDev != NULL && !sShadowStencil) {
        fprintf(stderr, "bt3: shadow stencil unavailable; flat shadows may show overlapping model parts\n");
    }
    sWindow = GsDraw_WindowCreate(0); /* the shared window: shape, display and full screen decided there */    if (sWindow == NULL || (!gpu_offscreen() && !SDL_ClaimWindowForGPUDevice(sDev, sWindow))) {
        fprintf(stderr, "bt3: no GPU window: %s\n", SDL_GetError());
        return 0;
    }
    /* The game paces itself at 30 frames per second; waiting for the display's own refresh on top of that
       (VSYNC) costs up to a refresh period per frame. Prefer MAILBOX (no tearing, no wait), then IMMEDIATE. */
    vsync_apply(Port_Setting("vsync", 0)); /* (the setting "V-sync" asks for the wait all the same) */
    sVs = shader(SHADER_CODE(kGsVert), SDL_GPU_SHADERSTAGE_VERTEX, 0, 0);
    sFs = shader(SHADER_CODE(kGsFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 2, 1);
    sFsNz = shader(SHADER_CODE(kGsnzFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 2, 1);
    if (sVs == NULL || sFs == NULL || sFsNz == NULL) {
        fprintf(stderr, "bt3: shaders: %s\n", SDL_GetError());
        return 0;
    }
    SDL_zero(bi);
    bi.usage = SDL_GPU_BUFFERUSAGE_VERTEX;
    bi.size = MAX_VERTS * sizeof(Vtx);
    sVbuf = SDL_CreateGPUBuffer(sDev, &bi);
    traceGPU=getenv("BT3_HEAPCHK")!=NULL;
    sVxfer=sVuXfer=sVuIXfer=NULL;
    memset(capacity,0,sizeof(capacity));
    for (i = 0; i < 16; i++) {
        SDL_GPUSamplerCreateInfo si;
        SDL_zero(si);
        si.min_filter = si.mag_filter = (i & 1) ? SDL_GPU_FILTER_LINEAR : SDL_GPU_FILTER_NEAREST;
        /* The game's own textures have one level. A texture pack's have smaller copies as well, used (bit 3)
           where the texture is on 3D geometry. Not for 2D art: a smaller copy averages neighbouring texels, and
           on a sheet of HUD pieces those are another piece (a strip of the next colour layer showed in a health
           bar once widescreen drew the HUD narrower and the smaller copies came into use). */
        si.mipmap_mode = SDL_GPU_SAMPLERMIPMAPMODE_LINEAR;
        si.max_lod = (i & 8) ? 16.0f : 0.0f;
        if ((i & 9) == 9) {
            /* Round 178: ground and walls seen at a low angle kept only their blurred copies. look_aniso: 0 off, 2..16. */
            extern int Port_Setting(const char *key, int def);
            int taps = Port_Setting("look_aniso", 8);
            si.enable_anisotropy = taps > 1;
            si.max_anisotropy = taps > 16 ? 16.0f : taps > 1 ? (float)taps : 1.0f;
        }
        si.address_mode_u = (i & 2) ? SDL_GPU_SAMPLERADDRESSMODE_CLAMP_TO_EDGE : SDL_GPU_SAMPLERADDRESSMODE_REPEAT;
        si.address_mode_v = (i & 4) ? SDL_GPU_SAMPLERADDRESSMODE_CLAMP_TO_EDGE : SDL_GPU_SAMPLERADDRESSMODE_REPEAT;
        si.address_mode_w = SDL_GPU_SAMPLERADDRESSMODE_CLAMP_TO_EDGE;
        sSamplers[i] = SDL_CreateGPUSampler(sDev, &si);
    }
    sVu0Vs = shader(SHADER_CODE(kVu0Vert), SDL_GPU_SHADERSTAGE_VERTEX, 0, 1);
    sVu4Vs = shader(SHADER_CODE(kVu4Vert), SDL_GPU_SHADERSTAGE_VERTEX, 0, 1);
    sVu6Vs = shader(SHADER_CODE(kVu6Vert), SDL_GPU_SHADERSTAGE_VERTEX, 0, 1);
    bi.size = MAX_VU_VERTS * 48;
    sVuVbuf = SDL_CreateGPUBuffer(sDev, &bi);
    bi.usage = SDL_GPU_BUFFERUSAGE_INDEX;
    bi.size = MAX_VU_IDX * sizeof(uint32_t);
    sVuIbuf = SDL_CreateGPUBuffer(sDev, &bi);
    bi.usage = SDL_GPU_BUFFERUSAGE_VERTEX;
    {
        SDL_GPUTextureCreateInfo ci;
        SDL_zero(ci);
        ci.type = SDL_GPU_TEXTURETYPE_2D;
        ci.format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
        ci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER;
        ci.width = ci.height = 1;
        ci.layer_count_or_depth = 1;
        ci.num_levels = 1;
        sWhite = SDL_CreateGPUTexture(sDev, &ci);
        sPending[sPendingCount].tex = sWhite;
        sPending[sPendingCount].bytes = sPending[sPendingCount].level = 0;
        sPending[sPendingCount].w = sPending[sPendingCount].h = 1;
        sPending[sPendingCount].px = malloc(4);
        if (!sWhite || !sPending[sPendingCount].px) {
            free(sPending[sPendingCount].px);
            return 0;
        }
        memcpy(sPending[sPendingCount].px, &white, 4);
        sPendingCount++;
    }
    {   /* native outline: destination minus source on the colour channels */
        SDL_GPUShader *vs = sFxVs = shader(SHADER_CODE(kFxVert), SDL_GPU_SHADERSTAGE_VERTEX, 0, 0);
        SDL_GPUShader *fs = shader(SHADER_CODE(kOutlineFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 1, 1);
        SDL_GPUColorTargetDescription cd;
        SDL_GPUGraphicsPipelineCreateInfo ci;
        SDL_zero(cd);
        SDL_zero(ci);
        cd.format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
        cd.blend_state.enable_blend = true;
        cd.blend_state.src_color_blendfactor = SDL_GPU_BLENDFACTOR_ONE;
        cd.blend_state.dst_color_blendfactor = SDL_GPU_BLENDFACTOR_ONE;
        cd.blend_state.color_blend_op = SDL_GPU_BLENDOP_REVERSE_SUBTRACT;
        cd.blend_state.src_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ZERO;
        cd.blend_state.dst_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ONE;
        cd.blend_state.alpha_blend_op = SDL_GPU_BLENDOP_ADD;
        cd.blend_state.color_write_mask = SDL_GPU_COLORCOMPONENT_R | SDL_GPU_COLORCOMPONENT_G | SDL_GPU_COLORCOMPONENT_B;
        cd.blend_state.enable_color_write_mask = true;
        ci.vertex_shader = vs;
        ci.fragment_shader = fs;
        ci.primitive_type = SDL_GPU_PRIMITIVETYPE_TRIANGLELIST;
        ci.rasterizer_state.fill_mode = SDL_GPU_FILLMODE_FILL;
        ci.rasterizer_state.cull_mode = SDL_GPU_CULLMODE_NONE;
        ci.target_info.color_target_descriptions = &cd;
        ci.target_info.num_color_targets = 1;
        sOutlinePipe = vs && fs ? SDL_CreateGPUGraphicsPipeline(sDev, &ci) : NULL;
        if (sOutlinePipe == NULL) {
            fprintf(stderr, "bt3: outline pipeline: %s\n", SDL_GetError());
            return 0;
        }
        /* native alpha key: the tint blended by its own alpha, colour channels only */
        fs = shader(SHADER_CODE(kAlphakeyFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 1, 0);
        cd.blend_state.src_color_blendfactor = SDL_GPU_BLENDFACTOR_SRC_ALPHA;
        cd.blend_state.dst_color_blendfactor = SDL_GPU_BLENDFACTOR_ONE_MINUS_SRC_ALPHA;
        cd.blend_state.color_blend_op = SDL_GPU_BLENDOP_ADD;
        ci.fragment_shader = fs;
        sKeyPipe = fs ? SDL_CreateGPUGraphicsPipeline(sDev, &ci) : NULL;
        if (sKeyPipe == NULL) {
            fprintf(stderr, "bt3: alpha key pipeline: %s\n", SDL_GetError());
            return 0;
        }
        /* the look pass: the picture's colours replaced, alpha (the objects' numbers) kept. Without it the picture
           stays as the game draws it. */
        fs = shader(SHADER_CODE(kGradeFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 3, 1);
        cd.blend_state.enable_blend = false;
        ci.fragment_shader = fs;
        sGradePipe = fs ? SDL_CreateGPUGraphicsPipeline(sDev, &ci) : NULL;
        if (fs) { SDL_ReleaseGPUShader(sDev, fs); }
        if (sGradePipe == NULL) {
            fprintf(stderr, "bt3: look pipeline: %s (the colours stay as they are)\n", SDL_GetError());
        }
        {   /* the scene's average, followed slowly: new * k + old * (1 - k), k the blend constant */
            SDL_GPUColorTargetDescription ad = cd;
            SDL_GPUGraphicsPipelineCreateInfo ai = ci;
            SDL_GPUSamplerCreateInfo si;
            SDL_GPUTextureCreateInfo tci;
            ad.format = SDL_GPU_TEXTUREFORMAT_R16G16B16A16_FLOAT;
            ad.blend_state.enable_blend = true;
            ad.blend_state.src_color_blendfactor = SDL_GPU_BLENDFACTOR_CONSTANT_COLOR;
            ad.blend_state.dst_color_blendfactor = SDL_GPU_BLENDFACTOR_ONE_MINUS_CONSTANT_COLOR;
            ad.blend_state.color_blend_op = SDL_GPU_BLENDOP_ADD;
            ad.blend_state.src_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ONE;
            ad.blend_state.dst_alpha_blendfactor = SDL_GPU_BLENDFACTOR_ZERO;
            ad.blend_state.alpha_blend_op = SDL_GPU_BLENDOP_ADD;
            ad.blend_state.enable_color_write_mask = false;
            ai.target_info.color_target_descriptions = &ad;
            fs = shader(SHADER_CODE(kAvgFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 1, 1);
            ai.fragment_shader = fs;
            sAvgPipe = fs ? SDL_CreateGPUGraphicsPipeline(sDev, &ai) : NULL;
            if (fs) { SDL_ReleaseGPUShader(sDev, fs); }
            SDL_zero(si);
            si.min_filter = SDL_GPU_FILTER_LINEAR;
            si.mag_filter = SDL_GPU_FILTER_LINEAR;
            si.mipmap_mode = SDL_GPU_SAMPLERMIPMAPMODE_LINEAR;
            si.address_mode_u = si.address_mode_v = si.address_mode_w = SDL_GPU_SAMPLERADDRESSMODE_CLAMP_TO_EDGE;
            si.max_lod = 1000.0f;
            sGradeSampler = SDL_CreateGPUSampler(sDev, &si);
            SDL_zero(tci);
            tci.type = SDL_GPU_TEXTURETYPE_2D;
            tci.format = SDL_GPU_TEXTUREFORMAT_R16G16B16A16_FLOAT;
            tci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET;
            tci.width = tci.height = 1;
            tci.layer_count_or_depth = 1;
            tci.num_levels = 1;
            sBalance = SDL_CreateGPUTexture(sDev, &tci);
            if (sAvgPipe == NULL || sGradeSampler == NULL || sBalance == NULL) {
                fprintf(stderr, "bt3: look balance: %s (the colours stay as they are)\n", SDL_GetError());
                if (sGradePipe) { SDL_ReleaseGPUGraphicsPipeline(sDev, sGradePipe); sGradePipe = NULL; }
            }
        }
        cd.blend_state.enable_blend = true;
    }
    sDclutFs = shader(SHADER_CODE(kDclutFrag), SDL_GPU_SHADERSTAGE_FRAGMENT, 3, 1);
    copies_create();
#if SDL_VERSION_ATLEAST(3, 4, 0)
    {   /* the graphics card's name, for F1 > Video */
        SDL_PropertiesID props = SDL_GetGPUDeviceProperties(sDev);
        if (props != 0) {
            gpuName = SDL_GetStringProperty(props, SDL_PROP_GPU_DEVICE_NAME_STRING, NULL);
        }
    }
#endif
    if (!Ui_Init(sWindow, sDev, NULL, gpuName)) {
        fprintf(stderr, "bt3: the settings window could not be set up\n");
    }
    fprintf(stderr, "bt3: GPU renderer: %s\n", SDL_GetGPUDeviceDriver(sDev));
    fprintf(stderr, "bt3: %d logical processors, %d MB of memory\n", SDL_GetNumLogicalCPUCores(), SDL_GetSystemRAM());
    pipelines_preload();
    return 1;
}

/* --- the frame ---------------------------------------------------------------------------------- */

/* Share one transfer allocation across the pending texture levels of a presentation.
   Destination textures, mip levels, bytes and upload order remain those of the recorded list. */
static int upload_pending_group(SDL_GPUCopyPass *copy) {
    SDL_GPUTransferBufferCreateInfo info;
    SDL_GPUTransferBuffer *buffer;
    uint8_t *mapped;
    uint32_t offsets[MAX_PENDING], sizes[MAX_PENDING];
    uint64_t total = 0;
    int i;
    /* One device-lifetime staging buffer. Cycle on map so the GPU can
       finish reading earlier frames. Large batches are still transient. */
    static SDL_GPUTransferBuffer *small;
    static unsigned reused, transient;
    enum { STAGING_BYTES = 512 * 1024 };
    if (!sPendingCount) return 0;
    for (i = 0; i < sPendingCount; i++) {
        uint64_t size = sPending[i].bytes ? sPending[i].bytes : (uint64_t)sPending[i].w * sPending[i].h * 4;
        total = (total + 511) & ~UINT64_C(511);
        if (!size || size > UINT32_MAX || total + size > 32u * 1024 * 1024) return 0;
        offsets[i] = (uint32_t)total;
        sizes[i] = (uint32_t)size;
        total += size;
    }
    SDL_zero(info);
    info.usage = SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD;
    info.size = (uint32_t)total;
    if (total <= STAGING_BYTES && !small) {
        info.size = STAGING_BYTES;
        small = SDL_CreateGPUTransferBuffer(sDev, &info);
        info.size = (uint32_t)total;
    }
    buffer = total <= STAGING_BYTES ? small : SDL_CreateGPUTransferBuffer(sDev, &info);
    if (!buffer) return 0;
    mapped = SDL_MapGPUTransferBuffer(sDev, buffer, buffer == small);
    if (!mapped) {
        if (buffer == small) small = NULL;
        SDL_ReleaseGPUTransferBuffer(sDev, buffer);
        return 0;
    }
    for (i = 0; i < sPendingCount; i++) memcpy(mapped + offsets[i], sPending[i].px, sizes[i]);
    SDL_UnmapGPUTransferBuffer(sDev, buffer);
    for (i = 0; i < sPendingCount; i++) {
        SDL_GPUTextureTransferInfo src;
        SDL_GPUTextureRegion dst;
        SDL_zero(src); SDL_zero(dst);
        src.transfer_buffer = buffer; src.offset = offsets[i];
        dst.texture = sPending[i].tex; dst.mip_level = sPending[i].level;
        dst.w = sPending[i].w; dst.h = sPending[i].h; dst.d = 1;
        SDL_UploadToGPUTexture(copy, &src, &dst, false);
        free(sPending[i].px);
    }
    if (buffer != small) {
        SDL_ReleaseGPUTransferBuffer(sDev, buffer);
        ++transient;
    } else ++reused;
    if (((reused+transient) % 300 == 0) && getenv("BT3_HEAPCHK"))
        fprintf(stderr,"bt3: texture uploads pooled=%u transient=%u\n", reused, transient);
    return 1;
}

static GsDraw *sLayerReplay;
static unsigned char sLayerRef[MAX_DRAWS];
/* (part vegito16) A fighter's model comes as strips, and each strip as two draws, its first layer (the texture) and
   its second (the shading ramp taken off it): x0 y0 x1 y1 x2 y2 ... Every draw changes pipeline, texture and fragment
   block, and the library writes new descriptor sets for each: in split screen with Smooth motion that was the
   largest single part of the render thread's work (Super Vegito: 5532 such draws a picture against Goku's 4584). Here
   a run of such pairs is drawn x0 x1 x2 ... y0 y1 y2 ..., with the stencil keeping the result exactly what the pairs
   drawn in order give: each first layer writes its strip's number (1..255) where it is drawn, and each second layer
   is drawn only where that number still is. Why that is the same picture, pixel for pixel, under the conditions
   checked below (both layers test depth "greater or equal"; the first writes depth and does not depend on what is
   under it -- no blending with the destination, or blending by a fixed 1.0 --; no alpha test, no DATE, so no
   fragment is dropped but by depth; the second layer's triangles are the first's, vertex for vertex, with the same
   position math; same target and scissor):
   - depth only grows under "greater or equal" with depth written, so a second layer whose depth test passes at a
     pixel stands exactly at the depth stored there, which its own first layer wrote (and then the number is its
     own) or a later strip's first layer wrote at the same depth (then the number is that strip's: refused, as in
     order, where that later strip covered it);
   - where its number is there, nothing but its own first layer has been drawn there since, so the second layer
     blends over the same colour as in order, and the later strips' second layers only where their own number is;
   - numbers run 1..255 inside a group of at most 255 pairs; groups follow each other whole.
   Round 201: since the modern shading (round 179) a strip has a third layer over those two (misc[3] 6, its shade): no run
   of pairs was left and nothing was grouped. Runs of three go x0 x1 ... y0 y1 ... z0 z1 ...: the same argument holds for
   the third (its triangles are the first's, it is drawn only where its own first layer still is the last one drawn, and
   there its own second layer came before it, as in order).
   Drawing only, the Vulkan back end; the same list for each of a tick's pictures (in place: a regrouped run no
   longer alternates, so the next picture of the tick leaves it). BT3_GROUP_LAYERS=0: as before. */
static int pair_same_triangles(const GsDraw *x, const GsDraw *y) {
    const Vu0Uniform *a = &gsVuUni[x->uniform], *b = &gsVuUni[y->uniform];
    uint32_t k;
    if (x->count != y->count || memcmp(a->boneA, b->boneA, sizeof(a->boneA)) != 0 || memcmp(a->boneB, b->boneB, sizeof(a->boneB)) != 0 ||
        memcmp(a->pivotA, b->pivotA, sizeof(a->pivotA)) != 0 || memcmp(a->pivotB, b->pivotB, sizeof(a->pivotB)) != 0 ||
        memcmp(a->screen, b->screen, sizeof(a->screen)) != 0 || memcmp(a->misc, b->misc, 3 * sizeof(float)) != 0) {
        return 0;
    }
    for (k = 0; k < x->count; k++) {
        if (memcmp(&gsVuVerts[gsVuIdx[x->first + k] * 12], &gsVuVerts[gsVuIdx[y->first + k] * 12], 16) != 0) {
            return 0; /* (position and weight: what the position math reads of a vertex) */
        }
    }
    return 1;
}
static int first_layer_ok(const GsDraw *d) {
    uint32_t key = sPipes[d->pipeline].key, bk = key & 0x3FF;
    int kd = (int)(bk >> 4 & 7), c = (int)(bk >> 7 & 3);
    if (((key >> 10) & 3) != 2 || !((key >> 12) & 1)) {
        return 0; /* depth "greater or equal", written */
    }
    /* not blended, or the destination taken by nothing, or by 1 - FIX with FIX exactly 1.0 */
    return bk == 0 || kd == 0 || (kd == 4 && c == 2 && d->blendc == 1.0f);
}
static int group_draw_ok(const GsDraw *d) {
    if (d->native || d->vu != 1 || d->pipeline < 0 || d->pipeline >= sPipeCount) return 0;
    uint32_t key = sPipes[d->pipeline].key;
    return !d->native && d->vu == 1 && !d->wall && (key & (1u << 24 | 3u << 27)) == 0 && ((key >> 10) & 3) == 2 &&
           d->mode[3] == 0 && d->misc[1] == 0.0f;
}
static int sDrawStat = -1, sDrawStats[11]; /* round 201 */
/* BT3_GROUP_AB=<n>: every n frames the same picture is drawn twice, grouped and in order (-n: both in order, the control),
   and the two are compared, pixel by pixel. */
static int sGroupOff, sAbStep;
static SDL_GPUTransferBuffer *sAbBuf[2];
static int ab_every(void) { static int v = -1; if (v == -1) v = getenv("BT3_GROUP_AB") != NULL ? atoi(getenv("BT3_GROUP_AB")) : 0; return v; }
static void ab_take(SDL_GPUCommandBuffer *cmd, int which, SDL_GPUTexture *tex) {
    SDL_GPUCopyPass *cp;
    SDL_GPUTextureRegion from;
    SDL_GPUTextureTransferInfo to;
    if (sAbBuf[which] == NULL) {
        SDL_GPUTransferBufferCreateInfo ci;
        SDL_zero(ci);
        ci.usage = SDL_GPU_TRANSFERBUFFERUSAGE_DOWNLOAD;
        ci.size = 512 * SCALE * 448 * SCALE * 4;
        sAbBuf[which] = SDL_CreateGPUTransferBuffer(sDev, &ci);
    }
    SDL_zero(from);
    SDL_zero(to);
    from.texture = tex;
    from.w = 512 * SCALE;
    from.h = 448 * SCALE;
    from.d = 1;
    to.transfer_buffer = sAbBuf[which];
    cp = SDL_BeginGPUCopyPass(cmd);
    SDL_DownloadFromGPUTexture(cp, &from, &to);
    SDL_EndGPUCopyPass(cp);
}
static void ab_compare(void) {
    const uint8_t *a, *b;
    uint32_t k, n = 512 * SCALE * 448 * SCALE, diff = 0, big = 0;
    int top = 0, c;
    SDL_WaitForGPUIdle(sDev);
    a = SDL_MapGPUTransferBuffer(sDev, sAbBuf[0], false);
    b = SDL_MapGPUTransferBuffer(sDev, sAbBuf[1], false);
    for (k = 0; a != NULL && b != NULL && k < n; k++) {
        int w = 0;
        for (c = 0; c < 3; c++) { int q = abs(a[k * 4 + c] - b[k * 4 + c]); if (q > w) w = q; }
        diff += w > 0;
        big += w > 4;
        if (w > top) top = w;
    }
    fprintf(stderr, "group-ab: frame %u, %u draws: %u pixels of %u differ, %u by more than 4, at most by %d\n", gGsFrame, gsDrawCount, diff, n, big, top);
    if (big > 200 && getenv("BT3_GROUP_AB_OUT") != NULL) {
        int w;
        for (w = 0; w < 2; w++) {
            char name[512];
            FILE *fp;
            snprintf(name, sizeof(name), "%s_%05u_%d.ppm", getenv("BT3_GROUP_AB_OUT"), gGsFrame, w);
            fp = fopen(name, "wb");
            if (fp == NULL) break;
            fprintf(fp, "P6\n%d %d\n255\n", 512 * SCALE, 448 * SCALE);
            for (k = 0; k < n; k++) fwrite((w ? b : a) + k * 4, 1, 3, fp);
            fclose(fp);
        }
    }
    SDL_UnmapGPUTransferBuffer(sDev, sAbBuf[0]);
    SDL_UnmapGPUTransferBuffer(sDev, sAbBuf[1]);
}
/* BT3_DRAW_LIST: once, the draws of a picture as they come, to see what alternates. */
static void draw_list(void) {
    static int done;
    uint32_t i, k;
    if (done || getenv("BT3_DRAW_LIST") == NULL || gsDrawCount < 4000 || gGsFrame < 900) return;
    done = 1;
    for (i = 0; i < gsDrawCount; i++) {
        const GsDraw *d = &gsDraws[i];
        const Vu0Uniform *u = &gsVuUni[d->uniform];
        uint32_t h = 2166136261u;
        if (d->vu) for (k = 0; k < 40 * 4; k++) h = (h ^ ((const uint8_t *)u->boneA)[k]) * 16777619u;
        fprintf(stderr, "dl %u vu%d nat%d tg%d n%u key%08x tex%llx/%llx mode%d,%d,%d,%d misc%.2f,%.2f,%.2f,%.2f bone%08x layer%.1f wall%d ok%d%d\n", i, d->vu, d->native, d->target, d->count,
                d->native || d->pipeline < 0 ? 0 : sPipes[d->pipeline].key, (unsigned long long)d->tex, (unsigned long long)d->tex2, d->mode[0], d->mode[1], d->mode[2], d->mode[3],
                d->misc[0], d->misc[1], d->misc[2], d->misc[3], h, d->vu ? u->misc[3] : 0.0f, d->wall, group_draw_ok(d), d->native ? 0 : first_layer_ok(d));
    }
}
static void group_layers(void) {
    static int on = -1;
    static GsDraw tmp[3 * 255];
    unsigned pairs=0;
    uint32_t a = 0, b, k, m, n;
    if (on < 0) {
        on = getenv("BT3_GROUP_LAYERS") == NULL || atoi(getenv("BT3_GROUP_LAYERS")) != 0;
    }
    if (!on || !sShadowStencil) {
        return; /* (BT3_GROUP_AB: the first drawing of a shot picture without, the second with -- or without, the control) */
    }
    draw_list();
    if (!sLayerReplay) sLayerReplay=malloc(MAX_DRAWS*sizeof(*sLayerReplay));
    if (!sLayerReplay) return;
    memset(sLayerRef,0,gsDrawCount*sizeof(*sLayerRef));
    if (sGroupOff) return;
    while (a + 3 < gsDrawCount) {
        const GsDraw *s = &gsDraws[a];
        float lx, ly;
        uint32_t w, j; /* layers of a strip: 2 or 3 */
        if (!group_draw_ok(s) || !group_draw_ok(&gsDraws[a + 1]) || !first_layer_ok(s)) {
            a++;
            continue;
        }
        lx = gsVuUni[s->uniform].misc[3];
        ly = gsVuUni[gsDraws[a + 1].uniform].misc[3];
        if (lx != 0.0f || ly != 1.0f || !pair_same_triangles(s, &gsDraws[a + 1])) {
            a++;
            continue;
        }
        w = group_draw_ok(&gsDraws[a + 2]) && gsVuUni[gsDraws[a + 2].uniform].misc[3] == 6.0f && pair_same_triangles(s, &gsDraws[a + 2]) ? 3 : 2;
        /* the run: pairs (x, y) with the same target and scissor, at most 255 */
        for (b = a; b + w - 1 < gsDrawCount && (b - a) / w < 255; b += w) {
            const GsDraw *x = &gsDraws[b], *y = &gsDraws[b + 1];
            if (!group_draw_ok(x) || !group_draw_ok(y) || x->target != s->target || y->target != s->target ||
                memcmp(x->scissor, s->scissor, sizeof(s->scissor)) != 0 || memcmp(y->scissor, s->scissor, sizeof(s->scissor)) != 0 ||
                gsVuUni[x->uniform].misc[3] != lx || gsVuUni[y->uniform].misc[3] != ly || !first_layer_ok(x) || !pair_same_triangles(x, y)) {
                break;
            }
            if (w == 3) {
                const GsDraw *z = &gsDraws[b + 2];
                if (!group_draw_ok(z) || z->target != s->target || memcmp(z->scissor, s->scissor, sizeof(s->scissor)) != 0 ||
                    gsVuUni[z->uniform].misc[3] != 6.0f || !pair_same_triangles(x, z)) {
                    break;
                }
            }
        }
        m = (b - a) / w; /* strips */
        if (m < 2) {
            a++;
            continue;
        }
        for (k = 0; k < m; k++) {
            for (j = 0; j < w; j++) {
                const GsDraw *o = &gsDraws[a + w * k + j];
                uint32_t key = sPipes[o->pipeline].key | (j == 0 ? 1u << 27 : 1u << 28);
                int q = pipe_get(key);
                if (q < 0 || sPipes[q].key != key) {
                    break;
                }
                tmp[m * j + k] = *o;
                tmp[m * j + k].pipeline = q;
            }
            if (j < w) {
                break;
            }
        }
        if (k < m) {
            return; /* (no pipeline for it: the rest as it is) */
        }
        n = w * m;
        memcpy(&sLayerReplay[a], tmp, n * sizeof(GsDraw));
        for(k=0;k<n;k++) sLayerRef[a+k]=(unsigned char)(k%m+1);
        pairs+=m;
        a += n;
    }
    if (pairs && (gGsFrame==432 || gGsFrame==690 || gGsFrame==1000))
        fprintf(stderr,"layer-groups frame %u pairs %u\n",gGsFrame,pairs);
}


/* No swapchain image acquired yet. Submit completed copies, preserve
   only the unprocessed suffix for the next frame and skip this draw. */
static void defer_frame(SDL_GPUCommandBuffer *cmd, SDL_GPUCopyPass *copy, int completed) {
    static unsigned failures;
    if (!(failures++ % 60))
        fprintf(stderr, "bt3: GPU upload deferred (%d pending): %s\n", sPendingCount-completed, SDL_GetError());
    if (completed) {
        sPendingCount -= completed;
        memmove(sPending, sPending+completed, sPendingCount*sizeof(sPending[0]));
    }
    if (copy) SDL_EndGPUCopyPass(copy);
    if (cmd) SDL_SubmitGPUCommandBuffer(cmd);
}

/* Round 177: the first part of a frame's end, everything that belongs to the game's thread: the window's events, and
   (vk_frame_prepare) the interface's contents, which read the fight. With it done ahead, vk_frame_end only reads the
   recorded lists and talks to the card, and can run on a thread of its own (gs_draw.c, show_post). */
static int sPrepared, sUiBuilt, sShowFbp = -1;
static struct { Uint32 sw, sh; int x, y, w, h; } sPresent;
static void vk_frame_events(void) {
    SDL_Event ev;
    GsGpu_TitlePoll();
    if (sVsyncPending >= 0) {
        vsync_apply(sVsyncPending);
        sVsyncPending = -1;
    }
    {   /* "Low input lag" (plat_stub.c): no more than one picture may be on its way to the screen at a time (the
           library allows two by default, which is a picture more of delay whenever the graphics chip or V-sync
           is what paces the game). BT3_FRAMES_IN_FLIGHT=<1..3> overrides. */
        extern int Port_LateInput(void);
        static int have = -1;
        int want = getenv("BT3_FRAMES_IN_FLIGHT") != NULL ? atoi(getenv("BT3_FRAMES_IN_FLIGHT")) : Port_LateInput() ? 1 : 2;
        want = want < 1 ? 1 : want > 3 ? 3 : want;
        if (want != have) {
            have = want;
            SDL_SetGPUAllowedFramesInFlight(sDev, (Uint32)want);
        }
    }
    { extern void Port_LagMark(int what); Port_LagMark('E'); }
    while (SDL_PollEvent(&ev)) {
        if (ev.type == SDL_EVENT_QUIT) {
            exit(0);
        }
        { extern void PortA11y_Event(const SDL_Event *ev); PortA11y_Event(&ev); } /* a11y.c: the repeat key and button */
        if (PortInput_Hotkey(&ev)) { /* F1, START + SELECT, or what the settings window's list says */
            Ui_Toggle();
            continue;
        }
        if (Ui_Event(&ev)) { /* the settings window is open and used it (Esc closes it) */
            continue;
        }
        if (ev.type == SDL_EVENT_KEY_DOWN && ev.key.key == SDLK_ESCAPE) {
            if (!ev.key.repeat && !Ui_QuitAsk()) { exit(0); } /* (asks first) */
        }
        if (ev.type == SDL_EVENT_KEY_DOWN && !ev.key.repeat && ev.key.key == SDLK_F9) { /* in-between pictures on / off */
            extern int gsInterp;
            extern void Port_SettingSave(const char *name, int value);
            extern void Port_SettingsWrite(void);
            static int was = 1; /* (the same setting as F1, Video, Smooth motion: off, or back to what it was) */
            if (gsInterp > 0) { was = gsInterp; gsInterp = 0; } else { gsInterp = was; }
            Port_SettingSave("interp", gsInterp);
            Port_SettingsWrite();
            fprintf(stderr, "bt3: smooth motion %s\n", gsInterp == 0 ? "off" : gsInterp == 1 ? "60" : gsInterp == 2 ? "120" : "240");
        }
        if (ev.type == SDL_EVENT_KEY_DOWN && !ev.key.repeat && ev.key.key == SDLK_F11) {
            GsDraw_FullscreenToggle();
        }
    }
}
static void present_rect(Uint32 sw, Uint32 sh, int *px, int *py, int *pw, int *ph) {
    /* The picture keeps its shape whatever the window's: 4:3, or 16:9 in widescreen, centred, the rest
       black. (The 512 x 448 buffer is not square-pixelled: it always fills a 4:3 or 16:9 screen.) */
    extern int Port_PageAspectMilli(void); /* plat_stub.c: 4:3 while the menus run, if asked for */
    float want = (float)Port_PageAspectMilli() / 1000.0f;
    Uint32 w = sw, h = sh;
    if ((float)sw > (float)sh * want) {
        w = (Uint32)((float)sh * want + 0.5f);
    } else {
        h = (Uint32)((float)sw / want + 0.5f);
    }
    *px = (int)(sw - w) / 2; *py = (int)(sh - h) / 2; *pw = (int)w; *ph = (int)h;
    Ui_UltimateDeckPresent(sw, sh, want, px, py, pw, ph);
}
static void vk_frame_prepare(void) {
    int w = 1920, h = 1080;
    vk_frame_events();
    if (!gpu_offscreen()) SDL_GetWindowSizeInPixels(sWindow, &w, &h);
    sPresent.sw = (Uint32)w; sPresent.sh = (Uint32)h;
    if (w > 0 && h > 0) {
        present_rect(sPresent.sw, sPresent.sh, &sPresent.x, &sPresent.y, &sPresent.w, &sPresent.h);
        gUiPresentX = sPresent.x; gUiPresentY = sPresent.y; gUiPresentW = sPresent.w; gUiPresentH = sPresent.h;
    }
    sUiBuilt = Ui_Build();
    sShowFbp = gGsMainFbp; /* (the game swaps its buffers while the picture is being drawn) */
    sPrepared = 1;
}

static void vk_frame_end(void) {
    SDL_GPUCommandBuffer *cmd;
    SDL_GPUCopyPass *copy;
    SDL_GPURenderPass *pass = NULL;
    SDL_GPUTexture *swap = NULL;
    Uint32 sw = 0, sh = 0;
    int cur = -1, best = -1, bound = -1, i;
    bool acquired;
    uint64_t sEndT[5];
    int lastPipe = -1, lastUni = -1, lastSampler = -1, haveFu = 0, haveScissor = 0; /* what the pass has set (the replay loop) */
    SDL_GPUTexture *lastTex = NULL; SDL_GPUTexture *lastTex2 = NULL;
    struct { int32_t mode[4]; float misc[4]; float rect[4]; float orig[4]; float extra[4]; } lastFu;
    int lastScissor[4];
    float lastBlend = -1.0f;
    uint32_t n;

    if (!sPrepared) {
        vk_frame_events();
        sShowFbp = gGsMainFbp;
    }
    if (getenv("BT3_GS_VERBOSE") != NULL && gGsFrame % 30 == 0) {
        fprintf(stderr, "gpu: frame %u: %u draws, %u vertices, %d targets, %d textures, %d pipelines, %u primitives of PS2-only passes dropped, %u native effects\n",
                gGsFrame, gsDrawCount, gsVertCount + gsVuVertCount, gsTargetCount, gsTexCount, sPipeCount, gsSkipped, gsNative);
    }
    if (getenv("BT3_GPU_CUT") != NULL && (int)gGsFrame == atoi(getenv("BT3_GPU_CUT")) && strchr(getenv("BT3_GPU_CUT"), ':') != NULL) {
        /* BT3_GPU_CUT=<frame>:<n>: only the first n draws of that frame (finding the draw that spoils a picture) */
        uint32_t n = (uint32_t)atoi(strchr(getenv("BT3_GPU_CUT"), ':') + 1);
        fprintf(stderr, "cut: frame %u has %u draws, keeping %u\n", gGsFrame, gsDrawCount, n < gsDrawCount ? n : gsDrawCount);
        if (n < gsDrawCount) {
            const GsDraw *d = &gsDraws[n];
            fprintf(stderr, "cut: first dropped draw: native %d target %d (fbp %03x) vu %d count %u tex_is_target %d mode %d %d %d %d\n", d->native,
                    d->target, d->target >= 0 ? gsTargets[d->target].fbp : 0, d->vu, d->count, d->tex_is_target, d->mode[0], d->mode[1], d->mode[2], d->mode[3]);
            gsDrawCount = n;
        }
    }
    if (getenv("BT3_GPU_DUMP") != NULL && (int)gGsFrame == atoi(getenv("BT3_GPU_DUMP")) && strchr(getenv("BT3_GPU_DUMP"), ':') != NULL) {
        /* BT3_GPU_DUMP=<frame>:<n>: every vertex of that frame's draw n (one the game transformed itself) */
        uint32_t k = (uint32_t)atoi(strchr(getenv("BT3_GPU_DUMP"), ':') + 1), j;
        if (k < gsDrawCount && !gsDraws[k].native && !gsDraws[k].vu) {
            const GsDraw *d = &gsDraws[k];
            fprintf(stderr, "dump: draw %u: %u vertices, pipeline key %08x, mode %d %d %d %d\n", k, d->count, sPipes[d->pipeline].key, d->mode[0], d->mode[1], d->mode[2], d->mode[3]);
            for (j = 0; j < d->count; j++) {
                const Vtx *v = &gsVerts[d->first + j];
                fprintf(stderr, "dump: %3u (%.2f, %.2f) z %.9f st %.4f %.4f q %.5f rgba %u %u %u %u\n", j, v->x, v->y, v->z, v->s, v->t, v->q, v->r, v->g, v->b, v->a);
            }
        }
    }
    if (getenv("BT3_GPU_TAIL") != NULL && (int)gGsFrame == atoi(getenv("BT3_GPU_TAIL"))) { /* the frame's last draws */
        uint32_t k;
        for (k = gsDrawCount > 14 ? gsDrawCount - 14 : 0; k < gsDrawCount; k++) {
            const GsDraw *d = &gsDraws[k];
            fprintf(stderr, "tail: draw %u native %d target %d vu %d first %u count %u pipeline key %08x mode %d %d %d %d misc %.0f %.0f %.0f %.0f x %.1f..\n",
                    k, d->native, d->target, d->vu, d->first, d->count, d->native ? 0 : sPipes[d->pipeline].key, d->mode[0], d->mode[1], d->mode[2],
                    d->mode[3], d->misc[0], d->misc[1], d->misc[2], d->misc[3], d->native || d->vu ? 0.0f : gsVerts[d->first].x);
            if (!d->native && !d->vu && d->count <= 12 && k + 3 >= gsDrawCount) {
                uint32_t j;
                for (j = 0; j < d->count; j++) {
                    const Vtx *v = &gsVerts[d->first + j];
                    fprintf(stderr, "tail:    (%.1f, %.1f) z %.6f st %.4f %.4f q %.3f rgba %u %u %u %u\n", v->x, v->y, v->z, v->s, v->t, v->q, v->r, v->g, v->b, v->a);
                }
            }
        }
    }
    if (!reserve_upload(&sVxfer,0,gsVertCount*sizeof(Vtx),MAX_VERTS*sizeof(Vtx)) ||
        !reserve_upload(&sVuXfer,1,gsVuVertCount*48,MAX_VU_VERTS*48) ||
        !reserve_upload(&sVuIXfer,2,gsVuIdxCount*4,MAX_VU_IDX*4)) {
        defer_frame(NULL,NULL,0); goto frame_reset;
    }
    if(traceGPU){
        unsigned used=gsVertCount*sizeof(Vtx)+gsVuVertCount*48+gsVuIdxCount*4;
        if(used>peakGeometry)peakGeometry=used;
        if(++frameTicks%60==0){
            fprintf(stderr,"bt3: gpuTrace frame=%u tex=%u released=%u failed=%u uploadKB=%u geoPeakKB=%u stagingKB=%u priorKB=%u reads=%u\n",
              (unsigned)gGsFrame,txNew,txDrop,txFail,uploadBytes/1024,peakGeometry/1024,
              (capacity[0]+capacity[1]+capacity[2])/1024,
              (unsigned)(MAX_VERTS*sizeof(Vtx)+MAX_VU_VERTS*48+MAX_VU_IDX*4)/1024,reads);
            peakGeometry=uploadBytes=0;
        }
    }
    sEndT[0] = gpu_now();
    cmd = SDL_AcquireGPUCommandBuffer(sDev);
    if (cmd == NULL) { /* Round 84 (crash log: SDL3.dll wrote to 0x38 after a 2144 ms frame): skip this frame, keep going */
        static int sNoCmd;
        if (sNoCmd++ < 8) fprintf(stderr, "bt3: GPU-NO-CMDBUF frame skipped (%s)\n", SDL_GetError());
        goto frame_reset;
    }
    /* uploads: this frame's vertices and the textures decoded for it */
    copy = SDL_BeginGPUCopyPass(cmd);
    if (!copy) { defer_frame(cmd, NULL, 0); goto frame_reset; }
    if (gsVertCount != 0) {
        SDL_GPUTransferBufferLocation src;
        SDL_GPUBufferRegion dst;
        void *p = sVxfer ? SDL_MapGPUTransferBuffer(sDev, sVxfer, true) : NULL;
        if (!p) { defer_frame(cmd, copy, 0); goto frame_reset; }
        memcpy(p, gsVerts, gsVertCount * sizeof(Vtx));
        SDL_UnmapGPUTransferBuffer(sDev, sVxfer);
        src.transfer_buffer = sVxfer;
        src.offset = 0;
        dst.buffer = sVbuf;
        dst.offset = 0;
        dst.size = gsVertCount * sizeof(Vtx);
        SDL_UploadToGPUBuffer(copy, &src, &dst, true);
    }
    if (gsVuVertCount != 0) {
        SDL_GPUTransferBufferLocation src;
        SDL_GPUBufferRegion dst;
        void *p = sVuXfer ? SDL_MapGPUTransferBuffer(sDev, sVuXfer, true) : NULL;
        if (!p) { defer_frame(cmd, copy, 0); goto frame_reset; }
        memcpy(p, gsVuVerts, gsVuVertCount * 48);
        SDL_UnmapGPUTransferBuffer(sDev, sVuXfer);
        src.transfer_buffer = sVuXfer;
        src.offset = 0;
        dst.buffer = sVuVbuf;
        dst.offset = 0;
        dst.size = gsVuVertCount * 48;
        SDL_UploadToGPUBuffer(copy, &src, &dst, true);
    }
    if (gsVuIdxCount != 0) {
        SDL_GPUTransferBufferLocation src;
        SDL_GPUBufferRegion dst;
        void *p = sVuIXfer ? SDL_MapGPUTransferBuffer(sDev, sVuIXfer, true) : NULL;
        if (!p) { defer_frame(cmd, copy, 0); goto frame_reset; }
        memcpy(p, gsVuIdx, gsVuIdxCount * sizeof(uint32_t));
        SDL_UnmapGPUTransferBuffer(sDev, sVuIXfer);
        src.transfer_buffer = sVuIXfer;
        src.offset = 0;
        dst.buffer = sVuIbuf;
        dst.offset = 0;
        dst.size = gsVuIdxCount * sizeof(uint32_t);
        SDL_UploadToGPUBuffer(copy, &src, &dst, true);
    }
    if (upload_pending_group(copy)) sPendingCount=0;
    for (i = 0; i < sPendingCount; i++) {
        SDL_GPUTransferBufferCreateInfo ti;
        SDL_GPUTransferBuffer *tb;
        SDL_GPUTextureTransferInfo src;
        SDL_GPUTextureRegion dst;
        void *p;
        SDL_zero(ti);
        ti.usage = SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD;
        ti.size = sPending[i].bytes ? sPending[i].bytes : sPending[i].w * sPending[i].h * 4;
        tb = SDL_CreateGPUTransferBuffer(sDev, &ti);
        p = tb ? SDL_MapGPUTransferBuffer(sDev, tb, false) : NULL;
        if (!p) {
            if (tb) SDL_ReleaseGPUTransferBuffer(sDev, tb);
            defer_frame(cmd, copy, i); goto frame_reset;
        }
        memcpy(p, sPending[i].px, ti.size);
        SDL_UnmapGPUTransferBuffer(sDev, tb);
        SDL_zero(src);
        src.transfer_buffer = tb;
        SDL_zero(dst);
        dst.texture = sPending[i].tex;
        dst.mip_level = sPending[i].level;
        dst.w = sPending[i].w;
        dst.h = sPending[i].h;
        dst.d = 1;
        SDL_UploadToGPUTexture(copy, &src, &dst, false);
        SDL_ReleaseGPUTransferBuffer(sDev, tb);
        free(sPending[i].px);
    }
    sPendingCount = 0;
    /* A picture the game uploaded straight into a display buffer (a movie frame): from GS memory into a 512 x 448
       texture here, then scaled into that buffer's texture before the frame's draws (a fade goes on top). */
    for (i = 0; i < 2; i++) {
        SDL_GPUTransferBufferCreateInfo ti;
        SDL_GPUTextureTransferInfo src;
        SDL_GPUTextureRegion dst;
        SDL_GPUTransferBuffer *tb;
        uint32_t *px, x, y, fbp = i ? 0x70 : 0;
        if (!(gGsFbUploads & (1u << i))) {
            continue;
        }
        if (sFbTex[i] == NULL) {
            SDL_GPUTextureCreateInfo ci;
            SDL_zero(ci);
            ci.type = SDL_GPU_TEXTURETYPE_2D;
            ci.format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
            ci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER;
            ci.width = GS_W;
            ci.height = GS_H;
            ci.layer_count_or_depth = 1;
            ci.num_levels = 1;
            sFbTex[i] = SDL_CreateGPUTexture(sDev, &ci);
            if (!sFbTex[i]) { defer_frame(cmd, copy, 0); goto frame_reset; }
        }
        SDL_zero(ti);
        ti.usage = SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD;
        ti.size = GS_W * GS_H * 4;
        tb = SDL_CreateGPUTransferBuffer(sDev, &ti);
        px = tb ? SDL_MapGPUTransferBuffer(sDev, tb, false) : NULL;
        if (!px) {
            if (tb) SDL_ReleaseGPUTransferBuffer(sDev, tb);
            defer_frame(cmd, copy, 0); goto frame_reset;
        }
        for (y = 0; y < GS_H; y++) {
            for (x = 0; x < GS_W; x++) {
                px[y * GS_W + x] = Gs_VramRead(fbp * 32, 8, 0, x, y) | 0xFF000000u;
            }
        }
        SDL_UnmapGPUTransferBuffer(sDev, tb);
        SDL_zero(src);
        src.transfer_buffer = tb;
        SDL_zero(dst);
        dst.texture = sFbTex[i];
        dst.w = GS_W;
        dst.h = GS_H;
        dst.d = 1;
        SDL_UploadToGPUTexture(copy, &src, &dst, false);
        SDL_ReleaseGPUTransferBuffer(sDev, tb);
    }
    SDL_EndGPUCopyPass(copy);
    gGsFbUploads = 0;
    sEndT[1] = gpu_now();
    int refPlateDrawn=0;
    extern SDL_GPUTexture *BulmaStreetTexture(void);
    SDL_GPUTexture *refPlate=BulmaStreetTexture();
    int lastRef=0;
    sAbStep = ab_every() != 0 && gGsFrame % (unsigned)abs(ab_every()) == 0 && gsDrawCount > 1500;
    sGroupOff = sAbStep && ab_every() < 0;
ab_again:
    cur = -1;
    group_layers();
    /* replay the frame */
    lastPipe = lastUni = lastSampler = -1;
    for (n = 0; n < gsDrawCount; n++) {
        const GsDraw *d = sLayerReplay && sLayerRef[n] ? &sLayerReplay[n] : &gsDraws[n];
        SDL_GPUBufferBinding vb;
        SDL_GPUTextureSamplerBinding ts;
        SDL_FColor bc;
        struct { int32_t mode[4]; float misc[4]; float rect[4]; float orig[4]; float extra[4]; } fu;
        int shadowStart;

        if ((unsigned)d->target >= (unsigned)gsTargetCount) continue;
        if (!sTgDep[d->target] && !ensure_depth(d->target)) continue;
        if (d->native >= 100) { /* a picture uploaded into this display buffer (GsGpu_FbUpload): scaled into its texture */
            SDL_GPUBlitInfo bl;
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            SDL_zero(bl);
            bl.source.texture = sFbTex[d->native - 100];
            bl.source.w = GS_W;
            bl.source.h = GS_H;
            bl.destination.texture = sTgCol[d->target];
            bl.destination.w = GS_W * SCALE;
            bl.destination.h = GS_H * SCALE;
            bl.load_op = SDL_GPU_LOADOP_DONT_CARE;
            bl.filter = SDL_GPU_FILTER_LINEAR;
            if (sFbTex[d->native - 100] != NULL) {
                SDL_BlitGPUTexture(cmd, &bl);
                gsTargets[d->target].cleared = 1;
            }
            continue;
        }
        if (d->native == 5) { /* the alpha bytes as they are now, for the draws that test them (TEST.DATE) */
            SDL_GPUCopyPass *cp;
            SDL_GPUTextureLocation from, to;
            int rx, ry, rw, rh;
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            if (!gsTargets[d->target].cleared) {
                continue;
            }
            if (!GsDraw_DateRegion(n, &rx, &ry, &rw, &rh)) { /* only what the draws that follow read (gs_draw.c) */
                continue;
            }
            cp = SDL_BeginGPUCopyPass(cmd);
            SDL_zero(from);
            SDL_zero(to);
            from.texture = sTgAux[d->target];
            from.x = to.x = (Uint32)rx;
            from.y = to.y = (Uint32)ry;
            to.texture = sDateCopy;
            SDL_CopyGPUTextureToTexture(cp, &from, &to, (Uint32)rw, (Uint32)rh, 1, false);
            SDL_EndGPUCopyPass(cp);
            continue;
        }
        if (d->native == 4) { /* the ids as they are now (GfxPost_CopyAlphaToDepth): kept for the passes that index them */
            SDL_GPUCopyPass *cp;
            SDL_GPUTextureLocation from, to;
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            if (!gsTargets[d->target].cleared) {
                continue;
            }
            cp = SDL_BeginGPUCopyPass(cmd);
            SDL_zero(from);
            SDL_zero(to);
            from.texture = sTgAux[d->target];
            to.texture = sAuxCopy;
            SDL_CopyGPUTextureToTexture(cp, &from, &to, GS_W * SCALE, GS_H * SCALE, 1, false);
            SDL_EndGPUCopyPass(cp);
            continue;
        }
        if (d->native == 3) { /* a table pass: both attachments, no depth; reads the depth texture or the alpha copy */
            SDL_GPUColorTargetInfo cts[2];
            SDL_GPUTextureSamplerBinding fs[3];
            SDL_FColor bc;
            SDL_Rect sc = { d->scissor[0], d->scissor[1], d->scissor[2], d->scissor[3] };
            float params[4] = {(float)d->src, d->misc[0], 0.0f, 0.0f};
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            if (!gsTargets[d->target].cleared) {
                continue;
            }
            SDL_zero(cts);
            cts[0].texture = sTgCol[d->target];
            cts[0].load_op = SDL_GPU_LOADOP_LOAD;
            cts[0].store_op = SDL_GPU_STOREOP_STORE;
            cts[1] = cts[0];
            cts[1].texture = sTgAux[d->target];
            pass = SDL_BeginGPURenderPass(cmd, cts, 2, NULL);
            SDL_BindGPUGraphicsPipeline(pass, sPipes[d->pipeline].p);
            bc.r = bc.g = bc.b = bc.a = d->blendc;
            SDL_SetGPUBlendConstants(pass, bc);
            fs[0].texture = sTgDep[d->target];
            fs[0].sampler = sSamplers[6];
            fs[1].texture = sAuxCopy;
            fs[1].sampler = sSamplers[6];
            fs[2].texture = (SDL_GPUTexture *)(uintptr_t)d->tex;
            fs[2].sampler = sSamplers[6];
            SDL_BindGPUFragmentSamplers(pass, 0, fs, 3);
            SDL_PushGPUFragmentUniformData(cmd, 0, params, sizeof(params));
            SDL_SetGPUScissor(pass, &sc);
            SDL_DrawGPUPrimitives(pass, 3, 1, 0, 0);
            SDL_EndGPURenderPass(pass);
            pass = NULL;
            continue;
        }
        if (refPlate && d->native == 1) continue;
        if (d->native == 6) { /* the modern look: the picture copied, then drawn back over itself, changed */
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            if (sGradePipe != NULL && gsTargets[d->target].cleared) {
                Uint32 w = GS_W * SCALE, h = GS_H * SCALE;
                if (sGradeCopy == NULL || sGradeW != w || sGradeH != h) {
                    SDL_GPUTextureCreateInfo tci;
                    Uint32 m = w > h ? w : h;
                    if (sGradeCopy != NULL) { SDL_ReleaseGPUTexture(sDev, sGradeCopy); }
                    for (sGradeLevels = 1; (m >> sGradeLevels) > 0; sGradeLevels++) {
                    }
                    SDL_zero(tci);
                    tci.type = SDL_GPU_TEXTURETYPE_2D;
                    tci.format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM;
                    tci.usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET;
                    tci.width = w;
                    tci.height = h;
                    tci.layer_count_or_depth = 1;
                    tci.num_levels = sGradeLevels; /* (the blur of the energy light and the scene's average) */
                    sGradeCopy = SDL_CreateGPUTexture(sDev, &tci);
                    sGradeW = w;
                    sGradeH = h;
                }
                if (sGradeCopy != NULL) {
                    SDL_GPUCopyPass *cp = SDL_BeginGPUCopyPass(cmd);
                    SDL_GPUTextureLocation from, to;
                    SDL_GPUColorTargetInfo ft;
                    SDL_GPUTextureSamplerBinding fs[3];
                    float params[16 + GS_LIGHTS * 8];
                    SDL_zero(from);
                    SDL_zero(to);
                    from.texture = sTgCol[d->target];
                    to.texture = sGradeCopy;
                    SDL_CopyGPUTextureToTexture(cp, &from, &to, w, h, 1, false);
                    SDL_EndGPUCopyPass(cp);
                    SDL_GenerateMipmapsForGPUTexture(cmd, sGradeCopy);
                    {   /* the scene's average into the slow one (the first time: taken as it is) */
                        SDL_GPUColorTargetInfo bt;
                        SDL_GPUTextureSamplerBinding bs;
                        SDL_FColor k;
                        /* a level where the picture (512 x 448 GS pixels of the 1024 x 1024 buffer) is ~8 texels across */
                        float lod[4] = {6.0f, 512.0f / (float)GS_W, 448.0f / (float)GS_H, 0.0f};
                        for (Uint32 sc3 = SCALE; sc3 > 1; sc3 >>= 1) { lod[0] += 1.0f; }
                        SDL_zero(bt);
                        bt.texture = sBalance;
                        bt.load_op = sBalanceFresh ? SDL_GPU_LOADOP_CLEAR : SDL_GPU_LOADOP_LOAD;
                        bt.store_op = SDL_GPU_STOREOP_STORE;
                        pass = SDL_BeginGPURenderPass(cmd, &bt, 1, NULL);
                        SDL_BindGPUGraphicsPipeline(pass, sAvgPipe);
                        k.r = k.g = k.b = k.a = sBalanceFresh ? 1.0f : 0.06f;
                        SDL_SetGPUBlendConstants(pass, k);
                        bs.texture = sGradeCopy;
                        bs.sampler = sGradeSampler;
                        SDL_BindGPUFragmentSamplers(pass, 0, &bs, 1);
                        SDL_PushGPUFragmentUniformData(cmd, 0, lod, sizeof(lod));
                        SDL_DrawGPUPrimitives(pass, 3, 1, 0, 0);
                        SDL_EndGPURenderPass(pass);
                        pass = NULL;
                        sBalanceFresh = 0;
                    }
                    SDL_zero(ft);
                    ft.texture = sTgCol[d->target];
                    ft.load_op = SDL_GPU_LOADOP_LOAD;
                    ft.store_op = SDL_GPU_STOREOP_STORE;
                    pass = SDL_BeginGPURenderPass(cmd, &ft, 1, NULL);
                    SDL_BindGPUGraphicsPipeline(pass, sGradePipe);
                    fs[0].texture = sGradeCopy;
                    fs[0].sampler = sGradeSampler; /* (level 0 at its own size; the blurs from the mipmaps) */
                    fs[1].texture = sTgDep[d->target]; /* (the ambient shadows read the depth) */
                    fs[1].sampler = sSamplers[6];
                    fs[2].texture = sBalance;
                    fs[2].sampler = sSamplers[6];
                    SDL_BindGPUFragmentSamplers(pass, 0, fs, 3);
                    memcpy(params, d->misc, sizeof(float) * 4);
                    memcpy(params + 4, d->rect, sizeof(float) * 4);
                    memcpy(params + 8, d->orig, sizeof(float) * 4);
                    params[12] = d->blendc;                  /* (the depth buffer's maximum / 65536) */
                    params[13] = (float)d->mode[0] / 100.0f; /* balance */
                    params[14] = (float)d->mode[1] / 100.0f; /* energy light */
                    {   /* the frame's energy lights (gs_draw.c light_add) */
                        int set = d->src >= 0 && d->src < GS_LIGHT_SETS ? d->src : 0, n = gsGradeLightCount[set];
                        params[15] = (float)n;
                        for (int li = 0; li < GS_LIGHTS; li++) {
                            const GsLight *l = &gsGradeLights[set][li];
                            float *o = params + 16 + li * 8;
                            if (li >= n) { memset(o, 0, sizeof(float) * 8); continue; }
                            o[0] = l->x; o[1] = l->y; o[2] = l->rad; o[3] = l->z;
                            o[4] = l->r; o[5] = l->g; o[6] = l->b; o[7] = l->w;
                        }
                    }
                    SDL_PushGPUFragmentUniformData(cmd, 0, params, sizeof(params));
                    SDL_DrawGPUPrimitives(pass, 3, 1, 0, 0);
                    SDL_EndGPURenderPass(pass);
                    pass = NULL;
                }
            }
            continue;
        }
        if (d->native) { /* a native full-screen effect: its own pass on the colour texture alone, reading the alpha copy */
            SDL_GPUColorTargetInfo ft;
            SDL_GPUTextureSamplerBinding fs;
            SDL_Rect sc;
            float params[4];
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
                pass = NULL;
            }
            cur = -1;
            if (!gsTargets[d->target].cleared) {
                continue;
            }
            SDL_zero(ft);
            ft.texture = sTgCol[d->target];
            ft.load_op = SDL_GPU_LOADOP_LOAD;
            ft.store_op = SDL_GPU_STOREOP_STORE;
            pass = SDL_BeginGPURenderPass(cmd, &ft, 1, NULL);
            SDL_BindGPUGraphicsPipeline(pass, d->native == 2 ? sKeyPipe : sOutlinePipe);
            fs.texture = sAuxCopy; /* the ids as copied by the game, not the live alpha (later passes overwrite it) */
            fs.sampler = sSamplers[6]; /* nearest, clamped */
            SDL_BindGPUFragmentSamplers(pass, 0, &fs, 1);
            params[0] = 1.0f / (float)GS_W;
            params[1] = 1.0f / (float)GS_H;
            params[2] = 100.0f / 255.0f; /* the dark rectangle's 0x64 */
            params[3] = getenv("BT3_FX_DEBUG") != NULL ? 1.0f : 0.0f;
            SDL_PushGPUFragmentUniformData(cmd, 0, params, sizeof(params));
            sc = (SDL_Rect){ d->scissor[0], d->scissor[1], d->scissor[2], d->scissor[3] };
            SDL_SetGPUScissor(pass, &sc);
            SDL_DrawGPUPrimitives(pass, 3, 1, 0, 0);
            SDL_EndGPURenderPass(pass);
            pass = NULL;
            continue;
        }
        if(refPlate && !refPlateDrawn && d->vu && d->target==GsDraw_TargetGet((uint32_t)sShowFbp,0)){
            if(pass){SDL_EndGPURenderPass(pass);pass=NULL;}
            cur=-1;
            SDL_GPUBlitInfo bl={0};
            extern int Port_PageAspectMilli(void);
            int width=(824*Port_PageAspectMilli())/1000;
            width=SDL_clamp(width,1,1920);
            bl.source.texture=refPlate;bl.source.x=(1920-width)/5;
            bl.source.w=width;bl.source.h=824;
            bl.destination.texture=sTgCol[d->target];
            bl.destination.w=512*SCALE;bl.destination.h=448*SCALE;
            bl.filter=SDL_GPU_FILTER_LINEAR;bl.load_op=SDL_GPU_LOADOP_DONT_CARE;
            SDL_BlitGPUTexture(cmd,&bl);gsTargets[d->target].cleared=1;
            extern SDL_GPUTexture *BulmaCloudTexture(void);
            SDL_GPUTexture *sky=BulmaCloudTexture();
            extern int Port_RefWindStep(void);
            int left=bl.source.x, frame=Port_RefWindStep()/120;
            for(int part=0;sky && part<2;part++){
                int start=SDL_max(left,part?870:0),end=SDL_min(left+width,part?1920:620);
                if(end<=start)continue;
                int bottom=part?554:460;
                bl.source.texture=sky;bl.source.x=(frame%8)*964+2+start/2;
                bl.source.y=(frame/8)*284+2;bl.source.w=(end-start)/2;bl.source.h=bottom/2;
                bl.destination.x=(start-left)*512*SCALE/width;
                bl.destination.w=(end-left)*512*SCALE/width-bl.destination.x;
                bl.destination.h=bottom*448*SCALE/824;bl.load_op=SDL_GPU_LOADOP_LOAD;
                SDL_BlitGPUTexture(cmd,&bl);
            }
            refPlateDrawn=1;
        }
        shadowStart = (sPipes[d->pipeline].key & (1u << 24)) != 0 &&
            (n == 0 || gsDraws[n - 1].native || gsDraws[n - 1].target != d->target ||
             (sPipes[gsDraws[n - 1].pipeline].key & (1u << 24)) == 0);
        if (shadowStart && pass != NULL) {
            SDL_EndGPURenderPass(pass);
            pass = NULL;
            cur = -1;
        }
        if (d->target != cur) {
            SDL_GPUColorTargetInfo ct, cts[2];
            SDL_GPUDepthStencilTargetInfo dt;
            if (pass != NULL) {
                SDL_EndGPURenderPass(pass);
            }
            SDL_zero(ct);
            SDL_zero(dt);
            ct.texture = sTgCol[d->target];
            ct.load_op = gsTargets[d->target].cleared ? SDL_GPU_LOADOP_LOAD : SDL_GPU_LOADOP_CLEAR;
            ct.store_op = SDL_GPU_STOREOP_STORE;
            cts[1] = ct;
            cts[1].texture = sTgAux[d->target];
            if (getenv("BT3_GPU_MAGENTA") != NULL) { ct.clear_color.r = 1.0f; ct.clear_color.b = 1.0f; ct.clear_color.a = 1.0f; }
            dt.texture = sTgDep[d->target];
            dt.load_op = gsTargets[d->target].cleared ? SDL_GPU_LOADOP_LOAD : SDL_GPU_LOADOP_CLEAR;
            dt.store_op = SDL_GPU_STOREOP_STORE;
            /* Shadow batches stay in this pass. The mask has no use after it, so avoid
               loading or storing stencil on all the other render passes. */
            dt.stencil_load_op = shadowStart ? SDL_GPU_LOADOP_CLEAR : SDL_GPU_LOADOP_DONT_CARE;
            dt.stencil_store_op = SDL_GPU_STOREOP_DONT_CARE;
            gsTargets[d->target].cleared = 1;
            cts[0] = ct;
            pass = SDL_BeginGPURenderPass(cmd, cts, 2, &dt);
            if (sShadowStencil) { SDL_SetGPUStencilReference(pass, 0); lastRef=0; }
            cur = d->target;
            bound = -1;
            lastPipe = lastUni = lastSampler = -1; /* a new pass: everything is set again */
            lastTex = lastTex2 = NULL;
            haveFu = haveScissor = 0;
            lastBlend = -1.0f;
        }
        if (bound != (d->vu != 0)) {
            vb.buffer = d->vu ? sVuVbuf : sVbuf;
            vb.offset = 0;
            SDL_BindGPUVertexBuffers(pass, 0, &vb, 1);
            if (d->vu) {
                SDL_GPUBufferBinding ib;
                ib.buffer = sVuIbuf;
                ib.offset = 0;
                SDL_BindGPUIndexBuffer(pass, &ib, SDL_GPU_INDEXELEMENTSIZE_32BIT);
            }
            bound = d->vu != 0;
        }
        /* Only what changed since the previous draw is set again: most of a frame's 2,000 draws differ from their
           neighbour in one thing (the matrix, or the texture), and each call below costs time in the graphics
           driver (a texture binding makes the library write a new descriptor set). */
        if (sDrawStat >= 0) { /* BT3_DRAW_STAT: why two draws in a row are two */
            int k = 0;
            sDrawStats[0]++;
            if ((int)d->pipeline != lastPipe) { sDrawStats[1]++; k = 1; }
            if (d->vu && (int)d->uniform != lastUni) {
                sDrawStats[2]++; k = 1;
                if (lastUni >= 0 && memcmp(&gsVuUni[d->uniform], &gsVuUni[lastUni], sizeof(Vu0Uniform)) == 0) sDrawStats[3]++;
            }
            if ((SDL_GPUTexture *)(uintptr_t)d->tex != lastTex || (SDL_GPUTexture *)(uintptr_t)d->tex2 != lastTex2) { sDrawStats[4]++; k = 1; }
            if ((int)d->sampler != lastSampler) { sDrawStats[5]++; k = 1; }
            if (d->blendc != lastBlend) { sDrawStats[6]++; }
            if (!haveScissor || memcmp(d->scissor, lastScissor, sizeof(d->scissor)) != 0) { sDrawStats[7]++; k = 1; }
            if (!k) sDrawStats[8]++;
            sDrawStats[9] += d->vu == 0;
            sDrawStats[10] += d->count;
        }
        if (d->vu && (int)d->uniform != lastUni &&
            (lastUni < 0 || memcmp(&gsVuUni[d->uniform], &gsVuUni[lastUni], sizeof(Vu0Uniform)) != 0)) {
            SDL_PushGPUVertexUniformData(cmd, 0, &gsVuUni[d->uniform], sizeof(Vu0Uniform));
            lastUni = (int)d->uniform;
        }
        if ((int)d->pipeline != lastPipe) {
            SDL_BindGPUGraphicsPipeline(pass, sPipes[d->pipeline].p);
            lastPipe = (int)d->pipeline;
        }
        if ((SDL_GPUTexture *)(uintptr_t)d->tex != lastTex || (int)d->sampler != lastSampler || (SDL_GPUTexture *)(uintptr_t)d->tex2 != lastTex2) {
            SDL_GPUTextureSamplerBinding two[2];
            lastTex = (SDL_GPUTexture *)(uintptr_t)d->tex;
            lastSampler = (int)d->sampler;
            two[0].texture = lastTex;
            two[0].sampler = sSamplers[d->sampler];
            lastTex2 = (SDL_GPUTexture *)(uintptr_t)d->tex2;
            two[1].texture = lastTex2 != NULL ? lastTex2 : sDateCopy;
            two[1].sampler = sSamplers[lastTex2 != NULL ? 7 : 6];
            SDL_BindGPUFragmentSamplers(pass, 0, two, 2);
        }
        memset(&fu, 0, sizeof(fu));
        memcpy(fu.mode, d->mode, sizeof(fu.mode));
        memcpy(fu.misc, d->misc, sizeof(fu.misc));
        memcpy(fu.rect, d->rect, sizeof(fu.rect));
        memcpy(fu.orig, d->orig, sizeof(fu.orig));
        fu.extra[1] = d->anime[0];
        fu.extra[2] = d->anime[4];
        fu.extra[3] = d->anime[5];
        if (d->anime[0] != 0.0f) { memcpy(fu.rect, &d->anime[1], 3 * sizeof(float)); }
        fu.extra[0] = d->vu ? (gsVuUni[d->uniform].misc[2] > 0.0f ? gsVuUni[d->uniform].misc[2] : 0.0f) : gsZMax;
        if (!haveFu || memcmp(&fu, &lastFu, sizeof(fu)) != 0) {
            SDL_PushGPUFragmentUniformData(cmd, 0, &fu, sizeof(fu));
            memcpy(&lastFu, &fu, sizeof(fu));
            haveFu = 1;
        }
        if (d->blendc != lastBlend) {
            bc.r = bc.g = bc.b = bc.a = d->blendc;
            SDL_SetGPUBlendConstants(pass, bc);
            lastBlend = d->blendc;
        }
        if (!haveScissor || memcmp(d->scissor, lastScissor, sizeof(d->scissor)) != 0) {
            SDL_Rect r = { d->scissor[0], d->scissor[1], d->scissor[2], d->scissor[3] };
            SDL_SetGPUScissor(pass, &r);
            memcpy(lastScissor, d->scissor, sizeof(lastScissor));
            haveScissor = 1;
        }
        if (sShadowStencil && lastRef!=sLayerRef[n]){
            lastRef=sLayerRef[n]; SDL_SetGPUStencilReference(pass,(Uint8)lastRef);
        }
        if (d->vu) {
            SDL_DrawGPUIndexedPrimitives(pass, d->count, 1, d->first, 0, 0);
        } else {
            SDL_DrawGPUPrimitives(pass, d->count, 1, d->first, 0);
        }
    }
    if (pass != NULL) {
        SDL_EndGPURenderPass(pass);
    }
    /* Show the frame's own buffer: the one sceGsSwapDBuff set up for this frame. (Guessing "the buffer with the most
       draws" showed the shadow buffer, a grey fighter on black, on frames where it happened to receive more.) */
    best = sShowFbp >= 0 ? GsDraw_TargetGet((uint32_t)sShowFbp, 0) : -1;
    for (i = 0; best < 0 && i < gsTargetCount; i++) {
        best = i;
    }
    if (sAbStep && best >= 0) {
        ab_take(cmd, sAbStep - 1, sTgCol[best]);
        if (sAbStep == 1) {
            sAbStep = 2;
            sGroupOff = 1;
            pass = NULL;
            refPlateDrawn = 0;
            for (i = 0; i < gsTargetCount; i++) gsTargets[i].cleared = 0;
            goto ab_again;
        }
        sGroupOff = 0;
    }
    sEndT[2] = gpu_now();
    if (sDrawStat < 0 && sDrawStat != -2) sDrawStat = getenv("BT3_DRAW_STAT") != NULL ? 0 : -2;
    if (sDrawStat >= 0 && ++sDrawStat >= 300) {
        fprintf(stderr, "draws: per picture %d: pipeline %d, matrix %d (the same again %d), texture %d, sampler %d, blend %d, scissor %d, nothing %d, 2D %d, vertices %d\n",
                sDrawStats[0] / 300, sDrawStats[1] / 300, sDrawStats[2] / 300, sDrawStats[3] / 300, sDrawStats[4] / 300, sDrawStats[5] / 300,
                sDrawStats[6] / 300, sDrawStats[7] / 300, sDrawStats[8] / 300, sDrawStats[9] / 300, sDrawStats[10] / 300);
        memset(sDrawStats, 0, sizeof(sDrawStats));
        sDrawStat = 0;
    }
    if (gpu_offscreen()) {
        sw = 1920; sh = 1080;
        if (sOffTex == NULL) {
            SDL_GPUTextureCreateInfo ci;
            SDL_zero(ci);
            ci.type = SDL_GPU_TEXTURETYPE_2D;
            ci.format = GsGpu_ScreenFormat(sDev, sWindow);
            ci.usage = SDL_GPU_TEXTUREUSAGE_COLOR_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER;
            ci.width = sw; ci.height = sh; ci.layer_count_or_depth = 1; ci.num_levels = 1;
            sOffTex = SDL_CreateGPUTexture(sDev, &ci);
        }
        swap = sOffTex; acquired = swap != NULL;
    } else
    acquired = SDL_WaitAndAcquireGPUSwapchainTexture(cmd, sWindow, &swap, &sw, &sh);
    sEndT[3] = gpu_now();
    if (acquired && swap != NULL && best >= 0 && gsTargets[best].cleared) {
        SDL_GPUBlitInfo bl;
        SDL_zero(bl);
        bl.source.texture = sTgCol[best];
        bl.source.w = 512 * SCALE;
        bl.source.h = 448 * SCALE;
        bl.destination.texture = swap;
        {
            int x, y, width, height;
            if (sPrepared && sPresent.sw == sw && sPresent.sh == sh) {
                x = sPresent.x; y = sPresent.y; width = sPresent.w; height = sPresent.h;
            } else {
                present_rect(sw, sh, &x, &y, &width, &height);
            }
            bl.destination.x = x;
            bl.destination.y = y;
            bl.destination.w = width;
            bl.destination.h = height;
            bl.clear_color.a = 1.0f;
        }
        bl.load_op = SDL_GPU_LOADOP_CLEAR;
        bl.filter = SDL_GPU_FILTER_LINEAR;
        SDL_BlitGPUTexture(cmd, &bl);
        if (sPrepared) { /* (made for the size the window had then; another one: the next picture's) */
            if (sUiBuilt && sPresent.sw == sw && sPresent.sh == sh) {
                Ui_DrawAgain(cmd, swap);
            }
        } else {
        gUiPresentX = (int)bl.destination.x; /* the stage-name overlay maps game pixels through this rectangle */
        gUiPresentY = (int)bl.destination.y;
        gUiPresentW = (int)bl.destination.w;
        gUiPresentH = (int)bl.destination.h;
        Ui_Draw(cmd, swap);
        }
        {   /* BT3_UI_SHOT=<frame>:<file.ppm>: the window's picture with the settings window on it, for checking
                the settings window without a person or a screen capture (drawn a second time into a texture).
                BT3_UI_SHOT=<frame>,<frame>,...:<file.ppm>: several pictures of one run (the frames in rising
                order), each to <file.ppm> with the frame's number put before ".ppm"; for what the port draws over
                the game through a run of menus (the page of extra modes). */
            static int frame = -1, several;
            static const char *file, *next;
            static char numbered[1024];
            if (frame < 0) {
                frame = 0;
                if (getenv("BT3_UI_SHOT") != NULL && (file = strchr(getenv("BT3_UI_SHOT"), ':')) != NULL) {
                    frame = atoi(getenv("BT3_UI_SHOT"));
                    next = strchr(getenv("BT3_UI_SHOT"), ',');
                    several = next != NULL && next < file;
                    next = several ? next + 1 : NULL;
                    file++;
                }
            }
            if (frame > 0 && gGsFrame >= (unsigned)frame) {
                SDL_GPUTextureCreateInfo ci;
                SDL_GPUTransferBufferCreateInfo ti;
                SDL_GPUTransferBuffer *tb;
                SDL_GPUTextureRegion src;
                SDL_GPUTextureTransferInfo dst;
                SDL_GPUCommandBuffer *c2;
                SDL_GPUCopyPass *cp;
                SDL_GPUFence *fence;
                SDL_GPUTexture *tex;
                SDL_GPUTextureFormat fmt = GsGpu_ScreenFormat(sDev, sWindow);
                int bgr = fmt == SDL_GPU_TEXTUREFORMAT_B8G8R8A8_UNORM || fmt == SDL_GPU_TEXTUREFORMAT_B8G8R8A8_UNORM_SRGB;
                uint8_t *px;
                FILE *fp;
                Uint32 x, y;

                if (several) {
                    const char *dot = strrchr(file, '.');
                    int stem = dot != NULL ? (int)(dot - file) : (int)strlen(file);
                    snprintf(numbered, sizeof(numbered), "%.*s_%05d%s", stem, file, frame, dot != NULL ? dot : "");
                }
                frame = 0;
                if (next != NULL) { /* the next frame of the list, if there is one */
                    frame = atoi(next);
                    next = strchr(next, ',');
                    next = next != NULL && next < file ? next + 1 : NULL;
                }
                SDL_zero(ci);
                ci.type = SDL_GPU_TEXTURETYPE_2D;
                ci.format = fmt;
                ci.usage = SDL_GPU_TEXTUREUSAGE_COLOR_TARGET | SDL_GPU_TEXTUREUSAGE_SAMPLER;
                ci.width = sw;
                ci.height = sh;
                ci.layer_count_or_depth = 1;
                ci.num_levels = 1;
                tex = SDL_CreateGPUTexture(sDev, &ci);
                c2 = SDL_AcquireGPUCommandBuffer(sDev);
                bl.destination.texture = tex;
                SDL_BlitGPUTexture(c2, &bl);
                Ui_DrawAgain(c2, tex);
                SDL_zero(ti);
                ti.usage = SDL_GPU_TRANSFERBUFFERUSAGE_DOWNLOAD;
                ti.size = sw * sh * 4;
                tb = SDL_CreateGPUTransferBuffer(sDev, &ti);
                SDL_zero(src);
                src.texture = tex;
                src.w = sw;
                src.h = sh;
                src.d = 1;
                SDL_zero(dst);
                dst.transfer_buffer = tb;
                cp = SDL_BeginGPUCopyPass(c2);
                SDL_DownloadFromGPUTexture(cp, &src, &dst);
                SDL_EndGPUCopyPass(cp);
                fence = SDL_SubmitGPUCommandBufferAndAcquireFence(c2);
                SDL_WaitForGPUFences(sDev, true, &fence, 1);
                SDL_ReleaseGPUFence(sDev, fence);
                px = SDL_MapGPUTransferBuffer(sDev, tb, false);
                fp = fopen(several ? numbered : file, "wb");
                if (fp != NULL && px != NULL) {
                    fprintf(fp, "P6\n%u %u\n255\n", sw, sh);
                    for (y = 0; y < sh; y++) {
                        for (x = 0; x < sw; x++) {
                            const uint8_t *q = &px[(y * sw + x) * 4];
                            uint8_t rgb[3] = {q[bgr ? 2 : 0], q[1], q[bgr ? 0 : 2]};
                            fwrite(rgb, 1, 3, fp);
                        }
                    }
                    fclose(fp);
                }
                SDL_UnmapGPUTransferBuffer(sDev, tb);
                SDL_ReleaseGPUTransferBuffer(sDev, tb);
                SDL_ReleaseGPUTexture(sDev, tex);
            }
        }
    }
    sEndT[4] = gpu_now();
    if (gpu_offscreen()) { /* round 201: no window to wait for: at most two pictures on their way, or a busy card piles them up in memory */
        static SDL_GPUFence *way[2];
        static int turn;
        if (way[turn] != NULL) {
            SDL_WaitForGPUFences(sDev, true, &way[turn], 1);
            SDL_ReleaseGPUFence(sDev, way[turn]);
        }
        way[turn] = SDL_SubmitGPUCommandBufferAndAcquireFence(cmd);
        turn ^= 1;
    } else SDL_SubmitGPUCommandBuffer(cmd);
    { extern void Port_LagMark(int what); Port_LagMark('S'); }
    if (sAbStep == 2) { ab_compare(); sAbStep = 0; }
    {   /* BT3_GS_VERBOSE: once a second, where the end of the frame spends its time */
        static uint64_t sum[5];
        static int count;
        uint64_t now = gpu_now();
        sum[0] += sEndT[1] - sEndT[0];
        sum[1] += sEndT[2] - sEndT[1];
        sum[2] += sEndT[3] - sEndT[2];
        sum[3] += sEndT[4] - sEndT[3];
        sum[4] += now - sEndT[4];
        if (++count == 60) {
            if (getenv("BT3_GS_VERBOSE") != NULL) {
                fprintf(stderr, "time:   of ending the frame: uploads %.2f ms, issuing the draws %.2f, waiting for the screen's buffer %.2f, "
                                "showing %.2f, handing over to the driver %.2f\n",
                        (double)sum[0] / 60e6, (double)sum[1] / 60e6, (double)sum[2] / 60e6, (double)sum[3] / 60e6, (double)sum[4] / 60e6);
            }
            count = 0;
            memset(sum, 0, sizeof(sum));
        }
    }
    /* BT3_SHOT=<n>: every n frames, read the shown buffer back and write port/build/shots/gpu_NNNNN.ppm */
    {
        static int every = -1;
        if (every < 0) {
            every = getenv("BT3_SHOT") != NULL ? atoi(getenv("BT3_SHOT")) : 0;
        }
        {   /* BT3_SHOT_VBLANK=<n>: one screenshot at the first frame shown at or after that vertical blank (the
                clock of the headless traces, so a console save state's tick can be matched) */
            extern unsigned gPortVBlanks;
            static int done;
            if (!done && getenv("BT3_SHOT_VBLANK") != NULL && gPortVBlanks >= (unsigned)atoi(getenv("BT3_SHOT_VBLANK"))) {
                done = 1;
                every = 1;
                fprintf(stderr, "bt3: screenshot at vertical blank %u = frame %u\n", gPortVBlanks, gGsFrame);
            } else if (getenv("BT3_SHOT_VBLANK") != NULL) {
                every = 0;
            }
        }
        {   /* BT3_FINISH_SHOT=<n>: every n ticks of a dramatic finish (round 200) */
            extern int Port_FinishClock(void);
            static int step = -1, last = -1;
            int now = Port_FinishClock();
            if (step < 0) step = getenv("BT3_FINISH_SHOT") != NULL ? atoi(getenv("BT3_FINISH_SHOT")) : 0;
            if (step > 0) every = now >= 0 && now / step != last ? 1 : 0;
            last = step > 0 && now >= 0 ? now / step : -1;
        }
        /* BT3_SHOT_FROM / BT3_SHOT_TO limit the frames */
        if (every > 0 && gGsFrame % (unsigned)every == 0 && best >= 0 && gsTargets[best].cleared &&
            (getenv("BT3_SHOT_FROM") == NULL || (int)gGsFrame >= atoi(getenv("BT3_SHOT_FROM"))) &&
            (getenv("BT3_SHOT_TO") == NULL || (int)gGsFrame <= atoi(getenv("BT3_SHOT_TO")))) {
            SDL_GPUTransferBufferCreateInfo ti;
            SDL_GPUTransferBuffer *tb;
            SDL_GPUTextureRegion src;
            SDL_GPUTextureTransferInfo dst;
            SDL_GPUCommandBuffer *c2 = SDL_AcquireGPUCommandBuffer(sDev);
            SDL_GPUCopyPass *cp = SDL_BeginGPUCopyPass(c2);
            SDL_GPUFence *fence;
            Uint32 w = 512 * SCALE, h = 448 * SCALE, x, y;
            uint8_t *px;
            char name[64];
            FILE *fp;

            SDL_zero(ti);
            ti.usage = SDL_GPU_TRANSFERBUFFERUSAGE_DOWNLOAD;
            ti.size = w * h * 4;
            tb = SDL_CreateGPUTransferBuffer(sDev, &ti);
            SDL_zero(src);
            src.texture = getenv("BT3_SHOT_AUX") != NULL ? sTgAux[best] : sTgCol[best];
            src.w = w;
            src.h = h;
            src.d = 1;
            SDL_zero(dst);
            dst.transfer_buffer = tb;
            SDL_DownloadFromGPUTexture(cp, &src, &dst);
            SDL_EndGPUCopyPass(cp);
            fence = SDL_SubmitGPUCommandBufferAndAcquireFence(c2);
            SDL_WaitForGPUFences(sDev, true, &fence, 1);
            SDL_ReleaseGPUFence(sDev, fence);
            px = SDL_MapGPUTransferBuffer(sDev, tb, false);
            snprintf(name, sizeof(name), "port/build/shots/gpu_%05u.ppm", gGsFrame);
            fp = fopen(name, "wb");
            if (fp != NULL && px != NULL) {
                fprintf(fp, "P6\n%u %u\n255\n", w, h);
                for (y = 0; y < h; y++) {
                    for (x = 0; x < w; x++) {
                        if (getenv("BT3_SHOT_AUX") != NULL) { /* one byte per pixel: show it as grey, times 16 to see small ids */
                            uint8_t g = (uint8_t)(px[y * w + x] * 16), t[3] = {g, g, px[y * w + x]};
                            fwrite(t, 1, 3, fp);
                        } else {
                            fwrite(&px[(y * w + x) * 4], 1, 3, fp);
                        }
                    }
                }
                fclose(fp);
            }
            SDL_UnmapGPUTransferBuffer(sDev, tb);
            SDL_ReleaseGPUTransferBuffer(sDev, tb);
        }
    }
frame_reset:
    sPrepared = 0;
    for (i = 0; i < gsTargetCount; i++) {
        gsTargets[i].draws = 0;
    }
    {
        /* (a frame that filled one of the tables: what came after was not drawn; said once, with the numbers) */
        static int said;
        if (!said && (gsVuUniCount >= MAX_VU_UNIFORMS || gsDrawCount >= MAX_DRAWS || gsVuVertCount + 64 > MAX_VU_VERTS)) {
            said = 1;
            fprintf(stderr, "bt3: a frame filled the renderer's tables (model blocks %d/%d, draws %d/%d, model vertices %d/%d): "
                            "the rest of it was not drawn\n", (int)gsVuUniCount, MAX_VU_UNIFORMS, (int)gsDrawCount, MAX_DRAWS,
                    (int)gsVuVertCount, MAX_VU_VERTS);
        }
    }
    gsVertCount = 0;
    gsVuVertCount = 0;
    gsVuIdxCount = 0;
    gsVuUniCount = 0;
    gsDrawCount = 0;
    gsAnchor = 0;
    gsSkipped = 0;
    gsNative = 0;
}

/* Target i's picture, reduced to the GS's 512 x 448 (the nearest pixel of each: the cross-fade it is for is a
   half-second blend). A copy from the card, waited for: a few times in a fight's intro. */
static int vk_target_read(int i, uint8_t *rgba) {
    SDL_GPUTransferBufferCreateInfo ti;
    SDL_GPUTransferBuffer *tb;
    SDL_GPUTextureRegion src;
    SDL_GPUTextureTransferInfo dst;
    SDL_GPUCommandBuffer *cmd;
    SDL_GPUCopyPass *cp;
    SDL_GPUFence *fence;
    Uint32 w = 512 * SCALE, h = 448 * SCALE, x, y; /* (the picture's part of the target, as the screenshot's) */
    const uint8_t *px;

    if (sDev == NULL || sTgCol[i] == NULL) {
        return 0;
    }
    SDL_zero(ti);
    ti.usage = SDL_GPU_TRANSFERBUFFERUSAGE_DOWNLOAD;
    ti.size = w * h * 4;
    tb = SDL_CreateGPUTransferBuffer(sDev, &ti);
    if (tb == NULL) {
        return 0;
    }
    cmd = SDL_AcquireGPUCommandBuffer(sDev);
    if (cmd == NULL) { SDL_ReleaseGPUTransferBuffer(sDev, tb); return 0; } /* Round 84 */
    cp = SDL_BeginGPUCopyPass(cmd);
    if(!cp){SDL_SubmitGPUCommandBuffer(cmd);SDL_ReleaseGPUTransferBuffer(sDev,tb);return 0;}
    ++reads;
    SDL_zero(src);
    src.texture = sTgCol[i];
    src.w = w;
    src.h = h;
    src.d = 1;
    SDL_zero(dst);
    dst.transfer_buffer = tb;
    SDL_DownloadFromGPUTexture(cp, &src, &dst);
    SDL_EndGPUCopyPass(cp);
    fence = SDL_SubmitGPUCommandBufferAndAcquireFence(cmd); { extern void Port_LagMark(int what); Port_LagMark('S'); }
    if(!fence || !SDL_WaitForGPUFences(sDev,true,&fence,1)){
        if(fence)SDL_ReleaseGPUFence(sDev,fence);
        SDL_ReleaseGPUTransferBuffer(sDev,tb);return 0;
    }
    SDL_ReleaseGPUFence(sDev, fence);
    px = SDL_MapGPUTransferBuffer(sDev, tb, false);
    if (px != NULL) {
        for (y = 0; y < 448; y++) {
            for (x = 0; x < 512; x++) {
                memcpy(rgba + (y * 512 + x) * 4, px + ((size_t)(y * SCALE + SCALE / 2) * w + x * SCALE + SCALE / 2) * 4, 4);
            }
        }
        SDL_UnmapGPUTransferBuffer(sDev, tb);
    }
    SDL_ReleaseGPUTransferBuffer(sDev, tb);
    return px != NULL;
}

static void vk_target_copy(int src, int dst) {
    SDL_GPUCommandBuffer *cmd;
    SDL_GPUBlitInfo bl;
    if (sDev == NULL || sTgCol[src] == NULL || sTgCol[dst] == NULL) {
        return;
    }
    cmd = SDL_AcquireGPUCommandBuffer(sDev);
    if (cmd == NULL) { return; } /* Round 84 */
    SDL_zero(bl);
    bl.source.texture = sTgCol[src];
    bl.source.w = GS_W * SCALE;
    bl.source.h = GS_H * SCALE;
    bl.destination.texture = sTgCol[dst];
    bl.destination.w = GS_W * SCALE;
    bl.destination.h = GS_H * SCALE;
    bl.load_op = SDL_GPU_LOADOP_DONT_CARE;
    bl.filter = SDL_GPU_FILTER_NEAREST;
    SDL_BlitGPUTexture(cmd, &bl);
    SDL_SubmitGPUCommandBuffer(cmd); { extern void Port_LagMark(int what); Port_LagMark('S'); }
}

GsBackend sVulkanBackend = {
    "vulkan",
    vk_init,
    vk_frame_end,
    scale_changed,
    white_tex,
    tex_create,
    tex_upload,
    tex_destroy,
    tex_slots_left,
    target_ensure,
    target_drop,
    target_color,
    target_aux,
    target_depth,
    pipe_get,
    vk_target_read,
    vk_target_copy,
    vk_frame_prepare,
};
