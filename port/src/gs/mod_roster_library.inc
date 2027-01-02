#include <vector>
#include "mod_reference_profiles.h"
// Full-roster library and editor. Snapshots contain values/text, never native pointers.
static std::atomic<int> sRbCommand{-1},sRbInfo[18];
struct RbItemUi{int owned,cost,flags;char name[240];};
static std::mutex sRbMutex;
static char sRbItemDetail[350][512];
extern "C" void Port_RosterItemDetailPublish(int idx,const char*text){if(idx>=0&&idx<350){std::lock_guard<std::mutex> lock(sRbMutex);SDL_strlcpy(sRbItemDetail[idx],text?text:"",512);}}
static RbItemUi sRbItems[350];static std::atomic<unsigned>sRbItemSeq{0};
extern "C" void Port_RosterFocusPublish(int i,int money,int pay){sRbInfo[14].store(i);sRbInfo[15].store(money);sRbInfo[16].store(pay);}
extern "C" int Port_RosterCommand(){return sRbCommand.exchange(-1,std::memory_order_acq_rel);}
extern "C" void Port_RosterInfoPublish(int kind,int cid,int preset,int slot,const int*items,int capacity,int status){sRbInfo[0].store(kind);sRbInfo[1].store(cid);sRbInfo[2].store(preset);sRbInfo[3].store(slot);for(int i=0;i<8;i++)sRbInfo[4+i].store(items?items[i]:0);sRbInfo[12].store(capacity);sRbInfo[13].store(status);}
// Inventory publication happens before the editor is exposed; the generation is the acquire boundary.
extern "C" void Port_RosterItemPublish(int idx,int owned,int cost,int flags,const char*name){if(idx<0||idx>=350)return;std::lock_guard<std::mutex> lock(sRbMutex);sRbItems[idx].owned=owned;sRbItems[idx].cost=cost;sRbItems[idx].flags=flags;SDL_strlcpy(sRbItems[idx].name,name?name:"",sizeof(sRbItems[idx].name));if(idx==349)sRbItemSeq.fetch_add(1,std::memory_order_release);}
#include "mod_milk_comments.inc"
static const char *rb_milk_comment(int cid, bool es) {
    if (cid < 0 || cid >= IM_ARRAYSIZE(rbMilkLines) || !rbMilkLines[cid].en)
        return es ? "Ven, cuéntame algo de ti." : "Come tell me about yourself.";
    return es ? rbMilkLines[cid].es : rbMilkLines[cid].en;
}
static std::atomic<int>sRbRefState{0},sRbGuideMouth{0};static char sRbRefProfile[4096],sRbRefComment[2048];
extern "C" void Port_RosterReferenceText(int cid,const char*profile,const char*comment){std::lock_guard<std::mutex> lock(sRbMutex);const char*name=Port_CharaName(cid);bool es=Port_Setting("mod_language",1)==1;const auto*e=rb_reference_entry(name?name:"");if(e)SDL_strlcpy(sRbRefProfile,es?e->es:e->en,sizeof(sRbRefProfile));else{char key[128];SDL_strlcpy(key,name?name:"",sizeof(key));char*cut=strchr(key,'[');if(!cut)cut=strchr(key,'(');if(!cut)cut=strchr(key,',');if(cut)*cut=0;while(strlen(key)&&key[strlen(key)-1]==' ')key[strlen(key)-1]=0;char beginning[97];SDL_strlcpy(beginning,profile?profile:"",sizeof(beginning));bool verified=es&&strlen(key)>3&&strstr(beginning,key);if(verified)SDL_strlcpy(sRbRefProfile,profile,sizeof(sRbRefProfile));else snprintf(sRbRefProfile,sizeof(sRbRefProfile),es?"%s. Consulta sus formas, sus técnicas y su poder en esta ficha.":"%s. Explore this fighter's forms, techniques and power in this reference.",key);}SDL_strlcpy(sRbRefComment,comment?comment:"",sizeof(sRbRefComment));}
extern "C" void Port_RosterReferenceState(int mode,int mouth,int original){sRbRefState.store(mode|(mouth?16:0)|(original?32:0),std::memory_order_release);}
extern "C" int Port_Beta8PortraitFileId(int,int);
extern "C" int MenuLabels_PortraitRgba(const void*,size_t,unsigned char**,int*,int*);
static SDL_GPUTexture*rb_portrait(int cid,int costume,float*aspect){
 struct Item{int cid,cost,stamp;float aspect;SDL_GPUTexture*tex;};static Item cache[32];static int stamp;
 int slot=0;for(int i=0;i<32;i++){if(cache[i].stamp&&cache[i].cid==cid&&cache[i].cost==costume){cache[i].stamp=++stamp;*aspect=cache[i].aspect;return cache[i].tex;}if(cache[i].stamp<cache[slot].stamp)slot=i;}
 auto&c=cache[slot];if(c.tex)Ui_TextureFree(c.tex);c={cid,costume,++stamp,1,nullptr};
 { /* round 121: a fighter with no packed portrait (the guests 825-827): beta8/custom-large-portraits/NNN.rgba, else its select chip (u32 w, h, RGBA) */
  char rp[1200];for(int k=0;k<2;k++){snprintf(rp,sizeof(rp),k?"%s/beta8/mod-select/chips/%03d.rgba":"%s/beta8/custom-large-portraits/%03d.rgba",Port_FileRoot(),cid);FILE*rf=fopen(rp,"rb");if(!rf)continue;
   uint32_t wh[2];if(fread(wh,4,2,rf)==2&&wh[0]>0&&wh[1]>0&&wh[0]<=1024&&wh[1]<=1024){size_t nb=(size_t)wh[0]*wh[1]*4;auto*px=(unsigned char*)malloc(nb);
    if(px&&fread(px,1,nb,rf)==nb){fclose(rf);c.tex=Ui_Texture(px,wh[0],wh[1]); /* (takes px) */c.aspect=(float)wh[0]/wh[1];*aspect=c.aspect;return c.tex;}free(px);}
   fclose(rf);}}
 int id=Port_Beta8PortraitFileId(cid,costume);if(id<0){*aspect=1;return nullptr;}unsigned volume=((unsigned)id>>24)&15,entry=(unsigned)id&0xffffff;if(volume!=3&&volume!=4){*aspect=1;return nullptr;}
 char path[1200];FILE*f=nullptr;for(int mod=1;mod>=0&&!f;mod--){snprintf(path,sizeof(path),"%s/%spak3us%u/%05u.bin",Port_FileRoot(),mod?"mods/":"",volume,entry);f=fopen(path,"rb");}if(!f){*aspect=1;return nullptr;}fseek(f,0,SEEK_END);long n=ftell(f);rewind(f);if(n<=0||n>16*1024*1024){fclose(f);*aspect=1;return nullptr;}auto*raw=(unsigned char*)malloc(n);if(!raw){fclose(f);*aspect=1;return nullptr;}bool read=fread(raw,1,n,f)==(size_t)n;fclose(f);unsigned char*rgba=nullptr;int w=0,h=0;if(read&&MenuLabels_PortraitRgba(raw,n,&rgba,&w,&h)){int ow=ImMin(w,256),oh=ImMax(1,h*ow/w);
auto *soft=(unsigned char*)malloc((size_t)ow*oh*4); if(!soft){free(rgba);free(raw);*aspect=1;return nullptr;}
for(int y=0;y<oh;y++)for(int x=0;x<ow;x++){
    int sum[3]={0,0,0},alpha=0;
    for(int yy=-2;yy<=2;yy++)for(int xx=-2;xx<=2;xx++){
        int sx=ImClamp((x+xx)*w/ow,0,w-1),sy=ImClamp((y+yy)*h/oh,0,h-1);
        auto *q=rgba+(sy*w+sx)*4;
        for(int ch=0;ch<3;ch++)sum[ch]+=q[ch]*q[3];alpha+=q[3];
    }
    auto *o=&soft[(y*ow+x)*4];for(int ch=0;ch<3;ch++)o[ch]=alpha?sum[ch]/alpha:0;
    float feather=ImClamp((1.f-(float)y/oh)*4.f,0.f,1.f);
    o[3]=(unsigned char)((alpha/25)*feather);
}
free(rgba); c.tex=Ui_Texture(soft,ow,oh);c.aspect=(float)w/h;}free(raw);*aspect=c.aspect;return c.tex;
}
static void rb_milk_draw(ImDrawList*d,ImVec2 screen,float k,bool talking,bool viewer,bool motion){
 static SDL_GPUTexture*part[5]={};static bool loaded=false;if(!loaded){loaded=true;for(int i=0;i<5;i++){char path[64];snprintf(path,sizeof(path),"frontend-v3/milk-part-%d",i);part[i]=mod_menu_art(path);}}
 float scale=screen.y*.74f/512,ww=256*scale,hh=512*scale,x=viewer?24*k:screen.x-ww-12*k,y=screen.y-hh-18*k;double time=SDL_GetTicks()*.001;
 if(part[0])d->AddImage(ImTextureRef((ImTextureID)(intptr_t)part[0]),ImVec2(x,y),ImVec2(x+ww,y+hh));
 if(motion&&SDL_fmod(time,4.7)>4.52&&part[2])d->AddImage(ImTextureRef((ImTextureID)(intptr_t)part[2]),ImVec2(x+107*scale,y+139*scale),ImVec2(x+171*scale,y+171*scale));
 int mouth=talking?3:4;sRbGuideMouth.store(talking?1:0,std::memory_order_release);if(part[mouth])d->AddImage(ImTextureRef((ImTextureID)(intptr_t)part[mouth]),ImVec2(x+113*scale,y+155*scale),ImVec2(x+145*scale,y+187*scale));
}
#include "mod_kaio_editor.inc"
static bool rb_paozu_milk(ImDrawList *draw, ImVec2 screen, bool talking, bool viewer, bool motion, float focus=0.f) {
    static SDL_GPUTexture *pages[] = {esencia_title_tex("paozu-milk-0"),esencia_title_tex("paozu-milk-1"),esencia_title_tex("paozu-milk-2")};
    const int tick=motion ? (int)fmod(ImGui::GetTime()*15.,72.) : 0;
    SDL_GPUTexture *actor=pages[tick/24];
    if (!actor) return false;

    const float scale = screen.y / 720.f;
    const float height = (viewer ? 306.f : 352.f + focus*686.f) * scale;
    const float width = height * 260.f / 484.f;
    const float x = viewer ? 17.f * scale : ImLerp(screen.x - width - 51.f * scale,(screen.x-width)*.5f,focus);
    const float floor = screen.y - (viewer ? 109.f : 115.f - focus*510.f) * scale;
    const int frame=tick%24+(talking?24:0);
    const float u = (float)(frame % 6);
    const float v = (float)(frame / 6);
    if (!viewer && focus < .01f) {
        static SDL_GPUTexture *shadow = esencia_title_tex("paozu-contact");
        if (shadow) {
            draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)shadow),
                           ImVec2(x-width*.63f,floor-height*.071f),
                           ImVec2(x+width*1.07f,floor+height*.018f));
        }
    }
    draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)actor),
                   ImVec2(x, floor - height), ImVec2(x + width, floor),
                   ImVec2((u * 260.f + .5f) / 1560.f, (v * 484.f + .5f) / 3872.f),
                   ImVec2(((u + 1) * 260.f - .5f) / 1560.f, ((v + 1) * 484.f - .5f) / 3872.f));
    return true;
}

static void rb_reference_scene(ImDrawList *draw, ImVec2 size, bool motion) {
    static SDL_GPUTexture *paozu = esencia_title_tex("paozu-panorama");
    static SDL_GPUTexture *books = paozu ? nullptr : mod_menu_art("frontend-v2/reference-books");
    SDL_GPUTexture *backdrop = paozu ? paozu : books;
    if (backdrop) {
        const float aspect = size.x / size.y;
        const float panoramaAspect = paozu ? 2090.f / 896.f : 1024.f / 256.f;
        const float width = ImMin(1.f, aspect / panoramaAspect);
        const float height = ImMin(1.f, panoramaAspect / aspect);
        const float focus = paozu ? .43f : .59f;
        const float u = ImClamp(focus - width * .5f, 0.f, 1.f - width);
        const float v = (1.f - height) * .5f;
        draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)backdrop), ImVec2(0, 0),
                       size, ImVec2(u, v), ImVec2(u + width, v + height));
        if (paozu && motion) {
            // Warp only painted sky above the first tree or ridge in each strip.
            // The sun, the tree crowns and the skyline stay registered to the plate.
            static const float clearSky[] = {.36f,.33f,.30f,.27f,.15f,.015f,.025f,.068f,
                .067f,.061f,.19f,.23f,.216f,.20f,.17f,.17f,.136f,.137f,.132f,.004f,0.f};
            const float cloudTravel = .010f*sinf((float)ImGui::GetTime()*.072f);
            auto point = [&](float x,float y){return ImVec2((x-u)*size.x/width,(y-v)*size.y/height);};
            auto texcoord = [&](int col,float band) {
                const float x=col/40.f, horizon=(col&1)?
                    .5f*(clearSky[col/2]+clearSky[col/2+1]):clearSky[col/2];
                const float y=band*.36f;
                const float mask=ImClamp((horizon-y)/.055f,0.f,1.f)*ImClamp(ImMin(x,1.f-x)*26.f,0.f,1.f);
                return ImVec2(x-cloudTravel*mask*(1.f-.35f*band),y);
            };
            auto tex=ImTextureRef((ImTextureID)(intptr_t)backdrop);
            for(int i=0;i<40;++i) for(int j=0;j<12;++j){
                const float x=i/40.f,right=(i+1)/40.f,y=j*.03f,bottom=(j+1)*.03f;
                const ImVec2 a=texcoord(i,j/12.f),b=texcoord(i+1,j/12.f),
                             c=texcoord(i+1,(j+1)/12.f),e=texcoord(i,(j+1)/12.f);
                if(a.x==x && b.x==right && c.x==right && e.x==x)continue;
                draw->AddImageQuad(tex,point(x,y),point(right,y),point(right,bottom),point(x,bottom),a,b,c,e);
            }
        }
        static SDL_GPUTexture *mist=esencia_title_tex("paozu-mist");
        if(paozu && mist) {
            const float t=motion ? (float)ImGui::GetTime() : 0.f;
            auto valley=[&](float x, float y, float right, float bottom, float phase) {
                const float dx=sinf(t*.19f+phase)*.014f;
                const float fade=102.f+14.f*sinf(t*.16f+phase);
                auto project=[&](float px,float py) {
                    return ImVec2((px-u)*size.x/width,(py-v)*size.y/height);
                };
                draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)mist),
                               project(x+dx,y),project(right+dx,bottom),
                               ImVec2(0,0),ImVec2(1,1),IM_COL32(255,230,210,(int)fade));
            };
            valley(.015f,.490f,.294f,.568f,.4f);
            valley(.786f,.465f,.950f,.542f,1.6f);
        }
    } else {
        draw->AddRectFilled(ImVec2(0, 0), size, IM_COL32(13, 23, 37, 255));
    }
    draw->AddRectFilledMultiColor(ImVec2(0, 0), size,
        IM_COL32(6, 16, 29, 198), IM_COL32(6, 16, 29, 25),
        IM_COL32(7, 16, 27, 105), IM_COL32(6, 16, 29, 224));


}

static void rb_library_draw(const MsView&v){
 if(v.mode==6 && (v.phase==4||v.phase==6)){std::lock_guard<std::mutex> lock(sRbMutex);rb_kaio_editor(v);return;}
 std::lock_guard<std::mutex>lock(sRbMutex);bool es=Port_Setting("mod_language",1)==1,ref=v.mode==5,editor=v.phase==4||v.phase==6,details=ref&&v.phase==3,viewer=ref&&v.phase==5;ImVec2 sz=ImGui::GetIO().DisplaySize;float k=sz.y/720.f,edge=22*k;auto*d=ImGui::GetForegroundDrawList();auto*background=ImGui::GetBackgroundDrawList();auto*font=Ui_FontBold();if(!font)font=ImGui::GetFont();const ImU32 gold=IM_COL32(255,214,113,255),white=IM_COL32(247,245,232,255);char line[512];
 auto text=[&](const char*t,float x,float y,float fs,ImU32 col,float fit){float px=fs*k,w=font->CalcTextSizeA(px,FLT_MAX,0,t).x;if(w>fit)px*=fit/w;d->AddText(font,px,ImVec2(x+k,y+k),IM_COL32(0,0,0,210),t);d->AddText(font,px,ImVec2(x,y),col,t);};
 const bool motion=Port_Setting("mod_title_motion",1)!=0;
 const bool evolution=v.mode==6&&rb_kaio_scene(background,sz);
 if(evolution){
  static bool logged=false;
  if(!logged&&getenv("BT3_SND_VERBOSE")){fprintf(stderr,"esencia: Evolution Z roster backdrop\n");logged=true;}
 }
 if(ref&&!viewer)rb_reference_scene(background,sz,motion);
 const int refState=ref?sRbRefState.load():0;
 const int refMode=refState&7;
 const bool inComment=details&&(refMode==4||refMode==2);
 static double opened=0.;static bool wasOpen=false;
 if(inComment&&!wasOpen)opened=ImGui::GetTime();
 wasOpen=inComment;
 if(inComment){
    const float age=(float)(ImGui::GetTime()-opened);
    float zoom=motion?ImClamp(age/.42f,0.f,1.f):1.f;
    zoom=zoom*zoom*(3.f-2.f*zoom);
    d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(7,12,23,(int)(174*zoom)));
    const int id=Port_Beta8CostumeIdentity(v.pick[0].chara,v.costume);
    const char *line=refMode==2&&sRbRefComment[0]?sRbRefComment:rb_milk_comment(id,es);
    const bool talking=(refState&16)!=0;
    if(!rb_paozu_milk(d,sz,talking,false,motion,zoom))rb_milk_draw(d,sz,k,talking,false,motion);
    const float top=sz.y-164*k;
    d->AddRectFilled(ImVec2(edge,top),ImVec2(sz.x-edge,sz.y-42*k),IM_COL32(17,37,58,248),10*k);
    text(es?"Milk":"Chi-Chi",edge+15*k,top+12*k,20,gold,180*k);
    d->AddText(font,20*k,ImVec2(edge+15*k,top+46*k),white,line,nullptr,sz.x-edge*2-30*k);
    ModPadHint hints[2]={{MP_TRIANGLE,es?"Volver a la ficha":"Back to profile"}};
    int count=1;
    hints[count++]={MP_SQUARE,es?"Volver a escuchar":"Replay comment"};
    mod_pad_hints(d,ImVec2(edge,sz.y-28*k),sz.x-edge*2,k,hints,count,14);
    if(ImGui::IsMouseClicked(0))sRbCommand.store(6);
    return;
 }
 if(!ref&&!viewer&&!evolution)background->AddRectFilled(ImVec2(0,0),sz,IM_COL32(8,17,32,100));
 float gridRight=sz.x*(ref?.54f:.51f),top=105*k,bottom=sz.y-125*k,px=gridRight+22*k;
 const float panelEnd=evolution&&editor?sz.x*.78f:sz.x-edge;
 const float pw=panelEnd-px;
 const char*title=ref?(es?"PERSONAJES · CON MILK":"CHARACTER REFERENCE · WITH CHI-CHI"):v.mode==6?(es?"EVOLUCIÓN Z":"EVOLUTION Z"):(es?"BATALLA DEFINITIVA":"ULTIMATE BATTLE");text(title,edge,25*k,26,gold,sz.x-edge*2);
 int cid=(editor||details||viewer)?v.pick[0].chara:v.phase==2?v.forms[v.form_cursor]:v.roster[v.cursor];char name[200];SDL_strlcpy(name,Port_CharaName(cid),sizeof(name));char*cut=strchr(name,'[');if(!cut)cut=strchr(name,',');if(cut)*cut=0;
 if(evolution && !editor){
    float aspect=1.f;
    auto *portrait=rb_portrait(cid,v.costume,&aspect);
    if(!portrait){portrait=ms_art(Port_Beta8CostumeIdentity(cid,v.costume));aspect=1.f;}
    if(portrait){
        float ph=205*k,pw=ImMin(ph*aspect,sz.x-px-20*k),right=sz.x-24*k;
        d->AddImage(ImTextureRef((ImTextureID)(intptr_t)portrait),ImVec2(right-pw,63*k),ImVec2(right,63*k+pw/aspect),ImVec2(0,0),ImVec2(1,1),IM_COL32(255,255,255,194));
    }
 }
 if(!viewer){text(name,px,95*k,25,gold,pw);if(((cid>=17&&cid<=19)||cid==564||cid==613)&&v.costume>=4&&v.costume<=6)snprintf(line,sizeof(line),v.costume==4?"Gohan (AF)":v.costume==5?"Gohan (AF) - SSJ4 2":"Gohan (AF) - SSJ4 3");else if(const char*cl=Port_Beta8CostumeLabel(cid,v.costume,es))snprintf(line,sizeof(line),es?"Traje %d (%s)":"Costume %d (%s)",B8CostumeDisplayNumber(cid,v.costume),cl);else snprintf(line,sizeof(line),es?"Traje %d":"Costume %d",B8CostumeDisplayNumber(cid,v.costume));text(line,px,131*k,16,white,pw);if(const char*p=Port_CharaPower(cid,v.costume)){snprintf(line,sizeof(line),es?"Poder: %s":"Power: %s",p);text(line,px,158*k,18,gold,pw);}}
 if(ref&&!viewer){bool talking=(sRbRefState.load()&16)!=0;if(!rb_paozu_milk(d,sz,talking,viewer,motion))rb_milk_draw(d,sz,k,talking,viewer,motion);}
 if(!editor&&!details&&!viewer){
  if(evolution)esencia_menu_card(d,edge-8*k,80*k,gridRight-edge+8*k,bottom-68*k,k,false);else d->AddRectFilled(ImVec2(edge-8*k,80*k),ImVec2(gridRight,bottom+12*k),IM_COL32(8,24,44,210),12*k);int n=v.phase==2?v.form_count:v.roster_count,first=v.phase==2?0:v.cursor/MS_PAGE*MS_PAGE,cols=v.phase==2?3:MS_COLS;float gap=7*k,cell=SDL_min((gridRight-edge*2-gap*(cols-1))/cols,(bottom-top)/5-gap);
  for(int j=0;j<(v.phase==2?MS_FORMS:MS_PAGE)&&first+j<n;j++){int idx=first+j,ch=v.phase==2?v.forms[idx]:v.roster[idx];bool selected=idx==(v.phase==2?v.form_cursor:v.cursor);float x=edge+(j%cols)*(cell+gap),y=top+(j/cols)*(cell+gap);ImVec2 a(x,y),b(x+cell,y+cell);d->AddRectFilled(a,b,selected?IM_COL32(171,108,33,245):IM_COL32(26,62,76,220),7*k);if(auto*t=ms_art(Port_Beta8CostumeIdentity(ch,selected?v.costume:0)))d->AddImageRounded(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x+3*k,y+3*k),ImVec2(x+cell-3*k,y+cell-3*k),ImVec2(0,0),ImVec2(1,1),IM_COL32_WHITE,5*k);d->AddRect(a,b,selected?gold:IM_COL32(132,181,185,145),7*k,0,selected?2*k:k);if(ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(a,b))sRbCommand.store((v.phase==2?3000:2000)+idx);}

  snprintf(line,sizeof(line),es?"Página %d / %d":"Page %d / %d",first/MS_PAGE+1,(v.roster_count+MS_PAGE-1)/MS_PAGE);if(!ref||v.phase==1)text(line,edge,ref?84*k:bottom+24*k,15,white,gridRight-edge);
  if(v.mode==7){snprintf(line,sizeof(line),es?"Luchador %d de %d":"Fighter %d of %d",v.slot+1,v.total);text(line,px,455*k,20,gold,pw);text(v.preset?(es?"Potaras personalizadas":"Custom Potaras"):(es?"Potaras normales":"Normal Potaras"),px,485*k,16,white,pw);}
  ImVec2 a(px,sz.y-185*k),b(sz.x-edge,sz.y-137*k);if(ref)b.x=SDL_min(b.x,sz.x*.76f);if(evolution)esencia_menu_card(d,a.x,a.y,b.x-a.x,b.y-a.y,k,false);else d->AddRectFilled(a,b,IM_COL32(24,73,91,240),8*k);text(ref?(es?"BIOGRAFÍA · VOCES · MODELO":"PROFILE · VOICES · MODEL"):v.mode==6?(es?"EDITAR POTARAS":"EDIT POTARAS"):(es?"ELEGIR LUCHADOR":"CHOOSE FIGHTER"),a.x+10*k,a.y+13*k,18,gold,b.x-a.x-20*k);if(ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(a,b))sRbCommand.store(3);
 }else if(editor){
  int slot=sRbInfo[3].load(),preset=sRbInfo[2].load(),capacity=sRbInfo[12].load(),used=0;for(int j=0;j<7;j++){int item=sRbInfo[4+j].load();if(item>0&&item<=350)used+=sRbItems[item-1].cost;}
  snprintf(line,sizeof(line),es?"Conjunto %d · Ranuras utilizadas: %d / %d":"Set %d · Slots used: %d / %d",preset+1,used,capacity);text(line,edge,92*k,19,gold,gridRight-edge*2);
  for(int j=0;j<3;j++){float x=edge+j*(gridRight-edge*2)/3;ImVec2 a(x,118*k),b(x+(gridRight-edge*2)/3-5*k,148*k);d->AddRectFilled(a,b,j==preset?IM_COL32(161,105,35,245):IM_COL32(20,49,66,235),5*k);snprintf(line,sizeof(line),es?"Conjunto %d":"Set %d",j+1);text(line,x+8*k,124*k,16,j==preset?gold:white,b.x-a.x-12*k);if(v.phase==4&&ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(a,b))sRbCommand.store(5000+j);}snprintf(line,sizeof(line),es?"Zeni disponibles: %d":"Available Zeni: %d",sRbInfo[15].load());text(line,px,183*k,17,gold,pw);
  ImGui::SetNextWindowPos(ImVec2(edge,158*k));ImGui::SetNextWindowSize(ImVec2(gridRight-edge*2,bottom-158*k));ImGui::SetNextWindowBgAlpha(.3f);
  if(ImGui::Begin("Owned Potaras###rosterpotara",nullptr,ImGuiWindowFlags_NoDecoration|ImGuiWindowFlags_NoSavedSettings|ImGuiWindowFlags_NoNavInputs|ImGuiWindowFlags_NoNavFocus)){ImGui::PushStyleColor(ImGuiCol_Text,ImVec4(.98f,.96f,.88f,1));if(sModBodyFont)ImGui::PushFont(sModBodyFont,18*k);static int previous=-1;int cursor=sRbInfo[14].load();for(int j=0;j<350;j++)if(sRbItems[j].owned&&!(sRbItems[j].flags&5)&&(sRbItems[j].flags&64)){snprintf(line,sizeof(line),"%s · %d",sRbItems[j].name,sRbItems[j].cost);if(ImGui::Selectable(line,j==cursor,0,ImVec2(0,29*k)))sRbCommand.store(1000+j);if(j==cursor&&cursor!=previous)ImGui::SetScrollHereY(.5f);}previous=cursor;if(sModBodyFont)ImGui::PopFont();ImGui::PopStyleColor();}ImGui::End();
  for(int j=0;j<7;j++){float y=(212+j*35)*k;int id=sRbInfo[4+j].load();snprintf(line,sizeof(line),"%d · %s",j+1,id>0&&id<=350?sRbItems[id-1].name:(es?"Vacío":"Empty"));ImVec2 a(px,y),b(panelEnd,y+31*k);if(evolution)esencia_menu_card(d,a.x,a.y,b.x-a.x,b.y-a.y,k,j==slot);else d->AddRectFilled(a,b,j==slot?IM_COL32(161,105,35,240):IM_COL32(10,29,50,230),5*k);text(line,px+8*k,y+7*k,16,j==slot?gold:white,pw-16*k);if(v.phase==4&&ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(a,b))sRbCommand.store(6000+j);}
  int cursor=sRbInfo[14].load();if(cursor>=0&&cursor<350)d->AddText(font,15*k,ImVec2(px,465*k),white,sRbItemDetail[cursor],nullptr,pw);
  int status=sRbInfo[13].load();text(status==4?(es?"Capacidad aumentada y guardada":"Capacity increased and saved"):status==1?(es?"Guardado":"Saved"):status==2?(es?"Potara incompatible o sin capacidad":"Incompatible Potara or not enough capacity"):status==3?(es?"No se guardó el cambio":"Change was not saved"):(es?"Potaras compradas en la tienda Z":"Potaras purchased in the Z shop"),px,522*k,16,status==2?IM_COL32(255,151,119,255):gold,pw);
  ImGui::SetNextWindowPos(ImVec2(px,551*k));ImGui::SetNextWindowSize(ImVec2(pw,100*k));ImGui::SetNextWindowBgAlpha(.1f);if(ImGui::Begin("Evolution actions###rosteractions",nullptr,ImGuiWindowFlags_NoDecoration|ImGuiWindowFlags_NoSavedSettings|ImGuiWindowFlags_NoNavInputs|ImGuiWindowFlags_NoNavFocus)){if(ImGui::Button(es?"Guardar conjunto":"Save set"))sRbCommand.store(1);if(!evolution||pw>260*k)ImGui::SameLine();if(ImGui::Button(es?"Vaciar ranura":"Clear slot"))sRbCommand.store(2);int pay=sRbInfo[16].load();snprintf(line,sizeof(line),pay>0?(es?"Aumentar capacidad · %d Zeni":"Upgrade slots · %d Zeni"):(es?"Capacidad máxima":"Maximum capacity"),pay);if(pay<=0)ImGui::BeginDisabled();if(ImGui::Button(line))sRbCommand.store(4);if(pay<=0)ImGui::EndDisabled();}ImGui::End();
 }else if(ref){
  float panel=sz.x*.42f;background->AddRectFilled(ImVec2(edge-8*k,80*k),ImVec2(panel,viewer?238*k:sz.y-132*k),IM_COL32(7,22,41,220),10*k);text(name,edge,95*k,24,gold,panel-edge*2);
  if(viewer){if(((cid>=17&&cid<=19)||cid==564||cid==613)&&v.costume>=4&&v.costume<=6)snprintf(line,sizeof(line),es?"%s · ← / → para cambiar":"%s · ← / → to change",v.costume==4?"Gohan (AF)":v.costume==5?"Gohan (AF) - SSJ4 2":"Gohan (AF) - SSJ4 3");else snprintf(line,sizeof(line),es?"Traje %d · ← / → para cambiar":"Costume %d · ← / → to change",B8CostumeDisplayNumber(cid,v.costume));text(line,edge,139*k,16,white,panel-edge*2);text(es?"Palanca: girar · Triángulo: volver":"Stick: rotate · Triangle: back",edge,176*k,16,white,panel-edge*2);}
  else{const char*actions[2][4]={{"Biography","Voice sample","Chi-Chi's comments","3D model / costumes"},{"Biografía","Muestra de voz","Comentarios de Milk","Modelo 3D / trajes"}};for(int i=0;i<4;i++){float y=(148+i*40)*k;ImVec2 aa(edge,y),bb(panel-12*k,y+34*k);d->AddRectFilled(aa,bb,i==sRbInfo[14].load()?IM_COL32(153,100,34,245):IM_COL32(23,57,75,230),5*k);text(actions[es][i],aa.x+10*k,aa.y+8*k,18,gold,bb.x-aa.x-16*k);if(ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(aa,bb))sRbCommand.store(4000+i);}
   ImGui::SetNextWindowPos(ImVec2(edge,325*k));ImGui::SetNextWindowSize(ImVec2(panel-edge*2,sz.y-473*k));ImGui::SetNextWindowBgAlpha(.05f);if(ImGui::Begin("Biography###rbprofile",nullptr,ImGuiWindowFlags_NoDecoration|ImGuiWindowFlags_NoSavedSettings|ImGuiWindowFlags_NoNavInputs|ImGuiWindowFlags_NoNavFocus)){ImGui::PushStyleColor(ImGuiCol_Text,ImVec4(.98f,.96f,.88f,1));if(sModBodyFont)ImGui::PushFont(sModBodyFont,17*k);ImGui::TextWrapped("%s",sRbRefProfile[0]?sRbRefProfile:name);if(sModBodyFont)ImGui::PopFont();ImGui::PopStyleColor();}ImGui::End();
  }
 }
 if(ref&&!viewer){float y=sz.y-105*k;d->AddRectFilled(ImVec2(edge,y-8*k),ImVec2(sz.x-edge,sz.y-42*k),IM_COL32(17,37,58,235),10*k);text(es?"Milk":"Chi-Chi",edge+12*k,y-2*k,17,gold,100*k);const char *greeting=sRbRefComment[0] ? sRbRefComment : (es?"Elige un personaje y te cuento qué pienso.":"Pick a fighter and I'll tell you what I think.");d->AddText(font,16*k,ImVec2(edge+12*k,y+22*k),white,greeting,nullptr,sz.x-edge*2-24*k);}
 if(v.phase==6){
  int capacity=sRbInfo[12].load(),money=sRbInfo[15].load(),pay=sRbInfo[16].load();bool can=capacity<7&&pay>0&&money>=pay;
  d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(0,0,0,205));float w=SDL_min(540*k,sz.x-40*k),x=(sz.x-w)/2,y=sz.y*.32f;
  d->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+224*k),IM_COL32(14,34,52,255),12*k);d->AddRect(ImVec2(x,y),ImVec2(x+w,y+224*k),gold,12*k,0,2*k);
  text(es?"AUMENTAR CAPACIDAD":"UPGRADE CAPACITY",x+20*k,y+20*k,24,gold,w-40*k);
  snprintf(line,sizeof(line),es?"Capacidad: %d → %d ranuras":"Capacity: %d → %d slots",capacity,SDL_min(capacity+1,7));text(line,x+20*k,y+64*k,20,white,w-40*k);
  snprintf(line,sizeof(line),es?"Coste: %d Zeni · Saldo: %d":"Cost: %d Zeni · Balance: %d",pay,money);text(line,x+20*k,y+100*k,18,white,w-40*k);
  text(can?(es?"Se abrirá la confirmación de guardado.":"The save confirmation will open."):capacity>=7?(es?"Ya tienes la capacidad máxima.":"Maximum capacity reached."):(es?"No tienes suficientes Zeni.":"Not enough Zeni."),x+20*k,y+134*k,17,white,w-40*k);
  const ModPadHint modal[]={{MP_CROSS,can?(es?"Comprar y guardar":"Buy and save"):(es?"Comprobar":"Check")},{MP_TRIANGLE,es?"Cancelar":"Cancel"}};mod_pad_hints(d,ImVec2(x+20*k,y+182*k),w-40*k,k,modal,2,17);return;
 }
 ModPadHint hints[8];int nh=0;
 hints[nh++]={MP_DPAD,es?"Elegir":"Browse"};hints[nh++]={MP_CROSS,ref?(es?"Ver / escuchar":"View / listen"):(es?"Confirmar":"Confirm")};hints[nh++]={MP_TRIANGLE,es?"Volver":"Back"};
 if(editor){hints[nh++]={MP_L1R1,es?"Conjunto":"Set"};hints[nh++]={MP_L2R2,es?"Ranura":"Slot"};hints[nh++]={MP_SQUARE,es?"Guardar conjunto":"Save set"};hints[nh++]={MP_R3,es?"Aumentar capacidad":"Upgrade slots"};hints[nh++]={MP_START,es?"Vaciar ranura":"Clear slot"};}
 else if(!details){if(v.phase==1)hints[nh++]={MP_L1R1,es?"Página":"Page"};hints[nh++]={MP_L2R2,es?"Traje":"Costume"};if(v.mode==7){hints[nh++]={MP_R3,es?"Potaras":"Potaras"};if(v.slot>0)hints[nh++]={MP_SQUARE,es?"Terminar equipo":"Finish team"};}}
 mod_pad_hints(d,ImVec2(edge,sz.y-28*k),sz.x-edge*2,k,hints,nh,14);
}
