// PC profile message state follows the transaction that owns disk I/O.
extern "C" int Port_PcSaveView(void);
static SDL_GPUTexture *esencia_title_tex(const char *name);
static bool arcade_draw_pixel_aura(ImDrawList *,ImVec2,float,float,unsigned,double,bool,int);

static void pc_save_icon(ImDrawList *d,ImVec2 p,float size,float age,bool saved) {
    static SDL_GPUTexture *sprite=esencia_title_tex("guardado-carga");
    const ImVec2 end(p.x+size,p.y+size);
    const ImVec2 center(p.x+size*.5f,p.y+size*.5f);
    d->AddRectFilled(p,end,IM_COL32(13,20,33,248),size*.16f);
    d->AddRect(p,end,saved?IM_COL32(141,213,169,238):IM_COL32(232,181,92,220),size*.16f,1.2f);

    const float cycle=fmodf(age,1.90f);
    const int form=ImMin(4,(int)(cycle/.29f));
    static const ImU32 aura[]={IM_COL32(145,218,251,207),IM_COL32(255,197,70,213),
        IM_COL32(255,209,87,222),IM_COL32(255,226,128,225),IM_COL32(255,111,144,221)};
    arcade_draw_pixel_aura(d,ImVec2(center.x,p.y+size*.90f),size*.97f,size*.83f,
        (unsigned)form,age,Port_Setting("mod_title_motion",1)!=0,255);
    const float px=ImMax(1.f,size/37);
    for(int i=0;i<6;++i){
        const float rising=fmodf(age*.9f+i*.13f,1.f);
        const float direction=i&1?1.f:-1.f;
        const float x=center.x+direction*size*(.19f+((i*5)%9)*.019f+.019f*sinf(age*11+i*2));
        const float y=p.y+size*(.90f-.80f*rising);
        d->AddRectFilled(ImVec2((float)(int)x,(float)(int)y),
                         ImVec2((float)(int)x+px,(float)(int)y+px*((i%3)==0?2:1)),(aura[form]&0x00ffffffu)|0x97000000u);
    }
    if(sprite){
        const ImVec2 a(p.x+size*.115f,p.y+size*.105f);
        const ImVec2 b(p.x+size*.885f,p.y+size*.875f);
        constexpr int frames=24;
        const int frame=(int)(fmodf(age,1.f)*frames);
        const float v0=frame/(float)frames, v1=(frame+1)/(float)frames;
        auto cel=[&](int index,int alpha){
            d->AddImage(ImTextureRef((ImTextureID)(intptr_t)sprite),a,b,
                        ImVec2(index*.2f,v0),ImVec2((index+1)*.2f,v1),IM_COL32(255,255,255,alpha));
        };
        const float blend=(cycle-form*.29f)/.075f;
        if(form>0&&blend<1){cel(form-1,(int)(255*(1-blend)));cel(form,(int)(255*blend));}
        else cel(form,255);
    } else {
        const float angle=(float)ImGui::GetTime()*5.f;
        d->PathArcTo(center,size*.23f,angle,angle+4.4f,18);
        d->PathStroke(aura[form],size*.048f);
    }
    const float turn=fmodf(age,3.8f);
    const float start=turn<1.45f?.65f:3.17f;
    const float strike=(turn-start)/.18f;
    if(form>=2&&strike>=0&&strike<1){
        const float power=sinf(strike*3.141593f);
        const float y=start<1?.55f:.66f;
        static const float x[]={.20f,.28f,.36f,.45f,.53f,.61f,.70f,.78f,.83f};
        static const float ridge[]={0,.009f,-.025f,.019f,-.015f,.023f,-.022f,.016f,0};
        ImVec2 points[9];
        for(int i=0;i<9;++i){
            const float bend=.007f*sin((float)i*2.7f+strike*7);
            points[i]=ImVec2(p.x+size*x[i],p.y+size*(y+ridge[i]+bend));
        }
        d->AddPolyline(points,9,IM_COL32(50,123,249,(int)(200*power)),px*2,0);
        d->AddPolyline(points,9,IM_COL32(171,227,255,(int)(246*power)),px*.85f,0);
    }
    if(saved){
        const ImVec2 mark(end.x-size*.17f,end.y-size*.17f);
        d->AddCircleFilled(mark,size*.15f,IM_COL32(13,32,28,255),18);
        d->AddLine(ImVec2(mark.x-size*.067f,mark.y),ImVec2(mark.x-size*.021f,mark.y+size*.045f),IM_COL32(155,237,183,255),1.6f);
        d->AddLine(ImVec2(mark.x-size*.021f,mark.y+size*.045f),ImVec2(mark.x+size*.074f,mark.y-size*.055f),
                   IM_COL32(155,237,183,255),1.6f);
    }
}

static void pc_save_draw(int state) {
    if(!state)return;
    auto *d=ImGui::GetForegroundDrawList();
    const auto screen=ImGui::GetIO().DisplaySize;
    const float k=ImClamp(ImMin(screen.x/960.0f,screen.y/540.0f),.58f,2.25f);
    static int last;
    static Uint64 since;
    const Uint64 now=SDL_GetTicks();
    if(last!=state) {
        if(!(last==2&&state==6))since=now;
        last=state;
    }
    const float age=(float)(now-since)*.001f;
    if(state==2||state==6) {
        const float size=57*k;
        pc_save_icon(d,ImVec2(screen.x*.95f-size,screen.y*.93f-size),size,age,state==6);
        return;
    }
    const bool es=Port_Setting("mod_language",1)==1;
    const bool intro=state==1, reset=state==5;
    const char *message=nullptr;
    switch(state){
        case 1:message=es?"Este icono indica que tu partida se guarda automáticamente."
                         :"This icon shows that your game saves automatically.";break;
        case 3:message=es?"No se pudo guardar el progreso.":"Couldn’t save your progress.";break;
        case 4:message=es?"No se pudo cargar la partida.":"Couldn’t load your save.";break;
        case 5:message=es?"¿Reemplazar la partida actual?":"Replace the current save?";break;
        default:return;
    }
    auto *font=Ui_FontBold();
    if(!font)font=ImGui::GetFont();
    float size=(intro?23.f:reset?27.f:16.f)*k;
    ImVec2 text=font->CalcTextSizeA(size,FLT_MAX,0,message);
    const float maxWidth=screen.x*.86f-46*k;
    if(text.x>maxWidth) {
        size*=maxWidth/text.x;
        text=font->CalcTextSizeA(size,FLT_MAX,0,message);
    }
    const char *help=es?"Confirmar reemplazo    ·    Volver para cancelar":"Confirm replacement    ·    Back to cancel";
    const ImVec2 helpSize=font->CalcTextSizeA(17*k,screen.x,0,help);
    const float width=ImMax(text.x+42*k,reset?helpSize.x+42*k:0);
    const float height=text.y+(intro?111:reset?67:26)*k;
    const ImVec2 at=(intro||reset)?ImVec2((screen.x-width)*.5f,(screen.y-height)*.5f)
                               :ImVec2(screen.x-width-screen.x*.05f,screen.y-height-screen.y*.07f);
    if(reset)d->AddRectFilled(ImVec2(0,0),screen,IM_COL32(0,0,0,180));
    d->AddRectFilled(at,ImVec2(at.x+width,at.y+height),IM_COL32(12,17,27,244),8*k);
    d->AddRect(at,ImVec2(at.x+width,at.y+height),
               intro||reset?IM_COL32(232,180,91,235):IM_COL32(255,147,135,255),8*k,1.2f*k);
    if(intro)pc_save_icon(d,ImVec2((screen.x-63*k)*.5f,at.y+16*k),63*k,age,false);
    d->AddText(font,size,ImVec2(at.x+(width-text.x)*.5f,at.y+(intro?91:12)*k),IM_COL32(255,244,223,255),message);
    if(reset)d->AddText(font,17*k,ImVec2(at.x+(width-helpSize.x)*.5f,at.y+text.y+32*k),
                        IM_COL32(210,224,247,255),help);
}

