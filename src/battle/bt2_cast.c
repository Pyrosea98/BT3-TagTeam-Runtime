/*
 * The characters of a BT2 scene who do not fight in it (Ultimate Budokai Tenkaichi; not part of the decompilation).
 *
 * A battle of this game has one fighter per side. Everybody else in a scene is a plain battle object with a fighter's
 * model, moved by the scene's own animations; bt2_story.c makes them when the scene begins and removes them after it.
 */
#ifdef PORT
#include "common.h"
#include "battle/bobj_a.h"

#define CHARA_MODEL(chara, costume, damaged) (0x590 + (chara) * 10 + (costume) + ((damaged) ? 4 : 0))
#define OBJ_TYPE_EXTRA 2

extern s32 BtlRes_Request(s32 fixed, s32 model, s32 anim0, s32 anim1);
extern void BtlRes_Free(s32 number);
extern void *BtlRes_GetSlot(s32 number);
extern s32 BtlObj_Create(s32 type, void *res, s32 active);
extern s32 BtlObj_Destroy(s32 id);
extern BobjObj *BtlObj_Get(s32 id);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern s32 EftAura_Command(s32 objId, s32 cmd);
extern void EftBolt_Kill(s32 objId);
extern s32 File_UpdateRequests(void);
extern void ADXM_ExecMain(void);

/* Loads the model file and makes the object, hidden. Returns 0 when there is no room. */
s32 Bt2Cast_CreateFile(s32 file, s32 *obj, s32 *res) {
    s32 i;
    *obj = -1;
    *res = BtlRes_Request(0, file, -1, -1);
    if (*res < 0) { return 0; }
    for (i = 0; i < 2000000 && !File_UpdateRequests(); i++) { ADXM_ExecMain(); }
    *obj = BtlObj_Create(OBJ_TYPE_EXTRA, BtlRes_GetSlot(*res), 0);
    if (*obj < 0) {
        BtlRes_Free(*res);
        *res = -1;
        return 0;
    }
    return 1;
}

s32 Bt2Cast_Create(s32 chara, s32 costume, s32 damaged, s32 *obj, s32 *res) {
#ifdef PORT
    /* (four fighters of BT2 have another number in the Mega Roster: their bodies are files of the mod) */
    extern int Port_Beta8ResolveFile(int chara, int costume, int damaged, int kind, int stock_id);
    return Bt2Cast_CreateFile(Port_Beta8ResolveFile(chara, costume, damaged != 0, 0, CHARA_MODEL(chara, costume, damaged)), obj, res);
#else
    return Bt2Cast_CreateFile(CHARA_MODEL(chara, costume, damaged), obj, res);
#endif
}

void Bt2Cast_Remove(s32 *obj, s32 *res) {
    if (*obj >= 0) { EftAura_Command(*obj, 7); }
    if (*obj >= 0) { EftBolt_Kill(*obj); }
    if (*obj >= 0) { BtlObj_Destroy(*obj); }
    if (*res >= 0) { BtlRes_Free(*res); }
    *obj = *res = -1;
}

void Bt2Cast_Show(s32 id, s32 on) {
    s32 *obj = (s32 *)BtlObj_Get(id);
    if (obj != NULL) { obj[2] = on; } /* BtlObj.active */
    if (obj != NULL && on && obj[0] == OBJ_TYPE_EXTRA) { ((BobjObj *)obj)->flags |= 2; } /* a new animation begins with everybody there */
}

s32 Bt2Cast_Shown(s32 id) {
    s32 *obj = (s32 *)BtlObj_Get(id);
    return obj != NULL && obj[2] != 0;
}

void Bt2Cast_Place(s32 id, Vec4 *pos, Vec4 *rot) {
    BobjObj *obj = BtlObj_Get(id);
    if (obj == NULL) { return; }
    Vec4_Copy(&obj->xf.pos, pos);
    Vec4_Copy(&obj->xf.rot, rot);
    BtlObjXf_Update(obj);
}

/* Plays an animation where it lies: it must stay in memory. */
void Bt2Cast_Play(s32 id, void *data, s32 loop) {
    BobjObj *obj = BtlObj_Get(id);
    BobjAnimPlayer *ap;
    if (obj == NULL) { return; }
    ap = &obj->anim;
    ap->layer[0].data = data;
    ap->layer[0].id = 0;
    ap->layer[0].length = ap->layer[0].data->length;
    memset(ap->layer[0].cursor, 0, sizeof(ap->layer[0].cursor));
    ap->frame = ap->prevFrame = 0.0f;
    ap->manual = 0;
    ap->mode = loop ? BOBJ_PLAY_LOOP : BOBJ_PLAY_ONCE;
}

/* The number of the animation being played, set by who starts it, and its frame */
f32 Bt2Cast_Frame(s32 id) {
    BobjObj *obj = BtlObj_Get(id);
    return obj != NULL && obj->anim.layer[0].data != NULL ? obj->anim.frame : -1.0f;
}

/* An event hides somebody for a while by a mark in the animation, which has to run on: BtlObj.active would stop it. */
void Bt2Cast_Hide(s32 id, s32 on) {
    BobjObj *obj = BtlObj_Get(id);
    if (obj == NULL) { return; }
    if (on) { obj->flags &= ~2; } else { obj->flags |= 2; }
    ((s32 *)obj)[2] = 1;
}

/* What the animation says by now: 1 = the character is there, 0 = not, -1 = nothing yet. */
s32 Bt2Cast_Present(s32 id) {
    BobjObj *obj = BtlObj_Get(id);
    BobjAnim *anim;
    s32 i, present = -1;
    if (obj == NULL || (anim = obj->anim.layer[0].data) == NULL) { return -1; }
    for (i = 0; i < anim->eventCount; i++) {
        if ((f32)anim->event[i].frame > obj->anim.frame) { continue; }
        if (anim->event[i].attrLo & 0x2000000) { present = 0; }
        if (anim->event[i].attrLo & 0x4000000) { present = 1; }
    }
    return present;
}

/* How a joint has moved since the last frame, in the world; and the way the character faces. */
extern void BtlObj_GetNodeVelocity(BobjObj *obj, s32 node, Vec4 *out);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
void Bt2Cast_NodeVelocity(s32 id, s32 node, Vec4 *out) {
    BobjObj *obj = BtlObj_Get(id);
    BtlObj_GetNodeVelocity(obj, node, out);
    out->w = 0.0f;
    Mtx_MulVec4(out, &obj->xf.mtx, out);
}
void Bt2Cast_Facing(s32 id, Vec4 *out) {
    BobjObj *obj = BtlObj_Get(id);
    out->x = Mathf_Sin(obj->xf.rot.y);
    out->y = 0.0f;
    out->z = Mathf_Cos(obj->xf.rot.y);
    out->w = 0.0f;
}

/* The shadow on the ground, and the halo of the dead (a part of the models of those who have one). */
#define FLAG_SHADOW 0x10000000
#define PART_HALO 4
extern void BtlObj_SetPartVisible(BobjObj *obj, u32 part, s32 on);
void Bt2Cast_Shadow(s32 id, s32 on) {
    BobjObj *obj = BtlObj_Get(id);
    if (obj == NULL) { return; }
    if (on) { obj->flags |= FLAG_SHADOW; } else { obj->flags &= ~FLAG_SHADOW; }
}
void Bt2Cast_Halo(s32 id) {
    BobjObj *obj = BtlObj_Get(id);
    if (obj != NULL) { BtlObj_SetPartVisible(obj, PART_HALO, 1); }
}

/* A character's other model takes over: the same place, animation, moment of it, and shown or not. */
void Bt2Cast_Follow(s32 id, s32 other) {
    BobjObj *obj = BtlObj_Get(id), *from = BtlObj_Get(other);
    if (obj == NULL || from == NULL) { return; }
    Bt2Cast_Place(id, &from->xf.pos, &from->xf.rot);
    if (from->anim.layer[0].data != NULL) {
        Bt2Cast_Play(id, from->anim.layer[0].data, from->anim.mode == BOBJ_PLAY_LOOP);
        obj->anim.frame = obj->anim.prevFrame = from->anim.frame;
        obj->anim.mode = from->anim.mode;
    }
    Bt2Cast_Show(id, Bt2Cast_Shown(other));
}

s32 Bt2Cast_IsPlaying(s32 id) {
    BobjObj *obj = BtlObj_Get(id);
    return obj != NULL && obj->anim.mode == BOBJ_PLAY_ONCE;
}
#endif
