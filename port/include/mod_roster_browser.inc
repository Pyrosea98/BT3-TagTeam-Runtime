/* Single-character library/editor and native Ultimate Battle selection. */
extern void Port_RosterFocusPublish(int,int,int);
extern int Port_StagePreviewStep(int);extern void Port_StagePreviewEnd(void);
extern s32 Port_EvoSaveRun(void),ChrTbl_GetExp(s32,s32);
extern void Port_ReferenceBegin(void),Port_ReferenceSelect(int),Port_ReferenceAction(int,int),Port_ReferenceTick(void),Port_ReferenceEnd(void);
static MsView *sRbView;

extern void OrbitCam_SetTarget(f32,f32,f32),OrbitCam_SetAngles(f32,f32,f32),OrbitCam_SetDist(f32),OrbitCam_SetDistRange(f32,f32);
extern void Port_RosterInfoPublish(int,int,int,int,const int*,int,int);
extern void Port_RosterNamesPublish(const char*,const char*);
extern int Port_RosterCommand(void);
extern int Port_RosterPresetRead(int,int,u16*),Port_RosterPresetWrite(int,int,const u16*);
extern void Port_RosterItemDetailPublish(int,const char*);
extern void Port_RosterItemPublish(int,int,int,int,const char*);
extern int PortA11y_Utf8(char*,int,const u16*);
static int rb_cell(int cid){int i,j;for(i=0;i<97;i++){if(sMsAuthored[i].id==cid)return i;for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==cid)return i;}return -1;}
static int rb_owner(int cid){int owner=Port_Beta8SelectFormOwner(cid);return owner>=0?owner:cid;}
static void rb_read(int cid,int set,u16*out){int cell=rb_cell(cid),k,j,empty=1;memset(out,0,16);if(cell>=0){memcpy(out,gSaveData->custom[cell].item[set],16);return;}Port_RosterPresetRead(rb_owner(cid),set,out);for(j=0;j<8;j++)if(out[j]){empty=0;break;}if(empty&&set>=0&&set<3&&gSaveData){for(k=0;k<97;k++){for(j=0;j<8;j++)if(gSaveData->custom[k].item[set][j]){memcpy(out,gSaveData->custom[k].item[set],16);return;}}}}
extern void Port_RosterEditFocus(int);
extern int Port_PcSaveCommit(const void *);
extern s32 McCard_Checksum(u32 *,s32,s32);
extern void Port_PcSaveSetView(int);
static int rb_write(int cid,int set,const u16 *in){
    int cell=rb_cell(cid),ok;
    if(cell>=0){
        SaveData next=*gSaveData;
        memcpy(next.custom[cell].item[set],in,16);
        McCard_Checksum((u32 *)&next,SAVE_SIZE,1);
        ok=Port_PcSaveCommit(&next);
        if(ok)*gSaveData=next;
    }else ok=Port_RosterPresetWrite(rb_owner(cid),set,in);
    Port_PcSaveSetView(ok?6:3);
    return ok;
}
typedef struct RbItem{u8 type,group,picture,slots;u8 unused[16];s32 flags;u8 pad[16];} RbItem;
extern s32 ChrTbl_GetLevel(s32,s32,s32),ItemTbl_CanEquip(s32,s32,RbItem*);
static int rb_cost(const u16*ids,RbItem*t){int i,n=0;for(i=0;i<7;i++)if(ids[i]>0&&ids[i]<=350)n+=t[ids[i]-1].slots;return n;}
static void rb_publish_items(void){int i;char name[240];RbItem*t=(RbItem*)MPACK_AT(gCommonRes->data[2],2);void*texts=NULL;
 if(gMenuArc7){u32*pack=(u32*)MPACK_AT(gMenuArc7,3);void*res=Sprite_Unpack(pack,NULL,NULL);if(res){texts=MPACK_AT(res,37);for(i=0;i<350;i++){u16*line=(u16*)MPACK_AT(texts,i+1);name[0]=0;PortA11y_Utf8(name,sizeof(name),line);Port_RosterItemPublish(i,gSaveData->item[i]&1,t[i].slots,t[i].flags,name);{char detail[512];void *help=MPACK_AT(res,2),*descs=MPACK_AT(help,5);PortA11y_Utf8(detail,sizeof(detail),(u16*)MPACK_AT(descs,i+1));Port_RosterItemDetailPublish(i,detail);}}Heap_Free(res);return;}}
 for(i=0;i<350;i++){snprintf(name,sizeof(name),"Potara %d",i+1);Port_RosterItemPublish(i,gSaveData->item[i]&1,t[i].slots,t[i].flags,name);Port_RosterItemDetailPublish(i,"");}}
extern int Port_RosterLevelRead(int,int*),Port_RosterLevelWrite(int,int,int);
static int rb_progress(int cid,int*exp,int*next,int*level){int cell=rb_cell(cid),d=Port_Beta8StockAlias(cid),saved[2]={0,0};if(d<0||d>160)d=0;u8*row=(u8*)MPACK_AT(gCommonRes->data[2],1)+d*60;if(cell>=0){*level=gSaveData->custom[cell].level;*exp=gSaveData->custom[cell].unk30;}else{Port_RosterLevelRead(rb_owner(cid),saved);*level=saved[0];*exp=saved[1];}int capacity=*(u16*)(row+14)+*level;*next=*level>=0&&*level<7&&capacity<7?((s32*)(row+16))[*level]:0;return capacity<1?1:capacity>7?7:capacity;}
static int rb_capacity(int cid){int e,n,l;return rb_progress(cid,&e,&n,&l);}
extern void Port_RosterUpgradeQuote(int count,int maximum,int cost);
static int rb_quote(int cid,int count,int *target,int *limit){
    int exp,next,level,cap=rb_progress(cid,&exp,&next,&level),donor=Port_Beta8StockAlias(cid);
    if(donor<0||donor>160)donor=0;
    const u8 *row=(const u8*)MPACK_AT(gCommonRes->data[2],1)+donor*60;
    int previous=exp;*limit=0;*target=exp;
    for(int step=1;step<=7-cap && level>=0 && level+step<=7;step++){
        int threshold=((const s32*)(row+16))[level+step-1];
        if(threshold<=previous)break;
        *limit=step;previous=threshold;
        if(step==count)*target=threshold;
    }
    return count>=1 && count<=*limit ? *target-exp : 0;
}
static int rb_upgrade(int cid,int count){
    int exp,next,level,target,limit,cell=rb_cell(cid);
    rb_progress(cid,&exp,&next,&level);
    int pay=rb_quote(cid,count,&target,&limit);
    if(pay<=0 || pay>gSaveData->money)return 7;
    SaveData proposed=*gSaveData;
    proposed.money-=pay;
    if(cell>=0){
        proposed.custom[cell].unk30=target;
        proposed.custom[cell].level=level+count;
    }else if(!Port_RosterLevelWrite(rb_owner(cid),level+count,target))return 3;
    McCard_Checksum((u32 *)&proposed,SAVE_SIZE,1);
    int ok=Port_PcSaveCommit(&proposed);
    if(ok)*gSaveData=proposed;
    else if(cell<0)Port_RosterLevelWrite(rb_owner(cid),level,exp);
    Port_PcSaveSetView(ok?6:3);
    return ok?4:3;
}
int Port_RosterBrowse(int kind,MsPick*out,int count,int dp){
 MsView v;int referenceComment=0;int lastModel=-1,lastModelCost=-1;int inventoryCursor=0,picking=0,upgradeCount=1;int release=1;int result=0,old=-1,done=0,i,set=0,slot=0,status=0,focus=0;u16 equipped[8]={0},drafts[3][8]={{0}};
 if(kind<5||kind>7||count<1||count>5)return 0;
 memset(&v,0,sizeof(v));v.active=1;v.phase=1;v.mode=kind;v.player_count=1;v.total=count;v.a=count;v.slot=0;
 if(!ms_catalog(&v,0))return 0;sg_begin(&v);
 if(kind==7||kind==5){
     extern char *getenv(const char *);
     extern int printf(const char *,...);
     static int audited;
     if(!audited && ((kind==7&&getenv("BT3_MISSION_AUDIT"))||(kind==5&&getenv("BT3_REFERENCE_AUDIT")))){
         static MsView catalog;catalog=v;audited=1;
         for(i=0;i<catalog.roster_count;i++){
             int c=catalog.roster[i],costume,j;
             catalog.cursor=i;
             printf("mission roster %d %d\n",c,c);
             if(kind==5){
                 int forms[MS_FORMS],n=Port_Beta8FormList(c,forms,MS_FORMS),source;
                 if(!n){n=sMsCatalog[i].formCount;if(n>MS_FORMS)n=MS_FORMS;for(j=0;j<n;j++)forms[j]=sMsCatalog[i].form[j];}
                 /* Test even hypothetical source forms, giving an upper bound on reachability. */
                 for(source=-1;source<n;source++){
                     const int id=source<0?c:forms[source];
                     if(id<0||id>=MS_CHARACTERS)continue;
                     for(costume=0;costume<8;costume++){
                         if(costume&&!Port_ModSelectCostumeOk(id,costume))continue;
                         ms_refresh_forms(&catalog,id,costume,id);
                         for(j=0;j<catalog.form_count;j++)printf("library path %d %d %d %d\n",c,id,costume,catalog.forms[j]);
                     }
                 }
                 if(c==73)printf("library bardock count %d model %d allowed %d\n",n,Port_ModSelectCostumeOk(329,0),Port_Beta8FormAllowed(c,0,329));
             }
             for(costume=0;costume<ChrTbl_WrapCostume(c,NULL)&&costume<8;costume++){
                 if(!Port_ModSelectCostumeOk(c,costume))continue;
                 ms_refresh_forms(&catalog,c,costume,c);
                 for(j=0;j<catalog.form_count;j++)if(kind==5)printf("reference form %d %d %d\n",c,costume,catalog.forms[j]);else printf("mission roster %d %d\n",c,catalog.forms[j]);
             }
         }
     }
 }
 gProgress->flags&=~MPROG_FREEZE;Port_ModSelectPublish(&v);
 if(kind==6)rb_publish_items();
 sRbView=&v;if(kind==5){Port_ReferenceBegin();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}OrbitCam_SetPadLocked(1);}if(kind==5||kind==6)Bgm_Play(0x10B18);Port_RosterCommand();if(kind==6||kind==7){ChrView_Init();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}OrbitCam_SetPadLocked(1);Port_MenuScene3D(1);}else Port_MenuScene3D(0);PortInput_KeyboardContext(1);
 ColorFade_StartIn(0,0,0,20);
 for(;!done;){unsigned pressed,repeat;int cid,cmd;Pad*pad;
 Gfx_BeginFrame();Pad_Update();Snd_Update();ColorFade_Update();pad=Port_Pad(0);pressed=pad->pressed;repeat=pad->repeat;cmd=Port_RosterCommand();if(release){if(!(pad->held&(PAD_CROSS|PAD_CIRCLE|PAD_TRIANGLE|PAD_SQUARE|PAD_START)))release=0;pressed=repeat=0;cmd=-1;}if(v.phase!=4&&v.phase!=6&&(pressed&PAD_R3))v.preset=(v.preset+1)%4;
 if((pressed&PAD_CIRCLE)&&!referenceComment){done=1;goto rb_draw;}
 if(kind==7&&v.slot>0&&(pressed&PAD_SQUARE)){result=v.slot;done=1;goto rb_draw;}
 cid=(v.phase==3||v.phase==4||v.phase==5||v.phase==6)?v.pick[0].chara:ms_view_chara(&v);
 if(v.phase==6){
  int target,limit;rb_quote(cid,1,&target,&limit);
  if((repeat&PAD_LEFT)||cmd==7){if(upgradeCount>1)upgradeCount--;}
  else if((repeat&PAD_RIGHT)||cmd==8){if(upgradeCount<limit)upgradeCount++;}
  else if((pressed&PAD_SQUARE)||cmd==9){if(limit>0)upgradeCount=limit;}
  if((pressed&PAD_TRIANGLE)||cmd==6){v.phase=4;status=0;release=1;}
  else if((pressed&PAD_CROSS)||cmd==5){status=rb_upgrade(cid,upgradeCount);if(status==4)v.phase=4;release=1;Snd_PlaySe(1,status==4?1:7);}
 }else if(kind==5&&(v.phase==3||v.phase==5)){
   if(v.phase==3 && referenceComment){
     if((pressed&(PAD_CROSS|PAD_TRIANGLE|PAD_CIRCLE))||cmd==6){
       referenceComment=0;Port_ReferenceAction(0,cid);release=1;Snd_PlaySe(1,2);
     } else if(pressed&PAD_SQUARE){
       Port_ReferenceAction(4,Port_Beta8CostumeIdentity(v.pick[0].chara,v.costume));
     }
     goto rb_draw;
   }
   if(v.phase==3){if(repeat&(PAD_UP|PAD_LSTICK_UP))focus=(focus+3)%4;if(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))focus=(focus+1)%4;if(cmd>=4000&&cmd<4004){focus=cmd-4000;pressed|=PAD_CROSS;}if(pressed&PAD_CROSS){referenceComment=focus==2?4:0;Port_ReferenceAction(referenceComment?4:focus,referenceComment?Port_Beta8CostumeIdentity(v.pick[0].chara,v.costume):cid);if(referenceComment)release=1;if(focus==3){v.phase=5;Port_MenuScene3D(1);lastModel=-1;}Snd_PlaySe(1,1);}}
   else if(pressed&(PAD_LEFT|PAD_RIGHT|PAD_L2|PAD_R2)){v.costume=ms_next_costume(cid,v.costume,pressed&(PAD_RIGHT|PAD_R2)?1:-1);lastModel=-1;}
   if(pressed&PAD_TRIANGLE){if(v.phase==5){ChrView_Hide();Port_MenuScene3D(0);v.phase=3;}else v.phase=2;Snd_PlaySe(1,2);}Port_RosterFocusPublish(focus,gSaveData->money,0);goto rb_draw;
  }else if(v.phase==4){
#include "kaio_edit_input.inc"
 }else{
  int delta=(repeat&(PAD_LEFT|PAD_LSTICK_LEFT))?-1:(repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))?1:(repeat&(PAD_UP|PAD_LSTICK_UP))?-(v.phase==2?3:MS_COLS):(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))?(v.phase==2?3:MS_COLS):0;
  if(v.phase==1&&sg_input(&v,pressed,repeat,pad->held,cmd))goto rb_draw;
  if(v.phase==1&&kind==7&&(cmd==6103||((pad->held&PAD_L3)&&(pressed&PAD_CROSS)))){
   int pool[MS_ROSTER],n=0,j,used=0;
   for(j=0;j<v.slot;j++){int id=Port_Beta8StockAlias(out[j].chara);used+=ChrTbl_GetCost(id>=0&&id<=160?id:0);}
   for(j=0;j<v.roster_count;j++){
    int id=Port_Beta8StockAlias(v.roster[j]);
    if(dp<=0||used+ChrTbl_GetCost(id>=0&&id<=160?id:0)<=dp)pool[n++]=j;
   }
   if(!n){status=2;Snd_PlaySe(1,7);goto rb_draw;}
   v.cursor=pool[Rand_Range(n)];v.costume=sg_outfit(&v,v.roster[v.cursor]);goto rb_accept;
  }
  if(delta){if(v.phase==2){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=MS_Move(v.form_cursor,delta,v.form_count);/* Carry the outfit across forms like the main selector does: costume 0 is not selectable for every form. */c=Port_Beta8TransformCostume(prev,c,v.forms[v.form_cursor]);ChrTbl_WrapCostume(v.forms[v.form_cursor],&c);if(!Port_Beta8CostumeSelectable(v.forms[v.form_cursor],c))c=ms_next_costume(v.forms[v.form_cursor],c,1);v.costume=c;}else{v.cursor=MS_Move(v.cursor,delta,v.roster_count);v.costume=0;}Snd_PlaySe(1,0);}
  if(v.phase==1&&(pressed&(PAD_L1|PAD_R1))){v.cursor=MS_Move(v.cursor,pressed&PAD_R1?MS_PAGE:-MS_PAGE,v.roster_count);Snd_PlaySe(1,0);}
  if(v.phase==1&&cmd>=2000&&cmd<2000+v.roster_count){v.cursor=cmd-2000;v.costume=0;}
  if(v.phase==2&&cmd>=3000&&cmd<3000+v.form_count&&cmd-3000!=v.form_cursor){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=cmd-3000;/* Same outfit carry as the pad path: a stale outfit can be unselectable for the clicked form. */c=Port_Beta8TransformCostume(prev,c,v.forms[v.form_cursor]);ChrTbl_WrapCostume(v.forms[v.form_cursor],&c);if(!Port_Beta8CostumeSelectable(v.forms[v.form_cursor],c))c=ms_next_costume(v.forms[v.form_cursor],c,1);v.costume=c;}
  cid=ms_view_chara(&v);if(v.phase==1&&v.saga==SG_AF&&cid==17)v.costume=4;
  if(!(v.saga==SG_AF&&v.roster[v.cursor]==17)&&(pressed&(PAD_L2|PAD_R2))){v.costume=sg_costume(&v,cid,pressed&PAD_R2?1:-1);cid=ms_view_chara(&v);Snd_PlaySe(1,0);if(v.phase==2)ms_refresh_forms(&v,cid,v.costume,cid);}
  if(pressed&PAD_TRIANGLE){Snd_PlaySe(1,2);if(v.phase==2){v.phase=1;v.form_count=0;}else if(v.slot>0){v.slot--;v.total=count;}else done=1;}
  if((pressed&PAD_CROSS)||cmd==3){
   if(v.phase==1){ms_refresh_forms(&v,cid,v.costume,cid);if(v.form_count>1)v.phase=2;else if(kind==5){v.form_count=1;v.forms[0]=cid;v.form_cursor=0;v.phase=2;}else goto rb_accept;}
   else{
 rb_accept:
    cid=ms_view_chara(&v);if(kind==5){v.pick[0].chara=cid;v.pick[0].costume=v.costume;v.phase=3;focus=0;Port_ReferenceSelect(cid);Port_ReferenceAction(0,cid);}else if(kind==6){memset(&v.pick[0],0,sizeof(v.pick[0]));v.pick[0].chara=cid;v.pick[0].costume=v.costume;for(i=0;i<3;i++)rb_read(cid,i,drafts[i]);memcpy(equipped,drafts[set],16);picking=0;slot=0;status=0;v.phase=4;}
    else if(kind==7){int used=0,j;for(j=0;j<v.slot;j++){int d=Port_Beta8StockAlias(out[j].chara);used+=ChrTbl_GetCost(d>=0&&d<=160?d:0);}int d=Port_Beta8StockAlias(cid);used+=ChrTbl_GetCost(d>=0&&d<=160?d:0);if(dp>0&&used>dp){status=2;Snd_PlaySe(1,7);}else{memset(&out[v.slot],0,sizeof(MsPick));out[v.slot].chara=cid;out[v.slot].costume=v.costume;out[v.slot].pad=0;ms_items(&v,cid,out[v.slot].items);v.pick[v.slot]=out[v.slot];if(++v.slot>=count){result=v.slot;done=1;}else{v.phase=1;v.form_count=0;v.costume=0;}}}
   }Snd_PlaySe(1,1);
  }
 }
 rb_draw:
 if(v.phase!=6)upgradeCount=1;
 if(v.phase==6){int target,limit,cost=rb_quote(v.pick[0].chara,upgradeCount,&target,&limit);Port_RosterUpgradeQuote(upgradeCount,limit,cost);}
 Port_RosterEditFocus(picking);
 cid=(v.phase==4||v.phase==3||v.phase==5||v.phase==6)?v.pick[0].chara:ms_view_chara(&v);if(cid!=old){old=cid;status=0;if(kind==5)Port_ReferenceSelect(cid);}
 if(v.phase==4||v.phase==6){int values[8],cell=rb_cell(cid),d=Port_Beta8StockAlias(cid);if(d<0||d>160)d=0;for(i=0;i<8;i++)values[i]=equipped[i];Port_RosterInfoPublish(kind,cid,set,slot,values,rb_capacity(cid),status);}
 else Port_RosterInfoPublish(kind,cid,set,v.slot,NULL,0,status);
 {int e,n,l;rb_progress(cid,&e,&n,&l);Port_RosterFocusPublish(kind==5&&(v.phase==3||v.phase==5)?focus:inventoryCursor,gSaveData->money,n>e?n-e:0);}
 if(v.phase==1&&v.sagaMenu){
  Job_Run();v.loading=ChrView_IsLoading();Port_MenuScene3D(1);
  if(!v.loading&&lastModel!=-2){Port_ChrViewRandomStage();lastModel=-2;lastModelCost=-1;}
  OrbitCam_SetPadLocked(1);ChrView_Update();
 }else{
 if(kind==5&&lastModel==-2){ChrView_Hide();Port_MenuScene3D(0);lastModel=-1;}
 if(kind==5){Job_Run();Port_ReferenceTick();if(v.phase==5){Job_Run();v.loading=ChrView_IsLoading();if(!v.loading&&(lastModel!=cid||lastModelCost!=v.costume)){ChrView_Show(cid,v.costume,0);lastModel=cid;lastModelCost=v.costume;v.loading=1;}OrbitCam_SetPadLocked(0);ChrView_Update();}}if(kind==6||kind==7){Job_Run();v.loading=ChrView_IsLoading();if(!v.loading&&(lastModel!=cid||lastModelCost!=v.costume)){ChrView_Show(cid,v.costume,0);lastModel=cid;lastModelCost=v.costume;v.loading=1;}OrbitCam_SetPadLocked(1);ChrView_Update();}}Port_ModSelectPublish(&v);ColorFade_Draw();Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();
 }
 sRbView=NULL;if(kind==5)Port_ReferenceEnd();if(kind==6||kind==7){ChrView_Hide();ChrView_Term();}if(kind==5||kind==6)Adx_StopAll();Port_MenuScene3D(0);PortInput_KeyboardContext(0);v.active=0;Port_ModSelectPublish(&v);Dma_ResetBuffers();return result;
}
