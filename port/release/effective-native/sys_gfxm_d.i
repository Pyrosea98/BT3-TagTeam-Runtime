# 1 "/src/src/sys/gfxm_d.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/src/src/sys/gfxm_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_d.c" 2







# 1 "include/sys/gfxm_d.h" 1



# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 5 "include/sys/gfxm_d.h" 2
# 14 "include/sys/gfxm_d.h"
typedef struct FlashDMovie {
               u8 unk00[0x14];
               s32 speed;
} FlashDMovie;


typedef struct FlashDTl {
               FlashDMovie * __ptr32 __uptr owner;
               u8 unk04[0x11];
               u8 state;
               u8 unk16[2];
} FlashDTl;




typedef struct FlashDUv {
               s32 u0;
               s32 v0;
               s32 u1;
               s32 v1;
} FlashDUv;
# 49 "include/sys/gfxm_d.h"
typedef struct FlashDClip {
               char name[0x44];
               s32 flags;
               s32 ovFlags;
               f32 ovX;
               f32 ovY;
               f32 ovAlpha;
               f32 ovScaleX;
               f32 ovScaleY;
               f32 ovColor;
               FlashDUv ovUv;
               s32 ovTex;
               u8 unk78[8];
               f32 x;
               u8 unk84[8];
               f32 y;
               u8 unk90[0x18];
               f32 alphaMul;
               u8 unkAC[6];
               s16 alphaAdd;
               s32 preDraw;
               s32 postDraw;
               s32 preArg;
               s32 postArg;
               s32 drawOver;
               s32 overArg;
               FlashDTl tl;
} FlashDClip;

typedef struct FlashDClipList {
               FlashDClip * __ptr32 __uptr items;
               u32 count;
} FlashDClipList;


typedef struct FlashDRef {
               s32 index;
               s32 more;
} FlashDRef;

void FlashClipList_GotoLabel(FlashDClipList *list, FlashDRef *ref, char *label);
void FlashClipList_SetPreDraw(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg);
void FlashClipList_SetPostDraw(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg);
void FlashClipList_SetDrawOver(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg);
void FlashClipList_SetFlags(FlashDClipList *list, FlashDRef *ref, s32 mask, u8 on);
void FlashClipList_SetOverride(FlashDClipList *list, FlashDRef *ref, s32 mask, u8 on);
void FlashClipList_SetOffset(FlashDClipList *list, FlashDRef *ref, s32 x, s32 y);
void FlashClipList_SetScale(FlashDClipList *list, FlashDRef *ref, f32 x, f32 y);
void FlashClipList_SetAlpha(FlashDClipList *list, FlashDRef *ref, f32 alpha);
void FlashClipList_SetColor(FlashDClipList *list, FlashDRef *ref, f32 color);
void FlashClipList_SetTex(FlashDClipList *list, FlashDRef *ref, s32 tex);
void FlashClipList_SetUv(FlashDClipList *list, FlashDRef *ref, FlashDUv *uv);
void FlashClipList_GetPos(FlashDClipList *list, FlashDRef *ref, s32 *x, s32 *y);
f32 FlashClipList_GetAlpha(FlashDClipList *list, FlashDRef *ref);
# 10 "/src/src/sys/gfxm_d.c" 2

extern int strcmp(const char *a, const char *b);
extern void FlashTl_GotoLabel(FlashDTl *tl, char *label, s32 fromStart);
extern void FlashTl_Advance(FlashDTl *tl, s32 speed, s32 a, s32 freeRun);



void FlashClipList_GotoLabel(FlashDClipList *list, FlashDRef *ref, char *label) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    FlashDClip * __ptr32 __uptr p;
    s32 n;
    u32 i;

    FlashTl_GotoLabel(&clip->tl, label, 1);
    if (clip->tl.state & 0x04) {
        if (clip->flags & 8) {
            FlashTl_Advance(&clip->tl, clip->tl.owner->speed, 1, 1);
        } else {
            FlashTl_Advance(&clip->tl, clip->tl.owner->speed, 1, 0);
        }
    }
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            p = &clip[i];
            if (strcmp(p->name, clip->name) == 0) {
                FlashTl_GotoLabel(&p->tl, label, 1);
                if (p->tl.state & 0x04) {
                    if (p->flags & 8) {
                        FlashTl_Advance(&p->tl, p->tl.owner->speed, 1, 1);
                    } else {
                        FlashTl_Advance(&p->tl, p->tl.owner->speed, 1, 0);
                    }
                }
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetPreDraw(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->preDraw = fn;
    clip->preArg = arg;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].preDraw = fn;
                clip[i].preArg = arg;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetPostDraw(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->postDraw = fn;
    clip->postArg = arg;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].postDraw = fn;
                clip[i].postArg = arg;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetDrawOver(FlashDClipList *list, FlashDRef *ref, s32 fn, s32 arg) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->drawOver = fn;
    clip->overArg = arg;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].drawOver = fn;
                clip[i].overArg = arg;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetFlags(FlashDClipList *list, FlashDRef *ref, s32 mask, u8 on) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    if (on) {
        clip->flags |= mask;
    } else {
        clip->flags &= ~mask;
    }
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                if (on) {
                    clip[i].flags |= mask;
                } else {
                    clip[i].flags &= ~mask;
                }
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetOverride(FlashDClipList *list, FlashDRef *ref, s32 mask, u8 on) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    if (on) {
        clip->ovFlags |= mask;
    } else {
        clip->ovFlags &= ~mask;
    }
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                if (on) {
                    clip[i].ovFlags |= mask;
                } else {
                    clip[i].ovFlags &= ~mask;
                }
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetOffset(FlashDClipList *list, FlashDRef *ref, s32 x, s32 y) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;
    f32 fx = x;
    f32 fy = y;

    clip->ovX = fx;
    clip->ovY = fy;
    clip->ovFlags |= 0x02;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].ovX = fx;
                clip[i].ovY = fy;
                clip[i].ovFlags |= 0x02;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetScale(FlashDClipList *list, FlashDRef *ref, f32 x, f32 y) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->ovScaleX = x;
    clip->ovScaleY = y;
    clip->ovFlags |= 0x10;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].ovScaleX = x;
                clip[i].ovScaleY = y;
                clip[i].ovFlags |= 0x10;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetAlpha(FlashDClipList *list, FlashDRef *ref, f32 alpha) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    FlashDClip * __ptr32 __uptr p;
    s32 n;
    u32 i;

    if (alpha > 0x800000p-23f) {
        clip->ovAlpha = 0x800000p-23f;
    } else if (alpha < 0x0p0f) {
        clip->ovAlpha = 0x0p0f;
    } else {
        clip->ovAlpha = alpha;
    }
    clip->ovFlags |= 0x08;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            p = &clip[i];
            if (strcmp(p->name, clip->name) == 0) {
                if (alpha > 0x800000p-23f) {
                    p->ovAlpha = 0x800000p-23f;
                } else if (alpha < 0x0p0f) {
                    p->ovAlpha = 0x0p0f;
                } else {
                    p->ovAlpha = alpha;
                }
                p->ovFlags |= 0x08;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetColor(FlashDClipList *list, FlashDRef *ref, f32 color) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    FlashDClip * __ptr32 __uptr p;
    s32 n;
    u32 i;

    if (color > 0x800000p-23f) {
        clip->ovColor = 0x800000p-23f;
    } else if (color < 0x0p0f) {
        clip->ovColor = 0x0p0f;
    } else {
        clip->ovColor = color;
    }
    clip->ovFlags |= 0x20;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            p = &clip[i];
            if (strcmp(p->name, clip->name) == 0) {
                if (color > 0x800000p-23f) {
                    p->ovColor = 0x800000p-23f;
                } else if (color < 0x0p0f) {
                    p->ovColor = 0x0p0f;
                } else {
                    p->ovColor = color;
                }
                p->ovFlags |= 0x20;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetTex(FlashDClipList *list, FlashDRef *ref, s32 user) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 n;
    u32 i;

    clip->ovTex = user;
    clip->ovFlags |= 0x01;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            if (strcmp(clip[i].name, clip->name) == 0) {
                clip[i].ovTex = user;
                clip[i].ovFlags |= 0x01;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_SetUv(FlashDClipList *list, FlashDRef *ref, FlashDUv *uv) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    FlashDClip * __ptr32 __uptr p;
    s32 n;
    u32 i;

    clip->ovUv.u0 = uv->u0;
    clip->ovUv.v0 = uv->v0;
    clip->ovUv.u1 = uv->u1;
    clip->ovUv.v1 = uv->v1;
    clip->ovFlags |= 0x04;
    n = ref->more;
    if (n != 0) {
        for (i = 1; i < list->count - ref->index; i++) {
            p = &clip[i];
            if (strcmp(p->name, clip->name) == 0) {
                p->ovUv.u0 = uv->u0;
                p->ovUv.v0 = uv->v0;
                p->ovUv.u1 = uv->u1;
                p->ovUv.v1 = uv->v1;
                p->ovFlags |= 0x04;
                n--;
                if (n == 0) {
                    break;
                }
            }
        }
    }
}


void FlashClipList_GetPos(FlashDClipList *list, FlashDRef *ref, s32 *x, s32 *y) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];

    *x = clip->x;
    *y = clip->y;
    if (clip->ovFlags & 0x02) {
        *x += (s32)clip->ovX;
        *y += (s32)clip->ovY;
    }
}


f32 FlashClipList_GetAlpha(FlashDClipList *list, FlashDRef *ref) {
    FlashDClip * __ptr32 __uptr clip = &list->items[ref->index];
    s32 a = (s32)(clip->alphaMul * 0x800000p-16f) + clip->alphaAdd;
    f32 f;

    f = (a < 0) ? 0 : ((a > 255) ? 255 : a);
    if (clip->ovFlags & 0x08) {
        f = f * clip->ovAlpha * 0x800000p-30f;
    } else {
        f = f * 0x800000p-30f;
    }
    return f;
}
