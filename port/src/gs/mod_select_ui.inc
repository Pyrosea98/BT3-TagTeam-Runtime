#include "../../include/mod_costume_ownership.h"
// Modern draft overlay. Real models are drawn by native ChrView underneath it.
#include "../../include/mod_select.h"
#include "../../include/tag_tournament_port.h"
#include "../../include/b8_selection_rules.h"
extern "C" int Port_Beta8CostumeIdentity(int,int);
extern "C" int Port_KaiokenCap(int,int);
extern "C" int Port_Beta8PortraitFileId(int,int);
extern "C" int MenuLabels_PortraitRgba(const void*,size_t,unsigned char**,int*,int*);
#include "mod_power_display.h"
extern "C" int Port_ModernStageActive(void);
static std::atomic<unsigned> sMsSequence{0};
static std::atomic<int> sMsWords[sizeof(MsView)/sizeof(int)];
static std::atomic<int> sMsMouse{0};
extern "C" void Port_ModSelectPublish(const MsView *view){
 sMsSequence.fetch_add(1,std::memory_order_acq_rel);
 int words[sizeof(MsView)/sizeof(int)];memcpy(words,view,sizeof(*view));for(unsigned i=0;i<sizeof(MsView)/sizeof(int);i++)sMsWords[i].store(words[i],std::memory_order_relaxed);
 sMsSequence.fetch_add(1,std::memory_order_release);
}
extern "C" int Port_ModSelectActive(void){return sMsWords[0].load(std::memory_order_acquire);}
extern "C" int Port_ModSelectTakeMouse(void){return sMsMouse.exchange(0,std::memory_order_acq_rel);}
static bool ms_snapshot(MsView &v){
 for(int attempt=0;attempt<3;attempt++){
  unsigned seq=sMsSequence.load(std::memory_order_acquire);if(seq&1)continue;
  int words[sizeof(MsView)/sizeof(int)];for(unsigned i=0;i<sizeof(MsView)/sizeof(int);i++)words[i]=sMsWords[i].load(std::memory_order_relaxed);
  if(seq==sMsSequence.load(std::memory_order_acquire)){memcpy(&v,words,sizeof(v));return true;}
 }return false;
}
// Render-thread caches use original selection chips, never cropped overhead faces.
extern "C" const char *PortStages_File(int);
struct MsArt {int key,stamp;SDL_GPUTexture *tex;};
static MsArt sMsArt[512];static int sMsArtStamp,sMsStageUploads;

static void ms_stage_art_path(char *path,size_t n,const char *directory,const char *filename) {
 const char *root=getenv("BT3_STAGE_ART");
 if(root&&*root)snprintf(path,n,"%s/%s/%s.rgba",root,directory,filename);
 else snprintf(path,n,"%s/beta8/mod-select/stages/%s/%s.rgba",Port_FileRoot(),directory,filename);
}
static SDL_GPUTexture *ms_art_lookup(int cid,bool stage,bool *pending){
 if(!stage&&(cid==445||cid==446))cid=(cid==445)?39:40;
 const char *file = stage && pending ? PortStages_File(cid) : "";
 int key=cid+1+(*file?20000:stage?10000:0) /* ids reach 2048: keep chip/stage/external keys apart */,slot=0;char path[700];uint32_t wh[2];
 for(int i=0;i<512;i++){if(sMsArt[i].key==key){sMsArt[i].stamp=++sMsArtStamp;return sMsArt[i].tex;}if(sMsArt[i].stamp<sMsArt[slot].stamp)slot=i;}
 if(stage&&pending){
  if(sMsStageUploads<=0){*pending=true;return nullptr;}
  --sMsStageUploads;
 }
 if(sMsArt[slot].tex)Ui_TextureFree(sMsArt[slot].tex);sMsArt[slot]={key,++sMsArtStamp,nullptr};
 if (*file)
  ms_stage_art_path(path,sizeof(path),"external",file);
 else
  snprintf(path,sizeof(path),"%s/beta8/mod-select/%s/%03d.rgba",Port_FileRoot(),stage?"stages":"chips",cid);
 FILE*f=fopen(path,"rb");
 if(!f&&!stage&&cid>=330&&cid<2048){
  int pid=Port_Beta8PortraitFileId(cid,0);
  if(pid>=0){
   unsigned volume=((unsigned)pid>>24)&15,entry=(unsigned)pid&0xffffff;
   if(volume>=3&&volume<=7){
    const char*dir=volume==3?"pak3us3":volume==4?"pak3us4":volume==6?"p25_1":volume==7?"p25_2":"dlc";
    FILE*df=nullptr;
    if(volume==3){snprintf(path,sizeof(path),"%s/mods/pak3us3/%05u.bin",Port_FileRoot(),entry);df=fopen(path,"rb");}
    if(!df){snprintf(path,sizeof(path),"%s/%s/%05u.bin",Port_FileRoot(),dir,entry);df=fopen(path,"rb");}
    if(df){
     fseek(df,0,SEEK_END);long n=ftell(df);rewind(df);
     if(n>0&&n<=16*1024*1024){
      auto*raw=(unsigned char*)malloc(n);
      if(raw){
       if(fread(raw,1,n,df)==(size_t)n){
        unsigned char*rgba=nullptr;int w=0,h=0;
        if(MenuLabels_PortraitRgba(raw,n,&rgba,&w,&h)){sMsArt[slot].tex=Ui_Texture(rgba,w,h);}
       }
       free(raw);
      }
     }
     fclose(df);
    }
   }
  }
  return sMsArt[slot].tex;
 }
 if(!f)return nullptr;
 if(fread(wh,4,2,f)!=2||!wh[0]||!wh[1]||wh[0]>1024||wh[1]>1024){fclose(f);return nullptr;}
 size_t bytes=(size_t)wh[0]*wh[1]*4;auto *rgba=(uint8_t*)SDL_malloc(bytes);if(!rgba){fclose(f);return nullptr;}
 if(fread(rgba,1,bytes,f)!=bytes||fgetc(f)!=EOF){SDL_free(rgba);fclose(f);return nullptr;}fclose(f);
 sMsArt[slot].tex=Ui_Texture(rgba,wh[0],wh[1]);return sMsArt[slot].tex;
}
static SDL_GPUTexture *ms_art(int id,bool stage=false){return ms_art_lookup(id,stage,nullptr);}
static std::atomic<unsigned> sMsStageSequence{0};static std::atomic<int> sMsStageWords[sizeof(MsStageView)/sizeof(int)];
extern "C" void Port_ModernStagePublish(const MsStageView *v){sMsStageSequence.fetch_add(1,std::memory_order_acq_rel);int w[sizeof(*v)/4];memcpy(w,v,sizeof(*v));for(unsigned i=0;i<sizeof(*v)/4;i++)sMsStageWords[i].store(w[i],std::memory_order_relaxed);sMsStageSequence.fetch_add(1,std::memory_order_release);}
extern "C" int Port_ModernStageActive(void){return sMsStageWords[0].load(std::memory_order_acquire);}
static bool ms_stage_snapshot(MsStageView &v){for(int attempt=0;attempt<3;attempt++){unsigned seq=sMsStageSequence.load(std::memory_order_acquire);if(seq&1)continue;int w[sizeof(v)/4];for(unsigned i=0;i<sizeof(v)/4;i++)w[i]=sMsStageWords[i].load(std::memory_order_relaxed);if(seq==sMsStageSequence.load(std::memory_order_acquire)){memcpy(&v,w,sizeof(v));return true;}}return false;}
extern "C" int PortSongs_Offset(int);
static const char* const sMsStageNames[]={
    "Wasteland - Noon", "Rocky Area - Noon", "Planet Namek", "Dying Namek",
    "World Tournament Stage - Noon", "Kami's Lookout", "Cell Games Arena - Evening", "Supreme Kai's World",
    "Hyperbolic Time Chamber", "City Ruins - Noon", "Mountain Road - Noon", "Islands",
    "Kame House", "Planet - Night", "Glacier", "Ruined Earth",
    "Outer Space", "Penguin Village", "Hell", "Desert - Noon",
    "King's Castle", "Muscle Tower", "Mount Paozu", "Wasteland - Evening",
    "Wasteland - Night", "Rocky Area - Evening", "Rocky Area - Night", "World Tournament Stage - Evening",
    "Cell Game - Noon", "City Ruins - Evening", "City Ruins - Night", "Desert - Evening",
    "Desert - Night", "Mountain Road - Evening", "Planet - Evening", "Random",
};
static const char* const sMsStageNamesEs[]={
 "Páramo - Mediodía", "Área rocosa - Mediodía", "Planeta Namek", "Planeta Namek agonizante",
 "Torneo de Artes Marciales", "Templo de Kamisama", "Juegos de Cell - Tarde", "Planeta Supremo",
 "Habitación del tiempo", "Ciudad en ruinas - Mediodía", "Camino de montaña - Mediodía", "Islas",
 "Casa de Kame", "Planeta - Noche", "Glaciar", "Tierra en ruinas", "Espacio exterior", "Aldea Pingüino",
 "Infierno", "Desierto - Mediodía", "Castillo del Rey", "Torre Muscle", "Montaña Paoz", "Yermos - Tarde",
 "Yermos - Noche", "Área rocosa - Tarde", "Área rocosa - Noche", "Torneo de Artes Marciales - Tarde",
 "Juegos de Cell - Mediodía", "Ciudad en ruinas GT", "Ciudad en ruinas - Noche", "Desierto - Tarde",
 "Desierto - Noche", "Torneo Multiverse", "Planeta - Tarde", "Aleatorio"
};
static const char* const sMsSongNames[]={
    "The Meteor", "Vital Burner", "Innocent World", "After The Fire", "Sweet Vibration", "Survive", "Heat Capacity", "Overture",
    "Shine", "Power Scale", "Edge of Spirit", "Caution !", "Menace", "Hot Soul", "High and Scream", "Shootout In Meteor",
    "Dynamite Battle", "Burnin' Up", "Wild Rush", "Evolution", "********", "********", "********", "********",
};
static const char *ms_song_name(int id,char *buf,size_t n,bool es){for(int i=0;i<PortSongs_Count();i++)if(PortSongs_Offset(i)==id)return PortSongs_Name(i);if(id>=0&&id<20)return sMsSongNames[id];if(id==24)return es?"Aleatorio":"Random";if(id==25)return es?"Bloqueado":"Locked";snprintf(buf,n,es?"Pista original %02d":"Original track %02d",id+1);return buf;}
static const char *ms_song_parts(int id,char *title,size_t size,char *source,size_t sourceSize,bool es){
 const char *full=ms_song_name(id,title,size,es);char copy[180];
 snprintf(copy,sizeof(copy),"%s",full);
 source[0]=0;
 const char *sep=strstr(copy," - ");
 if(sep&&(!strncmp(copy,"Budokai ",8)||!strncmp(copy,"Tenkaichi ",10)||!strncmp(copy,"Sparking",8) || (sep-copy==11&&!strncmp(copy,"Saga Saiyan",11)))){
  snprintf(source,sourceSize,"%.*s",(int)(sep-copy),copy);
  snprintf(title,size,"%s",sep+3);
 }else{
  const size_t length=strlen(copy);
  char *tag=length>=10?copy+length-10:nullptr;
  if(tag&&!strncmp(tag," (DBZ BT",8)&&tag[8]>='1'&&tag[8]<='4'&&tag[9]==')'){
   snprintf(source,sourceSize,"Dragon Ball Z: Budokai Tenkaichi %c",tag[8]);
   *tag=0;
  }else if(id>=0&&id<20)snprintf(source,sourceSize,"%s","Dragon Ball Z: Budokai Tenkaichi 3");
  snprintf(title,size,"%s",copy);
 }
 return title;
}
static const char *ms_stage_name(int id,char*buf,size_t n,bool es){
 // Beta 8 replaces these stages; stock English labels describe different scenery.
 if(id==39)return "Infierno AF";
 if(id==40)return es?"Ciudad del Oeste":"West City";
 if(id==41)return es?"Espacio exterior (Tierra)":"Outer Space (Earth)";
 if(id==29)return es?"Ciudad en ruinas GT":"City Ruins GT";
 if(id==33&&!es)return "Multiverse Tournament";
 if(id>=0&&id<36)return es?sMsStageNamesEs[id]:sMsStageNames[id];
 if(id>=42&&id<42+PortStages_Count()){
  static const struct {const char *file,*es,*en;} names[]={
   {"King_Kai_Planet.unk","Planeta de Kaio","King Kai's Planet"},
   {"Other_World_Tournament.unk","Torneo del Otro Mundo","Other World Tournament"},
   {"Inside_Buu_v2.unk","Interior de Buu","Inside Buu"},
   {"Torneo_Antiguo.unk","Torneo de Artes Marciales antiguo (Atardecer)","Old World Tournament (Sunset)"},
   {"Base_Patrulla_Roja.unk","Base de la Patrulla Roja","Red Ribbon Army Base"},
   {"Torneo_Antiguo_Dia.unk","Torneo de Artes Marciales antiguo (Día)","Old World Tournament (Day)"},
   {"Laboratorio_Gero.unk","Laboratorio de Gero","Dr. Gero's Laboratory"},
   {"Infierno_Daima.unk","Infierno de Daima","Daima Hell"}
  };
  const char *file=PortStages_File(id);
  for(const auto &entry:names)if(!strcmp(file,entry.file))return es?entry.es:entry.en;
  return PortStages_Name(id-42);
 }
 snprintf(buf,n,es?"Escenario extra %02d":"Extra stage %02d",id);return buf;
}
static void ms_random_icon(ImDrawList*d,ImVec2 c,float r){
 if(auto*t=mod_reward_art(1)){d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(c.x-r,c.y-r),ImVec2(c.x+r,c.y+r));return;}
 const ImU32 gold=IM_COL32(255,207,74,255),dark=IM_COL32(80,38,55,220),white=IM_COL32(255,245,222,255);
 d->AddCircleFilled(c,r,dark,40);d->AddCircle(c,r,gold,40,r*.055f);
 float l=c.x-r*.55f,rr=c.x+r*.55f,t=c.y-r*.3f,b=c.y+r*.3f;
 d->AddLine(ImVec2(l,t),ImVec2(l+r*.3f,t),white,r*.09f);d->AddLine(ImVec2(l+r*.3f,t),ImVec2(rr-r*.25f,b),white,r*.09f);d->AddLine(ImVec2(rr-r*.25f,b),ImVec2(rr,b),white,r*.09f);
 d->AddLine(ImVec2(l,b),ImVec2(l+r*.3f,b),gold,r*.09f);d->AddLine(ImVec2(l+r*.3f,b),ImVec2(rr-r*.25f,t),gold,r*.09f);d->AddLine(ImVec2(rr-r*.25f,t),ImVec2(rr,t),gold,r*.09f);
 d->AddTriangleFilled(ImVec2(rr+r*.08f,t),ImVec2(rr-r*.18f,t-r*.16f),ImVec2(rr-r*.18f,t+r*.16f),gold);
 d->AddTriangleFilled(ImVec2(rr+r*.08f,b),ImVec2(rr-r*.18f,b-r*.16f),ImVec2(rr-r*.18f,b+r*.16f),white);
}
static void mod_stage_draw(){
 MsStageView v;if(!ms_stage_snapshot(v)||!v.active)return;bool es=Port_Setting("mod_language",1)==1;
 if(getenv("BT3_STAGE_CLEAN")){int id=v.cursor>=0&&v.cursor<v.count?v.stages[v.cursor]:255;ImGui::GetForegroundDrawList()->AddRectFilled(ImVec2(0,0),ImVec2(8,8),IM_COL32(id,v.preview?255:0,255,255));return;}
 ImVec2 sz=ImGui::GetIO().DisplaySize;float k=sz.y/720.f,edge=24*k;auto*d=ImGui::GetForegroundDrawList();auto*font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 const ImU32 gold=IM_COL32(255,209,83,255),white=IM_COL32(249,241,230,255),pink=IM_COL32(234,119,177,255);
 auto text=[&](const char*s,float x,float y,float fs,ImU32 c,float fit){fs*=k;float w=font->CalcTextSizeA(fs,10000,0,s).x;if(w>fit)fs*=fit/w;d->AddText(font,fs,ImVec2(x,y),c,s);};
 // The native preview is rendered below this overlay once the focus settles.
 sMsStageUploads=3;
 const int focusedStage=v.cursor>=0&&v.cursor<v.count?v.stages[v.cursor]:35;
 const uint64_t now=SDL_GetTicksNS();
 static uint64_t lastDraw=0, liveSince=0;
 static int liveStage=-1;
 const uint64_t priorDraw=lastDraw;
 lastDraw=now;
 if(!v.preview||v.music)liveStage=-1;
 else if(liveStage!=focusedStage||now-priorDraw>500000000){
  liveStage=focusedStage;
  liveSince=now;
 }
 const float cover=liveStage<0?1.f:1.f-SDL_min(1.f,(float)(now-liveSince)/170000000.f);
 bool backgroundPending=false;
 auto *background=focusedStage==35?nullptr:ms_art_lookup(focusedStage,true,&backgroundPending);
 if(cover>0){
  const int alpha=(int)(cover*255.f+.5f);
  if(background){
   const float aspect=sz.x/sz.y, photo=16.f/9.f;
   const ImVec2 lo(aspect<photo?(1-aspect/photo)*.5f:0,aspect>photo?(1-photo/aspect)*.5f:0);
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)background),ImVec2(0,0),sz,lo,
       ImVec2(1-lo.x,1-lo.y),IM_COL32(255,255,255,alpha));
  }else d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(17,14,26,alpha));
 }
 if(getenv("BT3_STAGE_TIMING")){
  static FILE *log=fopen("stage-timing.csv","w");
  if(log)fprintf(log,"%llu,%llu,%d,%d,%d,%llu\n",(unsigned long long)now,
      (unsigned long long)(priorDraw?now-priorDraw:0),v.cursor,focusedStage,v.preview?1:-1,
      (unsigned long long)(SDL_GetTicksNS()-now));
 }
 const float seam=sz.x*.61f;
 d->AddRectFilledMultiColor(ImVec2(0,0),sz,IM_COL32(17,14,26,250),IM_COL32(17,14,26,0),IM_COL32(17,14,26,0),IM_COL32(17,14,26,250));
 d->AddRectFilledMultiColor(ImVec2(0,sz.y-375*k),sz,IM_COL32(17,14,26,0),IM_COL32(17,14,26,0),IM_COL32(17,14,26,255),IM_COL32(17,14,26,255));
 d->AddRectFilled(ImVec2(0,sz.y-61*k),sz,IM_COL32(14,11,23,243));
 text(v.music?(es?"Música":"Music"):(es?"Escenarios":"Stages"),edge,24*k,34,white,sz.x-edge*2);

 if(v.music){
  constexpr int rows=10;
  const int first=(v.bgmCursor/rows)*rows;
  const float width=seam-edge, top=89*k, step=48*k, px=seam+34*k, pw=sz.x-px-edge;
  char song[180], source[120], page[40];
  for(int j=0;j<rows&&first+j<v.bgmCount;++j){
   const int index=first+j,id=v.songs[index];
   const bool focus=index==v.bgmCursor,confirmed=id==v.confirmedSong,playing=id==v.playingSong;
   const float y=top+j*step;
   d->AddRectFilled(ImVec2(edge,y),ImVec2(edge+width,y+step-4*k),focus?IM_COL32(66,45,63,245):IM_COL32(21,17,30,225),7*k);
   if(focus)d->AddRect(ImVec2(edge,y),ImVec2(edge+width,y+step-4*k),gold,7*k,0,2*k);
   ms_song_parts(id,song,sizeof(song),source,sizeof(source),es);
   text(song,edge+12*k,y+(source[0]?3:10)*k,16,white,width-52*k);
   if(source[0])text(source,edge+12*k,y+23*k,11,pink,width-52*k);
   if(confirmed)d->AddCircleFilled(ImVec2(edge+width-16*k,y+20*k),4*k,gold);
   if(playing)d->AddTriangleFilled(ImVec2(edge+width-36*k,y+15*k),ImVec2(edge+width-36*k,y+25*k),ImVec2(edge+width-28*k,y+20*k),white);
  }
  text(es?"Sonando":"Now playing",px,395*k,15,pink,pw);
  text(ms_song_parts(v.playingSong,song,sizeof(song),source,sizeof(source),es),px,419*k,22,white,pw);
  text(es?"Para el combate":"For the match",px,488*k,15,gold,pw);
  text(ms_song_parts(v.confirmedSong,song,sizeof(song),source,sizeof(source),es),px,512*k,22,white,pw);
  snprintf(page,sizeof(page),es?"Página %d / %d":"Page %d / %d",first/rows+1,(v.bgmCount+rows-1)/rows);
  text(page,edge,592*k,16,white,width);
  ModPadHint hints[]={{MP_DPAD,es?"Mover":"Move"},{MP_L2R2,es?"Página":"Page"},
   {MP_CROSS,es?"Confirmar":"Confirm"},{MP_TRIANGLE,es?"Volver":"Back"}};
  mod_pad_hints(d,ImVec2(edge,679*k),sz.x-edge*2,k,hints,4);
  return;
 }
 const int count=v.count,cursor=v.cursor,cols=6,pageSize=18,first=cursor/pageSize*pageSize;
 if(count<1||cursor<0||cursor>=count)return;
 float gridW=seam-edge,gap=8*k,cw=(gridW-(cols-1)*gap)/cols,ch=145*k,top=106*k;
 auto picture=[&](int id,float x,float y,float w,float h){
  d->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+h),IM_COL32(34,20,39,255),3*k);
  if(id==35){ms_random_icon(d,ImVec2(x+w*.5f,y+h*.5f),SDL_min(w,h)*.30f);return;}
  bool pending=false;
  if(auto*t=ms_art_lookup(id,true,&pending)){
   float iw=SDL_min(w,h*16/9),ih=iw*9/16;
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x+(w-iw)*.5f,y+(h-ih)*.5f),ImVec2(x+(w+iw)*.5f,y+(h+ih)*.5f));
  }else if(!pending)text(es?"Sin imagen":"No image",x+6*k,y+h*.5f-8*k,14,white,w-12*k);
 };
 char line[180];
 for(int j=0;j<pageSize&&first+j<count;j++){
  int idx=first+j,id=v.stages[idx];float x=edge+(j%cols)*(cw+gap),y=top+(j/cols)*(ch+gap);bool selected=idx==cursor;
  d->AddRectFilled(ImVec2(x,y),ImVec2(x+cw,y+ch),selected?IM_COL32(67,49,61,240):IM_COL32(21,17,30,218),8*k);
  {
   picture(id,x+5*k,y+5*k,cw-10*k,ch-54*k);
   const char *name=ms_stage_name(id,line,sizeof(line),es);
   float size=14*k,wrap=cw-12*k;
   while(size>9*k&&font->CalcTextSizeA(size,10000,wrap,name).y>43*k)size-=k;
   d->AddText(font,size,ImVec2(x+6*k,y+ch-48*k),white,name,nullptr,wrap);
  }
  if(selected)d->AddRect(ImVec2(x,y),ImVec2(x+cw,y+ch),gold,6*k,0,2*k);
 }
 float px=seam+36*k,pw=sz.x-px-edge;
 if(!v.music){
  const char *name=ms_stage_name(focusedStage,line,sizeof(line),es);
  float size=36*k;
  while(size>20*k&&font->CalcTextSizeA(size,10000,pw,name).y>120*k)size-=k;
  d->AddText(font,size,ImVec2(px,432*k),white,name,nullptr,pw);
  if(liveStage>=0)text(es?"Vista en directo":"Live preview",px,410*k,14,gold,pw);
 }
 char name[160];int song=v.confirmedSong;
 text(es?"Banda sonora":"Soundtrack",px,567*k,14,pink,pw);
 text(ms_song_name(song,name,sizeof(name),es),px,588*k,20,white,pw);
 int page=cursor/pageSize, pages=(count+pageSize-1)/pageSize;
 snprintf(line,sizeof(line),es?"Página %d / %d":"Page %d / %d",page+1,pages);
 text(line,edge,592*k,16,white,gridW);
 for(int i=0;i<pages;++i){
  float x=edge+115*k+i*19*k;
  d->AddRectFilled(ImVec2(x,601*k),ImVec2(x+13*k,605*k),i==page?gold:IM_COL32(255,255,255,80),2*k);
 }
 ModPadHint hints[]={
  {MP_DPAD,es?"Mover":"Move"},
  {MP_L2R2,es?"Página":"Page"},
  {MP_CROSS,v.music?(es?"Guardar":"Save"):(es?"Combatir":"Fight")},
  {MP_TRIANGLE,v.music?(es?"Volver":"Back"):(es?"Equipo":"Team")},
  {MP_SQUARE,es?"Música":"Music"}
 };
 mod_pad_hints(d,ImVec2(edge,679*k),sz.x-edge*2,k,hints,v.music?4:5);
}
static bool ms_is_favorite(int cid){
 if(cid<0)return false;
 char key[40];snprintf(key,sizeof(key),"mod_favorite_%d",cid);
 return Port_Setting(key,0)!=0;
}
#include "mod_roster_library.inc"
#include "mod_fusion_page.inc"
#include "mod_select_finder_ui.inc"
#include "mod_saga_ui.inc"
static void mod_select_draw(){
 MsView v;if(sOpen||!ms_snapshot(v))return;
 if(!v.active)return;
 if(v.roster_count<1||v.cursor<0||v.cursor>=v.roster_count)return;
 if(v.mode>=5&&v.mode<=7){rb_library_draw(v);return;}
 ++sMhStamp;
 ImVec2 sz=ImGui::GetIO().DisplaySize;float k=sz.y/720.f,edge=24*k,left=sz.x*.44f;
 bool es=Port_Setting("mod_language",1)==1;bool yamcha=v.mode==4&&Port_TagTourConfig(2)==4;ImDrawList *dl=ImGui::GetForegroundDrawList();
 const bool world=v.mode==4&&Port_WorldSceneEnabled();
 const bool ancient=world&&Port_WorldAncient()!=0;
 ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 auto text=[&](const char *s,float x,float y,float fs,ImU32 color,float fit){
  fs*=k;float w=font->CalcTextSizeA(fs,10000,0,s).x;if(w>fit&&w>0)fs*=fit/w;
  dl->AddText(font,fs,ImVec2(x+k,y+k),IM_COL32(0,0,0,225),s);
  dl->AddText(font,fs,ImVec2(x,y),color,s);
 };
 const ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255),pink=IM_COL32(234,119,177,255);
 // Team size has no character preview. Cover the previous scene before drawing its panels.
 if(v.phase==0)dl->AddRectFilled(ImVec2(0,0),sz,IM_COL32(0,0,0,255));
 dl->AddRectFilled(ImVec2(0,0),ImVec2(sz.x,82*k),IM_COL32(28,13,35,235));
 dl->AddRectFilledMultiColor(ImVec2(0,82*k),ImVec2(left,sz.y-180*k),IM_COL32(29,16,38,170),IM_COL32(29,16,38,112),IM_COL32(29,16,38,120),IM_COL32(29,16,38,185));
 dl->AddRectFilled(ImVec2(0,sz.y-180*k),sz,IM_COL32(27,13,34,200));
 dl->AddLine(ImVec2(edge,82*k),ImVec2(sz.x-edge,82*k),gold,1.3f*k);
 const bool individual=v.mode==4 && Grand_Count()>0;
 text(individual?(es?"ELIGE TU LUCHADOR":"CHOOSE YOUR FIGHTER"):(es?"ELIGE TU EQUIPO":"BUILD YOUR TEAM"),edge,18*k,27,gold,left-edge);
 char line[180];snprintf(line,sizeof(line),v.mode==2?(es?"Todos contra todos  /  %d luchadores":"Free-for-All  /  %d fighters"):(es?"Tag Team  /  %d vs %d":"Tag Team  /  %d vs %d"),v.mode==2?v.total:v.a,v.total-v.a);
 if(v.mode==4){
  if(Grand_Count()){snprintf(line,sizeof(line),es?"ONE FOR ALL  /  %d rivales":"ONE FOR ALL  /  %d opponents",Grand_Count()-1);}
  else if(world){
   const char *venue=ancient?(es?"TORNEO ANTIGUO":"OLD TOURNAMENT"):(es?"TORNEO MUNDIAL":"WORLD TOURNAMENT");
   snprintf(line,sizeof(line),es?"%s  /  EQUIPO %d  /  %d luchadores":"%s  /  TEAM %d  /  %d fighters",venue,v.stage+1,v.total);

  }else{
   snprintf(line,sizeof(line),es?"TORNEO TAG TEAM  /  EQUIPO %d  /  %d luchadores":"TAG TEAM TOURNAMENT  /  TEAM %d  /  %d fighters",v.stage+1,v.total);
  }
 }
 if(v.mode!=4&&v.mode!=2&&MS_Teams(&v)>2)snprintf(line,sizeof(line),es?"%d equipos / %d luchadores":"%d teams / %d fighters",MS_Teams(&v),v.total);
 text(line,sz.x*.48f,27*k,18,white,sz.x*.48f-edge);
 ms_kit_sprite(dl,15,ImVec2(left-74*k,84*k),ImVec2(65*k,45*k),IM_COL32(255,255,255,165));
 if(v.phase==3){
  float bx=edge,by=115*k,bw=left-edge*2;
  text(es?"CONFIRMA TU EQUIPO":"CONFIRM YOUR TEAMS",bx,by,24,gold,bw);
  text(yamcha?(es?"El sorteo decide personajes, formas y trajes.":"The draw chooses fighters, forms and costumes."):(es?"Revisa tus luchadores antes de continuar.":"Review your fighters before continuing."),bx,by+36*k,15,white,bw);
  if(v.balance){ /* round 209: how even the teams are, by health, power, best form and mechanic */
   static const char *const how[2][3]={{"Even","Nearly even","Uneven"},{"Igualado","Algo desigual","Desigual"}};const ImU32 tone=v.balance==1?IM_COL32(120,226,140,255):v.balance==2?gold:pink;
   snprintf(line,sizeof(line),es?"Combate: %s":"Fight: %s",how[es][SDL_clamp(v.balance,1,3)-1]);text(line,bx,by+55*k,15,tone,bw*.45f);}
  if(v.countdown>0){snprintf(line,sizeof(line),es?"Empieza en %d · X ya · Triángulo salir":"Starts in %d · X now · Triangle leave",v.countdown/30+1);text(line,bx+bw*.45f,by+55*k,15,gold,bw*.55f);}
  else if(v.canFill&&!v.tower){static const char *const level[2][3]={{"Anybody","Even","Nearly even"},{"Cualquiera","Poder parecido","Algo desigual"}};
   snprintf(line,sizeof(line),es?"L2/R2 sorteo: %s":"L2/R2 draw: %s",level[es][SDL_clamp(v.fillLevel,0,2)]);text(line,bx+bw*.45f,by+55*k,15,white,bw*.55f);}
  float rowH=SDL_min(32*k,(sz.y-271*k-(by+76*k))/SDL_max(1,v.total));
  for(int i=0;i<v.total;i++){
   float y=by+76*k+i*rowH;char label[200];
   snprintf(label,sizeof(label),es?"Equipo %d · %s · Traje %d":"Team %d · %s · Costume %d",
            (v.mode==4?v.stage:MS_Side(&v,i))+1,Port_CharaName(v.pick[i].chara),
            B8CostumeDisplayNumber(v.pick[i].chara,v.pick[i].costume));
   dl->AddRectFilled(ImVec2(bx,y),ImVec2(bx+bw,y+rowH-2*k),i==v.focus&&v.canFill?IM_COL32(126,64,57,190):IM_COL32(71,35,66,130),3*k);
   if(i==v.focus&&v.canFill)dl->AddRect(ImVec2(bx,y),ImVec2(bx+bw,y+rowH-2*k),gold,3*k,0,1.5f*k);
   if(v.autofill[i]&&!v.tower)ms_random_icon(dl,ImVec2(bx+bw-13*k,y+rowH*.5f),SDL_min(8*k,rowH*.34f)); /* (drawn, not chosen) */
   if(auto*t=ms_art(Port_Beta8CostumeIdentity(v.pick[i].chara,v.pick[i].costume)))dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(bx+2*k,y),ImVec2(bx+rowH,y+rowH));
   text(label,bx+rowH+5*k,y+5*k,14,white,bw-rowH-(v.autofill[i]&&!v.tower?30:8)*k);
  }
  ImVec2 a(bx,sz.y-251*k),b(left-edge,sz.y-199*k);
  bool hover=ImGui::IsMouseHoveringRect(a,b);dl->AddRectFilled(a,b,hover?IM_COL32(160,82,38,245):IM_COL32(112,57,42,230),7*k);dl->AddRect(a,b,gold,7*k,0,2*k);
  ms_kit_sprite(dl,14,ImVec2(a.x+8*k,a.y+5*k),ImVec2(42*k,42*k));
  text(es?"OK · CONTINUAR":"OK · CONTINUE",a.x+58*k,a.y+15*k,20,gold,b.x-a.x-66*k);
  if(hover&&ImGui::IsMouseClicked(0))sMsMouse.store(-1,std::memory_order_release);
 }else if(!v.phase){
  text(es?"TAMAÑO DE LOS EQUIPOS":"TEAM SIZE",edge,117*k,21,white,left-edge*2);
  if(v.mode==2){if(v.tower==3){snprintf(line,sizeof(line),es?"%d en el escenario":"%d on the stage",v.total);text(line,edge,163*k,26,gold,left-edge*2);snprintf(line,sizeof(line),es?"%d participantes: a quien cae lo releva otro":"%d entrants: whoever falls is relieved",MO_Fix(3,MO_LENGTH,Port_Setting("rumble_entrants",20)));text(line,edge,200*k,16,white,left-edge*2);}else text("10 x 1",edge,173*k,40,gold,left-edge*2);}
  else{
   int teams=MS_Teams(&v),players=v.player_count>=0?v.player_count:1,rows=1+teams+players;
   float step=SDL_min(31*k,(sz.y-420*k)/rows);
   for(int row=0;row<rows;row++){
    int amount=row==0?teams:row<=teams?MS_Count(&v,row-1):v.human_team[row-teams-1]+1;
    if(row==0)snprintf(line,sizeof(line),es?"Bandos":"Teams");
    else if(v.tower&&row==2)snprintf(line,sizeof(line),"%s",es?"Rivales: los pone el modo":"Rivals: drawn by the mode");
    else if(row<=teams)snprintf(line,sizeof(line),es?"Equipo %d":"Team %d",row);
    else snprintf(line,sizeof(line),es?"P%d · Equipo":"P%d · Team",row-teams);
    float y=151*k+row*step,h=step*.96f,px=left-edge-75*k;
    dl->AddRectFilled(ImVec2(edge,y),ImVec2(left-edge,y+step-2*k),v.cursor==row?IM_COL32(126,64,57,165):IM_COL32(59,28,53,105),4*k);
    text(line,edge+10*k,155*k+row*step,17,v.cursor==row?gold:white,left-edge*2-125*k);
    ms_kit_sprite(dl,10,ImVec2(px-30*k,y),ImVec2(h,h));
    if(!ms_kit_number(dl,amount,ImVec2(px,y),h)){snprintf(line,sizeof(line),"%d",amount);text(line,px,y,18,gold,40*k);}
    ms_kit_sprite(dl,11,ImVec2(left-edge-h-5*k,y),ImVec2(h,h));
    if(v.cursor==row)dl->AddRect(ImVec2(edge,151*k+row*step),ImVec2(left-edge,151*k+(row+1)*step),gold,3*k);
   }
   {const ModPadHint h[]={{MP_DPAD,es?"Elegir / cambiar":"Choose / change"},{MP_CROSS,es?"Personajes":"Fighters"}};mod_pad_hints(dl,ImVec2(edge,sz.y-240*k),left-edge*2,k,h,2,16);}
  }
  text(es?"Hasta 10 luchadores entre todos los bandos.":"Up to 10 fighters across all teams.",edge,sz.y-205*k,15,white,left-edge*2);

 }else{
  const int first=(v.cursor/MS_PAGE)*MS_PAGE;
  float gap=6*k,cell=SDL_min((left-edge*2-gap*(MS_COLS-1))/MS_COLS,(sz.y-318*k)/5.f-gap);
  float top=118*k,rowH=cell+gap,gridX=edge+(left-edge*2-(cell*MS_COLS+gap*(MS_COLS-1)))*.5f;
  snprintf(line,sizeof(line),es?"PÁGINA %d / %d":"PAGE %d / %d",first/MS_PAGE+1,(v.roster_count+MS_PAGE-1)/MS_PAGE);
  text(line,edge,94*k,13,white,left-edge*2);
  for(int n=0;n<MS_PAGE&&first+n<v.roster_count;n++){
   int idx=first+n,cid=v.roster[idx];float x=gridX+(n%MS_COLS)*(cell+gap),y=top+(n/MS_COLS)*rowH;
   ImVec2 a(x,y),b(x+cell,y+cell);bool selected=idx==v.cursor;
   dl->AddRectFilled(a,b,selected?IM_COL32(217,141,42,120):IM_COL32(87,46,82,95),4*k);
   dl->AddRect(a,b,selected?gold:IM_COL32(197,138,82,75),4*k,0,k);
   if(cid<0)ms_random_icon(dl,ImVec2(x+cell*.5f,y+cell*.5f),cell*.36f);
   else if(SDL_GPUTexture *tex=cid>=0?ms_art(Port_Beta8CostumeIdentity(cid,selected?v.costume:0)):nullptr){
    float side=cell-6*k;float cx=(a.x+b.x)*.5f;
    dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)tex),ImVec2(cx-side*.5f,y+3*k),ImVec2(cx+side*.5f,y+3*k+side));
   }else{snprintf(line,sizeof(line),cid<0?"?":"%d",cid);text(line,x+5*k,y+8*k,15,white,cell-10*k);}
   if(ms_is_favorite(cid))dl->AddCircleFilled(ImVec2(b.x-7*k,a.y+7*k),3.4f*k,gold);
   if(v.disabled[idx]){dl->AddRectFilled(a,b,IM_COL32(20,12,26,180),4*k);text(es?"EN EL EQUIPO":"IN TEAM",x+3*k,y+cell*.45f,12,pink,cell-6*k);}
   if(selected){dl->AddRect(a,b,gold,4*k,0,2*k);ms_kit_sprite(dl,13,ImVec2(x-4*k,y-9*k),ImVec2(cell*.49f,cell*.31f));}
   if(v.phase==1&&ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(a,b))sMsMouse.store(idx+1,std::memory_order_release);
  }
  if(v.phase==1){
   const int cid=v.roster[v.cursor];
   const float x=edge,y=492*k,w=(left-2*edge-3*8*k)/4;
   const char *labels[]={ms_is_favorite(cid)?(es?"Quitar favorito":"Remove favorite"):(es?"Marcar favorito":"Add favorite"),
                         es?"Siguiente favorito":"Next favorite",es?"Buscar":"Find",es?"Equipos":"Teams"};
   for(int i=0;i<(Port_ScenarioActive()||yamcha?2:4);i++){
    ImVec2 a(x+i*(w+8*k),y),b(a.x+w,y+31*k);
    bool hovered=ImGui::IsMouseHoveringRect(a,b);
    dl->AddRectFilled(a,b,hovered?IM_COL32(112,71,76,238):IM_COL32(36,24,44,218),5*k);
    text(labels[i],a.x+8*k,a.y+7*k,14,white,w-16*k);
    if((i||cid>=0)&&hovered&&ImGui::IsMouseClicked(0))sMsMouse.store(i<2?-3-i:-8-i,std::memory_order_release);
   }
   text(es?"L3 con: X marca · L1/R1 salta · □ busca · Triángulo equipos · L2 muñeco    Stick dcho.: sagas":"L3 with: X marks · L1/R1 jumps · □ finds · Triangle teams · L2 dummy    Right stick: sagas",x,527*k,12,gold,left-2*edge);
  }
  int cid=v.find_open&&v.find_count>0?v.find_chara[v.find_pick]:v.phase==2?v.forms[v.form_cursor]:v.roster[v.cursor];const char *name=cid<0?(es?"Aleatorio":"Random"):Port_CharaName(cid);
  if(!name||!*name){snprintf(line,sizeof(line),es?"Personaje %d":"Fighter %d",cid);name=line;}
  char clean[180];snprintf(clean,sizeof(clean),"%s",name);char *cut=strchr(clean,'[');if(!cut)cut=strchr(clean,',');if(cut)*cut=0;
  text(clean,sz.x*.48f,100*k,28,gold,sz.x*.49f-edge);
  if(((cid>=17&&cid<=19)||cid==564||cid==613)&&v.costume>=4&&v.costume<=6)snprintf(line,sizeof(line),es?"%s   /   P%d elige":"%s   /   P%d choosing",v.costume==4?"Gohan (AF)":v.costume==5?"Gohan (AF) - SSJ4 2":"Gohan (AF) - SSJ4 3",v.pad+1);else if(const char*cl=Port_Beta8CostumeLabel(cid,v.costume,es))snprintf(line,sizeof(line),es?"Traje %d (%s)   /   P%d elige":"Costume %d (%s)   /   P%d choosing",B8CostumeDisplayNumber(cid,v.costume),cl,v.pad+1);else
  snprintf(line,sizeof(line),es?"Traje %d   /   P%d elige":"Costume %d   /   P%d choosing",B8CostumeDisplayNumber(cid,v.costume),v.pad+1);
  {const int kkc=cid>=0?Port_KaiokenCap(cid,v.costume):0; /* round 30f: the Estado Kaioken in red, with a pulsing red glow on the fighter */
   text(line,sz.x*.48f,142*k,16,kkc>0?IM_COL32(255,92,72,255):white,sz.x*.48f-edge);
   if(kkc>0){const float pulse=0.75f+0.25f*SDL_sinf((float)SDL_GetTicks()*0.004f);
    const ImU32 clear=IM_COL32(255,40,30,0),glow=IM_COL32(255,40,30,(int)(72*pulse));
    const ImVec2 a(left+(sz.x-left)*0.30f,255*k),b(sz.x-edge,sz.y-185*k);
    dl->AddRectFilledMultiColor(a,b,clear,clear,glow,glow);
    const float cx=(a.x+b.x)*.5f,cy=a.y+(b.y-a.y)*.6f;
    for(int r=0;r<4;r++)dl->AddCircleFilled(ImVec2(cx,cy),(70+r*30)*k,IM_COL32(255,50,40,(int)((24-r*5)*pulse)),48);}}
  if(v.preset==0)snprintf(line,sizeof(line),es?"Potaras: normal":"Potaras: normal");
  else if(v.preset<=3)snprintf(line,sizeof(line),es?"Potaras: personalizado %d":"Potaras: custom set %d",v.preset);
  else snprintf(line,sizeof(line),es?"Potaras: personaje guardado %d":"Potaras: saved character %d",v.preset-3);
  text(line,sz.x*.48f,165*k,14,white,sz.x*.48f-edge);
  {
   const char *power=Port_CharaPower(cid,v.costume);
   if(power){
    snprintf(line,sizeof(line),es?"Poder: %s":"Power: %s",power);
    text(line,sz.x*.48f,189*k,19,gold,sz.x*.48f-edge);
   }
  }
  if(v.potara_available){
   const float x=sz.x*.48f, width=sz.x*.48f-edge;
   const char *red=v.potara_red?(es?"Sí":"On"):(es?"No":"Off");
   snprintf(line,sizeof(line),es?"L3 + R3  Pótara roja: %s":"L3 + R3  Red Potara: %s",red);
   text(line,x,217*k,14,v.potara_red?pink:white,width);
   if(v.potara_bars)
    snprintf(line,sizeof(line),es?"L2 + R2  Tope de vida: %d barras":"L2 + R2  Life cap: %d bars",v.potara_bars);
   else
    snprintf(line,sizeof(line),"%s",es?"L2 + R2  Tope de vida: sin tope":"L2 + R2  Life cap: none");
   text(line,x,239*k,14,white,width);
  }
  if(v.phase==1&&!v.find_open&&!v.team_open&&!v.fus_open)sg_draw(v,dl,font,sz,k,es); /* round 199 */
  // Ownership lives next to the team roster, away from the model.
  int activeTeam=v.mode==4?v.stage:(v.slot>=0&&v.slot<v.total)?MS_Side(&v,v.slot):0;
  snprintf(line,sizeof(line),es?"Equipo %d / P%d elige":"Team %d / P%d choosing",activeTeam+1,v.pad+1);
  text(line,sz.x*.66f,sz.y-46*k,14,activeTeam?pink:gold,sz.x*.34f-edge);
  if(v.phase==2&&v.form_count>0){
   // A form reel occupies the grid column; the full model remains unobscured.
   dl->AddRectFilled(ImVec2(0,82*k),ImVec2(left,sz.y-180*k),IM_COL32(29,16,38,190));
   text(es?"ELIGE LA TRANSFORMACIÓN":"CHOOSE YOUR FORM",edge,100*k,18,gold,left-edge*2);
   int fc=MS_FORM_COLS(v.form_count),fr=(v.form_count+fc-1)/fc; /* every form fits above the team cards */
   float fw=SDL_min(SDL_min((left-edge*2-6*k*(fc-1))/fc,110*k),(sz.y-176*k-142*k)/fr-9*k),fh=fw,formX=(left-(fw*fc+6*k*(fc-1)))*.5f;
   for(int f=0;f<v.form_count;f++){
    float x=formX+(f%fc)*(fw+6*k),y=142*k+(f/fc)*(fh+9*k);bool selected=f==v.form_cursor;
    dl->AddRectFilled(ImVec2(x,y),ImVec2(x+fw,y+fh),selected?IM_COL32(135,73,76,235):IM_COL32(67,37,67,220),4*k);
    if(auto*t=ms_art(Port_Beta8CostumeIdentity(v.forms[f],v.costume))){float d=fw-25*k;dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x+(fw-d)*.5f,y+4*k),ImVec2(x+(fw+d)*.5f,y+4*k+d));}
    const char*fn=Port_CharaName(v.forms[f]);char formName[180];snprintf(formName,sizeof(formName),"%s",fn?fn:"");char*meta=strchr(formName,'[');if(!meta)meta=strchr(formName,',');if(meta)*meta=0;text(formName,x+5*k,y+fh-22*k,13,white,fw-10*k);
    if(v.formDisabled[f])dl->AddRectFilled(ImVec2(x,y),ImVec2(x+fw,y+fh),IM_COL32(20,12,26,180),4*k);
    if(selected)dl->AddRect(ImVec2(x,y),ImVec2(x+fw,y+fh),gold,4*k,0,2*k);
   }
  }
  if(v.loading)text(es?"Cargando modelo...":"Loading model...",sz.x*.48f,174*k,13,pink,sz.x*.48f-edge);
 }
 // Team cards share two rows; chips remain square for every legal composition.
 float base=sz.y-166*k,usable=sz.x-edge*2;int teams=MS_Teams(&v),cols=(teams+1)/2;
 for(int team=0;team<teams;team++){
  int count=MS_Count(&v,team),start=0;while(start<v.total&&MS_Side(&v,start)!=team)start++;
  float cw=usable/cols,x=edge+(team%cols)*cw,y=base+(team/cols)*63*k;
  if(individual)snprintf(line,sizeof(line),"%s",es?"TU LUCHADOR":"YOUR FIGHTER");
  else snprintf(line,sizeof(line),es?"EQUIPO %d":"TEAM %d",v.mode==4?v.stage+1:team+1);text(line,x,y,12,team&1?pink:gold,cw-8*k);
  float w=SDL_min(39*k,(cw-8*k-(count-1)*3*k)/count);
  for(int j=0;j<count;j++){int slot=start+j;MsPick&p=v.pick[slot];float px=x+j*(w+3*k),py=y+17*k;
   dl->AddRectFilled(ImVec2(px,py),ImVec2(px+w,py+w),IM_COL32(80,45,74,170),3*k);
   if(p.chara>=0){if(auto*t=ms_art(Port_Beta8CostumeIdentity(p.chara,p.costume)))dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(px,py),ImVec2(px+w,py+w));}
   if(v.phase&&slot==v.slot)dl->AddRect(ImVec2(px,py),ImVec2(px+w,py+w),gold,3*k,0,2*k);
   if(p.pad>=0){snprintf(line,sizeof(line),"P%d",p.pad+1);text(line,px+2*k,py+w-13*k,11,gold,w-3*k);}
  }
 }
 if(v.error==2)text(es?"Este personaje ya está en tu equipo.":"This fighter is already on your team.",edge,sz.y-44*k,15,pink,sz.x-edge*2);
 else if(v.error)text(es?"La distribucion no tiene espacio para todos los jugadores.":"This split has no space for all assigned players.",edge,sz.y-44*k,15,pink,sz.x-edge*2);
 else if(v.phase==3&&yamcha){const ModPadHint h[]={{MP_CROSS,es?"Confirmar":"Confirm"},{MP_SQUARE,es?"Sortear de nuevo":"Reroll"},{MP_CIRCLE,es?"Salir":"Cancel"}};mod_pad_hints(dl,ImVec2(edge,sz.y-39*k),sz.x-edge*2,k,h,3,15);}
 else if(v.phase==3&&v.canFill){const ModPadHint h[]={{MP_CROSS,es?"Confirmar":"Confirm"},{MP_SQUARE,v.tower?(es?"Otros rivales":"Other rivals"):v.focus>=0?(es?"Otro en su lugar":"Another instead"):(es?"Sortear de nuevo":"Draw again")},{MP_TRIANGLE,es?"Volver":"Back"},{MP_UD,es?"Elegir uno":"Choose one"},{MP_L2R2,es?"Equilibrio":"Evenness"}};mod_pad_hints(dl,ImVec2(edge,sz.y-39*k),sz.x-edge*2,k,h,v.tower?3:5,14);}
 else if(v.phase==3){const ModPadHint h[]={{MP_CROSS,es?"Confirmar":"Confirm"},{MP_TRIANGLE,es?"Volver / editar":"Back / edit"},{MP_CIRCLE,es?"Salir":"Cancel"}};mod_pad_hints(dl,ImVec2(edge,sz.y-39*k),sz.x-edge*2,k,h,3,15);}
 else {
  {const ModPadHint h[]={{MP_L1R1,es?"Página":"Page"},{MP_L2R2,es?"Traje":"Costume"},{MP_R3,es?"Potaras":"Potaras"},{MP_SELECT,es?"Reglas":"Rules"},{MP_START,es?"Fusiones":"Fusions"}};mod_pad_hints(dl,ImVec2(edge,sz.y-46*k),sz.x-edge*2,k,h,v.mode<=3?5:4,13);}
  const char *labels[2][4]={{"Choose","Auto-fill","Back","Cancel"},{"Elegir","Completar","Atras","Salir"}};
  float yy=sz.y-17*k,step=SDL_min(145*k,(sz.x-edge*2)/4);
  for(int n=0;n<4;n++){float x=edge+n*step;ImU32 c=n==0?IM_COL32(100,174,255,255):n==1?pink:n==2?IM_COL32(92,222,145,255):IM_COL32(247,110,106,255);
   if(n==0){dl->AddLine(ImVec2(x-4*k,yy-4*k),ImVec2(x+4*k,yy+4*k),c,1.7f*k);dl->AddLine(ImVec2(x+4*k,yy-4*k),ImVec2(x-4*k,yy+4*k),c,1.7f*k);}
   else if(n==1)dl->AddRect(ImVec2(x-5*k,yy-5*k),ImVec2(x+5*k,yy+5*k),c,0,0,1.7f*k);
   else if(n==2)dl->AddTriangle(ImVec2(x,yy-6*k),ImVec2(x-6*k,yy+5*k),ImVec2(x+6*k,yy+5*k),c,1.7f*k);
   else dl->AddCircle(ImVec2(x,yy),5*k,c,16,1.7f*k);
   text(labels[es][n],x+12*k,yy-9*k,14,white,step-20*k);
  }
 }
 if(v.fus_open)ms_fusion_page(v,dl,font,sz,k,es);
 if(v.find_open)ms_finder_page(v,dl,font,sz,k,es);
 if(v.team_open)ms_teams_page(v,dl,font,sz,k,es);
 if(v.potara_draft){
  const float width=SDL_min(380*k,sz.x-2*edge);
  const float x=(sz.x-width)*.5f, y=(sz.y-144*k)*.5f;
  dl->AddRectFilled(ImVec2(0,0),sz,IM_COL32(0,0,0,100));
  dl->AddRectFilled(ImVec2(x,y),ImVec2(x+width,y+144*k),IM_COL32(32,20,43,255),8*k);
  dl->AddRect(ImVec2(x,y),ImVec2(x+width,y+144*k),gold,8*k);
  snprintf(line,sizeof(line),es?"Tope de vida: %d barras":"Life cap: %d bars",v.potara_draft);
  text(line,x+20*k,y+16*k,20,gold,width-40*k);
  const float start=x+20*k, end=x+width-20*k, track=y+79*k;
  const float thumb=start+(end-start)*(v.potara_draft-1)/99.f;
  dl->AddLine(ImVec2(start,track),ImVec2(end,track),white,2*k);
  dl->AddCircleFilled(ImVec2(thumb,track),6*k,gold);
  text(es?"Izq. / der. Ajustar   X Aplicar   Triángulo Cancelar":"Left / right Adjust   X Apply   Triangle Cancel",
       start,y+105*k,13,white,end-start);
 }
 if(v.mode==4&&Port_WorldSceneEnabled())world_selection_caption();
 if(v.mode==4 && Port_SeriesKind())series_caption(dl,sz,Port_SeriesKind(),es,true);
 if(v.mode==4&&Port_BigTournamentHostEnabled()) big_tournament_caption(dl,sz,font,es,true);
}
