/* Texture packs (gs_texpack.c): replacement textures found by PCSX2's file names. */
#ifndef PORT_GS_TEXPACK_H
#define PORT_GS_TEXPACK_H
#include <stdint.h>

#define TEXPACK_MAX_LEVELS 14

typedef struct TexPackImage {
    uint8_t *file;                            /* the whole file (TexPack_Free) */
    uint32_t w, h;
    int format;                               /* 0: 8-bit R, G, B, A; 1, 2, 3: DXT1, DXT3, DXT5 */
    int levels;
    const uint8_t *data[TEXPACK_MAX_LEVELS];  /* each level's data, inside `file` */
    uint32_t bytes[TEXPACK_MAX_LEVELS];
} TexPackImage;

void TexPack_Init(void);  /* looks through the folder once */
int TexPack_Count(void);
/* The file for the texture the GS registers describe (as it lies in GS memory now), or NULL. *maxAlpha: the largest
   alpha byte the original texture has. The game uses bit 7 of the alpha it writes into the picture as a mask for
   later draws (a texture whose alpha stays at 0x7F never sets it); a replacement's alpha is redrawn and compressed
   and strays over 0x80 in places, so the renderer keeps it at or below the original's largest value. */
const char *TexPack_Lookup(uint32_t tbp, uint32_t tbw, uint32_t psm, uint32_t tw, uint32_t th, uint32_t tcc, uint32_t cbp, uint32_t cpsm,
                           uint32_t *maxAlpha);
int TexPack_Load(const char *path, TexPackImage *img);
/* Round 27ar: like TexPack_Load, but a replacement not decoded yet is decoded on a worker thread: 0 with *pending set
   to its key (the original is drawn meanwhile). TexPack_AsyncGen changes whenever decoded ones arrive (and takes them
   in); TexPack_Ready(key): it is in memory now, or it failed (either way the waiting is over). */
int TexPack_LoadAsync(const char *path, TexPackImage *img, uint64_t *pending);
unsigned TexPack_AsyncGen(void);
int TexPack_Ready(uint64_t key);
uint64_t TexPack_KeyOf(const char *path); /* Round 29: the key TexPack_LoadAsync gives `path` */
/* Texture dump (setting texture_dump, or BT3_TEX_DUMP=1): every texture the pack does not replace is written once
   to the folder "textures_dump" under the PCSX2 name a replacement for it would need, so the textures the pack lacks
   (the added characters) can be upscaled and dropped into "textures". TexPack_LastName: the name the last
   TexPack_Lookup worked out ("" when it could not). */
int TexPack_Dumping(void);
int TexPack_AutoHD(void); /* automatic HD of the fighters' textures the pack lacks (gs_texpack.c) */
const char *TexPack_LastName(void);
void TexPack_Dump(const uint32_t *rgba, uint32_t w, uint32_t h);
void TexPack_Free(TexPackImage *img);

#endif
