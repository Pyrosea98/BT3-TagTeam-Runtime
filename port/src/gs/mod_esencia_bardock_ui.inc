static void esencia_bardock_draw(ImDrawList *d, ImVec2 size, ImVec2 uv0, ImVec2 uv1,
                                float t, bool motion, ImVec2 *head) {
    static SDL_GPUTexture *art=mod_menu_art("esencia-bardock-3d");
    if (!art) return;
    static bool logged=false;
    if(!logged&&getenv("BT3_SND_VERBOSE")){
        fprintf(stderr,"esencia: Bardock style 3d\n");
        logged=true;
    }
    // Push in around the planted feet. Keep the silhouette inside narrow crops.
    const ImVec2 extent(size.x/(uv1.x-uv0.x),size.y/(uv1.y-uv0.y));
    constexpr float footX=.40f, footY=.94f;
    const float closeup=head ? 1.28f : 1.f;
    const float width=.206f*extent.x*closeup;
    const float height=.32942f*extent.y*closeup;
    float feetX=(.723f+.206f*footX-uv0.x)*extent.x;
    float feetY=(.474f+.32942f*footY-uv0.y)*extent.y;
    if (head) {
        feetX=ImMin(feetX,size.x*.88f);
        feetY=ImMin(feetY,size.y*.825f);
    }
    const ImVec2 start(feetX-width*footX,feetY-height*footY);
    if (head) *head=ImVec2(start.x+width*.375f,start.y+height*.055f);
    const ImVec2 end(start.x+width,start.y+height);
    const ImTextureRef tex((ImTextureID)(intptr_t)art);
    const ImU32 tint=IM_COL32_WHITE;
    SDL_GPUTexture *hair=nullptr;
    if (motion) {
        static SDL_GPUTexture *animated=mod_menu_art("esencia-bardock-pelo-3d");
        hair=animated;
    }
    if (!hair) {
        d->AddImage(tex,start,end,ImVec2(0,0),ImVec2(1,1),tint);
        return;
    }

    // Geometry and atlas dimensions from menu-3d-pulido/render_bardock.py.
    constexpr int artW=1000, artH=900, left=40, top=22, right=592, bottom=384;
    constexpr int cols=10, rows=12, pad=2, cropW=(right-left)/2, cropH=(bottom-top)/2;
    constexpr int celW=cropW+2*pad, celH=cropH+2*pad;
    auto point=[&](int x,int y) { return ImVec2(start.x+width*x/artW,start.y+height*y/artH); };
    auto drawBase=[&](int x0,int y0,int x1,int y1) {
        d->AddImage(tex,point(x0,y0),point(x1,y1),
                    ImVec2(float(x0)/artW,float(y0)/artH),ImVec2(float(x1)/artW,float(y1)/artH),tint);
    };
    drawBase(0,0,artW,top);
    drawBase(0,top,left,bottom);
    drawBase(right,top,artW,bottom);
    drawBase(0,bottom,artW,artH);

    const int frame=guideTick(cols*rows);
    const int x=frame%cols*celW+pad, y=frame/cols*celH+pad;
    d->AddImage(ImTextureRef((ImTextureID)(intptr_t)hair),point(left,top),point(right,bottom),
                ImVec2(float(x)/(cols*celW),float(y)/(rows*celH)),
                ImVec2(float(x+cropW)/(cols*celW),float(y+cropH)/(rows*celH)),tint);
    guideLips(GV_BARD,d,point(left,top),point(right,bottom),frame,head && bardock_caption(sBardockLine.load(),true),false,lipbardock0);
}
