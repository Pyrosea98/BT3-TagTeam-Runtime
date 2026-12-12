#ifdef PORT
/* Character Reference owns the viewer only while mode 53 is on screen. */
static int refScene;
/* The archive guest has a model-space T rest pose. Set local rotations after the
   model motion is sampled so none of these offsets accumulate between frames. */
#include "bulma-model-size.inc"
static int refLine=-1,refSpeech;
static float refHeight,refAperture;
static const u16 *refKeys;
static int refKeyCount,refLipFrame;
struct RefDeform {unsigned offset;float x,y,breeze,lip,restZ,advance;};
static const struct RefDeform facialVerts[]={
#include "gestos-vertices.inc"
};
static const struct {unsigned offset;float v;} refMouthUV[]={
#include "expresion-labios.inc"
};
static void refExpression(float wind){
    float wanted=0;
    if(refKeys && refSpeech>0){
        int k=0;
        while(k+1<refKeyCount && refKeys[(k+1)*2]<=refLipFrame)k++;
        if(refKeys[2*k+1])wanted=.66f+.27f*Mathf_Sin((refLipFrame-refKeys[2*k])*.40f);
        refLipFrame+=2;
    }
    refAperture+=(wanted-refAperture)*.45f;
    if(visitFiles[0].size!=REF_MODEL_BYTES)return;
    u8 *buf=visitFiles[0].buf;
    int frame=refAperture<.18f?0:(refAperture<.65f?1:2);
    for(unsigned m=0;m<sizeof(refMouthUV)/sizeof(refMouthUV[0]);m++){
        *(float*)(buf+REF_HEAD_SHIFT+refMouthUV[m].offset)=refMouthUV[m].v+frame*(20.f/128.f);
    }
    for(unsigned i=0;i<sizeof(facialVerts)/sizeof(facialVerts[0]);i++){
        const struct RefDeform *p=facialVerts+i;
        float *v=(float*)(buf+REF_HEAD_SHIFT+p->offset);
        if(p->advance)v[2]=p->restZ-refAperture*p->advance;
        v[0]=p->x+wind*p->breeze;
        v[1]=p->y+wind*p->breeze*.35f+refAperture*p->lip;
    }
}
void Port_RefSpeaking(int page,int row,int notice){
    int line=page>=2?(page*128+row*8+notice):-1;
    if(line!=refLine){

        extern void Port_Dbg3(const char*,int,int,int,int);
        refSpeech=refLipFrame=refKeyCount=0;refKeys=0;refLine=line;
        if(visitObj>=0){
            int track=(notice?notice+4:row)%10;
            if(line>=0 && visitFiles[0].buf && visitFiles[0].size>252){
                u8 *data=(u8*)visitFiles[0].buf;
                unsigned offset=((unsigned*)data)[53+track];
                if(offset<(unsigned)visitFiles[0].size-20 && *(unsigned*)(data+offset)==0x5350494c){
                    u8 *lip=data+offset;

                    int keys=*(u16*)(lip+8);
                    if(keys>0 && keys<32 && offset+16+keys*4<=(unsigned)visitFiles[0].size)
                        {refKeys=(const u16*)(lip+16);refKeyCount=keys;refSpeech=refKeys[2*(keys-1)]/2+1;}
                }
                Port_Dbg3("Bulma dialogue track / duration / key count / line",track,refSpeech,refKeyCount,line);
            }
        }
    }
}
static void refJoint(u8 *body,int joint,float x,float y,float z){
    extern u8 *RefGetJoint(u8*,int) __asm__("BtlObj_GetNode");
    u8 *part=RefGetJoint(body,joint);
    if(!part)return;
    float *q=(float *)(part+0xA0);
    float sx=Mathf_Sin(x*.5f),cx=Mathf_Sin(x*.5f+1.5707963f);
    float sy=Mathf_Sin(y*.5f),cy=Mathf_Sin(y*.5f+1.5707963f);
    float sz=Mathf_Sin(z*.5f),cz=Mathf_Sin(z*.5f+1.5707963f);
    q[0]=sx*cy*cz-cx*sy*sz;q[1]=cx*sy*cz+sx*cy*sz;
    q[2]=cx*cy*sz-sx*sy*cz;q[3]=cx*cy*cz+sx*sy*sz;
}
static void refHostPose(void){
    extern void BtlObjPose_CalcMatrices(u8*);
    extern int Port_Setting(const char*,int);
    if(!refStreetActive||visitObj<0)return;
    u8 *body=BtlObj_Get(visitObj);
    extern int Port_RefWindStep(void);
    float phase=Port_RefWindStep()*.0010908308f;
    float wind=Port_Setting("mod_title_motion",1)?Mathf_Sin(2*phase-.10f)+.28f*Mathf_Sin(3*phase-.16f):0;

    /* Relax one hand at the hip and lift the other in a conversational gesture. */
    refJoint(body,8,0,.025f,-.045f);refJoint(body,12,0,-.075f,.07f);
    refJoint(body,9,-.035f,0,.06f);refJoint(body,13,.15f,0,-.09f);
    refJoint(body,17,0,-.07f,.035f);
    for(int arm=18;arm<=44;arm++)refJoint(body,arm,0,0,0);
    refJoint(body,46,0,.05f,-.026f);
    refJoint(body,47,0,.02f,.02f);
    extern int BtlObj_GetJawRot(u8*,Vec4*);
    Vec4 jaw={0,0,0,1};
    if(refSpeech>0 && BtlObj_GetJawRot(body,&jaw))refJoint(body,49,jaw.x*.95f,0,0);
    else refJoint(body,49,0,0,0);
    for(int id=79;id<=83;id++)refJoint(body,id,.013f*wind,.018f*wind,(id==83?.044f:.031f)*wind);
    refExpression(wind);
    BtlObjPose_CalcMatrices(body);
    if(refSpeech>0)refSpeech--;
}

void Port_RefBegin(void) {
    extern unsigned Port_GameBigAlloc(int);
    const int stage = SimVisitStage(6, 0), file = 1142 + stage;
    const int size = File_GetSize(file);
    if (size <= 8) return;
    sStagePreviewBuffer = (void *)Port_GameBigAlloc(size);
    if (!sStagePreviewBuffer) return;
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    ChrView_Init();
    gChrView->stageOn = gChrView->visible = 1;
    OrbitCam_SetFloorClamp(0);
    OrbitCam_SetPadLocked(1);
    StgAmb_Init();
    refStreetActive=1;
    SimVisit(6, 0, 0);
    refLine=-1;refSpeech=0;refHeight=refAperture=0;refKeys=0;
    refScene = refStreetActive = 1;
}

void Port_RefDraw(void) {
    extern int BtlStage_ProbeGround(int, Vec4 *, void *);
    extern void BtlObjXf_Update(u8 *);
    extern f32 Port_WideFactor(void);
    if (!refScene) return;
    if (visitObj >= 0) {
        u8 *body = BtlObj_Get(visitObj);
        f32 *root = (f32 *)(body + 0x950);
        f32 *box = (f32 *)(body + 0xAF4);
        f32 height = box[4] - box[1];
        Vec4 probe = {0, -1000, 0, 1};
        struct { f32 x, y, z; u8 rest[0x24]; } hit = {0};
        BtlStage_ProbeGround(-1, &probe, &hit);
        root[0] = root[2] = 0;
        root[1] = hit.y > -999 && hit.y < 10000 ? hit.y : 0;
        *(f32 *)(body + 0x964) = .38f;
        BtlObjXf_Update(body);
        if (!(height > 10 && height < 200)) height = 42;
        extern int Port_PageAspectMilli(void);

        if(refHeight==0 && box[4]-box[1]>10 && box[4]-box[1]<200)refHeight=height;
        float framing=refHeight>0?refHeight:height;
        float dist=framing*.84f;
        OrbitCam_SetAngles(-.018f,3.14159f,0);
        OrbitCam_SetTarget(dist*.33f,root[1]-framing*.65f,0);
        OrbitCam_SetDistRange(dist,dist);
        OrbitCam_SetDist(dist);
    }
    gChrView->stageOn=0;
    extern OrbitCam *gOrbitCam;
    extern int Port_PageAspectMilli(void);
    float savedAspect=gOrbitCam->view.aspect;
    float pageWide=Port_PageAspectMilli()*.00075f;
    float savedCenter=gOrbitCam->view.centerX;
    gOrbitCam->view.centerX=savedCenter+125.f*(1.f-1.f/pageWide);
    gOrbitCam->view.aspect=savedAspect*pageWide/Port_WideFactor();
    View_BuildProjection(&gOrbitCam->view);
    ChrView_Update();
    gOrbitCam->view.centerX=savedCenter;
    gOrbitCam->view.aspect=savedAspect;
}

void Port_RefEnd(void) {
    if (!refScene) return;
    SimVisitClear();
    visitFace = -1;
    Port_StagePreviewEnd();
    refScene = refStreetActive = 0;
}
#endif
