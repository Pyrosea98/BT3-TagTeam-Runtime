#include "../../include/tournament_series.h"
#include "mod_series_lines.inc"
#include "mod_series_duration.inc"

extern "C" int Port_SeriesKind(){
    const char *root=getenv("BT3_ESENCIA_TOUR_SERIES");
    if(!root || !*root || !Port_TagTourActive())return 0;
    const int kind=Port_TagTourConfig(2);
    return kind>=2 && kind<=4?kind:0;
}

static std::atomic<int> seriesLine{-1},seriesRole{0};
static std::atomic<Uint64> seriesSince{0};
extern "C" void Port_SeriesCue(int line,int role){
    seriesRole.store(role);
    seriesSince.store(SDL_GetTicks());
    seriesLine.store(line);
}
static const char *series_text(int kind,int line,bool es){
    if(line==0x22)return es?"¡Quienes quieran participar, por aquí!":"Those wishing to enter, this way please!";
    if(line==38874)return es?"Bien, ¿empezamos?":"Well, shall we begin?";
    if(line==38875)return es?"¡Adelante! Ataca por donde quieras.":"Come on! Attack from any direction.";
    if(kind==2 && line>=0x4d && line<0x7a)return cell_lines[line-0x4d][es];
    if(kind==3 && line>=0x9f && line<0xca)return otro_lines[line-0x9f][es];
    if(kind==4 && line>=0xca && line<=0xf5)return yamcha_lines[line-0xca][es];
    return nullptr;
}
static int series_speaker(int kind,bool draft){
    const int line=seriesLine.load();
    if(line<0)return -1;
    const Uint64 elapsed=SDL_GetTicks()-seriesSince.load();
    const unsigned ms=line==38874?1603:line==38875?2769:
        (line<(int)SDL_arraysize(seriesVoiceMs)?seriesVoiceMs[line]:0);
    if(elapsed<25 || elapsed>ms+80)return -1;
    if(!draft && elapsed>165 && (sBigVoiceState.load()==0 || sBigVoiceState.load()==5))return -1;
    return seriesRole.load();
}
static void series_caption(ImDrawList *d,ImVec2 s,int kind,bool es,bool draft){
    int who=series_speaker(kind,draft);
    const char *line=series_text(kind,seriesLine.load(),es);
    if(who<0 || !line)return;
    const float x=who==SERIES_PUAR?.724f:.848f;
    tournament_dialogue(d,s,line,who!=SERIES_ARENA,draft,x,draft?.30f:who==SERIES_PUAR?.34f:.31f);
}

enum SeriesArt { SA_PLATE, SA_SKY, SA_CROWD, SA_SEAL, SA_IDLE, SA_TALK, SA_PUAR, SA_PUAR_TALK, SA_COUNT };
static SDL_GPUTexture *series_art(int kind,SeriesArt slot){
    static_assert(SA_COUNT<=8);auto &cache=guide_use(GUIDE_SERIES);auto &textures=cache.images;
    auto &attempted=cache.tried;
    static int prior=0;
    if(prior!=kind){
        for(auto &tex:textures){Ui_TextureFree(tex);tex=nullptr;}
        memset(attempted,0,sizeof(attempted));prior=kind;
    }
    if(!attempted[slot]){
        static const char *dirs[]={"cell","otro","yamcha"};
        static const char *names[]={"arena","cielo","grada","seal","host-idle-96","host-speech-96","puar-idle","puar-talk"};
        char path[1024];snprintf(path,sizeof(path),"%s/%s",getenv("BT3_ESENCIA_TOUR_SERIES"),dirs[kind-2]);
        textures[slot]=tournament_art(path,names[slot]);attempted[slot]=true;
    }
    return textures[slot];
}
static void series_sprite(ImDrawList *d,SDL_GPUTexture *tex,ImVec2 lo,ImVec2 hi,int frame=0,int cols=1,int rows=1){
    if(!tex)return;
    const int x=frame%cols,y=frame/cols;
    d->AddImage(ImTextureRef((ImTextureID)(intptr_t)tex),lo,hi,
                ImVec2(float(x)/cols,float(y)/rows),ImVec2(float(x+1)/cols,float(y+1)/rows));
}
static void series_scene(ImDrawList *d,ImVec2 s,int kind,bool motion){
    const float t=motion?float(ImGui::GetTime()):0.f;
    series_sprite(d,series_art(kind,SA_PLATE),ImVec2(0,0),s);
    const float sky[][4]={{.49f,.028f,.99f,.27f},{.25f,.012f,.79f,.113f},{.44f,.095f,.70f,.22f}};
    const float *area=sky[kind-2];
    const float drift=motion?.020f*SDL_sinf(t*.085f):0.f;
    series_sprite(d,series_art(kind,SA_SKY),ImVec2((area[0]+drift)*s.x,area[1]*s.y),ImVec2((area[2]+drift)*s.x,area[3]*s.y));
    if(kind==3)series_sprite(d,series_art(kind,SA_CROWD),ImVec2(0,s.y*317/864),ImVec2(s.x,s.y*445/864),int(t*12)%16,4,4);
    const float h=SDL_min(s.y*.90f,s.x*.55f),w=h*256/376;
    const float x=tournamentHostLeft(s.x,.848f,w),y=s.y*.341f;
    const int who=series_speaker(kind,false);
    // Keep the native fighting stance continuous when Puar and Yamcha alternate.
    const auto pose=kind==4?HostPose{motion?guideTick(96):0,false}:hostPose(kind,who==SERIES_HOST,motion,96);
    const bool gesture=pose.gesture;
    d->PushClipRect(ImVec2(0,0),tournamentHostClip(s),true);
    series_sprite(d,series_art(kind,gesture?SA_TALK:SA_IDLE),ImVec2(x,y),ImVec2(x+w,y+h),
                  pose.frame,12,8);
    const Lip *track=kind==2?(gesture?lipcell1:lipcell0):kind==3?(gesture?lipotro1:lipotro0):(gesture?lipyamcha1:lipyamcha0);
    guideLips(kind,d,{x,y},{x+w,y+h},pose.frame,motion && who==SERIES_HOST,gesture,track);
    if(kind==4){
        const float z=.215f*s.y,cx=x+w*.5f-s.x*.124f,bottom=s.y*(.54f+.005f*SDL_sinf(t*2.1f));
        int pet=motion?guideTick(64):0;
        series_sprite(d,series_art(kind,who==SERIES_PUAR?SA_PUAR_TALK:SA_PUAR),
            ImVec2(cx-z*.5f,bottom-z),ImVec2(cx+z*.5f,bottom),pet,8,8);
        guideStats(GV_PUAR,pet,who==SERIES_PUAR,false,false); // native expression already includes teeth
    }
    d->PopClipRect();
}
static void series_bracket(const TTBracketView &v,int kind){
    auto *d=ImGui::GetForegroundDrawList();const ImVec2 s=ImGui::GetIO().DisplaySize;
    const bool motion=Port_Setting("mod_title_motion",1)!=0, es=Port_Setting("mod_language",1)==1;
    auto *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    const int gate=sWorldBracket.load(),ms=Port_BigFanfareMs();
    if(world_rewards(v.sequence))return;
    if(!gate && ms<0){d->AddRectFilled(ImVec2(0,0),s,IM_COL32(25,20,27,255));return;}
    const bool intro=TT_BracketIntro(v.sequence)||!gate;
    const float sec=intro&&motion?(ms>=0?ms*.001f:world_fanfare_time()):10.f;
    const float progress=SDL_clamp((sec-4.156f)/5.17f,0.f,1.f);
    const float travel=progress*(1+progress*(1-progress)),reveal=big_cue(sec,4.65f,9.326f);
    if(reveal>0)series_scene(d,s,kind,motion);
    const ImU32 paper[]={IM_COL32(134,183,78,255),IM_COL32(28,32,58,255),IM_COL32(80,47,38,255)};
    if(reveal<1)d->AddRectFilled(ImVec2(0,0),s,(paper[kind-2]&0x00ffffffu)|(ImU32(255*(1-reveal))<<24));
    const float k=s.y/720.f,r=s.y*.34f+(23*k-s.y*.34f)*travel;
    const ImVec2 center(s.x*.5f+(42*k-s.x*.5f)*travel,s.y*.49f+(40*k-s.y*.49f)*travel);
    const float ink=SDL_clamp((sec+.033f)/3.8f,0.f,1.f);
    if(kind==2 && reveal>0)d->AddCircleFilled(center,r*1.04f,IM_COL32(134,183,78,int(255*reveal)),96);
    series_sprite(d,series_art(kind,SA_SEAL),ImVec2(center.x-r,center.y-r*.76f),ImVec2(center.x+r,center.y+r*.76f),int(ink*63),8,8);
    if(sec>2.986f){
        const float ring=SDL_clamp((sec-2.986f)/.914f,0.f,1.f);
        const ImU32 rings[]={IM_COL32(23,36,20,255),IM_COL32(173,219,255,255),IM_COL32(255,191,113,255)};
        const ImU32 gold=rings[kind-2];
        if(ring==1)d->AddCircle(center,r*1.04f,gold,96,SDL_max(k,r*.026f));
        else{d->PathArcTo(center,r*1.04f,-1.570796f,-1.570796f+6.283185f*ring,96);d->PathStroke(gold,SDL_max(k,r*.026f));}
    }
    if(reveal>.6f){
        const char *titles[][2]={{"Cell Games","Juegos de Cell"},{"Other World Tournament","Torneo del Otro Mundo"},{"Yamcha Games","Juegos de Yamcha"}};
        const char *title=titles[kind-2][es];const int alpha=int(255*(reveal-.6f)/.4f);
        d->AddText(font,25*k,ImVec2(75*k,29*k),IM_COL32(18,12,22,alpha),title);
        d->AddText(font,25*k,ImVec2(74*k,27*k),IM_COL32(255,228,171,alpha),title);
    }
    static int lastSeq=-1;static double resultStart=0;
    if(!intro){
        if(world_result(v.sequence)){
            if(!world_result(lastSeq))resultStart=ImGui::GetTime();
            world_finale(d,s,font,k,float(ImGui::GetTime()-resultStart),es,v.sequence>=0xfb&&v.sequence<=0x131,v.sequence>=0x15f,motion);
        }else tournament_match_focus(v,gate,d,s,font,motion,es);
    }
    lastSeq=v.sequence;
    if(reveal>.90f)series_caption(d,s,kind,es,false);
}
