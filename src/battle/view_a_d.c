#include "common.h"
#include "battle/view_a.h"
#include "battle/orbit_cam.h"
#include "sys/common.h"
#include "sys/fade.h"
#include "sys/file.h"
#include "sys/heap.h"
#ifdef PORT
#include "plat_beta8.h"
#include "sys/pad.h"
#include "mod_select.h"
#include "mod_preview_frame.h"
#include "plat_stages.h"
#include "tag_tournament_theme.h"
static int sChrViewFitPending,sChrViewFitChara;
static int sChrViewDynamic;
static int sChrViewTournament;
extern int Port_WorldStage(int final);
extern unsigned Port_GameBigAlloc(int size);
extern void Port_Dbg3(const char *,int,int,int,int);
void Port_ChrViewTournament(int on){sChrViewTournament=on;}
static s32 sStagePreviewSize,sStagePreviewLoading,sStagePreviewGero;
static void *sStagePreviewBuffer; /* transferred to the viewer resource; Heap_Free owns cleanup */
static int sStagePreviewFile=-1,sStagePreviewId=-1;static float sStagePreviewAngle,sStagePreviewPitch;
extern int strcmp(const char *,const char *);
extern f32 Mathf_Sin(f32);
extern void BtlRes_FreeSingle(void *);
extern void Port_StageSurfacePreviewInit(s32 size);
extern void Port_StageSurfacePreviewDraw(void);
extern void Port_StageSurfacePreviewTerm(void);
#endif

/*
 * ChrView, 0x25D468..0x25DE68: the character model viewer of the menus. It runs the battle's object, stage and
 * scene modules without a battle: one character model at a time on a backdrop (file 0x197), turned with the
 * orbit camera. All callers of the public functions are in the menu overlay. See battle/view_a.h.
 *
 * A new model is loaded by a job (ChrView_StepLoad) into the buffer that is not on screen; the old model is
 * destroyed when the new one has been set up, three frames after its object was created.
 */

extern void *memset(void *dst, s32 c, u32 n);

/* local views of the battle modules used here */
typedef struct ChrViewBattleWork {
    /* 0x0000 */ u8 unk0[0x19F0];
    /* 0x19F0 */ u64 flags; /* 0x100 = paused */
} ChrViewBattleWork;

typedef struct ChrViewStage {
    /* 0x00 */ s32 unk0[2];
    /* 0x08 */ s32 flags;   /* bit 0: not ready */
} ChrViewStage;

/* gCommonRes->unk20: the viewer keeps its backdrop file there */
typedef struct ChrViewCommon {
    /* 0x00 */ s32 unk0;
    /* 0x04 */ void *stage;
} ChrViewCommon;

extern ChrViewBattleWork *Battle_GetWork(void);
extern void BtlRes_LoadSingle(s32 fromHeap, void *slot, s32 model);
extern s32 BtlObj_Create(s32 type, void *res, s32 active);
extern u8 *BtlObj_Get(s32 id);
extern s32 BtlObj_Destroy(s32 id);
extern void BtlObjAnim_PlayModel(u8 *obj, s32 anim, s32 mode);
extern void BtlObj_SetPartVisible(u8 *obj, u32 part, s32 on);
extern void BtlObj_Init(s32 prealloc);
extern void BtlObj_Term(void);
extern void BtlObj_SetUnk44FC4(f32 value);
extern void BtlObj_UpdateAll(void);
extern void BtlObj_UpdateVisibility(s32 view);
extern void BtlObj_FinishVisibility(s32 split);
extern void BtlStage_Update(void);
extern void BtlStage_Term(void);
extern void BtlScene_Init(s32 layerMask);
extern void BtlScene_Term(void);
extern void BtlScene_Update(void);
extern void BtlScene_Draw(s32 first);
extern void StgAmb_Init(void);
extern void StgAmb_Term(void);
extern void StgModel_InitStage(void);
extern void StgFx_Init(void);
extern void StgFx_Term(void);
extern void StgFx_DrawPreNoCheck(void);
extern void Gfx_MarkPass(s32 pass);
extern void Gfx_AddDefaultEnv(void);
extern void Ot_Init(void);
extern void Ot_Term(void);
extern s32 Ot_Draw(void);
extern void Dma_ResetBuffers(void);
extern void Adx_StopAll(void);
extern void Load_RunBlocking(void);
extern void Dbg_ProfMark(void *prof);
extern void Dbg_ProfColor(void *prof, u32 color);
extern void StgModel_Cull(void *view);
extern void StgModel_Draw(void *view);
extern void BtlObjDraw_Draw(void);

extern u8 gBattleProf[];
extern ChrViewStage *gBtlStage;

/* sys/file.h declares two parameters; the call passes a third (0), which File_Request ignores */
extern void *File_Request3(s32 id, void *buf, s32 unused) __asm__("File_Request");

/* Defined here: this object's .sdata (0x2FF108). */
ChrView *gChrView = NULL;

#define BTL_OBJ_FLAGS(obj) (*(u32 *)((obj) + 0xA40))

/* File id of a character's model: costume n, or its damaged version. */
s32 ChrView_GetModelFile(s32 chara, s32 costume, s32 damaged) {
#ifdef PORT
    extern int Port_Beta8ViewFile(int,int,int);
    int own=Port_Beta8ViewFile(chara,costume,damaged!=0);
    if(own>=0)return own;
    return Port_Beta8ResolveFile(chara,costume,damaged,0,chara*10+costume+CHRVIEW_FILE_FIRST+(damaged?4:0));
#endif
    if (damaged != 0) {
        return chara * 10 + costume + (CHRVIEW_FILE_FIRST + 4);
    }
    return chara * 10 + costume + CHRVIEW_FILE_FIRST;
}

/* The character's entry in the table of common file 4, NULL for an id that is not a character. */
ChrViewInfo *ChrView_GetCharaInfo(u32 chara) {
    ChrViewInfo *table = PACK_AT(gCommonRes->data[2], 1);
#ifdef PORT
    /* SSJ4 Scouter Vegeta borrows a model, not its donor's giant camera. */
    if(chara==244)chara=29;
    /* Daima bodies are children, even though their costume donors are adults.
       Apply to every viewer caller, including the original character selector. */
    if(chara==161||(chara>=302&&chara<=305))chara=11;
    if(chara==170||(chara>=306&&chara<=308))chara=28;
    if(chara>=CHRVIEW_CHARA_COUNT){int alias=Port_Beta8StockAlias(chara);chara=alias>=0?(u32)alias:0;}
#endif
    if (chara >= CHRVIEW_CHARA_COUNT) {
        return NULL;
    }
    return &table[chara];
}

/* Takes a model buffer off the free list. */
ChrViewSlot *ChrView_AllocSlot(void) {
    ChrViewSlot *slot = (ChrViewSlot *)SList_PopFront(&gChrView->free);

    if (slot == NULL) {
        return NULL;
    }
    return slot;
}

/* Puts a model buffer back on the free list. */
s32 ChrView_FreeSlot(ChrViewSlot *slot) {
    if (slot != NULL) {
#ifdef PORT
        if(sChrViewDynamic)BtlRes_FreeSingle(&slot->file);
#endif
        SList_PushFront(&gChrView->free, &slot->node);
        return 1;
    }
    return 0;
}

/* The viewer, which starts with its load job. */
ChrView *ChrView_Get(void) {
    return gChrView;
}

/* The model on screen. */
ChrViewSlot *ChrView_GetCur(void) {
    return gChrView->cur;
}

void ChrView_SetCur(ChrViewSlot *slot) {
    gChrView->cur = slot;
}

/* 1 while a model is being loaded. */
s32 ChrView_IsLoading(void) {
    return gChrView->loading;
}

void ChrView_SetLoading(s32 loading) {
    gChrView->loading = loading;
}

/* Points the orbit camera at a character: target height and distance come from the character table. */
void ChrView_SetupCamera(s32 chara) {
    ChrViewInfo *info = ChrView_GetCharaInfo(chara);

    if (info != NULL) {
#ifdef PORT
        sChrViewFitPending=sChrViewDynamic?3:0;sChrViewFitChara=chara;
#endif
        OrbitCam_Reset();
        OrbitCam_SetFloorClamp(1);
        OrbitCam_SetTarget(0.0f, info->targetY, 0.0f);
        OrbitCam_SetAngles(0.0f,
#ifdef PORT
            sStagePreviewId==41?0.0f:
#endif
            3.14159265f, 0.0f);
        OrbitCam_SetDist(info->dist);
#ifdef PORT
        if(sChrViewDynamic){
            extern f32 Port_WideFactor(void);
            f32 dist=info->dist*1.5f;
            /* Frame the complete body in the uncovered right panel, at any aspect. */
            OrbitCam_SetTarget(dist*0.263f*Port_WideFactor()*(sStagePreviewId==41?-1:1),info->targetY+info->dist*0.15f,0.0f);
            OrbitCam_SetDist(dist);
            OrbitCam_SetDistRange(dist,dist);
        }else
#endif
        if (gChrView->zoom != 0) {
            OrbitCam_SetDistRange(3.0f, 100.0f);
        } else {
            OrbitCam_SetDistRange(info->dist, info->dist);
        }
        OrbitCam_SetPitchLimit(0.78539816f);
    }
}

/* Load job: waits, reads the model into a free buffer, creates its object, and after three frames swaps it in. */
s32 ChrView_StepLoad(ChrViewJob *job) {
    s32 file;
    ChrViewSlot *old;

    switch (job->state) {
    case 0:
        ChrView_SetLoading(1);
        if (job->count++ >= gChrView->delay) {
            job->state++;
        }
        if (gChrView->delay != 0) {
            break;
        }
        /* fall through */
    case 1:
        file = ChrView_GetModelFile(job->chara, job->costume, job->damaged);
        job->slot = ChrView_AllocSlot();
        if (job->slot == NULL) {
            return 1;
        }
        BtlRes_LoadSingle(
#ifdef PORT
            sChrViewDynamic,
#else
            0,
#endif
            &job->slot->file, file);
        job->state++;
        break;
    case 2:
        if (File_UpdateRequests() == 0) {
            return 0;
        }
        job->slot->obj = BtlObj_Create(3, &job->slot->file, 1);
        job->obj = BtlObj_Get(job->slot->obj);
#ifdef PORT
        /* Round 30f: a model the loader refuses (mesh data running off readable memory) gives no object; the
           2026-12-17 crash read it anyway (BtlObjAnim_PlayModel on NULL). Drop this preview and keep the old one. */
        if (job->obj == NULL) {
            ChrView_FreeSlot(job->slot);
            job->slot = NULL;
            ChrView_SetLoading(0);
            return 1;
        }
#endif
#ifdef PORT
        /* Earth is behind the opposite side of this stage: turn only this viewer instance. */
        if(sStagePreviewId==41){extern void BtlObjXf_Update(u8*);*(f32 *)(job->obj+0x964)=3.14159265f;BtlObjXf_Update(job->obj);}
#endif
        BtlObjAnim_PlayModel(job->obj, gChrView->anim, 2);
        BTL_OBJ_FLAGS(job->obj) &= ~0x02000000;
        BtlObj_SetPartVisible(job->obj, 0, 0);
        job->count = 0;
        job->state++;
        /* fall through */
    case 3:
        if (job->count++ >= 3) {
            ChrView_SetupCamera(job->chara);
            BtlObj_SetPartVisible(job->obj, 0, 1);
            old = ChrView_GetCur();
            if (old != NULL) {
                BtlObj_Destroy(old->obj);
                ChrView_FreeSlot(old);
            }
            ChrView_SetCur(job->slot);
            gChrView->stageOn = 1;
            gChrView->visible = 1;
            StgAmb_Init();
            ChrView_SetLoading(0);
            return 1;
        }
        break;
    default:
        return 1;
    }
    return 0;
}

/* Job run once by ChrView_Init: reads the backdrop file. */
s32 ChrView_StepLoadStage(ChrViewJob *job) {
    ChrViewCommon *res = (ChrViewCommon *)gCommonRes->unk20;

    switch (job->state) {
    case 0: {
        int file = CHRVIEW_FILE_STAGE;
        void *buffer = NULL;
#ifdef PORT
        if (sStagePreviewFile >= 0) {
            file = sStagePreviewFile;
            buffer = sStagePreviewBuffer;
            sStagePreviewBuffer = NULL;
        } else if (sChrViewTournament) {
            int stage = TT_ThemeStage(sChrViewTournament-1,-1);
            if (sChrViewTournament == 1) {
                stage = Port_WorldStage(0);
            } else if (sChrViewTournament == 2) {
                int island = PortStages_GrandTournamentIsland();
                if (island >= 0) stage = island;
            } else if (sChrViewTournament == 4) {
                int other = PortStages_Find("Other World Tournament");
                if (other >= 0) stage = other;
            }
            file = stage>=PORT_STAGE_FIRST ? 0xD48+70000+stage-PORT_STAGE_FIRST : 1142+stage;
            if (stage >= PORT_STAGE_FIRST) {
                int size = File_GetSize(file);
                if (size > 0x6CB800) buffer = (void *)Port_GameBigAlloc(size);
                if (size <= 8 || (size > 0x6CB800 && buffer == NULL)) {
                    stage = TT_ThemeStage(sChrViewTournament-1,-1);
                    file = 1142+stage;
                }
            }
            Port_Dbg3("Tournament character select kind/stage/file",sChrViewTournament-1,stage,file,0);
        }
#endif
        res->stage = File_Request3(file,buffer,0);
        job->state++;
        break;
    }
    case 1:
        return File_UpdateRequests() != 0;
    default:
        return 1;
    }
    return 0;
}

/* Stops a load in progress: frees its buffer (and its object, if it was created) and empties the job queue. */
s32 ChrView_CancelLoad(void) {
    if (ChrView_IsLoading() == 1) {
#ifdef PORT
        if(sChrViewDynamic){
            s32 i;
            /* A pending File_Request owns its allocation too. Transfer that
               ownership before stopping it, then FreeSlot releases it once. */
            if(gChrView->job.slot!=NULL)for(i=0;i<3;i++)
                Port_FileKeepRequestBuffer(gChrView->job.slot->file[i].buf);
            File_CancelRequests(); /* stop outstanding writes before resource free */
        }
#endif
        if (gChrView->job.slot != NULL) {
            if (gChrView->job.state >= 3) {
                BtlObj_Destroy(gChrView->job.slot->obj);
            }
            ChrView_FreeSlot(gChrView->job.slot);
        }
        File_CancelRequests();
        Job_Clear();
        ChrView_SetLoading(0);
        return 1;
    }
    return 0;
}

/* Takes the model off the screen. Returns 1 if there was one. */
s32 ChrView_Hide(void) {
    ChrViewSlot *slot = ChrView_GetCur();

    gChrView->stageOn = 0;
    StgAmb_Term();
    gChrView->visible = 0;
    if (ChrView_IsLoading() == 1) {
        ChrView_CancelLoad();
    }
    if (slot != NULL) {
        BtlObj_Destroy(slot->obj);
        ChrView_FreeSlot(slot);
        ChrView_SetCur(NULL);
        return 1;
    }
    return 0;
}

/* Starts loading a character model; it replaces the one on screen when it is ready. */
s32 ChrView_Show(s32 chara, s32 costume, s32 damaged) {
    ChrViewJob *job;

    if (ChrView_IsLoading() == 1) {
        ChrView_CancelLoad();
    }
    job = &ChrView_Get()->job;
    memset(job, 0, sizeof(ChrViewJob));
    job->step = ChrView_StepLoad;
    job->chara = chara;
    job->costume = costume;
    job->damaged = damaged;
    Job_Push((Job *)job);
    return 1;
}

#ifdef PORT
static f32 ChrView_FootBottom(u8 *obj,u8 *part,s32 node,f32 bodyHeight){
 extern u8 *ChrView_Bound(u8*,s32) __asm__("BtlObj_FindBound");
 u8 *bound=ChrView_Bound(obj,node);f32 rel[3];int i;
 if(bound&&*(u16 *)(bound+8)){
  for(i=0;i<3;i++)rel[i]=((f32 *)(bound+0x40))[i]-((f32 *)(bound+0x10))[i];
  return MPF_FootBottom((f32 *)(part+0x10),rel,(f32 *)(bound+0x50));
 }
 /* A model without a foot box still has its ankle joint. */
 bodyHeight*=0.025f;if(bodyHeight>1)bodyHeight=1;if(bodyHeight<0.1f)bodyHeight=0.1f;
 return *(f32 *)(part+0x44)+bodyHeight;
}
#endif

#ifdef PORT
/* Round 163 (the tests, BT3_SELECT_LIST): the fitted preview from one side. k 0..3: front, three quarters, side, back;
   4..6: the head, front, side and back. 0 while the model is not on screen and fitted. */
int Port_ProbeView(int k){
    static const f32 yaw[7]={0,0.7f,1.5707963f,3.1415927f,0.25f,1.4f,3.1415927f};
    extern u8 *ChrView_Node(u8*,s32) __asm__("BtlObj_GetNode");
    u8 *obj,*head;f32 *box,h,d,a;
    if(!gChrView->cur||!gChrView->visible||sChrViewFitPending)return 0;
    obj=BtlObj_Get(gChrView->cur->obj);box=(f32*)(obj+0xAF4);head=ChrView_Node(obj,0x30);
    a=3.1415927f+yaw[k];if(a>3.1415927f)a-=6.2831853f;
    OrbitCam_SetAngles(0,a,0);
    h=box[4]-box[1];if(h<1)h=1;if(h>60)h=60;
    if(k<4||!head){d=h*1.55f;OrbitCam_SetTarget((box[0]+box[3])*0.5f,(box[1]+box[4])*0.5f,(box[2]+box[5])*0.5f);}
    else{d=h*0.5f;if(d>14)d=14;OrbitCam_SetTarget(*(f32*)(head+0x40),*(f32*)(head+0x44)-h*0.05f,*(f32*)(head+0x48));}
    OrbitCam_SetDistRange(d,d);OrbitCam_SetDist(d);
    return 1;
}
#endif

/* One frame of the viewer: camera from pad 0, objects, then the stage, the model and the scene are drawn. */
static int refStreetActive;
static void refHostPose(void);
void ChrView_Update(void) {
    View *view;

    OrbitCam_Update(1);
    Dbg_ProfMark(gBattleProf);
    if (gChrView->stageOn != 0) {
        gBtlStage->flags &= ~1;
    } else {
        gBtlStage->flags |= 1;
    }
    BtlObj_UpdateAll();
    if(refStreetActive)refHostPose();
#ifdef PORT
    /* Bounds are meaningful only after the new model is visible and its pose was updated.
       Donor/voice ids cannot describe the dimensions of an added giant. Fit once, not every frame. */
    if(sChrViewDynamic&&sChrViewFitPending&&gChrView->cur&&gChrView->visible){
        extern f32 Port_WideFactor(void);extern void Port_ModSelectTrace(int,int,int);
        extern u8 *ChrView_Node(u8*,s32) __asm__("BtlObj_GetNode");
        extern void BtlObjXf_Update(u8*),BtlObjPose_CalcMatrices(u8*),BtlObj_UpdateBounds(u8*,u8*);
        u8 *obj=BtlObj_Get(gChrView->cur->obj);f32 *box=(f32 *)(obj+0xAF4),dist,y,wide=Port_WideFactor(),frameBox[6];
        u8 *left=ChrView_Node(obj,0xB),*right=ChrView_Node(obj,0xF);
        if(left&&right){
            /* The native foot-dust path uses these nodes. Matrix row3.y is +0x44. */
            f32 lift=MPF_GroundLift(ChrView_FootBottom(obj,left,0xB,box[4]-box[1]),ChrView_FootBottom(obj,right,0xF,box[4]-box[1]),box[1],box[4]);
            if(sChrViewFitChara==187&&lift==0){f32 lf=ChrView_FootBottom(obj,left,0xB,box[4]-box[1]),rf=ChrView_FootBottom(obj,right,0xF,box[4]-box[1]);f32 foot=lf>rf?lf:rf;if(foot<-.5f&&foot>-1000)lift=-foot-.05f;}
            if(lift!=0){
                Vec4 target;*(f32 *)(obj+0x954)+=lift;
                BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);
                OrbitCam_GetTarget(&target);OrbitCam_SetTarget(target.x,target.y+lift,target.z);OrbitCam_Update(0);
                Port_ModSelectTrace(6,sChrViewFitChara,(int)(lift*100));
            }
        }
        if(sChrViewTournament){
            /* The ring surface is elevated relative to the menu backdrop's y=0.
               Query the loaded arena, so normal/2x resources use their actual floor. */
            struct ChrViewGround {f32 x,y,z;u8 rest[0x24];} hit;
            extern s32 BtlStage_ProbeGround(s32,Vec4*,void*);
            Vec4 probe={0,-1000,0,1};memset(&hit,0,sizeof(hit));
            BtlStage_ProbeGround(-1,&probe,&hit);
            if(hit.y>-999&&hit.y<10000){
                *(f32 *)(obj+0x954)+=hit.y;
                BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);
                Port_ModSelectTrace(6,sChrViewFitChara,(int)(hit.y*100));
            }
        }
        /* Use joint-constrained bounds only for the Daima CHILD identities. */
        {int k;for(k=0;k<6;k++)frameBox[k]=box[k];}
        if(sChrViewFitChara==161||sChrViewFitChara==170||(sChrViewFitChara>=302&&sChrViewFitChara<=308)){
            u8 *head=ChrView_Node(obj,0x30);
            if(head&&left&&right)MPF_ChildBounds(frameBox,*(f32*)(head+0x44),*(f32*)(left+0x44),*(f32*)(right+0x44));
        }
        if(MPF_FitBody(frameBox,frameBox+3,wide,&dist,&y)){
            if(sChrViewFitChara==275||sChrViewFitChara==276){float body=box[4]-box[1],width=(box[3]-box[0])/(wide*.7f);dist=(body>width?body:width)*1.9f+(box[5]-box[2])*.15f;}
            /* Rage's huge bounds put the camera behind the backdrop pillars. Normalize this
               viewer instance only; the fighter's combat scale and model file remain untouched. */
            if(sChrViewFitChara==275&&dist>100){float factor=100/dist;*(f32*)(obj+0xA20)*=factor;*(f32*)(obj+0x954)*=factor;BtlObjXf_Update(obj);BtlObjPose_CalcMatrices(obj);BtlObj_UpdateBounds(obj,obj+0xA40);dist=100;y=(box[1]+box[4])*.5f+(box[4]-box[1])*.05f;}
            OrbitCam_SetTarget((box[0]+box[3])*0.5f+dist*0.263f*wide*(sStagePreviewId==41?-1:1),y,(box[2]+box[5])*0.5f);
            OrbitCam_SetDist(dist);OrbitCam_SetDistRange(dist,dist);OrbitCam_Update(0);
            Port_ModSelectTrace(5,sChrViewFitChara,(int)(dist*100));sChrViewFitPending=0;
        }else --sChrViewFitPending;
    }
#endif
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    if (ChrView_IsVisible()) {
        BtlObj_UpdateVisibility(0);
        BtlObj_FinishVisibility(0);
        BtlStage_Update();
        #ifdef PORT
    if(sStagePreviewFile<0)
    #endif
    BtlScene_Update();
        view = gBtlCamView;
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(1);
        StgModel_Cull(view);
        if (!refStreetActive) StgModel_Draw(view);
        Dbg_ProfColor(gBattleProf, 0x80FF4040);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(3);
        if (!refStreetActive) StgFx_DrawPreNoCheck();
        Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(2);
        if (refStreetActive) {
            extern void BtlObjLight_GetDir(Vec4*), BtlObjLight_GetColor(Vec4*);
            extern void BtlObjLight_SetDir(Vec4*), BtlObjLight_SetColor(Vec4*);
            Vec4 beforeDir,beforeColor,sun={-.63f,-.65f,.43f,1},highlight={3,3,4,12};
            BtlObjLight_GetDir(&beforeDir);BtlObjLight_GetColor(&beforeColor);
            BtlObjLight_SetDir(&sun);BtlObjLight_SetColor(&highlight);
            BtlObjDraw_Draw();
            BtlObjLight_SetDir(&beforeDir);BtlObjLight_SetColor(&beforeColor);
        } else BtlObjDraw_Draw();
        Dbg_ProfColor(gBattleProf, 0x8040FF40);
        Gfx_MarkPass(0);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(4);
        Gfx_AddDefaultEnv();
#ifdef PORT
        if (sStagePreviewFile >= 0) {
            Port_StageSurfacePreviewDraw();
        } else
#endif
        {
            BtlScene_Draw(1);
        }
        Ot_Draw();
        Dbg_ProfColor(gBattleProf, 0x804040FF);
        Dbg_ProfMark(gBattleProf);
        Gfx_MarkPass(0);
        Dbg_ProfColor(gBattleProf, 0x804040FF);
    }
}

/* Non-zero once a model is on screen. */
s32 ChrView_IsVisible(void) {
    return gChrView->visible;
}

/* Starts the viewer: two model buffers, the battle object, stage and scene modules, the backdrop, a fade in. */
static void ChrView_Begin(void) {
#ifdef PORT
    sChrViewFitPending=0;
#endif
    s32 i;
    ChrViewJob *job;

    Battle_GetWork()->flags &= ~0x100;
    gChrView = Heap_Alloc(sizeof(ChrView), 0x20, 0, HEAP_ANY);
    memset(gChrView, 0, sizeof(ChrView));
    gChrView->anim = 7;
#ifdef PORT
    sChrViewDynamic=Port_ModSelectActive()||sStagePreviewFile>=0;
#endif
    for (i = 0; i < CHRVIEW_SLOT_COUNT; i++) {
#ifdef PORT
        gChrView->slot[i].file[0].buf = sChrViewDynamic?NULL:Heap_Alloc(CHRVIEW_MODEL_SIZE,0x40,0,HEAP_ANY);
#else
        gChrView->slot[i].file[0].buf = Heap_Alloc(CHRVIEW_MODEL_SIZE, 0x40, 0, HEAP_ANY);
#endif
        gChrView->slot[i].file[0].size = 0;
        gChrView->slot[i].file[0].id = -1;
        if(gChrView->slot[i].file[0].buf)*(s32 *)gChrView->slot[i].file[0].buf = 0;
        SList_PushFront(&gChrView->free, &gChrView->slot[i].node);
    }
    BtlObj_Init(0);
    BtlObj_SetUnk44FC4(1.0f);
    OrbitCam_Init();
    Job_Clear();
    job = &ChrView_Get()->job;
    memset(job, 0, sizeof(ChrViewJob));
    job->step = ChrView_StepLoadStage;
    Job_Push((Job *)job);
}

static void ChrView_Finish(void) {
    StgModel_InitStage();
    StgAmb_Term();
    StgFx_Init();
    Ot_Init();
#ifdef PORT
    if (sStagePreviewFile >= 0) {
        Port_StageSurfacePreviewInit(sStagePreviewSize);
    } else
#endif
    {
        BtlScene_Init(8);
    }
#ifdef PORT
    if (sStagePreviewFile < 0)
#endif
    Fade_Start(0, 1, 1.0f);
}

void ChrView_Init(void) {
    ChrView_Begin();
    Load_RunBlocking();
    ChrView_Finish();
}

/* Ends the viewer and frees everything ChrView_Init set up, the backdrop file included. */
void ChrView_Term(void) {
    s32 i;

    for (i = 0; i < CHRVIEW_SLOT_COUNT; i++) {
#ifdef PORT
        if(sChrViewDynamic)BtlRes_FreeSingle(&gChrView->slot[i].file);
        else
#endif
        Heap_Free(gChrView->slot[i].file[0].buf);
    }
    Heap_Free(gChrView);gChrView=NULL;
    File_CancelRequests();
    Job_Clear();
    BtlObj_Term();
    OrbitCam_Term();
#ifdef PORT
    if (sStagePreviewFile >= 0) {
        Port_StageSurfacePreviewTerm();
    }
#endif
    StgFx_Term();
    BtlStage_Term();
    #ifdef PORT
    if(sStagePreviewFile<0)
    #endif
    BtlScene_Term();
    Ot_Term();
    Dma_ResetBuffers();
    #ifdef PORT
    if(sStagePreviewFile<0)
    #endif
    Adx_StopAll();
    Heap_Free(((ChrViewCommon *)gCommonRes->unk20)->stage);
    Fade_ResetAll();
}

#ifdef PORT
/* One real stage resource at a time; no fighter, AI, physics loop or per-card renderers. */
void Port_StagePreviewCancelPending(void) {
    if (!sStagePreviewLoading) return;
    ChrViewCommon *res = (ChrViewCommon *)gCommonRes->unk20;
    extern void Port_FileKeepRequestBuffer(void *);
    Port_FileKeepRequestBuffer(res->stage);
    File_CancelRequests();
    Job_Clear();
    Heap_Free(res->stage);
    res->stage = NULL;
    Heap_Free(gChrView);
    gChrView = NULL;
    BtlObj_Term();
    OrbitCam_Term();
    sStagePreviewLoading = 0;
    sStagePreviewId = sStagePreviewFile = -1;
}

void Port_StagePreviewEnd(void) {
    Port_StagePreviewCancelPending();
    if (sStagePreviewId >= 0 && gChrView) ChrView_Term();
    sStagePreviewId = sStagePreviewFile = -1;
}
int Port_StagePreviewStep(int stage){
 extern int Port_IsAddedStage(int);extern float BtlStage_GetRadius(void);extern unsigned Port_GameBigAlloc(int);int file,size;float radius;
 if(stage<0||stage==35){Port_StagePreviewEnd();return 0;}
 if(stage!=sStagePreviewId){
  file=Port_IsAddedStage(stage)?0xD48+70000+stage-42:1142+stage;
  size=File_GetSize(file);if(size<=8)return 0;
  Port_StagePreviewEnd();
  /* Match the battle loader: large custom stages cannot fit beside menu
     resources in the console heap. File_GetSize already rounds to sectors.
     On allocation failure leave the thumbnail available without queuing a
     read into NULL (which File_Request would try to allocate in that heap). */
  if(size>0x6CB800){
   sStagePreviewBuffer=(void *)Port_GameBigAlloc(size);
   if(!sStagePreviewBuffer)return 0;
  }
  sStagePreviewFile=file;
  sStagePreviewSize=size;
  sStagePreviewId=stage;
  sStagePreviewLoading=1;
  ChrView_Begin();
  return 0;
 }
 if (sStagePreviewLoading) {
  if (Job_Run()) return 0;
  ChrView_Finish();
  sStagePreviewLoading=0;
  sStagePreviewAngle=3.14159f;
  gChrView->stageOn=1;gChrView->visible=1;
  OrbitCam_SetFloorClamp(0);
  OrbitCam_SetPadLocked(1);
  radius=BtlStage_GetRadius();
  if(!(radius>50&&radius<100000))radius=400;
  sStagePreviewGero = strcmp(PortStages_File(stage), "Laboratorio_Gero.unk") == 0;
  if (sStagePreviewGero) {
   /* Frame the exterior entrance to the right of the selector cards, at every map scale. */
   const float scale = radius / 1030.f;
   sStagePreviewAngle = 0.f;
   sStagePreviewPitch = 0.f;
   OrbitCam_SetTarget(-115.f * scale,-144.f * scale,260.f * scale);
   radius = 362.f * scale;
  } else if (strcmp(PortStages_File(stage), "Grand_Tournament_Island.unk") == 0) {
   sStagePreviewAngle = 2.48f;
   sStagePreviewPitch = -.47f;
   const float islandScale=radius/1030.f;
   OrbitCam_SetTarget(-100.f*islandScale,-135.f*islandScale,75.f*islandScale);
   radius = 1090.f*islandScale;
  } else {
   radius *= .55f;
   sStagePreviewPitch = -.25f;
   if (stage == 20 || stage == 21) {
    radius *= 1.6f;
    sStagePreviewPitch = -.45f;
   }
   OrbitCam_SetTarget(0,-radius*((stage==20||stage==21)?.45f:.15f),0);
  }
  OrbitCam_SetDist(radius);
  OrbitCam_SetDistRange(radius,radius);
 }
 sStagePreviewAngle += sStagePreviewGero ? .009f : .0015f;
 OrbitCam_SetAngles(sStagePreviewPitch,sStagePreviewGero ? Mathf_Sin(sStagePreviewAngle)*.065f : sStagePreviewAngle,0);
 ChrView_Update();
 return 1;
}
#endif


#ifdef PORT
/* Sim Dragon owns this viewer for one day screen. Load its stage and actor
   before the menu starts its asynchronous round portraits. */
static f32 simHeight;
static int simActor = -1, simSlot = -1, simPose = -1, simTicks;
static int visitFace = -1, visitObj = -1;
static ChrViewFile visitFiles[3];
static Vec4 visitCenter;
static int visitFrames;
static f32 visitSole;
extern int Port_SimReadModel(int face, int *size);
extern int Port_SimClock(void);
extern void Port_SimTiming(int face,int stage,int elapsed);

static void SimVisitClear(void) {
    if (visitObj >= 0) BtlObj_Destroy(visitObj);
    visitObj = -1;
    BtlRes_FreeSingle(visitFiles);
}

enum { SIM_KARIN_TOWER = 0x7000, SIM_EARTH = 0x7001 };

static int SimVisitStage(int face,int event) {
    if (face == 0) {
        for (int id=PORT_STAGE_FIRST; id<PORT_STAGE_FIRST+PortStages_Count(); ++id)
            if (!strcmp(PortStages_File(id),"King_Kai_Planet.unk")) return id;
        return 7;
    }
    if (face == 1) return SIM_KARIN_TOWER;
    if (face == 5) return 5;
    if (face == 4) return event == 33 ? 8 : 5;
    if (face == 2 || face == 3 || face == 6) return 12;
    if (face == 8) return 19;
    if (face == 9) return 7;
    return 22;
}

static int simEarthUnavailable;
static f32 simOrbit;

static void SimChangeMap(int stage) {
    if (sStagePreviewId == stage) return;
    int size = 0, file = SIM_EARTH;
    void *next;
    if (stage == SIM_EARTH) {
        if (simEarthUnavailable) return;
        next = (void *)Port_SimReadModel(-1,&size);
        if (!next) { simEarthUnavailable = 1; return; }
        simOrbit = 0.f;
    } else {
        file = stage == SIM_KARIN_TOWER ? CHRVIEW_FILE_STAGE :
            stage >= PORT_STAGE_FIRST ? 0xD48+70000+stage-PORT_STAGE_FIRST : 1142+stage;
        size = File_GetSize(file);
        if (size <= 8) return;
        next = (void *)Port_GameBigAlloc(size);
        if (!next) return;
        File_LoadSync(file,next,0);
    }
    ChrViewCommon *res = (ChrViewCommon *)gCommonRes->unk20;
    StgAmb_Term();
    Port_StageSurfacePreviewTerm();
    StgFx_Term();
    BtlStage_Term();
    Dma_ResetBuffers();
    Heap_Free(res->stage);
    res->stage = next;
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    StgModel_InitStage();
    StgFx_Init();
    Port_StageSurfacePreviewInit(size);
    StgAmb_Init();
}

static void SimVisit(int face,int event,int action) {
    int stage = face < 0 && action == 3 ? SIM_EARTH : SimVisitStage(face,event);
    if (face == visitFace) {
        SimChangeMap(stage);
        return;
    }
    int start = Port_SimClock();
    SimVisitClear();
    visitFace = face;
    SimChangeMap(stage);
    visitCenter.x = visitCenter.z = 0;
    visitFrames = 0;
    visitSole = 0;
    if (face >= 0 && sStagePreviewId == 8) {
        extern int BtlStage_GetStartPlace(int,Vec4 *,Vec4 *,int);
        Vec4 rot;
        BtlStage_GetStartPlace(0,&visitCenter,&rot,0);
    }
    if (face >= 0) {
        int chara = face == 0 ? 208 : face == 4 ? 187 : face == 5 ? 280 : face == 9 ? 58 : -1;
        if (chara >= 0) {
            BtlRes_LoadSingle(1,visitFiles,ChrView_GetModelFile(chara,0,0));
            while (!File_UpdateRequests()) {}
        } else {
            visitFiles[0].buf = (void *)Port_SimReadModel(refStreetActive && face==6 ? 106 : face,&visitFiles[0].size);
            visitFiles[0].id = 0x590;
        }
        if (visitFiles[0].buf) {
            visitObj = BtlObj_Create(3,visitFiles,1);
            if (visitObj >= 0) {
                u8 *guest = BtlObj_Get(visitObj);
                BTL_OBJ_FLAGS(guest) &= ~0x02000000;
                BtlObjAnim_PlayModel(guest,7,face == 6 ? 1 : 2);
            }
        }
    }
    Port_SimTiming(face,sStagePreviewId,Port_SimClock()-start);
}

int Port_SimGuestVisible(void) { return visitObj >= 0 ? visitFace+1 : 0; }
int Port_SimPaozBegin(int fighter, int costume) {
    extern int BtlRes_Request(int,int,int,int), BtlObj_CreateChara(int);
    extern unsigned Port_GameBigAlloc(int);
    const int stage = 22, file = 1142 + stage;
    const int size = File_GetSize(file);
    if (size <= 8) return 0;
    {
        sStagePreviewBuffer = (void *)Port_GameBigAlloc(size);
        if (!sStagePreviewBuffer) return 0;
    }
    sStagePreviewId = stage;
    sStagePreviewFile = file;
    sStagePreviewSize = size;
    ChrView_Init();
    simSlot = BtlRes_Request(0, ChrView_GetModelFile(fighter,costume,0),
        Port_Beta8ResolveFile(fighter,costume,0,1,0x598+10*fighter),
        Port_Beta8ResolveFile(fighter,costume,0,2,0x599+10*fighter));
    if (simSlot >= 0) {
        while (!File_UpdateRequests()) {}
        simActor = BtlObj_CreateChara(simSlot);
    }
    if (simActor < 0) {
        Port_StagePreviewEnd();
        simSlot = -1;
        return 0;
    }
    BTL_OBJ_FLAGS(BtlObj_Get(simActor)) &= ~0x02000000;
    gChrView->stageOn = gChrView->visible = 1;
    OrbitCam_SetFloorClamp(0);
    OrbitCam_SetPadLocked(1);
    StgAmb_Init();
    simEarthUnavailable = 0;
    simHeight = 0;
    simPose = -1;
    simTicks = 0;
    return 1;
}

void Port_SimPaozDraw(int action,int face,int event) {
    SimVisit(face,event,action);
    if (face >= 0) action = -1;
    extern void BtlObjAnim_PlayAuto(u8 *, int, int);
    extern int BtlStage_ProbeGround(int,Vec4 *,void *);
    extern f32 Port_WideFactor(void);
    static int lastAction = -1;
    u8 *obj = BtlObj_Get(simActor);
    f32 *root = (f32 *)(obj+0x950);
    f32 *bounds = (f32 *)(obj+0xAF4);
    f32 height = bounds[4] - bounds[1];
    if (!(height > 1 && height < 500)) height = 10;
    if (action != lastAction) simTicks = 0;
    lastAction = action;
    int frame = simTicks++;
    if (!simHeight && action < 0 && frame >= 4) simHeight = height;
    if (simHeight) height = simHeight;
    int motion = 0;
    /* CH5 paired rush and Sonic Sway use the fighter's own motion bank. */
    const int rush[] = {55,56,57}, sway[] = {403,404,405};
    if (action == 0) motion = rush[(frame / 22) % 3];
    if (action == 1) motion = sway[(frame / 22) % 3];
    if (action == 2) motion = (frame / 38) % 2 ? 57 : 404;
    if (action == 3) motion = 0x19;
    if (action == 4) motion = 388;
    if (action == 5) motion = frame < 38 ? 1 : 413;
    if (simPose != motion) {
        BtlObjAnim_PlayAuto(obj,motion,action==4?1:2);
        simPose = motion;
    }
    extern int Port_Setting(const char *,int);
    extern f32 BtlStage_GetRadius(void);
    const int flying = action == 3;
    const int reduced = flying && !Port_Setting("mod_title_motion",1);
    const int lap = reduced ? 1440 : 840;
    const f32 phase = (frame % lap) * (6.28318531f / lap);
    f32 radius = BtlStage_GetRadius() * .32f;
    if (!(radius > 80 && radius < 2000)) radius = 300;
    root[0] = flying ? radius*Mathf_Sin(phase) : 0;
    root[2] = flying ? radius*(1-Mathf_Sin(phase+1.5707963f)) : 0;
    if (flying && sStagePreviewId == SIM_EARTH) {
        unsigned held = Port_Pad(0)->held;
        /* The central mainland stays in view for the whole circuit. */
        f32 step = reduced ? .0028f : .0055f;
        if (held & (PAD_UP|PAD_LSTICK_UP)) step *= 1.6f;
        if (held & (PAD_DOWN|PAD_LSTICK_DOWN)) step *= .35f;
        simOrbit += step;
        if (simOrbit >= 6.28318531f) simOrbit -= 6.28318531f;
        root[0] = 460.f*Mathf_Sin(simOrbit);
        root[2] = 460.f*Mathf_Sin(simOrbit+1.5707963f);

    }
    if (visitObj >= 0) { root[0] = visitCenter.x+height*.78f; root[2] = visitCenter.z; }
    Vec4 probe = {root[0],-1000,root[2],1};
    struct {f32 x,y,z;u8 rest[0x24];} hit = {0};
    BtlStage_ProbeGround(-1,&probe,&hit);
    f32 ground = hit.y > -999 && hit.y < 10000 ? hit.y : 0;
    root[1] = ground;
    if (flying) {
        /* Keep both the fighter and the chase camera above the stone spires. */
        f32 ceiling = -radius*.85f;
        root[1] = ground - height - 80.f;
        if (sStagePreviewId == SIM_EARTH) ceiling = -120.f;
        if (root[1] > ceiling) root[1] = ceiling;
    }
    *(f32 *)(obj+0x964) = action == 3 ? 1.5707963f-phase : -.45f;
    if (flying && sStagePreviewId == SIM_EARTH) *(f32 *)(obj+0x964) = simOrbit+1.5707963f;
    extern void BtlObjXf_Update(u8 *);
    if (visitObj >= 0) {
        u8 *guest = BtlObj_Get(visitObj);
        f32 *p = (f32 *)(guest+0x950);
        if ((visitFace == 1 || visitFace == 4) && visitFrames == 4) {
            extern u8 *SimGuestNode(u8*,s32) __asm__("BtlObj_GetNode");
            f32 *box = (f32 *)(guest+0xAF4);
            f32 bottom = box[4];
            if (visitFace == 4) {
                u8 *left = SimGuestNode(guest,0xB), *right = SimGuestNode(guest,0xF);
                if (left && right) {
                    f32 lf = ChrView_FootBottom(guest,left,0xB,box[4]-box[1]);
                    f32 rf = ChrView_FootBottom(guest,right,0xF,box[4]-box[1]);
                    bottom = lf > rf ? lf : rf;
                }
            }
            if (bottom < p[1] && bottom > p[1]-height*2) visitSole = p[1]-bottom;
        }
        ++visitFrames;
        p[0] = visitCenter.x-height*.78f; p[2] = visitCenter.z;
        probe.x = p[0]; probe.z = p[2]; probe.y = -1000;
        BtlStage_ProbeGround(-1,&probe,&hit);
        p[1] = (hit.y > -999 && hit.y < 10000 ? hit.y : ground) + visitSole;
        if (visitFace == 8) p[1] -= 7.f;
        *(f32 *)(guest+0x964) = 1.08f;
        *(f32 *)(obj+0x964) = -1.08f;
        BtlObjXf_Update(guest);
    }
    BtlObjXf_Update(obj);
    f32 dist = height*2.8f;
    /* Follow the tangent from above the canopy. Reduced motion keeps a
       level, fixed bearing while the fighter still crosses the stage. */
    if (flying) dist *= 1.45f;
    f32 bearing = flying && !reduced ? 1.5707963f-phase+.32f : 3.14159265f;
    if (flying && sStagePreviewId == SIM_EARTH) bearing = reduced ? 0.f : simOrbit+1.5707963f;
    OrbitCam_SetAngles(flying ? -.24f : -.09f,bearing,0);
    OrbitCam_SetTarget(root[0]+dist*.14f*Port_WideFactor(),root[1]-height*.52f,root[2]);
    if (visitObj >= 0) {
        f32 *box = (f32 *)(BtlObj_Get(visitObj)+0xAF4);
        f32 h = box[4]-box[1];
        if (h > height && h < 200) height = h;
        dist = height*3.4f;
        OrbitCam_SetTarget(visitCenter.x,ground-height*.36f,visitCenter.z);
    }
    OrbitCam_SetDistRange(dist,dist);
    OrbitCam_SetDist(dist);
    ChrView_Update();
}

#include "character_ref_scene.inc"

void Port_SimPaozEnd(void) {
    extern void BtlRes_Free(int);
    SimVisitClear();
    visitFace = -1;
    if (simActor >= 0) BtlObj_Destroy(simActor);
    if (simSlot >= 0) BtlRes_Free(simSlot);
    simActor = simSlot = -1;
    Port_StagePreviewEnd();
}
#endif

