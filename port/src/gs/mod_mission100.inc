#include "ultimate_team.inc"
#include "mission100_view.h"
static Mission100View mission100View{};
static std::mutex mission100Lock;
extern "C" void Port_Mission100Publish(const Mission100View *v){
    std::lock_guard<std::mutex> lock(mission100Lock);
    mission100View=v?*v:Mission100View{};
}
static Mission100View mission100_snapshot(){
    std::lock_guard<std::mutex> lock(mission100Lock);
    return mission100View;
}
#include "ultimate_speech.inc"
#include "ultimate_lab_lights.inc"
static void mission100_draw(const Mission100View &v,bool sceneOnly=false){
    auto*d=ImGui::GetForegroundDrawList();
    auto size=ImGui::GetIO().DisplaySize;
    float k=size.y/720.f,W=size.x/k,panel=ImMin(610.f,W*.54f);
    auto pt=[&](float x,float y){return ImVec2(k*x,k*y);};
    auto box=[&](float x,float y,float w,float h,ImU32 color){d->AddRectFilled(pt(x,y),pt(x+w,y+h),color,6*k);};
    ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    auto label=[&](const char*s,float x,float y,float fs,float limit,ImU32 color){
        float len=font->CalcTextSizeA(fs*k,FLT_MAX,0,s).x;
        if(len>limit*k)fs*=limit*k/len;
        d->AddText(font,fs*k,pt(x+1,y+1),IM_COL32(8,10,18,210),s);
        d->AddText(font,fs*k,pt(x,y),color,s);
    };
    const bool es=Port_Setting("mod_language",1)==1,motion=Port_Setting("mod_title_motion",1)!=0;
    const double t=motion?ImGui::GetTime():0.;
    static auto*lab=esencia_title_tex("m100-lab");
    // Preserve the roof-to-floor proportions; reserve the lower left for the list.
    const float scale=W/1983.f,dy=287.f-445.f*scale;
    const float roof=ImMax(35.f,dy+120*scale),floorEdge=dy+550*scale;
    // The laboratory and both actors share a camera. Panel and glyph coordinates stay in screen space.
    static int target=-1;
    static float zoom=1,shift=0,startZoom=1,startShift=0,weight=0,startWeight=0,elapsed=0;
    const int focus=v.screen==1?0:v.screen==2?2:1;
    if(target!=focus){startZoom=zoom;startShift=shift;startWeight=weight;elapsed=0;target=focus;}
    elapsed=motion?ImMin(1.f,elapsed+ImMin(ImGui::GetIO().DeltaTime,.05f)/.78f):1.f;
    const float blend=elapsed*elapsed*(3-2*elapsed);
    const float endZoom=focus?1.39f:1.f;
    const float endShift=focus==1?-.267f:focus==2?-.386f:0.f;
    weight=startWeight+((focus==1?1.f:focus==2?-1.f:0.f)-startWeight)*blend;
    zoom=startZoom+(endZoom-startZoom)*blend;
    shift=startShift+(endShift-startShift)*blend;
    auto camera=[&](float x,float y){return pt(x*zoom+W*shift,390+(y-390)*zoom);};
    auto world=[&](float x,float y){
        float sy=y<120 ? roof*y/120 : y>550 ? floorEdge+(720-floorEdge)*(y-550)/243 : roof+(floorEdge-roof)*(y-120)/430;
        return camera(x*scale,sy);
    };
    box(0,0,W,720,IM_COL32(25,31,42,255));
    if(lab){
        ImTextureRef tex((ImTextureID)(intptr_t)lab);
        const int rows[]={0,120,550,793};
        for(int i=0;i<3;i++)
            d->AddImage(tex,world(0,rows[i]),world(1983,rows[i+1]),ImVec2(0,rows[i]/793.f),ImVec2(1,rows[i+1]/793.f));
    }
    if(v.screen==2 && motion){
        const float lamps[][2]={{815,154},{1179,177},{1603,255},{1388,138},{1654,45}};
        for(int i=0;i<5;i++){
            float flicker=.55f+.25f*sinf(t*4.7+i)+.2f*sinf(t*11.3+i*1.9);
            auto c=world(lamps[i][0],lamps[i][1]);
            d->AddEllipseFilled(c,pt(27*scale*zoom,9*scale*zoom),IM_COL32(255,191,72,(int)(78*flicker)));
        }
        const float leds[][2]={{1361,329},{1474,347},{1628,372},{1739,364}};
        for(int i=0;i<4;i++){
            auto pos=world(leds[i][0],leds[i][1]);float x=pos.x/k,y=pos.y/k;
            box(x-3,y-2,7,4,IM_COL32(255,212,106,(int)(100+95*sinf(t*(2+i*.3)+i))));
        }
    }
    if (v.screen != 2) ultimate_lab_lights(d,world,scale*zoom*k,t,motion);
    static SDL_GPUTexture *actors[]={esencia_title_tex("m100-101"),esencia_title_tex("m100-102")};
    float room=W-panel-58,h=ImMin(525.f,room*.92f);
    ImVec2 heads[2];
    for(int i=1;i>=0;i--){
        float height=ImMin(420.f,h)*(i?.94f:1.f),w=height*(i?189.f:177.f)/496;
        float x=ImMax(panel+36+room*(i?.73f:.31f),W*(i?.85f:.69f)),floor=i?593:622;
        heads[i]=camera(x,floor-height);
        int frame=(int)fmod(t*16+i*8,24.);
        d->AddEllipseFilled(camera(x,floor),pt(w*.4f*zoom,8*zoom),IM_COL32(8,11,16,110));
        const float offFocus=ImMax(0.f,i?weight:-weight);
        const int light=255-(int)(32.f*offFocus);
        if(actors[i])d->AddImage(ImTextureRef((ImTextureID)(intptr_t)actors[i]),camera(x-w/2,floor-height),camera(x+w/2,floor),
            ImVec2((frame%6+.002f)/6,(frame/6+.002f)/4),ImVec2((frame%6+.998f)/6,(frame/6+.998f)/4),IM_COL32(light,light,light,255));
    }
    const ImU32 ink=IM_COL32(19,22,38,237),white=IM_COL32(251,248,238,255),gold=IM_COL32(255,217,132,255);
    if(v.speech>0 && v.speech<=IM_ARRAYSIZE(ultimateSpeech)){
        const char *phrase=ultimateSpeech[v.speech-1][es?1:0];
        ImFont *body=ImGui::GetFont();
        const float fs=18*k,wrap=ImMin(330.f,W*.34f)*k;
        auto measure=body->CalcTextSizeA(fs,FLT_MAX,wrap,phrase);
        auto head=heads[v.speaker==1];
        const float bw=measure.x+28*k,bh=measure.y+18*k;
        float x=ImClamp(head.x-bw*.58f,18*k,size.x-bw-18*k);
        float y=ImMax(10*k,head.y-bh-12*k);
        ImVec2 a(x,y),b(x+bw,y+bh);
        auto shade=IM_COL32(20,25,38,222);
        d->AddRectFilled(a,b,shade,7*k);
        float tail=ImClamp(head.x,x+12*k,b.x-12*k);
        d->AddTriangleFilled(ImVec2(tail-6*k,b.y),ImVec2(tail+6*k,b.y),ImVec2(tail,b.y+7*k),shade);
        d->AddText(body,fs,ImVec2(x+14*k,y+9*k),white,phrase,nullptr,wrap);
    }
    if(sceneOnly)return;
    char s[320];
    if(v.screen){
        const char *titles[]={"","Ultimate Battle","Sim Dragon",es?"Supervivencia":"Survival",es?"Fusión de discos":"Disc Fusion"};
        const char *modes[]={"Sim Dragon",es?"Misión 100":"Mission 100",v.locked?"???":titles[3],titles[4]};
        const char *sim[]={es?"Comenzar":"Start",es?"Clasificación":"Ranking",es?"Cómo jugar":"How to play"};
        const SimLabStyle labStyle{d,font,k};
        if(v.screen==2)labStyle.frame(24,248,panel,384);else box(24,259,panel,373,ink);
        const bool ranking=v.screen==2 && v.detail==1,help=v.screen==2 && v.detail==2;
        label(ranking?sim[1]:help?sim[2]:titles[v.screen],44,274,34,panel-40,gold);
        if(ranking){
            label(es?"Luchador":"Fighter",144,315,16,panel*.45f,gold);
            labStyle.text(es?"Puntos":"Points",38+(panel-28)*.81f,315,15,(panel-28)*.19f-12,gold,true);
            if(!v.count)label(es?"Todavía no hay puntuaciones.":"No scores recorded yet.",47,393,23,panel-54,white);
        }
        for(int i=0;i<v.count;i++){
            if(ranking){
                labStyle.record(38,342+i*54,panel-28,50,v.page+i+1,v.opponents[i],v.rank[i],v.cleared[i]?(es?"Recorrido completado":"Ladder cleared"):"",-1);
                continue;
            }
            if(v.screen==3 && v.detail && i!=v.row) continue;
            float y=v.screen==3 && v.detail ? 346 : 330+49*i;
            if(v.screen==2)labStyle.option(38,y,panel-28,43,i==v.row);else box(38,y,panel-28,43,!ranking && i==v.row?IM_COL32(127,82,43,255):IM_COL32(43,47,65,245));
            const char *name=v.screen==4?(i?(es?"Circuitos":"Course Battle"):(es?"Batalla de clasificación":"Ranking Battle")):v.screen==1?modes[i]:v.screen==2 && !ranking?sim[i]:v.names[i];

            if(v.screen==2 && i==v.row)labStyle.text(name,57,y+6,24,panel-66,IM_COL32(37,35,30,255));else label(name,57,y+6,24,panel-66,i==2 && v.screen==1 && v.locked?IM_COL32(166,168,179,255):white);
        }
        if(help){
            snprintf(s,sizeof s,"%d / 11",v.page+1);
            label(s,44,325,18,panel-40,gold);
            static const char *const simHelpEs[]={"Entrena a tu luchador y enfréntate a rivales cada vez más fuertes. Las victorias y los eventos te dan puntos.",
"Dispones de diez días antes de cada pelea. Las acciones que eliges y los eventos hacen avanzar el tiempo.",
"Después de cada combate puedes empezar otros diez días de preparación para el siguiente rival.",
"Elige entre entrenar, explorar, descansar o usar una semilla del ermitaño. Vigila la salud de tu luchador.",
"Vence a los siete rivales para completar el modo. Después de cada victoria puedes seguir entrenando o terminar el recorrido.",
"Los puntos acumulados se pueden convertir en puntos Z. Las mejores puntuaciones quedan en la clasificación.",
"Una derrota termina el recorrido. Pierdes los puntos acumulados y te quedas sin la recompensa en puntos Z.",
"Decide hasta dónde llegar. Si el siguiente rival es demasiado fuerte, puedes retirarte con los puntos que ya has ganado.",
"Cada nuevo recorrido empieza con los valores iniciales de salud, ataque, defensa y puntuación.",
"Empiezas con la versión normal del luchador. Las transformaciones están disponibles durante el combate.",
"En Misión 100 se pueden desbloquear más escenarios. Quizá Bulma pueda inventar algo…"};
            d->AddText(font,19*k,pt(44,360),white,es && (unsigned)v.page<IM_ARRAYSIZE(simHelpEs)?simHelpEs[v.page]:v.help,nullptr,(panel-42)*k);
        }else if(v.screen==3){
            snprintf(s,sizeof s,es?"Derrotados  %d     Puntos  %d":"Defeated  %d     Score  %d",v.rank[0],v.score);
            label(s,45,535,20,panel-45,white);
            static const char *const grades[]={"—","C","B","A","Z"};
            snprintf(s,sizeof s,es?"Rango  %s     Tiempo  %02d:%02d:%02d":"Rank  %s     Time  %02d:%02d:%02d",
                     grades[ImClamp(v.rank[1],0,4)],v.time[0],v.time[1],v.time[2]);
            label(s,45,565,20,panel-45,gold);
        }else if(v.screen==4){
            const char *desc=v.row?(es?"Enfréntate a los rivales del circuito en orden.":"Face each opponent in the course in order."):(es?"Desafía a un rival para subir en la clasificación.":"Challenge a rival to climb the rankings.");
            d->AddText(ImGui::GetFont(),18*k,pt(44,540),white,desc,nullptr,(panel-44)*k);
        }
        box(0,648,W,72,ink);
        ModPadHint choices[3];int n=0;
        if(!v.detail || (ranking && (v.page || v.pages>1)))choices[n++]={MP_UD,ranking?(es?"Desplazar":"Scroll"):(es?"Seleccionar":"Select")};
        if(!ranking)choices[n++]={MP_CROSS,v.screen==3 && v.detail?(es?"Elegir luchador":"Choose fighter"):
            help?(es?"Siguiente":"Next"):(es?"Confirmar":"Confirm")};
        choices[n++]={MP_TRIANGLE,es?"Volver":"Back"};
        mod_pad_hints(d,pt(30,667),(W-60)*k,k*1.15f,choices,n,17);
        return;
    }
    box(24,313,panel,318,ink);
    label(es?"MISIÓN 100":"MISSION 100",43,325,28,panel-40,gold);
    if(!v.detail){
        snprintf(s,sizeof(s),es?"Página %d / %d":"Page %d / %d",v.page+1,v.pages);
        label(s,panel-120,331,16,panel-40,white);
        for(int i=0;i<5;i++){
            float y=375+i*49;
            box(37,y,panel-26,45,i==v.row?IM_COL32(129,84,44,255):IM_COL32(45,48,67,240));
            snprintf(s,sizeof(s),"%03d",v.page*5+i+1);
            label(s,49,y+9,20,44,gold);
            label(v.names[i],104,y+6,22,panel-110,white);
            if(v.cleared[i])label(es?"Superada":"Cleared",105,y+28,13,panel-110,gold);
        }
    }else{
        label(v.names[v.row],44,366,25,panel-40,white);
        label(v.team,44,405,19,panel-40,gold);
        label(v.rule,44,433,18,panel-40,white);
        label(es?"Equipo rival":"Opponents",44,463,17,panel-40,gold);
        for(int i=0;i<v.count;i++){
            float space=(panel-40)/ImMax(v.count,1),x=44+i*space;
            float side=ImMin(space-10,76.f);
            box(x,486,space-6,102,IM_COL32(47,53,74,252));
            const int cid=v.opponents[i],costume=v.costumes[i];
            static auto *atlas=esencia_title_tex("m100-rivales");
            const int total=sizeof ultimateTeam/sizeof ultimateTeam[0],rows=(total+15)/16;
            int index=0;
            while(index<total && (ultimateTeam[index][0]!=cid || ultimateTeam[index][1]!=costume))index++;
            auto *tex=index<total?atlas:nullptr;
            ImVec2 uv0(0,0),uv1(1,1);
            if(tex){
                uv0=ImVec2((index%16+.005f)/16,(index/16+.005f)/rows);
                uv1=ImVec2((index%16+.995f)/16,(index/16+.995f)/rows);
            }else{
                tex=ms_art(Port_Beta8CostumeIdentity(cid,costume));
                if(!tex)tex=mh_portrait(cid,costume);
            }
            const float left=x+(space-6-side)*.5f;
            if(tex)d->AddImage(ImTextureRef((ImTextureID)(intptr_t)tex),pt(left,488),pt(left+side,488+side),uv0,uv1);
            char name[160];snprintf(name,sizeof name,"%s",Port_CharaName(cid));
            char *suffix=strchr(name,'[');if(suffix)*suffix=0;
            label(name,x+5,565,18,space-15,white);
        }
        if(v.cleared[v.row]){
            snprintf(s,sizeof(s),es?"Mejor marca   %02d:%02d:%02d     %d puntos":"Personal best   %02d:%02d:%02d     %d points",v.time[0],v.time[1],v.time[2],v.score);
            label(s,44,594,17,panel-40,white);
        }
    }
    box(0,648,W,72,ink);
    ModPadHint hints[4];int n=0;
    if(!v.detail){hints[n++]={MP_UD,es?"Misión":"Mission"};if(v.pages>1)hints[n++]={MP_LR,es?"Página":"Page"};}
    hints[n++]={MP_CROSS,v.detail?(es?"Elegir equipo":"Choose team"):(es?"Ver misión":"Mission details")};
    hints[n++]={MP_TRIANGLE,es?"Volver":"Back"};
    mod_pad_hints(d,pt(30,667),(W-60)*k,k*1.15f,hints,n,17);
}

static void sim_lab_scene(int speech){
    Mission100View lab{};
    lab.screen=2;lab.speaker=1;lab.speech=speech;
    mission100_draw(lab,true);
}
