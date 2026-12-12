#ifdef PORT
extern u8 *BtlObj_GetNode(void *,s32);
extern void SpaceWish_ApplyCamera(float, float, float, float, float);
typedef struct WishJointPose { int node,parent; float basis[4][3]; } WishJointPose;
static const WishJointPose spacePose[] = {
#include "pose.inc"
};
extern float Mathf_Sin(float);
typedef struct { int offset; float u,v; } SkyPoint;
typedef struct { int unused; u8 *data; } WishStage;
extern WishStage *gBtlStage;
static const SkyPoint skyPoints[]={
#include "cielo.inc"
};
typedef struct { int offset,phase; float coords[12]; } StarFacet;
static const StarFacet facets[]={
#include "facetas.inc"
};
static float SpaceWish_Ease(float t) {
    if(t<0) return 0;
    if(t>1) return 1;
    return t*t*(3-2*t);
}
static void SpaceWish_Motion(u8 *dragon,int frame,int motion) {
    int i,j,k;
    float u=motion?(frame%32768)/32768.f:0;
    float v=motion?.012f*Mathf_Sin(frame*.004f):0;
    u8 *file=*(u8 **)(dragon+0x18);
    if(gBtlStage && gBtlStage->data){
        for(i=0;i<(int)(sizeof(skyPoints)/sizeof(skyPoints[0]));++i){
            const SkyPoint *pt=&skyPoints[i];
            float *uv=(float *)((u8 *)gBtlStage+pt->offset);
            uv[0]=pt->u+u;uv[1]=pt->v+v;
        }
    }
    if(!file || *(u32 *)(file+144)!=0x544e4c47 || *(u32 *)(file+152)!=24)return;
    for(i=0;i<(int)(sizeof(facets)/sizeof(facets[0]));++i){
        const StarFacet *f=&facets[i];
        int age=(frame+f->phase)%132;
        float glow=motion?SpaceWish_Ease(1.f-(age>10?age-10:10-age)/10.f):0;
        u8 *pos=file+*(u32 *)(file+108)+f->offset;
        for(j=0;j<3;++j){
            float *vert=(float *)(pos+j*48);
            for(k=0;k<3;++k)vert[k]=f->coords[k]+glow*(f->coords[3+j*3+k]-f->coords[k]);
            vert[8]=(3.f+.5f)/16.f;
        }
    }
}
typedef struct {int offset; float x,y,nx,ny;} WishElbowVertex;
static const WishElbowVertex wishElbows[]={
#include "codos.inc"
};
static void SpaceWish_WeldElbows(u8 *obj,float amplitude){
    u8 *file=*(u8 **)(obj+0x18);
    int i;
    if(!file || *(u32 *)(file+144)!=0x544e4c47)return;
    for(i=0;i<(int)(sizeof(wishElbows)/sizeof(wishElbows[0]));++i){
        const WishElbowVertex *v=&wishElbows[i];
        float side=v->x<0?-1.f:1.f;
        float roll=-side*amplitude,c=Mathf_Sin(roll+1.5707963f),s=Mathf_Sin(roll);
        float dx=v->x-side*12.f,dy=v->y+22.f;
        float *out=(float *)(file+*(u32 *)(file+108)+v->offset);
        out[0]=side*12.f+c*dx-s*dy;out[1]=-22.f+s*dx+c*dy;
        out[4]=c*v->nx-s*v->ny;out[5]=s*v->nx+c*v->ny;
    }
}


/* Orbital angle (radians) sampled every eight native scene updates from
   the GT farewell. Translation and changes of the ring plane are excluded. */
static float SpaceWish_OrbitAngle(float elapsed, int motion){
    static const float angles[]={
        0.f,1.8231f,3.6461f,5.4692f,7.2925f,9.1155f,10.9386f,
        12.7617f,14.7782f,16.9105f,19.0428f,21.1396f,23.2719f,
        25.3686f,28.6052f,31.8563f,35.2072f,38.5604f,41.5871f,
        43.3138f,44.0271f
    };
    if(!motion)return elapsed*.005f;
    if(elapsed<=1)return 0.f;
    float frame=elapsed-1;
    int sample=(int)(frame/8.f);
    int last=sizeof(angles)/sizeof(angles[0])-1;
    if(sample>=last)return angles[last];
    return angles[sample]+(angles[sample+1]-angles[sample])*(frame-8.f*sample)*.125f;
}
static void SpaceWish_Direct(float frame) {
    u8 *dragon=gShenScene->actor[0].obj,*balls=gShenScene->actor[1].obj;
    int i,j,k;
    int motion=Port_Setting("mod_title_motion",1);
    int age=spaceCueFrame<0?-1:frame-spaceCueFrame;
    float flight=age<0?1:(motion?SpaceWish_Ease((age-26.f)/84.f):(age>=68?1:0));
    float trail=1-flight;
    float beat=motion?Mathf_Sin(frame*.044f):0;
    float yaw=motion?-.25f*trail+.105f*Mathf_Sin(frame*.024f):0;
    float cy=Mathf_Sin(yaw+1.5707963f), sy=Mathf_Sin(yaw);
    int farewell=orbitFrame>=0;
    int nativeIntro=entranceObj && age>=0 && motion && gShenScene->seq.step==1;
    int showDragon=!farewell && !nativeIntro && age>=0 && gShenScene->seq.step<5;
    static const float formation[7][2]={{0,-22},{-19,-11},{19,-11},{0,0},{-19,11},{19,11},{0,22}};
    if (!dragon || !balls) return;
    /* There is no receiving floor in this scene. */
    SHEN_OBJ_FLAGS(balls)&=~0x30000010u;
    SHEN_OBJ_FLAGS(dragon)&=~0x30000010u;
    if(entranceObj){
        SHEN_OBJ_FLAGS(entranceObj)&=~0x30000012u;
        if(nativeIntro) SHEN_OBJ_FLAGS(entranceObj)|=2u;
    }
    if(nativeIntro && getenv("BT3_SND_VERBOSE") && (age==0 || age%16==0)){
        u8 *neck=BtlObj_GetNode(entranceObj,5);
        if(neck) fprintf(stderr,"entrance age %d clip %.0f camera %.0f head %.2f %.2f %.2f\n",age, *(float *)(entranceObj+0xc78),DemoCam_GetTime(), ((Mtx44 *)(neck+16))->m[3][0],((Mtx44 *)(neck+16))->m[3][1],((Mtx44 *)(neck+16))->m[3][2]);
    }
    if(farewell){
        float elapsed=frame-orbitFrame;
        if(launchFrame>=0){
            float pull=motion?SpaceWish_Ease((frame-launchFrame)/36.f):1.f;
            SpaceWish_ApplyCamera(-23.f+5.f*pull,-5.f,-84.f-23.f*pull,0,0);
        }else if(motion && elapsed>=76){
            float slide=SpaceWish_Ease((elapsed-76.f)/80.f);
            SpaceWish_ApplyCamera(-49.f+7.f*slide,-12.f,-46.f-10.f*slide,0,.12f);
        }else SpaceWish_ApplyCamera(-29.f,-7.f,-70.f,0,0);
    }else if(farewellFrame>=0){
        float push=motion?SpaceWish_Ease((frame-farewellFrame)/44.f):.7f;
        SpaceWish_ApplyCamera(6.f-2.f*push,3.f-5.f*push,-98.f+42.f*push,0,0);
    }else if(age<0) SpaceWish_ApplyCamera(-23,-3,-65,0,0);
    else if(!nativeIntro) SpaceWish_ApplyCamera(6+9*trail,3-19*trail,-98+58*trail,0,0);
    SpaceWish_Motion(dragon,frame,motion);
    if (showDragon) {
        SpaceWish_WeldElbows(dragon,.17f*beat+.25f*trail);
        for(i=0;i<(int)(sizeof(spacePose)/sizeof(spacePose[0]));++i) {
            const WishJointPose *joint=&spacePose[i];
            u8 *part=BtlObj_GetNode(dragon,joint->node);
            Mtx44 *m;
            if(!part) continue;
            m=(Mtx44 *)(part+0x10);
            Mtx_StoreIdentity(m);
            {
                const float *bind=joint->basis[3];
                int wing=joint->node==8?-1:joint->node==14?1:0;
                float station=joint->node>=20?bind[2]/120.f:0;
                if(wing) station=12.4000034f/120.f;
                float wave=motion?Mathf_Sin(frame*.042f-station*5.8f):0;
                float roll=wing*(.17f*beat+.25f*trail);
                float cr=Mathf_Sin(roll+1.5707963f),sr=Mathf_Sin(roll);
                float px=wing*12.f,py=-22.f;
                float x=px+(bind[0]-px)*cr-(bind[1]-py)*sr;
                float y=py+(bind[0]-px)*sr+(bind[1]-py)*cr;
                float z=bind[2];
                /* Roll each wing about its root, then turn the entire actor in flight. */
                m->m[0][0]=cr*cy;m->m[0][1]=sr;m->m[0][2]=-cr*sy;
                m->m[1][0]=-sr*cy;m->m[1][1]=cr;m->m[1][2]=sr*sy;
                m->m[2][0]=sy;m->m[2][2]=cy;
                if(joint->node==6 || joint->node==7){
                    /* The posed model bakes the neck angle. Rotate the lower arcade
                       and tongue about the posed native hinge before world yaw. */
                    float angle=motion ? .045f+.065f*Mathf_Sin(frame*.106f) : .035f;
                    float sn=Mathf_Sin(angle),cs=Mathf_Sin(angle+1.5707963f);
                    float hy=-12.81f,hz=-16.53f;
                    y=hy+cs*(bind[1]-hy)-sn*(bind[2]-hz);
                    z=hz+sn*(bind[1]-hy)+cs*(bind[2]-hz);
                    m->m[1][0]=sn*sy; m->m[1][1]=cs; m->m[1][2]=sn*cy;
                    m->m[2][0]=cs*sy; m->m[2][1]=-sn; m->m[2][2]=cs*cy;
                }
                m->m[3][0]=x*cy+z*sy+4+trail*3+wave*(1.2f+2.7f*station);
                m->m[3][1]=y-trail*1.1f+wave*(1.3f+station);
                m->m[3][2]=-x*sy+z+z*(cy-1)+trail*1.5f+station*wave*2;
            }
            if(joint->node==0) *(Mtx44 *)(part+0x50)=*m;
            else {
                u8 *parent=BtlObj_GetNode(dragon,joint->parent);
                if(parent) *(Mtx44 *)(part+0x50)=*(Mtx44 *)(parent+0x10);
            }
        }
        SHEN_OBJ_FLAGS(dragon)|=2u;
    } else SHEN_OBJ_FLAGS(dragon)&=~2u;
    {
        SHEN_OBJ_FLAGS(balls)|=2u;
        for(i=0;i<7;++i) {
            u8 *part=BtlObj_GetNode(balls,4+i);
            Mtx44 *m;
            if(!part) continue;
            m=(Mtx44 *)(part+0x10);
            Mtx_StoreIdentity(m);
            for(j=0;j<3;++j)m->m[j][j]=220*1.8f;
            m->m[3][0]=(formation[i][0]-17)*1.8f;m->m[3][1]=(formation[i][1]-5)*1.8f;m->m[3][2]=76;
            if(farewell){
                /* The seventh trajectory recedes through the centre. The six
                   satellites keep their angular spacing up to the launch cue. */
                float end=launchFrame<0?frame:launchFrame;
                float phase=SpaceWish_OrbitAngle(end-orbitFrame,motion);
                float sn=Mathf_Sin(phase),cs=Mathf_Sin(phase+1.5707963f);
                float x=formation[i][0]*cs-formation[i][1]*sn;
                float y=formation[i][0]*sn+formation[i][1]*cs;
                float flight=launchFrame<0?0.f:(frame-launchFrame)/54.f;
                if(flight>1.f)flight=1.f;
                float spread=1.8f+flight*(motion?8.f:4.f);
                m->m[3][0]=-30.6f+x*spread;
                m->m[3][1]=-9.f+y*spread;
                m->m[3][2]=76.f+x*.24f+flight*(i==3?470.f:95.f);
                for(j=0;j<3;++j)m->m[j][j]*=1.f-.97f*flight;

            }
            *(Mtx44 *)(part+0x50)=*m;
        }
    }
}
#endif

