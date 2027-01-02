#ifdef PORT
#include "coop_selection.h"
#endif
#ifdef PORT
#include "tag_tournament_port.h"
#endif
#include "common.h"
#include "main.h"
#include "battle/battle.h"
#include "battle/btl_cam.h"
#include "battle/btl_demo_cam.h"
#include "sys/heap.h"
#include "sys/pad.h"

/* Battle camera, 0x23E040-0x23F620. See battle/btl_cam.h for the structures and the per-frame flow. */

extern void *memset(void *dst, s32 c, u32 n);
extern s32 rand(void);

/* Vector / matrix maths (VU0 macro-mode routines at 0x120098..0x1222xx). */
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec4_SetZeroW1(Vec4 *dst);               /* dst = 0 */
extern void Vec4_SetZero(Vec4 *dst);               /* dst = 0 */
extern f32 Vec3_DistSq(Vec4 *a, Vec4 *b);         /* distance */
extern void Mtx_StoreIdentity(Mtx44 *dst);
extern void Mtx_Mul(Mtx44 *a, Mtx44 *b, Mtx44 *dst); /* matrix product */
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);      /* copy */
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);      /* gives the camera axes as rows 0..2 */
extern void Vu0Screen_SetMulMtx(Mtx44 *a, Mtx44 *b);          /* product into VU0 registers ... */
extern void Vu0Screen_StoreMtx(Mtx44 *dst);                /* ... stored here */
extern void Vu0Clip_SetMulMtx(Mtx44 *a, Mtx44 *b);
extern void Vu0Clip_StoreMtx(Mtx44 *dst);
extern void Vu0Screen_LoadMtx(Mtx44 *src);                /* loads the world-to-screen matrix into VU0 registers */
extern void Vu0Clip_LoadMtx(Mtx44 *src);                /* loads the world-to-clip matrix into VU0 registers */
extern void Vu0View_SetRotTrans(Vec4 *rot, Vec4 *trans);  /* rotation + translation matrix into VU0 registers ... */
extern void Vu0View_StoreMtx(Mtx44 *dst);                /* ... stored here */

/* Battle side. */
extern s32 BattleSide_GetObjId(s32 side);                 /* id of the side's fighter object */
extern s32 BattleReplay_IsActive(void);
extern s32 BattleSide_GetControl(s32 side);
extern void BtlCharApi_GetCamPose(s32 objId, Vec4 *pos, Vec4 *rot); /* the fighter camera's pose */
extern s32 BtlCharApi_HasCamPriority(s32 objId);                /* the fighter camera's priority */
extern s32 BtlCharApi_GetMgrUnk134(void);
extern s32 StgCol_TraceSphere(s32 obj, void *seg, Vec4 *hitPos, f32 *frac, void *unk);
extern s32 BtlStage_FindZoneNear(s32 arg0, Vec4 *pos);
extern s32 D_002FF280[2];

extern View gDbgCamView;
extern s32 gDbgCamLocked;

/* Rebuilds the projection matrices of a view from its parameters. */
void View_BuildProjection(View *view) {
    Mtx44 tmp;
    f32 zScale;
    f32 zOfs;
    f32 hw;
    f32 hh;
    f32 ox;
    f32 oy;
    f32 l;
    f32 r;
    f32 t;
    f32 b;
    f32 s;

    zOfs = (-view->zMax * view->nearZ + view->zMin * view->farZ) / (view->farZ - view->nearZ);
    hw = view->nearZ * view->screenSize.x / view->screenDist;
    hh = view->nearZ * view->screenSize.y / view->screenDist;
    zScale = view->farZ * view->nearZ * (view->zMax - view->zMin) / (view->farZ - view->nearZ);
    ox = (view->centerX - 2048.0f) / (view->screenSize.x * view->aspectX);
    oy = (view->centerY - 2048.0f) / (view->screenSize.y * view->aspectY);

    Mtx_StoreIdentity(&view->view2screen);
    view->view2screen.m[0][0] = view->screenDist * view->unk258;
    view->view2screen.m[1][1] = view->screenDist * view->unk258;
    view->view2screen.m[2][2] = 0.0f;
    view->view2screen.m[3][2] = 1.0f;
    view->view2screen.m[2][3] = 1.0f;
    view->view2screen.m[3][3] = 0.0f;
    Mtx_StoreIdentity(&tmp);
    tmp.m[0][0] = view->aspectX;
    tmp.m[1][1] = view->aspectY;
    tmp.m[2][2] = zScale;
    tmp.m[3][0] = view->centerX;
    tmp.m[3][1] = view->centerY;
    tmp.m[3][2] = zOfs;
    Mtx_Mul(&view->view2screen, &tmp, &view->view2screen);

    s = view->nearZ / view->screenDist;
    l = (-256.0f - (view->centerX - 2048.0f)) / view->aspectX * s;
    r = (256.0f - (view->centerX - 2048.0f)) / view->aspectX * s;
    b = (-224.0f - (view->centerY - 2048.0f)) / view->aspectY * -s;
    t = (224.0f - (view->centerY - 2048.0f)) / view->aspectY * -s;
    s = 1.0f / (r - l);
    view->unk1C0.m[0][0] = 2.0f * view->nearZ * s;
    view->unk1C0.m[0][1] = 0.0f;
    view->unk1C0.m[0][2] = (r + l) * s;
    view->unk1C0.m[0][3] = 0.0f;
    s = 1.0f / (b - t);
    view->unk1C0.m[1][0] = 0.0f;
    view->unk1C0.m[1][1] = 2.0f * view->nearZ * s;
    view->unk1C0.m[1][2] = (b + t) * s;
    view->unk1C0.m[1][3] = 0.0f;
    s = 1.0f / (view->farZ - view->nearZ);
    view->unk1C0.m[2][0] = 0.0f;
    view->unk1C0.m[2][1] = 0.0f;
    view->unk1C0.m[2][2] = -view->nearZ * s;
    view->unk1C0.m[2][3] = -(view->farZ * view->nearZ) * s;
    view->unk1C0.m[3][0] = 0.0f;
    view->unk1C0.m[3][1] = 0.0f;
    view->unk1C0.m[3][2] = -1.0f;
    view->unk1C0.m[3][3] = 0.0f;

    Mtx_StoreIdentity(&view->view2clip);
    view->view2clip.m[0][0] = 2.0f * view->nearZ / (2.0f * hw) * view->unk258;
    view->view2clip.m[1][1] = 2.0f * view->nearZ / (2.0f * hh) * view->unk258;
    view->view2clip.m[2][2] = (view->farZ + view->nearZ) / (view->farZ - view->nearZ);
    view->view2clip.m[2][3] = 1.0f;
    view->view2clip.m[3][2] = view->farZ * view->nearZ * -2.0f / (view->farZ - view->nearZ);
    view->view2clip.m[3][3] = 0.0f;
    Mtx_StoreIdentity(&tmp);
    tmp.m[3][0] = ox;
    tmp.m[3][1] = oy;
    Mtx_Mul(&view->view2clip, &tmp, &view->view2clip);

    Mtx_StoreIdentity(&view->unk100);
    view->unk100.m[0][0] = view->screenDist * view->aspectX * hw / view->nearZ;
    view->unk100.m[1][1] = view->screenDist * view->aspectY * hh / view->nearZ;
    view->unk100.m[2][2] = (view->zMin - view->zMax) * 0.5f;
    view->unk100.m[3][0] = 2048.0f;
    view->unk100.m[3][1] = 2048.0f;
    view->unk100.m[3][2] = (view->zMax + view->zMin) * 0.5f;
    view->unk100.m[3][3] = 1.0f;
}

#ifdef PORT
extern f32 Port_WideFactor(void); /* widescreen on PC (port/src/plat_stub.c) */
#endif

/* Stores the projection parameters (the larger aspect factor becomes 1) and rebuilds the projection. */
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258) {
#ifdef PORT
    aspectY *= Port_WideFactor(); /* 1, or 4/3 for a 16:9 picture: the same height of view, more to the sides */
#endif
    Vec4_Copy(&view->screenSize, screenSize);
    view->screenDist = screenDist;
    view->centerX = centerX;
    view->centerY = centerY;
    view->zMin = zMin;
    view->zMax = zMax;
    view->nearZ = nearZ;
    view->farZ = farZ;
    view->unk258 = unk258;
    view->aspectX = aspectX;
    view->aspectY = aspectY;
    if (aspectX > 1.0f) {
        view->aspectX = 1.0f;
        view->aspectY = aspectY / aspectX;
    }
    if (view->aspectY > 1.0f) {
        f32 y = view->aspectY;
        f32 x = view->aspectX;
        view->aspectY = 1.0f;
        view->aspectX = x / y;
    }
    View_BuildProjection(view);
}

/* Combines the projections with the view matrix, records the camera position and makes the view current. */
void View_UpdateMatrices(View *view, Vec4 *pos) {
#ifdef PORT
    {
        /* PC build: the picture's shape can be changed while the game runs (the settings window), and a view's
           projection is only worked out when the view is set up, at the start of a fight or of a scene: changed in
           a fight, the picture was shown at the new shape with the old projection, stretched, until the next
           fight. The view is held to the shape of now: its two factors as View_SetProjection makes them of
           `aspect` (the larger becomes 1), and the projection again when they are not those. With the shape
           unchanged the factors are the same numbers and nothing is done. */
        f32 y = view->aspect * Port_WideFactor();
        f32 x = 1.0f;
        f32 dx, dy;
        if (view->aspect > 0.0f) {
            if (y > 1.0f) {
                x = 1.0f / y;
                y = 1.0f;
            }
            dx = view->aspectX - x;
            dy = view->aspectY - y;
            if (dx > 0.0005f || dx < -0.0005f || dy > 0.0005f || dy < -0.0005f) {
                view->aspectX = x;
                view->aspectY = y;
                View_BuildProjection(view);
            }
        }
    }
#endif
    Vu0Screen_SetMulMtx(&view->view2screen, &view->world2view2);
    Vu0Screen_StoreMtx(&view->world2screen);
    Vu0Clip_SetMulMtx(&view->view2clip, &view->world2view2);
    Vu0Clip_StoreMtx(&view->world2clip);
    Vec4_Copy(&view->pos, pos);
    gBtlCamView = view;
}

/* Builds the world-to-view matrix of a camera at pos with rotation rot into both destinations. */
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot) {
    Vec4 trans;
    Mtx44 m;

    trans.x = -pos->x;
    trans.y = -pos->y;
    trans.z = -pos->z;
    trans.w = 1.0f;
    rot->w = 1.0f;
    Vu0View_SetRotTrans(rot, &trans);
    Vu0View_StoreMtx(&m);
    Mtx_Copy(dst0, &m);
    Mtx_Copy(dst1, &m);
}

/* Loads the view's combined matrices for drawing, optionally sets its scissor, and makes it current. */
void View_Apply(View *view, s32 scissor) {
    Vu0Screen_LoadMtx(&view->world2screen);
    Vu0Clip_LoadMtx(&view->world2clip);
    if (scissor != 0) {
        View_ApplyScissor((ViewScissor *)view);
    }
    gBtlCamView = view;
}

/* Horizontal (XZ) distance from pos to the current view's camera. */
f32 View_GetDistXZ(Vec4 *pos) {
    Vec4 a;
    Vec4 b;

    Vec4_Set(&a, pos->x, 0.0f, pos->z, 1.0f);
    Vec4_Set(&b, gBtlCamView->pos.x, 0.0f, gBtlCamView->pos.z, 1.0f);
    return Vec3_DistSq(&a, &b);
}

/* Gives a view the projection and scissor of a screen layout (full, left half, right half). */
void View_InitLayout(View *view, s32 layout) {
    Vec4 size;
    s32 split;
    s32 left;

    view->aspect = 1.1666667f;
    switch (layout) {
        case VIEW_LAYOUT_FULL:
            split = 0;
            left = 0;
            break;
        case VIEW_LAYOUT_LEFT:
            split = 1;
            left = 1;
            break;
        case VIEW_LAYOUT_RIGHT:
            split = 1;
            left = 0;
            break;
        default:
            return;
    }
    if (split == 0) {
        Vec4_Set(&size, 2047.0f, 2047.0f, 0.1f, 16777215.0f);
        View_SetProjection(view, &size, 433.0f, 1.0f, view->aspect, 2048.0f, 2048.0f, 1.0f, 10877000.0f, 0.3f,
                           65536.0f, 1.0f);
        view->scissorX0 = 0;
        view->scissorX1 = 511;
        view->scissorY0 = 0;
        view->scissorY1 = 447;
    } else {
        size.x = 1919.0f;
        size.y = 2047.0f;
        size.z = 0.1f;
        size.w = 16777215.0f;
        if (left == 1) {
            View_SetProjection(view, &size, 433.0f, 1.0f, view->aspect, 1920.0f, 2048.0f, 1.0f, 10877000.0f, 0.3f,
                               65536.0f, 1.0f);
            view->scissorX0 = 0;
            view->scissorX1 = 254;
            view->scissorY0 = 0;
            view->scissorY1 = 447;
        } else {
            View_SetProjection(view, &size, 433.0f, 1.0f, view->aspect, 2176.0f, 2048.0f, 1.0f, 10877000.0f, 0.3f,
                               65536.0f, 1.0f);
            view->scissorX0 = 257;
            view->scissorX1 = 511;
            view->scissorY0 = 0;
            view->scissorY1 = 447;
        }
    }
}

/* Copies a layout template over a battle view and records whether it is a half-screen one. */
void BtlCam_SetViewLayout(BtlCamView *view, s32 layout) {
    if (layout != 0) {
        if (layout < 0) {
            return;
        }
        if (layout >= 3) {
            return;
        }
        view->split = 1;
    } else {
        view->split = 0;
    }
    view->view = *(layout + gBtlCam->layouts);
}

/* Builds the three layout templates and gives the two battle views their layout for the screen mode. */
void BtlCam_InitViews(void) {
    s32 i;

    View_InitLayout(&gBtlCam->layouts[0], VIEW_LAYOUT_FULL);
    View_InitLayout(&gBtlCam->layouts[1], VIEW_LAYOUT_LEFT);
    View_InitLayout(&gBtlCam->layouts[2], VIEW_LAYOUT_RIGHT);
    if (Battle_IsSplitScreen()) {
        for (i = 0; i < 2; i++) {
            gBtlCam->views[i].index = i;
            BtlCam_SetViewLayout(&gBtlCam->views[i], i == 0 ? VIEW_LAYOUT_LEFT : VIEW_LAYOUT_RIGHT);
        }
    } else {
        for (i = 0; i < 2; i++) {
            gBtlCam->views[i].index = i;
            BtlCam_SetViewLayout(&gBtlCam->views[i], VIEW_LAYOUT_FULL);
        }
    }
}

/* Turns a battle view's pose into its matrices and optionally loads them for drawing. */
void BtlCam_BuildView(BtlCamView *view, s32 apply) {
    Vec4 eye = view->pos;
#ifdef PORT
    /* The hangar's deck is flat. Collision recovery and knockdown cameras
       can place the eye inside its slab while looking back at the fighters. */
    {
        extern int Battle_GetStage(void), PortStages_ImportedArena(int);
        if (eye.y > -10.f && PortStages_ImportedArena(Battle_GetStage()) == 2)
            eye.y = -10.f;
    }
#endif
    View_SetTransform(&view->view.world2view, &view->view.world2view2, &eye, &view->rot);
    View_UpdateMatrices(&view->view, &eye);
    if (apply != 0) {
        View_Apply(&view->view, 1);
    }
}

/* Clears the camera block, rebuilds the views, selects view 0 and resets the demo camera. */
void BtlCam_Reset(void) {
    memset(gBtlCam, 0, sizeof(BtlCam));
    BtlCam_InitViews();
    gBtlCam->cur = &gBtlCam->views[0];
    DemoCam_Reset();
}

/* Allocates the camera block and the demo camera, and initialises the battle views. */
void BtlCam_Init(void) {
    gBtlCam = Heap_Alloc(sizeof(BtlCam), 0x20, 0, HEAP_ANY);
    DemoCam_Init();
    BtlCam_Reset();
}

/* Frees the camera block and the demo camera. */
void BtlCam_Term(void) {
    Heap_Free(gBtlCam);
    gBtlCam = NULL;
    DemoCam_Term();
}

#ifdef PORT
/* Four local players (btl_char_flag_opp.c, Port_QuadMode): the screen in quarters. The game has two views; the
   picture is made with them twice a frame: the update gives views 0 and 1 the top quarters (players 1 and 2), and
   the drawing (battle.c) draws those, then gives the two views the bottom quarters (players 3 and 4) with their
   objects' visibility, draws again, and puts the top ones back. A quarter is the whole screen's view at half its
   size (half the distance to the screen, centred in the quarter): each player sees as much as on a full screen. */
s32 gPortViewPass; /* 0: views 0 and 1 are the top quarters, 1: the bottom ones */
static View sPortQuad[5]; /* the four quarters, and (4) the whole bottom half: three players */
static s32 sPortQuadAspect = -1;

static View *Port_QuadLayout(s32 q) {
    s32 aspect = (s32)(Port_WideFactor() * 1000.0f);

    if (sPortQuadAspect != aspect) {
        s32 n;
        Vec4 size;

        sPortQuadAspect = aspect;
        for (n = 0; n < 5; n++) {
            View *v = &sPortQuad[n];
            memset(v, 0, sizeof(View));
            v->aspect = 1.1666667f;
            /* (4, the bottom half: as high as a quarter, as wide as the screen: the same picture, more of it to the
               sides; the stage's culling is made wide enough for it, stg_a.c) */
            Vec4_Set(&size, n == 4 ? 2047.0f : 1919.0f, 1935.0f, 0.1f, 16777215.0f);
            View_SetProjection(v, &size, 433.0f * 0.5f, 1.0f, v->aspect, n == 4 ? 2048.0f : (n & 1) ? 2176.0f : 1920.0f,
                               n < 2 ? 1936.0f : 2160.0f, 1.0f, 10877000.0f, 0.3f, 65536.0f, 1.0f);
            v->scissorX0 = n != 4 && (n & 1) ? 257 : 0;
            v->scissorX1 = n == 4 || (n & 1) ? 511 : 254;
            v->scissorY0 = n < 2 ? 0 : 226;
            v->scissorY1 = n < 2 ? 221 : 447;
        }
    }
    return &sPortQuad[q];
}

/* The layout of quarter q: its own, or the whole bottom half for player 3 of three. */
static s32 Port_QuadSlot(s32 q) {
    extern s32 Port_QuadThree(void);
    return q == 2 && Port_QuadThree() ? 4 : q;
}

/* How many views pass `pass` has: two, or one at the bottom with three players. */
s32 Port_QuadPassViews(s32 pass) {
    extern s32 Port_QuadThree(void);
    return pass == 1 && Port_QuadThree() ? 1 : 2;
}

/* Where a point of the world is in quarter q's picture (Port_ProjectPoint's units), through a view of its own made
   for the question (nothing is loaded for drawing: the HUD asks, between its own drawing). */
s32 Port_QuarterProject(s32 q, Vec4 *pos, s32 *x, s32 *y) {
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_Spectated(s32 p);
    extern s32 Port_FighterObjId(s32 i);
    extern s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y); /* (below) */
    static BtlCamView tmp;
    View *was = gBtlCamView;
    s32 r;

    tmp.view = *Port_QuadLayout(Port_QuadSlot(q & 3));
    BtlCharApi_GetCamPose(Port_FighterObjId(Port_Spectated(Port_QuarterFighter(q & 3))), &tmp.pos, &tmp.rot);
    BtlCam_BuildView(&tmp, 0);
    gBtlCamView = &tmp.view;
    r = Port_ProjectPoint(pos, x, y);
    gBtlCamView = was;
    return r;
}

/* Views 0 and 1 for pass `pass` (0 top, 1 bottom): their cameras. */
void Port_QuadCams(s32 pass) {
    s32 i;

    gPortViewPass = pass;
    for (i = 0; i < 2; i++) {
        BtlCam_SelectView(i);
        BtlCam_UpdateView(i);
    }
}

/* The same, and their objects' visibility (also while the fight is paused, when the game itself leaves it as it
   was: it would be the other pass's). */
void Port_QuadViews(s32 pass) {
    extern void BtlObj_UpdateVisibility(s32 view);
    extern void BtlObj_FinishVisibility(s32 split);
    u32 paused = Battle_GetWork()->flags & BATTLE_FLAG_PAUSE;
    s32 i, n = Port_QuadPassViews(pass);

    Port_QuadCams(pass);
    Battle_GetWork()->flags &= ~BATTLE_FLAG_PAUSE;
    for (i = 0; i < n; i++) {
        BtlCam_SelectView(i);
        BtlCam_ApplyView(0);
        BtlObj_UpdateVisibility(i);
    }
    BtlObj_FinishVisibility(n == 2);
    if (n == 1) {
        /* (one view: the objects' pass loads no view of its own then, BtlObjDraw_ApplyView) */
        BtlCam_SelectView(0);
        BtlCam_ApplyView(1);
    }
    Battle_GetWork()->flags |= paused;
}
#endif

#ifdef PORT
/* The object of the fighter whose camera each of the two views shows now (the views' own fighters, drawn last
   by btl_obj.c, BtlObj_BuildDrawList); -1: not set yet. */
static s32 sPortViewObj[2] = { -1, -1 };
s32 Port_ViewOwnObj(s32 view) {
    return (u32)view < 2 && sPortViewObj[view] >= 0 ? sPortViewObj[view] : view;
}
#endif

#ifdef PORT
/* Round 169: the modern camera (port/src/gs/cam_modern.c): the view's copy of the pose, dressed; the fight never reads
   it. A pose moved away is kept out of the stage, as the game traces its own (btl_char_cam_modes.c), eased. */
static void BtlCam_Modern(BtlCamView *view, s32 slot, s32 objId) {
    extern void *BtlChar_FindByObjId(s32 objId);
    extern s32 ChrCam_IsCutActive(void *chr), BtlChar_TestFlag(void *chr, u32 n);
    extern void Port_CamFighters(s32 objId, s32 *me, s32 *foe, s32 *hp, s32 *foeHp);
    extern int Port_CamModern(int view, int obj, int foe, int hp, int foeHp, int cut, int paused, const f32 *target, f32 *pos, f32 *rot);
    extern int Port_NetActive(void);
    extern s32 gPortResim, gStgColMode;
    static f32 held[8];
    static s32 clear[8];
    u8 *chr = BtlChar_FindByObjId(objId);
    s32 me, foe, hp, foeHp, cut, mode, i;
    Vec4 target, at;
    f32 pos[3], rot[3], f = 1.0f, len = 0.0f, got = 0.0f;

    if (chr == NULL || (u32)slot >= 8 || gPortResim) {
        return;
    }
    target = *(Vec4 *)(chr + 0x450); /* (ChrCam.target) */
    cut = ChrCam_IsCutActive(chr) || BtlChar_TestFlag(chr, 0xCC) || BtlChar_TestFlag(chr, 0xDC) || BtlChar_TestFlag(chr, 0xB8) ||
          BtlChar_TestFlag(chr, 0xCD);
    Port_CamFighters(objId, &me, &foe, &hp, &foeHp);
    pos[0] = view->pos.x; pos[1] = view->pos.y; pos[2] = view->pos.z;
    rot[0] = view->rot.x; rot[1] = view->rot.y; rot[2] = view->rot.z;
    if (!Port_CamModern(slot, objId, foe, hp, foeHp, cut, (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) != 0, &target.x, pos, rot)) {
        held[slot] = 1.0f;
        return;
    }
    view->pos.x = pos[0]; view->pos.y = pos[1]; view->pos.z = pos[2];
    view->rot.x = rot[0]; view->rot.y = rot[1]; view->rot.z = rot[2];
    mode = gStgColMode;
    gStgColMode = 0;
    i = BtlCam_TraceStage(&at, &view->pos, &target, NULL, NULL);
    gStgColMode = mode;
    if (i) {
        for (i = 0; i < 3; i++) {
            f32 a = pos[i] - (&target.x)[i], b = (&at.x)[i] - (&target.x)[i];
            len += a * a;
            got += b * b;
        }
        f = len > 0.0001f ? (__builtin_sqrtf(got) - 4.0f) / __builtin_sqrtf(len) : 0.0f;
        f = f < 0.0f ? 0.0f : f > 1.0f ? 1.0f : f;
    }
    if (f < held[slot]) {
        held[slot] += (f - held[slot]) * 0.5f;
        clear[slot] = 0;
    } else if (++clear[slot] >= 15) {
        held[slot] += (f - held[slot]) * 0.1f;
    }
    for (i = 0; i < 3; i++) {
        (&view->pos.x)[i] = (&target.x)[i] + held[slot] * (pos[i] - (&target.x)[i]);
    }
}
#endif

/* Per frame: copies one side's fighter camera pose and priority into the selected view and builds it. */
void BtlCam_UpdateView(s32 side) {
    BtlCamView *view = gBtlCam->cur;
    s32 objId = BattleSide_GetObjId(side);
#ifdef PORT
    {
        extern s32 Port_QuadMode(void);
        extern s32 Port_QuarterFighter(s32 q);
        extern s32 Port_Spectated(s32 p);
        extern s32 Port_FighterObjId(s32 i);
        if (Port_QuadMode() && (side == 0 || side == 1)) {
            s32 q = gPortViewPass * 2 + side;
            s32 f = Port_Spectated(Port_QuarterFighter(q));

            view->split = 1;
            view->view = *Port_QuadLayout(Port_QuadSlot(q));
            objId = Port_FighterObjId(f);
            sPortViewObj[side] = objId;
            BtlCharApi_GetCamPose(objId, &view->pos, &view->rot);
            view->priority = BtlCharApi_HasCamPriority(objId);
            BtlCam_Modern(view, 4 + q, objId);
            BtlCam_BuildView(view, 1);
            return;
        }
    }
#endif

#ifdef PORT
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);
     if(n==1||n==2)BtlCam_SetViewLayout(view,n==1?VIEW_LAYOUT_FULL:(side==0?VIEW_LAYOUT_LEFT:VIEW_LAYOUT_RIGHT));
     else if(Battle_IsSplitScreen())BtlCam_SetLayout(1,0);}
#else
    if (Battle_IsSplitScreen()) {BtlCam_SetLayout(1, 0);}
#endif
#ifdef PORT
    {
        /* The third-fighter experiment: a view shows its side's fighter, and the screen goes to the view whose
           camera asks for it (a technique's cut-in, where everyone else is hidden). The third fighter had no
           view to ask through: the screen stayed on a hidden player 1. Side 2's view is the third's while the
           third's camera asks and side 2's own does not. */
        extern s32 gPortExtraObjs; /* port/src/plat_stub.c: the extra fighters of the fight (objects 2 on) */
        s32 k;

        /* (with several extra fighters: the first of them that asks) */
        for (k = 2; side == 1 && k < 2 + gPortExtraObjs; k++) {
            if (BtlCharApi_HasCamPriority(k) > BtlCharApi_HasCamPriority(objId)) {
                objId = k;
                break;
            }
        }
    }
    {
        /* (spectating, btl_char_flag_opp.c: a player whose fighter is down sees the camera of the one it watches) */
        extern s32 Port_Spectated(s32 p);
        extern s32 Port_FighterObjId(s32 i); /* (an extra fighter's object; the two sides' are the setup's) */
        s32 w = Port_Spectated(side);
        {extern int Port_FusionViews(int);if(Port_FusionViews(-1)>0)w=Port_Spectated(Port_FusionViews(side));}
        if(((Port_TagTourActive()&&Port_TagTourViews()==2)||Port_CoopPlayerViews()==2)){extern s32 Port_QuarterFighter(s32 q);w=Port_Spectated(Port_QuarterFighter(side));}
        if (w != side) {
            objId = w >= 2 ? Port_FighterObjId(w) : BattleSide_GetObjId(w);
        }
    }
#endif
#ifdef PORT
    if (side == 0 || side == 1) {
        /* Story's borrowed Genkidama belongs to CPU Krilin, while the human
           still controls Gohan. Borrow the technique camera, never the pad. */
        extern int Port_StoryCameraActor(void);
        extern s32 Port_FighterObjId(s32);
        int actor=Port_StoryCameraActor();
        if(actor>=0&&side==0)objId=Port_FighterObjId(actor);
        sPortViewObj[side] = objId;
    }
#endif
    BtlCharApi_GetCamPose(objId, &view->pos, &view->rot);
    view->priority = BtlCharApi_HasCamPriority(objId);
#ifdef PORT
    {static s32 trace=-1,ticks[2];extern char*getenv(const char*);extern s32 Port_StoryActive(void);
     if(trace<0)trace=getenv("BT3_STORY_CAMERA_LOG")!=0;
     if(trace&&Port_StoryActive()&&(u32)side<2&&!(ticks[side]++%30)){
      extern void Port_Dbg3(const char*,s32,s32,s32,s32);
      Port_Dbg3("story view subject",side,objId,view->priority,(s32)view->pos.x);
      Port_Dbg3("story view position",side,(s32)view->pos.x,(s32)view->pos.y,(s32)view->pos.z);
     }}
    if (side == 0 || side == 1) { /* round 132: the fights nobody plays */
        extern s32 Port_SpectatorCamera(s32, void *, void *, s32 *);
        extern s32 Port_FighterObjId(s32);
        extern void Port_SpectatorCheck(void);
        s32 who = -1;
        s32 way = Port_SpectatorCamera(side, &view->pos, &view->rot, &who);

        if (way == 1) {
            view->priority = 0;
        } else if (way == 2 && Port_FighterObjId(who) >= 0) {
            objId = Port_FighterObjId(who);
            sPortViewObj[side] = objId;
            BtlCharApi_GetCamPose(objId, &view->pos, &view->rot);
            view->priority = BtlCharApi_HasCamPriority(objId);
        }
        if (way == 1) {
            BtlCam_BuildView(view, 1);
            if (side == 0) {
                Port_SpectatorCheck();
            }
            return;
        }
        BtlCam_Modern(view, side, objId);
    }
#endif
    BtlCam_BuildView(view, 1);
}

/* Segment test from `to` towards `from` against the stage collision: where a camera may stand. */
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj) {
    Vec4 a;
    Vec4 b;
    struct {
        Vec4 a;
        Vec4 b;
        f32 radius;
    } seg;
    Vec4 hitPos;
    u8 unk[0x40];
    f32 t;
    s32 objA;
    s32 objB;
    s32 obj;
    s32 ret;
    f32 f;

    Vec4_Copy(out, from);
    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        if (frac != NULL) {
            *frac = 1.0f;
        }
        return 0;
    }
    Vec4_Copy(&a, to);
    Vec4_Copy(&b, from);
    objA = BtlStage_FindZoneNear(-1, &a);
    objB = BtlStage_FindZoneNear(-1, &b);
    Vec4_Copy(&seg.a, &a);
    Vec4_Copy(&seg.b, &b);
    seg.radius = 2.0f;
    /* The three outcomes are written out separately; a shared `hit:` label allocates registers differently. */
    if (objA != objB) {
        obj = objA;
        if (StgCol_TraceSphere(obj, &seg, &hitPos, &t, unk) != 0) {
            Vec4_Copy(out, &hitPos);
            ret = 1;
            f = t;
        } else {
            obj = objB;
            if (StgCol_TraceSphere(obj, &seg, &hitPos, &t, unk) != 0) {
                Vec4_Copy(out, &hitPos);
                ret = 1;
                f = t;
            } else {
                ret = 0;
                f = 1.0f;
            }
        }
    } else {
        obj = objA;
        if (StgCol_TraceSphere(obj, &seg, &hitPos, &t, unk) != 0) {
            Vec4_Copy(out, &hitPos);
            ret = 1;
            f = t;
        } else {
            f = 1.0f;
            ret = 0;
        }
    }
    if (frac != NULL) {
        *frac = f;
    }
    if (hitObj != NULL) {
        *hitObj = obj;
    }
    return ret;
}

/* Which view to show full screen when neither camera asks for it. */
s32 BtlCam_GetDefaultView(void) {
    if (Battle_GetMode() == 8) {
        if (BattleSide_GetControl(0) != 0) {
            return BattleSide_GetControl(1) == 0 ? 1 : D_002FF280[0];
        }
        return 0;
    }
    if (BattleReplay_IsActive() != 0) {
        return BtlCharApi_GetMgrUnk134();
    }
    return 0;
}

/* Split-screen only: switches the selected view between its half (1) and the full screen (0), rebuilding it. */
void BtlCam_SetLayout(s32 split, s32 apply) {
    if (Battle_IsSplitScreen()) {
        BtlCamView *view = gBtlCam->cur;

        if (split != view->split) {
            if (split == 1) {
                BtlCam_SetViewLayout(view, view->index == 0 ? VIEW_LAYOUT_LEFT : VIEW_LAYOUT_RIGHT);
            } else {
                BtlCam_SetViewLayout(view, VIEW_LAYOUT_FULL);
            }
            BtlCam_BuildView(gBtlCam->cur, apply);
        }
    }
}

/* The view whose camera has the higher priority; on a tie the default view if the priority is > 0, else -1. */
s32 BtlCam_GetPriorityView(void) {
    s32 best = -1;
    s32 bestPri = -9999;
    s32 count = 0;
    s32 i;

    for (i = 0; i < 2; i++) {
        s32 pri = gBtlCam->views[i].priority;

        if (bestPri < pri) {
            bestPri = pri;
            best = i;
            count = 1;
        } else if (pri == bestPri) {
            count++;
        }
    }
    if (count >= 2) {
        if (bestPri > 0) {
            return BtlCam_GetDefaultView();
        }
        return -1;
    }
    return best;
}

/* Makes one of the two battle views the selected and current one. */
void BtlCam_SelectView(s32 idx) {
    gBtlCam->cur = &gBtlCam->views[idx];
    gBtlCamView = &gBtlCam->cur->view;
}

/* Loads the selected view's matrices (and scissor) for drawing. */
void BtlCam_ApplyView(s32 scissor) {
#ifdef PORT
    /* Impact insert is a draw-only view: native movie camera keeps advancing
       and resumes automatically; no fixed-camera stop or animation mutation. */
    {extern int Port_StoryPiercingCamera(void*,void*);static View impact;Vec4 eye,rot;
     extern int Port_FinishView(Vec4*,Vec4*);if(gDemoCam&&(Port_FinishView(&eye,&rot)||Port_StoryPiercingCamera(&eye,&rot))){impact=gDemoCam->view;View_SetTransform(&impact.world2view,&impact.world2view2,&eye,&rot);View_UpdateMatrices(&impact,&eye);gDemoCam->view=impact;View_Apply(&gDemoCam->view,scissor);gBtlCamView=&gDemoCam->view;return;}}
#endif
#ifdef PORT
    /* Battle_Draw reapplies each player view after UpdateOverride. The Story
       director must own this actual draw boundary as well. */
    {extern int Port_StoryApplyFixedCamera(void);if(Port_StoryApplyFixedCamera()){DemoCam_Update();gBtlCamView=&gDemoCam->view;return;}}
#endif
    View_Apply(&gBtlCam->cur->view, scissor);
}

#ifdef PORT
extern int Port_NetView(void); /* port/src/gs/net.c: the local player's view (0 or 1), or -1 */

/* Where a point of the world is on the screen of the current view, in the GS units the picture is drawn in (1/16
   pixel, with the frame's offset); 0 when it is behind the camera. (The player's target choice and its marker,
   btl_char_flag_opp.c / hud_b.c.) */
extern s32 Mtx_ProjectPoint(s32 *out, Mtx44 *m, Vec4 *pos);
s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y) {
    s32 scr[4] __attribute__((aligned(16)));

    if (gBtlCamView == NULL) {
        return 0;
    }
    Mtx_ProjectPoint(scr, &gBtlCamView->world2screen, pos);
    *x = scr[0];
    *y = scr[1];
    return scr[3] > 0;
}
#endif
/* Decides whether one full-screen view replaces the per-player views this frame; returns 1 if so. */
s32 BtlCam_UpdateOverride(void) {
    s32 ret = 0;
    s32 idx;

    if (!Battle_IsSplitScreen() || BattleReplay_IsActive() != 0) {
        idx = BtlCam_GetPriorityView();
        if (idx < 0) {
            idx = BtlCam_GetDefaultView();
        }
        BtlCam_SelectView(idx);
        ret = 1;
        BtlCam_ApplyView(1);
        BtlCam_SetLayout(0, 1);
    } else {
        idx = BtlCam_GetPriorityView();
#ifdef PORT
        {
            /* (four quarters: a fighter's camera asking for the screen keeps to its own quarter) */
            extern s32 Port_QuadMode(void);
            if (Port_QuadMode()) {
                idx = -1;
            }
        }
        /* Online play: both machines run the two-player game with its two cameras, and each shows only its own
           player's view, full screen. That is this function's own case of "one view has priority", with the
           local player's view taking the place when the game itself gives none priority. */
        if (idx < 0) {
            idx = Port_NetView();
        }
#endif
        if (idx >= 0) {
            BtlCam_SelectView(idx);
            ret = 1;
            BtlCam_SetLayout(0, 1);
        }
    }
#ifdef PORT
    /* Reassert the Story director after fighter/effect camera updates, immediately
       before choosing the view actually submitted to the renderer. */
    {extern int Port_StoryApplyFixedCamera(void);Port_StoryApplyFixedCamera();}
#endif
    if (DemoCam_IsActive() != 0) {
        DemoCam_Update();
        ret = 1;
    }
    return ret;
}

/* Clears the debug camera's own view and gives it the full-screen layout. */
void DbgCam_Init(void) {
    memset(&gDbgCamView, 0, sizeof(View));
    View_InitLayout(&gDbgCamView, VIEW_LAYOUT_FULL);
}

/* Free-fly camera: the pad's sticks pan (L1 held) or turn and dolly the pose, then the view is built and applied. */
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed) {
    Mtx44 axes;
    Vec4 move;
    Vec4 tmp;
    Pad *p = &gPad[pad];
    f32 x = 0.0f;
    f32 y = 0.0f;
    f32 z = 0.0f;
    s32 pan;

    if (view == NULL) {
        view = &gDbgCamView;
    }
    pan = 0;
    if (p->gameHeld & PADG_L1) {
        pan = 1;
    }
    if (p->gameLeft[0] > 0.1f || p->gameLeft[0] < -0.1f) {
        x = p->gameLeft[0] * 0.5f + x;
    }
    if (p->gameLeft[1] > 0.1f || p->gameLeft[1] < -0.1f) {
        y += p->gameLeft[1] * 0.5f;
    }
    if (p->gameRight[1] > 0.1f || p->gameRight[1] < -0.1f) {
        z += p->gameRight[1] * 0.5f;
    }
    if (gDbgCamLocked != 0) {
        x = 0.0f;
        pan = 0;
        y = 0.0f;
        z = 0.0f;
    }
    memset(&move, 0, sizeof(Vec4));
    memset(&tmp, 0, sizeof(Vec4));
    Mtx_InverseRT(&axes, &view->world2view2);
    if (pan) {
        Vec4_Scale(&tmp, (Vec4 *)axes.m[0], x * speed);
        Vec4_Add(&move, &move, &tmp);
        Vec4_Scale(&tmp, (Vec4 *)axes.m[1], y * speed);
        Vec4_Add(&move, &move, &tmp);
    }
    Vec4_Scale(&tmp, (Vec4 *)axes.m[2], -z * speed);
    Vec4_Add(&move, &move, &tmp);
    Vec4_Add(pos, pos, &move);
    if (!pan) {
        rot->x -= y * 0.04f;
        rot->y += x * 0.04f;
        if (rot->x < -1.57f) {
            rot->x = -1.57f;
        }
        if (rot->x > 1.57f) {
            rot->x = 1.57f;
        }
        if (rot->y < -3.14159265f) {
            rot->y += 6.2831853f;
        }
        if (rot->y > 3.14159265f) {
            rot->y -= 6.2831853f;
        }
    }
    View_SetTransform(&view->world2view, &view->world2view2, pos, rot);
    View_UpdateMatrices(view, pos);
    View_Apply(view, 1);
}

/* Non-zero makes DbgCam_Update ignore the pad. */
void DbgCam_SetLocked(s32 locked) {
    gDbgCamLocked = locked;
}

/* Registers a shake request in the first slot it dominates, unless a slot already dominates it. */
void CamShake_Add(CamShake *shake, f32 strength, f32 time) {
    s32 i;

    for (i = 0; i < 4; i++) {
        if (shake->time[i] <= time && shake->strength[i] <= strength) {
            shake->time[i] = time;
            shake->strength[i] = strength;
            return;
        }
        if (time <= shake->time[i] && strength <= shake->strength[i]) {
            break;
        }
    }
}

/* Counts every shake slot down by one frame (1/30 s) and clears the expired ones. */
void CamShake_Tick(CamShake *shake) {
    s32 i;

    for (i = 0; i < 4; i++) {
        shake->time[i] -= 0.033333333f;
        if (shake->time[i] < 0.0f) {
            shake->time[i] = 0.0f;
            shake->strength[i] = 0.0f;
        }
    }
}

/* Produces this frame's random position and rotation offsets from the strongest shake slot. */
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs) {
    f32 strength = 0.0f;
    f32 time = 0.0f;
    f32 amp;
    s32 i;

    for (i = 0; i < 4; i++) {
        if (strength < shake->strength[i]) {
            time = shake->time[i];
            strength = shake->strength[i];
        }
    }
    Vec4_SetZeroW1(posOfs);
    Vec4_SetZero(rotOfs);
    if (strength > 0.0f) {
        amp = time * 0.05f * strength;
        if (amp > 0.1f) {
            amp = 0.1f;
        }
        rotOfs->x = ((rand() & 0xFF) - 0x7F) * 0.0078125f * amp;
        rotOfs->y = ((rand() & 0xFF) - 0x7F) * 0.0078125f * amp;
        posOfs->x = ((rand() & 0xFF) - 0x7F) * 0.5f * amp;
        posOfs->y = ((rand() & 0xFF) - 0x7F) * 0.5f * amp;
        posOfs->z = ((rand() & 0xFF) - 0x7F) * 0.5f * amp;
    }
}

/* Time left of the strongest shake slot (0 when none is active). */
f32 CamShake_GetTime(CamShake *shake) {
    f32 time = 0.0f;
    f32 strength = 0.0f;
    s32 i;

    for (i = 0; i < 4; i++) {
        if (strength < shake->strength[i]) {
            time = shake->time[i];
            strength = shake->strength[i];
        }
    }
    return time;
}

#ifdef PORT
/* HUD projection only: never applies a camera or changes the render pass's selected view. */
/* Copies of the cameras actually submitted for this frame. Reuse them for every
   actor/ring point instead of rebuilding a quarter camera for each projection. */
static Mtx44 sModHudMatrices[4];
static s32 sModHudCameraCount, sModHudCameraMask;
void Port_ModHudResetViews(void){sModHudCameraCount=sModHudCameraMask=0;}
void Port_ModHudCaptureView(s32 q,s32 count){
 if(q<0||q>=4||count<1||count>4||!gBtlCamView)return;
 if(q==0){sModHudCameraMask=0;sModHudCameraCount=count;}
 sModHudMatrices[q]=gBtlCamView->world2screen;sModHudCameraMask|=1<<q;
}
static View *Port_ModHudDemoView(void){
 /* Do not call DemoCam_IsActive here: its stop path mutates camera state. */
 if(gDemoCam&&(gDemoCam->fixed||(gDemoCam->anim&&(gDemoCam->flags&DEMO_CAM_PLAYING)&&!(gDemoCam->flags&DEMO_CAM_STOP))))return &gDemoCam->view;
 return NULL;
}
s32 Port_ModHudViewCount(void){
 extern s32 Port_QuadMode(void),Port_HudPartCount(void);
 if(sModHudCameraCount>0&&sModHudCameraMask==((1<<sModHudCameraCount)-1))return sModHudCameraCount;
 if(Port_ModHudDemoView())return 1;
 if(Port_QuadMode())return Port_HudPartCount();
 return Battle_IsSplitScreen()&&BtlCam_GetPriorityView()<0?2:1;
}
s32 Port_ModHudProject(s32 q,Vec4 *pos,s32 *x,s32 *y){
 extern s32 Port_QuadMode(void);s32 scr[4] __attribute__((aligned(16)));s32 idx;View *demo=Port_ModHudDemoView();
 if(!gBtlCam||q<0||q>=Port_ModHudViewCount())return 0;
 if(sModHudCameraMask&(1<<q)){
  Mtx_ProjectPoint(scr,&sModHudMatrices[q],pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(demo){
  Mtx_ProjectPoint(scr,&demo->world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(Port_QuadMode()){
  if(!Port_QuarterProject(q,pos,x,y))return 0;
 }else{
  idx=Port_ModHudViewCount()==1?BtlCam_GetPriorityView():q;if(idx<0)idx=BtlCam_GetDefaultView();if(idx<0||idx>1)idx=0;
  Mtx_ProjectPoint(scr,&gBtlCam->views[idx].view.world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }
 *x=(*x-0x7000)/16;*y=(*y-0x7200)/16;return 1;
}

/* The same projection in 1/16 of a HUD unit (the defuse cinematic's crack is drawn from points a few units apart:
   whole units made its zigzag jitter). */
s32 Port_ModHudProjectFine(s32 q,Vec4 *pos,s32 *x,s32 *y){
 extern s32 Port_QuadMode(void);s32 scr[4] __attribute__((aligned(16)));s32 idx;View *demo=Port_ModHudDemoView();
 if(!gBtlCam||q<0||q>=Port_ModHudViewCount())return 0;
 if(sModHudCameraMask&(1<<q)){
  Mtx_ProjectPoint(scr,&sModHudMatrices[q],pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(demo){
  Mtx_ProjectPoint(scr,&demo->world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(Port_QuadMode()){
  if(!Port_QuarterProject(q,pos,x,y))return 0;
 }else{
  idx=Port_ModHudViewCount()==1?BtlCam_GetPriorityView():q;if(idx<0)idx=BtlCam_GetDefaultView();if(idx<0||idx>1)idx=0;
  Mtx_ProjectPoint(scr,&gBtlCam->views[idx].view.world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }
 *x-=0x7000;*y-=0x7200;return 1;
}
#endif

#ifdef PORT
/* Round 198 (Pyrosea98, nightly of 31-12-2026): a wall between the fighter and the camera never hides him. */
/* Correct only the rendered position. Preserve the native chase eye for the next tick. */
void CameraClearWall(Vec4 *eye,Vec4 *target,Vec4 *rot,int actor){
    extern int Port_NetActive(void),BtlSeq_GetState(void);
    extern float CameraWallFraction(Vec4*,Vec4*);
    extern char *getenv(const char*);
    extern void Port_Dbg3(const char*,int,int,int,int);
    extern int Port_Setting(const char*,int);
    extern float Port_sqrtf(float),Port_atan2f(float,float),Port_sinf(float),Port_cosf(float);
    int phase=BtlSeq_GetState();
    if(!Port_Setting("camera_clear_walls",1))return;
    if((Battle_GetWork()->flags&0x2000)||(phase!=3 && phase!=4)||Port_NetActive()||BattleReplay_IsActive())return;
    extern float CameraRimLift(Vec4*,Vec4*);
    float lift=CameraRimLift(eye,target);
    if(lift>.01f){
        Vec4 trial=*eye,clear;
        trial.y-=lift;
        BtlCam_TraceStage(&clear,&trial,target,0,0);
        float dx=target->x-clear.x,dz=target->z-clear.z;
        float span=Port_sqrtf(dx*dx+dz*dz);
        if(clear.y<eye->y && span>1.f && CameraWallFraction(target,&clear)>=1.f){
            *eye=clear;
            rot->x=Port_atan2f(eye->y-target->y,span);
            rot->y=Port_atan2f(dx,dz);
            if(getenv("BT3_HEAPCHK"))Port_Dbg3("rim camera actor lift100",actor,(int)(100*lift),0,0);
            return;
        }
    }
    if(phase!=3)return; /* KO hold: only lift out of dynamic terrain. */
    float f=CameraWallFraction(target,eye);
    if(!(f<1.f))return;
    float x=eye->x-target->x,y=eye->y-target->y,z=eye->z-target->z;
    float len=Port_sqrtf(x*x+y*y+z*z);
    if(!(len>1.f))return;
    float k=f-2.f/len;
    if(k<0.f)k=0.f;
    Vec4 best=*target;
    best.x+=k*x;best.y+=k*y;best.z+=k*z;
    float distance=k*len;
    int choice=0;
    /* Tight corners need room for the fighter. Prefer a small turn, test both
       shoulders and keep the normal swept sphere test for floor and props. */
    for(int i=1;i<=4 && distance<len*.62f;i++){
        float angle=(i<=2?.94f:1.75f)*(i&1?1.f:-1.f);
        float sn=Port_sinf(angle),cs=Port_cosf(angle);
        Vec4 trial=*eye,hit;
        trial.x=target->x+x*cs-z*sn;trial.z=target->z+z*cs+x*sn;
        BtlCam_TraceStage(&hit,&trial,target,0,0);
        float dx=hit.x-target->x,dy=hit.y-target->y,dz=hit.z-target->z;
        float room=Port_sqrtf(dx*dx+dy*dy+dz*dz);
        if(room>distance+1.f && room<=len+.1f && CameraWallFraction(target,&hit)>=1.f){
            best=hit;distance=room;choice=i;
        }
    }
    if(distance<.1f)return;
    *eye=best;
    x=target->x-eye->x;z=target->z-eye->z;
    rot->y=Port_atan2f(x,z);
    rot->x=Port_atan2f(eye->y-target->y,Port_sqrtf(x*x+z*z));
    if(getenv("BT3_HEAPCHK"))Port_Dbg3("wall camera actor fraction1000 angle distance",actor,(int)(1000*f),choice,(int)distance);
}
#endif
