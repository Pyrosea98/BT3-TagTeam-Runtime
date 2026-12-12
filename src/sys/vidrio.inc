#ifdef PORT
/* The normal toon pass uses fixed opaque blending. Keep its lighting, but
   transmit part of the stage colour through this marked shell. */
static void SpaceWish_AmberBlend(ObjDrawObj *obj) {
    const u32 *header=(const u32 *)obj->mdl.model;
    if(header[27]==160 && header[36]==0x52424d41 && header[37]==1)
        Dma_AddAlpha(((u64)104<<32)|0x64);
}
#endif
