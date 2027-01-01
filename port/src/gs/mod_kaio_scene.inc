static bool rb_kaio_scene(ImDrawList *d,ImVec2 size){
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    float k=size.y/720.f,W=size.x/k,left=32.f,t=motion?(float)ImGui::GetTime():0.f;
    auto pt=[&](float x,float y){return ImVec2(x*k,y*k);};
    static SDL_GPUTexture *landscape=esencia_title_tex("evo-planeta-kaio");
    float span=ImMin(1.f,W/2160.f),u=ImClamp(.71f-span*.5f,0.f,1.f-span);
    d->AddRectFilled(pt(0,0),size,IM_COL32(19,22,51,255));
    if(landscape)d->AddImage(ImTextureRef((ImTextureID)(intptr_t)landscape),pt(0,0),size,ImVec2(u,0),ImVec2(u+span,1));
    static SDL_GPUTexture *cloud=esencia_title_tex("evo-nube-dorada");
    if(cloud){
        // Two distant banks, in landscape coordinates. The hill, road and house stay still.
        for(int side=0;side<2;side++){
            float start=side?1615.f:0.f, extent=side?545.f:755.f;
            float origin=W*(start/2160.f-u)/span;
            d->PushClipRect(pt(ImMax(0.f,origin),0),pt(ImMax(0.f,ImMin(W,origin+extent)),720),true);
            for(int i=0;i<3;i++){
                float w=125.f+17.f*i;
                float offset=fmodf((i+.28f)*(extent+w)/3.f+t*(5.f+i),extent+w)-w;
                float x=origin+offset,y=side?259.f+i*29.f:226.f+i*31.f;
                float fade=ImClamp(ImMin((offset+w)/w,(extent-offset)/w),0.f,1.f);
                d->AddImage(ImTextureRef((ImTextureID)(intptr_t)cloud),pt(x,y),pt(x+w,y+.525f*w),ImVec2(0,0),ImVec2(1,1),IM_COL32(255,255,255,(int)(233*fade)));
            }
            d->PopClipRect();
        }
    }
    float width=ImMin(W*.64f,850.f);
    float actorW=ImMin(W-width-left-12,410.f),actorH=actorW*715/699;
    float actorX=width+left+(W-width-left-actorW)*.5f;
    SDL_GPUTexture *pose[]={guide_title(GUIDE_KAIO,0,"evo-kaio-3d-0"),guide_title(GUIDE_KAIO,1,"evo-kaio-3d-1")};
    int frame=motion?guideTick(120):0,cell=frame%60;
    guideStats(GV_KING,frame,false,false,false);
    d->AddEllipseFilled(pt(actorX+actorW*.54f,627),ImVec2(actorW*.28f*k,7*k),IM_COL32(42,25,52,64));
    if(pose[frame/60])d->AddImage(ImTextureRef((ImTextureID)(intptr_t)pose[frame/60]),pt(actorX,635-actorH),pt(actorX+actorW,635),
        ImVec2(((cell%10)*400+.5f)/4000,((cell/10)*400+.5f)/2400),ImVec2(((cell%10+1)*400-.5f)/4000,((cell/10+1)*400-.5f)/2400));
    return true;
}