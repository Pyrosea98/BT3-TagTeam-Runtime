/* The optional GLNT chunk stores vertex UV offsets relative to the mesh list. */
#ifdef PORT
extern int Port_Setting(const char *, int);
typedef struct ShenGlint {
    u32 offset;
    u16 phase;
    u16 vertices;
} ShenGlint;

static void Shen_UpdateGlints(void) {
    u8 *obj = gShenScene->actor[SHENSCENE_ACTOR_DRAGON].obj;
    u8 *file;
    u32 meshOfs, count, bytes, i;
    ShenGlint *entry;
    int motion;
    if (!obj) return;
    file = *(u8 **)(obj + 0x18);
    if (!file) return;
    meshOfs = *(u32 *)(file + 0x6c);
    if (meshOfs < 160 || meshOfs > 16384) return;
    if (*(u32 *)(file + 144) != 0x544e4c47 || *(u32 *)(file + 148) != 1) return;
    count = *(u32 *)(file + 152);
    bytes = *(u32 *)(file + 156);
    if (count > (meshOfs-160)/sizeof(ShenGlint) || bytes < 148) return;
    motion = Port_Setting("mod_title_motion",1);
    entry = (ShenGlint *)(file + 160);
    for (i=0; i<count; ++i) {
        u32 j, step = ((u32)gShenScene->frame + entry[i].phase) & 127;
        u32 slot = 0;
        if (entry[i].vertices != 3 || (entry[i].offset & 3) || entry[i].offset > bytes-100) continue;
        if (motion && step < 17) {
            u32 level = step <= 8 ? step : 16-step;
            slot = level >= 7 ? 7 : level >= 5 ? 3 : level >= 3 ? 1 : 10;
        }
        for (j=0; j<3; ++j) {
            f32 *u = (f32 *)(file + meshOfs + entry[i].offset + 48*j);
            *u = (slot + 0.5f)/16.0f;
        }
    }
}
#endif
