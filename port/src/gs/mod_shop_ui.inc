#include "mod_shop_scene.inc"
#include "shop_view.h"
static ShopView shopView{};
static std::mutex shopLock;
static EsenciaWeatherClip surfClip;
extern "C" void Port_ShopPublish(const ShopView *v){
    std::lock_guard<std::mutex> lock(shopLock);
    shopView=v?*v:ShopView{};
}
static ShopView shop_snapshot(){
    std::lock_guard<std::mutex> lock(shopLock);
    return shopView;
}
static void shop_draw(const ShopView& v){
    ImDrawList *d=ImGui::GetForegroundDrawList();
    ImVec2 sz=ImGui::GetIO().DisplaySize;
    float k=sz.y/720.f,W=sz.x/k,px=40,pw=ImMin(555.f,W*.55f);
    ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    const ImU32 gold=IM_COL32(255,213,105,255),white=IM_COL32(255,249,234,255),muted=IM_COL32(218,214,211,255);
    const bool es=Port_Setting("mod_language",1)==1;
    auto pt=[&](float x,float y){return ImVec2(x*k,y*k);};
    auto text=[&](const char *s,float x,float y,float size,ImU32 color,float width){
        float fs=size*k,len=font->CalcTextSizeA(fs,FLT_MAX,0,s).x;
        if(len>width*k)fs*=width*k/len;
        d->AddText(font,fs,pt(x+1.3f,y+1.5f),IM_COL32(12,9,19,220),s);
        d->AddText(font,fs,pt(x,y),color,s);
    };
    auto description=[&](float x,float y,float width,float height,bool panel=false){
        const char *src=v.detail;
        char clean[sizeof(v.detail)+1];
        int end=0;
        while(*src && end<(int)sizeof(clean)-1){
            unsigned int cp=0;
            int count=ImTextCharFromUtf8(&cp,src,nullptr);
            if(count<=0)break;
            if(cp=='<' || cp=='>'){src+=count;continue;}
            if(cp>127 && (cp>IM_UNICODE_CODEPOINT_MAX || !font->IsGlyphInFont((ImWchar)cp))){
                clean[end++]=' ';
            }else{
                if(end+count>=(int)sizeof(clean))break;
                memcpy(clean+end,src,count);end+=count;
            }
            src+=count;
        }
        clean[end]=0;
        const char *body=end?clean:(v.level==2?(es?"Aún no has adquirido este objeto.":"You have not acquired this item yet."):(es?"Sin descripción.":"No description available."));
        float fs=21*k;
        while(fs>12*k && font->CalcTextSizeA(fs,FLT_MAX,width*k,body).y>height*k)fs-=k;
        if(panel){
            float used=font->CalcTextSizeA(fs,FLT_MAX,width*k,body).y/k;
            d->AddRectFilled(pt(px,y-38),pt(px+pw,y+used+15),IM_COL32(27,20,36,235),7*k);
            text(es?"Efecto del objeto":"Item effect",x,y-29,20,gold,width);
        }
        d->AddText(font,fs,pt(x,y),white,body,nullptr,width*k);
    };
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const float time=motion?(float)ImGui::GetTime():0.f;
    static float focus=0;
    static int lastFrame=-2;
    const int frame=ImGui::GetFrameCount();
    if(frame!=lastFrame && frame!=lastFrame+1)focus=0;
    lastFrame=frame;
    const float target=v.voice>=0?1.f:0.f;
    const float step=ImMin(.05f,ImGui::GetIO().DeltaTime)/(target>.5f?.72f:.95f);
    focus=motion?ImClamp(focus+ImClamp(target-focus,-step,step),0.f,1.f):target;
    const float zoom=1+.24f*focus*focus*(3-2*focus);
    shop_coast(d,sz,time,motion,zoom);
    shop_launch(d,v.guide&1,pt(W*.78f+(-W*.02f-320)*zoom,108+(22-108)*zoom),640*k*zoom,time,motion,v.voice>=0 && v.voice<30);
    if(esencia_weather_read(surfClip,"roshi-playa.wav")){
        SDL_SetAudioStreamGain(surfClip.stream,.42f*ImClamp(gPortSePercent,0,100)/100.f);
        int queued=SDL_GetAudioStreamQueued(surfClip.stream);
        if(queued>=0 && (unsigned)queued<surfClip.bytes/6)SDL_PutAudioStreamData(surfClip.stream,surfClip.pcm,surfClip.bytes);
    }
    char line[320];
    d->AddRectFilledMultiColor(pt(0,0),pt(W,110),IM_COL32(16,12,28,226),IM_COL32(16,12,28,146),IM_COL32(16,12,28,0),IM_COL32(16,12,28,0));
    text(es?"EVOLUCIÓN Z":"Z EVOLUTION",px,20,17,gold,pw);
    text(es?"Tienda Z":"Z Shop",px,39,48,white,pw);
    snprintf(line,sizeof(line),"%d Zeni",v.money);
    float wallet=font->CalcTextSizeA(25*k,FLT_MAX,0,line).x/k+48;
    d->AddRectFilled(pt(W-wallet-24,23),pt(W-24,69),IM_COL32(29,20,37,230),5*k);
    text(line,W-wallet-2,30,25,gold,wallet-24);
    bool browse=v.level==1||v.level==2;
    float top=browse?112.f:142.f,pitch=browse?36.f:44.f,h=v.level==0?192:browse?116+v.rows*pitch:318;
    d->AddRectFilled(pt(px,top),pt(px+pw,top+h),IM_COL32(27,20,36,232),7*k);
    d->AddRectFilled(pt(px,top+12),pt(px+4,top+49),gold);
    const char *title=v.level==0?(es?"Casa de Roshi":"Kame House"):v.level==1?(es?"Comprar objetos Z":"Buy Z items"):v.level==2?(es?"Mi colección":"My collection"):v.level==3?(es?"Detalle del objeto":"Item details"):v.level==4?(es?"Confirmar compra":"Confirm purchase"):(es?"Compra guardada":"Purchase saved");
    text(title,px+18,top+12,31,white,pw-36);
    auto row=[&](const char *name,const char *value,int j,bool selected){
        float y=top+65+pitch*j;
        if(selected){d->AddRectFilled(pt(px+12,y),pt(px+pw-12,y+pitch-3),IM_COL32(153,99,45,145),3*k);d->AddLine(pt(px+12,y+pitch-3),pt(px+pw-12,y+pitch-3),gold,2*k);}
        float right=value&&*value?ImMin(pw*.36f,155.f):0;
        text(name,px+23,y+7,22,selected?gold:white,pw-right-50);
        if(right)text(value,px+pw-right-16,y+9,19,muted,right);
    };
    if(v.voice>=0 && v.voice<30){
        static const char *const en[]={
            "You can trade your Z Points for Z Items.","Looking for a Z Item? There are all kinds. Take your time!",
            "I have new Z Items! Take as long as you like looking around.","Let's see which Z Items you have.",
            "If you need anything else, just ask.","Which Z Item do you like?","Do you like this one?",
            "There are plenty more. Take your time!","Oh, it looks like you don't have enough Z Points.",
            "Congratulations! You've collected every Z Item!","I have no Z Items for you right now. Come back anytime.",
            "You already have this one.","You've got every Z Item! What an achievement!","Ah... ah... achoo!","Thank you! Come back anytime.",
            "Hand over those Z Points! I'll trade you for Z Items.","Hey! What do you want? Oh, a Z Item? Leave it to me.",
            "You're just in time! I've got new Z Items!","Let me see all your Z Items!","Hey! You got a problem?",
            "What'll it be? Make it quick!","What? You really want this one?","I've got more great stuff! Don't be cheap. Take them all!",
            "Are you kidding? You don't have enough Z Points! Come back later!","Who are you, anyway? You've got every Z Item!",
            "Sorry, I'm out of Z Items. Try me another time.","You've already got this one. Wake up!",
            "Hey, you've got every Z Item! Not bad!","Ah... ah... achoo!","Ugh! I'm going home! I didn't come here to catch a cold!"};
        const char *speech=es?v.speech:en[v.voice];
        if(*speech){
            ImFont *body=ImGui::GetFont();
            // Leftmost visible texel across each 120-frame animation in 640-unit space.
            const float extent=(v.guide&1)?160.f:114.f;
            const float right=W*.78f-(W*.02f+extent)*zoom-24.f;
            const float gap=right-(px+pw+12.f);
            const bool header=gap<245.f;
            const float wrap=header?ImMin(390.f,ImMax(150.f,right-262.f)):ImMin(290.f,gap-24.f);
            const float fontSize=header && wrap<300.f?16.f:18.f;
            const ImVec2 measure=body->CalcTextSizeA(fontSize*k,FLT_MAX,wrap*k,speech);
            const float x=right-measure.x/k-22;
            const float y=header?ImMax(4.f,top-12.f-measure.y/k-16.f):105.f;
            ImVec2 a=pt(x,y),b=pt(right,y+measure.y/k+16);
            ImU32 shade=IM_COL32(28,22,36,230);
            d->AddRectFilled(a,b,shade,6*k);
            d->AddTriangleFilled(ImVec2(b.x,b.y-15*k),ImVec2(b.x+9*k,b.y-6*k),ImVec2(b.x,b.y-5*k),shade);
            d->AddText(body,fontSize*k,pt(x+11,y+8),white,speech,nullptr,wrap*k);
        }
    }
    if(v.level==0){row(es?"Comprar objetos Z":"Buy Z items","",0,v.menu==0);row(es?"Ver objetos Z":"View Z items","",1,v.menu==1);}
    if(browse){
        for(int i=0;i<v.rows;i++){
            if(v.has[i])snprintf(line,sizeof(line),"%s",es?"Adquirido":"Owned");
            else if(v.level==1)snprintf(line,sizeof(line),"%d Zeni",v.prices[i]);
            else line[0]=0;
            row(v.labels[i],line,i,v.first+i==v.selected);
        }
        snprintf(line,sizeof(line),es?"Grupo %d/4     ·     %d / %d":"Group %d/4     ·     %d / %d",v.tab+1,v.count?v.selected+1:0,v.count);
        text(line,px+23,top+h-36,18,muted,pw-45);
        float panel=top+h+8;
        description(px+20,panel+38,pw-40,638-panel-38,true);
    }
    if(v.level==4){row(v.item,"",0,false);snprintf(line,sizeof(line),"%d Zeni",v.price);row(es?"Comprar":"Buy",line,1,v.choice==0);row(es?"Cancelar":"Cancel","",2,v.choice==1);row(es?"Ver detalle":"View details","",3,v.choice==2);
        if(v.status==2||v.status==3)text(v.status==2?(es?"Zeni insuficientes":"Insufficient Zeni"):(es?"No se pudo guardar la compra":"Purchase could not be saved"),px+22,top+260,20,gold,pw-44);
    }
    if(v.level==3||v.level==5){
        text(v.item,px+20,top+67,25,gold,pw-40);
        description(px+20,top+115,pw-40,h-130);
    }
    d->AddRectFilled(pt(0,655),sz,IM_COL32(22,16,34,229));
    snprintf(line,sizeof(line),es?"Colección  %d / %d":"Collection  %d / %d",v.owned,v.total);
    text(line,px,673,22,gold,pw-25);
    ModPadHint hints[5];
    int count=0;
    if(v.level!=3 && v.level!=5)hints[count++]={MP_UD,es?"Elegir":"Select"};
    if(browse)hints[count++]={MP_LR,es?"Grupo":"Group"};
    if(browse && v.count>v.rows)hints[count++]={v.pageWithSquare?MP_SQUARE_UD:MP_L1R1,es?"Página":"Page"};
    if(v.level!=3 && (v.level!=2 || v.item[0]))hints[count++]={MP_CROSS,v.level==5?(es?"Continuar":"Continue"):v.level==2?(es?"Detalle":"Details"):v.level==4?(es?"Confirmar":"Confirm"):(es?"Abrir":"Open")};
    if(v.level!=5)hints[count++]={MP_TRIANGLE,es?"Volver":"Back"};
    mod_pad_hints(d,pt(W*.27f,674),W*.71f*k,k*1.15f,hints,count,15);
}