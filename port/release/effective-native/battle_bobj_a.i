# 1 "/src/src/battle/bobj_a.c"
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
# 1 "/src/src/battle/bobj_a.c" 2

# 1 "port/include/port_body_contacts.h" 1




extern unsigned int gPortBodyTouch[32];
static inline int Port_BodyObjectValid(int id){return (unsigned)id<32;}
static inline unsigned int Port_BodyObjectBit(int id){return Port_BodyObjectValid(id)?1u<<(unsigned)id:0u;}
# 3 "/src/src/battle/bobj_a.c" 2
# 18 "/src/src/battle/bobj_a.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 19 "/src/src/battle/bobj_a.c" 2
# 1 "include/battle/bobj_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/bobj_a.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/bobj_a.h" 2
# 58 "include/battle/bobj_a.h"
typedef struct BobjPackedQuat {
               u32 lo;
               u32 hi;
} BobjPackedQuat;


typedef struct BobjKey {
               f32 x;
               f32 y;
               f32 z;
               u32 frame;
               BobjPackedQuat rot;
} BobjKey;

typedef struct BobjTrack {
               u16 flags;
               u16 count;
               union {
        BobjPackedQuat rot[1];
        BobjKey key[1];
    } u;
} BobjTrack;

typedef struct BobjAnimEvent {
               u32 attrLo;
               u32 attrHi;
               u16 frame;
               u16 shape;
               u32 arg;
} BobjAnimEvent;

typedef struct BobjAnim {
               u8 unk00;
               u8 eventCount;
               u16 length;
               u16 unk04;
               u16 track[71];
               BobjAnimEvent event[1];
} BobjAnim;


typedef struct BobjAnimShape {
               f32 x;
               f32 y;
               f32 z;
               f32 unk0C;
               f32 r0;
               f32 r1;
               f32 r2;
} BobjAnimShape;



typedef struct BobjBone {
               s32 next;
               u16 pop;
               u16 last;
               u16 unk08;
               u16 id;
               s32 unk0C;
               Vec4 origin;
               Vec4 unk20;
               Vec4 rest;
} BobjBone;


typedef struct BobjPart {
               s32 unk00;
               u32 flags;
               u32 id;
               s32 unk0C;
               Mtx44 mtx;
               Mtx44 parent;
               Vec4 pos;
               Quat rot;
               Vec4 fromPos;
               Quat fromRot;
} BobjPart;


typedef struct BobjAnimLayer {
               BobjAnim * __ptr32 __uptr data;
               f32 length;
               u16 id;
               u16 cursor[71];
} BobjAnimLayer;


typedef struct BobjAnimPlayer {
                BobjAnimLayer layer[2];
                s32 manual;
                u32 mode;
                f32 frame;
                f32 prevFrame;
                f32 step;
                f32 blend;
                f32 blendStep;
                f32 mix;
} BobjAnimPlayer;


typedef struct BobjHit {
               f32 x;
               f32 y;
               f32 z;
               u32 nodeMask;
               f32 r0;
               f32 r1;
               f32 r2;
               s8 hitCount;
               s8 hitIndex;
               s8 eventCount;
               s8 unk1F;
               s32 sphere;
               s32 node;
               f32 scale;
               s32 unk2C;
               u64 event[8];
               u32 eventArg[8];
} BobjHit;


typedef struct BobjLook {
               Quat node2;
               Quat node2E;
               Quat node2F;
               f32 weight2E;
               f32 weight2F;
} BobjLook;


typedef struct BobjSphere {
               Vec4 center;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} BobjSphere;


typedef struct BobjObb {
                Vec4 center;
                Vec4 unk10;
                Vec4 axis[3];
                Mtx44 mtx;
                Vec4 local[8];
                Vec4 world[8];
} BobjObb;


typedef struct BobjAabb {
               f32 min[3];
               f32 max[3];
} BobjAabb;


typedef struct BobjBodyPart {
                u32 flags;
                s32 node;
                BobjBone * __ptr32 __uptr bone;
                BobjPart * __ptr32 __uptr part;
                Vec4 offset;
                Vec4 center;
                u8 unk30[0x10];
                BobjObb box;
} BobjBodyPart;


typedef struct BobjBodyData {
               s32 unk00;
               f32 unk04;
               u8 unk08[8];
               BobjBodyPart part[1];
} BobjBodyData;


typedef struct BobjBody {
               BobjBodyPart * __ptr32 __uptr parts;
               u8 unk04[0xC];
               BobjSphere sphere[2];
               BobjSphere * __ptr32 __uptr cur;
               BobjSphere * __ptr32 __uptr prev;
               s32 index;
               u8 unk5C[0x14];
               BobjAabb box;
               BobjAabb centerBox;
               f32 unkA0;
               f32 size[4];
               f32 radius;
               f32 unkB8;
               s32 reset;
} BobjBody;


typedef struct BobjFlash {
               Vec4 color;
               f32 time;
               f32 fade;
               u8 unk18[8];
} BobjFlash;




typedef struct BobjWork {
                  u8 layer[2][0xC000];
                  BobjFlash flash;
                  u32 contact;
                  u32 prevContact;
                  s32 retarget;
                  u8 unk1802C[0x54];
                  BobjAabb atkBox;
                  u8 unk18098[8];
                  BobjSphere atkSphere[19];
                  BobjObb atkObb[19];
                  s32 atkSphereCount;
                  s32 atkObbCount;
                  u8 unk1A0B8[8];
} BobjWork;


typedef struct BobjModelHdr {
               u8 unk00[0xC];
               u32 flags;
               u8 unk10[8];
               f32 size[4];
               u8 unk28[0x24];
               u8 faceTex;
} BobjModelHdr;


typedef struct BobjParam {
               f32 unk00;
               f32 height;
               f32 radius;
} BobjParam;


typedef struct BobjVec3 {
               f32 x;
               f32 y;
               f32 z;
} BobjVec3;


typedef struct BobjTexTable {
               u32 count;
               u8 unk04[0xC];
               u8 * __ptr32 __uptr rec;
} BobjTexTable;


typedef struct BobjMdl {
                u8 unk00[0x28];
                BobjModelHdr * __ptr32 __uptr model;
                BobjBone * __ptr32 __uptr nodes;
                BobjTexTable * __ptr32 __uptr faceTex;
                BobjTexTable * __ptr32 __uptr eyeTex;
                s32 unk38;
                BobjBodyData * __ptr32 __uptr body;
                s32 unk40;
                void * __ptr32 __uptr mouthTexA[8];
                void * __ptr32 __uptr mouthTexB[8];
                u8 unk84[0x24];
                void * __ptr32 __uptr anims[0x19E];
                BobjAnim * __ptr32 __uptr modelAnims[8];
                void * __ptr32 __uptr lip[100];
                u8 unk8D0[0x30];
                BobjVec3 * __ptr32 __uptr refPose;
                BobjParam * __ptr32 __uptr param;
                u8 unk908[0x30];
} BobjMdl;


typedef struct BobjXf {
               Vec4 pos;
               Vec4 rot;
               Vec4 rootPos;
               Vec4 mtxPos;
               Vec4 mtxRot;
               Mtx44 mtx;
               Mtx44 inv;
               f32 scale;
               u8 unkD4[0xC];
               s32 same;
               u8 unkE4[0xC];
} BobjXf;


typedef struct BobjObj {
                 s32 type;
                 u8 unk04[0x14];
                 BobjMdl mdl;
                 BobjXf xf;
                 u32 flags;
                 u8 unkA44[0xEC];
                 u8 unkB30;
                 u8 unkB31[0xF];
                 BobjAnimPlayer anim;
                 BobjHit hit;
                 BobjLook look;
                 u8 unkD58[0x1F8];
                 BobjBody body;
                 u8 unk1010[0x650];
                 BobjWork * __ptr32 __uptr work;
                 u8 unk1664[0xC];
} BobjObj;


typedef struct BobjJawKey {
               f32 x;
               f32 y;
               f32 z;
               u32 frame;
} BobjJawKey;

typedef struct BobjTalkStep {
               s16 frame;
               s16 shape;
} BobjTalkStep;


typedef struct BobjFace {
               u8 unk00[8];
               s32 blinkWait;
               s32 blinkTime;
               s32 eye;
               s32 eyeForced;
               s32 mode;
               s32 shape;
               BobjJawKey * __ptr32 __uptr jawKeys;
               BobjTalkStep * __ptr32 __uptr talkKeys;
               s32 unk28;
               f32 step;
               f32 talkEnd;
               f32 talkTime;
               s32 talkCount;
               s32 unk3C;
               s16 unk40;
               s16 unk42;
               f32 unk44;
               f32 unk48;
               s32 unk4C;
               Vec4 jaw;
               s32 talkLoops;
} BobjFace;

void BtlObjAnim_Retarget(BobjAnim *anim, BobjObj *obj, BobjObj *other, s32 useTable, s32 useOwn);
void BtlObjAnim_SampleRot(BobjTrack *trk, Quat *out, u16 *cursor, f32 frame);
void BtlObjAnim_SamplePosRot(BobjTrack *trk, Vec4 *pos, Quat *rot, u16 *cursor, f32 frame);
BobjAnim *BtlObjAnim_Load(BobjObj *obj, void *buf, s32 anim, s32 *size);
void BtlObjAnim_Init(BobjObj *obj);
void BtlObjAnim_StartBlend(BobjObj *obj, f32 seconds);
void BtlObjAnim_ZeroRootAxes(BobjAnim *anim, s32 x, s32 y, s32 z);
void BtlObjAnim_RebaseRoot(BobjAnim *anim);
void BtlObjAnim_ClearNodeRot(BobjAnim *anim, s32 node);
void BtlObjAnim_SamplePose(BobjObj *obj);
void BtlObjAnim_UpdateEvents(BobjObj *obj);
void BtlObjAnim_SetStep(BobjObj *obj, f32 step);
void BtlObjAnim_Play(BobjObj *obj, s32 layer, s32 anim, s32 reset);
void BtlObjAnim_PlayFrom(BobjObj *obj, BobjObj *other, s32 anim, s32 useTable);
void BtlObjAnim_PromoteLayer(BobjObj *obj);
void BtlObjAnim_PlayAuto(BobjObj *obj, s32 anim, s32 mode);
void BtlObjAnim_PlayModel(BobjObj *obj, s32 anim, s32 mode);
void BtlObjAnim_Step(BobjObj *obj);
s32 BtlObjAnim_TestEvent(BobjObj *obj, u64 mask);
u32 BtlObjAnim_GetEventArg(BobjObj *obj, u64 mask);
s32 BtlObjAnim_MaskToNode(u32 mask);
s32 BtlObjAnim_QueryEvent(BobjObj *obj, u64 mask, s32 layer, u32 what);
s32 BtlObjAnim_GetMode(BobjObj *obj);
s32 BtlObjBody_Exists(BobjObj *obj);
void BtlObjBody_Swap(BobjBody *body);
void BtlObjObb_SetMtx(BobjObb *box, Mtx44 *m);
void BtlObjBody_SetCenter(Vec4 *dst, Vec4 *src);
void BtlObjBody_UpdateSphere(BobjObj *obj, BobjBody *body);
void BtlObjBody_UpdateParts(BobjBody *body);
void BtlObjBody_Init(BobjObj *obj);
s32 BtlObjBody_Update(BobjObj *obj, s32 parts);
void BtlObjBody_BeginFrame(BobjObj *obj);
void BtlObjBody_Reset(BobjObj *obj);
void BtlObjBody_Warp(BobjObj *obj, Vec4 *pos);
void BtlObjHit_BuildVolumes(BobjObj *obj);
void BtlObjPose_GetNodeMtx(BobjObj *obj, Mtx44 *out, BobjPart *part);
void BtlObjXf_Reset(BobjObj *obj);
void BtlObjXf_Update(BobjObj *obj);
void BtlObjXf_SetMtx(BobjObj *obj, Mtx44 *m);
void BtlObjPose_CalcMatrices(BobjObj *obj);
s32 BtlObj_HasWork(BobjObj *obj);
BobjFlash *BtlObjFlash_Get(BobjObj *obj);
void BtlObjFlash_Clear(BobjObj *obj);
void BtlObjFlash_Reset(BobjObj *obj);
s32 BtlObjFlash_Start(BobjObj *obj, s32 kind);
s32 BtlObjFlash_Step(BobjObj *obj);
s32 BtlObjFlash_GetColor(BobjObj *obj, Vec4 *color, f32 *alpha);
s32 BtlObjFade_Step(BobjObj *obj);
s32 BtlObjFade_Get(BobjObj *obj, f32 *out);
void BtlObj_SetUnkB30(BobjObj *obj, s32 value);
void BtlObjFace_Reset(BobjFace *face, s32 keep);
s32 BtlObjMdl_HasLipTrack(BobjMdl *mdl, u32 index);
void BtlObjMdl_CopyTexAlpha(BobjMdl *mdl, BobjTexTable *src, BobjTexTable *dst);
s32 BtlObjMdl_HasJaw(BobjObj *obj);
void BtlObjFace_PickJawKeys(BobjObj *obj, BobjFace *face);
void BtlObjFace_Nop(BobjFace *face);
void BtlObjFace_Init(BobjObj *obj, BobjFace *face);
void BtlObjFace_StepBlink(BobjObj *obj, BobjFace *face);
s32 BtlObjFace_CanStart(BobjFace *face, s32 mode);
void BtlObjFace_Step(BobjObj *obj, BobjFace *face);
s32 BtlObjMdl_HasMouthSet(BobjMdl *mdl, s32 n);
s32 BtlObjMdl_HasMouth(BobjMdl *mdl);
# 20 "/src/src/battle/bobj_a.c" 2

# 1 "port/include/mod_giants_native.inc" 1


extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void);
float Port_GiantScale(const void*raw){
 const BobjObj*obj=(const BobjObj*)raw;int p;
 if(!obj||obj->type!=0||!obj->work||!obj->mdl.param||((const u8*)obj->mdl.param)[2]!=4)return 1;
 if(Port_NetActive()||BattleReplay_IsActive()||!Port_Setting("canonical_giants",1))return 1;
 p=Port_Setting("giant_size_percent",400);if(p<100)p=100;if(p>400)p=400;return p*0xa3d70ap-30f;
}
float Port_GiantCameraScale(const void*obj){
 int p;if(Port_GiantScale(obj)==1)return 1;p=Port_Setting("giant_camera_distance_percent",150);if(p<100)p=100;if(p>300)p=300;return p*0xa3d70ap-30f;
}
static void Port_GiantBodyDimensions(BobjObj*obj){
 f32 f;int i;if(obj->type!=0||!obj->work||!obj->mdl.model||!obj->mdl.param||((u8*)obj->mdl.param)[2]!=4)return;
 f=Port_GiantScale(obj);for(i=0;i<4;i++)obj->body.size[i]=obj->mdl.model->size[i]*f;
 obj->body.radius=(obj->mdl.param->radius>0?obj->mdl.param->radius:obj->mdl.model->size[3]*2)*f;
 if(obj->mdl.body)obj->body.unkA0=obj->mdl.body->unk04*f;
}


extern float Vec3_Length(Vec4*);extern void StgAabb_SetEmpty(BobjAabb*),ColBounds_AddSphere(BobjAabb*,Vec4*);
static void Port_GiantBodyBoxes(BobjObj*obj){
 f32 f=Port_GiantScale(obj);BobjBodyPart*p;int i,j;
 if(f==1||!obj->body.parts)return;
 StgAabb_SetEmpty(&obj->body.centerBox);
 for(p=obj->body.parts;;p++){
  p->box.unk10.x=p->box.local[0].x*f;p->box.unk10.y=p->box.local[0].y*f;p->box.unk10.z=p->box.local[0].z*f;
  for(i=0;i<3;i++)for(j=0;j<3;j++){((f32*)&p->box.axis[i])[j]/=f;p->box.mtx.m[i][j]/=f;}
  /* Projectile tests read the sphere at part+0x20, independently of its OBB.
     Rebuild from immutable local extents: never compound a previous frame's scale. */
  {float x=p->box.unk10.x,y=p->box.unk10.y,z=p->box.unk10.z;
   float radiusSq=(x*x+y*y)+z*z,radius=Vec3_Length(&p->box.unk10);
   memcpy(p->unk30,&radius,4);memcpy(p->unk30+4,&radiusSq,4);}
  ColBounds_AddSphere(&obj->body.centerBox,&p->center);
  if(p->flags&1)break;
 }
}


void Port_GiantRootPosition(const void*raw,Vec4*out,const Vec4*anchor){
 const BobjObj*obj=(const BobjObj*)raw;f32 f=Port_GiantScale(obj);int i;
 if(f==1){*out=obj->xf.rootPos;return;}
 for(i=0;i<3;i++)((f32*)out)[i]=((const f32*)anchor)[i]+(((const f32*)&obj->xf.rootPos)[i]-((const f32*)anchor)[i])/f;
 out->w=1;
}
# 22 "/src/src/battle/bobj_a.c" 2


extern void *memset(void *dst, s32 c, u32 n);
extern s32 memcmp(const void *a, const void *b, u32 n);
extern s32 Port_Rand(void);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Bpe_Decode(void *src, void *dst, s32 *size);
extern f32 BtlObj_GetUnk44FC4(void);

extern void Res_RelocateOffsets(void *out, void *base, void *hdr);





typedef struct BobjBattleWork {
                 u8 unk00[0x19F0];
                 u64 flags;
} BobjBattleWork;
extern BobjBattleWork *Battle_GetWork(void);



extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);



extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_PopN(s32 count);
extern void Vu0Cur_ResetStack(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_StoreMtx(Mtx44 *m);
extern void Vu0Cur_Translate(Vec4 *v);
extern void Vu0Cur_RotateZXY(Vec4 *angles);
extern void Vu0Cur_ScaleDiagUniform(f32 scale);


extern void StgAabb_SetEmpty(BobjAabb *box);
extern void ColBox_AddPoint(BobjAabb *box, Vec4 *point);
extern void ColBox_AddPointKeepW(BobjAabb *box, f32 *point);
extern void ColObb_Init(BobjObb *box, Vec4 *center, f32 x, f32 y, f32 z);
extern void ColObb_Update(BobjObb *box, Mtx44 *m);
extern void ColBounds_OfSphere(BobjAabb *out, BobjSphere *sphere);
extern void ColBounds_AddSphere(BobjAabb *box, Vec4 *point);
extern void ColBounds_OfObb(BobjAabb *out, BobjObb *box);
extern void ColSphere_Set(BobjSphere *out, Vec4 *center, f32 radius);


extern BobjBone *BtlObj_FindBound_a(BobjObj *obj, s32 node) __asm__("BtlObj_FindBound");

extern BobjPart *BtlObj_GetNode_a(BobjObj *obj, s32 node) __asm__("BtlObj_GetNode");

extern BobjPart *BtlObj_GetNodeByCode_a(BobjObj *obj, s32 code) __asm__("BtlObj_GetNodeByCode");

extern s32 BtlObj_IsJawActive_a(BobjObj *obj) __asm__("BtlObj_IsJawActive");

extern void BtlObj_GetJawRot_a(BobjObj *obj, Quat *out) __asm__("BtlObj_GetJawRot");



extern Vec4 D_002EC2C0;


extern f32 D_002F2420[71 * 3];

extern BobjTalkStep D_002C6C20[];
extern BobjTalkStep D_002C6C40[];
extern BobjJawKey D_002C6C58[];
extern BobjJawKey D_002C6C98[];
extern BobjJawKey D_002C6CD8[];
extern BobjJawKey D_002C6D18[];
extern BobjJawKey D_002C6D58[];
extern BobjJawKey D_002C6D98[];
extern BobjJawKey D_002C6DD8[];
extern BobjJawKey D_002C6E18[];

                                                            ;







void BtlObjAnim_Retarget(BobjAnim *anim, BobjObj *obj, BobjObj *other, s32 useTable, s32 useOwn) {
    BobjBone * __ptr32 __uptr bone;
    f32 scale;
    u32 id;
    BobjTrack * __ptr32 __uptr trk;
    BobjKey * __ptr32 __uptr keys;
    s32 n;
    s32 i;
    BobjBone * __ptr32 __uptr src;

    bone = obj->mdl.nodes;
    if (useOwn != 0 && obj->mdl.refPose == 0) {
        useOwn = 0;
    }
    if (useTable != 0) {
        scale = obj->mdl.param->height;
    } else if (useOwn != 0) {
        scale = obj->mdl.param->height / 0x8cccccp-23f;
    } else {
        scale = obj->mdl.param->height / other->mdl.param->height;
    }
    while (1) {
        id = bone->id;
        if (id < 71 && anim->track[id] != 0) {
            if (useTable != 0) {
                trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[id]) * 2));
                if (!((u16)((trk)->flags & 1))) {
                    n = trk->count;
                    keys = trk->u.key;
                    for (i = 0; i < n; i++) {
                        keys[i].x -= D_002F2420[id * 3];
                        keys[i].y -= D_002F2420[id * 3 + 1];
                        keys[i].z -= D_002F2420[id * 3 + 2];
                        keys[i].y *= scale;
                        keys[i].x += bone->rest.x;
                        keys[i].y += bone->rest.y;
                        keys[i].z += bone->rest.z;
                    }
                }
            } else if (useOwn != 0) {
                trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[id]) * 2));
                if (!((u16)((trk)->flags & 1))) {
                    n = trk->count;
                    keys = trk->u.key;
                    for (i = 0; i < n; i++) {
                        keys[i].x -= obj->mdl.refPose[id].x;
                        keys[i].y -= obj->mdl.refPose[id].y;
                        keys[i].z -= obj->mdl.refPose[id].z;
                        keys[i].y *= scale;
                        keys[i].x += bone->rest.x;
                        keys[i].y += bone->rest.y;
                        keys[i].z += bone->rest.z;
                    }
                }
            } else {
                src = BtlObj_FindBound_a(other, id);
                if (src != 0) {
                    trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[id]) * 2));
                    if (!((u16)((trk)->flags & 1))) {
                        n = trk->count;
                        keys = trk->u.key;
                        for (i = 0; i < n; i++) {
                            keys[i].x -= src->rest.x;
                            keys[i].y -= src->rest.y;
                            keys[i].z -= src->rest.z;
                            keys[i].y *= scale;
                            keys[i].x += bone->rest.x;
                            keys[i].y += bone->rest.y;
                            keys[i].z += bone->rest.z;
                        }
                    }
                }
            }
        }
        if (bone->last != 0) {
            break;
        } else {
            bone = (BobjBone * __ptr32 __uptr )((u8 * __ptr32 __uptr )bone + bone->next);
        }
    }
}


void BtlObjAnim_SampleRot(BobjTrack *trk, Quat *out, u16 *cursor, f32 frame) {
    Quat next;
    Quat prev;
    s32 n;
    u16 * __ptr32 __uptr times;
    BobjPackedQuat * __ptr32 __uptr keys;
    BobjPackedQuat * __ptr32 __uptr key;
    s32 i;
    s32 j;
    s32 found;
    f32 t;
    u64 qa;
    u64 qb;

    n = trk->count;
    if (((u16)((trk)->flags & 1))) {
        times = (u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )trk + n * 8 + 4);
    } else {
        times = (u16 * __ptr32 __uptr )((u8 * __ptr32 __uptr )trk + n * 0x18 + 4);
    }
    if (n == 1) {
        key = trk->u.rot;
        Quat_Unpack(out, ((u64)(key[0]).lo + ((u64)(key[0]).hi << 32)));
        return;
    }
    i = *cursor;
    keys = trk->u.rot;
    if (i >= n - 1) {
        *cursor = 0;
        i = 0;
    }
    found = 0;
    while (1) {
        key = &keys[i];
        for (j = i + 1; j < n; j++) {
            key++;
            if ((f32)times[j - 1] == frame) {
                Quat_Unpack(out, ((u64)(key[-1]).lo + ((u64)(key[-1]).hi << 32)));
                *cursor = j - 1;
                found = 1;
                break;
            }
            if ((f32)times[j - 1] < frame && frame < (f32)times[j]) {
                t = (frame - (f32)times[j - 1]) / (f32)(times[j] - times[j - 1]);
                qa = ((u64)(key[0]).lo + ((u64)(key[0]).hi << 32));
                qb = ((u64)(key[-1]).lo + ((u64)(key[-1]).hi << 32));
                Quat_Unpack(&next, qa);
                Quat_Unpack(&prev, qb);
                Quat_Slerp(out, &prev, &next, t);
                *cursor = j - 1;
                found = 1;
                break;
            }
            if ((f32)times[j] == frame) {
                Quat_Unpack(out, ((u64)(key[0]).lo + ((u64)(key[0]).hi << 32)));
                *cursor = j - 1;
                found = 1;
                break;
            }
        }
        if (found) {
            return;
        }
        if (*cursor == 0) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )out, &D_002EC2C0);
            return;
        } else {
            *cursor = 0;
            i = 0;
        }
    }
}




static inline f32 BobjKey_GetFrame(BobjKey *key) {
    return (f32)key->frame;
}

void BtlObjAnim_SamplePosRot(BobjTrack *trk, Vec4 *pos, Quat *rot, u16 *cursor, f32 frame) {
    Quat next;
    Quat prev;
    s32 n;
    BobjKey * __ptr32 __uptr keys;
    BobjKey * __ptr32 __uptr a;
    BobjKey * __ptr32 __uptr b;
    s32 i;
    s32 j;
    s32 found;
    f32 t;
    u64 qa;
    u64 qb;

    n = trk->count;
    if (n == 1) {
        b = trk->u.key;
        pos->x = b->x;
        pos->y = b->y;
        pos->z = b->z;
        pos->w = 0x800000p-23f;
        Quat_Unpack(rot, ((u64)(b->rot).lo + ((u64)(b->rot).hi << 32)));
        return;
    }
    i = *cursor;
    if (i >= n - 1) {
        *cursor = 0;
        i = 0;
    }
    keys = trk->u.key;
    found = 0;
    while (1) {
        b = &keys[i];
        for (j = i + 1; j < n; j++) {
            b++;
            a = b - 1;
            if (BobjKey_GetFrame(b - 1) == frame) {
                pos->x = a->x;
                pos->y = a->y;
                pos->z = a->z;
                pos->w = 0x800000p-23f;
                Quat_Unpack(rot, ((u64)(b[-1].rot).lo + ((u64)(b[-1].rot).hi << 32)));
                *cursor = j - 1;
                found = 1;
                break;
            }
            if (BobjKey_GetFrame(b - 1) < frame && frame < BobjKey_GetFrame(b)) {
                t = (frame - BobjKey_GetFrame(b - 1)) / (f32)(b->frame - (b - 1)->frame);
                pos->x = (b->x - a->x) * t + a->x;
                pos->y = (b->y - a->y) * t + a->y;
                pos->z = (b->z - a->z) * t + a->z;
                pos->w = 0x800000p-23f;
                qa = ((u64)(b->rot).lo + ((u64)(b->rot).hi << 32));
                qb = ((u64)(b[-1].rot).lo + ((u64)(b[-1].rot).hi << 32));
                Quat_Unpack(&next, qa);
                Quat_Unpack(&prev, qb);
                Quat_Slerp(rot, &prev, &next, t);
                *cursor = j - 1;
                found = 1;
                break;
            }
            if (BobjKey_GetFrame(b) == frame) {
                pos->x = b->x;
                pos->y = b->y;
                pos->z = b->z;
                pos->w = 0x800000p-23f;
                Quat_Unpack(rot, ((u64)(b->rot).lo + ((u64)(b->rot).hi << 32)));
                *cursor = j - 1;
                found = 1;
                break;
            }
        }
        if (found) {
            return;
        }
        if (*cursor == 0) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )rot, &D_002EC2C0);
            Vec4_Copy(pos, &D_002EC2C0);
            return;
        } else {
            *cursor = 0;
            i = 0;
        }
    }
}





static int Port_AnimValidateChannels(BobjAnim *a, u32 size) {
    u32 i, off, bytes;
    BobjTrack * __ptr32 __uptr t;
    if (size < 0x94 || size > 0xC000 ||
        (u32)a->eventCount * 16 > size - 0x94) return 0;
    for (i = 0; i < 71; i++) {
        off = (u32)a->track[i] * 4;
        if (!off) continue;
        if (off < 0x94 || off > size - 4) {
            a->track[i] = 0;
            continue;
        }
        t = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(a) + (a->track[i]) * 2));
        bytes = 4 + (u32)t->count * (((u16)((t)->flags & 1)) ? 10 : 24);
        if (!t->count || bytes > size - off) a->track[i] = 0;
    }
    return 1;
}




BobjAnim *BtlObjAnim_Load(BobjObj *obj, void *buf, s32 anim, s32 *size) {
    void * __ptr32 __uptr * __ptr32 __uptr tbl = (void * __ptr32 __uptr * __ptr32 __uptr )&obj->mdl;
    void * __ptr32 __uptr ret;void * __ptr32 __uptr motionData=anim>=0&&anim<0x19E?obj->mdl.anims[anim]:0;

    {extern int Port_StoryGameplayBankForObject(void*,int);extern const void*Port_StoryGameplayClipBytes(int,int);int bank=Port_StoryGameplayBankForObject(obj,anim);const void* __ptr32 __uptr p=bank?Port_StoryGameplayClipBytes(bank,anim):0;if(bank)motionData=(void* __ptr32 __uptr )p;}


    if (anim >= 0x19E) {
        ret = (tbl + anim)[0x2A];
        *size = 1;
    } else if (motionData != 0) {



        if (*(u32 * __ptr32 __uptr )motionData < 0x94 ||
            *(u32 * __ptr32 __uptr )motionData > 0xC000) {
            *size = 0;
            return 0;
        }

        Bpe_Decode(motionData, buf, size);

        if (!Port_AnimValidateChannels((BobjAnim * __ptr32 __uptr )buf, (u32)*size)) return 0;

        ret = buf;
    } else {
        ret = 0;
    }
    return ret;
}


void BtlObjAnim_Init(BobjObj *obj) {
    BobjHit * __ptr32 __uptr hit = &obj->hit;
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;

    ap->step = BtlObj_GetUnk44FC4();
    Quat_SetIdentity(&obj->look.node2);
    Quat_SetIdentity(&obj->look.node2E);
    Quat_SetIdentity(&obj->look.node2F);
    hit->scale = 0x800000p-23f;
}


void BtlObjAnim_StartBlend(BobjObj *obj, f32 seconds) {
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;
    BobjBone * __ptr32 __uptr bone;
    BobjPart * __ptr32 __uptr part;

    if (!(0x888888p-28f < seconds)) {
        ap->blend = 0x0p0f;
        ap->blendStep = 0x800000p-23f;
        return;
    }
    ap->blend = 0x800000p-23f;
    ap->blendStep = 0x800000p-23f / (seconds * 0xf00000p-19f);
    bone = obj->mdl.nodes;
    for (;;) {
        part = BtlObj_GetNode_a(obj, bone->id);
        Vec4_Copy(&part->fromPos, &part->pos);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&part->fromRot, (Vec4 * __ptr32 __uptr )&part->rot);
        if (bone->last != 0) {
            break;
        }
        bone = (BobjBone * __ptr32 __uptr )((u8 * __ptr32 __uptr )bone + bone->next);
    }
}


void BtlObjAnim_ZeroRootAxes(BobjAnim *anim, s32 x, s32 y, s32 z) {
    BobjTrack * __ptr32 __uptr trk;
    s32 n;
    BobjKey * __ptr32 __uptr keys;
    s32 i;

    if (anim->track[0] == 0) {
        return;
    }
    trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[0]) * 2));
    if (((u16)((trk)->flags & 1))) {
        return;
    }
    n = trk->count;
    keys = trk->u.key;
    if (x != 0) {
        for (i = 0; i < n; i++) {
            keys[i].x = 0x0p0f;
        }
    }
    if (y != 0) {
        for (i = 0; i < n; i++) {
            keys[i].y = 0x0p0f;
        }
    }
    if (z != 0) {
        for (i = 0; i < n; i++) {
            keys[i].z = 0x0p0f;
        }
    }
}


void BtlObjAnim_RebaseRoot(BobjAnim *anim) {
    BobjVec3 first;
    BobjTrack * __ptr32 __uptr trk;
    BobjKey * __ptr32 __uptr keys;
    s32 n;
    s32 i;

    if (anim->track[0] == 0) {
        return;
    }
    trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[0]) * 2));
    if (((u16)((trk)->flags & 1))) {
        return;
    }
    keys = trk->u.key;
    n = trk->count;
    first.x = keys[0].x;
    first.y = keys[0].y;
    first.z = keys[0].z;
    for (i = 0; i < n; i++) {
        keys[i].x -= first.x;
        keys[i].y -= first.y;
        keys[i].z -= first.z;
    }
}


void BtlObjAnim_ClearNodeRot(BobjAnim *anim, s32 node) {
    BobjTrack * __ptr32 __uptr trk;
    s32 n;
    s32 i;

    if (anim->track[node] == 0) {
        return;
    }
    trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(anim) + (anim->track[node]) * 2));
    if (((u16)((trk)->flags & 1))) {
        BobjPackedQuat * __ptr32 __uptr q;

        n = trk->count;
        q = trk->u.rot;
        for (i = 0; i < n; i++) {
            q[i].lo = 0xFFF7FFFF;
            q[i].hi = 0x37FFFF7F;
        }
    } else {
        BobjKey * __ptr32 __uptr keys;

        n = trk->count;
        keys = trk->u.key;
        for (i = 0; i < n; i++) {
            keys[i].rot.lo = 0xFFF7FFFF;
            keys[i].rot.hi = 0x37FFFF7F;
        }
    }
}


# 1 "port/include/mod_assist_pose_native.inc" 1



extern int Port_AssistVisual(int objectId,int *ticks);
extern int Port_AssistRushMotion(int objectId);
extern int Port_AssistQteSample(int objectId,int *anim,float *ratio);
typedef struct PortAssistPoseCache {
    void *source;
    int kind,valid;
    u8 data[0xC000];
} PortAssistPoseCache;
static PortAssistPoseCache sAssistPose[12];

static int Port_AssistPoseValid(BobjAnim *a,u32 size) {
    int i,j;u32 off,bytes,previous,frame;
    if(size<0x94||size>0xC000||!a->length)return 0;
    for(i=0;i<71;i++){
        off=(u32)a->track[i]*4;if(!off)continue;
        if(off>size-4)return 0;
        {BobjTrack*t=((BobjTrack *)((u16 *)(a) + (a->track[i]) * 2));
         if(!t->count)return 0;
         bytes=4+(u32)t->count*(((u16)((t)->flags & 1))?10:24);
         if(bytes>size-off)return 0;
         previous=0;
         for(j=0;j<t->count;j++){
             frame=((u16)((t)->flags & 1))?((u16*)((u8*)t+4+t->count*8))[j]:t->u.key[j].frame;
             if(frame>a->length||(j&&frame<=previous))return 0;
             previous=frame;
         }
        }
    }
    return 1;
}

static void Port_AssistPose(BobjObj *obj) {
    int id,kind,ticks=0,size=0,anim,qte=0;float ratio=0;u32 decoded;float frame,weight;
    PortAssistPoseCache*c;BobjAnim*a;BobjBone*bone;void*source;
    if(obj->type!=0||!obj->work)return;
    id=*(s32*)((u8*)obj+0x10);if(id<0||id>=12)return;
    c=&sAssistPose[id];kind=Port_AssistVisual(id,&ticks);
    if(!kind){c->source=0;c->valid=0;return;}
    anim=kind==2?Port_AssistRushMotion(id):364;
    if(kind==2)qte=Port_AssistQteSample(id,&anim,&ratio);
    source=obj->mdl.anims[anim];
    if(!source||*(u32*)source<0x94||*(u32*)source>0xC000){anim=53;source=obj->mdl.anims[anim];}
    if(!source)return;
    if(c->source!=source||c->kind!=kind){
        c->source=source;c->kind=kind;c->valid=0;
        decoded=*(u32*)source;
        if(decoded<0x94||decoded>sizeof(c->data))return;
        Bpe_Decode(source,c->data,&size);
        if(size!=(int)decoded||!Port_AssistPoseValid((BobjAnim*)c->data,decoded))return;
        c->valid=1;
    }
    if(!c->valid)return;
    a=(BobjAnim*)c->data;frame=qte?ratio*a->length:(float)(ticks%a->length);
    weight=qte?0x800000p-23f:ticks<5?ticks*0xccccccp-26f:0x800000p-23f;
    bone=obj->mdl.nodes;
    while(1){


        if(bone->id>=(kind==2?1:16)&&bone->id<=48&&a->track[bone->id]){
            BobjTrack*t=((BobjTrack *)((u16 *)(a) + (a->track[bone->id]) * 2));
            Quat q;Vec4 unused;u16 cursor=0;BobjPart*p=BtlObj_GetNode_a(obj,bone->id);
            if(((u16)((t)->flags & 1)))BtlObjAnim_SampleRot(t,&q,&cursor,frame);
            else BtlObjAnim_SamplePosRot(t,&unused,&q,&cursor,frame);
            Quat_Slerp(&p->rot,&p->rot,&q,weight);
        }
        if(bone->last)break;
        bone=(BobjBone*)((u8*)bone+bone->next);
    }
}
# 551 "/src/src/battle/bobj_a.c" 2
# 1 "port/include/mod_defuse_clip.inc" 1


extern void *BtlObj_Get(s32 id);
int Port_DefuseClipOk(int objectId,int anim){
    BobjObj *obj;
    void *source;
    if(anim<0||anim>=0x19E)return 0;
    obj=(BobjObj*)BtlObj_Get(objectId);
    if(!obj)return 0;
    source=obj->mdl.anims[anim];
    return source&&*(u32*)source>=0x94&&*(u32*)source<=0xC000;
}



void Port_DefuseWhiten(int objectId,float strength){
    BobjObj *obj=(BobjObj*)BtlObj_Get(objectId);
    BobjFlash *flash;
    if(!obj||!(strength>0x0p0f))return;
    if(strength>0x800000p-23f)strength=0x800000p-23f;
    flash=BtlObjFlash_Get(obj);
    if(!flash)return;
    Vec4_Set(&flash->color,0xff0000p-16f,0xff0000p-16f,0xff0000p-16f,strength*0x800000p-16f);
    flash->time=0xccccccp-26f;
}



int Port_DefuseNodeFrame(int objectId,int node,float *pos,float *front,float *right){
    BobjObj *obj=(BobjObj*)BtlObj_Get(objectId);
    BobjPart *part;
    int i;
    if(!obj)return 0;
    part=BtlObj_GetNode_a(obj,node);
    if(!part||part->id!=(u32)node)return 0;
    for(i=0;i<3;i++){
        pos[i]=part->mtx.m[3][i];front[i]=-part->mtx.m[2][i];right[i]=part->mtx.m[0][i];
        if(!(pos[i]>=(-0xf42400p-4f)&&pos[i]<=0xf42400p-4f))return 0;
    }
    return 1;
}






# 1 "port/include/mod_defuse_crack.h" 1






typedef struct PortCrackPt {
    int node, parent;
    float w;
    float p[3], n[3];
    float origin[3], porigin[3];
} PortCrackPt;
# 49 "port/include/mod_defuse_clip.inc" 2

typedef struct PdScan {int mode,levels;float top,start,hip,tx[18 +1],ty[18 +1],best[18 +1];
 PortCrackPt pick[18 +1];int found[18 +1];} PdScan;
static u32 pd_u32(const u8 *p){return (u32)p[0]|((u32)p[1]<<8)|((u32)p[2]<<16)|((u32)p[3]<<24);}
static float pd_abs(float v){return v<0x0p0f?-v:v;}
static void pd_vertex(PdScan *s,const float *v,BobjBone *bone,BobjBone *parent){int k;
 if(!(v[1]>=(-0xc35000p-7f)&&v[1]<=0xc35000p-7f))return;
 if(s->mode==0){if(v[1]<s->top)s->top=v[1];return;}
 for(k=0;k<=s->levels;k++){float dx=v[0]-s->tx[k],score;
  if(pd_abs(v[1]-s->ty[k])>0x8cccccp-24f||pd_abs(dx)>0xe147abp-24f)continue;
  score=v[2]+pd_abs(dx)*0x999999p-26f;if(s->found[k]&&score>=s->best[k])continue;
  s->found[k]=1;s->best[k]=score;
  {PortCrackPt *q=&s->pick[k];int i;q->node=bone->id;q->parent=parent?parent->id:bone->id;q->w=v[3]<0x0p0f?0x0p0f:v[3]>0x800000p-23f?0x800000p-23f:v[3];
   for(i=0;i<3;i++){q->p[i]=v[i];q->n[i]=v[4+i];q->origin[i]=(&bone->origin.x)[i];q->porigin[i]=parent?(&parent->origin.x)[i]:(&bone->origin.x)[i];}}}}
static int pd_scan(BobjObj *obj,PdScan *s){BobjBone *bone=obj->mdl.nodes,*stack[64];int depth=0,parts=0;
 if(!bone)return 0;
 for(;;){const u8 *rec=(const u8*)bone;u32 size=(u32)bone->next,nv=bone->unk08,pop=bone->pop;BobjBone *parent=depth?stack[depth-1]:0;
  if(size<64||size>0x100000)return 0;
  if(nv&&size>=128){u32 tag=pd_u32(rec+96),cur=104,end=112+(tag&0xFFFF)*16;const u8 *chunk=0;u32 chunkN=0;
   if(((tag>>28)&7)==6&&end+16<=size){
    while(cur+4<=end){u32 word=pd_u32(rec+cur),cmd=(word>>24)&0x7F,num=(word>>16)&0xFF,imm=word&0xFFFF;cur+=4;
     if(cmd==0)continue;
     if(cmd==0x6C){if(!num||cur+num*16>end)break;if(imm==0x8005){chunk=rec+cur;chunkN=num/3;}else if(imm!=0x8000)break;cur+=num*16;continue;}
     if(cmd==0x17){u32 i;if(chunk)for(i=0;i<chunkN;i++){float v[12];int j;for(j=0;j<12;j++){union {u32 u;float f;} bits;bits.u=pd_u32(chunk+i*48+j*4);v[j]=bits.f;}pd_vertex(s,v,bone,parent);}chunk=0;continue;}
     break;}}}
  if(depth<64)stack[depth++]=bone;
  if(pop>(u32)depth)return 0;depth-=pop;parts++;
  if(bone->last)break;
  bone=(BobjBone*)((u8*)bone+size);
 }
 return parts;}

int Port_DefuseCrackBuild(int objectId,PortCrackPt *out,int max){
 static PdScan s;BobjObj *obj=(BobjObj*)BtlObj_Get(objectId);BobjBone *bone;float head=0x0p0f,hip=0x0p0f;int k,n=0,haveHead=0,haveHip=0;u32 seed=7;
 if(!obj||!obj->mdl.nodes)return 0;
 for(bone=obj->mdl.nodes;;bone=(BobjBone*)((u8*)bone+bone->next)){
  if(bone->id==48){head=bone->origin.y;haveHead=1;}
  if(bone->id==2){hip=bone->origin.y;haveHip=1;}
  if(bone->last||bone->next<64)break;}
 if(!haveHead||!haveHip)return 0;
 memset(&s,0,sizeof(s));s.hip=hip;s.top=0xee6b28p6f;
 s.mode=0;if(!pd_scan(obj,&s)||s.top>=head)return 0;
 s.levels=18;s.start=head+(s.top-head)*0x8cccccp-24f;
 for(k=0;k<=s.levels;k++){float r;seed=seed*1664525u+1013904223u;r=(float)((double)seed/0x10000000000000p-20);
  s.ty[k]=s.start+(s.hip-s.start)*k/s.levels;s.tx[k]=(k%2?0x800000p-23f:(-0x800000p-23f))*(0x800000p-25f+r*0xe66666p-25f)*((k==0||k==s.levels)?0x0p0f:0x800000p-23f);}
 s.mode=1;if(!pd_scan(obj,&s))return 0;
 for(k=0;k<=s.levels&&n<max;k++){
  if(!s.found[k])continue;
  if(n&&out[n-1].p[0]==s.pick[k].p[0]&&out[n-1].p[1]==s.pick[k].p[1]&&out[n-1].p[2]==s.pick[k].p[2])continue;
  out[n++]=s.pick[k];}
 return n>=2?n:0;}

int Port_DefuseCrackPlace(int objectId,const PortCrackPt *q,float *pos,float *normal){
 BobjObj *obj=(BobjObj*)BtlObj_Get(objectId);BobjPart *a,*b;int i,j;float la[3],lb[3];
 if(!obj)return 0;a=BtlObj_GetNode_a(obj,q->node);b=BtlObj_GetNode_a(obj,q->parent);if(!a||!b)return 0;
 for(i=0;i<3;i++){la[i]=q->p[i]-q->origin[i];lb[i]=q->p[i]-q->porigin[i];}
 for(j=0;j<3;j++){float pa=a->mtx.m[3][j],pb=b->mtx.m[3][j],na=0x0p0f,nb=0x0p0f;
  for(i=0;i<3;i++){pa+=la[i]*a->mtx.m[i][j];pb+=lb[i]*b->mtx.m[i][j];na+=q->n[i]*a->mtx.m[i][j];nb+=q->n[i]*b->mtx.m[i][j];}
  pos[j]=pa*q->w+pb*(0x800000p-23f-q->w);normal[j]=na*q->w+nb*(0x800000p-23f-q->w);
  if(!(pos[j]>=(-0xf42400p-4f)&&pos[j]<=0xf42400p-4f))return 0;}
 return 1;}
# 552 "/src/src/battle/bobj_a.c" 2




void BtlObjAnim_SamplePose(BobjObj *obj) {
    BobjAnimLayer * __ptr32 __uptr layer[2];
    Vec4 pos;
    Quat rot;
    BobjAnimPlayer * __ptr32 __uptr ap;
    BobjBone * __ptr32 __uptr bone;
    BobjPart * __ptr32 __uptr part;
    BobjTrack * __ptr32 __uptr trk;
    u32 id;
    f32 w;
    f32 frame;
    Vec4 * __ptr32 __uptr dst;

    ap = &obj->anim;
    layer[1] = &obj->anim.layer[1];
    layer[0] = &ap->layer[0];
    if (ap->layer[0].data == 0) {


        bone=obj->mdl.nodes;
        while(bone){part=BtlObj_GetNode_a(obj,bone->id);if(part){Vec4_Copy(&part->pos,&bone->rest);part->rot.x=part->rot.y=part->rot.z=0;part->rot.w=1;}if(bone->last||bone->next<=0)break;bone=(BobjBone * __ptr32 __uptr )((u8* __ptr32 __uptr )bone+bone->next);}

        return;
    }
    w = 0x0p0f;
    bone = obj->mdl.nodes;
    if (0x0p0f < ap->blend) {
        w = ap->blend * ap->blend * ap->blend * (-0x800000p-22f) + ap->blend * ap->blend * 0xc00000p-22f;
    }
    while (1) {
        id = bone->id;
        part = BtlObj_GetNode_a(obj, id);
        part->flags &= ~1;
        if (id < 71) {
            if (layer[0]->data->track[id] != 0) {
                trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(layer[0]->data) + (layer[0]->data->track[id]) * 2));
                if (((u16)((trk)->flags & 1))) {
                    BtlObjAnim_SampleRot(trk, &part->rot, &layer[0]->cursor[id], ap->frame);
                    dst = &part->pos;
                    Vec4_Copy(dst, &bone->rest);
                } else {
                    dst = &part->pos;
                    BtlObjAnim_SamplePosRot(trk, dst, &part->rot, &layer[0]->cursor[id], ap->frame);
                }
            } else {
                dst = &part->pos;
                Vec4_Copy(dst, &bone->rest);
                part->rot.x = 0x0p0f;
                part->rot.y = 0x0p0f;
                part->rot.z = 0x0p0f;
                part->rot.w = 0x800000p-23f;
            }
            if (layer[1]->data != 0 && 0x0p0f < ap->mix) {
                frame = ap->frame;
                if (layer[0]->length != layer[1]->length) {
                    frame = frame * (layer[1]->length / layer[0]->length);
                    if (layer[1]->length < frame) {
                        frame = layer[1]->length;
                    }
                }
                if (layer[1]->data->track[id] != 0) {
                    trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(layer[1]->data) + (layer[1]->data->track[id]) * 2));
                    if (((u16)((trk)->flags & 1))) {
                        BtlObjAnim_SampleRot(trk, &rot, &layer[1]->cursor[id], frame);
                        Vec4_Copy(&pos, &bone->rest);
                    } else {
                        BtlObjAnim_SamplePosRot(trk, &pos, &rot, &layer[1]->cursor[id], frame);
                    }
                    Vec4_Lerp(dst, &pos, dst, ap->mix);
                    part->pos.w = 0x800000p-23f;
                    Quat_Slerp(&part->rot, &part->rot, &rot, ap->mix);
                }
            }
            if (id != 0 && 0x0p0f < w) {
                Vec4_Lerp(dst, &part->fromPos, dst, w);
                part->pos.w = 0x800000p-23f;
                Quat_Slerp(&part->rot, &part->rot, &part->fromRot, w);
            }
        } else {
            Vec4_Copy(&part->pos, &bone->rest);
            part->rot.x = 0x0p0f;
            part->rot.y = 0x0p0f;
            part->rot.z = 0x0p0f;
            part->rot.w = 0x800000p-23f;
        }
        if (bone->last != 0) {
            break;
        } else {
            bone = (BobjBone * __ptr32 __uptr )((u8 * __ptr32 __uptr )bone + bone->next);
        }
    }

    Port_AssistPose(obj);

}



void BtlObjAnim_UpdateEvents(BobjObj *obj) {
    BobjHit * __ptr32 __uptr hit;
    s32 begin;
    BobjAnimPlayer * __ptr32 __uptr ap;
    u32 arg;
    s32 shape;
    s32 begins;
    s32 ends;
    BobjAnim * __ptr32 __uptr data;
    s32 sphere;
    BobjAnimEvent * __ptr32 __uptr events;
    s32 i;
    s32 prev;
    s32 cur;
    s64 attr;
    s32 end;
    s32 n;
    s32 k;

    hit = &obj->hit;
    begin = 0;
    ap = &obj->anim;
    shape = 0;
    arg = 0;
    hit->hitIndex = -1;
    begins = 0;
    hit->nodeMask = 0;
    ends = 0;
    hit->hitCount = 0;
    data = ap->layer[0].data;
    sphere = 0;
    if (data == 0) {
        return;
    }
    events = data->event;
    cur = ap->frame + 0x888888p-29f;
    prev = ap->prevFrame + 0x888888p-29f;
    if (cur == prev) {
        prev = prev - 1;
    }
    for (i = 0; i < data->eventCount; i++) {
        attr = (u64)events[i].attrLo + ((u64)events[i].attrHi << 32);
        if ((s32)(attr & 1)) {
            begin = events[i].frame;
            arg = events[i].arg;
            sphere = (s32)(attr >> 32) & 1;
            shape = events[i].shape;
            begins++;
        }
        if (attr & 2) {
            ends++;
            end = events[i].frame;
            if (begins == ends) {
                hit->hitCount++;
                if (hit->hitIndex < 0) {
                    if (!(cur < begin) && prev < end) {
                        BobjAnimShape * __ptr32 __uptr s = (BobjAnimShape * __ptr32 __uptr )((u32 * __ptr32 __uptr )data + shape);

                        hit->x = s->x;
                        hit->y = s->y;
                        hit->z = s->z;
                        hit->r0 = s->r0 * hit->scale;
                        hit->r1 = s->r1 * hit->scale;
                        hit->r2 = s->r2 * hit->scale;
                        hit->hitIndex = ends - 1;
                        hit->nodeMask = arg;
                        hit->sphere = sphere;
                    }
                }
            }
        }
    }
    if (hit->hitCount > 0 && hit->hitIndex < 0) {
        hit->hitIndex = -1;
        for (i = 0; i < data->eventCount; i++) {
            attr = (u64)events[i].attrLo + ((u64)events[i].attrHi << 32);
            if ((s32)(attr & 1)) {
                if (cur < events[i].frame) {
                    break;
                }
                hit->hitIndex--;
            }
        }
    }
    n = 0;
    for (i = 0; i < data->eventCount; i++) {
        if (prev > 0) {
            if (cur < events[i].frame) {
                continue;
            }
            if (!(prev < events[i].frame)) {
                continue;
            }
        } else {
            if (cur < events[i].frame) {
                continue;
            }
            if (events[i].frame < prev) {
                continue;
            }
        }
        if (n >= 8) {
            continue;
        }
        attr = (u64)events[i].attrLo + ((u64)events[i].attrHi << 32);
        for (k = 0; k < n; k++) {
            if (hit->event[k] == attr) {
                hit->eventArg[k] |= events[i].arg;
                break;
            }
        }
        if (k == n) {
            hit->event[n] = attr;
            hit->eventArg[n] = events[i].arg;
            n++;
        }
    }
    hit->eventCount = n;
    if (BtlObjAnim_TestEvent(obj, 0x400000000)) {
        hit->node = BtlObjAnim_MaskToNode(BtlObjAnim_GetEventArg(obj, 0x400000000));
    }
}


void BtlObjAnim_SetStep(BobjObj *obj, f32 step) {
    obj->anim.step = step;
}



void BtlObjAnim_Play(BobjObj *obj, s32 layer, s32 anim, s32 reset) {
    s32 size;
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;
    BobjAnimLayer * __ptr32 __uptr l;
    BobjAnim * __ptr32 __uptr data;
    BobjWork * __ptr32 __uptr work;

    work = obj->work;
    if (layer == 0) {
        l = &ap->layer[0];
        l->data = BtlObjAnim_Load(obj, work->layer[0], anim, &size);
    } else {
        data = BtlObjAnim_Load(obj, work->layer[1], anim, &size);
        l = &obj->anim.layer[1];
        l->data = data;
    }
    if (l->data == 0) {
        return;
    }
    ap->manual = 1;
    l->id = anim;
    l->length = l->data->length;
    if (layer == 0) {
        obj->hit.node = 3;
        if (reset != 0) {
            ap->frame = 0x0p0f;
            ap->prevFrame = 0x0p0f;
        } else {
            if (ap->frame > l->length) {
                ap->frame = l->length;
            }
            if (ap->prevFrame > l->length) {
                ap->prevFrame = l->length;
            }
        }
    }
    memset(l->cursor, 0, sizeof(l->cursor));
    if (obj->work->retarget != 0) {
        BtlObjAnim_Retarget(l->data, obj, obj, 0, 1);
    }
}


void BtlObjAnim_PlayFrom(BobjObj *obj, BobjObj *other, s32 anim, s32 useTable) {
    s32 size;
    BobjAnimPlayer * __ptr32 __uptr ap;
    BobjAnim * __ptr32 __uptr data;

    ap = &obj->anim;
    ap->layer[0].data = BtlObjAnim_Load(other, obj->work->layer[0], anim, &size);
    obj->hit.node = 3;
    data = ap->layer[0].data;
    if (data != 0) {
        ap->manual = 1;
        ap->layer[0].id = anim;
        ap->layer[0].length = data->length;
        ap->frame = 0x0p0f;
        ap->prevFrame = 0x0p0f;
        memset(ap->layer[0].cursor, 0, sizeof(ap->layer[0].cursor));
        BtlObjAnim_Retarget(ap->layer[0].data, obj, other, useTable, 0);
    }
}


typedef struct BobjLayerBuf {
    u8 b[0xC000];
} BobjLayerBuf;


void BtlObjAnim_PromoteLayer(BobjObj *obj) {
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;

    *(BobjLayerBuf * __ptr32 __uptr )ap->layer[0].data = *(BobjLayerBuf * __ptr32 __uptr )ap->layer[1].data;
    ap->layer[0].id = ap->layer[1].id;
    ap->layer[0].length = ap->layer[1].length;
    ap->frame = 0x0p0f;
    ap->prevFrame = 0x0p0f;
    memset(ap->layer[0].cursor, 0, sizeof(ap->layer[0].cursor));
}


void BtlObjAnim_PlayAuto(BobjObj *obj, s32 anim, s32 mode) {
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;
    s32 m;

    if (anim >= 0x19E) {
        return;
    }
    if (anim < 0) {
        return;
    }
    BtlObjAnim_Play(obj, 0, anim, 1);
    m = ap->layer[0].data != 0 ? mode : 0;
    ap->manual = 0;
    ap->mode = m;
}





static int BtlObjAnim_ModelDataUsable(BobjAnim *data) {
    int i;
    if (data == 0 || data->length == 0 || data->length > 0x1000) {
        return 0;
    }
    for (i = 0; i < 71; i++) {
        u32 off = data->track[i];
        BobjTrack * __ptr32 __uptr trk;
        if (off == 0) {
            continue;
        }
        if (off > 0x3FFF) {
            return 0;
        }
        trk = ((BobjTrack * __ptr32 __uptr )((u16 * __ptr32 __uptr )(data) + (off) * 2));
        if ((trk->flags & ~1u) != 0 || trk->count == 0 || trk->count > 0x400) {
            return 0;
        }
        return 1;
    }
    return 0;
}


void BtlObjAnim_PlayModel(BobjObj *obj, s32 anim, s32 mode) {
    BobjMdl * __ptr32 __uptr mdl = &obj->mdl;
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;

    if (anim >= 8) {
        return;
    }
    if (anim >= 0) {
        ap->layer[0].data = mdl->modelAnims[anim];

        if(anim==7&&!BtlObjAnim_ModelDataUsable(ap->layer[0].data)&&BtlObjAnim_ModelDataUsable(mdl->modelAnims[0]))ap->layer[0].data=mdl->modelAnims[0];

        if (!BtlObjAnim_ModelDataUsable(ap->layer[0].data)) {
            ap->layer[0].data = 0;
            ap->mode = 0;
        } else {
            ap->layer[0].id = anim;
            ap->frame = 0x0p0f;
            ap->prevFrame = 0x0p0f;
            ap->layer[0].length = ap->layer[0].data->length;
            ap->mode = mode;
            memset(ap->layer[0].cursor, 0, sizeof(ap->layer[0].cursor));
        }
    }
}


void BtlObjAnim_Step(BobjObj *obj) {
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;

    switch (ap->mode) {
    case 1:
        ap->prevFrame = ap->frame;
        ap->frame = ap->frame + ap->step;
        if (ap->layer[0].length <= ap->frame) {
            ap->mode = 0;
            ap->frame = ap->layer[0].length;
            ap->prevFrame = ap->layer[0].length;
        }
        break;
    case 0:
        break;
    case 2:
        ap->prevFrame = ap->frame;
        ap->frame = ap->frame + ap->step;
        if (ap->layer[0].length <= ap->frame) {
            ap->frame = 0x0p0f;
            ap->prevFrame = 0x0p0f;
        }
        break;
    }
}


s32 BtlObjAnim_TestEvent(BobjObj *obj, u64 mask) {
    u64 bits = 0;
    s32 i;

    for (i = 0; i < obj->hit.eventCount; i++) {
        bits |= obj->hit.event[i] & mask;
    }
    return bits != 0;
}


u32 BtlObjAnim_GetEventArg(BobjObj *obj, u64 mask) {
    u32 arg = 0;
    s32 i;

    for (i = 0; i < obj->hit.eventCount; i++) {
        if (obj->hit.event[i] & mask) {
            arg |= obj->hit.eventArg[i];
        }
    }
    return arg;
}


s32 BtlObjAnim_MaskToNode(u32 mask) {
    if (mask & 1) {
        return 3;
    }
    if (mask & 2) {
        return 4;
    }
    if (mask & 4) {
        return 10;
    }
    if (mask & 8) {
        return 11;
    }
    if (mask & 0x40) {
        return 0x13;
    }
    if (mask & 0x80) {
        return 0x14;
    }
    if (mask & 0x100) {
        return 0x15;
    }
    if (mask & 0x10) {
        return 0xE;
    }
    if (mask & 0x20) {
        return 0xF;
    }
    if (mask & 0x200) {
        return 0x21;
    }
    if (mask & 0x400) {
        return 0x22;
    }
    if (mask & 0x800) {
        return 0x23;
    }
    if (mask & 0x1000) {
        return 0x2E;
    }
    if (mask & 0x2000) {
        return 0x40;
    }
    if (mask & 0x4000) {
        return 0x41;
    }
    if (mask & 0x8000) {
        return 0;
    }
    if (mask & 0x10000) {
        return 0x1F;
    }
    if (mask & 0x20000) {
        return 0x2D;
    }
    if (mask & 0x40000) {
        return 0x36;
    }
    return 0;
}





s32 BtlObjAnim_QueryEvent(BobjObj *obj, u64 mask, s32 layer, u32 what) {
    BobjAnimPlayer * __ptr32 __uptr ap = &obj->anim;
    s32 first = -1;
    s32 next = -1;
    s32 last = -1;
    u32 firstArg = 0;
    u32 nextArg = 0;
    BobjAnim * __ptr32 __uptr data = ap->layer[layer].data;
    u32 lastArg = 0;
    s32 count = 0;
    s32 ahead = 0;
    s32 reached = 0;
    BobjAnimEvent * __ptr32 __uptr ev;
    s32 i;

    if (data == 0) {
        return 0;
    }
    {
    BobjAnimEvent * __ptr32 __uptr events = data->event;
    for (i = 0; i < data->eventCount; i++) {
        if (((u64)events[i].attrLo + ((u64)events[i].attrHi << 32)) & mask) {
            if (first < 0) {
                first = events[i].frame;
                firstArg = events[i].arg;
            }
            if (next < 0) {
                if (ap->frame < (f32)events[i].frame) {
                    next = events[i].frame;
                    nextArg = events[i].arg;
                }
            }
            last = events[i].frame;
            count++;
            lastArg = events[i].arg;
            if (ap->frame < (f32)last) {
                ahead++;
            }
            if ((f32)last <= ap->frame) {
                reached++;
            }
        }
    }
    }
    switch (what) {
    case 0:
        return first;
    case 1:
        return next;
    case 2:
        return last;
    case 3:
        return count;
    case 4:
        return ahead;
    case 5:
        return reached;
    case 6:
        return firstArg;
    case 7:
        return nextArg;
    case 8:
        return lastArg;
    }
    return 0;
}


s32 BtlObjAnim_GetMode(BobjObj *obj) {
    return obj->anim.mode;
}


s32 BtlObjBody_Exists(BobjObj *obj) {
    if (obj->mdl.body == 0) {
        return 0;
    }
    return obj->type == 0;
}


void BtlObjBody_Swap(BobjBody *body) {
    if (!(Battle_GetWork()->flags & 0x100)) {
        s32 old = body->index;

        body->cur = &body->sphere[old];
        body->prev = &body->sphere[old ^ 1];
        body->index = old ^ 1;
    }
}


void BtlObjObb_SetMtx(BobjObb *box, Mtx44 *m) {
    Mtx_Copy(&box->mtx, m);
    box->axis[0].x = box->mtx.m[0][0];
    box->axis[0].y = box->mtx.m[0][1];
    box->axis[0].z = box->mtx.m[0][2];
    box->axis[1].x = box->mtx.m[1][0];
    box->axis[1].y = box->mtx.m[1][1];
    box->axis[1].z = box->mtx.m[1][2];
    box->axis[2].x = box->mtx.m[2][0];
    box->axis[2].y = box->mtx.m[2][1];
    box->axis[2].z = box->mtx.m[2][2];
    box->center.x = box->mtx.m[3][0];
    box->center.y = box->mtx.m[3][1];
    box->center.z = box->mtx.m[3][2];
    Mtx_MulVec4(&box->world[0], &box->mtx, &box->local[0]);
    Mtx_MulVec4(&box->world[1], &box->mtx, &box->local[1]);
    Mtx_MulVec4(&box->world[2], &box->mtx, &box->local[2]);
    Mtx_MulVec4(&box->world[3], &box->mtx, &box->local[3]);
    Mtx_MulVec4(&box->world[4], &box->mtx, &box->local[4]);
    Mtx_MulVec4(&box->world[5], &box->mtx, &box->local[5]);
    Mtx_MulVec4(&box->world[6], &box->mtx, &box->local[6]);
    Mtx_MulVec4(&box->world[7], &box->mtx, &box->local[7]);
}


void BtlObjBody_SetCenter(Vec4 *dst, Vec4 *src) {
    Vec4_Copy(dst, src);
}



void BtlObjBody_UpdateSphere(BobjObj *obj, BobjBody *body) {
    BobjSphere * __ptr32 __uptr s = body->cur;
    BobjPart * __ptr32 __uptr part;
    f32 y;

    part = BtlObj_GetNode_a(obj, 0);
    if (part != 0) {
        y = part->mtx.m[3][1];
        Vec4_Copy(&s->center, (Vec4 * __ptr32 __uptr )part->mtx.m[3]);
        part = BtlObj_GetNode_a(obj, 0x11);
        if (part != 0) {
            s->radius = body->radius;
            s->radiusSq = body->radius * body->radius;
            s->center.y = part->mtx.m[3][1] - 0x999999p-23f;
            if (y - 0x999999p-23f < s->center.y + s->radius) {
                s->center.y = y - s->radius - 0x999999p-23f;
            }
        }
    }
}


void BtlObjBody_UpdateParts(BobjBody *body) {
    Vec4 local;
    Vec4 center;
    Mtx44 m;
    BobjBodyPart * __ptr32 __uptr part;

    part = body->parts;
    StgAabb_SetEmpty(&body->box);
    StgAabb_SetEmpty(&body->centerBox);
    for (;;) {
        Vec3_Sub(&local, &part->offset, &part->bone->origin);
        Mtx_MulVec4(&center, &part->part->mtx, &local);
        Mtx_Copy(&m, &part->part->mtx);
        Vec4_Copy((Vec4 * __ptr32 __uptr )m.m[3], &center);
        BtlObjObb_SetMtx(&part->box, &m);
        BtlObjBody_SetCenter(&part->center, (Vec4 * __ptr32 __uptr )m.m[3]);
        ColBox_AddPoint(&body->box, &part->box.world[0]);
        ColBox_AddPoint(&body->box, &part->box.world[1]);
        ColBox_AddPoint(&body->box, &part->box.world[2]);
        ColBox_AddPoint(&body->box, &part->box.world[3]);
        ColBox_AddPoint(&body->box, &part->box.world[4]);
        ColBox_AddPoint(&body->box, &part->box.world[5]);
        ColBox_AddPoint(&body->box, &part->box.world[6]);
        ColBox_AddPoint(&body->box, &part->box.world[7]);
        ColBounds_AddSphere(&body->centerBox, &part->center);
        if (part->flags & 1) {
            break;
        }
        part++;
    }
}


void BtlObjBody_Init(BobjObj *obj) {
    BobjBody * __ptr32 __uptr body = &obj->body;
    BobjMdl * __ptr32 __uptr mdl = &obj->mdl;
    BobjParam * __ptr32 __uptr param = mdl->param;



    memset(body, 0, sizeof(BobjBody));
    body->size[0] = mdl->model->size[0];
    body->size[1] = mdl->model->size[1];
    body->size[2] = mdl->model->size[2];
    body->size[3] = mdl->model->size[3];
    if (param != 0) {
        if (param->radius <= 0x0p0f) {
            body->radius = body->size[3] + body->size[3];
        } else {
            body->radius = param->radius;
        }
    } else {
        body->radius = 0x833333p-21f;
    }
    if (BtlObjBody_Exists(obj)) {
        body->unkA0 = mdl->body->unk04;
        body->unkB8 = 0x833333p-21f;
        body->parts = mdl->body->part;
        body = (BobjBody * __ptr32 __uptr )body->parts;
        for (;;) {
            ((BobjBodyPart * __ptr32 __uptr )body)->part = BtlObj_GetNode_a(obj, ((BobjBodyPart * __ptr32 __uptr )body)->node);
            ((BobjBodyPart * __ptr32 __uptr )body)->bone = BtlObj_FindBound_a(obj, ((BobjBodyPart * __ptr32 __uptr )body)->node);
            if (((BobjBodyPart * __ptr32 __uptr )body)->flags & 1) {
                break;
            }
            body = (BobjBody * __ptr32 __uptr )(((BobjBodyPart * __ptr32 __uptr )body) + 1);
        }
        BtlObjBody_Reset(obj);
    }


    Port_GiantBodyDimensions(obj);

}



s32 BtlObjBody_Update(BobjObj *obj, s32 parts) {
    if (BtlObjBody_Exists(obj)) {
        if (parts == 0) {
            BtlObjBody_UpdateSphere(obj, &obj->body);
        } else {
            BtlObjBody_UpdateParts(&obj->body);

            Port_GiantBodyBoxes(obj);

        }
    }
}



void BtlObjBody_BeginFrame(BobjObj *obj) {
    if (BtlObjBody_Exists(obj)) {
        BobjWork * __ptr32 __uptr work = obj->work;

        if (work != 0) {
            u32 contact = work->contact;

            work->contact = 0;
            work->prevContact = contact;
        }
        BtlObjBody_Swap(&obj->body);
    }
}


void BtlObjBody_Reset(BobjObj *obj) {
    if (BtlObjBody_Exists(obj)) {
        BobjBody * __ptr32 __uptr body = &obj->body;
        s32 old = body->index;

        body->reset = 1;
        body->index = old ^ 1;
        body->prev = &body->sphere[old];
        body->cur = &body->sphere[body->index];
    }
}


void BtlObjBody_Warp(BobjObj *obj, Vec4 *pos) {
    if (BtlObjBody_Exists(obj)) {
        Vec4_Copy(&obj->body.sphere[0].center, pos);
        Vec4_Copy(&obj->body.sphere[1].center, pos);
        BtlObjBody_Reset(obj);
    }
}




void Port_StorySyncHeldBody(BobjObj*obj){
 Vec4 center;
 if(!obj||!BtlObjBody_Exists(obj))return;
 BtlObjBody_BeginFrame(obj);BtlObjBody_Update(obj,0);
 Vec4_Copy(&center,&obj->body.cur->center);
 BtlObjBody_Warp(obj,&center);
}




void BtlObjHit_BuildVolumes(BobjObj *obj) {
    BobjAabb box;
    Vec4 offset;
    Vec4 center;
    Mtx44 m;
    BobjHit * __ptr32 __uptr hit;
    BobjWork * __ptr32 __uptr work;
    s32 i;
    BobjPart * __ptr32 __uptr part;

    hit = &obj->hit;
    work = obj->work;
    BtlObjBody_Update(obj, 1);
    if (work == 0) {
        return;
    }
    work->atkSphereCount = 0;
    work->atkObbCount = 0;
    work->contact &= 0xFFFFFF;

    {

        s32 id = *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )obj + 0x10);
        if (Port_BodyObjectValid(id)) {
            gPortBodyTouch[id] = 0;
        }
    }

    StgAabb_SetEmpty(&work->atkBox);
    if (obj->hit.hitIndex < 0) {
        return;
    }
    for (i = 0; i < 19; i++) {
        if ((1 << i) & hit->nodeMask) {
            part = BtlObj_GetNodeByCode_a(obj, i);
            if (hit->sphere == 1) {
                offset.x = hit->x;
                offset.y = hit->y;
                offset.z = hit->z;
                offset.w = 0x800000p-23f;
                Mtx_MulVec4(&center, &part->mtx, &offset);
                ({ __auto_type __r2l1 = (hit->r0

                    * Port_GiantScale(obj)); __auto_type __r2l2 = (&center); __auto_type __r2l3 = (&work->atkSphere[work->atkSphereCount]); ColSphere_Set(__r2l3, __r2l2, __r2l1); });
                ColBounds_OfSphere(&box, &work->atkSphere[work->atkSphereCount]);
                work->atkSphereCount++;
                ColBox_AddPointKeepW(&work->atkBox, box.min);
                ColBox_AddPointKeepW(&work->atkBox, box.max);
            } else {
                offset.x = hit->x;
                offset.y = hit->y;
                offset.z = hit->z;
                offset.w = 0x800000p-23f;
                Mtx_MulVec4(&center, &part->mtx, &offset);
                Mtx_Copy(&m, &part->mtx);
                Vec4_Copy((Vec4 * __ptr32 __uptr )m.m[3], &center);

                {f32 f=Port_GiantScale(obj);int a,b;
                 for(a=0;a<3;a++)for(b=0;b<3;b++)m.m[a][b]/=f;
                 ColObb_Init(&work->atkObb[work->atkObbCount], &center, hit->r0*f, hit->r1*f, hit->r2*f);}



                ColObb_Update(&work->atkObb[work->atkObbCount], &m);
                ColBounds_OfObb(&box, &work->atkObb[work->atkObbCount]);
                work->atkObbCount++;
                ColBox_AddPointKeepW(&work->atkBox, box.min);
                ColBox_AddPointKeepW(&work->atkBox, box.max);
            }
        }
    }
}



void BtlObjPose_GetNodeMtx(BobjObj *obj, Mtx44 *out, BobjPart *part) {
    Quat q;
    BobjLook * __ptr32 __uptr look = &obj->look;

    if (obj->type == 0) {
        switch (part->id) {
        case 2:
            Quat_Mul(&q, &look->node2, &part->rot);
            break;
        case 0x2E:
            Quat_Slerp(&q, &part->rot, &obj->look.node2E, look->weight2E);
            break;
        case 0x2F:
            Quat_Slerp(&q, &part->rot, &obj->look.node2F, look->weight2F);
            break;
        case 0x31:

            {extern int Port_StoryObjectJawQ12(void*),BtlObjMdl_HasJaw(BobjObj*);int q12=Port_StoryObjectJawQ12(obj);
             if(q12>0&&BtlObjMdl_HasJaw(obj)){Quat_FromAxisAngle(&q,1,0,0,q12/0x800000p-11f);break;}}

            if (BtlObj_IsJawActive_a(obj)) {
                BtlObj_GetJawRot_a(obj, &q);
            } else {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&part->rot);
            }
            break;
        default:
            Vec4_Copy((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&part->rot);
            break;
        }
        Quat_ToMtx(out, &q);
    } else {
        Vec4_Copy((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&part->rot);
        Quat_ToMtx(out, &q);
    }
}


void BtlObjXf_Reset(BobjObj *obj) {
    BobjXf * __ptr32 __uptr xf = &obj->xf;

    obj->xf.same = 0;
    Vec4_Copy(&xf->pos, &D_002EC2C0);
    Vec4_Copy(&obj->xf.rot, &D_002EC2C0);
    xf->scale = 0x800000p-23f;
    BtlObjXf_Update(obj);
    Vec4_Copy(&obj->xf.rootPos, &xf->pos);
}



void BtlObjXf_Update(BobjObj *obj) {
    Vec4 * __ptr32 __uptr rot = &obj->xf.rot;
    BobjXf * __ptr32 __uptr xf = &obj->xf;
    Vec4 * __ptr32 __uptr mtxRot = &obj->xf.mtxRot;
    Vec4 * __ptr32 __uptr mtxPos = &obj->xf.mtxPos;
    f32 scale = xf->scale;

    Port_GiantBodyDimensions(obj);

    Mtx44 * __ptr32 __uptr mtx;
    s32 changed;

    changed = memcmp(rot, mtxRot, sizeof(Vec4)) != 0;
    obj->xf.pos.w = 0x800000p-23f;
    obj->xf.rot.w = 0x0p0f;
    Vec4_Copy(mtxPos, &xf->pos);
    Vec4_Copy(mtxRot, rot);
    mtx = &obj->xf.mtx;
    xf->mtxRot.y += 0xc90fdap-22f;
    if (0xc90fdap-22f < xf->mtxRot.y) {
        xf->mtxRot.y -= 0xc90fdap-21f;
    }
    Vu0Cur_LoadIdentity();
    Vu0Cur_ScaleDiagUniform(scale);
    Vu0Cur_RotateZXY(mtxRot);
    Vu0Cur_Translate(mtxPos);
    Vu0Cur_StoreMtx(mtx);
    Mtx_InverseRT(&obj->xf.inv, mtx);
    obj->xf.same = ~changed;
}


void BtlObjXf_SetMtx(BobjObj *obj, Mtx44 *m) {
    Mtx44 * __ptr32 __uptr dst = &obj->xf.mtx;

    Mtx_Copy(dst, m);
    Mtx_InverseRT(&obj->xf.inv, dst);
}




static BobjObj* __ptr32 __uptr sStoryBodyObj;static BobjLook sStoryBodyLook;
static Vec4 sStoryBodyPos[71];static Quat sStoryBodyRot[71];
static unsigned char sStoryBodyValid[71];

void Port_StoryCaptureBodyPose(void*raw,void*bottomOut){
 BobjObj* __ptr32 __uptr obj=raw;int i;float bottom=(-0xc9f2c9p76f);memset(sStoryBodyValid,0,sizeof(sStoryBodyValid));sStoryBodyObj=obj;sStoryBodyLook=obj->look;
 for(i=0;i<71;i++){BobjPart* __ptr32 __uptr p=BtlObj_GetNode_a(obj,i);if(!p)continue;
  sStoryBodyPos[i]=p->pos;sStoryBodyRot[i]=p->rot;sStoryBodyValid[i]=1;
  if(p->mtx.m[3][1]>bottom)bottom=p->mtx.m[3][1];}
 *(float* __ptr32 __uptr )bottomOut=bottom;
}
void Port_StoryMoveCapturedBody(int id,const Vec4*d){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);int j;float v[3]={d->x,d->y,d->z};if(o!=sStoryBodyObj||!sStoryBodyValid[0])return;for(j=0;j<3;j++){float a=v[0]*o->xf.inv.m[0][j]+v[1]*o->xf.inv.m[1][j]+v[2]*o->xf.inv.m[2][j];((&sStoryBodyPos[0].x)[j])+=a;}BtlObjPose_CalcMatrices(o);}
static void st_restore_body_pose(BobjObj*obj){
 int i;extern int Port_StoryYamchaCorpseActive(void);
 if(obj!=sStoryBodyObj)return;
 if(!Port_StoryYamchaCorpseActive()){extern int Port_StoryYamchaPosePending(void);if(!Port_StoryYamchaPosePending())sStoryBodyObj=0;return;}
 obj->look=sStoryBodyLook;
 for(i=0;i<71;i++)if(sStoryBodyValid[i]){BobjPart* __ptr32 __uptr p=BtlObj_GetNode_a(obj,i);if(p){p->pos=sStoryBodyPos[i];p->rot=sStoryBodyRot[i];}}
}

typedef struct BobjStoryStillPose {BobjObj* __ptr32 __uptr obj;int actor;BobjLook look;Vec4 pos[71];Quat rot[71];unsigned char valid[71];} BobjStoryStillPose;
static BobjStoryStillPose sStoryStillPose[2];
void Port_StoryClearStillBodyPoses(void){memset(sStoryStillPose,0,sizeof(sStoryStillPose));}
void Port_StoryCaptureStillBodyPose(void*raw,int actor){
 BobjObj* __ptr32 __uptr obj=raw;BobjStoryStillPose* __ptr32 __uptr slot=0;int i;
 if(!obj||actor<0||actor>=32)return;
 for(i=0;i<2;i++)if(sStoryStillPose[i].obj==obj||sStoryStillPose[i].obj==0){slot=&sStoryStillPose[i];if(slot->obj==obj)break;}
 if(!slot)return;
 memset(slot->valid,0,sizeof(slot->valid));slot->obj=obj;slot->actor=actor;slot->look=obj->look;
 for(i=0;i<71;i++){BobjPart* __ptr32 __uptr p=BtlObj_GetNode_a(obj,i);if(!p)continue;slot->pos[i]=p->pos;slot->rot[i]=p->rot;slot->valid[i]=1;}
}
static void st_restore_still_body_pose(BobjObj*obj){
 int i,j;extern int Port_StoryStillPoseActive(int);
 for(i=0;i<2;i++)if(sStoryStillPose[i].obj==obj){BobjStoryStillPose* __ptr32 __uptr slot=&sStoryStillPose[i];
  if(!Port_StoryStillPoseActive(slot->actor)){memset(slot,0,sizeof(*slot));continue;}
  obj->look=slot->look;for(j=0;j<71;j++)if(slot->valid[j]){BobjPart* __ptr32 __uptr p=BtlObj_GetNode_a(obj,j);if(p){p->pos=slot->pos[j];p->rot=slot->rot[j];}}return;
 }
}


void BtlObjPose_CalcMatrices(BobjObj *obj) {
    Mtx44 local;
    BobjXf * __ptr32 __uptr xf = &obj->xf;
    BobjBone * __ptr32 __uptr bone = obj->mdl.nodes;
    BobjPart * __ptr32 __uptr part;
    s32 done;

    st_restore_body_pose(obj);
    st_restore_still_body_pose(obj);


    Vu0Cur_ResetStack();
    Vu0Cur_LoadMtx(&obj->xf.mtx);
    while (1) {
        part = BtlObj_GetNode_a(obj, bone->id);
        Vu0Cur_Push();
        Vu0Cur_StoreMtx(&part->parent);
        BtlObjPose_GetNodeMtx(obj, &local, part);

        {
            extern int Port_StoryNodeHidden(void *obj, int node);
            if (Port_StoryNodeHidden(obj, bone->id)) {
                s32 r_, c_;
                for (r_ = 0; r_ < 3; r_++) for (c_ = 0; c_ < 3; c_++) local.m[r_][c_] *= 0x83126ep-33f;
            }
        }

        Vec3_Copy((Vec4 * __ptr32 __uptr )local.m[3], &part->pos);
        Mtx_Mul(&part->mtx, &part->parent, &local);
        Vu0Cur_LoadMtx(&part->mtx);
        if (bone->pop != 0) {
            Vu0Cur_PopN(bone->pop);
        }
        if (bone->last != 0) {
            break;
        } else {
        bone = (BobjBone * __ptr32 __uptr )((u8 * __ptr32 __uptr )bone + bone->next);
        }
    }
end:
    ({ __auto_type __r2l4 = ((Vec4 * __ptr32 __uptr )BtlObj_GetNode_a(obj, 0)->mtx.m[3]); __auto_type __r2l5 = (&xf->rootPos); Vec4_Copy(__r2l5, __r2l4); });

    {
        extern char *getenv(const char *);extern void Port_Dbg3(const char *, int, int, int, int);
        static int dump = -1, n;static void * __ptr32 __uptr seen[32];static int calls[32];int k;
        if (dump < 0) dump = getenv("BT3_STORY_NODE_DUMP") != 0;
        if (dump) {for (k = 0; k < n && seen[k] != (void * __ptr32 __uptr )obj; k++);
         if (k == n && n < 32) {seen[n] = obj;calls[n++] = 0;}
         if (k < 32 && ++calls[k] == 400) {BobjBone * __ptr32 __uptr b = obj->mdl.nodes;Vec4 * __ptr32 __uptr r = (Vec4 * __ptr32 __uptr )BtlObj_GetNode_a(obj, 0)->mtx.m[3];
          while (1) {BobjPart * __ptr32 __uptr q = BtlObj_GetNode_a(obj, b->id);Vec4 * __ptr32 __uptr p = (Vec4 * __ptr32 __uptr )q->mtx.m[3];
           Port_Dbg3("story node", k | b->id << 8 | b->pop << 20, (int)((p->x - r->x) * 0xc80000p-17f), (int)((p->y - r->y) * 0xc80000p-17f), (int)((p->z - r->z) * 0xc80000p-17f));
           if (b->last != 0) break;b = (BobjBone * __ptr32 __uptr )((u8 * __ptr32 __uptr )b + b->next);}}}
    }

}


s32 BtlObj_HasWork(BobjObj *obj) {
    return obj->work != 0;
}


BobjFlash *BtlObjFlash_Get(BobjObj *obj) {
    if (BtlObj_HasWork(obj)) {
        return &obj->work->flash;
    }
    return 0;
}


void BtlObjFlash_Clear(BobjObj *obj) {
    if (BtlObj_HasWork(obj)) {
        ({ __auto_type __r2l6 = (sizeof(BobjFlash)); __auto_type __r2l7 = (BtlObjFlash_Get(obj)); memset(__r2l7, 0, __r2l6); });
    }
}


void BtlObjFlash_Reset(BobjObj *obj) {
    BtlObjFlash_Clear(obj);
}


s32 BtlObjFlash_Start(BobjObj *obj, s32 kind) {
    BobjFlash * __ptr32 __uptr flash = BtlObjFlash_Get(obj);

    if (flash == 0) {
        return 0;
    }
    flash->time = 0xccccccp-26f;
    switch (kind) {
    case 0:
        Vec4_Set(&flash->color, 0xff0000p-16f, 0xff0000p-16f, 0x0p0f, 0x800000p-18f);
        break;
    case 1:
        Vec4_Set(&flash->color, 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x800000p-18f);
        break;
    case 2:
        Vec4_Set(&flash->color, 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0xc00000p-17f);
        break;
    default:
        Vec4_Set(&flash->color, 0xff0000p-16f, 0xff0000p-16f, 0x0p0f, 0x800000p-18f);
        break;
    }
    return 1;
}


s32 BtlObjFlash_Step(BobjObj *obj) {
    BobjFlash * __ptr32 __uptr flash = BtlObjFlash_Get(obj);

    if (flash == 0) {
        return 0;
    }
    flash->time -= 0x888888p-28f;
    if (flash->time < 0x0p0f) {
        flash->time = 0x0p0f;
    }
    return 1;
}


s32 BtlObjFlash_GetColor(BobjObj *obj, Vec4 *color, f32 *alpha) {
    BobjFlash * __ptr32 __uptr flash = BtlObjFlash_Get(obj);
    s32 result;

    if (flash == 0) {
        return 0;
    }
    *alpha = flash->time / 0xccccccp-26f * flash->color.w * 0x800000p-30f;
    Vec4_Copy(color, &flash->color);
    result = 1;
    if (flash->time <= 0x0p0f) {
        result = 0;
    }
    return result;
}


s32 BtlObjFade_Step(BobjObj *obj) {
    BobjFlash * __ptr32 __uptr flash = BtlObjFlash_Get(obj);

    if (flash == 0) {
        return 0;
    }
    if (obj->flags & 0x40000) {
        flash->fade += 0xccccccp-27f;
        if (0x800000p-23f < flash->fade) {
            flash->fade = 0x800000p-23f;
        }
    } else {
        flash->fade -= 0xccccccp-27f;
        if (flash->fade < 0x0p0f) {
            flash->fade = 0x0p0f;
        }
    }
    return 1;
}


s32 BtlObjFade_Get(BobjObj *obj, f32 *out) {
    BobjFlash * __ptr32 __uptr flash = BtlObjFlash_Get(obj);

    if (flash == 0) {
        return 0;
    }
    *out = flash->fade;
    if (flash->fade != 0x0p0f) {
        return 1;
    }
    return 0;
}


void BtlObj_SetUnkB30(BobjObj *obj, s32 value) {
    obj->unkB30 = value;
}


void BtlObjFace_Reset(BobjFace *face, s32 keep) {
    face->talkEnd = 0x0p0f;
    face->shape = 0;
    face->talkTime = 0x0p0f;
    face->talkCount = 0;
    face->talkKeys = 0;
    face->talkLoops = 0;
    if (keep == 0) {
        face->mode = 0;
        face->unk28 = 0;
        face->unk44 = 0x0p0f;
        face->unk48 = 0x0p0f;
        face->unk42 = 0;
        face->unk40 = 0;
        face->unk3C = 0;
        Vec4_Set(&face->jaw, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    }
    face->step = 0x800000p-22f;
}


s32 BtlObjMdl_HasLipTrack(BobjMdl *mdl, u32 index) {
    if (index < 100 && mdl->lip[index] != 0) {
        return 1;
    }
    return 0;
}


void BtlObjMdl_CopyTexAlpha(BobjMdl *mdl, BobjTexTable *src, BobjTexTable *dst) {
    BobjTexTable * __ptr32 __uptr hdr = dst;
    u8 * __ptr32 __uptr from;
    u8 * __ptr32 __uptr to;
    u32 i;
    s32 j;



    if (!mdl || !mdl->model || !src || !dst || !src->rec || mdl->model->faceTex >= src->count) return;
    Res_RelocateOffsets(&hdr, dst, dst);



    from = *(u8 * __ptr32 __uptr * __ptr32 __uptr )(src->rec + mdl->model->faceTex * 0x40 + 0x3C);

    if (!from || !hdr || !hdr->rec || hdr->count > 4096) return;

    from += 0x60;
    for (i = 0; i < hdr->count; i++) {
        to = *(u8 * __ptr32 __uptr * __ptr32 __uptr )(hdr->rec + i * 0x40 + 0x3C);

        if (!to) continue;

        to += 0x60;
        for (j = 0; j < 16; j++) {
            to[j * 4 + 3] = from[j * 4 + 3];
        }
    }
}


s32 BtlObjMdl_HasJaw(BobjObj *obj) {
    return (obj->mdl.model->flags & 0xC00000) != 0;
}


void BtlObjFace_PickJawKeys(BobjObj *obj, BobjFace *face) {
    if (!BtlObjMdl_HasJaw(obj)) {
        return;
    }
    if (obj->mdl.model->flags & 0x400000) {
        switch (Port_Rand() % 4) {
        case 0:
            face->jawKeys = D_002C6D58;
            break;
        case 1:
            face->jawKeys = D_002C6D98;
            break;
        case 2:
            face->jawKeys = D_002C6DD8;
            break;
        default:
            face->jawKeys = D_002C6E18;
            break;
        }
    } else {
        switch (Port_Rand() % 4) {
        case 0:
            face->jawKeys = D_002C6C58;
            break;
        case 1:
            face->jawKeys = D_002C6C98;
            break;
        case 2:
            face->jawKeys = D_002C6CD8;
            break;
        default:
            face->jawKeys = D_002C6D18;
            break;
        }
    }
}


void BtlObjFace_Nop(BobjFace *face) {
}


void BtlObjFace_Init(BobjObj *obj, BobjFace *face) {
    BobjMdl * __ptr32 __uptr mdl = &obj->mdl;

    BtlObjMdl_CopyTexAlpha(mdl, mdl->faceTex, mdl->eyeTex);
    BtlObjFace_Nop(face);
}



void BtlObjFace_StepBlink(BobjObj *obj, BobjFace *face) {
    BobjMdl * __ptr32 __uptr mdl = &obj->mdl;

    {int i;extern int Port_StoryStillPoseActive(int);for(i=0;i<2;i++)if(sStoryStillPose[i].obj==obj&&Port_StoryStillPoseActive(sStoryStillPose[i].actor)){face->eye=1;return;}}


    if (obj->flags & 0x4000000) {
        u32 n = face->eyeForced - 1;

        if (n < mdl->eyeTex->count && (s32)n >= 0) {
            face->eye = face->eyeForced;
        } else {
            face->eye = 0;
        }
    } else if (obj->flags & 0x8000000) {
        face->eye = 1;
    } else {
        if (face->blinkWait-- < 0) {
            face->blinkTime = Port_Rand() % 3 + 3;
            face->blinkWait = Port_Rand() % 90 + 90;
        }
        if (face->blinkTime != 0) {
            if (face->blinkTime-- < 0) {
                face->blinkTime = 0;
                face->eye = 0;
            } else {
                face->eye = 1;
            }
        } else {
            face->eye = 0;
        }
    }
}


s32 BtlObjFace_CanStart(BobjFace *face, s32 state) {
    if ((u32)(face->mode - 9) < 4) {
        if ((u32)(state - 9) < 4 || state == 0) {
            return 1;
        }
        return 0;
    }
    return 1;
}



void BtlObjFace_Step(BobjObj *obj, BobjFace *face) {
    s32 i;

    switch (face->mode) {
    case 0:
        BtlObjFace_Reset(face, 0);
        return;
    case 3:
        face->talkTime += face->step;
        if (face->talkEnd <= face->talkTime) {
            if (Port_Rand() & 1) {
                face->talkCount = 7;
                face->talkKeys = D_002C6C20;
            } else {
                face->talkCount = 5;
                face->talkKeys = D_002C6C40;
            }
            face->talkTime = 0x0p0f;
            face->shape = face->talkKeys->shape;
        }
        break;
    case 4:
        face->talkTime += face->step;
        if (face->talkEnd <= face->talkTime) {
            BtlObjFace_Reset(face, 0);
        }
        break;
    case 13:
        face->talkTime += face->step;
        if (face->talkEnd <= face->talkTime) {
            if (face->talkLoops++ < 3) {
                if (Port_Rand() & 1) {
                    face->talkCount = 7;
                    face->talkKeys = D_002C6C20;
                } else {
                    face->talkCount = 5;
                    face->talkKeys = D_002C6C40;
                }
                face->talkTime = 0x0p0f;
                face->shape = face->talkKeys->shape;
            } else if (face->talkTime >= face->talkEnd) {
                BtlObjFace_Reset(face, 0);
            }
        }
        break;
    case 10:
        face->jaw.x = 0xbba864p-25f;
        face->jaw.w = 0x800000p-23f;
        face->jaw.z = 0x0p0f;
        face->jaw.y = 0x0p0f;
        return;
    case 1:
    case 2:
    case 14:
        break;
    default:
        return;
    }
    if (BtlObjMdl_HasJaw(obj)) {
        for (i = 1; i < face->talkCount; i++) {
            if ((f32)face->jawKeys[i - 1].frame == face->talkTime) {
                Vec4_Set(&face->jaw, face->jawKeys[i - 1].x, face->jawKeys[i - 1].y, face->jawKeys[i - 1].z, 0x800000p-23f);
                break;
            }
            if ((f32)face->jawKeys[i - 1].frame < face->talkTime && face->talkTime < (f32)face->jawKeys[i].frame) {
                f32 t = (face->talkTime - (f32)face->jawKeys[i - 1].frame) /
                        ((f32)face->jawKeys[i].frame - (f32)face->jawKeys[i - 1].frame);

                face->jaw.x = (face->jawKeys[i].x - face->jawKeys[i - 1].x) * t + face->jawKeys[i - 1].x;
                face->jaw.y = (face->jawKeys[i].y - face->jawKeys[i - 1].y) * t + face->jawKeys[i - 1].y;
                face->jaw.z = (face->jawKeys[i].z - face->jawKeys[i - 1].z) * t + face->jawKeys[i - 1].z;
                face->jaw.w = 0x800000p-23f;
                break;
            }
            if ((f32)face->jawKeys[i].frame == face->talkTime) {
                Vec4_Set(&face->jaw, face->jawKeys[i].x, face->jawKeys[i].y, face->jawKeys[i].z, 0x800000p-23f);
                break;
            }
        }
        face->shape = 0;
    } else {
        for (i = 1; i < face->talkCount; i++) {
            if ((f32)face->talkKeys[i - 1].frame == face->talkTime) {
                face->shape = face->talkKeys[i - 1].shape;
                return;
            }
            if ((f32)face->talkKeys[i - 1].frame <= face->talkTime && face->talkTime <= (f32)face->talkKeys[i].frame) {
                face->shape = face->talkKeys[i - 1].shape;
                return;
            }
            if ((f32)face->talkKeys[i - 1].frame == face->talkTime) {
                face->shape = face->talkKeys[i].shape;
                return;
            }
        }
    }
}


s32 BtlObjMdl_HasMouthSet(BobjMdl *mdl, s32 n) {
    s32 i = n - 1;

    if (i < 0) {
        return 0;
    }
    return mdl->mouthTexA[i] != 0;
}


s32 BtlObjMdl_HasMouth(BobjMdl *mdl) {
    s32 i;

    for (i = 0; i < 8; i++) {
        if (mdl->mouthTexA[i] != 0) {
            return 1;
        }
        if (mdl->mouthTexB[i] != 0) {
            return 1;
        }
    }
    return (mdl->model->flags & 0xC00000) != 0;
}
# 2044 "/src/src/battle/bobj_a.c"
# 1 "include/battle/bobj_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/bobj_b.h" 2
# 21 "include/battle/bobj_b.h"
typedef struct BObjFile {
               u32 * __ptr32 __uptr buf;
               s32 size;
               s32 id;
               void * __ptr32 __uptr orig;
} BObjFile;


typedef struct BObjSlot {
               BObjFile file[3];
} BObjSlot;


typedef struct BObjModel {
               u8 unk00[0xC];
               u32 flags;

} BObjModel;


typedef struct BObjModelBytes {
               u8 unk00[0xF];
               char flagsTop;
} BObjModelBytes;
# 54 "include/battle/bobj_b.h"
typedef struct BObjBound {
               s32 next;
               u16 pop;
               u16 last;
               u16 enabled;
               u16 node;
               s32 unk0C;
               Vec4 unk10;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 center;
               Vec4 extent;
} BObjBound;


typedef struct BObjTexEntry {
               u8 unk00[0x40];
} BObjTexEntry;

typedef struct BObjTexTable {
               u32 count;
               u8 unk04[0xC];
               BObjTexEntry * __ptr32 __uptr entries;
} BObjTexTable;


typedef struct BObjLipKey {
               u16 frame;
               u16 code;
} BObjLipKey;

typedef struct BObjLipData {
               u8 unk00[8];
               u16 count;
               u8 unk0A[6];
               BObjLipKey keys[1];
} BObjLipData;
# 99 "include/battle/bobj_b.h"
enum {
    BOBJ_MOUTH_REST = 0,
    BOBJ_MOUTH_CLOSED = 1,
    BOBJ_MOUTH_LIP = 2,
    BOBJ_MOUTH_TALK = 3,
    BOBJ_MOUTH_TALK_ONCE = 4,
    BOBJ_MOUTH_SHAPE_1 = 5,
    BOBJ_MOUTH_SHAPE_2 = 6,
    BOBJ_MOUTH_SHAPE_3 = 7,
    BOBJ_MOUTH_SHAPE_4 = 8,
    BOBJ_MOUTH_HOLD_5 = 9,
    BOBJ_MOUTH_HOLD_OPEN = 10,
    BOBJ_MOUTH_HOLD_7 = 11,
    BOBJ_MOUTH_HOLD_8 = 12,
    BOBJ_MOUTH_TALK_3 = 13,
    BOBJ_MOUTH_LIP_PTR = 14
};


typedef struct BObjFace {
               void * __ptr32 __uptr link;
               s32 flags;
               s32 blinkWait;
               s32 blinkFrames;
               s32 eye;
               u32 eyeForced;
               s32 mode;
               s32 shape;
               void * __ptr32 __uptr jawTable;
               s16 * __ptr32 __uptr talkTable;
               BObjLipKey * __ptr32 __uptr lip;
               f32 step;
               f32 talkEnd;
               f32 talkTime;
               s32 talkCount;
               s32 lipArg;
               u16 lipIndex;
               u16 lipCount;
               f32 lipTime;
               f32 lipEnd;
               s32 unk4C;
               Vec4 jaw;
               s32 talkLoops;
               u8 unk64[0xC];
} BObjFace;
# 152 "include/battle/bobj_b.h"
typedef struct BObjNode {
               void * __ptr32 __uptr link;
               u32 flags;
               s32 id;
               u8 active;
               u8 unk0D[3];
               Mtx44 world;
               Mtx44 parent;

               Vec4 unk90;
               Quat rot;
               u8 unkB0[0x20];
               Vec4 prevPos;
} BObjNode;
# 176 "include/battle/bobj_b.h"
typedef struct BObjChainParam {
                u8 nodeA[0x10];
                f32 axisX[0x10];
                f32 axisY[0x10];
                f32 axisZ[0x10];
                u8 hinge[0x10];
                s16 hingeOfs[0x10];
                u8 hingeLimit[0x10];
                f32 inertia[0x10];
                f32 damping[0x10];
                s8 speed[0x10];
                s16 phase[0x10];
                u8 swingMax[0x10];
                f32 swing[0x10];
                f32 follow[0x10];
                u8 limit[0x10];
                f32 rest[0x10];
                f32 gravity[0x10];
                u8 stiff[0x10];
                u8 nodeB[8];
                s8 yaw[8];
                f32 gravityB[8];
                f32 swingB[8];
                s8 yawMax[8];
                s8 yawMin[8];
} BObjChainParam;





typedef struct BObjLink {
               Quat rot;
               Vec4 offset;
               s8 slot;
               s8 node;
               s8 depthA;
               s8 depthB;
               struct BObjLink * __ptr32 __uptr parent;
               f32 idle[3];
               f32 swing[3];
} BObjLink;



typedef struct BObjChainA {
                BObjLink links[16];
                s32 count;
                u8 pad[0xC];
} BObjChainA;

typedef struct BObjChainB {
                BObjLink links[8];
                s32 count;
                u8 pad[0xC];
} BObjChainB;




typedef struct BObjMdl {
                void * __ptr32 __uptr unk00;
                void * __ptr32 __uptr unk04;
                u8 unk08[0x20];
                BObjModel * __ptr32 __uptr model;
                BObjBound * __ptr32 __uptr bounds;
                BObjTexTable * __ptr32 __uptr tex;
                BObjTexTable * __ptr32 __uptr eyes;
                void * __ptr32 __uptr unk38;
                void * __ptr32 __uptr unk3C;
                void * __ptr32 __uptr unk40;
                void * __ptr32 __uptr mouthA[8];
                void * __ptr32 __uptr mouthB[8];
                void * __ptr32 __uptr unk84[5];
                void * __ptr32 __uptr unk98[1];
                void * __ptr32 __uptr common9C;
                void * __ptr32 __uptr unkA0;
                void * __ptr32 __uptr unkA4;
                void * __ptr32 __uptr anims[0x19E];
                void * __ptr32 __uptr unk720[8];
                BObjLipData * __ptr32 __uptr lip[100];
                void * __ptr32 __uptr unk8D0[8];
                void * __ptr32 __uptr unk8F0[4];
                void * __ptr32 __uptr common900;
                s8 * __ptr32 __uptr unk904;
                void * __ptr32 __uptr unk908;
                void * __ptr32 __uptr unk90C;
                void * __ptr32 __uptr unk910;
                void * __ptr32 __uptr unk914;
                void * __ptr32 __uptr unk918;
                void * __ptr32 __uptr unk91C;
                void * __ptr32 __uptr unk920;
                void * __ptr32 __uptr unk924;
                BObjChainParam * __ptr32 __uptr chain;
} BObjMdl;
# 285 "include/battle/bobj_b.h"
typedef struct BObjFlagBits {
    u32 bit0 : 1;
    u32 visible : 1;
    u32 bit2 : 1;
    u32 bit3 : 1;
    u32 part1 : 1;
    u32 part2 : 1;
    u32 part3 : 1;
    u32 part4 : 1;
    u32 hideA : 1;
    u32 bits9 : 21;
    u32 node76 : 1;
    u32 bit31 : 1;
} __attribute__((aligned(8))) BObjFlagBits;


typedef struct BObjState {
               u32 flags;
               u8 unk04[0xC8];
               f32 preset[5];
               u8 unkE0[0x14];
               u32 modeBits;
} BObjState;


typedef struct BObjPose {
               u8 unk00[0x50];
               Mtx44 world;


               Mtx44 worldInv;
               u8 unkD0[0x20];
} BObjPose;


typedef struct BObj {
                 s32 type;
                 u8 unk04[0x10];
                 BObjSlot * __ptr32 __uptr slot;
                 BObjMdl mdl;
                 u8 unk944[0xC];
                 BObjPose pose;
                 BObjState state;
                 u8 unkB38[0x228];
                 u8 nodeList[0xC];
                 BObjNode * __ptr32 __uptr nodes[0xA9];
                 BObjChainA chainA;
                 BObjChainB chainB;
                 Vec4 move;
                 Vec4 push;
                 f32 sway;
                 f32 chaos;
                 s32 pushed;
                 s32 unk165C;
                 u8 * __ptr32 __uptr charaWork;
                 BObjFace * __ptr32 __uptr face;
                 u8 unk1668[8];
} BObj;


void BObjFace_InitMouth(BObj *obj, BObjFace *face);
void BObjFace_StepLipData(BObj *obj, BObjFace *face);
void BObjFace_UpdateMouth(BObj *obj, BObjFace *face);
s32 BtlObj_UpdateFace(BObj *obj);
void BtlObj_CreateFace(BObj *obj);
void BtlObj_FreeFace(BObj *obj);
void BtlObj_SetEyeFrame(BObj *obj, u32 frame);
void BtlObj_SetSubState(BObj *obj, s32 mode, s32 arg);
s32 BtlObj_GetSubState(BObj *obj);
BObjTexEntry *BtlObj_GetFaceTexture(BObj *obj);
s32 BtlObj_HasEyes(BObj *obj);
s32 BtlObj_HasMouth(BObj *obj);
s32 BtlObj_IsJawActive(BObj *obj);
s32 BtlObj_GetJawRot(BObj *obj, Quat *out);
s32 BtlObj_GetMouthMode(BObj *obj);
s32 BtlObj_GetEyeFrame(BObj *obj);


void *BObjFile_GetEntry(BObjFile *file, s32 n);
void BtlObj_BindTables(BObj *obj);
void BtlObj_InitFlags(BObj *obj);
void BtlObj_SetColorPreset(BObj *obj, s32 row, s32 set);
void BtlObj_BindCommonTables(BObj *obj);
void BtlObj_CopyLipTables(BObj *obj, BObj *src);
void BtlObj_SetColorMode(BObj *obj, s32 bit, s32 on);
s32 BtlObj_GetColorMode(BObj *obj);
void BtlObj_SetPartVisible(BObj *obj, u32 part, s32 on);
s32 BtlObj_IsPartVisible(BObj *obj, u32 part);


BObjBound *BtlObj_FindBound(BObj *obj, s32 node);
BObjNode *BtlObj_GetNode(BObj *obj, s32 node);
s32 BtlObj_HasNode(BObj *obj, s32 node);
s32 BtlObj_IsNodeShown(BObj *obj, s32 node);
s32 BtlObj_GetNodeSide(s32 node);
void BtlObj_SaveNodePositions(BObj *obj, s32 relative);
void BtlObj_GetNodeVelocity(BObj *obj, s32 node, Vec4 *out);
BObjNode *BtlObj_GetNodeByCode(BObj *obj, u32 code);


void BtlObj_DecayPush(BObj *obj);
void BtlObj_AddPush(BObj *obj, Vec4 *v, f32 max);
void BtlObj_AddSway(BObj *obj, f32 add, f32 max);
void BtlObj_SetMoveVec(BObj *obj, Vec4 *v);
void BtlObj_InitChains(BObj *obj);
void BtlObj_UpdateChains(BObj *obj);
f32 BtlObj_ChaosRand(BObj *obj);
f32 BObjChainB_WrapAngle(f32 a);
void BObjChainB_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out);
void BObjChainB_Build(BObj *obj);
void BObjChainB_StepAll(BObj *obj);
f32 BObjChainA_WrapAngle(f32 a);
void BObjChainA_Step(BObj *obj, BObjLink *link, Mtx44 *parent, Mtx44 *out);
void BObjChainA_Build(BObj *obj);
void BObjChainA_StepAll(BObj *obj);
# 2045 "/src/src/battle/bobj_a.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);



extern void Vec4_SetZero(Vec4 *dst);

extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);

extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);

extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);

extern void Vec3_RotateAxis(Vec4 *dst, Vec4 *src, Vec4 *axis, f32 angle);
extern void Vec3_RotateX(Vec4 *dst, Vec4 *src, f32 angle);
extern void Vec3_RotateY(Vec4 *dst, Vec4 *src, f32 angle);

extern s32 BtlStage_GetLightDir(Vec4 *out);


extern BObjFace *BtlObjPool70_Alloc(void);
extern s32 BtlObjPool70_Free(BObjFace *node);
# 2101 "/src/src/battle/bobj_a.c"
extern Vec4 D_002EC2C0;

extern Vec4 D_003337D0;

typedef struct BObjProgress {
               s32 unk00;
} BObjProgress;

typedef struct BObjSave {
                 u8 unk0000[0x1608];
                 u32 flags;
} BObjSave;

typedef struct BObjCommon {
               s32 unk00;
               BObjFile file3;
} BObjCommon;

extern BObjProgress * __ptr32 __uptr gProgress;
extern BObjSave * __ptr32 __uptr gSaveData;
extern BObjCommon * __ptr32 __uptr gCommonRes;
# 2131 "/src/src/battle/bobj_a.c"
void BObjFace_InitMouth(BObj *obj, BObjFace *face) {
    BObjMdl * __ptr32 __uptr mdl;
    s32 i;

    ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
    mdl = &obj->mdl;
    for (i = 0; i < 8; i++) {
        if (obj->mdl.mouthB[i] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BObjMdl *mdl, BObjTexTable *tex, void *set))BtlObjMdl_CopyTexAlpha))) *)(((void (* __ptr32 __uptr )(BObjMdl *mdl, BObjTexTable *tex, void *set))BtlObjMdl_CopyTexAlpha)))(mdl, mdl->tex, obj->mdl.mouthB[i]);
        }
    }
}


void BObjFace_StepLipData(BObj *obj, BObjFace *face) {
    BObjLipKey * __ptr32 __uptr keys;
    f32 time;
    s32 found;
    u16 i;

    keys = face->lip;
    if (keys == 0) {
        return;
    }
    time = face->lipTime;
    if (0x0p0f <= time) {
        found = -1;
        for (i = face->lipIndex; i < face->lipCount - 1; i++) {
            if (keys[i].frame <= time && time < keys[i + 1].frame) {
                found = i;
                face->lipIndex = i;
                break;
            }
        }
        if (face->lipEnd < time || found == -1) {
            BtlObj_SetSubState(obj, BOBJ_MOUTH_REST, 0);
            return;
        }
        switch (keys[found].code) {
        case 1:
            if (face->mode != BOBJ_MOUTH_TALK) {
                BtlObj_SetSubState(obj, BOBJ_MOUTH_TALK, 0);
            }
            break;
        default:
            if (face->mode != BOBJ_MOUTH_TALK) {
                BtlObj_SetSubState(obj, BOBJ_MOUTH_TALK, 0);
            }
            break;
        case 0:
            BtlObj_SetSubState(obj, BOBJ_MOUTH_CLOSED, 0);
            break;
        }
    }
    face->lipTime = face->lipTime + face->step;
}


void BObjFace_UpdateMouth(BObj *obj, BObjFace *face) {
    BObjFace_StepLipData(obj, face);
    ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_Step))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_Step)))(obj, face);
}




s32 BtlObj_UpdateFace(BObj *obj) {
    BObjFace * __ptr32 __uptr face;

    face = obj->face;
    if (face != 0) {
        if (face->flags & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_StepBlink))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_StepBlink)))(obj, face);
        }
        if (face->flags & 2) {
            BObjFace_UpdateMouth(obj, face);
        }
    }
}


void BtlObj_CreateFace(BObj *obj) {
    s32 flags;
    BObjFace * __ptr32 __uptr face;
    BObjMdl * __ptr32 __uptr mdl;

    mdl = &obj->mdl;
    flags = 0;
    if (mdl->eyes != 0) {
        flags |= 1;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BObjMdl *mdl))BtlObjMdl_HasMouth))) *)(((s32 (* __ptr32 __uptr )(BObjMdl *mdl))BtlObjMdl_HasMouth)))(mdl)) {
        flags |= 2;
    }
    if (flags != 0) {
        face = BtlObjPool70_Alloc();
        memset(face, 0, sizeof(BObjFace));
        face->flags = flags;
        if (flags & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_Init))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_Init)))(obj, face);
        }
        if (face->flags & 2) {
            BObjFace_InitMouth(obj, face);
        }
        obj->face = face;
    }
}


void BtlObj_FreeFace(BObj *obj) {
    if (obj->face != 0) {
        BtlObjPool70_Free(obj->face);
    }
}


void BtlObj_SetEyeFrame(BObj *obj, u32 frame) {
    BObjFace * __ptr32 __uptr face;
    BObjMdl * __ptr32 __uptr mdl;

    face = obj->face;
    mdl = &obj->mdl;
    if (face != 0 && (face->flags & 1)) {
        if (frame != 9) {
            obj->state.flags |= 0x4000000;
            if (!(mdl->eyes->count < frame)) {
                face->eyeForced = frame;
            }
        } else {
            obj->state.flags &= ~0x4000000;
        }
    }
}


void BtlObj_SetSubState(BObj *obj, s32 mode, s32 arg) {
    BObjFace * __ptr32 __uptr face;
    BObjMdl * __ptr32 __uptr mdl;
    BObjLipData * __ptr32 __uptr data;
    s16 end;

    face = obj->face;
    mdl = &obj->mdl;
    if (face == 0) {
        return;
    }
    if (!(face->flags & 2)) {
        return;
    }
    if (arg >= 0 && mode == BOBJ_MOUTH_LIP) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BObjMdl *mdl, s32 line))BtlObjMdl_HasLipTrack))) *)(((s32 (* __ptr32 __uptr )(BObjMdl *mdl, s32 line))BtlObjMdl_HasLipTrack)))(mdl, arg)) {
            return;
        }
    }
    if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BObjFace *face, s32 mode))BtlObjFace_CanStart))) *)(((s32 (* __ptr32 __uptr )(BObjFace *face, s32 mode))BtlObjFace_CanStart)))(face, mode)) {
        return;
    }
    face->mode = mode;
    switch (mode) {
    case BOBJ_MOUTH_REST:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
        return;
    case BOBJ_MOUTH_CLOSED:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 1);
        break;
    case BOBJ_MOUTH_TALK:
    case BOBJ_MOUTH_TALK_ONCE:
    case BOBJ_MOUTH_TALK_3:
        if (Port_Rand() & 1) {
            face->talkCount = 7;
            face->talkTable = (*(s16(* __ptr32 __uptr )[])&D_002C6C20);
        } else {
            face->talkCount = 5;
            face->talkTable = (*(s16(* __ptr32 __uptr )[])&D_002C6C40);
        }
        end = face->talkTable[face->talkCount * 2 - 2];
        face->talkTime = 0x0p0f;
        face->talkEnd = end;
        face->talkLoops = 0;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys)))(obj, face);
        break;
    case BOBJ_MOUTH_LIP:
        data = mdl->lip[arg];
        if (data == 0) {
            break;
        }
        face->lipIndex = 0;
        face->lipCount = data->count;
        face->lip = data->keys;
        face->lipArg = arg;
        face->lipTime = 0x0p0f;
        face->lipEnd = face->lip[face->lipCount - 1].frame;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys)))(obj, face);
        break;
    case BOBJ_MOUTH_LIP_PTR:
        face->lipIndex = 0;
        face->lipCount = ((BObjLipData * __ptr32 __uptr )arg)->count;
        face->lip = ((BObjLipData * __ptr32 __uptr )arg)->keys;
        face->lipArg = arg;
        face->lipTime = 0x0p0f;
        face->lipEnd = face->lip[face->lipCount - 1].frame;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys))) *)(((void (* __ptr32 __uptr )(BObj *obj, BObjFace *face))BtlObjFace_PickJawKeys)))(obj, face);
        break;
    case BOBJ_MOUTH_SHAPE_1:
        face->shape = 1;
        break;
    case BOBJ_MOUTH_SHAPE_2:
        face->shape = 2;
        break;
    case BOBJ_MOUTH_SHAPE_3:
        face->shape = 3;
        break;
    case BOBJ_MOUTH_SHAPE_4:
        face->shape = 4;
        break;
    case BOBJ_MOUTH_HOLD_5:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
        face->mode = mode;
        face->shape = 5;
        break;
    case BOBJ_MOUTH_HOLD_OPEN:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
        face->mode = mode;
        face->shape = 6;
        face->jaw.x = 0xbba864p-25f;
        face->jaw.y = 0x0p0f;
        face->jaw.z = 0x0p0f;
        face->jaw.w = 0x800000p-23f;
        break;
    case BOBJ_MOUTH_HOLD_7:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
        face->mode = mode;
        face->shape = 7;
        break;
    case BOBJ_MOUTH_HOLD_8:
        ((__typeof__(*(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset))) *)(((void (* __ptr32 __uptr )(BObjFace *face, s32 keep))BtlObjFace_Reset)))(face, 0);
        face->mode = mode;
        face->shape = 8;
        break;
    }
}


s32 BtlObj_GetSubState(BObj *obj) {
    BObjFace * __ptr32 __uptr face;

    face = obj->face;
    if (face == 0) {
        return -1;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BObjMdl *mdl, s32 shape))BtlObjMdl_HasMouthSet))) *)(((s32 (* __ptr32 __uptr )(BObjMdl *mdl, s32 shape))BtlObjMdl_HasMouthSet)))(&obj->mdl, face->shape)) {
        return face->shape - 1;
    }
    return -1;
}


BObjTexEntry *BtlObj_GetFaceTexture(BObj *obj) {
    BObjFace * __ptr32 __uptr face;
    BObjTexTable * __ptr32 __uptr set;
    s32 shape;

    face = obj->face;
    if (face == 0) {
        return 0;
    }
    shape = BtlObj_GetSubState(obj);
    if (shape >= 4) {
        set = obj->mdl.mouthB[shape];
        if (set != 0) {
            return set->entries;
        }
    } else if (face->eye != 0) {
        return &obj->mdl.eyes->entries[face->eye] - 1;
    }
    return 0;
}


s32 BtlObj_HasEyes(BObj *obj) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        return 0;
    }
    if (face->flags & 1) {
        return 1;
    }
    return 0;
}


s32 BtlObj_HasMouth(BObj *obj) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        return 0;
    }
    if (face->flags & 2) {
        return 1;
    }
    return 0;
}



s32 BtlObj_IsJawActive(BObj *obj) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        return 0;
    }
    if (face->mode != BOBJ_MOUTH_REST) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BObj *obj))BtlObjMdl_HasJaw))) *)(((s32 (* __ptr32 __uptr )(BObj *obj))BtlObjMdl_HasJaw)))(obj)) {
            return 1;
        }
    }
    return 0;
}


s32 BtlObj_GetJawRot(BObj *obj, Quat *out) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        Vec4_Copy((Vec4 * __ptr32 __uptr )out, &D_002EC2C0);
        return 0;
    }
    Quat_FromEuler(out, &face->jaw);
    return 1;
}


s32 BtlObj_GetMouthMode(BObj *obj) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        return -1;
    }
    return face->mode;
}


s32 BtlObj_GetEyeFrame(BObj *obj) {
    BObjFace * __ptr32 __uptr face = obj->face;

    if (face == 0) {
        return -1;
    }
    return face->eyeForced;
}


void *BObjFile_GetEntry(BObjFile *file, s32 n) {
    u32 * __ptr32 __uptr buf = file->buf;

    if (buf[n + 1] != buf[n]) {
        return (u8 * __ptr32 __uptr )buf + (buf[n] >> 2 << 2);
    }
    return 0;
}







typedef struct BObjBindView {
               u8 unk00[0xC];
               struct {
                   u8 unk0C[0xC];
                   BObjMdl mdl;
    } res;
} BObjBindView;

void BtlObj_BindTables(BObj *obj) {
    BObjMdl * __ptr32 __uptr mdl;
    BObjSlot * __ptr32 __uptr slot;
    s32 i;
    s32 j;
    s32 base;

    mdl = &obj->mdl;
    slot = obj->slot;
    mdl->unk00 = BObjFile_GetEntry(&slot->file[0], 3);
    mdl->unk04 = BObjFile_GetEntry(&slot->file[0], 0xC);
    mdl->unk3C = BObjFile_GetEntry(&slot->file[0], 2);
    if (slot->file[1].buf != 0) {
        for (i = 0; i < 0x19E; i++) {
            ((BObjBindView * __ptr32 __uptr )obj)->res.mdl.anims[i] = BObjFile_GetEntry(&slot->file[1], i + 1);
        }
    }
    for (i = 0; i < 8; i++) {
        mdl->unk720[i] = BObjFile_GetEntry(&slot->file[0], i + 0x1D);
    }
    for (i = 0; i < 8; i++) {
        mdl->mouthA[i] = BObjFile_GetEntry(&slot->file[0], i + 4);
    }
    for (i = 0, j = 0; i < 8; i++) {
        if (i >= 4) {
            mdl->mouthB[i] = BObjFile_GetEntry(&slot->file[0], j + 0xE);
            j++;
        } else {
            mdl->mouthB[i] = 0;
        }
    }
    mdl->eyes = BObjFile_GetEntry(&slot->file[0], 0xD);

    {extern void Port_Beta8TraceBind(int,const void*,int,const void*);Port_Beta8TraceBind(slot->file[0].id,slot->file[0].buf,slot->file[0].size,mdl->eyes);}

    for (i = 0; i < 3; i++) {
        ((BObjBindView * __ptr32 __uptr )obj)->res.mdl.unk98[i] = BObjFile_GetEntry(&slot->file[0], i + 0x29);
    }
    for (i = 0; i < 8; i++) {
        mdl->unk8D0[i] = BObjFile_GetEntry(&slot->file[0], i + 0x1D);
    }
    for (i = 0; i < 4; i++) {
        mdl->unk8F0[i] = BObjFile_GetEntry(&slot->file[0], i + 0x25);
    }
    mdl->unkA4 = BObjFile_GetEntry(&slot->file[0], gProgress->unk00 + 0x2D);
    base = 0x64;
    if (!(gSaveData->flags & 1)) {
        base = 0;
    }
    for (i = 0; i < 100; i++) {
        mdl->lip[i] = BObjFile_GetEntry(&slot->file[0], base + 0x35 + i);
    }
    if (slot->file[2].buf != 0) {
        for (i = 0; i < 5; i++) {
            mdl->unk84[i] = BObjFile_GetEntry(&slot->file[2], i + 1);
        }
        mdl->unk40 = BObjFile_GetEntry(&slot->file[2], 6);
    }
    mdl->unk38 = BObjFile_GetEntry(&slot->file[0], 1);
    if (mdl->unk38 != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(void *out, void *base, void *hdr))Res_RelocateOffsets))) *)(((void (* __ptr32 __uptr )(void *out, void *base, void *hdr))Res_RelocateOffsets)))(&mdl->unk38, mdl->unk38, mdl->unk38);
    }
    mdl->unk924 = BObjFile_GetEntry(&slot->file[0], 0x16);
    mdl->unk904 = BObjFile_GetEntry(&slot->file[0], 0x12);
    mdl->unk908 = BObjFile_GetEntry(&slot->file[0], 0x13);
    mdl->unk90C = BObjFile_GetEntry(&slot->file[0], 0x14);
    mdl->unk910 = BObjFile_GetEntry(&slot->file[0], 0x15);
    mdl->unk914 = BObjFile_GetEntry(&slot->file[0], 0x18);
    mdl->unk918 = BObjFile_GetEntry(&slot->file[0], 0x19);
    mdl->unk91C = BObjFile_GetEntry(&slot->file[0], 0x1B);
    mdl->unk920 = BObjFile_GetEntry(&slot->file[0], 0x1C);
    mdl->chain = BObjFile_GetEntry(&slot->file[0], 0x17);
}


void BtlObj_InitFlags(BObj *obj) {
    BObjState * __ptr32 __uptr state = &obj->state;
    BObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    s32 top;

    state->flags = 0x2000006;
    if (obj->type == 0 || obj->type == 2) {
        state->flags = 0x12000016;
    } else if (obj->type != 1) {
        state->flags = 0x22000016;
    }
    if (mdl->model->flags & 0x1) {
        state->flags |= 8;
    }
    if (mdl->model->flags & 0x1000000) {
        state->flags |= 0x20000;
    } else {
        state->flags |= 0x10000;
    }
    if (mdl->unk904 == 0) {
        BtlObj_SetColorPreset(obj, 0, 0);
    } else {
        top = ((BObjModelBytes * __ptr32 __uptr )mdl->model)->flagsTop;
        BtlObj_SetColorPreset(obj, mdl->unk904[3], top & 1);
    }
}


void BtlObj_SetColorPreset(BObj *obj, s32 row, s32 set) {
    BObjState * __ptr32 __uptr state = &obj->state;
    BObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    s32 top;

    if (set < 0) {
        top = ((BObjModelBytes * __ptr32 __uptr )mdl->model)->flagsTop;
        set = top & 1;
    } else if (set >= 2) {
        set = 0;
    }
    {
        f32 table[2][11][5] = {
            {
                { 0xfc0000p-18f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0x8e0000p-16f, 0xc80000p-19f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xfc0000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0xfc0000p-18f, 0xff0000p-16f, 0xfc0000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0xfc0000p-18f, 0xc80000p-17f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xfc0000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0x800000p-16f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0xff0000p-16f, 0xc80000p-19f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0xff0000p-16f, 0xc80000p-19f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0xff0000p-16f, 0xc80000p-19f, 0xa00000p-18f, 0x820000p-17f },
            },
            {
                { 0xfc0000p-18f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0x8e0000p-16f, 0xc80000p-19f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xfc0000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0x0p0f, 0xab0000p-16f, 0x0p0f, 0xa00000p-18f, 0x820000p-17f },
                { 0xfc0000p-18f, 0xc80000p-17f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0xff0000p-16f, 0xfc0000p-18f, 0xfc0000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0x800000p-16f, 0xfc0000p-18f, 0xff0000p-16f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0x8e0000p-16f, 0x800000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0x8e0000p-16f, 0x800000p-18f, 0xa00000p-18f, 0x820000p-17f },
                { 0x8e0000p-16f, 0x8e0000p-16f, 0x800000p-18f, 0xa00000p-18f, 0x820000p-17f },
            },
        };

        state->preset[0] = table[set][row][0];
        state->preset[1] = table[set][row][1];
        state->preset[2] = table[set][row][2];
        state->preset[3] = table[set][row][3];
        state->preset[4] = table[set][row][4];
    }
}


void BtlObj_BindCommonTables(BObj *obj) {
    BObjCommon * __ptr32 __uptr res;
    BObjMdl * __ptr32 __uptr mdl;
    s32 first;
    s32 ofs;
    s32 i;
    u32 * __ptr32 __uptr p;

    first = 0x64;
    if (!(gSaveData->flags & 1)) {
        first = 0;
    }
    res = gCommonRes;
    mdl = &obj->mdl;

    ofs = first * 4 + 0x38;
    for (i = 0; i < 100; i++) {
        p = (u32 * __ptr32 __uptr )(ofs + (u32)res->file3.buf);
        ofs += 4;
        if (p[1] != p[0]) {
            obj->mdl.lip[i] = (BObjLipData * __ptr32 __uptr )((u8 * __ptr32 __uptr )res->file3.buf + (p[0] >> 2 << 2));
        } else {
            obj->mdl.lip[i] = 0;
        }
    }
    if (res->file3.buf[0xD] != res->file3.buf[0xC]) {
        mdl->common9C = (u8 * __ptr32 __uptr )res->file3.buf + (res->file3.buf[0xC] >> 2 << 2);
    } else {
        mdl->common9C = 0;
    }
    if (res->file3.buf[0xE] != res->file3.buf[0xD]) {
        mdl->common900 = (u8 * __ptr32 __uptr )res->file3.buf + (res->file3.buf[0xD] >> 2 << 2);
    } else {
        mdl->common900 = 0;
    }
}


void BtlObj_CopyLipTables(BObj *obj, BObj *src) {
    BObjMdl * __ptr32 __uptr dst;
    BObjMdl * __ptr32 __uptr from;
    s32 i;

    dst = &obj->mdl;
    from = &src->mdl;
    for (i = 0; i < 100; i++) {
        dst->lip[i] = from->lip[i];
    }
}


void BtlObj_SetColorMode(BObj *obj, s32 bit, s32 on) {
    BObjState * __ptr32 __uptr state = &obj->state;
    u32 mask = 1 << bit;

    if (on) {
        state->modeBits |= mask;
    } else {
        state->modeBits &= ~mask;
    }
    if (bit == 7 || state->modeBits == 0) {
        if (obj->mdl.model->flags & 0x1000000) {
            ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x20000));
        } else {
            ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x10000));
        }
        state->modeBits = 0;
    } else if (state->modeBits & 8) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x80000));
    } else if (state->modeBits & 4) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x40000));
    } else if (state->modeBits & 0x40) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x400000));
    } else if (state->modeBits & 1) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x10000));
    } else if (state->modeBits & 2) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x20000));
    } else if (state->modeBits & 0x10) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x100000));
    } else if (state->modeBits & 0x20) {
        ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x200000));
    } else {
        if (obj->mdl.model->flags & 0x1000000) {
            ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x20000));
        } else {
            ((obj)->state.flags = ((obj)->state.flags & ~0xFF0000) | (0x10000));
        }
        state->modeBits = 0;
    }
}


s32 BtlObj_GetColorMode(BObj *obj) {
    u32 flags = obj->state.flags;

    if (flags & 0x10000) {
        return 0;
    }
    if (flags & 0x20000) {
        return 1;
    }
    if (flags & 0x40000) {
        return 2;
    }
    if (flags & 0x80000) {
        return 3;
    }
    if (flags & 0x100000) {
        return 4;
    }
    if (flags & 0x400000) {
        return 6;
    }
    if (flags & 0x200000) {
        return 5;
    }
    return 0;
}


void BtlObj_SetPartVisible(BObj *obj, u32 part, s32 on) {
    BObjMdl * __ptr32 __uptr mdl = &obj->mdl;
    u32 high;

    if (on) {
        switch (part) {
        case 0:
            if (!(obj->state.flags & 0x2)) {
                obj->state.flags |= 0x2;
            }
            break;
        case 1:
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part1)) {
                obj->state.flags |= 0x10;
            }
            break;
        case 4:
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part4)) {
                obj->state.flags |= 0x80;
            }
            break;
        case 2:
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2)) {
                obj->state.flags |= 0x20;
            }
            break;
        case 3:
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3)) {
                obj->state.flags |= 0x40;
            }
            break;
        }
    } else {
        switch (part) {
        case 0:
            if (obj->state.flags & 0x2) {
                obj->state.flags &= ~0x2;
            }
            break;
        case 1:
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part1) {
                obj->state.flags &= ~0x10;
            }
            break;
        case 4:
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part4) {
                obj->state.flags &= ~0x80;
            }
            break;
        case 2:
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
                obj->state.flags &= ~0x20;
            }
            break;
        case 3:
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3) {
                obj->state.flags &= ~0x40;
            }
            break;
        }
    }
    if (part == 5) {
        high = obj->state.flags & 0xFFFF0000;
        obj->state.flags = high | 0x16;
        if (mdl->model->flags & 0x1) {
            obj->state.flags = high | 0x1E;
        }
    }
}


s32 BtlObj_IsPartVisible(BObj *obj, u32 part) {
    switch (part) {
    case 0:
        return ((s32)obj->state.flags >> 1) & 1;
    case 1:
        return ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part1;
    case 4:
        return ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part4;
    case 2:
        return ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2;
    case 3:
        return ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3;
    }
    return 0;
}


BObjBound *BtlObj_FindBound(BObj *obj, s32 node) {
    BObjBound * __ptr32 __uptr bound = obj->mdl.bounds;

    while (1) {
        if (bound->node == node) {
            return bound;
        }
        if (bound->last != 0) {
            break;
        }
        bound = (BObjBound * __ptr32 __uptr )((u8 * __ptr32 __uptr )bound + bound->next);
    }
    return 0;
}


BObjNode *BtlObj_GetNode(BObj *obj, s32 node) {

    extern void *Port_ModelNodeEnsure(void*,int);
    BObjNode * __ptr32 __uptr part;
    if(node<0)return 0;
    if(node>=162)return (BObjNode* __ptr32 __uptr )Port_ModelNodeEnsure(obj,node);
    part=*(BObjNode * __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0xD6C +node*4);
    return part?part:(BObjNode* __ptr32 __uptr )Port_ModelNodeEnsure(obj,node);




}


s32 BtlObj_HasNode(BObj *obj, s32 node) {

    return BtlObj_GetNode(obj,node)!=0;





}


s32 BtlObj_IsNodeShown(BObj *obj, s32 node) {

    {extern int Port_StoryDetachedNodeVisible(void*,int);if(!Port_StoryDetachedNodeVisible(obj,node))return 0;}

    s32 shown;

    shown = 1;
    if (obj->mdl.model->flags & 0x10000) {
        if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->hideA) {
            if (node >= 0x23 && node <= 0x2C) {
                shown = 0;
            } else if (node == 0x40) {
                shown = 0;
            } else if (node == 0x41) {
                shown = 0;
            } else if (node == 0x42) {
                shown = 0;
            } else if (node == 0x43) {
                shown = 0;
            }
        } else if (node >= 0x15 && node <= 0x1E) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3) {
                shown = 0;
            }
        } else if (node >= 0x23 && node <= 0x2C) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
                shown = 0;
            }
        } else if (node == 0x42) {
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2)) {
                shown = 0;
            }
        } else if (node == 0x43) {
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3)) {
                shown = 0;
            }
        }
    } else if (obj->mdl.model->flags & 0x20000) {
        if (node >= 0x23 && node <= 0x2C) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
                shown = 0;
            }
        } else if (node == 0x40) {
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2)) {
                shown = 0;
            }
        }
    } else if (obj->mdl.model->flags & 0x40000) {
        if (node >= 0x23 && node <= 0x2C) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3) {
                shown = 0;
            }
        } else if (node >= 0x15 && node <= 0x1E) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
                shown = 0;
            }
        } else if (node == 0x40) {
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2)) {
                shown = 0;
            }
        } else if (node == 0x41) {
            if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3)) {
                shown = 0;
            }
        } else if (node == 0x42) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
                shown = 0;
            }
        } else if (node == 0x43) {
            if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3) {
                shown = 0;
            }
        }
    } else if (node == 0x40) {
        if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2)) {
            shown = 0;
        }
    } else if (node == 0x41) {
        if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3)) {
            shown = 0;
        }
    } else if (node == 0x42) {
        if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part2) {
            shown = 0;
        }
    } else if (node == 0x43) {
        if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part3) {
            shown = 0;
        }
    } else if (node == 0x6F) {
        if (!(((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->part4)) {
            shown = 0;
        }

        {extern int Port_StoryNativeHalo(void*);if(Port_StoryNativeHalo(obj))shown=1;}

    } else if (node == 0x76) {
        if (((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->visible && ((BObjFlagBits * __ptr32 __uptr )&(obj)->state.flags)->node76) {
            shown = 0;
        }
    }


    if (shown) {
        extern int Port_StoryNodeHidden(void *obj, int node);
        if (Port_StoryNodeHidden(obj, node)) {
            shown = 0;
        }
    }

    return shown;
}


s32 BtlObj_GetNodeSide(s32 node) {
    if (node < 8) {
        return 2;
    }
    if (node < 0xC) {
        return 1;
    }
    if (node < 0x10) {
        return 0;
    }
    if (node < 0x12) {
        return 2;
    }
    if (node < 0x20) {
        return 1;
    }
    if (node < 0x2E) {
        return 0;
    }
    if (node < 0x35) {
        return 2;
    }
    return 3;
}


void BtlObj_SaveNodePositions(BObj *obj, s32 relative) {
    Vec4 ref;
    BObjBound * __ptr32 __uptr bound;
    BObjPose * __ptr32 __uptr pose;
    BObjNode * __ptr32 __uptr node;

    bound = obj->mdl.bounds;
    pose = &obj->pose;
    if (!bound) return;
    if (relative && BtlObj_GetNode(obj,0)) {
        ({ __auto_type __r2l8 = (&BtlObj_GetNode(obj, 0)->unk90); __auto_type __r2l9 = (&ref); Vec4_Copy(__r2l9, __r2l8); });
    } else {
        Vec4_SetZero(&ref);
    }
    while (1) {
        node = BtlObj_GetNode(obj, bound->node);
        if(node){
            Mtx_MulVec4(&node->prevPos, &pose->worldInv, (Vec4 * __ptr32 __uptr )node->world.m[3]);
            Vec4_Sub(&node->prevPos, &node->prevPos, &ref);
        }else {

            bound->enabled=0;

        }
        if (bound->last != 0 || bound->next<=0) {
            break;
        }
        bound = (BObjBound * __ptr32 __uptr )((u8 * __ptr32 __uptr )bound + bound->next);
    }
}


void BtlObj_GetNodeVelocity(BObj *obj, s32 node, Vec4 *out) {
    Vec4 pos;
    BObjNode * __ptr32 __uptr n;

    n = BtlObj_GetNode(obj, node);
    if (n == 0) {
        Vec4_SetZero(out);
        return;
    }
    Mtx_MulVec4(&pos, &obj->pose.worldInv, (Vec4 * __ptr32 __uptr )n->world.m[3]);
    Vec4_Sub(out, &pos, &n->prevPos);
    out->w = 0x0p0f;
}


BObjNode *BtlObj_GetNodeByCode(BObj *obj, u32 code) {
    switch (code) {
    case 0:
        return BtlObj_GetNode(obj, 3);
    case 1:
        return BtlObj_GetNode(obj, 7);
    case 2:
        return BtlObj_GetNode(obj, 0xA);
    case 3:
        return BtlObj_GetNode(obj, 0xB);
    case 4:
        return BtlObj_GetNode(obj, 0xE);
    case 5:
        return BtlObj_GetNode(obj, 0xF);
    case 6:
        return BtlObj_GetNode(obj, 0x13);
    case 7:
        return BtlObj_GetNode(obj, 0x14);
    case 8:
        return BtlObj_GetNode(obj, 0x15);
    case 9:
        return BtlObj_GetNode(obj, 0x21);
    case 10:
        return BtlObj_GetNode(obj, 0x22);
    case 11:
        return BtlObj_GetNode(obj, 0x23);
    case 12:
        return BtlObj_GetNode(obj, 0x2E);
    case 13:
        return BtlObj_GetNode(obj, 0x40);
    case 14:
        return BtlObj_GetNode(obj, 0x41);
    case 15:
        return BtlObj_GetNode(obj, 0);
    case 16:
        return BtlObj_GetNode(obj, 0x1F);
    case 17:
        return BtlObj_GetNode(obj, 0x2D);
    case 18:
        return BtlObj_GetNode(obj, 0x36);
    }
    return 0;
}





void Port_StoryCopyGenkiPose(void*source,void*destination){
 BobjObj* __ptr32 __uptr src=source,* __ptr32 __uptr dst=destination;int i;
 if(!src||!dst||src==dst)return;
 dst->xf=src->xf;dst->look=src->look;
 for(i=0;i<0x80;i++){BobjPart* __ptr32 __uptr a=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )src,i),* __ptr32 __uptr b=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )dst,i);
  if(a&&b){b->pos=a->pos;b->rot=a->rot;}}
 BtlObjPose_CalcMatrices((void* __ptr32 __uptr )dst);
}





int Port_StorySampleObjectFrameQ8(void*raw,int frameQ8){
 float frame=frameQ8/0x800000p-15f;BobjObj* __ptr32 __uptr o=raw;int i;if(!o||!o->anim.layer[0].data)return 0;
 if(frame<0)frame=0;if(frame>o->anim.layer[0].length)frame=(int)o->anim.layer[0].length;
 o->anim.frame=o->anim.prevFrame=(float)frame;o->anim.blend=0;
 for(i=0;i<2;i++)memset(o->anim.layer[i].cursor,0,sizeof(o->anim.layer[i].cursor));
 BtlObjAnim_SamplePose(o);BtlObjPose_CalcMatrices(o);return 1;
}
int Port_StorySampleObjectFrame(void*raw,int frame){return Port_StorySampleObjectFrameQ8(raw,frame*256);}






static BobjObj* __ptr32 __uptr sStoryCarryObj;static Vec4 sStoryCarryArmPos[13];static Quat sStoryCarryArmRot[13];static unsigned sStoryCarryArmMask;
void Port_StoryCaptureCarryArm(void*raw){BobjObj* __ptr32 __uptr o=raw;int n;sStoryCarryObj=o;sStoryCarryArmMask=0;if(!o)return;
 for(n=0;n<13;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,0x21+n);if(p){sStoryCarryArmPos[n]=p->pos;sStoryCarryArmRot[n]=p->rot;sStoryCarryArmMask|=1u<<n;}}}
void Port_StoryApplyCarryArm(void*raw){BobjObj* __ptr32 __uptr o=raw;int n;if(o!=sStoryCarryObj)return;
 for(n=0;n<13;n++)if(sStoryCarryArmMask>>n&1u){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,0x21+n);if(p){p->pos=sStoryCarryArmPos[n];p->rot=sStoryCarryArmRot[n];}}
 {BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,0x21);if(p){Quat lower,turned;Quat_FromAxisAngle(&lower,0,0,1,0xe66666p-25f);Quat_Mul(&turned,&lower,&p->rot);p->rot=turned;}}
 BtlObjPose_CalcMatrices(o);
}




int Port_StoryTailBase(int objId,int node,Vec4*out){
 extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=(BobjObj* __ptr32 __uptr )BtlObj_Get(objId);BobjPart* __ptr32 __uptr p;
 if(!o||!out||node<0||node>=0x80||!(p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node)))return 0;
 *out=*(Vec4* __ptr32 __uptr )p->mtx.m[3];out->w=0x800000p-23f;return 1;
}



void*Port_StoryCapTexture(int objId){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=(BobjObj* __ptr32 __uptr )BtlObj_Get(objId);BobjTexTable* __ptr32 __uptr t;u8* __ptr32 __uptr r;
 if(!o||!(t=o->mdl.faceTex)||!t->count||t->count>128)return 0;r=t->rec+(t->count-1)*64;{static int seen[32];extern void Port_Dbg3(const char*,int,int,int,int);int k=objId&31;if(seen[k]!=(int)t->count){seen[k]=t->count;Port_Dbg3("story cap table obj/count/marker/rec",objId,t->count,*(u32* __ptr32 __uptr )(r+40),(int)r);}}return *(u32* __ptr32 __uptr )(r+40)==0x5354554d?r:0;
}
int Port_StoryModelScale(int objId){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=(BobjObj* __ptr32 __uptr )BtlObj_Get(objId);return o?(int)(o->xf.scale*0x9c4000p-10f):0;}




int Port_StoryArmCapVertex(int objId,int index,Vec4*out){
 static const float ring[10][3]={{0xfc779ap-22f,(-0x8618fcp-19f),(-0xb652bdp-25f)},{0x810481p-21f,(-0x848312p-19f),(-0x8fc504p-24f)},{0x8b79a6p-21f,(-0xffbe0dp-20f),(-0xb6a7efp-24f)},{0x8b2474p-21f,(-0xf82a99p-20f),(-0xd8c7e2p-25f)},{0x8b1412p-21f,(-0xf57fcbp-20f),0x8a71dep-25f},{0x8adab9p-21f,(-0xf967a0p-20f),0xe985f0p-24f},{0x8e5d63p-21f,(-0x827559p-19f),0x90fc50p-23f},{0x94346dp-21f,(-0x871e83p-19f),0xdd288cp-24f},{0x888587p-21f,(-0x88da1cp-19f),0xd1de69p-25f},{0x8507c8p-21f,(-0x885e35p-19f),(-0xdfa43fp-29f)}};extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=(BobjObj* __ptr32 __uptr )BtlObj_Get(objId);BobjPart* __ptr32 __uptr p;Vec4 local={0,0,0,1};int i,j;
 if(!o||!out||index<0||index>10||!(p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,33)))return 0;
 if(index==10){for(i=0;i<10;i++)for(j=0;j<3;j++)((float* __ptr32 __uptr )&local)[j]+=ring[i][j]*0xccccccp-27f;}
 else for(j=0;j<3;j++)((float* __ptr32 __uptr )&local)[j]=ring[index][j];
 local.x-=0xbce5a0p-22f;local.y-=(-0x836770p-19f);local.z-=0xbe6271p-25f;
 Mtx_MulVec4(out,&p->mtx,&local);out->w=1;return 1;
}




int Port_StoryTailCapVertex(int objId,int index,Vec4*out){
 static const float ring[6][3]={{(-0xd71412p-23f),(-0xd18e56p-19f),0x9be90fp-21f},{0,(-0xd4c189p-19f),0x9be90fp-21f},{0xd71412p-23f,(-0xd18e56p-19f),0x9be90fp-21f},{0xd71412p-23f,(-0xbe507cp-19f),0xc8a4a8p-21f},{0,(-0xb983afp-19f),0xb57175p-21f},{(-0xd71412p-23f),(-0xbe507cp-19f),0xc8a4a8p-21f}};
 extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=(BobjObj* __ptr32 __uptr )BtlObj_Get(objId);BobjPart* __ptr32 __uptr p;Vec4 local={0,0,0,1};int i,j,k;float dx,dy,len;
 if(!o||!out||index<0||index>24||!(p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,3)))return 0;
 if(index==12){local.x=0;local.y=(-0xc7ab26p-19f);local.z=0x8f020cp-20f;}
 else {k=index>=13?index-13:index;i=k/2;for(j=0;j<3;j++)((float* __ptr32 __uptr )&local)[j]=k&1?(ring[i][j]+ring[(i+1)%6][j])*0x800000p-24f:ring[i][j];
  if(index<12){dx=local.x;dy=local.y+0xc7ab26p-19f;len=Port_sqrtf(dx*dx+dy*dy);if(len<0x83126ep-33f)len=1;local.x=dx*0xc66666p-23f/len;local.y=(-0xc7ab26p-19f)+dy*0xc66666p-23f/len;local.z=0x8f020cp-20f;}}
 local.x-=0x8a6984p-28f;local.y-=(-0xbc1c3fp-19f);local.z-=(-0x8a697ap-23f);Mtx_MulVec4(out,&p->mtx,&local);out->w=1;return 1;
}





void Port_StoryBlendSampledPose(void*raw,int capture,int weightQ12){
 BobjObj* __ptr32 __uptr o=raw;float t,w;BobjPart* __ptr32 __uptr root;if(!o)return;
 if(capture){BtlObjAnim_StartBlend(o,0x800000p-23f);return;}
 t=weightQ12/0x800000p-11f;if(t<0)t=0;if(t>1)t=1;o->anim.blend=t;
 BtlObjAnim_SamplePose(o);


 w=t*t*(0xc00000p-22f-0x800000p-22f*t);root=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,0);
 if(root){Vec4_Lerp(&root->pos,&root->fromPos,&root->pos,w);Quat_Slerp(&root->rot,&root->rot,&root->fromRot,w);}
 BtlObjPose_CalcMatrices((void* __ptr32 __uptr )o);o->anim.blend=0;
}





void Port_StoryAttachBack(int childId,int holderId,float backDistance){
 extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr c=BtlObj_Get(childId),* __ptr32 __uptr h=BtlObj_Get(holderId);BobjPart* __ptr32 __uptr cp,* __ptr32 __uptr hp;
 Mtx44 from,to,inv,delta,result;int i,j,k;
 if(!c||!h||!(cp=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )c,17))||!(hp=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )h,17)))return;
 from=cp->mtx;to=hp->mtx;
 for(i=0;i<3;i++){float a=0,b=0;for(j=0;j<3;j++){a+=from.m[i][j]*from.m[i][j];b+=to.m[i][j]*to.m[i][j];}
  a=Port_sqrtf(a);b=Port_sqrtf(b);if(a<0x83126ep-33f||b<0x83126ep-33f)return;
  for(j=0;j<3;j++){from.m[i][j]/=a;to.m[i][j]/=b;}}
 for(j=0;j<3;j++)to.m[3][j]+=to.m[2][j]*backDistance;
 Mtx_InverseRT(&inv,&from);
 for(i=0;i<4;i++)for(j=0;j<4;j++){delta.m[i][j]=0;for(k=0;k<4;k++)delta.m[i][j]+=inv.m[i][k]*to.m[k][j];}
 for(i=0;i<4;i++)for(j=0;j<4;j++){result.m[i][j]=0;for(k=0;k<4;k++)result.m[i][j]+=c->xf.mtx.m[i][k]*delta.m[k][j];}
 BtlObjXf_SetMtx(c,&result);BtlObjPose_CalcMatrices(c);
}





int Port_StorySampleChapterClip(int objId,int bank,int motion,int frameQ8){
 extern const void*Port_StoryClipBytes(int,int);extern void*BtlObj_Get(int);
 BobjObj* __ptr32 __uptr o=BtlObj_Get(objId);const void* __ptr32 __uptr src;int size;static const void* __ptr32 __uptr last[32];static BobjObj* __ptr32 __uptr owner[32];
 if(!o||objId<0||objId>=32||!(src=Port_StoryClipBytes(bank,motion)))return 0;
 if(owner[objId]!=o||last[objId]!=src||o->anim.layer[0].id!=motion||o->anim.layer[0].data!=o->work->layer[0]){
  Bpe_Decode((void* __ptr32 __uptr )src,o->work->layer[0],&size);
  if(size<0x94||size>0xC000||!Port_AnimValidateChannels((BobjAnim* __ptr32 __uptr )o->work->layer[0],size))return 0;
  o->anim.layer[0].data=(BobjAnim* __ptr32 __uptr )o->work->layer[0];o->anim.layer[0].data->eventCount=0;
  o->anim.layer[0].length=o->anim.layer[0].data->length;o->anim.layer[0].id=motion;
  o->anim.manual=1;o->anim.blend=0;owner[objId]=o;last[objId]=src;
 }
 return Port_StorySampleObjectFrameQ8(o,frameQ8);
}






static Mtx44 sStoryPointArm[14];static Quat sStoryPointRot[14];static unsigned sStoryPointValid;
void Port_StoryCapturePointArm(int id){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);int i;sStoryPointValid=0;if(!o)return;for(i=0;i<13;i++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19+i);if(!p)continue;sStoryPointArm[i]=p->mtx;sStoryPointRot[i]=p->rot;sStoryPointValid|=1u<<i;}}
void Port_StoryApplyPointArm(int id,float yaw){
 extern void*BtlObj_Get(int);extern void Port_Dbg3(const char*,int,int,int,int);
 static BobjObj* __ptr32 __uptr owner;static float lastYaw;static Quat aim;static int valid;
 BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjPart* __ptr32 __uptr shoulder,* __ptr32 __uptr hand,* __ptr32 __uptr elbow;int n,i,j,trial,pass;float best=(-0x800000p-22f),len,dot;Quat original,delta,conj,candidate,winner;Mtx44 parent,inv;Vec4 from,to,world={Port_sinf(yaw),0,Port_cosf(yaw),0};
 if(!o||!(sStoryPointValid&1u)||!(sStoryPointValid&4u)||!(shoulder=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19))||!(hand=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,21)))return;
 {BobjPart* __ptr32 __uptr torso=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,17);BobjPart* __ptr32 __uptr head=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,46);if(torso){Quat base=torso->rot,turn,q,chosen;float score=(-0xad78ebp43f),angle=0;int k;for(k=0;k<2;k++){float a=k?0xe66666p-24f:(-0xe66666p-24f),v;Quat_FromAxisAngle(&turn,0,1,0,a);Quat_Mul(&q,&base,&turn);torso->rot=q;BtlObjPose_CalcMatrices(o);v=(shoulder->mtx.m[3][0]-torso->mtx.m[3][0])*world.x+(shoulder->mtx.m[3][2]-torso->mtx.m[3][2])*world.z;if(v>score){score=v;chosen=q;angle=a;}}torso->rot=chosen;if(head){Quat_FromAxisAngle(&turn,0,1,0,-angle);Quat_Mul(&q,&head->rot,&turn);head->rot=q;}}}BtlObjPose_CalcMatrices(o);
 for(n=0;n<13;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19+n);if(p&&(sStoryPointValid>>n&1u))p->rot=sStoryPointRot[n];}
 elbow=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,20);if(elbow)Quat_SetIdentity(&elbow->rot);
 if(valid&&owner==o&&Port_fabsf(lastYaw-yaw)<0x83126ep-33f){shoulder->rot=aim;BtlObjPose_CalcMatrices(o);return;}
 BtlObjPose_CalcMatrices(o);


 for(pass=0;pass<2;pass++){
  parent=shoulder->parent;for(i=0;i<3;i++){len=0;for(j=0;j<3;j++)len+=parent.m[i][j]*parent.m[i][j];len=Port_sqrtf(len);if(len<0x83126ep-33f)return;for(j=0;j<3;j++)parent.m[i][j]/=len;}Mtx_InverseRT(&inv,&parent);
  {float a[3];for(i=0;i<3;i++)a[i]=hand->mtx.m[3][i]-shoulder->mtx.m[3][i];len=Port_sqrtf(a[0]*a[0]+a[1]*a[1]+a[2]*a[2]);if(len<0x83126ep-33f)return;
   for(j=0;j<3;j++){((float* __ptr32 __uptr )&from)[j]=((float* __ptr32 __uptr )&to)[j]=0;for(i=0;i<3;i++){((float* __ptr32 __uptr )&from)[j]+=a[i]/len*inv.m[i][j];((float* __ptr32 __uptr )&to)[j]+=((float* __ptr32 __uptr )&world)[i]*inv.m[i][j];}}from.w=to.w=0;}
  Quat_FromVectors(&delta,&from,&to,0x800000p-23f);Quat_Conjugate(&conj,&delta);original=shoulder->rot;winner=original;best=-2;
  for(trial=0;trial<4;trial++){if(trial==0)Quat_Mul(&candidate,&delta,&original);else if(trial==1)Quat_Mul(&candidate,&original,&delta);else if(trial==2)Quat_Mul(&candidate,&conj,&original);else Quat_Mul(&candidate,&original,&conj);
   shoulder->rot=candidate;BtlObjPose_CalcMatrices(o);{float x=hand->mtx.m[3][0]-shoulder->mtx.m[3][0],y=hand->mtx.m[3][1]-shoulder->mtx.m[3][1],z=hand->mtx.m[3][2]-shoulder->mtx.m[3][2];len=Port_sqrtf(x*x+y*y+z*z);dot=len>0x83126ep-33f?(x*world.x+z*world.z)/len:-2;}if(dot>best){best=dot;winner=candidate;}}
  shoulder->rot=winner;BtlObjPose_CalcMatrices(o);if(best>0xffbe76p-24f)break;
 }
 aim=shoulder->rot;owner=o;lastYaw=yaw;valid=1;Port_Dbg3("story pointing arm alignment",id,(int)(best*1000),(int)(len*100),0);
}

int Port_StoryFinalClipCenter(int id,Vec4*out){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjPart* __ptr32 __uptr p;float frame,prev,blend;if(!o||!out)return 0;frame=o->anim.frame;prev=o->anim.prevFrame;blend=o->anim.blend;if(!Port_StorySampleObjectFrame(o,10000))return 0;p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,3);if(!p)return 0;out->x=p->mtx.m[3][0];out->y=p->mtx.m[3][1];out->z=p->mtx.m[3][2];out->w=1;Port_StorySampleObjectFrameQ8(o,(int)(frame*256));o->anim.prevFrame=prev;o->anim.blend=blend;return 1;}



void Port_StoryIdlePointBase(int id){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);if(o){BtlObjAnim_Play((void* __ptr32 __uptr )o,0,0,1);Port_StorySampleObjectFrame(o,0);}}



void Port_StoryMourningHead(int id){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);int n;if(!o)return;for(n=46;n<=47;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);if(p)Quat_SetIdentity(&p->rot);}BtlObjPose_CalcMatrices(o);}



void Port_StoryAlignCorpse(int id,const Vec4*center,float floor){
 extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjPart* __ptr32 __uptr p;Mtx44 m;float bottom=(-0xad78ebp43f),dx,dz,dy;int i;if(!o||!center)return;
 p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,3);if(!p)return;dx=center->x-p->mtx.m[3][0];dz=center->z-p->mtx.m[3][2];
                                                                                                                               {BobjBone* __ptr32 __uptr b=o->mdl.nodes;int guard=0;while(b&&guard++<71){if(b->id>=3&&b->id<=47){p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,b->id);if(p&&p->mtx.m[3][1]>bottom)bottom=p->mtx.m[3][1];}if(b->last||b->next<=0)break;b=(BobjBone* __ptr32 __uptr )((u8* __ptr32 __uptr )b+b->next);}}
 dy=floor-bottom;{extern void Port_Dbg3(const char*,int,int,int,int);static int once;if(!once++){Port_Dbg3("story corpse alignment diagnostic",(int)(floor*100),(int)(bottom*100),(int)(dy*100),(int)(o->xf.mtx.m[3][1]*100));}}if(bottom<(-0x8ac723p40f)||Port_fabsf(dy)>0xc80000p-16f)return;m=o->xf.mtx;m.m[3][0]+=dx;m.m[3][1]+=dy;m.m[3][2]+=dz;BtlObjXf_SetMtx(o,&m);BtlObjPose_CalcMatrices(o);
}



void Port_StoryOffsetVisual(int id,const Vec4*d){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);Mtx44 m;if(!o||!d)return;m=o->xf.mtx;m.m[3][0]+=d->x;m.m[3][1]+=d->y;m.m[3][2]+=d->z;BtlObjXf_SetMtx(o,&m);BtlObjPose_CalcMatrices(o);}




static BobjObj* __ptr32 __uptr sStoryForearm;static Vec4 sStoryForearmVelocity;static float sStoryForearmFloor,sStoryForearmGravity,sStoryForearmThickness;static int sStoryForearmGrounded;
void Port_StoryDetachedClear(void){sStoryForearm=0;}
int Port_StoryDetachedNodeVisible(void*obj,int node){return obj!=(void* __ptr32 __uptr )sStoryForearm||(node>=34&&node<=44);}
int Port_StoryDetachedCapture(int source,int dest,float floor,float h){
 extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr a=BtlObj_Get(source),* __ptr32 __uptr b=BtlObj_Get(dest);BobjBone* __ptr32 __uptr bone;int guard=0;if(!a||!b)return 0;
 b->xf=a->xf;b->look=a->look;bone=a->mdl.nodes;
 while(bone&&guard++<71){BobjPart* __ptr32 __uptr x=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )a,bone->id),* __ptr32 __uptr y=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )b,bone->id);if(x&&y){y->pos=x->pos;y->rot=x->rot;y->mtx=x->mtx;y->parent=x->parent;}if(bone->last||bone->next<=0)break;bone=(BobjBone* __ptr32 __uptr )((u8* __ptr32 __uptr )bone+bone->next);}
 sStoryForearm=b;sStoryForearmGrounded=0;sStoryForearmThickness=h*0x8f5c28p-28f;sStoryForearmFloor=floor;sStoryForearmGravity=h*0xc49ba5p-32f;sStoryForearmVelocity=(Vec4){h*0x9374bcp-29f,-h*0xa3d70ap-28f,h*0xa3d70ap-30f,0};return 1;
}


static float story_arm_bottom(BobjObj*o){float low=(-0xad78ebp43f);int n;for(n=34;n<=44;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);if(p&&p->mtx.m[3][1]>low)low=p->mtx.m[3][1];}return low+sStoryForearmThickness;}
static void story_arm_rotate_vec(float*v,const Vec4*a,float c,float sn){float x=v[0],y=v[1],z=v[2],d=(x*a->x+y*a->y+z*a->z)*(1-c);v[0]=x*c+(a->y*z-a->z*y)*sn+a->x*d;v[1]=y*c+(a->z*x-a->x*z)*sn+a->y*d;v[2]=z*c+(a->x*y-a->y*x)*sn+a->z*d;}
static void story_arm_lie_flat(BobjObj*o){BobjPart* __ptr32 __uptr elbow=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,34),* __ptr32 __uptr hand=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,35);BobjBone* __ptr32 __uptr b=o->mdl.nodes;Vec4 pivot,v,target,axis;float len,flat,c,sn;int guard=0,i,j;if(!elbow||!hand)return;pivot=*(Vec4* __ptr32 __uptr )elbow->mtx.m[3];v.x=hand->mtx.m[3][0]-pivot.x;v.y=hand->mtx.m[3][1]-pivot.y;v.z=hand->mtx.m[3][2]-pivot.z;len=Port_sqrtf(v.x*v.x+v.y*v.y+v.z*v.z);flat=Port_sqrtf(v.x*v.x+v.z*v.z);if(len<0x83126ep-33f)return;v.x/=len;v.y/=len;v.z/=len;target=(Vec4){flat>0x83126ep-33f?v.x*len/flat:1,0,flat>0x83126ep-33f?v.z*len/flat:0,0};axis=(Vec4){v.y*target.z,v.z*target.x-v.x*target.z,-v.y*target.x,0};sn=Port_sqrtf(axis.x*axis.x+axis.y*axis.y+axis.z*axis.z);if(sn<0x83126ep-33f)return;axis.x/=sn;axis.y/=sn;axis.z/=sn;c=v.x*target.x+v.z*target.z;
 while(b&&guard++<71){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,b->id);if(p){Mtx44* __ptr32 __uptr m[2]={&p->mtx,&p->parent};for(j=0;j<2;j++){for(i=0;i<3;i++)story_arm_rotate_vec(m[j]->m[i],&axis,c,sn);for(i=0;i<3;i++)m[j]->m[3][i]-=((float* __ptr32 __uptr )&pivot)[i];story_arm_rotate_vec(m[j]->m[3],&axis,c,sn);for(i=0;i<3;i++)m[j]->m[3][i]+=((float* __ptr32 __uptr )&pivot)[i];}}if(b->last||b->next<=0)break;b=(void* __ptr32 __uptr )((u8* __ptr32 __uptr )b+b->next);}}
void Port_StoryDetachedMove(void){BobjObj* __ptr32 __uptr o=sStoryForearm;BobjBone* __ptr32 __uptr bone;BobjPart* __ptr32 __uptr p;float low;int k,guard=0;if(!o||sStoryForearmGrounded)return;low=story_arm_bottom(o);if(low<(-0x8ac723p40f))return;sStoryForearmVelocity.y+=sStoryForearmGravity;
 if(low+sStoryForearmVelocity.y>=sStoryForearmFloor-0xa3d70ap-27f){story_arm_lie_flat(o);low=story_arm_bottom(o);sStoryForearmVelocity.y=sStoryForearmFloor-0xa3d70ap-27f-low;sStoryForearmGravity=0;sStoryForearmVelocity.x=0;sStoryForearmVelocity.z=0;sStoryForearmGrounded=1;}
 bone=o->mdl.nodes;while(bone&&guard++<71){p=(BobjPart* __ptr32 __uptr )(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,bone->id);if(p)for(k=0;k<3;k++){p->mtx.m[3][k]+=((float* __ptr32 __uptr )&sStoryForearmVelocity)[k];p->parent.m[3][k]+=((float* __ptr32 __uptr )&sStoryForearmVelocity)[k];}if(bone->last||bone->next<=0)break;bone=(void* __ptr32 __uptr )((u8* __ptr32 __uptr )bone+bone->next);}for(k=0;k<3;k++){o->xf.mtx.m[3][k]+=((float* __ptr32 __uptr )&sStoryForearmVelocity)[k];((float* __ptr32 __uptr )&o->xf.rootPos)[k]+=((float* __ptr32 __uptr )&sStoryForearmVelocity)[k];}
}





int Port_StoryRetargetClip(int id,int source,int bank,int motion,int frameQ8){
 extern const void*Port_StoryClipBytes(int,int);extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id),* __ptr32 __uptr src=BtlObj_Get(source);const void* __ptr32 __uptr bytes;int size;BobjAnim* __ptr32 __uptr a;
 if(!o||!src||!(bytes=Port_StoryClipBytes(bank,motion)))return 0;
 Bpe_Decode((void* __ptr32 __uptr )bytes,o->work->layer[0],&size);a=(BobjAnim* __ptr32 __uptr )o->work->layer[0];if(size<0x94||size>0xC000||!Port_AnimValidateChannels(a,size))return 0;
 BtlObjAnim_Retarget(a,o,src,0,0);a->eventCount=0;o->anim.layer[0].data=a;o->anim.layer[0].length=a->length;o->anim.layer[0].id=motion;o->anim.manual=1;o->anim.blend=0;
 return Port_StorySampleObjectFrameQ8(o,frameQ8);
}

void Port_StoryTailBasePose(int id,int source){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjBone* __ptr32 __uptr b;Vec4 pos[71];Quat rot[71],arm[26];unsigned char valid[71]={0};int guard=0,n;if(!o)return;Port_StoryIdlePointBase(id);b=o->mdl.nodes;
 while(b&&guard++<71){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,b->id);if(p&&b->id<71){pos[b->id]=p->pos;rot[b->id]=p->rot;valid[b->id]=1;}if(b->last||b->next<=0)break;b=(void* __ptr32 __uptr )((u8* __ptr32 __uptr )b+b->next);}
 if(!Port_StoryRetargetClip(id,source,16,284,120*256))return;for(n=19;n<=44;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);arm[n-19]=p?p->rot:(Quat){0,0,0,1};}
 for(n=0;n<71;n++)if(valid[n]){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);if(p){p->pos=pos[n];p->rot=n>=19&&n<=44?arm[n-19]:rot[n];}}BtlObjPose_CalcMatrices(o);
}
static void story_aim_joint(BobjObj*o,int joint,int end,const Vec4*target){
 BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,joint),* __ptr32 __uptr e=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,end);int pass,i,j,k;float len,best;Mtx44 parent,inv;Vec4 from,to,want;Quat delta,conj,base,q,win;
 if(!p||!e)return;
 for(pass=0;pass<2;pass++){
  parent=p->parent;for(i=0;i<3;i++){len=0;for(j=0;j<3;j++)len+=parent.m[i][j]*parent.m[i][j];len=Port_sqrtf(len);if(len<0x83126ep-33f)return;for(j=0;j<3;j++)parent.m[i][j]/=len;}Mtx_InverseRT(&inv,&parent);
  want.x=target->x-p->mtx.m[3][0];want.y=target->y-p->mtx.m[3][1];want.z=target->z-p->mtx.m[3][2];len=Port_sqrtf(want.x*want.x+want.y*want.y+want.z*want.z);if(len<0x83126ep-33f)return;want.x/=len;want.y/=len;want.z/=len;
  for(j=0;j<3;j++){((float* __ptr32 __uptr )&from)[j]=((float* __ptr32 __uptr )&to)[j]=0;for(i=0;i<3;i++){((float* __ptr32 __uptr )&from)[j]+=(e->mtx.m[3][i]-p->mtx.m[3][i])*inv.m[i][j];((float* __ptr32 __uptr )&to)[j]+=((float* __ptr32 __uptr )&want)[i]*inv.m[i][j];}}from.w=to.w=0;
  Vec3_Normalize(&from,&from);if(from.x*to.x+from.y*to.y+from.z*to.z<(-0xfff972p-24f)){Vec4 axis={-from.y,from.x,0,0};if(Port_fabsf(from.z)>0xe66666p-24f)axis=(Vec4){0,-from.z,from.y,0};Vec3_Normalize(&axis,&axis);Quat_FromAxisAngle(&delta,axis.x,axis.y,axis.z,0xc90fdap-22f);}else Quat_FromVectors(&delta,&from,&to,0x800000p-23f);
  Quat_Conjugate(&conj,&delta);base=p->rot;win=base;best=-2;
  for(k=0;k<4;k++){if(k==0)Quat_Mul(&q,&delta,&base);else if(k==1)Quat_Mul(&q,&base,&delta);else if(k==2)Quat_Mul(&q,&conj,&base);else Quat_Mul(&q,&base,&conj);p->rot=q;BtlObjPose_CalcMatrices(o);
   {float x=e->mtx.m[3][0]-p->mtx.m[3][0],y=e->mtx.m[3][1]-p->mtx.m[3][1],z=e->mtx.m[3][2]-p->mtx.m[3][2],v;len=Port_sqrtf(x*x+y*y+z*z);v=len>0x83126ep-33f?(x*want.x+y*want.y+z*want.z)/len:-2;if(v>best){best=v;win=q;}}}
  p->rot=win;BtlObjPose_CalcMatrices(o);if(best>0xffbe76p-24f)break;
 }
}
static void story_reach_hand(BobjObj*o,int shoulder,int elbow,int hand,const Vec4*target){
 BobjPart* __ptr32 __uptr s=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,shoulder),* __ptr32 __uptr e=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,elbow),* __ptr32 __uptr h=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,hand);Vec4 d,b,w;float l1,l2,len,along,bend,projection;int i;
 if(!s||!e||!h)return;l1=l2=len=0;for(i=0;i<3;i++){float x=e->mtx.m[3][i]-s->mtx.m[3][i],y=h->mtx.m[3][i]-e->mtx.m[3][i];l1+=x*x;l2+=y*y;((float* __ptr32 __uptr )&d)[i]=((const float* __ptr32 __uptr )target)[i]-s->mtx.m[3][i];len+=((float* __ptr32 __uptr )&d)[i]*((float* __ptr32 __uptr )&d)[i];}l1=Port_sqrtf(l1);l2=Port_sqrtf(l2);len=Port_sqrtf(len);if(l1<0x83126ep-33f||l2<0x83126ep-33f||len<0x83126ep-33f)return;
 for(i=0;i<3;i++)((float* __ptr32 __uptr )&d)[i]/=len;if(len>(l1+l2)*0xfeb851p-24f)len=(l1+l2)*0xfeb851p-24f;if(len<Port_fabsf(l1-l2)+0x83126ep-33f)len=Port_fabsf(l1-l2)+0x83126ep-33f;
 projection=0;for(i=0;i<3;i++){((float* __ptr32 __uptr )&b)[i]=e->mtx.m[3][i]-s->mtx.m[3][i];projection+=((float* __ptr32 __uptr )&b)[i]*((float* __ptr32 __uptr )&d)[i];}bend=0;for(i=0;i<3;i++){((float* __ptr32 __uptr )&b)[i]-=((float* __ptr32 __uptr )&d)[i]*projection;bend+=((float* __ptr32 __uptr )&b)[i]*((float* __ptr32 __uptr )&b)[i];}bend=Port_sqrtf(bend);if(bend<0x83126ep-33f){b=(Vec4){d.z,0,-d.x,0};Vec3_Normalize(&b,&b);}else for(i=0;i<3;i++)((float* __ptr32 __uptr )&b)[i]/=bend;
 along=(l1*l1-l2*l2+len*len)/(2*len);bend=l1*l1-along*along;bend=Port_sqrtf(bend>0?bend:0);for(i=0;i<3;i++)((float* __ptr32 __uptr )&w)[i]=s->mtx.m[3][i]+((float* __ptr32 __uptr )&d)[i]*along+((float* __ptr32 __uptr )&b)[i]*bend;w.w=1;
 story_aim_joint(o,shoulder,elbow,&w);story_aim_joint(o,elbow,hand,target);
}

void Port_StoryCrawlReach(int id,int right,float yaw,float floor,float reach){
 extern void *BtlObj_Get(int);
 BobjObj * __ptr32 __uptr obj=BtlObj_Get(id);
 int shoulder=right?33:19,elbow=shoulder+1,hand=shoulder+2;
 BobjPart * __ptr32 __uptr wrist;
 Vec4 target;
 float distance;
 if(!obj||!obj->mdl.param||reach<=0x0p0f)return;
 wrist=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )obj,hand);
 if(!wrist)return;
 target=*(Vec4* __ptr32 __uptr )wrist->mtx.m[3];
 distance=obj->mdl.param->height*0xa00000p-19f*0xf5c28fp-26f*reach;
 target.x+=Port_sinf(yaw)*distance;target.z+=Port_cosf(yaw)*distance;
 target.y+=(floor-0x800000p-23f-target.y)*reach;
 story_reach_hand(obj,shoulder,elbow,hand,&target);
}


int Port_StoryKienzanArm(int id,int donor,float weight){
 extern void *BtlObj_Get(int);
 BobjObj * __ptr32 __uptr obj=BtlObj_Get(id);
 Quat pose[13];
 unsigned valid=0;
 int i;
 if(!obj||!Port_StoryRetargetClip(id,donor,1016,330,6*256))return 0;
 for(i=0;i<13;i++){
  BobjPart * __ptr32 __uptr part=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )obj,19+i);
  if(part){pose[i]=part->rot;valid|=1u<<i;}
 }
 Port_StoryIdlePointBase(id);
 for(i=0;i<13;i++)if(valid>>i&1u){
  BobjPart * __ptr32 __uptr part=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )obj,19+i);
  Quat rot;
  if(part){Quat_Slerp(&rot,&part->rot,&pose[i],weight);part->rot=rot;}
 }
 BtlObjPose_CalcMatrices(obj);
 return valid!=0;
}

void Port_StoryTailGrip(int id,int target,int refresh){extern void*BtlObj_Get(int);extern void Port_Dbg3(const char*,int,int,int,int);static BobjObj* __ptr32 __uptr owner;static Quat rot[4];static const int node[4]={19,20,33,34};BobjObj* __ptr32 __uptr o=BtlObj_Get(id),* __ptr32 __uptr n=BtlObj_Get(target);Vec4 at;int i;if(!o||!n)return;
 if(refresh||owner!=o){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )n,6);if(!p)return;at=*(Vec4* __ptr32 __uptr )p->mtx.m[3];story_reach_hand(o,19,20,21,&at);p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )n,5);if(!p)return;at=*(Vec4* __ptr32 __uptr )p->mtx.m[3];story_reach_hand(o,33,34,35,&at);for(i=0;i<4;i++)rot[i]=((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node[i]))->rot;owner=o;
  {BobjPart* __ptr32 __uptr h=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,35);float x=h->mtx.m[3][0]-at.x,y=h->mtx.m[3][1]-at.y,z=h->mtx.m[3][2]-at.z;({ __auto_type __r2l10 = ((int)(Port_sqrtf(x*x+y*y+z*z)*100)); __auto_type __r2l11 = (id); __auto_type __r2l12 = ("story Piccolo tail grip gap"); Port_Dbg3(__r2l12, __r2l11, __r2l10, 0, 0); });}}
 for(i=0;i<4;i++)((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node[i]))->rot=rot[i];BtlObjPose_CalcMatrices(o);
}
static Vec4 sStoryElbowTarget;static int sStoryElbowTargetValid;
void Port_StoryElbowTarget(const Vec4*p){if(p){sStoryElbowTarget=*p;sStoryElbowTargetValid=1;}else sStoryElbowTargetValid=0;}
void Port_StoryLeanTo(int id,int target){extern void*BtlObj_Get(int);BobjObj* __ptr32 __uptr o=BtlObj_Get(id),* __ptr32 __uptr n=BtlObj_Get(target);BobjPart* __ptr32 __uptr spine,* __ptr32 __uptr head;Quat base,q,d,best;float score=(-0xad78ebp43f),dx,dz,len;int i;if(!o||!n||!(spine=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,16))||!(head=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,46)))return;base=spine->rot;best=base;dx=n->xf.mtx.m[3][0]-o->xf.mtx.m[3][0];dz=n->xf.mtx.m[3][2]-o->xf.mtx.m[3][2];len=Port_sqrtf(dx*dx+dz*dz);if(len<0xa3d70ap-30f)return;dx/=len;dz/=len;
 for(i=0;i<4;i++){float angle=(i&1)?(-0xe66666p-25f):0xe66666p-25f,v;Quat_FromAxisAngle(&d,i<2?1:0,0,i<2?0:1,angle);Quat_Mul(&q,&base,&d);spine->rot=q;BtlObjPose_CalcMatrices(o);v=(head->mtx.m[3][0]-o->xf.mtx.m[3][0])*dx+(head->mtx.m[3][2]-o->xf.mtx.m[3][2])*dz;if(v>score){score=v;best=q;}}spine->rot=best;BtlObjPose_CalcMatrices(o);
}
void Port_StoryElbowPose(int id,float yaw,float t,int refresh){extern void*BtlObj_Get(int);static BobjObj* __ptr32 __uptr owner;static float angle;static Quat base[4],end[4];static const int node[4]={17,19,20,46};BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjPart* __ptr32 __uptr p;Quat q;Vec4 to;float h;int i;if(!o)return;
 if(refresh||owner!=o||Port_fabsf(angle-yaw)>0x83126ep-33f){for(i=0;i<4;i++){p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node[i]);if(!p)return;base[i]=p->rot;}
  {Quat chosen=base[0],candidate;float best=(-0xad78ebp43f),turn=0,wx=-Port_sinf(yaw),wz=-Port_cosf(yaw);int k;for(k=0;k<2;k++){float angle=k?(-0xd99999p-24f):0xd99999p-24f,v;BobjPart* __ptr32 __uptr torso=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,17),* __ptr32 __uptr shoulder=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19);Quat_FromAxisAngle(&q,0,1,0,angle);Quat_Mul(&candidate,&base[0],&q);torso->rot=candidate;BtlObjPose_CalcMatrices(o);v=(shoulder->mtx.m[3][0]-torso->mtx.m[3][0])*wx+(shoulder->mtx.m[3][2]-torso->mtx.m[3][2])*wz;if(v>best){best=v;chosen=candidate;turn=angle;}}((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,17))->rot=chosen;Quat_FromAxisAngle(&q,0,1,0,turn*0xb33333p-25f);({ __auto_type __r2l13 = (&q); __auto_type __r2l14 = (&base[3]); __auto_type __r2l15 = (&((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,46))->rot); Quat_Mul(__r2l15, __r2l14, __r2l13); });}BtlObjPose_CalcMatrices(o);
  h=o->mdl.param->height*0xa00000p-19f;p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19);to=*(Vec4* __ptr32 __uptr )p->mtx.m[3];if(sStoryElbowTargetValid)to=sStoryElbowTarget;else{to.x+=(-Port_sinf(yaw)+Port_cosf(yaw)*0x999999p-26f)*h;to.z+=(-Port_cosf(yaw)-Port_sinf(yaw)*0x999999p-26f)*h;to.y+=h*0xa3d70ap-27f;}story_aim_joint(o,19,20,&to);
  p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19);to=*(Vec4* __ptr32 __uptr )p->mtx.m[3];to.x+=Port_sinf(yaw)*h*0xe147aep-26f;to.z+=Port_cosf(yaw)*h*0xe147aep-26f;to.y-=h*0xa3d70ap-27f;story_aim_joint(o,20,21,&to);
  for(i=0;i<4;i++)end[i]=((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node[i]))->rot;owner=o;angle=yaw;
 }
 if(t<0)t=0;if(t>1)t=1;t=t*t*(3-2*t);for(i=0;i<4;i++)({ __auto_type __r2l16 = (t); __auto_type __r2l17 = (&end[i]); __auto_type __r2l18 = (&base[i]); __auto_type __r2l19 = (&((BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,node[i]))->rot); Quat_Slerp(__r2l19, __r2l18, __r2l17, __r2l16); });BtlObjPose_CalcMatrices(o);
}





void Port_StoryElbowRecoilBlend(int id,float t,int capture){
 extern void*BtlObj_Get(int);static BobjObj* __ptr32 __uptr owner;static Vec4 pos[47];static Quat rot[47];static unsigned char valid[47];BobjObj* __ptr32 __uptr o=BtlObj_Get(id);BobjBone* __ptr32 __uptr b;int guard=0,n;if(!o)return;
 if(capture){memset(valid,0,sizeof(valid));b=o->mdl.nodes;while(b&&guard++<71){n=b->id;if(n<47){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);if(p){pos[n]=p->pos;rot[n]=p->rot;valid[n]=1;}}if(b->last||b->next<=0)break;b=(void* __ptr32 __uptr )((u8* __ptr32 __uptr )b+b->next);}owner=o;return;}
 if(owner!=o)return;if(t<0)t=0;if(t>1)t=1;t=t*t*(3-2*t);
 for(n=0;n<47;n++)if(valid[n]){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,n);Quat q;if(!p)continue;Quat_Slerp(&q,&rot[n],&p->rot,t);p->rot=q;p->pos.x=pos[n].x+(p->pos.x-pos[n].x)*t;p->pos.y=pos[n].y+(p->pos.y-pos[n].y)*t;p->pos.z=pos[n].z+(p->pos.z-pos[n].z)*t;}BtlObjPose_CalcMatrices(o);
}



void Port_StoryChargeArm(void*raw,int capture){static Quat pose[13];static void* __ptr32 __uptr owner;BobjObj* __ptr32 __uptr o=raw;int n;if(!o)return;if(capture)owner=o;else if(owner!=o)return;
 for(n=0;n<13;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,19+n);if(p){if(capture)pose[n]=p->rot;else p->rot=pose[n];}}if(!capture)BtlObjPose_CalcMatrices(o);
}




void Port_StoryShieldRecoil(void*raw,int age){BobjObj* __ptr32 __uptr o=raw;BobjPart* __ptr32 __uptr p;Quat turn,q;float t;int i;if(!o||age<=0||age>=70)return;
 t=age<10?age/0xa00000p-20f:(70-age)/0xf00000p-18f;
 for(i=0;i<2;i++){p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,i?46:17);if(!p)continue;Quat_FromAxisAngle(&turn,1,0,0,t*(i?0xf5c28fp-27f:(-0xb851ebp-26f)));Quat_Mul(&q,&p->rot,&turn);p->rot=q;}
 BtlObjPose_CalcMatrices(o);
}





void Port_StoryKneelUpper(void*raw,int capture){
 static Quat pose[32];static unsigned valid;static void* __ptr32 __uptr owner;BobjObj* __ptr32 __uptr o=raw;int n;
 if(!o)return;if(capture){owner=o;valid=0;}else if(owner!=o)return;
 for(n=0;n<32;n++){BobjPart* __ptr32 __uptr p=(BobjPart* __ptr32 __uptr )BtlObj_GetNode((void* __ptr32 __uptr )o,16+n);if(!p)continue;
  if(capture){pose[n]=p->rot;valid|=1u<<n;}else if(valid&(1u<<n))p->rot=pose[n];}
 if(!capture)BtlObjPose_CalcMatrices(o);
}
