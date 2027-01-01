// Title art is provided by the private PC package. Historic boot input remains native.
static std::atomic<unsigned> sEsenciaTitle{};
static std::atomic<bool> sEsenciaTitleReady{};
extern "C" int Port_EsenciaTitleReady(void) {
    return sEsenciaTitleReady.load(std::memory_order_acquire);
}
extern "C" void Port_EsenciaTitle(int state,int cursor,int count,int fade) {
    const unsigned word=state<0 ? 0 : 1u | ((unsigned)state<<1) |
                        ((unsigned)cursor<<4) | ((unsigned)count<<5) | ((unsigned)ImClamp(fade,0,128)<<8);
    sEsenciaTitle.store(word,std::memory_order_release);
}
static SDL_GPUTexture *esencia_title_tex(const char *name,uint32_t *width,uint32_t *height) {
    const char *dir=getenv("BT3_ESENCIA_TITLE");
    if(!dir||!*dir)return nullptr;
    char path[1024];
    if(snprintf(path,sizeof(path),"%s/%s.rgba",dir,name)>=(int)sizeof(path))return nullptr;
    FILE *file=fopen(path,"rb");
    if(!file)return nullptr;
    uint32_t wh[2];
    if(fread(wh,4,2,file)!=2||!wh[0]||!wh[1]||wh[0]>4096||wh[1]>4096){fclose(file);return nullptr;}
    const size_t bytes=(size_t)wh[0]*wh[1]*4;
    auto *rgba=(uint8_t *)SDL_malloc(bytes);
    bool valid=rgba&&fread(rgba,1,bytes,file)==bytes&&fgetc(file)==EOF;
    fclose(file);
    if(!valid){SDL_free(rgba);return nullptr;}
    if(width)*width=wh[0];if(height)*height=wh[1];
    return Ui_Texture(rgba,wh[0],wh[1]);
}

static SDL_GPUTexture *esencia_title_tex(const char *name){
    return esencia_title_tex(name,nullptr,nullptr);
}
#include "esencia_tormenta_datos.inc"
#include "esencia_ki_3d.inc"

// Build a compact feathered halo from concentric circles. It never darkens the art.
static void esencia_glow(ImDrawList *d,ImVec2 center,float radius,int r,int g,int b,int alpha) {
    for(int ring=6;ring>=1;--ring)
        d->AddCircleFilled(center,radius*ring/6.f,IM_COL32(r,g,b,alpha),20);
}

static void esencia_title_draw(unsigned word) {
    static bool tried;
    static SDL_GPUTexture *bg=esencia_title_tex("tormenta");
    static SDL_GPUTexture *cast=esencia_title_tex("cast-3d");
    static SDL_GPUTexture *ki=esencia_title_tex("ki-3d");
    auto *logo=mod_brand_texture();
    if(!bg||!cast||!logo)return;
    if(!tried&&getenv("BT3_SND_VERBOSE")){
        fprintf(stderr,"esencia: title style 3d\n");
        if(ki)fprintf(stderr,"esencia: title ki atlas ready\n");
    }
    tried=true;
    sEsenciaTitleReady.store(true,std::memory_order_release);

    auto *d=ImGui::GetForegroundDrawList();
    const auto screen=ImGui::GetIO().DisplaySize;
    if(screen.x<=0 || screen.y<=0)return;
    const float w=ImMin(screen.x,screen.y*16/9),h=w*9/16;
    const bool ultrawide=screen.x/screen.y>=2.2f;
    static SDL_GPUTexture *wideBg=esencia_title_tex("tormenta-21x9");
    const ImVec2 corner((screen.x-w)*.5f,(screen.y-h)*.5f);
    auto point=[&](float x,float y){return ImVec2(corner.x+x*w,corner.y+y*h);};
    auto tex=[](SDL_GPUTexture *texture){return ImTextureRef((ImTextureID)(intptr_t)texture);};
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const float elapsed=(float)ImGui::GetTime();
    const float t=fmodf(elapsed,12.f);

    d->AddRectFilled(ImVec2(0,0),screen,IM_COL32_BLACK);
    constexpr float standardRatio=16.f/9.f;
    constexpr float wideRatio=21.f/9.f;
    const bool useWide=ultrawide && wideBg;
    const float imageRatio=useWide?wideRatio:standardRatio;
    const float screenRatio=screen.x/screen.y;
    const float u=ImMin(1.f,screenRatio/imageRatio);
    const float v=ImMin(1.f,imageRatio/screenRatio);
    d->AddImage(tex(useWide?wideBg:bg),ImVec2(0,0),screen,
                ImVec2((1-u)*.5f,(1-v)*.5f),ImVec2((1+u)*.5f,(1+v)*.5f));
    d->PushClipRect(ImVec2(0,0),screen,true);

    if(motion){
        for(const auto &bolt:kBolts){
            const float span=(t-bolt.start)/.38f;
            if(span<=0||span>=1 || (&bolt-kBolts)%3!=0)continue;
            const float lit=sinf(span*3.141593f);
            ImVec2 points[11];unsigned seed=bolt.seed;
            auto noise=[&](){seed=1664525u*seed+1013904223u;return (seed>>16)/65535.f-.5f;};
            for(int i=0;i<11;++i){
                const float q=i*.1f, bend=sinf(q*3.141593f);
                points[i]=point(bolt.x0+(bolt.x1-bolt.x0)*q+.052f*bend*noise(),
                                bolt.y0+(bolt.y1-bolt.y0)*q+.034f*bend*noise());
            }
            const float spread=bolt.x1>bolt.x0?.045f:-.045f;
            const ImVec2 branch[]={points[3],ImVec2(points[3].x+w*spread*.52f,points[3].y+h*.035f),
                                   ImVec2(points[3].x+w*spread*.45f,points[3].y+h*.082f),
                                   ImVec2(points[3].x+w*spread,points[3].y+h*.136f)};
            esencia_glow(d,points[1],w*.074f,75,113,220,(int)(13*lit));
            d->AddPolyline(points,11,IM_COL32(91,139,248,(int)(48*lit)),w*.0052f,0);
            d->AddPolyline(points,11,IM_COL32(190,217,255,(int)(104*lit)),w*.00145f,0);
            d->AddPolyline(branch,4,IM_COL32(139,184,255,(int)(74*lit)),w*.0012f,0);
        }
    }

    d->AddImage(tex(cast),point(0,0),point(1,1));
    if(ki){
        constexpr int stride=kKiTile+2*kKiPad;
        constexpr float texW=stride*kKiCols, texH=stride*kKiRows;
        const int time=motion ? (int)fmodf(elapsed*30.f,(float)kKiFrames) : 0;
        for(int i=0;i<IM_ARRAYSIZE(kKiCharges);++i){
            const auto &fx=kKiCharges[i];
            const int cell=i*kKiFrames+(time+fx.phase)%kKiFrames;
            const int x=(cell%kKiCols)*stride+kKiPad, y=(cell/kKiCols)*stride+kKiPad;
            const float extent=fx.radius*kKiTile/52.f;
            d->AddImage(tex(ki),point((fx.x-extent)/1600.f,(fx.y-extent)/900.f),
                        point((fx.x+extent)/1600.f,(fx.y+extent)/900.f),
                        ImVec2(x/texW,y/texH),ImVec2((x+kKiTile)/texW,(y+kKiTile)/texH));
        }
    }
    d->AddImage(tex(logo),point(.294f,.611f),point(.706f,.839f));
    const bool es=Port_Setting("mod_language",1)==1;
    ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    auto entry=[&](const char *label,float y,bool selected,bool menu){
        const float size=ImMax(16.f,h*.036f);
        const auto ext=font->CalcTextSizeA(size,FLT_MAX,0,label);
        const auto at=point(.5f,y);
        const ImVec2 p(at.x-ext.x*.5f,at.y-ext.y*.5f);
        if(selected&&menu){
            const auto mark=point(.389f,y);
            const float r=h*.0085f;
            d->AddQuadFilled(ImVec2(mark.x-r,mark.y),ImVec2(mark.x,mark.y-r),ImVec2(mark.x+r,mark.y),
                             ImVec2(mark.x,mark.y+r),IM_COL32(255,208,126,252));
            d->AddLine(point(.463f,y+.026f),point(.537f,y+.026f),IM_COL32(239,179,88,160),1.2f);
        }
        d->AddText(font,size,ImVec2(p.x+1,p.y+2),IM_COL32_BLACK,label);
        d->AddText(font,size,p,selected?IM_COL32(255,218,143,255):IM_COL32(239,243,255,255),label);
    };
    const unsigned state=(word>>1)&7,cursor=(word>>4)&1,count=(word>>5)&3;
    if(state<2)entry(es?"PULSA START":"PRESS START",.888f,true,false);
    else{
        entry(es?"Nueva partida":"New game",.862f,cursor==0,true);
        if(count>1)entry(es?"Continuar":"Continue",.92f,cursor==1,true);
    }
    d->PopClipRect();
    const int faded=(word>>8)&255;
    if(faded>0)d->AddRectFilled(ImVec2(0,0),screen,IM_COL32(0,0,0,ImMin(faded*255/128,255)));
}
