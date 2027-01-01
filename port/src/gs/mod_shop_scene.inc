// The mask grid uses the same panorama coordinates as the painted shoreline.
static const unsigned char shopCoverage[41*81*3]={
#include "mod_shop_coast_mask.inc"
};

static void shop_coast(ImDrawList *d,ImVec2 size,float time,bool motion,float zoom) {
    static SDL_GPUTexture *scene=esencia_title_tex("roshi-panorama");
    static SDL_GPUTexture *cloud=esencia_title_tex("roshi-nubes");
    if(!scene)return;
    const float span=ImMin(1.f,(size.x/size.y)/(1536.f/514.f));
    const float left=ImClamp(.65f-span*.5f,0.f,1.f-span);
    ImVec2 screen[41][81], uv[41][81];
    ImU32 light[41][81], haze[41][81];
    const float phase=time*(6.2831853f/12.f);
    for(int j=0;j<=40;j++){
        for(int i=0;i<=80;i++){
            float u=i/80.f,v=j/40.f;
            const unsigned char *mask=&shopCoverage[(j*81+i)*3];
            float palm=mask[0]/255.f*ImClamp((.62f-v)*2.5f,0.f,1.f);
            float sea=mask[1]/255.f,sky=mask[2]/255.f;
            float wind=sinf(2*phase+12*u+6*v)+.38f*sinf(3*phase+34*u-3*v);
            float wave=sinf(3*phase+61*v+11*u), ripple=sinf(6*phase+112*v+21*u);
            float dx=palm*.0036f*wind+sea*(.0035f*wave+.0008f*ripple)+sky*.006f*sinf(phase+3*u);
            float dy=palm*.0035f*cosf(2*phase+8*u)+sea*(.004f*wave+.0014f*ripple);
            if(!motion || i==0 || i==80 || j==0 || j==40){dx=0;dy=0;}
            screen[j][i]=ImVec2((((u-left)/span-.78f)*zoom+.78f)*size.x,((v-.15f)*zoom+.15f)*size.y);
            uv[j][i]=ImVec2(ImClamp(u+dx,0.f,1.f),ImClamp(v+dy,0.f,1.f));
            int shade=255-(int)(motion?sea*(1+wave)*5:0);
            light[j][i]=IM_COL32(shade,shade,255,255);
            haze[j][i]=IM_COL32(255,255,255,(int)(sky*125));
        }
    }
    auto layer=[&](SDL_GPUTexture *texture,bool clouds){
        d->PushTexture(ImTextureRef((ImTextureID)(intptr_t)texture));
        for(int j=0;j<40;j++){
            if(clouds && j>23)break;
            for(int i=0;i<80;i++){
                if(screen[j][i+1].x<0 || screen[j][i].x>size.x)continue;
                d->PrimReserve(6,4);
                const ImDrawIdx first=(ImDrawIdx)d->_VtxCurrentIdx;
                for(int n:{0,1,2,0,2,3})d->PrimWriteIdx((ImDrawIdx)(first+n));
                for(int corner=0;corner<4;corner++){
                    int a=i+(corner==1||corner==2),b=j+(corner>=2);
                    ImVec2 sample=uv[b][a];
                    if(clouds)sample=ImVec2(.10f+.76f*sample.x+.085f*sinf(.21f*time),.08f+.84f*sample.y);
                    d->PrimWriteVtx(screen[b][a],sample,clouds?haze[b][a]:light[b][a]);
                }
            }
        }
        d->PopTexture();
    };
    layer(scene,false);
    if(motion && cloud)layer(cloud,true);
}

static void shop_launch(ImDrawList *d,int guide,ImVec2 start,float side,float time,bool motion,bool voiced){
    static SDL_GPUTexture *base[]={esencia_title_tex("tienda-azul"),esencia_title_tex("tienda-rubia")};
    SDL_GPUTexture *hair[2]={};
    if(!base[guide])return;
    if(motion)hair[guide]=guide_title(guide?GUIDE_BLONDE:GUIDE_BLUE,0,guide?"tienda-brisa-rubia":"tienda-brisa-azul");
    auto at=[&](float x,float y){return ImVec2(start.x+x*side/640.f,start.y+y*side/640.f);};
    auto piece=[&](int x,int y,int r,int b){
        d->AddImage(ImTextureRef((ImTextureID)(intptr_t)base[guide]),at(x,y),at(r,b),ImVec2(x/640.f,y/640.f),ImVec2(r/640.f,b/640.f));
    };
    if(!motion || !hair[guide]){piece(0,0,640,640);return;}
    piece(0,0,640,6);piece(0,6,120,326);piece(520,6,640,326);piece(0,326,640,640);
    const int frame=guideTick(120);
    const int x=(frame%10)*322+1,y=(frame/10)*258+1;
    d->AddImage(ImTextureRef((ImTextureID)(intptr_t)hair[guide]),at(120,6),at(520,326),
       ImVec2(x/3220.f,y/3096.f),ImVec2((x+320)/3220.f,(y+256)/3096.f));
    guideLips(guide?GV_BLONDE:GV_BLUE,d,at(120,6),at(520,326),frame,voiced,false,guide?lipblonde0:lipblue0);
}

